import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_cs.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ka.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_uz.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ru'),
    Locale('cs'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('ka'),
    Locale('nl'),
    Locale('pl'),
    Locale('ro'),
    Locale('sk'),
    Locale('uk'),
    Locale('uz'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ru, this message translates to:
  /// **'TachoGo'**
  String get appTitle;

  /// No description provided for @navHome.
  ///
  /// In ru, this message translates to:
  /// **'Главная'**
  String get navHome;

  /// No description provided for @navJournal.
  ///
  /// In ru, this message translates to:
  /// **'Журнал'**
  String get navJournal;

  /// No description provided for @navSettings.
  ///
  /// In ru, this message translates to:
  /// **'Настройки'**
  String get navSettings;

  /// No description provided for @navMore.
  ///
  /// In ru, this message translates to:
  /// **'Ещё'**
  String get navMore;

  /// No description provided for @close.
  ///
  /// In ru, this message translates to:
  /// **'Закрыть'**
  String get close;

  /// No description provided for @back.
  ///
  /// In ru, this message translates to:
  /// **'Назад'**
  String get back;

  /// «4:48 из 13:00», «2:15 из 11 ч»
  ///
  /// In ru, this message translates to:
  /// **'из {limit}'**
  String ofLimit(String limit);

  /// Подпись замка у Premium-действия
  ///
  /// In ru, this message translates to:
  /// **'Доступно в Premium'**
  String get premiumLock;

  /// Лимит в целых часах: «56 ч»
  ///
  /// In ru, this message translates to:
  /// **'{hours} ч'**
  String hoursShort(int hours);

  /// Дни до считывания карты: «7 дн»
  ///
  /// In ru, this message translates to:
  /// **'{days} дн'**
  String daysShort(int days);

  /// Длительность для TalkBack / VoiceOver
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} час} few{{count} часа} many{{count} часов} other{{count} часа}}'**
  String spokenHours(int count);

  /// Длительность для TalkBack / VoiceOver
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} минута} few{{count} минуты} many{{count} минут} other{{count} минуты}}'**
  String spokenMinutes(int count);

  /// Для TalkBack: таймер ушёл в минус
  ///
  /// In ru, this message translates to:
  /// **'превышение {duration}'**
  String spokenOverrun(String duration);

  /// No description provided for @modeDriving.
  ///
  /// In ru, this message translates to:
  /// **'Вождение'**
  String get modeDriving;

  /// No description provided for @modeRest.
  ///
  /// In ru, this message translates to:
  /// **'Отдых'**
  String get modeRest;

  /// Короткое название для кнопки режима
  ///
  /// In ru, this message translates to:
  /// **'Работа'**
  String get modeWork;

  /// No description provided for @modeWorkFull.
  ///
  /// In ru, this message translates to:
  /// **'Другая работа'**
  String get modeWorkFull;

  /// No description provided for @modeAvailability.
  ///
  /// In ru, this message translates to:
  /// **'Готовность'**
  String get modeAvailability;

  /// No description provided for @modeNone.
  ///
  /// In ru, this message translates to:
  /// **'Режим не выбран'**
  String get modeNone;

  /// Режим начат в это время
  ///
  /// In ru, this message translates to:
  /// **'с {time}'**
  String modeSince(String time);

  /// No description provided for @switchFailed.
  ///
  /// In ru, this message translates to:
  /// **'Режим не переключился. Попробуйте ещё раз.'**
  String get switchFailed;

  /// No description provided for @homeShiftSince.
  ///
  /// In ru, this message translates to:
  /// **'{date} · смена с {time}'**
  String homeShiftSince(String date, String time);

  /// No description provided for @homeNoShift.
  ///
  /// In ru, this message translates to:
  /// **'{date} · смена не начата'**
  String homeNoShift(String date);

  /// No description provided for @homeLoadError.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось открыть журнал. Перезапустите приложение — если не поможет, напишите нам через «Ещё».'**
  String get homeLoadError;

  /// No description provided for @heroUntilBreak.
  ///
  /// In ru, this message translates to:
  /// **'До перерыва'**
  String get heroUntilBreak;

  /// No description provided for @heroBreak.
  ///
  /// In ru, this message translates to:
  /// **'Перерыв'**
  String get heroBreak;

  /// No description provided for @heroDailyRest.
  ///
  /// In ru, this message translates to:
  /// **'Суточный отдых'**
  String get heroDailyRest;

  /// No description provided for @heroWeeklyRest.
  ///
  /// In ru, this message translates to:
  /// **'Недельный отдых'**
  String get heroWeeklyRest;

  /// No description provided for @heroContinuousOf.
  ///
  /// In ru, this message translates to:
  /// **'непрерывно {time} из {limit}'**
  String heroContinuousOf(String time, String limit);

  /// No description provided for @heroOffDutyHint.
  ///
  /// In ru, this message translates to:
  /// **'Смена завершена. Новая начнётся с любого режима, кроме отдыха.'**
  String get heroOffDutyHint;

  /// No description provided for @bannerBreakNeeded45.
  ///
  /// In ru, this message translates to:
  /// **'Нужен перерыв 45 мин или 15 + 30'**
  String get bannerBreakNeeded45;

  /// No description provided for @bannerBreakNeeded30.
  ///
  /// In ru, this message translates to:
  /// **'Нужна вторая часть перерыва — 30 мин'**
  String get bannerBreakNeeded30;

  /// No description provided for @bannerOnBreak.
  ///
  /// In ru, this message translates to:
  /// **'Перерыв {time} из {required} мин'**
  String bannerOnBreak(String time, int required);

  /// No description provided for @bannerBreakCounted.
  ///
  /// In ru, this message translates to:
  /// **'Перерыв засчитан — можно ехать {limit}'**
  String bannerBreakCounted(String limit);

  /// No description provided for @sectionAlerts.
  ///
  /// In ru, this message translates to:
  /// **'Предупреждения'**
  String get sectionAlerts;

  /// No description provided for @sectionToday.
  ///
  /// In ru, this message translates to:
  /// **'Сегодня'**
  String get sectionToday;

  /// No description provided for @sectionRest.
  ///
  /// In ru, this message translates to:
  /// **'Отдых'**
  String get sectionRest;

  /// No description provided for @sectionWeek.
  ///
  /// In ru, this message translates to:
  /// **'Неделя'**
  String get sectionWeek;

  /// No description provided for @rowContinuous.
  ///
  /// In ru, this message translates to:
  /// **'Непрерывное вождение'**
  String get rowContinuous;

  /// No description provided for @chipBreakSoon.
  ///
  /// In ru, this message translates to:
  /// **'скоро перерыв'**
  String get chipBreakSoon;

  /// No description provided for @chipExceeded.
  ///
  /// In ru, this message translates to:
  /// **'превышено'**
  String get chipExceeded;

  /// No description provided for @chipLimiting.
  ///
  /// In ru, this message translates to:
  /// **'кончится раньше'**
  String get chipLimiting;

  /// No description provided for @chipShiftSoon.
  ///
  /// In ru, this message translates to:
  /// **'скоро конец'**
  String get chipShiftSoon;

  /// No description provided for @chipLimitSoon.
  ///
  /// In ru, this message translates to:
  /// **'скоро лимит'**
  String get chipLimitSoon;

  /// No description provided for @chipRestSoon.
  ///
  /// In ru, this message translates to:
  /// **'скоро отдых'**
  String get chipRestSoon;

  /// Сколько раз ещё можно: «10 ч ×2»
  ///
  /// In ru, this message translates to:
  /// **'{hours} ч ×{count}'**
  String chipTimes(int hours, int count);

  /// No description provided for @limitOf.
  ///
  /// In ru, this message translates to:
  /// **'лимит {limit}'**
  String limitOf(String limit);

  /// No description provided for @leftUntil.
  ///
  /// In ru, this message translates to:
  /// **'ещё {left} → {time}'**
  String leftUntil(String left, String time);

  /// No description provided for @left.
  ///
  /// In ru, this message translates to:
  /// **'ещё {left}'**
  String left(String left);

  /// No description provided for @limitLeft.
  ///
  /// In ru, this message translates to:
  /// **'{hours} ч: ещё {left}'**
  String limitLeft(int hours, String left);

  /// No description provided for @limitLeftUntil.
  ///
  /// In ru, this message translates to:
  /// **'{hours} ч: ещё {left} → {time}'**
  String limitLeftUntil(int hours, String left, String time);

  /// No description provided for @limitUntil.
  ///
  /// In ru, this message translates to:
  /// **'{hours} ч → {time}'**
  String limitUntil(int hours, String time);

  /// No description provided for @rowWorkday.
  ///
  /// In ru, this message translates to:
  /// **'Рабочий день'**
  String get rowWorkday;

  /// No description provided for @workdayNoShift.
  ///
  /// In ru, this message translates to:
  /// **'Смена не начата'**
  String get workdayNoShift;

  /// Главная, строка «Рабочий день»: сколько времени прошло с начала смены — мелко, главное — остатки
  ///
  /// In ru, this message translates to:
  /// **'прошло {time}'**
  String workdayElapsed(String time);

  /// Главная, строка «Рабочий день»: подпись над остатком до лимита смены 13 / 15 ч (экипаж — 19 / 21 ч)
  ///
  /// In ru, this message translates to:
  /// **'осталось до {hours} ч'**
  String workdayLeftTo(int hours);

  /// No description provided for @rowDailyDriving.
  ///
  /// In ru, this message translates to:
  /// **'Суточное вождение'**
  String get rowDailyDriving;

  /// No description provided for @rowBreak.
  ///
  /// In ru, this message translates to:
  /// **'Перерыв'**
  String get rowBreak;

  /// No description provided for @breakTaken.
  ///
  /// In ru, this message translates to:
  /// **'Взято {minutes} мин в {time}'**
  String breakTaken(int minutes, String time);

  /// No description provided for @breakStillNeeded.
  ///
  /// In ru, this message translates to:
  /// **'ещё {minutes} мин'**
  String breakStillNeeded(int minutes);

  /// No description provided for @breakNotTaken.
  ///
  /// In ru, this message translates to:
  /// **'Перерыв ещё не брали'**
  String get breakNotTaken;

  /// No description provided for @breakResting.
  ///
  /// In ru, this message translates to:
  /// **'Сейчас перерыв {time} из {required} мин'**
  String breakResting(String time, int required);

  /// No description provided for @rowDailyRest.
  ///
  /// In ru, this message translates to:
  /// **'Суточный отдых'**
  String get rowDailyRest;

  /// No description provided for @dailyRestCaption.
  ///
  /// In ru, this message translates to:
  /// **'11 ч полный · 9 ч сокращённый'**
  String get dailyRestCaption;

  /// No description provided for @dailyRestSplit.
  ///
  /// In ru, this message translates to:
  /// **'3 + 9'**
  String get dailyRestSplit;

  /// No description provided for @rowWeeklyRest.
  ///
  /// In ru, this message translates to:
  /// **'Недельный отдых'**
  String get rowWeeklyRest;

  /// No description provided for @weeklyRestCaption.
  ///
  /// In ru, this message translates to:
  /// **'45 ч полный · 24 ч сокращённый'**
  String get weeklyRestCaption;

  /// No description provided for @chipReducedAvailable.
  ///
  /// In ru, this message translates to:
  /// **'24 ч доступен'**
  String get chipReducedAvailable;

  /// No description provided for @chipReducedUnavailable.
  ///
  /// In ru, this message translates to:
  /// **'только 45 ч'**
  String get chipReducedUnavailable;

  /// No description provided for @statusNotStarted.
  ///
  /// In ru, this message translates to:
  /// **'не начат'**
  String get statusNotStarted;

  /// No description provided for @statusInProgress.
  ///
  /// In ru, this message translates to:
  /// **'идёт {time}'**
  String statusInProgress(String time);

  /// No description provided for @statusBy.
  ///
  /// In ru, this message translates to:
  /// **'до {when}'**
  String statusBy(String when);

  /// No description provided for @statusNoData.
  ///
  /// In ru, this message translates to:
  /// **'нет данных'**
  String get statusNoData;

  /// No description provided for @rowWeeklyDriving.
  ///
  /// In ru, this message translates to:
  /// **'Недельное вождение'**
  String get rowWeeklyDriving;

  /// No description provided for @rowFortnightDriving.
  ///
  /// In ru, this message translates to:
  /// **'Двухнедельное вождение'**
  String get rowFortnightDriving;

  /// No description provided for @rowWorkWeek.
  ///
  /// In ru, this message translates to:
  /// **'Рабочая неделя'**
  String get rowWorkWeek;

  /// No description provided for @workWeekSince.
  ///
  /// In ru, this message translates to:
  /// **'с {since}'**
  String workWeekSince(String since);

  /// No description provided for @workWeekUnknown.
  ///
  /// In ru, this message translates to:
  /// **'Нет данных о прошлом недельном отдыхе'**
  String get workWeekUnknown;

  /// Экран «Рабочая неделя»: веха — конец прошлого недельного отдыха
  ///
  /// In ru, this message translates to:
  /// **'Конец недельного отдыха'**
  String get workWeekRestEnd;

  /// Экран «Рабочая неделя»: веха 144 ч — не позже неё начать недельный отдых
  ///
  /// In ru, this message translates to:
  /// **'{hours} ч — начать недельный отдых'**
  String workWeekDeadline(int hours);

  /// Экран «Рабочая неделя», пока идёт недельный отдых
  ///
  /// In ru, this message translates to:
  /// **'Идёт недельный отдых: новая рабочая неделя начнётся после него.'**
  String get workWeekOnRest;

  /// Экран «Рабочая неделя»: заголовок списка смен после недельного отдыха
  ///
  /// In ru, this message translates to:
  /// **'Смены рабочей недели'**
  String get workWeekShifts;

  /// Экран «Рабочая неделя»: после недельного отдыха смен ещё нет
  ///
  /// In ru, this message translates to:
  /// **'Смен после недельного отдыха ещё нет'**
  String get workWeekNoShifts;

  /// Правило рабочей недели внизу экрана «Рабочая неделя»
  ///
  /// In ru, this message translates to:
  /// **'Недельный отдых нужно начать не позже чем через 144 ч (6 суток) после конца прошлого.'**
  String get workWeekRule;

  /// No description provided for @cardTitle.
  ///
  /// In ru, this message translates to:
  /// **'Считывание карты'**
  String get cardTitle;

  /// No description provided for @cardCaption.
  ///
  /// In ru, this message translates to:
  /// **'последнее {last} · до {due}'**
  String cardCaption(String last, String due);

  /// No description provided for @cardNever.
  ///
  /// In ru, this message translates to:
  /// **'Отметьте последнее считывание'**
  String get cardNever;

  /// No description provided for @cardSheetLast.
  ///
  /// In ru, this message translates to:
  /// **'Последнее считывание: {date}'**
  String cardSheetLast(String date);

  /// No description provided for @cardSheetNever.
  ///
  /// In ru, this message translates to:
  /// **'Считывание ещё не отмечено.'**
  String get cardSheetNever;

  /// No description provided for @cardSheetRule.
  ///
  /// In ru, this message translates to:
  /// **'Карту нужно считывать хотя бы раз в 28 дней.'**
  String get cardSheetRule;

  /// No description provided for @cardMarkToday.
  ///
  /// In ru, this message translates to:
  /// **'Считано сегодня'**
  String get cardMarkToday;

  /// No description provided for @cardMarked.
  ///
  /// In ru, this message translates to:
  /// **'Считывание отмечено'**
  String get cardMarked;

  /// No description provided for @workdayStart.
  ///
  /// In ru, this message translates to:
  /// **'Начало смены'**
  String get workdayStart;

  /// No description provided for @workdayRegular.
  ///
  /// In ru, this message translates to:
  /// **'{hours} ч — обычный день'**
  String workdayRegular(int hours);

  /// No description provided for @workdayRegularHint.
  ///
  /// In ru, this message translates to:
  /// **'затем полный отдых 11 ч · ещё {left}'**
  String workdayRegularHint(String left);

  /// No description provided for @workdayExtended.
  ///
  /// In ru, this message translates to:
  /// **'{hours} ч — удлинённый день'**
  String workdayExtended(int hours);

  /// No description provided for @workdayExtendedHint.
  ///
  /// In ru, this message translates to:
  /// **'затем сокращённый отдых 9 ч · осталось ×{count}'**
  String workdayExtendedHint(int count);

  /// No description provided for @workdayRule.
  ///
  /// In ru, this message translates to:
  /// **'Отдых должен закончиться не позже чем через 24 ч после начала смены. Сократить его до 9 ч можно не больше трёх раз между недельными отдыхами.'**
  String get workdayRule;

  /// Экран «Суточный отдых»: подпись над таймером идущего отдыха
  ///
  /// In ru, this message translates to:
  /// **'Отдых идёт'**
  String get dailyRestOngoing;

  /// Экран «Суточный отдых»: подпись над временем, до которого начать полный отдых
  ///
  /// In ru, this message translates to:
  /// **'Начать отдых не позже'**
  String get dailyRestStartBy;

  /// Под временем начала полного отдыха: до какого времени можно начать сокращённый
  ///
  /// In ru, this message translates to:
  /// **'сокращённый {hours} ч — до {time}'**
  String dailyRestReducedBy(int hours, String time);

  /// Заголовок раздела с вехами отдыха: 3, 9 и 11 ч
  ///
  /// In ru, this message translates to:
  /// **'Сколько отдыхать'**
  String get dailyRestOptions;

  /// Веха отдыха: «9 ч — сокращённый»
  ///
  /// In ru, this message translates to:
  /// **'{hours} ч — {kind, select, split{первая часть раздельного} reduced{сокращённый} other{полный}}'**
  String dailyRestMilestone(int hours, String kind);

  /// Веха отдыха уже набрана
  ///
  /// In ru, this message translates to:
  /// **'набран'**
  String get dailyRestReached;

  /// Сокращённый отдых: сколько ещё отдыхать и сколько сокращений осталось
  ///
  /// In ru, this message translates to:
  /// **'ещё {left} · осталось ×{count}'**
  String dailyRestLeftCount(String left, int count);

  /// Сокращённый отдых недоступен: три сокращения использованы
  ///
  /// In ru, this message translates to:
  /// **'сокращений до недельного отдыха не осталось'**
  String get dailyRestNoReduced;

  /// Первая часть раздельного отдыха набрана — что дальше
  ///
  /// In ru, this message translates to:
  /// **'затем отдых от 9 ч — всего от 12 ч'**
  String get dailyRestSplitHint;

  /// Веха, пока отдых не начат: время — крайний срок начала
  ///
  /// In ru, this message translates to:
  /// **'начать не позже'**
  String get dailyRestStartLatest;

  /// То же для сокращённого отдыха, с числом оставшихся сокращений
  ///
  /// In ru, this message translates to:
  /// **'начать не позже · осталось ×{count}'**
  String dailyRestStartLatestCount(int count);

  /// Пояснение, пока водитель отдыхает внутри смены (меньше 9 ч)
  ///
  /// In ru, this message translates to:
  /// **'До 9 ч это перерыв в смене, с 9 ч — суточный отдых. Закончили работу — нажмите «Завершить день».'**
  String get dailyRestInShift;

  /// Правило суточного отдыха внизу экрана
  ///
  /// In ru, this message translates to:
  /// **'Полный отдых — 11 ч подряд. Сокращённый — 9 ч, до трёх раз между недельными. Раздельный — 3 + 9 ч. Отдых должен закончиться не позже чем через 24 ч после начала смены.'**
  String get dailyRestRule;

  /// Экран «Суточное вождение»: кнопка правки вождения за день (экран 7)
  ///
  /// In ru, this message translates to:
  /// **'Исправить вождение за день'**
  String get drivingCorrect;

  /// Лимит вождения выбран полностью
  ///
  /// In ru, this message translates to:
  /// **'выбрано полностью'**
  String get drivingUsedUp;

  /// Продление до 10 ч: сколько осталось на неделе
  ///
  /// In ru, this message translates to:
  /// **'дважды в неделю · осталось ×{count}'**
  String drivingExtensionsLeft(int count);

  /// Продлений до 10 ч на неделе не осталось
  ///
  /// In ru, this message translates to:
  /// **'продлений на этой неделе не осталось'**
  String get drivingNoExtensions;

  /// Правило суточного вождения внизу экрана
  ///
  /// In ru, this message translates to:
  /// **'Между двумя суточными отдыхами — не больше 9 ч за рулём, дважды в неделю можно 10 ч. Неделя начинается в понедельник в 00:00.'**
  String get drivingDailyRule;

  /// Экран «Недельное вождение»: начало недели
  ///
  /// In ru, this message translates to:
  /// **'неделя с {date}'**
  String drivingWeekSince(String date);

  /// Веха: лимит 56 ч за неделю
  ///
  /// In ru, this message translates to:
  /// **'{hours} ч — за неделю'**
  String drivingWeekLimit(int hours);

  /// Веха: лимит 90 ч за две недели
  ///
  /// In ru, this message translates to:
  /// **'{hours} ч — за две недели'**
  String drivingFortnightLimit(int hours);

  /// Под вехой 90 ч: вождение прошлой недели и остаток
  ///
  /// In ru, this message translates to:
  /// **'прошлая неделя {previous} · ещё {left}'**
  String drivingFortnightHint(String previous, String left);

  /// Лимит двух недель кончается раньше недельного
  ///
  /// In ru, this message translates to:
  /// **'Раньше закончится лимит двух недель: на этой неделе можно ещё {left}.'**
  String drivingFortnightLimits(String left);

  /// Заголовок списка смен текущей недели
  ///
  /// In ru, this message translates to:
  /// **'Смены недели'**
  String get drivingWeekShifts;

  /// На текущей неделе смен нет
  ///
  /// In ru, this message translates to:
  /// **'На этой неделе смен ещё нет'**
  String get drivingNoShifts;

  /// Правило недельного вождения внизу экрана
  ///
  /// In ru, this message translates to:
  /// **'За неделю можно ехать до 56 ч, за две недели подряд — до 90 ч. Неделя — с понедельника 00:00 до воскресенья 24:00.'**
  String get drivingWeekRule;

  /// Экран «Вождение»: надпись над временем, сколько ещё можно ехать
  ///
  /// In ru, this message translates to:
  /// **'Можно ехать ещё'**
  String get drivingCanDrive;

  /// Экран «Вождение»: что остановит вождение раньше всего. breakDue — перерыв после 4:30, workday — конец рабочего дня 13/15 ч, daily — 9/10 ч за смену, weekly — 56 ч, fortnight — 90 ч за две недели
  ///
  /// In ru, this message translates to:
  /// **'{stop, select, breakDue{до перерыва} workday{до конца рабочего дня} daily{до лимита суточного вождения} weekly{до лимита за неделю} fortnight{до лимита за две недели} other{до лимита}}'**
  String drivingStop(String stop);

  /// Экран «Вождение»: ехать уже нельзя — почему. Варианты как у drivingStop
  ///
  /// In ru, this message translates to:
  /// **'{stop, select, breakDue{нужен перерыв} workday{рабочий день закончился} daily{суточное вождение выбрано} weekly{недельное вождение выбрано} fortnight{вождение за две недели выбрано} other{лимит выбран}}'**
  String drivingStopped(String stop);

  /// Экран «Вождение»: сколько уже за рулём без перерыва
  ///
  /// In ru, this message translates to:
  /// **'За рулём без перерыва'**
  String get drivingContinuousNow;

  /// Экран «Вождение»: веха 4:30 — после неё нужен перерыв
  ///
  /// In ru, this message translates to:
  /// **'{time} — нужен перерыв'**
  String drivingBreakDue(String time);

  /// Экран «Вождение»: вождение в идущей смене (между суточными отдыхами)
  ///
  /// In ru, this message translates to:
  /// **'В этой смене'**
  String get drivingThisShift;

  /// Экран «Вождение»: вождение на этой неделе (с понедельника)
  ///
  /// In ru, this message translates to:
  /// **'На этой неделе'**
  String get drivingThisWeek;

  /// No description provided for @workdayEndDay.
  ///
  /// In ru, this message translates to:
  /// **'Завершить день'**
  String get workdayEndDay;

  /// No description provided for @workdayEndDayHint.
  ///
  /// In ru, this message translates to:
  /// **'Отдых начнётся сейчас и завершит смену, даже если он короче 9 ч.'**
  String get workdayEndDayHint;

  /// Подпись поля в шторке «Завершить день»: сумма вождения за смену, которую вводит водитель.
  ///
  /// In ru, this message translates to:
  /// **'Вождение за день'**
  String get endDayDriving;

  /// Пояснение в шторке «Завершить день»: водителю не нужен журнал режимов по времени, только итог вождения.
  ///
  /// In ru, this message translates to:
  /// **'Сколько всего вы сегодня были за рулём? Хватит общей суммы.'**
  String get endDayDrivingHint;

  /// No description provided for @todayDate.
  ///
  /// In ru, this message translates to:
  /// **'Сегодня, {date}'**
  String todayDate(String date);

  /// No description provided for @infrArticle.
  ///
  /// In ru, this message translates to:
  /// **'ЕС {regulation} · ст. {article}'**
  String infrArticle(String regulation, String article);

  /// No description provided for @infrContinuousExceededTitle.
  ///
  /// In ru, this message translates to:
  /// **'Превышено непрерывное вождение'**
  String get infrContinuousExceededTitle;

  /// No description provided for @infrContinuousExceededText.
  ///
  /// In ru, this message translates to:
  /// **'Вождение без перерыва больше {limit} на {time}. Остановитесь и сделайте перерыв {required} мин.'**
  String infrContinuousExceededText(String limit, String time, int required);

  /// No description provided for @infrBreakSoonTitle.
  ///
  /// In ru, this message translates to:
  /// **'Скоро перерыв'**
  String get infrBreakSoonTitle;

  /// No description provided for @infrBreakSoonText.
  ///
  /// In ru, this message translates to:
  /// **'До лимита {limit} осталось {time}. Нужен перерыв {required} мин.'**
  String infrBreakSoonText(String limit, String time, int required);

  /// No description provided for @infrDailyDriveExceededTitle.
  ///
  /// In ru, this message translates to:
  /// **'Превышено суточное вождение'**
  String get infrDailyDriveExceededTitle;

  /// No description provided for @infrDailyDriveExceededText.
  ///
  /// In ru, this message translates to:
  /// **'Больше {limit} на {time}. Начните суточный отдых.'**
  String infrDailyDriveExceededText(String limit, String time);

  /// No description provided for @infrDailyDriveSoonTitle.
  ///
  /// In ru, this message translates to:
  /// **'Суточное вождение заканчивается'**
  String get infrDailyDriveSoonTitle;

  /// No description provided for @infrDailyDriveSoonText.
  ///
  /// In ru, this message translates to:
  /// **'До лимита {limit} осталось {time}.'**
  String infrDailyDriveSoonText(String limit, String time);

  /// No description provided for @infrExtensionInUseTitle.
  ///
  /// In ru, this message translates to:
  /// **'Идёт продление до 10 ч'**
  String get infrExtensionInUseTitle;

  /// No description provided for @infrExtensionInUseText.
  ///
  /// In ru, this message translates to:
  /// **'Продлений на этой неделе останется: {count}.'**
  String infrExtensionInUseText(int count);

  /// No description provided for @infrShiftExceededTitle.
  ///
  /// In ru, this message translates to:
  /// **'Превышен рабочий день'**
  String get infrShiftExceededTitle;

  /// No description provided for @infrShiftExceededText.
  ///
  /// In ru, this message translates to:
  /// **'Смена длиннее {limit} на {time}. Начните суточный отдых.'**
  String infrShiftExceededText(String limit, String time);

  /// No description provided for @infrShiftSoonTitle.
  ///
  /// In ru, this message translates to:
  /// **'Скоро конец рабочего дня'**
  String get infrShiftSoonTitle;

  /// No description provided for @infrShiftSoonText.
  ///
  /// In ru, this message translates to:
  /// **'Начните суточный отдых не позже чем через {time}.'**
  String infrShiftSoonText(String time);

  /// No description provided for @infrWeeklyDriveExceededTitle.
  ///
  /// In ru, this message translates to:
  /// **'Превышено недельное вождение'**
  String get infrWeeklyDriveExceededTitle;

  /// No description provided for @infrWeeklyDriveExceededText.
  ///
  /// In ru, this message translates to:
  /// **'Больше {limit} на {time}.'**
  String infrWeeklyDriveExceededText(String limit, String time);

  /// No description provided for @infrWeeklyDriveSoonTitle.
  ///
  /// In ru, this message translates to:
  /// **'Недельное вождение заканчивается'**
  String get infrWeeklyDriveSoonTitle;

  /// No description provided for @infrWeeklyDriveSoonText.
  ///
  /// In ru, this message translates to:
  /// **'До {limit} осталось {time}.'**
  String infrWeeklyDriveSoonText(String limit, String time);

  /// No description provided for @infrFortnightDriveExceededTitle.
  ///
  /// In ru, this message translates to:
  /// **'Превышено вождение за две недели'**
  String get infrFortnightDriveExceededTitle;

  /// No description provided for @infrFortnightDriveExceededText.
  ///
  /// In ru, this message translates to:
  /// **'Больше {limit} на {time}.'**
  String infrFortnightDriveExceededText(String limit, String time);

  /// No description provided for @infrFortnightDriveSoonTitle.
  ///
  /// In ru, this message translates to:
  /// **'Вождение за две недели заканчивается'**
  String get infrFortnightDriveSoonTitle;

  /// No description provided for @infrFortnightDriveSoonText.
  ///
  /// In ru, this message translates to:
  /// **'До {limit} осталось {time}.'**
  String infrFortnightDriveSoonText(String limit, String time);

  /// No description provided for @infrWeeklyRestOverdueTitle.
  ///
  /// In ru, this message translates to:
  /// **'Недельный отдых просрочен'**
  String get infrWeeklyRestOverdueTitle;

  /// No description provided for @infrWeeklyRestOverdueText.
  ///
  /// In ru, this message translates to:
  /// **'С прошлого недельного отдыха прошло больше 144 ч — на {time}.'**
  String infrWeeklyRestOverdueText(String time);

  /// No description provided for @infrWeeklyRestSoonTitle.
  ///
  /// In ru, this message translates to:
  /// **'Скоро недельный отдых'**
  String get infrWeeklyRestSoonTitle;

  /// No description provided for @infrWeeklyRestSoonText.
  ///
  /// In ru, this message translates to:
  /// **'Начните недельный отдых не позже чем через {time}.'**
  String infrWeeklyRestSoonText(String time);

  /// No description provided for @infrWeeklyRestContinueTitle.
  ///
  /// In ru, this message translates to:
  /// **'Не прерывайте отдых'**
  String get infrWeeklyRestContinueTitle;

  /// No description provided for @infrWeeklyRestContinueText.
  ///
  /// In ru, this message translates to:
  /// **'Срок недельного отдыха прошёл. Отдыхайте ещё {time}, чтобы отдых стал недельным.'**
  String infrWeeklyRestContinueText(String time);

  /// No description provided for @infrCompensationSoonTitle.
  ///
  /// In ru, this message translates to:
  /// **'Скоро срок компенсации'**
  String get infrCompensationSoonTitle;

  /// No description provided for @infrCompensationSoonText.
  ///
  /// In ru, this message translates to:
  /// **'Присоедините {time} к отдыху от 9 ч. До срока {days, plural, one{{days} день} few{{days} дня} many{{days} дней} other{{days} дня}}.'**
  String infrCompensationSoonText(String time, int days);

  /// No description provided for @infrCompensationOverdueTitle.
  ///
  /// In ru, this message translates to:
  /// **'Компенсация просрочена'**
  String get infrCompensationOverdueTitle;

  /// No description provided for @infrCompensationOverdueText.
  ///
  /// In ru, this message translates to:
  /// **'Компенсация {time} за сокращённый недельный отдых не взята. Просрочка — {days, plural, one{{days} день} few{{days} дня} many{{days} дней} other{{days} дня}}.'**
  String infrCompensationOverdueText(String time, int days);

  /// No description provided for @infrReducedRestsExceededTitle.
  ///
  /// In ru, this message translates to:
  /// **'Слишком много сокращённых отдыхов'**
  String get infrReducedRestsExceededTitle;

  /// No description provided for @infrReducedRestsExceededText.
  ///
  /// In ru, this message translates to:
  /// **'Сокращённых отдыхов после недельного: {count}, а можно 3.'**
  String infrReducedRestsExceededText(int count);

  /// No description provided for @infrReducedWeeklyRestWithoutRightTitle.
  ///
  /// In ru, this message translates to:
  /// **'Сокращать отдых было нельзя'**
  String get infrReducedWeeklyRestWithoutRightTitle;

  /// No description provided for @infrReducedWeeklyRestWithoutRightText.
  ///
  /// In ru, this message translates to:
  /// **'Последний недельный отдых должен был быть полным — 45 ч. Не хватило {time}.'**
  String infrReducedWeeklyRestWithoutRightText(String time);

  /// No description provided for @infrFullWeeklyRestRequiredTitle.
  ///
  /// In ru, this message translates to:
  /// **'Нужен полный недельный отдых'**
  String get infrFullWeeklyRestRequiredTitle;

  /// No description provided for @infrFullWeeklyRestRequiredText.
  ///
  /// In ru, this message translates to:
  /// **'Сейчас сокращать нельзя: отдыхайте все 45 ч. Осталось {time}.'**
  String infrFullWeeklyRestRequiredText(String time);

  /// No description provided for @infrCardOverdueTitle.
  ///
  /// In ru, this message translates to:
  /// **'Считывание карты просрочено'**
  String get infrCardOverdueTitle;

  /// No description provided for @infrCardOverdueText.
  ///
  /// In ru, this message translates to:
  /// **'Срок 28 дней прошёл {days, plural, one{{days} день} few{{days} дня} many{{days} дней} other{{days} дня}} назад.'**
  String infrCardOverdueText(int days);

  /// No description provided for @infrCardSoonTitle.
  ///
  /// In ru, this message translates to:
  /// **'Скоро считывание карты'**
  String get infrCardSoonTitle;

  /// No description provided for @infrCardSoonText.
  ///
  /// In ru, this message translates to:
  /// **'Осталось {days, plural, one{{days} день} few{{days} дня} many{{days} дней} other{{days} дня}}.'**
  String infrCardSoonText(int days);

  /// No description provided for @ferryTitle.
  ///
  /// In ru, this message translates to:
  /// **'Паром / поезд'**
  String get ferryTitle;

  /// No description provided for @ferryHint.
  ///
  /// In ru, this message translates to:
  /// **'Отдых можно прервать до двух раз, всего не дольше 1 ч. Пока паром идёт, вождение само не включится.'**
  String get ferryHint;

  /// Рядом с текущим режимом, когда включён режим «паром / поезд»
  ///
  /// In ru, this message translates to:
  /// **'паром'**
  String get ferryOn;

  /// No description provided for @breakHero.
  ///
  /// In ru, this message translates to:
  /// **'Перерыв после {limit} вождения'**
  String breakHero(String limit);

  /// No description provided for @breakPartDone.
  ///
  /// In ru, this message translates to:
  /// **'{minutes} мин ✓'**
  String breakPartDone(int minutes);

  /// No description provided for @breakPart.
  ///
  /// In ru, this message translates to:
  /// **'{minutes} мин'**
  String breakPart(int minutes);

  /// No description provided for @breakPartLeft.
  ///
  /// In ru, this message translates to:
  /// **'{minutes} мин — осталось'**
  String breakPartLeft(int minutes);

  /// No description provided for @breakFirstTaken.
  ///
  /// In ru, this message translates to:
  /// **'Первая часть взята в {from}–{to}'**
  String breakFirstTaken(String from, String to);

  /// No description provided for @breakNone.
  ///
  /// In ru, this message translates to:
  /// **'Нужен перерыв 45 мин подряд или 15 + 30 мин.'**
  String get breakNone;

  /// No description provided for @breakSplitTitle.
  ///
  /// In ru, this message translates to:
  /// **'Раздельный перерыв 15 + 30'**
  String get breakSplitTitle;

  /// No description provided for @breakSplitText.
  ///
  /// In ru, this message translates to:
  /// **'Сначала от 15 мин, потом от 30 мин — только в таком порядке. Части засчитаются сами.'**
  String get breakSplitText;

  /// No description provided for @breakStart.
  ///
  /// In ru, this message translates to:
  /// **'Начать перерыв'**
  String get breakStart;

  /// No description provided for @breakOngoing.
  ///
  /// In ru, this message translates to:
  /// **'Перерыв идёт'**
  String get breakOngoing;

  /// No description provided for @weeklyStartBy.
  ///
  /// In ru, this message translates to:
  /// **'Начать не позже'**
  String get weeklyStartBy;

  /// No description provided for @weeklyInTime.
  ///
  /// In ru, this message translates to:
  /// **'через {left} — конец рабочей недели (144 ч)'**
  String weeklyInTime(String left);

  /// No description provided for @weeklyOverdue.
  ///
  /// In ru, this message translates to:
  /// **'просрочено на {time}'**
  String weeklyOverdue(String time);

  /// No description provided for @weeklyOngoing.
  ///
  /// In ru, this message translates to:
  /// **'Недельный отдых идёт'**
  String get weeklyOngoing;

  /// No description provided for @weeklyUnknown.
  ///
  /// In ru, this message translates to:
  /// **'Нет данных о прошлом недельном отдыхе. Срок появится после отдыха от 24 ч.'**
  String get weeklyUnknown;

  /// No description provided for @weeklyNext.
  ///
  /// In ru, this message translates to:
  /// **'Следующий отдых'**
  String get weeklyNext;

  /// No description provided for @weeklyFull.
  ///
  /// In ru, this message translates to:
  /// **'Полный'**
  String get weeklyFull;

  /// No description provided for @weeklyFullHint.
  ///
  /// In ru, this message translates to:
  /// **'не в кабине'**
  String get weeklyFullHint;

  /// No description provided for @weeklyReduced.
  ///
  /// In ru, this message translates to:
  /// **'Сокращённый'**
  String get weeklyReduced;

  /// No description provided for @weeklyReducedYes.
  ///
  /// In ru, this message translates to:
  /// **'доступен · с компенсацией'**
  String get weeklyReducedYes;

  /// No description provided for @weeklyReducedNo.
  ///
  /// In ru, this message translates to:
  /// **'недоступен — нужен полный'**
  String get weeklyReducedNo;

  /// No description provided for @weeklyHistory.
  ///
  /// In ru, this message translates to:
  /// **'История'**
  String get weeklyHistory;

  /// Статус недельного отдыха: RestStatus.name
  ///
  /// In ru, this message translates to:
  /// **'Предыдущий · {status, select, full{полный} reduced{сокращённый} other{недостаточный}}'**
  String weeklyPrevious(String status);

  /// No description provided for @weeklyNow.
  ///
  /// In ru, this message translates to:
  /// **'сейчас'**
  String get weeklyNow;

  /// No description provided for @weeklyCompensation.
  ///
  /// In ru, this message translates to:
  /// **'Долг по компенсации'**
  String get weeklyCompensation;

  /// No description provided for @weeklyCompensationNone.
  ///
  /// In ru, this message translates to:
  /// **'нет'**
  String get weeklyCompensationNone;

  /// No description provided for @weeklyCompensationValue.
  ///
  /// In ru, this message translates to:
  /// **'{time} до {date}'**
  String weeklyCompensationValue(String time, String date);

  /// «за отдых 19.09» — долг за сокращённый недельный отдых с этого дня
  ///
  /// In ru, this message translates to:
  /// **'за отдых {date}'**
  String weeklyCompensationFor(String date);

  /// После двух сокращённых недельных подряд (ст. 8(6)): один долг на оба — «42:00», с полным недельным — «87:00»
  ///
  /// In ru, this message translates to:
  /// **'Два сокращённых подряд — один долг {debt}. Его берут целиком, прямо перед следующим недельным отдыхом: вместе это {total} отдыха подряд.'**
  String weeklyTwoReducedNote(String debt, String total);

  /// Экран «Недельный отдых»: долг за два сокращённых подряд, «за отдыхи 19.09 и 26.09»
  ///
  /// In ru, this message translates to:
  /// **'за отдыхи {first} и {second}'**
  String weeklyCompensationForTwo(String first, String second);

  /// Журнал и форма смены: долг за два сокращённых подряд — один на оба, «вместе с отдыхом 26.09»
  ///
  /// In ru, this message translates to:
  /// **'вместе с отдыхом {date}'**
  String compensationTogetherWith(String date);

  /// No description provided for @weeklyMobilityOn.
  ///
  /// In ru, this message translates to:
  /// **'Пакет мобильности: в международном рейсе можно взять два сокращённых недельных отдыха подряд, если оба — вне страны фирмы. Компенсацию берут до конца третьей недели.'**
  String get weeklyMobilityOn;

  /// No description provided for @weeklyMobilityOff.
  ///
  /// In ru, this message translates to:
  /// **'Компенсацию за сокращённый недельный отдых присоединяют к отдыху от 9 ч до конца третьей недели.'**
  String get weeklyMobilityOff;

  /// No description provided for @weeklyStartRest.
  ///
  /// In ru, this message translates to:
  /// **'Начать отдых'**
  String get weeklyStartRest;

  /// No description provided for @countryTitle.
  ///
  /// In ru, this message translates to:
  /// **'Выбор страны'**
  String get countryTitle;

  /// Для диктора: чип стран в шапке главной
  ///
  /// In ru, this message translates to:
  /// **'Страна начала {start}, конечная {end}. Изменить'**
  String countryChip(String start, String end);

  /// No description provided for @countryChipNoEnd.
  ///
  /// In ru, this message translates to:
  /// **'Страна начала {start}, конечная не выбрана. Изменить'**
  String countryChipNoEnd(String start);

  /// No description provided for @countryChipNone.
  ///
  /// In ru, this message translates to:
  /// **'Страна смены не выбрана. Выбрать'**
  String get countryChipNone;

  /// No description provided for @countryStartTab.
  ///
  /// In ru, this message translates to:
  /// **'Начало · {code}'**
  String countryStartTab(String code);

  /// No description provided for @countryEndTab.
  ///
  /// In ru, this message translates to:
  /// **'Конец · {code}'**
  String countryEndTab(String code);

  /// No description provided for @countryNextShift.
  ///
  /// In ru, this message translates to:
  /// **'Страна следующей смены'**
  String get countryNextShift;

  /// No description provided for @countrySearch.
  ///
  /// In ru, this message translates to:
  /// **'Страна или код'**
  String get countrySearch;

  /// Шторка выбора страны: страны, чаще всего выбранные в сменах за 8 недель
  ///
  /// In ru, this message translates to:
  /// **'Часто используемые'**
  String get countryFrequent;

  /// No description provided for @countryClearEnd.
  ///
  /// In ru, this message translates to:
  /// **'Не указывать'**
  String get countryClearEnd;

  /// No description provided for @countryNotFound.
  ///
  /// In ru, this message translates to:
  /// **'Ничего не найдено'**
  String get countryNotFound;

  /// No description provided for @countryFooter.
  ///
  /// In ru, this message translates to:
  /// **'Страну начала и конца смены вводят и в тахограф.'**
  String get countryFooter;

  /// Название страны по коду тахографа (TachoCountries.codes)
  ///
  /// In ru, this message translates to:
  /// **'{code, select, A{Австрия} AL{Албания} AND{Андорра} ARM{Армения} AZ{Азербайджан} B{Бельгия} BG{Болгария} BIH{Босния и Герцеговина} BY{Беларусь} CH{Швейцария} CY{Кипр} CZ{Чехия} D{Германия} DK{Дания} E{Испания} EST{Эстония} F{Франция} FIN{Финляндия} FL{Лихтенштейн} GE{Грузия} GR{Греция} H{Венгрия} HR{Хорватия} I{Италия} IRL{Ирландия} IS{Исландия} KZ{Казахстан} L{Люксембург} LT{Литва} LV{Латвия} M{Мальта} MC{Монако} MD{Молдова} MK{Северная Македония} MNE{Черногория} N{Норвегия} NL{Нидерланды} P{Португалия} PL{Польша} RO{Румыния} RSM{Сан-Марино} RUS{Россия} S{Швеция} SK{Словакия} SLO{Словения} SRB{Сербия} TJ{Таджикистан} TM{Туркменистан} TR{Турция} UA{Украина} UK{Великобритания} UZ{Узбекистан} V{Ватикан} other{{code}}}'**
  String countryName(String code);

  /// No description provided for @journalExport.
  ///
  /// In ru, this message translates to:
  /// **'Экспорт отчёта'**
  String get journalExport;

  /// No description provided for @journalCurrent.
  ///
  /// In ru, this message translates to:
  /// **'текущая'**
  String get journalCurrent;

  /// No description provided for @journalDriving.
  ///
  /// In ru, this message translates to:
  /// **'Вождение'**
  String get journalDriving;

  /// No description provided for @journalFortnight.
  ///
  /// In ru, this message translates to:
  /// **'За 2 нед.'**
  String get journalFortnight;

  /// «21:40 из 56» — после суммы недели
  ///
  /// In ru, this message translates to:
  /// **'из {limit}'**
  String journalOf(int limit);

  /// No description provided for @journalCollapsedDriving.
  ///
  /// In ru, this message translates to:
  /// **'вождение'**
  String get journalCollapsedDriving;

  /// Для TalkBack: шапка недели
  ///
  /// In ru, this message translates to:
  /// **'Неделя {range}. Вождение {driving} из 56 ч, за две недели {fortnight} из 90 ч'**
  String journalWeekSpoken(String range, String driving, String fortnight);

  /// No description provided for @journalShift.
  ///
  /// In ru, this message translates to:
  /// **'Смена'**
  String get journalShift;

  /// No description provided for @journalWeeklyShort.
  ///
  /// In ru, this message translates to:
  /// **'нед.'**
  String get journalWeeklyShort;

  /// No description provided for @journalOngoing.
  ///
  /// In ru, this message translates to:
  /// **'идёт'**
  String get journalOngoing;

  /// No description provided for @journalManual.
  ///
  /// In ru, this message translates to:
  /// **'вручную'**
  String get journalManual;

  /// No description provided for @journalAddShift.
  ///
  /// In ru, this message translates to:
  /// **'Смена'**
  String get journalAddShift;

  /// No description provided for @journalAddShiftSpoken.
  ///
  /// In ru, this message translates to:
  /// **'Добавить смену'**
  String get journalAddShiftSpoken;

  /// No description provided for @journalEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Смен пока нет. Переключите режим на главной или добавьте смену вручную.'**
  String get journalEmpty;

  /// Оценка отдыха: RestStatus.name
  ///
  /// In ru, this message translates to:
  /// **'{status, select, full{полный} reduced{сокращённый} other{недостаточный}}'**
  String restStatus(String status);

  /// No description provided for @journalWeeklyRest.
  ///
  /// In ru, this message translates to:
  /// **'Недельный отдых · {status}'**
  String journalWeeklyRest(String status);

  /// Для TalkBack: строка смены в журнале
  ///
  /// In ru, this message translates to:
  /// **'{date}, {route}, {time}. Вождение {driving}, смена {span}, отдых {rest}'**
  String journalShiftSpoken(
    String date,
    String route,
    String time,
    String driving,
    String span,
    String rest,
  );

  /// No description provided for @journalRestNone.
  ///
  /// In ru, this message translates to:
  /// **'нет'**
  String get journalRestNone;

  /// No description provided for @journalRestWeekly.
  ///
  /// In ru, this message translates to:
  /// **'недельный'**
  String get journalRestWeekly;

  /// No description provided for @journalLoadError.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось открыть журнал. Перезапустите приложение — если не поможет, напишите нам через «Ещё».'**
  String get journalLoadError;

  /// No description provided for @dayTitle.
  ///
  /// In ru, this message translates to:
  /// **'Смена'**
  String get dayTitle;

  /// No description provided for @daySummary.
  ///
  /// In ru, this message translates to:
  /// **'Итоги'**
  String get daySummary;

  /// No description provided for @dayBreaks.
  ///
  /// In ru, this message translates to:
  /// **'Перерывы'**
  String get dayBreaks;

  /// No description provided for @dayContinuousAtEnd.
  ///
  /// In ru, this message translates to:
  /// **'Непрерывное на конец смены'**
  String get dayContinuousAtEnd;

  /// No description provided for @dayRestAfter.
  ///
  /// In ru, this message translates to:
  /// **'Отдых после смены'**
  String get dayRestAfter;

  /// Вид отдыха после смены: RestKind.name
  ///
  /// In ru, this message translates to:
  /// **'{kind, select, daily{Суточный} weekly{Недельный} other{Не начат}}'**
  String dayRestKind(String kind);

  /// No description provided for @daySplitRest.
  ///
  /// In ru, this message translates to:
  /// **'раздельный 3 + 9'**
  String get daySplitRest;

  /// No description provided for @dayNotes.
  ///
  /// In ru, this message translates to:
  /// **'Заметки'**
  String get dayNotes;

  /// No description provided for @dayEdit.
  ///
  /// In ru, this message translates to:
  /// **'Изменить смену'**
  String get dayEdit;

  /// No description provided for @dayNotFound.
  ///
  /// In ru, this message translates to:
  /// **'Этой смены уже нет в журнале.'**
  String get dayNotFound;

  /// No description provided for @dayRestUntil.
  ///
  /// In ru, this message translates to:
  /// **'до {time}'**
  String dayRestUntil(String time);

  /// Раздел деталей смены: диаграмма, как водитель работал по часам
  ///
  /// In ru, this message translates to:
  /// **'По часам'**
  String get dayHoursTitle;

  /// Подпись диаграммы для диктора: начало и конец смены, «06:49», «19:10»
  ///
  /// In ru, this message translates to:
  /// **'Диаграмма смены по часам, с {start} до {end}'**
  String dayHoursSpoken(String start, String end);

  /// Подпись под диаграммой: записи смены перенесены с карты водителя, считанной через тахограф
  ///
  /// In ru, this message translates to:
  /// **'По карте водителя'**
  String get dayHoursFromCard;

  /// Заголовок списка нарушений, начатых в смене, под диаграммой по часам
  ///
  /// In ru, this message translates to:
  /// **'Нарушения в смене'**
  String get dayProblemsTitle;

  /// В смене нарушений нет
  ///
  /// In ru, this message translates to:
  /// **'Нарушений нет'**
  String get dayProblemsNone;

  /// Расчёт нарушений смены не удался
  ///
  /// In ru, this message translates to:
  /// **'Не удалось посчитать нарушения.'**
  String get dayProblemsError;

  /// Начало нарушения, которое тянется после смены: «с 15:20»
  ///
  /// In ru, this message translates to:
  /// **'с {time}'**
  String dayProblemSince(String time);

  /// Свёрнутый список всех записей режимов смены со временем начала и конца; рядом — их число
  ///
  /// In ru, this message translates to:
  /// **'Все записи'**
  String get dayRecords;

  /// No description provided for @save.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get cancel;

  /// No description provided for @done.
  ///
  /// In ru, this message translates to:
  /// **'Готово'**
  String get done;

  /// No description provided for @delete.
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get delete;

  /// No description provided for @unitHours.
  ///
  /// In ru, this message translates to:
  /// **'ч'**
  String get unitHours;

  /// No description provided for @unitMinutes.
  ///
  /// In ru, this message translates to:
  /// **'мин'**
  String get unitMinutes;

  /// No description provided for @pickerHours.
  ///
  /// In ru, this message translates to:
  /// **'Часы'**
  String get pickerHours;

  /// No description provided for @pickerMinutes.
  ///
  /// In ru, this message translates to:
  /// **'Минуты'**
  String get pickerMinutes;

  /// No description provided for @pickerTime.
  ///
  /// In ru, this message translates to:
  /// **'Время'**
  String get pickerTime;

  /// No description provided for @pickerPrevMonth.
  ///
  /// In ru, this message translates to:
  /// **'Предыдущий месяц'**
  String get pickerPrevMonth;

  /// No description provided for @pickerNextMonth.
  ///
  /// In ru, this message translates to:
  /// **'Следующий месяц'**
  String get pickerNextMonth;

  /// No description provided for @pickerRange.
  ///
  /// In ru, this message translates to:
  /// **'Можно от {min} до {max}'**
  String pickerRange(String min, String max);

  /// No description provided for @shiftNewTitle.
  ///
  /// In ru, this message translates to:
  /// **'Новая смена'**
  String get shiftNewTitle;

  /// No description provided for @shiftSection.
  ///
  /// In ru, this message translates to:
  /// **'Смена'**
  String get shiftSection;

  /// No description provided for @shiftStart.
  ///
  /// In ru, this message translates to:
  /// **'Начало'**
  String get shiftStart;

  /// No description provided for @shiftEnd.
  ///
  /// In ru, this message translates to:
  /// **'Конец'**
  String get shiftEnd;

  /// No description provided for @shiftOnRoad.
  ///
  /// In ru, this message translates to:
  /// **'в пути'**
  String get shiftOnRoad;

  /// No description provided for @shiftChoose.
  ///
  /// In ru, this message translates to:
  /// **'Выбрать'**
  String get shiftChoose;

  /// No description provided for @shiftNowOngoing.
  ///
  /// In ru, this message translates to:
  /// **'Сейчас (идёт)'**
  String get shiftNowOngoing;

  /// No description provided for @shiftDuration.
  ///
  /// In ru, this message translates to:
  /// **'Длительность'**
  String get shiftDuration;

  /// No description provided for @shiftNowSuffix.
  ///
  /// In ru, this message translates to:
  /// **'сейчас'**
  String get shiftNowSuffix;

  /// Для TalkBack: кнопка страны в форме смены
  ///
  /// In ru, this message translates to:
  /// **'{side}: страна {code}. Изменить'**
  String shiftCountrySpoken(String side, String code);

  /// Для TalkBack: кнопки даты и времени в форме смены
  ///
  /// In ru, this message translates to:
  /// **'{side}: {date}, {time}. Изменить'**
  String shiftDateSpoken(String side, String date, String time);

  /// No description provided for @shiftDriving.
  ///
  /// In ru, this message translates to:
  /// **'Вождение'**
  String get shiftDriving;

  /// No description provided for @shiftPerDay.
  ///
  /// In ru, this message translates to:
  /// **'За день'**
  String get shiftPerDay;

  /// No description provided for @shiftLiveContinuous.
  ///
  /// In ru, this message translates to:
  /// **'считается по перерывам'**
  String get shiftLiveContinuous;

  /// No description provided for @shiftDrivingAfterRest.
  ///
  /// In ru, this message translates to:
  /// **'сначала выберите отдых после смены'**
  String get shiftDrivingAfterRest;

  /// No description provided for @shiftRestNone.
  ///
  /// In ru, this message translates to:
  /// **'Не начат'**
  String get shiftRestNone;

  /// No description provided for @shiftRestDaily.
  ///
  /// In ru, this message translates to:
  /// **'Суточный'**
  String get shiftRestDaily;

  /// No description provided for @shiftRestWeekly.
  ///
  /// In ru, this message translates to:
  /// **'Недельный'**
  String get shiftRestWeekly;

  /// No description provided for @shiftSplit.
  ///
  /// In ru, this message translates to:
  /// **'Раздельный отдых 3 + 9'**
  String get shiftSplit;

  /// No description provided for @shiftSplitHint.
  ///
  /// In ru, this message translates to:
  /// **'Сначала 3 ч, затем 9 ч'**
  String get shiftSplitHint;

  /// Подпись под длительностью отдыха в форме смены: отдых длится до начала следующей смены. when — «вт 22.09 05:00».
  ///
  /// In ru, this message translates to:
  /// **'До начала смены: {when}'**
  String shiftRestUntilNext(String when);

  /// Подпись под длительностью отдыха, если следующей смены ещё нет: длительность не вводится, её считает приложение.
  ///
  /// In ru, this message translates to:
  /// **'Идёт до начала следующей смены'**
  String get shiftRestAutoHint;

  /// Водитель отметил суточный отдых, а до следующей смены 24 ч и больше — приложение считает его недельным, как тахограф.
  ///
  /// In ru, this message translates to:
  /// **'От 24 ч отдых считается недельным'**
  String get shiftRestCountsWeekly;

  /// No description provided for @shiftNotesHint.
  ///
  /// In ru, this message translates to:
  /// **'Например: паром, ожидание загрузки'**
  String get shiftNotesHint;

  /// No description provided for @shiftDelete.
  ///
  /// In ru, this message translates to:
  /// **'Удалить смену'**
  String get shiftDelete;

  /// No description provided for @shiftDeleteTitle.
  ///
  /// In ru, this message translates to:
  /// **'Удалить смену?'**
  String get shiftDeleteTitle;

  /// No description provided for @shiftDeleteManual.
  ///
  /// In ru, this message translates to:
  /// **'Смена исчезнет из журнала.'**
  String get shiftDeleteManual;

  /// No description provided for @shiftDeleteRecorded.
  ///
  /// In ru, this message translates to:
  /// **'Все режимы этой смены сотрутся. Вернуть их будет нельзя.'**
  String get shiftDeleteRecorded;

  /// No description provided for @shiftErrStartCountry.
  ///
  /// In ru, this message translates to:
  /// **'Выберите страну начала смены'**
  String get shiftErrStartCountry;

  /// No description provided for @shiftErrEndCountry.
  ///
  /// In ru, this message translates to:
  /// **'Укажите конечную страну смены'**
  String get shiftErrEndCountry;

  /// No description provided for @shiftErrEndBeforeStart.
  ///
  /// In ru, this message translates to:
  /// **'Конец смены раньше начала'**
  String get shiftErrEndBeforeStart;

  /// No description provided for @shiftErrFuture.
  ///
  /// In ru, this message translates to:
  /// **'Время смены не может быть в будущем'**
  String get shiftErrFuture;

  /// No description provided for @shiftErrTooLong.
  ///
  /// In ru, this message translates to:
  /// **'Смена длиннее 30 ч — проверьте даты'**
  String get shiftErrTooLong;

  /// No description provided for @shiftErrDrivingTooLong.
  ///
  /// In ru, this message translates to:
  /// **'Вождение дольше самой смены'**
  String get shiftErrDrivingTooLong;

  /// No description provided for @shiftErrContinuous.
  ///
  /// In ru, this message translates to:
  /// **'Непрерывное вождение больше суточного'**
  String get shiftErrContinuous;

  /// No description provided for @shiftErrOverlap.
  ///
  /// In ru, this message translates to:
  /// **'Пересекается со сменой {range}'**
  String shiftErrOverlap(String range);

  /// No description provided for @shiftErrNotLast.
  ///
  /// In ru, this message translates to:
  /// **'После этой смены уже есть другие — выберите отдых после неё'**
  String get shiftErrNotLast;

  /// No description provided for @shiftSaveFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить. Попробуйте ещё раз.'**
  String get shiftSaveFailed;

  /// Заголовок шторки после сохранения смены: лимиты сохранению не мешают, нарушения показываются после.
  ///
  /// In ru, this message translates to:
  /// **'Смена сохранена. Есть нарушения'**
  String get shiftSavedViolations;

  /// Пояснение в шторке нарушений после сохранения смены.
  ///
  /// In ru, this message translates to:
  /// **'Проверьте время. Если всё так и было, нарушения попадут в журнал и отчёт.'**
  String get shiftSavedViolationsText;

  /// Кнопка, закрывающая шторку-сообщение.
  ///
  /// In ru, this message translates to:
  /// **'Понятно'**
  String get gotIt;

  /// No description provided for @shiftLiveHint.
  ///
  /// In ru, this message translates to:
  /// **'Смена собрана из режимов. Измените начало, конец или вождение — режимы сдвинутся.'**
  String get shiftLiveHint;

  /// No description provided for @shiftConvertHint.
  ///
  /// In ru, this message translates to:
  /// **'Вы изменили время, вождение или отдых — смена сохранится итогами, без режимов по времени.'**
  String get shiftConvertHint;

  /// No description provided for @shiftLiveConvertHint.
  ///
  /// In ru, this message translates to:
  /// **'Вождение введено итогом — смена сохранится без режимов по времени. Отдых после неё продолжится.'**
  String get shiftLiveConvertHint;

  /// No description provided for @shiftEndNowHint.
  ///
  /// In ru, this message translates to:
  /// **'Смена закончится в {time}, дальше пойдёт отдых.'**
  String shiftEndNowHint(String time);

  /// No description provided for @shiftResumeHint.
  ///
  /// In ru, this message translates to:
  /// **'Отдых после смены удалится, и смена продолжится.'**
  String get shiftResumeHint;

  /// No description provided for @shiftOngoingHint.
  ///
  /// In ru, this message translates to:
  /// **'Смена станет текущей с {time}, режим — «{mode}». Если сейчас другой, переключите на главной.'**
  String shiftOngoingHint(String time, String mode);

  /// No description provided for @shiftUnsavedTitle.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить изменения?'**
  String get shiftUnsavedTitle;

  /// No description provided for @shiftUnsavedText.
  ///
  /// In ru, this message translates to:
  /// **'Без сохранения правки пропадут.'**
  String get shiftUnsavedText;

  /// No description provided for @shiftDiscard.
  ///
  /// In ru, this message translates to:
  /// **'Не сохранять'**
  String get shiftDiscard;

  /// No description provided for @shiftDateTimeTitle.
  ///
  /// In ru, this message translates to:
  /// **'Дата и время смены'**
  String get shiftDateTimeTitle;

  /// No description provided for @driveEditSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Исправление · {date}'**
  String driveEditSubtitle(String date);

  /// No description provided for @driveEditComputed.
  ///
  /// In ru, this message translates to:
  /// **'Посчитано по режимам'**
  String get driveEditComputed;

  /// No description provided for @driveEditDiff.
  ///
  /// In ru, this message translates to:
  /// **'{diff} к расчёту.'**
  String driveEditDiff(String diff);

  /// No description provided for @driveEditNoChange.
  ///
  /// In ru, this message translates to:
  /// **'Время без изменений.'**
  String get driveEditNoChange;

  /// No description provided for @driveEditHint.
  ///
  /// In ru, this message translates to:
  /// **'Переключили режим не вовремя — поправьте здесь, лимиты пересчитаются.'**
  String get driveEditHint;

  /// No description provided for @driveEditNoDrive.
  ///
  /// In ru, this message translates to:
  /// **'В этой смене ещё не было вождения — исправлять нечего.'**
  String get driveEditNoDrive;

  /// No description provided for @breakCorrection.
  ///
  /// In ru, this message translates to:
  /// **'Исправление'**
  String get breakCorrection;

  /// No description provided for @breakCurrentDuration.
  ///
  /// In ru, this message translates to:
  /// **'Текущий перерыв'**
  String get breakCurrentDuration;

  /// No description provided for @breakLastDuration.
  ///
  /// In ru, this message translates to:
  /// **'Последний перерыв'**
  String get breakLastDuration;

  /// No description provided for @breakNoBreak.
  ///
  /// In ru, this message translates to:
  /// **'В этой смене ещё не было перерыва — исправлять нечего.'**
  String get breakNoBreak;

  /// No description provided for @breakEditHint.
  ///
  /// In ru, this message translates to:
  /// **'Разницу возьмёт соседний режим, лимиты пересчитаются.'**
  String get breakEditHint;

  /// No description provided for @workdayChangeStart.
  ///
  /// In ru, this message translates to:
  /// **'Изменить начало смены'**
  String get workdayChangeStart;

  /// No description provided for @weeklyAddManually.
  ///
  /// In ru, this message translates to:
  /// **'Указать вручную'**
  String get weeklyAddManually;

  /// No description provided for @exportPeriod.
  ///
  /// In ru, this message translates to:
  /// **'Период'**
  String get exportPeriod;

  /// No description provided for @exportWeek.
  ///
  /// In ru, this message translates to:
  /// **'Эта неделя'**
  String get exportWeek;

  /// No description provided for @exportTwoWeeks.
  ///
  /// In ru, this message translates to:
  /// **'2 недели'**
  String get exportTwoWeeks;

  /// No description provided for @exportDays28.
  ///
  /// In ru, this message translates to:
  /// **'28 дней'**
  String get exportDays28;

  /// Период отчёта: 56 суток вместе с сегодняшними. С 31.12.2024 при проверке водитель предъявляет записи за текущий день и 56 предыдущих (ст. 36 Регламента 165/2014)
  ///
  /// In ru, this message translates to:
  /// **'56 дней'**
  String get exportDays56;

  /// No description provided for @exportCustom.
  ///
  /// In ru, this message translates to:
  /// **'Свой период'**
  String get exportCustom;

  /// No description provided for @exportFrom.
  ///
  /// In ru, this message translates to:
  /// **'С'**
  String get exportFrom;

  /// No description provided for @exportTo.
  ///
  /// In ru, this message translates to:
  /// **'По'**
  String get exportTo;

  /// Кнопка начала своего периода: «С 01.09»
  ///
  /// In ru, this message translates to:
  /// **'С {date}'**
  String exportFromDay(String date);

  /// Кнопка конца своего периода: «По 10.09»
  ///
  /// In ru, this message translates to:
  /// **'По {date}'**
  String exportToDay(String date);

  /// No description provided for @exportFormat.
  ///
  /// In ru, this message translates to:
  /// **'Формат'**
  String get exportFormat;

  /// No description provided for @exportPdf.
  ///
  /// In ru, this message translates to:
  /// **'PDF'**
  String get exportPdf;

  /// No description provided for @exportCsv.
  ///
  /// In ru, this message translates to:
  /// **'CSV · таблица'**
  String get exportCsv;

  /// No description provided for @exportPdfHint.
  ///
  /// In ru, this message translates to:
  /// **'Отчёт не заменяет данные тахографа и карты водителя.'**
  String get exportPdfHint;

  /// No description provided for @exportCsvHint.
  ///
  /// In ru, this message translates to:
  /// **'Режимы по строкам, время в UTC — для Excel и программ учёта.'**
  String get exportCsvHint;

  /// Кнопка выбора языка PDF-отчёта в шторке экспорта: отчёт показывают инспектору в стране проверки, например в Германии.
  ///
  /// In ru, this message translates to:
  /// **'Язык отчёта'**
  String get exportLanguage;

  /// No description provided for @exportNotes.
  ///
  /// In ru, this message translates to:
  /// **'Страны и заметки'**
  String get exportNotes;

  /// No description provided for @exportCreate.
  ///
  /// In ru, this message translates to:
  /// **'Создать отчёт'**
  String get exportCreate;

  /// No description provided for @exportCount.
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} смена} few{{count} смены} many{{count} смен} other{{count} смены}} в отчёте'**
  String exportCount(int count);

  /// No description provided for @exportEmpty.
  ///
  /// In ru, this message translates to:
  /// **'За этот период смен нет.'**
  String get exportEmpty;

  /// No description provided for @exportFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось создать отчёт. Попробуйте ещё раз.'**
  String get exportFailed;

  /// No description provided for @exportRangeSpoken.
  ///
  /// In ru, this message translates to:
  /// **'Период с {from} по {to}'**
  String exportRangeSpoken(String from, String to);

  /// No description provided for @reportTitle.
  ///
  /// In ru, this message translates to:
  /// **'Отчёт о времени вождения и отдыха'**
  String get reportTitle;

  /// No description provided for @reportSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Регламент (ЕС) 561/2006 и Соглашение ЕСТР'**
  String get reportSubtitle;

  /// No description provided for @reportDriver.
  ///
  /// In ru, this message translates to:
  /// **'Водитель'**
  String get reportDriver;

  /// No description provided for @reportCard.
  ///
  /// In ru, this message translates to:
  /// **'Карта водителя'**
  String get reportCard;

  /// No description provided for @reportVehicle.
  ///
  /// In ru, this message translates to:
  /// **'Госномер'**
  String get reportVehicle;

  /// No description provided for @reportCompany.
  ///
  /// In ru, this message translates to:
  /// **'Перевозчик'**
  String get reportCompany;

  /// No description provided for @reportPeriod.
  ///
  /// In ru, this message translates to:
  /// **'Период'**
  String get reportPeriod;

  /// No description provided for @reportGenerated.
  ///
  /// In ru, this message translates to:
  /// **'Сформирован'**
  String get reportGenerated;

  /// No description provided for @reportTimezone.
  ///
  /// In ru, this message translates to:
  /// **'Время — по часовому поясу телефона ({zone}). Сутки и недели отчёта — по UTC, неделя с понедельника 00:00, как на тахографе.'**
  String reportTimezone(String zone);

  /// No description provided for @reportDate.
  ///
  /// In ru, this message translates to:
  /// **'Дата'**
  String get reportDate;

  /// No description provided for @reportStart.
  ///
  /// In ru, this message translates to:
  /// **'Начало'**
  String get reportStart;

  /// No description provided for @reportEnd.
  ///
  /// In ru, this message translates to:
  /// **'Конец'**
  String get reportEnd;

  /// No description provided for @reportCountries.
  ///
  /// In ru, this message translates to:
  /// **'Страны'**
  String get reportCountries;

  /// No description provided for @reportDriving.
  ///
  /// In ru, this message translates to:
  /// **'Вожд.'**
  String get reportDriving;

  /// No description provided for @reportWork.
  ///
  /// In ru, this message translates to:
  /// **'Работа'**
  String get reportWork;

  /// No description provided for @reportAvailability.
  ///
  /// In ru, this message translates to:
  /// **'Готовн.'**
  String get reportAvailability;

  /// No description provided for @reportBreaks.
  ///
  /// In ru, this message translates to:
  /// **'Перерывы'**
  String get reportBreaks;

  /// No description provided for @reportSpan.
  ///
  /// In ru, this message translates to:
  /// **'Смена'**
  String get reportSpan;

  /// No description provided for @reportRestAfter.
  ///
  /// In ru, this message translates to:
  /// **'Отдых после'**
  String get reportRestAfter;

  /// No description provided for @reportNotes.
  ///
  /// In ru, this message translates to:
  /// **'Заметки'**
  String get reportNotes;

  /// No description provided for @reportWeek.
  ///
  /// In ru, this message translates to:
  /// **'Неделя {range}'**
  String reportWeek(String range);

  /// No description provided for @reportWeekTotal.
  ///
  /// In ru, this message translates to:
  /// **'Итого: вождение {driving} из 56 ч · за 2 недели {fortnight} из 90 ч'**
  String reportWeekTotal(String driving, String fortnight);

  /// No description provided for @reportViolations.
  ///
  /// In ru, this message translates to:
  /// **'Нарушения'**
  String get reportViolations;

  /// No description provided for @reportNoViolations.
  ///
  /// In ru, this message translates to:
  /// **'По журналу нарушений нет.'**
  String get reportNoViolations;

  /// No description provided for @reportViolationDrive.
  ///
  /// In ru, this message translates to:
  /// **'{date}: суточное вождение {time} — больше 10 ч'**
  String reportViolationDrive(String date, String time);

  /// No description provided for @reportViolationSpan.
  ///
  /// In ru, this message translates to:
  /// **'{date}: рабочий день {time} — больше {limit} ч'**
  String reportViolationSpan(String date, String time, int limit);

  /// No description provided for @reportViolationRest.
  ///
  /// In ru, this message translates to:
  /// **'{date}: отдых после смены {time} — недостаточный'**
  String reportViolationRest(String date, String time);

  /// Рабочий день из нескольких смен: отдых между ними короче 9 ч, вождение считается за день (ENG-38)
  ///
  /// In ru, this message translates to:
  /// **'{date}: суточное вождение {time} за {parts, plural, one{{parts} смену} few{{parts} смены} many{{parts} смен} other{{parts} смены}} — больше 10 ч'**
  String reportViolationDayDrive(String date, String time, int parts);

  /// Рабочий день из нескольких смен длиннее лимита; rest — самый долгий отдых между сменами (ENG-38)
  ///
  /// In ru, this message translates to:
  /// **'{date}: рабочий день {time} — больше {limit} ч. Отдых между сменами {rest}, а нужен от 9 ч'**
  String reportViolationDaySpan(
    String date,
    String time,
    int limit,
    String rest,
  );

  /// No description provided for @reportViolationWeek.
  ///
  /// In ru, this message translates to:
  /// **'Неделя {range}: вождение {time} — больше 56 ч'**
  String reportViolationWeek(String range, String time);

  /// No description provided for @reportViolationFortnight.
  ///
  /// In ru, this message translates to:
  /// **'Неделя {range}: за две недели {time} — больше 90 ч'**
  String reportViolationFortnight(String range, String time);

  /// No description provided for @reportMarks.
  ///
  /// In ru, this message translates to:
  /// **'Отметки'**
  String get reportMarks;

  /// No description provided for @reportMarkWarn.
  ///
  /// In ru, this message translates to:
  /// **'! — продление вождения до 10 ч, рабочий день больше 13 ч или сокращённый отдых'**
  String get reportMarkWarn;

  /// No description provided for @reportMarkBad.
  ///
  /// In ru, this message translates to:
  /// **'!! — нарушение'**
  String get reportMarkBad;

  /// No description provided for @reportMarkManual.
  ///
  /// In ru, this message translates to:
  /// **'* — смена внесена вручную итогами'**
  String get reportMarkManual;

  /// No description provided for @reportDisclaimer.
  ///
  /// In ru, this message translates to:
  /// **'Отчёт составлен по записям водителя в приложении TachoGo. Это не официальная запись: он не заменяет данные тахографа и карты водителя.'**
  String get reportDisclaimer;

  /// No description provided for @reportSignature.
  ///
  /// In ru, this message translates to:
  /// **'Подпись водителя'**
  String get reportSignature;

  /// No description provided for @reportPage.
  ///
  /// In ru, this message translates to:
  /// **'Стр. {page} из {pages}'**
  String reportPage(int page, int pages);

  /// Кнопка: настройки телефона
  ///
  /// In ru, this message translates to:
  /// **'Открыть настройки'**
  String get openSystemSettings;

  /// No description provided for @settingsGeneral.
  ///
  /// In ru, this message translates to:
  /// **'Общее'**
  String get settingsGeneral;

  /// No description provided for @settingsLanguage.
  ///
  /// In ru, this message translates to:
  /// **'Язык'**
  String get settingsLanguage;

  /// Язык интерфейса — системный
  ///
  /// In ru, this message translates to:
  /// **'Как в телефоне'**
  String get settingsLanguageSystem;

  /// No description provided for @settingsTheme.
  ///
  /// In ru, this message translates to:
  /// **'Оформление'**
  String get settingsTheme;

  /// No description provided for @themeSystem.
  ///
  /// In ru, this message translates to:
  /// **'Система'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In ru, this message translates to:
  /// **'Светлая'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In ru, this message translates to:
  /// **'Тёмная'**
  String get themeDark;

  /// No description provided for @settingsRules.
  ///
  /// In ru, this message translates to:
  /// **'Правила'**
  String get settingsRules;

  /// No description provided for @settingsTachograph.
  ///
  /// In ru, this message translates to:
  /// **'Тахограф в машине'**
  String get settingsTachograph;

  /// No description provided for @tachographDigital.
  ///
  /// In ru, this message translates to:
  /// **'Цифровой'**
  String get tachographDigital;

  /// No description provided for @tachographAnalog.
  ///
  /// In ru, this message translates to:
  /// **'Аналоговый'**
  String get tachographAnalog;

  /// No description provided for @settingsMobility.
  ///
  /// In ru, this message translates to:
  /// **'Пакет мобильности'**
  String get settingsMobility;

  /// No description provided for @settingsMobilityHint.
  ///
  /// In ru, this message translates to:
  /// **'Два сокращённых недельных отдыха подряд в международных рейсах'**
  String get settingsMobilityHint;

  /// No description provided for @settingsCrew.
  ///
  /// In ru, this message translates to:
  /// **'Экипаж из двух водителей'**
  String get settingsCrew;

  /// No description provided for @settingsCrewHint.
  ///
  /// In ru, this message translates to:
  /// **'Суточный отдых 9 ч в течение 30 ч с начала смены'**
  String get settingsCrewHint;

  /// No description provided for @settingsNotifications.
  ///
  /// In ru, this message translates to:
  /// **'Уведомления'**
  String get settingsNotifications;

  /// No description provided for @settingsWarnLead.
  ///
  /// In ru, this message translates to:
  /// **'Предупреждать о лимитах'**
  String get settingsWarnLead;

  /// No description provided for @settingsWarnLeadHint.
  ///
  /// In ru, this message translates to:
  /// **'Перерыв, конец дня, вождение'**
  String get settingsWarnLeadHint;

  /// Название группы вариантов для диктора
  ///
  /// In ru, this message translates to:
  /// **'Предупреждать заранее'**
  String get settingsWarnLeadGroup;

  /// Порог предупреждения: «15 мин»
  ///
  /// In ru, this message translates to:
  /// **'{minutes} мин'**
  String leadMinutes(int minutes);

  /// Порог предупреждения: «1 час»
  ///
  /// In ru, this message translates to:
  /// **'{hours, plural, one{{hours} час} few{{hours} часа} many{{hours} часов} other{{hours} часа}}'**
  String leadHours(int hours);

  /// No description provided for @notifyBreak.
  ///
  /// In ru, this message translates to:
  /// **'Перерыв'**
  String get notifyBreak;

  /// No description provided for @notifyShiftEnd.
  ///
  /// In ru, this message translates to:
  /// **'Конец рабочего дня'**
  String get notifyShiftEnd;

  /// No description provided for @notifyShiftEndHint.
  ///
  /// In ru, this message translates to:
  /// **'Суточный и недельный отдых'**
  String get notifyShiftEndHint;

  /// No description provided for @notifyDriving.
  ///
  /// In ru, this message translates to:
  /// **'Лимит вождения'**
  String get notifyDriving;

  /// No description provided for @notifyCard.
  ///
  /// In ru, this message translates to:
  /// **'Считывание карты'**
  String get notifyCard;

  /// No description provided for @notifyCardHint.
  ///
  /// In ru, this message translates to:
  /// **'Каждые 28 дней'**
  String get notifyCardHint;

  /// No description provided for @notifyCardLead.
  ///
  /// In ru, this message translates to:
  /// **'Предупредить за'**
  String get notifyCardLead;

  /// Название группы вариантов для диктора
  ///
  /// In ru, this message translates to:
  /// **'Предупредить о считывании карты за'**
  String get notifyCardLeadGroup;

  /// Срок напоминания о карте: «7 дней»
  ///
  /// In ru, this message translates to:
  /// **'{days, plural, one{{days} день} few{{days} дня} many{{days} дней} other{{days} дня}}'**
  String leadDays(int days);

  /// No description provided for @notifyAllow.
  ///
  /// In ru, this message translates to:
  /// **'Разрешить уведомления'**
  String get notifyAllow;

  /// No description provided for @notifyDenied.
  ///
  /// In ru, this message translates to:
  /// **'Уведомления выключены в настройках телефона'**
  String get notifyDenied;

  /// No description provided for @notifyAllowed.
  ///
  /// In ru, this message translates to:
  /// **'Уведомления разрешены'**
  String get notifyAllowed;

  /// No description provided for @notifyChannelLimits.
  ///
  /// In ru, this message translates to:
  /// **'Лимиты и нарушения'**
  String get notifyChannelLimits;

  /// No description provided for @notifyChannelLimitsHint.
  ///
  /// In ru, this message translates to:
  /// **'Перерыв, конец рабочего дня, вождение, недельный отдых, карта'**
  String get notifyChannelLimitsHint;

  /// No description provided for @notifyChannelRest.
  ///
  /// In ru, this message translates to:
  /// **'Отдых набран'**
  String get notifyChannelRest;

  /// No description provided for @notifyChannelRestHint.
  ///
  /// In ru, this message translates to:
  /// **'Перерыв засчитан, суточный и недельный отдых набран'**
  String get notifyChannelRestHint;

  /// No description provided for @notifyBreakTakenTitle.
  ///
  /// In ru, this message translates to:
  /// **'Перерыв засчитан'**
  String get notifyBreakTakenTitle;

  /// Уведомление: «Перерыв 45 мин набран. Можно ехать 4:30…»
  ///
  /// In ru, this message translates to:
  /// **'{required} мин набрано — можно ехать ещё {time}.'**
  String notifyBreakTakenText(int required, String time);

  /// No description provided for @notifyDailyRestTakenTitle.
  ///
  /// In ru, this message translates to:
  /// **'Суточный отдых набран'**
  String get notifyDailyRestTakenTitle;

  /// Уведомление: «Полный отдых 11 ч — можно начинать смену.»
  ///
  /// In ru, this message translates to:
  /// **'Полный отдых {limit} — можно начинать смену.'**
  String notifyDailyRestTakenText(String limit);

  /// No description provided for @notifyWeeklyRestTakenTitle.
  ///
  /// In ru, this message translates to:
  /// **'Недельный отдых набран'**
  String get notifyWeeklyRestTakenTitle;

  /// Уведомление: «Полный отдых 45 ч — можно начинать…»
  ///
  /// In ru, this message translates to:
  /// **'Полный отдых {limit} — можно начинать новую рабочую неделю.'**
  String notifyWeeklyRestTakenText(String limit);

  /// Канал уведомления фонового сервиса в настройках Android
  ///
  /// In ru, this message translates to:
  /// **'Автоопределение вождения'**
  String get serviceChannel;

  /// No description provided for @serviceChannelHint.
  ///
  /// In ru, this message translates to:
  /// **'Текущий режим и таймеры, пока работает автоопределение'**
  String get serviceChannelHint;

  /// Уведомление сервиса, пока таймеры не посчитаны
  ///
  /// In ru, this message translates to:
  /// **'Автоопределение вождения включено'**
  String get serviceStarted;

  /// Уведомление сервиса: «Вождение · 1:25» — режим и сколько он идёт
  ///
  /// In ru, this message translates to:
  /// **'{mode} · {time}'**
  String serviceModeTitle(String mode, String time);

  /// Экипаж: машина поехала, вождение не включено само
  ///
  /// In ru, this message translates to:
  /// **'Машина едет'**
  String get serviceTeamTitle;

  /// «Вы за рулём? Вождение с 06:05» — местное время
  ///
  /// In ru, this message translates to:
  /// **'Вы за рулём? Вождение с {time}'**
  String serviceTeamText(String time);

  /// Машина поехала во время отдыха
  ///
  /// In ru, this message translates to:
  /// **'Похоже, вы едете'**
  String get serviceSuggestTitle;

  /// «Начать вождение с 06:05?» — местное время
  ///
  /// In ru, this message translates to:
  /// **'Включить вождение с {time}? Отдых прервётся'**
  String serviceSuggestText(String time);

  /// No description provided for @serviceDriving.
  ///
  /// In ru, this message translates to:
  /// **'До перерыва {untilBreak} · за день осталось {dayLeft}'**
  String serviceDriving(String untilBreak, String dayLeft);

  /// No description provided for @serviceDrivingOver.
  ///
  /// In ru, this message translates to:
  /// **'Нужен перерыв: превышение {time}'**
  String serviceDrivingOver(String time);

  /// No description provided for @serviceBreakLeft.
  ///
  /// In ru, this message translates to:
  /// **'До полного перерыва {time}'**
  String serviceBreakLeft(String time);

  /// Сколько можно ехать до следующего перерыва
  ///
  /// In ru, this message translates to:
  /// **'Перерыв засчитан, можно ехать {time}'**
  String serviceBreakDone(String time);

  /// «Рабочий день 2:00 из 15:00»
  ///
  /// In ru, this message translates to:
  /// **'Рабочий день {time} из {limit}'**
  String serviceWorkday(String time, String limit);

  /// «До полного отдыха 11 ч: 2:00»
  ///
  /// In ru, this message translates to:
  /// **'До полного отдыха {limit}: {time}'**
  String serviceRestLeft(String limit, String time);

  /// No description provided for @serviceDailyRestDone.
  ///
  /// In ru, this message translates to:
  /// **'Полный суточный отдых набран'**
  String get serviceDailyRestDone;

  /// No description provided for @serviceWeeklyRestDone.
  ///
  /// In ru, this message translates to:
  /// **'Полный недельный отдых набран'**
  String get serviceWeeklyRestDone;

  /// No description provided for @serviceNotStartedText.
  ///
  /// In ru, this message translates to:
  /// **'Вождение включится само, когда машина поедет'**
  String get serviceNotStartedText;

  /// No description provided for @serviceNoModeText.
  ///
  /// In ru, this message translates to:
  /// **'Откройте TachoGo и выберите режим'**
  String get serviceNoModeText;

  /// No description provided for @autoTitle.
  ///
  /// In ru, this message translates to:
  /// **'Автоопределение вождения'**
  String get autoTitle;

  /// No description provided for @autoSwitch.
  ///
  /// In ru, this message translates to:
  /// **'Определять вождение по GPS'**
  String get autoSwitch;

  /// No description provided for @autoSwitchHint.
  ///
  /// In ru, this message translates to:
  /// **'Поехали — вождение, остановились — другая работа. Нужна только скорость: координаты не сохраняются.'**
  String get autoSwitchHint;

  /// No description provided for @autoAfterStop.
  ///
  /// In ru, this message translates to:
  /// **'После остановки'**
  String get autoAfterStop;

  /// No description provided for @autoAfterStopHint.
  ///
  /// In ru, this message translates to:
  /// **'Через 3 минуты стоянки'**
  String get autoAfterStopHint;

  /// No description provided for @autoStartFromRest.
  ///
  /// In ru, this message translates to:
  /// **'Вождение сразу после отдыха'**
  String get autoStartFromRest;

  /// No description provided for @autoStartFromRestHint.
  ///
  /// In ru, this message translates to:
  /// **'Иначе сначала спросим: вдруг вы едете пассажиром'**
  String get autoStartFromRestHint;

  /// No description provided for @autoBattery.
  ///
  /// In ru, this message translates to:
  /// **'Экономия батареи'**
  String get autoBattery;

  /// No description provided for @autoBatteryLimited.
  ///
  /// In ru, this message translates to:
  /// **'Может остановить автоопределение. Уберите TachoGo из списка экономии'**
  String get autoBatteryLimited;

  /// No description provided for @autoBatteryOk.
  ///
  /// In ru, this message translates to:
  /// **'Не мешает работе в фоне'**
  String get autoBatteryOk;

  /// No description provided for @autoAutostart.
  ///
  /// In ru, this message translates to:
  /// **'Автозапуск и работа в фоне'**
  String get autoAutostart;

  /// No description provided for @autoAutostartHint.
  ///
  /// In ru, this message translates to:
  /// **'Xiaomi, Huawei, Honor, Oppo, Vivo, Samsung: разрешите, иначе телефон остановит автоопределение'**
  String get autoAutostartHint;

  /// No description provided for @autoBlockedService.
  ///
  /// In ru, this message translates to:
  /// **'Геолокация выключена в телефоне. Включите её, чтобы определять вождение.'**
  String get autoBlockedService;

  /// No description provided for @autoBlockedDenied.
  ///
  /// In ru, this message translates to:
  /// **'Без доступа к геолокации вождение не определить. Нужна только скорость — координаты не сохраняются.'**
  String get autoBlockedDenied;

  /// No description provided for @autoBlockedForever.
  ///
  /// In ru, this message translates to:
  /// **'Доступ к геолокации запрещён. Разрешите его в настройках телефона: Геолокация → «При использовании приложения».'**
  String get autoBlockedForever;

  /// No description provided for @autoNoAccess.
  ///
  /// In ru, this message translates to:
  /// **'Нет доступа к геолокации — автоопределение не работает. Разрешите его в настройках телефона.'**
  String get autoNoAccess;

  /// No description provided for @autoEnable.
  ///
  /// In ru, this message translates to:
  /// **'Включить автоопределение'**
  String get autoEnable;

  /// No description provided for @autoEnabled.
  ///
  /// In ru, this message translates to:
  /// **'Автоопределение включено'**
  String get autoEnabled;

  /// No description provided for @settingsData.
  ///
  /// In ru, this message translates to:
  /// **'Данные'**
  String get settingsData;

  /// No description provided for @settingsExport.
  ///
  /// In ru, this message translates to:
  /// **'Экспорт отчёта'**
  String get settingsExport;

  /// No description provided for @settingsExportFormats.
  ///
  /// In ru, this message translates to:
  /// **'PDF · CSV'**
  String get settingsExportFormats;

  /// No description provided for @settingsAnalytics.
  ///
  /// In ru, this message translates to:
  /// **'Анонимная статистика'**
  String get settingsAnalytics;

  /// No description provided for @settingsAnalyticsHint.
  ///
  /// In ru, this message translates to:
  /// **'Какие экраны открывают водители — чтобы улучшать приложение. Без координат, имён и номеров карт.'**
  String get settingsAnalyticsHint;

  /// No description provided for @settingsClear.
  ///
  /// In ru, this message translates to:
  /// **'Очистить все данные'**
  String get settingsClear;

  /// No description provided for @clearTitle.
  ///
  /// In ru, this message translates to:
  /// **'Очистить все данные?'**
  String get clearTitle;

  /// No description provided for @clearText.
  ///
  /// In ru, this message translates to:
  /// **'Сотрутся журнал режимов, смены, страны, заметки и считывания карты. Вернуть их будет нельзя. Настройки останутся.'**
  String get clearText;

  /// No description provided for @clearConfirm.
  ///
  /// In ru, this message translates to:
  /// **'Очистить'**
  String get clearConfirm;

  /// No description provided for @clearDone.
  ///
  /// In ru, this message translates to:
  /// **'Данные удалены'**
  String get clearDone;

  /// Индикатор шагов онбординга для диктора
  ///
  /// In ru, this message translates to:
  /// **'Шаг {step} из {count}'**
  String onbStep(int step, int count);

  /// No description provided for @onbWelcomeTitle.
  ///
  /// In ru, this message translates to:
  /// **'Знайте, сколько ещё можно ехать'**
  String get onbWelcomeTitle;

  /// No description provided for @onbWelcomeText.
  ///
  /// In ru, this message translates to:
  /// **'Считаем вождение, перерывы и отдых по правилам ЕС и ЕСТР и заранее предупреждаем о лимитах.'**
  String get onbWelcomeText;

  /// No description provided for @onbStart.
  ///
  /// In ru, this message translates to:
  /// **'Начать'**
  String get onbStart;

  /// No description provided for @onbNext.
  ///
  /// In ru, this message translates to:
  /// **'Далее'**
  String get onbNext;

  /// No description provided for @onbDone.
  ///
  /// In ru, this message translates to:
  /// **'Готово'**
  String get onbDone;

  /// No description provided for @onbModesTitle.
  ///
  /// In ru, this message translates to:
  /// **'Четыре режима — как на тахографе'**
  String get onbModesTitle;

  /// No description provided for @onbModesText.
  ///
  /// In ru, this message translates to:
  /// **'Переключайте режим кнопками на главном экране. Таймеры идут, даже когда приложение закрыто.'**
  String get onbModesText;

  /// No description provided for @onbModeDriving.
  ///
  /// In ru, this message translates to:
  /// **'Машина едет, вы за рулём.'**
  String get onbModeDriving;

  /// No description provided for @onbModeWork.
  ///
  /// In ru, this message translates to:
  /// **'Погрузка, осмотр машины, документы.'**
  String get onbModeWork;

  /// No description provided for @onbModeAvailability.
  ///
  /// In ru, this message translates to:
  /// **'Ожидание: очередь на погрузку, граница, второй водитель за рулём.'**
  String get onbModeAvailability;

  /// No description provided for @onbModeRest.
  ///
  /// In ru, this message translates to:
  /// **'Перерывы и отдых. В конце смены — «Завершить день».'**
  String get onbModeRest;

  /// No description provided for @onbSetupTitle.
  ///
  /// In ru, this message translates to:
  /// **'Пара настроек'**
  String get onbSetupTitle;

  /// No description provided for @onbSetupText.
  ///
  /// In ru, this message translates to:
  /// **'Поменять их можно потом в настройках.'**
  String get onbSetupText;

  /// No description provided for @onbMobilityHint.
  ///
  /// In ru, this message translates to:
  /// **'Включите, если ездите по международным рейсам'**
  String get onbMobilityHint;

  /// No description provided for @onbNotifyText.
  ///
  /// In ru, this message translates to:
  /// **'Предупредим за {minutes, plural, one{{minutes} минуту} few{{minutes} минуты} many{{minutes} минут} other{{minutes} минуты}} до перерыва и конца рабочего дня, даже когда приложение закрыто.'**
  String onbNotifyText(int minutes);

  /// No description provided for @onbAutoText.
  ///
  /// In ru, this message translates to:
  /// **'Поехали — включим вождение, остановились — другую работу. После отдыха сначала спросим. Берём только скорость по GPS: координаты не сохраняются и никуда не уходят.'**
  String get onbAutoText;

  /// No description provided for @onbAutoLater.
  ///
  /// In ru, this message translates to:
  /// **'Можно включить позже в настройках.'**
  String get onbAutoLater;

  /// Кнопка языка в онбординге для диктора
  ///
  /// In ru, this message translates to:
  /// **'Язык: {language}'**
  String languageButton(String language);

  /// No description provided for @vehicleVan.
  ///
  /// In ru, this message translates to:
  /// **'Фургон 2,5–3,5 т'**
  String get vehicleVan;

  /// No description provided for @onbRulesTitle.
  ///
  /// In ru, this message translates to:
  /// **'Главные правила'**
  String get onbRulesTitle;

  /// No description provided for @onbRulesText.
  ///
  /// In ru, this message translates to:
  /// **'Общие для грузовиков, автобусов и фургонов.'**
  String get onbRulesText;

  /// No description provided for @onbRulesMore.
  ///
  /// In ru, this message translates to:
  /// **'Все правила с пояснениями — «Ещё» → «Инструкция и правила».'**
  String get onbRulesMore;

  /// No description provided for @guideTitle.
  ///
  /// In ru, this message translates to:
  /// **'Инструкция и правила'**
  String get guideTitle;

  /// No description provided for @guideHowTo.
  ///
  /// In ru, this message translates to:
  /// **'Как пользоваться'**
  String get guideHowTo;

  /// No description provided for @guideStep1.
  ///
  /// In ru, this message translates to:
  /// **'Переключайте режим кнопками на главном экране: вождение, отдых, работа или готовность.'**
  String get guideStep1;

  /// No description provided for @guideStep2.
  ///
  /// In ru, this message translates to:
  /// **'Укажите страну начала и конца смены — как на тахографе.'**
  String get guideStep2;

  /// No description provided for @guideStep3.
  ///
  /// In ru, this message translates to:
  /// **'Мы заранее предупредим о перерыве и конце дня. Ошиблись — время можно поправить.'**
  String get guideStep3;

  /// No description provided for @guideRules.
  ///
  /// In ru, this message translates to:
  /// **'Правила ЕС и ЕСТР'**
  String get guideRules;

  /// No description provided for @guideContinuous.
  ///
  /// In ru, this message translates to:
  /// **'Непрерывное вождение'**
  String get guideContinuous;

  /// No description provided for @guideContinuousText.
  ///
  /// In ru, this message translates to:
  /// **'Затем перерыв {full}. Можно разделить: сначала {first}, потом {second}.'**
  String guideContinuousText(String full, String first, String second);

  /// No description provided for @guideDailyDriving.
  ///
  /// In ru, this message translates to:
  /// **'Вождение за день'**
  String get guideDailyDriving;

  /// No description provided for @guideDailyDrivingText.
  ///
  /// In ru, this message translates to:
  /// **'Дважды в неделю можно до {extended}.'**
  String guideDailyDrivingText(String extended);

  /// No description provided for @guideWeeklyDriving.
  ///
  /// In ru, this message translates to:
  /// **'Вождение за неделю'**
  String get guideWeeklyDriving;

  /// No description provided for @guideWeeklyDrivingText.
  ///
  /// In ru, this message translates to:
  /// **'За любые две недели подряд — не больше {fortnight}.'**
  String guideWeeklyDrivingText(String fortnight);

  /// No description provided for @guideDailyRest.
  ///
  /// In ru, this message translates to:
  /// **'Суточный отдых'**
  String get guideDailyRest;

  /// No description provided for @guideDailyRestText.
  ///
  /// In ru, this message translates to:
  /// **'Между недельными отдыхами его можно сократить до {reduced} — до трёх раз. Можно и разделить: {first} + {second}.'**
  String guideDailyRestText(String reduced, String first, String second);

  /// No description provided for @guideWorkday.
  ///
  /// In ru, this message translates to:
  /// **'Рабочий день'**
  String get guideWorkday;

  /// No description provided for @guideWorkdayText.
  ///
  /// In ru, this message translates to:
  /// **'Смена вместе с отдыхом укладывается в {window}: {regular} перед полным отдыхом, {reduced} перед сокращённым.'**
  String guideWorkdayText(String window, String regular, String reduced);

  /// «13/15» для диктора
  ///
  /// In ru, this message translates to:
  /// **'{first} или {second, plural, one{{second} час} few{{second} часа} many{{second} часов} other{{second} часа}}'**
  String guideWorkdaySpoken(int first, int second);

  /// No description provided for @guideWeeklyRest.
  ///
  /// In ru, this message translates to:
  /// **'Недельный отдых'**
  String get guideWeeklyRest;

  /// No description provided for @guideWeeklyRestText.
  ///
  /// In ru, this message translates to:
  /// **'Сокращённый — {reduced}, с компенсацией до конца третьей недели. Полный отдых нельзя проводить в кабине.'**
  String guideWeeklyRestText(String reduced);

  /// No description provided for @guideWorkWeek.
  ///
  /// In ru, this message translates to:
  /// **'Рабочая неделя'**
  String get guideWorkWeek;

  /// No description provided for @guideWorkWeekText.
  ///
  /// In ru, this message translates to:
  /// **'Следующий недельный отдых — не позже чем через 6 × {period} после конца прошлого.'**
  String guideWorkWeekText(String period);

  /// No description provided for @guideCard.
  ///
  /// In ru, this message translates to:
  /// **'Карта водителя'**
  String get guideCard;

  /// No description provided for @guideCardText.
  ///
  /// In ru, this message translates to:
  /// **'Карту считывают хотя бы раз в {days}.'**
  String guideCardText(String days);

  /// No description provided for @guideModes.
  ///
  /// In ru, this message translates to:
  /// **'Цвета и значки'**
  String get guideModes;

  /// No description provided for @guideNewbie.
  ///
  /// In ru, this message translates to:
  /// **'Впервые с тахографом'**
  String get guideNewbie;

  /// No description provided for @guideNewbieCard.
  ///
  /// In ru, this message translates to:
  /// **'Карта — в тахографе всю смену'**
  String get guideNewbieCard;

  /// No description provided for @guideNewbieCardText.
  ///
  /// In ru, this message translates to:
  /// **'Вставьте карту в начале смены и выньте в конце. Что вы делали без карты — работу, готовность или отдых, — введите вручную при следующей вставке.'**
  String get guideNewbieCardText;

  /// No description provided for @guideNewbieApp.
  ///
  /// In ru, this message translates to:
  /// **'Приложение не заменяет тахограф'**
  String get guideNewbieApp;

  /// No description provided for @guideNewbieAppText.
  ///
  /// In ru, this message translates to:
  /// **'Официальная запись — в тахографе. Переключайте режим и там, и здесь — тогда таймеры совпадут.'**
  String get guideNewbieAppText;

  /// No description provided for @guideNewbieBreak.
  ///
  /// In ru, this message translates to:
  /// **'Перерыв — только отдых'**
  String get guideNewbieBreak;

  /// No description provided for @guideNewbieBreakText.
  ///
  /// In ru, this message translates to:
  /// **'Во время перерыва нельзя водить и работать. Погрузка и разгрузка — другая работа, а не перерыв.'**
  String get guideNewbieBreakText;

  /// No description provided for @guideNewbieRestPlace.
  ///
  /// In ru, this message translates to:
  /// **'Где отдыхать'**
  String get guideNewbieRestPlace;

  /// No description provided for @guideNewbieRestPlaceText.
  ///
  /// In ru, this message translates to:
  /// **'Суточный и сокращённый недельный отдых можно провести в машине, если в ней есть спальное место и она стоит. Полный недельный отдых и компенсацию — только вне машины.'**
  String get guideNewbieRestPlaceText;

  /// No description provided for @guideNewbieCountry.
  ///
  /// In ru, this message translates to:
  /// **'Страны'**
  String get guideNewbieCountry;

  /// No description provided for @guideNewbieCountryText.
  ///
  /// In ru, this message translates to:
  /// **'Страну вводят в тахограф в начале и в конце смены. Границу умный тахограф второго поколения записывает сам, в старых её вводят на первой остановке после границы.'**
  String get guideNewbieCountryText;

  /// No description provided for @guideVanText.
  ///
  /// In ru, this message translates to:
  /// **'Правила те же, что у грузовиков. С {date} они действуют для фургонов тяжелее 2,5 т вместе с прицепом — в международных перевозках грузов и каботаже. В таком фургоне — умный тахограф второго поколения, у водителя — карта.'**
  String guideVanText(String date);

  /// No description provided for @guideVanCheck.
  ///
  /// In ru, this message translates to:
  /// **'Касаются ли правила вашего рейса'**
  String get guideVanCheck;

  /// No description provided for @guideVanTrip.
  ///
  /// In ru, this message translates to:
  /// **'Рейс'**
  String get guideVanTrip;

  /// No description provided for @guideVanTripHint.
  ///
  /// In ru, this message translates to:
  /// **'Каботаж — перевозка внутри другой страны ЕС'**
  String get guideVanTripHint;

  /// No description provided for @guideVanDomestic.
  ///
  /// In ru, this message translates to:
  /// **'Внутри страны'**
  String get guideVanDomestic;

  /// No description provided for @guideVanCrossBorder.
  ///
  /// In ru, this message translates to:
  /// **'За границу или каботаж'**
  String get guideVanCrossBorder;

  /// No description provided for @guideVanCarriage.
  ///
  /// In ru, this message translates to:
  /// **'Перевозка'**
  String get guideVanCarriage;

  /// No description provided for @guideVanHire.
  ///
  /// In ru, this message translates to:
  /// **'По найму'**
  String get guideVanHire;

  /// No description provided for @guideVanOwn.
  ///
  /// In ru, this message translates to:
  /// **'Свой груз'**
  String get guideVanOwn;

  /// No description provided for @guideVanNonCommercial.
  ///
  /// In ru, this message translates to:
  /// **'Некоммерческая'**
  String get guideVanNonCommercial;

  /// No description provided for @guideVanCarriageHint.
  ///
  /// In ru, this message translates to:
  /// **'Свой груз — товар, материалы или инструмент вашей фирмы. Некоммерческая — без оплаты и дохода, не связана с работой'**
  String get guideVanCarriageHint;

  /// No description provided for @guideVanMain.
  ///
  /// In ru, this message translates to:
  /// **'Вождение — ваша основная работа?'**
  String get guideVanMain;

  /// No description provided for @yes.
  ///
  /// In ru, this message translates to:
  /// **'Да'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In ru, this message translates to:
  /// **'Нет'**
  String get no;

  /// No description provided for @guideVanApplies.
  ///
  /// In ru, this message translates to:
  /// **'Правила действуют'**
  String get guideVanApplies;

  /// No description provided for @guideVanNotApply.
  ///
  /// In ru, this message translates to:
  /// **'Правила не действуют'**
  String get guideVanNotApply;

  /// No description provided for @guideVanAppliesText.
  ///
  /// In ru, this message translates to:
  /// **'Нужны тахограф и карта водителя, лимиты — как у грузовика.'**
  String get guideVanAppliesText;

  /// No description provided for @guideVanNotYetText.
  ///
  /// In ru, this message translates to:
  /// **'До {date} фургоны в правила не входили.'**
  String guideVanNotYetText(String date);

  /// No description provided for @guideVanDomesticText.
  ///
  /// In ru, this message translates to:
  /// **'Внутри страны регламент ЕС фургонов не касается. Проверьте правила своей страны.'**
  String get guideVanDomesticText;

  /// No description provided for @guideVanOwnText.
  ///
  /// In ru, this message translates to:
  /// **'Исключение: своя перевозка, и вождение — не основная работа.'**
  String get guideVanOwnText;

  /// No description provided for @guideVanNonCommercialText.
  ///
  /// In ru, this message translates to:
  /// **'Исключение: перевозка без оплаты и дохода, не связанная с работой.'**
  String get guideVanNonCommercialText;

  /// No description provided for @guideVanNotes.
  ///
  /// In ru, this message translates to:
  /// **'Если фургон с прицепом весит больше 3,5 т, правила как у грузовика, и внутри страны тоже. Рейс частично вне ЕС: в Украину, Молдову, Турцию, на Балканы? Уточните у перевозчика — единого толкования нет.'**
  String get guideVanNotes;

  /// No description provided for @guideDisclaimer.
  ///
  /// In ru, this message translates to:
  /// **'TachoGo помогает планировать время, но не заменяет тахограф и не является юридической консультацией. Приложение не связано с органами власти ЕС и стран Европы. Официальный текст правил — Регламент (ЕС) 561/2006 и Соглашение ЕСТР.'**
  String get guideDisclaimer;

  /// Инструкция: заголовок раздела со ссылкой на официальный текст правил
  ///
  /// In ru, this message translates to:
  /// **'Где проверить'**
  String get guideSources;

  /// Инструкция: строка-ссылка на Регламент 561/2006 на EUR-Lex, открывается в браузере
  ///
  /// In ru, this message translates to:
  /// **'Официальный текст Регламента 561/2006'**
  String get guideOfficialText;

  /// No description provided for @moreAbout.
  ///
  /// In ru, this message translates to:
  /// **'О приложении'**
  String get moreAbout;

  /// Строка экрана «О приложении»: тексты лицензий библиотек и шрифтов
  ///
  /// In ru, this message translates to:
  /// **'Лицензии открытого ПО'**
  String get aboutLicenses;

  /// Подпись строки «Лицензии открытого ПО»
  ///
  /// In ru, this message translates to:
  /// **'Библиотеки и шрифты, на которых сделано приложение'**
  String get aboutLicensesHint;

  /// No description provided for @moreDisclaimer.
  ///
  /// In ru, this message translates to:
  /// **'TachoGo помогает планировать время за рулём и отдых, но не заменяет тахограф и не является юридической консультацией. Приложение не связано с органами власти ЕС и стран Европы.'**
  String get moreDisclaimer;

  /// Строка «Ещё»: политика конфиденциальности, открывается в браузере
  ///
  /// In ru, this message translates to:
  /// **'Политика конфиденциальности'**
  String get morePrivacy;

  /// Строка «Ещё»: условия использования, открываются в браузере
  ///
  /// In ru, this message translates to:
  /// **'Условия использования'**
  String get moreTerms;

  /// Плашка, если ссылку нечем открыть: на телефоне нет браузера
  ///
  /// In ru, this message translates to:
  /// **'Не удалось открыть браузер. Адрес страницы: {url}'**
  String linkFailed(String url);

  /// Строка «Ещё» и заголовок шторки: отчёт о проблеме, только в бете
  ///
  /// In ru, this message translates to:
  /// **'Сообщить о проблеме'**
  String get problemTitle;

  /// Подпись строки «Сообщить о проблеме»
  ///
  /// In ru, this message translates to:
  /// **'Бета-версия: отчёт уйдёт разработчикам'**
  String get problemHint;

  /// Шторка перед отправкой: что войдёт в отчёт
  ///
  /// In ru, this message translates to:
  /// **'В отчёт войдут версия приложения, модель телефона, настройки, разрешения, расписание уведомлений и журнал за двое суток. Координат в нём нет. Выберите почту или мессенджер и опишите, что случилось.'**
  String get problemText;

  /// No description provided for @problemSend.
  ///
  /// In ru, this message translates to:
  /// **'Отправить'**
  String get problemSend;

  /// Тема письма с отчётом
  ///
  /// In ru, this message translates to:
  /// **'TachoGo — проблема в бете'**
  String get problemSubject;

  /// Первая строка сообщения с отчётом: водитель пишет ниже
  ///
  /// In ru, this message translates to:
  /// **'Что случилось и когда (опишите своими словами):'**
  String get problemPrompt;

  /// No description provided for @problemFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось открыть отправку. Попробуйте ещё раз.'**
  String get problemFailed;

  /// Строка «Ещё» и заголовок шторки переноса журнала файлом
  ///
  /// In ru, this message translates to:
  /// **'Перенос на другой телефон'**
  String get transferTitle;

  /// Подпись под строкой «Перенос на другой телефон» в «Ещё»
  ///
  /// In ru, this message translates to:
  /// **'Журнал — файлом через мессенджер или почту'**
  String get transferHint;

  /// Шторка переноса: как перенести журнал
  ///
  /// In ru, this message translates to:
  /// **'На старом телефоне сохраните журнал в файл и отправьте себе — в мессенджер, на почту или в облако. На новом откройте этот экран и загрузите файл: журнал, считывания карты и настройки расчёта перенесутся.'**
  String get transferText;

  /// Кнопка: журнал в файл и в системное «Поделиться»
  ///
  /// In ru, this message translates to:
  /// **'Сохранить журнал в файл'**
  String get transferSave;

  /// Кнопка: выбрать файл переноса и загрузить журнал
  ///
  /// In ru, this message translates to:
  /// **'Загрузить журнал из файла'**
  String get transferLoad;

  /// Заголовок подтверждения загрузки журнала из файла
  ///
  /// In ru, this message translates to:
  /// **'Загрузить журнал?'**
  String get transferConfirmTitle;

  /// Подтверждение: за какие дни журнал в файле
  ///
  /// In ru, this message translates to:
  /// **'В файле — журнал с {from} по {to}.'**
  String transferConfirmRange(String from, String to);

  /// Подтверждение, если на телефоне уже есть журнал
  ///
  /// In ru, this message translates to:
  /// **'Журнал на этом телефоне заменится журналом из файла.'**
  String get transferConfirmReplace;

  /// Кнопка подтверждения загрузки
  ///
  /// In ru, this message translates to:
  /// **'Загрузить'**
  String get transferConfirm;

  /// Сообщение: журнал из файла загружен
  ///
  /// In ru, this message translates to:
  /// **'Журнал загружен'**
  String get transferDone;

  /// Сообщение: в файле переноса пустой журнал
  ///
  /// In ru, this message translates to:
  /// **'В файле нет записей журнала'**
  String get transferEmpty;

  /// Ошибка: выбран не файл переноса
  ///
  /// In ru, this message translates to:
  /// **'Это не файл журнала TachoGo — выберите файл tachogo-journal'**
  String get transferNotBackup;

  /// Ошибка: файл из более новой версии приложения
  ///
  /// In ru, this message translates to:
  /// **'Файл сохранён в более новой версии TachoGo — обновите приложение'**
  String get transferNewer;

  /// Ошибка: файл переноса повреждён
  ///
  /// In ru, this message translates to:
  /// **'Файл журнала повреждён — сохраните его на старом телефоне заново'**
  String get transferDamaged;

  /// Ошибка загрузки, журнал не изменён
  ///
  /// In ru, this message translates to:
  /// **'Журнал не загрузился. На телефоне всё осталось как было'**
  String get transferFailed;

  /// Ошибка сохранения файла переноса
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить файл. Попробуйте ещё раз.'**
  String get transferSaveFailed;

  /// No description provided for @rowCompensation.
  ///
  /// In ru, this message translates to:
  /// **'Компенсация'**
  String get rowCompensation;

  /// No description provided for @compensationAttach.
  ///
  /// In ru, this message translates to:
  /// **'присоединить к отдыху от 9 ч'**
  String get compensationAttach;

  /// Главная, компенсация: «отдыхать до Сб 14:30»
  ///
  /// In ru, this message translates to:
  /// **'отдыхать до {time}'**
  String compensationRestUntil(String time);

  /// No description provided for @compensationTooLate.
  ///
  /// In ru, this message translates to:
  /// **'к сроку не успеть'**
  String get compensationTooLate;

  /// No description provided for @compensationTakenHere.
  ///
  /// In ru, this message translates to:
  /// **'присоединена к этому отдыху'**
  String get compensationTakenHere;

  /// No description provided for @chipCompensationDone.
  ///
  /// In ru, this message translates to:
  /// **'погашена'**
  String get chipCompensationDone;

  /// No description provided for @chipCompensationSoon.
  ///
  /// In ru, this message translates to:
  /// **'скоро срок'**
  String get chipCompensationSoon;

  /// No description provided for @chipCompensationOverdue.
  ///
  /// In ru, this message translates to:
  /// **'просрочена'**
  String get chipCompensationOverdue;

  /// Журнал: «долг 5:00»
  ///
  /// In ru, this message translates to:
  /// **'долг {time}'**
  String compensationDebt(String time);

  /// Журнал: «погашен 12.10»
  ///
  /// In ru, this message translates to:
  /// **'погашен {date}'**
  String compensationRepaidOn(String date);

  /// Журнал: «присоединить до 12.10»
  ///
  /// In ru, this message translates to:
  /// **'присоединить до {date}'**
  String compensationAttachBy(String date);

  /// Журнал, отдых с присоединённым долгом: «компенсация 5:00»
  ///
  /// In ru, this message translates to:
  /// **'компенсация {time}'**
  String compensationTakenValue(String time);

  /// No description provided for @notifyCompensationTakenTitle.
  ///
  /// In ru, this message translates to:
  /// **'Компенсация взята'**
  String get notifyCompensationTakenTitle;

  /// Уведомление: отдых погасил долг компенсации
  ///
  /// In ru, this message translates to:
  /// **'Долг {time} за сокращённый недельный отдых погашен.'**
  String notifyCompensationTakenText(String time);

  /// Экран и строка «Запреты движения»
  ///
  /// In ru, this message translates to:
  /// **'Запреты движения'**
  String get bansTitle;

  /// Подпись строки «Запреты движения» в «Ещё»
  ///
  /// In ru, this message translates to:
  /// **'Где и когда грузовику нельзя ехать'**
  String get bansHint;

  /// Подпись под заголовком экранов запретов: правила показаны для грузовика больше 12 т
  ///
  /// In ru, this message translates to:
  /// **'Для грузовиков больше 12 т'**
  String get bansForTrucks;

  /// Описание карты для экранного диктора
  ///
  /// In ru, this message translates to:
  /// **'Карта запретов движения в Европе'**
  String get bansMapLabel;

  /// Легенда карты: идёт запрет
  ///
  /// In ru, this message translates to:
  /// **'Запрет сейчас'**
  String get bansLegendActive;

  /// Легенда карты: запрет начнётся скоро
  ///
  /// In ru, this message translates to:
  /// **'Скоро запрет'**
  String get bansLegendSoon;

  /// Легенда карты: запрет на части дорог, в части регионов или не для всех машин
  ///
  /// In ru, this message translates to:
  /// **'Частично'**
  String get bansLegendPartial;

  /// Легенда карты: запрета нет
  ///
  /// In ru, this message translates to:
  /// **'Можно ехать'**
  String get bansLegendClear;

  /// Легенда карты: запреты только на отдельных дорогах
  ///
  /// In ru, this message translates to:
  /// **'Отдельные дороги'**
  String get bansLegendRoads;

  /// Легенда карты: данных о стране нет
  ///
  /// In ru, this message translates to:
  /// **'Нет данных'**
  String get bansLegendNoData;

  /// Запрет идёт до времени (местное время страны, «вс 22:00»)
  ///
  /// In ru, this message translates to:
  /// **'Запрет до {time}'**
  String bansActiveUntil(String time);

  /// Запрет начнётся во время
  ///
  /// In ru, this message translates to:
  /// **'Запрет с {time}'**
  String bansSoonFrom(String time);

  /// Запрета нет до начала следующего
  ///
  /// In ru, this message translates to:
  /// **'Можно ехать до {time}'**
  String bansClearUntil(String time);

  /// Запретов в ближайшие 7 дней нет
  ///
  /// In ru, this message translates to:
  /// **'Запретов в ближайшую неделю нет'**
  String get bansClearWeek;

  /// Частичный запрет идёт до времени
  ///
  /// In ru, this message translates to:
  /// **'Частичный запрет до {time}'**
  String bansPartialUntil(String time);

  /// Страна: запреты только на отдельных дорогах
  ///
  /// In ru, this message translates to:
  /// **'Запреты на отдельных дорогах'**
  String get bansSomeRoads;

  /// Страна: общих запретов нет
  ///
  /// In ru, this message translates to:
  /// **'Общих запретов нет'**
  String get bansNone;

  /// Экран страны: раздел «Сейчас»
  ///
  /// In ru, this message translates to:
  /// **'Сейчас'**
  String get bansNowTitle;

  /// Экран страны: раздел правил
  ///
  /// In ru, this message translates to:
  /// **'Правила'**
  String get bansRules;

  /// Экран страны: ближайшие запреты на две недели
  ///
  /// In ru, this message translates to:
  /// **'Ближайшие запреты'**
  String get bansUpcoming;

  /// Экран страны: впереди запретов нет
  ///
  /// In ru, this message translates to:
  /// **'В ближайшие две недели запретов нет'**
  String get bansNoUpcoming;

  /// Экран страны: ссылки на источники
  ///
  /// In ru, this message translates to:
  /// **'Где проверить'**
  String get bansSources;

  /// Запреты движения: когда приложение последний раз удачно проверило сайт с правилами — дата и время телефона
  ///
  /// In ru, this message translates to:
  /// **'Правила обновлены {date} в {time}, проверяются раз в сутки.'**
  String bansUpdated(String date, String time);

  /// Запреты движения: сайт ещё ни разу не проверен (нет сети с установки) — дата встроенных правил
  ///
  /// In ru, this message translates to:
  /// **'Правила от {date}: обновятся, когда появится интернет.'**
  String bansNotUpdated(String date);

  /// Экран страны: время запретов — местное время страны, а не телефона
  ///
  /// In ru, this message translates to:
  /// **'Время — местное время страны.'**
  String get bansLocalTime;

  /// Экран страны: данные расходятся, проверить
  ///
  /// In ru, this message translates to:
  /// **'Источники расходятся — перед рейсом сверьтесь с официальным.'**
  String get bansNeedsCheck;

  /// Экраны запретов: справка, не официальный источник
  ///
  /// In ru, this message translates to:
  /// **'Это справка, не официальный источник: бывают исключения (скоропортящиеся грузы, разрешения) и местные запреты. Маршрут сверяйте с источником страны.'**
  String get bansDisclaimer;

  /// Запрет позже известного календаря страны
  ///
  /// In ru, this message translates to:
  /// **'Предварительно: календарь страны на этот год ещё не известен'**
  String get bansProvisional;

  /// Откуда запрет: weekend — выходные, holiday — праздник, holidayEve — канун праздника, summer — летний, night — ночной, other — день годового календаря страны
  ///
  /// In ru, this message translates to:
  /// **'{kind, select, weekend{Выходные} holiday{Праздник} holidayEve{Канун праздника} summer{Летний запрет} night{Ночной запрет} other{По календарю страны}}'**
  String bansKind(String kind);

  /// Где действует запрет: allRoads, mainRoads, someRoads, someRegions, other — не для всех машин
  ///
  /// In ru, this message translates to:
  /// **'{scope, select, allRoads{все дороги} mainRoads{магистрали и главные дороги} someRoads{отдельные дороги} someRegions{часть регионов} other{не для всех машин}}'**
  String bansScope(String scope);

  /// Порог массы правила: «больше 7,5 т»
  ///
  /// In ru, this message translates to:
  /// **'больше {tonnes} т'**
  String bansOver(String tonnes);

  /// Правило: праздники страны
  ///
  /// In ru, this message translates to:
  /// **'Праздники'**
  String get bansRuleHolidays;

  /// Правило: каждую ночь
  ///
  /// In ru, this message translates to:
  /// **'Каждую ночь'**
  String get bansRuleNights;

  /// Правило: дни годового календаря страны
  ///
  /// In ru, this message translates to:
  /// **'Дни календаря {year}'**
  String bansRuleCalendar(String year);

  /// Правило: часть года «с 1.07 по 31.08»
  ///
  /// In ru, this message translates to:
  /// **'с {from} по {to}'**
  String bansSeason(String from, String to);

  /// Правило: с вечера накануне праздника до вечера праздника
  ///
  /// In ru, this message translates to:
  /// **'накануне {from} – {to}'**
  String bansSpanEve(String from, String to);

  /// Страна с запретами на отдельных дорогах
  ///
  /// In ru, this message translates to:
  /// **'Время запретов зависит от дороги и меняется каждый год — смотрите источник страны.'**
  String get bansRoadsText;

  /// Страна без общих запретов
  ///
  /// In ru, this message translates to:
  /// **'Общих запретов для грузовиков нет. Ограничения бывают для опасных грузов и на отдельных участках.'**
  String get bansNoneText;

  /// Экран запретов: список стран
  ///
  /// In ru, this message translates to:
  /// **'Страны'**
  String get bansCountries;

  /// Список стран: страна текущей смены
  ///
  /// In ru, this message translates to:
  /// **'Вы здесь'**
  String get bansCurrentCountry;

  /// Настройка: страна, где зарегистрирована фирма (ст. 8(6))
  ///
  /// In ru, this message translates to:
  /// **'Страна фирмы'**
  String get settingsBaseCountry;

  /// Подпись под «Страна фирмы» в настройках и онбординге
  ///
  /// In ru, this message translates to:
  /// **'Где зарегистрирована фирма: два сокращённых недельных отдыха подряд в ней брать нельзя'**
  String get settingsBaseCountryHint;

  /// Значение строки «Страна фирмы», пока страна не выбрана
  ///
  /// In ru, this message translates to:
  /// **'Не выбрана'**
  String get baseCountryNotSet;

  /// Карточка на главной, пока страна фирмы не выбрана
  ///
  /// In ru, this message translates to:
  /// **'Укажите страну фирмы'**
  String get baseCountryCardTitle;

  /// Текст карточки «Укажите страну фирмы» на главной
  ///
  /// In ru, this message translates to:
  /// **'Без неё не проверить, можно ли два сокращённых недельных отдыха подряд, и не посчитать рабочие дни'**
  String get baseCountryCardText;

  /// Онбординг, шаг настройки: «Далее» ждёт страну фирмы
  ///
  /// In ru, this message translates to:
  /// **'Выберите страну фирмы, чтобы продолжить'**
  String get onbBaseCountryRequired;

  /// Сокращённый недельный недоступен: второй подряд был бы в стране фирмы (ст. 8(6))
  ///
  /// In ru, this message translates to:
  /// **'в стране фирмы — нужен полный'**
  String get weeklyReducedNoBase;

  /// Экран и строка в «Ещё»: подсчёт рабочих дней для зарплаты (Premium)
  ///
  /// In ru, this message translates to:
  /// **'Рабочие дни'**
  String get workDaysTitle;

  /// Подпись строки «Рабочие дни» в «Ещё»
  ///
  /// In ru, this message translates to:
  /// **'Рабочие дни и выходные — в стране фирмы и за границей'**
  String get workDaysHint;

  /// Подпись под числом рабочих дней за месяц: «18 рабочих дней» — число стоит отдельно
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{рабочий день} few{рабочих дня} many{рабочих дней} other{рабочего дня}}'**
  String workDaysCount(int count);

  /// Для экранного диктора: день календаря с работой — за границей или в стране фирмы (закрашен)
  ///
  /// In ru, this message translates to:
  /// **'Рабочий день'**
  String get workDaysWorking;

  /// Строка итога: выходные за месяц — весь день без работы, хотя бы часть дня вне страны фирмы
  ///
  /// In ru, this message translates to:
  /// **'Выходные за границей'**
  String get workDaysWeekendsAbroad;

  /// Подпись строки «Выходные за границей»
  ///
  /// In ru, this message translates to:
  /// **'Без работы, хотя бы часть дня за границей'**
  String get workDaysWeekendsAbroadHint;

  /// Для экранного диктора: день календаря — выходной вне страны фирмы
  ///
  /// In ru, this message translates to:
  /// **'Выходной за границей'**
  String get workDaysWeekendAbroad;

  /// Строка итога: выходные за месяц — весь день без работы в стране фирмы
  ///
  /// In ru, this message translates to:
  /// **'Выходные в стране фирмы'**
  String get workDaysWeekendsHome;

  /// Подпись строки «Выходные в стране фирмы»
  ///
  /// In ru, this message translates to:
  /// **'Без работы, весь день в стране фирмы'**
  String get workDaysWeekendsHomeHint;

  /// Для экранного диктора: день календаря — выходной в стране фирмы (зелёное кольцо)
  ///
  /// In ru, this message translates to:
  /// **'Выходной в стране фирмы'**
  String get workDaysWeekendHome;

  /// Для экранного диктора: день календаря до начала журнала или ещё не наступил
  ///
  /// In ru, this message translates to:
  /// **'Нет данных'**
  String get workDaysNoData;

  /// Кнопка «‹» у месяца — для экранного диктора
  ///
  /// In ru, this message translates to:
  /// **'Предыдущий месяц'**
  String get workDaysPrevMonth;

  /// Кнопка «›» у месяца — для экранного диктора
  ///
  /// In ru, this message translates to:
  /// **'Следующий месяц'**
  String get workDaysNextMonth;

  /// Экран «Рабочие дни» без страны фирмы
  ///
  /// In ru, this message translates to:
  /// **'Укажите страну фирмы: без неё дни не посчитать.'**
  String get workDaysNoBase;

  /// Пояснение правила под календарём рабочих дней
  ///
  /// In ru, this message translates to:
  /// **'Рабочий день — когда было вождение или другая работа, а за границей ещё и готовность. Остальные дни — выходные. Страны берём из смен на главной. Закрашены рабочие дни, серые — нет данных.'**
  String get workDaysRule;

  /// Экран и строка в «Ещё»: нарушения водителя за 56 дней с его пояснениями
  ///
  /// In ru, this message translates to:
  /// **'Нарушения'**
  String get violationsTitle;

  /// Подпись строки «Нарушения» в «Ещё»
  ///
  /// In ru, this message translates to:
  /// **'За 56 дней, с вашими пояснениями'**
  String get violationsHint;

  /// Подпись под числом нарушений за период проверки: «3 нарушения за 56 дней» — число стоит отдельно
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{нарушение за 56 дней} few{нарушения за 56 дней} many{нарушений за 56 дней} other{нарушения за 56 дней}}'**
  String violationsCount(int count);

  /// Строка итога: период, за который водитель предъявляет записи при проверке; справа — даты «17.09 – 11.11»
  ///
  /// In ru, this message translates to:
  /// **'Период проверки'**
  String get violationsPeriod;

  /// Строка итога: сколько нарушений без пояснения водителя; справа — число
  ///
  /// In ru, this message translates to:
  /// **'Без пояснения'**
  String get violationsUnexplained;

  /// Экран «Нарушения»: за период проверки нарушений нет
  ///
  /// In ru, this message translates to:
  /// **'За 56 дней нарушений нет'**
  String get violationsEmpty;

  /// Пояснение под «За 56 дней нарушений нет»
  ///
  /// In ru, this message translates to:
  /// **'Нарушения из журнала появятся здесь сами.'**
  String get violationsEmptyText;

  /// Пояснение под списком нарушений: почему 56 дней, зачем пояснение и что список — не официальная запись
  ///
  /// In ru, this message translates to:
  /// **'При проверке на дороге смотрят записи за 56 дней — столько нарушение и остаётся в списке. Добавьте пояснение, пока помните причину: пробка, нет места на стоянке, задержали на погрузке. Это памятка для вас: инспектор смотрит тахограф, а официально причину пишут от руки на распечатке.'**
  String get violationsRule;

  /// Под нарушением: сколько суток оно ещё входит в 56 дней проверки, считая сегодняшние
  ///
  /// In ru, this message translates to:
  /// **'{days, plural, one{Ещё {days} день в периоде проверки} few{Ещё {days} дня в периоде проверки} many{Ещё {days} дней в периоде проверки} other{Ещё {days} дня в периоде проверки}}'**
  String violationsDaysLeft(int days);

  /// Чип у нарушения, которое ещё не устранено: идёт сейчас
  ///
  /// In ru, this message translates to:
  /// **'сейчас'**
  String get violationsActive;

  /// Под нарушением: наибольшее превышение лимита вождения или рабочего дня, «Превышение 0:35»
  ///
  /// In ru, this message translates to:
  /// **'Превышение {time}'**
  String violationsOver(String time);

  /// Под нарушением «Недельный отдых просрочен»: на сколько позже срока 144 ч отдых начат
  ///
  /// In ru, this message translates to:
  /// **'Опоздание {time}'**
  String violationsLate(String time);

  /// Под нарушением: сколько отдыха не хватило — до полного недельного 45 ч или не взятой компенсации
  ///
  /// In ru, this message translates to:
  /// **'Не хватило отдыха: {time}'**
  String violationsShort(String time);

  /// Чип у нарушения, к которому водитель не записал пояснение
  ///
  /// In ru, this message translates to:
  /// **'без пояснения'**
  String get violationsNoNote;

  /// Кнопка под нарушением без пояснения — открывает шторку с полем
  ///
  /// In ru, this message translates to:
  /// **'Добавить пояснение'**
  String get violationsNoteAdd;

  /// Заголовок шторки с пояснением водителя к нарушению
  ///
  /// In ru, this message translates to:
  /// **'Пояснение к нарушению'**
  String get violationsNoteTitle;

  /// Подсказка в поле пояснения к нарушению
  ///
  /// In ru, this message translates to:
  /// **'Например: пробка, не было места на стоянке'**
  String get violationsNoteHint;

  /// Подпись над текстом пояснения водителя под нарушением
  ///
  /// In ru, this message translates to:
  /// **'Пояснение'**
  String get violationsNote;

  /// Заголовок экрана и строка в «Ещё»: подключение к тахографу по Bluetooth
  ///
  /// In ru, this message translates to:
  /// **'Тахограф по Bluetooth'**
  String get tachoTitle;

  /// Подпись строки в «Ещё» (только в бете)
  ///
  /// In ru, this message translates to:
  /// **'Бета: режим и время прямо с тахографа'**
  String get tachoHint;

  /// Подзаголовок экрана: функция в бете, приложение только читает
  ///
  /// In ru, this message translates to:
  /// **'Бета · только чтение'**
  String get tachoBeta;

  /// Вступление на экране до подключения
  ///
  /// In ru, this message translates to:
  /// **'Приложение читает режим и время с тахографа Smart 2 (VDO DTCO 4.1a и новее). Ничего не сохраняет и ничего не меняет в тахографе.'**
  String get tachoLead;

  /// Шаг 1 подключения
  ///
  /// In ru, this message translates to:
  /// **'Вставьте карту водителя в тахограф.'**
  String get tachoStepCard;

  /// Шаг 2: разрешить в меню тахографа передачу данных ITS — без этого Bluetooth тахографа выключен
  ///
  /// In ru, this message translates to:
  /// **'В меню тахографа разрешите передачу данных ITS: без этого Bluetooth тахографа не включится.'**
  String get tachoStepConsent;

  /// Шаг 3: на тахографе открыть Bluetooth → сопряжение, затем выбрать тахограф в настройках Bluetooth телефона и подтвердить одинаковые 6 цифр
  ///
  /// In ru, this message translates to:
  /// **'На тахографе откройте Bluetooth → сопряжение. Затем в настройках Bluetooth телефона выберите тахограф и подтвердите одинаковые 6 цифр на телефоне и на тахографе.'**
  String get tachoStepPair;

  /// Кнопка: начать поиск тахографа
  ///
  /// In ru, this message translates to:
  /// **'Найти тахограф'**
  String get tachoFind;

  /// Идёт поиск, тахограф ещё не найден
  ///
  /// In ru, this message translates to:
  /// **'Ищем тахограф рядом…'**
  String get tachoSearching;

  /// Подсказка, если тахографа нет в списке
  ///
  /// In ru, this message translates to:
  /// **'Тахографа нет в списке? Откройте на тахографе меню Bluetooth и начните подключение.'**
  String get tachoSearchHint;

  /// Переключатель: показать все устройства Bluetooth, а не только тахографы
  ///
  /// In ru, this message translates to:
  /// **'Все устройства Bluetooth'**
  String get tachoShowAll;

  /// Устройство Bluetooth без имени
  ///
  /// In ru, this message translates to:
  /// **'Без имени'**
  String get tachoUnnamed;

  /// Кнопка: остановить поиск
  ///
  /// In ru, this message translates to:
  /// **'Остановить'**
  String get tachoStop;

  /// Идёт подключение к устройству {name}
  ///
  /// In ru, this message translates to:
  /// **'Подключаемся к {name}…'**
  String tachoConnecting(String name);

  /// Подсказка во время подключения: проверить и подтвердить 6 цифр
  ///
  /// In ru, this message translates to:
  /// **'Появились 6 цифр? Проверьте, что на телефоне и тахографе они одинаковые, и подтвердите на обоих.'**
  String get tachoPairHint;

  /// Подключено, первые данные ещё не пришли
  ///
  /// In ru, this message translates to:
  /// **'Ждём данные с тахографа…'**
  String get tachoWaiting;

  /// Плашка: тахограф не даёт данные водителя без согласия ITS в его меню
  ///
  /// In ru, this message translates to:
  /// **'Тахограф не отдаёт данные водителя. Включите в его меню передачу данных (ITS).'**
  String get tachoNoConsent;

  /// Подключено, но данных водителя пока нет
  ///
  /// In ru, this message translates to:
  /// **'Тахограф пока не прислал данные водителя.'**
  String get tachoNoDriverData;

  /// Чип: машина едет (по тахографу)
  ///
  /// In ru, this message translates to:
  /// **'едет'**
  String get tachoMoving;

  /// Чип: машина стоит (по тахографу)
  ///
  /// In ru, this message translates to:
  /// **'стоит'**
  String get tachoStanding;

  /// Тахограф не сообщил режим водителя
  ///
  /// In ru, this message translates to:
  /// **'Режим неизвестен'**
  String get tachoModeUnknown;

  /// Строка: режим второго водителя (экипаж)
  ///
  /// In ru, this message translates to:
  /// **'Второй водитель'**
  String get tachoCoDriver;

  /// Строка: сколько идёт текущий режим
  ///
  /// In ru, this message translates to:
  /// **'Режим идёт'**
  String get tachoCurrentActivity;

  /// Заголовок раздела: сколько осталось до отдыха и вождения
  ///
  /// In ru, this message translates to:
  /// **'Осталось'**
  String get tachoLeftSection;

  /// Строка: время до суточного отдыха (по тахографу)
  ///
  /// In ru, this message translates to:
  /// **'До суточного отдыха'**
  String get tachoUntilDailyRest;

  /// Строка: время до недельного отдыха (по тахографу)
  ///
  /// In ru, this message translates to:
  /// **'До недельного отдыха'**
  String get tachoUntilWeeklyRest;

  /// Строка: сколько ещё можно вести в этой смене (по тахографу)
  ///
  /// In ru, this message translates to:
  /// **'Вождения в смене'**
  String get tachoShiftLeft;

  /// Строка: сколько ещё можно вести на этой неделе (по тахографу)
  ///
  /// In ru, this message translates to:
  /// **'Вождения на неделе'**
  String get tachoWeekLeft;

  /// Подпись под цифрами тахографа: откуда цифры и что режим журнала переключается по тахографу
  ///
  /// In ru, this message translates to:
  /// **'Цифры — с тахографа, обновляются каждые несколько секунд. Пока связь есть, режим в журнале TachoGo переключается по тахографу.'**
  String get tachoNote;

  /// Кнопка: отключиться от тахографа
  ///
  /// In ru, this message translates to:
  /// **'Отключить'**
  String get tachoDisconnect;

  /// Нет разрешения на доступ к устройствам поблизости (Bluetooth)
  ///
  /// In ru, this message translates to:
  /// **'Разрешите доступ к устройствам поблизости: без него телефон не найдёт тахограф.'**
  String get tachoNoPermission;

  /// Кнопка: дать разрешение
  ///
  /// In ru, this message translates to:
  /// **'Разрешить'**
  String get tachoAllow;

  /// Bluetooth на телефоне выключен
  ///
  /// In ru, this message translates to:
  /// **'Bluetooth на телефоне выключен.'**
  String get tachoBluetoothOff;

  /// Кнопка: включить Bluetooth в настройках телефона
  ///
  /// In ru, this message translates to:
  /// **'Включить Bluetooth'**
  String get tachoTurnOn;

  /// Старый Android: поиск Bluetooth работает только с включённой геолокацией
  ///
  /// In ru, this message translates to:
  /// **'На этом телефоне поиск Bluetooth работает только с включённой геолокацией.'**
  String get tachoLocationOff;

  /// Телефон без Bluetooth LE
  ///
  /// In ru, this message translates to:
  /// **'Этот телефон не поддерживает Bluetooth LE: подключиться к тахографу не получится.'**
  String get tachoUnsupported;

  /// Кнопка: попробовать подключиться снова
  ///
  /// In ru, this message translates to:
  /// **'Попробовать снова'**
  String get tachoRetry;

  /// Ошибка: поиск Bluetooth не запустился
  ///
  /// In ru, this message translates to:
  /// **'Поиск не запустился.'**
  String get tachoFailScan;

  /// Ошибка: устройство не подключилось, не ответило или это не тахограф Smart 2 (VDO DTCO 4.1a и новее, Stoneridge SE5000) — одно сообщение на все такие случаи
  ///
  /// In ru, this message translates to:
  /// **'Это устройство не поддерживается.'**
  String get tachoFailUnsupported;

  /// Ошибка: связь с тахографом оборвалась
  ///
  /// In ru, this message translates to:
  /// **'Связь с тахографом оборвалась.'**
  String get tachoFailLost;

  /// Заголовок раздела с журналом обмена на экране тахографа: виден только в сборке для разработчика
  ///
  /// In ru, this message translates to:
  /// **'Журнал обмена · сборка разработчика'**
  String get tachoLogTitle;

  /// Журнал обмена пока пуст
  ///
  /// In ru, this message translates to:
  /// **'Пока пусто: начните поиск тахографа.'**
  String get tachoLogEmpty;

  /// Кнопка: скопировать журнал обмена с тахографом
  ///
  /// In ru, this message translates to:
  /// **'Скопировать журнал'**
  String get tachoLogCopy;

  /// Сообщение: журнал обмена скопирован, его можно вставить в сообщение
  ///
  /// In ru, this message translates to:
  /// **'Журнал скопирован — вставьте его в сообщение.'**
  String get tachoLogCopied;

  /// Ошибка: сопряжение не завершилось; как сопрячь заново и не повторять подряд
  ///
  /// In ru, this message translates to:
  /// **'Сопряжение не завершилось. В настройках Bluetooth телефона удалите тахограф, на тахографе снова откройте Bluetooth → сопряжение и выберите тахограф на телефоне. Не повторяйте подряд: не вышло — подождите несколько минут.'**
  String get tachoFailPairing;

  /// Шаг 4: когда на тахографе появился значок Bluetooth, нажать кнопку «Найти тахограф» и выбрать его
  ///
  /// In ru, this message translates to:
  /// **'Когда на экране тахографа появится значок Bluetooth, нажмите кнопку ниже и выберите тахограф.'**
  String get tachoStepConnect;

  /// Ошибка: телефон ещё не сопряжён с тахографом; как сопрячь в настройках Bluetooth и вернуться
  ///
  /// In ru, this message translates to:
  /// **'Телефон ещё не сопряжён с тахографом. На тахографе откройте Bluetooth → сопряжение, затем в настройках Bluetooth телефона выберите тахограф и подтвердите 6 цифр на обоих. Потом вернитесь сюда.'**
  String get tachoFailNotBonded;

  /// Кнопка: открыть настройки Bluetooth телефона, чтобы сопрячь тахограф
  ///
  /// In ru, this message translates to:
  /// **'Настройки Bluetooth'**
  String get tachoOpenBluetooth;

  /// Плашка на главной, пока подключён тахограф: режим журнала берётся с тахографа
  ///
  /// In ru, this message translates to:
  /// **'Режим — с тахографа'**
  String get tachoLinkTitle;

  /// Подпись плашки: имя тахографа; режим меняют на тахографе, приложение переключится само
  ///
  /// In ru, this message translates to:
  /// **'{name}: меняйте режим на тахографе — приложение переключится само.'**
  String tachoLinkHint(String name);

  /// Кнопка пробы в сборке разработчика: считать карту водителя через тахограф
  ///
  /// In ru, this message translates to:
  /// **'Считать карту'**
  String get tachoCardRead;

  /// Шторка перед считыванием карты: заголовок
  ///
  /// In ru, this message translates to:
  /// **'Считать карту через тахограф?'**
  String get tachoCardConfirmTitle;

  /// Шторка перед считыванием: тахограф сам отметит считывание на карте, и его напоминание о 28 днях начнётся заново
  ///
  /// In ru, this message translates to:
  /// **'Тахограф отметит на карте, что её считали сегодня, и начнёт заново считать 28 дней до напоминания о считывании.'**
  String get tachoCardConfirmText;

  /// Ход считывания карты: сколько килобайт пришло
  ///
  /// In ru, this message translates to:
  /// **'Считываем карту… {kb} КБ'**
  String tachoCardReading(int kb);

  /// Подсказка во время считывания карты
  ///
  /// In ru, this message translates to:
  /// **'Не вынимайте карту и не трогайте тахограф, пока идёт считывание.'**
  String get tachoCardKeep;

  /// Карта считана: размер файла в килобайтах
  ///
  /// In ru, this message translates to:
  /// **'Карта считана: {kb} КБ.'**
  String tachoCardDone(int kb);

  /// Считать карту сейчас нельзя: условия
  ///
  /// In ru, this message translates to:
  /// **'Считать карту можно только на стоянке, когда в тахографе одна карта водителя, и не около 00:00 и 12:00 UTC.'**
  String get tachoCardNotNow;

  /// Считать карту не удалось
  ///
  /// In ru, this message translates to:
  /// **'Считать не удалось. Тахограф мог уже отметить считывание на карте — повторите позже.'**
  String get tachoCardFailed;

  /// Строка в панели журнала сборки разработчика: отправить последний считанный файл карты (.DDD) через «Поделиться»
  ///
  /// In ru, this message translates to:
  /// **'Поделиться файлом карты'**
  String get tachoCardShare;

  /// Строка в панели журнала сборки разработчика: открыть сверку последнего файла карты с журналом
  ///
  /// In ru, this message translates to:
  /// **'Сверить с журналом'**
  String get tachoReconcile;

  /// Заголовок экрана сверки карты с журналом
  ///
  /// In ru, this message translates to:
  /// **'Сверка с картой'**
  String get tachoReconcileTitle;

  /// Итог сверки: сколько суток сверено, сколько совпало и сколько с расхождениями
  ///
  /// In ru, this message translates to:
  /// **'Суток: {days} · совпадает: {same} · с расхождениями: {diff}'**
  String tachoReconcileSummary(int days, int same, int diff);

  /// Подпись полосы карты на экране сверки
  ///
  /// In ru, this message translates to:
  /// **'Карта'**
  String get tachoReconcileCard;

  /// Сутки на экране сверки: карта и журнал совпадают
  ///
  /// In ru, this message translates to:
  /// **'совпадает'**
  String get tachoReconcileSame;

  /// Сутки на экране сверки: на сколько расходятся карта и журнал (часы:минуты)
  ///
  /// In ru, this message translates to:
  /// **'расходится на {time}'**
  String tachoReconcileDiff(String time);

  /// Экран сверки: за дни карты в журнале нет записей
  ///
  /// In ru, this message translates to:
  /// **'В журнале TachoGo нет записей за дни, которые есть на карте.'**
  String get tachoReconcileEmpty;

  /// Экран сверки: файл карты не удалось прочитать
  ///
  /// In ru, this message translates to:
  /// **'Файл карты не прочитан.'**
  String get tachoReconcileError;

  /// Кнопка на экране сверки: перенести данные карты в журнал
  ///
  /// In ru, this message translates to:
  /// **'Перенести в журнал'**
  String get tachoImport;

  /// Шторка перед переносом карты в журнал: заголовок
  ///
  /// In ru, this message translates to:
  /// **'Перенести данные карты в журнал?'**
  String get tachoImportTitle;

  /// Шторка перед переносом: чья карта, за какие даты журнал заменится картой, пробелы и возврат
  ///
  /// In ru, this message translates to:
  /// **'{holder}. Записи TachoGo с {from} по {until} заменятся данными карты. Где карта не знает режима, останутся записи журнала, а где пусто — отдых. Старые записи сохранятся: их можно вернуть.'**
  String tachoImportText(String holder, String from, String until);

  /// Чья карта в шторке переноса: фамилия с инициалом и последние 4 знака номера карты
  ///
  /// In ru, this message translates to:
  /// **'{name}, карта …{number}'**
  String tachoImportHolder(String name, String number);

  /// Шторка переноса: в файле нет данных о владельце карты
  ///
  /// In ru, this message translates to:
  /// **'Карта без данных о владельце'**
  String get tachoImportUnknownHolder;

  /// Данные карты перенесены в журнал
  ///
  /// In ru, this message translates to:
  /// **'Данные карты перенесены в журнал.'**
  String get tachoImportDone;

  /// Кнопка: вернуть журнал, каким он был до переноса карты
  ///
  /// In ru, this message translates to:
  /// **'Вернуть как было'**
  String get tachoImportUndo;

  /// Журнал возвращён, каким был до переноса карты
  ///
  /// In ru, this message translates to:
  /// **'Журнал возвращён, каким был.'**
  String get tachoImportUndone;

  /// Перенос отклонён: карта другого водителя, журнал привязан к другой карте
  ///
  /// In ru, this message translates to:
  /// **'Это карта другого водителя: журнал привязан к другой карте. Сверку смотреть можно, перенести — нет.'**
  String get tachoImportForeign;

  /// Пояснение под итогом сверки: карта главнее журнала; «Перенести в журнал» заменит записи данными карты — только за последние 56 дней карты (решение владельца 11.12.2026)
  ///
  /// In ru, this message translates to:
  /// **'Карта главнее журнала: её видит инспектор. «Перенести в журнал» заменит записи TachoGo данными карты за последние 56 дней.'**
  String get tachoReconcileImportNote;

  /// Заголовок раздела (заглавными) над переключателем производителя тахографа (VDO / Stoneridge) на первом экране
  ///
  /// In ru, this message translates to:
  /// **'Ваш тахограф'**
  String get tachoMakerTitle;

  /// Шаг 2 для Stoneridge SE5000: разрешить передачу личных данных (вопрос при вставке карты или меню «Согласие водителя»)
  ///
  /// In ru, this message translates to:
  /// **'Когда тахограф спросит, можно ли передавать личные данные, ответьте «да». Ответили «нет» — меню: Настройки → Согласие водителя.'**
  String get tachoSeStepConsent;

  /// Шаг 3 для Stoneridge SE5000: включить Bluetooth в меню тахографа
  ///
  /// In ru, this message translates to:
  /// **'В меню тахографа включите Bluetooth: Настройки → Bluetooth → Включить Bluetooth.'**
  String get tachoSeStepBluetooth;

  /// Шаг 4 для Stoneridge SE5000: «Сопрячь новое устройство» (окно 5 минут), выбрать SE5000-… в настройках Bluetooth телефона и подтвердить
  ///
  /// In ru, this message translates to:
  /// **'Там же выберите «Сопрячь новое устройство»: на сопряжение 5 минут. В настройках Bluetooth телефона выберите SE5000-… и подтвердите сопряжение на телефоне и на тахографе.'**
  String get tachoSeStepPair;

  /// Шаг 5 для Stoneridge SE5000: после «сопряжение завершено» нажать «Найти тахограф»
  ///
  /// In ru, this message translates to:
  /// **'Когда тахограф покажет, что сопряжение завершено, нажмите кнопку ниже и выберите тахограф.'**
  String get tachoSeStepConnect;

  /// Ошибка для Stoneridge SE5000: телефон ещё не сопряжён; как сопрячь за 5 минут и вернуться
  ///
  /// In ru, this message translates to:
  /// **'Телефон ещё не сопряжён с тахографом. В меню тахографа: Настройки → Bluetooth → Сопрячь новое устройство, затем за 5 минут выберите тахограф в настройках Bluetooth телефона. Потом вернитесь сюда.'**
  String get tachoSeFailNotBonded;

  /// Ошибка для Stoneridge SE5000: сопряжение не завершилось; удалить сопряжение на обоих и сопрячь заново; после смены карты — снова
  ///
  /// In ru, this message translates to:
  /// **'Сопряжение не завершилось. Удалите тахограф в настройках Bluetooth телефона, а телефон — в списке устройств тахографа, и сопрягите заново. После смены карты водителя сопрягать нужно снова.'**
  String get tachoSeFailPairing;

  /// Тахограф ещё не проверен с приложением: данные показываем, журнал по ним не ведём; сверить с экраном тахографа
  ///
  /// In ru, this message translates to:
  /// **'Этот тахограф с TachoGo ещё не проверен: данные покажем, но журнал по ним вести не будем. Сверьте цифры с экраном тахографа; что-то не так — сообщите о проблеме.'**
  String get tachoUnverified;

  /// Строка на экране подключённого тахографа: версия его ПО
  ///
  /// In ru, this message translates to:
  /// **'Версия ПО'**
  String get tachoSoftware;

  /// Ошибка: тахограф сообщил версию ПО старше нужной, приложение с ним не работает; model — до чего обновить, например «DTCO 4.1a»
  ///
  /// In ru, this message translates to:
  /// **'Нужно обновить ПО тахографа до {model}.'**
  String tachoUpdateNeeded(String model);

  /// iOS: системный запрос доступа к геолокации «при использовании» (Info.plist, NSLocationWhenInUseUsageDescription). После правки — dart tool/ios_strings.dart
  ///
  /// In ru, this message translates to:
  /// **'TachoGo сам включает «Вождение», когда машина поехала, и «Другую работу» после остановки. Координаты не сохраняются и не передаются — только скорость для определения движения.'**
  String get iosLocationUsage;

  /// iOS: системный запрос доступа к Bluetooth (Info.plist, NSBluetoothAlwaysUsageDescription): чтение тахографа. После правки — dart tool/ios_strings.dart
  ///
  /// In ru, this message translates to:
  /// **'TachoGo подключается к тахографу по Bluetooth и читает с него режим, время и данные карты водителя. В тахографе ничего не меняется.'**
  String get iosBluetoothUsage;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'cs',
    'de',
    'en',
    'es',
    'fr',
    'it',
    'ka',
    'nl',
    'pl',
    'ro',
    'ru',
    'sk',
    'uk',
    'uz',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'cs':
      return AppLocalizationsCs();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'ka':
      return AppLocalizationsKa();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sk':
      return AppLocalizationsSk();
    case 'uk':
      return AppLocalizationsUk();
    case 'uz':
      return AppLocalizationsUz();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
