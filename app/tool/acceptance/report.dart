/// Morning acceptance report of a night run (EN01.2,
/// `docs/backlog/night-run.md`).
///
/// ```sh
/// dart run tool/acceptance/report.dart <out dir>
/// ```
///
/// Reads what `tool/acceptance_report.sh` (repository root) left in
/// `<out dir>`: `steps.tsv` (label, exit code, log file of each format,
/// analyze and pub get step), the JSON reporter output of the engine, app and
/// device-free integration runs (`engine.json`, `app.json`,
/// `integration.json`), the lcov reports (`engine.lcov`, `app.lcov`) and the
/// branch diff of the test files (`tests.diff`). Prints the Markdown checks
/// block for the PR description and exits with 1 when anything failed:
/// a step, a test, a run that did not finish, or coverage below the
/// threshold or missing.
library;

import 'dart:convert';
import 'dart:io';

/// Порог покрытия движка, % строк `lib/` (CI-02).
const engineCoverageMin = 95.0;

/// Порог покрытия приложения, % строк `lib/data/` (CI-02).
const dataCoverageMin = 80.0;

/// Сколько последних строк лога упавшего шага показать в отчёте.
const _logTail = 5;

/// Длина первой строки ошибки теста в отчёте.
const _errorWidth = 160;

/// Название теста с ID в начале (`docs/testing.md`) в строке кода: после
/// `test(`, `testWidgets(`, `group(` или в начале строки — когда название
/// перенесено на следующую строку. Строки с ID внутри других строк (данные
/// тестов, ожидания) не в счёт.
final _testName = RegExp(
  '^\\s*(?:(?:test|testWidgets|group)\\w*\\(\\s*)?[\'"]'
  '($_id(?:,\\s*$_id)*)\\b',
);

/// ID теста: серия и номер (`ENG-38`, `L10N-09`).
const _id = r'[A-Z][A-Z0-9]{1,4}-\d{2}';

/// One failed test, or a test file that did not load.
class TestFailure {
  const new({required this.file, required this.name, required this.error});

  /// Файл теста от корня репозитория.
  final String file;

  /// Название теста с группами; у незагрузившегося файла — «loading …».
  final String name;

  /// Первая строка ошибки.
  final String error;
}

/// One test run read from the JSON reporter of `dart test` or `flutter test`.
class TestRun {
  const new({
    required this.total,
    required this.skipped,
    required this.failures,
    required this.finished,
    this.success = true,
  });

  /// Тесты без служебных «loading …», которые прошли успешно.
  final int total;

  /// Из них пропущены (`skip`).
  final int skipped;

  final List<TestFailure> failures;

  /// В выводе есть событие `done`: прогон дошёл до конца, а не оборвался.
  final bool finished;

  /// Итог прогона из события `done`: false — раннер счёл прогон неудачным,
  /// даже если упавших тестов в выводе нет.
  final bool success;

  /// Зелёный — дошёл до конца, успешен, без падений и хотя бы один тест
  /// прошёл: пустой прогон («No tests ran») — не зелёный.
  bool get ok => finished && success && failures.isEmpty && total > 0;
}

/// Line coverage of the files under one path.
class Coverage {
  const new(this.hit, this.found);

  final int hit;
  final int found;

  double get percent => 100 * hit / found;
}

/// Result of one shell step: format, analyze, pub get.
class StepResult {
  const new(this.label, this.exitCode, this.log);

  final String label;
  final int exitCode;

  /// Последние строки лога — только для упавшего шага.
  final List<String> log;

  bool get ok => exitCode == 0;
}

/// Разбирает вывод репортёра JSON. [base] — папка пакета от корня
/// репозитория (`app`, `packages/tacho_engine`): `flutter test` пишет пути
/// абсолютными, `dart test` — от папки пакета, в отчёте — от корня.
TestRun parseTestRun(String log, {required String base}) {
  final suites = <int, String>{};
  final names = <int, String>{};
  final suiteOf = <int, int>{};
  final errors = <int, String>{};
  // Виджет-тест пишет причину в вывод, а в ошибке — «See exception logs»
  final printed = <int, String>{};
  final failures = <TestFailure>[];
  var total = 0;
  var skipped = 0;
  var finished = false;
  var success = false;

  for (final line in const LineSplitter().convert(log)) {
    final event = _decode(line);
    if (event == null) continue;
    switch (event['type']) {
      case 'suite':
        final suite = event['suite']! as Map<String, Object?>;
        suites[suite['id']! as int] = _displayPath(
          suite['path']! as String,
          base,
        );
      case 'testStart':
        final test = event['test']! as Map<String, Object?>;
        final id = test['id']! as int;
        names[id] = test['name']! as String;
        suiteOf[id] = test['suiteID']! as int;
      case 'print':
        final message = event['message'];
        if (message is String && message.contains(_flutterException)) {
          printed.putIfAbsent(event['testID']! as int, () => message);
        }
      case 'error':
        // Первая ошибка теста — причина, следующие обычно её следствие.
        final id = event['testID']! as int;
        errors.putIfAbsent(
          id,
          () => _reason(event['error']! as String, printed[id]),
        );
      case 'testDone':
        final id = event['testID']! as int;
        final name = names[id] ?? '?';
        final loading = name.startsWith('loading ');
        if (event['result'] != 'success') {
          failures.add(
            TestFailure(
              file: suites[suiteOf[id]] ?? '?',
              name: name,
              error: errors[id] ?? '',
            ),
          );
        } else if (event['hidden'] != true && !loading) {
          total++;
          if (event['skipped'] == true) skipped++;
        }
      case 'done':
        finished = true;
        success = event['success'] == true;
    }
  }
  return TestRun(
    total: total,
    skipped: skipped,
    failures: failures,
    finished: finished,
    success: success,
  );
}

Map<String, Object?>? _decode(String line) {
  if (!line.startsWith('{')) return null;
  try {
    return jsonDecode(line) as Map<String, Object?>;
  } on FormatException {
    return null;
  }
}

String _displayPath(String path, String base) {
  final normalized = path.replaceAll(r'\', '/');
  if (!normalized.startsWith('/') && !normalized.contains(':/')) {
    return '$base/$normalized';
  }
  // Абсолютный путь: от папки тестов пакета — папка с тем же именем выше
  // по пути или внутри тестов не мешает
  for (final folder in ['test', 'integration_test']) {
    final at = normalized.indexOf('/$base/$folder/');
    if (at >= 0) return normalized.substring(at + 1);
  }
  return normalized;
}

/// Заголовок исключения, которое flutter_test печатает перед ошибкой
/// «Test failed. See exception logs above.».
const _flutterException = 'EXCEPTION CAUGHT BY FLUTTER TEST FRAMEWORK';

/// Причина падения: первая строка ошибки, а у виджет-теста — «Expected: …;
/// Actual: …» или первая строка исключения из напечатанного [printed].
String _reason(String error, String? printed) {
  if (printed == null || !error.startsWith('Test failed.')) {
    return _firstLine(error);
  }
  final lines = [
    for (final l in printed.split('\n'))
      if (l.trim().isNotEmpty) l.trim(),
  ];
  final expected = lines.indexWhere((l) => l.startsWith('Expected:'));
  if (expected >= 0) {
    final actual = expected + 1 < lines.length ? lines[expected + 1] : '';
    return _firstLine(
      actual.startsWith('Actual:')
          ? '${lines[expected]}; $actual'
          : lines[expected],
    );
  }
  final thrown = lines.indexWhere((l) => l.contains('was thrown'));
  return _firstLine(
    thrown >= 0 && thrown + 1 < lines.length ? lines[thrown + 1] : error,
  );
}

String _firstLine(String text) {
  final line = text.trim().split('\n').first.trim();
  return line.length <= _errorWidth
      ? line
      : '${line.substring(0, _errorWidth)}…';
}

/// Покрытие строк файлов, в пути которых есть [part], как в
/// `packages/tacho_engine/tool/check_coverage.dart` (CI-02): сгенерированный
/// код не считается. Нет таких строк — null.
Coverage? parseCoverage(String lcov, String part) {
  var found = 0;
  var hit = 0;
  var include = false;
  for (final line in const LineSplitter().convert(lcov)) {
    if (line.startsWith('SF:')) {
      final path = line.substring(3).replaceAll(r'\', '/');
      include =
          path.contains(part) &&
          !path.endsWith('.g.dart') &&
          !path.endsWith('.steps.dart');
    } else if (include && line.startsWith('LF:')) {
      found += int.parse(line.substring(3));
    } else if (include && line.startsWith('LH:')) {
      hit += int.parse(line.substring(3));
    }
  }
  return found == 0 ? null : Coverage(hit, found);
}

/// ID тестов, названия которых появились в диффе ветки: добавленные строки
/// с названием теста, которое начинается с ID (`test('ENG-38: …'`). Без
/// повторов, по порядку.
List<String> addedTestIds(String diff) {
  final ids = <String>{};
  for (final line in const LineSplitter().convert(diff)) {
    if (!line.startsWith('+') || line.startsWith('+++')) continue;
    final match = _testName.firstMatch(line.substring(1));
    if (match != null) ids.addAll(match[1]!.split(RegExp(r',\s*')));
  }
  return ids.toList()..sort(_compareIds);
}

int _compareIds(String a, String b) {
  final [seriesA, numberA] = a.split('-');
  final [seriesB, numberB] = b.split('-');
  final bySeries = seriesA.compareTo(seriesB);
  return bySeries != 0
      ? bySeries
      : int.parse(numberA).compareTo(int.parse(numberB));
}

/// Строки `steps.tsv`: название, код выхода и файл лога через табуляцию.
/// [readLog] читает лог упавшего шага.
List<StepResult> parseSteps(String tsv, String Function(String file) readLog) =>
    [
      for (final line in const LineSplitter().convert(tsv))
        if (line.trim().isNotEmpty) _step(line.split('\t'), readLog),
    ];

StepResult _step(List<String> cells, String Function(String) readLog) {
  final code = int.tryParse(cells.length > 1 ? cells[1] : '') ?? 1;
  if (code == 0 || cells.length < 3) return StepResult(cells[0], code, []);
  final lines = const LineSplitter()
      .convert(readLog(cells[2]))
      .where((l) => l.trim().isNotEmpty)
      .toList();
  final tail = lines.length > _logTail
      ? lines.sublist(lines.length - _logTail)
      : lines;
  return StepResult(cells[0], code, tail);
}

/// Everything the report is built from; null — the output is missing.
class AcceptanceInput {
  const new({
    required this.steps,
    required this.engine,
    required this.app,
    required this.integration,
    required this.engineCoverage,
    required this.dataCoverage,
    required this.newTestIds,
  });

  final List<StepResult> steps;
  final TestRun? engine;
  final TestRun? app;
  final TestRun? integration;
  final Coverage? engineCoverage;
  final Coverage? dataCoverage;

  /// null — дифф ветки против `main` не получен.
  final List<String>? newTestIds;

  bool get ok =>
      steps.isNotEmpty &&
      steps.every((s) => s.ok) &&
      [engine, app, integration].every((r) => r != null && r.ok) &&
      _meets(engineCoverage, engineCoverageMin) &&
      _meets(dataCoverage, dataCoverageMin);
}

bool _meets(Coverage? coverage, double min) =>
    coverage != null && coverage.percent >= min;

/// Блок «Проверки» для описания PR (шаблон — `docs/backlog/night-run.md`).
String renderReport(AcceptanceInput input) {
  final failedSteps = input.steps.where((s) => !s.ok).toList();
  final out = StringBuffer()
    ..writeln('### Проверки')
    ..writeln()
    ..writeln(
      input.steps.isEmpty
          ? '- dart format, analyze --fatal-infos: **нет вывода шагов**'
          : failedSteps.isEmpty
          ? '- dart format, analyze --fatal-infos: чисто'
          : '- dart format, analyze --fatal-infos: **упало** — '
                '${failedSteps.map((s) => s.label).join(', ')}',
    )
    ..writeln(
      '- движок: ${_run(input.engine)}, '
      '${_coverage(input.engineCoverage, 'lib', engineCoverageMin)}',
    )
    ..writeln(
      '- приложение: ${_run(input.app)}, '
      '${_coverage(input.dataCoverage, 'lib/data', dataCoverageMin)}',
    )
    ..writeln('- сценарии без устройства: ${_run(input.integration)}')
    ..writeln(
      '- новые тесты с ID: '
      '${_ids(input.newTestIds)}',
    )
    ..writeln(
      input.ok ? '- итог: всё зелёное' : '- итог: **есть ошибки** — ниже',
    );

  final failures = [
    for (final run in [input.engine, input.app, input.integration])
      ...?run?.failures,
  ];
  if (failures.isNotEmpty) {
    out
      ..writeln()
      ..writeln('Упавшие тесты:');
    for (final f in failures) {
      final error = f.error.isEmpty ? '' : ' — `${_code(f.error)}`';
      out.writeln('- `${f.file}`: ${f.name}$error');
    }
  }
  if (failedSteps.isNotEmpty) {
    out
      ..writeln()
      ..writeln('Упавшие шаги:');
    for (final s in failedSteps) {
      out.writeln('- ${s.label} (код ${s.exitCode})');
      if (s.log.isNotEmpty) {
        out
          ..writeln('  ```text')
          ..writeAll(s.log.map((l) => '  $l\n'))
          ..writeln('  ```');
      }
    }
  }
  return out.toString();
}

String _ids(List<String>? ids) => switch (ids) {
  null => '**не удалось сравнить ветку с main**',
  [] => 'нет',
  _ => ids.join(', '),
};

String _run(TestRun? run) {
  if (run == null) return '**нет вывода тестов**';
  final skipped = run.skipped == 0 ? '' : ', пропущено ${run.skipped}';
  final failed = run.failures.isEmpty
      ? ''
      : ', **упало ${run.failures.length}**';
  final aborted = !run.finished
      ? ', **прогон оборвался**'
      : run.total == 0
      ? ', **тесты не запускались**'
      : !run.success && run.failures.isEmpty
      ? ', **раннер сообщил о неудаче**'
      : '';
  return '${_tests(run.total)}$skipped$failed$aborted';
}

/// «1 тест», «2 теста», «5 тестов».
String _tests(int n) {
  final (ones, tens) = (n % 10, n % 100);
  final word = ones == 1 && tens != 11
      ? 'тест'
      : ones >= 2 && ones <= 4 && (tens < 12 || tens > 14)
      ? 'теста'
      : 'тестов';
  return '$n $word';
}

String _coverage(Coverage? coverage, String part, double min) {
  final threshold = '(порог ${min.toStringAsFixed(0)} %)';
  if (coverage == null) return '**нет покрытия $part** $threshold';
  final percent = '${coverage.percent.toStringAsFixed(1)} %';
  final below = coverage.percent < min ? ' — **ниже порога**' : '';
  return 'покрытие $part $percent $threshold$below';
}

/// Обратные кавычки внутри `кода` Markdown ломают разметку.
String _code(String text) => text.replaceAll('`', "'");

/// Читает выводы из папки [dir]; нет файла — null.
AcceptanceInput readInput(Directory dir) {
  String? read(String name) {
    final file = File('${dir.path}/$name');
    return file.existsSync() ? file.readAsStringSync() : null;
  }

  TestRun? run(String name, String base) {
    final log = read(name);
    return log == null ? null : parseTestRun(log, base: base);
  }

  Coverage? coverage(String name, String part) {
    final lcov = read(name);
    return lcov == null ? null : parseCoverage(lcov, part);
  }

  return AcceptanceInput(
    steps: parseSteps(read('steps.tsv') ?? '', (file) => read(file) ?? ''),
    engine: run('engine.json', 'packages/tacho_engine'),
    app: run('app.json', 'app'),
    integration: run('integration.json', 'app'),
    engineCoverage: coverage('engine.lcov', 'lib/'),
    dataCoverage: coverage('app.lcov', 'lib/data/'),
    newTestIds: switch (read('tests.diff')) {
      final diff? => addedTestIds(diff),
      null => null,
    },
  );
}

void main(List<String> args) {
  if (args.length != 1) {
    stderr.writeln('dart run tool/acceptance/report.dart <папка с выводами>');
    exit(64);
  }
  final input = readInput(Directory(args.single));
  stdout.write(renderReport(input));
  if (!input.ok) exit(1);
}
