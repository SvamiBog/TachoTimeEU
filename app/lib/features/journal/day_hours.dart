/// The hours of a shift for the "By hours" chart in the day details: the
/// window on whole local hours, the hour marks, the stretches of every
/// activity and the infringements that began during the shift, numbered as
/// the chart marks them.
///
/// No rule lives here: what an infringement is and when it began is the
/// engine's `violationLog`; this only places the records and the results on
/// the time axis.
library;

import 'package:flutter/foundation.dart' show immutable;
import 'package:tacho_engine/tacho_engine.dart';

/// A stretch of one activity on the chart; an open one is going on now.
typedef HourStretch = ({
  DriverMode mode,
  DateTime start,
  DateTime end,
  bool ferry,
  bool open,
});

/// An infringement placed on the chart, with its number in the list below.
@immutable
class HourProblem {
  const new({
    required this.number,
    required this.violation,
    required this.end,
    required this.endsInShift,
    required this.ongoing,
  });

  /// Номер на диаграмме и в списке, с 1 — по порядку начала.
  final int number;
  final LoggedViolation violation;

  /// Конец отрезка на диаграмме: когда нарушения не стало, но не позже
  /// конца смены (у идущей смены — сейчас).
  final DateTime end;

  /// Нарушение кончилось в смене: можно показать «10:31 → 11:15». Иначе оно
  /// тянется дальше — суточное вождение до отдыха, недельное до конца недели.
  final bool endsInShift;

  /// Нарушение есть и сейчас: смена идёт, оно не устранено.
  final bool ongoing;

  /// Первая минута нарушения.
  DateTime get start => violation.at;
}

/// The chart of one shift: what the driver did hour by hour and where the
/// infringements were.
@immutable
class DayHours {
  const new _({
    required this.from,
    required this.to,
    required this.start,
    required this.end,
    required this.ongoing,
    required this.stretches,
    required this.problems,
  });

  /// Диаграмма смены [shift] из записей режимов. [now] — момент расчёта
  /// журнала: до него тянется идущая смена. [violations] — нарушения
  /// движка; на диаграмму попадают начатые в смене.
  factory of(
    Shift shift, {
    required DateTime now,
    List<LoggedViolation> violations = const [],
  }) {
    final start = shift.start;
    final end = shift.end ?? now;
    final from = floorToLocalHour(start);
    var to = ceilToLocalHour(end);
    if (!to.isAfter(from)) to = from.add(const Duration(hours: 1));
    final began = [
      for (final v in violations)
        if (!v.at.isBefore(start) && !v.at.isAfter(end)) v,
    ]..sort((a, b) => a.at.compareTo(b.at));
    return DayHours._(
      from: from,
      to: to,
      start: start,
      end: end,
      ongoing: shift.end == null,
      stretches: [
        for (final b in shift.blocks)
          if (b.end.isAfter(b.start) || b.open)
            (
              mode: b.mode,
              start: b.start,
              end: b.end,
              ferry: b.ferry,
              open: b.open,
            ),
      ],
      problems: [
        for (final (i, v) in began.indexed)
          _problem(i + 1, v, end, ongoing: shift.end == null),
      ],
    );
  }

  /// Начало окна диаграммы: целый местный час не позже начала смены.
  final DateTime from;

  /// Конец окна: целый местный час не раньше конца смены.
  final DateTime to;

  /// Начало смены.
  final DateTime start;

  /// Конец смены; у идущей — момент расчёта.
  final DateTime end;

  /// Смена идёт: её конец — «сейчас».
  final bool ongoing;

  /// Отрезки режимов по порядку, перерывы — отдыхом.
  final List<HourStretch> stretches;

  /// Нарушения, начатые в смене, по порядку начала.
  final List<HourProblem> problems;

  /// Шаги меток часов, из которых выбирается [stepFor].
  static const steps = [1, 2, 3, 4, 6, 12, 24];

  /// Место момента [t] на оси: 0 — начало окна, 1 — конец; вне окна —
  /// край.
  double position(DateTime t) {
    final total = to.difference(from).inMicroseconds;
    final at = t.difference(from).inMicroseconds;
    return (at / total).clamp(0.0, 1.0);
  }

  /// Наименьший шаг из [steps], при котором меток не больше [maxMarks].
  int stepFor(int maxMarks) {
    for (final step in steps) {
      if (marks(step).length <= maxMarks) return step;
    }
    return steps.last;
  }

  /// Метки на целых местных часах окна, кратных [step]: «06», «08», «10».
  List<DateTime> marks(int step) {
    final first = from.toLocal();
    final result = <DateTime>[];
    for (var k = 0; ; k++) {
      final t = DateTime(
        first.year,
        first.month,
        first.day,
        first.hour + k,
      ).toUtc();
      if (t.isAfter(to)) break;
      if (t.toLocal().hour % step == 0) result.add(t);
    }
    return result;
  }

  static HourProblem _problem(
    int number,
    LoggedViolation v,
    DateTime shiftEnd, {
    required bool ongoing,
  }) {
    final until = v.until;
    final endsInShift = until != null && !until.isAfter(shiftEnd);
    return HourProblem(
      number: number,
      violation: v,
      end: endsInShift ? until : shiftEnd,
      endsInShift: endsInShift,
      ongoing: ongoing && until == null,
    );
  }
}

/// Целый местный час не позже [t], в UTC.
DateTime floorToLocalHour(DateTime t) {
  final local = t.toLocal();
  return DateTime(local.year, local.month, local.day, local.hour).toUtc();
}

/// Целый местный час не раньше [t], в UTC.
DateTime ceilToLocalHour(DateTime t) {
  final floor = floorToLocalHour(t);
  if (!floor.isBefore(t)) return floor;
  final local = floor.toLocal();
  return DateTime(local.year, local.month, local.day, local.hour + 1).toUtc();
}
