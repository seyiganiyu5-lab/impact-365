import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_yo.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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
    Locale('en'),
    Locale('fr'),
    Locale('yo'),
  ];

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'1 day 1 impact'**
  String get appTagline;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navWord.
  ///
  /// In en, this message translates to:
  /// **'Word'**
  String get navWord;

  /// No description provided for @navPrayer.
  ///
  /// In en, this message translates to:
  /// **'Prayer'**
  String get navPrayer;

  /// No description provided for @navImpact.
  ///
  /// In en, this message translates to:
  /// **'Impact'**
  String get navImpact;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @authWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Impact-365'**
  String get authWelcome;

  /// No description provided for @authSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A new day. A new encounter with God.'**
  String get authSubtitle;

  /// No description provided for @authEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authEmail;

  /// No description provided for @authPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPassword;

  /// No description provided for @authFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get authFullName;

  /// No description provided for @authSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get authSignIn;

  /// No description provided for @authSignUp.
  ///
  /// In en, this message translates to:
  /// **'Create my account'**
  String get authSignUp;

  /// No description provided for @authNoAccount.
  ///
  /// In en, this message translates to:
  /// **'No account yet? Sign up'**
  String get authNoAccount;

  /// No description provided for @authHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign in'**
  String get authHaveAccount;

  /// No description provided for @authCheckEmail.
  ///
  /// In en, this message translates to:
  /// **'Check your email to confirm your account.'**
  String get authCheckEmail;

  /// No description provided for @authInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please fill in all fields (password: 6 characters minimum).'**
  String get authInvalid;

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Good day, {name}.'**
  String homeGreeting(String name);

  /// No description provided for @homeGreetingDefault.
  ///
  /// In en, this message translates to:
  /// **'Impacter'**
  String get homeGreetingDefault;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A new day.\nA new encounter with God.'**
  String get homeSubtitle;

  /// No description provided for @homeDayCounter.
  ///
  /// In en, this message translates to:
  /// **'Day {day} / 365'**
  String homeDayCounter(int day);

  /// No description provided for @homeCurrentStreak.
  ///
  /// In en, this message translates to:
  /// **'Current streak'**
  String get homeCurrentStreak;

  /// No description provided for @daysCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{0 days} =1{1 day} other{{count} days}}'**
  String daysCount(int count);

  /// No description provided for @homeVerseOfDay.
  ///
  /// In en, this message translates to:
  /// **'Verse of the day'**
  String get homeVerseOfDay;

  /// No description provided for @homeStartDevotion.
  ///
  /// In en, this message translates to:
  /// **'START MY DEVOTION'**
  String get homeStartDevotion;

  /// No description provided for @homeThemeOfDay.
  ///
  /// In en, this message translates to:
  /// **'Theme of the day'**
  String get homeThemeOfDay;

  /// No description provided for @homeToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get homeToday;

  /// No description provided for @homeYourWord.
  ///
  /// In en, this message translates to:
  /// **'Your Word'**
  String get homeYourWord;

  /// No description provided for @homeYourPrayer.
  ///
  /// In en, this message translates to:
  /// **'Your prayer'**
  String get homeYourPrayer;

  /// No description provided for @homeYourImpact.
  ///
  /// In en, this message translates to:
  /// **'Your impact'**
  String get homeYourImpact;

  /// No description provided for @homeDiscover.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get homeDiscover;

  /// No description provided for @homePray.
  ///
  /// In en, this message translates to:
  /// **'Pray'**
  String get homePray;

  /// No description provided for @homeAct.
  ///
  /// In en, this message translates to:
  /// **'Act'**
  String get homeAct;

  /// No description provided for @homeFaithJourney.
  ///
  /// In en, this message translates to:
  /// **'Faith journey'**
  String get homeFaithJourney;

  /// No description provided for @homeFaithJourneyText.
  ///
  /// In en, this message translates to:
  /// **'Your consistency shapes your eternal impact.'**
  String get homeFaithJourneyText;

  /// No description provided for @homeNoDevotion.
  ///
  /// In en, this message translates to:
  /// **'No devotion published yet for today. Come back soon!'**
  String get homeNoDevotion;

  /// No description provided for @slotMorning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get slotMorning;

  /// No description provided for @slotAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Afternoon'**
  String get slotAfternoon;

  /// No description provided for @slotNight.
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get slotNight;

  /// No description provided for @devotionTitle.
  ///
  /// In en, this message translates to:
  /// **'5 MINUTES WITH GOD'**
  String get devotionTitle;

  /// No description provided for @devotionGodSays.
  ///
  /// In en, this message translates to:
  /// **'WHAT GOD SAYS'**
  String get devotionGodSays;

  /// No description provided for @devotionIUnderstand.
  ///
  /// In en, this message translates to:
  /// **'WHAT I UNDERSTAND'**
  String get devotionIUnderstand;

  /// No description provided for @devotionIDo.
  ///
  /// In en, this message translates to:
  /// **'WHAT I DO'**
  String get devotionIDo;

  /// No description provided for @devotionDone.
  ///
  /// In en, this message translates to:
  /// **'I UNDERSTOOD'**
  String get devotionDone;

  /// No description provided for @devotionCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get devotionCompleted;

  /// No description provided for @devotionListen.
  ///
  /// In en, this message translates to:
  /// **'LISTEN TO AUDIO'**
  String get devotionListen;

  /// No description provided for @devotionPause.
  ///
  /// In en, this message translates to:
  /// **'PAUSE AUDIO'**
  String get devotionPause;

  /// No description provided for @devotionQuestionTitle.
  ///
  /// In en, this message translates to:
  /// **'A question?'**
  String get devotionQuestionTitle;

  /// No description provided for @devotionQuestionText.
  ///
  /// In en, this message translates to:
  /// **'Write it, a leader will gladly help you.'**
  String get devotionQuestionText;

  /// No description provided for @devotionAskQuestion.
  ///
  /// In en, this message translates to:
  /// **'Ask my question'**
  String get devotionAskQuestion;

  /// No description provided for @wordTodayTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s devotions'**
  String get wordTodayTitle;

  /// No description provided for @wordHistory.
  ///
  /// In en, this message translates to:
  /// **'Previous days'**
  String get wordHistory;

  /// No description provided for @wordNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not yet available'**
  String get wordNotAvailable;

  /// No description provided for @journalTitle.
  ///
  /// In en, this message translates to:
  /// **'My Journal'**
  String get journalTitle;

  /// No description provided for @journalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Take a moment to write.'**
  String get journalSubtitle;

  /// No description provided for @journalQ1.
  ///
  /// In en, this message translates to:
  /// **'1. What is God showing me today?'**
  String get journalQ1;

  /// No description provided for @journalQ1Hint.
  ///
  /// In en, this message translates to:
  /// **'Write what God puts in your heart through His Word, a situation, a thought or a verse.'**
  String get journalQ1Hint;

  /// No description provided for @journalQ2.
  ///
  /// In en, this message translates to:
  /// **'2. What must I change?'**
  String get journalQ2;

  /// No description provided for @journalQ2Hint.
  ///
  /// In en, this message translates to:
  /// **'What habits, thoughts or attitudes is God calling you to leave behind?'**
  String get journalQ2Hint;

  /// No description provided for @journalQ3.
  ///
  /// In en, this message translates to:
  /// **'3. Who should I pray for?'**
  String get journalQ3;

  /// No description provided for @journalQ3Hint.
  ///
  /// In en, this message translates to:
  /// **'Note the names of people or situations you want to present to God.'**
  String get journalQ3Hint;

  /// No description provided for @journalGratitude.
  ///
  /// In en, this message translates to:
  /// **'Gratitude journal'**
  String get journalGratitude;

  /// No description provided for @journalGratitudeHint.
  ///
  /// In en, this message translates to:
  /// **'Thank God for 3 things today.'**
  String get journalGratitudeHint;

  /// No description provided for @journalWriteHere.
  ///
  /// In en, this message translates to:
  /// **'Write here...'**
  String get journalWriteHere;

  /// No description provided for @journalSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get journalSave;

  /// No description provided for @journalSaved.
  ///
  /// In en, this message translates to:
  /// **'Journal saved'**
  String get journalSaved;

  /// No description provided for @prayerRoomTitle.
  ///
  /// In en, this message translates to:
  /// **'My Prayer Room'**
  String get prayerRoomTitle;

  /// No description provided for @prayerRoomSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Talk to God. Lay it down. Wait. Receive.'**
  String get prayerRoomSubtitle;

  /// No description provided for @prayerMyTopics.
  ///
  /// In en, this message translates to:
  /// **'My prayer points'**
  String get prayerMyTopics;

  /// No description provided for @prayerMyTopicsSub.
  ///
  /// In en, this message translates to:
  /// **'Your intentions, your needs.'**
  String get prayerMyTopicsSub;

  /// No description provided for @prayerAnswered.
  ///
  /// In en, this message translates to:
  /// **'My answered prayers'**
  String get prayerAnswered;

  /// No description provided for @prayerAnsweredSub.
  ///
  /// In en, this message translates to:
  /// **'God has already acted. Keep track.'**
  String get prayerAnsweredSub;

  /// No description provided for @prayerForSomeone.
  ///
  /// In en, this message translates to:
  /// **'Pray for someone'**
  String get prayerForSomeone;

  /// No description provided for @prayerForSomeoneSub.
  ///
  /// In en, this message translates to:
  /// **'Intercede. Carry. Love.'**
  String get prayerForSomeoneSub;

  /// No description provided for @prayerJournal.
  ///
  /// In en, this message translates to:
  /// **'Keep a heart of prayer'**
  String get prayerJournal;

  /// No description provided for @prayerJournalSub.
  ///
  /// In en, this message translates to:
  /// **'Open my journal.'**
  String get prayerJournalSub;

  /// No description provided for @prayerVerse.
  ///
  /// In en, this message translates to:
  /// **'Prayer verse'**
  String get prayerVerse;

  /// No description provided for @prayerAdd.
  ///
  /// In en, this message translates to:
  /// **'New prayer point'**
  String get prayerAdd;

  /// No description provided for @prayerTitleField.
  ///
  /// In en, this message translates to:
  /// **'Prayer point'**
  String get prayerTitleField;

  /// No description provided for @prayerDetailsField.
  ///
  /// In en, this message translates to:
  /// **'Details (optional)'**
  String get prayerDetailsField;

  /// No description provided for @prayerShare.
  ///
  /// In en, this message translates to:
  /// **'Share with the community so they can pray'**
  String get prayerShare;

  /// No description provided for @prayerAnonymous.
  ///
  /// In en, this message translates to:
  /// **'Stay anonymous'**
  String get prayerAnonymous;

  /// No description provided for @prayerMarkAnswered.
  ///
  /// In en, this message translates to:
  /// **'God answered!'**
  String get prayerMarkAnswered;

  /// No description provided for @prayerTestimony.
  ///
  /// In en, this message translates to:
  /// **'Your testimony (optional)'**
  String get prayerTestimony;

  /// No description provided for @prayerEmpty.
  ///
  /// In en, this message translates to:
  /// **'No prayer points yet. Add your first one.'**
  String get prayerEmpty;

  /// No description provided for @prayerAnsweredEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your answered prayers will appear here.'**
  String get prayerAnsweredEmpty;

  /// No description provided for @prayerCommunityEmpty.
  ///
  /// In en, this message translates to:
  /// **'No shared prayer requests right now.'**
  String get prayerCommunityEmpty;

  /// No description provided for @prayerIPrayed.
  ///
  /// In en, this message translates to:
  /// **'I prayed'**
  String get prayerIPrayed;

  /// No description provided for @prayerPrayedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Be the first to pray} =1{1 person prayed} other{{count} people prayed}}'**
  String prayerPrayedCount(int count);

  /// No description provided for @anonymous.
  ///
  /// In en, this message translates to:
  /// **'Anonymous'**
  String get anonymous;

  /// No description provided for @impactTitle.
  ///
  /// In en, this message translates to:
  /// **'Your impact of the day'**
  String get impactTitle;

  /// No description provided for @impactSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A small gesture. A great impact.'**
  String get impactSubtitle;

  /// No description provided for @impactChallenge.
  ///
  /// In en, this message translates to:
  /// **'Challenge of the day'**
  String get impactChallenge;

  /// No description provided for @impactAccept.
  ///
  /// In en, this message translates to:
  /// **'I TAKE THE CHALLENGE'**
  String get impactAccept;

  /// No description provided for @impactDone.
  ///
  /// In en, this message translates to:
  /// **'CHALLENGE COMPLETED'**
  String get impactDone;

  /// No description provided for @impactWeek.
  ///
  /// In en, this message translates to:
  /// **'My progress this week'**
  String get impactWeek;

  /// No description provided for @impactStreak.
  ///
  /// In en, this message translates to:
  /// **'Impact Streak'**
  String get impactStreak;

  /// No description provided for @impactTotal.
  ///
  /// In en, this message translates to:
  /// **'Total impacts'**
  String get impactTotal;

  /// No description provided for @impactTotalSub.
  ///
  /// In en, this message translates to:
  /// **'Small gestures. Great changes.'**
  String get impactTotalSub;

  /// No description provided for @impactNoChallenge.
  ///
  /// In en, this message translates to:
  /// **'No challenge published for today yet.'**
  String get impactNoChallenge;

  /// No description provided for @impactNotePrompt.
  ///
  /// In en, this message translates to:
  /// **'How did it go? (optional)'**
  String get impactNotePrompt;

  /// No description provided for @weekdaysShort.
  ///
  /// In en, this message translates to:
  /// **'Mon,Tue,Wed,Thu,Fri,Sat,Sun'**
  String get weekdaysShort;

  /// No description provided for @monthsShort.
  ///
  /// In en, this message translates to:
  /// **'Jan,Feb,Mar,Apr,May,Jun,Jul,Aug,Sep,Oct,Nov,Dec'**
  String get monthsShort;

  /// No description provided for @sosTitle.
  ///
  /// In en, this message translates to:
  /// **'Holy SOS'**
  String get sosTitle;

  /// No description provided for @sosSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You are not alone. Share your need, we pray and act with you.'**
  String get sosSubtitle;

  /// No description provided for @sosBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'God sees. The family acts.'**
  String get sosBannerTitle;

  /// No description provided for @sosBannerText.
  ///
  /// In en, this message translates to:
  /// **'Share your need in full confidentiality. Our community prays for you and brings real support.'**
  String get sosBannerText;

  /// No description provided for @sosBannerTags.
  ///
  /// In en, this message translates to:
  /// **'Confidential. Caring. Brotherly.'**
  String get sosBannerTags;

  /// No description provided for @sosNeedHelp.
  ///
  /// In en, this message translates to:
  /// **'I need help'**
  String get sosNeedHelp;

  /// No description provided for @sosNeedHelpSub.
  ///
  /// In en, this message translates to:
  /// **'Submit a request'**
  String get sosNeedHelpSub;

  /// No description provided for @sosWantHelp.
  ///
  /// In en, this message translates to:
  /// **'I want to help'**
  String get sosWantHelp;

  /// No description provided for @sosWantHelpSub.
  ///
  /// In en, this message translates to:
  /// **'Support a brother or sister'**
  String get sosWantHelpSub;

  /// No description provided for @sosMyRequests.
  ///
  /// In en, this message translates to:
  /// **'My requests'**
  String get sosMyRequests;

  /// No description provided for @sosMyRequestsSub.
  ///
  /// In en, this message translates to:
  /// **'Follow your requests and responses'**
  String get sosMyRequestsSub;

  /// No description provided for @sosQ1.
  ///
  /// In en, this message translates to:
  /// **'1. What kind of need do you want to share?'**
  String get sosQ1;

  /// No description provided for @sosQ2.
  ///
  /// In en, this message translates to:
  /// **'2. Describe your need'**
  String get sosQ2;

  /// No description provided for @sosQ2Hint.
  ///
  /// In en, this message translates to:
  /// **'Write your need here. Feel free to be as precise as you wish...'**
  String get sosQ2Hint;

  /// No description provided for @sosQ3.
  ///
  /// In en, this message translates to:
  /// **'3. Do you want to stay anonymous?'**
  String get sosQ3;

  /// No description provided for @sosQ3Sub.
  ///
  /// In en, this message translates to:
  /// **'Your identity will remain confidential.'**
  String get sosQ3Sub;

  /// No description provided for @sosLeadersOnly.
  ///
  /// In en, this message translates to:
  /// **'Only the leaders can see this request'**
  String get sosLeadersOnly;

  /// No description provided for @sosSend.
  ///
  /// In en, this message translates to:
  /// **'Send my request'**
  String get sosSend;

  /// No description provided for @sosSent.
  ///
  /// In en, this message translates to:
  /// **'Your request has been sent. We are praying for you.'**
  String get sosSent;

  /// No description provided for @sosOffer.
  ///
  /// In en, this message translates to:
  /// **'Offer help'**
  String get sosOffer;

  /// No description provided for @sosOfferHint.
  ///
  /// In en, this message translates to:
  /// **'Write an encouraging message or explain how you can help...'**
  String get sosOfferHint;

  /// No description provided for @sosOfferSent.
  ///
  /// In en, this message translates to:
  /// **'Thank you! Your offer has been sent.'**
  String get sosOfferSent;

  /// No description provided for @sosOffers.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No offers yet} =1{1 offer of help} other{{count} offers of help}}'**
  String sosOffers(int count);

  /// No description provided for @sosEmpty.
  ///
  /// In en, this message translates to:
  /// **'No needs shared right now. Praise God!'**
  String get sosEmpty;

  /// No description provided for @sosConfidential.
  ///
  /// In en, this message translates to:
  /// **'Guaranteed confidentiality'**
  String get sosConfidential;

  /// No description provided for @sosConfidentialText.
  ///
  /// In en, this message translates to:
  /// **'Every request is treated with dignity, discretion and love by the leaders.'**
  String get sosConfidentialText;

  /// No description provided for @catPrayer.
  ///
  /// In en, this message translates to:
  /// **'Prayer'**
  String get catPrayer;

  /// No description provided for @catFinancial.
  ///
  /// In en, this message translates to:
  /// **'Financial'**
  String get catFinancial;

  /// No description provided for @catHealth.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get catHealth;

  /// No description provided for @catEmotional.
  ///
  /// In en, this message translates to:
  /// **'Emotional'**
  String get catEmotional;

  /// No description provided for @catStudiesWork.
  ///
  /// In en, this message translates to:
  /// **'Studies / Work'**
  String get catStudiesWork;

  /// No description provided for @catOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get catOther;

  /// No description provided for @statusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get statusOpen;

  /// No description provided for @statusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get statusInProgress;

  /// No description provided for @statusResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get statusResolved;

  /// No description provided for @statusClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get statusClosed;

  /// No description provided for @inboxTitle.
  ///
  /// In en, this message translates to:
  /// **'Messages & Notifications'**
  String get inboxTitle;

  /// No description provided for @inboxSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Stay connected. Don\'t miss anything important.'**
  String get inboxSubtitle;

  /// No description provided for @inboxMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get inboxMessages;

  /// No description provided for @inboxNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get inboxNotifications;

  /// No description provided for @inboxNewConversation.
  ///
  /// In en, this message translates to:
  /// **'Talk to a leader'**
  String get inboxNewConversation;

  /// No description provided for @inboxEmpty.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet. Your leaders are here to listen.'**
  String get inboxEmpty;

  /// No description provided for @notificationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet.'**
  String get notificationsEmpty;

  /// No description provided for @chatSubject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get chatSubject;

  /// No description provided for @chatSubjectHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. I need advice, I am going through a hard time...'**
  String get chatSubjectHint;

  /// No description provided for @chatFirstMessage.
  ///
  /// In en, this message translates to:
  /// **'Your message'**
  String get chatFirstMessage;

  /// No description provided for @chatFirstMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Pour out your heart. Only the pastors and leaders will read this.'**
  String get chatFirstMessageHint;

  /// No description provided for @chatTypeMessage.
  ///
  /// In en, this message translates to:
  /// **'Write a message...'**
  String get chatTypeMessage;

  /// No description provided for @chatStart.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get chatStart;

  /// No description provided for @chatPrivateNotice.
  ///
  /// In en, this message translates to:
  /// **'Private conversation with the church leaders.'**
  String get chatPrivateNotice;

  /// No description provided for @chatLeader.
  ///
  /// In en, this message translates to:
  /// **'Leader'**
  String get chatLeader;

  /// No description provided for @chatClosed.
  ///
  /// In en, this message translates to:
  /// **'This conversation has been closed by the leaders.'**
  String get chatClosed;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get profileTitle;

  /// No description provided for @profileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'God knows you. Walk with Him.'**
  String get profileSubtitle;

  /// No description provided for @profileStreak.
  ///
  /// In en, this message translates to:
  /// **'Days in a row'**
  String get profileStreak;

  /// No description provided for @profileImpacts.
  ///
  /// In en, this message translates to:
  /// **'Impacts made'**
  String get profileImpacts;

  /// No description provided for @profileDevotions.
  ///
  /// In en, this message translates to:
  /// **'Devotions completed'**
  String get profileDevotions;

  /// No description provided for @profileAnswered.
  ///
  /// In en, this message translates to:
  /// **'Answered prayers'**
  String get profileAnswered;

  /// No description provided for @profilePersonalInfo.
  ///
  /// In en, this message translates to:
  /// **'Personal information'**
  String get profilePersonalInfo;

  /// No description provided for @profilePersonalInfoSub.
  ///
  /// In en, this message translates to:
  /// **'Manage your profile and preferences.'**
  String get profilePersonalInfoSub;

  /// No description provided for @profileLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get profileLanguage;

  /// No description provided for @profileLanguageSub.
  ///
  /// In en, this message translates to:
  /// **'Français, English, Yorùbá'**
  String get profileLanguageSub;

  /// No description provided for @profileSos.
  ///
  /// In en, this message translates to:
  /// **'Needs & Requests (Holy SOS)'**
  String get profileSos;

  /// No description provided for @profileSosSub.
  ///
  /// In en, this message translates to:
  /// **'Share a need. Receive support.'**
  String get profileSosSub;

  /// No description provided for @profileMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages & Notifications'**
  String get profileMessages;

  /// No description provided for @profileMessagesSub.
  ///
  /// In en, this message translates to:
  /// **'Talk to your leaders.'**
  String get profileMessagesSub;

  /// No description provided for @profileAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get profileAbout;

  /// No description provided for @profileAboutSub.
  ///
  /// In en, this message translates to:
  /// **'Learn more about Impact-365.'**
  String get profileAboutSub;

  /// No description provided for @profileAboutText.
  ///
  /// In en, this message translates to:
  /// **'Impact-365 helps you meet God every day through His Word, prayer and concrete acts of love.'**
  String get profileAboutText;

  /// No description provided for @profileSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get profileSignOut;

  /// No description provided for @profileSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get profileSave;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile updated'**
  String get profileSaved;

  /// No description provided for @profileImpacterSince.
  ///
  /// In en, this message translates to:
  /// **'Impacter for {days} days'**
  String profileImpacterSince(int days);

  /// No description provided for @newBadge.
  ///
  /// In en, this message translates to:
  /// **'NEW'**
  String get newBadge;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get commonSubmit;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @commonError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get commonError;

  /// No description provided for @commonSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get commonSeeAll;

  /// No description provided for @commonToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get commonToday;

  /// No description provided for @commonYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get commonYesterday;

  /// No description provided for @profileVerse.
  ///
  /// In en, this message translates to:
  /// **'I can do all things through Christ who strengthens me.'**
  String get profileVerse;

  /// No description provided for @profileVerseRef.
  ///
  /// In en, this message translates to:
  /// **'Philippians 4:13'**
  String get profileVerseRef;

  /// No description provided for @journalVerse.
  ///
  /// In en, this message translates to:
  /// **'Meditate on it day and night, so that you may be careful to do everything written in it.'**
  String get journalVerse;

  /// No description provided for @journalVerseRef.
  ///
  /// In en, this message translates to:
  /// **'Joshua 1:8'**
  String get journalVerseRef;

  /// No description provided for @prayerRoomVerse.
  ///
  /// In en, this message translates to:
  /// **'Do not be anxious about anything, but in every situation, by prayer and petition, with thanksgiving, present your requests to God.'**
  String get prayerRoomVerse;

  /// No description provided for @prayerRoomVerseRef.
  ///
  /// In en, this message translates to:
  /// **'Philippians 4:6'**
  String get prayerRoomVerseRef;

  /// No description provided for @sosVerse.
  ///
  /// In en, this message translates to:
  /// **'« Your Father knows what you need. »'**
  String get sosVerse;

  /// No description provided for @sosVerseRef.
  ///
  /// In en, this message translates to:
  /// **'Matthew 6:8'**
  String get sosVerseRef;

  /// No description provided for @sosMyEmpty.
  ///
  /// In en, this message translates to:
  /// **'You have not submitted any request yet.'**
  String get sosMyEmpty;

  /// No description provided for @phoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phoneLabel;

  /// No description provided for @onbSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onbSkip;

  /// No description provided for @onbNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onbNext;

  /// No description provided for @onbStart.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onbStart;

  /// No description provided for @onb1Title.
  ///
  /// In en, this message translates to:
  /// **'Meet God every day'**
  String get onb1Title;

  /// No description provided for @onb1Text.
  ///
  /// In en, this message translates to:
  /// **'Morning, afternoon and night, receive a short and deep devotion: the Word, what it means, and how to live it today.'**
  String get onb1Text;

  /// No description provided for @onb2Title.
  ///
  /// In en, this message translates to:
  /// **'Pray, and never walk alone'**
  String get onb2Title;

  /// No description provided for @onb2Text.
  ///
  /// In en, this message translates to:
  /// **'Lay down your prayer points, celebrate answered prayers and carry others in prayer. Need help? Your church family is here, in full confidentiality.'**
  String get onb2Text;

  /// No description provided for @onb3Title.
  ///
  /// In en, this message translates to:
  /// **'One day, one impact'**
  String get onb3Title;

  /// No description provided for @onb3Text.
  ///
  /// In en, this message translates to:
  /// **'Take up a small challenge each day, keep your journal and grow step by step: 365 days to leave an eternal mark.'**
  String get onb3Text;

  /// No description provided for @onbReplay.
  ///
  /// In en, this message translates to:
  /// **'Replay the introduction'**
  String get onbReplay;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Begin your spiritual journey one day at a time'**
  String get welcomeSubtitle;

  /// No description provided for @welcomeSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get welcomeSignIn;

  /// No description provided for @welcomeSignUp.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get welcomeSignUp;

  /// No description provided for @welcomeVerse.
  ///
  /// In en, this message translates to:
  /// **'The steadfast love of the Lord never ceases; his mercies are new every morning.'**
  String get welcomeVerse;

  /// No description provided for @welcomeVerseRef.
  ///
  /// In en, this message translates to:
  /// **'Lamentations 3:22-23'**
  String get welcomeVerseRef;

  /// No description provided for @signInTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get signInTitle;

  /// No description provided for @signInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue your journey with God.'**
  String get signInSubtitle;

  /// No description provided for @signUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get signUpTitle;

  /// No description provided for @signUpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Join the Impact-365 family and start today.'**
  String get signUpSubtitle;

  /// No description provided for @authEmailHint.
  ///
  /// In en, this message translates to:
  /// **'you@email.com'**
  String get authEmailHint;

  /// No description provided for @authPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Min. 8 characters, letters and numbers'**
  String get authPasswordHint;

  /// No description provided for @authFullNameHint.
  ///
  /// In en, this message translates to:
  /// **'First and last name'**
  String get authFullNameHint;

  /// No description provided for @authConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get authConfirmPassword;

  /// No description provided for @authConfirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Type your password again'**
  String get authConfirmPasswordHint;

  /// No description provided for @authForgot.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get authForgot;

  /// No description provided for @authNoAccountQ.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get authNoAccountQ;

  /// No description provided for @authHaveAccountQ.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get authHaveAccountQ;

  /// No description provided for @authErrRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get authErrRequired;

  /// No description provided for @authErrEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get authErrEmail;

  /// No description provided for @authErrPasswordShort.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get authErrPasswordShort;

  /// No description provided for @authErrPasswordMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get authErrPasswordMatch;

  /// No description provided for @authErrInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password.'**
  String get authErrInvalidCredentials;

  /// No description provided for @authErrEmailTaken.
  ///
  /// In en, this message translates to:
  /// **'An account already exists with this email.'**
  String get authErrEmailTaken;

  /// No description provided for @authErrNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your email first — check your inbox.'**
  String get authErrNotConfirmed;

  /// No description provided for @authErrNetwork.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Please try again.'**
  String get authErrNetwork;

  /// No description provided for @authTerms.
  ///
  /// In en, this message translates to:
  /// **'By creating an account, you agree to our terms of use and privacy policy.'**
  String get authTerms;

  /// No description provided for @authCheckEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Check your inbox'**
  String get authCheckEmailTitle;

  /// No description provided for @authCheckEmailText.
  ///
  /// In en, this message translates to:
  /// **'We sent a 6-digit code to {email}. Enter it below to activate your account.'**
  String authCheckEmailText(String email);

  /// No description provided for @authBackToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Back to sign in'**
  String get authBackToSignIn;

  /// No description provided for @authResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset your password'**
  String get authResetTitle;

  /// No description provided for @authResetText.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and we will send you a 6-digit code to choose a new password.'**
  String get authResetText;

  /// No description provided for @authResetSend.
  ///
  /// In en, this message translates to:
  /// **'Send the code'**
  String get authResetSend;

  /// No description provided for @authResetSent.
  ///
  /// In en, this message translates to:
  /// **'Code sent! Check your inbox.'**
  String get authResetSent;

  /// No description provided for @authResend.
  ///
  /// In en, this message translates to:
  /// **'Resend the code'**
  String get authResend;

  /// No description provided for @authResendIn.
  ///
  /// In en, this message translates to:
  /// **'Resend in {seconds} s'**
  String authResendIn(int seconds);

  /// No description provided for @authResent.
  ///
  /// In en, this message translates to:
  /// **'New code sent!'**
  String get authResent;

  /// No description provided for @authCheckSpam.
  ///
  /// In en, this message translates to:
  /// **'Can\'t find it? Check your spam or promotions folder.'**
  String get authCheckSpam;

  /// No description provided for @newPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPasswordTitle;

  /// No description provided for @newPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a new password for your account.'**
  String get newPasswordSubtitle;

  /// No description provided for @newPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPasswordLabel;

  /// No description provided for @newPasswordSave.
  ///
  /// In en, this message translates to:
  /// **'Save my new password'**
  String get newPasswordSave;

  /// No description provided for @newPasswordDone.
  ///
  /// In en, this message translates to:
  /// **'Password updated. Welcome back!'**
  String get newPasswordDone;

  /// No description provided for @authErrSamePassword.
  ///
  /// In en, this message translates to:
  /// **'Your new password must be different from the old one.'**
  String get authErrSamePassword;

  /// No description provided for @authErrRateLimit.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please wait a moment and try again.'**
  String get authErrRateLimit;

  /// No description provided for @authErrLinkExpired.
  ///
  /// In en, this message translates to:
  /// **'This link has expired or was already used. Please request a new one.'**
  String get authErrLinkExpired;

  /// No description provided for @authErrTimeout.
  ///
  /// In en, this message translates to:
  /// **'The server is taking too long to answer. Check your connection and try again.'**
  String get authErrTimeout;

  /// No description provided for @authErrEmailSend.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t send the email right now. Please try again later.'**
  String get authErrEmailSend;

  /// No description provided for @authCodeResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the code'**
  String get authCodeResetTitle;

  /// No description provided for @authCodeResetText.
  ///
  /// In en, this message translates to:
  /// **'We sent a 6-digit code to {email}. Enter it to choose a new password.'**
  String authCodeResetText(String email);

  /// No description provided for @authCodeVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get authCodeVerify;

  /// No description provided for @authErrCodeInvalid.
  ///
  /// In en, this message translates to:
  /// **'This code is incorrect or has expired. Check it or ask for a new one.'**
  String get authErrCodeInvalid;

  /// No description provided for @authPasswordSignInHint.
  ///
  /// In en, this message translates to:
  /// **'Your password'**
  String get authPasswordSignInHint;

  /// No description provided for @authErrPasswordWeak.
  ///
  /// In en, this message translates to:
  /// **'Use letters and at least one number'**
  String get authErrPasswordWeak;

  /// No description provided for @errRateLimit.
  ///
  /// In en, this message translates to:
  /// **'You\'re doing this too often. Please wait a little and try again.'**
  String get errRateLimit;

  /// No description provided for @authErrTooManyCodes.
  ///
  /// In en, this message translates to:
  /// **'Too many wrong codes. For your safety, ask for a new code.'**
  String get authErrTooManyCodes;

  /// No description provided for @authSignInLocked.
  ///
  /// In en, this message translates to:
  /// **'Too many failed attempts. Try again in {seconds} s.'**
  String authSignInLocked(int seconds);

  /// No description provided for @homeHello.
  ///
  /// In en, this message translates to:
  /// **'Hello {name} 👋'**
  String homeHello(String name);

  /// No description provided for @homeTagline.
  ///
  /// In en, this message translates to:
  /// **'A new day,\na new impact.'**
  String get homeTagline;

  /// No description provided for @homeReadAgain.
  ///
  /// In en, this message translates to:
  /// **'READ MY DEVOTION AGAIN'**
  String get homeReadAgain;

  /// No description provided for @homeDevotionSoon.
  ///
  /// In en, this message translates to:
  /// **'Devotion coming soon'**
  String get homeDevotionSoon;

  /// No description provided for @homeWeekDays.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get homeWeekDays;

  /// No description provided for @homeStreakTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Light your flame today} =1{1 day in a row} other{{count} days in a row}}'**
  String homeStreakTitle(int count);

  /// No description provided for @homeStreakText.
  ///
  /// In en, this message translates to:
  /// **'Complete a devotion or a challenge every day to keep your flame burning.'**
  String get homeStreakText;

  /// No description provided for @homeStreakTooltip.
  ///
  /// In en, this message translates to:
  /// **'Your streak'**
  String get homeStreakTooltip;

  /// No description provided for @homeBookmarkAdded.
  ///
  /// In en, this message translates to:
  /// **'Devotion saved'**
  String get homeBookmarkAdded;

  /// No description provided for @homeBookmarkRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed from your saved devotions'**
  String get homeBookmarkRemoved;

  /// No description provided for @homeBookmarkTooltip.
  ///
  /// In en, this message translates to:
  /// **'Save this devotion'**
  String get homeBookmarkTooltip;

  /// No description provided for @homeFallbackVerse.
  ///
  /// In en, this message translates to:
  /// **'This is the day which the Lord hath made; we will rejoice and be glad in it.'**
  String get homeFallbackVerse;

  /// No description provided for @homeFallbackVerseRef.
  ///
  /// In en, this message translates to:
  /// **'Psalm 118:24'**
  String get homeFallbackVerseRef;

  /// No description provided for @homeVerseQuote.
  ///
  /// In en, this message translates to:
  /// **'“{text}”'**
  String homeVerseQuote(String text);

  /// No description provided for @wordTitle.
  ///
  /// In en, this message translates to:
  /// **'The Word'**
  String get wordTitle;

  /// No description provided for @wordVerse.
  ///
  /// In en, this message translates to:
  /// **'Thy word is a lamp unto my feet, and a light unto my path.'**
  String get wordVerse;

  /// No description provided for @wordMorning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get wordMorning;

  /// No description provided for @wordMidday.
  ///
  /// In en, this message translates to:
  /// **'Midday'**
  String get wordMidday;

  /// No description provided for @wordEvening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get wordEvening;

  /// No description provided for @wordMorningText.
  ///
  /// In en, this message translates to:
  /// **'Daily bread for a new day'**
  String get wordMorningText;

  /// No description provided for @wordMiddayText.
  ///
  /// In en, this message translates to:
  /// **'A pause beside still waters'**
  String get wordMiddayText;

  /// No description provided for @wordEveningText.
  ///
  /// In en, this message translates to:
  /// **'Meditations for a peaceful night'**
  String get wordEveningText;

  /// No description provided for @wordNotYet.
  ///
  /// In en, this message translates to:
  /// **'This devotion isn\'t available yet. Come back a little later!'**
  String get wordNotYet;

  /// No description provided for @wordDone.
  ///
  /// In en, this message translates to:
  /// **'Already read'**
  String get wordDone;

  /// No description provided for @wordNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get wordNow;

  /// No description provided for @wordInfoTooltip.
  ///
  /// In en, this message translates to:
  /// **'About the devotions'**
  String get wordInfoTooltip;

  /// No description provided for @wordInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Three moments with God'**
  String get wordInfoTitle;

  /// No description provided for @wordInfoText.
  ///
  /// In en, this message translates to:
  /// **'Every day, a devotion is waiting for you in the morning, at midday and in the evening. Each one has a verse, what God says, what you understand and what you will do.'**
  String get wordInfoText;

  /// No description provided for @weekdaysLong.
  ///
  /// In en, this message translates to:
  /// **'Monday,Tuesday,Wednesday,Thursday,Friday,Saturday,Sunday'**
  String get weekdaysLong;

  /// No description provided for @devotionAudioSoon.
  ///
  /// In en, this message translates to:
  /// **'AUDIO COMING SOON'**
  String get devotionAudioSoon;

  /// No description provided for @devotionMenuSave.
  ///
  /// In en, this message translates to:
  /// **'Save this devotion'**
  String get devotionMenuSave;

  /// No description provided for @devotionMenuUnsave.
  ///
  /// In en, this message translates to:
  /// **'Remove from saved'**
  String get devotionMenuUnsave;

  /// No description provided for @devotionMenuCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy the verse'**
  String get devotionMenuCopy;

  /// No description provided for @devotionCopied.
  ///
  /// In en, this message translates to:
  /// **'Verse copied'**
  String get devotionCopied;

  /// No description provided for @devotionMenuAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask a leader a question'**
  String get devotionMenuAsk;

  /// No description provided for @devotionMore.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get devotionMore;

  /// No description provided for @devotionNotFound.
  ///
  /// In en, this message translates to:
  /// **'This devotion could not be found.'**
  String get devotionNotFound;

  /// No description provided for @authOrContinue.
  ///
  /// In en, this message translates to:
  /// **'or continue with'**
  String get authOrContinue;

  /// No description provided for @authErrOAuth.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t open the sign-in page. Check your internet connection and try again.'**
  String get authErrOAuth;

  /// No description provided for @authGoogleSemantics.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get authGoogleSemantics;

  /// No description provided for @authAppleSemantics.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get authAppleSemantics;

  /// No description provided for @profilePassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get profilePassword;

  /// No description provided for @profilePasswordSub.
  ///
  /// In en, this message translates to:
  /// **'Change your password'**
  String get profilePasswordSub;

  /// No description provided for @profileDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get profileDeleteAccount;

  /// No description provided for @profileDeleteAccountSub.
  ///
  /// In en, this message translates to:
  /// **'Permanently erase your account and your data'**
  String get profileDeleteAccountSub;

  /// No description provided for @changePwTitle.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePwTitle;

  /// No description provided for @changePwIntro.
  ///
  /// In en, this message translates to:
  /// **'For your security, we will send a 6-digit code to {email}.'**
  String changePwIntro(String email);

  /// No description provided for @changePwSendCode.
  ///
  /// In en, this message translates to:
  /// **'Send the code'**
  String get changePwSendCode;

  /// No description provided for @changePwCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Code received by email'**
  String get changePwCodeLabel;

  /// No description provided for @changePwDone.
  ///
  /// In en, this message translates to:
  /// **'Your password has been changed.'**
  String get changePwDone;

  /// No description provided for @deleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get deleteTitle;

  /// No description provided for @deleteText.
  ///
  /// In en, this message translates to:
  /// **'Your account and all your data (journal, prayers, help requests, conversations) will be permanently erased. This cannot be undone.'**
  String get deleteText;

  /// No description provided for @deleteTypeToConfirm.
  ///
  /// In en, this message translates to:
  /// **'To confirm, type {word} below.'**
  String deleteTypeToConfirm(String word);

  /// No description provided for @deleteWord.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get deleteWord;

  /// No description provided for @deleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete permanently'**
  String get deleteConfirm;

  /// No description provided for @deleteDone.
  ///
  /// In en, this message translates to:
  /// **'Your account has been deleted. God bless you!'**
  String get deleteDone;

  /// No description provided for @deleteErrLastAdmin.
  ///
  /// In en, this message translates to:
  /// **'You are the only administrator. Make someone else an administrator before deleting your account.'**
  String get deleteErrLastAdmin;

  /// No description provided for @authSigningIn.
  ///
  /// In en, this message translates to:
  /// **'Signing you in…'**
  String get authSigningIn;

  /// No description provided for @prayerHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Take a moment with your Father'**
  String get prayerHeroTitle;

  /// No description provided for @prayerHeroText.
  ///
  /// In en, this message translates to:
  /// **'Cast all your care upon Him, for He careth for you.'**
  String get prayerHeroText;

  /// No description provided for @prayerHeroRef.
  ///
  /// In en, this message translates to:
  /// **'1 Peter 5:7'**
  String get prayerHeroRef;

  /// No description provided for @prayerOngoing.
  ///
  /// In en, this message translates to:
  /// **'Ongoing'**
  String get prayerOngoing;

  /// No description provided for @prayerAnsweredShort.
  ///
  /// In en, this message translates to:
  /// **'Answered'**
  String get prayerAnsweredShort;

  /// No description provided for @prayerCommunityTitle.
  ///
  /// In en, this message translates to:
  /// **'Pray for others'**
  String get prayerCommunityTitle;

  /// No description provided for @prayerSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get prayerSeeAll;

  /// No description provided for @prayerAlsoForYou.
  ///
  /// In en, this message translates to:
  /// **'Also for you'**
  String get prayerAlsoForYou;

  /// No description provided for @prayerJournalShort.
  ///
  /// In en, this message translates to:
  /// **'My journal'**
  String get prayerJournalShort;

  /// No description provided for @prayerJournalShortSub.
  ///
  /// In en, this message translates to:
  /// **'Write what God shows me'**
  String get prayerJournalShortSub;

  /// No description provided for @prayerSosShortSub.
  ///
  /// In en, this message translates to:
  /// **'Ask for or offer help'**
  String get prayerSosShortSub;

  /// No description provided for @prayerShortVerse.
  ///
  /// In en, this message translates to:
  /// **'Pray without ceasing. — 1 Thessalonians 5:17'**
  String get prayerShortVerse;

  /// No description provided for @impactStreakLabel.
  ///
  /// In en, this message translates to:
  /// **'Days in a row'**
  String get impactStreakLabel;

  /// No description provided for @impactTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Challenges done'**
  String get impactTotalLabel;

  /// No description provided for @impactWeekLabel.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get impactWeekLabel;

  /// No description provided for @impactMyWeek.
  ///
  /// In en, this message translates to:
  /// **'My week'**
  String get impactMyWeek;

  /// No description provided for @impactNoChallengeTitle.
  ///
  /// In en, this message translates to:
  /// **'No challenge today'**
  String get impactNoChallengeTitle;

  /// No description provided for @impactNoChallengeText.
  ///
  /// In en, this message translates to:
  /// **'Come back tomorrow for a new challenge. Meanwhile, carry someone in prayer.'**
  String get impactNoChallengeText;

  /// No description provided for @impactConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Challenge done?'**
  String get impactConfirmTitle;

  /// No description provided for @impactConfirmDone.
  ///
  /// In en, this message translates to:
  /// **'IT\'S DONE!'**
  String get impactConfirmDone;

  /// No description provided for @impactBravoTitle.
  ///
  /// In en, this message translates to:
  /// **'Well done!'**
  String get impactBravoTitle;

  /// No description provided for @impactBravoText.
  ///
  /// In en, this message translates to:
  /// **'Your action matters. May God use it to touch lives today.'**
  String get impactBravoText;

  /// No description provided for @profileSectionAccount.
  ///
  /// In en, this message translates to:
  /// **'My account'**
  String get profileSectionAccount;

  /// No description provided for @profileSectionCommunity.
  ///
  /// In en, this message translates to:
  /// **'My community'**
  String get profileSectionCommunity;

  /// No description provided for @profileSectionApp.
  ///
  /// In en, this message translates to:
  /// **'The app'**
  String get profileSectionApp;

  /// No description provided for @profileEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit my profile'**
  String get profileEdit;

  /// No description provided for @profileVersion.
  ///
  /// In en, this message translates to:
  /// **'IMPACT-365 · version {version}'**
  String profileVersion(String version);

  /// No description provided for @profileSignOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get profileSignOutTitle;

  /// No description provided for @profileSignOutText.
  ///
  /// In en, this message translates to:
  /// **'You can sign back in at any time.'**
  String get profileSignOutText;

  /// No description provided for @roleLeader.
  ///
  /// In en, this message translates to:
  /// **'Leader'**
  String get roleLeader;

  /// No description provided for @rolePastor.
  ///
  /// In en, this message translates to:
  /// **'Pastor'**
  String get rolePastor;

  /// No description provided for @roleAdmin.
  ///
  /// In en, this message translates to:
  /// **'Administrator'**
  String get roleAdmin;

  /// No description provided for @sosStepType.
  ///
  /// In en, this message translates to:
  /// **'What kind of need?'**
  String get sosStepType;

  /// No description provided for @sosStepDescribe.
  ///
  /// In en, this message translates to:
  /// **'Describe your need'**
  String get sosStepDescribe;

  /// No description provided for @sosStepPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Who can see your request?'**
  String get sosStepPrivacy;

  /// No description provided for @sosAnonymousTitle.
  ///
  /// In en, this message translates to:
  /// **'Stay anonymous'**
  String get sosAnonymousTitle;

  /// No description provided for @sosAnonymousSub.
  ///
  /// In en, this message translates to:
  /// **'Your name won\'t be shown to the community.'**
  String get sosAnonymousSub;

  /// No description provided for @sosLeadersOnlyTitle.
  ///
  /// In en, this message translates to:
  /// **'Leaders only'**
  String get sosLeadersOnlyTitle;

  /// No description provided for @sosLeadersOnlySub.
  ///
  /// In en, this message translates to:
  /// **'The community won\'t see your request.'**
  String get sosLeadersOnlySub;

  /// No description provided for @sosDescribeRequired.
  ///
  /// In en, this message translates to:
  /// **'Write a few words about your need.'**
  String get sosDescribeRequired;

  /// No description provided for @sosSentTitle.
  ///
  /// In en, this message translates to:
  /// **'Request sent 🙏'**
  String get sosSentTitle;

  /// No description provided for @sosSentText.
  ///
  /// In en, this message translates to:
  /// **'We are praying for you. Leaders and the family will answer you here.'**
  String get sosSentText;

  /// No description provided for @sosSeeMyRequests.
  ///
  /// In en, this message translates to:
  /// **'See my requests'**
  String get sosSeeMyRequests;

  /// No description provided for @sosFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get sosFilterAll;

  /// No description provided for @sosOffered.
  ///
  /// In en, this message translates to:
  /// **'Help offered'**
  String get sosOffered;

  /// No description provided for @sosHelperDefault.
  ///
  /// In en, this message translates to:
  /// **'A brother / a sister'**
  String get sosHelperDefault;

  /// No description provided for @sosMarkResolved.
  ///
  /// In en, this message translates to:
  /// **'My need is met'**
  String get sosMarkResolved;

  /// No description provided for @sosResolveTitle.
  ///
  /// In en, this message translates to:
  /// **'Mark as resolved?'**
  String get sosResolveTitle;

  /// No description provided for @sosResolveText.
  ///
  /// In en, this message translates to:
  /// **'Your request will no longer be visible to the community. Glory to God!'**
  String get sosResolveText;

  /// No description provided for @sosResolvedToast.
  ///
  /// In en, this message translates to:
  /// **'Glory to God! Your request is marked as resolved.'**
  String get sosResolvedToast;

  /// No description provided for @sosNewRequest.
  ///
  /// In en, this message translates to:
  /// **'New request'**
  String get sosNewRequest;

  /// No description provided for @sosOfferRequired.
  ///
  /// In en, this message translates to:
  /// **'Write a short message before sending.'**
  String get sosOfferRequired;

  /// No description provided for @sosLeaderReply.
  ///
  /// In en, this message translates to:
  /// **'Reply from a leader'**
  String get sosLeaderReply;

  /// No description provided for @chatYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get chatYou;

  /// No description provided for @chatLeadersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pastors & leaders'**
  String get chatLeadersSubtitle;

  /// No description provided for @chatToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get chatToday;

  /// No description provided for @chatClosedChip.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get chatClosedChip;

  /// No description provided for @chatSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get chatSend;

  /// No description provided for @newConvTopicsTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a topic or write your own'**
  String get newConvTopicsTitle;

  /// No description provided for @topicAdvice.
  ///
  /// In en, this message translates to:
  /// **'I need some advice'**
  String get topicAdvice;

  /// No description provided for @topicPrayer.
  ///
  /// In en, this message translates to:
  /// **'Prayer request'**
  String get topicPrayer;

  /// No description provided for @topicHard.
  ///
  /// In en, this message translates to:
  /// **'I\'m going through a hard time'**
  String get topicHard;

  /// No description provided for @topicFaith.
  ///
  /// In en, this message translates to:
  /// **'A question about faith'**
  String get topicFaith;

  /// No description provided for @topicTestimony.
  ///
  /// In en, this message translates to:
  /// **'A testimony to share'**
  String get topicTestimony;

  /// No description provided for @chatSubjectRequired.
  ///
  /// In en, this message translates to:
  /// **'Add a subject.'**
  String get chatSubjectRequired;

  /// No description provided for @chatBodyRequired.
  ///
  /// In en, this message translates to:
  /// **'Write your message.'**
  String get chatBodyRequired;

  /// No description provided for @inboxEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your leaders are here for you'**
  String get inboxEmptyTitle;

  /// No description provided for @prayerMineTitle.
  ///
  /// In en, this message translates to:
  /// **'My prayers'**
  String get prayerMineTitle;

  /// No description provided for @prayerPrivate.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get prayerPrivate;

  /// No description provided for @prayerSharedChip.
  ///
  /// In en, this message translates to:
  /// **'Shared'**
  String get prayerSharedChip;

  /// No description provided for @prayerAnsweredOn.
  ///
  /// In en, this message translates to:
  /// **'Answered on {date}'**
  String prayerAnsweredOn(String date);

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @prayerDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this prayer request?'**
  String get prayerDeleteConfirm;

  /// No description provided for @prayerAnsweredSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Glory to God! 🙌'**
  String get prayerAnsweredSheetTitle;

  /// No description provided for @prayerAnsweredSheetText.
  ///
  /// In en, this message translates to:
  /// **'Tell what God has done. Your testimony will strengthen your faith.'**
  String get prayerAnsweredSheetText;

  /// No description provided for @prayerAnsweredDone.
  ///
  /// In en, this message translates to:
  /// **'Added to your answered prayers ✨'**
  String get prayerAnsweredDone;

  /// No description provided for @prayerTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Write your prayer request.'**
  String get prayerTitleRequired;

  /// No description provided for @prayerWhoPrays.
  ///
  /// In en, this message translates to:
  /// **'Who prays with you?'**
  String get prayerWhoPrays;

  /// No description provided for @prayerOnlyMe.
  ///
  /// In en, this message translates to:
  /// **'Only me'**
  String get prayerOnlyMe;

  /// No description provided for @prayerOnlyMeSub.
  ///
  /// In en, this message translates to:
  /// **'Between God and you.'**
  String get prayerOnlyMeSub;

  /// No description provided for @prayerWithCommunity.
  ///
  /// In en, this message translates to:
  /// **'The community'**
  String get prayerWithCommunity;

  /// No description provided for @prayerWithCommunitySub.
  ///
  /// In en, this message translates to:
  /// **'Members pray with you.'**
  String get prayerWithCommunitySub;

  /// No description provided for @prayerCommunityVerse.
  ///
  /// In en, this message translates to:
  /// **'Pray for one another. — James 5:16'**
  String get prayerCommunityVerse;

  /// No description provided for @prayerCommunityIntro.
  ///
  /// In en, this message translates to:
  /// **'Every prayer counts. Let them know you prayed.'**
  String get prayerCommunityIntro;

  /// No description provided for @prayerTestimonyLabel.
  ///
  /// In en, this message translates to:
  /// **'My testimony'**
  String get prayerTestimonyLabel;

  /// No description provided for @prayerEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Share your first prayer'**
  String get prayerEmptyTitle;

  /// No description provided for @prayerAnsweredEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'God is faithful'**
  String get prayerAnsweredEmptyTitle;

  /// No description provided for @journalTodayPrompt.
  ///
  /// In en, this message translates to:
  /// **'What is God telling you today?'**
  String get journalTodayPrompt;

  /// No description provided for @journalStart.
  ///
  /// In en, this message translates to:
  /// **'Write'**
  String get journalStart;

  /// No description provided for @journalContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get journalContinue;

  /// No description provided for @journalPages.
  ///
  /// In en, this message translates to:
  /// **'My pages'**
  String get journalPages;

  /// No description provided for @journalEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your journal is empty. Write your first page today.'**
  String get journalEmpty;

  /// No description provided for @journalStreak.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day in a row} other{{count} days in a row}}'**
  String journalStreak(int count);

  /// No description provided for @journalFilled.
  ///
  /// In en, this message translates to:
  /// **'{count}/4 done'**
  String journalFilled(int count);

  /// No description provided for @journalThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get journalThisWeek;

  /// No description provided for @journalPickDay.
  ///
  /// In en, this message translates to:
  /// **'Pick a day'**
  String get journalPickDay;

  /// No description provided for @journalUnsaved.
  ///
  /// In en, this message translates to:
  /// **'Leave without saving?'**
  String get journalUnsaved;

  /// No description provided for @journalLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get journalLeave;

  /// No description provided for @journalPrivate.
  ///
  /// In en, this message translates to:
  /// **'Only you can read your journal.'**
  String get journalPrivate;

  /// No description provided for @journalThanksHint.
  ///
  /// In en, this message translates to:
  /// **'Thank you Lord for...'**
  String get journalThanksHint;

  /// No description provided for @profileSectionIdentity.
  ///
  /// In en, this message translates to:
  /// **'My identity'**
  String get profileSectionIdentity;

  /// No description provided for @profileSectionSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign-in'**
  String get profileSectionSignIn;

  /// No description provided for @profileNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your name.'**
  String get profileNameRequired;

  /// No description provided for @profilePhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'This number doesn\'t look valid.'**
  String get profilePhoneInvalid;

  /// No description provided for @profilePhoneHint.
  ///
  /// In en, this message translates to:
  /// **'Optional, with country code'**
  String get profilePhoneHint;

  /// No description provided for @profileEmailLocked.
  ///
  /// In en, this message translates to:
  /// **'Your email can\'t be changed.'**
  String get profileEmailLocked;

  /// No description provided for @profileSignInMethod.
  ///
  /// In en, this message translates to:
  /// **'Sign-in method'**
  String get profileSignInMethod;

  /// No description provided for @profileMethodEmail.
  ///
  /// In en, this message translates to:
  /// **'Email and password'**
  String get profileMethodEmail;

  /// No description provided for @profileMemberSince.
  ///
  /// In en, this message translates to:
  /// **'Member since {date}'**
  String profileMemberSince(String date);

  /// No description provided for @roleMember.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get roleMember;

  /// No description provided for @profilePrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'Only you and your church leaders can see this information.'**
  String get profilePrivacyNote;

  /// No description provided for @languageIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose the language of your app.'**
  String get languageIntro;

  /// No description provided for @languageNote.
  ///
  /// In en, this message translates to:
  /// **'Devotions, verses and challenges also appear in this language.'**
  String get languageNote;

  /// No description provided for @langFrench.
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get langFrench;

  /// No description provided for @langEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get langEnglish;

  /// No description provided for @langYoruba.
  ///
  /// In en, this message translates to:
  /// **'Yoruba'**
  String get langYoruba;

  /// No description provided for @photoChange.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get photoChange;

  /// No description provided for @photoCamera.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get photoCamera;

  /// No description provided for @photoGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get photoGallery;

  /// No description provided for @photoRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get photoRemove;

  /// No description provided for @photoUpdated.
  ///
  /// In en, this message translates to:
  /// **'Photo updated'**
  String get photoUpdated;

  /// No description provided for @photoRemoved.
  ///
  /// In en, this message translates to:
  /// **'Photo removed'**
  String get photoRemoved;

  /// No description provided for @photoUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This image format isn\'t supported. Choose a JPG or PNG photo.'**
  String get photoUnsupported;

  /// No description provided for @photoTooBig.
  ///
  /// In en, this message translates to:
  /// **'This photo is too large. Choose another one.'**
  String get photoTooBig;

  /// No description provided for @photoPermission.
  ///
  /// In en, this message translates to:
  /// **'Allow access to photos or the camera in your phone settings.'**
  String get photoPermission;

  /// No description provided for @profilePrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get profilePrivacy;

  /// No description provided for @profileNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get profileNotifications;

  /// No description provided for @notifIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose the alerts you want to receive on this phone.'**
  String get notifIntro;

  /// No description provided for @notifDevotions.
  ///
  /// In en, this message translates to:
  /// **'5 minutes with God'**
  String get notifDevotions;

  /// No description provided for @notifDevotionsSub.
  ///
  /// In en, this message translates to:
  /// **'Morning, afternoon and night, when the devotion is ready'**
  String get notifDevotionsSub;

  /// No description provided for @notifAnnouncements.
  ///
  /// In en, this message translates to:
  /// **'Church announcements'**
  String get notifAnnouncements;

  /// No description provided for @notifAnnouncementsSub.
  ///
  /// In en, this message translates to:
  /// **'News and events published by the church'**
  String get notifAnnouncementsSub;

  /// No description provided for @notifMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get notifMessages;

  /// No description provided for @notifMessagesSub.
  ///
  /// In en, this message translates to:
  /// **'When a leader replies to you'**
  String get notifMessagesSub;

  /// No description provided for @notifSos.
  ///
  /// In en, this message translates to:
  /// **'Holy SOS'**
  String get notifSos;

  /// No description provided for @notifSosSub.
  ///
  /// In en, this message translates to:
  /// **'When someone offers to help you'**
  String get notifSosSub;

  /// No description provided for @notifBlockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Alerts are blocked'**
  String get notifBlockedTitle;

  /// No description provided for @notifBlockedText.
  ///
  /// In en, this message translates to:
  /// **'Allow them to be notified on this phone.'**
  String get notifBlockedText;

  /// No description provided for @notifAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get notifAllow;

  /// No description provided for @notifBlockedHelp.
  ///
  /// In en, this message translates to:
  /// **'If nothing appears: phone Settings → Apps → Impact-365 → Notifications.'**
  String get notifBlockedHelp;

  /// No description provided for @notifUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Alerts are not available yet in this version of the app. Your choices are still saved.'**
  String get notifUnavailable;

  /// No description provided for @notifPrivacy.
  ///
  /// In en, this message translates to:
  /// **'For discretion, an alert never shows the content of your messages or requests.'**
  String get notifPrivacy;

  /// No description provided for @pushOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get pushOpen;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr', 'yo'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
    case 'yo':
      return AppLocalizationsYo();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
