// CI-15 (docs/testing.md): отчёт утренней приёмки ночи (EN01.2,
// tool/acceptance/report.dart) на записанных выводах `dart test` и
// `flutter test` с `--file-reporter json:…`: успех, упавший тест,
// незагрузившийся файл, оборванный прогон, нет покрытия.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../tool/acceptance/report.dart';

String recorded(String name) =>
    File('test/tool/acceptance/$name').readAsStringSync();

const _lcov = '''
SF:/work/TachoTimeEU/app/lib/data/journal/journal_repository.dart
LF:100
LH:90
end_of_record
SF:/work/TachoTimeEU/app/lib/data/db/app_database.g.dart
LF:500
LH:10
end_of_record
SF:/work/TachoTimeEU/app/lib/features/home/home_screen.dart
LF:50
LH:5
end_of_record
''';

AcceptanceInput input({
  List<StepResult> steps = const [],
  TestRun? engine,
  TestRun? app,
  TestRun? integration,
  Coverage? engineCoverage = const Coverage(97, 100),
  Coverage? dataCoverage = const Coverage(85, 100),
  List<String> newTestIds = const [],
}) {
  TestRun green() => parseTestRun(recorded('app_success.json'), base: 'app');
  return AcceptanceInput(
    steps: steps,
    engine: engine ?? green(),
    app: app ?? green(),
    integration: integration ?? green(),
    engineCoverage: engineCoverage,
    dataCoverage: dataCoverage,
    newTestIds: newTestIds,
  );
}

void main() {
  group('CI-15: вывод тестов', () {
    test(
      'CI-15: зелёный прогон flutter test — число тестов, пути от корня',
      () {
        final run = parseTestRun(recorded('app_success.json'), base: 'app');

        expect(run.total, 4);
        expect(run.skipped, 0);
        expect(run.failures, isEmpty);
        expect(run.ok, isTrue);
      },
    );

    test('CI-15: пропущенный тест считается и показан отдельно', () {
      final run = parseTestRun(
        recorded('engine_success.json'),
        base: 'packages/tacho_engine',
      );

      expect(run.total, 2);
      expect(run.skipped, 1);
      expect(run.ok, isTrue);
    });

    test('CI-15: упавший тест — имя, файл от корня и первая строка ошибки', () {
      final run = parseTestRun(
        recorded('engine_failure.json'),
        base: 'packages/tacho_engine',
      );

      expect(run.ok, isFalse);
      expect(run.total, 2);
      expect(run.failures, hasLength(1));
      final failure = run.failures.single;
      expect(failure.file, 'packages/tacho_engine/test/fail_test.dart');
      expect(failure.name, 'JRN-16: день из частей — сумма вождения');
      expect(failure.error, 'Expected: <3>');
    });

    test('CI-15: файл не загрузился — это падение, а не тест', () {
      final run = parseTestRun(
        recorded('engine_load_error.json'),
        base: 'packages/tacho_engine',
      );

      expect(run.total, 0);
      expect(
        run.failures.single.file,
        'packages/tacho_engine/test/'
        'broken_test.dart',
      );
      expect(run.failures.single.error, startsWith('Failed to load'));
    });

    test('CI-15: прогон без события done — оборвался, не зелёный', () {
      final lines = recorded('app_success.json').trim().split('\n');
      final aborted = lines.sublist(0, lines.length - 1).join('\n');

      final run = parseTestRun(aborted, base: 'app');

      expect(run.finished, isFalse);
      expect(run.ok, isFalse);
    });

    test('CI-15: строки не из JSON (вывод flutter) пропускаются', () {
      final run = parseTestRun(
        'Woah! You appear to be trying to run flutter as root.\n'
        '{не json\n${recorded('app_success.json')}',
        base: 'app',
      );

      expect(run.total, 4);
      expect(run.ok, isTrue);
    });
  });

  group('CI-15: покрытие', () {
    test('CI-15: считается по части пути без сгенерированного кода', () {
      final coverage = parseCoverage(_lcov, 'lib/data/');

      expect(coverage?.found, 100);
      expect(coverage?.hit, 90);
      expect(coverage?.percent, 90);
    });

    test('CI-15: нет строк для пути — покрытия нет', () {
      expect(parseCoverage(_lcov, 'lib/tachograph/'), isNull);
      expect(parseCoverage('', 'lib/'), isNull);
    });
  });

  group('CI-15: ID новых тестов из диффа', () {
    test('CI-15: только добавленные названия, начинающиеся с ID', () {
      const diff = '''
diff --git a/packages/tacho_engine/test/workday_test.dart b/packages/tacho_engine/test/workday_test.dart
--- a/packages/tacho_engine/test/workday_test.dart
+++ b/packages/tacho_engine/test/workday_test.dart
@@ -1,3 +1,12 @@
+// ENG-29 и ENG-30 — в комментарии не считаются
+  test('ENG-38: смена итогом и следующая — один день', () {});
+  test(
+    'ENG-38: отдых 9:00 — два дня',
+    () {},
+  );
+  testWidgets("JRN-16: день из частей", (tester) async {});
+  group('ENG-14 свойства', () {});
-  test('ENG-37: удалённый тест', () {});
   test('ENG-36: не изменён', () {});
+  test('L10N-10: новый язык', () {});
''';

      expect(addedTestIds(diff), ['ENG-14', 'ENG-38', 'JRN-16', 'L10N-10']);
    });
  });

  group('CI-15: блок «Проверки»', () {
    test('CI-15: всё зелёное — числа, пороги, ID и итог', () {
      final report = input(newTestIds: ['ENG-38', 'JRN-16']);

      expect(report.ok, isTrue);
      expect(
        renderReport(report),
        '### Проверки\n'
        '\n'
        '- dart format, analyze --fatal-infos: чисто\n'
        '- движок: 4 теста, покрытие lib 97.0 % (порог 95 %)\n'
        '- приложение: 4 теста, покрытие lib/data 85.0 % (порог 80 %)\n'
        '- сценарии без устройства: 4 теста\n'
        '- новые тесты с ID: ENG-38, JRN-16\n'
        '- итог: всё зелёное\n',
      );
    });

    test('CI-15: упавший тест — в списке с файлом, итог не зелёный', () {
      final report = input(
        engine: parseTestRun(
          recorded('engine_failure.json'),
          base: 'packages/tacho_engine',
        ),
      );

      final text = renderReport(report);

      expect(report.ok, isFalse);
      expect(text, contains('- движок: 2 теста, пропущено 1, **упало 1**'));
      expect(
        text,
        contains(
          '- `packages/tacho_engine/test/fail_test.dart`: '
          'JRN-16: день из частей — сумма вождения — `Expected: <3>`',
        ),
      );
      expect(text, contains('- итог: **есть ошибки**'));
    });

    test('CI-15: нет покрытия или ниже порога — не зелёное', () {
      final missing = input(dataCoverage: null);
      final low = input(engineCoverage: const Coverage(949, 1000));

      expect(missing.ok, isFalse);
      expect(
        renderReport(missing),
        contains('**нет покрытия lib/data** (порог 80 %)'),
      );
      expect(low.ok, isFalse);
      expect(
        renderReport(low),
        contains('покрытие lib 94.9 % (порог 95 %) — **ниже порога**'),
      );
    });

    test('CI-15: число тестов — по-русски', () {
      TestRun run(int total) =>
          TestRun(total: total, skipped: 0, failures: [], finished: true);
      String line(int total) =>
          renderReport(input(integration: run(total)))
              .split('\n')
              .firstWhere((l) => l.contains('сценарии'));

      expect(line(1), endsWith(': 1 тест'));
      expect(line(3), endsWith(': 3 теста'));
      expect(line(11), endsWith(': 11 тестов'));
      expect(line(22), endsWith(': 22 теста'));
      expect(line(112), endsWith(': 112 тестов'));
      expect(line(1521), endsWith(': 1521 тест'));
    });

    test('CI-15: нет вывода тестов — не зелёное', () {
      const report = AcceptanceInput(
        steps: [],
        engine: null,
        app: null,
        integration: null,
        engineCoverage: Coverage(1, 1),
        dataCoverage: Coverage(1, 1),
        newTestIds: [],
      );

      expect(report.ok, isFalse);
      expect(renderReport(report), contains('движок: **нет вывода тестов**'));
    });

    test('CI-15: упавший шаг — название, код и хвост лога', () {
      final steps = parseSteps(
        'Формат движка\t0\tengine-format.log\n'
        'Анализ приложения\t1\tapp-analyze.log\n',
        (file) => file == 'app-analyze.log'
            ? 'Analyzing app...\n\n'
                  'info • Missing documentation • lib/a.dart:3:1\n'
                  '1 issue found.\n'
            : '',
      );
      final report = input(steps: steps);

      final text = renderReport(report);

      expect(steps.first.ok, isTrue);
      expect(report.ok, isFalse);
      expect(
        text,
        contains(
          '- dart format, analyze --fatal-infos: **упало** — '
          'Анализ приложения',
        ),
      );
      expect(
        text,
        contains(
          '- Анализ приложения (код 1)\n'
          '  ```text\n'
          '  Analyzing app...\n'
          '  info • Missing documentation • lib/a.dart:3:1\n'
          '  1 issue found.\n'
          '  ```\n',
        ),
      );
    });
  });

  test('CI-15: папка с выводами читается целиком', () {
    final dir = Directory.systemTemp.createTempSync('acceptance');
    addTearDown(() => dir.deleteSync(recursive: true));
    void write(String name, String text) =>
        File('${dir.path}/$name').writeAsStringSync(text);
    write('steps.tsv', 'Формат движка\t0\tengine-format.log\n');
    write('engine.json', recorded('engine_success.json'));
    write('app.json', recorded('app_success.json'));
    write('integration.json', recorded('app_success.json'));
    write(
      'engine.lcov',
      'SF:/w/packages/tacho_engine/lib/a.dart\nLF:10\nLH:10\n',
    );
    write('app.lcov', _lcov);
    write('tests.diff', "+  test('ENG-38: x', () {});\n");

    final read = readInput(dir);

    expect(read.ok, isTrue);
    expect(read.engine?.total, 2);
    expect(read.dataCoverage?.percent, 90);
    expect(read.newTestIds, ['ENG-38']);
  });
}
