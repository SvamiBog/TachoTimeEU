// ENG-33, ENG-34, ENG-36 (docs/testing.md): готовые значения движка для
// экранов, уведомления и отчёта — лимит и перерыв в тексте предупреждения,
// рабочий день и его статья, статья отдыха и подсветка недели в журнале,
// полный отдых после смены и набор компенсации в идущем отдыхе, вехи
// идущего отдыха и остатки вождения на экранах главной. Приложение их
// показывает и правил не повторяет.

import 'package:tacho_engine/tacho_engine.dart';
import 'package:test/test.dart';

import 'helpers.dart';

final DateTime now = utc('2026-09-23 12:00');

// Смена 13 ч (9 ч вождения) и суточный отдых 11 ч — ровно сутки
final List<Seg> day13 = [...drivingDay('9:00'), work('3:15')];
final List<Seg> cycle = [...day13, rest('11:00')];

ComplianceSnapshot at(List<Seg> segs, {CrewMode crew = CrewMode.solo}) =>
    calc(logUntil(now, segs), now, settings: ComplianceSettings(crew: crew));

JournalWeek weekWith(String driving, String fortnight) => JournalWeek(
  start: utc('2026-09-21 00:00'),
  isCurrent: true,
  driving: dur(driving),
  fortnightDriving: dur(fortnight),
  shifts: const [],
  days: const [],
  weeklyRests: const [],
);

JournalRest restOf(RestKind kind, String duration) => JournalRest(
  kind: kind,
  duration: dur(duration),
  ongoing: false,
  split: false,
  status: null,
);

void main() {
  group('ENG-33: лимиты и статьи для текстов и отчёта', () {
    group('лимит вида по регламенту', () {
      final limits = {
        InfringementType.continuousExceeded: '4:30',
        InfringementType.breakSoon: '4:30',
        InfringementType.dailyDriveExceeded: '9:00',
        InfringementType.dailyDriveSoon: '9:00',
        InfringementType.shiftExceeded: '13:00',
        InfringementType.weeklyDriveExceeded: '56:00',
        InfringementType.weeklyDriveSoon: '56:00',
        InfringementType.fortnightDriveExceeded: '90:00',
        InfringementType.fortnightDriveSoon: '90:00',
      };
      for (final MapEntry(key: type, value: limit) in limits.entries) {
        test('${type.name} — $limit', () {
          expect(type.limit, dur(limit));
          expect(Infringement(type).effectiveLimit, dur(limit));
        });
      }

      test('у остальных видов лимита нет', () {
        for (final type in InfringementType.values) {
          if (limits.containsKey(type)) continue;
          expect(type.limit, isNull, reason: type.name);
          expect(Infringement(type).effectiveLimit, isNull, reason: type.name);
        }
      });
    });

    test('4:31 без перерыва — превышение: лимит 4:30, перерыв 45 мин', () {
      final i = at([drive('4:31')])
          .infringement(InfringementType.continuousExceeded)!;
      expect(i.time, minute);
      // Лимит один на вид — у самого нарушения его нет
      expect(i.limit, isNull);
      expect(i.effectiveLimit, EuLimits.continuousDriving);
      expect(i.breakToTake, minutes(45));
    });

    test('за 25 мин до 4:30 после первой части 15 мин — перерыв 30 мин', () {
      final i = at([drive('2:00'), rest('0:15'), drive('2:05')])
          .infringement(InfringementType.breakSoon)!;
      expect(i.effectiveLimit, dur('4:30'));
      expect(i.breakToTake, minutes(30));
    });

    test('за 10 мин до 4:30 без первой части — перерыв 45 мин', () {
      final i = at([drive('4:20')]).infringement(InfringementType.breakSoon)!;
      expect(i.breakToTake, minutes(45));
    });

    test('у других видов перерыва нет', () {
      expect(
        const Infringement(InfringementType.dailyDriveSoon).breakToTake,
        isNull,
      );
    });

    test('10:01 за день, продления есть — лимит действующий, 10 ч', () {
      final i = at(drivingDay('10:01'))
          .infringement(InfringementType.dailyDriveExceeded)!;
      expect(i.time, minute);
      expect(i.limit, dur('10:00'));
      expect(i.effectiveLimit, dur('10:00'));
    });

    group('рабочий день', () {
      test('один водитель: 13 ч, с сокращённым отдыхом 15 ч, ст. 8(2)', () {
        expect(regularWorkday(CrewMode.solo), dur('13:00'));
        expect(extendedWorkday(CrewMode.solo), dur('15:00'));
        expect(workdayArticle(CrewMode.solo), '8(2)');
      });

      test('экипаж: 19 ч, с сокращённым отдыхом 21 ч, ст. 8(5)', () {
        expect(regularWorkday(CrewMode.team), dur('19:00'));
        expect(extendedWorkday(CrewMode.team), dur('21:00'));
        expect(workdayArticle(CrewMode.team), '8(5)');
      });

      for (final (crew, span, article) in [
        (CrewMode.solo, '15:01', '8(2)'),
        (CrewMode.team, '21:01', '8(5)'),
      ]) {
        test('${crew.name}: $span — превышение на 1 мин, ст. $article', () {
          final m = at([work(span)], crew: crew);
          expect(m.shiftRegularLimit, regularWorkday(crew));
          expect(m.shiftExtendedLimit, extendedWorkday(crew));
          final i = m.infringement(InfringementType.shiftExceeded)!;
          expect(i.time, minute);
          expect(i.effectiveLimit, extendedWorkday(crew));
          expect(i.article, article);
        });
      }
    });

    group('журнал', () {
      test('статья недостаточного отдыха: суточный — 8(2), недельный — '
          '8(6), регламент 561/2006', () {
        final daily = restOf(RestKind.daily, '8:00');
        final weekly = restOf(RestKind.weekly, '24:00');
        expect(daily.article, '8(2)');
        expect(weekly.article, '8(6)');
        expect(daily.regulation, '561/2006');
        expect(weekly.regulation, drivingTimesRegulation);
      });

      test('день 16 ч и отдых 9 ч: в окне 24 ч — 8 ч, недостаточный, '
          'ст. 8(2)', () {
        final log = logFrom(utc('2026-09-21 06:00'), [
          work('16:00'),
          rest('9:00'),
          drive('1:00'),
        ]);
        final s = buildJournal(
          timeline: analyzeTimeline(log.periods, log.now),
          now: log.now,
        ).expand((w) => w.shifts).last;
        expect(s.rest.status, RestStatus.insufficient);
        expect(s.restLevel, JournalLevel.bad);
        expect(s.rest.article, '8(2)');
      });

      test('недельный по длительности — с 24:00', () {
        expect(restOf(RestKind.daily, '23:59').weeklyByLength, isFalse);
        expect(restOf(RestKind.weekly, '23:59').weeklyByLength, isFalse);
        expect(restOf(RestKind.daily, '24:00').weeklyByLength, isTrue);
      });

      test('неделя: 56:00 — норма, 56:01 — плохо (ст. 6(2))', () {
        expect(weekWith('56:00', '56:00').drivingLevel, JournalLevel.ok);
        expect(weekWith('56:01', '56:01').drivingLevel, JournalLevel.bad);
      });

      test('две недели: 90:00 — норма, 90:01 — плохо (ст. 6(3))', () {
        expect(weekWith('40:00', '90:00').fortnightLevel, JournalLevel.ok);
        expect(weekWith('40:00', '90:01').fortnightLevel, JournalLevel.bad);
      });
    });
  });

  group('ENG-34: полный отдых и компенсация в идущем отдыхе', () {
    final start = utc('2026-09-18 16:15');

    test('суточный отдых 10 ч: полный — 11 ч, осталось 1 ч', () {
      final log = logFrom(start, [...day13, rest('10:00')]);
      final rest10 = calc(log.periods, log.now).offDutyRest!;
      expect(rest10.weekly, isFalse);
      expect(rest10.full, dur('11:00'));
      expect(rest10.remaining, dur('1:00'));
    });

    test('недельный отдых 30 ч: полный — 45 ч, осталось 15 ч; 45 ч — '
        'набран', () {
      final log = logFrom(start, [...day13, rest('30:00')]);
      final m = calc(log.periods, log.now);
      expect(m.offDutyRest!.full, dur('45:00'));
      expect(m.offDutyRest!.remaining, dur('15:00'));
      expect(m.weeklyRestRemaining, dur('15:00'));
      final done = calc(log.periods, log.now.add(hour * 15));
      expect(done.offDutyRest!.remaining, Duration.zero);
    });

    group('сколько долга набрано', () {
      // Сокращённый недельный 40 ч: долг 5 ч до пн 12.10; суточный отдых
      // гасит его при 9 + 5 = 14 ч
      final reduced40 = [...drivingDay('9:00'), rest('40:00')];
      final log = logFrom(start, [...reduced40, ...day13, rest('14:00')]);
      final restStart = log.now.subtract(hour * 14);
      RestCompensation? at(Duration rested) =>
          calc(log.periods, restStart.add(rested)).restCompensation;

      test('8 ч «конца дня» — до основы 9 ч не дошёл, набрано 0', () {
        final ended = logFrom(start, [
          ...reduced40,
          ...day13,
          rest('8:00', dayEnd: true),
        ]);
        final c = calc(ended.periods, ended.now).restCompensation!;
        expect(c.nextRepaidAt(ended.now), Duration.zero);
        expect(c.totalRepaidAt(ended.now), Duration.zero);
      });

      test('10 ч из 14 — набран 1 ч, срок — пн 12.10', () {
        final c = at(hour * 10)!;
        final t = restStart.add(hour * 10);
        expect(c.nextRepaidAt(t), hour);
        expect(c.totalRepaidAt(t), hour);
        expect(c.plannedDueBy, utc('2026-10-12 00:00'));
        // После 14 ч набран весь долг — не больше его
        final later = restStart.add(hour * 15);
        expect(c.nextRepaidAt(later), hour * 5);
        expect(c.totalRepaidAt(later), hour * 5);
      });

      test('14 ч — долг погашен этим отдыхом, набирать нечего', () {
        final c = at(hour * 14)!;
        final t = restStart.add(hour * 14);
        expect(c.taken, hour * 5);
        expect(c.nextRepaidAt(t), isNull);
        expect(c.totalRepaidAt(t), isNull);
        expect(c.plannedDueBy, isNull);
      });

      test('два сокращённых подряд: 66 ч из 45 + 42 — набран 21 ч', () {
        final twoReduced = [
          ...drivingDay('9:00'),
          rest('24:00'),
          ...repeat(5, cycle),
          ...drivingDay('9:00'),
          rest('24:00'),
          ...repeat(5, cycle),
          ...day13,
        ];
        final weekly = logFrom(start, [...twoReduced, rest('30:00')]);
        final t = utc('2026-10-02 00:45').add(hour * 66);
        final c = calc(weekly.periods, t).restCompensation!;
        expect(c.total, hour * 42);
        expect(c.totalRepaidAt(t), hour * 21);
        expect(c.nextRepaidAt(t), hour * 21);
        expect(c.plannedDueBy, utc('2026-10-12 00:00'));
      });
    });
  });

  group('ENG-36: остатки и вехи для экранов главной', () {
    group('вехи суточного отдыха: 9 ч, затем 11 ч', () {
      test('8:59 — ближайшая 9 ч, до неё 0:01, за ней 11 ч', () {
        final m = RestMilestones.daily(dur('8:59'));
        expect(m.next, dur('9:00'));
        expect(m.afterNext, dur('11:00'));
        expect(m.reached(EuLimits.dailyRestReduced), isFalse);
        expect(m.left(EuLimits.dailyRestReduced), minute);
        expect(m.left(EuLimits.dailyRestRegular), dur('2:01'));
      });

      test('9:00 — 9 ч набраны, ближайшая 11 ч, за ней ничего', () {
        final m = RestMilestones.daily(dur('9:00'));
        expect(m.reached(EuLimits.dailyRestReduced), isTrue);
        expect(m.left(EuLimits.dailyRestReduced), Duration.zero);
        expect(m.next, dur('11:00'));
        expect(m.afterNext, isNull);
        expect(RestMilestones.daily(dur('10:59')).next, dur('11:00'));
      });

      test('11:00 — набраны все, и первая часть раздельного 3 ч тоже', () {
        final m = RestMilestones.daily(dur('11:00'));
        expect(m.next, isNull);
        expect(m.afterNext, isNull);
        expect(m.reached(EuLimits.dailyRestSplitFirst), isTrue);
        expect(m.left(EuLimits.dailyRestRegular), Duration.zero);
      });

      test('2:59 — до первой части раздельного 3 ч осталась минута', () {
        final m = RestMilestones.daily(dur('2:59'));
        expect(m.reached(EuLimits.dailyRestSplitFirst), isFalse);
        expect(m.left(EuLimits.dailyRestSplitFirst), minute);
      });

      test('самый короткий суточный — 9 ч', () {
        expect(const RestMilestones.daily(Duration.zero).shortest, dur('9:00'));
        expect(const RestMilestones.daily(Duration.zero).all, [
          dur('9:00'),
          dur('11:00'),
        ]);
      });
    });

    group('вехи недельного отдыха: 24 ч, если сокращённый можно, '
        'затем 45 ч', () {
      test('23:59 — ближайшая 24 ч, до неё 0:01, за ней 45 ч', () {
        final m = RestMilestones.weekly(dur('23:59'), reducedAvailable: true);
        expect(m.shortest, dur('24:00'));
        expect(m.next, dur('24:00'));
        expect(m.afterNext, dur('45:00'));
        expect(m.left(EuLimits.weeklyRestReduced), minute);
      });

      test('24:00 — ближайшая 45 ч, до неё 21 ч; 45:00 — набраны все', () {
        final m = RestMilestones.weekly(dur('24:00'), reducedAvailable: true);
        expect(m.reached(EuLimits.weeklyRestReduced), isTrue);
        expect(m.next, dur('45:00'));
        expect(m.afterNext, isNull);
        expect(m.left(EuLimits.weeklyRestRegular), dur('21:00'));
        final full = RestMilestones.weekly(
          dur('45:00'),
          reducedAvailable: true,
        );
        expect(full.next, isNull);
        expect(full.reached(EuLimits.weeklyRestRegular), isTrue);
      });

      test('сокращённый нельзя — сразу 45 ч; до 24 ч по-прежнему '
          'считается', () {
        final m = RestMilestones.weekly(dur('20:00'), reducedAvailable: false);
        expect(m.shortest, dur('45:00'));
        expect(m.all, [dur('45:00')]);
        expect(m.next, dur('45:00'));
        expect(m.afterNext, isNull);
        expect(m.left(EuLimits.weeklyRestReduced), dur('4:00'));
        expect(m.reached(EuLimits.weeklyRestReduced), isFalse);
      });

      test('по снимку: после сокращённого без пакета мобильности суточный '
          '12 ч набрал все вехи, недельным он станет только с 45 ч', () {
        final log = logFrom(utc('2026-09-14 06:00'), [
          rest('24:00'),
          ...repeat(5, cycle),
          ...day13,
          rest('12:00'),
        ]);
        final m = calc(
          log.periods,
          log.now,
          settings: const ComplianceSettings(mobilityPackage: false),
        );
        expect(m.reducedWeeklyRestAvailable, isFalse);
        final daily = RestMilestones.daily(m.offDutyRest!.duration);
        expect(daily.next, isNull);
        final weekly = RestMilestones.weekly(
          daily.rest,
          reducedAvailable: m.reducedWeeklyRestAvailable,
        );
        expect(weekly.shortest, dur('45:00'));
      });
    });

    group('остатки вождения: со знаком, минус — превышение', () {
      test('без вождения — каждый лимит целиком', () {
        const t = DrivingTimes();
        expect(t.untilBreak, dur('4:30'));
        expect(t.untilDailyLimit, dur('9:00'));
        expect(t.untilRegularDay, dur('9:00'));
        expect(t.untilExtendedDay, dur('10:00'));
        expect(t.untilWeeklyLimit, dur('56:00'));
        expect(t.untilFortnightLimit, dur('90:00'));
        expect(t.previousWeek, Duration.zero);
      });

      test('4:30 без перерыва: 4:29 — ещё 0:01, 4:30 — ноль, 4:31 — '
          'минус минута (ст. 7)', () {
        expect(DrivingTimes(continuous: dur('4:29')).untilBreak, minute);
        expect(DrivingTimes(continuous: dur('4:30')).untilBreak, Duration.zero);
        expect(DrivingTimes(continuous: dur('4:31')).untilBreak, -minute);
      });

      test('день: 8:00 при лимите 9 ч — по часу до лимита и до 9 ч, два — '
          'до 10 ч (ст. 6(1))', () {
        final t = DrivingTimes(daily: dur('8:00'));
        expect(t.untilDailyLimit, hour);
        expect(t.untilRegularDay, hour);
        expect(t.untilExtendedDay, hour * 2);
      });

      test('день с продлением: лимит 10 ч, 9:30 — ещё 0:30, 10:01 — '
          'минус минута', () {
        const limit = EuLimits.dailyDrivingExtended;
        final t = DrivingTimes(daily: dur('9:30'), dailyLimit: limit);
        expect(t.untilDailyLimit, minutes(30));
        expect(t.untilRegularDay, -minutes(30));
        final over = DrivingTimes(daily: dur('10:01'), dailyLimit: limit);
        expect(over.untilDailyLimit, -minute);
        expect(over.untilExtendedDay, -minute);
      });

      test('неделя 56:00 — ноль, 56:01 — минус минута (ст. 6(2))', () {
        expect(
          DrivingTimes(weekly: dur('56:00')).untilWeeklyLimit,
          Duration.zero,
        );
        expect(DrivingTimes(weekly: dur('56:01')).untilWeeklyLimit, -minute);
      });

      test('две недели 90:00 — ноль, 90:01 — минус минута (ст. 6(3))', () {
        expect(
          DrivingTimes(fortnight: dur('90:00')).untilFortnightLimit,
          Duration.zero,
        );
        expect(
          DrivingTimes(fortnight: dur('90:01')).untilFortnightLimit,
          -minute,
        );
      });

      test('прошлая неделя — две недели без этой: 70 − 30 = 40 ч', () {
        final t = DrivingTimes(weekly: dur('30:00'), fortnight: dur('70:00'));
        expect(t.previousWeek, dur('40:00'));
      });

      test('по снимку: пока лимиты не превышены — те же остатки, что у '
          'снимка', () {
        final m = at([drive('2:00'), rest('0:45'), drive('3:10')]);
        final t = DrivingTimes(
          continuous: m.continuousDriving,
          daily: m.dailyDriving,
          dailyLimit: m.dailyDrivingLimit,
          weekly: m.weeklyDriving,
          fortnight: m.fortnightDriving,
        );
        expect(t.untilBreak, m.drivingUntilBreak);
        expect(t.untilBreak, dur('1:20'));
        expect(t.untilDailyLimit, m.dailyDrivingRemaining);
        expect(t.untilWeeklyLimit, m.weeklyDrivingRemaining);
        expect(t.untilFortnightLimit, m.fortnightDrivingRemaining);
      });
    });

    group('рабочий день и продление — по снимку', () {
      test('10 ч сегодня можно, пока на неделе есть продления', () {
        final m = at([drive('2:00')]);
        expect(m.extensionsLeft, 2);
        expect(m.dailyDrivingExtendable, isTrue);
      });

      test('оба продления недели потрачены — только 9 ч', () {
        final log = logFrom(utc('2026-09-21 05:00'), [
          ...drivingDay('10:00'),
          rest('11:00'),
          ...drivingDay('10:00'),
          rest('11:00'),
          ...drivingDay('2:00'),
        ]);
        final m = calc(log.periods, log.now);
        expect(m.extensionsLeft, 0);
        expect(m.dailyDrivingExtendable, isFalse);
      });

      test('рабочий день с этой минуты: на перерыве идёт и он — 15 − 2:30 '
          '= 12:30, а до начала отдыха — 13:00', () {
        final m = at([drive('2:00'), rest('0:30')]);
        expect(m.shiftLimit, dur('15:00'));
        expect(m.shiftRemaining, dur('13:00'));
        expect(m.shiftRemainingFromNow, dur('12:30'));
      });

      test('16 ч смены при лимите 15 ч — ноль; смены нет — null', () {
        expect(at([work('16:00')]).shiftRemainingFromNow, Duration.zero);
        expect(at([rest('12:00')]).shiftRemainingFromNow, isNull);
      });
    });

    group('компенсацию гасят недельным: 45 ч и весь долг одним блоком', () {
      test('сокращённый 24 ч — долг 21 ч, недельный 66 ч', () {
        final c = Compensation(
          debt: hour * 21,
          dueBy: utc('2026-10-12 00:00'),
          restStart: utc('2026-09-19 00:00'),
        );
        expect(c.weeklyRestWithDebt, hour * 66);
      });

      test('два сокращённых подряд — один долг 42 ч, недельный 87 ч '
          '(ст. 8(6))', () {
        final log = logFrom(utc('2026-09-18 16:15'), [
          ...drivingDay('9:00'),
          rest('24:00'),
          ...repeat(5, cycle),
          ...drivingDay('9:00'),
          rest('24:00'),
          ...repeat(5, cycle),
          ...day13,
        ]);
        final debt = calc(log.periods, log.now).unpaidCompensations.single;
        expect(debt.secondRestStart, isNotNull);
        expect(debt.debt, hour * 42);
        expect(debt.weeklyRestWithDebt, hour * 87);
      });
    });
  });
}
