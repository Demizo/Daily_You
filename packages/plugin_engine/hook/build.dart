// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:code_assets/code_assets.dart';
import 'package:hooks/hooks.dart';
import 'package:native_toolchain_c/native_toolchain_c.dart';

void main(List<String> args) => build(args, (input, output) async {
  if (!input.config.buildCodeAssets) return;

  final isWindows = input.config.code.targetOS == OS.windows;
  await CBuilder.library(
    name: 'plugin_engine',
    assetName: 'plugin_engine.dart',
    sources: [
      'src/plugin_engine.c',
      for (final name in ['dtoa', 'libregexp', 'libunicode', 'quickjs'])
        'src/quickjs/$name.c',
    ],
    includes: ['src/quickjs'],
    std: 'c11',
    defines: {
      '_GNU_SOURCE': null,
      if (isWindows) 'WIN32_LEAN_AND_MEAN': null,
      if (isWindows) '_WIN32_WINNT': '0x0601',
    },
    // The same flags that QuickJS's own CMakeLists.txt relies on
    flags: isWindows
        ? ['/experimental:c11atomics']
        : ['-funsigned-char', '-fvisibility=hidden', '-w'],
    libraries: [if (!isWindows) 'm'],
  ).run(input: input, output: output);
});
