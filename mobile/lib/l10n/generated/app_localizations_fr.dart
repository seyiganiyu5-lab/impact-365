// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTagline => '1 jour 1 impact';

  @override
  String get navHome => 'Accueil';

  @override
  String get navWord => 'Parole';

  @override
  String get navPrayer => 'Prière';

  @override
  String get navImpact => 'Impact';

  @override
  String get navProfile => 'Profil';

  @override
  String get authWelcome => 'Bienvenue sur Impact-365';

  @override
  String get authSubtitle =>
      'Un nouveau jour. Une nouvelle rencontre avec Dieu.';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authPassword => 'Mot de passe';

  @override
  String get authFullName => 'Nom complet';

  @override
  String get authSignIn => 'Se connecter';

  @override
  String get authSignUp => 'Créer mon compte';

  @override
  String get authNoAccount => 'Pas encore de compte ? Inscris-toi';

  @override
  String get authHaveAccount => 'Déjà un compte ? Connecte-toi';

  @override
  String get authCheckEmail =>
      'Vérifie ta boîte mail pour confirmer ton compte.';

  @override
  String get authInvalid =>
      'Remplis tous les champs (mot de passe : 6 caractères minimum).';

  @override
  String homeGreeting(String name) {
    return 'Bonjour, $name.';
  }

  @override
  String get homeGreetingDefault => 'Impacteur';

  @override
  String get homeSubtitle =>
      'Un nouveau jour.\nUne nouvelle rencontre avec Dieu.';

  @override
  String homeDayCounter(int day) {
    return 'Jour $day / 365';
  }

  @override
  String get homeCurrentStreak => 'Série actuelle';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
      zero: '0 jour',
    );
    return '$_temp0';
  }

  @override
  String get homeVerseOfDay => 'Verset du jour';

  @override
  String get homeStartDevotion => 'COMMENCER MA DÉVOTION';

  @override
  String get homeThemeOfDay => 'Thème du jour';

  @override
  String get homeToday => 'Aujourd\'hui';

  @override
  String get homeYourWord => 'Ta Parole';

  @override
  String get homeYourPrayer => 'Ta prière';

  @override
  String get homeYourImpact => 'Ton impact';

  @override
  String get homeDiscover => 'Découvrir';

  @override
  String get homePray => 'Prier';

  @override
  String get homeAct => 'Agir';

  @override
  String get homeFaithJourney => 'Parcours de foi';

  @override
  String get homeFaithJourneyText => 'Ta constance façonne ton impact éternel.';

  @override
  String get homeNoDevotion =>
      'Aucune dévotion publiée pour aujourd\'hui. Reviens bientôt !';

  @override
  String get slotMorning => 'Matin';

  @override
  String get slotAfternoon => 'Après-midi';

  @override
  String get slotNight => 'Soir';

  @override
  String get devotionTitle => '5 MINUTES AVEC DIEU';

  @override
  String get devotionGodSays => 'CE QUE DIEU DIT';

  @override
  String get devotionIUnderstand => 'CE QUE JE COMPRENDS';

  @override
  String get devotionIDo => 'CE QUE JE FAIS';

  @override
  String get devotionDone => 'J\'AI COMPRIS';

  @override
  String get devotionCompleted => 'Terminé';

  @override
  String get devotionListen => 'ÉCOUTER EN AUDIO';

  @override
  String get devotionPause => 'METTRE EN PAUSE';

  @override
  String get devotionQuestionTitle => 'Une question ?';

  @override
  String get devotionQuestionText =>
      'Écris-la, un responsable t\'aidera avec joie.';

  @override
  String get devotionAskQuestion => 'Poser ma question';

  @override
  String get wordTodayTitle => 'Dévotions du jour';

  @override
  String get wordHistory => 'Jours précédents';

  @override
  String get wordNotAvailable => 'Pas encore disponible';

  @override
  String get journalTitle => 'Mon Journal';

  @override
  String get journalSubtitle => 'Prends un moment pour écrire.';

  @override
  String get journalQ1 => '1. Qu\'est-ce que Dieu me montre aujourd\'hui ?';

  @override
  String get journalQ1Hint =>
      'Écris ici ce que Dieu met dans ton cœur à travers sa Parole, une situation, une pensée ou un verset.';

  @override
  String get journalQ2 => '2. Qu\'est-ce que je dois changer ?';

  @override
  String get journalQ2Hint =>
      'Quelles habitudes, pensées ou attitudes Dieu t\'appelle à laisser derrière toi ?';

  @override
  String get journalQ3 => '3. Pour qui dois-je prier ?';

  @override
  String get journalQ3Hint =>
      'Note les noms des personnes ou situations que tu veux présenter à Dieu.';

  @override
  String get journalGratitude => 'Journal de gratitude';

  @override
  String get journalGratitudeHint =>
      'Remercie Dieu pour 3 choses aujourd\'hui.';

  @override
  String get journalWriteHere => 'Écris ici...';

  @override
  String get journalSave => 'Enregistrer';

  @override
  String get journalSaved => 'Journal enregistré';

  @override
  String get prayerRoomTitle => 'Ma Prayer Room';

  @override
  String get prayerRoomSubtitle => 'Parle à Dieu. Dépose. Attends. Reçois.';

  @override
  String get prayerMyTopics => 'Mes sujets de prière';

  @override
  String get prayerMyTopicsSub => 'Tes intentions, tes besoins.';

  @override
  String get prayerAnswered => 'Mes prières exaucées';

  @override
  String get prayerAnsweredSub => 'Dieu a déjà agi. Garde trace.';

  @override
  String get prayerForSomeone => 'Prier pour quelqu\'un';

  @override
  String get prayerForSomeoneSub => 'Intercède. Porte. Aime.';

  @override
  String get prayerJournal => 'Garde un cœur de prière';

  @override
  String get prayerJournalSub => 'Ouvrir mon journal.';

  @override
  String get prayerVerse => 'Verset de prière';

  @override
  String get prayerAdd => 'Nouveau sujet de prière';

  @override
  String get prayerTitleField => 'Sujet de prière';

  @override
  String get prayerDetailsField => 'Détails (facultatif)';

  @override
  String get prayerShare => 'Partager avec la communauté pour qu\'elle prie';

  @override
  String get prayerAnonymous => 'Rester anonyme';

  @override
  String get prayerMarkAnswered => 'Dieu a exaucé !';

  @override
  String get prayerTestimony => 'Ton témoignage (facultatif)';

  @override
  String get prayerEmpty => 'Aucun sujet de prière. Ajoute ton premier.';

  @override
  String get prayerAnsweredEmpty => 'Tes prières exaucées apparaîtront ici.';

  @override
  String get prayerCommunityEmpty =>
      'Aucune demande de prière partagée pour le moment.';

  @override
  String get prayerIPrayed => 'J\'ai prié';

  @override
  String prayerPrayedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes ont prié',
      one: '1 personne a prié',
      zero: 'Sois le premier à prier',
    );
    return '$_temp0';
  }

  @override
  String get anonymous => 'Anonyme';

  @override
  String get impactTitle => 'Ton impact du jour';

  @override
  String get impactSubtitle => 'Un petit geste. Un grand impact.';

  @override
  String get impactChallenge => 'Défi du jour';

  @override
  String get impactAccept => 'JE RELÈVE LE DÉFI';

  @override
  String get impactDone => 'DÉFI RELEVÉ';

  @override
  String get impactWeek => 'Ma progression cette semaine';

  @override
  String get impactStreak => 'Impact Streak';

  @override
  String get impactTotal => 'Total des impacts';

  @override
  String get impactTotalSub => 'Petits gestes. Grands changements.';

  @override
  String get impactNoChallenge => 'Aucun défi publié pour aujourd\'hui.';

  @override
  String get impactNotePrompt => 'Comment ça s\'est passé ? (facultatif)';

  @override
  String get weekdaysShort => 'Lun,Mar,Mer,Jeu,Ven,Sam,Dim';

  @override
  String get monthsShort =>
      'janv.,févr.,mars,avr.,mai,juin,juil.,août,sept.,oct.,nov.,déc.';

  @override
  String get sosTitle => 'Holy SOS';

  @override
  String get sosSubtitle =>
      'Tu n\'es pas seul. Partage ton besoin, nous prions et agissons avec toi.';

  @override
  String get sosBannerTitle => 'Dieu voit. La famille agit.';

  @override
  String get sosBannerText =>
      'Confie ton besoin en toute confidentialité. Notre communauté prie pour toi et t\'apporte un soutien réel.';

  @override
  String get sosBannerTags => 'Confidentiel. Bienveillant. Fraternel.';

  @override
  String get sosNeedHelp => 'J\'ai besoin d\'aide';

  @override
  String get sosNeedHelpSub => 'Déposer ma demande';

  @override
  String get sosWantHelp => 'Je veux aider';

  @override
  String get sosWantHelpSub => 'Soutenir un frère / une sœur';

  @override
  String get sosMyRequests => 'Mes demandes';

  @override
  String get sosMyRequestsSub => 'Suivre tes demandes et réponses';

  @override
  String get sosQ1 => '1. Quel type de besoin veux-tu partager ?';

  @override
  String get sosQ2 => '2. Décris ton besoin';

  @override
  String get sosQ2Hint =>
      'Écris ici ton besoin. Sois libre et précis si tu le souhaites...';

  @override
  String get sosQ3 => '3. Veux-tu rester anonyme ?';

  @override
  String get sosQ3Sub => 'Ton identité restera confidentielle.';

  @override
  String get sosLeadersOnly =>
      'Seuls les responsables peuvent voir cette demande';

  @override
  String get sosSend => 'Envoyer ma demande';

  @override
  String get sosSent => 'Ta demande a été envoyée. Nous prions pour toi.';

  @override
  String get sosOffer => 'Proposer mon aide';

  @override
  String get sosOfferHint =>
      'Écris un message d\'encouragement ou explique comment tu peux aider...';

  @override
  String get sosOfferSent => 'Merci ! Ta proposition a été envoyée.';

  @override
  String sosOffers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count propositions d\'aide',
      one: '1 proposition d\'aide',
      zero: 'Aucune proposition',
    );
    return '$_temp0';
  }

  @override
  String get sosEmpty => 'Aucun besoin partagé pour le moment. Gloire à Dieu !';

  @override
  String get sosConfidential => 'Confidentialité garantie';

  @override
  String get sosConfidentialText =>
      'Chaque demande est traitée avec dignité, discrétion et amour par les responsables.';

  @override
  String get catPrayer => 'Prière';

  @override
  String get catFinancial => 'Financier';

  @override
  String get catHealth => 'Santé';

  @override
  String get catEmotional => 'Émotionnel';

  @override
  String get catStudiesWork => 'Études / Travail';

  @override
  String get catOther => 'Autre';

  @override
  String get statusOpen => 'Ouvert';

  @override
  String get statusInProgress => 'En cours';

  @override
  String get statusResolved => 'Résolu';

  @override
  String get statusClosed => 'Fermé';

  @override
  String get inboxTitle => 'Messages & Notifications';

  @override
  String get inboxSubtitle => 'Reste connecté. Ne manque rien d\'important.';

  @override
  String get inboxMessages => 'Messages';

  @override
  String get inboxNotifications => 'Notifications';

  @override
  String get inboxNewConversation => 'Parler à un responsable';

  @override
  String get inboxEmpty =>
      'Aucune conversation. Tes responsables sont là pour t\'écouter.';

  @override
  String get notificationsEmpty => 'Aucune notification pour le moment.';

  @override
  String get chatSubject => 'Sujet';

  @override
  String get chatSubjectHint =>
      'ex. J\'ai besoin d\'un conseil, je traverse une période difficile...';

  @override
  String get chatFirstMessage => 'Ton message';

  @override
  String get chatFirstMessageHint =>
      'Ouvre ton cœur. Seuls les pasteurs et responsables liront ceci.';

  @override
  String get chatTypeMessage => 'Écris un message...';

  @override
  String get chatStart => 'Envoyer';

  @override
  String get chatPrivateNotice =>
      'Conversation privée avec les responsables de l\'église.';

  @override
  String get chatLeader => 'Responsable';

  @override
  String get chatClosed =>
      'Cette conversation a été clôturée par les responsables.';

  @override
  String get profileTitle => 'Mon Profil';

  @override
  String get profileSubtitle => 'Dieu te connaît. Marche avec Lui.';

  @override
  String get profileStreak => 'Jours consécutifs';

  @override
  String get profileImpacts => 'Impacts réalisés';

  @override
  String get profileDevotions => 'Dévotions complétées';

  @override
  String get profileAnswered => 'Prières exaucées';

  @override
  String get profilePersonalInfo => 'Informations personnelles';

  @override
  String get profilePersonalInfoSub => 'Gère ton profil et tes préférences.';

  @override
  String get profileLanguage => 'Langue';

  @override
  String get profileLanguageSub => 'Français, English, Yorùbá';

  @override
  String get profileSos => 'Besoins & Requests (Holy SOS)';

  @override
  String get profileSosSub => 'Partage un besoin. Reçois du soutien.';

  @override
  String get profileMessages => 'Messages & Notifications';

  @override
  String get profileMessagesSub => 'Parle à tes responsables.';

  @override
  String get profileAbout => 'À propos';

  @override
  String get profileAboutSub => 'En savoir plus sur Impact-365.';

  @override
  String get profileAboutText =>
      'Impact-365 t\'aide à rencontrer Dieu chaque jour à travers sa Parole, la prière et des gestes d\'amour concrets.';

  @override
  String get profileSignOut => 'Se déconnecter';

  @override
  String get profileSave => 'Enregistrer';

  @override
  String get profileSaved => 'Profil mis à jour';

  @override
  String profileImpacterSince(int days) {
    return 'Impacteur depuis $days jours';
  }

  @override
  String get newBadge => 'NOUVEAU';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonSubmit => 'Valider';

  @override
  String get commonRetry => 'Réessayer';

  @override
  String get commonError => 'Une erreur est survenue. Réessaie.';

  @override
  String get commonSeeAll => 'Tout voir';

  @override
  String get commonToday => 'Aujourd\'hui';

  @override
  String get commonYesterday => 'Hier';

  @override
  String get profileVerse => 'Je puis tout par Celui qui me fortifie.';

  @override
  String get profileVerseRef => 'Philippiens 4:13';

  @override
  String get journalVerse =>
      'Médite jour et nuit sur cette Parole, afin de mettre en pratique tout ce qui y est écrit.';

  @override
  String get journalVerseRef => 'Josué 1:8';

  @override
  String get prayerRoomVerse =>
      'Ne vous inquiétez de rien ; mais en toute chose faites connaître vos besoins à Dieu par des prières et des supplications, avec des actions de grâces.';

  @override
  String get prayerRoomVerseRef => 'Philippiens 4:6';

  @override
  String get sosVerse => '« Votre Père sait de quoi vous avez besoin. »';

  @override
  String get sosVerseRef => 'Matthieu 6:8';

  @override
  String get sosMyEmpty => 'Tu n\'as encore déposé aucune demande.';

  @override
  String get phoneLabel => 'Téléphone';

  @override
  String get onbSkip => 'Passer';

  @override
  String get onbNext => 'Suivant';

  @override
  String get onbStart => 'Commencer';

  @override
  String get onb1Title => 'Rencontre Dieu chaque jour';

  @override
  String get onb1Text =>
      'Matin, après-midi et soir, reçois une dévotion courte et profonde : la Parole, ce qu\'elle veut dire, et comment la vivre aujourd\'hui.';

  @override
  String get onb2Title => 'Prie, et ne marche jamais seul';

  @override
  String get onb2Text =>
      'Dépose tes sujets de prière, célèbre les exaucements et porte les autres dans la prière. Besoin d\'aide ? Ta famille d\'église est là, en toute confidentialité.';

  @override
  String get onb3Title => 'Un jour, un impact';

  @override
  String get onb3Text =>
      'Relève chaque jour un petit défi, tiens ton journal et grandis pas à pas : 365 jours pour laisser une empreinte éternelle.';

  @override
  String get onbReplay => 'Revoir l\'introduction';

  @override
  String get welcomeTitle => 'Bienvenue sur';

  @override
  String get welcomeSubtitle =>
      'Commence ton parcours spirituel un jour à la fois';

  @override
  String get welcomeSignIn => 'Se connecter';

  @override
  String get welcomeSignUp => 'Créer un compte';

  @override
  String get welcomeVerse =>
      'Les bontés de l\'Éternel ne sont pas épuisées ; elles se renouvellent chaque matin.';

  @override
  String get welcomeVerseRef => 'Lamentations 3:22-23';

  @override
  String get signInTitle => 'Content de te revoir';

  @override
  String get signInSubtitle =>
      'Connecte-toi pour continuer ton parcours avec Dieu.';

  @override
  String get signUpTitle => 'Crée ton compte';

  @override
  String get signUpSubtitle =>
      'Rejoins la famille Impact-365 et commence dès aujourd\'hui.';

  @override
  String get authEmailHint => 'ton@email.com';

  @override
  String get authPasswordHint => '8 caractères min., lettres et chiffres';

  @override
  String get authFullNameHint => 'Prénom et nom';

  @override
  String get authConfirmPassword => 'Confirmer le mot de passe';

  @override
  String get authConfirmPasswordHint => 'Retape ton mot de passe';

  @override
  String get authForgot => 'Mot de passe oublié ?';

  @override
  String get authNoAccountQ => 'Pas encore de compte ?';

  @override
  String get authHaveAccountQ => 'Déjà un compte ?';

  @override
  String get authErrRequired => 'Ce champ est obligatoire';

  @override
  String get authErrEmail => 'Entre une adresse e-mail valide';

  @override
  String get authErrPasswordShort => 'Au moins 8 caractères';

  @override
  String get authErrPasswordMatch => 'Les mots de passe ne correspondent pas';

  @override
  String get authErrInvalidCredentials => 'E-mail ou mot de passe incorrect.';

  @override
  String get authErrEmailTaken => 'Un compte existe déjà avec cet e-mail.';

  @override
  String get authErrNotConfirmed =>
      'Confirme d\'abord ton e-mail — vérifie ta boîte mail.';

  @override
  String get authErrNetwork => 'Pas de connexion internet. Réessaie.';

  @override
  String get authTerms =>
      'En créant un compte, tu acceptes nos conditions d\'utilisation et notre politique de confidentialité.';

  @override
  String get authCheckEmailTitle => 'Vérifie ta boîte mail';

  @override
  String authCheckEmailText(String email) {
    return 'Nous avons envoyé un code à 6 chiffres à $email. Entre-le ci-dessous pour activer ton compte.';
  }

  @override
  String get authBackToSignIn => 'Retour à la connexion';

  @override
  String get authResetTitle => 'Réinitialiser le mot de passe';

  @override
  String get authResetText =>
      'Entre ton e-mail, nous t\'enverrons un code à 6 chiffres pour choisir un nouveau mot de passe.';

  @override
  String get authResetSend => 'Envoyer le code';

  @override
  String get authResetSent => 'Code envoyé ! Vérifie ta boîte mail.';

  @override
  String get authResend => 'Renvoyer le code';

  @override
  String authResendIn(int seconds) {
    return 'Renvoyer dans $seconds s';
  }

  @override
  String get authResent => 'Nouveau code envoyé !';

  @override
  String get authCheckSpam =>
      'Introuvable ? Regarde dans tes spams ou l\'onglet Promotions.';

  @override
  String get newPasswordTitle => 'Nouveau mot de passe';

  @override
  String get newPasswordSubtitle =>
      'Choisis un nouveau mot de passe pour ton compte.';

  @override
  String get newPasswordLabel => 'Nouveau mot de passe';

  @override
  String get newPasswordSave => 'Enregistrer mon mot de passe';

  @override
  String get newPasswordDone =>
      'Mot de passe mis à jour. Content de te revoir !';

  @override
  String get authErrSamePassword =>
      'Le nouveau mot de passe doit être différent de l\'ancien.';

  @override
  String get authErrRateLimit =>
      'Trop de tentatives. Patiente un instant puis réessaie.';

  @override
  String get authErrLinkExpired =>
      'Ce lien a expiré ou a déjà été utilisé. Demandes-en un nouveau.';

  @override
  String get authErrTimeout =>
      'Le serveur met trop de temps à répondre. Vérifie ta connexion et réessaie.';

  @override
  String get authErrEmailSend =>
      'Impossible d\'envoyer l\'e-mail pour le moment. Réessaie plus tard.';

  @override
  String get authCodeResetTitle => 'Entre le code';

  @override
  String authCodeResetText(String email) {
    return 'Nous avons envoyé un code à 6 chiffres à $email. Entre-le pour choisir un nouveau mot de passe.';
  }

  @override
  String get authCodeVerify => 'Vérifier';

  @override
  String get authErrCodeInvalid =>
      'Ce code est incorrect ou a expiré. Vérifie-le ou demandes-en un nouveau.';

  @override
  String get authPasswordSignInHint => 'Ton mot de passe';

  @override
  String get authErrPasswordWeak =>
      'Utilise des lettres et au moins un chiffre';

  @override
  String get errRateLimit =>
      'Tu le fais trop souvent. Patiente un peu puis réessaie.';

  @override
  String get authErrTooManyCodes =>
      'Trop de codes incorrects. Pour ta sécurité, demande un nouveau code.';

  @override
  String authSignInLocked(int seconds) {
    return 'Trop de tentatives échouées. Réessaie dans $seconds s.';
  }

  @override
  String homeHello(String name) {
    return 'Bonjour $name 👋';
  }

  @override
  String get homeTagline => 'Une nouvelle journée,\nun nouvel impact.';

  @override
  String get homeReadAgain => 'RELIRE MA DÉVOTION';

  @override
  String get homeDevotionSoon => 'Dévotion bientôt disponible';

  @override
  String get homeWeekDays => 'Jours';

  @override
  String homeStreakTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours d\'affilée',
      one: '1 jour d\'affilée',
      zero: 'Allume ta flamme aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String get homeStreakText =>
      'Fais une dévotion ou un défi chaque jour pour garder ta flamme allumée.';

  @override
  String get homeStreakTooltip => 'Ta série';

  @override
  String get homeBookmarkAdded => 'Dévotion enregistrée';

  @override
  String get homeBookmarkRemoved => 'Retirée de tes dévotions enregistrées';

  @override
  String get homeBookmarkTooltip => 'Enregistrer la dévotion';

  @override
  String get homeFallbackVerse =>
      'C\'est ici la journée que l\'Éternel a faite : qu\'elle soit pour nous un sujet d\'allégresse et de joie !';

  @override
  String get homeFallbackVerseRef => 'Psaume 118:24';

  @override
  String homeVerseQuote(String text) {
    return '« $text »';
  }

  @override
  String get wordTitle => 'La Parole';

  @override
  String get wordVerse =>
      'La Parole de Dieu est une lampe à mes pieds et une lumière sur mon sentier.';

  @override
  String get wordMorning => 'Matin';

  @override
  String get wordMidday => 'Midi';

  @override
  String get wordEvening => 'Soir';

  @override
  String get wordMorningText => 'Pain quotidien pour un jour nouveau';

  @override
  String get wordMiddayText => 'La pause auprès des eaux paisibles';

  @override
  String get wordEveningText => 'Méditations pour une nuit paisible';

  @override
  String get wordNotYet =>
      'Cette dévotion n\'est pas encore disponible. Reviens un peu plus tard !';

  @override
  String get wordDone => 'Déjà lue';

  @override
  String get wordNow => 'Maintenant';

  @override
  String get wordInfoTooltip => 'À propos des dévotions';

  @override
  String get wordInfoTitle => 'Trois rendez-vous avec Dieu';

  @override
  String get wordInfoText =>
      'Chaque jour, une dévotion t\'attend le matin, à midi et le soir. Chacune contient un verset, ce que Dieu dit, ce que tu comprends et ce que tu fais.';

  @override
  String get weekdaysLong =>
      'Lundi,Mardi,Mercredi,Jeudi,Vendredi,Samedi,Dimanche';

  @override
  String get devotionAudioSoon => 'AUDIO BIENTÔT DISPONIBLE';

  @override
  String get devotionMenuSave => 'Enregistrer la dévotion';

  @override
  String get devotionMenuUnsave => 'Retirer des enregistrées';

  @override
  String get devotionMenuCopy => 'Copier le verset';

  @override
  String get devotionCopied => 'Verset copié';

  @override
  String get devotionMenuAsk => 'Poser une question à un responsable';

  @override
  String get devotionMore => 'Plus d\'options';

  @override
  String get devotionNotFound => 'Cette dévotion est introuvable.';

  @override
  String get authOrContinue => 'ou continuer avec';

  @override
  String get authErrOAuth =>
      'Impossible d\'ouvrir la connexion. Vérifie ta connexion internet et réessaie.';

  @override
  String get authGoogleSemantics => 'Continuer avec Google';

  @override
  String get authAppleSemantics => 'Continuer avec Apple';

  @override
  String get profilePassword => 'Mot de passe';

  @override
  String get profilePasswordSub => 'Changer ton mot de passe';

  @override
  String get profileDeleteAccount => 'Supprimer mon compte';

  @override
  String get profileDeleteAccountSub =>
      'Effacer définitivement ton compte et tes données';

  @override
  String get changePwTitle => 'Changer le mot de passe';

  @override
  String changePwIntro(String email) {
    return 'Pour ta sécurité, nous allons envoyer un code à 6 chiffres à $email.';
  }

  @override
  String get changePwSendCode => 'Envoyer le code';

  @override
  String get changePwCodeLabel => 'Code reçu par e-mail';

  @override
  String get changePwDone => 'Ton mot de passe a été changé.';

  @override
  String get deleteTitle => 'Supprimer ton compte ?';

  @override
  String get deleteText =>
      'Ton compte et toutes tes données (journal, prières, demandes d\'aide, conversations) seront effacés définitivement. Cette action est irréversible.';

  @override
  String deleteTypeToConfirm(String word) {
    return 'Pour confirmer, écris $word ci-dessous.';
  }

  @override
  String get deleteWord => 'SUPPRIMER';

  @override
  String get deleteConfirm => 'Supprimer définitivement';

  @override
  String get deleteDone => 'Ton compte a été supprimé. Que Dieu te bénisse !';

  @override
  String get deleteErrLastAdmin =>
      'Tu es le seul administrateur. Nomme un autre administrateur avant de supprimer ton compte.';

  @override
  String get authSigningIn => 'Connexion en cours…';

  @override
  String get prayerHeroTitle => 'Prends un moment avec ton Père';

  @override
  String get prayerHeroText =>
      'Dépose sur Lui tous tes soucis, car Il prend soin de toi.';

  @override
  String get prayerHeroRef => '1 Pierre 5:7';

  @override
  String get prayerOngoing => 'En cours';

  @override
  String get prayerAnsweredShort => 'Exaucées';

  @override
  String get prayerCommunityTitle => 'Prier pour les autres';

  @override
  String get prayerSeeAll => 'Voir tout';

  @override
  String get prayerAlsoForYou => 'Aussi pour toi';

  @override
  String get prayerJournalShort => 'Mon journal';

  @override
  String get prayerJournalShortSub => 'Écrire ce que Dieu me montre';

  @override
  String get prayerSosShortSub => 'Demander ou offrir de l\'aide';

  @override
  String get prayerShortVerse => 'Priez sans cesse. — 1 Thessaloniciens 5:17';

  @override
  String get impactStreakLabel => 'Jours de suite';

  @override
  String get impactTotalLabel => 'Défis relevés';

  @override
  String get impactWeekLabel => 'Cette semaine';

  @override
  String get impactMyWeek => 'Ma semaine';

  @override
  String get impactNoChallengeTitle => 'Pas de défi aujourd\'hui';

  @override
  String get impactNoChallengeText =>
      'Reviens demain pour un nouveau défi. En attendant, porte quelqu\'un dans la prière.';

  @override
  String get impactConfirmTitle => 'Défi relevé ?';

  @override
  String get impactConfirmDone => 'C\'EST FAIT !';

  @override
  String get impactBravoTitle => 'Bravo !';

  @override
  String get impactBravoText =>
      'Ton geste compte. Que Dieu l\'utilise pour toucher des vies aujourd\'hui.';

  @override
  String get profileSectionAccount => 'Mon compte';

  @override
  String get profileSectionCommunity => 'Ma communauté';

  @override
  String get profileSectionApp => 'L\'application';

  @override
  String get profileEdit => 'Modifier mon profil';

  @override
  String profileVersion(String version) {
    return 'IMPACT-365 · version $version';
  }

  @override
  String get profileSignOutTitle => 'Te déconnecter ?';

  @override
  String get profileSignOutText => 'Tu pourras te reconnecter à tout moment.';

  @override
  String get roleLeader => 'Responsable';

  @override
  String get rolePastor => 'Pasteur';

  @override
  String get roleAdmin => 'Administrateur';

  @override
  String get sosStepType => 'Quel type de besoin ?';

  @override
  String get sosStepDescribe => 'Décris ton besoin';

  @override
  String get sosStepPrivacy => 'Qui peut voir ta demande ?';

  @override
  String get sosAnonymousTitle => 'Rester anonyme';

  @override
  String get sosAnonymousSub => 'Ton nom ne sera pas affiché à la communauté.';

  @override
  String get sosLeadersOnlyTitle => 'Seulement les responsables';

  @override
  String get sosLeadersOnlySub => 'La communauté ne verra pas ta demande.';

  @override
  String get sosDescribeRequired => 'Écris quelques mots sur ton besoin.';

  @override
  String get sosSentTitle => 'Demande envoyée 🙏';

  @override
  String get sosSentText =>
      'Nous prions pour toi. Les responsables et la famille te répondront ici.';

  @override
  String get sosSeeMyRequests => 'Voir mes demandes';

  @override
  String get sosFilterAll => 'Tous';

  @override
  String get sosOffered => 'Aide proposée';

  @override
  String get sosHelperDefault => 'Un frère / une sœur';

  @override
  String get sosMarkResolved => 'Mon besoin est comblé';

  @override
  String get sosResolveTitle => 'Marquer comme résolu ?';

  @override
  String get sosResolveText =>
      'Ta demande ne sera plus visible par la communauté. Gloire à Dieu !';

  @override
  String get sosResolvedToast =>
      'Gloire à Dieu ! Ta demande est marquée comme résolue.';

  @override
  String get sosNewRequest => 'Nouvelle demande';

  @override
  String get sosOfferRequired => 'Écris un petit message avant d\'envoyer.';

  @override
  String get sosLeaderReply => 'Réponse d\'un responsable';

  @override
  String get chatYou => 'Toi';

  @override
  String get chatLeadersSubtitle => 'Pasteurs & responsables';

  @override
  String get chatToday => 'Aujourd\'hui';

  @override
  String get chatClosedChip => 'Clôturée';

  @override
  String get chatSend => 'Envoyer';

  @override
  String get newConvTopicsTitle => 'Choisis un sujet ou écris le tien';

  @override
  String get topicAdvice => 'J\'ai besoin d\'un conseil';

  @override
  String get topicPrayer => 'Demande de prière';

  @override
  String get topicHard => 'Je traverse une période difficile';

  @override
  String get topicFaith => 'Une question sur la foi';

  @override
  String get topicTestimony => 'Un témoignage à partager';

  @override
  String get chatSubjectRequired => 'Indique un sujet.';

  @override
  String get chatBodyRequired => 'Écris ton message.';

  @override
  String get inboxEmptyTitle => 'Tes responsables sont là pour toi';

  @override
  String get prayerMineTitle => 'Mes prières';

  @override
  String get prayerPrivate => 'Privée';

  @override
  String get prayerSharedChip => 'Partagée';

  @override
  String prayerAnsweredOn(String date) {
    return 'Exaucée le $date';
  }

  @override
  String get commonDelete => 'Supprimer';

  @override
  String get prayerDeleteConfirm => 'Supprimer ce sujet de prière ?';

  @override
  String get prayerAnsweredSheetTitle => 'Gloire à Dieu ! 🙌';

  @override
  String get prayerAnsweredSheetText =>
      'Raconte ce que Dieu a fait. Ton témoignage fortifiera ta foi.';

  @override
  String get prayerAnsweredDone => 'Ajoutée à tes prières exaucées ✨';

  @override
  String get prayerTitleRequired => 'Écris ton sujet de prière.';

  @override
  String get prayerWhoPrays => 'Qui prie avec toi ?';

  @override
  String get prayerOnlyMe => 'Seulement moi';

  @override
  String get prayerOnlyMeSub => 'Entre Dieu et toi.';

  @override
  String get prayerWithCommunity => 'La communauté';

  @override
  String get prayerWithCommunitySub => 'Les membres prient avec toi.';

  @override
  String get prayerCommunityVerse =>
      'Priez les uns pour les autres. — Jacques 5:16';

  @override
  String get prayerCommunityIntro =>
      'Chaque prière compte. Dis-leur que tu as prié.';

  @override
  String get prayerTestimonyLabel => 'Mon témoignage';

  @override
  String get prayerEmptyTitle => 'Dépose ton premier sujet';

  @override
  String get prayerAnsweredEmptyTitle => 'Dieu est fidèle';

  @override
  String get journalTodayPrompt => 'Qu\'est-ce que Dieu te dit aujourd\'hui ?';

  @override
  String get journalStart => 'Écrire';

  @override
  String get journalContinue => 'Continuer';

  @override
  String get journalPages => 'Mes pages';

  @override
  String get journalEmpty =>
      'Ton journal est vide. Écris ta première page aujourd\'hui.';

  @override
  String journalStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours d\'affilée',
      one: '1 jour d\'affilée',
    );
    return '$_temp0';
  }

  @override
  String journalFilled(int count) {
    return '$count/4 complétés';
  }

  @override
  String get journalThisWeek => 'Cette semaine';

  @override
  String get journalPickDay => 'Choisir un jour';

  @override
  String get journalUnsaved => 'Quitter sans enregistrer ?';

  @override
  String get journalLeave => 'Quitter';

  @override
  String get journalPrivate => 'Seulement toi peux lire ton journal.';

  @override
  String get journalThanksHint => 'Merci Seigneur pour...';

  @override
  String get profileSectionIdentity => 'Mon identité';

  @override
  String get profileSectionSignIn => 'Connexion';

  @override
  String get profileNameRequired => 'Indique ton nom.';

  @override
  String get profilePhoneInvalid => 'Ce numéro ne semble pas valide.';

  @override
  String get profilePhoneHint => 'Facultatif, avec l\'indicatif du pays';

  @override
  String get profileEmailLocked => 'L\'e-mail ne peut pas être modifié.';

  @override
  String get profileSignInMethod => 'Méthode de connexion';

  @override
  String get profileMethodEmail => 'E-mail et mot de passe';

  @override
  String profileMemberSince(String date) {
    return 'Membre depuis $date';
  }

  @override
  String get roleMember => 'Membre';

  @override
  String get profilePrivacyNote =>
      'Seuls toi et les responsables de ton église voyez ces informations.';

  @override
  String get languageIntro => 'Choisis la langue de ton application.';

  @override
  String get languageNote =>
      'Les dévotions, les versets et les défis s\'affichent aussi dans cette langue.';

  @override
  String get langFrench => 'Français';

  @override
  String get langEnglish => 'Anglais';

  @override
  String get langYoruba => 'Yoruba';

  @override
  String get photoChange => 'Changer la photo';

  @override
  String get photoCamera => 'Prendre une photo';

  @override
  String get photoGallery => 'Choisir dans la galerie';

  @override
  String get photoRemove => 'Retirer la photo';

  @override
  String get photoUpdated => 'Photo mise à jour';

  @override
  String get photoRemoved => 'Photo retirée';

  @override
  String get photoUnsupported =>
      'Ce format d\'image n\'est pas pris en charge. Choisis une photo JPG ou PNG.';

  @override
  String get photoTooBig =>
      'Cette photo est trop lourde. Choisis-en une autre.';

  @override
  String get photoPermission =>
      'Autorise l\'accès aux photos ou à l\'appareil photo dans les réglages de ton téléphone.';

  @override
  String get profilePrivacy => 'Confidentialité';

  @override
  String get profileNotifications => 'Notifications';

  @override
  String get notifIntro =>
      'Choisis les alertes que tu veux recevoir sur ce téléphone.';

  @override
  String get notifDevotions => '5 minutes avec Dieu';

  @override
  String get notifDevotionsSub =>
      'Matin, après-midi et soir, quand la méditation est prête';

  @override
  String get notifAnnouncements => 'Annonces de l\'église';

  @override
  String get notifAnnouncementsSub =>
      'Nouvelles et événements publiés par l\'église';

  @override
  String get notifMessages => 'Messages';

  @override
  String get notifMessagesSub => 'Quand un responsable te répond';

  @override
  String get notifSos => 'Holy SOS';

  @override
  String get notifSosSub => 'Quand quelqu\'un propose de t\'aider';

  @override
  String get notifBlockedTitle => 'Les alertes sont bloquées';

  @override
  String get notifBlockedText =>
      'Autorise-les pour être prévenu sur ce téléphone.';

  @override
  String get notifAllow => 'Autoriser';

  @override
  String get notifBlockedHelp =>
      'Si rien ne s\'affiche : Paramètres du téléphone → Applications → Impact-365 → Notifications.';

  @override
  String get notifUnavailable =>
      'Les alertes ne sont pas encore disponibles dans cette version de l\'application. Tes choix sont quand même enregistrés.';

  @override
  String get notifPrivacy =>
      'Par discrétion, une alerte ne montre jamais le contenu de tes messages ou de tes demandes.';

  @override
  String get pushOpen => 'Voir';
}
