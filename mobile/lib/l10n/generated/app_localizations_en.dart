// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTagline => '1 day 1 impact';

  @override
  String get navHome => 'Home';

  @override
  String get navWord => 'Word';

  @override
  String get navPrayer => 'Prayer';

  @override
  String get navImpact => 'Impact';

  @override
  String get navProfile => 'Profile';

  @override
  String get authWelcome => 'Welcome to Impact-365';

  @override
  String get authSubtitle => 'A new day. A new encounter with God.';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Password';

  @override
  String get authFullName => 'Full name';

  @override
  String get authSignIn => 'Sign in';

  @override
  String get authSignUp => 'Create my account';

  @override
  String get authNoAccount => 'No account yet? Sign up';

  @override
  String get authHaveAccount => 'Already have an account? Sign in';

  @override
  String get authCheckEmail => 'Check your email to confirm your account.';

  @override
  String get authInvalid =>
      'Please fill in all fields (password: 6 characters minimum).';

  @override
  String homeGreeting(String name) {
    return 'Good day, $name.';
  }

  @override
  String get homeGreetingDefault => 'Impacter';

  @override
  String get homeSubtitle => 'A new day.\nA new encounter with God.';

  @override
  String homeDayCounter(int day) {
    return 'Day $day / 365';
  }

  @override
  String get homeCurrentStreak => 'Current streak';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
      zero: '0 days',
    );
    return '$_temp0';
  }

  @override
  String get homeVerseOfDay => 'Verse of the day';

  @override
  String get homeStartDevotion => 'START MY DEVOTION';

  @override
  String get homeThemeOfDay => 'Theme of the day';

  @override
  String get homeToday => 'Today';

  @override
  String get homeYourWord => 'Your Word';

  @override
  String get homeYourPrayer => 'Your prayer';

  @override
  String get homeYourImpact => 'Your impact';

  @override
  String get homeDiscover => 'Discover';

  @override
  String get homePray => 'Pray';

  @override
  String get homeAct => 'Act';

  @override
  String get homeFaithJourney => 'Faith journey';

  @override
  String get homeFaithJourneyText =>
      'Your consistency shapes your eternal impact.';

  @override
  String get homeNoDevotion =>
      'No devotion published yet for today. Come back soon!';

  @override
  String get slotMorning => 'Morning';

  @override
  String get slotAfternoon => 'Afternoon';

  @override
  String get slotNight => 'Night';

  @override
  String get devotionTitle => '5 MINUTES WITH GOD';

  @override
  String get devotionGodSays => 'WHAT GOD SAYS';

  @override
  String get devotionIUnderstand => 'WHAT I UNDERSTAND';

  @override
  String get devotionIDo => 'WHAT I DO';

  @override
  String get devotionDone => 'I UNDERSTOOD';

  @override
  String get devotionCompleted => 'Completed';

  @override
  String get devotionListen => 'LISTEN TO AUDIO';

  @override
  String get devotionPause => 'PAUSE AUDIO';

  @override
  String get devotionQuestionTitle => 'A question?';

  @override
  String get devotionQuestionText => 'Write it, a leader will gladly help you.';

  @override
  String get devotionAskQuestion => 'Ask my question';

  @override
  String get wordTodayTitle => 'Today\'s devotions';

  @override
  String get wordHistory => 'Previous days';

  @override
  String get wordNotAvailable => 'Not yet available';

  @override
  String get journalTitle => 'My Journal';

  @override
  String get journalSubtitle => 'Take a moment to write.';

  @override
  String get journalQ1 => '1. What is God showing me today?';

  @override
  String get journalQ1Hint =>
      'Write what God puts in your heart through His Word, a situation, a thought or a verse.';

  @override
  String get journalQ2 => '2. What must I change?';

  @override
  String get journalQ2Hint =>
      'What habits, thoughts or attitudes is God calling you to leave behind?';

  @override
  String get journalQ3 => '3. Who should I pray for?';

  @override
  String get journalQ3Hint =>
      'Note the names of people or situations you want to present to God.';

  @override
  String get journalGratitude => 'Gratitude journal';

  @override
  String get journalGratitudeHint => 'Thank God for 3 things today.';

  @override
  String get journalWriteHere => 'Write here...';

  @override
  String get journalSave => 'Save';

  @override
  String get journalSaved => 'Journal saved';

  @override
  String get prayerRoomTitle => 'My Prayer Room';

  @override
  String get prayerRoomSubtitle => 'Talk to God. Lay it down. Wait. Receive.';

  @override
  String get prayerMyTopics => 'My prayer points';

  @override
  String get prayerMyTopicsSub => 'Your intentions, your needs.';

  @override
  String get prayerAnswered => 'My answered prayers';

  @override
  String get prayerAnsweredSub => 'God has already acted. Keep track.';

  @override
  String get prayerForSomeone => 'Pray for someone';

  @override
  String get prayerForSomeoneSub => 'Intercede. Carry. Love.';

  @override
  String get prayerJournal => 'Keep a heart of prayer';

  @override
  String get prayerJournalSub => 'Open my journal.';

  @override
  String get prayerVerse => 'Prayer verse';

  @override
  String get prayerAdd => 'New prayer point';

  @override
  String get prayerTitleField => 'Prayer point';

  @override
  String get prayerDetailsField => 'Details (optional)';

  @override
  String get prayerShare => 'Share with the community so they can pray';

  @override
  String get prayerAnonymous => 'Stay anonymous';

  @override
  String get prayerMarkAnswered => 'God answered!';

  @override
  String get prayerTestimony => 'Your testimony (optional)';

  @override
  String get prayerEmpty => 'No prayer points yet. Add your first one.';

  @override
  String get prayerAnsweredEmpty => 'Your answered prayers will appear here.';

  @override
  String get prayerCommunityEmpty => 'No shared prayer requests right now.';

  @override
  String get prayerIPrayed => 'I prayed';

  @override
  String prayerPrayedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people prayed',
      one: '1 person prayed',
      zero: 'Be the first to pray',
    );
    return '$_temp0';
  }

  @override
  String get anonymous => 'Anonymous';

  @override
  String get impactTitle => 'Your impact of the day';

  @override
  String get impactSubtitle => 'A small gesture. A great impact.';

  @override
  String get impactChallenge => 'Challenge of the day';

  @override
  String get impactAccept => 'I TAKE THE CHALLENGE';

  @override
  String get impactDone => 'CHALLENGE COMPLETED';

  @override
  String get impactWeek => 'My progress this week';

  @override
  String get impactStreak => 'Impact Streak';

  @override
  String get impactTotal => 'Total impacts';

  @override
  String get impactTotalSub => 'Small gestures. Great changes.';

  @override
  String get impactNoChallenge => 'No challenge published for today yet.';

  @override
  String get impactNotePrompt => 'How did it go? (optional)';

  @override
  String get weekdaysShort => 'Mon,Tue,Wed,Thu,Fri,Sat,Sun';

  @override
  String get monthsShort => 'Jan,Feb,Mar,Apr,May,Jun,Jul,Aug,Sep,Oct,Nov,Dec';

  @override
  String get sosTitle => 'Holy SOS';

  @override
  String get sosSubtitle =>
      'You are not alone. Share your need, we pray and act with you.';

  @override
  String get sosBannerTitle => 'God sees. The family acts.';

  @override
  String get sosBannerText =>
      'Share your need in full confidentiality. Our community prays for you and brings real support.';

  @override
  String get sosBannerTags => 'Confidential. Caring. Brotherly.';

  @override
  String get sosNeedHelp => 'I need help';

  @override
  String get sosNeedHelpSub => 'Submit a request';

  @override
  String get sosWantHelp => 'I want to help';

  @override
  String get sosWantHelpSub => 'Support a brother or sister';

  @override
  String get sosMyRequests => 'My requests';

  @override
  String get sosMyRequestsSub => 'Follow your requests and responses';

  @override
  String get sosQ1 => '1. What kind of need do you want to share?';

  @override
  String get sosQ2 => '2. Describe your need';

  @override
  String get sosQ2Hint =>
      'Write your need here. Feel free to be as precise as you wish...';

  @override
  String get sosQ3 => '3. Do you want to stay anonymous?';

  @override
  String get sosQ3Sub => 'Your identity will remain confidential.';

  @override
  String get sosLeadersOnly => 'Only the leaders can see this request';

  @override
  String get sosSend => 'Send my request';

  @override
  String get sosSent => 'Your request has been sent. We are praying for you.';

  @override
  String get sosOffer => 'Offer help';

  @override
  String get sosOfferHint =>
      'Write an encouraging message or explain how you can help...';

  @override
  String get sosOfferSent => 'Thank you! Your offer has been sent.';

  @override
  String sosOffers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offers of help',
      one: '1 offer of help',
      zero: 'No offers yet',
    );
    return '$_temp0';
  }

  @override
  String get sosEmpty => 'No needs shared right now. Praise God!';

  @override
  String get sosConfidential => 'Guaranteed confidentiality';

  @override
  String get sosConfidentialText =>
      'Every request is treated with dignity, discretion and love by the leaders.';

  @override
  String get catPrayer => 'Prayer';

  @override
  String get catFinancial => 'Financial';

  @override
  String get catHealth => 'Health';

  @override
  String get catEmotional => 'Emotional';

  @override
  String get catStudiesWork => 'Studies / Work';

  @override
  String get catOther => 'Other';

  @override
  String get statusOpen => 'Open';

  @override
  String get statusInProgress => 'In progress';

  @override
  String get statusResolved => 'Resolved';

  @override
  String get statusClosed => 'Closed';

  @override
  String get inboxTitle => 'Messages & Notifications';

  @override
  String get inboxSubtitle => 'Stay connected. Don\'t miss anything important.';

  @override
  String get inboxMessages => 'Messages';

  @override
  String get inboxNotifications => 'Notifications';

  @override
  String get inboxNewConversation => 'Talk to a leader';

  @override
  String get inboxEmpty =>
      'No conversations yet. Your leaders are here to listen.';

  @override
  String get notificationsEmpty => 'No notifications yet.';

  @override
  String get chatSubject => 'Subject';

  @override
  String get chatSubjectHint =>
      'e.g. I need advice, I am going through a hard time...';

  @override
  String get chatFirstMessage => 'Your message';

  @override
  String get chatFirstMessageHint =>
      'Pour out your heart. Only the pastors and leaders will read this.';

  @override
  String get chatTypeMessage => 'Write a message...';

  @override
  String get chatStart => 'Send';

  @override
  String get chatPrivateNotice =>
      'Private conversation with the church leaders.';

  @override
  String get chatLeader => 'Leader';

  @override
  String get chatClosed => 'This conversation has been closed by the leaders.';

  @override
  String get profileTitle => 'My Profile';

  @override
  String get profileSubtitle => 'God knows you. Walk with Him.';

  @override
  String get profileStreak => 'Days in a row';

  @override
  String get profileImpacts => 'Impacts made';

  @override
  String get profileDevotions => 'Devotions completed';

  @override
  String get profileAnswered => 'Answered prayers';

  @override
  String get profilePersonalInfo => 'Personal information';

  @override
  String get profilePersonalInfoSub => 'Manage your profile and preferences.';

  @override
  String get profileLanguage => 'Language';

  @override
  String get profileLanguageSub => 'Français, English, Yorùbá';

  @override
  String get profileSos => 'Needs & Requests (Holy SOS)';

  @override
  String get profileSosSub => 'Share a need. Receive support.';

  @override
  String get profileMessages => 'Messages & Notifications';

  @override
  String get profileMessagesSub => 'Talk to your leaders.';

  @override
  String get profileAbout => 'About';

  @override
  String get profileAboutSub => 'Learn more about Impact-365.';

  @override
  String get profileAboutText =>
      'Impact-365 helps you meet God every day through His Word, prayer and concrete acts of love.';

  @override
  String get profileSignOut => 'Sign out';

  @override
  String get profileSave => 'Save';

  @override
  String get profileSaved => 'Profile updated';

  @override
  String profileImpacterSince(int days) {
    return 'Impacter for $days days';
  }

  @override
  String get newBadge => 'NEW';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSubmit => 'Submit';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonError => 'Something went wrong. Please try again.';

  @override
  String get commonSeeAll => 'See all';

  @override
  String get commonToday => 'Today';

  @override
  String get commonYesterday => 'Yesterday';

  @override
  String get profileVerse =>
      'I can do all things through Christ who strengthens me.';

  @override
  String get profileVerseRef => 'Philippians 4:13';

  @override
  String get journalVerse =>
      'Meditate on it day and night, so that you may be careful to do everything written in it.';

  @override
  String get journalVerseRef => 'Joshua 1:8';

  @override
  String get prayerRoomVerse =>
      'Do not be anxious about anything, but in every situation, by prayer and petition, with thanksgiving, present your requests to God.';

  @override
  String get prayerRoomVerseRef => 'Philippians 4:6';

  @override
  String get sosVerse => '« Your Father knows what you need. »';

  @override
  String get sosVerseRef => 'Matthew 6:8';

  @override
  String get sosMyEmpty => 'You have not submitted any request yet.';

  @override
  String get phoneLabel => 'Phone';

  @override
  String get onbSkip => 'Skip';

  @override
  String get onbNext => 'Next';

  @override
  String get onbStart => 'Get started';

  @override
  String get onb1Title => 'Meet God every day';

  @override
  String get onb1Text =>
      'Morning, afternoon and night, receive a short and deep devotion: the Word, what it means, and how to live it today.';

  @override
  String get onb2Title => 'Pray, and never walk alone';

  @override
  String get onb2Text =>
      'Lay down your prayer points, celebrate answered prayers and carry others in prayer. Need help? Your church family is here, in full confidentiality.';

  @override
  String get onb3Title => 'One day, one impact';

  @override
  String get onb3Text =>
      'Take up a small challenge each day, keep your journal and grow step by step: 365 days to leave an eternal mark.';

  @override
  String get onbReplay => 'Replay the introduction';

  @override
  String get welcomeTitle => 'Welcome to';

  @override
  String get welcomeSubtitle =>
      'Begin your spiritual journey one day at a time';

  @override
  String get welcomeSignIn => 'Sign in';

  @override
  String get welcomeSignUp => 'Create an account';

  @override
  String get welcomeVerse =>
      'The steadfast love of the Lord never ceases; his mercies are new every morning.';

  @override
  String get welcomeVerseRef => 'Lamentations 3:22-23';

  @override
  String get signInTitle => 'Welcome back';

  @override
  String get signInSubtitle => 'Sign in to continue your journey with God.';

  @override
  String get signUpTitle => 'Create your account';

  @override
  String get signUpSubtitle => 'Join the Impact-365 family and start today.';

  @override
  String get authEmailHint => 'you@email.com';

  @override
  String get authPasswordHint => 'Min. 8 characters, letters and numbers';

  @override
  String get authFullNameHint => 'First and last name';

  @override
  String get authConfirmPassword => 'Confirm password';

  @override
  String get authConfirmPasswordHint => 'Type your password again';

  @override
  String get authForgot => 'Forgot password?';

  @override
  String get authNoAccountQ => 'Don\'t have an account?';

  @override
  String get authHaveAccountQ => 'Already have an account?';

  @override
  String get authErrRequired => 'This field is required';

  @override
  String get authErrEmail => 'Enter a valid email address';

  @override
  String get authErrPasswordShort => 'At least 8 characters';

  @override
  String get authErrPasswordMatch => 'Passwords do not match';

  @override
  String get authErrInvalidCredentials => 'Incorrect email or password.';

  @override
  String get authErrEmailTaken => 'An account already exists with this email.';

  @override
  String get authErrNotConfirmed =>
      'Please confirm your email first — check your inbox.';

  @override
  String get authErrNetwork => 'No internet connection. Please try again.';

  @override
  String get authTerms =>
      'By creating an account, you agree to our terms of use and privacy policy.';

  @override
  String get authCheckEmailTitle => 'Check your inbox';

  @override
  String authCheckEmailText(String email) {
    return 'We sent a 6-digit code to $email. Enter it below to activate your account.';
  }

  @override
  String get authBackToSignIn => 'Back to sign in';

  @override
  String get authResetTitle => 'Reset your password';

  @override
  String get authResetText =>
      'Enter your email and we will send you a 6-digit code to choose a new password.';

  @override
  String get authResetSend => 'Send the code';

  @override
  String get authResetSent => 'Code sent! Check your inbox.';

  @override
  String get authResend => 'Resend the code';

  @override
  String authResendIn(int seconds) {
    return 'Resend in $seconds s';
  }

  @override
  String get authResent => 'New code sent!';

  @override
  String get authCheckSpam =>
      'Can\'t find it? Check your spam or promotions folder.';

  @override
  String get newPasswordTitle => 'New password';

  @override
  String get newPasswordSubtitle => 'Choose a new password for your account.';

  @override
  String get newPasswordLabel => 'New password';

  @override
  String get newPasswordSave => 'Save my new password';

  @override
  String get newPasswordDone => 'Password updated. Welcome back!';

  @override
  String get authErrSamePassword =>
      'Your new password must be different from the old one.';

  @override
  String get authErrRateLimit =>
      'Too many attempts. Please wait a moment and try again.';

  @override
  String get authErrLinkExpired =>
      'This link has expired or was already used. Please request a new one.';

  @override
  String get authErrTimeout =>
      'The server is taking too long to answer. Check your connection and try again.';

  @override
  String get authErrEmailSend =>
      'We couldn\'t send the email right now. Please try again later.';

  @override
  String get authCodeResetTitle => 'Enter the code';

  @override
  String authCodeResetText(String email) {
    return 'We sent a 6-digit code to $email. Enter it to choose a new password.';
  }

  @override
  String get authCodeVerify => 'Verify';

  @override
  String get authErrCodeInvalid =>
      'This code is incorrect or has expired. Check it or ask for a new one.';

  @override
  String get authPasswordSignInHint => 'Your password';

  @override
  String get authErrPasswordWeak => 'Use letters and at least one number';

  @override
  String get errRateLimit =>
      'You\'re doing this too often. Please wait a little and try again.';

  @override
  String get authErrTooManyCodes =>
      'Too many wrong codes. For your safety, ask for a new code.';

  @override
  String authSignInLocked(int seconds) {
    return 'Too many failed attempts. Try again in $seconds s.';
  }

  @override
  String homeHello(String name) {
    return 'Hello $name 👋';
  }

  @override
  String get homeTagline => 'A new day,\na new impact.';

  @override
  String get homeReadAgain => 'READ MY DEVOTION AGAIN';

  @override
  String get homeDevotionSoon => 'Devotion coming soon';

  @override
  String get homeWeekDays => 'Days';

  @override
  String homeStreakTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days in a row',
      one: '1 day in a row',
      zero: 'Light your flame today',
    );
    return '$_temp0';
  }

  @override
  String get homeStreakText =>
      'Complete a devotion or a challenge every day to keep your flame burning.';

  @override
  String get homeStreakTooltip => 'Your streak';

  @override
  String get homeBookmarkAdded => 'Devotion saved';

  @override
  String get homeBookmarkRemoved => 'Removed from your saved devotions';

  @override
  String get homeBookmarkTooltip => 'Save this devotion';

  @override
  String get homeFallbackVerse =>
      'This is the day which the Lord hath made; we will rejoice and be glad in it.';

  @override
  String get homeFallbackVerseRef => 'Psalm 118:24';

  @override
  String homeVerseQuote(String text) {
    return '“$text”';
  }

  @override
  String get wordTitle => 'The Word';

  @override
  String get wordVerse =>
      'Thy word is a lamp unto my feet, and a light unto my path.';

  @override
  String get wordMorning => 'Morning';

  @override
  String get wordMidday => 'Midday';

  @override
  String get wordEvening => 'Evening';

  @override
  String get wordMorningText => 'Daily bread for a new day';

  @override
  String get wordMiddayText => 'A pause beside still waters';

  @override
  String get wordEveningText => 'Meditations for a peaceful night';

  @override
  String get wordNotYet =>
      'This devotion isn\'t available yet. Come back a little later!';

  @override
  String get wordDone => 'Already read';

  @override
  String get wordNow => 'Now';

  @override
  String get wordInfoTooltip => 'About the devotions';

  @override
  String get wordInfoTitle => 'Three moments with God';

  @override
  String get wordInfoText =>
      'Every day, a devotion is waiting for you in the morning, at midday and in the evening. Each one has a verse, what God says, what you understand and what you will do.';

  @override
  String get weekdaysLong =>
      'Monday,Tuesday,Wednesday,Thursday,Friday,Saturday,Sunday';

  @override
  String get devotionAudioSoon => 'AUDIO COMING SOON';

  @override
  String get devotionMenuSave => 'Save this devotion';

  @override
  String get devotionMenuUnsave => 'Remove from saved';

  @override
  String get devotionMenuCopy => 'Copy the verse';

  @override
  String get devotionCopied => 'Verse copied';

  @override
  String get devotionMenuAsk => 'Ask a leader a question';

  @override
  String get devotionMore => 'More options';

  @override
  String get devotionNotFound => 'This devotion could not be found.';

  @override
  String get authOrContinue => 'or continue with';

  @override
  String get authErrOAuth =>
      'We couldn\'t open the sign-in page. Check your internet connection and try again.';

  @override
  String get authGoogleSemantics => 'Continue with Google';

  @override
  String get authAppleSemantics => 'Continue with Apple';

  @override
  String get profilePassword => 'Password';

  @override
  String get profilePasswordSub => 'Change your password';

  @override
  String get profileDeleteAccount => 'Delete my account';

  @override
  String get profileDeleteAccountSub =>
      'Permanently erase your account and your data';

  @override
  String get changePwTitle => 'Change password';

  @override
  String changePwIntro(String email) {
    return 'For your security, we will send a 6-digit code to $email.';
  }

  @override
  String get changePwSendCode => 'Send the code';

  @override
  String get changePwCodeLabel => 'Code received by email';

  @override
  String get changePwDone => 'Your password has been changed.';

  @override
  String get deleteTitle => 'Delete your account?';

  @override
  String get deleteText =>
      'Your account and all your data (journal, prayers, help requests, conversations) will be permanently erased. This cannot be undone.';

  @override
  String deleteTypeToConfirm(String word) {
    return 'To confirm, type $word below.';
  }

  @override
  String get deleteWord => 'DELETE';

  @override
  String get deleteConfirm => 'Delete permanently';

  @override
  String get deleteDone => 'Your account has been deleted. God bless you!';

  @override
  String get deleteErrLastAdmin =>
      'You are the only administrator. Make someone else an administrator before deleting your account.';

  @override
  String get authSigningIn => 'Signing you in…';

  @override
  String get prayerHeroTitle => 'Take a moment with your Father';

  @override
  String get prayerHeroText =>
      'Cast all your care upon Him, for He careth for you.';

  @override
  String get prayerHeroRef => '1 Peter 5:7';

  @override
  String get prayerOngoing => 'Ongoing';

  @override
  String get prayerAnsweredShort => 'Answered';

  @override
  String get prayerCommunityTitle => 'Pray for others';

  @override
  String get prayerSeeAll => 'See all';

  @override
  String get prayerAlsoForYou => 'Also for you';

  @override
  String get prayerJournalShort => 'My journal';

  @override
  String get prayerJournalShortSub => 'Write what God shows me';

  @override
  String get prayerSosShortSub => 'Ask for or offer help';

  @override
  String get prayerShortVerse => 'Pray without ceasing. — 1 Thessalonians 5:17';

  @override
  String get impactStreakLabel => 'Days in a row';

  @override
  String get impactTotalLabel => 'Challenges done';

  @override
  String get impactWeekLabel => 'This week';

  @override
  String get impactMyWeek => 'My week';

  @override
  String get impactNoChallengeTitle => 'No challenge today';

  @override
  String get impactNoChallengeText =>
      'Come back tomorrow for a new challenge. Meanwhile, carry someone in prayer.';

  @override
  String get impactConfirmTitle => 'Challenge done?';

  @override
  String get impactConfirmDone => 'IT\'S DONE!';

  @override
  String get impactBravoTitle => 'Well done!';

  @override
  String get impactBravoText =>
      'Your action matters. May God use it to touch lives today.';

  @override
  String get profileSectionAccount => 'My account';

  @override
  String get profileSectionCommunity => 'My community';

  @override
  String get profileSectionApp => 'The app';

  @override
  String get profileEdit => 'Edit my profile';

  @override
  String profileVersion(String version) {
    return 'IMPACT-365 · version $version';
  }

  @override
  String get profileSignOutTitle => 'Sign out?';

  @override
  String get profileSignOutText => 'You can sign back in at any time.';

  @override
  String get roleLeader => 'Leader';

  @override
  String get rolePastor => 'Pastor';

  @override
  String get roleAdmin => 'Administrator';

  @override
  String get sosStepType => 'What kind of need?';

  @override
  String get sosStepDescribe => 'Describe your need';

  @override
  String get sosStepPrivacy => 'Who can see your request?';

  @override
  String get sosAnonymousTitle => 'Stay anonymous';

  @override
  String get sosAnonymousSub => 'Your name won\'t be shown to the community.';

  @override
  String get sosLeadersOnlyTitle => 'Leaders only';

  @override
  String get sosLeadersOnlySub => 'The community won\'t see your request.';

  @override
  String get sosDescribeRequired => 'Write a few words about your need.';

  @override
  String get sosSentTitle => 'Request sent 🙏';

  @override
  String get sosSentText =>
      'We are praying for you. Leaders and the family will answer you here.';

  @override
  String get sosSeeMyRequests => 'See my requests';

  @override
  String get sosFilterAll => 'All';

  @override
  String get sosOffered => 'Help offered';

  @override
  String get sosHelperDefault => 'A brother / a sister';

  @override
  String get sosMarkResolved => 'My need is met';

  @override
  String get sosResolveTitle => 'Mark as resolved?';

  @override
  String get sosResolveText =>
      'Your request will no longer be visible to the community. Glory to God!';

  @override
  String get sosResolvedToast =>
      'Glory to God! Your request is marked as resolved.';

  @override
  String get sosNewRequest => 'New request';

  @override
  String get sosOfferRequired => 'Write a short message before sending.';

  @override
  String get sosLeaderReply => 'Reply from a leader';

  @override
  String get chatYou => 'You';

  @override
  String get chatLeadersSubtitle => 'Pastors & leaders';

  @override
  String get chatToday => 'Today';

  @override
  String get chatClosedChip => 'Closed';

  @override
  String get chatSend => 'Send';

  @override
  String get newConvTopicsTitle => 'Pick a topic or write your own';

  @override
  String get topicAdvice => 'I need some advice';

  @override
  String get topicPrayer => 'Prayer request';

  @override
  String get topicHard => 'I\'m going through a hard time';

  @override
  String get topicFaith => 'A question about faith';

  @override
  String get topicTestimony => 'A testimony to share';

  @override
  String get chatSubjectRequired => 'Add a subject.';

  @override
  String get chatBodyRequired => 'Write your message.';

  @override
  String get inboxEmptyTitle => 'Your leaders are here for you';

  @override
  String get prayerMineTitle => 'My prayers';

  @override
  String get prayerPrivate => 'Private';

  @override
  String get prayerSharedChip => 'Shared';

  @override
  String prayerAnsweredOn(String date) {
    return 'Answered on $date';
  }

  @override
  String get commonDelete => 'Delete';

  @override
  String get prayerDeleteConfirm => 'Delete this prayer request?';

  @override
  String get prayerAnsweredSheetTitle => 'Glory to God! 🙌';

  @override
  String get prayerAnsweredSheetText =>
      'Tell what God has done. Your testimony will strengthen your faith.';

  @override
  String get prayerAnsweredDone => 'Added to your answered prayers ✨';

  @override
  String get prayerTitleRequired => 'Write your prayer request.';

  @override
  String get prayerWhoPrays => 'Who prays with you?';

  @override
  String get prayerOnlyMe => 'Only me';

  @override
  String get prayerOnlyMeSub => 'Between God and you.';

  @override
  String get prayerWithCommunity => 'The community';

  @override
  String get prayerWithCommunitySub => 'Members pray with you.';

  @override
  String get prayerCommunityVerse => 'Pray for one another. — James 5:16';

  @override
  String get prayerCommunityIntro =>
      'Every prayer counts. Let them know you prayed.';

  @override
  String get prayerTestimonyLabel => 'My testimony';

  @override
  String get prayerEmptyTitle => 'Share your first prayer';

  @override
  String get prayerAnsweredEmptyTitle => 'God is faithful';

  @override
  String get journalTodayPrompt => 'What is God telling you today?';

  @override
  String get journalStart => 'Write';

  @override
  String get journalContinue => 'Continue';

  @override
  String get journalPages => 'My pages';

  @override
  String get journalEmpty =>
      'Your journal is empty. Write your first page today.';

  @override
  String journalStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days in a row',
      one: '1 day in a row',
    );
    return '$_temp0';
  }

  @override
  String journalFilled(int count) {
    return '$count/4 done';
  }

  @override
  String get journalThisWeek => 'This week';

  @override
  String get journalPickDay => 'Pick a day';

  @override
  String get journalUnsaved => 'Leave without saving?';

  @override
  String get journalLeave => 'Leave';

  @override
  String get journalPrivate => 'Only you can read your journal.';

  @override
  String get journalThanksHint => 'Thank you Lord for...';

  @override
  String get profileSectionIdentity => 'My identity';

  @override
  String get profileSectionSignIn => 'Sign-in';

  @override
  String get profileNameRequired => 'Enter your name.';

  @override
  String get profilePhoneInvalid => 'This number doesn\'t look valid.';

  @override
  String get profilePhoneHint => 'Optional, with country code';

  @override
  String get profileEmailLocked => 'Your email can\'t be changed.';

  @override
  String get profileSignInMethod => 'Sign-in method';

  @override
  String get profileMethodEmail => 'Email and password';

  @override
  String profileMemberSince(String date) {
    return 'Member since $date';
  }

  @override
  String get roleMember => 'Member';

  @override
  String get profilePrivacyNote =>
      'Only you and your church leaders can see this information.';

  @override
  String get languageIntro => 'Choose the language of your app.';

  @override
  String get languageNote =>
      'Devotions, verses and challenges also appear in this language.';

  @override
  String get langFrench => 'French';

  @override
  String get langEnglish => 'English';

  @override
  String get langYoruba => 'Yoruba';

  @override
  String get photoChange => 'Change photo';

  @override
  String get photoCamera => 'Take a photo';

  @override
  String get photoGallery => 'Choose from gallery';

  @override
  String get photoRemove => 'Remove photo';

  @override
  String get photoUpdated => 'Photo updated';

  @override
  String get photoRemoved => 'Photo removed';

  @override
  String get photoUnsupported =>
      'This image format isn\'t supported. Choose a JPG or PNG photo.';

  @override
  String get photoTooBig => 'This photo is too large. Choose another one.';

  @override
  String get photoPermission =>
      'Allow access to photos or the camera in your phone settings.';

  @override
  String get profilePrivacy => 'Privacy';

  @override
  String get profileNotifications => 'Notifications';

  @override
  String get notifIntro =>
      'Choose the alerts you want to receive on this phone.';

  @override
  String get notifDevotions => '5 minutes with God';

  @override
  String get notifDevotionsSub =>
      'Morning, afternoon and night, when the devotion is ready';

  @override
  String get notifAnnouncements => 'Church announcements';

  @override
  String get notifAnnouncementsSub => 'News and events published by the church';

  @override
  String get notifMessages => 'Messages';

  @override
  String get notifMessagesSub => 'When a leader replies to you';

  @override
  String get notifSos => 'Holy SOS';

  @override
  String get notifSosSub => 'When someone offers to help you';

  @override
  String get notifBlockedTitle => 'Alerts are blocked';

  @override
  String get notifBlockedText => 'Allow them to be notified on this phone.';

  @override
  String get notifAllow => 'Allow';

  @override
  String get notifBlockedHelp =>
      'If nothing appears: phone Settings → Apps → Impact-365 → Notifications.';

  @override
  String get notifUnavailable =>
      'Alerts are not available yet in this version of the app. Your choices are still saved.';

  @override
  String get notifPrivacy =>
      'For discretion, an alert never shows the content of your messages or requests.';

  @override
  String get pushOpen => 'Open';
}
