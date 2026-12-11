// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'TachoGo';

  @override
  String get navHome => 'Home';

  @override
  String get navJournal => 'Registro';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get navMore => 'Altro';

  @override
  String get close => 'Chiudi';

  @override
  String get back => 'Indietro';

  @override
  String ofLimit(String limit) {
    return 'di $limit';
  }

  @override
  String get premiumLock => 'Disponibile in Premium';

  @override
  String hoursShort(int hours) {
    return '$hours h';
  }

  @override
  String daysShort(int days) {
    return '$days g';
  }

  @override
  String spokenHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ore',
      one: '$count ora',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuti',
      one: '$count minuto',
    );
    return '$_temp0';
  }

  @override
  String spokenOverrun(String duration) {
    return 'superamento di $duration';
  }

  @override
  String get modeDriving => 'Guida';

  @override
  String get modeRest => 'Riposo';

  @override
  String get modeWork => 'Lavoro';

  @override
  String get modeWorkFull => 'Altre mansioni';

  @override
  String get modeAvailability => 'Disponibilità';

  @override
  String get modeNone => 'Nessuna attività scelta';

  @override
  String modeSince(String time) {
    return 'dalle $time';
  }

  @override
  String get switchFailed => 'L’attività non è cambiata. Riprova.';

  @override
  String homeShiftSince(String date, String time) {
    return '$date · turno dalle $time';
  }

  @override
  String homeNoShift(String date) {
    return '$date · turno non iniziato';
  }

  @override
  String get homeLoadError =>
      'Impossibile aprire il registro. Riavvia l’app — se non basta, scrivici da «Altro».';

  @override
  String get heroUntilBreak => 'Alla pausa';

  @override
  String get heroBreak => 'Pausa';

  @override
  String get heroDailyRest => 'Riposo giornaliero';

  @override
  String get heroWeeklyRest => 'Riposo settimanale';

  @override
  String heroContinuousOf(String time, String limit) {
    return 'senza pausa $time di $limit';
  }

  @override
  String get heroOffDutyHint =>
      'Turno terminato. Il prossimo inizierà con qualsiasi attività tranne il riposo.';

  @override
  String get bannerBreakNeeded45 => 'Serve una pausa di 45 min o 15 + 30';

  @override
  String get bannerBreakNeeded30 =>
      'Serve la seconda parte della pausa: 30 min';

  @override
  String bannerOnBreak(String time, int required) {
    return 'Pausa $time di $required min';
  }

  @override
  String bannerBreakCounted(String limit) {
    return 'Pausa valida — puoi guidare $limit';
  }

  @override
  String get sectionAlerts => 'Avvisi';

  @override
  String get sectionToday => 'Oggi';

  @override
  String get sectionRest => 'Riposo';

  @override
  String get sectionWeek => 'Settimana';

  @override
  String get rowContinuous => 'Guida senza pausa';

  @override
  String get chipBreakSoon => 'pausa a breve';

  @override
  String get chipExceeded => 'superato';

  @override
  String get chipLimiting => 'finisce prima';

  @override
  String get chipShiftSoon => 'fine a breve';

  @override
  String get chipLimitSoon => 'limite a breve';

  @override
  String get chipRestSoon => 'riposo a breve';

  @override
  String chipTimes(int hours, int count) {
    return '$hours h ×$count';
  }

  @override
  String limitOf(String limit) {
    return 'limite $limit';
  }

  @override
  String leftUntil(String left, String time) {
    return 'restano $left → $time';
  }

  @override
  String left(String left) {
    return 'restano $left';
  }

  @override
  String limitLeft(int hours, String left) {
    return '$hours h: restano $left';
  }

  @override
  String limitLeftUntil(int hours, String left, String time) {
    return '$hours h: restano $left → $time';
  }

  @override
  String limitUntil(int hours, String time) {
    return '$hours h → $time';
  }

  @override
  String get rowWorkday => 'Giornata lavorativa';

  @override
  String get workdayNoShift => 'Turno non iniziato';

  @override
  String workdayElapsed(String time) {
    return 'trascorse $time';
  }

  @override
  String workdayLeftTo(int hours) {
    return 'restano fino a $hours h';
  }

  @override
  String get rowDailyDriving => 'Guida giornaliera';

  @override
  String get rowBreak => 'Pausa';

  @override
  String breakTaken(int minutes, String time) {
    return 'Fatti $minutes min alle $time';
  }

  @override
  String breakStillNeeded(int minutes) {
    return 'mancano $minutes min';
  }

  @override
  String get breakNotTaken => 'Nessuna pausa finora';

  @override
  String breakResting(String time, int required) {
    return 'In pausa ora $time di $required min';
  }

  @override
  String get rowDailyRest => 'Riposo giornaliero';

  @override
  String get dailyRestCaption => '11 h regolare · 9 h ridotto';

  @override
  String get dailyRestSplit => '3 + 9';

  @override
  String get rowWeeklyRest => 'Riposo settimanale';

  @override
  String get weeklyRestCaption => '45 h regolare · 24 h ridotto';

  @override
  String get chipReducedAvailable => '24 h possibile';

  @override
  String get chipReducedUnavailable => 'solo 45 h';

  @override
  String get statusNotStarted => 'non iniziato';

  @override
  String statusInProgress(String time) {
    return 'in corso $time';
  }

  @override
  String statusBy(String when) {
    return 'entro $when';
  }

  @override
  String get statusNoData => 'nessun dato';

  @override
  String get rowWeeklyDriving => 'Guida settimanale';

  @override
  String get rowFortnightDriving => 'Guida in due settimane';

  @override
  String get rowWorkWeek => 'Settimana lavorativa';

  @override
  String workWeekSince(String since) {
    return 'dal $since';
  }

  @override
  String get workWeekUnknown => 'Nessun dato sul riposo settimanale precedente';

  @override
  String get workWeekRestEnd => 'Fine del riposo settimanale';

  @override
  String workWeekDeadline(int hours) {
    return '$hours h — iniziare il riposo settimanale';
  }

  @override
  String get workWeekOnRest =>
      'Riposo settimanale in corso: la nuova settimana lavorativa inizia dopo.';

  @override
  String get workWeekShifts => 'Turni della settimana lavorativa';

  @override
  String get workWeekNoShifts =>
      'Ancora nessun turno dopo il riposo settimanale';

  @override
  String get workWeekRule =>
      'Inizia il riposo settimanale al più tardi 144 h (6 giorni) dopo la fine del precedente.';

  @override
  String get cardTitle => 'Scarico della carta';

  @override
  String cardCaption(String last, String due) {
    return 'ultimo $last · entro $due';
  }

  @override
  String get cardNever => 'Segna l’ultimo scarico';

  @override
  String cardSheetLast(String date) {
    return 'Ultimo scarico: $date';
  }

  @override
  String get cardSheetNever => 'Nessuno scarico segnato.';

  @override
  String get cardSheetRule => 'La carta va scaricata almeno ogni 28 giorni.';

  @override
  String get cardMarkToday => 'Scaricata oggi';

  @override
  String get cardMarked => 'Scarico segnato';

  @override
  String get workdayStart => 'Inizio turno';

  @override
  String workdayRegular(int hours) {
    return '$hours h — giornata normale';
  }

  @override
  String workdayRegularHint(String left) {
    return 'poi riposo regolare di 11 h · restano $left';
  }

  @override
  String workdayExtended(int hours) {
    return '$hours h — giornata estesa';
  }

  @override
  String workdayExtendedHint(int count) {
    return 'poi riposo ridotto di 9 h · restano ×$count';
  }

  @override
  String get workdayRule =>
      'Il riposo deve terminare al più tardi 24 h dopo l’inizio del turno. Puoi ridurlo a 9 h al massimo tre volte tra due riposi settimanali.';

  @override
  String get dailyRestOngoing => 'Riposo in corso';

  @override
  String get dailyRestStartBy => 'Inizia il riposo entro';

  @override
  String dailyRestReducedBy(int hours, String time) {
    return 'ridotto $hours h — entro le $time';
  }

  @override
  String get dailyRestOptions => 'Quanto riposare';

  @override
  String dailyRestMilestone(int hours, String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'split': 'prima parte del riposo frazionato',
      'reduced': 'ridotto',
      'other': 'regolare',
    });
    return '$hours h — $_temp0';
  }

  @override
  String get dailyRestReached => 'raggiunto';

  @override
  String dailyRestLeftCount(String left, int count) {
    return 'restano $left · restano ×$count';
  }

  @override
  String get dailyRestNoReduced =>
      'nessuna riduzione rimasta fino al riposo settimanale';

  @override
  String get dailyRestSplitHint =>
      'poi un riposo di almeno 9 h — in totale almeno 12 h';

  @override
  String get dailyRestStartLatest => 'inizia entro';

  @override
  String dailyRestStartLatestCount(int count) {
    return 'inizia entro · restano ×$count';
  }

  @override
  String get dailyRestInShift =>
      'Sotto le 9 h è una pausa nel turno, dalle 9 h è riposo giornaliero. Hai finito di lavorare? Tocca «Chiudi la giornata».';

  @override
  String get dailyRestRule =>
      'Riposo regolare: 11 h consecutive. Ridotto: 9 h, fino a tre volte tra due riposi settimanali. Frazionato: 3 + 9 h. Il riposo deve terminare al più tardi 24 h dopo l’inizio del turno.';

  @override
  String get drivingCorrect => 'Correggi la guida del giorno';

  @override
  String get drivingUsedUp => 'esaurito';

  @override
  String drivingExtensionsLeft(int count) {
    return 'due volte a settimana · restano ×$count';
  }

  @override
  String get drivingNoExtensions => 'estensioni della settimana esaurite';

  @override
  String get drivingDailyRule =>
      'Tra due riposi giornalieri: al massimo 9 h al volante, 10 h due volte a settimana. La settimana inizia il lunedì alle 00:00.';

  @override
  String drivingWeekSince(String date) {
    return 'settimana dal $date';
  }

  @override
  String drivingWeekLimit(int hours) {
    return '$hours h — a settimana';
  }

  @override
  String drivingFortnightLimit(int hours) {
    return '$hours h — in due settimane';
  }

  @override
  String drivingFortnightHint(String previous, String left) {
    return 'settimana scorsa $previous · restano $left';
  }

  @override
  String drivingFortnightLimits(String left) {
    return 'Il limite di due settimane finisce prima: questa settimana restano $left.';
  }

  @override
  String get drivingWeekShifts => 'Turni della settimana';

  @override
  String get drivingNoShifts => 'Ancora nessun turno questa settimana';

  @override
  String get drivingWeekRule =>
      'Fino a 56 h di guida a settimana e 90 h in due settimane consecutive. La settimana va da lunedì 00:00 a domenica 24:00.';

  @override
  String get drivingCanDrive => 'Puoi guidare ancora';

  @override
  String drivingStop(String stop) {
    String _temp0 = intl.Intl.selectLogic(stop, {
      'breakDue': 'fino alla pausa',
      'workday': 'fino alla fine della giornata lavorativa',
      'daily': 'fino al limite di guida giornaliera',
      'weekly': 'fino al limite settimanale',
      'fortnight': 'fino al limite di due settimane',
      'other': 'fino al limite',
    });
    return '$_temp0';
  }

  @override
  String drivingStopped(String stop) {
    String _temp0 = intl.Intl.selectLogic(stop, {
      'breakDue': 'pausa necessaria',
      'workday': 'la giornata lavorativa è finita',
      'daily': 'guida giornaliera esaurita',
      'weekly': 'guida settimanale esaurita',
      'fortnight': 'guida di due settimane esaurita',
      'other': 'limite esaurito',
    });
    return '$_temp0';
  }

  @override
  String get drivingContinuousNow => 'Alla guida senza pausa';

  @override
  String drivingBreakDue(String time) {
    return '$time — pausa obbligatoria';
  }

  @override
  String get drivingThisShift => 'In questo turno';

  @override
  String get drivingThisWeek => 'Questa settimana';

  @override
  String get workdayEndDay => 'Chiudi la giornata';

  @override
  String get workdayEndDayHint =>
      'Il riposo inizia ora e chiude il turno, anche se dura meno di 9 h.';

  @override
  String get endDayDriving => 'Guida di oggi';

  @override
  String get endDayDrivingHint =>
      'Quanto hai guidato oggi in tutto? Basta il totale.';

  @override
  String todayDate(String date) {
    return 'Oggi, $date';
  }

  @override
  String infrArticle(String regulation, String article) {
    return 'UE $regulation · art. $article';
  }

  @override
  String get infrContinuousExceededTitle => 'Guida senza pausa superata';

  @override
  String infrContinuousExceededText(String limit, String time, int required) {
    return 'Guida senza pausa oltre $limit di $time. Fermati e fai una pausa di $required min.';
  }

  @override
  String get infrBreakSoonTitle => 'Pausa a breve';

  @override
  String infrBreakSoonText(String limit, String time, int required) {
    return 'Mancano $time al limite di $limit. Serve una pausa di $required min.';
  }

  @override
  String get infrDailyDriveExceededTitle => 'Guida giornaliera superata';

  @override
  String infrDailyDriveExceededText(String limit, String time) {
    return 'Oltre $limit di $time. Inizia il riposo giornaliero.';
  }

  @override
  String get infrDailyDriveSoonTitle => 'Guida giornaliera quasi esaurita';

  @override
  String infrDailyDriveSoonText(String limit, String time) {
    return 'Mancano $time al limite di $limit.';
  }

  @override
  String get infrExtensionInUseTitle => 'Estensione a 10 h in corso';

  @override
  String infrExtensionInUseText(int count) {
    return 'Estensioni rimaste questa settimana: $count.';
  }

  @override
  String get infrShiftExceededTitle => 'Giornata lavorativa superata';

  @override
  String infrShiftExceededText(String limit, String time) {
    return 'Turno oltre $limit di $time. Inizia il riposo giornaliero.';
  }

  @override
  String get infrShiftSoonTitle => 'Fine giornata a breve';

  @override
  String infrShiftSoonText(String time) {
    return 'Inizia il riposo giornaliero al più tardi tra $time.';
  }

  @override
  String get infrWeeklyDriveExceededTitle => 'Guida settimanale superata';

  @override
  String infrWeeklyDriveExceededText(String limit, String time) {
    return 'Oltre $limit di $time.';
  }

  @override
  String get infrWeeklyDriveSoonTitle => 'Guida settimanale quasi esaurita';

  @override
  String infrWeeklyDriveSoonText(String limit, String time) {
    return 'Mancano $time a $limit.';
  }

  @override
  String get infrFortnightDriveExceededTitle =>
      'Guida in due settimane superata';

  @override
  String infrFortnightDriveExceededText(String limit, String time) {
    return 'Oltre $limit di $time.';
  }

  @override
  String get infrFortnightDriveSoonTitle =>
      'Guida in due settimane quasi esaurita';

  @override
  String infrFortnightDriveSoonText(String limit, String time) {
    return 'Mancano $time a $limit.';
  }

  @override
  String get infrWeeklyRestOverdueTitle => 'Riposo settimanale in ritardo';

  @override
  String infrWeeklyRestOverdueText(String time) {
    return 'Dal riposo settimanale precedente sono passate più di 144 h — di $time.';
  }

  @override
  String get infrWeeklyRestSoonTitle => 'Riposo settimanale a breve';

  @override
  String infrWeeklyRestSoonText(String time) {
    return 'Inizia il riposo settimanale al più tardi tra $time.';
  }

  @override
  String get infrWeeklyRestContinueTitle => 'Non interrompere il riposo';

  @override
  String infrWeeklyRestContinueText(String time) {
    return 'Il termine per il riposo settimanale è scaduto. Riposa ancora $time perché valga come riposo settimanale.';
  }

  @override
  String get infrCompensationSoonTitle => 'Scadenza compensazione vicina';

  @override
  String infrCompensationSoonText(String time, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '$days giorno',
    );
    return 'Aggiungi $time a un riposo di almeno 9 h. Scadenza tra $_temp0.';
  }

  @override
  String get infrCompensationOverdueTitle => 'Compensazione in ritardo';

  @override
  String infrCompensationOverdueText(String time, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '$days giorno',
    );
    return 'La compensazione di $time per il riposo settimanale ridotto non è stata presa. Ritardo — $_temp0.';
  }

  @override
  String get infrReducedRestsExceededTitle => 'Troppi riposi ridotti';

  @override
  String infrReducedRestsExceededText(int count) {
    return 'Riposi ridotti dopo quello settimanale: $count, ma ne sono ammessi 3.';
  }

  @override
  String get infrReducedWeeklyRestWithoutRightTitle =>
      'Questo riposo non si poteva ridurre';

  @override
  String infrReducedWeeklyRestWithoutRightText(String time) {
    return 'L’ultimo riposo settimanale doveva essere regolare: 45 h. Mancavano $time.';
  }

  @override
  String get infrFullWeeklyRestRequiredTitle =>
      'Serve un riposo settimanale regolare';

  @override
  String infrFullWeeklyRestRequiredText(String time) {
    return 'Stavolta niente riduzione: riposa tutte le 45 h. Mancano $time.';
  }

  @override
  String get infrCardOverdueTitle => 'Scarico della carta in ritardo';

  @override
  String infrCardOverdueText(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '$days giorno',
    );
    return 'Il termine di 28 giorni è scaduto da $_temp0.';
  }

  @override
  String get infrCardSoonTitle => 'Scarico della carta a breve';

  @override
  String infrCardSoonText(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '$days giorno',
    );
    return 'Restano $_temp0.';
  }

  @override
  String get ferryTitle => 'Traghetto / treno';

  @override
  String get ferryHint =>
      'Il riposo può essere interrotto fino a due volte, al massimo 1 h in totale. Mentre il traghetto viaggia, la guida non si attiva da sola.';

  @override
  String get ferryOn => 'traghetto';

  @override
  String breakHero(String limit) {
    return 'Pausa dopo $limit di guida';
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
    return '$minutes min — mancano';
  }

  @override
  String breakFirstTaken(String from, String to) {
    return 'Prima parte fatta $from–$to';
  }

  @override
  String get breakNone => 'Serve una pausa di 45 min di fila o di 15 + 30 min.';

  @override
  String get breakSplitTitle => 'Pausa frazionata 15 + 30';

  @override
  String get breakSplitText =>
      'Prima almeno 15 min, poi almeno 30 min, solo in quest’ordine. Le due parti si contano da sole.';

  @override
  String get breakStart => 'Inizia la pausa';

  @override
  String get breakOngoing => 'Pausa in corso';

  @override
  String get weeklyStartBy => 'Inizia entro';

  @override
  String weeklyInTime(String left) {
    return 'tra $left — fine della settimana lavorativa (144 h)';
  }

  @override
  String weeklyOverdue(String time) {
    return 'ritardo $time';
  }

  @override
  String get weeklyOngoing => 'Riposo settimanale in corso';

  @override
  String get weeklyUnknown =>
      'Nessun dato sul riposo settimanale precedente. La scadenza comparirà dopo un riposo di almeno 24 h.';

  @override
  String get weeklyNext => 'Prossimo riposo';

  @override
  String get weeklyFull => 'Regolare';

  @override
  String get weeklyFullHint => 'non in cabina';

  @override
  String get weeklyReduced => 'Ridotto';

  @override
  String get weeklyReducedYes => 'possibile · con compensazione';

  @override
  String get weeklyReducedNo => 'non possibile — serve regolare';

  @override
  String get weeklyHistory => 'Storico';

  @override
  String weeklyPrevious(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'full': 'regolare',
      'reduced': 'ridotto',
      'other': 'insufficiente',
    });
    return 'Precedente · $_temp0';
  }

  @override
  String get weeklyNow => 'ora';

  @override
  String get weeklyCompensation => 'Compensazione dovuta';

  @override
  String get weeklyCompensationNone => 'nessuna';

  @override
  String weeklyCompensationValue(String time, String date) {
    return '$time entro il $date';
  }

  @override
  String weeklyCompensationFor(String date) {
    return 'per il riposo del $date';
  }

  @override
  String weeklyTwoReducedNote(String debt, String total) {
    return 'Due ridotti di fila fanno un solo debito di $debt. Si prende in un unico blocco, subito prima del prossimo riposo settimanale: in tutto $total di riposo consecutivo.';
  }

  @override
  String weeklyCompensationForTwo(String first, String second) {
    return 'per i riposi del $first e del $second';
  }

  @override
  String compensationTogetherWith(String date) {
    return 'insieme al riposo del $date';
  }

  @override
  String get weeklyMobilityOn =>
      'Pacchetto mobilità: nel trasporto internazionale puoi fare due riposi settimanali ridotti di fila se entrambi sono fuori dal paese dell’azienda. La compensazione va presa entro la fine della terza settimana.';

  @override
  String get weeklyMobilityOff =>
      'La compensazione di un riposo settimanale ridotto si aggiunge a un riposo di almeno 9 h entro la fine della terza settimana.';

  @override
  String get weeklyStartRest => 'Inizia il riposo';

  @override
  String get countryTitle => 'Scelta del paese';

  @override
  String countryChip(String start, String end) {
    return 'Paese di inizio $start, di fine $end. Cambia';
  }

  @override
  String countryChipNoEnd(String start) {
    return 'Paese di inizio $start, di fine non scelto. Cambia';
  }

  @override
  String get countryChipNone => 'Paese del turno non scelto. Scegli';

  @override
  String countryStartTab(String code) {
    return 'Inizio · $code';
  }

  @override
  String countryEndTab(String code) {
    return 'Fine · $code';
  }

  @override
  String get countryNextShift => 'Paese del prossimo turno';

  @override
  String get countrySearch => 'Paese o codice';

  @override
  String get countryFrequent => 'Usati spesso';

  @override
  String get countryClearEnd => 'Non indicare';

  @override
  String get countryNotFound => 'Nessun risultato';

  @override
  String get countryFooter =>
      'Il paese di inizio e fine turno lo inserisce il conducente nel tachigrafo.';

  @override
  String countryName(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'A': 'Austria',
      'AL': 'Albania',
      'AND': 'Andorra',
      'ARM': 'Armenia',
      'AZ': 'Azerbaigian',
      'B': 'Belgio',
      'BG': 'Bulgaria',
      'BIH': 'Bosnia ed Erzegovina',
      'BY': 'Bielorussia',
      'CH': 'Svizzera',
      'CY': 'Cipro',
      'CZ': 'Cechia',
      'D': 'Germania',
      'DK': 'Danimarca',
      'E': 'Spagna',
      'EST': 'Estonia',
      'F': 'Francia',
      'FIN': 'Finlandia',
      'FL': 'Liechtenstein',
      'GE': 'Georgia',
      'GR': 'Grecia',
      'H': 'Ungheria',
      'HR': 'Croazia',
      'I': 'Italia',
      'IRL': 'Irlanda',
      'IS': 'Islanda',
      'KZ': 'Kazakistan',
      'L': 'Lussemburgo',
      'LT': 'Lituania',
      'LV': 'Lettonia',
      'M': 'Malta',
      'MC': 'Monaco',
      'MD': 'Moldavia',
      'MK': 'Macedonia del Nord',
      'MNE': 'Montenegro',
      'N': 'Norvegia',
      'NL': 'Paesi Bassi',
      'P': 'Portogallo',
      'PL': 'Polonia',
      'RO': 'Romania',
      'RSM': 'San Marino',
      'RUS': 'Russia',
      'S': 'Svezia',
      'SK': 'Slovacchia',
      'SLO': 'Slovenia',
      'SRB': 'Serbia',
      'TJ': 'Tagikistan',
      'TM': 'Turkmenistan',
      'TR': 'Turchia',
      'UA': 'Ucraina',
      'UK': 'Regno Unito',
      'UZ': 'Uzbekistan',
      'V': 'Città del Vaticano',
      'other': '$code',
    });
    return '$_temp0';
  }

  @override
  String get journalExport => 'Esporta rapporto';

  @override
  String get journalCurrent => 'in corso';

  @override
  String get journalDriving => 'Guida';

  @override
  String get journalFortnight => 'In 2 sett.';

  @override
  String journalOf(int limit) {
    return 'di $limit';
  }

  @override
  String get journalCollapsedDriving => 'guida';

  @override
  String journalWeekSpoken(String range, String driving, String fortnight) {
    return 'Settimana $range. Guida $driving di 56 h, in due settimane $fortnight di 90 h';
  }

  @override
  String get journalShift => 'Turno';

  @override
  String get journalWeeklyShort => 'sett.';

  @override
  String get journalOngoing => 'in corso';

  @override
  String get journalManual => 'manuale';

  @override
  String get journalAddShift => 'Turno';

  @override
  String get journalAddShiftSpoken => 'Aggiungi turno';

  @override
  String get journalEmpty =>
      'Nessun turno ancora. Cambia attività nella schermata principale o aggiungi un turno a mano.';

  @override
  String restStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'full': 'regolare',
      'reduced': 'ridotto',
      'other': 'insufficiente',
    });
    return '$_temp0';
  }

  @override
  String journalWeeklyRest(String status) {
    return 'Riposo settimanale · $status';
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
    return '$date, $route, $time. Guida $driving, turno $span, riposo $rest';
  }

  @override
  String get journalRestNone => 'nessuno';

  @override
  String get journalRestWeekly => 'settimanale';

  @override
  String get journalLoadError =>
      'Impossibile aprire il registro. Riavvia l’app — se non basta, scrivici da «Altro».';

  @override
  String get dayTitle => 'Turno';

  @override
  String get daySummary => 'Riepilogo';

  @override
  String get dayBreaks => 'Pause';

  @override
  String get dayContinuousAtEnd => 'Senza pausa a fine turno';

  @override
  String get dayRestAfter => 'Riposo dopo il turno';

  @override
  String dayRestKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'daily': 'Giornaliero',
      'weekly': 'Settimanale',
      'other': 'Non iniziato',
    });
    return '$_temp0';
  }

  @override
  String get daySplitRest => 'frazionato 3 + 9';

  @override
  String get dayNotes => 'Note';

  @override
  String get dayEdit => 'Modifica turno';

  @override
  String get dayNotFound => 'Questo turno non è più nel registro.';

  @override
  String dayRestUntil(String time) {
    return 'fino alle $time';
  }

  @override
  String get dayHoursTitle => 'Ora per ora';

  @override
  String dayHoursSpoken(String start, String end) {
    return 'Grafico del turno ora per ora, dalle $start alle $end';
  }

  @override
  String get dayHoursFromCard => 'Dalla carta del conducente';

  @override
  String get dayProblemsTitle => 'Infrazioni nel turno';

  @override
  String get dayProblemsNone => 'Nessuna infrazione';

  @override
  String get dayProblemsError => 'Impossibile calcolare le infrazioni.';

  @override
  String dayProblemSince(String time) {
    return 'dalle $time';
  }

  @override
  String get dayRecords => 'Tutte le registrazioni';

  @override
  String get save => 'Salva';

  @override
  String get cancel => 'Annulla';

  @override
  String get done => 'Fatto';

  @override
  String get delete => 'Elimina';

  @override
  String get unitHours => 'h';

  @override
  String get unitMinutes => 'min';

  @override
  String get pickerHours => 'Ore';

  @override
  String get pickerMinutes => 'Minuti';

  @override
  String get pickerTime => 'Ora';

  @override
  String get pickerPrevMonth => 'Mese precedente';

  @override
  String get pickerNextMonth => 'Mese successivo';

  @override
  String pickerRange(String min, String max) {
    return 'Possibile da $min a $max';
  }

  @override
  String get shiftNewTitle => 'Nuovo turno';

  @override
  String get shiftSection => 'Turno';

  @override
  String get shiftStart => 'Inizio';

  @override
  String get shiftEnd => 'Fine';

  @override
  String get shiftOnRoad => 'in viaggio';

  @override
  String get shiftChoose => 'Scegli';

  @override
  String get shiftNowOngoing => 'Ora (in corso)';

  @override
  String get shiftDuration => 'Durata';

  @override
  String get shiftNowSuffix => 'ora';

  @override
  String shiftCountrySpoken(String side, String code) {
    return '$side: paese $code. Cambia';
  }

  @override
  String shiftDateSpoken(String side, String date, String time) {
    return '$side: $date, $time. Cambia';
  }

  @override
  String get shiftDriving => 'Guida';

  @override
  String get shiftPerDay => 'Nel giorno';

  @override
  String get shiftLiveContinuous => 'calcolata dalle pause';

  @override
  String get shiftDrivingAfterRest => 'scegli prima il riposo dopo il turno';

  @override
  String get shiftRestNone => 'Non iniziato';

  @override
  String get shiftRestDaily => 'Giornaliero';

  @override
  String get shiftRestWeekly => 'Settimanale';

  @override
  String get shiftSplit => 'Riposo frazionato 3 + 9';

  @override
  String get shiftSplitHint => 'Prima 3 h, poi 9 h';

  @override
  String shiftRestUntilNext(String when) {
    return 'Fino all’inizio del turno: $when';
  }

  @override
  String get shiftRestAutoHint => 'Dura fino all’inizio del turno successivo';

  @override
  String get shiftRestCountsWeekly =>
      'Da 24 h il riposo conta come settimanale';

  @override
  String get shiftNotesHint => 'Per esempio: traghetto, attesa di carico';

  @override
  String get shiftDelete => 'Elimina turno';

  @override
  String get shiftDeleteTitle => 'Eliminare il turno?';

  @override
  String get shiftDeleteManual => 'Il turno sarà eliminato dal registro.';

  @override
  String get shiftDeleteRecorded =>
      'Tutte le attività di questo turno saranno cancellate. Non si potranno recuperare.';

  @override
  String get shiftErrStartCountry => 'Scegli il paese di inizio turno';

  @override
  String get shiftErrEndCountry => 'Indica il paese di fine turno';

  @override
  String get shiftErrEndBeforeStart => 'La fine del turno è prima dell’inizio';

  @override
  String get shiftErrFuture => 'L’orario del turno non può essere nel futuro';

  @override
  String get shiftErrTooLong => 'Turno oltre 30 h — controlla le date';

  @override
  String get shiftErrDrivingTooLong => 'Guida più lunga del turno';

  @override
  String get shiftErrContinuous =>
      'Guida senza pausa più lunga di quella giornaliera';

  @override
  String shiftErrOverlap(String range) {
    return 'Si sovrappone al turno $range';
  }

  @override
  String get shiftErrNotLast =>
      'Dopo questo turno ce ne sono già altri — scegli il riposo dopo il turno';

  @override
  String get shiftSaveFailed => 'Salvataggio non riuscito. Riprova.';

  @override
  String get shiftSavedViolations => 'Turno salvato. Ci sono infrazioni';

  @override
  String get shiftSavedViolationsText =>
      'Controlla gli orari. Se tutto è corretto, le infrazioni compariranno nel registro e nel rapporto.';

  @override
  String get gotIt => 'Ho capito';

  @override
  String get shiftLiveHint =>
      'Questo turno è fatto delle tue attività. Cambia inizio, fine o guida e le attività si sposteranno.';

  @override
  String get shiftConvertHint =>
      'Hai cambiato orario, guida o riposo: il turno sarà salvato come totali, senza attività con orario.';

  @override
  String get shiftLiveConvertHint =>
      'Guida inserita come totale: il turno sarà salvato senza attività con orario. Il riposo successivo continua.';

  @override
  String shiftEndNowHint(String time) {
    return 'Il turno finirà alle $time, poi inizierà il riposo.';
  }

  @override
  String get shiftResumeHint =>
      'Il riposo dopo il turno sarà eliminato e il turno continuerà.';

  @override
  String shiftOngoingHint(String time, String mode) {
    return 'Il turno diventa quello attuale dalle $time, attività «$mode». Se ora sei in un’altra, cambiala nella schermata principale.';
  }

  @override
  String get shiftUnsavedTitle => 'Salvare le modifiche?';

  @override
  String get shiftUnsavedText => 'Senza salvare, le modifiche andranno perse.';

  @override
  String get shiftDiscard => 'Non salvare';

  @override
  String get shiftDateTimeTitle => 'Data e ora del turno';

  @override
  String driveEditSubtitle(String date) {
    return 'Correzione · $date';
  }

  @override
  String get driveEditComputed => 'Calcolato dalle attività';

  @override
  String driveEditDiff(String diff) {
    return '$diff rispetto al calcolo.';
  }

  @override
  String get driveEditNoChange => 'Tempo invariato.';

  @override
  String get driveEditHint =>
      'Attività cambiata al momento sbagliato? Correggi qui — i limiti saranno ricalcolati.';

  @override
  String get driveEditNoDrive =>
      'In questo turno non c’è ancora stata guida — niente da correggere.';

  @override
  String get breakCorrection => 'Correzione';

  @override
  String get breakCurrentDuration => 'Pausa attuale';

  @override
  String get breakLastDuration => 'Ultima pausa';

  @override
  String get breakNoBreak =>
      'In questo turno non c’è ancora stata una pausa — niente da correggere.';

  @override
  String get breakEditHint =>
      'L’attività vicina prende la differenza, i limiti si ricalcolano.';

  @override
  String get workdayChangeStart => 'Modifica inizio turno';

  @override
  String get weeklyAddManually => 'Indica a mano';

  @override
  String get exportPeriod => 'Periodo';

  @override
  String get exportWeek => 'Questa settimana';

  @override
  String get exportTwoWeeks => '2 settimane';

  @override
  String get exportDays28 => '28 giorni';

  @override
  String get exportDays56 => '56 giorni';

  @override
  String get exportCustom => 'Periodo personalizzato';

  @override
  String get exportFrom => 'Dal';

  @override
  String get exportTo => 'Al';

  @override
  String exportFromDay(String date) {
    return 'Dal $date';
  }

  @override
  String exportToDay(String date) {
    return 'Al $date';
  }

  @override
  String get exportFormat => 'Formato';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportCsv => 'CSV · tabella';

  @override
  String get exportPdfHint =>
      'Il rapporto non sostituisce i dati del tachigrafo e della carta del conducente.';

  @override
  String get exportCsvHint =>
      'Registrazioni delle attività riga per riga, ora in UTC — per Excel e programmi gestionali.';

  @override
  String get exportLanguage => 'Lingua del rapporto';

  @override
  String get exportNotes => 'Paesi e note';

  @override
  String get exportCreate => 'Crea rapporto';

  @override
  String exportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count turni',
      one: '$count turno',
    );
    return '$_temp0 nel rapporto';
  }

  @override
  String get exportEmpty => 'Nel periodo scelto non ci sono turni.';

  @override
  String get exportFailed => 'Impossibile creare il rapporto. Riprova.';

  @override
  String exportRangeSpoken(String from, String to) {
    return 'Periodo dal $from al $to';
  }

  @override
  String get reportTitle => 'Rapporto dei tempi di guida e di riposo';

  @override
  String get reportSubtitle => 'Regolamento (CE) n. 561/2006 e accordo AETR';

  @override
  String get reportDriver => 'Conducente';

  @override
  String get reportCard => 'Carta del conducente';

  @override
  String get reportVehicle => 'Targa';

  @override
  String get reportCompany => 'Vettore';

  @override
  String get reportPeriod => 'Periodo';

  @override
  String get reportGenerated => 'Creato';

  @override
  String reportTimezone(String zone) {
    return 'Orari secondo il fuso orario del telefono ($zone). Giorni e settimane del rapporto in UTC, la settimana inizia lunedì alle 00:00, come nel tachigrafo.';
  }

  @override
  String get reportDate => 'Data';

  @override
  String get reportStart => 'Inizio';

  @override
  String get reportEnd => 'Fine';

  @override
  String get reportCountries => 'Paesi';

  @override
  String get reportDriving => 'Guida';

  @override
  String get reportWork => 'Lavoro';

  @override
  String get reportAvailability => 'Disp.';

  @override
  String get reportBreaks => 'Pause';

  @override
  String get reportSpan => 'Turno';

  @override
  String get reportRestAfter => 'Riposo dopo';

  @override
  String get reportNotes => 'Note';

  @override
  String reportWeek(String range) {
    return 'Settimana $range';
  }

  @override
  String reportWeekTotal(String driving, String fortnight) {
    return 'Totale: guida $driving di 56 h · in 2 settimane $fortnight di 90 h';
  }

  @override
  String get reportViolations => 'Infrazioni';

  @override
  String get reportNoViolations =>
      'Secondo il registro non ci sono infrazioni.';

  @override
  String reportViolationDrive(String date, String time) {
    return '$date: guida giornaliera $time — oltre 10 h';
  }

  @override
  String reportViolationSpan(String date, String time, int limit) {
    return '$date: giornata lavorativa $time — oltre $limit h';
  }

  @override
  String reportViolationRest(String date, String time) {
    return '$date: riposo dopo il turno $time — insufficiente';
  }

  @override
  String reportViolationDayDrive(String date, String time, int parts) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$parts turni',
      one: '$parts turno',
    );
    return '$date: guida giornaliera $time in $_temp0 — oltre 10 h';
  }

  @override
  String reportViolationDaySpan(
    String date,
    String time,
    int limit,
    String rest,
  ) {
    return '$date: giornata lavorativa $time — oltre $limit h. Riposo tra i turni $rest, servono almeno 9 h';
  }

  @override
  String reportViolationWeek(String range, String time) {
    return 'Settimana $range: guida $time — oltre 56 h';
  }

  @override
  String reportViolationFortnight(String range, String time) {
    return 'Settimana $range: in due settimane $time — oltre 90 h';
  }

  @override
  String get reportMarks => 'Legenda';

  @override
  String get reportMarkWarn =>
      '! — guida estesa a 10 h, giornata lavorativa oltre 13 h o riposo ridotto';

  @override
  String get reportMarkBad => '!! — infrazione';

  @override
  String get reportMarkManual => '* — turno inserito a mano come totali';

  @override
  String get reportDisclaimer =>
      'Il rapporto si basa sui dati inseriti dal conducente nell’app TachoGo. Non è un documento ufficiale: non sostituisce i dati del tachigrafo e della carta del conducente.';

  @override
  String get reportSignature => 'Firma del conducente';

  @override
  String reportPage(int page, int pages) {
    return 'Pag. $page di $pages';
  }

  @override
  String get openSystemSettings => 'Apri impostazioni';

  @override
  String get settingsGeneral => 'Generale';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get settingsLanguageSystem => 'Come nel telefono';

  @override
  String get settingsTheme => 'Aspetto';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get settingsRules => 'Regole';

  @override
  String get settingsTachograph => 'Tachigrafo del veicolo';

  @override
  String get tachographDigital => 'Digitale';

  @override
  String get tachographAnalog => 'Analogico';

  @override
  String get settingsMobility => 'Pacchetto mobilità';

  @override
  String get settingsMobilityHint =>
      'Due riposi settimanali ridotti consecutivi nel trasporto internazionale';

  @override
  String get settingsCrew => 'Equipaggio doppio';

  @override
  String get settingsCrewHint =>
      'Riposo giornaliero di 9 h entro 30 h dall’inizio del turno';

  @override
  String get settingsNotifications => 'Notifiche';

  @override
  String get settingsWarnLead => 'Avvisa dei limiti';

  @override
  String get settingsWarnLeadHint => 'Pausa, fine giornata, guida';

  @override
  String get settingsWarnLeadGroup => 'Avvisa in anticipo';

  @override
  String leadMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String leadHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ore',
      one: '$hours ora',
    );
    return '$_temp0';
  }

  @override
  String get notifyBreak => 'Pausa';

  @override
  String get notifyShiftEnd => 'Fine della giornata lavorativa';

  @override
  String get notifyShiftEndHint => 'Riposo giornaliero e settimanale';

  @override
  String get notifyDriving => 'Limite di guida';

  @override
  String get notifyCard => 'Scarico della carta';

  @override
  String get notifyCardHint => 'Ogni 28 giorni';

  @override
  String get notifyCardLead => 'In anticipo';

  @override
  String get notifyCardLeadGroup => 'Avviso di scarico della carta in anticipo';

  @override
  String leadDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '$days giorno',
    );
    return '$_temp0';
  }

  @override
  String get notifyAllow => 'Consenti notifiche';

  @override
  String get notifyDenied =>
      'Le notifiche sono disattivate nelle impostazioni del telefono';

  @override
  String get notifyAllowed => 'Notifiche consentite';

  @override
  String get notifyChannelLimits => 'Limiti e infrazioni';

  @override
  String get notifyChannelLimitsHint =>
      'Pausa, fine giornata lavorativa, guida, riposo settimanale, carta';

  @override
  String get notifyChannelRest => 'Riposo valido';

  @override
  String get notifyChannelRestHint =>
      'Pausa valida, riposo giornaliero e settimanale validi';

  @override
  String get notifyBreakTakenTitle => 'Pausa valida';

  @override
  String notifyBreakTakenText(int required, String time) {
    return '$required min fatti — puoi guidare ancora $time.';
  }

  @override
  String get notifyDailyRestTakenTitle => 'Riposo giornaliero valido';

  @override
  String notifyDailyRestTakenText(String limit) {
    return 'Riposo regolare di $limit — puoi iniziare il turno.';
  }

  @override
  String get notifyWeeklyRestTakenTitle => 'Riposo settimanale valido';

  @override
  String notifyWeeklyRestTakenText(String limit) {
    return 'Riposo regolare di $limit — puoi iniziare una nuova settimana lavorativa.';
  }

  @override
  String get serviceChannel => 'Rilevamento automatico della guida';

  @override
  String get serviceChannelHint =>
      'Attività attuale e contatori mentre il rilevamento automatico è attivo';

  @override
  String get serviceStarted => 'Rilevamento automatico della guida attivo';

  @override
  String serviceModeTitle(String mode, String time) {
    return '$mode · $time';
  }

  @override
  String get serviceTeamTitle => 'Il veicolo è in marcia';

  @override
  String serviceTeamText(String time) {
    return 'Stai guidando? Guida dalle $time';
  }

  @override
  String get serviceSuggestTitle => 'Sembra che tu stia guidando';

  @override
  String serviceSuggestText(String time) {
    return 'Attivare la guida dalle $time? Il riposo sarà interrotto';
  }

  @override
  String serviceDriving(String untilBreak, String dayLeft) {
    return 'Alla pausa $untilBreak · oggi restano $dayLeft';
  }

  @override
  String serviceDrivingOver(String time) {
    return 'Serve una pausa: superamento di $time';
  }

  @override
  String serviceBreakLeft(String time) {
    return 'Alla pausa completa $time';
  }

  @override
  String serviceBreakDone(String time) {
    return 'Pausa valida, puoi guidare $time';
  }

  @override
  String serviceWorkday(String time, String limit) {
    return 'Giornata $time di $limit';
  }

  @override
  String serviceRestLeft(String limit, String time) {
    return 'Al riposo completo di $limit: $time';
  }

  @override
  String get serviceDailyRestDone => 'Riposo giornaliero regolare valido';

  @override
  String get serviceWeeklyRestDone => 'Riposo settimanale regolare valido';

  @override
  String get serviceNotStartedText =>
      'La guida si attiverà da sola quando il veicolo partirà';

  @override
  String get serviceNoModeText => 'Apri TachoGo e scegli un’attività';

  @override
  String get autoTitle => 'Rilevamento automatico della guida';

  @override
  String get autoSwitch => 'Rileva la guida via GPS';

  @override
  String get autoSwitchHint =>
      'Parti — guida, ti fermi — altre mansioni. Serve solo la velocità: le coordinate non vengono salvate.';

  @override
  String get autoAfterStop => 'Dopo la sosta';

  @override
  String get autoAfterStopHint => 'Dopo 3 minuti fermo';

  @override
  String get autoStartFromRest => 'Guida subito dopo il riposo';

  @override
  String get autoStartFromRestHint =>
      'Altrimenti prima chiediamo: magari sei passeggero';

  @override
  String get autoBattery => 'Risparmio batteria';

  @override
  String get autoBatteryLimited =>
      'Può fermare il rilevamento. Togli TachoGo dall’elenco del risparmio';

  @override
  String get autoBatteryOk => 'Non ostacola il funzionamento in background';

  @override
  String get autoAutostart => 'Avvio automatico e background';

  @override
  String get autoAutostartHint =>
      'Xiaomi, Huawei, Honor, Oppo, Vivo, Samsung: consentilo, altrimenti il telefono fermerà il rilevamento';

  @override
  String get autoBlockedService =>
      'La localizzazione è disattivata nel telefono. Attivala per rilevare la guida.';

  @override
  String get autoBlockedDenied =>
      'Senza accesso alla posizione la guida non può essere rilevata. Serve solo la velocità — le coordinate non vengono salvate.';

  @override
  String get autoBlockedForever =>
      'L’accesso alla posizione è bloccato. Consentilo nelle impostazioni del telefono: Posizione → «Mentre usi l’app».';

  @override
  String get autoNoAccess =>
      'Nessun accesso alla posizione — il rilevamento non funziona. Consentilo nelle impostazioni del telefono.';

  @override
  String get autoEnable => 'Attiva il rilevamento della guida';

  @override
  String get autoEnabled => 'Rilevamento della guida attivo';

  @override
  String get settingsData => 'Dati';

  @override
  String get settingsExport => 'Esporta rapporto';

  @override
  String get settingsExportFormats => 'PDF · CSV';

  @override
  String get settingsAnalytics => 'Statistiche anonime';

  @override
  String get settingsAnalyticsHint =>
      'Quali schermate aprono i conducenti — per migliorare l’app. Senza coordinate, nomi e numeri di carta.';

  @override
  String get settingsClear => 'Cancella tutti i dati';

  @override
  String get clearTitle => 'Cancellare tutti i dati?';

  @override
  String get clearText =>
      'Saranno cancellati il registro delle attività, i turni, i paesi, le note e gli scarichi della carta. Non si potranno recuperare. Le impostazioni resteranno.';

  @override
  String get clearConfirm => 'Cancella';

  @override
  String get clearDone => 'Dati eliminati';

  @override
  String onbStep(int step, int count) {
    return 'Passo $step di $count';
  }

  @override
  String get onbWelcomeTitle => 'Sai sempre quanto puoi ancora guidare';

  @override
  String get onbWelcomeText =>
      'Calcoliamo guida, pause e riposo secondo le regole UE e AETR e avvisiamo dei limiti in anticipo.';

  @override
  String get onbStart => 'Inizia';

  @override
  String get onbNext => 'Avanti';

  @override
  String get onbDone => 'Fatto';

  @override
  String get onbModesTitle => 'Quattro attività — come nel tachigrafo';

  @override
  String get onbModesText =>
      'Cambia attività con i pulsanti della schermata principale. I contatori vanno da soli — anche ad app chiusa.';

  @override
  String get onbModeDriving => 'Il veicolo si muove, sei al volante.';

  @override
  String get onbModeWork => 'Carico, controllo del veicolo, documenti.';

  @override
  String get onbModeAvailability =>
      'Attesa: coda al carico, frontiera, secondo conducente al volante.';

  @override
  String get onbModeRest =>
      'Pause e riposo. A fine turno: «Chiudi la giornata».';

  @override
  String get onbSetupTitle => 'Un paio di impostazioni';

  @override
  String get onbSetupText => 'Potrai cambiarle più tardi nelle impostazioni.';

  @override
  String get onbMobilityHint => 'Attivalo se fai viaggi internazionali';

  @override
  String onbNotifyText(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuti',
      one: '$minutes minuto',
    );
    return 'Ti avviseremo $_temp0 prima della pausa e della fine della giornata lavorativa — anche ad app chiusa.';
  }

  @override
  String get onbAutoText =>
      'Parti — attiviamo la guida, ti fermi — altre mansioni. Dopo il riposo prima chiediamo. Usiamo solo la velocità GPS: le coordinate non vengono salvate né inviate.';

  @override
  String get onbAutoLater => 'Potrai attivarlo più tardi nelle impostazioni.';

  @override
  String languageButton(String language) {
    return 'Lingua: $language';
  }

  @override
  String get vehicleVan => 'Furgone 2,5–3,5 t';

  @override
  String get onbRulesTitle => 'Le regole principali';

  @override
  String get onbRulesText => 'Uguali per camion, autobus e furgoni.';

  @override
  String get onbRulesMore =>
      'Tutte le regole spiegate — «Altro» → «Guida e regole».';

  @override
  String get guideTitle => 'Guida e regole';

  @override
  String get guideHowTo => 'Come si usa';

  @override
  String get guideStep1 =>
      'Cambia attività con i pulsanti della schermata principale: guida, riposo, lavoro o disponibilità.';

  @override
  String get guideStep2 =>
      'Indica il paese di inizio e fine turno — come nel tachigrafo.';

  @override
  String get guideStep3 =>
      'Ti avvisiamo in anticipo della pausa e della fine della giornata. Hai sbagliato? L’orario si può correggere.';

  @override
  String get guideRules => 'Regole UE e AETR';

  @override
  String get guideContinuous => 'Guida senza pausa';

  @override
  String guideContinuousText(String full, String first, String second) {
    return 'Poi una pausa di $full. Si può frazionare: prima $first, poi $second.';
  }

  @override
  String get guideDailyDriving => 'Guida al giorno';

  @override
  String guideDailyDrivingText(String extended) {
    return 'Due volte a settimana è ammessa fino a $extended.';
  }

  @override
  String get guideWeeklyDriving => 'Guida alla settimana';

  @override
  String guideWeeklyDrivingText(String fortnight) {
    return 'In due settimane consecutive qualsiasi — non oltre $fortnight.';
  }

  @override
  String get guideDailyRest => 'Riposo giornaliero';

  @override
  String guideDailyRestText(String reduced, String first, String second) {
    return 'Tra due riposi settimanali si può ridurre a $reduced — fino a tre volte. Si può anche frazionare: $first + $second.';
  }

  @override
  String get guideWorkday => 'Giornata lavorativa';

  @override
  String guideWorkdayText(String window, String regular, String reduced) {
    return 'Il turno e il suo riposo stanno in $window: $regular prima di un riposo regolare, $reduced prima di uno ridotto.';
  }

  @override
  String guideWorkdaySpoken(int first, int second) {
    String _temp0 = intl.Intl.pluralLogic(
      second,
      locale: localeName,
      other: '$second ore',
      one: '$second ora',
    );
    return '$first o $_temp0';
  }

  @override
  String get guideWeeklyRest => 'Riposo settimanale';

  @override
  String guideWeeklyRestText(String reduced) {
    return 'Ridotto — $reduced, con compensazione entro la fine della terza settimana. Il riposo regolare non si può trascorrere in cabina.';
  }

  @override
  String get guideWorkWeek => 'Settimana lavorativa';

  @override
  String guideWorkWeekText(String period) {
    return 'Il prossimo riposo settimanale inizia al più tardi 6 × $period dopo la fine del precedente.';
  }

  @override
  String get guideCard => 'Carta del conducente';

  @override
  String guideCardText(String days) {
    return 'La carta si scarica almeno ogni $days.';
  }

  @override
  String get guideModes => 'Colori e icone';

  @override
  String get guideNewbie => 'Prima volta con il tachigrafo';

  @override
  String get guideNewbieCard =>
      'La carta resta nel tachigrafo per tutto il turno';

  @override
  String get guideNewbieCardText =>
      'Inserisci la carta a inizio turno e toglila alla fine. Quello che hai fatto senza carta — lavoro, disponibilità o riposo — inseriscilo a mano al prossimo inserimento.';

  @override
  String get guideNewbieApp => 'L’app non sostituisce il tachigrafo';

  @override
  String get guideNewbieAppText =>
      'La registrazione ufficiale è nel tachigrafo. Cambia attività sia lì sia qui — così i contatori coincideranno.';

  @override
  String get guideNewbieBreak => 'La pausa è solo riposo';

  @override
  String get guideNewbieBreakText =>
      'Durante la pausa non si può guidare né lavorare. Carico e scarico sono altre mansioni, non pausa.';

  @override
  String get guideNewbieRestPlace => 'Dove riposare';

  @override
  String get guideNewbieRestPlaceText =>
      'Il riposo giornaliero e quello settimanale ridotto si possono fare nel veicolo se ha una cuccetta ed è fermo. Il riposo settimanale regolare e la compensazione — solo fuori dal veicolo.';

  @override
  String get guideNewbieCountry => 'Paesi';

  @override
  String get guideNewbieCountryText =>
      'Il paese si inserisce nel tachigrafo a inizio e fine turno. Il tachigrafo intelligente di seconda generazione registra da solo l’attraversamento della frontiera; nei più vecchi il paese si inserisce alla prima sosta dopo la frontiera.';

  @override
  String guideVanText(String date) {
    return 'Le regole sono le stesse dei camion. Dal $date valgono per i furgoni oltre 2,5 t compreso il rimorchio — nel trasporto internazionale di merci e nel cabotaggio. Un furgone così ha un tachigrafo intelligente di seconda generazione, il conducente ha la carta.';
  }

  @override
  String get guideVanCheck => 'Le regole valgono per il tuo viaggio?';

  @override
  String get guideVanTrip => 'Viaggio';

  @override
  String get guideVanTripHint =>
      'Cabotaggio — trasporto all’interno di un altro paese UE';

  @override
  String get guideVanDomestic => 'Nazionale';

  @override
  String get guideVanCrossBorder => 'All’estero o cabotaggio';

  @override
  String get guideVanCarriage => 'Trasporto';

  @override
  String get guideVanHire => 'Per conto terzi';

  @override
  String get guideVanOwn => 'In conto proprio';

  @override
  String get guideVanNonCommercial => 'Non commerciale';

  @override
  String get guideVanCarriageHint =>
      'Conto proprio — merci, materiali o attrezzi della tua azienda. Non commerciale — senza pagamento né guadagno, non legato al lavoro';

  @override
  String get guideVanMain => 'Guidare è il tuo lavoro principale?';

  @override
  String get yes => 'Sì';

  @override
  String get no => 'No';

  @override
  String get guideVanApplies => 'Le regole valgono';

  @override
  String get guideVanNotApply => 'Le regole non valgono';

  @override
  String get guideVanAppliesText =>
      'Servono tachigrafo e carta del conducente, i limiti sono quelli del camion.';

  @override
  String guideVanNotYetText(String date) {
    return 'Fino al $date i furgoni non erano soggetti alle regole.';
  }

  @override
  String get guideVanDomesticText =>
      'Il regolamento UE non si applica ai furgoni nel trasporto nazionale. Verifica le regole del tuo paese.';

  @override
  String get guideVanOwnText =>
      'Eccezione: trasporto per esigenze proprie, e guidare non è il lavoro principale.';

  @override
  String get guideVanNonCommercialText =>
      'Eccezione: trasporto senza pagamento né guadagno, non legato al lavoro.';

  @override
  String get guideVanNotes =>
      'Con il rimorchio oltre 3,5 t — regole come per il camion, anche in ambito nazionale. Viaggio in parte fuori dall’UE — verso Ucraina, Moldavia, Turchia, Balcani — chiedi al vettore: non c’è un’interpretazione unica.';

  @override
  String get guideDisclaimer =>
      'TachoGo aiuta a pianificare il tempo, ma non sostituisce il tachigrafo e non è una consulenza legale. L’app non è affiliata alle autorità dell’UE o dei paesi europei. Testo ufficiale delle regole — regolamento (CE) n. 561/2006 e accordo AETR.';

  @override
  String get guideSources => 'Dove verificare';

  @override
  String get guideOfficialText => 'Testo ufficiale del regolamento 561/2006';

  @override
  String get moreAbout => 'Informazioni sull’app';

  @override
  String get aboutLicenses => 'Licenze open source';

  @override
  String get aboutLicensesHint => 'Librerie e font con cui è realizzata l’app';

  @override
  String get moreDisclaimer =>
      'TachoGo aiuta a pianificare tempi di guida e riposo, ma non sostituisce il tachigrafo e non è una consulenza legale. L’app non è affiliata alle autorità dell’UE o dei paesi europei.';

  @override
  String get morePrivacy => 'Informativa sulla privacy';

  @override
  String get moreTerms => 'Condizioni d’uso';

  @override
  String linkFailed(String url) {
    return 'Impossibile aprire il browser. Indirizzo della pagina: $url';
  }

  @override
  String get problemTitle => 'Segnala un problema';

  @override
  String get problemHint =>
      'Versione beta: il rapporto arriva agli sviluppatori';

  @override
  String get problemText =>
      'Il rapporto contiene la versione dell’app, il modello del telefono, le impostazioni, i permessi, il calendario delle notifiche e il registro degli ultimi due giorni. Non contiene coordinate. Scegli e-mail o messaggistica e descrivi cosa è successo.';

  @override
  String get problemSend => 'Invia';

  @override
  String get problemSubject => 'TachoGo — problema nella beta';

  @override
  String get problemPrompt => 'Cosa è successo e quando (con parole tue):';

  @override
  String get problemFailed => 'Impossibile aprire l’invio. Riprova.';

  @override
  String get transferTitle => 'Trasferisci su un altro telefono';

  @override
  String get transferHint => 'Il registro come file via messaggistica o e-mail';

  @override
  String get transferText =>
      'Sul vecchio telefono salva il registro in un file e invialo a te stesso: via messaggistica, e-mail o nel cloud. Sul nuovo apri questa schermata e carica il file: registro, scarichi della carta e impostazioni di calcolo verranno trasferiti.';

  @override
  String get transferSave => 'Salva registro in un file';

  @override
  String get transferLoad => 'Carica registro da file';

  @override
  String get transferConfirmTitle => 'Caricare il registro?';

  @override
  String transferConfirmRange(String from, String to) {
    return 'Il file contiene il registro dal $from al $to.';
  }

  @override
  String get transferConfirmReplace =>
      'Il registro di questo telefono sarà sostituito da quello del file.';

  @override
  String get transferConfirm => 'Carica';

  @override
  String get transferDone => 'Registro caricato';

  @override
  String get transferEmpty => 'Il file non contiene voci di registro';

  @override
  String get transferNotBackup =>
      'Non è un file di registro TachoGo: scegli il file tachogo-journal';

  @override
  String get transferNewer =>
      'Il file è stato salvato in una versione più recente di TachoGo: aggiorna l’app';

  @override
  String get transferDamaged =>
      'Il file del registro è danneggiato: salvalo di nuovo sul vecchio telefono';

  @override
  String get transferFailed =>
      'Il registro non è stato caricato. Sul telefono è rimasto tutto com’era';

  @override
  String get transferSaveFailed => 'Impossibile salvare il file. Riprova.';

  @override
  String get rowCompensation => 'Compensazione';

  @override
  String get compensationAttach => 'da aggiungere a un riposo di almeno 9 h';

  @override
  String compensationRestUntil(String time) {
    return 'riposo fino a $time';
  }

  @override
  String get compensationTooLate => 'scadenza non raggiungibile';

  @override
  String get compensationTakenHere => 'aggiunta a questo riposo';

  @override
  String get chipCompensationDone => 'saldata';

  @override
  String get chipCompensationSoon => 'scadenza vicina';

  @override
  String get chipCompensationOverdue => 'scaduta';

  @override
  String compensationDebt(String time) {
    return 'debito $time';
  }

  @override
  String compensationRepaidOn(String date) {
    return 'saldata il $date';
  }

  @override
  String compensationAttachBy(String date) {
    return 'da aggiungere entro il $date';
  }

  @override
  String compensationTakenValue(String time) {
    return 'compensazione $time';
  }

  @override
  String get notifyCompensationTakenTitle => 'Compensazione presa';

  @override
  String notifyCompensationTakenText(String time) {
    return 'Il debito di $time per un riposo settimanale ridotto è saldato.';
  }

  @override
  String get bansTitle => 'Divieti di circolazione';

  @override
  String get bansHint => 'Dove e quando i camion non possono circolare';

  @override
  String get bansForTrucks => 'Per camion oltre 12 t';

  @override
  String get bansMapLabel => 'Mappa dei divieti di circolazione in Europa';

  @override
  String get bansLegendActive => 'Divieto ora';

  @override
  String get bansLegendSoon => 'Divieto a breve';

  @override
  String get bansLegendPartial => 'Parziale';

  @override
  String get bansLegendClear => 'Si può circolare';

  @override
  String get bansLegendRoads => 'Alcune strade';

  @override
  String get bansLegendNoData => 'Nessun dato';

  @override
  String bansActiveUntil(String time) {
    return 'Divieto fino a $time';
  }

  @override
  String bansSoonFrom(String time) {
    return 'Divieto da $time';
  }

  @override
  String bansClearUntil(String time) {
    return 'Si può circolare fino a $time';
  }

  @override
  String get bansClearWeek => 'Nessun divieto nei prossimi 7 giorni';

  @override
  String bansPartialUntil(String time) {
    return 'Divieto parziale fino a $time';
  }

  @override
  String get bansSomeRoads => 'Divieti su alcune strade';

  @override
  String get bansNone => 'Nessun divieto generale';

  @override
  String get bansNowTitle => 'Ora';

  @override
  String get bansRules => 'Regole';

  @override
  String get bansUpcoming => 'Prossimi divieti';

  @override
  String get bansNoUpcoming => 'Nessun divieto nelle prossime due settimane';

  @override
  String get bansSources => 'Dove verificare';

  @override
  String bansUpdated(String date, String time) {
    return 'Regole aggiornate il $date alle $time, controllate una volta al giorno.';
  }

  @override
  String bansNotUpdated(String date) {
    return 'Regole del $date: si aggiorneranno quando c\'è internet.';
  }

  @override
  String get bansLocalTime => 'Orari locali del paese.';

  @override
  String get bansNeedsCheck =>
      'Le fonti non coincidono: verifica quella ufficiale prima del viaggio.';

  @override
  String get bansDisclaimer =>
      'Informazione indicativa, non fonte ufficiale: esistono deroghe (merci deperibili, autorizzazioni) e divieti locali. Verifica il percorso sulla fonte del paese.';

  @override
  String get bansProvisional =>
      'Provvisorio: il calendario del paese per quest’anno non è ancora pubblicato';

  @override
  String bansKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'weekend': 'Fine settimana',
      'holiday': 'Festivo',
      'holidayEve': 'Vigilia di festivo',
      'summer': 'Divieto estivo',
      'night': 'Divieto notturno',
      'other': 'Secondo il calendario del paese',
    });
    return '$_temp0';
  }

  @override
  String bansScope(String scope) {
    String _temp0 = intl.Intl.selectLogic(scope, {
      'allRoads': 'tutte le strade',
      'mainRoads': 'autostrade e strade principali',
      'someRoads': 'alcune strade',
      'someRegions': 'alcune regioni',
      'other': 'non per tutti i veicoli',
    });
    return '$_temp0';
  }

  @override
  String bansOver(String tonnes) {
    return 'oltre $tonnes t';
  }

  @override
  String get bansRuleHolidays => 'Festivi';

  @override
  String get bansRuleNights => 'Ogni notte';

  @override
  String bansRuleCalendar(String year) {
    return 'Giorni del calendario $year';
  }

  @override
  String bansSeason(String from, String to) {
    return 'dal $from al $to';
  }

  @override
  String bansSpanEve(String from, String to) {
    return 'la vigilia $from – $to';
  }

  @override
  String get bansRoadsText =>
      'Gli orari dipendono dalla strada e cambiano ogni anno: consulta la fonte del paese.';

  @override
  String get bansNoneText =>
      'Nessun divieto generale per i camion. Possono esserci limitazioni per merci pericolose e su alcuni tratti.';

  @override
  String get bansCountries => 'Paesi';

  @override
  String get bansCurrentCountry => 'Sei qui';

  @override
  String get settingsBaseCountry => 'Paese dell’azienda';

  @override
  String get settingsBaseCountryHint =>
      'Dove ha sede l’azienda: lì non si possono fare due riposi settimanali ridotti consecutivi';

  @override
  String get baseCountryNotSet => 'Non scelto';

  @override
  String get baseCountryCardTitle => 'Indica il paese dell’azienda';

  @override
  String get baseCountryCardText =>
      'Senza di esso non si può verificare se sono ammessi due riposi settimanali ridotti consecutivi né contare i giorni lavorativi';

  @override
  String get onbBaseCountryRequired =>
      'Scegli il paese dell’azienda per continuare';

  @override
  String get weeklyReducedNoBase => 'nel paese dell’azienda — serve regolare';

  @override
  String get workDaysTitle => 'Giorni lavorativi';

  @override
  String get workDaysHint =>
      'Giorni lavorativi e di riposo — nel paese dell’azienda e all’estero';

  @override
  String workDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'giorni lavorativi',
      one: 'giorno lavorativo',
    );
    return '$_temp0';
  }

  @override
  String get workDaysWorking => 'Giorno lavorativo';

  @override
  String get workDaysWeekendsAbroad => 'Giorni di riposo all’estero';

  @override
  String get workDaysWeekendsAbroadHint =>
      'Senza lavoro, almeno parte del giorno all’estero';

  @override
  String get workDaysWeekendAbroad => 'Giorno di riposo all’estero';

  @override
  String get workDaysWeekendsHome => 'Giorni di riposo nel paese dell’azienda';

  @override
  String get workDaysWeekendsHomeHint =>
      'Senza lavoro, tutto il giorno nel paese dell’azienda';

  @override
  String get workDaysWeekendHome => 'Giorno di riposo nel paese dell’azienda';

  @override
  String get workDaysNoData => 'Nessun dato';

  @override
  String get workDaysPrevMonth => 'Mese precedente';

  @override
  String get workDaysNextMonth => 'Mese successivo';

  @override
  String get workDaysNoBase =>
      'Indica il paese dell’azienda: senza di esso i giorni non si possono contare.';

  @override
  String get workDaysRule =>
      'Un giorno lavorativo ha guida o altro lavoro, e all’estero anche disponibilità. Gli altri giorni sono di riposo. I paesi vengono dai turni nella schermata principale. I giorni lavorativi sono pieni, il grigio significa senza dati.';

  @override
  String get violationsTitle => 'Infrazioni';

  @override
  String get violationsHint => 'Gli ultimi 56 giorni, con le tue spiegazioni';

  @override
  String violationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'infrazioni in 56 giorni',
      one: 'infrazione in 56 giorni',
    );
    return '$_temp0';
  }

  @override
  String get violationsPeriod => 'Periodo di controllo';

  @override
  String get violationsUnexplained => 'Senza spiegazione';

  @override
  String get violationsEmpty => 'Nessuna infrazione in 56 giorni';

  @override
  String get violationsEmptyText =>
      'Le infrazioni del registro compariranno qui da sole.';

  @override
  String get violationsRule =>
      'In un controllo su strada si guardano le registrazioni di 56 giorni: per questo tempo un’infrazione resta nell’elenco. Aggiungi una spiegazione finché ricordi il motivo: coda, nessun posto nel parcheggio, ritardo al carico. È un promemoria per te: l’ispettore controlla il tachigrafo, e il motivo ufficiale si scrive a mano su una stampa.';

  @override
  String violationsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Ancora $days giorni nel periodo di controllo',
      one: 'Ancora $days giorno nel periodo di controllo',
    );
    return '$_temp0';
  }

  @override
  String get violationsActive => 'ora';

  @override
  String violationsOver(String time) {
    return 'Superamento di $time';
  }

  @override
  String violationsLate(String time) {
    return 'Ritardo di $time';
  }

  @override
  String violationsShort(String time) {
    return 'Riposo mancante: $time';
  }

  @override
  String get violationsNoNote => 'senza spiegazione';

  @override
  String get violationsNoteAdd => 'Aggiungi una spiegazione';

  @override
  String get violationsNoteTitle => 'Spiegazione dell’infrazione';

  @override
  String get violationsNoteHint =>
      'Per esempio: coda, nessun posto nel parcheggio';

  @override
  String get violationsNote => 'Spiegazione';

  @override
  String get tachoTitle => 'Tachigrafo via Bluetooth';

  @override
  String get tachoHint => 'Beta: attività e tempi direttamente dal tachigrafo';

  @override
  String get tachoBeta => 'Beta · sola lettura';

  @override
  String get tachoLead =>
      'L’app legge attività e tempi da un tachigrafo Smart 2 (VDO DTCO 4.1a o successivo). Non salva nulla e non modifica nulla nel tachigrafo.';

  @override
  String get tachoStepCard =>
      'Inserisci la carta del conducente nel tachigrafo.';

  @override
  String get tachoStepConsent =>
      'Nel menu del tachigrafo consenti la trasmissione dei dati ITS: senza, il Bluetooth del tachigrafo resta spento.';

  @override
  String get tachoStepPair =>
      'Sul tachigrafo apri Bluetooth → associazione. Poi, nelle impostazioni Bluetooth del telefono, scegli il tachigrafo e conferma le stesse 6 cifre sul telefono e sul tachigrafo.';

  @override
  String get tachoFind => 'Trova tachigrafo';

  @override
  String get tachoSearching => 'Cerchiamo un tachigrafo vicino…';

  @override
  String get tachoSearchHint =>
      'Il tachigrafo non è nell’elenco? Apri il menu Bluetooth del tachigrafo e avvia la connessione.';

  @override
  String get tachoShowAll => 'Tutti i dispositivi Bluetooth';

  @override
  String get tachoUnnamed => 'Senza nome';

  @override
  String get tachoStop => 'Interrompi';

  @override
  String tachoConnecting(String name) {
    return 'Connessione a $name…';
  }

  @override
  String get tachoPairHint =>
      'Compaiono 6 cifre? Controlla che siano uguali su telefono e tachigrafo e conferma su entrambi.';

  @override
  String get tachoWaiting => 'In attesa dei dati dal tachigrafo…';

  @override
  String get tachoNoConsent =>
      'Il tachigrafo non condivide i dati del conducente. Attiva la trasmissione dei dati (ITS) nel suo menu.';

  @override
  String get tachoNoDriverData =>
      'Il tachigrafo non ha ancora inviato i dati del conducente.';

  @override
  String get tachoMoving => 'in marcia';

  @override
  String get tachoStanding => 'ferma';

  @override
  String get tachoModeUnknown => 'Attività sconosciuta';

  @override
  String get tachoCoDriver => 'Secondo conducente';

  @override
  String get tachoCurrentActivity => 'Attività in corso da';

  @override
  String get tachoLeftSection => 'Rimanente';

  @override
  String get tachoUntilDailyRest => 'Al riposo giornaliero';

  @override
  String get tachoUntilWeeklyRest => 'Al riposo settimanale';

  @override
  String get tachoShiftLeft => 'Guida nel turno';

  @override
  String get tachoWeekLeft => 'Guida nella settimana';

  @override
  String get tachoNote =>
      'I valori arrivano dal tachigrafo e si aggiornano ogni pochi secondi. Finché c’è il collegamento, l’attività nel registro di TachoGo segue il tachigrafo.';

  @override
  String get tachoDisconnect => 'Disconnetti';

  @override
  String get tachoNoPermission =>
      'Consenti l’accesso ai dispositivi nelle vicinanze: senza, il telefono non trova il tachigrafo.';

  @override
  String get tachoAllow => 'Consenti';

  @override
  String get tachoBluetoothOff => 'Il Bluetooth del telefono è spento.';

  @override
  String get tachoTurnOn => 'Attiva Bluetooth';

  @override
  String get tachoLocationOff =>
      'Su questo telefono la ricerca Bluetooth funziona solo con la posizione attiva.';

  @override
  String get tachoUnsupported =>
      'Questo telefono non supporta il Bluetooth LE: non può collegarsi al tachigrafo.';

  @override
  String get tachoRetry => 'Riprova';

  @override
  String get tachoFailScan => 'La ricerca non è partita.';

  @override
  String get tachoFailUnsupported => 'Questo dispositivo non è supportato.';

  @override
  String get tachoFailLost =>
      'La connessione con il tachigrafo si è interrotta.';

  @override
  String get tachoLogTitle => 'Registro di scambio · versione sviluppatore';

  @override
  String get tachoLogEmpty => 'Ancora vuoto: avvia la ricerca del tachigrafo.';

  @override
  String get tachoLogCopy => 'Copia registro';

  @override
  String get tachoLogCopied => 'Registro copiato — incollalo in un messaggio.';

  @override
  String get tachoFailPairing =>
      'L’associazione non è terminata. Rimuovi il tachigrafo nelle impostazioni Bluetooth del telefono, riapri Bluetooth → associazione sul tachigrafo e sceglilo sul telefono. Non riprovare subito: se non riesce, aspetta qualche minuto.';

  @override
  String get tachoStepConnect =>
      'Quando sul display del tachigrafo compare il simbolo Bluetooth, tocca il pulsante qui sotto e scegli il tachigrafo.';

  @override
  String get tachoFailNotBonded =>
      'Il telefono non è ancora associato al tachigrafo. Sul tachigrafo apri Bluetooth → associazione, poi scegli il tachigrafo nelle impostazioni Bluetooth del telefono e conferma le 6 cifre su entrambi. Quindi torna qui.';

  @override
  String get tachoOpenBluetooth => 'Impostazioni Bluetooth';

  @override
  String get tachoLinkTitle => 'Attività dal tachigrafo';

  @override
  String tachoLinkHint(String name) {
    return '$name: cambia l’attività sul tachigrafo, l’app la segue da sola.';
  }

  @override
  String get tachoCardRead => 'Leggi la carta';

  @override
  String get tachoCardConfirmTitle => 'Leggere la carta tramite il tachigrafo?';

  @override
  String get tachoCardConfirmText =>
      'Il tachigrafo segnerà sulla carta che è stata letta oggi e ricomincerà a contare 28 giorni fino al promemoria di scarico.';

  @override
  String tachoCardReading(int kb) {
    return 'Lettura della carta… $kb KB';
  }

  @override
  String get tachoCardKeep =>
      'Non estrarre la carta e non toccare il tachigrafo durante la lettura.';

  @override
  String tachoCardDone(int kb) {
    return 'Carta letta: $kb KB.';
  }

  @override
  String get tachoCardNotNow =>
      'La carta si legge solo a veicolo fermo, con una sola carta conducente nel tachigrafo e non verso le 00:00 o le 12:00 UTC.';

  @override
  String get tachoCardFailed =>
      'Lettura non riuscita. Il tachigrafo potrebbe aver già segnato la lettura sulla carta: riprova più tardi.';

  @override
  String get tachoCardShare => 'Condividi il file della carta';

  @override
  String get tachoReconcile => 'Confronta con il registro';

  @override
  String get tachoReconcileTitle => 'Confronto con la carta';

  @override
  String tachoReconcileSummary(int days, int same, int diff) {
    return 'Giorni: $days · coincidono: $same · con differenze: $diff';
  }

  @override
  String get tachoReconcileCard => 'Carta';

  @override
  String get tachoReconcileSame => 'coincide';

  @override
  String tachoReconcileDiff(String time) {
    return 'differenza di $time';
  }

  @override
  String get tachoReconcileEmpty =>
      'Il registro di TachoGo non ha voci per i giorni presenti sulla carta.';

  @override
  String get tachoReconcileError => 'Impossibile leggere il file della carta.';

  @override
  String get tachoImport => 'Trasferisci nel registro';

  @override
  String get tachoImportTitle => 'Trasferire i dati della carta nel registro?';

  @override
  String tachoImportText(String holder, String from, String until) {
    return '$holder. Le voci di TachoGo dal $from al $until saranno sostituite dai dati della carta. Dove la carta non conosce l’attività restano le voci del registro; dove è tutto vuoto, riposo. Le vecchie voci restano salvate e si possono ripristinare.';
  }

  @override
  String tachoImportHolder(String name, String number) {
    return '$name, carta …$number';
  }

  @override
  String get tachoImportUnknownHolder => 'Carta senza dati del titolare';

  @override
  String get tachoImportDone =>
      'I dati della carta sono stati trasferiti nel registro.';

  @override
  String get tachoImportUndo => 'Ripristina com’era';

  @override
  String get tachoImportUndone => 'Il registro è tornato com’era.';

  @override
  String get tachoImportForeign =>
      'È la carta di un altro conducente: il registro è legato a un’altra carta. Il confronto si può vedere, trasferire no.';

  @override
  String get tachoReconcileImportNote =>
      'La carta prevale sul registro: è quella che vede l’ispettore. «Trasferisci nel registro» sostituisce le voci di TachoGo degli ultimi 56 giorni con i dati della carta.';

  @override
  String get tachoMakerTitle => 'Il tuo tachigrafo';

  @override
  String get tachoSeStepConsent =>
      'Quando il tachigrafo chiede se può trasmettere i dati personali, rispondi «sì». Se hai risposto «no»: menu Impostazioni → Consenso del conducente.';

  @override
  String get tachoSeStepBluetooth =>
      'Nel menu del tachigrafo attiva il Bluetooth: Impostazioni → Bluetooth → Attiva Bluetooth.';

  @override
  String get tachoSeStepPair =>
      'Lì stesso scegli «Associa nuovo dispositivo»: hai 5 minuti per l’associazione. Nelle impostazioni Bluetooth del telefono scegli SE5000-… e conferma l’associazione sul telefono e sul tachigrafo.';

  @override
  String get tachoSeStepConnect =>
      'Quando il tachigrafo mostra che l’associazione è completata, tocca il pulsante qui sotto e scegli il tachigrafo.';

  @override
  String get tachoSeFailNotBonded =>
      'Il telefono non è ancora associato al tachigrafo. Nel menu del tachigrafo: Impostazioni → Bluetooth → Associa nuovo dispositivo, poi entro 5 minuti scegli il tachigrafo nelle impostazioni Bluetooth del telefono. Quindi torna qui.';

  @override
  String get tachoSeFailPairing =>
      'L’associazione non è riuscita. Rimuovi il tachigrafo nelle impostazioni Bluetooth del telefono e il telefono dall’elenco dei dispositivi del tachigrafo, poi associali di nuovo. Dopo un cambio di carta del conducente bisogna associarli di nuovo.';

  @override
  String get tachoUnverified =>
      'Questo tachigrafo non è ancora stato provato con TachoGo: mostriamo i suoi dati, ma non teniamo il registro in base a essi. Confronta i valori con il display del tachigrafo e, se qualcosa non torna, segnala un problema.';

  @override
  String get tachoSoftware => 'Versione software';

  @override
  String tachoUpdateNeeded(String model) {
    return 'Il software del tachigrafo va aggiornato a $model.';
  }

  @override
  String get iosLocationUsage =>
      'TachoGo attiva da solo «Guida» quando il veicolo parte e «Altre mansioni» dopo la sosta. Le coordinate non vengono salvate né inviate — serve solo la velocità per rilevare il movimento.';

  @override
  String get iosBluetoothUsage =>
      'TachoGo si collega al tachigrafo via Bluetooth e legge l’attività, i tempi e i dati della carta del conducente. Nel tachigrafo non viene modificato nulla.';
}
