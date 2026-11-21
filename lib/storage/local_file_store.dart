// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:io';
import 'dart:typed_data';

import 'package:daily_you/storage/file_store.dart';
import 'package:daily_you/utils/wall_clock.dart';
import 'package:path/path.dart';

class LocalFileStore implements FileStore {
  static const _temporarySuffix = '.partial';

  static bool isTemporary(String name) => name.endsWith(_temporarySuffix);

  LocalFileStore(this.directoryPath);

  final String directoryPath;

  File _fileFor(String name) => File(join(directoryPath, name));

  @override
  Future<bool> isAvailable() => Directory(directoryPath).exists();

  @override
  Future<bool> exists(String name) => _fileFor(name).exists();

  @override
  Future<List<String>> list() async {
    final directory = Directory(directoryPath);
    if (!await directory.exists()) return List.empty(growable: true);

    final names = List<String>.empty(growable: true);
    await for (final entity in directory.list()) {
      if (entity is File) names.add(basename(entity.path));
    }
    return names;
  }

  @override
  Future<List<StoredFile>> listFiles() async {
    final files = List<StoredFile>.empty(growable: true);
    await for (final entity in Directory(directoryPath).list()) {
      if (entity is! File) continue;
      final stat = await entity.stat();
      if (stat.type == FileSystemEntityType.notFound) continue;
      files.add(StoredFile(basename(entity.path), stat.size));
    }
    return files;
  }

  @override
  Future<Uint8List?> read(String name) async {
    final file = _fileFor(name);
    if (!await file.exists()) return null;
    return file.readAsBytes();
  }

  @override
  Future<bool> write(String name, Uint8List bytes) async {
    final file = _fileFor(name);
    await file.parent.create(recursive: true);
    await file.writeAsBytes(bytes, flush: true);
    return true;
  }

  @override
  Future<bool> rename(String name, String newName) async {
    final file = _fileFor(name);
    if (!await file.exists()) return false;
    await file.rename(join(directoryPath, newName));
    return true;
  }

  @override
  Future<CreateResult> createNew(String name, Uint8List bytes) =>
      _createExclusive(name, (file) => file.writeAsBytes(bytes, flush: true));

  @override
  Future<CreateResult> createNewFromFile(String name, File source) =>
      _createExclusive(name, (file) => source.copy(file.path));

  Future<CreateResult> _createExclusive(
      String name, Future<void> Function(File file) fill) async {
    final file = _fileFor(name);
    await file.parent.create(recursive: true);
    try {
      await file.create(exclusive: true);
    } on FileSystemException {
      if (await file.exists()) return CreateResult.alreadyExists;
      rethrow;
    }

    try {
      await writeAtomically(name, (temporary) async {
        await fill(temporary);
        return true;
      });
      return CreateResult.created;
    } catch (_) {
      if (await file.exists()) await file.delete();
      rethrow;
    }
  }

  Future<bool> writeAtomically(
      String name, Future<bool> Function(File temporary) fill) async {
    final file = _fileFor(name);
    await file.parent.create(recursive: true);
    final temporary = File(
        '${file.path}.${WallClock.now().microsecondsSinceEpoch}$_temporarySuffix');
    try {
      if (!await fill(temporary)) return false;
      await temporary.rename(file.path);
      return true;
    } finally {
      if (await temporary.exists()) await temporary.delete();
    }
  }

  @override
  Future<bool> copyToFile(String name, File destination) async {
    final file = _fileFor(name);
    if (!await file.exists()) return false;
    await file.copy(destination.path);
    return true;
  }

  @override
  Future<int?> size(String name) async {
    final file = _fileFor(name);
    return await file.exists() ? file.length() : null;
  }

  @override
  Future<bool> delete(String name) async {
    final file = _fileFor(name);
    if (await file.exists()) await file.delete();
    return true;
  }

  @override
  Future<DateTime?> modifiedTime(String name) async {
    final file = _fileFor(name);
    if (!await file.exists()) return null;
    return file.lastModified();
  }

  @override
  Future<FileStore> subfolder(String name) async {
    final directory = Directory(join(directoryPath, name));
    await directory.create(recursive: true);
    return LocalFileStore(directory.path);
  }
}
