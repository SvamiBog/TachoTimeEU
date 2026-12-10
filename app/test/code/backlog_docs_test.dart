// DOC-08 (docs/testing.md): структура бэклога docs/backlog/ (EN01.3), на
// которую опирается ночной прогон агента (docs/backlog/night-run.md). У
// каждого файла эпика — шапка с допустимым статусом и разделы, ID историй и
// задач уникальны и начинаются с ID эпика, эпики из «Зависит от» есть,
// таблица README и файлы эпиков совпадают, относительные ссылки
// открываются.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

const _backlog = '../docs/backlog';

const _header = '| Тип | Фаза | Статус | Зависит от | Размер | Кто нужен |';

/// Разделы эпика, который можно брать в ночь (у черновика их может не быть).
const _sections = ['## Истории', '## Тесты', '## Критерии приёмки эпика'];

/// Статус «черновик»: только цель и истории (README, «Статусы эпика»).
const _draft = 'черновик';

final _epicFile = RegExp(r'^(EN?\d{2})-[a-z0-9-]+\.md$');
final _epicId = RegExp(r'\bEN?\d{2}\b');
final _epicSection = RegExp(r'^## (EN?\d{2})\. ', multiLine: true);
final _story = RegExp(r'^### (EN?\d{2})\.(\d+)\. ', multiLine: true);
final _task = RegExp(r'^\s*- \[[ x]\] (EN?\d{2}\.\d+)\.\d+ ', multiLine: true);
final _taskId = RegExp(
  r'^\s*- \[[ x]\] (EN?\d{2}\.\d+\.\d+) ',
  multiLine: true,
);
final _readmeRow = RegExp(r'^\| \[([^\]]+)\]\((epics/[^)]+)\) \|(.*)$');
final _link = RegExp(r'\[[^\]]*\]\(([^)\s]+)\)');

/// Статусы из таблицы «Статусы эпика» README: первая колонка.
List<String> statusesOf(String readme) {
  final start = readme.indexOf('## Статусы эпика');
  final end = readme.indexOf('\n## ', start + 1);
  return [
    for (final line in readme.substring(start, end).split('\n'))
      if (line.startsWith('| ') &&
          !line.startsWith('| Статус') &&
          !line.startsWith('|---'))
        line.split('|')[1].trim(),
  ]..sort((a, b) => b.length.compareTo(a.length));
}

/// Статус — первые слова ячейки; после них — пусто, скобка, «;» или «,».
String? statusIn(String cell, List<String> statuses) {
  for (final s in statuses) {
    if (cell == s || RegExp('^${RegExp.escape(s)}[ ;,(]').hasMatch(cell)) {
      return s;
    }
  }
  return null;
}

/// Ячейки строки таблицы Markdown без крайних `|`.
List<String> cells(String row) {
  final parts = row.split('|');
  return [for (final p in parts.sublist(1, parts.length - 1)) p.trim()];
}

/// Проблемы одного файла эпика: шапка, статус, разделы, ID историй и задач.
/// [known] — все ID эпиков бэклога, [seen] — ID историй и задач, уже
/// встреченные в других файлах.
List<String> epicProblems(
  String name,
  String text,
  List<String> statuses,
  Set<String> known,
  Set<String> seen,
) {
  final problems = <String>[];
  final match = _epicFile.firstMatch(name);
  if (match == null) return ['$name: имя не «<ID>-<латиница>.md»'];
  final id = match[1]!;
  final lines = text.split('\n');
  if (!lines.first.startsWith('# $id')) {
    problems.add('$name: заголовок не начинается с «# $id»');
  }
  final headerAt = lines.indexOf(_header);
  if (headerAt < 0 || headerAt + 2 >= lines.length) {
    return [...problems, '$name: нет шапки «$_header»'];
  }
  final row = cells(lines[headerAt + 2]);
  if (row.length != 6) {
    return [...problems, '$name: в строке шапки не 6 ячеек'];
  }
  final status = statusIn(row[2], statuses);
  if (status == null) {
    problems.add('$name: статус «${row[2]}» не из списка README');
  }
  for (final dep in _epicId.allMatches(row[3])) {
    if (!known.contains(dep[0])) {
      problems.add('$name: «Зависит от» — нет эпика ${dep[0]}');
    }
  }
  if (status != _draft) {
    for (final s in _sections) {
      if (!lines.contains(s)) problems.add('$name: нет раздела «$s»');
    }
  }

  // В файле кандидатов несколько эпиков: каждый — раздел «## E21. …».
  final own = {id, for (final m in _epicSection.allMatches(text)) m[1]!};
  final stories = <String>{};
  for (final m in _story.allMatches(text)) {
    final story = '${m[1]}.${m[2]}';
    if (!own.contains(m[1])) {
      problems.add('$name: история $story не из эпика $id');
    }
    if (!stories.add(story) || !seen.add(story)) {
      problems.add('$name: история $story повторяется');
    }
  }
  for (final m in _task.allMatches(text)) {
    if (!stories.contains(m[1])) {
      problems.add('$name: задача из ${m[1]} — такой истории в файле нет');
    }
  }
  for (final m in _taskId.allMatches(text)) {
    if (!seen.add(m[1]!)) problems.add('$name: задача ${m[1]} повторяется');
  }
  return problems;
}

/// Таблица эпиков README против файлов: каждый файл в таблице, каждая
/// строка ведёт на файл, статус в таблице — как в шапке файла.
List<String> indexProblems(
  String readme,
  Map<String, String> epics,
  List<String> statuses,
) {
  final problems = <String>[];
  final linked = <String>{};
  for (final line in readme.split('\n')) {
    final m = _readmeRow.firstMatch(line);
    if (m == null) continue;
    final file = m[2]!.substring('epics/'.length);
    linked.add(file);
    final text = epics[file];
    if (text == null) {
      problems.add('README: ${m[1]} ведёт на ${m[2]} — файла нет');
      continue;
    }
    final row = cells(line);
    final inReadme = row.length > 5 ? statusIn(row[5], statuses) : null;
    final header = text.split('\n').indexOf(_header);
    final inFile = header < 0
        ? null
        : statusIn(cells(text.split('\n')[header + 2])[2], statuses);
    if (inReadme != inFile) {
      problems.add('README: статус ${m[1]} «$inReadme», в файле — «$inFile»');
    }
  }
  for (final file in epics.keys) {
    if (!linked.contains(file)) problems.add('README: нет строки для $file');
  }
  return problems;
}

/// Относительные ссылки файла, которые никуда не ведут; код в ``` не
/// проверяется. [exists] — есть ли файл или папка по пути от файла.
List<String> linkProblems(
  String name,
  String text,
  bool Function(String target) exists,
) {
  final problems = <String>[];
  var fenced = false;
  for (final (i, line) in text.split('\n').indexed) {
    if (line.trimLeft().startsWith('```')) fenced = !fenced;
    if (fenced) continue;
    for (final m in _link.allMatches(line)) {
      final target = m[1]!.split('#').first;
      if (target.isEmpty ||
          target.contains('://') ||
          target.startsWith('mailto:')) {
        continue;
      }
      if (!exists(target)) problems.add('$name:${i + 1}: нет «$target»');
    }
  }
  return problems;
}

Map<String, String> _epicFiles() => {
  for (final f in Directory('$_backlog/epics').listSync())
    if (f is File && f.path.endsWith('.md'))
      f.uri.pathSegments.last: f.readAsStringSync(),
};

Set<String> _knownIds(Map<String, String> epics) => {
  for (final MapEntry(:key, :value) in epics.entries) ...[
    ?_epicFile.firstMatch(key)?[1],
    for (final m in _epicSection.allMatches(value)) m[1]!,
  ],
};

const _readmeSample = '''
## Статусы эпика

| Статус | Значит |
|---|---|
| готов | можно |
| ждёт решения | выбор |
| черновик | цель |

## Эпики

| ID | Эпик | Тип | Фаза | Волна | Статус | Зависит от | Размер |
|---|---|---|---|---|---|---|---|
| [E01](epics/E01-a.md) | А | E | 4 | 0 | готов | — | S |
''';

String _epicSample({
  String status = 'готов',
  String deps = '—',
  String stories = '### E01.1. А\n- [ ] E01.1.1 задача\n',
}) =>
    '''
# E01. А

$_header
|---|---|---|---|---|---|
| бизнес | 4 | $status | $deps | S | — |

## Истории
$stories
## Тесты

## Критерии приёмки эпика
''';

void main() {
  final statuses = statusesOf(_readmeSample);

  test('DOC-08: статусы — из README, уточнение после статуса допустимо', () {
    expect(statusIn('ждёт решения; E08.1 — готов', statuses), 'ждёт решения');
    expect(statusIn('готов (EN02.1–EN02.3)', statuses), 'готов');
    expect(statusIn('готов, после релиза', statuses), 'готов');
    expect(statusIn('готовый', statuses), isNull);
    expect(statusIn('сделан', statuses), isNull);
  });

  test('DOC-08: правило срабатывает на сломанном эпике', () {
    List<String> check(String name, String text) =>
        epicProblems(name, text, statuses, {'E01'}, {});

    expect(check('E01-a.md', _epicSample()), isEmpty);
    expect(check('E01_a.md', _epicSample()), [
      'E01_a.md: имя не «<ID>-<латиница>.md»',
    ]);
    expect(check('E01-a.md', _epicSample(status: 'почти готов')), [
      'E01-a.md: статус «почти готов» не из списка README',
    ]);
    expect(check('E01-a.md', _epicSample(deps: 'EN09')), [
      'E01-a.md: «Зависит от» — нет эпика EN09',
    ]);
    expect(
      check(
        'E01-a.md',
        _epicSample(
          stories:
              '### E01.1. А\n### E01.1. Б\n### E02.1. В\n'
              '- [ ] E01.1.1 а\n- [x] E01.1.1 б\n- [ ] E01.2.1 в\n',
        ),
      ),
      [
        'E01-a.md: история E01.1 повторяется',
        'E01-a.md: история E02.1 не из эпика E01',
        'E01-a.md: задача из E01.2 — такой истории в файле нет',
        'E01-a.md: задача E01.1.1 повторяется',
      ],
    );
    expect(check('E01-a.md', _epicSample().replaceFirst('## Тесты\n', '')), [
      'E01-a.md: нет раздела «## Тесты»',
    ]);
    expect(
      check(
        'E01-a.md',
        _epicSample(status: 'черновик').replaceFirst('## Тесты\n', ''),
      ),
      isEmpty,
    );
  });

  test('DOC-08: таблица README и файлы эпиков совпадают', () {
    expect(
      indexProblems(_readmeSample, {'E01-a.md': _epicSample()}, statuses),
      isEmpty,
    );
    expect(
      indexProblems(_readmeSample, {
        'E01-a.md': _epicSample(status: 'ждёт решения'),
        'E02-b.md': _epicSample(),
      }, statuses),
      [
        'README: статус E01 «готов», в файле — «ждёт решения»',
        'README: нет строки для E02-b.md',
      ],
    );
    expect(indexProblems(_readmeSample, {}, statuses), [
      'README: E01 ведёт на epics/E01-a.md — файла нет',
    ]);
  });

  test('DOC-08: сломанная относительная ссылка роняет проверку', () {
    const text =
        '[есть](night-run.md) [якорь](#a) [сайт](https://x.eu)\n'
        '```\n[в коде](nowhere.md)\n```\n'
        '[нет](epics/E99-x.md#a)';

    expect(linkProblems('README.md', text, (t) => t == 'night-run.md'), [
      'README.md:5: нет «epics/E99-x.md»',
    ]);
  });

  test('DOC-08: бэклог проекта цел', () {
    final readme = File('$_backlog/README.md').readAsStringSync();
    final all = statusesOf(readme);
    expect(all, containsAll(['готов', 'черновик', 'сделано', 'в работе']));
    final epics = _epicFiles();
    expect(epics.keys, contains('EN01-night-pipeline.md'));
    final known = _knownIds(epics);
    final seen = <String>{};

    final problems = [
      for (final name in epics.keys.toList()..sort())
        ...epicProblems(name, epics[name]!, all, known, seen),
      ...indexProblems(readme, epics, all),
      for (final f in Directory(_backlog).listSync(recursive: true))
        if (f is File && f.path.endsWith('.md'))
          ...linkProblems(f.path, f.readAsStringSync(), (target) {
            final path = '${f.parent.path}/$target';
            return File(path).existsSync() || Directory(path).existsSync();
          }),
    ];

    expect(problems, isEmpty, reason: problems.join('\n'));
  });
}
