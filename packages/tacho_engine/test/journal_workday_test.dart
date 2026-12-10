// ENG-38 (docs/testing.md): рабочий день в журнале из нескольких смен (эпик
// E03). Отдых короче 9 ч после смены, внесённой итогами, день не
// заканчивает (ENG-29): журнал показывает её и следующую смену одним
// рабочим днём — суммы, длительность от начала первой части до конца
// последней, отдых между частями — перерыв, а не недостаточный суточный.
// Отдых после дня оценивается в окне 24 ч от начала дня, продление — одно
// на день, неделя дня — неделя начала первой части (ENG-30).

import 'package:tacho_engine/tacho_engine.dart';
import 'package:test/test.dart';

import 'helpers.dart';

/// Рабочие дни журнала по возрастанию начала.
List<JournalDay> journalDays(
  List<ActivityPeriod> periods,
  DateTime now, {
  List<ManualShift> manual = const [],
  CrewMode crew = CrewMode.solo,
}) => [
  for (final w in buildJournal(
    timeline: calc(
      periods,
      now,
      manual: manual,
      settings: ComplianceSettings(crew: crew),
    ).timeline,
    now: now,
    manualShifts: manual,
    crew: crew,
  ))
    ...w.days,
]..sort((a, b) => a.start.compareTo(b.start));

/// Ручная смена [from]–[to] с вождением [driving] и суточным отдыхом после.
ManualShift totals(
  String from,
  String to,
  Object driving, {
  bool split = false,
}) => ManualShift(
  start: utc(from),
  end: utc(to),
  driving: dur(driving),
  restKind: RestKind.daily,
  splitRest: split,
);

/// Записи режимов с момента [from]; последняя идёт до now.
({List<ActivityPeriod> periods, DateTime now}) recordedFrom(
  String from,
  List<Seg> segs,
) => logFrom(utc(from), segs);

void main() {
  group('ENG-38: смена итогом и смена по записям — один рабочий день', () {
    // Среда 23.09: итогом 06:00–11:00, 4 ч вождения; отдых 3 ч; по записям
    // 14:00–19:45, 5 ч вождения; отдых 11 ч; в четверг — следующая смена
    final manual = totals('2026-09-23 06:00', '2026-09-23 11:00', '4:00');
    final log = recordedFrom('2026-09-23 14:00', [
      drive('2:30'),
      rest('0:45'),
      drive('2:30'),
      rest('11:00'),
      drive('1:00'),
    ]);

    test('ENG-38: суммы дня, длительность от начала первой части', () {
      final days = journalDays(log.periods, log.now, manual: [manual]);

      expect(days, hasLength(2));
      final wednesday = days.first;
      expect(wednesday.parts, hasLength(2));
      expect(wednesday.parts.first.manual, same(manual));
      expect(wednesday.parts.last.recorded, isNotNull);
      expect(wednesday.start, utc('2026-09-23 06:00'));
      expect(wednesday.end, utc('2026-09-23 19:45'));
      expect(wednesday.driving, dur('9:00'));
      expect(wednesday.otherWork, Duration.zero);
      expect(wednesday.availability, Duration.zero);
      expect(wednesday.span, dur('13:45'));
      // Перерыв 45 мин в смене и 3 ч между частями
      expect(wednesday.breaks, dur('3:45'));
      expect(wednesday.continuousDrivingAtEnd, dur('2:30'));
      expect(wednesday.live, isFalse);
      expect(wednesday.restEnd, utc('2026-09-24 06:45'));
    });

    test('ENG-38: отдых 3 ч между частями — перерыв, а не недостаточный '
        'суточный', () {
      final first = journalDays(
        log.periods,
        log.now,
        manual: [manual],
      ).first.parts.first;

      expect(first.rest.continuesDay, isTrue);
      expect(first.rest.duration, dur('3:00'));
      expect(first.rest.status, isNull);
      expect(first.restLevel, JournalLevel.ok);
    });

    test('ENG-38: отдых после дня — первая часть 3 ч, вторая 9+ ч: полный', () {
      final wednesday = journalDays(
        log.periods,
        log.now,
        manual: [manual],
      ).first;

      expect(wednesday.rest.continuesDay, isFalse);
      expect(wednesday.rest.duration, dur('11:00'));
      expect(wednesday.rest.split, isTrue);
      expect(wednesday.rest.status, RestStatus.full);
      expect(wednesday.restLevel, JournalLevel.ok);
      // Длительность дня 13:45 — больше 13 ч, по сумме дня
      expect(wednesday.spanLevel, JournalLevel.warn);
      expect(wednesday.driveLevel, JournalLevel.ok);
    });

    test('ENG-38: день из одной смены — та же смена без изменений', () {
      final thursday = journalDays(log.periods, log.now, manual: [manual]).last;

      expect(thursday.parts, hasLength(1));
      final shift = thursday.parts.single;
      expect(thursday.start, shift.start);
      expect(thursday.driving, shift.driving);
      expect(thursday.span, shift.span);
      expect(thursday.live, isTrue);
      expect(thursday.end, isNull);
    });
  });

  group('ENG-38: граница 9 ч', () {
    final manual = totals('2026-09-23 06:00', '2026-09-23 11:00', '4:00');

    List<JournalDay> after(Object pause) {
      final log = recordedFrom('2026-09-23 11:00', [
        rest(pause),
        drive('1:00'),
      ]);
      // Отдых записан режимом — как после «Завершить день»
      return journalDays(log.periods, log.now, manual: [manual]);
    }

    test('ENG-38: отдых 8:59 — один рабочий день', () {
      final days = after('8:59');

      expect(days, hasLength(1));
      expect(days.single.parts, hasLength(2));
      expect(days.single.driving, dur('5:00'));
      expect(days.single.span, dur('14:59'));
    });

    test('ENG-38: отдых 9:00 — два рабочих дня, сокращённый суточный', () {
      final days = after('9:00');

      expect(days, hasLength(2));
      final first = days.first.parts.single;
      expect(first.rest.continuesDay, isFalse);
      expect(first.rest.status, RestStatus.reduced);
      expect(first.restLevel, JournalLevel.warn);
      expect(days.last.driving, hour);
    });
  });

  test('ENG-38: несколько смен итогом подряд — части одного дня, как на '
      'главной', () {
    final first = totals('2026-09-23 06:00', '2026-09-23 08:00', '2:00');
    final second = totals('2026-09-23 09:00', '2026-09-23 12:00', '3:00');
    final log = recordedFrom('2026-09-23 14:00', [drive('1:00')]);

    final day = journalDays(
      log.periods,
      log.now,
      manual: [second, first],
    ).single;
    final home = calc(log.periods, log.now, manual: [first, second]);

    expect(day.parts.map((p) => p.start), [
      first.start,
      second.start,
      utc('2026-09-23 14:00'),
    ]);
    expect(day.parts.take(2).every((p) => p.rest.continuesDay), isTrue);
    expect(day.live, isTrue);
    expect(day.driving, dur('6:00'));
    expect(day.span, dur('9:00'));
    expect(day.driving, home.dailyDriving);
    expect(day.span, home.shiftDuration);
    expect(day.start, home.shiftStart);
  });

  test('ENG-38: две смены итогом внахлёст перед одной (испорченный журнал) '
      '— каждая смена ровно в одном дне', () {
    final early = totals('2026-09-23 06:00', '2026-09-23 10:00', '3:00');
    final late = totals('2026-09-23 07:00', '2026-09-23 11:00', '2:00');
    final log = recordedFrom('2026-09-23 12:00', [drive('1:00')]);

    for (final manual in [
      [early, late],
      [late, early],
    ]) {
      final days = journalDays(log.periods, log.now, manual: manual);

      expect(days.expand((d) => d.parts), hasLength(3));
      expect(days.last.parts.map((p) => p.manual), [late, null]);
      expect(days.last.driving, dur('3:00'));
    }
  });

  test('ENG-38: день с воскресенья на понедельник — в неделе начала первой '
      'части', () {
    final sunday = totals('2026-09-27 18:00', '2026-09-27 22:00', '3:00');
    final log = recordedFrom('2026-09-28 00:00', [
      drive('2:00'),
      rest('11:00'),
      drive('1:00'),
    ]);

    final weeks = buildJournal(
      timeline: calc(log.periods, log.now, manual: [sunday]).timeline,
      now: log.now,
      manualShifts: [sunday],
    );

    final (current, previous) = (weeks[0], weeks[1]);
    expect(previous.start, utc('2026-09-21 00:00'));
    expect(previous.days.single.parts, hasLength(2));
    expect(previous.days.single.driving, dur('5:00'));
    expect(current.days.single.start, utc('2026-09-28 13:00'));
    // Смены — по-прежнему по началу каждой (старое поле экранов)
    expect(current.shifts, hasLength(2));
  });

  group('ENG-38: отдых после дня из частей', () {
    final manual = totals('2026-09-23 06:00', '2026-09-23 11:00', '4:00');

    test('ENG-38: недельный — после последней части, сокращённый', () {
      final log = recordedFrom('2026-09-23 13:00', [
        drive('3:00'),
        rest('30:00'),
        drive('1:00'),
      ]);

      final weeks = buildJournal(
        timeline: calc(log.periods, log.now, manual: [manual]).timeline,
        now: log.now,
        manualShifts: [manual],
      );
      final wednesday = weeks.single.days.last;

      expect(wednesday.parts, hasLength(2));
      expect(wednesday.rest.kind, RestKind.weekly);
      expect(wednesday.rest.status, RestStatus.reduced);
      expect(wednesday.restLevel, JournalLevel.warn);
      expect(weeks.single.weeklyRests.single.start, wednesday.end);
    });

    test('ENG-38: отдых после дня идёт — день «живой», статуса нет', () {
      final log = recordedFrom('2026-09-23 13:00', [
        drive('3:00'),
        rest('10:00'),
      ]);

      final day = journalDays(log.periods, log.now, manual: [manual]).single;

      expect(day.parts, hasLength(2));
      expect(day.end, utc('2026-09-23 16:00'));
      expect(day.span, dur('10:00'));
      expect(day.live, isTrue);
      expect(day.rest.ongoing, isTrue);
      expect(day.rest.status, isNull);
      expect(day.restEnd, isNull);
    });
  });

  group('ENG-38: подсветка — по сумме дня', () {
    List<JournalDay> day(Object manualDriving, {String end = '17:00'}) {
      final manual = totals(
        '2026-09-23 06:00',
        '2026-09-23 11:00',
        manualDriving,
      );
      final log = recordedFrom('2026-09-23 13:00', [
        ...drivingDay('5:00'),
        work(durationBetween(utc('2026-09-23 18:45'), utc('2026-09-23 $end'))),
        rest('11:00'),
        drive('0:30'),
      ]);
      return journalDays(log.periods, log.now, manual: [manual]);
    }

    test('ENG-38: 4:30 + 5:00 — продление, части — в норме', () {
      final days = day('4:30', end: '18:45');

      expect(days.first.driving, dur('9:30'));
      expect(days.first.driveLevel, JournalLevel.warn);
      expect(
        days.first.parts.map((p) => p.driveLevel),
        everyElement(JournalLevel.ok),
      );
    });

    test('ENG-38: 5:30 + 5:00 — больше 10 ч, нарушение', () {
      expect(day('5:30', end: '18:45').first.driveLevel, JournalLevel.bad);
    });

    test('ENG-38: части по 6 и 8 ч, день 16 ч — больше 15 ч', () {
      final manual = totals('2026-09-23 06:00', '2026-09-23 12:00', '4:00');
      final log = recordedFrom('2026-09-23 14:00', [
        ...drivingDay('4:00'),
        work('4:00'),
        rest('11:00'),
        drive('0:30'),
      ]);

      final wednesday = journalDays(
        log.periods,
        log.now,
        manual: [manual],
      ).first;

      expect(wednesday.span, dur('16:00'));
      expect(wednesday.spanLevel, JournalLevel.bad);
      expect(
        wednesday.parts.map((p) => p.spanLevel),
        everyElement(JournalLevel.ok),
      );
    });

    test('ENG-38: продление — одно на день, на главной тоже', () {
      final manual = totals('2026-09-23 06:00', '2026-09-23 11:00', '4:30');
      final log = recordedFrom('2026-09-23 13:00', [
        ...drivingDay('5:00'),
        rest('11:00'),
        drive('0:30'),
      ]);

      final days = journalDays(log.periods, log.now, manual: [manual]);
      final extended = days.where((d) => d.driveLevel != JournalLevel.ok);

      expect(extended, hasLength(1));
      expect(calc(log.periods, log.now, manual: [manual]).extensionsUsed, 1);
    });
  });

  group('ENG-38: отдых после дня — в окне 24 ч от начала дня', () {
    test('ENG-38: 11 ч после конца дня, в окне от начала дня — 9 ч: '
        'сокращённый, и на главной тоже', () {
      // День 06:00–21:00 (итогом до 12:00, отдых 2 ч, по записям 14:00–21:00),
      // отдых 21:00–08:00: окно дня кончается в 06:00
      final manual = totals('2026-09-23 06:00', '2026-09-23 12:00', '4:00');
      final log = recordedFrom('2026-09-23 14:00', [
        drive('2:00'),
        work('5:00'),
        rest('11:00'),
        drive('1:00'),
      ]);

      final wednesday = journalDays(
        log.periods,
        log.now,
        manual: [manual],
      ).first;

      expect(wednesday.rest.duration, dur('11:00'));
      expect(wednesday.rest.split, isFalse);
      expect(wednesday.rest.status, RestStatus.reduced);
      expect(wednesday.restLevel, JournalLevel.warn);
      expect(wednesday.parts.last.rest.status, RestStatus.reduced);
      expect(calc(log.periods, log.now, manual: [manual]).reducedRestsUsed, 1);
    });

    test('ENG-38: отдых 3 ч между частями — первая часть 3 + 9: 9 ч в окне '
        '— полный', () {
      final manual = totals('2026-09-23 06:00', '2026-09-23 10:00', '3:00');
      final log = recordedFrom('2026-09-23 13:00', [
        drive('2:00'),
        work('5:00'),
        rest('9:00'),
        drive('1:00'),
      ]);

      final wednesday = journalDays(
        log.periods,
        log.now,
        manual: [manual],
      ).first;

      expect(wednesday.rest.split, isTrue);
      expect(wednesday.rest.status, RestStatus.full);
      expect(calc(log.periods, log.now, manual: [manual]).reducedRestsUsed, 0);
    });

    test('ENG-38: отдых 2:59 между частями — не первая часть 3 + 9: 9 ч в '
        'окне — сокращённый', () {
      final manual = totals('2026-09-23 06:00', '2026-09-23 10:00', '3:00');
      final log = recordedFrom('2026-09-23 12:59', [
        drive('2:00'),
        work('5:00'),
        rest('9:00'),
        drive('1:00'),
      ]);

      final wednesday = journalDays(
        log.periods,
        log.now,
        manual: [manual],
      ).first;

      expect(wednesday.rest.split, isFalse);
      expect(wednesday.rest.status, RestStatus.reduced);
      expect(calc(log.periods, log.now, manual: [manual]).reducedRestsUsed, 1);
    });

    for (final (end, status) in [
      ('21:00', RestStatus.reduced),
      ('21:01', RestStatus.insufficient),
    ]) {
      test('ENG-38: день 06:00–$end, отдых 11 ч — в окне до 06:00 '
          '${status == RestStatus.reduced ? '9:00, сокращённый' : '8:59, '
                    'недостаточный'}', () {
        final manual = totals('2026-09-23 06:00', '2026-09-23 12:00', '4:00');
        final log = recordedFrom('2026-09-23 14:00', [
          drive('2:00'),
          work(
            durationBetween(utc('2026-09-23 16:00'), utc('2026-09-23 $end')),
          ),
          rest('11:00'),
          drive('1:00'),
        ]);

        final wednesday = journalDays(
          log.periods,
          log.now,
          manual: [manual],
        ).first;

        expect(wednesday.rest.status, status);
      });
    }

    for (final (end, status) in [
      ('03:00', RestStatus.reduced),
      ('03:01', RestStatus.insufficient),
    ]) {
      test('ENG-38: экипаж — окно 30 ч от начала дня: конец дня в $end, '
          'отдых 10 ч — ${status.name}', () {
        final manual = totals('2026-09-23 06:00', '2026-09-23 12:00', '4:00');
        final log = recordedFrom('2026-09-23 14:00', [
          drive('2:00'),
          work(
            durationBetween(utc('2026-09-23 16:00'), utc('2026-09-24 $end')),
          ),
          rest('10:00'),
          drive('1:00'),
        ]);

        final wednesday = journalDays(
          log.periods,
          log.now,
          manual: [manual],
          crew: CrewMode.team,
        ).first;

        expect(wednesday.parts, hasLength(2));
        expect(wednesday.rest.status, status);
      });
    }

    test('ENG-38: обе части итогом — окно тоже от начала первой', () {
      final first = totals('2026-09-23 06:00', '2026-09-23 12:00', '4:00');
      final second = totals('2026-09-23 14:00', '2026-09-23 21:00', '4:00');
      final log = recordedFrom('2026-09-24 08:00', [drive('1:00')]);

      final wednesday = journalDays(
        log.periods,
        log.now,
        manual: [first, second],
      ).first;

      expect(wednesday.parts.map((p) => p.manual), [first, second]);
      expect(wednesday.driving, dur('8:00'));
      expect(wednesday.span, dur('15:00'));
      expect(wednesday.rest.status, RestStatus.reduced);
      expect(
        calc(log.periods, log.now, manual: [first, second]).reducedRestsUsed,
        1,
      );
    });
  });
}
