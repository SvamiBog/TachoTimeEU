// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get appTitle => 'TachoGo';

  @override
  String get navHome => 'Domov';

  @override
  String get navJournal => 'Denník';

  @override
  String get navSettings => 'Nastavenia';

  @override
  String get navMore => 'Viac';

  @override
  String get close => 'Zavrieť';

  @override
  String get back => 'Späť';

  @override
  String ofLimit(String limit) {
    return 'z $limit';
  }

  @override
  String get premiumLock => 'Dostupné v Premium';

  @override
  String hoursShort(int hours) {
    return '$hours h';
  }

  @override
  String daysShort(int days) {
    return '$days d';
  }

  @override
  String spokenHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hodín',
      many: '$count hodiny',
      few: '$count hodiny',
      one: '$count hodina',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minút',
      many: '$count minúty',
      few: '$count minúty',
      one: '$count minúta',
    );
    return '$_temp0';
  }

  @override
  String spokenOverrun(String duration) {
    return 'prekročenie o $duration';
  }

  @override
  String get modeDriving => 'Jazda';

  @override
  String get modeRest => 'Odpočinok';

  @override
  String get modeWork => 'Práca';

  @override
  String get modeWorkFull => 'Iná práca';

  @override
  String get modeAvailability => 'Pohotovosť';

  @override
  String get modeNone => 'Nie je zvolený režim';

  @override
  String modeSince(String time) {
    return 'od $time';
  }

  @override
  String get switchFailed => 'Režim sa neprepol. Skúste to znova.';

  @override
  String homeShiftSince(String date, String time) {
    return '$date · zmena od $time';
  }

  @override
  String homeNoShift(String date) {
    return '$date · zmena nezačala';
  }

  @override
  String get homeLoadError =>
      'Denník sa nepodarilo otvoriť. Reštartujte aplikáciu — ak to nepomôže, napíšte nám cez „Viac“.';

  @override
  String get heroUntilBreak => 'Do prestávky';

  @override
  String get heroBreak => 'Prestávka';

  @override
  String get heroDailyRest => 'Denný odpočinok';

  @override
  String get heroWeeklyRest => 'Týždenný odpočinok';

  @override
  String heroContinuousOf(String time, String limit) {
    return 'bez prestávky $time z $limit';
  }

  @override
  String get heroOffDutyHint =>
      'Zmena skončila. Ďalšia začne ľubovoľným režimom okrem odpočinku.';

  @override
  String get bannerBreakNeeded45 =>
      'Potrebujete prestávku 45 min alebo 15 + 30';

  @override
  String get bannerBreakNeeded30 => 'Potrebujete druhú časť prestávky: 30 min';

  @override
  String bannerOnBreak(String time, int required) {
    return 'Prestávka $time z $required min';
  }

  @override
  String bannerBreakCounted(String limit) {
    return 'Prestávka započítaná — môžete jazdiť $limit';
  }

  @override
  String get sectionAlerts => 'Upozornenia';

  @override
  String get sectionToday => 'Dnes';

  @override
  String get sectionRest => 'Odpočinok';

  @override
  String get sectionWeek => 'Týždeň';

  @override
  String get rowContinuous => 'Jazda bez prestávky';

  @override
  String get chipBreakSoon => 'čoskoro prestávka';

  @override
  String get chipExceeded => 'prekročené';

  @override
  String get chipLimiting => 'minie sa skôr';

  @override
  String get chipShiftSoon => 'čoskoro koniec';

  @override
  String get chipLimitSoon => 'čoskoro limit';

  @override
  String get chipRestSoon => 'čoskoro odpočinok';

  @override
  String chipTimes(int hours, int count) {
    return '$hours h ×$count';
  }

  @override
  String limitOf(String limit) {
    return 'limit $limit';
  }

  @override
  String leftUntil(String left, String time) {
    return 'zostáva $left → $time';
  }

  @override
  String left(String left) {
    return 'zostáva $left';
  }

  @override
  String limitLeft(int hours, String left) {
    return '$hours h: zostáva $left';
  }

  @override
  String limitLeftUntil(int hours, String left, String time) {
    return '$hours h: zostáva $left → $time';
  }

  @override
  String limitUntil(int hours, String time) {
    return '$hours h → $time';
  }

  @override
  String get rowWorkday => 'Pracovný deň';

  @override
  String get workdayNoShift => 'Zmena nezačala';

  @override
  String workdayElapsed(String time) {
    return 'uplynulo $time';
  }

  @override
  String workdayLeftTo(int hours) {
    return 'zostáva do $hours h';
  }

  @override
  String get rowDailyDriving => 'Denná jazda';

  @override
  String get rowBreak => 'Prestávka';

  @override
  String breakTaken(int minutes, String time) {
    return 'Čerpané $minutes min o $time';
  }

  @override
  String breakStillNeeded(int minutes) {
    return 'ešte $minutes min';
  }

  @override
  String get breakNotTaken => 'Zatiaľ bez prestávky';

  @override
  String breakResting(String time, int required) {
    return 'Teraz prestávka $time z $required min';
  }

  @override
  String get rowDailyRest => 'Denný odpočinok';

  @override
  String get dailyRestCaption => '11 h bežný · 9 h skrátený';

  @override
  String get dailyRestSplit => '3 + 9';

  @override
  String get rowWeeklyRest => 'Týždenný odpočinok';

  @override
  String get weeklyRestCaption => '45 h bežný · 24 h skrátený';

  @override
  String get chipReducedAvailable => '24 h možný';

  @override
  String get chipReducedUnavailable => 'len 45 h';

  @override
  String get statusNotStarted => 'nezačal';

  @override
  String statusInProgress(String time) {
    return 'prebieha $time';
  }

  @override
  String statusBy(String when) {
    return 'do $when';
  }

  @override
  String get statusNoData => 'bez údajov';

  @override
  String get rowWeeklyDriving => 'Týždenná jazda';

  @override
  String get rowFortnightDriving => 'Jazda za dva týždne';

  @override
  String get rowWorkWeek => 'Pracovný týždeň';

  @override
  String workWeekSince(String since) {
    return 'od $since';
  }

  @override
  String get workWeekUnknown =>
      'Chýbajú údaje o predchádzajúcom týždennom odpočinku';

  @override
  String get workWeekRestEnd => 'Koniec týždenného odpočinku';

  @override
  String workWeekDeadline(int hours) {
    return '$hours h — začať týždenný odpočinok';
  }

  @override
  String get workWeekOnRest =>
      'Prebieha týždenný odpočinok: nový pracovný týždeň začne po ňom.';

  @override
  String get workWeekShifts => 'Zmeny pracovného týždňa';

  @override
  String get workWeekNoShifts => 'Od týždenného odpočinku zatiaľ žiadne zmeny';

  @override
  String get workWeekRule =>
      'Týždenný odpočinok začnite najneskôr 144 h (6 dní) po konci predchádzajúceho.';

  @override
  String get cardTitle => 'Stiahnutie karty';

  @override
  String cardCaption(String last, String due) {
    return 'naposledy $last · do $due';
  }

  @override
  String get cardNever => 'Zadajte posledné stiahnutie';

  @override
  String cardSheetLast(String date) {
    return 'Posledné stiahnutie: $date';
  }

  @override
  String get cardSheetNever => 'Stiahnutie zatiaľ nebolo zadané.';

  @override
  String get cardSheetRule => 'Kartu treba sťahovať aspoň raz za 28 dní.';

  @override
  String get cardMarkToday => 'Stiahnuté dnes';

  @override
  String get cardMarked => 'Stiahnutie zadané';

  @override
  String get workdayStart => 'Začiatok zmeny';

  @override
  String workdayRegular(int hours) {
    return '$hours h — bežný deň';
  }

  @override
  String workdayRegularHint(String left) {
    return 'potom bežný odpočinok 11 h · zostáva $left';
  }

  @override
  String workdayExtended(int hours) {
    return '$hours h — predĺžený deň';
  }

  @override
  String workdayExtendedHint(int count) {
    return 'potom skrátený odpočinok 9 h · zostáva ×$count';
  }

  @override
  String get workdayRule =>
      'Odpočinok musí skončiť najneskôr 24 h od začiatku zmeny. Skrátiť ho na 9 h môžete najviac trikrát medzi dvoma týždennými odpočinkami.';

  @override
  String get dailyRestOngoing => 'Odpočinok prebieha';

  @override
  String get dailyRestStartBy => 'Začnite odpočinok najneskôr';

  @override
  String dailyRestReducedBy(int hours, String time) {
    return 'skrátený $hours h — do $time';
  }

  @override
  String get dailyRestOptions => 'Ako dlho odpočívať';

  @override
  String dailyRestMilestone(int hours, String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'split': 'prvá časť rozdeleného',
      'reduced': 'skrátený',
      'other': 'bežný',
    });
    return '$hours h — $_temp0';
  }

  @override
  String get dailyRestReached => 'splnené';

  @override
  String dailyRestLeftCount(String left, int count) {
    return 'zostáva $left · zostáva ×$count';
  }

  @override
  String get dailyRestNoReduced =>
      'do týždenného odpočinku už nezostáva žiadne skrátenie';

  @override
  String get dailyRestSplitHint =>
      'potom odpočinok aspoň 9 h — spolu aspoň 12 h';

  @override
  String get dailyRestStartLatest => 'začať najneskôr';

  @override
  String dailyRestStartLatestCount(int count) {
    return 'začať najneskôr · zostáva ×$count';
  }

  @override
  String get dailyRestInShift =>
      'Do 9 h je to prestávka v zmene, od 9 h denný odpočinok. Skončili ste prácu? Ťuknite na „Ukončiť deň“.';

  @override
  String get dailyRestRule =>
      'Bežný odpočinok: 11 h v kuse. Skrátený: 9 h, až trikrát medzi dvoma týždennými odpočinkami. Rozdelený: 3 + 9 h. Odpočinok musí skončiť najneskôr 24 h od začiatku zmeny.';

  @override
  String get drivingCorrect => 'Opraviť jazdu za deň';

  @override
  String get drivingUsedUp => 'vyčerpané';

  @override
  String drivingExtensionsLeft(int count) {
    return 'dvakrát týždenne · zostáva ×$count';
  }

  @override
  String get drivingNoExtensions => 'predĺženia v tomto týždni sú vyčerpané';

  @override
  String get drivingDailyRule =>
      'Medzi dvoma dennými odpočinkami najviac 9 h za volantom, dvakrát týždenne 10 h. Týždeň začína v pondelok o 00:00.';

  @override
  String drivingWeekSince(String date) {
    return 'týždeň od $date';
  }

  @override
  String drivingWeekLimit(int hours) {
    return '$hours h — za týždeň';
  }

  @override
  String drivingFortnightLimit(int hours) {
    return '$hours h — za dva týždne';
  }

  @override
  String drivingFortnightHint(String previous, String left) {
    return 'minulý týždeň $previous · zostáva $left';
  }

  @override
  String drivingFortnightLimits(String left) {
    return 'Skôr skončí limit za dva týždne: tento týždeň zostáva $left.';
  }

  @override
  String get drivingWeekShifts => 'Zmeny týždňa';

  @override
  String get drivingNoShifts => 'Tento týždeň zatiaľ žiadne zmeny';

  @override
  String get drivingWeekRule =>
      'Za týždeň do 56 h jazdy, za dva po sebe idúce týždne do 90 h. Týždeň trvá od pondelka 00:00 do nedele 24:00.';

  @override
  String get drivingCanDrive => 'Môžete jazdiť ešte';

  @override
  String drivingStop(String stop) {
    String _temp0 = intl.Intl.selectLogic(stop, {
      'breakDue': 'do prestávky',
      'workday': 'do konca pracovného dňa',
      'daily': 'do limitu dennej jazdy',
      'weekly': 'do týždenného limitu',
      'fortnight': 'do dvojtýždňového limitu',
      'other': 'do limitu',
    });
    return '$_temp0';
  }

  @override
  String drivingStopped(String stop) {
    String _temp0 = intl.Intl.selectLogic(stop, {
      'breakDue': 'potrebná prestávka',
      'workday': 'pracovný deň sa skončil',
      'daily': 'denná jazda vyčerpaná',
      'weekly': 'týždenná jazda vyčerpaná',
      'fortnight': 'jazda za dva týždne vyčerpaná',
      'other': 'limit vyčerpaný',
    });
    return '$_temp0';
  }

  @override
  String get drivingContinuousNow => 'Za volantom bez prestávky';

  @override
  String drivingBreakDue(String time) {
    return '$time — potrebná prestávka';
  }

  @override
  String get drivingThisShift => 'V tejto zmene';

  @override
  String get drivingThisWeek => 'Tento týždeň';

  @override
  String get workdayEndDay => 'Ukončiť deň';

  @override
  String get workdayEndDayHint =>
      'Odpočinok začne teraz a ukončí zmenu, aj keď bude kratší ako 9 h.';

  @override
  String get endDayDriving => 'Jazda za deň';

  @override
  String get endDayDrivingHint =>
      'Ako dlho ste dnes celkovo šoférovali? Stačí súčet.';

  @override
  String todayDate(String date) {
    return 'Dnes, $date';
  }

  @override
  String infrArticle(String regulation, String article) {
    return 'EÚ $regulation · čl. $article';
  }

  @override
  String get infrContinuousExceededTitle => 'Prekročená jazda bez prestávky';

  @override
  String infrContinuousExceededText(String limit, String time, int required) {
    return 'Jazda bez prestávky dlhšia ako $limit o $time. Zastavte a urobte si prestávku $required min.';
  }

  @override
  String get infrBreakSoonTitle => 'Čoskoro prestávka';

  @override
  String infrBreakSoonText(String limit, String time, int required) {
    return 'Do limitu $limit zostáva $time. Je potrebná prestávka $required min.';
  }

  @override
  String get infrDailyDriveExceededTitle => 'Prekročený denný čas jazdy';

  @override
  String infrDailyDriveExceededText(String limit, String time) {
    return 'Viac ako $limit o $time. Začnite denný odpočinok.';
  }

  @override
  String get infrDailyDriveSoonTitle => 'Končí denný čas jazdy';

  @override
  String infrDailyDriveSoonText(String limit, String time) {
    return 'Do limitu $limit zostáva $time.';
  }

  @override
  String get infrExtensionInUseTitle => 'Prebieha predĺženie na 10 h';

  @override
  String infrExtensionInUseText(int count) {
    return 'Zostávajúce predĺženia tento týždeň: $count.';
  }

  @override
  String get infrShiftExceededTitle => 'Prekročený pracovný deň';

  @override
  String infrShiftExceededText(String limit, String time) {
    return 'Zmena dlhšia ako $limit o $time. Začnite denný odpočinok.';
  }

  @override
  String get infrShiftSoonTitle => 'Čoskoro koniec pracovného dňa';

  @override
  String infrShiftSoonText(String time) {
    return 'Začnite denný odpočinok najneskôr o $time.';
  }

  @override
  String get infrWeeklyDriveExceededTitle => 'Prekročený týždenný čas jazdy';

  @override
  String infrWeeklyDriveExceededText(String limit, String time) {
    return 'Viac ako $limit o $time.';
  }

  @override
  String get infrWeeklyDriveSoonTitle => 'Končí týždenný čas jazdy';

  @override
  String infrWeeklyDriveSoonText(String limit, String time) {
    return 'Do $limit zostáva $time.';
  }

  @override
  String get infrFortnightDriveExceededTitle =>
      'Prekročená jazda za dva týždne';

  @override
  String infrFortnightDriveExceededText(String limit, String time) {
    return 'Viac ako $limit o $time.';
  }

  @override
  String get infrFortnightDriveSoonTitle => 'Končí jazda za dva týždne';

  @override
  String infrFortnightDriveSoonText(String limit, String time) {
    return 'Do $limit zostáva $time.';
  }

  @override
  String get infrWeeklyRestOverdueTitle => 'Týždenný odpočinok po termíne';

  @override
  String infrWeeklyRestOverdueText(String time) {
    return 'Od predchádzajúceho týždenného odpočinku uplynulo viac ako 144 h — o $time.';
  }

  @override
  String get infrWeeklyRestSoonTitle => 'Čoskoro týždenný odpočinok';

  @override
  String infrWeeklyRestSoonText(String time) {
    return 'Začnite týždenný odpočinok najneskôr o $time.';
  }

  @override
  String get infrWeeklyRestContinueTitle => 'Neprerušujte odpočinok';

  @override
  String infrWeeklyRestContinueText(String time) {
    return 'Termín týždenného odpočinku uplynul. Odpočívajte ešte $time, aby sa odpočinok počítal ako týždenný.';
  }

  @override
  String get infrCompensationSoonTitle => 'Blíži sa termín náhrady';

  @override
  String infrCompensationSoonText(String time, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dní',
      many: '$days dňa',
      few: '$days dni',
      one: '$days deň',
    );
    return 'Pripojte $time k odpočinku aspoň 9 h. Do termínu $_temp0.';
  }

  @override
  String get infrCompensationOverdueTitle => 'Náhrada po termíne';

  @override
  String infrCompensationOverdueText(String time, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dní',
      many: '$days dňa',
      few: '$days dni',
      one: '$days deň',
    );
    return 'Náhrada $time za skrátený týždenný odpočinok nebola vybraná. Omeškanie — $_temp0.';
  }

  @override
  String get infrReducedRestsExceededTitle => 'Priveľa skrátených odpočinkov';

  @override
  String infrReducedRestsExceededText(int count) {
    return 'Skrátených odpočinkov od týždenného: $count, povolené sú 3.';
  }

  @override
  String get infrReducedWeeklyRestWithoutRightTitle =>
      'Tento odpočinok sa nesmel skrátiť';

  @override
  String infrReducedWeeklyRestWithoutRightText(String time) {
    return 'Posledný týždenný odpočinok mal byť bežný: 45 h. Chýbalo $time.';
  }

  @override
  String get infrFullWeeklyRestRequiredTitle =>
      'Treba bežný týždenný odpočinok';

  @override
  String infrFullWeeklyRestRequiredText(String time) {
    return 'Teraz skracovať nemožno: odpočívajte celých 45 h. Zostáva $time.';
  }

  @override
  String get infrCardOverdueTitle => 'Stiahnutie karty po termíne';

  @override
  String infrCardOverdueText(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dňami',
      many: '$days dňa',
      few: '$days dňami',
      one: '$days dňom',
    );
    return 'Lehota 28 dní uplynula pred $_temp0.';
  }

  @override
  String get infrCardSoonTitle => 'Čoskoro stiahnutie karty';

  @override
  String infrCardSoonText(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dní',
      many: '$days dňa',
      few: '$days dni',
      one: '$days deň',
    );
    return 'Zostáva $_temp0.';
  }

  @override
  String get ferryTitle => 'Trajekt / vlak';

  @override
  String get ferryHint =>
      'Odpočinok možno prerušiť najviac dvakrát, spolu najdlhšie na 1 h. Kým trajekt pláva, jazda sa sama nezapne.';

  @override
  String get ferryOn => 'trajekt';

  @override
  String breakHero(String limit) {
    return 'Prestávka po $limit jazdy';
  }

  @override
  String breakPartDone(int minutes) {
    return '$minutes min ✓';
  }

  @override
  String breakPart(int minutes) {
    return '$minutes min';
  }

  @override
  String breakPartLeft(int minutes) {
    return '$minutes min — zostáva';
  }

  @override
  String breakFirstTaken(String from, String to) {
    return 'Prvá časť čerpaná $from–$to';
  }

  @override
  String get breakNone =>
      'Je potrebná prestávka 45 min v kuse alebo 15 + 30 min.';

  @override
  String get breakSplitTitle => 'Rozdelená prestávka 15 + 30';

  @override
  String get breakSplitText =>
      'Najprv aspoň 15 min, potom aspoň 30 min, len v tomto poradí. Obe časti sa započítajú samy.';

  @override
  String get breakStart => 'Začať prestávku';

  @override
  String get breakOngoing => 'Prestávka prebieha';

  @override
  String get weeklyStartBy => 'Začať najneskôr';

  @override
  String weeklyInTime(String left) {
    return 'o $left — koniec pracovného týždňa (144 h)';
  }

  @override
  String weeklyOverdue(String time) {
    return 'omeškanie $time';
  }

  @override
  String get weeklyOngoing => 'Týždenný odpočinok prebieha';

  @override
  String get weeklyUnknown =>
      'Chýbajú údaje o predchádzajúcom týždennom odpočinku. Termín sa zobrazí po odpočinku od 24 h.';

  @override
  String get weeklyNext => 'Ďalší odpočinok';

  @override
  String get weeklyFull => 'Bežný';

  @override
  String get weeklyFullHint => 'nie v kabíne';

  @override
  String get weeklyReduced => 'Skrátený';

  @override
  String get weeklyReducedYes => 'možný · s náhradou';

  @override
  String get weeklyReducedNo => 'nemožný — treba bežný';

  @override
  String get weeklyHistory => 'História';

  @override
  String weeklyPrevious(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'full': 'bežný',
      'reduced': 'skrátený',
      'other': 'nedostatočný',
    });
    return 'Predchádzajúci · $_temp0';
  }

  @override
  String get weeklyNow => 'teraz';

  @override
  String get weeklyCompensation => 'Dlh náhrady';

  @override
  String get weeklyCompensationNone => 'žiadny';

  @override
  String weeklyCompensationValue(String time, String date) {
    return '$time do $date';
  }

  @override
  String weeklyCompensationFor(String date) {
    return 'za odpočinok $date';
  }

  @override
  String weeklyTwoReducedNote(String debt, String total) {
    return 'Dva skrátené za sebou dávajú jeden dlh $debt. Berie sa v jednom bloku tesne pred ďalším týždenným odpočinkom: spolu $total odpočinku v kuse.';
  }

  @override
  String weeklyCompensationForTwo(String first, String second) {
    return 'za odpočinky $first a $second';
  }

  @override
  String compensationTogetherWith(String date) {
    return 'spolu s odpočinkom $date';
  }

  @override
  String get weeklyMobilityOn =>
      'Balík mobility: v medzinárodnej doprave môžete čerpať dva skrátené týždenné odpočinky za sebou, ak sú oba mimo krajiny firmy. Náhradu čerpajte do konca tretieho týždňa.';

  @override
  String get weeklyMobilityOff =>
      'Náhradu za skrátený týždenný odpočinok pripojte k odpočinku aspoň 9 h do konca tretieho týždňa.';

  @override
  String get weeklyStartRest => 'Začať odpočinok';

  @override
  String get countryTitle => 'Výber krajiny';

  @override
  String countryChip(String start, String end) {
    return 'Krajina začiatku $start, konca $end. Zmeniť';
  }

  @override
  String countryChipNoEnd(String start) {
    return 'Krajina začiatku $start, konca nezvolená. Zmeniť';
  }

  @override
  String get countryChipNone => 'Krajina zmeny nie je zvolená. Zvoliť';

  @override
  String countryStartTab(String code) {
    return 'Začiatok · $code';
  }

  @override
  String countryEndTab(String code) {
    return 'Koniec · $code';
  }

  @override
  String get countryNextShift => 'Krajina ďalšej zmeny';

  @override
  String get countrySearch => 'Krajina alebo kód';

  @override
  String get countryFrequent => 'Často používané';

  @override
  String get countryClearEnd => 'Neuvádzať';

  @override
  String get countryNotFound => 'Nič sa nenašlo';

  @override
  String get countryFooter =>
      'Krajinu začiatku a konca zmeny zadáva vodič do tachografu.';

  @override
  String countryName(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'A': 'Rakúsko',
      'AL': 'Albánsko',
      'AND': 'Andorra',
      'ARM': 'Arménsko',
      'AZ': 'Azerbajdžan',
      'B': 'Belgicko',
      'BG': 'Bulharsko',
      'BIH': 'Bosna a Hercegovina',
      'BY': 'Bielorusko',
      'CH': 'Švajčiarsko',
      'CY': 'Cyprus',
      'CZ': 'Česko',
      'D': 'Nemecko',
      'DK': 'Dánsko',
      'E': 'Španielsko',
      'EST': 'Estónsko',
      'F': 'Francúzsko',
      'FIN': 'Fínsko',
      'FL': 'Lichtenštajnsko',
      'GE': 'Gruzínsko',
      'GR': 'Grécko',
      'H': 'Maďarsko',
      'HR': 'Chorvátsko',
      'I': 'Taliansko',
      'IRL': 'Írsko',
      'IS': 'Island',
      'KZ': 'Kazachstan',
      'L': 'Luxembursko',
      'LT': 'Litva',
      'LV': 'Lotyšsko',
      'M': 'Malta',
      'MC': 'Monako',
      'MD': 'Moldavsko',
      'MK': 'Severné Macedónsko',
      'MNE': 'Čierna Hora',
      'N': 'Nórsko',
      'NL': 'Holandsko',
      'P': 'Portugalsko',
      'PL': 'Poľsko',
      'RO': 'Rumunsko',
      'RSM': 'San Maríno',
      'RUS': 'Rusko',
      'S': 'Švédsko',
      'SK': 'Slovensko',
      'SLO': 'Slovinsko',
      'SRB': 'Srbsko',
      'TJ': 'Tadžikistan',
      'TM': 'Turkménsko',
      'TR': 'Turecko',
      'UA': 'Ukrajina',
      'UK': 'Spojené kráľovstvo',
      'UZ': 'Uzbekistan',
      'V': 'Vatikán',
      'other': '$code',
    });
    return '$_temp0';
  }

  @override
  String get journalExport => 'Export výkazu';

  @override
  String get journalCurrent => 'aktuálny';

  @override
  String get journalDriving => 'Jazda';

  @override
  String get journalFortnight => 'Za 2 týž.';

  @override
  String journalOf(int limit) {
    return 'z $limit';
  }

  @override
  String get journalCollapsedDriving => 'jazda';

  @override
  String journalWeekSpoken(String range, String driving, String fortnight) {
    return 'Týždeň $range. Jazda $driving z 56 h, za dva týždne $fortnight z 90 h';
  }

  @override
  String get journalShift => 'Zmena';

  @override
  String get journalWeeklyShort => 'týž.';

  @override
  String get journalOngoing => 'prebieha';

  @override
  String get journalManual => 'ručne';

  @override
  String get journalAddShift => 'Zmena';

  @override
  String get journalAddShiftSpoken => 'Pridať zmenu';

  @override
  String get journalEmpty =>
      'Zatiaľ žiadne zmeny. Prepnite režim na hlavnej obrazovke alebo pridajte zmenu ručne.';

  @override
  String restStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'full': 'bežný',
      'reduced': 'skrátený',
      'other': 'nedostatočný',
    });
    return '$_temp0';
  }

  @override
  String journalWeeklyRest(String status) {
    return 'Týždenný odpočinok · $status';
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
    return '$date, $route, $time. Jazda $driving, zmena $span, odpočinok $rest';
  }

  @override
  String get journalRestNone => 'žiadny';

  @override
  String get journalRestWeekly => 'týždenný';

  @override
  String get journalLoadError =>
      'Denník sa nepodarilo otvoriť. Reštartujte aplikáciu — ak to nepomôže, napíšte nám cez „Viac“.';

  @override
  String get dayTitle => 'Zmena';

  @override
  String get daySummary => 'Súhrn';

  @override
  String get dayBreaks => 'Prestávky';

  @override
  String get dayContinuousAtEnd => 'Bez prestávky na konci zmeny';

  @override
  String get dayRestAfter => 'Odpočinok po zmene';

  @override
  String dayRestKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'daily': 'Denný',
      'weekly': 'Týždenný',
      'other': 'Nezačal',
    });
    return '$_temp0';
  }

  @override
  String get daySplitRest => 'rozdelený 3 + 9';

  @override
  String get dayNotes => 'Poznámky';

  @override
  String get dayEdit => 'Upraviť zmenu';

  @override
  String get dayNotFound => 'Táto zmena už v denníku nie je.';

  @override
  String dayRestUntil(String time) {
    return 'do $time';
  }

  @override
  String get dayHoursTitle => 'Po hodinách';

  @override
  String dayHoursSpoken(String start, String end) {
    return 'Graf zmeny po hodinách, od $start do $end';
  }

  @override
  String get dayHoursFromCard => 'Z karty vodiča';

  @override
  String get dayProblemsTitle => 'Porušenia v zmene';

  @override
  String get dayProblemsNone => 'Žiadne porušenia';

  @override
  String get dayProblemsError => 'Porušenia sa nepodarilo vypočítať.';

  @override
  String dayProblemSince(String time) {
    return 'od $time';
  }

  @override
  String get dayRecords => 'Všetky záznamy';

  @override
  String get save => 'Uložiť';

  @override
  String get cancel => 'Zrušiť';

  @override
  String get done => 'Hotovo';

  @override
  String get delete => 'Vymazať';

  @override
  String get unitHours => 'h';

  @override
  String get unitMinutes => 'min';

  @override
  String get pickerHours => 'Hodiny';

  @override
  String get pickerMinutes => 'Minúty';

  @override
  String get pickerTime => 'Čas';

  @override
  String get pickerPrevMonth => 'Predchádzajúci mesiac';

  @override
  String get pickerNextMonth => 'Ďalší mesiac';

  @override
  String pickerRange(String min, String max) {
    return 'Možné od $min do $max';
  }

  @override
  String get shiftNewTitle => 'Nová zmena';

  @override
  String get shiftSection => 'Zmena';

  @override
  String get shiftStart => 'Začiatok';

  @override
  String get shiftEnd => 'Koniec';

  @override
  String get shiftOnRoad => 'na ceste';

  @override
  String get shiftChoose => 'Zvoliť';

  @override
  String get shiftNowOngoing => 'Teraz (prebieha)';

  @override
  String get shiftDuration => 'Trvanie';

  @override
  String get shiftNowSuffix => 'teraz';

  @override
  String shiftCountrySpoken(String side, String code) {
    return '$side: krajina $code. Zmeniť';
  }

  @override
  String shiftDateSpoken(String side, String date, String time) {
    return '$side: $date, $time. Zmeniť';
  }

  @override
  String get shiftDriving => 'Jazda';

  @override
  String get shiftPerDay => 'Za deň';

  @override
  String get shiftLiveContinuous => 'počíta sa podľa prestávok';

  @override
  String get shiftDrivingAfterRest => 'najprv vyberte odpočinok po zmene';

  @override
  String get shiftRestNone => 'Nezačal';

  @override
  String get shiftRestDaily => 'Denný';

  @override
  String get shiftRestWeekly => 'Týždenný';

  @override
  String get shiftSplit => 'Rozdelený odpočinok 3 + 9';

  @override
  String get shiftSplitHint => 'Najprv 3 h, potom 9 h';

  @override
  String shiftRestUntilNext(String when) {
    return 'Do začiatku zmeny: $when';
  }

  @override
  String get shiftRestAutoHint => 'Trvá do začiatku ďalšej zmeny';

  @override
  String get shiftRestCountsWeekly =>
      'Od 24 h sa odpočinok počíta ako týždenný';

  @override
  String get shiftNotesHint => 'Napríklad: trajekt, čakanie na nakládku';

  @override
  String get shiftDelete => 'Vymazať zmenu';

  @override
  String get shiftDeleteTitle => 'Vymazať zmenu?';

  @override
  String get shiftDeleteManual => 'Zmena sa vymaže z denníka.';

  @override
  String get shiftDeleteRecorded =>
      'Všetky režimy tejto zmeny sa vymažú. Nebude sa dať vrátiť ich späť.';

  @override
  String get shiftErrStartCountry => 'Zvoľte krajinu začiatku zmeny';

  @override
  String get shiftErrEndCountry => 'Uveďte krajinu konca zmeny';

  @override
  String get shiftErrEndBeforeStart => 'Koniec zmeny je pred začiatkom';

  @override
  String get shiftErrFuture => 'Čas zmeny nemôže byť v budúcnosti';

  @override
  String get shiftErrTooLong => 'Zmena dlhšia ako 30 h — skontrolujte dátumy';

  @override
  String get shiftErrDrivingTooLong => 'Jazda dlhšia ako zmena';

  @override
  String get shiftErrContinuous => 'Jazda bez prestávky dlhšia ako denná';

  @override
  String shiftErrOverlap(String range) {
    return 'Prekrýva sa so zmenou $range';
  }

  @override
  String get shiftErrNotLast =>
      'Po tejto zmene už sú ďalšie — zvoľte odpočinok po nej';

  @override
  String get shiftSaveFailed => 'Uloženie zlyhalo. Skúste to znova.';

  @override
  String get shiftSavedViolations => 'Zmena uložená. Sú tu porušenia';

  @override
  String get shiftSavedViolationsText =>
      'Skontrolujte časy. Ak je všetko správne, porušenia sa zobrazia v denníku a vo výkaze.';

  @override
  String get gotIt => 'Rozumiem';

  @override
  String get shiftLiveHint =>
      'Zmena sa skladá z vašich režimov. Zmeňte začiatok, koniec alebo jazdu a režimy sa posunú.';

  @override
  String get shiftConvertHint =>
      'Zmenili ste čas, jazdu alebo odpočinok: zmena sa uloží ako súčty, bez režimov s časmi.';

  @override
  String get shiftLiveConvertHint =>
      'Jazda zadaná ako súčet: zmena sa uloží bez režimov s časmi. Odpočinok po nej pokračuje.';

  @override
  String shiftEndNowHint(String time) {
    return 'Zmena skončí o $time, potom začne odpočinok.';
  }

  @override
  String get shiftResumeHint =>
      'Odpočinok po zmene sa vymaže a zmena bude pokračovať.';

  @override
  String shiftOngoingHint(String time, String mode) {
    return 'Zmena bude aktuálna od $time, režim „$mode“. Ak teraz platí iný, prepnite ho na hlavnej obrazovke.';
  }

  @override
  String get shiftUnsavedTitle => 'Uložiť zmeny?';

  @override
  String get shiftUnsavedText => 'Bez uloženia sa úpravy stratia.';

  @override
  String get shiftDiscard => 'Neukladať';

  @override
  String get shiftDateTimeTitle => 'Dátum a čas zmeny';

  @override
  String driveEditSubtitle(String date) {
    return 'Oprava · $date';
  }

  @override
  String get driveEditComputed => 'Vypočítané z režimov';

  @override
  String driveEditDiff(String diff) {
    return '$diff oproti výpočtu.';
  }

  @override
  String get driveEditNoChange => 'Čas bez zmeny.';

  @override
  String get driveEditHint =>
      'Prepli ste režim v nesprávnu chvíľu? Opravte to tu — limity sa prepočítajú.';

  @override
  String get driveEditNoDrive =>
      'V tejto zmene sa ešte nejazdilo — nie je čo opraviť.';

  @override
  String get breakCorrection => 'Oprava';

  @override
  String get breakCurrentDuration => 'Aktuálna prestávka';

  @override
  String get breakLastDuration => 'Posledná prestávka';

  @override
  String get breakNoBreak =>
      'V tejto zmene ešte nebola prestávka — nie je čo opraviť.';

  @override
  String get breakEditHint =>
      'Rozdiel prevezme susedný režim, limity sa prepočítajú.';

  @override
  String get workdayChangeStart => 'Zmeniť začiatok zmeny';

  @override
  String get weeklyAddManually => 'Zadať ručne';

  @override
  String get exportPeriod => 'Obdobie';

  @override
  String get exportWeek => 'Tento týždeň';

  @override
  String get exportTwoWeeks => '2 týždne';

  @override
  String get exportDays28 => '28 dní';

  @override
  String get exportDays56 => '56 dní';

  @override
  String get exportCustom => 'Vlastné obdobie';

  @override
  String get exportFrom => 'Od';

  @override
  String get exportTo => 'Do';

  @override
  String exportFromDay(String date) {
    return 'Od $date';
  }

  @override
  String exportToDay(String date) {
    return 'Do $date';
  }

  @override
  String get exportFormat => 'Formát';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportCsv => 'CSV · tabuľka';

  @override
  String get exportPdfHint =>
      'Výkaz nenahrádza údaje z tachografu a karty vodiča.';

  @override
  String get exportCsvHint =>
      'Záznamy režimov po riadkoch, čas v UTC — pre Excel a účtovné programy.';

  @override
  String get exportLanguage => 'Jazyk výkazu';

  @override
  String get exportNotes => 'Krajiny a poznámky';

  @override
  String get exportCreate => 'Vytvoriť výkaz';

  @override
  String exportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zmien',
      many: '$count zmeny',
      few: '$count zmeny',
      one: '$count zmena',
    );
    return '$_temp0 vo výkaze';
  }

  @override
  String get exportEmpty => 'Vo zvolenom období nie sú zmeny.';

  @override
  String get exportFailed => 'Výkaz sa nepodarilo vytvoriť. Skúste to znova.';

  @override
  String exportRangeSpoken(String from, String to) {
    return 'Obdobie od $from do $to';
  }

  @override
  String get reportTitle => 'Výkaz času jazdy a odpočinku';

  @override
  String get reportSubtitle => 'Nariadenie (ES) č. 561/2006 a dohoda AETR';

  @override
  String get reportDriver => 'Vodič';

  @override
  String get reportCard => 'Karta vodiča';

  @override
  String get reportVehicle => 'EČV';

  @override
  String get reportCompany => 'Dopravca';

  @override
  String get reportPeriod => 'Obdobie';

  @override
  String get reportGenerated => 'Vytvorené';

  @override
  String reportTimezone(String zone) {
    return 'Časy podľa časového pásma telefónu ($zone). Dni a týždne výkazu podľa UTC, týždeň začína v pondelok o 00:00, ako v tachografe.';
  }

  @override
  String get reportDate => 'Dátum';

  @override
  String get reportStart => 'Začiatok';

  @override
  String get reportEnd => 'Koniec';

  @override
  String get reportCountries => 'Krajiny';

  @override
  String get reportDriving => 'Jazda';

  @override
  String get reportWork => 'Práca';

  @override
  String get reportAvailability => 'Pohot.';

  @override
  String get reportBreaks => 'Prestávky';

  @override
  String get reportSpan => 'Zmena';

  @override
  String get reportRestAfter => 'Odpočinok po';

  @override
  String get reportNotes => 'Poznámky';

  @override
  String reportWeek(String range) {
    return 'Týždeň $range';
  }

  @override
  String reportWeekTotal(String driving, String fortnight) {
    return 'Spolu: jazda $driving z 56 h · za 2 týždne $fortnight z 90 h';
  }

  @override
  String get reportViolations => 'Porušenia';

  @override
  String get reportNoViolations => 'Podľa denníka bez porušení.';

  @override
  String reportViolationDrive(String date, String time) {
    return '$date: denná jazda $time — viac ako 10 h';
  }

  @override
  String reportViolationSpan(String date, String time, int limit) {
    return '$date: pracovný deň $time — viac ako $limit h';
  }

  @override
  String reportViolationRest(String date, String time) {
    return '$date: odpočinok po zmene $time — nedostatočný';
  }

  @override
  String reportViolationDayDrive(String date, String time, int parts) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$parts zmien',
      many: '$parts zmeny',
      few: '$parts zmeny',
      one: '$parts zmenu',
    );
    return '$date: denná jazda $time za $_temp0 — viac ako 10 h';
  }

  @override
  String reportViolationDaySpan(
    String date,
    String time,
    int limit,
    String rest,
  ) {
    return '$date: pracovný deň $time — viac ako $limit h. Odpočinok medzi zmenami $rest, treba aspoň 9 h';
  }

  @override
  String reportViolationWeek(String range, String time) {
    return 'Týždeň $range: jazda $time — viac ako 56 h';
  }

  @override
  String reportViolationFortnight(String range, String time) {
    return 'Týždeň $range: za dva týždne $time — viac ako 90 h';
  }

  @override
  String get reportMarks => 'Značky';

  @override
  String get reportMarkWarn =>
      '! — jazda predĺžená na 10 h, pracovný deň nad 13 h alebo skrátený odpočinok';

  @override
  String get reportMarkBad => '!! — porušenie';

  @override
  String get reportMarkManual => '* — zmena zadaná ručne ako súhrn';

  @override
  String get reportDisclaimer =>
      'Výkaz vychádza zo záznamov vodiča v aplikácii TachoGo. Nie je to úradný záznam: nenahrádza údaje z tachografu a karty vodiča.';

  @override
  String get reportSignature => 'Podpis vodiča';

  @override
  String reportPage(int page, int pages) {
    return 'Str. $page z $pages';
  }

  @override
  String get openSystemSettings => 'Otvoriť nastavenia';

  @override
  String get settingsGeneral => 'Všeobecné';

  @override
  String get settingsLanguage => 'Jazyk';

  @override
  String get settingsLanguageSystem => 'Ako v telefóne';

  @override
  String get settingsTheme => 'Vzhľad';

  @override
  String get themeSystem => 'Systémový';

  @override
  String get themeLight => 'Svetlý';

  @override
  String get themeDark => 'Tmavý';

  @override
  String get settingsRules => 'Pravidlá';

  @override
  String get settingsTachograph => 'Tachograf vo vozidle';

  @override
  String get tachographDigital => 'Digitálny';

  @override
  String get tachographAnalog => 'Analógový';

  @override
  String get settingsMobility => 'Balík mobility';

  @override
  String get settingsMobilityHint =>
      'Dva skrátené týždenné odpočinky za sebou v medzinárodnej doprave';

  @override
  String get settingsCrew => 'Posádka dvoch vodičov';

  @override
  String get settingsCrewHint =>
      'Denný odpočinok 9 h do 30 h od začiatku zmeny';

  @override
  String get settingsNotifications => 'Upozornenia';

  @override
  String get settingsWarnLead => 'Upozorňovať na limity';

  @override
  String get settingsWarnLeadHint => 'Prestávka, koniec dňa, jazda';

  @override
  String get settingsWarnLeadGroup => 'Upozorniť vopred';

  @override
  String leadMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String leadHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours hodín',
      many: '$hours hodiny',
      few: '$hours hodiny',
      one: '$hours hodina',
    );
    return '$_temp0';
  }

  @override
  String get notifyBreak => 'Prestávka';

  @override
  String get notifyShiftEnd => 'Koniec pracovného dňa';

  @override
  String get notifyShiftEndHint => 'Denný a týždenný odpočinok';

  @override
  String get notifyDriving => 'Limit jazdy';

  @override
  String get notifyCard => 'Stiahnutie karty';

  @override
  String get notifyCardHint => 'Každých 28 dní';

  @override
  String get notifyCardLead => 'Vopred';

  @override
  String get notifyCardLeadGroup => 'Upozornenie na stiahnutie karty vopred';

  @override
  String leadDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dní',
      many: '$days dňa',
      few: '$days dni',
      one: '$days deň',
    );
    return '$_temp0';
  }

  @override
  String get notifyAllow => 'Povoliť upozornenia';

  @override
  String get notifyDenied => 'Upozornenia sú vypnuté v nastaveniach telefónu';

  @override
  String get notifyAllowed => 'Upozornenia povolené';

  @override
  String get notifyChannelLimits => 'Limity a porušenia';

  @override
  String get notifyChannelLimitsHint =>
      'Prestávka, koniec pracovného dňa, jazda, týždenný odpočinok, karta';

  @override
  String get notifyChannelRest => 'Odpočinok započítaný';

  @override
  String get notifyChannelRestHint =>
      'Prestávka započítaná, denný a týždenný odpočinok započítaný';

  @override
  String get notifyBreakTakenTitle => 'Prestávka započítaná';

  @override
  String notifyBreakTakenText(int required, String time) {
    return '$required min splnené — môžete jazdiť ešte $time.';
  }

  @override
  String get notifyDailyRestTakenTitle => 'Denný odpočinok započítaný';

  @override
  String notifyDailyRestTakenText(String limit) {
    return 'Bežný odpočinok $limit — môžete začať zmenu.';
  }

  @override
  String get notifyWeeklyRestTakenTitle => 'Týždenný odpočinok započítaný';

  @override
  String notifyWeeklyRestTakenText(String limit) {
    return 'Bežný odpočinok $limit — môžete začať nový pracovný týždeň.';
  }

  @override
  String get serviceChannel => 'Automatické rozpoznanie jazdy';

  @override
  String get serviceChannelHint =>
      'Aktuálny režim a počítadlá, kým beží automatické rozpoznanie';

  @override
  String get serviceStarted => 'Automatické rozpoznanie jazdy zapnuté';

  @override
  String serviceModeTitle(String mode, String time) {
    return '$mode · $time';
  }

  @override
  String get serviceTeamTitle => 'Vozidlo ide';

  @override
  String serviceTeamText(String time) {
    return 'Šoférujete vy? Jazda od $time';
  }

  @override
  String get serviceSuggestTitle => 'Zdá sa, že idete';

  @override
  String serviceSuggestText(String time) {
    return 'Zapnúť jazdu od $time? Odpočinok sa preruší';
  }

  @override
  String serviceDriving(String untilBreak, String dayLeft) {
    return 'Do prestávky $untilBreak · dnes zostáva $dayLeft';
  }

  @override
  String serviceDrivingOver(String time) {
    return 'Treba prestávku: prekročenie o $time';
  }

  @override
  String serviceBreakLeft(String time) {
    return 'Do plnej prestávky $time';
  }

  @override
  String serviceBreakDone(String time) {
    return 'Prestávka započítaná, môžete jazdiť $time';
  }

  @override
  String serviceWorkday(String time, String limit) {
    return 'Pracovný deň $time z $limit';
  }

  @override
  String serviceRestLeft(String limit, String time) {
    return 'Do plného odpočinku $limit: $time';
  }

  @override
  String get serviceDailyRestDone => 'Bežný denný odpočinok započítaný';

  @override
  String get serviceWeeklyRestDone => 'Bežný týždenný odpočinok započítaný';

  @override
  String get serviceNotStartedText =>
      'Jazda sa zapne sama, keď sa vozidlo pohne';

  @override
  String get serviceNoModeText => 'Otvorte TachoGo a zvoľte režim';

  @override
  String get autoTitle => 'Automatické rozpoznanie jazdy';

  @override
  String get autoSwitch => 'Rozpoznávať jazdu podľa GPS';

  @override
  String get autoSwitchHint =>
      'Pohnete sa — jazda, zastavíte — iná práca. Stačí rýchlosť: súradnice sa neukladajú.';

  @override
  String get autoAfterStop => 'Po zastavení';

  @override
  String get autoAfterStopHint => 'Po 3 minútach státia';

  @override
  String get autoStartFromRest => 'Jazda hneď po odpočinku';

  @override
  String get autoStartFromRestHint =>
      'Inak sa najprv opýtame: možno idete ako spolujazdec';

  @override
  String get autoBattery => 'Šetrenie batérie';

  @override
  String get autoBatteryLimited =>
      'Môže zastaviť rozpoznanie. Odoberte TachoGo zo zoznamu šetrenia';

  @override
  String get autoBatteryOk => 'Nebráni práci na pozadí';

  @override
  String get autoAutostart => 'Automatické spustenie a pozadie';

  @override
  String get autoAutostartHint =>
      'Xiaomi, Huawei, Honor, Oppo, Vivo, Samsung: povoľte, inak telefón rozpoznanie zastaví';

  @override
  String get autoBlockedService =>
      'Poloha je v telefóne vypnutá. Zapnite ju na rozpoznanie jazdy.';

  @override
  String get autoBlockedDenied =>
      'Bez prístupu k polohe sa jazda nedá rozpoznať. Stačí len rýchlosť — súradnice sa neukladajú.';

  @override
  String get autoBlockedForever =>
      'Prístup k polohe je zablokovaný. Povoľte ho v nastaveniach telefónu: Poloha → „Počas používania aplikácie“.';

  @override
  String get autoNoAccess =>
      'Bez prístupu k polohe — rozpoznanie nefunguje. Povoľte ho v nastaveniach telefónu.';

  @override
  String get autoEnable => 'Zapnúť rozpoznanie jazdy';

  @override
  String get autoEnabled => 'Rozpoznanie jazdy zapnuté';

  @override
  String get settingsData => 'Údaje';

  @override
  String get settingsExport => 'Export výkazu';

  @override
  String get settingsExportFormats => 'PDF · CSV';

  @override
  String get settingsAnalytics => 'Anonymná štatistika';

  @override
  String get settingsAnalyticsHint =>
      'Ktoré obrazovky vodiči otvárajú — na zlepšenie aplikácie. Bez súradníc, mien a čísel kariet.';

  @override
  String get settingsClear => 'Vymazať všetky údaje';

  @override
  String get clearTitle => 'Vymazať všetky údaje?';

  @override
  String get clearText =>
      'Vymaže sa denník režimov, zmeny, krajiny, poznámky a stiahnutia karty. Nebude sa dať vrátiť ich späť. Nastavenia zostanú.';

  @override
  String get clearConfirm => 'Vymazať';

  @override
  String get clearDone => 'Údaje vymazané';

  @override
  String onbStep(int step, int count) {
    return 'Krok $step z $count';
  }

  @override
  String get onbWelcomeTitle => 'Viete, ako dlho ešte smiete jazdiť';

  @override
  String get onbWelcomeText =>
      'Počítame jazdu, prestávky a odpočinok podľa pravidiel EÚ a AETR a vopred upozorňujeme na limity.';

  @override
  String get onbStart => 'Začať';

  @override
  String get onbNext => 'Ďalej';

  @override
  String get onbDone => 'Hotovo';

  @override
  String get onbModesTitle => 'Štyri režimy — ako v tachografe';

  @override
  String get onbModesText =>
      'Režim prepínajte tlačidlami na hlavnej obrazovke. Počítadlá bežia samy — aj pri zatvorenej aplikácii.';

  @override
  String get onbModeDriving => 'Vozidlo ide, šoférujete vy.';

  @override
  String get onbModeWork => 'Nakládka, kontrola vozidla, doklady.';

  @override
  String get onbModeAvailability =>
      'Čakanie: rad na nakládku, hranica, druhý vodič za volantom.';

  @override
  String get onbModeRest =>
      'Prestávky a odpočinok. Na konci zmeny: „Ukončiť deň“.';

  @override
  String get onbSetupTitle => 'Pár nastavení';

  @override
  String get onbSetupText => 'Neskôr ich môžete zmeniť v nastaveniach.';

  @override
  String get onbMobilityHint => 'Zapnite, ak jazdíte medzinárodné trasy';

  @override
  String onbNotifyText(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minút',
      many: '$minutes minúty',
      few: '$minutes minúty',
      one: '$minutes minútu',
    );
    return 'Upozorníme $_temp0 pred prestávkou a koncom pracovného dňa — aj pri zatvorenej aplikácii.';
  }

  @override
  String get onbAutoText =>
      'Pohnete sa — zapneme jazdu, zastavíte — inú prácu. Po odpočinku sa najprv opýtame. Používame len rýchlosť z GPS: súradnice sa neukladajú ani neposielajú.';

  @override
  String get onbAutoLater => 'Môžete zapnúť neskôr v nastaveniach.';

  @override
  String languageButton(String language) {
    return 'Jazyk: $language';
  }

  @override
  String get vehicleVan => 'Dodávka 2,5–3,5 t';

  @override
  String get onbRulesTitle => 'Hlavné pravidlá';

  @override
  String get onbRulesText =>
      'Rovnaké pre nákladné vozidlá, autobusy aj dodávky.';

  @override
  String get onbRulesMore =>
      'Všetky pravidlá s vysvetlením — „Viac“ → „Návod a pravidlá“.';

  @override
  String get guideTitle => 'Návod a pravidlá';

  @override
  String get guideHowTo => 'Ako používať';

  @override
  String get guideStep1 =>
      'Prepínajte režim tlačidlami na hlavnej obrazovke: jazda, odpočinok, práca alebo pohotovosť.';

  @override
  String get guideStep2 =>
      'Uveďte krajinu začiatku a konca zmeny — ako v tachografe.';

  @override
  String get guideStep3 =>
      'Na prestávku a koniec dňa vás vopred upozorníme. Pomýlili ste sa? Čas sa dá opraviť.';

  @override
  String get guideRules => 'Pravidlá EÚ a AETR';

  @override
  String get guideContinuous => 'Jazda bez prestávky';

  @override
  String guideContinuousText(String full, String first, String second) {
    return 'Potom prestávka $full. Dá sa rozdeliť: najprv $first, potom $second.';
  }

  @override
  String get guideDailyDriving => 'Jazda za deň';

  @override
  String guideDailyDrivingText(String extended) {
    return 'Dvakrát týždenne je povolené až $extended.';
  }

  @override
  String get guideWeeklyDriving => 'Jazda za týždeň';

  @override
  String guideWeeklyDrivingText(String fortnight) {
    return 'Za ľubovoľné dva po sebe idúce týždne — najviac $fortnight.';
  }

  @override
  String get guideDailyRest => 'Denný odpočinok';

  @override
  String guideDailyRestText(String reduced, String first, String second) {
    return 'Medzi týždennými odpočinkami ho možno skrátiť na $reduced — najviac trikrát. Možno ho aj rozdeliť: $first + $second.';
  }

  @override
  String get guideWorkday => 'Pracovný deň';

  @override
  String guideWorkdayText(String window, String regular, String reduced) {
    return 'Zmena aj s odpočinkom sa zmestí do $window: $regular pred bežným odpočinkom, $reduced pred skráteným.';
  }

  @override
  String guideWorkdaySpoken(int first, int second) {
    String _temp0 = intl.Intl.pluralLogic(
      second,
      locale: localeName,
      other: '$second hodín',
      many: '$second hodiny',
      few: '$second hodiny',
      one: '$second hodina',
    );
    return '$first alebo $_temp0';
  }

  @override
  String get guideWeeklyRest => 'Týždenný odpočinok';

  @override
  String guideWeeklyRestText(String reduced) {
    return 'Skrátený — $reduced, s náhradou do konca tretieho týždňa. Bežný odpočinok sa nesmie tráviť v kabíne.';
  }

  @override
  String get guideWorkWeek => 'Pracovný týždeň';

  @override
  String guideWorkWeekText(String period) {
    return 'Ďalší týždenný odpočinok začína najneskôr 6 × $period po konci predchádzajúceho.';
  }

  @override
  String get guideCard => 'Karta vodiča';

  @override
  String guideCardText(String days) {
    return 'Karta sa sťahuje aspoň raz za $days.';
  }

  @override
  String get guideModes => 'Farby a ikony';

  @override
  String get guideNewbie => 'Prvýkrát s tachografom';

  @override
  String get guideNewbieCard => 'Karta je v tachografe počas celej zmeny';

  @override
  String get guideNewbieCardText =>
      'Kartu vložte na začiatku zmeny a vyberte na konci. Čo ste robili bez karty — prácu, pohotovosť alebo odpočinok — zadajte ručne pri ďalšom vložení.';

  @override
  String get guideNewbieApp => 'Aplikácia nenahrádza tachograf';

  @override
  String get guideNewbieAppText =>
      'Úradný záznam je v tachografe. Prepínajte režim tam aj tu — potom budú počítadlá sedieť.';

  @override
  String get guideNewbieBreak => 'Prestávka je len odpočinok';

  @override
  String get guideNewbieBreakText =>
      'Počas prestávky sa nesmie jazdiť ani pracovať. Nakládka a vykládka sú iná práca, nie prestávka.';

  @override
  String get guideNewbieRestPlace => 'Kde odpočívať';

  @override
  String get guideNewbieRestPlaceText =>
      'Denný a skrátený týždenný odpočinok možno tráviť vo vozidle, ak má lôžko a stojí. Bežný týždenný odpočinok a náhradu — len mimo vozidla.';

  @override
  String get guideNewbieCountry => 'Krajiny';

  @override
  String get guideNewbieCountryText =>
      'Krajina sa do tachografu zadáva na začiatku a na konci zmeny. Prechod hranice zaznamená inteligentný tachograf druhej generácie sám, pri starších sa krajina zadáva pri prvej zastávke za hranicou.';

  @override
  String guideVanText(String date) {
    return 'Pravidlá sú rovnaké ako pre nákladné vozidlá. Od $date platia pre dodávky ťažšie ako 2,5 t vrátane prívesu — v medzinárodnej preprave tovaru a v kabotáži. V takej dodávke je inteligentný tachograf druhej generácie, vodič má kartu.';
  }

  @override
  String get guideVanCheck => 'Platia pravidlá pre vašu jazdu';

  @override
  String get guideVanTrip => 'Jazda';

  @override
  String get guideVanTripHint => 'Kabotáž — preprava v rámci inej krajiny EÚ';

  @override
  String get guideVanDomestic => 'Vnútroštátna';

  @override
  String get guideVanCrossBorder => 'Do zahraničia alebo kabotáž';

  @override
  String get guideVanCarriage => 'Preprava';

  @override
  String get guideVanHire => 'Pre cudziu potrebu';

  @override
  String get guideVanOwn => 'Pre vlastnú potrebu';

  @override
  String get guideVanNonCommercial => 'Nekomerčná';

  @override
  String get guideVanCarriageHint =>
      'Vlastná potreba — tovar, materiál alebo náradie vašej firmy. Nekomerčná — bez platby a príjmu, nesúvisí s prácou';

  @override
  String get guideVanMain => 'Je vedenie vozidla vašou hlavnou prácou?';

  @override
  String get yes => 'Áno';

  @override
  String get no => 'Nie';

  @override
  String get guideVanApplies => 'Pravidlá platia';

  @override
  String get guideVanNotApply => 'Pravidlá neplatia';

  @override
  String get guideVanAppliesText =>
      'Treba tachograf a kartu vodiča, limity sú ako pre nákladné vozidlo.';

  @override
  String guideVanNotYetText(String date) {
    return 'Do $date sa pravidlá na dodávky nevzťahovali.';
  }

  @override
  String get guideVanDomesticText =>
      'Nariadenie EÚ sa na dodávky vo vnútroštátnej doprave nevzťahuje. Overte si pravidlá svojej krajiny.';

  @override
  String get guideVanOwnText =>
      'Výnimka: preprava pre vlastnú potrebu a vedenie vozidla nie je hlavnou prácou.';

  @override
  String get guideVanNonCommercialText =>
      'Výnimka: preprava bez platby a príjmu, nesúvisí s prácou.';

  @override
  String get guideVanNotes =>
      'S prívesom spolu ťažšie ako 3,5 t — pravidlá ako pre nákladné vozidlo, aj vo vnútroštátnej doprave. Jazda čiastočne mimo EÚ — na Ukrajinu, do Moldavska, Turecka, na Balkán — overte si u dopravcu: jednotný výklad neexistuje.';

  @override
  String get guideDisclaimer =>
      'TachoGo pomáha plánovať čas, ale nenahrádza tachograf a nie je právnou radou. Aplikácia nie je spojená s orgánmi EÚ ani európskych štátov. Úradný text pravidiel — nariadenie (ES) č. 561/2006 a dohoda AETR.';

  @override
  String get guideSources => 'Kde overiť';

  @override
  String get guideOfficialText => 'Úradný text nariadenia 561/2006';

  @override
  String get moreAbout => 'O aplikácii';

  @override
  String get aboutLicenses => 'Licencie open source';

  @override
  String get aboutLicensesHint =>
      'Knižnice a písma, na ktorých je aplikácia postavená';

  @override
  String get moreDisclaimer =>
      'TachoGo pomáha plánovať čas jazdy a odpočinku, ale nenahrádza tachograf a nie je právnou radou. Aplikácia nie je spojená s orgánmi EÚ ani európskych štátov.';

  @override
  String get morePrivacy => 'Zásady ochrany osobných údajov';

  @override
  String get moreTerms => 'Podmienky používania';

  @override
  String linkFailed(String url) {
    return 'Prehliadač sa nepodarilo otvoriť. Adresa stránky: $url';
  }

  @override
  String get problemTitle => 'Nahlásiť problém';

  @override
  String get problemHint => 'Beta verzia: správa pôjde vývojárom aplikácie';

  @override
  String get problemText =>
      'Správa obsahuje verziu aplikácie, model telefónu, nastavenia, povolenia, plán upozornení a denník za posledné dva dni. Súradnice v nej nie sú. Zvoľte e-mail alebo messenger a opíšte, čo sa stalo.';

  @override
  String get problemSend => 'Odoslať';

  @override
  String get problemSubject => 'TachoGo — problém v beta verzii';

  @override
  String get problemPrompt => 'Čo sa stalo a kedy (vlastnými slovami):';

  @override
  String get problemFailed =>
      'Odoslanie sa nepodarilo otvoriť. Skúste to znova.';

  @override
  String get transferTitle => 'Presun do iného telefónu';

  @override
  String get transferHint => 'Denník ako súbor cez messenger alebo e-mail';

  @override
  String get transferText =>
      'V starom telefóne uložte denník do súboru a pošlite si ho — cez messenger, e-mailom alebo do cloudu. V novom otvorte túto obrazovku a načítajte súbor: denník, stiahnutia karty a nastavenia výpočtu sa prenesú.';

  @override
  String get transferSave => 'Uložiť denník do súboru';

  @override
  String get transferLoad => 'Načítať denník zo súboru';

  @override
  String get transferConfirmTitle => 'Načítať denník?';

  @override
  String transferConfirmRange(String from, String to) {
    return 'V súbore je denník od $from do $to.';
  }

  @override
  String get transferConfirmReplace =>
      'Denník v tomto telefóne bude nahradený denníkom zo súboru.';

  @override
  String get transferConfirm => 'Načítať';

  @override
  String get transferDone => 'Denník načítaný';

  @override
  String get transferEmpty => 'V súbore nie sú žiadne záznamy denníka';

  @override
  String get transferNotBackup =>
      'Toto nie je súbor denníka TachoGo — vyberte súbor tachogo-journal';

  @override
  String get transferNewer =>
      'Súbor bol uložený v novšej verzii TachoGo — aktualizujte aplikáciu';

  @override
  String get transferDamaged =>
      'Súbor denníka je poškodený — uložte ho znova v starom telefóne';

  @override
  String get transferFailed =>
      'Denník sa nenačítal. V telefóne zostalo všetko ako predtým';

  @override
  String get transferSaveFailed =>
      'Súbor sa nepodarilo uložiť. Skúste to znova.';

  @override
  String get rowCompensation => 'Náhrada';

  @override
  String get compensationAttach => 'pripojiť k odpočinku aspoň 9 h';

  @override
  String compensationRestUntil(String time) {
    return 'odpočívať do $time';
  }

  @override
  String get compensationTooLate => 'lehotu nestihnete';

  @override
  String get compensationTakenHere => 'pripojená k tomuto odpočinku';

  @override
  String get chipCompensationDone => 'splatená';

  @override
  String get chipCompensationSoon => 'blíži sa lehota';

  @override
  String get chipCompensationOverdue => 'po lehote';

  @override
  String compensationDebt(String time) {
    return 'dlh $time';
  }

  @override
  String compensationRepaidOn(String date) {
    return 'splatený $date';
  }

  @override
  String compensationAttachBy(String date) {
    return 'pripojiť do $date';
  }

  @override
  String compensationTakenValue(String time) {
    return 'náhrada $time';
  }

  @override
  String get notifyCompensationTakenTitle => 'Náhrada vybraná';

  @override
  String notifyCompensationTakenText(String time) {
    return 'Dlh $time za skrátený týždenný odpočinok je splatený.';
  }

  @override
  String get bansTitle => 'Zákazy jazdy';

  @override
  String get bansHint => 'Kde a kedy nákladné auto nesmie jazdiť';

  @override
  String get bansForTrucks => 'Pre nákladné autá nad 12 t';

  @override
  String get bansMapLabel => 'Mapa zákazov jazdy v Európe';

  @override
  String get bansLegendActive => 'Zákaz teraz';

  @override
  String get bansLegendSoon => 'Čoskoro zákaz';

  @override
  String get bansLegendPartial => 'Čiastočne';

  @override
  String get bansLegendClear => 'Dá sa jazdiť';

  @override
  String get bansLegendRoads => 'Jednotlivé cesty';

  @override
  String get bansLegendNoData => 'Bez údajov';

  @override
  String bansActiveUntil(String time) {
    return 'Zákaz do $time';
  }

  @override
  String bansSoonFrom(String time) {
    return 'Zákaz od $time';
  }

  @override
  String bansClearUntil(String time) {
    return 'Dá sa jazdiť do $time';
  }

  @override
  String get bansClearWeek => 'Žiadne zákazy v najbližšom týždni';

  @override
  String bansPartialUntil(String time) {
    return 'Čiastočný zákaz do $time';
  }

  @override
  String get bansSomeRoads => 'Zákazy na jednotlivých cestách';

  @override
  String get bansNone => 'Bez všeobecných zákazov';

  @override
  String get bansNowTitle => 'Teraz';

  @override
  String get bansRules => 'Pravidlá';

  @override
  String get bansUpcoming => 'Najbližšie zákazy';

  @override
  String get bansNoUpcoming => 'V najbližších dvoch týždňoch bez zákazov';

  @override
  String get bansSources => 'Kde overiť';

  @override
  String bansUpdated(String date, String time) {
    return 'Pravidlá aktualizované $date o $time, kontrolujú sa raz denne.';
  }

  @override
  String bansNotUpdated(String date) {
    return 'Pravidlá z $date: aktualizujú sa po pripojení na internet.';
  }

  @override
  String get bansLocalTime => 'Čas je miestny čas krajiny.';

  @override
  String get bansNeedsCheck =>
      'Zdroje sa líšia — pred jazdou overte v oficiálnom.';

  @override
  String get bansDisclaimer =>
      'Orientačná informácia, nie oficiálny zdroj: existujú výnimky (rýchlo sa kaziaci tovar, povolenia) a miestne zákazy. Trasu overte v zdroji krajiny.';

  @override
  String get bansProvisional =>
      'Predbežne: kalendár krajiny na tento rok ešte nie je zverejnený';

  @override
  String bansKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'weekend': 'Víkend',
      'holiday': 'Sviatok',
      'holidayEve': 'Deň pred sviatkom',
      'summer': 'Letný zákaz',
      'night': 'Nočný zákaz',
      'other': 'Podľa kalendára krajiny',
    });
    return '$_temp0';
  }

  @override
  String bansScope(String scope) {
    String _temp0 = intl.Intl.selectLogic(scope, {
      'allRoads': 'všetky cesty',
      'mainRoads': 'diaľnice a hlavné cesty',
      'someRoads': 'jednotlivé cesty',
      'someRegions': 'časť regiónov',
      'other': 'nie pre všetky vozidlá',
    });
    return '$_temp0';
  }

  @override
  String bansOver(String tonnes) {
    return 'nad $tonnes t';
  }

  @override
  String get bansRuleHolidays => 'Sviatky';

  @override
  String get bansRuleNights => 'Každú noc';

  @override
  String bansRuleCalendar(String year) {
    return 'Dni kalendára $year';
  }

  @override
  String bansSeason(String from, String to) {
    return 'od $from do $to';
  }

  @override
  String bansSpanEve(String from, String to) {
    return 'predchádzajúci deň $from – $to';
  }

  @override
  String get bansRoadsText =>
      'Časy zákazov závisia od cesty a menia sa každý rok — pozrite zdroj krajiny.';

  @override
  String get bansNoneText =>
      'Všeobecné zákazy pre nákladné autá nie sú. Obmedzenia bývajú pre nebezpečné veci a na niektorých úsekoch.';

  @override
  String get bansCountries => 'Krajiny';

  @override
  String get bansCurrentCountry => 'Ste tu';

  @override
  String get settingsBaseCountry => 'Krajina firmy';

  @override
  String get settingsBaseCountryHint =>
      'Kde je firma registrovaná: dva skrátené týždenné odpočinky za sebou v nej čerpať nemožno';

  @override
  String get baseCountryNotSet => 'Nevybraté';

  @override
  String get baseCountryCardTitle => 'Zadajte krajinu firmy';

  @override
  String get baseCountryCardText =>
      'Bez nej sa nedá skontrolovať, či možno čerpať dva skrátené týždenné odpočinky za sebou, ani spočítať pracovné dni';

  @override
  String get onbBaseCountryRequired => 'Pre pokračovanie vyberte krajinu firmy';

  @override
  String get weeklyReducedNoBase => 'v krajine firmy — treba bežný';

  @override
  String get workDaysTitle => 'Pracovné dni';

  @override
  String get workDaysHint =>
      'Pracovné dni a dni voľna — v krajine firmy aj v zahraničí';

  @override
  String workDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pracovných dní',
      many: 'pracovného dňa',
      few: 'pracovné dni',
      one: 'pracovný deň',
    );
    return '$_temp0';
  }

  @override
  String get workDaysWorking => 'Pracovný deň';

  @override
  String get workDaysWeekendsAbroad => 'Dni voľna v zahraničí';

  @override
  String get workDaysWeekendsAbroadHint =>
      'Bez práce, aspoň časť dňa v zahraničí';

  @override
  String get workDaysWeekendAbroad => 'Deň voľna v zahraničí';

  @override
  String get workDaysWeekendsHome => 'Dni voľna v krajine firmy';

  @override
  String get workDaysWeekendsHomeHint => 'Bez práce, celý deň v krajine firmy';

  @override
  String get workDaysWeekendHome => 'Deň voľna v krajine firmy';

  @override
  String get workDaysNoData => 'Žiadne údaje';

  @override
  String get workDaysPrevMonth => 'Predchádzajúci mesiac';

  @override
  String get workDaysNextMonth => 'Ďalší mesiac';

  @override
  String get workDaysNoBase =>
      'Zadajte krajinu firmy: bez nej sa dni nedajú spočítať.';

  @override
  String get workDaysRule =>
      'Pracovný deň je deň s jazdou alebo inou prácou, v zahraničí aj s pohotovosťou. Ostatné dni sú dni voľna. Krajiny berieme zo zmien na hlavnej obrazovke. Pracovné dni sú vyplnené, sivé znamenajú žiadne údaje.';

  @override
  String get violationsTitle => 'Porušenia';

  @override
  String get violationsHint => 'Za posledných 56 dní, s vašimi vysvetleniami';

  @override
  String violationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'porušení za 56 dní',
      many: 'porušenia za 56 dní',
      few: 'porušenia za 56 dní',
      one: 'porušenie za 56 dní',
    );
    return '$_temp0';
  }

  @override
  String get violationsPeriod => 'Kontrolované obdobie';

  @override
  String get violationsUnexplained => 'Bez vysvetlenia';

  @override
  String get violationsEmpty => 'Za 56 dní žiadne porušenia';

  @override
  String get violationsEmptyText => 'Porušenia z denníka sa tu zobrazia samy.';

  @override
  String get violationsRule =>
      'Pri cestnej kontrole sa kontrolujú záznamy za 56 dní — tak dlho zostáva porušenie v zozname. Pripíšte vysvetlenie, kým si pamätáte dôvod: kolóna, žiadne miesto na parkovisku, zdržanie pri nakládke. Je to poznámka pre vás: inšpektor kontroluje tachograf a oficiálne sa dôvod píše rukou na výtlačok.';

  @override
  String violationsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Ešte $days dní v kontrolovanom období',
      many: 'Ešte $days dňa v kontrolovanom období',
      few: 'Ešte $days dni v kontrolovanom období',
      one: 'Ešte $days deň v kontrolovanom období',
    );
    return '$_temp0';
  }

  @override
  String get violationsActive => 'teraz';

  @override
  String violationsOver(String time) {
    return 'Prekročenie $time';
  }

  @override
  String violationsLate(String time) {
    return 'Meškanie $time';
  }

  @override
  String violationsShort(String time) {
    return 'Chýbajúci odpočinok: $time';
  }

  @override
  String get violationsNoNote => 'bez vysvetlenia';

  @override
  String get violationsNoteAdd => 'Pridať vysvetlenie';

  @override
  String get violationsNoteTitle => 'Vysvetlenie k porušeniu';

  @override
  String get violationsNoteHint =>
      'Napríklad: kolóna, žiadne miesto na parkovisku';

  @override
  String get violationsNote => 'Vysvetlenie';

  @override
  String get tachoTitle => 'Tachograf cez Bluetooth';

  @override
  String get tachoHint => 'Beta: režim a časy priamo z tachografu';

  @override
  String get tachoBeta => 'Beta · iba čítanie';

  @override
  String get tachoLead =>
      'Aplikácia číta režim a časy z tachografu Smart 2 (VDO DTCO 4.1a a novšie). Nič neukladá a v tachografe nič nemení.';

  @override
  String get tachoStepCard => 'Vložte kartu vodiča do tachografu.';

  @override
  String get tachoStepConsent =>
      'V menu tachografu povoľte odovzdávanie údajov ITS: bez toho sa Bluetooth tachografu nezapne.';

  @override
  String get tachoStepPair =>
      'Na tachografe otvorte Bluetooth → párovanie. Potom v nastaveniach Bluetooth telefónu vyberte tachograf a potvrďte rovnakých 6 číslic na telefóne aj na tachografe.';

  @override
  String get tachoFind => 'Nájsť tachograf';

  @override
  String get tachoSearching => 'Hľadáme tachograf v blízkosti…';

  @override
  String get tachoSearchHint =>
      'Tachograf nie je v zozname? Otvorte na tachografe menu Bluetooth a začnite pripájanie.';

  @override
  String get tachoShowAll => 'Všetky zariadenia Bluetooth';

  @override
  String get tachoUnnamed => 'Bez názvu';

  @override
  String get tachoStop => 'Zastaviť';

  @override
  String tachoConnecting(String name) {
    return 'Pripájame k $name…';
  }

  @override
  String get tachoPairHint =>
      'Objavilo sa 6 číslic? Skontrolujte, či sú na telefóne a tachografe rovnaké, a potvrďte na oboch.';

  @override
  String get tachoWaiting => 'Čakáme na údaje z tachografu…';

  @override
  String get tachoNoConsent =>
      'Tachograf nezdieľa údaje vodiča. Zapnite v jeho menu prenos údajov (ITS).';

  @override
  String get tachoNoDriverData => 'Tachograf zatiaľ neposlal údaje vodiča.';

  @override
  String get tachoMoving => 'ide';

  @override
  String get tachoStanding => 'stojí';

  @override
  String get tachoModeUnknown => 'Režim neznámy';

  @override
  String get tachoCoDriver => 'Druhý vodič';

  @override
  String get tachoCurrentActivity => 'Režim trvá';

  @override
  String get tachoLeftSection => 'Zostáva';

  @override
  String get tachoUntilDailyRest => 'Do denného odpočinku';

  @override
  String get tachoUntilWeeklyRest => 'Do týždenného odpočinku';

  @override
  String get tachoShiftLeft => 'Jazdy v zmene';

  @override
  String get tachoWeekLeft => 'Jazdy v týždni';

  @override
  String get tachoNote =>
      'Čísla sú z tachografu a obnovujú sa každých pár sekúnd. Kým trvá spojenie, režim v denníku TachoGo sa prepína podľa tachografu.';

  @override
  String get tachoDisconnect => 'Odpojiť';

  @override
  String get tachoNoPermission =>
      'Povoľte prístup k zariadeniam v okolí: bez neho telefón tachograf nenájde.';

  @override
  String get tachoAllow => 'Povoliť';

  @override
  String get tachoBluetoothOff => 'Bluetooth je v telefóne vypnutý.';

  @override
  String get tachoTurnOn => 'Zapnúť Bluetooth';

  @override
  String get tachoLocationOff =>
      'Na tomto telefóne funguje hľadanie Bluetooth len so zapnutou polohou.';

  @override
  String get tachoUnsupported =>
      'Tento telefón nepodporuje Bluetooth LE: k tachografu sa nepripojí.';

  @override
  String get tachoRetry => 'Skúsiť znova';

  @override
  String get tachoFailScan => 'Hľadanie sa nespustilo.';

  @override
  String get tachoFailUnsupported => 'Toto zariadenie nie je podporované.';

  @override
  String get tachoFailLost => 'Spojenie s tachografom sa prerušilo.';

  @override
  String get tachoLogTitle => 'Protokol výmeny · vývojárska verzia';

  @override
  String get tachoLogEmpty => 'Zatiaľ prázdne: spustite hľadanie tachografu.';

  @override
  String get tachoLogCopy => 'Kopírovať protokol';

  @override
  String get tachoLogCopied => 'Protokol skopírovaný — vložte ho do správy.';

  @override
  String get tachoFailPairing =>
      'Párovanie sa nedokončilo. V nastaveniach Bluetooth telefónu odstráňte tachograf, na tachografe znova otvorte Bluetooth → párovanie a vyberte tachograf v telefóne. Neskúšajte to hneď znova: ak to nevyjde, počkajte pár minút.';

  @override
  String get tachoStepConnect =>
      'Keď sa na displeji tachografu objaví symbol Bluetooth, ťuknite na tlačidlo nižšie a vyberte tachograf.';

  @override
  String get tachoFailNotBonded =>
      'Telefón ešte nie je spárovaný s tachografom. Na tachografe otvorte Bluetooth → párovanie, potom v nastaveniach Bluetooth telefónu vyberte tachograf a potvrďte 6 číslic na oboch. Nakoniec sa sem vráťte.';

  @override
  String get tachoOpenBluetooth => 'Nastavenia Bluetooth';

  @override
  String get tachoLinkTitle => 'Režim z tachografu';

  @override
  String tachoLinkHint(String name) {
    return '$name: režim meňte na tachografe — aplikácia sa prepne sama.';
  }

  @override
  String get tachoCardRead => 'Načítať kartu';

  @override
  String get tachoCardConfirmTitle => 'Načítať kartu cez tachograf?';

  @override
  String get tachoCardConfirmText =>
      'Tachograf si na kartu zapíše, že bola dnes načítaná, a začne znova počítať 28 dní do pripomienky stiahnutia.';

  @override
  String tachoCardReading(int kb) {
    return 'Načítavame kartu… $kb KB';
  }

  @override
  String get tachoCardKeep =>
      'Počas načítavania kartu nevyberajte a na tachograf nesiahajte.';

  @override
  String tachoCardDone(int kb) {
    return 'Karta načítaná: $kb KB.';
  }

  @override
  String get tachoCardNotNow =>
      'Kartu možno načítať iba v státí, s jednou kartou vodiča v tachografe a nie okolo 00:00 a 12:00 UTC.';

  @override
  String get tachoCardFailed =>
      'Načítanie zlyhalo. Tachograf už možno načítanie zapísal na kartu — skúste to neskôr.';

  @override
  String get tachoCardShare => 'Zdieľať súbor karty';

  @override
  String get tachoReconcile => 'Porovnať s denníkom';

  @override
  String get tachoReconcileTitle => 'Porovnanie s kartou';

  @override
  String tachoReconcileSummary(int days, int same, int diff) {
    return 'Dní: $days · zhoda: $same · s rozdielmi: $diff';
  }

  @override
  String get tachoReconcileCard => 'Karta';

  @override
  String get tachoReconcileSame => 'zhoda';

  @override
  String tachoReconcileDiff(String time) {
    return 'rozdiel $time';
  }

  @override
  String get tachoReconcileEmpty =>
      'Denník TachoGo nemá záznamy za dni, ktoré sú na karte.';

  @override
  String get tachoReconcileError => 'Súbor karty sa nepodarilo prečítať.';

  @override
  String get tachoImport => 'Preniesť do denníka';

  @override
  String get tachoImportTitle => 'Preniesť údaje z karty do denníka?';

  @override
  String tachoImportText(String holder, String from, String until) {
    return '$holder. Záznamy TachoGo od $from do $until nahradia údaje z karty. Kde karta režim nepozná, zostanú záznamy denníka, a kde je prázdno — odpočinok. Staré záznamy sa uchovajú a dajú sa vrátiť.';
  }

  @override
  String tachoImportHolder(String name, String number) {
    return '$name, karta …$number';
  }

  @override
  String get tachoImportUnknownHolder => 'Karta bez údajov o držiteľovi';

  @override
  String get tachoImportDone => 'Údaje z karty sú v denníku.';

  @override
  String get tachoImportUndo => 'Vrátiť, ako bolo';

  @override
  String get tachoImportUndone => 'Denník je späť, ako bol.';

  @override
  String get tachoImportForeign =>
      'Je to karta iného vodiča: denník patrí k inej karte. Porovnanie si pozrieť možno, preniesť nie.';

  @override
  String get tachoReconcileImportNote =>
      'Karta má prednosť pred denníkom: tú vidí kontrolór. „Preniesť do denníka“ nahradí záznamy TachoGo za posledných 56 dní údajmi z karty.';

  @override
  String get tachoMakerTitle => 'Váš tachograf';

  @override
  String get tachoSeStepConsent =>
      'Keď sa tachograf opýta, či môže odovzdávať osobné údaje, odpovedzte „áno“. Ak ste odpovedali „nie“: menu Nastavenia → Súhlas vodiča.';

  @override
  String get tachoSeStepBluetooth =>
      'V menu tachografu zapnite Bluetooth: Nastavenia → Bluetooth → Zapnúť Bluetooth.';

  @override
  String get tachoSeStepPair =>
      'Tamže vyberte „Spárovať nové zariadenie“: na párovanie máte 5 minút. V nastaveniach Bluetooth telefónu vyberte SE5000-… a potvrďte párovanie na telefóne aj na tachografe.';

  @override
  String get tachoSeStepConnect =>
      'Keď tachograf ukáže, že párovanie skončilo, ťuknite na tlačidlo nižšie a vyberte tachograf.';

  @override
  String get tachoSeFailNotBonded =>
      'Telefón ešte nie je spárovaný s tachografom. V menu tachografu: Nastavenia → Bluetooth → Spárovať nové zariadenie, potom do 5 minút vyberte tachograf v nastaveniach Bluetooth telefónu. Nakoniec sa sem vráťte.';

  @override
  String get tachoSeFailPairing =>
      'Párovanie sa nedokončilo. Odstráňte tachograf v nastaveniach Bluetooth telefónu a telefón zo zoznamu zariadení tachografu a spárujte ich znova. Po výmene karty vodiča treba párovať znova.';

  @override
  String get tachoUnverified =>
      'Tento tachograf zatiaľ nie je s TachoGo vyskúšaný: údaje ukážeme, ale denník podľa nich viesť nebudeme. Porovnajte čísla s displejom tachografu, a ak niečo nesedí, nahláste problém.';

  @override
  String get tachoSoftware => 'Verzia softvéru';

  @override
  String tachoUpdateNeeded(String model) {
    return 'Softvér tachografu treba aktualizovať na $model.';
  }

  @override
  String get iosLocationUsage =>
      'Aplikácia TachoGo sama zapne „Jazdu“, keď sa vozidlo rozbehne, a po zastavení „Inú prácu“. Súradnice sa neukladajú ani neodosielajú — na rozpoznanie pohybu stačí rýchlosť.';

  @override
  String get iosBluetoothUsage =>
      'Aplikácia TachoGo sa pripojí k tachografu cez Bluetooth a číta z neho činnosť, časy a údaje z karty vodiča. V tachografe sa nič nemení.';
}
