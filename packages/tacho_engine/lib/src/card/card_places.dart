/// Places from a driver card (EF Places, FID 0506): the country the driver
/// enters at the tachograph when a daily work period begins and ends, and the
/// countries entered on the way (how border crossings were recorded before
/// second-generation version 2 cards). When the app moves a card into its log,
/// the countries of the shifts come from here.
///
/// Format — Regulation (EU) 2016/799, Annex 1C, Appendix 1:
/// - CardPlaceDailyWorkPeriod: the pointer to the newest record (1 byte in the
///   first generation, 2 in the second), then the records;
/// - PlaceRecord: entryTime (TimeReal, 4 bytes), entryTypeDailyWorkPeriod (1:
///   0, 2, 4 — begin, 1, 3, 5 — end; how the time was set does not matter
///   here), dailyWorkPeriodCountry (NationNumeric, 1), region (1), odometer
///   (3): 10 bytes; the second generation adds the GNSS place (11): 21 bytes;
/// - NationNumeric: the tachograph's country codes, the same ones the app
///   shows (`D`, `PL`, `CH`).
library;

import 'dart:typed_data';

import 'package:tacho_engine/tacho_engine.dart';

/// Whether a place was entered when a daily work period began or ended.
enum CardPlaceKind { begin, end }

/// A place record: when, begin or end, and the country as the tachograph's
/// code; null — no country, or a code outside the list.
typedef CardPlace = ({DateTime at, CardPlaceKind kind, String? country});

/// Countries of a shift taken from the card: where it began and ended.
typedef ShiftPlaces = ({String? from, String? to});

/// NationNumeric по порядку кодов: '00'H — нет данных, '01'H — A, …,
/// '37'H — TJ (список JRC, dtc.jrc.ec.europa.eu/dtc_nation_codes.php.html).
/// 'FD'H–'FF'H (EC, EUR, WLD) — не страна, для смены их не берём.
const _nations = <String?>[
  null, 'A', 'AL', 'AND', 'ARM', 'AZ', 'B', 'BG', 'BIH', 'BY', 'CH', 'CY', //
  'CZ', 'D', 'DK', 'E', 'EST', 'F', 'FIN', 'FL', 'FR', 'UK', 'GE', 'GR', 'H',
  'HR', 'I', 'IRL', 'IS', 'KZ', 'L', 'LT', 'LV', 'M', 'MC', 'MD', 'MK', 'N',
  'NL', 'P', 'PL', 'RO', 'RSM', 'RUS', 'S', 'SK', 'SLO', 'TM', 'TR', 'UA', 'V',
  'YU', 'MNE', 'SRB', 'UZ', 'TJ',
];

/// Код страны тахографа по NationNumeric; null — нет данных или не страна.
String? nationCode(int value) =>
    value < _nations.length ? _nations[value] : null;

/// Места из EF Places, от старых к новым. Пустые записи (время 0) и записи
/// неизвестного вида пропускаются.
List<CardPlace> readPlaces(Uint8List file, {required int generation}) {
  final pointer = generation == 2 ? 2 : 1;
  final size = generation == 2 ? 21 : 10;
  final data = ByteData.sublistView(file);
  final places = <CardPlace>[];
  for (var i = pointer; i + size <= file.length; i += size) {
    final seconds = data.getUint32(i);
    final type = file[i + 4];
    if (seconds == 0 || type > 5) continue;
    places.add((
      at: DateTime.fromMillisecondsSinceEpoch(seconds * 1000, isUtc: true),
      kind: type.isEven ? CardPlaceKind.begin : CardPlaceKind.end,
      country: nationCode(file[i + 5]),
    ));
  }
  return places..sort((a, b) => a.at.compareTo(b.at));
}

/// Страны смен по местам карты, ключ — начало смены. Начало — первое место
/// «начало» от конца предыдущей смены (у первой — за сутки до начала) до
/// конца этой: карту вставляют чуть раньше работы, а страны, введённые в
/// пути, — уже не начало. Конец — последнее место «конец» от начала этой
/// смены до начала следующей: карту извлекают уже на отдыхе, а за день её
/// могут вынуть и вставить снова. Смены без мест с карты не попадают.
Map<DateTime, ShiftPlaces> shiftPlaces(
  List<Shift> shifts,
  List<CardPlace> places,
) {
  final result = <DateTime, ShiftPlaces>{};
  for (var i = 0; i < shifts.length; i++) {
    final shift = shifts[i];
    final from = i > 0
        ? shifts[i - 1].end ?? shift.start
        : shift.start.subtract(const Duration(days: 1));
    final until = shift.end;
    final next = i + 1 < shifts.length ? shifts[i + 1].start : null;
    String? begin;
    String? end;
    for (final p in places) {
      if (p.country == null) continue;
      final afterStart = !p.at.isBefore(shift.start);
      if (p.kind == CardPlaceKind.begin &&
          begin == null &&
          !p.at.isBefore(from) &&
          (until == null || p.at.isBefore(until))) {
        begin = p.country;
      }
      if (p.kind == CardPlaceKind.end &&
          afterStart &&
          (next == null || p.at.isBefore(next))) {
        end = p.country;
      }
    }
    if (begin != null || end != null) {
      result[shift.start] = (from: begin, to: end);
    }
  }
  return result;
}
