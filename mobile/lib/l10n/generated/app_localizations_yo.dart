// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Yoruba (`yo`).
class AppLocalizationsYo extends AppLocalizations {
  AppLocalizationsYo([String locale = 'yo']) : super(locale);

  @override
  String get appTagline => 'Ọjọ́ kan, ipa kan';

  @override
  String get navHome => 'Ilé';

  @override
  String get navWord => 'Ọ̀rọ̀';

  @override
  String get navPrayer => 'Àdúrà';

  @override
  String get navImpact => 'Ipa';

  @override
  String get navProfile => 'Profáìlì';

  @override
  String get authWelcome => 'Ẹ kú àbọ̀ sí Impact-365';

  @override
  String get authSubtitle => 'Ọjọ́ tuntun. Ìpàdé tuntun pẹ̀lú Ọlọ́run.';

  @override
  String get authEmail => 'Ímeèlì';

  @override
  String get authPassword => 'Ọ̀rọ̀ aṣínà';

  @override
  String get authFullName => 'Orúkọ kíkún';

  @override
  String get authSignIn => 'Wọlé';

  @override
  String get authSignUp => 'Ṣẹ̀dá àkáǹtì mi';

  @override
  String get authNoAccount => 'O kò ní àkáǹtì? Forúkọsílẹ̀';

  @override
  String get authHaveAccount => 'O ti ní àkáǹtì? Wọlé';

  @override
  String get authCheckEmail => 'Ṣàyẹ̀wò ímeèlì rẹ láti jẹ́rìí àkáǹtì rẹ.';

  @override
  String get authInvalid => 'Kún gbogbo àyè (ọ̀rọ̀ aṣínà: ó kéré tán lẹ́tà 6).';

  @override
  String homeGreeting(String name) {
    return 'Ẹ kú ọjọ́, $name.';
  }

  @override
  String get homeGreetingDefault => 'Olùfipa';

  @override
  String get homeSubtitle => 'Ọjọ́ tuntun.\nÌpàdé tuntun pẹ̀lú Ọlọ́run.';

  @override
  String homeDayCounter(int day) {
    return 'Ọjọ́ $day / 365';
  }

  @override
  String get homeCurrentStreak => 'Ìtẹ̀léra lọ́wọ́lọ́wọ́';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ọjọ́ $count',
      one: 'Ọjọ́ 1',
      zero: 'Ọjọ́ 0',
    );
    return '$_temp0';
  }

  @override
  String get homeVerseOfDay => 'Ẹsẹ ọjọ́ òní';

  @override
  String get homeStartDevotion => 'BẸ̀RẸ̀ ÌFỌKÀNSÌN MI';

  @override
  String get homeThemeOfDay => 'Àkòrí ọjọ́ òní';

  @override
  String get homeToday => 'Òní';

  @override
  String get homeYourWord => 'Ọ̀rọ̀ rẹ';

  @override
  String get homeYourPrayer => 'Àdúrà rẹ';

  @override
  String get homeYourImpact => 'Ipa rẹ';

  @override
  String get homeDiscover => 'Ṣàwárí';

  @override
  String get homePray => 'Gbàdúrà';

  @override
  String get homeAct => 'Ṣe é';

  @override
  String get homeFaithJourney => 'Ìrìn àjò ìgbàgbọ́';

  @override
  String get homeFaithJourneyText =>
      'Ìdúróṣinṣin rẹ ń ṣe àgbékalẹ̀ ipa ayérayé rẹ.';

  @override
  String get homeNoDevotion => 'Kò sí ìfọkànsìn fún òní síbẹ̀. Padà wá láìpẹ́!';

  @override
  String get slotMorning => 'Òwúrọ̀';

  @override
  String get slotAfternoon => 'Ọ̀sán';

  @override
  String get slotNight => 'Alẹ́';

  @override
  String get devotionTitle => 'ÌṢẸ́JÚ 5 PẸ̀LÚ ỌLỌ́RUN';

  @override
  String get devotionGodSays => 'OHUN TÍ ỌLỌ́RUN SỌ';

  @override
  String get devotionIUnderstand => 'OHUN TÍ MO LÓYE';

  @override
  String get devotionIDo => 'OHUN TÍ MO MÁA ṢE';

  @override
  String get devotionDone => 'MO TI LÓYE';

  @override
  String get devotionCompleted => 'Ó ti parí';

  @override
  String get devotionListen => 'GBỌ́ OHÙN';

  @override
  String get devotionPause => 'DÁ OHÙN DÚRÓ';

  @override
  String get devotionQuestionTitle => 'Ṣé o ní ìbéèrè?';

  @override
  String get devotionQuestionText =>
      'Kọ ọ́, olórí kan yóò fi ayọ̀ ràn ọ́ lọ́wọ́.';

  @override
  String get devotionAskQuestion => 'Béèrè ìbéèrè mi';

  @override
  String get wordTodayTitle => 'Àwọn ìfọkànsìn òní';

  @override
  String get wordHistory => 'Àwọn ọjọ́ tó kọjá';

  @override
  String get wordNotAvailable => 'Kò tíì sí';

  @override
  String get journalTitle => 'Ìwé Àkọsílẹ̀ Mi';

  @override
  String get journalSubtitle => 'Mú àkókò díẹ̀ láti kọ̀wé.';

  @override
  String get journalQ1 => '1. Kí ni Ọlọ́run ń fi hàn mí lónìí?';

  @override
  String get journalQ1Hint =>
      'Kọ ohun tí Ọlọ́run fi sí ọkàn rẹ nípasẹ̀ Ọ̀rọ̀ Rẹ̀, ipò kan, èrò kan tàbí ẹsẹ kan.';

  @override
  String get journalQ2 => '2. Kí ni mo gbọ́dọ̀ yí padà?';

  @override
  String get journalQ2Hint =>
      'Àwọn àṣà, èrò tàbí ìwà wo ni Ọlọ́run ń pè ọ́ láti fi sílẹ̀?';

  @override
  String get journalQ3 => '3. Ta ni mo gbọ́dọ̀ gbàdúrà fún?';

  @override
  String get journalQ3Hint =>
      'Kọ orúkọ àwọn ènìyàn tàbí ipò tí o fẹ́ gbé wá síwájú Ọlọ́run.';

  @override
  String get journalGratitude => 'Ìwé ìdúpẹ́';

  @override
  String get journalGratitudeHint =>
      'Dúpẹ́ lọ́wọ́ Ọlọ́run fún nǹkan mẹ́ta lónìí.';

  @override
  String get journalWriteHere => 'Kọ síbí...';

  @override
  String get journalSave => 'Fipamọ́';

  @override
  String get journalSaved => 'A ti fi àkọsílẹ̀ pamọ́';

  @override
  String get prayerRoomTitle => 'Yàrá Àdúrà Mi';

  @override
  String get prayerRoomSubtitle =>
      'Bá Ọlọ́run sọ̀rọ̀. Gbé e kalẹ̀. Dúró. Gbà á.';

  @override
  String get prayerMyTopics => 'Àwọn kókó àdúrà mi';

  @override
  String get prayerMyTopicsSub => 'Àwọn èrò rẹ, àwọn àìní rẹ.';

  @override
  String get prayerAnswered => 'Àwọn àdúrà mi tí a ti dáhùn';

  @override
  String get prayerAnsweredSub => 'Ọlọ́run ti ṣe é. Ṣe àkọsílẹ̀.';

  @override
  String get prayerForSomeone => 'Gbàdúrà fún ẹnìkan';

  @override
  String get prayerForSomeoneSub => 'Bẹ̀bẹ̀. Rù ú. Nífẹ̀ẹ́.';

  @override
  String get prayerJournal => 'Pa ọkàn àdúrà mọ́';

  @override
  String get prayerJournalSub => 'Ṣí ìwé àkọsílẹ̀ mi.';

  @override
  String get prayerVerse => 'Ẹsẹ àdúrà';

  @override
  String get prayerAdd => 'Kókó àdúrà tuntun';

  @override
  String get prayerTitleField => 'Kókó àdúrà';

  @override
  String get prayerDetailsField => 'Àlàyé (kò pọndandan)';

  @override
  String get prayerShare => 'Pín pẹ̀lú ìjọ kí wọ́n lè gbàdúrà';

  @override
  String get prayerAnonymous => 'Má ṣe fi orúkọ hàn';

  @override
  String get prayerMarkAnswered => 'Ọlọ́run ti dáhùn!';

  @override
  String get prayerTestimony => 'Ẹ̀rí rẹ (kò pọndandan)';

  @override
  String get prayerEmpty => 'Kò sí kókó àdúrà síbẹ̀. Fi àkọ́kọ́ rẹ kún un.';

  @override
  String get prayerAnsweredEmpty => 'Àwọn àdúrà rẹ tí a dáhùn yóò hàn níbí.';

  @override
  String get prayerCommunityEmpty =>
      'Kò sí ìbéèrè àdúrà tí a pín lọ́wọ́lọ́wọ́.';

  @override
  String get prayerIPrayed => 'Mo ti gbàdúrà';

  @override
  String prayerPrayedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ènìyàn $count ti gbàdúrà',
      one: 'Ènìyàn 1 ti gbàdúrà',
      zero: 'Jẹ́ ẹni àkọ́kọ́ láti gbàdúrà',
    );
    return '$_temp0';
  }

  @override
  String get anonymous => 'Àìlórúkọ';

  @override
  String get impactTitle => 'Ipa rẹ lónìí';

  @override
  String get impactSubtitle => 'Ìṣe kékeré. Ipa ńlá.';

  @override
  String get impactChallenge => 'Ìpèníjà ọjọ́ òní';

  @override
  String get impactAccept => 'MO GBA ÌPÈNÍJÀ NÁÀ';

  @override
  String get impactDone => 'MO TI ṢE ÌPÈNÍJÀ NÁÀ';

  @override
  String get impactWeek => 'Ìtẹ̀síwájú mi ní ọ̀sẹ̀ yìí';

  @override
  String get impactStreak => 'Ìtẹ̀léra Ipa';

  @override
  String get impactTotal => 'Àpapọ̀ ipa';

  @override
  String get impactTotalSub => 'Ìṣe kékeré. Àyípadà ńlá.';

  @override
  String get impactNoChallenge => 'Kò sí ìpèníjà fún òní síbẹ̀.';

  @override
  String get impactNotePrompt => 'Báwo ló ṣe lọ? (kò pọndandan)';

  @override
  String get weekdaysShort => 'Ajé,Ìsẹ́,Rú,Bọ̀,Ẹtì,Àbá,Àìkú';

  @override
  String get monthsShort =>
      'Ṣẹ́rẹ́,Èrèlé,Ẹrẹ̀nà,Ìgbé,Ẹ̀bibi,Òkúdu,Agẹmọ,Ògún,Owewe,Ọ̀wàrà,Bélú,Ọ̀pẹ̀';

  @override
  String get sosTitle => 'Holy SOS';

  @override
  String get sosSubtitle =>
      'O kò dá wà. Pín àìní rẹ, a ń gbàdúrà a sì ń ṣiṣẹ́ pẹ̀lú rẹ.';

  @override
  String get sosBannerTitle => 'Ọlọ́run rí i. Ìdílé ń ṣiṣẹ́.';

  @override
  String get sosBannerText =>
      'Fi àìní rẹ lé wa lọ́wọ́ ní àṣírí. Ìjọ wa ń gbàdúrà fún ọ, ó sì ń ràn ọ́ lọ́wọ́ ní tòótọ́.';

  @override
  String get sosBannerTags => 'Àṣírí. Ìfẹ́. Ẹgbẹ́ ará.';

  @override
  String get sosNeedHelp => 'Mo nílò ìrànlọ́wọ́';

  @override
  String get sosNeedHelpSub => 'Fi ìbéèrè sílẹ̀';

  @override
  String get sosWantHelp => 'Mo fẹ́ ṣèrànwọ́';

  @override
  String get sosWantHelpSub => 'Ran arákùnrin tàbí arábìnrin lọ́wọ́';

  @override
  String get sosMyRequests => 'Àwọn ìbéèrè mi';

  @override
  String get sosMyRequestsSub => 'Tẹ̀lé àwọn ìbéèrè àti ìdáhùn rẹ';

  @override
  String get sosQ1 => '1. Irú àìní wo ni o fẹ́ pín?';

  @override
  String get sosQ2 => '2. Ṣàpèjúwe àìní rẹ';

  @override
  String get sosQ2Hint =>
      'Kọ àìní rẹ síbí. Ní òmìnira láti ṣàlàyé bí o ṣe fẹ́...';

  @override
  String get sosQ3 => '3. Ṣé o fẹ́ fi orúkọ rẹ pamọ́?';

  @override
  String get sosQ3Sub => 'Ìdánimọ̀ rẹ yóò wà ní àṣírí.';

  @override
  String get sosLeadersOnly => 'Àwọn olórí nìkan ni yóò rí ìbéèrè yìí';

  @override
  String get sosSend => 'Fi ìbéèrè mi ránṣẹ́';

  @override
  String get sosSent => 'A ti fi ìbéèrè rẹ ránṣẹ́. A ń gbàdúrà fún ọ.';

  @override
  String get sosOffer => 'Fún ní ìrànlọ́wọ́';

  @override
  String get sosOfferHint =>
      'Kọ ọ̀rọ̀ ìyànjú tàbí ṣàlàyé bí o ṣe lè ṣèrànwọ́...';

  @override
  String get sosOfferSent => 'O ṣé o! A ti fi ìrànlọ́wọ́ rẹ ránṣẹ́.';

  @override
  String sosOffers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ìrànlọ́wọ́ $count',
      one: 'Ìrànlọ́wọ́ 1',
      zero: 'Kò sí ìrànlọ́wọ́ síbẹ̀',
    );
    return '$_temp0';
  }

  @override
  String get sosEmpty =>
      'Kò sí àìní tí a pín lọ́wọ́lọ́wọ́. Ògo ni fún Ọlọ́run!';

  @override
  String get sosConfidential => 'Àṣírí tí a ṣèlérí';

  @override
  String get sosConfidentialText =>
      'Àwọn olórí ń bójútó gbogbo ìbéèrè pẹ̀lú ọ̀wọ̀, àṣírí àti ìfẹ́.';

  @override
  String get catPrayer => 'Àdúrà';

  @override
  String get catFinancial => 'Owó';

  @override
  String get catHealth => 'Ìlera';

  @override
  String get catEmotional => 'Ìmọ̀lára';

  @override
  String get catStudiesWork => 'Ẹ̀kọ́ / Iṣẹ́';

  @override
  String get catOther => 'Òmíràn';

  @override
  String get statusOpen => 'Ṣí sílẹ̀';

  @override
  String get statusInProgress => 'Ń lọ lọ́wọ́';

  @override
  String get statusResolved => 'Ó ti yanjú';

  @override
  String get statusClosed => 'Ó ti tì';

  @override
  String get inboxTitle => 'Ìfiránṣẹ́ & Ìkéde';

  @override
  String get inboxSubtitle => 'Dúró ní àsopọ̀. Má ṣe pàdánù ohun pàtàkì.';

  @override
  String get inboxMessages => 'Ìfiránṣẹ́';

  @override
  String get inboxNotifications => 'Ìkéde';

  @override
  String get inboxNewConversation => 'Bá olórí sọ̀rọ̀';

  @override
  String get inboxEmpty => 'Kò sí ìjíròrò síbẹ̀. Àwọn olórí rẹ wà láti gbọ́ ọ.';

  @override
  String get notificationsEmpty => 'Kò sí ìkéde síbẹ̀.';

  @override
  String get chatSubject => 'Àkòrí';

  @override
  String get chatSubjectHint =>
      'àpẹẹrẹ: Mo nílò ìmọ̀ràn, mo ń la àkókò líle kọjá...';

  @override
  String get chatFirstMessage => 'Ọ̀rọ̀ rẹ';

  @override
  String get chatFirstMessageHint =>
      'Tú ọkàn rẹ jáde. Àwọn olùṣọ́-àgùntàn àti olórí nìkan ni yóò kà á.';

  @override
  String get chatTypeMessage => 'Kọ ọ̀rọ̀ kan...';

  @override
  String get chatStart => 'Firánṣẹ́';

  @override
  String get chatPrivateNotice => 'Ìjíròrò àṣírí pẹ̀lú àwọn olórí ìjọ.';

  @override
  String get chatLeader => 'Olórí';

  @override
  String get chatClosed => 'Àwọn olórí ti ti ìjíròrò yìí.';

  @override
  String get profileTitle => 'Profáìlì Mi';

  @override
  String get profileSubtitle => 'Ọlọ́run mọ̀ ọ́. Bá A rìn.';

  @override
  String get profileStreak => 'Ọjọ́ ní ìtẹ̀léra';

  @override
  String get profileImpacts => 'Ipa tí a ṣe';

  @override
  String get profileDevotions => 'Ìfọkànsìn tí a parí';

  @override
  String get profileAnswered => 'Àdúrà tí a dáhùn';

  @override
  String get profilePersonalInfo => 'Ìwífún ti ara ẹni';

  @override
  String get profilePersonalInfoSub => 'Ṣàkóso profáìlì àti àṣàyàn rẹ.';

  @override
  String get profileLanguage => 'Èdè';

  @override
  String get profileLanguageSub => 'Français, English, Yorùbá';

  @override
  String get profileSos => 'Àìní & Ìbéèrè (Holy SOS)';

  @override
  String get profileSosSub => 'Pín àìní kan. Gba ìrànlọ́wọ́.';

  @override
  String get profileMessages => 'Ìfiránṣẹ́ & Ìkéde';

  @override
  String get profileMessagesSub => 'Bá àwọn olórí rẹ sọ̀rọ̀.';

  @override
  String get profileAbout => 'Nípa wa';

  @override
  String get profileAboutSub => 'Mọ̀ síi nípa Impact-365.';

  @override
  String get profileAboutText =>
      'Impact-365 ń ràn ọ́ lọ́wọ́ láti pàdé Ọlọ́run lójoojúmọ́ nípasẹ̀ Ọ̀rọ̀ Rẹ̀, àdúrà àti ìṣe ìfẹ́.';

  @override
  String get profileSignOut => 'Jáde';

  @override
  String get profileSave => 'Fipamọ́';

  @override
  String get profileSaved => 'A ti ṣe àtúnṣe profáìlì';

  @override
  String profileImpacterSince(int days) {
    return 'Olùfipa fún ọjọ́ $days';
  }

  @override
  String get newBadge => 'TUNTUN';

  @override
  String get commonCancel => 'Fagilé';

  @override
  String get commonSubmit => 'Fi ránṣẹ́';

  @override
  String get commonRetry => 'Gbìyànjú lẹ́ẹ̀kan síi';

  @override
  String get commonError => 'Àṣìṣe kan ṣẹlẹ̀. Jọ̀wọ́ gbìyànjú lẹ́ẹ̀kan síi.';

  @override
  String get commonSeeAll => 'Wo gbogbo rẹ̀';

  @override
  String get commonToday => 'Òní';

  @override
  String get commonYesterday => 'Àná';

  @override
  String get profileVerse =>
      'Mo lè ṣe ohun gbogbo nípasẹ̀ Kírísítì tí ń fún mi ní agbára.';

  @override
  String get profileVerseRef => 'Fílípì 4:13';

  @override
  String get journalVerse =>
      'Máa ṣe àṣàrò nínú rẹ̀ lọ́sàn-án àti lóru, kí o lè kíyèsí láti ṣe gẹ́gẹ́ bí gbogbo ohun tí a kọ sínú rẹ̀.';

  @override
  String get journalVerseRef => 'Jóṣúà 1:8';

  @override
  String get prayerRoomVerse =>
      'Ẹ má ṣe ṣàníyàn nípa ohunkóhun; ṣùgbọ́n nínú ohun gbogbo, nípa àdúrà àti ẹ̀bẹ̀ pẹ̀lú ọpẹ́, ẹ jẹ́ kí ìbéèrè yín di mímọ̀ fún Ọlọ́run.';

  @override
  String get prayerRoomVerseRef => 'Fílípì 4:6';

  @override
  String get sosVerse => '« Baba yín mọ ohun tí ẹ ṣe aláìní. »';

  @override
  String get sosVerseRef => 'Mátíù 6:8';

  @override
  String get sosMyEmpty => 'O kò tíì fi ìbéèrè kankan sílẹ̀.';

  @override
  String get phoneLabel => 'Fóònù';

  @override
  String get onbSkip => 'Fò ó';

  @override
  String get onbNext => 'Tókàn';

  @override
  String get onbStart => 'Bẹ̀rẹ̀';

  @override
  String get onb1Title => 'Pàdé Ọlọ́run lójoojúmọ́';

  @override
  String get onb1Text =>
      'Ní òwúrọ̀, ọ̀sán àti alẹ́, gba ìfọkànsìn kúkúrú tó jinlẹ̀: Ọ̀rọ̀ náà, ìtumọ̀ rẹ̀, àti bí o ṣe lè gbé e lónìí.';

  @override
  String get onb2Title => 'Gbàdúrà, má ṣe rìn nìkan';

  @override
  String get onb2Text =>
      'Gbé àwọn kókó àdúrà rẹ kalẹ̀, ṣe ayẹyẹ àdúrà tí a dáhùn, kí o sì gbé àwọn ẹlòmíràn ró nínú àdúrà. Ṣé o nílò ìrànlọ́wọ́? Ìdílé ìjọ rẹ wà níbí, ní àṣírí pátápátá.';

  @override
  String get onb3Title => 'Ọjọ́ kan, ipa kan';

  @override
  String get onb3Text =>
      'Gba ìpèníjà kékeré kan lójoojúmọ́, kọ ìwé àkọsílẹ̀ rẹ, kí o sì dàgbà díẹ̀díẹ̀: ọjọ́ 365 láti fi àmì ayérayé sílẹ̀.';

  @override
  String get onbReplay => 'Wo ìfihàn náà lẹ́ẹ̀kan síi';

  @override
  String get welcomeTitle => 'Ẹ kú àbọ̀ sí';

  @override
  String get welcomeSubtitle => 'Bẹ̀rẹ̀ ìrìn àjò ẹ̀mí rẹ ní ọjọ́ kan lẹ́ẹ̀kan';

  @override
  String get welcomeSignIn => 'Wọlé';

  @override
  String get welcomeSignUp => 'Ṣẹ̀dá àkáǹtì';

  @override
  String get welcomeVerse =>
      'Àánú Olúwa kò tán, ìyọ́nú rẹ̀ kò yẹ̀; wọ́n ń di ọ̀tun ní òròòwúrọ̀.';

  @override
  String get welcomeVerseRef => 'Ẹkún Jeremáyà 3:22-23';

  @override
  String get signInTitle => 'Ẹ kú àbọ̀ padà';

  @override
  String get signInSubtitle =>
      'Wọlé láti tẹ̀síwájú nínú ìrìn àjò rẹ pẹ̀lú Ọlọ́run.';

  @override
  String get signUpTitle => 'Ṣẹ̀dá àkáǹtì rẹ';

  @override
  String get signUpSubtitle =>
      'Darapọ̀ mọ́ ìdílé Impact-365 kí o sì bẹ̀rẹ̀ lónìí.';

  @override
  String get authEmailHint => 'iwo@email.com';

  @override
  String get authPasswordHint => 'Ó kéré tán 8, lẹ́tà àti nọ́ńbà';

  @override
  String get authFullNameHint => 'Orúkọ àti orúkọ ìdílé';

  @override
  String get authConfirmPassword => 'Jẹ́rìí ọ̀rọ̀ aṣínà';

  @override
  String get authConfirmPasswordHint => 'Tún ọ̀rọ̀ aṣínà rẹ tẹ̀';

  @override
  String get authForgot => 'O gbàgbé ọ̀rọ̀ aṣínà?';

  @override
  String get authNoAccountQ => 'O kò ní àkáǹtì?';

  @override
  String get authHaveAccountQ => 'O ti ní àkáǹtì?';

  @override
  String get authErrRequired => 'Àyè yìí pọndandan';

  @override
  String get authErrEmail => 'Tẹ àdírẹ́sì ímeèlì tó tọ́';

  @override
  String get authErrPasswordShort => 'Ó kéré tán lẹ́tà 8';

  @override
  String get authErrPasswordMatch => 'Àwọn ọ̀rọ̀ aṣínà kò bára mu';

  @override
  String get authErrInvalidCredentials => 'Ímeèlì tàbí ọ̀rọ̀ aṣínà kò tọ́.';

  @override
  String get authErrEmailTaken => 'Àkáǹtì ti wà pẹ̀lú ímeèlì yìí.';

  @override
  String get authErrNotConfirmed =>
      'Jọ̀wọ́ kọ́kọ́ jẹ́rìí ímeèlì rẹ — ṣàyẹ̀wò àpótí ímeèlì rẹ.';

  @override
  String get authErrNetwork =>
      'Kò sí ìsopọ̀ íntánẹ́ẹ̀tì. Gbìyànjú lẹ́ẹ̀kan síi.';

  @override
  String get authTerms =>
      'Nípa ṣíṣẹ̀dá àkáǹtì, o gbà sí àwọn òfin ìlò àti ìlànà àṣírí wa.';

  @override
  String get authCheckEmailTitle => 'Ṣàyẹ̀wò àpótí ímeèlì rẹ';

  @override
  String authCheckEmailText(String email) {
    return 'A ti fi koodu oní-nọ́ńbà mẹ́fà ránṣẹ́ sí $email. Tẹ̀ ẹ́ sísàlẹ̀ láti mú àkáǹtì rẹ ṣiṣẹ́.';
  }

  @override
  String get authBackToSignIn => 'Padà sí ìwọlé';

  @override
  String get authResetTitle => 'Tún ọ̀rọ̀ aṣínà rẹ ṣe';

  @override
  String get authResetText =>
      'Tẹ ímeèlì rẹ, a ó fi koodu oní-nọ́ńbà mẹ́fà ránṣẹ́ sí ọ láti yan ọ̀rọ̀ aṣínà tuntun.';

  @override
  String get authResetSend => 'Fi koodu ránṣẹ́';

  @override
  String get authResetSent => 'A ti fi koodu ránṣẹ́! Ṣàyẹ̀wò àpótí ímeèlì rẹ.';

  @override
  String get authResend => 'Tún koodu náà fi ránṣẹ́';

  @override
  String authResendIn(int seconds) {
    return 'Tún fi ránṣẹ́ ní ìṣẹ́jú-àáyá $seconds';
  }

  @override
  String get authResent => 'A ti fi koodu tuntun ránṣẹ́!';

  @override
  String get authCheckSpam =>
      'O kò rí i? Ṣàyẹ̀wò fódà spam tàbí Promotions rẹ.';

  @override
  String get newPasswordTitle => 'Ọ̀rọ̀ aṣínà tuntun';

  @override
  String get newPasswordSubtitle => 'Yan ọ̀rọ̀ aṣínà tuntun fún àkáǹtì rẹ.';

  @override
  String get newPasswordLabel => 'Ọ̀rọ̀ aṣínà tuntun';

  @override
  String get newPasswordSave => 'Fi ọ̀rọ̀ aṣínà mi pamọ́';

  @override
  String get newPasswordDone => 'A ti ṣe àtúnṣe ọ̀rọ̀ aṣínà. Ẹ kú àbọ̀ padà!';

  @override
  String get authErrSamePassword =>
      'Ọ̀rọ̀ aṣínà tuntun gbọ́dọ̀ yàtọ̀ sí ti àtijọ́.';

  @override
  String get authErrRateLimit =>
      'Ìgbìyànjú ti pọ̀ jù. Dúró díẹ̀ kí o sì gbìyànjú lẹ́ẹ̀kan síi.';

  @override
  String get authErrLinkExpired =>
      'Ìjápọ̀ yìí ti parí tàbí a ti lò ó. Jọ̀wọ́ béèrè tuntun.';

  @override
  String get authErrTimeout =>
      'Olùpèsè ń pẹ́ jù láti dáhùn. Ṣàyẹ̀wò ìsopọ̀ rẹ kí o sì gbìyànjú lẹ́ẹ̀kan síi.';

  @override
  String get authErrEmailSend =>
      'A kò lè fi ímeèlì ránṣẹ́ báyìí. Jọ̀wọ́ gbìyànjú lẹ́yìn náà.';

  @override
  String get authCodeResetTitle => 'Tẹ koodu náà';

  @override
  String authCodeResetText(String email) {
    return 'A ti fi koodu oní-nọ́ńbà mẹ́fà ránṣẹ́ sí $email. Tẹ̀ ẹ́ láti yan ọ̀rọ̀ aṣínà tuntun.';
  }

  @override
  String get authCodeVerify => 'Jẹ́rìí';

  @override
  String get authErrCodeInvalid =>
      'Koodu yìí kò tọ́ tàbí ó ti parí. Ṣàyẹ̀wò rẹ̀ tàbí béèrè tuntun.';

  @override
  String get authPasswordSignInHint => 'Ọ̀rọ̀ aṣínà rẹ';

  @override
  String get authErrPasswordWeak => 'Lo lẹ́tà àti ó kéré tán nọ́ńbà kan';

  @override
  String get errRateLimit =>
      'O ń ṣe èyí léraléra jù. Dúró díẹ̀ kí o sì gbìyànjú lẹ́ẹ̀kan síi.';

  @override
  String get authErrTooManyCodes =>
      'Koodu tí kò tọ́ ti pọ̀ jù. Fún ààbò rẹ, béèrè koodu tuntun.';

  @override
  String authSignInLocked(int seconds) {
    return 'Ìgbìyànjú tí kò yọrí ti pọ̀ jù. Gbìyànjú lẹ́ẹ̀kan síi ní ìṣẹ́jú-àáyá $seconds.';
  }

  @override
  String homeHello(String name) {
    return 'Báwo ni $name 👋';
  }

  @override
  String get homeTagline => 'Ọjọ́ tuntun,\nipa tuntun.';

  @override
  String get homeReadAgain => 'TÚN ÌFỌKÀNSÌN MI KÀ';

  @override
  String get homeDevotionSoon => 'Ìfọkànsìn ń bọ̀ láìpẹ́';

  @override
  String get homeWeekDays => 'Ọjọ́';

  @override
  String homeStreakTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ọjọ́ $count léraléra',
      one: 'Ọjọ́ 1 léraléra',
      zero: 'Tan iná rẹ lónìí',
    );
    return '$_temp0';
  }

  @override
  String get homeStreakText =>
      'Ṣe ìfọkànsìn tàbí ìpèníjà kan lójoojúmọ́ kí iná rẹ má baà kú.';

  @override
  String get homeStreakTooltip => 'Ọ̀wọ́ rẹ';

  @override
  String get homeBookmarkAdded => 'A ti fi ìfọkànsìn pamọ́';

  @override
  String get homeBookmarkRemoved => 'A ti yọ ọ́ kúrò nínú àwọn tí o fi pamọ́';

  @override
  String get homeBookmarkTooltip => 'Fi ìfọkànsìn yìí pamọ́';

  @override
  String get homeFallbackVerse =>
      'Èyí ni ọjọ́ tí Olúwa dá; àwa ó máa yọ̀, inú wa ó sì máa dùn nínú rẹ̀.';

  @override
  String get homeFallbackVerseRef => 'Orin Dáfídì 118:24';

  @override
  String homeVerseQuote(String text) {
    return '“$text”';
  }

  @override
  String get wordTitle => 'Ọ̀rọ̀ Ọlọ́run';

  @override
  String get wordVerse =>
      'Ọ̀rọ̀ rẹ ni fìtílà fún ẹsẹ̀ mi, àti ìmọ́lẹ̀ sí ipa ọ̀nà mi.';

  @override
  String get wordMorning => 'Òwúrọ̀';

  @override
  String get wordMidday => 'Ọ̀sán';

  @override
  String get wordEvening => 'Alẹ́';

  @override
  String get wordMorningText => 'Oúnjẹ òòjọ́ fún ọjọ́ tuntun';

  @override
  String get wordMiddayText => 'Ìsinmi lẹ́gbẹ̀ẹ́ omi tó parọ́rọ́';

  @override
  String get wordEveningText => 'Àṣàrò fún alẹ́ àlàáfíà';

  @override
  String get wordNotYet =>
      'Ìfọkànsìn yìí kò tíì sí. Padà wá ní àsìkò díẹ̀ sí i!';

  @override
  String get wordDone => 'O ti kà á';

  @override
  String get wordNow => 'Báyìí';

  @override
  String get wordInfoTooltip => 'Nípa àwọn ìfọkànsìn';

  @override
  String get wordInfoTitle => 'Ìpàdé mẹ́ta pẹ̀lú Ọlọ́run';

  @override
  String get wordInfoText =>
      'Lójoojúmọ́, ìfọkànsìn kan ń dúró dè ọ́ ní òwúrọ̀, ní ọ̀sán àti ní alẹ́. Ọ̀kọ̀ọ̀kan ní ẹsẹ Bíbélì kan, ohun tí Ọlọ́run sọ, ohun tí ó yé ọ àti ohun tí o máa ṣe.';

  @override
  String get weekdaysLong =>
      'Ọjọ́ Ajé,Ọjọ́ Ìsẹ́gun,Ọjọ́rú,Ọjọ́bọ̀,Ọjọ́ Ẹtì,Ọjọ́ Àbámẹ́ta,Ọjọ́ Àìkú';

  @override
  String get devotionAudioSoon => 'OHÙN Ń BỌ̀ LÁÌPẸ́';

  @override
  String get devotionMenuSave => 'Fi ìfọkànsìn yìí pamọ́';

  @override
  String get devotionMenuUnsave => 'Yọ ọ́ kúrò nínú àwọn tí o fi pamọ́';

  @override
  String get devotionMenuCopy => 'Ṣe àdàkọ ẹsẹ Bíbélì';

  @override
  String get devotionCopied => 'A ti ṣe àdàkọ ẹsẹ náà';

  @override
  String get devotionMenuAsk => 'Béèrè ìbéèrè lọ́wọ́ olórí';

  @override
  String get devotionMore => 'Àwọn àṣàyàn míì';

  @override
  String get devotionNotFound => 'A kò rí ìfọkànsìn yìí.';

  @override
  String get authOrContinue => 'tàbí tẹ̀síwájú pẹ̀lú';

  @override
  String get authErrOAuth =>
      'A kò lè ṣí ojú-ìwé ìwọlé. Ṣàyẹ̀wò íntánẹ́ẹ̀tì rẹ kí o sì gbìyànjú lẹ́ẹ̀kan síi.';

  @override
  String get authGoogleSemantics => 'Tẹ̀síwájú pẹ̀lú Google';

  @override
  String get authAppleSemantics => 'Tẹ̀síwájú pẹ̀lú Apple';

  @override
  String get profilePassword => 'Ọ̀rọ̀ aṣínà';

  @override
  String get profilePasswordSub => 'Yí ọ̀rọ̀ aṣínà rẹ padà';

  @override
  String get profileDeleteAccount => 'Pa àkáǹtì mi rẹ́';

  @override
  String get profileDeleteAccountSub =>
      'Pa àkáǹtì rẹ àti àwọn ìwífún rẹ rẹ́ pátápátá';

  @override
  String get changePwTitle => 'Yí ọ̀rọ̀ aṣínà padà';

  @override
  String changePwIntro(String email) {
    return 'Fún ààbò rẹ, a ó fi koodu oní-nọ́ńbà mẹ́fà ránṣẹ́ sí $email.';
  }

  @override
  String get changePwSendCode => 'Fi koodu ránṣẹ́';

  @override
  String get changePwCodeLabel => 'Koodu tí o gbà nínú ímeèlì';

  @override
  String get changePwDone => 'A ti yí ọ̀rọ̀ aṣínà rẹ padà.';

  @override
  String get deleteTitle => 'Pa àkáǹtì rẹ rẹ́?';

  @override
  String get deleteText =>
      'Àkáǹtì rẹ àti gbogbo ìwífún rẹ (ìwé ìrántí, àdúrà, ìbéèrè ìrànlọ́wọ́, ìjíròrò) ni a ó pa rẹ́ pátápátá. A kò lè dá a padà.';

  @override
  String deleteTypeToConfirm(String word) {
    return 'Láti jẹ́rìí, kọ $word sísàlẹ̀.';
  }

  @override
  String get deleteWord => 'DELETE';

  @override
  String get deleteConfirm => 'Pa á rẹ́ pátápátá';

  @override
  String get deleteDone => 'A ti pa àkáǹtì rẹ rẹ́. Ọlọ́run bù kún ọ!';

  @override
  String get deleteErrLastAdmin =>
      'Ìwọ nìkan ni alábòójútó. Yan alábòójútó mìíràn kí o tó pa àkáǹtì rẹ rẹ́.';

  @override
  String get authSigningIn => 'A ń mú ọ wọlé…';

  @override
  String get prayerHeroTitle => 'Lo àsìkò díẹ̀ pẹ̀lú Baba rẹ';

  @override
  String get prayerHeroText =>
      'Kó gbogbo àníyàn rẹ lé E, nítorí Ó ń bìkítà fún ọ.';

  @override
  String get prayerHeroRef => '1 Pétérù 5:7';

  @override
  String get prayerOngoing => 'Ń lọ lọ́wọ́';

  @override
  String get prayerAnsweredShort => 'Ìdáhùn';

  @override
  String get prayerCommunityTitle => 'Gbàdúrà fún àwọn ẹlòmíì';

  @override
  String get prayerSeeAll => 'Wo gbogbo rẹ̀';

  @override
  String get prayerAlsoForYou => 'Fún ọ pẹ̀lú';

  @override
  String get prayerJournalShort => 'Ìwé ìrántí mi';

  @override
  String get prayerJournalShortSub => 'Kọ ohun tí Ọlọ́run fi hàn mí';

  @override
  String get prayerSosShortSub => 'Béèrè tàbí fúnni ní ìrànlọ́wọ́';

  @override
  String get prayerShortVerse => 'Ẹ máa gbàdúrà láìsinmi. — 1 Tẹsalóníkà 5:17';

  @override
  String get impactStreakLabel => 'Ọjọ́ léraléra';

  @override
  String get impactTotalLabel => 'Ìpèníjà tí o ṣe';

  @override
  String get impactWeekLabel => 'Ọ̀sẹ̀ yìí';

  @override
  String get impactMyWeek => 'Ọ̀sẹ̀ mi';

  @override
  String get impactNoChallengeTitle => 'Kò sí ìpèníjà lónìí';

  @override
  String get impactNoChallengeText =>
      'Padà wá lọ́la fún ìpèníjà tuntun. Ní báyìí ná, gbé ẹnìkan sínú àdúrà.';

  @override
  String get impactConfirmTitle => 'O ti ṣe ìpèníjà náà?';

  @override
  String get impactConfirmDone => 'MO TI ṢE É!';

  @override
  String get impactBravoTitle => 'Ẹ kú iṣẹ́!';

  @override
  String get impactBravoText =>
      'Ìṣe rẹ ṣe pàtàkì. Kí Ọlọ́run lò ó láti fọwọ́ kan ayé àwọn èèyàn lónìí.';

  @override
  String get profileSectionAccount => 'Àkáǹtì mi';

  @override
  String get profileSectionCommunity => 'Àwùjọ mi';

  @override
  String get profileSectionApp => 'Ohun èlò náà';

  @override
  String get profileEdit => 'Ṣàtúnṣe ìwífún mi';

  @override
  String profileVersion(String version) {
    return 'IMPACT-365 · ẹ̀dà $version';
  }

  @override
  String get profileSignOutTitle => 'Jáde?';

  @override
  String get profileSignOutText => 'O lè wọlé padà nígbàkúgbà.';

  @override
  String get roleLeader => 'Olórí';

  @override
  String get rolePastor => 'Pásítọ̀';

  @override
  String get roleAdmin => 'Alábòójútó';

  @override
  String get sosStepType => 'Irú àìní wo?';

  @override
  String get sosStepDescribe => 'Ṣàpèjúwe àìní rẹ';

  @override
  String get sosStepPrivacy => 'Ta ló lè rí ìbéèrè rẹ?';

  @override
  String get sosAnonymousTitle => 'Fi orúkọ pamọ́';

  @override
  String get sosAnonymousSub => 'A kò ní fi orúkọ rẹ hàn àwùjọ.';

  @override
  String get sosLeadersOnlyTitle => 'Àwọn olórí nìkan';

  @override
  String get sosLeadersOnlySub => 'Àwùjọ kò ní rí ìbéèrè rẹ.';

  @override
  String get sosDescribeRequired => 'Kọ ọ̀rọ̀ díẹ̀ nípa àìní rẹ.';

  @override
  String get sosSentTitle => 'A ti fi ìbéèrè ránṣẹ́ 🙏';

  @override
  String get sosSentText =>
      'A ń gbàdúrà fún ọ. Àwọn olórí àti ìdílé yóò dá ọ lóhùn níbí.';

  @override
  String get sosSeeMyRequests => 'Wo àwọn ìbéèrè mi';

  @override
  String get sosFilterAll => 'Gbogbo';

  @override
  String get sosOffered => 'O ti fúnni ní ìrànlọ́wọ́';

  @override
  String get sosHelperDefault => 'Arákùnrin / arábìnrin kan';

  @override
  String get sosMarkResolved => 'Àìní mi ti di píparí';

  @override
  String get sosResolveTitle => 'Sàmì sí i pé ó ti parí?';

  @override
  String get sosResolveText =>
      'Àwùjọ kò ní rí ìbéèrè rẹ mọ́. Ògo ni fún Ọlọ́run!';

  @override
  String get sosResolvedToast =>
      'Ògo ni fún Ọlọ́run! A ti sàmì sí ìbéèrè rẹ pé ó ti parí.';

  @override
  String get sosNewRequest => 'Ìbéèrè tuntun';

  @override
  String get sosOfferRequired => 'Kọ ọ̀rọ̀ kúkúrú kí o tó fi ránṣẹ́.';

  @override
  String get sosLeaderReply => 'Èsì láti ọ̀dọ̀ olórí';

  @override
  String get chatYou => 'Ìwọ';

  @override
  String get chatLeadersSubtitle => 'Àwọn pásítọ̀ àti olórí';

  @override
  String get chatToday => 'Òní';

  @override
  String get chatClosedChip => 'Ó ti parí';

  @override
  String get chatSend => 'Fi ránṣẹ́';

  @override
  String get newConvTopicsTitle => 'Yan kókó ọ̀rọ̀ kan tàbí kọ tìrẹ';

  @override
  String get topicAdvice => 'Mo nílò ìmọ̀ràn';

  @override
  String get topicPrayer => 'Ìbéèrè àdúrà';

  @override
  String get topicHard => 'Mo ń la àkókò líle kọjá';

  @override
  String get topicFaith => 'Ìbéèrè nípa ìgbàgbọ́';

  @override
  String get topicTestimony => 'Ẹ̀rí láti pín';

  @override
  String get chatSubjectRequired => 'Kọ kókó ọ̀rọ̀ kan.';

  @override
  String get chatBodyRequired => 'Kọ ọ̀rọ̀ rẹ.';

  @override
  String get inboxEmptyTitle => 'Àwọn olórí rẹ wà fún ọ';

  @override
  String get prayerMineTitle => 'Àwọn àdúrà mi';

  @override
  String get prayerPrivate => 'Ìkọ̀kọ̀';

  @override
  String get prayerSharedChip => 'Pínpín';

  @override
  String prayerAnsweredOn(String date) {
    return 'Ó gbà á ní $date';
  }

  @override
  String get commonDelete => 'Pa rẹ́';

  @override
  String get prayerDeleteConfirm => 'Ṣé kí a pa kókó àdúrà yìí rẹ́?';

  @override
  String get prayerAnsweredSheetTitle => 'Ògo ni fún Ọlọ́run! 🙌';

  @override
  String get prayerAnsweredSheetText =>
      'Sọ ohun tí Ọlọ́run ṣe. Ẹ̀rí rẹ yóò fún ìgbàgbọ́ rẹ lókun.';

  @override
  String get prayerAnsweredDone => 'A ti fi kún àwọn àdúrà rẹ tí a gbà ✨';

  @override
  String get prayerTitleRequired => 'Kọ kókó àdúrà rẹ.';

  @override
  String get prayerWhoPrays => 'Ta ló ń gbàdúrà pẹ̀lú rẹ?';

  @override
  String get prayerOnlyMe => 'Èmi nìkan';

  @override
  String get prayerOnlyMeSub => 'Láàárín ìwọ àti Ọlọ́run.';

  @override
  String get prayerWithCommunity => 'Àwùjọ';

  @override
  String get prayerWithCommunitySub => 'Àwọn ọmọ ìjọ ń gbàdúrà pẹ̀lú rẹ.';

  @override
  String get prayerCommunityVerse =>
      'Ẹ máa gbàdúrà fún ara yín. — Jákọ́bù 5:16';

  @override
  String get prayerCommunityIntro =>
      'Gbogbo àdúrà ló ṣe pàtàkì. Jẹ́ kí wọ́n mọ̀ pé o ti gbàdúrà.';

  @override
  String get prayerTestimonyLabel => 'Ẹ̀rí mi';

  @override
  String get prayerEmptyTitle => 'Kọ àdúrà rẹ àkọ́kọ́';

  @override
  String get prayerAnsweredEmptyTitle => 'Olóòótọ́ ni Ọlọ́run';

  @override
  String get journalTodayPrompt => 'Kí ni Ọlọ́run ń sọ fún ọ lónìí?';

  @override
  String get journalStart => 'Kọ ọ́';

  @override
  String get journalContinue => 'Tẹ̀síwájú';

  @override
  String get journalPages => 'Àwọn ojú-ewé mi';

  @override
  String get journalEmpty =>
      'Ìwé àkọsílẹ̀ rẹ ṣófo. Kọ ojú-ewé rẹ àkọ́kọ́ lónìí.';

  @override
  String journalStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ọjọ́ $count léraléra',
    );
    return '$_temp0';
  }

  @override
  String journalFilled(int count) {
    return '$count/4 ti parí';
  }

  @override
  String get journalThisWeek => 'Ọ̀sẹ̀ yìí';

  @override
  String get journalPickDay => 'Yan ọjọ́ kan';

  @override
  String get journalUnsaved => 'Ṣé o fẹ́ jáde láì fi pamọ́?';

  @override
  String get journalLeave => 'Jáde';

  @override
  String get journalPrivate => 'Ìwọ nìkan lo lè ka ìwé àkọsílẹ̀ rẹ.';

  @override
  String get journalThanksHint => 'Ẹ ṣé Olúwa fún...';

  @override
  String get profileSectionIdentity => 'Ìdánimọ̀ mi';

  @override
  String get profileSectionSignIn => 'Ìwọlé';

  @override
  String get profileNameRequired => 'Kọ orúkọ rẹ.';

  @override
  String get profilePhoneInvalid => 'Nọ́mbà yìí kò dàbí ẹni pé ó tọ́.';

  @override
  String get profilePhoneHint => 'Kò pọn dandan, pẹ̀lú kóòdù orílẹ̀-èdè';

  @override
  String get profileEmailLocked => 'A kò lè yí í-meèlì rẹ padà.';

  @override
  String get profileSignInMethod => 'Ọ̀nà ìwọlé';

  @override
  String get profileMethodEmail => 'Í-meèlì àti ọ̀rọ̀ aṣínà';

  @override
  String profileMemberSince(String date) {
    return 'Ọmọ ìjọ láti $date';
  }

  @override
  String get roleMember => 'Ọmọ ìjọ';

  @override
  String get profilePrivacyNote =>
      'Ìwọ àti àwọn olórí ìjọ rẹ nìkan ló lè rí àwọn ìsọfúnni yìí.';

  @override
  String get languageIntro => 'Yan èdè fún áàpù rẹ.';

  @override
  String get languageNote =>
      'Àwọn ìfọkànsìn, ẹsẹ Bíbélì àti ìpèníjà náà yóò hàn ní èdè yìí.';

  @override
  String get langFrench => 'Faransé';

  @override
  String get langEnglish => 'Gẹ̀ẹ́sì';

  @override
  String get langYoruba => 'Yorùbá';

  @override
  String get photoChange => 'Yí fọ́tò padà';

  @override
  String get photoCamera => 'Ya fọ́tò';

  @override
  String get photoGallery => 'Yan láti inú àwòrán';

  @override
  String get photoRemove => 'Yọ fọ́tò kúrò';

  @override
  String get photoUpdated => 'A ti yí fọ́tò padà';

  @override
  String get photoRemoved => 'A ti yọ fọ́tò kúrò';

  @override
  String get photoUnsupported =>
      'A kò lè lo irú àwòrán yìí. Yan fọ́tò JPG tàbí PNG.';

  @override
  String get photoTooBig => 'Fọ́tò yìí tóbi jù. Yan òmíràn.';

  @override
  String get photoPermission =>
      'Fún áàpù ní àṣẹ láti lo àwòrán tàbí kámẹ́rà nínú ètò fóònù rẹ.';

  @override
  String get profilePrivacy => 'Àṣírí';

  @override
  String get profileNotifications => 'Ìkéde';

  @override
  String get notifIntro => 'Yan àwọn ìkìlọ̀ tí o fẹ́ gbà lórí fóònù yìí.';

  @override
  String get notifDevotions => 'Ìṣẹ́jú 5 pẹ̀lú Ọlọ́run';

  @override
  String get notifDevotionsSub =>
      'Òwúrọ̀, ọ̀sán àti alẹ́, nígbà tí ìfọkànsìn bá ṣetán';

  @override
  String get notifAnnouncements => 'Ìkéde ìjọ';

  @override
  String get notifAnnouncementsSub => 'Ìròyìn àti ètò tí ìjọ gbé jáde';

  @override
  String get notifMessages => 'Ìfiránṣẹ́';

  @override
  String get notifMessagesSub => 'Nígbà tí olùdarí kan bá fèsì sí ọ';

  @override
  String get notifSos => 'Holy SOS';

  @override
  String get notifSosSub => 'Nígbà tí ẹnìkan bá fẹ́ ràn ọ́ lọ́wọ́';

  @override
  String get notifBlockedTitle => 'A ti dí àwọn ìkìlọ̀';

  @override
  String get notifBlockedText =>
      'Gbà wọ́n láàyè kí o lè gba ìkìlọ̀ lórí fóònù yìí.';

  @override
  String get notifAllow => 'Gbà láàyè';

  @override
  String get notifBlockedHelp =>
      'Bí kò bá sí nǹkan kan: Ètò fóònù → Àwọn áàpù → Impact-365 → Ìkéde.';

  @override
  String get notifUnavailable =>
      'Àwọn ìkìlọ̀ kò tíì sí nínú ẹ̀yà áàpù yìí. A ṣì ti fi àwọn yíyàn rẹ pamọ́.';

  @override
  String get notifPrivacy =>
      'Fún àṣírí, ìkìlọ̀ kì í fi ohun tó wà nínú ìfiránṣẹ́ tàbí ìbéèrè rẹ hàn.';

  @override
  String get pushOpen => 'Wò ó';
}
