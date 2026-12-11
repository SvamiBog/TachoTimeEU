// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get appTitle => 'TachoGo';

  @override
  String get navHome => 'Acasă';

  @override
  String get navJournal => 'Jurnal';

  @override
  String get navSettings => 'Setări';

  @override
  String get navMore => 'Mai mult';

  @override
  String get close => 'Închide';

  @override
  String get back => 'Înapoi';

  @override
  String ofLimit(String limit) {
    return 'din $limit';
  }

  @override
  String get premiumLock => 'Disponibil în Premium';

  @override
  String hoursShort(int hours) {
    return '$hours h';
  }

  @override
  String daysShort(int days) {
    return '$days z';
  }

  @override
  String spokenHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de ore',
      few: '$count ore',
      one: '$count oră',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de minute',
      few: '$count minute',
      one: '$count minut',
    );
    return '$_temp0';
  }

  @override
  String spokenOverrun(String duration) {
    return 'depășire $duration';
  }

  @override
  String get modeDriving => 'Conducere';

  @override
  String get modeRest => 'Repaus';

  @override
  String get modeWork => 'Muncă';

  @override
  String get modeWorkFull => 'Altă muncă';

  @override
  String get modeAvailability => 'Disponibilitate';

  @override
  String get modeNone => 'Niciun mod ales';

  @override
  String modeSince(String time) {
    return 'de la $time';
  }

  @override
  String get switchFailed => 'Modul nu s-a schimbat. Încercați din nou.';

  @override
  String homeShiftSince(String date, String time) {
    return '$date · tura de la $time';
  }

  @override
  String homeNoShift(String date) {
    return '$date · tura nu a început';
  }

  @override
  String get homeLoadError =>
      'Jurnalul nu s-a putut deschide. Reporniți aplicația — dacă nu ajută, scrieți-ne din „Mai mult”.';

  @override
  String get heroUntilBreak => 'Până la pauză';

  @override
  String get heroBreak => 'Pauză';

  @override
  String get heroDailyRest => 'Repaus zilnic';

  @override
  String get heroWeeklyRest => 'Repaus săptămânal';

  @override
  String heroContinuousOf(String time, String limit) {
    return 'continuu $time din $limit';
  }

  @override
  String get heroOffDutyHint =>
      'Tura s-a încheiat. Următoarea începe cu orice mod în afară de repaus.';

  @override
  String get bannerBreakNeeded45 => 'Faceți o pauză de 45 min sau 15 + 30';

  @override
  String get bannerBreakNeeded30 => 'Faceți a doua parte a pauzei — 30 min';

  @override
  String bannerOnBreak(String time, int required) {
    return 'Pauză $time din $required min';
  }

  @override
  String bannerBreakCounted(String limit) {
    return 'Pauză efectuată — puteți conduce $limit';
  }

  @override
  String get sectionAlerts => 'Avertizări';

  @override
  String get sectionToday => 'Azi';

  @override
  String get sectionRest => 'Repaus';

  @override
  String get sectionWeek => 'Săptămâna';

  @override
  String get rowContinuous => 'Conducere continuă';

  @override
  String get chipBreakSoon => 'pauză curând';

  @override
  String get chipExceeded => 'depășit';

  @override
  String get chipLimiting => 'se termină primul';

  @override
  String get chipShiftSoon => 'final curând';

  @override
  String get chipLimitSoon => 'limită curând';

  @override
  String get chipRestSoon => 'repaus curând';

  @override
  String chipTimes(int hours, int count) {
    return '$hours h ×$count';
  }

  @override
  String limitOf(String limit) {
    return 'limită $limit';
  }

  @override
  String leftUntil(String left, String time) {
    return 'încă $left → $time';
  }

  @override
  String left(String left) {
    return 'încă $left';
  }

  @override
  String limitLeft(int hours, String left) {
    return '$hours h: încă $left';
  }

  @override
  String limitLeftUntil(int hours, String left, String time) {
    return '$hours h: încă $left → $time';
  }

  @override
  String limitUntil(int hours, String time) {
    return '$hours h → $time';
  }

  @override
  String get rowWorkday => 'Zi de lucru';

  @override
  String get workdayNoShift => 'Tura nu a început';

  @override
  String workdayElapsed(String time) {
    return 'au trecut $time';
  }

  @override
  String workdayLeftTo(int hours) {
    return 'rămân până la $hours h';
  }

  @override
  String get rowDailyDriving => 'Conducere zilnică';

  @override
  String get rowBreak => 'Pauză';

  @override
  String breakTaken(int minutes, String time) {
    return 'Luat $minutes min la $time';
  }

  @override
  String breakStillNeeded(int minutes) {
    return 'încă $minutes min';
  }

  @override
  String get breakNotTaken => 'Nicio pauză încă';

  @override
  String breakResting(String time, int required) {
    return 'Acum pauză $time din $required min';
  }

  @override
  String get rowDailyRest => 'Repaus zilnic';

  @override
  String get dailyRestCaption => '11 h complet · 9 h redus';

  @override
  String get dailyRestSplit => '3 + 9';

  @override
  String get rowWeeklyRest => 'Repaus săptămânal';

  @override
  String get weeklyRestCaption => '45 h complet · 24 h redus';

  @override
  String get chipReducedAvailable => '24 h disponibil';

  @override
  String get chipReducedUnavailable => 'doar 45 h';

  @override
  String get statusNotStarted => 'neînceput';

  @override
  String statusInProgress(String time) {
    return 'în curs $time';
  }

  @override
  String statusBy(String when) {
    return 'până la $when';
  }

  @override
  String get statusNoData => 'fără date';

  @override
  String get rowWeeklyDriving => 'Conducere săptămânală';

  @override
  String get rowFortnightDriving => 'Conducere în două săptămâni';

  @override
  String get rowWorkWeek => 'Săptămâna de lucru';

  @override
  String workWeekSince(String since) {
    return 'de la $since';
  }

  @override
  String get workWeekUnknown =>
      'Nu există date despre repausul săptămânal anterior';

  @override
  String get workWeekRestEnd => 'Sfârșitul repausului săptămânal';

  @override
  String workWeekDeadline(int hours) {
    return '$hours h — începerea repausului săptămânal';
  }

  @override
  String get workWeekOnRest =>
      'Repausul săptămânal este în curs: noua săptămână de lucru începe după el.';

  @override
  String get workWeekShifts => 'Turele săptămânii de lucru';

  @override
  String get workWeekNoShifts => 'După repausul săptămânal nu există încă ture';

  @override
  String get workWeekRule =>
      'Începeți repausul săptămânal cel târziu la 144 h (6 zile) după sfârșitul celui precedent.';

  @override
  String get cardTitle => 'Descărcarea cardului';

  @override
  String cardCaption(String last, String due) {
    return 'ultima $last · până la $due';
  }

  @override
  String get cardNever => 'Marcați ultima descărcare';

  @override
  String cardSheetLast(String date) {
    return 'Ultima descărcare: $date';
  }

  @override
  String get cardSheetNever => 'Descărcarea nu a fost marcată încă.';

  @override
  String get cardSheetRule =>
      'Cardul trebuie descărcat cel puțin o dată la 28 de zile.';

  @override
  String get cardMarkToday => 'Descărcat azi';

  @override
  String get cardMarked => 'Descărcare marcată';

  @override
  String get workdayStart => 'Începutul turei';

  @override
  String workdayRegular(int hours) {
    return '$hours h — zi obișnuită';
  }

  @override
  String workdayRegularHint(String left) {
    return 'apoi repaus complet 11 h · încă $left';
  }

  @override
  String workdayExtended(int hours) {
    return '$hours h — zi prelungită';
  }

  @override
  String workdayExtendedHint(int count) {
    return 'apoi repaus redus 9 h · rămân ×$count';
  }

  @override
  String get workdayRule =>
      'Repausul trebuie să se încheie cel târziu la 24 h după începutul turei. Îl puteți reduce la 9 h de cel mult trei ori între repausurile săptămânale.';

  @override
  String get dailyRestOngoing => 'Repaus în curs';

  @override
  String get dailyRestStartBy => 'Începeți repausul cel târziu';

  @override
  String dailyRestReducedBy(int hours, String time) {
    return 'redus $hours h — până la $time';
  }

  @override
  String get dailyRestOptions => 'Cât să vă odihniți';

  @override
  String dailyRestMilestone(int hours, String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'split': 'prima parte a repausului fracționat',
      'reduced': 'redus',
      'other': 'complet',
    });
    return '$hours h — $_temp0';
  }

  @override
  String get dailyRestReached => 'realizat';

  @override
  String dailyRestLeftCount(String left, int count) {
    return 'încă $left · rămân ×$count';
  }

  @override
  String get dailyRestNoReduced =>
      'nu mai rămân reduceri până la repausul săptămânal';

  @override
  String get dailyRestSplitHint =>
      'apoi repaus de cel puțin 9 h — în total cel puțin 12 h';

  @override
  String get dailyRestStartLatest => 'începeți cel târziu';

  @override
  String dailyRestStartLatestCount(int count) {
    return 'începeți cel târziu · rămân ×$count';
  }

  @override
  String get dailyRestInShift =>
      'Sub 9 h e o pauză în tură, de la 9 h — repaus zilnic. Ați terminat lucrul? Apăsați „Încheie ziua”.';

  @override
  String get dailyRestRule =>
      'Repaus complet — 11 h fără întrerupere. Redus — 9 h, de până la trei ori între repausurile săptămânale. Fracționat — 3 + 9 h. Repausul trebuie să se încheie cel târziu la 24 h după începutul turei.';

  @override
  String get drivingCorrect => 'Corectează conducerea pe zi';

  @override
  String get drivingUsedUp => 'folosit complet';

  @override
  String drivingExtensionsLeft(int count) {
    return 'de două ori pe săptămână · rămân ×$count';
  }

  @override
  String get drivingNoExtensions =>
      'prelungirile din această săptămână au fost folosite';

  @override
  String get drivingDailyRule =>
      'Între două repausuri zilnice — cel mult 9 h la volan, de două ori pe săptămână se poate 10 h. Săptămâna începe luni la 00:00.';

  @override
  String drivingWeekSince(String date) {
    return 'săptămâna din $date';
  }

  @override
  String drivingWeekLimit(int hours) {
    return '$hours h — pe săptămână';
  }

  @override
  String drivingFortnightLimit(int hours) {
    return '$hours h — în două săptămâni';
  }

  @override
  String drivingFortnightHint(String previous, String left) {
    return 'săptămâna trecută $previous · încă $left';
  }

  @override
  String drivingFortnightLimits(String left) {
    return 'Limita de două săptămâni se termină mai devreme: săptămâna aceasta mai puteți $left.';
  }

  @override
  String get drivingWeekShifts => 'Turele săptămânii';

  @override
  String get drivingNoShifts => 'Săptămâna aceasta nu există încă ture';

  @override
  String get drivingWeekRule =>
      'Pe săptămână puteți conduce până la 56 h, în două săptămâni consecutive — până la 90 h. Săptămâna ține de luni 00:00 până duminică 24:00.';

  @override
  String get drivingCanDrive => 'Mai puteți conduce';

  @override
  String drivingStop(String stop) {
    String _temp0 = intl.Intl.selectLogic(stop, {
      'breakDue': 'până la pauză',
      'workday': 'până la sfârșitul zilei de lucru',
      'daily': 'până la limita conducerii zilnice',
      'weekly': 'până la limita săptămânală',
      'fortnight': 'până la limita pe două săptămâni',
      'other': 'până la limită',
    });
    return '$_temp0';
  }

  @override
  String drivingStopped(String stop) {
    String _temp0 = intl.Intl.selectLogic(stop, {
      'breakDue': 'e nevoie de pauză',
      'workday': 'ziua de lucru s-a încheiat',
      'daily': 'conducerea zilnică a fost folosită',
      'weekly': 'conducerea săptămânală a fost folosită',
      'fortnight': 'conducerea pe două săptămâni a fost folosită',
      'other': 'limita a fost folosită',
    });
    return '$_temp0';
  }

  @override
  String get drivingContinuousNow => 'La volan fără pauză';

  @override
  String drivingBreakDue(String time) {
    return '$time — e nevoie de pauză';
  }

  @override
  String get drivingThisShift => 'În această tură';

  @override
  String get drivingThisWeek => 'Săptămâna aceasta';

  @override
  String get workdayEndDay => 'Încheie ziua';

  @override
  String get workdayEndDayHint =>
      'Repausul începe acum și încheie tura, chiar dacă e mai scurt de 9 h.';

  @override
  String get endDayDriving => 'Conducere pe zi';

  @override
  String get endDayDrivingHint =>
      'Cât ați condus astăzi în total? Ajunge suma.';

  @override
  String todayDate(String date) {
    return 'Azi, $date';
  }

  @override
  String infrArticle(String regulation, String article) {
    return 'UE $regulation · art. $article';
  }

  @override
  String get infrContinuousExceededTitle => 'Conducere continuă depășită';

  @override
  String infrContinuousExceededText(String limit, String time, int required) {
    return 'Conducere fără pauză peste $limit cu $time. Opriți și luați o pauză de $required min.';
  }

  @override
  String get infrBreakSoonTitle => 'Pauză curând';

  @override
  String infrBreakSoonText(String limit, String time, int required) {
    return 'Până la limita de $limit au rămas $time. Este necesară o pauză de $required min.';
  }

  @override
  String get infrDailyDriveExceededTitle => 'Conducere zilnică depășită';

  @override
  String infrDailyDriveExceededText(String limit, String time) {
    return 'Peste $limit cu $time. Începeți repausul zilnic.';
  }

  @override
  String get infrDailyDriveSoonTitle => 'Conducerea zilnică se termină';

  @override
  String infrDailyDriveSoonText(String limit, String time) {
    return 'Până la limita de $limit au rămas $time.';
  }

  @override
  String get infrExtensionInUseTitle => 'Prelungire la 10 h în curs';

  @override
  String infrExtensionInUseText(int count) {
    return 'Prelungiri rămase săptămâna aceasta: $count.';
  }

  @override
  String get infrShiftExceededTitle => 'Zi de lucru depășită';

  @override
  String infrShiftExceededText(String limit, String time) {
    return 'Tura depășește $limit cu $time. Începeți repausul zilnic.';
  }

  @override
  String get infrShiftSoonTitle => 'Ziua de lucru se termină curând';

  @override
  String infrShiftSoonText(String time) {
    return 'Începeți repausul zilnic în cel mult $time.';
  }

  @override
  String get infrWeeklyDriveExceededTitle => 'Conducere săptămânală depășită';

  @override
  String infrWeeklyDriveExceededText(String limit, String time) {
    return 'Peste $limit cu $time.';
  }

  @override
  String get infrWeeklyDriveSoonTitle => 'Conducerea săptămânală se termină';

  @override
  String infrWeeklyDriveSoonText(String limit, String time) {
    return 'Până la $limit au rămas $time.';
  }

  @override
  String get infrFortnightDriveExceededTitle =>
      'Conducere în două săptămâni depășită';

  @override
  String infrFortnightDriveExceededText(String limit, String time) {
    return 'Peste $limit cu $time.';
  }

  @override
  String get infrFortnightDriveSoonTitle =>
      'Conducerea în două săptămâni se termină';

  @override
  String infrFortnightDriveSoonText(String limit, String time) {
    return 'Până la $limit au rămas $time.';
  }

  @override
  String get infrWeeklyRestOverdueTitle => 'Repaus săptămânal întârziat';

  @override
  String infrWeeklyRestOverdueText(String time) {
    return 'De la ultimul repaus săptămânal au trecut peste 144 h — cu $time.';
  }

  @override
  String get infrWeeklyRestSoonTitle => 'Repaus săptămânal curând';

  @override
  String infrWeeklyRestSoonText(String time) {
    return 'Începeți repausul săptămânal în cel mult $time.';
  }

  @override
  String get infrWeeklyRestContinueTitle => 'Nu întrerupeți repausul';

  @override
  String infrWeeklyRestContinueText(String time) {
    return 'Termenul repausului săptămânal a trecut. Mai odihniți-vă $time ca repausul să devină săptămânal.';
  }

  @override
  String get infrCompensationSoonTitle => 'Termenul compensării se apropie';

  @override
  String infrCompensationSoonText(String time, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days de zile',
      few: '$days zile',
      one: '$days zi',
    );
    return 'Atașați $time la un repaus de cel puțin 9 h. Până la termen: $_temp0.';
  }

  @override
  String get infrCompensationOverdueTitle => 'Compensare întârziată';

  @override
  String infrCompensationOverdueText(String time, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days de zile',
      few: '$days zile',
      one: '$days zi',
    );
    return 'Compensarea de $time pentru repausul săptămânal redus nu a fost luată. Întârziere — $_temp0.';
  }

  @override
  String get infrReducedRestsExceededTitle => 'Prea multe repausuri reduse';

  @override
  String infrReducedRestsExceededText(int count) {
    return 'Repausuri reduse după cel săptămânal: $count, iar permise sunt 3.';
  }

  @override
  String get infrReducedWeeklyRestWithoutRightTitle =>
      'Repausul nu putea fi redus';

  @override
  String infrReducedWeeklyRestWithoutRightText(String time) {
    return 'Ultimul repaus săptămânal trebuia să fie complet — 45 h. Au lipsit $time.';
  }

  @override
  String get infrFullWeeklyRestRequiredTitle =>
      'E necesar repaus săptămânal complet';

  @override
  String infrFullWeeklyRestRequiredText(String time) {
    return 'Acum nu se poate reduce: odihniți-vă toate cele 45 h. Au rămas $time.';
  }

  @override
  String get infrCardOverdueTitle => 'Descărcarea cardului întârziată';

  @override
  String infrCardOverdueText(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days de zile',
      few: '$days zile',
      one: '$days zi',
    );
    return 'Termenul de 28 de zile a trecut acum $_temp0.';
  }

  @override
  String get infrCardSoonTitle => 'Descărcarea cardului curând';

  @override
  String infrCardSoonText(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days de zile',
      few: '$days zile',
      one: '$days zi',
    );
    return 'Au rămas $_temp0.';
  }

  @override
  String get ferryTitle => 'Feribot / tren';

  @override
  String get ferryHint =>
      'Repausul se poate întrerupe de cel mult două ori, în total cel mult 1 h. Cât timp feribotul merge, conducerea nu pornește singură.';

  @override
  String get ferryOn => 'feribot';

  @override
  String breakHero(String limit) {
    return 'Pauză după $limit de conducere';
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
    return '$minutes min — rămas';
  }

  @override
  String breakFirstTaken(String from, String to) {
    return 'Prima parte luată la $from–$to';
  }

  @override
  String get breakNone =>
      'Este necesară o pauză de 45 min continuu sau 15 + 30 min.';

  @override
  String get breakSplitTitle => 'Pauză împărțită 15 + 30';

  @override
  String get breakSplitText =>
      'Întâi cel puțin 15 min, apoi cel puțin 30 min — doar în această ordine. Părțile se socotesc singure.';

  @override
  String get breakStart => 'Începe pauza';

  @override
  String get breakOngoing => 'Pauză în curs';

  @override
  String get weeklyStartBy => 'Începeți cel târziu';

  @override
  String weeklyInTime(String left) {
    return 'peste $left — sfârșitul săptămânii de lucru (144 h)';
  }

  @override
  String weeklyOverdue(String time) {
    return 'întârziat cu $time';
  }

  @override
  String get weeklyOngoing => 'Repaus săptămânal în curs';

  @override
  String get weeklyUnknown =>
      'Nu există date despre repausul săptămânal anterior. Termenul apare după un repaus de cel puțin 24 h.';

  @override
  String get weeklyNext => 'Următorul repaus';

  @override
  String get weeklyFull => 'Complet';

  @override
  String get weeklyFullHint => 'nu în cabină';

  @override
  String get weeklyReduced => 'Redus';

  @override
  String get weeklyReducedYes => 'disponibil · cu compensare';

  @override
  String get weeklyReducedNo => 'indisponibil — e necesar complet';

  @override
  String get weeklyHistory => 'Istoric';

  @override
  String weeklyPrevious(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'full': 'complet',
      'reduced': 'redus',
      'other': 'insuficient',
    });
    return 'Anterior · $_temp0';
  }

  @override
  String get weeklyNow => 'acum';

  @override
  String get weeklyCompensation => 'Datorie de compensare';

  @override
  String get weeklyCompensationNone => 'nu';

  @override
  String weeklyCompensationValue(String time, String date) {
    return '$time până la $date';
  }

  @override
  String weeklyCompensationFor(String date) {
    return 'pentru repausul din $date';
  }

  @override
  String weeklyTwoReducedNote(String debt, String total) {
    return 'Două reduse consecutive — o singură datorie de $debt. Se ia întreagă, imediat înaintea următorului repaus săptămânal: împreună, $total de repaus fără întrerupere.';
  }

  @override
  String weeklyCompensationForTwo(String first, String second) {
    return 'pentru repausurile din $first și $second';
  }

  @override
  String compensationTogetherWith(String date) {
    return 'împreună cu repausul din $date';
  }

  @override
  String get weeklyMobilityOn =>
      'Pachetul de mobilitate: în cursele internaționale puteți lua două repausuri săptămânale reduse consecutive, dacă ambele sunt în afara țării firmei. Compensarea se ia până la sfârșitul celei de-a treia săptămâni.';

  @override
  String get weeklyMobilityOff =>
      'Compensarea pentru repausul săptămânal redus se atașează la un repaus de cel puțin 9 h până la sfârșitul celei de-a treia săptămâni.';

  @override
  String get weeklyStartRest => 'Începe repausul';

  @override
  String get countryTitle => 'Alegerea țării';

  @override
  String countryChip(String start, String end) {
    return 'Țara de început $start, de final $end. Modifică';
  }

  @override
  String countryChipNoEnd(String start) {
    return 'Țara de început $start, de final nealeasă. Modifică';
  }

  @override
  String get countryChipNone => 'Țara turei nu este aleasă. Alege';

  @override
  String countryStartTab(String code) {
    return 'Început · $code';
  }

  @override
  String countryEndTab(String code) {
    return 'Final · $code';
  }

  @override
  String get countryNextShift => 'Țara turei următoare';

  @override
  String get countrySearch => 'Țară sau cod';

  @override
  String get countryFrequent => 'Folosite des';

  @override
  String get countryClearEnd => 'Nu indica';

  @override
  String get countryNotFound => 'Nu s-a găsit nimic';

  @override
  String get countryFooter =>
      'Țara de început și de final a turei o introduce șoferul în tahograf.';

  @override
  String countryName(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'A': 'Austria',
      'AL': 'Albania',
      'AND': 'Andorra',
      'ARM': 'Armenia',
      'AZ': 'Azerbaidjan',
      'B': 'Belgia',
      'BG': 'Bulgaria',
      'BIH': 'Bosnia și Herțegovina',
      'BY': 'Belarus',
      'CH': 'Elveția',
      'CY': 'Cipru',
      'CZ': 'Cehia',
      'D': 'Germania',
      'DK': 'Danemarca',
      'E': 'Spania',
      'EST': 'Estonia',
      'F': 'Franța',
      'FIN': 'Finlanda',
      'FL': 'Liechtenstein',
      'GE': 'Georgia',
      'GR': 'Grecia',
      'H': 'Ungaria',
      'HR': 'Croația',
      'I': 'Italia',
      'IRL': 'Irlanda',
      'IS': 'Islanda',
      'KZ': 'Kazahstan',
      'L': 'Luxemburg',
      'LT': 'Lituania',
      'LV': 'Letonia',
      'M': 'Malta',
      'MC': 'Monaco',
      'MD': 'Moldova',
      'MK': 'Macedonia de Nord',
      'MNE': 'Muntenegru',
      'N': 'Norvegia',
      'NL': 'Țările de Jos',
      'P': 'Portugalia',
      'PL': 'Polonia',
      'RO': 'România',
      'RSM': 'San Marino',
      'RUS': 'Rusia',
      'S': 'Suedia',
      'SK': 'Slovacia',
      'SLO': 'Slovenia',
      'SRB': 'Serbia',
      'TJ': 'Tadjikistan',
      'TM': 'Turkmenistan',
      'TR': 'Turcia',
      'UA': 'Ucraina',
      'UK': 'Regatul Unit',
      'UZ': 'Uzbekistan',
      'V': 'Vatican',
      'other': '$code',
    });
    return '$_temp0';
  }

  @override
  String get journalExport => 'Export raport';

  @override
  String get journalCurrent => 'curentă';

  @override
  String get journalDriving => 'Conducere';

  @override
  String get journalFortnight => 'În 2 săpt.';

  @override
  String journalOf(int limit) {
    return 'din $limit';
  }

  @override
  String get journalCollapsedDriving => 'conducere';

  @override
  String journalWeekSpoken(String range, String driving, String fortnight) {
    return 'Săptămâna $range. Conducere $driving din 56 h, în două săptămâni $fortnight din 90 h';
  }

  @override
  String get journalShift => 'Tura';

  @override
  String get journalWeeklyShort => 'săpt.';

  @override
  String get journalOngoing => 'în curs';

  @override
  String get journalManual => 'manual';

  @override
  String get journalAddShift => 'Tură';

  @override
  String get journalAddShiftSpoken => 'Adaugă o tură';

  @override
  String get journalEmpty =>
      'Încă nu există ture. Schimbați modul pe ecranul principal sau adăugați o tură manual.';

  @override
  String restStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'full': 'complet',
      'reduced': 'redus',
      'other': 'insuficient',
    });
    return '$_temp0';
  }

  @override
  String journalWeeklyRest(String status) {
    return 'Repaus săptămânal · $status';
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
    return '$date, $route, $time. Conducere $driving, tura $span, repaus $rest';
  }

  @override
  String get journalRestNone => 'nu';

  @override
  String get journalRestWeekly => 'săptămânal';

  @override
  String get journalLoadError =>
      'Jurnalul nu s-a putut deschide. Reporniți aplicația — dacă nu ajută, scrieți-ne din „Mai mult”.';

  @override
  String get dayTitle => 'Tura';

  @override
  String get daySummary => 'Total';

  @override
  String get dayBreaks => 'Pauze';

  @override
  String get dayContinuousAtEnd => 'Continuu la sfârșitul turei';

  @override
  String get dayRestAfter => 'Repaus după tură';

  @override
  String dayRestKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'daily': 'Zilnic',
      'weekly': 'Săptămânal',
      'other': 'Neînceput',
    });
    return '$_temp0';
  }

  @override
  String get daySplitRest => 'împărțit 3 + 9';

  @override
  String get dayNotes => 'Note';

  @override
  String get dayEdit => 'Editează tura';

  @override
  String get dayNotFound => 'Tura nu mai este în jurnal.';

  @override
  String dayRestUntil(String time) {
    return 'până la $time';
  }

  @override
  String get dayHoursTitle => 'Pe ore';

  @override
  String dayHoursSpoken(String start, String end) {
    return 'Diagrama turei pe ore, de la $start până la $end';
  }

  @override
  String get dayHoursFromCard => 'De pe cardul conducătorului auto';

  @override
  String get dayProblemsTitle => 'Încălcări în tură';

  @override
  String get dayProblemsNone => 'Nicio încălcare';

  @override
  String get dayProblemsError => 'Încălcările nu s-au putut calcula.';

  @override
  String dayProblemSince(String time) {
    return 'de la $time';
  }

  @override
  String get dayRecords => 'Toate înregistrările';

  @override
  String get save => 'Salvează';

  @override
  String get cancel => 'Anulează';

  @override
  String get done => 'Gata';

  @override
  String get delete => 'Șterge';

  @override
  String get unitHours => 'h';

  @override
  String get unitMinutes => 'min';

  @override
  String get pickerHours => 'Ore';

  @override
  String get pickerMinutes => 'Minute';

  @override
  String get pickerTime => 'Ora';

  @override
  String get pickerPrevMonth => 'Luna anterioară';

  @override
  String get pickerNextMonth => 'Luna următoare';

  @override
  String pickerRange(String min, String max) {
    return 'Se poate de la $min la $max';
  }

  @override
  String get shiftNewTitle => 'Tură nouă';

  @override
  String get shiftSection => 'Tura';

  @override
  String get shiftStart => 'Început';

  @override
  String get shiftEnd => 'Sfârșit';

  @override
  String get shiftOnRoad => 'pe drum';

  @override
  String get shiftChoose => 'Alege';

  @override
  String get shiftNowOngoing => 'Acum (în curs)';

  @override
  String get shiftDuration => 'Durată';

  @override
  String get shiftNowSuffix => 'acum';

  @override
  String shiftCountrySpoken(String side, String code) {
    return '$side: țara $code. Modifică';
  }

  @override
  String shiftDateSpoken(String side, String date, String time) {
    return '$side: $date, $time. Modifică';
  }

  @override
  String get shiftDriving => 'Conducere';

  @override
  String get shiftPerDay => 'Pe zi';

  @override
  String get shiftLiveContinuous => 'se calculează după pauze';

  @override
  String get shiftDrivingAfterRest => 'întâi alegeți repausul de după tură';

  @override
  String get shiftRestNone => 'Neînceput';

  @override
  String get shiftRestDaily => 'Zilnic';

  @override
  String get shiftRestWeekly => 'Săptămânal';

  @override
  String get shiftSplit => 'Repaus împărțit 3 + 9';

  @override
  String get shiftSplitHint => 'Întâi 3 h, apoi 9 h';

  @override
  String shiftRestUntilNext(String when) {
    return 'Până la începutul turei: $when';
  }

  @override
  String get shiftRestAutoHint => 'Durează până la începutul turei următoare';

  @override
  String get shiftRestCountsWeekly =>
      'De la 24 h repausul se consideră săptămânal';

  @override
  String get shiftNotesHint => 'De exemplu: feribot, așteptare la încărcare';

  @override
  String get shiftDelete => 'Șterge tura';

  @override
  String get shiftDeleteTitle => 'Ștergeți tura?';

  @override
  String get shiftDeleteManual => 'Tura va fi ștearsă din jurnal.';

  @override
  String get shiftDeleteRecorded =>
      'Toate modurile acestei ture se șterg. Nu mai pot fi recuperate.';

  @override
  String get shiftErrStartCountry => 'Alegeți țara de început a turei';

  @override
  String get shiftErrEndCountry => 'Indicați țara de final a turei';

  @override
  String get shiftErrEndBeforeStart => 'Sfârșitul turei e înaintea începutului';

  @override
  String get shiftErrFuture => 'Ora turei nu poate fi în viitor';

  @override
  String get shiftErrTooLong => 'Tura depășește 30 h — verificați datele';

  @override
  String get shiftErrDrivingTooLong => 'Conducerea depășește durata turei';

  @override
  String get shiftErrContinuous =>
      'Conducerea continuă depășește pe cea zilnică';

  @override
  String shiftErrOverlap(String range) {
    return 'Se suprapune cu tura $range';
  }

  @override
  String get shiftErrNotLast =>
      'După această tură există deja altele — alegeți repausul de după ea';

  @override
  String get shiftSaveFailed => 'Nu s-a putut salva. Încercați din nou.';

  @override
  String get shiftSavedViolations => 'Tura a fost salvată. Există încălcări';

  @override
  String get shiftSavedViolationsText =>
      'Verificați ora. Dacă totul a fost așa, încălcările vor apărea în jurnal și în raport.';

  @override
  String get gotIt => 'Am înțeles';

  @override
  String get shiftLiveHint =>
      'Tura este formată din moduri. Schimbați începutul, sfârșitul sau conducerea — modurile se vor muta.';

  @override
  String get shiftConvertHint =>
      'Ați schimbat ora, conducerea sau repausul — tura se salvează ca totaluri, fără moduri pe ore.';

  @override
  String get shiftLiveConvertHint =>
      'Conducerea e introdusă ca total — tura se salvează fără moduri pe ore. Repausul de după ea continuă.';

  @override
  String shiftEndNowHint(String time) {
    return 'Tura se încheie la $time, apoi urmează repausul.';
  }

  @override
  String get shiftResumeHint =>
      'Repausul de după tură se șterge, iar tura continuă.';

  @override
  String shiftOngoingHint(String time, String mode) {
    return 'Tura devine curentă de la $time, modul „$mode”. Dacă acum e altul, schimbați-l pe ecranul principal.';
  }

  @override
  String get shiftUnsavedTitle => 'Salvați modificările?';

  @override
  String get shiftUnsavedText => 'Fără salvare, modificările se pierd.';

  @override
  String get shiftDiscard => 'Nu salva';

  @override
  String get shiftDateTimeTitle => 'Data și ora turei';

  @override
  String driveEditSubtitle(String date) {
    return 'Corecție · $date';
  }

  @override
  String get driveEditComputed => 'Calculat din moduri';

  @override
  String driveEditDiff(String diff) {
    return '$diff față de calcul.';
  }

  @override
  String get driveEditNoChange => 'Ora fără modificări.';

  @override
  String get driveEditHint =>
      'Ați schimbat modul la momentul greșit? Corectați aici — limitele se recalculează.';

  @override
  String get driveEditNoDrive =>
      'În această tură nu s-a condus încă — nu e nimic de corectat.';

  @override
  String get breakCorrection => 'Corecție';

  @override
  String get breakCurrentDuration => 'Pauza curentă';

  @override
  String get breakLastDuration => 'Ultima pauză';

  @override
  String get breakNoBreak =>
      'În această tură nu a fost încă nicio pauză — nu e nimic de corectat.';

  @override
  String get breakEditHint =>
      'Diferența o preia modul vecin, limitele se recalculează.';

  @override
  String get workdayChangeStart => 'Modifică începutul turei';

  @override
  String get weeklyAddManually => 'Indică manual';

  @override
  String get exportPeriod => 'Perioada';

  @override
  String get exportWeek => 'Săptămâna aceasta';

  @override
  String get exportTwoWeeks => '2 săptămâni';

  @override
  String get exportDays28 => '28 de zile';

  @override
  String get exportDays56 => '56 de zile';

  @override
  String get exportCustom => 'Perioadă proprie';

  @override
  String get exportFrom => 'De la';

  @override
  String get exportTo => 'Până la';

  @override
  String exportFromDay(String date) {
    return 'De la $date';
  }

  @override
  String exportToDay(String date) {
    return 'Până la $date';
  }

  @override
  String get exportFormat => 'Format';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportCsv => 'CSV · tabel';

  @override
  String get exportPdfHint =>
      'Raportul nu înlocuiește datele din tahograf și de pe cardul conducătorului auto.';

  @override
  String get exportCsvHint =>
      'Înregistrările de moduri pe rânduri, ora în UTC — pentru Excel și programe de evidență.';

  @override
  String get exportLanguage => 'Limba raportului';

  @override
  String get exportNotes => 'Țări și note';

  @override
  String get exportCreate => 'Creează raportul';

  @override
  String exportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de ture',
      few: '$count ture',
      one: '$count tură',
    );
    return '$_temp0 în raport';
  }

  @override
  String get exportEmpty => 'Nu există ture în perioada aleasă.';

  @override
  String get exportFailed => 'Raportul nu s-a putut crea. Încercați din nou.';

  @override
  String exportRangeSpoken(String from, String to) {
    return 'Perioada de la $from până la $to';
  }

  @override
  String get reportTitle => 'Raport privind timpul de conducere și de repaus';

  @override
  String get reportSubtitle => 'Regulamentul (CE) nr. 561/2006 și Acordul AETR';

  @override
  String get reportDriver => 'Conducător auto';

  @override
  String get reportCard => 'Card conducător auto';

  @override
  String get reportVehicle => 'Nr. înmatriculare';

  @override
  String get reportCompany => 'Transportator';

  @override
  String get reportPeriod => 'Perioada';

  @override
  String get reportGenerated => 'Generat';

  @override
  String reportTimezone(String zone) {
    return 'Ora — după fusul orar al telefonului ($zone). Zilele și săptămânile raportului — după UTC, săptămâna de luni 00:00, ca pe tahograf.';
  }

  @override
  String get reportDate => 'Data';

  @override
  String get reportStart => 'Început';

  @override
  String get reportEnd => 'Sfârșit';

  @override
  String get reportCountries => 'Țări';

  @override
  String get reportDriving => 'Cond.';

  @override
  String get reportWork => 'Muncă';

  @override
  String get reportAvailability => 'Disp.';

  @override
  String get reportBreaks => 'Pauze';

  @override
  String get reportSpan => 'Tura';

  @override
  String get reportRestAfter => 'Repaus după';

  @override
  String get reportNotes => 'Note';

  @override
  String reportWeek(String range) {
    return 'Săptămâna $range';
  }

  @override
  String reportWeekTotal(String driving, String fortnight) {
    return 'Total: conducere $driving din 56 h · în 2 săptămâni $fortnight din 90 h';
  }

  @override
  String get reportViolations => 'Încălcări';

  @override
  String get reportNoViolations => 'Conform jurnalului nu există încălcări.';

  @override
  String reportViolationDrive(String date, String time) {
    return '$date: conducere zilnică $time — peste 10 h';
  }

  @override
  String reportViolationSpan(String date, String time, int limit) {
    return '$date: zi de lucru $time — peste $limit h';
  }

  @override
  String reportViolationRest(String date, String time) {
    return '$date: repaus după tură $time — insuficient';
  }

  @override
  String reportViolationDayDrive(String date, String time, int parts) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$parts de ture',
      few: '$parts ture',
      one: '$parts tură',
    );
    return '$date: conducere zilnică $time în $_temp0 — peste 10 h';
  }

  @override
  String reportViolationDaySpan(
    String date,
    String time,
    int limit,
    String rest,
  ) {
    return '$date: zi de lucru $time — peste $limit h. Repaus între ture $rest, dar e nevoie de cel puțin 9 h';
  }

  @override
  String reportViolationWeek(String range, String time) {
    return 'Săptămâna $range: conducere $time — peste 56 h';
  }

  @override
  String reportViolationFortnight(String range, String time) {
    return 'Săptămâna $range: în două săptămâni $time — peste 90 h';
  }

  @override
  String get reportMarks => 'Marcaje';

  @override
  String get reportMarkWarn =>
      '! — conducere prelungită la 10 h, zi de lucru peste 13 h sau repaus redus';

  @override
  String get reportMarkBad => '!! — încălcare';

  @override
  String get reportMarkManual => '* — tură introdusă manual prin totaluri';

  @override
  String get reportDisclaimer =>
      'Raportul este întocmit după înregistrările șoferului în aplicația TachoGo. Nu este o înregistrare oficială: nu înlocuiește datele din tahograf și de pe cardul conducătorului auto.';

  @override
  String get reportSignature => 'Semnătura conducătorului auto';

  @override
  String reportPage(int page, int pages) {
    return 'Pag. $page din $pages';
  }

  @override
  String get openSystemSettings => 'Deschide setările';

  @override
  String get settingsGeneral => 'General';

  @override
  String get settingsLanguage => 'Limba';

  @override
  String get settingsLanguageSystem => 'Ca în telefon';

  @override
  String get settingsTheme => 'Aspect';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Luminos';

  @override
  String get themeDark => 'Întunecat';

  @override
  String get settingsRules => 'Reguli';

  @override
  String get settingsTachograph => 'Tahograful din vehicul';

  @override
  String get tachographDigital => 'Digital';

  @override
  String get tachographAnalog => 'Analogic';

  @override
  String get settingsMobility => 'Pachetul de mobilitate';

  @override
  String get settingsMobilityHint =>
      'Două repausuri săptămânale reduse consecutive în transportul internațional';

  @override
  String get settingsCrew => 'Echipaj de doi șoferi';

  @override
  String get settingsCrewHint =>
      'Repaus zilnic de 9 h în 30 h de la începutul turei';

  @override
  String get settingsNotifications => 'Notificări';

  @override
  String get settingsWarnLead => 'Avertizare despre limite';

  @override
  String get settingsWarnLeadHint => 'Pauză, sfârșitul zilei, conducere';

  @override
  String get settingsWarnLeadGroup => 'Avertizează din timp';

  @override
  String leadMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String leadHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours de ore',
      few: '$hours ore',
      one: '$hours oră',
    );
    return '$_temp0';
  }

  @override
  String get notifyBreak => 'Pauză';

  @override
  String get notifyShiftEnd => 'Sfârșitul zilei de lucru';

  @override
  String get notifyShiftEndHint => 'Repaus zilnic și săptămânal';

  @override
  String get notifyDriving => 'Limita de conducere';

  @override
  String get notifyCard => 'Descărcarea cardului';

  @override
  String get notifyCardHint => 'La fiecare 28 de zile';

  @override
  String get notifyCardLead => 'Avertizează înainte cu';

  @override
  String get notifyCardLeadGroup =>
      'Avertizează despre descărcarea cardului înainte cu';

  @override
  String leadDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days de zile',
      few: '$days zile',
      one: '$days zi',
    );
    return '$_temp0';
  }

  @override
  String get notifyAllow => 'Permite notificările';

  @override
  String get notifyDenied =>
      'Notificările sunt dezactivate în setările telefonului';

  @override
  String get notifyAllowed => 'Notificări permise';

  @override
  String get notifyChannelLimits => 'Limite și încălcări';

  @override
  String get notifyChannelLimitsHint =>
      'Pauză, sfârșitul zilei de lucru, conducere, repaus săptămânal, card';

  @override
  String get notifyChannelRest => 'Repaus efectuat';

  @override
  String get notifyChannelRestHint =>
      'Pauză efectuată, repaus zilnic și săptămânal efectuat';

  @override
  String get notifyBreakTakenTitle => 'Pauză efectuată';

  @override
  String notifyBreakTakenText(int required, String time) {
    return '$required min efectuate — mai puteți conduce $time.';
  }

  @override
  String get notifyDailyRestTakenTitle => 'Repaus zilnic efectuat';

  @override
  String notifyDailyRestTakenText(String limit) {
    return 'Repaus complet $limit — puteți începe tura.';
  }

  @override
  String get notifyWeeklyRestTakenTitle => 'Repaus săptămânal efectuat';

  @override
  String notifyWeeklyRestTakenText(String limit) {
    return 'Repaus complet $limit — puteți începe o nouă săptămână de lucru.';
  }

  @override
  String get serviceChannel => 'Detectarea automată a conducerii';

  @override
  String get serviceChannelHint =>
      'Modul curent și cronometrele, cât timp funcționează detectarea';

  @override
  String get serviceStarted => 'Detectarea automată a conducerii este activă';

  @override
  String serviceModeTitle(String mode, String time) {
    return '$mode · $time';
  }

  @override
  String get serviceTeamTitle => 'Vehiculul merge';

  @override
  String serviceTeamText(String time) {
    return 'Sunteți la volan? Conducere de la $time';
  }

  @override
  String get serviceSuggestTitle => 'Se pare că mergeți';

  @override
  String serviceSuggestText(String time) {
    return 'Porniți conducerea de la $time? Repausul se întrerupe';
  }

  @override
  String serviceDriving(String untilBreak, String dayLeft) {
    return 'Până la pauză $untilBreak · azi au rămas $dayLeft';
  }

  @override
  String serviceDrivingOver(String time) {
    return 'Este necesară o pauză: depășire $time';
  }

  @override
  String serviceBreakLeft(String time) {
    return 'Până la pauza completă $time';
  }

  @override
  String serviceBreakDone(String time) {
    return 'Pauză efectuată, puteți conduce $time';
  }

  @override
  String serviceWorkday(String time, String limit) {
    return 'Zi de lucru $time din $limit';
  }

  @override
  String serviceRestLeft(String limit, String time) {
    return 'Până la repausul complet de $limit: $time';
  }

  @override
  String get serviceDailyRestDone => 'Repaus zilnic complet efectuat';

  @override
  String get serviceWeeklyRestDone => 'Repaus săptămânal complet efectuat';

  @override
  String get serviceNotStartedText =>
      'Conducerea pornește singură când vehiculul pleacă';

  @override
  String get serviceNoModeText => 'Deschideți TachoGo și alegeți modul';

  @override
  String get autoTitle => 'Detectarea automată a conducerii';

  @override
  String get autoSwitch => 'Detectează conducerea prin GPS';

  @override
  String get autoSwitchHint =>
      'Ați pornit — conducere, v-ați oprit — altă muncă. E nevoie doar de viteză: coordonatele nu se salvează.';

  @override
  String get autoAfterStop => 'După oprire';

  @override
  String get autoAfterStopHint => 'După 3 minute de staționare';

  @override
  String get autoStartFromRest => 'Conducere imediat după repaus';

  @override
  String get autoStartFromRestHint =>
      'Altfel întrebăm mai întâi: poate mergeți ca pasager';

  @override
  String get autoBattery => 'Economisirea bateriei';

  @override
  String get autoBatteryLimited =>
      'Poate opri detectarea. Scoateți TachoGo din lista de economisire';

  @override
  String get autoBatteryOk => 'Nu împiedică funcționarea în fundal';

  @override
  String get autoAutostart => 'Pornire automată și funcționare în fundal';

  @override
  String get autoAutostartHint =>
      'Xiaomi, Huawei, Honor, Oppo, Vivo, Samsung: permiteți, altfel telefonul oprește detectarea';

  @override
  String get autoBlockedService =>
      'Localizarea este dezactivată în telefon. Activați-o pentru a detecta conducerea.';

  @override
  String get autoBlockedDenied =>
      'Fără acces la localizare conducerea nu poate fi detectată. E nevoie doar de viteză — coordonatele nu se salvează.';

  @override
  String get autoBlockedForever =>
      'Accesul la localizare este blocat. Permiteți-l în setările telefonului: Localizare → „În timp ce folosiți aplicația”.';

  @override
  String get autoNoAccess =>
      'Fără acces la localizare — detectarea nu funcționează. Permiteți-l în setările telefonului.';

  @override
  String get autoEnable => 'Activează detectarea';

  @override
  String get autoEnabled => 'Detectarea este activă';

  @override
  String get settingsData => 'Date';

  @override
  String get settingsExport => 'Export raport';

  @override
  String get settingsExportFormats => 'PDF · CSV';

  @override
  String get settingsAnalytics => 'Statistici anonime';

  @override
  String get settingsAnalyticsHint =>
      'Ce ecrane deschid șoferii — pentru a îmbunătăți aplicația. Fără coordonate, nume și numere de card.';

  @override
  String get settingsClear => 'Șterge toate datele';

  @override
  String get clearTitle => 'Ștergeți toate datele?';

  @override
  String get clearText =>
      'Se șterg jurnalul de moduri, turele, țările, notele și descărcările cardului. Nu mai pot fi recuperate. Setările rămân.';

  @override
  String get clearConfirm => 'Șterge';

  @override
  String get clearDone => 'Datele au fost șterse';

  @override
  String onbStep(int step, int count) {
    return 'Pasul $step din $count';
  }

  @override
  String get onbWelcomeTitle => 'Știți cât mai puteți conduce';

  @override
  String get onbWelcomeText =>
      'Calculăm conducerea, pauzele și repausul după regulile UE și AETR și avertizăm din timp despre limite.';

  @override
  String get onbStart => 'Începe';

  @override
  String get onbNext => 'Înainte';

  @override
  String get onbDone => 'Gata';

  @override
  String get onbModesTitle => 'Patru moduri — ca pe tahograf';

  @override
  String get onbModesText =>
      'Schimbați modul cu butoanele de pe ecranul principal. Cronometrele merg singure — chiar și când aplicația e închisă.';

  @override
  String get onbModeDriving => 'Vehiculul merge, sunteți la volan.';

  @override
  String get onbModeWork => 'Încărcare, verificarea vehiculului, documente.';

  @override
  String get onbModeAvailability =>
      'Așteptare: coadă la încărcare, frontieră, al doilea șofer la volan.';

  @override
  String get onbModeRest =>
      'Pauze și repaus. La sfârșitul turei — „Încheie ziua”.';

  @override
  String get onbSetupTitle => 'Câteva setări';

  @override
  String get onbSetupText => 'Le puteți schimba mai târziu în setări.';

  @override
  String get onbMobilityHint => 'Activați dacă faceți curse internaționale';

  @override
  String onbNotifyText(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes de minute',
      few: '$minutes minute',
      one: '$minutes minut',
    );
    return 'Vă avertizăm cu $_temp0 înainte de pauză și de sfârșitul zilei de lucru — chiar și când aplicația e închisă.';
  }

  @override
  String get onbAutoText =>
      'Ați pornit — activăm conducerea, v-ați oprit — altă muncă. După repaus întrebăm mai întâi. Folosim doar viteza GPS: coordonatele nu se salvează și nu se trimit nicăieri.';

  @override
  String get onbAutoLater => 'Se poate activa mai târziu în setări.';

  @override
  String languageButton(String language) {
    return 'Limba: $language';
  }

  @override
  String get vehicleVan => 'Dubă 2,5–3,5 t';

  @override
  String get onbRulesTitle => 'Regulile principale';

  @override
  String get onbRulesText => 'Aceleași pentru camioane, autobuze și dube.';

  @override
  String get onbRulesMore =>
      'Toate regulile cu explicații — „Mai mult” → „Instrucțiuni și reguli”.';

  @override
  String get guideTitle => 'Instrucțiuni și reguli';

  @override
  String get guideHowTo => 'Cum se folosește';

  @override
  String get guideStep1 =>
      'Schimbați modul cu butoanele de pe ecranul principal: conducere, repaus, muncă sau disponibilitate.';

  @override
  String get guideStep2 =>
      'Indicați țara de început și de final a turei — ca pe tahograf.';

  @override
  String get guideStep3 =>
      'Vă avertizăm din timp despre pauză și sfârșitul zilei. Ați greșit? Ora se poate corecta.';

  @override
  String get guideRules => 'Regulile UE și AETR';

  @override
  String get guideContinuous => 'Conducere continuă';

  @override
  String guideContinuousText(String full, String first, String second) {
    return 'Apoi pauză de $full. Se poate împărți: întâi $first, apoi $second.';
  }

  @override
  String get guideDailyDriving => 'Conducere pe zi';

  @override
  String guideDailyDrivingText(String extended) {
    return 'De două ori pe săptămână se poate până la $extended.';
  }

  @override
  String get guideWeeklyDriving => 'Conducere pe săptămână';

  @override
  String guideWeeklyDrivingText(String fortnight) {
    return 'În oricare două săptămâni consecutive — cel mult $fortnight.';
  }

  @override
  String get guideDailyRest => 'Repaus zilnic';

  @override
  String guideDailyRestText(String reduced, String first, String second) {
    return 'Între repausurile săptămânale se poate reduce la $reduced — de cel mult trei ori. Se poate și împărți: $first + $second.';
  }

  @override
  String get guideWorkday => 'Zi de lucru';

  @override
  String guideWorkdayText(String window, String regular, String reduced) {
    return 'Tura împreună cu repausul încape în $window: $regular înaintea unui repaus complet, $reduced înaintea unuia redus.';
  }

  @override
  String guideWorkdaySpoken(int first, int second) {
    String _temp0 = intl.Intl.pluralLogic(
      second,
      locale: localeName,
      other: '$second de ore',
      few: '$second ore',
      one: '$second oră',
    );
    return '$first sau $_temp0';
  }

  @override
  String get guideWeeklyRest => 'Repaus săptămânal';

  @override
  String guideWeeklyRestText(String reduced) {
    return 'Redus — $reduced, cu compensare până la sfârșitul celei de-a treia săptămâni. Repausul complet nu se poate petrece în cabină.';
  }

  @override
  String get guideWorkWeek => 'Săptămâna de lucru';

  @override
  String guideWorkWeekText(String period) {
    return 'Următorul repaus săptămânal — cel târziu la 6 × $period după sfârșitul celui precedent.';
  }

  @override
  String get guideCard => 'Cardul conducătorului auto';

  @override
  String guideCardText(String days) {
    return 'Cardul se descarcă cel puțin o dată la $days.';
  }

  @override
  String get guideModes => 'Culori și simboluri';

  @override
  String get guideNewbie => 'Prima dată cu tahograful';

  @override
  String get guideNewbieCard => 'Cardul — în tahograf toată tura';

  @override
  String get guideNewbieCardText =>
      'Introduceți cardul la începutul turei și scoateți-l la final. Ce ați făcut fără card — muncă, disponibilitate sau repaus — introduceți manual la următoarea introducere.';

  @override
  String get guideNewbieApp => 'Aplicația nu înlocuiește tahograful';

  @override
  String get guideNewbieAppText =>
      'Înregistrarea oficială este în tahograf. Schimbați modul și acolo, și aici — atunci cronometrele coincid.';

  @override
  String get guideNewbieBreak => 'Pauza — doar odihnă';

  @override
  String get guideNewbieBreakText =>
      'În timpul pauzei nu se conduce și nu se lucrează. Încărcarea și descărcarea sunt altă muncă, nu pauză.';

  @override
  String get guideNewbieRestPlace => 'Unde vă odihniți';

  @override
  String get guideNewbieRestPlaceText =>
      'Repausul zilnic și cel săptămânal redus se pot petrece în vehicul, dacă are cușetă și staționează. Repausul săptămânal complet și compensarea — doar în afara vehiculului.';

  @override
  String get guideNewbieCountry => 'Țări';

  @override
  String get guideNewbieCountryText =>
      'Țara se introduce în tahograf la începutul și la sfârșitul turei. Trecerea frontierei o înregistrează singur tahograful inteligent de a doua generație, la cele vechi țara se introduce la prima oprire după frontieră.';

  @override
  String guideVanText(String date) {
    return 'Regulile sunt aceleași ca pentru camioane. De la $date se aplică dubelor de peste 2,5 t împreună cu remorca — în transportul internațional de mărfuri și cabotaj. Într-o astfel de dubă — tahograf inteligent de a doua generație, șoferul are card.';
  }

  @override
  String get guideVanCheck => 'Se aplică regulile cursei dvs.?';

  @override
  String get guideVanTrip => 'Cursa';

  @override
  String get guideVanTripHint =>
      'Cabotaj — transport în interiorul altei țări UE';

  @override
  String get guideVanDomestic => 'În interiorul țării';

  @override
  String get guideVanCrossBorder => 'În străinătate sau cabotaj';

  @override
  String get guideVanCarriage => 'Transport';

  @override
  String get guideVanHire => 'Contra cost';

  @override
  String get guideVanOwn => 'Marfă proprie';

  @override
  String get guideVanNonCommercial => 'Necomercial';

  @override
  String get guideVanCarriageHint =>
      'Marfă proprie — mărfuri, materiale sau scule ale firmei dvs. Necomercial — fără plată și venit, fără legătură cu munca';

  @override
  String get guideVanMain => 'Conducerea este munca dvs. principală?';

  @override
  String get yes => 'Da';

  @override
  String get no => 'Nu';

  @override
  String get guideVanApplies => 'Regulile se aplică';

  @override
  String get guideVanNotApply => 'Regulile nu se aplică';

  @override
  String get guideVanAppliesText =>
      'Sunt necesare tahograf și card de conducător auto, limitele — ca la camion.';

  @override
  String guideVanNotYetText(String date) {
    return 'Până la $date dubele nu intrau sub aceste reguli.';
  }

  @override
  String get guideVanDomesticText =>
      'Regulamentul UE nu se aplică dubelor în interiorul țării. Verificați regulile țării dvs.';

  @override
  String get guideVanOwnText =>
      'Excepție: transport în cont propriu, iar conducerea nu este munca principală.';

  @override
  String get guideVanNonCommercialText =>
      'Excepție: transport fără plată și venit, fără legătură cu munca.';

  @override
  String get guideVanNotes =>
      'Cu remorcă, împreună peste 3,5 t — reguli ca la camion, și în interiorul țării. Cursă parțial în afara UE — în Ucraina, Moldova, Turcia, Balcani — verificați la transportator: nu există o interpretare unică.';

  @override
  String get guideDisclaimer =>
      'TachoGo ajută la planificarea timpului, dar nu înlocuiește tahograful și nu este consultanță juridică. Aplicația nu este afiliată autorităților UE sau ale statelor europene. Textul oficial al regulilor — Regulamentul (CE) nr. 561/2006 și Acordul AETR.';

  @override
  String get guideSources => 'Unde verificați';

  @override
  String get guideOfficialText => 'Textul oficial al Regulamentului 561/2006';

  @override
  String get moreAbout => 'Despre aplicație';

  @override
  String get aboutLicenses => 'Licențe open source';

  @override
  String get aboutLicensesHint =>
      'Bibliotecile și fonturile folosite în aplicație';

  @override
  String get moreDisclaimer =>
      'TachoGo ajută la planificarea timpului la volan și a repausului, dar nu înlocuiește tahograful și nu este consultanță juridică. Aplicația nu este afiliată autorităților UE sau ale statelor europene.';

  @override
  String get morePrivacy => 'Politica de confidențialitate';

  @override
  String get moreTerms => 'Condiții de utilizare';

  @override
  String linkFailed(String url) {
    return 'Browserul nu a putut fi deschis. Adresa paginii: $url';
  }

  @override
  String get problemTitle => 'Raportați o problemă';

  @override
  String get problemHint => 'Versiune beta: raportul ajunge la dezvoltatori';

  @override
  String get problemText =>
      'Raportul include versiunea aplicației, modelul telefonului, setările, permisiunile, programul notificărilor și jurnalul din ultimele două zile. Nu conține coordonate. Alegeți e-mailul sau mesageria și descrieți ce s-a întâmplat.';

  @override
  String get problemSend => 'Trimiteți';

  @override
  String get problemSubject => 'TachoGo — problemă în versiunea beta';

  @override
  String get problemPrompt =>
      'Ce s-a întâmplat și când (descrieți cu cuvintele dvs.):';

  @override
  String get problemFailed =>
      'Trimiterea nu s-a putut deschide. Încercați din nou.';

  @override
  String get transferTitle => 'Transfer pe alt telefon';

  @override
  String get transferHint => 'Jurnalul ca fișier, prin mesagerie sau e-mail';

  @override
  String get transferText =>
      'Pe telefonul vechi salvați jurnalul într-un fișier și trimiteți-vi-l — prin mesagerie, e-mail sau în cloud. Pe cel nou deschideți acest ecran și încărcați fișierul: jurnalul, descărcările cardului și setările de calcul se transferă.';

  @override
  String get transferSave => 'Salvează jurnalul în fișier';

  @override
  String get transferLoad => 'Încarcă jurnalul din fișier';

  @override
  String get transferConfirmTitle => 'Încărcați jurnalul?';

  @override
  String transferConfirmRange(String from, String to) {
    return 'În fișier este jurnalul de la $from până la $to.';
  }

  @override
  String get transferConfirmReplace =>
      'Jurnalul de pe acest telefon va fi înlocuit cu jurnalul din fișier.';

  @override
  String get transferConfirm => 'Încarcă';

  @override
  String get transferDone => 'Jurnal încărcat';

  @override
  String get transferEmpty => 'Fișierul nu conține înregistrări de jurnal';

  @override
  String get transferNotBackup =>
      'Nu este un fișier de jurnal TachoGo — alegeți fișierul tachogo-journal';

  @override
  String get transferNewer =>
      'Fișierul a fost salvat într-o versiune mai nouă TachoGo — actualizați aplicația';

  @override
  String get transferDamaged =>
      'Fișierul jurnalului este deteriorat — salvați-l din nou pe telefonul vechi';

  @override
  String get transferFailed =>
      'Jurnalul nu s-a încărcat. Pe telefon totul a rămas la fel';

  @override
  String get transferSaveFailed =>
      'Fișierul nu s-a putut salva. Încercați din nou.';

  @override
  String get rowCompensation => 'Compensare';

  @override
  String get compensationAttach => 'de atașat la un repaus de minimum 9 h';

  @override
  String compensationRestUntil(String time) {
    return 'repaus până la $time';
  }

  @override
  String get compensationTooLate => 'nu se încadrează în termen';

  @override
  String get compensationTakenHere => 'atașată acestui repaus';

  @override
  String get chipCompensationDone => 'achitată';

  @override
  String get chipCompensationSoon => 'termen apropiat';

  @override
  String get chipCompensationOverdue => 'depășită';

  @override
  String compensationDebt(String time) {
    return 'datorie $time';
  }

  @override
  String compensationRepaidOn(String date) {
    return 'achitată $date';
  }

  @override
  String compensationAttachBy(String date) {
    return 'de atașat până la $date';
  }

  @override
  String compensationTakenValue(String time) {
    return 'compensare $time';
  }

  @override
  String get notifyCompensationTakenTitle => 'Compensare luată';

  @override
  String notifyCompensationTakenText(String time) {
    return 'Datoria de $time pentru repausul săptămânal redus este achitată.';
  }

  @override
  String get bansTitle => 'Restricții de circulație';

  @override
  String get bansHint => 'Unde și când camionul nu are voie să circule';

  @override
  String get bansForTrucks => 'Pentru camioane de peste 12 t';

  @override
  String get bansMapLabel => 'Harta restricțiilor de circulație din Europa';

  @override
  String get bansLegendActive => 'Restricție acum';

  @override
  String get bansLegendSoon => 'Restricție în curând';

  @override
  String get bansLegendPartial => 'Parțial';

  @override
  String get bansLegendClear => 'Se poate circula';

  @override
  String get bansLegendRoads => 'Anumite drumuri';

  @override
  String get bansLegendNoData => 'Fără date';

  @override
  String bansActiveUntil(String time) {
    return 'Restricție până la $time';
  }

  @override
  String bansSoonFrom(String time) {
    return 'Restricție de la $time';
  }

  @override
  String bansClearUntil(String time) {
    return 'Se poate circula până la $time';
  }

  @override
  String get bansClearWeek => 'Fără restricții în următoarea săptămână';

  @override
  String bansPartialUntil(String time) {
    return 'Restricție parțială până la $time';
  }

  @override
  String get bansSomeRoads => 'Restricții pe anumite drumuri';

  @override
  String get bansNone => 'Fără restricții generale';

  @override
  String get bansNowTitle => 'Acum';

  @override
  String get bansRules => 'Reguli';

  @override
  String get bansUpcoming => 'Restricții apropiate';

  @override
  String get bansNoUpcoming => 'Fără restricții în următoarele două săptămâni';

  @override
  String get bansSources => 'Unde verificați';

  @override
  String bansUpdated(String date, String time) {
    return 'Regulile au fost actualizate pe $date la $time, se verifică o dată pe zi.';
  }

  @override
  String bansNotUpdated(String date) {
    return 'Reguli din $date: se actualizează când apare internetul.';
  }

  @override
  String get bansLocalTime => 'Ora este ora locală a țării.';

  @override
  String get bansNeedsCheck =>
      'Sursele diferă — înainte de cursă verificați în cea oficială.';

  @override
  String get bansDisclaimer =>
      'Informație orientativă, nu sursă oficială: există excepții (mărfuri perisabile, autorizații) și restricții locale. Verificați traseul la sursa țării.';

  @override
  String get bansProvisional =>
      'Provizoriu: calendarul țării pentru acest an nu este încă cunoscut';

  @override
  String bansKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'weekend': 'Weekend',
      'holiday': 'Sărbătoare',
      'holidayEve': 'Ajun de sărbătoare',
      'summer': 'Restricție de vară',
      'night': 'Restricție de noapte',
      'other': 'După calendarul țării',
    });
    return '$_temp0';
  }

  @override
  String bansScope(String scope) {
    String _temp0 = intl.Intl.selectLogic(scope, {
      'allRoads': 'toate drumurile',
      'mainRoads': 'autostrăzi și drumuri principale',
      'someRoads': 'anumite drumuri',
      'someRegions': 'o parte din regiuni',
      'other': 'nu pentru toate vehiculele',
    });
    return '$_temp0';
  }

  @override
  String bansOver(String tonnes) {
    return 'peste $tonnes t';
  }

  @override
  String get bansRuleHolidays => 'Sărbători';

  @override
  String get bansRuleNights => 'În fiecare noapte';

  @override
  String bansRuleCalendar(String year) {
    return 'Zile din calendarul $year';
  }

  @override
  String bansSeason(String from, String to) {
    return 'de la $from până la $to';
  }

  @override
  String bansSpanEve(String from, String to) {
    return 'în ajun $from – $to';
  }

  @override
  String get bansRoadsText =>
      'Orele restricțiilor depind de drum și se schimbă anual — consultați sursa țării.';

  @override
  String get bansNoneText =>
      'Nu există restricții generale pentru camioane. Pot exista limitări pentru mărfuri periculoase și pe anumite tronsoane.';

  @override
  String get bansCountries => 'Țări';

  @override
  String get bansCurrentCountry => 'Sunteți aici';

  @override
  String get settingsBaseCountry => 'Țara firmei';

  @override
  String get settingsBaseCountryHint =>
      'Unde este înregistrată firma: acolo nu se pot lua două repausuri săptămânale reduse consecutive';

  @override
  String get baseCountryNotSet => 'Nealeasă';

  @override
  String get baseCountryCardTitle => 'Indicați țara firmei';

  @override
  String get baseCountryCardText =>
      'Fără ea nu se poate verifica dacă sunt permise două repausuri săptămânale reduse consecutive și nu se pot număra zilele lucrătoare';

  @override
  String get onbBaseCountryRequired => 'Alegeți țara firmei pentru a continua';

  @override
  String get weeklyReducedNoBase => 'în țara firmei — e necesar complet';

  @override
  String get workDaysTitle => 'Zile lucrătoare';

  @override
  String get workDaysHint =>
      'Zile lucrătoare și libere — în țara firmei și în străinătate';

  @override
  String workDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'de zile lucrătoare',
      few: 'zile lucrătoare',
      one: 'zi lucrătoare',
    );
    return '$_temp0';
  }

  @override
  String get workDaysWorking => 'Zi lucrătoare';

  @override
  String get workDaysWeekendsAbroad => 'Zile de repaus în străinătate';

  @override
  String get workDaysWeekendsAbroadHint =>
      'Fără muncă, măcar o parte din zi în străinătate';

  @override
  String get workDaysWeekendAbroad => 'Zi de repaus în străinătate';

  @override
  String get workDaysWeekendsHome => 'Zile de repaus în țara firmei';

  @override
  String get workDaysWeekendsHomeHint =>
      'Fără muncă, toată ziua în țara firmei';

  @override
  String get workDaysWeekendHome => 'Zi de repaus în țara firmei';

  @override
  String get workDaysNoData => 'Fără date';

  @override
  String get workDaysPrevMonth => 'Luna anterioară';

  @override
  String get workDaysNextMonth => 'Luna următoare';

  @override
  String get workDaysNoBase =>
      'Indicați țara firmei: fără ea zilele nu pot fi numărate.';

  @override
  String get workDaysRule =>
      'Zi lucrătoare — zi cu conducere sau altă muncă, iar în străinătate și cu disponibilitate. Celelalte zile sunt zile de repaus. Țările le luăm din turele de pe ecranul principal. Zilele lucrătoare sunt colorate, cele gri — fără date.';

  @override
  String get violationsTitle => 'Încălcări';

  @override
  String get violationsHint => 'Din 56 de zile, cu explicațiile dvs.';

  @override
  String violationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'de încălcări în 56 de zile',
      few: 'încălcări în 56 de zile',
      one: 'încălcare în 56 de zile',
    );
    return '$_temp0';
  }

  @override
  String get violationsPeriod => 'Perioada de control';

  @override
  String get violationsUnexplained => 'Fără explicație';

  @override
  String get violationsEmpty => 'Nicio încălcare în 56 de zile';

  @override
  String get violationsEmptyText => 'Încălcările din jurnal apar aici automat.';

  @override
  String get violationsRule =>
      'La controlul în trafic se verifică înregistrările din 56 de zile — atât rămâne o încălcare în listă. Adăugați o explicație cât vă amintiți motivul: ambuteiaj, niciun loc în parcare, întârziere la încărcare. Este o notiță pentru dvs.: inspectorul verifică tahograful, iar oficial motivul se scrie de mână pe o imprimare.';

  @override
  String violationsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Încă $days de zile în perioada de control',
      few: 'Încă $days zile în perioada de control',
      one: 'Încă $days zi în perioada de control',
    );
    return '$_temp0';
  }

  @override
  String get violationsActive => 'acum';

  @override
  String violationsOver(String time) {
    return 'Depășire $time';
  }

  @override
  String violationsLate(String time) {
    return 'Întârziere $time';
  }

  @override
  String violationsShort(String time) {
    return 'Repaus lipsă: $time';
  }

  @override
  String get violationsNoNote => 'fără explicație';

  @override
  String get violationsNoteAdd => 'Adăugați o explicație';

  @override
  String get violationsNoteTitle => 'Explicație pentru încălcare';

  @override
  String get violationsNoteHint =>
      'De exemplu: ambuteiaj, niciun loc în parcare';

  @override
  String get violationsNote => 'Explicație';

  @override
  String get tachoTitle => 'Tahograf prin Bluetooth';

  @override
  String get tachoHint => 'Beta: activitatea și timpul direct din tahograf';

  @override
  String get tachoBeta => 'Beta · doar citire';

  @override
  String get tachoLead =>
      'Aplicația citește activitatea și timpul din tahograful Smart 2 (VDO DTCO 4.1a și mai noi). Nu salvează nimic și nu schimbă nimic în tahograf.';

  @override
  String get tachoStepCard =>
      'Introduceți cardul conducătorului auto în tahograf.';

  @override
  String get tachoStepConsent =>
      'În meniul tahografului permiteți transmiterea datelor ITS: fără asta, Bluetooth-ul tahografului nu pornește.';

  @override
  String get tachoStepPair =>
      'Pe tahograf deschideți Bluetooth → asociere. Apoi, în setările Bluetooth ale telefonului, alegeți tahograful și confirmați aceleași 6 cifre pe telefon și pe tahograf.';

  @override
  String get tachoFind => 'Caută tahograful';

  @override
  String get tachoSearching => 'Căutăm tahograful din apropiere…';

  @override
  String get tachoSearchHint =>
      'Tahograful nu e în listă? Deschideți pe tahograf meniul Bluetooth și începeți conectarea.';

  @override
  String get tachoShowAll => 'Toate dispozitivele Bluetooth';

  @override
  String get tachoUnnamed => 'Fără nume';

  @override
  String get tachoStop => 'Oprește';

  @override
  String tachoConnecting(String name) {
    return 'Ne conectăm la $name…';
  }

  @override
  String get tachoPairHint =>
      'Au apărut 6 cifre? Verificați că pe telefon și pe tahograf sunt aceleași și confirmați pe ambele.';

  @override
  String get tachoWaiting => 'Așteptăm datele din tahograf…';

  @override
  String get tachoNoConsent =>
      'Tahograful nu transmite datele conducătorului. Activați în meniul lui transmiterea datelor (ITS).';

  @override
  String get tachoNoDriverData =>
      'Tahograful nu a trimis încă datele conducătorului.';

  @override
  String get tachoMoving => 'în mers';

  @override
  String get tachoStanding => 'oprit';

  @override
  String get tachoModeUnknown => 'Activitate necunoscută';

  @override
  String get tachoCoDriver => 'Al doilea conducător';

  @override
  String get tachoCurrentActivity => 'Activitatea durează';

  @override
  String get tachoLeftSection => 'Rămas';

  @override
  String get tachoUntilDailyRest => 'Până la repausul zilnic';

  @override
  String get tachoUntilWeeklyRest => 'Până la repausul săptămânal';

  @override
  String get tachoShiftLeft => 'Conducere în tură';

  @override
  String get tachoWeekLeft => 'Conducere în săptămână';

  @override
  String get tachoNote =>
      'Cifrele vin de la tahograf și se actualizează la câteva secunde. Cât timp există conexiune, modul din jurnalul TachoGo se schimbă după tahograf.';

  @override
  String get tachoDisconnect => 'Deconectează';

  @override
  String get tachoNoPermission =>
      'Permiteți accesul la dispozitivele din apropiere: fără el telefonul nu găsește tahograful.';

  @override
  String get tachoAllow => 'Permite';

  @override
  String get tachoBluetoothOff => 'Bluetooth este oprit pe telefon.';

  @override
  String get tachoTurnOn => 'Activează Bluetooth';

  @override
  String get tachoLocationOff =>
      'Pe acest telefon căutarea Bluetooth funcționează doar cu locația activată.';

  @override
  String get tachoUnsupported =>
      'Acest telefon nu suportă Bluetooth LE: conectarea la tahograf nu este posibilă.';

  @override
  String get tachoRetry => 'Încearcă din nou';

  @override
  String get tachoFailScan => 'Căutarea nu a pornit.';

  @override
  String get tachoFailUnsupported => 'Acest dispozitiv nu este acceptat.';

  @override
  String get tachoFailLost => 'Legătura cu tahograful s-a întrerupt.';

  @override
  String get tachoLogTitle => 'Jurnal de schimb · versiune de dezvoltare';

  @override
  String get tachoLogEmpty =>
      'Deocamdată e gol: porniți căutarea tahografului.';

  @override
  String get tachoLogCopy => 'Copiați jurnalul';

  @override
  String get tachoLogCopied =>
      'Jurnalul a fost copiat — lipiți-l într-un mesaj.';

  @override
  String get tachoFailPairing =>
      'Asocierea nu s-a încheiat. În setările Bluetooth ale telefonului ștergeți tahograful, pe tahograf deschideți din nou Bluetooth → asociere și alegeți tahograful pe telefon. Nu repetați imediat: dacă nu merge, așteptați câteva minute.';

  @override
  String get tachoStepConnect =>
      'Când pe ecranul tahografului apare simbolul Bluetooth, apăsați butonul de mai jos și alegeți tahograful.';

  @override
  String get tachoFailNotBonded =>
      'Telefonul nu este încă asociat cu tahograful. Pe tahograf deschideți Bluetooth → asociere, apoi în setările Bluetooth ale telefonului alegeți tahograful și confirmați cele 6 cifre pe ambele. După aceea reveniți aici.';

  @override
  String get tachoOpenBluetooth => 'Setări Bluetooth';

  @override
  String get tachoLinkTitle => 'Modul — de la tahograf';

  @override
  String tachoLinkHint(String name) {
    return '$name: schimbați modul pe tahograf — aplicația se va comuta singură.';
  }

  @override
  String get tachoCardRead => 'Citește cardul';

  @override
  String get tachoCardConfirmTitle => 'Citiți cardul prin tahograf?';

  @override
  String get tachoCardConfirmText =>
      'Tahograful va nota pe card că a fost citit azi și va începe din nou să numere 28 de zile până la memento-ul de citire.';

  @override
  String tachoCardReading(int kb) {
    return 'Citim cardul… $kb KB';
  }

  @override
  String get tachoCardKeep =>
      'Nu scoateți cardul și nu atingeți tahograful cât timp durează citirea.';

  @override
  String tachoCardDone(int kb) {
    return 'Card citit: $kb KB.';
  }

  @override
  String get tachoCardNotNow =>
      'Cardul se poate citi doar în staționare, cu un singur card de șofer în tahograf și nu în jurul orelor 00:00 și 12:00 UTC.';

  @override
  String get tachoCardFailed =>
      'Citirea a eșuat. Este posibil ca tahograful să fi notat deja citirea pe card — încercați mai târziu.';

  @override
  String get tachoCardShare => 'Partajează fișierul cardului';

  @override
  String get tachoReconcile => 'Compară cu jurnalul';

  @override
  String get tachoReconcileTitle => 'Comparare cu cardul';

  @override
  String tachoReconcileSummary(int days, int same, int diff) {
    return 'Zile: $days · identice: $same · cu diferențe: $diff';
  }

  @override
  String get tachoReconcileCard => 'Card';

  @override
  String get tachoReconcileSame => 'identic';

  @override
  String tachoReconcileDiff(String time) {
    return 'diferență $time';
  }

  @override
  String get tachoReconcileEmpty =>
      'În jurnalul TachoGo nu există înregistrări pentru zilele de pe card.';

  @override
  String get tachoReconcileError => 'Fișierul cardului nu a putut fi citit.';

  @override
  String get tachoImport => 'Mută în jurnal';

  @override
  String get tachoImportTitle => 'Mutați datele cardului în jurnal?';

  @override
  String tachoImportText(String holder, String from, String until) {
    return '$holder. Înregistrările TachoGo din $from până în $until vor fi înlocuite cu datele cardului. Unde cardul nu cunoaște modul, rămân înregistrările din jurnal, iar unde e gol — odihnă. Înregistrările vechi se păstrează: pot fi readuse.';
  }

  @override
  String tachoImportHolder(String name, String number) {
    return '$name, card …$number';
  }

  @override
  String get tachoImportUnknownHolder => 'Card fără date despre titular';

  @override
  String get tachoImportDone => 'Datele cardului au fost mutate în jurnal.';

  @override
  String get tachoImportUndo => 'Revino la cum era';

  @override
  String get tachoImportUndone => 'Jurnalul a revenit la cum era.';

  @override
  String get tachoImportForeign =>
      'Este cardul altui șofer: jurnalul e legat de alt card. Comparația se poate vedea, dar nu se poate muta.';

  @override
  String get tachoReconcileImportNote =>
      'Cardul are prioritate față de jurnal: pe el îl vede inspectorul. „Mută în jurnal” înlocuiește înregistrările TachoGo cu datele cardului din ultimele 56 de zile.';

  @override
  String get tachoMakerTitle => 'Tahograful dumneavoastră';

  @override
  String get tachoSeStepConsent =>
      'Când tahograful întreabă dacă poate transmite date personale, răspundeți „da”. Ați răspuns „nu” — meniu: Setări → Consimțământul șoferului.';

  @override
  String get tachoSeStepBluetooth =>
      'În meniul tahografului porniți Bluetooth: Setări → Bluetooth → Activare Bluetooth.';

  @override
  String get tachoSeStepPair =>
      'Tot acolo alegeți „Asociere dispozitiv nou”: aveți 5 minute pentru asociere. În setările Bluetooth ale telefonului alegeți SE5000-… și confirmați asocierea pe telefon și pe tahograf.';

  @override
  String get tachoSeStepConnect =>
      'Când tahograful arată că asocierea s-a încheiat, apăsați butonul de mai jos și alegeți tahograful.';

  @override
  String get tachoSeFailNotBonded =>
      'Telefonul nu este încă asociat cu tahograful. În meniul tahografului: Setări → Bluetooth → Asociere dispozitiv nou, apoi în 5 minute alegeți tahograful în setările Bluetooth ale telefonului. După aceea reveniți aici.';

  @override
  String get tachoSeFailPairing =>
      'Asocierea nu s-a încheiat. Ștergeți tahograful din setările Bluetooth ale telefonului și telefonul din lista de dispozitive a tahografului, apoi asociați-le din nou. După schimbarea cardului de șofer, asocierea trebuie refăcută.';

  @override
  String get tachoUnverified =>
      'Acest tahograf nu a fost încă verificat cu TachoGo: vă arătăm datele, dar nu ținem jurnalul după ele. Comparați cifrele cu ecranul tahografului; dacă ceva nu e în regulă, raportați problema.';

  @override
  String get tachoSoftware => 'Versiune software';

  @override
  String tachoUpdateNeeded(String model) {
    return 'Software-ul tahografului trebuie actualizat la $model.';
  }

  @override
  String get iosLocationUsage =>
      'TachoGo pornește singur „Conducere” când vehiculul pleacă și „Altă muncă” după oprire. Coordonatele nu se salvează și nu se trimit — e nevoie doar de viteză pentru a detecta mișcarea.';

  @override
  String get iosBluetoothUsage =>
      'TachoGo se conectează la tahograf prin Bluetooth și citește de pe el activitatea, timpii și datele cardului de conducător auto. În tahograf nu se schimbă nimic.';
}
