// JRN-17: «По часам» в деталях смены — модель диаграммы (`DayHours`):
// окно на целых местных часах, отрезки режимов, метки часов и нарушения
// смены с номерами. Время на экране — местное, поэтому ожидания считаются
// от местного времени, и тест идёт в любом часовом поясе (CI-01).

import 'package:flutter_test/flutter_test.dart';
import 'package:tacho_engine/tacho_engine.dart';
import 'package:tachogo/features/journal/day_hours.dart';

import '../support/journal_fixtures.dart';

const DriverMode _drive = DriverMode.driving;
const DriverMode _work = DriverMode.otherWork;
const DriverMode _rest = DriverMode.rest;
const DriverMode _available = DriverMode.availability;

Duration _h(int hours, [int minutes = 0]) =>
    Duration(hours: hours, minutes: minutes);

/// Смена с 06:49 UTC: работа 0:11, вождение 2:00, перерыв 0:45, готовность
/// 0:30, вождение 3:00, работа 0:20, затем суточный отдых 11 ч.
final _start = DateTime.utc(2026, 9, 23, 6, 49);

List<ActivityPeriod> _log({bool open = false}) => consecutive(_start, [
  (_work, _h(0, 11)),
  (_drive, _h(2)),
  (_rest, _h(0, 45)),
  (_available, _h(0, 30)),
  (_drive, _h(3)),
  (_work, _h(0, 20)),
  if (!open) (_rest, _h(11)),
], open: open);

Shift _shiftOf(List<ActivityPeriod> log, DateTime now) =>
    analyzeTimeline(log, now).shifts.single;

/// Конец смены — начало суточного отдыха.
final DateTime _end = _start.add(_h(6, 46));

LoggedViolation _violation(
  InfringementType type,
  DateTime at, {
  DateTime? until,
  Duration time = const Duration(minutes: 15),
}) => LoggedViolation(
  at: at,
  until: until,
  infringement: Infringement(type, time: time),
);

void main() {
  final now = _end.add(_h(11));
  final shift = _shiftOf(_log(), now);

  group('JRN-17: окно и отрезки', () {
    test('окно — от целого местного часа до целого местного часа', () {
      final hours = DayHours.of(shift, now: now);

      expect(hours.start, _start);
      expect(hours.end, _end);
      for (final edge in [hours.from, hours.to]) {
        expect(edge.isUtc, isTrue);
        expect(edge.toLocal().minute, 0);
      }
      expect(hours.from.isAfter(_start), isFalse);
      expect(_start.difference(hours.from) < _h(1), isTrue);
      expect(hours.to.isBefore(_end), isFalse);
      expect(hours.to.difference(_end) < _h(1), isTrue);
      expect(hours.ongoing, isFalse);
    });

    test('отрезки — записи смены, перерыв — отдыхом, отдых после — нет', () {
      final hours = DayHours.of(shift, now: now);

      expect(
        [for (final s in hours.stretches) s.mode],
        [_work, _drive, _rest, _available, _drive, _work],
      );
      expect(hours.stretches.first.start, _start);
      expect(hours.stretches.last.end, _end);
      expect(hours.stretches.any((s) => s.open), isFalse);
    });

    test('место на оси: начало окна — 0, конец — 1, вне окна — край', () {
      final hours = DayHours.of(shift, now: now);
      final middle = hours.from.add(hours.to.difference(hours.from) ~/ 2);

      expect(hours.position(hours.from), 0);
      expect(hours.position(hours.to), 1);
      expect(hours.position(middle), closeTo(0.5, 1e-9));
      expect(hours.position(hours.from.subtract(_h(3))), 0);
      expect(hours.position(hours.to.add(_h(3))), 1);
    });

    test('идущая смена тянется до момента расчёта, последняя запись идёт', () {
      final current = _start.add(_h(6, 30));
      final hours = DayHours.of(
        _shiftOf(_log(open: true), current),
        now: current,
      );

      expect(hours.ongoing, isTrue);
      expect(hours.end, current);
      expect(hours.stretches.last.open, isTrue);
      expect(hours.stretches.last.end, current);
      expect(hours.to.isBefore(current), isFalse);
    });
  });

  group('JRN-17: метки часов', () {
    test('метки — на целых местных часах окна, кратных шагу', () {
      final hours = DayHours.of(shift, now: now);
      for (final step in DayHours.steps) {
        final marks = hours.marks(step);
        for (final t in marks) {
          expect(t.toLocal().minute, 0);
          expect(t.toLocal().hour % step, 0);
          expect(t.isBefore(hours.from), isFalse);
          expect(t.isAfter(hours.to), isFalse);
        }
      }
      // Окно 7–8 ч: каждый час — все часы окна
      expect(
        hours.marks(1).length,
        hours.to.difference(hours.from).inHours + 1,
      );
    });

    test('шаг — наименьший, при котором меток не больше, чем влезет', () {
      final hours = DayHours.of(shift, now: now);
      final all = hours.marks(1).length;

      expect(hours.stepFor(all), 1);
      final step = hours.stepFor(3);
      expect(step, greaterThan(1));
      expect(hours.marks(step).length, lessThanOrEqualTo(3));
      final smaller = DayHours.steps[DayHours.steps.indexOf(step) - 1];
      expect(hours.marks(smaller).length, greaterThan(3));
    });
  });

  group('JRN-17: нарушения смены', () {
    test('только начатые в смене, по порядку, с номерами с 1', () {
      final daily = _violation(
        InfringementType.dailyDriveExceeded,
        _start.add(_h(5)),
      );
      final continuous = _violation(
        InfringementType.continuousExceeded,
        _start.add(_h(4, 1)),
        until: _start.add(_h(4, 40)),
      );
      final before = _violation(
        InfringementType.weeklyRestOverdue,
        _start.subtract(_h(2)),
      );
      final after = _violation(
        InfringementType.weeklyRestOverdue,
        _end.add(_h(3)),
      );

      final hours = DayHours.of(
        shift,
        now: now,
        violations: [daily, before, continuous, after],
      );

      expect([for (final p in hours.problems) p.number], [1, 2]);
      expect(
        [for (final p in hours.problems) p.violation],
        [continuous, daily],
      );
    });

    test('кончилось в смене — до конца; тянется дальше — до конца смены', () {
      final continuous = _violation(
        InfringementType.continuousExceeded,
        _start.add(_h(4, 1)),
        until: _start.add(_h(4, 40)),
      );
      final weekly = _violation(
        InfringementType.weeklyDriveExceeded,
        _start.add(_h(6)),
        until: _end.add(_h(48)),
      );
      final daily = _violation(
        InfringementType.dailyDriveExceeded,
        _start.add(_h(6, 30)),
        until: _end,
      );

      final hours = DayHours.of(
        shift,
        now: now,
        violations: [continuous, weekly, daily],
      );
      final [first, second, third] = hours.problems;

      expect(first.start, _start.add(_h(4, 1)));
      expect(first.end, _start.add(_h(4, 40)));
      expect(first.endsInShift, isTrue);
      expect(second.end, _end);
      expect(second.endsInShift, isFalse);
      expect(third.end, _end);
      expect(third.endsInShift, isTrue);
      expect(hours.problems.any((p) => p.ongoing), isFalse);
    });

    test('в идущей смене неустранённое нарушение — «сейчас»', () {
      final current = _start.add(_h(6, 30));
      final hours = DayHours.of(
        _shiftOf(_log(open: true), current),
        now: current,
        violations: [
          _violation(
            InfringementType.continuousExceeded,
            _start.add(_h(4, 1)),
            until: _start.add(_h(4, 40)),
          ),
          _violation(InfringementType.dailyDriveExceeded, _start.add(_h(6))),
        ],
      );

      expect([for (final p in hours.problems) p.ongoing], [false, true]);
      expect(hours.problems.last.end, current);
    });
  });
}
