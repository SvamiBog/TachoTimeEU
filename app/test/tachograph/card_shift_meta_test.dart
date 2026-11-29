import 'package:flutter_test/flutter_test.dart';
import 'package:tacho_engine/card.dart';
import 'package:tacho_engine/tacho_engine.dart';
import 'package:tachogo/data/journal/shift_meta.dart';
import 'package:tachogo/tachograph/card_shift_meta.dart';

DateTime t(int d, int h, [int m = 0]) => DateTime.utc(2026, 11, d, h, m);

ActivityPeriod log(DateTime start, DateTime end, DriverMode mode) =>
    ActivityPeriod(mode: mode, start: start, end: end);

CardPlace place(DateTime at, CardPlaceKind kind, String country) =>
    (at: at, kind: kind, country: country);

void main() {
  // Смены с карты: 10.11 8:00–12:00 и 11.11 7:00–11:00, отдых до 12.11
  final shifts = analyzeTimeline([
    log(t(10, 0), t(10, 8), DriverMode.rest),
    log(t(10, 8), t(10, 12), DriverMode.driving),
    log(t(10, 12), t(11, 7), DriverMode.rest),
    log(t(11, 7), t(11, 11), DriverMode.driving),
    log(t(11, 11), t(12, 0), DriverMode.rest),
  ], t(12, 0)).shifts;
  final now = t(12, 0);

  group('BT-24: страны и заметки смен после переноса карты', () {
    test('страны — с карты, где введены; остальное и заметка — со смены '
        'журнала, что дольше всех пересекается', () {
      final meta = cardShiftMeta(
        shifts: shifts,
        now: now,
        places: [
          place(t(11, 6, 58), CardPlaceKind.begin, 'CH'),
          place(t(11, 11, 2), CardPlaceKind.end, 'CH'),
        ],
        before: [
          // Смена итогом 10.11 7:30–12:30 и короткая — 10.11 12:30–13:00
          (
            start: t(10, 7, 30),
            end: t(10, 12, 30),
            meta: const ShiftMeta(
              startCountry: 'PL',
              endCountry: 'D',
              note: 'паром',
            ),
          ),
          (
            start: t(10, 12, 30),
            end: t(10, 13),
            meta: const ShiftMeta(startCountry: 'A'),
          ),
          // Смена из записей 11.11 — страны в журнале D → D
          (
            start: t(11, 7),
            end: t(11, 11),
            meta: const ShiftMeta(startCountry: 'D', endCountry: 'D'),
          ),
        ],
      );
      expect(meta, {
        t(10, 8): const ShiftMeta(
          startCountry: 'PL',
          endCountry: 'D',
          note: 'паром',
        ),
        t(11, 7): const ShiftMeta(startCountry: 'CH', endCountry: 'CH'),
      });
    });

    test('страна карты вне списка приложения — как без страны; смене без '
        'стран и заметки нечего брать', () {
      final meta = cardShiftMeta(
        shifts: shifts,
        now: now,
        places: [place(t(10, 7, 58), CardPlaceKind.begin, 'YU')],
        before: const [],
      );
      expect(meta, isEmpty);
    });
  });
}
