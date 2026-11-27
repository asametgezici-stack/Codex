// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appName => 'কোডেক্স';

  @override
  String get codyTitle => 'কোডির';

  @override
  String get codySubtitle => 'সোয়াইপ করে নতুন গল্প খুঁজুন';

  @override
  String get publish => 'প্রকাশ করুন';

  @override
  String get selectStoryOptional => '1. গল্প নির্বাচন করুন (ঐচ্ছিক)';

  @override
  String get noStoryNeeded =>
      'আপনি একটি গল্পের সাথে আপনার পোস্ট লিঙ্ক করতে হবে না.';

  @override
  String get independentPost => 'স্বাধীন পোস্ট';

  @override
  String get selectColor => 'রঙ নির্বাচন করুন';

  @override
  String get sendMessage => 'বার্তা হিসাবে পাঠান';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nআমি কোডেক্স অ্যাপে এই দুর্দান্ত কোডি আবিষ্কার করেছি! ✨\nএখনই ডাউনলোড করুন: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'কোডি তৈরি করুন';

  @override
  String get livePreview => 'লাইভ প্রিভিউ';

  @override
  String get quoteHint => 'এখানে একটি আকর্ষণীয় উদ্ধৃতি লিখুন...';

  @override
  String get gradientPresets => 'গ্রেডিয়েন্ট প্রিসেট';

  @override
  String get codySuccess => 'কোডি সফলভাবে যোগ করা হয়েছে! 🎉';

  @override
  String get codyEmpty => 'এখনও কোন Codys.';

  @override
  String get saved => 'সংরক্ষিত';

  @override
  String get savedTeasersSubtitle => 'আপনার সংরক্ষিত পোস্ট';

  @override
  String get noSavedTeasers => 'আপনি এখনও কোনো পোস্ট সংরক্ষণ করেননি.';

  @override
  String get readingList => 'পড়ার তালিকা';

  @override
  String get premiumMembership => 'প্রিমিয়াম সদস্যপদ';

  @override
  String get premiumBenefit => 'সীমাহীন পড়া এবং লেখা';

  @override
  String get readingHistory => 'ইতিহাস পড়া';

  @override
  String get coinStore => 'কয়েন স্টোর';

  @override
  String get dayMode => 'দিনের মোড';

  @override
  String get nightMode => 'নাইট মোড';

  @override
  String get helpSupport => 'সাহায্য এবং সমর্থন';

  @override
  String get shareApp => 'অ্যাপ শেয়ার করুন';

  @override
  String get viewProfile => 'প্রোফাইল দেখুন';

  @override
  String get shareAppText =>
      'কোডেক্স - গল্প পড়া এবং লেখার প্ল্যাটফর্ম\n\nহাজার হাজার গল্প আবিষ্কার করুন, আপনার নিজের লিখুন!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'আবিষ্কার করুন';

  @override
  String get noDiscoverContent => 'এখনও আবিষ্কার করার জন্য কোন বিষয়বস্তু.';

  @override
  String sharedTeaser(String title) {
    return 'একটি কোড শেয়ার করা হয়েছে: $title';
  }

  @override
  String sentTo(String name) {
    return '$name এ পাঠানো হয়েছে';
  }

  @override
  String get sendToFriend => 'বন্ধুর কাছে পাঠান';

  @override
  String get searchFriend => 'বন্ধুদের জন্য অনুসন্ধান করুন...';

  @override
  String get ok => 'ঠিক আছে';

  @override
  String get cancel => 'বাতিল করুন';

  @override
  String get delete => 'মুছে দিন';

  @override
  String error(String errorMessage) {
    return 'ত্রুটি: $errorMessage';
  }

  @override
  String get loading => 'লোড হচ্ছে...';

  @override
  String get trendingStories => 'ট্রেন্ডিং গল্প 🔥';

  @override
  String get bestOfWeek => 'সপ্তাহের সেরা';

  @override
  String get bestOfWeekDesc => 'এই সপ্তাহে সর্বাধিক পড়া';

  @override
  String get hiddenGems => 'লুকানো রত্ন';

  @override
  String get hiddenGemsDesc => 'আবিষ্কারের অপেক্ষায়';

  @override
  String get shortAndSweet => 'সংক্ষিপ্ত এবং মিষ্টি';

  @override
  String get shortAndSweetDesc => 'গল্পগুলি আপনি এক বসায় শেষ করতে পারেন';

  @override
  String get featuredCollections => 'বৈশিষ্ট্যযুক্ত সংগ্রহ';

  @override
  String get freshAuthors => 'ফ্রেশ লেখক 🌟';

  @override
  String get waitingToBeDiscovered => 'আবিষ্কারের অপেক্ষায় 💎';

  @override
  String get whatsYourMood => 'আপনার মেজাজ কি?';

  @override
  String get moodSad => 'দুঃখজনক';

  @override
  String get moodExciting => 'উত্তেজনাপূর্ণ';

  @override
  String get moodRomantic => 'রোমান্টিক';

  @override
  String get moodScary => 'ভীতিকর';

  @override
  String get moodRelaxing => 'আরামদায়ক';

  @override
  String get moodMysterious => 'রহস্যময়';

  @override
  String get moodFunny => 'মজার';

  @override
  String get processing => 'প্রক্রিয়া করা হচ্ছে...';

  @override
  String get save => 'সংরক্ষণ করুন';

  @override
  String get update => 'আপডেট';

  @override
  String get add => 'যোগ করুন';

  @override
  String get close => 'বন্ধ';

  @override
  String get send => 'পাঠান';

  @override
  String get share => 'শেয়ার করুন';

  @override
  String get message => 'বার্তা';

  @override
  String get linkCopied => 'ক্লিপবোর্ডে লিঙ্ক কপি করা হয়েছে';

  @override
  String get edit => 'সম্পাদনা করুন';

  @override
  String get remove => 'সরান';

  @override
  String get unknown => 'অজানা';

  @override
  String get status => 'স্ট্যাটাস';

  @override
  String get reject => 'প্রত্যাখ্যান করুন';

  @override
  String get pay => 'বেতন';

  @override
  String get price => 'দাম';

  @override
  String get yes => 'হ্যাঁ';

  @override
  String get no => 'না';

  @override
  String get all => 'সব';

  @override
  String loginFailed(String error) {
    return 'লগইন ব্যর্থ হয়েছে: $error';
  }

  @override
  String generalError(String message) {
    return 'সাধারণ ত্রুটি: $message';
  }

  @override
  String get googleUser => 'গুগল ব্যবহারকারী';

  @override
  String get defaultBioReader => 'হ্যালো, আমি একজন নতুন পাঠক!';

  @override
  String get defaultBioWriter => 'হ্যালো, আমি একজন নতুন লেখক!';

  @override
  String get fillAllFields => 'সব ক্ষেত্র পূরণ করুন.';

  @override
  String get ageRestrictionError =>
      'এই অ্যাপটি ব্যবহার করার জন্য আপনার বয়স কমপক্ষে 13 বছর হতে হবে।';

  @override
  String get unknownError => 'একটি ত্রুটি ঘটেছে, আবার চেষ্টা করুন.';

  @override
  String get login => 'লগইন করুন';

  @override
  String get signup => 'সাইন আপ করুন';

  @override
  String get email => 'ইমেইল';

  @override
  String get invalidEmail => 'আপনি একটি অবৈধ ইমেল ঠিকানা প্রবেশ করান.';

  @override
  String get username => 'ব্যবহারকারীর নাম';

  @override
  String get usernameHint => 'যেমন: বইয়ের পোকা';

  @override
  String get usernameLengthError => 'কমপক্ষে 4টি অক্ষর।';

  @override
  String get usernameSpaceError => 'স্পেস ধারণ করা যাবে না।';

  @override
  String get password => 'পাসওয়ার্ড';

  @override
  String get passwordLengthError => 'কমপক্ষে ৬টি অক্ষর।';

  @override
  String get gender => 'লিঙ্গ';

  @override
  String get female => 'মহিলা';

  @override
  String get male => 'পুরুষ';

  @override
  String get preferNotToSay => 'না বলতে পছন্দ করেন';

  @override
  String get birthDate => 'জন্ম তারিখ';

  @override
  String get select => 'নির্বাচন করুন';

  @override
  String get or => 'বা';

  @override
  String get google => 'গুগল';

  @override
  String get noAccountSignup => 'একটি অ্যাকাউন্ট নেই? সাইন আপ করুন';

  @override
  String get haveAccountLogin => 'ইতিমধ্যে একটি অ্যাকাউন্ট আছে? লগইন করুন';

  @override
  String get oneLastStep => 'এক শেষ ধাপ! 🎉';

  @override
  String get completeInfoToContinue => 'চালিয়ে যেতে আপনার তথ্য সম্পূর্ণ করুন।';

  @override
  String get chooseUsername => 'ব্যবহারকারীর নাম নির্বাচন করুন';

  @override
  String get completeRegistration => 'সম্পূর্ণ নিবন্ধন';

  @override
  String get loginNeededTitle => 'লগইন আবশ্যক';

  @override
  String get loginNeededSubtitle =>
      'এই ক্রিয়াটি সম্পাদন করতে আপনাকে লগ ইন করতে হবে৷';

  @override
  String get signInWithGoogle => 'Google দিয়ে সাইন ইন করুন';

  @override
  String get signInWithApple => 'অ্যাপল দিয়ে সাইন ইন করুন';

  @override
  String get otherLoginOptions => 'অন্যান্য লগইন বিকল্প';

  @override
  String get writerPortal => 'লেখক পোর্টাল';

  @override
  String get continuingStories => 'চলছে';

  @override
  String get completedStories => 'সম্পূর্ণ';

  @override
  String get saving => 'সংরক্ষণ করা হচ্ছে...';

  @override
  String get storyPublished => 'গল্প প্রকাশিত!';

  @override
  String get draftCreated => 'খসড়া তৈরি!';

  @override
  String get writeNewStory => 'নতুন গল্প লিখুন';

  @override
  String get noCompletedStories => 'আপনার কাছে এখনও কোনো সম্পূর্ণ গল্প নেই।';

  @override
  String get noStoriesYet => 'আপনার কাছে এখনও কোনো গল্প নেই।';

  @override
  String get untitled => 'শিরোনামহীন';

  @override
  String get draft => 'খসড়া';

  @override
  String get createNewStory => 'নতুন গল্প তৈরি করুন';

  @override
  String get create => 'তৈরি করুন';

  @override
  String get selectCover => 'কভার নির্বাচন করুন';

  @override
  String get storyTitleLabel => 'গল্পের শিরোনাম';

  @override
  String get categoriesLabel => 'বিভাগ (শুধু 1টি নির্বাচন করুন)';

  @override
  String get selectCategory => 'বিভাগ নির্বাচন করুন';

  @override
  String get selectCategorySingle => 'বিভাগ নির্বাচন করুন (শুধু 1টি)';

  @override
  String get heroes => 'হিরোস';

  @override
  String get addCharacterName => 'চরিত্রের নাম যোগ করুন';

  @override
  String get targetAudience => 'লক্ষ্য শ্রোতা';

  @override
  String get adultLabel => 'প্রাপ্তবয়স্ক (18+)';

  @override
  String get descriptionIntro => 'বর্ণনা / পরিচয়';

  @override
  String get writeIntroWithAI => 'AI দিয়ে ইন্ট্রো লিখুন';

  @override
  String get summaryHint =>
      'একটি ভূমিকা বা সারাংশ লিখুন যা পাঠকদের আঁকড়ে রাখে...';

  @override
  String get addTagHint => 'ট্যাগ যোগ করুন (এন্টার টিপুন)';

  @override
  String get copyrights => 'কপিরাইট';

  @override
  String get copyrightType => 'কপিরাইট টাইপ';

  @override
  String get allRightsReserved => 'সর্বস্বত্ব সংরক্ষিত';

  @override
  String get allRightsReservedDesc =>
      'লেখক এই কাজের সমস্ত অধিকারের মালিক। অনুমতি ছাড়া এর কোনো অংশ পুনরুত্পাদন করা যাবে না।';

  @override
  String get publicDomain => 'পাবলিক ডোমেইন';

  @override
  String get publicDomainDesc =>
      'এই কাজ কপিরাইট সীমাবদ্ধতা মুক্ত. যে কেউ এটি ব্যবহার, পরিবর্তন এবং বিতরণ করতে পারে।';

  @override
  String get creativeCommonsAttribution => 'ক্রিয়েটিভ কমন্স (অ্যাট্রিবিউশন)';

  @override
  String get creativeCommonsAttributionDesc =>
      'অন্যরা এই কাজটি ভাগ করে নিতে এবং মানিয়ে নিতে পারে যতক্ষণ না তারা লেখককে উপযুক্ত কৃতিত্ব দেয়।';

  @override
  String get creativeCommonsNonCommercial => 'ক্রিয়েটিভ কমন্স (অবাণিজ্যিক)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'অন্যরা এই কাজটি শুধুমাত্র অ-বাণিজ্যিক উদ্দেশ্যে, ক্রেডিট সহ ভাগ করে নিতে এবং মানিয়ে নিতে পারে।';

  @override
  String get copyrightAccept =>
      'আমি কপিরাইট নিয়ম পড়েছি এবং আমি সম্মত যে আমার গল্পটি আসল।';

  @override
  String get aiRequirementWarning =>
      'অনুগ্রহ করে AI এর জন্য শিরোনাম, বিভাগ এবং অন্তত একটি অক্ষর লিখুন।';

  @override
  String get aiGenerating => 'এআই গল্পের ভূমিকা লিখছে... 🤖';

  @override
  String get introCreated => 'ইন্ট্রো তৈরি! ✨';

  @override
  String get aiNoResponse => 'এআই সাড়া দিতে পারেনি।';

  @override
  String get draftManagement => 'খসড়া ব্যবস্থাপনা';

  @override
  String get published => 'প্রকাশিত';

  @override
  String get completed => 'সম্পূর্ণ';

  @override
  String get storyCompletedMsg =>
      'গল্প সমাপ্ত হিসাবে চিহ্নিত করা হবে.\nএটি দেখায় যে গল্পটি শেষ হয়েছে এবং কোন নতুন অধ্যায় আসবে না।\n\nগল্পটি \'সম্পূর্ণ\' ট্যাবে চলে যাবে।';

  @override
  String get storyContinuingMsg =>
      'গল্পটি চলমান হিসাবে চিহ্নিত করা হবে এবং \'চলমান\' ট্যাবে সরানো হবে৷';

  @override
  String get completeStoryQuestion => 'সম্পূর্ণ গল্প?';

  @override
  String get continueStoryQuestion => 'গল্প চালিয়ে যাবেন?';

  @override
  String get storyCompletedSuccess => 'গল্প শেষ! 🎉';

  @override
  String get storyReactivated => 'গল্প পুনরায় সক্রিয় করা হয়েছে।';

  @override
  String get editStoryDetails => 'গল্পের বিবরণ সম্পাদনা করুন';

  @override
  String get isStoryPaidQuestion => 'এই গল্পের দাম হবে?';

  @override
  String get publishing => 'প্রকাশ করা হচ্ছে...';

  @override
  String get storyPublishedSuccess => 'গল্প প্রকাশিত!';

  @override
  String get chapterUpdated => 'অধ্যায় আপডেট!';

  @override
  String get chapterAdded => 'অধ্যায় যোগ করা হয়েছে';

  @override
  String get wordCountBonus => '🌟 1000+ শব্দ! পয়েন্ট অর্জন করেছে।';

  @override
  String get chapterDeleted => 'অধ্যায় মুছে ফেলা হয়েছে।';

  @override
  String get deleteStoryQuestion => 'গল্প মুছে ফেলবেন?';

  @override
  String get deleteStoryWarning =>
      'এই ক্রিয়াটি পূর্বাবস্থায় ফেরানো যাবে না৷\n\n- গল্প ডাটাবেস থেকে মুছে ফেলা হবে.\n- সব অধ্যায় মুছে ফেলা হবে.\n- এটি পাঠকদের লাইব্রেরি থেকে সরানো হবে৷\n\nআপনি কি নিশ্চিত?';

  @override
  String get yesDelete => 'হ্যাঁ, মুছুন';

  @override
  String get generalStats => 'সাধারণ পরিসংখ্যান';

  @override
  String get totalWords => 'মোট শব্দ';

  @override
  String get totalComments => 'মোট মন্তব্য';

  @override
  String get totalLikes => 'মোট লাইক';

  @override
  String get readDuration => 'পড়ার সময়কাল';

  @override
  String get chapterInteractionAnalysis => 'অধ্যায় ইন্টারঅ্যাকশন বিশ্লেষণ';

  @override
  String get mostRatedChapter => 'সর্বাধিক রেট করা অধ্যায়';

  @override
  String get mostCommentedChapter => 'সর্বাধিক মন্তব্য করা অধ্যায়';

  @override
  String get scopeAnalysis => 'স্কোপ বিশ্লেষণ';

  @override
  String get longestChapter => 'দীর্ঘতম অধ্যায়';

  @override
  String get shortestChapter => 'সংক্ষিপ্ত অধ্যায়';

  @override
  String get noData => 'কোন ডেটা নেই';

  @override
  String get noChaptersAdded => 'এখনো কোন অধ্যায় যোগ করা হয়নি.';

  @override
  String get scheduled => 'নির্ধারিত';

  @override
  String get publishToAddChapters =>
      'প্রথম অধ্যায় যোগ করার জন্য গল্প প্রকাশ করুন.';

  @override
  String get writeNewChapter => 'নতুন অধ্যায় লিখুন';

  @override
  String get untitledChapter => 'শিরোনামহীন অধ্যায়';

  @override
  String get editorLoadError => 'সম্পাদক লোড ত্রুটি';

  @override
  String get chapterUpper => 'অধ্যায়';

  @override
  String get aiWriterAssistant => '✨ এআই লেখক সহকারী';

  @override
  String get continueStory => 'গল্প চালিয়ে যান';

  @override
  String get aiContinueDesc => 'পূর্ববর্তী অধ্যায় বিশ্লেষণ করে এবং চলতে থাকে।';

  @override
  String get createDraftScene => 'খসড়া / দৃশ্য তৈরি করুন';

  @override
  String get aiDraftDesc => 'বিষয় এবং অক্ষর দিন, দৃশ্য তৈরি করুন.';

  @override
  String get fixGrammar => 'ব্যাকরণ ও প্রবাহ ঠিক করুন';

  @override
  String get aiFixDesc => 'বর্তমান পাঠ্য সম্পাদনা করুন।';

  @override
  String get sceneCreator => 'দৃশ্য নির্মাতা';

  @override
  String get sceneTopic => 'দৃশ্যের বিষয়/ইভেন্ট';

  @override
  String get sceneTopicHint => 'যেমন: আহমেদ একটি পুরানো বুক খুঁজে পেয়েছেন...';

  @override
  String get sceneCharacters => 'দৃশ্যে চরিত্র';

  @override
  String get sceneCharactersHint => 'যেমন: আহমেদ, আয়েস...';

  @override
  String get aiReadingHistory =>
      'অতীতের অধ্যায়গুলি পড়া এবং চালিয়ে যাওয়া... 📖';

  @override
  String get storyContinued => 'গল্প চলতে থাকলো! ✨';

  @override
  String get turkish => 'তুর্কি';

  @override
  String get english => 'ইংরেজি';

  @override
  String get russian => 'রাশিয়ান';

  @override
  String get german => 'জার্মান';

  @override
  String get french => 'ফরাসি';

  @override
  String get spanish => 'স্প্যানিশ';

  @override
  String get italian => 'ইতালীয়';

  @override
  String get aiThinking => 'এআই ভাবছে... 🤖';

  @override
  String get added => 'যোগ করা হয়েছে';

  @override
  String get aiResults => 'এআই ফলাফল';

  @override
  String get publishingOptions => 'প্রকাশনার বিকল্প';

  @override
  String get publishNow => 'এখনই প্রকাশ করুন';

  @override
  String get publishNowDesc => 'অধ্যায় সঙ্গে সঙ্গে দৃশ্যমান হয়ে ওঠে.';

  @override
  String get schedulePublish => 'সময়সূচী প্রকাশ';

  @override
  String get schedulePublishDesc =>
      'তারিখ এবং সময় নির্বাচন করতে স্ক্রোল করুন।';

  @override
  String get selectDate => 'তারিখ নির্বাচন করুন';

  @override
  String get deleteChapter => 'অধ্যায় মুছুন';

  @override
  String get deleteChapterConfirm =>
      'আপনি কি এই অধ্যায়টি মুছে ফেলার বিষয়ে নিশ্চিত?';

  @override
  String get draftSaved => 'খসড়া সংরক্ষিত।';

  @override
  String get editChapter => 'অধ্যায় সম্পাদনা করুন';

  @override
  String get newChapter => 'নতুন অধ্যায়';

  @override
  String get chapterTitleLabel => 'অধ্যায়ের শিরোনাম';

  @override
  String wordCount(int count) {
    return '$count শব্দ';
  }

  @override
  String get attention => 'মনোযোগ!';

  @override
  String get seederWarning =>
      'এটি ডাটাবেসে 50 জন ব্যবহারকারী এবং শত শত গল্প যুক্ত করবে। চালিয়ে যান?';

  @override
  String get seederSuccess => 'টেস্ট ডেটা সফলভাবে তৈরি!';

  @override
  String get fixingData => 'ডেটা ঠিক করা হচ্ছে... অনুগ্রহ করে অপেক্ষা করুন।';

  @override
  String get dataFixed =>
      'ডেটা সফলভাবে সংশোধন করা হয়েছে! আপনি এখন অনুসন্ধান করতে পারেন.';

  @override
  String get logoUpdated => 'লোগো আপডেট করা হয়েছে!';

  @override
  String get logoReset => 'ডিফল্ট লোগোতে রিসেট করুন।';

  @override
  String get paymentSuccess => 'পেমেন্ট সফল।';

  @override
  String get requestRejected => 'অনুরোধ প্রত্যাখ্যান করা হয়েছে৷';

  @override
  String get userVerified =>
      'ব্যবহারকারী যাচাই করা হয়েছে! ব্লু টিক দেওয়া হয়েছে।';

  @override
  String get featuredLimitError =>
      'আপনি প্রদর্শনের জন্য শুধুমাত্র 5টি বই যোগ করতে পারেন।';

  @override
  String get addedToFeatured => 'বই শোকেস যোগ করা হয়েছে!';

  @override
  String get removedFromFeatured => 'শোকেস থেকে বই সরানো হয়েছে!';

  @override
  String get addNewPackage => 'নতুন প্যাকেজ যোগ করুন';

  @override
  String get editPackage => 'প্যাকেজ সম্পাদনা করুন';

  @override
  String get coinAmountHint => 'মুদ্রার পরিমাণ (উদাঃ 100)';

  @override
  String get priceHint => 'মূল্য (TL) (EX: 39.99)';

  @override
  String get deleteConfirmation => 'নিশ্চিতকরণ মুছুন';

  @override
  String get packageDeleteWarning => 'এই প্যাকেজটি দোকান থেকে সরানো হবে।';

  @override
  String get adminPanel => 'অ্যাডমিন প্যানেল';

  @override
  String get dashboard => 'ড্যাশবোর্ড';

  @override
  String get sales => 'বিক্রয়';

  @override
  String get payments => 'পেমেন্ট';

  @override
  String get approvals => 'অনুমোদন';

  @override
  String get store => 'দোকান';

  @override
  String get showcase => 'শোকেস';

  @override
  String get settings => 'সেটিংস';

  @override
  String get generalStatus => 'সাধারণ অবস্থা';

  @override
  String get totalRevenue => 'মোট রাজস্ব';

  @override
  String get totalExpense => 'মোট খরচ';

  @override
  String get netProfit => 'নেট লাভ';

  @override
  String get totalSales => 'মোট বিক্রয়';

  @override
  String get paidRequests => 'প্রদত্ত অনুরোধ';

  @override
  String get databaseTools => 'ডাটাবেস টুলস';

  @override
  String get createTestData => 'পরীক্ষার ডেটা তৈরি করুন (50 ব্যবহারকারী)';

  @override
  String get fixData => 'বিদ্যমান ডেটা ঠিক করুন (কীওয়ার্ড যোগ করুন)';

  @override
  String get searchNameOrEmail => 'নাম বা ইমেল খুঁজুন';

  @override
  String get noRecordFound => 'কোন রেকর্ড পাওয়া যায়নি.';

  @override
  String get noRequests => 'কোনো আপিল নেই।';

  @override
  String get noPendingRequests => 'কোন মুলতুবি আপিল.';

  @override
  String get noEmail => 'কোনো ইমেল নেই';

  @override
  String get noPackagesAdd => 'কোনো প্যাকেজ নেই। যোগ করুন (+)';

  @override
  String get codexCoin => 'কোডেক্স কয়েন';

  @override
  String get searchBookTitle => 'বইয়ের শিরোনাম খুঁজুন...';

  @override
  String get bookNotFound => 'বই পাওয়া যায়নি.';

  @override
  String showcaseNumber(int number) {
    return 'শোকেস নম্বর: $number';
  }

  @override
  String get addToShowcase => 'শোকেসে যোগ করুন';

  @override
  String get full5of5 => 'পূর্ণ (5/5)';

  @override
  String get appearanceLogo => 'উপস্থিতি এবং লোগো';

  @override
  String get currentLogo => 'বর্তমান লোগো';

  @override
  String get uploadLogo => 'লোগো আপলোড করুন';

  @override
  String get resetToDefault => 'ডিফল্টে রিসেট করুন';

  @override
  String logoSize(int size) {
    return 'লোগো সাইজ: ${size}px';
  }

  @override
  String get themeColors => 'থিম রং';

  @override
  String get primaryColor => 'প্রাথমিক রঙ';

  @override
  String get backgroundColor => 'ব্যাকগ্রাউন্ড কালার';

  @override
  String get pickColor => 'রঙ চয়ন করুন';

  @override
  String get editorsChoice => 'সম্পাদকের পছন্দ';

  @override
  String get readNow => 'এখন পড়ুন';

  @override
  String get storiesOfTheDay => 'দিনের গল্প 📅';

  @override
  String get completedStoriesSection => 'সম্পূর্ণ গল্প ✅';

  @override
  String get codexPicks => 'কোডেক্স পিকস ✨';

  @override
  String get immersiveStories => 'নিমজ্জিত গল্প 😲';

  @override
  String get codexOriginals => 'কোডেক্স অরিজিনালস';

  @override
  String get popularTrend => 'জনপ্রিয় এবং ট্রেন্ডিং';

  @override
  String get browseCategories => 'বিভাগ ব্রাউজ করুন';

  @override
  String get homeTab => 'বাড়ি';

  @override
  String get exploreTab => 'অন্বেষণ';

  @override
  String get writeTab => 'লিখুন';

  @override
  String get libraryTab => 'লাইব্রেরি';

  @override
  String get profileTab => 'প্রোফাইল';

  @override
  String get codexAiEnabled => 'কোডেক্স এআই সক্ষম';

  @override
  String get aiRequirementTitle => '💡 সিস্টেমের প্রয়োজনীয়তা';

  @override
  String get aiRequirementBody =>
      'কোডেক্স এআই হল একটি উচ্চ-ক্ষমতাসম্পন্ন বুদ্ধিমত্তা যা গল্পের চরিত্রগুলির সাথে রিয়েল-টাইম ইন্টারঅ্যাকশনের অনুমতি দেয়। সেরা অভিজ্ঞতার জন্য, আমরা নিম্নলিখিত চশমাগুলি সুপারিশ করি:';

  @override
  String get aiWarningRisk =>
      '⚠️ সতর্কতা: প্রয়োজনীয়তার নীচে থাকা ডিভাইসগুলি পিছিয়ে বা অপ্রত্যাশিত ক্র্যাশের সম্মুখীন হতে পারে।';

  @override
  String get aiMinRam => '• ন্যূনতম 4GB RAM (6GB+ প্রস্তাবিত)';

  @override
  String get aiGpuRequired => '• OpenCL সমর্থন সহ GPU';

  @override
  String get startAiChat => 'এআই চ্যাট শুরু করুন';

  @override
  String get writersOfWeek => 'সপ্তাহের লেখক';

  @override
  String get mostActive => 'সবচেয়ে সক্রিয়';

  @override
  String get continueReading => 'পড়া চালিয়ে যান';

  @override
  String get whereYouLeftOff => 'যেখানে আপনি বন্ধ ছেড়ে';

  @override
  String get noStories => 'এখনো কোনো গল্প নেই।';

  @override
  String get writersFlow => 'লেখকদের প্রবাহ';

  @override
  String get storyDownloading => 'গল্প ডাউনলোড হচ্ছে...';

  @override
  String get downloadComplete => 'ডাউনলোড সম্পূর্ণ!';

  @override
  String get deleteConfirmationTitle => 'মুছবেন?';

  @override
  String get deleteConfirmationBody =>
      'এই গল্পটি আপনার ডিভাইস থেকে মুছে ফেলা হবে।';

  @override
  String get downloadsDeleted => 'ডাউনলোড মুছে ফেলা হয়েছে।';

  @override
  String get addedToLibrary => 'লাইব্রেরিতে যোগ করা হয়েছে!';

  @override
  String get removedFromLibrary => 'লাইব্রেরি থেকে সরানো হয়েছে।';

  @override
  String get offlineWarning => 'কোন ইন্টারনেট এবং গল্প ডাউনলোড করা হয় না.';

  @override
  String get offlineSelectChapter =>
      'অফলাইন মোড: অনুগ্রহ করে একটি অধ্যায় নির্বাচন করুন।';

  @override
  String get noChapters => 'এখনও কোন অধ্যায়.';

  @override
  String get chapter => 'অধ্যায়';

  @override
  String get chapters => 'অধ্যায়';

  @override
  String get chapterNotDownloaded => 'এই অধ্যায় ডাউনলোড করা হয় না!';

  @override
  String get lockedChapter => 'লক করা অধ্যায়';

  @override
  String get lockedContentWarning =>
      'এটি একটি কোডেক্স অরিজিনাল কন্টেন্ট। পড়ার জন্য আপনাকে অবশ্যই আনলক করতে হবে।';

  @override
  String get unlock => 'আনলক';

  @override
  String get unlockCost => 'খরচ: 5 কয়েন';

  @override
  String get chapterUnlockedEnjoy => 'অধ্যায় আনলক! উপভোগ করুন।';

  @override
  String get insufficientCoins => 'অপর্যাপ্ত কয়েন';

  @override
  String get insufficientCoinsBody =>
      'আপনার যথেষ্ট ব্যালেন্স নেই। দোকানে যেতে?';

  @override
  String get goToStore => 'স্টোরে যান';

  @override
  String get tipSent => 'টিপ পাঠানো হয়েছে!';

  @override
  String get supportAuthor => 'সমর্থন লেখক';

  @override
  String get supportAuthorBody =>
      'আপনি যদি এই গল্পটি পছন্দ করেন তবে আপনি লেখককে সমর্থন করার জন্য কয়েন পাঠাতে পারেন।';

  @override
  String get likes => 'পছন্দ';

  @override
  String get comments => 'মন্তব্য';

  @override
  String get views => 'ভিউ';

  @override
  String get readingTime => 'মিনিট পড়া';

  @override
  String get offlineMode => 'অফলাইন মোড';

  @override
  String get storyDownloadedOfflineMsg =>
      'এই গল্প ডাউনলোড করা হয়. আপনি পড়া শুরু করতে পারেন.';

  @override
  String get deleteOfflineData => 'গল্প মুছুন (অফলাইন ডেটা)';

  @override
  String get noInternetOrStoryNotFound =>
      'কোন ইন্টারনেট বা গল্প পাওয়া যায়নি.';

  @override
  String get author => 'লেখক';

  @override
  String get noSummary => 'সারসংক্ষেপ নেই।';

  @override
  String get summary => 'সারাংশ';

  @override
  String get characters => 'হিরোস';

  @override
  String get adultWarning => 'প্রাপ্তবয়স্ক (18+)';

  @override
  String get general => 'সাধারণ';

  @override
  String get copyrightUnknown => 'কপিরাইট অজানা';

  @override
  String get startReading => 'পড়া শুরু করুন';

  @override
  String get youMayAlsoLike => 'আপনি পছন্দ করতে পারেন';

  @override
  String get cost5Coins => 'খরচ: 5 কয়েন';

  @override
  String get chapterUnlockedMsg => 'অধ্যায় আনলক! উপভোগ করুন।';

  @override
  String get tipSentMsg => 'টিপ পাঠানো হয়েছে!';

  @override
  String get downloadCompleteMsg => 'ডাউনলোড সম্পূর্ণ!';

  @override
  String get insufficientBalance => 'অপর্যাপ্ত ভারসাম্য';

  @override
  String get tipSentSuccess => 'টিপ পাঠানো হয়েছে! 🎉';

  @override
  String get chapterLockedTitle => 'অধ্যায় লকড';

  @override
  String get chapterLockedDesc =>
      'পড়ার জন্য আপনাকে অবশ্যই এই কোডেক্স অরিজিনাল অধ্যায়টি আনলক করতে হবে।';

  @override
  String get unlockWith5Coins => '5 কয়েন দিয়ে আনলক করুন';

  @override
  String get addInlineComment => 'ইনলাইন মন্তব্য যোগ করুন';

  @override
  String get commentedText => 'মন্তব্য করা পাঠ্য:';

  @override
  String get yourComment => 'আপনার মন্তব্য:';

  @override
  String get writeYourOpinion => 'আপনার মতামত লিখুন...';

  @override
  String get saveComment => 'মন্তব্য সংরক্ষণ করুন';

  @override
  String get inlineCommentSaved => 'ইনলাইন মন্তব্য সংরক্ষিত!';

  @override
  String get chapterComments => 'অধ্যায় মন্তব্য';

  @override
  String get inlineComments => 'ইনলাইন মন্তব্য';

  @override
  String get beFirstToComment => 'মন্তব্য প্রথম হতে!';

  @override
  String get noInlineComments =>
      'এখনও কোন ইনলাইন মন্তব্য. একটি যোগ করতে পাঠ্য নির্বাচন করুন!';

  @override
  String get writeChapterComment => 'আপনার মন্তব্য লিখুন...';

  @override
  String get commentSent => 'মন্তব্য পাঠানো হয়েছে!';

  @override
  String get appearanceSettings => 'চেহারা সেটিংস';

  @override
  String get theme => 'থিম';

  @override
  String get dayTheme => 'দিন';

  @override
  String get sepiaTheme => 'সেপিয়া';

  @override
  String get nightTheme => 'রাত্রি';

  @override
  String get fontSize => 'ফন্ট সাইজ';

  @override
  String get fontType => 'ফন্ট টাইপ';

  @override
  String get defaultFont => 'ডিফল্ট';

  @override
  String get serifFont => 'সেরিফ';

  @override
  String get monospaceFont => 'মনোস্পেস';

  @override
  String get supportWriterTitle => 'সাপোর্ট রাইটার 🎁';

  @override
  String get supportWriterDesc => 'লেখককে ধন্যবাদ জানাতে কয়েন পাঠান।';

  @override
  String get editProfile => 'প্রোফাইল সম্পাদনা করুন';

  @override
  String get setProfilePic => 'প্রোফাইল ছবি সেট করুন';

  @override
  String get setCoverPic => 'কভার ছবি সেট করুন';

  @override
  String get usernameError =>
      'ব্যবহারকারীর নাম অবশ্যই কমপক্ষে 4টি অক্ষরের হতে হবে এবং কোনও স্পেস নেই৷';

  @override
  String get basicInfo => 'মৌলিক তথ্য';

  @override
  String get displayName => 'DISPLAY NAME';

  @override
  String get usernameLabel => 'USERNAME';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'বিস্তারিত';

  @override
  String get location => 'LOCATION';

  @override
  String get birthDateLabel => 'জন্ম তারিখ (DD-MM-YYYY)';

  @override
  String get writingStyle => 'লেখার ধরন';

  @override
  String get website => 'ওয়েবসাইট';

  @override
  String get favGenre => 'প্রিয় জেনার';

  @override
  String get updateFullStory => 'সম্পূর্ণ গল্প আপডেট করুন';

  @override
  String get updated => 'আপডেট করা হয়েছে!';

  @override
  String get writerWallet => 'লেখক ওয়ালেট 💰';

  @override
  String get pleaseLogin => 'লগইন করুন.';

  @override
  String get walletNotFound => 'ওয়ালেট ডেটা পাওয়া যায়নি।';

  @override
  String get activateWallet => 'ওয়ালেট সক্রিয় করুন';

  @override
  String get totalEarnings => 'মোট আয়';

  @override
  String get earned => 'অর্জিত';

  @override
  String get commission => 'কমিশন';

  @override
  String get net => 'নেট';

  @override
  String get withdrawMoney => 'টাকা তুলে নিন';

  @override
  String get lastTransactions => 'শেষ লেনদেন';

  @override
  String get noTransactions => 'এখনো কোনো লেনদেন হয়নি।';

  @override
  String get boughtChapter => 'একটি অধ্যায় কিনেছেন';

  @override
  String get withdrawalRequest => 'প্রত্যাহারের অনুরোধ';

  @override
  String withdrawableAmount(double amount) {
    return 'প্রত্যাহারযোগ্য: $amount ₺';
  }

  @override
  String get fullName => 'পুরো নাম';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'পরিমাণ (TL)';

  @override
  String get submitRequest => 'অনুরোধ জমা দিন';

  @override
  String get requestReceived => 'প্রত্যাহারের অনুরোধ গৃহীত!';

  @override
  String get newFollower => 'নতুন ফলোয়ার 🎉';

  @override
  String get startedFollowingYou => 'আপনাকে অনুসরণ করা শুরু করেছে!';

  @override
  String get unfollow => 'অনুসরণ বন্ধ করুন';

  @override
  String get follow => 'অনুসরণ করুন';

  @override
  String get weeklyRank => 'সাপ্তাহিক র‌্যাঙ্ক';

  @override
  String youAreRanked(int rank) {
    return 'আপনি #$rank স্থান পেয়েছেন';
  }

  @override
  String get readingStats => 'পড়া পরিসংখ্যান';

  @override
  String get words => 'শব্দ';

  @override
  String get books => 'বই';

  @override
  String get points => 'পয়েন্ট';

  @override
  String get streak => 'স্ট্রীক';

  @override
  String get badgeCollection => 'ব্যাজ সংগ্রহ';

  @override
  String get favGenres => 'প্রিয় ধারা';

  @override
  String get viewTable => 'টেবিল দেখুন';

  @override
  String get stories => 'গল্প';

  @override
  String get boards => 'বোর্ড';

  @override
  String get achievements => 'অর্জন';

  @override
  String get about => 'সম্পর্কে';

  @override
  String get addNewPhoto => 'নতুন ফটো যোগ করুন';

  @override
  String get uploading => 'আপলোড হচ্ছে...';

  @override
  String get boardEmpty => 'বোর্ড খালি';

  @override
  String get sharePhoto => 'ছবি শেয়ার করুন';

  @override
  String get writeDescription => 'বর্ণনা লিখুন...';

  @override
  String get fastUploadStarted => 'দ্রুত আপলোড শুরু হয়েছে...';

  @override
  String get success => 'সাফল্য!';

  @override
  String get deletePhotoWarning =>
      'এই ফটো আপনার বোর্ড থেকে স্থায়ীভাবে মুছে ফেলা হবে.';

  @override
  String get photoDeleted => 'ছবি মুছে ফেলা হয়েছে।';

  @override
  String get wordHunter => 'শব্দ শিকারী';

  @override
  String get chapterBeast => 'চ্যাপ্টার বিস্ট';

  @override
  String get masterWriter => 'মাস্টার লেখক';

  @override
  String get wordWizard => 'ওয়ার্ড উইজার্ড';

  @override
  String get commentator => 'মন্তব্যকারী';

  @override
  String get critic => 'সমালোচক';

  @override
  String get phenomenon => 'ফেনোমেনন';

  @override
  String get explorer => 'এক্সপ্লোরার';

  @override
  String get streakCatcher => 'স্ট্রিক ক্যাচার';

  @override
  String get librarian => 'গ্রন্থাগারিক';

  @override
  String noStoriesInCat(String category) {
    return '\'$category\'-এ কোনো গল্প নেই।';
  }

  @override
  String get messages => 'বার্তা';

  @override
  String get noMessagesYet => 'এখনও কোন বার্তা নেই.';

  @override
  String get searchUser => 'ব্যবহারকারী অনুসন্ধান করুন...';

  @override
  String get userNotFound => 'ব্যবহারকারী পাওয়া যায়নি';

  @override
  String get noChatHistory => 'কোন ইতিহাস নেই। হ্যালো বলুন! 👋';

  @override
  String get photoMessage => '📷 ছবি';

  @override
  String get writeMessage => 'বার্তা লিখুন...';

  @override
  String get rooms => 'রুম';

  @override
  String get pinnedMessages => 'পিন করা বার্তা';

  @override
  String slowModeHint(int count) {
    return 'স্লো মোড সক্রিয় (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return '$roomName এ বার্তা...';
  }

  @override
  String get searchMessagesHint => 'বার্তাগুলিতে অনুসন্ধান করুন...';

  @override
  String get channelType => 'চ্যানেলের ধরন';

  @override
  String get generalChannel => 'সাধারণ (সবাই পোস্ট করতে পারেন)';

  @override
  String get announcementChannel => 'ঘোষণা চ্যানেল';

  @override
  String get onlyAdminsCanPost => 'শুধুমাত্র অ্যাডমিনরা পোস্ট করতে পারেন।';

  @override
  String get channelName => 'চ্যানেলের নাম';

  @override
  String get readingBuddy => 'পড়া বন্ধু';

  @override
  String get matchModeClosed => 'ম্যাচ মোড বন্ধ';

  @override
  String get matchModeDesc =>
      'আপনার মতো একই বই পড়া লোকেদের সাথে দেখা করতে ম্যাচ সিস্টেম সক্ষম করুন।\n\nআপনার ফটো এবং আগ্রহ আপনার কার্ড হিসাবে কাজ করবে।';

  @override
  String get startMatching => 'ম্যাচিং শুরু করুন';

  @override
  String get whoAreYouLookingFor => 'আপনি কাকে খুঁজছেন?';

  @override
  String get everyone => 'সবাই';

  @override
  String get matchFound => '🔥 মিল পাওয়া গেছে!';

  @override
  String matchedWith(String name) {
    return 'আপনি $name এর সাথে মিলেছেন!';
  }

  @override
  String get startChattingDesc =>
      'আপনি বার্তা স্ক্রীনে চ্যাটিং শুরু করতে পারেন।';

  @override
  String get keepSwiping => 'সোয়াইপ করতে থাকুন';

  @override
  String get writeMessageBtn => 'বার্তা লিখুন';

  @override
  String get noOneLeft => 'আপাতত কোনো ম্যাচ বাকি নেই।';

  @override
  String noOneInCat(String category) {
    return '$category এ কাউকে পাওয়া যায়নি।';
  }

  @override
  String get resetHistoryRetry => 'ইতিহাস রিসেট করুন এবং পুনরায় চেষ্টা করুন';

  @override
  String get sameBookReason => 'একই বই পড়া 📖';

  @override
  String get commonInterestsReason => 'সাধারণ আগ্রহ 🎭';

  @override
  String get discoverNewReason => 'নতুন কাউকে আবিষ্কার করুন 👋';

  @override
  String get myLibrary => 'আমার লাইব্রেরি';

  @override
  String get downloads => 'ডাউনলোড';

  @override
  String get libraryEmpty => 'লাইব্রেরি খালি।\nএক্সপ্লোর থেকে গল্প যোগ করুন!';

  @override
  String get downloadsEmpty =>
      'কোন ডাউনলোড নেই.\nআপনি গল্পের বিবরণ থেকে ডাউনলোড করতে পারেন।';

  @override
  String get deletingAllNotifications => 'সমস্ত বিজ্ঞপ্তি মুছে ফেলা হচ্ছে...';

  @override
  String get noNotificationsToDelete => 'মুছে ফেলার জন্য কোন বিজ্ঞপ্তি নেই।';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count বিজ্ঞপ্তিগুলি মুছে ফেলা হয়েছে৷';
  }

  @override
  String deleteError(String error) {
    return 'মুছে ফেলার ক্ষেত্রে ত্রুটি: $error';
  }

  @override
  String get notifications => 'বিজ্ঞপ্তি';

  @override
  String get deleteAllConfirm => 'সব মুছুন';

  @override
  String get deleteAllWarning =>
      'সমস্ত বিজ্ঞপ্তি মুছে ফেলা হবে. আপনি কি নিশ্চিত?';

  @override
  String get profileInfoMissing =>
      'প্রোফাইল তথ্য অনুপস্থিত. বিজ্ঞপ্তি নিবন্ধন ত্রুটি.';

  @override
  String get noNotifications => 'এখনও কোন বিজ্ঞপ্তি নেই.';

  @override
  String get newChapterPrefix => 'নতুন অধ্যায়:';

  @override
  String get newInlineCommentTitle => 'নতুন ইনলাইন মন্তব্য 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name আপনার নির্বাচনের উপর মন্তব্য করেছে।';
  }

  @override
  String get deleteAccountWarning =>
      'আপনি 30 দিনের মধ্যে লগইন করলে, আপনি আপনার অ্যাকাউন্ট পুনরুদ্ধার করতে পারেন।\n30 দিন পরে, সমস্ত ডেটা স্থায়ীভাবে মুছে ফেলা হবে।';

  @override
  String get continueBtn => 'চালিয়ে যান';

  @override
  String get securityCheck => 'নিরাপত্তা চেক';

  @override
  String get enterPasswordConfirm => 'নিশ্চিত করতে পাসওয়ার্ড লিখুন.';

  @override
  String get verificationRequest => 'যাচাইকরণের অনুরোধ';

  @override
  String get verificationRequestDesc =>
      'আপনি কি নিশ্চিত করেন যে আপনার অ্যাকাউন্টটি আসল এবং উল্লেখযোগ্য?\n\nঅ্যাডমিন প্যানেলে একটি অনুরোধ তৈরি করা হবে।';

  @override
  String get submitApplication => 'আবেদন জমা দিন';

  @override
  String get applicationSent => 'আবেদন সফলভাবে পাঠানো হয়েছে!';

  @override
  String get verifiedAccount => 'যাচাইকৃত অ্যাকাউন্ট';

  @override
  String get applicationUnderReview => 'রিভিউ অধীনে আবেদন';

  @override
  String get requestVerification => 'যাচাইকরণের অনুরোধ করুন';

  @override
  String get account => 'অ্যাকাউন্ট';

  @override
  String get logout => 'লগআউট';

  @override
  String get codexStore => 'কোডেক্স স্টোর 💎';

  @override
  String get webPaymentNotSupported => 'ওয়েব পেমেন্ট সমর্থিত নয়';

  @override
  String get useMobileForCoins =>
      'কয়েন কিনতে বা বিজ্ঞাপন দেখতে আমাদের মোবাইল অ্যাপ ব্যবহার করুন।';

  @override
  String get paymentFailed => 'পেমেন্ট ব্যর্থ হয়েছে.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'সফলতার ! $amount কয়েন লোড হয়েছে।';
  }

  @override
  String get freeCoin => 'ফ্রি কয়েন';

  @override
  String get watchAdEarnCoin => 'বিজ্ঞাপন দেখুন, 1 কয়েন উপার্জন করুন!';

  @override
  String get watch => 'দেখুন';

  @override
  String get googlePlayPackages => 'গুগল প্লে প্যাকেজ';

  @override
  String get appStorePackages => 'অ্যাপ স্টোর প্যাকেজ';

  @override
  String get productNotFound => 'পণ্য পাওয়া যায়নি.';

  @override
  String get storeConnectionFailed => 'স্টোর সংযোগ ব্যর্থ হয়েছে৷';

  @override
  String get leaderboard => 'লিডারবোর্ড 🏆';

  @override
  String get metricWord => 'শব্দ';

  @override
  String get metricRating => 'রেটিং';

  @override
  String get metricFollower => 'অনুগামী';

  @override
  String shareImageText(String url) {
    return 'কোডেক্স অ্যাপে এটি দেখুন: $url';
  }

  @override
  String get ended => 'শেষ';

  @override
  String get continueReadingBtn => 'পড়া চালিয়ে যান';

  @override
  String get newMatchGreeting => 'এটা একটা ম্যাচ! হ্যালো বলুন 👋';

  @override
  String get ongoing => 'চলমান';

  @override
  String get newStory => 'নতুন গল্প';

  @override
  String get categorySelectLabel => 'বিভাগ নির্বাচন';

  @override
  String get youngAdult => 'তরুণ প্রাপ্তবয়স্ক';

  @override
  String get newAdult => 'নতুন প্রাপ্তবয়স্ক';

  @override
  String get adult => 'প্রাপ্তবয়স্ক';

  @override
  String get createStoryTitle => 'গল্প তৈরি করুন';

  @override
  String get createButton => 'তৈরি করুন';

  @override
  String get coverSelect => 'কভার নির্বাচন করুন';

  @override
  String get pickCategory => 'বিভাগ বাছাই করুন';

  @override
  String get addCharacterLabel => 'অক্ষর যোগ করুন';

  @override
  String get targetAudienceLabel => 'লক্ষ্য শ্রোতা';

  @override
  String get descriptionIntroLabel => 'ভূমিকা / বর্ণনা';

  @override
  String get aiIntroButton => 'AI দিয়ে ইন্ট্রো লিখুন';

  @override
  String get introHint => 'সংক্ষেপে আপনার গল্পের পরিচয় দিন...';

  @override
  String get addTagLabel => 'ট্যাগ যোগ করুন';

  @override
  String get copyrightsLabel => 'কপিরাইট';

  @override
  String get copyrightTypeLabel => 'কপিরাইট টাইপ';

  @override
  String get copyrightAcceptLabel => 'আমি কপিরাইট এবং নিয়ম স্বীকার করি।';

  @override
  String get searchHint => 'বই, বিষয় বা ট্যাগ অনুসন্ধান করুন...';

  @override
  String categorySearchHint(String categoryName) {
    return '$categoryName এ অনুসন্ধান করুন...';
  }

  @override
  String get works => 'কাজ করে';

  @override
  String get woman => 'নারী';

  @override
  String get man => 'মানুষ';

  @override
  String get startChatting => 'চ্যাটিং শুরু করুন';

  @override
  String get matchScreenTitle => 'ম্যাচ স্ক্রীন';

  @override
  String get filter => 'ফিল্টার';

  @override
  String get noMatchesLeft => 'কোনো ম্যাচ বাকি নেই';

  @override
  String noMatchesFilter(String gender) {
    return '$gender এ কোনো মিল নেই';
  }

  @override
  String get resetHistory => 'ইতিহাস রিসেট করুন';

  @override
  String get notSpecified => 'নির্দিষ্ট করা হয়নি';

  @override
  String get catAction => 'অ্যাকশন';

  @override
  String get catSciFi => 'সাই-ফাই';

  @override
  String get catDystopia => 'ডিস্টোপিয়ান';

  @override
  String get catFantasy => 'ফ্যান্টাসি';

  @override
  String get catTeen => 'টিন ফিকশন';

  @override
  String get catChickLit => 'চিকলিট';

  @override
  String get catThriller => 'থ্রিলার';

  @override
  String get catMystery => 'রহস্য';

  @override
  String get catHorror => 'হরর';

  @override
  String get catWerewolf => 'ওয়্যারউলফ';

  @override
  String get catNonFiction => 'নন-ফিকশন';

  @override
  String get catHumor => 'হাস্যরস';

  @override
  String get catParanormal => 'প্যারানরমাল';

  @override
  String get catRomance => 'রোমান্স';

  @override
  String get catSpiritual => 'আধ্যাত্মিক';

  @override
  String get catPoetry => 'কবিতা';

  @override
  String get catHistorical => 'ঐতিহাসিক কথাসাহিত্য';

  @override
  String get catVampire => 'ভ্যাম্পায়ার';

  @override
  String get catLiterary => 'সাহিত্যিক কথাসাহিত্য';

  @override
  String get catFanfic => 'ফ্যানফিক';

  @override
  String get catDrama => 'নাটক';

  @override
  String get catFuturistic => 'ভবিষ্যৎবাদী';

  @override
  String get catClassics => 'ক্লাসিক';

  @override
  String get catBiography => 'জীবনী';

  @override
  String get catPhilosophy => 'দর্শন';

  @override
  String get catNovella => 'উপন্যাস';

  @override
  String get cantStopReading => 'পড়া বন্ধ করা যাবে না';

  @override
  String get home => 'বাড়ি';

  @override
  String get explore => 'অন্বেষণ';

  @override
  String get write => 'লিখুন';

  @override
  String get library => 'লাইব্রেরি';

  @override
  String get profile => 'প্রোফাইল';

  @override
  String get writersOfTheWeek => 'সপ্তাহের লেখক';

  @override
  String get downloaded => 'ডাউনলোড করা হয়েছে';

  @override
  String get emptyLibrary =>
      'লাইব্রেরি খালি। এক্সপ্লোর থেকে নতুন গল্প যোগ করুন।';

  @override
  String get emptyDownloads => 'এখনও কোন গল্প ডাউনলোড করা হয়নি.';

  @override
  String get sendTip => 'টিপ পাঠান';

  @override
  String get profileTitle => 'প্রোফাইল';

  @override
  String get followers => 'অনুসারী';

  @override
  String get following => 'অনুসরণ করছে';

  @override
  String get readingLists => 'সংগ্রহ';

  @override
  String get aboutMe => 'আমার সম্পর্কে';

  @override
  String get joined => 'যোগদান করেছেন';

  @override
  String get logOut => 'লগআউট';

  @override
  String get deleteAccount => 'অ্যাকাউন্ট মুছুন';

  @override
  String get noWorksYet => 'এখনও কোন কাজ শেয়ার করা হয়েছে.';

  @override
  String get noReadingLists => 'এখনো কোনো পড়ার তালিকা তৈরি করা হয়নি।';

  @override
  String get editProfileTitle => 'প্রোফাইল সম্পাদনা করুন';

  @override
  String get changeProfilePhoto => 'প্রোফাইল ফটো পরিবর্তন করুন';

  @override
  String get changeCoverPhoto => 'কভার ফটো পরিবর্তন করুন';

  @override
  String get enterUsername => 'ব্যবহারকারীর নাম লিখুন';

  @override
  String get bioHint => 'সংক্ষেপে নিজেকে বর্ণনা করুন...';

  @override
  String get websiteHint => 'ওয়েবসাইট বা সোশ্যাল মিডিয়া লিঙ্ক';

  @override
  String get locationHint => 'শহর, দেশ';

  @override
  String get saveChanges => 'পরিবর্তনগুলি সংরক্ষণ করুন';

  @override
  String get profileUpdated => 'প্রোফাইল সফলভাবে আপডেট হয়েছে!';

  @override
  String get uploadingImage => 'ছবি আপলোড করা হচ্ছে...';

  @override
  String get imageUploadError => 'ছবি আপলোড করার সময় ত্রুটি।';

  @override
  String get enterValidUrl => 'একটি বৈধ URL লিখুন.';

  @override
  String get createdBoards => 'বোর্ড তৈরি করা হয়েছে';

  @override
  String get earnedBadges => 'অর্জিত ব্যাজ';

  @override
  String get totalPoints => 'মোট পয়েন্ট';

  @override
  String get userBio => 'ব্যবহারকারীর বায়ো';

  @override
  String get noBadgesYet => 'এখনও কোন ব্যাজ অর্জিত.';

  @override
  String get supportButton => 'সমর্থন';

  @override
  String get sendGift => 'উপহার পাঠান';

  @override
  String get gift => 'উপহার';

  @override
  String get supportConfirmTitle => 'সাপোর্ট রাইটার';

  @override
  String get supportConfirmMsg =>
      'আপনি কি এই গল্পটিকে সমর্থন করার জন্য কয়েন পাঠাতে চান?';

  @override
  String get giftSentThanks => 'আপনার সমর্থনের জন্য ধন্যবাদ! 🎁';

  @override
  String get onlineStatus => 'অনলাইন';

  @override
  String get offlineStatus => 'অফলাইন';

  @override
  String get typingStatus => 'টাইপ করা হচ্ছে...';

  @override
  String lastSeen(String time) {
    return 'শেষবার দেখা হয়েছে: $time';
  }

  @override
  String get typeSomething => 'কিছু টাইপ করুন...';

  @override
  String get deleteChatTitle => 'চ্যাট মুছুন';

  @override
  String get deleteChatConfirm =>
      'এই চ্যাট স্থায়ীভাবে মুছে ফেলা হবে. আপনি কি নিশ্চিত?';

  @override
  String get blockUserTitle => 'ব্যবহারকারীকে ব্লক করুন';

  @override
  String get blockUserConfirm =>
      'আপনি কি এই ব্যবহারকারীকে ব্লক করার বিষয়ে নিশ্চিত?';

  @override
  String get muteNotifications => 'বিজ্ঞপ্তিগুলি নিঃশব্দ করুন';

  @override
  String get unmuteNotifications => 'বিজ্ঞপ্তি আনমিউট করুন';

  @override
  String get yesterday => 'গতকাল';

  @override
  String get audioMessage => 'অডিও বার্তা';

  @override
  String get videoMessage => 'ভিডিও';

  @override
  String get fileMessage => 'ফাইল';

  @override
  String get markAllRead => 'সব পড়া হিসেবে চিহ্নিত করুন';

  @override
  String get clearAll => 'সব সাফ করুন';

  @override
  String get notificationSettings => 'বিজ্ঞপ্তি সেটিংস';

  @override
  String newFollowerNotif(String name) {
    return '$name আপনাকে অনুসরণ করা শুরু করেছে।';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name আপনার গল্প পছন্দ করেছে: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name আপনার গল্পে মন্তব্য করেছে।';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'নতুন অধ্যায়';
  }

  @override
  String get systemMessage => 'সিস্টেম বার্তা';

  @override
  String get earlier => 'এর আগে';

  @override
  String get newNotif => 'নতুন';

  @override
  String get monthlyRank => 'মাসিক র‌্যাঙ্ক';

  @override
  String get allTimeRank => 'সব সময়';

  @override
  String get topWriters => 'শীর্ষ লেখক';

  @override
  String get topReaders => 'শীর্ষ পাঠক';

  @override
  String get rankColumn => 'পদমর্যাদা';

  @override
  String get scoreColumn => 'স্কোর';

  @override
  String get userColumn => 'ব্যবহারকারী';

  @override
  String get retention => 'ধরে রাখা';

  @override
  String get audience => 'শ্রোতা';

  @override
  String get avgReadingTime => 'গড় পড়ার সময়';

  @override
  String get readerRetention => 'পাঠক ধরে রাখা';

  @override
  String get ageGroups => 'বয়স গ্রুপ';

  @override
  String get dailyReadsTitle => 'দৈনিক পঠিত (গত 14 দিন)';

  @override
  String get noDailyData => 'এখনও কোন দৈনিক ডেটা নেই।';

  @override
  String get dailyDataDesc =>
      'পড়া শুরু হওয়ার সাথে সাথে আপনি এখানে তারিখ-ভিত্তিক গ্রাফ দেখতে পাবেন।';

  @override
  String get noReadingData => 'এখনও কোন পড়া তথ্য.';

  @override
  String get readingDataDesc =>
      'পাঠকরা অধ্যায়গুলি পড়ার সাথে সাথে গ্রাফ প্রদর্শিত হবে।';

  @override
  String get realReadingStats => 'অধ্যায় দ্বারা বাস্তব পড়া পরিসংখ্যান';

  @override
  String get noAudienceData => 'পর্যাপ্ত দর্শক ডেটা নেই।';

  @override
  String get audienceDataDesc => 'শ্রোতা বাড়ার সাথে সাথে ডেটা উপস্থিত হবে।';

  @override
  String get writerSubscription => 'লেখক সাবস্ক্রিপশন';

  @override
  String get subscribe => 'সাবস্ক্রাইব করুন';

  @override
  String get subscribed => 'সদস্যতা';

  @override
  String subscriptionInfo(int amount) {
    return 'সদস্যতা: $amount কয়েন / মাস';
  }

  @override
  String get subscribeConfirm => 'আপনি কি সদস্যতা নিতে চান?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'মাসিক সাবস্ক্রাইব করে লেখককে $name সমর্থন করুন।\n\nখরচ: $name কয়েন';
  }

  @override
  String get insufficientCoinsSub => 'অপর্যাপ্ত ব্যালেন্স। দোকানে যেতে?';

  @override
  String get subscriptionSuccess => 'সফলভাবে সদস্যতা নেওয়া হয়েছে!';

  @override
  String get subscriptionRevenue => 'রাজস্ব সুবিধা থেকে লাভবান';

  @override
  String get shareQuote => 'শেয়ার কোট';

  @override
  String get shareAsImage => 'ছবি হিসেবে শেয়ার করুন';

  @override
  String get shareOnInstagram => 'শেয়ার করুন';

  @override
  String quoteFromStory(String storyTitle) {
    return '$storyTitle থেকে উদ্ধৃতি...';
  }

  @override
  String get codexOriginal => 'কোডেক্স অরিজিনাল';

  @override
  String get subscriptionApply => 'গ্রাহক লেখক আবেদন';

  @override
  String get subscriptionActive => 'সদস্যতা সক্রিয়';

  @override
  String get subscriptionPending => 'সাবস্ক্রিপশন আবেদন মুলতুবি আছে';

  @override
  String get subscriptionDialogTitle => 'সাবস্ক্রিপশন আবেদন';

  @override
  String get subscriptionRequirementMsg =>
      'রাজস্ব উপার্জন করতে এবং সদস্যতা খুলতে, আপনাকে অবশ্যই পূরণ করতে হবে:';

  @override
  String get subscriptionRequirement1 => 'কমপক্ষে 1টি বই প্রকাশ করুন';

  @override
  String get subscriptionRequirement2 => '10,000 মোট পঠিত';

  @override
  String get verificationRequirement3 => '1,000 ফলোয়ার';

  @override
  String get verificationRequirementMsg =>
      'যাচাইকৃত ব্যাজের জন্য (ব্লু টিক), আপনাকে অবশ্যই পূরণ করতে হবে:';

  @override
  String get verificationApply => 'অ্যাকাউন্ট যাচাইকরণের আবেদন';

  @override
  String get verificationPending => 'যাচাইকরণের আবেদন মুলতুবি';

  @override
  String get verificationActive => 'যাচাইকৃত অ্যাকাউন্ট';

  @override
  String get sendApplication => 'আবেদন জমা দিন';

  @override
  String get cleanupFeatured => 'ক্লিনআপ অবৈধ এন্ট্রি';

  @override
  String cleanupFeaturedSuccess(int count) {
    return '$count অবৈধ এন্ট্রি পরিষ্কার করা হয়েছে।';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return '$name এ সদস্যতা নিন!';
  }

  @override
  String get subscribeBenefit =>
      'এক্সক্লুসিভ কন্টেন্ট অ্যাক্সেস করুন এবং আপনার লেখককে সমর্থন করুন।';

  @override
  String get startSubscription => 'সাবস্ক্রিপশন শুরু করুন';

  @override
  String get searchPlaceholder => 'বই বা লেখক খুঁজুন...';

  @override
  String get noResultsFound => 'কোন ফলাফল পাওয়া যায়নি';

  @override
  String get offlineSyncError => 'অফলাইন ডেটা সিঙ্ক ব্যর্থ হয়েছে৷';

  @override
  String get minWithdrawLimit => 'ন্যূনতম উত্তোলনের সীমা';

  @override
  String get minWithdrawLimitShort => 'মিন. প্রত্যাহার করুন';

  @override
  String get insufficientLimit => 'অপর্যাপ্ত সীমা';

  @override
  String get giftAndSales => 'উপহার এবং অধ্যায় বিক্রয়';

  @override
  String get subscriptionEarnings => 'সদস্যতা উপার্জন';

  @override
  String get grossEarnings => 'মোট আয়:';

  @override
  String get deductionRate => 'ছাড়ের হার:';

  @override
  String get netEarnings => 'নেট আয়:';

  @override
  String get subscriptionIncome => 'সাবস্ক্রিপশন আয়';

  @override
  String get chapterSaleIncome => 'অধ্যায় বিক্রয় আয়';

  @override
  String get unknownReader => 'অজানা পাঠক';

  @override
  String get globalPaymentInfo => 'সুইফট/পেওনিয়ার/ওয়ালেট আইডি';

  @override
  String get sponsoredAd => 'স্পন্সর বিজ্ঞাপন';

  @override
  String get adDescription => 'প্রিমিয়াম পেয়ে বিজ্ঞাপন সরান!';

  @override
  String get lookNow => 'এখন পরীক্ষা করুন';

  @override
  String crossedPathMsg(String roadName) {
    return 'আপনি $roadName এ পথ অতিক্রম করেছেন';
  }

  @override
  String get reportUser => 'ব্যবহারকারীর প্রতিবেদন করুন';

  @override
  String get reportReasonDesc => 'আপনার কারণ বলুন:';

  @override
  String get reason => 'কারণ...';

  @override
  String get userUnblocked => 'ব্যবহারকারী আনব্লক করা হয়েছে।';

  @override
  String get youBlockedThisUser =>
      'আপনি এই ব্যবহারকারীকে অবরুদ্ধ করেছেন৷ বার্তা পাঠানো যাবে না।';

  @override
  String get editMessage => 'সম্পাদনা করুন';

  @override
  String get deleteMessage => 'বার্তা মুছুন';

  @override
  String get replyMessage => 'উত্তর দিন';

  @override
  String get messageDeleted => 'এই বার্তা মুছে ফেলা হয়েছে';

  @override
  String get messageEdited => '(সম্পাদিত)';

  @override
  String get you => 'আপনি';

  @override
  String get privacyPolicyTitle => 'গোপনীয়তা নীতি';

  @override
  String get termsOfUseTitle => 'ব্যবহারের শর্তাবলী';

  @override
  String get privacyPolicyContent =>
      'গোপনীয়তা নীতি এবং ডেটা সুরক্ষা\nশেষ আপডেট: ডিসেম্বর 27, 2025\n\n1. ভূমিকা\nকোডেক্স (\"অ্যাপ্লিকেশন\", \"আমরা\"), আমাদের ব্যবহারকারীদের (\"ব্যবহারকারী\", \"আপনি\") গোপনীয়তা রক্ষা করতে প্রতিশ্রুতিবদ্ধ। এই গোপনীয়তা নীতি বিশদভাবে ব্যাখ্যা করে যে আপনি যখন আমাদের মোবাইল অ্যাপ্লিকেশন ব্যবহার করেন তখন কীভাবে আপনার ব্যক্তিগত ডেটা সংগ্রহ করা হয়, প্রক্রিয়া করা হয়, সংরক্ষণ করা হয় এবং ভাগ করা হয়।\n\n2. তথ্য সংগৃহীত\nআমাদের পরিষেবা প্রদান এবং উন্নত করতে, আমরা নিম্নলিখিত ধরনের ডেটা সংগ্রহ করি:\n\nA. আপনি যে তথ্য প্রদান করেন:\n• অ্যাকাউন্ট তথ্য: ইমেল ঠিকানা, ব্যবহারকারীর নাম, পাসওয়ার্ড (এনক্রিপ্ট করা), এবং প্রোফাইল ফটো নিবন্ধনের সময় প্রদান করা হয়।\n• ব্যবহারকারীর বিষয়বস্তু (UGC): লেখা গল্প, বই, অধ্যায়ের বিষয়বস্তু, মন্তব্য, ইনলাইন মন্তব্য এবং পড়ার তালিকা তৈরি করা হয়েছে।\n• যোগাযোগ: আমাদের সহায়তা দলের সাথে চিঠিপত্র।\n\nB. স্বয়ংক্রিয়ভাবে সংগৃহীত তথ্য:\n• ডিভাইসের তথ্য: ডিভাইস মডেল, অপারেটিং সিস্টেম সংস্করণ, অনন্য ডিভাইস শনাক্তকারী (ডিভাইস আইডি), আইপি ঠিকানা।\n• ব্যবহারের ডেটা: পড়ার সময়কাল, পৃষ্ঠা দেখা, ক্লিক, ইন্টারঅ্যাকশন এবং অ্যাপ-মধ্যস্থ নেভিগেশন ইতিহাস।\n• অবস্থান ডেটা: সাধারণ অবস্থান ডেটা (দেশ/শহর স্তর) বিশ্লেষণের জন্য ব্যবহার করা যেতে পারে (কোনও সুনির্দিষ্ট GPS ট্র্যাকিং নেই)।\n\n3. ডেটা ব্যবহারের উদ্দেশ্য\nআমরা নিম্নলিখিত উদ্দেশ্যে সংগৃহীত তথ্য ব্যবহার করি:\n• পরিষেবার বিধান: মূল বৈশিষ্ট্য প্রদান করা (গল্প পড়া/লেখা)।\n• ব্যক্তিগতকরণ: আপনার আগ্রহের জন্য উপযুক্ত বই সুপারিশ করতে এবং প্রাসঙ্গিক বিজ্ঞাপনগুলি প্রদর্শন করতে।\n• নিরাপত্তা: জালিয়াতি প্রতিরোধ করতে, স্প্যাম বিষয়বস্তু ব্লক করুন এবং অ্যাকাউন্ট অ্যাক্সেস নিরাপদ করুন।\n• বিশ্লেষণ: অ্যাপ্লিকেশন কর্মক্ষমতা পরিমাপ এবং বাগ সংশোধন.\n• আইনি বাধ্যবাধকতা: আইনি অনুরোধে সাড়া দেওয়া।\n\n4. থার্ড-পার্টি সার্ভিসেস এবং শেয়ারিং\nঅ্যাপ্লিকেশন অপারেশনের জন্য আপনার ডেটা নিম্নলিখিত বিশ্বস্ত তৃতীয় পক্ষের পরিষেবা প্রদানকারীদের সাথে ভাগ করা যেতে পারে:\n\n• Google Firebase:\n  - প্রমাণীকরণ: নিরাপদ পরিচয় প্রমাণীকরণের জন্য।\n  - ফায়ারস্টোর এবং স্টোরেজ: ক্লাউডে আপনার ডেটা এবং ছবি সংরক্ষণ করতে।\n  - বিশ্লেষণ: বেনামে ব্যবহারের পরিসংখ্যান বিশ্লেষণ করতে।\n  - ক্র্যাশলাইটিক্স: অ্যাপ্লিকেশন ক্র্যাশ রিপোর্ট পরীক্ষা করতে।\n\n• Google AdMob:\n  - অ্যাপে ব্যক্তিগতকৃত বিজ্ঞাপন পরিবেশন করতে ডিভাইস শনাক্তকারী (বিজ্ঞাপন আইডি) ব্যবহার করে।\n\n5. ডেটা নিরাপত্তা\nআপনার ডেটা ইন্ডাস্ট্রি-স্ট্যান্ডার্ড সিকিউরিটি প্রোটোকল (SSL/TLS এনক্রিপশন) দ্বারা সুরক্ষিত এবং নিরাপদ Firebase সার্ভারে সংরক্ষণ করা হয়। যাইহোক, ইন্টারনেটের মাধ্যমে কোন ট্রান্সমিশন 100% সুরক্ষিত নিশ্চিত করা যায় না।\n\n6. বাচ্চাদের গোপনীয়তা\nআমাদের অ্যাপ্লিকেশনটি 13 বছরের কম বয়সী শিশুদের জন্য নয়৷ যদি আমরা আবিষ্কার করি যে আমরা 13 বছরের কম বয়সী শিশুর কাছ থেকে জেনেশুনে ব্যক্তিগত ডেটা সংগ্রহ করেছি, আমরা তা অবিলম্বে মুছে দেব৷\n\n7. ডেটা মুছে ফেলা (অ্যাকাউন্ট মুছে ফেলা)\nব্যবহারকারীরা সেটিংসে থাকা \"অ্যাকাউন্ট মুছুন\" বিকল্পটি ব্যবহার করে যেকোনো সময় তাদের অ্যাকাউন্ট এবং সমস্ত ব্যক্তিগত ডেটা স্থায়ীভাবে মুছে ফেলতে পারেন। মুছে ফেলার প্রক্রিয়াটি অপরিবর্তনীয়, এবং সমস্ত বিষয়বস্তু (গল্প, মন্তব্য) ডাটাবেস থেকে মুছে ফেলা হয় বা বেনামী করা হয়।\n\n8. আমাদের সাথে যোগাযোগ করুন\nএই নীতি সম্পর্কে আপনার প্রশ্ন থাকলে, আমাদের সাথে যোগাযোগ করুন:\nইমেইল: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'ব্যবহারের শর্তাবলী (EULA)\nশেষ আপডেট: ডিসেম্বর 27, 2025\n\n1. পার্টি এবং গ্রহণ\nএই ব্যবহারের শর্তাবলী কোডেক্স অ্যাপ্লিকেশন (\"ব্যবহারকারী\") এবং কোডেক্স (\"কোম্পানি\") ডাউনলোড এবং ব্যবহার করে এমন যেকোন ব্যক্তির মধ্যে একটি বাধ্যতামূলক চুক্তি৷ অ্যাপ্লিকেশন ব্যবহার করে, আপনি এই শর্তাবলী সম্মত হন.\n\n2. অ্যাকাউন্ট নিরাপত্তা\n• ব্যবহারকারীরা তাদের অ্যাকাউন্টের নিরাপত্তার জন্য ব্যক্তিগতভাবে দায়ী।\n• পাসওয়ার্ড শেয়ার করা কঠোরভাবে নিষিদ্ধ।\n• অন্যদের পক্ষে অ্যাকাউন্ট তৈরি করা বা ছদ্মবেশী অ্যাকাউন্টগুলি অনুমোদিত নয়৷\n\n3. বিষয়বস্তু নীতি এবং ব্যবহারকারীর আচরণ (ইউজিসি)\nকোডেক্স ব্যবহারকারীদের সামগ্রী তৈরি করতে দেয়। নিম্নলিখিত ক্রিয়াগুলি কঠোরভাবে নিষিদ্ধ এবং এর ফলে স্থায়ী অ্যাকাউন্ট বন্ধ (নিষিদ্ধ) হবে:\n\nক. নিষিদ্ধ বিষয়বস্তু:\n• ঘৃণাত্মক বক্তৃতা: জাতি, ধর্ম, লিঙ্গ, যৌন অভিযোজন, বা জাতিগত উত্সের উপর ভিত্তি করে বৈষম্য এবং অপমান।\n• সহিংসতা এবং ধমক: হুমকি, হয়রানি, আত্মহত্যার উৎসাহ, বা চরম সহিংসতা সম্বলিত পাঠ্য।\n• পর্নোগ্রাফি: স্পষ্ট যৌন সামগ্রী এবং শিশু নির্যাতনের সাথে জড়িত যে কোনও সামগ্রী৷\n• অবৈধ কার্যকলাপ: মাদক পাচার, অস্ত্র বিক্রি, বা অপরাধের প্ররোচনা।\n\nB. স্প্যাম এবং ম্যানিপুলেশন:\n• পুনরাবৃত্তিমূলক মন্তব্য, জাল পঠিত গণনা, বা সিস্টেম ম্যানিপুলেশন।\n\n4. বুদ্ধিবৃত্তিক সম্পত্তি এবং কপিরাইট\n• লেখকের অধিকার: কোডেক্সে লেখা গল্প এবং বইয়ের কপিরাইট 100% আপনার। কোডেক্স আপনার কাজের উপর কোন মালিকানা দাবি করে না।\n• লাইসেন্স মঞ্জুরি: অ্যাপে সামগ্রী আপলোড করার মাধ্যমে, আপনি কোডেক্সকে একটি বিশ্বব্যাপী, রয়্যালটি-মুক্ত লাইসেন্স প্রদান করেন যাতে অ্যাপের মধ্যে এই সামগ্রীটি প্রদর্শন, প্রকাশ, প্রচার এবং সংরক্ষণ করা যায়।\n• কপিরাইট লঙ্ঘন: অনুমতি ছাড়া অন্য ব্যক্তির কাজ অনুলিপি করা (চুক্তি) নিষিদ্ধ। লঙ্ঘনকারী বিষয়বস্তু মুছে ফেলা হবে, এবং পুনরাবৃত্তি অপরাধীদের অ্যাকাউন্ট বন্ধ করা হবে।\n\n5. সাবস্ক্রিপশন এবং ভার্চুয়াল পণ্য (কয়েন)\n• কয়েন সিস্টেম: অ্যাপে কেনা \"কয়েন\" ভার্চুয়াল পণ্য এবং আসল মুদ্রা নয়।\n• ফেরত নীতি: ডিজিটাল পণ্যের প্রকৃতির কারণে, মুদ্রা কেনাকাটা অ-ফেরতযোগ্য।\n• উপার্জনের মডেল: লেখকরা কোডেক্স দ্বারা নির্ধারিত নিয়ম এবং থ্রেশহোল্ডের মধ্যে সাবস্ক্রিপশন সিস্টেমের মাধ্যমে অর্জিত অর্থপ্রদানের জন্য অনুরোধ করতে পারেন।\n\n6. দাবিত্যাগ\nঅ্যাপ্লিকেশন \"AS IS\" প্রদান করা হয়. কোডেক্স নিরবচ্ছিন্ন বা ত্রুটি-মুক্ত অপারেশন বা সমস্ত ক্ষতির বিরুদ্ধে ডেটা সুরক্ষার গ্যারান্টি দেয় না। কোডেক্স ব্যবহারকারী-ভাগ করা বিষয়বস্তুর জন্য দায়ী নয়।\n\n7. পরিবর্তন\nকোডেক্স যেকোনো সময় এই শর্তাবলী আপডেট করার অধিকার সংরক্ষণ করে। বড় পরিবর্তনগুলি অ্যাপ্লিকেশনের মধ্যে অবহিত করা হবে।';

  @override
  String get genreTraveler => 'জেনার ট্রাভেলার';

  @override
  String get marathonRunner => 'ম্যারাথন রানার';

  @override
  String get speedReader => 'স্পিড রিডার';

  @override
  String get libraryWorm => 'লাইব্রেরি ওয়ার্ম';

  @override
  String get loyalReader => 'অনুগত পাঠক';

  @override
  String get consistencyKing => 'ধারাবাহিকতা রাজা';

  @override
  String get bestSeller => 'বেস্ট সেলার';

  @override
  String get lordOfWords => 'শব্দের প্রভু';

  @override
  String get firstStep => 'প্রথম ধাপ';

  @override
  String get sharer => 'ভাগকারী';

  @override
  String get patron => 'পৃষ্ঠপোষক';

  @override
  String get founder => 'প্রতিষ্ঠাতা সদস্য';

  @override
  String get level => 'স্তর';

  @override
  String get locked => 'তালাবদ্ধ';

  @override
  String get writersOfTheDay => 'দিনের লেখক';

  @override
  String get noCommentsYet => 'এখনো কোন মন্তব্য নেই.';

  @override
  String get storyWorld => 'গল্পের জগত';

  @override
  String get exploreStoryWorld => 'স্টোরি ওয়ার্ল্ড এক্সপ্লোর করুন';

  @override
  String get worldAndGlossary => 'বিশ্ব এবং শব্দকোষ';

  @override
  String get timeline => 'টাইমলাইন';

  @override
  String get addCharacter => 'অক্ষর যোগ করুন';

  @override
  String get editCharacter => 'অক্ষর সম্পাদনা করুন';

  @override
  String get charNameLabel => 'নাম';

  @override
  String get charRoleLabel => 'ভূমিকা (যেমন: নায়ক)';

  @override
  String get charDescLabel => 'বৈশিষ্ট্য/ব্যক্তিত্ব';

  @override
  String get noCharactersYet => 'এখনো কোনো অক্ষর যোগ করা হয়নি।';

  @override
  String get unnamed => 'নাম';

  @override
  String get newEntry => 'নতুন এন্ট্রি';

  @override
  String get termNameLabel => 'মেয়াদের নাম';

  @override
  String get descriptionLabel => 'বর্ণনা';

  @override
  String get typeLocation => 'অবস্থান';

  @override
  String get typeTerm => 'মেয়াদ';

  @override
  String get typeLocationLabel => 'অবস্থান';

  @override
  String get typeTermLabel => 'মেয়াদ';

  @override
  String get typeItem => 'আইটেম';

  @override
  String get typeMagic => 'জাদু';

  @override
  String get noDescription => 'কোন বর্ণনা নেই।';

  @override
  String get addEvent => 'ইভেন্ট যোগ করুন';

  @override
  String get eventHint => 'ইভেন্ট ইঙ্গিত';

  @override
  String get addToPlaylist => 'তালিকায় যোগ করুন';

  @override
  String get createPlaylist => 'নতুন তালিকা তৈরি করুন';

  @override
  String get playlistNameHint => 'তালিকার নাম (যেমন: সেরা হরর গল্প)';

  @override
  String get noPlaylists => 'আপনার কোন তালিকা নেই';

  @override
  String get noPublicPlaylists =>
      'এই ব্যবহারকারীর জন্য কোনো সর্বজনীন তালিকা নেই।';

  @override
  String get addedToPlaylist => 'তালিকায় যোগ করা হয়েছে';

  @override
  String get removedFromPlaylist => 'তালিকা থেকে সরানো হয়েছে';

  @override
  String get deletePlaylistQuestion => 'আপনি কি এই তালিকাটি মুছতে চান?';

  @override
  String get discussionTitle => 'আলোচনা';

  @override
  String get discussionPlaceholder => 'আপনার চিন্তা শেয়ার করুন...';

  @override
  String get globalFeed => 'গ্লোবাল';

  @override
  String get followingFeed => 'অনুসরণ করছে';

  @override
  String get repost => 'পুনরায় পোস্ট করুন';

  @override
  String get reply => 'উত্তর দিন';

  @override
  String get loadMore => 'আরো লোড';

  @override
  String characterLimit(int count) {
    return 'অবশিষ্ট: $count';
  }

  @override
  String get reposted => 'পুনরায় পোস্ট করা হয়েছে';

  @override
  String get discussionDetailTitle => 'আলোচনার বিস্তারিত';

  @override
  String get discussionDeleted => 'এই আলোচনা মুছে ফেলা হয়.';

  @override
  String get commentsTitle => 'মন্তব্য';

  @override
  String get noComments => 'এখনো কোন মন্তব্য নেই.';

  @override
  String get writeComment => 'মন্তব্য লিখুন...';

  @override
  String replyingTo(String userName) {
    return '$userName কে উত্তর দেওয়া হচ্ছে';
  }

  @override
  String get hintReply => 'উত্তর লিখুন...';

  @override
  String get hintComment => 'মন্তব্য লিখুন...';

  @override
  String get selectStory => 'গল্প নির্বাচন করুন';

  @override
  String get searchBook => 'বই খুঁজুন...';

  @override
  String get noResults => 'কোন ফলাফল নেই।';

  @override
  String get anonymous => 'বেনামী';

  @override
  String get emptyFollowing => 'নিম্নলিখিত ফিড খালি.';

  @override
  String get quoteShared => 'উদ্ধৃতি ভাগ!';

  @override
  String get quote => 'উদ্ধৃতি';

  @override
  String get quoteSubtitle => 'কমেন্ট সহ শেয়ার করুন';

  @override
  String get reportReason => 'কারণ রিপোর্ট করুন...';

  @override
  String get writeSomething => 'কিছু লিখুন...';

  @override
  String get authorLabel => 'লেখক';

  @override
  String get readButton => 'পড়ুন';

  @override
  String shareText(String content) {
    return '$content \n\nকোডেক্স অ্যাপে শেয়ার করা হয়েছে।';
  }

  @override
  String get timeJustNow => 'এইমাত্র';

  @override
  String timeMinutes(int count) {
    return '$count মিনিট আগে';
  }

  @override
  String timeHours(int count) {
    return '$count ঘন্টা আগে';
  }

  @override
  String timeDays(int count) {
    return '$count দিন আগে';
  }

  @override
  String get popularSearches => 'জনপ্রিয় অনুসন্ধান';

  @override
  String get discussionsTab => 'আলোচনা';

  @override
  String get booksTab => 'বই';

  @override
  String get noDiscussionFound => 'কোন মিল আলোচনা পাওয়া যায়নি.';

  @override
  String get incomeSection => 'আয়';

  @override
  String get blockUser => 'অবরুদ্ধ ব্যবহারকারীরা';

  @override
  String get noBlockedUsers => 'কোন অবরুদ্ধ ব্যবহারকারী.';

  @override
  String get unblockSuccess => 'ব্যবহারকারী আনব্লক করা হয়েছে।';

  @override
  String get userBlocked => 'ব্যবহারকারী অবরুদ্ধ';

  @override
  String get reportSent => 'রিপোর্ট পাঠানো হয়েছে।';

  @override
  String get userBlockedDescription =>
      'আপনি এই প্রোফাইলটি দেখতে পারবেন না কারণ আপনি এই ব্যবহারকারীকে ব্লক করেছেন৷';

  @override
  String get unblockUserCapital => 'আনব্লক করুন';

  @override
  String get addToList => 'তালিকায় যোগ করুন';

  @override
  String get createNewList => 'নতুন তালিকা তৈরি করুন';

  @override
  String get listNameHint => 'তালিকার নাম (যেমন: দুঃখের গল্প)';

  @override
  String get noListsYet => 'আপনি এখনও কোন তালিকা আছে.';

  @override
  String get untitledList => 'শিরোনামহীন তালিকা';

  @override
  String get seeAll => 'সব দেখুন';

  @override
  String get noTrendingTags => 'এখনও কোন প্রবণতা ট্যাগ';

  @override
  String get quickSearch => 'দ্রুত অনুসন্ধান';

  @override
  String get trendingTitle => 'আপনার জন্য প্রবণতা';

  @override
  String get confirmPassword => 'নতুন পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get passwordsDoNotMatch => 'পাসওয়ার্ড মেলে না।';

  @override
  String get usernameAlreadyExists =>
      'ব্যবহারকারীর নাম ইতিমধ্যেই নেওয়া হয়েছে, অনুগ্রহ করে অন্য একটি চেষ্টা করুন৷';

  @override
  String get googleAccountRestored =>
      'পুরানো অ্যাকাউন্ট সফলভাবে পুনরুদ্ধার করা হয়েছে৷';

  @override
  String get ageRequiredForGoogle =>
      'চালিয়ে যেতে অনুগ্রহ করে জন্ম তারিখ নির্বাচন করুন।';

  @override
  String get emailAlreadyInUse => 'ইমেল ইতিমধ্যেই ব্যবহার করা হচ্ছে৷';

  @override
  String get weakPassword => 'পাসওয়ার্ড খুব দুর্বল।';

  @override
  String get passwordWrong => 'ভুল পাসওয়ার্ড';

  @override
  String get logoutConfirmation => 'আপনি কি নিশ্চিত আপনি লগআউট করতে চান?';

  @override
  String get pioneerBadge => 'অগ্রগামী';

  @override
  String get pioneerBadgeDesc => 'কোডেক্সের প্রাথমিক সদস্য';

  @override
  String registrationRank(int rank) {
    return 'রেজিস্ট্রেশন র‍্যাঙ্ক: $rank';
  }

  @override
  String get verifiedBadge => 'যাচাই করা হয়েছে';

  @override
  String get verifiedBadgeDesc => 'যাচাইকৃত লেখক';

  @override
  String get wordHunterDesc => '10,000 শব্দ পাওয়া গেছে';

  @override
  String get chapterBeastDesc => '50টি অধ্যায় পড়ুন';

  @override
  String get genreTravelerDesc => '5টি ভিন্ন ঘরানায় পড়ুন';

  @override
  String get marathonRunnerDesc => '3 ঘন্টা বিরতিহীনভাবে পড়ুন';

  @override
  String get speedReaderDesc => 'একদিনেই একটা বই শেষ';

  @override
  String get libraryWormDesc => 'লাইব্রেরিতে 20টি বই যোগ করা হয়েছে';

  @override
  String get loyalReaderDesc => 'একটি সারিতে 7 দিনের জন্য লগ ইন';

  @override
  String get consistencyKingDesc => 'একমাস ধরে প্রতিদিন লিখতেন';

  @override
  String get bestSellerDesc => '1,000 পাঠকের কাছে পৌঁছেছে';

  @override
  String get lordOfWordsDesc => '100,000 এর বেশি শব্দ লিখেছেন';

  @override
  String get firstStepDesc => 'প্রথম গল্প প্রকাশিত';

  @override
  String get sharerDesc => 'বন্ধুদের সাথে 10টি গল্প শেয়ার করেছি৷';

  @override
  String get patronDesc => 'কয়েন দিয়ে একজন লেখককে সমর্থন করেছেন';

  @override
  String get founderDesc => 'প্রথম 100 সদস্যের একজন';

  @override
  String get like => 'লাইক';

  @override
  String get nope => 'না';

  @override
  String get superLike => 'সুপার লাইক';

  @override
  String get swipeLimitReached => 'দৈনিক সোয়াইপ সীমা পৌঁছেছেন!';

  @override
  String get hour => 'ঘন্টা';

  @override
  String get minute => 'মিনিট';

  @override
  String get second => 'সেকেন্ড';

  @override
  String get charImageLabel => 'ক্যারেক্টার ইমেজ';

  @override
  String get editEntry => 'এন্ট্রি সম্পাদনা করুন';

  @override
  String get type => 'টাইপ';

  @override
  String get noEntriesYet => 'এখনো কোনো এন্ট্রি নেই.';

  @override
  String get editEvent => 'ইভেন্ট সম্পাদনা করুন';

  @override
  String get noEventsYet => 'এখনো কোনো ঘটনা নেই।';

  @override
  String get search => 'অনুসন্ধান করুন';

  @override
  String get matureContentInfo =>
      'এই গল্পে কি পরিপক্ক বিষয়বস্তু (হিংসা, অপবাদ বা যৌনতা) আছে?';

  @override
  String get freeChaptersCount => 'বিনামূল্যে অধ্যায় গণনা';

  @override
  String get storyTitleHint => 'আপনার গল্পের শিরোনাম দিন...';

  @override
  String get freeChaptersCountLabel => 'বিনামূল্যে অধ্যায় গণনা';

  @override
  String get storySummaryHint =>
      'পাঠকদের আকর্ষণ করার জন্য একটি সংক্ষিপ্ত সারসংক্ষেপ লিখুন।';

  @override
  String get trending => 'প্রবণতা';

  @override
  String get newLabel => 'নতুন';

  @override
  String get mostPopularWork => 'সর্বাধিক জনপ্রিয় কাজ';

  @override
  String get joinedAt => 'এ যোগদান করেছেন';

  @override
  String get socialMedia => 'সোশ্যাল মিডিয়া';

  @override
  String get months => 'মাস';

  @override
  String get paymentMethodInfo => 'পেমেন্ট পদ্ধতি তথ্য';

  @override
  String get paymentMethodHint =>
      'অর্থপ্রদানের পদ্ধতি নির্বাচন করুন বা যোগ করুন';

  @override
  String get systemDeduction => 'সিস্টেম ডিডাকশন';

  @override
  String get popularFeed => 'জনপ্রিয় ফিড';

  @override
  String get discussionSearchHint => 'বই, বিষয় বা ট্যাগ অনুসন্ধান করুন...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি উত্তর দেখুন',
      one: '১টি উত্তর দেখুন',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি গল্প',
      one: '১টি গল্প',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return '\'$name\' তালিকা দেখুন! $name গল্প রয়েছে।';
  }

  @override
  String get sharePost => 'শেয়ার করুন';

  @override
  String get noDiscussions => 'এখানে চুপচাপ। নীরবতা ভাঙো!';

  @override
  String get social => 'সামাজিক';

  @override
  String get system => 'সিস্টেম';

  @override
  String get notificationsTitle => 'বিজ্ঞপ্তি';

  @override
  String get unblockUser => 'আনব্লক করুন';

  @override
  String get charactersLabel => 'অক্ষর';

  @override
  String get today => 'আজ';

  @override
  String get startDiscussion => 'আলোচনা শুরু করুন';

  @override
  String get reportPost => 'রিপোর্ট';

  @override
  String get legalSection => 'আইনি';

  @override
  String get noTrending => 'এখনও কোন প্রবণতা';

  @override
  String get amount => 'পরিমাণ';

  @override
  String get invalidFeaturedCleared =>
      'অবৈধ বৈশিষ্ট্যযুক্ত এন্ট্রি পরিষ্কার করা হয়েছে৷';

  @override
  String get blockConfirmation =>
      'আপনি কি এই ব্যবহারকারীকে ব্লক করার বিষয়ে নিশ্চিত?';

  @override
  String get recommendationsForYou => 'আপনার জন্য সুপারিশ';

  @override
  String get noRecommendations => 'এখনও কোন সুপারিশ নেই.';

  @override
  String get noStoriesFound => 'কোনো গল্প পাওয়া যায়নি।';

  @override
  String get users => 'ব্যবহারকারীদের';

  @override
  String get searchForUsers => 'ব্যবহারকারীদের অনুসন্ধান করতে টাইপ করুন...';

  @override
  String get noUsersFound => 'কোনো ব্যবহারকারী পাওয়া যায়নি।';

  @override
  String get requests => 'অনুরোধ';

  @override
  String get matches => 'মেলে';

  @override
  String get noMatchesYet => 'এখনো কোনো ম্যাচ নেই।';

  @override
  String get selected => 'নির্বাচিত';

  @override
  String get mostLikedChapter => 'সবচেয়ে পছন্দের অধ্যায়';

  @override
  String get cantMessage => 'বার্তা পাঠানো যাবে না';

  @override
  String get copy => 'কপি';

  @override
  String get addSection => 'বিভাগ যোগ করুন';

  @override
  String get popularTags => 'জনপ্রিয় ট্যাগ';

  @override
  String get writerStats => 'লেখক পরিসংখ্যান';

  @override
  String get mustLogin => 'আপনাকে অবশ্যই লগইন করতে হবে';

  @override
  String get readyToExploreWorld => 'নতুন বিশ্ব অন্বেষণ করতে প্রস্তুত?';

  @override
  String get viewWorld => 'বিশ্ব দেখুন';

  @override
  String get resume => 'পুনরায় শুরু করুন';

  @override
  String get finish => 'শেষ করুন';

  @override
  String get tags => 'ট্যাগ';

  @override
  String get adultContentWarning => 'প্রাপ্তবয়স্ক বিষয়বস্তুর সতর্কতা (18+)';

  @override
  String get freeChapters => 'বিনামূল্যে অধ্যায়';

  @override
  String get codexPremium => 'কোডেক্স প্রিমিয়াম';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'ব্যবহারকারী';

  @override
  String get photoSent => '📸 ছবি পাঠানো হয়েছে';

  @override
  String get photoMessage2 => '📸 ছবি';

  @override
  String get contentLoadError => 'সামগ্রী লোড করার সময় ত্রুটি৷';

  @override
  String get paymentError => 'পেমেন্ট ত্রুটি';

  @override
  String get errorGeneric => 'ত্রুটি';

  @override
  String get storyLanguage => 'গল্পের ভাষা';

  @override
  String get contentLanguagePref => 'বিষয়বস্তুর ভাষা পছন্দ';

  @override
  String get contentLangDesc =>
      'এক্সপ্লোর পৃষ্ঠায় আপনি কোন ভাষার সামগ্রী দেখতে চান?';

  @override
  String get contentSection => 'বিষয়বস্তু';

  @override
  String get chinese => 'চাইনিজ';

  @override
  String get hindi => 'হিন্দি';

  @override
  String get portuguese => 'পর্তুগিজ';

  @override
  String get japanese => 'জাপানিজ';

  @override
  String get arabic => 'আরবি';

  @override
  String get korean => 'কোরিয়ান';

  @override
  String get sendFeedback => 'প্রতিক্রিয়া পাঠান';

  @override
  String get feedbackPlaceholder => 'ভুল, পরামর্শ বা অভিযোগ লিখুন...';

  @override
  String get feedbackSent => 'বার্তা পাঠানো হয়েছে!';

  @override
  String get noFeedback => 'এখনও কোন বার্তা নেই.';

  @override
  String get writeReply => 'আপনার উত্তর লিখুন...';

  @override
  String get replySent => 'উত্তর পাঠানো হয়েছে!';

  @override
  String get systemAndFeedback => 'সিস্টেম';

  @override
  String get signature => 'স্বাক্ষর';

  @override
  String get codexTeam => 'কোডেক্স দল';

  @override
  String get feedbackTitle => 'প্রতিক্রিয়া';

  @override
  String get feedbackSubtitle => 'আমরা আপনার কাছ থেকে শুনতে চাই!';

  @override
  String get feedbackHint => 'এখানে আপনার মতামত লিখুন...';

  @override
  String get feedbackError =>
      'প্রতিক্রিয়া পাঠানো যায়নি. পরে আবার চেষ্টা করুন.';

  @override
  String get feedbackTypeLabel => 'প্রতিক্রিয়া টাইপ';

  @override
  String get bugReport => 'বাগ রিপোর্ট';

  @override
  String get featureRequest => 'বৈশিষ্ট্য অনুরোধ';

  @override
  String get generalFeedback => 'সাধারণ প্রতিক্রিয়া';

  @override
  String get selectFeedbackType => 'প্রতিক্রিয়ার ধরন নির্বাচন করুন';

  @override
  String get feedbackTypeRequired => 'প্রতিক্রিয়া টাইপ প্রয়োজন.';

  @override
  String get yourMessage => 'আপনার বার্তা';

  @override
  String get adminReply => 'অ্যাডমিন উত্তর';

  @override
  String get waitingForReply => 'উত্তরের জন্য অপেক্ষা করছি...';

  @override
  String get updateAvailableTitle => 'নতুন আপডেট উপলব্ধ!';

  @override
  String get updateAvailableDesc =>
      'ভাল অভিজ্ঞতা এবং নতুন বৈশিষ্ট্যের জন্য আপডেট ডাউনলোড করুন.';

  @override
  String get updateRequiredDesc =>
      'অ্যাপটি ব্যবহার চালিয়ে যেতে আপনাকে অবশ্যই এই আপডেটটি ইনস্টল করতে হবে।';

  @override
  String get updateNowButton => 'এখনই আপডেট করুন';

  @override
  String get updateLaterButton => 'পরে';

  @override
  String get updateRequiredWarning => 'এই আপডেট প্রয়োজন';

  @override
  String get tutorialHomeWalletTitle => 'ওয়ালেট এবং স্টোর';

  @override
  String get tutorialHomeWalletDesc =>
      'আপনার কোডেক্স কয়েন ব্যালেন্স দেখুন এবং দোকান থেকে নতুন কয়েন কিনুন।';

  @override
  String get tutorialHomeNotificationsTitle => 'বিজ্ঞপ্তি';

  @override
  String get tutorialHomeNotificationsDesc =>
      'আপনার গল্প এবং নতুন অনুসরণকারীদের সম্পর্কে তাত্ক্ষণিক বিজ্ঞপ্তি পান।';

  @override
  String get tutorialHomeChatTitle => 'বার্তা';

  @override
  String get tutorialHomeChatDesc => 'অন্যান্য লেখক এবং পাঠকদের সাথে বার্তা.';

  @override
  String get tutorialHomeForumTitle => 'ফোরাম এবং আলোচনা';

  @override
  String get tutorialHomeForumDesc =>
      'সম্প্রদায়ের সাথে যোগাযোগ করতে এবং বিষয়গুলি নিয়ে আলোচনা করতে এখানে ব্যবহার করুন৷';

  @override
  String get tutorialHomeWriteTitle => 'গল্প লিখুন';

  @override
  String get tutorialHomeWriteDesc =>
      'আপনার নিজের গল্প তৈরি করতে এবং বিশ্বের কাছে ঘোষণা করতে এই বোতামটি ক্লিক করুন৷';

  @override
  String get tutorialHomeProfileTitle => 'আমার প্রোফাইল';

  @override
  String get tutorialHomeProfileDesc =>
      'আপনার গল্প এবং প্রোফাইল সেটিংস পরিচালনা করতে এখানে যান।';

  @override
  String get tutorialHomeMatchTitle => 'লেখক মিল';

  @override
  String get tutorialHomeMatchDesc =>
      'এই বোতামটি ব্যবহার করুন এবং নতুন লেখকদের সাথে মেলে! এর চেষ্টা করা যাক.';

  @override
  String get tutorialChatNewMsgTitle => 'নতুন বার্তা';

  @override
  String get tutorialChatNewMsgDesc => 'এখান থেকে একটি নতুন চ্যাট শুরু করুন।';

  @override
  String get tutorialChatSearchTitle => 'অনুসন্ধান করুন';

  @override
  String get tutorialChatSearchDesc =>
      'আপনার বিদ্যমান চ্যাট মধ্যে অনুসন্ধান করুন.';

  @override
  String get tutorialProfileEditTitle => 'প্রোফাইল সম্পাদনা করুন';

  @override
  String get tutorialProfileEditDesc =>
      'এখানে আপনার জীবনী, ব্যবহারকারীর নাম এবং প্রোফাইল ফটো আপডেট করুন।';

  @override
  String get tutorialProfileSettingsTitle => 'সেটিংস';

  @override
  String get tutorialProfileSettingsDesc =>
      'এখানে অ্যাপ পছন্দ, গোপনীয়তা সেটিংস এবং থিম পরিচালনা করুন।';

  @override
  String get tutorialSearchTitle => 'ব্যাপক অনুসন্ধান';

  @override
  String get tutorialSearchDesc =>
      'গল্পের নাম, লেখক বা কীওয়ার্ড দ্বারা অনুসন্ধান করুন।';

  @override
  String get tutorialSearchCategoriesTitle => 'ক্যাটাগরি';

  @override
  String get tutorialSearchCategoriesDesc =>
      'আপনি আগ্রহী শৈলী নির্বাচন করে গল্পগুলি ফিল্টার করুন৷';

  @override
  String get tutorialDiscussionTitle => 'আলোচনার বিষয়';

  @override
  String get tutorialDiscussionDesc =>
      'বর্তমান আলোচনা দেখুন যেখানে আপনি সম্প্রদায়ের সাথে যোগাযোগ করতে পারেন।';

  @override
  String get tutorialDiscussionAddTitle => 'নতুন বিষয় খুলুন';

  @override
  String get tutorialDiscussionAddDesc =>
      'আপনার নিজস্ব আলোচনার বিষয় শুরু করতে এই বোতামটি ব্যবহার করুন।';

  @override
  String get tutorialCoinPackagesTitle => 'কোডেক্স কয়েন প্যাকেজ';

  @override
  String get tutorialCoinPackagesDesc =>
      'মূল গল্প অ্যাক্সেস করতে কয়েন পান এবং লেখকদের সমর্থন করুন।';

  @override
  String get tutorialCoinFreeTitle => 'ফ্রি কয়েন';

  @override
  String get tutorialCoinFreeDesc =>
      'বিজ্ঞাপন বা দৈনিক বোনাস দেখে বিনামূল্যে কয়েন উপার্জন করুন।';

  @override
  String get tutorialLeaderboardFiltersTitle => 'র‌্যাঙ্ক ফিল্টার';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'সাপ্তাহিক, মাসিক বা সর্বকালের সেরা দেখুন।';

  @override
  String get tutorialLeaderboardListTitle => 'পডিয়াম';

  @override
  String get tutorialLeaderboardListDesc =>
      'অ্যাপটির সর্বাধিক জনপ্রিয় লেখক এবং গল্পগুলি আবিষ্কার করুন।';

  @override
  String get tutorialCreateStoryCoverTitle => 'গল্প কভার';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'পাঠকদের প্রভাবিত করতে একটি আকর্ষণীয় কভার ফটো আপলোড করুন৷';

  @override
  String get tutorialCreateStoryDetailsTitle => 'গল্পের বিবরণ';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'শিরোনাম, সারাংশ এবং জেনার সেট করে আপনার গল্প সংজ্ঞায়িত করুন।';

  @override
  String get tutorialWriteStatsTitle => 'লেখক পরিসংখ্যান';

  @override
  String get tutorialWriteStatsDesc =>
      'এখানে আপনার গল্পের মোট পঠিত, পছন্দ এবং অনুসরণকারীদের ট্র্যাক করুন।';

  @override
  String get tutorialWriteCreateTitle => 'নতুন গল্প তৈরি করুন';

  @override
  String get tutorialWriteCreateDesc =>
      'আপনার কল্পনা উন্মোচন! একটি নতুন গল্প লেখা শুরু করতে এই বোতামটি ব্যবহার করুন।';

  @override
  String get tutorialReadingSettingsTitle => 'চেহারা সেটিংস';

  @override
  String get tutorialReadingSettingsDesc =>
      'আপনার পছন্দ মতো ফন্টের আকার, ধরন এবং পটভূমির রঙ সামঞ্জস্য করুন।';

  @override
  String get tutorialReadingTtsTitle => 'ভয়েস রিডিং';

  @override
  String get tutorialReadingTtsDesc =>
      'গল্প শুনতে চান? এই বোতাম দিয়ে ভয়েস রিডিং শুরু করুন।';

  @override
  String get tutorialReadingLikeTitle => 'লাইক এবং কমেন্ট করুন';

  @override
  String get tutorialReadingLikeDesc =>
      'লেখককে সমর্থন করার জন্য গল্পটি লাইক করুন এবং মতামত শেয়ার করুন।';

  @override
  String get tutorialMatchCardTitle => 'রাইটার কার্ড';

  @override
  String get tutorialMatchCardDesc =>
      'এখানে লেখক প্রোফাইল এবং জনপ্রিয় গল্প দেখুন.';

  @override
  String get tutorialMatchLikeTitle => 'লাইক';

  @override
  String get tutorialMatchLikeDesc =>
      'লেখককে পছন্দ করতে ডানদিকে সোয়াইপ করুন বা এই বোতাম টিপুন।';

  @override
  String get tutorialMatchDislikeTitle => 'পাস';

  @override
  String get tutorialMatchDislikeDesc =>
      'আগ্রহী না হলে বাম দিকে সোয়াইপ করুন বা এই বোতাম টিপুন।';

  @override
  String get tutorialMatchSuperLikeTitle => 'সুপার লাইক';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'অনেক ভালো লেগেছে? নজর কাড়তে সুপার লাইক!';

  @override
  String get tutorialSkip => 'এড়িয়ে যান';

  @override
  String get tutorialContinueReadingTitle => 'পড়া চালিয়ে যান';

  @override
  String get tutorialContinueReadingDesc =>
      'আপনি যেখান থেকে ছেড়েছিলেন সেখান থেকে আপনার গল্পগুলি চালিয়ে যান।';

  @override
  String get tutorialStoryCardsTitle => 'স্টোরি কার্ড';

  @override
  String get tutorialStoryCardsDesc =>
      'পড়া শুরু করতে বা বিস্তারিত দেখতে আলতো চাপুন।';

  @override
  String get tutorialLibraryTitle => 'আপনার লাইব্রেরি';

  @override
  String get tutorialLibraryDesc =>
      'আপনার সংরক্ষিত গল্প, ডাউনলোড এবং পড়ার তালিকা এখানে অ্যাক্সেস করুন।';

  @override
  String get tutorialMenuSettingsTitle => 'মেনু এবং সেটিংস';

  @override
  String get tutorialMenuSettingsDesc =>
      'এই মেনুতে সেটিংস, থিম বিকল্প, লিডারবোর্ড এবং আরও অনেক কিছু খুঁজুন।';

  @override
  String get tutorialWelcomeTitle => 'কোডেক্সে স্বাগতম!';

  @override
  String get tutorialWelcomeDesc =>
      'চলুন আপনাকে অ্যাপটির সাথে পরিচয় করিয়ে দিই। ভ্রমণ চালিয়ে যেতে বা এড়িয়ে যেতে যেকোনো জায়গায় আলতো চাপুন।';

  @override
  String get totalLabel => 'মোট';

  @override
  String get reactionsLabel => 'প্রতিক্রিয়া';

  @override
  String get voiceNotesLabel => 'ভয়েস নোট';

  @override
  String get recordLabel => 'রেকর্ড';

  @override
  String get noVoiceNotes => 'এখনও কোন ভয়েস নোট';

  @override
  String get firstVoiceNotePrompt => 'প্রথম ভয়েস নোট ছেড়ে!';

  @override
  String get microphonePermissionRequired => 'মাইক্রোফোন অনুমতি প্রয়োজন';

  @override
  String get saveVoiceNote => 'ভয়েস নোট সংরক্ষণ করুন';

  @override
  String paragraphRecordingLabel(int index) {
    return 'অনুচ্ছেদের জন্য ভয়েস রেকর্ডিং $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'সর্বোচ্চ $time';
  }

  @override
  String get startRecordingPrompt => 'রেকর্ডিং শুরু করতে বোতামে ট্যাপ করুন';

  @override
  String get voiceNoteUploadError => 'ভয়েস নোট আপলোড ব্যর্থ হয়েছে';

  @override
  String get report => 'রিপোর্ট';

  @override
  String get podcastStudio => 'পডকাস্ট স্টুডিও';

  @override
  String get soundEffects => 'শব্দ প্রভাব';

  @override
  String get startNarrationPrompt =>
      'অধ্যায় বর্ণনা শুরু করতে রেকর্ড বোতামে আলতো চাপুন';

  @override
  String get narrationUploading => 'বর্ণনা আপলোড হচ্ছে...';

  @override
  String get narrationUploadSuccess => 'সফলভাবে আপলোড করা হয়েছে!';

  @override
  String get narrationUploadError => 'আপলোড ব্যর্থ হয়েছে';

  @override
  String get selectNarration => 'বর্ণনা নির্বাচন করুন';

  @override
  String narratorLabel(String name) {
    return 'বর্ণনাকারী: $name';
  }

  @override
  String get noNarrations => 'কোন বর্ণনা এখনো';

  @override
  String get firstNarrationPrompt => 'প্রথম অডিওবুক রেকর্ড করুন!';

  @override
  String get pendingNarrationsEmpty => 'কোন মুলতুবি বর্ণনা নেই';

  @override
  String get approve => 'অনুমোদন করুন';

  @override
  String get nowPlaying => 'এখন খেলা হচ্ছে';

  @override
  String get sleepTimer => 'স্লিপ টাইমার';

  @override
  String minutesLabel(int minutes) {
    return '$minutes মিনিট';
  }

  @override
  String get endOfChapter => 'অধ্যায়ের শেষ';

  @override
  String stopAfterMinutes(int minutes) {
    return '$minutes মিনিট পরে থামুন';
  }

  @override
  String get newAudioChapter => 'নতুন অডিও অধ্যায়';

  @override
  String get editAudioChapter => 'অধ্যায় সম্পাদনা করুন';

  @override
  String get recordingStatusLabel => 'রেকর্ডিং...';

  @override
  String get recordingCompleteLabel => 'রেকর্ডিং সম্পূর্ণ';

  @override
  String get rerecordLabel => 'পুনরায় রেকর্ড করুন';

  @override
  String get readyToRecordLabel => 'রেকর্ড করার জন্য প্রস্তুত';

  @override
  String get startRecordingActionLabel =>
      'রেকর্ডিং শুরু করতে বোতামে ট্যাপ করুন';

  @override
  String get storyFormat => 'গল্পের বিন্যাস';

  @override
  String get writtenStory => 'লেখা গল্প';

  @override
  String get writeText => 'পাঠ্য হিসাবে লিখুন';

  @override
  String get audioStory => 'অডিও গল্প';

  @override
  String get recordAudio => 'অডিও হিসেবে রেকর্ড করুন';

  @override
  String get audioStoryInfo =>
      'আপনি আপনার গল্পটি অডিও হিসাবে রেকর্ড করবেন। আপনি মাইক্রোফোন দিয়ে প্রতিটি অধ্যায় পড়তে পারেন।';

  @override
  String get effectRain => 'বৃষ্টি';

  @override
  String get effectThunder => 'বজ্র';

  @override
  String get effectWind => 'বাতাস';

  @override
  String get effectFire => 'আগুন';

  @override
  String get effectOcean => 'মহাসাগরের ঢেউ';

  @override
  String get effectBirds => 'পাখি';

  @override
  String get effectFootsteps => 'পদচিহ্ন';

  @override
  String get effectDoor => 'দরজা খোলা';

  @override
  String get effectKnock => 'ডোর নকিং';

  @override
  String get effectGlass => 'কাচ ভাঙা';

  @override
  String get effectSuspense => 'সাসপেন্স';

  @override
  String get effectRomantic => 'রোমান্টিক';

  @override
  String get effectHappy => 'খুশি';

  @override
  String get effectSad => 'দুঃখজনক';

  @override
  String get effectHorror => 'হরর';

  @override
  String get effectCrowd => 'ভিড়';

  @override
  String get effectCity => 'শহর';

  @override
  String get effectForest => 'বন';

  @override
  String get anonymousLabel => 'বেনামী';

  @override
  String get categoryNature => 'প্রকৃতি';

  @override
  String get categoryAction => 'অ্যাকশন';

  @override
  String get categoryMusic => 'সঙ্গীত';

  @override
  String get categoryAmbience => 'পরিবেশ';

  @override
  String get pleaseEnterChapterTitle => 'অনুগ্রহ করে অধ্যায়ের শিরোনাম লিখুন';

  @override
  String get pleaseRecordAudio => 'অডিও রেকর্ড করুন';

  @override
  String get paragraph => 'অনুচ্ছেদ';

  @override
  String get noPendingNarrations => 'কোন মুলতুবি বর্ণনা নেই';

  @override
  String effectsCount(int count) {
    return '$count প্রভাব';
  }

  @override
  String get studioGain => 'লাভ';

  @override
  String get studioReverb => 'Reverb';

  @override
  String get studioNoiseReduction => 'নয়েজ রিডাকশন';

  @override
  String get micSettings => 'মাইক সেটিংস';

  @override
  String get waveform => 'তরঙ্গরূপ';

  @override
  String get fromYourVoice => 'আপনার ভয়েস থেকে';

  @override
  String get listenNow => 'এখন শুনুন';

  @override
  String get minutes => 'মিনিট';

  @override
  String get effectPiano => 'পিয়ানো';

  @override
  String get speed => 'গতি';

  @override
  String get likeVerb => 'লাইক';

  @override
  String get studioRecording => 'রেকর্ডিং';

  @override
  String get studioPaused => 'বিরতি দেওয়া হয়েছে';

  @override
  String get studioResume => 'পুনরায় শুরু করুন';

  @override
  String get studioStop => 'থামো';

  @override
  String get studioTrimStart => 'ট্রিম স্টার্ট';

  @override
  String get studioTrimEnd => 'ট্রিম শেষ';

  @override
  String get studioDeleteSegment => 'সেগমেন্ট মুছুন';

  @override
  String get studioNoiseRemoval => 'গোলমাল অপসারণ';

  @override
  String get studioAudioCleaning => 'অডিও ক্লিনিং';

  @override
  String get studioEffectsLibrary => 'ইফেক্ট লাইব্রেরি';

  @override
  String get authorNote => 'লেখকের নোট';

  @override
  String get listenAuthorNote => 'লেখক নোট শুনুন';

  @override
  String get addToCollection => 'সংগ্রহে যোগ করুন';

  @override
  String get createCollection => 'সংগ্রহ তৈরি করুন';

  @override
  String get collectionName => 'সংগ্রহের নাম';

  @override
  String get myCollections => 'আমার সংগ্রহ';

  @override
  String get readyToRecord => 'রেকর্ড করার জন্য প্রস্তুত';

  @override
  String get script => 'স্ক্রিপ্ট';

  @override
  String get autoScroll => 'অটো স্ক্রোল';

  @override
  String get discardRecordingTitle => 'রেকর্ডিং বাতিল করুন';

  @override
  String get discardRecordingDesc => 'রেকর্ডিং বর্ণনা বাতিল করুন';

  @override
  String get uploadSuccess => 'আপলোড সফল';

  @override
  String uploadFailed(String error) {
    return 'আপলোড ব্যর্থ হয়েছে৷';
  }

  @override
  String get narrationPublishedTitle => 'বয়ান প্রকাশিত';

  @override
  String get narrationPublishedDesc => 'বর্ণনা প্রকাশিত বিবরণ';

  @override
  String get micPermissionRequired => 'মাইক্রোফোন অনুমতি প্রয়োজন';

  @override
  String get giftLabel => 'উপহার লেবেল';

  @override
  String get bookmark => 'বুকমার্ক';

  @override
  String get bookmarkAdded => 'বুকমার্ক যোগ করা হয়েছে';

  @override
  String get bookmarkRemoved => 'বুকমার্ক সরানো হয়েছে';

  @override
  String get selectGift => 'উপহার নির্বাচন করুন';

  @override
  String giftSent(String name) {
    return 'উপহার পাঠানো হয়েছে: $name';
  }

  @override
  String get premiumListening => 'প্রিমিয়াম লিসেনিং';

  @override
  String get noCollectionsYet => 'এখনও কোন সংগ্রহ নেই.';

  @override
  String get createFirstCollection => 'আপনার প্রথম সংগ্রহ তৈরি করুন!';

  @override
  String storiesCount(int count) {
    return '$count গল্প';
  }

  @override
  String get addedToCollection => 'সংগ্রহে যোগ করা হয়েছে';

  @override
  String get removedFromCollection => 'সংগ্রহ থেকে সরানো হয়েছে';

  @override
  String get reviewRecording => 'পর্যালোচনা রেকর্ডিং';

  @override
  String get rerecord => 'পুনরায় রেকর্ড করুন';

  @override
  String get exitRecordingTitle => 'রেকর্ডিং থেকে প্রস্থান করুন';

  @override
  String get exitRecordingMessage => 'রেকর্ডিং বার্তা থেকে প্রস্থান করুন';

  @override
  String get effectAdded => 'প্রভাব যোগ করা হয়েছে';

  @override
  String get cutRegions => 'অঞ্চল কাটা';

  @override
  String get recording => 'রেকর্ডিং';

  @override
  String get ready => 'প্রস্তুত';

  @override
  String get voiceNote => 'ভয়েস নোট';

  @override
  String get ecoCancellation => 'ইকো বাতিলকরণ';

  @override
  String get audioCompression => 'অডিও কম্প্রেশন';

  @override
  String get scriptReading => 'পড়া';

  @override
  String get scriptWriting => 'লেখা';

  @override
  String get scriptWritingHint => 'স্ক্রিপ্ট লেখার ইঙ্গিত';

  @override
  String get enterScriptHint => 'স্ক্রিপ্ট ইঙ্গিত লিখুন';

  @override
  String get audioEditor => 'অডিও সম্পাদক';

  @override
  String get trimAudio => 'ট্রিম অডিও';

  @override
  String get audioEffects => 'অডিও প্রভাব';

  @override
  String get fadeEffects => 'বিবর্ণ প্রভাব';

  @override
  String get backgroundMusic => 'ব্যাকগ্রাউন্ড মিউজিক';

  @override
  String get noiseReduction => 'নয়েজ রিডাকশন';

  @override
  String get bassBoost => 'বাস বুস্ট';

  @override
  String get reverb => 'Reverb';

  @override
  String get duration => 'সময়কাল';

  @override
  String get applyChanges => 'পরিবর্তনগুলি প্রয়োগ করুন';

  @override
  String get bgMusicRain => 'বৃষ্টি';

  @override
  String get bgMusicForest => 'বন';

  @override
  String get bgMusicPiano => 'পিয়ানো';

  @override
  String get bgMusicLofi => 'লোফি';

  @override
  String get bgMusicOcean => 'মহাসাগর';

  @override
  String get bgMusicCafe => 'ক্যাফে';

  @override
  String get equalizer => 'ইকুয়ালাইজার';

  @override
  String get bass => 'বাস';

  @override
  String get treble => 'ট্রেবল';

  @override
  String get reset => 'রিসেট করুন';

  @override
  String get addBookmark => 'বুকমার্ক যোগ করুন';

  @override
  String get bookmarks => 'বুকমার্ক';

  @override
  String get noBookmarks => 'এখনও কোন বুকমার্ক নেই.';

  @override
  String get downloadForOffline => 'অফলাইনে ডাউনলোড করুন';

  @override
  String get downloading => 'ডাউনলোড হচ্ছে...';

  @override
  String get deleteDownload => 'ডাউনলোড মুছুন';

  @override
  String get deleteDownloadConfirm => 'ডাউনলোড নিশ্চিত করুন মুছুন';

  @override
  String get shareAtTime => 'সময়ে শেয়ার করুন';

  @override
  String get searchWord => 'শব্দ অনুসন্ধান করুন';

  @override
  String get chapterTitle => 'অধ্যায়ের শিরোনাম';

  @override
  String get apply => 'আবেদন করুন';

  @override
  String get maxDistance => 'সর্বোচ্চ দূরত্ব';

  @override
  String get defaultUserName => 'ব্যবহারকারী';

  @override
  String get insufficientCoinsForSuperLike =>
      'সম্পাদকের পছন্দের জন্য অপর্যাপ্ত কয়েন!';

  @override
  String get km => 'কিমি';

  @override
  String get storyNotFound => 'গল্প পাওয়া যায়নি';

  @override
  String get continueListening => 'শোনা চালিয়ে যান';

  @override
  String get continueReadingPrefix => 'আপনি যেখানে রেখেছিলেন:';

  @override
  String get startListening => 'শোনা শুরু করুন';

  @override
  String get minutesAbbr => 'মিনিট';

  @override
  String get audioNote => 'অডিও নোট';

  @override
  String get commentAction => 'মন্তব্য করুন';

  @override
  String get commentNotificationTitle => 'আপনার গল্পে নতুন মন্তব্য! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username একটি উদ্ধৃতিতে মন্তব্য করেছে: \"$username\"';
  }

  @override
  String get tokenError => 'টোকেন তথ্য অনুপলব্ধ.';

  @override
  String get socialLikeNotifTitle => 'নতুন লাইক';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name আপনার পোস্ট পছন্দ করেছে: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'নতুন উত্তর';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name আপনার পোস্টের উত্তর দিয়েছে: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'উদ্ধৃত';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name আপনার পোস্ট উদ্ধৃত করেছে: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'পুনরায় পোস্ট করা হয়েছে';

  @override
  String socialRepostNotifBody(String name) {
    return '$name আপনার পোস্ট পুনরায় পোস্ট করেছে৷';
  }

  @override
  String get codexCoinRateTR => '1 কোডেক্স কয়েন = 3.00 TL';

  @override
  String get codexCoinRateUSD => '1 কোডেক্স কয়েন = 0.20';

  @override
  String codexCoinLabel(int amount) {
    return 'পরিমাণ কোডেক্স কয়েন';
  }

  @override
  String get adminPanelSubtitle => 'ব্যবস্থাপনা এবং সেটিংস';

  @override
  String get loginRequired => 'লগইন করুন';

  @override
  String get noDrafts => 'কোন খসড়া পাওয়া যায়নি.';

  @override
  String get defaultShareText => 'কোডেক্স গল্প থেকে উদ্ধৃতি...';

  @override
  String get requiredField => 'এই ক্ষেত্র প্রয়োজন';

  @override
  String get passwordMismatch => 'পাসওয়ার্ড মেলে না';

  @override
  String get other => 'অন্যান্য';

  @override
  String get postUpdated => 'পোস্ট আপডেট!';

  @override
  String get commentDeleted => 'মন্তব্য মুছে ফেলা হয়েছে!';

  @override
  String get editComment => 'মন্তব্য সম্পাদনা করুন';

  @override
  String get commentUpdated => 'মন্তব্য আপডেট!';

  @override
  String get userBlockedYou => 'এই ব্যবহারকারী আপনাকে ব্লক করেছে';

  @override
  String get unblock => 'আনব্লক করুন';

  @override
  String get premiumSubscription => 'কোডেক্স প্রিমিয়াম';

  @override
  String get premiumActive => 'সক্রিয়';

  @override
  String get premiumFeatureNoAds => 'বিজ্ঞাপন-মুক্ত অভিজ্ঞতা';

  @override
  String get premiumFeatureMonthlyCoins => 'প্রতি মাসে 45টি কোডেক্স কয়েন';

  @override
  String get premiumFeatureBadge => 'এক্সক্লুসিভ প্রিমিয়াম ব্যাজ';

  @override
  String premiumExpiryDate(String date) {
    return 'মেয়াদ শেষ হবে: $date';
  }

  @override
  String get purchaseButton => 'ক্রয়';

  @override
  String get restorePurchases => 'কেনাকাটা পুনরুদ্ধার করুন';

  @override
  String get coinPackageSubtitle => 'কোডেক্স কয়েন প্যাকেজ';

  @override
  String get premiumActivated => 'প্রিমিয়াম সদস্যপদ সক্রিয়! 🎉';

  @override
  String get giftReceivedTitle => 'উপহার গৃহীত! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName আপনাকে \'$senderName\' এর জন্য $senderName কয়েন পাঠিয়েছে!';
  }

  @override
  String get giftSentTitle => '✅ উপহার পাঠানো হয়েছে';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'আপনি লেখক $amount কে $amount কয়েন পাঠিয়েছেন।';
  }

  @override
  String get premiumActiveTitle => 'প্রিমিয়াম সক্রিয়! 🌟';

  @override
  String get premiumActiveBody =>
      'আপনার কোডেক্স প্রিমিয়াম সদস্যতা সফলভাবে সক্রিয় করা হয়েছে। ধন্যবাদ!';

  @override
  String get coinsLoadedTitle => 'কয়েন লোড হয়েছে 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount কয়েন আপনার অ্যাকাউন্টে যোগ করা হয়েছে। সুখী পড়া!';
  }

  @override
  String get editorsChoiceDesc => 'পড়া আবশ্যক, অবশ্যই চেক আউট';

  @override
  String get channels => 'চ্যানেল';

  @override
  String get createChannel => 'চ্যানেল তৈরি করুন';

  @override
  String get channelDesc => 'বর্ণনা';

  @override
  String get channelNameHint => 'যেমন: বুক ক্লাব';

  @override
  String get joinChannel => 'চ্যানেলে যোগ দিন';

  @override
  String get channelMembers => 'সদস্যরা';

  @override
  String get noChannels => 'এখনো কোনো চ্যানেল নেই। একটি তৈরি করুন!';

  @override
  String get createChannelTitle => 'চ্যানেল তৈরি করুন';

  @override
  String get noPinnedMessages => 'কোনো পিন করা বার্তা নেই।';

  @override
  String pinnedBy(String senderName) {
    return '$senderName দ্বারা পিন করা হয়েছে';
  }

  @override
  String slowModeActive(int seconds) {
    return 'স্লো মোড সক্রিয়। অনুগ্রহ করে ${seconds}s অপেক্ষা করুন।';
  }

  @override
  String get uploadingMedia => 'মিডিয়া আপলোড হচ্ছে...';

  @override
  String get shareImage => 'ছবি শেয়ার করুন';

  @override
  String get shareVideo => 'ভিডিও শেয়ার করুন';

  @override
  String get camera => 'ক্যামেরা';

  @override
  String get moderationSettings => 'মডারেশন সেটিংস';

  @override
  String get slowMode => 'স্লো মোড';

  @override
  String slowModeCooldownDesc(int seconds) {
    return 'বার্তাগুলির মধ্যে ${seconds}s অপেক্ষার সময়';
  }

  @override
  String get selectDuration => 'সময়কাল নির্বাচন করুন';

  @override
  String userMutedFor(String duration) {
    return '$duration এর জন্য ব্যবহারকারী নিঃশব্দ';
  }

  @override
  String get myProfile => 'আমার প্রোফাইল';

  @override
  String get promoteToAdmin => 'অ্যাডমিনে প্রমোট করুন';

  @override
  String get demoteAdmin => 'অ্যাডমিন সরান';

  @override
  String get muteUser => 'নিঃশব্দ';

  @override
  String get kick => 'লাথি';

  @override
  String get ban => 'নিষেধাজ্ঞা';

  @override
  String get unpinMessage => 'বার্তা আনপিন করুন';

  @override
  String get pinMessage => 'পিন বার্তা';

  @override
  String welcomeToRoom(String roomName) {
    return '# $roomName রুমে স্বাগতম!';
  }

  @override
  String get startConversation => 'কথোপকথন শুরু করুন।';

  @override
  String get typeToSearch => 'অনুসন্ধান করতে টাইপ করুন';

  @override
  String noResultsFor(String query) {
    return '\"$query\" এর জন্য কোন ফলাফল নেই';
  }

  @override
  String get changePassword => 'পাসওয়ার্ড পরিবর্তন করুন';

  @override
  String get oldPassword => 'পুরানো পাসওয়ার্ড';

  @override
  String get newPassword => 'নতুন পাসওয়ার্ড';

  @override
  String get passwordRequired => 'পাসওয়ার্ড প্রয়োজন';

  @override
  String get incorrectPassword => 'ভুল পাসওয়ার্ড';

  @override
  String get passwordUpdated => 'পাসওয়ার্ড সফলভাবে আপডেট করা হয়েছে';

  @override
  String enterRoomPassword(String roomName) {
    return '#$roomName এর জন্য পাসওয়ার্ড লিখুন';
  }

  @override
  String get textChannels => 'পাঠ্য চ্যানেল';

  @override
  String get createTextChannel => 'টেক্সট চ্যানেল তৈরি করুন';

  @override
  String get textChannel => 'টেক্সট চ্যানেল';

  @override
  String get lockedChannel => 'লক করা চ্যানেল (এনক্রিপ্ট করা)';

  @override
  String get editChannel => 'চ্যানেল সম্পাদনা করুন';

  @override
  String get channelDescription => 'চ্যানেল বর্ণনা';

  @override
  String get members => 'সদস্যরা';

  @override
  String get online => 'অনলাইন';

  @override
  String get offline => 'অফলাইন';

  @override
  String get owner => 'মালিক';

  @override
  String get admin => 'অ্যাডমিন';

  @override
  String slowModeDesc(int seconds) {
    return 'সদস্যরা প্রতি $seconds সেকেন্ডে বার্তা পাঠাতে পারেন।';
  }

  @override
  String get channelCreated => 'চ্যানেল সফলভাবে তৈরি করা হয়েছে';

  @override
  String get channelDeleted => 'চ্যানেল মুছে ফেলা হয়েছে';

  @override
  String get deleteChannelConfirm =>
      'আপনি কি এই চ্যানেলটি মুছতে চান? পূর্বাবস্থায় ফেরানো যাবে না।';

  @override
  String get leaveChannelConfirm =>
      'আপনি কি এই চ্যানেলটি ছেড়ে যাওয়ার বিষয়ে নিশ্চিত?';

  @override
  String get messagePinned => 'বার্তা পিন করা হয়েছে৷';

  @override
  String get messageUnpinned => 'বার্তা আনপিন করা হয়েছে৷';

  @override
  String get searchChannels => 'চ্যানেল অনুসন্ধান করুন';

  @override
  String get searchMembers => 'সদস্যদের অনুসন্ধান করুন';

  @override
  String get noMembers => 'কোনো সদস্য পাওয়া যায়নি';

  @override
  String get gallery => 'গ্যালারি';

  @override
  String get copyText => 'টেক্সট কপি করুন';

  @override
  String get readingListCreated => 'পড়ার তালিকা তৈরি করা হয়েছে';

  @override
  String get readingListDeleted => 'পড়ার তালিকা মুছে ফেলা হয়েছে';

  @override
  String get addToReadingList => 'পড়ার তালিকায় যোগ করুন';

  @override
  String get createReadingList => 'পড়ার তালিকা তৈরি করুন';

  @override
  String get publicList => 'পাবলিক';

  @override
  String get privateList => 'ব্যক্তিগত তালিকা';

  @override
  String get emptyReadingList => 'এই পড়ার তালিকাটি খালি';

  @override
  String get join => 'যোগদান করুন';

  @override
  String get required => 'প্রয়োজন';

  @override
  String get closeSearch => 'সার্চ বন্ধ করুন';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'কোডেক্সে আমার তৈরি \'$listName\' পড়ার তালিকা দেখুন! $listName দারুন গল্প রয়েছে।';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'আমার কোডেক্স পড়ার তালিকা: $listName';
  }

  @override
  String get noReadingListsCreated => 'আপনি এখনও কোনো তালিকা তৈরি করেননি।';

  @override
  String get noPublicReadingLists =>
      'এই ব্যবহারকারীর জন্য কোনো সর্বজনীন তালিকা নেই।';

  @override
  String get untitledCollection => 'শিরোনামহীন সংগ্রহ';

  @override
  String get shareList => 'শেয়ার তালিকা';

  @override
  String get addMembers => 'সদস্য যোগ করুন';

  @override
  String get broadcastChannel => 'সম্প্রচার চ্যানেল';

  @override
  String get broadcastRoom => 'সম্প্রচার কক্ষ';

  @override
  String get onlyAdminsCanPostInRoom =>
      'শুধুমাত্র অ্যাডমিনরা এই রুমে পোস্ট করতে পারেন।';

  @override
  String get roomCapacity => 'রুম ক্ষমতা';

  @override
  String get unlimited => 'আনলিমিটেড';

  @override
  String usersCount(int count) {
    return '$count ব্যবহারকারী';
  }

  @override
  String get roomFull => 'রুম ভর্তি';

  @override
  String get joinRoom => 'রুমে যোগ দিন';

  @override
  String chapterAge(String age) {
    return 'অধ্যায় $age';
  }

  @override
  String get synopsis => 'সারমর্ম';

  @override
  String get nextBook => 'পরবর্তী বই';

  @override
  String get currentlyReading => 'বর্তমানে পড়ছেন';

  @override
  String get editorsChoiceAction => 'সম্পাদকের পছন্দ';

  @override
  String matchScore(int score) {
    return '%$score মিল';
  }

  @override
  String get nearby => 'কাছাকাছি';

  @override
  String get editMatchProfile => 'ম্যাচ প্রোফাইল সম্পাদনা করুন';

  @override
  String get photosMax5 => 'ফটো (সর্বোচ্চ 6)';

  @override
  String get booksReadCount => 'বই পড়া';

  @override
  String get favoriteBook => 'প্রিয় বই';

  @override
  String get top10Books => 'প্রিয় বই';

  @override
  String get bookLabel => 'বই';

  @override
  String get favGenresMax5 => 'Favorite Genres';

  @override
  String get max5GenresError => 'You can select up to 5 genres';

  @override
  String get matchBio => 'Biography';

  @override
  String get matchBioHint => 'Write a short bio for your match profile...';

  @override
  String get uploadAtLeastOnePhoto => 'You must upload at least 1 photo';

  @override
  String get profileSavedSuccess => 'Profile saved successfully';

  @override
  String get favoriteBooks => 'FAVORITE BOOKS';

  @override
  String get removeAdsDescription => 'Get Premium to remove ads!';

  @override
  String get premiumCTA => 'Check it Out';

  @override
  String get reasonSameFavBook => 'Same Favorite Book! 📖';

  @override
  String reasonCommonBooks(String books) {
    return 'Common Books: $books';
  }

  @override
  String reasonCommonGenres(String genres) {
    return 'Common Genres: $genres';
  }

  @override
  String get reasonReadingSameBook => 'Reading the Same Book 📖';

  @override
  String get reasonNewDiscovery => 'Discover Someone New 👋';

  @override
  String matchScoreCommon(String common) {
    return 'Common: $common';
  }

  @override
  String get initialMatchMessage => 'It\'s a Match! Say Hello 👋';

  @override
  String get legalDisclosureTitle => 'Legal Information and Disclaimer';

  @override
  String get legalHeaderWarning =>
      'Please read this legal information carefully before using the Codex platform. Make sure you understand all your rights and responsibilities before engaging in monetization, gifting, purchasing, and subscription activities on the platform.';

  @override
  String get legalTableOfContents => 'Table of Contents';

  @override
  String get legalEarningMechTitle => 'Earning Mechanism';

  @override
  String get legalEarningMechContent =>
      '1. EARNING MODEL FOR AUTHORS\n\nAs an author on the Codex platform, you can earn revenue through the following methods:\n\n• Locked Chapters: You can mark certain chapters of your story as premium content. Readers pay Coins to read these chapters.\n\n• Tips/Gifts: Readers can send you Coins directly if they enjoy your story.\n\n• Subscription Revenue: Codex Subscriber authors enjoy special benefits and receive a higher share of revenue.\n\n2. IMPORTANT NOTICES\n\n• Your earnings are calculated after platform commission is deducted.\n• There is a minimum withdrawal amount (check settings section).\n• Payment requests are processed within 7-14 business days.\n• Platform management approval may be required.\n\n3. LEGAL RESPONSIBILITY\n\n• You are responsible for your earned income.\n• You must fulfill your tax obligations.\n• Codex serves only as an intermediary platform.';

  @override
  String get legalGiftSystemTitle => 'Gift and Tipping System';

  @override
  String get legalGiftSystemContent =>
      '1. HOW THE GIFT SYSTEM WORKS\n\nReaders can support their favorite authors by sending Coins:\n\n• Minimum 1 Coin can be sent.\n• There is no maximum gift limit.\n• Sent gifts are NON-REFUNDABLE.\n\n2. FOR AUTHORS\n\n• 30% platform commission is deducted from gifts you receive.\n• The remaining amount is credited to your wallet.\n• You can initiate a withdrawal from your wallet.\n\n3. FOR READERS\n\n• Coin refunds CANNOT be made after sending a gift.\n• If you send a gift to the wrong person, the platform is not responsible.\n• Gift transactions are processed instantly.\n\n4. PLATFORM RESPONSIBILITY\n\n• Codex acts only as an intermediary in gift transactions between users.\n• Contact support team if a technical error occurs after sending a gift.\n• The platform does not guarantee gift refunds under any circumstances.';

  @override
  String get legalLockedContentTitle => 'Locked Content and Purchase Policy';

  @override
  String get legalLockedContentContent =>
      '1. WHAT IS LOCKED CONTENT?\n\nAuthors can mark certain chapters of their stories as \'Codex Original\'. These chapters:\n\n• Require readers to pay Coins to unlock.\n• Typically cost 5 Coins per chapter (author can adjust).\n• Are permanently accessible once unlocked.\n\n2. PURCHASE RULES\n\n• Locked chapters CANNOT BE REFUNDED after purchase.\n• You have unlimited access to the content.\n• Contact support team if you experience technical issues.\n\n3. COIN USAGE\n\n• Purchase transaction is instantly deducted from your Coin balance.\n• Transaction will not complete if there is insufficient balance.\n• You can use the Store section to purchase Coins.\n\n4. CONTENT QUALITY AND RESPONSIBILITY\n\n• Codex is NOT RESPONSIBLE for the quality of content produced by authors.\n• You can report content complaints to the support team.\n• The platform reserves the right to remove inappropriate content.';

  @override
  String get legalSubscriptionTitle => 'Subscription and Coin System';

  @override
  String get legalSubscriptionContent =>
      '1. CODEX COIN SYSTEM\n\nCoin is Codex platform\'s virtual currency:\n\n• Purchased with real money.\n• Used to unlock locked content.\n• Used to send tips to authors.\n• Coin purchases are NON-REFUNDABLE.\n\n2. PURCHASING COINS\n\n• Purchased through Google Play Store or App Store.\n• Mobile payment, credit card, or other payment methods can be used.\n• Purchased Coins are instantly loaded to your account.\n\n3. SUBSCRIPTION SYSTEM (FOR AUTHORS)\n\nAuthors can apply to become a \'Codex Subscriber Author\':\n\n• Platform management approval is required.\n• Subscriber authors benefit from lower commission rates.\n• Offers special badges and visibility advantages.\n\n4. IMPORTANT WARNINGS\n\n• Coins CANNOT BE CONVERTED to real money (only authors\' earnings can be withdrawn).\n• If you delete your account, unused Coins will NOT BE REFUNDED.\n• Your Coin balance has no expiration date.';

  @override
  String get legalCommissionTitle => 'Platform Commission';

  @override
  String get legalCommissionContent =>
      '1. COMMISSION RATES\n\nThe Codex platform takes commission from the following transactions:\n\n• From locked chapter sales: 30%\n• From tips/gift revenue: 30%\n• These rates may change (users will be notified in advance).\n\n2. COMMISSION CALCULATION\n\nExample:\n• A reader sends 10 Coins as a tip.\n• Platform commission: 3 Coins (30%)\n• Credited to author\'s wallet: 7 Coins\n\n3. WHY IS COMMISSION CHARGED?\n\n• Server costs\n• Application development and maintenance\n• Payment processing fees\n• Customer support and moderation\n• Security and data protection\n\n4. SUBSCRIPTION BENEFITS\n\nCommission rates are lower for Codex Subscriber Authors:\n\n• Standard commission: 30%\n• Subscriber author commission: 20% (can be determined after application)\n\n5. TRANSPARENCY\n\n• You can view commission details from your wallet screen.\n• Net earnings amount is shown for each transaction.';

  @override
  String get legalDisclaimerTitle => 'Disclaimer';

  @override
  String get legalDisclaimerContent =>
      '1. PLATFORM RESPONSIBILITY\n\nThe Codex platform:\n\n• Acts only as an INTERMEDIARY platform between users.\n• Is NOT RESPONSIBLE for content produced by users.\n• Only provides technical infrastructure for financial transactions between users.\n\n2. CONTENT RESPONSIBILITY\n\n• Authors declare that they own the copyrights to the content they produce.\n• Codex is NOT RESPONSIBLE for copyright-infringing content.\n• Reported content is reviewed and removed if necessary.\n\n3. PAYMENT AND FINANCIAL RESPONSIBILITY\n\n• The platform uses third-party services for payment transactions (Google Play, App Store).\n• The terms and conditions of these services apply.\n• Codex is not responsible for technical errors during payment transactions (but provides support).\n\n4. SERVICE INTERRUPTIONS\n\n• The platform may be temporarily out of service due to maintenance or emergencies.\n• Users will be notified in advance when possible.\n• The platform is not responsible for losses due to service interruptions.\n\n5. USER RESPONSIBILITIES\n\n• YOU are responsible for your account security.\n• Do not share your password with anyone.\n• Contact support team immediately in case of unauthorized access.\n\n6. LEGAL WARNINGS\n\n• Platform use is entirely at the user\'s own risk.\n• Codex makes no guarantees (service guarantee, earning guarantee, etc.).\n• The platform reserves the right to make changes as required by legal regulations.';

  @override
  String get legalTaxTitle => 'Tax Responsibility';

  @override
  String get legalTaxContent =>
      '1. USER TAX RESPONSIBILITY\n\n⚠️ IMPORTANT: Tax responsibility for ALL INCOME you earn through the Codex platform belongs to YOU.\n\n• The platform does NOT file tax returns on your behalf.\n• You MUST declare your earnings according to your local tax legislation.\n• Codex does NOT provide tax consulting services.\n\n2. INCOME DOCUMENTS\n\n• You can download your transaction history from your wallet screen.\n• These documents can be used for your tax declaration.\n• Contact support team for more detailed document requests.\n\n3. INTERNATIONAL USERS\n\n• You are obligated to comply with your country\'s tax laws.\n• Codex is NOT RESPONSIBLE for international tax regulations.\n• You may need to pay taxes according to the laws of the country where you earn income.\n\n4. TAX LIABILITY\n\n• You may need to become a taxpayer when you exceed a certain income threshold.\n• We recommend consulting your local tax office or a financial advisor on this matter.\n\n5. PLATFORM RECORDS\n\n• Codex may share information with tax authorities when legally required.\n• All your transactions are recorded.\n• Transparent and legal transactions are strongly recommended.\n\n6. RECOMMENDATIONS\n\n• Keep regular income-expense records.\n• Track your earnings in a separate account.\n• Get professional support on tax matters.\n• Fulfill your legal obligations on time.';

  @override
  String get legalRefundTitle => 'Refund Policy';

  @override
  String get legalRefundContent =>
      '1. GENERAL REFUND POLICY\n\n⚠️ VERY IMPORTANT: COINS and digital content purchased on the Codex platform are NON-REFUNDABLE.\n\nReasons:\n• Instant delivery of digital content\n• Consumed content cannot be returned\n• Platform operational sustainability\n\n2. NON-REFUNDABLE PRODUCTS\n\n• Purchased Coin packages\n• Unlocked story chapters\n• Sent tips/gifts\n• Used premium features\n\n3. EXCEPTIONAL CASES\n\nYou can request a refund only in the following situations:\n\n• If double payment was made due to technical error\n• If purchase transaction completed but content not delivered\n• If unauthorized transaction made from your account due to unauthorized access\n\n4. REFUND REQUEST PROCESS\n\nIf you have an exceptional situation:\n\n• Contact support team\n• Provide transaction details (date, amount, transaction ID)\n• Send screenshots and evidence\n• Response within 7-14 business days\n\n5. APP STORE / GOOGLE PLAY REFUNDS\n\n• Refund requests for Coin purchases must be made to the relevant store (App Store or Google Play).\n• Codex is subject to these stores\' refund policies.\n• Store policies may vary.\n\n6. OUR WARNING\n\nBefore making a purchase:\n• Carefully check what you are purchasing\n• Verify Coin amount and price\n• Remember that refunds cannot be made\n• Contact support team first if you have questions';

  @override
  String get legalUserRightsTitle => 'User Rights and Data Privacy';

  @override
  String get legalUserRightsContent =>
      '1. KVKK AND DATA PRIVACY\n\nCodex protects user data under KVKK (Personal Data Protection Law) and GDPR (European General Data Protection Regulation).\n\n• Your personal data is encrypted\n• Not shared with third parties without permission\n• Stored on secure servers\n\n2. USER RIGHTS\n\nYour rights as users:\n\n• Right to access your data\n• Right to request correction of data\n• Right to request deletion of data (\"Right to be Forgotten\")\n• Right to data portability\n• Right to object to automated decision-making processes\n\n3. DATA COLLECTION AND USE\n\nCodex collects the following data:\n\n• Account information (email, username)\n• Profile information (biography, photo)\n• Usage data (reading habits, likes)\n• Transaction history (purchases, earnings)\n\nThis data is used for:\n• Service provision and improvement\n• Personalized recommendation system\n• Security and fraud prevention\n• Fulfilling legal obligations\n\n4. COOKIES\n\n• The platform uses cookies to improve user experience\n• Essential cookies: Required for application functionality\n• Analytics cookies: Used for usage statistics\n• You can manage cookie preferences from settings\n\n5. ACCOUNT DELETION\n\nYou can delete your account at any time:\n\n• Use Settings > Delete Account option\n• Recovery possible within 30 days\n• ALL your data is PERMANENTLY deleted after 30 days\n• Unused Coin balance is NOT REFUNDED\n\n6. DATA SECURITY\n\nCodex protects your data by:\n\n• Using SSL/TLS encryption\n• Conducting regular security audits\n• Monitoring and blocking unauthorized access\n• Regularly applying security updates\n\n7. CONTACT US FOR SUPPORT\n\nFor questions about data privacy or your user rights:\n• In-app support system\n• Email: support@codexapp.com\n• For Privacy Policy: Settings > Privacy Policy\n\n8. POLICY CHANGES\n\n• Codex reserves the right to update this legal information\n• Users will be notified of significant changes\n• Regular review of this page is recommended';

  @override
  String get legalFooterText =>
      'This legal information explains your and the platform\'s rights and responsibilities while using the Codex platform. If you have any questions or concerns, please contact our support team.';

  @override
  String get legalLastUpdated => 'Last Updated: February 2026';

  @override
  String get legalAndDisclaimer => 'Legal and Disclaimer';

  @override
  String get noBioYet => 'No biography added yet.';

  @override
  String get currentPassword => 'Current Password';

  @override
  String get wrongPassword => 'Current password is wrong.';

  @override
  String get likedYourPost => 'liked your post';

  @override
  String get commentedOnYourPost => 'commented on your post';

  @override
  String get repliedToYourLine => 'replied to your line';

  @override
  String get sentYouAGift => 'sent you a gift';

  @override
  String get repostedYourPost => 'reposted your post';

  @override
  String get repliedToYourPost => 'replied to your post';

  @override
  String get mentionedYou => 'mentioned you';

  @override
  String get publishedANewStory => 'একটি নতুন গল্প প্রকাশ করেছে';

  @override
  String get publishedANewChapter => 'একটি নতুন অধ্যায় প্রকাশ করেছে';

  @override
  String get codexChatTitle => 'কোডেক্সের সাথে চ্যাট করুন';

  @override
  String get codexChatSubtitle => 'অক্ষর সঙ্গে চ্যাট';

  @override
  String get codexChatBadge => 'এআই';

  @override
  String get codexPreparing => 'কোডেক্স প্রস্তুত করা হচ্ছে...';

  @override
  String get codexActivate => 'কোডেক্স সক্রিয় করুন';

  @override
  String get codexLoadingInfo =>
      'কোডেক্স ইঞ্জিন ডাউনলোড হচ্ছে (~2.5 GB)। এটি সম্পূর্ণ অফলাইন ব্যবহারের জন্য একটি এককালীন প্রক্রিয়া।';

  @override
  String get codexFirstTimeInfo =>
      'এই চরিত্রটির সাথে চ্যাট করতে, আমাকে আপনার ফোনে কোডেক্স ইঞ্জিন ডাউনলোড করতে হবে (~2.5 GB)। একবার ডাউনলোড হয়ে গেলে, এটি 100% অফলাইনে কাজ করে।';

  @override
  String get stopDownload => 'ডাউনলোড বন্ধ করুন';

  @override
  String get codexOfflineSupport => 'ডাউনলোড করার পর ইন্টারনেটের প্রয়োজন নেই';

  @override
  String get poweredByCodex => 'কোডেক্স দ্বারা চালিত';

  @override
  String get aboutCodex => 'কোডেক্স সম্পর্কে';

  @override
  String get codexDescription =>
      'কোডেক্স হল একটি মালিকানাধীন এআই ইঞ্জিন যা বিশেষভাবে কোডেক্স স্টোরির জন্য তৈরি করা হয়েছে। সমস্ত প্রক্রিয়াকরণ সরাসরি আপনার ডিভাইসে ঘটে।';

  @override
  String get codexLabelEngine => '🚀 ইঞ্জিন';

  @override
  String get codexLabelPrivacy => '🔒 গোপনীয়তা';

  @override
  String get codexLabelInternet => '🌐 ইন্টারনেট';

  @override
  String get codexLabelChat => '💬 চ্যাট';

  @override
  String get codexStatusUnlimitedChat => 'আনলিমিটেড মেসেজিং';

  @override
  String get codexStatusPrivacyInfo => 'ডেটা কখনই ডিভাইস ছেড়ে যায় না';

  @override
  String get codexStatusNoInternet => 'প্রয়োজন নেই (সম্পূর্ণ অফলাইন)';

  @override
  String get codexStatusCheckingDevice => 'ডিভাইস পরীক্ষা করা হচ্ছে...';

  @override
  String get codexStatusCheckingModel => 'মডেল ফাইল পরীক্ষা করা হচ্ছে...';

  @override
  String get codexStatusLoadingContext =>
      'অধ্যায় এবং চরিত্রের প্রসঙ্গ লোড হচ্ছে...';

  @override
  String get codexStatusStartingSession => 'চরিত্র সেশন শুরু হচ্ছে...';

  @override
  String get codexToChatWith => 'সাথে চ্যাট করতে';

  @override
  String codexChatHint(String characterName) {
    return '$characterName এর সাথে কথা বলুন...';
  }

  @override
  String get codexModelNotReady => 'মডেল ফাইল পাওয়া যায়নি. আগে ডাউনলোড করুন.';

  @override
  String get storyWorldTitle => 'গল্পের জগত';

  @override
  String get charactersTab => 'অক্ষর';

  @override
  String get glossaryTab => 'শব্দকোষ';

  @override
  String get timelineTab => 'টাইমলাইন';

  @override
  String get factionsTab => 'দলাদলি';

  @override
  String get worldMapTab => 'বিশ্বের মানচিত্র';

  @override
  String get relationMapTab => 'সম্পর্কের মানচিত্র';

  @override
  String get factionName => 'উপদলের নাম';

  @override
  String get factionMotto => 'নীতিবাক্য';

  @override
  String get factionMottoHint => 'যেমন: ঐক্যই শক্তি...';

  @override
  String get factionDescription => 'বর্ণনা';

  @override
  String get factionColor => 'রঙ';

  @override
  String get factionMembers => 'সদস্যরা';

  @override
  String get addFaction => 'উপদল যোগ করুন';

  @override
  String get editFaction => 'দলাদলি সম্পাদনা করুন';

  @override
  String get noFactionsYet => 'কোন দল এখনো যোগ করা হয়নি.';

  @override
  String get selectMembers => 'সদস্য নির্বাচন করুন';

  @override
  String memberCount(int count) {
    return '$count সদস্য';
  }

  @override
  String get addRelation => 'সম্পর্ক যোগ করুন';

  @override
  String get editRelation => 'সম্পর্ক সম্পাদনা করুন';

  @override
  String get relationType => 'টাইপ';

  @override
  String get relationRomantic => '❤️ রোমান্টিক';

  @override
  String get relationEnemy => '⚔️ শত্রু';

  @override
  String get relationFamily => '👨‍👩‍👧 পরিবার';

  @override
  String get relationAlly => '🤝 মিত্র';

  @override
  String get relationRival => '🔥 প্রতিদ্বন্দ্বী';

  @override
  String get relationMentor => '🎓 পরামর্শদাতা';

  @override
  String get relationBetrayal => '💔 বিশ্বাসঘাতকতা';

  @override
  String get relationServant => '🛡️ চাকর';

  @override
  String get relationPolitical => '🏛️ রাজনৈতিক';

  @override
  String get relationMysterious => '❓ রহস্যময়';

  @override
  String get relationDescription => 'বর্ণনা';

  @override
  String get relationStrength => 'সম্পর্কের শক্তি';

  @override
  String get relationDirection => 'দিকনির্দেশনা';

  @override
  String get oneWay => 'ওয়ান ওয়ে';

  @override
  String get twoWay => 'টু ওয়ে';

  @override
  String get showAll => 'সব';

  @override
  String get connections => 'সংযোগ';

  @override
  String get noRelationsYet => 'কোন চরিত্র সম্পর্ক এখনো যোগ করা হয়েছে.';

  @override
  String get selectCharacter => 'অক্ষর নির্বাচন করুন';

  @override
  String get fromCharacter => 'থেকে';

  @override
  String get toCharacter => 'প্রতি';

  @override
  String get characterStatus => 'স্ট্যাটাস';

  @override
  String get statusAlive => 'জীবিত';

  @override
  String get statusDead => 'মৃত';

  @override
  String get statusMissing => 'অনুপস্থিত';

  @override
  String get statusUnknown => 'অজানা';

  @override
  String get firstAppearance => 'প্রথম উপস্থিতি';

  @override
  String get firstAppearanceHint => 'যেমন: অধ্যায় 3';

  @override
  String get personalityTraits => 'ব্যক্তিত্বের বৈশিষ্ট্য';

  @override
  String get addTrait => 'বৈশিষ্ট্য যোগ করুন';

  @override
  String get traitName => 'বৈশিষ্ট্যের নাম';

  @override
  String get traitNameHint => 'যেমন: সাহস';

  @override
  String get traitValue => 'মান (1-10)';

  @override
  String get characterGallery => 'চরিত্র গ্যালারি';

  @override
  String get addImage => 'ছবি যোগ করুন';

  @override
  String get characterProfile => 'চরিত্রের প্রোফাইল';

  @override
  String get worldMap => 'বিশ্বের মানচিত্র';

  @override
  String get uploadMap => 'মানচিত্র আপলোড করুন';

  @override
  String get addPin => 'পিন যোগ করুন';

  @override
  String get editPin => 'পিন সম্পাদনা করুন';

  @override
  String get pinTitle => 'অবস্থানের নাম';

  @override
  String get pinDescription => 'অবস্থান বিবরণ';

  @override
  String get noPinsYet => 'কোন পিন এখনো যোগ করা হয়েছে.';

  @override
  String get noMapYet => 'কোন বিশ্বের মানচিত্র এখনো আপলোড.';

  @override
  String get tapToAddPin => 'একটি পিন যোগ করতে মানচিত্রে আলতো চাপুন৷';

  @override
  String get authorControls => 'লেখক নিয়ন্ত্রণ';

  @override
  String get visibilitySettings => 'দৃশ্যমানতা সেটিংস';

  @override
  String get hideItem => 'লুকান';

  @override
  String get showItem => 'দেখান';

  @override
  String get spoilerProtection => 'স্পয়লার সুরক্ষা';

  @override
  String get visibleAfterChapter => 'অধ্যায় পরে দৃশ্যমান';

  @override
  String get worldStats => 'বিশ্ব পরিসংখ্যান';

  @override
  String get hiddenItems => 'লুকানো আইটেম';

  @override
  String get visibleItems => 'দৃশ্যমান আইটেম';

  @override
  String get exploreWorld => 'বিশ্ব অন্বেষণ';

  @override
  String get worldBuilding => 'বিশ্ব ভবন';

  @override
  String get noContentYet => 'কোন বিষয়বস্তু এখনো যোগ করা হয়েছে.';

  @override
  String get writeToCreateStory => 'একটি গল্প তৈরি করতে লিখুন';

  @override
  String get recordToCreateStory => 'একটি গল্প তৈরি করতে রেকর্ড করুন';

  @override
  String get voiceNoteManagementDesc =>
      'আপনার গল্পের সাথে একটি ভয়েস নোট সংযুক্ত আছে। আপনি কি করতে চান?';

  @override
  String get draftAutoLoaded => 'খসড়া স্বয়ংক্রিয়ভাবে লোড হয়েছে';

  @override
  String get draftFound => 'খসড়া পাওয়া গেছে';

  @override
  String get draftRestoreQuestion =>
      'আপনার কাছে একটি অসংরক্ষিত খসড়া আছে। আপনি এটা লোড করতে চান?';

  @override
  String get noDelete => 'না, মুছুন';

  @override
  String get yesLoad => 'হ্যাঁ, লোড';

  @override
  String get selectHint => 'নির্বাচন করুন...';

  @override
  String get currentMembers => 'বর্তমান সদস্যরা';

  @override
  String get charactersCount => 'অক্ষর গণনা';

  @override
  String get wordCountLabel => 'শব্দ গণনা';

  @override
  String get overview => 'ওভারভিউ';

  @override
  String get analytics => 'বিশ্লেষণ';

  @override
  String get quickLook => 'দ্রুত চেহারা';

  @override
  String get likesNoun => 'পছন্দ';

  @override
  String get commentsNoun => 'মন্তব্য';

  @override
  String get libraryNoun => 'লাইব্রেরি';

  @override
  String get authorNoteTab => 'লেখকের নোট';

  @override
  String get storyTip => 'গল্প টিপ';

  @override
  String get dashboardAuthorNoteDesc =>
      'আপনার কভার ইমেজ উচ্চ মানের নিশ্চিত করুন. পাঠকরা 40% বেশি আকর্ষণীয় কভারে ক্লিক করুন।';

  @override
  String get formatInteractive => 'ইন্টারেক্টিভ গল্প';

  @override
  String get formatStandard => 'স্ট্যান্ডার্ড';

  @override
  String get interactiveStoryDesc =>
      'পাঠকের পছন্দের উপর ভিত্তি করে শাখা পাথ এবং বিভিন্ন সমাপ্তি সহ একটি ইন্টারেক্টিভ ফিকশন তৈরি করুন।';

  @override
  String get standardStoryDesc =>
      'ঐতিহ্যগত রৈখিক পড়ার অভিজ্ঞতা অধ্যায় দ্বারা অধ্যায় লিখিত.';

  @override
  String get nodes => 'নোড';

  @override
  String get roadmap => 'রোডম্যাপ';

  @override
  String get howToWriteInteractive => 'কীভাবে একটি ইন্টারেক্টিভ গল্প লিখবেন?';

  @override
  String get howToWriteStep1Title => 'স্টার্ট নোড তৈরি করুন';

  @override
  String get howToWriteStep1Desc =>
      'আপনি যে প্রথম নোডটি যোগ করবেন সেটি গল্পের এন্ট্রি পয়েন্ট হয়ে যায়।';

  @override
  String get howToWriteStep2Title => 'গল্পের পাঠ্য লিখুন';

  @override
  String get howToWriteStep2Desc =>
      'পাঠক নোডের ভিতরে যে অনুচ্ছেদগুলি দেখতে পাবে তা লিখুন।';

  @override
  String get howToWriteStep3Title => 'সিদ্ধান্তের বিকল্প যোগ করুন';

  @override
  String get howToWriteStep3Desc =>
      'পাঠকের জন্য \'বামে যান\', \'ডানে যান\' বোতাম যোগ করুন।';

  @override
  String get howToWriteStep4Title => 'লিঙ্ক নোড একসাথে';

  @override
  String get howToWriteStep4Desc =>
      'প্রতিটি সিদ্ধান্ত কোন নোডের দিকে নিয়ে যায় তা নির্বাচন করুন।';

  @override
  String get howToWriteStep5Title => 'শেষ পয়েন্ট সেট করুন';

  @override
  String get howToWriteStep5Desc =>
      'নোডগুলি চিহ্নিত করুন যেখানে গল্পটি \'এন্ড পয়েন্ট\' হিসাবে শেষ হয়।';

  @override
  String get gotItClose => 'বুঝলাম, বন্ধ';

  @override
  String get totalNodes => 'মোট নোড';

  @override
  String get endPoints => 'শেষ পয়েন্ট';

  @override
  String get noChoiceNodes => 'কোন পছন্দ নেই';

  @override
  String get unlinkedOptions => 'লিঙ্কমুক্ত করা হয়েছে';

  @override
  String get fullyLinked => 'সম্পূর্ণ লিঙ্কড';

  @override
  String get missingLink => 'অনুপস্থিত লিঙ্ক';

  @override
  String get noOptions => 'কোন বিকল্প নেই';

  @override
  String get endNode => 'শেষ নোড';

  @override
  String get unlinked => 'লিঙ্কমুক্ত করা হয়েছে';

  @override
  String get notSet => 'সেট নয়';

  @override
  String nodeOptions(int count) {
    return 'বিকল্প: $count';
  }

  @override
  String get deleteNodeWarning =>
      'আপনি কি এই নোড এবং এর লিঙ্ক করা বিকল্পগুলি মুছে ফেলার বিষয়ে নিশ্চিত?';

  @override
  String get treeStartNode => 'নোড শুরু করুন';

  @override
  String get treeNormalNode => 'নিয়মিত নোড';

  @override
  String get treeEndNode => 'শেষ নোড';

  @override
  String get treeWarning => 'অনুপস্থিত/ত্রুটি';

  @override
  String routeTo(String target) {
    return 'লক্ষ্য: $target';
  }

  @override
  String get nodeEditor => 'নোড সম্পাদক';

  @override
  String get addNode => 'নতুন নোড যোগ করুন';

  @override
  String get editNode => 'নোড সম্পাদনা করুন';

  @override
  String get nodeTitle => 'নোড শিরোনাম';

  @override
  String get nodeContent => 'গল্পের বিষয়বস্তু';

  @override
  String get nodeTitleHint => 'যেমন: দ্য ডার্ক ফরেস্ট';

  @override
  String get nodeContentHint => 'গল্পের এই অংশে কী ঘটে? দৃশ্যটি বর্ণনা করুন...';

  @override
  String get nodeIsEnd => 'এটি একটি শেষ বিন্দু?';

  @override
  String get nodeIsEndDesc =>
      'যদি নির্বাচিত হয়, কোন বিকল্প দেওয়া হয় না এবং গল্প এখানে শেষ হয়।';

  @override
  String get options => 'অপশন';

  @override
  String get addOption => 'বিকল্প যোগ করুন';

  @override
  String get optionTextHint => 'যেমন: বনের গভীরে যান';

  @override
  String get targetNodeNotSet => 'টার্গেট নোড সেট করা হয়নি';

  @override
  String targetNodeSet(String target) {
    return 'লক্ষ্য: $target';
  }

  @override
  String get selectTargetNode => 'টার্গেট নোড নির্বাচন করুন';

  @override
  String get nodeStartStart => 'ওভার শুরু করুন';

  @override
  String nodeTransitions(int count) {
    return 'ধাপ $count';
  }

  @override
  String get decisionRequired => 'সিদ্ধান্ত প্রয়োজন:';

  @override
  String get noOptionForReader => 'এখানে পাঠকের জন্য কোন বিকল্প যোগ করা হয়নি।';

  @override
  String get optionNotLinked =>
      'এই বিকল্পটি এখনও কোনো নোডের সাথে লিঙ্ক করা হয়নি!';

  @override
  String get storyEnd => 'শেষ';

  @override
  String storyEndSteps(int count) {
    return 'আপনি $count ধাপে এই সমাপ্তিতে পৌঁছেছেন!';
  }

  @override
  String get storyEndChoices => 'আপনার পছন্দ আপনাকে এই শেষের দিকে নিয়ে গেছে।';

  @override
  String get playAgainDiff => 'বিভিন্ন পছন্দের সাথে আবার খেলুন';

  @override
  String get badgeInteractive => 'ইন্টারেক্টিভ';

  @override
  String get badgeDuet => 'ডুয়েট';

  @override
  String get badgeAudioBook => 'অডিওবুক';

  @override
  String get likeLoginRequired => 'লাইক করার জন্য আপনাকে লগ ইন করতে হবে।';

  @override
  String get giftLoginRequired => 'একটি উপহার পাঠাতে আপনাকে লগ ইন করতে হবে।';

  @override
  String giftSentSuccess(int amount) {
    return '$amount কয়েন লেখকের কাছে পাঠানো হয়েছে! ধন্যবাদ 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'উপহার পাঠাতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'একটি ত্রুটি ঘটেছে: $error';
  }

  @override
  String get targetNodeNotFound => 'লক্ষ্য নোড পাওয়া যায়নি.';

  @override
  String get noDataFound => 'কোন তথ্য পাওয়া যায়নি.';

  @override
  String get goBack => 'ফিরে যান';

  @override
  String welcomeUser(String name) {
    return 'স্বাগতম, $name';
  }

  @override
  String get writeJourneyReady => 'আপনি আপনার লেখক যাত্রায় আজ কি করতে পারেন?';

  @override
  String get coAuthors => 'সহ-লেখক';

  @override
  String get addCoAuthor => 'যোগ করুন';

  @override
  String get noCoAuthorsYet => 'এখনো কোনো সহ-লেখক নেই।';

  @override
  String get searchUserHint => 'ব্যবহারকারীর নাম দিয়ে অনুসন্ধান করুন...';

  @override
  String get coAuthorInviteTitle => 'সহ-লেখক আমন্ত্রণ';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName আপনাকে \'$senderName\' গল্পে একজন সহ-লেখক হিসেবে যুক্ত করেছে!';
  }

  @override
  String get unnamedStory => 'নাম না জানা গল্প';

  @override
  String get anonymousWriter => 'একজন লেখক';

  @override
  String currentlyEditing(String name) {
    return 'বর্তমানে সম্পাদনা করা হচ্ছে: $name';
  }

  @override
  String get unnamedCoAuthor => 'সহ-লেখক';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'আমরা Codex Originals-এর জন্য অন্তত 3টি অধ্যায় বিনামূল্যে রাখার পরামর্শ দিই। পাঠকরা যদি প্রথম অধ্যায়গুলি উপভোগ করেন তবে তারা বাকি গল্পটি কিনতে চাইবেন।';

  @override
  String get swipeUpForNextCody => 'পরবর্তী কোডির জন্য উপরে সোয়াইপ করুন';

  @override
  String get featuresSection => 'বৈশিষ্ট্য';

  @override
  String get codexWrapped => 'কোডেক্স মোড়ানো';

  @override
  String get codexWrappedDesc => 'আপনার বার্ষিক পড়ার সারাংশ';

  @override
  String get readingChallenges => 'পড়ার চ্যালেঞ্জ';

  @override
  String get readingChallengesDesc => 'আপনার পড়ার লক্ষ্য নির্ধারণ করুন';

  @override
  String get writingStreak => 'লেখার স্ট্রীক';

  @override
  String get writingStreakDesc => 'আপনার দৈনন্দিন লেখার অভ্যাস ট্র্যাক করুন';

  @override
  String get bookClubs => 'বুক ক্লাব';

  @override
  String get bookClubsDesc => 'একসাথে পড়ুন এবং আলোচনা করুন';

  @override
  String get writingMarathon => 'ম্যারাথন লেখা';

  @override
  String get writingMarathonDesc => 'NaNoWriMo-স্টাইল ইভেন্ট';

  @override
  String get wrappedLoading => 'আপনার বছরের সারসংক্ষেপ...';

  @override
  String get wrappedNoData => 'এখনও পর্যাপ্ত ডেটা নেই';

  @override
  String get wrappedNoDataDesc =>
      'আপনার কোডেক্স মোড়ানো আনলক করতে পড়তে এবং লিখতে থাকুন!';

  @override
  String get wrappedSwipe => 'সোয়াইপ করুন';

  @override
  String wrappedYourYear(int year) {
    return '$year আপনার বছর ছিল!';
  }

  @override
  String get wrappedStoriesRead => 'গল্প পড়া';

  @override
  String get wrappedTopGenre => 'টপ জেনার';

  @override
  String get wrappedTopGenreDesc => 'আপনার হৃদয় চুরি যে ধারা';

  @override
  String get wrappedReadingTime => 'মোট পড়ার সময়';

  @override
  String get wrappedReadingTimeDesc => 'ঘণ্টার পর ঘণ্টা গল্পে ডুবে গেছে';

  @override
  String get wrappedWordsRead => 'শব্দ ম্যারাথন';

  @override
  String get wrappedWordsReadDesc => 'শব্দ পড়া';

  @override
  String get wrappedWriterSoul => 'লেখকের আত্মা';

  @override
  String get wrappedWriterSoulDesc => 'লেখা শব্দ';

  @override
  String wrappedPercentile(int percentile) {
    return 'আপনি শীর্ষে আছেন $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'কোডেক্স পাঠকদের মধ্যে';

  @override
  String get wrappedLongestStreak => 'দীর্ঘতম স্ট্রিক';

  @override
  String get wrappedLongestStreakDesc => 'একটানা লেখার দিনগুলি - দুর্দান্ত!';

  @override
  String get quizTitle => 'আপনি কোন চরিত্র?';

  @override
  String get quizDesc => 'ব্যক্তিত্ব কুইজ নিন!';

  @override
  String get quizYouAre => 'তুমি...';

  @override
  String quizShareText(String name) {
    return 'আমি $name পেয়েছি! আপনি কোন চরিত্র? #কোডেক্স';
  }

  @override
  String get quizChatBtn => 'চ্যাট';

  @override
  String get quoteStudioTitle => 'উদ্ধৃতি কার্ড';

  @override
  String get quoteStudioShareBtn => 'শেয়ার করুন';

  @override
  String get quoteCardTitle => 'উদ্ধৃতি কার্ড';

  @override
  String get quoteShare => 'শেয়ার করুন';

  @override
  String get challengesTitle => 'পড়ার চ্যালেঞ্জ';

  @override
  String get challengesEmpty => 'এখনো কোনো লক্ষ্য নির্ধারণ করা হয়নি';

  @override
  String get challengesEmptyDesc =>
      'আপনার অনুপ্রেরণা বাড়ানোর জন্য পড়ার লক্ষ্য নির্ধারণ করুন!';

  @override
  String get challengesAddGoal => 'লক্ষ্য যোগ করুন';

  @override
  String get challengesPickGoal => 'একটি লক্ষ্য চয়ন করুন';

  @override
  String get challengesSetTarget => 'আপনার লক্ষ্য নির্ধারণ করুন';

  @override
  String challengesGoalSet(int target) {
    return 'লক্ষ্য সেট: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year পড়ার লক্ষ্য';
  }

  @override
  String get challengeGenreExplorer => 'জেনার এক্সপ্লোরার';

  @override
  String get challengeNewAuthors => 'নতুন লেখক আবিষ্কার';

  @override
  String get challengeReadingMarathon => 'ম্যারাথন পড়া';

  @override
  String get challengeChapterHunter => 'অধ্যায় হান্টার';

  @override
  String get streakTitle => 'লেখার স্ট্রীক';

  @override
  String get streakDaysInRow => 'একটানা দিন';

  @override
  String streakLongest(int days) {
    return 'দীর্ঘতম: $days দিন';
  }

  @override
  String get streakCalendar => 'ক্যালেন্ডার লেখা';

  @override
  String get streakDailyGoal => 'দৈনিক লক্ষ্য';

  @override
  String get streakRecordStreak => 'রেকর্ড স্ট্রীক';

  @override
  String get streakFreezing => 'স্ট্রিক জমে আছে!';

  @override
  String get streakFreezingDesc =>
      'আপনি আজ লিখলেন না। 10 কয়েনের জন্য আপনার স্ট্রীক উদ্ধার!';

  @override
  String get streakRescue => 'উদ্ধার';

  @override
  String get streakRescued => 'স্ট্রিক উদ্ধার! 🔥';

  @override
  String get streakNotEnoughCoins => 'পর্যাপ্ত কয়েন নেই';

  @override
  String get streakLessLabel => 'কম';

  @override
  String get streakMoreLabel => 'আরও';

  @override
  String get streakWords => 'শব্দ';

  @override
  String get bookClubTitle => 'বুক ক্লাব';

  @override
  String get bookClubDiscover => 'আবিষ্কার করুন';

  @override
  String get bookClubMine => 'আমার ক্লাব';

  @override
  String get bookClubCreate => 'ক্লাব তৈরি করুন';

  @override
  String get bookClubJoin => 'যোগদান করুন';

  @override
  String get bookClubJoined => 'ক্লাবে যোগ দিয়েছেন! 🎉';

  @override
  String get bookClubCreated => 'ক্লাব তৈরি! 🎉';

  @override
  String get bookClubNoClubs => 'এখনো কোনো ক্লাব নেই। প্রথম একটি তৈরি করুন!';

  @override
  String get bookClubNoJoined => 'আপনি এখনো কোনো ক্লাবে যোগ দেননি';

  @override
  String get bookClubName => 'ক্লাবের নাম';

  @override
  String get bookClubDescription => 'বর্ণনা';

  @override
  String get bookClubStoryId => 'গল্পের আইডি (ঐচ্ছিক)';

  @override
  String bookClubMembers(int count) {
    return '$count সদস্য';
  }

  @override
  String get liveReadingTitle => 'লাইভ পড়া';

  @override
  String get liveLabel => 'লাইভ';

  @override
  String get liveListeners => 'শ্রোতা';

  @override
  String get liveYouAreReading => 'আপনি পড়ছেন';

  @override
  String get liveYouAreListening => 'শুনছেন';

  @override
  String get liveReading => 'আপনি পড়ছেন';

  @override
  String get liveListening => 'শুনছেন';

  @override
  String get liveWriteMsg => 'একটি বার্তা লিখুন...';

  @override
  String get liveChatHint => 'একটি বার্তা টাইপ করুন...';

  @override
  String get liveSessionEnded => 'অধিবেশন শেষ';

  @override
  String get betaReaderTitle => 'বিটা রিডার নির্বাচন করুন';

  @override
  String get betaReaderInfo =>
      'নির্বাচিত পাঠকরা অধ্যায়টি প্রকাশিত হওয়ার আগে পড়তে এবং মন্তব্য করতে পারেন। আপনি 5 জন পর্যন্ত নির্বাচন করতে পারেন।';

  @override
  String betaReaderSend(int count) {
    return 'পাঠান ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return '$count বিটা পাঠকদের কাছে পাঠানো হয়েছে! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'কোন অনুগামী পাওয়া যায়নি';

  @override
  String get betaInviteTitle => '📝 বিটা পড়ার আমন্ত্রণ';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'এটি প্রকাশিত হওয়ার আগে আপনাকে \"$storyTitle\" — $storyTitle পড়ার জন্য আমন্ত্রণ জানানো হয়েছে!';
  }

  @override
  String get marathonTitle => 'ম্যারাথন লেখা';

  @override
  String get marathonStyle => 'NaNoWriMo স্টাইল';

  @override
  String get marathonActiveEvents => 'সক্রিয় ইভেন্ট';

  @override
  String get marathonLeaderboard => '🏆 লিডারবোর্ড';

  @override
  String get marathonNoEvents => 'এই মুহূর্তে কোনো সক্রিয় ইভেন্ট নেই';

  @override
  String get marathonComingSoon => 'বড় ম্যারাথন নভেম্বরে শুরু!';

  @override
  String get marathonJoin => 'যোগদান করুন';

  @override
  String marathonTargetWords(int target) {
    return 'লক্ষ্য: $target শব্দ';
  }

  @override
  String get marathonJoined => 'আপনি ম্যারাথনে যোগদান করেছেন! ✍️';

  @override
  String get marathonWords => 'শব্দ';

  @override
  String marathonTarget(int count) {
    return 'লক্ষ্য: $count শব্দ';
  }

  @override
  String marathonWordCount(int count) {
    return '$count শব্দ';
  }

  @override
  String get giftChapterTitle => '🎁 পর্ব উপহার!';

  @override
  String get giftChapterPrice => '5 কয়েনের জন্য';

  @override
  String get giftSearchUser => 'ব্যবহারকারী অনুসন্ধান করুন...';

  @override
  String get giftSendBtn => 'পাঠান 🎁';

  @override
  String get giftNotEnoughCoins => 'পর্যাপ্ত কয়েন নেই';

  @override
  String get giftAlreadyOwned => 'এই ব্যবহারকারী ইতিমধ্যেই এই অধ্যায়ের মালিক৷';

  @override
  String get giftNotifTitle => '🎁 অধ্যায় উপহার!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender আপনাকে \"$sender\" অধ্যায়টি উপহার দিয়েছে!';
  }

  @override
  String get audioComments => 'অডিও মন্তব্য';

  @override
  String get audioCommentsRecord => 'রেকর্ড';

  @override
  String get audioCommentsStop => 'থামো';

  @override
  String get audioCommentsEmpty => 'এখনও কোন অডিও মন্তব্য. প্রথম হতে! 🎙️';

  @override
  String get audioCommentAdded => 'অডিও মন্তব্য যোগ করা হয়েছে!';

  @override
  String get spoilerLabel => '⚠️ স্পয়লার — প্রকাশ করতে আলতো চাপুন';

  @override
  String purchaseBuyAll(int price) {
    return 'সব কিনুন ($price কয়েন)';
  }

  @override
  String get purchaseBuyAllDesc => 'একবারে সমস্ত অধ্যায় আনলক করুন';

  @override
  String get purchaseBuyAllTitle => 'সব অধ্যায় কিনুন';

  @override
  String purchaseBuyAllConfirm(int price) {
    return '$price কয়েনের জন্য সব অধ্যায় আনলক করবেন? (20% ছাড়!)';
  }

  @override
  String get purchaseBuyBtn => 'কিনুন';

  @override
  String get purchaseSuccess => 'সব অধ্যায় আনলক! 🎉';

  @override
  String get pdfExportTitle => 'PDF হিসেবে ডাউনলোড করুন';

  @override
  String get pdfExportDesc => 'গল্পটি অফলাইনে পড়ুন';

  @override
  String get pdfGenerating => 'PDF তৈরি করা হচ্ছে...';

  @override
  String get pdfGenerateError => 'PDF তৈরি করা যায়নি';

  @override
  String get voiceMappingTitle => 'ভয়েস ম্যাপিং';

  @override
  String get voiceMappingSave => 'সংরক্ষণ করুন';

  @override
  String get voiceMappingInfo =>
      'প্রতিটি অক্ষরের জন্য একটি ভিন্ন ভয়েস নির্বাচন করুন। TTS পড়ার সময়, ম্যাপ করা ভয়েসের সাথে সংলাপগুলি পড়া হবে।';

  @override
  String get voiceMappingSaved => 'ভয়েস ম্যাপিং সংরক্ষিত! 🎙️';

  @override
  String get voiceMappingNarrator => 'বর্ণনাকারী';

  @override
  String get fanficLabel => 'ফ্যান ফিকশন';

  @override
  String get fanficOriginalStory => 'মূল গল্প';

  @override
  String get fanficBadge => 'ফ্যান ফিকশন';

  @override
  String get fanficCreateLabel => 'এটা কি ফ্যান ফিকশন?';

  @override
  String get fanficSelectOriginal => 'মূল গল্প নির্বাচন করুন';

  @override
  String get storyViews => 'ভিউ';

  @override
  String get storyLikes => 'পছন্দ';

  @override
  String get storyStatus => 'স্ট্যাটাস';

  @override
  String get storyCompleted => 'সম্পন্ন';

  @override
  String get storyOngoing => 'চলমান';

  @override
  String get storyCopyright => 'কপিরাইট';

  @override
  String get storyAllRightsReserved => 'সর্বস্বত্ব সংরক্ষিত';

  @override
  String get storyTargetAudience => 'লক্ষ্য শ্রোতা';

  @override
  String get storyGeneral => 'সাধারণ';

  @override
  String storyChapter(int num) {
    return 'অধ্যায় $num';
  }

  @override
  String get settingsLibrary => 'লাইব্রেরি';

  @override
  String get editorPicksManagement => 'সম্পাদকের বাছাই ব্যবস্থাপনা';

  @override
  String get editorPicksAddList => 'তালিকা যোগ করুন';

  @override
  String get editorPicksCreateNew => 'নতুন তৈরি করুন';

  @override
  String get editorPicksShowOnHome => 'হোমে দেখান';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'যখন এই বৈশিষ্ট্যটি বন্ধ থাকে, বাছাইগুলি হোম পেজে প্রদর্শিত হবে না৷';

  @override
  String get editorPicksNoneYet => 'কোন সম্পাদকের বাছাই এখনও';

  @override
  String get editorPicksGetStarted =>
      '\"তালিকা যোগ করুন\" বা \"নতুন তৈরি করুন\" দিয়ে শুরু করুন';

  @override
  String get editorPicksUntitled => 'শিরোনামহীন';

  @override
  String get editorPicksUnknown => 'অজানা';

  @override
  String editorPicksStoryCount(int count) {
    return '$count গল্প';
  }

  @override
  String get editorPicksDeactivate => 'নিষ্ক্রিয় করুন';

  @override
  String get editorPicksActivate => 'সক্রিয় করুন';

  @override
  String get editorPicksChangePriority => 'অগ্রাধিকার পরিবর্তন করুন';

  @override
  String get editorPicksEdit => 'সম্পাদনা করুন';

  @override
  String get editorPicksDeleteLabel => 'মুছে দিন';

  @override
  String get editorPicksPriorityHint => 'অগ্রাধিকার (উচ্চতর = শীর্ষ)';

  @override
  String get editorPicksCancel => 'বাতিল করুন';

  @override
  String get editorPicksSave => 'সংরক্ষণ করুন';

  @override
  String get editorPicksDeleteTitle => 'পিক মুছুন';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" মুছে ফেলা হবে। আপনি কি নিশ্চিত?';
  }

  @override
  String get editorPicksDeleteButton => 'মুছুন';

  @override
  String get editorPicksImportPublicLists => 'পাবলিক তালিকা আমদানি করুন';

  @override
  String get editorPicksNoPublicLists => 'কোনো পাবলিক পঠন তালিকা পাওয়া যায়নি';

  @override
  String get editorPicksUnnamed => 'নাম';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator গল্প';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" সম্পাদকের পছন্দে যোগ করা হয়েছে!';
  }

  @override
  String get editorPicksDefaultCurator => 'কোডেক্স সম্পাদক';

  @override
  String get editorPicksNewPickTitle => 'নতুন সম্পাদকের বাছাই';

  @override
  String get editorPicksTitleLabel => 'শিরোনাম';

  @override
  String get editorPicksTitleHint => 'বৃষ্টির দিনের জন্য...';

  @override
  String get editorPicksCuratorLabel => 'সম্পাদকের নাম';

  @override
  String get editorPicksCoverUrlLabel => 'কভার URL (ঐচ্ছিক)';

  @override
  String get editorPicksTagsLabel => 'ট্যাগ (কমা আলাদা)';

  @override
  String get editorPicksTagsHint => 'রোমান্টিক, অ্যাডভেঞ্চার';

  @override
  String get editorPicksCreateButton => 'তৈরি করুন';

  @override
  String get editorPicksCreatedSuccess => 'নতুন বাছাই তৈরি!';

  @override
  String get editorPicksEditTitle => 'পিক সম্পাদনা করুন';

  @override
  String get editorPicksCoverUrlShort => 'কভার URL';

  @override
  String get editorPicksTagsShortLabel => 'ট্যাগ (কমা)';

  @override
  String get editorPicksUpdateButton => 'আপডেট করুন';

  @override
  String get editorPicksSectionTitle => 'সম্পাদকের পছন্দ';

  @override
  String get storyDnaTitle => 'আপনার গল্প ডিএনএ';

  @override
  String get storyDnaSubtitle => 'আপনার পড়ার অভ্যাস';

  @override
  String get writerStories => 'গল্প';

  @override
  String get writerReads => 'পড়ে';

  @override
  String get writerFollowers => 'অনুসারী';

  @override
  String get searchInStories => 'গল্পে খুঁজুন...';

  @override
  String get collaboratorsTab => 'সহযোগীরা';

  @override
  String get quickActions => 'দ্রুত অ্যাকশন';

  @override
  String get previewAction => 'পূর্বরূপ';

  @override
  String get finishAction => 'শেষ করুন';

  @override
  String get continueAction => 'চালিয়ে যান';

  @override
  String get mapTab => 'মানচিত্র';

  @override
  String get relationsTab => 'সম্পর্ক';

  @override
  String get detailedAnalysis => 'বিস্তারিত বিশ্লেষণ';

  @override
  String get analyticsSubtitle =>
      'আপনার গল্প কর্মক্ষমতা এবং শ্রোতা আবিষ্কার করুন.';

  @override
  String get editMetadata => 'মেটাডেটা সম্পাদনা করুন';

  @override
  String get markAsCompleted => 'সমাপ্ত হিসাবে চিহ্নিত করুন';

  @override
  String get markAsOngoing => 'চলমান হিসাবে চিহ্নিত করুন';

  @override
  String get dangerZone => 'ডেঞ্জার জোন';

  @override
  String get deleteStoryPermanently => 'স্থায়ীভাবে গল্প মুছুন';

  @override
  String get globalRanking => 'গ্লোবাল র‍্যাঙ্কিং';

  @override
  String get newAudioChapterTitle => 'নতুন অডিও অধ্যায়';

  @override
  String get untitledStory => 'শিরোনামহীন';

  @override
  String get anAuthor => 'একজন লেখক';

  @override
  String get tapToContinue => 'চালিয়ে যেতে আলতো চাপুন';

  @override
  String get deleteDraft => 'খসড়া মুছুন';

  @override
  String get deleteDraftConfirm =>
      'আপনি কি এই খসড়াটি স্থায়ীভাবে মুছে দেওয়ার বিষয়ে নিশ্চিত?';

  @override
  String get deleteAction => 'মুছে দিন';

  @override
  String get analysisTab => 'বিশ্লেষণ';

  @override
  String get notEnoughChaptersForAnalysis =>
      'বিশ্লেষণের জন্য পর্যাপ্ত অধ্যায় নেই।';

  @override
  String get engagementScore => 'এনগেজমেন্ট স্কোর';

  @override
  String get readingConsistency => 'পড়া ধারাবাহিকতা';

  @override
  String get chapterTransitionRate => 'অধ্যায় স্থানান্তর হার (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'সদস্যতা পরিচালনা করুন';

  @override
  String get mySubscribers => 'আমার সাবস্ক্রাইবার';

  @override
  String get mySubscribersDesc => 'আপনার সদস্যদের দেখুন';

  @override
  String get appearance => 'চেহারা';

  @override
  String get mySubscriptionsTitle => 'আমার সদস্যতা';

  @override
  String get webVersionBeta => 'ওয়েব সংস্করণ (বিটা)';

  @override
  String get webServer => 'ওয়েব সার্ভার';

  @override
  String webServerRunning(String url) {
    return 'চলমান: $url';
  }

  @override
  String get webServerDesc => 'আপনার ডেস্কটপ ব্রাউজার থেকে আপনার গল্প লিখুন';

  @override
  String get addressCopied => 'ঠিকানা ক্লিপবোর্ডে অনুলিপি করা হয়েছে!';

  @override
  String get webVersionTitle => 'কোডেক্স ওয়েব সংস্করণ';

  @override
  String get betaLabel => 'বেটা';

  @override
  String get webVersionDesc =>
      'কোডেক্স ওয়েব সংস্করণ বর্তমানে বিটা এবং সক্রিয় উন্নয়ন অধীনে আছে. এই বৈশিষ্ট্যটি অ্যাপ ব্যবহার করে লেখকদের জন্য একচেটিয়াভাবে উপলব্ধ।';

  @override
  String get whyWebVersion => 'কেন ওয়েব সংস্করণ?';

  @override
  String get webFeature1 =>
      'একটি বড় স্ক্রিনে স্বাচ্ছন্দ্যে লিখুন - আপনার গল্পগুলি আরও দক্ষতার সাথে লিখতে আপনার ডেস্কটপের প্রশস্ত স্ক্রীন এবং সম্পূর্ণ কীবোর্ড ব্যবহার করুন।';

  @override
  String get webFeature2 =>
      'তাত্ক্ষণিক সিঙ্ক্রোনাইজেশন — আপনি আপনার ফোন বা ওয়েবে যা কিছু লেখেন তা অবিলম্বে অন্য প্ল্যাটফর্মে প্রদর্শিত হয়৷';

  @override
  String get webFeature3 =>
      'পেশাদার লেখার অভিজ্ঞতা - একটি বিস্তৃত সম্পাদক, উন্নত টুলবার এবং ডেস্কটপ-উপযুক্ত ইন্টারফেসের সাথে আপনার লেখক অভিজ্ঞতাকে পরবর্তী স্তরে নিয়ে যান।';

  @override
  String get connectionInfo => 'সংযোগ তথ্য';

  @override
  String get connectionDesc =>
      'আপনার কম্পিউটারের ব্রাউজারে উপরের ঠিকানাটি খুলুন। আপনার ফোন এবং কম্পিউটার একই Wi-Fi নেটওয়ার্কে থাকতে হবে।';

  @override
  String get betaWarning =>
      'কিছু বৈশিষ্ট্য বিটা চলাকালীন সীমিত হতে পারে, অথবা অপ্রত্যাশিত ত্রুটি ঘটতে পারে। এটি 13টি ভিন্ন ভাষা সমর্থন করে তবে অনুপস্থিত অনুবাদ থাকতে পারে। আপনার প্রতিক্রিয়া আমাদের জন্য খুব মূল্যবান.';

  @override
  String get okButton => 'ঠিক আছে';

  @override
  String get themeTitle => 'থিম';

  @override
  String get themeLight => 'আলো';

  @override
  String get themeDark => 'অন্ধকার';

  @override
  String get themeSystem => 'সিস্টেম';

  @override
  String get chooseTheme => 'থিম চয়ন করুন';

  @override
  String get followDeviceSetting => 'ডিভাইস সেটিং অনুসরণ করুন';

  @override
  String get brightTheme => 'উজ্জ্বল থিম';

  @override
  String get darkThemeDesc => 'গাঢ় থিম';

  @override
  String get wrappedTotalReadTime => 'মোট পড়ার সময়';

  @override
  String get wrappedReadHoursDesc => 'ঘণ্টার পর ঘণ্টা গল্পে ডুবে গেছে';

  @override
  String get wrappedWordMarathon => 'শব্দ ম্যারাথন';

  @override
  String get wrappedAuthorSoul => 'লেখক আত্মা';

  @override
  String get wrappedWordsWrittenDesc => 'লেখা শব্দ';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'শীর্ষ $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'কোডেক্স পাঠকদের মধ্যে';

  @override
  String wrappedStreakDays(int days) {
    return '$days দিন';
  }

  @override
  String get wrappedStreakDesc => 'পরপর লিখেছেন—আশ্চর্যজনক!';

  @override
  String get wrappedKeepExploring => 'অন্বেষণ রাখুন!';

  @override
  String get challengeYearlyBooksDesc => 'এই বছর কত গল্প পড়বেন?';

  @override
  String get challengeMonthlyGenres => 'জেনার এক্সপ্লোরার';

  @override
  String get challengeMonthlyGenresDesc => 'এই মাসে বিভিন্ন ঘরানার গল্প পড়ুন';

  @override
  String get challengeNewAuthorsDesc => 'এই বছর নতুন লেখক আবিষ্কার করুন';

  @override
  String get challengeReadingHours => 'ম্যারাথন পড়া';

  @override
  String get challengeReadingHoursDesc => 'এই বছর আপনি কত ঘন্টা পড়বেন?';

  @override
  String get challengeChaptersRead => 'অধ্যায় হান্টার';

  @override
  String get challengeChaptersReadDesc => 'এ বছর কয়টি অধ্যায় শেষ করবেন?';

  @override
  String get challengeTypeTitle1 => 'বার্ষিক পড়ার লক্ষ্য';

  @override
  String get challengeTypeTitle2 => 'জেনার এক্সপ্লোরার';

  @override
  String get challengeTypeTitle3 => 'নতুন লেখক আবিষ্কার';

  @override
  String get challengeTypeTitle4 => 'ম্যারাথন পড়া';

  @override
  String get challengeTypeTitle5 => 'অধ্যায় হান্টার';

  @override
  String get challengeTypeDesc1 => 'গল্প পড়ুন';

  @override
  String get challengeTypeDesc2 => 'বিভিন্ন জেনার আবিষ্কার করুন';

  @override
  String get challengeTypeDesc3 => 'নতুন লেখক আবিষ্কার করুন';

  @override
  String get challengeTypeDesc4 => 'ঘন্টা পড়া';

  @override
  String get challengeTypeDesc5 => 'অধ্যায় শেষ';

  @override
  String get bookClubNotStarted => 'এখনো শুরু হয়নি';

  @override
  String get bookClubDefaultName => 'বুক ক্লাব';

  @override
  String get bookClubWeek1 => 'সপ্তাহ 1';

  @override
  String get challengeDefault => 'চ্যালেঞ্জ';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'টাইপ করা হচ্ছে...';

  @override
  String get startChatConversation => 'কথোপকথন শুরু করতে প্রথম বার্তা পাঠান।';

  @override
  String get chatBubblePost => 'পোস্ট';

  @override
  String get chatBubblePostNotFound => 'পোস্ট পাওয়া যায়নি';

  @override
  String get chatBubbleAnonymous => 'বেনামী';

  @override
  String get chatBubbleStory => 'গল্প';

  @override
  String get chatBubbleRead => 'পড়ুন';

  @override
  String get errorLoadingContent => 'সামগ্রী লোড করার সময় ত্রুটি৷';

  @override
  String get newLikeTitle => 'নতুন লাইক!';

  @override
  String chapterWithNumber(int number) {
    return 'অধ্যায় $number';
  }

  @override
  String get nextChapter => 'পরবর্তী অধ্যায়';

  @override
  String get prevChapter => 'পূর্ববর্তী অধ্যায়';

  @override
  String get shareSelectedText => 'নির্বাচিত পাঠ্য শেয়ার করুন';

  @override
  String get selectTextFirst => 'প্রথমে পাঠ্য নির্বাচন করুন';

  @override
  String get shareAsDiscussionDescription =>
      'আলোচনায় একটি পোস্ট হিসাবে শেয়ার করুন';

  @override
  String get shareStoryToFriendDescription => 'একটি বার্তা হিসাবে গল্প পাঠান';

  @override
  String get selectTextToShare => 'ভাগ করার জন্য পাঠ্য নির্বাচন করুন';

  @override
  String get autoArrange => 'স্বয়ংক্রিয় ব্যবস্থা করুন';

  @override
  String get factionPowerInfluence => 'ক্ষমতা এবং প্রভাব মূল্য';

  @override
  String get factionPower => 'শক্তি';

  @override
  String get factionInfluence => 'প্রভাব';

  @override
  String get factionLeader => 'উপদলের নেতা';

  @override
  String get factionLeaderRole => 'নেতা';

  @override
  String get factionNoLeaderSelected => 'কোনো নেতা নির্বাচিত হয়নি';

  @override
  String get factionNoLeader => 'কোন নেতা নেই';

  @override
  String get factionNoMembers => 'এই দলে এখনো কোনো সদস্য নেই।';

  @override
  String factionPowerPercent(String value) {
    return 'দলগত শক্তি: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'প্রভাব: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'নেতা: $name';
  }

  @override
  String get factionPowerLabel => 'শক্তি';

  @override
  String get factionInfluenceLabel => 'প্রভাব';

  @override
  String get timelineDateLabel => 'তারিখ/সময়';

  @override
  String get mapLoadError => 'মানচিত্র লোড করা যায়নি (CORS / নেটওয়ার্ক)';

  @override
  String get mapCartographyPanel => 'কার্টোগ্রাফি প্যানেল';

  @override
  String get mapAllLocations => 'সমস্ত অবস্থান';

  @override
  String get mapNoLocationsFound => 'কোন অবস্থান খুঁজে পাওয়া যায়নি.';

  @override
  String get mapPinLocationType => 'অবস্থানের ধরন';

  @override
  String get mapPinDefault => 'স্ট্যান্ডার্ড পয়েন্ট';

  @override
  String get mapPinCastle => 'দুর্গ / দুর্গ';

  @override
  String get mapPinCity => 'শহর / বসতি';

  @override
  String get mapPinForest => 'বন/অঞ্চল';

  @override
  String get mapPinDungeon => 'অন্ধকূপ/সেলার';

  @override
  String get mapPinTemple => 'মন্দির/পবিত্র এলাকা';

  @override
  String get relationTreeView => 'পারিবারিক গাছ';

  @override
  String get relationNetworkView => 'সম্পর্ক নেটওয়ার্ক';

  @override
  String generationLevel(int level) {
    return 'প্রজন্ম $level';
  }

  @override
  String get spouse => 'পত্নী';

  @override
  String get siblings => 'ভাইবোন';

  @override
  String get descendants => 'বংশধর';

  @override
  String get ancestors => 'পূর্বপুরুষ';

  @override
  String get familyTreeTab => 'পারিবারিক গাছ';

  @override
  String get moreFamilyTrees => 'আরও';

  @override
  String get createFamilyTree => 'পারিবারিক গাছ তৈরি করুন';

  @override
  String get familyTreeName => 'পরিবারের নাম';

  @override
  String get familyTreeNameHint => 'যেমন ক্রাউলি পরিবার';

  @override
  String get addFamilyMember => 'সদস্য যোগ করুন';

  @override
  String get editFamilyMember => 'সদস্য সম্পাদনা করুন';

  @override
  String get memberName => 'নাম';

  @override
  String get memberNameHint => 'ব্যক্তির নাম লিখুন';

  @override
  String get relatedTo => 'এর সাথে সম্পর্কিত';

  @override
  String get relationLabelTitle => 'সম্পর্ক';

  @override
  String get relationLabelHint => 'যেমন ছেলে, মেয়ে, পত্নী, নাতি...';

  @override
  String get familyFounder => 'পরিবারের প্রতিষ্ঠাতা';

  @override
  String get noFamilyTreesYet => 'এখনো কোনো পারিবারিক গাছ তৈরি হয়নি।';

  @override
  String get noMembersYet =>
      'এই গাছে এখনো কোনো সদস্য নেই।\nপ্রতিষ্ঠাতা যোগ করে শুরু করুন।';

  @override
  String get deleteFamilyTree => 'ফ্যামিলি ট্রি মুছুন';

  @override
  String get deleteMember => 'সদস্য মুছুন';

  @override
  String get familyTreeDeleteConfirm =>
      'আপনি কি এই পারিবারিক গাছ এবং এর সমস্ত সদস্যদের মুছে ফেলার বিষয়ে নিশ্চিত?';

  @override
  String get memberDeleteConfirm =>
      'আপনি কি নিশ্চিত আপনি এই সদস্য মুছে ফেলতে চান?';

  @override
  String get familyTreeCreated => 'তৈরি হয়েছে পারিবারিক গাছ।';

  @override
  String get selectNone => 'কোনটিই নয় (মূল পূর্বপুরুষ)';

  @override
  String get founderLabel => 'প্রতিষ্ঠাতা';

  @override
  String get swipeUpDiscover => 'আবিষ্কার করতে উপরে সোয়াইপ করুন';

  @override
  String get postSaved => 'পোস্ট সংরক্ষিত!';

  @override
  String get postUnsaved => 'পোস্ট সংরক্ষিত থেকে সরানো হয়েছে.';

  @override
  String dailySwipesRemaining(int count) {
    return 'দৈনিক বামে সোয়াইপ: $count';
  }

  @override
  String get matchEveryone => 'সবাই';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'শেয়ার করা আগ্রহ: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'শেয়ার্ড ফিকশন স্বাদ ✍️';

  @override
  String get authorCompatibility => 'লেখক সামঞ্জস্য ✨';

  @override
  String get itsAMatch => 'এটা একটা ম্যাচ! 🎉';

  @override
  String get icebreakerPrompt =>
      'আইসব্রেকার: তাদের জিজ্ঞাসা করুন:\n\"লেখার সময় কোনটি আপনাকে সবচেয়ে বেশি অনুপ্রাণিত করে?\" ✍️';

  @override
  String get addBook => 'বই যোগ করুন';

  @override
  String get matchProfilePreviewReason => 'প্রোফাইল পূর্বরূপ ✨';

  @override
  String get profileDefaultName => 'নাম';

  @override
  String get genrePsychology => 'মনোবিজ্ঞান';

  @override
  String get genrePersonalGrowth => 'ব্যক্তিগত বৃদ্ধি';

  @override
  String get focusModeTitle => 'ফোকাস মোড (পোমোডোরো)';

  @override
  String get focusModeTooltip => 'ফোকাস মোড (পোমোডোরো)';

  @override
  String get focusModeDescription =>
      'আপনার পড়ার সময় সেট করুন এবং ফোকাস থাকুন। সময় শেষ হলে আপনি 25 XP উপার্জন করবেন!';

  @override
  String get focusModeComplete =>
      'আপনি সফলভাবে ফোকাস মোড সম্পন্ন করেছেন! আপনি 25 XP অর্জন করেছেন।';

  @override
  String get focusModeCongrats => 'অভিনন্দন!';

  @override
  String get focusModeClose => 'বন্ধ';

  @override
  String get focusModePause => 'বিরতি';

  @override
  String get focusModeResume => 'পুনরায় শুরু করুন';

  @override
  String get focusModeStop => 'থামো';

  @override
  String get focusModeTestLabel => '10 সেকেন্ড (পরীক্ষা মোড)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes মিনিট';
  }

  @override
  String get messagesTab => 'বার্তা';

  @override
  String get newDiscussion => 'নতুন আলোচনা';

  @override
  String get filters => 'ফিল্টার';

  @override
  String get allPosts => 'সমস্ত পোস্ট';

  @override
  String get popularTopics => 'জনপ্রিয় বিষয়';

  @override
  String get myPosts => 'আমার পোস্ট';

  @override
  String get communityFeed => 'কমিউনিটি ফিড';

  @override
  String get searchDiscussionsHint => 'আলোচনা অনুসন্ধান করুন...';

  @override
  String get popupAnnouncements => 'পপআপ ঘোষণা';

  @override
  String get popupAnnouncementsDesc =>
      'অ্যাপ এবং ওয়েব লঞ্চে ব্যবহারকারীদের কাছে প্রদর্শিত কাস্টম ঘোষণা পপআপ পরিচালনা করুন।';

  @override
  String get newPopupAnnouncement => 'নতুন পপআপ ঘোষণা';

  @override
  String get editPopupAnnouncement => 'ঘোষণা সম্পাদনা করুন';

  @override
  String get popupTitle => 'ঘোষণার শিরোনাম';

  @override
  String get popupMessage => 'ঘোষণা বার্তা';

  @override
  String get popupImageUrl => 'ব্যানার ছবির URL (ঐচ্ছিক)';

  @override
  String get popupButtonText => 'বোতাম পাঠ্য';

  @override
  String get popupActionUrl => 'অ্যাকশন লিঙ্ক (URL - ঐচ্ছিক)';

  @override
  String get popupActiveDays => 'প্রদর্শনের সময়কাল';

  @override
  String get popupPlatform => 'লক্ষ্য প্ল্যাটফর্ম';

  @override
  String get popupAllPlatforms => 'সমস্ত প্ল্যাটফর্ম';

  @override
  String get popupOnlyMobile => 'শুধুমাত্র মোবাইল';

  @override
  String get popupOnlyWeb => 'শুধুমাত্র ওয়েব';

  @override
  String get popupPublishNow => 'এখনই প্রকাশ করুন';

  @override
  String get popupAutoTranslateAll => 'সকল ভাষায় অনুবাদ করুন';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ সফলভাবে 13টি ভাষায় স্বয়ংক্রিয়ভাবে অনুবাদ করা হয়েছে! পর্যালোচনা করতে ট্যাব চেক করুন.';

  @override
  String get popupPreview => 'পূর্বরূপ';

  @override
  String get popupPreviewMode => 'পূর্বরূপ মোড (প্রশাসন পরীক্ষা)';

  @override
  String get popupStatistics => 'পরিসংখ্যান';

  @override
  String get popupViews => 'ভিউ';

  @override
  String get popupClicks => 'ক্লিক';

  @override
  String get popupCtr => 'ক্লিক-থ্রু রেট (CTR)';

  @override
  String get popupRemainingDays => 'অবশিষ্ট সময়কাল';

  @override
  String get popupUnlimited => 'সীমাহীন/অনির্দিষ্ট';

  @override
  String get popupResetStats => 'পরিসংখ্যান রিসেট করুন';

  @override
  String get popupDeleteConfirm =>
      'আপনি কি এই ঘোষণাটি মুছে ফেলার বিষয়ে নিশ্চিত?';

  @override
  String get popupResetStatsConfirm =>
      'আপনি কি পরিসংখ্যান কাউন্টার রিসেট করার বিষয়ে নিশ্চিত?';

  @override
  String get popupNoAnnouncements => 'কোনো পপআপ ঘোষণা এখনো যোগ করা হয়নি.';

  @override
  String get popupInspectNow => 'এখন পরিদর্শন করুন';

  @override
  String get subscriptionMobileOnlyNotice =>
      'লেখকের সদস্যতা নিতে এবং প্রিমিয়াম সামগ্রী অ্যাক্সেস করতে, অনুগ্রহ করে কোডেক্স মোবাইল অ্যাপটি ব্যবহার করুন।';

  @override
  String get subscriptionRequiredNotice =>
      'সদস্যতা আবেদন অনুমোদিত বা সক্রিয় নয়.';

  @override
  String get directMessages => 'সরাসরি বার্তা';

  @override
  String get selectChatToStart =>
      'চ্যাটিং শুরু করতে তালিকা থেকে একটি কথোপকথন নির্বাচন করুন৷';

  @override
  String get searchChats => 'চ্যাট বা ব্যবহারকারীদের অনুসন্ধান করুন...';

  @override
  String get typeYourMessage => 'একটি বার্তা টাইপ করুন...';

  @override
  String get onlineNow => 'অনলাইন';

  @override
  String get adminPortal => 'কোডেক্স অ্যাডমিন পোর্টাল';

  @override
  String get adminPortalSubtitle =>
      'সম্পূর্ণ সিস্টেম, বিষয়বস্তু, এবং ব্যবহারকারী ব্যবস্থাপনা কেন্দ্র';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'গল্প মুছুন';

  @override
  String get kullanicilarinCihazDilineGore =>
      'এটি ব্যবহারকারীদের ডিভাইসের ভাষা অনুযায়ী ইমোজি ফুলের বিজ্ঞপ্তি পাঠায়।';

  @override
  String get profilBasariylaTamamlandi => 'প্রোফাইল সফলভাবে সম্পন্ন হয়েছে!';

  @override
  String get yetkisizErisim => '⛔ অননুমোদিত অ্যাক্সেস';

  @override
  String get yeniHikayeBaslat => 'নতুন গল্প শুরু করুন';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'আপনার প্রোফাইলের শীর্ষে প্রদর্শিত হবে এমন বড় ছবি। প্রস্তাবিত: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ ব্যবহারকারী গণনা করার জন্য বিজ্ঞপ্তি পাঠানো হয়েছে!';

  @override
  String get buHikayeYetiskinIcerik =>
      'এই গল্পে প্রাপ্তবয়স্কদের বিষয়বস্তু রয়েছে।';

  @override
  String get gider => 'খরচ';

  @override
  String get dugumKaydedildi => 'নোড সংরক্ষিত হয়.';

  @override
  String get str1Bolum => '1 পর্ব';

  @override
  String get yeniBolumYaz => 'একটি নতুন অধ্যায় লিখুন';

  @override
  String get hikayeYayinlansinMi => 'গল্প প্রকাশ করবেন?';

  @override
  String get kanalBulunamadi => 'চ্যানেল পাওয়া যায়নি।';

  @override
  String get str7Gun1Hafta => '7 দিন (1 সপ্তাহ)';

  @override
  String get hataNexterror => 'ত্রুটি: next.error';

  @override
  String get paraKazanmaSatinAlma => 'অর্থ উপার্জন, ক্রয় এবং দায়িত্ব';

  @override
  String get istatistiklerSifirlandi => 'পরিসংখ্যান রিসেট করা হয়েছে.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'এখনো কোনো মন্তব্য নেই।\\nমন্তব্যে প্রথম হন!';

  @override
  String get ellerSerbestAkilliKaydirma => 'হ্যান্ডস-ফ্রি স্মার্ট স্ক্রোলিং';

  @override
  String get bolumBasligiYazin => 'একটি বিভাগের শিরোনাম লিখুন...';

  @override
  String get hikayeyiSil1 => 'গল্প মুছুন';

  @override
  String get bosBolumEkle => 'খালি বিভাগ যোগ করুন';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'আপনি আপনার নিজের গল্প উপহার পাঠাতে পারবেন না!';

  @override
  String get ortalamaOkumaSuresi => 'পড়ার গড় সময়';

  @override
  String get kapakFotografiGuncellendi => 'কভার ফটো আপডেট!';

  @override
  String get buHikayeIcinHediye =>
      'উপহার পাঠানোর বৈশিষ্ট্য এই গল্পের জন্য সক্রিয় নয়.';

  @override
  String get henuzTartismaBulunmuyor => 'এখনও কোন আলোচনা নেই.';

  @override
  String get girisYapmalisiniz => 'আপনি লগ ইন করতে হবে.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'উইজার্ড আপনার দু: সাহসিক কাজ প্রস্তুত করেছে!';

  @override
  String get magazaUrunIdSku => 'স্টোর প্রোডাক্ট আইডি (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'সমস্ত ব্যবহারকারীদের বিজ্ঞপ্তি পাঠান';

  @override
  String get bolumleriYonet => 'বিভাগ পরিচালনা করুন';

  @override
  String get girisYapmanizGerekiyor => 'আপনাকে লগ ইন করতে হবে';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'আপনি নোড যোগ করার সাথে সাথে রাস্তার মানচিত্র স্বয়ংক্রিয়ভাবে তৈরি হবে।';

  @override
  String get islemYapiliyor => 'লেনদেন চলছে...';

  @override
  String get ulkeDagilimi => '🌍 কান্ট্রি ডিস্ট্রিবিউশন';

  @override
  String get tarihformatdatedata => 'DATE: _formatDate(data[';

  @override
  String get metinKopyalandi => 'পাঠ্য অনুলিপি করা হয়েছে৷';

  @override
  String get secenekI1Orn => 'বিকল্প i + 1 (যেমন: বামে সরান)';

  @override
  String get profilFotografi => 'প্রোফাইল ছবি';

  @override
  String get sonGuncellenen => 'সর্বশেষ আপডেট';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'অডিও ফাইল সফলভাবে আপলোড করা হয়েছে.';

  @override
  String get buyut => 'বড় করা';

  @override
  String get hikayeBasariylaSilindi => 'গল্প সফলভাবে মুছে ফেলা হয়েছে.';

  @override
  String get henuzKullaniciDilVerisi => 'এখনও কোন ব্যবহারকারী ভাষা তথ্য নেই.';

  @override
  String get codexYoneticiKonsolu => 'কোডেক্স অ্যাডমিন কনসোল';

  @override
  String get str30Gun1Ay => '30 দিন (1 মাস)';

  @override
  String get sesEsleme => 'ভয়েস ম্যাচিং';

  @override
  String get pleaseSelectAChannel => 'একটি চ্যানেল ইমেজ নির্বাচন করুন';

  @override
  String get coinMiktari => 'কয়েন পরিমাণ';

  @override
  String get siralamayiGuncelle => 'র্যাঙ্কিং আপডেট করুন';

  @override
  String get str2026CodexTumHaklari => '© 2026 কোডেক্স। সর্বস্বত্ব সংরক্ষিত';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'আপনার ভোট সফলভাবে নিবন্ধিত হয়েছে! গল্পের ভাগ্য নির্ধারণ করা হচ্ছে।';

  @override
  String get gelir => 'আয়';

  @override
  String get birMesajYazinGondermek =>
      'একটি বার্তা টাইপ করুন... (পাঠাতে এন্টার করুন, নতুন লাইনের জন্য Shift+Enter)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'আপনার অ্যাকাউন্টের নিরাপত্তা এবং ব্যবহারকারীর পছন্দগুলি পরিচালনা করুন।';

  @override
  String get profilFotografiGuncellendi => 'প্রোফাইল ফটো আপডেট করা হয়েছে!';

  @override
  String get profiliGor => 'প্রোফাইল দেখুন';

  @override
  String get gelismisOzellikler => 'উন্নত বৈশিষ্ট্য';

  @override
  String get sekmeBulunamadi => 'ট্যাব পাওয়া যায়নি';

  @override
  String get appleGirisHatasiE => 'অ্যাপল লগইন ত্রুটি: e';

  @override
  String get profiliGoruntule => 'প্রোফাইল দেখুন';

  @override
  String get detayIcinTikla => 'বিস্তারিত জানতে ক্লিক করুন';

  @override
  String get yapayZekaOzellikleriniTum =>
      'সমস্ত ব্যবহারকারীর জন্য AI বৈশিষ্ট্যগুলি চালু/বন্ধ করুন।';

  @override
  String get str1BuradanBasla => '1. এখানে শুরু করুন';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'আপনি কি নিশ্চিত যে আপনি আপনার অ্যাকাউন্ট থেকে লগ আউট করতে চান?';

  @override
  String get ornekAlintiEkle => '🎲 নমুনা উদ্ধৃতি যোগ করুন';

  @override
  String get str3Gun => '3 দিন';

  @override
  String get hikayeDallanmaHaritasi => 'গল্প শাখা মানচিত্র';

  @override
  String get enCokOkunan10 => 'শীর্ষ 10 সর্বাধিক পঠিত গল্প';

  @override
  String get yazarVeyaKullaniciAra =>
      'লেখক বা ব্যবহারকারীর জন্য অনুসন্ধান করুন...';

  @override
  String get buyuMaceraOkulVe =>
      'ম্যাজিক, অ্যাডভেঞ্চার, স্কুল এবং নিমজ্জিত মহাবিশ্ব';

  @override
  String get ornCodex32Buyuk => 'যেমন: কোডেক্স ৩.২ মেজর আপডেট!';

  @override
  String get yeniBolumOlusturVe => 'নতুন পার্টিশন তৈরি করুন এবং মাউন্ট করুন';

  @override
  String get otomatikTaslakOlusturur => 'স্বয়ংক্রিয়ভাবে খসড়া তৈরি করে';

  @override
  String get yorumunuzuYazin => 'আপনার মন্তব্য লিখুন...';

  @override
  String get lutfenBirHikayeSecin => 'একটি গল্প চয়ন করুন.';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'অর্থপ্রদানের গল্প হিসাবে প্রকাশ করুন';

  @override
  String get degistir => 'পরিবর্তন';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ [নির্বাচিত ভাষা] ভাষায় ব্যবহারকারী গণনা করার জন্য বিজ্ঞপ্তি পাঠানো হয়েছে!';

  @override
  String get oynatilacakDosyaBulunamadi => 'খেলার জন্য কোনো ফাইল পাওয়া যায়নি';

  @override
  String get yoneticiPaneliniAc => 'অ্যাডমিন প্যানেল খুলুন';

  @override
  String get siralama => 'ব্যবস্থা';

  @override
  String get henuzMesajinizYok => 'আপনার কাছে এখনো কোনো বার্তা নেই';

  @override
  String get str10801620Onerilir => '1080×1620 প্রস্তাবিত';

  @override
  String get okumaHizi => 'পড়ার গতি';

  @override
  String get lutfenEnAzBir =>
      'অন্তত একটি ভাষায় শিরোনাম এবং ঘোষণা পাঠ্য পূরণ করুন.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'রেফারেল লিঙ্ক (ইউআরএল - সব ভাষার জন্য সাধারণ)';

  @override
  String get str14Gun2Hafta => '14 দিন (2 সপ্তাহ)';

  @override
  String get str10Bolum => '10টি পর্ব';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'এখনও কোন লিঙ্গ তথ্য নেই.';

  @override
  String get platformKurallariKullanimKosullari =>
      'প্ল্যাটফর্মের নিয়ম, ব্যবহারের শর্তাবলী এবং গোপনীয়তা নীতি।';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'বৃত্তাকার অবতার যা আপনার গল্প এবং মন্তব্যে প্রদর্শিত হবে।';

  @override
  String get sehirDagilimi => '🏙️ সিটি ডিস্ট্রিবিউশন';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'সমস্ত ব্যবহারকারীদের বিজ্ঞপ্তি পাঠায়.';

  @override
  String get tumHayaletVerileriSiler =>
      'সমস্ত ভূত ডেটা মুছে দেয় এবং কাউন্টারগুলিকে বাস্তব ডেটাতে সিঙ্ক করে।';

  @override
  String get altin => 'সোনা';

  @override
  String get enCokBegenilen => 'সবচেয়ে পছন্দ হয়েছে';

  @override
  String get magazaUrunId => 'পণ্য আইডি স্টোর করুন';

  @override
  String get enFazla2Secenek => 'সর্বাধিক 2 বিকল্প';

  @override
  String get kisaBirAltNot =>
      'আপনি একটি সংক্ষিপ্ত পাদটীকা বা প্রসঙ্গ যোগ করতে পারেন।';

  @override
  String get kapakResmiSec => 'কভার ইমেজ নির্বাচন করুন';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'ব্যবহারকারীদের দেখানোর জন্য ঘোষণার পাঠ্য...';

  @override
  String get buBolumuSilmekIstediginize =>
      'আপনি কি এই বিভাগটি মুছে ফেলার বিষয়ে নিশ্চিত? এই ক্রিয়াটি পূর্বাবস্থায় ফেরানো যাবে না৷';

  @override
  String get nasilYapilir => 'কিভাবে?';

  @override
  String get dileOzelBildirim => 'ভাষা নির্দিষ্ট বিজ্ঞপ্তি';

  @override
  String get fotografYuklenemediE => 'ফটো লোড করতে ব্যর্থ হয়েছে: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'নতুন বিভাগ তৈরি এবং লিঙ্ক করা হয়েছে: স্থানধারক শিরোনাম';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'চ্যানেলে এখনো কোনো বার্তা পাঠানো হয়নি।';

  @override
  String get ozelBirArkaPlan =>
      'একটি কাস্টম ব্যাকগ্রাউন্ড ফটো আপলোড করুন বা কালার গ্রেডিয়েন্ট কাস্টমাইজ করুন।';

  @override
  String get yeniDuyuru => 'নতুন ঘোষণা';

  @override
  String get str90Gun3Ay => '90 দিন (3 মাস)';

  @override
  String get duyuruSilindi => 'ঘোষণাটি মুছে ফেলা হয়েছে।';

  @override
  String get hataSnapshoterror => 'ত্রুটি: snapshot.error';

  @override
  String get yorumGonderilemedi => 'মন্তব্য পাঠানো যায়নি.';

  @override
  String get duyuruyuSil => 'ঘোষণা মুছুন';

  @override
  String get buHikayeyeIlkYorumu => 'এই গল্পে প্রথম মন্তব্য করুন!';

  @override
  String get ilkBolumuYaz => 'প্রথম অধ্যায় লিখুন';

  @override
  String get gelismisDuzenleyici => 'অ্যাডভান্সড এডিটর';

  @override
  String get bildirimIcerigi => 'বিজ্ঞপ্তি বিষয়বস্তু';

  @override
  String get bolumBasligi => 'বিভাগের শিরোনাম...';

  @override
  String get buHikayeninTelifHaklari => 'এই গল্পের কপিরাইট আমার।';

  @override
  String get coinMiktari1 => 'মুদ্রার পরিমাণ';

  @override
  String get sesEslemeleriKaydedildi => 'ভয়েস ম্যাচ রেকর্ড!';

  @override
  String get str3YazarNotuAciklama => '3. লেখকের নোট / বর্ণনা (ঐচ্ছিক)';

  @override
  String get kirpBaslangic => 'ট্রিম স্টার্ট';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'আপনার কাজ থেকে অর্থ উপার্জন করুন, আপনার লেখকের অবস্থা বাড়ান এবং ইভেন্টগুলিতে অংশগ্রহণ করুন।';

  @override
  String get enCokOkunan => 'সর্বাধিক পঠিত';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ বহুভাষিক পপ-আপ ঘোষণা সফলভাবে প্রকাশিত হয়েছে!';

  @override
  String get sesliOkumaTts => 'জোরে পড়ুন (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (মুদ্রা সিম)';

  @override
  String get onizleTest => 'পূর্বরূপ (পরীক্ষা)';

  @override
  String get ceviriHatasiE => 'অনুবাদ ত্রুটি: e';

  @override
  String get hataE => 'ত্রুটি: ই';

  @override
  String get sesDosyasiSecilirkenHata =>
      'অডিও ফাইল নির্বাচন করার সময় ত্রুটি: e';

  @override
  String get konumAlinamadiE => 'অবস্থান পেতে ব্যর্থ: e';

  @override
  String get kayitSirasiVerileriniOnarir => 'মেরামত ক্রম তথ্য সংরক্ষণ.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ সফলভাবে সমস্ত ব্যবহারকারীদের কাছে বিতরণ করা হয়েছে।';

  @override
  String get anaSayfayaDon => 'হোম পেজে ফিরে যান';

  @override
  String get yeniSohbetBaslat => 'নতুন চ্যাট শুরু করুন';

  @override
  String get satis => 'বিক্রয়';

  @override
  String get vazgec => 'বাতিল করুন';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'একটি খোঁচা বাক্য বা উদ্ধৃতি লিখুন যা পাঠকদের মনোযোগ আকর্ষণ করবে।';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'বিজ্ঞাপন-মুক্ত অভিজ্ঞতা, একচেটিয়া পর্ব এবং আরও অনেক কিছুর জন্য আপগ্রেড করুন।';

  @override
  String get koleksiyonAdi => 'সংগ্রহের নাম...';

  @override
  String get yeniYorum => 'নতুন মন্তব্য';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'আপনার গল্প পাঠকদের কাছে দৃশ্যমান হবে। আপনি কি চালিয়ে যেতে চান?';

  @override
  String get kucult => 'হ্রাস করা';

  @override
  String get sistemOnarildiResult => '✅ সিস্টেম মেরামত: ফলাফল[';

  @override
  String get topluSistemMesaji => 'বাল্ক সিস্টেম বার্তা';

  @override
  String get str365Gun1Yil => '365 দিন (1 বছর)';

  @override
  String get burasiHenuzBaglanmadi => 'এই জায়গাটি এখনও সংযুক্ত নয়!';

  @override
  String get dileOzelTopluBildirim => 'ভাষা-নির্দিষ্ট বাল্ক বিজ্ঞপ্তি';

  @override
  String get mesajIcerigi => 'বার্তা বিষয়বস্তু';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'পর্বগুলি আপনি মাস্টার ভয়েস অভিনেতাদের কাছ থেকে শুনতে পারেন';

  @override
  String get ayarlarYakindaEklenecek => 'সেটিংস শীঘ্রই যোগ করা হবে';

  @override
  String get simdiYukselt => 'এখন আপগ্রেড করুন';

  @override
  String get yorumBegenisi => 'লাইক কমেন্ট করুন';

  @override
  String get oynatmaHatasiE => 'প্লেব্যাক ত্রুটি: e';

  @override
  String get gorselAfisUrlIstege => 'ছবি / ব্যানার URL (ঐচ্ছিক - সাধারণ)';

  @override
  String get hemenBaslayalim => 'এখন শুরু করা যাক!';

  @override
  String get gecersizGorselUrl => '⚠️ অবৈধ ছবির URL';

  @override
  String get ileri => 'ফরোয়ার্ড';

  @override
  String get gumus => 'সিলভার';

  @override
  String get yazarlar => 'লেখক';

  @override
  String get siteyeDon => 'সাইটে ফিরে যান';

  @override
  String get destekYaniti => 'সমর্থন প্রতিক্রিয়া';

  @override
  String get kesifAkisindaAlintiPaylasin => 'আবিষ্কার ফিডে উদ্ধৃতি শেয়ার করুন';

  @override
  String get str1HikayeBaglantisiIstege => '1. গল্পের লিঙ্ক (ঐচ্ছিক)';

  @override
  String get usernameStreakGunSeri =>
      '@ব্যবহারকারীর নাম • 🔥 স্ট্রিক ডে সিরিয়াল • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'স্বয়ংক্রিয়ভাবে মাসিক পুনর্নবীকরণ';

  @override
  String get ornIncele => 'যেমন: পর্যালোচনা';

  @override
  String get yetiskinIcerik18 => 'প্রাপ্তবয়স্কদের সামগ্রী (18+)';

  @override
  String get yorumunuzGonderildi => 'আপনার মন্তব্য পাঠানো হয়েছে!';

  @override
  String get baskaBirHikayedenIlham => 'অন্য গল্প দ্বারা অনুপ্রাণিত';

  @override
  String get baslikVeIcerikBos => 'শিরোনাম এবং বিষয়বস্তু খালি হতে পারে না!';

  @override
  String get lutfenOnceBirDilde =>
      'অনুগ্রহ করে প্রথমে একটি ভাষায় শিরোনাম এবং বার্তা লিখুন, তারপর স্বয়ংক্রিয় অনুবাদ করুন।';

  @override
  String get herkeseGonder => 'সবাইকে পাঠান';

  @override
  String get kapakFotografi => 'কভার ফটো';

  @override
  String get cikar => 'আগ্রহ';

  @override
  String get henuzYasVerisiBulunmuyor => 'এখনও বয়সের কোনো তথ্য নেই।';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'শিরোনাম (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'অনুগ্রহ করে একটি উদ্ধৃতি বা টিজার পাঠ্য লিখুন৷';

  @override
  String get mesajiniz => 'তোমার বার্তা...';

  @override
  String get hataOlustuE => 'ত্রুটি ঘটেছে: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 বিজ্ঞপ্তি পাঠানো হচ্ছে...';

  @override
  String get yalnizcaCodex => 'শুধুমাত্র কোডেক্স';

  @override
  String get toplulugunEnCokOkudugu =>
      'সম্প্রদায় সবচেয়ে বেশি যে গল্পগুলি পড়ে এবং কথা বলে';

  @override
  String get ortakliktanCikar => 'অংশীদারিত্ব থেকে প্রস্থান করুন';

  @override
  String get bolumKaydedildi => 'পর্ব রেকর্ড করা হয়েছে';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'সিস্টেম অ্যাডমিনিস্ট্রেশন, মডারেশন, ফিনান্স এবং শোকেস টুল অ্যাক্সেস করুন।';

  @override
  String get alintilandi => 'উদ্ধৃত';

  @override
  String get dahaFazlaGor => 'আরও দেখুন';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'উইজার্ড দিয়ে শুরু করুন (ইন্ট্রো + 2 শেষ)';

  @override
  String get str1Gun => '1 দিন';

  @override
  String get gorselGonder => 'ছবি পাঠান';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'কোনো মুলতুবি সাবস্ক্রিপশন আবেদন নেই.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ অডিও গল্প এবং আখ্যান';

  @override
  String get bolumSilindi => 'বিভাগ মুছে ফেলা হয়েছে';

  @override
  String get ornHarikaHaber => 'যেমন: দারুণ খবর! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'আপনার গল্প বিস্তারিত এবং বিশ্বের সাথে শেয়ার করুন';

  @override
  String get hikayeleriniKesfetYazVe =>
      'আবিষ্কার করুন, লিখুন এবং আপনার গল্প শেয়ার করুন.';

  @override
  String get hikayeyiGoruntule => 'গল্প দেখুন';

  @override
  String get bildirimBasligi => 'বিজ্ঞপ্তির শিরোনাম';

  @override
  String get ornYeniBolumYayinlandi =>
      'যেমন: নতুন পর্ব প্রকাশিত হয়েছে, এখনই পড়ুন! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'সম্প্রদায়ের নতুন উজ্জ্বল লেখক';

  @override
  String get silinecek => 'মুছে ফেলা হবে';

  @override
  String get buPaneleErismekIcin =>
      'এই প্যানেল অ্যাক্সেস করতে আপনাকে অবশ্যই লগ ইন করতে হবে।';

  @override
  String get str2AlintiTeaserMetni => '2. উদ্ধৃতি এবং টিজার পাঠ্য';

  @override
  String get henuzAktifOkurVerisi => 'এখনও কোন সক্রিয় পাঠক ডেটা নেই৷';

  @override
  String get tirnakIcineAl => '❝ উদ্ধৃতি দিয়ে এটি আবদ্ধ করুন';

  @override
  String get ornBolum4 => 'যেমন: অধ্যায় 4';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ বহুভাষিক ঘোষণা আপডেট করা হয়েছে!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ কাউন্ট ব্যবহারকারী আপডেট, অনুপস্থিত প্রোফাইল মেরামত!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'উচ্চ স্কোর সহ লুকানো মুক্তো আবিষ্কারের অপেক্ষায়';

  @override
  String get fiyat => 'মূল্য (\\)';

  @override
  String get kirpBitisSil => 'ট্রিম শেষ (মুছুন)';

  @override
  String get kapsamliSistemOnarimi => 'ব্যাপক সিস্টেম মেরামত';

  @override
  String get romanVeyaOykuKurgusu => 'একটি উপন্যাস বা ছোট গল্প তৈরি করুন';

  @override
  String get str4GorselDegradeTasarimi =>
      '4. ভিজ্যুয়াল এবং গ্রেডিয়েন্ট ডিজাইন';

  @override
  String get henuzBolumEklenmemis => 'এখনো কোন অধ্যায় যোগ করা হয়নি.';

  @override
  String get lutfenBirAlintiVeya1 => 'একটি উদ্ধৃতি বা ব্লার্ব লিখুন.';

  @override
  String get teaserPaylas => 'টিজার শেয়ার করুন';

  @override
  String get monetizationAndResponsibilities =>
      'অর্থ উপার্জন, ক্রয় এবং দায়িত্ব';

  @override
  String get voiceMappingsSaved => 'ভয়েস ম্যাচ রেকর্ড!';

  @override
  String get storyLinkOptional => '1. গল্পের লিঙ্ক (ঐচ্ছিক)';

  @override
  String get quoteTeaserTextTitle => '2. উদ্ধৃতি এবং টিজার পাঠ্য';

  @override
  String get writeCatchySentenceOrQuote =>
      'একটি খোঁচা বাক্য বা উদ্ধৃতি লিখুন যা পাঠকদের মনোযোগ আকর্ষণ করবে।';

  @override
  String get authorNoteOptional => '3. লেখকের নোট / বর্ণনা (ঐচ্ছিক)';

  @override
  String get addShortNoteOrContext =>
      'আপনি একটি সংক্ষিপ্ত পাদটীকা বা প্রসঙ্গ যোগ করতে পারেন।';

  @override
  String get imageAndGradientDesign => '4. ভিজ্যুয়াল এবং গ্রেডিয়েন্ট ডিজাইন';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'একটি কাস্টম ব্যাকগ্রাউন্ড ফটো আপলোড করুন বা কালার গ্রেডিয়েন্ট কাস্টমাইজ করুন।';

  @override
  String get copyrightBelongsToMe => 'এই গল্পের কপিরাইট আমার।';

  @override
  String get matureContent18 => 'প্রাপ্তবয়স্কদের সামগ্রী (18+)';

  @override
  String get storyContainsMatureContent =>
      'এই গল্পে প্রাপ্তবয়স্কদের বিষয়বস্তু রয়েছে।';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'এক্সক্লুসিভ সিরিজ যা আপনি শুধুমাত্র কোডেক্সে পড়তে পারবেন';

  @override
  String get mostReadAndDiscussedStories =>
      'সম্প্রদায় সবচেয়ে বেশি যে গল্পগুলি পড়ে এবং কথা বলে';

  @override
  String get top10ReadStories => 'শীর্ষ 10 সর্বাধিক পঠিত গল্প';

  @override
  String get audioStoriesAndNarrations => '🎙️ অডিও গল্প এবং আখ্যান';

  @override
  String get episodesNarratedByMasters =>
      'পর্বগুলি আপনি মাস্টার ভয়েস অভিনেতাদের কাছ থেকে শুনতে পারেন';

  @override
  String get magicAdventureSchoolUniverses =>
      'ম্যাজিক, অ্যাডভেঞ্চার, স্কুল এবং নিমজ্জিত মহাবিশ্ব';

  @override
  String get newShiningAuthorsOfCommunity => 'সম্প্রদায়ের নতুন উজ্জ্বল লেখক';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'উচ্চ স্কোর সহ লুকানো মুক্তো আবিষ্কারের অপেক্ষায়';

  @override
  String get manageAccountSecurityPreferences =>
      'আপনার অ্যাকাউন্টের নিরাপত্তা এবং ব্যবহারকারীর পছন্দগুলি পরিচালনা করুন।';

  @override
  String get earnFromWorksAndJoinEvents =>
      'আপনার কাজ থেকে অর্থ উপার্জন করুন, আপনার লেখকের অবস্থা বাড়ান এবং ইভেন্টগুলিতে অংশগ্রহণ করুন।';

  @override
  String get platformRulesTermsPrivacy =>
      'প্ল্যাটফর্মের নিয়ম, ব্যবহারের শর্তাবলী এবং গোপনীয়তা নীতি।';

  @override
  String get accessAdminToolsAndFinance =>
      'সিস্টেম অ্যাডমিনিস্ট্রেশন, মডারেশন, ফিনান্স এবং শোকেস টুল অ্যাক্সেস করুন।';

  @override
  String get startNewStory => 'নতুন গল্প শুরু করুন';

  @override
  String get createNovelOrStoryPlot => 'একটি উপন্যাস বা ছোট গল্প তৈরি করুন';

  @override
  String get shareQuoteInExploreFeed => 'আবিষ্কার ফিডে উদ্ধৃতি শেয়ার করুন';

  @override
  String get supportReply => 'সমর্থন প্রতিক্রিয়া';

  @override
  String get invalidImageUrlWarning => '⚠️ অবৈধ ছবির URL';

  @override
  String get incomeHeader => 'আয়';

  @override
  String get expenseHeader => 'যায়';

  @override
  String get salesHeader => 'বিক্রয়';

  @override
  String get bulkSystemMessage => 'বাল্ক সিস্টেম বার্তা';

  @override
  String get sendsNotificationToAllUsers =>
      'সমস্ত ব্যবহারকারীদের বিজ্ঞপ্তি পাঠায়.';

  @override
  String get languageSpecificBulkNotification =>
      'ভাষা-নির্দিষ্ট বাল্ক বিজ্ঞপ্তি';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'এটি ব্যবহারকারীদের ডিভাইসের ভাষা অনুযায়ী ইমোজি ফুলের বিজ্ঞপ্তি পাঠায়।';

  @override
  String get updateRankings => 'র্যাঙ্কিং আপডেট করুন';

  @override
  String get repairsRecordOrderData => 'মেরামত ক্রম তথ্য সংরক্ষণ.';

  @override
  String get comprehensiveSystemRepair => 'ব্যাপক সিস্টেম মেরামত';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'সমস্ত ভূত ডেটা মুছে দেয় এবং কাউন্টারগুলিকে বাস্তব ডেটাতে সিঙ্ক করে।';

  @override
  String get coverPhotoLabel => 'কভার ফটো';

  @override
  String get coverPhotoDesc =>
      'আপনার প্রোফাইলের শীর্ষে প্রদর্শিত হবে এমন বড় ছবি। প্রস্তাবিত: 1500x500px';

  @override
  String get profilePhotoLabel => 'প্রোফাইল ছবি';

  @override
  String get profilePhotoDesc =>
      'বৃত্তাকার অবতার যা আপনার গল্প এবং মন্তব্যে প্রদর্শিত হবে।';

  @override
  String get silverTier => 'রূপা';

  @override
  String get goldTier => 'সোনা';

  @override
  String get payAction => 'পে';

  @override
  String get deleteStoryPermanentlyDesc =>
      'এই ক্রিয়াটি পূর্বাবস্থায় ফেরানো যাবে না৷ আপনার গল্প, এর অধ্যায় এবং চরিত্রগুলি সম্পূর্ণরূপে মুছে ফেলা হয়েছে।';

  @override
  String get sendAction => 'পাঠান';

  @override
  String get quotedLabel => 'উদ্ধৃত';

  @override
  String get likesLabel => 'পছন্দ';

  @override
  String get commentLikesLabel => 'লাইক কমেন্ট করুন';

  @override
  String get newReplyLabel => 'নতুন উত্তর';

  @override
  String get chaptersHeader => 'বিভাগ';

  @override
  String get appearanceHeader => 'দেখুন';

  @override
  String get libraryNav => 'লাইব্রেরি';

  @override
  String get evetOkumaEkraninda => 'হ্যাঁ! পড়ার পর্দায়';

  @override
  String get epikDunyalar => 'এপিক ওয়ার্ল্ডস';

  @override
  String get kaldiginYerdenDevamEt =>
      'আপনি যেখানে ছেড়েছিলেন সেখানে চালিয়ে যান';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'সময় ছিল একটি মায়া; সেই মায়ায় হারিয়ে গিয়েছিলাম আমরা দুজন প্রাণ।';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'মূল্য নির্ধারণের সেটিংস সম্পাদনা করতে, আপনাকে প্রথমে লেখক পোর্টাল থেকে একটি অর্থপ্রদানের মূল কাজ প্রকাশ করতে হবে।';

  @override
  String get danAlmakGerekebilirVeya =>
      'আপনাকে এটি বা কেবল মেইনস্ক্রিন থেকে পেতে হতে পারে';

  @override
  String get sifremiUnuttum => 'আমার পাসওয়ার্ড ভুলে গেছেন?';

  @override
  String get kalbimeDanisirim => 'আমি আমার হৃদয়ের সাথে পরামর্শ করি';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'স্টোরি ওয়ার্ল্ড একটি বিশেষ বিভাগ যা আপনাকে একটি গল্পের মহাবিশ্বের বিস্তারিত জানাতে দেয়। এটিতে তিনটি ট্যাব রয়েছে:\\n\\n• চরিত্রগুলি: গল্পের চরিত্রগুলির প্রোফাইল, বৈশিষ্ট্য এবং সম্পর্ক৷\\n• বিশ্ব এবং অভিধান: গল্পের জন্য নির্দিষ্ট শর্তাবলী, স্থান এবং ধারণা৷\\n• টাইমলাইন: গল্পের ঘটনাগুলির কালানুক্রমিক ক্রম৷\\n\\nগল্পের বিবরণ পৃষ্ঠায়৷';

  @override
  String get tartismaCodex => 'আলোচনা - কোডেক্স';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount অধ্যায়';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'লেখক ব্যাজ ত্রুটি: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'পারফরম্যান্স মেট্রিক্স';

  @override
  String get hikayeDiliniSecin => 'গল্পের ভাষা বেছে নিন';

  @override
  String get maceraVeKesif => 'অ্যাডভেঞ্চার এবং অন্বেষণ';

  @override
  String get baglanmadi => 'সংযুক্ত নয়!';

  @override
  String get islemIptalEdildi => 'লেনদেন বাতিল করা হয়েছে.';

  @override
  String get googlePlayStoreGuvenli => 'গুগল প্লে স্টোর নিরাপদ পেমেন্ট';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs নিবন্ধিত ব্যবহারকারী';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'শেষ সময় অবশ্যই শুরুর আগে হতে হবে!';

  @override
  String get kuslar => 'পাখি';

  @override
  String get ispanya => 'স্পেন';

  @override
  String get ctrOrani => 'CTR হার';

  @override
  String get premium => 'প্রিমিয়াম\\';

  @override
  String get hizliGecildi => 'এটা দ্রুত ছিল';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return '$coinCost কয়েন দিয়ে আনলক করুন';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'যোগ করা হয়েছে: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'পটভূমি বার্তা হ্যান্ডলার ত্রুটি: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'বাল্ক ক্রয় ছাড় (পুরো বই)';

  @override
  String get aytugCan => 'আয়তুগ ক্যান';

  @override
  String get empatiVeSefkat => 'সহানুভূতি এবং সহানুভূতি';

  @override
  String get yetersizBakiyeVeyaBir => 'অপর্যাপ্ত তহবিল বা একটি ত্রুটি ঘটেছে.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'এই বিভাগটি শুধুমাত্র আপনার গ্রাহকদের জন্য তৈরি করুন।';

  @override
  String get codexCoinPackage => 'কোডেক্স কয়েন প্যাকেজ';

  @override
  String get muzikZatenCaliyor => 'গান ইতিমধ্যে বাজছে.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper ডিবাগ: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'বিক্রয় রিপোর্ট';

  @override
  String get subscriptionpricecoins => 'subscriptionPriceCoins';

  @override
  String get goToProfileSettings =>
      'তুর্কি, ইংরেজি এবং অন্যান্য সমর্থিত ভাষার মধ্যে স্যুইচ করতে প্রোফাইল > সেটিংস > ভাষাতে যান।';

  @override
  String get hakkimizda => 'আমাদের সম্পর্কে';

  @override
  String get kategori => 'শ্রেণী';

  @override
  String get guvendigimInsanlaraSorarim =>
      'আমি যাদের বিশ্বাস করি তাদের জিজ্ঞাসা করি';

  @override
  String get kalpCarpintisi => 'হৃদস্পন্দন';

  @override
  String get sistemTemaAyarlari => 'সিস্টেম এবং থিম সেটিংস';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x গতি';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee কয়েন';
  }

  @override
  String get butonuylaErisebilirsiniz =>
      'আপনি বোতাম দিয়ে এটি অ্যাক্সেস করতে পারেন।';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'আপনি যদি আপনার ইনবক্সে ইমেলটি দেখতে না পান তবে অনুগ্রহ করে আপনার **স্প্যাম** ফোল্ডারটি পরীক্ষা করুন৷';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.দিন আগে';
  }

  @override
  String get savastaHangiSilahiSecersin => 'যুদ্ধে আপনি কোন অস্ত্র বেছে নেবেন?';

  @override
  String get insanSesiniOnPlana => 'মানুষের কণ্ঠকে সামনে নিয়ে আসে';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'আপনার প্রথম গল্প তৈরি করতে';

  @override
  String get aylikAbonelik => 'মাসিক সাবস্ক্রিপশন';

  @override
  String get gonderiniYenidenPaylasti => '] আপনার পোস্ট পুনরায় ভাগ.';

  @override
  String get elaraYilmaz => 'ইলারা ইলমাজ';

  @override
  String populerAkisHatasiE(Object e) {
    return 'জনপ্রিয় স্ট্রীম ত্রুটি: $e';
  }

  @override
  String get istatistiklerPerformans => 'পরিসংখ্যান এবং কর্মক্ষমতা';

  @override
  String get butonunuKullanin => 'বোতামটি ব্যবহার করুন।';

  @override
  String get morRuya => 'বেগুনি স্বপ্ন';

  @override
  String get ruyalarindaNeGorursun => 'আপনি আপনার স্বপ্নে কি দেখতে পান?';

  @override
  String get liderBenYonetirim => 'নেতা - আমি নেতৃত্ব দিই';

  @override
  String get studyoYankisi => 'স্টুডিও ইকো';

  @override
  String get yazarinMelekYatirimcisiOl =>
      'লেখকের দেবদূত বিনিয়োগকারী হয়ে উঠুন';

  @override
  String get str45CodexCoinsCredited =>
      '45টি কোডেক্স কয়েন প্রতি মাসে স্বয়ংক্রিয়ভাবে আপনার অ্যাকাউন্টে জমা হয়।';

  @override
  String get ustCubuktakiZilIkonundan =>
      'আপনি উপরের বারে থাকা বেল আইকন থেকে আপনার বিজ্ঞপ্তিগুলি অ্যাক্সেস করতে পারেন৷ আপনি ইভেন্টের বিজ্ঞপ্তি পাবেন যেমন নতুন ফলোয়ার, পর্বে লাইক, মন্তব্য এবং ম্যাচ।';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'ফর্ম্যাটগুলির মধ্যে একটি বেছে নিয়ে আপনার অধ্যায়গুলি লেখা শুরু করুন। আপনি উন্নত রিচ টেক্সট এডিটর দিয়ে আপনার টেক্সট ফরম্যাট করতে পারেন।';

  @override
  String get baskalariniKorumayaCalisirim =>
      'আমি অন্যদের রক্ষা করার চেষ্টা করি';

  @override
  String get hikayeninBuKisminiHenuz => 'আপনি এখনও গল্পের এই অংশটি লেখেননি...';

  @override
  String get digerBelirtilmemis => 'অন্যান্য/অনির্দিষ্ট';

  @override
  String get hikayeTamamlandiMi => 'গল্পটা কি সম্পূর্ণ?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'প্রোফাইল আনার সময় ত্রুটি: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'আপনি প্রোফাইল > সেটিংস > অ্যাকাউন্ট ব্যবস্থাপনা থেকে আপনার অ্যাকাউন্ট স্থায়ীভাবে মুছে ফেলতে পারেন। মুছে ফেলার জন্য পাসওয়ার্ড যাচাইকরণ প্রয়োজন। এই ক্রিয়াটি অপরিবর্তনীয় এবং আপনার সমস্ত গল্প, মন্তব্য এবং ডেটা স্থায়ীভাবে মুছে ফেলা হবে৷';

  @override
  String get abonelikBasarili => 'সদস্যতা সফল!';

  @override
  String get esi => 'স্ত্রী';

  @override
  String get sirlar => 'গোপনীয়তা';

  @override
  String get enKaliteliGorunumIcin =>
      'সর্বোত্তম মানের দৃশ্যের জন্য, আমরা 1:1 অনুপাত (বর্গক্ষেত্র) এবং কমপক্ষে 1080x1080px আকারের একটি ছবি বেছে নেওয়ার পরামর্শ দিই।';

  @override
  String get rusca => '🇷🇺 রাশিয়ান (রুশ)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'সংক্ষিপ্ত বিবরণ (সারাংশ / ব্লার্ব)';

  @override
  String get kalkisaSonOnSaniye =>
      'টেকঅফ হতে দশ সেকেন্ড বাকি। পৃথিবীটা নীচে একটু নীল বিন্দু না হওয়া পর্যন্ত আমি পিছনে ফিরে তাকাইনি। আমরাই ছিলাম শেষ জীবিত মানুষ।';

  @override
  String get ogle => 'দুপুর';

  @override
  String get eserUcretlendirmesi => 'কাজের মূল্য নির্ধারণ';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.দিন বাকি আছে';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'কোথাও সংযুক্ত নয় (নির্বাচন করতে আলতো চাপুন)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'গল্পের অ্যাঞ্জেল ইনভেস্টরস (বস ওয়াল)';

  @override
  String get yonetimPaneli => 'প্রশাসনিক প্যানেল';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'যাচাইকরণ ইমেল আবার পাঠানো হয়েছে. আপনার ইনবক্স চেক করুন.';

  @override
  String get yeniProfilCercevenAktif => 'আপনার নতুন প্রোফাইল ফ্রেম সক্রিয়!';

  @override
  String get karanlikOrmanaDogruKossun => 'সে অন্ধকার বনের দিকে ছুটে যাক';

  @override
  String get yasSiniri => 'বয়স সীমা';

  @override
  String get kategori1 => 'শ্রেণী *';

  @override
  String get seftali => '🍑 পীচ';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'সফল';

  @override
  String get ispanyolcaEs => 'স্প্যানিশ (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'সমস্ত বিজ্ঞাপন মুছে ফেলা হয়, নিরবচ্ছিন্ন পড়ার অভিজ্ঞতা।';

  @override
  String get ortalamaOkunmaHikaye => 'গড়পড়তা/গল্প';

  @override
  String get derinSulardaGecenBir => 'গভীর জলে বেঁচে থাকার লড়াই।';

  @override
  String get cevrimici => ') • অনলাইন';

  @override
  String get gecmistenSil => 'ইতিহাস থেকে মুছে দিন';

  @override
  String get sosyalMedyaBaglantilar => 'সোশ্যাল মিডিয়া এবং লিঙ্ক';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle লাইভ! এখন পড়া শুরু করুন।';
  }

  @override
  String get userProfileSynced => '👤 ব্যবহারকারীর প্রোফাইল সিঙ্ক করা হয়েছে';

  @override
  String get kapakResmi => 'কভার ইমেজ';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - প্রোফাইল - কোডেক্স';
  }

  @override
  String get yazili => 'লিখিত';

  @override
  String get tartismaKonusu => 'আলোচনার বিষয়';

  @override
  String get googlePlayUzerinden => 'Google Play এর মাধ্যমে';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return '$widget.storyTitle থেকে শুনুন - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount বাল্ক ডিসকাউন্ট';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'অনুচ্ছেদ।$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'গল্পের শিরোনাম';

  @override
  String get hizSpeed => 'গতি';

  @override
  String get yeniMesajYaz => 'নতুন বার্তা লিখুন';

  @override
  String get yildizTozuGunlukleri => 'স্টারডাস্ট ক্রনিকলস';

  @override
  String get affederimHerkesHataYapar => 'আমি দুঃখিত, সবাই ভুল করে';

  @override
  String get topluBildirimGonder => 'গণ বিজ্ঞপ্তি পাঠান';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'প্রোফাইল_পিক_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'রহস্যময় দ্বীপ: প্রথম ধাপ';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'বিজ্ঞপ্তি অনুমতি দেওয়া হয়েছে!';

  @override
  String get magarayaSaklan => 'গুহা মধ্যে লুকান';

  @override
  String get arabic1 => 'আরবি';

  @override
  String get kitapOkurArastirmaYaparim => 'আমি বই পড়ি এবং গবেষণা করি।';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice মুদ্রা / অধ্যায়';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(ভিউ) ভিউ';
  }

  @override
  String get earnedcoins => 'অর্জিত কয়েন';

  @override
  String get birHikayeninDetaySayfasinda => 'একটি গল্পের বিস্তারিত পাতায়';

  @override
  String get arkadaslarimlaVakitGeciririm =>
      'আমি আমার বন্ধুদের সাথে সময় কাটাই';

  @override
  String get geriBildirimlerIletisim => 'প্রতিক্রিয়া এবং যোগাযোগ';

  @override
  String get aylikAbonelikUcretiCodex =>
      'মাসিক সাবস্ক্রিপশন ফি (কোডেক্স কয়েন):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'বাল্ক বিজ্ঞপ্তি মুছে ফেলার ত্রুটি (কিছু ইতিমধ্যেই মুছে ফেলা হতে পারে): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'আপনি বোতামে ক্লিক করে একটি নতুন গল্প তৈরি করতে পারেন। আপনার গল্পে শিরোনাম, কভার চিত্র, বিভাগ, ট্যাগ এবং চরিত্রের তথ্য যোগ করুন। তারপর';

  @override
  String get satinAlmalarGeriYukleniyor => 'কেনাকাটা পুনরুদ্ধার করা হচ্ছে...';

  @override
  String get bolumlerHalinde => 'বিভাগে';

  @override
  String get okumaEkranininAltKismindaki =>
      'আপনি পড়ার স্ক্রিনের নীচে মন্তব্য আইকনে ক্লিক করে পর্বে মন্তব্য করতে পারেন। আপনি পাঠ্যের একটি অনুচ্ছেদ নির্বাচন করতে পারেন এবং সরাসরি সেই বিভাগে একটি ইনলাইন মন্তব্য করতে পারেন।';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ ব্যবহারকারীর প্রোফাইল সিঙ্ক করতে ত্রুটি: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'নীরব সিঙ্ক পরিসংখ্যান ত্রুটি: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'সাপ্তাহিক লিডারবোর্ড';

  @override
  String get toplamBegeni => 'মোট লাইক';

  @override
  String get okuyucuSeviyeGruplariRpg => 'রিডার লেভেল গ্রুপ (RPG)';

  @override
  String get ingilizceEn => 'ইংরেজি (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'এমন একটি উদ্ভাবন যা বিশ্বকে বদলে দিয়েছে';

  @override
  String get mutluDonus => 'শুভ প্রত্যাবর্তন';

  @override
  String get terkSayisi => 'ড্রপআউটের সংখ্যা';

  @override
  String get karanlikSular => 'ডার্ক ওয়াটারস';

  @override
  String get studyoMikseri => 'স্টুডিও মিক্সার';

  @override
  String get golgeSehir => 'ছায়া শহর';

  @override
  String get hikayeBasariylaYayinlandi => 'গল্প সফলভাবে প্রকাশিত!';

  @override
  String get zirveOdakClimax => 'সামিট ফোকাস (ক্লাইম্যাক্স)';

  @override
  String get okumayaHazirMisin => 'আপনি কি পড়তে প্রস্তুত?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'সহ-লেখক যোগ করুন যাদের সাথে আপনি আপনার গল্প লিখতে বা সম্পাদনা করতে পারেন।';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'ব্যবহারকারীর নাম পরিবর্তন সীমাবদ্ধ। $days এর পরে আপনি একটি নতুন নাম চয়ন করতে পারেন৷';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'হয়ে গেলাম]! আপনি কোন চরিত্র? #কোডেক্স';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'আমি যখন মহাবিশ্বের শেষ প্রান্তে দাঁড়ালাম, তখন আর ফিরে তাকানোর কিছু বাকি ছিল না।';

  @override
  String get kitaplar => 'বই';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 ব্যবহারকারীর প্রোফাইল ক্যাশে করা হয়েছে: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'কোডেক্স কয়েন একটি ইন-অ্যাপ ভার্চুয়াল মুদ্রা। আপনি নিম্নলিখিত উপায়ে উপার্জন করতে পারেন:\\n\\n• দৈনিক লগইন\\n• গল্প পড়া\\n• মন্তব্য করা\\n• অর্জন ব্যাজ অর্জন করা\\n• লিডারবোর্ডে উচ্চ র‌্যাঙ্কিং\\n\\nএছাড়াও কয়েন স্টোর\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'আপনি আইকনে ক্লিক করে লেখককে একটি মুদ্রা টিপ পাঠাতে পারেন। এটি লেখককে সমর্থন করার একটি দুর্দান্ত উপায়।';

  @override
  String get tumVerileriToplarim => 'আমি সব তথ্য সংগ্রহ করি';

  @override
  String get matchBenzerOkumaZevklerine =>
      'ম্যাচ হল একটি সামাজিক বৈশিষ্ট্য যা আপনাকে অন্যান্য পাঠকদের সাথে একই রকম পড়ার স্বাদের সাথে মেলাতে দেয়। আপনি Tinder-এর মতো সোয়াইপ ইন্টারফেসের সাহায্যে অন্যান্য ব্যবহারকারীদের পছন্দ বা পাস করতে পারেন। যদি একটি মিউচুয়াল লাইক থাকে, তাহলে আপনি মিলিত হবে এবং আপনি সরাসরি একটি চ্যাট শুরু করতে পারেন। আপনি ফিল্টার সেটিংস সহ আপনার পছন্দের ধারা এবং ভাষার মানদণ্ড নির্দিষ্ট করতে পারেন।';

  @override
  String get populer => 'জনপ্রিয়';

  @override
  String get dunya => 'বিশ্ব';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'আপনি এখনও পাঠকের সিদ্ধান্ত যোগ করেননি৷\\nআপনি সর্বাধিক 2টি ভিন্ন উপায় যোগ করতে পারেন৷';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'অডিও প্লেয়ার তৈরি করা যায়নি: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'সাবস্ক্রিপশন Google Play এর মাধ্যমে পরিচালিত হয়। মেয়াদ শেষ হওয়ার কমপক্ষে 24 ঘন্টা আগে বাতিল না হলে এটি স্বয়ংক্রিয়ভাবে পুনর্নবীকরণ হবে।';

  @override
  String get buyu => 'জাদু';

  @override
  String get yuksekOnemliBildirimler => 'উচ্চ গুরুত্বপূর্ণ বিজ্ঞপ্তি';

  @override
  String get isimsiz => 'শিরোনামহীন';

  @override
  String get belcika => 'বেলজিয়াম';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'মূল্য সফলভাবে আপডেট হয়েছে! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'একটি ইমেল gesendet Bestätigungslink আছে। Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) এবং Sie auf den Link ক্লিক করুন।';

  @override
  String get degradeRengiSecin => 'গ্রেডিয়েন্ট কালার নির্বাচন করুন';

  @override
  String get yazardanOzel => '📖 লেখকের কাছ থেকে বিশেষ';

  @override
  String get ozelLinkUrlHttps => 'কাস্টম লিঙ্ক URL (https://...)';

  @override
  String get etiketler => 'ট্যাগ';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ সিস্টেম মেরামত করা হয়েছে: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'অবিলম্বে ব্যবস্থা নেব';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'গল্প অনুসন্ধান ত্রুটি: $e';
  }

  @override
  String get bildirim => 'বিজ্ঞপ্তি';

  @override
  String get hayattaEnOnemliDegerin =>
      'আপনার জীবনের সবচেয়ে গুরুত্বপূর্ণ মূল্য কি?';

  @override
  String get buBolumSadeceYazarin =>
      'এই বিভাগটি শুধুমাত্র লেখকের গ্রাহকদের জন্য একচেটিয়া। এটি পড়ার জন্য আপনাকে অবশ্যই লেখকের সাথে সাবস্ক্রাইব করতে হবে।';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] মন্তব্যের উত্তর দিয়েছেন: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'লেখককে একটি মুদ্রা টিপ পাঠাতে রিডিং স্ক্রিনে আইকন। এটা\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'ইমেল এখনও যাচাই করা হয়নি. আপনার ইনবক্সে লিঙ্কে ক্লিক করুন.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'আপনি অবরুদ্ধ ব্যবহারকারীদের তালিকাভুক্ত করুন এবং পরিচালনা করুন৷';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'আমি তার থেকে চোখ সরাতে পারিনি। বৃষ্টির মধ্যে শুধু আমরা দুজন ছিলাম এবং সময় যেন থেমে গেছে।';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'পডকাস্ট স্টুডিও একটি পেশাদার টুল যা আপনাকে অডিও সহ আপনার গল্প রেকর্ড করতে দেয়। আপনি অডিও রেকর্ড করতে পারেন, বিরতি দিতে পারেন, মার্কার যোগ করতে পারেন, গতি সামঞ্জস্য করতে পারেন এবং আপনার রেকর্ডিং সম্পাদনা করতে পারেন। রেকর্ড করা শব্দগুলি ভয়েস বর্ণনা হিসাবে আপনার গল্পের অংশগুলিতে যোগ করা যেতে পারে।';

  @override
  String get sifirlamaMailiGonderilemedi => 'রিসেট ইমেল পাঠাতে ব্যর্থ হয়েছে:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'ত্রুটি: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'সম্পন্ন !';

  @override
  String get instagramKullaniciAdi => 'ইনস্টাগ্রাম ব্যবহারকারীর নাম';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar ই-মেইল এছাড়াও যাচাই';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'পটভূমিতে বার্তা গৃহীত হয়েছে: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'চ্যাট তৈরির ত্রুটি: কোনও ব্যবহারকারীর ডেটা পাওয়া যায়নি';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- জন্মতারিখ=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'শুধু অডিও প্লাগইন পাওয়া যায়নি: $e';
  }

  @override
  String get profildekiKanalAdi => 'প্রোফাইলে চ্যানেলের নাম';

  @override
  String get yonet => 'পরিচালনা করুন';

  @override
  String get yazarAdiVeyaKullanici => 'লেখকের নাম বা ব্যবহারকারীর নাম লিখুন';

  @override
  String get hikayeAyarlariMetaVerileri => 'গল্প সেটিংস এবং মেটাডেটা';

  @override
  String get toplulukGundemi => 'কমিউনিটি এজেন্ডা';

  @override
  String get userProfileSynced1 => '✅ ব্যবহারকারীর প্রোফাইল সিঙ্ক করা হয়েছে';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'আর্গুমেন্ট অনুসন্ধান ত্রুটি: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'আপনার গল্প সম্পূর্ণ হলে, এই বিকল্পটি চালু করুন।';

  @override
  String countKullanici(int count, String pct) {
    return '$count ব্যবহারকারী (%$count)';
  }

  @override
  String get caylak => 'রুকি';

  @override
  String get baslangicSecildiIlerletip => 'নির্বাচিত শুরু করুন। অগ্রিম';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'একবার আপনি নিশ্চিত হয়ে গেলে, নির্দিষ্ট পরিমাণ আপনার ওয়ালেট থেকে কেটে নেওয়া হবে। আপনার সমর্থন সরাসরি লেখক পৌঁছে!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'সঙ্গীত পরিষেবা অনুপলব্ধ - বাদ দেওয়া হয়েছে৷';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'ইনপুট ফাইল পাওয়া যায়নি: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'আপনার ইতিমধ্যেই একটি চ্যানেল আছে৷ আপনি শুধুমাত্র একটি চ্যানেল তৈরি করতে পারেন।';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ সবচেয়ে সক্রিয় ব্যবহারকারী এবং পড়ার সময়';

  @override
  String get toplamBolum => 'মোট বিভাগ';

  @override
  String get emailAdresineBirDogrulama =>
      'আমরা ইমেইলে একটি যাচাইকরণ লিঙ্ক পাঠিয়েছি। অনুগ্রহ করে আপনার ইনবক্স (এবং স্প্যাম) চেক করুন এবং লিঙ্কে ক্লিক করুন।';

  @override
  String get isiHaritasi => 'হিটম্যাপ';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'ইন্টারেক্টিভ গল্পে, পাঠকরা তাদের পছন্দের সাথে গল্পের গতিপথ নির্ধারণ করে।';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'লেখকরা তাদের লক করা বিভাগ থেকে কিছু মুদ্রা আয়কে আসল টাকায় রূপান্তর করতে পারেন। আপনি আপনার ওয়ালেট স্ক্রীনে আপনার মোট আয়, কর কর্তন এবং নেট উপার্জন দেখতে পারেন। আপনি যখন ন্যূনতম পরিমাণে পৌঁছাবেন তখন আপনি একটি প্রত্যাহারের অনুরোধ তৈরি করতে পারেন।';

  @override
  String get favoriRepligimOldu => 'এটা আমার প্রিয় লাইন হয়ে ওঠে';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'ঘোষণার পাঠ্য ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice কয়েন';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'হাজার হাজার মূল গল্প পড়ুন, আপনার নিজস্ব বিশ্ব লিখুন এবং পাঠকদের একটি বৃহৎ সম্প্রদায়ের সাথে যোগাযোগ করুন৷';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inমিনিট আগে';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'ত্রুটি ব্যবহারকারী প্রোফাইল: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'আপনি একটি বিপদ সম্মুখীন যখন আপনার প্রথম প্রতিক্রিয়া কি?';

  @override
  String get maincharacters => 'প্রধান অক্ষর';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ শহর ও দেশ বণ্টন';

  @override
  String get deniseFrancais => 'ডেনিস (ফ্রান্সেস)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'পরিসংখ্যান, বিক্রয়, প্রত্যাহারের অনুরোধ, লেখক নিশ্চিতকরণ, স্টোরফ্রন্ট এবং সিস্টেম সেটিংস সহ সমস্ত প্রশাসনিক সরঞ্জামগুলি অ্যাক্সেস করুন৷';

  @override
  String get kelimelerDiplomasiEnIyi => 'কথায় - কূটনীতিই শ্রেষ্ঠ অস্ত্র';

  @override
  String get barisGetirenBirLider => 'একজন নেতা হিসেবে যিনি শান্তি আনেন';

  @override
  String get abonelikBasvurulari => 'সাবস্ক্রিপশন অ্যাপ্লিকেশন';

  @override
  String get icerikBos => 'বিষয়বস্তু খালি...';

  @override
  String get silver => 'সিলভার';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'ব্যবহারকারী_প্রোফাইল_$userId';
  }

  @override
  String get finansalGelirPipeline => 'আর্থিক আয় পাইপলাইন';

  @override
  String get emojiEkleHizliDokun => 'ইমোজি যোগ করুন (দ্রুত ট্যাপ):';

  @override
  String get ortalamaBegeniHikaye => 'গড় লাইক/গল্প';

  @override
  String get murdum => '🌙 বরই';

  @override
  String get epostamiDogruladim => 'আমি আমার ইমেল যাচাই করেছি';

  @override
  String get buEserUcretsizdirGelir =>
      'এই কাজ বিনামূল্যে. আয়ের পরিসংখ্যান দেখতে, আপনাকে অবশ্যই সেটিংস প্যানেল থেকে পণ্যের প্রিমিয়াম/প্রদান করতে হবে।';

  @override
  String unlockAllChaptersFor(Object price) {
    return '$price কয়েনের জন্য সব অধ্যায় আনলক করবেন? (20% ছাড়!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'CompleteProfileScreen এ ব্যবহারকারী কাউন্টার আনতে ব্যর্থ হয়েছে: $e';
  }

  @override
  String get inceleniyor => 'পর্যালোচনার অধীনে';

  @override
  String get premiumUyeliginizAktif => 'আপনার প্রিমিয়াম সদস্যতা সক্রিয়!';

  @override
  String get enPopuler => 'সর্বাধিক জনপ্রিয়';

  @override
  String get ispremium => 'প্রিমিয়াম';

  @override
  String get bizeUlasin => 'আমাদের সাথে যোগাযোগ করুন';

  @override
  String get sesiTakipEt => 'ভয়েস অনুসরণ করুন';

  @override
  String get startingCharacterSession => '🤖 ক্যারেক্টার সেশন শুরু হচ্ছে...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'প্রোফাইল লোডিং ত্রুটি: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'আপনি ইন-অ্যাপ মেসেজিংয়ের মাধ্যমে অন্য ব্যবহারকারীদের সাথে একের পর এক চ্যাট করতে পারেন। আপনি কমিউনিটি চ্যানেলে যোগ দিয়ে গ্রুপ চ্যাটেও অংশগ্রহণ করতে পারেন। চ্যানেলগুলি নির্দিষ্ট বিষয়গুলিকে ঘিরে সংগঠিত হয়।';

  @override
  String get yeniKesifler => '✨ নতুন আবিষ্কার';

  @override
  String get okumaAlaniGenisligi => 'পড়ার এলাকা প্রস্থ';

  @override
  String kesfetHatasiE(Object e) {
    return 'ত্রুটি আবিষ্কার করুন: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'লিডারবোর্ড বিভিন্ন মেট্রিক্স অনুসারে লেখকদের র‍্যাঙ্ক করে:\\n\\n• শব্দের সংখ্যা\\n• কাজের সংখ্যা\\n• পড়ার সংখ্যা\\n• অধ্যায়ের সংখ্যা\\n• পর্যালোচনা স্কোর\\n• মন্তব্যের সংখ্যা\\n• অনুসরণকারীদের সংখ্যা\\n\\nআপনি বিভিন্ন মেট্রিক্স নির্বাচন করে ফিল্টার করতে পারেন। শীর্ষ 3 ব্যবহারকারী বিশেষভাবে পডিয়ামে বৈশিষ্ট্যযুক্ত।';

  @override
  String get bolumBasinaUcret => 'প্রতি পর্বের দাম';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.দিন আগে';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) কোডেক্স কয়েনের সাহায্যে একজন সমর্থক হন';
  }

  @override
  String get codexTarziYorumlar => 'কোডেক্স শৈলী মন্তব্য';

  @override
  String get uyariDallananHikayelerYazmak =>
      'সতর্কতা: শাখা-প্রশাখার গল্প লেখার জন্য গুরুত্ব ও পরিকল্পনা লাগে। এটি একটি খুব কঠিন প্রজাতি। শুধুমাত্র অভিজ্ঞ লেখকদের জন্য প্রস্তাবিত.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'রিডিং স্ক্রিনে টুলবারে স্পিকার আইকনে ক্লিক করে আপনি রিডিং অ্যালাউড মোড চালু করতে পারেন। অ্যাপটি আপনাকে উচ্চস্বরে বিভাগটি পড়ে। আপনি পড়ার গতি এবং ভলিউম সামঞ্জস্য করতে পারেন। আপনার অগ্রগতি স্বয়ংক্রিয়ভাবে সংরক্ষিত হয়.';

  @override
  String get kategoriOlustur => 'বিভাগ তৈরি করুন';

  @override
  String get premiumexpirydate => 'প্রিমিয়াম মেয়াদ শেষ হওয়ার তারিখ';

  @override
  String get premiumSubscriptionProductNot =>
      'প্রিমিয়াম সাবস্ক্রিপশন পণ্য পাওয়া যায়নি';

  @override
  String get buOzellikSuAn =>
      'এই বৈশিষ্ট্যটি বর্তমানে প্রশাসক দ্বারা নিষ্ক্রিয় করা হয়েছে৷';

  @override
  String get premiumBenefits => 'প্রিমিয়াম সুবিধা';

  @override
  String get katiliSimdiAnladim => 'আমি এখন খুনি বুঝতে পেরেছি';

  @override
  String get gemiSeniFarkEtti =>
      'জাহাজ আপনাকে লক্ষ্য করেছে! আপনি নিরাপদে আপনার পরিবার এবং বাড়ির সাথে পুনরায় মিলিত হয়েছেন।';

  @override
  String get onceki => 'আগের';

  @override
  String get satirAraligi => 'লাইন ব্যবধান';

  @override
  String get str0Bolum => ']?? 0 বিভাগ';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'আপনি বোতামে ক্লিক করে আপনার ব্যবহারকারীর নাম, জীবনী, প্রোফাইল এবং কভার ফটো আপডেট করতে পারেন।';

  @override
  String baslatmaHatasiE(Object e) {
    return 'সূচনা ত্রুটি: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'কেনাকাটা পুনরুদ্ধার করা যায়নি: $e';
  }

  @override
  String get guncellendi => 'আপডেট করা হয়েছে';

  @override
  String get ozetBlurb => 'সংক্ষিপ্তসার / BLURB';

  @override
  String get henuzAktifVeyaKayitli => 'এখনও কোন সক্রিয় বা নিবন্ধিত ঘোষণা নেই';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'কোডেক্স এআই আপনাকে গল্পের চরিত্রের সাথে এআই-চালিত চ্যাট করার অনুমতি দেয়। AI মডেলটি সরাসরি আপনার ডিভাইসে কাজ করে (Codex AI 2B), ইন্টারনেটের প্রয়োজন হয় না এবং আপনার ডেটা আপনার ডিভাইস ছেড়ে যায় না। আপনি গল্পের বিস্তারিত পৃষ্ঠা থেকে চরিত্রের চ্যাট অ্যাক্সেস করতে পারেন।';

  @override
  String get gencKizEdebiyati => 'তরুণ মেয়েদের সাহিত্য';

  @override
  String get coinbalance => 'মুদ্রার ভারসাম্য';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'অডিও বিভাগ: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'সব দেখুন >';

  @override
  String get bilgiler => 'তথ্য';

  @override
  String get aksam => 'সন্ধ্যা';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'একটি পাসওয়ার্ড রিসেট লিঙ্ক পেতে আপনার ইমেল ঠিকানা লিখুন.';

  @override
  String bolumlerChapterslength(int count) {
    return 'অধ্যায় ($count.দৈর্ঘ্য)';
  }

  @override
  String get bilinmiyor => 'অজানা';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'আপনার পাঠক, মিথস্ক্রিয়া এবং আপনার গল্পের বৃদ্ধির চার্ট পরীক্ষা করুন।';

  @override
  String get kaydirarakHikayeKesfet => 'সোয়াইপ করে গল্প আবিষ্কার করুন';

  @override
  String get dil => 'ভাষা *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'অডিও সেটআপ ত্রুটি: $e';
  }

  @override
  String get estetikOkumaTemalari => 'নান্দনিক পঠন থিম';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] তার পোস্টে মন্তব্য করেছেন: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun => 'সাহিত্য ও কল্পনার ডিজিটাল জগত';

  @override
  String get vitrinIcerik => 'শোকেস এবং বিষয়বস্তু';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'অডিও পর্ব: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'ম্যানেজমেন্ট মেনু';

  @override
  String get ozelKoleksiyonlar => 'বিশেষ সংগ্রহ';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'একটি ট্যাগ টাইপ করুন এবং এন্টার করুন';

  @override
  String badgeResetHatasiE(Object e) {
    return 'ব্যাজ রিসেট ত্রুটি: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - নতুন অধ্যায়!';
  }

  @override
  String get characterThoughts => 'চরিত্রের চিন্তাভাবনা';

  @override
  String get userprofilepic => 'ব্যবহারকারী প্রোফাইল পিক';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. অধ্যায়';
  }

  @override
  String hataOlustu(String error) {
    return 'একটি ত্রুটি ঘটেছে: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName আলোচনা - কোডেক্স';
  }

  @override
  String get fiyatUsd => 'মূল্য (\$ USD)';

  @override
  String get gunBatimi => 'সূর্যাস্ত';

  @override
  String get netKazanc => 'নেট আয়';

  @override
  String get onceAnalizEderim => 'আমি প্রথমে বিশ্লেষণ করি';

  @override
  String get kapiCalma => 'ডোর নকিং';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'সমস্ত দরজা বন্ধ হয়ে গেলে, জানালা দিয়ে তারাগুলি জ্বলতে শুরু করে।';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'বয়স 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'আপনার ব্যালেন্স ট্র্যাক করুন এবং আপনার অর্থপ্রদানের অনুরোধগুলি পরিচালনা করুন।';

  @override
  String get kapagiDegistir => 'কভার প্রতিস্থাপন';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'অ্যাপল লগইন ত্রুটি: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'সম্পূর্ণ প্রোফাইল সংরক্ষণে ত্রুটি: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [ডায়াগনস্টিক] প্রোফাইল চেক র‍্যাপার -> রিটার্নিং অথস্ক্রিন';

  @override
  String get abonelereOzelAvantajlar => 'গ্রাহকদের জন্য বিশেষ সুবিধা:';

  @override
  String get cinsiyetDagilimi => 'GENDER ডিস্ট্রিবিউশন';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 বিশেষ বস ব্যাজ যা মন্তব্য এবং প্রোফাইলে জ্বলজ্বল করে';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'প্লেয়ার নিষ্পত্তি ত্রুটি: $e';
  }

  @override
  String get youCanCreateReading =>
      'আপনি আপনার প্রোফাইল বা এক্সপ্লোর বিভাগ থেকে পড়ার তালিকা তৈরি করতে পারেন। অন্যান্য ব্যবহারকারীদের সাথে ভাগ করার জন্য থিমযুক্ত সংগ্রহগুলি তৈরি করুন (যেমন,';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'সম্পাদক লোডিং ত্রুটি: $e';
  }

  @override
  String get yazarStudyosu => 'লেখক স্টুডিও';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'আপনার ডেটা কীভাবে প্রক্রিয়া করা হয় সে সম্পর্কে জানুন।';

  @override
  String get yoneticiPaneliCodex => 'অ্যাডমিন প্যানেল - কোডেক্স';

  @override
  String get aliciBulunamadi => 'ক্রেতা পাওয়া যায়নি';

  @override
  String get buHikayeyiVeDiger =>
      'এই গল্প এবং অন্যান্য অধ্যায় পড়তে, আপনার কোডেক্স অ্যাকাউন্টে লগ ইন করুন.';

  @override
  String get hikayeSayfasindaki => '👑 গল্পের পাতায়';

  @override
  String get epostaniziDogrulayin => 'আপনার ইমেল যাচাই করুন';

  @override
  String get yanitAlinamadi => 'কোনো সাড়া পাইনি।';

  @override
  String paylasimHatasiE(Object e) {
    return 'ভাগ করার ত্রুটি: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'সদস্যতা সেটিংস পরিচালনা করুন';

  @override
  String bolumI1(Object i) {
    return 'বিভাগ $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'চ্যাট ইঞ্জিন চালু হতে ব্যর্থ হয়েছে. অনুগ্রহ করে অ্যাপ্লিকেশনটি বন্ধ এবং খোলার মাধ্যমে আবার চেষ্টা করুন।';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper ডিবাগ: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'কোডেক্স প্রিমিয়াম মাসিক সদস্যতার সাথে নিম্নলিখিত সুবিধাগুলি প্রদান করে:\\n\\n• বিজ্ঞাপন-মুক্ত অভিজ্ঞতা\\n• প্রতি মাসে 45টি কোডেক্স কয়েন\\n• আপনার প্রোফাইল এবং মন্তব্যগুলিতে বিশেষ প্রিমিয়াম ব্যাজ\\n\\nসাবস্ক্রিপশন Google Play এর মাধ্যমে পরিচালিত হয়।';

  @override
  String get emailDeVerificacoReenviado =>
      'ই-মেইল পুনরায় যাচাই করুন। এন্ট্রাডা যাচাই করুন.';

  @override
  String get francais => 'ফরাসি';

  @override
  String get yetersizCodexCoinBakiyesi => 'অপর্যাপ্ত কোডেক্স কয়েন ব্যালেন্স।';

  @override
  String get bolumdekiDigerOkurlar => 'বিভাগে অন্যান্য পাঠক';

  @override
  String get kategorisiz => 'অশ্রেণীভুক্ত';

  @override
  String get yasGruplari => 'বয়সের গ্রুপ';

  @override
  String get monthlySubscriptionFeeCodex =>
      'মাসিক সাবস্ক্রিপশন ফি (কোডেক্স কয়েন):';

  @override
  String get isaret => 'চিহ্ন';

  @override
  String get parazitFiltresi => 'নয়েজ ফিল্টার';

  @override
  String paragrafIndex1(int index) {
    return 'অনুচ্ছেদ #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **স্প্যাম/জাঙ্ক-অর্ডনার**।';

  @override
  String get dengeliAkis => '🟢 সুষম প্রবাহ';

  @override
  String get okumaEkranindaBirMetin =>
      'রিডিং স্ক্রিনে, তারপরে দীর্ঘ-টিপে পাঠ্যের একটি অংশ নির্বাচন করুন';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'গল্পের বিস্তারিত পৃষ্ঠায় ডাউনলোড বোতামে ক্লিক করে আপনি গল্পটি আপনার ডিভাইসে সংরক্ষণ করতে পারেন। ডাউনলোড করা গল্প ইন্টারনেট সংযোগ ছাড়াই পড়া যায়। আপনি লাইব্রেরি > ডাউনলোড ট্যাব থেকে ডাউনলোড করা সমস্ত গল্প অ্যাক্সেস করতে পারবেন।';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'স্ট্রিম ত্রুটি অনুসরণ করুন: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'আমি পরিস্থিতি বিশ্লেষণ করি এবং কেন বোঝার চেষ্টা করি';

  @override
  String get ilkYorumuSenYaz => 'মন্তব্য প্রথম হতে! ✨';

  @override
  String get erisimi => 'অ্যাক্সেস';

  @override
  String get codexcoins => 'কোডেক্স কয়েন';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'প্রমাণ স্থিতি পরীক্ষা ত্রুটি: $e';
  }

  @override
  String get eBasin => 'টিপুন।';

  @override
  String get kaydetVeUygula => 'সংরক্ষণ করুন এবং আবেদন করুন';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount মন্তব্য';
  }

  @override
  String get biyografiHakkimda => 'জীবনী / আমার সম্পর্কে';

  @override
  String get kararlilikVeGuc => 'সংকল্প এবং শক্তি';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'প্রাথমিক পর্যায়ে গল্প সমর্থন করুন এবং বিশেষ সুবিধা পান!';

  @override
  String get characteranalysis => 'চরিত্র বিশ্লেষণ';

  @override
  String get edebiEstetikYaziTipleri => 'সাহিত্য ও নান্দনিক হরফ';

  @override
  String paragraphsidxviews(Object idx) {
    return 'অনুচ্ছেদ।$idx.views';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) মিনিট / ব্যবহারকারী';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 স্প্যানিশ (Español)';

  @override
  String get pasif => 'প্যাসিভ';

  @override
  String get studyodanCik => 'স্টুডিও ছেড়ে চলে যাবেন?';

  @override
  String get hedefKitleyiSecin => 'টার্গেট অডিয়েন্স বেছে নিন';

  @override
  String get yuzlesirimDogrudanKonusurum => 'আমি মুখোমুখি, আমি সরাসরি কথা বলি';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.দৈর্ঘ্যের ফলাফল)';
  }

  @override
  String get takipEdiliyor => 'অনুসরণ করা হচ্ছে';

  @override
  String get premiumAvantajlari => 'প্রিমিয়াম সুবিধা';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'আমরা চিহ্নিত স্থানগুলি স্পর্শ করে আপনি অবিলম্বে লেখা শুরু করতে পারেন!';

  @override
  String get isminiSuAnGeri => 'আপনি এখনই আপনার নাম ফিরে পেতে পারেন.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(লাইক) লাইক';
  }

  @override
  String get henuzYeniBirAktivite => 'এখনও কোন নতুন কার্যক্রম নেই.';

  @override
  String get str3544Yas => '35 - 44 বছর';

  @override
  String get francais1 => '🇫🇷ফ্রান্সেস';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'আপনার অধ্যায়গুলি নিয়মিত প্রকাশ করা এবং আপনার পাঠকদের মন্তব্যের প্রতিক্রিয়া আপনার গল্পের আবিষ্কারের হার 60% বৃদ্ধি করে৷';

  @override
  String get gecersizDugum => 'অবৈধ নোড!';

  @override
  String get okuyucuSayfasi => 'পাঠক পৃষ্ঠা';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ ক্যাশে সাফ সমস্ত ত্রুটি: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'বিভাগ পুনঃনামকরণ করুন';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'যাচাইকরণ ইমেল পুনরায় পাঠান';

  @override
  String get authorispremium => 'লেখকপ্রিমিয়াম';

  @override
  String get llBeDirectedTo => 'কয়েন স্টোরে পাঠানো হবে।';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'অ্যাডমিন প্যানেল শুধুমাত্র সিস্টেম অ্যাডমিনিস্ট্রেটরদের জন্য উপলব্ধ। আপনার এই পৃষ্ঠাটি অ্যাক্সেস করার অনুমতি নেই।';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'ব্যবহারকারীর পোস্ট আনতে ত্রুটি: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 বছর আগে';
  }

  @override
  String get paragraphindex => 'অনুচ্ছেদ সূচক';

  @override
  String get yeniPaketEkle => 'নতুন প্যাকেজ যোগ করুন';

  @override
  String get coin => 'মুদ্রা';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'রিল ফর্ম্যাটে গল্পগুলির সবচেয়ে আকর্ষণীয় উক্তি এবং অডিও ট্রেলারগুলি দেখুন এবং শুনুন৷';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName একটি নতুন গল্প প্রকাশ করেছে: $authorName';
  }

  @override
  String get buycoins => 'BuyCoins';

  @override
  String get henriFrancais => 'হেনরি (ফ্রান্সিস)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'সিস্টেম ম্যানেজমেন্ট এবং কন্ট্রোল স্টেশন';

  @override
  String get hikayeBulunamadi => 'কোন গল্প পাওয়া যায়নি।';

  @override
  String get italyancaIt => 'ইতালীয় (আইটি)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'রাজস্ব পরামর্শ: আপনার রূপান্তর হার হল $conversionRate.toStringAsFixed(1)%! নেট আয় প্রায় 60% বৃদ্ধি করতে 5 থেকে 8 কয়েনের মধ্যে অধ্যায় মূল্য সমন্বয় করার কথা বিবেচনা করুন।';
  }

  @override
  String get karakterAdiYazipEnter => 'অক্ষরের নাম টাইপ করুন এবং এন্টার করুন';

  @override
  String get arapca => '🇸🇦 আরবি (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'আপনি কি $price কয়েন দিয়ে সমস্ত অধ্যায় আনলক করতে চান? (20% ছাড়!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'রাইটিং স্টুডিও - কোডেক্স';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'পাসওয়ার্ড তৈরি করা যায়নি: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice মুদ্রা / অধ্যায়';
  }

  @override
  String get bildirimlerCodex => 'বিজ্ঞপ্তি - কোডেক্স';

  @override
  String get okumaModuTercihi => 'রিডিং মোড পছন্দ';

  @override
  String get ilkBolumeTiklaVe =>
      'প্রথম অধ্যায়ে ক্লিক করুন এবং আপনার গল্প বলা শুরু করুন।';

  @override
  String get istatistik => 'পরিসংখ্যান';

  @override
  String get suresiDoldu => 'মেয়াদ শেষ';

  @override
  String get epostaGonder => 'ইমেইল পাঠান';

  @override
  String get newProfileFrameUnlocked => 'নতুন প্রোফাইল ফ্রেম আনলক করা হয়েছে!';

  @override
  String get coinMagazasiCodex => 'কয়েন স্টোর - কোডেক্স';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return 'সংগ্রহে যোগ করা হয়েছে $selectedCollections.দৈর্ঘ্য';
  }

  @override
  String get sistemDuyurusu => 'সিস্টেম ঘোষণা';

  @override
  String get hikayeOzeti => 'গল্পের সংক্ষিপ্তসার';

  @override
  String get spirituel => 'আধ্যাত্মিক';

  @override
  String get herAyHesabinizaOtomatik =>
      'প্রতি মাসে 45টি কোডেক্স কয়েন স্বয়ংক্রিয়ভাবে আপনার অ্যাকাউন্টে যোগ হয়।';

  @override
  String get henuzCody => 'এখনও কোডি';

  @override
  String get sagUstMenudekiCekmece => 'উপরের ডানদিকের মেনুতে ড্রয়ার মেনু থেকে';

  @override
  String get oGeceSokakLambalari =>
      'সেই রাতে রাস্তার বাতি নিভেনি। কিন্তু অন্ধকার আগের চেয়ে তীব্র ছিল। আমি জানতাম না আমার জন্য কি অপেক্ষা করছে...';

  @override
  String get ingilizceEnglish => '🇬🇧 ইংরেজি';

  @override
  String get goToProfileSettings1 =>
      'আপনার অ্যাকাউন্ট স্থায়ীভাবে মুছে ফেলতে প্রোফাইল > সেটিংস > অ্যাকাউন্ট ব্যবস্থাপনা-এ যান। পাসওয়ার্ড যাচাইকরণ প্রয়োজন। এই ক্রিয়াটি পূর্বাবস্থায় ফেরানো যাবে না এবং স্থায়ীভাবে আপনার সমস্ত গল্প, মন্তব্য এবং ডেটা মুছে ফেলবে৷';

  @override
  String get birDildeYazinTek =>
      'একটি ভাষায় লিখুন এবং এটি স্বয়ংক্রিয়ভাবে এক ক্লিকে সমস্ত ভাষায় অনুবাদ হয়ে যাবে।';

  @override
  String get yourPremiumMembershipIs => 'আপনার প্রিমিয়াম সদস্যতা সক্রিয়!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [ডায়াগনস্টিক] প্রোফাইলচেকওয়াপার.বিল্ড: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'প্রোফাইল ছবি নির্বাচন ত্রুটি: $e';
  }

  @override
  String get editorunSeckileri => 'সম্পাদকের পছন্দ';

  @override
  String get begeniOrani => 'লাইক রেট';

  @override
  String get someChaptersInOriginal =>
      'অরিজিনাল সিরিজের গল্পের কিছু অধ্যায় লক করা থাকতে পারে। আপনি কয়েন খরচ করে তাদের আনলক করতে পারেন. আপনি যখন একটি লক করা অধ্যায় আলতো চাপবেন, প্রয়োজনীয় মুদ্রার পরিমাণ প্রদর্শিত হবে। আপনি যদি না করেন';

  @override
  String get kaderiniSec => 'আপনার ভাগ্য চয়ন করুন';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'বিজ্ঞপ্তি সংরক্ষণ ত্রুটি: $e';
  }

  @override
  String get yazarBulunamadi => 'লেখক পাওয়া যায়নি.';

  @override
  String get diplomatikBirSekildeCozum => 'কূটনৈতিকভাবে সমাধান করব';

  @override
  String userProfileSyncError(Object e) {
    return '❌ ব্যবহারকারীর প্রোফাইল সিঙ্ক ত্রুটি: $e';
  }

  @override
  String get hizliEmojiEkle => 'দ্রুত ইমোজি যোগ করুন:';

  @override
  String get latestversion => 'সর্বশেষ সংস্করণ';

  @override
  String get buKanalUygulamaIci => 'এই চ্যানেলটি অ্যাপ-মধ্যস্থ সতর্কতার জন্য।';

  @override
  String get kilicDogrudanVeGuclu => 'তলোয়ার - সরাসরি এবং শক্তিশালী';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ ব্যবহারকারীর প্রোফাইল লোড করার সময় ত্রুটি: $e';
  }

  @override
  String get suresiz => 'অনির্দিষ্টকালের জন্য';

  @override
  String get duyurular => 'ঘোষণা';

  @override
  String get bilinmeyenYazar => 'অজানা লেখক';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'আপনি আপনার প্রোফাইল পৃষ্ঠা বা এক্সপ্লোর বিভাগ থেকে পড়ার তালিকা তৈরি করতে পারেন। আপনি বিষয়ভিত্তিক তালিকা প্রস্তুত করতে পারেন এবং অন্যান্য ব্যবহারকারীদের সাথে ভাগ করতে পারেন (যেমন';

  @override
  String get gizliSehir => 'গোপন শহর';

  @override
  String get toUpdateYourUsername =>
      'আপনার ইউজারনেম, বায়ো, প্রোফাইল ফটো এবং কভার ইমেজ আপডেট করতে।';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount মুদ্রা';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'গাছ থেকে আসা অদ্ভুত শব্দ আপনাকে ভয় পায়। তুমি কি করবে?';

  @override
  String get kesfetCodex => 'আবিষ্কার করুন - কোডেক্স';

  @override
  String get cevriliyor => 'অনুবাদ করা হচ্ছে...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned কয়েন';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'মূল্য ($currencySym)';
  }

  @override
  String get grossCoins => 'স্থূল মুদ্রা';

  @override
  String get linkDeRedefinicoEnviado =>
      'ইমেলের জন্য পুনরায় সংজ্ঞা দেওয়ার লিঙ্ক। যাচাই বা স্প্যাম.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'প্রিয়জনদের সাথে একটি শান্তিপূর্ণ জীবন';

  @override
  String get immersifKaydirma => 'ইমারসিভ শিফট';

  @override
  String get platformPayi30 => 'প্ল্যাটফর্ম শেয়ার (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.প্রথম উপস্থিতি: $l10n';
  }

  @override
  String get issizSahil => 'নির্জন তীর';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'প্রোফাইল_পিক_$currentUserId';
  }

  @override
  String get kagit => '📄 কাগজ';

  @override
  String get ozetHizliAksiyon => 'সারাংশ এবং দ্রুত কর্ম';

  @override
  String get profilEkraninizda => 'আপনার প্রোফাইল স্ক্রিনে';

  @override
  String get enCokBegeniAlan => 'সবচেয়ে পছন্দ করা লেখক';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.কী প্রোফাইল$HiveCacheService';
  }

  @override
  String get topluMesaj => 'বাল্ক বার্তা';

  @override
  String get ask => '#ভালোবাসা';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - পরিচালনা - কোডেক্স';
  }

  @override
  String get silindi => ']!) (মোছা হয়েছে)';

  @override
  String get etkilesim => 'ইন্টারঅ্যাকশন';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - আবিষ্কার - কোডেক্স';
  }

  @override
  String get matchprofile => 'ম্যাচ প্রোফাইল';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'আপনার কোন প্রকাশিত গল্প নেই। চোদিও স্বাধীনভাবে';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'আপনি বোতামটি ব্যবহার করে আপনি যে কোনো লেখককে আমন্ত্রণ জানাতে পারেন।';

  @override
  String get platformOzeti => 'প্ল্যাটফর্মের সারাংশ';

  @override
  String get sessizOkumaOdasiSilent => 'সাইলেন্ট রিডিং রুম (নীরব লাউঞ্জ)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'হ্যালো, আমি $characterName এটা আমার কণ্ঠস্বর।';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'আপনি প্রোফাইল > সেটিংস > ভাষা বিভাগে তুর্কি, ইংরেজি বা অন্যান্য সমর্থিত ভাষার মধ্যে অ্যাপ্লিকেশনের ভাষা পরিবর্তন করতে পারেন।';

  @override
  String get kesifAkisi => 'ডিসকভারি স্ট্রীম';

  @override
  String get str14GunlukOkumaGrafigi => '14 দিনের পড়ার চার্ট';

  @override
  String get marsGunlukleri => 'মার্স ক্রনিকলস';

  @override
  String get ruscaRu => 'রাশিয়ান (RU)';

  @override
  String get str2534Yas => '25 - 34 বছর';

  @override
  String get sikSorulanSorular => 'প্রায়শই জিজ্ঞাসিত প্রশ্নাবলী';

  @override
  String get sicakKumlarVeUcsuz =>
      'উষ্ণ বালি এবং অন্তহীন সমুদ্র... দিগন্তে একটি সিলুয়েট আছে।';

  @override
  String get toplamOkunma => 'মোট পঠিত';

  @override
  String genderprofiledata(Object profileData) {
    return '- লিঙ্গ=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'লেখকের সাবস্ক্রাইব করতে, কোডেক্স মোবাইল অ্যাপ্লিকেশনের মাধ্যমে সাবস্ক্রাইব করুন।';

  @override
  String get tiktokKullaniciAdi => 'TikTok ব্যবহারকারীর নাম';

  @override
  String get kapali => 'বন্ধ';

  @override
  String get kapakResmiIcin169 =>
      'কভার চিত্রের জন্য, এটি সুপারিশ করা হয় যে আপনি 16:9 অনুপাত (ওয়াইডস্ক্রিন) (উদাহরণ: 1920x1080px) সহ একটি উচ্চ রেজোলিউশন ছবি চয়ন করুন৷';

  @override
  String get emelKadin => 'ইমেল (মহিলা)';

  @override
  String get esyazar => 'সহ-লেখক';

  @override
  String get profilepic => 'প্রোফাইলপিক';

  @override
  String failedToUpdateUser(Object e) {
    return 'CompleteProfileScreen এ ব্যবহারকারীর কাউন্টার আপডেট করতে ব্যর্থ হয়েছে: $e';
  }

  @override
  String get onYourProfileScreen => 'আপনার প্রোফাইল স্ক্রিনে, আলতো চাপুন';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'স্ট্রিমিং সুপারিশ: %$completionRate পাঠক বইটি শেষ পর্যন্ত পড়েছেন। আপনি প্রথম অধ্যায়ে ক্লিফহ্যাঞ্জার (কৌতুহল উপাদান) হার শক্তিশালী করতে পারেন।';
  }

  @override
  String get yeniEklenenler => 'নতুন যোগ করা হয়েছে';

  @override
  String get insiraSeuEmailPara =>
      'Insira seu e-mail para receber um link de redefinição.';

  @override
  String get authorsCanConvertA =>
      'লেখকরা তাদের লক করা অধ্যায় থেকে মুদ্রা আয়ের একটি অংশকে প্রকৃত অর্থে রূপান্তর করতে পারেন। আপনার ওয়ালেট স্ক্রীনে, আপনি আপনার মোট আয়, কর কর্তন এবং নেট আয় দেখতে পাবেন। একবার আপনি ন্যূনতম থ্রেশহোল্ডে পৌঁছে গেলে, আপনি একটি প্রত্যাহারের অনুরোধ জমা দিতে পারেন।';

  @override
  String get enCokYorumAlan => 'সর্বাধিক মন্তব্য সহ লেখক';

  @override
  String get abonelik => 'সাবস্ক্রিপশন';

  @override
  String get tekrarGonderSecondss => 'পুনরায় পাঠান (সেকেন্ড)';

  @override
  String get appleAppStoreGuvenli =>
      'অ্যাপল অ্যাপ স্টোর সিকিউর পেমেন্ট (স্টোরকিট)';

  @override
  String get cince => '🇨🇳 চীনা (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'অভিনন্দন! আপনি $widget.storyTitle-এর অফিসিয়াল অ্যাঞ্জেল ইনভেস্টর হয়ে গেছেন!';
  }

  @override
  String get okumakIcinGirisYapin => 'পড়তে লগইন করুন';

  @override
  String get yayindanAl => 'পুনরুদ্ধার করুন';

  @override
  String get oglu => 'পুত্র';

  @override
  String get stratejikOyunlarOynarim => 'আমি কৌশলগত খেলা খেলি';

  @override
  String tokenHatasiE(Object e) {
    return 'টোকেন ত্রুটি: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'প্রতিটি চরিত্রের জন্য একটি ভিন্ন ভয়েস চয়ন করুন। TTS পড়ার সময়, সংলাপগুলি স্বয়ংক্রিয়ভাবে জোড়া ভয়েসের সাথে পড়া হবে।';

  @override
  String get kizi => 'কন্যা';

  @override
  String get hazirDegradeTemalari => 'রেডি গ্রেডিয়েন্ট থিম';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.দৈর্ঘ্য অনুচ্ছেদ';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'লাইব্রেরি অপারেশন ত্রুটি: $e';
  }

  @override
  String get ayarlarCodex => 'সেটিংস - কোডেক্স';

  @override
  String get eYukselterekNetGelirinizi =>
      'বৃদ্ধি করে আপনার নেট আয় 60% বৃদ্ধি করুন';

  @override
  String get telifSecin => 'কপিরাইট নির্বাচন করুন';

  @override
  String get anaKategori => 'প্রধান বিভাগ';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.ম্যারাথন ওয়ার্ডস';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'উদাহরণ: নতুন পর্বগুলিতে 1 সপ্তাহের প্রথম দিকে অ্যাক্সেস, চরিত্রের নাম দেওয়ার অধিকার...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'বিনিময় হার প্রত্যাহার ত্রুটি: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'প্ল্যাটফর্ম ত্রুটি (সঙ্গীত): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: 15 সেকেন্ডের পরে আরম্ভ করার সময় শেষ হয়েছে৷';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'বিকল্পটি ব্যবহার করুন। আপনি যে ব্যবহারকারীদের অবরুদ্ধ করেছেন তাদের সেটিংস > অবরুদ্ধ ব্যবহারকারীদের পরিচালনা করা যেতে পারে৷';

  @override
  String get okunmaOrani => 'পড়ার হার';

  @override
  String get brutKazanc => 'মোট আয়';

  @override
  String get amerikaBirlesikDevletleri => 'মার্কিন যুক্তরাষ্ট্র';

  @override
  String get kullaniciAdinizi2Haftada =>
      'আপনি প্রতি 2 সপ্তাহে আপনার ব্যবহারকারীর নাম পরিবর্তন করতে পারেন। আপনি 2 সপ্তাহের মধ্যে আপনার পুরানো নাম ফিরে পেতে পারেন।';

  @override
  String get cormorantGaramond => 'করমোরেন্ট গ্যারামন্ড';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'বিজ্ঞপ্তি পরিষেবা ত্রুটি: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'ইমেল সফলভাবে যাচাই করা হয়েছে!';

  @override
  String get kufur2 => 'শপথ ২';

  @override
  String get telifHakki => 'কপিরাইট';

  @override
  String get konumSehir => 'অবস্থান / শহর';

  @override
  String get gorselYuklenemedi => 'ছবি লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'এখনও কোন পর্ব প্রকাশিত বা রেকর্ড করা হয়েছে';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: চেক প্রয়োজনীয়তা ব্যর্থ হয়েছে বা সময় শেষ হয়েছে: $e';
  }

  @override
  String get tartismalarCodex => 'আলোচনা - কোডেক্স';

  @override
  String get yazarlikAraclari => 'লেখার সরঞ্জাম';

  @override
  String get kapi => 'দরজা';

  @override
  String get birArkadasinSeniHayal =>
      'একজন বন্ধু আপনাকে হতাশ করেছে। যাই হোক না কেন?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'পাঠকের পছন্দের উপর নির্ভর করে 2টি ভিন্ন শেষ লিখুন।';

  @override
  String get coinSales => 'মুদ্রা ও বিক্রয়';

  @override
  String get ucretsizEser => 'বিনামূল্যে কাজ';

  @override
  String hataOlustuE1(Object e) {
    return 'ত্রুটি ঘটেছে: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'পরে আবার দেখা হবে! 👋';

  @override
  String get iletisim => 'যোগাযোগ';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'ফটো আপলোড ত্রুটি: $e';
  }

  @override
  String get telifHakkiLisansi => 'কপিরাইট লাইসেন্স';

  @override
  String get muzikBittiVeDurdu => 'গান শেষ হয়ে থেমে গেল।';

  @override
  String get altMenudeki => 'সাবমেনুতে';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'লিঙ্ক zum Zurücksetzen একটি ইমেল gesendet. Bitte স্প্যাম-অর্ডনার prüfen.';

  @override
  String get bilinmeyenKullanici => 'অজানা ব্যবহারকারী';

  @override
  String get seninleEtkilesimeGecti => 'আপনার সাথে যোগাযোগ';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'তারিখ: $formatDate(ডেটা[';
  }

  @override
  String get str1317Yas => '13 - 17 বছর';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'আপনি বোতামে ক্লিক করে গল্পটি আপনার লাইব্রেরিতে যোগ করতে পারেন। আপনার লাইব্রেরি দুটি অংশ নিয়ে গঠিত: পড়ার তালিকা (গল্পগুলি আপনি সংরক্ষণ করেছেন) এবং ডাউনলোডগুলি (গল্পগুলি আপনি অফলাইনে পড়ার জন্য ডাউনলোড করেছেন)।';

  @override
  String get paraCekmeTalepleri => 'প্রত্যাহারের অনুরোধ';

  @override
  String get silver1 => 'সিলভার';

  @override
  String get basliksiz => 'শিরোনামহীন';

  @override
  String get enCokBegenilenler => 'সবচেয়ে ভালো লেগেছে';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'স্টোরের ত্রুটি: $response.error';
  }

  @override
  String get tanitimlar => '🎬 প্রচার';

  @override
  String get ortakYazarAraEkle => 'অনুসন্ধান করুন এবং সহ-লেখক যোগ করুন';

  @override
  String get yazarlikStudyosu => 'লেখার স্টুডিও';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'কূটনৈতিকভাবে পরিস্থিতি সমাধানের চেষ্টা করব।';

  @override
  String get ozelLinkBasligi => 'কাস্টম লিঙ্ক শিরোনাম';

  @override
  String get okuyucuReaksiyonlariDuygu => 'পাঠকের প্রতিক্রিয়া (আবেগ)';

  @override
  String profileInitErrorE(Object e) {
    return 'প্রোফাইল init ত্রুটি: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'স্পনসরশিপ প্রক্রিয়া সম্পন্ন করা যায়নি. অপর্যাপ্ত তহবিল থাকতে পারে।';

  @override
  String get hikayeyiYayinla => 'গল্পটি প্রকাশ করুন';

  @override
  String durdurmaHatasiE(Object e) {
    return 'স্টপ ত্রুটি: $e';
  }

  @override
  String get yazarTavsiyesi => 'লেখকের সুপারিশ';

  @override
  String get henuzBirOrtakYazar => 'কোন সহ-লেখক এখনো যোগ করা হয়নি.';

  @override
  String get abonelikAppStoreUzerinden =>
      'সাবস্ক্রিপশন অ্যাপ স্টোরের মাধ্যমে পরিচালিত হয়। মেয়াদ শেষ হওয়ার কমপক্ষে 24 ঘন্টা আগে বাতিল না হলে এটি স্বয়ংক্রিয়ভাবে পুনর্নবীকরণ হবে।';

  @override
  String get maraton => 'ম্যারাথন';

  @override
  String get characterdescription => 'চরিত্রের বর্ণনা';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'চরিত্রটি কি পুরানো দুর্গে প্রবেশ করবে নাকি বনে পালিয়ে যাবে?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'প্রথম বার্তা পাঠিয়ে কথোপকথন শুরু করুন!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'ঘুমের আগে নিমগ্ন রহস্য ও থ্রিলার গল্প';

  @override
  String get yayinlananHikayeler => 'প্রকাশিত গল্প';

  @override
  String get newprofileimage => 'নতুন প্রোফাইল ইমেজ';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'ধাপ $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'বিকল্পটি ব্যবহার করুন। আপনার উদ্ধৃতি গল্পের কভারের সাথে একটি আড়ম্বরপূর্ণ ভিজ্যুয়াল হিসাবে তৈরি করা হবে এবং আপনি এটি সোশ্যাল মিডিয়াতে ভাগ করতে পারেন।';

  @override
  String get cokDilliDuyuruSistemi => 'বহুভাষিক ঘোষণা ব্যবস্থা';

  @override
  String get okumaDeneyiminiziBirUst =>
      'আপনার পড়ার অভিজ্ঞতাকে পরবর্তী স্তরে নিয়ে যান';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories গল্প • $stories(অনুসরণকারী) অনুসরণকারী';
  }

  @override
  String get hizliAtlanan => '⚡ দ্রুত এড়িয়ে যান';

  @override
  String get profilCodex => 'প্রোফাইল - কোডেক্স';

  @override
  String get estetikOkumaTemalariPastel =>
      'নান্দনিক রিডিং থিম এবং প্যাস্টেল মোড';

  @override
  String usernameprofiledata(Object profileData) {
    return '- ব্যবহারকারীর নাম=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'কাজের মূল্য নির্ধারণের সেটিংস';

  @override
  String get askinBinbirTonu => 'এ থাউজেন্ড শেডস অফ লাভ';

  @override
  String get fransizcaFr => 'ফরাসি (FR)';

  @override
  String get kaldir => 'সরান';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] শোকেস: $lang / 5';
  }

  @override
  String get premiumprovider => 'প্রিমিয়াম প্রদানকারী';

  @override
  String get secenekA => 'বিকল্প A';

  @override
  String get incele => 'পর্যালোচনা';

  @override
  String get enviamosUmLinkDe =>
      'ইমেলের জন্য যাচাইকরণের লিঙ্কটি ব্যবহার করুন। এন্ট্রাডা (ই পাস্তা ডি স্প্যাম) এবং কোন লিঙ্ক যাচাই করুন.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'আলোচনা হল একটি ফোরাম এলাকা যেখানে সম্প্রদায়ের সদস্যরা গল্প বা সাধারণ বিষয় সম্পর্কে পোস্ট করতে পারেন। আপনি পোস্ট তৈরি করতে পারেন, মন্তব্য করতে পারেন, পছন্দ করতে পারেন এবং অন্যদের পোস্টে যোগ দিতে পারেন।';

  @override
  String get haftaninEnIyileri => 'সপ্তাহের সেরা';

  @override
  String get acikTema => 'থিম খুলুন';

  @override
  String get turkiye => 'তুরস্ক';

  @override
  String get sesli => 'জোরে';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'আপনি ভেবেছিলেন আপনি আটকা পড়েছেন, কিন্তু আপনি নিজেকে একটি উন্নত ভূগর্ভস্থ শহরে খুঁজে পেয়েছেন...';

  @override
  String get ispremiumonly => 'শুধুমাত্র প্রিমিয়াম';

  @override
  String get enAktifAksam => 'সর্বাধিক সক্রিয়: সন্ধ্যা';

  @override
  String get gezinmekIcinYonTuslari => 'নেভিগেট করার জন্য তীর কী/স্পেসবার';

  @override
  String get narrationBasariylaYuklendi => 'বর্ণনা সফলভাবে আপলোড করা হয়েছে!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/${currentUserId_}_P1X__.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'ছবি নির্বাচন ত্রুটি: $e';
  }

  @override
  String get topluSistemMesaji1 => 'বাল্ক সিস্টেম বার্তা';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'অনুচ্ছেদ।$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'টাইম ট্রাভেল';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'কনফিগ শোনার ত্রুটি: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'মার্কার যোগ করা হয়েছে: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [ডায়াগনস্টিক] প্রোফাইল চেক র‍্যাপার -> রিটার্নিং লোডিং স্ক্যাফোল্ড';

  @override
  String get kullaniciDilDagilimi => '🌐 ব্যবহারকারীর ভাষা বন্টন';

  @override
  String get hikayeninBirSonrakiBolumunde => 'গল্পে এরপর কি হবে?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'আপনি লেখক সাবস্ক্রিপশন সিস্টেমে যোগ দিতে পারেন এবং আপনার পাঠকদের কাছ থেকে সমর্থন পেতে আপনার আবেদন জমা দিতে পারেন। আপনার আবেদন প্রশাসকদের দ্বারা পর্যালোচনা করা হবে.';

  @override
  String get bagimsizCody => 'স্বাধীন কোডি';

  @override
  String konumHatasiE(Object e) {
    return 'অবস্থান ত্রুটি: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'তাপ মানচিত্রের জন্য এখনও কোন বিভাগ প্রকাশিত হয়নি।';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'পাসওয়ার্ড রিসেট লিঙ্ক ইমেল পাঠানো হয়েছে. আপনার ইনবক্স এবং স্প্যাম ফোল্ডার চেক করুন.';

  @override
  String get yazmayaDevamEtmekIcin => 'লেখা চালিয়ে যেতে ক্লিক করুন';

  @override
  String get yorumunuBegendi => 'আপনার মন্তব্য পছন্দ হয়েছে.';

  @override
  String get studyoAraclari => 'স্টুডিও টুলস';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'অন্ধকার আসছে, আপনাকে প্রস্তুত থাকতে হবে।';

  @override
  String get turkce => '🇹🇷 তুর্কি';

  @override
  String get yeniKoleksiyonOlustur => 'নতুন সংগ্রহ তৈরি করুন';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'অভিনন্দন! তুমি হারিয়ে যাওয়া ধন বনের গভীরে খুঁজে পেয়ে ধনী হয়েছ।';

  @override
  String get yazarAbonesi => 'লেখক গ্রাহক';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'আপনি যে ব্যবহারকারীকে ব্লক করতে চান তার প্রোফাইল পৃষ্ঠায় যান এবং মেনু থেকে';

  @override
  String get ozelLinkUrl => 'কাস্টম লিঙ্ক URL';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'লাইব্রেরি চেক ত্রুটি: $e';
  }

  @override
  String get str1Bolum1 => 'পার্ট 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Firebase আরম্ভ করতে ব্যর্থ হয়েছে - প্রমাণীকরণ এড়িয়ে যাচ্ছে';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] আপনার পোস্ট উদ্ধৃত করেছেন: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'মধ্যস্থতাকারী - সবাই সুখী হোক';

  @override
  String get turkceAhmetemel => 'তুর্কি (আহমেত/এমেল)';

  @override
  String get codexKullanimKosullariVe =>
      'কোডেক্স ব্যবহারের শর্তাবলী এবং সম্প্রদায় নির্দেশিকা।';

  @override
  String get coinGelir => 'মুদ্রা ও আয়';

  @override
  String get devamEtmekIcinRecord => 'চালিয়ে যেতে রেকর্ড করুন।';

  @override
  String get hazirlaniyor => 'প্রস্তুত হচ্ছে...';

  @override
  String get moderasyonBasvuru => 'মডারেশন এবং আবেদন';

  @override
  String get codexAiLetsYou =>
      'কোডেক্স এআই আপনাকে কৃত্রিম বুদ্ধিমত্তা ব্যবহার করে গল্পের চরিত্রের সাথে চ্যাট করতে দেয়। AI মডেল (Codex AI 2B) সম্পূর্ণরূপে আপনার ডিভাইসে চলে, কোনো ইন্টারনেটের প্রয়োজন হয় না এবং আপনার ডেটা কখনই আপনার ফোন থেকে যায় না। গল্পের বিস্তারিত পৃষ্ঠা থেকে অক্ষর চ্যাট অ্যাক্সেস করুন।';

  @override
  String get iniKesfet => 'আবিষ্কার করুন';

  @override
  String get platformIstatistikleri => 'প্ল্যাটফর্ম পরিসংখ্যান';

  @override
  String get charactername => 'চরিত্রের নাম';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'স্থায়ীভাবে আপনার অ্যাকাউন্ট মুছে ফেলুন. এই ক্রিয়াটি পূর্বাবস্থায় ফেরানো যাবে না৷';

  @override
  String get sadeceAbonelerIcin => 'শুধুমাত্র গ্রাহকদের জন্য';

  @override
  String get buyuBilgiGuctur => 'জাদু - জ্ঞানই শক্তি';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'অরিজিনাল সিরিজের গল্পের কিছু অধ্যায় লক করা থাকতে পারে। আপনি কয়েন খরচ করে এই বিভাগগুলি খুলতে পারেন। আপনি যখন একটি লক করা বিভাগে ক্লিক করেন, তখন প্রয়োজনীয় পরিমাণ কয়েন দেখানো হয়। আপনার যদি পর্যাপ্ত তহবিল না থাকে তবে কয়েন স্টোরে যান\\';

  @override
  String get ilgiAlanlariTurler => 'আগ্রহ এবং ধরন';

  @override
  String get ozelAbonelikSistemiIle =>
      'একটি বিশেষ সাবস্ক্রিপশন সিস্টেম দিয়ে আয় উপার্জন শুরু করুন।';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — কোডেক্স দিয়ে তৈরি';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'মোট $sortedEntries.দৈর্ঘ্য ভিন্ন ভাষা';
  }

  @override
  String get firstappearance => 'প্রথম উপস্থিতি';

  @override
  String get kalabaliklaraIlhamVerdigini => 'জনতা অনুপ্রাণিত';

  @override
  String get toplamOkunma1 => 'মোট পঠিত';

  @override
  String get secenekEklenmemisYolKesik => 'কোন বিকল্প যোগ করা হয়নি (মৃত শেষ)';

  @override
  String get oGeceSokakLambalari1 =>
      'সেই রাতে রাস্তার বাতি নিভেনি। কিন্তু অন্ধকার আগের চেয়ে তীব্র ছিল।';

  @override
  String get ask1 => 'প্রেম';

  @override
  String get hikayenizeCarpiciBirIsim => 'আপনার গল্প একটি আকর্ষণীয় নাম দিন';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return '$userName এর জন্য বিশেষ বার্তা';
  }

  @override
  String get henuzBirBolumYok => 'এখনও কোন অধ্যায় আছে';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.আরবি';
  }

  @override
  String get mesajlarCodex => 'বার্তা - কোডেক্স';

  @override
  String get kullaniciAdiHandle => 'ব্যবহারকারীর নাম (@হ্যান্ডেল)';

  @override
  String get appStoreUzerinden => 'অ্যাপ স্টোরের মাধ্যমে';

  @override
  String get anaKarakterler => 'প্রধান চরিত্র';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost Coin';
  }

  @override
  String get baslik => 'শিরোনাম *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'লেখক সবচেয়ে বেশি ভোট নিয়ে বিকল্প অনুযায়ী পরবর্তী অধ্যায় লিখবেন! ($poll.মোট ভোট দেওয়া হয়েছে)';
  }

  @override
  String get efektlerUygulaniyor => 'প্রভাব প্রয়োগ করা হয়...';

  @override
  String get muzikManuelOlarakDurduruldu => 'গান ম্যানুয়ালি বন্ধ হয়ে গেল।';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'একটি সংক্ষিপ্ত বিবরণ লিখুন যা পাঠকদের আকৃষ্ট করবে। এটি আপনার গল্পের শোকেস পাঠ্য...';

  @override
  String get hikayeTaslagaAlindi => 'গল্প খসড়া';

  @override
  String hataEmessage(Object e) {
    return 'ত্রুটি: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(ইঞ্জিন শুরু হতে ব্যর্থ হয়েছে)';

  @override
  String get icgudumeGuvenirim => 'আমি আমার প্রবৃত্তি বিশ্বাস';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return '$coinCost কয়েন দিয়ে আনলক করুন';
  }

  @override
  String get kahramaninZihninden => 'নায়কের মন থেকে';

  @override
  String get enCokOkunanlar => 'সবচেয়ে পড়া';

  @override
  String get birKullanici => 'একজন ব্যবহারকারী';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'হ্যাঁ! একজন লেখক হিসেবে, আপনি আপনার অধ্যায়ে ভয়েস নোট যোগ করতে পারেন। পাঠকরা অধ্যায়টি পড়ার সময় লেখকের ভয়েস নোট শুনতে পারেন। এই বৈশিষ্ট্য পাঠক-লেখক বন্ধনকে মজবুত করে।';

  @override
  String get fransizcaFrancais => '🇫🇷 ফরাসি (ফ্রান্সেস)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'কনফিগার লোড ত্রুটি: $e';
  }

  @override
  String get populerYazarlar => 'জনপ্রিয় লেখক';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'নতুন কথাসাহিত্য, সরাসরি অধ্যায় লিখুন এবং আপনার পাঠক বৃদ্ধি করুন।';

  @override
  String yorumHatasiE(Object e) {
    return 'মন্তব্য ত্রুটি: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'আবেগপূর্ণ ভালবাসা, অবিস্মরণীয় এনকাউন্টার এবং তীব্র আবেগ';

  @override
  String get premiumOnly => 'শুধুমাত্র প্রিমিয়াম';

  @override
  String get seniEnIyiTanimlayan =>
      'কোন বৈশিষ্ট্য আপনাকে সবচেয়ে ভাল সংজ্ঞায়িত করে?';

  @override
  String get uyeliginizAktif => 'আপনার সদস্যপদ সক্রিয়';

  @override
  String get cografiKonum => 'ভৌগলিক অবস্থান';

  @override
  String get kararNoktasi => 'ডিসিশন পয়েন্ট';

  @override
  String get example1WeekEarly =>
      'উদাহরণ: অধ্যায়গুলিতে 1 সপ্তাহের আগে অ্যাক্সেস, চরিত্রের নামকরণের অধিকার...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'মেসেজিং শুরু করতে বা একটি নতুন কথোপকথন খুলতে বাম প্যানেলটি ব্যবহার করুন৷';

  @override
  String get editorunVitrini => 'সম্পাদকের শোকেস';

  @override
  String get paylastiginBirSeyiBegendi => 'আপনার শেয়ার করা কিছু পছন্দ হয়েছে';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'আপনি এই ব্যবহারকারীর সাথে যোগাযোগ করতে পারবেন না৷';

  @override
  String get str0Coin => ']?? 0 কয়েন';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count ব্যবহারকারী (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'সাহায্যের জন্য কল';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'জাদুকরী রাজ্য, ড্রাগন এবং কিংবদন্তি ভ্রমণ';

  @override
  String get bolumBitirmeOrani => 'বিভাগ সমাপ্তির হার';

  @override
  String get yetersiz => 'অপর্যাপ্ত';

  @override
  String get alintiBegeni => 'উদ্ধৃতি/লাইক';

  @override
  String get sonAktiviteler => 'সাম্প্রতিক কার্যকলাপ';

  @override
  String get codexOrijinal => 'কোডেক্স অরিজিনাল';

  @override
  String get ingiltere => 'ইংল্যান্ড';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'একটি যাচাইকৃত লেখক ব্যাজ পেয়ে আপনার বিশ্বাসযোগ্যতা বাড়ান।';

  @override
  String get gunlukOkuma => 'দৈনিক পড়া';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'অ্যাপে ব্যবহারকারীদের আকৃষ্ট করতে ইমোজির মাধ্যমে আকর্ষণীয় বিজ্ঞপ্তি পাঠান।';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'বিভাগের শেষে একটি পোল যোগ করুন যেখানে পাঠকরা ভোট দিতে পারবেন।';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'পাঠ্য নিষ্কাশন ত্রুটি: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'আউটপুট ত্রুটি: $e';
  }

  @override
  String get yasDagilimi => '🎂 বয়স বন্টন';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'আয়ের পরামর্শ: আপনার রূপান্তর হার $conversionRate.toStringAsFixed(1)%! প্রতি পর্বের মুদ্রা খরচ: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'প্রিমিয়াম স্থিতি পরীক্ষা ব্যর্থ হয়েছে: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 GENDER ডিস্ট্রিবিউশন';

  @override
  String get birKullanici1 => 'একজন ব্যবহারকারী';

  @override
  String get henuzBirMesajlasmaGecmisi => 'এখনও কোন মেসেজিং ইতিহাস নেই.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM শ্রোতা ত্রুটি: $e';
  }

  @override
  String get normalBolumUcreti => 'সাধারণ সেকশন ফি';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'গল্পের বর্ণনা এখনো যোগ করা হয়নি।';

  @override
  String get sesNetlestirme => 'ভয়েস স্পষ্টীকরণ';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'কভার ছবি নির্বাচন ত্রুটি: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.দৈর্ঘ্য সংগ্রহে যোগ করুন';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name পাঠানো হয়েছে!';
  }

  @override
  String get seviyeAtladin => 'আপনি লেভেল আপ! 🎉';

  @override
  String get birGruptaHangiRolu => 'আপনি একটি গ্রুপে কি ভূমিকা পালন করেন?';

  @override
  String get finansMagaza => 'অর্থ ও দোকান';

  @override
  String get sagUstMenudekiCekmece1 =>
      'আপনি উপরের ডানদিকের মেনুতে ড্রয়ার মেনু থেকে থিম টগল সুইচ ব্যবহার করে নাইট মোড এবং ডে মোডের মধ্যে স্যুইচ করতে পারেন।';

  @override
  String get enCokTakipciliYazarlar => 'সর্বাধিক অনুসরণ করা লেখক';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(প্রসঙ্গ)!.অনুচ্ছেদ $AppLocalizations! + 1 - $AppLocalizations.of(প্রসঙ্গ)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'তিনি তার অংশ উপহার দিয়েছেন!';

  @override
  String get firtinaHerSeyiYok =>
      'ঝড় সবকিছু ধ্বংস করে দিয়েছে। আপনি এখন এই দ্বীপের নতুন শাসক...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'কোডেক্স অ্যাপে এই দুর্দান্ত ইন্টারেক্টিভ গল্পটি পড়ুন: $storyTitle';
  }

  @override
  String get akisKayip => 'প্রবাহ ও ক্ষতি';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'ট্রেন্ড আনয়ন ত্রুটি: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis => 'এখনো কোন জীবনী যোগ করা হয়নি.';

  @override
  String get coinprice => 'মুদ্রার মূল্য';

  @override
  String get sonYildizGemisi => 'দ্য লাস্ট স্টারশিপ';

  @override
  String get iyiBirBaslikVe =>
      'একটি ভাল শিরোনাম এবং সারাংশ আপনার পাঠককে 60% বেশি আকর্ষণ করে। সংক্ষিপ্ত এবং আকর্ষক লিখুন.';

  @override
  String get profileimg => 'প্রোফাইলআইএমজি';

  @override
  String get ozgurluk => 'স্বাধীনতা';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'আপনি চলে গেলে, আপনার নিবন্ধন মুছে ফেলা হবে. আপনি কি নিশ্চিত?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'বিশেষ প্রিমিয়াম ব্যাজ আপনার প্রোফাইল এবং মন্তব্যে প্রদর্শিত হবে।';

  @override
  String get isvicre => 'সুইজারল্যান্ড';

  @override
  String bolumDocid(Object doc) {
    return 'বিভাগ $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'সর্বাধিক মন্তব্য';

  @override
  String get kizilGezegendeYasaminIlk => 'লাল গ্রহে জীবনের প্রথম ধাপ।';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'চ্যাট তৈরির ত্রুটি: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'এই অঞ্চল সম্পর্কে এখনও কোন বিস্তারিত ক্রনিকল বা ব্যাখ্যা নেই।';

  @override
  String get yukle => 'আপলোড করুন';

  @override
  String get efsaneOlarakHatirlananBir =>
      'কিংবদন্তি হিসাবে স্মরণীয় একজন নায়কের সাথে';

  @override
  String get hataOlustu1 => 'ত্রুটি ঘটেছে:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'আপনি স্ক্র্যাচ থেকে শুরু করতে পারেন বা আমাদের রেডিমেড টেমপ্লেট ব্যবহার করে সেকেন্ডের মধ্যে আপনার গল্প সেট আপ করতে পারেন।';

  @override
  String get girisYapKayitOl => 'লগইন/সাইন আপ করুন';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'অগ্রভাগে বার্তা গৃহীত হয়েছে: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'রুমের নাম পরিবর্তন করুন';

  @override
  String get onemliBilgilendirme => '⚠️ গুরুত্বপূর্ণ তথ্য';

  @override
  String get isimsizDugum => 'শিরোনামহীন নোড';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 মাস আগে';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'আপনার অ্যাকাউন্টের পাসওয়ার্ড নিরাপদে আপডেট করুন।';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'আপনার এখনও কোনো পড়ার ইতিহাস নেই।\\nএকটি গল্প পড়া শুরু করুন!';

  @override
  String bolumI11(Object i) {
    return 'বিভাগ $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'ঝুঁকিপূর্ণ পরিত্যাগ পয়েন্ট';

  @override
  String get gizliGucSessizceHallederim =>
      'লুকানো শক্তি - আমি এটি নিঃশব্দে হ্যান্ডেল';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'চোখ খুললেই অচেনা দ্বীপে আবিস্কার হয়। তোমার সামনে দুটি পথ আছে...';

  @override
  String hosGeldinUsername(String userName) {
    return 'স্বাগতম, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google লগইন ত্রুটি: $e';
  }

  @override
  String get cikVeSil => 'প্রস্থান করুন এবং মুছুন';

  @override
  String get codexIkiAnaHikaye =>
      'কোডেক্স দুটি প্রধান গল্পের ফর্ম্যাট অফার করে:\\n\\n• সাধারণ গল্প: ঐতিহ্যগত বইয়ের শৈলীতে অধ্যায় লেখা।\\n• চ্যাট স্টোরি: মেসেজিং ফরম্যাটে গল্প বলা (WhatsApp-স্টাইলের সংলাপ)।\\n\\nআপনি উভয় ফর্ম্যাটেই অধ্যায় যোগ, সম্পাদনা এবং প্রকাশ করতে পারেন।';

  @override
  String get codexPremiumMonthlySubscription =>
      'কোডেক্স প্রিমিয়াম মাসিক সদস্যতা প্রদান করে:\\n\\n• বিজ্ঞাপন-মুক্ত অভিজ্ঞতা\\n• প্রতি মাসে 45টি কোডেক্স কয়েন\\n• আপনার প্রোফাইল এবং মন্তব্যগুলিতে এক্সক্লুসিভ প্রিমিয়াম ব্যাজ\\n\\nসাবস্ক্রিপশন Google Play এর মাধ্যমে পরিচালিত হয়।';

  @override
  String get twitterXKullaniciAdi => 'টুইটার/এক্স ব্যবহারকারীর নাম';

  @override
  String get bolumSayisi => 'পর্বের সংখ্যা';

  @override
  String get kitaplikta => 'লাইব্রেরিতে';

  @override
  String get okurunYapabilecegi2Farkli =>
      'পাঠক নিতে পারেন এমন 2টি ভিন্ন সিদ্ধান্তের তালিকা করুন।';

  @override
  String get yazarOnaylariMaviTik => 'লেখক অনুমোদন (নীল টিক)';

  @override
  String get yayinlananHikaye => 'প্রকাশিত গল্প';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'যারা অ্যাপ্লিকেশন খোলেন তাদের জন্য একটি বিশেষ ঘোষণা দেখানোর জন্য উপরে ক্লিক করুন।';

  @override
  String get yayinlaniyor => 'প্রকাশ করা হচ্ছে...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price মুদ্রা/মাস';
  }

  @override
  String get farkliHesaplaGirisYap =>
      'ভিন্ন অ্যাকাউন্ট দিয়ে লগ ইন/লগ আউট করুন';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'এই বার্তাটি ব্যতিক্রম ছাড়াই প্ল্যাটফর্মের সমস্ত ব্যবহারকারীদের কাছে পাঠানো হবে। সাবধানে ব্যবহার করুন.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'সময় ফুরিয়ে আসছে। আমরা কি সত্য খুঁজে পাব?';

  @override
  String get yazarStudyosu1 => 'লেখক স্টুডিও';

  @override
  String get secki => 'নির্বাচন';

  @override
  String get danismanPlanYaparim => 'পরামর্শদাতা - আমি পরিকল্পনা করি';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'আমি যখন মহাবিশ্বের শেষ প্রান্তে দাঁড়ালাম, তখন আর ফিরে তাকানোর কিছু বাকি ছিল না। শুধু একটি ফিসফিস এবং একটি উজ্জ্বল স্মৃতি.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'ভয়েস মেমো আপলোড ত্রুটি: $e';
  }

  @override
  String get herTurluSoruVe => 'কোন প্রশ্ন এবং পরামর্শ জন্য';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'হালকা বৃষ্টি এবং লোফির ছন্দে পাঠকদের সাথে শান্ত ঘরে';

  @override
  String get profilCodex1 => '- প্রোফাইল - কোডেক্স';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'সঙ্গীত প্লেব্যাক ত্রুটি: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'অধ্যায় সম্পর্কে একটি মন্তব্য লিখতে পড়ার স্ক্রিনের নীচে মন্তব্য আইকনে আলতো চাপুন। আপনি সেই নির্দিষ্ট বিভাগে সরাসরি একটি ইনলাইন মন্তব্য করতে একটি অনুচ্ছেদ নির্বাচন করতে পারেন।';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'গতকাল $DateFormat.Hm(.format(date)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 চোখের বিশ্রাম (নীল আলো ফিল্টার)';

  @override
  String get podcastTarzi => 'পডকাস্ট শৈলী';

  @override
  String get tumHikayeler => 'সব গল্প';

  @override
  String get baslangic => 'শুরু করুন';

  @override
  String get kararAnketiEkle => 'ডিসিশন সার্ভে যোগ করুন';

  @override
  String get buttonInTheBottom =>
      'একটি নতুন গল্প তৈরি করতে নীচের মেনুতে বোতাম। একটি শিরোনাম, কভার চিত্র, বিভাগ, ট্যাগ এবং চরিত্রের তথ্য যোগ করুন। তারপর এর মধ্যে বেছে নিন';

  @override
  String get dileGoreBildirimGonder => 'ভাষা দ্বারা বিজ্ঞপ্তি পাঠান';

  @override
  String get anaSayfadaVeyaKesfet =>
      'হোম পেজে বা এক্সপ্লোর বিভাগে একটি গল্পে ক্লিক করুন। গল্পের বিস্তারিত পাতায়';

  @override
  String get oGeceSokakLambalari2 =>
      'সেই রাতে রাস্তার বাতি নিভেনি। কিন্তু অন্ধকার আগের চেয়ে তীব্র ছিল...';

  @override
  String get interaktif => 'ইন্টারেক্টিভ';

  @override
  String get codexYazari => 'কোডেক্স লেখক';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: সোয়াইপ পড়ার ত্রুটি (নিয়মগুলি পরীক্ষা করুন): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'এই লেখকের সদস্যতা নেওয়ার মাধ্যমে, আপনি একচেটিয়া পর্ব, পর্দার পিছনের বিষয়বস্তু এবং লেখক সম্প্রদায়ের বিশেষাধিকারগুলিতে অ্যাক্সেস পান৷';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.ঘন্টা আগে';
  }

  @override
  String get comez => 'নবীন';

  @override
  String get introduceTuCorreoPara =>
      'প্রবর্তন করুন tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'ভাষা দ্বারা বিজ্ঞপ্তি';

  @override
  String get topluAlimdaBolumUcreti => 'বাল্ক ক্রয়ের জন্য বিভাগ ফি';

  @override
  String get fotograf => 'ফটো';

  @override
  String get donusumOrani => 'রূপান্তর হার';

  @override
  String get kategoriSecin => 'বিভাগ নির্বাচন করুন';

  @override
  String get netGelirYazaraKalan => 'নিট আয় (লেখকের কাছে অবশিষ্ট)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'অডিও বর্ণনা সহ অধ্যায়ে, একটি প্রিমিয়াম অডিও প্লেয়ার খোলে। এটি কারাওকে-স্টাইলের পাঠ্য ট্র্যাকিং, ইকুয়ালাইজার, বুকমার্কিং, গতি নিয়ন্ত্রণ, স্লিপ টাইমার এবং ডাউনলোডের মতো বৈশিষ্ট্যগুলি অফার করে।';

  @override
  String get geceOkumalari => 'নাইট রিডিং';

  @override
  String get ahmetYilmaz => 'আহমেত ইলমাজ';

  @override
  String get anExclusiveBadgeAppears =>
      'আপনার প্রোফাইল এবং মন্তব্যে একটি এক্সক্লুসিভ ব্যাজ প্রদর্শিত হবে৷';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'এই গল্প বিনামূল্যে. কয়েন উপার্জন শুরু করতে সেটিংসে মূল্যের বিকল্প পরিবর্তন করুন।';

  @override
  String get kullaniciDuzeltildi => '] ব্যবহারকারী সংশোধন করা হয়েছে।';

  @override
  String get buradaHerSeyGorundugunden =>
      'এখানে সবকিছু যা মনে হয় তার চেয়ে অনেক আলাদা...';

  @override
  String get genelBakis => 'ওভারভিউ';

  @override
  String countKisi(int count) {
    return '$count মানুষ';
  }

  @override
  String hataE1(Object e) {
    return 'ত্রুটি: $e';
  }

  @override
  String get secenekB => 'বিকল্প বি';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:বললেন|সে জিজ্ঞেস করল|চিৎকার করে|ফিসফিস করে বলল)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] কোডেক্স কয়েন';

  @override
  String get codexCoinsAreThe =>
      'কোডেক্স কয়েন হল অ্যাপ-মধ্যস্থ ভার্চুয়াল মুদ্রা। আপনি এগুলোর মাধ্যমে উপার্জন করতে পারেন:\\n\\n• দৈনিক লগইন\\n• গল্প পড়া\\n• ছেড়ে যাওয়া\\n• অর্জন ব্যাজ অর্জন\\n• লিডারবোর্ডে উচ্চ র‍্যাঙ্কিং\\n\\nআপনি Google Play এর মাধ্যমে কয়েন স্টোর থেকে কয়েনও কিনতে পারেন।';

  @override
  String get yonetDuzenle => 'পরিচালনা এবং সম্পাদনা করুন';

  @override
  String get sonSoruSeninHikyen =>
      'শেষ প্রশ্ন: আপনার গল্প কিভাবে শেষ হওয়া উচিত?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'আপনি বোতাম টিপে পড়া শুরু করতে পারেন। রিডিং স্ক্রিনে আপনি টেক্সট সাইজ, ফন্ট, লাইন স্পেসিং এবং রিডিং থিম (হালকা, গাঢ়, সেপিয়া, পেপার) পরিবর্তন করতে পারেন।';

  @override
  String get tamamlandi1 => 'সম্পন্ন';

  @override
  String get takipciler => 'অনুসারী';

  @override
  String get dugum => 'নোড';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'আপনার নিজের গল্প লিখতে, সম্প্রদায়ের সাথে আলোচনা করতে এবং আরও অনেক কিছু করতে আমাদের সাথে যোগ দিন।';

  @override
  String get premiumEserinizBulunmuyor => 'আপনি একটি প্রিমিয়াম কাজ নেই';

  @override
  String get huzun => '#দুঃখ';

  @override
  String get buyukSavaslarVeZaferler => 'মহান যুদ্ধ এবং বিজয়';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [ডায়াগনিস্টিক] প্রোফাইল চেক র‍্যাপার -> সম্পূর্ণ প্রোফাইল স্ক্রীন ফেরানো';

  @override
  String get takipEt => 'অনুসরণ করুন';

  @override
  String get noPremiumStoriesYet => 'এখনো কোনো প্রিমিয়াম গল্প নেই';

  @override
  String get turkceTr => 'তুর্কি (TR)';

  @override
  String get islemler => 'লেনদেন';

  @override
  String get dengeliOkuma => 'ভারসাম্যপূর্ণ পড়া';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'অতীতের ছায়া আমাদের অনুসরণ করে...';

  @override
  String get ortKalmaSuresi => 'গড় থাকার দৈর্ঘ্য';

  @override
  String get kufur1 => 'শপথ 1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'বিভাগ: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'এই লেখককে আরও ভাল গল্প তৈরি করতে এবং তাকে সমর্থন করে নতুন বিশ্ব তৈরি করতে সহায়তা করুন! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'আপনার একটি প্রকাশিত গল্প আপনার লিঙ্ক.';

  @override
  String get aktifKullanicilarGorecek => 'সক্রিয় (ব্যবহারকারীরা দেখতে পাবেন)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders এই বিভাগে পড়ে';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - আবিষ্কার - কোডেক্স';
  }

  @override
  String get butonunaTiklayin => 'বোতামে ক্লিক করুন।';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'আমার একটা বড় রহস্য তোমাকে বলার আছে... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount মানুষ বর্তমানে আপনার সাথে এই গল্পটি পড়ছেন৷';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - আলোচনা - কোডেক্স';
  }

  @override
  String get channelNameOnProfile => 'প্রোফাইলে চ্যানেলের নাম';

  @override
  String initialMessageHatasiE(Object e) {
    return 'প্রাথমিক বার্তা ত্রুটি: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'দিনের সক্রিয় পড়ার ঘন্টা';

  @override
  String get profilimCodex => 'আমার প্রোফাইল - কোডেক্স';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'ক্লিক করে, আপনি আপনার পড়া সমস্ত গল্প, শেষ পর্ব এবং আপনার পড়ার সময় দেখতে পাবেন।';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [ডায়াগনোস্টিক] প্রোফাইল চেক র‍্যাপার -> মেইনস্ক্রিন রিটার্নিং!';

  @override
  String get bunuOkuyanlarSunuDa => 'যারা এটি পড়েন তারা এটিও পড়েন';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'ব্যবহারকারীরা যখন অ্যাপ্লিকেশান বা ওয়েবসাইট খুলবে তখন যে ঘোষণাগুলি প্রদর্শিত হবে, তাদের সময়কাল এবং এখানে দেখার/ক্লিকের হারগুলি পরিচালনা করুন৷';

  @override
  String get banaGercektenGuveniyorMusun =>
      'আপনি কি সত্যিই আমাকে বিশ্বাস করেন?';

  @override
  String get yazaski => 'সামারলাভ';

  @override
  String get kagit1 => 'কাগজ';

  @override
  String get chaptersWithAudioNarration =>
      'অডিও বর্ণনা সহ অধ্যায়গুলি একটি প্রিমিয়াম অডিও প্লেয়ার খুলবে যাতে কারাওকে-স্টাইলের পাঠ্য ট্র্যাকিং, একটি ইকুয়ালাইজার, বুকমার্কিং, গতি নিয়ন্ত্রণ, স্লিপ টাইমার এবং ডাউনলোডের বিকল্পগুলি রয়েছে৷';

  @override
  String get isimsizEser => 'শিরোনামহীন কাজ';

  @override
  String get henuzHikayeBulunamadi => 'এখনও কোন গল্প পাওয়া যায়নি';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - এক্সপ্লোর - কোডেক্স';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'চোখ বন্ধ করলে যে শব্দ শোনা যায় তা আসলে অতীতের নীরব চিৎকার।';

  @override
  String get kullaniciYok => 'কোন ব্যবহারকারী নেই!';

  @override
  String get str1824Yas => '18 - 24 বছর';

  @override
  String get yorumOrani => 'মন্তব্যের হার';

  @override
  String get isimsizKitap => 'শিরোনামহীন বই';

  @override
  String get muzikJustaudioIleBaslatildi =>
      'সঙ্গীত শুধু_অডিও দিয়ে শুরু হয়েছিল।';

  @override
  String get terkNoktasi => '🔴 বিসর্জন বিন্দু';

  @override
  String get italya => 'ইতালি';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount কয়েন';
  }

  @override
  String get sistemYapilandirma => 'সিস্টেম এবং কনফিগারেশন';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inমিনিট মিনিট আগে';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'আপনি আপনার অবসর সময়ে কি করেন?';

  @override
  String get ara => 'অনুসন্ধান করুন...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.ঘন্টা আগে';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned কয়েন';
  }

  @override
  String get acilisPopupDuyurulari => 'খোলার পপ-আপ ঘোষণা';

  @override
  String get zorBirKararVermek =>
      'আপনাকে একটি কঠিন সিদ্ধান্ত নিতে হবে। যাই হোক না কেন?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] আপনি শেয়ার করা কিছু পছন্দ করেছেন।';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin => 'তাকে দুর্গের গোপন দরজা খুলতে দিন';

  @override
  String get sistemMesaji => 'সিস্টেম বার্তা';

  @override
  String get codex => 'কোডেক্স ✨';

  @override
  String get hedefDil => 'লক্ষ্য ভাষা';

  @override
  String get ozet => 'সারাংশ';

  @override
  String get satislar => 'বিক্রয়';

  @override
  String get odemeler => 'পেমেন্ট';

  @override
  String get magaza => 'দোকান';

  @override
  String get belirtmekIstemiyorum => 'না বলতে পছন্দ করুন';

  @override
  String get sohbetEt => 'চ্যাট';

  @override
  String get begeni => 'লাইক';

  @override
  String get yeniYanit => 'নতুন উত্তর';

  @override
  String get konumIzniReddedildi => 'অবস্থানের অনুমতি অস্বীকার করা হয়েছে৷';

  @override
  String get harikaBirHikayeYaz => 'একটি মহান গল্প লিখুন!';

  @override
  String get paylas => 'শেয়ার করুন';

  @override
  String get yolunSonuBelirsiz => 'পথের শেষ অনিশ্চিত...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'উপার্জন, ক্রয় এবং দায়িত্ব';

  @override
  String get codexWrapped1 => 'কোডেক্স মোড়ানো';

  @override
  String get memberAddedSuccessfully => 'সদস্য সফলভাবে যোগ করা হয়েছে!';

  @override
  String get addMember => 'সদস্য যোগ করুন';

  @override
  String get searchByUsername => 'ব্যবহারকারীর নাম দ্বারা অনুসন্ধান করুন...';

  @override
  String get shareChannel => 'চ্যানেল শেয়ার করুন';

  @override
  String get addMembers1 => 'সদস্য যোগ করুন';

  @override
  String get editChannel1 => 'চ্যানেল সম্পাদনা করুন';

  @override
  String get deleteChannel => 'চ্যানেল মুছুন';

  @override
  String get thisActionCannotBeUndone =>
      'এই ক্রিয়াটি পূর্বাবস্থায় ফেরানো যাবে না৷';

  @override
  String get deleteChannel1 => 'চ্যানেল মুছবেন?';

  @override
  String get leaveChannel => 'চ্যানেল ছেড়ে দিন';

  @override
  String get youWillNoLongerReceiveMessages => 'আপনি আর বার্তা পাবেন না';

  @override
  String get leaveChannel1 => 'চ্যানেল ছাড়বেন?';

  @override
  String get inviteOthersToJoin => 'যোগ দিতে অন্যদের আমন্ত্রণ';

  @override
  String get channelId => 'চ্যানেল আইডি';

  @override
  String get channelIdCopiedToClipboard =>
      'চ্যানেল আইডি ক্লিপবোর্ডে কপি করা হয়েছে';

  @override
  String get channelOwner => 'চ্যানেলের মালিক';

  @override
  String get roomManagement => 'রুম ম্যানেজমেন্ট';

  @override
  String get changePassword1 => 'পাসওয়ার্ড পরিবর্তন করুন';

  @override
  String get detayPaneli => 'বিস্তারিত প্যানেল';

  @override
  String get dilLanguage => 'ভাষা';

  @override
  String get hedefDil1 => 'হেদেফ দিল:';

  @override
  String get sistemiOnar => 'মেরামত সিস্টেম';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'পাঠকদের আকৃষ্ট করতে একটি আকর্ষণীয় বাক্য বা উদ্ধৃতি লিখুন।';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'আপনি একটি ছোট সাবটাইটেল বা প্রসঙ্গ যোগ করতে পারেন।';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'একটি কাস্টম ব্যাকগ্রাউন্ড ফটো আপলোড করুন বা কালার গ্রেডিয়েন্ট কাস্টমাইজ করুন।';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'আপনার গল্প একটি আকর্ষণীয় নাম দিন';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'আমি এই গল্পের কপিরাইট মালিক.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'এই গল্পে প্রাপ্তবয়স্কদের বিষয়বস্তু রয়েছে।';

  @override
  String get codexOriginals1 => 'কোডেক্স অরিজিনালস';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'সম্প্রদায়ের দ্বারা সর্বাধিক পঠিত এবং আলোচিত গল্প';

  @override
  String get enCokOkunan10Hikaye => 'শীর্ষ 10 সর্বাধিক পঠিত গল্প';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'ম্যাজিক, অ্যাডভেঞ্চার, স্কুল এবং নিমজ্জিত মহাবিশ্ব';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'উচ্চ-রেট, লুকানো রত্ন আবিষ্কারের অপেক্ষায়';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'আপনার অ্যাকাউন্টের নিরাপত্তা এবং ব্যবহারকারীর পছন্দগুলি পরিচালনা করুন।';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'আপনার কাজ থেকে উপার্জন করুন, আপনার লেখকের স্থিতি আপগ্রেড করুন এবং ইভেন্টে যোগ দিন।';

  @override
  String get toplulukEtkinlikler => 'সম্প্রদায় এবং ইভেন্ট';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'প্ল্যাটফর্মের নিয়ম, ব্যবহারের শর্তাবলী এবং গোপনীয়তা নীতি।';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'সিস্টেম ম্যানেজমেন্ট, মডারেশন, ফিনান্স এবং শোকেস টুল অ্যাক্সেস করুন।';

  @override
  String get kutuphane => 'লাইব্রেরি';

  @override
  String get romanVeyaOykuKurgusuOlusturun =>
      'একটি উপন্যাস বা গল্প কল্পকাহিনী তৈরি করুন';

  @override
  String get bolumHediyesi => '🎁 বলুম হেদিয়েসি!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'এই চ্যানেলটি অ্যাপ-মধ্যস্থ সতর্কতার জন্য।';

  @override
  String get codexPremium1 => 'কোডেক্স প্রিমিয়াম';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'ডিভাইস ভাষার উপর ভিত্তি করে ইমোজি বিজ্ঞপ্তি পাঠায়।';

  @override
  String get addPeopleToRoom => 'রুমে মানুষ যোগ করুন';

  @override
  String get searchMembers1 => 'সদস্যদের অনুসন্ধান করুন';

  @override
  String get noAccessibleMembersFound =>
      'কোনো অ্যাক্সেসযোগ্য সদস্য পাওয়া যায়নি।';

  @override
  String get roomName => 'রুমের নাম';

  @override
  String get categoryName => 'বিভাগের নাম';

  @override
  String get voiceRoomFree => 'ভয়েস রুম (ফ্রি)';

  @override
  String get imageUrlOptional => 'ছবির URL (ঐচ্ছিক)';

  @override
  String get perdePitch => 'পিচ';

  @override
  String get syncStats => 'সিঙ্ক পরিসংখ্যান';

  @override
  String get shareToChannel => 'চ্যানেলে শেয়ার করুন';

  @override
  String commentCountYorum(int count) {
    return '$count মন্তব্য';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories গল্প • $stories অনুসারী';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — কোডেক্স দিয়ে তৈরি';
  }

  @override
  String priceCoinAy(String price) {
    return '$price কয়েন/মাস';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes মিনিট';
  }

  @override
  String wordCountKelime(int count) {
    return '$count শব্দ';
  }

  @override
  String durumStatus(String status) {
    return 'স্থিতি: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'লোগো সাইজ: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'তারিখ: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'একটি ট্যাগ টাইপ করুন এবং এন্টার টিপুন';

  @override
  String get karakterAdiYazipEnterBasin =>
      'একটি অক্ষরের নাম টাইপ করুন এবং এন্টার টিপুন';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'এক্সক্লুসিভ সিরিজ আপনি শুধুমাত্র কোডেক্সে পড়তে পারবেন';

  @override
  String codexWrappedYear(String year) {
    return 'কোডেক্স মোড়ানো $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 কোডেক্স মোড়ানো $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'মার্কার $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'আমি $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ সিস্টেম মেরামত: $result';
  }

  @override
  String get varsayilan => 'ডিফল্ট';

  @override
  String get ornBolum4tenDiyalog =>
      'যেমন, অধ্যায় 4 থেকে একটি অবিস্মরণীয় সংলাপ...';

  @override
  String get profilFotografiSubtitle =>
      'বৃত্তাকার অবতার যা আপনার গল্প এবং মন্তব্যে প্রদর্শিত হবে।';

  @override
  String get kapakFotografiSubtitle =>
      'আপনার প্রোফাইলের শীর্ষে প্রদর্শিত হওয়ার জন্য প্রশস্ত ভিজ্যুয়াল৷ প্রস্তাবিত: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName আপনাকে \"$senderName\" অধ্যায়টি উপহার দিয়েছে!';
  }

  @override
  String get birOkur => 'একজন পাঠক';

  @override
  String get codysStudyo => 'কোডি\'স স্টুডিও';

  @override
  String get yeniCodysTeaserOlustur => 'নতুন কোডির টিজার তৈরি করুন';

  @override
  String get codysYayinla => 'কোডি প্রকাশ করুন';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'এক্সপ্লোরে কোডির টিজার প্রকাশ করুন';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. গল্প সংযোগ (ঐচ্ছিক)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'আপনার প্রকাশিত গল্পগুলির একটিতে আপনার কোডির টিজার লিঙ্ক করুন৷';

  @override
  String get alintiTeaserMetni => '2. উদ্ধৃতি এবং টিজার পাঠ্য';

  @override
  String get yazarNotuAciklama => '3. লেখক নোট / বর্ণনা (ঐচ্ছিক)';

  @override
  String get gorselDegradeTasarimi => '4. ভিজ্যুয়াল এবং গ্রেডিয়েন্ট ডিজাইন';

  @override
  String get bagimsizCodys => 'স্বাধীন কোডি এর';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'আপনার কোনো প্রকাশিত গল্প নেই। আপনি স্বাধীনভাবে Cody\'s প্রকাশ করতে পারেন.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'একটি কোডি শেয়ার করতে আপনাকে অবশ্যই লগ ইন করতে হবে।';

  @override
  String get codysBasariylaYayinlandi => 'কোডি সফলভাবে প্রকাশিত! 🎉';

  @override
  String get codysOlusturCodex => 'কোডি তৈরি করুন - কোডেক্স';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'আপনি কি \"$title\" নোড মুছতে চান?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" মুছে ফেলা হয়েছে৷';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'কোডেক্স অ্যাপে এই আশ্চর্যজনক ইন্টারেক্টিভ গল্পটি পড়ুন: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'পাঠকদের বিমোহিত করার জন্য একটি সংক্ষিপ্ত বিবরণ লিখুন। এটি আপনার গল্পের শোকেস পাঠ্য...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'পাসওয়ার্ড তৈরি করা যায়নি: $error';
  }

  @override
  String get buradanBaslaUst => '1. এখানে শুরু করুন';

  @override
  String get hikayeSonuUst => 'গল্পের শেষ';

  @override
  String get kararNoktasiUst => 'ডিসিশন পয়েন্ট';

  @override
  String get son => 'শেষ';

  @override
  String get eksik => 'অনুপস্থিত';

  @override
  String get baslikZorunlu => 'শিরোনাম *';

  @override
  String get kategoriZorunlu => 'শ্রেণী *';

  @override
  String get dilZorunlu => 'ভাষা *';

  @override
  String get hedefKitle => 'লক্ষ্য শ্রোতা';

  @override
  String get kapakResmiUst => 'কভার ইমেজ';

  @override
  String get orijinal => 'আসল';

  @override
  String get isimsizHikaye => 'শিরোনামহীন গল্প';

  @override
  String get azOnce => 'এইমাত্র';

  @override
  String get begen => 'লাইক';

  @override
  String get yorum => 'মন্তব্য করুন';

  @override
  String get hediye => 'উপহার';

  @override
  String get geri => 'ফিরে';

  @override
  String get yetiskin => 'পরিপক্ক';

  @override
  String get karakterler => 'অক্ষর';

  @override
  String get evet => 'হ্যাঁ';

  @override
  String get hayir => 'না';

  @override
  String get genel => 'সাধারণ';

  @override
  String get detaylar => 'বিস্তারিত';

  @override
  String get ayarlar => 'সেটিংস';

  @override
  String get yeniHikayeOlustur => 'নতুন গল্প তৈরি করুন';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'আপনার গল্পের মৌলিক তথ্য সংজ্ঞায়িত করুন';

  @override
  String get anonim => 'বেনামী';

  @override
  String get bolumlerUpper => 'অধ্যায়';

  @override
  String get yazarUpper => 'লেখক';

  @override
  String get yorumlarUpper => 'মন্তব্য';

  @override
  String get duetBadge => 'ডুয়েট';

  @override
  String get interaktifUpper => 'ইন্টারেক্টিভ';

  @override
  String get goruntulenmeStat => 'ভিউ';

  @override
  String get begeniStat => 'পছন্দ';

  @override
  String get yorumStat => 'মন্তব্য';

  @override
  String get kelimeStat => 'শব্দ';

  @override
  String get okumaStat => 'পড়ার সময়';

  @override
  String get yayinTarihiLabel => 'প্রকাশের তারিখ';

  @override
  String get durumLabel => 'স্ট্যাটাস';

  @override
  String get dilLabel => 'ভাষা';

  @override
  String get telifLabel => 'কপিরাইট';

  @override
  String get hedefKitleLabel => 'লক্ষ্য শ্রোতা';

  @override
  String get kelimeSuffix => 'শব্দ';

  @override
  String get dakikaSuffix => 'মিনিট';

  @override
  String get saatSuffix => 'জ';

  @override
  String bolumParam(Object number) {
    return 'অধ্যায় $number';
  }

  @override
  String get badgeOriginal => 'অরিজিনাল';

  @override
  String get readsCountSuffix => 'পড়ে';

  @override
  String get likesCountSuffix => 'পছন্দ';

  @override
  String get collectionNightReadsTitle => 'নাইট রিডস';

  @override
  String get collectionNightReadsSubtitle =>
      'ঘুমের আগে নিমগ্ন রহস্য ও থ্রিলার গল্প';

  @override
  String get collectionEpicWorldsTitle => 'এপিক ওয়ার্ল্ডস';

  @override
  String get collectionEpicWorldsSubtitle =>
      'জাদুকরী রাজ্য, ড্রাগন এবং কিংবদন্তি ভ্রমণ';

  @override
  String get collectionHeartbeatTitle => 'হৃদস্পন্দন';

  @override
  String get collectionHeartbeatSubtitle =>
      'আবেগপূর্ণ রোম্যান্স, অবিস্মরণীয় এনকাউন্টার এবং তীব্র আবেগ';

  @override
  String get tagTrailers => '🎬 ট্রেলার';

  @override
  String get tagAudio => '🎙️ অডিও';

  @override
  String get tagNewDiscoveries => '✨ নতুন আবিষ্কার';

  @override
  String get startCodysFeed => 'কোডির ফিড শুরু করুন';

  @override
  String get firstChapter => 'অধ্যায় 1';

  @override
  String get untitledBook => 'শিরোনামহীন বই';

  @override
  String get tagGlobal => 'গ্লোবাল';

  @override
  String get enYeni => 'সবথেকে নতুন';

  @override
  String get sonuc => 'ফলাফল';

  @override
  String get aboutUs => 'আমাদের সম্পর্কে';

  @override
  String get rules => 'সম্প্রদায়ের নিয়ম';

  @override
  String get contact => 'যোগাযোগ এবং সমর্থন';

  @override
  String get legalNotice => 'আইনি নোটিশ';

  @override
  String get aboutUsTitle => 'কোডেক্স সম্পর্কে';

  @override
  String get aboutUsContent =>
      'কোডেক্সে স্বাগতম - ডিজিটাল গল্প বলার ভবিষ্যত\n\n1. আমরা কে\nকোডেক্স হল একটি পরবর্তী প্রজন্মের ইন্টারেক্টিভ গল্প পড়া এবং সৃজনশীল লেখার প্ল্যাটফর্ম যা বিশ্বব্যাপী পাঠক এবং লেখকদের জন্য ডিজাইন করা হয়েছে। আমরা নিমজ্জনশীল ভিজ্যুয়াল ডিজাইন, শাখা-ভিত্তিক বর্ণনামূলক পছন্দ মেকানিক্স, সম্প্রদায়ের আলোচনা এবং নির্মাতা নগদীকরণকে ওয়েব, iOS এবং অ্যান্ড্রয়েডে উপলব্ধ একটি বিরামবিহীন ক্রস-প্ল্যাটফর্ম অভিজ্ঞতার মধ্যে মিশ্রিত করি।\n\n2. ইন্টারেক্টিভ রিডিং এক্সপেরিয়েন্স\n- পাঠকের পছন্দ: মূল সংযোগ বিন্দুতে গল্পরেখাকে আকার দিন এবং বিকল্প শেষগুলি অন্বেষণ করুন৷\n- কোডি সংক্ষিপ্ত উদ্ধৃতি: কাস্টম গ্রেডিয়েন্ট কার্ড দিয়ে তৈরি মনোমুগ্ধকর গল্পের মুহূর্ত, উদ্ধৃতি এবং টিজার আবিষ্কার করুন।\n- অডিও এবং বর্ণনা: সমৃদ্ধ বর্ণনা অডিও এবং নিমজ্জিত সাউন্ডট্র্যাক প্লেব্যাক সহ গল্প শুনুন।\n- লাইভ আলোচনা এবং ইন-লাইন মন্তব্য: অধ্যায় অনুচ্ছেদের মধ্যে সহপাঠকদের সাথে সংযোগ করুন।\n\n3. লেখক ও স্রষ্টাদের জন্য\n- ক্রিয়েটর মনিটাইজেশন: প্রিমিয়াম চ্যাপ্টার লক, রিডার টিপিং এবং একচেটিয়া লেখক সাবস্ক্রিপশনের মাধ্যমে আপনার গল্প থেকে আয় করুন।\n- ক্রিয়েটর স্টুডিও: খসড়া গল্প, চরিত্রের শীটগুলি পরিচালনা করুন, শাখা নোড সেট করুন, বিশ্লেষণগুলি ট্র্যাক করুন এবং অধ্যায় আনলক মূল্য কাস্টমাইজ করুন৷\n- যাচাইকৃত লেখক ব্যাজ: খ্যাতি তৈরি করুন, ট্রেন্ডিং বিলবোর্ডগুলিতে আবিষ্কারযোগ্যতা অর্জন করুন এবং সরাসরি আপনার ব্যাঙ্ক অ্যাকাউন্টে আয় তুলে নিন।\n\n4. গ্লোবাল অ্যাক্সেসিবিলিটি\nকোডেক্স তাৎক্ষণিক অনুবাদ এবং প্রতিক্রিয়াশীল ওয়েব ডিজাইন সহ 60টি বিশ্ব ভাষায় স্থানীয়করণ করা হয়েছে, যা প্রতিটি মহাদেশ জুড়ে গল্পকার এবং পাঠকদের ক্ষমতায়ন করে।\n\nমিশন: প্রতিটি ভয়েসকে তাদের গল্প বলার ক্ষমতা দেওয়া এবং পাঠকদের সীমাহীন নিমগ্ন বিশ্ব প্রদান করা।';

  @override
  String get communityRulesTitle =>
      'সম্প্রদায় নির্দেশিকা এবং বিষয়বস্তু নিয়ম';

  @override
  String get communityRulesContent =>
      'কোডেক্স সম্প্রদায় নির্দেশিকা এবং বিষয়বস্তু নীতি\nশেষ আপডেট: 2026\n\n1. সম্মান এবং নিরাপত্তা\nসৃজনশীল অভিব্যক্তির জন্য কোডেক্স একটি স্বাগত সম্প্রদায়। আমরা এর জন্য শূন্য সহনশীলতা বজায় রাখি:\n- জাতি, জাতি, ধর্ম, অক্ষমতা, লিঙ্গ, বা যৌন অভিমুখীতাকে লক্ষ্য করে হয়রানি, ধমক, হুমকি বা ঘৃণামূলক বক্তব্য।\n- ডক্সিং, ব্যক্তিগত ব্যক্তিগত বিবরণ শেয়ার করা, বা অন্য ব্যক্তি বা নির্মাতাদের ছদ্মবেশী করা।\n\n2. বুদ্ধিবৃত্তিক সম্পত্তি এবং মূল কাজ\n- কোডেক্সে প্রকাশিত মূল গল্পগুলির জন্য আপনি আপনার 100% মেধা সম্পত্তির অধিকার ধরে রেখেছেন।\n- চুরি করা, অনুলিপি করা, স্পষ্ট অনুমতি ছাড়া অনুবাদ করা বা কপিরাইটযুক্ত কাজ আপলোড করা কঠোরভাবে নিষিদ্ধ।\n- কপিরাইট লঙ্ঘনের পুনরাবৃত্তির ফলে স্থায়ী অ্যাকাউন্ট সাসপেনশন এবং সামগ্রী অপসারণ।\n\n3. পরিপক্ক এবং সংবেদনশীল বিষয়বস্তু\n- পরিপক্ক থিম (সহিংসতা, স্পষ্ট রোমান্স, মনস্তাত্ত্বিক থ্রিলার) সম্বলিত গল্পগুলি প্রকাশের সময় 18+ পরিপক্ক লেবেলের সাথে সঠিকভাবে ট্যাগ করতে হবে।\n- লেবেলবিহীন স্পষ্ট বিষয়বস্তু বা অপ্রাপ্তবয়স্কদের ক্ষতি জড়িত বিষয়বস্তু অবিলম্বে স্থায়ীভাবে মুছে ফেলা হবে।\n\n4. ন্যায্য ব্যবহার এবং সম্প্রদায়ের আচরণ\n- প্রচারমূলক লিঙ্ক বা অপ্রাসঙ্গিক বিষয়বস্তু সহ মন্তব্য বিভাগ, আলোচনা বোর্ড বা পড়ার তালিকা স্প্যাম করবেন না।\n- মেট্রিক্স পড়ার ম্যানিপুলেশন, কৃত্রিম ভোট বুস্টিং বা বটিং অ্যাকাউন্ট কঠোরভাবে নিষিদ্ধ।';

  @override
  String get contactUsTitle => 'যোগাযোগ ও সহায়তা কেন্দ্র';

  @override
  String get contactUsContent =>
      'সাহায্য প্রয়োজন বা প্রশ্ন আছে? আমরা আপনার জন্য এখানে\n\n1. অফিসিয়াল সাপোর্ট ইমেল\nপ্রযুক্তিগত সহায়তা, অ্যাকাউন্ট অনুসন্ধান, অর্থপ্রদান/ওয়ালেট প্রশ্ন বা সাধারণ প্রতিক্রিয়ার জন্য:\n- ইমেইল: hello@codexstories.com\n- সাধারণ প্রতিক্রিয়া সময়: 24-48 ব্যবসায়িক ঘন্টার মধ্যে।\n\n2. লেখক এবং যাচাইকরণ সমর্থন\nআপনি যদি একজন লেখক হন যিনি যাচাইকৃত ব্যাজ স্ট্যাটাস, সদস্যতা রাজস্ব অংশীদারিত্ব বা চুক্তির অনুসন্ধানের জন্য আবেদন করছেন:\n- বিষয় লাইন উপসর্গ: [লেখক সমর্থন] বা [যাচাইয়ের অনুরোধ]\n- এখানে পাঠান: hello@codexstories.com\n\n3. কপিরাইট এবং DMCA টেকডাউন নোটিশ\nআপনি যদি বিশ্বাস করেন যে কোডেক্সের বিষয়বস্তু আপনার কপিরাইট লঙ্ঘন করে, অনুগ্রহ করে প্রদান করুন:\n- কপিরাইটযুক্ত কাজের সনাক্তকরণ।\n- লঙ্ঘনকারী উপাদানের URL/লিঙ্ক৷\n- মালিকানার প্রমাণ এবং যোগাযোগের তথ্য।\n- এখানে পাঠান: hello@codexstories.com বিষয় সহ [DMCA Notice]।\n\n4. সামাজিক ও সম্প্রদায়\nপ্ল্যাটফর্ম আপডেট, লেখার প্রতিযোগিতা এবং পড়ার চ্যালেঞ্জের জন্য আমাদের অফিসিয়াল চ্যানেলগুলি অনুসরণ করুন।';

  @override
  String get legalDisclosureFullContent =>
      'আইনি তথ্য, নগদীকরণ নীতি এবং দাবিত্যাগ\nশেষ আপডেট: 2026\n\n1. ডিজিটাল কয়েন ইকোনমি\n- কোডেক্সের মধ্যে কেনা কয়েন হল ভার্চুয়াল ইন-অ্যাপ পণ্য যা বিশেষভাবে প্রিমিয়াম অধ্যায়, টিপ লেখক এবং একচেটিয়া সামগ্রী অ্যাক্সেস করতে ব্যবহার করা হয়।\n- ভার্চুয়াল কয়েনের সমতুল্য নগদ নেই এবং প্ল্যাটফর্মের বাইরে ফেরত বা স্থানান্তর করা যাবে না।\n\n2. লেখকের উপার্জন এবং প্রত্যাহার\n- যাচাইকৃত লেখক যারা লক করা অধ্যায়, গ্রাহক পাস এবং টিপসের মাধ্যমে কয়েন উপার্জন করেন তারা Writer Wallet এর মাধ্যমে ফিয়াট পেআউটের জন্য অনুরোধ করতে পারেন।\n- অর্থপ্রদানের অনুরোধ ন্যূনতম প্রত্যাহার থ্রেশহোল্ড, স্ট্যান্ডার্ড প্রসেসিং যাচাইকরণ এবং আঞ্চলিক ট্যাক্স প্রবিধান সাপেক্ষে।\n\n3. প্ল্যাটফর্ম ফি এবং অপারেটিং খরচ\n- কোডেক্স সার্ভার অবকাঠামো, ক্লাউড ডেটা স্টোরেজ, পেমেন্ট প্রসেসর কমিশন এবং ক্রমাগত বৈশিষ্ট্য রক্ষণাবেক্ষণের জন্য একটি আদর্শ প্ল্যাটফর্ম ফি ধরে রাখে।\n\n4. দায়বদ্ধতা অস্বীকার\n- সমস্ত ব্যবহারকারী-উত্পাদিত গল্প, মন্তব্য এবং আলোচনা শুধুমাত্র তাদের নিজ নিজ লেখকদের মতামত উপস্থাপন করে।\n- কোডেক্স নিশ্চিত করে না যে পরিষেবাটি নিরবচ্ছিন্ন বা ত্রুটি-মুক্ত হবে, তবে সর্বাধিক নির্ভরযোগ্যতা এবং ডেটা অখণ্ডতার জন্য প্রচেষ্টা করে৷';

  @override
  String get webGuestBannerText =>
      'কোডেক্সে গল্প এবং অধ্যায় পড়তে লগ ইন করুন।';

  @override
  String get storyPricingSettings => 'গল্পের মূল্য নির্ধারণের সেটিংস';

  @override
  String get manageStory => 'পরিচালনা করুন';

  @override
  String get notificationsSeoDesc =>
      'কোডেক্স বিজ্ঞপ্তি এবং প্রতিক্রিয়া কেন্দ্র.';

  @override
  String get notificationsSubtitle =>
      'আপনার গল্প, পড়া মিথস্ক্রিয়া, এবং সম্প্রদায়ের ঘোষণার উপর কার্যকলাপ';

  @override
  String get markAllReadSuccess =>
      'সমস্ত বিজ্ঞপ্তি পঠিত হিসাবে চিহ্নিত করা হয়েছে৷';

  @override
  String get supportAndFeedback => 'সমর্থন এবং প্রতিক্রিয়া';

  @override
  String get noNotificationsYet => 'এখনও কোন বিজ্ঞপ্তি নেই.';

  @override
  String get contactCodexTeam => 'কোডেক্স টিমের সাথে যোগাযোগ করুন';

  @override
  String get contactCodexTeamDesc =>
      'আমাদের সাথে আপনার প্রতিক্রিয়া, বৈশিষ্ট্য ধারণা, বা প্রযুক্তিগত সমস্যা শেয়ার করুন.';

  @override
  String get feedbackSentSuccess =>
      'আপনার প্রতিক্রিয়া সফলভাবে পাঠানো হয়েছে. ধন্যবাদ!';

  @override
  String get loginToViewNotifications => 'আপনার বিজ্ঞপ্তি দেখতে লগ ইন করুন';

  @override
  String get leaderboardSeoDesc =>
      'কোডেক্স লিডারবোর্ড: শীর্ষস্থানীয় লেখক, ট্রেন্ডিং কাজ এবং সবচেয়ে সক্রিয় পাঠক।';

  @override
  String get leaderboardSubtitle =>
      'শীর্ষস্থানীয় র‌্যাঙ্কিং লেখক, প্রবণতামূলক কাজ এবং কোডেক্সে সবচেয়ে সক্রিয় পাঠক';

  @override
  String get metricReads => 'পড়ে';

  @override
  String get liste => 'তালিকা';

  @override
  String get alinti => 'উদ্ধৃতি';

  @override
  String get kategorilerVeKanallar => 'বিভাগ এবং চ্যানেল';

  @override
  String get tartismaBaslatAciklama =>
      'সম্প্রদায়ের সাথে আপনার চিন্তা শেয়ার করুন, প্রশ্ন জিজ্ঞাসা করুন বা তত্ত্ব নিয়ে আলোচনা করুন।';

  @override
  String get reklamKoduHtmlScript =>
      'বিজ্ঞাপন কোড (এইচটিএমএল / স্ক্রিপ্ট / গুগল অ্যাডসেন্স)';

  @override
  String get yayinlaKisaYol => 'দ্রুত প্রকাশ করতে';

  @override
  String get gundemdekiKonular => 'প্রবণতা বিষয়';

  @override
  String get ilkTartismayiSenBaslat =>
      'এখানে এখনও কোন বিষয় খোলা হয়নি. আলোচনা শুরু করতে প্রথম হন!';

  @override
  String get etiketEkleHint => 'ট্যাগ যোগ করুন (যেমন #ফ্যান্টাসি, #অক্ষর)...';

  @override
  String get tartismaIcerigi => 'আলোচনার বিষয়বস্তু';

  @override
  String get hikayeBagla => 'গল্প সংযুক্ত করুন';

  @override
  String get reklamKoduHint =>
      'আপনার <script>...</script> অথবা <ins class=\'adsbygoogle\'>...</ins> কোড এখানে পেস্ট করুন';

  @override
  String get inceleDetay => 'অন্বেষণ';

  @override
  String get sohbetlerdeAra => 'চ্যাটে অনুসন্ধান করুন...';

  @override
  String get bannerBaslik => 'ব্যানার শিরোনাম';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'ওয়েবসাইট জুড়ে নেটিভ এবং স্ক্রিপ্ট বিজ্ঞাপন প্লেসমেন্ট সক্ষম করে।';

  @override
  String get saatOnce => 'ঘন্টা আগে';

  @override
  String get lutfenBirBaslikGirin => 'একটি শিরোনাম লিখুন দয়া করে';

  @override
  String get sponsorlu => 'স্পন্সর';

  @override
  String get sponsorluIcerik => 'স্পন্সর কন্টেন্ট';

  @override
  String get gorsel => 'ছবি';

  @override
  String get kanallardaAra => 'চ্যানেলে অনুসন্ধান করুন...';

  @override
  String get sen => 'আপনি';

  @override
  String get tartismaBasariylaOlusturuldu => 'আলোচনা সফলভাবে প্রকাশিত!';

  @override
  String get oku => 'পড়ুন';

  @override
  String get tartismaIcerikHint => 'আপনার চিন্তা কি? বিস্তারিত এখানে লিখুন...';

  @override
  String get hikayeSec => 'একটি গল্প নির্বাচন করুন';

  @override
  String get tartismaBasligiHint =>
      'মূল বিষয়ের সংক্ষিপ্তসারে একটি আকর্ষণীয় শিরোনাম লিখুন...';

  @override
  String get sponsorluIcerikAciklama =>
      'আমাদের সম্প্রদায়ের জন্য কিউরেট করা সুপারিশ এবং প্রকাশকের ঘোষণা।';

  @override
  String get baglantiPanoyaKopyalandi =>
      'লিঙ্ক ক্লিপবোর্ডে অনুলিপি করা হয়েছে!';

  @override
  String get haftaninYazarlari => 'সপ্তাহের লেখক';

  @override
  String get egik => 'তির্যক';

  @override
  String get birHataOlustu => 'একটি ত্রুটি ঘটেছে';

  @override
  String get teoriVeInceleme => 'তত্ত্ব ও পর্যালোচনা';

  @override
  String get yenile => 'রিফ্রেশ';

  @override
  String get gorselEkle => 'ছবি যোগ করুন';

  @override
  String get ayarlarBasariylaKaydedildi => 'সেটিংস সফলভাবে সংরক্ষিত!';

  @override
  String get lutfenBirIcerikGirin => 'অনুগ্রহ করে আলোচনার বিষয়বস্তু লিখুন';

  @override
  String get yazarlarYukleniyor => 'লেখক লোড হচ্ছে...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'কাস্টম স্পনসর / প্রচার ব্যানার সেটিংস';

  @override
  String get sonucBulunamadi => 'কোন ফলাফল পাওয়া যায়নি';

  @override
  String get ornekBannerAciklama =>
      'যেমন: এখন আমাদের নতুন ফ্যান্টাসি সিরিজ আবিষ্কার করুন!';

  @override
  String get yeniBirTartismaBaslat => 'একটি নতুন আলোচনা শুরু করুন';

  @override
  String get iptal => 'বাতিল করুন';

  @override
  String get dakikaOnce => 'মিনিট আগে';

  @override
  String get mesajlar => 'বার্তা';

  @override
  String get toplulukKurallariKisa =>
      'সম্মানজনক ভাষা ব্যবহার করুন, স্পয়লার সম্পর্কে সতর্ক করুন এবং কপিরাইটকে সম্মান করুন।';

  @override
  String get ornekBannerBaslik => 'যেমন: সপ্তাহের বৈশিষ্ট্যযুক্ত বই';

  @override
  String get birKanalSecin => 'একটি চ্যানেল নির্বাচন করুন';

  @override
  String get reklamAyarlariniKaydet => 'বিজ্ঞাপন সেটিংস সংরক্ষণ করুন';

  @override
  String get bannerHedefBaglanti => 'ব্যানার টার্গেট লিঙ্ক (URL)';

  @override
  String get kanallar => 'চ্যানেল';

  @override
  String get reklamlariEtkinlestir => 'বিজ্ঞাপনগুলি সক্ষম করুন৷';

  @override
  String get tartismaBasligi => 'আলোচনার শিরোনাম';

  @override
  String get kalin => 'সাহসী';

  @override
  String get hikayeAraHint => 'গল্পের শিরোনাম বা লেখক খুঁজুন...';

  @override
  String get bagliHikaye => 'সংযুক্ত গল্প';

  @override
  String get yeniBirSohbetBaslatin =>
      'একটি পাঠক বা লেখকের সাথে চ্যাট শুরু করতে নতুন বার্তা বোতামটি অনুসন্ধান করুন বা ব্যবহার করুন৷';

  @override
  String get tartismayiYayinla => 'আলোচনা প্রকাশ করুন';

  @override
  String get profil => 'প্রোফাইল';

  @override
  String get yazarlikTavsiyesi => 'লেখার পরামর্শ';

  @override
  String get kod => 'কোড';

  @override
  String get reklamYonetimi => 'বিজ্ঞাপন ব্যবস্থাপনা';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'সম্প্রদায়ের সাথে আপনার চিন্তা, তত্ত্ব বা প্রশ্ন শেয়ার করুন...';

  @override
  String get reklamYonetimiAciklama =>
      'ওয়েবসাইট জুড়ে বিজ্ঞাপন এবং স্পনসর স্পেস কনফিগার করুন।';

  @override
  String get toplulukKurallari => 'সম্প্রদায় নির্দেশিকা';

  @override
  String get hikayeHakkinda => 'গল্প সম্পর্কে';

  @override
  String get bannerAciklama => 'ব্যানার বর্ণনা';

  @override
  String get bannerGorselUrl => 'ব্যানার ইমেজ URL';

  @override
  String get direktMesajlar => 'সরাসরি বার্তা';

  @override
  String get kesfet => 'অন্বেষণ';

  @override
  String get birSohbetSecin => 'একটি চ্যাট নির্বাচন করুন';

  @override
  String get pulseSixtyLanguagesLiterature => '৬০টি ভাষায় সাহিত্য';

  @override
  String get pulseAudioStoriesAndNarration => 'অডিও গল্প ও বর্ণনা';

  @override
  String get pulseInteractiveAndCoAuthored => 'ইন্টারেক্টিভ ও বহু-লেখক';

  @override
  String get pulseWriterAndReaderClubs => 'লেখক ও পাঠক ক্লাব';

  @override
  String get appleSignInAdminTitle => 'Apple দিয়ে সাইন ইন করুন';

  @override
  String get appleSignInAdminSubtitle =>
      'ওয়েব এবং মোবাইল ব্যবহারকারীদের জন্য Apple দিয়ে সাইন ইন বিকল্পটি দেখান বা লুকান।';

  @override
  String get secureAuthNote =>
      'নিরাপদ ও এনক্রিপ্ট করা লগইন • আপনার গোপনীয়তা সুরক্ষিত';

  @override
  String get kitapKulubu => 'বুক ক্লাব';

  @override
  String get yazarlikTavsiyeleri => 'লেখার পরামর্শ';

  @override
  String get karakterAnalizi => 'চরিত্র বিশ্লেষণ';

  @override
  String get evrenTasarimi => 'বিশ্ব নির্মাণ';

  @override
  String get sesliHikayeler => 'অডিও গল্প';

  @override
  String get codexUyesi => 'Codex সদস্য';

  @override
  String get tartisma => 'আলোচনা';

  @override
  String get tumAkis => 'সমস্ত ফিড';

  @override
  String get populerVeTrend => 'জনপ্রিয় এবং ট্রেন্ডিং';

  @override
  String get benimBasliklarim => 'আমার বিষয়';

  @override
  String get okur => 'পাঠক';

  @override
  String get anladim => 'বুঝেছি';

  @override
  String get baglantiyiKopyala => 'লিঙ্ক অনুলিপি করুন';

  @override
  String get tartisBaglantiKopyalandi =>
      'আলোচনার লিঙ্ক ক্লিপবোর্ডে অনুলিপি করা হয়েছে!';

  @override
  String get buYorumuSilmekIstediginize =>
      'আপনি কি নিশ্চিত যে আপনি এই মন্তব্যটি মুছতে চান?';

  @override
  String get yorumuSil => 'মন্তব্য মুছুন';

  @override
  String get userProfileNotFoundDesc =>
      'আপনার সন্ধান করা ব্যবহারকারী প্রোফাইলটি নেই বা মুছে ফেলা হয়েছে।';

  @override
  String get accountDeleted => 'অ্যাকাউন্ট মুছে ফেলা হয়েছে';

  @override
  String get accountDeletedDesc =>
      'এই ব্যবহারকারী তার অ্যাকাউন্ট মুছে ফেলেছেন বা অ্যাকাউন্টটি আর সক্রিয় নেই।';

  @override
  String get yazaraAboneOl => 'লেখকের সাবস্ক্রাইব করুন';

  @override
  String get jetonPaketleri => 'কয়েন প্যাকেজ';

  @override
  String get codyBaglantisiKopyalandi =>
      'Cody\'s লিঙ্ক ক্লিপবোর্ডে অনুলিপি করা হয়েছে!';

  @override
  String get seckinIcerik => 'প্রিমিয়াম সামগ্রী';

  @override
  String get yazarProfilineGit => 'প্রোফাইলে যান';

  @override
  String get kayitliKitaplar => 'সংরক্ষিত গল্প';

  @override
  String get kutuphanemdeAraHint =>
      'লাইব্রেরিতে অনুসন্ধান করুন (শিরোনাম, লেখক)...';

  @override
  String get sonEklenenler => 'সম্প্রতি যোগ করা হয়েছে';

  @override
  String get sonOkunanlar => 'সম্প্রতি পঠিত';

  @override
  String get dilVeBolge => 'ভাষা এবং অঞ্চল';

  @override
  String get gorselIipucu => 'চিত্রের পরামর্শ';

  @override
  String get galeriyiAc => 'গ্যালারি খুলুন';

  @override
  String get versiyon => 'সংস্করণ';

  @override
  String get bugunKatildin => 'আজ যোগ দিয়েছেন';

  @override
  String get bugunKatildi => 'আজ যোগ দিয়েছেন';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'আপনার এখনও কোনো সাবস্ক্রিপশন নেই।';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'আপনি আপনার প্রিয় লেখকদের সমর্থন করার জন্য তাদের সাবস্ক্রাইব করতে পারেন।';

  @override
  String get toplamAbonelik => 'মোট সাবস্ক্রিপশন';

  @override
  String get sizeOzelAvantajlar => 'আপনার বিশেষ সুবিধা:';

  @override
  String get bolumOkundu => 'অধ্যায় পঠিত';

  @override
  String get kararSorusu => 'সিদ্ধান্তমূলক প্রশ্ন';

  @override
  String get kararSorusuOrnek => 'যেমন: সারাহ কি দরজা খোলা উচিত?';

  @override
  String get henuzAbonenizBulunmuyor => 'আপনার এখনও কোনো গ্রাহক নেই।';

  @override
  String get satinAlAction => 'কিনুন';

  @override
  String get tumunuSatinAl => 'সব অধ্যায় কিনুন';

  @override
  String get tumBolumleriTekSeferdeAc => 'একবারে সমস্ত অধ্যায় আনলক করুন';

  @override
  String get tumBolumlerAcildi => 'সমস্ত অধ্যায় আনলক করা হয়েছে! 🎉';

  @override
  String get fiyatlandirmaGuncellendi =>
      'মূল্য নির্ধারণ সফলভাবে আপডেট করা হয়েছে! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'কাস্টম অধ্যায় এবং বাল্ক আনলক মূল্য নির্ধারণ করুন';

  @override
  String get yetersizBakiyeHata => 'অপর্যাপ্ত ব্যালেন্স বা একটি ত্রুটি ঘটেছে।';

  @override
  String get readAction => 'পড়ুন';

  @override
  String get inceleAction => 'দেখুন';

  @override
  String get yeniListeOlustur => 'নতুন তালিকা তৈরি করুন';

  @override
  String get koleksiyonOlusturuldu => 'সংগ্রহ তৈরি করা হয়েছে!';

  @override
  String get listeyiSil => 'তালিকা মুছুন';

  @override
  String get listeSilindi => 'তালিকা মুছে ফেলা হয়েছে।';

  @override
  String get inLibrary => 'লাইব্রেরিতে';

  @override
  String get addToLibrary => 'লাইব্রেরিতে যোগ করুন';

  @override
  String get harikaExclamation => 'দুর্দান্ত!';

  @override
  String get abonelereSunulanAvantajlar => 'গ্রাহকদের জন্য সুবিধা:';

  @override
  String get toplamAbone => 'মোট গ্রাহক';

  @override
  String get communityNewsHeadline => 'কমিউনিটি পালস';

  @override
  String get communityLiveBadge => 'লাইভ';

  @override
  String communityUserJoined(String name) {
    return '$name কোডেক্সে যোগ দিয়েছেন! স্বাগতম! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name তার প্রথম বই প্রকাশ করেছেন: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name একটি নতুন গল্প শেয়ার করেছেন: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» এখন ট্রেন্ডিংয়ে আছে! 🔥';
  }

  @override
  String get communityJustNow => 'এইমাত্র';

  @override
  String get communityViewAction => 'দেখুন';

  @override
  String get differentExperiences => 'Unique Experiences';

  @override
  String get interactiveStoriesTitle => 'Interactive Stories';

  @override
  String get interactiveStoriesSubtitle => 'Shape the ending with your choices';

  @override
  String get interactiveStoriesBadge => 'Your Choice';

  @override
  String get duetStoriesTitle => 'Duet Stories';

  @override
  String get duetStoriesSubtitle => 'Two authors, one epic tale';

  @override
  String get duetStoriesBadge => 'Co-written';

  @override
  String dailyReadingStreak(int count) {
    return '$count Day Reading Streak';
  }

  @override
  String dailyGoalProgress(int current, int target) {
    return 'Read $current/$target min today • You\'re doing great!';
  }

  @override
  String get dailyQuoteTitle => 'QUOTE OF THE DAY';

  @override
  String get quoteSampleText =>
      '“Words are like stars in the sky; alone they shine, but together they create a universe.”';

  @override
  String get quoteAuthor => 'Codex Literary Club';

  @override
  String get quoteStory => 'Whisper of the Stars';

  @override
  String shareProfileMessage(String name, String username, String url) {
    return 'Check out $name\'s (@$username) profile on Codex:\n$url';
  }

  @override
  String get channelTitle => 'Channel';

  @override
  String monthlySupportCoins(int price) {
    return 'Monthly Support: $price Codex Coins';
  }

  @override
  String get confirmUpper => 'CONFIRM';

  @override
  String get newReadingListTitle => 'New Reading List';

  @override
  String get enterListNameHint => 'Enter list name...';

  @override
  String get addFirstBoardPhoto => 'Add Your First Board Photo';

  @override
  String get codysTeasersTitle => 'CODYS TEASERS';

  @override
  String get followingStatus => 'Following';

  @override
  String get followAction => 'Follow';

  @override
  String get ratingUpper => 'RATING';

  @override
  String get savedUpper => 'SAVED';

  @override
  String get authorsNoteUpper => 'AUTHOR\'S NOTE';

  @override
  String get showLess => 'Show Less';

  @override
  String get readMore => 'Read More';

  @override
  String charactersCountNoun(int count) {
    return '$count characters';
  }

  @override
  String get vibeDarkAtmosphere => 'Dark Atmosphere';

  @override
  String get vibeTimeTravel => 'Time Travel';

  @override
  String get vibeEmotionalDepth => 'Emotional Depth';

  @override
  String get vibeMysteryIntrigue => 'Mystery & Intrigue';

  @override
  String get vibeFastPaced => 'Fast Paced';

  @override
  String get vibeEpicMagic => 'Epic Magic';

  @override
  String get vibeImmersiveStory => 'Immersive Story';

  @override
  String get vibeUniqueWorld => 'Unique World';

  @override
  String get storyVibesUpper => 'STORY VIBES';

  @override
  String get characterThoughtsUpper => 'CHARACTER THOUGHTS';

  @override
  String get tableOfContentsUpper => 'TABLE OF CONTENTS';

  @override
  String get searchChaptersTooltip => 'Search Chapters';

  @override
  String get sortNewestFirst => 'Newest First';

  @override
  String get sortOldestFirst => 'Oldest First';

  @override
  String get searchChapterHint => 'Search chapter name or number...';

  @override
  String get noMatchingChapters => 'No matching chapters found';

  @override
  String get audioUpper => 'AUDIO';

  @override
  String get nextUpper => 'NEXT';

  @override
  String readingTimeRemaining(int minutes) {
    return '$minutes min reading left';
  }

  @override
  String get bookCompletedMessage => 'Book completed! 🎉';

  @override
  String get readingProgressUpper => 'READING PROGRESS';

  @override
  String reviewsCount(int count) {
    return '$count reviews';
  }

  @override
  String get rateAndReview => 'Rate & Review';

  @override
  String get rateAndReviewUpper => 'RATE & REVIEW';

  @override
  String get rateAndReviewDesc =>
      'Share your thoughts about the story with readers.';

  @override
  String get writeReviewHint => 'Write your review here...';

  @override
  String get reviewSharedSuccess => 'Review shared successfully!';

  @override
  String get submitReviewUpper => 'SUBMIT REVIEW';

  @override
  String get reReadUpper => 'RE-READ';

  @override
  String continueFromChapter(int chapter, int pct) {
    return 'CONTINUE FROM CH. $chapter ($pct%)';
  }

  @override
  String get readersAlsoRead => 'Readers Also Read';

  @override
  String angelInvestorSuccess(String title) {
    return 'Congratulations! You became the official Angel Investor of $title!';
  }

  @override
  String get angelInvestorFailed =>
      'Sponsorship could not be completed. You may have insufficient balance.';

  @override
  String get tierGold => 'Gold';

  @override
  String get perkPatronWall =>
      'Permanent name on the \'Patron Wall\' of the story page';

  @override
  String get perkSecretEpilogue =>
      'Access to author\'s exclusive \'Secret Epilogue / Behind the Scenes\'';

  @override
  String get perkPatronBadge =>
      'Exclusive Patron Badge glowing in comments and profile';

  @override
  String becomePatronWithCoins(int coins) {
    return 'Become a Patron with $coins Codex Coins';
  }

  @override
  String get exploreSubtitle => 'গল্প, মহাবিশ্ব এবং লেখক আবিষ্কার করুন';

  @override
  String get popularGenres => 'জনপ্রিয় ঘরানা';

  @override
  String get genresCountSuffix => 'ঘরানা';

  @override
  String get curatedBadge => 'বাছাইকৃত';

  @override
  String get topTenBadge => 'শীর্ষ ১০';

  @override
  String get trendingRankBadge => 'ট্রেন্ডিং';

  @override
  String get storyCountUnit => 'টি সৃষ্টি';

  @override
  String get codexOriginalBadge => 'CODEX আসল';

  @override
  String get newReleases => 'নতুন প্রকাশনা';

  @override
  String get popularAuthors => 'জনপ্রিয় লেখক';

  @override
  String get anonymousUser => 'বেনামী';

  @override
  String get newBadge => 'নতুন';

  @override
  String get chapterDecisionPoll => 'অধ্যায়ের শেষের সিদ্ধান্ত সমীক্ষা';

  @override
  String get pollClosed => 'সমাপ্ত';

  @override
  String pollSubtitleDesc(int count) {
    return 'লেখক সর্বাধিক ভোটের ভিত্তিতে পরবর্তী অধ্যায় তৈরি করতে পারেন • $count ভোট';
  }

  @override
  String pollVoteCount(int count) {
    return '$count ভোট';
  }

  @override
  String get endOfChapterPollTitle =>
      'অধ্যায়ের শেষের সিদ্ধান্ত / ভবিষ্যদ্বাণী সমীক্ষা';

  @override
  String get addEndOfChapterPoll => 'অধ্যায়ের শেষে সমীক্ষা যোগ করুন';

  @override
  String get endOfChapterPollDesc =>
      'পাঠকরা অধ্যায়ের শেষে গল্পের পছন্দের উপর ভোট দিতে পারেন।';

  @override
  String get updateChapterAndPollDesc =>
      'পরিবর্তন এবং সমীক্ষা সেটিংস আপডেট করুন।';

  @override
  String get pollBadge => 'সমীক্ষা';

  @override
  String get versionHistory => 'Version History';

  @override
  String get versionPreview => 'Version Preview';

  @override
  String get restoreThisVersion => 'Restore this version';

  @override
  String get restoreVersionDialogTitle => 'Restore this version?';

  @override
  String get restoreVersionDialogDesc =>
      'The editor text will be replaced with this version. It is not published; save when you are ready. The change is kept as a new version so it can be undone.';

  @override
  String get versionSourceInitial => 'Original';

  @override
  String get versionSourceRestore => 'Restored';

  @override
  String get versionSourceSave => 'Saved';

  @override
  String get versionLatest => 'Latest';

  @override
  String get versionNoText => 'This version has no text.';

  @override
  String get versionNoHistory =>
      'No versions yet. They appear here each time you save.';

  @override
  String get versionLoadFailed => 'Could not load versions.';

  @override
  String get versionRestoredSnackbar =>
      'Version restored. It will be added as a new version when you save.';

  @override
  String get wordsUnit => 'words';

  @override
  String get vsCurrentText => 'vs. current text';

  @override
  String differingParagraphs(int count) {
    return '$count differing paragraphs';
  }

  @override
  String get whatHappenedPreviously => 'What Happened in Previous Chapters?';

  @override
  String get onDeviceAiSummary => '🤖 On-Device AI Summary';

  @override
  String get smartRecapReminder => '📖 Smart Recap';

  @override
  String get recapUnderstood => 'Got it, I remember';

  @override
  String get summarizingChapter => 'Summarizing chapter...';

  @override
  String get localAiAnalyzing => 'On-device AI model is analyzing...';

  @override
  String get chapterSummaryAiTitle => 'Chapter Summary (Codex AI)';

  @override
  String get chapterSummaryTitle => 'Chapter Summary';

  @override
  String get copySummary => 'Copy Summary';

  @override
  String get summaryCopied => 'Summary copied to clipboard!';

  @override
  String get summarizeAction => 'Summarize';

  @override
  String get summaryFailed => 'Could not generate summary.';
}
