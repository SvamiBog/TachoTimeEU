import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tachogo/features/export/report_exporter.dart';
import 'package:tachogo/features/tachograph/tachograph_screen.dart';
import 'package:tachogo/tachograph/exchange_log.dart';
import 'package:tachogo/tachograph/tachograph_platform.dart';
import 'package:tachogo/tachograph/tachograph_providers.dart';
import 'package:tachogo/tachograph/tachograph_values.dart';

import '../support/app_harness.dart';
import 'fake_tachograph.dart';
import 'fake_tachograph_platform.dart';

void main() {
  late FakeTachographPlatform platform;

  /// [log] — журнал обмена на экране, как в сборке разработчика;
  /// [cardFile] — последний считанный файл карты.
  Future<void> pump(
    WidgetTester tester,
    FakeTachographPlatform p, {
    bool log = false,
    String? cardFile,
    ReportSharer? sharer,
  }) {
    platform = p;
    return pumpScreen(
      tester,
      const TachographScreen(),
      overrides: [
        tachographPlatformProvider.overrideWithValue(p),
        tachographLogVisibleProvider.overrideWithValue(log),
        tachographLastCardFileProvider.overrideWith((ref) async => cardFile),
        if (sharer != null) reportSharerProvider.overrideWithValue(sharer),
        tachographLogProvider.overrideWithValue(
          ExchangeLog(now: () => DateTime.utc(2026, 9, 22, 12)),
        ),
        ...fastTachographSession(),
      ],
    );
  }

  /// Дать обмену с поддельным тахографом пройти: таймеры ожиданий и опроса
  /// идут по поддельному времени теста.
  Future<void> exchange(WidgetTester tester) async {
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  group('BT-10: экран «Тахограф по Bluetooth»', () {
    testWidgets('начало: что делает приложение и четыре шага', (tester) async {
      await pump(tester, FakeTachographPlatform());
      expect(find.text('Тахограф по Bluetooth'), findsOneWidget);
      expect(find.text('Бета · только чтение'), findsOneWidget);
      expect(find.textContaining('Ничего не сохраняет'), findsOneWidget);
      expect(find.textContaining('карту водителя'), findsOneWidget);
      // Порядок из руководства DTCO: сопряжение в настройках, потом поиск
      expect(find.textContaining('Bluetooth → сопряжение'), findsOneWidget);
      expect(find.textContaining('значок Bluetooth'), findsOneWidget);
      expect(find.text('Найти тахограф'), findsOneWidget);
      await unmount(tester);
    });

    testWidgets('поиск: тахограф в списке, «все устройства» — и наушники', (
      tester,
    ) async {
      await pump(tester, FakeTachographPlatform());
      await tester.tap(find.text('Найти тахограф'));
      await exchange(tester);
      expect(find.text('Ищем тахограф рядом…'), findsOneWidget);
      expect(find.text('DTCO 4.1a'), findsOneWidget);
      expect(find.text('Buds'), findsNothing);
      await tester.tap(find.text('Все устройства Bluetooth'));
      await tester.pump();
      expect(find.text('Buds'), findsOneWidget);
      await tester.tap(find.text('Остановить'));
      await exchange(tester);
      expect(find.text('Найти тахограф'), findsOneWidget);
      await unmount(tester);
    });

    testWidgets('подключено: режим, едет, вождение сегодня и за неделю', (
      tester,
    ) async {
      await pump(tester, FakeTachographPlatform());
      await tester.tap(find.text('Найти тахограф'));
      await exchange(tester);
      await tester.tap(find.text('DTCO 4.1a'));
      await exchange(tester);
      await exchange(tester);
      expect(find.text('Вождение'), findsOneWidget);
      expect(find.text('едет'), findsOneWidget);
      expect(find.text('Второй водитель'), findsOneWidget);
      expect(find.text('Готовность'), findsOneWidget);
      // 90 мин непрерывного вождения, 15 мин перерывов, 5 ч за день
      expect(find.text('1:30'), findsNWidgets(2));
      expect(find.text('0:15'), findsOneWidget);
      expect(find.text('5:00'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.textContaining('переключается по тахографу'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.textContaining('переключается по тахографу'), findsOneWidget);
      await tester.tap(find.text('Отключить'));
      await exchange(tester);
      expect(platform.last!.closed, isTrue);
      expect(find.text('Найти тахограф'), findsOneWidget);
      await unmount(tester);
    });

    testWidgets('нет разрешения: «Разрешить» и настройки', (tester) async {
      await pump(
        tester,
        FakeTachographPlatform(permitted: false, grants: false),
      );
      await tester.tap(find.text('Найти тахограф'));
      await exchange(tester);
      expect(find.textContaining('устройствам поблизости'), findsOneWidget);
      await tester.tap(find.text('Открыть настройки'));
      await tester.pump();
      expect(platform.opened, ['app']);
      await unmount(tester);
    });

    testWidgets('Bluetooth выключен: кнопка открывает его настройки', (
      tester,
    ) async {
      await pump(
        tester,
        FakeTachographPlatform(readiness: BluetoothReadiness.off),
      );
      await tester.tap(find.text('Найти тахограф'));
      await exchange(tester);
      expect(find.text('Bluetooth на телефоне выключен.'), findsOneWidget);
      await tester.tap(find.text('Включить Bluetooth'));
      await tester.pump();
      expect(platform.opened, ['bluetooth']);
      await unmount(tester);
    });

    testWidgets('ошибка: «не тахограф» — «не поддерживается», снова — новый '
        'поиск', (tester) async {
      await pump(
        tester,
        FakeTachographPlatform(failure: ConnectFailure.notTachograph),
      );
      await tester.tap(find.text('Найти тахограф'));
      await exchange(tester);
      await tester.tap(find.text('DTCO 4.1a'));
      await exchange(tester);
      expect(find.text('Это устройство не поддерживается.'), findsOneWidget);
      expect(find.text('Сообщить о проблеме'), findsOneWidget);
      await tester.tap(find.text('Попробовать снова'));
      await exchange(tester);
      expect(find.text('Ищем тахограф рядом…'), findsOneWidget);
      expect(platform.scans, 2);
      await unmount(tester);
    });

    testWidgets('BT-13, BT-35: тахограф отклоняет запись — «не '
        'поддерживается», можно повторить', (tester) async {
      await pump(
        tester,
        FakeTachographPlatform(
          port: () =>
              FakeTachographPort(values: drivingValues(), rejectsWrites: true),
        ),
      );
      await tester.tap(find.text('Найти тахограф'));
      await exchange(tester);
      await tester.tap(find.text('DTCO 4.1a'));
      await exchange(tester);
      await exchange(tester);
      expect(find.text('Это устройство не поддерживается.'), findsOneWidget);
      expect(find.text('Попробовать снова'), findsOneWidget);
      await unmount(tester);
    });

    testWidgets('BT-15: сопряжение не закончилось — что сделать', (
      tester,
    ) async {
      await pump(
        tester,
        FakeTachographPlatform(failure: ConnectFailure.pairing),
      );
      await tester.tap(find.text('Найти тахограф'));
      await exchange(tester);
      await tester.tap(find.text('DTCO 4.1a'));
      await exchange(tester);
      expect(find.textContaining('Сопряжение не завершилось'), findsOneWidget);
      expect(find.text('Попробовать снова'), findsOneWidget);
      await tester.tap(find.text('Настройки Bluetooth'));
      expect(platform.opened, ['bluetooth']);
      await unmount(tester);
    });

    testWidgets('BT-17: телефон не сопряжён — инструкция и настройки '
        'Bluetooth, к тахографу не подключаемся', (tester) async {
      await pump(tester, FakeTachographPlatform(bond: BondState.none));
      await tester.tap(find.text('Найти тахограф'));
      await exchange(tester);
      await tester.tap(find.text('DTCO 4.1a'));
      await exchange(tester);
      expect(
        find.textContaining('Телефон ещё не сопряжён с тахографом'),
        findsOneWidget,
      );
      expect(platform.connections, isEmpty);
      await tester.tap(find.text('Настройки Bluetooth'));
      expect(platform.opened, ['bluetooth']);
      // Сопрягли в настройках — «Попробовать снова» подключает
      platform.bond = BondState.bonded;
      await tester.tap(find.text('Попробовать снова'));
      await exchange(tester);
      await exchange(tester);
      expect(platform.connections, hasLength(1));
      await unmount(tester);
    });

    testWidgets('не сборка разработчика — журнала на экране нет', (
      tester,
    ) async {
      await pump(tester, FakeTachographPlatform());
      await tester.tap(find.text('Найти тахограф'));
      await exchange(tester);
      expect(find.text('Скопировать журнал'), findsNothing);
      expect(find.textContaining('scan started'), findsNothing);
      expect(find.text('Сообщить о проблеме'), findsNothing);
      await unmount(tester);
    });
  });

  group('BT-32: шаги Stoneridge SE5000', () {
    testWidgets('начало: VDO по умолчанию; «Stoneridge» — пять шагов SE5000 '
        'и «ещё не проверен»', (tester) async {
      await pump(tester, FakeTachographPlatform());
      expect(find.text('ВАШ ТАХОГРАФ'), findsOneWidget);
      expect(find.text('DTCO 4.1a'), findsOneWidget);
      expect(find.textContaining('Bluetooth → сопряжение'), findsOneWidget);
      await tester.tap(find.text('Stoneridge'));
      await tester.pump();
      expect(find.textContaining('Bluetooth → сопряжение'), findsNothing);
      expect(find.textContaining('личные данные'), findsOneWidget);
      expect(find.textContaining('Включить Bluetooth'), findsOneWidget);
      expect(find.textContaining('Сопрячь новое устройство'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.textContaining('ещё не проверен'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('5'), findsOneWidget);
      expect(find.textContaining('сопряжение завершено'), findsOneWidget);
      await unmount(tester);
    });

    testWidgets('SE5000 не сопряжён — как сопрячь Stoneridge, хотя выбран '
        'VDO', (tester) async {
      await pump(
        tester,
        FakeTachographPlatform(devices: const [se5000], bond: BondState.none),
      );
      await tester.tap(find.text('Найти тахограф'));
      await exchange(tester);
      await tester.tap(find.text(se5000.name));
      await exchange(tester);
      expect(
        find.textContaining('Телефон ещё не сопряжён с тахографом'),
        findsOneWidget,
      );
      expect(find.textContaining('Сопрячь новое устройство'), findsOneWidget);
      expect(platform.connections, isEmpty);
      await unmount(tester);
    });

    testWidgets('SE5000 подключён — данные есть, журнал по ним не ведём', (
      tester,
    ) async {
      await pump(tester, FakeTachographPlatform(devices: const [se5000]));
      await tester.tap(find.text('Найти тахограф'));
      await exchange(tester);
      await tester.tap(find.text(se5000.name));
      await exchange(tester);
      await exchange(tester);
      expect(find.text('Вождение'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.textContaining('журнал по ним вести не будем'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.textContaining('переключается по тахографу'), findsNothing);
      await unmount(tester);
    });
  });

  group('BT-35: только 4.1a и новее', () {
    Future<FakeTachographPlatform> connectWith(
      WidgetTester tester,
      String? version,
    ) async {
      final platform = FakeTachographPlatform(
        port: () => FakeTachographPort(
          values: {
            ...drivingValues(),
            if (version != null)
              TachoDid.softwareVersion.id: ascii.encode(version),
          },
        ),
      );
      await pump(tester, platform);
      await tester.tap(find.text('Найти тахограф'));
      await exchange(tester);
      await tester.tap(find.text('DTCO 4.1a'));
      await exchange(tester);
      await exchange(tester);
      return platform;
    }

    testWidgets('DTCO 4.1 без обновления — «нужно обновить ПО до DTCO '
        '4.1a», данных нет, снова — новый поиск', (tester) async {
      final platform = await connectWith(tester, '04.01.26');
      expect(
        find.text('Нужно обновить ПО тахографа до DTCO 4.1a.'),
        findsOneWidget,
      );
      expect(find.text('Версия ПО'), findsNothing);
      expect(find.text('Второй водитель'), findsNothing);
      await tester.tap(find.text('Попробовать снова'));
      await exchange(tester);
      expect(platform.scans, 2);
      await unmount(tester);
    });

    testWidgets('4.1a — данные и версия ПО', (tester) async {
      await connectWith(tester, '04.01.40');
      expect(find.text('Второй водитель'), findsOneWidget);
      expect(find.text('Версия ПО'), findsOneWidget);
      expect(find.text('04.01.40'), findsOneWidget);
      expect(find.textContaining('обновить'), findsNothing);
      await unmount(tester);
    });

    testWidgets('подключился, а версию не отдал — данные как раньше, без '
        'строки версии', (tester) async {
      await connectWith(tester, null);
      expect(find.text('Второй водитель'), findsOneWidget);
      expect(find.text('Версия ПО'), findsNothing);
      expect(find.textContaining('обновить'), findsNothing);
      expect(find.textContaining('не поддерживается'), findsNothing);
      await unmount(tester);
    });

    testWidgets('не подключился — «не поддерживается», без подсказок про '
        'обновление и при поиске', (tester) async {
      await pump(
        tester,
        FakeTachographPlatform(failure: ConnectFailure.refused),
      );
      await tester.tap(find.text('Найти тахограф'));
      await exchange(tester);
      expect(find.textContaining('обнов'), findsNothing);
      await tester.tap(find.text('DTCO 4.1a'));
      await exchange(tester);
      expect(find.text('Это устройство не поддерживается.'), findsOneWidget);
      expect(find.textContaining('обнов'), findsNothing);
      await unmount(tester);
    });
  });

  group('BT-12: журнал обмена на экране — сборка разработчика', () {
    testWidgets('BT-21: карту уже считывали — «Поделиться файлом карты» '
        'отдаёт файл байт в байт', (tester) async {
      final dir = Directory.systemTemp.createTempSync('card');
      addTearDown(() => dir.deleteSync(recursive: true));
      final file = File('${dir.path}/card_20261128_135815.ddd')
        ..writeAsBytesSync([0x05, 0x0E, 0x00, 0x00, 0x04, 1, 2, 3, 4]);
      final sharer = _FakeSharer();
      await pump(
        tester,
        FakeTachographPlatform(),
        log: true,
        cardFile: file.path,
        sharer: sharer,
      );
      await tester.pump();
      // Строка ниже видна — значит, и эта не под кнопкой внизу экрана
      await tester.scrollUntilVisible(
        find.text('Сообщить о проблеме'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pump();
      await tester.tap(find.text('Поделиться файлом карты'));
      await tester.pump();
      expect(sharer.shared.single.fileName, 'card_20261128_135815.ddd');
      expect(sharer.shared.single.bytes, file.readAsBytesSync());
      await unmount(tester);
    });

    testWidgets('BT-21: карту не считывали — кнопки нет', (tester) async {
      await pump(tester, FakeTachographPlatform(), log: true);
      await tester.pump();
      expect(find.text('Поделиться файлом карты'), findsNothing);
      await unmount(tester);
    });

    testWidgets('BT-21: подключено — «Считать карту» только по кнопке и '
        'после предупреждения про отметку на карте', (tester) async {
      await pump(tester, FakeTachographPlatform(), log: true);
      expect(find.text('Считать карту'), findsNothing);
      await tester.tap(find.text('Найти тахограф'));
      await exchange(tester);
      await tester.tap(find.text('DTCO 4.1a'));
      await exchange(tester);
      await exchange(tester);
      // Строка ниже «Считать карту» видна — значит, и она не под кнопкой
      await tester.scrollUntilVisible(
        find.text('Сообщить о проблеме'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pump();
      await tester.tap(find.text('Считать карту'));
      for (var i = 0; i < 5; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(find.text('Считать карту через тахограф?'), findsOneWidget);
      expect(find.textContaining('28 дней'), findsOneWidget);
      // Передумал — карту не трогаем
      await tester.tap(find.text('Отмена'));
      for (var i = 0; i < 5; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(platform.last!.downloadPort!.requests, isEmpty);
      await unmount(tester);
    });

    testWidgets('пока пусто — подсказка; поиск — строки появляются сразу', (
      tester,
    ) async {
      await pump(tester, FakeTachographPlatform(), log: true);
      expect(find.text('ЖУРНАЛ ОБМЕНА · СБОРКА РАЗРАБОТЧИКА'), findsOneWidget);
      expect(find.text('Пока пусто: начните поиск тахографа.'), findsOneWidget);
      await tester.tap(find.text('Найти тахограф'));
      await exchange(tester);
      expect(find.textContaining('scan started'), findsOneWidget);
      expect(find.textContaining('bluetooth ready'), findsOneWidget);
      expect(
        find.textContaining('found DTCO 4.1a AA:BB its=true'),
        findsOneWidget,
      );
      // Чужие устройства рядом в журнал не попадают
      expect(find.textContaining('Buds'), findsNothing);
      await unmount(tester);
    });

    testWidgets('во время поиска — «Скопировать журнал» и «Сообщить о '
        'проблеме»; копия — весь журнал', (tester) async {
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied =
                (call.arguments as Map<Object?, Object?>)['text'] as String?;
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      await pump(tester, FakeTachographPlatform(), log: true);
      await tester.tap(find.text('Найти тахограф'));
      await exchange(tester);
      expect(find.text('Сообщить о проблеме'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Скопировать журнал'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Скопировать журнал'));
      await tester.pump();
      expect(copied, startsWith('Tachograph Bluetooth log (UTC):'));
      expect(copied, contains('* scan started'));
      expect(
        find.text('Журнал скопирован — вставьте его в сообщение.'),
        findsOneWidget,
      );
      await unmount(tester);
    });

    testWidgets('ошибка подключения — «Сообщить о проблеме» один раз, в '
        'разделе журнала', (tester) async {
      await pump(
        tester,
        FakeTachographPlatform(failure: ConnectFailure.notTachograph),
        log: true,
      );
      await tester.tap(find.text('Найти тахограф'));
      await exchange(tester);
      await tester.tap(find.text('DTCO 4.1a'));
      await exchange(tester);
      expect(find.text('Это устройство не поддерживается.'), findsOneWidget);
      expect(find.text('Сообщить о проблеме'), findsOneWidget);
      expect(find.textContaining('failed: notTachograph'), findsOneWidget);
      await unmount(tester);
    });
  });
}

class _FakeSharer implements ReportSharer {
  final shared = <({String fileName, Uint8List bytes})>[];

  @override
  Future<void> share({
    required String fileName,
    required Uint8List bytes,
    required String mimeType,
  }) async => shared.add((fileName: fileName, bytes: bytes));
}
