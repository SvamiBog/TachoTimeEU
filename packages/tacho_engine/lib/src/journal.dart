/// The driver's journal: shifts from records and manual shifts grouped into
/// working days and weeks, with the totals and highlights the journal screen
/// and the report show.
library;

import 'package:meta/meta.dart';
import 'package:tacho_engine/src/compliance.dart';
import 'package:tacho_engine/src/compliance_log.dart';
import 'package:tacho_engine/src/eu_limits.dart';
import 'package:tacho_engine/src/infringement.dart';
import 'package:tacho_engine/src/manual_rest.dart';
import 'package:tacho_engine/src/manual_shift.dart';
import 'package:tacho_engine/src/shift_route.dart';
import 'package:tacho_engine/src/shifts.dart';
import 'package:tacho_engine/src/time.dart';
import 'package:tacho_engine/src/weekly_rest_right.dart';

/// Highlight of a journal value, as in the design: fine, warning, bad.
enum JournalLevel { ok, warn, bad }

/// The rest after a shift, as the journal shows it.
@immutable
class JournalRest {
  const new({
    required this.kind,
    required this.duration,
    required this.ongoing,
    required this.split,
    required this.status,
    this.continuesDay = false,
  });

  final RestKind kind;
  final Duration duration;
  final bool ongoing;

  /// Раздельный отдых 3 + 9: в рабочем дне был отдых от 3 ч.
  final bool split;

  /// null — отдыха нет, он ещё идёт или день не закончил ([continuesDay]).
  final RestStatus? status;

  /// Отдых после ручной смены короче 9 ч: следующая смена продолжает тот же
  /// рабочий день (ENG-29). Это перерыв по ст. 7 (от 3 ч — первая часть
  /// раздельного отдыха), а не суточный отдых, и статуса у него нет.
  final bool continuesDay;

  /// Отдых длится 24 ч и больше — недельный по длительности, какой бы вид ни
  /// выбрал водитель (`RestPeriod.isWeekly`); короче — вид такой, как
  /// отмечен.
  bool get weeklyByLength => duration >= EuLimits.weeklyRestReduced;

  /// Регламент отдыха после смены — им отвечает недостаточный отдых.
  String get regulation => drivingTimesRegulation;

  /// Статья: недельный отдых — ст. 8(6), суточный — ст. 8(2).
  String get article => kind == RestKind.weekly ? '8(6)' : '8(2)';
}

/// A shift in the journal: worked out from records or entered by hand.
@immutable
class JournalShift {
  const new({
    required this.recorded,
    required this.manual,
    required this.start,
    required this.end,
    required this.driving,
    required this.otherWork,
    required this.availability,
    required this.breaks,
    required this.span,
    required this.continuousDrivingAtEnd,
    required this.rest,
    required this.live,
    required this.restEnd,
    required this.driveLevel,
    required this.spanLevel,
    required this.restLevel,
  });

  /// Смена из записей режимов; null — ручная.
  final Shift? recorded;

  /// Смена, внесённая итогами; null — из записей.
  final ManualShift? manual;

  final DateTime start;
  final DateTime? end;
  final Duration driving;
  final Duration otherWork;
  final Duration availability;
  final Duration breaks;

  /// Рабочий день: от начала смены до её конца (или до сейчас).
  final Duration span;
  final Duration continuousDrivingAtEnd;
  final JournalRest rest;

  /// Смена «живая»: идёт сейчас или после неё идёт отдых. Её правки меняют
  /// записи режимов, остальные смены можно сохранить как ручные.
  final bool live;

  /// Конец отдыха после смены (начало следующей), если он завершён.
  final DateTime? restEnd;

  /// 10 ч вождения — плохо, больше 9 ч — продление.
  final JournalLevel driveLevel;

  /// Больше 15 ч — плохо, больше 13 ч — только при сокращённом отдыхе
  /// (экипаж — 21 ч и 19 ч).
  final JournalLevel spanLevel;
  final JournalLevel restLevel;
}

/// A working day in the journal: one shift, or several when the rest after a
/// manual shift was shorter than 9 h and the next shift went on with the same
/// day (ENG-29). Totals and highlights are the day's; the rest after the day
/// is the rest after its last part. As on the home screen, only a manual
/// shift is continued: a recorded shift ends with a rest of 9 h or more by
/// definition. In a corrupted journal with two manual shifts overlapping
/// before one shift, the farther one keeps a day of its own (`ManualDays`).
@immutable
class JournalDay {
  const new({
    required this.parts,
    required this.driveLevel,
    required this.spanLevel,
  });

  /// Смены дня по порядку, от первой к последней; хотя бы одна. Отдых после
  /// каждой, кроме последней, — перерыв ([JournalRest.continuesDay]).
  final List<JournalShift> parts;

  /// По вождению за день: 10 ч — плохо, больше 9 ч — продление.
  final JournalLevel driveLevel;

  /// По длительности дня: больше 15 ч — плохо, больше 13 ч — только при
  /// сокращённом отдыхе (экипаж — 21 ч и 19 ч).
  final JournalLevel spanLevel;

  JournalShift get last => parts.last;

  /// Начало дня — начало первой части; по нему день относится к неделе
  /// (ENG-30).
  DateTime get start => parts.first.start;

  /// Конец последней части; null — она идёт.
  DateTime? get end => last.end;

  Duration get driving => _sum((p) => p.driving);
  Duration get otherWork => _sum((p) => p.otherWork);
  Duration get availability => _sum((p) => p.availability);

  /// Перерывы в частях и отдых между частями.
  Duration get breaks =>
      _sum((p) => p.breaks) +
      parts
          .take(parts.length - 1)
          .fold(Duration.zero, (sum, p) => sum + p.rest.duration);

  /// От начала первой части до конца последней (или до сейчас).
  Duration get span => durationBetween(start, last.start) + last.span;

  Duration get continuousDrivingAtEnd => last.continuousDrivingAtEnd;

  /// Отдых после дня — после последней части, в окне от начала дня.
  JournalRest get rest => last.rest;
  JournalLevel get restLevel => last.restLevel;

  /// День идёт или после него идёт отдых.
  bool get live => last.live;

  /// Конец отдыха после дня (начало следующего), если он завершён.
  DateTime? get restEnd => last.restEnd;

  Duration _sum(Duration Function(JournalShift p) of) =>
      parts.fold(Duration.zero, (sum, p) => sum + of(p));
}

/// A journal week, starting Monday 00:00 UTC.
@immutable
class JournalWeek {
  const new({
    required this.start,
    required this.isCurrent,
    required this.driving,
    required this.fortnightDriving,
    required this.shifts,
    required this.days,
    required this.weeklyRests,
  });

  final DateTime start;
  final bool isCurrent;

  /// Вождение за неделю — точно по отрезкам, даже если смена переходит
  /// через полночь понедельника.
  final Duration driving;

  /// Вождение за эту и прошлую неделю (лимит 90 ч).
  final Duration fortnightDriving;

  /// Больше 56 ч за неделю — плохо (ст. 6(2)).
  JournalLevel get drivingLevel =>
      driving > EuLimits.weeklyDriving ? JournalLevel.bad : JournalLevel.ok;

  /// Больше 90 ч за две недели — плохо (ст. 6(3)).
  JournalLevel get fortnightLevel =>
      fortnightDriving > EuLimits.fortnightDriving
      ? JournalLevel.bad
      : JournalLevel.ok;

  /// Смены, начавшиеся на этой неделе, от новых к старым.
  final List<JournalShift> shifts;

  /// Рабочие дни, начавшиеся на этой неделе, от новых к старым. Часть дня
  /// может начаться на следующей неделе: такая смена — в [shifts] той недели,
  /// а день — здесь (ENG-30).
  final List<JournalDay> days;

  /// Недельные отдыхи, закончившиеся (или идущие) на этой неделе.
  final List<WeeklyRest> weeklyRests;
}

/// Журнал по неделям, от текущей к старым. Недели без смен не выводятся,
/// кроме текущей.
///
/// Сокращённый недельный отдых без права на него (ст. 8(6)) — нарушение:
/// право — по пакету мобильности [mobilityPackage], стране фирмы
/// [baseCountry] и странам смен [routes] (по началу смены), как в
/// [calculateCompliance].
List<JournalWeek> buildJournal({
  required Timeline timeline,
  required DateTime now,
  Iterable<ManualShift> manualShifts = const [],
  CrewMode crew = CrewMode.solo,
  bool mobilityPackage = true,
  String? baseCountry,
  Map<DateTime, ShiftRoute> routes = const {},
}) {
  final manual = manualShifts.toList();
  final restOfManual = manualRests(manual, timeline, now);
  final weeklyRests = weeklyRestsOf(timeline, restOfManual, now);
  final levels = _Levels(
    crew: crew,
    withoutRight: reducedWeeklyRestsWithoutRight(
      [
        for (final r in weeklyRests)
          if (r.end != null) r,
      ]..sort((a, b) => a.start.compareTo(b.start)),
      mobilityPackage: mobilityPackage,
      atBase: atBaseCountry(
        baseCountry: baseCountry,
        shiftStarts: [
          for (final s in timeline.shifts) s.start,
          for (final m in manual) m.start,
        ],
        routes: routes,
      ),
    ),
    now: now,
  );
  final days = ManualDays(manual, restOfManual);
  final recorded = [
    for (final s in timeline.shifts)
      _recordedShift(s, timeline, crew, levels, now, days.before(s.start)),
  ];
  final byManual = Map<ManualShift, JournalShift>.identity();
  for (final (i, m) in manual.indexed) {
    byManual[m] = _manualShift(
      m,
      restOfManual[i],
      crew,
      levels,
      now,
      days.before(m.start),
      continuesDay: days.continues(m),
    );
  }
  final shifts = [...recorded, ...byManual.values];
  return _weeks(
    shifts,
    _days(shifts, days, byManual, levels),
    weeklyRests,
    timeline,
    manual,
    now,
  );
}

/// Рабочие дни из смен [shifts]: смена, которая день закончила, вместе с
/// ручными сменами того же дня перед ней ([ManualDays.before]).
List<JournalDay> _days(
  List<JournalShift> shifts,
  ManualDays days,
  Map<ManualShift, JournalShift> byManual,
  _Levels levels,
) {
  final claimed = Set<JournalShift>.identity();
  final parts = <List<JournalShift>>[];
  for (final s in shifts) {
    if (s.rest.continuesDay) continue;
    final chain = [
      for (final c in days.before(s.start)) ?byManual[c.shift],
      s,
    ].where(claimed.add).toList();
    if (chain.isNotEmpty) parts.add(chain);
  }
  // Часть, которую не забрал ни один день (испорченный журнал), — свой день
  for (final s in shifts) {
    if (claimed.add(s)) parts.add([s]);
  }
  return [
    for (final p in parts)
      JournalDay(
        parts: p,
        driveLevel: levels.drive(
          p.fold(Duration.zero, (sum, s) => sum + s.driving),
        ),
        spanLevel: levels.span(
          durationBetween(p.first.start, p.last.start) + p.last.span,
        ),
      ),
  ];
}

/// Highlights of journal values: the limits of Art. 6(1) and 8(2) for the
/// crew, and the reduced weekly rests taken without the right to them.
final class _Levels {
  const new({
    required this.crew,
    required this.withoutRight,
    required this.now,
  });

  /// Один водитель или экипаж: лимиты рабочего дня.
  final CrewMode crew;

  /// Сокращённые недельные отдыхи без права на них.
  final List<WeeklyRest> withoutRight;
  final DateTime now;

  /// Один водитель: больше 15 ч — плохо, больше 13 ч — только при
  /// сокращённом отдыхе; экипаж: 21 ч и 19 ч.
  JournalLevel span(Duration span) {
    if (span > extendedWorkday(crew)) return JournalLevel.bad;
    return span > regularWorkday(crew) ? JournalLevel.warn : JournalLevel.ok;
  }

  JournalLevel drive(Duration driving) {
    if (driving > EuLimits.dailyDrivingExtended) return JournalLevel.bad;
    return driving > EuLimits.dailyDriving
        ? JournalLevel.warn
        : JournalLevel.ok;
  }

  JournalLevel rest(RestStatus? status) => switch (status) {
    RestStatus.insufficient => JournalLevel.bad,
    RestStatus.reduced => JournalLevel.warn,
    RestStatus.full || null => JournalLevel.ok,
  };

  /// Недельный отдых [start]–[end] без права на сокращённый — нарушение.
  /// Тот же отдых может быть и записью, и отдыхом ручной смены — по
  /// пересечению, а не по началу.
  JournalLevel weekly(RestStatus? status, DateTime start, DateTime? end) =>
      end != null &&
          withoutRight.any(
            (w) => w.start.isBefore(end) && (w.end ?? now).isAfter(start),
          )
      ? JournalLevel.bad
      : rest(status);
}

/// Смена [s] из записей [timeline] со статусом отдыха после неё: суточный
/// оценивается по части в окне от начала рабочего дня ([shiftRestInWindow])
/// — с ручными сменами того же дня [carried] перед ней.
JournalShift _recordedShift(
  Shift s,
  Timeline timeline,
  CrewMode crew,
  _Levels levels,
  DateTime now,
  List<CarriedShift> carried,
) {
  final r = s.restAfter;
  final kind = r == null
      ? RestKind.none
      : (r.isWeekly ? RestKind.weekly : RestKind.daily);
  final split = s.splitFirstPart || splitBefore(carried);
  final status = r == null || r.open
      ? null
      : kind == RestKind.weekly
      ? weeklyRestStatus(r.rest)
      : dailyRestStatus(
          shiftRestInWindow(
            timeline.blocks,
            s,
            crew,
            from: dayStartOf(carried, s.start),
          ),
          split: split,
        );
  final span = durationBetween(s.start, s.end ?? now);
  return JournalShift(
    recorded: s,
    manual: null,
    start: s.start,
    end: s.end,
    driving: s.driving,
    otherWork: s.otherWork,
    availability: s.availability,
    breaks: s.breaks,
    span: span,
    continuousDrivingAtEnd: s.continuousDrivingAtEnd,
    rest: JournalRest(
      kind: kind,
      duration: r?.rest ?? Duration.zero,
      ongoing: r?.open ?? false,
      split: split,
      status: status,
    ),
    live: s.isOngoing || (r?.open ?? false),
    restEnd: r != null && !r.open ? r.end : null,
    driveLevel: levels.drive(s.driving),
    spanLevel: levels.span(span),
    restLevel: kind == RestKind.weekly && r != null && !r.open
        ? levels.weekly(status, r.start, r.end)
        : levels.rest(status),
  );
}

/// Ручная смена [m] с отдыхом [r] после неё (до начала следующей смены):
/// суточный оценивается по части в окне от начала рабочего дня
/// ([restInWindow]) — с ручными сменами того же дня [carried] перед ней.
/// [continuesDay] — отдых короче 9 ч, день продолжает следующая смена: это
/// перерыв, статуса у него нет.
JournalShift _manualShift(
  ManualShift m,
  ManualRest? r,
  CrewMode crew,
  _Levels levels,
  DateTime now,
  List<CarriedShift> carried, {
  required bool continuesDay,
}) {
  final span = durationBetween(m.start, m.end ?? now);
  final split = m.splitRest || splitBefore(carried);
  final status = r == null || r.ongoing || continuesDay
      ? null
      : r.kind == RestKind.weekly
      ? weeklyRestStatus(r.duration)
      : dailyRestStatus(
          restInWindow(
            durationBetween(dayStartOf(carried, m.start), m.end ?? now),
            r.duration,
            crew,
          ),
          split: split,
        );
  return JournalShift(
    recorded: null,
    manual: m,
    start: m.start,
    end: m.end,
    driving: m.driving,
    otherWork: Duration.zero,
    availability: Duration.zero,
    breaks: Duration.zero,
    span: span,
    continuousDrivingAtEnd: m.continuousDrivingAtEnd,
    rest: JournalRest(
      kind: r?.kind ?? RestKind.none,
      duration: r?.duration ?? Duration.zero,
      ongoing: r?.ongoing ?? false,
      split: split,
      status: status,
      continuesDay: continuesDay,
    ),
    live: false,
    restEnd: r?.end,
    driveLevel: levels.drive(m.driving),
    spanLevel: levels.span(span),
    restLevel: r != null && r.kind == RestKind.weekly
        ? levels.weekly(status, r.start, r.end)
        : levels.rest(status),
  );
}

/// Смены [shifts] и рабочие дни [days] по неделям — по началу смены и дня,
/// от новых к старым;
/// вождение недели — точно по отрезкам ([drivingBetween]). Недельный отдых
/// — в неделе, где он закончился (или идёт).
List<JournalWeek> _weeks(
  List<JournalShift> shifts,
  List<JournalDay> days,
  List<WeeklyRest> weeklyRests,
  Timeline timeline,
  List<ManualShift> manual,
  DateTime now,
) {
  final currentWeek = weekStartUtc(now);
  final weekStarts = {
    currentWeek,
    for (final s in shifts) weekStartUtc(s.start),
  };
  Duration drivingInWeek(DateTime from) =>
      drivingBetween(timeline, manual, from, from.add(week));
  final sortedWeeks = weekStarts.toList()..sort((a, b) => b.compareTo(a));
  return [
    for (final start in sortedWeeks)
      JournalWeek(
        start: start,
        isCurrent: start == currentWeek,
        driving: drivingInWeek(start),
        fortnightDriving:
            drivingInWeek(start) + drivingInWeek(start.subtract(week)),
        shifts: shifts.where((s) => weekStartUtc(s.start) == start).toList()
          ..sort((a, b) => b.start.compareTo(a.start)),
        days: days.where((d) => weekStartUtc(d.start) == start).toList()
          ..sort((a, b) => b.start.compareTo(a.start)),
        weeklyRests: weeklyRests
            .where((r) => weekStartUtc(r.end ?? now) == start)
            .toList(),
      ),
  ];
}
