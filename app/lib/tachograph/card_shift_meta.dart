/// Countries and notes of the log's shifts after the driver card was moved in.
/// The shifts are worked out anew from the card: their starts move, and the
/// ones entered as totals are gone, so what the driver wrote down has to move
/// with them. Countries come from the card's places where the driver entered
/// them at the tachograph (the card wins, decision 2026-11-26); the rest, and
/// the note, from the log's shift that overlaps the new one most.
library;

import 'package:tacho_engine/card.dart';
import 'package:tacho_engine/tacho_engine.dart';
import 'package:tachogo/data/countries/tacho_countries.dart';
import 'package:tachogo/data/journal/shift_meta.dart';

/// A log shift before the move: its span and what the driver wrote down.
typedef MetaSpan = ({DateTime start, DateTime end, ShiftMeta meta});

/// Страны и заметки смен [shifts] после переноса, ключ — начало смены.
/// [places] — места карты, [before] — смены журнала до переноса, [now] —
/// конец идущей смены. Смены, которым нечего взять, в ответ не попадают.
Map<DateTime, ShiftMeta> cardShiftMeta({
  required List<Shift> shifts,
  required List<CardPlace> places,
  required List<MetaSpan> before,
  required DateTime now,
}) {
  // Страну вне списка приложения не показать и не выбрать — как без страны
  String? known(String? code) =>
      code != null && TachoCountries.isValid(code) ? code : null;
  final fromCard = shiftPlaces(shifts, [
    for (final p in places) (at: p.at, kind: p.kind, country: known(p.country)),
  ]);
  final result = <DateTime, ShiftMeta>{};
  for (final shift in shifts) {
    final old = _overlapping(shift, before, now)?.meta ?? ShiftMeta.empty;
    final card = fromCard[shift.start];
    final meta = ShiftMeta(
      startCountry: card?.from ?? old.startCountry,
      endCountry: card?.to ?? old.endCountry,
      note: old.note,
    );
    if (meta != ShiftMeta.empty) result[shift.start] = meta;
  }
  return result;
}

/// Смена журнала до переноса с тем же началом, а нет — та, что дольше всех
/// пересекается со сменой [shift]; null — ни одна не пересекается.
MetaSpan? _overlapping(Shift shift, List<MetaSpan> before, DateTime now) {
  final end = shift.end ?? now;
  MetaSpan? best;
  var longest = Duration.zero;
  for (final s in before) {
    if (s.start == shift.start) return s;
    final from = s.start.isAfter(shift.start) ? s.start : shift.start;
    final to = s.end.isBefore(end) ? s.end : end;
    final overlap = to.difference(from);
    if (overlap > longest) {
      longest = overlap;
      best = s;
    }
  }
  return best;
}
