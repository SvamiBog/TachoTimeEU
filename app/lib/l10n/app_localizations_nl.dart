// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'TachoGo';

  @override
  String get navHome => 'Start';

  @override
  String get navJournal => 'Logboek';

  @override
  String get navSettings => 'Instellingen';

  @override
  String get navMore => 'Meer';

  @override
  String get close => 'Sluiten';

  @override
  String get back => 'Terug';

  @override
  String ofLimit(String limit) {
    return 'van $limit';
  }

  @override
  String get premiumLock => 'Beschikbaar in Premium';

  @override
  String hoursShort(int hours) {
    return '$hours u';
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
      other: '$count uur',
      one: '$count uur',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuten',
      one: '$count minuut',
    );
    return '$_temp0';
  }

  @override
  String spokenOverrun(String duration) {
    return 'overschrijding $duration';
  }

  @override
  String get modeDriving => 'Rijden';

  @override
  String get modeRest => 'Rust';

  @override
  String get modeWork => 'Werk';

  @override
  String get modeWorkFull => 'Ander werk';

  @override
  String get modeAvailability => 'Beschikbaarheid';

  @override
  String get modeNone => 'Geen activiteit gekozen';

  @override
  String modeSince(String time) {
    return 'sinds $time';
  }

  @override
  String get switchFailed =>
      'De activiteit is niet gewisseld. Probeer het opnieuw.';

  @override
  String homeShiftSince(String date, String time) {
    return '$date · dienst sinds $time';
  }

  @override
  String homeNoShift(String date) {
    return '$date · dienst niet begonnen';
  }

  @override
  String get homeLoadError =>
      'Het logboek kon niet worden geopend. Start de app opnieuw — helpt dat niet, schrijf ons via ‘Meer’.';

  @override
  String get heroUntilBreak => 'Tot de pauze';

  @override
  String get heroBreak => 'Pauze';

  @override
  String get heroDailyRest => 'Dagelijkse rust';

  @override
  String get heroWeeklyRest => 'Wekelijkse rust';

  @override
  String heroContinuousOf(String time, String limit) {
    return 'zonder pauze $time van $limit';
  }

  @override
  String get heroOffDutyHint =>
      'Dienst beëindigd. De volgende begint met elke activiteit behalve rust.';

  @override
  String get bannerBreakNeeded45 => 'Neem een pauze van 45 min of 15 + 30';

  @override
  String get bannerBreakNeeded30 => 'Neem het tweede deel van de pauze: 30 min';

  @override
  String bannerOnBreak(String time, int required) {
    return 'Pauze $time van $required min';
  }

  @override
  String bannerBreakCounted(String limit) {
    return 'Pauze geteld — u mag $limit rijden';
  }

  @override
  String get sectionAlerts => 'Waarschuwingen';

  @override
  String get sectionToday => 'Vandaag';

  @override
  String get sectionRest => 'Rust';

  @override
  String get sectionWeek => 'Week';

  @override
  String get rowContinuous => 'Rijden zonder pauze';

  @override
  String get chipBreakSoon => 'pauze bijna';

  @override
  String get chipExceeded => 'overschreden';

  @override
  String get chipLimiting => 'loopt eerst af';

  @override
  String get chipShiftSoon => 'einde bijna';

  @override
  String get chipLimitSoon => 'limiet bijna';

  @override
  String get chipRestSoon => 'rust bijna';

  @override
  String chipTimes(int hours, int count) {
    return '$hours u ×$count';
  }

  @override
  String limitOf(String limit) {
    return 'limiet $limit';
  }

  @override
  String leftUntil(String left, String time) {
    return 'nog $left → $time';
  }

  @override
  String left(String left) {
    return 'nog $left';
  }

  @override
  String limitLeft(int hours, String left) {
    return '$hours u: nog $left';
  }

  @override
  String limitLeftUntil(int hours, String left, String time) {
    return '$hours u: nog $left → $time';
  }

  @override
  String limitUntil(int hours, String time) {
    return '$hours u → $time';
  }

  @override
  String get rowWorkday => 'Werkdag';

  @override
  String get workdayNoShift => 'Dienst niet begonnen';

  @override
  String workdayElapsed(String time) {
    return 'verstreken $time';
  }

  @override
  String workdayLeftTo(int hours) {
    return 'nog tot $hours u';
  }

  @override
  String get rowDailyDriving => 'Dagelijkse rijtijd';

  @override
  String get rowBreak => 'Pauze';

  @override
  String breakTaken(int minutes, String time) {
    return '$minutes min genomen om $time';
  }

  @override
  String breakStillNeeded(int minutes) {
    return 'nog $minutes min';
  }

  @override
  String get breakNotTaken => 'Nog geen pauze';

  @override
  String breakResting(String time, int required) {
    return 'Nu pauze $time van $required min';
  }

  @override
  String get rowDailyRest => 'Dagelijkse rust';

  @override
  String get dailyRestCaption => '11 u normaal · 9 u verkort';

  @override
  String get dailyRestSplit => '3 + 9';

  @override
  String get rowWeeklyRest => 'Wekelijkse rust';

  @override
  String get weeklyRestCaption => '45 u normaal · 24 u verkort';

  @override
  String get chipReducedAvailable => '24 u mogelijk';

  @override
  String get chipReducedUnavailable => 'alleen 45 u';

  @override
  String get statusNotStarted => 'niet begonnen';

  @override
  String statusInProgress(String time) {
    return 'loopt $time';
  }

  @override
  String statusBy(String when) {
    return 'uiterlijk $when';
  }

  @override
  String get statusNoData => 'geen gegevens';

  @override
  String get rowWeeklyDriving => 'Wekelijkse rijtijd';

  @override
  String get rowFortnightDriving => 'Rijtijd in twee weken';

  @override
  String get rowWorkWeek => 'Werkweek';

  @override
  String workWeekSince(String since) {
    return 'sinds $since';
  }

  @override
  String get workWeekUnknown => 'Geen gegevens over de vorige wekelijkse rust';

  @override
  String get workWeekRestEnd => 'Einde van de wekelijkse rust';

  @override
  String workWeekDeadline(int hours) {
    return '$hours u — wekelijkse rust beginnen';
  }

  @override
  String get workWeekOnRest =>
      'Wekelijkse rust loopt: de nieuwe werkweek begint daarna.';

  @override
  String get workWeekShifts => 'Diensten van de werkweek';

  @override
  String get workWeekNoShifts => 'Nog geen diensten sinds de wekelijkse rust';

  @override
  String get workWeekRule =>
      'Begin de wekelijkse rust uiterlijk 144 u (6 dagen) na het einde van de vorige.';

  @override
  String get cardTitle => 'Kaart uitlezen';

  @override
  String cardCaption(String last, String due) {
    return 'laatst $last · uiterlijk $due';
  }

  @override
  String get cardNever => 'Laatste uitlezing invoeren';

  @override
  String cardSheetLast(String date) {
    return 'Laatst uitgelezen: $date';
  }

  @override
  String get cardSheetNever => 'Nog geen uitlezing ingevoerd.';

  @override
  String get cardSheetRule =>
      'De kaart moet minstens elke 28 dagen worden uitgelezen.';

  @override
  String get cardMarkToday => 'Vandaag uitgelezen';

  @override
  String get cardMarked => 'Uitlezing ingevoerd';

  @override
  String get workdayStart => 'Begin van de dienst';

  @override
  String workdayRegular(int hours) {
    return '$hours u — normale dag';
  }

  @override
  String workdayRegularHint(String left) {
    return 'daarna normale rust van 11 u · nog $left';
  }

  @override
  String workdayExtended(int hours) {
    return '$hours u — verlengde dag';
  }

  @override
  String workdayExtendedHint(int count) {
    return 'daarna verkorte rust van 9 u · nog ×$count';
  }

  @override
  String get workdayRule =>
      'De rust moet uiterlijk 24 u na het begin van de dienst eindigen. Inkorten tot 9 u mag maximaal drie keer tussen twee wekelijkse rusttijden.';

  @override
  String get dailyRestOngoing => 'Rust loopt';

  @override
  String get dailyRestStartBy => 'Rust uiterlijk beginnen';

  @override
  String dailyRestReducedBy(int hours, String time) {
    return 'verkort $hours u — vóór $time';
  }

  @override
  String get dailyRestOptions => 'Hoe lang rusten';

  @override
  String dailyRestMilestone(int hours, String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'split': 'eerste deel van de gesplitste rust',
      'reduced': 'verkort',
      'other': 'normaal',
    });
    return '$hours u — $_temp0';
  }

  @override
  String get dailyRestReached => 'bereikt';

  @override
  String dailyRestLeftCount(String left, int count) {
    return 'nog $left · nog ×$count';
  }

  @override
  String get dailyRestNoReduced =>
      'geen verkortingen meer tot de wekelijkse rust';

  @override
  String get dailyRestSplitHint =>
      'daarna rust van minstens 9 u — in totaal minstens 12 u';

  @override
  String get dailyRestStartLatest => 'uiterlijk beginnen';

  @override
  String dailyRestStartLatestCount(int count) {
    return 'uiterlijk beginnen · nog ×$count';
  }

  @override
  String get dailyRestInShift =>
      'Onder 9 u is het een pauze in de dienst, vanaf 9 u dagelijkse rust. Klaar met werken? Tik op ‘Dag beëindigen’.';

  @override
  String get dailyRestRule =>
      'Normale rust: 11 u aaneengesloten. Verkort: 9 u, tot drie keer tussen twee wekelijkse rusttijden. Gesplitst: 3 + 9 u. De rust moet uiterlijk 24 u na het begin van de dienst eindigen.';

  @override
  String get drivingCorrect => 'Rijtijd van vandaag corrigeren';

  @override
  String get drivingUsedUp => 'volledig gebruikt';

  @override
  String drivingExtensionsLeft(int count) {
    return 'twee keer per week · nog ×$count';
  }

  @override
  String get drivingNoExtensions => 'verlengingen van deze week opgebruikt';

  @override
  String get drivingDailyRule =>
      'Tussen twee dagelijkse rusttijden: maximaal 9 u achter het stuur, twee keer per week 10 u. De week begint op maandag om 00:00.';

  @override
  String drivingWeekSince(String date) {
    return 'week vanaf $date';
  }

  @override
  String drivingWeekLimit(int hours) {
    return '$hours u — per week';
  }

  @override
  String drivingFortnightLimit(int hours) {
    return '$hours u — in twee weken';
  }

  @override
  String drivingFortnightHint(String previous, String left) {
    return 'vorige week $previous · nog $left';
  }

  @override
  String drivingFortnightLimits(String left) {
    return 'De limiet van twee weken loopt eerder af: deze week nog $left.';
  }

  @override
  String get drivingWeekShifts => 'Diensten van de week';

  @override
  String get drivingNoShifts => 'Deze week nog geen diensten';

  @override
  String get drivingWeekRule =>
      'Tot 56 u rijtijd per week en 90 u in twee opeenvolgende weken. De week loopt van maandag 00:00 tot zondag 24:00.';

  @override
  String get drivingCanDrive => 'Nog te rijden';

  @override
  String drivingStop(String stop) {
    String _temp0 = intl.Intl.selectLogic(stop, {
      'breakDue': 'tot de pauze',
      'workday': 'tot het einde van de werkdag',
      'daily': 'tot de grens van de dagelijkse rijtijd',
      'weekly': 'tot de weekgrens',
      'fortnight': 'tot de grens van twee weken',
      'other': 'tot de grens',
    });
    return '$_temp0';
  }

  @override
  String drivingStopped(String stop) {
    String _temp0 = intl.Intl.selectLogic(stop, {
      'breakDue': 'pauze nodig',
      'workday': 'de werkdag is voorbij',
      'daily': 'dagelijkse rijtijd opgebruikt',
      'weekly': 'wekelijkse rijtijd opgebruikt',
      'fortnight': 'rijtijd voor twee weken opgebruikt',
      'other': 'grens opgebruikt',
    });
    return '$_temp0';
  }

  @override
  String get drivingContinuousNow => 'Achter het stuur zonder pauze';

  @override
  String drivingBreakDue(String time) {
    return '$time — pauze verplicht';
  }

  @override
  String get drivingThisShift => 'In deze dienst';

  @override
  String get drivingThisWeek => 'Deze week';

  @override
  String get workdayEndDay => 'Dag beëindigen';

  @override
  String get workdayEndDayHint =>
      'De rust begint nu en beëindigt de dienst, ook als die korter is dan 9 u.';

  @override
  String get endDayDriving => 'Rijtijd vandaag';

  @override
  String get endDayDrivingHint =>
      'Hoe lang heeft u vandaag in totaal gereden? Het totaal is genoeg.';

  @override
  String todayDate(String date) {
    return 'Vandaag, $date';
  }

  @override
  String infrArticle(String regulation, String article) {
    return 'EU $regulation · art. $article';
  }

  @override
  String get infrContinuousExceededTitle => 'Rijden zonder pauze overschreden';

  @override
  String infrContinuousExceededText(String limit, String time, int required) {
    return 'Zonder pauze langer gereden dan $limit, met $time. Stop en neem $required min pauze.';
  }

  @override
  String get infrBreakSoonTitle => 'Pauze bijna';

  @override
  String infrBreakSoonText(String limit, String time, int required) {
    return 'Nog $time tot de limiet van $limit. Een pauze van $required min is nodig.';
  }

  @override
  String get infrDailyDriveExceededTitle => 'Dagelijkse rijtijd overschreden';

  @override
  String infrDailyDriveExceededText(String limit, String time) {
    return 'Meer dan $limit, met $time. Begin de dagelijkse rust.';
  }

  @override
  String get infrDailyDriveSoonTitle => 'Dagelijkse rijtijd bijna op';

  @override
  String infrDailyDriveSoonText(String limit, String time) {
    return 'Nog $time tot de limiet van $limit.';
  }

  @override
  String get infrExtensionInUseTitle => 'Verlenging tot 10 u loopt';

  @override
  String infrExtensionInUseText(int count) {
    return 'Resterende verlengingen deze week: $count.';
  }

  @override
  String get infrShiftExceededTitle => 'Werkdag overschreden';

  @override
  String infrShiftExceededText(String limit, String time) {
    return 'Dienst langer dan $limit, met $time. Begin de dagelijkse rust.';
  }

  @override
  String get infrShiftSoonTitle => 'Werkdag eindigt bijna';

  @override
  String infrShiftSoonText(String time) {
    return 'Begin de dagelijkse rust uiterlijk over $time.';
  }

  @override
  String get infrWeeklyDriveExceededTitle => 'Wekelijkse rijtijd overschreden';

  @override
  String infrWeeklyDriveExceededText(String limit, String time) {
    return 'Meer dan $limit, met $time.';
  }

  @override
  String get infrWeeklyDriveSoonTitle => 'Wekelijkse rijtijd bijna op';

  @override
  String infrWeeklyDriveSoonText(String limit, String time) {
    return 'Nog $time tot $limit.';
  }

  @override
  String get infrFortnightDriveExceededTitle =>
      'Rijtijd in twee weken overschreden';

  @override
  String infrFortnightDriveExceededText(String limit, String time) {
    return 'Meer dan $limit, met $time.';
  }

  @override
  String get infrFortnightDriveSoonTitle => 'Rijtijd in twee weken bijna op';

  @override
  String infrFortnightDriveSoonText(String limit, String time) {
    return 'Nog $time tot $limit.';
  }

  @override
  String get infrWeeklyRestOverdueTitle => 'Wekelijkse rust te laat';

  @override
  String infrWeeklyRestOverdueText(String time) {
    return 'Sinds de vorige wekelijkse rust is meer dan 144 u verstreken — met $time.';
  }

  @override
  String get infrWeeklyRestSoonTitle => 'Wekelijkse rust bijna';

  @override
  String infrWeeklyRestSoonText(String time) {
    return 'Begin de wekelijkse rust uiterlijk over $time.';
  }

  @override
  String get infrWeeklyRestContinueTitle => 'Onderbreek de rust niet';

  @override
  String infrWeeklyRestContinueText(String time) {
    return 'De termijn voor de wekelijkse rust is verstreken. Rust nog $time, zodat deze als wekelijkse rust telt.';
  }

  @override
  String get infrCompensationSoonTitle => 'Termijn voor compensatie nadert';

  @override
  String infrCompensationSoonText(String time, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagen',
      one: '$days dag',
    );
    return 'Voeg $time toe aan een rust van minstens 9 u. Termijn over $_temp0.';
  }

  @override
  String get infrCompensationOverdueTitle => 'Compensatie te laat';

  @override
  String infrCompensationOverdueText(String time, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagen',
      one: '$days dag',
    );
    return 'De compensatie van $time voor de verkorte wekelijkse rust is niet genomen. Te laat — $_temp0.';
  }

  @override
  String get infrReducedRestsExceededTitle => 'Te veel verkorte rusttijden';

  @override
  String infrReducedRestsExceededText(int count) {
    return 'Verkorte rusttijden sinds de wekelijkse rust: $count, terwijl 3 mag.';
  }

  @override
  String get infrReducedWeeklyRestWithoutRightTitle =>
      'Deze rust mocht niet verkort worden';

  @override
  String infrReducedWeeklyRestWithoutRightText(String time) {
    return 'De laatste wekelijkse rust had normaal moeten zijn: 45 u. Er ontbrak $time.';
  }

  @override
  String get infrFullWeeklyRestRequiredTitle => 'Normale wekelijkse rust nodig';

  @override
  String infrFullWeeklyRestRequiredText(String time) {
    return 'Nu niet verkorten: rust de volle 45 u. Nog $time.';
  }

  @override
  String get infrCardOverdueTitle => 'Kaart uitlezen te laat';

  @override
  String infrCardOverdueText(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagen',
      one: '$days dag',
    );
    return 'De termijn van 28 dagen is $_temp0 geleden verstreken.';
  }

  @override
  String get infrCardSoonTitle => 'Kaart binnenkort uitlezen';

  @override
  String infrCardSoonText(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagen',
      one: '$days dag',
    );
    return 'Nog $_temp0.';
  }

  @override
  String get ferryTitle => 'Veerboot / trein';

  @override
  String get ferryHint =>
      'De rust mag hoogstens twee keer worden onderbroken, samen hoogstens 1 u. Zolang de veerboot vaart, gaat rijden niet vanzelf aan.';

  @override
  String get ferryOn => 'veerboot';

  @override
  String breakHero(String limit) {
    return 'Pauze na $limit rijden';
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
    return '$minutes min — resterend';
  }

  @override
  String breakFirstTaken(String from, String to) {
    return 'Eerste deel genomen $from–$to';
  }

  @override
  String get breakNone =>
      'Een pauze van 45 min aan één stuk of 15 + 30 min is nodig.';

  @override
  String get breakSplitTitle => 'Gesplitste pauze 15 + 30';

  @override
  String get breakSplitText =>
      'Eerst minstens 15 min, dan minstens 30 min, alleen in deze volgorde. Beide delen tellen vanzelf mee.';

  @override
  String get breakStart => 'Pauze beginnen';

  @override
  String get breakOngoing => 'Pauze loopt';

  @override
  String get weeklyStartBy => 'Uiterlijk beginnen';

  @override
  String weeklyInTime(String left) {
    return 'over $left — einde van de werkweek (144 u)';
  }

  @override
  String weeklyOverdue(String time) {
    return 'te laat $time';
  }

  @override
  String get weeklyOngoing => 'Wekelijkse rust loopt';

  @override
  String get weeklyUnknown =>
      'Geen gegevens over de vorige wekelijkse rust. De termijn verschijnt na een rust van 24 u of meer.';

  @override
  String get weeklyNext => 'Volgende rust';

  @override
  String get weeklyFull => 'Normaal';

  @override
  String get weeklyFullHint => 'niet in de cabine';

  @override
  String get weeklyReduced => 'Verkort';

  @override
  String get weeklyReducedYes => 'mogelijk · met compensatie';

  @override
  String get weeklyReducedNo => 'niet mogelijk — normale nodig';

  @override
  String get weeklyHistory => 'Geschiedenis';

  @override
  String weeklyPrevious(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'full': 'normaal',
      'reduced': 'verkort',
      'other': 'onvoldoende',
    });
    return 'Vorige · $_temp0';
  }

  @override
  String get weeklyNow => 'nu';

  @override
  String get weeklyCompensation => 'Te compenseren';

  @override
  String get weeklyCompensationNone => 'geen';

  @override
  String weeklyCompensationValue(String time, String date) {
    return '$time uiterlijk $date';
  }

  @override
  String weeklyCompensationFor(String date) {
    return 'voor de rust van $date';
  }

  @override
  String weeklyTwoReducedNote(String debt, String total) {
    return 'Twee verkorte achter elkaar geven één schuld van $debt. Die neemt u in één blok, direct vóór de volgende wekelijkse rust: samen $total rust aan één stuk.';
  }

  @override
  String weeklyCompensationForTwo(String first, String second) {
    return 'voor de rusten van $first en $second';
  }

  @override
  String compensationTogetherWith(String date) {
    return 'samen met de rust van $date';
  }

  @override
  String get weeklyMobilityOn =>
      'Mobiliteitspakket: in internationaal vervoer mag u twee verkorte wekelijkse rusttijden op rij nemen als beide buiten het land van het bedrijf vallen. De compensatie neemt u vóór het einde van de derde week.';

  @override
  String get weeklyMobilityOff =>
      'De compensatie voor een verkorte wekelijkse rust voegt u vóór het einde van de derde week toe aan een rust van minstens 9 u.';

  @override
  String get weeklyStartRest => 'Rust beginnen';

  @override
  String get countryTitle => 'Land kiezen';

  @override
  String countryChip(String start, String end) {
    return 'Beginland $start, eindland $end. Wijzigen';
  }

  @override
  String countryChipNoEnd(String start) {
    return 'Beginland $start, eindland niet gekozen. Wijzigen';
  }

  @override
  String get countryChipNone => 'Geen land voor de dienst gekozen. Kiezen';

  @override
  String countryStartTab(String code) {
    return 'Begin · $code';
  }

  @override
  String countryEndTab(String code) {
    return 'Einde · $code';
  }

  @override
  String get countryNextShift => 'Land van de volgende dienst';

  @override
  String get countrySearch => 'Land of code';

  @override
  String get countryFrequent => 'Vaak gebruikt';

  @override
  String get countryClearEnd => 'Niet opgeven';

  @override
  String get countryNotFound => 'Niets gevonden';

  @override
  String get countryFooter =>
      'Het land bij begin en einde van de dienst voert de bestuurder in de tachograaf in.';

  @override
  String countryName(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'A': 'Oostenrijk',
      'AL': 'Albanië',
      'AND': 'Andorra',
      'ARM': 'Armenië',
      'AZ': 'Azerbeidzjan',
      'B': 'België',
      'BG': 'Bulgarije',
      'BIH': 'Bosnië en Herzegovina',
      'BY': 'Belarus',
      'CH': 'Zwitserland',
      'CY': 'Cyprus',
      'CZ': 'Tsjechië',
      'D': 'Duitsland',
      'DK': 'Denemarken',
      'E': 'Spanje',
      'EST': 'Estland',
      'F': 'Frankrijk',
      'FIN': 'Finland',
      'FL': 'Liechtenstein',
      'GE': 'Georgië',
      'GR': 'Griekenland',
      'H': 'Hongarije',
      'HR': 'Kroatië',
      'I': 'Italië',
      'IRL': 'Ierland',
      'IS': 'IJsland',
      'KZ': 'Kazachstan',
      'L': 'Luxemburg',
      'LT': 'Litouwen',
      'LV': 'Letland',
      'M': 'Malta',
      'MC': 'Monaco',
      'MD': 'Moldavië',
      'MK': 'Noord-Macedonië',
      'MNE': 'Montenegro',
      'N': 'Noorwegen',
      'NL': 'Nederland',
      'P': 'Portugal',
      'PL': 'Polen',
      'RO': 'Roemenië',
      'RSM': 'San Marino',
      'RUS': 'Rusland',
      'S': 'Zweden',
      'SK': 'Slowakije',
      'SLO': 'Slovenië',
      'SRB': 'Servië',
      'TJ': 'Tadzjikistan',
      'TM': 'Turkmenistan',
      'TR': 'Turkije',
      'UA': 'Oekraïne',
      'UK': 'Verenigd Koninkrijk',
      'UZ': 'Oezbekistan',
      'V': 'Vaticaanstad',
      'other': '$code',
    });
    return '$_temp0';
  }

  @override
  String get journalExport => 'Rapport exporteren';

  @override
  String get journalCurrent => 'huidig';

  @override
  String get journalDriving => 'Rijden';

  @override
  String get journalFortnight => 'In 2 wk';

  @override
  String journalOf(int limit) {
    return 'van $limit';
  }

  @override
  String get journalCollapsedDriving => 'rijden';

  @override
  String journalWeekSpoken(String range, String driving, String fortnight) {
    return 'Week $range. Rijden $driving van 56 u, in twee weken $fortnight van 90 u';
  }

  @override
  String get journalShift => 'Dienst';

  @override
  String get journalWeeklyShort => 'wek.';

  @override
  String get journalOngoing => 'loopt';

  @override
  String get journalManual => 'handmatig';

  @override
  String get journalAddShift => 'Dienst';

  @override
  String get journalAddShiftSpoken => 'Dienst toevoegen';

  @override
  String get journalEmpty =>
      'Nog geen diensten. Wissel van activiteit op het startscherm of voeg handmatig een dienst toe.';

  @override
  String restStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'full': 'normaal',
      'reduced': 'verkort',
      'other': 'onvoldoende',
    });
    return '$_temp0';
  }

  @override
  String journalWeeklyRest(String status) {
    return 'Wekelijkse rust · $status';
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
    return '$date, $route, $time. Rijden $driving, dienst $span, rust $rest';
  }

  @override
  String get journalRestNone => 'geen';

  @override
  String get journalRestWeekly => 'wekelijks';

  @override
  String get journalLoadError =>
      'Het logboek kon niet worden geopend. Start de app opnieuw — helpt dat niet, schrijf ons via ‘Meer’.';

  @override
  String get dayTitle => 'Dienst';

  @override
  String get daySummary => 'Overzicht';

  @override
  String get dayBreaks => 'Pauzes';

  @override
  String get dayContinuousAtEnd => 'Zonder pauze aan het einde van de dienst';

  @override
  String get dayRestAfter => 'Rust na de dienst';

  @override
  String dayRestKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'daily': 'Dagelijks',
      'weekly': 'Wekelijks',
      'other': 'Niet begonnen',
    });
    return '$_temp0';
  }

  @override
  String get daySplitRest => 'gesplitst 3 + 9';

  @override
  String get dayNotes => 'Notities';

  @override
  String get dayEdit => 'Dienst bewerken';

  @override
  String get dayNotFound => 'Deze dienst staat niet meer in het logboek.';

  @override
  String dayRestUntil(String time) {
    return 'tot $time';
  }

  @override
  String get dayHoursTitle => 'Per uur';

  @override
  String dayHoursSpoken(String start, String end) {
    return 'Grafiek van de dienst per uur, van $start tot $end';
  }

  @override
  String get dayHoursFromCard => 'Van de bestuurderskaart';

  @override
  String get dayProblemsTitle => 'Overtredingen in de dienst';

  @override
  String get dayProblemsNone => 'Geen overtredingen';

  @override
  String get dayProblemsError =>
      'De overtredingen konden niet worden berekend.';

  @override
  String dayProblemSince(String time) {
    return 'vanaf $time';
  }

  @override
  String get dayRecords => 'Alle registraties';

  @override
  String get save => 'Opslaan';

  @override
  String get cancel => 'Annuleren';

  @override
  String get done => 'Klaar';

  @override
  String get delete => 'Verwijderen';

  @override
  String get unitHours => 'u';

  @override
  String get unitMinutes => 'min';

  @override
  String get pickerHours => 'Uren';

  @override
  String get pickerMinutes => 'Minuten';

  @override
  String get pickerTime => 'Tijd';

  @override
  String get pickerPrevMonth => 'Vorige maand';

  @override
  String get pickerNextMonth => 'Volgende maand';

  @override
  String pickerRange(String min, String max) {
    return 'Mogelijk van $min tot $max';
  }

  @override
  String get shiftNewTitle => 'Nieuwe dienst';

  @override
  String get shiftSection => 'Dienst';

  @override
  String get shiftStart => 'Begin';

  @override
  String get shiftEnd => 'Einde';

  @override
  String get shiftOnRoad => 'onderweg';

  @override
  String get shiftChoose => 'Kiezen';

  @override
  String get shiftNowOngoing => 'Nu (loopt)';

  @override
  String get shiftDuration => 'Duur';

  @override
  String get shiftNowSuffix => 'nu';

  @override
  String shiftCountrySpoken(String side, String code) {
    return '$side: land $code. Wijzigen';
  }

  @override
  String shiftDateSpoken(String side, String date, String time) {
    return '$side: $date, $time. Wijzigen';
  }

  @override
  String get shiftDriving => 'Rijden';

  @override
  String get shiftPerDay => 'Per dag';

  @override
  String get shiftLiveContinuous => 'berekend uit de pauzes';

  @override
  String get shiftDrivingAfterRest => 'kies eerst de rust na de dienst';

  @override
  String get shiftRestNone => 'Niet begonnen';

  @override
  String get shiftRestDaily => 'Dagelijks';

  @override
  String get shiftRestWeekly => 'Wekelijks';

  @override
  String get shiftSplit => 'Gesplitste rust 3 + 9';

  @override
  String get shiftSplitHint => 'Eerst 3 u, dan 9 u';

  @override
  String shiftRestUntilNext(String when) {
    return 'Tot het begin van de dienst: $when';
  }

  @override
  String get shiftRestAutoHint => 'Duurt tot het begin van de volgende dienst';

  @override
  String get shiftRestCountsWeekly => 'Vanaf 24 u telt de rust als wekelijks';

  @override
  String get shiftNotesHint => 'Bijvoorbeeld: veerboot, wachten op laden';

  @override
  String get shiftDelete => 'Dienst verwijderen';

  @override
  String get shiftDeleteTitle => 'Dienst verwijderen?';

  @override
  String get shiftDeleteManual => 'De dienst wordt uit het logboek verwijderd.';

  @override
  String get shiftDeleteRecorded =>
      'Alle activiteiten van deze dienst worden gewist. Ze zijn niet terug te halen.';

  @override
  String get shiftErrStartCountry => 'Kies het land waar de dienst begint';

  @override
  String get shiftErrEndCountry => 'Geef het land op waar de dienst eindigt';

  @override
  String get shiftErrEndBeforeStart =>
      'Het einde van de dienst ligt vóór het begin';

  @override
  String get shiftErrFuture => 'De diensttijd mag niet in de toekomst liggen';

  @override
  String get shiftErrTooLong => 'Dienst langer dan 30 u — controleer de data';

  @override
  String get shiftErrDrivingTooLong => 'Rijtijd langer dan de dienst';

  @override
  String get shiftErrContinuous =>
      'Rijden zonder pauze langer dan de dagelijkse rijtijd';

  @override
  String shiftErrOverlap(String range) {
    return 'Overlapt met de dienst $range';
  }

  @override
  String get shiftErrNotLast =>
      'Na deze dienst volgen al andere — kies de rust erna';

  @override
  String get shiftSaveFailed => 'Opslaan mislukt. Probeer het opnieuw.';

  @override
  String get shiftSavedViolations => 'Dienst opgeslagen. Er zijn overtredingen';

  @override
  String get shiftSavedViolationsText =>
      'Controleer de tijden. Klopt alles, dan verschijnen de overtredingen in het logboek en het rapport.';

  @override
  String get gotIt => 'Begrepen';

  @override
  String get shiftLiveHint =>
      'Deze dienst bestaat uit uw activiteiten. Wijzig begin, einde of rijtijd en de activiteiten schuiven mee.';

  @override
  String get shiftConvertHint =>
      'U heeft tijd, rijtijd of rust gewijzigd: de dienst wordt als totalen opgeslagen, zonder activiteiten met tijden.';

  @override
  String get shiftLiveConvertHint =>
      'Rijtijd als totaal ingevoerd: de dienst wordt opgeslagen zonder activiteiten met tijden. De rust daarna loopt door.';

  @override
  String shiftEndNowHint(String time) {
    return 'De dienst eindigt om $time, daarna begint de rust.';
  }

  @override
  String get shiftResumeHint =>
      'De rust na de dienst wordt verwijderd en de dienst loopt verder.';

  @override
  String shiftOngoingHint(String time, String mode) {
    return 'De dienst wordt de huidige vanaf $time, activiteit ‘$mode’. Zit u nu in een andere, wissel die op het startscherm.';
  }

  @override
  String get shiftUnsavedTitle => 'Wijzigingen opslaan?';

  @override
  String get shiftUnsavedText => 'Zonder opslaan gaan de wijzigingen verloren.';

  @override
  String get shiftDiscard => 'Niet opslaan';

  @override
  String get shiftDateTimeTitle => 'Datum en tijd van de dienst';

  @override
  String driveEditSubtitle(String date) {
    return 'Correctie · $date';
  }

  @override
  String get driveEditComputed => 'Berekend uit de activiteiten';

  @override
  String driveEditDiff(String diff) {
    return '$diff ten opzichte van de berekening.';
  }

  @override
  String get driveEditNoChange => 'Tijd ongewijzigd.';

  @override
  String get driveEditHint =>
      'Activiteit op het verkeerde moment gewisseld? Corrigeer het hier — de limieten worden opnieuw berekend.';

  @override
  String get driveEditNoDrive =>
      'In deze dienst is nog niet gereden — niets te corrigeren.';

  @override
  String get breakCorrection => 'Correctie';

  @override
  String get breakCurrentDuration => 'Huidige pauze';

  @override
  String get breakLastDuration => 'Laatste pauze';

  @override
  String get breakNoBreak =>
      'In deze dienst was nog geen pauze — niets te corrigeren.';

  @override
  String get breakEditHint =>
      'De naburige activiteit neemt het verschil over, de limieten worden opnieuw berekend.';

  @override
  String get workdayChangeStart => 'Begin van de dienst wijzigen';

  @override
  String get weeklyAddManually => 'Handmatig opgeven';

  @override
  String get exportPeriod => 'Periode';

  @override
  String get exportWeek => 'Deze week';

  @override
  String get exportTwoWeeks => '2 weken';

  @override
  String get exportDays28 => '28 dagen';

  @override
  String get exportDays56 => '56 dagen';

  @override
  String get exportCustom => 'Eigen periode';

  @override
  String get exportFrom => 'Van';

  @override
  String get exportTo => 'Tot';

  @override
  String exportFromDay(String date) {
    return 'Van $date';
  }

  @override
  String exportToDay(String date) {
    return 'Tot $date';
  }

  @override
  String get exportFormat => 'Formaat';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportCsv => 'CSV · tabel';

  @override
  String get exportPdfHint =>
      'Het rapport vervangt de gegevens van de tachograaf en de bestuurderskaart niet.';

  @override
  String get exportCsvHint =>
      'Registraties van activiteiten per regel, tijd in UTC — voor Excel en administratieprogramma’s.';

  @override
  String get exportLanguage => 'Taal van het rapport';

  @override
  String get exportNotes => 'Landen en notities';

  @override
  String get exportCreate => 'Rapport maken';

  @override
  String exportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count diensten',
      one: '$count dienst',
    );
    return '$_temp0 in het rapport';
  }

  @override
  String get exportEmpty => 'In de gekozen periode zijn er geen diensten.';

  @override
  String get exportFailed =>
      'Het rapport kon niet worden gemaakt. Probeer het opnieuw.';

  @override
  String exportRangeSpoken(String from, String to) {
    return 'Periode van $from tot $to';
  }

  @override
  String get reportTitle => 'Rapport van rij- en rusttijden';

  @override
  String get reportSubtitle =>
      'Verordening (EG) nr. 561/2006 en AETR-overeenkomst';

  @override
  String get reportDriver => 'Bestuurder';

  @override
  String get reportCard => 'Bestuurderskaart';

  @override
  String get reportVehicle => 'Kenteken';

  @override
  String get reportCompany => 'Vervoerder';

  @override
  String get reportPeriod => 'Periode';

  @override
  String get reportGenerated => 'Gemaakt';

  @override
  String reportTimezone(String zone) {
    return 'Tijden in de tijdzone van de telefoon ($zone). Dagen en weken van het rapport in UTC, de week begint op maandag om 00:00, zoals in de tachograaf.';
  }

  @override
  String get reportDate => 'Datum';

  @override
  String get reportStart => 'Begin';

  @override
  String get reportEnd => 'Einde';

  @override
  String get reportCountries => 'Landen';

  @override
  String get reportDriving => 'Rijden';

  @override
  String get reportWork => 'Werk';

  @override
  String get reportAvailability => 'Besch.';

  @override
  String get reportBreaks => 'Pauzes';

  @override
  String get reportSpan => 'Dienst';

  @override
  String get reportRestAfter => 'Rust erna';

  @override
  String get reportNotes => 'Notities';

  @override
  String reportWeek(String range) {
    return 'Week $range';
  }

  @override
  String reportWeekTotal(String driving, String fortnight) {
    return 'Totaal: rijden $driving van 56 u · in 2 weken $fortnight van 90 u';
  }

  @override
  String get reportViolations => 'Overtredingen';

  @override
  String get reportNoViolations => 'Volgens het logboek geen overtredingen.';

  @override
  String reportViolationDrive(String date, String time) {
    return '$date: dagelijkse rijtijd $time — meer dan 10 u';
  }

  @override
  String reportViolationSpan(String date, String time, int limit) {
    return '$date: werkdag $time — meer dan $limit u';
  }

  @override
  String reportViolationRest(String date, String time) {
    return '$date: rust na de dienst $time — onvoldoende';
  }

  @override
  String reportViolationDayDrive(String date, String time, int parts) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$parts diensten',
      one: '$parts dienst',
    );
    return '$date: dagelijkse rijtijd $time in $_temp0 — meer dan 10 u';
  }

  @override
  String reportViolationDaySpan(
    String date,
    String time,
    int limit,
    String rest,
  ) {
    return '$date: werkdag $time — meer dan $limit u. Rust tussen de diensten $rest, minstens 9 u nodig';
  }

  @override
  String reportViolationWeek(String range, String time) {
    return 'Week $range: rijden $time — meer dan 56 u';
  }

  @override
  String reportViolationFortnight(String range, String time) {
    return 'Week $range: in twee weken $time — meer dan 90 u';
  }

  @override
  String get reportMarks => 'Tekens';

  @override
  String get reportMarkWarn =>
      '! — rijtijd verlengd tot 10 u, werkdag langer dan 13 u of verkorte rust';

  @override
  String get reportMarkBad => '!! — overtreding';

  @override
  String get reportMarkManual => '* — dienst handmatig als totalen ingevoerd';

  @override
  String get reportDisclaimer =>
      'Het rapport is gebaseerd op de invoer van de bestuurder in de app TachoGo. Geen officieel document: het vervangt de gegevens van de tachograaf en de bestuurderskaart niet.';

  @override
  String get reportSignature => 'Handtekening van de bestuurder';

  @override
  String reportPage(int page, int pages) {
    return 'Pagina $page van $pages';
  }

  @override
  String get openSystemSettings => 'Instellingen openen';

  @override
  String get settingsGeneral => 'Algemeen';

  @override
  String get settingsLanguage => 'Taal';

  @override
  String get settingsLanguageSystem => 'Zoals op de telefoon';

  @override
  String get settingsTheme => 'Weergave';

  @override
  String get themeSystem => 'Systeem';

  @override
  String get themeLight => 'Licht';

  @override
  String get themeDark => 'Donker';

  @override
  String get settingsRules => 'Regels';

  @override
  String get settingsTachograph => 'Tachograaf in het voertuig';

  @override
  String get tachographDigital => 'Digitaal';

  @override
  String get tachographAnalog => 'Analoog';

  @override
  String get settingsMobility => 'Mobiliteitspakket';

  @override
  String get settingsMobilityHint =>
      'Twee verkorte wekelijkse rusttijden op rij in internationaal vervoer';

  @override
  String get settingsCrew => 'Meervoudige bemanning';

  @override
  String get settingsCrewHint =>
      'Dagelijkse rust van 9 u binnen 30 u na het begin van de dienst';

  @override
  String get settingsNotifications => 'Meldingen';

  @override
  String get settingsWarnLead => 'Waarschuwen voor limieten';

  @override
  String get settingsWarnLeadHint => 'Pauze, einde van de dag, rijtijd';

  @override
  String get settingsWarnLeadGroup => 'Van tevoren waarschuwen';

  @override
  String leadMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String leadHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours uur',
      one: '$hours uur',
    );
    return '$_temp0';
  }

  @override
  String get notifyBreak => 'Pauze';

  @override
  String get notifyShiftEnd => 'Einde van de werkdag';

  @override
  String get notifyShiftEndHint => 'Dagelijkse en wekelijkse rust';

  @override
  String get notifyDriving => 'Rijtijdlimiet';

  @override
  String get notifyCard => 'Kaart uitlezen';

  @override
  String get notifyCardHint => 'Elke 28 dagen';

  @override
  String get notifyCardLead => 'Van tevoren';

  @override
  String get notifyCardLeadGroup =>
      'Waarschuwing voor het uitlezen van de kaart';

  @override
  String leadDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagen',
      one: '$days dag',
    );
    return '$_temp0';
  }

  @override
  String get notifyAllow => 'Meldingen toestaan';

  @override
  String get notifyDenied =>
      'Meldingen staan uit in de instellingen van de telefoon';

  @override
  String get notifyAllowed => 'Meldingen toegestaan';

  @override
  String get notifyChannelLimits => 'Limieten en overtredingen';

  @override
  String get notifyChannelLimitsHint =>
      'Pauze, einde van de werkdag, rijtijd, wekelijkse rust, kaart';

  @override
  String get notifyChannelRest => 'Rust geteld';

  @override
  String get notifyChannelRestHint =>
      'Pauze geteld, dagelijkse en wekelijkse rust geteld';

  @override
  String get notifyBreakTakenTitle => 'Pauze geteld';

  @override
  String notifyBreakTakenText(int required, String time) {
    return '$required min gehaald — u mag nog $time rijden.';
  }

  @override
  String get notifyDailyRestTakenTitle => 'Dagelijkse rust geteld';

  @override
  String notifyDailyRestTakenText(String limit) {
    return 'Normale rust van $limit — u mag de dienst beginnen.';
  }

  @override
  String get notifyWeeklyRestTakenTitle => 'Wekelijkse rust geteld';

  @override
  String notifyWeeklyRestTakenText(String limit) {
    return 'Normale rust van $limit — u mag een nieuwe werkweek beginnen.';
  }

  @override
  String get serviceChannel => 'Automatische rijherkenning';

  @override
  String get serviceChannelHint =>
      'Huidige activiteit en tellers terwijl de automatische herkenning aan staat';

  @override
  String get serviceStarted => 'Automatische rijherkenning ingeschakeld';

  @override
  String serviceModeTitle(String mode, String time) {
    return '$mode · $time';
  }

  @override
  String get serviceTeamTitle => 'Het voertuig rijdt';

  @override
  String serviceTeamText(String time) {
    return 'Rijdt u? Rijden sinds $time';
  }

  @override
  String get serviceSuggestTitle => 'Het lijkt erop dat u rijdt';

  @override
  String serviceSuggestText(String time) {
    return 'Rijden vanaf $time aanzetten? De rust wordt onderbroken';
  }

  @override
  String serviceDriving(String untilBreak, String dayLeft) {
    return 'Tot de pauze $untilBreak · vandaag nog $dayLeft';
  }

  @override
  String serviceDrivingOver(String time) {
    return 'Pauze nodig: overschrijding $time';
  }

  @override
  String serviceBreakLeft(String time) {
    return 'Tot een volledige pauze $time';
  }

  @override
  String serviceBreakDone(String time) {
    return 'Pauze geteld, u mag $time rijden';
  }

  @override
  String serviceWorkday(String time, String limit) {
    return 'Werkdag $time van $limit';
  }

  @override
  String serviceRestLeft(String limit, String time) {
    return 'Tot een volledige rust van $limit: $time';
  }

  @override
  String get serviceDailyRestDone => 'Normale dagelijkse rust geteld';

  @override
  String get serviceWeeklyRestDone => 'Normale wekelijkse rust geteld';

  @override
  String get serviceNotStartedText =>
      'Rijden gaat vanzelf aan zodra het voertuig wegrijdt';

  @override
  String get serviceNoModeText => 'Open TachoGo en kies een activiteit';

  @override
  String get autoTitle => 'Automatische rijherkenning';

  @override
  String get autoSwitch => 'Rijden via gps herkennen';

  @override
  String get autoSwitchHint =>
      'Wegrijden — rijden, stoppen — ander werk. Alleen de snelheid is nodig: coördinaten worden niet opgeslagen.';

  @override
  String get autoAfterStop => 'Na het stoppen';

  @override
  String get autoAfterStopHint => 'Na 3 minuten stilstand';

  @override
  String get autoStartFromRest => 'Rijden direct na de rust';

  @override
  String get autoStartFromRestHint =>
      'Anders vragen we het eerst: misschien rijdt u mee als passagier';

  @override
  String get autoBattery => 'Batterijbesparing';

  @override
  String get autoBatteryLimited =>
      'Kan de herkenning stoppen. Haal TachoGo uit de besparingslijst';

  @override
  String get autoBatteryOk => 'Hindert het werken op de achtergrond niet';

  @override
  String get autoAutostart => 'Autostart en achtergrond';

  @override
  String get autoAutostartHint =>
      'Xiaomi, Huawei, Honor, Oppo, Vivo, Samsung: toestaan, anders stopt de telefoon de herkenning';

  @override
  String get autoBlockedService =>
      'Locatie staat uit op de telefoon. Zet die aan om rijden te herkennen.';

  @override
  String get autoBlockedDenied =>
      'Zonder toegang tot de locatie kan rijden niet worden herkend. Alleen de snelheid is nodig — coördinaten worden niet opgeslagen.';

  @override
  String get autoBlockedForever =>
      'Toegang tot de locatie is geblokkeerd. Sta die toe in de telefooninstellingen: Locatie → ‘Tijdens gebruik van de app’.';

  @override
  String get autoNoAccess =>
      'Geen toegang tot de locatie — de herkenning werkt niet. Sta die toe in de telefooninstellingen.';

  @override
  String get autoEnable => 'Rijherkenning inschakelen';

  @override
  String get autoEnabled => 'Rijherkenning ingeschakeld';

  @override
  String get settingsData => 'Gegevens';

  @override
  String get settingsExport => 'Rapport exporteren';

  @override
  String get settingsExportFormats => 'PDF · CSV';

  @override
  String get settingsAnalytics => 'Anonieme statistieken';

  @override
  String get settingsAnalyticsHint =>
      'Welke schermen bestuurders openen — om de app te verbeteren. Zonder coördinaten, namen en kaartnummers.';

  @override
  String get settingsClear => 'Alle gegevens wissen';

  @override
  String get clearTitle => 'Alle gegevens wissen?';

  @override
  String get clearText =>
      'Het activiteitenlogboek, diensten, landen, notities en kaartuitlezingen worden gewist. Ze zijn niet terug te halen. De instellingen blijven.';

  @override
  String get clearConfirm => 'Wissen';

  @override
  String get clearDone => 'Gegevens verwijderd';

  @override
  String onbStep(int step, int count) {
    return 'Stap $step van $count';
  }

  @override
  String get onbWelcomeTitle => 'Weet hoe lang u nog mag rijden';

  @override
  String get onbWelcomeText =>
      'We berekenen rijtijd, pauzes en rust volgens de EU- en AETR-regels en waarschuwen tijdig voor limieten.';

  @override
  String get onbStart => 'Beginnen';

  @override
  String get onbNext => 'Verder';

  @override
  String get onbDone => 'Klaar';

  @override
  String get onbModesTitle => 'Vier activiteiten — zoals op de tachograaf';

  @override
  String get onbModesText =>
      'Wissel de activiteit met de knoppen op het startscherm. De tellers lopen vanzelf — ook als de app gesloten is.';

  @override
  String get onbModeDriving => 'Het voertuig rijdt, u zit achter het stuur.';

  @override
  String get onbModeWork => 'Laden, controle van het voertuig, papieren.';

  @override
  String get onbModeAvailability =>
      'Wachten: rij bij het laden, grens, tweede bestuurder achter het stuur.';

  @override
  String get onbModeRest =>
      'Pauzes en rust. Aan het einde van de dienst: ‘Dag beëindigen’.';

  @override
  String get onbSetupTitle => 'Een paar instellingen';

  @override
  String get onbSetupText => 'U kunt ze later wijzigen in de instellingen.';

  @override
  String get onbMobilityHint => 'Zet dit aan als u internationale ritten rijdt';

  @override
  String onbNotifyText(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuten',
      one: '$minutes minuut',
    );
    return 'We waarschuwen $_temp0 voor de pauze en het einde van de werkdag — ook als de app gesloten is.';
  }

  @override
  String get onbAutoText =>
      'Wegrijden — we zetten rijden aan, stoppen — ander werk. Na een rust vragen we het eerst. We gebruiken alleen de gps-snelheid: coördinaten worden niet opgeslagen of verzonden.';

  @override
  String get onbAutoLater => 'U kunt dit later in de instellingen aanzetten.';

  @override
  String languageButton(String language) {
    return 'Taal: $language';
  }

  @override
  String get vehicleVan => 'Bestelwagen 2,5–3,5 t';

  @override
  String get onbRulesTitle => 'De belangrijkste regels';

  @override
  String get onbRulesText =>
      'Gelijk voor vrachtwagens, bussen en bestelwagens.';

  @override
  String get onbRulesMore =>
      'Alle regels met uitleg — ‘Meer’ → ‘Handleiding en regels’.';

  @override
  String get guideTitle => 'Handleiding en regels';

  @override
  String get guideHowTo => 'Zo werkt het';

  @override
  String get guideStep1 =>
      'Wissel de activiteit met de knoppen op het startscherm: rijden, rust, werk of beschikbaarheid.';

  @override
  String get guideStep2 =>
      'Geef het land bij begin en einde van de dienst op — zoals op de tachograaf.';

  @override
  String get guideStep3 =>
      'We waarschuwen tijdig voor de pauze en het einde van de dag. Vergist? De tijd kunt u corrigeren.';

  @override
  String get guideRules => 'EU- en AETR-regels';

  @override
  String get guideContinuous => 'Rijden zonder pauze';

  @override
  String guideContinuousText(String full, String first, String second) {
    return 'Daarna een pauze van $full. Die mag worden gesplitst: eerst $first, dan $second.';
  }

  @override
  String get guideDailyDriving => 'Rijden per dag';

  @override
  String guideDailyDrivingText(String extended) {
    return 'Twee keer per week tot $extended toegestaan.';
  }

  @override
  String get guideWeeklyDriving => 'Rijden per week';

  @override
  String guideWeeklyDrivingText(String fortnight) {
    return 'In elke twee opeenvolgende weken — niet meer dan $fortnight.';
  }

  @override
  String get guideDailyRest => 'Dagelijkse rust';

  @override
  String guideDailyRestText(String reduced, String first, String second) {
    return 'Tussen wekelijkse rusttijden mag hij worden ingekort tot $reduced — hoogstens drie keer. Splitsen kan ook: $first + $second.';
  }

  @override
  String get guideWorkday => 'Werkdag';

  @override
  String guideWorkdayText(String window, String regular, String reduced) {
    return 'Dienst en rust passen samen in $window: $regular vóór een normale rust, $reduced vóór een verkorte.';
  }

  @override
  String guideWorkdaySpoken(int first, int second) {
    String _temp0 = intl.Intl.pluralLogic(
      second,
      locale: localeName,
      other: '$second uur',
      one: '$second uur',
    );
    return '$first of $_temp0';
  }

  @override
  String get guideWeeklyRest => 'Wekelijkse rust';

  @override
  String guideWeeklyRestText(String reduced) {
    return 'Verkort — $reduced, met compensatie vóór het einde van de derde week. De normale rust mag niet in de cabine worden doorgebracht.';
  }

  @override
  String get guideWorkWeek => 'Werkweek';

  @override
  String guideWorkWeekText(String period) {
    return 'De volgende wekelijkse rust begint uiterlijk 6 × $period na het einde van de vorige.';
  }

  @override
  String get guideCard => 'Bestuurderskaart';

  @override
  String guideCardText(String days) {
    return 'De kaart wordt minstens elke $days uitgelezen.';
  }

  @override
  String get guideModes => 'Kleuren en pictogrammen';

  @override
  String get guideNewbie => 'Voor het eerst met een tachograaf';

  @override
  String get guideNewbieCard => 'De kaart zit de hele dienst in de tachograaf';

  @override
  String get guideNewbieCardText =>
      'Steek de kaart erin bij het begin van de dienst en haal hem eruit aan het einde. Wat u zonder kaart deed — werk, beschikbaarheid of rust — voert u handmatig in bij de volgende keer insteken.';

  @override
  String get guideNewbieApp => 'De app vervangt de tachograaf niet';

  @override
  String get guideNewbieAppText =>
      'De officiële registratie staat in de tachograaf. Wissel de activiteit daar én hier — dan komen de tellers overeen.';

  @override
  String get guideNewbieBreak => 'Pauze is alleen rust';

  @override
  String get guideNewbieBreakText =>
      'Tijdens de pauze mag u niet rijden of werken. Laden en lossen is ander werk, geen pauze.';

  @override
  String get guideNewbieRestPlace => 'Waar rusten';

  @override
  String get guideNewbieRestPlaceText =>
      'De dagelijkse en de verkorte wekelijkse rust mogen in het voertuig, als het een slaapplaats heeft en stilstaat. De normale wekelijkse rust en de compensatie — alleen buiten het voertuig.';

  @override
  String get guideNewbieCountry => 'Landen';

  @override
  String get guideNewbieCountryText =>
      'Het land wordt bij begin en einde van de dienst in de tachograaf ingevoerd. De grensovergang registreert een slimme tachograaf van de tweede generatie zelf; bij oudere wordt het land ingevoerd bij de eerste stop na de grens.';

  @override
  String guideVanText(String date) {
    return 'De regels zijn dezelfde als voor vrachtwagens. Vanaf $date gelden ze voor bestelwagens zwaarder dan 2,5 t inclusief aanhanger — in internationaal goederenvervoer en cabotage. Zo’n bestelwagen heeft een slimme tachograaf van de tweede generatie, de bestuurder heeft een kaart.';
  }

  @override
  String get guideVanCheck => 'Gelden de regels voor uw rit';

  @override
  String get guideVanTrip => 'Rit';

  @override
  String get guideVanTripHint => 'Cabotage — vervoer binnen een ander EU-land';

  @override
  String get guideVanDomestic => 'Binnenland';

  @override
  String get guideVanCrossBorder => 'Buitenland of cabotage';

  @override
  String get guideVanCarriage => 'Vervoer';

  @override
  String get guideVanHire => 'Voor rekening van derden';

  @override
  String get guideVanOwn => 'Eigen vervoer';

  @override
  String get guideVanNonCommercial => 'Niet-commercieel';

  @override
  String get guideVanCarriageHint =>
      'Eigen vervoer — goederen, materialen of gereedschap van uw bedrijf. Niet-commercieel — zonder betaling of inkomsten, niet voor het werk';

  @override
  String get guideVanMain => 'Is rijden uw hoofdbezigheid?';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nee';

  @override
  String get guideVanApplies => 'De regels gelden';

  @override
  String get guideVanNotApply => 'De regels gelden niet';

  @override
  String get guideVanAppliesText =>
      'Een tachograaf en een bestuurderskaart zijn nodig, de limieten zijn die van een vrachtwagen.';

  @override
  String guideVanNotYetText(String date) {
    return 'Tot $date vielen bestelwagens niet onder de regels.';
  }

  @override
  String get guideVanDomesticText =>
      'De EU-verordening geldt niet voor bestelwagens in binnenlands vervoer. Controleer de regels van uw land.';

  @override
  String get guideVanOwnText =>
      'Uitzondering: vervoer voor eigen gebruik, en rijden is niet de hoofdbezigheid.';

  @override
  String get guideVanNonCommercialText =>
      'Uitzondering: vervoer zonder betaling of inkomsten, niet voor het werk.';

  @override
  String get guideVanNotes =>
      'Met aanhanger samen zwaarder dan 3,5 t — regels als voor vrachtwagens, ook in het binnenland. Rit deels buiten de EU — naar Oekraïne, Moldavië, Turkije, de Balkan — vraag het na bij de vervoerder: er is geen eenduidige uitleg.';

  @override
  String get guideDisclaimer =>
      'TachoGo helpt de tijd te plannen, maar vervangt de tachograaf niet en is geen juridisch advies. De app is niet verbonden met de overheden van de EU of van Europese landen. Officiële tekst van de regels — Verordening (EG) nr. 561/2006 en AETR-overeenkomst.';

  @override
  String get guideSources => 'Waar controleren';

  @override
  String get guideOfficialText => 'Officiële tekst van Verordening 561/2006';

  @override
  String get moreAbout => 'Over de app';

  @override
  String get aboutLicenses => 'Opensourcelicenties';

  @override
  String get aboutLicensesHint =>
      'Bibliotheken en lettertypen waarmee de app is gemaakt';

  @override
  String get moreDisclaimer =>
      'TachoGo helpt rij- en rusttijden te plannen, maar vervangt de tachograaf niet en is geen juridisch advies. De app is niet verbonden met de overheden van de EU of van Europese landen.';

  @override
  String get morePrivacy => 'Privacybeleid';

  @override
  String get moreTerms => 'Gebruiksvoorwaarden';

  @override
  String linkFailed(String url) {
    return 'De browser kon niet worden geopend. Adres van de pagina: $url';
  }

  @override
  String get problemTitle => 'Probleem melden';

  @override
  String get problemHint =>
      'Bètaversie: het rapport gaat naar de makers van de app';

  @override
  String get problemText =>
      'Het rapport bevat de appversie, het telefoonmodel, instellingen, machtigingen, het meldingsschema en het logboek van de laatste twee dagen. Coördinaten staan er niet in. Kies e-mail of messenger en beschrijf wat er is gebeurd.';

  @override
  String get problemSend => 'Versturen';

  @override
  String get problemSubject => 'TachoGo — probleem in de bèta';

  @override
  String get problemPrompt =>
      'Wat is er wanneer gebeurd (in uw eigen woorden):';

  @override
  String get problemFailed =>
      'Versturen kon niet worden geopend. Probeer het opnieuw.';

  @override
  String get transferTitle => 'Overzetten naar een andere telefoon';

  @override
  String get transferHint => 'Logboek als bestand via messenger of e-mail';

  @override
  String get transferText =>
      'Sla op de oude telefoon het logboek op in een bestand en stuur het naar uzelf — via messenger, e-mail of de cloud. Open op de nieuwe dit scherm en laad het bestand: logboek, kaartuitlezingen en berekeningsinstellingen gaan mee.';

  @override
  String get transferSave => 'Logboek opslaan in bestand';

  @override
  String get transferLoad => 'Logboek laden uit bestand';

  @override
  String get transferConfirmTitle => 'Logboek laden?';

  @override
  String transferConfirmRange(String from, String to) {
    return 'Het bestand bevat het logboek van $from tot $to.';
  }

  @override
  String get transferConfirmReplace =>
      'Het logboek op deze telefoon wordt vervangen door het logboek uit het bestand.';

  @override
  String get transferConfirm => 'Laden';

  @override
  String get transferDone => 'Logboek geladen';

  @override
  String get transferEmpty => 'Het bestand bevat geen logboekregels';

  @override
  String get transferNotBackup =>
      'Dit is geen TachoGo-logboekbestand — kies het bestand tachogo-journal';

  @override
  String get transferNewer =>
      'Het bestand is opgeslagen in een nieuwere versie van TachoGo — werk de app bij';

  @override
  String get transferDamaged =>
      'Het logboekbestand is beschadigd — sla het opnieuw op op de oude telefoon';

  @override
  String get transferFailed =>
      'Het logboek is niet geladen. Op de telefoon is niets veranderd';

  @override
  String get transferSaveFailed =>
      'Het bestand kon niet worden opgeslagen. Probeer het opnieuw.';

  @override
  String get rowCompensation => 'Compensatie';

  @override
  String get compensationAttach => 'toevoegen aan een rust van minstens 9 u';

  @override
  String compensationRestUntil(String time) {
    return 'rust tot $time';
  }

  @override
  String get compensationTooLate => 'termijn niet meer haalbaar';

  @override
  String get compensationTakenHere => 'toegevoegd aan deze rust';

  @override
  String get chipCompensationDone => 'voldaan';

  @override
  String get chipCompensationSoon => 'termijn nadert';

  @override
  String get chipCompensationOverdue => 'te laat';

  @override
  String compensationDebt(String time) {
    return 'schuld $time';
  }

  @override
  String compensationRepaidOn(String date) {
    return 'voldaan op $date';
  }

  @override
  String compensationAttachBy(String date) {
    return 'toevoegen vóór $date';
  }

  @override
  String compensationTakenValue(String time) {
    return 'compensatie $time';
  }

  @override
  String get notifyCompensationTakenTitle => 'Compensatie genomen';

  @override
  String notifyCompensationTakenText(String time) {
    return 'De $time voor een verkorte wekelijkse rust is ingehaald.';
  }

  @override
  String get bansTitle => 'Rijverboden';

  @override
  String get bansHint => 'Waar en wanneer vrachtwagens niet mogen rijden';

  @override
  String get bansForTrucks => 'Voor vrachtwagens boven 12 t';

  @override
  String get bansMapLabel => 'Kaart van rijverboden in Europa';

  @override
  String get bansLegendActive => 'Verbod nu';

  @override
  String get bansLegendSoon => 'Verbod binnenkort';

  @override
  String get bansLegendPartial => 'Gedeeltelijk';

  @override
  String get bansLegendClear => 'Rijden toegestaan';

  @override
  String get bansLegendRoads => 'Bepaalde wegen';

  @override
  String get bansLegendNoData => 'Geen gegevens';

  @override
  String bansActiveUntil(String time) {
    return 'Verbod tot $time';
  }

  @override
  String bansSoonFrom(String time) {
    return 'Verbod vanaf $time';
  }

  @override
  String bansClearUntil(String time) {
    return 'Rijden toegestaan tot $time';
  }

  @override
  String get bansClearWeek => 'Geen verboden in de komende 7 dagen';

  @override
  String bansPartialUntil(String time) {
    return 'Gedeeltelijk verbod tot $time';
  }

  @override
  String get bansSomeRoads => 'Verboden op bepaalde wegen';

  @override
  String get bansNone => 'Geen algemene verboden';

  @override
  String get bansNowTitle => 'Nu';

  @override
  String get bansRules => 'Regels';

  @override
  String get bansUpcoming => 'Komende verboden';

  @override
  String get bansNoUpcoming => 'Geen verboden in de komende twee weken';

  @override
  String get bansSources => 'Waar controleren';

  @override
  String bansUpdated(String date, String time) {
    return 'Regels bijgewerkt op $date om $time, eenmaal per dag gecontroleerd.';
  }

  @override
  String bansNotUpdated(String date) {
    return 'Regels van $date: worden bijgewerkt zodra er internet is.';
  }

  @override
  String get bansLocalTime => 'Tijden in lokale tijd van het land.';

  @override
  String get bansNeedsCheck =>
      'De bronnen verschillen — controleer de officiële vóór de rit.';

  @override
  String get bansDisclaimer =>
      'Ter informatie, geen officiële bron: er zijn uitzonderingen (bederfelijke goederen, vergunningen) en lokale verboden. Controleer de route bij de bron van het land.';

  @override
  String get bansProvisional =>
      'Voorlopig: de kalender van het land voor dit jaar is nog niet gepubliceerd';

  @override
  String bansKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'weekend': 'Weekend',
      'holiday': 'Feestdag',
      'holidayEve': 'Dag voor feestdag',
      'summer': 'Zomerverbod',
      'night': 'Nachtverbod',
      'other': 'Volgens kalender van het land',
    });
    return '$_temp0';
  }

  @override
  String bansScope(String scope) {
    String _temp0 = intl.Intl.selectLogic(scope, {
      'allRoads': 'alle wegen',
      'mainRoads': 'snelwegen en hoofdwegen',
      'someRoads': 'bepaalde wegen',
      'someRegions': 'sommige regio’s',
      'other': 'niet voor alle voertuigen',
    });
    return '$_temp0';
  }

  @override
  String bansOver(String tonnes) {
    return 'meer dan $tonnes t';
  }

  @override
  String get bansRuleHolidays => 'Feestdagen';

  @override
  String get bansRuleNights => 'Elke nacht';

  @override
  String bansRuleCalendar(String year) {
    return 'Kalenderdagen $year';
  }

  @override
  String bansSeason(String from, String to) {
    return 'van $from tot $to';
  }

  @override
  String bansSpanEve(String from, String to) {
    return 'dag ervoor $from – $to';
  }

  @override
  String get bansRoadsText =>
      'De tijden hangen af van de weg en veranderen elk jaar — zie de bron van het land.';

  @override
  String get bansNoneText =>
      'Geen algemene verboden voor vrachtwagens. Voor gevaarlijke stoffen en op sommige trajecten kunnen beperkingen gelden.';

  @override
  String get bansCountries => 'Landen';

  @override
  String get bansCurrentCountry => 'U bent hier';

  @override
  String get settingsBaseCountry => 'Land van het bedrijf';

  @override
  String get settingsBaseCountryHint =>
      'Waar het bedrijf gevestigd is: twee verkorte wekelijkse rusttijden op rij zijn daar niet toegestaan';

  @override
  String get baseCountryNotSet => 'Niet gekozen';

  @override
  String get baseCountryCardTitle => 'Kies het land van het bedrijf';

  @override
  String get baseCountryCardText =>
      'Zonder dat valt niet te controleren of twee verkorte wekelijkse rusttijden op rij mogen, en zijn de werkdagen niet te tellen';

  @override
  String get onbBaseCountryRequired =>
      'Kies het land van het bedrijf om verder te gaan';

  @override
  String get weeklyReducedNoBase =>
      'in het land van het bedrijf — normale nodig';

  @override
  String get workDaysTitle => 'Werkdagen';

  @override
  String get workDaysHint =>
      'Werk- en rustdagen — in het land van het bedrijf en in het buitenland';

  @override
  String workDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'werkdagen',
      one: 'werkdag',
    );
    return '$_temp0';
  }

  @override
  String get workDaysWorking => 'Werkdag';

  @override
  String get workDaysWeekendsAbroad => 'Rustdagen in het buitenland';

  @override
  String get workDaysWeekendsAbroadHint =>
      'Geen werk, minstens een deel van de dag in het buitenland';

  @override
  String get workDaysWeekendAbroad => 'Rustdag in het buitenland';

  @override
  String get workDaysWeekendsHome => 'Rustdagen in het land van het bedrijf';

  @override
  String get workDaysWeekendsHomeHint =>
      'Geen werk, de hele dag in het land van het bedrijf';

  @override
  String get workDaysWeekendHome => 'Rustdag in het land van het bedrijf';

  @override
  String get workDaysNoData => 'Geen gegevens';

  @override
  String get workDaysPrevMonth => 'Vorige maand';

  @override
  String get workDaysNextMonth => 'Volgende maand';

  @override
  String get workDaysNoBase =>
      'Kies het land van het bedrijf: zonder dat zijn de dagen niet te tellen.';

  @override
  String get workDaysRule =>
      'Een werkdag heeft rijden of ander werk, in het buitenland ook beschikbaarheid. De overige dagen zijn rustdagen. De landen komen uit de diensten op het startscherm. Werkdagen zijn gevuld, grijs betekent geen gegevens.';

  @override
  String get violationsTitle => 'Overtredingen';

  @override
  String get violationsHint => 'De laatste 56 dagen, met uw toelichtingen';

  @override
  String violationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'overtredingen in 56 dagen',
      one: 'overtreding in 56 dagen',
    );
    return '$_temp0';
  }

  @override
  String get violationsPeriod => 'Controleperiode';

  @override
  String get violationsUnexplained => 'Zonder toelichting';

  @override
  String get violationsEmpty => 'Geen overtredingen in 56 dagen';

  @override
  String get violationsEmptyText =>
      'Overtredingen uit het logboek verschijnen hier vanzelf.';

  @override
  String get violationsRule =>
      'Bij een wegcontrole worden de registraties van 56 dagen bekeken — zo lang blijft een overtreding in de lijst. Voeg een toelichting toe zolang u de reden nog weet: file, geen parkeerplaats, vertraging bij het laden. Dit is een geheugensteun voor uzelf: de inspecteur controleert de tachograaf, en officieel wordt de reden met de hand op een afdruk geschreven.';

  @override
  String violationsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Nog $days dagen in de controleperiode',
      one: 'Nog $days dag in de controleperiode',
    );
    return '$_temp0';
  }

  @override
  String get violationsActive => 'nu';

  @override
  String violationsOver(String time) {
    return 'Overschrijding $time';
  }

  @override
  String violationsLate(String time) {
    return 'Vertraging $time';
  }

  @override
  String violationsShort(String time) {
    return 'Te weinig rust: $time';
  }

  @override
  String get violationsNoNote => 'zonder toelichting';

  @override
  String get violationsNoteAdd => 'Toelichting toevoegen';

  @override
  String get violationsNoteTitle => 'Toelichting bij de overtreding';

  @override
  String get violationsNoteHint => 'Bijvoorbeeld: file, geen parkeerplaats';

  @override
  String get violationsNote => 'Toelichting';

  @override
  String get tachoTitle => 'Tachograaf via Bluetooth';

  @override
  String get tachoHint =>
      'Bèta: activiteit en tijden rechtstreeks van de tachograaf';

  @override
  String get tachoBeta => 'Bèta · alleen lezen';

  @override
  String get tachoLead =>
      'De app leest activiteit en tijden van een Smart 2-tachograaf (VDO DTCO 4.1a of nieuwer). Hij slaat niets op en verandert niets in de tachograaf.';

  @override
  String get tachoStepCard => 'Steek de bestuurderskaart in de tachograaf.';

  @override
  String get tachoStepConsent =>
      'Sta in het menu van de tachograaf het delen van ITS-gegevens toe: zonder dat blijft Bluetooth van de tachograaf uit.';

  @override
  String get tachoStepPair =>
      'Open op de tachograaf Bluetooth → koppelen. Kies daarna in de Bluetooth-instellingen van de telefoon de tachograaf en bevestig dezelfde 6 cijfers op de telefoon en de tachograaf.';

  @override
  String get tachoFind => 'Tachograaf zoeken';

  @override
  String get tachoSearching => 'Zoeken naar een tachograaf in de buurt…';

  @override
  String get tachoSearchHint =>
      'Staat de tachograaf niet in de lijst? Open het Bluetooth-menu op de tachograaf en start het verbinden.';

  @override
  String get tachoShowAll => 'Alle Bluetooth-apparaten';

  @override
  String get tachoUnnamed => 'Zonder naam';

  @override
  String get tachoStop => 'Stoppen';

  @override
  String tachoConnecting(String name) {
    return 'Verbinden met $name…';
  }

  @override
  String get tachoPairHint =>
      'Zie je 6 cijfers? Controleer of ze op de telefoon en de tachograaf gelijk zijn en bevestig op beide.';

  @override
  String get tachoWaiting => 'Wachten op gegevens van de tachograaf…';

  @override
  String get tachoNoConsent =>
      'De tachograaf deelt de gegevens van de bestuurder niet. Zet het delen van gegevens (ITS) aan in het menu.';

  @override
  String get tachoNoDriverData =>
      'De tachograaf heeft de gegevens van de bestuurder nog niet gestuurd.';

  @override
  String get tachoMoving => 'rijdt';

  @override
  String get tachoStanding => 'staat stil';

  @override
  String get tachoModeUnknown => 'Activiteit onbekend';

  @override
  String get tachoCoDriver => 'Tweede bestuurder';

  @override
  String get tachoCurrentActivity => 'Activiteit duurt';

  @override
  String get tachoLeftSection => 'Resterend';

  @override
  String get tachoUntilDailyRest => 'Tot de dagelijkse rust';

  @override
  String get tachoUntilWeeklyRest => 'Tot de wekelijkse rust';

  @override
  String get tachoShiftLeft => 'Rijtijd in deze dienst';

  @override
  String get tachoWeekLeft => 'Rijtijd deze week';

  @override
  String get tachoNote =>
      'De cijfers komen van de tachograaf en worden om de paar seconden bijgewerkt. Zolang er verbinding is, volgt de activiteit in het TachoGo-logboek de tachograaf.';

  @override
  String get tachoDisconnect => 'Verbinding verbreken';

  @override
  String get tachoNoPermission =>
      'Sta toegang tot apparaten in de buurt toe: zonder kan de telefoon de tachograaf niet vinden.';

  @override
  String get tachoAllow => 'Toestaan';

  @override
  String get tachoBluetoothOff => 'Bluetooth staat uit op de telefoon.';

  @override
  String get tachoTurnOn => 'Bluetooth aanzetten';

  @override
  String get tachoLocationOff =>
      'Op deze telefoon werkt zoeken via Bluetooth alleen met locatie aan.';

  @override
  String get tachoUnsupported =>
      'Deze telefoon ondersteunt geen Bluetooth LE: verbinden met de tachograaf lukt niet.';

  @override
  String get tachoRetry => 'Opnieuw proberen';

  @override
  String get tachoFailScan => 'Het zoeken is niet gestart.';

  @override
  String get tachoFailUnsupported => 'Dit apparaat wordt niet ondersteund.';

  @override
  String get tachoFailLost => 'De verbinding met de tachograaf is verbroken.';

  @override
  String get tachoLogTitle => 'Uitwisselingslog · ontwikkelaarsversie';

  @override
  String get tachoLogEmpty => 'Nog leeg: begin met zoeken naar de tachograaf.';

  @override
  String get tachoLogCopy => 'Log kopiëren';

  @override
  String get tachoLogCopied => 'Log gekopieerd — plak het in een bericht.';

  @override
  String get tachoFailPairing =>
      'Het koppelen is niet afgerond. Verwijder de tachograaf in de Bluetooth-instellingen van de telefoon, open op de tachograaf opnieuw Bluetooth → koppelen en kies hem op de telefoon. Probeer het niet meteen opnieuw: lukt het niet, wacht dan een paar minuten.';

  @override
  String get tachoStepConnect =>
      'Zodra het Bluetooth-symbool op het scherm van de tachograaf verschijnt, tik op de knop hieronder en kies de tachograaf.';

  @override
  String get tachoFailNotBonded =>
      'De telefoon is nog niet gekoppeld met de tachograaf. Open op de tachograaf Bluetooth → koppelen, kies daarna de tachograaf in de Bluetooth-instellingen van de telefoon en bevestig de 6 cijfers op beide. Kom dan hier terug.';

  @override
  String get tachoOpenBluetooth => 'Bluetooth-instellingen';

  @override
  String get tachoLinkTitle => 'Activiteit van de tachograaf';

  @override
  String tachoLinkHint(String name) {
    return '$name: wissel de activiteit op de tachograaf — de app volgt vanzelf.';
  }

  @override
  String get tachoCardRead => 'Kaart uitlezen';

  @override
  String get tachoCardConfirmTitle => 'Kaart uitlezen via de tachograaf?';

  @override
  String get tachoCardConfirmText =>
      'De tachograaf noteert op de kaart dat die vandaag is uitgelezen en telt de 28 dagen tot de downloadherinnering opnieuw.';

  @override
  String tachoCardReading(int kb) {
    return 'Kaart uitlezen… $kb KB';
  }

  @override
  String get tachoCardKeep =>
      'Haal de kaart er niet uit en raak de tachograaf niet aan tijdens het uitlezen.';

  @override
  String tachoCardDone(int kb) {
    return 'Kaart uitgelezen: $kb KB.';
  }

  @override
  String get tachoCardNotNow =>
      'De kaart kan alleen worden uitgelezen bij stilstand, met één bestuurderskaart in de tachograaf en niet rond 00:00 of 12:00 UTC.';

  @override
  String get tachoCardFailed =>
      'Uitlezen mislukt. De tachograaf heeft het uitlezen mogelijk al op de kaart genoteerd — probeer het later opnieuw.';

  @override
  String get tachoCardShare => 'Kaartbestand delen';

  @override
  String get tachoReconcile => 'Vergelijken met het logboek';

  @override
  String get tachoReconcileTitle => 'Vergelijking met de kaart';

  @override
  String tachoReconcileSummary(int days, int same, int diff) {
    return 'Dagen: $days · gelijk: $same · met verschillen: $diff';
  }

  @override
  String get tachoReconcileCard => 'Kaart';

  @override
  String get tachoReconcileSame => 'gelijk';

  @override
  String tachoReconcileDiff(String time) {
    return 'verschil $time';
  }

  @override
  String get tachoReconcileEmpty =>
      'Het TachoGo-logboek heeft geen regels voor de dagen op de kaart.';

  @override
  String get tachoReconcileError => 'Het kaartbestand kon niet worden gelezen.';

  @override
  String get tachoImport => 'Naar het logboek overzetten';

  @override
  String get tachoImportTitle => 'Kaartgegevens naar het logboek overzetten?';

  @override
  String tachoImportText(String holder, String from, String until) {
    return '$holder. TachoGo-regels van $from tot $until worden vervangen door de kaartgegevens. Waar de kaart de activiteit niet kent, blijven de logboekregels; waar alles leeg is, rust. De oude regels blijven bewaard en kunnen worden teruggezet.';
  }

  @override
  String tachoImportHolder(String name, String number) {
    return '$name, kaart …$number';
  }

  @override
  String get tachoImportUnknownHolder => 'Kaart zonder houdergegevens';

  @override
  String get tachoImportDone =>
      'De kaartgegevens zijn naar het logboek overgezet.';

  @override
  String get tachoImportUndo => 'Terugzetten';

  @override
  String get tachoImportUndone => 'Het logboek is teruggezet.';

  @override
  String get tachoImportForeign =>
      'Dit is de kaart van een andere bestuurder: het logboek hoort bij een andere kaart. De vergelijking kun je bekijken, overzetten niet.';

  @override
  String get tachoReconcileImportNote =>
      'De kaart gaat voor het logboek: die ziet de controleur. „Naar het logboek overzetten” vervangt de TachoGo-regels van de laatste 56 dagen door de kaartgegevens.';

  @override
  String get tachoMakerTitle => 'Jouw tachograaf';

  @override
  String get tachoSeStepConsent =>
      'Als de tachograaf vraagt of hij persoonlijke gegevens mag delen, antwoord dan ‘ja’. Heb je ‘nee’ gekozen: menu Instellingen → Toestemming bestuurder.';

  @override
  String get tachoSeStepBluetooth =>
      'Zet in het menu van de tachograaf Bluetooth aan: Instellingen → Bluetooth → Bluetooth inschakelen.';

  @override
  String get tachoSeStepPair =>
      'Kies daar ‘Nieuw apparaat koppelen’: je hebt 5 minuten om te koppelen. Kies in de Bluetooth-instellingen van de telefoon SE5000-… en bevestig het koppelen op de telefoon en op de tachograaf.';

  @override
  String get tachoSeStepConnect =>
      'Zodra de tachograaf toont dat het koppelen klaar is, tik op de knop hieronder en kies de tachograaf.';

  @override
  String get tachoSeFailNotBonded =>
      'De telefoon is nog niet gekoppeld met de tachograaf. In het menu van de tachograaf: Instellingen → Bluetooth → Nieuw apparaat koppelen, kies daarna binnen 5 minuten de tachograaf in de Bluetooth-instellingen van de telefoon. Kom dan hier terug.';

  @override
  String get tachoSeFailPairing =>
      'Het koppelen is niet gelukt. Verwijder de tachograaf in de Bluetooth-instellingen van de telefoon en de telefoon uit de apparatenlijst van de tachograaf, en koppel opnieuw. Na het wisselen van de bestuurderskaart moet je opnieuw koppelen.';

  @override
  String get tachoUnverified =>
      'Deze tachograaf is nog niet getest met TachoGo: we tonen de gegevens, maar houden het logboek er niet mee bij. Vergelijk de cijfers met het scherm van de tachograaf en meld een probleem als er iets niet klopt.';

  @override
  String get tachoSoftware => 'Softwareversie';

  @override
  String tachoUpdateNeeded(String model) {
    return 'De software van de tachograaf moet worden bijgewerkt naar $model.';
  }

  @override
  String get iosLocationUsage =>
      'TachoGo schakelt zelf naar ‘Rijden’ als het voertuig wegrijdt en naar ‘Ander werk’ na het stoppen. Coördinaten worden niet opgeslagen of verzonden — alleen de snelheid wordt gebruikt om beweging te herkennen.';

  @override
  String get iosBluetoothUsage =>
      'TachoGo maakt via Bluetooth verbinding met de tachograaf en leest de activiteit, tijden en gegevens van de bestuurderskaart uit. Aan de tachograaf wordt niets veranderd.';
}
