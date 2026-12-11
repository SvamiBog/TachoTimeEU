import 'dart:io' show Platform;

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tacho_engine/tacho_engine.dart';
import 'package:tachogo/data/db/app_database.dart';
import 'package:tachogo/data/db/database_provider.dart';
import 'package:tachogo/data/db/tables.dart';
import 'package:tachogo/data/journal/activity_repository.dart';
import 'package:tachogo/data/journal/card_download_repository.dart';
import 'package:tachogo/data/journal/journal_providers.dart';

void main() {
  late AppDatabase db;
  late DateTime now;
  late ActivityRepository repo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    now = DateTime.utc(2026, 9, 23, 6);
    repo = ActivityRepository(db, clock: () => now);
  });
  tearDown(() => db.close());

  void advance(Duration d) => now = now.add(d);

  group('переключение режима', () {
    test('первое переключение открывает запись', () async {
      await repo.switchMode(DriverMode.driving);

      final periods = await repo.periods();
      expect(periods, hasLength(1));
      expect(periods.single.mode, DriverMode.driving);
      expect(periods.single.start, now);
      expect(periods.single.isOpen, isTrue);
      expect(periods.single.id, isNotNull);

      final row = await db.select(db.activityPeriods).getSingle();
      expect(row.source, EntrySource.live);
      expect(row.utcOffsetMinutes, now.toLocal().timeZoneOffset.inMinutes);
    });

    test('следующее закрывает текущую запись и открывает новую', () async {
      await repo.switchMode(DriverMode.driving);
      advance(const Duration(hours: 2));
      await repo.switchMode(DriverMode.rest);

      final [driving, rest] = await repo.periods();
      expect(driving.end, now);
      expect(rest.mode, DriverMode.rest);
      expect(rest.start, now);
      expect(rest.isOpen, isTrue);
    });

    test('повторное нажатие на активный режим ничего не меняет', () async {
      await repo.switchMode(DriverMode.rest);
      final before = await db.select(db.activityPeriods).get();
      advance(const Duration(minutes: 20));
      await repo.switchMode(DriverMode.rest);

      expect(await db.select(db.activityPeriods).get(), before);
    });

    test('паром сохраняется', () async {
      await repo.switchMode(DriverMode.otherWork, ferry: true);
      expect((await repo.periods()).single.ferry, isTrue);
    });

    test('режим «паром»: текущая запись и следующие, выключение — с '
        'текущей', () async {
      await repo.switchMode(DriverMode.driving);
      await repo.setFerryMode(on: true);
      advance(const Duration(minutes: 5));
      await repo.switchMode(DriverMode.rest);
      advance(const Duration(hours: 2));
      await repo.switchMode(DriverMode.driving);
      await repo.setFerryMode(on: false);
      advance(const Duration(minutes: 5));
      await repo.switchMode(DriverMode.otherWork);

      expect((await repo.periods()).map((p) => (p.mode, p.ferry)), [
        (DriverMode.driving, true),
        (DriverMode.rest, true),
        (DriverMode.driving, false),
        (DriverMode.otherWork, false),
      ]);
    });

    test('режим «паром» без записей ничего не пишет', () async {
      await repo.setFerryMode(on: true);
      expect(await repo.periods(), isEmpty);
    });
  });

  group('переключение задним числом (автоопределение)', () {
    test('режим меняется с указанного момента', () async {
      await repo.switchMode(DriverMode.otherWork);
      advance(const Duration(minutes: 30));
      final movedAt = now.subtract(const Duration(seconds: 40));
      await repo.switchMode(DriverMode.driving, at: movedAt);

      final [work, driving] = await repo.periods();
      expect(work.end, movedAt);
      expect(driving.start, movedAt);
    });

    test('не раньше начала текущей записи', () async {
      await repo.switchMode(DriverMode.otherWork);
      final workStart = now;
      advance(const Duration(minutes: 5));
      await repo.switchMode(
        DriverMode.driving,
        at: workStart.subtract(const Duration(minutes: 10)),
      );

      final [work, driving] = await repo.periods();
      expect(work.end, workStart);
      expect(driving.start, workStart);
    });

    test('не позже текущего момента', () async {
      await repo.switchMode(DriverMode.otherWork);
      advance(const Duration(minutes: 5));
      await repo.switchMode(
        DriverMode.driving,
        at: now.add(const Duration(hours: 1)),
      );
      expect((await repo.periods()).last.start, now);
    });
  });

  group('REP-02: смещение пояса — на момент начала записи', () {
    // В CI тесты идут и в других поясах (переменная TZ, CI-01)
    final tz = Platform.environment['TZ'];

    for (final (name, start, byZone) in [
      (
        'летом',
        DateTime.utc(2026, 9, 23, 6),
        {'Europe/Warsaw': 120, 'Asia/Kolkata': 330, 'America/New_York': -240},
      ),
      (
        'зимой',
        DateTime.utc(2026, 1, 15, 6),
        {'Europe/Warsaw': 60, 'Asia/Kolkata': 330, 'America/New_York': -300},
      ),
    ]) {
      test('запись, начатая $name', () async {
        now = start;
        await repo.switchMode(DriverMode.driving);
        now = DateTime.utc(2026, 9, 23, 6);
        await repo.switchMode(DriverMode.rest);

        final rows = await db.select(db.activityPeriods).get();
        expect(
          rows.first.utcOffsetMinutes,
          byZone[tz] ?? start.toLocal().timeZoneOffset.inMinutes,
        );
      });
    }
  });

  test('другой движок узнаёт только о настоящих изменениях', () async {
    var changes = 0;
    final notifying = ActivityRepository(
      db,
      clock: () => now,
      onChanged: () => changes++,
    );
    await notifying.switchMode(DriverMode.driving);
    advance(const Duration(minutes: 1));
    await notifying.switchMode(DriverMode.driving);
    expect(changes, 1);
  });

  group('«Завершить день»', () {
    test('во время вождения начинает отдых — конец дня', () async {
      await repo.switchMode(DriverMode.driving);
      advance(const Duration(hours: 1));
      await repo.endDay();

      final periods = await repo.periods();
      expect(periods, hasLength(2));
      expect(periods.last.mode, DriverMode.rest);
      expect(periods.last.dayEnd, isTrue);
    });

    test('во время перерыва текущий отдых становится концом дня', () async {
      await repo.switchMode(DriverMode.driving);
      advance(const Duration(hours: 1));
      await repo.switchMode(DriverMode.rest);
      advance(const Duration(minutes: 20));
      await repo.endDay();

      final periods = await repo.periods();
      expect(periods, hasLength(2));
      expect(periods.last.dayEnd, isTrue);
      expect(periods.last.start, now.subtract(const Duration(minutes: 20)));
    });
  });

  test('журнал читается по возрастанию начала и в UTC', () async {
    for (final mode in [DriverMode.rest, DriverMode.driving, DriverMode.rest]) {
      await repo.switchMode(mode);
      advance(const Duration(minutes: 30));
    }
    final periods = await repo.watchPeriods().first;
    expect(periods.map((p) => p.mode), [
      DriverMode.rest,
      DriverMode.driving,
      DriverMode.rest,
    ]);
    expect(periods.every((p) => p.start.isUtc), isTrue);
    expect(periods.where((p) => p.isOpen), hasLength(1));
  });

  group('JRN-18: записи с карты водителя на отрезке смены', () {
    Future<void> add(DateTime start, DateTime? end, EntrySource source) => db
        .into(db.activityPeriods)
        .insert(
          ActivityPeriodsCompanion.insert(
            mode: DriverMode.driving,
            startUtc: start,
            endUtc: Value(end),
            utcOffsetMinutes: 60,
            source: source,
            createdAt: start,
            updatedAt: start,
          ),
        );
    DateTime at(int hour) => DateTime.utc(2026, 11, 10, hour);

    test('есть запись с карты на отрезке — да; рядом или из приложения — '
        'нет', () async {
      await add(at(8), at(12), EntrySource.card);
      await add(at(14), at(16), EntrySource.live);

      expect(await repo.hasCardEntries(at(6), at(9)), isTrue);
      expect(await repo.hasCardEntries(at(11), at(13)), isTrue);
      // Граница — не пересечение
      expect(await repo.hasCardEntries(at(12), at(14)), isFalse);
      expect(await repo.hasCardEntries(at(4), at(8)), isFalse);
      expect(await repo.hasCardEntries(at(14), at(16)), isFalse);
    });

    test('идущая смена — до сейчас; открытая запись с карты', () async {
      await add(at(8), at(12), EntrySource.card);
      expect(await repo.hasCardEntries(at(10), null), isTrue);
      expect(await repo.hasCardEntries(at(13), null), isFalse);

      await add(at(13), null, EntrySource.card);
      expect(await repo.hasCardEntries(at(20), null), isTrue);
      expect(await repo.hasCardEntries(at(12), at(13)), isFalse);
    });
  });

  group('расчёт по журналу из БД', () {
    ProviderContainer container() {
      final c = ProviderContainer(
        overrides: [
          databaseProvider.overrideWithValue(db),
          activityRepositoryProvider.overrideWithValue(repo),
          cardDownloadRepositoryProvider.overrideWithValue(
            CardDownloadRepository(db, clock: () => now),
          ),
          clockProvider.overrideWith(() => _FixedClock(() => now)),
        ],
      );
      addTearDown(c.dispose);
      return c;
    }

    Future<ComplianceSnapshot> snapshot(ProviderContainer c) async {
      // Riverpod 3 приостанавливает провайдеры без слушателей.
      c.listen(complianceProvider, (_, _) {});
      await c.read(activityPeriodsProvider.future);
      await c.read(lastCardDownloadProvider.future);
      await c.read(shiftMetaProvider.future);
      return c.read(complianceProvider).requireValue;
    }

    test('таймеры идут от записей режимов', () async {
      await repo.switchMode(DriverMode.rest);
      advance(const Duration(hours: 11));
      await repo.switchMode(DriverMode.driving);
      advance(const Duration(hours: 4));

      final m = await snapshot(container());
      expect(m.status, DriverStatus.driving);
      expect(m.continuousDriving, const Duration(hours: 4));
      expect(m.drivingUntilBreak, const Duration(minutes: 30));
      expect(
        m.infringement(InfringementType.breakSoon)?.time,
        const Duration(minutes: 30),
      );
      expect(m.cardDaysLeft, isNull);
    });

    test('считывание карты запускает таймер 28 дней', () async {
      await CardDownloadRepository(db, clock: () => now).record();
      advance(const Duration(days: 3));

      final m = await snapshot(container());
      expect(m.cardDaysLeft, 25);
    });
  });
}

class _FixedClock extends Clock {
  new(this._now);

  final DateTime Function() _now;

  @override
  DateTime build() => _now();
}
