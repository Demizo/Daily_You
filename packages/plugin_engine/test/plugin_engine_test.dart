// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:convert';
import 'dart:typed_data';

import 'package:plugin_engine/plugin_engine.dart';
import 'package:test/test.dart';

class MapFiles implements PluginFiles {
  const MapFiles(this.files);

  final Map<String, List<int>> files;

  @override
  Uint8List read(String path) =>
      Uint8List.fromList(files[path] ?? const NoPluginFiles().read(path));
}

Future<Object?> run(
  String body, {
  Object? argument,
  PluginFiles files = const NoPluginFiles(),
  PluginLimits limits = const PluginLimits(timeout: Duration(seconds: 20)),
}) async => (await PluginEngine.run(
  script: 'export function main(input) { $body }',
  function: 'main',
  argument: argument,
  files: files,
  limits: limits,
)).value;

Matcher failsWith(PluginFailure failure, [Object message = anything]) =>
    throwsA(
      isA<PluginRunException>()
          .having((error) => error.failure, 'failure', failure)
          .having((error) => error.message, 'message', message),
    );

const shortLimits = PluginLimits(timeout: Duration(milliseconds: 300));
const smallLimits = PluginLimits(memoryBytes: 8 * 1024 * 1024);

void main() {
  test('passes JSON in and out, including non-ASCII text', () async {
    final value = {
      'text': 'naïve 日記 😀 \u0000 end',
      'list': [1, 2.5, null, true],
    };
    expect(await run('return input', argument: value), value);
  });

  test('returns null when the function returns nothing', () async {
    expect(await run(''), isNull);
  });

  test('waits for async functions and top-level await', () async {
    final result = await PluginEngine.run(
      script:
          'const one = await Promise.resolve(1);'
          'export async function main() { return one + await 1 }',
      function: 'main',
    );
    expect(result.value, 2);
  });

  test('reads the files it was given as text and as bytes', () async {
    final files = MapFiles({
      'a.txt': [0xEF, 0xBB, 0xBF, ...utf8.encode('héllo')],
      'b.bin': [0, 255],
      'empty': [],
    });
    expect(
      await run(
        'return [host.readText("a.txt"), '
        '[...new Uint8Array(host.readBytes("b.bin"))], '
        'host.readText("empty"), host.readBytes("empty").byteLength]',
        files: files,
      ),
      [
        'héllo',
        [0, 255],
        '',
        0,
      ],
    );
  });

  test('lets a script catch a missing file', () async {
    expect(
      await run(
        'try { host.readText("no%s") } catch (e) '
        '{ return e.message }',
      ),
      'No file "no%s"',
    );
  });

  test('offers no way out of the sandbox', () async {
    expect(
      await run(
        'return ["fetch", "XMLHttpRequest", "require", "process", '
        '"std", "os", "setTimeout", "Worker"]'
        '.filter((name) => name in globalThis)',
      ),
      isEmpty,
    );
    await expectLater(
      run('return import("os")'),
      failsWith(PluginFailure.scriptError),
    );
    await expectLater(
      PluginEngine.run(
        script: 'import * as os from "os"; export function main() {}',
        function: 'main',
      ),
      failsWith(PluginFailure.scriptError),
    );
  });

  test('shares no state between runs', () async {
    await run('globalThis.leak = 1');
    expect(await run('return typeof leak'), 'undefined');
  });

  test('reports the message, line and log of an error', () async {
    try {
      await run('host.log("before");\n\nthrow new RangeError("bad")');
      fail('should throw');
    } on PluginRunException catch (error) {
      expect(error.message, contains('RangeError: bad'));
      expect(error.message, contains('main.js:3'));
      expect(error.logs, ['before']);
    }
  });

  test('reports syntax errors, missing functions and odd throws', () async {
    await expectLater(
      run('return ('),
      failsWith(PluginFailure.scriptError, contains('SyntaxError')),
    );
    await expectLater(
      PluginEngine.run(script: 'export const main = 1', function: 'main'),
      failsWith(PluginFailure.scriptError, contains('named main')),
    );
    await expectLater(
      run('throw "text"'),
      failsWith(PluginFailure.scriptError, 'text'),
    );
    await expectLater(
      run('throw { toString() { throw 1 } }'),
      failsWith(PluginFailure.scriptError),
    );
    await expectLater(
      run('return { toJSON() { throw new Error("j") } }'),
      failsWith(PluginFailure.scriptError, contains('j')),
    );
    await expectLater(
      run('const a = {}; a.a = a; return a'),
      failsWith(PluginFailure.scriptError, contains('circular')),
    );
  });

  test('rejects a promise that can never settle', () async {
    await expectLater(
      run('return new Promise(() => {})'),
      failsWith(PluginFailure.scriptError, contains('never settles')),
    );
  });

  group('stops a script that runs forever', () {
    for (final MapEntry(key: name, value: body) in {
      'in a loop': 'while (true) {}',
      'while catching errors':
          'while (true) { try { while (true) {} } catch {} }',
      'in a regular expression': r'return /^(a+)+$/.test("a".repeat(40) + "b")',
      'in promise jobs':
          'const next = () => Promise.resolve().then(next); return next()',
      'in toJSON': 'return { toJSON() { while (true) {} } }',
      'in an error message': 'throw { toString() { while (true) {} } }',
    }.entries) {
      test(name, () async {
        final watch = Stopwatch()..start();
        await expectLater(
          run(body, limits: shortLimits),
          failsWith(PluginFailure.timedOut),
        );
        expect(watch.elapsed, lessThan(const Duration(seconds: 10)));
      });
    }
  });

  group('stops a script that uses too much memory', () {
    for (final MapEntry(key: name, value: body) in {
      'in arrays':
          'const all = []; while (true) all.push(new Array(100).fill(0))',
      'in strings': 'let s = "x"; while (true) s = s + s + Math.random()',
      'in one buffer': 'return new ArrayBuffer(1e9).byteLength',
    }.entries) {
      test(name, () async {
        await expectLater(
          run(body, limits: smallLimits),
          throwsA(
            isA<PluginRunException>().having(
              (error) => error.failure,
              'failure',
              isNot(PluginFailure.timedOut),
            ),
          ),
        );
      });
    }

    test('without affecting the next run', () async {
      await expectLater(
        run('const all = []; while (true) all.push([])', limits: smallLimits),
        failsWith(PluginFailure.outOfMemory),
      );
      expect(await run('return 1', limits: smallLimits), 1);
    });
  });

  test('survives endless recursion', () async {
    await expectLater(
      run('const f = () => f() + 1; return f()'),
      failsWith(PluginFailure.scriptError, contains('call stack')),
    );
    await expectLater(
      run('let a = []; for (let i = 0; i < 1e5; i++) a = [a]; return a'),
      failsWith(PluginFailure.scriptError),
    );
    await expectLater(
      run('return JSON.parse("[".repeat(1e5))'),
      failsWith(PluginFailure.scriptError),
    );
  });

  test('bounds the log', () async {
    final result = await PluginEngine.run(
      script:
          'export function main() '
          '{ for (let i = 0; i < 1e4; i++) host.log("x".repeat(5000)) }',
      function: 'main',
    );
    expect(result.logs, hasLength(200));
    expect(result.logs.first.length, lessThan(1100));
  });
}
