import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_af.dart';
import 'app_localizations_am.dart';
import 'app_localizations_ar.dart';
import 'app_localizations_az.dart';
import 'app_localizations_bg.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_bs.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fil.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_ha.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ka.dart';
import 'app_localizations_kk.dart';
import 'app_localizations_km.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ky.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_my.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sl.dart';
import 'app_localizations_sq.dart';
import 'app_localizations_sr.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_sw.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tk.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_uz.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_yo.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen_l10n/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('af'),
    Locale('am'),
    Locale('ar'),
    Locale('az'),
    Locale('bg'),
    Locale('bn'),
    Locale('bs'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fi'),
    Locale('fil'),
    Locale('fr'),
    Locale('gu'),
    Locale('ha'),
    Locale('he'),
    Locale('hi'),
    Locale('hr'),
    Locale('hu'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ka'),
    Locale('kk'),
    Locale('km'),
    Locale('kn'),
    Locale('ko'),
    Locale('ky'),
    Locale('ml'),
    Locale('mr'),
    Locale('ms'),
    Locale('my'),
    Locale('nb'),
    Locale('nl'),
    Locale('pa'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('sk'),
    Locale('sl'),
    Locale('sq'),
    Locale('sr'),
    Locale('sv'),
    Locale('sw'),
    Locale('ta'),
    Locale('te'),
    Locale('th'),
    Locale('tk'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('uz'),
    Locale('vi'),
    Locale('yo'),
    Locale('zh')
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Codex'**
  String get appName;

  /// No description provided for @codyTitle.
  ///
  /// In en, this message translates to:
  /// **'Cody\'s'**
  String get codyTitle;

  /// No description provided for @codySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find new stories by swiping'**
  String get codySubtitle;

  /// No description provided for @publish.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get publish;

  /// No description provided for @selectStoryOptional.
  ///
  /// In en, this message translates to:
  /// **'1. Select Story (Optional)'**
  String get selectStoryOptional;

  /// No description provided for @noStoryNeeded.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have to link your post to a story.'**
  String get noStoryNeeded;

  /// No description provided for @independentPost.
  ///
  /// In en, this message translates to:
  /// **'Independent Post'**
  String get independentPost;

  /// No description provided for @selectColor.
  ///
  /// In en, this message translates to:
  /// **'Select Color'**
  String get selectColor;

  /// No description provided for @sendMessage.
  ///
  /// In en, this message translates to:
  /// **'Send as Message'**
  String get sendMessage;

  /// No description provided for @codyShareText.
  ///
  /// In en, this message translates to:
  /// **'{teaserText}\n\nI discovered this great Cody on the Codex app! ✨\nDownload now: play.google.com/store/apps/details?id=com.codex.story.official'**
  String codyShareText(String teaserText);

  /// No description provided for @createCody.
  ///
  /// In en, this message translates to:
  /// **'Create Cody'**
  String get createCody;

  /// No description provided for @livePreview.
  ///
  /// In en, this message translates to:
  /// **'LIVE PREVIEW'**
  String get livePreview;

  /// No description provided for @quoteHint.
  ///
  /// In en, this message translates to:
  /// **'Write a striking quote here...'**
  String get quoteHint;

  /// No description provided for @gradientPresets.
  ///
  /// In en, this message translates to:
  /// **'Gradient Presets'**
  String get gradientPresets;

  /// No description provided for @codySuccess.
  ///
  /// In en, this message translates to:
  /// **'Cody added successfully! 🎉'**
  String get codySuccess;

  /// No description provided for @codyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No Codys yet.'**
  String get codyEmpty;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @savedTeasersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your saved posts'**
  String get savedTeasersSubtitle;

  /// No description provided for @noSavedTeasers.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t saved any posts yet.'**
  String get noSavedTeasers;

  /// No description provided for @readingList.
  ///
  /// In en, this message translates to:
  /// **'READING LIST'**
  String get readingList;

  /// No description provided for @premiumMembership.
  ///
  /// In en, this message translates to:
  /// **'Premium Membership'**
  String get premiumMembership;

  /// No description provided for @premiumBenefit.
  ///
  /// In en, this message translates to:
  /// **'Unlimited reading & writing'**
  String get premiumBenefit;

  /// No description provided for @readingHistory.
  ///
  /// In en, this message translates to:
  /// **'Reading History'**
  String get readingHistory;

  /// No description provided for @coinStore.
  ///
  /// In en, this message translates to:
  /// **'Coin Store'**
  String get coinStore;

  /// No description provided for @dayMode.
  ///
  /// In en, this message translates to:
  /// **'Day Mode'**
  String get dayMode;

  /// No description provided for @nightMode.
  ///
  /// In en, this message translates to:
  /// **'Night Mode'**
  String get nightMode;

  /// No description provided for @helpSupport.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get helpSupport;

  /// No description provided for @shareApp.
  ///
  /// In en, this message translates to:
  /// **'Share App'**
  String get shareApp;

  /// No description provided for @viewProfile.
  ///
  /// In en, this message translates to:
  /// **'View Profile'**
  String get viewProfile;

  /// No description provided for @shareAppText.
  ///
  /// In en, this message translates to:
  /// **'Codex - Story Reading & Writing Platform\n\nDiscover thousands of stories, write your own!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official'**
  String get shareAppText;

  /// No description provided for @discover.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get discover;

  /// No description provided for @noDiscoverContent.
  ///
  /// In en, this message translates to:
  /// **'No content to discover yet.'**
  String get noDiscoverContent;

  /// No description provided for @sharedTeaser.
  ///
  /// In en, this message translates to:
  /// **'Shared a Cody: {title}'**
  String sharedTeaser(String title);

  /// No description provided for @sentTo.
  ///
  /// In en, this message translates to:
  /// **'Sent to {name}'**
  String sentTo(String name);

  /// No description provided for @sendToFriend.
  ///
  /// In en, this message translates to:
  /// **'Send to Friend'**
  String get sendToFriend;

  /// No description provided for @searchFriend.
  ///
  /// In en, this message translates to:
  /// **'Search for friends...'**
  String get searchFriend;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error: {errorMessage}'**
  String error(String errorMessage);

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @trendingStories.
  ///
  /// In en, this message translates to:
  /// **'Trending Stories 🔥'**
  String get trendingStories;

  /// No description provided for @bestOfWeek.
  ///
  /// In en, this message translates to:
  /// **'Best of the Week'**
  String get bestOfWeek;

  /// No description provided for @bestOfWeekDesc.
  ///
  /// In en, this message translates to:
  /// **'Most read this week'**
  String get bestOfWeekDesc;

  /// No description provided for @hiddenGems.
  ///
  /// In en, this message translates to:
  /// **'Hidden Gems'**
  String get hiddenGems;

  /// No description provided for @hiddenGemsDesc.
  ///
  /// In en, this message translates to:
  /// **'Waiting to be discovered'**
  String get hiddenGemsDesc;

  /// No description provided for @shortAndSweet.
  ///
  /// In en, this message translates to:
  /// **'Short & Sweet'**
  String get shortAndSweet;

  /// No description provided for @shortAndSweetDesc.
  ///
  /// In en, this message translates to:
  /// **'Stories you can finish in one sitting'**
  String get shortAndSweetDesc;

  /// No description provided for @featuredCollections.
  ///
  /// In en, this message translates to:
  /// **'Featured Collections'**
  String get featuredCollections;

  /// No description provided for @freshAuthors.
  ///
  /// In en, this message translates to:
  /// **'FRESH AUTHORS 🌟'**
  String get freshAuthors;

  /// No description provided for @waitingToBeDiscovered.
  ///
  /// In en, this message translates to:
  /// **'WAITING TO BE DISCOVERED 💎'**
  String get waitingToBeDiscovered;

  /// No description provided for @whatsYourMood.
  ///
  /// In en, this message translates to:
  /// **'What\'s your mood?'**
  String get whatsYourMood;

  /// No description provided for @moodSad.
  ///
  /// In en, this message translates to:
  /// **'Sad'**
  String get moodSad;

  /// No description provided for @moodExciting.
  ///
  /// In en, this message translates to:
  /// **'Exciting'**
  String get moodExciting;

  /// No description provided for @moodRomantic.
  ///
  /// In en, this message translates to:
  /// **'Romantic'**
  String get moodRomantic;

  /// No description provided for @moodScary.
  ///
  /// In en, this message translates to:
  /// **'Scary'**
  String get moodScary;

  /// No description provided for @moodRelaxing.
  ///
  /// In en, this message translates to:
  /// **'Relaxing'**
  String get moodRelaxing;

  /// No description provided for @moodMysterious.
  ///
  /// In en, this message translates to:
  /// **'Mysterious'**
  String get moodMysterious;

  /// No description provided for @moodFunny.
  ///
  /// In en, this message translates to:
  /// **'Funny'**
  String get moodFunny;

  /// No description provided for @processing.
  ///
  /// In en, this message translates to:
  /// **'Processing...'**
  String get processing;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @message.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// No description provided for @linkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied to clipboard'**
  String get linkCopied;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @pay.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get pay;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @loginFailed.
  ///
  /// In en, this message translates to:
  /// **'Login failed: {error}'**
  String loginFailed(String error);

  /// No description provided for @generalError.
  ///
  /// In en, this message translates to:
  /// **'General Error: {message}'**
  String generalError(String message);

  /// No description provided for @googleUser.
  ///
  /// In en, this message translates to:
  /// **'Google User'**
  String get googleUser;

  /// No description provided for @defaultBioReader.
  ///
  /// In en, this message translates to:
  /// **'Hello, I\'m a new reader!'**
  String get defaultBioReader;

  /// No description provided for @defaultBioWriter.
  ///
  /// In en, this message translates to:
  /// **'Hello, I\'m a new writer!'**
  String get defaultBioWriter;

  /// No description provided for @fillAllFields.
  ///
  /// In en, this message translates to:
  /// **'Please fill in all fields.'**
  String get fillAllFields;

  /// No description provided for @ageRestrictionError.
  ///
  /// In en, this message translates to:
  /// **'You must be at least 13 years old to use this app.'**
  String get ageRestrictionError;

  /// No description provided for @unknownError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred, please try again.'**
  String get unknownError;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @signup.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signup;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'You entered an invalid email address.'**
  String get invalidEmail;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// No description provided for @usernameHint.
  ///
  /// In en, this message translates to:
  /// **'Ex: bookworm'**
  String get usernameHint;

  /// No description provided for @usernameLengthError.
  ///
  /// In en, this message translates to:
  /// **'At least 4 characters.'**
  String get usernameLengthError;

  /// No description provided for @usernameSpaceError.
  ///
  /// In en, this message translates to:
  /// **'Cannot contain spaces.'**
  String get usernameSpaceError;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordLengthError.
  ///
  /// In en, this message translates to:
  /// **'At least 6 characters.'**
  String get passwordLengthError;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @preferNotToSay.
  ///
  /// In en, this message translates to:
  /// **'Prefer not to say'**
  String get preferNotToSay;

  /// No description provided for @birthDate.
  ///
  /// In en, this message translates to:
  /// **'Birth Date'**
  String get birthDate;

  /// No description provided for @select.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get select;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get or;

  /// No description provided for @google.
  ///
  /// In en, this message translates to:
  /// **'Google'**
  String get google;

  /// No description provided for @noAccountSignup.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Sign Up'**
  String get noAccountSignup;

  /// No description provided for @haveAccountLogin.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Login'**
  String get haveAccountLogin;

  /// No description provided for @oneLastStep.
  ///
  /// In en, this message translates to:
  /// **'One last step! 🎉'**
  String get oneLastStep;

  /// No description provided for @completeInfoToContinue.
  ///
  /// In en, this message translates to:
  /// **'Complete your info to continue.'**
  String get completeInfoToContinue;

  /// No description provided for @chooseUsername.
  ///
  /// In en, this message translates to:
  /// **'Choose Username'**
  String get chooseUsername;

  /// No description provided for @completeRegistration.
  ///
  /// In en, this message translates to:
  /// **'Complete Registration'**
  String get completeRegistration;

  /// No description provided for @loginNeededTitle.
  ///
  /// In en, this message translates to:
  /// **'Login Required'**
  String get loginNeededTitle;

  /// No description provided for @loginNeededSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You need to log in to perform this action.'**
  String get loginNeededSubtitle;

  /// No description provided for @signInWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get signInWithGoogle;

  /// No description provided for @signInWithApple.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Apple'**
  String get signInWithApple;

  /// No description provided for @otherLoginOptions.
  ///
  /// In en, this message translates to:
  /// **'Other Login Options'**
  String get otherLoginOptions;

  /// No description provided for @writerPortal.
  ///
  /// In en, this message translates to:
  /// **'WRITER PORTAL'**
  String get writerPortal;

  /// No description provided for @continuingStories.
  ///
  /// In en, this message translates to:
  /// **'ONGOING'**
  String get continuingStories;

  /// No description provided for @completedStories.
  ///
  /// In en, this message translates to:
  /// **'COMPLETED'**
  String get completedStories;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'SAVING...'**
  String get saving;

  /// No description provided for @storyPublished.
  ///
  /// In en, this message translates to:
  /// **'STORY PUBLISHED!'**
  String get storyPublished;

  /// No description provided for @draftCreated.
  ///
  /// In en, this message translates to:
  /// **'DRAFT CREATED!'**
  String get draftCreated;

  /// No description provided for @writeNewStory.
  ///
  /// In en, this message translates to:
  /// **'WRITE NEW STORY'**
  String get writeNewStory;

  /// No description provided for @noCompletedStories.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any completed stories yet.'**
  String get noCompletedStories;

  /// No description provided for @noStoriesYet.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any stories yet.'**
  String get noStoriesYet;

  /// No description provided for @untitled.
  ///
  /// In en, this message translates to:
  /// **'UNTITLED'**
  String get untitled;

  /// No description provided for @draft.
  ///
  /// In en, this message translates to:
  /// **'DRAFT'**
  String get draft;

  /// No description provided for @createNewStory.
  ///
  /// In en, this message translates to:
  /// **'CREATE NEW STORY'**
  String get createNewStory;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'CREATE'**
  String get create;

  /// No description provided for @selectCover.
  ///
  /// In en, this message translates to:
  /// **'SELECT COVER'**
  String get selectCover;

  /// No description provided for @storyTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'STORY TITLE'**
  String get storyTitleLabel;

  /// No description provided for @categoriesLabel.
  ///
  /// In en, this message translates to:
  /// **'CATEGORIES (SELECT ONLY 1)'**
  String get categoriesLabel;

  /// No description provided for @selectCategory.
  ///
  /// In en, this message translates to:
  /// **'SELECT CATEGORY'**
  String get selectCategory;

  /// No description provided for @selectCategorySingle.
  ///
  /// In en, this message translates to:
  /// **'SELECT CATEGORY (ONLY 1)'**
  String get selectCategorySingle;

  /// No description provided for @heroes.
  ///
  /// In en, this message translates to:
  /// **'HEROES'**
  String get heroes;

  /// No description provided for @addCharacterName.
  ///
  /// In en, this message translates to:
  /// **'ADD CHARACTER NAME'**
  String get addCharacterName;

  /// No description provided for @targetAudience.
  ///
  /// In en, this message translates to:
  /// **'TARGET AUDIENCE'**
  String get targetAudience;

  /// No description provided for @adultLabel.
  ///
  /// In en, this message translates to:
  /// **'ADULT (18+)'**
  String get adultLabel;

  /// No description provided for @descriptionIntro.
  ///
  /// In en, this message translates to:
  /// **'DESCRIPTION / INTRO'**
  String get descriptionIntro;

  /// No description provided for @writeIntroWithAI.
  ///
  /// In en, this message translates to:
  /// **'Write Intro with AI'**
  String get writeIntroWithAI;

  /// No description provided for @summaryHint.
  ///
  /// In en, this message translates to:
  /// **'Write an intro or summary that hooks readers...'**
  String get summaryHint;

  /// No description provided for @addTagHint.
  ///
  /// In en, this message translates to:
  /// **'Add Tag (Press Enter)'**
  String get addTagHint;

  /// No description provided for @copyrights.
  ///
  /// In en, this message translates to:
  /// **'COPYRIGHTS'**
  String get copyrights;

  /// No description provided for @copyrightType.
  ///
  /// In en, this message translates to:
  /// **'COPYRIGHT TYPE'**
  String get copyrightType;

  /// No description provided for @allRightsReserved.
  ///
  /// In en, this message translates to:
  /// **'All Rights Reserved'**
  String get allRightsReserved;

  /// No description provided for @allRightsReservedDesc.
  ///
  /// In en, this message translates to:
  /// **'The author owns all rights to this work. No part of it may be reproduced without permission.'**
  String get allRightsReservedDesc;

  /// No description provided for @publicDomain.
  ///
  /// In en, this message translates to:
  /// **'Public Domain'**
  String get publicDomain;

  /// No description provided for @publicDomainDesc.
  ///
  /// In en, this message translates to:
  /// **'This work is free of copyright restrictions. Anyone can use, modify, and distribute it.'**
  String get publicDomainDesc;

  /// No description provided for @creativeCommonsAttribution.
  ///
  /// In en, this message translates to:
  /// **'Creative Commons (Attribution)'**
  String get creativeCommonsAttribution;

  /// No description provided for @creativeCommonsAttributionDesc.
  ///
  /// In en, this message translates to:
  /// **'Others can share and adapt this work as long as they give appropriate credit to the author.'**
  String get creativeCommonsAttributionDesc;

  /// No description provided for @creativeCommonsNonCommercial.
  ///
  /// In en, this message translates to:
  /// **'Creative Commons (Non-Commercial)'**
  String get creativeCommonsNonCommercial;

  /// No description provided for @creativeCommonsNonCommercialDesc.
  ///
  /// In en, this message translates to:
  /// **'Others can share and adapt this work for non-commercial purposes only, with credit.'**
  String get creativeCommonsNonCommercialDesc;

  /// No description provided for @copyrightAccept.
  ///
  /// In en, this message translates to:
  /// **'I have read the copyright rules and I agree that my story is original.'**
  String get copyrightAccept;

  /// No description provided for @aiRequirementWarning.
  ///
  /// In en, this message translates to:
  /// **'Please enter Title, Category and at least one Character for AI.'**
  String get aiRequirementWarning;

  /// No description provided for @aiGenerating.
  ///
  /// In en, this message translates to:
  /// **'AI is writing the story intro... 🤖'**
  String get aiGenerating;

  /// No description provided for @introCreated.
  ///
  /// In en, this message translates to:
  /// **'Intro created! ✨'**
  String get introCreated;

  /// No description provided for @aiNoResponse.
  ///
  /// In en, this message translates to:
  /// **'AI could not respond.'**
  String get aiNoResponse;

  /// No description provided for @draftManagement.
  ///
  /// In en, this message translates to:
  /// **'DRAFT MANAGEMENT'**
  String get draftManagement;

  /// No description provided for @published.
  ///
  /// In en, this message translates to:
  /// **'PUBLISHED'**
  String get published;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'COMPLETED'**
  String get completed;

  /// No description provided for @storyCompletedMsg.
  ///
  /// In en, this message translates to:
  /// **'Story will be marked as COMPLETED.\nThis shows the story is finished and no new chapters will come.\n\nThe story will move to \'Completed\' tab.'**
  String get storyCompletedMsg;

  /// No description provided for @storyContinuingMsg.
  ///
  /// In en, this message translates to:
  /// **'Story will be marked as ONGOING and moved to \'Ongoing\' tab.'**
  String get storyContinuingMsg;

  /// No description provided for @completeStoryQuestion.
  ///
  /// In en, this message translates to:
  /// **'Complete Story?'**
  String get completeStoryQuestion;

  /// No description provided for @continueStoryQuestion.
  ///
  /// In en, this message translates to:
  /// **'Continue Story?'**
  String get continueStoryQuestion;

  /// No description provided for @storyCompletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Story completed! 🎉'**
  String get storyCompletedSuccess;

  /// No description provided for @storyReactivated.
  ///
  /// In en, this message translates to:
  /// **'Story reactivated.'**
  String get storyReactivated;

  /// No description provided for @editStoryDetails.
  ///
  /// In en, this message translates to:
  /// **'Edit Story Details'**
  String get editStoryDetails;

  /// No description provided for @isStoryPaidQuestion.
  ///
  /// In en, this message translates to:
  /// **'Will this story be paid?'**
  String get isStoryPaidQuestion;

  /// No description provided for @publishing.
  ///
  /// In en, this message translates to:
  /// **'Publishing...'**
  String get publishing;

  /// No description provided for @storyPublishedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Story Published!'**
  String get storyPublishedSuccess;

  /// No description provided for @chapterUpdated.
  ///
  /// In en, this message translates to:
  /// **'Chapter updated!'**
  String get chapterUpdated;

  /// No description provided for @chapterAdded.
  ///
  /// In en, this message translates to:
  /// **'Chapter Added'**
  String get chapterAdded;

  /// No description provided for @wordCountBonus.
  ///
  /// In en, this message translates to:
  /// **'🌟 1000+ words! Points earned.'**
  String get wordCountBonus;

  /// No description provided for @chapterDeleted.
  ///
  /// In en, this message translates to:
  /// **'Chapter deleted.'**
  String get chapterDeleted;

  /// No description provided for @deleteStoryQuestion.
  ///
  /// In en, this message translates to:
  /// **'DELETE STORY?'**
  String get deleteStoryQuestion;

  /// No description provided for @deleteStoryWarning.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone.\n\n- Story will be deleted from database.\n- All chapters will be deleted.\n- It will be removed from readers\' libraries.\n\nAre you sure?'**
  String get deleteStoryWarning;

  /// No description provided for @yesDelete.
  ///
  /// In en, this message translates to:
  /// **'Yes, Delete'**
  String get yesDelete;

  /// No description provided for @generalStats.
  ///
  /// In en, this message translates to:
  /// **'GENERAL STATS'**
  String get generalStats;

  /// No description provided for @totalWords.
  ///
  /// In en, this message translates to:
  /// **'TOTAL WORDS'**
  String get totalWords;

  /// No description provided for @totalComments.
  ///
  /// In en, this message translates to:
  /// **'TOTAL COMMENTS'**
  String get totalComments;

  /// No description provided for @totalLikes.
  ///
  /// In en, this message translates to:
  /// **'TOTAL LIKES'**
  String get totalLikes;

  /// No description provided for @readDuration.
  ///
  /// In en, this message translates to:
  /// **'READ DURATION'**
  String get readDuration;

  /// No description provided for @chapterInteractionAnalysis.
  ///
  /// In en, this message translates to:
  /// **'CHAPTER INTERACTION ANALYSIS'**
  String get chapterInteractionAnalysis;

  /// No description provided for @mostRatedChapter.
  ///
  /// In en, this message translates to:
  /// **'MOST RATED CHAPTER'**
  String get mostRatedChapter;

  /// No description provided for @mostCommentedChapter.
  ///
  /// In en, this message translates to:
  /// **'MOST COMMENTED CHAPTER'**
  String get mostCommentedChapter;

  /// No description provided for @scopeAnalysis.
  ///
  /// In en, this message translates to:
  /// **'SCOPE ANALYSIS'**
  String get scopeAnalysis;

  /// No description provided for @longestChapter.
  ///
  /// In en, this message translates to:
  /// **'LONGEST CHAPTER'**
  String get longestChapter;

  /// No description provided for @shortestChapter.
  ///
  /// In en, this message translates to:
  /// **'SHORTEST CHAPTER'**
  String get shortestChapter;

  /// No description provided for @noData.
  ///
  /// In en, this message translates to:
  /// **'No Data'**
  String get noData;

  /// No description provided for @noChaptersAdded.
  ///
  /// In en, this message translates to:
  /// **'NO CHAPTERS ADDED YET.'**
  String get noChaptersAdded;

  /// No description provided for @scheduled.
  ///
  /// In en, this message translates to:
  /// **'SCHEDULED'**
  String get scheduled;

  /// No description provided for @publishToAddChapters.
  ///
  /// In en, this message translates to:
  /// **'PUBLISH STORY FIRST TO ADD CHAPTERS.'**
  String get publishToAddChapters;

  /// No description provided for @writeNewChapter.
  ///
  /// In en, this message translates to:
  /// **'WRITE NEW CHAPTER'**
  String get writeNewChapter;

  /// No description provided for @untitledChapter.
  ///
  /// In en, this message translates to:
  /// **'Untitled Chapter'**
  String get untitledChapter;

  /// No description provided for @editorLoadError.
  ///
  /// In en, this message translates to:
  /// **'Editor load error'**
  String get editorLoadError;

  /// No description provided for @chapterUpper.
  ///
  /// In en, this message translates to:
  /// **'CHAPTER'**
  String get chapterUpper;

  /// No description provided for @aiWriterAssistant.
  ///
  /// In en, this message translates to:
  /// **'✨ AI Writer Assistant'**
  String get aiWriterAssistant;

  /// No description provided for @continueStory.
  ///
  /// In en, this message translates to:
  /// **'Continue Story'**
  String get continueStory;

  /// No description provided for @aiContinueDesc.
  ///
  /// In en, this message translates to:
  /// **'Analyzes previous chapters and continues.'**
  String get aiContinueDesc;

  /// No description provided for @createDraftScene.
  ///
  /// In en, this message translates to:
  /// **'Create Draft / Scene'**
  String get createDraftScene;

  /// No description provided for @aiDraftDesc.
  ///
  /// In en, this message translates to:
  /// **'Give topic and characters, generate scene.'**
  String get aiDraftDesc;

  /// No description provided for @fixGrammar.
  ///
  /// In en, this message translates to:
  /// **'Fix Grammar & Flow'**
  String get fixGrammar;

  /// No description provided for @aiFixDesc.
  ///
  /// In en, this message translates to:
  /// **'Edits the current text.'**
  String get aiFixDesc;

  /// No description provided for @sceneCreator.
  ///
  /// In en, this message translates to:
  /// **'Scene Creator'**
  String get sceneCreator;

  /// No description provided for @sceneTopic.
  ///
  /// In en, this message translates to:
  /// **'Scene Topic / Event'**
  String get sceneTopic;

  /// No description provided for @sceneTopicHint.
  ///
  /// In en, this message translates to:
  /// **'Ex: Ahmed finds an old chest...'**
  String get sceneTopicHint;

  /// No description provided for @sceneCharacters.
  ///
  /// In en, this message translates to:
  /// **'Characters in Scene'**
  String get sceneCharacters;

  /// No description provided for @sceneCharactersHint.
  ///
  /// In en, this message translates to:
  /// **'Ex: Ahmed, Ayse...'**
  String get sceneCharactersHint;

  /// No description provided for @aiReadingHistory.
  ///
  /// In en, this message translates to:
  /// **'Reading past chapters and continuing... 📖'**
  String get aiReadingHistory;

  /// No description provided for @storyContinued.
  ///
  /// In en, this message translates to:
  /// **'Story continued! ✨'**
  String get storyContinued;

  /// No description provided for @turkish.
  ///
  /// In en, this message translates to:
  /// **'Turkish'**
  String get turkish;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @russian.
  ///
  /// In en, this message translates to:
  /// **'Russian'**
  String get russian;

  /// No description provided for @german.
  ///
  /// In en, this message translates to:
  /// **'German'**
  String get german;

  /// No description provided for @french.
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get french;

  /// No description provided for @spanish.
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get spanish;

  /// No description provided for @italian.
  ///
  /// In en, this message translates to:
  /// **'Italian'**
  String get italian;

  /// No description provided for @aiThinking.
  ///
  /// In en, this message translates to:
  /// **'AI is thinking... 🤖'**
  String get aiThinking;

  /// No description provided for @added.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get added;

  /// No description provided for @aiResults.
  ///
  /// In en, this message translates to:
  /// **'AI Results'**
  String get aiResults;

  /// No description provided for @publishingOptions.
  ///
  /// In en, this message translates to:
  /// **'Publishing Options'**
  String get publishingOptions;

  /// No description provided for @publishNow.
  ///
  /// In en, this message translates to:
  /// **'Publish Now'**
  String get publishNow;

  /// No description provided for @publishNowDesc.
  ///
  /// In en, this message translates to:
  /// **'Chapter becomes visible immediately.'**
  String get publishNowDesc;

  /// No description provided for @schedulePublish.
  ///
  /// In en, this message translates to:
  /// **'Schedule Publish'**
  String get schedulePublish;

  /// No description provided for @schedulePublishDesc.
  ///
  /// In en, this message translates to:
  /// **'Scroll to select date and time.'**
  String get schedulePublishDesc;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select Date'**
  String get selectDate;

  /// No description provided for @deleteChapter.
  ///
  /// In en, this message translates to:
  /// **'Delete Chapter'**
  String get deleteChapter;

  /// No description provided for @deleteChapterConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this chapter?'**
  String get deleteChapterConfirm;

  /// No description provided for @draftSaved.
  ///
  /// In en, this message translates to:
  /// **'Draft saved.'**
  String get draftSaved;

  /// No description provided for @editChapter.
  ///
  /// In en, this message translates to:
  /// **'Edit Chapter'**
  String get editChapter;

  /// No description provided for @newChapter.
  ///
  /// In en, this message translates to:
  /// **'New Chapter'**
  String get newChapter;

  /// No description provided for @chapterTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Chapter Title'**
  String get chapterTitleLabel;

  /// No description provided for @wordCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Words'**
  String wordCount(int count);

  /// No description provided for @attention.
  ///
  /// In en, this message translates to:
  /// **'ATTENTION!'**
  String get attention;

  /// No description provided for @seederWarning.
  ///
  /// In en, this message translates to:
  /// **'This will add 50 users and hundreds of stories to the database. Continue?'**
  String get seederWarning;

  /// No description provided for @seederSuccess.
  ///
  /// In en, this message translates to:
  /// **'Test data created successfully!'**
  String get seederSuccess;

  /// No description provided for @fixingData.
  ///
  /// In en, this message translates to:
  /// **'Fixing data... Please wait.'**
  String get fixingData;

  /// No description provided for @dataFixed.
  ///
  /// In en, this message translates to:
  /// **'Data fixed successfully! You can search now.'**
  String get dataFixed;

  /// No description provided for @logoUpdated.
  ///
  /// In en, this message translates to:
  /// **'LOGO UPDATED!'**
  String get logoUpdated;

  /// No description provided for @logoReset.
  ///
  /// In en, this message translates to:
  /// **'RESET TO DEFAULT LOGO.'**
  String get logoReset;

  /// No description provided for @paymentSuccess.
  ///
  /// In en, this message translates to:
  /// **'PAYMENT SUCCESSFUL.'**
  String get paymentSuccess;

  /// No description provided for @requestRejected.
  ///
  /// In en, this message translates to:
  /// **'REQUEST REJECTED'**
  String get requestRejected;

  /// No description provided for @userVerified.
  ///
  /// In en, this message translates to:
  /// **'USER VERIFIED! BLUE TICK GIVEN.'**
  String get userVerified;

  /// No description provided for @featuredLimitError.
  ///
  /// In en, this message translates to:
  /// **'YOU CAN ONLY ADD 5 BOOKS TO SHOWCASE.'**
  String get featuredLimitError;

  /// No description provided for @addedToFeatured.
  ///
  /// In en, this message translates to:
  /// **'BOOK ADDED TO SHOWCASE!'**
  String get addedToFeatured;

  /// No description provided for @removedFromFeatured.
  ///
  /// In en, this message translates to:
  /// **'BOOK REMOVED FROM SHOWCASE!'**
  String get removedFromFeatured;

  /// No description provided for @addNewPackage.
  ///
  /// In en, this message translates to:
  /// **'ADD NEW PACKAGE'**
  String get addNewPackage;

  /// No description provided for @editPackage.
  ///
  /// In en, this message translates to:
  /// **'EDIT PACKAGE'**
  String get editPackage;

  /// No description provided for @coinAmountHint.
  ///
  /// In en, this message translates to:
  /// **'COIN AMOUNT (EX: 100)'**
  String get coinAmountHint;

  /// No description provided for @priceHint.
  ///
  /// In en, this message translates to:
  /// **'PRICE (TL) (EX: 39.99)'**
  String get priceHint;

  /// No description provided for @deleteConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Delete Confirmation'**
  String get deleteConfirmation;

  /// No description provided for @packageDeleteWarning.
  ///
  /// In en, this message translates to:
  /// **'THIS PACKAGE WILL BE REMOVED FROM STORE.'**
  String get packageDeleteWarning;

  /// No description provided for @adminPanel.
  ///
  /// In en, this message translates to:
  /// **'ADMIN PANEL'**
  String get adminPanel;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'DASHBOARD'**
  String get dashboard;

  /// No description provided for @sales.
  ///
  /// In en, this message translates to:
  /// **'SALES'**
  String get sales;

  /// No description provided for @payments.
  ///
  /// In en, this message translates to:
  /// **'PAYMENTS'**
  String get payments;

  /// No description provided for @approvals.
  ///
  /// In en, this message translates to:
  /// **'APPROVALS'**
  String get approvals;

  /// No description provided for @store.
  ///
  /// In en, this message translates to:
  /// **'STORE'**
  String get store;

  /// No description provided for @showcase.
  ///
  /// In en, this message translates to:
  /// **'SHOWCASE'**
  String get showcase;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'SETTINGS'**
  String get settings;

  /// No description provided for @generalStatus.
  ///
  /// In en, this message translates to:
  /// **'GENERAL STATUS'**
  String get generalStatus;

  /// No description provided for @totalRevenue.
  ///
  /// In en, this message translates to:
  /// **'TOTAL REVENUE'**
  String get totalRevenue;

  /// No description provided for @totalExpense.
  ///
  /// In en, this message translates to:
  /// **'TOTAL EXPENSE'**
  String get totalExpense;

  /// No description provided for @netProfit.
  ///
  /// In en, this message translates to:
  /// **'NET PROFIT'**
  String get netProfit;

  /// No description provided for @totalSales.
  ///
  /// In en, this message translates to:
  /// **'TOTAL SALES'**
  String get totalSales;

  /// No description provided for @paidRequests.
  ///
  /// In en, this message translates to:
  /// **'PAID REQUESTS'**
  String get paidRequests;

  /// No description provided for @databaseTools.
  ///
  /// In en, this message translates to:
  /// **'DATABASE TOOLS'**
  String get databaseTools;

  /// No description provided for @createTestData.
  ///
  /// In en, this message translates to:
  /// **'CREATE TEST DATA (50 USERS)'**
  String get createTestData;

  /// No description provided for @fixData.
  ///
  /// In en, this message translates to:
  /// **'FIX EXISTING DATA (Add Keywords)'**
  String get fixData;

  /// No description provided for @searchNameOrEmail.
  ///
  /// In en, this message translates to:
  /// **'SEARCH NAME OR EMAIL'**
  String get searchNameOrEmail;

  /// No description provided for @noRecordFound.
  ///
  /// In en, this message translates to:
  /// **'NO RECORD FOUND.'**
  String get noRecordFound;

  /// No description provided for @noRequests.
  ///
  /// In en, this message translates to:
  /// **'NO APPEALS.'**
  String get noRequests;

  /// No description provided for @noPendingRequests.
  ///
  /// In en, this message translates to:
  /// **'NO PENDING APPEALS.'**
  String get noPendingRequests;

  /// No description provided for @noEmail.
  ///
  /// In en, this message translates to:
  /// **'NO EMAIL'**
  String get noEmail;

  /// No description provided for @noPackagesAdd.
  ///
  /// In en, this message translates to:
  /// **'NO PACKAGES. ADD (+)'**
  String get noPackagesAdd;

  /// No description provided for @codexCoin.
  ///
  /// In en, this message translates to:
  /// **'CODEX COIN'**
  String get codexCoin;

  /// No description provided for @searchBookTitle.
  ///
  /// In en, this message translates to:
  /// **'SEARCH BOOK TITLE...'**
  String get searchBookTitle;

  /// No description provided for @bookNotFound.
  ///
  /// In en, this message translates to:
  /// **'BOOK NOT FOUND.'**
  String get bookNotFound;

  /// No description provided for @showcaseNumber.
  ///
  /// In en, this message translates to:
  /// **'Showcase Number: {number}'**
  String showcaseNumber(int number);

  /// No description provided for @addToShowcase.
  ///
  /// In en, this message translates to:
  /// **'ADD TO SHOWCASE'**
  String get addToShowcase;

  /// No description provided for @full5of5.
  ///
  /// In en, this message translates to:
  /// **'FULL (5/5)'**
  String get full5of5;

  /// No description provided for @appearanceLogo.
  ///
  /// In en, this message translates to:
  /// **'APPEARANCE & LOGO'**
  String get appearanceLogo;

  /// No description provided for @currentLogo.
  ///
  /// In en, this message translates to:
  /// **'CURRENT LOGO'**
  String get currentLogo;

  /// No description provided for @uploadLogo.
  ///
  /// In en, this message translates to:
  /// **'UPLOAD LOGO'**
  String get uploadLogo;

  /// No description provided for @resetToDefault.
  ///
  /// In en, this message translates to:
  /// **'RESET TO DEFAULT'**
  String get resetToDefault;

  /// No description provided for @logoSize.
  ///
  /// In en, this message translates to:
  /// **'LOGO SIZE: {size}px'**
  String logoSize(int size);

  /// No description provided for @themeColors.
  ///
  /// In en, this message translates to:
  /// **'THEME COLORS'**
  String get themeColors;

  /// No description provided for @primaryColor.
  ///
  /// In en, this message translates to:
  /// **'Primary Color'**
  String get primaryColor;

  /// No description provided for @backgroundColor.
  ///
  /// In en, this message translates to:
  /// **'BACKGROUND COLOR'**
  String get backgroundColor;

  /// No description provided for @pickColor.
  ///
  /// In en, this message translates to:
  /// **'Pick Color'**
  String get pickColor;

  /// No description provided for @editorsChoice.
  ///
  /// In en, this message translates to:
  /// **'EDITOR\'S CHOICE'**
  String get editorsChoice;

  /// No description provided for @readNow.
  ///
  /// In en, this message translates to:
  /// **'READ NOW'**
  String get readNow;

  /// No description provided for @storiesOfTheDay.
  ///
  /// In en, this message translates to:
  /// **'STORIES OF THE DAY 📅'**
  String get storiesOfTheDay;

  /// No description provided for @completedStoriesSection.
  ///
  /// In en, this message translates to:
  /// **'COMPLETED STORIES ✅'**
  String get completedStoriesSection;

  /// No description provided for @codexPicks.
  ///
  /// In en, this message translates to:
  /// **'CODEX PICKS ✨'**
  String get codexPicks;

  /// No description provided for @immersiveStories.
  ///
  /// In en, this message translates to:
  /// **'IMMERSIVE STORIES 😲'**
  String get immersiveStories;

  /// No description provided for @codexOriginals.
  ///
  /// In en, this message translates to:
  /// **'CODEX ORIGINALS'**
  String get codexOriginals;

  /// No description provided for @popularTrend.
  ///
  /// In en, this message translates to:
  /// **'POPULAR & TRENDING'**
  String get popularTrend;

  /// No description provided for @browseCategories.
  ///
  /// In en, this message translates to:
  /// **'BROWSE CATEGORIES'**
  String get browseCategories;

  /// No description provided for @homeTab.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTab;

  /// No description provided for @exploreTab.
  ///
  /// In en, this message translates to:
  /// **'EXPLORE'**
  String get exploreTab;

  /// No description provided for @writeTab.
  ///
  /// In en, this message translates to:
  /// **'Write'**
  String get writeTab;

  /// No description provided for @libraryTab.
  ///
  /// In en, this message translates to:
  /// **'LIBRARY'**
  String get libraryTab;

  /// No description provided for @profileTab.
  ///
  /// In en, this message translates to:
  /// **'PROFILE'**
  String get profileTab;

  /// No description provided for @codexAiEnabled.
  ///
  /// In en, this message translates to:
  /// **'CODEX AI ENABLED'**
  String get codexAiEnabled;

  /// No description provided for @aiRequirementTitle.
  ///
  /// In en, this message translates to:
  /// **'💡 System Requirements'**
  String get aiRequirementTitle;

  /// No description provided for @aiRequirementBody.
  ///
  /// In en, this message translates to:
  /// **'Codex AI is a high-performance intelligence that allows real-time interaction with story characters. For the best experience, we recommend following specs:'**
  String get aiRequirementBody;

  /// No description provided for @aiWarningRisk.
  ///
  /// In en, this message translates to:
  /// **'⚠️ Warning: Devices below requirements may experience lag or unexpected crashes.'**
  String get aiWarningRisk;

  /// No description provided for @aiMinRam.
  ///
  /// In en, this message translates to:
  /// **'• Minimum 4GB RAM (6GB+ recommended)'**
  String get aiMinRam;

  /// No description provided for @aiGpuRequired.
  ///
  /// In en, this message translates to:
  /// **'• GPU with OpenCL support'**
  String get aiGpuRequired;

  /// No description provided for @startAiChat.
  ///
  /// In en, this message translates to:
  /// **'Start AI Chat'**
  String get startAiChat;

  /// No description provided for @writersOfWeek.
  ///
  /// In en, this message translates to:
  /// **'WRITERS OF THE WEEK'**
  String get writersOfWeek;

  /// No description provided for @mostActive.
  ///
  /// In en, this message translates to:
  /// **'MOST ACTIVE'**
  String get mostActive;

  /// No description provided for @continueReading.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE READING'**
  String get continueReading;

  /// No description provided for @whereYouLeftOff.
  ///
  /// In en, this message translates to:
  /// **'Where You Left Off'**
  String get whereYouLeftOff;

  /// No description provided for @noStories.
  ///
  /// In en, this message translates to:
  /// **'No stories yet.'**
  String get noStories;

  /// No description provided for @writersFlow.
  ///
  /// In en, this message translates to:
  /// **'Writers\' Flow'**
  String get writersFlow;

  /// No description provided for @storyDownloading.
  ///
  /// In en, this message translates to:
  /// **'Story Downloading...'**
  String get storyDownloading;

  /// No description provided for @downloadComplete.
  ///
  /// In en, this message translates to:
  /// **'Download Complete!'**
  String get downloadComplete;

  /// No description provided for @deleteConfirmationTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete?'**
  String get deleteConfirmationTitle;

  /// No description provided for @deleteConfirmationBody.
  ///
  /// In en, this message translates to:
  /// **'This story will be deleted from your device.'**
  String get deleteConfirmationBody;

  /// No description provided for @downloadsDeleted.
  ///
  /// In en, this message translates to:
  /// **'Downloads Deleted.'**
  String get downloadsDeleted;

  /// No description provided for @addedToLibrary.
  ///
  /// In en, this message translates to:
  /// **'Added to Library!'**
  String get addedToLibrary;

  /// No description provided for @removedFromLibrary.
  ///
  /// In en, this message translates to:
  /// **'Removed from Library.'**
  String get removedFromLibrary;

  /// No description provided for @offlineWarning.
  ///
  /// In en, this message translates to:
  /// **'No internet and story not downloaded.'**
  String get offlineWarning;

  /// No description provided for @offlineSelectChapter.
  ///
  /// In en, this message translates to:
  /// **'Offline Mode: Please select a chapter.'**
  String get offlineSelectChapter;

  /// No description provided for @noChapters.
  ///
  /// In en, this message translates to:
  /// **'No chapters yet.'**
  String get noChapters;

  /// No description provided for @chapter.
  ///
  /// In en, this message translates to:
  /// **'Chapter'**
  String get chapter;

  /// No description provided for @chapters.
  ///
  /// In en, this message translates to:
  /// **'Chapters'**
  String get chapters;

  /// No description provided for @chapterNotDownloaded.
  ///
  /// In en, this message translates to:
  /// **'This chapter is not downloaded!'**
  String get chapterNotDownloaded;

  /// No description provided for @lockedChapter.
  ///
  /// In en, this message translates to:
  /// **'Locked Chapter'**
  String get lockedChapter;

  /// No description provided for @lockedContentWarning.
  ///
  /// In en, this message translates to:
  /// **'This is a Codex Original content. You must unlock to read.'**
  String get lockedContentWarning;

  /// No description provided for @unlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get unlock;

  /// No description provided for @unlockCost.
  ///
  /// In en, this message translates to:
  /// **'Cost: 5 Coins'**
  String get unlockCost;

  /// No description provided for @chapterUnlockedEnjoy.
  ///
  /// In en, this message translates to:
  /// **'Chapter Unlocked! Enjoy.'**
  String get chapterUnlockedEnjoy;

  /// No description provided for @insufficientCoins.
  ///
  /// In en, this message translates to:
  /// **'Insufficient Coins'**
  String get insufficientCoins;

  /// No description provided for @insufficientCoinsBody.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have enough balance. Go to store?'**
  String get insufficientCoinsBody;

  /// No description provided for @goToStore.
  ///
  /// In en, this message translates to:
  /// **'Go to Store'**
  String get goToStore;

  /// No description provided for @tipSent.
  ///
  /// In en, this message translates to:
  /// **'Tip Sent!'**
  String get tipSent;

  /// No description provided for @supportAuthor.
  ///
  /// In en, this message translates to:
  /// **'Support Author'**
  String get supportAuthor;

  /// No description provided for @supportAuthorBody.
  ///
  /// In en, this message translates to:
  /// **'If you liked this story, you can send Coins to support the author.'**
  String get supportAuthorBody;

  /// No description provided for @likes.
  ///
  /// In en, this message translates to:
  /// **'Likes'**
  String get likes;

  /// No description provided for @comments.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get comments;

  /// No description provided for @views.
  ///
  /// In en, this message translates to:
  /// **'views'**
  String get views;

  /// No description provided for @readingTime.
  ///
  /// In en, this message translates to:
  /// **'min read'**
  String get readingTime;

  /// No description provided for @offlineMode.
  ///
  /// In en, this message translates to:
  /// **'Offline Mode'**
  String get offlineMode;

  /// No description provided for @storyDownloadedOfflineMsg.
  ///
  /// In en, this message translates to:
  /// **'This story is downloaded. You can start reading.'**
  String get storyDownloadedOfflineMsg;

  /// No description provided for @deleteOfflineData.
  ///
  /// In en, this message translates to:
  /// **'Delete Story (Offline Data)'**
  String get deleteOfflineData;

  /// No description provided for @noInternetOrStoryNotFound.
  ///
  /// In en, this message translates to:
  /// **'No internet or story not found.'**
  String get noInternetOrStoryNotFound;

  /// No description provided for @author.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get author;

  /// No description provided for @noSummary.
  ///
  /// In en, this message translates to:
  /// **'No summary.'**
  String get noSummary;

  /// No description provided for @summary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get summary;

  /// No description provided for @characters.
  ///
  /// In en, this message translates to:
  /// **'Heroes'**
  String get characters;

  /// No description provided for @adultWarning.
  ///
  /// In en, this message translates to:
  /// **'ADULT (18+)'**
  String get adultWarning;

  /// No description provided for @general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get general;

  /// No description provided for @copyrightUnknown.
  ///
  /// In en, this message translates to:
  /// **'Copyright Unknown'**
  String get copyrightUnknown;

  /// No description provided for @startReading.
  ///
  /// In en, this message translates to:
  /// **'Start Reading'**
  String get startReading;

  /// No description provided for @youMayAlsoLike.
  ///
  /// In en, this message translates to:
  /// **'You May Also Like'**
  String get youMayAlsoLike;

  /// No description provided for @cost5Coins.
  ///
  /// In en, this message translates to:
  /// **'Cost: 5 Coins'**
  String get cost5Coins;

  /// No description provided for @chapterUnlockedMsg.
  ///
  /// In en, this message translates to:
  /// **'Chapter Unlocked! Enjoy.'**
  String get chapterUnlockedMsg;

  /// No description provided for @tipSentMsg.
  ///
  /// In en, this message translates to:
  /// **'Tip Sent!'**
  String get tipSentMsg;

  /// No description provided for @downloadCompleteMsg.
  ///
  /// In en, this message translates to:
  /// **'Download Complete!'**
  String get downloadCompleteMsg;

  /// No description provided for @insufficientBalance.
  ///
  /// In en, this message translates to:
  /// **'INSUFFICIENT BALANCE'**
  String get insufficientBalance;

  /// No description provided for @tipSentSuccess.
  ///
  /// In en, this message translates to:
  /// **'TIP SENT! 🎉'**
  String get tipSentSuccess;

  /// No description provided for @chapterLockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Chapter Locked'**
  String get chapterLockedTitle;

  /// No description provided for @chapterLockedDesc.
  ///
  /// In en, this message translates to:
  /// **'You must unlock this Codex Original chapter to read.'**
  String get chapterLockedDesc;

  /// No description provided for @unlockWith5Coins.
  ///
  /// In en, this message translates to:
  /// **'Unlock with 5 Coins'**
  String get unlockWith5Coins;

  /// No description provided for @addInlineComment.
  ///
  /// In en, this message translates to:
  /// **'Add Inline Comment'**
  String get addInlineComment;

  /// No description provided for @commentedText.
  ///
  /// In en, this message translates to:
  /// **'Commented Text:'**
  String get commentedText;

  /// No description provided for @yourComment.
  ///
  /// In en, this message translates to:
  /// **'Your Comment:'**
  String get yourComment;

  /// No description provided for @writeYourOpinion.
  ///
  /// In en, this message translates to:
  /// **'Write your opinion...'**
  String get writeYourOpinion;

  /// No description provided for @saveComment.
  ///
  /// In en, this message translates to:
  /// **'Save Comment'**
  String get saveComment;

  /// No description provided for @inlineCommentSaved.
  ///
  /// In en, this message translates to:
  /// **'Inline comment saved!'**
  String get inlineCommentSaved;

  /// No description provided for @chapterComments.
  ///
  /// In en, this message translates to:
  /// **'Chapter Comments'**
  String get chapterComments;

  /// No description provided for @inlineComments.
  ///
  /// In en, this message translates to:
  /// **'Inline Comments'**
  String get inlineComments;

  /// No description provided for @beFirstToComment.
  ///
  /// In en, this message translates to:
  /// **'Be the first to comment!'**
  String get beFirstToComment;

  /// No description provided for @noInlineComments.
  ///
  /// In en, this message translates to:
  /// **'No inline comments yet. Select text to add one!'**
  String get noInlineComments;

  /// No description provided for @writeChapterComment.
  ///
  /// In en, this message translates to:
  /// **'Write your comment...'**
  String get writeChapterComment;

  /// No description provided for @commentSent.
  ///
  /// In en, this message translates to:
  /// **'Comment sent!'**
  String get commentSent;

  /// No description provided for @appearanceSettings.
  ///
  /// In en, this message translates to:
  /// **'Appearance Settings'**
  String get appearanceSettings;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @dayTheme.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get dayTheme;

  /// No description provided for @sepiaTheme.
  ///
  /// In en, this message translates to:
  /// **'Sepia'**
  String get sepiaTheme;

  /// No description provided for @nightTheme.
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get nightTheme;

  /// No description provided for @fontSize.
  ///
  /// In en, this message translates to:
  /// **'Font Size'**
  String get fontSize;

  /// No description provided for @fontType.
  ///
  /// In en, this message translates to:
  /// **'Font Type'**
  String get fontType;

  /// No description provided for @defaultFont.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get defaultFont;

  /// No description provided for @serifFont.
  ///
  /// In en, this message translates to:
  /// **'Serif'**
  String get serifFont;

  /// No description provided for @monospaceFont.
  ///
  /// In en, this message translates to:
  /// **'Monospace'**
  String get monospaceFont;

  /// No description provided for @supportWriterTitle.
  ///
  /// In en, this message translates to:
  /// **'SUPPORT WRITER 🎁'**
  String get supportWriterTitle;

  /// No description provided for @supportWriterDesc.
  ///
  /// In en, this message translates to:
  /// **'Send coins to thank the author.'**
  String get supportWriterDesc;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'EDIT PROFILE'**
  String get editProfile;

  /// No description provided for @setProfilePic.
  ///
  /// In en, this message translates to:
  /// **'Set Profile Picture'**
  String get setProfilePic;

  /// No description provided for @setCoverPic.
  ///
  /// In en, this message translates to:
  /// **'Set Cover Picture'**
  String get setCoverPic;

  /// No description provided for @usernameError.
  ///
  /// In en, this message translates to:
  /// **'Username must be at least 4 characters and no spaces.'**
  String get usernameError;

  /// No description provided for @basicInfo.
  ///
  /// In en, this message translates to:
  /// **'BASIC INFO'**
  String get basicInfo;

  /// No description provided for @displayName.
  ///
  /// In en, this message translates to:
  /// **'DISPLAY NAME'**
  String get displayName;

  /// No description provided for @usernameLabel.
  ///
  /// In en, this message translates to:
  /// **'USERNAME'**
  String get usernameLabel;

  /// No description provided for @bioLabel.
  ///
  /// In en, this message translates to:
  /// **'BIO'**
  String get bioLabel;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'DETAILS'**
  String get details;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'LOCATION'**
  String get location;

  /// No description provided for @birthDateLabel.
  ///
  /// In en, this message translates to:
  /// **'BIRTH DATE (DD-MM-YYYY)'**
  String get birthDateLabel;

  /// No description provided for @writingStyle.
  ///
  /// In en, this message translates to:
  /// **'Writing Style'**
  String get writingStyle;

  /// No description provided for @website.
  ///
  /// In en, this message translates to:
  /// **'WEBSITE'**
  String get website;

  /// No description provided for @favGenre.
  ///
  /// In en, this message translates to:
  /// **'Favorite Genre'**
  String get favGenre;

  /// No description provided for @updateFullStory.
  ///
  /// In en, this message translates to:
  /// **'Update Full Story'**
  String get updateFullStory;

  /// No description provided for @updated.
  ///
  /// In en, this message translates to:
  /// **'Updated!'**
  String get updated;

  /// No description provided for @writerWallet.
  ///
  /// In en, this message translates to:
  /// **'Writer Wallet 💰'**
  String get writerWallet;

  /// No description provided for @pleaseLogin.
  ///
  /// In en, this message translates to:
  /// **'Please login.'**
  String get pleaseLogin;

  /// No description provided for @walletNotFound.
  ///
  /// In en, this message translates to:
  /// **'Wallet data not found.'**
  String get walletNotFound;

  /// No description provided for @activateWallet.
  ///
  /// In en, this message translates to:
  /// **'Activate Wallet'**
  String get activateWallet;

  /// No description provided for @totalEarnings.
  ///
  /// In en, this message translates to:
  /// **'Total Earnings'**
  String get totalEarnings;

  /// No description provided for @earned.
  ///
  /// In en, this message translates to:
  /// **'Earned'**
  String get earned;

  /// No description provided for @commission.
  ///
  /// In en, this message translates to:
  /// **'Commission'**
  String get commission;

  /// No description provided for @net.
  ///
  /// In en, this message translates to:
  /// **'net'**
  String get net;

  /// No description provided for @withdrawMoney.
  ///
  /// In en, this message translates to:
  /// **'Withdraw Money'**
  String get withdrawMoney;

  /// No description provided for @lastTransactions.
  ///
  /// In en, this message translates to:
  /// **'Last Transactions'**
  String get lastTransactions;

  /// No description provided for @noTransactions.
  ///
  /// In en, this message translates to:
  /// **'No transactions yet.'**
  String get noTransactions;

  /// No description provided for @boughtChapter.
  ///
  /// In en, this message translates to:
  /// **'bought a chapter'**
  String get boughtChapter;

  /// No description provided for @withdrawalRequest.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal Request'**
  String get withdrawalRequest;

  /// No description provided for @withdrawableAmount.
  ///
  /// In en, this message translates to:
  /// **'Withdrawable: {amount} ₺'**
  String withdrawableAmount(double amount);

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @iban.
  ///
  /// In en, this message translates to:
  /// **'IBAN'**
  String get iban;

  /// No description provided for @amountTL.
  ///
  /// In en, this message translates to:
  /// **'Amount (TL)'**
  String get amountTL;

  /// No description provided for @submitRequest.
  ///
  /// In en, this message translates to:
  /// **'Submit Request'**
  String get submitRequest;

  /// No description provided for @requestReceived.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal request received!'**
  String get requestReceived;

  /// No description provided for @newFollower.
  ///
  /// In en, this message translates to:
  /// **'New Follower 🎉'**
  String get newFollower;

  /// No description provided for @startedFollowingYou.
  ///
  /// In en, this message translates to:
  /// **'started following you!'**
  String get startedFollowingYou;

  /// No description provided for @unfollow.
  ///
  /// In en, this message translates to:
  /// **'UNFOLLOW'**
  String get unfollow;

  /// No description provided for @follow.
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get follow;

  /// No description provided for @weeklyRank.
  ///
  /// In en, this message translates to:
  /// **'WEEKLY RANK'**
  String get weeklyRank;

  /// No description provided for @youAreRanked.
  ///
  /// In en, this message translates to:
  /// **'YOU ARE RANKED #{rank}'**
  String youAreRanked(int rank);

  /// No description provided for @readingStats.
  ///
  /// In en, this message translates to:
  /// **'READING STATS'**
  String get readingStats;

  /// No description provided for @words.
  ///
  /// In en, this message translates to:
  /// **'WORDS'**
  String get words;

  /// No description provided for @books.
  ///
  /// In en, this message translates to:
  /// **'BOOKS'**
  String get books;

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'POINTS'**
  String get points;

  /// No description provided for @streak.
  ///
  /// In en, this message translates to:
  /// **'STREAK'**
  String get streak;

  /// No description provided for @badgeCollection.
  ///
  /// In en, this message translates to:
  /// **'BADGE COLLECTION'**
  String get badgeCollection;

  /// No description provided for @favGenres.
  ///
  /// In en, this message translates to:
  /// **'FAVORITE GENRES'**
  String get favGenres;

  /// No description provided for @viewTable.
  ///
  /// In en, this message translates to:
  /// **'VIEW TABLE'**
  String get viewTable;

  /// No description provided for @stories.
  ///
  /// In en, this message translates to:
  /// **'STORIES'**
  String get stories;

  /// No description provided for @boards.
  ///
  /// In en, this message translates to:
  /// **'BOARDS'**
  String get boards;

  /// No description provided for @achievements.
  ///
  /// In en, this message translates to:
  /// **'ACHIEVEMENTS'**
  String get achievements;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'ABOUT'**
  String get about;

  /// No description provided for @addNewPhoto.
  ///
  /// In en, this message translates to:
  /// **'ADD NEW PHOTO'**
  String get addNewPhoto;

  /// No description provided for @uploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading...'**
  String get uploading;

  /// No description provided for @boardEmpty.
  ///
  /// In en, this message translates to:
  /// **'BOARD EMPTY'**
  String get boardEmpty;

  /// No description provided for @sharePhoto.
  ///
  /// In en, this message translates to:
  /// **'SHARE PHOTO'**
  String get sharePhoto;

  /// No description provided for @writeDescription.
  ///
  /// In en, this message translates to:
  /// **'Write description...'**
  String get writeDescription;

  /// No description provided for @fastUploadStarted.
  ///
  /// In en, this message translates to:
  /// **'Fast upload started...'**
  String get fastUploadStarted;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'SUCCESS!'**
  String get success;

  /// No description provided for @deletePhotoWarning.
  ///
  /// In en, this message translates to:
  /// **'This photo will be permanently deleted from your board.'**
  String get deletePhotoWarning;

  /// No description provided for @photoDeleted.
  ///
  /// In en, this message translates to:
  /// **'Photo deleted.'**
  String get photoDeleted;

  /// No description provided for @wordHunter.
  ///
  /// In en, this message translates to:
  /// **'WORD HUNTER'**
  String get wordHunter;

  /// No description provided for @chapterBeast.
  ///
  /// In en, this message translates to:
  /// **'CHAPTER BEAST'**
  String get chapterBeast;

  /// No description provided for @masterWriter.
  ///
  /// In en, this message translates to:
  /// **'MASTER WRITER'**
  String get masterWriter;

  /// No description provided for @wordWizard.
  ///
  /// In en, this message translates to:
  /// **'WORD WIZARD'**
  String get wordWizard;

  /// No description provided for @commentator.
  ///
  /// In en, this message translates to:
  /// **'COMMENTATOR'**
  String get commentator;

  /// No description provided for @critic.
  ///
  /// In en, this message translates to:
  /// **'CRITIC'**
  String get critic;

  /// No description provided for @phenomenon.
  ///
  /// In en, this message translates to:
  /// **'PHENOMENON'**
  String get phenomenon;

  /// No description provided for @explorer.
  ///
  /// In en, this message translates to:
  /// **'EXPLORER'**
  String get explorer;

  /// No description provided for @streakCatcher.
  ///
  /// In en, this message translates to:
  /// **'STREAK CATCHER'**
  String get streakCatcher;

  /// No description provided for @librarian.
  ///
  /// In en, this message translates to:
  /// **'LIBRARIAN'**
  String get librarian;

  /// No description provided for @noStoriesInCat.
  ///
  /// In en, this message translates to:
  /// **'No stories in \'{category}\'.'**
  String noStoriesInCat(String category);

  /// No description provided for @messages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get messages;

  /// No description provided for @noMessagesYet.
  ///
  /// In en, this message translates to:
  /// **'No messages yet.'**
  String get noMessagesYet;

  /// No description provided for @searchUser.
  ///
  /// In en, this message translates to:
  /// **'Search user...'**
  String get searchUser;

  /// No description provided for @userNotFound.
  ///
  /// In en, this message translates to:
  /// **'User not found'**
  String get userNotFound;

  /// No description provided for @noChatHistory.
  ///
  /// In en, this message translates to:
  /// **'No history. Say hello! 👋'**
  String get noChatHistory;

  /// No description provided for @photoMessage.
  ///
  /// In en, this message translates to:
  /// **'📷 Photo'**
  String get photoMessage;

  /// No description provided for @writeMessage.
  ///
  /// In en, this message translates to:
  /// **'Write message...'**
  String get writeMessage;

  /// No description provided for @rooms.
  ///
  /// In en, this message translates to:
  /// **'Rooms'**
  String get rooms;

  /// No description provided for @pinnedMessages.
  ///
  /// In en, this message translates to:
  /// **'Pinned Messages'**
  String get pinnedMessages;

  /// No description provided for @slowModeHint.
  ///
  /// In en, this message translates to:
  /// **'Slow mode active ({count}s)'**
  String slowModeHint(int count);

  /// No description provided for @messageInRoomHint.
  ///
  /// In en, this message translates to:
  /// **'Message in {roomName}...'**
  String messageInRoomHint(String roomName);

  /// No description provided for @searchMessagesHint.
  ///
  /// In en, this message translates to:
  /// **'Search in messages...'**
  String get searchMessagesHint;

  /// No description provided for @channelType.
  ///
  /// In en, this message translates to:
  /// **'Channel Type'**
  String get channelType;

  /// No description provided for @generalChannel.
  ///
  /// In en, this message translates to:
  /// **'General (Everyone can post)'**
  String get generalChannel;

  /// No description provided for @announcementChannel.
  ///
  /// In en, this message translates to:
  /// **'Announcement Channel'**
  String get announcementChannel;

  /// No description provided for @onlyAdminsCanPost.
  ///
  /// In en, this message translates to:
  /// **'Only admins can post.'**
  String get onlyAdminsCanPost;

  /// No description provided for @channelName.
  ///
  /// In en, this message translates to:
  /// **'Channel Name'**
  String get channelName;

  /// No description provided for @readingBuddy.
  ///
  /// In en, this message translates to:
  /// **'Reading Buddy'**
  String get readingBuddy;

  /// No description provided for @matchModeClosed.
  ///
  /// In en, this message translates to:
  /// **'Match Mode Closed'**
  String get matchModeClosed;

  /// No description provided for @matchModeDesc.
  ///
  /// In en, this message translates to:
  /// **'Enable match system to meet people reading same books as you.\n\nYour photos and interests will act as your card.'**
  String get matchModeDesc;

  /// No description provided for @startMatching.
  ///
  /// In en, this message translates to:
  /// **'Start Matching'**
  String get startMatching;

  /// No description provided for @whoAreYouLookingFor.
  ///
  /// In en, this message translates to:
  /// **'Who are you looking for?'**
  String get whoAreYouLookingFor;

  /// No description provided for @everyone.
  ///
  /// In en, this message translates to:
  /// **'Everyone'**
  String get everyone;

  /// No description provided for @matchFound.
  ///
  /// In en, this message translates to:
  /// **'🔥 MATCH FOUND!'**
  String get matchFound;

  /// No description provided for @matchedWith.
  ///
  /// In en, this message translates to:
  /// **'You matched with {name}!'**
  String matchedWith(String name);

  /// No description provided for @startChattingDesc.
  ///
  /// In en, this message translates to:
  /// **'You can start chatting in Messages screen.'**
  String get startChattingDesc;

  /// No description provided for @keepSwiping.
  ///
  /// In en, this message translates to:
  /// **'Keep Swiping'**
  String get keepSwiping;

  /// No description provided for @writeMessageBtn.
  ///
  /// In en, this message translates to:
  /// **'Write Message'**
  String get writeMessageBtn;

  /// No description provided for @noOneLeft.
  ///
  /// In en, this message translates to:
  /// **'No matches left for now.'**
  String get noOneLeft;

  /// No description provided for @noOneInCat.
  ///
  /// In en, this message translates to:
  /// **'No one found in {category}.'**
  String noOneInCat(String category);

  /// No description provided for @resetHistoryRetry.
  ///
  /// In en, this message translates to:
  /// **'Reset History & Retry'**
  String get resetHistoryRetry;

  /// No description provided for @sameBookReason.
  ///
  /// In en, this message translates to:
  /// **'Reading Same Book 📖'**
  String get sameBookReason;

  /// No description provided for @commonInterestsReason.
  ///
  /// In en, this message translates to:
  /// **'Common Interests 🎭'**
  String get commonInterestsReason;

  /// No description provided for @discoverNewReason.
  ///
  /// In en, this message translates to:
  /// **'Discover Someone New 👋'**
  String get discoverNewReason;

  /// No description provided for @myLibrary.
  ///
  /// In en, this message translates to:
  /// **'MY LIBRARY'**
  String get myLibrary;

  /// No description provided for @downloads.
  ///
  /// In en, this message translates to:
  /// **'DOWNLOADS'**
  String get downloads;

  /// No description provided for @libraryEmpty.
  ///
  /// In en, this message translates to:
  /// **'Library is empty.\nAdd stories from Explore!'**
  String get libraryEmpty;

  /// No description provided for @downloadsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No downloads.\nYou can download from story details.'**
  String get downloadsEmpty;

  /// No description provided for @deletingAllNotifications.
  ///
  /// In en, this message translates to:
  /// **'Deleting all notifications...'**
  String get deletingAllNotifications;

  /// No description provided for @noNotificationsToDelete.
  ///
  /// In en, this message translates to:
  /// **'No notifications to delete.'**
  String get noNotificationsToDelete;

  /// No description provided for @notificationsDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'{count} notifications deleted.'**
  String notificationsDeletedSuccess(int count);

  /// No description provided for @deleteError.
  ///
  /// In en, this message translates to:
  /// **'Error deleting: {error}'**
  String deleteError(String error);

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @deleteAllConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete All'**
  String get deleteAllConfirm;

  /// No description provided for @deleteAllWarning.
  ///
  /// In en, this message translates to:
  /// **'All notifications will be deleted. Are you sure?'**
  String get deleteAllWarning;

  /// No description provided for @profileInfoMissing.
  ///
  /// In en, this message translates to:
  /// **'Profile info missing. Notification registration error.'**
  String get profileInfoMissing;

  /// No description provided for @noNotifications.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet.'**
  String get noNotifications;

  /// No description provided for @newChapterPrefix.
  ///
  /// In en, this message translates to:
  /// **'New Chapter: '**
  String get newChapterPrefix;

  /// No description provided for @newInlineCommentTitle.
  ///
  /// In en, this message translates to:
  /// **'New Inline Comment 💬'**
  String get newInlineCommentTitle;

  /// No description provided for @commentedOnSelection.
  ///
  /// In en, this message translates to:
  /// **'{name} commented on your selection.'**
  String commentedOnSelection(String name);

  /// No description provided for @deleteAccountWarning.
  ///
  /// In en, this message translates to:
  /// **'If you login within 30 days, you can restore your account.\nAfter 30 days, all data will be PERMANENTLY DELETED.'**
  String get deleteAccountWarning;

  /// No description provided for @continueBtn.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE'**
  String get continueBtn;

  /// No description provided for @securityCheck.
  ///
  /// In en, this message translates to:
  /// **'SECURITY CHECK'**
  String get securityCheck;

  /// No description provided for @enterPasswordConfirm.
  ///
  /// In en, this message translates to:
  /// **'Please enter password to confirm.'**
  String get enterPasswordConfirm;

  /// No description provided for @verificationRequest.
  ///
  /// In en, this message translates to:
  /// **'VERIFICATION REQUEST'**
  String get verificationRequest;

  /// No description provided for @verificationRequestDesc.
  ///
  /// In en, this message translates to:
  /// **'Do you confirm your account is original and notable?\n\nA request will be created in Admin Panel.'**
  String get verificationRequestDesc;

  /// No description provided for @submitApplication.
  ///
  /// In en, this message translates to:
  /// **'SUBMIT APPLICATION'**
  String get submitApplication;

  /// No description provided for @applicationSent.
  ///
  /// In en, this message translates to:
  /// **'Application sent successfully!'**
  String get applicationSent;

  /// No description provided for @verifiedAccount.
  ///
  /// In en, this message translates to:
  /// **'VERIFIED ACCOUNT'**
  String get verifiedAccount;

  /// No description provided for @applicationUnderReview.
  ///
  /// In en, this message translates to:
  /// **'APPLICATION UNDER REVIEW'**
  String get applicationUnderReview;

  /// No description provided for @requestVerification.
  ///
  /// In en, this message translates to:
  /// **'REQUEST VERIFICATION'**
  String get requestVerification;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'ACCOUNT'**
  String get account;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'LOGOUT'**
  String get logout;

  /// No description provided for @codexStore.
  ///
  /// In en, this message translates to:
  /// **'Codex Store 💎'**
  String get codexStore;

  /// No description provided for @webPaymentNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Web Payment Not Supported'**
  String get webPaymentNotSupported;

  /// No description provided for @useMobileForCoins.
  ///
  /// In en, this message translates to:
  /// **'Please use our mobile app to buy coins or watch ads.'**
  String get useMobileForCoins;

  /// No description provided for @paymentFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment failed.'**
  String get paymentFailed;

  /// No description provided for @coinsLoadedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Success! {amount} Coins loaded.'**
  String coinsLoadedSuccess(int amount);

  /// No description provided for @freeCoin.
  ///
  /// In en, this message translates to:
  /// **'Free Coin'**
  String get freeCoin;

  /// No description provided for @watchAdEarnCoin.
  ///
  /// In en, this message translates to:
  /// **'Watch Ad, Earn 1 Coin!'**
  String get watchAdEarnCoin;

  /// No description provided for @watch.
  ///
  /// In en, this message translates to:
  /// **'WATCH'**
  String get watch;

  /// No description provided for @googlePlayPackages.
  ///
  /// In en, this message translates to:
  /// **'Google Play Packages'**
  String get googlePlayPackages;

  /// No description provided for @appStorePackages.
  ///
  /// In en, this message translates to:
  /// **'App Store Packages'**
  String get appStorePackages;

  /// No description provided for @productNotFound.
  ///
  /// In en, this message translates to:
  /// **'Product not found.'**
  String get productNotFound;

  /// No description provided for @storeConnectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Store connection failed.'**
  String get storeConnectionFailed;

  /// No description provided for @leaderboard.
  ///
  /// In en, this message translates to:
  /// **'Leaderboard 🏆'**
  String get leaderboard;

  /// No description provided for @metricWord.
  ///
  /// In en, this message translates to:
  /// **'Word'**
  String get metricWord;

  /// No description provided for @metricRating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get metricRating;

  /// No description provided for @metricFollower.
  ///
  /// In en, this message translates to:
  /// **'Follower'**
  String get metricFollower;

  /// No description provided for @shareImageText.
  ///
  /// In en, this message translates to:
  /// **'Check this out on Codex app: {url}'**
  String shareImageText(String url);

  /// No description provided for @ended.
  ///
  /// In en, this message translates to:
  /// **'ENDED'**
  String get ended;

  /// No description provided for @continueReadingBtn.
  ///
  /// In en, this message translates to:
  /// **'Continue Reading'**
  String get continueReadingBtn;

  /// No description provided for @newMatchGreeting.
  ///
  /// In en, this message translates to:
  /// **'It\'s a Match! Say Hello 👋'**
  String get newMatchGreeting;

  /// No description provided for @ongoing.
  ///
  /// In en, this message translates to:
  /// **'Ongoing'**
  String get ongoing;

  /// No description provided for @newStory.
  ///
  /// In en, this message translates to:
  /// **'New Story'**
  String get newStory;

  /// No description provided for @categorySelectLabel.
  ///
  /// In en, this message translates to:
  /// **'Category Selection'**
  String get categorySelectLabel;

  /// No description provided for @youngAdult.
  ///
  /// In en, this message translates to:
  /// **'Young Adult'**
  String get youngAdult;

  /// No description provided for @newAdult.
  ///
  /// In en, this message translates to:
  /// **'New Adult'**
  String get newAdult;

  /// No description provided for @adult.
  ///
  /// In en, this message translates to:
  /// **'Adult'**
  String get adult;

  /// No description provided for @createStoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Story'**
  String get createStoryTitle;

  /// No description provided for @createButton.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get createButton;

  /// No description provided for @coverSelect.
  ///
  /// In en, this message translates to:
  /// **'Select Cover'**
  String get coverSelect;

  /// No description provided for @pickCategory.
  ///
  /// In en, this message translates to:
  /// **'Pick Category'**
  String get pickCategory;

  /// No description provided for @addCharacterLabel.
  ///
  /// In en, this message translates to:
  /// **'Add Character'**
  String get addCharacterLabel;

  /// No description provided for @targetAudienceLabel.
  ///
  /// In en, this message translates to:
  /// **'Target Audience'**
  String get targetAudienceLabel;

  /// No description provided for @descriptionIntroLabel.
  ///
  /// In en, this message translates to:
  /// **'Intro / Description'**
  String get descriptionIntroLabel;

  /// No description provided for @aiIntroButton.
  ///
  /// In en, this message translates to:
  /// **'Write Intro with AI'**
  String get aiIntroButton;

  /// No description provided for @introHint.
  ///
  /// In en, this message translates to:
  /// **'Introduce your story briefly...'**
  String get introHint;

  /// No description provided for @addTagLabel.
  ///
  /// In en, this message translates to:
  /// **'Add Tag'**
  String get addTagLabel;

  /// No description provided for @copyrightsLabel.
  ///
  /// In en, this message translates to:
  /// **'Copyrights'**
  String get copyrightsLabel;

  /// No description provided for @copyrightTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Copyright Type'**
  String get copyrightTypeLabel;

  /// No description provided for @copyrightAcceptLabel.
  ///
  /// In en, this message translates to:
  /// **'I accept copyrights and rules.'**
  String get copyrightAcceptLabel;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search book, topic or tag...'**
  String get searchHint;

  /// No description provided for @categorySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search in {categoryName}...'**
  String categorySearchHint(String categoryName);

  /// No description provided for @works.
  ///
  /// In en, this message translates to:
  /// **'Works'**
  String get works;

  /// No description provided for @woman.
  ///
  /// In en, this message translates to:
  /// **'Woman'**
  String get woman;

  /// No description provided for @man.
  ///
  /// In en, this message translates to:
  /// **'Man'**
  String get man;

  /// No description provided for @startChatting.
  ///
  /// In en, this message translates to:
  /// **'Start Chatting'**
  String get startChatting;

  /// No description provided for @matchScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Match Screen'**
  String get matchScreenTitle;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @noMatchesLeft.
  ///
  /// In en, this message translates to:
  /// **'No Matches Left'**
  String get noMatchesLeft;

  /// No description provided for @noMatchesFilter.
  ///
  /// In en, this message translates to:
  /// **'No matches in {gender}'**
  String noMatchesFilter(String gender);

  /// No description provided for @resetHistory.
  ///
  /// In en, this message translates to:
  /// **'Reset History'**
  String get resetHistory;

  /// No description provided for @notSpecified.
  ///
  /// In en, this message translates to:
  /// **'Not Specified'**
  String get notSpecified;

  /// No description provided for @catAction.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get catAction;

  /// No description provided for @catSciFi.
  ///
  /// In en, this message translates to:
  /// **'Sci-Fi'**
  String get catSciFi;

  /// No description provided for @catDystopia.
  ///
  /// In en, this message translates to:
  /// **'Dystopian'**
  String get catDystopia;

  /// No description provided for @catFantasy.
  ///
  /// In en, this message translates to:
  /// **'Fantasy'**
  String get catFantasy;

  /// No description provided for @catTeen.
  ///
  /// In en, this message translates to:
  /// **'Teen Fiction'**
  String get catTeen;

  /// No description provided for @catChickLit.
  ///
  /// In en, this message translates to:
  /// **'ChickLit'**
  String get catChickLit;

  /// No description provided for @catThriller.
  ///
  /// In en, this message translates to:
  /// **'Thriller'**
  String get catThriller;

  /// No description provided for @catMystery.
  ///
  /// In en, this message translates to:
  /// **'Mystery'**
  String get catMystery;

  /// No description provided for @catHorror.
  ///
  /// In en, this message translates to:
  /// **'Horror'**
  String get catHorror;

  /// No description provided for @catWerewolf.
  ///
  /// In en, this message translates to:
  /// **'Werewolf'**
  String get catWerewolf;

  /// No description provided for @catNonFiction.
  ///
  /// In en, this message translates to:
  /// **'Non-Fiction'**
  String get catNonFiction;

  /// No description provided for @catHumor.
  ///
  /// In en, this message translates to:
  /// **'Humor'**
  String get catHumor;

  /// No description provided for @catParanormal.
  ///
  /// In en, this message translates to:
  /// **'paranormal'**
  String get catParanormal;

  /// No description provided for @catRomance.
  ///
  /// In en, this message translates to:
  /// **'Romance'**
  String get catRomance;

  /// No description provided for @catSpiritual.
  ///
  /// In en, this message translates to:
  /// **'Spiritual'**
  String get catSpiritual;

  /// No description provided for @catPoetry.
  ///
  /// In en, this message translates to:
  /// **'Poetry'**
  String get catPoetry;

  /// No description provided for @catHistorical.
  ///
  /// In en, this message translates to:
  /// **'Historical Fiction'**
  String get catHistorical;

  /// No description provided for @catVampire.
  ///
  /// In en, this message translates to:
  /// **'Vampire'**
  String get catVampire;

  /// No description provided for @catLiterary.
  ///
  /// In en, this message translates to:
  /// **'Literary Fiction'**
  String get catLiterary;

  /// No description provided for @catFanfic.
  ///
  /// In en, this message translates to:
  /// **'Fanfic'**
  String get catFanfic;

  /// No description provided for @catDrama.
  ///
  /// In en, this message translates to:
  /// **'Drama'**
  String get catDrama;

  /// No description provided for @catFuturistic.
  ///
  /// In en, this message translates to:
  /// **'Futuristic'**
  String get catFuturistic;

  /// No description provided for @catClassics.
  ///
  /// In en, this message translates to:
  /// **'Classics'**
  String get catClassics;

  /// No description provided for @catBiography.
  ///
  /// In en, this message translates to:
  /// **'Biography'**
  String get catBiography;

  /// No description provided for @catPhilosophy.
  ///
  /// In en, this message translates to:
  /// **'Philosophy'**
  String get catPhilosophy;

  /// No description provided for @catNovella.
  ///
  /// In en, this message translates to:
  /// **'novella'**
  String get catNovella;

  /// No description provided for @cantStopReading.
  ///
  /// In en, this message translates to:
  /// **'Can\'t Stop Reading'**
  String get cantStopReading;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @explore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get explore;

  /// No description provided for @write.
  ///
  /// In en, this message translates to:
  /// **'Write'**
  String get write;

  /// No description provided for @library.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get library;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @writersOfTheWeek.
  ///
  /// In en, this message translates to:
  /// **'Writers of the Week'**
  String get writersOfTheWeek;

  /// No description provided for @downloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get downloaded;

  /// No description provided for @emptyLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library empty. Add new stories from Explore.'**
  String get emptyLibrary;

  /// No description provided for @emptyDownloads.
  ///
  /// In en, this message translates to:
  /// **'No stories downloaded yet.'**
  String get emptyDownloads;

  /// No description provided for @sendTip.
  ///
  /// In en, this message translates to:
  /// **'Send Tip'**
  String get sendTip;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @followers.
  ///
  /// In en, this message translates to:
  /// **'followers'**
  String get followers;

  /// No description provided for @following.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get following;

  /// No description provided for @readingLists.
  ///
  /// In en, this message translates to:
  /// **'COLLECTIONS'**
  String get readingLists;

  /// No description provided for @aboutMe.
  ///
  /// In en, this message translates to:
  /// **'About Me'**
  String get aboutMe;

  /// No description provided for @joined.
  ///
  /// In en, this message translates to:
  /// **'Joined'**
  String get joined;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'LOGOUT'**
  String get logOut;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @noWorksYet.
  ///
  /// In en, this message translates to:
  /// **'No works shared yet.'**
  String get noWorksYet;

  /// No description provided for @noReadingLists.
  ///
  /// In en, this message translates to:
  /// **'No reading lists created yet.'**
  String get noReadingLists;

  /// No description provided for @editProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfileTitle;

  /// No description provided for @changeProfilePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change Profile Photo'**
  String get changeProfilePhoto;

  /// No description provided for @changeCoverPhoto.
  ///
  /// In en, this message translates to:
  /// **'Change Cover Photo'**
  String get changeCoverPhoto;

  /// No description provided for @enterUsername.
  ///
  /// In en, this message translates to:
  /// **'Enter username'**
  String get enterUsername;

  /// No description provided for @bioHint.
  ///
  /// In en, this message translates to:
  /// **'Briefly describe yourself...'**
  String get bioHint;

  /// No description provided for @websiteHint.
  ///
  /// In en, this message translates to:
  /// **'Website or social media link'**
  String get websiteHint;

  /// No description provided for @locationHint.
  ///
  /// In en, this message translates to:
  /// **'City, Country'**
  String get locationHint;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully!'**
  String get profileUpdated;

  /// No description provided for @uploadingImage.
  ///
  /// In en, this message translates to:
  /// **'Uploading image...'**
  String get uploadingImage;

  /// No description provided for @imageUploadError.
  ///
  /// In en, this message translates to:
  /// **'Error uploading image.'**
  String get imageUploadError;

  /// No description provided for @enterValidUrl.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid URL.'**
  String get enterValidUrl;

  /// No description provided for @createdBoards.
  ///
  /// In en, this message translates to:
  /// **'Created Boards'**
  String get createdBoards;

  /// No description provided for @earnedBadges.
  ///
  /// In en, this message translates to:
  /// **'Earned Badges'**
  String get earnedBadges;

  /// No description provided for @totalPoints.
  ///
  /// In en, this message translates to:
  /// **'Total Points'**
  String get totalPoints;

  /// No description provided for @userBio.
  ///
  /// In en, this message translates to:
  /// **'User Bio'**
  String get userBio;

  /// No description provided for @noBadgesYet.
  ///
  /// In en, this message translates to:
  /// **'No badges earned yet.'**
  String get noBadgesYet;

  /// No description provided for @supportButton.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get supportButton;

  /// No description provided for @sendGift.
  ///
  /// In en, this message translates to:
  /// **'Send Gift'**
  String get sendGift;

  /// No description provided for @gift.
  ///
  /// In en, this message translates to:
  /// **'Gift'**
  String get gift;

  /// No description provided for @supportConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Support Writer'**
  String get supportConfirmTitle;

  /// No description provided for @supportConfirmMsg.
  ///
  /// In en, this message translates to:
  /// **'Would you like to send Coins to support this story?'**
  String get supportConfirmMsg;

  /// No description provided for @giftSentThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks for your support! 🎁'**
  String get giftSentThanks;

  /// No description provided for @onlineStatus.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get onlineStatus;

  /// No description provided for @offlineStatus.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offlineStatus;

  /// No description provided for @typingStatus.
  ///
  /// In en, this message translates to:
  /// **'Typing...'**
  String get typingStatus;

  /// No description provided for @lastSeen.
  ///
  /// In en, this message translates to:
  /// **'Last seen: {time}'**
  String lastSeen(String time);

  /// No description provided for @typeSomething.
  ///
  /// In en, this message translates to:
  /// **'Type something...'**
  String get typeSomething;

  /// No description provided for @deleteChatTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Chat'**
  String get deleteChatTitle;

  /// No description provided for @deleteChatConfirm.
  ///
  /// In en, this message translates to:
  /// **'This chat will be permanently deleted. Are you sure?'**
  String get deleteChatConfirm;

  /// No description provided for @blockUserTitle.
  ///
  /// In en, this message translates to:
  /// **'Block User'**
  String get blockUserTitle;

  /// No description provided for @blockUserConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to block this user?'**
  String get blockUserConfirm;

  /// No description provided for @muteNotifications.
  ///
  /// In en, this message translates to:
  /// **'Mute Notifications'**
  String get muteNotifications;

  /// No description provided for @unmuteNotifications.
  ///
  /// In en, this message translates to:
  /// **'Unmute Notifications'**
  String get unmuteNotifications;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @audioMessage.
  ///
  /// In en, this message translates to:
  /// **'Audio Message'**
  String get audioMessage;

  /// No description provided for @videoMessage.
  ///
  /// In en, this message translates to:
  /// **'video'**
  String get videoMessage;

  /// No description provided for @fileMessage.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get fileMessage;

  /// No description provided for @markAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get markAllRead;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clearAll;

  /// No description provided for @notificationSettings.
  ///
  /// In en, this message translates to:
  /// **'Notification Settings'**
  String get notificationSettings;

  /// No description provided for @newFollowerNotif.
  ///
  /// In en, this message translates to:
  /// **'{name} started following you.'**
  String newFollowerNotif(String name);

  /// No description provided for @likedStoryNotif.
  ///
  /// In en, this message translates to:
  /// **'{name} liked your story: {storyTitle}'**
  String likedStoryNotif(String name, String storyTitle);

  /// No description provided for @commentedNotif.
  ///
  /// In en, this message translates to:
  /// **'{name} commented on your story.'**
  String commentedNotif(String name);

  /// No description provided for @newChapterNotif.
  ///
  /// In en, this message translates to:
  /// **'New Chapter'**
  String newChapterNotif(String storyTitle);

  /// No description provided for @systemMessage.
  ///
  /// In en, this message translates to:
  /// **'System Message'**
  String get systemMessage;

  /// No description provided for @earlier.
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get earlier;

  /// No description provided for @newNotif.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newNotif;

  /// No description provided for @monthlyRank.
  ///
  /// In en, this message translates to:
  /// **'Monthly Rank'**
  String get monthlyRank;

  /// No description provided for @allTimeRank.
  ///
  /// In en, this message translates to:
  /// **'All Time'**
  String get allTimeRank;

  /// No description provided for @topWriters.
  ///
  /// In en, this message translates to:
  /// **'Top Writers'**
  String get topWriters;

  /// No description provided for @topReaders.
  ///
  /// In en, this message translates to:
  /// **'Top Readers'**
  String get topReaders;

  /// No description provided for @rankColumn.
  ///
  /// In en, this message translates to:
  /// **'Rank'**
  String get rankColumn;

  /// No description provided for @scoreColumn.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get scoreColumn;

  /// No description provided for @userColumn.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get userColumn;

  /// No description provided for @retention.
  ///
  /// In en, this message translates to:
  /// **'Retention'**
  String get retention;

  /// No description provided for @audience.
  ///
  /// In en, this message translates to:
  /// **'Audience'**
  String get audience;

  /// No description provided for @avgReadingTime.
  ///
  /// In en, this message translates to:
  /// **'Avg. Reading Time'**
  String get avgReadingTime;

  /// No description provided for @readerRetention.
  ///
  /// In en, this message translates to:
  /// **'Reader Retention'**
  String get readerRetention;

  /// No description provided for @ageGroups.
  ///
  /// In en, this message translates to:
  /// **'Age Groups'**
  String get ageGroups;

  /// No description provided for @dailyReadsTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Reads (Last 14 Days)'**
  String get dailyReadsTitle;

  /// No description provided for @noDailyData.
  ///
  /// In en, this message translates to:
  /// **'No daily data yet.'**
  String get noDailyData;

  /// No description provided for @dailyDataDesc.
  ///
  /// In en, this message translates to:
  /// **'You will see date-based graph here as reads start.'**
  String get dailyDataDesc;

  /// No description provided for @noReadingData.
  ///
  /// In en, this message translates to:
  /// **'No reading data yet.'**
  String get noReadingData;

  /// No description provided for @readingDataDesc.
  ///
  /// In en, this message translates to:
  /// **'Graph will appear as readers read chapters.'**
  String get readingDataDesc;

  /// No description provided for @realReadingStats.
  ///
  /// In en, this message translates to:
  /// **'Real reading stats by chapter'**
  String get realReadingStats;

  /// No description provided for @noAudienceData.
  ///
  /// In en, this message translates to:
  /// **'Not enough audience data.'**
  String get noAudienceData;

  /// No description provided for @audienceDataDesc.
  ///
  /// In en, this message translates to:
  /// **'Data will appear as audience grows.'**
  String get audienceDataDesc;

  /// No description provided for @writerSubscription.
  ///
  /// In en, this message translates to:
  /// **'Writer Subscription'**
  String get writerSubscription;

  /// No description provided for @subscribe.
  ///
  /// In en, this message translates to:
  /// **'SUBSCRIBE'**
  String get subscribe;

  /// No description provided for @subscribed.
  ///
  /// In en, this message translates to:
  /// **'Subscribed'**
  String get subscribed;

  /// No description provided for @subscriptionInfo.
  ///
  /// In en, this message translates to:
  /// **'Subscription: {amount} Coins / Month'**
  String subscriptionInfo(int amount);

  /// No description provided for @subscribeConfirm.
  ///
  /// In en, this message translates to:
  /// **'Do you want to subscribe?'**
  String get subscribeConfirm;

  /// No description provided for @subscribeDesc.
  ///
  /// In en, this message translates to:
  /// **'Support author {name} by subscribing monthly.\n\nCost: {amount} Coins'**
  String subscribeDesc(String name, int amount);

  /// No description provided for @insufficientCoinsSub.
  ///
  /// In en, this message translates to:
  /// **'Insufficient Balance. Go to store?'**
  String get insufficientCoinsSub;

  /// No description provided for @subscriptionSuccess.
  ///
  /// In en, this message translates to:
  /// **'Subscribed Successfully!'**
  String get subscriptionSuccess;

  /// No description provided for @subscriptionRevenue.
  ///
  /// In en, this message translates to:
  /// **'Benefiting from revenue advantage'**
  String get subscriptionRevenue;

  /// No description provided for @shareQuote.
  ///
  /// In en, this message translates to:
  /// **'Share Quote'**
  String get shareQuote;

  /// No description provided for @shareAsImage.
  ///
  /// In en, this message translates to:
  /// **'Share as Image'**
  String get shareAsImage;

  /// No description provided for @shareOnInstagram.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareOnInstagram;

  /// No description provided for @quoteFromStory.
  ///
  /// In en, this message translates to:
  /// **'Quote from {storyTitle}...'**
  String quoteFromStory(String storyTitle);

  /// No description provided for @codexOriginal.
  ///
  /// In en, this message translates to:
  /// **'CODEX ORIGINAL'**
  String get codexOriginal;

  /// No description provided for @subscriptionApply.
  ///
  /// In en, this message translates to:
  /// **'Subscriber Author Application'**
  String get subscriptionApply;

  /// No description provided for @subscriptionActive.
  ///
  /// In en, this message translates to:
  /// **'Subscription Active'**
  String get subscriptionActive;

  /// No description provided for @subscriptionPending.
  ///
  /// In en, this message translates to:
  /// **'Subscription Application Pending'**
  String get subscriptionPending;

  /// No description provided for @subscriptionDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'SUBSCRIPTION APPLICATION'**
  String get subscriptionDialogTitle;

  /// No description provided for @subscriptionRequirementMsg.
  ///
  /// In en, this message translates to:
  /// **'To earn revenue and open subscriptions, you must meet:'**
  String get subscriptionRequirementMsg;

  /// No description provided for @subscriptionRequirement1.
  ///
  /// In en, this message translates to:
  /// **'Publish at least 1 book'**
  String get subscriptionRequirement1;

  /// No description provided for @subscriptionRequirement2.
  ///
  /// In en, this message translates to:
  /// **'10,000 total reads'**
  String get subscriptionRequirement2;

  /// No description provided for @verificationRequirement3.
  ///
  /// In en, this message translates to:
  /// **'1,000 Followers'**
  String get verificationRequirement3;

  /// No description provided for @verificationRequirementMsg.
  ///
  /// In en, this message translates to:
  /// **'For Verified Badge (Blue Tick), you must meet:'**
  String get verificationRequirementMsg;

  /// No description provided for @verificationApply.
  ///
  /// In en, this message translates to:
  /// **'Account Verification Application'**
  String get verificationApply;

  /// No description provided for @verificationPending.
  ///
  /// In en, this message translates to:
  /// **'Verification Application Pending'**
  String get verificationPending;

  /// No description provided for @verificationActive.
  ///
  /// In en, this message translates to:
  /// **'Verified Account'**
  String get verificationActive;

  /// No description provided for @sendApplication.
  ///
  /// In en, this message translates to:
  /// **'SUBMIT APPLICATION'**
  String get sendApplication;

  /// No description provided for @cleanupFeatured.
  ///
  /// In en, this message translates to:
  /// **'CLEANUP INVALID ENTRIES'**
  String get cleanupFeatured;

  /// No description provided for @cleanupFeaturedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Cleaned {count} invalid entries.'**
  String cleanupFeaturedSuccess(int count);

  /// No description provided for @subscribeAuthorTitle.
  ///
  /// In en, this message translates to:
  /// **'Subscribe to {name}!'**
  String subscribeAuthorTitle(String name);

  /// No description provided for @subscribeBenefit.
  ///
  /// In en, this message translates to:
  /// **'Access exclusive content and support your author.'**
  String get subscribeBenefit;

  /// No description provided for @startSubscription.
  ///
  /// In en, this message translates to:
  /// **'START SUBSCRIPTION'**
  String get startSubscription;

  /// No description provided for @searchPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Search book or author...'**
  String get searchPlaceholder;

  /// No description provided for @noResultsFound.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get noResultsFound;

  /// No description provided for @offlineSyncError.
  ///
  /// In en, this message translates to:
  /// **'Offline data sync failed.'**
  String get offlineSyncError;

  /// No description provided for @minWithdrawLimit.
  ///
  /// In en, this message translates to:
  /// **'Minimum withdraw limit'**
  String get minWithdrawLimit;

  /// No description provided for @minWithdrawLimitShort.
  ///
  /// In en, this message translates to:
  /// **'Min. Withdraw'**
  String get minWithdrawLimitShort;

  /// No description provided for @insufficientLimit.
  ///
  /// In en, this message translates to:
  /// **'Insufficient Limit'**
  String get insufficientLimit;

  /// No description provided for @giftAndSales.
  ///
  /// In en, this message translates to:
  /// **'Gifts & Chapter Sales'**
  String get giftAndSales;

  /// No description provided for @subscriptionEarnings.
  ///
  /// In en, this message translates to:
  /// **'Subscription Earnings'**
  String get subscriptionEarnings;

  /// No description provided for @grossEarnings.
  ///
  /// In en, this message translates to:
  /// **'Gross Earnings:'**
  String get grossEarnings;

  /// No description provided for @deductionRate.
  ///
  /// In en, this message translates to:
  /// **'Deduction Rate:'**
  String get deductionRate;

  /// No description provided for @netEarnings.
  ///
  /// In en, this message translates to:
  /// **'Net Earnings:'**
  String get netEarnings;

  /// No description provided for @subscriptionIncome.
  ///
  /// In en, this message translates to:
  /// **'Subscription Income'**
  String get subscriptionIncome;

  /// No description provided for @chapterSaleIncome.
  ///
  /// In en, this message translates to:
  /// **'Chapter Sale Income'**
  String get chapterSaleIncome;

  /// No description provided for @unknownReader.
  ///
  /// In en, this message translates to:
  /// **'Unknown Reader'**
  String get unknownReader;

  /// No description provided for @globalPaymentInfo.
  ///
  /// In en, this message translates to:
  /// **'Swift / Payoneer / Wallet ID'**
  String get globalPaymentInfo;

  /// No description provided for @sponsoredAd.
  ///
  /// In en, this message translates to:
  /// **'Sponsored Ad'**
  String get sponsoredAd;

  /// No description provided for @adDescription.
  ///
  /// In en, this message translates to:
  /// **'Remove ads by getting Premium!'**
  String get adDescription;

  /// No description provided for @lookNow.
  ///
  /// In en, this message translates to:
  /// **'Check Now'**
  String get lookNow;

  /// No description provided for @crossedPathMsg.
  ///
  /// In en, this message translates to:
  /// **'You crossed paths at {roadName}'**
  String crossedPathMsg(String roadName);

  /// No description provided for @reportUser.
  ///
  /// In en, this message translates to:
  /// **'Report User'**
  String get reportUser;

  /// No description provided for @reportReasonDesc.
  ///
  /// In en, this message translates to:
  /// **'Please state your reason:'**
  String get reportReasonDesc;

  /// No description provided for @reason.
  ///
  /// In en, this message translates to:
  /// **'Reason...'**
  String get reason;

  /// No description provided for @userUnblocked.
  ///
  /// In en, this message translates to:
  /// **'User unblocked.'**
  String get userUnblocked;

  /// No description provided for @youBlockedThisUser.
  ///
  /// In en, this message translates to:
  /// **'You blocked this user. Cannot send message.'**
  String get youBlockedThisUser;

  /// No description provided for @editMessage.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editMessage;

  /// No description provided for @deleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete Message'**
  String get deleteMessage;

  /// No description provided for @replyMessage.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get replyMessage;

  /// No description provided for @messageDeleted.
  ///
  /// In en, this message translates to:
  /// **'This message was deleted'**
  String get messageDeleted;

  /// No description provided for @messageEdited.
  ///
  /// In en, this message translates to:
  /// **'(edited)'**
  String get messageEdited;

  /// No description provided for @you.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get you;

  /// No description provided for @privacyPolicyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicyTitle;

  /// No description provided for @termsOfUseTitle.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get termsOfUseTitle;

  /// No description provided for @privacyPolicyContent.
  ///
  /// In en, this message translates to:
  /// **'PRIVACY POLICY & DATA PROTECTION\nLast Updated: December 27, 2025\n\n1. INTRODUCTION\nCodex (\"Application\", \"We\"), is committed to protecting the privacy of our users (\"User\", \"You\"). This Privacy Policy explains in detail how your personal data is collected, processed, stored, and shared when you use our mobile application.\n\n2. DATA COLLECTED\nTo provide and improve our services, we collect the following types of data:\n\nA. Information You Provide:\n• Account Information: Email address, Username, Password (encrypted), and Profile Photo provided during registration.\n• User Content (UGC): Stories written, books, chapter content, comments, inline comments, and reading lists created.\n• Communication: Correspondence with our support team.\n\nB. Automatically Collected Information:\n• Device Information: Device model, operating system version, unique device identifiers (Device ID), IP address.\n• Usage Data: Reading duration, pages viewed, clicks, interactions, and in-app navigation history.\n• Location Data: General location data (country/city level) may be used for analytics (no precise GPS tracking).\n\n3. PURPOSE OF DATA USE\nWe use the collected data for the following purposes:\n• Service Provision: To provide core features (reading/writing stories).\n• Personalization: To recommend books suited to your interests and display relevant ads.\n• Security: To prevent fraud, block spam content, and secure account access.\n• Analytics: To measure application performance and fix bugs.\n• Legal Obligations: To respond to legal requests.\n\n4. THIRD-PARTY SERVICES & SHARING\nYour data may be shared with the following trusted third-party service providers for application operation:\n\n• Google Firebase:\n  - Authentication: For secure identity authentication.\n  - Firestore & Storage: To store your data and images in the cloud.\n  - Analytics: To anonymously analyze usage statistics.\n  - Crashlytics: To examine application crash reports.\n\n• Google AdMob:\n  - Uses device identifiers (Advertising ID) to serve personalized ads in the app.\n\n5. DATA SECURITY\nYour data is protected by industry-standard security protocols (SSL/TLS encryption) and stored on secure Firebase servers. However, no transmission over the internet can be guaranteed 100% secure.\n\n6. CHILDREN\'S PRIVACY\nOur application is not intended for children under 13. If we discover that we have knowingly collected personal data from a child under 13, we will delete it immediately.\n\n7. DATA DELETION (ACCOUNT DELETION)\nUsers can permanently delete their account and all personal data at any time using the \"Delete Account\" option in Settings. The deletion process is irreversible, and all content (stories, comments) is removed from the database or anonymized.\n\n8. CONTACT US\nIf you have questions about this policy, please contact us:\nEmail: hello@codexstories.com'**
  String get privacyPolicyContent;

  /// No description provided for @termsOfUseContent.
  ///
  /// In en, this message translates to:
  /// **'TERMS OF USE (EULA)\nLast Updated: December 27, 2025\n\n1. PARTIES AND ACCEPTANCE\nThese Terms of Use are a binding contract between anyone who downloads and uses the Codex application (\"User\") and Codex (\"Company\"). By using the application, you agree to these terms.\n\n2. ACCOUNT SECURITY\n• Users are personally responsible for their account security.\n• Password sharing is strictly prohibited.\n• Creating accounts on behalf of others or impersonation accounts is not allowed.\n\n3. CONTENT POLICY & USER CONDUCT (UGC)\nCodex allows users to produce content. The following actions are STRICTLY PROHIBITED and will result in permanent account termination (ban):\n\nA. Prohibited Content:\n• Hate Speech: Discrimination and insult based on race, religion, gender, sexual orientation, or ethnic origin.\n• Violence & Bullying: Threats, harassment, suicide encouragement, or texts containing extreme violence.\n• Pornography: Explicit sexual materials and any content involving child abuse.\n• Illegal Activities: Drug trafficking, weapons sales, or incitement to crime.\n\nB. Spam & Manipulation:\n• Repetitive comments, fake read counts, or system manipulation.\n\n4. INTELLECTUAL PROPERTY & COPYRIGHT\n• Author Rights: The copyright of stories and books written on Codex BELONGS 100% TO YOU. Codex claims no ownership over your work.\n• License Grant: By uploading content to the app, you grant Codex a worldwide, royalty-free license to display, publish, promote, and store this content within the app.\n• Copyright Infringement: Copying another person\'s work without permission (plagiarism) is forbidden. Infringing content will be removed, and repeat offenders\' accounts will be closed.\n\n5. SUBSCRIPTION & VIRTUAL PRODUCTS (COIN)\n• Coin System: \"Coins\" purchased in the app are virtual products and not real currency.\n• Refund Policy: Due to the nature of digital goods, Coin purchases are non-refundable.\n• Earnings Model: Authors can request payouts earned through the subscription system within the rules and thresholds set by Codex.\n\n6. DISCLAIMER\nThe application is provided \"AS IS\". Codex does not guarantee uninterrupted or error-free operation or data protection against all losses. Codex is not liable for user-shared content.\n\n7. CHANGES\nCodex reserves the right to update these terms at any time. Major changes will be notified within the application.'**
  String get termsOfUseContent;

  /// No description provided for @genreTraveler.
  ///
  /// In en, this message translates to:
  /// **'Genre Traveler'**
  String get genreTraveler;

  /// No description provided for @marathonRunner.
  ///
  /// In en, this message translates to:
  /// **'Marathon Runner'**
  String get marathonRunner;

  /// No description provided for @speedReader.
  ///
  /// In en, this message translates to:
  /// **'Speed Reader'**
  String get speedReader;

  /// No description provided for @libraryWorm.
  ///
  /// In en, this message translates to:
  /// **'Library Worm'**
  String get libraryWorm;

  /// No description provided for @loyalReader.
  ///
  /// In en, this message translates to:
  /// **'Loyal Reader'**
  String get loyalReader;

  /// No description provided for @consistencyKing.
  ///
  /// In en, this message translates to:
  /// **'Consistency King'**
  String get consistencyKing;

  /// No description provided for @bestSeller.
  ///
  /// In en, this message translates to:
  /// **'Best Seller'**
  String get bestSeller;

  /// No description provided for @lordOfWords.
  ///
  /// In en, this message translates to:
  /// **'Lord of Words'**
  String get lordOfWords;

  /// No description provided for @firstStep.
  ///
  /// In en, this message translates to:
  /// **'First Step'**
  String get firstStep;

  /// No description provided for @sharer.
  ///
  /// In en, this message translates to:
  /// **'Sharer'**
  String get sharer;

  /// No description provided for @patron.
  ///
  /// In en, this message translates to:
  /// **'Patron'**
  String get patron;

  /// No description provided for @founder.
  ///
  /// In en, this message translates to:
  /// **'Founder Member'**
  String get founder;

  /// No description provided for @level.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get level;

  /// No description provided for @locked.
  ///
  /// In en, this message translates to:
  /// **'LOCKED'**
  String get locked;

  /// No description provided for @writersOfTheDay.
  ///
  /// In en, this message translates to:
  /// **'Writers of the Day'**
  String get writersOfTheDay;

  /// No description provided for @noCommentsYet.
  ///
  /// In en, this message translates to:
  /// **'No comments yet.'**
  String get noCommentsYet;

  /// No description provided for @storyWorld.
  ///
  /// In en, this message translates to:
  /// **'Story World'**
  String get storyWorld;

  /// No description provided for @exploreStoryWorld.
  ///
  /// In en, this message translates to:
  /// **'Explore Story World'**
  String get exploreStoryWorld;

  /// No description provided for @worldAndGlossary.
  ///
  /// In en, this message translates to:
  /// **'World & Glossary'**
  String get worldAndGlossary;

  /// No description provided for @timeline.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get timeline;

  /// No description provided for @addCharacter.
  ///
  /// In en, this message translates to:
  /// **'Add Character'**
  String get addCharacter;

  /// No description provided for @editCharacter.
  ///
  /// In en, this message translates to:
  /// **'Edit Character'**
  String get editCharacter;

  /// No description provided for @charNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get charNameLabel;

  /// No description provided for @charRoleLabel.
  ///
  /// In en, this message translates to:
  /// **'Role (Ex: Protagonist)'**
  String get charRoleLabel;

  /// No description provided for @charDescLabel.
  ///
  /// In en, this message translates to:
  /// **'Traits/Personality'**
  String get charDescLabel;

  /// No description provided for @noCharactersYet.
  ///
  /// In en, this message translates to:
  /// **'No characters added yet.'**
  String get noCharactersYet;

  /// No description provided for @unnamed.
  ///
  /// In en, this message translates to:
  /// **'Unnamed'**
  String get unnamed;

  /// No description provided for @newEntry.
  ///
  /// In en, this message translates to:
  /// **'New Entry'**
  String get newEntry;

  /// No description provided for @termNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Term Name'**
  String get termNameLabel;

  /// No description provided for @descriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get descriptionLabel;

  /// No description provided for @typeLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get typeLocation;

  /// No description provided for @typeTerm.
  ///
  /// In en, this message translates to:
  /// **'Term'**
  String get typeTerm;

  /// No description provided for @typeLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get typeLocationLabel;

  /// No description provided for @typeTermLabel.
  ///
  /// In en, this message translates to:
  /// **'Term'**
  String get typeTermLabel;

  /// No description provided for @typeItem.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get typeItem;

  /// No description provided for @typeMagic.
  ///
  /// In en, this message translates to:
  /// **'Magic'**
  String get typeMagic;

  /// No description provided for @noDescription.
  ///
  /// In en, this message translates to:
  /// **'No description.'**
  String get noDescription;

  /// No description provided for @addEvent.
  ///
  /// In en, this message translates to:
  /// **'Add Event'**
  String get addEvent;

  /// No description provided for @eventHint.
  ///
  /// In en, this message translates to:
  /// **'Event Hint'**
  String get eventHint;

  /// No description provided for @addToPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Add to List'**
  String get addToPlaylist;

  /// No description provided for @createPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Create New List'**
  String get createPlaylist;

  /// No description provided for @playlistNameHint.
  ///
  /// In en, this message translates to:
  /// **'List Name (Ex: Best Horror Stories)'**
  String get playlistNameHint;

  /// No description provided for @noPlaylists.
  ///
  /// In en, this message translates to:
  /// **'You have no lists.'**
  String get noPlaylists;

  /// No description provided for @noPublicPlaylists.
  ///
  /// In en, this message translates to:
  /// **'No public lists for this user.'**
  String get noPublicPlaylists;

  /// No description provided for @addedToPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Added to list'**
  String get addedToPlaylist;

  /// No description provided for @removedFromPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Removed from list'**
  String get removedFromPlaylist;

  /// No description provided for @deletePlaylistQuestion.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this list?'**
  String get deletePlaylistQuestion;

  /// No description provided for @discussionTitle.
  ///
  /// In en, this message translates to:
  /// **'Discussions'**
  String get discussionTitle;

  /// No description provided for @discussionPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Share your thoughts...'**
  String get discussionPlaceholder;

  /// No description provided for @globalFeed.
  ///
  /// In en, this message translates to:
  /// **'Global'**
  String get globalFeed;

  /// No description provided for @followingFeed.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get followingFeed;

  /// No description provided for @repost.
  ///
  /// In en, this message translates to:
  /// **'Repost'**
  String get repost;

  /// No description provided for @reply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get reply;

  /// No description provided for @loadMore.
  ///
  /// In en, this message translates to:
  /// **'Load More'**
  String get loadMore;

  /// No description provided for @characterLimit.
  ///
  /// In en, this message translates to:
  /// **'Remaining: {count}'**
  String characterLimit(int count);

  /// No description provided for @reposted.
  ///
  /// In en, this message translates to:
  /// **'Reposted'**
  String get reposted;

  /// No description provided for @discussionDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Discussion Detail'**
  String get discussionDetailTitle;

  /// No description provided for @discussionDeleted.
  ///
  /// In en, this message translates to:
  /// **'This discussion is deleted.'**
  String get discussionDeleted;

  /// No description provided for @commentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get commentsTitle;

  /// No description provided for @noComments.
  ///
  /// In en, this message translates to:
  /// **'No comments yet.'**
  String get noComments;

  /// No description provided for @writeComment.
  ///
  /// In en, this message translates to:
  /// **'Write comment...'**
  String get writeComment;

  /// No description provided for @replyingTo.
  ///
  /// In en, this message translates to:
  /// **'Replying to {userName}'**
  String replyingTo(String userName);

  /// No description provided for @hintReply.
  ///
  /// In en, this message translates to:
  /// **'Write reply...'**
  String get hintReply;

  /// No description provided for @hintComment.
  ///
  /// In en, this message translates to:
  /// **'Write comment...'**
  String get hintComment;

  /// No description provided for @selectStory.
  ///
  /// In en, this message translates to:
  /// **'Select Story'**
  String get selectStory;

  /// No description provided for @searchBook.
  ///
  /// In en, this message translates to:
  /// **'Search book...'**
  String get searchBook;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No results.'**
  String get noResults;

  /// No description provided for @anonymous.
  ///
  /// In en, this message translates to:
  /// **'Anonymous'**
  String get anonymous;

  /// No description provided for @emptyFollowing.
  ///
  /// In en, this message translates to:
  /// **'Following feed is empty.'**
  String get emptyFollowing;

  /// No description provided for @quoteShared.
  ///
  /// In en, this message translates to:
  /// **'Quote shared!'**
  String get quoteShared;

  /// No description provided for @quote.
  ///
  /// In en, this message translates to:
  /// **'Quote'**
  String get quote;

  /// No description provided for @quoteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Share with comment'**
  String get quoteSubtitle;

  /// No description provided for @reportReason.
  ///
  /// In en, this message translates to:
  /// **'Report reason...'**
  String get reportReason;

  /// No description provided for @writeSomething.
  ///
  /// In en, this message translates to:
  /// **'Write something...'**
  String get writeSomething;

  /// No description provided for @authorLabel.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get authorLabel;

  /// No description provided for @readButton.
  ///
  /// In en, this message translates to:
  /// **'READ'**
  String get readButton;

  /// No description provided for @shareText.
  ///
  /// In en, this message translates to:
  /// **'{content} \n\nShared on Codex app.'**
  String shareText(String content);

  /// No description provided for @timeJustNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get timeJustNow;

  /// No description provided for @timeMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count} minutes ago'**
  String timeMinutes(int count);

  /// No description provided for @timeHours.
  ///
  /// In en, this message translates to:
  /// **'{count} hours ago'**
  String timeHours(int count);

  /// No description provided for @timeDays.
  ///
  /// In en, this message translates to:
  /// **'{count} days ago'**
  String timeDays(int count);

  /// No description provided for @popularSearches.
  ///
  /// In en, this message translates to:
  /// **'Popular Searches'**
  String get popularSearches;

  /// No description provided for @discussionsTab.
  ///
  /// In en, this message translates to:
  /// **'Discussions'**
  String get discussionsTab;

  /// No description provided for @booksTab.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get booksTab;

  /// No description provided for @noDiscussionFound.
  ///
  /// In en, this message translates to:
  /// **'No matching discussion found.'**
  String get noDiscussionFound;

  /// No description provided for @incomeSection.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get incomeSection;

  /// No description provided for @blockUser.
  ///
  /// In en, this message translates to:
  /// **'Blocked Users'**
  String get blockUser;

  /// No description provided for @noBlockedUsers.
  ///
  /// In en, this message translates to:
  /// **'No blocked users.'**
  String get noBlockedUsers;

  /// No description provided for @unblockSuccess.
  ///
  /// In en, this message translates to:
  /// **'User unblocked.'**
  String get unblockSuccess;

  /// No description provided for @userBlocked.
  ///
  /// In en, this message translates to:
  /// **'User Blocked'**
  String get userBlocked;

  /// No description provided for @reportSent.
  ///
  /// In en, this message translates to:
  /// **'Report sent.'**
  String get reportSent;

  /// No description provided for @userBlockedDescription.
  ///
  /// In en, this message translates to:
  /// **'You cannot view this profile because you blocked this user.'**
  String get userBlockedDescription;

  /// No description provided for @unblockUserCapital.
  ///
  /// In en, this message translates to:
  /// **'UNBLOCK'**
  String get unblockUserCapital;

  /// No description provided for @addToList.
  ///
  /// In en, this message translates to:
  /// **'Add to List'**
  String get addToList;

  /// No description provided for @createNewList.
  ///
  /// In en, this message translates to:
  /// **'Create New List'**
  String get createNewList;

  /// No description provided for @listNameHint.
  ///
  /// In en, this message translates to:
  /// **'List Name (Ex: Sad Stories)'**
  String get listNameHint;

  /// No description provided for @noListsYet.
  ///
  /// In en, this message translates to:
  /// **'You have no lists yet.'**
  String get noListsYet;

  /// No description provided for @untitledList.
  ///
  /// In en, this message translates to:
  /// **'Untitled List'**
  String get untitledList;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get seeAll;

  /// No description provided for @noTrendingTags.
  ///
  /// In en, this message translates to:
  /// **'No trending tags yet'**
  String get noTrendingTags;

  /// No description provided for @quickSearch.
  ///
  /// In en, this message translates to:
  /// **'Quick Search'**
  String get quickSearch;

  /// No description provided for @trendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Trending for You'**
  String get trendingTitle;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm New Password'**
  String get confirmPassword;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get passwordsDoNotMatch;

  /// No description provided for @usernameAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'Username already taken, please try another.'**
  String get usernameAlreadyExists;

  /// No description provided for @googleAccountRestored.
  ///
  /// In en, this message translates to:
  /// **'Old account restored successfully.'**
  String get googleAccountRestored;

  /// No description provided for @ageRequiredForGoogle.
  ///
  /// In en, this message translates to:
  /// **'Please select birth date to continue.'**
  String get ageRequiredForGoogle;

  /// No description provided for @emailAlreadyInUse.
  ///
  /// In en, this message translates to:
  /// **'Email already in use.'**
  String get emailAlreadyInUse;

  /// No description provided for @weakPassword.
  ///
  /// In en, this message translates to:
  /// **'Password too weak.'**
  String get weakPassword;

  /// No description provided for @passwordWrong.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password'**
  String get passwordWrong;

  /// No description provided for @logoutConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get logoutConfirmation;

  /// No description provided for @pioneerBadge.
  ///
  /// In en, this message translates to:
  /// **'Pioneer'**
  String get pioneerBadge;

  /// No description provided for @pioneerBadgeDesc.
  ///
  /// In en, this message translates to:
  /// **'Early member of Codex'**
  String get pioneerBadgeDesc;

  /// No description provided for @registrationRank.
  ///
  /// In en, this message translates to:
  /// **'Registration Rank: {rank}'**
  String registrationRank(int rank);

  /// No description provided for @verifiedBadge.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get verifiedBadge;

  /// No description provided for @verifiedBadgeDesc.
  ///
  /// In en, this message translates to:
  /// **'Verified Writer'**
  String get verifiedBadgeDesc;

  /// No description provided for @wordHunterDesc.
  ///
  /// In en, this message translates to:
  /// **'Found 10,000 words'**
  String get wordHunterDesc;

  /// No description provided for @chapterBeastDesc.
  ///
  /// In en, this message translates to:
  /// **'Read 50 chapters'**
  String get chapterBeastDesc;

  /// No description provided for @genreTravelerDesc.
  ///
  /// In en, this message translates to:
  /// **'Read in 5 different genres'**
  String get genreTravelerDesc;

  /// No description provided for @marathonRunnerDesc.
  ///
  /// In en, this message translates to:
  /// **'Read for 3 hours non-stop'**
  String get marathonRunnerDesc;

  /// No description provided for @speedReaderDesc.
  ///
  /// In en, this message translates to:
  /// **'Finished a book in one day'**
  String get speedReaderDesc;

  /// No description provided for @libraryWormDesc.
  ///
  /// In en, this message translates to:
  /// **'Added 20 books to library'**
  String get libraryWormDesc;

  /// No description provided for @loyalReaderDesc.
  ///
  /// In en, this message translates to:
  /// **'Logged in for 7 days in a row'**
  String get loyalReaderDesc;

  /// No description provided for @consistencyKingDesc.
  ///
  /// In en, this message translates to:
  /// **'Wrote every day for a month'**
  String get consistencyKingDesc;

  /// No description provided for @bestSellerDesc.
  ///
  /// In en, this message translates to:
  /// **'Reached 1,000 readers'**
  String get bestSellerDesc;

  /// No description provided for @lordOfWordsDesc.
  ///
  /// In en, this message translates to:
  /// **'Wrote over 100,000 words'**
  String get lordOfWordsDesc;

  /// No description provided for @firstStepDesc.
  ///
  /// In en, this message translates to:
  /// **'Published first story'**
  String get firstStepDesc;

  /// No description provided for @sharerDesc.
  ///
  /// In en, this message translates to:
  /// **'Shared 10 stories with friends'**
  String get sharerDesc;

  /// No description provided for @patronDesc.
  ///
  /// In en, this message translates to:
  /// **'Supported an author with coins'**
  String get patronDesc;

  /// No description provided for @founderDesc.
  ///
  /// In en, this message translates to:
  /// **'One of the first 100 members'**
  String get founderDesc;

  /// No description provided for @like.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get like;

  /// No description provided for @nope.
  ///
  /// In en, this message translates to:
  /// **'Nope'**
  String get nope;

  /// No description provided for @superLike.
  ///
  /// In en, this message translates to:
  /// **'Super Like'**
  String get superLike;

  /// No description provided for @swipeLimitReached.
  ///
  /// In en, this message translates to:
  /// **'Reached daily swipe limit!'**
  String get swipeLimitReached;

  /// No description provided for @hour.
  ///
  /// In en, this message translates to:
  /// **'hour'**
  String get hour;

  /// No description provided for @minute.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get minute;

  /// No description provided for @second.
  ///
  /// In en, this message translates to:
  /// **'sec'**
  String get second;

  /// No description provided for @charImageLabel.
  ///
  /// In en, this message translates to:
  /// **'Character Image'**
  String get charImageLabel;

  /// No description provided for @editEntry.
  ///
  /// In en, this message translates to:
  /// **'Edit Entry'**
  String get editEntry;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @noEntriesYet.
  ///
  /// In en, this message translates to:
  /// **'No entries yet.'**
  String get noEntriesYet;

  /// No description provided for @editEvent.
  ///
  /// In en, this message translates to:
  /// **'Edit Event'**
  String get editEvent;

  /// No description provided for @noEventsYet.
  ///
  /// In en, this message translates to:
  /// **'No events yet.'**
  String get noEventsYet;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @matureContentInfo.
  ///
  /// In en, this message translates to:
  /// **'Does this story contain mature content (violence, slang, or sexuality)?'**
  String get matureContentInfo;

  /// No description provided for @freeChaptersCount.
  ///
  /// In en, this message translates to:
  /// **'Free Chapters Count'**
  String get freeChaptersCount;

  /// No description provided for @storyTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Give your story a title...'**
  String get storyTitleHint;

  /// No description provided for @freeChaptersCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Free Chapters Count'**
  String get freeChaptersCountLabel;

  /// No description provided for @storySummaryHint.
  ///
  /// In en, this message translates to:
  /// **'Write a short summary to hook readers.'**
  String get storySummaryHint;

  /// No description provided for @trending.
  ///
  /// In en, this message translates to:
  /// **'Trending'**
  String get trending;

  /// No description provided for @newLabel.
  ///
  /// In en, this message translates to:
  /// **'NEW'**
  String get newLabel;

  /// No description provided for @mostPopularWork.
  ///
  /// In en, this message translates to:
  /// **'Most Popular Work'**
  String get mostPopularWork;

  /// No description provided for @joinedAt.
  ///
  /// In en, this message translates to:
  /// **'Joined At'**
  String get joinedAt;

  /// No description provided for @socialMedia.
  ///
  /// In en, this message translates to:
  /// **'Social Media'**
  String get socialMedia;

  /// No description provided for @months.
  ///
  /// In en, this message translates to:
  /// **'months'**
  String get months;

  /// No description provided for @paymentMethodInfo.
  ///
  /// In en, this message translates to:
  /// **'Payment Method Info'**
  String get paymentMethodInfo;

  /// No description provided for @paymentMethodHint.
  ///
  /// In en, this message translates to:
  /// **'Select or add payment method'**
  String get paymentMethodHint;

  /// No description provided for @systemDeduction.
  ///
  /// In en, this message translates to:
  /// **'System Deduction'**
  String get systemDeduction;

  /// No description provided for @popularFeed.
  ///
  /// In en, this message translates to:
  /// **'Popular Feed'**
  String get popularFeed;

  /// No description provided for @discussionSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search book, topic or tag...'**
  String get discussionSearchHint;

  /// No description provided for @viewReplies.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{View 1 reply} other{View {count} replies}}'**
  String viewReplies(int count);

  /// No description provided for @storiesInList.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Story} other{{count} Stories}}'**
  String storiesInList(int count);

  /// No description provided for @sharePlaylistMsg.
  ///
  /// In en, this message translates to:
  /// **'Check out \'{name}\' list! Contains {count} stories.'**
  String sharePlaylistMsg(String name, int count);

  /// No description provided for @sharePost.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get sharePost;

  /// No description provided for @noDiscussions.
  ///
  /// In en, this message translates to:
  /// **'Quiet here. Break the silence!'**
  String get noDiscussions;

  /// No description provided for @social.
  ///
  /// In en, this message translates to:
  /// **'Social'**
  String get social;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @unblockUser.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get unblockUser;

  /// No description provided for @charactersLabel.
  ///
  /// In en, this message translates to:
  /// **'Characters'**
  String get charactersLabel;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @startDiscussion.
  ///
  /// In en, this message translates to:
  /// **'Start Discussion'**
  String get startDiscussion;

  /// No description provided for @reportPost.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get reportPost;

  /// No description provided for @legalSection.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get legalSection;

  /// No description provided for @noTrending.
  ///
  /// In en, this message translates to:
  /// **'No trending yet'**
  String get noTrending;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @invalidFeaturedCleared.
  ///
  /// In en, this message translates to:
  /// **'Invalid featured entries cleaned.'**
  String get invalidFeaturedCleared;

  /// No description provided for @blockConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to block this user?'**
  String get blockConfirmation;

  /// No description provided for @recommendationsForYou.
  ///
  /// In en, this message translates to:
  /// **'Recommendations for You'**
  String get recommendationsForYou;

  /// No description provided for @noRecommendations.
  ///
  /// In en, this message translates to:
  /// **'No recommendations yet.'**
  String get noRecommendations;

  /// No description provided for @noStoriesFound.
  ///
  /// In en, this message translates to:
  /// **'No stories found.'**
  String get noStoriesFound;

  /// No description provided for @users.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get users;

  /// No description provided for @searchForUsers.
  ///
  /// In en, this message translates to:
  /// **'Type to search users...'**
  String get searchForUsers;

  /// No description provided for @noUsersFound.
  ///
  /// In en, this message translates to:
  /// **'No users found.'**
  String get noUsersFound;

  /// No description provided for @requests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get requests;

  /// No description provided for @matches.
  ///
  /// In en, this message translates to:
  /// **'Matches'**
  String get matches;

  /// No description provided for @noMatchesYet.
  ///
  /// In en, this message translates to:
  /// **'No matches yet.'**
  String get noMatchesYet;

  /// No description provided for @selected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get selected;

  /// No description provided for @mostLikedChapter.
  ///
  /// In en, this message translates to:
  /// **'Most Liked Chapter'**
  String get mostLikedChapter;

  /// No description provided for @cantMessage.
  ///
  /// In en, this message translates to:
  /// **'Cannot send message'**
  String get cantMessage;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @addSection.
  ///
  /// In en, this message translates to:
  /// **'Add Section'**
  String get addSection;

  /// No description provided for @popularTags.
  ///
  /// In en, this message translates to:
  /// **'Popular Tags'**
  String get popularTags;

  /// No description provided for @writerStats.
  ///
  /// In en, this message translates to:
  /// **'Writer Stats'**
  String get writerStats;

  /// No description provided for @mustLogin.
  ///
  /// In en, this message translates to:
  /// **'You Must Login'**
  String get mustLogin;

  /// No description provided for @readyToExploreWorld.
  ///
  /// In en, this message translates to:
  /// **'Ready to explore new worlds?'**
  String get readyToExploreWorld;

  /// No description provided for @viewWorld.
  ///
  /// In en, this message translates to:
  /// **'View World'**
  String get viewWorld;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @finish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finish;

  /// No description provided for @tags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get tags;

  /// No description provided for @adultContentWarning.
  ///
  /// In en, this message translates to:
  /// **'Mature Content Warning (18+)'**
  String get adultContentWarning;

  /// No description provided for @freeChapters.
  ///
  /// In en, this message translates to:
  /// **'Free Chapters'**
  String get freeChapters;

  /// No description provided for @codexPremium.
  ///
  /// In en, this message translates to:
  /// **'CODEX PREMIUM'**
  String get codexPremium;

  /// No description provided for @proLabel.
  ///
  /// In en, this message translates to:
  /// **'PRO'**
  String get proLabel;

  /// No description provided for @user.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get user;

  /// No description provided for @photoSent.
  ///
  /// In en, this message translates to:
  /// **'📸 Photo sent'**
  String get photoSent;

  /// No description provided for @photoMessage2.
  ///
  /// In en, this message translates to:
  /// **'📸 Photo'**
  String get photoMessage2;

  /// No description provided for @contentLoadError.
  ///
  /// In en, this message translates to:
  /// **'Error loading content.'**
  String get contentLoadError;

  /// No description provided for @paymentError.
  ///
  /// In en, this message translates to:
  /// **'Payment error'**
  String get paymentError;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get errorGeneric;

  /// No description provided for @storyLanguage.
  ///
  /// In en, this message translates to:
  /// **'Story Language'**
  String get storyLanguage;

  /// No description provided for @contentLanguagePref.
  ///
  /// In en, this message translates to:
  /// **'Content Language Preference'**
  String get contentLanguagePref;

  /// No description provided for @contentLangDesc.
  ///
  /// In en, this message translates to:
  /// **'Which language content would you like to see on the Explore page?'**
  String get contentLangDesc;

  /// No description provided for @contentSection.
  ///
  /// In en, this message translates to:
  /// **'CONTENT'**
  String get contentSection;

  /// No description provided for @chinese.
  ///
  /// In en, this message translates to:
  /// **'Chinese'**
  String get chinese;

  /// No description provided for @hindi.
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get hindi;

  /// No description provided for @portuguese.
  ///
  /// In en, this message translates to:
  /// **'Portuguese'**
  String get portuguese;

  /// No description provided for @japanese.
  ///
  /// In en, this message translates to:
  /// **'Japanese'**
  String get japanese;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// No description provided for @korean.
  ///
  /// In en, this message translates to:
  /// **'Korean'**
  String get korean;

  /// No description provided for @sendFeedback.
  ///
  /// In en, this message translates to:
  /// **'Send Feedback'**
  String get sendFeedback;

  /// No description provided for @feedbackPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Write error, suggestion or complaint...'**
  String get feedbackPlaceholder;

  /// No description provided for @feedbackSent.
  ///
  /// In en, this message translates to:
  /// **'Message sent!'**
  String get feedbackSent;

  /// No description provided for @noFeedback.
  ///
  /// In en, this message translates to:
  /// **'No messages yet.'**
  String get noFeedback;

  /// No description provided for @writeReply.
  ///
  /// In en, this message translates to:
  /// **'Write your reply...'**
  String get writeReply;

  /// No description provided for @replySent.
  ///
  /// In en, this message translates to:
  /// **'Reply sent!'**
  String get replySent;

  /// No description provided for @systemAndFeedback.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get systemAndFeedback;

  /// No description provided for @signature.
  ///
  /// In en, this message translates to:
  /// **'Signature'**
  String get signature;

  /// No description provided for @codexTeam.
  ///
  /// In en, this message translates to:
  /// **'CODEX Team'**
  String get codexTeam;

  /// Title for the feedback screen
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get feedbackTitle;

  /// Subtitle for the feedback screen
  ///
  /// In en, this message translates to:
  /// **'We would like to hear from you!'**
  String get feedbackSubtitle;

  /// Hint text for the feedback input field
  ///
  /// In en, this message translates to:
  /// **'Write your feedback here...'**
  String get feedbackHint;

  /// Error message when feedback fails to send
  ///
  /// In en, this message translates to:
  /// **'Feedback could not be sent. Please try again later.'**
  String get feedbackError;

  /// Label for feedback type selector
  ///
  /// In en, this message translates to:
  /// **'Feedback Type'**
  String get feedbackTypeLabel;

  /// Option for bug report feedback type
  ///
  /// In en, this message translates to:
  /// **'Bug Report'**
  String get bugReport;

  /// Option for feature request feedback type
  ///
  /// In en, this message translates to:
  /// **'Feature Request'**
  String get featureRequest;

  /// Option for general feedback type
  ///
  /// In en, this message translates to:
  /// **'General Feedback'**
  String get generalFeedback;

  /// Placeholder for feedback type dropdown
  ///
  /// In en, this message translates to:
  /// **'Select feedback type'**
  String get selectFeedbackType;

  /// Validation error for feedback type
  ///
  /// In en, this message translates to:
  /// **'Feedback type is required.'**
  String get feedbackTypeRequired;

  /// Label for user's sent message in feedback
  ///
  /// In en, this message translates to:
  /// **'Your Message'**
  String get yourMessage;

  /// Label for admin's reply to feedback
  ///
  /// In en, this message translates to:
  /// **'Admin Reply'**
  String get adminReply;

  /// Placeholder when admin hasn't replied yet
  ///
  /// In en, this message translates to:
  /// **'Waiting for reply...'**
  String get waitingForReply;

  /// Title for update available dialog
  ///
  /// In en, this message translates to:
  /// **'New Update Available!'**
  String get updateAvailableTitle;

  /// Description when optional update is available
  ///
  /// In en, this message translates to:
  /// **'Download the update for better experience and new features.'**
  String get updateAvailableDesc;

  /// Description when update is mandatory
  ///
  /// In en, this message translates to:
  /// **'You must install this update to continue using the app.'**
  String get updateRequiredDesc;

  /// Update now button text
  ///
  /// In en, this message translates to:
  /// **'Update Now'**
  String get updateNowButton;

  /// Update later button text
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get updateLaterButton;

  /// Warning text for mandatory updates
  ///
  /// In en, this message translates to:
  /// **'This update is required'**
  String get updateRequiredWarning;

  /// No description provided for @tutorialHomeWalletTitle.
  ///
  /// In en, this message translates to:
  /// **'Wallet & Store'**
  String get tutorialHomeWalletTitle;

  /// No description provided for @tutorialHomeWalletDesc.
  ///
  /// In en, this message translates to:
  /// **'See your Codex Coin balance and buy new coins from store.'**
  String get tutorialHomeWalletDesc;

  /// No description provided for @tutorialHomeNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get tutorialHomeNotificationsTitle;

  /// No description provided for @tutorialHomeNotificationsDesc.
  ///
  /// In en, this message translates to:
  /// **'Get instant notifications about your stories and new followers.'**
  String get tutorialHomeNotificationsDesc;

  /// No description provided for @tutorialHomeChatTitle.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get tutorialHomeChatTitle;

  /// No description provided for @tutorialHomeChatDesc.
  ///
  /// In en, this message translates to:
  /// **'Message with other writers and readers.'**
  String get tutorialHomeChatDesc;

  /// No description provided for @tutorialHomeForumTitle.
  ///
  /// In en, this message translates to:
  /// **'Forum & Discussion'**
  String get tutorialHomeForumTitle;

  /// No description provided for @tutorialHomeForumDesc.
  ///
  /// In en, this message translates to:
  /// **'Use here to interact with community and discuss topics.'**
  String get tutorialHomeForumDesc;

  /// No description provided for @tutorialHomeWriteTitle.
  ///
  /// In en, this message translates to:
  /// **'Write Story'**
  String get tutorialHomeWriteTitle;

  /// No description provided for @tutorialHomeWriteDesc.
  ///
  /// In en, this message translates to:
  /// **'Click this button to create your own story and announce it to the world.'**
  String get tutorialHomeWriteDesc;

  /// No description provided for @tutorialHomeProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get tutorialHomeProfileTitle;

  /// No description provided for @tutorialHomeProfileDesc.
  ///
  /// In en, this message translates to:
  /// **'Go here to manage your stories and profile settings.'**
  String get tutorialHomeProfileDesc;

  /// No description provided for @tutorialHomeMatchTitle.
  ///
  /// In en, this message translates to:
  /// **'Writer Match'**
  String get tutorialHomeMatchTitle;

  /// No description provided for @tutorialHomeMatchDesc.
  ///
  /// In en, this message translates to:
  /// **'Use this button to discover and match with new writers! Let\'s try.'**
  String get tutorialHomeMatchDesc;

  /// No description provided for @tutorialChatNewMsgTitle.
  ///
  /// In en, this message translates to:
  /// **'New Message'**
  String get tutorialChatNewMsgTitle;

  /// No description provided for @tutorialChatNewMsgDesc.
  ///
  /// In en, this message translates to:
  /// **'Start a new chat from here.'**
  String get tutorialChatNewMsgDesc;

  /// No description provided for @tutorialChatSearchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get tutorialChatSearchTitle;

  /// No description provided for @tutorialChatSearchDesc.
  ///
  /// In en, this message translates to:
  /// **'Search within your existing chats.'**
  String get tutorialChatSearchDesc;

  /// No description provided for @tutorialProfileEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get tutorialProfileEditTitle;

  /// No description provided for @tutorialProfileEditDesc.
  ///
  /// In en, this message translates to:
  /// **'Update your bio, username and profile photos here.'**
  String get tutorialProfileEditDesc;

  /// No description provided for @tutorialProfileSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get tutorialProfileSettingsTitle;

  /// No description provided for @tutorialProfileSettingsDesc.
  ///
  /// In en, this message translates to:
  /// **'Manage app preferences, privacy settings and theme here.'**
  String get tutorialProfileSettingsDesc;

  /// No description provided for @tutorialSearchTitle.
  ///
  /// In en, this message translates to:
  /// **'Comprehensive Search'**
  String get tutorialSearchTitle;

  /// No description provided for @tutorialSearchDesc.
  ///
  /// In en, this message translates to:
  /// **'Search by story name, author or keywords.'**
  String get tutorialSearchDesc;

  /// No description provided for @tutorialSearchCategoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get tutorialSearchCategoriesTitle;

  /// No description provided for @tutorialSearchCategoriesDesc.
  ///
  /// In en, this message translates to:
  /// **'Filter stories by selecting genres you are interested in.'**
  String get tutorialSearchCategoriesDesc;

  /// No description provided for @tutorialDiscussionTitle.
  ///
  /// In en, this message translates to:
  /// **'Discussion Topics'**
  String get tutorialDiscussionTitle;

  /// No description provided for @tutorialDiscussionDesc.
  ///
  /// In en, this message translates to:
  /// **'See current discussions where you can interact with community.'**
  String get tutorialDiscussionDesc;

  /// No description provided for @tutorialDiscussionAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Open New Topic'**
  String get tutorialDiscussionAddTitle;

  /// No description provided for @tutorialDiscussionAddDesc.
  ///
  /// In en, this message translates to:
  /// **'Use this button to start your own discussion topic.'**
  String get tutorialDiscussionAddDesc;

  /// No description provided for @tutorialCoinPackagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Codex Coin Packages'**
  String get tutorialCoinPackagesTitle;

  /// No description provided for @tutorialCoinPackagesDesc.
  ///
  /// In en, this message translates to:
  /// **'Get coins to access original stories and support writers.'**
  String get tutorialCoinPackagesDesc;

  /// No description provided for @tutorialCoinFreeTitle.
  ///
  /// In en, this message translates to:
  /// **'Free Coin'**
  String get tutorialCoinFreeTitle;

  /// No description provided for @tutorialCoinFreeDesc.
  ///
  /// In en, this message translates to:
  /// **'Earn free coins by watching ads or daily bonuses.'**
  String get tutorialCoinFreeDesc;

  /// No description provided for @tutorialLeaderboardFiltersTitle.
  ///
  /// In en, this message translates to:
  /// **'Rank Filters'**
  String get tutorialLeaderboardFiltersTitle;

  /// No description provided for @tutorialLeaderboardFiltersDesc.
  ///
  /// In en, this message translates to:
  /// **'View weekly, monthly or all time bests.'**
  String get tutorialLeaderboardFiltersDesc;

  /// No description provided for @tutorialLeaderboardListTitle.
  ///
  /// In en, this message translates to:
  /// **'Podium'**
  String get tutorialLeaderboardListTitle;

  /// No description provided for @tutorialLeaderboardListDesc.
  ///
  /// In en, this message translates to:
  /// **'Discover most popular writers and stories of the app.'**
  String get tutorialLeaderboardListDesc;

  /// No description provided for @tutorialCreateStoryCoverTitle.
  ///
  /// In en, this message translates to:
  /// **'Story Cover'**
  String get tutorialCreateStoryCoverTitle;

  /// No description provided for @tutorialCreateStoryCoverDesc.
  ///
  /// In en, this message translates to:
  /// **'Upload a striking cover photo to impress readers.'**
  String get tutorialCreateStoryCoverDesc;

  /// No description provided for @tutorialCreateStoryDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Story Details'**
  String get tutorialCreateStoryDetailsTitle;

  /// No description provided for @tutorialCreateStoryDetailsDesc.
  ///
  /// In en, this message translates to:
  /// **'Define your story by setting title, summary and genres.'**
  String get tutorialCreateStoryDetailsDesc;

  /// No description provided for @tutorialWriteStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Writer Stats'**
  String get tutorialWriteStatsTitle;

  /// No description provided for @tutorialWriteStatsDesc.
  ///
  /// In en, this message translates to:
  /// **'Track total reads, likes and followers of your stories here.'**
  String get tutorialWriteStatsDesc;

  /// No description provided for @tutorialWriteCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Create New Story'**
  String get tutorialWriteCreateTitle;

  /// No description provided for @tutorialWriteCreateDesc.
  ///
  /// In en, this message translates to:
  /// **'Unleash your imagination! Use this button to start writing a new story.'**
  String get tutorialWriteCreateDesc;

  /// No description provided for @tutorialReadingSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Appearance Settings'**
  String get tutorialReadingSettingsTitle;

  /// No description provided for @tutorialReadingSettingsDesc.
  ///
  /// In en, this message translates to:
  /// **'Adjust font size, type and background color as you like.'**
  String get tutorialReadingSettingsDesc;

  /// No description provided for @tutorialReadingTtsTitle.
  ///
  /// In en, this message translates to:
  /// **'Voice Reading'**
  String get tutorialReadingTtsTitle;

  /// No description provided for @tutorialReadingTtsDesc.
  ///
  /// In en, this message translates to:
  /// **'Want to listen to the story? Start voice reading with this button.'**
  String get tutorialReadingTtsDesc;

  /// No description provided for @tutorialReadingLikeTitle.
  ///
  /// In en, this message translates to:
  /// **'Like and Comment'**
  String get tutorialReadingLikeTitle;

  /// No description provided for @tutorialReadingLikeDesc.
  ///
  /// In en, this message translates to:
  /// **'Like the story to support author and share thoughts in comments.'**
  String get tutorialReadingLikeDesc;

  /// No description provided for @tutorialMatchCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Writer Cards'**
  String get tutorialMatchCardTitle;

  /// No description provided for @tutorialMatchCardDesc.
  ///
  /// In en, this message translates to:
  /// **'See writer profiles and popular stories here.'**
  String get tutorialMatchCardDesc;

  /// No description provided for @tutorialMatchLikeTitle.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get tutorialMatchLikeTitle;

  /// No description provided for @tutorialMatchLikeDesc.
  ///
  /// In en, this message translates to:
  /// **'Swipe right or press this button to like the writer.'**
  String get tutorialMatchLikeDesc;

  /// No description provided for @tutorialMatchDislikeTitle.
  ///
  /// In en, this message translates to:
  /// **'Pass'**
  String get tutorialMatchDislikeTitle;

  /// No description provided for @tutorialMatchDislikeDesc.
  ///
  /// In en, this message translates to:
  /// **'Swipe left or press this button if not interested.'**
  String get tutorialMatchDislikeDesc;

  /// No description provided for @tutorialMatchSuperLikeTitle.
  ///
  /// In en, this message translates to:
  /// **'Super Like'**
  String get tutorialMatchSuperLikeTitle;

  /// No description provided for @tutorialMatchSuperLikeDesc.
  ///
  /// In en, this message translates to:
  /// **'Liked a lot? Super Like to get attention!'**
  String get tutorialMatchSuperLikeDesc;

  /// No description provided for @tutorialSkip.
  ///
  /// In en, this message translates to:
  /// **'SKIP'**
  String get tutorialSkip;

  /// No description provided for @tutorialContinueReadingTitle.
  ///
  /// In en, this message translates to:
  /// **'Continue Reading'**
  String get tutorialContinueReadingTitle;

  /// No description provided for @tutorialContinueReadingDesc.
  ///
  /// In en, this message translates to:
  /// **'Continue your stories from where you left off.'**
  String get tutorialContinueReadingDesc;

  /// No description provided for @tutorialStoryCardsTitle.
  ///
  /// In en, this message translates to:
  /// **'Story Cards'**
  String get tutorialStoryCardsTitle;

  /// No description provided for @tutorialStoryCardsDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap to start reading or see details.'**
  String get tutorialStoryCardsDesc;

  /// No description provided for @tutorialLibraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Library'**
  String get tutorialLibraryTitle;

  /// No description provided for @tutorialLibraryDesc.
  ///
  /// In en, this message translates to:
  /// **'Access your saved stories, downloads and reading lists here.'**
  String get tutorialLibraryDesc;

  /// No description provided for @tutorialMenuSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Menu and Settings'**
  String get tutorialMenuSettingsTitle;

  /// No description provided for @tutorialMenuSettingsDesc.
  ///
  /// In en, this message translates to:
  /// **'Find settings, theme options, leaderboard and more in this menu.'**
  String get tutorialMenuSettingsDesc;

  /// No description provided for @tutorialWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Codex!'**
  String get tutorialWelcomeTitle;

  /// No description provided for @tutorialWelcomeDesc.
  ///
  /// In en, this message translates to:
  /// **'Let\'s introduce you the app. Tap anywhere to continue or skip tour.'**
  String get tutorialWelcomeDesc;

  /// No description provided for @totalLabel.
  ///
  /// In en, this message translates to:
  /// **'total'**
  String get totalLabel;

  /// No description provided for @reactionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Reactions'**
  String get reactionsLabel;

  /// No description provided for @voiceNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Voice Notes'**
  String get voiceNotesLabel;

  /// No description provided for @recordLabel.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get recordLabel;

  /// No description provided for @noVoiceNotes.
  ///
  /// In en, this message translates to:
  /// **'No voice notes yet'**
  String get noVoiceNotes;

  /// No description provided for @firstVoiceNotePrompt.
  ///
  /// In en, this message translates to:
  /// **'Leave the first voice note!'**
  String get firstVoiceNotePrompt;

  /// No description provided for @microphonePermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Microphone permission required'**
  String get microphonePermissionRequired;

  /// No description provided for @saveVoiceNote.
  ///
  /// In en, this message translates to:
  /// **'Save Voice Note'**
  String get saveVoiceNote;

  /// No description provided for @paragraphRecordingLabel.
  ///
  /// In en, this message translates to:
  /// **'Voice recording for paragraph {index}'**
  String paragraphRecordingLabel(int index);

  /// No description provided for @maxRecordingTime.
  ///
  /// In en, this message translates to:
  /// **'Max {time}'**
  String maxRecordingTime(String time);

  /// No description provided for @startRecordingPrompt.
  ///
  /// In en, this message translates to:
  /// **'Tap button to start recording'**
  String get startRecordingPrompt;

  /// No description provided for @voiceNoteUploadError.
  ///
  /// In en, this message translates to:
  /// **'Voice note upload failed'**
  String get voiceNoteUploadError;

  /// No description provided for @report.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get report;

  /// No description provided for @podcastStudio.
  ///
  /// In en, this message translates to:
  /// **'Podcast Studio'**
  String get podcastStudio;

  /// No description provided for @soundEffects.
  ///
  /// In en, this message translates to:
  /// **'Sound Effects'**
  String get soundEffects;

  /// No description provided for @startNarrationPrompt.
  ///
  /// In en, this message translates to:
  /// **'Tap record button to start narrating chapter'**
  String get startNarrationPrompt;

  /// No description provided for @narrationUploading.
  ///
  /// In en, this message translates to:
  /// **'Narration uploading...'**
  String get narrationUploading;

  /// No description provided for @narrationUploadSuccess.
  ///
  /// In en, this message translates to:
  /// **'Uploaded successfully!'**
  String get narrationUploadSuccess;

  /// No description provided for @narrationUploadError.
  ///
  /// In en, this message translates to:
  /// **'Upload failed'**
  String get narrationUploadError;

  /// No description provided for @selectNarration.
  ///
  /// In en, this message translates to:
  /// **'Select Narration'**
  String get selectNarration;

  /// No description provided for @narratorLabel.
  ///
  /// In en, this message translates to:
  /// **'Narrator: {name}'**
  String narratorLabel(String name);

  /// No description provided for @noNarrations.
  ///
  /// In en, this message translates to:
  /// **'No narrations yet'**
  String get noNarrations;

  /// No description provided for @firstNarrationPrompt.
  ///
  /// In en, this message translates to:
  /// **'Record the first audiobook!'**
  String get firstNarrationPrompt;

  /// No description provided for @pendingNarrationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No pending narrations'**
  String get pendingNarrationsEmpty;

  /// No description provided for @approve.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approve;

  /// No description provided for @nowPlaying.
  ///
  /// In en, this message translates to:
  /// **'NOW PLAYING'**
  String get nowPlaying;

  /// No description provided for @sleepTimer.
  ///
  /// In en, this message translates to:
  /// **'Sleep Timer'**
  String get sleepTimer;

  /// No description provided for @minutesLabel.
  ///
  /// In en, this message translates to:
  /// **'{minutes} minutes'**
  String minutesLabel(int minutes);

  /// No description provided for @endOfChapter.
  ///
  /// In en, this message translates to:
  /// **'End of chapter'**
  String get endOfChapter;

  /// No description provided for @stopAfterMinutes.
  ///
  /// In en, this message translates to:
  /// **'Stop after {minutes} minutes'**
  String stopAfterMinutes(int minutes);

  /// No description provided for @newAudioChapter.
  ///
  /// In en, this message translates to:
  /// **'New Audio Chapter'**
  String get newAudioChapter;

  /// No description provided for @editAudioChapter.
  ///
  /// In en, this message translates to:
  /// **'Edit Chapter'**
  String get editAudioChapter;

  /// No description provided for @recordingStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Recording...'**
  String get recordingStatusLabel;

  /// No description provided for @recordingCompleteLabel.
  ///
  /// In en, this message translates to:
  /// **'Recording Complete'**
  String get recordingCompleteLabel;

  /// No description provided for @rerecordLabel.
  ///
  /// In en, this message translates to:
  /// **'Re-record'**
  String get rerecordLabel;

  /// No description provided for @readyToRecordLabel.
  ///
  /// In en, this message translates to:
  /// **'Ready to Record'**
  String get readyToRecordLabel;

  /// No description provided for @startRecordingActionLabel.
  ///
  /// In en, this message translates to:
  /// **'Tap button to start recording'**
  String get startRecordingActionLabel;

  /// No description provided for @storyFormat.
  ///
  /// In en, this message translates to:
  /// **'Story Format'**
  String get storyFormat;

  /// No description provided for @writtenStory.
  ///
  /// In en, this message translates to:
  /// **'Written Story'**
  String get writtenStory;

  /// No description provided for @writeText.
  ///
  /// In en, this message translates to:
  /// **'Write as text'**
  String get writeText;

  /// No description provided for @audioStory.
  ///
  /// In en, this message translates to:
  /// **'Audio Story'**
  String get audioStory;

  /// No description provided for @recordAudio.
  ///
  /// In en, this message translates to:
  /// **'Record as audio'**
  String get recordAudio;

  /// No description provided for @audioStoryInfo.
  ///
  /// In en, this message translates to:
  /// **'You will record your story as audio. You can read each chapter with microphone.'**
  String get audioStoryInfo;

  /// No description provided for @effectRain.
  ///
  /// In en, this message translates to:
  /// **'Rain'**
  String get effectRain;

  /// No description provided for @effectThunder.
  ///
  /// In en, this message translates to:
  /// **'Thunder'**
  String get effectThunder;

  /// No description provided for @effectWind.
  ///
  /// In en, this message translates to:
  /// **'Wind'**
  String get effectWind;

  /// No description provided for @effectFire.
  ///
  /// In en, this message translates to:
  /// **'Fire'**
  String get effectFire;

  /// No description provided for @effectOcean.
  ///
  /// In en, this message translates to:
  /// **'Ocean Waves'**
  String get effectOcean;

  /// No description provided for @effectBirds.
  ///
  /// In en, this message translates to:
  /// **'Birds'**
  String get effectBirds;

  /// No description provided for @effectFootsteps.
  ///
  /// In en, this message translates to:
  /// **'Footsteps'**
  String get effectFootsteps;

  /// No description provided for @effectDoor.
  ///
  /// In en, this message translates to:
  /// **'Door Opening'**
  String get effectDoor;

  /// No description provided for @effectKnock.
  ///
  /// In en, this message translates to:
  /// **'Door Knocking'**
  String get effectKnock;

  /// No description provided for @effectGlass.
  ///
  /// In en, this message translates to:
  /// **'Glass Breaking'**
  String get effectGlass;

  /// No description provided for @effectSuspense.
  ///
  /// In en, this message translates to:
  /// **'Suspense'**
  String get effectSuspense;

  /// No description provided for @effectRomantic.
  ///
  /// In en, this message translates to:
  /// **'Romantic'**
  String get effectRomantic;

  /// No description provided for @effectHappy.
  ///
  /// In en, this message translates to:
  /// **'Happy'**
  String get effectHappy;

  /// No description provided for @effectSad.
  ///
  /// In en, this message translates to:
  /// **'Sad'**
  String get effectSad;

  /// No description provided for @effectHorror.
  ///
  /// In en, this message translates to:
  /// **'Horror'**
  String get effectHorror;

  /// No description provided for @effectCrowd.
  ///
  /// In en, this message translates to:
  /// **'Crowd'**
  String get effectCrowd;

  /// No description provided for @effectCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get effectCity;

  /// No description provided for @effectForest.
  ///
  /// In en, this message translates to:
  /// **'Forest'**
  String get effectForest;

  /// No description provided for @anonymousLabel.
  ///
  /// In en, this message translates to:
  /// **'Anonymous'**
  String get anonymousLabel;

  /// No description provided for @categoryNature.
  ///
  /// In en, this message translates to:
  /// **'Nature'**
  String get categoryNature;

  /// No description provided for @categoryAction.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get categoryAction;

  /// No description provided for @categoryMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get categoryMusic;

  /// No description provided for @categoryAmbience.
  ///
  /// In en, this message translates to:
  /// **'Ambience'**
  String get categoryAmbience;

  /// No description provided for @pleaseEnterChapterTitle.
  ///
  /// In en, this message translates to:
  /// **'Please enter chapter title'**
  String get pleaseEnterChapterTitle;

  /// No description provided for @pleaseRecordAudio.
  ///
  /// In en, this message translates to:
  /// **'Please record audio'**
  String get pleaseRecordAudio;

  /// No description provided for @paragraph.
  ///
  /// In en, this message translates to:
  /// **'Paragraph'**
  String get paragraph;

  /// No description provided for @noPendingNarrations.
  ///
  /// In en, this message translates to:
  /// **'No pending narrations'**
  String get noPendingNarrations;

  /// No description provided for @effectsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} effects'**
  String effectsCount(int count);

  /// No description provided for @studioGain.
  ///
  /// In en, this message translates to:
  /// **'Gain'**
  String get studioGain;

  /// No description provided for @studioReverb.
  ///
  /// In en, this message translates to:
  /// **'Reverb'**
  String get studioReverb;

  /// No description provided for @studioNoiseReduction.
  ///
  /// In en, this message translates to:
  /// **'Noise Reduction'**
  String get studioNoiseReduction;

  /// No description provided for @micSettings.
  ///
  /// In en, this message translates to:
  /// **'Mic Settings'**
  String get micSettings;

  /// No description provided for @waveform.
  ///
  /// In en, this message translates to:
  /// **'Waveform'**
  String get waveform;

  /// No description provided for @fromYourVoice.
  ///
  /// In en, this message translates to:
  /// **'From Your Voice'**
  String get fromYourVoice;

  /// No description provided for @listenNow.
  ///
  /// In en, this message translates to:
  /// **'Listen Now'**
  String get listenNow;

  /// No description provided for @minutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get minutes;

  /// No description provided for @effectPiano.
  ///
  /// In en, this message translates to:
  /// **'Piano'**
  String get effectPiano;

  /// No description provided for @speed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get speed;

  /// No description provided for @likeVerb.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get likeVerb;

  /// No description provided for @studioRecording.
  ///
  /// In en, this message translates to:
  /// **'Recording'**
  String get studioRecording;

  /// No description provided for @studioPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get studioPaused;

  /// No description provided for @studioResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get studioResume;

  /// No description provided for @studioStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get studioStop;

  /// No description provided for @studioTrimStart.
  ///
  /// In en, this message translates to:
  /// **'Trim Start'**
  String get studioTrimStart;

  /// No description provided for @studioTrimEnd.
  ///
  /// In en, this message translates to:
  /// **'Trim End'**
  String get studioTrimEnd;

  /// No description provided for @studioDeleteSegment.
  ///
  /// In en, this message translates to:
  /// **'Delete Segment'**
  String get studioDeleteSegment;

  /// No description provided for @studioNoiseRemoval.
  ///
  /// In en, this message translates to:
  /// **'Noise Removal'**
  String get studioNoiseRemoval;

  /// No description provided for @studioAudioCleaning.
  ///
  /// In en, this message translates to:
  /// **'Audio Cleaning'**
  String get studioAudioCleaning;

  /// No description provided for @studioEffectsLibrary.
  ///
  /// In en, this message translates to:
  /// **'Effects Library'**
  String get studioEffectsLibrary;

  /// No description provided for @authorNote.
  ///
  /// In en, this message translates to:
  /// **'Author\'s Note'**
  String get authorNote;

  /// No description provided for @listenAuthorNote.
  ///
  /// In en, this message translates to:
  /// **'Listen to Author Note'**
  String get listenAuthorNote;

  /// No description provided for @addToCollection.
  ///
  /// In en, this message translates to:
  /// **'Add to Collection'**
  String get addToCollection;

  /// No description provided for @createCollection.
  ///
  /// In en, this message translates to:
  /// **'Create Collection'**
  String get createCollection;

  /// No description provided for @collectionName.
  ///
  /// In en, this message translates to:
  /// **'Collection Name'**
  String get collectionName;

  /// No description provided for @myCollections.
  ///
  /// In en, this message translates to:
  /// **'My Collections'**
  String get myCollections;

  /// No description provided for @readyToRecord.
  ///
  /// In en, this message translates to:
  /// **'Ready to Record'**
  String get readyToRecord;

  /// No description provided for @script.
  ///
  /// In en, this message translates to:
  /// **'Script'**
  String get script;

  /// No description provided for @autoScroll.
  ///
  /// In en, this message translates to:
  /// **'Auto Scroll'**
  String get autoScroll;

  /// No description provided for @discardRecordingTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard Recording'**
  String get discardRecordingTitle;

  /// No description provided for @discardRecordingDesc.
  ///
  /// In en, this message translates to:
  /// **'Discard Recording Description'**
  String get discardRecordingDesc;

  /// No description provided for @uploadSuccess.
  ///
  /// In en, this message translates to:
  /// **'Upload Success'**
  String get uploadSuccess;

  /// No description provided for @uploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Upload Failed'**
  String uploadFailed(String error);

  /// No description provided for @narrationPublishedTitle.
  ///
  /// In en, this message translates to:
  /// **'Narration Published'**
  String get narrationPublishedTitle;

  /// No description provided for @narrationPublishedDesc.
  ///
  /// In en, this message translates to:
  /// **'Narration Published Description'**
  String get narrationPublishedDesc;

  /// No description provided for @micPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Microphone permission required'**
  String get micPermissionRequired;

  /// No description provided for @giftLabel.
  ///
  /// In en, this message translates to:
  /// **'Gift Label'**
  String get giftLabel;

  /// No description provided for @bookmark.
  ///
  /// In en, this message translates to:
  /// **'Bookmark'**
  String get bookmark;

  /// No description provided for @bookmarkAdded.
  ///
  /// In en, this message translates to:
  /// **'Bookmark added'**
  String get bookmarkAdded;

  /// No description provided for @bookmarkRemoved.
  ///
  /// In en, this message translates to:
  /// **'Bookmark removed'**
  String get bookmarkRemoved;

  /// No description provided for @selectGift.
  ///
  /// In en, this message translates to:
  /// **'Select Gift'**
  String get selectGift;

  /// No description provided for @giftSent.
  ///
  /// In en, this message translates to:
  /// **'Gift sent to: {name}'**
  String giftSent(String name);

  /// No description provided for @premiumListening.
  ///
  /// In en, this message translates to:
  /// **'Premium Listening'**
  String get premiumListening;

  /// No description provided for @noCollectionsYet.
  ///
  /// In en, this message translates to:
  /// **'No collections yet.'**
  String get noCollectionsYet;

  /// No description provided for @createFirstCollection.
  ///
  /// In en, this message translates to:
  /// **'Create your first collection!'**
  String get createFirstCollection;

  /// No description provided for @storiesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} stories'**
  String storiesCount(int count);

  /// No description provided for @addedToCollection.
  ///
  /// In en, this message translates to:
  /// **'Added to collection'**
  String get addedToCollection;

  /// No description provided for @removedFromCollection.
  ///
  /// In en, this message translates to:
  /// **'Removed from collection'**
  String get removedFromCollection;

  /// No description provided for @reviewRecording.
  ///
  /// In en, this message translates to:
  /// **'Review Recording'**
  String get reviewRecording;

  /// No description provided for @rerecord.
  ///
  /// In en, this message translates to:
  /// **'Rerecord'**
  String get rerecord;

  /// No description provided for @exitRecordingTitle.
  ///
  /// In en, this message translates to:
  /// **'Exit Recording'**
  String get exitRecordingTitle;

  /// No description provided for @exitRecordingMessage.
  ///
  /// In en, this message translates to:
  /// **'Exit Recording Message'**
  String get exitRecordingMessage;

  /// No description provided for @effectAdded.
  ///
  /// In en, this message translates to:
  /// **'Effect Added'**
  String get effectAdded;

  /// No description provided for @cutRegions.
  ///
  /// In en, this message translates to:
  /// **'Cut Regions'**
  String get cutRegions;

  /// No description provided for @recording.
  ///
  /// In en, this message translates to:
  /// **'Recording'**
  String get recording;

  /// No description provided for @ready.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get ready;

  /// No description provided for @voiceNote.
  ///
  /// In en, this message translates to:
  /// **'Voice Note'**
  String get voiceNote;

  /// No description provided for @ecoCancellation.
  ///
  /// In en, this message translates to:
  /// **'Eco Cancellation'**
  String get ecoCancellation;

  /// No description provided for @audioCompression.
  ///
  /// In en, this message translates to:
  /// **'Audio Compression'**
  String get audioCompression;

  /// No description provided for @scriptReading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get scriptReading;

  /// No description provided for @scriptWriting.
  ///
  /// In en, this message translates to:
  /// **'Writing'**
  String get scriptWriting;

  /// No description provided for @scriptWritingHint.
  ///
  /// In en, this message translates to:
  /// **'Script Writing Hint'**
  String get scriptWritingHint;

  /// No description provided for @enterScriptHint.
  ///
  /// In en, this message translates to:
  /// **'Enter Script Hint'**
  String get enterScriptHint;

  /// No description provided for @audioEditor.
  ///
  /// In en, this message translates to:
  /// **'Audio Editor'**
  String get audioEditor;

  /// No description provided for @trimAudio.
  ///
  /// In en, this message translates to:
  /// **'Trim Audio'**
  String get trimAudio;

  /// No description provided for @audioEffects.
  ///
  /// In en, this message translates to:
  /// **'Audio Effects'**
  String get audioEffects;

  /// No description provided for @fadeEffects.
  ///
  /// In en, this message translates to:
  /// **'Fade Effects'**
  String get fadeEffects;

  /// No description provided for @backgroundMusic.
  ///
  /// In en, this message translates to:
  /// **'Background Music'**
  String get backgroundMusic;

  /// No description provided for @noiseReduction.
  ///
  /// In en, this message translates to:
  /// **'Noise Reduction'**
  String get noiseReduction;

  /// No description provided for @bassBoost.
  ///
  /// In en, this message translates to:
  /// **'Bass Boost'**
  String get bassBoost;

  /// No description provided for @reverb.
  ///
  /// In en, this message translates to:
  /// **'Reverb'**
  String get reverb;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @applyChanges.
  ///
  /// In en, this message translates to:
  /// **'Apply Changes'**
  String get applyChanges;

  /// No description provided for @bgMusicRain.
  ///
  /// In en, this message translates to:
  /// **'Rain'**
  String get bgMusicRain;

  /// No description provided for @bgMusicForest.
  ///
  /// In en, this message translates to:
  /// **'Forest'**
  String get bgMusicForest;

  /// No description provided for @bgMusicPiano.
  ///
  /// In en, this message translates to:
  /// **'piano'**
  String get bgMusicPiano;

  /// No description provided for @bgMusicLofi.
  ///
  /// In en, this message translates to:
  /// **'Lofi'**
  String get bgMusicLofi;

  /// No description provided for @bgMusicOcean.
  ///
  /// In en, this message translates to:
  /// **'Ocean'**
  String get bgMusicOcean;

  /// No description provided for @bgMusicCafe.
  ///
  /// In en, this message translates to:
  /// **'Cafe'**
  String get bgMusicCafe;

  /// No description provided for @equalizer.
  ///
  /// In en, this message translates to:
  /// **'Equalizer'**
  String get equalizer;

  /// No description provided for @bass.
  ///
  /// In en, this message translates to:
  /// **'Bass'**
  String get bass;

  /// No description provided for @treble.
  ///
  /// In en, this message translates to:
  /// **'Treble'**
  String get treble;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @addBookmark.
  ///
  /// In en, this message translates to:
  /// **'Add Bookmark'**
  String get addBookmark;

  /// No description provided for @bookmarks.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get bookmarks;

  /// No description provided for @noBookmarks.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks yet.'**
  String get noBookmarks;

  /// No description provided for @downloadForOffline.
  ///
  /// In en, this message translates to:
  /// **'Download Offline'**
  String get downloadForOffline;

  /// No description provided for @downloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading...'**
  String get downloading;

  /// No description provided for @deleteDownload.
  ///
  /// In en, this message translates to:
  /// **'Delete Download'**
  String get deleteDownload;

  /// No description provided for @deleteDownloadConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete Download Confirm'**
  String get deleteDownloadConfirm;

  /// No description provided for @shareAtTime.
  ///
  /// In en, this message translates to:
  /// **'Share at Time'**
  String get shareAtTime;

  /// No description provided for @searchWord.
  ///
  /// In en, this message translates to:
  /// **'Search Word'**
  String get searchWord;

  /// No description provided for @chapterTitle.
  ///
  /// In en, this message translates to:
  /// **'Chapter Title'**
  String get chapterTitle;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @maxDistance.
  ///
  /// In en, this message translates to:
  /// **'Max Distance'**
  String get maxDistance;

  /// No description provided for @defaultUserName.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get defaultUserName;

  /// No description provided for @insufficientCoinsForSuperLike.
  ///
  /// In en, this message translates to:
  /// **'Insufficient coins for Editor\'s Choice!'**
  String get insufficientCoinsForSuperLike;

  /// No description provided for @km.
  ///
  /// In en, this message translates to:
  /// **'km'**
  String get km;

  /// No description provided for @storyNotFound.
  ///
  /// In en, this message translates to:
  /// **'Story not found'**
  String get storyNotFound;

  /// No description provided for @continueListening.
  ///
  /// In en, this message translates to:
  /// **'Continue Listening'**
  String get continueListening;

  /// No description provided for @continueReadingPrefix.
  ///
  /// In en, this message translates to:
  /// **'Where you left: '**
  String get continueReadingPrefix;

  /// No description provided for @startListening.
  ///
  /// In en, this message translates to:
  /// **'START LISTENING'**
  String get startListening;

  /// No description provided for @minutesAbbr.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get minutesAbbr;

  /// No description provided for @audioNote.
  ///
  /// In en, this message translates to:
  /// **'Audio Note'**
  String get audioNote;

  /// No description provided for @commentAction.
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get commentAction;

  /// No description provided for @commentNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'New Comment on Your Story! ✍️'**
  String get commentNotificationTitle;

  /// No description provided for @quoteCommentNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'{username} commented on a quote: \"{comment}\"'**
  String quoteCommentNotificationBody(String username, String comment);

  /// No description provided for @tokenError.
  ///
  /// In en, this message translates to:
  /// **'Token info unavailable.'**
  String get tokenError;

  /// No description provided for @socialLikeNotifTitle.
  ///
  /// In en, this message translates to:
  /// **'New Like'**
  String get socialLikeNotifTitle;

  /// No description provided for @socialLikeNotifBody.
  ///
  /// In en, this message translates to:
  /// **'{name} liked your post: \"{postSnippet}\"'**
  String socialLikeNotifBody(String name, String postSnippet);

  /// No description provided for @socialCommentNotifTitle.
  ///
  /// In en, this message translates to:
  /// **'New Reply'**
  String get socialCommentNotifTitle;

  /// No description provided for @socialCommentNotifBody.
  ///
  /// In en, this message translates to:
  /// **'{name} replied to your post: \"{commentText}\"'**
  String socialCommentNotifBody(String name, String commentText);

  /// No description provided for @socialQuoteNotifTitle.
  ///
  /// In en, this message translates to:
  /// **'Quoted'**
  String get socialQuoteNotifTitle;

  /// No description provided for @socialQuoteNotifBody.
  ///
  /// In en, this message translates to:
  /// **'{name} quoted your post: \"{quoteText}\"'**
  String socialQuoteNotifBody(String name, String quoteText);

  /// No description provided for @socialRepostNotifTitle.
  ///
  /// In en, this message translates to:
  /// **'Reposted'**
  String get socialRepostNotifTitle;

  /// No description provided for @socialRepostNotifBody.
  ///
  /// In en, this message translates to:
  /// **'{name} reposted your post.'**
  String socialRepostNotifBody(String name);

  /// No description provided for @codexCoinRateTR.
  ///
  /// In en, this message translates to:
  /// **'1 Codex Coin = 3.00 TL'**
  String get codexCoinRateTR;

  /// No description provided for @codexCoinRateUSD.
  ///
  /// In en, this message translates to:
  /// **'1 Codex Coin = 0.20'**
  String get codexCoinRateUSD;

  /// No description provided for @codexCoinLabel.
  ///
  /// In en, this message translates to:
  /// **'amount CODEX COIN'**
  String codexCoinLabel(int amount);

  /// No description provided for @adminPanelSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Management and settings'**
  String get adminPanelSubtitle;

  /// No description provided for @loginRequired.
  ///
  /// In en, this message translates to:
  /// **'Please login'**
  String get loginRequired;

  /// No description provided for @noDrafts.
  ///
  /// In en, this message translates to:
  /// **'No drafts found.'**
  String get noDrafts;

  /// No description provided for @defaultShareText.
  ///
  /// In en, this message translates to:
  /// **'Quote from Codex stories...'**
  String get defaultShareText;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get requiredField;

  /// No description provided for @passwordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordMismatch;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @postUpdated.
  ///
  /// In en, this message translates to:
  /// **'Post updated!'**
  String get postUpdated;

  /// No description provided for @commentDeleted.
  ///
  /// In en, this message translates to:
  /// **'Comment deleted!'**
  String get commentDeleted;

  /// No description provided for @editComment.
  ///
  /// In en, this message translates to:
  /// **'Edit Comment'**
  String get editComment;

  /// No description provided for @commentUpdated.
  ///
  /// In en, this message translates to:
  /// **'Comment updated!'**
  String get commentUpdated;

  /// No description provided for @userBlockedYou.
  ///
  /// In en, this message translates to:
  /// **'This user blocked you'**
  String get userBlockedYou;

  /// No description provided for @unblock.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get unblock;

  /// No description provided for @premiumSubscription.
  ///
  /// In en, this message translates to:
  /// **'Codex Premium'**
  String get premiumSubscription;

  /// No description provided for @premiumActive.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE'**
  String get premiumActive;

  /// No description provided for @premiumFeatureNoAds.
  ///
  /// In en, this message translates to:
  /// **'Ad-free experience'**
  String get premiumFeatureNoAds;

  /// No description provided for @premiumFeatureMonthlyCoins.
  ///
  /// In en, this message translates to:
  /// **'45 Codex Coins every month'**
  String get premiumFeatureMonthlyCoins;

  /// No description provided for @premiumFeatureBadge.
  ///
  /// In en, this message translates to:
  /// **'Exclusive premium badge'**
  String get premiumFeatureBadge;

  /// No description provided for @premiumExpiryDate.
  ///
  /// In en, this message translates to:
  /// **'Expires: {date}'**
  String premiumExpiryDate(String date);

  /// No description provided for @purchaseButton.
  ///
  /// In en, this message translates to:
  /// **'Purchase'**
  String get purchaseButton;

  /// No description provided for @restorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore Purchases'**
  String get restorePurchases;

  /// No description provided for @coinPackageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Codex Coin Package'**
  String get coinPackageSubtitle;

  /// No description provided for @premiumActivated.
  ///
  /// In en, this message translates to:
  /// **'Premium membership activated! 🎉'**
  String get premiumActivated;

  /// No description provided for @giftReceivedTitle.
  ///
  /// In en, this message translates to:
  /// **'Gift Received! 🎁'**
  String get giftReceivedTitle;

  /// No description provided for @giftReceivedBody.
  ///
  /// In en, this message translates to:
  /// **'{senderName} sent you {amount} Coins for \'{storyTitle}\'!'**
  String giftReceivedBody(String senderName, String storyTitle, int amount);

  /// No description provided for @giftSentTitle.
  ///
  /// In en, this message translates to:
  /// **'Gift Sent ✅'**
  String get giftSentTitle;

  /// No description provided for @giftSentBody.
  ///
  /// In en, this message translates to:
  /// **'You sent {amount} Coins to author {authorName}.'**
  String giftSentBody(String authorName, int amount);

  /// No description provided for @premiumActiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Premium Active! 🌟'**
  String get premiumActiveTitle;

  /// No description provided for @premiumActiveBody.
  ///
  /// In en, this message translates to:
  /// **'Your Codex Premium membership is successfully activated. Thanks!'**
  String get premiumActiveBody;

  /// No description provided for @coinsLoadedTitle.
  ///
  /// In en, this message translates to:
  /// **'Coins Loaded 💰'**
  String get coinsLoadedTitle;

  /// No description provided for @coinsLoadedBody.
  ///
  /// In en, this message translates to:
  /// **'{amount} Coins added to your account. Happy reading!'**
  String coinsLoadedBody(int amount);

  /// No description provided for @editorsChoiceDesc.
  ///
  /// In en, this message translates to:
  /// **'Must-reads, definitely check out'**
  String get editorsChoiceDesc;

  /// No description provided for @channels.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get channels;

  /// No description provided for @createChannel.
  ///
  /// In en, this message translates to:
  /// **'Create Channel'**
  String get createChannel;

  /// No description provided for @channelDesc.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get channelDesc;

  /// No description provided for @channelNameHint.
  ///
  /// In en, this message translates to:
  /// **'Ex: Book Club'**
  String get channelNameHint;

  /// No description provided for @joinChannel.
  ///
  /// In en, this message translates to:
  /// **'Join Channel'**
  String get joinChannel;

  /// No description provided for @channelMembers.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get channelMembers;

  /// No description provided for @noChannels.
  ///
  /// In en, this message translates to:
  /// **'No channels yet. Create one!'**
  String get noChannels;

  /// No description provided for @createChannelTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Channel'**
  String get createChannelTitle;

  /// No description provided for @noPinnedMessages.
  ///
  /// In en, this message translates to:
  /// **'No pinned messages.'**
  String get noPinnedMessages;

  /// No description provided for @pinnedBy.
  ///
  /// In en, this message translates to:
  /// **'Pinned by {senderName}'**
  String pinnedBy(String senderName);

  /// No description provided for @slowModeActive.
  ///
  /// In en, this message translates to:
  /// **'Slow mode active. Please wait {seconds}s.'**
  String slowModeActive(int seconds);

  /// No description provided for @uploadingMedia.
  ///
  /// In en, this message translates to:
  /// **'Uploading media...'**
  String get uploadingMedia;

  /// No description provided for @shareImage.
  ///
  /// In en, this message translates to:
  /// **'Share Image'**
  String get shareImage;

  /// No description provided for @shareVideo.
  ///
  /// In en, this message translates to:
  /// **'Share Video'**
  String get shareVideo;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @moderationSettings.
  ///
  /// In en, this message translates to:
  /// **'Moderation Settings'**
  String get moderationSettings;

  /// No description provided for @slowMode.
  ///
  /// In en, this message translates to:
  /// **'Slow Mode'**
  String get slowMode;

  /// No description provided for @slowModeCooldownDesc.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s wait time between messages'**
  String slowModeCooldownDesc(int seconds);

  /// No description provided for @selectDuration.
  ///
  /// In en, this message translates to:
  /// **'Select duration'**
  String get selectDuration;

  /// No description provided for @userMutedFor.
  ///
  /// In en, this message translates to:
  /// **'User muted for {duration}'**
  String userMutedFor(String duration);

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProfile;

  /// No description provided for @promoteToAdmin.
  ///
  /// In en, this message translates to:
  /// **'Promote to Admin'**
  String get promoteToAdmin;

  /// No description provided for @demoteAdmin.
  ///
  /// In en, this message translates to:
  /// **'Remove Admin'**
  String get demoteAdmin;

  /// No description provided for @muteUser.
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get muteUser;

  /// No description provided for @kick.
  ///
  /// In en, this message translates to:
  /// **'Kick'**
  String get kick;

  /// No description provided for @ban.
  ///
  /// In en, this message translates to:
  /// **'Ban'**
  String get ban;

  /// No description provided for @unpinMessage.
  ///
  /// In en, this message translates to:
  /// **'Unpin Message'**
  String get unpinMessage;

  /// No description provided for @pinMessage.
  ///
  /// In en, this message translates to:
  /// **'Pin Message'**
  String get pinMessage;

  /// No description provided for @welcomeToRoom.
  ///
  /// In en, this message translates to:
  /// **'Welcome to # {roomName} room!'**
  String welcomeToRoom(String roomName);

  /// No description provided for @startConversation.
  ///
  /// In en, this message translates to:
  /// **'Start conversation.'**
  String get startConversation;

  /// No description provided for @typeToSearch.
  ///
  /// In en, this message translates to:
  /// **'Type to search'**
  String get typeToSearch;

  /// No description provided for @noResultsFor.
  ///
  /// In en, this message translates to:
  /// **'No results for \"{query}\"'**
  String noResultsFor(String query);

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @oldPassword.
  ///
  /// In en, this message translates to:
  /// **'Old Password'**
  String get oldPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password required'**
  String get passwordRequired;

  /// No description provided for @incorrectPassword.
  ///
  /// In en, this message translates to:
  /// **'Incorrect Password'**
  String get incorrectPassword;

  /// No description provided for @passwordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Password updated successfully'**
  String get passwordUpdated;

  /// No description provided for @enterRoomPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter Password for #{roomName}'**
  String enterRoomPassword(String roomName);

  /// No description provided for @textChannels.
  ///
  /// In en, this message translates to:
  /// **'TEXT CHANNELS'**
  String get textChannels;

  /// No description provided for @createTextChannel.
  ///
  /// In en, this message translates to:
  /// **'Create Text Channel'**
  String get createTextChannel;

  /// No description provided for @textChannel.
  ///
  /// In en, this message translates to:
  /// **'Text Channel'**
  String get textChannel;

  /// No description provided for @lockedChannel.
  ///
  /// In en, this message translates to:
  /// **'Locked Channel (Encrypted)'**
  String get lockedChannel;

  /// No description provided for @editChannel.
  ///
  /// In en, this message translates to:
  /// **'Edit Channel'**
  String get editChannel;

  /// No description provided for @channelDescription.
  ///
  /// In en, this message translates to:
  /// **'Channel Description'**
  String get channelDescription;

  /// No description provided for @members.
  ///
  /// In en, this message translates to:
  /// **'MEMBERS'**
  String get members;

  /// No description provided for @online.
  ///
  /// In en, this message translates to:
  /// **'ONLINE'**
  String get online;

  /// No description provided for @offline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offline;

  /// No description provided for @owner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get owner;

  /// No description provided for @admin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get admin;

  /// No description provided for @slowModeDesc.
  ///
  /// In en, this message translates to:
  /// **'Members can send message every {seconds} seconds.'**
  String slowModeDesc(int seconds);

  /// No description provided for @channelCreated.
  ///
  /// In en, this message translates to:
  /// **'Channel created successfully'**
  String get channelCreated;

  /// No description provided for @channelDeleted.
  ///
  /// In en, this message translates to:
  /// **'Channel deleted'**
  String get channelDeleted;

  /// No description provided for @deleteChannelConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this channel? Cannot be undone.'**
  String get deleteChannelConfirm;

  /// No description provided for @leaveChannelConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to leave this channel?'**
  String get leaveChannelConfirm;

  /// No description provided for @messagePinned.
  ///
  /// In en, this message translates to:
  /// **'Message pinned'**
  String get messagePinned;

  /// No description provided for @messageUnpinned.
  ///
  /// In en, this message translates to:
  /// **'Message unpinned'**
  String get messageUnpinned;

  /// No description provided for @searchChannels.
  ///
  /// In en, this message translates to:
  /// **'Search Channels'**
  String get searchChannels;

  /// No description provided for @searchMembers.
  ///
  /// In en, this message translates to:
  /// **'Search Members'**
  String get searchMembers;

  /// No description provided for @noMembers.
  ///
  /// In en, this message translates to:
  /// **'No members found'**
  String get noMembers;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @copyText.
  ///
  /// In en, this message translates to:
  /// **'Copy Text'**
  String get copyText;

  /// No description provided for @readingListCreated.
  ///
  /// In en, this message translates to:
  /// **'Reading list created'**
  String get readingListCreated;

  /// No description provided for @readingListDeleted.
  ///
  /// In en, this message translates to:
  /// **'Reading list deleted'**
  String get readingListDeleted;

  /// No description provided for @addToReadingList.
  ///
  /// In en, this message translates to:
  /// **'Add to Reading List'**
  String get addToReadingList;

  /// No description provided for @createReadingList.
  ///
  /// In en, this message translates to:
  /// **'Create Reading List'**
  String get createReadingList;

  /// No description provided for @publicList.
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get publicList;

  /// No description provided for @privateList.
  ///
  /// In en, this message translates to:
  /// **'Private List'**
  String get privateList;

  /// No description provided for @emptyReadingList.
  ///
  /// In en, this message translates to:
  /// **'This reading list is empty'**
  String get emptyReadingList;

  /// No description provided for @join.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get join;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get required;

  /// No description provided for @closeSearch.
  ///
  /// In en, this message translates to:
  /// **'Close Search'**
  String get closeSearch;

  /// No description provided for @readingListShareMessage.
  ///
  /// In en, this message translates to:
  /// **'Check out reading list \'{listName}\' I made on Codex! Contains {count} great stories.'**
  String readingListShareMessage(String listName, int count);

  /// No description provided for @readingListShareSubject.
  ///
  /// In en, this message translates to:
  /// **'My Codex Reading List: {listName}'**
  String readingListShareSubject(String listName);

  /// No description provided for @noReadingListsCreated.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t created any lists yet.'**
  String get noReadingListsCreated;

  /// No description provided for @noPublicReadingLists.
  ///
  /// In en, this message translates to:
  /// **'No public lists for this user.'**
  String get noPublicReadingLists;

  /// No description provided for @untitledCollection.
  ///
  /// In en, this message translates to:
  /// **'Untitled Collection'**
  String get untitledCollection;

  /// No description provided for @shareList.
  ///
  /// In en, this message translates to:
  /// **'Share List'**
  String get shareList;

  /// No description provided for @addMembers.
  ///
  /// In en, this message translates to:
  /// **'Add Members'**
  String get addMembers;

  /// No description provided for @broadcastChannel.
  ///
  /// In en, this message translates to:
  /// **'Broadcast Channel'**
  String get broadcastChannel;

  /// No description provided for @broadcastRoom.
  ///
  /// In en, this message translates to:
  /// **'Broadcast Room'**
  String get broadcastRoom;

  /// No description provided for @onlyAdminsCanPostInRoom.
  ///
  /// In en, this message translates to:
  /// **'Only admins can post in this room.'**
  String get onlyAdminsCanPostInRoom;

  /// No description provided for @roomCapacity.
  ///
  /// In en, this message translates to:
  /// **'Room Capacity'**
  String get roomCapacity;

  /// No description provided for @unlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited'**
  String get unlimited;

  /// No description provided for @usersCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Users'**
  String usersCount(int count);

  /// No description provided for @roomFull.
  ///
  /// In en, this message translates to:
  /// **'Room Full'**
  String get roomFull;

  /// No description provided for @joinRoom.
  ///
  /// In en, this message translates to:
  /// **'Join Room'**
  String get joinRoom;

  /// No description provided for @chapterAge.
  ///
  /// In en, this message translates to:
  /// **'Chapter {age}'**
  String chapterAge(String age);

  /// No description provided for @synopsis.
  ///
  /// In en, this message translates to:
  /// **'Synopsis'**
  String get synopsis;

  /// No description provided for @nextBook.
  ///
  /// In en, this message translates to:
  /// **'Next Book'**
  String get nextBook;

  /// No description provided for @currentlyReading.
  ///
  /// In en, this message translates to:
  /// **'Currently Reading'**
  String get currentlyReading;

  /// No description provided for @editorsChoiceAction.
  ///
  /// In en, this message translates to:
  /// **'Editor\'s Choice'**
  String get editorsChoiceAction;

  /// No description provided for @matchScore.
  ///
  /// In en, this message translates to:
  /// **'%{score} Match'**
  String matchScore(int score);

  /// No description provided for @nearby.
  ///
  /// In en, this message translates to:
  /// **'Nearby'**
  String get nearby;

  /// No description provided for @editMatchProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Match Profile'**
  String get editMatchProfile;

  /// No description provided for @photosMax5.
  ///
  /// In en, this message translates to:
  /// **'Photos (Max 6)'**
  String get photosMax5;

  /// No description provided for @booksReadCount.
  ///
  /// In en, this message translates to:
  /// **'Books Read'**
  String get booksReadCount;

  /// No description provided for @favoriteBook.
  ///
  /// In en, this message translates to:
  /// **'Favorite Book'**
  String get favoriteBook;

  /// No description provided for @top10Books.
  ///
  /// In en, this message translates to:
  /// **'Favorite Books'**
  String get top10Books;

  /// No description provided for @bookLabel.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get bookLabel;

  /// No description provided for @favGenresMax5.
  ///
  /// In en, this message translates to:
  /// **'Favorite Genres'**
  String get favGenresMax5;

  /// No description provided for @max5GenresError.
  ///
  /// In en, this message translates to:
  /// **'You can select up to 5 genres'**
  String get max5GenresError;

  /// No description provided for @matchBio.
  ///
  /// In en, this message translates to:
  /// **'Biography'**
  String get matchBio;

  /// No description provided for @matchBioHint.
  ///
  /// In en, this message translates to:
  /// **'Write a short bio for your match profile...'**
  String get matchBioHint;

  /// No description provided for @uploadAtLeastOnePhoto.
  ///
  /// In en, this message translates to:
  /// **'You must upload at least 1 photo'**
  String get uploadAtLeastOnePhoto;

  /// No description provided for @profileSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Profile saved successfully'**
  String get profileSavedSuccess;

  /// No description provided for @favoriteBooks.
  ///
  /// In en, this message translates to:
  /// **'FAVORITE BOOKS'**
  String get favoriteBooks;

  /// No description provided for @removeAdsDescription.
  ///
  /// In en, this message translates to:
  /// **'Get Premium to remove ads!'**
  String get removeAdsDescription;

  /// No description provided for @premiumCTA.
  ///
  /// In en, this message translates to:
  /// **'Check it Out'**
  String get premiumCTA;

  /// No description provided for @reasonSameFavBook.
  ///
  /// In en, this message translates to:
  /// **'Same Favorite Book! 📖'**
  String get reasonSameFavBook;

  /// No description provided for @reasonCommonBooks.
  ///
  /// In en, this message translates to:
  /// **'Common Books: {books}'**
  String reasonCommonBooks(String books);

  /// No description provided for @reasonCommonGenres.
  ///
  /// In en, this message translates to:
  /// **'Common Genres: {genres}'**
  String reasonCommonGenres(String genres);

  /// No description provided for @reasonReadingSameBook.
  ///
  /// In en, this message translates to:
  /// **'Reading the Same Book 📖'**
  String get reasonReadingSameBook;

  /// No description provided for @reasonNewDiscovery.
  ///
  /// In en, this message translates to:
  /// **'Discover Someone New 👋'**
  String get reasonNewDiscovery;

  /// No description provided for @matchScoreCommon.
  ///
  /// In en, this message translates to:
  /// **'Common: {common}'**
  String matchScoreCommon(String common);

  /// No description provided for @initialMatchMessage.
  ///
  /// In en, this message translates to:
  /// **'It\'s a Match! Say Hello 👋'**
  String get initialMatchMessage;

  /// No description provided for @legalDisclosureTitle.
  ///
  /// In en, this message translates to:
  /// **'Legal Information and Disclaimer'**
  String get legalDisclosureTitle;

  /// No description provided for @legalHeaderWarning.
  ///
  /// In en, this message translates to:
  /// **'Please read this legal information carefully before using the Codex platform. Make sure you understand all your rights and responsibilities before engaging in monetization, gifting, purchasing, and subscription activities on the platform.'**
  String get legalHeaderWarning;

  /// No description provided for @legalTableOfContents.
  ///
  /// In en, this message translates to:
  /// **'Table of Contents'**
  String get legalTableOfContents;

  /// No description provided for @legalEarningMechTitle.
  ///
  /// In en, this message translates to:
  /// **'Earning Mechanism'**
  String get legalEarningMechTitle;

  /// No description provided for @legalEarningMechContent.
  ///
  /// In en, this message translates to:
  /// **'1. EARNING MODEL FOR AUTHORS\n\nAs an author on the Codex platform, you can earn revenue through the following methods:\n\n• Locked Chapters: You can mark certain chapters of your story as premium content. Readers pay Coins to read these chapters.\n\n• Tips/Gifts: Readers can send you Coins directly if they enjoy your story.\n\n• Subscription Revenue: Codex Subscriber authors enjoy special benefits and receive a higher share of revenue.\n\n2. IMPORTANT NOTICES\n\n• Your earnings are calculated after platform commission is deducted.\n• There is a minimum withdrawal amount (check settings section).\n• Payment requests are processed within 7-14 business days.\n• Platform management approval may be required.\n\n3. LEGAL RESPONSIBILITY\n\n• You are responsible for your earned income.\n• You must fulfill your tax obligations.\n• Codex serves only as an intermediary platform.'**
  String get legalEarningMechContent;

  /// No description provided for @legalGiftSystemTitle.
  ///
  /// In en, this message translates to:
  /// **'Gift and Tipping System'**
  String get legalGiftSystemTitle;

  /// No description provided for @legalGiftSystemContent.
  ///
  /// In en, this message translates to:
  /// **'1. HOW THE GIFT SYSTEM WORKS\n\nReaders can support their favorite authors by sending Coins:\n\n• Minimum 1 Coin can be sent.\n• There is no maximum gift limit.\n• Sent gifts are NON-REFUNDABLE.\n\n2. FOR AUTHORS\n\n• 30% platform commission is deducted from gifts you receive.\n• The remaining amount is credited to your wallet.\n• You can initiate a withdrawal from your wallet.\n\n3. FOR READERS\n\n• Coin refunds CANNOT be made after sending a gift.\n• If you send a gift to the wrong person, the platform is not responsible.\n• Gift transactions are processed instantly.\n\n4. PLATFORM RESPONSIBILITY\n\n• Codex acts only as an intermediary in gift transactions between users.\n• Contact support team if a technical error occurs after sending a gift.\n• The platform does not guarantee gift refunds under any circumstances.'**
  String get legalGiftSystemContent;

  /// No description provided for @legalLockedContentTitle.
  ///
  /// In en, this message translates to:
  /// **'Locked Content and Purchase Policy'**
  String get legalLockedContentTitle;

  /// No description provided for @legalLockedContentContent.
  ///
  /// In en, this message translates to:
  /// **'1. WHAT IS LOCKED CONTENT?\n\nAuthors can mark certain chapters of their stories as \'Codex Original\'. These chapters:\n\n• Require readers to pay Coins to unlock.\n• Typically cost 5 Coins per chapter (author can adjust).\n• Are permanently accessible once unlocked.\n\n2. PURCHASE RULES\n\n• Locked chapters CANNOT BE REFUNDED after purchase.\n• You have unlimited access to the content.\n• Contact support team if you experience technical issues.\n\n3. COIN USAGE\n\n• Purchase transaction is instantly deducted from your Coin balance.\n• Transaction will not complete if there is insufficient balance.\n• You can use the Store section to purchase Coins.\n\n4. CONTENT QUALITY AND RESPONSIBILITY\n\n• Codex is NOT RESPONSIBLE for the quality of content produced by authors.\n• You can report content complaints to the support team.\n• The platform reserves the right to remove inappropriate content.'**
  String get legalLockedContentContent;

  /// No description provided for @legalSubscriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Subscription and Coin System'**
  String get legalSubscriptionTitle;

  /// No description provided for @legalSubscriptionContent.
  ///
  /// In en, this message translates to:
  /// **'1. CODEX COIN SYSTEM\n\nCoin is Codex platform\'s virtual currency:\n\n• Purchased with real money.\n• Used to unlock locked content.\n• Used to send tips to authors.\n• Coin purchases are NON-REFUNDABLE.\n\n2. PURCHASING COINS\n\n• Purchased through Google Play Store or App Store.\n• Mobile payment, credit card, or other payment methods can be used.\n• Purchased Coins are instantly loaded to your account.\n\n3. SUBSCRIPTION SYSTEM (FOR AUTHORS)\n\nAuthors can apply to become a \'Codex Subscriber Author\':\n\n• Platform management approval is required.\n• Subscriber authors benefit from lower commission rates.\n• Offers special badges and visibility advantages.\n\n4. IMPORTANT WARNINGS\n\n• Coins CANNOT BE CONVERTED to real money (only authors\' earnings can be withdrawn).\n• If you delete your account, unused Coins will NOT BE REFUNDED.\n• Your Coin balance has no expiration date.'**
  String get legalSubscriptionContent;

  /// No description provided for @legalCommissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Platform Commission'**
  String get legalCommissionTitle;

  /// No description provided for @legalCommissionContent.
  ///
  /// In en, this message translates to:
  /// **'1. COMMISSION RATES\n\nThe Codex platform takes commission from the following transactions:\n\n• From locked chapter sales: 30%\n• From tips/gift revenue: 30%\n• These rates may change (users will be notified in advance).\n\n2. COMMISSION CALCULATION\n\nExample:\n• A reader sends 10 Coins as a tip.\n• Platform commission: 3 Coins (30%)\n• Credited to author\'s wallet: 7 Coins\n\n3. WHY IS COMMISSION CHARGED?\n\n• Server costs\n• Application development and maintenance\n• Payment processing fees\n• Customer support and moderation\n• Security and data protection\n\n4. SUBSCRIPTION BENEFITS\n\nCommission rates are lower for Codex Subscriber Authors:\n\n• Standard commission: 30%\n• Subscriber author commission: 20% (can be determined after application)\n\n5. TRANSPARENCY\n\n• You can view commission details from your wallet screen.\n• Net earnings amount is shown for each transaction.'**
  String get legalCommissionContent;

  /// No description provided for @legalDisclaimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Disclaimer'**
  String get legalDisclaimerTitle;

  /// No description provided for @legalDisclaimerContent.
  ///
  /// In en, this message translates to:
  /// **'1. PLATFORM RESPONSIBILITY\n\nThe Codex platform:\n\n• Acts only as an INTERMEDIARY platform between users.\n• Is NOT RESPONSIBLE for content produced by users.\n• Only provides technical infrastructure for financial transactions between users.\n\n2. CONTENT RESPONSIBILITY\n\n• Authors declare that they own the copyrights to the content they produce.\n• Codex is NOT RESPONSIBLE for copyright-infringing content.\n• Reported content is reviewed and removed if necessary.\n\n3. PAYMENT AND FINANCIAL RESPONSIBILITY\n\n• The platform uses third-party services for payment transactions (Google Play, App Store).\n• The terms and conditions of these services apply.\n• Codex is not responsible for technical errors during payment transactions (but provides support).\n\n4. SERVICE INTERRUPTIONS\n\n• The platform may be temporarily out of service due to maintenance or emergencies.\n• Users will be notified in advance when possible.\n• The platform is not responsible for losses due to service interruptions.\n\n5. USER RESPONSIBILITIES\n\n• YOU are responsible for your account security.\n• Do not share your password with anyone.\n• Contact support team immediately in case of unauthorized access.\n\n6. LEGAL WARNINGS\n\n• Platform use is entirely at the user\'s own risk.\n• Codex makes no guarantees (service guarantee, earning guarantee, etc.).\n• The platform reserves the right to make changes as required by legal regulations.'**
  String get legalDisclaimerContent;

  /// No description provided for @legalTaxTitle.
  ///
  /// In en, this message translates to:
  /// **'Tax Responsibility'**
  String get legalTaxTitle;

  /// No description provided for @legalTaxContent.
  ///
  /// In en, this message translates to:
  /// **'1. USER TAX RESPONSIBILITY\n\n⚠️ IMPORTANT: Tax responsibility for ALL INCOME you earn through the Codex platform belongs to YOU.\n\n• The platform does NOT file tax returns on your behalf.\n• You MUST declare your earnings according to your local tax legislation.\n• Codex does NOT provide tax consulting services.\n\n2. INCOME DOCUMENTS\n\n• You can download your transaction history from your wallet screen.\n• These documents can be used for your tax declaration.\n• Contact support team for more detailed document requests.\n\n3. INTERNATIONAL USERS\n\n• You are obligated to comply with your country\'s tax laws.\n• Codex is NOT RESPONSIBLE for international tax regulations.\n• You may need to pay taxes according to the laws of the country where you earn income.\n\n4. TAX LIABILITY\n\n• You may need to become a taxpayer when you exceed a certain income threshold.\n• We recommend consulting your local tax office or a financial advisor on this matter.\n\n5. PLATFORM RECORDS\n\n• Codex may share information with tax authorities when legally required.\n• All your transactions are recorded.\n• Transparent and legal transactions are strongly recommended.\n\n6. RECOMMENDATIONS\n\n• Keep regular income-expense records.\n• Track your earnings in a separate account.\n• Get professional support on tax matters.\n• Fulfill your legal obligations on time.'**
  String get legalTaxContent;

  /// No description provided for @legalRefundTitle.
  ///
  /// In en, this message translates to:
  /// **'Refund Policy'**
  String get legalRefundTitle;

  /// No description provided for @legalRefundContent.
  ///
  /// In en, this message translates to:
  /// **'1. GENERAL REFUND POLICY\n\n⚠️ VERY IMPORTANT: COINS and digital content purchased on the Codex platform are NON-REFUNDABLE.\n\nReasons:\n• Instant delivery of digital content\n• Consumed content cannot be returned\n• Platform operational sustainability\n\n2. NON-REFUNDABLE PRODUCTS\n\n• Purchased Coin packages\n• Unlocked story chapters\n• Sent tips/gifts\n• Used premium features\n\n3. EXCEPTIONAL CASES\n\nYou can request a refund only in the following situations:\n\n• If double payment was made due to technical error\n• If purchase transaction completed but content not delivered\n• If unauthorized transaction made from your account due to unauthorized access\n\n4. REFUND REQUEST PROCESS\n\nIf you have an exceptional situation:\n\n• Contact support team\n• Provide transaction details (date, amount, transaction ID)\n• Send screenshots and evidence\n• Response within 7-14 business days\n\n5. APP STORE / GOOGLE PLAY REFUNDS\n\n• Refund requests for Coin purchases must be made to the relevant store (App Store or Google Play).\n• Codex is subject to these stores\' refund policies.\n• Store policies may vary.\n\n6. OUR WARNING\n\nBefore making a purchase:\n• Carefully check what you are purchasing\n• Verify Coin amount and price\n• Remember that refunds cannot be made\n• Contact support team first if you have questions'**
  String get legalRefundContent;

  /// No description provided for @legalUserRightsTitle.
  ///
  /// In en, this message translates to:
  /// **'User Rights and Data Privacy'**
  String get legalUserRightsTitle;

  /// No description provided for @legalUserRightsContent.
  ///
  /// In en, this message translates to:
  /// **'1. KVKK AND DATA PRIVACY\n\nCodex protects user data under KVKK (Personal Data Protection Law) and GDPR (European General Data Protection Regulation).\n\n• Your personal data is encrypted\n• Not shared with third parties without permission\n• Stored on secure servers\n\n2. USER RIGHTS\n\nYour rights as users:\n\n• Right to access your data\n• Right to request correction of data\n• Right to request deletion of data (\"Right to be Forgotten\")\n• Right to data portability\n• Right to object to automated decision-making processes\n\n3. DATA COLLECTION AND USE\n\nCodex collects the following data:\n\n• Account information (email, username)\n• Profile information (biography, photo)\n• Usage data (reading habits, likes)\n• Transaction history (purchases, earnings)\n\nThis data is used for:\n• Service provision and improvement\n• Personalized recommendation system\n• Security and fraud prevention\n• Fulfilling legal obligations\n\n4. COOKIES\n\n• The platform uses cookies to improve user experience\n• Essential cookies: Required for application functionality\n• Analytics cookies: Used for usage statistics\n• You can manage cookie preferences from settings\n\n5. ACCOUNT DELETION\n\nYou can delete your account at any time:\n\n• Use Settings > Delete Account option\n• Recovery possible within 30 days\n• ALL your data is PERMANENTLY deleted after 30 days\n• Unused Coin balance is NOT REFUNDED\n\n6. DATA SECURITY\n\nCodex protects your data by:\n\n• Using SSL/TLS encryption\n• Conducting regular security audits\n• Monitoring and blocking unauthorized access\n• Regularly applying security updates\n\n7. CONTACT US FOR SUPPORT\n\nFor questions about data privacy or your user rights:\n• In-app support system\n• Email: support@codexapp.com\n• For Privacy Policy: Settings > Privacy Policy\n\n8. POLICY CHANGES\n\n• Codex reserves the right to update this legal information\n• Users will be notified of significant changes\n• Regular review of this page is recommended'**
  String get legalUserRightsContent;

  /// No description provided for @legalFooterText.
  ///
  /// In en, this message translates to:
  /// **'This legal information explains your and the platform\'s rights and responsibilities while using the Codex platform. If you have any questions or concerns, please contact our support team.'**
  String get legalFooterText;

  /// No description provided for @legalLastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last Updated: February 2026'**
  String get legalLastUpdated;

  /// No description provided for @legalAndDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Legal and Disclaimer'**
  String get legalAndDisclaimer;

  /// No description provided for @noBioYet.
  ///
  /// In en, this message translates to:
  /// **'No biography added yet.'**
  String get noBioYet;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get currentPassword;

  /// No description provided for @wrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password is wrong.'**
  String get wrongPassword;

  /// No description provided for @likedYourPost.
  ///
  /// In en, this message translates to:
  /// **'liked your post'**
  String get likedYourPost;

  /// No description provided for @commentedOnYourPost.
  ///
  /// In en, this message translates to:
  /// **'commented on your post'**
  String get commentedOnYourPost;

  /// No description provided for @repliedToYourLine.
  ///
  /// In en, this message translates to:
  /// **'replied to your line'**
  String get repliedToYourLine;

  /// No description provided for @sentYouAGift.
  ///
  /// In en, this message translates to:
  /// **'sent you a gift'**
  String get sentYouAGift;

  /// No description provided for @repostedYourPost.
  ///
  /// In en, this message translates to:
  /// **'reposted your post'**
  String get repostedYourPost;

  /// No description provided for @repliedToYourPost.
  ///
  /// In en, this message translates to:
  /// **'replied to your post'**
  String get repliedToYourPost;

  /// No description provided for @mentionedYou.
  ///
  /// In en, this message translates to:
  /// **'mentioned you'**
  String get mentionedYou;

  /// No description provided for @publishedANewStory.
  ///
  /// In en, this message translates to:
  /// **'published a new story'**
  String get publishedANewStory;

  /// No description provided for @publishedANewChapter.
  ///
  /// In en, this message translates to:
  /// **'published a new chapter'**
  String get publishedANewChapter;

  /// No description provided for @codexChatTitle.
  ///
  /// In en, this message translates to:
  /// **'Chat with Codex'**
  String get codexChatTitle;

  /// No description provided for @codexChatSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Chat with characters'**
  String get codexChatSubtitle;

  /// No description provided for @codexChatBadge.
  ///
  /// In en, this message translates to:
  /// **'AI'**
  String get codexChatBadge;

  /// No description provided for @codexPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing Codex...'**
  String get codexPreparing;

  /// No description provided for @codexActivate.
  ///
  /// In en, this message translates to:
  /// **'Activate Codex'**
  String get codexActivate;

  /// No description provided for @codexLoadingInfo.
  ///
  /// In en, this message translates to:
  /// **'Downloading Codex engine (~2.5 GB). This is a one-time process for fully offline use.'**
  String get codexLoadingInfo;

  /// No description provided for @codexFirstTimeInfo.
  ///
  /// In en, this message translates to:
  /// **'To chat with this character, I need to download the Codex engine to your phone (~2.5 GB). Once downloaded, it works 100% offline.'**
  String get codexFirstTimeInfo;

  /// No description provided for @stopDownload.
  ///
  /// In en, this message translates to:
  /// **'Stop Download'**
  String get stopDownload;

  /// No description provided for @codexOfflineSupport.
  ///
  /// In en, this message translates to:
  /// **'No internet required after download'**
  String get codexOfflineSupport;

  /// No description provided for @poweredByCodex.
  ///
  /// In en, this message translates to:
  /// **'Powered by Codex'**
  String get poweredByCodex;

  /// No description provided for @aboutCodex.
  ///
  /// In en, this message translates to:
  /// **'About Codex'**
  String get aboutCodex;

  /// No description provided for @codexDescription.
  ///
  /// In en, this message translates to:
  /// **'Codex is a proprietary AI engine developed specifically for Codex Story. All processing happens directly on your device.'**
  String get codexDescription;

  /// No description provided for @codexLabelEngine.
  ///
  /// In en, this message translates to:
  /// **'🚀 Engine'**
  String get codexLabelEngine;

  /// No description provided for @codexLabelPrivacy.
  ///
  /// In en, this message translates to:
  /// **'🔒 Privacy'**
  String get codexLabelPrivacy;

  /// No description provided for @codexLabelInternet.
  ///
  /// In en, this message translates to:
  /// **'🌐 Internet'**
  String get codexLabelInternet;

  /// No description provided for @codexLabelChat.
  ///
  /// In en, this message translates to:
  /// **'💬 Chat'**
  String get codexLabelChat;

  /// No description provided for @codexStatusUnlimitedChat.
  ///
  /// In en, this message translates to:
  /// **'Unlimited messaging'**
  String get codexStatusUnlimitedChat;

  /// No description provided for @codexStatusPrivacyInfo.
  ///
  /// In en, this message translates to:
  /// **'Data never leaves device'**
  String get codexStatusPrivacyInfo;

  /// No description provided for @codexStatusNoInternet.
  ///
  /// In en, this message translates to:
  /// **'Not required (Fully offline)'**
  String get codexStatusNoInternet;

  /// No description provided for @codexStatusCheckingDevice.
  ///
  /// In en, this message translates to:
  /// **'Checking device...'**
  String get codexStatusCheckingDevice;

  /// No description provided for @codexStatusCheckingModel.
  ///
  /// In en, this message translates to:
  /// **'Checking model file...'**
  String get codexStatusCheckingModel;

  /// No description provided for @codexStatusLoadingContext.
  ///
  /// In en, this message translates to:
  /// **'Loading chapters and character context...'**
  String get codexStatusLoadingContext;

  /// No description provided for @codexStatusStartingSession.
  ///
  /// In en, this message translates to:
  /// **'Starting character session...'**
  String get codexStatusStartingSession;

  /// No description provided for @codexToChatWith.
  ///
  /// In en, this message translates to:
  /// **'to chat with'**
  String get codexToChatWith;

  /// No description provided for @codexChatHint.
  ///
  /// In en, this message translates to:
  /// **'Talk with {characterName}...'**
  String codexChatHint(String characterName);

  /// No description provided for @codexModelNotReady.
  ///
  /// In en, this message translates to:
  /// **'Model file not found. Please download first.'**
  String get codexModelNotReady;

  /// No description provided for @storyWorldTitle.
  ///
  /// In en, this message translates to:
  /// **'Story World'**
  String get storyWorldTitle;

  /// No description provided for @charactersTab.
  ///
  /// In en, this message translates to:
  /// **'Characters'**
  String get charactersTab;

  /// No description provided for @glossaryTab.
  ///
  /// In en, this message translates to:
  /// **'Glossary'**
  String get glossaryTab;

  /// No description provided for @timelineTab.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get timelineTab;

  /// No description provided for @factionsTab.
  ///
  /// In en, this message translates to:
  /// **'Factions'**
  String get factionsTab;

  /// No description provided for @worldMapTab.
  ///
  /// In en, this message translates to:
  /// **'World Map'**
  String get worldMapTab;

  /// No description provided for @relationMapTab.
  ///
  /// In en, this message translates to:
  /// **'Relation Map'**
  String get relationMapTab;

  /// No description provided for @factionName.
  ///
  /// In en, this message translates to:
  /// **'Faction Name'**
  String get factionName;

  /// No description provided for @factionMotto.
  ///
  /// In en, this message translates to:
  /// **'Motto'**
  String get factionMotto;

  /// No description provided for @factionMottoHint.
  ///
  /// In en, this message translates to:
  /// **'Ex: Unity is strength...'**
  String get factionMottoHint;

  /// No description provided for @factionDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get factionDescription;

  /// No description provided for @factionColor.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get factionColor;

  /// No description provided for @factionMembers.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get factionMembers;

  /// No description provided for @addFaction.
  ///
  /// In en, this message translates to:
  /// **'Add Faction'**
  String get addFaction;

  /// No description provided for @editFaction.
  ///
  /// In en, this message translates to:
  /// **'Edit Faction'**
  String get editFaction;

  /// No description provided for @noFactionsYet.
  ///
  /// In en, this message translates to:
  /// **'No factions added yet.'**
  String get noFactionsYet;

  /// No description provided for @selectMembers.
  ///
  /// In en, this message translates to:
  /// **'Select Members'**
  String get selectMembers;

  /// No description provided for @memberCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Members'**
  String memberCount(int count);

  /// No description provided for @addRelation.
  ///
  /// In en, this message translates to:
  /// **'Add Relation'**
  String get addRelation;

  /// No description provided for @editRelation.
  ///
  /// In en, this message translates to:
  /// **'Edit Relation'**
  String get editRelation;

  /// No description provided for @relationType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get relationType;

  /// No description provided for @relationRomantic.
  ///
  /// In en, this message translates to:
  /// **'❤️ Romantic'**
  String get relationRomantic;

  /// No description provided for @relationEnemy.
  ///
  /// In en, this message translates to:
  /// **'⚔️ Enemy'**
  String get relationEnemy;

  /// No description provided for @relationFamily.
  ///
  /// In en, this message translates to:
  /// **'👨‍👩‍👧 Family'**
  String get relationFamily;

  /// No description provided for @relationAlly.
  ///
  /// In en, this message translates to:
  /// **'🤝 Ally'**
  String get relationAlly;

  /// No description provided for @relationRival.
  ///
  /// In en, this message translates to:
  /// **'🔥 Rival'**
  String get relationRival;

  /// No description provided for @relationMentor.
  ///
  /// In en, this message translates to:
  /// **'🎓 Mentor'**
  String get relationMentor;

  /// No description provided for @relationBetrayal.
  ///
  /// In en, this message translates to:
  /// **'💔 Betrayal'**
  String get relationBetrayal;

  /// No description provided for @relationServant.
  ///
  /// In en, this message translates to:
  /// **'🛡️ Servant'**
  String get relationServant;

  /// No description provided for @relationPolitical.
  ///
  /// In en, this message translates to:
  /// **'🏛️ Political'**
  String get relationPolitical;

  /// No description provided for @relationMysterious.
  ///
  /// In en, this message translates to:
  /// **'❓ Mysterious'**
  String get relationMysterious;

  /// No description provided for @relationDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get relationDescription;

  /// No description provided for @relationStrength.
  ///
  /// In en, this message translates to:
  /// **'Relation Strength'**
  String get relationStrength;

  /// No description provided for @relationDirection.
  ///
  /// In en, this message translates to:
  /// **'Direction'**
  String get relationDirection;

  /// No description provided for @oneWay.
  ///
  /// In en, this message translates to:
  /// **'One Way'**
  String get oneWay;

  /// No description provided for @twoWay.
  ///
  /// In en, this message translates to:
  /// **'Two Way'**
  String get twoWay;

  /// No description provided for @showAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get showAll;

  /// No description provided for @connections.
  ///
  /// In en, this message translates to:
  /// **'connections'**
  String get connections;

  /// No description provided for @noRelationsYet.
  ///
  /// In en, this message translates to:
  /// **'No character relations added yet.'**
  String get noRelationsYet;

  /// No description provided for @selectCharacter.
  ///
  /// In en, this message translates to:
  /// **'Select Character'**
  String get selectCharacter;

  /// No description provided for @fromCharacter.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get fromCharacter;

  /// No description provided for @toCharacter.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get toCharacter;

  /// No description provided for @characterStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get characterStatus;

  /// No description provided for @statusAlive.
  ///
  /// In en, this message translates to:
  /// **'Alive'**
  String get statusAlive;

  /// No description provided for @statusDead.
  ///
  /// In en, this message translates to:
  /// **'Dead'**
  String get statusDead;

  /// No description provided for @statusMissing.
  ///
  /// In en, this message translates to:
  /// **'Missing'**
  String get statusMissing;

  /// No description provided for @statusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get statusUnknown;

  /// No description provided for @firstAppearance.
  ///
  /// In en, this message translates to:
  /// **'First Appearance'**
  String get firstAppearance;

  /// No description provided for @firstAppearanceHint.
  ///
  /// In en, this message translates to:
  /// **'Ex: Chapter 3'**
  String get firstAppearanceHint;

  /// No description provided for @personalityTraits.
  ///
  /// In en, this message translates to:
  /// **'Personality Traits'**
  String get personalityTraits;

  /// No description provided for @addTrait.
  ///
  /// In en, this message translates to:
  /// **'Add Trait'**
  String get addTrait;

  /// No description provided for @traitName.
  ///
  /// In en, this message translates to:
  /// **'Trait Name'**
  String get traitName;

  /// No description provided for @traitNameHint.
  ///
  /// In en, this message translates to:
  /// **'Ex: Courage'**
  String get traitNameHint;

  /// No description provided for @traitValue.
  ///
  /// In en, this message translates to:
  /// **'Value (1-10)'**
  String get traitValue;

  /// No description provided for @characterGallery.
  ///
  /// In en, this message translates to:
  /// **'Character Gallery'**
  String get characterGallery;

  /// No description provided for @addImage.
  ///
  /// In en, this message translates to:
  /// **'Add Image'**
  String get addImage;

  /// No description provided for @characterProfile.
  ///
  /// In en, this message translates to:
  /// **'Character Profile'**
  String get characterProfile;

  /// No description provided for @worldMap.
  ///
  /// In en, this message translates to:
  /// **'World Map'**
  String get worldMap;

  /// No description provided for @uploadMap.
  ///
  /// In en, this message translates to:
  /// **'Upload Map'**
  String get uploadMap;

  /// No description provided for @addPin.
  ///
  /// In en, this message translates to:
  /// **'Add Pin'**
  String get addPin;

  /// No description provided for @editPin.
  ///
  /// In en, this message translates to:
  /// **'Edit Pin'**
  String get editPin;

  /// No description provided for @pinTitle.
  ///
  /// In en, this message translates to:
  /// **'Location Name'**
  String get pinTitle;

  /// No description provided for @pinDescription.
  ///
  /// In en, this message translates to:
  /// **'Location Description'**
  String get pinDescription;

  /// No description provided for @noPinsYet.
  ///
  /// In en, this message translates to:
  /// **'No pins added yet.'**
  String get noPinsYet;

  /// No description provided for @noMapYet.
  ///
  /// In en, this message translates to:
  /// **'No world map uploaded yet.'**
  String get noMapYet;

  /// No description provided for @tapToAddPin.
  ///
  /// In en, this message translates to:
  /// **'Tap on map to add a pin'**
  String get tapToAddPin;

  /// No description provided for @authorControls.
  ///
  /// In en, this message translates to:
  /// **'Author Controls'**
  String get authorControls;

  /// No description provided for @visibilitySettings.
  ///
  /// In en, this message translates to:
  /// **'Visibility Settings'**
  String get visibilitySettings;

  /// No description provided for @hideItem.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get hideItem;

  /// No description provided for @showItem.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get showItem;

  /// No description provided for @spoilerProtection.
  ///
  /// In en, this message translates to:
  /// **'Spoiler Protection'**
  String get spoilerProtection;

  /// No description provided for @visibleAfterChapter.
  ///
  /// In en, this message translates to:
  /// **'Visible after chapter'**
  String get visibleAfterChapter;

  /// No description provided for @worldStats.
  ///
  /// In en, this message translates to:
  /// **'World Stats'**
  String get worldStats;

  /// No description provided for @hiddenItems.
  ///
  /// In en, this message translates to:
  /// **'Hidden Items'**
  String get hiddenItems;

  /// No description provided for @visibleItems.
  ///
  /// In en, this message translates to:
  /// **'Visible Items'**
  String get visibleItems;

  /// No description provided for @exploreWorld.
  ///
  /// In en, this message translates to:
  /// **'Explore World'**
  String get exploreWorld;

  /// No description provided for @worldBuilding.
  ///
  /// In en, this message translates to:
  /// **'World Building'**
  String get worldBuilding;

  /// No description provided for @noContentYet.
  ///
  /// In en, this message translates to:
  /// **'No content added yet.'**
  String get noContentYet;

  /// No description provided for @writeToCreateStory.
  ///
  /// In en, this message translates to:
  /// **'Write to create a story'**
  String get writeToCreateStory;

  /// No description provided for @recordToCreateStory.
  ///
  /// In en, this message translates to:
  /// **'Record to create a story'**
  String get recordToCreateStory;

  /// No description provided for @voiceNoteManagementDesc.
  ///
  /// In en, this message translates to:
  /// **'There is a voice note attached to your story. What would you like to do?'**
  String get voiceNoteManagementDesc;

  /// No description provided for @draftAutoLoaded.
  ///
  /// In en, this message translates to:
  /// **'Draft auto-loaded'**
  String get draftAutoLoaded;

  /// No description provided for @draftFound.
  ///
  /// In en, this message translates to:
  /// **'Draft Found'**
  String get draftFound;

  /// No description provided for @draftRestoreQuestion.
  ///
  /// In en, this message translates to:
  /// **'You have an unsaved draft. Would you like to load it?'**
  String get draftRestoreQuestion;

  /// No description provided for @noDelete.
  ///
  /// In en, this message translates to:
  /// **'No, Delete'**
  String get noDelete;

  /// No description provided for @yesLoad.
  ///
  /// In en, this message translates to:
  /// **'Yes, Load'**
  String get yesLoad;

  /// No description provided for @selectHint.
  ///
  /// In en, this message translates to:
  /// **'Select...'**
  String get selectHint;

  /// No description provided for @currentMembers.
  ///
  /// In en, this message translates to:
  /// **'Current Members'**
  String get currentMembers;

  /// No description provided for @charactersCount.
  ///
  /// In en, this message translates to:
  /// **'count Characters'**
  String get charactersCount;

  /// No description provided for @wordCountLabel.
  ///
  /// In en, this message translates to:
  /// **'count Words'**
  String get wordCountLabel;

  /// No description provided for @overview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overview;

  /// No description provided for @analytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get analytics;

  /// No description provided for @quickLook.
  ///
  /// In en, this message translates to:
  /// **'Quick Look'**
  String get quickLook;

  /// No description provided for @likesNoun.
  ///
  /// In en, this message translates to:
  /// **'Likes'**
  String get likesNoun;

  /// No description provided for @commentsNoun.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get commentsNoun;

  /// No description provided for @libraryNoun.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get libraryNoun;

  /// No description provided for @authorNoteTab.
  ///
  /// In en, this message translates to:
  /// **'Author\'s Note'**
  String get authorNoteTab;

  /// No description provided for @storyTip.
  ///
  /// In en, this message translates to:
  /// **'Story Tip'**
  String get storyTip;

  /// No description provided for @dashboardAuthorNoteDesc.
  ///
  /// In en, this message translates to:
  /// **'Make sure your cover image is high quality. Readers click on attractive covers 40% more.'**
  String get dashboardAuthorNoteDesc;

  /// No description provided for @formatInteractive.
  ///
  /// In en, this message translates to:
  /// **'Interactive Story'**
  String get formatInteractive;

  /// No description provided for @formatStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get formatStandard;

  /// No description provided for @interactiveStoryDesc.
  ///
  /// In en, this message translates to:
  /// **'Create an interactive fiction with branching paths and different endings based on reader choices.'**
  String get interactiveStoryDesc;

  /// No description provided for @standardStoryDesc.
  ///
  /// In en, this message translates to:
  /// **'Traditional linear reading experience written chapter by chapter.'**
  String get standardStoryDesc;

  /// No description provided for @nodes.
  ///
  /// In en, this message translates to:
  /// **'Nodes'**
  String get nodes;

  /// No description provided for @roadmap.
  ///
  /// In en, this message translates to:
  /// **'Roadmap'**
  String get roadmap;

  /// No description provided for @howToWriteInteractive.
  ///
  /// In en, this message translates to:
  /// **'How to Write an Interactive Story?'**
  String get howToWriteInteractive;

  /// No description provided for @howToWriteStep1Title.
  ///
  /// In en, this message translates to:
  /// **'Create Start Node'**
  String get howToWriteStep1Title;

  /// No description provided for @howToWriteStep1Desc.
  ///
  /// In en, this message translates to:
  /// **'The first node you add becomes the story\'s entry point.'**
  String get howToWriteStep1Desc;

  /// No description provided for @howToWriteStep2Title.
  ///
  /// In en, this message translates to:
  /// **'Write Story Text'**
  String get howToWriteStep2Title;

  /// No description provided for @howToWriteStep2Desc.
  ///
  /// In en, this message translates to:
  /// **'Write the paragraphs the reader will see inside the node.'**
  String get howToWriteStep2Desc;

  /// No description provided for @howToWriteStep3Title.
  ///
  /// In en, this message translates to:
  /// **'Add Decision Options'**
  String get howToWriteStep3Title;

  /// No description provided for @howToWriteStep3Desc.
  ///
  /// In en, this message translates to:
  /// **'Add buttons like \'Go left\', \'Go right\' for the reader.'**
  String get howToWriteStep3Desc;

  /// No description provided for @howToWriteStep4Title.
  ///
  /// In en, this message translates to:
  /// **'Link Nodes Together'**
  String get howToWriteStep4Title;

  /// No description provided for @howToWriteStep4Desc.
  ///
  /// In en, this message translates to:
  /// **'Select which node each decision leads to.'**
  String get howToWriteStep4Desc;

  /// No description provided for @howToWriteStep5Title.
  ///
  /// In en, this message translates to:
  /// **'Set End Points'**
  String get howToWriteStep5Title;

  /// No description provided for @howToWriteStep5Desc.
  ///
  /// In en, this message translates to:
  /// **'Mark nodes where the story ends as \'End Point\'.'**
  String get howToWriteStep5Desc;

  /// No description provided for @gotItClose.
  ///
  /// In en, this message translates to:
  /// **'Got it, close'**
  String get gotItClose;

  /// No description provided for @totalNodes.
  ///
  /// In en, this message translates to:
  /// **'Total Nodes'**
  String get totalNodes;

  /// No description provided for @endPoints.
  ///
  /// In en, this message translates to:
  /// **'End Points'**
  String get endPoints;

  /// No description provided for @noChoiceNodes.
  ///
  /// In en, this message translates to:
  /// **'No Choices'**
  String get noChoiceNodes;

  /// No description provided for @unlinkedOptions.
  ///
  /// In en, this message translates to:
  /// **'Unlinked'**
  String get unlinkedOptions;

  /// No description provided for @fullyLinked.
  ///
  /// In en, this message translates to:
  /// **'Fully Linked'**
  String get fullyLinked;

  /// No description provided for @missingLink.
  ///
  /// In en, this message translates to:
  /// **'Missing Link'**
  String get missingLink;

  /// No description provided for @noOptions.
  ///
  /// In en, this message translates to:
  /// **'No Options'**
  String get noOptions;

  /// No description provided for @endNode.
  ///
  /// In en, this message translates to:
  /// **'End Node'**
  String get endNode;

  /// No description provided for @unlinked.
  ///
  /// In en, this message translates to:
  /// **'Unlinked'**
  String get unlinked;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not Set'**
  String get notSet;

  /// No description provided for @nodeOptions.
  ///
  /// In en, this message translates to:
  /// **'Options: {count}'**
  String nodeOptions(int count);

  /// No description provided for @deleteNodeWarning.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this node and its linked options?'**
  String get deleteNodeWarning;

  /// No description provided for @treeStartNode.
  ///
  /// In en, this message translates to:
  /// **'Start Node'**
  String get treeStartNode;

  /// No description provided for @treeNormalNode.
  ///
  /// In en, this message translates to:
  /// **'Regular Node'**
  String get treeNormalNode;

  /// No description provided for @treeEndNode.
  ///
  /// In en, this message translates to:
  /// **'End Node'**
  String get treeEndNode;

  /// No description provided for @treeWarning.
  ///
  /// In en, this message translates to:
  /// **'Missing/Error'**
  String get treeWarning;

  /// No description provided for @routeTo.
  ///
  /// In en, this message translates to:
  /// **'Target: {target}'**
  String routeTo(String target);

  /// No description provided for @nodeEditor.
  ///
  /// In en, this message translates to:
  /// **'Node Editor'**
  String get nodeEditor;

  /// No description provided for @addNode.
  ///
  /// In en, this message translates to:
  /// **'Add New Node'**
  String get addNode;

  /// No description provided for @editNode.
  ///
  /// In en, this message translates to:
  /// **'Edit Node'**
  String get editNode;

  /// No description provided for @nodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Node Title'**
  String get nodeTitle;

  /// No description provided for @nodeContent.
  ///
  /// In en, this message translates to:
  /// **'Story Content'**
  String get nodeContent;

  /// No description provided for @nodeTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Ex: The Dark Forest'**
  String get nodeTitleHint;

  /// No description provided for @nodeContentHint.
  ///
  /// In en, this message translates to:
  /// **'What happens in this part of the story? Describe the scene...'**
  String get nodeContentHint;

  /// No description provided for @nodeIsEnd.
  ///
  /// In en, this message translates to:
  /// **'Is this an END point?'**
  String get nodeIsEnd;

  /// No description provided for @nodeIsEndDesc.
  ///
  /// In en, this message translates to:
  /// **'If selected, no options are given and the story ends here.'**
  String get nodeIsEndDesc;

  /// No description provided for @options.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get options;

  /// No description provided for @addOption.
  ///
  /// In en, this message translates to:
  /// **'Add Option'**
  String get addOption;

  /// No description provided for @optionTextHint.
  ///
  /// In en, this message translates to:
  /// **'Ex: Go deeper into the forest'**
  String get optionTextHint;

  /// No description provided for @targetNodeNotSet.
  ///
  /// In en, this message translates to:
  /// **'Target node not set'**
  String get targetNodeNotSet;

  /// No description provided for @targetNodeSet.
  ///
  /// In en, this message translates to:
  /// **'Target: {target}'**
  String targetNodeSet(String target);

  /// No description provided for @selectTargetNode.
  ///
  /// In en, this message translates to:
  /// **'Select Target Node'**
  String get selectTargetNode;

  /// No description provided for @nodeStartStart.
  ///
  /// In en, this message translates to:
  /// **'Start Over'**
  String get nodeStartStart;

  /// No description provided for @nodeTransitions.
  ///
  /// In en, this message translates to:
  /// **'Step {count}'**
  String nodeTransitions(int count);

  /// No description provided for @decisionRequired.
  ///
  /// In en, this message translates to:
  /// **'Decision Required:'**
  String get decisionRequired;

  /// No description provided for @noOptionForReader.
  ///
  /// In en, this message translates to:
  /// **'No options added for the reader here.'**
  String get noOptionForReader;

  /// No description provided for @optionNotLinked.
  ///
  /// In en, this message translates to:
  /// **'This option is not linked to any node yet!'**
  String get optionNotLinked;

  /// No description provided for @storyEnd.
  ///
  /// In en, this message translates to:
  /// **'THE END'**
  String get storyEnd;

  /// No description provided for @storyEndSteps.
  ///
  /// In en, this message translates to:
  /// **'You reached this ending in {count} steps!'**
  String storyEndSteps(int count);

  /// No description provided for @storyEndChoices.
  ///
  /// In en, this message translates to:
  /// **'Your choices led you to this ending.'**
  String get storyEndChoices;

  /// No description provided for @playAgainDiff.
  ///
  /// In en, this message translates to:
  /// **'Play Again with Different Choices'**
  String get playAgainDiff;

  /// No description provided for @badgeInteractive.
  ///
  /// In en, this message translates to:
  /// **'INTERACTIVE'**
  String get badgeInteractive;

  /// No description provided for @badgeDuet.
  ///
  /// In en, this message translates to:
  /// **'DUET'**
  String get badgeDuet;

  /// No description provided for @badgeAudioBook.
  ///
  /// In en, this message translates to:
  /// **'AUDIOBOOK'**
  String get badgeAudioBook;

  /// No description provided for @likeLoginRequired.
  ///
  /// In en, this message translates to:
  /// **'You need to log in to like.'**
  String get likeLoginRequired;

  /// No description provided for @giftLoginRequired.
  ///
  /// In en, this message translates to:
  /// **'You need to log in to send a gift.'**
  String get giftLoginRequired;

  /// No description provided for @giftSentSuccess.
  ///
  /// In en, this message translates to:
  /// **'{amount} Coins sent to author! Thank you 🎉'**
  String giftSentSuccess(int amount);

  /// No description provided for @giftSentError.
  ///
  /// In en, this message translates to:
  /// **'Failed to send gift: {error}'**
  String giftSentError(String error);

  /// No description provided for @errorOccurred.
  ///
  /// In en, this message translates to:
  /// **'An error occurred: {error}'**
  String errorOccurred(String error);

  /// No description provided for @targetNodeNotFound.
  ///
  /// In en, this message translates to:
  /// **'Target node not found.'**
  String get targetNodeNotFound;

  /// No description provided for @noDataFound.
  ///
  /// In en, this message translates to:
  /// **'No data found.'**
  String get noDataFound;

  /// No description provided for @goBack.
  ///
  /// In en, this message translates to:
  /// **'Go Back'**
  String get goBack;

  /// No description provided for @welcomeUser.
  ///
  /// In en, this message translates to:
  /// **'Welcome, {name}'**
  String welcomeUser(String name);

  /// No description provided for @writeJourneyReady.
  ///
  /// In en, this message translates to:
  /// **'What can you do today on your authorship journey?'**
  String get writeJourneyReady;

  /// No description provided for @coAuthors.
  ///
  /// In en, this message translates to:
  /// **'Co-Authors'**
  String get coAuthors;

  /// No description provided for @addCoAuthor.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addCoAuthor;

  /// No description provided for @noCoAuthorsYet.
  ///
  /// In en, this message translates to:
  /// **'No co-authors yet.'**
  String get noCoAuthorsYet;

  /// No description provided for @searchUserHint.
  ///
  /// In en, this message translates to:
  /// **'Search with username...'**
  String get searchUserHint;

  /// No description provided for @coAuthorInviteTitle.
  ///
  /// In en, this message translates to:
  /// **'Co-Author Invitation'**
  String get coAuthorInviteTitle;

  /// No description provided for @coAuthorInviteBody.
  ///
  /// In en, this message translates to:
  /// **'{senderName} added you as a co-author to the story \'{storyTitle}\'!'**
  String coAuthorInviteBody(String senderName, String storyTitle);

  /// No description provided for @unnamedStory.
  ///
  /// In en, this message translates to:
  /// **'Unnamed Story'**
  String get unnamedStory;

  /// No description provided for @anonymousWriter.
  ///
  /// In en, this message translates to:
  /// **'A writer'**
  String get anonymousWriter;

  /// No description provided for @currentlyEditing.
  ///
  /// In en, this message translates to:
  /// **'Currently editing: {name}'**
  String currentlyEditing(String name);

  /// No description provided for @unnamedCoAuthor.
  ///
  /// In en, this message translates to:
  /// **'Co-Author'**
  String get unnamedCoAuthor;

  /// No description provided for @codexOriginalsFreeChaptersInfo.
  ///
  /// In en, this message translates to:
  /// **'We recommend leaving at least 3 chapters free for Codex Originals. If readers enjoy the first chapters, they will want to purchase the rest of the story.'**
  String get codexOriginalsFreeChaptersInfo;

  /// Text instructing user to swipe up for the next Cody's post
  ///
  /// In en, this message translates to:
  /// **'Swipe up for next Cody\'s'**
  String get swipeUpForNextCody;

  /// No description provided for @featuresSection.
  ///
  /// In en, this message translates to:
  /// **'FEATURES'**
  String get featuresSection;

  /// No description provided for @codexWrapped.
  ///
  /// In en, this message translates to:
  /// **'Codex Wrapped'**
  String get codexWrapped;

  /// No description provided for @codexWrappedDesc.
  ///
  /// In en, this message translates to:
  /// **'Your yearly reading summary'**
  String get codexWrappedDesc;

  /// No description provided for @readingChallenges.
  ///
  /// In en, this message translates to:
  /// **'Reading Challenges'**
  String get readingChallenges;

  /// No description provided for @readingChallengesDesc.
  ///
  /// In en, this message translates to:
  /// **'Set your reading goals'**
  String get readingChallengesDesc;

  /// No description provided for @writingStreak.
  ///
  /// In en, this message translates to:
  /// **'Writing Streak'**
  String get writingStreak;

  /// No description provided for @writingStreakDesc.
  ///
  /// In en, this message translates to:
  /// **'Track your daily writing habit'**
  String get writingStreakDesc;

  /// No description provided for @bookClubs.
  ///
  /// In en, this message translates to:
  /// **'Book Clubs'**
  String get bookClubs;

  /// No description provided for @bookClubsDesc.
  ///
  /// In en, this message translates to:
  /// **'Read and discuss together'**
  String get bookClubsDesc;

  /// No description provided for @writingMarathon.
  ///
  /// In en, this message translates to:
  /// **'Writing Marathon'**
  String get writingMarathon;

  /// No description provided for @writingMarathonDesc.
  ///
  /// In en, this message translates to:
  /// **'NaNoWriMo-style events'**
  String get writingMarathonDesc;

  /// No description provided for @wrappedLoading.
  ///
  /// In en, this message translates to:
  /// **'Summarizing your year...'**
  String get wrappedLoading;

  /// No description provided for @wrappedNoData.
  ///
  /// In en, this message translates to:
  /// **'Not enough data yet'**
  String get wrappedNoData;

  /// No description provided for @wrappedNoDataDesc.
  ///
  /// In en, this message translates to:
  /// **'Keep reading and writing to unlock your Codex Wrapped!'**
  String get wrappedNoDataDesc;

  /// No description provided for @wrappedSwipe.
  ///
  /// In en, this message translates to:
  /// **'Swipe'**
  String get wrappedSwipe;

  /// No description provided for @wrappedYourYear.
  ///
  /// In en, this message translates to:
  /// **'{year} Was Your Year!'**
  String wrappedYourYear(int year);

  /// No description provided for @wrappedStoriesRead.
  ///
  /// In en, this message translates to:
  /// **'stories read'**
  String get wrappedStoriesRead;

  /// No description provided for @wrappedTopGenre.
  ///
  /// In en, this message translates to:
  /// **'Top Genre'**
  String get wrappedTopGenre;

  /// No description provided for @wrappedTopGenreDesc.
  ///
  /// In en, this message translates to:
  /// **'The genre that stole your heart'**
  String get wrappedTopGenreDesc;

  /// No description provided for @wrappedReadingTime.
  ///
  /// In en, this message translates to:
  /// **'Total Reading Time'**
  String get wrappedReadingTime;

  /// No description provided for @wrappedReadingTimeDesc.
  ///
  /// In en, this message translates to:
  /// **'hours spent diving into stories'**
  String get wrappedReadingTimeDesc;

  /// No description provided for @wrappedWordsRead.
  ///
  /// In en, this message translates to:
  /// **'Word Marathon'**
  String get wrappedWordsRead;

  /// No description provided for @wrappedWordsReadDesc.
  ///
  /// In en, this message translates to:
  /// **'words read'**
  String get wrappedWordsReadDesc;

  /// No description provided for @wrappedWriterSoul.
  ///
  /// In en, this message translates to:
  /// **'Writer\'s Soul'**
  String get wrappedWriterSoul;

  /// No description provided for @wrappedWriterSoulDesc.
  ///
  /// In en, this message translates to:
  /// **'words written'**
  String get wrappedWriterSoulDesc;

  /// No description provided for @wrappedPercentile.
  ///
  /// In en, this message translates to:
  /// **'You are in the top {percentile}%!'**
  String wrappedPercentile(int percentile);

  /// No description provided for @wrappedPercentileDesc.
  ///
  /// In en, this message translates to:
  /// **'Among Codex readers'**
  String get wrappedPercentileDesc;

  /// No description provided for @wrappedLongestStreak.
  ///
  /// In en, this message translates to:
  /// **'Longest Streak'**
  String get wrappedLongestStreak;

  /// No description provided for @wrappedLongestStreakDesc.
  ///
  /// In en, this message translates to:
  /// **'consecutive writing days — awesome!'**
  String get wrappedLongestStreakDesc;

  /// No description provided for @quizTitle.
  ///
  /// In en, this message translates to:
  /// **'Which Character Are You?'**
  String get quizTitle;

  /// No description provided for @quizDesc.
  ///
  /// In en, this message translates to:
  /// **'Take the personality quiz!'**
  String get quizDesc;

  /// No description provided for @quizYouAre.
  ///
  /// In en, this message translates to:
  /// **'You are...'**
  String get quizYouAre;

  /// No description provided for @quizShareText.
  ///
  /// In en, this message translates to:
  /// **'I got {name}! Which character are you? #Codex'**
  String quizShareText(String name);

  /// No description provided for @quizChatBtn.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get quizChatBtn;

  /// No description provided for @quoteStudioTitle.
  ///
  /// In en, this message translates to:
  /// **'Quote Card'**
  String get quoteStudioTitle;

  /// No description provided for @quoteStudioShareBtn.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get quoteStudioShareBtn;

  /// No description provided for @quoteCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Quote Card'**
  String get quoteCardTitle;

  /// No description provided for @quoteShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get quoteShare;

  /// No description provided for @challengesTitle.
  ///
  /// In en, this message translates to:
  /// **'Reading Challenges'**
  String get challengesTitle;

  /// No description provided for @challengesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No goals set yet'**
  String get challengesEmpty;

  /// No description provided for @challengesEmptyDesc.
  ///
  /// In en, this message translates to:
  /// **'Set reading goals to boost your motivation!'**
  String get challengesEmptyDesc;

  /// No description provided for @challengesAddGoal.
  ///
  /// In en, this message translates to:
  /// **'Add Goal'**
  String get challengesAddGoal;

  /// No description provided for @challengesPickGoal.
  ///
  /// In en, this message translates to:
  /// **'Pick a Goal'**
  String get challengesPickGoal;

  /// No description provided for @challengesSetTarget.
  ///
  /// In en, this message translates to:
  /// **'Set Your Target'**
  String get challengesSetTarget;

  /// No description provided for @challengesGoalSet.
  ///
  /// In en, this message translates to:
  /// **'Goal set: {target}!'**
  String challengesGoalSet(int target);

  /// No description provided for @challengeYearlyBooks.
  ///
  /// In en, this message translates to:
  /// **'{year} Reading Goal'**
  String challengeYearlyBooks(int year);

  /// No description provided for @challengeGenreExplorer.
  ///
  /// In en, this message translates to:
  /// **'Genre Explorer'**
  String get challengeGenreExplorer;

  /// No description provided for @challengeNewAuthors.
  ///
  /// In en, this message translates to:
  /// **'New Author Discovery'**
  String get challengeNewAuthors;

  /// No description provided for @challengeReadingMarathon.
  ///
  /// In en, this message translates to:
  /// **'Reading Marathon'**
  String get challengeReadingMarathon;

  /// No description provided for @challengeChapterHunter.
  ///
  /// In en, this message translates to:
  /// **'Chapter Hunter'**
  String get challengeChapterHunter;

  /// No description provided for @streakTitle.
  ///
  /// In en, this message translates to:
  /// **'Writing Streak'**
  String get streakTitle;

  /// No description provided for @streakDaysInRow.
  ///
  /// In en, this message translates to:
  /// **'days in a row'**
  String get streakDaysInRow;

  /// No description provided for @streakLongest.
  ///
  /// In en, this message translates to:
  /// **'Longest: {days} days'**
  String streakLongest(int days);

  /// No description provided for @streakCalendar.
  ///
  /// In en, this message translates to:
  /// **'Writing Calendar'**
  String get streakCalendar;

  /// No description provided for @streakDailyGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily Goal'**
  String get streakDailyGoal;

  /// No description provided for @streakRecordStreak.
  ///
  /// In en, this message translates to:
  /// **'Record Streak'**
  String get streakRecordStreak;

  /// No description provided for @streakFreezing.
  ///
  /// In en, this message translates to:
  /// **'Streak is freezing!'**
  String get streakFreezing;

  /// No description provided for @streakFreezingDesc.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t written today. Rescue your streak for 10 coins!'**
  String get streakFreezingDesc;

  /// No description provided for @streakRescue.
  ///
  /// In en, this message translates to:
  /// **'Rescue'**
  String get streakRescue;

  /// No description provided for @streakRescued.
  ///
  /// In en, this message translates to:
  /// **'Streak rescued! 🔥'**
  String get streakRescued;

  /// No description provided for @streakNotEnoughCoins.
  ///
  /// In en, this message translates to:
  /// **'Not enough coins'**
  String get streakNotEnoughCoins;

  /// No description provided for @streakLessLabel.
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get streakLessLabel;

  /// No description provided for @streakMoreLabel.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get streakMoreLabel;

  /// No description provided for @streakWords.
  ///
  /// In en, this message translates to:
  /// **'Words'**
  String get streakWords;

  /// No description provided for @bookClubTitle.
  ///
  /// In en, this message translates to:
  /// **'Book Clubs'**
  String get bookClubTitle;

  /// No description provided for @bookClubDiscover.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get bookClubDiscover;

  /// No description provided for @bookClubMine.
  ///
  /// In en, this message translates to:
  /// **'My Clubs'**
  String get bookClubMine;

  /// No description provided for @bookClubCreate.
  ///
  /// In en, this message translates to:
  /// **'Create Club'**
  String get bookClubCreate;

  /// No description provided for @bookClubJoin.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get bookClubJoin;

  /// No description provided for @bookClubJoined.
  ///
  /// In en, this message translates to:
  /// **'Joined the club! 🎉'**
  String get bookClubJoined;

  /// No description provided for @bookClubCreated.
  ///
  /// In en, this message translates to:
  /// **'Club created! 🎉'**
  String get bookClubCreated;

  /// No description provided for @bookClubNoClubs.
  ///
  /// In en, this message translates to:
  /// **'No clubs yet. Create the first one!'**
  String get bookClubNoClubs;

  /// No description provided for @bookClubNoJoined.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t joined any clubs yet'**
  String get bookClubNoJoined;

  /// No description provided for @bookClubName.
  ///
  /// In en, this message translates to:
  /// **'Club Name'**
  String get bookClubName;

  /// No description provided for @bookClubDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get bookClubDescription;

  /// No description provided for @bookClubStoryId.
  ///
  /// In en, this message translates to:
  /// **'Story ID (optional)'**
  String get bookClubStoryId;

  /// No description provided for @bookClubMembers.
  ///
  /// In en, this message translates to:
  /// **'{count} members'**
  String bookClubMembers(int count);

  /// No description provided for @liveReadingTitle.
  ///
  /// In en, this message translates to:
  /// **'Live Reading'**
  String get liveReadingTitle;

  /// No description provided for @liveLabel.
  ///
  /// In en, this message translates to:
  /// **'LIVE'**
  String get liveLabel;

  /// No description provided for @liveListeners.
  ///
  /// In en, this message translates to:
  /// **'listeners'**
  String get liveListeners;

  /// No description provided for @liveYouAreReading.
  ///
  /// In en, this message translates to:
  /// **'You are reading'**
  String get liveYouAreReading;

  /// No description provided for @liveYouAreListening.
  ///
  /// In en, this message translates to:
  /// **'Listening'**
  String get liveYouAreListening;

  /// No description provided for @liveReading.
  ///
  /// In en, this message translates to:
  /// **'You are reading'**
  String get liveReading;

  /// No description provided for @liveListening.
  ///
  /// In en, this message translates to:
  /// **'Listening'**
  String get liveListening;

  /// No description provided for @liveWriteMsg.
  ///
  /// In en, this message translates to:
  /// **'Write a message...'**
  String get liveWriteMsg;

  /// No description provided for @liveChatHint.
  ///
  /// In en, this message translates to:
  /// **'Type a message...'**
  String get liveChatHint;

  /// No description provided for @liveSessionEnded.
  ///
  /// In en, this message translates to:
  /// **'Session ended'**
  String get liveSessionEnded;

  /// No description provided for @betaReaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Beta Readers'**
  String get betaReaderTitle;

  /// No description provided for @betaReaderInfo.
  ///
  /// In en, this message translates to:
  /// **'Selected readers can read and comment on the chapter before it\'s published. You can select up to 5 people.'**
  String get betaReaderInfo;

  /// No description provided for @betaReaderSend.
  ///
  /// In en, this message translates to:
  /// **'Send ({count})'**
  String betaReaderSend(int count);

  /// No description provided for @betaReaderSent.
  ///
  /// In en, this message translates to:
  /// **'Sent to {count} beta readers! 📬'**
  String betaReaderSent(int count);

  /// No description provided for @betaReaderNoFollowers.
  ///
  /// In en, this message translates to:
  /// **'No followers found'**
  String get betaReaderNoFollowers;

  /// No description provided for @betaInviteTitle.
  ///
  /// In en, this message translates to:
  /// **'📝 Beta Reading Invite'**
  String get betaInviteTitle;

  /// No description provided for @betaInviteBody.
  ///
  /// In en, this message translates to:
  /// **'You\'ve been invited to read \"{storyTitle}\" — {chapterTitle} before it\'s published!'**
  String betaInviteBody(String storyTitle, String chapterTitle);

  /// No description provided for @marathonTitle.
  ///
  /// In en, this message translates to:
  /// **'Writing Marathon'**
  String get marathonTitle;

  /// No description provided for @marathonStyle.
  ///
  /// In en, this message translates to:
  /// **'NaNoWriMo Style'**
  String get marathonStyle;

  /// No description provided for @marathonActiveEvents.
  ///
  /// In en, this message translates to:
  /// **'Active Events'**
  String get marathonActiveEvents;

  /// No description provided for @marathonLeaderboard.
  ///
  /// In en, this message translates to:
  /// **'🏆 Leaderboard'**
  String get marathonLeaderboard;

  /// No description provided for @marathonNoEvents.
  ///
  /// In en, this message translates to:
  /// **'No active events right now'**
  String get marathonNoEvents;

  /// No description provided for @marathonComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Big marathon starts in November!'**
  String get marathonComingSoon;

  /// No description provided for @marathonJoin.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get marathonJoin;

  /// No description provided for @marathonTargetWords.
  ///
  /// In en, this message translates to:
  /// **'Target: {target} words'**
  String marathonTargetWords(int target);

  /// No description provided for @marathonJoined.
  ///
  /// In en, this message translates to:
  /// **'You joined the marathon! ✍️'**
  String get marathonJoined;

  /// No description provided for @marathonWords.
  ///
  /// In en, this message translates to:
  /// **'words'**
  String get marathonWords;

  /// No description provided for @marathonTarget.
  ///
  /// In en, this message translates to:
  /// **'Target: {count} words'**
  String marathonTarget(int count);

  /// No description provided for @marathonWordCount.
  ///
  /// In en, this message translates to:
  /// **'{count} words'**
  String marathonWordCount(int count);

  /// No description provided for @giftChapterTitle.
  ///
  /// In en, this message translates to:
  /// **'🎁 Episode Gift!'**
  String get giftChapterTitle;

  /// No description provided for @giftChapterPrice.
  ///
  /// In en, this message translates to:
  /// **'For 5 coins'**
  String get giftChapterPrice;

  /// No description provided for @giftSearchUser.
  ///
  /// In en, this message translates to:
  /// **'Search user...'**
  String get giftSearchUser;

  /// No description provided for @giftSendBtn.
  ///
  /// In en, this message translates to:
  /// **'Send 🎁'**
  String get giftSendBtn;

  /// No description provided for @giftNotEnoughCoins.
  ///
  /// In en, this message translates to:
  /// **'Not enough coins'**
  String get giftNotEnoughCoins;

  /// No description provided for @giftAlreadyOwned.
  ///
  /// In en, this message translates to:
  /// **'This user already owns this chapter'**
  String get giftAlreadyOwned;

  /// No description provided for @giftNotifTitle.
  ///
  /// In en, this message translates to:
  /// **'🎁 Chapter Gift!'**
  String get giftNotifTitle;

  /// No description provided for @giftNotifBody.
  ///
  /// In en, this message translates to:
  /// **'{sender} gifted you the chapter \"{chapter}\"!'**
  String giftNotifBody(String sender, String chapter);

  /// No description provided for @audioComments.
  ///
  /// In en, this message translates to:
  /// **'Audio Comments'**
  String get audioComments;

  /// No description provided for @audioCommentsRecord.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get audioCommentsRecord;

  /// No description provided for @audioCommentsStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get audioCommentsStop;

  /// No description provided for @audioCommentsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No audio comments yet. Be the first! 🎙️'**
  String get audioCommentsEmpty;

  /// No description provided for @audioCommentAdded.
  ///
  /// In en, this message translates to:
  /// **'Audio comment added!'**
  String get audioCommentAdded;

  /// No description provided for @spoilerLabel.
  ///
  /// In en, this message translates to:
  /// **'⚠️ Spoiler — Tap to reveal'**
  String get spoilerLabel;

  /// No description provided for @purchaseBuyAll.
  ///
  /// In en, this message translates to:
  /// **'Buy All ({price} coins)'**
  String purchaseBuyAll(int price);

  /// No description provided for @purchaseBuyAllDesc.
  ///
  /// In en, this message translates to:
  /// **'Unlock all chapters at once'**
  String get purchaseBuyAllDesc;

  /// No description provided for @purchaseBuyAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Buy All Chapters'**
  String get purchaseBuyAllTitle;

  /// No description provided for @purchaseBuyAllConfirm.
  ///
  /// In en, this message translates to:
  /// **'Unlock all chapters for {price} coins? (20% discount!)'**
  String purchaseBuyAllConfirm(int price);

  /// No description provided for @purchaseBuyBtn.
  ///
  /// In en, this message translates to:
  /// **'BUY'**
  String get purchaseBuyBtn;

  /// No description provided for @purchaseSuccess.
  ///
  /// In en, this message translates to:
  /// **'All chapters unlocked! 🎉'**
  String get purchaseSuccess;

  /// No description provided for @pdfExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Download as PDF'**
  String get pdfExportTitle;

  /// No description provided for @pdfExportDesc.
  ///
  /// In en, this message translates to:
  /// **'Read the story offline'**
  String get pdfExportDesc;

  /// No description provided for @pdfGenerating.
  ///
  /// In en, this message translates to:
  /// **'Generating PDF...'**
  String get pdfGenerating;

  /// No description provided for @pdfGenerateError.
  ///
  /// In en, this message translates to:
  /// **'Could not generate PDF'**
  String get pdfGenerateError;

  /// No description provided for @voiceMappingTitle.
  ///
  /// In en, this message translates to:
  /// **'Voice Mapping'**
  String get voiceMappingTitle;

  /// No description provided for @voiceMappingSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get voiceMappingSave;

  /// No description provided for @voiceMappingInfo.
  ///
  /// In en, this message translates to:
  /// **'Select a different voice for each character. During TTS reading, dialogues will be read with the mapped voice.'**
  String get voiceMappingInfo;

  /// No description provided for @voiceMappingSaved.
  ///
  /// In en, this message translates to:
  /// **'Voice mappings saved! 🎙️'**
  String get voiceMappingSaved;

  /// No description provided for @voiceMappingNarrator.
  ///
  /// In en, this message translates to:
  /// **'Narrator'**
  String get voiceMappingNarrator;

  /// No description provided for @fanficLabel.
  ///
  /// In en, this message translates to:
  /// **'Fan Fiction'**
  String get fanficLabel;

  /// No description provided for @fanficOriginalStory.
  ///
  /// In en, this message translates to:
  /// **'Original Story'**
  String get fanficOriginalStory;

  /// No description provided for @fanficBadge.
  ///
  /// In en, this message translates to:
  /// **'FAN FICTION'**
  String get fanficBadge;

  /// No description provided for @fanficCreateLabel.
  ///
  /// In en, this message translates to:
  /// **'Is this a fan fiction?'**
  String get fanficCreateLabel;

  /// No description provided for @fanficSelectOriginal.
  ///
  /// In en, this message translates to:
  /// **'Select the original story'**
  String get fanficSelectOriginal;

  /// No description provided for @storyViews.
  ///
  /// In en, this message translates to:
  /// **'Views'**
  String get storyViews;

  /// No description provided for @storyLikes.
  ///
  /// In en, this message translates to:
  /// **'Likes'**
  String get storyLikes;

  /// No description provided for @storyStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get storyStatus;

  /// No description provided for @storyCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get storyCompleted;

  /// No description provided for @storyOngoing.
  ///
  /// In en, this message translates to:
  /// **'Ongoing'**
  String get storyOngoing;

  /// No description provided for @storyCopyright.
  ///
  /// In en, this message translates to:
  /// **'Copyright'**
  String get storyCopyright;

  /// No description provided for @storyAllRightsReserved.
  ///
  /// In en, this message translates to:
  /// **'All Rights Reserved'**
  String get storyAllRightsReserved;

  /// No description provided for @storyTargetAudience.
  ///
  /// In en, this message translates to:
  /// **'Target Audience'**
  String get storyTargetAudience;

  /// No description provided for @storyGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get storyGeneral;

  /// No description provided for @storyChapter.
  ///
  /// In en, this message translates to:
  /// **'Chapter {num}'**
  String storyChapter(int num);

  /// No description provided for @settingsLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get settingsLibrary;

  /// No description provided for @editorPicksManagement.
  ///
  /// In en, this message translates to:
  /// **'Editor\'s Picks Management'**
  String get editorPicksManagement;

  /// No description provided for @editorPicksAddList.
  ///
  /// In en, this message translates to:
  /// **'Add List'**
  String get editorPicksAddList;

  /// No description provided for @editorPicksCreateNew.
  ///
  /// In en, this message translates to:
  /// **'Create New'**
  String get editorPicksCreateNew;

  /// No description provided for @editorPicksShowOnHome.
  ///
  /// In en, this message translates to:
  /// **'Show on Home'**
  String get editorPicksShowOnHome;

  /// No description provided for @editorPicksShowOnHomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'When this feature is off, picks won\'t appear on the home page.'**
  String get editorPicksShowOnHomeSubtitle;

  /// No description provided for @editorPicksNoneYet.
  ///
  /// In en, this message translates to:
  /// **'No editor\'s picks yet'**
  String get editorPicksNoneYet;

  /// No description provided for @editorPicksGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started with \"Add List\" or \"Create New\"'**
  String get editorPicksGetStarted;

  /// No description provided for @editorPicksUntitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled'**
  String get editorPicksUntitled;

  /// No description provided for @editorPicksUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get editorPicksUnknown;

  /// No description provided for @editorPicksStoryCount.
  ///
  /// In en, this message translates to:
  /// **'{count} stories'**
  String editorPicksStoryCount(int count);

  /// No description provided for @editorPicksDeactivate.
  ///
  /// In en, this message translates to:
  /// **'Deactivate'**
  String get editorPicksDeactivate;

  /// No description provided for @editorPicksActivate.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get editorPicksActivate;

  /// No description provided for @editorPicksChangePriority.
  ///
  /// In en, this message translates to:
  /// **'Change Priority'**
  String get editorPicksChangePriority;

  /// No description provided for @editorPicksEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editorPicksEdit;

  /// No description provided for @editorPicksDeleteLabel.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get editorPicksDeleteLabel;

  /// No description provided for @editorPicksPriorityHint.
  ///
  /// In en, this message translates to:
  /// **'Priority (higher = top)'**
  String get editorPicksPriorityHint;

  /// No description provided for @editorPicksCancel.
  ///
  /// In en, this message translates to:
  /// **'CANCEL'**
  String get editorPicksCancel;

  /// No description provided for @editorPicksSave.
  ///
  /// In en, this message translates to:
  /// **'SAVE'**
  String get editorPicksSave;

  /// No description provided for @editorPicksDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Pick'**
  String get editorPicksDeleteTitle;

  /// No description provided for @editorPicksDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" will be deleted. Are you sure?'**
  String editorPicksDeleteConfirm(String title);

  /// No description provided for @editorPicksDeleteButton.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get editorPicksDeleteButton;

  /// No description provided for @editorPicksImportPublicLists.
  ///
  /// In en, this message translates to:
  /// **'Import Public Lists'**
  String get editorPicksImportPublicLists;

  /// No description provided for @editorPicksNoPublicLists.
  ///
  /// In en, this message translates to:
  /// **'No public reading lists found'**
  String get editorPicksNoPublicLists;

  /// No description provided for @editorPicksUnnamed.
  ///
  /// In en, this message translates to:
  /// **'Unnamed'**
  String get editorPicksUnnamed;

  /// No description provided for @editorPicksCreatorSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{creator} • {count} stories'**
  String editorPicksCreatorSubtitle(String creator, int count);

  /// No description provided for @editorPicksAddedSuccess.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" added to editor\'s picks!'**
  String editorPicksAddedSuccess(String title);

  /// No description provided for @editorPicksDefaultCurator.
  ///
  /// In en, this message translates to:
  /// **'Codex Editors'**
  String get editorPicksDefaultCurator;

  /// No description provided for @editorPicksNewPickTitle.
  ///
  /// In en, this message translates to:
  /// **'New Editor\'s Pick'**
  String get editorPicksNewPickTitle;

  /// No description provided for @editorPicksTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get editorPicksTitleLabel;

  /// No description provided for @editorPicksTitleHint.
  ///
  /// In en, this message translates to:
  /// **'For Rainy Days...'**
  String get editorPicksTitleHint;

  /// No description provided for @editorPicksCuratorLabel.
  ///
  /// In en, this message translates to:
  /// **'Editor Name'**
  String get editorPicksCuratorLabel;

  /// No description provided for @editorPicksCoverUrlLabel.
  ///
  /// In en, this message translates to:
  /// **'Cover URL (optional)'**
  String get editorPicksCoverUrlLabel;

  /// No description provided for @editorPicksTagsLabel.
  ///
  /// In en, this message translates to:
  /// **'Tags (comma separated)'**
  String get editorPicksTagsLabel;

  /// No description provided for @editorPicksTagsHint.
  ///
  /// In en, this message translates to:
  /// **'romantic, adventure'**
  String get editorPicksTagsHint;

  /// No description provided for @editorPicksCreateButton.
  ///
  /// In en, this message translates to:
  /// **'CREATE'**
  String get editorPicksCreateButton;

  /// No description provided for @editorPicksCreatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'New pick created!'**
  String get editorPicksCreatedSuccess;

  /// No description provided for @editorPicksEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Pick'**
  String get editorPicksEditTitle;

  /// No description provided for @editorPicksCoverUrlShort.
  ///
  /// In en, this message translates to:
  /// **'Cover URL'**
  String get editorPicksCoverUrlShort;

  /// No description provided for @editorPicksTagsShortLabel.
  ///
  /// In en, this message translates to:
  /// **'Tags (comma)'**
  String get editorPicksTagsShortLabel;

  /// No description provided for @editorPicksUpdateButton.
  ///
  /// In en, this message translates to:
  /// **'UPDATE'**
  String get editorPicksUpdateButton;

  /// No description provided for @editorPicksSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Editor\'s Picks'**
  String get editorPicksSectionTitle;

  /// No description provided for @storyDnaTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Story DNA'**
  String get storyDnaTitle;

  /// No description provided for @storyDnaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your reading habits'**
  String get storyDnaSubtitle;

  /// No description provided for @writerStories.
  ///
  /// In en, this message translates to:
  /// **'Stories'**
  String get writerStories;

  /// No description provided for @writerReads.
  ///
  /// In en, this message translates to:
  /// **'Reads'**
  String get writerReads;

  /// No description provided for @writerFollowers.
  ///
  /// In en, this message translates to:
  /// **'Followers'**
  String get writerFollowers;

  /// No description provided for @searchInStories.
  ///
  /// In en, this message translates to:
  /// **'Search in stories...'**
  String get searchInStories;

  /// No description provided for @collaboratorsTab.
  ///
  /// In en, this message translates to:
  /// **'Collaborators'**
  String get collaboratorsTab;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// No description provided for @previewAction.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get previewAction;

  /// No description provided for @finishAction.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finishAction;

  /// No description provided for @continueAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// No description provided for @mapTab.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get mapTab;

  /// No description provided for @relationsTab.
  ///
  /// In en, this message translates to:
  /// **'Relations'**
  String get relationsTab;

  /// No description provided for @detailedAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Detailed Analysis'**
  String get detailedAnalysis;

  /// No description provided for @analyticsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Discover your story performance and audience.'**
  String get analyticsSubtitle;

  /// No description provided for @editMetadata.
  ///
  /// In en, this message translates to:
  /// **'Edit Metadata'**
  String get editMetadata;

  /// No description provided for @markAsCompleted.
  ///
  /// In en, this message translates to:
  /// **'Mark as Completed'**
  String get markAsCompleted;

  /// No description provided for @markAsOngoing.
  ///
  /// In en, this message translates to:
  /// **'Mark as Ongoing'**
  String get markAsOngoing;

  /// No description provided for @dangerZone.
  ///
  /// In en, this message translates to:
  /// **'Danger Zone'**
  String get dangerZone;

  /// No description provided for @deleteStoryPermanently.
  ///
  /// In en, this message translates to:
  /// **'Delete Story Permanently'**
  String get deleteStoryPermanently;

  /// No description provided for @globalRanking.
  ///
  /// In en, this message translates to:
  /// **'GLOBAL RANKING'**
  String get globalRanking;

  /// No description provided for @newAudioChapterTitle.
  ///
  /// In en, this message translates to:
  /// **'New Audio Chapter'**
  String get newAudioChapterTitle;

  /// No description provided for @untitledStory.
  ///
  /// In en, this message translates to:
  /// **'Untitled'**
  String get untitledStory;

  /// No description provided for @anAuthor.
  ///
  /// In en, this message translates to:
  /// **'An Author'**
  String get anAuthor;

  /// No description provided for @tapToContinue.
  ///
  /// In en, this message translates to:
  /// **'Tap to continue'**
  String get tapToContinue;

  /// No description provided for @deleteDraft.
  ///
  /// In en, this message translates to:
  /// **'Delete Draft'**
  String get deleteDraft;

  /// No description provided for @deleteDraftConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to permanently delete this draft?'**
  String get deleteDraftConfirm;

  /// No description provided for @deleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteAction;

  /// No description provided for @analysisTab.
  ///
  /// In en, this message translates to:
  /// **'Analysis'**
  String get analysisTab;

  /// No description provided for @notEnoughChaptersForAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Not enough chapters for analysis.'**
  String get notEnoughChaptersForAnalysis;

  /// No description provided for @engagementScore.
  ///
  /// In en, this message translates to:
  /// **'Engagement Score'**
  String get engagementScore;

  /// No description provided for @readingConsistency.
  ///
  /// In en, this message translates to:
  /// **'Reading Consistency'**
  String get readingConsistency;

  /// No description provided for @chapterTransitionRate.
  ///
  /// In en, this message translates to:
  /// **'Chapter Transition Rate (%)'**
  String get chapterTransitionRate;

  /// No description provided for @chapterPrefixShort.
  ///
  /// In en, this message translates to:
  /// **'Ch{number}'**
  String chapterPrefixShort(int number);

  /// No description provided for @manageSubscription.
  ///
  /// In en, this message translates to:
  /// **'Manage Subscription'**
  String get manageSubscription;

  /// No description provided for @mySubscribers.
  ///
  /// In en, this message translates to:
  /// **'My Subscribers'**
  String get mySubscribers;

  /// No description provided for @mySubscribersDesc.
  ///
  /// In en, this message translates to:
  /// **'View your subscribers'**
  String get mySubscribersDesc;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @mySubscriptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'My Subscriptions'**
  String get mySubscriptionsTitle;

  /// No description provided for @webVersionBeta.
  ///
  /// In en, this message translates to:
  /// **'WEB VERSION (BETA)'**
  String get webVersionBeta;

  /// No description provided for @webServer.
  ///
  /// In en, this message translates to:
  /// **'Web Server'**
  String get webServer;

  /// No description provided for @webServerRunning.
  ///
  /// In en, this message translates to:
  /// **'Running: {url}'**
  String webServerRunning(String url);

  /// No description provided for @webServerDesc.
  ///
  /// In en, this message translates to:
  /// **'Write your stories from your desktop browser'**
  String get webServerDesc;

  /// No description provided for @addressCopied.
  ///
  /// In en, this message translates to:
  /// **'Address copied to clipboard!'**
  String get addressCopied;

  /// No description provided for @webVersionTitle.
  ///
  /// In en, this message translates to:
  /// **'Codex Web Version'**
  String get webVersionTitle;

  /// No description provided for @betaLabel.
  ///
  /// In en, this message translates to:
  /// **'BETA'**
  String get betaLabel;

  /// No description provided for @webVersionDesc.
  ///
  /// In en, this message translates to:
  /// **'Codex web version is currently in beta and under active development. This feature is exclusively available to authors using the app.'**
  String get webVersionDesc;

  /// No description provided for @whyWebVersion.
  ///
  /// In en, this message translates to:
  /// **'Why Web Version?'**
  String get whyWebVersion;

  /// No description provided for @webFeature1.
  ///
  /// In en, this message translates to:
  /// **'Write comfortably on a large screen — use your desktop\'s wide screen and full keyboard to write your stories much more efficiently.'**
  String get webFeature1;

  /// No description provided for @webFeature2.
  ///
  /// In en, this message translates to:
  /// **'Instant synchronization — everything you write on your phone or web instantly appears on the other platform.'**
  String get webFeature2;

  /// No description provided for @webFeature3.
  ///
  /// In en, this message translates to:
  /// **'Professional writing experience — take your author experience to the next level with a wider editor, advanced toolbar, and desktop-tailored interface.'**
  String get webFeature3;

  /// No description provided for @connectionInfo.
  ///
  /// In en, this message translates to:
  /// **'Connection Info'**
  String get connectionInfo;

  /// No description provided for @connectionDesc.
  ///
  /// In en, this message translates to:
  /// **'Open the address above in your computer\'s browser. Your phone and computer must be on the same Wi-Fi network.'**
  String get connectionDesc;

  /// No description provided for @betaWarning.
  ///
  /// In en, this message translates to:
  /// **'Some features may be limited during beta, or unexpected errors may occur. It supports 13 different languages but there may be missing translations. Your feedback is very valuable to us.'**
  String get betaWarning;

  /// No description provided for @okButton.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get okButton;

  /// No description provided for @themeTitle.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeTitle;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @chooseTheme.
  ///
  /// In en, this message translates to:
  /// **'Choose theme'**
  String get chooseTheme;

  /// No description provided for @followDeviceSetting.
  ///
  /// In en, this message translates to:
  /// **'Follow device setting'**
  String get followDeviceSetting;

  /// No description provided for @brightTheme.
  ///
  /// In en, this message translates to:
  /// **'Bright theme'**
  String get brightTheme;

  /// No description provided for @darkThemeDesc.
  ///
  /// In en, this message translates to:
  /// **'Dark theme'**
  String get darkThemeDesc;

  /// No description provided for @wrappedTotalReadTime.
  ///
  /// In en, this message translates to:
  /// **'Total Read Time'**
  String get wrappedTotalReadTime;

  /// No description provided for @wrappedReadHoursDesc.
  ///
  /// In en, this message translates to:
  /// **'hours dived into stories'**
  String get wrappedReadHoursDesc;

  /// No description provided for @wrappedWordMarathon.
  ///
  /// In en, this message translates to:
  /// **'Word Marathon'**
  String get wrappedWordMarathon;

  /// No description provided for @wrappedAuthorSoul.
  ///
  /// In en, this message translates to:
  /// **'Author Soul'**
  String get wrappedAuthorSoul;

  /// No description provided for @wrappedWordsWrittenDesc.
  ///
  /// In en, this message translates to:
  /// **'words written'**
  String get wrappedWordsWrittenDesc;

  /// No description provided for @wrappedTopPercentile.
  ///
  /// In en, this message translates to:
  /// **'Top {percentile}%'**
  String wrappedTopPercentile(int percentile);

  /// No description provided for @wrappedAmongReaders.
  ///
  /// In en, this message translates to:
  /// **'Among Codex readers'**
  String get wrappedAmongReaders;

  /// No description provided for @wrappedStreakDays.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String wrappedStreakDays(int days);

  /// No description provided for @wrappedStreakDesc.
  ///
  /// In en, this message translates to:
  /// **'wrote consecutively — amazing!'**
  String get wrappedStreakDesc;

  /// No description provided for @wrappedKeepExploring.
  ///
  /// In en, this message translates to:
  /// **'Keep exploring!'**
  String get wrappedKeepExploring;

  /// No description provided for @challengeYearlyBooksDesc.
  ///
  /// In en, this message translates to:
  /// **'How many stories will you read this year?'**
  String get challengeYearlyBooksDesc;

  /// No description provided for @challengeMonthlyGenres.
  ///
  /// In en, this message translates to:
  /// **'Genre Explorer'**
  String get challengeMonthlyGenres;

  /// No description provided for @challengeMonthlyGenresDesc.
  ///
  /// In en, this message translates to:
  /// **'Read stories in different genres this month'**
  String get challengeMonthlyGenresDesc;

  /// No description provided for @challengeNewAuthorsDesc.
  ///
  /// In en, this message translates to:
  /// **'Discover new authors this year'**
  String get challengeNewAuthorsDesc;

  /// No description provided for @challengeReadingHours.
  ///
  /// In en, this message translates to:
  /// **'Reading Marathon'**
  String get challengeReadingHours;

  /// No description provided for @challengeReadingHoursDesc.
  ///
  /// In en, this message translates to:
  /// **'How many hours will you read this year?'**
  String get challengeReadingHoursDesc;

  /// No description provided for @challengeChaptersRead.
  ///
  /// In en, this message translates to:
  /// **'Chapter Hunter'**
  String get challengeChaptersRead;

  /// No description provided for @challengeChaptersReadDesc.
  ///
  /// In en, this message translates to:
  /// **'How many chapters will you finish this year?'**
  String get challengeChaptersReadDesc;

  /// No description provided for @challengeTypeTitle1.
  ///
  /// In en, this message translates to:
  /// **'Yearly Reading Goal'**
  String get challengeTypeTitle1;

  /// No description provided for @challengeTypeTitle2.
  ///
  /// In en, this message translates to:
  /// **'Genre Explorer'**
  String get challengeTypeTitle2;

  /// No description provided for @challengeTypeTitle3.
  ///
  /// In en, this message translates to:
  /// **'New Author Discovery'**
  String get challengeTypeTitle3;

  /// No description provided for @challengeTypeTitle4.
  ///
  /// In en, this message translates to:
  /// **'Reading Marathon'**
  String get challengeTypeTitle4;

  /// No description provided for @challengeTypeTitle5.
  ///
  /// In en, this message translates to:
  /// **'Chapter Hunter'**
  String get challengeTypeTitle5;

  /// No description provided for @challengeTypeDesc1.
  ///
  /// In en, this message translates to:
  /// **'read stories'**
  String get challengeTypeDesc1;

  /// No description provided for @challengeTypeDesc2.
  ///
  /// In en, this message translates to:
  /// **'discover different genres'**
  String get challengeTypeDesc2;

  /// No description provided for @challengeTypeDesc3.
  ///
  /// In en, this message translates to:
  /// **'discover new authors'**
  String get challengeTypeDesc3;

  /// No description provided for @challengeTypeDesc4.
  ///
  /// In en, this message translates to:
  /// **'read hours'**
  String get challengeTypeDesc4;

  /// No description provided for @challengeTypeDesc5.
  ///
  /// In en, this message translates to:
  /// **'finish chapters'**
  String get challengeTypeDesc5;

  /// No description provided for @bookClubNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Not started yet'**
  String get bookClubNotStarted;

  /// No description provided for @bookClubDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Book Club'**
  String get bookClubDefaultName;

  /// No description provided for @bookClubWeek1.
  ///
  /// In en, this message translates to:
  /// **'Week 1'**
  String get bookClubWeek1;

  /// No description provided for @challengeDefault.
  ///
  /// In en, this message translates to:
  /// **'challenge'**
  String get challengeDefault;

  /// No description provided for @challengeDefaultDesc.
  ///
  /// In en, this message translates to:
  /// **''**
  String get challengeDefaultDesc;

  /// No description provided for @typing.
  ///
  /// In en, this message translates to:
  /// **'Typing...'**
  String get typing;

  /// No description provided for @startChatConversation.
  ///
  /// In en, this message translates to:
  /// **'Send the first message to start the conversation.'**
  String get startChatConversation;

  /// No description provided for @chatBubblePost.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get chatBubblePost;

  /// No description provided for @chatBubblePostNotFound.
  ///
  /// In en, this message translates to:
  /// **'Post not found'**
  String get chatBubblePostNotFound;

  /// No description provided for @chatBubbleAnonymous.
  ///
  /// In en, this message translates to:
  /// **'Anonymous'**
  String get chatBubbleAnonymous;

  /// No description provided for @chatBubbleStory.
  ///
  /// In en, this message translates to:
  /// **'Story'**
  String get chatBubbleStory;

  /// No description provided for @chatBubbleRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get chatBubbleRead;

  /// No description provided for @errorLoadingContent.
  ///
  /// In en, this message translates to:
  /// **'Error loading content.'**
  String get errorLoadingContent;

  /// No description provided for @newLikeTitle.
  ///
  /// In en, this message translates to:
  /// **'New Like!'**
  String get newLikeTitle;

  /// No description provided for @chapterWithNumber.
  ///
  /// In en, this message translates to:
  /// **'Chapter {number}'**
  String chapterWithNumber(int number);

  /// No description provided for @nextChapter.
  ///
  /// In en, this message translates to:
  /// **'NEXT CHAPTER'**
  String get nextChapter;

  /// No description provided for @prevChapter.
  ///
  /// In en, this message translates to:
  /// **'PREVIOUS CHAPTER'**
  String get prevChapter;

  /// No description provided for @shareSelectedText.
  ///
  /// In en, this message translates to:
  /// **'Share selected text'**
  String get shareSelectedText;

  /// No description provided for @selectTextFirst.
  ///
  /// In en, this message translates to:
  /// **'Select text first'**
  String get selectTextFirst;

  /// No description provided for @shareAsDiscussionDescription.
  ///
  /// In en, this message translates to:
  /// **'Share as a post in discussions'**
  String get shareAsDiscussionDescription;

  /// No description provided for @shareStoryToFriendDescription.
  ///
  /// In en, this message translates to:
  /// **'Send the story as a message'**
  String get shareStoryToFriendDescription;

  /// No description provided for @selectTextToShare.
  ///
  /// In en, this message translates to:
  /// **'Select text to share'**
  String get selectTextToShare;

  /// No description provided for @autoArrange.
  ///
  /// In en, this message translates to:
  /// **'Auto-Arrange'**
  String get autoArrange;

  /// No description provided for @factionPowerInfluence.
  ///
  /// In en, this message translates to:
  /// **'Power & Influence Values'**
  String get factionPowerInfluence;

  /// No description provided for @factionPower.
  ///
  /// In en, this message translates to:
  /// **'Power'**
  String get factionPower;

  /// No description provided for @factionInfluence.
  ///
  /// In en, this message translates to:
  /// **'Influence'**
  String get factionInfluence;

  /// No description provided for @factionLeader.
  ///
  /// In en, this message translates to:
  /// **'Faction Leader'**
  String get factionLeader;

  /// No description provided for @factionLeaderRole.
  ///
  /// In en, this message translates to:
  /// **'Leader'**
  String get factionLeaderRole;

  /// No description provided for @factionNoLeaderSelected.
  ///
  /// In en, this message translates to:
  /// **'No Leader Selected'**
  String get factionNoLeaderSelected;

  /// No description provided for @factionNoLeader.
  ///
  /// In en, this message translates to:
  /// **'No Leader'**
  String get factionNoLeader;

  /// No description provided for @factionNoMembers.
  ///
  /// In en, this message translates to:
  /// **'There are no members in this faction yet.'**
  String get factionNoMembers;

  /// No description provided for @factionPowerPercent.
  ///
  /// In en, this message translates to:
  /// **'Faction Power: {value}%'**
  String factionPowerPercent(String value);

  /// No description provided for @factionInfluencePercent.
  ///
  /// In en, this message translates to:
  /// **'Influence: {value}%'**
  String factionInfluencePercent(String value);

  /// No description provided for @factionLeaderName.
  ///
  /// In en, this message translates to:
  /// **'Leader: {name}'**
  String factionLeaderName(String name);

  /// No description provided for @factionPowerLabel.
  ///
  /// In en, this message translates to:
  /// **'Power'**
  String get factionPowerLabel;

  /// No description provided for @factionInfluenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Influence'**
  String get factionInfluenceLabel;

  /// No description provided for @timelineDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date / Time'**
  String get timelineDateLabel;

  /// No description provided for @mapLoadError.
  ///
  /// In en, this message translates to:
  /// **'Map could not be loaded (CORS / Network)'**
  String get mapLoadError;

  /// No description provided for @mapCartographyPanel.
  ///
  /// In en, this message translates to:
  /// **'CARTOGRAPHY PANEL'**
  String get mapCartographyPanel;

  /// No description provided for @mapAllLocations.
  ///
  /// In en, this message translates to:
  /// **'All Locations'**
  String get mapAllLocations;

  /// No description provided for @mapNoLocationsFound.
  ///
  /// In en, this message translates to:
  /// **'No locations found.'**
  String get mapNoLocationsFound;

  /// No description provided for @mapPinLocationType.
  ///
  /// In en, this message translates to:
  /// **'Location Type'**
  String get mapPinLocationType;

  /// No description provided for @mapPinDefault.
  ///
  /// In en, this message translates to:
  /// **'Standard Point'**
  String get mapPinDefault;

  /// No description provided for @mapPinCastle.
  ///
  /// In en, this message translates to:
  /// **'Castle / Stronghold'**
  String get mapPinCastle;

  /// No description provided for @mapPinCity.
  ///
  /// In en, this message translates to:
  /// **'City / Settlement'**
  String get mapPinCity;

  /// No description provided for @mapPinForest.
  ///
  /// In en, this message translates to:
  /// **'Forest / Region'**
  String get mapPinForest;

  /// No description provided for @mapPinDungeon.
  ///
  /// In en, this message translates to:
  /// **'Dungeon / Cellar'**
  String get mapPinDungeon;

  /// No description provided for @mapPinTemple.
  ///
  /// In en, this message translates to:
  /// **'Temple / Sacred Area'**
  String get mapPinTemple;

  /// No description provided for @relationTreeView.
  ///
  /// In en, this message translates to:
  /// **'Family Tree'**
  String get relationTreeView;

  /// No description provided for @relationNetworkView.
  ///
  /// In en, this message translates to:
  /// **'Relation Network'**
  String get relationNetworkView;

  /// No description provided for @generationLevel.
  ///
  /// In en, this message translates to:
  /// **'Generation {level}'**
  String generationLevel(int level);

  /// No description provided for @spouse.
  ///
  /// In en, this message translates to:
  /// **'Spouse'**
  String get spouse;

  /// No description provided for @siblings.
  ///
  /// In en, this message translates to:
  /// **'Siblings'**
  String get siblings;

  /// No description provided for @descendants.
  ///
  /// In en, this message translates to:
  /// **'Descendants'**
  String get descendants;

  /// No description provided for @ancestors.
  ///
  /// In en, this message translates to:
  /// **'Ancestors'**
  String get ancestors;

  /// No description provided for @familyTreeTab.
  ///
  /// In en, this message translates to:
  /// **'Family Tree'**
  String get familyTreeTab;

  /// No description provided for @moreFamilyTrees.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moreFamilyTrees;

  /// No description provided for @createFamilyTree.
  ///
  /// In en, this message translates to:
  /// **'Create Family Tree'**
  String get createFamilyTree;

  /// No description provided for @familyTreeName.
  ///
  /// In en, this message translates to:
  /// **'Family Name'**
  String get familyTreeName;

  /// No description provided for @familyTreeNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Crawley Family'**
  String get familyTreeNameHint;

  /// No description provided for @addFamilyMember.
  ///
  /// In en, this message translates to:
  /// **'Add Member'**
  String get addFamilyMember;

  /// No description provided for @editFamilyMember.
  ///
  /// In en, this message translates to:
  /// **'Edit Member'**
  String get editFamilyMember;

  /// No description provided for @memberName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get memberName;

  /// No description provided for @memberNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter person\'s name'**
  String get memberNameHint;

  /// No description provided for @relatedTo.
  ///
  /// In en, this message translates to:
  /// **'Related To'**
  String get relatedTo;

  /// No description provided for @relationLabelTitle.
  ///
  /// In en, this message translates to:
  /// **'Relationship'**
  String get relationLabelTitle;

  /// No description provided for @relationLabelHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Son, Daughter, Spouse, Grandchild...'**
  String get relationLabelHint;

  /// No description provided for @familyFounder.
  ///
  /// In en, this message translates to:
  /// **'Family Founder'**
  String get familyFounder;

  /// No description provided for @noFamilyTreesYet.
  ///
  /// In en, this message translates to:
  /// **'No family trees created yet.'**
  String get noFamilyTreesYet;

  /// No description provided for @noMembersYet.
  ///
  /// In en, this message translates to:
  /// **'No members in this tree yet.\nStart by adding the founder.'**
  String get noMembersYet;

  /// No description provided for @deleteFamilyTree.
  ///
  /// In en, this message translates to:
  /// **'Delete Family Tree'**
  String get deleteFamilyTree;

  /// No description provided for @deleteMember.
  ///
  /// In en, this message translates to:
  /// **'Delete Member'**
  String get deleteMember;

  /// No description provided for @familyTreeDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this family tree and all its members?'**
  String get familyTreeDeleteConfirm;

  /// No description provided for @memberDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this member?'**
  String get memberDeleteConfirm;

  /// No description provided for @familyTreeCreated.
  ///
  /// In en, this message translates to:
  /// **'Family tree created.'**
  String get familyTreeCreated;

  /// No description provided for @selectNone.
  ///
  /// In en, this message translates to:
  /// **'None (Root Ancestor)'**
  String get selectNone;

  /// No description provided for @founderLabel.
  ///
  /// In en, this message translates to:
  /// **'Founder'**
  String get founderLabel;

  /// No description provided for @swipeUpDiscover.
  ///
  /// In en, this message translates to:
  /// **'Swipe up to discover'**
  String get swipeUpDiscover;

  /// No description provided for @postSaved.
  ///
  /// In en, this message translates to:
  /// **'Post saved!'**
  String get postSaved;

  /// No description provided for @postUnsaved.
  ///
  /// In en, this message translates to:
  /// **'Post removed from saved.'**
  String get postUnsaved;

  /// No description provided for @dailySwipesRemaining.
  ///
  /// In en, this message translates to:
  /// **'Daily Swipes Left: {count}'**
  String dailySwipesRemaining(int count);

  /// No description provided for @matchEveryone.
  ///
  /// In en, this message translates to:
  /// **'Everyone'**
  String get matchEveryone;

  /// No description provided for @sharedInterestWithEmoji.
  ///
  /// In en, this message translates to:
  /// **'Shared Interest: {genre} {emoji}'**
  String sharedInterestWithEmoji(String genre, String emoji);

  /// No description provided for @sharedFictionTaste.
  ///
  /// In en, this message translates to:
  /// **'Shared Fiction Taste ✍️'**
  String get sharedFictionTaste;

  /// No description provided for @authorCompatibility.
  ///
  /// In en, this message translates to:
  /// **'Author Compatibility ✨'**
  String get authorCompatibility;

  /// No description provided for @itsAMatch.
  ///
  /// In en, this message translates to:
  /// **'IT\'S A MATCH! 🎉'**
  String get itsAMatch;

  /// No description provided for @icebreakerPrompt.
  ///
  /// In en, this message translates to:
  /// **'Icebreaker: Ask them:\n\"What inspires you the most when writing?\" ✍️'**
  String get icebreakerPrompt;

  /// No description provided for @addBook.
  ///
  /// In en, this message translates to:
  /// **'Add Book'**
  String get addBook;

  /// No description provided for @matchProfilePreviewReason.
  ///
  /// In en, this message translates to:
  /// **'Profile Preview ✨'**
  String get matchProfilePreviewReason;

  /// No description provided for @profileDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get profileDefaultName;

  /// No description provided for @genrePsychology.
  ///
  /// In en, this message translates to:
  /// **'Psychology'**
  String get genrePsychology;

  /// No description provided for @genrePersonalGrowth.
  ///
  /// In en, this message translates to:
  /// **'Personal Growth'**
  String get genrePersonalGrowth;

  /// No description provided for @focusModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus Mode (Pomodoro)'**
  String get focusModeTitle;

  /// No description provided for @focusModeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Focus Mode (Pomodoro)'**
  String get focusModeTooltip;

  /// No description provided for @focusModeDescription.
  ///
  /// In en, this message translates to:
  /// **'Set your reading time and stay focused. You\'ll earn 25 XP when time\'s up!'**
  String get focusModeDescription;

  /// No description provided for @focusModeComplete.
  ///
  /// In en, this message translates to:
  /// **'You\'ve successfully completed Focus Mode! You earned 25 XP.'**
  String get focusModeComplete;

  /// No description provided for @focusModeCongrats.
  ///
  /// In en, this message translates to:
  /// **'Congratulations!'**
  String get focusModeCongrats;

  /// No description provided for @focusModeClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get focusModeClose;

  /// No description provided for @focusModePause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get focusModePause;

  /// No description provided for @focusModeResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get focusModeResume;

  /// No description provided for @focusModeStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get focusModeStop;

  /// No description provided for @focusModeTestLabel.
  ///
  /// In en, this message translates to:
  /// **'10 Sec (Test Mode)'**
  String get focusModeTestLabel;

  /// No description provided for @focusModeMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} Min'**
  String focusModeMinutes(int minutes);

  /// No description provided for @messagesTab.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get messagesTab;

  /// No description provided for @newDiscussion.
  ///
  /// In en, this message translates to:
  /// **'NEW DISCUSSION'**
  String get newDiscussion;

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'FILTERS'**
  String get filters;

  /// No description provided for @allPosts.
  ///
  /// In en, this message translates to:
  /// **'All Posts'**
  String get allPosts;

  /// No description provided for @popularTopics.
  ///
  /// In en, this message translates to:
  /// **'Popular Topics'**
  String get popularTopics;

  /// No description provided for @myPosts.
  ///
  /// In en, this message translates to:
  /// **'My Posts'**
  String get myPosts;

  /// No description provided for @communityFeed.
  ///
  /// In en, this message translates to:
  /// **'Community Feed'**
  String get communityFeed;

  /// No description provided for @searchDiscussionsHint.
  ///
  /// In en, this message translates to:
  /// **'Search discussions...'**
  String get searchDiscussionsHint;

  /// No description provided for @popupAnnouncements.
  ///
  /// In en, this message translates to:
  /// **'Popup Announcements'**
  String get popupAnnouncements;

  /// No description provided for @popupAnnouncementsDesc.
  ///
  /// In en, this message translates to:
  /// **'Manage custom announcement popups displayed to users on app and web launch.'**
  String get popupAnnouncementsDesc;

  /// No description provided for @newPopupAnnouncement.
  ///
  /// In en, this message translates to:
  /// **'New Popup Announcement'**
  String get newPopupAnnouncement;

  /// No description provided for @editPopupAnnouncement.
  ///
  /// In en, this message translates to:
  /// **'Edit Announcement'**
  String get editPopupAnnouncement;

  /// No description provided for @popupTitle.
  ///
  /// In en, this message translates to:
  /// **'Announcement Title'**
  String get popupTitle;

  /// No description provided for @popupMessage.
  ///
  /// In en, this message translates to:
  /// **'Announcement Message'**
  String get popupMessage;

  /// No description provided for @popupImageUrl.
  ///
  /// In en, this message translates to:
  /// **'Banner Image URL (Optional)'**
  String get popupImageUrl;

  /// No description provided for @popupButtonText.
  ///
  /// In en, this message translates to:
  /// **'Button Text'**
  String get popupButtonText;

  /// No description provided for @popupActionUrl.
  ///
  /// In en, this message translates to:
  /// **'Action Link (URL - Optional)'**
  String get popupActionUrl;

  /// No description provided for @popupActiveDays.
  ///
  /// In en, this message translates to:
  /// **'Display Duration'**
  String get popupActiveDays;

  /// No description provided for @popupPlatform.
  ///
  /// In en, this message translates to:
  /// **'Target Platform'**
  String get popupPlatform;

  /// No description provided for @popupAllPlatforms.
  ///
  /// In en, this message translates to:
  /// **'All Platforms'**
  String get popupAllPlatforms;

  /// No description provided for @popupOnlyMobile.
  ///
  /// In en, this message translates to:
  /// **'Only Mobile'**
  String get popupOnlyMobile;

  /// No description provided for @popupOnlyWeb.
  ///
  /// In en, this message translates to:
  /// **'Only Web'**
  String get popupOnlyWeb;

  /// No description provided for @popupPublishNow.
  ///
  /// In en, this message translates to:
  /// **'Publish Now'**
  String get popupPublishNow;

  /// No description provided for @popupAutoTranslateAll.
  ///
  /// In en, this message translates to:
  /// **'Translate to All Languages'**
  String get popupAutoTranslateAll;

  /// No description provided for @popupAutoTranslateSuccess.
  ///
  /// In en, this message translates to:
  /// **'✨ Successfully auto-translated into 13 languages! Check the tabs to review.'**
  String get popupAutoTranslateSuccess;

  /// No description provided for @popupPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get popupPreview;

  /// No description provided for @popupPreviewMode.
  ///
  /// In en, this message translates to:
  /// **'Preview Mode (Admin Test)'**
  String get popupPreviewMode;

  /// No description provided for @popupStatistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get popupStatistics;

  /// No description provided for @popupViews.
  ///
  /// In en, this message translates to:
  /// **'Views'**
  String get popupViews;

  /// No description provided for @popupClicks.
  ///
  /// In en, this message translates to:
  /// **'Clicks'**
  String get popupClicks;

  /// No description provided for @popupCtr.
  ///
  /// In en, this message translates to:
  /// **'Click-Through Rate (CTR)'**
  String get popupCtr;

  /// No description provided for @popupRemainingDays.
  ///
  /// In en, this message translates to:
  /// **'Remaining Duration'**
  String get popupRemainingDays;

  /// No description provided for @popupUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited / Indefinite'**
  String get popupUnlimited;

  /// No description provided for @popupResetStats.
  ///
  /// In en, this message translates to:
  /// **'Reset Statistics'**
  String get popupResetStats;

  /// No description provided for @popupDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this announcement?'**
  String get popupDeleteConfirm;

  /// No description provided for @popupResetStatsConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to reset statistical counters?'**
  String get popupResetStatsConfirm;

  /// No description provided for @popupNoAnnouncements.
  ///
  /// In en, this message translates to:
  /// **'No popup announcements added yet.'**
  String get popupNoAnnouncements;

  /// No description provided for @popupInspectNow.
  ///
  /// In en, this message translates to:
  /// **'Inspect Now'**
  String get popupInspectNow;

  /// No description provided for @subscriptionMobileOnlyNotice.
  ///
  /// In en, this message translates to:
  /// **'To subscribe to the author and access premium content, please use the Codex mobile app.'**
  String get subscriptionMobileOnlyNotice;

  /// No description provided for @subscriptionRequiredNotice.
  ///
  /// In en, this message translates to:
  /// **'Subscription application is not approved or active.'**
  String get subscriptionRequiredNotice;

  /// No description provided for @directMessages.
  ///
  /// In en, this message translates to:
  /// **'Direct Messages'**
  String get directMessages;

  /// No description provided for @selectChatToStart.
  ///
  /// In en, this message translates to:
  /// **'Select a conversation from the list to start chatting.'**
  String get selectChatToStart;

  /// No description provided for @searchChats.
  ///
  /// In en, this message translates to:
  /// **'Search chats or users...'**
  String get searchChats;

  /// No description provided for @typeYourMessage.
  ///
  /// In en, this message translates to:
  /// **'Type a message...'**
  String get typeYourMessage;

  /// No description provided for @onlineNow.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get onlineNow;

  /// No description provided for @adminPortal.
  ///
  /// In en, this message translates to:
  /// **'Codex Admin Portal'**
  String get adminPortal;

  /// No description provided for @adminPortalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Complete system, content, and user management center'**
  String get adminPortalSubtitle;

  /// No description provided for @creativeCommons.
  ///
  /// In en, this message translates to:
  /// **''**
  String get creativeCommons;

  /// No description provided for @hikayeyiSil.
  ///
  /// In en, this message translates to:
  /// **'Delete Story'**
  String get hikayeyiSil;

  /// No description provided for @kullanicilarinCihazDilineGore.
  ///
  /// In en, this message translates to:
  /// **'It sends emoji flower notifications according to the users\' device language.'**
  String get kullanicilarinCihazDilineGore;

  /// No description provided for @profilBasariylaTamamlandi.
  ///
  /// In en, this message translates to:
  /// **'Profile completed successfully!'**
  String get profilBasariylaTamamlandi;

  /// No description provided for @yetkisizErisim.
  ///
  /// In en, this message translates to:
  /// **'⛔ UNAUTHORIZED ACCESS'**
  String get yetkisizErisim;

  /// No description provided for @yeniHikayeBaslat.
  ///
  /// In en, this message translates to:
  /// **'Start New Story'**
  String get yeniHikayeBaslat;

  /// No description provided for @profilinizinUstKismindaGorunecek.
  ///
  /// In en, this message translates to:
  /// **'Large image that will appear at the top of your profile. Recommended: 1500x500px'**
  String get profilinizinUstKismindaGorunecek;

  /// No description provided for @countKullaniciyaBildirimGonderildi.
  ///
  /// In en, this message translates to:
  /// **'✅ Notification sent to count user!'**
  String get countKullaniciyaBildirimGonderildi;

  /// No description provided for @buHikayeYetiskinIcerik.
  ///
  /// In en, this message translates to:
  /// **'This story contains adult content.'**
  String get buHikayeYetiskinIcerik;

  /// No description provided for @gider.
  ///
  /// In en, this message translates to:
  /// **'EXPENSE'**
  String get gider;

  /// No description provided for @dugumKaydedildi.
  ///
  /// In en, this message translates to:
  /// **'The node is saved.'**
  String get dugumKaydedildi;

  /// No description provided for @str1Bolum.
  ///
  /// In en, this message translates to:
  /// **'1 episode'**
  String get str1Bolum;

  /// No description provided for @yeniBolumYaz.
  ///
  /// In en, this message translates to:
  /// **'Write a New Chapter'**
  String get yeniBolumYaz;

  /// No description provided for @hikayeYayinlansinMi.
  ///
  /// In en, this message translates to:
  /// **'Publish the Story?'**
  String get hikayeYayinlansinMi;

  /// No description provided for @kanalBulunamadi.
  ///
  /// In en, this message translates to:
  /// **'Channel not found.'**
  String get kanalBulunamadi;

  /// No description provided for @str7Gun1Hafta.
  ///
  /// In en, this message translates to:
  /// **'7 Days (1 Week)'**
  String get str7Gun1Hafta;

  /// No description provided for @hataNexterror.
  ///
  /// In en, this message translates to:
  /// **'Error: next.error'**
  String get hataNexterror;

  /// No description provided for @paraKazanmaSatinAlma.
  ///
  /// In en, this message translates to:
  /// **'Earning money, purchasing and responsibilities'**
  String get paraKazanmaSatinAlma;

  /// No description provided for @istatistiklerSifirlandi.
  ///
  /// In en, this message translates to:
  /// **'Statistics have been reset.'**
  String get istatistiklerSifirlandi;

  /// No description provided for @henuzYorumYoknilkYorumu.
  ///
  /// In en, this message translates to:
  /// **'No comments yet.\\nBe the first to comment!'**
  String get henuzYorumYoknilkYorumu;

  /// No description provided for @ellerSerbestAkilliKaydirma.
  ///
  /// In en, this message translates to:
  /// **'Hands-Free Smart Scrolling'**
  String get ellerSerbestAkilliKaydirma;

  /// No description provided for @bolumBasligiYazin.
  ///
  /// In en, this message translates to:
  /// **'Write a Section Title...'**
  String get bolumBasligiYazin;

  /// No description provided for @hikayeyiSil1.
  ///
  /// In en, this message translates to:
  /// **'DELETE STORY'**
  String get hikayeyiSil1;

  /// No description provided for @bosBolumEkle.
  ///
  /// In en, this message translates to:
  /// **'Add Empty Section'**
  String get bosBolumEkle;

  /// No description provided for @kendiHikayenizeHediyeGonderemezsiniz.
  ///
  /// In en, this message translates to:
  /// **'You cannot send gifts to your own story!'**
  String get kendiHikayenizeHediyeGonderemezsiniz;

  /// No description provided for @ortalamaOkumaSuresi.
  ///
  /// In en, this message translates to:
  /// **'AVERAGE READING TIME'**
  String get ortalamaOkumaSuresi;

  /// No description provided for @kapakFotografiGuncellendi.
  ///
  /// In en, this message translates to:
  /// **'Cover photo updated!'**
  String get kapakFotografiGuncellendi;

  /// No description provided for @buHikayeIcinHediye.
  ///
  /// In en, this message translates to:
  /// **'The gift sending feature is not active for this story.'**
  String get buHikayeIcinHediye;

  /// No description provided for @henuzTartismaBulunmuyor.
  ///
  /// In en, this message translates to:
  /// **'There are no discussions yet.'**
  String get henuzTartismaBulunmuyor;

  /// No description provided for @girisYapmalisiniz.
  ///
  /// In en, this message translates to:
  /// **'You must log in.'**
  String get girisYapmalisiniz;

  /// No description provided for @sihirbazMaceraniziHazirladi.
  ///
  /// In en, this message translates to:
  /// **'The wizard has prepared your adventure!'**
  String get sihirbazMaceraniziHazirladi;

  /// No description provided for @magazaUrunIdSku.
  ///
  /// In en, this message translates to:
  /// **'Store Product ID (SKU)'**
  String get magazaUrunIdSku;

  /// No description provided for @tumKullanicilaraBildirimGonder.
  ///
  /// In en, this message translates to:
  /// **'SEND NOTIFICATION TO ALL USERS'**
  String get tumKullanicilaraBildirimGonder;

  /// No description provided for @bolumleriYonet.
  ///
  /// In en, this message translates to:
  /// **'Manage Sections'**
  String get bolumleriYonet;

  /// No description provided for @girisYapmanizGerekiyor.
  ///
  /// In en, this message translates to:
  /// **'You need to log in'**
  String get girisYapmanizGerekiyor;

  /// No description provided for @dugumEkledikcenyolHaritasiOtomatik.
  ///
  /// In en, this message translates to:
  /// **'As you add nodes, the road map will be created automatically.'**
  String get dugumEkledikcenyolHaritasiOtomatik;

  /// No description provided for @islemYapiliyor.
  ///
  /// In en, this message translates to:
  /// **'Transaction in Progress...'**
  String get islemYapiliyor;

  /// No description provided for @ulkeDagilimi.
  ///
  /// In en, this message translates to:
  /// **'🌍 COUNTRY DISTRIBUTION'**
  String get ulkeDagilimi;

  /// No description provided for @tarihformatdatedata.
  ///
  /// In en, this message translates to:
  /// **'DATE: _formatDate(data['**
  String get tarihformatdatedata;

  /// No description provided for @metinKopyalandi.
  ///
  /// In en, this message translates to:
  /// **'Text copied'**
  String get metinKopyalandi;

  /// No description provided for @secenekI1Orn.
  ///
  /// In en, this message translates to:
  /// **'Option i + 1 (Ex: Move left)'**
  String get secenekI1Orn;

  /// No description provided for @profilFotografi.
  ///
  /// In en, this message translates to:
  /// **'Profile Photo'**
  String get profilFotografi;

  /// No description provided for @sonGuncellenen.
  ///
  /// In en, this message translates to:
  /// **'Last Updated'**
  String get sonGuncellenen;

  /// No description provided for @sesDosyasiBasariylaYuklendi.
  ///
  /// In en, this message translates to:
  /// **'The audio file has been uploaded successfully.'**
  String get sesDosyasiBasariylaYuklendi;

  /// No description provided for @buyut.
  ///
  /// In en, this message translates to:
  /// **'enlarge'**
  String get buyut;

  /// No description provided for @hikayeBasariylaSilindi.
  ///
  /// In en, this message translates to:
  /// **'The story has been successfully deleted.'**
  String get hikayeBasariylaSilindi;

  /// No description provided for @henuzKullaniciDilVerisi.
  ///
  /// In en, this message translates to:
  /// **'There is no user language data yet.'**
  String get henuzKullaniciDilVerisi;

  /// No description provided for @codexYoneticiKonsolu.
  ///
  /// In en, this message translates to:
  /// **'Codex Admin Console'**
  String get codexYoneticiKonsolu;

  /// No description provided for @str30Gun1Ay.
  ///
  /// In en, this message translates to:
  /// **'30 Days (1 Month)'**
  String get str30Gun1Ay;

  /// No description provided for @sesEsleme.
  ///
  /// In en, this message translates to:
  /// **'Voice Matching'**
  String get sesEsleme;

  /// No description provided for @pleaseSelectAChannel.
  ///
  /// In en, this message translates to:
  /// **'Please select a channel image'**
  String get pleaseSelectAChannel;

  /// No description provided for @coinMiktari.
  ///
  /// In en, this message translates to:
  /// **'COIN AMOUNT'**
  String get coinMiktari;

  /// No description provided for @siralamayiGuncelle.
  ///
  /// In en, this message translates to:
  /// **'Update Ranking'**
  String get siralamayiGuncelle;

  /// No description provided for @str2026CodexTumHaklari.
  ///
  /// In en, this message translates to:
  /// **'© 2026 Codex. All rights reserved.'**
  String get str2026CodexTumHaklari;

  /// No description provided for @oyunuzBasariylaKaydedildiHikayenin.
  ///
  /// In en, this message translates to:
  /// **'Your vote has been successfully registered! The fate of the story is being determined.'**
  String get oyunuzBasariylaKaydedildiHikayenin;

  /// No description provided for @gelir.
  ///
  /// In en, this message translates to:
  /// **'INCOME'**
  String get gelir;

  /// No description provided for @birMesajYazinGondermek.
  ///
  /// In en, this message translates to:
  /// **'Type a message... (Enter to send, Shift+Enter for new line)'**
  String get birMesajYazinGondermek;

  /// No description provided for @hesapGuvenligiVeKullanici.
  ///
  /// In en, this message translates to:
  /// **'Manage your account security and user preferences.'**
  String get hesapGuvenligiVeKullanici;

  /// No description provided for @profilFotografiGuncellendi.
  ///
  /// In en, this message translates to:
  /// **'Profile photo updated!'**
  String get profilFotografiGuncellendi;

  /// No description provided for @profiliGor.
  ///
  /// In en, this message translates to:
  /// **'See Profile'**
  String get profiliGor;

  /// No description provided for @gelismisOzellikler.
  ///
  /// In en, this message translates to:
  /// **'ADVANCED FEATURES'**
  String get gelismisOzellikler;

  /// No description provided for @sekmeBulunamadi.
  ///
  /// In en, this message translates to:
  /// **'Tab not found'**
  String get sekmeBulunamadi;

  /// No description provided for @appleGirisHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Apple Login Error: e'**
  String get appleGirisHatasiE;

  /// No description provided for @profiliGoruntule.
  ///
  /// In en, this message translates to:
  /// **'View Profile'**
  String get profiliGoruntule;

  /// No description provided for @detayIcinTikla.
  ///
  /// In en, this message translates to:
  /// **'Click for details'**
  String get detayIcinTikla;

  /// No description provided for @yapayZekaOzellikleriniTum.
  ///
  /// In en, this message translates to:
  /// **'Turn AI features on/off for all users.'**
  String get yapayZekaOzellikleriniTum;

  /// No description provided for @str1BuradanBasla.
  ///
  /// In en, this message translates to:
  /// **'1. START HERE'**
  String get str1BuradanBasla;

  /// No description provided for @hesabinizdanCikisYapmakIstediginize.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out of your account?'**
  String get hesabinizdanCikisYapmakIstediginize;

  /// No description provided for @ornekAlintiEkle.
  ///
  /// In en, this message translates to:
  /// **'🎲 Add Sample Quote'**
  String get ornekAlintiEkle;

  /// No description provided for @str3Gun.
  ///
  /// In en, this message translates to:
  /// **'3 Days'**
  String get str3Gun;

  /// No description provided for @hikayeDallanmaHaritasi.
  ///
  /// In en, this message translates to:
  /// **'Story Branching Map'**
  String get hikayeDallanmaHaritasi;

  /// No description provided for @enCokOkunan10.
  ///
  /// In en, this message translates to:
  /// **'Top 10 Most Read Stories'**
  String get enCokOkunan10;

  /// No description provided for @yazarVeyaKullaniciAra.
  ///
  /// In en, this message translates to:
  /// **'Search for author or user...'**
  String get yazarVeyaKullaniciAra;

  /// No description provided for @buyuMaceraOkulVe.
  ///
  /// In en, this message translates to:
  /// **'Magic, adventure, school and immersive universes'**
  String get buyuMaceraOkulVe;

  /// No description provided for @ornCodex32Buyuk.
  ///
  /// In en, this message translates to:
  /// **'Ex: Codex 3.2 Major Update!'**
  String get ornCodex32Buyuk;

  /// No description provided for @yeniBolumOlusturVe.
  ///
  /// In en, this message translates to:
  /// **'Create and Mount New Partition'**
  String get yeniBolumOlusturVe;

  /// No description provided for @otomatikTaslakOlusturur.
  ///
  /// In en, this message translates to:
  /// **'Automatically creates drafts'**
  String get otomatikTaslakOlusturur;

  /// No description provided for @yorumunuzuYazin.
  ///
  /// In en, this message translates to:
  /// **'Write your comment...'**
  String get yorumunuzuYazin;

  /// No description provided for @lutfenBirHikayeSecin.
  ///
  /// In en, this message translates to:
  /// **'Please choose a story.'**
  String get lutfenBirHikayeSecin;

  /// No description provided for @ucretliHikayeOlarakYayinlayin.
  ///
  /// In en, this message translates to:
  /// **'Publish as a paid story'**
  String get ucretliHikayeOlarakYayinlayin;

  /// No description provided for @degistir.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get degistir;

  /// No description provided for @languagesselectedlanguageDilindekiCountKullaniciya.
  ///
  /// In en, this message translates to:
  /// **'✅ Notification sent to count user in languages[selectedLanguage]!'**
  String get languagesselectedlanguageDilindekiCountKullaniciya;

  /// No description provided for @oynatilacakDosyaBulunamadi.
  ///
  /// In en, this message translates to:
  /// **'No files found to play'**
  String get oynatilacakDosyaBulunamadi;

  /// No description provided for @yoneticiPaneliniAc.
  ///
  /// In en, this message translates to:
  /// **'Open Admin Panel'**
  String get yoneticiPaneliniAc;

  /// No description provided for @siralama.
  ///
  /// In en, this message translates to:
  /// **'Arrangement'**
  String get siralama;

  /// No description provided for @henuzMesajinizYok.
  ///
  /// In en, this message translates to:
  /// **'You have no messages yet'**
  String get henuzMesajinizYok;

  /// No description provided for @str10801620Onerilir.
  ///
  /// In en, this message translates to:
  /// **'1080×1620 recommended'**
  String get str10801620Onerilir;

  /// No description provided for @okumaHizi.
  ///
  /// In en, this message translates to:
  /// **'Reading Speed'**
  String get okumaHizi;

  /// No description provided for @lutfenEnAzBir.
  ///
  /// In en, this message translates to:
  /// **'Please fill in the title and announcement text in at least one language.'**
  String get lutfenEnAzBir;

  /// No description provided for @yonlendirmeLinkiUrlTum.
  ///
  /// In en, this message translates to:
  /// **'Referral Link (URL - Common for All Languages)'**
  String get yonlendirmeLinkiUrlTum;

  /// No description provided for @str14Gun2Hafta.
  ///
  /// In en, this message translates to:
  /// **'14 Days (2 Weeks)'**
  String get str14Gun2Hafta;

  /// No description provided for @str10Bolum.
  ///
  /// In en, this message translates to:
  /// **'10 episodes'**
  String get str10Bolum;

  /// No description provided for @henuzCinsiyetVerisiBulunmuyor.
  ///
  /// In en, this message translates to:
  /// **'There is no gender data yet.'**
  String get henuzCinsiyetVerisiBulunmuyor;

  /// No description provided for @platformKurallariKullanimKosullari.
  ///
  /// In en, this message translates to:
  /// **'Platform rules, terms of use and privacy policies.'**
  String get platformKurallariKullanimKosullari;

  /// No description provided for @hikayelerinizdeVeYorumlarinizdaGorunecek.
  ///
  /// In en, this message translates to:
  /// **'Circular avatar that will appear in your stories and comments.'**
  String get hikayelerinizdeVeYorumlarinizdaGorunecek;

  /// No description provided for @sehirDagilimi.
  ///
  /// In en, this message translates to:
  /// **'🏙️ CITY DISTRIBUTION'**
  String get sehirDagilimi;

  /// No description provided for @tumKullanicilaraBildirimGonderir.
  ///
  /// In en, this message translates to:
  /// **'Sends notification to all users.'**
  String get tumKullanicilaraBildirimGonderir;

  /// No description provided for @tumHayaletVerileriSiler.
  ///
  /// In en, this message translates to:
  /// **'Deletes all ghost data and syncs the counters to real data.'**
  String get tumHayaletVerileriSiler;

  /// No description provided for @altin.
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get altin;

  /// No description provided for @enCokBegenilen.
  ///
  /// In en, this message translates to:
  /// **'Most Liked'**
  String get enCokBegenilen;

  /// No description provided for @magazaUrunId.
  ///
  /// In en, this message translates to:
  /// **'STORE PRODUCT ID'**
  String get magazaUrunId;

  /// No description provided for @enFazla2Secenek.
  ///
  /// In en, this message translates to:
  /// **'Maximum 2 options'**
  String get enFazla2Secenek;

  /// No description provided for @kisaBirAltNot.
  ///
  /// In en, this message translates to:
  /// **'You can add a brief footnote or context.'**
  String get kisaBirAltNot;

  /// No description provided for @kapakResmiSec.
  ///
  /// In en, this message translates to:
  /// **'Select Cover Image'**
  String get kapakResmiSec;

  /// No description provided for @kullanicilaraGosterilecekDuyuruMetni.
  ///
  /// In en, this message translates to:
  /// **'Announcement text to be shown to users...'**
  String get kullanicilaraGosterilecekDuyuruMetni;

  /// No description provided for @buBolumuSilmekIstediginize.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this section? This action cannot be undone.'**
  String get buBolumuSilmekIstediginize;

  /// No description provided for @nasilYapilir.
  ///
  /// In en, this message translates to:
  /// **'How To?'**
  String get nasilYapilir;

  /// No description provided for @dileOzelBildirim.
  ///
  /// In en, this message translates to:
  /// **'LANGUAGE SPECIFIC NOTICE'**
  String get dileOzelBildirim;

  /// No description provided for @fotografYuklenemediE.
  ///
  /// In en, this message translates to:
  /// **'Failed to load photo: e'**
  String get fotografYuklenemediE;

  /// No description provided for @yeniBolumOlusturulduVe.
  ///
  /// In en, this message translates to:
  /// **'New section created and linked: placeholderTitle'**
  String get yeniBolumOlusturulduVe;

  /// No description provided for @kanalaHenuzMesajGonderilmemis.
  ///
  /// In en, this message translates to:
  /// **'No messages have been sent to the channel yet.'**
  String get kanalaHenuzMesajGonderilmemis;

  /// No description provided for @ozelBirArkaPlan.
  ///
  /// In en, this message translates to:
  /// **'Upload a custom background photo or customize color gradients.'**
  String get ozelBirArkaPlan;

  /// No description provided for @yeniDuyuru.
  ///
  /// In en, this message translates to:
  /// **'NEW ANNOUNCEMENT'**
  String get yeniDuyuru;

  /// No description provided for @str90Gun3Ay.
  ///
  /// In en, this message translates to:
  /// **'90 Days (3 Months)'**
  String get str90Gun3Ay;

  /// No description provided for @duyuruSilindi.
  ///
  /// In en, this message translates to:
  /// **'The announcement has been deleted.'**
  String get duyuruSilindi;

  /// No description provided for @hataSnapshoterror.
  ///
  /// In en, this message translates to:
  /// **'Error: snapshot.error'**
  String get hataSnapshoterror;

  /// No description provided for @yorumGonderilemedi.
  ///
  /// In en, this message translates to:
  /// **'Comment could not be sent.'**
  String get yorumGonderilemedi;

  /// No description provided for @duyuruyuSil.
  ///
  /// In en, this message translates to:
  /// **'Delete Announcement'**
  String get duyuruyuSil;

  /// No description provided for @buHikayeyeIlkYorumu.
  ///
  /// In en, this message translates to:
  /// **'Be the first to comment on this story!'**
  String get buHikayeyeIlkYorumu;

  /// No description provided for @ilkBolumuYaz.
  ///
  /// In en, this message translates to:
  /// **'Write the First Chapter'**
  String get ilkBolumuYaz;

  /// No description provided for @gelismisDuzenleyici.
  ///
  /// In en, this message translates to:
  /// **'Advanced Editor'**
  String get gelismisDuzenleyici;

  /// No description provided for @bildirimIcerigi.
  ///
  /// In en, this message translates to:
  /// **'Notification Content'**
  String get bildirimIcerigi;

  /// No description provided for @bolumBasligi.
  ///
  /// In en, this message translates to:
  /// **'Section Title...'**
  String get bolumBasligi;

  /// No description provided for @buHikayeninTelifHaklari.
  ///
  /// In en, this message translates to:
  /// **'The copyrights of this story belong to me.'**
  String get buHikayeninTelifHaklari;

  /// No description provided for @coinMiktari1.
  ///
  /// In en, this message translates to:
  /// **'Amount of Coins'**
  String get coinMiktari1;

  /// No description provided for @sesEslemeleriKaydedildi.
  ///
  /// In en, this message translates to:
  /// **'Voice matches recorded!'**
  String get sesEslemeleriKaydedildi;

  /// No description provided for @str3YazarNotuAciklama.
  ///
  /// In en, this message translates to:
  /// **'3. Author\'s Note / Description (Optional)'**
  String get str3YazarNotuAciklama;

  /// No description provided for @kirpBaslangic.
  ///
  /// In en, this message translates to:
  /// **'Trim Start'**
  String get kirpBaslangic;

  /// No description provided for @eserlerinizdenKazancEldeEdin.
  ///
  /// In en, this message translates to:
  /// **'Earn money from your works, increase your author status and participate in events.'**
  String get eserlerinizdenKazancEldeEdin;

  /// No description provided for @enCokOkunan.
  ///
  /// In en, this message translates to:
  /// **'Most Read'**
  String get enCokOkunan;

  /// No description provided for @cokDilliPopupDuyuru.
  ///
  /// In en, this message translates to:
  /// **'✅ Multilingual pop-up announcement published successfully!'**
  String get cokDilliPopupDuyuru;

  /// No description provided for @sesliOkumaTts.
  ///
  /// In en, this message translates to:
  /// **'Read Aloud (TTS)'**
  String get sesliOkumaTts;

  /// No description provided for @fiyatCurrencysym.
  ///
  /// In en, this message translates to:
  /// **'PRICE (currencySym)'**
  String get fiyatCurrencysym;

  /// No description provided for @onizleTest.
  ///
  /// In en, this message translates to:
  /// **'Preview (Test)'**
  String get onizleTest;

  /// No description provided for @ceviriHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Translation error: e'**
  String get ceviriHatasiE;

  /// No description provided for @hataE.
  ///
  /// In en, this message translates to:
  /// **'Error: e'**
  String get hataE;

  /// No description provided for @sesDosyasiSecilirkenHata.
  ///
  /// In en, this message translates to:
  /// **'Error selecting audio file: e'**
  String get sesDosyasiSecilirkenHata;

  /// No description provided for @konumAlinamadiE.
  ///
  /// In en, this message translates to:
  /// **'Failed to get location: e'**
  String get konumAlinamadiE;

  /// No description provided for @kayitSirasiVerileriniOnarir.
  ///
  /// In en, this message translates to:
  /// **'Repairs save sequence data.'**
  String get kayitSirasiVerileriniOnarir;

  /// No description provided for @tumKullanicilaraBasariylaIletildi.
  ///
  /// In en, this message translates to:
  /// **'✅ Successfully delivered to all users.'**
  String get tumKullanicilaraBasariylaIletildi;

  /// No description provided for @anaSayfayaDon.
  ///
  /// In en, this message translates to:
  /// **'Return to Home Page'**
  String get anaSayfayaDon;

  /// No description provided for @yeniSohbetBaslat.
  ///
  /// In en, this message translates to:
  /// **'Start New Chat'**
  String get yeniSohbetBaslat;

  /// No description provided for @satis.
  ///
  /// In en, this message translates to:
  /// **'SALES'**
  String get satis;

  /// No description provided for @vazgec.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get vazgec;

  /// No description provided for @okuyucularinDikkatiniCekecekVurucu.
  ///
  /// In en, this message translates to:
  /// **'Write a punchy sentence or quote that will catch the readers\' attention.'**
  String get okuyucularinDikkatiniCekecekVurucu;

  /// No description provided for @reklamsizDeneyimOzelBolumler.
  ///
  /// In en, this message translates to:
  /// **'Upgrade for an ad-free experience, exclusive episodes and more.'**
  String get reklamsizDeneyimOzelBolumler;

  /// No description provided for @koleksiyonAdi.
  ///
  /// In en, this message translates to:
  /// **'Collection name...'**
  String get koleksiyonAdi;

  /// No description provided for @yeniYorum.
  ///
  /// In en, this message translates to:
  /// **'New Comment'**
  String get yeniYorum;

  /// No description provided for @hikayenizOkuyucularaGorunurHale.
  ///
  /// In en, this message translates to:
  /// **'Your story will become visible to readers. Do you want to continue?'**
  String get hikayenizOkuyucularaGorunurHale;

  /// No description provided for @kucult.
  ///
  /// In en, this message translates to:
  /// **'reduce'**
  String get kucult;

  /// No description provided for @sistemOnarildiResult.
  ///
  /// In en, this message translates to:
  /// **'✅ System Repaired: result['**
  String get sistemOnarildiResult;

  /// No description provided for @topluSistemMesaji.
  ///
  /// In en, this message translates to:
  /// **'Bulk System Message'**
  String get topluSistemMesaji;

  /// No description provided for @str365Gun1Yil.
  ///
  /// In en, this message translates to:
  /// **'365 Days (1 Year)'**
  String get str365Gun1Yil;

  /// No description provided for @burasiHenuzBaglanmadi.
  ///
  /// In en, this message translates to:
  /// **'This Place is Not Connected Yet!'**
  String get burasiHenuzBaglanmadi;

  /// No description provided for @dileOzelTopluBildirim.
  ///
  /// In en, this message translates to:
  /// **'Language-Specific Bulk Notification'**
  String get dileOzelTopluBildirim;

  /// No description provided for @mesajIcerigi.
  ///
  /// In en, this message translates to:
  /// **'Message Content'**
  String get mesajIcerigi;

  /// No description provided for @ustaSeslendirmenlerdenDinleyebileceginizBolumler.
  ///
  /// In en, this message translates to:
  /// **'Episodes you can listen to from master voice actors'**
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler;

  /// No description provided for @ayarlarYakindaEklenecek.
  ///
  /// In en, this message translates to:
  /// **'Settings will be added soon'**
  String get ayarlarYakindaEklenecek;

  /// No description provided for @simdiYukselt.
  ///
  /// In en, this message translates to:
  /// **'UPGRADE NOW'**
  String get simdiYukselt;

  /// No description provided for @yorumBegenisi.
  ///
  /// In en, this message translates to:
  /// **'Comment Likes'**
  String get yorumBegenisi;

  /// No description provided for @oynatmaHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Playback error: e'**
  String get oynatmaHatasiE;

  /// No description provided for @gorselAfisUrlIstege.
  ///
  /// In en, this message translates to:
  /// **'Image / Banner URL (Optional - Common)'**
  String get gorselAfisUrlIstege;

  /// No description provided for @hemenBaslayalim.
  ///
  /// In en, this message translates to:
  /// **'Let\'s Get Started Now!'**
  String get hemenBaslayalim;

  /// No description provided for @gecersizGorselUrl.
  ///
  /// In en, this message translates to:
  /// **'⚠️ Invalid Image URL'**
  String get gecersizGorselUrl;

  /// No description provided for @ileri.
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get ileri;

  /// No description provided for @gumus.
  ///
  /// In en, this message translates to:
  /// **'Silver'**
  String get gumus;

  /// No description provided for @yazarlar.
  ///
  /// In en, this message translates to:
  /// **'Authors'**
  String get yazarlar;

  /// No description provided for @siteyeDon.
  ///
  /// In en, this message translates to:
  /// **'Return to Site'**
  String get siteyeDon;

  /// No description provided for @destekYaniti.
  ///
  /// In en, this message translates to:
  /// **'Support Response'**
  String get destekYaniti;

  /// No description provided for @kesifAkisindaAlintiPaylasin.
  ///
  /// In en, this message translates to:
  /// **'Share quotes in the discovery feed'**
  String get kesifAkisindaAlintiPaylasin;

  /// No description provided for @str1HikayeBaglantisiIstege.
  ///
  /// In en, this message translates to:
  /// **'1. Story Link (Optional)'**
  String get str1HikayeBaglantisiIstege;

  /// No description provided for @usernameStreakGunSeri.
  ///
  /// In en, this message translates to:
  /// **'@username • 🔥 streak day serial • ⭐ xp'**
  String get usernameStreakGunSeri;

  /// No description provided for @aylikOtomatikYenilenir.
  ///
  /// In en, this message translates to:
  /// **'Automatically renewed monthly'**
  String get aylikOtomatikYenilenir;

  /// No description provided for @ornIncele.
  ///
  /// In en, this message translates to:
  /// **'Ex: Review'**
  String get ornIncele;

  /// No description provided for @yetiskinIcerik18.
  ///
  /// In en, this message translates to:
  /// **'Adult Content (18+)'**
  String get yetiskinIcerik18;

  /// No description provided for @yorumunuzGonderildi.
  ///
  /// In en, this message translates to:
  /// **'Your comment has been sent!'**
  String get yorumunuzGonderildi;

  /// No description provided for @baskaBirHikayedenIlham.
  ///
  /// In en, this message translates to:
  /// **'Inspired by another story'**
  String get baskaBirHikayedenIlham;

  /// No description provided for @baslikVeIcerikBos.
  ///
  /// In en, this message translates to:
  /// **'Title and content cannot be empty!'**
  String get baslikVeIcerikBos;

  /// No description provided for @lutfenOnceBirDilde.
  ///
  /// In en, this message translates to:
  /// **'Please write title and message in one language first, then auto-translate.'**
  String get lutfenOnceBirDilde;

  /// No description provided for @herkeseGonder.
  ///
  /// In en, this message translates to:
  /// **'SEND TO EVERYONE'**
  String get herkeseGonder;

  /// No description provided for @kapakFotografi.
  ///
  /// In en, this message translates to:
  /// **'Cover Photo'**
  String get kapakFotografi;

  /// No description provided for @cikar.
  ///
  /// In en, this message translates to:
  /// **'INTEREST'**
  String get cikar;

  /// No description provided for @henuzYasVerisiBulunmuyor.
  ///
  /// In en, this message translates to:
  /// **'There is no age data yet.'**
  String get henuzYasVerisiBulunmuyor;

  /// No description provided for @baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase.
  ///
  /// In en, this message translates to:
  /// **'Title (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *'**
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase;

  /// No description provided for @lutfenBirAlintiVeya.
  ///
  /// In en, this message translates to:
  /// **'Please enter a quote or teaser text.'**
  String get lutfenBirAlintiVeya;

  /// No description provided for @mesajiniz.
  ///
  /// In en, this message translates to:
  /// **'Your message...'**
  String get mesajiniz;

  /// No description provided for @hataOlustuE.
  ///
  /// In en, this message translates to:
  /// **'Error occurred: e'**
  String get hataOlustuE;

  /// No description provided for @bildirimlerGonderiliyor.
  ///
  /// In en, this message translates to:
  /// **'🚀 Notifications are being sent...'**
  String get bildirimlerGonderiliyor;

  /// No description provided for @yalnizcaCodex.
  ///
  /// In en, this message translates to:
  /// **'Codex only'**
  String get yalnizcaCodex;

  /// No description provided for @toplulugunEnCokOkudugu.
  ///
  /// In en, this message translates to:
  /// **'The stories the community reads and talks about the most'**
  String get toplulugunEnCokOkudugu;

  /// No description provided for @ortakliktanCikar.
  ///
  /// In en, this message translates to:
  /// **'Exit Partnership'**
  String get ortakliktanCikar;

  /// No description provided for @bolumKaydedildi.
  ///
  /// In en, this message translates to:
  /// **'Episode recorded'**
  String get bolumKaydedildi;

  /// No description provided for @sistemYonetimiModerasyonFinans.
  ///
  /// In en, this message translates to:
  /// **'Access system administration, moderation, finance and showcase tools.'**
  String get sistemYonetimiModerasyonFinans;

  /// No description provided for @alintilandi.
  ///
  /// In en, this message translates to:
  /// **'Quoted'**
  String get alintilandi;

  /// No description provided for @dahaFazlaGor.
  ///
  /// In en, this message translates to:
  /// **'See More'**
  String get dahaFazlaGor;

  /// No description provided for @sihirbazlaBaslaGiris2.
  ///
  /// In en, this message translates to:
  /// **'Start with Wizard (Intro + 2 Endings)'**
  String get sihirbazlaBaslaGiris2;

  /// No description provided for @str1Gun.
  ///
  /// In en, this message translates to:
  /// **'1 Day'**
  String get str1Gun;

  /// No description provided for @gorselGonder.
  ///
  /// In en, this message translates to:
  /// **'Send Image'**
  String get gorselGonder;

  /// No description provided for @bekleyenAbonelikBasvurusuYok.
  ///
  /// In en, this message translates to:
  /// **'THERE ARE NO PENDING SUBSCRIPTION APPLICATIONS.'**
  String get bekleyenAbonelikBasvurusuYok;

  /// No description provided for @sesliHikayelerAnlatilar.
  ///
  /// In en, this message translates to:
  /// **'🎙️ Audio Stories & Narratives'**
  String get sesliHikayelerAnlatilar;

  /// No description provided for @bolumSilindi.
  ///
  /// In en, this message translates to:
  /// **'Section deleted'**
  String get bolumSilindi;

  /// No description provided for @ornHarikaHaber.
  ///
  /// In en, this message translates to:
  /// **'Ex: Great News! 🌸'**
  String get ornHarikaHaber;

  /// No description provided for @hikayeniziDetaylandirinVeDunyayla.
  ///
  /// In en, this message translates to:
  /// **'Detail your story and share it with the world'**
  String get hikayeniziDetaylandirinVeDunyayla;

  /// No description provided for @hikayeleriniKesfetYazVe.
  ///
  /// In en, this message translates to:
  /// **'Discover, write and share your stories.'**
  String get hikayeleriniKesfetYazVe;

  /// No description provided for @hikayeyiGoruntule.
  ///
  /// In en, this message translates to:
  /// **'View Story'**
  String get hikayeyiGoruntule;

  /// No description provided for @bildirimBasligi.
  ///
  /// In en, this message translates to:
  /// **'Notification Title'**
  String get bildirimBasligi;

  /// No description provided for @ornYeniBolumYayinlandi.
  ///
  /// In en, this message translates to:
  /// **'Ex: The new episode has been released, read it now! 📖✨'**
  String get ornYeniBolumYayinlandi;

  /// No description provided for @toplulugunYeniParlayanYazarlari.
  ///
  /// In en, this message translates to:
  /// **'New shining writers of the community'**
  String get toplulugunYeniParlayanYazarlari;

  /// No description provided for @silinecek.
  ///
  /// In en, this message translates to:
  /// **'Will be deleted'**
  String get silinecek;

  /// No description provided for @buPaneleErismekIcin.
  ///
  /// In en, this message translates to:
  /// **'You must log in to access this panel.'**
  String get buPaneleErismekIcin;

  /// No description provided for @str2AlintiTeaserMetni.
  ///
  /// In en, this message translates to:
  /// **'2. Quote & Teaser Text'**
  String get str2AlintiTeaserMetni;

  /// No description provided for @henuzAktifOkurVerisi.
  ///
  /// In en, this message translates to:
  /// **'There is no active reader data yet.'**
  String get henuzAktifOkurVerisi;

  /// No description provided for @tirnakIcineAl.
  ///
  /// In en, this message translates to:
  /// **'❝ Enclose it in quotes'**
  String get tirnakIcineAl;

  /// No description provided for @ornBolum4.
  ///
  /// In en, this message translates to:
  /// **'Ex: Chapter 4'**
  String get ornBolum4;

  /// No description provided for @cokDilliDuyuruGuncellendi.
  ///
  /// In en, this message translates to:
  /// **'✅ Multilingual announcement updated!'**
  String get cokDilliDuyuruGuncellendi;

  /// No description provided for @countKullaniciGuncellendiRepaired.
  ///
  /// In en, this message translates to:
  /// **'✅ count user updated, repaired missing profile!'**
  String get countKullaniciGuncellendiRepaired;

  /// No description provided for @yuksekPuanliKesfedilmeyiBekleyen.
  ///
  /// In en, this message translates to:
  /// **'Hidden pearls with high scores waiting to be discovered'**
  String get yuksekPuanliKesfedilmeyiBekleyen;

  /// No description provided for @fiyat.
  ///
  /// In en, this message translates to:
  /// **'PRICE (\\)'**
  String get fiyat;

  /// No description provided for @kirpBitisSil.
  ///
  /// In en, this message translates to:
  /// **'Trim End (Delete)'**
  String get kirpBitisSil;

  /// No description provided for @kapsamliSistemOnarimi.
  ///
  /// In en, this message translates to:
  /// **'Comprehensive System Repair'**
  String get kapsamliSistemOnarimi;

  /// No description provided for @romanVeyaOykuKurgusu.
  ///
  /// In en, this message translates to:
  /// **'Create a novel or short story'**
  String get romanVeyaOykuKurgusu;

  /// No description provided for @str4GorselDegradeTasarimi.
  ///
  /// In en, this message translates to:
  /// **'4. Visual & Gradient Design'**
  String get str4GorselDegradeTasarimi;

  /// No description provided for @henuzBolumEklenmemis.
  ///
  /// In en, this message translates to:
  /// **'No chapters have been added yet.'**
  String get henuzBolumEklenmemis;

  /// No description provided for @lutfenBirAlintiVeya1.
  ///
  /// In en, this message translates to:
  /// **'Please write a quote or blurb.'**
  String get lutfenBirAlintiVeya1;

  /// No description provided for @teaserPaylas.
  ///
  /// In en, this message translates to:
  /// **'Share Teaser'**
  String get teaserPaylas;

  /// No description provided for @monetizationAndResponsibilities.
  ///
  /// In en, this message translates to:
  /// **'Earning money, purchasing and responsibilities'**
  String get monetizationAndResponsibilities;

  /// No description provided for @voiceMappingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Voice matches recorded!'**
  String get voiceMappingsSaved;

  /// No description provided for @storyLinkOptional.
  ///
  /// In en, this message translates to:
  /// **'1. Story Link (Optional)'**
  String get storyLinkOptional;

  /// No description provided for @quoteTeaserTextTitle.
  ///
  /// In en, this message translates to:
  /// **'2. Quote & Teaser Text'**
  String get quoteTeaserTextTitle;

  /// No description provided for @writeCatchySentenceOrQuote.
  ///
  /// In en, this message translates to:
  /// **'Write a punchy sentence or quote that will catch the readers\' attention.'**
  String get writeCatchySentenceOrQuote;

  /// No description provided for @authorNoteOptional.
  ///
  /// In en, this message translates to:
  /// **'3. Author\'s Note / Description (Optional)'**
  String get authorNoteOptional;

  /// No description provided for @addShortNoteOrContext.
  ///
  /// In en, this message translates to:
  /// **'You can add a brief footnote or context.'**
  String get addShortNoteOrContext;

  /// No description provided for @imageAndGradientDesign.
  ///
  /// In en, this message translates to:
  /// **'4. Visual & Gradient Design'**
  String get imageAndGradientDesign;

  /// No description provided for @uploadCustomBackgroundOrGradients.
  ///
  /// In en, this message translates to:
  /// **'Upload a custom background photo or customize color gradients.'**
  String get uploadCustomBackgroundOrGradients;

  /// No description provided for @copyrightBelongsToMe.
  ///
  /// In en, this message translates to:
  /// **'The copyrights of this story belong to me.'**
  String get copyrightBelongsToMe;

  /// No description provided for @matureContent18.
  ///
  /// In en, this message translates to:
  /// **'Adult Content (18+)'**
  String get matureContent18;

  /// No description provided for @storyContainsMatureContent.
  ///
  /// In en, this message translates to:
  /// **'This story contains adult content.'**
  String get storyContainsMatureContent;

  /// No description provided for @exclusiveSeriesOnlyOnCodex.
  ///
  /// In en, this message translates to:
  /// **'Exclusive series that you can only read on Codex'**
  String get exclusiveSeriesOnlyOnCodex;

  /// No description provided for @mostReadAndDiscussedStories.
  ///
  /// In en, this message translates to:
  /// **'The stories the community reads and talks about the most'**
  String get mostReadAndDiscussedStories;

  /// No description provided for @top10ReadStories.
  ///
  /// In en, this message translates to:
  /// **'Top 10 Most Read Stories'**
  String get top10ReadStories;

  /// No description provided for @audioStoriesAndNarrations.
  ///
  /// In en, this message translates to:
  /// **'🎙️ Audio Stories & Narratives'**
  String get audioStoriesAndNarrations;

  /// No description provided for @episodesNarratedByMasters.
  ///
  /// In en, this message translates to:
  /// **'Episodes you can listen to from master voice actors'**
  String get episodesNarratedByMasters;

  /// No description provided for @magicAdventureSchoolUniverses.
  ///
  /// In en, this message translates to:
  /// **'Magic, adventure, school and immersive universes'**
  String get magicAdventureSchoolUniverses;

  /// No description provided for @newShiningAuthorsOfCommunity.
  ///
  /// In en, this message translates to:
  /// **'New shining writers of the community'**
  String get newShiningAuthorsOfCommunity;

  /// No description provided for @hiddenGemsWaitingToBeDiscovered.
  ///
  /// In en, this message translates to:
  /// **'Hidden pearls with high scores waiting to be discovered'**
  String get hiddenGemsWaitingToBeDiscovered;

  /// No description provided for @manageAccountSecurityPreferences.
  ///
  /// In en, this message translates to:
  /// **'Manage your account security and user preferences.'**
  String get manageAccountSecurityPreferences;

  /// No description provided for @earnFromWorksAndJoinEvents.
  ///
  /// In en, this message translates to:
  /// **'Earn money from your works, increase your author status and participate in events.'**
  String get earnFromWorksAndJoinEvents;

  /// No description provided for @platformRulesTermsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Platform rules, terms of use and privacy policies.'**
  String get platformRulesTermsPrivacy;

  /// No description provided for @accessAdminToolsAndFinance.
  ///
  /// In en, this message translates to:
  /// **'Access system administration, moderation, finance and showcase tools.'**
  String get accessAdminToolsAndFinance;

  /// No description provided for @startNewStory.
  ///
  /// In en, this message translates to:
  /// **'Start New Story'**
  String get startNewStory;

  /// No description provided for @createNovelOrStoryPlot.
  ///
  /// In en, this message translates to:
  /// **'Create a novel or short story'**
  String get createNovelOrStoryPlot;

  /// No description provided for @shareQuoteInExploreFeed.
  ///
  /// In en, this message translates to:
  /// **'Share quotes in the discovery feed'**
  String get shareQuoteInExploreFeed;

  /// No description provided for @supportReply.
  ///
  /// In en, this message translates to:
  /// **'Support Response'**
  String get supportReply;

  /// No description provided for @invalidImageUrlWarning.
  ///
  /// In en, this message translates to:
  /// **'⚠️ Invalid Image URL'**
  String get invalidImageUrlWarning;

  /// No description provided for @incomeHeader.
  ///
  /// In en, this message translates to:
  /// **'INCOME'**
  String get incomeHeader;

  /// No description provided for @expenseHeader.
  ///
  /// In en, this message translates to:
  /// **'GOES'**
  String get expenseHeader;

  /// No description provided for @salesHeader.
  ///
  /// In en, this message translates to:
  /// **'SALE'**
  String get salesHeader;

  /// No description provided for @bulkSystemMessage.
  ///
  /// In en, this message translates to:
  /// **'Bulk System Message'**
  String get bulkSystemMessage;

  /// No description provided for @sendsNotificationToAllUsers.
  ///
  /// In en, this message translates to:
  /// **'Sends notification to all users.'**
  String get sendsNotificationToAllUsers;

  /// No description provided for @languageSpecificBulkNotification.
  ///
  /// In en, this message translates to:
  /// **'Language-Specific Bulk Notification'**
  String get languageSpecificBulkNotification;

  /// No description provided for @sendsDecoratedNotificationsByLang.
  ///
  /// In en, this message translates to:
  /// **'It sends emoji flower notifications according to the users\' device language.'**
  String get sendsDecoratedNotificationsByLang;

  /// No description provided for @updateRankings.
  ///
  /// In en, this message translates to:
  /// **'Update Ranking'**
  String get updateRankings;

  /// No description provided for @repairsRecordOrderData.
  ///
  /// In en, this message translates to:
  /// **'Repairs save sequence data.'**
  String get repairsRecordOrderData;

  /// No description provided for @comprehensiveSystemRepair.
  ///
  /// In en, this message translates to:
  /// **'Comprehensive System Repair'**
  String get comprehensiveSystemRepair;

  /// No description provided for @deletesGhostDataAndSyncsCounters.
  ///
  /// In en, this message translates to:
  /// **'Deletes all ghost data and syncs the counters to real data.'**
  String get deletesGhostDataAndSyncsCounters;

  /// No description provided for @coverPhotoLabel.
  ///
  /// In en, this message translates to:
  /// **'Cover Photo'**
  String get coverPhotoLabel;

  /// No description provided for @coverPhotoDesc.
  ///
  /// In en, this message translates to:
  /// **'Large image that will appear at the top of your profile. Recommended: 1500x500px'**
  String get coverPhotoDesc;

  /// No description provided for @profilePhotoLabel.
  ///
  /// In en, this message translates to:
  /// **'Profile Photo'**
  String get profilePhotoLabel;

  /// No description provided for @profilePhotoDesc.
  ///
  /// In en, this message translates to:
  /// **'Circular avatar that will appear in your stories and comments.'**
  String get profilePhotoDesc;

  /// No description provided for @silverTier.
  ///
  /// In en, this message translates to:
  /// **'silver'**
  String get silverTier;

  /// No description provided for @goldTier.
  ///
  /// In en, this message translates to:
  /// **'gold'**
  String get goldTier;

  /// No description provided for @payAction.
  ///
  /// In en, this message translates to:
  /// **'PAY'**
  String get payAction;

  /// No description provided for @deleteStoryPermanentlyDesc.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone. Your story, its chapters and characters are completely deleted.'**
  String get deleteStoryPermanentlyDesc;

  /// No description provided for @sendAction.
  ///
  /// In en, this message translates to:
  /// **'SEND'**
  String get sendAction;

  /// No description provided for @quotedLabel.
  ///
  /// In en, this message translates to:
  /// **'Quoted'**
  String get quotedLabel;

  /// No description provided for @likesLabel.
  ///
  /// In en, this message translates to:
  /// **'like'**
  String get likesLabel;

  /// No description provided for @commentLikesLabel.
  ///
  /// In en, this message translates to:
  /// **'Comment Likes'**
  String get commentLikesLabel;

  /// No description provided for @newReplyLabel.
  ///
  /// In en, this message translates to:
  /// **'New Reply'**
  String get newReplyLabel;

  /// No description provided for @chaptersHeader.
  ///
  /// In en, this message translates to:
  /// **'SECTIONS'**
  String get chaptersHeader;

  /// No description provided for @appearanceHeader.
  ///
  /// In en, this message translates to:
  /// **'VIEW'**
  String get appearanceHeader;

  /// No description provided for @libraryNav.
  ///
  /// In en, this message translates to:
  /// **'library'**
  String get libraryNav;

  /// No description provided for @evetOkumaEkraninda.
  ///
  /// In en, this message translates to:
  /// **'Yes! On the reading screen'**
  String get evetOkumaEkraninda;

  /// No description provided for @epikDunyalar.
  ///
  /// In en, this message translates to:
  /// **'Epic Worlds'**
  String get epikDunyalar;

  /// No description provided for @kaldiginYerdenDevamEt.
  ///
  /// In en, this message translates to:
  /// **'Continue Where You Left Off'**
  String get kaldiginYerdenDevamEt;

  /// No description provided for @zamanBirYanilsamaydiBiz.
  ///
  /// In en, this message translates to:
  /// **'Time was an illusion; We were two souls lost in that illusion.'**
  String get zamanBirYanilsamaydiBiz;

  /// No description provided for @fiyatlandirmaAyarlariniDuzenlemekIcin.
  ///
  /// In en, this message translates to:
  /// **'To edit pricing settings, you must first have published a paid original work from the author portal.'**
  String get fiyatlandirmaAyarlariniDuzenlemekIcin;

  /// No description provided for @danAlmakGerekebilirVeya.
  ///
  /// In en, this message translates to:
  /// **'You may need to get it from or simply MainScreen'**
  String get danAlmakGerekebilirVeya;

  /// No description provided for @sifremiUnuttum.
  ///
  /// In en, this message translates to:
  /// **'Forgot my password?'**
  String get sifremiUnuttum;

  /// No description provided for @kalbimeDanisirim.
  ///
  /// In en, this message translates to:
  /// **'I consult my heart'**
  String get kalbimeDanisirim;

  /// No description provided for @hikayeDunyasiBirHikayenin.
  ///
  /// In en, this message translates to:
  /// **'Story World is a special section that allows you to detail the universe of a story. It has three tabs:\\n\\n• Characters: Profiles, characteristics and relationships of the characters in the story.\\n• World & Dictionary: Terms, places and concepts specific to the story.\\n• Timeline: Chronological order of events in the story.\\n\\nOn the story detail page.'**
  String get hikayeDunyasiBirHikayenin;

  /// No description provided for @tartismaCodex.
  ///
  /// In en, this message translates to:
  /// **'Discussion - Codex'**
  String get tartismaCodex;

  /// No description provided for @chaptercountBolum.
  ///
  /// In en, this message translates to:
  /// **'{chapterCount} Chapter'**
  String chaptercountBolum(Object chapterCount);

  /// No description provided for @yazarlikRozetHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Authorship badge error: {e}'**
  String yazarlikRozetHatasiE(Object e);

  /// No description provided for @hivecacheservicekeypublicprofilewidgetuserid.
  ///
  /// In en, this message translates to:
  /// **'{HiveCacheService}.keyPublicProfile{widget}.userId'**
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget);

  /// No description provided for @performansMetrikleri.
  ///
  /// In en, this message translates to:
  /// **'PERFORMANCE METRICS'**
  String get performansMetrikleri;

  /// No description provided for @hikayeDiliniSecin.
  ///
  /// In en, this message translates to:
  /// **'Choose story language'**
  String get hikayeDiliniSecin;

  /// No description provided for @maceraVeKesif.
  ///
  /// In en, this message translates to:
  /// **'Adventure and exploration'**
  String get maceraVeKesif;

  /// No description provided for @baglanmadi.
  ///
  /// In en, this message translates to:
  /// **'Not connected!'**
  String get baglanmadi;

  /// No description provided for @islemIptalEdildi.
  ///
  /// In en, this message translates to:
  /// **'The transaction has been cancelled.'**
  String get islemIptalEdildi;

  /// No description provided for @googlePlayStoreGuvenli.
  ///
  /// In en, this message translates to:
  /// **'Google Play Store Secure Payment'**
  String get googlePlayStoreGuvenli;

  /// No description provided for @totallangsKayitliKullanici.
  ///
  /// In en, this message translates to:
  /// **'{totalLangs} Registered User'**
  String totallangsKayitliKullanici(Object totalLangs);

  /// No description provided for @bitisZamaniBaslangictanIleri.
  ///
  /// In en, this message translates to:
  /// **'The end time must be ahead of the start!'**
  String get bitisZamaniBaslangictanIleri;

  /// No description provided for @kuslar.
  ///
  /// In en, this message translates to:
  /// **'birds'**
  String get kuslar;

  /// No description provided for @ispanya.
  ///
  /// In en, this message translates to:
  /// **'Spain'**
  String get ispanya;

  /// No description provided for @ctrOrani.
  ///
  /// In en, this message translates to:
  /// **'CTR Rate'**
  String get ctrOrani;

  /// No description provided for @premium.
  ///
  /// In en, this message translates to:
  /// **'Premium\\'**
  String get premium;

  /// No description provided for @hizliGecildi.
  ///
  /// In en, this message translates to:
  /// **'IT WAS FAST'**
  String get hizliGecildi;

  /// No description provided for @unlockWithCoincostCoins.
  ///
  /// In en, this message translates to:
  /// **'Unlock with {coinCost} Coins'**
  String unlockWithCoincostCoins(Object coinCost);

  /// No description provided for @eklenenWidgetcurrenteffectslength.
  ///
  /// In en, this message translates to:
  /// **'Added: {widget}.currentEffects!.length'**
  String eklenenWidgetcurrenteffectslength(Object widget);

  /// No description provided for @arkaPlanMesajIsleyici.
  ///
  /// In en, this message translates to:
  /// **'Background message handler error: {e}'**
  String arkaPlanMesajIsleyici(Object e);

  /// No description provided for @topluAlimIndirimiTum.
  ///
  /// In en, this message translates to:
  /// **'Bulk Purchase Discount (Entire Book)'**
  String get topluAlimIndirimiTum;

  /// No description provided for @aytugCan.
  ///
  /// In en, this message translates to:
  /// **'Aytug Can'**
  String get aytugCan;

  /// No description provided for @empatiVeSefkat.
  ///
  /// In en, this message translates to:
  /// **'Empathy and compassion'**
  String get empatiVeSefkat;

  /// No description provided for @yetersizBakiyeVeyaBir.
  ///
  /// In en, this message translates to:
  /// **'Insufficient funds or an error has occurred.'**
  String get yetersizBakiyeVeyaBir;

  /// No description provided for @buBolumuSadeceAbonelerinize.
  ///
  /// In en, this message translates to:
  /// **'Make this section only for your subscribers.'**
  String get buBolumuSadeceAbonelerinize;

  /// No description provided for @codexCoinPackage.
  ///
  /// In en, this message translates to:
  /// **'Codex Coin Package'**
  String get codexCoinPackage;

  /// No description provided for @muzikZatenCaliyor.
  ///
  /// In en, this message translates to:
  /// **'The music is already playing.'**
  String get muzikZatenCaliyor;

  /// No description provided for @profilecheckwrapperDebugUidcurrentuseruid.
  ///
  /// In en, this message translates to:
  /// **'🔍 ProfileCheckWrapper Debug: uid={currentUser}?.uid'**
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser);

  /// No description provided for @satisRaporlari.
  ///
  /// In en, this message translates to:
  /// **'Sales Reports'**
  String get satisRaporlari;

  /// No description provided for @subscriptionpricecoins.
  ///
  /// In en, this message translates to:
  /// **'subscriptionPriceCoins'**
  String get subscriptionpricecoins;

  /// No description provided for @goToProfileSettings.
  ///
  /// In en, this message translates to:
  /// **'Go to Profile > Settings > Language to switch between Turkish, English, and other supported languages.'**
  String get goToProfileSettings;

  /// No description provided for @hakkimizda.
  ///
  /// In en, this message translates to:
  /// **'About us'**
  String get hakkimizda;

  /// No description provided for @kategori.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get kategori;

  /// No description provided for @guvendigimInsanlaraSorarim.
  ///
  /// In en, this message translates to:
  /// **'I ask people I trust'**
  String get guvendigimInsanlaraSorarim;

  /// No description provided for @kalpCarpintisi.
  ///
  /// In en, this message translates to:
  /// **'Heart Palpitations'**
  String get kalpCarpintisi;

  /// No description provided for @sistemTemaAyarlari.
  ///
  /// In en, this message translates to:
  /// **'System & Theme Settings'**
  String get sistemTemaAyarlari;

  /// No description provided for @scrollspeedtostringasfixed1xHiz.
  ///
  /// In en, this message translates to:
  /// **'{scrollSpeed}.toStringAsFixed(1)x Speed'**
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed);

  /// No description provided for @platformfeeCoins.
  ///
  /// In en, this message translates to:
  /// **'-{platformFee} Coins'**
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee);

  /// No description provided for @butonuylaErisebilirsiniz.
  ///
  /// In en, this message translates to:
  /// **'You can access it with the button.'**
  String get butonuylaErisebilirsiniz;

  /// No description provided for @epostayiGelenKutunuzdaGoremiyorsaniz.
  ///
  /// In en, this message translates to:
  /// **'If you do not see the email in your inbox, please check your **Spam** folder.'**
  String get epostayiGelenKutunuzdaGoremiyorsaniz;

  /// No description provided for @diffindaysgOnce.
  ///
  /// In en, this message translates to:
  /// **'{diff}.inDaysg ago'**
  String diffindaysgOnce(Object diff);

  /// No description provided for @savastaHangiSilahiSecersin.
  ///
  /// In en, this message translates to:
  /// **'Which weapon would you choose in battle?'**
  String get savastaHangiSilahiSecersin;

  /// No description provided for @insanSesiniOnPlana.
  ///
  /// In en, this message translates to:
  /// **'Brings the human voice to the fore'**
  String get insanSesiniOnPlana;

  /// No description provided for @ilkHikayeniziOlusturmakIcin.
  ///
  /// In en, this message translates to:
  /// **'To create your first story'**
  String get ilkHikayeniziOlusturmakIcin;

  /// No description provided for @aylikAbonelik.
  ///
  /// In en, this message translates to:
  /// **'monthly subscription'**
  String get aylikAbonelik;

  /// No description provided for @gonderiniYenidenPaylasti.
  ///
  /// In en, this message translates to:
  /// **'] reshared your post.'**
  String get gonderiniYenidenPaylasti;

  /// No description provided for @elaraYilmaz.
  ///
  /// In en, this message translates to:
  /// **'Elara Yilmaz'**
  String get elaraYilmaz;

  /// No description provided for @populerAkisHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Popular Stream Error: {e}'**
  String populerAkisHatasiE(Object e);

  /// No description provided for @istatistiklerPerformans.
  ///
  /// In en, this message translates to:
  /// **'Statistics & Performance'**
  String get istatistiklerPerformans;

  /// No description provided for @butonunuKullanin.
  ///
  /// In en, this message translates to:
  /// **'Use the button.'**
  String get butonunuKullanin;

  /// No description provided for @morRuya.
  ///
  /// In en, this message translates to:
  /// **'Purple Dream'**
  String get morRuya;

  /// No description provided for @ruyalarindaNeGorursun.
  ///
  /// In en, this message translates to:
  /// **'What do you see in your dreams?'**
  String get ruyalarindaNeGorursun;

  /// No description provided for @liderBenYonetirim.
  ///
  /// In en, this message translates to:
  /// **'Leader — I lead'**
  String get liderBenYonetirim;

  /// No description provided for @studyoYankisi.
  ///
  /// In en, this message translates to:
  /// **'Studio Echo'**
  String get studyoYankisi;

  /// No description provided for @yazarinMelekYatirimcisiOl.
  ///
  /// In en, this message translates to:
  /// **'Become the Author\'s Angel Investor'**
  String get yazarinMelekYatirimcisiOl;

  /// No description provided for @str45CodexCoinsCredited.
  ///
  /// In en, this message translates to:
  /// **'45 Codex Coins credited to your account automatically every month.'**
  String get str45CodexCoinsCredited;

  /// No description provided for @ustCubuktakiZilIkonundan.
  ///
  /// In en, this message translates to:
  /// **'You can access your notifications from the bell icon in the top bar. You will receive notifications of events such as new followers, episode likes, comments and matches.'**
  String get ustCubuktakiZilIkonundan;

  /// No description provided for @formatindanBiriniSecerekBolumlerinizi.
  ///
  /// In en, this message translates to:
  /// **'Start writing your chapters by choosing one of the formats. You can format your text with the advanced rich text editor.'**
  String get formatindanBiriniSecerekBolumlerinizi;

  /// No description provided for @baskalariniKorumayaCalisirim.
  ///
  /// In en, this message translates to:
  /// **'I try to protect others'**
  String get baskalariniKorumayaCalisirim;

  /// No description provided for @hikayeninBuKisminiHenuz.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t written this part of the story yet...'**
  String get hikayeninBuKisminiHenuz;

  /// No description provided for @digerBelirtilmemis.
  ///
  /// In en, this message translates to:
  /// **'Other / Unspecified'**
  String get digerBelirtilmemis;

  /// No description provided for @hikayeTamamlandiMi.
  ///
  /// In en, this message translates to:
  /// **'Is the Story Complete?'**
  String get hikayeTamamlandiMi;

  /// No description provided for @errorFetchingProfileE.
  ///
  /// In en, this message translates to:
  /// **'Error fetching profile: {e}'**
  String errorFetchingProfileE(Object e);

  /// No description provided for @profilAyarlarHesapYonetimi.
  ///
  /// In en, this message translates to:
  /// **'You can permanently delete your account from Profile > Settings > Account Management. Password verification is required for deletion. This action is irreversible and all your stories, comments and data will be permanently deleted.'**
  String get profilAyarlarHesapYonetimi;

  /// No description provided for @abonelikBasarili.
  ///
  /// In en, this message translates to:
  /// **'Subscription successful!'**
  String get abonelikBasarili;

  /// No description provided for @esi.
  ///
  /// In en, this message translates to:
  /// **'wife'**
  String get esi;

  /// No description provided for @sirlar.
  ///
  /// In en, this message translates to:
  /// **'secrets'**
  String get sirlar;

  /// No description provided for @enKaliteliGorunumIcin.
  ///
  /// In en, this message translates to:
  /// **'For the best quality view, we recommend choosing an image with a 1:1 ratio (Square) and at least 1080x1080px in size.'**
  String get enKaliteliGorunumIcin;

  /// No description provided for @rusca.
  ///
  /// In en, this message translates to:
  /// **'🇷🇺 Russian (Русский)'**
  String get rusca;

  /// No description provided for @kisaAciklamaSinopsisBlurb.
  ///
  /// In en, this message translates to:
  /// **'Brief Description (Synopsis / Blurb)'**
  String get kisaAciklamaSinopsisBlurb;

  /// No description provided for @kalkisaSonOnSaniye.
  ///
  /// In en, this message translates to:
  /// **'Ten seconds until takeoff. I didn\'t look back until the world became a little blue dot below. We were the last people alive.'**
  String get kalkisaSonOnSaniye;

  /// No description provided for @ogle.
  ///
  /// In en, this message translates to:
  /// **'noon'**
  String get ogle;

  /// No description provided for @eserUcretlendirmesi.
  ///
  /// In en, this message translates to:
  /// **'Work Pricing'**
  String get eserUcretlendirmesi;

  /// No description provided for @itemremainingdaysGun.
  ///
  /// In en, this message translates to:
  /// **'{item}.remainingDays days'**
  String itemremainingdaysGun(Object item);

  /// No description provided for @birYereBaglanmadiSecmek.
  ///
  /// In en, this message translates to:
  /// **'NOT CONNECTED TO ANYWHERE (Tap to select)'**
  String get birYereBaglanmadiSecmek;

  /// No description provided for @hikayeninMelekYatirimcilariPatron.
  ///
  /// In en, this message translates to:
  /// **'Angel Investors of the Story (Boss Wall)'**
  String get hikayeninMelekYatirimcilariPatron;

  /// No description provided for @yonetimPaneli.
  ///
  /// In en, this message translates to:
  /// **'Administration Panel'**
  String get yonetimPaneli;

  /// No description provided for @dogrulamaEpostasiTekrarGonderildi.
  ///
  /// In en, this message translates to:
  /// **'The verification email has been sent again. Please check your inbox.'**
  String get dogrulamaEpostasiTekrarGonderildi;

  /// No description provided for @yeniProfilCercevenAktif.
  ///
  /// In en, this message translates to:
  /// **'Your new profile frame is active!'**
  String get yeniProfilCercevenAktif;

  /// No description provided for @karanlikOrmanaDogruKossun.
  ///
  /// In en, this message translates to:
  /// **'Let him run towards the dark forest'**
  String get karanlikOrmanaDogruKossun;

  /// No description provided for @yasSiniri.
  ///
  /// In en, this message translates to:
  /// **'Age Limit'**
  String get yasSiniri;

  /// No description provided for @kategori1.
  ///
  /// In en, this message translates to:
  /// **'CATEGORY *'**
  String get kategori1;

  /// No description provided for @seftali.
  ///
  /// In en, this message translates to:
  /// **'🍑 Peach'**
  String get seftali;

  /// No description provided for @coinsCoin.
  ///
  /// In en, this message translates to:
  /// **'{coins}'**
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete);

  /// No description provided for @basarili.
  ///
  /// In en, this message translates to:
  /// **'successful'**
  String get basarili;

  /// No description provided for @ispanyolcaEs.
  ///
  /// In en, this message translates to:
  /// **'Spanish (ES)'**
  String get ispanyolcaEs;

  /// No description provided for @tumReklamlarKaldirilirKesintisiz.
  ///
  /// In en, this message translates to:
  /// **'All ads are removed, uninterrupted reading experience.'**
  String get tumReklamlarKaldirilirKesintisiz;

  /// No description provided for @ortalamaOkunmaHikaye.
  ///
  /// In en, this message translates to:
  /// **'AVERAGE READS / STORIES'**
  String get ortalamaOkunmaHikaye;

  /// No description provided for @derinSulardaGecenBir.
  ///
  /// In en, this message translates to:
  /// **'A struggle for survival in deep waters.'**
  String get derinSulardaGecenBir;

  /// No description provided for @cevrimici.
  ///
  /// In en, this message translates to:
  /// **') • Online'**
  String get cevrimici;

  /// No description provided for @gecmistenSil.
  ///
  /// In en, this message translates to:
  /// **'Delete from History'**
  String get gecmistenSil;

  /// No description provided for @sosyalMedyaBaglantilar.
  ///
  /// In en, this message translates to:
  /// **'Social Media & Links'**
  String get sosyalMedyaBaglantilar;

  /// No description provided for @chaptertitleYayindaHemenOkumaya.
  ///
  /// In en, this message translates to:
  /// **'{chapterTitle} is live! Start reading now.'**
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle);

  /// No description provided for @userProfileSynced.
  ///
  /// In en, this message translates to:
  /// **'👤 User profile synced'**
  String get userProfileSynced;

  /// No description provided for @kapakResmi.
  ///
  /// In en, this message translates to:
  /// **'COVER IMAGE'**
  String get kapakResmi;

  /// No description provided for @nameProfilCodex.
  ///
  /// In en, this message translates to:
  /// **'{name} - Profile - Codex'**
  String nameProfilCodex(Object name, Object nombre, Object nome);

  /// No description provided for @yazili.
  ///
  /// In en, this message translates to:
  /// **'written'**
  String get yazili;

  /// No description provided for @tartismaKonusu.
  ///
  /// In en, this message translates to:
  /// **'Topic of Discussion'**
  String get tartismaKonusu;

  /// No description provided for @googlePlayUzerinden.
  ///
  /// In en, this message translates to:
  /// **'via Google Play'**
  String get googlePlayUzerinden;

  /// No description provided for @widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink.
  ///
  /// In en, this message translates to:
  /// **'Listen from {widget}.storyTitle - {widget}.chapterTitle\\n{formatDuration}(_position):\\n{link}'**
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget);

  /// No description provided for @discountTopluIndirim.
  ///
  /// In en, this message translates to:
  /// **'%{discount} Bulk Discount'**
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto);

  /// No description provided for @paragraphsidxtotaldwell.
  ///
  /// In en, this message translates to:
  /// **'paragraphs.{idx}.totalDwell'**
  String paragraphsidxtotaldwell(Object idx);

  /// No description provided for @hikayeBasligi.
  ///
  /// In en, this message translates to:
  /// **'Story Title'**
  String get hikayeBasligi;

  /// No description provided for @hizSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get hizSpeed;

  /// No description provided for @yeniMesajYaz.
  ///
  /// In en, this message translates to:
  /// **'Write New Message'**
  String get yeniMesajYaz;

  /// No description provided for @yildizTozuGunlukleri.
  ///
  /// In en, this message translates to:
  /// **'Stardust Chronicles'**
  String get yildizTozuGunlukleri;

  /// No description provided for @affederimHerkesHataYapar.
  ///
  /// In en, this message translates to:
  /// **'I\'m sorry, everyone makes mistakes'**
  String get affederimHerkesHataYapar;

  /// No description provided for @topluBildirimGonder.
  ///
  /// In en, this message translates to:
  /// **'SEND MASS NOTIFICATION'**
  String get topluBildirimGonder;

  /// No description provided for @profilepicuserid.
  ///
  /// In en, this message translates to:
  /// **'profile_pic_{userId}'**
  String profilepicuserid(Object ID, Object userId);

  /// No description provided for @gizemliAdaIlkAdim.
  ///
  /// In en, this message translates to:
  /// **'Mysterious Island: First Step'**
  String get gizemliAdaIlkAdim;

  /// No description provided for @matchprofilesuseridfilenamejpg.
  ///
  /// In en, this message translates to:
  /// **'match_profiles/{userId}/{fileName}.jpg'**
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId);

  /// No description provided for @bildirimIzniVerildi.
  ///
  /// In en, this message translates to:
  /// **'Notification permission granted!'**
  String get bildirimIzniVerildi;

  /// No description provided for @magarayaSaklan.
  ///
  /// In en, this message translates to:
  /// **'hide in the cave'**
  String get magarayaSaklan;

  /// No description provided for @arabic1.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic1;

  /// No description provided for @kitapOkurArastirmaYaparim.
  ///
  /// In en, this message translates to:
  /// **'I read books and do research.'**
  String get kitapOkurArastirmaYaparim;

  /// No description provided for @chapterpriceCoinsChapter.
  ///
  /// In en, this message translates to:
  /// **'{chapterPrice} Coins / Chapter'**
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix);

  /// No description provided for @formatcountviewsOkunma.
  ///
  /// In en, this message translates to:
  /// **'{formatCount}(views) Views'**
  String formatcountviewsOkunma(Object formatCount);

  /// No description provided for @earnedcoins.
  ///
  /// In en, this message translates to:
  /// **'earnedCoins'**
  String get earnedcoins;

  /// No description provided for @birHikayeninDetaySayfasinda.
  ///
  /// In en, this message translates to:
  /// **'On the detail page of a story'**
  String get birHikayeninDetaySayfasinda;

  /// No description provided for @arkadaslarimlaVakitGeciririm.
  ///
  /// In en, this message translates to:
  /// **'I spend time with my friends'**
  String get arkadaslarimlaVakitGeciririm;

  /// No description provided for @geriBildirimlerIletisim.
  ///
  /// In en, this message translates to:
  /// **'Feedback & Contact'**
  String get geriBildirimlerIletisim;

  /// No description provided for @aylikAbonelikUcretiCodex.
  ///
  /// In en, this message translates to:
  /// **'Monthly Subscription Fee (Codex Coin):'**
  String get aylikAbonelikUcretiCodex;

  /// No description provided for @topluBildirimSilmeHatasi.
  ///
  /// In en, this message translates to:
  /// **'Bulk notification deletion error (some may have already been deleted): \\{e}'**
  String topluBildirimSilmeHatasi(Object e);

  /// No description provided for @butonunaTiklayarakYeniBir.
  ///
  /// In en, this message translates to:
  /// **'You can create a new story by clicking the button. Add title, cover image, category, tags and character information to your story. Then'**
  String get butonunaTiklayarakYeniBir;

  /// No description provided for @satinAlmalarGeriYukleniyor.
  ///
  /// In en, this message translates to:
  /// **'Restoring purchases...'**
  String get satinAlmalarGeriYukleniyor;

  /// No description provided for @bolumlerHalinde.
  ///
  /// In en, this message translates to:
  /// **'in sections'**
  String get bolumlerHalinde;

  /// No description provided for @okumaEkranininAltKismindaki.
  ///
  /// In en, this message translates to:
  /// **'You can comment on the episode by clicking on the comment icon at the bottom of the reading screen. You can also select a paragraph in the text and leave an inline comment directly to that section.'**
  String get okumaEkranininAltKismindaki;

  /// No description provided for @errorSyncingUserProfile.
  ///
  /// In en, this message translates to:
  /// **'❌ Error syncing user profile: {e}'**
  String errorSyncingUserProfile(Object e);

  /// No description provided for @silentSyncStatsError.
  ///
  /// In en, this message translates to:
  /// **'Silent sync stats error: {e}'**
  String silentSyncStatsError(Object e);

  /// No description provided for @haftalikLiderlikTablosu.
  ///
  /// In en, this message translates to:
  /// **'Weekly Leaderboard'**
  String get haftalikLiderlikTablosu;

  /// No description provided for @toplamBegeni.
  ///
  /// In en, this message translates to:
  /// **'Total Likes'**
  String get toplamBegeni;

  /// No description provided for @okuyucuSeviyeGruplariRpg.
  ///
  /// In en, this message translates to:
  /// **'READER LEVEL GROUPS (RPG)'**
  String get okuyucuSeviyeGruplariRpg;

  /// No description provided for @ingilizceEn.
  ///
  /// In en, this message translates to:
  /// **'English (EN)'**
  String get ingilizceEn;

  /// No description provided for @dunyayiDegistirenBirBulusla.
  ///
  /// In en, this message translates to:
  /// **'With an invention that changed the world'**
  String get dunyayiDegistirenBirBulusla;

  /// No description provided for @mutluDonus.
  ///
  /// In en, this message translates to:
  /// **'Happy Return'**
  String get mutluDonus;

  /// No description provided for @terkSayisi.
  ///
  /// In en, this message translates to:
  /// **'Number of Dropouts'**
  String get terkSayisi;

  /// No description provided for @karanlikSular.
  ///
  /// In en, this message translates to:
  /// **'Dark Waters'**
  String get karanlikSular;

  /// No description provided for @studyoMikseri.
  ///
  /// In en, this message translates to:
  /// **'Studio Mixer'**
  String get studyoMikseri;

  /// No description provided for @golgeSehir.
  ///
  /// In en, this message translates to:
  /// **'Shadow City'**
  String get golgeSehir;

  /// No description provided for @hikayeBasariylaYayinlandi.
  ///
  /// In en, this message translates to:
  /// **'Story published successfully!'**
  String get hikayeBasariylaYayinlandi;

  /// No description provided for @zirveOdakClimax.
  ///
  /// In en, this message translates to:
  /// **'SUMMIT FOCUS (CLIMAX)'**
  String get zirveOdakClimax;

  /// No description provided for @okumayaHazirMisin.
  ///
  /// In en, this message translates to:
  /// **'Are You Ready to Read?'**
  String get okumayaHazirMisin;

  /// No description provided for @hikayeniziBirlikteYazabileceginizVeya.
  ///
  /// In en, this message translates to:
  /// **'Add co-authors with whom you can write or edit your story.'**
  String get hikayeniziBirlikteYazabileceginizVeya;

  /// No description provided for @kullaniciAdiDegisikligiKisitli.
  ///
  /// In en, this message translates to:
  /// **'Username changes are restricted. After {days} you can choose a new name.'**
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours);

  /// No description provided for @oldumSenHangiKaraktersin.
  ///
  /// In en, this message translates to:
  /// **'I became ]! Which character are you? #Codex'**
  String get oldumSenHangiKaraktersin;

  /// No description provided for @evreninSonKiyisindaDurdugumda.
  ///
  /// In en, this message translates to:
  /// **'When I stood on the last edge of the universe, there was nothing left to look back on.'**
  String get evreninSonKiyisindaDurdugumda;

  /// No description provided for @kitaplar.
  ///
  /// In en, this message translates to:
  /// **'BOOKS'**
  String get kitaplar;

  /// No description provided for @userProfileCachedCacheduserusername.
  ///
  /// In en, this message translates to:
  /// **'👤 User profile cached: {cachedUser}.username'**
  String userProfileCachedCacheduserusername(Object cachedUser);

  /// No description provided for @codexCoinUygulamaIci.
  ///
  /// In en, this message translates to:
  /// **'Codex Coin is an in-app virtual currency. You can earn in the following ways:\\n\\n• Daily login\\n• Reading stories\\n• Commenting\\n• Earning achievement badges\\n• Ranking high on the leaderboard\\n\\nAlso Coin Store\\n'**
  String get codexCoinUygulamaIci;

  /// No description provided for @ikonunaTiklayarakYazaraCoin.
  ///
  /// In en, this message translates to:
  /// **'You can send a coin tip to the author by clicking the icon. It\'s a great way to support the author.'**
  String get ikonunaTiklayarakYazaraCoin;

  /// No description provided for @tumVerileriToplarim.
  ///
  /// In en, this message translates to:
  /// **'I collect all data'**
  String get tumVerileriToplarim;

  /// No description provided for @matchBenzerOkumaZevklerine.
  ///
  /// In en, this message translates to:
  /// **'Match is a social feature that lets you match with other readers with similar reading tastes. You can like or pass other users with the Tinder-like swipe interface. If there is a mutual like, you will be matched and you can start a chat directly. You can specify your preferred genre and language criteria with filter settings.'**
  String get matchBenzerOkumaZevklerine;

  /// No description provided for @populer.
  ///
  /// In en, this message translates to:
  /// **'POPULAR'**
  String get populer;

  /// No description provided for @dunya.
  ///
  /// In en, this message translates to:
  /// **'world'**
  String get dunya;

  /// No description provided for @henuzOkurKarariEklemediniznen.
  ///
  /// In en, this message translates to:
  /// **'You have not added a reader decision yet.\\nYou can add a maximum of 2 different ways.'**
  String get henuzOkurKarariEklemediniznen;

  /// No description provided for @audioplayerOlusturulamadiE.
  ///
  /// In en, this message translates to:
  /// **'Could not create AudioPlayer: {e}'**
  String audioplayerOlusturulamadiE(Object e);

  /// No description provided for @abonelikGooglePlayUzerinden.
  ///
  /// In en, this message translates to:
  /// **'Subscription is managed through Google Play. It will automatically renew unless canceled at least 24 hours before the expiration date.'**
  String get abonelikGooglePlayUzerinden;

  /// No description provided for @buyu.
  ///
  /// In en, this message translates to:
  /// **'magic'**
  String get buyu;

  /// No description provided for @yuksekOnemliBildirimler.
  ///
  /// In en, this message translates to:
  /// **'High Important Notifications'**
  String get yuksekOnemliBildirimler;

  /// No description provided for @isimsiz.
  ///
  /// In en, this message translates to:
  /// **'Untitled'**
  String get isimsiz;

  /// No description provided for @belcika.
  ///
  /// In en, this message translates to:
  /// **'Belgium'**
  String get belcika;

  /// No description provided for @ucretlendirmeBasariylaGuncellendi.
  ///
  /// In en, this message translates to:
  /// **'Pricing updated successfully! 🎉'**
  String get ucretlendirmeBasariylaGuncellendi;

  /// No description provided for @wirHabenEinenBesttigungslink.
  ///
  /// In en, this message translates to:
  /// **'Wir haben einen Bestätigungslink an email gesendet. Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) und klicken Sie auf den Link.'**
  String get wirHabenEinenBesttigungslink;

  /// No description provided for @degradeRengiSecin.
  ///
  /// In en, this message translates to:
  /// **'Choose Gradient Color'**
  String get degradeRengiSecin;

  /// No description provided for @yazardanOzel.
  ///
  /// In en, this message translates to:
  /// **'📖 Special from the author'**
  String get yazardanOzel;

  /// No description provided for @ozelLinkUrlHttps.
  ///
  /// In en, this message translates to:
  /// **'Custom Link URL (https://...)'**
  String get ozelLinkUrlHttps;

  /// No description provided for @etiketler.
  ///
  /// In en, this message translates to:
  /// **'TAGS'**
  String get etiketler;

  /// No description provided for @sistemOnarildiResult1.
  ///
  /// In en, this message translates to:
  /// **'✅ System Repaired: {result}['**
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato);

  /// No description provided for @hemenHareketeGecerim.
  ///
  /// In en, this message translates to:
  /// **'I will take action immediately'**
  String get hemenHareketeGecerim;

  /// No description provided for @hikayeAramaHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Story Search Error: {e}'**
  String hikayeAramaHatasiE(Object e);

  /// No description provided for @bildirim.
  ///
  /// In en, this message translates to:
  /// **'notification'**
  String get bildirim;

  /// No description provided for @hayattaEnOnemliDegerin.
  ///
  /// In en, this message translates to:
  /// **'What is your most important value in life?'**
  String get hayattaEnOnemliDegerin;

  /// No description provided for @buBolumSadeceYazarin.
  ///
  /// In en, this message translates to:
  /// **'This section is exclusive to the author\'s subscribers only. You must subscribe to the author to read it.'**
  String get buBolumSadeceYazarin;

  /// No description provided for @yorumunaYanitVerdiContent.
  ///
  /// In en, this message translates to:
  /// **'] replied to the comment: {content}'**
  String yorumunaYanitVerdiContent(Object content);

  /// No description provided for @hivecacheservicekeyuserprofilecurrentuserid.
  ///
  /// In en, this message translates to:
  /// **'{HiveCacheService}.keyUserProfile{currentUserId}'**
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId);

  /// No description provided for @iconInTheReading.
  ///
  /// In en, this message translates to:
  /// **'icon in the reading screen to send a coin tip to the author. It\\'**
  String get iconInTheReading;

  /// No description provided for @epostaHenuzDogrulanmamisLutfen.
  ///
  /// In en, this message translates to:
  /// **'The email has not been verified yet. Please click the link in your inbox.'**
  String get epostaHenuzDogrulanmamisLutfen;

  /// No description provided for @engellediginizKullanicilariListeleyinVe.
  ///
  /// In en, this message translates to:
  /// **'List and manage users you have blocked.'**
  String get engellediginizKullanicilariListeleyinVe;

  /// No description provided for @gozlerimiOndanAlamiyordumYagmur.
  ///
  /// In en, this message translates to:
  /// **'I couldn\'t take my eyes off him. It was just the two of us in the rain and it was like time had stopped.'**
  String get gozlerimiOndanAlamiyordumYagmur;

  /// No description provided for @podcastStudyosuHikayeniziSesli.
  ///
  /// In en, this message translates to:
  /// **'Podcast Studio is a professional tool that allows you to record your story with audio. You can record audio, pause it, add markers, adjust the speed and edit your recording. Recorded sounds can be added to parts of your story as voice narration.'**
  String get podcastStudyosuHikayeniziSesli;

  /// No description provided for @sifirlamaMailiGonderilemedi.
  ///
  /// In en, this message translates to:
  /// **'Failed to send reset email:'**
  String get sifirlamaMailiGonderilemedi;

  /// No description provided for @hataLogsnfailstacktrace.
  ///
  /// In en, this message translates to:
  /// **'Error: {logs}\\n{failStackTrace}'**
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros);

  /// No description provided for @tamamlandi.
  ///
  /// In en, this message translates to:
  /// **'Done!'**
  String get tamamlandi;

  /// No description provided for @instagramKullaniciAdi.
  ///
  /// In en, this message translates to:
  /// **'Instagram Username'**
  String get instagramKullaniciAdi;

  /// No description provided for @reenviarEmailDeVerificaco.
  ///
  /// In en, this message translates to:
  /// **'Reenviar e-mail also verificação'**
  String get reenviarEmailDeVerificaco;

  /// No description provided for @arkaPlandaMesajAlindi.
  ///
  /// In en, this message translates to:
  /// **'Message received in background: {message}.messageId'**
  String arkaPlandaMesajAlindi(Object message);

  /// No description provided for @chatOlusturmaHatasiKullanici.
  ///
  /// In en, this message translates to:
  /// **'Chat creation error: No user data found'**
  String get chatOlusturmaHatasiKullanici;

  /// No description provided for @birthdateprofiledata.
  ///
  /// In en, this message translates to:
  /// **'- birthDate={profileData}!['**
  String birthdateprofiledata(Object profileData);

  /// No description provided for @justAudioPluginBulunamadi.
  ///
  /// In en, this message translates to:
  /// **'Just Audio plugin not found: {e}'**
  String justAudioPluginBulunamadi(Object e);

  /// No description provided for @profildekiKanalAdi.
  ///
  /// In en, this message translates to:
  /// **'Channel Name in Profile'**
  String get profildekiKanalAdi;

  /// No description provided for @yonet.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get yonet;

  /// No description provided for @yazarAdiVeyaKullanici.
  ///
  /// In en, this message translates to:
  /// **'Enter author name or username'**
  String get yazarAdiVeyaKullanici;

  /// No description provided for @hikayeAyarlariMetaVerileri.
  ///
  /// In en, this message translates to:
  /// **'Story Settings & Metadata'**
  String get hikayeAyarlariMetaVerileri;

  /// No description provided for @toplulukGundemi.
  ///
  /// In en, this message translates to:
  /// **'Community Agenda'**
  String get toplulukGundemi;

  /// No description provided for @userProfileSynced1.
  ///
  /// In en, this message translates to:
  /// **'✅ User profile synced'**
  String get userProfileSynced1;

  /// No description provided for @munakasaAramaHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Argument Search Error: {e}'**
  String munakasaAramaHatasiE(Object e);

  /// No description provided for @hikayenizTamamlandiysaBuSecenegi.
  ///
  /// In en, this message translates to:
  /// **'If your story is complete, turn this option on.'**
  String get hikayenizTamamlandiysaBuSecenegi;

  /// No description provided for @countKullanici.
  ///
  /// In en, this message translates to:
  /// **'{count} users (%{pct})'**
  String countKullanici(int count, String pct);

  /// No description provided for @caylak.
  ///
  /// In en, this message translates to:
  /// **'rookie'**
  String get caylak;

  /// No description provided for @baslangicSecildiIlerletip.
  ///
  /// In en, this message translates to:
  /// **'Start selected. advance'**
  String get baslangicSecildiIlerletip;

  /// No description provided for @onayladiginizdaBelirtilenMiktarCuzdaninizdan.
  ///
  /// In en, this message translates to:
  /// **'Once you confirm, the specified amount will be deducted from your wallet. Your support reaches the author directly!'**
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan;

  /// No description provided for @muzikServisiKullanilamiyorAtlaniyor.
  ///
  /// In en, this message translates to:
  /// **'Music service unavailable - skipped.'**
  String get muzikServisiKullanilamiyorAtlaniyor;

  /// No description provided for @girdiDosyasiBulunamadiInputpath.
  ///
  /// In en, this message translates to:
  /// **'Input file not found: {inputPath}'**
  String girdiDosyasiBulunamadiInputpath(Object inputPath);

  /// No description provided for @zatenBirKanalinizVar.
  ///
  /// In en, this message translates to:
  /// **'You already have a channel. You can only create one channel.'**
  String get zatenBirKanalinizVar;

  /// No description provided for @enAktifKullanicilarOkuma.
  ///
  /// In en, this message translates to:
  /// **'⏱️ MOST ACTIVE USERS & READING TIME'**
  String get enAktifKullanicilarOkuma;

  /// No description provided for @toplamBolum.
  ///
  /// In en, this message translates to:
  /// **'TOTAL SECTION'**
  String get toplamBolum;

  /// No description provided for @emailAdresineBirDogrulama.
  ///
  /// In en, this message translates to:
  /// **'We have sent a verification link to email. Please check your inbox (and spam) and click on the link.'**
  String get emailAdresineBirDogrulama;

  /// No description provided for @isiHaritasi.
  ///
  /// In en, this message translates to:
  /// **'Heatmap'**
  String get isiHaritasi;

  /// No description provided for @interaktifHikayelerdeOkurlarYaptiklari.
  ///
  /// In en, this message translates to:
  /// **'In interactive stories, readers determine the course of the story with the choices they make.'**
  String get interaktifHikayelerdeOkurlarYaptiklari;

  /// No description provided for @yazarlarKilitliBolumlerindenElde.
  ///
  /// In en, this message translates to:
  /// **'Authors can convert some of the coin income from their locked sections into real money. You can see your gross earnings, tax deductions, and net earnings on your wallet screen. You can create a withdrawal request when you reach the minimum amount.'**
  String get yazarlarKilitliBolumlerindenElde;

  /// No description provided for @favoriRepligimOldu.
  ///
  /// In en, this message translates to:
  /// **'It became my favorite line'**
  String get favoriRepligimOldu;

  /// No description provided for @duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase.
  ///
  /// In en, this message translates to:
  /// **'Announcement Text ({kLanguageNames}[selectedLangTab] ?? selectedLangTab.toUpperCase()) *'**
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames);

  /// No description provided for @localpriceCoins.
  ///
  /// In en, this message translates to:
  /// **'{localPrice} Coins'**
  String localpriceCoins(Object localPrice);

  /// No description provided for @binlerceOzgunHikayeOku.
  ///
  /// In en, this message translates to:
  /// **'Read thousands of original stories, write your own world, and interact with a large community of readers.'**
  String get binlerceOzgunHikayeOku;

  /// No description provided for @diffinminutesdkOnce.
  ///
  /// In en, this message translates to:
  /// **'{diff}.inMinutesmin ago'**
  String diffinminutesdkOnce(Object diff);

  /// No description provided for @errorUserProfileE.
  ///
  /// In en, this message translates to:
  /// **'Error user profile: {e}'**
  String errorUserProfileE(Object e);

  /// No description provided for @birTehlikeyleKarsilastigindaIlk.
  ///
  /// In en, this message translates to:
  /// **'What is your first reaction when you encounter a danger?'**
  String get birTehlikeyleKarsilastigindaIlk;

  /// No description provided for @maincharacters.
  ///
  /// In en, this message translates to:
  /// **'mainCharacters'**
  String get maincharacters;

  /// No description provided for @sehirVeUlkeDagilimi.
  ///
  /// In en, this message translates to:
  /// **'🏙️ CITY AND COUNTRY DISTRIBUTION'**
  String get sehirVeUlkeDagilimi;

  /// No description provided for @deniseFrancais.
  ///
  /// In en, this message translates to:
  /// **'Denise (Français)'**
  String get deniseFrancais;

  /// No description provided for @istatistiklerSatislarParaCekme.
  ///
  /// In en, this message translates to:
  /// **'Access all administrative tools including statistics, sales, withdrawal requests, author confirmations, storefront and system settings.'**
  String get istatistiklerSatislarParaCekme;

  /// No description provided for @kelimelerDiplomasiEnIyi.
  ///
  /// In en, this message translates to:
  /// **'Words — diplomacy is the best weapon'**
  String get kelimelerDiplomasiEnIyi;

  /// No description provided for @barisGetirenBirLider.
  ///
  /// In en, this message translates to:
  /// **'As a leader who brings peace'**
  String get barisGetirenBirLider;

  /// No description provided for @abonelikBasvurulari.
  ///
  /// In en, this message translates to:
  /// **'Subscription Applications'**
  String get abonelikBasvurulari;

  /// No description provided for @icerikBos.
  ///
  /// In en, this message translates to:
  /// **'Content is empty...'**
  String get icerikBos;

  /// No description provided for @silver.
  ///
  /// In en, this message translates to:
  /// **'SILVER'**
  String get silver;

  /// No description provided for @userprofileuserid.
  ///
  /// In en, this message translates to:
  /// **'user_profile_{userId}'**
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId);

  /// No description provided for @finansalGelirPipeline.
  ///
  /// In en, this message translates to:
  /// **'FINANCIAL INCOME PIPELINE'**
  String get finansalGelirPipeline;

  /// No description provided for @emojiEkleHizliDokun.
  ///
  /// In en, this message translates to:
  /// **'Add Emoji (Quick Tap):'**
  String get emojiEkleHizliDokun;

  /// No description provided for @ortalamaBegeniHikaye.
  ///
  /// In en, this message translates to:
  /// **'AVERAGE LIKES / STORIES'**
  String get ortalamaBegeniHikaye;

  /// No description provided for @murdum.
  ///
  /// In en, this message translates to:
  /// **'🌙 Plum'**
  String get murdum;

  /// No description provided for @epostamiDogruladim.
  ///
  /// In en, this message translates to:
  /// **'I Verified My Email'**
  String get epostamiDogruladim;

  /// No description provided for @buEserUcretsizdirGelir.
  ///
  /// In en, this message translates to:
  /// **'This work is free. In order to see revenue statistics, you must make the product premium / paid from the settings panel.'**
  String get buEserUcretsizdirGelir;

  /// No description provided for @unlockAllChaptersFor.
  ///
  /// In en, this message translates to:
  /// **'Unlock all chapters for {price} coins? (20% discount!)'**
  String unlockAllChaptersFor(Object price);

  /// No description provided for @failedToFetchUser.
  ///
  /// In en, this message translates to:
  /// **'Failed to fetch user counter in CompleteProfileScreen: {e}'**
  String failedToFetchUser(Object e);

  /// No description provided for @inceleniyor.
  ///
  /// In en, this message translates to:
  /// **'UNDER REVIEW'**
  String get inceleniyor;

  /// No description provided for @premiumUyeliginizAktif.
  ///
  /// In en, this message translates to:
  /// **'Your premium membership is active!'**
  String get premiumUyeliginizAktif;

  /// No description provided for @enPopuler.
  ///
  /// In en, this message translates to:
  /// **'Most Popular'**
  String get enPopuler;

  /// No description provided for @ispremium.
  ///
  /// In en, this message translates to:
  /// **'isPremium'**
  String get ispremium;

  /// No description provided for @bizeUlasin.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get bizeUlasin;

  /// No description provided for @sesiTakipEt.
  ///
  /// In en, this message translates to:
  /// **'follow the voice'**
  String get sesiTakipEt;

  /// No description provided for @startingCharacterSession.
  ///
  /// In en, this message translates to:
  /// **'🤖 Starting Character Session...'**
  String get startingCharacterSession;

  /// No description provided for @localpriceCoin.
  ///
  /// In en, this message translates to:
  /// **'{localPriceCoin}'**
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin);

  /// No description provided for @profilYuklemeHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Profile loading error: {e}'**
  String profilYuklemeHatasiE(Object e);

  /// No description provided for @uygulamaIciMesajlasmaIle.
  ///
  /// In en, this message translates to:
  /// **'You can chat one-on-one with other users via in-app messaging. You can also participate in group chats by joining community channels. Channels are organized around specific topics.'**
  String get uygulamaIciMesajlasmaIle;

  /// No description provided for @yeniKesifler.
  ///
  /// In en, this message translates to:
  /// **'✨ New Discoveries'**
  String get yeniKesifler;

  /// No description provided for @okumaAlaniGenisligi.
  ///
  /// In en, this message translates to:
  /// **'Reading Area Width'**
  String get okumaAlaniGenisligi;

  /// No description provided for @kesfetHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Discover Error: {e}'**
  String kesfetHatasiE(Object e);

  /// No description provided for @liderlikTablosuYazarlariCesitli.
  ///
  /// In en, this message translates to:
  /// **'The Leaderboard ranks authors according to various metrics:\\n\\n• Word count\\n• Number of works\\n• Number of readings\\n• Number of chapters\\n• Review score\\n• Number of comments\\n• Number of followers\\n\\nYou can filter by selecting different metrics. The top 3 users are specially featured on the podium.'**
  String get liderlikTablosuYazarlariCesitli;

  /// No description provided for @bolumBasinaUcret.
  ///
  /// In en, this message translates to:
  /// **'Price per Episode'**
  String get bolumBasinaUcret;

  /// No description provided for @diffindaysGunOnce.
  ///
  /// In en, this message translates to:
  /// **'{diff}.inDays days ago'**
  String diffindaysGunOnce(Object diff);

  /// No description provided for @gettiercoinsselectedtierCodexCoinIle.
  ///
  /// In en, this message translates to:
  /// **'{getTierCoins}(_selectedTier) Become a Supporter with Codex Coin'**
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins);

  /// No description provided for @codexTarziYorumlar.
  ///
  /// In en, this message translates to:
  /// **'Codex Style Comments'**
  String get codexTarziYorumlar;

  /// No description provided for @uyariDallananHikayelerYazmak.
  ///
  /// In en, this message translates to:
  /// **'Warning: Writing branching stories takes serious focus and planning. It is a very difficult species. Recommended only for experienced writers.'**
  String get uyariDallananHikayelerYazmak;

  /// No description provided for @okumaEkranindaAracCubugundaki.
  ///
  /// In en, this message translates to:
  /// **'You can turn on the Reading Aloud mode by clicking the speaker icon in the toolbar on the reading screen. The app reads the section out loud to you. You can adjust the reading speed and volume. Your progress is automatically saved.'**
  String get okumaEkranindaAracCubugundaki;

  /// No description provided for @kategoriOlustur.
  ///
  /// In en, this message translates to:
  /// **'Create Category'**
  String get kategoriOlustur;

  /// No description provided for @premiumexpirydate.
  ///
  /// In en, this message translates to:
  /// **'premiumExpiryDate'**
  String get premiumexpirydate;

  /// No description provided for @premiumSubscriptionProductNot.
  ///
  /// In en, this message translates to:
  /// **'Premium subscription product not found'**
  String get premiumSubscriptionProductNot;

  /// No description provided for @buOzellikSuAn.
  ///
  /// In en, this message translates to:
  /// **'This feature is currently disabled by the administrator.'**
  String get buOzellikSuAn;

  /// No description provided for @premiumBenefits.
  ///
  /// In en, this message translates to:
  /// **'Premium Benefits'**
  String get premiumBenefits;

  /// No description provided for @katiliSimdiAnladim.
  ///
  /// In en, this message translates to:
  /// **'I understand the killer now'**
  String get katiliSimdiAnladim;

  /// No description provided for @gemiSeniFarkEtti.
  ///
  /// In en, this message translates to:
  /// **'The ship noticed you! You reunited with your family and home safely.'**
  String get gemiSeniFarkEtti;

  /// No description provided for @onceki.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get onceki;

  /// No description provided for @satirAraligi.
  ///
  /// In en, this message translates to:
  /// **'Line Spacing'**
  String get satirAraligi;

  /// No description provided for @str0Bolum.
  ///
  /// In en, this message translates to:
  /// **'] ?? 0 Section'**
  String get str0Bolum;

  /// No description provided for @butonunaTiklayarakKullaniciAdinizi.
  ///
  /// In en, this message translates to:
  /// **'You can update your username, biography, profile and cover photo by clicking the button.'**
  String get butonunaTiklayarakKullaniciAdinizi;

  /// No description provided for @baslatmaHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Initialization error: {e}'**
  String baslatmaHatasiE(Object e);

  /// No description provided for @satinAlmalarGeriYuklenemedi.
  ///
  /// In en, this message translates to:
  /// **'Purchases could not be restored: {e}'**
  String satinAlmalarGeriYuklenemedi(Object e);

  /// No description provided for @guncellendi.
  ///
  /// In en, this message translates to:
  /// **'Updated'**
  String get guncellendi;

  /// No description provided for @ozetBlurb.
  ///
  /// In en, this message translates to:
  /// **'SUMMARY / BLURB'**
  String get ozetBlurb;

  /// No description provided for @henuzAktifVeyaKayitli.
  ///
  /// In en, this message translates to:
  /// **'There are no active or registered announcements yet'**
  String get henuzAktifVeyaKayitli;

  /// No description provided for @codexAiHikayeKarakterleriyle.
  ///
  /// In en, this message translates to:
  /// **'Codex AI allows you to have AI-powered chat with story characters. The AI ​​model works directly on your device (Codex AI 2B), does not require internet and your data does not leave your device. You can access the character chat from the story detail page.'**
  String get codexAiHikayeKarakterleriyle;

  /// No description provided for @gencKizEdebiyati.
  ///
  /// In en, this message translates to:
  /// **'Young Girls Literature'**
  String get gencKizEdebiyati;

  /// No description provided for @coinbalance.
  ///
  /// In en, this message translates to:
  /// **'coinBalance'**
  String get coinbalance;

  /// No description provided for @sesliBolumtitlecontrollertextformattedtime.
  ///
  /// In en, this message translates to:
  /// **'Audio Section: {titleController}.text ({formattedTime})'**
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController);

  /// No description provided for @tumunuGor.
  ///
  /// In en, this message translates to:
  /// **'See All >'**
  String get tumunuGor;

  /// No description provided for @bilgiler.
  ///
  /// In en, this message translates to:
  /// **'INFORMATION'**
  String get bilgiler;

  /// No description provided for @aksam.
  ///
  /// In en, this message translates to:
  /// **'evening'**
  String get aksam;

  /// No description provided for @sifreSifirlamaBaglantisiAlmak.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address to receive a password reset link.'**
  String get sifreSifirlamaBaglantisiAlmak;

  /// No description provided for @bolumlerChapterslength.
  ///
  /// In en, this message translates to:
  /// **'Chapters ({count}.length)'**
  String bolumlerChapterslength(int count);

  /// No description provided for @bilinmiyor.
  ///
  /// In en, this message translates to:
  /// **'UNKNOWN'**
  String get bilinmiyor;

  /// No description provided for @okuyucuKitleniziEtkilesimleriVe.
  ///
  /// In en, this message translates to:
  /// **'Examine your readership, interactions, and your story\'s growth chart.'**
  String get okuyucuKitleniziEtkilesimleriVe;

  /// No description provided for @kaydirarakHikayeKesfet.
  ///
  /// In en, this message translates to:
  /// **'Discover Stories by Swiping'**
  String get kaydirarakHikayeKesfet;

  /// No description provided for @dil.
  ///
  /// In en, this message translates to:
  /// **'LANGUAGE *'**
  String get dil;

  /// No description provided for @audioSetupHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Audio setup error: {e}'**
  String audioSetupHatasiE(Object e);

  /// No description provided for @estetikOkumaTemalari.
  ///
  /// In en, this message translates to:
  /// **'Aesthetic Reading Themes'**
  String get estetikOkumaTemalari;

  /// No description provided for @paylasiminaYorumYaptiCommenttext.
  ///
  /// In en, this message translates to:
  /// **'] commented on his post: {commentText}'**
  String paylasiminaYorumYaptiCommenttext(Object commentText);

  /// No description provided for @edebiyatinVeHayalGucunun.
  ///
  /// In en, this message translates to:
  /// **'The Digital World of Literature and Imagination'**
  String get edebiyatinVeHayalGucunun;

  /// No description provided for @vitrinIcerik.
  ///
  /// In en, this message translates to:
  /// **'SHOWCASE & CONTENT'**
  String get vitrinIcerik;

  /// No description provided for @sesliBolumChaptertitle.
  ///
  /// In en, this message translates to:
  /// **'Audio Episode: {chapterTitle} ??'**
  String sesliBolumChaptertitle(Object chapterTitle);

  /// No description provided for @yonetimMenusu.
  ///
  /// In en, this message translates to:
  /// **'MANAGEMENT MENU'**
  String get yonetimMenusu;

  /// No description provided for @ozelKoleksiyonlar.
  ///
  /// In en, this message translates to:
  /// **'Special Collections'**
  String get ozelKoleksiyonlar;

  /// No description provided for @isprofilesetupdoneprofiledata.
  ///
  /// In en, this message translates to:
  /// **'- isProfileSetupDone={profileData}!['**
  String isprofilesetupdoneprofiledata(Object profileData);

  /// No description provided for @etiketYazipEnter.
  ///
  /// In en, this message translates to:
  /// **'Type a tag and Enter'**
  String get etiketYazipEnter;

  /// No description provided for @badgeResetHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Badge reset error: {e}'**
  String badgeResetHatasiE(Object e);

  /// No description provided for @storytitleYeniBolum.
  ///
  /// In en, this message translates to:
  /// **'{storyTitle} - New Chapter!'**
  String storytitleYeniBolum(Object storyTitle);

  /// No description provided for @characterThoughts.
  ///
  /// In en, this message translates to:
  /// **'CHARACTER THOUGHTS'**
  String get characterThoughts;

  /// No description provided for @userprofilepic.
  ///
  /// In en, this message translates to:
  /// **'userProfilePic'**
  String get userprofilepic;

  /// No description provided for @currentindex1Bolum.
  ///
  /// In en, this message translates to:
  /// **'{currentIndex} + 1. CHAPTER'**
  String currentindex1Bolum(Object currentIndex);

  /// No description provided for @hataOlustu.
  ///
  /// In en, this message translates to:
  /// **'An error occurred: {error}'**
  String hataOlustu(String error);

  /// No description provided for @authornameTartismasiCodex.
  ///
  /// In en, this message translates to:
  /// **'{authorName} Discussion - Codex'**
  String authornameTartismasiCodex(Object authorName);

  /// No description provided for @fiyatUsd.
  ///
  /// In en, this message translates to:
  /// **'Price (\$ USD)'**
  String get fiyatUsd;

  /// No description provided for @gunBatimi.
  ///
  /// In en, this message translates to:
  /// **'sunset'**
  String get gunBatimi;

  /// No description provided for @netKazanc.
  ///
  /// In en, this message translates to:
  /// **'Net Earnings'**
  String get netKazanc;

  /// No description provided for @onceAnalizEderim.
  ///
  /// In en, this message translates to:
  /// **'I analyze first'**
  String get onceAnalizEderim;

  /// No description provided for @kapiCalma.
  ///
  /// In en, this message translates to:
  /// **'Door Knocking'**
  String get kapiCalma;

  /// No description provided for @butunKapilarKapandigindaPencerelerden.
  ///
  /// In en, this message translates to:
  /// **'When all the doors were closed, stars began to shine through the windows.'**
  String get butunKapilarKapandigindaPencerelerden;

  /// No description provided for @besttigungsemailErneutGesendetBitte.
  ///
  /// In en, this message translates to:
  /// **'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.'**
  String get besttigungsemailErneutGesendetBitte;

  /// No description provided for @str45Yas.
  ///
  /// In en, this message translates to:
  /// **'Age 45+'**
  String get str45Yas;

  /// No description provided for @bakiyeniziTakipEdinVe.
  ///
  /// In en, this message translates to:
  /// **'Track your balance and manage your payment requests.'**
  String get bakiyeniziTakipEdinVe;

  /// No description provided for @kapagiDegistir.
  ///
  /// In en, this message translates to:
  /// **'Replace Cover'**
  String get kapagiDegistir;

  /// No description provided for @appleGirisHatasiE1.
  ///
  /// In en, this message translates to:
  /// **'Apple Login Error: {e}'**
  String appleGirisHatasiE1(Object e);

  /// No description provided for @errorSavingCompleteProfile.
  ///
  /// In en, this message translates to:
  /// **'Error saving complete profile: {e}'**
  String errorSavingCompleteProfile(Object e);

  /// No description provided for @diagnosticProfilecheckwrapperReturningAuthscreen.
  ///
  /// In en, this message translates to:
  /// **'🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Returning AuthScreen'**
  String get diagnosticProfilecheckwrapperReturningAuthscreen;

  /// No description provided for @abonelereOzelAvantajlar.
  ///
  /// In en, this message translates to:
  /// **'Special Advantages for Subscribers:'**
  String get abonelereOzelAvantajlar;

  /// No description provided for @cinsiyetDagilimi.
  ///
  /// In en, this message translates to:
  /// **'GENDER DISTRIBUTION'**
  String get cinsiyetDagilimi;

  /// No description provided for @yorumlardaVeProfildeParlayan.
  ///
  /// In en, this message translates to:
  /// **'💎 Special Boss Badge that shines in comments and profile'**
  String get yorumlardaVeProfildeParlayan;

  /// No description provided for @playerDisposeHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Player dispose error: {e}'**
  String playerDisposeHatasiE(Object e);

  /// No description provided for @youCanCreateReading.
  ///
  /// In en, this message translates to:
  /// **'You can create reading lists from your profile or the Explore section. Build themed collections to share with other users (e.g.,'**
  String get youCanCreateReading;

  /// No description provided for @editorYuklemeHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Editor loading error: {e}'**
  String editorYuklemeHatasiE(Object e);

  /// No description provided for @yazarStudyosu.
  ///
  /// In en, this message translates to:
  /// **'Writer Studio'**
  String get yazarStudyosu;

  /// No description provided for @verilerinizinNasilIslendigiHakkinda.
  ///
  /// In en, this message translates to:
  /// **'Learn about how your data is processed.'**
  String get verilerinizinNasilIslendigiHakkinda;

  /// No description provided for @yoneticiPaneliCodex.
  ///
  /// In en, this message translates to:
  /// **'Admin Panel - Codex'**
  String get yoneticiPaneliCodex;

  /// No description provided for @aliciBulunamadi.
  ///
  /// In en, this message translates to:
  /// **'Buyer not found'**
  String get aliciBulunamadi;

  /// No description provided for @buHikayeyiVeDiger.
  ///
  /// In en, this message translates to:
  /// **'To read this story and other chapters, please log in to your Codex account.'**
  String get buHikayeyiVeDiger;

  /// No description provided for @hikayeSayfasindaki.
  ///
  /// In en, this message translates to:
  /// **'👑 On the story page'**
  String get hikayeSayfasindaki;

  /// No description provided for @epostaniziDogrulayin.
  ///
  /// In en, this message translates to:
  /// **'Verify Your Email'**
  String get epostaniziDogrulayin;

  /// No description provided for @yanitAlinamadi.
  ///
  /// In en, this message translates to:
  /// **'No response received.'**
  String get yanitAlinamadi;

  /// No description provided for @paylasimHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Sharing error: {e}'**
  String paylasimHatasiE(Object e);

  /// No description provided for @abonelikAyarlariniYonet.
  ///
  /// In en, this message translates to:
  /// **'Manage Subscription Settings'**
  String get abonelikAyarlariniYonet;

  /// No description provided for @bolumI1.
  ///
  /// In en, this message translates to:
  /// **'Section {i}+1'**
  String bolumI1(Object i);

  /// No description provided for @sohbetMotoruBaslatilamadiLutfen.
  ///
  /// In en, this message translates to:
  /// **'The chat engine failed to start. Please try again by closing and opening the application.'**
  String get sohbetMotoruBaslatilamadiLutfen;

  /// No description provided for @profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist.
  ///
  /// In en, this message translates to:
  /// **'🔍 ProfileCheckWrapper Debug: providerData={currentUser}?.providerData.map((p) => p.providerId).toList()'**
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser);

  /// No description provided for @codexPremiumAylikAbonelik.
  ///
  /// In en, this message translates to:
  /// **'Codex Premium provides the following benefits with a monthly subscription:\\n\\n• Ad-free experience\\n• 45 Codex Coins every month\\n• Special premium badge on your profile and comments\\n\\nSubscription is managed through Google Play.'**
  String get codexPremiumAylikAbonelik;

  /// No description provided for @emailDeVerificacoReenviado.
  ///
  /// In en, this message translates to:
  /// **'Verificação reenviado e-mail. Verifique sua caixa de entrada.'**
  String get emailDeVerificacoReenviado;

  /// No description provided for @francais.
  ///
  /// In en, this message translates to:
  /// **'frençais'**
  String get francais;

  /// No description provided for @yetersizCodexCoinBakiyesi.
  ///
  /// In en, this message translates to:
  /// **'Insufficient Codex Coin balance.'**
  String get yetersizCodexCoinBakiyesi;

  /// No description provided for @bolumdekiDigerOkurlar.
  ///
  /// In en, this message translates to:
  /// **'Other Readers in the Section'**
  String get bolumdekiDigerOkurlar;

  /// No description provided for @kategorisiz.
  ///
  /// In en, this message translates to:
  /// **'Uncategorized'**
  String get kategorisiz;

  /// No description provided for @yasGruplari.
  ///
  /// In en, this message translates to:
  /// **'AGE GROUPS'**
  String get yasGruplari;

  /// No description provided for @monthlySubscriptionFeeCodex.
  ///
  /// In en, this message translates to:
  /// **'Monthly Subscription Fee (Codex Coin):'**
  String get monthlySubscriptionFeeCodex;

  /// No description provided for @isaret.
  ///
  /// In en, this message translates to:
  /// **'sign'**
  String get isaret;

  /// No description provided for @parazitFiltresi.
  ///
  /// In en, this message translates to:
  /// **'Noise Filter'**
  String get parazitFiltresi;

  /// No description provided for @paragrafIndex1.
  ///
  /// In en, this message translates to:
  /// **'Paragraph #{index}'**
  String paragrafIndex1(int index);

  /// No description provided for @wennSieDieEmail.
  ///
  /// In en, this message translates to:
  /// **'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.'**
  String get wennSieDieEmail;

  /// No description provided for @dengeliAkis.
  ///
  /// In en, this message translates to:
  /// **'🟢 Balanced Flow'**
  String get dengeliAkis;

  /// No description provided for @okumaEkranindaBirMetin.
  ///
  /// In en, this message translates to:
  /// **'On the reading screen, select a piece of text by long-pressing it, then'**
  String get okumaEkranindaBirMetin;

  /// No description provided for @hikayeDetaySayfasindakiIndirme.
  ///
  /// In en, this message translates to:
  /// **'You can save the story to your device by clicking the download button on the story detail page. Downloaded stories can be read without an internet connection. You can access all the stories you have downloaded from the Library > Downloads tab.'**
  String get hikayeDetaySayfasindakiIndirme;

  /// No description provided for @takipAkisiHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Follow Stream Error: {e}'**
  String takipAkisiHatasiE(Object e);

  /// No description provided for @durumuAnalizEdipNeden.
  ///
  /// In en, this message translates to:
  /// **'I analyze the situation and try to understand why'**
  String get durumuAnalizEdipNeden;

  /// No description provided for @ilkYorumuSenYaz.
  ///
  /// In en, this message translates to:
  /// **'Be the first to comment! ✨'**
  String get ilkYorumuSenYaz;

  /// No description provided for @erisimi.
  ///
  /// In en, this message translates to:
  /// **'access'**
  String get erisimi;

  /// No description provided for @codexcoins.
  ///
  /// In en, this message translates to:
  /// **'codexCoins'**
  String get codexcoins;

  /// No description provided for @authDurumuKontrolHatasi.
  ///
  /// In en, this message translates to:
  /// **'Auth status check error: {e}'**
  String authDurumuKontrolHatasi(Object e);

  /// No description provided for @eBasin.
  ///
  /// In en, this message translates to:
  /// **'Press .'**
  String get eBasin;

  /// No description provided for @kaydetVeUygula.
  ///
  /// In en, this message translates to:
  /// **'SAVE AND APPLY'**
  String get kaydetVeUygula;

  /// No description provided for @commentcountYorum.
  ///
  /// In en, this message translates to:
  /// **'{commentCount} Comment'**
  String commentcountYorum(Object comentarioContar, Object commentCount);

  /// No description provided for @biyografiHakkimda.
  ///
  /// In en, this message translates to:
  /// **'Biography / About Me'**
  String get biyografiHakkimda;

  /// No description provided for @kararlilikVeGuc.
  ///
  /// In en, this message translates to:
  /// **'Determination and strength'**
  String get kararlilikVeGuc;

  /// No description provided for @hikayeyiErkenAsamadaDestekle.
  ///
  /// In en, this message translates to:
  /// **'Support the story at an early stage and get special privileges!'**
  String get hikayeyiErkenAsamadaDestekle;

  /// No description provided for @characteranalysis.
  ///
  /// In en, this message translates to:
  /// **'characterAnalysis'**
  String get characteranalysis;

  /// No description provided for @edebiEstetikYaziTipleri.
  ///
  /// In en, this message translates to:
  /// **'Literary & Aesthetic Fonts'**
  String get edebiEstetikYaziTipleri;

  /// No description provided for @paragraphsidxviews.
  ///
  /// In en, this message translates to:
  /// **'paragraphs.{idx}.views'**
  String paragraphsidxviews(Object idx);

  /// No description provided for @averagereadingtimeminutestostringasfixed1DakikaKullanici.
  ///
  /// In en, this message translates to:
  /// **'{averageReadingTimeMinutes}.toStringAsFixed(1) Minutes / User'**
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes);

  /// No description provided for @ispanyolcaEspaol.
  ///
  /// In en, this message translates to:
  /// **'🇪🇸 Spanish (Español)'**
  String get ispanyolcaEspaol;

  /// No description provided for @pasif.
  ///
  /// In en, this message translates to:
  /// **'PASSIVE'**
  String get pasif;

  /// No description provided for @studyodanCik.
  ///
  /// In en, this message translates to:
  /// **'Leave the Studio?'**
  String get studyodanCik;

  /// No description provided for @hedefKitleyiSecin.
  ///
  /// In en, this message translates to:
  /// **'Choose target audience'**
  String get hedefKitleyiSecin;

  /// No description provided for @yuzlesirimDogrudanKonusurum.
  ///
  /// In en, this message translates to:
  /// **'I confront, I speak directly'**
  String get yuzlesirimDogrudanKonusurum;

  /// No description provided for @selectedcategorystorieslengthSonuc.
  ///
  /// In en, this message translates to:
  /// **'{selectedCategory} ({stories}.length Result)'**
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories);

  /// No description provided for @takipEdiliyor.
  ///
  /// In en, this message translates to:
  /// **'BEING FOLLOWED'**
  String get takipEdiliyor;

  /// No description provided for @premiumAvantajlari.
  ///
  /// In en, this message translates to:
  /// **'Premium Benefits'**
  String get premiumAvantajlari;

  /// No description provided for @isaretledigimizYerlereDokunarakHemen.
  ///
  /// In en, this message translates to:
  /// **'You can start writing immediately by touching the places we marked!'**
  String get isaretledigimizYerlereDokunarakHemen;

  /// No description provided for @isminiSuAnGeri.
  ///
  /// In en, this message translates to:
  /// **'You can get your name back right now.'**
  String get isminiSuAnGeri;

  /// No description provided for @formatcountlikesBegeni.
  ///
  /// In en, this message translates to:
  /// **'{formatCount}(likes) Likes'**
  String formatcountlikesBegeni(Object formatCount);

  /// No description provided for @henuzYeniBirAktivite.
  ///
  /// In en, this message translates to:
  /// **'There are no new activities yet.'**
  String get henuzYeniBirAktivite;

  /// No description provided for @str3544Yas.
  ///
  /// In en, this message translates to:
  /// **'35 - 44 Years'**
  String get str3544Yas;

  /// No description provided for @francais1.
  ///
  /// In en, this message translates to:
  /// **'🇫🇷Français'**
  String get francais1;

  /// No description provided for @bolumleriniziDuzenliAraliklarlaYayinlamak.
  ///
  /// In en, this message translates to:
  /// **'Publishing your chapters regularly and responding to your readers\' comments increases your story\'s discovery rate by 60%.'**
  String get bolumleriniziDuzenliAraliklarlaYayinlamak;

  /// No description provided for @gecersizDugum.
  ///
  /// In en, this message translates to:
  /// **'Invalid Node!'**
  String get gecersizDugum;

  /// No description provided for @okuyucuSayfasi.
  ///
  /// In en, this message translates to:
  /// **'Reader Page'**
  String get okuyucuSayfasi;

  /// No description provided for @cacheClearallErrorE.
  ///
  /// In en, this message translates to:
  /// **'❌ Cache clearAll error: {e}'**
  String cacheClearallErrorE(Object e);

  /// No description provided for @isprofilesetupdone.
  ///
  /// In en, this message translates to:
  /// **'isProfileSetupDone'**
  String get isprofilesetupdone;

  /// No description provided for @kategoriyiYenidenAdlandir.
  ///
  /// In en, this message translates to:
  /// **'Rename Category'**
  String get kategoriyiYenidenAdlandir;

  /// No description provided for @dogrulamaEpostasiTekrarGonder.
  ///
  /// In en, this message translates to:
  /// **'Resend Verification Email'**
  String get dogrulamaEpostasiTekrarGonder;

  /// No description provided for @authorispremium.
  ///
  /// In en, this message translates to:
  /// **'authorIsPremium'**
  String get authorispremium;

  /// No description provided for @llBeDirectedTo.
  ///
  /// In en, this message translates to:
  /// **'ll be directed to the Coin Store.'**
  String get llBeDirectedTo;

  /// No description provided for @yoneticiPaneliYalnizcaSistem.
  ///
  /// In en, this message translates to:
  /// **'The admin panel is only available to system administrators. You do not have permission to access this page.'**
  String get yoneticiPaneliYalnizcaSistem;

  /// No description provided for @kullaniciPostlariGetirmeHatasi.
  ///
  /// In en, this message translates to:
  /// **'Error Fetching User Posts: {e}'**
  String kullaniciPostlariGetirmeHatasi(Object e);

  /// No description provided for @diffindays365YilOnce.
  ///
  /// In en, this message translates to:
  /// **'{diff}.inDays ~/ 365 years ago'**
  String diffindays365YilOnce(Object diff);

  /// No description provided for @paragraphindex.
  ///
  /// In en, this message translates to:
  /// **'paragraphIndex'**
  String get paragraphindex;

  /// No description provided for @yeniPaketEkle.
  ///
  /// In en, this message translates to:
  /// **'Add New Package'**
  String get yeniPaketEkle;

  /// No description provided for @coin.
  ///
  /// In en, this message translates to:
  /// **'Coin'**
  String get coin;

  /// No description provided for @hikayelerinEnCarpiciAlintilarini.
  ///
  /// In en, this message translates to:
  /// **'Watch & listen to the most striking quotes and audio trailers of the stories in reels format.'**
  String get hikayelerinEnCarpiciAlintilarini;

  /// No description provided for @authornameYeniBirHikaye.
  ///
  /// In en, this message translates to:
  /// **'{authorName} published a new story: {storyTitle}'**
  String authornameYeniBirHikaye(Object authorName, Object storyTitle);

  /// No description provided for @buycoins.
  ///
  /// In en, this message translates to:
  /// **'buyCoins'**
  String get buycoins;

  /// No description provided for @henriFrancais.
  ///
  /// In en, this message translates to:
  /// **'Henri (Français)'**
  String get henriFrancais;

  /// No description provided for @sistemYonetimDenetlemeIstasyonu.
  ///
  /// In en, this message translates to:
  /// **'System Management & Control Station'**
  String get sistemYonetimDenetlemeIstasyonu;

  /// No description provided for @hikayeBulunamadi.
  ///
  /// In en, this message translates to:
  /// **'No story found.'**
  String get hikayeBulunamadi;

  /// No description provided for @italyancaIt.
  ///
  /// In en, this message translates to:
  /// **'Italian (IT)'**
  String get italyancaIt;

  /// No description provided for @revenueTipYourConversion.
  ///
  /// In en, this message translates to:
  /// **'Revenue Tip: Your conversion rate is {conversionRate}.toStringAsFixed(1)%! Consider adjusting chapter pricing from 5 to 8 Coins to boost net income by nearly 60%.'**
  String revenueTipYourConversion(Object conversionRate);

  /// No description provided for @karakterAdiYazipEnter.
  ///
  /// In en, this message translates to:
  /// **'Type character name and Enter'**
  String get karakterAdiYazipEnter;

  /// No description provided for @arapca.
  ///
  /// In en, this message translates to:
  /// **'🇸🇦 Arabic (العربية)'**
  String get arapca;

  /// No description provided for @tumBolumleriPriceCoin.
  ///
  /// In en, this message translates to:
  /// **'Do you want to unlock all chapters with {price} coins? (20% off!)'**
  String tumBolumleriPriceCoin(Object price);

  /// No description provided for @yazarlikStudyosuCodex.
  ///
  /// In en, this message translates to:
  /// **'Writing Studio - Codex'**
  String get yazarlikStudyosuCodex;

  /// No description provided for @sifreOlusturulamadiE.
  ///
  /// In en, this message translates to:
  /// **'Could not create password: {e}'**
  String sifreOlusturulamadiE(Object e);

  /// No description provided for @chapterpriceCoinBolum.
  ///
  /// In en, this message translates to:
  /// **'{chapterPrice} Coin / Chapter'**
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix);

  /// No description provided for @bildirimlerCodex.
  ///
  /// In en, this message translates to:
  /// **'Notifications - Codex'**
  String get bildirimlerCodex;

  /// No description provided for @okumaModuTercihi.
  ///
  /// In en, this message translates to:
  /// **'READING MODE PREFERENCE'**
  String get okumaModuTercihi;

  /// No description provided for @ilkBolumeTiklaVe.
  ///
  /// In en, this message translates to:
  /// **'Click on the first chapter and start telling your story.'**
  String get ilkBolumeTiklaVe;

  /// No description provided for @istatistik.
  ///
  /// In en, this message translates to:
  /// **'STATISTICS'**
  String get istatistik;

  /// No description provided for @suresiDoldu.
  ///
  /// In en, this message translates to:
  /// **'EXPIRED'**
  String get suresiDoldu;

  /// No description provided for @epostaGonder.
  ///
  /// In en, this message translates to:
  /// **'Send Email'**
  String get epostaGonder;

  /// No description provided for @newProfileFrameUnlocked.
  ///
  /// In en, this message translates to:
  /// **'New profile frame unlocked!'**
  String get newProfileFrameUnlocked;

  /// No description provided for @coinMagazasiCodex.
  ///
  /// In en, this message translates to:
  /// **'Coin Store - Codex'**
  String get coinMagazasiCodex;

  /// No description provided for @selectedcollectionslengthKoleksiyonaEklendi.
  ///
  /// In en, this message translates to:
  /// **'{selectedCollections}.length added to collection'**
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections);

  /// No description provided for @sistemDuyurusu.
  ///
  /// In en, this message translates to:
  /// **'System Announcement'**
  String get sistemDuyurusu;

  /// No description provided for @hikayeOzeti.
  ///
  /// In en, this message translates to:
  /// **'STORY SUMMARY'**
  String get hikayeOzeti;

  /// No description provided for @spirituel.
  ///
  /// In en, this message translates to:
  /// **'spiritual'**
  String get spirituel;

  /// No description provided for @herAyHesabinizaOtomatik.
  ///
  /// In en, this message translates to:
  /// **'45 Codex Coins are automatically added to your account every month.'**
  String get herAyHesabinizaOtomatik;

  /// No description provided for @henuzCody.
  ///
  /// In en, this message translates to:
  /// **'Cody yet'**
  String get henuzCody;

  /// No description provided for @sagUstMenudekiCekmece.
  ///
  /// In en, this message translates to:
  /// **'From the drawer menu in the top right menu'**
  String get sagUstMenudekiCekmece;

  /// No description provided for @oGeceSokakLambalari.
  ///
  /// In en, this message translates to:
  /// **'The street lights never went out that night. But the darkness was sharper than ever. I didn\'t know what was waiting for me...'**
  String get oGeceSokakLambalari;

  /// No description provided for @ingilizceEnglish.
  ///
  /// In en, this message translates to:
  /// **'🇬🇧 English'**
  String get ingilizceEnglish;

  /// No description provided for @goToProfileSettings1.
  ///
  /// In en, this message translates to:
  /// **'Go to Profile > Settings > Account Management to permanently delete your account. Password verification is required. This action cannot be undone and will permanently remove all your stories, comments, and data.'**
  String get goToProfileSettings1;

  /// No description provided for @birDildeYazinTek.
  ///
  /// In en, this message translates to:
  /// **'Write in one language and it will be automatically translated into all languages with one click.'**
  String get birDildeYazinTek;

  /// No description provided for @yourPremiumMembershipIs.
  ///
  /// In en, this message translates to:
  /// **'Your premium membership is active!'**
  String get yourPremiumMembershipIs;

  /// No description provided for @diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded.
  ///
  /// In en, this message translates to:
  /// **'🎨 [DIAGNOSTIC] ProfileCheckWrapper.build: user={user}?.uid, _isProfileLoaded={isProfileLoaded}'**
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente);

  /// No description provided for @profilResmiSecmeHatasi.
  ///
  /// In en, this message translates to:
  /// **'Profile picture selection error: {e}'**
  String profilResmiSecmeHatasi(Object e);

  /// No description provided for @editorunSeckileri.
  ///
  /// In en, this message translates to:
  /// **'Editor\'s Picks'**
  String get editorunSeckileri;

  /// No description provided for @begeniOrani.
  ///
  /// In en, this message translates to:
  /// **'Like Rate'**
  String get begeniOrani;

  /// No description provided for @someChaptersInOriginal.
  ///
  /// In en, this message translates to:
  /// **'Some chapters in Original series stories may be locked. You can unlock them by spending coins. When you tap a locked chapter, the required coin amount is displayed. If you don\\\'t'**
  String get someChaptersInOriginal;

  /// No description provided for @kaderiniSec.
  ///
  /// In en, this message translates to:
  /// **'CHOOSE YOUR DESTINY'**
  String get kaderiniSec;

  /// No description provided for @bildirimKaydetmeHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Notification save error: {e}'**
  String bildirimKaydetmeHatasiE(Object e);

  /// No description provided for @yazarBulunamadi.
  ///
  /// In en, this message translates to:
  /// **'Author not found.'**
  String get yazarBulunamadi;

  /// No description provided for @diplomatikBirSekildeCozum.
  ///
  /// In en, this message translates to:
  /// **'I will find a solution diplomatically'**
  String get diplomatikBirSekildeCozum;

  /// No description provided for @userProfileSyncError.
  ///
  /// In en, this message translates to:
  /// **'❌ User profile sync error: {e}'**
  String userProfileSyncError(Object e);

  /// No description provided for @hizliEmojiEkle.
  ///
  /// In en, this message translates to:
  /// **'Add Quick Emoji:'**
  String get hizliEmojiEkle;

  /// No description provided for @latestversion.
  ///
  /// In en, this message translates to:
  /// **'latestVersion'**
  String get latestversion;

  /// No description provided for @buKanalUygulamaIci.
  ///
  /// In en, this message translates to:
  /// **'This channel is for in-app alerts.'**
  String get buKanalUygulamaIci;

  /// No description provided for @kilicDogrudanVeGuclu.
  ///
  /// In en, this message translates to:
  /// **'Sword — direct and powerful'**
  String get kilicDogrudanVeGuclu;

  /// No description provided for @errorLoadingUserProfile.
  ///
  /// In en, this message translates to:
  /// **'❌ Error loading user profile: {e}'**
  String errorLoadingUserProfile(Object e);

  /// No description provided for @suresiz.
  ///
  /// In en, this message translates to:
  /// **'Indefinitely'**
  String get suresiz;

  /// No description provided for @duyurular.
  ///
  /// In en, this message translates to:
  /// **'ANNOUNCEMENTS'**
  String get duyurular;

  /// No description provided for @bilinmeyenYazar.
  ///
  /// In en, this message translates to:
  /// **'Unknown Author'**
  String get bilinmeyenYazar;

  /// No description provided for @profilSayfanizdanVeyaKesfet.
  ///
  /// In en, this message translates to:
  /// **'You can create reading lists from your profile page or the Explore section. You can prepare thematic lists and share them with other users (e.g.'**
  String get profilSayfanizdanVeyaKesfet;

  /// No description provided for @gizliSehir.
  ///
  /// In en, this message translates to:
  /// **'Secret City'**
  String get gizliSehir;

  /// No description provided for @toUpdateYourUsername.
  ///
  /// In en, this message translates to:
  /// **'to update your username, bio, profile photo, and cover image.'**
  String get toUpdateYourUsername;

  /// No description provided for @calculatedpriceperchapterwithdiscountCoin.
  ///
  /// In en, this message translates to:
  /// **'~{calculatedPricePerChapterWithDiscount} Coin'**
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount);

  /// No description provided for @agaclarinArasindanGelenTuhaf.
  ///
  /// In en, this message translates to:
  /// **'Strange sounds coming from the trees scare you. What will you do?'**
  String get agaclarinArasindanGelenTuhaf;

  /// No description provided for @kesfetCodex.
  ///
  /// In en, this message translates to:
  /// **'Discover - Codex'**
  String get kesfetCodex;

  /// No description provided for @cevriliyor.
  ///
  /// In en, this message translates to:
  /// **'Translating...'**
  String get cevriliyor;

  /// No description provided for @rawcoinsearnedCoins.
  ///
  /// In en, this message translates to:
  /// **'{rawCoinsEarned} Coins'**
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente);

  /// No description provided for @fiyatCurrencysym1.
  ///
  /// In en, this message translates to:
  /// **'Price ({currencySym})'**
  String fiyatCurrencysym1(String currencySym);

  /// No description provided for @grossCoins.
  ///
  /// In en, this message translates to:
  /// **'gross coins'**
  String get grossCoins;

  /// No description provided for @linkDeRedefinicoEnviado.
  ///
  /// In en, this message translates to:
  /// **'Link de redefinição enviado para email. Verifique o spam.'**
  String get linkDeRedefinicoEnviado;

  /// No description provided for @sevdikleriyleHuzurluBirYasamla.
  ///
  /// In en, this message translates to:
  /// **'A peaceful life with loved ones'**
  String get sevdikleriyleHuzurluBirYasamla;

  /// No description provided for @immersifKaydirma.
  ///
  /// In en, this message translates to:
  /// **'Immersive Shift'**
  String get immersifKaydirma;

  /// No description provided for @platformPayi30.
  ///
  /// In en, this message translates to:
  /// **'Platform Share (30%)'**
  String get platformPayi30;

  /// No description provided for @vcurrentversionVlatestversion.
  ///
  /// In en, this message translates to:
  /// **'v{currentVersion} → v{latestVersion}'**
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion);

  /// No description provided for @l10nfirstappearanceFirstappearance.
  ///
  /// In en, this message translates to:
  /// **'{l10n}.firstAppearance: {firstAppearance}'**
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n);

  /// No description provided for @issizSahil.
  ///
  /// In en, this message translates to:
  /// **'Deserted Shore'**
  String get issizSahil;

  /// No description provided for @profilepiccurrentuserid.
  ///
  /// In en, this message translates to:
  /// **'profile_pic_{currentUserId}'**
  String profilepiccurrentuserid(Object currentUserId);

  /// No description provided for @kagit.
  ///
  /// In en, this message translates to:
  /// **'📄 Paper'**
  String get kagit;

  /// No description provided for @ozetHizliAksiyon.
  ///
  /// In en, this message translates to:
  /// **'Summary & Fast Action'**
  String get ozetHizliAksiyon;

  /// No description provided for @profilEkraninizda.
  ///
  /// In en, this message translates to:
  /// **'On your profile screen'**
  String get profilEkraninizda;

  /// No description provided for @enCokBegeniAlan.
  ///
  /// In en, this message translates to:
  /// **'MOST LIKED AUTHORS'**
  String get enCokBegeniAlan;

  /// No description provided for @hivecacheservicekeyprofilecurrentuserid.
  ///
  /// In en, this message translates to:
  /// **'{HiveCacheService}.keyProfile{currentUserId}'**
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId);

  /// No description provided for @topluMesaj.
  ///
  /// In en, this message translates to:
  /// **'Bulk Message'**
  String get topluMesaj;

  /// No description provided for @ask.
  ///
  /// In en, this message translates to:
  /// **'#love'**
  String get ask;

  /// No description provided for @titleYonetCodex.
  ///
  /// In en, this message translates to:
  /// **'{title} - Manage - Codex'**
  String titleYonetCodex(Object title, Object titolo);

  /// No description provided for @silindi.
  ///
  /// In en, this message translates to:
  /// **']!) (Deleted)'**
  String get silindi;

  /// No description provided for @etkilesim.
  ///
  /// In en, this message translates to:
  /// **'INTERACTION'**
  String get etkilesim;

  /// No description provided for @valtrimKesfetCodex.
  ///
  /// In en, this message translates to:
  /// **'{val}.trim() - Discover - Codex'**
  String valtrimKesfetCodex(Object val);

  /// No description provided for @matchprofile.
  ///
  /// In en, this message translates to:
  /// **'matchProfile'**
  String get matchprofile;

  /// No description provided for @yayinlanmisBirHikayenizBulunmuyor.
  ///
  /// In en, this message translates to:
  /// **'You do not have a published story. Cody also independently'**
  String get yayinlanmisBirHikayenizBulunmuyor;

  /// No description provided for @butonunuKullanarakDilediginizYazari.
  ///
  /// In en, this message translates to:
  /// **'You can invite any author you want by using the button.'**
  String get butonunuKullanarakDilediginizYazari;

  /// No description provided for @platformOzeti.
  ///
  /// In en, this message translates to:
  /// **'PLATFORM SUMMARY'**
  String get platformOzeti;

  /// No description provided for @sessizOkumaOdasiSilent.
  ///
  /// In en, this message translates to:
  /// **'Silent Reading Room (Silent Lounge)'**
  String get sessizOkumaOdasiSilent;

  /// No description provided for @merhabaBenCharacternameBu.
  ///
  /// In en, this message translates to:
  /// **'Hello, I\'m {characterName}. This is my voice.'**
  String merhabaBenCharacternameBu(Object characterName);

  /// No description provided for @profilAyarlarDilBolumunden.
  ///
  /// In en, this message translates to:
  /// **'You can change the application language between Turkish, English or other supported languages in the Profile > Settings > Language section.'**
  String get profilAyarlarDilBolumunden;

  /// No description provided for @kesifAkisi.
  ///
  /// In en, this message translates to:
  /// **'Discovery Stream'**
  String get kesifAkisi;

  /// No description provided for @str14GunlukOkumaGrafigi.
  ///
  /// In en, this message translates to:
  /// **'14 Day Reading Chart'**
  String get str14GunlukOkumaGrafigi;

  /// No description provided for @marsGunlukleri.
  ///
  /// In en, this message translates to:
  /// **'Mars Chronicles'**
  String get marsGunlukleri;

  /// No description provided for @ruscaRu.
  ///
  /// In en, this message translates to:
  /// **'Russian (RU)'**
  String get ruscaRu;

  /// No description provided for @str2534Yas.
  ///
  /// In en, this message translates to:
  /// **'25 - 34 Years'**
  String get str2534Yas;

  /// No description provided for @sikSorulanSorular.
  ///
  /// In en, this message translates to:
  /// **'Frequently Asked Questions'**
  String get sikSorulanSorular;

  /// No description provided for @sicakKumlarVeUcsuz.
  ///
  /// In en, this message translates to:
  /// **'Warm sands and endless sea... There is a silhouette on the horizon.'**
  String get sicakKumlarVeUcsuz;

  /// No description provided for @toplamOkunma.
  ///
  /// In en, this message translates to:
  /// **'Total Reads'**
  String get toplamOkunma;

  /// No description provided for @genderprofiledata.
  ///
  /// In en, this message translates to:
  /// **'- gender={profileData}!['**
  String genderprofiledata(Object profileData);

  /// No description provided for @yazaraAboneOlabilmekIcin.
  ///
  /// In en, this message translates to:
  /// **'To subscribe to the author, please subscribe via the Codex mobile application.'**
  String get yazaraAboneOlabilmekIcin;

  /// No description provided for @tiktokKullaniciAdi.
  ///
  /// In en, this message translates to:
  /// **'TikTok Username'**
  String get tiktokKullaniciAdi;

  /// No description provided for @kapali.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get kapali;

  /// No description provided for @kapakResmiIcin169.
  ///
  /// In en, this message translates to:
  /// **'For the cover image, it is recommended that you choose a high resolution image with a 16:9 ratio (Widescreen) (Ex: 1920x1080px).'**
  String get kapakResmiIcin169;

  /// No description provided for @emelKadin.
  ///
  /// In en, this message translates to:
  /// **'Emel (Female)'**
  String get emelKadin;

  /// No description provided for @esyazar.
  ///
  /// In en, this message translates to:
  /// **'Co-Author'**
  String get esyazar;

  /// No description provided for @profilepic.
  ///
  /// In en, this message translates to:
  /// **'profilePic'**
  String get profilepic;

  /// No description provided for @failedToUpdateUser.
  ///
  /// In en, this message translates to:
  /// **'Failed to update user counter in CompleteProfileScreen: {e}'**
  String failedToUpdateUser(Object e);

  /// No description provided for @onYourProfileScreen.
  ///
  /// In en, this message translates to:
  /// **'On your profile screen, tap'**
  String get onYourProfileScreen;

  /// No description provided for @akisOnerisiOkurlarinCompletionrate.
  ///
  /// In en, this message translates to:
  /// **'Streaming Recommendation: %{completionRate} of readers read the book to the end. You can strengthen the cliffhanger (curiosity element) rates in the first chapters.'**
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa);

  /// No description provided for @yeniEklenenler.
  ///
  /// In en, this message translates to:
  /// **'Newly Added'**
  String get yeniEklenenler;

  /// No description provided for @insiraSeuEmailPara.
  ///
  /// In en, this message translates to:
  /// **'Insira seu e-mail para receber um link de redefinição.'**
  String get insiraSeuEmailPara;

  /// No description provided for @authorsCanConvertA.
  ///
  /// In en, this message translates to:
  /// **'Authors can convert a share of coin revenue from their locked chapters into real money. In your Wallet screen, you can see your gross earnings, tax deductions, and net earnings. Once you reach the minimum threshold, you can submit a withdrawal request.'**
  String get authorsCanConvertA;

  /// No description provided for @enCokYorumAlan.
  ///
  /// In en, this message translates to:
  /// **'AUTHORS WITH THE MOST COMMENTS'**
  String get enCokYorumAlan;

  /// No description provided for @abonelik.
  ///
  /// In en, this message translates to:
  /// **'SUBSCRIPTION'**
  String get abonelik;

  /// No description provided for @tekrarGonderSecondss.
  ///
  /// In en, this message translates to:
  /// **'Resend (secondss)'**
  String get tekrarGonderSecondss;

  /// No description provided for @appleAppStoreGuvenli.
  ///
  /// In en, this message translates to:
  /// **'Apple App Store Secure Payment (StoreKit)'**
  String get appleAppStoreGuvenli;

  /// No description provided for @cince.
  ///
  /// In en, this message translates to:
  /// **'🇨🇳 Chinese (中文)'**
  String get cince;

  /// No description provided for @tebriklerWidgetstorytitleHikayesininResmi.
  ///
  /// In en, this message translates to:
  /// **'Congratulations! You have become the official Angel Investor of {widget}.storyTitle!'**
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget);

  /// No description provided for @okumakIcinGirisYapin.
  ///
  /// In en, this message translates to:
  /// **'Login to Read'**
  String get okumakIcinGirisYapin;

  /// No description provided for @yayindanAl.
  ///
  /// In en, this message translates to:
  /// **'Retrieve'**
  String get yayindanAl;

  /// No description provided for @oglu.
  ///
  /// In en, this message translates to:
  /// **'son'**
  String get oglu;

  /// No description provided for @stratejikOyunlarOynarim.
  ///
  /// In en, this message translates to:
  /// **'I play strategic games'**
  String get stratejikOyunlarOynarim;

  /// No description provided for @tokenHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Token error: {e}'**
  String tokenHatasiE(Object e);

  /// No description provided for @coins.
  ///
  /// In en, this message translates to:
  /// **'{coins}'**
  String coins(Object coins, Object moedas, Object monedas, Object monete);

  /// No description provided for @herKarakterIcinFarkli.
  ///
  /// In en, this message translates to:
  /// **'Choose a different voice for each character. During TTS reading, dialogues will be automatically read with the paired voice.'**
  String get herKarakterIcinFarkli;

  /// No description provided for @kizi.
  ///
  /// In en, this message translates to:
  /// **'daughter'**
  String get kizi;

  /// No description provided for @hazirDegradeTemalari.
  ///
  /// In en, this message translates to:
  /// **'Ready Gradient Themes'**
  String get hazirDegradeTemalari;

  /// No description provided for @paragraphslengthParagraf.
  ///
  /// In en, this message translates to:
  /// **'{paragraphs}.length paragraph'**
  String paragraphslengthParagraf(Object paragraphs);

  /// No description provided for @kutuphaneIslemiHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Library operation error: {e}'**
  String kutuphaneIslemiHatasiE(Object e);

  /// No description provided for @ayarlarCodex.
  ///
  /// In en, this message translates to:
  /// **'Settings - Codex'**
  String get ayarlarCodex;

  /// No description provided for @eYukselterekNetGelirinizi.
  ///
  /// In en, this message translates to:
  /// **'Increase your net income by 60% by increasing'**
  String get eYukselterekNetGelirinizi;

  /// No description provided for @telifSecin.
  ///
  /// In en, this message translates to:
  /// **'Select copyright'**
  String get telifSecin;

  /// No description provided for @anaKategori.
  ///
  /// In en, this message translates to:
  /// **'Main Category'**
  String get anaKategori;

  /// No description provided for @l10nmarathonwords.
  ///
  /// In en, this message translates to:
  /// **'{l10n}.marathonWords'**
  String l10nmarathonwords(Object l10n);

  /// No description provided for @ornekYeniBolumlere1.
  ///
  /// In en, this message translates to:
  /// **'Example: 1 week early access to new episodes, the right to name the character...'**
  String get ornekYeniBolumlere1;

  /// No description provided for @kurCekmeHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Exchange rate withdrawal error: {e}'**
  String kurCekmeHatasiE(Object e);

  /// No description provided for @platformHatasiMuzikE.
  ///
  /// In en, this message translates to:
  /// **'Platform error (music): {e}'**
  String platformHatasiMuzikE(Object e);

  /// No description provided for @profilecheckwrapperInitializationTimedOut.
  ///
  /// In en, this message translates to:
  /// **'⏳ ProfileCheckWrapper: initialization timed out after 15s'**
  String get profilecheckwrapperInitializationTimedOut;

  /// No description provided for @seceneginiKullaninEngellediginizKullanicilar.
  ///
  /// In en, this message translates to:
  /// **'Use the option. The users you have blocked can be managed in Settings > Blocked Users.'**
  String get seceneginiKullaninEngellediginizKullanicilar;

  /// No description provided for @okunmaOrani.
  ///
  /// In en, this message translates to:
  /// **'Read Rate'**
  String get okunmaOrani;

  /// No description provided for @brutKazanc.
  ///
  /// In en, this message translates to:
  /// **'Gross Earnings'**
  String get brutKazanc;

  /// No description provided for @amerikaBirlesikDevletleri.
  ///
  /// In en, this message translates to:
  /// **'United States'**
  String get amerikaBirlesikDevletleri;

  /// No description provided for @kullaniciAdinizi2Haftada.
  ///
  /// In en, this message translates to:
  /// **'You can change your username every 2 weeks. You can get your old name back within 2 weeks.'**
  String get kullaniciAdinizi2Haftada;

  /// No description provided for @cormorantGaramond.
  ///
  /// In en, this message translates to:
  /// **'Cormorant Garamond'**
  String get cormorantGaramond;

  /// No description provided for @bildirimServisiHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Notification service error: {e}'**
  String bildirimServisiHatasiE(Object e);

  /// No description provided for @epostaBasariylaDogrulandi.
  ///
  /// In en, this message translates to:
  /// **'Email verified successfully!'**
  String get epostaBasariylaDogrulandi;

  /// No description provided for @kufur2.
  ///
  /// In en, this message translates to:
  /// **'swearing2'**
  String get kufur2;

  /// No description provided for @telifHakki.
  ///
  /// In en, this message translates to:
  /// **'COPYRIGHT'**
  String get telifHakki;

  /// No description provided for @konumSehir.
  ///
  /// In en, this message translates to:
  /// **'Location / City'**
  String get konumSehir;

  /// No description provided for @gorselYuklenemedi.
  ///
  /// In en, this message translates to:
  /// **'Image Failed to Load'**
  String get gorselYuklenemedi;

  /// No description provided for @henuzYayinlanmisVeyaKayitli.
  ///
  /// In en, this message translates to:
  /// **'No episodes released or recorded yet'**
  String get henuzYayinlanmisVeyaKayitli;

  /// No description provided for @completeprofilescreenCheckRequirementsFailed.
  ///
  /// In en, this message translates to:
  /// **'⏳ CompleteProfileScreen: check requirements failed or timed out: {e}'**
  String completeprofilescreenCheckRequirementsFailed(Object e);

  /// No description provided for @tartismalarCodex.
  ///
  /// In en, this message translates to:
  /// **'Discussions - Codex'**
  String get tartismalarCodex;

  /// No description provided for @yazarlikAraclari.
  ///
  /// In en, this message translates to:
  /// **'WRITING TOOLS'**
  String get yazarlikAraclari;

  /// No description provided for @kapi.
  ///
  /// In en, this message translates to:
  /// **'door'**
  String get kapi;

  /// No description provided for @birArkadasinSeniHayal.
  ///
  /// In en, this message translates to:
  /// **'A friend disappointed you. Whatever you do?'**
  String get birArkadasinSeniHayal;

  /// No description provided for @okurunSecimineGoreVaracagi.
  ///
  /// In en, this message translates to:
  /// **'Write 2 different endings depending on the reader\'s choice.'**
  String get okurunSecimineGoreVaracagi;

  /// No description provided for @coinSales.
  ///
  /// In en, this message translates to:
  /// **'Coin & Sales'**
  String get coinSales;

  /// No description provided for @ucretsizEser.
  ///
  /// In en, this message translates to:
  /// **'Free Work'**
  String get ucretsizEser;

  /// No description provided for @hataOlustuE1.
  ///
  /// In en, this message translates to:
  /// **'Error occurred: {e}'**
  String hataOlustuE1(Object e);

  /// No description provided for @dahaSonraTekrarGorusmek.
  ///
  /// In en, this message translates to:
  /// **'See you again later! 👋'**
  String get dahaSonraTekrarGorusmek;

  /// No description provided for @iletisim.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get iletisim;

  /// No description provided for @fotografYuklemeHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Photo upload error: {e}'**
  String fotografYuklemeHatasiE(Object e);

  /// No description provided for @telifHakkiLisansi.
  ///
  /// In en, this message translates to:
  /// **'Copyright License'**
  String get telifHakkiLisansi;

  /// No description provided for @muzikBittiVeDurdu.
  ///
  /// In en, this message translates to:
  /// **'The music ended and stopped.'**
  String get muzikBittiVeDurdu;

  /// No description provided for @altMenudeki.
  ///
  /// In en, this message translates to:
  /// **'In the submenu'**
  String get altMenudeki;

  /// No description provided for @heropremiumstoryid.
  ///
  /// In en, this message translates to:
  /// **'hero_premium_{story}.id'**
  String heropremiumstoryid(Object historia, Object storia, Object story);

  /// No description provided for @linkZumZurucksetzenAn.
  ///
  /// In en, this message translates to:
  /// **'Link zum Zurücksetzen an email gesendet. Bitte Spam-Ordner prüfen.'**
  String get linkZumZurucksetzenAn;

  /// No description provided for @bilinmeyenKullanici.
  ///
  /// In en, this message translates to:
  /// **'Unknown User'**
  String get bilinmeyenKullanici;

  /// No description provided for @seninleEtkilesimeGecti.
  ///
  /// In en, this message translates to:
  /// **'interacted with you'**
  String get seninleEtkilesimeGecti;

  /// No description provided for @tarihformatdatedata1.
  ///
  /// In en, this message translates to:
  /// **'DATE: {formatDate}(data['**
  String tarihformatdatedata1(Object formatDate);

  /// No description provided for @str1317Yas.
  ///
  /// In en, this message translates to:
  /// **'13 - 17 Years'**
  String get str1317Yas;

  /// No description provided for @butonunaTiklayarakHikayeyiKutuphanenize.
  ///
  /// In en, this message translates to:
  /// **'You can add the story to your library by clicking the button. Your library consists of two parts: Reading List (stories you\'ve saved) and Downloads (stories you\'ve downloaded for offline reading).'**
  String get butonunaTiklayarakHikayeyiKutuphanenize;

  /// No description provided for @paraCekmeTalepleri.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal Requests'**
  String get paraCekmeTalepleri;

  /// No description provided for @silver1.
  ///
  /// In en, this message translates to:
  /// **'Silver'**
  String get silver1;

  /// No description provided for @basliksiz.
  ///
  /// In en, this message translates to:
  /// **'UNTITLED'**
  String get basliksiz;

  /// No description provided for @enCokBegenilenler.
  ///
  /// In en, this message translates to:
  /// **'MOST LIKED'**
  String get enCokBegenilenler;

  /// No description provided for @magazaHatasiResponseerror.
  ///
  /// In en, this message translates to:
  /// **'Store error: {response}.error'**
  String magazaHatasiResponseerror(Object response);

  /// No description provided for @tanitimlar.
  ///
  /// In en, this message translates to:
  /// **'🎬 Promotions'**
  String get tanitimlar;

  /// No description provided for @ortakYazarAraEkle.
  ///
  /// In en, this message translates to:
  /// **'Search & Add Co-Authors'**
  String get ortakYazarAraEkle;

  /// No description provided for @yazarlikStudyosu.
  ///
  /// In en, this message translates to:
  /// **'Writing Studio'**
  String get yazarlikStudyosu;

  /// No description provided for @durumuDiplomatikCozmeyeCalisirim.
  ///
  /// In en, this message translates to:
  /// **'I will try to resolve the situation diplomatically.'**
  String get durumuDiplomatikCozmeyeCalisirim;

  /// No description provided for @ozelLinkBasligi.
  ///
  /// In en, this message translates to:
  /// **'Custom Link Title'**
  String get ozelLinkBasligi;

  /// No description provided for @okuyucuReaksiyonlariDuygu.
  ///
  /// In en, this message translates to:
  /// **'READER REACTIONS (EMOTION)'**
  String get okuyucuReaksiyonlariDuygu;

  /// No description provided for @profileInitErrorE.
  ///
  /// In en, this message translates to:
  /// **'Profile init error: {e}'**
  String profileInitErrorE(Object e);

  /// No description provided for @sponsorlukIslemiTamamlanamadiYetersiz.
  ///
  /// In en, this message translates to:
  /// **'The sponsorship process could not be completed. There may be insufficient funds.'**
  String get sponsorlukIslemiTamamlanamadiYetersiz;

  /// No description provided for @hikayeyiYayinla.
  ///
  /// In en, this message translates to:
  /// **'Publish the Story'**
  String get hikayeyiYayinla;

  /// No description provided for @durdurmaHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Stop error: {e}'**
  String durdurmaHatasiE(Object e);

  /// No description provided for @yazarTavsiyesi.
  ///
  /// In en, this message translates to:
  /// **'Author Recommendation'**
  String get yazarTavsiyesi;

  /// No description provided for @henuzBirOrtakYazar.
  ///
  /// In en, this message translates to:
  /// **'No co-authors have been added yet.'**
  String get henuzBirOrtakYazar;

  /// No description provided for @abonelikAppStoreUzerinden.
  ///
  /// In en, this message translates to:
  /// **'Subscription is managed through the App Store. It will automatically renew unless canceled at least 24 hours before the expiration date.'**
  String get abonelikAppStoreUzerinden;

  /// No description provided for @maraton.
  ///
  /// In en, this message translates to:
  /// **'marathon'**
  String get maraton;

  /// No description provided for @characterdescription.
  ///
  /// In en, this message translates to:
  /// **'characterDescription'**
  String get characterdescription;

  /// No description provided for @karakterEskiSatoyaGirmeli.
  ///
  /// In en, this message translates to:
  /// **'Should the character enter the old castle or escape into the forest?'**
  String get karakterEskiSatoyaGirmeli;

  /// No description provided for @ilkMesajiGondererekSohbeti.
  ///
  /// In en, this message translates to:
  /// **'Start the conversation by sending the first message!'**
  String get ilkMesajiGondererekSohbeti;

  /// No description provided for @uykudanOnceSurukleyiciGizem.
  ///
  /// In en, this message translates to:
  /// **'Immersive mystery & thriller stories before sleep'**
  String get uykudanOnceSurukleyiciGizem;

  /// No description provided for @yayinlananHikayeler.
  ///
  /// In en, this message translates to:
  /// **'Published Stories'**
  String get yayinlananHikayeler;

  /// No description provided for @newprofileimage.
  ///
  /// In en, this message translates to:
  /// **'newProfileImage'**
  String get newprofileimage;

  /// No description provided for @adimcurrentstep13.
  ///
  /// In en, this message translates to:
  /// **'Step {currentStep} + 1 / 3'**
  String adimcurrentstep13(Object currentStep);

  /// No description provided for @seceneginiKullaninAlintinizHikaye.
  ///
  /// In en, this message translates to:
  /// **'Use the option. Your quote will be created as a stylish visual with the story cover and you can share it on social media.'**
  String get seceneginiKullaninAlintinizHikaye;

  /// No description provided for @cokDilliDuyuruSistemi.
  ///
  /// In en, this message translates to:
  /// **'Multilingual Announcement System'**
  String get cokDilliDuyuruSistemi;

  /// No description provided for @okumaDeneyiminiziBirUst.
  ///
  /// In en, this message translates to:
  /// **'Take your reading experience to the next level'**
  String get okumaDeneyiminiziBirUst;

  /// No description provided for @storiesHikayefmtfollowersTakipci.
  ///
  /// In en, this message translates to:
  /// **'{stories} Story • {fmt}(followers) Followers'**
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories);

  /// No description provided for @hizliAtlanan.
  ///
  /// In en, this message translates to:
  /// **'⚡ Quick Skip'**
  String get hizliAtlanan;

  /// No description provided for @profilCodex.
  ///
  /// In en, this message translates to:
  /// **'Profile - Codex'**
  String get profilCodex;

  /// No description provided for @estetikOkumaTemalariPastel.
  ///
  /// In en, this message translates to:
  /// **'Aesthetic Reading Themes & Pastel Modes'**
  String get estetikOkumaTemalariPastel;

  /// No description provided for @usernameprofiledata.
  ///
  /// In en, this message translates to:
  /// **'- username={profileData}!['**
  String usernameprofiledata(Object profileData);

  /// No description provided for @eserUcretlendirmeAyarlari.
  ///
  /// In en, this message translates to:
  /// **'Work Pricing Settings'**
  String get eserUcretlendirmeAyarlari;

  /// No description provided for @askinBinbirTonu.
  ///
  /// In en, this message translates to:
  /// **'A Thousand Shades of Love'**
  String get askinBinbirTonu;

  /// No description provided for @fransizcaFr.
  ///
  /// In en, this message translates to:
  /// **'French (FR)'**
  String get fransizcaFr;

  /// No description provided for @kaldir.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get kaldir;

  /// No description provided for @selectedlanguageVitrindekiKitapSayisi.
  ///
  /// In en, this message translates to:
  /// **'[{lang}] Showcase: {count} / 5'**
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count);

  /// No description provided for @premiumprovider.
  ///
  /// In en, this message translates to:
  /// **'premiumProvider'**
  String get premiumprovider;

  /// No description provided for @secenekA.
  ///
  /// In en, this message translates to:
  /// **'Option A'**
  String get secenekA;

  /// No description provided for @incele.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get incele;

  /// No description provided for @enviamosUmLinkDe.
  ///
  /// In en, this message translates to:
  /// **'Enviamos um link de verificação para email. Verifique sua caixa de entrada (e pasta de spam) e clique no link.'**
  String get enviamosUmLinkDe;

  /// No description provided for @tartismalarToplulukUyelerininHikayeler.
  ///
  /// In en, this message translates to:
  /// **'Discussions are a forum area where community members can post about stories or general topics. You can create posts, comment, like and join others\' posts.'**
  String get tartismalarToplulukUyelerininHikayeler;

  /// No description provided for @haftaninEnIyileri.
  ///
  /// In en, this message translates to:
  /// **'BEST OF THE WEEK'**
  String get haftaninEnIyileri;

  /// No description provided for @acikTema.
  ///
  /// In en, this message translates to:
  /// **'Open Theme'**
  String get acikTema;

  /// No description provided for @turkiye.
  ///
  /// In en, this message translates to:
  /// **'Turkey'**
  String get turkiye;

  /// No description provided for @sesli.
  ///
  /// In en, this message translates to:
  /// **'LOUD'**
  String get sesli;

  /// No description provided for @tuzagaDustugunuSanmistinAma.
  ///
  /// In en, this message translates to:
  /// **'You thought you were trapped, but you found yourself in an advanced underground city...'**
  String get tuzagaDustugunuSanmistinAma;

  /// No description provided for @ispremiumonly.
  ///
  /// In en, this message translates to:
  /// **'isPremiumOnly'**
  String get ispremiumonly;

  /// No description provided for @enAktifAksam.
  ///
  /// In en, this message translates to:
  /// **'Most Active: Evening'**
  String get enAktifAksam;

  /// No description provided for @gezinmekIcinYonTuslari.
  ///
  /// In en, this message translates to:
  /// **'Arrow Keys / Spacebar to Navigate'**
  String get gezinmekIcinYonTuslari;

  /// No description provided for @narrationBasariylaYuklendi.
  ///
  /// In en, this message translates to:
  /// **'Narration successfully uploaded!'**
  String get narrationBasariylaYuklendi;

  /// No description provided for @userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg.
  ///
  /// In en, this message translates to:
  /// **'user_profiles/{currentUserId_}{DateTime}.now().millisecondsSinceEpoch.jpg'**
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_);

  /// No description provided for @gorselSecmeHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Image selection error: {e}'**
  String gorselSecmeHatasiE(Object e);

  /// No description provided for @topluSistemMesaji1.
  ///
  /// In en, this message translates to:
  /// **'BULK SYSTEM MESSAGE'**
  String get topluSistemMesaji1;

  /// No description provided for @paragraphslastactiveparagraphdropoffs.
  ///
  /// In en, this message translates to:
  /// **'paragraphs.{lastActiveParagraph}.dropOffs'**
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph);

  /// No description provided for @zamanyolculugu.
  ///
  /// In en, this message translates to:
  /// **'TimeTravel'**
  String get zamanyolculugu;

  /// No description provided for @configDinlemeHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Config listening error: {e}'**
  String configDinlemeHatasiE(Object e);

  /// No description provided for @markerEklendiformattimerecordingseconds.
  ///
  /// In en, this message translates to:
  /// **'Marker added: {formatTime}(_recordingSeconds)'**
  String markerEklendiformattimerecordingseconds(Object formatTime);

  /// No description provided for @diagnosticProfilecheckwrapperReturningLoading.
  ///
  /// In en, this message translates to:
  /// **'🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Returning Loading Scaffold'**
  String get diagnosticProfilecheckwrapperReturningLoading;

  /// No description provided for @kullaniciDilDagilimi.
  ///
  /// In en, this message translates to:
  /// **'🌐 USER LANGUAGE DISTRIBUTION'**
  String get kullaniciDilDagilimi;

  /// No description provided for @hikayeninBirSonrakiBolumunde.
  ///
  /// In en, this message translates to:
  /// **'What happens next in the story?'**
  String get hikayeninBirSonrakiBolumunde;

  /// No description provided for @yazarAbonelikSistemineKatilip.
  ///
  /// In en, this message translates to:
  /// **'You can join the author subscription system and submit your application to get support from your readers. Your application will be reviewed by administrators.'**
  String get yazarAbonelikSistemineKatilip;

  /// No description provided for @bagimsizCody.
  ///
  /// In en, this message translates to:
  /// **'Independent Cody'**
  String get bagimsizCody;

  /// No description provided for @konumHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Location error: {e}'**
  String konumHatasiE(Object e);

  /// No description provided for @isiHaritasiIcinHenuz.
  ///
  /// In en, this message translates to:
  /// **'There is no section published for the heat map yet.'**
  String get isiHaritasiIcinHenuz;

  /// No description provided for @sifreSifirlamaBaglantisiEmail.
  ///
  /// In en, this message translates to:
  /// **'The password reset link has been sent to email. Check your inbox and spam folder.'**
  String get sifreSifirlamaBaglantisiEmail;

  /// No description provided for @yazmayaDevamEtmekIcin.
  ///
  /// In en, this message translates to:
  /// **'Click to continue writing'**
  String get yazmayaDevamEtmekIcin;

  /// No description provided for @yorumunuBegendi.
  ///
  /// In en, this message translates to:
  /// **' liked your comment.'**
  String get yorumunuBegendi;

  /// No description provided for @studyoAraclari.
  ///
  /// In en, this message translates to:
  /// **'Studio Tools'**
  String get studyoAraclari;

  /// No description provided for @karanlikYaklasiyorHazirlikliOlmalisin.
  ///
  /// In en, this message translates to:
  /// **'Darkness is coming, you must be prepared.'**
  String get karanlikYaklasiyorHazirlikliOlmalisin;

  /// No description provided for @turkce.
  ///
  /// In en, this message translates to:
  /// **'🇹🇷 Turkish'**
  String get turkce;

  /// No description provided for @yeniKoleksiyonOlustur.
  ///
  /// In en, this message translates to:
  /// **'Create New Collection'**
  String get yeniKoleksiyonOlustur;

  /// No description provided for @tebriklerOrmaninDerinliklerindeKayip.
  ///
  /// In en, this message translates to:
  /// **'Congratulations! You found the lost treasure deep in the forest and became rich.'**
  String get tebriklerOrmaninDerinliklerindeKayip;

  /// No description provided for @yazarAbonesi.
  ///
  /// In en, this message translates to:
  /// **'AUTHOR SUBSCRIBER'**
  String get yazarAbonesi;

  /// No description provided for @engellemekIstediginizKullanicininProfil.
  ///
  /// In en, this message translates to:
  /// **'Go to the profile page of the user you want to block and from the menu'**
  String get engellemekIstediginizKullanicininProfil;

  /// No description provided for @ozelLinkUrl.
  ///
  /// In en, this message translates to:
  /// **'Custom Link URL'**
  String get ozelLinkUrl;

  /// No description provided for @kutuphaneKontrolHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Library check error: {e}'**
  String kutuphaneKontrolHatasiE(Object e);

  /// No description provided for @str1Bolum1.
  ///
  /// In en, this message translates to:
  /// **'Part 1'**
  String get str1Bolum1;

  /// No description provided for @firebaseBaslatilamadiAuthAtlaniyor.
  ///
  /// In en, this message translates to:
  /// **'Failed to initialize Firebase - Skipping Auth'**
  String get firebaseBaslatilamadiAuthAtlaniyor;

  /// No description provided for @gonderiniAlintiladiContent.
  ///
  /// In en, this message translates to:
  /// **'] quoted your post: {content}'**
  String gonderiniAlintiladiContent(Object content);

  /// No description provided for @arabulucuHerkesMutluOlsun.
  ///
  /// In en, this message translates to:
  /// **'Mediator — may everyone be happy'**
  String get arabulucuHerkesMutluOlsun;

  /// No description provided for @turkceAhmetemel.
  ///
  /// In en, this message translates to:
  /// **'Turkish (Ahmet/Emel)'**
  String get turkceAhmetemel;

  /// No description provided for @codexKullanimKosullariVe.
  ///
  /// In en, this message translates to:
  /// **'Codex terms of use and community guidelines.'**
  String get codexKullanimKosullariVe;

  /// No description provided for @coinGelir.
  ///
  /// In en, this message translates to:
  /// **'Coin & Income'**
  String get coinGelir;

  /// No description provided for @devamEtmekIcinRecord.
  ///
  /// In en, this message translates to:
  /// **'Record\\to continue.'**
  String get devamEtmekIcinRecord;

  /// No description provided for @hazirlaniyor.
  ///
  /// In en, this message translates to:
  /// **'Getting ready...'**
  String get hazirlaniyor;

  /// No description provided for @moderasyonBasvuru.
  ///
  /// In en, this message translates to:
  /// **'MODERATION & APPLICATION'**
  String get moderasyonBasvuru;

  /// No description provided for @codexAiLetsYou.
  ///
  /// In en, this message translates to:
  /// **'Codex AI lets you chat with story characters using artificial intelligence. The AI ​​model (Codex AI 2B) runs entirely on your device, requires no internet, and your data never leaves your phone. Access character chat from the story detail page.'**
  String get codexAiLetsYou;

  /// No description provided for @iniKesfet.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get iniKesfet;

  /// No description provided for @platformIstatistikleri.
  ///
  /// In en, this message translates to:
  /// **'Platform Statistics'**
  String get platformIstatistikleri;

  /// No description provided for @charactername.
  ///
  /// In en, this message translates to:
  /// **'characterName'**
  String get charactername;

  /// No description provided for @hesabiniziKaliciOlarakSilin.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete your account. This action cannot be undone.'**
  String get hesabiniziKaliciOlarakSilin;

  /// No description provided for @sadeceAbonelerIcin.
  ///
  /// In en, this message translates to:
  /// **'For Subscribers Only'**
  String get sadeceAbonelerIcin;

  /// No description provided for @buyuBilgiGuctur.
  ///
  /// In en, this message translates to:
  /// **'Magic — knowledge is power'**
  String get buyuBilgiGuctur;

  /// No description provided for @originalSerisiHikayelerindeBazi.
  ///
  /// In en, this message translates to:
  /// **'Some chapters in the Original series stories may be locked. You can open these sections by spending coins. When you click on a locked section, the required amount of coins is shown. If you don\'t have enough funds, visit Coin Store\\'**
  String get originalSerisiHikayelerindeBazi;

  /// No description provided for @ilgiAlanlariTurler.
  ///
  /// In en, this message translates to:
  /// **'Interests & Genres'**
  String get ilgiAlanlariTurler;

  /// No description provided for @ozelAbonelikSistemiIle.
  ///
  /// In en, this message translates to:
  /// **'Start earning income with a special subscription system.'**
  String get ozelAbonelikSistemiIle;

  /// No description provided for @storytitleCodexIleOlusturuldu.
  ///
  /// In en, this message translates to:
  /// **'📖 {storyTitle} — Created with Codex'**
  String storytitleCodexIleOlusturuldu(Object storyTitle);

  /// No description provided for @toplamSortedentrieslengthFarkliDil.
  ///
  /// In en, this message translates to:
  /// **'Total {sortedEntries}.length Different Language'**
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries);

  /// No description provided for @firstappearance.
  ///
  /// In en, this message translates to:
  /// **'firstAppearance'**
  String get firstappearance;

  /// No description provided for @kalabaliklaraIlhamVerdigini.
  ///
  /// In en, this message translates to:
  /// **'Inspiring the crowds'**
  String get kalabaliklaraIlhamVerdigini;

  /// No description provided for @toplamOkunma1.
  ///
  /// In en, this message translates to:
  /// **'TOTAL READS'**
  String get toplamOkunma1;

  /// No description provided for @secenekEklenmemisYolKesik.
  ///
  /// In en, this message translates to:
  /// **'No Options Added (Dead End)'**
  String get secenekEklenmemisYolKesik;

  /// No description provided for @oGeceSokakLambalari1.
  ///
  /// In en, this message translates to:
  /// **'The street lights never went out that night. But the darkness was sharper than ever.'**
  String get oGeceSokakLambalari1;

  /// No description provided for @ask1.
  ///
  /// In en, this message translates to:
  /// **'love'**
  String get ask1;

  /// No description provided for @hikayenizeCarpiciBirIsim.
  ///
  /// In en, this message translates to:
  /// **'Give your story a striking name'**
  String get hikayenizeCarpiciBirIsim;

  /// No description provided for @usernameIcinOzelMesaj.
  ///
  /// In en, this message translates to:
  /// **'SPECIAL MESSAGE FOR {userName}'**
  String usernameIcinOzelMesaj(Object userName);

  /// No description provided for @henuzBirBolumYok.
  ///
  /// In en, this message translates to:
  /// **'There are no chapters yet'**
  String get henuzBirBolumYok;

  /// No description provided for @l10narabic.
  ///
  /// In en, this message translates to:
  /// **'🇸🇦 {l10n}.arabic'**
  String l10narabic(Object l10n);

  /// No description provided for @mesajlarCodex.
  ///
  /// In en, this message translates to:
  /// **'Messages - Codex'**
  String get mesajlarCodex;

  /// No description provided for @kullaniciAdiHandle.
  ///
  /// In en, this message translates to:
  /// **'Username (@handle)'**
  String get kullaniciAdiHandle;

  /// No description provided for @appStoreUzerinden.
  ///
  /// In en, this message translates to:
  /// **'via App Store'**
  String get appStoreUzerinden;

  /// No description provided for @anaKarakterler.
  ///
  /// In en, this message translates to:
  /// **'MAIN CHARACTERS'**
  String get anaKarakterler;

  /// No description provided for @selectedgiftcostCoin.
  ///
  /// In en, this message translates to:
  /// **'{selectedGift}!.cost Coin'**
  String selectedgiftcostCoin(Object selectedGift);

  /// No description provided for @baslik.
  ///
  /// In en, this message translates to:
  /// **'TITLE *'**
  String get baslik;

  /// No description provided for @yazarSonrakiBolumuEn.
  ///
  /// In en, this message translates to:
  /// **'The author will write the next chapter according to the option with the most votes! ({poll}.totalVotes votes cast)'**
  String yazarSonrakiBolumuEn(Object poll);

  /// No description provided for @efektlerUygulaniyor.
  ///
  /// In en, this message translates to:
  /// **'Effects are applied...'**
  String get efektlerUygulaniyor;

  /// No description provided for @muzikManuelOlarakDurduruldu.
  ///
  /// In en, this message translates to:
  /// **'The music was stopped manually.'**
  String get muzikManuelOlarakDurduruldu;

  /// No description provided for @okuyuculariCezbedecekKisaBir.
  ///
  /// In en, this message translates to:
  /// **'Write a short description that will attract readers. This is the showcase text for your story...'**
  String get okuyuculariCezbedecekKisaBir;

  /// No description provided for @hikayeTaslagaAlindi.
  ///
  /// In en, this message translates to:
  /// **'Story drafted'**
  String get hikayeTaslagaAlindi;

  /// No description provided for @hataEmessage.
  ///
  /// In en, this message translates to:
  /// **'Error: {e}.message'**
  String hataEmessage(Object e);

  /// No description provided for @motorBaslatilamadi.
  ///
  /// In en, this message translates to:
  /// **'(Engine failed to start)'**
  String get motorBaslatilamadi;

  /// No description provided for @icgudumeGuvenirim.
  ///
  /// In en, this message translates to:
  /// **'I trust my instinct'**
  String get icgudumeGuvenirim;

  /// No description provided for @coincostCoinIleKilidi.
  ///
  /// In en, this message translates to:
  /// **'Unlock with {coinCost} Coin'**
  String coincostCoinIleKilidi(Object coinCost);

  /// No description provided for @kahramaninZihninden.
  ///
  /// In en, this message translates to:
  /// **'FROM THE MIND OF THE HERO'**
  String get kahramaninZihninden;

  /// No description provided for @enCokOkunanlar.
  ///
  /// In en, this message translates to:
  /// **'MOST READ'**
  String get enCokOkunanlar;

  /// No description provided for @birKullanici.
  ///
  /// In en, this message translates to:
  /// **'a user'**
  String get birKullanici;

  /// No description provided for @evetYazarOlarakBolumlerinize.
  ///
  /// In en, this message translates to:
  /// **'Yes! As an author, you can add voice notes to your chapters. Readers can listen to the author\'s voice note while reading the chapter. This feature strengthens the reader-writer bond.'**
  String get evetYazarOlarakBolumlerinize;

  /// No description provided for @fransizcaFrancais.
  ///
  /// In en, this message translates to:
  /// **'🇫🇷 French (Français)'**
  String get fransizcaFrancais;

  /// No description provided for @configYuklemeHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Config load error: {e}'**
  String configYuklemeHatasiE(Object e);

  /// No description provided for @populerYazarlar.
  ///
  /// In en, this message translates to:
  /// **'Popular Authors'**
  String get populerYazarlar;

  /// No description provided for @yeniKurgulariniYazBolumlerini.
  ///
  /// In en, this message translates to:
  /// **'Write new fiction, direct chapters, and grow your readership.'**
  String get yeniKurgulariniYazBolumlerini;

  /// No description provided for @yorumHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Comment error: {e}'**
  String yorumHatasiE(Object e);

  /// No description provided for @tutkuluAsklarUnutulmazKarsilasmalar.
  ///
  /// In en, this message translates to:
  /// **'Passionate loves, unforgettable encounters and intense emotions'**
  String get tutkuluAsklarUnutulmazKarsilasmalar;

  /// No description provided for @premiumOnly.
  ///
  /// In en, this message translates to:
  /// **'Premium Only'**
  String get premiumOnly;

  /// No description provided for @seniEnIyiTanimlayan.
  ///
  /// In en, this message translates to:
  /// **'Which feature defines you best?'**
  String get seniEnIyiTanimlayan;

  /// No description provided for @uyeliginizAktif.
  ///
  /// In en, this message translates to:
  /// **'Your Membership is Active'**
  String get uyeliginizAktif;

  /// No description provided for @cografiKonum.
  ///
  /// In en, this message translates to:
  /// **'GEOGRAPHICAL LOCATION'**
  String get cografiKonum;

  /// No description provided for @kararNoktasi.
  ///
  /// In en, this message translates to:
  /// **'DECISION POINT'**
  String get kararNoktasi;

  /// No description provided for @example1WeekEarly.
  ///
  /// In en, this message translates to:
  /// **'Example: 1 week early access to chapters, character naming rights...'**
  String get example1WeekEarly;

  /// No description provided for @mesajlasmayaBaslamakVeyaYeni.
  ///
  /// In en, this message translates to:
  /// **'Use the left panel to start messaging or open a new conversation.'**
  String get mesajlasmayaBaslamakVeyaYeni;

  /// No description provided for @editorunVitrini.
  ///
  /// In en, this message translates to:
  /// **'EDITOR\'S SHOWCASE'**
  String get editorunVitrini;

  /// No description provided for @paylastiginBirSeyiBegendi.
  ///
  /// In en, this message translates to:
  /// **'liked something you shared'**
  String get paylastiginBirSeyiBegendi;

  /// No description provided for @buKullaniciylaEtkilesimeGecemezsiniz.
  ///
  /// In en, this message translates to:
  /// **'You cannot interact with this user.'**
  String get buKullaniciylaEtkilesimeGecemezsiniz;

  /// No description provided for @str0Coin.
  ///
  /// In en, this message translates to:
  /// **'] ?? 0 COIN'**
  String get str0Coin;

  /// No description provided for @countKullaniciPercentagetostringasfixed1.
  ///
  /// In en, this message translates to:
  /// **'{count} users (%{percentage}.toStringAsFixed(1))'**
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage);

  /// No description provided for @yardimCagir.
  ///
  /// In en, this message translates to:
  /// **'call for help'**
  String get yardimCagir;

  /// No description provided for @buyuluKralliklarEjderhalarVe.
  ///
  /// In en, this message translates to:
  /// **'Magical kingdoms, dragons and legendary journeys'**
  String get buyuluKralliklarEjderhalarVe;

  /// No description provided for @bolumBitirmeOrani.
  ///
  /// In en, this message translates to:
  /// **'Department Completion Rate'**
  String get bolumBitirmeOrani;

  /// No description provided for @yetersiz.
  ///
  /// In en, this message translates to:
  /// **'INSUFFICIENT'**
  String get yetersiz;

  /// No description provided for @alintiBegeni.
  ///
  /// In en, this message translates to:
  /// **'Quote / Like'**
  String get alintiBegeni;

  /// No description provided for @sonAktiviteler.
  ///
  /// In en, this message translates to:
  /// **'LATEST ACTIVITIES'**
  String get sonAktiviteler;

  /// No description provided for @codexOrijinal.
  ///
  /// In en, this message translates to:
  /// **'CODEX ORIGINAL'**
  String get codexOrijinal;

  /// No description provided for @ingiltere.
  ///
  /// In en, this message translates to:
  /// **'england'**
  String get ingiltere;

  /// No description provided for @dogrulanmisYazarRozetiAlarak.
  ///
  /// In en, this message translates to:
  /// **'Increase your credibility by getting a verified author badge.'**
  String get dogrulanmisYazarRozetiAlarak;

  /// No description provided for @gunlukOkuma.
  ///
  /// In en, this message translates to:
  /// **'Daily Reading'**
  String get gunlukOkuma;

  /// No description provided for @kullanicilariUygulamayaCekmekIcin.
  ///
  /// In en, this message translates to:
  /// **'Send engaging notifications with emojis to attract users to the app.'**
  String get kullanicilariUygulamayaCekmekIcin;

  /// No description provided for @bolumSonunaOkuyucularinOy.
  ///
  /// In en, this message translates to:
  /// **'Add a poll at the end of the section where readers can vote.'**
  String get bolumSonunaOkuyucularinOy;

  /// No description provided for @metinCikarmaHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Text extraction error: {e}'**
  String metinCikarmaHatasiE(Object e);

  /// No description provided for @cikisHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Output error: {e}'**
  String cikisHatasiE(Object e);

  /// No description provided for @yasDagilimi.
  ///
  /// In en, this message translates to:
  /// **'🎂 AGE DISTRIBUTION'**
  String get yasDagilimi;

  /// No description provided for @gelirOnerisiDonusumOraniniz.
  ///
  /// In en, this message translates to:
  /// **'Income Tip: Your conversion rate is at {conversionRate}.toStringAsFixed(1)%! Coin cost per episode: 5'**
  String gelirOnerisiDonusumOraniniz(Object conversionRate);

  /// No description provided for @premiumStatusCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Premium status check failed: {e}'**
  String premiumStatusCheckFailed(Object e);

  /// No description provided for @cinsiyetDagilimi1.
  ///
  /// In en, this message translates to:
  /// **'👥 GENDER DISTRIBUTION'**
  String get cinsiyetDagilimi1;

  /// No description provided for @birKullanici1.
  ///
  /// In en, this message translates to:
  /// **'A User'**
  String get birKullanici1;

  /// No description provided for @henuzBirMesajlasmaGecmisi.
  ///
  /// In en, this message translates to:
  /// **'There is no messaging history yet.'**
  String get henuzBirMesajlasmaGecmisi;

  /// No description provided for @fcmListenerHatasiE.
  ///
  /// In en, this message translates to:
  /// **'FCM listener error: {e}'**
  String fcmListenerHatasiE(Object e);

  /// No description provided for @normalBolumUcreti.
  ///
  /// In en, this message translates to:
  /// **'Normal Section Fee'**
  String get normalBolumUcreti;

  /// No description provided for @hikayeAciklamasiHenuzEklenmemis.
  ///
  /// In en, this message translates to:
  /// **'Story description has not been added yet.'**
  String get hikayeAciklamasiHenuzEklenmemis;

  /// No description provided for @sesNetlestirme.
  ///
  /// In en, this message translates to:
  /// **'Voice Clarification'**
  String get sesNetlestirme;

  /// No description provided for @kapakResmiSecmeHatasi.
  ///
  /// In en, this message translates to:
  /// **'Cover image selection error: {e}'**
  String kapakResmiSecmeHatasi(Object e);

  /// No description provided for @selectedcollectionslengthKoleksiyonaEkle.
  ///
  /// In en, this message translates to:
  /// **'{selectedCollections}.length Add to Collection'**
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections);

  /// No description provided for @widgetgiftnameGonderildi.
  ///
  /// In en, this message translates to:
  /// **'{widget}.gift.name Sent!'**
  String widgetgiftnameGonderildi(Object widget);

  /// No description provided for @seviyeAtladin.
  ///
  /// In en, this message translates to:
  /// **'YOU LEVELED UP! 🎉'**
  String get seviyeAtladin;

  /// No description provided for @birGruptaHangiRolu.
  ///
  /// In en, this message translates to:
  /// **'What role do you play in a group?'**
  String get birGruptaHangiRolu;

  /// No description provided for @finansMagaza.
  ///
  /// In en, this message translates to:
  /// **'FINANCE & STORE'**
  String get finansMagaza;

  /// No description provided for @sagUstMenudekiCekmece1.
  ///
  /// In en, this message translates to:
  /// **'You can switch between Night Mode and Day Mode using the theme toggle switch from the drawer menu in the top right menu.'**
  String get sagUstMenudekiCekmece1;

  /// No description provided for @enCokTakipciliYazarlar.
  ///
  /// In en, this message translates to:
  /// **'MOST FOLLOWED AUTHORS'**
  String get enCokTakipciliYazarlar;

  /// No description provided for @applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel.
  ///
  /// In en, this message translates to:
  /// **'{AppLocalizations}.of(context)!.paragraph {paragraphIndex}! + 1 - {AppLocalizations}.of(context)!.voiceNotesLabel'**
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex);

  /// No description provided for @bolumunuHediyeEtti.
  ///
  /// In en, this message translates to:
  /// **'He gifted his part!'**
  String get bolumunuHediyeEtti;

  /// No description provided for @firtinaHerSeyiYok.
  ///
  /// In en, this message translates to:
  /// **'The storm destroyed everything. You are now the new ruler of this island...'**
  String get firtinaHerSeyiYok;

  /// No description provided for @buHarikaInteraktifHikayeyi.
  ///
  /// In en, this message translates to:
  /// **'Read this great interactive story in the Codex app: {storyTitle}'**
  String buHarikaInteraktifHikayeyi(Object storyTitle);

  /// No description provided for @akisKayip.
  ///
  /// In en, this message translates to:
  /// **'Flow & Loss'**
  String get akisKayip;

  /// No description provided for @trendGetirmeHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Trend Fetch Error: {e}'**
  String trendGetirmeHatasiE(Object e);

  /// No description provided for @henuzBirBiyografiEklenmemis.
  ///
  /// In en, this message translates to:
  /// **'No biography has been added yet.'**
  String get henuzBirBiyografiEklenmemis;

  /// No description provided for @coinprice.
  ///
  /// In en, this message translates to:
  /// **'coinPrice'**
  String get coinprice;

  /// No description provided for @sonYildizGemisi.
  ///
  /// In en, this message translates to:
  /// **'The Last Starship'**
  String get sonYildizGemisi;

  /// No description provided for @iyiBirBaslikVe.
  ///
  /// In en, this message translates to:
  /// **'A good title and summary attracts your reader 60% more. Write short and engaging.'**
  String get iyiBirBaslikVe;

  /// No description provided for @profileimg.
  ///
  /// In en, this message translates to:
  /// **'profileImg'**
  String get profileimg;

  /// No description provided for @ozgurluk.
  ///
  /// In en, this message translates to:
  /// **'freedom'**
  String get ozgurluk;

  /// No description provided for @cikarsanizKaydinizSilinecekEmin.
  ///
  /// In en, this message translates to:
  /// **'If you leave, your registration will be deleted. Are you sure?'**
  String get cikarsanizKaydinizSilinecekEmin;

  /// No description provided for @profilinizdeVeYorumlarinizdaOzel.
  ///
  /// In en, this message translates to:
  /// **'Special premium badge appears on your profile and comments.'**
  String get profilinizdeVeYorumlarinizdaOzel;

  /// No description provided for @isvicre.
  ///
  /// In en, this message translates to:
  /// **'Switzerland'**
  String get isvicre;

  /// No description provided for @bolumDocid.
  ///
  /// In en, this message translates to:
  /// **'Section {doc}.id'**
  String bolumDocid(Object doc);

  /// No description provided for @enCokYorumlananlar.
  ///
  /// In en, this message translates to:
  /// **'MOST COMMENTED'**
  String get enCokYorumlananlar;

  /// No description provided for @kizilGezegendeYasaminIlk.
  ///
  /// In en, this message translates to:
  /// **'The first steps of life on the red planet.'**
  String get kizilGezegendeYasaminIlk;

  /// No description provided for @azaz09cgiosucgiosu.
  ///
  /// In en, this message translates to:
  /// **'#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+'**
  String get azaz09cgiosucgiosu;

  /// No description provided for @chatOlusturmaHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Chat creation error: {e}'**
  String chatOlusturmaHatasiE(Object e);

  /// No description provided for @buBolgeHakkindaHenuz.
  ///
  /// In en, this message translates to:
  /// **'There is no detailed chronicle or explanation about this region yet.'**
  String get buBolgeHakkindaHenuz;

  /// No description provided for @yukle.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get yukle;

  /// No description provided for @efsaneOlarakHatirlananBir.
  ///
  /// In en, this message translates to:
  /// **'With a hero remembered as a legend'**
  String get efsaneOlarakHatirlananBir;

  /// No description provided for @hataOlustu1.
  ///
  /// In en, this message translates to:
  /// **'Error occurred:'**
  String get hataOlustu1;

  /// No description provided for @sifirdanBaslayabilirVeyaHazir.
  ///
  /// In en, this message translates to:
  /// **'You can start from scratch or set up your story in seconds using our ready-made template.'**
  String get sifirdanBaslayabilirVeyaHazir;

  /// No description provided for @girisYapKayitOl.
  ///
  /// In en, this message translates to:
  /// **'Login / Sign Up'**
  String get girisYapKayitOl;

  /// No description provided for @onPlandaMesajAlindi.
  ///
  /// In en, this message translates to:
  /// **'Message received in foreground: {message}.notification?.title'**
  String onPlandaMesajAlindi(Object message);

  /// No description provided for @odayiYenidenAdlandir.
  ///
  /// In en, this message translates to:
  /// **'Rename Room'**
  String get odayiYenidenAdlandir;

  /// No description provided for @onemliBilgilendirme.
  ///
  /// In en, this message translates to:
  /// **'⚠️ IMPORTANT INFORMATION'**
  String get onemliBilgilendirme;

  /// No description provided for @isimsizDugum.
  ///
  /// In en, this message translates to:
  /// **'Untitled Node'**
  String get isimsizDugum;

  /// No description provided for @diffindays30AyOnce.
  ///
  /// In en, this message translates to:
  /// **'{diff}.inDays ~/ 30 months ago'**
  String diffindays30AyOnce(Object diff);

  /// No description provided for @hesapSifreniziGuvenliBir.
  ///
  /// In en, this message translates to:
  /// **'Update your account password securely.'**
  String get hesapSifreniziGuvenliBir;

  /// No description provided for @henuzOkumaGecmisinizYoknbir.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any reading history yet.\\nStart reading a story!'**
  String get henuzOkumaGecmisinizYoknbir;

  /// No description provided for @bolumI11.
  ///
  /// In en, this message translates to:
  /// **'Section {i} + 1'**
  String bolumI11(Object i);

  /// No description provided for @riskliTerkNoktasi.
  ///
  /// In en, this message translates to:
  /// **'RISKY ABANDONMENT POINT'**
  String get riskliTerkNoktasi;

  /// No description provided for @gizliGucSessizceHallederim.
  ///
  /// In en, this message translates to:
  /// **'Hidden power - I handle it quietly'**
  String get gizliGucSessizceHallederim;

  /// No description provided for @gozleriniActigindaKendiniTanimadigin.
  ///
  /// In en, this message translates to:
  /// **'When you opened your eyes, you found yourself on an unfamiliar island. There are two paths before you...'**
  String get gozleriniActigindaKendiniTanimadigin;

  /// No description provided for @hosGeldinUsername.
  ///
  /// In en, this message translates to:
  /// **'Welcome, {userName}'**
  String hosGeldinUsername(String userName);

  /// No description provided for @googleGirisHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Google Login Error: {e}'**
  String googleGirisHatasiE(Object e);

  /// No description provided for @cikVeSil.
  ///
  /// In en, this message translates to:
  /// **'Quit and Delete'**
  String get cikVeSil;

  /// No description provided for @codexIkiAnaHikaye.
  ///
  /// In en, this message translates to:
  /// **'Codex offers two main story formats:\\n\\n• Normal Story: Writing chapters in traditional book style.\\n• Chat Story: Storytelling in messaging format (WhatsApp-style dialogue).\\n\\nYou can add, edit and publish chapters in both formats.'**
  String get codexIkiAnaHikaye;

  /// No description provided for @codexPremiumMonthlySubscription.
  ///
  /// In en, this message translates to:
  /// **'Codex Premium monthly subscription provides:\\n\\n• Ad-free experience\\n• 45 Codex Coins every month\\n• Exclusive premium badge on your profile and comments\\n\\nSubscription is managed through Google Play.'**
  String get codexPremiumMonthlySubscription;

  /// No description provided for @twitterXKullaniciAdi.
  ///
  /// In en, this message translates to:
  /// **'Twitter/X Username'**
  String get twitterXKullaniciAdi;

  /// No description provided for @bolumSayisi.
  ///
  /// In en, this message translates to:
  /// **'Number of Episodes'**
  String get bolumSayisi;

  /// No description provided for @kitaplikta.
  ///
  /// In en, this message translates to:
  /// **'in the library'**
  String get kitaplikta;

  /// No description provided for @okurunYapabilecegi2Farkli.
  ///
  /// In en, this message translates to:
  /// **'List 2 different decisions the reader can make.'**
  String get okurunYapabilecegi2Farkli;

  /// No description provided for @yazarOnaylariMaviTik.
  ///
  /// In en, this message translates to:
  /// **'Author Approval (Blue Tick)'**
  String get yazarOnaylariMaviTik;

  /// No description provided for @yayinlananHikaye.
  ///
  /// In en, this message translates to:
  /// **'PUBLISHED STORY'**
  String get yayinlananHikaye;

  /// No description provided for @uygulamayiAcanKullanicilaraOzel.
  ///
  /// In en, this message translates to:
  /// **'Click above to show a special announcement to users who open the application.'**
  String get uygulamayiAcanKullanicilaraOzel;

  /// No description provided for @yayinlaniyor.
  ///
  /// In en, this message translates to:
  /// **'Publishing...'**
  String get yayinlaniyor;

  /// No description provided for @priceCoinay.
  ///
  /// In en, this message translates to:
  /// **'{price} Coin/month'**
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price);

  /// No description provided for @farkliHesaplaGirisYap.
  ///
  /// In en, this message translates to:
  /// **'Log In/Log Out With Different Account'**
  String get farkliHesaplaGirisYap;

  /// No description provided for @buMesajPlatformdakiIstisnasiz.
  ///
  /// In en, this message translates to:
  /// **'This message will be sent to all users on the platform without exception. Please use carefully.'**
  String get buMesajPlatformdakiIstisnasiz;

  /// No description provided for @zamanDaraliyorGercegiBulabilecek.
  ///
  /// In en, this message translates to:
  /// **'Time is running out. Will we find the truth?'**
  String get zamanDaraliyorGercegiBulabilecek;

  /// No description provided for @yazarStudyosu1.
  ///
  /// In en, this message translates to:
  /// **'WRITER STUDIO'**
  String get yazarStudyosu1;

  /// No description provided for @secki.
  ///
  /// In en, this message translates to:
  /// **'SELECTION'**
  String get secki;

  /// No description provided for @danismanPlanYaparim.
  ///
  /// In en, this message translates to:
  /// **'Consultant — I make plans'**
  String get danismanPlanYaparim;

  /// No description provided for @evreninSonKiyisindaDurdugumda1.
  ///
  /// In en, this message translates to:
  /// **'When I stood on the last edge of the universe, there was nothing left to look back on. Just a whisper and a shining memory.'**
  String get evreninSonKiyisindaDurdugumda1;

  /// No description provided for @sesliNotYuklemeHatasi.
  ///
  /// In en, this message translates to:
  /// **'Voice memo upload error: {e}'**
  String sesliNotYuklemeHatasi(Object e);

  /// No description provided for @herTurluSoruVe.
  ///
  /// In en, this message translates to:
  /// **'For any questions and suggestions'**
  String get herTurluSoruVe;

  /// No description provided for @sessizOdadakiOkurlarlaSenkronize.
  ///
  /// In en, this message translates to:
  /// **'Light rain & lofi rhythm in sync with readers in quiet room'**
  String get sessizOdadakiOkurlarlaSenkronize;

  /// No description provided for @profilCodex1.
  ///
  /// In en, this message translates to:
  /// **' - Profile - Codex'**
  String get profilCodex1;

  /// No description provided for @muzikCalmaHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Music playback error: {e}'**
  String muzikCalmaHatasiE(Object e);

  /// No description provided for @tapTheCommentIcon.
  ///
  /// In en, this message translates to:
  /// **'Tap the comment icon at the bottom of the reading screen to write a comment about the chapter. You can also select a paragraph to leave an inline comment directly on that specific section.'**
  String get tapTheCommentIcon;

  /// No description provided for @dunDateformathmformatdate.
  ///
  /// In en, this message translates to:
  /// **'Yesterday {DateFormat}.Hm().format(date)'**
  String dunDateformathmformatdate(Object DateFormat);

  /// No description provided for @gozDinlendirmeMaviIsik.
  ///
  /// In en, this message translates to:
  /// **'👁 Eye Rest (Blue Light Filter)'**
  String get gozDinlendirmeMaviIsik;

  /// No description provided for @podcastTarzi.
  ///
  /// In en, this message translates to:
  /// **'podcast style'**
  String get podcastTarzi;

  /// No description provided for @tumHikayeler.
  ///
  /// In en, this message translates to:
  /// **'All Stories'**
  String get tumHikayeler;

  /// No description provided for @baslangic.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get baslangic;

  /// No description provided for @kararAnketiEkle.
  ///
  /// In en, this message translates to:
  /// **'Add Decision Survey'**
  String get kararAnketiEkle;

  /// No description provided for @buttonInTheBottom.
  ///
  /// In en, this message translates to:
  /// **'button in the bottom menu to create a new story. Add a title, cover image, category, tags, and character info. Then choose between'**
  String get buttonInTheBottom;

  /// No description provided for @dileGoreBildirimGonder.
  ///
  /// In en, this message translates to:
  /// **'SEND NOTIFICATION BY LANGUAGE'**
  String get dileGoreBildirimGonder;

  /// No description provided for @anaSayfadaVeyaKesfet.
  ///
  /// In en, this message translates to:
  /// **'Click a story on the home page or in the Explore section. On the story detail page'**
  String get anaSayfadaVeyaKesfet;

  /// No description provided for @oGeceSokakLambalari2.
  ///
  /// In en, this message translates to:
  /// **'The street lights never went out that night. But the darkness was sharper than ever...'**
  String get oGeceSokakLambalari2;

  /// No description provided for @interaktif.
  ///
  /// In en, this message translates to:
  /// **'interactive'**
  String get interaktif;

  /// No description provided for @codexYazari.
  ///
  /// In en, this message translates to:
  /// **'Codex Author'**
  String get codexYazari;

  /// No description provided for @matchserviceSwipesOkumaHatasi.
  ///
  /// In en, this message translates to:
  /// **'MatchService: Error reading Swipes (Check Rules): {e}'**
  String matchserviceSwipesOkumaHatasi(Object e);

  /// No description provided for @buYazaraAboneOlarak.
  ///
  /// In en, this message translates to:
  /// **'By subscribing to this author, you get access to exclusive episodes, behind-the-scenes content, and author community privileges.'**
  String get buYazaraAboneOlarak;

  /// No description provided for @diffinhourssOnce.
  ///
  /// In en, this message translates to:
  /// **'{diff}.inHourss ago'**
  String diffinhourssOnce(Object diff);

  /// No description provided for @comez.
  ///
  /// In en, this message translates to:
  /// **'novice'**
  String get comez;

  /// No description provided for @introduceTuCorreoPara.
  ///
  /// In en, this message translates to:
  /// **'Introduce tu correo para recibir un enlace de restablecimiento.'**
  String get introduceTuCorreoPara;

  /// No description provided for @dileGoreBildirim.
  ///
  /// In en, this message translates to:
  /// **'Notification by Language'**
  String get dileGoreBildirim;

  /// No description provided for @topluAlimdaBolumUcreti.
  ///
  /// In en, this message translates to:
  /// **'Section Fee for Bulk Purchase'**
  String get topluAlimdaBolumUcreti;

  /// No description provided for @fotograf.
  ///
  /// In en, this message translates to:
  /// **'photo'**
  String get fotograf;

  /// No description provided for @donusumOrani.
  ///
  /// In en, this message translates to:
  /// **'Conversion Rate'**
  String get donusumOrani;

  /// No description provided for @kategoriSecin.
  ///
  /// In en, this message translates to:
  /// **'Select category'**
  String get kategoriSecin;

  /// No description provided for @netGelirYazaraKalan.
  ///
  /// In en, this message translates to:
  /// **'Net Income (Remainder to Author)'**
  String get netGelirYazaraKalan;

  /// No description provided for @sesliAnlatimaSahipBolumlerde.
  ///
  /// In en, this message translates to:
  /// **'In chapters with audio narration, a premium audio player opens. It offers features such as karaoke-style text tracking, equalizer, bookmarking, speed control, sleep timer and downloads.'**
  String get sesliAnlatimaSahipBolumlerde;

  /// No description provided for @geceOkumalari.
  ///
  /// In en, this message translates to:
  /// **'Night Readings'**
  String get geceOkumalari;

  /// No description provided for @ahmetYilmaz.
  ///
  /// In en, this message translates to:
  /// **'Ahmet Yilmaz'**
  String get ahmetYilmaz;

  /// No description provided for @anExclusiveBadgeAppears.
  ///
  /// In en, this message translates to:
  /// **'An exclusive badge appears on your profile and comments.'**
  String get anExclusiveBadgeAppears;

  /// No description provided for @profileimageurl.
  ///
  /// In en, this message translates to:
  /// **'profileImageUrl'**
  String get profileimageurl;

  /// No description provided for @thisStoryIsFree.
  ///
  /// In en, this message translates to:
  /// **'This story is free. Change pricing options in settings to start earning coins.'**
  String get thisStoryIsFree;

  /// No description provided for @kullaniciDuzeltildi.
  ///
  /// In en, this message translates to:
  /// **'] user corrected.'**
  String get kullaniciDuzeltildi;

  /// No description provided for @buradaHerSeyGorundugunden.
  ///
  /// In en, this message translates to:
  /// **'Everything here is much different than it seems...'**
  String get buradaHerSeyGorundugunden;

  /// No description provided for @genelBakis.
  ///
  /// In en, this message translates to:
  /// **'OVERVIEW'**
  String get genelBakis;

  /// No description provided for @countKisi.
  ///
  /// In en, this message translates to:
  /// **'{count} people'**
  String countKisi(int count);

  /// No description provided for @hataE1.
  ///
  /// In en, this message translates to:
  /// **'Error: {e}'**
  String hataE1(Object e);

  /// No description provided for @secenekB.
  ///
  /// In en, this message translates to:
  /// **'Option B'**
  String get secenekB;

  /// No description provided for @sdedidiyesordubagirdifisildadisoyledisw.
  ///
  /// In en, this message translates to:
  /// **'»]\\s*(?:said|he asked|shouted|whispered|said)\\s+(\\w+)'**
  String get sdedidiyesordubagirdifisildadisoyledisw;

  /// No description provided for @codexCoin1.
  ///
  /// In en, this message translates to:
  /// **'] CODEX COIN'**
  String get codexCoin1;

  /// No description provided for @codexCoinsAreThe.
  ///
  /// In en, this message translates to:
  /// **'Codex Coins are the in-app virtual currency. You can earn them by:\\n\\n• Daily login\\n• Reading stories\\n• Leaving\\n• Earning achievement badges\\n• Ranking high on the Leaderboard\\n\\nYou can also purchase coins from the Coin Store via Google Play.'**
  String get codexCoinsAreThe;

  /// No description provided for @yonetDuzenle.
  ///
  /// In en, this message translates to:
  /// **'Manage & Edit'**
  String get yonetDuzenle;

  /// No description provided for @sonSoruSeninHikyen.
  ///
  /// In en, this message translates to:
  /// **'Last question: How should your story end?'**
  String get sonSoruSeninHikyen;

  /// No description provided for @butonunaBasarakOkumayaBaslayabilirsiniz.
  ///
  /// In en, this message translates to:
  /// **'You can start reading by pressing the button. You can change the text size, font, line spacing and reading theme (Light, Dark, Sepia, Paper) on the reading screen.'**
  String get butonunaBasarakOkumayaBaslayabilirsiniz;

  /// No description provided for @tamamlandi1.
  ///
  /// In en, this message translates to:
  /// **'completed'**
  String get tamamlandi1;

  /// No description provided for @takipciler.
  ///
  /// In en, this message translates to:
  /// **'followers'**
  String get takipciler;

  /// No description provided for @dugum.
  ///
  /// In en, this message translates to:
  /// **'Node'**
  String get dugum;

  /// No description provided for @kendiHikayeniYazmakToplulukla.
  ///
  /// In en, this message translates to:
  /// **'Join us to write your own story, discuss with the community and more.'**
  String get kendiHikayeniYazmakToplulukla;

  /// No description provided for @premiumEserinizBulunmuyor.
  ///
  /// In en, this message translates to:
  /// **'You Don\'t Have a Premium Work'**
  String get premiumEserinizBulunmuyor;

  /// No description provided for @huzun.
  ///
  /// In en, this message translates to:
  /// **'#sadness'**
  String get huzun;

  /// No description provided for @buyukSavaslarVeZaferler.
  ///
  /// In en, this message translates to:
  /// **'Great battles and victories'**
  String get buyukSavaslarVeZaferler;

  /// No description provided for @diagnosticProfilecheckwrapperReturningCompleteprofilescreen.
  ///
  /// In en, this message translates to:
  /// **'🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Returning CompleteProfileScreen'**
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen;

  /// No description provided for @takipEt.
  ///
  /// In en, this message translates to:
  /// **'FOLLOW'**
  String get takipEt;

  /// No description provided for @noPremiumStoriesYet.
  ///
  /// In en, this message translates to:
  /// **'No Premium Stories Yet'**
  String get noPremiumStoriesYet;

  /// No description provided for @turkceTr.
  ///
  /// In en, this message translates to:
  /// **'Turkish (TR)'**
  String get turkceTr;

  /// No description provided for @islemler.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get islemler;

  /// No description provided for @dengeliOkuma.
  ///
  /// In en, this message translates to:
  /// **'BALANCED READING'**
  String get dengeliOkuma;

  /// No description provided for @gecmisinGolgeleriPesimiziBirakmiyor.
  ///
  /// In en, this message translates to:
  /// **'The shadows of the past follow us...'**
  String get gecmisinGolgeleriPesimiziBirakmiyor;

  /// No description provided for @ortKalmaSuresi.
  ///
  /// In en, this message translates to:
  /// **'Avg. Length of Stay'**
  String get ortKalmaSuresi;

  /// No description provided for @kufur1.
  ///
  /// In en, this message translates to:
  /// **'swearing1'**
  String get kufur1;

  /// No description provided for @bolumOptiontext.
  ///
  /// In en, this message translates to:
  /// **'Section: {optionText}'**
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto);

  /// No description provided for @buYazariDestekleyerekDaha.
  ///
  /// In en, this message translates to:
  /// **'Help this author produce better stories and create new worlds by supporting him! 🌟'**
  String get buYazariDestekleyerekDaha;

  /// No description provided for @iniziYayinlanmisBirHikayenizle.
  ///
  /// In en, this message translates to:
  /// **'Link yours to a published story of yours.'**
  String get iniziYayinlanmisBirHikayenizle;

  /// No description provided for @aktifKullanicilarGorecek.
  ///
  /// In en, this message translates to:
  /// **'Active (Users will see)'**
  String get aktifKullanicilarGorecek;

  /// No description provided for @activereadersOkurBuBolumde.
  ///
  /// In en, this message translates to:
  /// **'{activeReaders} reads in this section'**
  String activereadersOkurBuBolumde(Object activeReaders);

  /// No description provided for @queryKesfetCodex.
  ///
  /// In en, this message translates to:
  /// **'{query} - Discover - Codex'**
  String queryKesfetCodex(Object query);

  /// No description provided for @butonunaTiklayin.
  ///
  /// In en, this message translates to:
  /// **'Click the button.'**
  String get butonunaTiklayin;

  /// No description provided for @sanaAnlatmamGerekenBuyuk.
  ///
  /// In en, this message translates to:
  /// **'I have a big secret to tell you... 🤫'**
  String get sanaAnlatmamGerekenBuyuk;

  /// No description provided for @suAndaSeninleBirlikte.
  ///
  /// In en, this message translates to:
  /// **'{widget}.readerCount people are currently reading this story with you'**
  String suAndaSeninleBirlikte(Object widget);

  /// No description provided for @titleTartismalarCodex.
  ///
  /// In en, this message translates to:
  /// **'{title} - Discussions - Codex'**
  String titleTartismalarCodex(Object title);

  /// No description provided for @channelNameOnProfile.
  ///
  /// In en, this message translates to:
  /// **'Channel Name on Profile'**
  String get channelNameOnProfile;

  /// No description provided for @initialMessageHatasiE.
  ///
  /// In en, this message translates to:
  /// **'Initial message error: {e}'**
  String initialMessageHatasiE(Object e);

  /// No description provided for @gununAktifOkumaSaatleri.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE READING HOURS OF THE DAY'**
  String get gununAktifOkumaSaatleri;

  /// No description provided for @profilimCodex.
  ///
  /// In en, this message translates to:
  /// **'My Profile - Codex'**
  String get profilimCodex;

  /// No description provided for @secenegineTiklayarakOkudugunuzTum.
  ///
  /// In en, this message translates to:
  /// **'By clicking , you can see all the stories you have read, the last episode you left off and your reading time.'**
  String get secenegineTiklayarakOkudugunuzTum;

  /// No description provided for @diagnosticProfilecheckwrapperReturningMainscreen.
  ///
  /// In en, this message translates to:
  /// **'🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Returning MainScreen!'**
  String get diagnosticProfilecheckwrapperReturningMainscreen;

  /// No description provided for @bunuOkuyanlarSunuDa.
  ///
  /// In en, this message translates to:
  /// **'People Who Read This Also Read This'**
  String get bunuOkuyanlarSunuDa;

  /// No description provided for @kullanicilarUygulamayiVeyaWeb.
  ///
  /// In en, this message translates to:
  /// **'Manage the announcements that appear when users open the application or website, their duration and view/click rates here.'**
  String get kullanicilarUygulamayiVeyaWeb;

  /// No description provided for @banaGercektenGuveniyorMusun.
  ///
  /// In en, this message translates to:
  /// **'Do you really trust me?'**
  String get banaGercektenGuveniyorMusun;

  /// No description provided for @yazaski.
  ///
  /// In en, this message translates to:
  /// **'SummerLove'**
  String get yazaski;

  /// No description provided for @kagit1.
  ///
  /// In en, this message translates to:
  /// **'paper'**
  String get kagit1;

  /// No description provided for @chaptersWithAudioNarration.
  ///
  /// In en, this message translates to:
  /// **'Chapters with audio narration open a premium audio player featuring karaoke-style text tracking, an equalizer, bookmarking, speed control, sleep timer, and download options.'**
  String get chaptersWithAudioNarration;

  /// No description provided for @isimsizEser.
  ///
  /// In en, this message translates to:
  /// **'Untitled Work'**
  String get isimsizEser;

  /// No description provided for @henuzHikayeBulunamadi.
  ///
  /// In en, this message translates to:
  /// **'No stories found yet'**
  String get henuzHikayeBulunamadi;

  /// No description provided for @categoryKesfetCodex.
  ///
  /// In en, this message translates to:
  /// **'{category} - Explore - Codex'**
  String categoryKesfetCodex(Object categoria, Object category);

  /// No description provided for @gozleriniKapattigindaDuydugunSes.
  ///
  /// In en, this message translates to:
  /// **'The sound you hear when you close your eyes is actually the silent scream of the past.'**
  String get gozleriniKapattigindaDuydugunSes;

  /// No description provided for @kullaniciYok.
  ///
  /// In en, this message translates to:
  /// **'No users!'**
  String get kullaniciYok;

  /// No description provided for @str1824Yas.
  ///
  /// In en, this message translates to:
  /// **'18 - 24 Years'**
  String get str1824Yas;

  /// No description provided for @yorumOrani.
  ///
  /// In en, this message translates to:
  /// **'Comment Rate'**
  String get yorumOrani;

  /// No description provided for @isimsizKitap.
  ///
  /// In en, this message translates to:
  /// **'Untitled Book'**
  String get isimsizKitap;

  /// No description provided for @muzikJustaudioIleBaslatildi.
  ///
  /// In en, this message translates to:
  /// **'Music started with just_audio.'**
  String get muzikJustaudioIleBaslatildi;

  /// No description provided for @terkNoktasi.
  ///
  /// In en, this message translates to:
  /// **'🔴 Abandonment Point'**
  String get terkNoktasi;

  /// No description provided for @italya.
  ///
  /// In en, this message translates to:
  /// **'Italy'**
  String get italya;

  /// No description provided for @calculatedpriceperchapterwithdiscountCoins.
  ///
  /// In en, this message translates to:
  /// **'~{calculatedPricePerChapterWithDiscount} Coins'**
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount);

  /// No description provided for @sistemYapilandirma.
  ///
  /// In en, this message translates to:
  /// **'SYSTEM & CONFIGURATION'**
  String get sistemYapilandirma;

  /// No description provided for @diffinminutesDkOnce.
  ///
  /// In en, this message translates to:
  /// **'{diff}.inMinutes minutes ago'**
  String diffinminutesDkOnce(Object diff);

  /// No description provided for @bosZamanlarindaNeYaparsin.
  ///
  /// In en, this message translates to:
  /// **'What do you do in your spare time?'**
  String get bosZamanlarindaNeYaparsin;

  /// No description provided for @ara.
  ///
  /// In en, this message translates to:
  /// **'Search...'**
  String get ara;

  /// No description provided for @diffinhoursSaatOnce.
  ///
  /// In en, this message translates to:
  /// **'{diff}.inHours hours ago'**
  String diffinhoursSaatOnce(Object diff);

  /// No description provided for @netearnedCoins.
  ///
  /// In en, this message translates to:
  /// **'{netEarned} Coins'**
  String netearnedCoins(Object netEarned, Object netMoedas);

  /// No description provided for @acilisPopupDuyurulari.
  ///
  /// In en, this message translates to:
  /// **'Opening Pop-up Announcements'**
  String get acilisPopupDuyurulari;

  /// No description provided for @zorBirKararVermek.
  ///
  /// In en, this message translates to:
  /// **'You have to make a difficult decision. Whatever you do?'**
  String get zorBirKararVermek;

  /// No description provided for @paylastiginBirSeyiBegendi1.
  ///
  /// In en, this message translates to:
  /// **'] liked something you shared.'**
  String get paylastiginBirSeyiBegendi1;

  /// No description provided for @profilepicurl.
  ///
  /// In en, this message translates to:
  /// **'profilePicUrl'**
  String get profilepicurl;

  /// No description provided for @satodakiGizliKapiyiAcsin.
  ///
  /// In en, this message translates to:
  /// **'Let him open the secret door in the castle'**
  String get satodakiGizliKapiyiAcsin;

  /// No description provided for @sistemMesaji.
  ///
  /// In en, this message translates to:
  /// **'System Message'**
  String get sistemMesaji;

  /// No description provided for @codex.
  ///
  /// In en, this message translates to:
  /// **'Codex ✨'**
  String get codex;

  /// No description provided for @hedefDil.
  ///
  /// In en, this message translates to:
  /// **'Target Language'**
  String get hedefDil;

  /// No description provided for @ozet.
  ///
  /// In en, this message translates to:
  /// **'SUMMARY'**
  String get ozet;

  /// No description provided for @satislar.
  ///
  /// In en, this message translates to:
  /// **'SALES'**
  String get satislar;

  /// No description provided for @odemeler.
  ///
  /// In en, this message translates to:
  /// **'PAYMENTS'**
  String get odemeler;

  /// No description provided for @magaza.
  ///
  /// In en, this message translates to:
  /// **'STORE'**
  String get magaza;

  /// No description provided for @belirtmekIstemiyorum.
  ///
  /// In en, this message translates to:
  /// **'Prefer Not to Say'**
  String get belirtmekIstemiyorum;

  /// No description provided for @sohbetEt.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get sohbetEt;

  /// No description provided for @begeni.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get begeni;

  /// No description provided for @yeniYanit.
  ///
  /// In en, this message translates to:
  /// **'New Reply'**
  String get yeniYanit;

  /// No description provided for @konumIzniReddedildi.
  ///
  /// In en, this message translates to:
  /// **'Location permission denied'**
  String get konumIzniReddedildi;

  /// No description provided for @harikaBirHikayeYaz.
  ///
  /// In en, this message translates to:
  /// **'Write a Great Story!'**
  String get harikaBirHikayeYaz;

  /// No description provided for @paylas.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get paylas;

  /// No description provided for @yolunSonuBelirsiz.
  ///
  /// In en, this message translates to:
  /// **'The end of the path is uncertain...'**
  String get yolunSonuBelirsiz;

  /// No description provided for @paraKazanmaSatinAlmaVeSorumluluklar.
  ///
  /// In en, this message translates to:
  /// **'Earning, purchasing and responsibilities'**
  String get paraKazanmaSatinAlmaVeSorumluluklar;

  /// No description provided for @codexWrapped1.
  ///
  /// In en, this message translates to:
  /// **'Codex Wrapped'**
  String get codexWrapped1;

  /// No description provided for @memberAddedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Member added successfully!'**
  String get memberAddedSuccessfully;

  /// No description provided for @addMember.
  ///
  /// In en, this message translates to:
  /// **'Add Member'**
  String get addMember;

  /// No description provided for @searchByUsername.
  ///
  /// In en, this message translates to:
  /// **'Search by username...'**
  String get searchByUsername;

  /// No description provided for @shareChannel.
  ///
  /// In en, this message translates to:
  /// **'Share Channel'**
  String get shareChannel;

  /// No description provided for @addMembers1.
  ///
  /// In en, this message translates to:
  /// **'Add Members'**
  String get addMembers1;

  /// No description provided for @editChannel1.
  ///
  /// In en, this message translates to:
  /// **'Edit Channel'**
  String get editChannel1;

  /// No description provided for @deleteChannel.
  ///
  /// In en, this message translates to:
  /// **'Delete Channel'**
  String get deleteChannel;

  /// No description provided for @thisActionCannotBeUndone.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone'**
  String get thisActionCannotBeUndone;

  /// No description provided for @deleteChannel1.
  ///
  /// In en, this message translates to:
  /// **'Delete Channel?'**
  String get deleteChannel1;

  /// No description provided for @leaveChannel.
  ///
  /// In en, this message translates to:
  /// **'Leave Channel'**
  String get leaveChannel;

  /// No description provided for @youWillNoLongerReceiveMessages.
  ///
  /// In en, this message translates to:
  /// **'You will no longer receive messages'**
  String get youWillNoLongerReceiveMessages;

  /// No description provided for @leaveChannel1.
  ///
  /// In en, this message translates to:
  /// **'Leave Channel?'**
  String get leaveChannel1;

  /// No description provided for @inviteOthersToJoin.
  ///
  /// In en, this message translates to:
  /// **'Invite others to join'**
  String get inviteOthersToJoin;

  /// No description provided for @channelId.
  ///
  /// In en, this message translates to:
  /// **'Channel ID'**
  String get channelId;

  /// No description provided for @channelIdCopiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Channel ID copied to clipboard'**
  String get channelIdCopiedToClipboard;

  /// No description provided for @channelOwner.
  ///
  /// In en, this message translates to:
  /// **'CHANNEL OWNER'**
  String get channelOwner;

  /// No description provided for @roomManagement.
  ///
  /// In en, this message translates to:
  /// **'ROOM MANAGEMENT'**
  String get roomManagement;

  /// No description provided for @changePassword1.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword1;

  /// No description provided for @detayPaneli.
  ///
  /// In en, this message translates to:
  /// **'Detail Panel'**
  String get detayPaneli;

  /// No description provided for @dilLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get dilLanguage;

  /// No description provided for @hedefDil1.
  ///
  /// In en, this message translates to:
  /// **'Hedef Dil:'**
  String get hedefDil1;

  /// No description provided for @sistemiOnar.
  ///
  /// In en, this message translates to:
  /// **'Repair System'**
  String get sistemiOnar;

  /// No description provided for @okuyucularinDikkatiniCekecekVurucuBirCumle.
  ///
  /// In en, this message translates to:
  /// **'Write a striking sentence or quote to attract readers.'**
  String get okuyucularinDikkatiniCekecekVurucuBirCumle;

  /// No description provided for @kisaBirAltNotVeyaBaglam.
  ///
  /// In en, this message translates to:
  /// **'You can add a short subtitle or context.'**
  String get kisaBirAltNotVeyaBaglam;

  /// No description provided for @ozelBirArkaPlanFotografiYukleyin.
  ///
  /// In en, this message translates to:
  /// **'Upload a custom background photo or customize color gradients.'**
  String get ozelBirArkaPlanFotografiYukleyin;

  /// No description provided for @hikayenizeCarpiciBirIsimVerin.
  ///
  /// In en, this message translates to:
  /// **'Give your story a striking name'**
  String get hikayenizeCarpiciBirIsimVerin;

  /// No description provided for @buHikayeninTelifHaklariBanaAittir.
  ///
  /// In en, this message translates to:
  /// **'I own the copyright of this story.'**
  String get buHikayeninTelifHaklariBanaAittir;

  /// No description provided for @buHikayeYetiskinIcerikBarindirir.
  ///
  /// In en, this message translates to:
  /// **'This story contains adult content.'**
  String get buHikayeYetiskinIcerikBarindirir;

  /// No description provided for @codexOriginals1.
  ///
  /// In en, this message translates to:
  /// **'Codex Originals'**
  String get codexOriginals1;

  /// No description provided for @toplulugunEnCokOkuduguVeKonustugu.
  ///
  /// In en, this message translates to:
  /// **'Most read and discussed stories by the community'**
  String get toplulugunEnCokOkuduguVeKonustugu;

  /// No description provided for @enCokOkunan10Hikaye.
  ///
  /// In en, this message translates to:
  /// **'Top 10 Most Read Stories'**
  String get enCokOkunan10Hikaye;

  /// No description provided for @buyuMaceraOkulVeSurukleyiciEvrenler.
  ///
  /// In en, this message translates to:
  /// **'Magic, adventure, school and immersive universes'**
  String get buyuMaceraOkulVeSurukleyiciEvrenler;

  /// No description provided for @yuksekPuanliKesfedilmeyiBekleyenGizliInciler.
  ///
  /// In en, this message translates to:
  /// **'High-rated, hidden gems waiting to be discovered'**
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler;

  /// No description provided for @hesapGuvenligiVeKullaniciTercihleriniziYonetin.
  ///
  /// In en, this message translates to:
  /// **'Manage your account security and user preferences.'**
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin;

  /// No description provided for @eserlerinizdenKazancEldeEdinYazarStatunuzu.
  ///
  /// In en, this message translates to:
  /// **'Earn from your works, upgrade your author status and join events.'**
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu;

  /// No description provided for @toplulukEtkinlikler.
  ///
  /// In en, this message translates to:
  /// **'Community & Events'**
  String get toplulukEtkinlikler;

  /// No description provided for @platformKurallariKullanimKosullariVeGizlilik.
  ///
  /// In en, this message translates to:
  /// **'Platform rules, terms of use and privacy policies.'**
  String get platformKurallariKullanimKosullariVeGizlilik;

  /// No description provided for @sistemYonetimiModerasyonFinansVeVitrin.
  ///
  /// In en, this message translates to:
  /// **'Access system management, moderation, finance and showcase tools.'**
  String get sistemYonetimiModerasyonFinansVeVitrin;

  /// No description provided for @kutuphane.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get kutuphane;

  /// No description provided for @romanVeyaOykuKurgusuOlusturun.
  ///
  /// In en, this message translates to:
  /// **'Create a novel or story fiction'**
  String get romanVeyaOykuKurgusuOlusturun;

  /// No description provided for @bolumHediyesi.
  ///
  /// In en, this message translates to:
  /// **'🎁 Bölüm Hediyesi!'**
  String get bolumHediyesi;

  /// No description provided for @buKanalUygulamaIciUyarilarIcindir.
  ///
  /// In en, this message translates to:
  /// **'This channel is for in-app alerts.'**
  String get buKanalUygulamaIciUyarilarIcindir;

  /// No description provided for @codexPremium1.
  ///
  /// In en, this message translates to:
  /// **'Codex Premium'**
  String get codexPremium1;

  /// No description provided for @kullanicilarinCihazDilineGoreEmojiliCicekli.
  ///
  /// In en, this message translates to:
  /// **'Sends emoji notifications based on device language.'**
  String get kullanicilarinCihazDilineGoreEmojiliCicekli;

  /// No description provided for @addPeopleToRoom.
  ///
  /// In en, this message translates to:
  /// **'Add People to Room'**
  String get addPeopleToRoom;

  /// No description provided for @searchMembers1.
  ///
  /// In en, this message translates to:
  /// **'Search members'**
  String get searchMembers1;

  /// No description provided for @noAccessibleMembersFound.
  ///
  /// In en, this message translates to:
  /// **'No accessible members found.'**
  String get noAccessibleMembersFound;

  /// No description provided for @roomName.
  ///
  /// In en, this message translates to:
  /// **'Room Name'**
  String get roomName;

  /// No description provided for @categoryName.
  ///
  /// In en, this message translates to:
  /// **'Category Name'**
  String get categoryName;

  /// No description provided for @voiceRoomFree.
  ///
  /// In en, this message translates to:
  /// **'Voice Room (Free)'**
  String get voiceRoomFree;

  /// No description provided for @imageUrlOptional.
  ///
  /// In en, this message translates to:
  /// **'Image URL (Optional)'**
  String get imageUrlOptional;

  /// No description provided for @perdePitch.
  ///
  /// In en, this message translates to:
  /// **'Pitch'**
  String get perdePitch;

  /// No description provided for @syncStats.
  ///
  /// In en, this message translates to:
  /// **'Sync Stats'**
  String get syncStats;

  /// No description provided for @shareToChannel.
  ///
  /// In en, this message translates to:
  /// **'Share to Channel'**
  String get shareToChannel;

  /// No description provided for @commentCountYorum.
  ///
  /// In en, this message translates to:
  /// **'{count} Comments'**
  String commentCountYorum(int count);

  /// No description provided for @storiesHikayeTakipci.
  ///
  /// In en, this message translates to:
  /// **'{stories} Stories • {followers} Followers'**
  String storiesHikayeTakipci(String stories, String followers);

  /// No description provided for @codexIleOlusturuldu.
  ///
  /// In en, this message translates to:
  /// **'📖 {storyTitle} — Created with Codex'**
  String codexIleOlusturuldu(String storyTitle);

  /// No description provided for @priceCoinAy.
  ///
  /// In en, this message translates to:
  /// **'{price} Coins/month'**
  String priceCoinAy(String price);

  /// No description provided for @sleepTimerDk.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String sleepTimerDk(int minutes);

  /// No description provided for @wordCountKelime.
  ///
  /// In en, this message translates to:
  /// **'{count} Words'**
  String wordCountKelime(int count);

  /// No description provided for @durumStatus.
  ///
  /// In en, this message translates to:
  /// **'STATUS: {status}'**
  String durumStatus(String status);

  /// No description provided for @logoBoyutu.
  ///
  /// In en, this message translates to:
  /// **'LOGO SIZE: {size}px'**
  String logoBoyutu(int size);

  /// No description provided for @tarihFormatted.
  ///
  /// In en, this message translates to:
  /// **'DATE: {date}'**
  String tarihFormatted(String date);

  /// No description provided for @etiketYazipEnterBasin.
  ///
  /// In en, this message translates to:
  /// **'Type a tag and press Enter'**
  String get etiketYazipEnterBasin;

  /// No description provided for @karakterAdiYazipEnterBasin.
  ///
  /// In en, this message translates to:
  /// **'Type a character name and press Enter'**
  String get karakterAdiYazipEnterBasin;

  /// No description provided for @yalnizaCodexteOkuyabilecaginizSeriler.
  ///
  /// In en, this message translates to:
  /// **'Exclusive series you can only read on Codex'**
  String get yalnizaCodexteOkuyabilecaginizSeriler;

  /// No description provided for @codexWrappedYear.
  ///
  /// In en, this message translates to:
  /// **'Codex Wrapped {year}'**
  String codexWrappedYear(String year);

  /// No description provided for @codexWrappedYearEmoji.
  ///
  /// In en, this message translates to:
  /// **'🎉 Codex Wrapped {year}'**
  String codexWrappedYearEmoji(String year);

  /// No description provided for @storyTitleAuthorName.
  ///
  /// In en, this message translates to:
  /// **'📖 {storyTitle} — {authorName}'**
  String storyTitleAuthorName(String storyTitle, String authorName);

  /// No description provided for @markerIndex.
  ///
  /// In en, this message translates to:
  /// **'Marker {index}'**
  String markerIndex(int index);

  /// No description provided for @benCharacterName.
  ///
  /// In en, this message translates to:
  /// **'I\'m {name}! {description}'**
  String benCharacterName(String name, String description);

  /// No description provided for @sistemOnarildi.
  ///
  /// In en, this message translates to:
  /// **'✅ System Repaired: {result}'**
  String sistemOnarildi(String result);

  /// No description provided for @varsayilan.
  ///
  /// In en, this message translates to:
  /// **'DEFAULT'**
  String get varsayilan;

  /// No description provided for @ornBolum4tenDiyalog.
  ///
  /// In en, this message translates to:
  /// **'E.g., An unforgettable dialogue from Chapter 4...'**
  String get ornBolum4tenDiyalog;

  /// No description provided for @profilFotografiSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Circular avatar that will appear in your stories and comments.'**
  String get profilFotografiSubtitle;

  /// No description provided for @kapakFotografiSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Wide visual to appear at the top of your profile. Recommended: 1500x500px'**
  String get kapakFotografiSubtitle;

  /// No description provided for @bolumHediyesiBody.
  ///
  /// In en, this message translates to:
  /// **'{senderName} gifted you the chapter \"{chapterTitle}\"!'**
  String bolumHediyesiBody(String senderName, String chapterTitle);

  /// No description provided for @birOkur.
  ///
  /// In en, this message translates to:
  /// **'A Reader'**
  String get birOkur;

  /// No description provided for @codysStudyo.
  ///
  /// In en, this message translates to:
  /// **'CODY\'S STUDIO'**
  String get codysStudyo;

  /// No description provided for @yeniCodysTeaserOlustur.
  ///
  /// In en, this message translates to:
  /// **'Create New Cody\'s Teaser'**
  String get yeniCodysTeaserOlustur;

  /// No description provided for @codysYayinla.
  ///
  /// In en, this message translates to:
  /// **'Publish Cody\'s'**
  String get codysYayinla;

  /// No description provided for @codysTeaseriniKesfetteYayinla.
  ///
  /// In en, this message translates to:
  /// **'Publish Cody\'s Teaser on Explore'**
  String get codysTeaseriniKesfetteYayinla;

  /// No description provided for @hikayeBaglantisiIstegeBagli.
  ///
  /// In en, this message translates to:
  /// **'1. Story Connection (Optional)'**
  String get hikayeBaglantisiIstegeBagli;

  /// No description provided for @hikayeBaglantisiSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Link your Cody\'s teaser to one of your published stories.'**
  String get hikayeBaglantisiSubtitle;

  /// No description provided for @alintiTeaserMetni.
  ///
  /// In en, this message translates to:
  /// **'2. Quote & Teaser Text'**
  String get alintiTeaserMetni;

  /// No description provided for @yazarNotuAciklama.
  ///
  /// In en, this message translates to:
  /// **'3. Author Note / Description (Optional)'**
  String get yazarNotuAciklama;

  /// No description provided for @gorselDegradeTasarimi.
  ///
  /// In en, this message translates to:
  /// **'4. Visual & Gradient Design'**
  String get gorselDegradeTasarimi;

  /// No description provided for @bagimsizCodys.
  ///
  /// In en, this message translates to:
  /// **'Independent Cody\'s'**
  String get bagimsizCodys;

  /// No description provided for @yayinlanmisHikayeYokBagimsiz.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any published stories. You can also publish Cody\'s independently.'**
  String get yayinlanmisHikayeYokBagimsiz;

  /// No description provided for @codysPaylasmakIcinGirisYapmalisiniz.
  ///
  /// In en, this message translates to:
  /// **'You must log in to share a Cody\'s.'**
  String get codysPaylasmakIcinGirisYapmalisiniz;

  /// No description provided for @codysBasariylaYayinlandi.
  ///
  /// In en, this message translates to:
  /// **'Cody\'s published successfully! 🎉'**
  String get codysBasariylaYayinlandi;

  /// No description provided for @codysOlusturCodex.
  ///
  /// In en, this message translates to:
  /// **'Create Cody\'s - Codex'**
  String get codysOlusturCodex;

  /// No description provided for @dugumuSilmekIstediginizeEminMisiniz.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete node \"{title}\"?'**
  String dugumuSilmekIstediginizeEminMisiniz(String title);

  /// No description provided for @dugumSilindi.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" deleted.'**
  String dugumSilindi(String title);

  /// No description provided for @interaktifHikayePaylasMetni.
  ///
  /// In en, this message translates to:
  /// **'Read this amazing interactive story on Codex app: {storyTitle}'**
  String interaktifHikayePaylasMetni(String storyTitle);

  /// No description provided for @okuyuculariCezbedecekKisaBirAciklamaYazin.
  ///
  /// In en, this message translates to:
  /// **'Write a short description to captivate readers. This is the showcase text for your story...'**
  String get okuyuculariCezbedecekKisaBirAciklamaYazin;

  /// No description provided for @sifreOlusturulamadi.
  ///
  /// In en, this message translates to:
  /// **'Password could not be created: {error}'**
  String sifreOlusturulamadi(String error);

  /// No description provided for @buradanBaslaUst.
  ///
  /// In en, this message translates to:
  /// **'1. START HERE'**
  String get buradanBaslaUst;

  /// No description provided for @hikayeSonuUst.
  ///
  /// In en, this message translates to:
  /// **'STORY END'**
  String get hikayeSonuUst;

  /// No description provided for @kararNoktasiUst.
  ///
  /// In en, this message translates to:
  /// **'DECISION POINT'**
  String get kararNoktasiUst;

  /// No description provided for @son.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get son;

  /// No description provided for @eksik.
  ///
  /// In en, this message translates to:
  /// **'Missing'**
  String get eksik;

  /// No description provided for @baslikZorunlu.
  ///
  /// In en, this message translates to:
  /// **'TITLE *'**
  String get baslikZorunlu;

  /// No description provided for @kategoriZorunlu.
  ///
  /// In en, this message translates to:
  /// **'CATEGORY *'**
  String get kategoriZorunlu;

  /// No description provided for @dilZorunlu.
  ///
  /// In en, this message translates to:
  /// **'LANGUAGE *'**
  String get dilZorunlu;

  /// No description provided for @hedefKitle.
  ///
  /// In en, this message translates to:
  /// **'TARGET AUDIENCE'**
  String get hedefKitle;

  /// No description provided for @kapakResmiUst.
  ///
  /// In en, this message translates to:
  /// **'COVER IMAGE'**
  String get kapakResmiUst;

  /// No description provided for @orijinal.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get orijinal;

  /// No description provided for @isimsizHikaye.
  ///
  /// In en, this message translates to:
  /// **'Untitled Story'**
  String get isimsizHikaye;

  /// No description provided for @azOnce.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get azOnce;

  /// No description provided for @begen.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get begen;

  /// No description provided for @yorum.
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get yorum;

  /// No description provided for @hediye.
  ///
  /// In en, this message translates to:
  /// **'Gift'**
  String get hediye;

  /// No description provided for @geri.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get geri;

  /// No description provided for @yetiskin.
  ///
  /// In en, this message translates to:
  /// **'Mature'**
  String get yetiskin;

  /// No description provided for @karakterler.
  ///
  /// In en, this message translates to:
  /// **'Characters'**
  String get karakterler;

  /// No description provided for @evet.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get evet;

  /// No description provided for @hayir.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get hayir;

  /// No description provided for @genel.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get genel;

  /// No description provided for @detaylar.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get detaylar;

  /// No description provided for @ayarlar.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get ayarlar;

  /// No description provided for @yeniHikayeOlustur.
  ///
  /// In en, this message translates to:
  /// **'Create New Story'**
  String get yeniHikayeOlustur;

  /// No description provided for @hikayenizinTemelBilgileriniBelirleyin.
  ///
  /// In en, this message translates to:
  /// **'Define the basic information of your story'**
  String get hikayenizinTemelBilgileriniBelirleyin;

  /// No description provided for @anonim.
  ///
  /// In en, this message translates to:
  /// **'Anonymous'**
  String get anonim;

  /// No description provided for @bolumlerUpper.
  ///
  /// In en, this message translates to:
  /// **'CHAPTERS'**
  String get bolumlerUpper;

  /// No description provided for @yazarUpper.
  ///
  /// In en, this message translates to:
  /// **'AUTHOR'**
  String get yazarUpper;

  /// No description provided for @yorumlarUpper.
  ///
  /// In en, this message translates to:
  /// **'COMMENTS'**
  String get yorumlarUpper;

  /// No description provided for @duetBadge.
  ///
  /// In en, this message translates to:
  /// **'DUET'**
  String get duetBadge;

  /// No description provided for @interaktifUpper.
  ///
  /// In en, this message translates to:
  /// **'INTERACTIVE'**
  String get interaktifUpper;

  /// No description provided for @goruntulenmeStat.
  ///
  /// In en, this message translates to:
  /// **'Views'**
  String get goruntulenmeStat;

  /// No description provided for @begeniStat.
  ///
  /// In en, this message translates to:
  /// **'Likes'**
  String get begeniStat;

  /// No description provided for @yorumStat.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get yorumStat;

  /// No description provided for @kelimeStat.
  ///
  /// In en, this message translates to:
  /// **'Words'**
  String get kelimeStat;

  /// No description provided for @okumaStat.
  ///
  /// In en, this message translates to:
  /// **'Read Time'**
  String get okumaStat;

  /// No description provided for @yayinTarihiLabel.
  ///
  /// In en, this message translates to:
  /// **'Published Date'**
  String get yayinTarihiLabel;

  /// No description provided for @durumLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get durumLabel;

  /// No description provided for @dilLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get dilLabel;

  /// No description provided for @telifLabel.
  ///
  /// In en, this message translates to:
  /// **'Copyright'**
  String get telifLabel;

  /// No description provided for @hedefKitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Target Audience'**
  String get hedefKitleLabel;

  /// No description provided for @kelimeSuffix.
  ///
  /// In en, this message translates to:
  /// **'words'**
  String get kelimeSuffix;

  /// No description provided for @dakikaSuffix.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get dakikaSuffix;

  /// No description provided for @saatSuffix.
  ///
  /// In en, this message translates to:
  /// **'h'**
  String get saatSuffix;

  /// No description provided for @bolumParam.
  ///
  /// In en, this message translates to:
  /// **'Chapter {number}'**
  String bolumParam(Object number);

  /// No description provided for @badgeOriginal.
  ///
  /// In en, this message translates to:
  /// **'ORIGINAL'**
  String get badgeOriginal;

  /// No description provided for @readsCountSuffix.
  ///
  /// In en, this message translates to:
  /// **'Reads'**
  String get readsCountSuffix;

  /// No description provided for @likesCountSuffix.
  ///
  /// In en, this message translates to:
  /// **'Likes'**
  String get likesCountSuffix;

  /// No description provided for @collectionNightReadsTitle.
  ///
  /// In en, this message translates to:
  /// **'Night Reads'**
  String get collectionNightReadsTitle;

  /// No description provided for @collectionNightReadsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Immersive mystery & thriller stories before sleep'**
  String get collectionNightReadsSubtitle;

  /// No description provided for @collectionEpicWorldsTitle.
  ///
  /// In en, this message translates to:
  /// **'Epic Worlds'**
  String get collectionEpicWorldsTitle;

  /// No description provided for @collectionEpicWorldsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Magical kingdoms, dragons, and legendary journeys'**
  String get collectionEpicWorldsSubtitle;

  /// No description provided for @collectionHeartbeatTitle.
  ///
  /// In en, this message translates to:
  /// **'Heartbeat'**
  String get collectionHeartbeatTitle;

  /// No description provided for @collectionHeartbeatSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Passionate romances, unforgettable encounters, and intense emotions'**
  String get collectionHeartbeatSubtitle;

  /// No description provided for @tagTrailers.
  ///
  /// In en, this message translates to:
  /// **'🎬 Trailers'**
  String get tagTrailers;

  /// No description provided for @tagAudio.
  ///
  /// In en, this message translates to:
  /// **'🎙️ Audio'**
  String get tagAudio;

  /// No description provided for @tagNewDiscoveries.
  ///
  /// In en, this message translates to:
  /// **'✨ New Discoveries'**
  String get tagNewDiscoveries;

  /// No description provided for @startCodysFeed.
  ///
  /// In en, this message translates to:
  /// **'Start Cody\'s Feed'**
  String get startCodysFeed;

  /// No description provided for @firstChapter.
  ///
  /// In en, this message translates to:
  /// **'Chapter 1'**
  String get firstChapter;

  /// No description provided for @untitledBook.
  ///
  /// In en, this message translates to:
  /// **'Untitled Book'**
  String get untitledBook;

  /// No description provided for @tagGlobal.
  ///
  /// In en, this message translates to:
  /// **'Global'**
  String get tagGlobal;

  /// No description provided for @enYeni.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get enYeni;

  /// No description provided for @sonuc.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get sonuc;

  /// No description provided for @aboutUs.
  ///
  /// In en, this message translates to:
  /// **'About Us'**
  String get aboutUs;

  /// No description provided for @rules.
  ///
  /// In en, this message translates to:
  /// **'Community Rules'**
  String get rules;

  /// No description provided for @contact.
  ///
  /// In en, this message translates to:
  /// **'Contact & Support'**
  String get contact;

  /// No description provided for @legalNotice.
  ///
  /// In en, this message translates to:
  /// **'Legal Notice'**
  String get legalNotice;

  /// No description provided for @aboutUsTitle.
  ///
  /// In en, this message translates to:
  /// **'About Codex'**
  String get aboutUsTitle;

  /// No description provided for @aboutUsContent.
  ///
  /// In en, this message translates to:
  /// **'WELCOME TO CODEX - THE FUTURE OF DIGITAL STORYTELLING\n\n1. WHO WE ARE\nCodex is a next-generation interactive story reading and creative writing platform designed for readers and authors worldwide. We blend immersive visual design, branch-based narrative choice mechanics, community discussions, and creator monetization into a seamless cross-platform experience available on Web, iOS, and Android.\n\n2. INTERACTIVE READING EXPERIENCE\n- Reader Choices: Shape the storyline at key junction points and explore alternate endings.\n- Cody Short Quotes: Discover captivating story moments, quotes, and teasers crafted with custom gradient cards.\n- Audio & Narration: Listen to stories with rich narration audio and immersive soundtrack playback.\n- Live Discussions & In-Line Comments: Connect with fellow readers right inside chapter paragraphs.\n\n3. FOR WRITERS & CREATORS\n- Creator Monetization: Earn income from your stories through premium chapter locks, reader tipping, and exclusive author subscriptions.\n- Creator Studio: Draft stories, manage character sheets, set branch nodes, track analytics, and customize chapter unlock pricing.\n- Verified Author Badges: Build reputation, gain discoverability on trending billboards, and withdraw earnings directly to your bank account.\n\n4. GLOBAL ACCESSIBILITY\nCodex is localized into 60 global languages with instantaneous translation and responsive web design, empowering storytellers and readers across every continent.\n\nMission: To empower every voice to tell their story and provide readers with boundless immersive worlds.'**
  String get aboutUsContent;

  /// No description provided for @communityRulesTitle.
  ///
  /// In en, this message translates to:
  /// **'Community Guidelines & Content Rules'**
  String get communityRulesTitle;

  /// No description provided for @communityRulesContent.
  ///
  /// In en, this message translates to:
  /// **'CODEX COMMUNITY GUIDELINES & CONTENT POLICIES\nLast Updated: 2026\n\n1. RESPECT AND SAFETY\nCodex is a welcoming community for creative expression. We maintain zero tolerance for:\n- Harassment, bullying, threats, or hate speech targeting race, ethnicity, religion, disability, gender, or sexual orientation.\n- Doxxing, sharing private personal details, or impersonating other individuals or creators.\n\n2. INTELLECTUAL PROPERTY & ORIGINAL WORK\n- You retain 100% of your intellectual property rights for original stories published on Codex.\n- Plagiarism, copying, translating without explicit permission, or uploading copyrighted works is strictly prohibited.\n- Repeat copyright infringement results in permanent account suspension and content removal.\n\n3. MATURE & SENSITIVE CONTENT\n- Stories containing mature themes (violence, explicit romance, psychological thrillers) must be properly tagged with the 18+ Mature label upon publication.\n- Unlabeled explicit content or content involving harm to minors will be permanently deleted immediately.\n\n4. FAIR USE & COMMUNITY CONDUCT\n- Do not spam comment sections, discussion boards, or reading lists with promotional links or irrelevant content.\n- Manipulation of reading metrics, artificial vote boosting, or botting accounts is strictly banned.'**
  String get communityRulesContent;

  /// No description provided for @contactUsTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact & Help Center'**
  String get contactUsTitle;

  /// No description provided for @contactUsContent.
  ///
  /// In en, this message translates to:
  /// **'NEED HELP OR HAVE QUESTIONS? WE ARE HERE FOR YOU\n\n1. OFFICIAL SUPPORT EMAIL\nFor technical assistance, account inquiries, payment/wallet questions, or general feedback:\n- Email: hello@codexstories.com\n- Typical Response Time: Within 24-48 business hours.\n\n2. AUTHOR & VERIFICATION SUPPORT\nIf you are a writer applying for verified badge status, subscription revenue partnership, or contract inquiries:\n- Subject line prefix: [Author Support] or [Verification Request]\n- Send to: hello@codexstories.com\n\n3. COPYRIGHT & DMCA TAKEDOWN NOTICES\nIf you believe content on Codex infringes your copyright, please provide:\n- Identification of the copyrighted work.\n- URL/Link of the infringing material.\n- Proof of ownership and contact information.\n- Send to: hello@codexstories.com with subject [DMCA Notice].\n\n4. SOCIAL & COMMUNITY\nFollow our official channels for platform updates, writing competitions, and reading challenges.'**
  String get contactUsContent;

  /// No description provided for @legalDisclosureFullContent.
  ///
  /// In en, this message translates to:
  /// **'LEGAL INFORMATION, MONETIZATION POLICY & DISCLAIMER\nLast Updated: 2026\n\n1. DIGITAL COIN ECONOMY\n- Coins purchased within Codex are virtual in-app goods used exclusively to unlock premium chapters, tip authors, and access exclusive content.\n- Virtual coins hold no cash equivalent and cannot be refunded or transferred outside of the platform.\n\n2. WRITER EARNINGS & WITHDRAWALS\n- Verified writers who earn coins through locked chapters, subscriber passes, and tips can request fiat payouts via the Writer Wallet.\n- Payout requests are subject to minimum withdrawal thresholds, standard processing verification, and regional tax regulations.\n\n3. PLATFORM FEE & OPERATING COSTS\n- Codex retains a standard platform fee to cover server infrastructure, cloud data storage, payment processor commissions, and continuous feature maintenance.\n\n4. DISCLAIMER OF LIABILITY\n- All user-generated stories, comments, and discussions represent solely the views of their respective authors.\n- Codex does not warrant that the service will be uninterrupted or error-free, but strives for maximum reliability and data integrity.'**
  String get legalDisclosureFullContent;

  /// No description provided for @webGuestBannerText.
  ///
  /// In en, this message translates to:
  /// **'Please log in to read stories and chapters on Codex.'**
  String get webGuestBannerText;

  /// No description provided for @storyPricingSettings.
  ///
  /// In en, this message translates to:
  /// **'Story Pricing Settings'**
  String get storyPricingSettings;

  /// No description provided for @manageStory.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get manageStory;

  /// No description provided for @notificationsSeoDesc.
  ///
  /// In en, this message translates to:
  /// **'Codex Notifications and Feedback Center.'**
  String get notificationsSeoDesc;

  /// No description provided for @notificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Activity on your stories, reading interactions, and community announcements'**
  String get notificationsSubtitle;

  /// No description provided for @markAllReadSuccess.
  ///
  /// In en, this message translates to:
  /// **'All notifications marked as read.'**
  String get markAllReadSuccess;

  /// No description provided for @supportAndFeedback.
  ///
  /// In en, this message translates to:
  /// **'Support & Feedback'**
  String get supportAndFeedback;

  /// No description provided for @noNotificationsYet.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet.'**
  String get noNotificationsYet;

  /// No description provided for @contactCodexTeam.
  ///
  /// In en, this message translates to:
  /// **'Contact Codex Team'**
  String get contactCodexTeam;

  /// No description provided for @contactCodexTeamDesc.
  ///
  /// In en, this message translates to:
  /// **'Share your feedback, feature ideas, or technical issues with us.'**
  String get contactCodexTeamDesc;

  /// No description provided for @feedbackSentSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your feedback has been sent successfully. Thank you!'**
  String get feedbackSentSuccess;

  /// No description provided for @loginToViewNotifications.
  ///
  /// In en, this message translates to:
  /// **'Log in to view your notifications'**
  String get loginToViewNotifications;

  /// No description provided for @leaderboardSeoDesc.
  ///
  /// In en, this message translates to:
  /// **'Codex Leaderboard: Top ranking writers, trending works, and most active readers.'**
  String get leaderboardSeoDesc;

  /// No description provided for @leaderboardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Top ranking writers, trending works, and most active readers on Codex'**
  String get leaderboardSubtitle;

  /// No description provided for @metricReads.
  ///
  /// In en, this message translates to:
  /// **'Reads'**
  String get metricReads;

  /// No description provided for @liste.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get liste;

  /// No description provided for @alinti.
  ///
  /// In en, this message translates to:
  /// **'Quote'**
  String get alinti;

  /// No description provided for @kategorilerVeKanallar.
  ///
  /// In en, this message translates to:
  /// **'Categories and Channels'**
  String get kategorilerVeKanallar;

  /// No description provided for @tartismaBaslatAciklama.
  ///
  /// In en, this message translates to:
  /// **'Share your thoughts with the community, ask questions or discuss theories.'**
  String get tartismaBaslatAciklama;

  /// No description provided for @reklamKoduHtmlScript.
  ///
  /// In en, this message translates to:
  /// **'Ad Code (HTML / Script / Google AdSense)'**
  String get reklamKoduHtmlScript;

  /// No description provided for @yayinlaKisaYol.
  ///
  /// In en, this message translates to:
  /// **'to quickly publish'**
  String get yayinlaKisaYol;

  /// No description provided for @gundemdekiKonular.
  ///
  /// In en, this message translates to:
  /// **'Trending Topics'**
  String get gundemdekiKonular;

  /// No description provided for @ilkTartismayiSenBaslat.
  ///
  /// In en, this message translates to:
  /// **'No topics have been opened here yet. Be the first to start a discussion!'**
  String get ilkTartismayiSenBaslat;

  /// No description provided for @etiketEkleHint.
  ///
  /// In en, this message translates to:
  /// **'Add tags (e.g. #fantasy, #characters)...'**
  String get etiketEkleHint;

  /// No description provided for @tartismaIcerigi.
  ///
  /// In en, this message translates to:
  /// **'Discussion Content'**
  String get tartismaIcerigi;

  /// No description provided for @hikayeBagla.
  ///
  /// In en, this message translates to:
  /// **'Attach Story'**
  String get hikayeBagla;

  /// No description provided for @reklamKoduHint.
  ///
  /// In en, this message translates to:
  /// **'Paste your <script>...</script> or <ins class=\'adsbygoogle\'>...</ins> code here'**
  String get reklamKoduHint;

  /// No description provided for @inceleDetay.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get inceleDetay;

  /// No description provided for @sohbetlerdeAra.
  ///
  /// In en, this message translates to:
  /// **'Search in chats...'**
  String get sohbetlerdeAra;

  /// No description provided for @bannerBaslik.
  ///
  /// In en, this message translates to:
  /// **'Banner Title'**
  String get bannerBaslik;

  /// No description provided for @reklamlariEtkinlestirAciklama.
  ///
  /// In en, this message translates to:
  /// **'Enables native and script ad placements across the website.'**
  String get reklamlariEtkinlestirAciklama;

  /// No description provided for @saatOnce.
  ///
  /// In en, this message translates to:
  /// **'hours ago'**
  String get saatOnce;

  /// No description provided for @lutfenBirBaslikGirin.
  ///
  /// In en, this message translates to:
  /// **'Please enter a title'**
  String get lutfenBirBaslikGirin;

  /// No description provided for @sponsorlu.
  ///
  /// In en, this message translates to:
  /// **'Sponsored'**
  String get sponsorlu;

  /// No description provided for @sponsorluIcerik.
  ///
  /// In en, this message translates to:
  /// **'Sponsored Content'**
  String get sponsorluIcerik;

  /// No description provided for @gorsel.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get gorsel;

  /// No description provided for @kanallardaAra.
  ///
  /// In en, this message translates to:
  /// **'Search in channels...'**
  String get kanallardaAra;

  /// No description provided for @sen.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get sen;

  /// No description provided for @tartismaBasariylaOlusturuldu.
  ///
  /// In en, this message translates to:
  /// **'Discussion published successfully!'**
  String get tartismaBasariylaOlusturuldu;

  /// No description provided for @oku.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get oku;

  /// No description provided for @tartismaIcerikHint.
  ///
  /// In en, this message translates to:
  /// **'What are your thoughts? Write details here...'**
  String get tartismaIcerikHint;

  /// No description provided for @hikayeSec.
  ///
  /// In en, this message translates to:
  /// **'Select a Story'**
  String get hikayeSec;

  /// No description provided for @tartismaBasligiHint.
  ///
  /// In en, this message translates to:
  /// **'Write a compelling title summarizing the main topic...'**
  String get tartismaBasligiHint;

  /// No description provided for @sponsorluIcerikAciklama.
  ///
  /// In en, this message translates to:
  /// **'Curated recommendations and publisher announcements for our community.'**
  String get sponsorluIcerikAciklama;

  /// No description provided for @baglantiPanoyaKopyalandi.
  ///
  /// In en, this message translates to:
  /// **'Link copied to clipboard!'**
  String get baglantiPanoyaKopyalandi;

  /// No description provided for @haftaninYazarlari.
  ///
  /// In en, this message translates to:
  /// **'Writers of the Week'**
  String get haftaninYazarlari;

  /// No description provided for @egik.
  ///
  /// In en, this message translates to:
  /// **'Italic'**
  String get egik;

  /// No description provided for @birHataOlustu.
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get birHataOlustu;

  /// No description provided for @teoriVeInceleme.
  ///
  /// In en, this message translates to:
  /// **'Theory & Review'**
  String get teoriVeInceleme;

  /// No description provided for @yenile.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get yenile;

  /// No description provided for @gorselEkle.
  ///
  /// In en, this message translates to:
  /// **'Add Image'**
  String get gorselEkle;

  /// No description provided for @ayarlarBasariylaKaydedildi.
  ///
  /// In en, this message translates to:
  /// **'Settings saved successfully!'**
  String get ayarlarBasariylaKaydedildi;

  /// No description provided for @lutfenBirIcerikGirin.
  ///
  /// In en, this message translates to:
  /// **'Please enter discussion content'**
  String get lutfenBirIcerikGirin;

  /// No description provided for @yazarlarYukleniyor.
  ///
  /// In en, this message translates to:
  /// **'Loading writers...'**
  String get yazarlarYukleniyor;

  /// No description provided for @ozelSponsorBannerAyarlari.
  ///
  /// In en, this message translates to:
  /// **'Custom Sponsor / Promotion Banner Settings'**
  String get ozelSponsorBannerAyarlari;

  /// No description provided for @sonucBulunamadi.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get sonucBulunamadi;

  /// No description provided for @ornekBannerAciklama.
  ///
  /// In en, this message translates to:
  /// **'e.g.: Discover our new fantasy series now!'**
  String get ornekBannerAciklama;

  /// No description provided for @yeniBirTartismaBaslat.
  ///
  /// In en, this message translates to:
  /// **'Start a New Discussion'**
  String get yeniBirTartismaBaslat;

  /// No description provided for @iptal.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get iptal;

  /// No description provided for @dakikaOnce.
  ///
  /// In en, this message translates to:
  /// **'minutes ago'**
  String get dakikaOnce;

  /// No description provided for @mesajlar.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get mesajlar;

  /// No description provided for @toplulukKurallariKisa.
  ///
  /// In en, this message translates to:
  /// **'Use respectful language, warn about spoilers, and respect copyright.'**
  String get toplulukKurallariKisa;

  /// No description provided for @ornekBannerBaslik.
  ///
  /// In en, this message translates to:
  /// **'e.g.: Featured Book of the Week'**
  String get ornekBannerBaslik;

  /// No description provided for @birKanalSecin.
  ///
  /// In en, this message translates to:
  /// **'Select a Channel'**
  String get birKanalSecin;

  /// No description provided for @reklamAyarlariniKaydet.
  ///
  /// In en, this message translates to:
  /// **'Save Ad Settings'**
  String get reklamAyarlariniKaydet;

  /// No description provided for @bannerHedefBaglanti.
  ///
  /// In en, this message translates to:
  /// **'Banner Target Link (URL)'**
  String get bannerHedefBaglanti;

  /// No description provided for @kanallar.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get kanallar;

  /// No description provided for @reklamlariEtkinlestir.
  ///
  /// In en, this message translates to:
  /// **'Enable Ads'**
  String get reklamlariEtkinlestir;

  /// No description provided for @tartismaBasligi.
  ///
  /// In en, this message translates to:
  /// **'Discussion Title'**
  String get tartismaBasligi;

  /// No description provided for @kalin.
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get kalin;

  /// No description provided for @hikayeAraHint.
  ///
  /// In en, this message translates to:
  /// **'Search story title or author...'**
  String get hikayeAraHint;

  /// No description provided for @bagliHikaye.
  ///
  /// In en, this message translates to:
  /// **'Attached Story'**
  String get bagliHikaye;

  /// No description provided for @yeniBirSohbetBaslatin.
  ///
  /// In en, this message translates to:
  /// **'Search or use the new message button to start chatting with a reader or writer.'**
  String get yeniBirSohbetBaslatin;

  /// No description provided for @tartismayiYayinla.
  ///
  /// In en, this message translates to:
  /// **'Publish Discussion'**
  String get tartismayiYayinla;

  /// No description provided for @profil.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profil;

  /// No description provided for @yazarlikTavsiyesi.
  ///
  /// In en, this message translates to:
  /// **'Writing Advice'**
  String get yazarlikTavsiyesi;

  /// No description provided for @kod.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get kod;

  /// No description provided for @reklamYonetimi.
  ///
  /// In en, this message translates to:
  /// **'Ad Management'**
  String get reklamYonetimi;

  /// No description provided for @dusunceleriniTopluluklaPaylas.
  ///
  /// In en, this message translates to:
  /// **'Share your thoughts, theories, or questions with the community...'**
  String get dusunceleriniTopluluklaPaylas;

  /// No description provided for @reklamYonetimiAciklama.
  ///
  /// In en, this message translates to:
  /// **'Configure ad and sponsor spaces across the website.'**
  String get reklamYonetimiAciklama;

  /// No description provided for @toplulukKurallari.
  ///
  /// In en, this message translates to:
  /// **'Community Guidelines'**
  String get toplulukKurallari;

  /// No description provided for @hikayeHakkinda.
  ///
  /// In en, this message translates to:
  /// **'About Story'**
  String get hikayeHakkinda;

  /// No description provided for @bannerAciklama.
  ///
  /// In en, this message translates to:
  /// **'Banner Description'**
  String get bannerAciklama;

  /// No description provided for @bannerGorselUrl.
  ///
  /// In en, this message translates to:
  /// **'Banner Image URL'**
  String get bannerGorselUrl;

  /// No description provided for @direktMesajlar.
  ///
  /// In en, this message translates to:
  /// **'Direct Messages'**
  String get direktMesajlar;

  /// No description provided for @kesfet.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get kesfet;

  /// No description provided for @birSohbetSecin.
  ///
  /// In en, this message translates to:
  /// **'Select a Chat'**
  String get birSohbetSecin;

  /// No description provided for @pulseSixtyLanguagesLiterature.
  ///
  /// In en, this message translates to:
  /// **'Literature in 60 Languages'**
  String get pulseSixtyLanguagesLiterature;

  /// No description provided for @pulseAudioStoriesAndNarration.
  ///
  /// In en, this message translates to:
  /// **'Audio Stories & Narration'**
  String get pulseAudioStoriesAndNarration;

  /// No description provided for @pulseInteractiveAndCoAuthored.
  ///
  /// In en, this message translates to:
  /// **'Interactive & Multi-Author'**
  String get pulseInteractiveAndCoAuthored;

  /// No description provided for @pulseWriterAndReaderClubs.
  ///
  /// In en, this message translates to:
  /// **'Writer & Reader Clubs'**
  String get pulseWriterAndReaderClubs;

  /// No description provided for @appleSignInAdminTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Apple'**
  String get appleSignInAdminTitle;

  /// No description provided for @appleSignInAdminSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show or hide the Sign in with Apple option for web and mobile users.'**
  String get appleSignInAdminSubtitle;

  /// No description provided for @secureAuthNote.
  ///
  /// In en, this message translates to:
  /// **'Secure & encrypted login • Your privacy is protected'**
  String get secureAuthNote;

  /// No description provided for @kitapKulubu.
  ///
  /// In en, this message translates to:
  /// **'Book Club'**
  String get kitapKulubu;

  /// No description provided for @yazarlikTavsiyeleri.
  ///
  /// In en, this message translates to:
  /// **'Writing Advice'**
  String get yazarlikTavsiyeleri;

  /// No description provided for @karakterAnalizi.
  ///
  /// In en, this message translates to:
  /// **'Character Analysis'**
  String get karakterAnalizi;

  /// No description provided for @evrenTasarimi.
  ///
  /// In en, this message translates to:
  /// **'World Building'**
  String get evrenTasarimi;

  /// No description provided for @sesliHikayeler.
  ///
  /// In en, this message translates to:
  /// **'Audio Stories'**
  String get sesliHikayeler;

  /// No description provided for @codexUyesi.
  ///
  /// In en, this message translates to:
  /// **'Codex Member'**
  String get codexUyesi;

  /// No description provided for @tartisma.
  ///
  /// In en, this message translates to:
  /// **'Discussion'**
  String get tartisma;

  /// No description provided for @tumAkis.
  ///
  /// In en, this message translates to:
  /// **'All Feeds'**
  String get tumAkis;

  /// No description provided for @populerVeTrend.
  ///
  /// In en, this message translates to:
  /// **'Popular & Trending'**
  String get populerVeTrend;

  /// No description provided for @benimBasliklarim.
  ///
  /// In en, this message translates to:
  /// **'My Topics'**
  String get benimBasliklarim;

  /// No description provided for @okur.
  ///
  /// In en, this message translates to:
  /// **'Reader'**
  String get okur;

  /// No description provided for @anladim.
  ///
  /// In en, this message translates to:
  /// **'GOT IT'**
  String get anladim;

  /// No description provided for @baglantiyiKopyala.
  ///
  /// In en, this message translates to:
  /// **'Copy Link'**
  String get baglantiyiKopyala;

  /// No description provided for @tartisBaglantiKopyalandi.
  ///
  /// In en, this message translates to:
  /// **'Discussion link copied to clipboard!'**
  String get tartisBaglantiKopyalandi;

  /// No description provided for @buYorumuSilmekIstediginize.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this comment?'**
  String get buYorumuSilmekIstediginize;

  /// No description provided for @yorumuSil.
  ///
  /// In en, this message translates to:
  /// **'Delete Comment'**
  String get yorumuSil;

  /// No description provided for @userProfileNotFoundDesc.
  ///
  /// In en, this message translates to:
  /// **'The user profile you are looking for does not exist or has been deleted.'**
  String get userProfileNotFoundDesc;

  /// No description provided for @accountDeleted.
  ///
  /// In en, this message translates to:
  /// **'Account Deleted'**
  String get accountDeleted;

  /// No description provided for @accountDeletedDesc.
  ///
  /// In en, this message translates to:
  /// **'This user has deleted their account or the account is no longer active.'**
  String get accountDeletedDesc;

  /// No description provided for @yazaraAboneOl.
  ///
  /// In en, this message translates to:
  /// **'Subscribe to Author'**
  String get yazaraAboneOl;

  /// No description provided for @jetonPaketleri.
  ///
  /// In en, this message translates to:
  /// **'Coin Packages'**
  String get jetonPaketleri;

  /// No description provided for @codyBaglantisiKopyalandi.
  ///
  /// In en, this message translates to:
  /// **'Cody\'s link copied to clipboard!'**
  String get codyBaglantisiKopyalandi;

  /// No description provided for @seckinIcerik.
  ///
  /// In en, this message translates to:
  /// **'Premium Content'**
  String get seckinIcerik;

  /// No description provided for @yazarProfilineGit.
  ///
  /// In en, this message translates to:
  /// **'GO TO PROFILE'**
  String get yazarProfilineGit;

  /// No description provided for @kayitliKitaplar.
  ///
  /// In en, this message translates to:
  /// **'Saved Stories'**
  String get kayitliKitaplar;

  /// No description provided for @kutuphanemdeAraHint.
  ///
  /// In en, this message translates to:
  /// **'Search in library (title, author)...'**
  String get kutuphanemdeAraHint;

  /// No description provided for @sonEklenenler.
  ///
  /// In en, this message translates to:
  /// **'Recently Added'**
  String get sonEklenenler;

  /// No description provided for @sonOkunanlar.
  ///
  /// In en, this message translates to:
  /// **'Recently Read'**
  String get sonOkunanlar;

  /// No description provided for @dilVeBolge.
  ///
  /// In en, this message translates to:
  /// **'Language & Region'**
  String get dilVeBolge;

  /// No description provided for @gorselIipucu.
  ///
  /// In en, this message translates to:
  /// **'Image Tip'**
  String get gorselIipucu;

  /// No description provided for @galeriyiAc.
  ///
  /// In en, this message translates to:
  /// **'Open Gallery'**
  String get galeriyiAc;

  /// No description provided for @versiyon.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get versiyon;

  /// No description provided for @bugunKatildin.
  ///
  /// In en, this message translates to:
  /// **'Joined today'**
  String get bugunKatildin;

  /// No description provided for @bugunKatildi.
  ///
  /// In en, this message translates to:
  /// **'Joined today'**
  String get bugunKatildi;

  /// No description provided for @henuzHicbirYazaraAboneDegilsiniz.
  ///
  /// In en, this message translates to:
  /// **'You have no subscriptions yet.'**
  String get henuzHicbirYazaraAboneDegilsiniz;

  /// No description provided for @sevdiginizYazarlariDesteklemekIcin.
  ///
  /// In en, this message translates to:
  /// **'You can subscribe to your favorite writers to support them.'**
  String get sevdiginizYazarlariDesteklemekIcin;

  /// No description provided for @toplamAbonelik.
  ///
  /// In en, this message translates to:
  /// **'Total Subscriptions'**
  String get toplamAbonelik;

  /// No description provided for @sizeOzelAvantajlar.
  ///
  /// In en, this message translates to:
  /// **'Your Exclusive Benefits:'**
  String get sizeOzelAvantajlar;

  /// No description provided for @bolumOkundu.
  ///
  /// In en, this message translates to:
  /// **'ch. read'**
  String get bolumOkundu;

  /// No description provided for @kararSorusu.
  ///
  /// In en, this message translates to:
  /// **'Decision Question'**
  String get kararSorusu;

  /// No description provided for @kararSorusuOrnek.
  ///
  /// In en, this message translates to:
  /// **'e.g. Should Sarah open the door?'**
  String get kararSorusuOrnek;

  /// No description provided for @henuzAbonenizBulunmuyor.
  ///
  /// In en, this message translates to:
  /// **'You have no subscribers yet.'**
  String get henuzAbonenizBulunmuyor;

  /// No description provided for @satinAlAction.
  ///
  /// In en, this message translates to:
  /// **'BUY'**
  String get satinAlAction;

  /// No description provided for @tumunuSatinAl.
  ///
  /// In en, this message translates to:
  /// **'Buy All Chapters'**
  String get tumunuSatinAl;

  /// No description provided for @tumBolumleriTekSeferdeAc.
  ///
  /// In en, this message translates to:
  /// **'Unlock all chapters at once'**
  String get tumBolumleriTekSeferdeAc;

  /// No description provided for @tumBolumlerAcildi.
  ///
  /// In en, this message translates to:
  /// **'All chapters unlocked! 🎉'**
  String get tumBolumlerAcildi;

  /// No description provided for @fiyatlandirmaGuncellendi.
  ///
  /// In en, this message translates to:
  /// **'Pricing updated successfully! 🎉'**
  String get fiyatlandirmaGuncellendi;

  /// No description provided for @premiumBolumlerUcretDuzenle.
  ///
  /// In en, this message translates to:
  /// **'Set custom chapter and bulk unlock pricing'**
  String get premiumBolumlerUcretDuzenle;

  /// No description provided for @yetersizBakiyeHata.
  ///
  /// In en, this message translates to:
  /// **'Insufficient balance or an error occurred.'**
  String get yetersizBakiyeHata;

  /// No description provided for @readAction.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get readAction;

  /// No description provided for @inceleAction.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get inceleAction;

  /// No description provided for @yeniListeOlustur.
  ///
  /// In en, this message translates to:
  /// **'Create New List'**
  String get yeniListeOlustur;

  /// No description provided for @koleksiyonOlusturuldu.
  ///
  /// In en, this message translates to:
  /// **'Collection created!'**
  String get koleksiyonOlusturuldu;

  /// No description provided for @listeyiSil.
  ///
  /// In en, this message translates to:
  /// **'Delete List'**
  String get listeyiSil;

  /// No description provided for @listeSilindi.
  ///
  /// In en, this message translates to:
  /// **'List deleted.'**
  String get listeSilindi;

  /// No description provided for @inLibrary.
  ///
  /// In en, this message translates to:
  /// **'In Library'**
  String get inLibrary;

  /// No description provided for @addToLibrary.
  ///
  /// In en, this message translates to:
  /// **'Add to Library'**
  String get addToLibrary;

  /// No description provided for @harikaExclamation.
  ///
  /// In en, this message translates to:
  /// **'Awesome!'**
  String get harikaExclamation;

  /// No description provided for @abonelereSunulanAvantajlar.
  ///
  /// In en, this message translates to:
  /// **'Benefits for Subscribers:'**
  String get abonelereSunulanAvantajlar;

  /// No description provided for @toplamAbone.
  ///
  /// In en, this message translates to:
  /// **'Total Subscribers'**
  String get toplamAbone;

  /// No description provided for @communityNewsHeadline.
  ///
  /// In en, this message translates to:
  /// **'Community Pulse'**
  String get communityNewsHeadline;

  /// No description provided for @communityLiveBadge.
  ///
  /// In en, this message translates to:
  /// **'LIVE'**
  String get communityLiveBadge;

  /// No description provided for @communityUserJoined.
  ///
  /// In en, this message translates to:
  /// **'{name} joined Codex! Welcome! 🎉'**
  String communityUserJoined(String name);

  /// No description provided for @communityFirstStoryPublished.
  ///
  /// In en, this message translates to:
  /// **'{name} published their first book: \"{title}\" 📚'**
  String communityFirstStoryPublished(String name, String title);

  /// No description provided for @communityNewStoryPublished.
  ///
  /// In en, this message translates to:
  /// **'{name} shared a new story: \"{title}\" ✨'**
  String communityNewStoryPublished(String name, String title);

  /// No description provided for @communityStoryTrending.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" is trending now! 🔥'**
  String communityStoryTrending(String title);

  /// No description provided for @communityJustNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get communityJustNow;

  /// No description provided for @communityViewAction.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get communityViewAction;

  /// No description provided for @differentExperiences.
  ///
  /// In en, this message translates to:
  /// **'Unique Experiences'**
  String get differentExperiences;

  /// No description provided for @interactiveStoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Interactive Stories'**
  String get interactiveStoriesTitle;

  /// No description provided for @interactiveStoriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Shape the ending with your choices'**
  String get interactiveStoriesSubtitle;

  /// No description provided for @interactiveStoriesBadge.
  ///
  /// In en, this message translates to:
  /// **'Your Choice'**
  String get interactiveStoriesBadge;

  /// No description provided for @duetStoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Duet Stories'**
  String get duetStoriesTitle;

  /// No description provided for @duetStoriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Two authors, one epic tale'**
  String get duetStoriesSubtitle;

  /// No description provided for @duetStoriesBadge.
  ///
  /// In en, this message translates to:
  /// **'Co-written'**
  String get duetStoriesBadge;

  /// No description provided for @dailyReadingStreak.
  ///
  /// In en, this message translates to:
  /// **'{count} Day Reading Streak'**
  String dailyReadingStreak(int count);

  /// No description provided for @dailyGoalProgress.
  ///
  /// In en, this message translates to:
  /// **'Read {current}/{target} min today • You\'re doing great!'**
  String dailyGoalProgress(int current, int target);

  /// No description provided for @dailyQuoteTitle.
  ///
  /// In en, this message translates to:
  /// **'QUOTE OF THE DAY'**
  String get dailyQuoteTitle;

  /// No description provided for @quoteSampleText.
  ///
  /// In en, this message translates to:
  /// **'“Words are like stars in the sky; alone they shine, but together they create a universe.”'**
  String get quoteSampleText;

  /// No description provided for @quoteAuthor.
  ///
  /// In en, this message translates to:
  /// **'Codex Literary Club'**
  String get quoteAuthor;

  /// No description provided for @quoteStory.
  ///
  /// In en, this message translates to:
  /// **'Whisper of the Stars'**
  String get quoteStory;

  /// No description provided for @shareProfileMessage.
  ///
  /// In en, this message translates to:
  /// **'Check out {name}\'s (@{username}) profile on Codex:\n{url}'**
  String shareProfileMessage(String name, String username, String url);

  /// No description provided for @channelTitle.
  ///
  /// In en, this message translates to:
  /// **'Channel'**
  String get channelTitle;

  /// No description provided for @monthlySupportCoins.
  ///
  /// In en, this message translates to:
  /// **'Monthly Support: {price} Codex Coins'**
  String monthlySupportCoins(int price);

  /// No description provided for @confirmUpper.
  ///
  /// In en, this message translates to:
  /// **'CONFIRM'**
  String get confirmUpper;

  /// No description provided for @newReadingListTitle.
  ///
  /// In en, this message translates to:
  /// **'New Reading List'**
  String get newReadingListTitle;

  /// No description provided for @enterListNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter list name...'**
  String get enterListNameHint;

  /// No description provided for @addFirstBoardPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add Your First Board Photo'**
  String get addFirstBoardPhoto;

  /// No description provided for @codysTeasersTitle.
  ///
  /// In en, this message translates to:
  /// **'CODYS TEASERS'**
  String get codysTeasersTitle;

  /// No description provided for @followingStatus.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get followingStatus;

  /// No description provided for @followAction.
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get followAction;

  /// No description provided for @ratingUpper.
  ///
  /// In en, this message translates to:
  /// **'RATING'**
  String get ratingUpper;

  /// No description provided for @savedUpper.
  ///
  /// In en, this message translates to:
  /// **'SAVED'**
  String get savedUpper;

  /// No description provided for @authorsNoteUpper.
  ///
  /// In en, this message translates to:
  /// **'AUTHOR\'S NOTE'**
  String get authorsNoteUpper;

  /// No description provided for @showLess.
  ///
  /// In en, this message translates to:
  /// **'Show Less'**
  String get showLess;

  /// No description provided for @readMore.
  ///
  /// In en, this message translates to:
  /// **'Read More'**
  String get readMore;

  /// No description provided for @charactersCountNoun.
  ///
  /// In en, this message translates to:
  /// **'{count} characters'**
  String charactersCountNoun(int count);

  /// No description provided for @vibeDarkAtmosphere.
  ///
  /// In en, this message translates to:
  /// **'Dark Atmosphere'**
  String get vibeDarkAtmosphere;

  /// No description provided for @vibeTimeTravel.
  ///
  /// In en, this message translates to:
  /// **'Time Travel'**
  String get vibeTimeTravel;

  /// No description provided for @vibeEmotionalDepth.
  ///
  /// In en, this message translates to:
  /// **'Emotional Depth'**
  String get vibeEmotionalDepth;

  /// No description provided for @vibeMysteryIntrigue.
  ///
  /// In en, this message translates to:
  /// **'Mystery & Intrigue'**
  String get vibeMysteryIntrigue;

  /// No description provided for @vibeFastPaced.
  ///
  /// In en, this message translates to:
  /// **'Fast Paced'**
  String get vibeFastPaced;

  /// No description provided for @vibeEpicMagic.
  ///
  /// In en, this message translates to:
  /// **'Epic Magic'**
  String get vibeEpicMagic;

  /// No description provided for @vibeImmersiveStory.
  ///
  /// In en, this message translates to:
  /// **'Immersive Story'**
  String get vibeImmersiveStory;

  /// No description provided for @vibeUniqueWorld.
  ///
  /// In en, this message translates to:
  /// **'Unique World'**
  String get vibeUniqueWorld;

  /// No description provided for @storyVibesUpper.
  ///
  /// In en, this message translates to:
  /// **'STORY VIBES'**
  String get storyVibesUpper;

  /// No description provided for @characterThoughtsUpper.
  ///
  /// In en, this message translates to:
  /// **'CHARACTER THOUGHTS'**
  String get characterThoughtsUpper;

  /// No description provided for @tableOfContentsUpper.
  ///
  /// In en, this message translates to:
  /// **'TABLE OF CONTENTS'**
  String get tableOfContentsUpper;

  /// No description provided for @searchChaptersTooltip.
  ///
  /// In en, this message translates to:
  /// **'Search Chapters'**
  String get searchChaptersTooltip;

  /// No description provided for @sortNewestFirst.
  ///
  /// In en, this message translates to:
  /// **'Newest First'**
  String get sortNewestFirst;

  /// No description provided for @sortOldestFirst.
  ///
  /// In en, this message translates to:
  /// **'Oldest First'**
  String get sortOldestFirst;

  /// No description provided for @searchChapterHint.
  ///
  /// In en, this message translates to:
  /// **'Search chapter name or number...'**
  String get searchChapterHint;

  /// No description provided for @noMatchingChapters.
  ///
  /// In en, this message translates to:
  /// **'No matching chapters found'**
  String get noMatchingChapters;

  /// No description provided for @audioUpper.
  ///
  /// In en, this message translates to:
  /// **'AUDIO'**
  String get audioUpper;

  /// No description provided for @nextUpper.
  ///
  /// In en, this message translates to:
  /// **'NEXT'**
  String get nextUpper;

  /// No description provided for @readingTimeRemaining.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min reading left'**
  String readingTimeRemaining(int minutes);

  /// No description provided for @bookCompletedMessage.
  ///
  /// In en, this message translates to:
  /// **'Book completed! 🎉'**
  String get bookCompletedMessage;

  /// No description provided for @readingProgressUpper.
  ///
  /// In en, this message translates to:
  /// **'READING PROGRESS'**
  String get readingProgressUpper;

  /// No description provided for @reviewsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} reviews'**
  String reviewsCount(int count);

  /// No description provided for @rateAndReview.
  ///
  /// In en, this message translates to:
  /// **'Rate & Review'**
  String get rateAndReview;

  /// No description provided for @rateAndReviewUpper.
  ///
  /// In en, this message translates to:
  /// **'RATE & REVIEW'**
  String get rateAndReviewUpper;

  /// No description provided for @rateAndReviewDesc.
  ///
  /// In en, this message translates to:
  /// **'Share your thoughts about the story with readers.'**
  String get rateAndReviewDesc;

  /// No description provided for @writeReviewHint.
  ///
  /// In en, this message translates to:
  /// **'Write your review here...'**
  String get writeReviewHint;

  /// No description provided for @reviewSharedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Review shared successfully!'**
  String get reviewSharedSuccess;

  /// No description provided for @submitReviewUpper.
  ///
  /// In en, this message translates to:
  /// **'SUBMIT REVIEW'**
  String get submitReviewUpper;

  /// No description provided for @reReadUpper.
  ///
  /// In en, this message translates to:
  /// **'RE-READ'**
  String get reReadUpper;

  /// No description provided for @continueFromChapter.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE FROM CH. {chapter} ({pct}%)'**
  String continueFromChapter(int chapter, int pct);

  /// No description provided for @readersAlsoRead.
  ///
  /// In en, this message translates to:
  /// **'Readers Also Read'**
  String get readersAlsoRead;

  /// No description provided for @angelInvestorSuccess.
  ///
  /// In en, this message translates to:
  /// **'Congratulations! You became the official Angel Investor of {title}!'**
  String angelInvestorSuccess(String title);

  /// No description provided for @angelInvestorFailed.
  ///
  /// In en, this message translates to:
  /// **'Sponsorship could not be completed. You may have insufficient balance.'**
  String get angelInvestorFailed;

  /// No description provided for @tierGold.
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get tierGold;

  /// No description provided for @perkPatronWall.
  ///
  /// In en, this message translates to:
  /// **'Permanent name on the \'Patron Wall\' of the story page'**
  String get perkPatronWall;

  /// No description provided for @perkSecretEpilogue.
  ///
  /// In en, this message translates to:
  /// **'Access to author\'s exclusive \'Secret Epilogue / Behind the Scenes\''**
  String get perkSecretEpilogue;

  /// No description provided for @perkPatronBadge.
  ///
  /// In en, this message translates to:
  /// **'Exclusive Patron Badge glowing in comments and profile'**
  String get perkPatronBadge;

  /// No description provided for @becomePatronWithCoins.
  ///
  /// In en, this message translates to:
  /// **'Become a Patron with {coins} Codex Coins'**
  String becomePatronWithCoins(int coins);

  /// No description provided for @exploreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Discover stories, universes & authors'**
  String get exploreSubtitle;

  /// No description provided for @popularGenres.
  ///
  /// In en, this message translates to:
  /// **'Popular Genres'**
  String get popularGenres;

  /// No description provided for @genresCountSuffix.
  ///
  /// In en, this message translates to:
  /// **'Genres'**
  String get genresCountSuffix;

  /// No description provided for @curatedBadge.
  ///
  /// In en, this message translates to:
  /// **'Curated'**
  String get curatedBadge;

  /// No description provided for @topTenBadge.
  ///
  /// In en, this message translates to:
  /// **'TOP 10'**
  String get topTenBadge;

  /// No description provided for @trendingRankBadge.
  ///
  /// In en, this message translates to:
  /// **'TRENDING'**
  String get trendingRankBadge;

  /// No description provided for @storyCountUnit.
  ///
  /// In en, this message translates to:
  /// **'works'**
  String get storyCountUnit;

  /// No description provided for @codexOriginalBadge.
  ///
  /// In en, this message translates to:
  /// **'CODEX ORIGINAL'**
  String get codexOriginalBadge;

  /// No description provided for @newReleases.
  ///
  /// In en, this message translates to:
  /// **'New Releases'**
  String get newReleases;

  /// No description provided for @popularAuthors.
  ///
  /// In en, this message translates to:
  /// **'Popular Authors'**
  String get popularAuthors;

  /// No description provided for @anonymousUser.
  ///
  /// In en, this message translates to:
  /// **'Anonymous'**
  String get anonymousUser;

  /// No description provided for @newBadge.
  ///
  /// In en, this message translates to:
  /// **'NEW'**
  String get newBadge;

  /// No description provided for @chapterDecisionPoll.
  ///
  /// In en, this message translates to:
  /// **'END-OF-CHAPTER DECISION POLL'**
  String get chapterDecisionPoll;

  /// No description provided for @pollClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get pollClosed;

  /// Subtitle on poll card showing total votes and author notice
  ///
  /// In en, this message translates to:
  /// **'The author may shape the next chapter based on top votes • {count} votes'**
  String pollSubtitleDesc(int count);

  /// Vote count for an option
  ///
  /// In en, this message translates to:
  /// **'{count} votes'**
  String pollVoteCount(int count);

  /// No description provided for @endOfChapterPollTitle.
  ///
  /// In en, this message translates to:
  /// **'End-of-Chapter Decision Poll'**
  String get endOfChapterPollTitle;

  /// No description provided for @addEndOfChapterPoll.
  ///
  /// In en, this message translates to:
  /// **'Add End-of-Chapter Poll'**
  String get addEndOfChapterPoll;

  /// No description provided for @endOfChapterPollDesc.
  ///
  /// In en, this message translates to:
  /// **'Readers can vote on story choices or predictions at the end of the chapter.'**
  String get endOfChapterPollDesc;

  /// No description provided for @updateChapterAndPollDesc.
  ///
  /// In en, this message translates to:
  /// **'Update changes and poll settings.'**
  String get updateChapterAndPollDesc;

  /// No description provided for @pollBadge.
  ///
  /// In en, this message translates to:
  /// **'Poll'**
  String get pollBadge;

  /// No description provided for @versionHistory.
  ///
  /// In en, this message translates to:
  /// **'Version History'**
  String get versionHistory;

  /// No description provided for @versionPreview.
  ///
  /// In en, this message translates to:
  /// **'Version Preview'**
  String get versionPreview;

  /// No description provided for @restoreThisVersion.
  ///
  /// In en, this message translates to:
  /// **'Restore this version'**
  String get restoreThisVersion;

  /// No description provided for @restoreVersionDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore this version?'**
  String get restoreVersionDialogTitle;

  /// No description provided for @restoreVersionDialogDesc.
  ///
  /// In en, this message translates to:
  /// **'The editor text will be replaced with this version. It is not published; save when you are ready. The change is kept as a new version so it can be undone.'**
  String get restoreVersionDialogDesc;

  /// No description provided for @versionSourceInitial.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get versionSourceInitial;

  /// No description provided for @versionSourceRestore.
  ///
  /// In en, this message translates to:
  /// **'Restored'**
  String get versionSourceRestore;

  /// No description provided for @versionSourceSave.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get versionSourceSave;

  /// No description provided for @versionLatest.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get versionLatest;

  /// No description provided for @versionNoText.
  ///
  /// In en, this message translates to:
  /// **'This version has no text.'**
  String get versionNoText;

  /// No description provided for @versionNoHistory.
  ///
  /// In en, this message translates to:
  /// **'No versions yet. They appear here each time you save.'**
  String get versionNoHistory;

  /// No description provided for @versionLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load versions.'**
  String get versionLoadFailed;

  /// No description provided for @versionRestoredSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Version restored. It will be added as a new version when you save.'**
  String get versionRestoredSnackbar;

  /// No description provided for @wordsUnit.
  ///
  /// In en, this message translates to:
  /// **'words'**
  String get wordsUnit;

  /// No description provided for @vsCurrentText.
  ///
  /// In en, this message translates to:
  /// **'vs. current text'**
  String get vsCurrentText;

  /// No description provided for @differingParagraphs.
  ///
  /// In en, this message translates to:
  /// **'{count} differing paragraphs'**
  String differingParagraphs(int count);

  /// No description provided for @whatHappenedPreviously.
  ///
  /// In en, this message translates to:
  /// **'What Happened in Previous Chapters?'**
  String get whatHappenedPreviously;

  /// No description provided for @onDeviceAiSummary.
  ///
  /// In en, this message translates to:
  /// **'🤖 On-Device AI Summary'**
  String get onDeviceAiSummary;

  /// No description provided for @smartRecapReminder.
  ///
  /// In en, this message translates to:
  /// **'📖 Smart Recap'**
  String get smartRecapReminder;

  /// No description provided for @recapUnderstood.
  ///
  /// In en, this message translates to:
  /// **'Got it, I remember'**
  String get recapUnderstood;

  /// No description provided for @summarizingChapter.
  ///
  /// In en, this message translates to:
  /// **'Summarizing chapter...'**
  String get summarizingChapter;

  /// No description provided for @localAiAnalyzing.
  ///
  /// In en, this message translates to:
  /// **'On-device AI model is analyzing...'**
  String get localAiAnalyzing;

  /// No description provided for @chapterSummaryAiTitle.
  ///
  /// In en, this message translates to:
  /// **'Chapter Summary (Codex AI)'**
  String get chapterSummaryAiTitle;

  /// No description provided for @chapterSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Chapter Summary'**
  String get chapterSummaryTitle;

  /// No description provided for @copySummary.
  ///
  /// In en, this message translates to:
  /// **'Copy Summary'**
  String get copySummary;

  /// No description provided for @summaryCopied.
  ///
  /// In en, this message translates to:
  /// **'Summary copied to clipboard!'**
  String get summaryCopied;

  /// No description provided for @summarizeAction.
  ///
  /// In en, this message translates to:
  /// **'Summarize'**
  String get summarizeAction;

  /// No description provided for @summaryFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not generate summary.'**
  String get summaryFailed;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'af',
        'am',
        'ar',
        'az',
        'bg',
        'bn',
        'bs',
        'cs',
        'da',
        'de',
        'el',
        'en',
        'es',
        'fa',
        'fi',
        'fil',
        'fr',
        'gu',
        'ha',
        'he',
        'hi',
        'hr',
        'hu',
        'id',
        'it',
        'ja',
        'ka',
        'kk',
        'km',
        'kn',
        'ko',
        'ky',
        'ml',
        'mr',
        'ms',
        'my',
        'nb',
        'nl',
        'pa',
        'pl',
        'pt',
        'ro',
        'ru',
        'sk',
        'sl',
        'sq',
        'sr',
        'sv',
        'sw',
        'ta',
        'te',
        'th',
        'tk',
        'tr',
        'uk',
        'ur',
        'uz',
        'vi',
        'yo',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'af':
      return AppLocalizationsAf();
    case 'am':
      return AppLocalizationsAm();
    case 'ar':
      return AppLocalizationsAr();
    case 'az':
      return AppLocalizationsAz();
    case 'bg':
      return AppLocalizationsBg();
    case 'bn':
      return AppLocalizationsBn();
    case 'bs':
      return AppLocalizationsBs();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fi':
      return AppLocalizationsFi();
    case 'fil':
      return AppLocalizationsFil();
    case 'fr':
      return AppLocalizationsFr();
    case 'gu':
      return AppLocalizationsGu();
    case 'ha':
      return AppLocalizationsHa();
    case 'he':
      return AppLocalizationsHe();
    case 'hi':
      return AppLocalizationsHi();
    case 'hr':
      return AppLocalizationsHr();
    case 'hu':
      return AppLocalizationsHu();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ka':
      return AppLocalizationsKa();
    case 'kk':
      return AppLocalizationsKk();
    case 'km':
      return AppLocalizationsKm();
    case 'kn':
      return AppLocalizationsKn();
    case 'ko':
      return AppLocalizationsKo();
    case 'ky':
      return AppLocalizationsKy();
    case 'ml':
      return AppLocalizationsMl();
    case 'mr':
      return AppLocalizationsMr();
    case 'ms':
      return AppLocalizationsMs();
    case 'my':
      return AppLocalizationsMy();
    case 'nb':
      return AppLocalizationsNb();
    case 'nl':
      return AppLocalizationsNl();
    case 'pa':
      return AppLocalizationsPa();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sk':
      return AppLocalizationsSk();
    case 'sl':
      return AppLocalizationsSl();
    case 'sq':
      return AppLocalizationsSq();
    case 'sr':
      return AppLocalizationsSr();
    case 'sv':
      return AppLocalizationsSv();
    case 'sw':
      return AppLocalizationsSw();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'th':
      return AppLocalizationsTh();
    case 'tk':
      return AppLocalizationsTk();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'uz':
      return AppLocalizationsUz();
    case 'vi':
      return AppLocalizationsVi();
    case 'yo':
      return AppLocalizationsYo();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
