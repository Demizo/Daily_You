// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

class FontStorage {
  static Future<Directory> get _directory async =>
      Directory(join((await getApplicationSupportDirectory()).path, 'fonts'));

  static Future<File> _file(String name) async =>
      File(join((await _directory).path, name));

  static Future<List<String>> list() async {
    final directory = await _directory;
    if (!await directory.exists()) return [];
    final names = [
      await for (final entity in directory.list()) basename(entity.path)
    ];
    return names..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
  }

  static Future<Uint8List> read(String name) async =>
      (await _file(name)).readAsBytes();

  static Future<void> write(String name, Uint8List bytes) async {
    await (await _directory).create(recursive: true);
    await (await _file(name)).writeAsBytes(bytes, flush: true);
  }

  static Future<void> delete(String name) async => (await _file(name)).delete();
}
