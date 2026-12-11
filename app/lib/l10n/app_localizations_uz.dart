// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Uzbek (`uz`).
class AppLocalizationsUz extends AppLocalizations {
  AppLocalizationsUz([String locale = 'uz']) : super(locale);

  @override
  String get appTitle => 'TachoGo';

  @override
  String get navHome => 'Asosiy';

  @override
  String get navJournal => 'Jurnal';

  @override
  String get navSettings => 'Sozlamalar';

  @override
  String get navMore => 'Yana';

  @override
  String get close => 'Yopish';

  @override
  String get back => 'Orqaga';

  @override
  String ofLimit(String limit) {
    return '$limit dan';
  }

  @override
  String get premiumLock => 'Premium’da mavjud';

  @override
  String hoursShort(int hours) {
    return '$hours soat';
  }

  @override
  String daysShort(int days) {
    return '$days kun';
  }

  @override
  String spokenHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count soat',
      one: '$count soat',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count daqiqa',
      one: '$count daqiqa',
    );
    return '$_temp0';
  }

  @override
  String spokenOverrun(String duration) {
    return 'oshib ketdi $duration';
  }

  @override
  String get modeDriving => 'Haydash';

  @override
  String get modeRest => 'Dam olish';

  @override
  String get modeWork => 'Ish';

  @override
  String get modeWorkFull => 'Boshqa ish';

  @override
  String get modeAvailability => 'Tayyorlik';

  @override
  String get modeNone => 'Rejim tanlanmagan';

  @override
  String modeSince(String time) {
    return '$time dan';
  }

  @override
  String get switchFailed => 'Rejim almashmadi. Qayta urinib koʻring.';

  @override
  String homeShiftSince(String date, String time) {
    return '$date · smena $time dan';
  }

  @override
  String homeNoShift(String date) {
    return '$date · smena boshlanmagan';
  }

  @override
  String get homeLoadError =>
      'Jurnalni ochib boʻlmadi. Ilovani qayta ishga tushiring — yordam bermasa, «Yana» orqali bizga yozing.';

  @override
  String get heroUntilBreak => 'Tanaffusgacha';

  @override
  String get heroBreak => 'Tanaffus';

  @override
  String get heroDailyRest => 'Kunlik dam olish';

  @override
  String get heroWeeklyRest => 'Haftalik dam olish';

  @override
  String heroContinuousOf(String time, String limit) {
    return 'uzluksiz $time / $limit';
  }

  @override
  String get heroOffDutyHint =>
      'Smena tugadi. Yangisi dam olishdan boshqa istalgan rejim bilan boshlanadi.';

  @override
  String get bannerBreakNeeded45 => '45 daq tanaffus yoki 15 + 30 kerak';

  @override
  String get bannerBreakNeeded30 =>
      'Tanaffusning ikkinchi qismi kerak — 30 daq';

  @override
  String bannerOnBreak(String time, int required) {
    return 'Tanaffus $time / $required daq';
  }

  @override
  String bannerBreakCounted(String limit) {
    return 'Tanaffus hisoblandi — yana $limit haydash mumkin';
  }

  @override
  String get sectionAlerts => 'Ogohlantirishlar';

  @override
  String get sectionToday => 'Bugun';

  @override
  String get sectionRest => 'Dam olish';

  @override
  String get sectionWeek => 'Hafta';

  @override
  String get rowContinuous => 'Uzluksiz haydash';

  @override
  String get chipBreakSoon => 'tez orada tanaffus';

  @override
  String get chipExceeded => 'oshib ketdi';

  @override
  String get chipLimiting => 'oldinroq tugaydi';

  @override
  String get chipShiftSoon => 'tez orada tugaydi';

  @override
  String get chipLimitSoon => 'tez orada limit';

  @override
  String get chipRestSoon => 'tez orada dam olish';

  @override
  String chipTimes(int hours, int count) {
    return '$hours soat ×$count';
  }

  @override
  String limitOf(String limit) {
    return 'limit $limit';
  }

  @override
  String leftUntil(String left, String time) {
    return 'yana $left → $time';
  }

  @override
  String left(String left) {
    return 'yana $left';
  }

  @override
  String limitLeft(int hours, String left) {
    return '$hours soat: yana $left';
  }

  @override
  String limitLeftUntil(int hours, String left, String time) {
    return '$hours soat: yana $left → $time';
  }

  @override
  String limitUntil(int hours, String time) {
    return '$hours soat → $time';
  }

  @override
  String get rowWorkday => 'Ish kuni';

  @override
  String get workdayNoShift => 'Smena boshlanmagan';

  @override
  String workdayElapsed(String time) {
    return 'o\'tdi $time';
  }

  @override
  String workdayLeftTo(int hours) {
    return '$hours soatgacha qoldi';
  }

  @override
  String get rowDailyDriving => 'Kunlik haydash';

  @override
  String get rowBreak => 'Tanaffus';

  @override
  String breakTaken(int minutes, String time) {
    return '$minutes daq olindi, $time da';
  }

  @override
  String breakStillNeeded(int minutes) {
    return 'yana $minutes daq';
  }

  @override
  String get breakNotTaken => 'Tanaffus hali olinmagan';

  @override
  String breakResting(String time, int required) {
    return 'Hozir tanaffus $time / $required daq';
  }

  @override
  String get rowDailyRest => 'Kunlik dam olish';

  @override
  String get dailyRestCaption => '11 soat toʻliq · 9 soat qisqartirilgan';

  @override
  String get dailyRestSplit => '3 + 9';

  @override
  String get rowWeeklyRest => 'Haftalik dam olish';

  @override
  String get weeklyRestCaption => '45 soat toʻliq · 24 soat qisqartirilgan';

  @override
  String get chipReducedAvailable => '24 soat mumkin';

  @override
  String get chipReducedUnavailable => 'faqat 45 soat';

  @override
  String get statusNotStarted => 'boshlanmagan';

  @override
  String statusInProgress(String time) {
    return 'davom etmoqda $time';
  }

  @override
  String statusBy(String when) {
    return '$when gacha';
  }

  @override
  String get statusNoData => 'maʼlumot yoʻq';

  @override
  String get rowWeeklyDriving => 'Haftalik haydash';

  @override
  String get rowFortnightDriving => 'Ikki haftalik haydash';

  @override
  String get rowWorkWeek => 'Ish haftasi';

  @override
  String workWeekSince(String since) {
    return '$since dan';
  }

  @override
  String get workWeekUnknown =>
      'Oldingi haftalik dam olish haqida maʼlumot yoʻq';

  @override
  String get workWeekRestEnd => 'Haftalik dam olish tugashi';

  @override
  String workWeekDeadline(int hours) {
    return '$hours soat — haftalik dam olishni boshlash';
  }

  @override
  String get workWeekOnRest =>
      'Haftalik dam olish davom etmoqda: yangi ish haftasi undan keyin boshlanadi.';

  @override
  String get workWeekShifts => 'Ish haftasi smenalari';

  @override
  String get workWeekNoShifts =>
      'Haftalik dam olishdan keyin hali smenalar yoʻq';

  @override
  String get workWeekRule =>
      'Haftalik dam olishni oldingisi tugaganidan keyin koʻpi bilan 144 soat (6 sutka) ichida boshlash kerak.';

  @override
  String get cardTitle => 'Kartani oʻqish';

  @override
  String cardCaption(String last, String due) {
    return 'oxirgisi $last · muddat $due';
  }

  @override
  String get cardNever => 'Oxirgi oʻqishni belgilang';

  @override
  String cardSheetLast(String date) {
    return 'Oxirgi oʻqish: $date';
  }

  @override
  String get cardSheetNever => 'Oʻqish hali belgilanmagan.';

  @override
  String get cardSheetRule => 'Kartani kamida 28 kunda bir marta oʻqish kerak.';

  @override
  String get cardMarkToday => 'Bugun oʻqildi';

  @override
  String get cardMarked => 'Oʻqish belgilandi';

  @override
  String get workdayStart => 'Smena boshlanishi';

  @override
  String workdayRegular(int hours) {
    return '$hours soat — oddiy kun';
  }

  @override
  String workdayRegularHint(String left) {
    return 'keyin toʻliq dam olish 11 soat · yana $left';
  }

  @override
  String workdayExtended(int hours) {
    return '$hours soat — uzaytirilgan kun';
  }

  @override
  String workdayExtendedHint(int count) {
    return 'keyin qisqartirilgan dam olish 9 soat · qoldi ×$count';
  }

  @override
  String get workdayRule =>
      'Dam olish smena boshlanganidan koʻpi bilan 24 soat ichida tugashi kerak. Uni 9 soatgacha haftalik dam olishlar orasida koʻpi bilan uch marta qisqartirish mumkin.';

  @override
  String get dailyRestOngoing => 'Dam olish davom etmoqda';

  @override
  String get dailyRestStartBy => 'Dam olishni kechiktirmay boshlang';

  @override
  String dailyRestReducedBy(int hours, String time) {
    return 'qisqartirilgan $hours soat — $time gacha';
  }

  @override
  String get dailyRestOptions => 'Qancha dam olish kerak';

  @override
  String dailyRestMilestone(int hours, String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'split': 'boʻlingan dam olishning birinchi qismi',
      'reduced': 'qisqartirilgan',
      'other': 'toʻliq',
    });
    return '$hours soat — $_temp0';
  }

  @override
  String get dailyRestReached => 'bajarildi';

  @override
  String dailyRestLeftCount(String left, int count) {
    return 'yana $left · qoldi ×$count';
  }

  @override
  String get dailyRestNoReduced =>
      'haftalik dam olishgacha qisqartirish qolmadi';

  @override
  String get dailyRestSplitHint =>
      'keyin kamida 9 soat dam olish — jami kamida 12 soat';

  @override
  String get dailyRestStartLatest => 'kechiktirmay boshlang';

  @override
  String dailyRestStartLatestCount(int count) {
    return 'kechiktirmay boshlang · qoldi ×$count';
  }

  @override
  String get dailyRestInShift =>
      '9 soatgacha bu smena ichidagi tanaffus, 9 soatdan — kunlik dam olish. Ishni tugatdingizmi? «Kunni yakunlash»ni bosing.';

  @override
  String get dailyRestRule =>
      'Toʻliq dam olish — ketma-ket 11 soat. Qisqartirilgan — 9 soat, haftalik dam olishlar orasida uch martagacha. Boʻlingan — 3 + 9 soat. Dam olish smena boshlanganidan koʻpi bilan 24 soat ichida tugashi kerak.';

  @override
  String get drivingCorrect => 'Kunlik haydashni tuzatish';

  @override
  String get drivingUsedUp => 'toʻliq sarflandi';

  @override
  String drivingExtensionsLeft(int count) {
    return 'haftada ikki marta · qoldi ×$count';
  }

  @override
  String get drivingNoExtensions => 'bu haftadagi uzaytirishlar sarflandi';

  @override
  String get drivingDailyRule =>
      'Ikki kunlik dam olish orasida — rul ortida koʻpi bilan 9 soat, haftada ikki marta 10 soat mumkin. Hafta dushanba kuni 00:00 da boshlanadi.';

  @override
  String drivingWeekSince(String date) {
    return 'hafta $date dan';
  }

  @override
  String drivingWeekLimit(int hours) {
    return '$hours soat — haftada';
  }

  @override
  String drivingFortnightLimit(int hours) {
    return '$hours soat — ikki haftada';
  }

  @override
  String drivingFortnightHint(String previous, String left) {
    return 'oʻtgan hafta $previous · yana $left';
  }

  @override
  String drivingFortnightLimits(String left) {
    return 'Ikki haftalik limit ertaroq tugaydi: bu hafta yana $left mumkin.';
  }

  @override
  String get drivingWeekShifts => 'Hafta smenalari';

  @override
  String get drivingNoShifts => 'Bu hafta hali smenalar yoʻq';

  @override
  String get drivingWeekRule =>
      'Haftasiga 56 soatgacha, ketma-ket ikki haftada — 90 soatgacha haydash mumkin. Hafta — dushanba 00:00 dan yakshanba 24:00 gacha.';

  @override
  String get drivingCanDrive => 'Yana haydash mumkin';

  @override
  String drivingStop(String stop) {
    String _temp0 = intl.Intl.selectLogic(stop, {
      'breakDue': 'tanaffusgacha',
      'workday': 'ish kuni tugaguncha',
      'daily': 'kunlik haydash limitigacha',
      'weekly': 'haftalik limitgacha',
      'fortnight': 'ikki haftalik limitgacha',
      'other': 'limitgacha',
    });
    return '$_temp0';
  }

  @override
  String drivingStopped(String stop) {
    String _temp0 = intl.Intl.selectLogic(stop, {
      'breakDue': 'tanaffus kerak',
      'workday': 'ish kuni tugadi',
      'daily': 'kunlik haydash sarflandi',
      'weekly': 'haftalik haydash sarflandi',
      'fortnight': 'ikki haftalik haydash sarflandi',
      'other': 'limit sarflandi',
    });
    return '$_temp0';
  }

  @override
  String get drivingContinuousNow => 'Tanaffussiz rul ortida';

  @override
  String drivingBreakDue(String time) {
    return '$time — tanaffus kerak';
  }

  @override
  String get drivingThisShift => 'Bu smenada';

  @override
  String get drivingThisWeek => 'Bu hafta';

  @override
  String get workdayEndDay => 'Kunni yakunlash';

  @override
  String get workdayEndDayHint =>
      'Dam olish hozir boshlanadi va smenani yakunlaydi, hatto 9 soatdan qisqa boʻlsa ham.';

  @override
  String get endDayDriving => 'Kun davomida haydash';

  @override
  String get endDayDrivingHint =>
      'Bugun jami qancha vaqt rul ortida boʻldingiz? Jami yetarli.';

  @override
  String todayDate(String date) {
    return 'Bugun, $date';
  }

  @override
  String infrArticle(String regulation, String article) {
    return 'YeI $regulation · $article-modda';
  }

  @override
  String get infrContinuousExceededTitle => 'Uzluksiz haydash oshib ketdi';

  @override
  String infrContinuousExceededText(String limit, String time, int required) {
    return 'Tanaffussiz haydash $limit dan $time ga oshdi. Toʻxtang va $required daq tanaffus qiling.';
  }

  @override
  String get infrBreakSoonTitle => 'Tez orada tanaffus';

  @override
  String infrBreakSoonText(String limit, String time, int required) {
    return '$limit limitigacha $time qoldi. $required daq tanaffus kerak.';
  }

  @override
  String get infrDailyDriveExceededTitle => 'Kunlik haydash oshib ketdi';

  @override
  String infrDailyDriveExceededText(String limit, String time) {
    return '$limit dan $time ga oshdi. Kunlik dam olishni boshlang.';
  }

  @override
  String get infrDailyDriveSoonTitle => 'Kunlik haydash tugamoqda';

  @override
  String infrDailyDriveSoonText(String limit, String time) {
    return '$limit limitigacha $time qoldi.';
  }

  @override
  String get infrExtensionInUseTitle => '10 soatgacha uzaytirish davom etmoqda';

  @override
  String infrExtensionInUseText(int count) {
    return 'Bu hafta qoladigan uzaytirishlar: $count.';
  }

  @override
  String get infrShiftExceededTitle => 'Ish kuni oshib ketdi';

  @override
  String infrShiftExceededText(String limit, String time) {
    return 'Smena $limit dan $time ga uzun. Kunlik dam olishni boshlang.';
  }

  @override
  String get infrShiftSoonTitle => 'Tez orada ish kuni tugaydi';

  @override
  String infrShiftSoonText(String time) {
    return 'Kunlik dam olishni kechi bilan $time ichida boshlang.';
  }

  @override
  String get infrWeeklyDriveExceededTitle => 'Haftalik haydash oshib ketdi';

  @override
  String infrWeeklyDriveExceededText(String limit, String time) {
    return '$limit dan $time ga oshdi.';
  }

  @override
  String get infrWeeklyDriveSoonTitle => 'Haftalik haydash tugamoqda';

  @override
  String infrWeeklyDriveSoonText(String limit, String time) {
    return '$limit gacha $time qoldi.';
  }

  @override
  String get infrFortnightDriveExceededTitle =>
      'Ikki haftalik haydash oshib ketdi';

  @override
  String infrFortnightDriveExceededText(String limit, String time) {
    return '$limit dan $time ga oshdi.';
  }

  @override
  String get infrFortnightDriveSoonTitle => 'Ikki haftalik haydash tugamoqda';

  @override
  String infrFortnightDriveSoonText(String limit, String time) {
    return '$limit gacha $time qoldi.';
  }

  @override
  String get infrWeeklyRestOverdueTitle => 'Haftalik dam olish kechikdi';

  @override
  String infrWeeklyRestOverdueText(String time) {
    return 'Oldingi haftalik dam olishdan 144 soatdan koʻp vaqt oʻtdi — $time ga.';
  }

  @override
  String get infrWeeklyRestSoonTitle => 'Tez orada haftalik dam olish';

  @override
  String infrWeeklyRestSoonText(String time) {
    return 'Haftalik dam olishni kechi bilan $time ichida boshlang.';
  }

  @override
  String get infrWeeklyRestContinueTitle => 'Dam olishni toʻxtatmang';

  @override
  String infrWeeklyRestContinueText(String time) {
    return 'Haftalik dam olish muddati oʻtdi. Dam olish haftalik boʻlishi uchun yana $time dam oling.';
  }

  @override
  String get infrCompensationSoonTitle => 'Tez orada kompensatsiya muddati';

  @override
  String infrCompensationSoonText(String time, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days kun',
      one: '$days kun',
    );
    return '$time ni kamida 9 soatlik dam olishga qoʻshing. Muddatgacha $_temp0.';
  }

  @override
  String get infrCompensationOverdueTitle => 'Kompensatsiya kechikdi';

  @override
  String infrCompensationOverdueText(String time, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days kun',
      one: '$days kun',
    );
    return 'Qisqartirilgan haftalik dam olish uchun $time kompensatsiya olinmagan. Kechikish — $_temp0.';
  }

  @override
  String get infrReducedRestsExceededTitle =>
      'Qisqartirilgan dam olishlar juda koʻp';

  @override
  String infrReducedRestsExceededText(int count) {
    return 'Haftalik dam olishdan keyin qisqartirilgan: $count, ruxsat esa 3.';
  }

  @override
  String get infrReducedWeeklyRestWithoutRightTitle =>
      'Dam olishni qisqartirib boʻlmasdi';

  @override
  String infrReducedWeeklyRestWithoutRightText(String time) {
    return 'Oxirgi haftalik dam olish toʻliq — 45 soat boʻlishi kerak edi. $time yetmadi.';
  }

  @override
  String get infrFullWeeklyRestRequiredTitle =>
      'Toʻliq haftalik dam olish kerak';

  @override
  String infrFullWeeklyRestRequiredText(String time) {
    return 'Hozir qisqartirib boʻlmaydi: toʻliq 45 soat dam oling. $time qoldi.';
  }

  @override
  String get infrCardOverdueTitle => 'Kartani oʻqish kechikdi';

  @override
  String infrCardOverdueText(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days kun',
      one: '$days kun',
    );
    return '28 kunlik muddat $_temp0 oldin oʻtdi.';
  }

  @override
  String get infrCardSoonTitle => 'Tez orada kartani oʻqish';

  @override
  String infrCardSoonText(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days kun',
      one: '$days kun',
    );
    return '$_temp0 qoldi.';
  }

  @override
  String get ferryTitle => 'Parom / poyezd';

  @override
  String get ferryHint =>
      'Dam olishni koʻpi bilan ikki marta, jami 1 soatdan oshirmay toʻxtatish mumkin. Parom yurayotganda haydash oʻzi yoqilmaydi.';

  @override
  String get ferryOn => 'parom';

  @override
  String breakHero(String limit) {
    return '$limit haydashdan keyin tanaffus';
  }

  @override
  String breakPartDone(int minutes) {
    return '$minutes daq ✓';
  }

  @override
  String breakPart(int minutes) {
    return '$minutes daq';
  }

  @override
  String breakPartLeft(int minutes) {
    return '$minutes daq — qoldi';
  }

  @override
  String breakFirstTaken(String from, String to) {
    return 'Birinchi qism olindi: $from–$to';
  }

  @override
  String get breakNone => 'Ketma-ket 45 daq yoki 15 + 30 daq tanaffus kerak.';

  @override
  String get breakSplitTitle => 'Boʻlingan tanaffus 15 + 30';

  @override
  String get breakSplitText =>
      'Avval kamida 15 daq, keyin kamida 30 daq — faqat shu tartibda. Qismlar oʻzi hisoblanadi.';

  @override
  String get breakStart => 'Tanaffusni boshlash';

  @override
  String get breakOngoing => 'Tanaffus davom etmoqda';

  @override
  String get weeklyStartBy => 'Kechiktirmay boshlang';

  @override
  String weeklyInTime(String left) {
    return '$left dan keyin — ish haftasi tugaydi (144 soat)';
  }

  @override
  String weeklyOverdue(String time) {
    return '$time ga kechikdi';
  }

  @override
  String get weeklyOngoing => 'Haftalik dam olish davom etmoqda';

  @override
  String get weeklyUnknown =>
      'Oldingi haftalik dam olish haqida maʼlumot yoʻq. Muddat 24 soatdan ortiq dam olishdan keyin paydo boʻladi.';

  @override
  String get weeklyNext => 'Keyingi dam olish';

  @override
  String get weeklyFull => 'Toʻliq';

  @override
  String get weeklyFullHint => 'kabinada emas';

  @override
  String get weeklyReduced => 'Qisqartirilgan';

  @override
  String get weeklyReducedYes => 'mumkin · kompensatsiya bilan';

  @override
  String get weeklyReducedNo => 'mumkin emas — toʻliq kerak';

  @override
  String get weeklyHistory => 'Tarix';

  @override
  String weeklyPrevious(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'full': 'toʻliq',
      'reduced': 'qisqartirilgan',
      'other': 'yetarli emas',
    });
    return 'Oldingi · $_temp0';
  }

  @override
  String get weeklyNow => 'hozir';

  @override
  String get weeklyCompensation => 'Kompensatsiya qarzi';

  @override
  String get weeklyCompensationNone => 'yoʻq';

  @override
  String weeklyCompensationValue(String time, String date) {
    return '$time, muddat $date';
  }

  @override
  String weeklyCompensationFor(String date) {
    return '$date dagi dam olish uchun';
  }

  @override
  String weeklyTwoReducedNote(String debt, String total) {
    return 'Ketma-ket ikkita qisqartirilgan — bitta qarz $debt. U toʻliq, keyingi haftalik dam olishdan bevosita oldin olinadi: birgalikda $total uzluksiz dam olish.';
  }

  @override
  String weeklyCompensationForTwo(String first, String second) {
    return '$first va $second dagi dam olishlar uchun';
  }

  @override
  String compensationTogetherWith(String date) {
    return '$date dagi dam olish bilan birga';
  }

  @override
  String get weeklyMobilityOn =>
      'Mobillik paketi: xalqaro reysda ketma-ket ikkita qisqartirilgan haftalik dam olish mumkin, agar ikkalasi ham firma mamlakatidan tashqarida boʻlsa. Kompensatsiya uchinchi hafta oxirigacha olinadi.';

  @override
  String get weeklyMobilityOff =>
      'Qisqartirilgan haftalik dam olish kompensatsiyasi uchinchi hafta oxirigacha kamida 9 soatlik dam olishga qoʻshiladi.';

  @override
  String get weeklyStartRest => 'Dam olishni boshlash';

  @override
  String get countryTitle => 'Mamlakatni tanlash';

  @override
  String countryChip(String start, String end) {
    return 'Boshlanish mamlakati $start, yakuniy $end. Oʻzgartirish';
  }

  @override
  String countryChipNoEnd(String start) {
    return 'Boshlanish mamlakati $start, yakuniy tanlanmagan. Oʻzgartirish';
  }

  @override
  String get countryChipNone => 'Smena mamlakati tanlanmagan. Tanlash';

  @override
  String countryStartTab(String code) {
    return 'Boshlanish · $code';
  }

  @override
  String countryEndTab(String code) {
    return 'Yakun · $code';
  }

  @override
  String get countryNextShift => 'Keyingi smena mamlakati';

  @override
  String get countrySearch => 'Mamlakat yoki kod';

  @override
  String get countryFrequent => 'Koʻp ishlatiladigan';

  @override
  String get countryClearEnd => 'Koʻrsatmaslik';

  @override
  String get countryNotFound => 'Hech narsa topilmadi';

  @override
  String get countryFooter =>
      'Smena boshlanishi va yakuni mamlakatini haydovchi taxografga kiritadi.';

  @override
  String countryName(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'A': 'Avstriya',
      'AL': 'Albaniya',
      'AND': 'Andorra',
      'ARM': 'Armaniston',
      'AZ': 'Ozarbayjon',
      'B': 'Belgiya',
      'BG': 'Bolgariya',
      'BIH': 'Bosniya va Gersegovina',
      'BY': 'Belarus',
      'CH': 'Shveysariya',
      'CY': 'Kipr',
      'CZ': 'Chexiya',
      'D': 'Germaniya',
      'DK': 'Daniya',
      'E': 'Ispaniya',
      'EST': 'Estoniya',
      'F': 'Fransiya',
      'FIN': 'Finlyandiya',
      'FL': 'Lixtenshteyn',
      'GE': 'Gruziya',
      'GR': 'Gretsiya',
      'H': 'Vengriya',
      'HR': 'Xorvatiya',
      'I': 'Italiya',
      'IRL': 'Irlandiya',
      'IS': 'Islandiya',
      'KZ': 'Qozogʻiston',
      'L': 'Lyuksemburg',
      'LT': 'Litva',
      'LV': 'Latviya',
      'M': 'Malta',
      'MC': 'Monako',
      'MD': 'Moldova',
      'MK': 'Shimoliy Makedoniya',
      'MNE': 'Chernogoriya',
      'N': 'Norvegiya',
      'NL': 'Niderlandiya',
      'P': 'Portugaliya',
      'PL': 'Polsha',
      'RO': 'Ruminiya',
      'RSM': 'San-Marino',
      'RUS': 'Rossiya',
      'S': 'Shvetsiya',
      'SK': 'Slovakiya',
      'SLO': 'Sloveniya',
      'SRB': 'Serbiya',
      'TJ': 'Tojikiston',
      'TM': 'Turkmaniston',
      'TR': 'Turkiya',
      'UA': 'Ukraina',
      'UK': 'Buyuk Britaniya',
      'UZ': 'Oʻzbekiston',
      'V': 'Vatikan',
      'other': '$code',
    });
    return '$_temp0';
  }

  @override
  String get journalExport => 'Hisobotni eksport qilish';

  @override
  String get journalCurrent => 'joriy';

  @override
  String get journalDriving => 'Haydash';

  @override
  String get journalFortnight => '2 haftada';

  @override
  String journalOf(int limit) {
    return '$limit dan';
  }

  @override
  String get journalCollapsedDriving => 'haydash';

  @override
  String journalWeekSpoken(String range, String driving, String fortnight) {
    return 'Hafta $range. Haydash $driving, limit 56 soat, ikki haftada $fortnight, limit 90 soat';
  }

  @override
  String get journalShift => 'Smena';

  @override
  String get journalWeeklyShort => 'haft.';

  @override
  String get journalOngoing => 'davom etmoqda';

  @override
  String get journalManual => 'qoʻlda';

  @override
  String get journalAddShift => 'Smena';

  @override
  String get journalAddShiftSpoken => 'Smena qoʻshish';

  @override
  String get journalEmpty =>
      'Hozircha smenalar yoʻq. Bosh ekranda rejimni almashtiring yoki smenani qoʻlda qoʻshing.';

  @override
  String restStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'full': 'toʻliq',
      'reduced': 'qisqartirilgan',
      'other': 'yetarli emas',
    });
    return '$_temp0';
  }

  @override
  String journalWeeklyRest(String status) {
    return 'Haftalik dam olish · $status';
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
    return '$date, $route, $time. Haydash $driving, smena $span, dam olish $rest';
  }

  @override
  String get journalRestNone => 'yoʻq';

  @override
  String get journalRestWeekly => 'haftalik';

  @override
  String get journalLoadError =>
      'Jurnalni ochib boʻlmadi. Ilovani qayta ishga tushiring — yordam bermasa, «Yana» orqali bizga yozing.';

  @override
  String get dayTitle => 'Smena';

  @override
  String get daySummary => 'Yakunlar';

  @override
  String get dayBreaks => 'Tanaffuslar';

  @override
  String get dayContinuousAtEnd => 'Smena oxirida uzluksiz';

  @override
  String get dayRestAfter => 'Smenadan keyingi dam olish';

  @override
  String dayRestKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'daily': 'Kunlik',
      'weekly': 'Haftalik',
      'other': 'Boshlanmagan',
    });
    return '$_temp0';
  }

  @override
  String get daySplitRest => 'boʻlingan 3 + 9';

  @override
  String get dayNotes => 'Izohlar';

  @override
  String get dayEdit => 'Smenani oʻzgartirish';

  @override
  String get dayNotFound => 'Bu smena jurnalda endi yoʻq.';

  @override
  String dayRestUntil(String time) {
    return '$time gacha';
  }

  @override
  String get dayHoursTitle => 'Soatlar boʻyicha';

  @override
  String dayHoursSpoken(String start, String end) {
    return 'Smena diagrammasi soatlar boʻyicha, $start dan $end gacha';
  }

  @override
  String get dayHoursFromCard => 'Haydovchi kartasidan';

  @override
  String get dayProblemsTitle => 'Smenadagi qoidabuzarliklar';

  @override
  String get dayProblemsNone => 'Qoidabuzarlik yoʻq';

  @override
  String get dayProblemsError => 'Qoidabuzarliklarni hisoblab boʻlmadi.';

  @override
  String dayProblemSince(String time) {
    return '$time dan';
  }

  @override
  String get dayRecords => 'Barcha yozuvlar';

  @override
  String get save => 'Saqlash';

  @override
  String get cancel => 'Bekor qilish';

  @override
  String get done => 'Tayyor';

  @override
  String get delete => 'Oʻchirish';

  @override
  String get unitHours => 'soat';

  @override
  String get unitMinutes => 'daq';

  @override
  String get pickerHours => 'Soatlar';

  @override
  String get pickerMinutes => 'Daqiqalar';

  @override
  String get pickerTime => 'Vaqt';

  @override
  String get pickerPrevMonth => 'Oldingi oy';

  @override
  String get pickerNextMonth => 'Keyingi oy';

  @override
  String pickerRange(String min, String max) {
    return '$min dan $max gacha mumkin';
  }

  @override
  String get shiftNewTitle => 'Yangi smena';

  @override
  String get shiftSection => 'Smena';

  @override
  String get shiftStart => 'Boshlanish';

  @override
  String get shiftEnd => 'Yakun';

  @override
  String get shiftOnRoad => 'yoʻlda';

  @override
  String get shiftChoose => 'Tanlash';

  @override
  String get shiftNowOngoing => 'Hozir (davom etmoqda)';

  @override
  String get shiftDuration => 'Davomiylik';

  @override
  String get shiftNowSuffix => 'hozir';

  @override
  String shiftCountrySpoken(String side, String code) {
    return '$side: mamlakat $code. Oʻzgartirish';
  }

  @override
  String shiftDateSpoken(String side, String date, String time) {
    return '$side: $date, $time. Oʻzgartirish';
  }

  @override
  String get shiftDriving => 'Haydash';

  @override
  String get shiftPerDay => 'Kun davomida';

  @override
  String get shiftLiveContinuous => 'tanaffuslar boʻyicha hisoblanadi';

  @override
  String get shiftDrivingAfterRest =>
      'avval smenadan keyingi dam olishni tanlang';

  @override
  String get shiftRestNone => 'Boshlanmagan';

  @override
  String get shiftRestDaily => 'Kunlik';

  @override
  String get shiftRestWeekly => 'Haftalik';

  @override
  String get shiftSplit => 'Boʻlingan dam olish 3 + 9';

  @override
  String get shiftSplitHint => 'Avval 3 soat, keyin 9 soat';

  @override
  String shiftRestUntilNext(String when) {
    return 'Smena boshlanishigacha: $when';
  }

  @override
  String get shiftRestAutoHint => 'Keyingi smena boshlanguncha davom etadi';

  @override
  String get shiftRestCountsWeekly =>
      '24 soatdan boshlab dam olish haftalik hisoblanadi';

  @override
  String get shiftNotesHint => 'Masalan: parom, yuklashni kutish';

  @override
  String get shiftDelete => 'Smenani oʻchirish';

  @override
  String get shiftDeleteTitle => 'Smena oʻchirilsinmi?';

  @override
  String get shiftDeleteManual => 'Smena jurnaldan oʻchiriladi.';

  @override
  String get shiftDeleteRecorded =>
      'Bu smenaning barcha rejimlari oʻchadi. Ularni qaytarib boʻlmaydi.';

  @override
  String get shiftErrStartCountry => 'Smena boshlanish mamlakatini tanlang';

  @override
  String get shiftErrEndCountry => 'Smena yakuniy mamlakatini koʻrsating';

  @override
  String get shiftErrEndBeforeStart => 'Smena yakuni boshlanishidan oldin';

  @override
  String get shiftErrFuture => 'Smena vaqti kelajakda boʻlishi mumkin emas';

  @override
  String get shiftErrTooLong => 'Smena 30 soatdan uzun — sanalarni tekshiring';

  @override
  String get shiftErrDrivingTooLong => 'Haydash smena davomiyligidan koʻp';

  @override
  String get shiftErrContinuous => 'Uzluksiz haydash kunlikdan koʻp';

  @override
  String shiftErrOverlap(String range) {
    return '$range smenasi bilan ustma-ust tushadi';
  }

  @override
  String get shiftErrNotLast =>
      'Bu smenadan keyin boshqalari bor — undan keyingi dam olishni tanlang';

  @override
  String get shiftSaveFailed => 'Saqlab boʻlmadi. Qayta urinib koʻring.';

  @override
  String get shiftSavedViolations => 'Smena saqlandi. Qoidabuzarliklar bor';

  @override
  String get shiftSavedViolationsText =>
      'Vaqtni tekshiring. Agar hammasi shunday boʻlgan boʻlsa, qoidabuzarliklar jurnal va hisobotga tushadi.';

  @override
  String get gotIt => 'Tushunarli';

  @override
  String get shiftLiveHint =>
      'Smena rejimlardan tuzilgan. Boshlanish, yakun yoki haydashni oʻzgartirsangiz, rejimlar suriladi.';

  @override
  String get shiftConvertHint =>
      'Vaqt, haydash yoki dam olishni oʻzgartirdingiz — smena vaqt boʻyicha rejimlarsiz, jami sifatida saqlanadi.';

  @override
  String get shiftLiveConvertHint =>
      'Haydash jami sifatida kiritildi — smena vaqt boʻyicha rejimlarsiz saqlanadi. Undan keyingi dam olish davom etadi.';

  @override
  String shiftEndNowHint(String time) {
    return 'Smena $time da tugaydi, keyin dam olish boshlanadi.';
  }

  @override
  String get shiftResumeHint =>
      'Smenadan keyingi dam olish oʻchadi va smena davom etadi.';

  @override
  String shiftOngoingHint(String time, String mode) {
    return 'Smena $time dan joriy boʻladi, rejim — «$mode». Hozir boshqasi boʻlsa, bosh ekranda almashtiring.';
  }

  @override
  String get shiftUnsavedTitle => 'Oʻzgarishlar saqlansinmi?';

  @override
  String get shiftUnsavedText => 'Saqlanmasa, oʻzgarishlar yoʻqoladi.';

  @override
  String get shiftDiscard => 'Saqlamaslik';

  @override
  String get shiftDateTimeTitle => 'Smena sanasi va vaqti';

  @override
  String driveEditSubtitle(String date) {
    return 'Tuzatish · $date';
  }

  @override
  String get driveEditComputed => 'Rejimlar boʻyicha hisoblangan';

  @override
  String driveEditDiff(String diff) {
    return 'Hisobga nisbatan $diff.';
  }

  @override
  String get driveEditNoChange => 'Vaqt oʻzgarmagan.';

  @override
  String get driveEditHint =>
      'Rejimni vaqtida almashtirmadingizmi? Shu yerda tuzating — limitlar qayta hisoblanadi.';

  @override
  String get driveEditNoDrive =>
      'Bu smenada hali haydash boʻlmagan — tuzatadigan narsa yoʻq.';

  @override
  String get breakCorrection => 'Tuzatish';

  @override
  String get breakCurrentDuration => 'Joriy tanaffus';

  @override
  String get breakLastDuration => 'Oxirgi tanaffus';

  @override
  String get breakNoBreak =>
      'Bu smenada hali tanaffus boʻlmagan — tuzatadigan narsa yoʻq.';

  @override
  String get breakEditHint =>
      'Farqni qoʻshni rejim oladi, limitlar qayta hisoblanadi.';

  @override
  String get workdayChangeStart => 'Smena boshlanishini oʻzgartirish';

  @override
  String get weeklyAddManually => 'Qoʻlda koʻrsatish';

  @override
  String get exportPeriod => 'Davr';

  @override
  String get exportWeek => 'Shu hafta';

  @override
  String get exportTwoWeeks => '2 hafta';

  @override
  String get exportDays28 => '28 kun';

  @override
  String get exportDays56 => '56 kun';

  @override
  String get exportCustom => 'Oʻz davringiz';

  @override
  String get exportFrom => 'Boshlanish kuni';

  @override
  String get exportTo => 'Oxirgi kun';

  @override
  String exportFromDay(String date) {
    return '$date dan';
  }

  @override
  String exportToDay(String date) {
    return '$date gacha';
  }

  @override
  String get exportFormat => 'Format';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportCsv => 'CSV · jadval';

  @override
  String get exportPdfHint =>
      'Hisobot taxograf va haydovchi kartasi maʼlumotlari oʻrnini bosmaydi.';

  @override
  String get exportCsvHint =>
      'Rejim yozuvlari qatorma-qator, vaqt UTC boʻyicha — Excel va hisob dasturlari uchun.';

  @override
  String get exportLanguage => 'Hisobot tili';

  @override
  String get exportNotes => 'Mamlakatlar va izohlar';

  @override
  String get exportCreate => 'Hisobot yaratish';

  @override
  String exportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count smena',
      one: '$count smena',
    );
    return 'Hisobotda $_temp0';
  }

  @override
  String get exportEmpty => 'Tanlangan davrda smenalar yoʻq.';

  @override
  String get exportFailed =>
      'Hisobotni yaratib boʻlmadi. Qayta urinib koʻring.';

  @override
  String exportRangeSpoken(String from, String to) {
    return 'Davr $from dan $to gacha';
  }

  @override
  String get reportTitle => 'Haydash va dam olish vaqti hisoboti';

  @override
  String get reportSubtitle => 'YeI 561/2006 Reglamenti va AETR Kelishuvi';

  @override
  String get reportDriver => 'Haydovchi';

  @override
  String get reportCard => 'Haydovchi kartasi';

  @override
  String get reportVehicle => 'Davlat raqami';

  @override
  String get reportCompany => 'Tashuvchi';

  @override
  String get reportPeriod => 'Davr';

  @override
  String get reportGenerated => 'Yaratildi';

  @override
  String reportTimezone(String zone) {
    return 'Vaqt — telefon vaqt mintaqasi boʻyicha ($zone). Hisobot kunlari va haftalari — UTC boʻyicha, hafta dushanba 00:00 dan, taxografdagidek.';
  }

  @override
  String get reportDate => 'Sana';

  @override
  String get reportStart => 'Boshlanish';

  @override
  String get reportEnd => 'Yakun';

  @override
  String get reportCountries => 'Mamlakatlar';

  @override
  String get reportDriving => 'Haydash';

  @override
  String get reportWork => 'Ish';

  @override
  String get reportAvailability => 'Tayyor.';

  @override
  String get reportBreaks => 'Tanaffuslar';

  @override
  String get reportSpan => 'Smena';

  @override
  String get reportRestAfter => 'Keyin dam olish';

  @override
  String get reportNotes => 'Izohlar';

  @override
  String reportWeek(String range) {
    return 'Hafta $range';
  }

  @override
  String reportWeekTotal(String driving, String fortnight) {
    return 'Jami: haydash $driving, limit 56 soat · 2 haftada $fortnight, limit 90 soat';
  }

  @override
  String get reportViolations => 'Qoidabuzarliklar';

  @override
  String get reportNoViolations => 'Jurnal boʻyicha qoidabuzarliklar yoʻq.';

  @override
  String reportViolationDrive(String date, String time) {
    return '$date: kunlik haydash $time — 10 soatdan koʻp';
  }

  @override
  String reportViolationSpan(String date, String time, int limit) {
    return '$date: ish kuni $time — $limit soatdan koʻp';
  }

  @override
  String reportViolationRest(String date, String time) {
    return '$date: smenadan keyingi dam olish $time — yetarli emas';
  }

  @override
  String reportViolationDayDrive(String date, String time, int parts) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$parts smenada',
      one: '$parts smenada',
    );
    return '$date: kunlik haydash $time $_temp0 — 10 soatdan koʻp';
  }

  @override
  String reportViolationDaySpan(
    String date,
    String time,
    int limit,
    String rest,
  ) {
    return '$date: ish kuni $time — $limit soatdan koʻp. Smenalar orasidagi dam olish $rest, kamida 9 soat kerak';
  }

  @override
  String reportViolationWeek(String range, String time) {
    return 'Hafta $range: haydash $time — 56 soatdan koʻp';
  }

  @override
  String reportViolationFortnight(String range, String time) {
    return 'Hafta $range: ikki haftada $time — 90 soatdan koʻp';
  }

  @override
  String get reportMarks => 'Belgilar';

  @override
  String get reportMarkWarn =>
      '! — haydashni 10 soatgacha uzaytirish, 13 soatdan uzun ish kuni yoki qisqartirilgan dam olish';

  @override
  String get reportMarkBad => '!! — qoidabuzarlik';

  @override
  String get reportMarkManual => '* — smena qoʻlda yakunlar bilan kiritilgan';

  @override
  String get reportDisclaimer =>
      'Hisobot haydovchining TachoGo ilovasidagi yozuvlari asosida tuzilgan. Bu rasmiy yozuv emas: taxograf va haydovchi kartasi maʼlumotlari oʻrnini bosmaydi.';

  @override
  String get reportSignature => 'Haydovchi imzosi';

  @override
  String reportPage(int page, int pages) {
    return '$page-bet / $pages';
  }

  @override
  String get openSystemSettings => 'Sozlamalarni ochish';

  @override
  String get settingsGeneral => 'Umumiy';

  @override
  String get settingsLanguage => 'Til';

  @override
  String get settingsLanguageSystem => 'Telefondagidek';

  @override
  String get settingsTheme => 'Koʻrinish';

  @override
  String get themeSystem => 'Tizim';

  @override
  String get themeLight => 'Yorugʻ';

  @override
  String get themeDark => 'Qorongʻi';

  @override
  String get settingsRules => 'Qoidalar';

  @override
  String get settingsTachograph => 'Mashinadagi taxograf';

  @override
  String get tachographDigital => 'Raqamli';

  @override
  String get tachographAnalog => 'Analog';

  @override
  String get settingsMobility => 'Mobillik paketi';

  @override
  String get settingsMobilityHint =>
      'Xalqaro tashuvlarda ketma-ket ikkita qisqartirilgan haftalik dam olish';

  @override
  String get settingsCrew => 'Ikki haydovchili ekipaj';

  @override
  String get settingsCrewHint =>
      'Smena boshlanganidan 30 soat ichida 9 soatlik kunlik dam olish';

  @override
  String get settingsNotifications => 'Bildirishnomalar';

  @override
  String get settingsWarnLead => 'Limitlar haqida ogohlantirish';

  @override
  String get settingsWarnLeadHint => 'Tanaffus, kun oxiri, haydash';

  @override
  String get settingsWarnLeadGroup => 'Oldindan ogohlantirish';

  @override
  String leadMinutes(int minutes) {
    return '$minutes daq';
  }

  @override
  String leadHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours soat',
      one: '$hours soat',
    );
    return '$_temp0';
  }

  @override
  String get notifyBreak => 'Tanaffus';

  @override
  String get notifyShiftEnd => 'Ish kuni oxiri';

  @override
  String get notifyShiftEndHint => 'Kunlik va haftalik dam olish';

  @override
  String get notifyDriving => 'Haydash limiti';

  @override
  String get notifyCard => 'Kartani oʻqish';

  @override
  String get notifyCardHint => 'Har 28 kunda';

  @override
  String get notifyCardLead => 'Oldindan ogohlantirish';

  @override
  String get notifyCardLeadGroup =>
      'Kartani oʻqish haqida oldindan ogohlantirish';

  @override
  String leadDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days kun',
      one: '$days kun',
    );
    return '$_temp0';
  }

  @override
  String get notifyAllow => 'Bildirishnomalarga ruxsat berish';

  @override
  String get notifyDenied =>
      'Bildirishnomalar telefon sozlamalarida oʻchirilgan';

  @override
  String get notifyAllowed => 'Bildirishnomalarga ruxsat berilgan';

  @override
  String get notifyChannelLimits => 'Limitlar va qoidabuzarliklar';

  @override
  String get notifyChannelLimitsHint =>
      'Tanaffus, ish kuni oxiri, haydash, haftalik dam olish, karta';

  @override
  String get notifyChannelRest => 'Dam olish toʻldi';

  @override
  String get notifyChannelRestHint =>
      'Tanaffus hisoblandi, kunlik va haftalik dam olish toʻldi';

  @override
  String get notifyBreakTakenTitle => 'Tanaffus hisoblandi';

  @override
  String notifyBreakTakenText(int required, String time) {
    return '$required daq toʻldi — yana $time haydash mumkin.';
  }

  @override
  String get notifyDailyRestTakenTitle => 'Kunlik dam olish toʻldi';

  @override
  String notifyDailyRestTakenText(String limit) {
    return 'Toʻliq dam olish $limit — smenani boshlash mumkin.';
  }

  @override
  String get notifyWeeklyRestTakenTitle => 'Haftalik dam olish toʻldi';

  @override
  String notifyWeeklyRestTakenText(String limit) {
    return 'Toʻliq dam olish $limit — yangi ish haftasini boshlash mumkin.';
  }

  @override
  String get serviceChannel => 'Haydashni avtoaniqlash';

  @override
  String get serviceChannelHint =>
      'Avtoaniqlash ishlayotganda joriy rejim va taymerlar';

  @override
  String get serviceStarted => 'Haydashni avtoaniqlash yoqilgan';

  @override
  String serviceModeTitle(String mode, String time) {
    return '$mode · $time';
  }

  @override
  String get serviceTeamTitle => 'Mashina ketmoqda';

  @override
  String serviceTeamText(String time) {
    return 'Rulda sizmisiz? Haydash $time dan';
  }

  @override
  String get serviceSuggestTitle => 'Ketayotganga oʻxshaysiz';

  @override
  String serviceSuggestText(String time) {
    return 'Haydashni $time dan yoqamizmi? Dam olish toʻxtaydi';
  }

  @override
  String serviceDriving(String untilBreak, String dayLeft) {
    return 'Tanaffusgacha $untilBreak · bugunga $dayLeft qoldi';
  }

  @override
  String serviceDrivingOver(String time) {
    return 'Tanaffus kerak: $time ga oshdi';
  }

  @override
  String serviceBreakLeft(String time) {
    return 'Toʻliq tanaffusgacha $time';
  }

  @override
  String serviceBreakDone(String time) {
    return 'Tanaffus hisoblandi, $time haydash mumkin';
  }

  @override
  String serviceWorkday(String time, String limit) {
    return 'Ish kuni $time / $limit';
  }

  @override
  String serviceRestLeft(String limit, String time) {
    return 'Toʻliq dam olishgacha ($limit): $time';
  }

  @override
  String get serviceDailyRestDone => 'Toʻliq kunlik dam olish toʻldi';

  @override
  String get serviceWeeklyRestDone => 'Toʻliq haftalik dam olish toʻldi';

  @override
  String get serviceNotStartedText => 'Mashina yurganda haydash oʻzi yoqiladi';

  @override
  String get serviceNoModeText => 'TachoGo’ni oching va rejimni tanlang';

  @override
  String get autoTitle => 'Haydashni avtoaniqlash';

  @override
  String get autoSwitch => 'Haydashni GPS orqali aniqlash';

  @override
  String get autoSwitchHint =>
      'Yurdingiz — haydash, toʻxtadingiz — boshqa ish. Faqat tezlik kerak: koordinatalar saqlanmaydi.';

  @override
  String get autoAfterStop => 'Toʻxtagandan keyin';

  @override
  String get autoAfterStopHint => '3 daqiqa turgandan keyin';

  @override
  String get autoStartFromRest => 'Dam olishdan keyin darhol haydash';

  @override
  String get autoStartFromRestHint =>
      'Aks holda avval soʻraymiz: balki yoʻlovchi boʻlib ketayotgandirsiz';

  @override
  String get autoBattery => 'Batareyani tejash';

  @override
  String get autoBatteryLimited =>
      'Avtoaniqlashni toʻxtatishi mumkin. TachoGo’ni tejash roʻyxatidan chiqaring';

  @override
  String get autoBatteryOk => 'Fonda ishlashga xalal bermaydi';

  @override
  String get autoAutostart => 'Avtoishga tushirish va fonda ishlash';

  @override
  String get autoAutostartHint =>
      'Xiaomi, Huawei, Honor, Oppo, Vivo, Samsung: ruxsat bering, aks holda telefon avtoaniqlashni toʻxtatadi';

  @override
  String get autoBlockedService =>
      'Telefonda geolokatsiya oʻchirilgan. Haydashni aniqlash uchun uni yoqing.';

  @override
  String get autoBlockedDenied =>
      'Geolokatsiyaga ruxsatsiz haydashni aniqlab boʻlmaydi. Faqat tezlik kerak — koordinatalar saqlanmaydi.';

  @override
  String get autoBlockedForever =>
      'Geolokatsiyaga ruxsat taqiqlangan. Uni telefon sozlamalarida bering: Geolokatsiya → «Ilovadan foydalanganda».';

  @override
  String get autoNoAccess =>
      'Geolokatsiyaga ruxsat yoʻq — avtoaniqlash ishlamaydi. Uni telefon sozlamalarida bering.';

  @override
  String get autoEnable => 'Avtoaniqlashni yoqish';

  @override
  String get autoEnabled => 'Avtoaniqlash yoqilgan';

  @override
  String get settingsData => 'Maʼlumotlar';

  @override
  String get settingsExport => 'Hisobotni eksport qilish';

  @override
  String get settingsExportFormats => 'PDF · CSV';

  @override
  String get settingsAnalytics => 'Anonim statistika';

  @override
  String get settingsAnalyticsHint =>
      'Haydovchilar qaysi ekranlarni ochadi — ilovani yaxshilash uchun. Koordinatalar, ismlar va karta raqamlarisiz.';

  @override
  String get settingsClear => 'Barcha maʼlumotlarni tozalash';

  @override
  String get clearTitle => 'Barcha maʼlumotlar tozalansinmi?';

  @override
  String get clearText =>
      'Rejimlar jurnali, smenalar, mamlakatlar, izohlar va karta oʻqishlari oʻchadi. Ularni qaytarib boʻlmaydi. Sozlamalar qoladi.';

  @override
  String get clearConfirm => 'Tozalash';

  @override
  String get clearDone => 'Maʼlumotlar oʻchirildi';

  @override
  String onbStep(int step, int count) {
    return '$step-qadam / $count';
  }

  @override
  String get onbWelcomeTitle => 'Yana qancha haydash mumkinligini biling';

  @override
  String get onbWelcomeText =>
      'Haydash, tanaffus va dam olishni YeI va AETR qoidalari boʻyicha hisoblaymiz va limitlar haqida oldindan ogohlantiramiz.';

  @override
  String get onbStart => 'Boshlash';

  @override
  String get onbNext => 'Keyingi';

  @override
  String get onbDone => 'Tayyor';

  @override
  String get onbModesTitle => 'Toʻrt rejim — taxografdagidek';

  @override
  String get onbModesText =>
      'Rejimni asosiy ekrandagi tugmalar bilan almashtiring. Taymerlar oʻzi hisoblaydi — ilova yopiq boʻlsa ham.';

  @override
  String get onbModeDriving => 'Mashina harakatda, rulda siz.';

  @override
  String get onbModeWork =>
      'Yuklash, mashinani koʻrikdan oʻtkazish, hujjatlar.';

  @override
  String get onbModeAvailability =>
      'Kutish: yuklash navbati, chegara, ikkinchi haydovchi rulda.';

  @override
  String get onbModeRest =>
      'Tanaffus va dam olish. Smena oxirida — «Kunni yakunlash».';

  @override
  String get onbSetupTitle => 'Bir nechta sozlama';

  @override
  String get onbSetupText =>
      'Ularni keyinroq sozlamalarda oʻzgartirish mumkin.';

  @override
  String get onbMobilityHint => 'Xalqaro reyslarda yursangiz, yoqing';

  @override
  String onbNotifyText(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes daqiqa',
      one: '$minutes daqiqa',
    );
    return 'Tanaffus va ish kuni oxiridan $_temp0 oldin ogohlantiramiz — ilova yopiq boʻlsa ham.';
  }

  @override
  String get onbAutoText =>
      'Yurdingiz — haydashni yoqamiz, toʻxtadingiz — boshqa ishni. Dam olishdan keyin avval soʻraymiz. Faqat GPS tezligini olamiz: koordinatalar saqlanmaydi va hech qayerga yuborilmaydi.';

  @override
  String get onbAutoLater => 'Keyinroq sozlamalarda yoqish mumkin.';

  @override
  String languageButton(String language) {
    return 'Til: $language';
  }

  @override
  String get vehicleVan => 'Furgon 2,5–3,5 t';

  @override
  String get onbRulesTitle => 'Asosiy qoidalar';

  @override
  String get onbRulesText =>
      'Yuk mashinalari, avtobuslar va furgonlar uchun umumiy.';

  @override
  String get onbRulesMore =>
      'Barcha qoidalar izohlar bilan — «Yana» → «Yoʻriqnoma va qoidalar».';

  @override
  String get guideTitle => 'Yoʻriqnoma va qoidalar';

  @override
  String get guideHowTo => 'Qanday foydalanish';

  @override
  String get guideStep1 =>
      'Rejimni asosiy ekrandagi tugmalar bilan almashtiring: haydash, dam olish, ish yoki tayyorlik.';

  @override
  String get guideStep2 =>
      'Smena boshlanishi va yakuni mamlakatini koʻrsating — taxografdagidek.';

  @override
  String get guideStep3 =>
      'Tanaffus va kun oxiri haqida oldindan ogohlantiramiz. Xato qildingizmi? Vaqtni tuzatish mumkin.';

  @override
  String get guideRules => 'YeI va AETR qoidalari';

  @override
  String get guideContinuous => 'Uzluksiz haydash';

  @override
  String guideContinuousText(String full, String first, String second) {
    return 'Keyin $full tanaffus. Boʻlish mumkin: avval $first, keyin $second.';
  }

  @override
  String get guideDailyDriving => 'Kunlik haydash';

  @override
  String guideDailyDrivingText(String extended) {
    return 'Haftada ikki marta $extended gacha mumkin.';
  }

  @override
  String get guideWeeklyDriving => 'Haftalik haydash';

  @override
  String guideWeeklyDrivingText(String fortnight) {
    return 'Istalgan ketma-ket ikki haftada — koʻpi bilan $fortnight.';
  }

  @override
  String get guideDailyRest => 'Kunlik dam olish';

  @override
  String guideDailyRestText(String reduced, String first, String second) {
    return 'Haftalik dam olishlar orasida uni $reduced gacha qisqartirish mumkin — uch martagacha. Boʻlish ham mumkin: $first + $second.';
  }

  @override
  String get guideWorkday => 'Ish kuni';

  @override
  String guideWorkdayText(String window, String regular, String reduced) {
    return 'Smena dam olish bilan birga $window ga sigʻadi: toʻliq dam olishdan oldin $regular, qisqartirilgandan oldin $reduced.';
  }

  @override
  String guideWorkdaySpoken(int first, int second) {
    String _temp0 = intl.Intl.pluralLogic(
      second,
      locale: localeName,
      other: '$second soat',
      one: '$second soat',
    );
    return '$first yoki $_temp0';
  }

  @override
  String get guideWeeklyRest => 'Haftalik dam olish';

  @override
  String guideWeeklyRestText(String reduced) {
    return 'Qisqartirilgani — $reduced, uchinchi hafta oxirigacha kompensatsiya bilan. Toʻliq dam olishni kabinada oʻtkazib boʻlmaydi.';
  }

  @override
  String get guideWorkWeek => 'Ish haftasi';

  @override
  String guideWorkWeekText(String period) {
    return 'Keyingi haftalik dam olish — oldingisi tugaganidan keyin koʻpi bilan 6 × $period ichida.';
  }

  @override
  String get guideCard => 'Haydovchi kartasi';

  @override
  String guideCardText(String days) {
    return 'Karta kamida ${days}da bir marta oʻqiladi.';
  }

  @override
  String get guideModes => 'Ranglar va belgilar';

  @override
  String get guideNewbie => 'Taxograf bilan birinchi marta';

  @override
  String get guideNewbieCard => 'Karta — butun smena taxografda';

  @override
  String get guideNewbieCardText =>
      'Kartani smena boshida qoʻying va oxirida chiqaring. Kartasiz nima qilganingizni — ish, tayyorlik yoki dam olishni — keyingi qoʻyishda qoʻlda kiriting.';

  @override
  String get guideNewbieApp => 'Ilova taxograf oʻrnini bosmaydi';

  @override
  String get guideNewbieAppText =>
      'Rasmiy yozuv — taxografda. Rejimni u yerda ham, bu yerda ham almashtiring — shunda taymerlar mos keladi.';

  @override
  String get guideNewbieBreak => 'Tanaffus — faqat dam olish';

  @override
  String get guideNewbieBreakText =>
      'Tanaffus vaqtida haydash va ishlash mumkin emas. Yuklash va tushirish — boshqa ish, tanaffus emas.';

  @override
  String get guideNewbieRestPlace => 'Qayerda dam olish';

  @override
  String get guideNewbieRestPlaceText =>
      'Kunlik va qisqartirilgan haftalik dam olishni mashinada oʻtkazish mumkin, agar unda yotoq joyi boʻlsa va u turgan boʻlsa. Toʻliq haftalik dam olish va kompensatsiya — faqat mashinadan tashqarida.';

  @override
  String get guideNewbieCountry => 'Mamlakatlar';

  @override
  String get guideNewbieCountryText =>
      'Mamlakat taxografga smena boshida va oxirida kiritiladi. Chegarani kesib oʻtishni ikkinchi avlod aqlli taxografi oʻzi yozadi, eskilarida mamlakat chegaradan keyingi birinchi toʻxtashda kiritiladi.';

  @override
  String guideVanText(String date) {
    return 'Qoidalar yuk mashinalari bilan bir xil. $date dan ular tirkama bilan birga 2,5 t dan ogʻir furgonlarga amal qiladi — xalqaro yuk tashish va kabotajda. Bunday furgonda — ikkinchi avlod aqlli taxografi, haydovchida — karta.';
  }

  @override
  String get guideVanCheck => 'Qoidalar reysingizga tegishlimi';

  @override
  String get guideVanTrip => 'Reys';

  @override
  String get guideVanTripHint =>
      'Kabotaj — boshqa YeI mamlakati ichida tashish';

  @override
  String get guideVanDomestic => 'Mamlakat ichida';

  @override
  String get guideVanCrossBorder => 'Chet elga yoki kabotaj';

  @override
  String get guideVanCarriage => 'Tashish';

  @override
  String get guideVanHire => 'Yollanma';

  @override
  String get guideVanOwn => 'Oʻz yuki';

  @override
  String get guideVanNonCommercial => 'Notijorat';

  @override
  String get guideVanCarriageHint =>
      'Oʻz yuki — firmangizning tovari, materiallari yoki asboblari. Notijorat — toʻlov va daromadsiz, ish bilan bogʻliq emas';

  @override
  String get guideVanMain => 'Haydash — asosiy ishingizmi?';

  @override
  String get yes => 'Ha';

  @override
  String get no => 'Yoʻq';

  @override
  String get guideVanApplies => 'Qoidalar amal qiladi';

  @override
  String get guideVanNotApply => 'Qoidalar amal qilmaydi';

  @override
  String get guideVanAppliesText =>
      'Taxograf va haydovchi kartasi kerak, limitlar — yuk mashinasidagidek.';

  @override
  String guideVanNotYetText(String date) {
    return '$date gacha furgonlar qoidalarga kirmagan.';
  }

  @override
  String get guideVanDomesticText =>
      'YeI Reglamenti mamlakat ichida furgonlarga tegishli emas. Oʻz mamlakatingiz qoidalarini tekshiring.';

  @override
  String get guideVanOwnText =>
      'Istisno: oʻz yukini tashish va haydash asosiy ish emas.';

  @override
  String get guideVanNonCommercialText =>
      'Istisno: toʻlov va daromadsiz, ish bilan bogʻliq boʻlmagan tashish.';

  @override
  String get guideVanNotes =>
      'Tirkama bilan birga 3,5 t dan ogʻir — qoidalar yuk mashinasidagidek, mamlakat ichida ham. Reys qisman YeI dan tashqarida — Ukraina, Moldova, Turkiya, Bolqonga — tashuvchidan aniqlang: yagona talqin yoʻq.';

  @override
  String get guideDisclaimer =>
      'TachoGo vaqtni rejalashtirishga yordam beradi, lekin taxograf oʻrnini bosmaydi va yuridik maslahat emas. Ilova YeI va Yevropa davlatlari hokimiyat organlari bilan bogʻliq emas. Qoidalarning rasmiy matni — YeI 561/2006 Reglamenti va AETR Kelishuvi.';

  @override
  String get guideSources => 'Qayerda tekshirish';

  @override
  String get guideOfficialText => '561/2006 Reglamentining rasmiy matni';

  @override
  String get moreAbout => 'Ilova haqida';

  @override
  String get aboutLicenses => 'Ochiq kodli dasturlar litsenziyalari';

  @override
  String get aboutLicensesHint => 'Ilova asosidagi kutubxonalar va shriftlar';

  @override
  String get moreDisclaimer =>
      'TachoGo rul ortidagi vaqt va dam olishni rejalashtirishga yordam beradi, lekin taxograf oʻrnini bosmaydi va yuridik maslahat emas. Ilova YeI va Yevropa davlatlari hokimiyat organlari bilan bogʻliq emas.';

  @override
  String get morePrivacy => 'Maxfiylik siyosati';

  @override
  String get moreTerms => 'Foydalanish shartlari';

  @override
  String linkFailed(String url) {
    return 'Brauzerni ochib boʻlmadi. Sahifa manzili: $url';
  }

  @override
  String get problemTitle => 'Muammo haqida xabar berish';

  @override
  String get problemHint =>
      'Beta versiya: hisobot ishlab chiquvchilarga yuboriladi';

  @override
  String get problemText =>
      'Hisobotga ilova versiyasi, telefon modeli, sozlamalar, ruxsatlar, bildirishnomalar jadvali va oxirgi ikki sutkadagi jurnal kiradi. Unda koordinatalar yoʻq. Pochta yoki messenjerni tanlang va nima boʻlganini yozing.';

  @override
  String get problemSend => 'Yuborish';

  @override
  String get problemSubject => 'TachoGo — beta versiyadagi muammo';

  @override
  String get problemPrompt =>
      'Nima boʻldi va qachon (oʻz soʻzlaringiz bilan yozing):';

  @override
  String get problemFailed =>
      'Yuborishni ochib boʻlmadi. Qayta urinib koʻring.';

  @override
  String get transferTitle => 'Boshqa telefonga koʻchirish';

  @override
  String get transferHint =>
      'Jurnal fayl koʻrinishida — messenjer yoki pochta orqali';

  @override
  String get transferText =>
      'Eski telefonda jurnalni faylga saqlang va oʻzingizga yuboring — messenjerga, pochtaga yoki bulutga. Yangisida shu ekranni oching va faylni yuklang: jurnal, karta oʻqishlari va hisob sozlamalari koʻchadi.';

  @override
  String get transferSave => 'Jurnalni faylga saqlash';

  @override
  String get transferLoad => 'Jurnalni fayldan yuklash';

  @override
  String get transferConfirmTitle => 'Jurnal yuklansinmi?';

  @override
  String transferConfirmRange(String from, String to) {
    return 'Faylda $from dan $to gacha boʻlgan jurnal bor.';
  }

  @override
  String get transferConfirmReplace =>
      'Bu telefondagi jurnal fayldagi jurnal bilan almashtiriladi.';

  @override
  String get transferConfirm => 'Yuklash';

  @override
  String get transferDone => 'Jurnal yuklandi';

  @override
  String get transferEmpty => 'Faylda jurnal yozuvlari yoʻq';

  @override
  String get transferNotBackup =>
      'Bu TachoGo jurnali fayli emas — tachogo-journal faylini tanlang';

  @override
  String get transferNewer =>
      'Fayl TachoGo ning yangiroq versiyasida saqlangan — ilovani yangilang';

  @override
  String get transferDamaged =>
      'Jurnal fayli buzilgan — uni eski telefonda qaytadan saqlang';

  @override
  String get transferFailed =>
      'Jurnal yuklanmadi. Telefonda hammasi avvalgidek qoldi';

  @override
  String get transferSaveFailed =>
      'Faylni saqlab boʻlmadi. Qayta urinib koʻring.';

  @override
  String get rowCompensation => 'Kompensatsiya';

  @override
  String get compensationAttach => 'kamida 9 soatlik dam olishga qoʻshing';

  @override
  String compensationRestUntil(String time) {
    return '$time gacha dam oling';
  }

  @override
  String get compensationTooLate => 'muddatga ulgurmaysiz';

  @override
  String get compensationTakenHere => 'shu dam olishga qoʻshilgan';

  @override
  String get chipCompensationDone => 'qoplandi';

  @override
  String get chipCompensationSoon => 'muddat yaqin';

  @override
  String get chipCompensationOverdue => 'muddati oʻtgan';

  @override
  String compensationDebt(String time) {
    return 'qarz $time';
  }

  @override
  String compensationRepaidOn(String date) {
    return 'qoplandi $date';
  }

  @override
  String compensationAttachBy(String date) {
    return '$date gacha qoʻshing';
  }

  @override
  String compensationTakenValue(String time) {
    return 'kompensatsiya $time';
  }

  @override
  String get notifyCompensationTakenTitle => 'Kompensatsiya olindi';

  @override
  String notifyCompensationTakenText(String time) {
    return 'Qisqartirilgan haftalik dam olish uchun $time qarz yopildi.';
  }

  @override
  String get bansTitle => 'Harakat taqiqlari';

  @override
  String get bansHint => 'Yuk mashinasi qayerda va qachon yura olmaydi';

  @override
  String get bansForTrucks => '12 t dan ogʻir yuk mashinalari uchun';

  @override
  String get bansMapLabel => 'Yevropadagi harakat taqiqlari xaritasi';

  @override
  String get bansLegendActive => 'Hozir taqiq';

  @override
  String get bansLegendSoon => 'Tez orada taqiq';

  @override
  String get bansLegendPartial => 'Qisman';

  @override
  String get bansLegendClear => 'Yurish mumkin';

  @override
  String get bansLegendRoads => 'Ayrim yoʻllar';

  @override
  String get bansLegendNoData => 'Ma’lumot yoʻq';

  @override
  String bansActiveUntil(String time) {
    return 'Taqiq $time gacha';
  }

  @override
  String bansSoonFrom(String time) {
    return 'Taqiq $time dan';
  }

  @override
  String bansClearUntil(String time) {
    return '$time gacha yurish mumkin';
  }

  @override
  String get bansClearWeek => 'Yaqin bir haftada taqiqlar yoʻq';

  @override
  String bansPartialUntil(String time) {
    return 'Qisman taqiq $time gacha';
  }

  @override
  String get bansSomeRoads => 'Ayrim yoʻllarda taqiqlar';

  @override
  String get bansNone => 'Umumiy taqiqlar yoʻq';

  @override
  String get bansNowTitle => 'Hozir';

  @override
  String get bansRules => 'Qoidalar';

  @override
  String get bansUpcoming => 'Yaqin taqiqlar';

  @override
  String get bansNoUpcoming => 'Yaqin ikki haftada taqiqlar yoʻq';

  @override
  String get bansSources => 'Qayerda tekshirish';

  @override
  String bansUpdated(String date, String time) {
    return 'Qoidalar $date soat $time da yangilandi, kuniga bir marta tekshiriladi.';
  }

  @override
  String bansNotUpdated(String date) {
    return '$date dagi qoidalar: internet paydo bo\'lganda yangilanadi.';
  }

  @override
  String get bansLocalTime => 'Vaqt — mamlakatning mahalliy vaqti.';

  @override
  String get bansNeedsCheck =>
      'Manbalar farq qiladi — reys oldidan rasmiy manbada tekshiring.';

  @override
  String get bansDisclaimer =>
      'Ma’lumotnoma, rasmiy manba emas: istisnolar (tez buziladigan yuklar, ruxsatnomalar) va mahalliy taqiqlar boʻladi. Yoʻnalishni mamlakat manbasida tekshiring.';

  @override
  String get bansProvisional =>
      'Taxminan: mamlakatning bu yilgi kalendari hali ma’lum emas';

  @override
  String bansKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'weekend': 'Dam olish kunlari',
      'holiday': 'Bayram',
      'holidayEve': 'Bayram arafasi',
      'summer': 'Yozgi taqiq',
      'night': 'Tungi taqiq',
      'other': 'Mamlakat kalendari boʻyicha',
    });
    return '$_temp0';
  }

  @override
  String bansScope(String scope) {
    String _temp0 = intl.Intl.selectLogic(scope, {
      'allRoads': 'barcha yoʻllar',
      'mainRoads': 'magistrallar va asosiy yoʻllar',
      'someRoads': 'ayrim yoʻllar',
      'someRegions': 'hududlarning bir qismi',
      'other': 'hamma mashinalar uchun emas',
    });
    return '$_temp0';
  }

  @override
  String bansOver(String tonnes) {
    return '$tonnes t dan ortiq';
  }

  @override
  String get bansRuleHolidays => 'Bayramlar';

  @override
  String get bansRuleNights => 'Har kecha';

  @override
  String bansRuleCalendar(String year) {
    return '$year kalendari kunlari';
  }

  @override
  String bansSeason(String from, String to) {
    return '$from dan $to gacha';
  }

  @override
  String bansSpanEve(String from, String to) {
    return 'arafasida $from – $to';
  }

  @override
  String get bansRoadsText =>
      'Taqiq vaqti yoʻlga bogʻliq va har yili oʻzgaradi — mamlakat manbasini koʻring.';

  @override
  String get bansNoneText =>
      'Yuk mashinalari uchun umumiy taqiqlar yoʻq. Xavfli yuklar uchun va ayrim uchastkalarda cheklovlar boʻladi.';

  @override
  String get bansCountries => 'Mamlakatlar';

  @override
  String get bansCurrentCountry => 'Siz shu yerdasiz';

  @override
  String get settingsBaseCountry => 'Firma mamlakati';

  @override
  String get settingsBaseCountryHint =>
      'Firma roʻyxatdan oʻtgan joy: u yerda ketma-ket ikkita qisqartirilgan haftalik dam olish mumkin emas';

  @override
  String get baseCountryNotSet => 'Tanlanmagan';

  @override
  String get baseCountryCardTitle => 'Firma mamlakatini koʻrsating';

  @override
  String get baseCountryCardText =>
      'Usiz ketma-ket ikkita qisqartirilgan haftalik dam olish mumkinligini tekshirib ham, ish kunlarini hisoblab ham boʻlmaydi';

  @override
  String get onbBaseCountryRequired =>
      'Davom etish uchun firma mamlakatini tanlang';

  @override
  String get weeklyReducedNoBase => 'firma mamlakatida — toʻliq kerak';

  @override
  String get workDaysTitle => 'Ish kunlari';

  @override
  String get workDaysHint =>
      'Ish va dam olish kunlari — firma mamlakatida va chet elda';

  @override
  String workDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ish kuni',
      one: 'ish kuni',
    );
    return '$_temp0';
  }

  @override
  String get workDaysWorking => 'Ish kuni';

  @override
  String get workDaysWeekendsAbroad => 'Chet elda dam olish kunlari';

  @override
  String get workDaysWeekendsAbroadHint =>
      'Ishsiz, kunning hech boʻlmasa bir qismi chet elda';

  @override
  String get workDaysWeekendAbroad => 'Chet elda dam olish kuni';

  @override
  String get workDaysWeekendsHome => 'Firma mamlakatida dam olish kunlari';

  @override
  String get workDaysWeekendsHomeHint => 'Ishsiz, butun kun firma mamlakatida';

  @override
  String get workDaysWeekendHome => 'Firma mamlakatida dam olish kuni';

  @override
  String get workDaysNoData => 'Maʼlumot yoʻq';

  @override
  String get workDaysPrevMonth => 'Oldingi oy';

  @override
  String get workDaysNextMonth => 'Keyingi oy';

  @override
  String get workDaysNoBase =>
      'Firma mamlakatini koʻrsating: usiz kunlarni hisoblab boʻlmaydi.';

  @override
  String get workDaysRule =>
      'Ish kuni — haydash yoki boshqa ish boʻlgan kun, chet elda esa tayyorlik ham. Qolgan kunlar — dam olish kunlari. Mamlakatlarni bosh ekrandagi smenalardan olamiz. Ish kunlari boʻyalgan, kulrang — maʼlumot yoʻq.';

  @override
  String get violationsTitle => 'Qoidabuzarliklar';

  @override
  String get violationsHint => '56 kun uchun, izohlaringiz bilan';

  @override
  String violationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '56 kundagi qoidabuzarlik',
      one: '56 kundagi qoidabuzarlik',
    );
    return '$_temp0';
  }

  @override
  String get violationsPeriod => 'Tekshiruv davri';

  @override
  String get violationsUnexplained => 'Izohsiz';

  @override
  String get violationsEmpty => '56 kunda qoidabuzarlik yoʻq';

  @override
  String get violationsEmptyText =>
      'Jurnaldagi qoidabuzarliklar shu yerda oʻzi paydo boʻladi.';

  @override
  String get violationsRule =>
      'Yoʻldagi tekshiruvda 56 kunlik yozuvlar koʻriladi — qoidabuzarlik roʻyxatda shuncha turadi. Sababi esingizda ekan, izoh qoʻshing: tirbandlik, toʻxtash joyida joy yoʻq edi, yuklashda kechikish. Bu oʻzingiz uchun eslatma: inspektor taxografni tekshiradi, rasman esa sabab taxograf chiqargan qogʻozga qoʻlda yoziladi.';

  @override
  String violationsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tekshiruv davrida yana $days kun',
      one: 'Tekshiruv davrida yana $days kun',
    );
    return '$_temp0';
  }

  @override
  String get violationsActive => 'hozir';

  @override
  String violationsOver(String time) {
    return 'Ortiqcha: $time';
  }

  @override
  String violationsLate(String time) {
    return 'Kechikish: $time';
  }

  @override
  String violationsShort(String time) {
    return 'Dam olish yetmadi: $time';
  }

  @override
  String get violationsNoNote => 'izohsiz';

  @override
  String get violationsNoteAdd => 'Izoh qoʻshish';

  @override
  String get violationsNoteTitle => 'Qoidabuzarlikka izoh';

  @override
  String get violationsNoteHint =>
      'Masalan: tirbandlik, toʻxtash joyida joy yoʻq edi';

  @override
  String get violationsNote => 'Izoh';

  @override
  String get tachoTitle => 'Taxograf Bluetooth orqali';

  @override
  String get tachoHint => 'Beta: rejim va vaqt toʻgʻridan-toʻgʻri taxografdan';

  @override
  String get tachoBeta => 'Beta · faqat oʻqish';

  @override
  String get tachoLead =>
      'Ilova Smart 2 taxografidan (VDO DTCO 4.1a va yangilari) rejim va vaqtni oʻqiydi. Hech narsani saqlamaydi va taxografda hech narsani oʻzgartirmaydi.';

  @override
  String get tachoStepCard => 'Haydovchi kartasini taxografga qoʻying.';

  @override
  String get tachoStepConsent =>
      'Taxograf menyusida ITS maʼlumotlarini uzatishga ruxsat bering: busiz taxografning Bluetooth funksiyasi yoqilmaydi.';

  @override
  String get tachoStepPair =>
      'Taxografda Bluetooth → juftlash boʻlimini oching. Soʻng telefonning Bluetooth sozlamalarida taxografni tanlang va bir xil 6 ta raqamni telefonda ham, taxografda ham tasdiqlang.';

  @override
  String get tachoFind => 'Taxografni topish';

  @override
  String get tachoSearching => 'Yaqindagi taxografni qidiryapmiz…';

  @override
  String get tachoSearchHint =>
      'Taxograf roʻyxatda yoʻqmi? Taxografda Bluetooth menyusini oching va ulanishni boshlang.';

  @override
  String get tachoShowAll => 'Barcha Bluetooth qurilmalari';

  @override
  String get tachoUnnamed => 'Nomsiz';

  @override
  String get tachoStop => 'Toʻxtatish';

  @override
  String tachoConnecting(String name) {
    return '$name ga ulanmoqdamiz…';
  }

  @override
  String get tachoPairHint =>
      '6 ta raqam chiqdimi? Telefon va taxografda bir xil ekanini tekshiring va ikkalasida ham tasdiqlang.';

  @override
  String get tachoWaiting => 'Taxografdan maʼlumot kutyapmiz…';

  @override
  String get tachoNoConsent =>
      'Taxograf haydovchi maʼlumotlarini bermayapti. Uning menyusida maʼlumot uzatishni yoqing (ITS).';

  @override
  String get tachoNoDriverData =>
      'Taxograf hali haydovchi maʼlumotlarini yubormadi.';

  @override
  String get tachoMoving => 'harakatda';

  @override
  String get tachoStanding => 'turibdi';

  @override
  String get tachoModeUnknown => 'Rejim nomaʼlum';

  @override
  String get tachoCoDriver => 'Ikkinchi haydovchi';

  @override
  String get tachoCurrentActivity => 'Rejim davom etmoqda';

  @override
  String get tachoLeftSection => 'Qoldi';

  @override
  String get tachoUntilDailyRest => 'Kunlik dam olishgacha';

  @override
  String get tachoUntilWeeklyRest => 'Haftalik dam olishgacha';

  @override
  String get tachoShiftLeft => 'Smenada haydash';

  @override
  String get tachoWeekLeft => 'Haftada haydash';

  @override
  String get tachoNote =>
      'Raqamlar taxografdan olinadi va har bir necha soniyada yangilanadi. Aloqa bor ekan, TachoGo jurnalidagi rejim taxografga qarab almashadi.';

  @override
  String get tachoDisconnect => 'Uzish';

  @override
  String get tachoNoPermission =>
      'Yaqin-atrofdagi qurilmalarga ruxsat bering: busiz telefon taxografni topa olmaydi.';

  @override
  String get tachoAllow => 'Ruxsat berish';

  @override
  String get tachoBluetoothOff => 'Telefonda Bluetooth oʻchirilgan.';

  @override
  String get tachoTurnOn => 'Bluetoothni yoqish';

  @override
  String get tachoLocationOff =>
      'Bu telefonda Bluetooth qidiruvi faqat joylashuv yoqilganda ishlaydi.';

  @override
  String get tachoUnsupported =>
      'Bu telefon Bluetooth LE ni qoʻllamaydi: taxografga ulanib boʻlmaydi.';

  @override
  String get tachoRetry => 'Qayta urinish';

  @override
  String get tachoFailScan => 'Qidiruv boshlanmadi.';

  @override
  String get tachoFailUnsupported => 'Bu qurilma qoʻllab-quvvatlanmaydi.';

  @override
  String get tachoFailLost => 'Taxograf bilan aloqa uzildi.';

  @override
  String get tachoLogTitle => 'Almashinuv jurnali · dasturchi versiyasi';

  @override
  String get tachoLogEmpty => 'Hozircha boʻsh: taxografni qidirishni boshlang.';

  @override
  String get tachoLogCopy => 'Jurnalni nusxalash';

  @override
  String get tachoLogCopied => 'Jurnal nusxalandi — uni xabarga qoʻying.';

  @override
  String get tachoFailPairing =>
      'Juftlash tugamadi. Telefonning Bluetooth sozlamalarida taxografni oʻchiring, taxografda yana Bluetooth → juftlash boʻlimini oching va telefonda taxografni tanlang. Ketma-ket takrorlamang: chiqmasa, bir necha daqiqa kuting.';

  @override
  String get tachoStepConnect =>
      'Taxograf ekranida Bluetooth belgisi paydo boʻlgach, quyidagi tugmani bosing va taxografni tanlang.';

  @override
  String get tachoFailNotBonded =>
      'Telefon hali taxograf bilan juftlanmagan. Taxografda Bluetooth → juftlash boʻlimini oching, soʻng telefonning Bluetooth sozlamalarida taxografni tanlang va 6 ta raqamni ikkalasida ham tasdiqlang. Keyin bu yerga qayting.';

  @override
  String get tachoOpenBluetooth => 'Bluetooth sozlamalari';

  @override
  String get tachoLinkTitle => 'Rejim — taxografdan';

  @override
  String tachoLinkHint(String name) {
    return '$name: rejimni taxografda almashtiring — ilova oʻzi almashadi.';
  }

  @override
  String get tachoCardRead => 'Kartani oʻqish';

  @override
  String get tachoCardConfirmTitle => 'Kartani taxograf orqali oʻqiysizmi?';

  @override
  String get tachoCardConfirmText =>
      'Taxograf kartaga bugun oʻqilganini belgilaydi va oʻqish eslatmasigacha 28 kunni qaytadan sanay boshlaydi.';

  @override
  String tachoCardReading(int kb) {
    return 'Karta oʻqilmoqda… $kb KB';
  }

  @override
  String get tachoCardKeep =>
      'Oʻqish davomida kartani chiqarmang va taxografga tegmang.';

  @override
  String tachoCardDone(int kb) {
    return 'Karta oʻqildi: $kb KB.';
  }

  @override
  String get tachoCardNotNow =>
      'Kartani faqat toʻxtab turganda, taxografda bitta haydovchi kartasi boʻlganda va 00:00 hamda 12:00 UTC atrofida emas oʻqish mumkin.';

  @override
  String get tachoCardFailed =>
      'Oʻqib boʻlmadi. Taxograf kartaga oʻqishni allaqachon belgilagan boʻlishi mumkin — keyinroq urinib koʻring.';

  @override
  String get tachoCardShare => 'Karta faylini ulashish';

  @override
  String get tachoReconcile => 'Jurnal bilan solishtirish';

  @override
  String get tachoReconcileTitle => 'Karta bilan solishtirish';

  @override
  String tachoReconcileSummary(int days, int same, int diff) {
    return 'Sutka: $days · mos: $same · farqli: $diff';
  }

  @override
  String get tachoReconcileCard => 'Karta';

  @override
  String get tachoReconcileSame => 'mos';

  @override
  String tachoReconcileDiff(String time) {
    return 'farq $time';
  }

  @override
  String get tachoReconcileEmpty =>
      'TachoGo jurnalida kartadagi kunlar uchun yozuvlar yoʻq.';

  @override
  String get tachoReconcileError => 'Karta fayli oʻqilmadi.';

  @override
  String get tachoImport => 'Jurnalga koʻchirish';

  @override
  String get tachoImportTitle => 'Karta maʼlumotlari jurnalga koʻchirilsinmi?';

  @override
  String tachoImportText(String holder, String from, String until) {
    return '$holder. TachoGo yozuvlari $from dan $until gacha karta maʼlumotlari bilan almashtiriladi. Karta rejimni bilmagan joyda jurnal yozuvlari qoladi, boʻsh joyda — dam olish. Eski yozuvlar saqlanadi: ularni qaytarish mumkin.';
  }

  @override
  String tachoImportHolder(String name, String number) {
    return '$name, karta …$number';
  }

  @override
  String get tachoImportUnknownHolder => 'Egasi haqida maʼlumotsiz karta';

  @override
  String get tachoImportDone => 'Karta maʼlumotlari jurnalga koʻchirildi.';

  @override
  String get tachoImportUndo => 'Avvalgi holatga qaytarish';

  @override
  String get tachoImportUndone => 'Jurnal avvalgi holatiga qaytarildi.';

  @override
  String get tachoImportForeign =>
      'Bu boshqa haydovchining kartasi: jurnal boshqa kartaga bogʻlangan. Solishtirishni koʻrish mumkin, koʻchirish — yoʻq.';

  @override
  String get tachoReconcileImportNote =>
      'Karta jurnaldan ustun: uni inspektor koʻradi. «Jurnalga koʻchirish» soʻnggi 56 kunlik TachoGo yozuvlarini karta maʼlumotlari bilan almashtiradi.';

  @override
  String get tachoMakerTitle => 'Taxografingiz';

  @override
  String get tachoSeStepConsent =>
      'Taxograf shaxsiy maʼlumotlarni uzatish mumkinmi deb soʻraganda, «ha» deb javob bering. «Yoʻq» deb javob bergan boʻlsangiz — menyu: Sozlamalar → Haydovchi roziligi.';

  @override
  String get tachoSeStepBluetooth =>
      'Taxograf menyusida Bluetooth funksiyasini yoqing: Sozlamalar → Bluetooth → Bluetoothni yoqish.';

  @override
  String get tachoSeStepPair =>
      'Oʻsha yerda «Yangi qurilmani juftlash» bandini tanlang: juftlash uchun 5 daqiqa bor. Telefonning Bluetooth sozlamalarida SE5000-… ni tanlang va juftlashni telefonda ham, taxografda ham tasdiqlang.';

  @override
  String get tachoSeStepConnect =>
      'Taxograf juftlash tugaganini koʻrsatgach, quyidagi tugmani bosing va taxografni tanlang.';

  @override
  String get tachoSeFailNotBonded =>
      'Telefon hali taxograf bilan juftlanmagan. Taxograf menyusida: Sozlamalar → Bluetooth → Yangi qurilmani juftlash, soʻng 5 daqiqa ichida telefonning Bluetooth sozlamalarida taxografni tanlang. Keyin bu yerga qayting.';

  @override
  String get tachoSeFailPairing =>
      'Juftlash tugamadi. Telefonning Bluetooth sozlamalarida taxografni, taxografning qurilmalar roʻyxatida esa telefonni oʻchiring va qaytadan juftlang. Haydovchi kartasi almashtirilgach, qaytadan juftlash kerak.';

  @override
  String get tachoUnverified =>
      'Bu taxograf TachoGo bilan hali tekshirilmagan: maʼlumotlarni koʻrsatamiz, lekin ular boʻyicha jurnal yuritmaymiz. Raqamlarni taxograf ekrani bilan solishtiring; nimadir notoʻgʻri boʻlsa, muammo haqida xabar bering.';

  @override
  String get tachoSoftware => 'Dastur versiyasi';

  @override
  String tachoUpdateNeeded(String model) {
    return 'Taxograf dasturini $model gacha yangilash kerak.';
  }

  @override
  String get iosLocationUsage =>
      'TachoGo mashina yurganda «Haydash»ni, toʻxtagandan keyin esa «Boshqa ish»ni oʻzi yoqadi. Koordinatalar saqlanmaydi va yuborilmaydi — harakatni aniqlash uchun faqat tezlik kerak.';

  @override
  String get iosBluetoothUsage =>
      'TachoGo taxografga Bluetooth orqali ulanadi va undan rejim, vaqt hamda haydovchi kartasi maʼlumotlarini oʻqiydi. Taxografda hech narsa oʻzgarmaydi.';
}
