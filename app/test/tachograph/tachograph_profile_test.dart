import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tachogo/tachograph/card_download.dart';
import 'package:tachogo/tachograph/exchange_log.dart';
import 'package:tachogo/tachograph/its_client.dart';
import 'package:tachogo/tachograph/tachograph_platform.dart';
import 'package:tachogo/tachograph/tachograph_profile.dart';
import 'package:tachogo/tachograph/tachograph_providers.dart';
import 'package:tachogo/tachograph/tachograph_values.dart';

import 'fake_tachograph.dart';

void main() {
  FoundDevice named(String name, {bool its = false}) =>
      FoundDevice(id: 'AA:BB', name: name, its: its);

  group('BT-25: профиль по найденному устройству', () {
    test('VDO — по «DTCO» или «VDO» в имени', () {
      for (final name in ['DTCO-ABC 1234X', 'DTCO 4.1a', 'vdo dtco']) {
        expect(
          TachographProfiles.forDevice(named(name, its: true)),
          TachographProfiles.vdoDtco,
          reason: name,
        );
      }
    });

    test('Stoneridge — «SE5000-<серийный>» или «Stoneridge» в имени', () {
      for (final name in ['SE5000-00000001', 'se5000-1', 'Stoneridge SE5000']) {
        expect(
          TachographProfiles.forDevice(named(name, its: true)),
          TachographProfiles.stoneridgeSe5000,
          reason: name,
        );
      }
    });

    test('незнакомое имя или без имени — общий Smart 2', () {
      for (final device in [
        named('', its: true),
        named('TACHO-1', its: true),
        named('Buds'),
        // «SE5000» не в начале имени — не реклама Stoneridge
        named('My SE5000 adapter'),
      ]) {
        expect(
          TachographProfiles.forDevice(device),
          TachographProfiles.smart2,
          reason: device.name,
        );
      }
    });

    test('журнал ведёт только проверенный VDO', () {
      expect(TachographProfiles.vdoDtco.verified, isTrue);
      expect(TachographProfiles.stoneridgeSe5000.verified, isFalse);
      expect(TachographProfiles.smart2.verified, isFalse);
      expect(TachographProfiles.smart2.maker, TachographMaker.unknown);
    });
  });

  group('BT-25: профиль VDO — прежние паузы DTCO 4.1a', () {
    late ProviderContainer container;
    setUp(() => container = ProviderContainer());
    tearDown(() => container.dispose());

    test('порт диагностики: как у ItsClient по умолчанию', () {
      final session = container.read(tachographSessionProvider)(
        FakeTachographPort(),
        ExchangeLog(),
        TachographProfiles.vdoDtco,
      );
      final defaults = ItsClient(FakeTachographPort(), log: ExchangeLog());
      final client = session.client;
      expect(client.timeout, defaults.timeout);
      expect(client.pendingTimeout, defaults.pendingTimeout);
      expect(client.subscribeSettle, const Duration(milliseconds: 1500));
      expect(client.subscribeSettle, defaults.subscribeSettle);
      expect(client.requestGap, const Duration(milliseconds: 350));
      expect(client.requestGap, defaults.requestGap);
    });

    test('порт выгрузки: 10 с, «подождите» — до 2 мин, 150 мс после '
        'кредитов', () {
      final client = container.read(tachographDownloadClientProvider)(
        FakeTachographPort(),
        ExchangeLog(),
        TachographProfiles.vdoDtco,
      );
      expect(client.timeout, const Duration(seconds: 10));
      expect(client.pendingTimeout, const Duration(minutes: 2));
      expect(client.requestGap, const Duration(milliseconds: 150));
      expect(client.subscribeSettle, const Duration(milliseconds: 1500));
    });

    test('карту не считываем 10 минут около 00:00 и 12:00 UTC', () {
      const vdo = TachographProfiles.vdoDtco;
      expect(vdo.cardBusyAroundUtc, [Duration.zero, const Duration(hours: 12)]);
      expect(vdo.cardBusyMargin, const Duration(minutes: 10));
    });
  });

  group('BT-31: профиль Stoneridge SE5000 до записей обмена', () {
    const se = TachographProfiles.stoneridgeSe5000;
    const vdo = TachographProfiles.vdoDtco;

    test('паузы и окно выгрузки — как у VDO: других проверенных нет', () {
      for (final (a, b) in [
        (se.diagnostics, vdo.diagnostics),
        (se.download, vdo.download),
      ]) {
        expect(a.timeout, b.timeout);
        expect(a.pendingTimeout, b.pendingTimeout);
        expect(a.subscribeSettle, b.subscribeSettle);
        expect(a.requestGap, b.requestGap);
      }
      expect(se.cardBusyAroundUtc, vdo.cardBusyAroundUtc);
      expect(se.cardBusyMargin, vdo.cardBusyMargin);
    });

    test('шаги сопряжения — свои: Stoneridge', () {
      expect(se.maker, TachographMaker.stoneridge);
      expect(TachographMaker.stoneridge.brand, 'Stoneridge');
      expect(TachographMaker.stoneridge.model, 'SE5000');
    });
  });

  group('BT-25: окно считывания карты — из профиля', () {
    final reading = TachographReading(
      at: DateTime.utc(2026, 11, 26),
      moving: false,
      coDriverCard: false,
    );

    test('без занятых моментов — можно и в 00:05', () {
      const open = TachographProfile(
        id: 'test',
        maker: TachographMaker.unknown,
        verified: false,
        cardBusyAroundUtc: [],
      );
      final at = DateTime.utc(2026, 11, 26, 0, 5);
      expect(cardReadAllowed(reading, at), isFalse);
      expect(cardReadAllowed(reading, at, profile: open), isTrue);
    });

    test('окно у 00:00 захватывает и конец прошлых суток', () {
      expect(
        cardReadAllowed(reading, DateTime.utc(2026, 11, 26, 23, 55)),
        isFalse,
      );
      expect(
        cardReadAllowed(reading, DateTime.utc(2026, 11, 26, 23, 49)),
        isTrue,
      );
    });
  });

  group('BT-35: нужно ли тахографу обновление ПО', () {
    const vdo = TachographProfiles.vdoDtco;

    test('VDO: DTCO 4.1 (04.01.26) — нужно, 4.1a (04.01.36) и новее — нет', () {
      expect(vdo.updateTo, 'DTCO 4.1a');
      expect(vdo.needsUpdate('04.01.26'), isTrue);
      expect(vdo.needsUpdate('04.01.35'), isTrue);
      expect(vdo.needsUpdate('04.01.36'), isFalse);
      expect(vdo.needsUpdate('04.01.40'), isFalse);
      expect(vdo.needsUpdate('04.02.00'), isFalse);
      expect(vdo.needsUpdate('V04.01.40'), isFalse);
    });

    test('версии нет или она в другом виде — не знаем, не отказываем', () {
      expect(vdo.needsUpdate(null), isNull);
      expect(vdo.needsUpdate('1619'), isNull);
      expect(vdo.needsUpdate('05.00.01'), isNull);
      expect(vdo.needsUpdate('A2C1234567'), isNull);
    });

    test('Stoneridge и общий Smart 2 — минимум неизвестен', () {
      expect(TachographProfiles.stoneridgeSe5000.needsUpdate('1014'), isNull);
      expect(TachographProfiles.smart2.needsUpdate('04.01.26'), isNull);
    });
  });

  group('BT-36: адаптеры к тахографу — не тахограф', () {
    test(
      'SmartLink, Tacholink, DLK — адаптеры, в списке тахографов их нет',
      () {
        for (final name in [
          'VDO SmartLink',
          'SMARTLINK-1234',
          'Tacholink 2',
          'TACHO LINK',
          'DLK Pro BT',
        ]) {
          final device = named(name, its: true);
          expect(device.isAdapter, isTrue, reason: name);
          expect(device.looksLikeTachograph, isFalse, reason: name);
        }
      },
    );

    test('тахографы — не адаптеры', () {
      for (final name in ['DTCO-ABC 1234X', 'SE5000-00000001', 'TACHO-1']) {
        expect(named(name).isAdapter, isFalse, reason: name);
        expect(named(name).looksLikeTachograph, isTrue, reason: name);
      }
    });
  });
}
