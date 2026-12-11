import 'package:flutter_test/flutter_test.dart';
import 'package:tacho_engine/card.dart';
import 'package:tacho_engine/tacho_engine.dart';
import 'package:tachogo/data/violations/violation_providers.dart';
import 'package:tachogo/tachograph/card_merge.dart';

DateTime t(int h, [int m = 0]) => DateTime.utc(2026, 11, 10, h, m);

CardPeriod card(DateTime start, DateTime end, DriverMode? mode) =>
    (start: start, end: end, mode: mode, crew: false, slot: CardSlot.driver);

ActivityPeriod log(int id, DateTime start, DateTime? end, DriverMode mode) =>
    ActivityPeriod(id: id, mode: mode, start: start, end: end);

String show(List<ActivityPeriod> ps) =>
    [for (final p in ps) _show(p)].join(', ');

String _show(ActivityPeriod p) {
  final end = p.end;
  final to = end == null ? '…' : '${end.hour}:${end.minute}';
  return '${p.id ?? '-'} ${p.mode.name} ${p.start.hour}:${p.start.minute}–$to';
}

void main() {
  group('BT-24: перенос карты в журнал', () {
    test('карта заменяет журнал на своём отрезке; до и после — журнал, на '
        'краях обрезан, идущая запись продолжается', () {
      final m = mergeCard(
        card: [
          card(t(6), t(8), DriverMode.rest),
          card(t(8), t(12), DriverMode.driving),
          card(t(12), t(14), DriverMode.rest),
        ],
        journal: [
          log(1, t(0), t(7), DriverMode.rest),
          log(2, t(7), t(13), DriverMode.driving),
          log(3, t(13), null, DriverMode.otherWork),
        ],
      );
      expect(m.from, t(6));
      expect(m.until, t(14));
      expect(
        show(m.after),
        '1 rest 0:0–6:0, - rest 6:0–8:0, - driving 8:0–12:0, '
        '- rest 12:0–14:0, 3 otherWork 14:0–…',
      );
    });

    test('где карта не знает режима — записи журнала, а где пусто и в '
        'журнале — отдых', () {
      final m = mergeCard(
        card: [
          card(t(6), t(8), DriverMode.driving),
          card(t(8), t(12), null),
          card(t(12), t(13), DriverMode.rest),
        ],
        journal: [log(1, t(9), t(10), DriverMode.otherWork)],
      );
      expect(
        show(m.after),
        '- driving 6:0–8:0, - rest 8:0–9:0, - otherWork 9:0–10:0, '
        '- rest 10:0–12:0, - rest 12:0–13:0',
      );
    });

    test('запись журнала шире всей карты — кусок до карты со своим id, '
        'после — новой записью', () {
      final m = mergeCard(
        card: [card(t(8), t(10), DriverMode.driving)],
        journal: [log(1, t(6), t(12), DriverMode.rest)],
      );
      expect(
        show(m.after),
        '1 rest 6:0–8:0, - driving 8:0–10:0, - rest 10:0–12:0',
      );
    });

    test('паром — по особым условиям карты', () {
      final m = mergeCard(
        card: [card(t(6), t(10), DriverMode.rest)],
        journal: const [],
        conditions: [
          (at: t(6), type: SpecificCondition.ferryBegin),
          (at: t(10), type: SpecificCondition.ferryEnd),
        ],
      );
      expect(m.after.single.ferry, isTrue);
    });
  });

  group('BT-37: в сверку и журнал — последние 56 суток карты', () {
    DateTime day(int d, [int h = 0]) => DateTime.utc(2026, 10, d, h);

    test('старше 56 суток — пропускаем, запись через границу обрезана на '
        '00:00 UTC первых суток, места — с той же границы', () {
      // Считана 11.12 в 14:00 UTC: 56 суток — с 17.10 по 11.12
      final read = DateTime.utc(2026, 12, 11, 14);
      final recent = recentCard(
        [
          card(day(1), day(16, 20), DriverMode.rest),
          card(day(16, 20), day(17, 3), DriverMode.driving),
          card(day(17, 3), DateTime.utc(2026, 12, 11, 8), DriverMode.rest),
          card(DateTime.utc(2026, 12, 11, 8), read, DriverMode.driving),
        ],
        places: [
          (at: day(16, 20), kind: CardPlaceKind.begin, country: 'PL'),
          (at: day(17), kind: CardPlaceKind.end, country: 'D'),
          (at: day(18, 6), kind: CardPlaceKind.begin, country: 'D'),
        ],
      );
      expect(recent.periods.first.start, day(17));
      expect(recent.periods.first.mode, DriverMode.driving);
      expect(recent.periods.last.end, read);
      expect(recent.periods, hasLength(3));
      expect([for (final p in recent.places) p.country], ['D', 'D']);
    });

    test('карта короче 56 суток — целиком', () {
      final periods = [
        card(t(6), t(8), DriverMode.rest),
        card(t(8), t(12), DriverMode.driving),
      ];
      final recent = recentCard(periods);
      expect(recent.periods, periods);
      expect(recentCard(const []).periods, isEmpty);
    });

    test('считана в 00:00 UTC — последние сутки вчерашние', () {
      final recent = recentCard([
        card(day(1), DateTime.utc(2026, 12, 11), DriverMode.rest),
      ]);
      expect(recent.periods.single.start, day(16));
    });

    test('столько же суток и та же граница, что у периода проверки', () {
      final read = DateTime.utc(2026, 12, 11, 14);
      final recent = recentCard([card(day(1), read, DriverMode.rest)]);
      expect(cardRecentDays, inspectionDays);
      expect(recent.periods.single.start, inspectionStart(read));
    });
  });
}
