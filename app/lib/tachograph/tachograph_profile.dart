/// Tachograph makers and what the app does differently for each of them: how
/// to recognise one in the scan, how the driver pairs it, the pauses of the
/// ITS link and when the driver card may be read. The protocol itself — ITS
/// packets and credits, UDS, appendix 7 — is one for every smart tachograph
/// (`docs/research/second-tachograph.md`).
library;

import 'package:flutter/foundation.dart' show immutable;
import 'package:tachogo/tachograph/tachograph_platform.dart';

/// Who made the tachograph: decides the pairing steps the driver sees.
enum TachographMaker {
  /// Continental VDO DTCO 4.1a и новее.
  vdo,

  /// Stoneridge SE5000 Smart 2 (SE5000-8.1).
  stoneridge,

  /// Тахограф Smart 2, имя которого не узнали: шаги — как у VDO.
  unknown,
}

/// Brand and model names of a maker: the same in every language.
extension TachographMakerNames on TachographMaker {
  /// Марка — на переключателе первого экрана.
  String get brand => switch (this) {
    TachographMaker.vdo => 'VDO',
    TachographMaker.stoneridge => 'Stoneridge',
    TachographMaker.unknown => 'Smart 2',
  };

  /// Модель — второй строкой под маркой.
  String get model => switch (this) {
    TachographMaker.vdo => 'DTCO 4.1a',
    TachographMaker.stoneridge => 'SE5000',
    TachographMaker.unknown => '',
  };
}

/// Pauses and waits of one ITS link (diagnostics or download).
@immutable
class ItsTimings {
  const new({
    this.timeout = const Duration(seconds: 5),
    this.pendingTimeout,
    this.subscribeSettle = const Duration(milliseconds: 1500),
    this.requestGap = const Duration(milliseconds: 350),
  });

  /// Сколько ждать ответа и кредитов на отправку.
  final Duration timeout;

  /// Сколько ждать после «подождите» (78); null — как [timeout].
  final Duration? pendingTimeout;

  /// Пауза после каждой подписки (CCCD), до первых кредитов.
  final Duration subscribeSettle;

  /// Пауза между своими кредитами и пакетом FIFO.
  final Duration requestGap;
}

/// What the app does differently for one kind of tachograph.
@immutable
class TachographProfile {
  const new({
    required this.id,
    required this.maker,
    required this.verified,
    this.diagnostics = const ItsTimings(),
    this.download = const ItsTimings(
      timeout: Duration(seconds: 10),
      pendingTimeout: Duration(minutes: 2),
      requestGap: Duration(milliseconds: 150),
    ),
    this.cardBusyAroundUtc = const [Duration.zero, Duration(hours: 12)],
    this.cardBusyMargin = const Duration(minutes: 10),
    this.minSoftware,
    this.updateTo,
  });

  /// Имя профиля в журнале обмена.
  final String id;

  final TachographMaker maker;

  /// Проверен на настоящем тахографе: только тогда режим журнала идёт по
  /// нему (BT-20). Непроверенный тахограф данные показывает, журнал не
  /// трогает — пока записи обмена не подтвердят единицы и смысл значений.
  final bool verified;

  /// Порт диагностики: опрос данных водителя и машины.
  final ItsTimings diagnostics;

  /// Порт выгрузки карты: ответ на запрос части может идти дольше, пока
  /// тахограф читает карту. По умолчанию — как у DTCO 4.1a: после
  /// «подождите» ждём до 2 мин (на экране тахографа — анимация считывания,
  /// 10 с не хватило 27.11.2026); после своих кредитов — 150 мс, а не 350:
  /// части идут подряд, Tacho-Command ждал 100 мс (28.11.2026: 269 частей
  /// за 5 мин).
  final ItsTimings download;

  /// Около этих моментов суток UTC тахограф занят самопроверкой, и карту
  /// не считывают (VDO: 00:00 и 12:00).
  final List<Duration> cardBusyAroundUtc;

  /// Сколько минут до и после [cardBusyAroundUtc] карту не трогать.
  final Duration cardBusyMargin;

  /// Наименьшая версия ПО, с которой тахограф работает с приложениями;
  /// null — не знаем. Ниже — «нужно обновить», и приложение с ним не
  /// работает (решение владельца 2026-12-10: только 4.1a и новее).
  final List<int>? minSoftware;

  /// До чего обновить — для водителя: «DTCO 4.1a».
  final String? updateTo;

  /// Нужно ли тахографу обновление ПО по его версии [version]: null — не
  /// знаем (версии нет, минимум не известен или версия в другом виде).
  bool? needsUpdate(String? version) {
    final min = minSoftware;
    if (min == null || version == null) return null;
    final parts = [
      for (final m in RegExp(r'\d+').allMatches(version)) int.parse(m[0]!),
    ];
    // Другой вид или другая линейка — не сравниваем, чтобы не отказать зря
    if (parts.length != min.length || parts.first != min.first) return null;
    for (var i = 0; i < min.length; i++) {
      if (parts[i] != min[i]) return parts[i] < min[i];
    }
    return false;
  }

  @override
  String toString() => 'TachographProfile($id)';
}

/// The profiles the app knows and how a found device gets one.
abstract final class TachographProfiles {
  /// VDO DTCO 4.1a — проверен на тахографе владельца (BT-11…BT-24): все
  /// паузы и окна — оттуда.
  ///
  /// ПО по списку совместимости JRC: DTCO 4.1 — 04.01.26, 4.1a — 04.01.36;
  /// с 4.1 приложения по Bluetooth не работают, обновление до функций 4.1a
  /// ставят в мастерской при калибровке (VDO, с лета 2025).
  static const vdoDtco = TachographProfile(
    id: 'vdo-dtco',
    maker: TachographMaker.vdo,
    verified: true,
    minSoftware: [4, 1, 36],
    updateTo: 'DTCO 4.1a',
  );

  /// Stoneridge SE5000 Smart 2 — не проверен: протокол тот же, паузы и окно
  /// выгрузки пока как у VDO, пока записи обмена с настоящего SE5000 не
  /// покажут другое (E14.2). Отличается сопряжение — шаги на экране свои.
  static const stoneridgeSe5000 = TachographProfile(
    id: 'stoneridge-se5000',
    maker: TachographMaker.stoneridge,
    verified: false,
  );

  /// Тахограф Smart 2 с незнакомым именем (выбран во «Всех устройствах»):
  /// паузы VDO — единственные проверенные, журнал по нему не ведём.
  static const smart2 = TachographProfile(
    id: 'smart2',
    maker: TachographMaker.unknown,
    verified: false,
  );

  /// Имя Stoneridge в рекламе Bluetooth — «SE5000-<серийный>» (руководство
  /// SE5000-8.1, с. 33).
  static final _stoneridgeName = RegExp(
    r'^\s*SE5000|STONERIDGE',
    caseSensitive: false,
  );

  /// Имя VDO в рекламе — «DTCO-…» (DTCO 4.1a владельца, 25.11.2026).
  static final _vdoName = RegExp('DTCO|VDO', caseSensitive: false);

  /// Профиль найденного устройства — по имени в рекламе Bluetooth.
  static TachographProfile forDevice(FoundDevice device) {
    final name = device.name;
    if (_stoneridgeName.hasMatch(name)) return stoneridgeSe5000;
    if (_vdoName.hasMatch(name)) return vdoDtco;
    return smart2;
  }
}
