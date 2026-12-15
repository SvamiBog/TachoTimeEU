// Видео для декларации foreground service в Google Play
// (docs/beta/play-console.md, «Декларация foreground service: location»):
// водитель включает автоопределение в настройках, разрешает геолокацию и
// уведомления, сервис с постоянным уведомлением ставит «Вождение», когда
// машина поехала, и «Другую работу» через 3 мин стоянки, затем водитель
// выключает автоопределение.
//
// Не проверка и не входит в all_test.dart: запускает только workflow
// «Видео для Google Play» (`tool/play_video/record.sh`). Экран записывает,
// системные диалоги нажимает и точки GPS отправляет помощник хоста
// `tool/play_video/video_agent.sh` по командам `TACHOGO_HOST …`; подписи к
// видео — `tool/play_video/captions.txt`, по командам `caption <id>`.
// Интерфейс — английский: видео смотрит проверяющий Google.

import 'package:flutter/material.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:tacho_engine/tacho_engine.dart';
import 'package:tachogo/app.dart';
import 'package:tachogo/background/tracking_providers.dart';
import 'package:tachogo/background/tracking_service.dart';
import 'package:tachogo/background/tracking_task.dart';
import 'package:tachogo/core/widgets/mode_style.dart';
import 'package:tachogo/data/db/database_provider.dart';
import 'package:tachogo/data/journal/activity_repository.dart';
import 'package:tachogo/data/journal/journal_cleaner.dart';
import 'package:tachogo/data/journal/journal_providers.dart';
import 'package:tachogo/data/settings/settings_repository.dart';
import 'package:tachogo/features/home/mode_buttons.dart';
import 'package:tachogo/l10n/app_localizations.dart';

import 'auto_detect_test.dart' show driveKnots, startLat, startLon, stepLat;
import 'support/harness.dart';

/// Строки интерфейса на английском.
final AppLocalizations en = lookupAppLocalizations(const Locale('en'));

/// Ждёт [duration], дорисовывая кадры: приложение на экране.
Future<void> hold(WidgetTester tester, Duration duration) async {
  final watch = Stopwatch()..start();
  while (watch.elapsed < duration) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pump().timeout(const Duration(seconds: 30));
  }
}

/// Ждёт [duration] без кадров: приложение свёрнуто или поверх него
/// системный диалог — кадр в это время может не прийти.
Future<void> wait(WidgetTester tester, Duration duration) =>
    tester.runAsync(() => Future<void>.delayed(duration));

/// Сколько ещё ждать, чтобы уведомление сервиса успело обновиться: задача
/// обновляет его раз в [TrackingTaskHandler.refreshInterval] от запуска
/// сервиса, а смену режима автоопределением само не показывает. [sinceStart]
/// — время с запуска сервиса; запас — на задержку таймера и отрисовку.
Duration untilNotificationRefresh(Duration sinceStart) {
  const interval = TrackingTaskHandler.refreshInterval;
  const margin = Duration(seconds: 6);
  final ticks = sinceStart.inMilliseconds ~/ interval.inMilliseconds + 1;
  return interval * ticks + margin - sinceStart;
}

/// Открывает «Настройки» и прокручивает к переключателю автоопределения.
Future<Finder> showAutoSwitch(WidgetTester tester) async {
  await tester.tap(find.text(en.navSettings));
  await hold(tester, const Duration(milliseconds: 1500));
  final row = find.text(en.autoSwitch);
  await tester.scrollUntilVisible(
    row,
    150,
    scrollable: find.byType(Scrollable).first,
  );
  await hold(tester, const Duration(milliseconds: 1500));
  return row;
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'Видео для Google Play: автоопределение вождения от включения до '
    'выключения',
    timeout: const Timeout(Duration(minutes: 20)),
    // Без эмулятора нет плагинов и помощника хоста
    skip: !onDevice,
    (tester) async {
      // Экран рисуется, как у приложения, а не только по pump: запись
      // видит анимации и отсчёт времени.
      binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
      // Как main(): канал к сервису и контейнер с сообщением другому движку
      FlutterForegroundTask.initCommunicationPort();
      final container = ProviderContainer(
        overrides: [
          journalChangedCallbackProvider.overrideWithValue(
            TrackingMessages.notifyJournalChanged,
          ),
        ],
      );
      addTearDown(container.dispose);
      final db = container.read(databaseProvider);
      await tester.runAsync(() async {
        await JournalCleaner(db).clearAll();
        final settings = SettingsRepository(db);
        await settings.setLanguage('en');
        await settings.setOnboardingDone();
      });
      final unsubscribe = TrackingMessages.listen(
        onJournalChanged: () => db.markTablesUpdated({db.activityPeriods}),
      );
      addTearDown(unsubscribe);
      final service = container.read(trackingServiceProvider);
      addTearDown(() => tester.runAsync(service.disable));

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const TachoGoApp(),
        ),
      );
      await settle(tester);

      // Смена идёт: из «Другой работы» поездка сразу пишется вождением
      await tester.tap(
        find.descendant(
          of: find.byType(ModeButtons),
          matching: find.text(en.modeButton(DriverMode.otherWork)),
        ),
      );
      // Первая точка — до запуска сервиса: иначе у эмулятора нет позиции
      hostCommand('geo $startLon $startLat 0');
      await hold(tester, const Duration(seconds: 2));

      final repo = ActivityRepository(db);
      Future<DriverMode?> lastMode() async {
        final periods = await repo.periods();
        return periods.isEmpty ? null : periods.last.mode;
      }

      // Часть 1: включение, разрешения, уведомление, поездка
      hostCommand('rec start part1');
      hostCommand('caption intro');
      await hold(tester, const Duration(seconds: 4));
      hostCommand('caption settings');
      final autoSwitch = await showAutoSwitch(tester);
      hostCommand('caption location');
      await tester.tap(autoSwitch);
      // Диалоги нажимает хост; пока они на экране — без кадров
      hostCommand('allow location');
      hostCommand('caption notifications');
      hostCommand('allow notifications');
      final started = Stopwatch()..start();
      while (!(await tester.runAsync(
        () => FlutterForegroundTask.isRunningService,
      ))!) {
        if (started.elapsed > const Duration(seconds: 150)) {
          fail('Сервис автоопределения не запустился за 150 с');
        }
        await wait(tester, const Duration(seconds: 1));
      }
      final serviceUp = Stopwatch()..start();
      hostCommand('caption service');
      await hold(tester, const Duration(seconds: 3));
      hostCommand('shade open');
      await wait(tester, const Duration(seconds: 4));
      hostCommand('shade close');
      await hold(tester, const Duration(seconds: 1));

      hostCommand('caption home');
      hostCommand('home');
      await wait(tester, const Duration(seconds: 3));
      hostCommand('caption driving');
      final drive = Stopwatch()..start();
      var i = 0;
      while ((await tester.runAsync(lastMode)) != DriverMode.driving) {
        if (drive.elapsed > const Duration(seconds: 120)) {
          fail('Сервис не записал вождение за 120 с');
        }
        hostCommand(
          'geo $startLon ${(startLat + stepLat * i).toStringAsFixed(6)} '
          '$driveKnots',
        );
        i++;
        await wait(tester, const Duration(seconds: 1));
      }
      // Едем дальше: точка в секунду, с кадрами, если приложение на экране
      Future<void> driveOn(Duration duration, {required bool frames}) async {
        final watch = Stopwatch()..start();
        while (watch.elapsed < duration) {
          hostCommand(
            'geo $startLon ${(startLat + stepLat * i).toStringAsFixed(6)} '
            '$driveKnots',
          );
          i++;
          if (frames) {
            await hold(tester, const Duration(seconds: 1));
          } else {
            await wait(tester, const Duration(seconds: 1));
          }
        }
      }

      hostCommand('caption detected');
      hostCommand('front');
      await driveOn(const Duration(seconds: 2), frames: false);
      await tester.tap(find.text(en.navHome));
      // Главная с «Вождением» — пока не обновится уведомление
      await driveOn(untilNotificationRefresh(serviceUp.elapsed), frames: true);
      hostCommand('caption notification');
      hostCommand('shade open');
      await driveOn(const Duration(seconds: 6), frames: false);
      hostCommand('shade close');
      await driveOn(const Duration(seconds: 1), frames: true);
      final stopLat = (startLat + stepLat * i).toStringAsFixed(6);
      // Машина остановилась: точки без скорости
      for (var k = 0; k < 3; k++) {
        hostCommand('geo $startLon $stopLat 0');
        await hold(tester, const Duration(seconds: 1));
      }
      hostCommand('rec stop');

      // Стоим 3 мин — без записи, в видео подпись «через 3 минуты»
      final stop = Stopwatch()..start();
      while ((await tester.runAsync(lastMode)) != DriverMode.otherWork) {
        if (stop.elapsed > const Duration(minutes: 6)) {
          fail('Сервис не записал другую работу за 6 мин стоянки');
        }
        hostCommand('geo $startLon $stopLat 0');
        await hold(tester, const Duration(seconds: 1));
      }
      // Уведомление показывает «Другую работу» — запись с этого момента
      final settled = Stopwatch()..start();
      final refreshed = untilNotificationRefresh(serviceUp.elapsed);
      while (settled.elapsed < refreshed) {
        hostCommand('geo $startLon $stopLat 0');
        await hold(tester, const Duration(seconds: 1));
      }

      // Часть 2: «Другая работа», выключение
      hostCommand('rec start part2');
      hostCommand('caption stopped');
      await hold(tester, const Duration(seconds: 4));
      hostCommand('shade open');
      await wait(tester, const Duration(seconds: 5));
      hostCommand('shade close');
      await hold(tester, const Duration(seconds: 1));
      hostCommand('caption off');
      await tester.tap(await showAutoSwitch(tester));
      await hold(tester, const Duration(seconds: 3));
      hostCommand('shade open');
      await wait(tester, const Duration(seconds: 4));
      hostCommand('shade close');
      await hold(tester, const Duration(seconds: 1));
      hostCommand('caption privacy');
      await hold(tester, const Duration(seconds: 5));
      hostCommand('rec stop');
      // Хост дописывает и забирает запись
      await hold(tester, const Duration(seconds: 3));

      expect(await tester.runAsync(lastMode), DriverMode.otherWork);
      expect(
        await tester.runAsync(() => FlutterForegroundTask.isRunningService),
        isFalse,
      );
    },
  );
}
