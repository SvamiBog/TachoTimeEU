// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'TachoGo';

  @override
  String get navHome => 'Start';

  @override
  String get navJournal => 'Protokoll';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get navMore => 'Mehr';

  @override
  String get close => 'Schließen';

  @override
  String get back => 'Zurück';

  @override
  String ofLimit(String limit) {
    return 'von $limit';
  }

  @override
  String get premiumLock => 'In Premium verfügbar';

  @override
  String hoursShort(int hours) {
    return '$hours Std.';
  }

  @override
  String daysShort(int days) {
    return '$days T.';
  }

  @override
  String spokenHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Stunden',
      one: '$count Stunde',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Minuten',
      one: '$count Minute',
    );
    return '$_temp0';
  }

  @override
  String spokenOverrun(String duration) {
    return 'Überschreitung $duration';
  }

  @override
  String get modeDriving => 'Lenken';

  @override
  String get modeRest => 'Ruhe';

  @override
  String get modeWork => 'Arbeit';

  @override
  String get modeWorkFull => 'Andere Arbeit';

  @override
  String get modeAvailability => 'Bereitschaft';

  @override
  String get modeNone => 'Kein Modus gewählt';

  @override
  String modeSince(String time) {
    return 'seit $time';
  }

  @override
  String get switchFailed =>
      'Modus wurde nicht umgeschaltet. Bitte erneut versuchen.';

  @override
  String homeShiftSince(String date, String time) {
    return '$date · Schicht seit $time';
  }

  @override
  String homeNoShift(String date) {
    return '$date · Schicht nicht begonnen';
  }

  @override
  String get homeLoadError =>
      'Das Protokoll konnte nicht geöffnet werden. Starten Sie die App neu — wenn das nicht hilft, schreiben Sie uns über „Mehr“.';

  @override
  String get heroUntilBreak => 'Bis zur Pause';

  @override
  String get heroBreak => 'Pause';

  @override
  String get heroDailyRest => 'Tägliche Ruhezeit';

  @override
  String get heroWeeklyRest => 'Wöchentliche Ruhezeit';

  @override
  String heroContinuousOf(String time, String limit) {
    return 'ohne Pause $time von $limit';
  }

  @override
  String get heroOffDutyHint =>
      'Schicht beendet. Die nächste beginnt mit jedem Modus außer Ruhe.';

  @override
  String get bannerBreakNeeded45 => 'Pause von 45 Min. oder 15 + 30 nötig';

  @override
  String get bannerBreakNeeded30 => 'Zweiter Teil der Pause nötig: 30 Min.';

  @override
  String bannerOnBreak(String time, int required) {
    return 'Pause $time von $required Min.';
  }

  @override
  String bannerBreakCounted(String limit) {
    return 'Pause angerechnet — Sie dürfen $limit lenken';
  }

  @override
  String get sectionAlerts => 'Warnungen';

  @override
  String get sectionToday => 'Heute';

  @override
  String get sectionRest => 'Ruhe';

  @override
  String get sectionWeek => 'Woche';

  @override
  String get rowContinuous => 'Lenken ohne Pause';

  @override
  String get chipBreakSoon => 'Pause bald';

  @override
  String get chipExceeded => 'überschritten';

  @override
  String get chipLimiting => 'endet zuerst';

  @override
  String get chipShiftSoon => 'Ende bald';

  @override
  String get chipLimitSoon => 'Limit bald';

  @override
  String get chipRestSoon => 'Ruhe bald';

  @override
  String chipTimes(int hours, int count) {
    return '$hours Std. ×$count';
  }

  @override
  String limitOf(String limit) {
    return 'Limit $limit';
  }

  @override
  String leftUntil(String left, String time) {
    return 'noch $left → $time';
  }

  @override
  String left(String left) {
    return 'noch $left';
  }

  @override
  String limitLeft(int hours, String left) {
    return '$hours Std.: noch $left';
  }

  @override
  String limitLeftUntil(int hours, String left, String time) {
    return '$hours Std.: noch $left → $time';
  }

  @override
  String limitUntil(int hours, String time) {
    return '$hours Std. → $time';
  }

  @override
  String get rowWorkday => 'Arbeitstag';

  @override
  String get workdayNoShift => 'Schicht nicht begonnen';

  @override
  String workdayElapsed(String time) {
    return 'vergangen $time';
  }

  @override
  String workdayLeftTo(int hours) {
    return 'noch bis $hours Std.';
  }

  @override
  String get rowDailyDriving => 'Tageslenkzeit';

  @override
  String get rowBreak => 'Pause';

  @override
  String breakTaken(int minutes, String time) {
    return '$minutes Min. um $time genommen';
  }

  @override
  String breakStillNeeded(int minutes) {
    return 'noch $minutes Min.';
  }

  @override
  String get breakNotTaken => 'Noch keine Pause';

  @override
  String breakResting(String time, int required) {
    return 'Jetzt Pause $time von $required Min.';
  }

  @override
  String get rowDailyRest => 'Tägliche Ruhezeit';

  @override
  String get dailyRestCaption => '11 Std. regelmäßig · 9 Std. reduziert';

  @override
  String get dailyRestSplit => '3 + 9';

  @override
  String get rowWeeklyRest => 'Wöchentliche Ruhezeit';

  @override
  String get weeklyRestCaption => '45 Std. regelmäßig · 24 Std. reduziert';

  @override
  String get chipReducedAvailable => '24 Std. möglich';

  @override
  String get chipReducedUnavailable => 'nur 45 Std.';

  @override
  String get statusNotStarted => 'nicht begonnen';

  @override
  String statusInProgress(String time) {
    return 'läuft $time';
  }

  @override
  String statusBy(String when) {
    return 'bis $when';
  }

  @override
  String get statusNoData => 'keine Daten';

  @override
  String get rowWeeklyDriving => 'Wochenlenkzeit';

  @override
  String get rowFortnightDriving => 'Lenkzeit in 2 Wochen';

  @override
  String get rowWorkWeek => 'Arbeitswoche';

  @override
  String workWeekSince(String since) {
    return 'seit $since';
  }

  @override
  String get workWeekUnknown =>
      'Keine Daten zur vorherigen wöchentlichen Ruhezeit';

  @override
  String get workWeekRestEnd => 'Ende der wöchentlichen Ruhezeit';

  @override
  String workWeekDeadline(int hours) {
    return '$hours Std. — wöchentliche Ruhezeit beginnen';
  }

  @override
  String get workWeekOnRest =>
      'Die wöchentliche Ruhezeit läuft: Die neue Arbeitswoche beginnt danach.';

  @override
  String get workWeekShifts => 'Schichten der Arbeitswoche';

  @override
  String get workWeekNoShifts =>
      'Seit der wöchentlichen Ruhezeit noch keine Schichten';

  @override
  String get workWeekRule =>
      'Die wöchentliche Ruhezeit muss spätestens 144 Std. (6 Tage) nach dem Ende der letzten beginnen.';

  @override
  String get cardTitle => 'Fahrerkarte auslesen';

  @override
  String cardCaption(String last, String due) {
    return 'zuletzt $last · bis $due';
  }

  @override
  String get cardNever => 'Letztes Auslesen eintragen';

  @override
  String cardSheetLast(String date) {
    return 'Zuletzt ausgelesen: $date';
  }

  @override
  String get cardSheetNever => 'Noch kein Auslesen eingetragen.';

  @override
  String get cardSheetRule =>
      'Die Fahrerkarte muss mindestens alle 28 Tage ausgelesen werden.';

  @override
  String get cardMarkToday => 'Heute ausgelesen';

  @override
  String get cardMarked => 'Auslesen eingetragen';

  @override
  String get workdayStart => 'Schichtbeginn';

  @override
  String workdayRegular(int hours) {
    return '$hours Std. — normaler Tag';
  }

  @override
  String workdayRegularHint(String left) {
    return 'danach regelmäßige Ruhezeit 11 Std. · noch $left';
  }

  @override
  String workdayExtended(int hours) {
    return '$hours Std. — verlängerter Tag';
  }

  @override
  String workdayExtendedHint(int count) {
    return 'danach reduzierte Ruhezeit 9 Std. · noch ×$count';
  }

  @override
  String get workdayRule =>
      'Die Ruhezeit muss spätestens 24 Std. nach Schichtbeginn enden. Auf 9 Std. reduzieren dürfen Sie sie höchstens dreimal zwischen zwei wöchentlichen Ruhezeiten.';

  @override
  String get dailyRestOngoing => 'Ruhezeit läuft';

  @override
  String get dailyRestStartBy => 'Ruhezeit spätestens beginnen';

  @override
  String dailyRestReducedBy(int hours, String time) {
    return 'reduziert $hours Std. — bis $time';
  }

  @override
  String get dailyRestOptions => 'Wie lange ruhen';

  @override
  String dailyRestMilestone(int hours, String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'split': 'erster Teil der aufgeteilten Ruhezeit',
      'reduced': 'reduziert',
      'other': 'regelmäßig',
    });
    return '$hours Std. — $_temp0';
  }

  @override
  String get dailyRestReached => 'erreicht';

  @override
  String dailyRestLeftCount(String left, int count) {
    return 'noch $left · noch ×$count';
  }

  @override
  String get dailyRestNoReduced =>
      'bis zur wöchentlichen Ruhezeit keine Reduzierungen mehr';

  @override
  String get dailyRestSplitHint =>
      'danach Ruhezeit ab 9 Std. — insgesamt ab 12 Std.';

  @override
  String get dailyRestStartLatest => 'spätestens beginnen';

  @override
  String dailyRestStartLatestCount(int count) {
    return 'spätestens beginnen · noch ×$count';
  }

  @override
  String get dailyRestInShift =>
      'Unter 9 Std. ist es eine Pause in der Schicht, ab 9 Std. tägliche Ruhezeit. Feierabend? Tippen Sie auf „Tag beenden“.';

  @override
  String get dailyRestRule =>
      'Regelmäßige Ruhezeit: 11 Std. am Stück. Reduziert: 9 Std., bis zu dreimal zwischen zwei wöchentlichen Ruhezeiten. Aufgeteilt: 3 + 9 Std. Die Ruhezeit muss spätestens 24 Std. nach Schichtbeginn enden.';

  @override
  String get drivingCorrect => 'Tageslenkzeit korrigieren';

  @override
  String get drivingUsedUp => 'vollständig genutzt';

  @override
  String drivingExtensionsLeft(int count) {
    return 'zweimal pro Woche · noch ×$count';
  }

  @override
  String get drivingNoExtensions => 'Verlängerungen dieser Woche aufgebraucht';

  @override
  String get drivingDailyRule =>
      'Zwischen zwei täglichen Ruhezeiten höchstens 9 Std. am Steuer, zweimal pro Woche 10 Std. Die Woche beginnt montags um 00:00.';

  @override
  String drivingWeekSince(String date) {
    return 'Woche ab $date';
  }

  @override
  String drivingWeekLimit(int hours) {
    return '$hours Std. — pro Woche';
  }

  @override
  String drivingFortnightLimit(int hours) {
    return '$hours Std. — in zwei Wochen';
  }

  @override
  String drivingFortnightHint(String previous, String left) {
    return 'Vorwoche $previous · noch $left';
  }

  @override
  String drivingFortnightLimits(String left) {
    return 'Die Zwei-Wochen-Grenze endet früher: diese Woche noch $left.';
  }

  @override
  String get drivingWeekShifts => 'Schichten der Woche';

  @override
  String get drivingNoShifts => 'Diese Woche noch keine Schichten';

  @override
  String get drivingWeekRule =>
      'Bis zu 56 Std. Lenkzeit pro Woche und 90 Std. in zwei aufeinanderfolgenden Wochen. Die Woche läuft von Montag 00:00 bis Sonntag 24:00.';

  @override
  String get drivingCanDrive => 'Verbleibende Lenkzeit';

  @override
  String drivingStop(String stop) {
    String _temp0 = intl.Intl.selectLogic(stop, {
      'breakDue': 'bis zur Pause',
      'workday': 'bis zum Ende des Arbeitstags',
      'daily': 'bis zur Grenze der Tageslenkzeit',
      'weekly': 'bis zur Wochengrenze',
      'fortnight': 'bis zur Zwei-Wochen-Grenze',
      'other': 'bis zur Grenze',
    });
    return '$_temp0';
  }

  @override
  String drivingStopped(String stop) {
    String _temp0 = intl.Intl.selectLogic(stop, {
      'breakDue': 'Pause nötig',
      'workday': 'Arbeitstag ist vorbei',
      'daily': 'Tageslenkzeit ausgeschöpft',
      'weekly': 'Wochenlenkzeit ausgeschöpft',
      'fortnight': 'Lenkzeit für zwei Wochen ausgeschöpft',
      'other': 'Grenze ausgeschöpft',
    });
    return '$_temp0';
  }

  @override
  String get drivingContinuousNow => 'Am Steuer ohne Pause';

  @override
  String drivingBreakDue(String time) {
    return '$time — Pause fällig';
  }

  @override
  String get drivingThisShift => 'In dieser Schicht';

  @override
  String get drivingThisWeek => 'Diese Woche';

  @override
  String get workdayEndDay => 'Tag beenden';

  @override
  String get workdayEndDayHint =>
      'Die Ruhezeit beginnt jetzt und beendet die Schicht, auch wenn sie kürzer als 9 Std. ist.';

  @override
  String get endDayDriving => 'Lenkzeit heute';

  @override
  String get endDayDrivingHint =>
      'Wie lange waren Sie heute insgesamt am Steuer? Die Summe genügt.';

  @override
  String todayDate(String date) {
    return 'Heute, $date';
  }

  @override
  String infrArticle(String regulation, String article) {
    return 'EU $regulation · Art. $article';
  }

  @override
  String get infrContinuousExceededTitle => 'Lenken ohne Pause überschritten';

  @override
  String infrContinuousExceededText(String limit, String time, int required) {
    return 'Lenken ohne Pause länger als $limit um $time. Halten Sie an und machen Sie $required Min. Pause.';
  }

  @override
  String get infrBreakSoonTitle => 'Pause bald';

  @override
  String infrBreakSoonText(String limit, String time, int required) {
    return 'Bis zum Limit von $limit bleiben $time. Pause von $required Min. nötig.';
  }

  @override
  String get infrDailyDriveExceededTitle => 'Tageslenkzeit überschritten';

  @override
  String infrDailyDriveExceededText(String limit, String time) {
    return 'Mehr als $limit um $time. Beginnen Sie die tägliche Ruhezeit.';
  }

  @override
  String get infrDailyDriveSoonTitle => 'Tageslenkzeit fast erreicht';

  @override
  String infrDailyDriveSoonText(String limit, String time) {
    return 'Bis zum Limit von $limit bleiben $time.';
  }

  @override
  String get infrExtensionInUseTitle => 'Verlängerung auf 10 Std. läuft';

  @override
  String infrExtensionInUseText(int count) {
    return 'Verbleibende Verlängerungen diese Woche: $count.';
  }

  @override
  String get infrShiftExceededTitle => 'Arbeitstag überschritten';

  @override
  String infrShiftExceededText(String limit, String time) {
    return 'Schicht länger als $limit um $time. Beginnen Sie die tägliche Ruhezeit.';
  }

  @override
  String get infrShiftSoonTitle => 'Arbeitstag endet bald';

  @override
  String infrShiftSoonText(String time) {
    return 'Beginnen Sie die tägliche Ruhezeit spätestens in $time.';
  }

  @override
  String get infrWeeklyDriveExceededTitle => 'Wochenlenkzeit überschritten';

  @override
  String infrWeeklyDriveExceededText(String limit, String time) {
    return 'Mehr als $limit um $time.';
  }

  @override
  String get infrWeeklyDriveSoonTitle => 'Wochenlenkzeit fast erreicht';

  @override
  String infrWeeklyDriveSoonText(String limit, String time) {
    return 'Bis $limit bleiben $time.';
  }

  @override
  String get infrFortnightDriveExceededTitle =>
      'Lenkzeit in zwei Wochen überschritten';

  @override
  String infrFortnightDriveExceededText(String limit, String time) {
    return 'Mehr als $limit um $time.';
  }

  @override
  String get infrFortnightDriveSoonTitle =>
      'Lenkzeit in zwei Wochen fast erreicht';

  @override
  String infrFortnightDriveSoonText(String limit, String time) {
    return 'Bis $limit bleiben $time.';
  }

  @override
  String get infrWeeklyRestOverdueTitle => 'Wöchentliche Ruhezeit überfällig';

  @override
  String infrWeeklyRestOverdueText(String time) {
    return 'Seit der letzten wöchentlichen Ruhezeit sind mehr als 144 Std. vergangen — um $time.';
  }

  @override
  String get infrWeeklyRestSoonTitle => 'Wöchentliche Ruhezeit bald';

  @override
  String infrWeeklyRestSoonText(String time) {
    return 'Beginnen Sie die wöchentliche Ruhezeit spätestens in $time.';
  }

  @override
  String get infrWeeklyRestContinueTitle => 'Ruhezeit nicht unterbrechen';

  @override
  String infrWeeklyRestContinueText(String time) {
    return 'Die Frist für die wöchentliche Ruhezeit ist abgelaufen. Ruhen Sie noch $time, damit die Ruhezeit als wöchentliche gilt.';
  }

  @override
  String get infrCompensationSoonTitle => 'Ausgleichsfrist bald';

  @override
  String infrCompensationSoonText(String time, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tagen',
      one: '$days Tag',
    );
    return 'Hängen Sie $time an eine Ruhezeit von mindestens 9 Std. an. Frist in $_temp0.';
  }

  @override
  String get infrCompensationOverdueTitle => 'Ausgleich überfällig';

  @override
  String infrCompensationOverdueText(String time, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage',
      one: '$days Tag',
    );
    return 'Der Ausgleich von $time für die reduzierte wöchentliche Ruhezeit wurde nicht genommen. Verspätung — $_temp0.';
  }

  @override
  String get infrReducedRestsExceededTitle => 'Zu viele reduzierte Ruhezeiten';

  @override
  String infrReducedRestsExceededText(int count) {
    return 'Reduzierte Ruhezeiten seit der wöchentlichen: $count, erlaubt sind 3.';
  }

  @override
  String get infrReducedWeeklyRestWithoutRightTitle =>
      'Diese Ruhezeit durfte nicht reduziert werden';

  @override
  String infrReducedWeeklyRestWithoutRightText(String time) {
    return 'Die letzte wöchentliche Ruhezeit hätte regelmäßig sein müssen: 45 Std. Es fehlten $time.';
  }

  @override
  String get infrFullWeeklyRestRequiredTitle =>
      'Regelmäßige wöchentliche Ruhezeit nötig';

  @override
  String infrFullWeeklyRestRequiredText(String time) {
    return 'Diesmal keine Verkürzung: Ruhen Sie die vollen 45 Std. Noch $time.';
  }

  @override
  String get infrCardOverdueTitle => 'Auslesen der Karte überfällig';

  @override
  String infrCardOverdueText(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tagen',
      one: '$days Tag',
    );
    return 'Die Frist von 28 Tagen ist seit $_temp0 abgelaufen.';
  }

  @override
  String get infrCardSoonTitle => 'Karte bald auslesen';

  @override
  String infrCardSoonText(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage',
      one: '$days Tag',
    );
    return 'Noch $_temp0.';
  }

  @override
  String get ferryTitle => 'Fähre / Zug';

  @override
  String get ferryHint =>
      'Die Ruhezeit darf bis zu zweimal unterbrochen werden, insgesamt höchstens 1 Std.. Solange die Fähre fährt, schaltet sich Lenken nicht von selbst ein.';

  @override
  String get ferryOn => 'Fähre';

  @override
  String breakHero(String limit) {
    return 'Pause nach $limit Lenken';
  }

  @override
  String breakPartDone(int minutes) {
    return '$minutes Min. ✓';
  }

  @override
  String breakPart(int minutes) {
    return '$minutes Min.';
  }

  @override
  String breakPartLeft(int minutes) {
    return '$minutes Min. — noch offen';
  }

  @override
  String breakFirstTaken(String from, String to) {
    return 'Erster Teil genommen $from–$to';
  }

  @override
  String get breakNone => 'Pause von 45 Min. am Stück oder 15 + 30 Min. nötig.';

  @override
  String get breakSplitTitle => 'Geteilte Pause 15 + 30';

  @override
  String get breakSplitText =>
      'Zuerst mindestens 15 Min., dann mindestens 30 Min., nur in dieser Reihenfolge. Beide Teile werden automatisch angerechnet.';

  @override
  String get breakStart => 'Pause beginnen';

  @override
  String get breakOngoing => 'Pause läuft';

  @override
  String get weeklyStartBy => 'Spätestens beginnen';

  @override
  String weeklyInTime(String left) {
    return 'in $left — Ende der Arbeitswoche (144 Std.)';
  }

  @override
  String weeklyOverdue(String time) {
    return 'Verspätung $time';
  }

  @override
  String get weeklyOngoing => 'Wöchentliche Ruhezeit läuft';

  @override
  String get weeklyUnknown =>
      'Keine Daten zur vorherigen wöchentlichen Ruhezeit. Die Frist erscheint nach einer Ruhezeit ab 24 Std.';

  @override
  String get weeklyNext => 'Nächste Ruhezeit';

  @override
  String get weeklyFull => 'Regelmäßig';

  @override
  String get weeklyFullHint => 'nicht in der Kabine';

  @override
  String get weeklyReduced => 'Reduziert';

  @override
  String get weeklyReducedYes => 'möglich · mit Ausgleich';

  @override
  String get weeklyReducedNo => 'nicht möglich — regelmäßige nötig';

  @override
  String get weeklyHistory => 'Verlauf';

  @override
  String weeklyPrevious(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'full': 'regelmäßig',
      'reduced': 'reduziert',
      'other': 'unzureichend',
    });
    return 'Vorherige · $_temp0';
  }

  @override
  String get weeklyNow => 'jetzt';

  @override
  String get weeklyCompensation => 'Ausgleichsschuld';

  @override
  String get weeklyCompensationNone => 'keine';

  @override
  String weeklyCompensationValue(String time, String date) {
    return '$time bis $date';
  }

  @override
  String weeklyCompensationFor(String date) {
    return 'für die Ruhezeit vom $date';
  }

  @override
  String weeklyTwoReducedNote(String debt, String total) {
    return 'Zwei reduzierte hintereinander ergeben eine Schuld von $debt. Sie wird am Stück direkt vor der nächsten wöchentlichen Ruhezeit genommen: zusammen $total Ruhe am Stück.';
  }

  @override
  String weeklyCompensationForTwo(String first, String second) {
    return 'für die Ruhezeiten vom $first und $second';
  }

  @override
  String compensationTogetherWith(String date) {
    return 'zusammen mit der Ruhezeit vom $date';
  }

  @override
  String get weeklyMobilityOn =>
      'Mobilitätspaket: Im grenzüberschreitenden Verkehr dürfen Sie zwei reduzierte wöchentliche Ruhezeiten nacheinander nehmen, wenn beide außerhalb des Unternehmenslandes liegen. Der Ausgleich erfolgt bis zum Ende der dritten Woche.';

  @override
  String get weeklyMobilityOff =>
      'Der Ausgleich für eine reduzierte wöchentliche Ruhezeit wird bis zum Ende der dritten Woche an eine Ruhezeit von mindestens 9 Std. angehängt.';

  @override
  String get weeklyStartRest => 'Ruhezeit beginnen';

  @override
  String get countryTitle => 'Land wählen';

  @override
  String countryChip(String start, String end) {
    return 'Startland $start, Zielland $end. Ändern';
  }

  @override
  String countryChipNoEnd(String start) {
    return 'Startland $start, Zielland nicht gewählt. Ändern';
  }

  @override
  String get countryChipNone => 'Kein Land für die Schicht gewählt. Wählen';

  @override
  String countryStartTab(String code) {
    return 'Beginn · $code';
  }

  @override
  String countryEndTab(String code) {
    return 'Ende · $code';
  }

  @override
  String get countryNextShift => 'Land der nächsten Schicht';

  @override
  String get countrySearch => 'Land oder Kennzeichen';

  @override
  String get countryFrequent => 'Häufig verwendet';

  @override
  String get countryClearEnd => 'Nicht angeben';

  @override
  String get countryNotFound => 'Nichts gefunden';

  @override
  String get countryFooter =>
      'Das Land bei Beginn und Ende der Schicht gibt der Fahrer in den Fahrtenschreiber ein.';

  @override
  String countryName(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'A': 'Österreich',
      'AL': 'Albanien',
      'AND': 'Andorra',
      'ARM': 'Armenien',
      'AZ': 'Aserbaidschan',
      'B': 'Belgien',
      'BG': 'Bulgarien',
      'BIH': 'Bosnien und Herzegowina',
      'BY': 'Belarus',
      'CH': 'Schweiz',
      'CY': 'Zypern',
      'CZ': 'Tschechien',
      'D': 'Deutschland',
      'DK': 'Dänemark',
      'E': 'Spanien',
      'EST': 'Estland',
      'F': 'Frankreich',
      'FIN': 'Finnland',
      'FL': 'Liechtenstein',
      'GE': 'Georgien',
      'GR': 'Griechenland',
      'H': 'Ungarn',
      'HR': 'Kroatien',
      'I': 'Italien',
      'IRL': 'Irland',
      'IS': 'Island',
      'KZ': 'Kasachstan',
      'L': 'Luxemburg',
      'LT': 'Litauen',
      'LV': 'Lettland',
      'M': 'Malta',
      'MC': 'Monaco',
      'MD': 'Moldau',
      'MK': 'Nordmazedonien',
      'MNE': 'Montenegro',
      'N': 'Norwegen',
      'NL': 'Niederlande',
      'P': 'Portugal',
      'PL': 'Polen',
      'RO': 'Rumänien',
      'RSM': 'San Marino',
      'RUS': 'Russland',
      'S': 'Schweden',
      'SK': 'Slowakei',
      'SLO': 'Slowenien',
      'SRB': 'Serbien',
      'TJ': 'Tadschikistan',
      'TM': 'Turkmenistan',
      'TR': 'Türkei',
      'UA': 'Ukraine',
      'UK': 'Vereinigtes Königreich',
      'UZ': 'Usbekistan',
      'V': 'Vatikanstadt',
      'other': '$code',
    });
    return '$_temp0';
  }

  @override
  String get journalExport => 'Bericht exportieren';

  @override
  String get journalCurrent => 'aktuell';

  @override
  String get journalDriving => 'Lenken';

  @override
  String get journalFortnight => 'In 2 Wo.';

  @override
  String journalOf(int limit) {
    return 'von $limit';
  }

  @override
  String get journalCollapsedDriving => 'Lenken';

  @override
  String journalWeekSpoken(String range, String driving, String fortnight) {
    return 'Woche $range. Lenken $driving von 56 Std., in zwei Wochen $fortnight von 90 Std.';
  }

  @override
  String get journalShift => 'Schicht';

  @override
  String get journalWeeklyShort => 'wöch.';

  @override
  String get journalOngoing => 'läuft';

  @override
  String get journalManual => 'manuell';

  @override
  String get journalAddShift => 'Schicht';

  @override
  String get journalAddShiftSpoken => 'Schicht hinzufügen';

  @override
  String get journalEmpty =>
      'Noch keine Schichten. Schalten Sie auf dem Startbildschirm einen Modus um oder fügen Sie eine Schicht manuell hinzu.';

  @override
  String restStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'full': 'regelmäßig',
      'reduced': 'reduziert',
      'other': 'unzureichend',
    });
    return '$_temp0';
  }

  @override
  String journalWeeklyRest(String status) {
    return 'Wöchentliche Ruhezeit · $status';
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
    return '$date, $route, $time. Lenken $driving, Schicht $span, Ruhe $rest';
  }

  @override
  String get journalRestNone => 'keine';

  @override
  String get journalRestWeekly => 'wöchentlich';

  @override
  String get journalLoadError =>
      'Das Protokoll konnte nicht geöffnet werden. Starten Sie die App neu — wenn das nicht hilft, schreiben Sie uns über „Mehr“.';

  @override
  String get dayTitle => 'Schicht';

  @override
  String get daySummary => 'Übersicht';

  @override
  String get dayBreaks => 'Pausen';

  @override
  String get dayContinuousAtEnd => 'Ohne Pause am Schichtende';

  @override
  String get dayRestAfter => 'Ruhe nach der Schicht';

  @override
  String dayRestKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'daily': 'Täglich',
      'weekly': 'Wöchentlich',
      'other': 'Nicht begonnen',
    });
    return '$_temp0';
  }

  @override
  String get daySplitRest => 'geteilt 3 + 9';

  @override
  String get dayNotes => 'Notizen';

  @override
  String get dayEdit => 'Schicht bearbeiten';

  @override
  String get dayNotFound => 'Diese Schicht ist nicht mehr im Protokoll.';

  @override
  String dayRestUntil(String time) {
    return 'bis $time';
  }

  @override
  String get dayHoursTitle => 'Stunde für Stunde';

  @override
  String dayHoursSpoken(String start, String end) {
    return 'Diagramm der Schicht Stunde für Stunde, von $start bis $end';
  }

  @override
  String get dayHoursFromCard => 'Von der Fahrerkarte';

  @override
  String get dayProblemsTitle => 'Verstöße in der Schicht';

  @override
  String get dayProblemsNone => 'Keine Verstöße';

  @override
  String get dayProblemsError => 'Die Verstöße konnten nicht berechnet werden.';

  @override
  String dayProblemSince(String time) {
    return 'ab $time';
  }

  @override
  String get dayRecords => 'Alle Einträge';

  @override
  String get save => 'Speichern';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get done => 'Fertig';

  @override
  String get delete => 'Löschen';

  @override
  String get unitHours => 'Std.';

  @override
  String get unitMinutes => 'Min.';

  @override
  String get pickerHours => 'Stunden';

  @override
  String get pickerMinutes => 'Minuten';

  @override
  String get pickerTime => 'Uhrzeit';

  @override
  String get pickerPrevMonth => 'Vorheriger Monat';

  @override
  String get pickerNextMonth => 'Nächster Monat';

  @override
  String pickerRange(String min, String max) {
    return 'Möglich von $min bis $max';
  }

  @override
  String get shiftNewTitle => 'Neue Schicht';

  @override
  String get shiftSection => 'Schicht';

  @override
  String get shiftStart => 'Beginn';

  @override
  String get shiftEnd => 'Ende';

  @override
  String get shiftOnRoad => 'unterwegs';

  @override
  String get shiftChoose => 'Wählen';

  @override
  String get shiftNowOngoing => 'Jetzt (läuft)';

  @override
  String get shiftDuration => 'Dauer';

  @override
  String get shiftNowSuffix => 'jetzt';

  @override
  String shiftCountrySpoken(String side, String code) {
    return '$side: Land $code. Ändern';
  }

  @override
  String shiftDateSpoken(String side, String date, String time) {
    return '$side: $date, $time. Ändern';
  }

  @override
  String get shiftDriving => 'Lenken';

  @override
  String get shiftPerDay => 'Pro Tag';

  @override
  String get shiftLiveContinuous => 'nach Pausen berechnet';

  @override
  String get shiftDrivingAfterRest =>
      'wählen Sie zuerst die Ruhe nach der Schicht';

  @override
  String get shiftRestNone => 'Nicht begonnen';

  @override
  String get shiftRestDaily => 'Täglich';

  @override
  String get shiftRestWeekly => 'Wöchentlich';

  @override
  String get shiftSplit => 'Geteilte Ruhezeit 3 + 9';

  @override
  String get shiftSplitHint => 'Zuerst 3 Std., dann 9 Std.';

  @override
  String shiftRestUntilNext(String when) {
    return 'Bis zum Schichtbeginn: $when';
  }

  @override
  String get shiftRestAutoHint => 'Läuft bis zum Beginn der nächsten Schicht';

  @override
  String get shiftRestCountsWeekly =>
      'Ab 24 Std. gilt die Ruhezeit als wöchentliche';

  @override
  String get shiftNotesHint => 'Zum Beispiel: Fähre, Warten auf Beladung';

  @override
  String get shiftDelete => 'Schicht löschen';

  @override
  String get shiftDeleteTitle => 'Schicht löschen?';

  @override
  String get shiftDeleteManual =>
      'Die Schicht wird aus dem Protokoll gelöscht.';

  @override
  String get shiftDeleteRecorded =>
      'Alle Modi dieser Schicht werden gelöscht. Sie lassen sich nicht wiederherstellen.';

  @override
  String get shiftErrStartCountry => 'Wählen Sie das Land bei Schichtbeginn';

  @override
  String get shiftErrEndCountry => 'Geben Sie das Land bei Schichtende an';

  @override
  String get shiftErrEndBeforeStart => 'Schichtende liegt vor dem Beginn';

  @override
  String get shiftErrFuture =>
      'Die Schichtzeit darf nicht in der Zukunft liegen';

  @override
  String get shiftErrTooLong =>
      'Schicht länger als 30 Std. — prüfen Sie die Daten';

  @override
  String get shiftErrDrivingTooLong => 'Lenkzeit länger als die Schicht';

  @override
  String get shiftErrContinuous =>
      'Lenken ohne Pause länger als die Tageslenkzeit';

  @override
  String shiftErrOverlap(String range) {
    return 'Überschneidet sich mit der Schicht $range';
  }

  @override
  String get shiftErrNotLast =>
      'Nach dieser Schicht gibt es schon weitere — wählen Sie die Ruhezeit danach';

  @override
  String get shiftSaveFailed =>
      'Speichern fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String get shiftSavedViolations => 'Schicht gespeichert. Es gibt Verstöße';

  @override
  String get shiftSavedViolationsText =>
      'Prüfen Sie die Zeiten. Wenn alles stimmt, erscheinen die Verstöße im Protokoll und im Bericht.';

  @override
  String get gotIt => 'Verstanden';

  @override
  String get shiftLiveHint =>
      'Die Schicht besteht aus Ihren Modi. Ändern Sie Beginn, Ende oder Lenkzeit, verschieben sich die Modi.';

  @override
  String get shiftConvertHint =>
      'Sie haben Zeit, Lenkzeit oder Ruhe geändert: Die Schicht wird als Summen gespeichert, ohne Modi mit Uhrzeit.';

  @override
  String get shiftLiveConvertHint =>
      'Lenkzeit als Summe eingegeben: Die Schicht wird ohne Modi mit Uhrzeit gespeichert. Die Ruhe danach läuft weiter.';

  @override
  String shiftEndNowHint(String time) {
    return 'Die Schicht endet um $time, danach beginnt die Ruhezeit.';
  }

  @override
  String get shiftResumeHint =>
      'Die Ruhezeit nach der Schicht wird gelöscht, und die Schicht läuft weiter.';

  @override
  String shiftOngoingHint(String time, String mode) {
    return 'Die Schicht wird ab $time zur aktuellen, Modus „$mode“. Gilt jetzt ein anderer, schalten Sie auf dem Startbildschirm um.';
  }

  @override
  String get shiftUnsavedTitle => 'Änderungen speichern?';

  @override
  String get shiftUnsavedText =>
      'Ohne Speichern gehen die Änderungen verloren.';

  @override
  String get shiftDiscard => 'Nicht speichern';

  @override
  String get shiftDateTimeTitle => 'Datum und Uhrzeit der Schicht';

  @override
  String driveEditSubtitle(String date) {
    return 'Korrektur · $date';
  }

  @override
  String get driveEditComputed => 'Aus den Modi berechnet';

  @override
  String driveEditDiff(String diff) {
    return '$diff gegenüber der Berechnung.';
  }

  @override
  String get driveEditNoChange => 'Zeit unverändert.';

  @override
  String get driveEditHint =>
      'Modus zur falschen Zeit umgeschaltet? Hier korrigieren — die Limits werden neu berechnet.';

  @override
  String get driveEditNoDrive =>
      'In dieser Schicht wurde noch nicht gelenkt — nichts zu korrigieren.';

  @override
  String get breakCorrection => 'Korrektur';

  @override
  String get breakCurrentDuration => 'Aktuelle Pause';

  @override
  String get breakLastDuration => 'Letzte Pause';

  @override
  String get breakNoBreak =>
      'In dieser Schicht gab es noch keine Pause — nichts zu korrigieren.';

  @override
  String get breakEditHint =>
      'Der benachbarte Modus übernimmt die Differenz, die Limits werden neu berechnet.';

  @override
  String get workdayChangeStart => 'Schichtbeginn ändern';

  @override
  String get weeklyAddManually => 'Manuell angeben';

  @override
  String get exportPeriod => 'Zeitraum';

  @override
  String get exportWeek => 'Diese Woche';

  @override
  String get exportTwoWeeks => '2 Wochen';

  @override
  String get exportDays28 => '28 Tage';

  @override
  String get exportDays56 => '56 Tage';

  @override
  String get exportCustom => 'Eigener Zeitraum';

  @override
  String get exportFrom => 'Von';

  @override
  String get exportTo => 'Bis';

  @override
  String exportFromDay(String date) {
    return 'Von $date';
  }

  @override
  String exportToDay(String date) {
    return 'Bis $date';
  }

  @override
  String get exportFormat => 'Format';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportCsv => 'CSV · Tabelle';

  @override
  String get exportPdfHint =>
      'Der Bericht ersetzt nicht die Daten des Fahrtenschreibers und der Fahrerkarte.';

  @override
  String get exportCsvHint =>
      'Modus-Einträge zeilenweise, Zeit in UTC — für Excel und Abrechnungsprogramme.';

  @override
  String get exportLanguage => 'Berichtssprache';

  @override
  String get exportNotes => 'Länder und Notizen';

  @override
  String get exportCreate => 'Bericht erstellen';

  @override
  String exportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Schichten',
      one: '$count Schicht',
    );
    return '$_temp0 im Bericht';
  }

  @override
  String get exportEmpty => 'Im gewählten Zeitraum gibt es keine Schichten.';

  @override
  String get exportFailed =>
      'Der Bericht konnte nicht erstellt werden. Bitte erneut versuchen.';

  @override
  String exportRangeSpoken(String from, String to) {
    return 'Zeitraum von $from bis $to';
  }

  @override
  String get reportTitle => 'Bericht über Lenk- und Ruhezeiten';

  @override
  String get reportSubtitle =>
      'Verordnung (EG) Nr. 561/2006 und AETR-Übereinkommen';

  @override
  String get reportDriver => 'Fahrer';

  @override
  String get reportCard => 'Fahrerkarte';

  @override
  String get reportVehicle => 'Kennzeichen';

  @override
  String get reportCompany => 'Unternehmen';

  @override
  String get reportPeriod => 'Zeitraum';

  @override
  String get reportGenerated => 'Erstellt';

  @override
  String reportTimezone(String zone) {
    return 'Uhrzeiten in der Zeitzone des Telefons ($zone). Tage und Wochen des Berichts nach UTC, die Woche beginnt montags um 00:00, wie im Fahrtenschreiber.';
  }

  @override
  String get reportDate => 'Datum';

  @override
  String get reportStart => 'Beginn';

  @override
  String get reportEnd => 'Ende';

  @override
  String get reportCountries => 'Länder';

  @override
  String get reportDriving => 'Lenken';

  @override
  String get reportWork => 'Arbeit';

  @override
  String get reportAvailability => 'Bereit.';

  @override
  String get reportBreaks => 'Pausen';

  @override
  String get reportSpan => 'Schicht';

  @override
  String get reportRestAfter => 'Ruhe danach';

  @override
  String get reportNotes => 'Notizen';

  @override
  String reportWeek(String range) {
    return 'Woche $range';
  }

  @override
  String reportWeekTotal(String driving, String fortnight) {
    return 'Summe: Lenken $driving von 56 Std. · in 2 Wochen $fortnight von 90 Std.';
  }

  @override
  String get reportViolations => 'Verstöße';

  @override
  String get reportNoViolations => 'Laut Protokoll keine Verstöße.';

  @override
  String reportViolationDrive(String date, String time) {
    return '$date: Tageslenkzeit $time — mehr als 10 Std.';
  }

  @override
  String reportViolationSpan(String date, String time, int limit) {
    return '$date: Arbeitstag $time — mehr als $limit Std.';
  }

  @override
  String reportViolationRest(String date, String time) {
    return '$date: Ruhezeit nach der Schicht $time — unzureichend';
  }

  @override
  String reportViolationDayDrive(String date, String time, int parts) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$parts Schichten',
      one: '$parts Schicht',
    );
    return '$date: Tageslenkzeit $time in $_temp0 — mehr als 10 Std.';
  }

  @override
  String reportViolationDaySpan(
    String date,
    String time,
    int limit,
    String rest,
  ) {
    return '$date: Arbeitstag $time — mehr als $limit Std. Ruhezeit zwischen den Schichten $rest, nötig sind mindestens 9 Std.';
  }

  @override
  String reportViolationWeek(String range, String time) {
    return 'Woche $range: Lenken $time — mehr als 56 Std.';
  }

  @override
  String reportViolationFortnight(String range, String time) {
    return 'Woche $range: in zwei Wochen $time — mehr als 90 Std.';
  }

  @override
  String get reportMarks => 'Zeichen';

  @override
  String get reportMarkWarn =>
      '! — Lenkzeit auf 10 Std. verlängert, Arbeitstag über 13 Std. oder reduzierte Ruhezeit';

  @override
  String get reportMarkBad => '!! — Verstoß';

  @override
  String get reportMarkManual => '* — Schicht manuell als Summe eingetragen';

  @override
  String get reportDisclaimer =>
      'Der Bericht beruht auf den Eingaben des Fahrers in der App TachoGo. Kein amtliches Dokument: Er ersetzt nicht die Daten des Fahrtenschreibers und der Fahrerkarte.';

  @override
  String get reportSignature => 'Unterschrift des Fahrers';

  @override
  String reportPage(int page, int pages) {
    return 'Seite $page von $pages';
  }

  @override
  String get openSystemSettings => 'Einstellungen öffnen';

  @override
  String get settingsGeneral => 'Allgemein';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsLanguageSystem => 'Wie im Telefon';

  @override
  String get settingsTheme => 'Design';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get settingsRules => 'Regeln';

  @override
  String get settingsTachograph => 'Fahrtenschreiber im Fahrzeug';

  @override
  String get tachographDigital => 'Digital';

  @override
  String get tachographAnalog => 'Analog';

  @override
  String get settingsMobility => 'Mobilitätspaket';

  @override
  String get settingsMobilityHint =>
      'Zwei reduzierte wöchentliche Ruhezeiten nacheinander im grenzüberschreitenden Verkehr';

  @override
  String get settingsCrew => 'Doppelbesatzung';

  @override
  String get settingsCrewHint =>
      'Tägliche Ruhezeit 9 Std. innerhalb von 30 Std. ab Schichtbeginn';

  @override
  String get settingsNotifications => 'Benachrichtigungen';

  @override
  String get settingsWarnLead => 'Vor Limits warnen';

  @override
  String get settingsWarnLeadHint => 'Pause, Tagesende, Lenkzeit';

  @override
  String get settingsWarnLeadGroup => 'Vorwarnzeit';

  @override
  String leadMinutes(int minutes) {
    return '$minutes Min.';
  }

  @override
  String leadHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours Stunden',
      one: '$hours Stunde',
    );
    return '$_temp0';
  }

  @override
  String get notifyBreak => 'Pause';

  @override
  String get notifyShiftEnd => 'Ende des Arbeitstags';

  @override
  String get notifyShiftEndHint => 'Tägliche und wöchentliche Ruhezeit';

  @override
  String get notifyDriving => 'Lenkzeitlimit';

  @override
  String get notifyCard => 'Karte auslesen';

  @override
  String get notifyCardHint => 'Alle 28 Tage';

  @override
  String get notifyCardLead => 'Im Voraus';

  @override
  String get notifyCardLeadGroup => 'Vorwarnung zum Auslesen der Karte';

  @override
  String leadDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage',
      one: '$days Tag',
    );
    return '$_temp0';
  }

  @override
  String get notifyAllow => 'Benachrichtigungen erlauben';

  @override
  String get notifyDenied =>
      'Benachrichtigungen sind in den Telefoneinstellungen ausgeschaltet';

  @override
  String get notifyAllowed => 'Benachrichtigungen erlaubt';

  @override
  String get notifyChannelLimits => 'Limits und Verstöße';

  @override
  String get notifyChannelLimitsHint =>
      'Pause, Ende des Arbeitstags, Lenkzeit, wöchentliche Ruhezeit, Karte';

  @override
  String get notifyChannelRest => 'Ruhe angerechnet';

  @override
  String get notifyChannelRestHint =>
      'Pause angerechnet, tägliche und wöchentliche Ruhezeit angerechnet';

  @override
  String get notifyBreakTakenTitle => 'Pause angerechnet';

  @override
  String notifyBreakTakenText(int required, String time) {
    return '$required Min. angerechnet — Sie dürfen noch $time lenken.';
  }

  @override
  String get notifyDailyRestTakenTitle => 'Tägliche Ruhezeit angerechnet';

  @override
  String notifyDailyRestTakenText(String limit) {
    return 'Regelmäßige Ruhezeit $limit — Sie dürfen die Schicht beginnen.';
  }

  @override
  String get notifyWeeklyRestTakenTitle => 'Wöchentliche Ruhezeit angerechnet';

  @override
  String notifyWeeklyRestTakenText(String limit) {
    return 'Regelmäßige Ruhezeit $limit — Sie dürfen eine neue Arbeitswoche beginnen.';
  }

  @override
  String get serviceChannel => 'Automatische Lenkerkennung';

  @override
  String get serviceChannelHint =>
      'Aktueller Modus und Zähler, während die automatische Erkennung läuft';

  @override
  String get serviceStarted => 'Automatische Lenkerkennung eingeschaltet';

  @override
  String serviceModeTitle(String mode, String time) {
    return '$mode · $time';
  }

  @override
  String get serviceTeamTitle => 'Das Fahrzeug fährt';

  @override
  String serviceTeamText(String time) {
    return 'Fahren Sie? Lenken seit $time';
  }

  @override
  String get serviceSuggestTitle => 'Sieht aus, als würden Sie fahren';

  @override
  String serviceSuggestText(String time) {
    return 'Lenken ab $time einschalten? Die Ruhezeit wird unterbrochen';
  }

  @override
  String serviceDriving(String untilBreak, String dayLeft) {
    return 'Bis zur Pause $untilBreak · heute noch $dayLeft';
  }

  @override
  String serviceDrivingOver(String time) {
    return 'Pause nötig: Überschreitung $time';
  }

  @override
  String serviceBreakLeft(String time) {
    return 'Bis zur vollen Pause $time';
  }

  @override
  String serviceBreakDone(String time) {
    return 'Pause angerechnet, Sie dürfen $time lenken';
  }

  @override
  String serviceWorkday(String time, String limit) {
    return 'Arbeitstag $time von $limit';
  }

  @override
  String serviceRestLeft(String limit, String time) {
    return 'Bis zur vollen Ruhezeit von $limit: $time';
  }

  @override
  String get serviceDailyRestDone =>
      'Regelmäßige tägliche Ruhezeit angerechnet';

  @override
  String get serviceWeeklyRestDone =>
      'Regelmäßige wöchentliche Ruhezeit angerechnet';

  @override
  String get serviceNotStartedText =>
      'Lenken schaltet sich ein, sobald das Fahrzeug losfährt';

  @override
  String get serviceNoModeText =>
      'Öffnen Sie TachoGo und wählen Sie einen Modus';

  @override
  String get autoTitle => 'Automatische Lenkerkennung';

  @override
  String get autoSwitch => 'Lenken per GPS erkennen';

  @override
  String get autoSwitchHint =>
      'Losfahren — Lenken, anhalten — andere Arbeit. Nur die Geschwindigkeit wird gebraucht: Koordinaten werden nicht gespeichert.';

  @override
  String get autoAfterStop => 'Nach dem Anhalten';

  @override
  String get autoAfterStopHint => 'Nach 3 Minuten Stillstand';

  @override
  String get autoStartFromRest => 'Lenken direkt nach der Ruhezeit';

  @override
  String get autoStartFromRestHint =>
      'Sonst fragen wir zuerst: Vielleicht fahren Sie als Beifahrer mit';

  @override
  String get autoBattery => 'Energiesparen';

  @override
  String get autoBatteryLimited =>
      'Kann die Erkennung stoppen. Nehmen Sie TachoGo aus der Sparliste';

  @override
  String get autoBatteryOk => 'Stört den Hintergrundbetrieb nicht';

  @override
  String get autoAutostart => 'Autostart und Hintergrundbetrieb';

  @override
  String get autoAutostartHint =>
      'Xiaomi, Huawei, Honor, Oppo, Vivo, Samsung: erlauben, sonst stoppt das Telefon die Erkennung';

  @override
  String get autoBlockedService =>
      'Die Standortbestimmung ist im Telefon ausgeschaltet. Schalten Sie sie ein, um Lenken zu erkennen.';

  @override
  String get autoBlockedDenied =>
      'Ohne Standortzugriff lässt sich Lenken nicht erkennen. Gebraucht wird nur die Geschwindigkeit — Koordinaten werden nicht gespeichert.';

  @override
  String get autoBlockedForever =>
      'Der Standortzugriff ist blockiert. Erlauben Sie ihn in den Telefoneinstellungen: Standort → „Während der Nutzung der App“.';

  @override
  String get autoNoAccess =>
      'Kein Standortzugriff — die Erkennung funktioniert nicht. Erlauben Sie ihn in den Telefoneinstellungen.';

  @override
  String get autoEnable => 'Lenkerkennung einschalten';

  @override
  String get autoEnabled => 'Lenkerkennung eingeschaltet';

  @override
  String get settingsData => 'Daten';

  @override
  String get settingsExport => 'Bericht exportieren';

  @override
  String get settingsExportFormats => 'PDF · CSV';

  @override
  String get settingsAnalytics => 'Anonyme Statistik';

  @override
  String get settingsAnalyticsHint =>
      'Welche Bildschirme Fahrer öffnen — um die App zu verbessern. Ohne Koordinaten, Namen und Kartennummern.';

  @override
  String get settingsClear => 'Alle Daten löschen';

  @override
  String get clearTitle => 'Alle Daten löschen?';

  @override
  String get clearText =>
      'Modus-Protokoll, Schichten, Länder, Notizen und Kartenauslesungen werden gelöscht. Sie lassen sich nicht wiederherstellen. Die Einstellungen bleiben erhalten.';

  @override
  String get clearConfirm => 'Löschen';

  @override
  String get clearDone => 'Daten gelöscht';

  @override
  String onbStep(int step, int count) {
    return 'Schritt $step von $count';
  }

  @override
  String get onbWelcomeTitle => 'Wissen, wie lange Sie noch fahren dürfen';

  @override
  String get onbWelcomeText =>
      'Wir berechnen Lenkzeit, Pausen und Ruhezeiten nach den EU- und AETR-Regeln und warnen rechtzeitig vor Limits.';

  @override
  String get onbStart => 'Los geht’s';

  @override
  String get onbNext => 'Weiter';

  @override
  String get onbDone => 'Fertig';

  @override
  String get onbModesTitle => 'Vier Modi — wie im Fahrtenschreiber';

  @override
  String get onbModesText =>
      'Schalten Sie den Modus mit den Tasten auf dem Startbildschirm um. Die Zähler laufen von selbst — auch wenn die App geschlossen ist.';

  @override
  String get onbModeDriving => 'Das Fahrzeug fährt, Sie sind am Steuer.';

  @override
  String get onbModeWork => 'Beladen, Fahrzeugkontrolle, Papiere.';

  @override
  String get onbModeAvailability =>
      'Warten: Schlange zur Beladung, Grenze, zweiter Fahrer am Steuer.';

  @override
  String get onbModeRest =>
      'Pausen und Ruhe. Am Ende der Schicht: „Tag beenden“.';

  @override
  String get onbSetupTitle => 'Ein paar Einstellungen';

  @override
  String get onbSetupText =>
      'Sie können sie später in den Einstellungen ändern.';

  @override
  String get onbMobilityHint =>
      'Einschalten, wenn Sie grenzüberschreitend fahren';

  @override
  String onbNotifyText(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten',
      one: '$minutes Minute',
    );
    return 'Wir warnen $_temp0 vor der Pause und dem Ende des Arbeitstags — auch wenn die App geschlossen ist.';
  }

  @override
  String get onbAutoText =>
      'Losfahren — wir schalten auf Lenken, anhalten — auf andere Arbeit. Nach einer Ruhezeit fragen wir zuerst. Wir nutzen nur die GPS-Geschwindigkeit: Koordinaten werden weder gespeichert noch gesendet.';

  @override
  String get onbAutoLater =>
      'Kann später in den Einstellungen eingeschaltet werden.';

  @override
  String languageButton(String language) {
    return 'Sprache: $language';
  }

  @override
  String get vehicleVan => 'Transporter 2,5–3,5 t';

  @override
  String get onbRulesTitle => 'Die wichtigsten Regeln';

  @override
  String get onbRulesText => 'Gleich für Lkw, Busse und Transporter.';

  @override
  String get onbRulesMore =>
      'Alle Regeln mit Erklärungen — „Mehr“ → „Anleitung und Regeln“.';

  @override
  String get guideTitle => 'Anleitung und Regeln';

  @override
  String get guideHowTo => 'So funktioniert’s';

  @override
  String get guideStep1 =>
      'Schalten Sie den Modus mit den Tasten auf dem Startbildschirm um: Lenken, Ruhe, Arbeit oder Bereitschaft.';

  @override
  String get guideStep2 =>
      'Geben Sie das Land bei Beginn und Ende der Schicht an — wie im Fahrtenschreiber.';

  @override
  String get guideStep3 =>
      'Wir warnen rechtzeitig vor der Pause und dem Tagesende. Vertippt? Die Zeit lässt sich korrigieren.';

  @override
  String get guideRules => 'EU- und AETR-Regeln';

  @override
  String get guideContinuous => 'Lenken ohne Pause';

  @override
  String guideContinuousText(String full, String first, String second) {
    return 'Danach eine Pause von $full. Sie darf geteilt werden: erst $first, dann $second.';
  }

  @override
  String get guideDailyDriving => 'Lenken pro Tag';

  @override
  String guideDailyDrivingText(String extended) {
    return 'Zweimal pro Woche bis zu $extended erlaubt.';
  }

  @override
  String get guideWeeklyDriving => 'Lenken pro Woche';

  @override
  String guideWeeklyDrivingText(String fortnight) {
    return 'In zwei beliebigen aufeinanderfolgenden Wochen — nicht mehr als $fortnight.';
  }

  @override
  String get guideDailyRest => 'Tägliche Ruhezeit';

  @override
  String guideDailyRestText(String reduced, String first, String second) {
    return 'Zwischen wöchentlichen Ruhezeiten darf sie auf $reduced reduziert werden — bis zu dreimal. Auch teilen ist möglich: $first + $second.';
  }

  @override
  String get guideWorkday => 'Arbeitstag';

  @override
  String guideWorkdayText(String window, String regular, String reduced) {
    return 'Schicht und Ruhezeit passen zusammen in $window: $regular vor einer regelmäßigen Ruhezeit, $reduced vor einer reduzierten.';
  }

  @override
  String guideWorkdaySpoken(int first, int second) {
    String _temp0 = intl.Intl.pluralLogic(
      second,
      locale: localeName,
      other: '$second Stunden',
      one: '$second Stunde',
    );
    return '$first oder $_temp0';
  }

  @override
  String get guideWeeklyRest => 'Wöchentliche Ruhezeit';

  @override
  String guideWeeklyRestText(String reduced) {
    return 'Reduziert — $reduced, mit Ausgleich bis zum Ende der dritten Woche. Die regelmäßige Ruhezeit darf nicht in der Kabine verbracht werden.';
  }

  @override
  String get guideWorkWeek => 'Arbeitswoche';

  @override
  String guideWorkWeekText(String period) {
    return 'Die nächste wöchentliche Ruhezeit beginnt spätestens 6 × $period nach dem Ende der letzten.';
  }

  @override
  String get guideCard => 'Fahrerkarte';

  @override
  String guideCardText(String days) {
    return 'Die Karte wird mindestens alle $days ausgelesen.';
  }

  @override
  String get guideModes => 'Farben und Symbole';

  @override
  String get guideNewbie => 'Zum ersten Mal mit Fahrtenschreiber';

  @override
  String get guideNewbieCard =>
      'Die Karte bleibt die ganze Schicht im Fahrtenschreiber';

  @override
  String get guideNewbieCardText =>
      'Stecken Sie die Karte bei Schichtbeginn ein und ziehen Sie sie am Ende. Was Sie ohne Karte gemacht haben — Arbeit, Bereitschaft oder Ruhe —, tragen Sie beim nächsten Einstecken manuell nach.';

  @override
  String get guideNewbieApp => 'Die App ersetzt den Fahrtenschreiber nicht';

  @override
  String get guideNewbieAppText =>
      'Die amtliche Aufzeichnung ist im Fahrtenschreiber. Schalten Sie den Modus dort und hier um — dann stimmen die Zähler überein.';

  @override
  String get guideNewbieBreak => 'Pause heißt nur Ruhe';

  @override
  String get guideNewbieBreakText =>
      'Während der Pause dürfen Sie weder lenken noch arbeiten. Be- und Entladen ist andere Arbeit, keine Pause.';

  @override
  String get guideNewbieRestPlace => 'Wo ruhen';

  @override
  String get guideNewbieRestPlaceText =>
      'Die tägliche und die reduzierte wöchentliche Ruhezeit dürfen im Fahrzeug verbracht werden, wenn es eine Schlafmöglichkeit hat und steht. Die regelmäßige wöchentliche Ruhezeit und den Ausgleich — nur außerhalb des Fahrzeugs.';

  @override
  String get guideNewbieCountry => 'Länder';

  @override
  String get guideNewbieCountryText =>
      'Das Land wird bei Beginn und Ende der Schicht in den Fahrtenschreiber eingegeben. Den Grenzübertritt zeichnet ein intelligenter Fahrtenschreiber der zweiten Generation selbst auf, bei älteren wird das Land beim ersten Halt nach der Grenze eingegeben.';

  @override
  String guideVanText(String date) {
    return 'Die Regeln sind dieselben wie für Lkw. Ab $date gelten sie für Transporter über 2,5 t einschließlich Anhänger — im grenzüberschreitenden Güterverkehr und in der Kabotage. In einem solchen Transporter ist ein intelligenter Fahrtenschreiber der zweiten Generation, der Fahrer hat eine Fahrerkarte.';
  }

  @override
  String get guideVanCheck => 'Gelten die Regeln für Ihre Fahrt';

  @override
  String get guideVanTrip => 'Fahrt';

  @override
  String get guideVanTripHint =>
      'Kabotage — Beförderung innerhalb eines anderen EU-Landes';

  @override
  String get guideVanDomestic => 'Im Inland';

  @override
  String get guideVanCrossBorder => 'Ins Ausland oder Kabotage';

  @override
  String get guideVanCarriage => 'Beförderung';

  @override
  String get guideVanHire => 'Gewerblich';

  @override
  String get guideVanOwn => 'Werkverkehr';

  @override
  String get guideVanNonCommercial => 'Nichtgewerblich';

  @override
  String get guideVanCarriageHint =>
      'Werkverkehr — Waren, Material oder Werkzeug Ihres Unternehmens. Nichtgewerblich — ohne Bezahlung und Einnahmen, nicht beruflich';

  @override
  String get guideVanMain => 'Ist das Fahren Ihre Haupttätigkeit?';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nein';

  @override
  String get guideVanApplies => 'Die Regeln gelten';

  @override
  String get guideVanNotApply => 'Die Regeln gelten nicht';

  @override
  String get guideVanAppliesText =>
      'Fahrtenschreiber und Fahrerkarte sind nötig, die Limits — wie für einen Lkw.';

  @override
  String guideVanNotYetText(String date) {
    return 'Bis $date fielen Transporter nicht unter die Regeln.';
  }

  @override
  String get guideVanDomesticText =>
      'Die EU-Verordnung gilt nicht für Transporter im Inlandsverkehr. Prüfen Sie die Regeln Ihres Landes.';

  @override
  String get guideVanOwnText =>
      'Ausnahme: Beförderung für eigene Zwecke, und das Fahren ist nicht die Haupttätigkeit.';

  @override
  String get guideVanNonCommercialText =>
      'Ausnahme: Beförderung ohne Bezahlung und Einnahmen, nicht beruflich.';

  @override
  String get guideVanNotes =>
      'Mit Anhänger zusammen schwerer als 3,5 t — Regeln wie für Lkw, auch im Inland. Fahrt teilweise außerhalb der EU — in die Ukraine, nach Moldau, in die Türkei, auf den Balkan — klären Sie mit dem Unternehmen: Eine einheitliche Auslegung gibt es nicht.';

  @override
  String get guideDisclaimer =>
      'TachoGo hilft bei der Zeitplanung, ersetzt aber nicht den Fahrtenschreiber und ist keine Rechtsberatung. Die App steht in keiner Verbindung zu Behörden der EU oder europäischer Staaten. Amtlicher Text der Regeln — Verordnung (EG) Nr. 561/2006 und AETR-Übereinkommen.';

  @override
  String get guideSources => 'Wo prüfen';

  @override
  String get guideOfficialText => 'Amtlicher Text der Verordnung 561/2006';

  @override
  String get moreAbout => 'Über die App';

  @override
  String get aboutLicenses => 'Open-Source-Lizenzen';

  @override
  String get aboutLicensesHint =>
      'Bibliotheken und Schriften, mit denen die App gebaut ist';

  @override
  String get moreDisclaimer =>
      'TachoGo hilft bei der Planung von Lenk- und Ruhezeiten, ersetzt aber nicht den Fahrtenschreiber und ist keine Rechtsberatung. Die App steht in keiner Verbindung zu Behörden der EU oder europäischer Staaten.';

  @override
  String get morePrivacy => 'Datenschutzerklärung';

  @override
  String get moreTerms => 'Nutzungsbedingungen';

  @override
  String linkFailed(String url) {
    return 'Der Browser konnte nicht geöffnet werden. Adresse der Seite: $url';
  }

  @override
  String get problemTitle => 'Problem melden';

  @override
  String get problemHint =>
      'Beta-Version: Der Bericht geht an die Entwickler der App';

  @override
  String get problemText =>
      'Der Bericht enthält die App-Version, das Telefonmodell, Einstellungen, Berechtigungen, den Benachrichtigungsplan und das Protokoll der letzten zwei Tage. Koordinaten sind nicht enthalten. Wählen Sie E-Mail oder Messenger und beschreiben Sie, was passiert ist.';

  @override
  String get problemSend => 'Senden';

  @override
  String get problemSubject => 'TachoGo — Problem in der Beta';

  @override
  String get problemPrompt =>
      'Was ist wann passiert (in Ihren eigenen Worten):';

  @override
  String get problemFailed =>
      'Senden konnte nicht geöffnet werden. Bitte erneut versuchen.';

  @override
  String get transferTitle => 'Auf ein anderes Handy übertragen';

  @override
  String get transferHint => 'Protokoll als Datei per Messenger oder E-Mail';

  @override
  String get transferText =>
      'Speichern Sie auf dem alten Handy das Protokoll in eine Datei und schicken Sie sie sich selbst — per Messenger, E-Mail oder in die Cloud. Öffnen Sie auf dem neuen diesen Bildschirm und laden Sie die Datei: Protokoll, Kartenauslesungen und Berechnungseinstellungen werden übernommen.';

  @override
  String get transferSave => 'Protokoll in Datei speichern';

  @override
  String get transferLoad => 'Protokoll aus Datei laden';

  @override
  String get transferConfirmTitle => 'Protokoll laden?';

  @override
  String transferConfirmRange(String from, String to) {
    return 'Die Datei enthält das Protokoll vom $from bis $to.';
  }

  @override
  String get transferConfirmReplace =>
      'Das Protokoll auf diesem Handy wird durch das Protokoll aus der Datei ersetzt.';

  @override
  String get transferConfirm => 'Laden';

  @override
  String get transferDone => 'Protokoll geladen';

  @override
  String get transferEmpty => 'Die Datei enthält keine Protokolleinträge';

  @override
  String get transferNotBackup =>
      'Das ist keine TachoGo-Protokolldatei — wählen Sie die Datei tachogo-journal';

  @override
  String get transferNewer =>
      'Die Datei stammt aus einer neueren TachoGo-Version — bitte App aktualisieren';

  @override
  String get transferDamaged =>
      'Die Protokolldatei ist beschädigt — speichern Sie sie auf dem alten Handy erneut';

  @override
  String get transferFailed =>
      'Das Protokoll wurde nicht geladen. Auf dem Handy ist alles unverändert';

  @override
  String get transferSaveFailed =>
      'Die Datei konnte nicht gespeichert werden. Bitte erneut versuchen.';

  @override
  String get rowCompensation => 'Ausgleich';

  @override
  String get compensationAttach => 'an eine Ruhezeit von mind. 9 h anhängen';

  @override
  String compensationRestUntil(String time) {
    return 'ruhen bis $time';
  }

  @override
  String get compensationTooLate => 'Frist nicht mehr erreichbar';

  @override
  String get compensationTakenHere => 'an diese Ruhezeit angehängt';

  @override
  String get chipCompensationDone => 'ausgeglichen';

  @override
  String get chipCompensationSoon => 'Frist bald';

  @override
  String get chipCompensationOverdue => 'überfällig';

  @override
  String compensationDebt(String time) {
    return 'offen $time';
  }

  @override
  String compensationRepaidOn(String date) {
    return 'ausgeglichen $date';
  }

  @override
  String compensationAttachBy(String date) {
    return 'anhängen bis $date';
  }

  @override
  String compensationTakenValue(String time) {
    return 'Ausgleich $time';
  }

  @override
  String get notifyCompensationTakenTitle => 'Ausgleich genommen';

  @override
  String notifyCompensationTakenText(String time) {
    return 'Die $time aus der reduzierten wöchentlichen Ruhezeit sind ausgeglichen.';
  }

  @override
  String get bansTitle => 'Fahrverbote';

  @override
  String get bansHint => 'Wo und wann Lkw nicht fahren dürfen';

  @override
  String get bansForTrucks => 'Für Lkw über 12 t';

  @override
  String get bansMapLabel => 'Karte der Fahrverbote in Europa';

  @override
  String get bansLegendActive => 'Verbot jetzt';

  @override
  String get bansLegendSoon => 'Verbot bald';

  @override
  String get bansLegendPartial => 'Teilweise';

  @override
  String get bansLegendClear => 'Fahren erlaubt';

  @override
  String get bansLegendRoads => 'Einzelne Strecken';

  @override
  String get bansLegendNoData => 'Keine Daten';

  @override
  String bansActiveUntil(String time) {
    return 'Verbot bis $time';
  }

  @override
  String bansSoonFrom(String time) {
    return 'Verbot ab $time';
  }

  @override
  String bansClearUntil(String time) {
    return 'Fahren bis $time erlaubt';
  }

  @override
  String get bansClearWeek => 'Keine Verbote in den nächsten 7 Tagen';

  @override
  String bansPartialUntil(String time) {
    return 'Teilverbot bis $time';
  }

  @override
  String get bansSomeRoads => 'Verbote auf einzelnen Strecken';

  @override
  String get bansNone => 'Keine allgemeinen Verbote';

  @override
  String get bansNowTitle => 'Jetzt';

  @override
  String get bansRules => 'Regeln';

  @override
  String get bansUpcoming => 'Nächste Verbote';

  @override
  String get bansNoUpcoming => 'Keine Verbote in den nächsten zwei Wochen';

  @override
  String get bansSources => 'Wo prüfen';

  @override
  String bansUpdated(String date, String time) {
    return 'Regeln aktualisiert am $date um $time, Prüfung einmal täglich.';
  }

  @override
  String bansNotUpdated(String date) {
    return 'Regeln vom $date: werden aktualisiert, sobald Internet verfügbar ist.';
  }

  @override
  String get bansLocalTime => 'Zeiten in Ortszeit des Landes.';

  @override
  String get bansNeedsCheck =>
      'Die Quellen weichen voneinander ab — vor der Fahrt in der amtlichen prüfen.';

  @override
  String get bansDisclaimer =>
      'Zur Orientierung, keine amtliche Quelle: Es gibt Ausnahmen (verderbliche Waren, Genehmigungen) und örtliche Verbote. Route in der Quelle des Landes prüfen.';

  @override
  String get bansProvisional =>
      'Vorläufig: Der Kalender des Landes für dieses Jahr ist noch nicht veröffentlicht';

  @override
  String bansKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'weekend': 'Wochenende',
      'holiday': 'Feiertag',
      'holidayEve': 'Vortag eines Feiertags',
      'summer': 'Ferienfahrverbot',
      'night': 'Nachtfahrverbot',
      'other': 'Laut Kalender des Landes',
    });
    return '$_temp0';
  }

  @override
  String bansScope(String scope) {
    String _temp0 = intl.Intl.selectLogic(scope, {
      'allRoads': 'alle Straßen',
      'mainRoads': 'Autobahnen und Hauptstraßen',
      'someRoads': 'einzelne Strecken',
      'someRegions': 'einige Regionen',
      'other': 'nicht für alle Fahrzeuge',
    });
    return '$_temp0';
  }

  @override
  String bansOver(String tonnes) {
    return 'über $tonnes t';
  }

  @override
  String get bansRuleHolidays => 'Feiertage';

  @override
  String get bansRuleNights => 'Jede Nacht';

  @override
  String bansRuleCalendar(String year) {
    return 'Kalendertage $year';
  }

  @override
  String bansSeason(String from, String to) {
    return 'vom $from bis $to';
  }

  @override
  String bansSpanEve(String from, String to) {
    return 'am Vortag $from – $to';
  }

  @override
  String get bansRoadsText =>
      'Die Verbotszeiten hängen von der Strecke ab und ändern sich jährlich — siehe Quelle des Landes.';

  @override
  String get bansNoneText =>
      'Keine allgemeinen Lkw-Fahrverbote. Für Gefahrgut und auf einzelnen Abschnitten kann es Beschränkungen geben.';

  @override
  String get bansCountries => 'Länder';

  @override
  String get bansCurrentCountry => 'Sie sind hier';

  @override
  String get settingsBaseCountry => 'Land des Unternehmens';

  @override
  String get settingsBaseCountryHint =>
      'Wo das Unternehmen niedergelassen ist: zwei reduzierte wöchentliche Ruhezeiten nacheinander sind dort nicht erlaubt';

  @override
  String get baseCountryNotSet => 'Nicht gewählt';

  @override
  String get baseCountryCardTitle => 'Land des Unternehmens angeben';

  @override
  String get baseCountryCardText =>
      'Ohne es lässt sich nicht prüfen, ob zwei reduzierte wöchentliche Ruhezeiten nacheinander erlaubt sind, und die Arbeitstage lassen sich nicht zählen';

  @override
  String get onbBaseCountryRequired =>
      'Wählen Sie das Land des Unternehmens, um fortzufahren';

  @override
  String get weeklyReducedNoBase =>
      'im Land des Unternehmens — regelmäßige nötig';

  @override
  String get workDaysTitle => 'Arbeitstage';

  @override
  String get workDaysHint =>
      'Arbeits- und Ruhetage — im Unternehmensland und im Ausland';

  @override
  String workDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Arbeitstage',
      one: 'Arbeitstag',
    );
    return '$_temp0';
  }

  @override
  String get workDaysWorking => 'Arbeitstag';

  @override
  String get workDaysWeekendsAbroad => 'Ruhetage im Ausland';

  @override
  String get workDaysWeekendsAbroadHint =>
      'Ohne Arbeit, mindestens zeitweise im Ausland';

  @override
  String get workDaysWeekendAbroad => 'Ruhetag im Ausland';

  @override
  String get workDaysWeekendsHome => 'Ruhetage im Unternehmensland';

  @override
  String get workDaysWeekendsHomeHint =>
      'Ohne Arbeit, den ganzen Tag im Unternehmensland';

  @override
  String get workDaysWeekendHome => 'Ruhetag im Unternehmensland';

  @override
  String get workDaysNoData => 'Keine Daten';

  @override
  String get workDaysPrevMonth => 'Vorheriger Monat';

  @override
  String get workDaysNextMonth => 'Nächster Monat';

  @override
  String get workDaysNoBase =>
      'Geben Sie das Land des Unternehmens an: Ohne es lassen sich die Tage nicht zählen.';

  @override
  String get workDaysRule =>
      'Ein Arbeitstag hat Lenken oder andere Arbeit, im Ausland auch Bereitschaft. Die übrigen Tage sind Ruhetage. Die Länder kommen aus den Schichten auf dem Startbildschirm. Arbeitstage sind ausgefüllt, grau heißt keine Daten.';

  @override
  String get violationsTitle => 'Verstöße';

  @override
  String get violationsHint => 'Die letzten 56 Tage, mit Ihren Erklärungen';

  @override
  String violationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Verstöße in 56 Tagen',
      one: 'Verstoß in 56 Tagen',
    );
    return '$_temp0';
  }

  @override
  String get violationsPeriod => 'Kontrollzeitraum';

  @override
  String get violationsUnexplained => 'Ohne Erklärung';

  @override
  String get violationsEmpty => 'Keine Verstöße in 56 Tagen';

  @override
  String get violationsEmptyText =>
      'Verstöße aus dem Protokoll erscheinen hier von selbst.';

  @override
  String get violationsRule =>
      'Bei einer Straßenkontrolle werden die Aufzeichnungen von 56 Tagen geprüft — so lange bleibt ein Verstoß in der Liste. Fügen Sie eine Erklärung hinzu, solange Sie den Grund noch wissen: Stau, kein Parkplatz, Verzögerung beim Beladen. Das ist eine Notiz für Sie selbst: Der Kontrolleur prüft den Tachografen, offiziell wird der Grund handschriftlich auf einem Ausdruck vermerkt.';

  @override
  String violationsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Noch $days Tage im Kontrollzeitraum',
      one: 'Noch $days Tag im Kontrollzeitraum',
    );
    return '$_temp0';
  }

  @override
  String get violationsActive => 'jetzt';

  @override
  String violationsOver(String time) {
    return 'Überschreitung $time';
  }

  @override
  String violationsLate(String time) {
    return 'Verspätung $time';
  }

  @override
  String violationsShort(String time) {
    return 'Fehlende Ruhezeit: $time';
  }

  @override
  String get violationsNoNote => 'ohne Erklärung';

  @override
  String get violationsNoteAdd => 'Erklärung hinzufügen';

  @override
  String get violationsNoteTitle => 'Erklärung zum Verstoß';

  @override
  String get violationsNoteHint => 'Zum Beispiel: Stau, kein Parkplatz';

  @override
  String get violationsNote => 'Erklärung';

  @override
  String get tachoTitle => 'Fahrtenschreiber über Bluetooth';

  @override
  String get tachoHint =>
      'Beta: Tätigkeit und Zeiten direkt vom Fahrtenschreiber';

  @override
  String get tachoBeta => 'Beta · nur lesen';

  @override
  String get tachoLead =>
      'Die App liest Tätigkeit und Zeiten aus einem Smart-2-Fahrtenschreiber (VDO DTCO 4.1a oder neuer). Sie speichert nichts und ändert nichts am Fahrtenschreiber.';

  @override
  String get tachoStepCard =>
      'Stecken Sie die Fahrerkarte in den Fahrtenschreiber.';

  @override
  String get tachoStepConsent =>
      'Erlauben Sie im Menü des Fahrtenschreibers die Weitergabe der ITS-Daten: Ohne sie bleibt Bluetooth am Fahrtenschreiber aus.';

  @override
  String get tachoStepPair =>
      'Öffnen Sie am Fahrtenschreiber Bluetooth → Kopplung. Wählen Sie dann in den Bluetooth-Einstellungen des Telefons den Fahrtenschreiber und bestätigen Sie die gleichen 6 Ziffern auf Telefon und Fahrtenschreiber.';

  @override
  String get tachoFind => 'Fahrtenschreiber suchen';

  @override
  String get tachoSearching => 'Suche nach einem Fahrtenschreiber in der Nähe…';

  @override
  String get tachoSearchHint =>
      'Fahrtenschreiber nicht in der Liste? Öffnen Sie am Fahrtenschreiber das Bluetooth-Menü und starten Sie die Verbindung.';

  @override
  String get tachoShowAll => 'Alle Bluetooth-Geräte';

  @override
  String get tachoUnnamed => 'Ohne Namen';

  @override
  String get tachoStop => 'Anhalten';

  @override
  String tachoConnecting(String name) {
    return 'Verbindung mit $name…';
  }

  @override
  String get tachoPairHint =>
      '6 Ziffern erschienen? Prüfen Sie, dass sie auf Telefon und Fahrtenschreiber gleich sind, und bestätigen Sie auf beiden.';

  @override
  String get tachoWaiting => 'Warten auf Daten vom Fahrtenschreiber…';

  @override
  String get tachoNoConsent =>
      'Der Fahrtenschreiber gibt die Fahrerdaten nicht heraus. Schalten Sie in seinem Menü die Datenübertragung (ITS) ein.';

  @override
  String get tachoNoDriverData =>
      'Der Fahrtenschreiber hat noch keine Fahrerdaten gesendet.';

  @override
  String get tachoMoving => 'fährt';

  @override
  String get tachoStanding => 'steht';

  @override
  String get tachoModeUnknown => 'Tätigkeit unbekannt';

  @override
  String get tachoCoDriver => 'Beifahrer';

  @override
  String get tachoCurrentActivity => 'Tätigkeit seit';

  @override
  String get tachoLeftSection => 'Verbleibend';

  @override
  String get tachoUntilDailyRest => 'Bis zur täglichen Ruhezeit';

  @override
  String get tachoUntilWeeklyRest => 'Bis zur wöchentlichen Ruhezeit';

  @override
  String get tachoShiftLeft => 'Lenkzeit in der Schicht';

  @override
  String get tachoWeekLeft => 'Lenkzeit in der Woche';

  @override
  String get tachoNote =>
      'Die Werte kommen vom Fahrtenschreiber und werden alle paar Sekunden aktualisiert. Solange die Verbindung steht, folgt die Tätigkeit im TachoGo-Protokoll dem Fahrtenschreiber.';

  @override
  String get tachoDisconnect => 'Trennen';

  @override
  String get tachoNoPermission =>
      'Erlauben Sie den Zugriff auf Geräte in der Nähe: Ohne ihn findet das Telefon den Fahrtenschreiber nicht.';

  @override
  String get tachoAllow => 'Erlauben';

  @override
  String get tachoBluetoothOff => 'Bluetooth ist am Telefon ausgeschaltet.';

  @override
  String get tachoTurnOn => 'Bluetooth einschalten';

  @override
  String get tachoLocationOff =>
      'Auf diesem Telefon funktioniert die Bluetooth-Suche nur mit eingeschaltetem Standort.';

  @override
  String get tachoUnsupported =>
      'Dieses Telefon unterstützt kein Bluetooth LE: Eine Verbindung zum Fahrtenschreiber ist nicht möglich.';

  @override
  String get tachoRetry => 'Erneut versuchen';

  @override
  String get tachoFailScan => 'Die Suche ist nicht gestartet.';

  @override
  String get tachoFailUnsupported => 'Dieses Gerät wird nicht unterstützt.';

  @override
  String get tachoFailLost =>
      'Die Verbindung zum Fahrtenschreiber wurde unterbrochen.';

  @override
  String get tachoLogTitle => 'Austauschprotokoll · Entwicklerversion';

  @override
  String get tachoLogEmpty =>
      'Noch leer: Starten Sie die Suche nach dem Fahrtenschreiber.';

  @override
  String get tachoLogCopy => 'Protokoll kopieren';

  @override
  String get tachoLogCopied =>
      'Protokoll kopiert — fügen Sie es in eine Nachricht ein.';

  @override
  String get tachoFailPairing =>
      'Die Kopplung wurde nicht abgeschlossen. Entfernen Sie den Fahrtenschreiber in den Bluetooth-Einstellungen des Telefons, öffnen Sie am Fahrtenschreiber erneut Bluetooth → Kopplung und wählen Sie ihn auf dem Telefon aus. Nicht sofort wiederholen: Klappt es nicht, warten Sie einige Minuten.';

  @override
  String get tachoStepConnect =>
      'Sobald das Bluetooth-Symbol auf dem Display des Fahrtenschreibers erscheint, tippen Sie unten auf die Schaltfläche und wählen Sie den Fahrtenschreiber.';

  @override
  String get tachoFailNotBonded =>
      'Das Telefon ist noch nicht mit dem Fahrtenschreiber gekoppelt. Öffnen Sie am Fahrtenschreiber Bluetooth → Kopplung, wählen Sie dann in den Bluetooth-Einstellungen des Telefons den Fahrtenschreiber und bestätigen Sie die 6 Ziffern auf beiden Geräten. Kehren Sie danach hierher zurück.';

  @override
  String get tachoOpenBluetooth => 'Bluetooth-Einstellungen';

  @override
  String get tachoLinkTitle => 'Tätigkeit vom Fahrtenschreiber';

  @override
  String tachoLinkHint(String name) {
    return '$name: Wechseln Sie die Tätigkeit am Fahrtenschreiber — die App folgt von selbst.';
  }

  @override
  String get tachoCardRead => 'Karte auslesen';

  @override
  String get tachoCardConfirmTitle =>
      'Karte über den Fahrtenschreiber auslesen?';

  @override
  String get tachoCardConfirmText =>
      'Der Fahrtenschreiber vermerkt auf der Karte, dass sie heute ausgelesen wurde, und zählt die 28 Tage bis zur Download-Erinnerung neu.';

  @override
  String tachoCardReading(int kb) {
    return 'Karte wird ausgelesen… $kb KB';
  }

  @override
  String get tachoCardKeep =>
      'Karte nicht entnehmen und den Fahrtenschreiber nicht bedienen, solange ausgelesen wird.';

  @override
  String tachoCardDone(int kb) {
    return 'Karte ausgelesen: $kb KB.';
  }

  @override
  String get tachoCardNotNow =>
      'Die Karte lässt sich nur im Stand auslesen, mit nur einer Fahrerkarte im Gerät und nicht um 00:00 oder 12:00 UTC.';

  @override
  String get tachoCardFailed =>
      'Auslesen fehlgeschlagen. Der Fahrtenschreiber hat das Auslesen eventuell schon auf der Karte vermerkt — später erneut versuchen.';

  @override
  String get tachoCardShare => 'Kartendatei teilen';

  @override
  String get tachoReconcile => 'Mit dem Protokoll abgleichen';

  @override
  String get tachoReconcileTitle => 'Abgleich mit der Karte';

  @override
  String tachoReconcileSummary(int days, int same, int diff) {
    return 'Tage: $days · gleich: $same · mit Abweichungen: $diff';
  }

  @override
  String get tachoReconcileCard => 'Karte';

  @override
  String get tachoReconcileSame => 'gleich';

  @override
  String tachoReconcileDiff(String time) {
    return 'Abweichung $time';
  }

  @override
  String get tachoReconcileEmpty =>
      'Im TachoGo-Protokoll gibt es keine Einträge für die Tage auf der Karte.';

  @override
  String get tachoReconcileError =>
      'Die Kartendatei konnte nicht gelesen werden.';

  @override
  String get tachoImport => 'Ins Protokoll übernehmen';

  @override
  String get tachoImportTitle => 'Kartendaten ins Protokoll übernehmen?';

  @override
  String tachoImportText(String holder, String from, String until) {
    return '$holder. TachoGo-Einträge vom $from bis $until werden durch die Kartendaten ersetzt. Wo die Karte die Tätigkeit nicht kennt, bleiben die Protokolleinträge; wo beides leer ist, gilt Ruhezeit. Die alten Einträge bleiben erhalten und lassen sich wiederherstellen.';
  }

  @override
  String tachoImportHolder(String name, String number) {
    return '$name, Karte …$number';
  }

  @override
  String get tachoImportUnknownHolder => 'Karte ohne Inhaberdaten';

  @override
  String get tachoImportDone =>
      'Die Kartendaten wurden ins Protokoll übernommen.';

  @override
  String get tachoImportUndo => 'Rückgängig machen';

  @override
  String get tachoImportUndone => 'Das Protokoll ist wieder wie vorher.';

  @override
  String get tachoImportForeign =>
      'Das ist die Karte eines anderen Fahrers: Das Protokoll gehört zu einer anderen Karte. Den Abgleich ansehen geht, übernehmen nicht.';

  @override
  String get tachoReconcileImportNote =>
      'Die Karte hat Vorrang vor dem Protokoll: Sie sieht der Kontrolleur. „Ins Protokoll übernehmen“ ersetzt die TachoGo-Einträge der letzten 56 Tage durch die Kartendaten.';

  @override
  String get tachoMakerTitle => 'Ihr Fahrtenschreiber';

  @override
  String get tachoSeStepConsent =>
      'Wenn der Fahrtenschreiber fragt, ob er persönliche Daten weitergeben darf, antworten Sie mit „Ja“. Haben Sie „Nein“ gewählt: Menü Einstellungen → Fahrereinwilligung.';

  @override
  String get tachoSeStepBluetooth =>
      'Schalten Sie im Menü des Fahrtenschreibers Bluetooth ein: Einstellungen → Bluetooth → Bluetooth aktivieren.';

  @override
  String get tachoSeStepPair =>
      'Wählen Sie dort „Neues Gerät koppeln“: Für die Kopplung haben Sie 5 Minuten. Wählen Sie in den Bluetooth-Einstellungen des Telefons SE5000-… und bestätigen Sie die Kopplung auf Telefon und Fahrtenschreiber.';

  @override
  String get tachoSeStepConnect =>
      'Sobald der Fahrtenschreiber die abgeschlossene Kopplung anzeigt, tippen Sie unten auf die Schaltfläche und wählen Sie den Fahrtenschreiber.';

  @override
  String get tachoSeFailNotBonded =>
      'Das Telefon ist noch nicht mit dem Fahrtenschreiber gekoppelt. Im Menü des Fahrtenschreibers: Einstellungen → Bluetooth → Neues Gerät koppeln, dann innerhalb von 5 Minuten den Fahrtenschreiber in den Bluetooth-Einstellungen des Telefons wählen. Kehren Sie danach hierher zurück.';

  @override
  String get tachoSeFailPairing =>
      'Die Kopplung wurde nicht abgeschlossen. Entfernen Sie den Fahrtenschreiber in den Bluetooth-Einstellungen des Telefons und das Telefon aus der Geräteliste des Fahrtenschreibers und koppeln Sie neu. Nach einem Wechsel der Fahrerkarte ist eine neue Kopplung nötig.';

  @override
  String get tachoUnverified =>
      'Dieser Fahrtenschreiber ist mit TachoGo noch nicht geprüft: Wir zeigen seine Daten, führen danach aber kein Protokoll. Vergleichen Sie die Werte mit dem Display des Fahrtenschreibers und melden Sie ein Problem, wenn etwas nicht stimmt.';

  @override
  String get tachoSoftware => 'Softwareversion';

  @override
  String tachoUpdateNeeded(String model) {
    return 'Die Software des Fahrtenschreibers muss auf $model aktualisiert werden.';
  }

  @override
  String get iosLocationUsage =>
      'TachoGo schaltet von selbst auf „Lenken“, wenn das Fahrzeug losfährt, und nach dem Anhalten auf „Andere Arbeit“. Koordinaten werden weder gespeichert noch gesendet — nur die Geschwindigkeit dient zur Bewegungserkennung.';

  @override
  String get iosBluetoothUsage =>
      'TachoGo verbindet sich per Bluetooth mit dem Fahrtenschreiber und liest Tätigkeit, Zeiten und Daten der Fahrerkarte aus. Am Fahrtenschreiber wird nichts verändert.';
}
