// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Georgian (`ka`).
class AppLocalizationsKa extends AppLocalizations {
  AppLocalizationsKa([String locale = 'ka']) : super(locale);

  @override
  String get appTitle => 'TachoGo';

  @override
  String get navHome => 'მთავარი';

  @override
  String get navJournal => 'ჟურნალი';

  @override
  String get navSettings => 'პარამეტრები';

  @override
  String get navMore => 'მეტი';

  @override
  String get close => 'დახურვა';

  @override
  String get back => 'უკან';

  @override
  String ofLimit(String limit) {
    return '$limit-დან';
  }

  @override
  String get premiumLock => 'ხელმისაწვდომია Premium-ში';

  @override
  String hoursShort(int hours) {
    return '$hours სთ';
  }

  @override
  String daysShort(int days) {
    return '$days დღე';
  }

  @override
  String spokenHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count საათი',
      one: '$count საათი',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count წუთი',
      one: '$count წუთი',
    );
    return '$_temp0';
  }

  @override
  String spokenOverrun(String duration) {
    return 'გადაჭარბება $duration';
  }

  @override
  String get modeDriving => 'მართვა';

  @override
  String get modeRest => 'დასვენება';

  @override
  String get modeWork => 'სამუშაო';

  @override
  String get modeWorkFull => 'სხვა სამუშაო';

  @override
  String get modeAvailability => 'მზადყოფნა';

  @override
  String get modeNone => 'რეჟიმი არ არის არჩეული';

  @override
  String modeSince(String time) {
    return '$time-დან';
  }

  @override
  String get switchFailed => 'რეჟიმი არ გადაირთო. სცადეთ ხელახლა.';

  @override
  String homeShiftSince(String date, String time) {
    return '$date · ცვლა $time-დან';
  }

  @override
  String homeNoShift(String date) {
    return '$date · ცვლა არ დაწყებულა';
  }

  @override
  String get homeLoadError =>
      'ჟურნალის გახსნა ვერ მოხერხდა. გადატვირთეთ აპლიკაცია — თუ არ უშველის, მოგვწერეთ „მეტი“-დან.';

  @override
  String get heroUntilBreak => 'შესვენებამდე';

  @override
  String get heroBreak => 'შესვენება';

  @override
  String get heroDailyRest => 'დღიური დასვენება';

  @override
  String get heroWeeklyRest => 'კვირეული დასვენება';

  @override
  String heroContinuousOf(String time, String limit) {
    return 'უწყვეტად $time / $limit';
  }

  @override
  String get heroOffDutyHint =>
      'ცვლა დასრულდა. ახალი დაიწყება ნებისმიერი რეჟიმით, დასვენების გარდა.';

  @override
  String get bannerBreakNeeded45 => 'საჭიროა 45 წთ შესვენება ან 15 + 30';

  @override
  String get bannerBreakNeeded30 => 'საჭიროა შესვენების მეორე ნაწილი — 30 წთ';

  @override
  String bannerOnBreak(String time, int required) {
    return 'შესვენება $time / $required წთ';
  }

  @override
  String bannerBreakCounted(String limit) {
    return 'შესვენება ჩაითვალა — შეგიძლიათ იაროთ $limit';
  }

  @override
  String get sectionAlerts => 'გაფრთხილებები';

  @override
  String get sectionToday => 'დღეს';

  @override
  String get sectionRest => 'დასვენება';

  @override
  String get sectionWeek => 'კვირა';

  @override
  String get rowContinuous => 'უწყვეტი მართვა';

  @override
  String get chipBreakSoon => 'მალე შესვენება';

  @override
  String get chipExceeded => 'გადაჭარბებულია';

  @override
  String get chipLimiting => 'ადრე ამოიწურება';

  @override
  String get chipShiftSoon => 'მალე დასასრული';

  @override
  String get chipLimitSoon => 'მალე ლიმიტი';

  @override
  String get chipRestSoon => 'მალე დასვენება';

  @override
  String chipTimes(int hours, int count) {
    return '$hours სთ ×$count';
  }

  @override
  String limitOf(String limit) {
    return 'ლიმიტი $limit';
  }

  @override
  String leftUntil(String left, String time) {
    return 'კიდევ $left → $time';
  }

  @override
  String left(String left) {
    return 'კიდევ $left';
  }

  @override
  String limitLeft(int hours, String left) {
    return '$hours სთ: კიდევ $left';
  }

  @override
  String limitLeftUntil(int hours, String left, String time) {
    return '$hours სთ: კიდევ $left → $time';
  }

  @override
  String limitUntil(int hours, String time) {
    return '$hours სთ → $time';
  }

  @override
  String get rowWorkday => 'სამუშაო დღე';

  @override
  String get workdayNoShift => 'ცვლა არ დაწყებულა';

  @override
  String workdayElapsed(String time) {
    return 'გავიდა $time';
  }

  @override
  String workdayLeftTo(int hours) {
    return '$hours სთ-მდე დარჩა';
  }

  @override
  String get rowDailyDriving => 'დღიური მართვა';

  @override
  String get rowBreak => 'შესვენება';

  @override
  String breakTaken(int minutes, String time) {
    return 'აღებულია $minutes წთ $time-ზე';
  }

  @override
  String breakStillNeeded(int minutes) {
    return 'კიდევ $minutes წთ';
  }

  @override
  String get breakNotTaken => 'შესვენება ჯერ არ ყოფილა';

  @override
  String breakResting(String time, int required) {
    return 'ახლა შესვენებაა: $time / $required წთ';
  }

  @override
  String get rowDailyRest => 'დღიური დასვენება';

  @override
  String get dailyRestCaption => '11 სთ სრული · 9 სთ შემცირებული';

  @override
  String get dailyRestSplit => '3 + 9';

  @override
  String get rowWeeklyRest => 'კვირეული დასვენება';

  @override
  String get weeklyRestCaption => '45 სთ სრული · 24 სთ შემცირებული';

  @override
  String get chipReducedAvailable => '24 სთ ხელმისაწვდომია';

  @override
  String get chipReducedUnavailable => 'მხოლოდ 45 სთ';

  @override
  String get statusNotStarted => 'არ დაწყებულა';

  @override
  String statusInProgress(String time) {
    return 'მიმდინარეობს $time';
  }

  @override
  String statusBy(String when) {
    return '$when-მდე';
  }

  @override
  String get statusNoData => 'მონაცემები არ არის';

  @override
  String get rowWeeklyDriving => 'კვირეული მართვა';

  @override
  String get rowFortnightDriving => 'ორკვირიანი მართვა';

  @override
  String get rowWorkWeek => 'სამუშაო კვირა';

  @override
  String workWeekSince(String since) {
    return '$since-დან';
  }

  @override
  String get workWeekUnknown => 'წინა კვირეული დასვენების მონაცემები არ არის';

  @override
  String get workWeekRestEnd => 'კვირეული დასვენების დასასრული';

  @override
  String workWeekDeadline(int hours) {
    return '$hours სთ — კვირეული დასვენების დაწყება';
  }

  @override
  String get workWeekOnRest =>
      'მიმდინარეობს კვირეული დასვენება: ახალი სამუშაო კვირა მის შემდეგ დაიწყება.';

  @override
  String get workWeekShifts => 'სამუშაო კვირის ცვლები';

  @override
  String get workWeekNoShifts =>
      'კვირეული დასვენების შემდეგ ცვლები ჯერ არ არის';

  @override
  String get workWeekRule =>
      'კვირეული დასვენება უნდა დაიწყოს წინას დასრულებიდან არაუგვიანეს 144 სთ-ში (6 დღე-ღამე).';

  @override
  String get cardTitle => 'ბარათის წაკითხვა';

  @override
  String cardCaption(String last, String due) {
    return 'ბოლო $last · ვადა $due';
  }

  @override
  String get cardNever => 'მონიშნეთ ბოლო წაკითხვა';

  @override
  String cardSheetLast(String date) {
    return 'ბოლო წაკითხვა: $date';
  }

  @override
  String get cardSheetNever => 'წაკითხვა ჯერ არ არის მონიშნული.';

  @override
  String get cardSheetRule =>
      'ბარათი უნდა წაიკითხოთ სულ მცირე 28 დღეში ერთხელ.';

  @override
  String get cardMarkToday => 'წაკითხულია დღეს';

  @override
  String get cardMarked => 'წაკითხვა მონიშნულია';

  @override
  String get workdayStart => 'ცვლის დასაწყისი';

  @override
  String workdayRegular(int hours) {
    return '$hours სთ — ჩვეულებრივი დღე';
  }

  @override
  String workdayRegularHint(String left) {
    return 'შემდეგ სრული დასვენება 11 სთ · კიდევ $left';
  }

  @override
  String workdayExtended(int hours) {
    return '$hours სთ — გახანგრძლივებული დღე';
  }

  @override
  String workdayExtendedHint(int count) {
    return 'შემდეგ შემცირებული დასვენება 9 სთ · დარჩა ×$count';
  }

  @override
  String get workdayRule =>
      'დასვენება უნდა დასრულდეს ცვლის დაწყებიდან არაუგვიანეს 24 სთ-ში. 9 სთ-მდე შემცირება კვირეულ დასვენებებს შორის მაქსიმუმ სამჯერ შეიძლება.';

  @override
  String get dailyRestOngoing => 'დასვენება მიმდინარეობს';

  @override
  String get dailyRestStartBy => 'დასვენება დაიწყეთ არაუგვიანეს';

  @override
  String dailyRestReducedBy(int hours, String time) {
    return 'შემცირებული $hours სთ — $time-მდე';
  }

  @override
  String get dailyRestOptions => 'რამდენი უნდა დაისვენოთ';

  @override
  String dailyRestMilestone(int hours, String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'split': 'გაყოფილის პირველი ნაწილი',
      'reduced': 'შემცირებული',
      'other': 'სრული',
    });
    return '$hours სთ — $_temp0';
  }

  @override
  String get dailyRestReached => 'შესრულდა';

  @override
  String dailyRestLeftCount(String left, int count) {
    return 'კიდევ $left · დარჩა ×$count';
  }

  @override
  String get dailyRestNoReduced => 'კვირეულ დასვენებამდე შემცირება აღარ დარჩა';

  @override
  String get dailyRestSplitHint => 'შემდეგ დასვენება 9 სთ-დან — სულ 12 სთ-დან';

  @override
  String get dailyRestStartLatest => 'დაიწყეთ არაუგვიანეს';

  @override
  String dailyRestStartLatestCount(int count) {
    return 'დაიწყეთ არაუგვიანეს · დარჩა ×$count';
  }

  @override
  String get dailyRestInShift =>
      '9 სთ-მდე ეს ცვლის შიგნით შესვენებაა, 9 სთ-დან — დღიური დასვენება. სამუშაო დაასრულეთ? დააჭირეთ „დღის დასრულება“.';

  @override
  String get dailyRestRule =>
      'სრული დასვენება — 11 სთ უწყვეტად. შემცირებული — 9 სთ, კვირეულ დასვენებებს შორის სამჯერამდე. გაყოფილი — 3 + 9 სთ. დასვენება უნდა დასრულდეს ცვლის დაწყებიდან არაუგვიანეს 24 სთ-ში.';

  @override
  String get drivingCorrect => 'დღის მართვის შესწორება';

  @override
  String get drivingUsedUp => 'სრულად ამოწურულია';

  @override
  String drivingExtensionsLeft(int count) {
    return 'კვირაში ორჯერ · დარჩა ×$count';
  }

  @override
  String get drivingNoExtensions => 'ამ კვირის გახანგრძლივებები გამოყენებულია';

  @override
  String get drivingDailyRule =>
      'ორ დღიურ დასვენებას შორის — არაუმეტეს 9 სთ საჭესთან, კვირაში ორჯერ შეიძლება 10 სთ. კვირა ორშაბათს 00:00-ზე იწყება.';

  @override
  String drivingWeekSince(String date) {
    return 'კვირა $date-დან';
  }

  @override
  String drivingWeekLimit(int hours) {
    return '$hours სთ — კვირაში';
  }

  @override
  String drivingFortnightLimit(int hours) {
    return '$hours სთ — ორ კვირაში';
  }

  @override
  String drivingFortnightHint(String previous, String left) {
    return 'წინა კვირა $previous · კიდევ $left';
  }

  @override
  String drivingFortnightLimits(String left) {
    return 'ორკვირიანი ლიმიტი უფრო ადრე ამოიწურება: ამ კვირაში კიდევ შეიძლება $left.';
  }

  @override
  String get drivingWeekShifts => 'კვირის ცვლები';

  @override
  String get drivingNoShifts => 'ამ კვირაში ცვლები ჯერ არ არის';

  @override
  String get drivingWeekRule =>
      'კვირაში შეიძლება 56 სთ-მდე მართვა, ზედიზედ ორ კვირაში — 90 სთ-მდე. კვირა — ორშაბათის 00:00-დან კვირის 24:00-მდე.';

  @override
  String get drivingCanDrive => 'კიდევ შეიძლება მართვა';

  @override
  String drivingStop(String stop) {
    String _temp0 = intl.Intl.selectLogic(stop, {
      'breakDue': 'შესვენებამდე',
      'workday': 'სამუშაო დღის დასრულებამდე',
      'daily': 'დღიური მართვის ლიმიტამდე',
      'weekly': 'კვირის ლიმიტამდე',
      'fortnight': 'ორკვირიან ლიმიტამდე',
      'other': 'ლიმიტამდე',
    });
    return '$_temp0';
  }

  @override
  String drivingStopped(String stop) {
    String _temp0 = intl.Intl.selectLogic(stop, {
      'breakDue': 'საჭიროა შესვენება',
      'workday': 'სამუშაო დღე დასრულდა',
      'daily': 'დღიური მართვა ამოწურულია',
      'weekly': 'კვირეული მართვა ამოწურულია',
      'fortnight': 'ორკვირიანი მართვა ამოწურულია',
      'other': 'ლიმიტი ამოწურულია',
    });
    return '$_temp0';
  }

  @override
  String get drivingContinuousNow => 'საჭესთან შესვენების გარეშე';

  @override
  String drivingBreakDue(String time) {
    return '$time — საჭიროა შესვენება';
  }

  @override
  String get drivingThisShift => 'ამ ცვლაში';

  @override
  String get drivingThisWeek => 'ამ კვირაში';

  @override
  String get workdayEndDay => 'დღის დასრულება';

  @override
  String get workdayEndDayHint =>
      'დასვენება ახლავე დაიწყება და დაასრულებს ცვლას, თუნდაც 9 სთ-ზე მოკლე იყოს.';

  @override
  String get endDayDriving => 'მართვა დღეში';

  @override
  String get endDayDrivingHint =>
      'ჯამში რამდენი ხანი იყავით დღეს საჭესთან? საკმარისია ჯამი.';

  @override
  String todayDate(String date) {
    return 'დღეს, $date';
  }

  @override
  String infrArticle(String regulation, String article) {
    return 'EU $regulation · მუხ. $article';
  }

  @override
  String get infrContinuousExceededTitle => 'უწყვეტი მართვა გადაჭარბებულია';

  @override
  String infrContinuousExceededText(String limit, String time, int required) {
    return 'შესვენების გარეშე მართვა $limit-ს $time-ით აჭარბებს. გაჩერდით და დაისვენეთ $required წთ.';
  }

  @override
  String get infrBreakSoonTitle => 'მალე შესვენება';

  @override
  String infrBreakSoonText(String limit, String time, int required) {
    return 'ლიმიტამდე ($limit) დარჩა $time. საჭიროა $required წთ შესვენება.';
  }

  @override
  String get infrDailyDriveExceededTitle => 'დღიური მართვა გადაჭარბებულია';

  @override
  String infrDailyDriveExceededText(String limit, String time) {
    return '$limit-ს $time-ით აჭარბებს. დაიწყეთ დღიური დასვენება.';
  }

  @override
  String get infrDailyDriveSoonTitle => 'დღიური მართვა მთავრდება';

  @override
  String infrDailyDriveSoonText(String limit, String time) {
    return 'ლიმიტამდე ($limit) დარჩა $time.';
  }

  @override
  String get infrExtensionInUseTitle => 'მიმდინარეობს გახანგრძლივება 10 სთ-მდე';

  @override
  String infrExtensionInUseText(int count) {
    return 'ამ კვირაში დარჩება გახანგრძლივება: $count.';
  }

  @override
  String get infrShiftExceededTitle => 'სამუშაო დღე გადაჭარბებულია';

  @override
  String infrShiftExceededText(String limit, String time) {
    return 'ცვლა $limit-ს $time-ით აჭარბებს. დაიწყეთ დღიური დასვენება.';
  }

  @override
  String get infrShiftSoonTitle => 'მალე სამუშაო დღის დასასრული';

  @override
  String infrShiftSoonText(String time) {
    return 'დაიწყეთ დღიური დასვენება არაუგვიანეს $time-ში.';
  }

  @override
  String get infrWeeklyDriveExceededTitle => 'კვირეული მართვა გადაჭარბებულია';

  @override
  String infrWeeklyDriveExceededText(String limit, String time) {
    return '$limit-ს $time-ით აჭარბებს.';
  }

  @override
  String get infrWeeklyDriveSoonTitle => 'კვირეული მართვა მთავრდება';

  @override
  String infrWeeklyDriveSoonText(String limit, String time) {
    return '$limit-მდე დარჩა $time.';
  }

  @override
  String get infrFortnightDriveExceededTitle =>
      'ორკვირიანი მართვა გადაჭარბებულია';

  @override
  String infrFortnightDriveExceededText(String limit, String time) {
    return '$limit-ს $time-ით აჭარბებს.';
  }

  @override
  String get infrFortnightDriveSoonTitle => 'ორკვირიანი მართვა მთავრდება';

  @override
  String infrFortnightDriveSoonText(String limit, String time) {
    return '$limit-მდე დარჩა $time.';
  }

  @override
  String get infrWeeklyRestOverdueTitle => 'კვირეული დასვენება დაგვიანებულია';

  @override
  String infrWeeklyRestOverdueText(String time) {
    return 'წინა კვირეული დასვენებიდან 144 სთ-ზე მეტი გავიდა — $time-ით.';
  }

  @override
  String get infrWeeklyRestSoonTitle => 'მალე კვირეული დასვენება';

  @override
  String infrWeeklyRestSoonText(String time) {
    return 'დაიწყეთ კვირეული დასვენება არაუგვიანეს $time-ში.';
  }

  @override
  String get infrWeeklyRestContinueTitle => 'ნუ შეწყვეტთ დასვენებას';

  @override
  String infrWeeklyRestContinueText(String time) {
    return 'კვირეული დასვენების ვადა გავიდა. დაისვენეთ კიდევ $time, რომ დასვენება კვირეული გახდეს.';
  }

  @override
  String get infrCompensationSoonTitle => 'მალე კომპენსაციის ვადა';

  @override
  String infrCompensationSoonText(String time, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days დღე',
      one: '$days დღე',
    );
    return 'დაუმატეთ $time დასვენებას, რომელიც არანაკლებ 9 სთ-ია. ვადამდე $_temp0.';
  }

  @override
  String get infrCompensationOverdueTitle => 'კომპენსაცია დაგვიანებულია';

  @override
  String infrCompensationOverdueText(String time, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days დღე',
      one: '$days დღე',
    );
    return 'შემცირებული კვირეული დასვენების კომპენსაცია $time არ არის აღებული. დაგვიანება — $_temp0.';
  }

  @override
  String get infrReducedRestsExceededTitle =>
      'ზედმეტად ბევრი შემცირებული დასვენება';

  @override
  String infrReducedRestsExceededText(int count) {
    return 'შემცირებული დასვენებები კვირეულის შემდეგ: $count, დასაშვებია 3.';
  }

  @override
  String get infrReducedWeeklyRestWithoutRightTitle =>
      'დასვენების შემცირება არ შეიძლებოდა';

  @override
  String infrReducedWeeklyRestWithoutRightText(String time) {
    return 'ბოლო კვირეული დასვენება სრული უნდა ყოფილიყო — 45 სთ. დააკლდა $time.';
  }

  @override
  String get infrFullWeeklyRestRequiredTitle =>
      'საჭიროა სრული კვირეული დასვენება';

  @override
  String infrFullWeeklyRestRequiredText(String time) {
    return 'ახლა შემცირება არ შეიძლება: დაისვენეთ სრული 45 სთ. დარჩა $time.';
  }

  @override
  String get infrCardOverdueTitle => 'ბარათის წაკითხვა დაგვიანებულია';

  @override
  String infrCardOverdueText(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days დღის',
      one: '$days დღის',
    );
    return '28-დღიანი ვადა გავიდა $_temp0 წინ.';
  }

  @override
  String get infrCardSoonTitle => 'მალე ბარათის წაკითხვა';

  @override
  String infrCardSoonText(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days დღე',
      one: '$days დღე',
    );
    return 'დარჩა $_temp0.';
  }

  @override
  String get ferryTitle => 'ბორანი / მატარებელი';

  @override
  String get ferryHint =>
      'დასვენების შეწყვეტა შეიძლება ორჯერ, ჯამში არაუმეტეს 1 სთ-ით. სანამ ბორანი მოძრაობს, მართვა თავისით არ ჩაირთვება.';

  @override
  String get ferryOn => 'ბორანი';

  @override
  String breakHero(String limit) {
    return 'შესვენება $limit მართვის შემდეგ';
  }

  @override
  String breakPartDone(int minutes) {
    return '$minutes წთ ✓';
  }

  @override
  String breakPart(int minutes) {
    return '$minutes წთ';
  }

  @override
  String breakPartLeft(int minutes) {
    return '$minutes წთ — დარჩა';
  }

  @override
  String breakFirstTaken(String from, String to) {
    return 'პირველი ნაწილი აღებულია $from–$to';
  }

  @override
  String get breakNone => 'საჭიროა 45 წთ უწყვეტი შესვენება ან 15 + 30 წთ.';

  @override
  String get breakSplitTitle => 'გაყოფილი შესვენება 15 + 30';

  @override
  String get breakSplitText =>
      'ჯერ არანაკლებ 15 წთ, შემდეგ არანაკლებ 30 წთ — მხოლოდ ამ თანმიმდევრობით. ნაწილები თავად ჩაითვლება.';

  @override
  String get breakStart => 'შესვენების დაწყება';

  @override
  String get breakOngoing => 'შესვენება მიმდინარეობს';

  @override
  String get weeklyStartBy => 'დაიწყეთ არაუგვიანეს';

  @override
  String weeklyInTime(String left) {
    return '$left-ში — სამუშაო კვირის დასასრული (144 სთ)';
  }

  @override
  String weeklyOverdue(String time) {
    return 'დაგვიანება $time';
  }

  @override
  String get weeklyOngoing => 'კვირეული დასვენება მიმდინარეობს';

  @override
  String get weeklyUnknown =>
      'წინა კვირეული დასვენების მონაცემები არ არის. ვადა გამოჩნდება 24 სთ-იანი ან უფრო გრძელი დასვენების შემდეგ.';

  @override
  String get weeklyNext => 'შემდეგი დასვენება';

  @override
  String get weeklyFull => 'სრული';

  @override
  String get weeklyFullHint => 'არა კაბინაში';

  @override
  String get weeklyReduced => 'შემცირებული';

  @override
  String get weeklyReducedYes => 'ხელმისაწვდომია · კომპენსაციით';

  @override
  String get weeklyReducedNo => 'მიუწვდომელია — საჭიროა სრული';

  @override
  String get weeklyHistory => 'ისტორია';

  @override
  String weeklyPrevious(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'full': 'სრული',
      'reduced': 'შემცირებული',
      'other': 'არასაკმარისი',
    });
    return 'წინა · $_temp0';
  }

  @override
  String get weeklyNow => 'ახლა';

  @override
  String get weeklyCompensation => 'კომპენსაციის ვალი';

  @override
  String get weeklyCompensationNone => 'არ არის';

  @override
  String weeklyCompensationValue(String time, String date) {
    return '$time ვადა $date';
  }

  @override
  String weeklyCompensationFor(String date) {
    return 'დასვენებისთვის $date';
  }

  @override
  String weeklyTwoReducedNote(String debt, String total) {
    return 'ზედიზედ ორი შემცირებული — ერთი ვალი $debt. მას იღებენ მთლიანად, უშუალოდ შემდეგი კვირეული დასვენების წინ: ერთად $total უწყვეტი დასვენება.';
  }

  @override
  String weeklyCompensationForTwo(String first, String second) {
    return 'დასვენებებისთვის $first და $second';
  }

  @override
  String compensationTogetherWith(String date) {
    return 'დასვენებასთან ერთად $date';
  }

  @override
  String get weeklyMobilityOn =>
      'მობილობის პაკეტი: საერთაშორისო რეისში შეიძლება ზედიზედ ორი შემცირებული კვირეული დასვენება, თუ ორივე ფირმის ქვეყნის გარეთაა. კომპენსაციას იღებენ მესამე კვირის ბოლომდე.';

  @override
  String get weeklyMobilityOff =>
      'შემცირებული კვირეული დასვენების კომპენსაციას მესამე კვირის ბოლომდე უერთებენ არანაკლებ 9 სთ-იან დასვენებას.';

  @override
  String get weeklyStartRest => 'დასვენების დაწყება';

  @override
  String get countryTitle => 'ქვეყნის არჩევა';

  @override
  String countryChip(String start, String end) {
    return 'დაწყების ქვეყანა $start, დასრულების $end. შეცვლა';
  }

  @override
  String countryChipNoEnd(String start) {
    return 'დაწყების ქვეყანა $start, დასრულების არ არის არჩეული. შეცვლა';
  }

  @override
  String get countryChipNone => 'ცვლის ქვეყანა არ არის არჩეული. არჩევა';

  @override
  String countryStartTab(String code) {
    return 'დასაწყისი · $code';
  }

  @override
  String countryEndTab(String code) {
    return 'დასასრული · $code';
  }

  @override
  String get countryNextShift => 'შემდეგი ცვლის ქვეყანა';

  @override
  String get countrySearch => 'ქვეყანა ან კოდი';

  @override
  String get countryFrequent => 'ხშირად გამოყენებული';

  @override
  String get countryClearEnd => 'არ მიუთითოთ';

  @override
  String get countryNotFound => 'ვერაფერი მოიძებნა';

  @override
  String get countryFooter =>
      'ცვლის დაწყებისა და დასრულების ქვეყანას მძღოლი ტაქოგრაფში შეიყვანს.';

  @override
  String countryName(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'A': 'ავსტრია',
      'AL': 'ალბანეთი',
      'AND': 'ანდორა',
      'ARM': 'სომხეთი',
      'AZ': 'აზერბაიჯანი',
      'B': 'ბელგია',
      'BG': 'ბულგარეთი',
      'BIH': 'ბოსნია და ჰერცეგოვინა',
      'BY': 'ბელარუსი',
      'CH': 'შვეიცარია',
      'CY': 'კვიპროსი',
      'CZ': 'ჩეხეთი',
      'D': 'გერმანია',
      'DK': 'დანია',
      'E': 'ესპანეთი',
      'EST': 'ესტონეთი',
      'F': 'საფრანგეთი',
      'FIN': 'ფინეთი',
      'FL': 'ლიხტენშტაინი',
      'GE': 'საქართველო',
      'GR': 'საბერძნეთი',
      'H': 'უნგრეთი',
      'HR': 'ხორვატია',
      'I': 'იტალია',
      'IRL': 'ირლანდია',
      'IS': 'ისლანდია',
      'KZ': 'ყაზახეთი',
      'L': 'ლუქსემბურგი',
      'LT': 'ლიეტუვა',
      'LV': 'ლატვია',
      'M': 'მალტა',
      'MC': 'მონაკო',
      'MD': 'მოლდოვა',
      'MK': 'ჩრდილოეთ მაკედონია',
      'MNE': 'მონტენეგრო',
      'N': 'ნორვეგია',
      'NL': 'ნიდერლანდები',
      'P': 'პორტუგალია',
      'PL': 'პოლონეთი',
      'RO': 'რუმინეთი',
      'RSM': 'სან-მარინო',
      'RUS': 'რუსეთი',
      'S': 'შვედეთი',
      'SK': 'სლოვაკეთი',
      'SLO': 'სლოვენია',
      'SRB': 'სერბეთი',
      'TJ': 'ტაჯიკეთი',
      'TM': 'თურქმენეთი',
      'TR': 'თურქეთი',
      'UA': 'უკრაინა',
      'UK': 'დიდი ბრიტანეთი',
      'UZ': 'უზბეკეთი',
      'V': 'ვატიკანი',
      'other': '$code',
    });
    return '$_temp0';
  }

  @override
  String get journalExport => 'ანგარიშის ექსპორტი';

  @override
  String get journalCurrent => 'მიმდინარე';

  @override
  String get journalDriving => 'მართვა';

  @override
  String get journalFortnight => '2 კვირაში';

  @override
  String journalOf(int limit) {
    return '$limit-დან';
  }

  @override
  String get journalCollapsedDriving => 'მართვა';

  @override
  String journalWeekSpoken(String range, String driving, String fortnight) {
    return 'კვირა $range. მართვა $driving 56 სთ-დან, ორ კვირაში $fortnight 90 სთ-დან';
  }

  @override
  String get journalShift => 'ცვლა';

  @override
  String get journalWeeklyShort => 'კვ.';

  @override
  String get journalOngoing => 'მიმდინარეობს';

  @override
  String get journalManual => 'ხელით';

  @override
  String get journalAddShift => 'ცვლა';

  @override
  String get journalAddShiftSpoken => 'ცვლის დამატება';

  @override
  String get journalEmpty =>
      'ცვლები ჯერ არ არის. გადართეთ რეჟიმი მთავარ ეკრანზე ან დაამატეთ ცვლა ხელით.';

  @override
  String restStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'full': 'სრული',
      'reduced': 'შემცირებული',
      'other': 'არასაკმარისი',
    });
    return '$_temp0';
  }

  @override
  String journalWeeklyRest(String status) {
    return 'კვირეული დასვენება · $status';
  }

  @override
  String journalShiftSpoken(
    String date,
    String route,
    String time,
    String driving,
    String span,
    String rest,
  ) {
    return '$date, $route, $time. მართვა $driving, ცვლა $span, დასვენება $rest';
  }

  @override
  String get journalRestNone => 'არ არის';

  @override
  String get journalRestWeekly => 'კვირეული';

  @override
  String get journalLoadError =>
      'ჟურნალის გახსნა ვერ მოხერხდა. გადატვირთეთ აპლიკაცია — თუ არ უშველის, მოგვწერეთ „მეტი“-დან.';

  @override
  String get dayTitle => 'ცვლა';

  @override
  String get daySummary => 'შეჯამება';

  @override
  String get dayBreaks => 'შესვენებები';

  @override
  String get dayContinuousAtEnd => 'უწყვეტი ცვლის ბოლოს';

  @override
  String get dayRestAfter => 'დასვენება ცვლის შემდეგ';

  @override
  String dayRestKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'daily': 'დღიური',
      'weekly': 'კვირეული',
      'other': 'არ დაწყებულა',
    });
    return '$_temp0';
  }

  @override
  String get daySplitRest => 'გაყოფილი 3 + 9';

  @override
  String get dayNotes => 'შენიშვნები';

  @override
  String get dayEdit => 'ცვლის შეცვლა';

  @override
  String get dayNotFound => 'ეს ცვლა ჟურნალში აღარ არის.';

  @override
  String dayRestUntil(String time) {
    return '$time-მდე';
  }

  @override
  String get dayHoursTitle => 'საათების მიხედვით';

  @override
  String dayHoursSpoken(String start, String end) {
    return 'ცვლის დიაგრამა საათების მიხედვით, $start-დან $end-მდე';
  }

  @override
  String get dayHoursFromCard => 'მძღოლის ბარათიდან';

  @override
  String get dayProblemsTitle => 'დარღვევები ცვლაში';

  @override
  String get dayProblemsNone => 'დარღვევები არ არის';

  @override
  String get dayProblemsError => 'დარღვევების დათვლა ვერ მოხერხდა.';

  @override
  String dayProblemSince(String time) {
    return '$time-დან';
  }

  @override
  String get dayRecords => 'ყველა ჩანაწერი';

  @override
  String get save => 'შენახვა';

  @override
  String get cancel => 'გაუქმება';

  @override
  String get done => 'მზადაა';

  @override
  String get delete => 'წაშლა';

  @override
  String get unitHours => 'სთ';

  @override
  String get unitMinutes => 'წთ';

  @override
  String get pickerHours => 'საათები';

  @override
  String get pickerMinutes => 'წუთები';

  @override
  String get pickerTime => 'დრო';

  @override
  String get pickerPrevMonth => 'წინა თვე';

  @override
  String get pickerNextMonth => 'შემდეგი თვე';

  @override
  String pickerRange(String min, String max) {
    return 'შეიძლება $min-დან $max-მდე';
  }

  @override
  String get shiftNewTitle => 'ახალი ცვლა';

  @override
  String get shiftSection => 'ცვლა';

  @override
  String get shiftStart => 'დასაწყისი';

  @override
  String get shiftEnd => 'დასასრული';

  @override
  String get shiftOnRoad => 'გზაში';

  @override
  String get shiftChoose => 'არჩევა';

  @override
  String get shiftNowOngoing => 'ახლა (მიმდინარეობს)';

  @override
  String get shiftDuration => 'ხანგრძლივობა';

  @override
  String get shiftNowSuffix => 'ახლა';

  @override
  String shiftCountrySpoken(String side, String code) {
    return '$side: ქვეყანა $code. შეცვლა';
  }

  @override
  String shiftDateSpoken(String side, String date, String time) {
    return '$side: $date, $time. შეცვლა';
  }

  @override
  String get shiftDriving => 'მართვა';

  @override
  String get shiftPerDay => 'დღეში';

  @override
  String get shiftLiveContinuous => 'ითვლება შესვენებებით';

  @override
  String get shiftDrivingAfterRest => 'ჯერ აირჩიეთ ცვლის შემდეგ დასვენება';

  @override
  String get shiftRestNone => 'არ დაწყებულა';

  @override
  String get shiftRestDaily => 'დღიური';

  @override
  String get shiftRestWeekly => 'კვირეული';

  @override
  String get shiftSplit => 'გაყოფილი დასვენება 3 + 9';

  @override
  String get shiftSplitHint => 'ჯერ 3 სთ, შემდეგ 9 სთ';

  @override
  String shiftRestUntilNext(String when) {
    return 'ცვლის დაწყებამდე: $when';
  }

  @override
  String get shiftRestAutoHint => 'გრძელდება შემდეგი ცვლის დაწყებამდე';

  @override
  String get shiftRestCountsWeekly => '24 სთ-დან დასვენება კვირეულად ითვლება';

  @override
  String get shiftNotesHint => 'მაგალითად: ბორანი, დატვირთვის მოლოდინი';

  @override
  String get shiftDelete => 'ცვლის წაშლა';

  @override
  String get shiftDeleteTitle => 'წავშალოთ ცვლა?';

  @override
  String get shiftDeleteManual => 'ცვლა ჟურნალიდან წაიშლება.';

  @override
  String get shiftDeleteRecorded =>
      'ამ ცვლის ყველა რეჟიმი წაიშლება. მათი აღდგენა ვეღარ მოხერხდება.';

  @override
  String get shiftErrStartCountry => 'აირჩიეთ ცვლის დაწყების ქვეყანა';

  @override
  String get shiftErrEndCountry => 'მიუთითეთ ცვლის დასრულების ქვეყანა';

  @override
  String get shiftErrEndBeforeStart => 'ცვლის დასასრული დასაწყისზე ადრეა';

  @override
  String get shiftErrFuture => 'ცვლის დრო მომავალში ვერ იქნება';

  @override
  String get shiftErrTooLong => 'ცვლა 30 სთ-ზე გრძელია — შეამოწმეთ თარიღები';

  @override
  String get shiftErrDrivingTooLong => 'მართვა ცვლის ხანგრძლივობაზე მეტია';

  @override
  String get shiftErrContinuous => 'უწყვეტი მართვა დღიურზე მეტია';

  @override
  String shiftErrOverlap(String range) {
    return 'ემთხვევა ცვლას $range';
  }

  @override
  String get shiftErrNotLast =>
      'ამ ცვლის შემდეგ უკვე სხვა ცვლებია — აირჩიეთ მის შემდგომი დასვენება';

  @override
  String get shiftSaveFailed => 'შენახვა ვერ მოხერხდა. სცადეთ ხელახლა.';

  @override
  String get shiftSavedViolations => 'ცვლა შენახულია. არის დარღვევები';

  @override
  String get shiftSavedViolationsText =>
      'შეამოწმეთ დრო. თუ ყველაფერი ასე იყო, დარღვევები ჟურნალსა და ანგარიშში აისახება.';

  @override
  String get gotIt => 'გასაგებია';

  @override
  String get shiftLiveHint =>
      'ცვლა რეჟიმებისგან შედგება. შეცვალეთ დასაწყისი, დასასრული ან მართვა — რეჟიმები გადაიწევს.';

  @override
  String get shiftConvertHint =>
      'თქვენ შეცვალეთ დრო, მართვა ან დასვენება — ცვლა შეინახება ჯამებით, რეჟიმების დროის გარეშე.';

  @override
  String get shiftLiveConvertHint =>
      'მართვა შეყვანილია ჯამად — ცვლა შეინახება რეჟიმების დროის გარეშე. მის შემდეგ დასვენება გაგრძელდება.';

  @override
  String shiftEndNowHint(String time) {
    return 'ცვლა დასრულდება $time-ზე, შემდეგ დაიწყება დასვენება.';
  }

  @override
  String get shiftResumeHint =>
      'ცვლის შემდგომი დასვენება წაიშლება და ცვლა გაგრძელდება.';

  @override
  String shiftOngoingHint(String time, String mode) {
    return 'ცვლა გახდება მიმდინარე $time-დან, რეჟიმი — „$mode“. თუ ახლა სხვაა, გადართეთ მთავარ ეკრანზე.';
  }

  @override
  String get shiftUnsavedTitle => 'შევინახოთ ცვლილებები?';

  @override
  String get shiftUnsavedText => 'შენახვის გარეშე ცვლილებები დაიკარგება.';

  @override
  String get shiftDiscard => 'არ შეინახოს';

  @override
  String get shiftDateTimeTitle => 'ცვლის თარიღი და დრო';

  @override
  String driveEditSubtitle(String date) {
    return 'შესწორება · $date';
  }

  @override
  String get driveEditComputed => 'დათვლილია რეჟიმებით';

  @override
  String driveEditDiff(String diff) {
    return '$diff გათვლასთან შედარებით.';
  }

  @override
  String get driveEditNoChange => 'დრო უცვლელია.';

  @override
  String get driveEditHint =>
      'რეჟიმი დროულად არ გადართეთ? აქ გაასწორეთ — ლიმიტები თავიდან დაითვლება.';

  @override
  String get driveEditNoDrive =>
      'ამ ცვლაში მართვა ჯერ არ ყოფილა — გასასწორებელი არაფერია.';

  @override
  String get breakCorrection => 'კორექტირება';

  @override
  String get breakCurrentDuration => 'მიმდინარე შესვენება';

  @override
  String get breakLastDuration => 'ბოლო შესვენება';

  @override
  String get breakNoBreak =>
      'ამ ცვლაში შესვენება ჯერ არ ყოფილა — გასასწორებელი არაფერია.';

  @override
  String get breakEditHint =>
      'სხვაობას მეზობელი რეჟიმი აიღებს, ლიმიტები თავიდან დაითვლება.';

  @override
  String get workdayChangeStart => 'ცვლის დასაწყისის შეცვლა';

  @override
  String get weeklyAddManually => 'ხელით მითითება';

  @override
  String get exportPeriod => 'პერიოდი';

  @override
  String get exportWeek => 'ეს კვირა';

  @override
  String get exportTwoWeeks => '2 კვირა';

  @override
  String get exportDays28 => '28 დღე';

  @override
  String get exportDays56 => '56 დღე';

  @override
  String get exportCustom => 'საკუთარი პერიოდი';

  @override
  String get exportFrom => 'საწყისი დღე';

  @override
  String get exportTo => 'ბოლო დღე';

  @override
  String exportFromDay(String date) {
    return '$date-დან';
  }

  @override
  String exportToDay(String date) {
    return '$date-მდე';
  }

  @override
  String get exportFormat => 'ფორმატი';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportCsv => 'CSV · ცხრილი';

  @override
  String get exportPdfHint =>
      'ანგარიში არ ცვლის ტაქოგრაფისა და მძღოლის ბარათის მონაცემებს.';

  @override
  String get exportCsvHint =>
      'რეჟიმების ჩანაწერები სტრიქონებად, დრო UTC-ით — Excel-ისა და აღრიცხვის პროგრამებისთვის.';

  @override
  String get exportLanguage => 'ანგარიშის ენა';

  @override
  String get exportNotes => 'ქვეყნები და შენიშვნები';

  @override
  String get exportCreate => 'ანგარიშის შექმნა';

  @override
  String exportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ცვლაა',
      one: '$count ცვლაა',
    );
    return 'ანგარიშში $_temp0';
  }

  @override
  String get exportEmpty => 'არჩეულ პერიოდში ცვლები არ არის.';

  @override
  String get exportFailed => 'ანგარიშის შექმნა ვერ მოხერხდა. სცადეთ ხელახლა.';

  @override
  String exportRangeSpoken(String from, String to) {
    return 'პერიოდი $from-დან $to-მდე';
  }

  @override
  String get reportTitle => 'ანგარიში მართვისა და დასვენების დროის შესახებ';

  @override
  String get reportSubtitle => 'რეგულაცია (EC) 561/2006 და AETR შეთანხმება';

  @override
  String get reportDriver => 'მძღოლი';

  @override
  String get reportCard => 'მძღოლის ბარათი';

  @override
  String get reportVehicle => 'სახელმწიფო ნომერი';

  @override
  String get reportCompany => 'გადამზიდავი';

  @override
  String get reportPeriod => 'პერიოდი';

  @override
  String get reportGenerated => 'შექმნილია';

  @override
  String reportTimezone(String zone) {
    return 'დრო — ტელეფონის სასაათო სარტყლით ($zone). ანგარიშის დღეები და კვირები — UTC-ით, კვირა ორშაბათის 00:00-დან, როგორც ტაქოგრაფზე.';
  }

  @override
  String get reportDate => 'თარიღი';

  @override
  String get reportStart => 'დასაწყისი';

  @override
  String get reportEnd => 'დასასრული';

  @override
  String get reportCountries => 'ქვეყნები';

  @override
  String get reportDriving => 'მართვა';

  @override
  String get reportWork => 'სამუშაო';

  @override
  String get reportAvailability => 'მზადყ.';

  @override
  String get reportBreaks => 'შესვენებები';

  @override
  String get reportSpan => 'ცვლა';

  @override
  String get reportRestAfter => 'დასვენება შემდეგ';

  @override
  String get reportNotes => 'შენიშვნები';

  @override
  String reportWeek(String range) {
    return 'კვირა $range';
  }

  @override
  String reportWeekTotal(String driving, String fortnight) {
    return 'სულ: მართვა $driving 56 სთ-დან · 2 კვირაში $fortnight 90 სთ-დან';
  }

  @override
  String get reportViolations => 'დარღვევები';

  @override
  String get reportNoViolations => 'ჟურნალის მიხედვით დარღვევები არ არის.';

  @override
  String reportViolationDrive(String date, String time) {
    return '$date: დღიური მართვა $time — 10 სთ-ზე მეტი';
  }

  @override
  String reportViolationSpan(String date, String time, int limit) {
    return '$date: სამუშაო დღე $time — $limit სთ-ზე მეტი';
  }

  @override
  String reportViolationRest(String date, String time) {
    return '$date: ცვლის შემდგომი დასვენება $time — არასაკმარისი';
  }

  @override
  String reportViolationDayDrive(String date, String time, int parts) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$parts ცვლაში',
      one: '$parts ცვლაში',
    );
    return '$date: დღიური მართვა $time $_temp0 — 10 სთ-ზე მეტი';
  }

  @override
  String reportViolationDaySpan(
    String date,
    String time,
    int limit,
    String rest,
  ) {
    return '$date: სამუშაო დღე $time — $limit სთ-ზე მეტი. ცვლებს შორის დასვენება $rest, საჭიროა მინიმუმ 9 სთ';
  }

  @override
  String reportViolationWeek(String range, String time) {
    return 'კვირა $range: მართვა $time — 56 სთ-ზე მეტი';
  }

  @override
  String reportViolationFortnight(String range, String time) {
    return 'კვირა $range: ორ კვირაში $time — 90 სთ-ზე მეტი';
  }

  @override
  String get reportMarks => 'აღნიშვნები';

  @override
  String get reportMarkWarn =>
      '! — მართვის გახანგრძლივება 10 სთ-მდე, სამუშაო დღე 13 სთ-ზე მეტი ან შემცირებული დასვენება';

  @override
  String get reportMarkBad => '!! — დარღვევა';

  @override
  String get reportMarkManual => '* — ცვლა ხელით შეყვანილია ჯამებით';

  @override
  String get reportDisclaimer =>
      'ანგარიში შედგენილია მძღოლის ჩანაწერებით TachoGo აპლიკაციაში. ეს არ არის ოფიციალური ჩანაწერი: არ ცვლის ტაქოგრაფისა და მძღოლის ბარათის მონაცემებს.';

  @override
  String get reportSignature => 'მძღოლის ხელმოწერა';

  @override
  String reportPage(int page, int pages) {
    return 'გვ. $page / $pages';
  }

  @override
  String get openSystemSettings => 'პარამეტრების გახსნა';

  @override
  String get settingsGeneral => 'ზოგადი';

  @override
  String get settingsLanguage => 'ენა';

  @override
  String get settingsLanguageSystem => 'როგორც ტელეფონში';

  @override
  String get settingsTheme => 'იერსახე';

  @override
  String get themeSystem => 'სისტემური';

  @override
  String get themeLight => 'ღია';

  @override
  String get themeDark => 'მუქი';

  @override
  String get settingsRules => 'წესები';

  @override
  String get settingsTachograph => 'ტაქოგრაფი მანქანაში';

  @override
  String get tachographDigital => 'ციფრული';

  @override
  String get tachographAnalog => 'ანალოგური';

  @override
  String get settingsMobility => 'მობილობის პაკეტი';

  @override
  String get settingsMobilityHint =>
      'ორი შემცირებული კვირეული დასვენება ზედიზედ საერთაშორისო გადაზიდვებისას';

  @override
  String get settingsCrew => 'ორი მძღოლის ეკიპაჟი';

  @override
  String get settingsCrewHint =>
      'დღიური დასვენება 9 სთ ცვლის დაწყებიდან 30 სთ-ში';

  @override
  String get settingsNotifications => 'შეტყობინებები';

  @override
  String get settingsWarnLead => 'გაფრთხილება ლიმიტებზე';

  @override
  String get settingsWarnLeadHint => 'შესვენება, დღის დასასრული, მართვა';

  @override
  String get settingsWarnLeadGroup => 'წინასწარ გაფრთხილება';

  @override
  String leadMinutes(int minutes) {
    return '$minutes წთ';
  }

  @override
  String leadHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours საათი',
      one: '$hours საათი',
    );
    return '$_temp0';
  }

  @override
  String get notifyBreak => 'შესვენება';

  @override
  String get notifyShiftEnd => 'სამუშაო დღის დასასრული';

  @override
  String get notifyShiftEndHint => 'დღიური და კვირეული დასვენება';

  @override
  String get notifyDriving => 'მართვის ლიმიტი';

  @override
  String get notifyCard => 'ბარათის წაკითხვა';

  @override
  String get notifyCardHint => 'ყოველ 28 დღეში';

  @override
  String get notifyCardLead => 'წინასწარ გაფრთხილება';

  @override
  String get notifyCardLeadGroup => 'ბარათის წაკითხვაზე წინასწარ გაფრთხილება';

  @override
  String leadDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days დღე',
      one: '$days დღე',
    );
    return '$_temp0';
  }

  @override
  String get notifyAllow => 'შეტყობინებების დაშვება';

  @override
  String get notifyDenied => 'შეტყობინებები გამორთულია ტელეფონის პარამეტრებში';

  @override
  String get notifyAllowed => 'შეტყობინებები დაშვებულია';

  @override
  String get notifyChannelLimits => 'ლიმიტები და დარღვევები';

  @override
  String get notifyChannelLimitsHint =>
      'შესვენება, სამუშაო დღის დასასრული, მართვა, კვირეული დასვენება, ბარათი';

  @override
  String get notifyChannelRest => 'დასვენება შესრულდა';

  @override
  String get notifyChannelRestHint =>
      'შესვენება ჩაითვალა, დღიური და კვირეული დასვენება შესრულდა';

  @override
  String get notifyBreakTakenTitle => 'შესვენება ჩაითვალა';

  @override
  String notifyBreakTakenText(int required, String time) {
    return '$required წთ შესრულდა — შეგიძლიათ იაროთ კიდევ $time.';
  }

  @override
  String get notifyDailyRestTakenTitle => 'დღიური დასვენება შესრულდა';

  @override
  String notifyDailyRestTakenText(String limit) {
    return 'სრული დასვენება $limit — შეგიძლიათ ცვლის დაწყება.';
  }

  @override
  String get notifyWeeklyRestTakenTitle => 'კვირეული დასვენება შესრულდა';

  @override
  String notifyWeeklyRestTakenText(String limit) {
    return 'სრული დასვენება $limit — შეგიძლიათ ახალი სამუშაო კვირის დაწყება.';
  }

  @override
  String get serviceChannel => 'მართვის ავტოგანსაზღვრა';

  @override
  String get serviceChannelHint =>
      'მიმდინარე რეჟიმი და ტაიმერები, სანამ ავტოგანსაზღვრა მუშაობს';

  @override
  String get serviceStarted => 'მართვის ავტოგანსაზღვრა ჩართულია';

  @override
  String serviceModeTitle(String mode, String time) {
    return '$mode · $time';
  }

  @override
  String get serviceTeamTitle => 'მანქანა მოძრაობს';

  @override
  String serviceTeamText(String time) {
    return 'საჭესთან ხართ? მართვა $time-დან';
  }

  @override
  String get serviceSuggestTitle => 'როგორც ჩანს, მოძრაობთ';

  @override
  String serviceSuggestText(String time) {
    return 'ჩავრთოთ მართვა $time-დან? დასვენება შეწყდება';
  }

  @override
  String serviceDriving(String untilBreak, String dayLeft) {
    return 'შესვენებამდე $untilBreak · დღეს დარჩა $dayLeft';
  }

  @override
  String serviceDrivingOver(String time) {
    return 'საჭიროა შესვენება: გადაჭარბება $time';
  }

  @override
  String serviceBreakLeft(String time) {
    return 'სრულ შესვენებამდე $time';
  }

  @override
  String serviceBreakDone(String time) {
    return 'შესვენება ჩაითვალა, შეგიძლიათ იაროთ $time';
  }

  @override
  String serviceWorkday(String time, String limit) {
    return 'სამუშაო დღე $time / $limit';
  }

  @override
  String serviceRestLeft(String limit, String time) {
    return 'სრულ დასვენებამდე ($limit): $time';
  }

  @override
  String get serviceDailyRestDone => 'სრული დღიური დასვენება შესრულდა';

  @override
  String get serviceWeeklyRestDone => 'სრული კვირეული დასვენება შესრულდა';

  @override
  String get serviceNotStartedText =>
      'მართვა თავად ჩაირთვება, როცა მანქანა დაიძრება';

  @override
  String get serviceNoModeText => 'გახსენით TachoGo და აირჩიეთ რეჟიმი';

  @override
  String get autoTitle => 'მართვის ავტოგანსაზღვრა';

  @override
  String get autoSwitch => 'მართვის განსაზღვრა GPS-ით';

  @override
  String get autoSwitchHint =>
      'დაიძარით — მართვა, გაჩერდით — სხვა სამუშაო. საჭიროა მხოლოდ სიჩქარე: კოორდინატები არ ინახება.';

  @override
  String get autoAfterStop => 'გაჩერების შემდეგ';

  @override
  String get autoAfterStopHint => '3 წუთიანი დგომის შემდეგ';

  @override
  String get autoStartFromRest => 'მართვა დასვენებისთანავე';

  @override
  String get autoStartFromRestHint =>
      'თორემ ჯერ გკითხავთ: იქნებ მგზავრად მიდიხართ';

  @override
  String get autoBattery => 'ბატარეის დაზოგვა';

  @override
  String get autoBatteryLimited =>
      'შეიძლება გააჩეროს ავტოგანსაზღვრა. ამოიღეთ TachoGo დაზოგვის სიიდან';

  @override
  String get autoBatteryOk => 'ფონურ მუშაობას არ უშლის';

  @override
  String get autoAutostart => 'ავტოგაშვება და ფონური მუშაობა';

  @override
  String get autoAutostartHint =>
      'Xiaomi, Huawei, Honor, Oppo, Vivo, Samsung: დაუშვით, თორემ ტელეფონი გააჩერებს ავტოგანსაზღვრას';

  @override
  String get autoBlockedService =>
      'გეოლოკაცია ტელეფონში გამორთულია. ჩართეთ, რომ მართვა განისაზღვროს.';

  @override
  String get autoBlockedDenied =>
      'გეოლოკაციაზე წვდომის გარეშე მართვის განსაზღვრა შეუძლებელია. საჭიროა მხოლოდ სიჩქარე — კოორდინატები არ ინახება.';

  @override
  String get autoBlockedForever =>
      'გეოლოკაციაზე წვდომა აკრძალულია. დაუშვით ტელეფონის პარამეტრებში: მდებარეობა → „აპლიკაციის გამოყენებისას“.';

  @override
  String get autoNoAccess =>
      'გეოლოკაციაზე წვდომა არ არის — ავტოგანსაზღვრა არ მუშაობს. დაუშვით ტელეფონის პარამეტრებში.';

  @override
  String get autoEnable => 'ავტოგანსაზღვრის ჩართვა';

  @override
  String get autoEnabled => 'ავტოგანსაზღვრა ჩართულია';

  @override
  String get settingsData => 'მონაცემები';

  @override
  String get settingsExport => 'ანგარიშის ექსპორტი';

  @override
  String get settingsExportFormats => 'PDF · CSV';

  @override
  String get settingsAnalytics => 'ანონიმური სტატისტიკა';

  @override
  String get settingsAnalyticsHint =>
      'რომელ ეკრანებს ხსნიან მძღოლები — აპლიკაციის გასაუმჯობესებლად. კოორდინატების, სახელებისა და ბარათის ნომრების გარეშე.';

  @override
  String get settingsClear => 'ყველა მონაცემის წაშლა';

  @override
  String get clearTitle => 'წავშალოთ ყველა მონაცემი?';

  @override
  String get clearText =>
      'წაიშლება რეჟიმების ჟურნალი, ცვლები, ქვეყნები, შენიშვნები და ბარათის წაკითხვები. მათი აღდგენა ვეღარ მოხერხდება. პარამეტრები დარჩება.';

  @override
  String get clearConfirm => 'წაშლა';

  @override
  String get clearDone => 'მონაცემები წაიშალა';

  @override
  String onbStep(int step, int count) {
    return 'ნაბიჯი $step / $count';
  }

  @override
  String get onbWelcomeTitle => 'იცოდეთ, კიდევ რამდენი ხანი შეგიძლიათ იაროთ';

  @override
  String get onbWelcomeText =>
      'ვითვლით მართვას, შესვენებებს და დასვენებას EU-სა და AETR-ის წესებით და წინასწარ გაფრთხილებთ ლიმიტებზე.';

  @override
  String get onbStart => 'დაწყება';

  @override
  String get onbNext => 'შემდეგი';

  @override
  String get onbDone => 'მზადაა';

  @override
  String get onbModesTitle => 'ოთხი რეჟიმი — როგორც ტაქოგრაფზე';

  @override
  String get onbModesText =>
      'გადართეთ რეჟიმი მთავარი ეკრანის ღილაკებით. ტაიმერები თავად ითვლის — მაშინაც, როცა აპლიკაცია დახურულია.';

  @override
  String get onbModeDriving => 'მანქანა მოძრაობს, საჭესთან თქვენ ხართ.';

  @override
  String get onbModeWork => 'დატვირთვა, მანქანის დათვალიერება, დოკუმენტები.';

  @override
  String get onbModeAvailability =>
      'მოლოდინი: რიგი დატვირთვაზე, საზღვარი, მეორე მძღოლი საჭესთან.';

  @override
  String get onbModeRest =>
      'შესვენებები და დასვენება. ცვლის ბოლოს — „დღის დასრულება“.';

  @override
  String get onbSetupTitle => 'რამდენიმე პარამეტრი';

  @override
  String get onbSetupText => 'მათი შეცვლა მოგვიანებით პარამეტრებში შეგიძლიათ.';

  @override
  String get onbMobilityHint => 'ჩართეთ, თუ საერთაშორისო რეისებზე დადიხართ';

  @override
  String onbNotifyText(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes წუთით',
      one: '$minutes წუთით',
    );
    return 'გაგაფრთხილებთ შესვენებამდე და სამუშაო დღის დასრულებამდე $_temp0 ადრე — მაშინაც, როცა აპლიკაცია დახურულია.';
  }

  @override
  String get onbAutoText =>
      'დაიძარით — ჩავრთავთ მართვას, გაჩერდით — სხვა სამუშაოს. დასვენების შემდეგ ჯერ გკითხავთ. ვიყენებთ მხოლოდ GPS სიჩქარეს: კოორდინატები არ ინახება და არსად იგზავნება.';

  @override
  String get onbAutoLater => 'შეგიძლიათ მოგვიანებით ჩართოთ პარამეტრებში.';

  @override
  String languageButton(String language) {
    return 'ენა: $language';
  }

  @override
  String get vehicleVan => 'ფურგონი 2,5–3,5 ტ';

  @override
  String get onbRulesTitle => 'მთავარი წესები';

  @override
  String get onbRulesText =>
      'საერთოა სატვირთოების, ავტობუსებისა და ფურგონებისთვის.';

  @override
  String get onbRulesMore =>
      'ყველა წესი განმარტებებით — „მეტი“ → „ინსტრუქცია და წესები“.';

  @override
  String get guideTitle => 'ინსტრუქცია და წესები';

  @override
  String get guideHowTo => 'როგორ გამოვიყენოთ';

  @override
  String get guideStep1 =>
      'გადართეთ რეჟიმი მთავარი ეკრანის ღილაკებით: მართვა, დასვენება, სამუშაო ან მზადყოფნა.';

  @override
  String get guideStep2 =>
      'მიუთითეთ ცვლის დაწყებისა და დასრულების ქვეყანა — როგორც ტაქოგრაფზე.';

  @override
  String get guideStep3 =>
      'შესვენებასა და დღის დასასრულზე წინასწარ გაგაფრთხილებთ. შეცდით? დრო შეიძლება შესწორდეს.';

  @override
  String get guideRules => 'EU-სა და AETR-ის წესები';

  @override
  String get guideContinuous => 'უწყვეტი მართვა';

  @override
  String guideContinuousText(String full, String first, String second) {
    return 'შემდეგ შესვენება $full. შეიძლება გაიყოს: ჯერ $first, შემდეგ $second.';
  }

  @override
  String get guideDailyDriving => 'მართვა დღეში';

  @override
  String guideDailyDrivingText(String extended) {
    return 'კვირაში ორჯერ შეიძლება $extended-მდე.';
  }

  @override
  String get guideWeeklyDriving => 'მართვა კვირაში';

  @override
  String guideWeeklyDrivingText(String fortnight) {
    return 'ნებისმიერ ორ ზედიზედ კვირაში — არაუმეტეს $fortnight.';
  }

  @override
  String get guideDailyRest => 'დღიური დასვენება';

  @override
  String guideDailyRestText(String reduced, String first, String second) {
    return 'კვირეულ დასვენებებს შორის მისი შემცირება შეიძლება $reduced-მდე — სამჯერ. შეიძლება გაყოფაც: $first + $second.';
  }

  @override
  String get guideWorkday => 'სამუშაო დღე';

  @override
  String guideWorkdayText(String window, String regular, String reduced) {
    return 'ცვლა დასვენებასთან ერთად $window-ში ეტევა: $regular სრული დასვენების წინ, $reduced შემცირებულის წინ.';
  }

  @override
  String guideWorkdaySpoken(int first, int second) {
    String _temp0 = intl.Intl.pluralLogic(
      second,
      locale: localeName,
      other: '$second საათი',
      one: '$second საათი',
    );
    return '$first ან $_temp0';
  }

  @override
  String get guideWeeklyRest => 'კვირეული დასვენება';

  @override
  String guideWeeklyRestText(String reduced) {
    return 'შემცირებული — $reduced, კომპენსაციით მესამე კვირის ბოლომდე. სრული დასვენება კაბინაში არ შეიძლება.';
  }

  @override
  String get guideWorkWeek => 'სამუშაო კვირა';

  @override
  String guideWorkWeekText(String period) {
    return 'შემდეგი კვირეული დასვენება — წინას დასრულებიდან არაუგვიანეს 6 × $period-ში.';
  }

  @override
  String get guideCard => 'მძღოლის ბარათი';

  @override
  String guideCardText(String days) {
    return 'ბარათის მონაცემები უნდა წაიკითხოთ ხშირად — შუალედი არაუმეტეს $days.';
  }

  @override
  String get guideModes => 'ფერები და ნიშნები';

  @override
  String get guideNewbie => 'პირველად ტაქოგრაფთან';

  @override
  String get guideNewbieCard => 'ბარათი — ტაქოგრაფში მთელი ცვლა';

  @override
  String get guideNewbieCardText =>
      'ჩადეთ ბარათი ცვლის დასაწყისში და ამოიღეთ ბოლოს. რას აკეთებდით ბარათის გარეშე — სამუშაოს, მზადყოფნას თუ დასვენებას — შეიყვანეთ ხელით შემდეგი ჩადებისას.';

  @override
  String get guideNewbieApp => 'აპლიკაცია ტაქოგრაფს არ ცვლის';

  @override
  String get guideNewbieAppText =>
      'ოფიციალური ჩანაწერი ტაქოგრაფშია. გადართეთ რეჟიმი იქაც და აქაც — მაშინ ტაიმერები დაემთხვევა.';

  @override
  String get guideNewbieBreak => 'შესვენება — მხოლოდ დასვენება';

  @override
  String get guideNewbieBreakText =>
      'შესვენებისას არ შეიძლება მართვა და მუშაობა. დატვირთვა და გადმოტვირთვა სხვა სამუშაოა და არა შესვენება.';

  @override
  String get guideNewbieRestPlace => 'სად დავისვენოთ';

  @override
  String get guideNewbieRestPlaceText =>
      'დღიური და შემცირებული კვირეული დასვენება შეიძლება მანქანაში, თუ მასში საწოლია და ის დგას. სრული კვირეული დასვენება და კომპენსაცია — მხოლოდ მანქანის გარეთ.';

  @override
  String get guideNewbieCountry => 'ქვეყნები';

  @override
  String get guideNewbieCountryText =>
      'ქვეყანა ტაქოგრაფში შეიყვანება ცვლის დასაწყისსა და ბოლოს. საზღვრის გადაკვეთას მეორე თაობის ჭკვიანი ტაქოგრაფი თავად წერს, ძველებში ქვეყანა შეიყვანება საზღვრის შემდეგ პირველ გაჩერებაზე.';

  @override
  String guideVanText(String date) {
    return 'წესები იგივეა, რაც სატვირთოებისთვის. $date-დან ისინი მოქმედებს ფურგონებზე, რომლებიც მისაბმელთან ერთად 2,5 ტ-ზე მძიმეა — ტვირთის საერთაშორისო გადაზიდვასა და კაბოტაჟში. ასეთ ფურგონში — მეორე თაობის ჭკვიანი ტაქოგრაფი, მძღოლს — ბარათი.';
  }

  @override
  String get guideVanCheck => 'ეხება თუ არა წესები თქვენს რეისს';

  @override
  String get guideVanTrip => 'რეისი';

  @override
  String get guideVanTripHint =>
      'კაბოტაჟი — გადაზიდვა EU-ს სხვა ქვეყნის შიგნით';

  @override
  String get guideVanDomestic => 'ქვეყნის შიგნით';

  @override
  String get guideVanCrossBorder => 'საზღვარგარეთ ან კაბოტაჟი';

  @override
  String get guideVanCarriage => 'გადაზიდვა';

  @override
  String get guideVanHire => 'დაქირავებით';

  @override
  String get guideVanOwn => 'საკუთარი ტვირთი';

  @override
  String get guideVanNonCommercial => 'არაკომერციული';

  @override
  String get guideVanCarriageHint =>
      'საკუთარი ტვირთი — თქვენი ფირმის საქონელი, მასალები ან ხელსაწყოები. არაკომერციული — ანაზღაურებისა და შემოსავლის გარეშე, სამუშაოსთან კავშირის გარეშე';

  @override
  String get guideVanMain => 'მართვა თქვენი მთავარი სამუშაოა?';

  @override
  String get yes => 'დიახ';

  @override
  String get no => 'არა';

  @override
  String get guideVanApplies => 'წესები მოქმედებს';

  @override
  String get guideVanNotApply => 'წესები არ მოქმედებს';

  @override
  String get guideVanAppliesText =>
      'საჭიროა ტაქოგრაფი და მძღოლის ბარათი, ლიმიტები — როგორც სატვირთოსთვის.';

  @override
  String guideVanNotYetText(String date) {
    return '$date-მდე ფურგონები ამ წესებში არ შედიოდა.';
  }

  @override
  String get guideVanDomesticText =>
      'EU-ს რეგულაცია ქვეყნის შიგნით ფურგონებს არ ეხება. შეამოწმეთ თქვენი ქვეყნის წესები.';

  @override
  String get guideVanOwnText =>
      'გამონაკლისი: საკუთარი გადაზიდვა, და მართვა მთავარი სამუშაო არ არის.';

  @override
  String get guideVanNonCommercialText =>
      'გამონაკლისი: გადაზიდვა ანაზღაურებისა და შემოსავლის გარეშე, სამუშაოსთან კავშირის გარეშე.';

  @override
  String get guideVanNotes =>
      'მისაბმელთან ერთად 3,5 ტ-ზე მძიმე — წესები როგორც სატვირთოსთვის, ქვეყნის შიგნითაც. რეისი ნაწილობრივ EU-ს გარეთ — უკრაინაში, მოლდოვაში, თურქეთში, ბალკანეთზე — დააზუსტეთ გადამზიდავთან: ერთიანი განმარტება არ არსებობს.';

  @override
  String get guideDisclaimer =>
      'TachoGo გეხმარებათ დროის დაგეგმვაში, მაგრამ არ ცვლის ტაქოგრაფს და არ არის იურიდიული კონსულტაცია. აპი არ არის დაკავშირებული ევროკავშირისა და ევროპის ქვეყნების ხელისუფლების ორგანოებთან. წესების ოფიციალური ტექსტი — რეგულაცია (EC) 561/2006 და AETR შეთანხმება.';

  @override
  String get guideSources => 'სად შევამოწმოთ';

  @override
  String get guideOfficialText => 'რეგულაციის 561/2006 ოფიციალური ტექსტი';

  @override
  String get moreAbout => 'აპლიკაციის შესახებ';

  @override
  String get aboutLicenses => 'ღია კოდის ლიცენზიები';

  @override
  String get aboutLicensesHint =>
      'ბიბლიოთეკები და შრიფტები, რომლებითაც აპლიკაციაა შექმნილი';

  @override
  String get moreDisclaimer =>
      'TachoGo გეხმარებათ საჭესთან დროისა და დასვენების დაგეგმვაში, მაგრამ არ ცვლის ტაქოგრაფს და არ არის იურიდიული კონსულტაცია. აპი არ არის დაკავშირებული ევროკავშირისა და ევროპის ქვეყნების ხელისუფლების ორგანოებთან.';

  @override
  String get morePrivacy => 'კონფიდენციალურობის პოლიტიკა';

  @override
  String get moreTerms => 'გამოყენების პირობები';

  @override
  String linkFailed(String url) {
    return 'ბრაუზერის გახსნა ვერ მოხერხდა. გვერდის მისამართი: $url';
  }

  @override
  String get problemTitle => 'პრობლემის შესახებ შეტყობინება';

  @override
  String get problemHint => 'ბეტა-ვერსია: ანგარიში დეველოპერებს გაეგზავნება';

  @override
  String get problemText =>
      'ანგარიშში შევა აპლიკაციის ვერსია, ტელეფონის მოდელი, პარამეტრები, ნებართვები, შეტყობინებების განრიგი და ბოლო ორი დღე-ღამის ჟურნალი. კოორდინატები მასში არ არის. აირჩიეთ ელფოსტა ან მესენჯერი და აღწერეთ, რა მოხდა.';

  @override
  String get problemSend => 'გაგზავნა';

  @override
  String get problemSubject => 'TachoGo — პრობლემა ბეტა-ვერსიაში';

  @override
  String get problemPrompt => 'რა მოხდა და როდის (აღწერეთ საკუთარი სიტყვებით):';

  @override
  String get problemFailed => 'გაგზავნის გახსნა ვერ მოხერხდა. სცადეთ ხელახლა.';

  @override
  String get transferTitle => 'სხვა ტელეფონზე გადატანა';

  @override
  String get transferHint => 'ჟურნალი ფაილად — მესენჯერით ან ფოსტით';

  @override
  String get transferText =>
      'ძველ ტელეფონზე შეინახეთ ჟურნალი ფაილად და გაუგზავნეთ საკუთარ თავს — მესენჯერში, ფოსტით ან ღრუბელში. ახალზე გახსენით ეს ეკრანი და ჩატვირთეთ ფაილი: ჟურნალი, ბარათის წაკითხვები და გაანგარიშების პარამეტრები გადმოვა.';

  @override
  String get transferSave => 'ჟურნალის ფაილად შენახვა';

  @override
  String get transferLoad => 'ჟურნალის ფაილიდან ჩატვირთვა';

  @override
  String get transferConfirmTitle => 'ჩავტვირთოთ ჟურნალი?';

  @override
  String transferConfirmRange(String from, String to) {
    return 'ფაილში არის ჟურნალი $from-დან $to-მდე.';
  }

  @override
  String get transferConfirmReplace =>
      'ამ ტელეფონის ჟურნალი ჩანაცვლდება ფაილის ჟურნალით.';

  @override
  String get transferConfirm => 'ჩატვირთვა';

  @override
  String get transferDone => 'ჟურნალი ჩაიტვირთა';

  @override
  String get transferEmpty => 'ფაილში ჟურნალის ჩანაწერები არ არის';

  @override
  String get transferNotBackup =>
      'ეს არ არის TachoGo-ს ჟურნალის ფაილი — აირჩიეთ ფაილი tachogo-journal';

  @override
  String get transferNewer =>
      'ფაილი შენახულია TachoGo-ს უფრო ახალ ვერსიაში — განაახლეთ აპლიკაცია';

  @override
  String get transferDamaged =>
      'ჟურნალის ფაილი დაზიანებულია — ხელახლა შეინახეთ ძველ ტელეფონზე';

  @override
  String get transferFailed =>
      'ჟურნალი არ ჩაიტვირთა. ტელეფონში ყველაფერი ისე დარჩა, როგორც იყო';

  @override
  String get transferSaveFailed =>
      'ფაილის შენახვა ვერ მოხერხდა. სცადეთ ხელახლა.';

  @override
  String get rowCompensation => 'კომპენსაცია';

  @override
  String get compensationAttach => 'მიუერთეთ მინიმუმ 9-საათიან დასვენებას';

  @override
  String compensationRestUntil(String time) {
    return 'დაისვენეთ $time-მდე';
  }

  @override
  String get compensationTooLate => 'ვადაში ვერ მოასწრებთ';

  @override
  String get compensationTakenHere => 'მიერთებულია ამ დასვენებას';

  @override
  String get chipCompensationDone => 'დაფარულია';

  @override
  String get chipCompensationSoon => 'ვადა ახლოა';

  @override
  String get chipCompensationOverdue => 'ვადაგადაცილებულია';

  @override
  String compensationDebt(String time) {
    return 'ვალი $time';
  }

  @override
  String compensationRepaidOn(String date) {
    return 'დაფარულია $date';
  }

  @override
  String compensationAttachBy(String date) {
    return 'მიუერთეთ $date-მდე';
  }

  @override
  String compensationTakenValue(String time) {
    return 'კომპენსაცია $time';
  }

  @override
  String get notifyCompensationTakenTitle => 'კომპენსაცია აღებულია';

  @override
  String notifyCompensationTakenText(String time) {
    return '$time ვალი შემცირებული კვირეული დასვენებისთვის დაფარულია.';
  }

  @override
  String get bansTitle => 'მოძრაობის აკრძალვები';

  @override
  String get bansHint => 'სად და როდის არ შეიძლება სატვირთოს მოძრაობა';

  @override
  String get bansForTrucks => '12 ტ-ზე მძიმე სატვირთოებისთვის';

  @override
  String get bansMapLabel => 'ევროპაში მოძრაობის აკრძალვების რუკა';

  @override
  String get bansLegendActive => 'აკრძალვა ახლა';

  @override
  String get bansLegendSoon => 'მალე აკრძალვა';

  @override
  String get bansLegendPartial => 'ნაწილობრივ';

  @override
  String get bansLegendClear => 'შეიძლება მოძრაობა';

  @override
  String get bansLegendRoads => 'ცალკეული გზები';

  @override
  String get bansLegendNoData => 'მონაცემები არ არის';

  @override
  String bansActiveUntil(String time) {
    return 'აკრძალვა $time-მდე';
  }

  @override
  String bansSoonFrom(String time) {
    return 'აკრძალვა $time-დან';
  }

  @override
  String bansClearUntil(String time) {
    return 'შეიძლება მოძრაობა $time-მდე';
  }

  @override
  String get bansClearWeek => 'უახლოეს კვირაში აკრძალვები არ არის';

  @override
  String bansPartialUntil(String time) {
    return 'ნაწილობრივი აკრძალვა $time-მდე';
  }

  @override
  String get bansSomeRoads => 'აკრძალვები ცალკეულ გზებზე';

  @override
  String get bansNone => 'საერთო აკრძალვები არ არის';

  @override
  String get bansNowTitle => 'ახლა';

  @override
  String get bansRules => 'წესები';

  @override
  String get bansUpcoming => 'უახლოესი აკრძალვები';

  @override
  String get bansNoUpcoming => 'უახლოეს ორ კვირაში აკრძალვები არ არის';

  @override
  String get bansSources => 'სად შევამოწმოთ';

  @override
  String bansUpdated(String date, String time) {
    return 'წესები განახლდა $date $time-ზე, მოწმდება დღეში ერთხელ.';
  }

  @override
  String bansNotUpdated(String date) {
    return 'წესები $date-დან: განახლდება, როცა ინტერნეტი გამოჩნდება.';
  }

  @override
  String get bansLocalTime => 'დრო — ქვეყნის ადგილობრივი დრო.';

  @override
  String get bansNeedsCheck =>
      'წყაროები განსხვავდება — რეისამდე შეამოწმეთ ოფიციალურში.';

  @override
  String get bansDisclaimer =>
      'ცნობა და არა ოფიციალური წყარო: არსებობს გამონაკლისები (მალფუჭებადი ტვირთი, ნებართვები) და ადგილობრივი აკრძალვები. მარშრუტი ქვეყნის წყაროში შეამოწმეთ.';

  @override
  String get bansProvisional =>
      'წინასწარ: ქვეყნის კალენდარი ამ წლისთვის ჯერ უცნობია';

  @override
  String bansKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'weekend': 'შაბათ-კვირა',
      'holiday': 'დღესასწაული',
      'holidayEve': 'დღესასწაულის წინა დღე',
      'summer': 'ზაფხულის აკრძალვა',
      'night': 'ღამის აკრძალვა',
      'other': 'ქვეყნის კალენდრით',
    });
    return '$_temp0';
  }

  @override
  String bansScope(String scope) {
    String _temp0 = intl.Intl.selectLogic(scope, {
      'allRoads': 'ყველა გზა',
      'mainRoads': 'მაგისტრალები და მთავარი გზები',
      'someRoads': 'ცალკეული გზები',
      'someRegions': 'რეგიონების ნაწილი',
      'other': 'არა ყველა მანქანისთვის',
    });
    return '$_temp0';
  }

  @override
  String bansOver(String tonnes) {
    return '$tonnes ტ-ზე მეტი';
  }

  @override
  String get bansRuleHolidays => 'დღესასწაულები';

  @override
  String get bansRuleNights => 'ყოველ ღამე';

  @override
  String bansRuleCalendar(String year) {
    return '$year წლის კალენდრის დღეები';
  }

  @override
  String bansSeason(String from, String to) {
    return '$from-დან $to-მდე';
  }

  @override
  String bansSpanEve(String from, String to) {
    return 'წინა დღეს $from – $to';
  }

  @override
  String get bansRoadsText =>
      'აკრძალვების დრო გზაზეა დამოკიდებული და ყოველწლიურად იცვლება — იხილეთ ქვეყნის წყარო.';

  @override
  String get bansNoneText =>
      'სატვირთოებისთვის საერთო აკრძალვები არ არის. შეზღუდვები შეიძლება იყოს სახიფათო ტვირთებზე და ცალკეულ მონაკვეთებზე.';

  @override
  String get bansCountries => 'ქვეყნები';

  @override
  String get bansCurrentCountry => 'თქვენ აქ ხართ';

  @override
  String get settingsBaseCountry => 'ფირმის ქვეყანა';

  @override
  String get settingsBaseCountryHint =>
      'სადაც ფირმაა რეგისტრირებული: იქ ზედიზედ ორი შემცირებული კვირეული დასვენება დაუშვებელია';

  @override
  String get baseCountryNotSet => 'არ არის არჩეული';

  @override
  String get baseCountryCardTitle => 'მიუთითეთ ფირმის ქვეყანა';

  @override
  String get baseCountryCardText =>
      'მის გარეშე ვერ შემოწმდება, შეიძლება თუ არა ზედიზედ ორი შემცირებული კვირეული დასვენება, და ვერ დაითვლება სამუშაო დღეები';

  @override
  String get onbBaseCountryRequired => 'გასაგრძელებლად აირჩიეთ ფირმის ქვეყანა';

  @override
  String get weeklyReducedNoBase => 'ფირმის ქვეყანაში — საჭიროა სრული';

  @override
  String get workDaysTitle => 'სამუშაო დღეები';

  @override
  String get workDaysHint =>
      'სამუშაო და დასვენების დღეები — ფირმის ქვეყანაში და საზღვარგარეთ';

  @override
  String workDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'სამუშაო დღე',
      one: 'სამუშაო დღე',
    );
    return '$_temp0';
  }

  @override
  String get workDaysWorking => 'სამუშაო დღე';

  @override
  String get workDaysWeekendsAbroad => 'დასვენების დღეები საზღვარგარეთ';

  @override
  String get workDaysWeekendsAbroadHint =>
      'სამუშაოს გარეშე, დღის ნაწილი მაინც საზღვარგარეთ';

  @override
  String get workDaysWeekendAbroad => 'დასვენების დღე საზღვარგარეთ';

  @override
  String get workDaysWeekendsHome => 'დასვენების დღეები ფირმის ქვეყანაში';

  @override
  String get workDaysWeekendsHomeHint =>
      'სამუშაოს გარეშე, მთელი დღე ფირმის ქვეყანაში';

  @override
  String get workDaysWeekendHome => 'დასვენების დღე ფირმის ქვეყანაში';

  @override
  String get workDaysNoData => 'მონაცემები არ არის';

  @override
  String get workDaysPrevMonth => 'წინა თვე';

  @override
  String get workDaysNextMonth => 'შემდეგი თვე';

  @override
  String get workDaysNoBase =>
      'მიუთითეთ ფირმის ქვეყანა: მის გარეშე დღეები ვერ დაითვლება.';

  @override
  String get workDaysRule =>
      'სამუშაო დღეა დღე მართვით ან სხვა სამუშაოთი, საზღვარგარეთ კი — მზადყოფნითაც. დანარჩენი დღეები დასვენების დღეებია. ქვეყნებს ვიღებთ მთავარ ეკრანზე ცვლებიდან. შეღებილია სამუშაო დღეები, ნაცრისფერი — მონაცემები არ არის.';

  @override
  String get violationsTitle => 'დარღვევები';

  @override
  String get violationsHint => '56 დღის, თქვენი განმარტებებით';

  @override
  String violationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'დარღვევა 56 დღეში',
      one: 'დარღვევა 56 დღეში',
    );
    return '$_temp0';
  }

  @override
  String get violationsPeriod => 'შემოწმების პერიოდი';

  @override
  String get violationsUnexplained => 'განმარტების გარეშე';

  @override
  String get violationsEmpty => '56 დღეში დარღვევები არ არის';

  @override
  String get violationsEmptyText =>
      'ჟურნალის დარღვევები აქ თავისით გამოჩნდება.';

  @override
  String get violationsRule =>
      'გზაზე შემოწმებისას 56 დღის ჩანაწერებს ამოწმებენ — დარღვევა სიაში ამდენ ხანს რჩება. დაურთეთ განმარტება, სანამ მიზეზი გახსოვთ: საცობი, სადგომზე ადგილი არ იყო, დატვირთვა დაგვიანდა. ეს თქვენთვის შეხსენებაა: ინსპექტორი ტაქოგრაფს ამოწმებს, ოფიციალურად კი მიზეზს ხელით წერენ ამონაბეჭდზე.';

  @override
  String violationsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'შემოწმების პერიოდში კიდევ $days დღე',
      one: 'შემოწმების პერიოდში კიდევ $days დღე',
    );
    return '$_temp0';
  }

  @override
  String get violationsActive => 'ახლა';

  @override
  String violationsOver(String time) {
    return 'გადაჭარბება $time';
  }

  @override
  String violationsLate(String time) {
    return 'დაგვიანება $time';
  }

  @override
  String violationsShort(String time) {
    return 'დასვენება დააკლდა: $time';
  }

  @override
  String get violationsNoNote => 'განმარტების გარეშე';

  @override
  String get violationsNoteAdd => 'განმარტების დამატება';

  @override
  String get violationsNoteTitle => 'დარღვევის განმარტება';

  @override
  String get violationsNoteHint => 'მაგალითად: საცობი, სადგომზე ადგილი არ იყო';

  @override
  String get violationsNote => 'განმარტება';

  @override
  String get tachoTitle => 'ტაქოგრაფი Bluetooth-ით';

  @override
  String get tachoHint => 'ბეტა: რეჟიმი და დრო პირდაპირ ტაქოგრაფიდან';

  @override
  String get tachoBeta => 'ბეტა · მხოლოდ წაკითხვა';

  @override
  String get tachoLead =>
      'აპლიკაცია კითხულობს რეჟიმსა და დროს Smart 2 ტაქოგრაფიდან (VDO DTCO 4.1a და უფრო ახალი). არაფერს ინახავს და არაფერს ცვლის ტაქოგრაფში.';

  @override
  String get tachoStepCard => 'ჩადეთ მძღოლის ბარათი ტაქოგრაფში.';

  @override
  String get tachoStepConsent =>
      'ტაქოგრაფის მენიუში დაუშვით ITS მონაცემების გადაცემა: ამის გარეშე ტაქოგრაფის Bluetooth არ ჩაირთვება.';

  @override
  String get tachoStepPair =>
      'ტაქოგრაფზე გახსენით Bluetooth → დაწყვილება. შემდეგ ტელეფონის Bluetooth-ის პარამეტრებში აირჩიეთ ტაქოგრაფი და დაადასტურეთ ერთნაირი 6 ციფრი ტელეფონზეც და ტაქოგრაფზეც.';

  @override
  String get tachoFind => 'ტაქოგრაფის პოვნა';

  @override
  String get tachoSearching => 'ვეძებთ ახლომდებარე ტაქოგრაფს…';

  @override
  String get tachoSearchHint =>
      'ტაქოგრაფი სიაში არ არის? გახსენით ტაქოგრაფზე Bluetooth-ის მენიუ და დაიწყეთ დაკავშირება.';

  @override
  String get tachoShowAll => 'ყველა Bluetooth მოწყობილობა';

  @override
  String get tachoUnnamed => 'უსახელო';

  @override
  String get tachoStop => 'შეჩერება';

  @override
  String tachoConnecting(String name) {
    return 'ვუკავშირდებით: $name…';
  }

  @override
  String get tachoPairHint =>
      'გამოჩნდა 6 ციფრი? შეამოწმეთ, რომ ტელეფონზე და ტაქოგრაფზე ერთნაირია, და დაადასტურეთ ორივეზე.';

  @override
  String get tachoWaiting => 'ველოდებით მონაცემებს ტაქოგრაფიდან…';

  @override
  String get tachoNoConsent =>
      'ტაქოგრაფი მძღოლის მონაცემებს არ გადასცემს. ჩართეთ მის მენიუში მონაცემების გადაცემა (ITS).';

  @override
  String get tachoNoDriverData =>
      'ტაქოგრაფს მძღოლის მონაცემები ჯერ არ გამოუგზავნია.';

  @override
  String get tachoMoving => 'მოძრაობს';

  @override
  String get tachoStanding => 'დგას';

  @override
  String get tachoModeUnknown => 'რეჟიმი უცნობია';

  @override
  String get tachoCoDriver => 'მეორე მძღოლი';

  @override
  String get tachoCurrentActivity => 'რეჟიმი გრძელდება';

  @override
  String get tachoLeftSection => 'დარჩა';

  @override
  String get tachoUntilDailyRest => 'დღიურ დასვენებამდე';

  @override
  String get tachoUntilWeeklyRest => 'კვირეულ დასვენებამდე';

  @override
  String get tachoShiftLeft => 'მართვა ცვლაში';

  @override
  String get tachoWeekLeft => 'მართვა კვირაში';

  @override
  String get tachoNote =>
      'ციფრები ტაქოგრაფიდანაა და ყოველ რამდენიმე წამში ახლდება. სანამ კავშირი არის, TachoGo-ს ჟურნალში რეჟიმი ტაქოგრაფის მიხედვით იცვლება.';

  @override
  String get tachoDisconnect => 'გათიშვა';

  @override
  String get tachoNoPermission =>
      'დაუშვით ახლომდებარე მოწყობილობებზე წვდომა: მის გარეშე ტელეფონი ტაქოგრაფს ვერ იპოვის.';

  @override
  String get tachoAllow => 'დაშვება';

  @override
  String get tachoBluetoothOff => 'ტელეფონზე Bluetooth გამორთულია.';

  @override
  String get tachoTurnOn => 'Bluetooth-ის ჩართვა';

  @override
  String get tachoLocationOff =>
      'ამ ტელეფონზე Bluetooth-ის ძებნა მხოლოდ ჩართული მდებარეობით მუშაობს.';

  @override
  String get tachoUnsupported =>
      'ეს ტელეფონი Bluetooth LE-ს არ უჭერს მხარს: ტაქოგრაფთან დაკავშირება ვერ მოხერხდება.';

  @override
  String get tachoRetry => 'ხელახლა ცდა';

  @override
  String get tachoFailScan => 'ძებნა ვერ დაიწყო.';

  @override
  String get tachoFailUnsupported => 'ეს მოწყობილობა არ არის მხარდაჭერილი.';

  @override
  String get tachoFailLost => 'ტაქოგრაფთან კავშირი გაწყდა.';

  @override
  String get tachoLogTitle => 'გაცვლის ჟურნალი · დეველოპერის ვერსია';

  @override
  String get tachoLogEmpty => 'ჯერ ცარიელია: დაიწყეთ ტაქოგრაფის ძებნა.';

  @override
  String get tachoLogCopy => 'ჟურნალის კოპირება';

  @override
  String get tachoLogCopied => 'ჟურნალი დაკოპირდა — ჩასვით შეტყობინებაში.';

  @override
  String get tachoFailPairing =>
      'დაწყვილება არ დასრულდა. ტელეფონის Bluetooth-ის პარამეტრებში წაშალეთ ტაქოგრაფი, ტაქოგრაფზე ისევ გახსენით Bluetooth → დაწყვილება და აირჩიეთ ტაქოგრაფი ტელეფონზე. ზედიზედ ნუ გაიმეორებთ: თუ არ გამოვიდა, დაელოდეთ რამდენიმე წუთს.';

  @override
  String get tachoStepConnect =>
      'როცა ტაქოგრაფის ეკრანზე Bluetooth-ის ნიშანი გამოჩნდება, დააჭირეთ ქვემოთ ღილაკს და აირჩიეთ ტაქოგრაფი.';

  @override
  String get tachoFailNotBonded =>
      'ტელეფონი ჯერ არ არის დაწყვილებული ტაქოგრაფთან. ტაქოგრაფზე გახსენით Bluetooth → დაწყვილება, შემდეგ ტელეფონის Bluetooth-ის პარამეტრებში აირჩიეთ ტაქოგრაფი და დაადასტურეთ 6 ციფრი ორივეზე. ამის შემდეგ დაბრუნდით აქ.';

  @override
  String get tachoOpenBluetooth => 'Bluetooth-ის პარამეტრები';

  @override
  String get tachoLinkTitle => 'რეჟიმი — ტაქოგრაფიდან';

  @override
  String tachoLinkHint(String name) {
    return '$name: რეჟიმი ტაქოგრაფზე შეცვალეთ — აპი თავად გადაერთვება.';
  }

  @override
  String get tachoCardRead => 'ბარათის წაკითხვა';

  @override
  String get tachoCardConfirmTitle => 'წავიკითხოთ ბარათი ტაქოგრაფით?';

  @override
  String get tachoCardConfirmText =>
      'ტაქოგრაფი ბარათზე მონიშნავს, რომ ის დღეს წაიკითხეს, და წაკითხვის შეხსენებამდე 28 დღის თვლას თავიდან დაიწყებს.';

  @override
  String tachoCardReading(int kb) {
    return 'ბარათს ვკითხულობთ… $kb KB';
  }

  @override
  String get tachoCardKeep =>
      'წაკითხვის დროს ბარათი არ ამოიღოთ და ტაქოგრაფს არ შეეხოთ.';

  @override
  String tachoCardDone(int kb) {
    return 'ბარათი წაკითხულია: $kb KB.';
  }

  @override
  String get tachoCardNotNow =>
      'ბარათის წაკითხვა შეიძლება მხოლოდ დგომისას, როცა ტაქოგრაფში მძღოლის ერთი ბარათია, და არა 00:00-სა და 12:00 UTC-ის ახლოს.';

  @override
  String get tachoCardFailed =>
      'წაკითხვა ვერ მოხერხდა. ტაქოგრაფმა შეიძლება უკვე მონიშნა წაკითხვა ბარათზე — სცადეთ მოგვიანებით.';

  @override
  String get tachoCardShare => 'ბარათის ფაილის გაზიარება';

  @override
  String get tachoReconcile => 'ჟურნალთან შედარება';

  @override
  String get tachoReconcileTitle => 'ბარათთან შედარება';

  @override
  String tachoReconcileSummary(int days, int same, int diff) {
    return 'დღე-ღამე: $days · ემთხვევა: $same · განსხვავებით: $diff';
  }

  @override
  String get tachoReconcileCard => 'ბარათი';

  @override
  String get tachoReconcileSame => 'ემთხვევა';

  @override
  String tachoReconcileDiff(String time) {
    return 'სხვაობა $time';
  }

  @override
  String get tachoReconcileEmpty =>
      'TachoGo-ს ჟურნალში ბარათზე არსებული დღეების ჩანაწერები არ არის.';

  @override
  String get tachoReconcileError => 'ბარათის ფაილი ვერ წაიკითხა.';

  @override
  String get tachoImport => 'ჟურნალში გადატანა';

  @override
  String get tachoImportTitle => 'გადავიტანოთ ბარათის მონაცემები ჟურნალში?';

  @override
  String tachoImportText(String holder, String from, String until) {
    return '$holder. TachoGo-ს ჩანაწერები $from-დან $until-მდე ბარათის მონაცემებით შეიცვლება. სადაც ბარათმა რეჟიმი არ იცის, ჟურნალის ჩანაწერები დარჩება, სადაც ცარიელია — დასვენება. ძველი ჩანაწერები შეინახება: მათი დაბრუნება შეიძლება.';
  }

  @override
  String tachoImportHolder(String name, String number) {
    return '$name, ბარათი …$number';
  }

  @override
  String get tachoImportUnknownHolder => 'ბარათი მფლობელის მონაცემების გარეშე';

  @override
  String get tachoImportDone => 'ბარათის მონაცემები ჟურნალში გადატანილია.';

  @override
  String get tachoImportUndo => 'ძველი მდგომარეობის დაბრუნება';

  @override
  String get tachoImportUndone => 'ჟურნალი ძველ მდგომარეობას დაუბრუნდა.';

  @override
  String get tachoImportForeign =>
      'ეს სხვა მძღოლის ბარათია: ჟურნალი სხვა ბარათზეა მიბმული. შედარების ნახვა შეიძლება, გადატანა — არა.';

  @override
  String get tachoReconcileImportNote =>
      'ბარათი ჟურნალზე მთავარია: მას ინსპექტორი ხედავს. „ჟურნალში გადატანა“ ბოლო 56 დღის TachoGo-ს ჩანაწერებს ბარათის მონაცემებით შეცვლის.';

  @override
  String get tachoMakerTitle => 'თქვენი ტაქოგრაფი';

  @override
  String get tachoSeStepConsent =>
      'როცა ტაქოგრაფი გკითხავთ, შეიძლება თუ არა პირადი მონაცემების გადაცემა, უპასუხეთ „დიახ“. თუ „არა“ უპასუხეთ — მენიუ: პარამეტრები → მძღოლის თანხმობა.';

  @override
  String get tachoSeStepBluetooth =>
      'ტაქოგრაფის მენიუში ჩართეთ Bluetooth: პარამეტრები → Bluetooth → Bluetooth-ის ჩართვა.';

  @override
  String get tachoSeStepPair =>
      'იქვე აირჩიეთ „ახალი მოწყობილობის დაწყვილება“: დაწყვილებისთვის 5 წუთი გაქვთ. ტელეფონის Bluetooth-ის პარამეტრებში აირჩიეთ SE5000-… და დაადასტურეთ დაწყვილება ტელეფონზეც და ტაქოგრაფზეც.';

  @override
  String get tachoSeStepConnect =>
      'როცა ტაქოგრაფი აჩვენებს, რომ დაწყვილება დასრულდა, დააჭირეთ ქვემოთ ღილაკს და აირჩიეთ ტაქოგრაფი.';

  @override
  String get tachoSeFailNotBonded =>
      'ტელეფონი ჯერ არ არის დაწყვილებული ტაქოგრაფთან. ტაქოგრაფის მენიუში: პარამეტრები → Bluetooth → ახალი მოწყობილობის დაწყვილება, შემდეგ 5 წუთში აირჩიეთ ტაქოგრაფი ტელეფონის Bluetooth-ის პარამეტრებში. ამის შემდეგ დაბრუნდით აქ.';

  @override
  String get tachoSeFailPairing =>
      'დაწყვილება არ დასრულდა. წაშალეთ ტაქოგრაფი ტელეფონის Bluetooth-ის პარამეტრებში, ტელეფონი კი — ტაქოგრაფის მოწყობილობების სიიდან, და ხელახლა დააწყვილეთ. მძღოლის ბარათის შეცვლის შემდეგ დაწყვილება თავიდან არის საჭირო.';

  @override
  String get tachoUnverified =>
      'ეს ტაქოგრაფი TachoGo-სთან ჯერ არ არის შემოწმებული: მონაცემებს გაჩვენებთ, მაგრამ მათით ჟურნალს არ ვაწარმოებთ. შეადარეთ ციფრები ტაქოგრაფის ეკრანს; თუ რამე არასწორია, შეგვატყობინეთ პრობლემის შესახებ.';

  @override
  String get tachoSoftware => 'პროგრამის ვერსია';

  @override
  String tachoUpdateNeeded(String model) {
    return 'ტაქოგრაფის პროგრამა უნდა განახლდეს $model-მდე.';
  }

  @override
  String get iosLocationUsage =>
      'TachoGo თავად ჩართავს „მართვას“, როცა მანქანა დაიძრება, და „სხვა სამუშაოს“ — გაჩერების შემდეგ. კოორდინატები არ ინახება და არ იგზავნება — მოძრაობის დასადგენად საჭიროა მხოლოდ სიჩქარე.';

  @override
  String get iosBluetoothUsage =>
      'TachoGo ტაქოგრაფს Bluetooth-ით უკავშირდება და მისგან კითხულობს რეჟიმს, დროსა და მძღოლის ბარათის მონაცემებს. ტაქოგრაფში არაფერი იცვლება.';
}
