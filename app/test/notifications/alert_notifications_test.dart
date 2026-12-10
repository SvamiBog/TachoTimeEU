// Что показать водителю по прогнозу движка: id, категории из настроек,
// тексты и каналы. План тестов: NTF-03, NTF-05, NTF-06 в docs/testing.md.

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tacho_engine/tacho_engine.dart';
import 'package:tachogo/core/l10n/l10n.dart';
import 'package:tachogo/data/settings/settings_repository.dart';
import 'package:tachogo/notifications/alert_notifications.dart';
import 'package:tachogo/notifications/notification_platform.dart';

void main() {
  final l = lookupAppLocalizations(const Locale('ru'));
  final at = DateTime.utc(2026, 9, 23, 9);
  const all = NotificationSettings();
  final kinds = <Enum>[...InfringementType.values, ...RestMilestone.values];

  group('id уведомления', () {
    test('у каждого вида свой, с сервисом автоопределения не совпадает', () {
      final ids = [for (final k in kinds) alertId(k)];
      expect(ids.toSet(), hasLength(kinds.length));
      expect(ids, isNot(contains(561)));
    });

    test('по id находится вид; чужой id — не о лимитах', () {
      for (final k in kinds) {
        expect(alertKindOf(alertId(k)), k);
      }
      expect(alertKindOf(561), isNull);
      expect(alertKindOf(999), isNull);
      expect(alertKindOf(alertId(InfringementType.values.last) + 1), isNull);
      expect(() => alertId(DriverMode.rest), throwsArgumentError);
    });
  });

  group('NTF-03: категории из настроек', () {
    test('каждый вид — в своей категории', () {
      const cases = <Enum, String>{
        InfringementType.breakSoon: 'breaks',
        InfringementType.continuousExceeded: 'breaks',
        RestMilestone.breakTaken: 'breaks',
        InfringementType.dailyDriveSoon: 'driving',
        InfringementType.weeklyDriveExceeded: 'driving',
        InfringementType.fortnightDriveSoon: 'driving',
        InfringementType.shiftSoon: 'shiftEnd',
        InfringementType.shiftExceeded: 'shiftEnd',
        InfringementType.weeklyRestSoon: 'shiftEnd',
        InfringementType.weeklyRestOverdue: 'shiftEnd',
        InfringementType.weeklyRestContinue: 'shiftEnd',
        InfringementType.compensationSoon: 'shiftEnd',
        RestMilestone.dailyRestTaken: 'shiftEnd',
        RestMilestone.weeklyRestTaken: 'shiftEnd',
        RestMilestone.compensationTaken: 'shiftEnd',
        InfringementType.cardSoon: 'card',
        InfringementType.cardOverdue: 'card',
      };
      for (final MapEntry(key: kind, value: category) in cases.entries) {
        final off = switch (category) {
          'breaks' => all.copyWith(breaks: false),
          'driving' => all.copyWith(driving: false),
          'shiftEnd' => all.copyWith(shiftEnd: false),
          _ => all.copyWith(card: false),
        };
        expect(alertEnabled(kind, all), isTrue, reason: '$kind');
        expect(alertEnabled(kind, off), isFalse, reason: '$kind');
      }
    });

    test('справка «идёт продление» уведомлением не приходит', () {
      expect(alertEnabled(InfringementType.extensionInUse, all), isFalse);
      expect(alertEnabled(DriverMode.driving, all), isFalse);
    });

    test('выключенная категория выпадает из расписания', () {
      final upcoming = [
        LimitAlert(at, const Infringement(InfringementType.breakSoon)),
        LimitAlert(at, const Infringement(InfringementType.dailyDriveSoon)),
      ];
      expect(
        alertNotifications(
          upcoming,
          all.copyWith(breaks: false),
          l,
        ).map((n) => n.id),
        [alertId(InfringementType.dailyDriveSoon)],
      );
    });
  });

  group('NTF-05: тексты', () {
    test('лимит — заголовок и текст, как на главной', () {
      final n = alertNotifications(
        [
          LimitAlert(
            at,
            const Infringement(
              InfringementType.breakSoon,
              time: Duration(minutes: 30),
              requiredBreak: Duration(minutes: 45),
            ),
          ),
        ],
        all,
        l,
      ).single;
      expect(n.id, alertId(InfringementType.breakSoon));
      expect(n.at, at);
      expect(n.channel, AlertChannel.limits);
      expect(n.title, 'Скоро перерыв');
      expect(n.body, 'До лимита 4:30 осталось 0:30. Нужен перерыв 45 мин.');
    });

    test('без ссылок на регламент и статьи — ни в одном виде и языке', () {
      // Водителю в шторке нужно нарушение и что делать, а не закон
      // (решение владельца 10.12.2026): статья — в «Нарушениях» и в PDF
      final reference = RegExp(
        // \b в Dart — только для латиницы: перед «ст.» — начало или пробел
        r'\d{3}/20\d\d|(^|[\s(])(ст|Ст|Art|art|čl|Čl|alin)\.\s*\(?\d|'
        r'\d-modda|მუხ\.\s*\d|მუხლ',
      );
      final upcoming = <UpcomingAlert>[
        for (final type in InfringementType.values)
          LimitAlert(
            at,
            Infringement(
              type,
              time: const Duration(minutes: 20),
              limit: const Duration(hours: 9),
              requiredBreak: const Duration(minutes: 45),
              count: 2,
              days: 5,
            ),
          ),
        for (final milestone in RestMilestone.values)
          RestAlert(
            at,
            milestone,
            taken: const Duration(hours: 11),
            drivingUntilBreak: EuLimits.continuousDriving,
          ),
      ];
      for (final locale in AppLocalizations.supportedLocales) {
        final notifications = alertNotifications(
          upcoming,
          all,
          lookupAppLocalizations(locale),
        );
        expect(notifications, isNotEmpty);
        for (final n in notifications) {
          expect(n.title, isNot(contains(reference)), reason: '$locale');
          expect(n.body, isNot(contains(reference)), reason: '$locale');
        }
      }
    });

    test('отдых набран — в своём канале', () {
      final notifications = alertNotifications(
        [
          RestAlert(
            at,
            RestMilestone.breakTaken,
            taken: const Duration(minutes: 30),
            drivingUntilBreak: EuLimits.continuousDriving,
          ),
          RestAlert(
            at,
            RestMilestone.dailyRestTaken,
            taken: EuLimits.dailyRestRegular,
            drivingUntilBreak: EuLimits.continuousDriving,
          ),
          RestAlert(
            at,
            RestMilestone.weeklyRestTaken,
            taken: EuLimits.weeklyRestRegular,
            drivingUntilBreak: EuLimits.continuousDriving,
          ),
          RestAlert(
            at,
            RestMilestone.compensationTaken,
            taken: const Duration(hours: 2, minutes: 19),
            drivingUntilBreak: EuLimits.continuousDriving,
          ),
        ],
        all,
        l,
      );
      expect(
        [for (final n in notifications) (n.title, n.body)],
        [
          ('Перерыв засчитан', '30 мин набрано — можно ехать ещё 4:30.'),
          (
            'Суточный отдых набран',
            'Полный отдых 11 ч — можно начинать смену.',
          ),
          (
            'Недельный отдых набран',
            'Полный отдых 45 ч — можно начинать новую рабочую неделю.',
          ),
          (
            'Компенсация взята',
            'Долг 2:19 за сокращённый недельный отдых погашен.',
          ),
        ],
      );
      expect(
        notifications.every((n) => n.channel == AlertChannel.rest),
        isTrue,
      );
    });

    test('каналы — на языке интерфейса', () {
      final names = alertChannelNames(l);
      expect(names[AlertChannel.limits]!.name, 'Лимиты и нарушения');
      expect(names[AlertChannel.rest]!.name, 'Отдых набран');
    });

    test('язык — из настроек, иначе телефона; без перевода — русский', () {
      expect(appLocale('ru', const [Locale('pl')]), const Locale('ru'));
      expect(appLocale(null, const [Locale('ru', 'UA')]), const Locale('ru'));
      expect(appLocale(null, const [Locale('hi')]), const Locale('ru'));
      expect(appLocale(null, const [Locale('de')]), const Locale('de'));
      expect(appLocale(null, const <Locale>[]), const Locale('ru'));
    });
  });

  group('NTF-06: перерыв в тексте превышения — из движка', () {
    // Журнал с полуночи; последний отрезок идёт до now
    final start = DateTime.utc(2026, 9, 22);
    const minute = Duration(minutes: 1);
    List<ActivityPeriod> log(List<(DriverMode, Duration)> segs) {
      final periods = <ActivityPeriod>[];
      var t = start;
      for (final (i, (mode, d)) in segs.indexed) {
        final end = t.add(d);
        periods.add(
          ActivityPeriod(
            mode: mode,
            start: t,
            end: i == segs.length - 1 ? null : end,
          ),
        );
        t = end;
      }
      return periods;
    }

    String exceededBody(List<(DriverMode, Duration)> segs) {
      final now = segs.fold(start, (t, s) => t.add(s.$2));
      final alerts = forecastAlerts(periods: log(segs), now: now);
      final over = alerts.whereType<LimitAlert>().singleWhere(
        (a) => a.kind == InfringementType.continuousExceeded,
      );
      return alertNotifications([over], all, l).single.body;
    }

    test('после первой части 15 мин — перерыв 30 мин', () {
      expect(
        exceededBody([
          (DriverMode.rest, const Duration(hours: 11)),
          (DriverMode.driving, const Duration(hours: 2)),
          (DriverMode.rest, minute * 15),
          (DriverMode.driving, const Duration(hours: 2)),
        ]),
        'Вождение без перерыва больше 4:30 на 0:01. Остановитесь и сделайте '
        'перерыв 30 мин.',
      );
    });

    test('без первой части — перерыв 45 мин', () {
      expect(
        exceededBody([
          (DriverMode.rest, const Duration(hours: 11)),
          (DriverMode.driving, const Duration(hours: 4)),
        ]),
        'Вождение без перерыва больше 4:30 на 0:01. Остановитесь и сделайте '
        'перерыв 45 мин.',
      );
    });
  });
}
