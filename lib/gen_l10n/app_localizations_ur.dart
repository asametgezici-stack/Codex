// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appName => 'کوڈیکس';

  @override
  String get codyTitle => 'کوڈی کا';

  @override
  String get codySubtitle => 'سوائپ کرکے نئی کہانیاں تلاش کریں۔';

  @override
  String get publish => 'شائع کریں۔';

  @override
  String get selectStoryOptional => '1. کہانی منتخب کریں (اختیاری)';

  @override
  String get noStoryNeeded =>
      'آپ کو اپنی پوسٹ کو کہانی سے لنک کرنے کی ضرورت نہیں ہے۔';

  @override
  String get independentPost => 'آزاد پوسٹ';

  @override
  String get selectColor => 'رنگ منتخب کریں۔';

  @override
  String get sendMessage => 'بطور پیغام بھیجیں۔';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nمیں نے کوڈیکس ایپ پر اس عظیم کوڈی کو دریافت کیا! ✨\nابھی ڈاؤن لوڈ کریں: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'کوڈی بنائیں';

  @override
  String get livePreview => 'لائیو پیش نظارہ';

  @override
  String get quoteHint => 'یہاں ایک شاندار اقتباس لکھیں...';

  @override
  String get gradientPresets => 'گریڈینٹ پیش سیٹ';

  @override
  String get codySuccess => 'کوڈی کو کامیابی کے ساتھ شامل کیا گیا! 🎉';

  @override
  String get codyEmpty => 'ابھی تک کوئی کوڈی نہیں ہے۔';

  @override
  String get saved => 'محفوظ کیا گیا۔';

  @override
  String get savedTeasersSubtitle => 'آپ کی محفوظ کردہ پوسٹس';

  @override
  String get noSavedTeasers => 'آپ نے ابھی تک کوئی پوسٹ محفوظ نہیں کی ہے۔';

  @override
  String get readingList => 'پڑھنے کی فہرست';

  @override
  String get premiumMembership => 'پریمیم ممبرشپ';

  @override
  String get premiumBenefit => 'لامحدود پڑھنا اور لکھنا';

  @override
  String get readingHistory => 'تاریخ پڑھنا';

  @override
  String get coinStore => 'سکے کی دکان';

  @override
  String get dayMode => 'دن کا موڈ';

  @override
  String get nightMode => 'نائٹ موڈ';

  @override
  String get helpSupport => 'مدد اور تعاون';

  @override
  String get shareApp => 'ایپ شیئر کریں۔';

  @override
  String get viewProfile => 'پروفائل دیکھیں';

  @override
  String get shareAppText =>
      'کوڈیکس - کہانی پڑھنے اور لکھنے کا پلیٹ فارم\n\nہزاروں کہانیاں دریافت کریں، خود لکھیں!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'دریافت کریں۔';

  @override
  String get noDiscoverContent =>
      'ابھی تک دریافت کرنے کے لیے کوئی مواد نہیں ہے۔';

  @override
  String sharedTeaser(String title) {
    return 'ایک کوڈی کا اشتراک کیا: $title';
  }

  @override
  String sentTo(String name) {
    return '$name کو بھیجا گیا';
  }

  @override
  String get sendToFriend => 'دوست کو بھیجیں۔';

  @override
  String get searchFriend => 'دوستوں کو تلاش کریں...';

  @override
  String get ok => 'ٹھیک ہے';

  @override
  String get cancel => 'منسوخ کریں۔';

  @override
  String get delete => 'حذف کریں۔';

  @override
  String error(String errorMessage) {
    return 'خرابی: $errorMessage';
  }

  @override
  String get loading => 'لوڈ ہو رہا ہے...';

  @override
  String get trendingStories => 'ٹرینڈنگ کہانیاں 🔥';

  @override
  String get bestOfWeek => 'ہفتہ کا بہترین';

  @override
  String get bestOfWeekDesc => 'اس ہفتے سب سے زیادہ پڑھا۔';

  @override
  String get hiddenGems => 'پوشیدہ جواہرات';

  @override
  String get hiddenGemsDesc => 'دریافت ہونے کا انتظار ہے۔';

  @override
  String get shortAndSweet => 'شارٹ اینڈ سویٹ';

  @override
  String get shortAndSweetDesc => 'کہانیاں آپ ایک ہی نشست میں ختم کر سکتے ہیں۔';

  @override
  String get featuredCollections => 'نمایاں مجموعے۔';

  @override
  String get freshAuthors => 'تازہ مصنفین 🌟';

  @override
  String get waitingToBeDiscovered => 'دریافت ہونے کا انتظار 💎';

  @override
  String get whatsYourMood => 'آپ کا کیا مزاج ہے؟';

  @override
  String get moodSad => 'اداس';

  @override
  String get moodExciting => 'دلچسپ';

  @override
  String get moodRomantic => 'رومانوی';

  @override
  String get moodScary => 'ڈراونا۔';

  @override
  String get moodRelaxing => 'آرام دہ';

  @override
  String get moodMysterious => 'پراسرار';

  @override
  String get moodFunny => 'مضحکہ خیز';

  @override
  String get processing => 'پروسیسنگ...';

  @override
  String get save => 'محفوظ کریں۔';

  @override
  String get update => 'اپڈیٹ کریں۔';

  @override
  String get add => 'شامل کریں۔';

  @override
  String get close => 'بند';

  @override
  String get send => 'بھیجیں۔';

  @override
  String get share => 'شیئر کریں۔';

  @override
  String get message => 'پیغام';

  @override
  String get linkCopied => 'لنک کلپ بورڈ پر کاپی ہو گیا۔';

  @override
  String get edit => 'ترمیم کریں۔';

  @override
  String get remove => 'ہٹا دیں۔';

  @override
  String get unknown => 'نامعلوم';

  @override
  String get status => 'حیثیت';

  @override
  String get reject => 'رد کرنا';

  @override
  String get pay => 'ادا کریں۔';

  @override
  String get price => 'قیمت';

  @override
  String get yes => 'جی ہاں';

  @override
  String get no => 'نہیں';

  @override
  String get all => 'تمام';

  @override
  String loginFailed(String error) {
    return 'لاگ ان ناکام: $error';
  }

  @override
  String generalError(String message) {
    return 'عمومی خرابی: $message';
  }

  @override
  String get googleUser => 'گوگل صارف';

  @override
  String get defaultBioReader => 'ہیلو، میں ایک نیا قاری ہوں!';

  @override
  String get defaultBioWriter => 'ہیلو، میں ایک نیا مصنف ہوں!';

  @override
  String get fillAllFields => 'براہ کرم تمام فیلڈز کو پُر کریں۔';

  @override
  String get ageRestrictionError =>
      'اس ایپ کو استعمال کرنے کے لیے آپ کی عمر کم از کم 13 سال ہونی چاہیے۔';

  @override
  String get unknownError => 'ایک خرابی پیش آگئی، براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get login => 'لاگ ان';

  @override
  String get signup => 'سائن اپ کریں۔';

  @override
  String get email => 'ای میل';

  @override
  String get invalidEmail => 'آپ نے ایک غلط ای میل پتہ درج کیا ہے۔';

  @override
  String get username => 'صارف نام';

  @override
  String get usernameHint => 'مثال: کتابی کیڑا';

  @override
  String get usernameLengthError => 'کم از کم 4 حروف۔';

  @override
  String get usernameSpaceError => 'خالی جگہوں پر مشتمل نہیں ہو سکتا۔';

  @override
  String get password => 'پاس ورڈ';

  @override
  String get passwordLengthError => 'کم از کم 6 حروف۔';

  @override
  String get gender => 'جنس';

  @override
  String get female => 'خاتون';

  @override
  String get male => 'مرد';

  @override
  String get preferNotToSay => 'نہ کہنے کو ترجیح دیں۔';

  @override
  String get birthDate => 'تاریخ پیدائش';

  @override
  String get select => 'منتخب کریں۔';

  @override
  String get or => 'یا';

  @override
  String get google => 'گوگل';

  @override
  String get noAccountSignup => 'اکاؤنٹ نہیں ہے؟ سائن اپ کریں۔';

  @override
  String get haveAccountLogin => 'پہلے سے ہی اکاؤنٹ ہے؟ لاگ ان';

  @override
  String get oneLastStep => 'ایک آخری قدم! 🎉';

  @override
  String get completeInfoToContinue =>
      'جاری رکھنے کے لیے اپنی معلومات مکمل کریں۔';

  @override
  String get chooseUsername => 'صارف نام کا انتخاب کریں۔';

  @override
  String get completeRegistration => 'مکمل رجسٹریشن';

  @override
  String get loginNeededTitle => 'لاگ ان کی ضرورت ہے۔';

  @override
  String get loginNeededSubtitle =>
      'اس عمل کو انجام دینے کے لیے آپ کو لاگ ان کرنے کی ضرورت ہے۔';

  @override
  String get signInWithGoogle => 'گوگل کے ساتھ سائن ان کریں۔';

  @override
  String get signInWithApple => 'ایپل کے ساتھ سائن ان کریں۔';

  @override
  String get otherLoginOptions => 'لاگ ان کے دیگر اختیارات';

  @override
  String get writerPortal => 'رائٹر پورٹل';

  @override
  String get continuingStories => 'جاری ہے۔';

  @override
  String get completedStories => 'مکمل';

  @override
  String get saving => 'محفوظ کر رہا ہے...';

  @override
  String get storyPublished => 'کہانی شائع ہو گئی!';

  @override
  String get draftCreated => 'ڈرافٹ تیار ہو گیا!';

  @override
  String get writeNewStory => 'نئی کہانی لکھیں۔';

  @override
  String get noCompletedStories =>
      'آپ کے پاس ابھی تک کوئی مکمل کہانیاں نہیں ہیں۔';

  @override
  String get noStoriesYet => 'آپ کے پاس ابھی تک کوئی کہانیاں نہیں ہیں۔';

  @override
  String get untitled => 'غیر عنوان';

  @override
  String get draft => 'ڈرافٹ';

  @override
  String get createNewStory => 'نئی کہانی تخلیق کریں۔';

  @override
  String get create => 'تخلیق کریں۔';

  @override
  String get selectCover => 'کور منتخب کریں۔';

  @override
  String get storyTitleLabel => 'کہانی کا عنوان';

  @override
  String get categoriesLabel => 'زمرہ جات (صرف 1 منتخب کریں)';

  @override
  String get selectCategory => 'زمرہ منتخب کریں۔';

  @override
  String get selectCategorySingle => 'زمرہ منتخب کریں (صرف 1)';

  @override
  String get heroes => 'ہیرو';

  @override
  String get addCharacterName => 'کردار کا نام شامل کریں۔';

  @override
  String get targetAudience => 'سامعین کو ہدف بنائیں';

  @override
  String get adultLabel => 'بالغ (18+)';

  @override
  String get descriptionIntro => 'تفصیل / تعارف';

  @override
  String get writeIntroWithAI => 'AI کے ساتھ تعارف لکھیں۔';

  @override
  String get summaryHint =>
      'ایک تعارف یا خلاصہ لکھیں جو قارئین کو متاثر کرے...';

  @override
  String get addTagHint => 'ٹیگ شامل کریں (انٹر دبائیں)';

  @override
  String get copyrights => 'کاپی رائٹ';

  @override
  String get copyrightType => 'کاپی رائٹ کی قسم';

  @override
  String get allRightsReserved => 'جملہ حقوق محفوظ ہیں۔';

  @override
  String get allRightsReservedDesc =>
      'مصنف اس کام کے تمام حقوق کا مالک ہے۔ اس کا کوئی حصہ بغیر اجازت کے دوبارہ پیش نہیں کیا جا سکتا۔';

  @override
  String get publicDomain => 'عوامی ڈومین';

  @override
  String get publicDomainDesc =>
      'یہ کام کاپی رائٹ کی پابندیوں سے پاک ہے۔ کوئی بھی اسے استعمال، ترمیم اور تقسیم کر سکتا ہے۔';

  @override
  String get creativeCommonsAttribution => 'تخلیقی العام (انتساب)';

  @override
  String get creativeCommonsAttributionDesc =>
      'دوسرے لوگ اس کام کا اشتراک اور موافقت کر سکتے ہیں جب تک کہ وہ مصنف کو مناسب کریڈٹ دیں۔';

  @override
  String get creativeCommonsNonCommercial => 'تخلیقی العام (غیر تجارتی)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'دوسرے اس کام کو کریڈٹ کے ساتھ صرف غیر تجارتی مقاصد کے لیے بانٹ سکتے ہیں اور ڈھال سکتے ہیں۔';

  @override
  String get copyrightAccept =>
      'میں نے کاپی رائٹ کے اصول پڑھ لیے ہیں اور میں اس بات سے اتفاق کرتا ہوں کہ میری کہانی اصل ہے۔';

  @override
  String get aiRequirementWarning =>
      'براہ کرم AI کے لیے عنوان، زمرہ اور کم از کم ایک کریکٹر درج کریں۔';

  @override
  String get aiGenerating => 'AI کہانی کا تعارف لکھ رہا ہے... 🤖';

  @override
  String get introCreated => 'تعارف بنایا گیا! ✨';

  @override
  String get aiNoResponse => 'AI جواب نہیں دے سکا۔';

  @override
  String get draftManagement => 'ڈرافٹ مینجمنٹ';

  @override
  String get published => 'شائع شدہ';

  @override
  String get completed => 'مکمل';

  @override
  String get storyCompletedMsg =>
      'کہانی کو مکمل کے بطور نشان زد کیا جائے گا۔\nاس سے پتہ چلتا ہے کہ کہانی ختم ہو چکی ہے اور کوئی نیا باب نہیں آئے گا۔\n\nکہانی \'مکمل\' ٹیب میں چلی جائے گی۔';

  @override
  String get storyContinuingMsg =>
      'کہانی کو ONGOING کے بطور نشان زد کیا جائے گا اور \'جاری\' ٹیب میں منتقل کر دیا جائے گا۔';

  @override
  String get completeStoryQuestion => 'مکمل کہانی؟';

  @override
  String get continueStoryQuestion => 'کہانی جاری رکھیں؟';

  @override
  String get storyCompletedSuccess => 'کہانی مکمل! 🎉';

  @override
  String get storyReactivated => 'کہانی دوبارہ فعال ہو گئی۔';

  @override
  String get editStoryDetails => 'کہانی کی تفصیلات میں ترمیم کریں۔';

  @override
  String get isStoryPaidQuestion => 'کیا یہ کہانی ادا کی جائے گی؟';

  @override
  String get publishing => 'شائع ہو رہا ہے...';

  @override
  String get storyPublishedSuccess => 'کہانی شائع!';

  @override
  String get chapterUpdated => 'باب اپ ڈیٹ!';

  @override
  String get chapterAdded => 'باب شامل کیا گیا۔';

  @override
  String get wordCountBonus => '🌟 1000+ الفاظ! پوائنٹس حاصل کئے۔';

  @override
  String get chapterDeleted => 'باب حذف کر دیا گیا۔';

  @override
  String get deleteStoryQuestion => 'کہانی کو حذف کریں؟';

  @override
  String get deleteStoryWarning =>
      'اس کارروائی کو کالعدم نہیں کیا جا سکتا۔\n\n- کہانی کو ڈیٹا بیس سے حذف کر دیا جائے گا۔\n- تمام ابواب حذف کر دیے جائیں گے۔\n- اسے قارئین کی لائبریریوں سے ہٹا دیا جائے گا۔\n\nکیا آپ کو یقین ہے؟';

  @override
  String get yesDelete => 'ہاں، حذف کریں۔';

  @override
  String get generalStats => 'عمومی اعدادوشمار';

  @override
  String get totalWords => 'کل الفاظ';

  @override
  String get totalComments => 'کل تبصرے';

  @override
  String get totalLikes => 'کل لائکس';

  @override
  String get readDuration => 'دورانیہ پڑھیں';

  @override
  String get chapterInteractionAnalysis => 'باب تعامل کا تجزیہ';

  @override
  String get mostRatedChapter => 'سب سے زیادہ درجہ بندی والا باب';

  @override
  String get mostCommentedChapter => 'سب سے زیادہ تبصرہ کردہ باب';

  @override
  String get scopeAnalysis => 'دائرہ کار تجزیہ';

  @override
  String get longestChapter => 'سب سے طویل باب';

  @override
  String get shortestChapter => 'مختصر ترین باب';

  @override
  String get noData => 'کوئی ڈیٹا نہیں۔';

  @override
  String get noChaptersAdded => 'ابھی تک کوئی باب شامل نہیں کیا گیا۔';

  @override
  String get scheduled => 'طے شدہ';

  @override
  String get publishToAddChapters =>
      'ابواب شامل کرنے کے لیے پہلے کہانی شائع کریں۔';

  @override
  String get writeNewChapter => 'نیا باب لکھیں۔';

  @override
  String get untitledChapter => 'بلا عنوان باب';

  @override
  String get editorLoadError => 'ایڈیٹر لوڈ کی خرابی۔';

  @override
  String get chapterUpper => 'باب';

  @override
  String get aiWriterAssistant => '✨ AI رائٹر اسسٹنٹ';

  @override
  String get continueStory => 'کہانی جاری رکھیں';

  @override
  String get aiContinueDesc => 'پچھلے ابواب کا تجزیہ کرتا ہے اور جاری رہتا ہے۔';

  @override
  String get createDraftScene => 'ڈرافٹ / منظر بنائیں';

  @override
  String get aiDraftDesc => 'موضوع اور کردار دیں، منظر بنائیں۔';

  @override
  String get fixGrammar => 'گرائمر اور فلو کو درست کریں۔';

  @override
  String get aiFixDesc => 'موجودہ متن میں ترمیم کریں۔';

  @override
  String get sceneCreator => 'منظر تخلیق کار';

  @override
  String get sceneTopic => 'منظر کا موضوع / واقعہ';

  @override
  String get sceneTopicHint => 'مثال کے طور پر: احمد کو ایک پرانا سینہ ملا...';

  @override
  String get sceneCharacters => 'منظر میں کردار';

  @override
  String get sceneCharactersHint => 'مثال: احمد، عیس...';

  @override
  String get aiReadingHistory => 'پچھلے ابواب کو پڑھنا اور جاری رکھنا... 📖';

  @override
  String get storyContinued => 'کہانی جاری رہی! ✨';

  @override
  String get turkish => 'ترکی';

  @override
  String get english => 'انگریزی';

  @override
  String get russian => 'روسی';

  @override
  String get german => 'جرمن';

  @override
  String get french => 'فرانسیسی';

  @override
  String get spanish => 'ہسپانوی';

  @override
  String get italian => 'اطالوی';

  @override
  String get aiThinking => 'AI سوچ رہا ہے... 🤖';

  @override
  String get added => 'شامل کیا گیا۔';

  @override
  String get aiResults => 'AI نتائج';

  @override
  String get publishingOptions => 'اشاعت کے اختیارات';

  @override
  String get publishNow => 'ابھی شائع کریں۔';

  @override
  String get publishNowDesc => 'باب فوراً ظاہر ہو جاتا ہے۔';

  @override
  String get schedulePublish => 'شیڈول شائع کریں۔';

  @override
  String get schedulePublishDesc =>
      'تاریخ اور وقت منتخب کرنے کے لیے اسکرول کریں۔';

  @override
  String get selectDate => 'تاریخ منتخب کریں۔';

  @override
  String get deleteChapter => 'باب حذف کریں۔';

  @override
  String get deleteChapterConfirm =>
      'کیا آپ واقعی اس باب کو حذف کرنا چاہتے ہیں؟';

  @override
  String get draftSaved => 'مسودہ محفوظ ہو گیا۔';

  @override
  String get editChapter => 'باب میں ترمیم کریں۔';

  @override
  String get newChapter => 'نیا باب';

  @override
  String get chapterTitleLabel => 'باب کا عنوان';

  @override
  String wordCount(int count) {
    return '$count الفاظ';
  }

  @override
  String get attention => 'توجہ!';

  @override
  String get seederWarning =>
      'اس سے ڈیٹا بیس میں 50 صارفین اور سینکڑوں کہانیاں شامل ہو جائیں گی۔ جاری رکھیں؟';

  @override
  String get seederSuccess => 'ٹیسٹ ڈیٹا کامیابی سے بنایا گیا!';

  @override
  String get fixingData =>
      'ڈیٹا کو درست کیا جا رہا ہے... براہ کرم انتظار کریں۔';

  @override
  String get dataFixed =>
      'ڈیٹا کامیابی سے طے ہو گیا! آپ ابھی تلاش کر سکتے ہیں۔';

  @override
  String get logoUpdated => 'لوگو اپ ڈیٹ ہو گیا!';

  @override
  String get logoReset => 'ڈیفالٹ لوگو پر ری سیٹ کریں۔';

  @override
  String get paymentSuccess => 'ادائیگی کامیاب۔';

  @override
  String get requestRejected => 'درخواست مسترد کر دی گئی۔';

  @override
  String get userVerified => 'صارف کی تصدیق ہو گئی! بلیو ٹک دیا گیا۔';

  @override
  String get featuredLimitError =>
      'آپ نمائش کے لیے صرف 5 کتابیں شامل کر سکتے ہیں۔';

  @override
  String get addedToFeatured => 'کتاب کو شوکیس میں شامل کر دیا گیا!';

  @override
  String get removedFromFeatured => 'کتاب کو شوکیس سے ہٹا دیا گیا!';

  @override
  String get addNewPackage => 'نیا پیکیج شامل کریں۔';

  @override
  String get editPackage => 'پیکیج میں ترمیم کریں۔';

  @override
  String get coinAmountHint => 'سکے کی رقم (سابق: 100)';

  @override
  String get priceHint => 'قیمت (TL) (EX: 39.99)';

  @override
  String get deleteConfirmation => 'تصدیق کو حذف کریں۔';

  @override
  String get packageDeleteWarning => 'اس پیکیج کو اسٹور سے ہٹا دیا جائے گا۔';

  @override
  String get adminPanel => 'ایڈمن پینل';

  @override
  String get dashboard => 'ڈیش بورڈ';

  @override
  String get sales => 'سیلز';

  @override
  String get payments => 'ادائیگیاں';

  @override
  String get approvals => 'منظوری';

  @override
  String get store => 'اسٹور';

  @override
  String get showcase => 'شوکیس';

  @override
  String get settings => 'سیٹنگز';

  @override
  String get generalStatus => 'عمومی حیثیت';

  @override
  String get totalRevenue => 'کل آمدنی';

  @override
  String get totalExpense => 'کل خرچ';

  @override
  String get netProfit => 'خالص منافع';

  @override
  String get totalSales => 'کل سیلز';

  @override
  String get paidRequests => 'ادا شدہ درخواستیں';

  @override
  String get databaseTools => 'ڈیٹا بیس ٹولز';

  @override
  String get createTestData => 'ٹیسٹ ڈیٹا بنائیں (50 صارف)';

  @override
  String get fixData => 'موجودہ ڈیٹا کو درست کریں (مطلوبہ الفاظ شامل کریں)';

  @override
  String get searchNameOrEmail => 'نام یا ای میل تلاش کریں۔';

  @override
  String get noRecordFound => 'کوئی ریکارڈ نہیں ملا۔';

  @override
  String get noRequests => 'کوئی اپیل نہیں۔';

  @override
  String get noPendingRequests => 'کوئی زیر التواء اپیلیں نہیں۔';

  @override
  String get noEmail => 'کوئی ای میل نہیں';

  @override
  String get noPackagesAdd => 'کوئی پیکجز نہیں۔ شامل کریں (+)';

  @override
  String get codexCoin => 'کوڈیکس کوائن';

  @override
  String get searchBookTitle => 'کتاب کا عنوان تلاش کریں...';

  @override
  String get bookNotFound => 'کتاب نہیں ملی۔';

  @override
  String showcaseNumber(int number) {
    return 'شوکیس نمبر: $number';
  }

  @override
  String get addToShowcase => 'شوکیس میں شامل کریں۔';

  @override
  String get full5of5 => 'مکمل (5/5)';

  @override
  String get appearanceLogo => 'ظاہری شکل اور لوگو';

  @override
  String get currentLogo => 'موجودہ لوگو';

  @override
  String get uploadLogo => 'لوگو اپ لوڈ کریں۔';

  @override
  String get resetToDefault => 'ڈیفالٹ پر ری سیٹ کریں۔';

  @override
  String logoSize(int size) {
    return 'لوگو کا سائز: ${size}px';
  }

  @override
  String get themeColors => 'تھیم کے رنگ';

  @override
  String get primaryColor => 'بنیادی رنگ';

  @override
  String get backgroundColor => 'پس منظر کا رنگ';

  @override
  String get pickColor => 'رنگ چنیں۔';

  @override
  String get editorsChoice => 'ایڈیٹر کا انتخاب';

  @override
  String get readNow => 'ابھی پڑھیں';

  @override
  String get storiesOfTheDay => 'دن کی کہانیاں 📅';

  @override
  String get completedStoriesSection => 'مکمل کہانیاں ✅';

  @override
  String get codexPicks => 'کوڈیکس پکس ✨';

  @override
  String get immersiveStories => 'دلفریب کہانیاں 😲';

  @override
  String get codexOriginals => 'کوڈیکس اوریجنلز';

  @override
  String get popularTrend => 'مقبول اور رجحان ساز';

  @override
  String get browseCategories => 'زمرہ جات کو براؤز کریں۔';

  @override
  String get homeTab => 'گھر';

  @override
  String get exploreTab => 'دریافت کریں۔';

  @override
  String get writeTab => 'لکھیں۔';

  @override
  String get libraryTab => 'لائبریری';

  @override
  String get profileTab => 'پروفائل';

  @override
  String get codexAiEnabled => 'کوڈیکس AI فعال ہے۔';

  @override
  String get aiRequirementTitle => '💡 سسٹم کے تقاضے';

  @override
  String get aiRequirementBody =>
      'Codex AI ایک اعلیٰ کارکردگی والی ذہانت ہے جو کہانی کے کرداروں کے ساتھ حقیقی وقت میں تعامل کی اجازت دیتی ہے۔ بہترین تجربے کے لیے، ہم مندرجہ ذیل تفصیلات کی تجویز کرتے ہیں:';

  @override
  String get aiWarningRisk =>
      '⚠️ انتباہ: تقاضوں کے نیچے والے آلات میں وقفہ یا غیر متوقع کریش ہو سکتا ہے۔';

  @override
  String get aiMinRam => '• کم از کم 4GB RAM (6GB+ تجویز کردہ)';

  @override
  String get aiGpuRequired => '• OpenCL سپورٹ کے ساتھ GPU';

  @override
  String get startAiChat => 'AI چیٹ شروع کریں۔';

  @override
  String get writersOfWeek => 'ہفتہ کے مصنفین';

  @override
  String get mostActive => 'سب سے زیادہ فعال';

  @override
  String get continueReading => 'پڑھنا جاری رکھیں';

  @override
  String get whereYouLeftOff => 'جہاں آپ نے چھوڑ دیا۔';

  @override
  String get noStories => 'ابھی تک کوئی کہانیاں نہیں۔';

  @override
  String get writersFlow => 'مصنفین کا بہاؤ';

  @override
  String get storyDownloading => 'کہانی ڈاؤن لوڈ ہو رہی ہے...';

  @override
  String get downloadComplete => 'ڈاؤن لوڈ مکمل!';

  @override
  String get deleteConfirmationTitle => 'حذف کریں؟';

  @override
  String get deleteConfirmationBody =>
      'یہ کہانی آپ کے آلے سے حذف کر دی جائے گی۔';

  @override
  String get downloadsDeleted => 'ڈاؤن لوڈز حذف ہو گئے۔';

  @override
  String get addedToLibrary => 'لائبریری میں شامل کر دیا گیا!';

  @override
  String get removedFromLibrary => 'لائبریری سے ہٹا دیا گیا۔';

  @override
  String get offlineWarning => 'کوئی انٹرنیٹ اور کہانی ڈاؤن لوڈ نہیں ہوئی۔';

  @override
  String get offlineSelectChapter =>
      'آف لائن موڈ: براہ کرم ایک باب منتخب کریں۔';

  @override
  String get noChapters => 'ابھی تک کوئی باب نہیں۔';

  @override
  String get chapter => 'باب';

  @override
  String get chapters => 'ابواب';

  @override
  String get chapterNotDownloaded => 'یہ باب ڈاؤن لوڈ نہیں ہوا ہے!';

  @override
  String get lockedChapter => 'مقفل باب';

  @override
  String get lockedContentWarning =>
      'یہ ایک کوڈیکس اوریجنل مواد ہے۔ آپ کو پڑھنے کے لیے انلاک کرنا ضروری ہے۔';

  @override
  String get unlock => 'غیر مقفل کریں۔';

  @override
  String get unlockCost => 'لاگت: 5 سکے';

  @override
  String get chapterUnlockedEnjoy => 'باب کھلا! لطف اٹھائیں';

  @override
  String get insufficientCoins => 'ناکافی سکے';

  @override
  String get insufficientCoinsBody =>
      'آپ کے پاس کافی بیلنس نہیں ہے۔ اسٹور پر جائیں؟';

  @override
  String get goToStore => 'اسٹور پر جائیں۔';

  @override
  String get tipSent => 'ٹپ بھیجی گئی!';

  @override
  String get supportAuthor => 'سپورٹ مصنف';

  @override
  String get supportAuthorBody =>
      'اگر آپ کو یہ کہانی پسند ہے، تو آپ مصنف کی حمایت کے لیے سکے بھیج سکتے ہیں۔';

  @override
  String get likes => 'پسند کرتا ہے۔';

  @override
  String get comments => 'تبصرے';

  @override
  String get views => 'مناظر';

  @override
  String get readingTime => 'منٹ پڑھیں';

  @override
  String get offlineMode => 'آف لائن موڈ';

  @override
  String get storyDownloadedOfflineMsg =>
      'یہ کہانی ڈاؤن لوڈ ہے۔ آپ پڑھنا شروع کر سکتے ہیں۔';

  @override
  String get deleteOfflineData => 'کہانی کو حذف کریں (آف لائن ڈیٹا)';

  @override
  String get noInternetOrStoryNotFound => 'کوئی انٹرنیٹ یا کہانی نہیں ملی۔';

  @override
  String get author => 'مصنف';

  @override
  String get noSummary => 'کوئی خلاصہ نہیں۔';

  @override
  String get summary => 'خلاصہ';

  @override
  String get characters => 'ہیرو';

  @override
  String get adultWarning => 'بالغ (18+)';

  @override
  String get general => 'جنرل';

  @override
  String get copyrightUnknown => 'کاپی رائٹ نامعلوم';

  @override
  String get startReading => 'پڑھنا شروع کریں۔';

  @override
  String get youMayAlsoLike => 'آپ بھی پسند کر سکتے ہیں';

  @override
  String get cost5Coins => 'لاگت: 5 سکے';

  @override
  String get chapterUnlockedMsg => 'باب کھلا! لطف اٹھائیں';

  @override
  String get tipSentMsg => 'ٹپ بھیجی گئی!';

  @override
  String get downloadCompleteMsg => 'ڈاؤن لوڈ مکمل!';

  @override
  String get insufficientBalance => 'ناکافی بیلنس';

  @override
  String get tipSentSuccess => 'ٹپ بھیجی گئی! 🎉';

  @override
  String get chapterLockedTitle => 'باب بند';

  @override
  String get chapterLockedDesc =>
      'آپ کو اس کوڈیکس اوریجنل باب کو پڑھنے کے لیے کھولنا چاہیے۔';

  @override
  String get unlockWith5Coins => '5 سککوں کے ساتھ انلاک کریں۔';

  @override
  String get addInlineComment => 'ان لائن تبصرہ شامل کریں۔';

  @override
  String get commentedText => 'تبصرہ کردہ متن:';

  @override
  String get yourComment => 'آپ کا تبصرہ:';

  @override
  String get writeYourOpinion => 'اپنی رائے لکھیں...';

  @override
  String get saveComment => 'تبصرہ محفوظ کریں۔';

  @override
  String get inlineCommentSaved => 'ان لائن تبصرہ محفوظ ہو گیا!';

  @override
  String get chapterComments => 'باب کے تبصرے';

  @override
  String get inlineComments => 'ان لائن تبصرے';

  @override
  String get beFirstToComment => 'تبصرہ کرنے والے پہلے بنیں!';

  @override
  String get noInlineComments =>
      'ابھی تک کوئی ان لائن تبصرے نہیں ہیں۔ ایک شامل کرنے کے لیے متن منتخب کریں!';

  @override
  String get writeChapterComment => 'اپنا تبصرہ لکھیں...';

  @override
  String get commentSent => 'تبصرہ بھیج دیا!';

  @override
  String get appearanceSettings => 'ظاہری شکل کی ترتیبات';

  @override
  String get theme => 'تھیم';

  @override
  String get dayTheme => 'دن';

  @override
  String get sepiaTheme => 'سیپیا';

  @override
  String get nightTheme => 'رات';

  @override
  String get fontSize => 'فونٹ کا سائز';

  @override
  String get fontType => 'فونٹ کی قسم';

  @override
  String get defaultFont => 'طے شدہ';

  @override
  String get serifFont => 'سیرف';

  @override
  String get monospaceFont => 'مونو اسپیس';

  @override
  String get supportWriterTitle => 'سپورٹ رائٹر 🎁';

  @override
  String get supportWriterDesc => 'مصنف کا شکریہ ادا کرنے کے لیے سکے بھیجیں۔';

  @override
  String get editProfile => 'پروفائل میں ترمیم کریں۔';

  @override
  String get setProfilePic => 'پروفائل پکچر سیٹ کریں۔';

  @override
  String get setCoverPic => 'کور پکچر سیٹ کریں۔';

  @override
  String get usernameError =>
      'صارف کا نام کم از کم 4 حروف کا ہونا چاہیے اور کوئی خالی جگہ نہیں ہونی چاہیے۔';

  @override
  String get basicInfo => 'بنیادی معلومات';

  @override
  String get displayName => 'DISPLAY NAME';

  @override
  String get usernameLabel => 'USERNAME';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'تفصیلات';

  @override
  String get location => 'LOCATION';

  @override
  String get birthDateLabel => 'تاریخ پیدائش (DD-MM-YYYY)';

  @override
  String get writingStyle => 'طرز تحریر';

  @override
  String get website => 'ویب سائٹ';

  @override
  String get favGenre => 'پسندیدہ صنف';

  @override
  String get updateFullStory => 'مکمل کہانی کو اپ ڈیٹ کریں۔';

  @override
  String get updated => 'تازہ کاری!';

  @override
  String get writerWallet => 'رائٹر والیٹ 💰';

  @override
  String get pleaseLogin => 'براہ کرم لاگ ان کریں۔';

  @override
  String get walletNotFound => 'والیٹ ڈیٹا نہیں ملا۔';

  @override
  String get activateWallet => 'والیٹ کو چالو کریں۔';

  @override
  String get totalEarnings => 'کل آمدنی';

  @override
  String get earned => 'کمایا';

  @override
  String get commission => 'کمیشن';

  @override
  String get net => 'نیٹ';

  @override
  String get withdrawMoney => 'پیسے نکالو';

  @override
  String get lastTransactions => 'آخری لین دین';

  @override
  String get noTransactions => 'ابھی تک کوئی لین دین نہیں ہوا۔';

  @override
  String get boughtChapter => 'ایک باب خریدا۔';

  @override
  String get withdrawalRequest => 'واپسی کی درخواست';

  @override
  String withdrawableAmount(double amount) {
    return 'واپس لینے کے قابل: $amount ₺';
  }

  @override
  String get fullName => 'پورا نام';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'رقم (TL)';

  @override
  String get submitRequest => 'درخواست جمع کروائیں۔';

  @override
  String get requestReceived => 'واپسی کی درخواست موصول!';

  @override
  String get newFollower => 'نیا پیروکار 🎉';

  @override
  String get startedFollowingYou => 'آپ کو فالو کرنا شروع کر دیا!';

  @override
  String get unfollow => 'پیروی ختم کریں۔';

  @override
  String get follow => 'پیروی کریں۔';

  @override
  String get weeklyRank => 'ہفتہ وار رینک';

  @override
  String youAreRanked(int rank) {
    return 'آپ #$rank کی درجہ بندی میں ہیں';
  }

  @override
  String get readingStats => 'پڑھنے کے اعدادوشمار';

  @override
  String get words => 'الفاظ';

  @override
  String get books => 'کتابیں';

  @override
  String get points => 'پوائنٹس';

  @override
  String get streak => 'سٹریک';

  @override
  String get badgeCollection => 'بیج کا مجموعہ';

  @override
  String get favGenres => 'پسندیدہ انواع';

  @override
  String get viewTable => 'ٹیبل دیکھیں';

  @override
  String get stories => 'کہانیاں';

  @override
  String get boards => 'بورڈز';

  @override
  String get achievements => 'کامیابیاں';

  @override
  String get about => 'کے بارے میں';

  @override
  String get addNewPhoto => 'نئی تصویر شامل کریں۔';

  @override
  String get uploading => 'اپ لوڈ ہو رہا ہے...';

  @override
  String get boardEmpty => 'بورڈ خالی';

  @override
  String get sharePhoto => 'تصویر شیئر کریں۔';

  @override
  String get writeDescription => 'تفصیل لکھیں...';

  @override
  String get fastUploadStarted => 'تیز اپ لوڈ شروع ہو گیا...';

  @override
  String get success => 'کامیابی!';

  @override
  String get deletePhotoWarning =>
      'یہ تصویر آپ کے بورڈ سے مستقل طور پر حذف ہو جائے گی۔';

  @override
  String get photoDeleted => 'تصویر حذف کر دی گئی۔';

  @override
  String get wordHunter => 'ورڈ ہنٹر';

  @override
  String get chapterBeast => 'چیپٹر بیسٹ';

  @override
  String get masterWriter => 'ماسٹر رائٹر';

  @override
  String get wordWizard => 'ورڈ وزرڈ';

  @override
  String get commentator => 'تبصرہ کرنے والا';

  @override
  String get critic => 'تنقیدی';

  @override
  String get phenomenon => 'واقعہ';

  @override
  String get explorer => 'ایکسپلورر';

  @override
  String get streakCatcher => 'اسٹریک پکڑنے والا';

  @override
  String get librarian => 'لائبریرین';

  @override
  String noStoriesInCat(String category) {
    return '\'$category\' میں کوئی کہانیاں نہیں۔';
  }

  @override
  String get messages => 'پیغامات';

  @override
  String get noMessagesYet => 'ابھی تک کوئی پیغامات نہیں ہیں۔';

  @override
  String get searchUser => 'صارف کو تلاش کریں...';

  @override
  String get userNotFound => 'صارف نہیں ملا';

  @override
  String get noChatHistory => 'کوئی تاریخ نہیں۔ ہیلو کہو! 👋';

  @override
  String get photoMessage => '📷 تصویر';

  @override
  String get writeMessage => 'پیغام لکھیں...';

  @override
  String get rooms => 'کمرے';

  @override
  String get pinnedMessages => 'پن کیے ہوئے پیغامات';

  @override
  String slowModeHint(int count) {
    return 'سست موڈ فعال (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return '$roomName میں پیغام...';
  }

  @override
  String get searchMessagesHint => 'پیغامات میں تلاش کریں...';

  @override
  String get channelType => 'چینل کی قسم';

  @override
  String get generalChannel => 'جنرل (ہر کوئی پوسٹ کر سکتا ہے)';

  @override
  String get announcementChannel => 'اعلان چینل';

  @override
  String get onlyAdminsCanPost => 'صرف ایڈمن ہی پوسٹ کر سکتے ہیں۔';

  @override
  String get channelName => 'چینل کا نام';

  @override
  String get readingBuddy => 'پڑھنا دوست';

  @override
  String get matchModeClosed => 'میچ موڈ بند ہے۔';

  @override
  String get matchModeDesc =>
      'آپ جیسی کتابیں پڑھنے والے لوگوں سے ملنے کے لیے میچ سسٹم کو فعال کریں۔\n\nآپ کی تصاویر اور دلچسپیاں آپ کے کارڈ کے طور پر کام کریں گی۔';

  @override
  String get startMatching => 'میچنگ شروع کریں۔';

  @override
  String get whoAreYouLookingFor => 'آپ کس کی تلاش میں ہیں؟';

  @override
  String get everyone => 'ہر کوئی';

  @override
  String get matchFound => '🔥 میچ ملا!';

  @override
  String matchedWith(String name) {
    return 'آپ $name کے ساتھ مماثل ہیں!';
  }

  @override
  String get startChattingDesc =>
      'آپ پیغامات کی اسکرین میں چیٹنگ شروع کر سکتے ہیں۔';

  @override
  String get keepSwiping => 'سوئپ کرتے رہیں';

  @override
  String get writeMessageBtn => 'پیغام لکھیں۔';

  @override
  String get noOneLeft => 'ابھی کوئی میچ باقی نہیں رہا۔';

  @override
  String noOneInCat(String category) {
    return '$category میں کوئی نہیں ملا۔';
  }

  @override
  String get resetHistoryRetry =>
      'تاریخ کو دوبارہ ترتیب دیں اور دوبارہ کوشش کریں۔';

  @override
  String get sameBookReason => 'ایک ہی کتاب پڑھنا 📖';

  @override
  String get commonInterestsReason => 'مشترکہ مفادات 🎭';

  @override
  String get discoverNewReason => 'کسی نئے کو دریافت کریں 👋';

  @override
  String get myLibrary => 'میری لائبریری';

  @override
  String get downloads => 'ڈاؤن لوڈز';

  @override
  String get libraryEmpty =>
      'لائبریری خالی ہے۔\nایکسپلور سے کہانیاں شامل کریں!';

  @override
  String get downloadsEmpty =>
      'کوئی ڈاؤن لوڈ نہیں۔\nآپ کہانی کی تفصیلات سے ڈاؤن لوڈ کر سکتے ہیں۔';

  @override
  String get deletingAllNotifications => 'تمام اطلاعات کو حذف کیا جا رہا ہے...';

  @override
  String get noNotificationsToDelete =>
      'حذف کرنے کے لیے کوئی اطلاعات نہیں ہیں۔';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count اطلاعات کو حذف کر دیا گیا۔';
  }

  @override
  String deleteError(String error) {
    return 'حذف کرنے میں خرابی: $error';
  }

  @override
  String get notifications => 'اطلاعات';

  @override
  String get deleteAllConfirm => 'سبھی کو حذف کریں۔';

  @override
  String get deleteAllWarning =>
      'تمام اطلاعات کو حذف کر دیا جائے گا۔ کیا آپ کو یقین ہے؟';

  @override
  String get profileInfoMissing =>
      'پروفائل کی معلومات غائب ہے۔ نوٹیفکیشن رجسٹریشن کی خرابی۔';

  @override
  String get noNotifications => 'ابھی تک کوئی اطلاع نہیں ہے۔';

  @override
  String get newChapterPrefix => 'نیا باب:';

  @override
  String get newInlineCommentTitle => 'نیا ان لائن تبصرہ 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name نے آپ کے انتخاب پر تبصرہ کیا۔';
  }

  @override
  String get deleteAccountWarning =>
      'اگر آپ 30 دنوں کے اندر لاگ ان ہوتے ہیں تو آپ اپنا اکاؤنٹ بحال کر سکتے ہیں۔\n30 دن کے بعد، تمام ڈیٹا کو مستقل طور پر حذف کر دیا جائے گا۔';

  @override
  String get continueBtn => 'جاری رکھیں';

  @override
  String get securityCheck => 'سیکیورٹی چیک';

  @override
  String get enterPasswordConfirm => 'تصدیق کے لیے پاس ورڈ درج کریں۔';

  @override
  String get verificationRequest => 'تصدیق کی درخواست';

  @override
  String get verificationRequestDesc =>
      'کیا آپ تصدیق کرتے ہیں کہ آپ کا اکاؤنٹ اصلی اور قابل ذکر ہے؟\n\nایڈمن پینل میں ایک درخواست بنائی جائے گی۔';

  @override
  String get submitApplication => 'درخواست جمع کروائیں۔';

  @override
  String get applicationSent => 'درخواست کامیابی کے ساتھ بھیج دی گئی!';

  @override
  String get verifiedAccount => 'تصدیق شدہ اکاؤنٹ';

  @override
  String get applicationUnderReview => 'نظرثانی کے تحت درخواست';

  @override
  String get requestVerification => 'تصدیق کی درخواست کریں۔';

  @override
  String get account => 'اکاؤنٹ';

  @override
  String get logout => 'لاگ آؤٹ';

  @override
  String get codexStore => 'کوڈیکس اسٹور 💎';

  @override
  String get webPaymentNotSupported => 'ویب ادائیگی تعاون یافتہ نہیں ہے۔';

  @override
  String get useMobileForCoins =>
      'سکے خریدنے یا اشتہارات دیکھنے کے لیے براہ کرم ہماری موبائل ایپ استعمال کریں۔';

  @override
  String get paymentFailed => 'ادائیگی ناکام ہو گئی۔';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'کامیابی! $amount سکے بھرے ہوئے ہیں۔';
  }

  @override
  String get freeCoin => 'مفت سکہ';

  @override
  String get watchAdEarnCoin => 'اشتہار دیکھیں، 1 سکہ کمائیں!';

  @override
  String get watch => 'دیکھو';

  @override
  String get googlePlayPackages => 'گوگل پلے پیکجز';

  @override
  String get appStorePackages => 'ایپ اسٹور پیکجز';

  @override
  String get productNotFound => 'پروڈکٹ نہیں ملا۔';

  @override
  String get storeConnectionFailed => 'اسٹور کنکشن ناکام ہوگیا۔';

  @override
  String get leaderboard => 'لیڈر بورڈ 🏆';

  @override
  String get metricWord => 'کلام';

  @override
  String get metricRating => 'درجہ بندی';

  @override
  String get metricFollower => 'پیروکار';

  @override
  String shareImageText(String url) {
    return 'اسے کوڈیکس ایپ پر چیک کریں: $url';
  }

  @override
  String get ended => 'ختم';

  @override
  String get continueReadingBtn => 'پڑھنا جاری رکھیں';

  @override
  String get newMatchGreeting => 'یہ ایک میچ ہے! ہیلو کہو 👋';

  @override
  String get ongoing => 'جاری ہے۔';

  @override
  String get newStory => 'نئی کہانی';

  @override
  String get categorySelectLabel => 'زمرہ کا انتخاب';

  @override
  String get youngAdult => 'نوجوان بالغ';

  @override
  String get newAdult => 'نیا بالغ';

  @override
  String get adult => 'بالغ';

  @override
  String get createStoryTitle => 'کہانی بنائیں';

  @override
  String get createButton => 'بنائیں';

  @override
  String get coverSelect => 'کور کو منتخب کریں۔';

  @override
  String get pickCategory => 'زمرہ منتخب کریں۔';

  @override
  String get addCharacterLabel => 'کردار شامل کریں۔';

  @override
  String get targetAudienceLabel => 'ہدفی سامعین';

  @override
  String get descriptionIntroLabel => 'تعارف / تفصیل';

  @override
  String get aiIntroButton => 'AI کے ساتھ تعارف لکھیں۔';

  @override
  String get introHint => 'اپنی کہانی کا مختصر تعارف کروائیں...';

  @override
  String get addTagLabel => 'ٹیگ شامل کریں۔';

  @override
  String get copyrightsLabel => 'کاپی رائٹس';

  @override
  String get copyrightTypeLabel => 'کاپی رائٹ کی قسم';

  @override
  String get copyrightAcceptLabel =>
      'میں کاپی رائٹس اور قواعد کو قبول کرتا ہوں۔';

  @override
  String get searchHint => 'کتاب، موضوع یا ٹیگ تلاش کریں...';

  @override
  String categorySearchHint(String categoryName) {
    return '$categoryName میں تلاش کریں...';
  }

  @override
  String get works => 'کام کرتا ہے۔';

  @override
  String get woman => 'عورت';

  @override
  String get man => 'آدمی';

  @override
  String get startChatting => 'چیٹنگ شروع کریں۔';

  @override
  String get matchScreenTitle => 'میچ اسکرین';

  @override
  String get filter => 'فلٹر';

  @override
  String get noMatchesLeft => 'کوئی میچ باقی نہیں ہے۔';

  @override
  String noMatchesFilter(String gender) {
    return '$gender میں کوئی مماثلت نہیں';
  }

  @override
  String get resetHistory => 'تاریخ کو دوبارہ ترتیب دیں۔';

  @override
  String get notSpecified => 'متعین نہیں';

  @override
  String get catAction => 'ایکشن';

  @override
  String get catSciFi => 'سائنس فائی';

  @override
  String get catDystopia => 'ڈسٹوپین';

  @override
  String get catFantasy => 'تصور';

  @override
  String get catTeen => 'نوعمر افسانہ';

  @override
  String get catChickLit => 'چِک لِٹ';

  @override
  String get catThriller => 'تھرلر';

  @override
  String get catMystery => 'اسرار';

  @override
  String get catHorror => 'وحشت';

  @override
  String get catWerewolf => 'ویروولف';

  @override
  String get catNonFiction => 'نان فکشن';

  @override
  String get catHumor => 'مزاح';

  @override
  String get catParanormal => 'غیر معمولی';

  @override
  String get catRomance => 'رومانس';

  @override
  String get catSpiritual => 'روحانی';

  @override
  String get catPoetry => 'شاعری';

  @override
  String get catHistorical => 'تاریخی افسانہ';

  @override
  String get catVampire => 'ویمپائر';

  @override
  String get catLiterary => 'ادبی افسانہ';

  @override
  String get catFanfic => 'فینک';

  @override
  String get catDrama => 'ڈرامہ';

  @override
  String get catFuturistic => 'مستقبل پسند';

  @override
  String get catClassics => 'کلاسیکی';

  @override
  String get catBiography => 'سیرت';

  @override
  String get catPhilosophy => 'فلسفہ';

  @override
  String get catNovella => 'ناولیلا';

  @override
  String get cantStopReading => 'پڑھنا نہیں روک سکتا';

  @override
  String get home => 'گھر';

  @override
  String get explore => 'دریافت کریں۔';

  @override
  String get write => 'لکھیں۔';

  @override
  String get library => 'لائبریری';

  @override
  String get profile => 'پروفائل';

  @override
  String get writersOfTheWeek => 'ہفتہ کے مصنفین';

  @override
  String get downloaded => 'ڈاؤن لوڈ کیا گیا۔';

  @override
  String get emptyLibrary =>
      'لائبریری خالی۔ ایکسپلور سے نئی کہانیاں شامل کریں۔';

  @override
  String get emptyDownloads => 'ابھی تک کوئی کہانی ڈاؤن لوڈ نہیں ہوئی۔';

  @override
  String get sendTip => 'ٹپ بھیجیں۔';

  @override
  String get profileTitle => 'پروفائل';

  @override
  String get followers => 'فالورز';

  @override
  String get following => 'پیروی کرنا';

  @override
  String get readingLists => 'مجموعے';

  @override
  String get aboutMe => 'میرے بارے میں';

  @override
  String get joined => 'شامل ہو گئے۔';

  @override
  String get logOut => 'لاگ آؤٹ';

  @override
  String get deleteAccount => 'اکاؤنٹ حذف کریں۔';

  @override
  String get noWorksYet => 'ابھی تک کوئی کام شیئر نہیں کیا گیا ہے۔';

  @override
  String get noReadingLists => 'ابھی تک پڑھنے کی کوئی فہرست نہیں بنائی گئی ہے۔';

  @override
  String get editProfileTitle => 'پروفائل میں ترمیم کریں۔';

  @override
  String get changeProfilePhoto => 'پروفائل تصویر تبدیل کریں۔';

  @override
  String get changeCoverPhoto => 'کور فوٹو تبدیل کریں۔';

  @override
  String get enterUsername => 'صارف نام درج کریں۔';

  @override
  String get bioHint => 'اپنے آپ کو مختصراً بیان کریں...';

  @override
  String get websiteHint => 'ویب سائٹ یا سوشل میڈیا لنک';

  @override
  String get locationHint => 'شہر، ملک';

  @override
  String get saveChanges => 'تبدیلیاں محفوظ کریں۔';

  @override
  String get profileUpdated => 'پروفائل کامیابی کے ساتھ اپ ڈیٹ ہو گیا!';

  @override
  String get uploadingImage => 'تصویر اپ لوڈ ہو رہی ہے...';

  @override
  String get imageUploadError => 'تصویر اپ لوڈ کرنے میں خرابی۔';

  @override
  String get enterValidUrl => 'براہ کرم ایک درست URL درج کریں۔';

  @override
  String get createdBoards => 'بورڈز بنائے';

  @override
  String get earnedBadges => 'کمائے ہوئے بیجز';

  @override
  String get totalPoints => 'کل پوائنٹس';

  @override
  String get userBio => 'صارف کا بائیو';

  @override
  String get noBadgesYet => 'ابھی تک کوئی بیجز نہیں ملے۔';

  @override
  String get supportButton => 'حمایت';

  @override
  String get sendGift => 'گفٹ بھیجیں۔';

  @override
  String get gift => 'تحفہ';

  @override
  String get supportConfirmTitle => 'سپورٹ رائٹر';

  @override
  String get supportConfirmMsg =>
      'کیا آپ اس کہانی کو سپورٹ کرنے کے لیے سکے بھیجنا چاہیں گے؟';

  @override
  String get giftSentThanks => 'آپ کی حمایت کے لئے شکریہ! 🎁';

  @override
  String get onlineStatus => 'آن لائن';

  @override
  String get offlineStatus => 'آف لائن';

  @override
  String get typingStatus => 'ٹائپنگ...';

  @override
  String lastSeen(String time) {
    return 'آخری بار دیکھا گیا: $time';
  }

  @override
  String get typeSomething => 'کچھ ٹائپ کریں...';

  @override
  String get deleteChatTitle => 'چیٹ کو حذف کریں۔';

  @override
  String get deleteChatConfirm =>
      'یہ چیٹ مستقل طور پر حذف کر دی جائے گی۔ کیا آپ کو یقین ہے؟';

  @override
  String get blockUserTitle => 'صارف کو مسدود کریں۔';

  @override
  String get blockUserConfirm =>
      'کیا آپ واقعی اس صارف کو مسدود کرنا چاہتے ہیں؟';

  @override
  String get muteNotifications => 'اطلاعات کو خاموش کریں۔';

  @override
  String get unmuteNotifications => 'اطلاعات کو چالو کریں۔';

  @override
  String get yesterday => 'کل';

  @override
  String get audioMessage => 'آڈیو پیغام';

  @override
  String get videoMessage => 'ویڈیو';

  @override
  String get fileMessage => 'فائل';

  @override
  String get markAllRead => 'سبھی کو پڑھا ہوا نشان زد کریں۔';

  @override
  String get clearAll => 'تمام صاف کریں۔';

  @override
  String get notificationSettings => 'اطلاع کی ترتیبات';

  @override
  String newFollowerNotif(String name) {
    return '$name نے آپ کی پیروی شروع کردی۔';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name نے آپ کی کہانی پسند کی: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name نے آپ کی کہانی پر تبصرہ کیا۔';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'نیا باب';
  }

  @override
  String get systemMessage => 'سسٹم کا پیغام';

  @override
  String get earlier => 'قبل ازیں';

  @override
  String get newNotif => 'نیا';

  @override
  String get monthlyRank => 'ماہانہ رینک';

  @override
  String get allTimeRank => 'ہر وقت';

  @override
  String get topWriters => 'ٹاپ رائٹرز';

  @override
  String get topReaders => 'سرفہرست قارئین';

  @override
  String get rankColumn => 'رینک';

  @override
  String get scoreColumn => 'سکور';

  @override
  String get userColumn => 'صارف';

  @override
  String get retention => 'برقرار رکھنا';

  @override
  String get audience => 'سامعین';

  @override
  String get avgReadingTime => 'اوسط پڑھنے کا وقت';

  @override
  String get readerRetention => 'قارئین کو برقرار رکھنا';

  @override
  String get ageGroups => 'عمر کے گروپس';

  @override
  String get dailyReadsTitle => 'روزانہ پڑھے جانے والے (آخری 14 دن)';

  @override
  String get noDailyData => 'ابھی تک کوئی روزانہ ڈیٹا نہیں ہے۔';

  @override
  String get dailyDataDesc =>
      'پڑھنا شروع ہوتے ہی آپ یہاں تاریخ پر مبنی گراف دیکھیں گے۔';

  @override
  String get noReadingData => 'ابھی تک کوئی پڑھنے کا ڈیٹا نہیں ہے۔';

  @override
  String get readingDataDesc =>
      'جیسا کہ قارئین ابواب پڑھتے ہیں گراف ظاہر ہوگا۔';

  @override
  String get realReadingStats => 'باب کے لحاظ سے حقیقی پڑھنے کے اعدادوشمار';

  @override
  String get noAudienceData => 'سامعین کا کافی ڈیٹا نہیں ہے۔';

  @override
  String get audienceDataDesc => 'سامعین کے بڑھنے کے ساتھ ہی ڈیٹا ظاہر ہوگا۔';

  @override
  String get writerSubscription => 'رائٹر سبسکرپشن';

  @override
  String get subscribe => 'سبسکرائب کریں۔';

  @override
  String get subscribed => 'سبسکرائب کیا';

  @override
  String subscriptionInfo(int amount) {
    return 'سبسکرپشن: $amount سکے / مہینہ';
  }

  @override
  String get subscribeConfirm => 'کیا آپ سبسکرائب کرنا چاہتے ہیں؟';

  @override
  String subscribeDesc(String name, int amount) {
    return 'ماہانہ سبسکرائب کر کے مصنف $name کو سپورٹ کریں۔\n\nلاگت: $name سکے';
  }

  @override
  String get insufficientCoinsSub => 'ناکافی بیلنس۔ اسٹور پر جائیں؟';

  @override
  String get subscriptionSuccess => 'کامیابی سے سبسکرائب ہو گیا!';

  @override
  String get subscriptionRevenue => 'آمدنی سے فائدہ اٹھانا';

  @override
  String get shareQuote => 'اقتباس شیئر کریں۔';

  @override
  String get shareAsImage => 'تصویر کے بطور شئیر کریں۔';

  @override
  String get shareOnInstagram => 'شیئر کریں۔';

  @override
  String quoteFromStory(String storyTitle) {
    return '$storyTitle سے اقتباس...';
  }

  @override
  String get codexOriginal => 'کوڈیکس اوریجنل';

  @override
  String get subscriptionApply => 'سبسکرائبر مصنف کی درخواست';

  @override
  String get subscriptionActive => 'سبسکرپشن فعال';

  @override
  String get subscriptionPending => 'سبسکرپشن کی درخواست زیر التوا ہے۔';

  @override
  String get subscriptionDialogTitle => 'سبسکرپشن کی درخواست';

  @override
  String get subscriptionRequirementMsg =>
      'آمدنی حاصل کرنے اور سبسکرپشن کھولنے کے لیے، آپ کو پورا کرنا ہوگا:';

  @override
  String get subscriptionRequirement1 => 'کم از کم 1 کتاب شائع کریں۔';

  @override
  String get subscriptionRequirement2 => '10,000 کل پڑھے۔';

  @override
  String get verificationRequirement3 => '1,000 فالورز';

  @override
  String get verificationRequirementMsg =>
      'تصدیق شدہ بیج (بلیو ٹک) کے لیے، آپ کو ملنا چاہیے:';

  @override
  String get verificationApply => 'اکاؤنٹ کی تصدیق کی درخواست';

  @override
  String get verificationPending => 'تصدیقی درخواست زیر التوا ہے۔';

  @override
  String get verificationActive => 'تصدیق شدہ اکاؤنٹ';

  @override
  String get sendApplication => 'درخواست جمع کروائیں۔';

  @override
  String get cleanupFeatured => 'کلین اپ غلط اندراجات';

  @override
  String cleanupFeaturedSuccess(int count) {
    return '$count غلط اندراجات کو صاف کیا گیا۔';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return '$name کو سبسکرائب کریں!';
  }

  @override
  String get subscribeBenefit =>
      'خصوصی مواد تک رسائی حاصل کریں اور اپنے مصنف کی حمایت کریں۔';

  @override
  String get startSubscription => 'سبسکرپشن شروع کریں۔';

  @override
  String get searchPlaceholder => 'کتاب یا مصنف تلاش کریں...';

  @override
  String get noResultsFound => 'کوئی نتیجہ نہیں ملا';

  @override
  String get offlineSyncError => 'آف لائن ڈیٹا کی مطابقت پذیری ناکام ہو گئی۔';

  @override
  String get minWithdrawLimit => 'کم از کم واپسی کی حد';

  @override
  String get minWithdrawLimitShort => 'کم از کم واپس لینا';

  @override
  String get insufficientLimit => 'ناکافی حد';

  @override
  String get giftAndSales => 'تحفے اور باب کی فروخت';

  @override
  String get subscriptionEarnings => 'سبسکرپشن کی آمدنی';

  @override
  String get grossEarnings => 'مجموعی آمدنی:';

  @override
  String get deductionRate => 'کٹوتی کی شرح:';

  @override
  String get netEarnings => 'خالص آمدنی:';

  @override
  String get subscriptionIncome => 'رکنیت کی آمدنی';

  @override
  String get chapterSaleIncome => 'باب فروخت آمدنی';

  @override
  String get unknownReader => 'نامعلوم قاری';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / Wallet ID';

  @override
  String get sponsoredAd => 'سپانسر شدہ اشتہار';

  @override
  String get adDescription => 'Premium حاصل کرکے اشتہارات کو ہٹائیں!';

  @override
  String get lookNow => 'ابھی چیک کریں۔';

  @override
  String crossedPathMsg(String roadName) {
    return 'آپ نے $roadName پر راستے عبور کیے';
  }

  @override
  String get reportUser => 'صارف کی اطلاع دیں۔';

  @override
  String get reportReasonDesc => 'براہ کرم اپنی وجہ بیان کریں:';

  @override
  String get reason => 'وجہ...';

  @override
  String get userUnblocked => 'صارف کو غیر مسدود کر دیا گیا۔';

  @override
  String get youBlockedThisUser =>
      'آپ نے اس صارف کو مسدود کر دیا ہے۔ پیغام نہیں بھیج سکتا۔';

  @override
  String get editMessage => 'ترمیم کریں۔';

  @override
  String get deleteMessage => 'پیغام حذف کریں۔';

  @override
  String get replyMessage => 'جواب دیں۔';

  @override
  String get messageDeleted => 'یہ پیغام حذف کر دیا گیا تھا۔';

  @override
  String get messageEdited => '(ترمیم شدہ)';

  @override
  String get you => 'آپ';

  @override
  String get privacyPolicyTitle => 'رازداری کی پالیسی';

  @override
  String get termsOfUseTitle => 'استعمال کی شرائط';

  @override
  String get privacyPolicyContent =>
      'پرائیویسی پالیسی اور ڈیٹا پروٹیکشن\nآخری تازہ کاری: دسمبر 27، 2025\n\n1. تعارف\nکوڈیکس (\"ایپلی کیشن\"، \"ہم\")، ہمارے صارفین (\"صارف\"، \"آپ\") کی رازداری کے تحفظ کے لیے پرعزم ہے۔ رازداری کی یہ پالیسی تفصیل سے بتاتی ہے کہ جب آپ ہماری موبائل ایپلیکیشن استعمال کرتے ہیں تو آپ کا ذاتی ڈیٹا کیسے جمع، پروسیس، اسٹور اور شیئر کیا جاتا ہے۔\n\n2. جمع کردہ ڈیٹا\nاپنی خدمات فراہم کرنے اور بہتر بنانے کے لیے، ہم درج ذیل قسم کا ڈیٹا اکٹھا کرتے ہیں:\n\nA. معلومات جو آپ فراہم کرتے ہیں:\n• اکاؤنٹ کی معلومات: رجسٹریشن کے دوران ای میل ایڈریس، صارف نام، پاس ورڈ (انکرپٹڈ) اور پروفائل تصویر فراہم کی گئی۔\nصارف کا مواد (UGC): لکھی گئی کہانیاں، کتابیں، باب کا مواد، تبصرے، ان لائن تبصرے، اور پڑھنے کی فہرستیں بنائی گئیں۔\n• مواصلت: ہماری سپورٹ ٹیم کے ساتھ خط و کتابت۔\n\nB. خودکار طور پر جمع کردہ معلومات:\nڈیوائس کی معلومات: ڈیوائس کا ماڈل، آپریٹنگ سسٹم ورژن، منفرد ڈیوائس شناخت کنندہ (ڈیوائس آئی ڈی)، آئی پی ایڈریس۔\n• استعمال کا ڈیٹا: پڑھنے کا دورانیہ، دیکھے گئے صفحات، کلکس، تعاملات، اور ایپ نیویگیشن کی سرگزشت۔\n• مقام کا ڈیٹا: عام مقام کا ڈیٹا (ملک/شہر کی سطح) کو تجزیات کے لیے استعمال کیا جا سکتا ہے (کوئی درست GPS ٹریکنگ نہیں)۔\n\n3. ڈیٹا کے استعمال کا مقصد\nہم جمع کردہ ڈیٹا کو درج ذیل مقاصد کے لیے استعمال کرتے ہیں:\n• سروس کی فراہمی: بنیادی خصوصیات فراہم کرنے کے لیے (کہانی پڑھنا/لکھنا)۔\n• پرسنلائزیشن: آپ کی دلچسپیوں کے مطابق کتابوں کی تجویز کرنا اور متعلقہ اشتہارات ڈسپلے کرنا۔\n• سیکیورٹی: دھوکہ دہی کو روکنے کے لیے، اسپام مواد کو مسدود کریں، اور اکاؤنٹ تک رسائی کو محفوظ بنائیں۔\n• تجزیات: ایپلیکیشن کی کارکردگی کی پیمائش کرنے اور کیڑے ٹھیک کرنے کے لیے۔\n• قانونی ذمہ داریاں: قانونی درخواستوں کا جواب دینا۔\n\n4. فریق ثالث کی خدمات اور اشتراک\nآپ کا ڈیٹا ایپلیکیشن آپریشن کے لیے درج ذیل قابل اعتماد تھرڈ پارٹی سروس فراہم کنندگان کے ساتھ شیئر کیا جا سکتا ہے:\n\n• Google Firebase:\n  - توثیق: محفوظ شناخت کی تصدیق کے لیے۔\n  - فائر اسٹور اور اسٹوریج: اپنے ڈیٹا اور امیجز کو کلاؤڈ میں اسٹور کرنے کے لیے۔\n  - تجزیات: گمنام طور پر استعمال کے اعدادوشمار کا تجزیہ کرنا۔\n  - Crashlytics: ایپلیکیشن کریش رپورٹس کی جانچ کرنے کے لیے۔\n\n• Google AdMob:\n  - ایپ میں ذاتی نوعیت کے اشتہارات پیش کرنے کے لیے ڈیوائس شناخت کنندگان (ایڈورٹائزنگ آئی ڈی) کا استعمال کرتا ہے۔\n\n5. ڈیٹا کی حفاظت\nآپ کا ڈیٹا انڈسٹری کے معیاری سیکیورٹی پروٹوکولز (SSL/TLS انکرپشن) کے ذریعے محفوظ ہے اور محفوظ Firebase سرورز پر محفوظ ہے۔ تاہم، انٹرنیٹ پر کسی بھی ٹرانسمیشن کی 100% محفوظ ضمانت نہیں دی جا سکتی۔\n\n6. بچوں کی رازداری\nہماری درخواست کا مقصد 13 سال سے کم عمر بچوں کے لیے نہیں ہے۔ اگر ہمیں پتہ چلتا ہے کہ ہم نے جان بوجھ کر 13 سال سے کم عمر کے بچے کا ذاتی ڈیٹا اکٹھا کیا ہے، تو ہم اسے فوری طور پر حذف کر دیں گے۔\n\n7. ڈیٹا ڈیلیٹ (اکاؤنٹ ڈیلیٹ)\nصارفین سیٹنگز میں موجود \"اکاؤنٹ حذف کریں\" کے آپشن کا استعمال کرتے ہوئے کسی بھی وقت اپنا اکاؤنٹ اور تمام ذاتی ڈیٹا مستقل طور پر حذف کر سکتے ہیں۔ حذف کرنے کا عمل ناقابل واپسی ہے، اور تمام مواد (کہانیاں، تبصرے) کو ڈیٹا بیس سے ہٹا دیا جاتا ہے یا گمنام کر دیا جاتا ہے۔\n\n8. ہم سے رابطہ کریں۔\nاگر آپ کے پاس اس پالیسی کے بارے میں سوالات ہیں، تو براہ کرم ہم سے رابطہ کریں:\nای میل: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'استعمال کی شرائط (EULA)\nآخری تازہ کاری: دسمبر 27، 2025\n\n1. پارٹیاں اور قبولیت\nاستعمال کی یہ شرائط کوڈیکس ایپلیکیشن (\"صارف\") اور کوڈیکس (\"کمپنی\") کو ڈاؤن لوڈ اور استعمال کرنے والے ہر شخص کے درمیان ایک پابند معاہدہ ہے۔ ایپلیکیشن استعمال کرکے، آپ ان شرائط سے اتفاق کرتے ہیں۔\n\n2. اکاؤنٹ کی حفاظت\n• صارفین اپنے اکاؤنٹ کی حفاظت کے لیے ذاتی طور پر ذمہ دار ہیں۔\n• پاس ورڈ کا اشتراک سختی سے ممنوع ہے۔\n• دوسروں کی جانب سے اکاؤنٹس بنانے یا نقالی اکاؤنٹس کی اجازت نہیں ہے۔\n\n3. مواد کی پالیسی اور یوزر کنڈکٹ (UGC)\nکوڈیکس صارفین کو مواد تیار کرنے کی اجازت دیتا ہے۔ درج ذیل اعمال سختی سے ممنوع ہیں اور ان کے نتیجے میں اکاؤنٹ مستقل طور پر ختم ہو جائے گا (پابندی):\n\nA. ممنوعہ مواد:\n• نفرت انگیز تقریر: نسل، مذہب، جنس، جنسی رجحان، یا نسلی اصل کی بنیاد پر امتیازی سلوک اور توہین۔\n• تشدد اور غنڈہ گردی: دھمکیاں، ہراساں کرنا، خودکشی کی ترغیب، یا انتہائی تشدد پر مشتمل متن۔\n• فحش نگاری: صریح جنسی مواد اور کوئی بھی مواد جس میں بچوں کے ساتھ بدسلوکی شامل ہو۔\n• غیر قانونی سرگرمیاں: منشیات کی اسمگلنگ، ہتھیاروں کی فروخت، یا جرم کے لیے اکسانا۔\n\nB. سپیم اور ہیرا پھیری:\n• بار بار تبصرے، جعلی پڑھنے کی گنتی، یا سسٹم میں ہیرا پھیری۔\n\n4. دانشورانہ املاک اور کاپی رائٹ\n• مصنف کے حقوق: Codex پر لکھی گئی کہانیوں اور کتابوں کے کاپی رائٹ 100% آپ کے ہیں۔ کوڈیکس آپ کے کام پر کوئی ملکیت کا دعوی نہیں کرتا ہے۔\n• لائسنس گرانٹ: ایپ پر مواد اپ لوڈ کرکے، آپ Codex کو اس مواد کو ایپ کے اندر ڈسپلے، شائع، فروغ اور اسٹور کرنے کے لیے دنیا بھر میں رائلٹی سے پاک لائسنس دیتے ہیں۔\n• کاپی رائٹ کی خلاف ورزی: ​​بغیر اجازت کسی دوسرے شخص کے کام کی کاپی کرنا (سرقہ) منع ہے۔ خلاف ورزی کرنے والے مواد کو ہٹا دیا جائے گا، اور دوبارہ مجرموں کے اکاؤنٹس بند کر دیے جائیں گے۔\n\n5. سبسکرپشن اور ورچوئل پروڈکٹس (سکہ)\n• کوائن سسٹم: ایپ میں خریدے گئے \"سکے\" ورچوئل پروڈکٹس ہیں نہ کہ حقیقی کرنسی۔\n• رقم کی واپسی کی پالیسی: ڈیجیٹل سامان کی نوعیت کی وجہ سے، سکے کی خریداری ناقابل واپسی ہے۔\n• آمدنی کا ماڈل: مصنفین سبسکرپشن سسٹم کے ذریعے کمائی گئی ادائیگیوں کی درخواست کوڈیکس کے مقرر کردہ قواعد اور حد کے اندر کر سکتے ہیں۔\n\n6. ڈس کلیمر\nدرخواست \"AS IS\" فراہم کی گئی ہے۔ کوڈیکس بلاتعطل یا غلطی سے پاک آپریشن یا تمام نقصانات کے خلاف ڈیٹا کے تحفظ کی ضمانت نہیں دیتا ہے۔ کوڈیکس صارف کے اشتراک کردہ مواد کے لیے ذمہ دار نہیں ہے۔\n\n7. تبدیلیاں\nکوڈیکس کسی بھی وقت ان شرائط کو اپ ڈیٹ کرنے کا حق محفوظ رکھتا ہے۔ اہم تبدیلیوں کو درخواست کے اندر مطلع کیا جائے گا۔';

  @override
  String get genreTraveler => 'نوع کا مسافر';

  @override
  String get marathonRunner => 'میراتھن رنر';

  @override
  String get speedReader => 'سپیڈ ریڈر';

  @override
  String get libraryWorm => 'لائبریری کیڑا';

  @override
  String get loyalReader => 'وفادار قاری';

  @override
  String get consistencyKing => 'مستقل مزاجی کا بادشاہ';

  @override
  String get bestSeller => 'بہترین فروخت کنندہ';

  @override
  String get lordOfWords => 'لفظوں کا رب';

  @override
  String get firstStep => 'پہلا قدم';

  @override
  String get sharer => 'شیئرر';

  @override
  String get patron => 'سرپرست';

  @override
  String get founder => 'بانی ممبر';

  @override
  String get level => 'سطح';

  @override
  String get locked => 'مقفل';

  @override
  String get writersOfTheDay => 'دن کے مصنفین';

  @override
  String get noCommentsYet => 'ابھی تک کوئی تبصرہ نہیں';

  @override
  String get storyWorld => 'کہانی کی دنیا';

  @override
  String get exploreStoryWorld => 'کہانی کی دنیا کو دریافت کریں۔';

  @override
  String get worldAndGlossary => 'دنیا اور لغت';

  @override
  String get timeline => 'ٹائم لائن';

  @override
  String get addCharacter => 'کردار شامل کریں۔';

  @override
  String get editCharacter => 'کردار میں ترمیم کریں۔';

  @override
  String get charNameLabel => 'نام';

  @override
  String get charRoleLabel => 'کردار (سابق: مرکزی کردار)';

  @override
  String get charDescLabel => 'خصلت/شخصیت';

  @override
  String get noCharactersYet => 'ابھی تک کوئی حرف شامل نہیں کیا گیا۔';

  @override
  String get unnamed => 'نام';

  @override
  String get newEntry => 'نئی انٹری';

  @override
  String get termNameLabel => 'اصطلاحی نام';

  @override
  String get descriptionLabel => 'تفصیل';

  @override
  String get typeLocation => 'مقام';

  @override
  String get typeTerm => 'مدت';

  @override
  String get typeLocationLabel => 'مقام';

  @override
  String get typeTermLabel => 'مدت';

  @override
  String get typeItem => 'آئٹم';

  @override
  String get typeMagic => 'جادو';

  @override
  String get noDescription => 'کوئی تفصیل نہیں۔';

  @override
  String get addEvent => 'ایونٹ شامل کریں۔';

  @override
  String get eventHint => 'واقعہ کا اشارہ';

  @override
  String get addToPlaylist => 'فہرست میں شامل کریں۔';

  @override
  String get createPlaylist => 'نئی فہرست بنائیں';

  @override
  String get playlistNameHint =>
      'فہرست کا نام (مثال کے طور پر: بہترین خوفناک کہانیاں)';

  @override
  String get noPlaylists => 'آپ کے پاس کوئی فہرست نہیں ہے۔';

  @override
  String get noPublicPlaylists => 'اس صارف کے لیے کوئی عوامی فہرستیں نہیں ہیں۔';

  @override
  String get addedToPlaylist => 'فہرست میں شامل کر دیا گیا۔';

  @override
  String get removedFromPlaylist => 'فہرست سے ہٹا دیا گیا۔';

  @override
  String get deletePlaylistQuestion =>
      'کیا آپ واقعی اس فہرست کو حذف کرنا چاہتے ہیں؟';

  @override
  String get discussionTitle => 'مباحثے';

  @override
  String get discussionPlaceholder => 'اپنے خیالات شیئر کریں...';

  @override
  String get globalFeed => 'عالمی';

  @override
  String get followingFeed => 'پیروی کرنا';

  @override
  String get repost => 'دوبارہ پوسٹ کریں۔';

  @override
  String get reply => 'جواب دیں۔';

  @override
  String get loadMore => 'مزید لوڈ کریں۔';

  @override
  String characterLimit(int count) {
    return 'باقی: $count';
  }

  @override
  String get reposted => 'دوبارہ پوسٹ کیا گیا۔';

  @override
  String get discussionDetailTitle => 'بحث کی تفصیل';

  @override
  String get discussionDeleted => 'یہ بحث حذف کر دی گئی ہے۔';

  @override
  String get commentsTitle => 'تبصرے';

  @override
  String get noComments => 'ابھی تک کوئی تبصرہ نہیں';

  @override
  String get writeComment => 'تبصرہ لکھیں...';

  @override
  String replyingTo(String userName) {
    return '$userName کو جواب دینا';
  }

  @override
  String get hintReply => 'جواب لکھیں...';

  @override
  String get hintComment => 'تبصرہ لکھیں...';

  @override
  String get selectStory => 'کہانی منتخب کریں۔';

  @override
  String get searchBook => 'کتاب تلاش کریں...';

  @override
  String get noResults => 'کوئی نتیجہ نہیں نکلا۔';

  @override
  String get anonymous => 'گمنام';

  @override
  String get emptyFollowing => 'مندرجہ ذیل فیڈ خالی ہے۔';

  @override
  String get quoteShared => 'اقتباس مشترکہ!';

  @override
  String get quote => 'اقتباس';

  @override
  String get quoteSubtitle => 'تبصرہ کے ساتھ شئیر کریں۔';

  @override
  String get reportReason => 'وجہ رپورٹ کریں...';

  @override
  String get writeSomething => 'کچھ لکھو...';

  @override
  String get authorLabel => 'مصنف';

  @override
  String get readButton => 'پڑھیں';

  @override
  String shareText(String content) {
    return '$content \n\nکوڈیکس ایپ پر اشتراک کیا گیا۔';
  }

  @override
  String get timeJustNow => 'ابھی ابھی';

  @override
  String timeMinutes(int count) {
    return '$count منٹ پہلے';
  }

  @override
  String timeHours(int count) {
    return '$count گھنٹے پہلے';
  }

  @override
  String timeDays(int count) {
    return '$count دن پہلے';
  }

  @override
  String get popularSearches => 'مقبول تلاشیں';

  @override
  String get discussionsTab => 'مباحثے';

  @override
  String get booksTab => 'کتابیں';

  @override
  String get noDiscussionFound => 'کوئی مماثل بحث نہیں ملی۔';

  @override
  String get incomeSection => 'آمدنی';

  @override
  String get blockUser => 'مسدود صارفین';

  @override
  String get noBlockedUsers => 'کوئی مسدود صارف نہیں۔';

  @override
  String get unblockSuccess => 'صارف کو غیر مسدود کر دیا گیا۔';

  @override
  String get userBlocked => 'صارف کو بلاک کر دیا گیا۔';

  @override
  String get reportSent => 'رپورٹ بھیج دی گئی۔';

  @override
  String get userBlockedDescription =>
      'آپ اس پروفائل کو نہیں دیکھ سکتے کیونکہ آپ نے اس صارف کو بلاک کر دیا ہے۔';

  @override
  String get unblockUserCapital => 'غیر مسدود کریں۔';

  @override
  String get addToList => 'فہرست میں شامل کریں۔';

  @override
  String get createNewList => 'نئی فہرست بنائیں';

  @override
  String get listNameHint => 'فہرست کا نام (مثال کے طور پر: اداس کہانیاں)';

  @override
  String get noListsYet => 'آپ کے پاس ابھی تک کوئی فہرست نہیں ہے۔';

  @override
  String get untitledList => 'بلا عنوان فہرست';

  @override
  String get seeAll => 'سب دیکھیں';

  @override
  String get noTrendingTags => 'ابھی تک کوئی ٹرینڈنگ ٹیگز نہیں ہیں۔';

  @override
  String get quickSearch => 'فوری تلاش';

  @override
  String get trendingTitle => 'آپ کے لیے رجحان ساز';

  @override
  String get confirmPassword => 'نئے پاس ورڈ کی تصدیق کریں۔';

  @override
  String get passwordsDoNotMatch => 'پاس ورڈز مماثل نہیں ہیں۔';

  @override
  String get usernameAlreadyExists =>
      'صارف نام پہلے ہی لے لیا گیا ہے، براہ کرم دوسرا آزمائیں۔';

  @override
  String get googleAccountRestored =>
      'پرانا اکاؤنٹ کامیابی کے ساتھ بحال ہو گیا۔';

  @override
  String get ageRequiredForGoogle =>
      'جاری رکھنے کے لیے براہ کرم تاریخ پیدائش منتخب کریں۔';

  @override
  String get emailAlreadyInUse => 'ای میل پہلے سے استعمال میں ہے۔';

  @override
  String get weakPassword => 'پاس ورڈ بہت کمزور ہے۔';

  @override
  String get passwordWrong => 'غلط پاس ورڈ';

  @override
  String get logoutConfirmation => 'کیا آپ واقعی لاگ آؤٹ کرنا چاہتے ہیں؟';

  @override
  String get pioneerBadge => 'سرخیل';

  @override
  String get pioneerBadgeDesc => 'کوڈیکس کے ابتدائی رکن';

  @override
  String registrationRank(int rank) {
    return 'رجسٹریشن کا درجہ: $rank';
  }

  @override
  String get verifiedBadge => 'تصدیق شدہ';

  @override
  String get verifiedBadgeDesc => 'تصدیق شدہ مصنف';

  @override
  String get wordHunterDesc => '10,000 الفاظ ملے';

  @override
  String get chapterBeastDesc => '50 ابواب پڑھیں';

  @override
  String get genreTravelerDesc => '5 مختلف انواع میں پڑھیں';

  @override
  String get marathonRunnerDesc => '3 گھنٹے نان اسٹاپ پڑھیں';

  @override
  String get speedReaderDesc => 'ایک دن میں ایک کتاب ختم کر دی۔';

  @override
  String get libraryWormDesc => 'لائبریری میں 20 کتابیں شامل کیں۔';

  @override
  String get loyalReaderDesc => 'لگاتار 7 دنوں تک لاگ ان ہوا۔';

  @override
  String get consistencyKingDesc => 'ایک ماہ تک ہر روز لکھا';

  @override
  String get bestSellerDesc => '1,000 قارئین تک پہنچ گئے۔';

  @override
  String get lordOfWordsDesc => '100,000 سے زیادہ الفاظ لکھے۔';

  @override
  String get firstStepDesc => 'پہلی کہانی شائع ہوئی۔';

  @override
  String get sharerDesc => 'دوستوں کے ساتھ 10 کہانیاں شیئر کیں۔';

  @override
  String get patronDesc => 'سکے کے ساتھ ایک مصنف کی حمایت کی';

  @override
  String get founderDesc => 'پہلے 100 ارکان میں سے ایک';

  @override
  String get like => 'پسند';

  @override
  String get nope => 'نہیں';

  @override
  String get superLike => 'سپر لائیک';

  @override
  String get swipeLimitReached => 'روزانہ سوائپ کی حد تک پہنچ گئے!';

  @override
  String get hour => 'گھنٹہ';

  @override
  String get minute => 'منٹ';

  @override
  String get second => 'سیکنڈ';

  @override
  String get charImageLabel => 'کریکٹر امیج';

  @override
  String get editEntry => 'اندراج میں ترمیم کریں۔';

  @override
  String get type => 'قسم';

  @override
  String get noEntriesYet => 'ابھی تک کوئی اندراج نہیں ہے۔';

  @override
  String get editEvent => 'ایونٹ میں ترمیم کریں۔';

  @override
  String get noEventsYet => 'ابھی تک کوئی واقعات نہیں ہیں۔';

  @override
  String get search => 'تلاش کریں۔';

  @override
  String get matureContentInfo =>
      'کیا اس کہانی میں بالغ مواد (تشدد، بد زبانی، یا جنسیت) شامل ہے؟';

  @override
  String get freeChaptersCount => 'مفت ابواب کی گنتی';

  @override
  String get storyTitleHint => 'اپنی کہانی کو عنوان دیں...';

  @override
  String get freeChaptersCountLabel => 'مفت ابواب کی گنتی';

  @override
  String get storySummaryHint => 'قارئین کے لیے ایک مختصر خلاصہ لکھیں۔';

  @override
  String get trending => 'ٹرینڈنگ';

  @override
  String get newLabel => 'نیا';

  @override
  String get mostPopularWork => 'سب سے مشہور کام';

  @override
  String get joinedAt => 'میں شامل ہوئے۔';

  @override
  String get socialMedia => 'سوشل میڈیا';

  @override
  String get months => 'مہینے';

  @override
  String get paymentMethodInfo => 'ادائیگی کے طریقہ کار کی معلومات';

  @override
  String get paymentMethodHint => 'ادائیگی کا طریقہ منتخب کریں یا شامل کریں۔';

  @override
  String get systemDeduction => 'سسٹم کٹوتی';

  @override
  String get popularFeed => 'مقبول فیڈ';

  @override
  String get discussionSearchHint => 'کتاب، موضوع یا ٹیگ تلاش کریں...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جوابات دیکھیں',
      one: '۱ جواب دیکھیں',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کہانیاں',
      one: '۱ کہانی',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return '\'$name\' فہرست چیک کریں! $name کہانیوں پر مشتمل ہے۔';
  }

  @override
  String get sharePost => 'شیئر کریں۔';

  @override
  String get noDiscussions => 'یہاں خاموش۔ خاموشی کو توڑو!';

  @override
  String get social => 'سماجی';

  @override
  String get system => 'سسٹم';

  @override
  String get notificationsTitle => 'اطلاعات';

  @override
  String get unblockUser => 'غیر مسدود کریں۔';

  @override
  String get charactersLabel => 'کردار';

  @override
  String get today => 'آج';

  @override
  String get startDiscussion => 'بحث شروع کریں۔';

  @override
  String get reportPost => 'رپورٹ';

  @override
  String get legalSection => 'قانونی';

  @override
  String get noTrending => 'ابھی تک کوئی رجحان نہیں ہے۔';

  @override
  String get amount => 'رقم';

  @override
  String get invalidFeaturedCleared => 'غلط نمایاں اندراجات کو صاف کیا گیا۔';

  @override
  String get blockConfirmation =>
      'کیا آپ واقعی اس صارف کو مسدود کرنا چاہتے ہیں؟';

  @override
  String get recommendationsForYou => 'آپ کے لیے سفارشات';

  @override
  String get noRecommendations => 'ابھی تک کوئی سفارشات نہیں ہیں۔';

  @override
  String get noStoriesFound => 'کوئی کہانیاں نہیں ملیں۔';

  @override
  String get users => 'صارفین';

  @override
  String get searchForUsers => 'صارفین کو تلاش کرنے کے لیے ٹائپ کریں...';

  @override
  String get noUsersFound => 'کوئی صارف نہیں ملا۔';

  @override
  String get requests => 'درخواستیں';

  @override
  String get matches => 'میچز';

  @override
  String get noMatchesYet => 'ابھی تک کوئی میچ نہیں ہے۔';

  @override
  String get selected => 'منتخب';

  @override
  String get mostLikedChapter => 'سب سے زیادہ پسند کیا جانے والا باب';

  @override
  String get cantMessage => 'پیغام نہیں بھیج سکتا';

  @override
  String get copy => 'کاپی';

  @override
  String get addSection => 'سیکشن شامل کریں۔';

  @override
  String get popularTags => 'مقبول ٹیگز';

  @override
  String get writerStats => 'مصنف کے اعدادوشمار';

  @override
  String get mustLogin => 'آپ کو لاگ ان کرنا ہوگا۔';

  @override
  String get readyToExploreWorld =>
      'نئی دنیاؤں کو دریافت کرنے کے لیے تیار ہیں؟';

  @override
  String get viewWorld => 'دنیا دیکھیں';

  @override
  String get resume => 'دوبارہ شروع کریں۔';

  @override
  String get finish => 'ختم کرنا';

  @override
  String get tags => 'ٹیگز';

  @override
  String get adultContentWarning => 'بالغ مواد کی وارننگ (18+)';

  @override
  String get freeChapters => 'مفت ابواب';

  @override
  String get codexPremium => 'کوڈیکس پریمیم';

  @override
  String get proLabel => 'پی آر او';

  @override
  String get user => 'صارف';

  @override
  String get photoSent => '📸 تصویر بھیجی گئی۔';

  @override
  String get photoMessage2 => '📸 تصویر';

  @override
  String get contentLoadError => 'مواد لوڈ کرنے میں خرابی۔';

  @override
  String get paymentError => 'ادائیگی کی خرابی۔';

  @override
  String get errorGeneric => 'خرابی';

  @override
  String get storyLanguage => 'کہانی کی زبان';

  @override
  String get contentLanguagePref => 'مواد کی زبان کی ترجیح';

  @override
  String get contentLangDesc =>
      'ایکسپلور صفحہ پر آپ کس زبان کا مواد دیکھنا چاہیں گے؟';

  @override
  String get contentSection => 'مواد';

  @override
  String get chinese => 'چینی';

  @override
  String get hindi => 'ہندی';

  @override
  String get portuguese => 'پرتگالی';

  @override
  String get japanese => 'جاپانی';

  @override
  String get arabic => 'عربی';

  @override
  String get korean => 'کورین';

  @override
  String get sendFeedback => 'تاثرات بھیجیں۔';

  @override
  String get feedbackPlaceholder => 'غلطی، تجویز یا شکایت لکھیں...';

  @override
  String get feedbackSent => 'پیغام بھیجا!';

  @override
  String get noFeedback => 'ابھی تک کوئی پیغامات نہیں ہیں۔';

  @override
  String get writeReply => 'اپنا جواب لکھیں...';

  @override
  String get replySent => 'جواب بھیجا!';

  @override
  String get systemAndFeedback => 'سسٹم';

  @override
  String get signature => 'دستخط';

  @override
  String get codexTeam => 'کوڈیکس ٹیم';

  @override
  String get feedbackTitle => 'تاثرات';

  @override
  String get feedbackSubtitle => 'ہم آپ سے سننا چاہیں گے!';

  @override
  String get feedbackHint => 'اپنی رائے یہاں لکھیں...';

  @override
  String get feedbackError =>
      'تاثرات نہیں بھیجے جا سکے۔ براہ کرم بعد میں دوبارہ کوشش کریں۔';

  @override
  String get feedbackTypeLabel => 'تاثرات کی قسم';

  @override
  String get bugReport => 'بگ رپورٹ';

  @override
  String get featureRequest => 'خصوصیت کی درخواست';

  @override
  String get generalFeedback => 'عمومی رائے';

  @override
  String get selectFeedbackType => 'فیڈ بیک کی قسم منتخب کریں۔';

  @override
  String get feedbackTypeRequired => 'تاثرات کی قسم درکار ہے۔';

  @override
  String get yourMessage => 'آپ کا پیغام';

  @override
  String get adminReply => 'ایڈمن کا جواب';

  @override
  String get waitingForReply => 'جواب کا انتظار ہے...';

  @override
  String get updateAvailableTitle => 'نئی تازہ کاری دستیاب ہے!';

  @override
  String get updateAvailableDesc =>
      'بہتر تجربہ اور نئی خصوصیات کے لیے اپ ڈیٹ ڈاؤن لوڈ کریں۔';

  @override
  String get updateRequiredDesc =>
      'ایپ کا استعمال جاری رکھنے کے لیے آپ کو یہ اپ ڈیٹ انسٹال کرنا ہوگا۔';

  @override
  String get updateNowButton => 'ابھی اپ ڈیٹ کریں۔';

  @override
  String get updateLaterButton => 'بعد میں';

  @override
  String get updateRequiredWarning => 'یہ اپ ڈیٹ درکار ہے۔';

  @override
  String get tutorialHomeWalletTitle => 'والیٹ اور اسٹور';

  @override
  String get tutorialHomeWalletDesc =>
      'اپنے کوڈیکس کوائن کا بیلنس دیکھیں اور اسٹور سے نئے سکے خریدیں۔';

  @override
  String get tutorialHomeNotificationsTitle => 'اطلاعات';

  @override
  String get tutorialHomeNotificationsDesc =>
      'اپنی کہانیوں اور نئے پیروکاروں کے بارے میں فوری اطلاعات حاصل کریں۔';

  @override
  String get tutorialHomeChatTitle => 'پیغامات';

  @override
  String get tutorialHomeChatDesc => 'دوسرے مصنفین اور قارئین کے ساتھ پیغام۔';

  @override
  String get tutorialHomeForumTitle => 'فورم اور بحث';

  @override
  String get tutorialHomeForumDesc =>
      'کمیونٹی کے ساتھ بات چیت کرنے اور موضوعات پر گفتگو کرنے کے لیے یہاں استعمال کریں۔';

  @override
  String get tutorialHomeWriteTitle => 'کہانی لکھیں۔';

  @override
  String get tutorialHomeWriteDesc =>
      'اپنی کہانی خود بنانے اور دنیا کے سامنے اس کا اعلان کرنے کے لیے اس بٹن پر کلک کریں۔';

  @override
  String get tutorialHomeProfileTitle => 'میرا پروفائل';

  @override
  String get tutorialHomeProfileDesc =>
      'اپنی کہانیوں اور پروفائل کی ترتیبات کا نظم کرنے کے لیے یہاں جائیں۔';

  @override
  String get tutorialHomeMatchTitle => 'رائٹر میچ';

  @override
  String get tutorialHomeMatchDesc =>
      'نئے لکھنے والوں کو دریافت کرنے اور ان سے ملنے کے لیے اس بٹن کا استعمال کریں! آئیے کوشش کرتے ہیں۔';

  @override
  String get tutorialChatNewMsgTitle => 'نیا پیغام';

  @override
  String get tutorialChatNewMsgDesc => 'یہاں سے ایک نئی چیٹ شروع کریں۔';

  @override
  String get tutorialChatSearchTitle => 'تلاش کریں۔';

  @override
  String get tutorialChatSearchDesc => 'اپنی موجودہ چیٹس میں تلاش کریں۔';

  @override
  String get tutorialProfileEditTitle => 'پروفائل میں ترمیم کریں۔';

  @override
  String get tutorialProfileEditDesc =>
      'یہاں اپنا جیو، صارف نام اور پروفائل فوٹو اپ ڈیٹ کریں۔';

  @override
  String get tutorialProfileSettingsTitle => 'ترتیبات';

  @override
  String get tutorialProfileSettingsDesc =>
      'یہاں ایپ کی ترجیحات، رازداری کی ترتیبات اور تھیم کا نظم کریں۔';

  @override
  String get tutorialSearchTitle => 'جامع تلاش';

  @override
  String get tutorialSearchDesc =>
      'کہانی کے نام، مصنف یا مطلوبہ الفاظ سے تلاش کریں۔';

  @override
  String get tutorialSearchCategoriesTitle => 'زمرہ جات';

  @override
  String get tutorialSearchCategoriesDesc =>
      'اپنی دلچسپی کے انواع کو منتخب کرکے کہانیوں کو فلٹر کریں۔';

  @override
  String get tutorialDiscussionTitle => 'بحث کے موضوعات';

  @override
  String get tutorialDiscussionDesc =>
      'موجودہ بحثیں دیکھیں جہاں آپ کمیونٹی کے ساتھ بات چیت کر سکتے ہیں۔';

  @override
  String get tutorialDiscussionAddTitle => 'نیا موضوع کھولیں۔';

  @override
  String get tutorialDiscussionAddDesc =>
      'اس بٹن کو استعمال کرکے اپنا بحث کا موضوع شروع کریں۔';

  @override
  String get tutorialCoinPackagesTitle => 'کوڈیکس سکے پیکجز';

  @override
  String get tutorialCoinPackagesDesc =>
      'اصل کہانیوں تک رسائی حاصل کرنے اور مصنفین کی مدد کے لیے سکے حاصل کریں۔';

  @override
  String get tutorialCoinFreeTitle => 'مفت سکہ';

  @override
  String get tutorialCoinFreeDesc =>
      'اشتہارات یا روزانہ بونس دیکھ کر مفت سکے حاصل کریں۔';

  @override
  String get tutorialLeaderboardFiltersTitle => 'درجہ بندی کے فلٹرز';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'ہفتہ وار، ماہانہ یا ہر وقت کی بہترین چیزیں دیکھیں۔';

  @override
  String get tutorialLeaderboardListTitle => 'پوڈیم';

  @override
  String get tutorialLeaderboardListDesc =>
      'ایپ کے سب سے مشہور مصنفین اور کہانیاں دریافت کریں۔';

  @override
  String get tutorialCreateStoryCoverTitle => 'کہانی کا احاطہ';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'قارئین کو متاثر کرنے کے لیے ایک شاندار کور تصویر اپ لوڈ کریں۔';

  @override
  String get tutorialCreateStoryDetailsTitle => 'کہانی کی تفصیلات';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'عنوان، خلاصہ اور انواع ترتیب دے کر اپنی کہانی کی وضاحت کریں۔';

  @override
  String get tutorialWriteStatsTitle => 'مصنف کے اعدادوشمار';

  @override
  String get tutorialWriteStatsDesc =>
      'یہاں اپنی کہانیوں کے کل پڑھنے، پسند اور پیروکاروں کو ٹریک کریں۔';

  @override
  String get tutorialWriteCreateTitle => 'نئی کہانی بنائیں';

  @override
  String get tutorialWriteCreateDesc =>
      'اپنی تخیل کو کھولیں! ایک نئی کہانی لکھنا شروع کرنے کے لیے اس بٹن کا استعمال کریں۔';

  @override
  String get tutorialReadingSettingsTitle => 'ظاہری شکل کی ترتیبات';

  @override
  String get tutorialReadingSettingsDesc =>
      'اپنی مرضی کے مطابق فونٹ کا سائز، قسم اور پس منظر کا رنگ ایڈجسٹ کریں۔';

  @override
  String get tutorialReadingTtsTitle => 'وائس ریڈنگ';

  @override
  String get tutorialReadingTtsDesc =>
      'کہانی سننا چاہتے ہیں؟ اس بٹن کے ساتھ آواز پڑھنا شروع کریں۔';

  @override
  String get tutorialReadingLikeTitle => 'لائک اور کمنٹ کریں۔';

  @override
  String get tutorialReadingLikeDesc =>
      'مصنف کی حمایت کے لیے کہانی کو لائک کریں اور تبصروں میں خیالات کا اشتراک کریں۔';

  @override
  String get tutorialMatchCardTitle => 'رائٹر کارڈز';

  @override
  String get tutorialMatchCardDesc =>
      'مصنف کی پروفائلز اور مشہور کہانیاں یہاں دیکھیں۔';

  @override
  String get tutorialMatchLikeTitle => 'پسند';

  @override
  String get tutorialMatchLikeDesc =>
      'رائٹر کو پسند کرنے کے لیے دائیں سوائپ کریں یا اس بٹن کو دبائیں۔';

  @override
  String get tutorialMatchDislikeTitle => 'پاس';

  @override
  String get tutorialMatchDislikeDesc =>
      'اگر دلچسپی نہ ہو تو بائیں سوائپ کریں یا اس بٹن کو دبائیں۔';

  @override
  String get tutorialMatchSuperLikeTitle => 'سپر لائیک';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'بہت پسند کیا؟ توجہ حاصل کرنے کے لئے سپر کی طرح!';

  @override
  String get tutorialSkip => 'SKIP';

  @override
  String get tutorialContinueReadingTitle => 'پڑھنا جاری رکھیں';

  @override
  String get tutorialContinueReadingDesc =>
      'اپنی کہانیوں کو وہیں سے جاری رکھیں جہاں سے آپ نے چھوڑا تھا۔';

  @override
  String get tutorialStoryCardsTitle => 'اسٹوری کارڈز';

  @override
  String get tutorialStoryCardsDesc =>
      'پڑھنا شروع کرنے یا تفصیلات دیکھنے کے لیے تھپتھپائیں۔';

  @override
  String get tutorialLibraryTitle => 'آپ کی لائبریری';

  @override
  String get tutorialLibraryDesc =>
      'اپنی محفوظ کردہ کہانیوں، ڈاؤن لوڈز اور پڑھنے کی فہرستوں تک یہاں رسائی حاصل کریں۔';

  @override
  String get tutorialMenuSettingsTitle => 'مینو اور ترتیبات';

  @override
  String get tutorialMenuSettingsDesc =>
      'اس مینو میں ترتیبات، تھیم کے اختیارات، لیڈر بورڈ اور مزید تلاش کریں۔';

  @override
  String get tutorialWelcomeTitle => 'Codex میں خوش آمدید!';

  @override
  String get tutorialWelcomeDesc =>
      'آئیے آپ کو ایپ متعارف کرواتے ہیں۔ جاری رکھنے یا ٹور چھوڑنے کے لیے کہیں بھی تھپتھپائیں۔';

  @override
  String get totalLabel => 'کل';

  @override
  String get reactionsLabel => 'رد عمل';

  @override
  String get voiceNotesLabel => 'صوتی نوٹس';

  @override
  String get recordLabel => 'ریکارڈ';

  @override
  String get noVoiceNotes => 'ابھی تک کوئی صوتی نوٹ نہیں ہے۔';

  @override
  String get firstVoiceNotePrompt => 'پہلا صوتی نوٹ چھوڑ دو!';

  @override
  String get microphonePermissionRequired => 'مائیکروفون کی اجازت درکار ہے۔';

  @override
  String get saveVoiceNote => 'صوتی نوٹ محفوظ کریں۔';

  @override
  String paragraphRecordingLabel(int index) {
    return 'پیراگراف $index کے لیے وائس ریکارڈنگ';
  }

  @override
  String maxRecordingTime(String time) {
    return 'زیادہ سے زیادہ $time';
  }

  @override
  String get startRecordingPrompt =>
      'ریکارڈنگ شروع کرنے کے لیے بٹن کو تھپتھپائیں۔';

  @override
  String get voiceNoteUploadError => 'صوتی نوٹ اپ لوڈ ناکام ہو گیا۔';

  @override
  String get report => 'رپورٹ';

  @override
  String get podcastStudio => 'پوڈ کاسٹ اسٹوڈیو';

  @override
  String get soundEffects => 'صوتی اثرات';

  @override
  String get startNarrationPrompt =>
      'باب کو بیان کرنا شروع کرنے کے لیے ریکارڈ بٹن کو تھپتھپائیں۔';

  @override
  String get narrationUploading => 'بیانیہ اپ لوڈ ہو رہا ہے...';

  @override
  String get narrationUploadSuccess => 'کامیابی سے اپ لوڈ ہو گیا!';

  @override
  String get narrationUploadError => 'اپ لوڈ ناکام ہو گیا۔';

  @override
  String get selectNarration => 'بیان کو منتخب کریں۔';

  @override
  String narratorLabel(String name) {
    return 'راوی: $name';
  }

  @override
  String get noNarrations => 'ابھی تک کوئی روایت نہیں ہے۔';

  @override
  String get firstNarrationPrompt => 'پہلی آڈیو بک ریکارڈ کریں!';

  @override
  String get pendingNarrationsEmpty => 'کوئی زیر التواء روایت نہیں ہے۔';

  @override
  String get approve => 'منظور کرو';

  @override
  String get nowPlaying => 'اب چل رہا ہے۔';

  @override
  String get sleepTimer => 'نیند کا ٹائمر';

  @override
  String minutesLabel(int minutes) {
    return '$minutes منٹ';
  }

  @override
  String get endOfChapter => 'باب کا اختتام';

  @override
  String stopAfterMinutes(int minutes) {
    return '$minutes منٹ کے بعد رکیں۔';
  }

  @override
  String get newAudioChapter => 'نیا آڈیو باب';

  @override
  String get editAudioChapter => 'باب میں ترمیم کریں۔';

  @override
  String get recordingStatusLabel => 'ریکارڈنگ...';

  @override
  String get recordingCompleteLabel => 'ریکارڈنگ مکمل';

  @override
  String get rerecordLabel => 'دوبارہ ریکارڈ کریں۔';

  @override
  String get readyToRecordLabel => 'ریکارڈ کرنے کے لیے تیار';

  @override
  String get startRecordingActionLabel =>
      'ریکارڈنگ شروع کرنے کے لیے بٹن کو تھپتھپائیں۔';

  @override
  String get storyFormat => 'کہانی کی شکل';

  @override
  String get writtenStory => 'تحریری کہانی';

  @override
  String get writeText => 'متن کے طور پر لکھیں۔';

  @override
  String get audioStory => 'آڈیو کہانی';

  @override
  String get recordAudio => 'آڈیو کے بطور ریکارڈ کریں۔';

  @override
  String get audioStoryInfo =>
      'آپ اپنی کہانی کو آڈیو کے طور پر ریکارڈ کریں گے۔ آپ مائیکروفون کے ساتھ ہر باب پڑھ سکتے ہیں۔';

  @override
  String get effectRain => 'بارش';

  @override
  String get effectThunder => 'گرج';

  @override
  String get effectWind => 'ہوا';

  @override
  String get effectFire => 'آگ';

  @override
  String get effectOcean => 'سمندر کی لہریں۔';

  @override
  String get effectBirds => 'پرندے';

  @override
  String get effectFootsteps => 'قدموں';

  @override
  String get effectDoor => 'دروازہ کھولنا';

  @override
  String get effectKnock => 'دروازہ کھٹکھٹانا';

  @override
  String get effectGlass => 'شیشہ توڑنا';

  @override
  String get effectSuspense => 'سسپنس';

  @override
  String get effectRomantic => 'رومانوی';

  @override
  String get effectHappy => 'خوش';

  @override
  String get effectSad => 'اداس';

  @override
  String get effectHorror => 'وحشت';

  @override
  String get effectCrowd => 'بھیڑ';

  @override
  String get effectCity => 'شہر';

  @override
  String get effectForest => 'جنگل';

  @override
  String get anonymousLabel => 'گمنام';

  @override
  String get categoryNature => 'فطرت';

  @override
  String get categoryAction => 'ایکشن';

  @override
  String get categoryMusic => 'موسیقی';

  @override
  String get categoryAmbience => 'ماحول';

  @override
  String get pleaseEnterChapterTitle => 'براہ کرم باب کا عنوان درج کریں۔';

  @override
  String get pleaseRecordAudio => 'براہ کرم آڈیو ریکارڈ کریں۔';

  @override
  String get paragraph => 'پیراگراف';

  @override
  String get noPendingNarrations => 'کوئی زیر التواء روایت نہیں ہے۔';

  @override
  String effectsCount(int count) {
    return '$count اثرات';
  }

  @override
  String get studioGain => 'حاصل کرنا';

  @override
  String get studioReverb => 'Reverb';

  @override
  String get studioNoiseReduction => 'شور کی کمی';

  @override
  String get micSettings => 'مائیک کی ترتیبات';

  @override
  String get waveform => 'ویوفارم';

  @override
  String get fromYourVoice => 'آپ کی آواز سے';

  @override
  String get listenNow => 'اب سنو';

  @override
  String get minutes => 'منٹس';

  @override
  String get effectPiano => 'پیانو';

  @override
  String get speed => 'رفتار';

  @override
  String get likeVerb => 'پسند';

  @override
  String get studioRecording => 'ریکارڈنگ';

  @override
  String get studioPaused => 'روک دیا گیا';

  @override
  String get studioResume => 'دوبارہ شروع کریں۔';

  @override
  String get studioStop => 'رک جاؤ';

  @override
  String get studioTrimStart => 'ٹرم اسٹارٹ';

  @override
  String get studioTrimEnd => 'ٹرم اینڈ';

  @override
  String get studioDeleteSegment => 'سیگمنٹ کو حذف کریں۔';

  @override
  String get studioNoiseRemoval => 'شور ہٹانا';

  @override
  String get studioAudioCleaning => 'آڈیو کی صفائی';

  @override
  String get studioEffectsLibrary => 'اثرات لائبریری';

  @override
  String get authorNote => 'مصنف کا نوٹ';

  @override
  String get listenAuthorNote => 'مصنف کا نوٹ سنیں۔';

  @override
  String get addToCollection => 'مجموعہ میں شامل کریں۔';

  @override
  String get createCollection => 'مجموعہ بنائیں';

  @override
  String get collectionName => 'مجموعہ کا نام';

  @override
  String get myCollections => 'میرے مجموعے';

  @override
  String get readyToRecord => 'ریکارڈ کرنے کے لیے تیار';

  @override
  String get script => 'اسکرپٹ';

  @override
  String get autoScroll => 'آٹو سکرول';

  @override
  String get discardRecordingTitle => 'ریکارڈنگ کو مسترد کریں۔';

  @override
  String get discardRecordingDesc => 'ریکارڈنگ کی تفصیل کو مسترد کریں۔';

  @override
  String get uploadSuccess => 'اپ لوڈ کامیابی';

  @override
  String uploadFailed(String error) {
    return 'اپ لوڈ ناکام ہو گیا۔';
  }

  @override
  String get narrationPublishedTitle => 'بیانیہ شائع ہوا۔';

  @override
  String get narrationPublishedDesc => 'بیان شائع شدہ تفصیل';

  @override
  String get micPermissionRequired => 'مائیکروفون کی اجازت درکار ہے۔';

  @override
  String get giftLabel => 'گفٹ لیبل';

  @override
  String get bookmark => 'بک مارک';

  @override
  String get bookmarkAdded => 'بک مارک شامل کیا گیا۔';

  @override
  String get bookmarkRemoved => 'بک مارک ہٹا دیا گیا۔';

  @override
  String get selectGift => 'تحفہ منتخب کریں۔';

  @override
  String giftSent(String name) {
    return 'گفٹ اس پر بھیجا گیا: $name';
  }

  @override
  String get premiumListening => 'پریمیم سننا';

  @override
  String get noCollectionsYet => 'ابھی تک کوئی مجموعہ نہیں ہے۔';

  @override
  String get createFirstCollection => 'اپنا پہلا مجموعہ بنائیں!';

  @override
  String storiesCount(int count) {
    return '$count کہانیاں';
  }

  @override
  String get addedToCollection => 'مجموعہ میں شامل کیا گیا۔';

  @override
  String get removedFromCollection => 'مجموعہ سے ہٹا دیا گیا۔';

  @override
  String get reviewRecording => 'ریکارڈنگ کا جائزہ لیں۔';

  @override
  String get rerecord => 'دوبارہ ریکارڈ کریں۔';

  @override
  String get exitRecordingTitle => 'ریکارڈنگ سے باہر نکلیں۔';

  @override
  String get exitRecordingMessage => 'ریکارڈنگ پیغام سے باہر نکلیں۔';

  @override
  String get effectAdded => 'اثر شامل کیا گیا۔';

  @override
  String get cutRegions => 'علاقوں کو کاٹ دیں۔';

  @override
  String get recording => 'ریکارڈنگ';

  @override
  String get ready => 'تیار';

  @override
  String get voiceNote => 'وائس نوٹ';

  @override
  String get ecoCancellation => 'ایکو کینسلیشن';

  @override
  String get audioCompression => 'آڈیو کمپریشن';

  @override
  String get scriptReading => 'پڑھنا';

  @override
  String get scriptWriting => 'تحریر';

  @override
  String get scriptWritingHint => 'اسکرپٹ رائٹنگ کا اشارہ';

  @override
  String get enterScriptHint => 'اسکرپٹ کا اشارہ درج کریں۔';

  @override
  String get audioEditor => 'آڈیو ایڈیٹر';

  @override
  String get trimAudio => 'ٹرم آڈیو';

  @override
  String get audioEffects => 'آڈیو اثرات';

  @override
  String get fadeEffects => 'دھندلا اثرات';

  @override
  String get backgroundMusic => 'بیک گراؤنڈ میوزک';

  @override
  String get noiseReduction => 'شور کی کمی';

  @override
  String get bassBoost => 'باس بوسٹ';

  @override
  String get reverb => 'Reverb';

  @override
  String get duration => 'دورانیہ';

  @override
  String get applyChanges => 'تبدیلیاں لاگو کریں۔';

  @override
  String get bgMusicRain => 'بارش';

  @override
  String get bgMusicForest => 'جنگل';

  @override
  String get bgMusicPiano => 'پیانو';

  @override
  String get bgMusicLofi => 'لوفی';

  @override
  String get bgMusicOcean => 'سمندر';

  @override
  String get bgMusicCafe => 'کیفے';

  @override
  String get equalizer => 'برابر کرنے والا';

  @override
  String get bass => 'باس';

  @override
  String get treble => 'تگنا';

  @override
  String get reset => 'دوبارہ ترتیب دیں۔';

  @override
  String get addBookmark => 'بک مارک شامل کریں۔';

  @override
  String get bookmarks => 'بک مارکس';

  @override
  String get noBookmarks => 'ابھی تک کوئی بک مارکس نہیں ہیں۔';

  @override
  String get downloadForOffline => 'آف لائن ڈاؤن لوڈ کریں۔';

  @override
  String get downloading => 'ڈاؤن لوڈ ہو رہا ہے...';

  @override
  String get deleteDownload => 'ڈاؤن لوڈ کو حذف کریں۔';

  @override
  String get deleteDownloadConfirm => 'ڈاؤن لوڈ کی تصدیق کو حذف کریں۔';

  @override
  String get shareAtTime => 'وقت پر شیئر کریں۔';

  @override
  String get searchWord => 'لفظ تلاش کریں۔';

  @override
  String get chapterTitle => 'باب کا عنوان';

  @override
  String get apply => 'لگائیں';

  @override
  String get maxDistance => 'زیادہ سے زیادہ فاصلہ';

  @override
  String get defaultUserName => 'صارف';

  @override
  String get insufficientCoinsForSuperLike =>
      'ایڈیٹر کے انتخاب کے لیے ناکافی سکے!';

  @override
  String get km => 'کلومیٹر';

  @override
  String get storyNotFound => 'کہانی نہیں ملی';

  @override
  String get continueListening => 'سننا جاری رکھیں';

  @override
  String get continueReadingPrefix => 'جہاں آپ نے چھوڑا تھا:';

  @override
  String get startListening => 'سننا شروع کریں۔';

  @override
  String get minutesAbbr => 'منٹ';

  @override
  String get audioNote => 'آڈیو نوٹ';

  @override
  String get commentAction => 'تبصرہ';

  @override
  String get commentNotificationTitle => 'آپ کی کہانی پر نیا تبصرہ! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username نے ایک اقتباس پر تبصرہ کیا: \"$username\"';
  }

  @override
  String get tokenError => 'ٹوکن کی معلومات دستیاب نہیں ہے۔';

  @override
  String get socialLikeNotifTitle => 'نئی پسند';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name نے آپ کی پوسٹ کو پسند کیا: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'نیا جواب';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name نے آپ کی پوسٹ کا جواب دیا: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'حوالہ دیا گیا۔';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name نے آپ کی پوسٹ کا حوالہ دیا: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'دوبارہ پوسٹ کیا گیا۔';

  @override
  String socialRepostNotifBody(String name) {
    return '$name نے آپ کی پوسٹ دوبارہ پوسٹ کی۔';
  }

  @override
  String get codexCoinRateTR => '1 کوڈیکس سکے = 3.00 TL';

  @override
  String get codexCoinRateUSD => '1 کوڈیکس سکے = 0.20';

  @override
  String codexCoinLabel(int amount) {
    return 'رقم کوڈیکس کوائن';
  }

  @override
  String get adminPanelSubtitle => 'انتظام اور ترتیبات';

  @override
  String get loginRequired => 'براہ کرم لاگ ان کریں۔';

  @override
  String get noDrafts => 'کوئی مسودہ نہیں ملا۔';

  @override
  String get defaultShareText => 'کوڈیکس کہانیوں سے اقتباس...';

  @override
  String get requiredField => 'یہ فیلڈ درکار ہے۔';

  @override
  String get passwordMismatch => 'پاس ورڈز مماثل نہیں ہیں۔';

  @override
  String get other => 'دیگر';

  @override
  String get postUpdated => 'پوسٹ اپ ڈیٹ!';

  @override
  String get commentDeleted => 'تبصرہ حذف کر دیا گیا!';

  @override
  String get editComment => 'تبصرہ میں ترمیم کریں۔';

  @override
  String get commentUpdated => 'تبصرہ اپ ڈیٹ!';

  @override
  String get userBlockedYou => 'اس صارف نے آپ کو مسدود کر دیا ہے۔';

  @override
  String get unblock => 'غیر مسدود کریں۔';

  @override
  String get premiumSubscription => 'کوڈیکس پریمیم';

  @override
  String get premiumActive => 'فعال';

  @override
  String get premiumFeatureNoAds => 'اشتہار سے پاک تجربہ';

  @override
  String get premiumFeatureMonthlyCoins => '45 کوڈیکس سکے ہر ماہ';

  @override
  String get premiumFeatureBadge => 'خصوصی پریمیم بیج';

  @override
  String premiumExpiryDate(String date) {
    return 'میعاد ختم: $date';
  }

  @override
  String get purchaseButton => 'خریداری';

  @override
  String get restorePurchases => 'خریداریوں کو بحال کریں۔';

  @override
  String get coinPackageSubtitle => 'کوڈیکس سکے کا پیکیج';

  @override
  String get premiumActivated => 'پریمیم رکنیت چالو! 🎉';

  @override
  String get giftReceivedTitle => 'تحفہ موصول ہوا! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName نے آپ کو \'$senderName\' کے لیے $senderName سکے بھیجے!';
  }

  @override
  String get giftSentTitle => 'تحفہ بھیجا گیا ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'آپ نے مصنف $amount کو $amount سکے بھیجے۔';
  }

  @override
  String get premiumActiveTitle => 'پریمیم ایکٹو! 🌟';

  @override
  String get premiumActiveBody =>
      'آپ کی کوڈیکس پریمیم رکنیت کامیابی کے ساتھ چالو ہو گئی ہے۔ شکریہ!';

  @override
  String get coinsLoadedTitle => 'سکے بھرے ہوئے 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount سکے آپ کے اکاؤنٹ میں شامل کیے گئے۔ خوش پڑھنا!';
  }

  @override
  String get editorsChoiceDesc => 'ضرور پڑھیں، ضرور دیکھیں';

  @override
  String get channels => 'چینلز';

  @override
  String get createChannel => 'چینل بنائیں';

  @override
  String get channelDesc => 'تفصیل';

  @override
  String get channelNameHint => 'مثال کے طور پر: بک کلب';

  @override
  String get joinChannel => 'چینل جوائن کریں۔';

  @override
  String get channelMembers => 'ممبران';

  @override
  String get noChannels => 'ابھی تک کوئی چینل نہیں ہے۔ ایک بنائیں!';

  @override
  String get createChannelTitle => 'چینل بنائیں';

  @override
  String get noPinnedMessages => 'کوئی پن کردہ پیغامات نہیں۔';

  @override
  String pinnedBy(String senderName) {
    return '$senderName کے ذریعے پن کیا گیا';
  }

  @override
  String slowModeActive(int seconds) {
    return 'سست موڈ فعال۔ براہ کرم ${seconds}s انتظار کریں۔';
  }

  @override
  String get uploadingMedia => 'میڈیا اپ لوڈ ہو رہا ہے...';

  @override
  String get shareImage => 'تصویر شیئر کریں۔';

  @override
  String get shareVideo => 'ویڈیو شیئر کریں۔';

  @override
  String get camera => 'کیمرہ';

  @override
  String get moderationSettings => 'اعتدال کی ترتیبات';

  @override
  String get slowMode => 'سست موڈ';

  @override
  String slowModeCooldownDesc(int seconds) {
    return 'پیغامات کے درمیان ${seconds}s انتظار کا وقت';
  }

  @override
  String get selectDuration => 'مدت منتخب کریں۔';

  @override
  String userMutedFor(String duration) {
    return 'صارف کو $duration کے لیے خاموش کر دیا گیا';
  }

  @override
  String get myProfile => 'میرا پروفائل';

  @override
  String get promoteToAdmin => 'ایڈمن کو ترقی دیں۔';

  @override
  String get demoteAdmin => 'ایڈمن کو ہٹا دیں۔';

  @override
  String get muteUser => 'خاموش';

  @override
  String get kick => 'لات مارنا';

  @override
  String get ban => 'پابندی';

  @override
  String get unpinMessage => 'پیغام کو ان پن کریں۔';

  @override
  String get pinMessage => 'پیغام پن کریں۔';

  @override
  String welcomeToRoom(String roomName) {
    return '# $roomName کمرے میں خوش آمدید!';
  }

  @override
  String get startConversation => 'بات چیت شروع کریں۔';

  @override
  String get typeToSearch => 'تلاش کرنے کے لیے ٹائپ کریں۔';

  @override
  String noResultsFor(String query) {
    return '\"$query\" کے لیے کوئی نتیجہ نہیں';
  }

  @override
  String get changePassword => 'پاس ورڈ تبدیل کریں۔';

  @override
  String get oldPassword => 'پرانا پاس ورڈ';

  @override
  String get newPassword => 'نیا پاس ورڈ';

  @override
  String get passwordRequired => 'پاس ورڈ درکار ہے۔';

  @override
  String get incorrectPassword => 'غلط پاس ورڈ';

  @override
  String get passwordUpdated => 'پاس ورڈ کامیابی کے ساتھ اپ ڈیٹ ہو گیا۔';

  @override
  String enterRoomPassword(String roomName) {
    return '#$roomName کے لیے پاس ورڈ درج کریں';
  }

  @override
  String get textChannels => 'ٹیکسٹ چینلز';

  @override
  String get createTextChannel => 'ٹیکسٹ چینل بنائیں';

  @override
  String get textChannel => 'چینل کو ٹیکسٹ کریں۔';

  @override
  String get lockedChannel => 'مقفل چینل (انکرپٹڈ)';

  @override
  String get editChannel => 'چینل میں ترمیم کریں۔';

  @override
  String get channelDescription => 'چینل کی تفصیل';

  @override
  String get members => 'ممبران';

  @override
  String get online => 'آن لائن';

  @override
  String get offline => 'آف لائن';

  @override
  String get owner => 'مالک';

  @override
  String get admin => 'ایڈمن';

  @override
  String slowModeDesc(int seconds) {
    return 'اراکین ہر $seconds سیکنڈ میں پیغام بھیج سکتے ہیں۔';
  }

  @override
  String get channelCreated => 'چینل کامیابی سے بن گیا۔';

  @override
  String get channelDeleted => 'چینل حذف کر دیا گیا۔';

  @override
  String get deleteChannelConfirm =>
      'کیا آپ واقعی اس چینل کو حذف کرنا چاہتے ہیں؟ کالعدم نہیں کیا جا سکتا۔';

  @override
  String get leaveChannelConfirm => 'کیا آپ واقعی اس چینل کو چھوڑنا چاہتے ہیں؟';

  @override
  String get messagePinned => 'پیغام پن کر دیا گیا۔';

  @override
  String get messageUnpinned => 'پیغام ہٹا دیا گیا۔';

  @override
  String get searchChannels => 'چینلز تلاش کریں۔';

  @override
  String get searchMembers => 'اراکین کو تلاش کریں۔';

  @override
  String get noMembers => 'کوئی ممبر نہیں ملا';

  @override
  String get gallery => 'گیلری';

  @override
  String get copyText => 'متن کاپی کریں۔';

  @override
  String get readingListCreated => 'پڑھنے کی فہرست بنائی گئی۔';

  @override
  String get readingListDeleted => 'پڑھنے کی فہرست حذف کر دی گئی۔';

  @override
  String get addToReadingList => 'پڑھنے کی فہرست میں شامل کریں۔';

  @override
  String get createReadingList => 'پڑھنے کی فہرست بنائیں';

  @override
  String get publicList => 'عوامی';

  @override
  String get privateList => 'نجی فہرست';

  @override
  String get emptyReadingList => 'پڑھنے کی یہ فہرست خالی ہے۔';

  @override
  String get join => 'شمولیت';

  @override
  String get required => 'درکار ہے۔';

  @override
  String get closeSearch => 'تلاش بند کریں۔';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'کوڈیکس پر میں نے پڑھنے کی فہرست \'$listName\' کو چیک کریں! $listName عظیم کہانیوں پر مشتمل ہے۔';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'میری کوڈیکس پڑھنے کی فہرست: $listName';
  }

  @override
  String get noReadingListsCreated => 'آپ نے ابھی تک کوئی فہرست نہیں بنائی ہے۔';

  @override
  String get noPublicReadingLists =>
      'اس صارف کے لیے کوئی عوامی فہرستیں نہیں ہیں۔';

  @override
  String get untitledCollection => 'بلا عنوان مجموعہ';

  @override
  String get shareList => 'فہرست شیئر کریں۔';

  @override
  String get addMembers => 'ممبرز کو شامل کریں۔';

  @override
  String get broadcastChannel => 'براڈکاسٹ چینل';

  @override
  String get broadcastRoom => 'براڈکاسٹ روم';

  @override
  String get onlyAdminsCanPostInRoom =>
      'اس کمرے میں صرف ایڈمن ہی پوسٹ کر سکتے ہیں۔';

  @override
  String get roomCapacity => 'کمرے کی گنجائش';

  @override
  String get unlimited => 'لا محدود';

  @override
  String usersCount(int count) {
    return '$count صارفین';
  }

  @override
  String get roomFull => 'کمرہ بھرا۔';

  @override
  String get joinRoom => 'کمرے میں شامل ہوں۔';

  @override
  String chapterAge(String age) {
    return 'باب $age';
  }

  @override
  String get synopsis => 'خلاصہ';

  @override
  String get nextBook => 'اگلی کتاب';

  @override
  String get currentlyReading => 'فی الحال پڑھ رہے ہیں۔';

  @override
  String get editorsChoiceAction => 'ایڈیٹر کا انتخاب';

  @override
  String matchScore(int score) {
    return '%$score میچ';
  }

  @override
  String get nearby => 'آس پاس';

  @override
  String get editMatchProfile => 'میچ پروفائل میں ترمیم کریں۔';

  @override
  String get photosMax5 => 'تصاویر (زیادہ سے زیادہ 6)';

  @override
  String get booksReadCount => 'کتابیں پڑھیں';

  @override
  String get favoriteBook => 'پسندیدہ کتاب';

  @override
  String get top10Books => 'پسندیدہ کتابیں۔';

  @override
  String get bookLabel => 'کتاب';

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
  String get publishedANewStory => 'ایک نئی کہانی شائع کی';

  @override
  String get publishedANewChapter => 'ایک نیا باب شائع کیا';

  @override
  String get codexChatTitle => 'کوڈیکس کے ساتھ چیٹ کریں۔';

  @override
  String get codexChatSubtitle => 'کرداروں کے ساتھ چیٹ کریں۔';

  @override
  String get codexChatBadge => 'اے آئی';

  @override
  String get codexPreparing => 'کوڈیکس تیار ہو رہا ہے...';

  @override
  String get codexActivate => 'کوڈیکس کو چالو کریں۔';

  @override
  String get codexLoadingInfo =>
      'کوڈیکس انجن ڈاؤن لوڈ ہو رہا ہے (~2.5 جی بی)۔ یہ مکمل طور پر آف لائن استعمال کے لیے ایک بار کا عمل ہے۔';

  @override
  String get codexFirstTimeInfo =>
      'اس کردار کے ساتھ چیٹ کرنے کے لیے، مجھے آپ کے فون (~2.5 GB) پر کوڈیکس انجن ڈاؤن لوڈ کرنے کی ضرورت ہے۔ ایک بار ڈاؤن لوڈ ہونے کے بعد، یہ 100% آف لائن کام کرتا ہے۔';

  @override
  String get stopDownload => 'ڈاؤن لوڈ بند کریں۔';

  @override
  String get codexOfflineSupport => 'ڈاؤن لوڈ کے بعد انٹرنیٹ کی ضرورت نہیں ہے۔';

  @override
  String get poweredByCodex => 'کوڈیکس کے ذریعہ تقویت یافتہ';

  @override
  String get aboutCodex => 'کوڈیکس کے بارے میں';

  @override
  String get codexDescription =>
      'Codex ایک ملکیتی AI انجن ہے جو خاص طور پر Codex Story کے لیے تیار کیا گیا ہے۔ تمام پروسیسنگ براہ راست آپ کے آلے پر ہوتی ہے۔';

  @override
  String get codexLabelEngine => '🚀 انجن';

  @override
  String get codexLabelPrivacy => '🔒 رازداری';

  @override
  String get codexLabelInternet => '🌐 انٹرنیٹ';

  @override
  String get codexLabelChat => '💬 چیٹ';

  @override
  String get codexStatusUnlimitedChat => 'لامحدود پیغام رسانی';

  @override
  String get codexStatusPrivacyInfo =>
      'ڈیٹا کبھی بھی ڈیوائس کو نہیں چھوڑتا ہے۔';

  @override
  String get codexStatusNoInternet => 'ضرورت نہیں (مکمل طور پر آف لائن)';

  @override
  String get codexStatusCheckingDevice => 'آلہ چیک کیا جا رہا ہے...';

  @override
  String get codexStatusCheckingModel => 'ماڈل فائل کی جانچ ہو رہی ہے...';

  @override
  String get codexStatusLoadingContext =>
      'ابواب اور کردار کا سیاق و سباق لوڈ ہو رہا ہے...';

  @override
  String get codexStatusStartingSession => 'کریکٹر سیشن شروع ہو رہا ہے...';

  @override
  String get codexToChatWith => 'کے ساتھ بات چیت کرنے کے لئے';

  @override
  String codexChatHint(String characterName) {
    return '$characterName کے ساتھ بات کریں...';
  }

  @override
  String get codexModelNotReady =>
      'ماڈل فائل نہیں ملی۔ براہ کرم پہلے ڈاؤن لوڈ کریں۔';

  @override
  String get storyWorldTitle => 'کہانی کی دنیا';

  @override
  String get charactersTab => 'کردار';

  @override
  String get glossaryTab => 'لغت';

  @override
  String get timelineTab => 'ٹائم لائن';

  @override
  String get factionsTab => 'دھڑے بندی';

  @override
  String get worldMapTab => 'دنیا کا نقشہ';

  @override
  String get relationMapTab => 'رشتے کا نقشہ';

  @override
  String get factionName => 'دھڑے کا نام';

  @override
  String get factionMotto => 'موٹو';

  @override
  String get factionMottoHint => 'مثال: اتحاد طاقت ہے...';

  @override
  String get factionDescription => 'تفصیل';

  @override
  String get factionColor => 'رنگ';

  @override
  String get factionMembers => 'ممبران';

  @override
  String get addFaction => 'گروہ شامل کریں۔';

  @override
  String get editFaction => 'دھڑے میں ترمیم کریں۔';

  @override
  String get noFactionsYet => 'ابھی تک کوئی دھڑے شامل نہیں ہوئے۔';

  @override
  String get selectMembers => 'ممبرز کو منتخب کریں۔';

  @override
  String memberCount(int count) {
    return '$count اراکین';
  }

  @override
  String get addRelation => 'رشتہ شامل کریں۔';

  @override
  String get editRelation => 'تعلقات میں ترمیم کریں۔';

  @override
  String get relationType => 'قسم';

  @override
  String get relationRomantic => '❤️ رومانٹک';

  @override
  String get relationEnemy => '⚔️ دشمن';

  @override
  String get relationFamily => '👨‍👩‍👧 خاندان';

  @override
  String get relationAlly => '🤝 اتحادی';

  @override
  String get relationRival => '🔥 حریف';

  @override
  String get relationMentor => '🎓 سرپرست';

  @override
  String get relationBetrayal => '💔 خیانت';

  @override
  String get relationServant => '🛡️ خادم';

  @override
  String get relationPolitical => '🏛️ سیاسی';

  @override
  String get relationMysterious => '❓ پراسرار';

  @override
  String get relationDescription => 'تفصیل';

  @override
  String get relationStrength => 'رشتے کی مضبوطی۔';

  @override
  String get relationDirection => 'سمت';

  @override
  String get oneWay => 'ایک راستہ';

  @override
  String get twoWay => 'دو طرفہ';

  @override
  String get showAll => 'تمام';

  @override
  String get connections => 'کنکشنز';

  @override
  String get noRelationsYet =>
      'ابھی تک کوئی کردار تعلقات شامل نہیں کیے گئے ہیں۔';

  @override
  String get selectCharacter => 'کریکٹر منتخب کریں۔';

  @override
  String get fromCharacter => 'سے';

  @override
  String get toCharacter => 'کو';

  @override
  String get characterStatus => 'حیثیت';

  @override
  String get statusAlive => 'زندہ';

  @override
  String get statusDead => 'مردہ';

  @override
  String get statusMissing => 'لاپتہ';

  @override
  String get statusUnknown => 'نامعلوم';

  @override
  String get firstAppearance => 'پہلی ظاہری شکل';

  @override
  String get firstAppearanceHint => 'مثال: باب 3';

  @override
  String get personalityTraits => 'شخصیت کی خصوصیات';

  @override
  String get addTrait => 'خصلت شامل کریں۔';

  @override
  String get traitName => 'خصلت کا نام';

  @override
  String get traitNameHint => 'مثال: ہمت';

  @override
  String get traitValue => 'قدر (1-10)';

  @override
  String get characterGallery => 'کریکٹر گیلری';

  @override
  String get addImage => 'تصویر شامل کریں۔';

  @override
  String get characterProfile => 'کریکٹر پروفائل';

  @override
  String get worldMap => 'دنیا کا نقشہ';

  @override
  String get uploadMap => 'نقشہ اپ لوڈ کریں۔';

  @override
  String get addPin => 'پن شامل کریں۔';

  @override
  String get editPin => 'پن میں ترمیم کریں۔';

  @override
  String get pinTitle => 'مقام کا نام';

  @override
  String get pinDescription => 'مقام کی تفصیل';

  @override
  String get noPinsYet => 'ابھی تک کوئی پن شامل نہیں کیا گیا ہے۔';

  @override
  String get noMapYet => 'ابھی تک دنیا کا کوئی نقشہ اپ لوڈ نہیں ہوا۔';

  @override
  String get tapToAddPin => 'پن شامل کرنے کے لیے نقشے پر تھپتھپائیں۔';

  @override
  String get authorControls => 'مصنف کنٹرولز';

  @override
  String get visibilitySettings => 'مرئیت کی ترتیبات';

  @override
  String get hideItem => 'چھپائیں';

  @override
  String get showItem => 'دکھائیں۔';

  @override
  String get spoilerProtection => 'سپوئلر پروٹیکشن';

  @override
  String get visibleAfterChapter => 'باب کے بعد نظر آتا ہے۔';

  @override
  String get worldStats => 'عالمی اعدادوشمار';

  @override
  String get hiddenItems => 'پوشیدہ اشیاء';

  @override
  String get visibleItems => 'مرئی اشیاء';

  @override
  String get exploreWorld => 'دنیا کو دریافت کریں۔';

  @override
  String get worldBuilding => 'ورلڈ بلڈنگ';

  @override
  String get noContentYet => 'ابھی تک کوئی مواد شامل نہیں کیا گیا۔';

  @override
  String get writeToCreateStory => 'کہانی بنانے کے لیے لکھیں۔';

  @override
  String get recordToCreateStory => 'کہانی بنانے کے لیے ریکارڈ کریں۔';

  @override
  String get voiceNoteManagementDesc =>
      'آپ کی کہانی کے ساتھ ایک صوتی نوٹ منسلک ہے۔ آپ کیا کرنا چاہیں گے؟';

  @override
  String get draftAutoLoaded => 'ڈرافٹ خود کار طریقے سے بھری ہوئی ہے۔';

  @override
  String get draftFound => 'مسودہ ملا';

  @override
  String get draftRestoreQuestion =>
      'آپ کے پاس ایک غیر محفوظ شدہ مسودہ ہے۔ کیا آپ اسے لوڈ کرنا چاہیں گے؟';

  @override
  String get noDelete => 'نہیں، حذف کریں۔';

  @override
  String get yesLoad => 'جی ہاں، لوڈ';

  @override
  String get selectHint => 'منتخب کریں...';

  @override
  String get currentMembers => 'موجودہ ممبران';

  @override
  String get charactersCount => 'حروف شمار کریں';

  @override
  String get wordCountLabel => 'الفاظ شمار کریں';

  @override
  String get overview => 'جائزہ';

  @override
  String get analytics => 'تجزیات';

  @override
  String get quickLook => 'فوری نظر';

  @override
  String get likesNoun => 'پسند کرتا ہے۔';

  @override
  String get commentsNoun => 'تبصرے';

  @override
  String get libraryNoun => 'لائبریری';

  @override
  String get authorNoteTab => 'مصنف کا نوٹ';

  @override
  String get storyTip => 'کہانی ٹپ';

  @override
  String get dashboardAuthorNoteDesc =>
      'یقینی بنائیں کہ آپ کی کور کی تصویر اعلیٰ معیار کی ہے۔ قارئین 40% زیادہ پرکشش کور پر کلک کریں۔';

  @override
  String get formatInteractive => 'انٹرایکٹو کہانی';

  @override
  String get formatStandard => 'معیاری';

  @override
  String get interactiveStoryDesc =>
      'قاری کے انتخاب کی بنیاد پر برانچنگ پاتھز اور مختلف اختتام کے ساتھ ایک انٹرایکٹو افسانہ بنائیں۔';

  @override
  String get standardStoryDesc =>
      'روایتی لکیری پڑھنے کا تجربہ باب بہ باب لکھا گیا۔';

  @override
  String get nodes => 'نوڈس';

  @override
  String get roadmap => 'روڈ میپ';

  @override
  String get howToWriteInteractive => 'ایک انٹرایکٹو کہانی کیسے لکھیں؟';

  @override
  String get howToWriteStep1Title => 'اسٹارٹ نوڈ بنائیں';

  @override
  String get howToWriteStep1Desc =>
      'آپ جو پہلا نوڈ شامل کرتے ہیں وہ کہانی کا انٹری پوائنٹ بن جاتا ہے۔';

  @override
  String get howToWriteStep2Title => 'کہانی کا متن لکھیں۔';

  @override
  String get howToWriteStep2Desc =>
      'وہ پیراگراف لکھیں جو قارئین کو نوڈ کے اندر نظر آئے گا۔';

  @override
  String get howToWriteStep3Title => 'فیصلے کے اختیارات شامل کریں۔';

  @override
  String get howToWriteStep3Desc =>
      'ریڈر کے لیے \'گو بائیں\'، \'دائیں جائیں\' جیسے بٹن شامل کریں۔';

  @override
  String get howToWriteStep4Title => 'لنک نوڈس ایک ساتھ';

  @override
  String get howToWriteStep4Desc =>
      'منتخب کریں کہ ہر فیصلہ کس نوڈ کی طرف جاتا ہے۔';

  @override
  String get howToWriteStep5Title => 'اختتامی پوائنٹس سیٹ کریں۔';

  @override
  String get howToWriteStep5Desc =>
      'نوڈس کو نشان زد کریں جہاں کہانی \'اینڈ پوائنٹ\' کے طور پر ختم ہوتی ہے۔';

  @override
  String get gotItClose => 'سمجھ آیا، بند کرو';

  @override
  String get totalNodes => 'کل نوڈس';

  @override
  String get endPoints => 'اختتامی پوائنٹس';

  @override
  String get noChoiceNodes => 'کوئی انتخاب نہیں۔';

  @override
  String get unlinkedOptions => 'غیر منسلک';

  @override
  String get fullyLinked => 'مکمل طور پر منسلک';

  @override
  String get missingLink => 'غائب لنک';

  @override
  String get noOptions => 'کوئی اختیارات نہیں۔';

  @override
  String get endNode => 'اختتامی نوڈ';

  @override
  String get unlinked => 'غیر منسلک';

  @override
  String get notSet => 'سیٹ نہیں';

  @override
  String nodeOptions(int count) {
    return 'اختیارات: $count';
  }

  @override
  String get deleteNodeWarning =>
      'کیا آپ واقعی اس نوڈ اور اس سے منسلک اختیارات کو حذف کرنا چاہتے ہیں؟';

  @override
  String get treeStartNode => 'نوڈ شروع کریں۔';

  @override
  String get treeNormalNode => 'باقاعدہ نوڈ';

  @override
  String get treeEndNode => 'اختتامی نوڈ';

  @override
  String get treeWarning => 'غائب/خرابی۔';

  @override
  String routeTo(String target) {
    return 'ہدف: $target';
  }

  @override
  String get nodeEditor => 'نوڈ ایڈیٹر';

  @override
  String get addNode => 'نیا نوڈ شامل کریں۔';

  @override
  String get editNode => 'نوڈ میں ترمیم کریں۔';

  @override
  String get nodeTitle => 'نوڈ کا عنوان';

  @override
  String get nodeContent => 'کہانی کا مواد';

  @override
  String get nodeTitleHint => 'مثال کے طور پر: سیاہ جنگل';

  @override
  String get nodeContentHint =>
      'کہانی کے اس حصے میں کیا ہوتا ہے؟ منظر بیان کریں...';

  @override
  String get nodeIsEnd => 'کیا یہ ایک اختتامی نقطہ ہے؟';

  @override
  String get nodeIsEndDesc =>
      'اگر منتخب کیا جائے تو کوئی آپشن نہیں دیا جاتا اور کہانی یہاں ختم ہو جاتی ہے۔';

  @override
  String get options => 'اختیارات';

  @override
  String get addOption => 'آپشن شامل کریں۔';

  @override
  String get optionTextHint => 'مثال کے طور پر: جنگل کی گہرائی میں جائیں۔';

  @override
  String get targetNodeNotSet => 'ٹارگٹ نوڈ سیٹ نہیں ہے۔';

  @override
  String targetNodeSet(String target) {
    return 'ہدف: $target';
  }

  @override
  String get selectTargetNode => 'ٹارگٹ نوڈ کو منتخب کریں۔';

  @override
  String get nodeStartStart => 'دوبارہ شروع کریں۔';

  @override
  String nodeTransitions(int count) {
    return 'مرحلہ $count';
  }

  @override
  String get decisionRequired => 'فیصلہ کی ضرورت ہے:';

  @override
  String get noOptionForReader =>
      'قاری کے لیے یہاں کوئی آپشن شامل نہیں کیا گیا ہے۔';

  @override
  String get optionNotLinked => 'یہ آپشن ابھی تک کسی نوڈ سے منسلک نہیں ہے!';

  @override
  String get storyEnd => 'اختتام';

  @override
  String storyEndSteps(int count) {
    return 'آپ $count قدموں میں اس اختتام تک پہنچے!';
  }

  @override
  String get storyEndChoices => 'آپ کے انتخاب نے آپ کو اس انجام تک پہنچایا۔';

  @override
  String get playAgainDiff => 'مختلف انتخاب کے ساتھ دوبارہ کھیلیں';

  @override
  String get badgeInteractive => 'انٹرایکٹو';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'آڈیو بک';

  @override
  String get likeLoginRequired => 'پسند کرنے کے لیے آپ کو لاگ ان کرنا ہوگا۔';

  @override
  String get giftLoginRequired => 'تحفہ بھیجنے کے لیے آپ کو لاگ ان کرنا ہوگا۔';

  @override
  String giftSentSuccess(int amount) {
    return '$amount سکے مصنف کو بھیجے گئے! شکریہ 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'تحفہ بھیجنے میں ناکام: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'ایک خرابی پیش آگئی: $error';
  }

  @override
  String get targetNodeNotFound => 'ٹارگٹ نوڈ نہیں ملا۔';

  @override
  String get noDataFound => 'کوئی ڈیٹا نہیں ملا۔';

  @override
  String get goBack => 'واپس جاؤ';

  @override
  String welcomeUser(String name) {
    return 'خوش آمدید، $name';
  }

  @override
  String get writeJourneyReady =>
      'آج آپ اپنے تصنیف کے سفر میں کیا کر سکتے ہیں؟';

  @override
  String get coAuthors => 'شریک مصنفین';

  @override
  String get addCoAuthor => 'شامل کریں۔';

  @override
  String get noCoAuthorsYet => 'ابھی تک کوئی شریک مصنف نہیں ہے۔';

  @override
  String get searchUserHint => 'صارف نام کے ساتھ تلاش کریں...';

  @override
  String get coAuthorInviteTitle => 'شریک مصنف کی دعوت';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName نے آپ کو کہانی \'$senderName\' میں بطور شریک مصنف شامل کیا!';
  }

  @override
  String get unnamedStory => 'بے نام کہانی';

  @override
  String get anonymousWriter => 'ایک لکھاری';

  @override
  String currentlyEditing(String name) {
    return 'فی الحال ترمیم کر رہا ہے: $name';
  }

  @override
  String get unnamedCoAuthor => 'شریک مصنف';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'ہم Codex Originals کے لیے کم از کم 3 ابواب مفت چھوڑنے کی تجویز کرتے ہیں۔ اگر قارئین پہلے ابواب سے لطف اندوز ہوتے ہیں، تو وہ بقیہ کہانی خریدنا چاہیں گے۔';

  @override
  String get swipeUpForNextCody => 'اگلی کوڈی کے لیے اوپر سوائپ کریں۔';

  @override
  String get featuresSection => 'خصوصیات';

  @override
  String get codexWrapped => 'کوڈیکس لپیٹ';

  @override
  String get codexWrappedDesc => 'آپ کے سالانہ پڑھنے کا خلاصہ';

  @override
  String get readingChallenges => 'پڑھنے کے چیلنجز';

  @override
  String get readingChallengesDesc => 'اپنے پڑھنے کے اہداف طے کریں۔';

  @override
  String get writingStreak => 'اسٹریک لکھنا';

  @override
  String get writingStreakDesc => 'اپنی روزانہ لکھنے کی عادت کو ٹریک کریں۔';

  @override
  String get bookClubs => 'بک کلب';

  @override
  String get bookClubsDesc => 'ایک ساتھ پڑھیں اور بحث کریں۔';

  @override
  String get writingMarathon => 'میراتھن لکھنا';

  @override
  String get writingMarathonDesc => 'NaNoWriMo طرز کے واقعات';

  @override
  String get wrappedLoading => 'آپ کے سال کا خلاصہ...';

  @override
  String get wrappedNoData => 'ابھی تک کافی ڈیٹا نہیں ہے۔';

  @override
  String get wrappedNoDataDesc =>
      'اپنے Codex Wrapped کو غیر مقفل کرنے کے لیے پڑھنا اور لکھنا جاری رکھیں!';

  @override
  String get wrappedSwipe => 'سوائپ کریں۔';

  @override
  String wrappedYourYear(int year) {
    return '$year آپ کا سال تھا!';
  }

  @override
  String get wrappedStoriesRead => 'کہانیاں پڑھیں';

  @override
  String get wrappedTopGenre => 'سرفہرست صنف';

  @override
  String get wrappedTopGenreDesc => 'وہ صنف جس نے آپ کا دل چرا لیا۔';

  @override
  String get wrappedReadingTime => 'کل پڑھنے کا وقت';

  @override
  String get wrappedReadingTimeDesc => 'گھنٹے کہانیوں میں ڈوبتے گزارے۔';

  @override
  String get wrappedWordsRead => 'لفظ میراتھن';

  @override
  String get wrappedWordsReadDesc => 'الفاظ پڑھتے ہیں';

  @override
  String get wrappedWriterSoul => 'مصنف کی روح';

  @override
  String get wrappedWriterSoulDesc => 'لکھے ہوئے الفاظ';

  @override
  String wrappedPercentile(int percentile) {
    return 'آپ سب سے اوپر ہیں $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'کوڈیکس کے قارئین کے درمیان';

  @override
  String get wrappedLongestStreak => 'سب سے لمبی لکیر';

  @override
  String get wrappedLongestStreakDesc => 'مسلسل لکھنے کے دن - بہت اچھا!';

  @override
  String get quizTitle => 'آپ کون سے کردار ہیں؟';

  @override
  String get quizDesc => 'شخصیت کوئز لیں!';

  @override
  String get quizYouAre => 'تم ہو...';

  @override
  String quizShareText(String name) {
    return 'مجھے $name مل گیا! آپ کون سے کردار ہیں؟ # کوڈیکس';
  }

  @override
  String get quizChatBtn => 'گپ شپ';

  @override
  String get quoteStudioTitle => 'کوٹ کارڈ';

  @override
  String get quoteStudioShareBtn => 'شیئر کریں۔';

  @override
  String get quoteCardTitle => 'کوٹ کارڈ';

  @override
  String get quoteShare => 'شیئر کریں۔';

  @override
  String get challengesTitle => 'پڑھنے کے چیلنجز';

  @override
  String get challengesEmpty => 'ابھی تک کوئی اہداف طے نہیں ہوئے ہیں۔';

  @override
  String get challengesEmptyDesc =>
      'اپنی حوصلہ افزائی کو بڑھانے کے لیے پڑھنے کے اہداف طے کریں!';

  @override
  String get challengesAddGoal => 'گول شامل کریں۔';

  @override
  String get challengesPickGoal => 'ایک گول منتخب کریں۔';

  @override
  String get challengesSetTarget => 'اپنا ٹارگٹ سیٹ کریں۔';

  @override
  String challengesGoalSet(int target) {
    return 'گول سیٹ: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year پڑھنے کا مقصد';
  }

  @override
  String get challengeGenreExplorer => 'صنف ایکسپلورر';

  @override
  String get challengeNewAuthors => 'نئی مصنف کی دریافت';

  @override
  String get challengeReadingMarathon => 'میراتھن پڑھنا';

  @override
  String get challengeChapterHunter => 'باب ہنٹر';

  @override
  String get streakTitle => 'اسٹریک لکھنا';

  @override
  String get streakDaysInRow => 'ایک قطار میں دن';

  @override
  String streakLongest(int days) {
    return 'طویل ترین: $days دن';
  }

  @override
  String get streakCalendar => 'کیلنڈر لکھنا';

  @override
  String get streakDailyGoal => 'روزانہ کا مقصد';

  @override
  String get streakRecordStreak => 'ریکارڈ اسٹریک';

  @override
  String get streakFreezing => 'اسٹریک جم رہی ہے!';

  @override
  String get streakFreezingDesc =>
      'آپ نے آج نہیں لکھا۔ 10 سککوں کے لئے اپنی اسٹریک کو بچائیں!';

  @override
  String get streakRescue => 'بچاؤ';

  @override
  String get streakRescued => 'اسٹریک کو بچایا گیا! 🔥';

  @override
  String get streakNotEnoughCoins => 'کافی سکے نہیں ہیں۔';

  @override
  String get streakLessLabel => 'کم';

  @override
  String get streakMoreLabel => 'مزید';

  @override
  String get streakWords => 'الفاظ';

  @override
  String get bookClubTitle => 'بک کلب';

  @override
  String get bookClubDiscover => 'دریافت کریں۔';

  @override
  String get bookClubMine => 'میرے کلب';

  @override
  String get bookClubCreate => 'کلب بنائیں';

  @override
  String get bookClubJoin => 'شمولیت';

  @override
  String get bookClubJoined => 'کلب میں شمولیت اختیار کی! 🎉';

  @override
  String get bookClubCreated => 'کلب بنایا! 🎉';

  @override
  String get bookClubNoClubs => 'ابھی تک کوئی کلب نہیں ہے۔ پہلا بنائیں!';

  @override
  String get bookClubNoJoined => 'آپ ابھی تک کسی کلب میں شامل نہیں ہوئے ہیں۔';

  @override
  String get bookClubName => 'کلب کا نام';

  @override
  String get bookClubDescription => 'تفصیل';

  @override
  String get bookClubStoryId => 'کہانی کی شناخت (اختیاری)';

  @override
  String bookClubMembers(int count) {
    return '$count اراکین';
  }

  @override
  String get liveReadingTitle => 'لائیو پڑھنا';

  @override
  String get liveLabel => 'لائیو';

  @override
  String get liveListeners => 'سننے والے';

  @override
  String get liveYouAreReading => 'آپ پڑھ رہے ہیں۔';

  @override
  String get liveYouAreListening => 'سن رہا ہے۔';

  @override
  String get liveReading => 'آپ پڑھ رہے ہیں۔';

  @override
  String get liveListening => 'سن رہا ہے۔';

  @override
  String get liveWriteMsg => 'ایک پیغام لکھیں...';

  @override
  String get liveChatHint => 'ایک پیغام ٹائپ کریں...';

  @override
  String get liveSessionEnded => 'سیشن ختم ہوا۔';

  @override
  String get betaReaderTitle => 'بیٹا ریڈرز کو منتخب کریں۔';

  @override
  String get betaReaderInfo =>
      'منتخب قارئین اس باب کو شائع کرنے سے پہلے پڑھ سکتے ہیں اور اس پر تبصرہ کر سکتے ہیں۔ آپ 5 لوگوں کو منتخب کر سکتے ہیں۔';

  @override
  String betaReaderSend(int count) {
    return 'بھیجیں ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return '$count بیٹا قارئین کو بھیجا گیا! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'کوئی پیروکار نہیں ملا';

  @override
  String get betaInviteTitle => '📝 بیٹا پڑھنے کی دعوت';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'آپ کو \"$storyTitle\" — $storyTitle شائع ہونے سے پہلے پڑھنے کے لیے مدعو کیا گیا ہے!';
  }

  @override
  String get marathonTitle => 'میراتھن لکھنا';

  @override
  String get marathonStyle => 'NaNoWriMo اسٹائل';

  @override
  String get marathonActiveEvents => 'فعال واقعات';

  @override
  String get marathonLeaderboard => '🏆 لیڈر بورڈ';

  @override
  String get marathonNoEvents => 'ابھی کوئی فعال ایونٹ نہیں ہے۔';

  @override
  String get marathonComingSoon => 'بڑی میراتھن نومبر میں شروع ہوتی ہے!';

  @override
  String get marathonJoin => 'شمولیت';

  @override
  String marathonTargetWords(int target) {
    return 'ہدف: $target الفاظ';
  }

  @override
  String get marathonJoined => 'آپ میراتھن میں شامل ہوئے! ✍️';

  @override
  String get marathonWords => 'الفاظ';

  @override
  String marathonTarget(int count) {
    return 'ہدف: $count الفاظ';
  }

  @override
  String marathonWordCount(int count) {
    return '$count الفاظ';
  }

  @override
  String get giftChapterTitle => '🎁 قسط تحفہ!';

  @override
  String get giftChapterPrice => '5 سککوں کے لیے';

  @override
  String get giftSearchUser => 'صارف کو تلاش کریں...';

  @override
  String get giftSendBtn => 'بھیجیں 🎁';

  @override
  String get giftNotEnoughCoins => 'کافی سکے نہیں ہیں۔';

  @override
  String get giftAlreadyOwned => 'یہ صارف پہلے سے ہی اس باب کا مالک ہے۔';

  @override
  String get giftNotifTitle => '🎁 باب تحفہ!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender نے آپ کو باب \"$sender\" تحفے میں دیا!';
  }

  @override
  String get audioComments => 'آڈیو تبصرے';

  @override
  String get audioCommentsRecord => 'ریکارڈ';

  @override
  String get audioCommentsStop => 'رک جاؤ';

  @override
  String get audioCommentsEmpty =>
      'ابھی تک کوئی آڈیو تبصرے نہیں ہیں۔ پہلے بنیں! 🎙️';

  @override
  String get audioCommentAdded => 'آڈیو تبصرہ شامل کیا گیا!';

  @override
  String get spoilerLabel => '⚠️ سپوئلر — ظاہر کرنے کے لیے تھپتھپائیں۔';

  @override
  String purchaseBuyAll(int price) {
    return 'تمام خریدیں ($price سکے)';
  }

  @override
  String get purchaseBuyAllDesc => 'ایک ساتھ تمام ابواب کو غیر مقفل کریں۔';

  @override
  String get purchaseBuyAllTitle => 'تمام ابواب خریدیں۔';

  @override
  String purchaseBuyAllConfirm(int price) {
    return '$price سکوں کے تمام ابواب کو غیر مقفل کریں؟ (20% رعایت!)';
  }

  @override
  String get purchaseBuyBtn => 'خریدیں۔';

  @override
  String get purchaseSuccess => 'تمام ابواب کھل گئے! 🎉';

  @override
  String get pdfExportTitle => 'PDF کے طور پر ڈاؤن لوڈ کریں۔';

  @override
  String get pdfExportDesc => 'کہانی کو آف لائن پڑھیں';

  @override
  String get pdfGenerating => 'پی ڈی ایف تیار کر رہا ہے...';

  @override
  String get pdfGenerateError => 'PDF نہیں بن سکی';

  @override
  String get voiceMappingTitle => 'وائس میپنگ';

  @override
  String get voiceMappingSave => 'محفوظ کریں۔';

  @override
  String get voiceMappingInfo =>
      'ہر کردار کے لیے ایک مختلف آواز منتخب کریں۔ TTS پڑھنے کے دوران، ڈائیلاگ میپڈ آواز کے ساتھ پڑھے جائیں گے۔';

  @override
  String get voiceMappingSaved => 'صوتی نقشے محفوظ ہو گئے! 🎙️';

  @override
  String get voiceMappingNarrator => 'راوی';

  @override
  String get fanficLabel => 'فین فکشن';

  @override
  String get fanficOriginalStory => 'اصل کہانی';

  @override
  String get fanficBadge => 'فین فکشن';

  @override
  String get fanficCreateLabel => 'کیا یہ مداح کا افسانہ ہے؟';

  @override
  String get fanficSelectOriginal => 'اصل کہانی کا انتخاب کریں۔';

  @override
  String get storyViews => 'مناظر';

  @override
  String get storyLikes => 'پسند کرتا ہے۔';

  @override
  String get storyStatus => 'حیثیت';

  @override
  String get storyCompleted => 'مکمل';

  @override
  String get storyOngoing => 'جاری ہے۔';

  @override
  String get storyCopyright => 'کاپی رائٹ';

  @override
  String get storyAllRightsReserved => 'جملہ حقوق محفوظ ہیں۔';

  @override
  String get storyTargetAudience => 'ہدفی سامعین';

  @override
  String get storyGeneral => 'جنرل';

  @override
  String storyChapter(int num) {
    return 'باب $num';
  }

  @override
  String get settingsLibrary => 'لائبریری';

  @override
  String get editorPicksManagement => 'ایڈیٹر کے انتخاب کا انتظام';

  @override
  String get editorPicksAddList => 'فہرست شامل کریں۔';

  @override
  String get editorPicksCreateNew => 'نیا بنائیں';

  @override
  String get editorPicksShowOnHome => 'ہوم پر دکھائیں۔';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'جب یہ فیچر آف ہوتا ہے، تو ہوم پیج پر پکس ظاہر نہیں ہوں گے۔';

  @override
  String get editorPicksNoneYet => 'ابھی تک کوئی ایڈیٹر کا انتخاب نہیں ہے۔';

  @override
  String get editorPicksGetStarted =>
      '\"فہرست شامل کریں\" یا \"نیا تخلیق کریں\" کے ساتھ شروع کریں';

  @override
  String get editorPicksUntitled => 'بلا عنوان';

  @override
  String get editorPicksUnknown => 'نامعلوم';

  @override
  String editorPicksStoryCount(int count) {
    return '$count کہانیاں';
  }

  @override
  String get editorPicksDeactivate => 'غیر فعال کریں۔';

  @override
  String get editorPicksActivate => 'چالو کریں۔';

  @override
  String get editorPicksChangePriority => 'ترجیح تبدیل کریں۔';

  @override
  String get editorPicksEdit => 'ترمیم کریں۔';

  @override
  String get editorPicksDeleteLabel => 'حذف کریں۔';

  @override
  String get editorPicksPriorityHint => 'ترجیح (اعلی = اوپر)';

  @override
  String get editorPicksCancel => 'منسوخ کریں۔';

  @override
  String get editorPicksSave => 'محفوظ کریں۔';

  @override
  String get editorPicksDeleteTitle => 'انتخاب کو حذف کریں۔';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" کو حذف کر دیا جائے گا۔ کیا آپ کو یقین ہے؟';
  }

  @override
  String get editorPicksDeleteButton => 'حذف کریں۔';

  @override
  String get editorPicksImportPublicLists => 'عوامی فہرستیں درآمد کریں۔';

  @override
  String get editorPicksNoPublicLists => 'کوئی عوامی پڑھنے کی فہرست نہیں ملی';

  @override
  String get editorPicksUnnamed => 'نام';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator کہانیاں';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" کو ایڈیٹر کے انتخاب میں شامل کر دیا گیا!';
  }

  @override
  String get editorPicksDefaultCurator => 'کوڈیکس ایڈیٹرز';

  @override
  String get editorPicksNewPickTitle => 'نئے ایڈیٹر کا انتخاب';

  @override
  String get editorPicksTitleLabel => 'عنوان';

  @override
  String get editorPicksTitleHint => 'بارش کے دنوں کے لیے...';

  @override
  String get editorPicksCuratorLabel => 'ایڈیٹر کا نام';

  @override
  String get editorPicksCoverUrlLabel => 'کور یو آر ایل (اختیاری)';

  @override
  String get editorPicksTagsLabel => 'ٹیگز (کوما سے الگ)';

  @override
  String get editorPicksTagsHint => 'رومانٹک، ایڈونچر';

  @override
  String get editorPicksCreateButton => 'تخلیق کریں۔';

  @override
  String get editorPicksCreatedSuccess => 'نیا انتخاب بنایا گیا!';

  @override
  String get editorPicksEditTitle => 'انتخاب میں ترمیم کریں۔';

  @override
  String get editorPicksCoverUrlShort => 'کور یو آر ایل';

  @override
  String get editorPicksTagsShortLabel => 'ٹیگز (کوما)';

  @override
  String get editorPicksUpdateButton => 'اپ ڈیٹ کریں۔';

  @override
  String get editorPicksSectionTitle => 'ایڈیٹر کا انتخاب';

  @override
  String get storyDnaTitle => 'آپ کی کہانی ڈی این اے';

  @override
  String get storyDnaSubtitle => 'آپ کی پڑھنے کی عادت';

  @override
  String get writerStories => 'کہانیاں';

  @override
  String get writerReads => 'پڑھتا ہے۔';

  @override
  String get writerFollowers => 'پیروکار';

  @override
  String get searchInStories => 'کہانیوں میں تلاش کریں...';

  @override
  String get collaboratorsTab => 'تعاون کرنے والے';

  @override
  String get quickActions => 'فوری اقدامات';

  @override
  String get previewAction => 'پیش نظارہ';

  @override
  String get finishAction => 'ختم کرنا';

  @override
  String get continueAction => 'جاری رکھیں';

  @override
  String get mapTab => 'نقشہ';

  @override
  String get relationsTab => 'رشتے';

  @override
  String get detailedAnalysis => 'تفصیلی تجزیہ';

  @override
  String get analyticsSubtitle =>
      'اپنی کہانی کی کارکردگی اور سامعین کو دریافت کریں۔';

  @override
  String get editMetadata => 'میٹا ڈیٹا میں ترمیم کریں۔';

  @override
  String get markAsCompleted => 'مکمل کے بطور نشان زد کریں۔';

  @override
  String get markAsOngoing => 'جاری کے بطور نشان زد کریں۔';

  @override
  String get dangerZone => 'خطرہ زون';

  @override
  String get deleteStoryPermanently => 'کہانی کو مستقل طور پر حذف کریں۔';

  @override
  String get globalRanking => 'عالمی درجہ بندی';

  @override
  String get newAudioChapterTitle => 'نیا آڈیو باب';

  @override
  String get untitledStory => 'بلا عنوان';

  @override
  String get anAuthor => 'ایک مصنف';

  @override
  String get tapToContinue => 'جاری رکھنے کے لیے تھپتھپائیں۔';

  @override
  String get deleteDraft => 'مسودہ حذف کریں۔';

  @override
  String get deleteDraftConfirm =>
      'کیا آپ واقعی اس مسودے کو مستقل طور پر حذف کرنا چاہتے ہیں؟';

  @override
  String get deleteAction => 'حذف کریں۔';

  @override
  String get analysisTab => 'تجزیہ';

  @override
  String get notEnoughChaptersForAnalysis =>
      'تجزیہ کے لیے کافی ابواب نہیں ہیں۔';

  @override
  String get engagementScore => 'منگنی کا سکور';

  @override
  String get readingConsistency => 'پڑھنے کی مستقل مزاجی';

  @override
  String get chapterTransitionRate => 'باب کی منتقلی کی شرح (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'سبسکرپشن کا نظم کریں۔';

  @override
  String get mySubscribers => 'میرے سبسکرائبرز';

  @override
  String get mySubscribersDesc => 'اپنے سبسکرائبرز دیکھیں';

  @override
  String get appearance => 'ظاہری شکل';

  @override
  String get mySubscriptionsTitle => 'میری سبسکرپشنز';

  @override
  String get webVersionBeta => 'ویب ورژن (بیٹا)';

  @override
  String get webServer => 'ویب سرور';

  @override
  String webServerRunning(String url) {
    return 'چل رہا ہے: $url';
  }

  @override
  String get webServerDesc => 'اپنے ڈیسک ٹاپ براؤزر سے اپنی کہانیاں لکھیں۔';

  @override
  String get addressCopied => 'پتہ کلپ بورڈ پر کاپی ہو گیا!';

  @override
  String get webVersionTitle => 'کوڈیکس ویب ورژن';

  @override
  String get betaLabel => 'بیٹا';

  @override
  String get webVersionDesc =>
      'کوڈیکس ویب ورژن فی الحال بیٹا میں ہے اور فعال ترقی کے تحت ہے۔ یہ خصوصیت خصوصی طور پر ایپ استعمال کرنے والے مصنفین کے لیے دستیاب ہے۔';

  @override
  String get whyWebVersion => 'ویب ورژن کیوں؟';

  @override
  String get webFeature1 =>
      'بڑی اسکرین پر آرام سے لکھیں — اپنی کہانیاں زیادہ موثر انداز میں لکھنے کے لیے اپنے ڈیسک ٹاپ کی چوڑی اسکرین اور مکمل کی بورڈ استعمال کریں۔';

  @override
  String get webFeature2 =>
      'فوری مطابقت پذیری — ہر وہ چیز جو آپ اپنے فون یا ویب پر لکھتے ہیں فوری طور پر دوسرے پلیٹ فارم پر ظاہر ہوتی ہے۔';

  @override
  String get webFeature3 =>
      'پیشہ ورانہ تحریری تجربہ - ایک وسیع ایڈیٹر، جدید ٹول بار، اور ڈیسک ٹاپ کے مطابق انٹرفیس کے ساتھ اپنے مصنف کے تجربے کو اگلی سطح پر لے جائیں۔';

  @override
  String get connectionInfo => 'کنکشن کی معلومات';

  @override
  String get connectionDesc =>
      'اوپر کا پتہ اپنے کمپیوٹر کے براؤزر میں کھولیں۔ آپ کا فون اور کمپیوٹر ایک ہی Wi-Fi نیٹ ورک پر ہونا چاہیے۔';

  @override
  String get betaWarning =>
      'بیٹا کے دوران کچھ خصوصیات محدود ہو سکتی ہیں، یا غیر متوقع خرابیاں ہو سکتی ہیں۔ یہ 13 مختلف زبانوں کو سپورٹ کرتا ہے لیکن اس میں ترجمے غائب ہو سکتے ہیں۔ آپ کی رائے ہمارے لیے بہت قیمتی ہے۔';

  @override
  String get okButton => 'ٹھیک ہے';

  @override
  String get themeTitle => 'تھیم';

  @override
  String get themeLight => 'روشنی';

  @override
  String get themeDark => 'اندھیرا';

  @override
  String get themeSystem => 'سسٹم';

  @override
  String get chooseTheme => 'تھیم کا انتخاب کریں۔';

  @override
  String get followDeviceSetting => 'ڈیوائس کی ترتیب پر عمل کریں۔';

  @override
  String get brightTheme => 'روشن تھیم';

  @override
  String get darkThemeDesc => 'ڈارک تھیم';

  @override
  String get wrappedTotalReadTime => 'کل پڑھنے کا وقت';

  @override
  String get wrappedReadHoursDesc => 'گھنٹے کہانیوں میں ڈوب گئے۔';

  @override
  String get wrappedWordMarathon => 'لفظ میراتھن';

  @override
  String get wrappedAuthorSoul => 'مصنف روح';

  @override
  String get wrappedWordsWrittenDesc => 'لکھے ہوئے الفاظ';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'سرفہرست $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'کوڈیکس کے قارئین کے درمیان';

  @override
  String wrappedStreakDays(int days) {
    return '$days دن';
  }

  @override
  String get wrappedStreakDesc => 'لگاتار لکھا — حیرت انگیز!';

  @override
  String get wrappedKeepExploring => 'دریافت کرتے رہیں!';

  @override
  String get challengeYearlyBooksDesc => 'اس سال آپ کتنی کہانیاں پڑھیں گے؟';

  @override
  String get challengeMonthlyGenres => 'صنف ایکسپلورر';

  @override
  String get challengeMonthlyGenresDesc =>
      'اس ماہ مختلف انواع میں کہانیاں پڑھیں';

  @override
  String get challengeNewAuthorsDesc => 'اس سال نئے مصنفین دریافت کریں۔';

  @override
  String get challengeReadingHours => 'میراتھن پڑھنا';

  @override
  String get challengeReadingHoursDesc => 'اس سال آپ کتنے گھنٹے پڑھیں گے؟';

  @override
  String get challengeChaptersRead => 'باب ہنٹر';

  @override
  String get challengeChaptersReadDesc => 'اس سال آپ کتنے باب مکمل کریں گے؟';

  @override
  String get challengeTypeTitle1 => 'سالانہ پڑھنے کا مقصد';

  @override
  String get challengeTypeTitle2 => 'صنف ایکسپلورر';

  @override
  String get challengeTypeTitle3 => 'نئی مصنف کی دریافت';

  @override
  String get challengeTypeTitle4 => 'میراتھن پڑھنا';

  @override
  String get challengeTypeTitle5 => 'باب ہنٹر';

  @override
  String get challengeTypeDesc1 => 'کہانیاں پڑھیں';

  @override
  String get challengeTypeDesc2 => 'مختلف انواع دریافت کریں۔';

  @override
  String get challengeTypeDesc3 => 'نئے مصنفین کو دریافت کریں۔';

  @override
  String get challengeTypeDesc4 => 'گھنٹے پڑھیں';

  @override
  String get challengeTypeDesc5 => 'ابواب ختم کریں';

  @override
  String get bookClubNotStarted => 'ابھی شروع نہیں ہوا۔';

  @override
  String get bookClubDefaultName => 'بک کلب';

  @override
  String get bookClubWeek1 => 'ہفتہ 1';

  @override
  String get challengeDefault => 'چیلنج';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'ٹائپنگ...';

  @override
  String get startChatConversation =>
      'بات چیت شروع کرنے کے لیے پہلا پیغام بھیجیں۔';

  @override
  String get chatBubblePost => 'پوسٹ';

  @override
  String get chatBubblePostNotFound => 'پوسٹ نہیں ملی';

  @override
  String get chatBubbleAnonymous => 'گمنام';

  @override
  String get chatBubbleStory => 'کہانی';

  @override
  String get chatBubbleRead => 'پڑھیں';

  @override
  String get errorLoadingContent => 'مواد لوڈ کرنے میں خرابی۔';

  @override
  String get newLikeTitle => 'نئی پسند!';

  @override
  String chapterWithNumber(int number) {
    return 'باب $number';
  }

  @override
  String get nextChapter => 'اگلا باب';

  @override
  String get prevChapter => 'پچھلا باب';

  @override
  String get shareSelectedText => 'منتخب متن کا اشتراک کریں۔';

  @override
  String get selectTextFirst => 'پہلے متن کو منتخب کریں۔';

  @override
  String get shareAsDiscussionDescription => 'بحث میں بطور پوسٹ شیئر کریں۔';

  @override
  String get shareStoryToFriendDescription => 'کہانی کو بطور پیغام بھیجیں۔';

  @override
  String get selectTextToShare => 'اشتراک کرنے کے لیے متن منتخب کریں۔';

  @override
  String get autoArrange => 'خودکار ترتیب';

  @override
  String get factionPowerInfluence => 'طاقت اور اثر و رسوخ کی اقدار';

  @override
  String get factionPower => 'طاقت';

  @override
  String get factionInfluence => 'اثر انداز ہونا';

  @override
  String get factionLeader => 'دھڑے کا لیڈر';

  @override
  String get factionLeaderRole => 'لیڈر';

  @override
  String get factionNoLeaderSelected => 'کوئی لیڈر منتخب نہیں ہوا۔';

  @override
  String get factionNoLeader => 'کوئی لیڈر نہیں۔';

  @override
  String get factionNoMembers => 'اس دھڑے میں ابھی تک کوئی ممبر نہیں ہے۔';

  @override
  String factionPowerPercent(String value) {
    return 'گروہی طاقت: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'اثر: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'لیڈر: $name';
  }

  @override
  String get factionPowerLabel => 'طاقت';

  @override
  String get factionInfluenceLabel => 'اثر انداز ہونا';

  @override
  String get timelineDateLabel => 'تاریخ / وقت';

  @override
  String get mapLoadError => 'نقشہ لوڈ نہیں کیا جا سکا (CORS / نیٹ ورک)';

  @override
  String get mapCartographyPanel => 'کارٹوگرافی پینل';

  @override
  String get mapAllLocations => 'تمام مقامات';

  @override
  String get mapNoLocationsFound => 'کوئی مقامات نہیں ملے۔';

  @override
  String get mapPinLocationType => 'مقام کی قسم';

  @override
  String get mapPinDefault => 'معیاری نقطہ';

  @override
  String get mapPinCastle => 'قلعہ / گڑھ';

  @override
  String get mapPinCity => 'شہر/ آباد کاری';

  @override
  String get mapPinForest => 'جنگل/علاقہ';

  @override
  String get mapPinDungeon => 'تہھانے / تہھانے';

  @override
  String get mapPinTemple => 'مندر / مقدس علاقہ';

  @override
  String get relationTreeView => 'خاندانی درخت';

  @override
  String get relationNetworkView => 'ریلیشن نیٹ ورک';

  @override
  String generationLevel(int level) {
    return 'جنریشن $level';
  }

  @override
  String get spouse => 'میاں بیوی';

  @override
  String get siblings => 'بہن بھائی';

  @override
  String get descendants => 'اولاد';

  @override
  String get ancestors => 'آباؤ اجداد';

  @override
  String get familyTreeTab => 'خاندانی درخت';

  @override
  String get moreFamilyTrees => 'مزید';

  @override
  String get createFamilyTree => 'فیملی ٹری بنائیں';

  @override
  String get familyTreeName => 'خاندانی نام';

  @override
  String get familyTreeNameHint => 'جیسے کرولی فیملی';

  @override
  String get addFamilyMember => 'ممبر شامل کریں۔';

  @override
  String get editFamilyMember => 'ممبر میں ترمیم کریں۔';

  @override
  String get memberName => 'نام';

  @override
  String get memberNameHint => 'شخص کا نام درج کریں۔';

  @override
  String get relatedTo => 'سے متعلق';

  @override
  String get relationLabelTitle => 'رشتہ';

  @override
  String get relationLabelHint => 'جیسے بیٹا، بیٹی، شریک حیات، پوتا...';

  @override
  String get familyFounder => 'خاندانی بانی';

  @override
  String get noFamilyTreesYet => 'ابھی تک کوئی خاندانی درخت نہیں بنایا گیا ہے۔';

  @override
  String get noMembersYet =>
      'ابھی تک اس درخت میں کوئی ممبر نہیں ہے۔\nبانی کو شامل کرکے شروع کریں۔';

  @override
  String get deleteFamilyTree => 'خاندانی درخت کو حذف کریں۔';

  @override
  String get deleteMember => 'ممبر کو حذف کریں۔';

  @override
  String get familyTreeDeleteConfirm =>
      'کیا آپ واقعی اس خاندانی درخت اور اس کے تمام اراکین کو حذف کرنا چاہتے ہیں؟';

  @override
  String get memberDeleteConfirm =>
      'کیا آپ واقعی اس رکن کو حذف کرنا چاہتے ہیں؟';

  @override
  String get familyTreeCreated => 'خاندانی درخت بنایا۔';

  @override
  String get selectNone => 'کوئی نہیں (جڑ اجداد)';

  @override
  String get founderLabel => 'بانی';

  @override
  String get swipeUpDiscover => 'دریافت کرنے کے لیے اوپر سوائپ کریں۔';

  @override
  String get postSaved => 'پوسٹ محفوظ ہو گئی!';

  @override
  String get postUnsaved => 'پوسٹ کو محفوظ سے ہٹا دیا گیا۔';

  @override
  String dailySwipesRemaining(int count) {
    return 'روزانہ بائیں سوائپس: $count';
  }

  @override
  String get matchEveryone => 'ہر کوئی';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'مشترکہ دلچسپی: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'مشترکہ افسانے کا ذائقہ ✍️';

  @override
  String get authorCompatibility => 'مصنف کی مطابقت ✨';

  @override
  String get itsAMatch => 'یہ ایک میچ ہے! 🎉';

  @override
  String get icebreakerPrompt =>
      'آئس بریکر: ان سے پوچھیں:\n\"لکھتے وقت آپ کو سب سے زیادہ کیا متاثر کرتا ہے؟\" ✍️';

  @override
  String get addBook => 'کتاب شامل کریں۔';

  @override
  String get matchProfilePreviewReason => 'پروفائل کا پیش نظارہ ✨';

  @override
  String get profileDefaultName => 'نام';

  @override
  String get genrePsychology => 'نفسیات';

  @override
  String get genrePersonalGrowth => 'ذاتی ترقی';

  @override
  String get focusModeTitle => 'فوکس موڈ (پومودورو)';

  @override
  String get focusModeTooltip => 'فوکس موڈ (پومودورو)';

  @override
  String get focusModeDescription =>
      'اپنے پڑھنے کا وقت مقرر کریں اور توجہ مرکوز رکھیں۔ وقت ختم ہونے پر آپ 25 XP کمائیں گے!';

  @override
  String get focusModeComplete =>
      'آپ نے فوکس موڈ کامیابی کے ساتھ مکمل کر لیا ہے! آپ نے 25 XP حاصل کیے۔';

  @override
  String get focusModeCongrats => 'مبارک ہو!';

  @override
  String get focusModeClose => 'بند';

  @override
  String get focusModePause => 'توقف';

  @override
  String get focusModeResume => 'دوبارہ شروع کریں۔';

  @override
  String get focusModeStop => 'رک جاؤ';

  @override
  String get focusModeTestLabel => '10 سیکنڈ (ٹیسٹ موڈ)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes منٹ';
  }

  @override
  String get messagesTab => 'پیغامات';

  @override
  String get newDiscussion => 'نئی بحث';

  @override
  String get filters => 'فلٹرز';

  @override
  String get allPosts => 'تمام پوسٹس';

  @override
  String get popularTopics => 'مشہور موضوعات';

  @override
  String get myPosts => 'میری پوسٹس';

  @override
  String get communityFeed => 'کمیونٹی فیڈ';

  @override
  String get searchDiscussionsHint => 'مباحثے تلاش کریں...';

  @override
  String get popupAnnouncements => 'پاپ اپ اعلانات';

  @override
  String get popupAnnouncementsDesc =>
      'ایپ اور ویب لانچ پر صارفین کو دکھائے جانے والے حسب ضرورت اعلان پاپ اپس کا نظم کریں۔';

  @override
  String get newPopupAnnouncement => 'نیا پاپ اپ اعلان';

  @override
  String get editPopupAnnouncement => 'اعلان میں ترمیم کریں۔';

  @override
  String get popupTitle => 'اعلان کا عنوان';

  @override
  String get popupMessage => 'اعلانیہ پیغام';

  @override
  String get popupImageUrl => 'بینر امیج یو آر ایل (اختیاری)';

  @override
  String get popupButtonText => 'بٹن کا متن';

  @override
  String get popupActionUrl => 'ایکشن لنک (URL - اختیاری)';

  @override
  String get popupActiveDays => 'ڈسپلے کا دورانیہ';

  @override
  String get popupPlatform => 'ٹارگٹ پلیٹ فارم';

  @override
  String get popupAllPlatforms => 'تمام پلیٹ فارمز';

  @override
  String get popupOnlyMobile => 'صرف موبائل';

  @override
  String get popupOnlyWeb => 'صرف ویب';

  @override
  String get popupPublishNow => 'ابھی شائع کریں۔';

  @override
  String get popupAutoTranslateAll => 'تمام زبانوں میں ترجمہ کریں۔';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ 13 زبانوں میں کامیابی کے ساتھ خودکار ترجمہ! جائزہ لینے کے لیے ٹیبز کو چیک کریں۔';

  @override
  String get popupPreview => 'پیش نظارہ';

  @override
  String get popupPreviewMode => 'پیش نظارہ موڈ (ایڈمن ٹیسٹ)';

  @override
  String get popupStatistics => 'شماریات';

  @override
  String get popupViews => 'مناظر';

  @override
  String get popupClicks => 'کلکس';

  @override
  String get popupCtr => 'کلک کے ذریعے کی شرح (CTR)';

  @override
  String get popupRemainingDays => 'بقیہ دورانیہ';

  @override
  String get popupUnlimited => 'لامحدود / غیر معینہ';

  @override
  String get popupResetStats => 'اعدادوشمار کو دوبارہ ترتیب دیں۔';

  @override
  String get popupDeleteConfirm =>
      'کیا آپ واقعی اس اعلان کو حذف کرنا چاہتے ہیں؟';

  @override
  String get popupResetStatsConfirm =>
      'کیا آپ واقعی شماریاتی کاؤنٹرز کو دوبارہ ترتیب دینا چاہتے ہیں؟';

  @override
  String get popupNoAnnouncements =>
      'ابھی تک کوئی پاپ اپ اعلانات شامل نہیں کیے گئے۔';

  @override
  String get popupInspectNow => 'ابھی معائنہ کریں۔';

  @override
  String get subscriptionMobileOnlyNotice =>
      'مصنف کو سبسکرائب کرنے اور پریمیم مواد تک رسائی حاصل کرنے کے لیے، براہ کرم کوڈیکس موبائل ایپ استعمال کریں۔';

  @override
  String get subscriptionRequiredNotice =>
      'رکنیت کی درخواست منظور یا فعال نہیں ہے۔';

  @override
  String get directMessages => 'براہ راست پیغامات';

  @override
  String get selectChatToStart =>
      'چیٹنگ شروع کرنے کے لیے فہرست سے ایک بات چیت کا انتخاب کریں۔';

  @override
  String get searchChats => 'چیٹس یا صارفین تلاش کریں...';

  @override
  String get typeYourMessage => 'ایک پیغام ٹائپ کریں...';

  @override
  String get onlineNow => 'آن لائن';

  @override
  String get adminPortal => 'کوڈیکس ایڈمن پورٹل';

  @override
  String get adminPortalSubtitle =>
      'مکمل نظام، مواد، اور صارف کے نظم و نسق کا مرکز';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'کہانی کو حذف کریں۔';

  @override
  String get kullanicilarinCihazDilineGore =>
      'یہ صارفین کی ڈیوائس لینگویج کے مطابق ایموجی پھولوں کی اطلاعات بھیجتا ہے۔';

  @override
  String get profilBasariylaTamamlandi =>
      'پروفائل کامیابی کے ساتھ مکمل ہو گیا!';

  @override
  String get yetkisizErisim => '⛔ غیر مجاز رسائی';

  @override
  String get yeniHikayeBaslat => 'نئی کہانی شروع کریں۔';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'بڑی تصویر جو آپ کے پروفائل کے اوپر ظاہر ہوگی۔ تجویز کردہ: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ صارف کی گنتی کے لیے اطلاع بھیجی گئی!';

  @override
  String get buHikayeYetiskinIcerik => 'یہ کہانی بالغوں کے مواد پر مشتمل ہے۔';

  @override
  String get gider => 'خرچہ';

  @override
  String get dugumKaydedildi => 'نوڈ محفوظ ہے۔';

  @override
  String get str1Bolum => '1 ایپی سوڈ';

  @override
  String get yeniBolumYaz => 'ایک نیا باب لکھیں۔';

  @override
  String get hikayeYayinlansinMi => 'کہانی شائع کریں؟';

  @override
  String get kanalBulunamadi => 'چینل نہیں ملا۔';

  @override
  String get str7Gun1Hafta => '7 دن (1 ہفتہ)';

  @override
  String get hataNexterror => 'خرابی: next.error';

  @override
  String get paraKazanmaSatinAlma => 'پیسہ کمانا، خریداری اور ذمہ داریاں';

  @override
  String get istatistiklerSifirlandi =>
      'اعدادوشمار کو دوبارہ ترتیب دیا گیا ہے۔';

  @override
  String get henuzYorumYoknilkYorumu =>
      'ابھی تک کوئی تبصرہ نہیں ہے۔\\nتبصرہ کرنے والے پہلے بنیں!';

  @override
  String get ellerSerbestAkilliKaydirma => 'ہینڈز فری اسمارٹ اسکرولنگ';

  @override
  String get bolumBasligiYazin => 'ایک سیکشن کا عنوان لکھیں...';

  @override
  String get hikayeyiSil1 => 'کہانی کو حذف کریں۔';

  @override
  String get bosBolumEkle => 'خالی سیکشن شامل کریں۔';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'آپ اپنی کہانی پر تحائف نہیں بھیج سکتے!';

  @override
  String get ortalamaOkumaSuresi => 'پڑھنے کا اوسط وقت';

  @override
  String get kapakFotografiGuncellendi => 'کور فوٹو اپ ڈیٹ!';

  @override
  String get buHikayeIcinHediye =>
      'تحفہ بھیجنے کی خصوصیت اس کہانی کے لیے فعال نہیں ہے۔';

  @override
  String get henuzTartismaBulunmuyor => 'ابھی تک کوئی بات چیت نہیں ہوئی ہے۔';

  @override
  String get girisYapmalisiniz => 'آپ کو لاگ ان کرنا ہوگا۔';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'وزرڈ نے آپ کا ایڈونچر تیار کیا ہے!';

  @override
  String get magazaUrunIdSku => 'اسٹور پروڈکٹ ID (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder => 'تمام صارفین کو اطلاع بھیجیں۔';

  @override
  String get bolumleriYonet => 'سیکشنز کا نظم کریں۔';

  @override
  String get girisYapmanizGerekiyor => 'آپ کو لاگ ان کرنے کی ضرورت ہے۔';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'جیسے ہی آپ نوڈس شامل کرتے ہیں، روڈ میپ خود بخود بن جائے گا۔';

  @override
  String get islemYapiliyor => 'لین دین جاری ہے...';

  @override
  String get ulkeDagilimi => '🌍 ملک کی تقسیم';

  @override
  String get tarihformatdatedata => 'DATE: _formatDate(data[';

  @override
  String get metinKopyalandi => 'متن کاپی ہو گیا۔';

  @override
  String get secenekI1Orn => 'آپشن i + 1 (مثال کے طور پر: بائیں منتقل کریں)';

  @override
  String get profilFotografi => 'پروفائل فوٹو';

  @override
  String get sonGuncellenen => 'آخری تازہ کاری';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'آڈیو فائل کامیابی کے ساتھ اپ لوڈ ہو گئی ہے۔';

  @override
  String get buyut => 'بڑا کرنا';

  @override
  String get hikayeBasariylaSilindi =>
      'کہانی کو کامیابی کے ساتھ حذف کر دیا گیا ہے۔';

  @override
  String get henuzKullaniciDilVerisi =>
      'ابھی تک صارف کی زبان کا کوئی ڈیٹا نہیں ہے۔';

  @override
  String get codexYoneticiKonsolu => 'کوڈیکس ایڈمن کنسول';

  @override
  String get str30Gun1Ay => '30 دن (1 مہینہ)';

  @override
  String get sesEsleme => 'وائس میچنگ';

  @override
  String get pleaseSelectAChannel => 'براہ کرم ایک چینل کی تصویر منتخب کریں۔';

  @override
  String get coinMiktari => 'سکے کی رقم';

  @override
  String get siralamayiGuncelle => 'درجہ بندی کو اپ ڈیٹ کریں۔';

  @override
  String get str2026CodexTumHaklari => '© 2026 کوڈیکس۔ جملہ حقوق محفوظ ہیں۔';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'آپ کا ووٹ کامیابی کے ساتھ رجسٹر ہو گیا ہے! کہانی کی قسمت کا تعین کیا جا رہا ہے۔';

  @override
  String get gelir => 'آمدنی';

  @override
  String get birMesajYazinGondermek =>
      'ایک پیغام ٹائپ کریں... (بھیجنے کے لیے درج کریں، نئی لائن کے لیے Shift+Enter)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'اپنے اکاؤنٹ کی سیکیورٹی اور صارف کی ترجیحات کا نظم کریں۔';

  @override
  String get profilFotografiGuncellendi => 'پروفائل تصویر اپ ڈیٹ ہو گئی!';

  @override
  String get profiliGor => 'پروفائل دیکھیں';

  @override
  String get gelismisOzellikler => 'اعلی درجے کی خصوصیات';

  @override
  String get sekmeBulunamadi => 'ٹیب نہیں ملا';

  @override
  String get appleGirisHatasiE => 'ایپل لاگ ان کی خرابی: ای';

  @override
  String get profiliGoruntule => 'پروفائل دیکھیں';

  @override
  String get detayIcinTikla => 'تفصیلات کے لیے کلک کریں۔';

  @override
  String get yapayZekaOzellikleriniTum =>
      'تمام صارفین کے لیے AI خصوصیات کو آن/آف کریں۔';

  @override
  String get str1BuradanBasla => '1. یہاں شروع کریں۔';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'کیا آپ واقعی اپنے اکاؤنٹ سے لاگ آؤٹ کرنا چاہتے ہیں؟';

  @override
  String get ornekAlintiEkle => '🎲 نمونہ اقتباس شامل کریں۔';

  @override
  String get str3Gun => '3 دن';

  @override
  String get hikayeDallanmaHaritasi => 'اسٹوری برانچنگ کا نقشہ';

  @override
  String get enCokOkunan10 => 'سرفہرست 10 سب سے زیادہ پڑھی جانے والی کہانیاں';

  @override
  String get yazarVeyaKullaniciAra => 'مصنف یا صارف کو تلاش کریں...';

  @override
  String get buyuMaceraOkulVe => 'جادو، ایڈونچر، اسکول اور عمیق کائنات';

  @override
  String get ornCodex32Buyuk => 'مثال کے طور پر: کوڈیکس 3.2 اہم اپ ڈیٹ!';

  @override
  String get yeniBolumOlusturVe => 'نیا پارٹیشن بنائیں اور ماؤنٹ کریں۔';

  @override
  String get otomatikTaslakOlusturur => 'خودکار طور پر ڈرافٹ بناتا ہے۔';

  @override
  String get yorumunuzuYazin => 'اپنا تبصرہ لکھیں...';

  @override
  String get lutfenBirHikayeSecin => 'براہ کرم ایک کہانی کا انتخاب کریں۔';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'ادا شدہ کہانی کے طور پر شائع کریں۔';

  @override
  String get degistir => 'تبدیلی';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ صارف کو زبانوں میں شمار کرنے کے لیے اطلاع بھیجی گئی [منتخب زبان]!';

  @override
  String get oynatilacakDosyaBulunamadi => 'چلانے کے لیے کوئی فائل نہیں ملی';

  @override
  String get yoneticiPaneliniAc => 'ایڈمن پینل کھولیں۔';

  @override
  String get siralama => 'بندوبست';

  @override
  String get henuzMesajinizYok => 'آپ کے پاس ابھی تک کوئی پیغامات نہیں ہیں۔';

  @override
  String get str10801620Onerilir => '1080×1620 تجویز کردہ';

  @override
  String get okumaHizi => 'پڑھنے کی رفتار';

  @override
  String get lutfenEnAzBir =>
      'براہ کرم کم از کم ایک زبان میں عنوان اور اعلان کا متن بھریں۔';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'ریفرل لنک (URL - تمام زبانوں کے لیے عام)';

  @override
  String get str14Gun2Hafta => '14 دن (2 ہفتے)';

  @override
  String get str10Bolum => '10 اقساط';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'ابھی تک کوئی صنفی ڈیٹا نہیں ہے۔';

  @override
  String get platformKurallariKullanimKosullari =>
      'پلیٹ فارم کے قواعد، استعمال کی شرائط اور رازداری کی پالیسیاں۔';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'سرکلر اوتار جو آپ کی کہانیوں اور تبصروں میں ظاہر ہوگا۔';

  @override
  String get sehirDagilimi => '🏙️ شہر کی تقسیم';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'تمام صارفین کو اطلاع بھیجتا ہے۔';

  @override
  String get tumHayaletVerileriSiler =>
      'تمام بھوت ڈیٹا کو حذف کرتا ہے اور کاؤنٹرز کو حقیقی ڈیٹا سے ہم آہنگ کرتا ہے۔';

  @override
  String get altin => 'سونا';

  @override
  String get enCokBegenilen => 'سب سے زیادہ پسند کیا گیا۔';

  @override
  String get magazaUrunId => 'اسٹور پروڈکٹ ID';

  @override
  String get enFazla2Secenek => 'زیادہ سے زیادہ 2 اختیارات';

  @override
  String get kisaBirAltNot =>
      'آپ ایک مختصر فوٹ نوٹ یا سیاق و سباق شامل کر سکتے ہیں۔';

  @override
  String get kapakResmiSec => 'کور امیج کو منتخب کریں۔';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'اعلان کا متن صارفین کو دکھایا جائے گا...';

  @override
  String get buBolumuSilmekIstediginize =>
      'کیا آپ واقعی اس سیکشن کو حذف کرنا چاہتے ہیں؟ اس کارروائی کو کالعدم نہیں کیا جا سکتا۔';

  @override
  String get nasilYapilir => 'کیسے؟';

  @override
  String get dileOzelBildirim => 'زبان کا مخصوص نوٹس';

  @override
  String get fotografYuklenemediE => 'تصویر لوڈ کرنے میں ناکام: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'نیا سیکشن بنایا اور لنک کیا گیا: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'چینل کو ابھی تک کوئی پیغام نہیں بھیجا گیا ہے۔';

  @override
  String get ozelBirArkaPlan =>
      'ایک حسب ضرورت پس منظر کی تصویر اپ لوڈ کریں یا رنگین میلان کو حسب ضرورت بنائیں۔';

  @override
  String get yeniDuyuru => 'نیا اعلان';

  @override
  String get str90Gun3Ay => '90 دن (3 ماہ)';

  @override
  String get duyuruSilindi => 'اعلان حذف کر دیا گیا ہے۔';

  @override
  String get hataSnapshoterror => 'خرابی: snapshot.error';

  @override
  String get yorumGonderilemedi => 'تبصرہ نہیں بھیجا جا سکا۔';

  @override
  String get duyuruyuSil => 'اعلان کو حذف کریں۔';

  @override
  String get buHikayeyeIlkYorumu =>
      'اس کہانی پر تبصرہ کرنے والے پہلے فرد بنیں!';

  @override
  String get ilkBolumuYaz => 'پہلا باب لکھیں۔';

  @override
  String get gelismisDuzenleyici => 'ایڈوانس ایڈیٹر';

  @override
  String get bildirimIcerigi => 'اطلاعی مواد';

  @override
  String get bolumBasligi => 'سیکشن کا عنوان...';

  @override
  String get buHikayeninTelifHaklari => 'اس کہانی کے کاپی رائٹس میرے پاس ہیں۔';

  @override
  String get coinMiktari1 => 'سکوں کی مقدار';

  @override
  String get sesEslemeleriKaydedildi => 'وائس میچز ریکارڈ کیے گئے!';

  @override
  String get str3YazarNotuAciklama => '3. مصنف کا نوٹ / تفصیل (اختیاری)';

  @override
  String get kirpBaslangic => 'ٹرم اسٹارٹ';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'اپنے کاموں سے پیسہ کمائیں، اپنے مصنف کا درجہ بڑھائیں اور تقریبات میں حصہ لیں۔';

  @override
  String get enCokOkunan => 'سب سے زیادہ پڑھا گیا۔';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ کثیر لسانی پاپ اپ اعلان کامیابی کے ساتھ شائع ہوا!';

  @override
  String get sesliOkumaTts => 'بلند آواز سے پڑھیں (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (کرنسی سم)';

  @override
  String get onizleTest => 'پیش نظارہ (ٹیسٹ)';

  @override
  String get ceviriHatasiE => 'ترجمہ کی غلطی: ای';

  @override
  String get hataE => 'خرابی: ای';

  @override
  String get sesDosyasiSecilirkenHata => 'آڈیو فائل کو منتخب کرنے میں خرابی: e';

  @override
  String get konumAlinamadiE => 'مقام حاصل کرنے میں ناکام: e';

  @override
  String get kayitSirasiVerileriniOnarir => 'مرمت ترتیب ڈیٹا کو محفوظ کرتی ہے۔';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ تمام صارفین کو کامیابی کے ساتھ پہنچایا گیا۔';

  @override
  String get anaSayfayaDon => 'ہوم پیج پر واپس جائیں۔';

  @override
  String get yeniSohbetBaslat => 'نئی چیٹ شروع کریں۔';

  @override
  String get satis => 'سیلز';

  @override
  String get vazgec => 'منسوخ کریں۔';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'کوئی ایسا جملہ یا اقتباس لکھیں جو قارئین کی توجہ حاصل کرے۔';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'اشتہار سے پاک تجربہ، خصوصی ایپی سوڈز اور مزید کے لیے اپ گریڈ کریں۔';

  @override
  String get koleksiyonAdi => 'مجموعہ کا نام...';

  @override
  String get yeniYorum => 'نیا تبصرہ';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'آپ کی کہانی قارئین کے لیے مرئی ہو جائے گی۔ کیا آپ جاری رکھنا چاہتے ہیں؟';

  @override
  String get kucult => 'کم';

  @override
  String get sistemOnarildiResult => '✅ نظام کی مرمت: نتیجہ[';

  @override
  String get topluSistemMesaji => 'بلک سسٹم کا پیغام';

  @override
  String get str365Gun1Yil => '365 دن (1 سال)';

  @override
  String get burasiHenuzBaglanmadi => 'یہ جگہ ابھی تک منسلک نہیں ہے!';

  @override
  String get dileOzelTopluBildirim => 'زبان کے لیے مخصوص بلک اطلاع';

  @override
  String get mesajIcerigi => 'پیغام کا مواد';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'وہ اقساط جو آپ ماسٹر وائس اداکاروں سے سن سکتے ہیں۔';

  @override
  String get ayarlarYakindaEklenecek => 'ترتیبات جلد ہی شامل کر دی جائیں گی۔';

  @override
  String get simdiYukselt => 'ابھی اپ گریڈ کریں۔';

  @override
  String get yorumBegenisi => 'کمنٹس لائکس';

  @override
  String get oynatmaHatasiE => 'پلے بیک کی خرابی: ای';

  @override
  String get gorselAfisUrlIstege => 'تصویر / بینر URL (اختیاری - عام)';

  @override
  String get hemenBaslayalim => 'آئیے اب شروع کریں!';

  @override
  String get gecersizGorselUrl => '⚠️ غلط تصویری URL';

  @override
  String get ileri => 'آگے';

  @override
  String get gumus => 'چاندی';

  @override
  String get yazarlar => 'مصنفین';

  @override
  String get siteyeDon => 'سائٹ پر واپس جائیں۔';

  @override
  String get destekYaniti => 'سپورٹ رسپانس';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'دریافت فیڈ میں اقتباسات کا اشتراک کریں۔';

  @override
  String get str1HikayeBaglantisiIstege => '1. کہانی کا لنک (اختیاری)';

  @override
  String get usernameStreakGunSeri => '@username • 🔥 سٹریک ڈے سیریل • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'ماہانہ خود بخود تجدید';

  @override
  String get ornIncele => 'مثال: جائزہ';

  @override
  String get yetiskinIcerik18 => 'بالغوں کا مواد (18+)';

  @override
  String get yorumunuzGonderildi => 'آپ کا تبصرہ بھیج دیا گیا ہے!';

  @override
  String get baskaBirHikayedenIlham => 'ایک اور کہانی سے متاثر';

  @override
  String get baslikVeIcerikBos => 'عنوان اور مواد خالی نہیں ہو سکتا!';

  @override
  String get lutfenOnceBirDilde =>
      'براہ کرم پہلے ایک زبان میں عنوان اور پیغام لکھیں، پھر خودکار ترجمہ کریں۔';

  @override
  String get herkeseGonder => 'سب کو بھیجیں۔';

  @override
  String get kapakFotografi => 'کور فوٹو';

  @override
  String get cikar => 'دلچسپی';

  @override
  String get henuzYasVerisiBulunmuyor => 'ابھی تک عمر کا کوئی ڈیٹا نہیں ہے۔';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'عنوان (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'براہ کرم ایک اقتباس یا ٹیزر کا متن درج کریں۔';

  @override
  String get mesajiniz => 'آپ کا پیغام...';

  @override
  String get hataOlustuE => 'خرابی پیش آگئی: ای';

  @override
  String get bildirimlerGonderiliyor => '🚀 اطلاعات بھیجی جا رہی ہیں...';

  @override
  String get yalnizcaCodex => 'صرف کوڈیکس';

  @override
  String get toplulugunEnCokOkudugu =>
      'وہ کہانیاں جن کے بارے میں کمیونٹی سب سے زیادہ پڑھتی اور بات کرتی ہے۔';

  @override
  String get ortakliktanCikar => 'پارٹنرشپ سے باہر نکلیں۔';

  @override
  String get bolumKaydedildi => 'قسط ریکارڈ کی گئی۔';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'سسٹم ایڈمنسٹریشن، اعتدال، فنانس اور شوکیس ٹولز تک رسائی حاصل کریں۔';

  @override
  String get alintilandi => 'حوالہ دیا گیا۔';

  @override
  String get dahaFazlaGor => 'مزید دیکھیں';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'وزرڈ کے ساتھ شروع کریں (انٹرو + 2 اختتام)';

  @override
  String get str1Gun => '1 دن';

  @override
  String get gorselGonder => 'تصویر بھیجیں۔';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'سبسکرپشن کی کوئی درخواستیں زیر التواء نہیں ہیں۔';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ آڈیو کہانیاں اور حکایات';

  @override
  String get bolumSilindi => 'سیکشن حذف کر دیا گیا۔';

  @override
  String get ornHarikaHaber => 'مثال کے طور پر: بڑی خبر! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'اپنی کہانی کو تفصیل سے بتائیں اور اسے دنیا کے ساتھ شیئر کریں۔';

  @override
  String get hikayeleriniKesfetYazVe =>
      'اپنی کہانیاں دریافت کریں، لکھیں اور شیئر کریں۔';

  @override
  String get hikayeyiGoruntule => 'کہانی دیکھیں';

  @override
  String get bildirimBasligi => 'اطلاع کا عنوان';

  @override
  String get ornYeniBolumYayinlandi =>
      'مثال کے طور پر: نئی قسط جاری ہو گئی ہے، اسے ابھی پڑھیں! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari => 'کمیونٹی کے نئے چمکدار مصنفین';

  @override
  String get silinecek => 'حذف کر دیا جائے گا۔';

  @override
  String get buPaneleErismekIcin =>
      'اس پینل تک رسائی کے لیے آپ کو لاگ ان کرنا ہوگا۔';

  @override
  String get str2AlintiTeaserMetni => '2. اقتباس اور ٹیزر ٹیکسٹ';

  @override
  String get henuzAktifOkurVerisi => 'ابھی تک کوئی فعال ریڈر ڈیٹا نہیں ہے۔';

  @override
  String get tirnakIcineAl => '❝ اسے اقتباسات میں بند کریں۔';

  @override
  String get ornBolum4 => 'مثال: باب 4';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ کثیر لسانی اعلان کو اپ ڈیٹ کر دیا گیا!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ گنتی کے صارف کو اپ ڈیٹ کیا گیا، گمشدہ پروفائل کی مرمت!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'اعلی اسکور والے چھپے ہوئے موتی دریافت ہونے کے منتظر ہیں۔';

  @override
  String get fiyat => 'قیمت (\\)';

  @override
  String get kirpBitisSil => 'ٹرم اینڈ (حذف کریں)';

  @override
  String get kapsamliSistemOnarimi => 'جامع نظام کی مرمت';

  @override
  String get romanVeyaOykuKurgusu => 'ایک ناول یا مختصر کہانی بنائیں';

  @override
  String get str4GorselDegradeTasarimi => '4. بصری اور تدریجی ڈیزائن';

  @override
  String get henuzBolumEklenmemis => 'ابھی تک کوئی باب شامل نہیں کیا گیا ہے۔';

  @override
  String get lutfenBirAlintiVeya1 => 'براہ کرم ایک اقتباس یا بلرب لکھیں۔';

  @override
  String get teaserPaylas => 'ٹیزر شیئر کریں۔';

  @override
  String get monetizationAndResponsibilities =>
      'پیسہ کمانا، خریداری اور ذمہ داریاں';

  @override
  String get voiceMappingsSaved => 'وائس میچز ریکارڈ کیے گئے!';

  @override
  String get storyLinkOptional => '1. کہانی کا لنک (اختیاری)';

  @override
  String get quoteTeaserTextTitle => '2. اقتباس اور ٹیزر ٹیکسٹ';

  @override
  String get writeCatchySentenceOrQuote =>
      'کوئی ایسا جملہ یا اقتباس لکھیں جو قارئین کی توجہ حاصل کرے۔';

  @override
  String get authorNoteOptional => '3. مصنف کا نوٹ / تفصیل (اختیاری)';

  @override
  String get addShortNoteOrContext =>
      'آپ ایک مختصر فوٹ نوٹ یا سیاق و سباق شامل کر سکتے ہیں۔';

  @override
  String get imageAndGradientDesign => '4. بصری اور تدریجی ڈیزائن';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'ایک حسب ضرورت پس منظر کی تصویر اپ لوڈ کریں یا رنگین میلان کو حسب ضرورت بنائیں۔';

  @override
  String get copyrightBelongsToMe => 'اس کہانی کے کاپی رائٹس میرے پاس ہیں۔';

  @override
  String get matureContent18 => 'بالغوں کا مواد (18+)';

  @override
  String get storyContainsMatureContent =>
      'یہ کہانی بالغوں کے مواد پر مشتمل ہے۔';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'خصوصی سیریز جسے آپ صرف Codex پر پڑھ سکتے ہیں۔';

  @override
  String get mostReadAndDiscussedStories =>
      'وہ کہانیاں جن کے بارے میں کمیونٹی سب سے زیادہ پڑھتی اور بات کرتی ہے۔';

  @override
  String get top10ReadStories =>
      'سرفہرست 10 سب سے زیادہ پڑھی جانے والی کہانیاں';

  @override
  String get audioStoriesAndNarrations => '🎙️ آڈیو کہانیاں اور حکایات';

  @override
  String get episodesNarratedByMasters =>
      'وہ اقساط جو آپ ماسٹر وائس اداکاروں سے سن سکتے ہیں۔';

  @override
  String get magicAdventureSchoolUniverses =>
      'جادو، ایڈونچر، اسکول اور عمیق کائنات';

  @override
  String get newShiningAuthorsOfCommunity => 'کمیونٹی کے نئے چمکدار مصنفین';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'اعلی اسکور والے چھپے ہوئے موتی دریافت ہونے کے منتظر ہیں۔';

  @override
  String get manageAccountSecurityPreferences =>
      'اپنے اکاؤنٹ کی سیکیورٹی اور صارف کی ترجیحات کا نظم کریں۔';

  @override
  String get earnFromWorksAndJoinEvents =>
      'اپنے کاموں سے پیسہ کمائیں، اپنے مصنف کا درجہ بڑھائیں اور تقریبات میں حصہ لیں۔';

  @override
  String get platformRulesTermsPrivacy =>
      'پلیٹ فارم کے قواعد، استعمال کی شرائط اور رازداری کی پالیسیاں۔';

  @override
  String get accessAdminToolsAndFinance =>
      'سسٹم ایڈمنسٹریشن، اعتدال، فنانس اور شوکیس ٹولز تک رسائی حاصل کریں۔';

  @override
  String get startNewStory => 'نئی کہانی شروع کریں۔';

  @override
  String get createNovelOrStoryPlot => 'ایک ناول یا مختصر کہانی بنائیں';

  @override
  String get shareQuoteInExploreFeed =>
      'دریافت فیڈ میں اقتباسات کا اشتراک کریں۔';

  @override
  String get supportReply => 'سپورٹ رسپانس';

  @override
  String get invalidImageUrlWarning => '⚠️ غلط تصویری URL';

  @override
  String get incomeHeader => 'آمدنی';

  @override
  String get expenseHeader => 'جاتا ہے۔';

  @override
  String get salesHeader => 'فروخت';

  @override
  String get bulkSystemMessage => 'بلک سسٹم کا پیغام';

  @override
  String get sendsNotificationToAllUsers => 'تمام صارفین کو اطلاع بھیجتا ہے۔';

  @override
  String get languageSpecificBulkNotification => 'زبان کے لیے مخصوص بلک اطلاع';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'یہ صارفین کی ڈیوائس لینگویج کے مطابق ایموجی پھولوں کی اطلاعات بھیجتا ہے۔';

  @override
  String get updateRankings => 'درجہ بندی کو اپ ڈیٹ کریں۔';

  @override
  String get repairsRecordOrderData => 'مرمت ترتیب ڈیٹا کو محفوظ کرتی ہے۔';

  @override
  String get comprehensiveSystemRepair => 'جامع نظام کی مرمت';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'تمام بھوت ڈیٹا کو حذف کرتا ہے اور کاؤنٹرز کو حقیقی ڈیٹا سے ہم آہنگ کرتا ہے۔';

  @override
  String get coverPhotoLabel => 'کور فوٹو';

  @override
  String get coverPhotoDesc =>
      'بڑی تصویر جو آپ کے پروفائل کے اوپر ظاہر ہوگی۔ تجویز کردہ: 1500x500px';

  @override
  String get profilePhotoLabel => 'پروفائل فوٹو';

  @override
  String get profilePhotoDesc =>
      'سرکلر اوتار جو آپ کی کہانیوں اور تبصروں میں ظاہر ہوگا۔';

  @override
  String get silverTier => 'چاندی';

  @override
  String get goldTier => 'سونا';

  @override
  String get payAction => 'ادائیگی کریں۔';

  @override
  String get deleteStoryPermanentlyDesc =>
      'اس کارروائی کو کالعدم نہیں کیا جا سکتا۔ آپ کی کہانی، اس کے ابواب اور کردار مکمل طور پر حذف کر دیے گئے ہیں۔';

  @override
  String get sendAction => 'بھیجیں۔';

  @override
  String get quotedLabel => 'حوالہ دیا گیا۔';

  @override
  String get likesLabel => 'پسند';

  @override
  String get commentLikesLabel => 'کمنٹس لائکس';

  @override
  String get newReplyLabel => 'نیا جواب';

  @override
  String get chaptersHeader => 'سیکشنز';

  @override
  String get appearanceHeader => 'دیکھیں';

  @override
  String get libraryNav => 'لائبریری';

  @override
  String get evetOkumaEkraninda => 'جی ہاں! پڑھنے کی سکرین پر';

  @override
  String get epikDunyalar => 'ایپک ورلڈز';

  @override
  String get kaldiginYerdenDevamEt => 'جہاں آپ نے چھوڑا ہے وہاں جاری رکھیں';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'وقت ایک وہم تھا ہم اس سراب میں کھوئے ہوئے دو جان تھے۔';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'قیمتوں کی ترتیب میں ترمیم کرنے کے لیے، آپ کو پہلے مصنف کے پورٹل سے ادا شدہ اصل کام شائع کرنا ہوگا۔';

  @override
  String get danAlmakGerekebilirVeya =>
      'آپ کو اسے مین اسکرین سے یا صرف حاصل کرنے کی ضرورت پڑسکتی ہے۔';

  @override
  String get sifremiUnuttum => 'میرا پاس ورڈ بھول گئے؟';

  @override
  String get kalbimeDanisirim => 'میں اپنے دل سے مشورہ کرتا ہوں۔';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'اسٹوری ورلڈ ایک خاص سیکشن ہے جو آپ کو کہانی کی کائنات کی تفصیل دینے کی اجازت دیتا ہے۔ اس میں تین ٹیبز ہیں:\\n\\n• کردار: کہانی میں کرداروں کے پروفائلز، خصوصیات اور تعلقات۔\\n• دنیا اور لغت: اصطلاحات، جگہیں اور کہانی کے لیے مخصوص تصورات۔\\n• ٹائم لائن: کہانی میں واقعات کی تاریخ کی ترتیب۔\\n\\nکہانی کی تفصیل کے صفحہ پر۔';

  @override
  String get tartismaCodex => 'بحث - کوڈیکس';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount باب';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'تصنیف کے بیج کی خرابی: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'پرفارمنس میٹرکس';

  @override
  String get hikayeDiliniSecin => 'کہانی کی زبان کا انتخاب کریں۔';

  @override
  String get maceraVeKesif => 'ایڈونچر اور ایکسپلوریشن';

  @override
  String get baglanmadi => 'منسلک نہیں!';

  @override
  String get islemIptalEdildi => 'لین دین منسوخ کر دیا گیا ہے۔';

  @override
  String get googlePlayStoreGuvenli => 'گوگل پلے اسٹور محفوظ ادائیگی';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs رجسٹرڈ صارف';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'اختتامی وقت شروع سے پہلے ہونا چاہیے!';

  @override
  String get kuslar => 'پرندے';

  @override
  String get ispanya => 'سپین';

  @override
  String get ctrOrani => 'CTR کی شرح';

  @override
  String get premium => 'پریمیم\\';

  @override
  String get hizliGecildi => 'یہ تیز تھا۔';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return '$coinCost سکے کے ساتھ غیر مقفل کریں۔';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'شامل کیا گیا: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'پس منظر پیغام ہینڈلر کی خرابی: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'بلک پرچیز ڈسکاؤنٹ (پوری کتاب)';

  @override
  String get aytugCan => 'Aytug Can';

  @override
  String get empatiVeSefkat => 'ہمدردی اور ہمدردی';

  @override
  String get yetersizBakiyeVeyaBir => 'ناکافی فنڈز یا ایک خرابی واقع ہوئی ہے۔';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'اس سیکشن کو صرف اپنے سبسکرائبرز کے لیے بنائیں۔';

  @override
  String get codexCoinPackage => 'کوڈیکس سکے کا پیکیج';

  @override
  String get muzikZatenCaliyor => 'میوزک پہلے ہی چل رہا ہے۔';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 پروفائل چیک ریپر ڈیبگ: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'سیلز رپورٹس';

  @override
  String get subscriptionpricecoins => 'subscriptionPriceCoins';

  @override
  String get goToProfileSettings =>
      'ترکی، انگریزی اور دیگر معاون زبانوں کے درمیان سوئچ کرنے کے لیے پروفائل> سیٹنگز> زبان پر جائیں۔';

  @override
  String get hakkimizda => 'ہمارے بارے میں';

  @override
  String get kategori => 'زمرہ';

  @override
  String get guvendigimInsanlaraSorarim =>
      'میں ان لوگوں سے پوچھتا ہوں جن پر میں بھروسہ کرتا ہوں۔';

  @override
  String get kalpCarpintisi => 'دل کی دھڑکن';

  @override
  String get sistemTemaAyarlari => 'سسٹم اور تھیم کی ترتیبات';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x رفتار';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee سکے';
  }

  @override
  String get butonuylaErisebilirsiniz =>
      'آپ بٹن کے ساتھ اس تک رسائی حاصل کر سکتے ہیں۔';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'اگر آپ کو اپنے ان باکس میں ای میل نظر نہیں آتی ہے، تو براہ کرم اپنا **اسپام** فولڈر چیک کریں۔';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg پہلے';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'جنگ میں آپ کس ہتھیار کا انتخاب کریں گے؟';

  @override
  String get insanSesiniOnPlana => 'انسانی آواز کو سامنے لاتا ہے۔';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'اپنی پہلی کہانی تخلیق کرنے کے لیے';

  @override
  String get aylikAbonelik => 'ماہانہ رکنیت';

  @override
  String get gonderiniYenidenPaylasti =>
      '] نے آپ کی پوسٹ کا دوبارہ اشتراک کیا۔';

  @override
  String get elaraYilmaz => 'ایلارا یلماز';

  @override
  String populerAkisHatasiE(Object e) {
    return 'مقبول سلسلہ کی خرابی: $e';
  }

  @override
  String get istatistiklerPerformans => 'شماریات اور کارکردگی';

  @override
  String get butonunuKullanin => 'بٹن استعمال کریں۔';

  @override
  String get morRuya => 'جامنی خواب';

  @override
  String get ruyalarindaNeGorursun => 'تم اپنے خوابوں میں کیا دیکھتے ہو؟';

  @override
  String get liderBenYonetirim => 'رہنما - میں قیادت کرتا ہوں۔';

  @override
  String get studyoYankisi => 'اسٹوڈیو ایکو';

  @override
  String get yazarinMelekYatirimcisiOl => 'مصنف کا فرشتہ سرمایہ کار بنیں۔';

  @override
  String get str45CodexCoinsCredited =>
      '45 کوڈیکس سکے ہر ماہ خود بخود آپ کے اکاؤنٹ میں جمع ہو جاتے ہیں۔';

  @override
  String get ustCubuktakiZilIkonundan =>
      'آپ اوپر والے بار میں گھنٹی کے آئیکن سے اپنی اطلاعات تک رسائی حاصل کر سکتے ہیں۔ آپ کو واقعات کی اطلاعات موصول ہوں گی جیسے کہ نئے پیروکار، ایپی سوڈ لائکس، تبصرے اور میچ۔';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'فارمیٹس میں سے کسی ایک کو منتخب کرکے اپنے ابواب لکھنا شروع کریں۔ آپ اپنے ٹیکسٹ کو ایڈوانس رچ ٹیکسٹ ایڈیٹر کے ساتھ فارمیٹ کر سکتے ہیں۔';

  @override
  String get baskalariniKorumayaCalisirim =>
      'میں دوسروں کی حفاظت کرنے کی کوشش کرتا ہوں۔';

  @override
  String get hikayeninBuKisminiHenuz =>
      'آپ نے ابھی تک کہانی کا یہ حصہ نہیں لکھا...';

  @override
  String get digerBelirtilmemis => 'دیگر / غیر متعینہ';

  @override
  String get hikayeTamamlandiMi => 'کیا کہانی مکمل ہے؟';

  @override
  String errorFetchingProfileE(Object e) {
    return 'پروفائل لانے میں خرابی: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'آپ پروفائل > ترتیبات > اکاؤنٹ مینجمنٹ سے اپنا اکاؤنٹ مستقل طور پر حذف کر سکتے ہیں۔ حذف کرنے کے لیے پاس ورڈ کی تصدیق درکار ہے۔ یہ عمل ناقابل واپسی ہے اور آپ کی تمام کہانیاں، تبصرے اور ڈیٹا مستقل طور پر حذف کر دیا جائے گا۔';

  @override
  String get abonelikBasarili => 'سبسکرپشن کامیاب!';

  @override
  String get esi => 'بیوی';

  @override
  String get sirlar => 'راز';

  @override
  String get enKaliteliGorunumIcin =>
      'بہترین معیار کے نظارے کے لیے، ہم تجویز کرتے ہیں کہ 1:1 تناسب (مربع) اور کم از کم 1080x1080px سائز والی تصویر منتخب کریں۔';

  @override
  String get rusca => '🇷🇺 روسی (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'مختصر تفصیل (خلاصہ/بلرب)';

  @override
  String get kalkisaSonOnSaniye =>
      'ٹیک آف میں دس سیکنڈ۔ میں نے پیچھے مڑ کر نہیں دیکھا جب تک کہ دنیا نیچے ایک چھوٹا سا نیلا نقطہ نہ بن جائے۔ ہم زندہ آخری لوگ تھے۔';

  @override
  String get ogle => 'دوپہر';

  @override
  String get eserUcretlendirmesi => 'کام کی قیمتوں کا تعین';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.بقیہ دن دن';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'کہیں سے منسلک نہیں (منتخب کرنے کے لیے تھپتھپائیں)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'کہانی کے فرشتہ سرمایہ کار (باس وال)';

  @override
  String get yonetimPaneli => 'ایڈمنسٹریشن پینل';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'تصدیقی ای میل دوبارہ بھیج دیا گیا ہے۔ براہ کرم اپنا ان باکس چیک کریں۔';

  @override
  String get yeniProfilCercevenAktif => 'آپ کا نیا پروفائل فریم فعال ہے!';

  @override
  String get karanlikOrmanaDogruKossun => 'اسے اندھیرے جنگل کی طرف بھاگنے دو';

  @override
  String get yasSiniri => 'عمر کی حد';

  @override
  String get kategori1 => 'زمرہ *';

  @override
  String get seftali => '🍑 آڑو';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'کامیاب';

  @override
  String get ispanyolcaEs => 'ہسپانوی (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'تمام اشتہارات کو ہٹا دیا جاتا ہے، پڑھنے کا بلاتعطل تجربہ۔';

  @override
  String get ortalamaOkunmaHikaye => 'اوسط پڑھنا / کہانیاں';

  @override
  String get derinSulardaGecenBir => 'گہرے پانیوں میں بقا کی جدوجہد۔';

  @override
  String get cevrimici => ') • آن لائن';

  @override
  String get gecmistenSil => 'تاریخ سے حذف کریں۔';

  @override
  String get sosyalMedyaBaglantilar => 'سوشل میڈیا اور لنکس';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle لائیو ہے! ابھی پڑھنا شروع کریں۔';
  }

  @override
  String get userProfileSynced => '👤 صارف کا پروفائل مطابقت پذیر ہے۔';

  @override
  String get kapakResmi => 'کور امیج';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - پروفائل - کوڈیکس';
  }

  @override
  String get yazili => 'لکھا ہوا';

  @override
  String get tartismaKonusu => 'بحث کا موضوع';

  @override
  String get googlePlayUzerinden => 'گوگل پلے کے ذریعے';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return '$widget.storyTitle سے سنیں - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount بلک ڈسکاؤنٹ';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'پیراگراف۔$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'کہانی کا عنوان';

  @override
  String get hizSpeed => 'رفتار';

  @override
  String get yeniMesajYaz => 'نیا پیغام لکھیں۔';

  @override
  String get yildizTozuGunlukleri => 'سٹارڈسٹ کرانیکلز';

  @override
  String get affederimHerkesHataYapar =>
      'میں معافی چاہتا ہوں، ہر کوئی غلطیاں کرتا ہے۔';

  @override
  String get topluBildirimGonder => 'بڑے پیمانے پر اطلاع بھیجیں۔';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'پروفائل_تصویر_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'پراسرار جزیرہ: پہلا قدم';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'اطلاع کی اجازت مل گئی!';

  @override
  String get magarayaSaklan => 'غار میں چھپ جاؤ';

  @override
  String get arabic1 => 'عربی';

  @override
  String get kitapOkurArastirmaYaparim =>
      'میں کتابیں پڑھتا ہوں اور تحقیق کرتا ہوں۔';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice سکے / باب';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(views) ملاحظات';
  }

  @override
  String get earnedcoins => 'کمائے گئے سکے';

  @override
  String get birHikayeninDetaySayfasinda => 'کہانی کے تفصیلی صفحہ پر';

  @override
  String get arkadaslarimlaVakitGeciririm =>
      'میں اپنے دوستوں کے ساتھ وقت گزارتا ہوں۔';

  @override
  String get geriBildirimlerIletisim => 'رائے اور رابطہ';

  @override
  String get aylikAbonelikUcretiCodex => 'ماہانہ سبسکرپشن فیس (کوڈیکس کوائن):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'بلک نوٹیفکیشن کو حذف کرنے میں خرابی (کچھ کو پہلے ہی حذف کر دیا گیا ہو سکتا ہے): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'آپ بٹن پر کلک کرکے ایک نئی کہانی بنا سکتے ہیں۔ اپنی کہانی میں عنوان، کور امیج، زمرہ، ٹیگز اور کردار کی معلومات شامل کریں۔ پھر';

  @override
  String get satinAlmalarGeriYukleniyor => 'خریداریوں کو بحال کیا جا رہا ہے...';

  @override
  String get bolumlerHalinde => 'حصوں میں';

  @override
  String get okumaEkranininAltKismindaki =>
      'آپ ریڈنگ اسکرین کے نیچے کمنٹ آئیکن پر کلک کر کے ایپی سوڈ پر تبصرہ کر سکتے ہیں۔ آپ متن میں ایک پیراگراف بھی منتخب کر سکتے ہیں اور براہ راست اس سیکشن پر ایک ان لائن تبصرہ چھوڑ سکتے ہیں۔';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ صارف پروفائل کی مطابقت پذیری میں خرابی: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'خاموش مطابقت پذیری کے اعدادوشمار کی خرابی: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'ہفتہ وار لیڈر بورڈ';

  @override
  String get toplamBegeni => 'کل لائکس';

  @override
  String get okuyucuSeviyeGruplariRpg => 'ریڈر لیول گروپس (RPG)';

  @override
  String get ingilizceEn => 'انگریزی (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'ایک ایسی ایجاد کے ساتھ جس نے دنیا کو بدل دیا۔';

  @override
  String get mutluDonus => 'واپسی مبارک ہو۔';

  @override
  String get terkSayisi => 'چھوڑنے والوں کی تعداد';

  @override
  String get karanlikSular => 'ڈارک واٹرس';

  @override
  String get studyoMikseri => 'اسٹوڈیو مکسر';

  @override
  String get golgeSehir => 'شیڈو سٹی';

  @override
  String get hikayeBasariylaYayinlandi => 'کہانی کامیابی کے ساتھ شائع ہوئی!';

  @override
  String get zirveOdakClimax => 'سمٹ فوکس (کلائمیکس)';

  @override
  String get okumayaHazirMisin => 'کیا آپ پڑھنے کے لیے تیار ہیں؟';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'شریک مصنفین کو شامل کریں جن کے ساتھ آپ اپنی کہانی لکھ یا ترمیم کر سکتے ہیں۔';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'صارف نام کی تبدیلیاں محدود ہیں۔ $days کے بعد آپ ایک نیا نام منتخب کر سکتے ہیں۔';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'میں بن گیا]! آپ کون سے کردار ہیں؟ # کوڈیکس';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'جب میں کائنات کے آخری کنارے پر کھڑا ہوا تو پیچھے مڑ کر دیکھنے کے لیے کچھ نہیں بچا تھا۔';

  @override
  String get kitaplar => 'کتابیں';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 صارف کا پروفائل محفوظ کیا گیا: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin ایک درون ایپ ورچوئل کرنسی ہے۔ آپ درج ذیل طریقوں سے کما سکتے ہیں:\\n\\n• روزانہ لاگ ان\\n• کہانیاں پڑھنا\\n• تبصرہ کرنا\\n• کامیابی کے بیجز حاصل کرنا\\n• لیڈر بورڈ پر اعلی درجہ بندی\\n\\nکوائن اسٹور بھی\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'آپ آئیکن پر کلک کر کے مصنف کو سکے کا ٹپ بھیج سکتے ہیں۔ مصنف کی حمایت کرنے کا یہ ایک بہترین طریقہ ہے۔';

  @override
  String get tumVerileriToplarim => 'میں تمام ڈیٹا اکٹھا کرتا ہوں۔';

  @override
  String get matchBenzerOkumaZevklerine =>
      'میچ ایک سماجی خصوصیت ہے جو آپ کو پڑھنے کے یکساں ذوق رکھنے والے دوسرے قارئین کے ساتھ میچ کرنے دیتی ہے۔ آپ ٹنڈر نما سوائپ انٹرفیس کے ساتھ دوسرے صارفین کو پسند یا پاس کر سکتے ہیں۔ اگر کوئی باہمی پسند ہے، تو آپ کا مقابلہ کیا جائے گا اور آپ براہ راست چیٹ شروع کر سکتے ہیں۔ آپ فلٹر کی ترتیبات کے ساتھ اپنی ترجیحی صنف اور زبان کے معیار کی وضاحت کر سکتے ہیں۔';

  @override
  String get populer => 'پاپولر';

  @override
  String get dunya => 'دنیا';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'آپ نے ابھی تک قاری کا فیصلہ شامل نہیں کیا ہے۔\\nآپ زیادہ سے زیادہ 2 مختلف طریقے شامل کر سکتے ہیں۔';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'آڈیو پلیئر نہیں بنایا جا سکا: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'سبسکرپشن کا نظم Google Play کے ذریعے کیا جاتا ہے۔ یہ خود بخود تجدید ہو جائے گا جب تک کہ میعاد ختم ہونے کی تاریخ سے کم از کم 24 گھنٹے پہلے منسوخ نہ ہو جائے۔';

  @override
  String get buyu => 'جادو';

  @override
  String get yuksekOnemliBildirimler => 'اعلیٰ اہم اطلاعات';

  @override
  String get isimsiz => 'بلا عنوان';

  @override
  String get belcika => 'بیلجیم';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'قیمتوں کا تعین کامیابی کے ساتھ اپ ڈیٹ ہو گیا! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink ایک ای میل gesendet. Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) und کلک کریں Sie auf den Link۔';

  @override
  String get degradeRengiSecin => 'گریڈینٹ رنگ کا انتخاب کریں۔';

  @override
  String get yazardanOzel => '📖 مصنف کی طرف سے خصوصی';

  @override
  String get ozelLinkUrlHttps => 'حسب ضرورت لنک URL (https://...)';

  @override
  String get etiketler => 'TAGS';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ سسٹم کی مرمت: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'میں فوری کارروائی کروں گا۔';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'کہانی کی تلاش میں خرابی: $e';
  }

  @override
  String get bildirim => 'اطلاع';

  @override
  String get hayattaEnOnemliDegerin => 'زندگی میں آپ کی سب سے اہم قیمت کیا ہے؟';

  @override
  String get buBolumSadeceYazarin =>
      'یہ سیکشن صرف مصنف کے سبسکرائبرز کے لیے مخصوص ہے۔ اسے پڑھنے کے لیے آپ کو مصنف کو سبسکرائب کرنا ہوگا۔';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] نے تبصرہ کا جواب دیا: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'مصنف کو سکے کی ٹپ بھیجنے کے لیے ریڈنگ اسکرین میں آئیکن۔ یہ\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'ابھی تک ای میل کی تصدیق نہیں ہوئی ہے۔ براہ کرم اپنے ان باکس میں لنک پر کلک کریں۔';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'جن صارفین کو آپ نے مسدود کیا ہے ان کی فہرست بنائیں اور ان کا نظم کریں۔';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'میں اس سے نظریں نہیں ہٹا سکتا تھا۔ بارش میں بس ہم دونوں ہی تھے اور ایسا لگتا تھا جیسے وقت تھم گیا ہو۔';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'پوڈ کاسٹ اسٹوڈیو ایک پیشہ ور ٹول ہے جو آپ کو آڈیو کے ساتھ اپنی کہانی ریکارڈ کرنے کی اجازت دیتا ہے۔ آپ آڈیو ریکارڈ کر سکتے ہیں، اسے روک سکتے ہیں، مارکر شامل کر سکتے ہیں، رفتار کو ایڈجسٹ کر سکتے ہیں اور اپنی ریکارڈنگ میں ترمیم کر سکتے ہیں۔ ریکارڈ شدہ آوازیں آپ کی کہانی کے کچھ حصوں میں صوتی بیان کے طور پر شامل کی جا سکتی ہیں۔';

  @override
  String get sifirlamaMailiGonderilemedi => 'ری سیٹ ای میل بھیجنے میں ناکام:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'خرابی: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'ہو گیا!';

  @override
  String get instagramKullaniciAdi => 'انسٹاگرام صارف نام';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar ای میل بھی verificação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'پس منظر میں پیغام موصول ہوا: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'چیٹ بنانے میں خرابی: صارف کا کوئی ڈیٹا نہیں ملا';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- تاریخ پیدائش=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'بس آڈیو پلگ ان نہیں ملا: $e';
  }

  @override
  String get profildekiKanalAdi => 'پروفائل میں چینل کا نام';

  @override
  String get yonet => 'انتظام کریں۔';

  @override
  String get yazarAdiVeyaKullanici => 'مصنف کا نام یا صارف نام درج کریں۔';

  @override
  String get hikayeAyarlariMetaVerileri => 'کہانی کی ترتیبات اور میٹا ڈیٹا';

  @override
  String get toplulukGundemi => 'کمیونٹی ایجنڈا';

  @override
  String get userProfileSynced1 => '✅ صارف کا پروفائل مطابقت پذیر ہے۔';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'دلیل تلاش کی خرابی: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'اگر آپ کی کہانی مکمل ہے تو اس آپشن کو آن کریں۔';

  @override
  String countKullanici(int count, String pct) {
    return '$count صارفین (%$count)';
  }

  @override
  String get caylak => 'دوکھیباز';

  @override
  String get baslangicSecildiIlerletip => 'منتخب کرنا شروع کریں۔ پیشگی';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'ایک بار جب آپ تصدیق کریں گے، آپ کے بٹوے سے مخصوص رقم کاٹ لی جائے گی۔ آپ کی حمایت براہ راست مصنف تک پہنچتی ہے!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'میوزک سروس دستیاب نہیں ہے - چھوڑ دیا گیا۔';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'ان پٹ فائل نہیں ملی: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'آپ کے پاس پہلے سے ہی ایک چینل ہے۔ آپ صرف ایک چینل بنا سکتے ہیں۔';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ سب سے زیادہ متحرک صارفین اور پڑھنے کا وقت';

  @override
  String get toplamBolum => 'کل سیکشن';

  @override
  String get emailAdresineBirDogrulama =>
      'ہم نے ای میل پر ایک تصدیقی لنک بھیج دیا ہے۔ براہ کرم اپنا ان باکس (اور سپیم) چیک کریں اور لنک پر کلک کریں۔';

  @override
  String get isiHaritasi => 'ہیٹ میپ';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'انٹرایکٹو کہانیوں میں، قارئین اپنے انتخاب کے ساتھ کہانی کا رخ طے کرتے ہیں۔';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'مصنفین اپنے مقفل حصوں سے سکے کی کچھ آمدنی کو حقیقی رقم میں تبدیل کر سکتے ہیں۔ آپ اپنے بٹوے کی اسکرین پر اپنی مجموعی آمدنی، ٹیکس کی کٹوتیاں اور خالص آمدنی دیکھ سکتے ہیں۔ جب آپ کم از کم رقم تک پہنچ جائیں تو آپ واپسی کی درخواست بنا سکتے ہیں۔';

  @override
  String get favoriRepligimOldu => 'یہ میری پسندیدہ لائن بن گئی۔';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'اعلان کا متن ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice سکے';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'ہزاروں اصل کہانیاں پڑھیں، اپنی دنیا لکھیں، اور قارئین کی ایک بڑی جماعت کے ساتھ بات چیت کریں۔';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.in منٹ پہلے';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'خرابی صارف پروفائل: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'جب آپ کو کسی خطرے کا سامنا ہوتا ہے تو آپ کا پہلا ردعمل کیا ہوتا ہے؟';

  @override
  String get maincharacters => 'اہم کردار';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ شہر اور ملک کی تقسیم';

  @override
  String get deniseFrancais => 'ڈینس (فرانسیسی)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'تمام انتظامی ٹولز تک رسائی حاصل کریں بشمول اعدادوشمار، سیلز، واپسی کی درخواستیں، مصنف کی تصدیق، اسٹور فرنٹ اور سسٹم کی ترتیبات۔';

  @override
  String get kelimelerDiplomasiEnIyi => 'الفاظ - سفارت کاری بہترین ہتھیار ہے۔';

  @override
  String get barisGetirenBirLider => 'ایک لیڈر کے طور پر جو امن لاتا ہے۔';

  @override
  String get abonelikBasvurulari => 'سبسکرپشن ایپلی کیشنز';

  @override
  String get icerikBos => 'مواد خالی ہے...';

  @override
  String get silver => 'سلور';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'صارف_پروفائل_$userId';
  }

  @override
  String get finansalGelirPipeline => 'مالی آمدنی کی پائپ لائن';

  @override
  String get emojiEkleHizliDokun => 'ایموجی شامل کریں (کوئیک ٹیپ):';

  @override
  String get ortalamaBegeniHikaye => 'اوسط پسندیدگیاں / کہانیاں';

  @override
  String get murdum => '🌙 بیر';

  @override
  String get epostamiDogruladim => 'میں نے اپنے ای میل کی تصدیق کی۔';

  @override
  String get buEserUcretsizdirGelir =>
      'یہ کام مفت ہے۔ آمدنی کے اعدادوشمار دیکھنے کے لیے، آپ کو سیٹنگ پینل سے پروڈکٹ پریمیم/ ادا کرنا ہوگا۔';

  @override
  String unlockAllChaptersFor(Object price) {
    return '$price سکوں کے تمام ابواب کو غیر مقفل کریں؟ (20% رعایت!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'CompleteProfileScreen میں صارف کاؤنٹر لانے میں ناکام: $e';
  }

  @override
  String get inceleniyor => 'زیر جائزہ';

  @override
  String get premiumUyeliginizAktif => 'آپ کی پریمیم رکنیت فعال ہے!';

  @override
  String get enPopuler => 'سب سے زیادہ مقبول';

  @override
  String get ispremium => 'پریمیم ہے۔';

  @override
  String get bizeUlasin => 'ہم سے رابطہ کریں۔';

  @override
  String get sesiTakipEt => 'آواز کی پیروی کریں';

  @override
  String get startingCharacterSession => '🤖 کریکٹر سیشن کا آغاز...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'پروفائل لوڈ کرنے میں خرابی: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'آپ درون ایپ میسجنگ کے ذریعے دوسرے صارفین کے ساتھ ون آن ون چیٹ کر سکتے ہیں۔ آپ کمیونٹی چینلز میں شامل ہو کر گروپ چیٹس میں بھی حصہ لے سکتے ہیں۔ چینلز کو مخصوص عنوانات کے گرد منظم کیا جاتا ہے۔';

  @override
  String get yeniKesifler => '✨ نئی دریافتیں۔';

  @override
  String get okumaAlaniGenisligi => 'پڑھنے کے علاقے کی چوڑائی';

  @override
  String kesfetHatasiE(Object e) {
    return 'خرابی دریافت کریں: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'لیڈر بورڈ مختلف میٹرکس کے مطابق مصنفین کی درجہ بندی کرتا ہے:\\n\\n• الفاظ کی گنتی\\n• کاموں کی تعداد\\n• پڑھنے کی تعداد\\n• ابواب کی تعداد\\n• جائزہ اسکور\\n• تبصروں کی تعداد\\n• پیروکاروں کی تعداد\\n\\nآپ مختلف میٹرکس کو منتخب کر کے فلٹر کر سکتے ہیں۔ سب سے اوپر 3 صارفین کو خاص طور پر پوڈیم پر نمایاں کیا گیا ہے۔';

  @override
  String get bolumBasinaUcret => 'قیمت فی قسط';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.in دن پہلے';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Codex Coin کے ساتھ سپورٹر بنیں۔';
  }

  @override
  String get codexTarziYorumlar => 'کوڈیکس انداز کے تبصرے';

  @override
  String get uyariDallananHikayelerYazmak =>
      'انتباہ: برانچنگ کہانیاں لکھنے میں سنجیدہ توجہ اور منصوبہ بندی کی ضرورت ہوتی ہے۔ یہ ایک بہت مشکل نوع ہے۔ صرف تجربہ کار مصنفین کے لیے تجویز کردہ۔';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'آپ ریڈنگ اسکرین پر ٹول بار میں اسپیکر کے آئیکن پر کلک کر کے ریڈنگ لاؤڈ موڈ کو آن کر سکتے ہیں۔ ایپ آپ کو سیکشن کو اونچی آواز میں پڑھتی ہے۔ آپ پڑھنے کی رفتار اور حجم کو ایڈجسٹ کر سکتے ہیں۔ آپ کی پیشرفت خود بخود محفوظ ہوجاتی ہے۔';

  @override
  String get kategoriOlustur => 'زمرہ بنائیں';

  @override
  String get premiumexpirydate => 'پریمیم ختم ہونے کی تاریخ';

  @override
  String get premiumSubscriptionProductNot => 'پریمیم سبسکرپشن پروڈکٹ نہیں ملا';

  @override
  String get buOzellikSuAn =>
      'اس فیچر کو فی الحال ایڈمنسٹریٹر نے غیر فعال کر دیا ہے۔';

  @override
  String get premiumBenefits => 'پریمیم فوائد';

  @override
  String get katiliSimdiAnladim => 'میں اب قاتل کو سمجھتا ہوں۔';

  @override
  String get gemiSeniFarkEtti =>
      'جہاز نے آپ کو دیکھا! آپ اپنے خاندان اور گھر کے ساتھ بحفاظت مل گئے۔';

  @override
  String get onceki => 'پچھلا';

  @override
  String get satirAraligi => 'لائن اسپیسنگ';

  @override
  String get str0Bolum => ']?? 0 سیکشن';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'آپ بٹن پر کلک کر کے اپنا صارف نام، سوانح عمری، پروفائل اور کور فوٹو اپ ڈیٹ کر سکتے ہیں۔';

  @override
  String baslatmaHatasiE(Object e) {
    return 'شروعاتی غلطی: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'خریداریوں کو بحال نہیں کیا جا سکا: $e';
  }

  @override
  String get guncellendi => 'تازہ کاری';

  @override
  String get ozetBlurb => 'خلاصہ / BLURB';

  @override
  String get henuzAktifVeyaKayitli =>
      'ابھی تک کوئی فعال یا رجسٹرڈ اعلانات نہیں ہیں۔';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI آپ کو کہانی کے کرداروں کے ساتھ AI سے چلنے والی چیٹ کرنے کی اجازت دیتا ہے۔ AI ماڈل براہ راست آپ کے آلے پر کام کرتا ہے (Codex AI 2B)، انٹرنیٹ کی ضرورت نہیں ہے اور آپ کا ڈیٹا آپ کے آلے کو نہیں چھوڑتا ہے۔ آپ کہانی کی تفصیل والے صفحے سے کریکٹر چیٹ تک رسائی حاصل کر سکتے ہیں۔';

  @override
  String get gencKizEdebiyati => 'نوجوان لڑکیوں کا ادب';

  @override
  String get coinbalance => 'سکے کا توازن';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'آڈیو سیکشن: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'سبھی دیکھیں >';

  @override
  String get bilgiler => 'معلومات';

  @override
  String get aksam => 'شام';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'پاس ورڈ دوبارہ ترتیب دینے کا لنک حاصل کرنے کے لیے اپنا ای میل ایڈریس درج کریں۔';

  @override
  String bolumlerChapterslength(int count) {
    return 'ابواب ($count.length)';
  }

  @override
  String get bilinmiyor => 'نامعلوم';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'اپنے قارئین کی تعداد، تعاملات، اور اپنی کہانی کے گروتھ چارٹ کا جائزہ لیں۔';

  @override
  String get kaydirarakHikayeKesfet => 'سوائپ کرکے کہانیاں دریافت کریں۔';

  @override
  String get dil => 'زبان *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'آڈیو سیٹ اپ کی خرابی: $e';
  }

  @override
  String get estetikOkumaTemalari => 'جمالیاتی پڑھنے کے تھیمز';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] نے اپنی پوسٹ پر تبصرہ کیا: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun => 'ادب اور تخیل کی ڈیجیٹل دنیا';

  @override
  String get vitrinIcerik => 'شوکیس اور مواد';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'آڈیو قسط: $chapterTitle ؟؟';
  }

  @override
  String get yonetimMenusu => 'مینیجمنٹ مینو';

  @override
  String get ozelKoleksiyonlar => 'خصوصی مجموعے۔';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'ایک ٹیگ ٹائپ کریں اور درج کریں۔';

  @override
  String badgeResetHatasiE(Object e) {
    return 'بیج دوبارہ ترتیب دینے میں خرابی: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - نیا باب!';
  }

  @override
  String get characterThoughts => 'کردار کے خیالات';

  @override
  String get userprofilepic => 'صارف پروفائل تصویر';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. باب';
  }

  @override
  String hataOlustu(String error) {
    return 'ایک خرابی پیش آگئی: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName مباحثہ - کوڈیکس';
  }

  @override
  String get fiyatUsd => 'قیمت (\$ USD)';

  @override
  String get gunBatimi => 'غروب آفتاب';

  @override
  String get netKazanc => 'خالص آمدنی';

  @override
  String get onceAnalizEderim => 'میں پہلے تجزیہ کرتا ہوں۔';

  @override
  String get kapiCalma => 'دروازہ کھٹکھٹانا';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'جب تمام دروازے بند ہو گئے تو کھڑکیوں سے ستارے چمکنے لگے۔';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'عمر 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'اپنے بیلنس کو ٹریک کریں اور اپنی ادائیگی کی درخواستوں کا نظم کریں۔';

  @override
  String get kapagiDegistir => 'کور کو تبدیل کریں۔';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'ایپل لاگ ان کی خرابی: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'مکمل پروفائل محفوظ کرنے میں خرابی: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [تشخیصی] پروفائل چیک ریپر -> ریٹرننگ آتھ اسکرین';

  @override
  String get abonelereOzelAvantajlar => 'سبسکرائبرز کے لیے خصوصی فوائد:';

  @override
  String get cinsiyetDagilimi => 'GENDER ڈسٹری بیوشن';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 خصوصی باس بیج جو تبصروں اور پروفائل میں چمکتا ہے۔';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'پلیئر ڈسپوز غلطی: $e';
  }

  @override
  String get youCanCreateReading =>
      'آپ اپنے پروفائل یا ایکسپلور سیکشن سے پڑھنے کی فہرستیں بنا سکتے ہیں۔ دوسرے صارفین کے ساتھ اشتراک کرنے کے لیے تھیم والے مجموعے بنائیں (جیسے،';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'ایڈیٹر لوڈ کرنے میں خرابی: $e';
  }

  @override
  String get yazarStudyosu => 'رائٹر اسٹوڈیو';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'جانیں کہ آپ کے ڈیٹا پر کارروائی کیسے کی جاتی ہے۔';

  @override
  String get yoneticiPaneliCodex => 'ایڈمن پینل - کوڈیکس';

  @override
  String get aliciBulunamadi => 'خریدار نہیں ملا';

  @override
  String get buHikayeyiVeDiger =>
      'اس کہانی اور دیگر ابواب کو پڑھنے کے لیے، براہ کرم اپنے کوڈیکس اکاؤنٹ میں لاگ ان کریں۔';

  @override
  String get hikayeSayfasindaki => '👑 کہانی کے صفحے پر';

  @override
  String get epostaniziDogrulayin => 'اپنے ای میل کی تصدیق کریں۔';

  @override
  String get yanitAlinamadi => 'کوئی جواب موصول نہیں ہوا۔';

  @override
  String paylasimHatasiE(Object e) {
    return 'اشتراک کی خرابی: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'سبسکرپشن کی ترتیبات کا نظم کریں۔';

  @override
  String bolumI1(Object i) {
    return 'سیکشن $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'چیٹ انجن شروع ہونے میں ناکام ہو گیا۔ براہ کرم ایپلیکیشن کو بند اور کھول کر دوبارہ کوشش کریں۔';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 پروفائل چیک ریپر ڈیبگ: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium ماہانہ سبسکرپشن کے ساتھ درج ذیل فوائد فراہم کرتا ہے:\\n\\n• اشتہار سے پاک تجربہ\\n• 45 Codex Coins ہر ماہ\\n• آپ کے پروفائل اور تبصروں پر خصوصی پریمیم بیج\\n\\nسبسکرپشن کا نظم Google Play کے ذریعے کیا جاتا ہے۔';

  @override
  String get emailDeVerificacoReenviado =>
      'ای میل کی تصدیق کریں۔ Verifique sua caixa de entrada.';

  @override
  String get francais => 'frençais';

  @override
  String get yetersizCodexCoinBakiyesi => 'ناکافی کوڈیکس سکے بیلنس۔';

  @override
  String get bolumdekiDigerOkurlar => 'سیکشن میں دیگر قارئین';

  @override
  String get kategorisiz => 'غیر زمرہ بندی';

  @override
  String get yasGruplari => 'عمر کے گروپس';

  @override
  String get monthlySubscriptionFeeCodex =>
      'ماہانہ سبسکرپشن فیس (کوڈیکس کوائن):';

  @override
  String get isaret => 'نشان';

  @override
  String get parazitFiltresi => 'شور فلٹر';

  @override
  String paragrafIndex1(int index) {
    return 'پیراگراف #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**۔';

  @override
  String get dengeliAkis => '🟢 متوازن بہاؤ';

  @override
  String get okumaEkranindaBirMetin =>
      'پڑھنے کی اسکرین پر، متن کے کسی ٹکڑے کو دیر تک دبا کر منتخب کریں، پھر';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'آپ کہانی کی تفصیل والے صفحہ پر ڈاؤن لوڈ کے بٹن پر کلک کرکے کہانی کو اپنے آلے میں محفوظ کر سکتے ہیں۔ ڈاؤن لوڈ کی گئی کہانیاں انٹرنیٹ کنکشن کے بغیر پڑھی جا سکتی ہیں۔ آپ ان تمام کہانیوں تک رسائی حاصل کر سکتے ہیں جنہیں آپ نے لائبریری > ڈاؤن لوڈز ٹیب سے ڈاؤن لوڈ کیا ہے۔';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'سلسلہ کی خرابی کی پیروی کریں: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'میں صورتحال کا تجزیہ کرتا ہوں اور اس کی وجہ سمجھنے کی کوشش کرتا ہوں۔';

  @override
  String get ilkYorumuSenYaz => 'تبصرہ کرنے والے پہلے بنیں! ✨';

  @override
  String get erisimi => 'رسائی';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'تصدیق کی حیثیت کی جانچ کی خرابی: $e';
  }

  @override
  String get eBasin => 'دبائیں';

  @override
  String get kaydetVeUygula => 'محفوظ کریں اور اپلائی کریں۔';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount تبصرہ';
  }

  @override
  String get biyografiHakkimda => 'سوانح حیات / میرے بارے میں';

  @override
  String get kararlilikVeGuc => 'عزم اور طاقت';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'ابتدائی مرحلے میں کہانی کی حمایت کریں اور خصوصی مراعات حاصل کریں!';

  @override
  String get characteranalysis => 'کردار کا تجزیہ';

  @override
  String get edebiEstetikYaziTipleri => 'ادبی اور جمالیاتی فونٹس';

  @override
  String paragraphsidxviews(Object idx) {
    return 'پیراگراف.$idx.views';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) منٹس / صارف';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 ہسپانوی (Español)';

  @override
  String get pasif => 'غیر فعال';

  @override
  String get studyodanCik => 'اسٹوڈیو چھوڑیں؟';

  @override
  String get hedefKitleyiSecin => 'ہدف کے سامعین کا انتخاب کریں۔';

  @override
  String get yuzlesirimDogrudanKonusurum =>
      'میں سامنا کرتا ہوں، میں براہ راست بات کرتا ہوں۔';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.length نتیجہ)';
  }

  @override
  String get takipEdiliyor => 'پیروی کی جا رہی ہے۔';

  @override
  String get premiumAvantajlari => 'پریمیم فوائد';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'آپ ان جگہوں کو چھو کر فوری طور پر لکھنا شروع کر سکتے ہیں جنہیں ہم نے نشان زد کیا ہے!';

  @override
  String get isminiSuAnGeri => 'آپ ابھی اپنا نام واپس لے سکتے ہیں۔';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(پسند) پسند کرتا ہے۔';
  }

  @override
  String get henuzYeniBirAktivite => 'ابھی تک کوئی نئی سرگرمیاں نہیں ہیں۔';

  @override
  String get str3544Yas => '35 - 44 سال';

  @override
  String get francais1 => '🇫🇷 فرانس';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'اپنے ابواب کو باقاعدگی سے شائع کرنا اور اپنے قارئین کے تبصروں کا جواب دینا آپ کی کہانی کی دریافت کی شرح میں 60% اضافہ کرتا ہے۔';

  @override
  String get gecersizDugum => 'غلط نوڈ!';

  @override
  String get okuyucuSayfasi => 'ریڈر پیج';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ کیشے صاف کریں تمام خرابی: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'زمرہ کا نام تبدیل کریں۔';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'توثیقی ای میل دوبارہ بھیجیں۔';

  @override
  String get authorispremium => 'AuthorIsPremium';

  @override
  String get llBeDirectedTo => 'سکے اسٹور پر بھیج دیا جائے گا۔';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'ایڈمن پینل صرف سسٹم ایڈمنسٹریٹرز کے لیے دستیاب ہے۔ آپ کو اس صفحہ تک رسائی کی اجازت نہیں ہے۔';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'صارف کی پوسٹس لانے میں خرابی: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 سال پہلے';
  }

  @override
  String get paragraphindex => 'پیراگراف انڈیکس';

  @override
  String get yeniPaketEkle => 'نیا پیکیج شامل کریں۔';

  @override
  String get coin => 'سکہ';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'ریلز فارمیٹ میں کہانیوں کے سب سے زیادہ متاثر کن اقتباسات اور آڈیو ٹریلرز دیکھیں اور سنیں۔';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName نے ایک نئی کہانی شائع کی: $authorName';
  }

  @override
  String get buycoins => 'سکے خریدیں۔';

  @override
  String get henriFrancais => 'ہنری (فرانسیسی)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'سسٹم مینجمنٹ اور کنٹرول اسٹیشن';

  @override
  String get hikayeBulunamadi => 'کوئی کہانی نہیں ملی۔';

  @override
  String get italyancaIt => 'اطالوی (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'ریونیو ٹِپ: آپ کی تبادلوں کی شرح ہے $conversionRate.toStringAsFixed(1)%! خالص آمدنی میں تقریباً 60% اضافہ کرنے کے لیے باب کی قیمتوں کو 5 سے 8 سکے تک ایڈجسٹ کرنے پر غور کریں۔';
  }

  @override
  String get karakterAdiYazipEnter => 'کریکٹر کا نام ٹائپ کریں اور Enter کریں۔';

  @override
  String get arapca => '🇸🇦 عربی (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'کیا آپ $price سکے کے ساتھ تمام ابواب کو غیر مقفل کرنا چاہتے ہیں؟ (20% چھوٹ!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'رائٹنگ اسٹوڈیو - کوڈیکس';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'پاس ورڈ نہیں بنا سکا: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice سکے / باب';
  }

  @override
  String get bildirimlerCodex => 'اطلاعات - کوڈیکس';

  @override
  String get okumaModuTercihi => 'پڑھنے کے موڈ کی ترجیح';

  @override
  String get ilkBolumeTiklaVe =>
      'پہلے باب پر کلک کریں اور اپنی کہانی سنانا شروع کریں۔';

  @override
  String get istatistik => 'شماریات';

  @override
  String get suresiDoldu => 'میعاد ختم';

  @override
  String get epostaGonder => 'ای میل بھیجیں۔';

  @override
  String get newProfileFrameUnlocked => 'نیا پروفائل فریم کھلا!';

  @override
  String get coinMagazasiCodex => 'سکے کی دکان - کوڈیکس';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length کو مجموعہ میں شامل کیا گیا۔';
  }

  @override
  String get sistemDuyurusu => 'سسٹم کا اعلان';

  @override
  String get hikayeOzeti => 'کہانی کا خلاصہ';

  @override
  String get spirituel => 'روحانی';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 کوڈیکس سکے ہر ماہ آپ کے اکاؤنٹ میں خود بخود شامل ہو جاتے ہیں۔';

  @override
  String get henuzCody => 'کوڑی ابھی تک';

  @override
  String get sagUstMenudekiCekmece => 'اوپر دائیں مینو میں دراز مینو سے';

  @override
  String get oGeceSokakLambalari =>
      'اس رات سٹریٹ لائٹس کبھی نہیں بجیں۔ لیکن اندھیرا پہلے سے زیادہ تیز تھا۔ مجھے نہیں معلوم تھا کہ میرا کیا انتظار تھا...';

  @override
  String get ingilizceEnglish => '🇬🇧 انگریزی';

  @override
  String get goToProfileSettings1 =>
      'اپنے اکاؤنٹ کو مستقل طور پر حذف کرنے کے لیے پروفائل> سیٹنگز> اکاؤنٹ مینجمنٹ پر جائیں۔ پاس ورڈ کی تصدیق درکار ہے۔ اس کارروائی کو کالعدم نہیں کیا جا سکتا اور یہ آپ کی تمام کہانیاں، تبصرے اور ڈیٹا کو مستقل طور پر ہٹا دے گا۔';

  @override
  String get birDildeYazinTek =>
      'ایک زبان میں لکھیں اور ایک کلک کے ساتھ اس کا خود بخود تمام زبانوں میں ترجمہ ہو جائے گا۔';

  @override
  String get yourPremiumMembershipIs => 'آپ کی پریمیم رکنیت فعال ہے!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIC] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'پروفائل تصویر کے انتخاب میں خرابی: $e';
  }

  @override
  String get editorunSeckileri => 'ایڈیٹر کا انتخاب';

  @override
  String get begeniOrani => 'لائک ریٹ';

  @override
  String get someChaptersInOriginal =>
      'اصل سیریز کی کہانیوں کے کچھ ابواب بند ہو سکتے ہیں۔ آپ سکے خرچ کرکے ان کو غیر مقفل کرسکتے ہیں۔ جب آپ ایک مقفل باب کو تھپتھپاتے ہیں، تو مطلوبہ سکے کی رقم ظاہر ہوتی ہے۔ اگر آپ نہیں کرتے';

  @override
  String get kaderiniSec => 'اپنی تقدیر کا انتخاب کریں۔';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'اطلاع محفوظ کرنے میں خرابی: $e';
  }

  @override
  String get yazarBulunamadi => 'مصنف نہیں ملا۔';

  @override
  String get diplomatikBirSekildeCozum => 'سفارتی طریقے سے حل نکالوں گا۔';

  @override
  String userProfileSyncError(Object e) {
    return '❌ صارف کے پروفائل کی مطابقت پذیری کی خرابی: $e';
  }

  @override
  String get hizliEmojiEkle => 'فوری ایموجی شامل کریں:';

  @override
  String get latestversion => 'تازہ ترین ورژن';

  @override
  String get buKanalUygulamaIci => 'یہ چینل درون ایپ الرٹس کے لیے ہے۔';

  @override
  String get kilicDogrudanVeGuclu => 'تلوار - براہ راست اور طاقتور';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ صارف پروفائل لوڈ کرنے میں خرابی: $e';
  }

  @override
  String get suresiz => 'غیر معینہ مدت تک';

  @override
  String get duyurular => 'اعلانات';

  @override
  String get bilinmeyenYazar => 'نامعلوم مصنف';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'آپ اپنے پروفائل پیج یا ایکسپلور سیکشن سے پڑھنے کی فہرستیں بنا سکتے ہیں۔ آپ موضوعاتی فہرستیں تیار کر سکتے ہیں اور انہیں دوسرے صارفین کے ساتھ شیئر کر سکتے ہیں (جیسے';

  @override
  String get gizliSehir => 'خفیہ شہر';

  @override
  String get toUpdateYourUsername =>
      'اپنا صارف نام، بائیو، پروفائل فوٹو، اور کور امیج کو اپ ڈیٹ کرنے کے لیے۔';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount سکہ';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'درختوں سے آنے والی عجیب آوازیں آپ کو ڈراتی ہیں۔ آپ کیا کریں گے؟';

  @override
  String get kesfetCodex => 'دریافت - کوڈیکس';

  @override
  String get cevriliyor => 'ترجمہ ہو رہا ہے...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned سکے';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'قیمت ($currencySym)';
  }

  @override
  String get grossCoins => 'مجموعی سکے';

  @override
  String get linkDeRedefinicoEnviado =>
      'ای میل کے لیے redefinição enviado کا لنک۔ اسپام کی تصدیق کریں۔';

  @override
  String get sevdikleriyleHuzurluBirYasamla => 'پیاروں کے ساتھ پرامن زندگی';

  @override
  String get immersifKaydirma => 'عمیق شفٹ';

  @override
  String get platformPayi30 => 'پلیٹ فارم شیئر (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.پہلی ظاہری شکل: $l10n';
  }

  @override
  String get issizSahil => 'ویران ساحل';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'پروفائل_تصویر_$currentUserId';
  }

  @override
  String get kagit => '📄 کاغذ';

  @override
  String get ozetHizliAksiyon => 'خلاصہ اور تیز عمل';

  @override
  String get profilEkraninizda => 'آپ کی پروفائل اسکرین پر';

  @override
  String get enCokBegeniAlan => 'سب سے زیادہ پسند کیے گئے مصنفین';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.key پروفائل$HiveCacheService';
  }

  @override
  String get topluMesaj => 'بلک پیغام';

  @override
  String get ask => '#محبت';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - نظم کریں - کوڈیکس';
  }

  @override
  String get silindi => ']!) (حذف کر دیا گیا)';

  @override
  String get etkilesim => 'تعامل';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - دریافت - کوڈیکس';
  }

  @override
  String get matchprofile => 'میچ پروفائل';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'آپ کے پاس شائع شدہ کہانی نہیں ہے۔ کوڑی بھی آزادانہ طور پر';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'آپ بٹن کا استعمال کرکے کسی بھی مصنف کو مدعو کرسکتے ہیں۔';

  @override
  String get platformOzeti => 'پلیٹ فارم کا خلاصہ';

  @override
  String get sessizOkumaOdasiSilent => 'خاموش پڑھنے کا کمرہ (خاموش لاؤنج)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'ہیلو، میں $characterName ہوں۔ یہ میری آواز ہے۔';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'آپ پروفائل > سیٹنگز > لینگویج سیکشن میں درخواست کی زبان کو ترکی، انگریزی یا دیگر معاون زبانوں کے درمیان تبدیل کر سکتے ہیں۔';

  @override
  String get kesifAkisi => 'دریافت کا سلسلہ';

  @override
  String get str14GunlukOkumaGrafigi => '14 دن پڑھنے کا چارٹ';

  @override
  String get marsGunlukleri => 'مارس کرانیکلز';

  @override
  String get ruscaRu => 'روسی (RU)';

  @override
  String get str2534Yas => '25 - 34 سال';

  @override
  String get sikSorulanSorular => 'اکثر پوچھے گئے سوالات';

  @override
  String get sicakKumlarVeUcsuz =>
      'گرم ریت اور لامتناہی سمندر... افق پر ایک سلیویٹ ہے۔';

  @override
  String get toplamOkunma => 'ٹوٹل ریڈز';

  @override
  String genderprofiledata(Object profileData) {
    return '- جنس=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'مصنف کو سبسکرائب کرنے کے لیے، براہ کرم کوڈیکس موبائل ایپلیکیشن کے ذریعے سبسکرائب کریں۔';

  @override
  String get tiktokKullaniciAdi => 'TikTok صارف نام';

  @override
  String get kapali => 'بند';

  @override
  String get kapakResmiIcin169 =>
      'کور امیج کے لیے، یہ تجویز کیا جاتا ہے کہ آپ 16:9 کے تناسب (وائیڈ اسکرین) (مثال کے طور پر: 1920x1080px) والی ہائی ریزولیوشن والی تصویر منتخب کریں۔';

  @override
  String get emelKadin => 'ایمل (خواتین)';

  @override
  String get esyazar => 'شریک مصنف';

  @override
  String get profilepic => 'profilePic';

  @override
  String failedToUpdateUser(Object e) {
    return 'CompleteProfileScreen میں صارف کاؤنٹر کو اپ ڈیٹ کرنے میں ناکام: $e';
  }

  @override
  String get onYourProfileScreen => 'اپنی پروفائل اسکرین پر، تھپتھپائیں۔';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'سلسلہ بندی کی تجویز: %$completionRate قارئین کتاب کو آخر تک پڑھتے ہیں۔ آپ پہلے ابواب میں cliffhanger (تجسس عنصر) کی شرح کو مضبوط بنا سکتے ہیں۔';
  }

  @override
  String get yeniEklenenler => 'نیا شامل کیا گیا۔';

  @override
  String get insiraSeuEmailPara =>
      'Insira seu e-mail para receber um link de redefinição.';

  @override
  String get authorsCanConvertA =>
      'مصنفین اپنے مقفل بابوں سے سکے کی آمدنی کے ایک حصے کو حقیقی رقم میں تبدیل کر سکتے ہیں۔ اپنی والیٹ اسکرین میں، آپ اپنی مجموعی آمدنی، ٹیکس کی کٹوتیاں، اور خالص آمدنی دیکھ سکتے ہیں۔ ایک بار جب آپ کم از کم حد تک پہنچ جاتے ہیں، تو آپ واپسی کی درخواست جمع کر سکتے ہیں۔';

  @override
  String get enCokYorumAlan => 'سب سے زیادہ تبصروں کے ساتھ مصنفین';

  @override
  String get abonelik => 'سبسکرپشن';

  @override
  String get tekrarGonderSecondss => 'دوبارہ بھیجیں (سیکنڈ)';

  @override
  String get appleAppStoreGuvenli => 'ایپل ایپ اسٹور محفوظ ادائیگی (اسٹور کٹ)';

  @override
  String get cince => '🇨🇳 چینی (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'مبارک ہو! آپ $widget.storyTitle کے سرکاری فرشتہ سرمایہ کار بن گئے ہیں!';
  }

  @override
  String get okumakIcinGirisYapin => 'پڑھنے کے لیے لاگ ان کریں۔';

  @override
  String get yayindanAl => 'بازیافت کریں۔';

  @override
  String get oglu => 'بیٹا';

  @override
  String get stratejikOyunlarOynarim => 'میں اسٹریٹجک کھیل کھیلتا ہوں۔';

  @override
  String tokenHatasiE(Object e) {
    return 'ٹوکن کی خرابی: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'ہر کردار کے لیے ایک مختلف آواز کا انتخاب کریں۔ TTS پڑھنے کے دوران، مکالمے خود بخود جوڑی کی آواز کے ساتھ پڑھے جائیں گے۔';

  @override
  String get kizi => 'بیٹی';

  @override
  String get hazirDegradeTemalari => 'ریڈی گریڈینٹ تھیمز';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.لمبائی پیراگراف';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'لائبریری آپریشن کی خرابی: $e';
  }

  @override
  String get ayarlarCodex => 'ترتیبات - کوڈیکس';

  @override
  String get eYukselterekNetGelirinizi =>
      'اضافہ کرکے اپنی خالص آمدنی میں 60% اضافہ کریں۔';

  @override
  String get telifSecin => 'کاپی رائٹ منتخب کریں۔';

  @override
  String get anaKategori => 'مین زمرہ';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'مثال: نئی اقساط تک 1 ہفتہ قبل رسائی، کردار کے نام کا حق...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'زر مبادلہ کی شرح واپسی کی خرابی: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'پلیٹ فارم کی خرابی (موسیقی): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ پروفائل چیک ریپر: 15 سیکنڈ کے بعد شروع کرنے کا وقت ختم ہو گیا۔';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'آپشن استعمال کریں۔ جن صارفین کو آپ نے مسدود کیا ہے ان کا انتظام ترتیبات > بلاک شدہ صارفین میں کیا جا سکتا ہے۔';

  @override
  String get okunmaOrani => 'شرح پڑھیں';

  @override
  String get brutKazanc => 'مجموعی آمدنی';

  @override
  String get amerikaBirlesikDevletleri => 'ریاستہائے متحدہ';

  @override
  String get kullaniciAdinizi2Haftada =>
      'آپ ہر 2 ہفتے بعد اپنا صارف نام تبدیل کر سکتے ہیں۔ آپ اپنا پرانا نام 2 ہفتوں کے اندر واپس حاصل کر سکتے ہیں۔';

  @override
  String get cormorantGaramond => 'کارمورنٹ گارامنڈ';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'اطلاع سروس کی خرابی: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'ای میل کی کامیابی سے تصدیق ہوگئی!';

  @override
  String get kufur2 => 'حلف اٹھانا 2';

  @override
  String get telifHakki => 'کاپی رائٹ';

  @override
  String get konumSehir => 'مقام/شہر';

  @override
  String get gorselYuklenemedi => 'تصویر لوڈ ہونے میں ناکام';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'ابھی تک کوئی اقساط جاری یا ریکارڈ نہیں کی گئیں۔';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: چیک کے تقاضے ناکام ہو گئے یا وقت ختم ہو گیا: $e';
  }

  @override
  String get tartismalarCodex => 'مباحثے - کوڈیکس';

  @override
  String get yazarlikAraclari => 'لکھنے کے اوزار';

  @override
  String get kapi => 'دروازہ';

  @override
  String get birArkadasinSeniHayal =>
      'ایک دوست نے آپ کو مایوس کیا۔ تم جو بھی کرو۔';

  @override
  String get okurunSecimineGoreVaracagi =>
      'قاری کی پسند کے لحاظ سے 2 مختلف اختتام لکھیں۔';

  @override
  String get coinSales => 'سکے اور فروخت';

  @override
  String get ucretsizEser => 'مفت کام';

  @override
  String hataOlustuE1(Object e) {
    return 'خرابی پیش آگئی: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'بعد میں دوبارہ ملیں گے! 👋';

  @override
  String get iletisim => 'رابطہ کریں۔';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'تصویر اپ لوڈ کی خرابی: $e';
  }

  @override
  String get telifHakkiLisansi => 'کاپی رائٹ لائسنس';

  @override
  String get muzikBittiVeDurdu => 'موسیقی ختم ہو کر رک گئی۔';

  @override
  String get altMenudeki => 'ذیلی مینیو میں';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'لنک zum Zurücksetzen ایک ای میل gesendet. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'نامعلوم صارف';

  @override
  String get seninleEtkilesimeGecti => 'آپ کے ساتھ بات چیت کی';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'تاریخ: $formatDate(ڈیٹا[';
  }

  @override
  String get str1317Yas => '13 - 17 سال';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'آپ بٹن پر کلک کرکے کہانی کو اپنی لائبریری میں شامل کرسکتے ہیں۔ آپ کی لائبریری دو حصوں پر مشتمل ہے: پڑھنے کی فہرست (کہانیاں جو آپ نے محفوظ کی ہیں) اور ڈاؤن لوڈز (وہ کہانیاں جنہیں آپ نے آف لائن پڑھنے کے لیے ڈاؤن لوڈ کیا ہے)۔';

  @override
  String get paraCekmeTalepleri => 'واپسی کی درخواستیں۔';

  @override
  String get silver1 => 'چاندی';

  @override
  String get basliksiz => 'غیر عنوان';

  @override
  String get enCokBegenilenler => 'سب سے زیادہ پسند کیا گیا۔';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'اسٹور کی خرابی: $response.error';
  }

  @override
  String get tanitimlar => '🎬 پروموشنز';

  @override
  String get ortakYazarAraEkle => 'تلاش کریں اور شریک مصنفین کو شامل کریں۔';

  @override
  String get yazarlikStudyosu => 'تحریری اسٹوڈیو';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'صورتحال کو سفارتی طریقے سے حل کرنے کی کوشش کروں گا۔';

  @override
  String get ozelLinkBasligi => 'حسب ضرورت لنک کا عنوان';

  @override
  String get okuyucuReaksiyonlariDuygu => 'قارئین کے رد عمل (جذبات)';

  @override
  String profileInitErrorE(Object e) {
    return 'پروفائل میں غلطی: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'کفالت کا عمل مکمل نہیں ہو سکا۔ ممکن ہے کہ فنڈز ناکافی ہوں۔';

  @override
  String get hikayeyiYayinla => 'کہانی شائع کریں۔';

  @override
  String durdurmaHatasiE(Object e) {
    return 'سٹاپ ایرر: $e';
  }

  @override
  String get yazarTavsiyesi => 'مصنف کی سفارش';

  @override
  String get henuzBirOrtakYazar =>
      'ابھی تک کوئی شریک مصنف شامل نہیں کیا گیا ہے۔';

  @override
  String get abonelikAppStoreUzerinden =>
      'سبسکرپشن کا انتظام ایپ اسٹور کے ذریعے کیا جاتا ہے۔ یہ خود بخود تجدید ہو جائے گا جب تک کہ میعاد ختم ہونے کی تاریخ سے کم از کم 24 گھنٹے پہلے منسوخ نہ ہو جائے۔';

  @override
  String get maraton => 'میراتھن';

  @override
  String get characterdescription => 'کردار کی تفصیل';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'کیا کردار کو پرانے محل میں داخل ہونا چاہئے یا جنگل میں فرار ہونا چاہئے؟';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'پہلا پیغام بھیج کر گفتگو شروع کریں!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'سونے سے پہلے عمیق اسرار اور سنسنی خیز کہانیاں';

  @override
  String get yayinlananHikayeler => 'شائع شدہ کہانیاں';

  @override
  String get newprofileimage => 'نئی پروفائل امیج';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'مرحلہ $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'آپشن استعمال کریں۔ آپ کا اقتباس اسٹوری کور کے ساتھ ایک اسٹائلش ویژول کے طور پر بنایا جائے گا اور آپ اسے سوشل میڈیا پر شیئر کر سکتے ہیں۔';

  @override
  String get cokDilliDuyuruSistemi => 'کثیر لسانی اعلان کا نظام';

  @override
  String get okumaDeneyiminiziBirUst =>
      'اپنے پڑھنے کے تجربے کو اگلی سطح پر لے جائیں۔';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories کہانی • $stories(فالورز) پیروکار';
  }

  @override
  String get hizliAtlanan => '⚡ فوری چھوڑیں۔';

  @override
  String get profilCodex => 'پروفائل - کوڈیکس';

  @override
  String get estetikOkumaTemalariPastel =>
      'جمالیاتی پڑھنے کے تھیمز اور پیسٹل موڈز';

  @override
  String usernameprofiledata(Object profileData) {
    return '- صارف نام=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'کام کی قیمتوں کی ترتیبات';

  @override
  String get askinBinbirTonu => 'محبت کے ہزار رنگ';

  @override
  String get fransizcaFr => 'فرانسیسی (FR)';

  @override
  String get kaldir => 'ہٹا دیں۔';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] شوکیس: $lang / 5';
  }

  @override
  String get premiumprovider => 'پریمیم فراہم کنندہ';

  @override
  String get secenekA => 'آپشن اے';

  @override
  String get incele => 'جائزہ لیں';

  @override
  String get enviamosUmLinkDe =>
      'Enviamos um link de verificação para email. Verifique sua caixa de entrada (e pasta de spam) e clique no link.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'بات چیت ایک فورم کا علاقہ ہے جہاں کمیونٹی کے اراکین کہانیوں یا عام موضوعات کے بارے میں پوسٹ کر سکتے ہیں۔ آپ پوسٹس بنا سکتے ہیں، تبصرہ کر سکتے ہیں، پسند کر سکتے ہیں اور دوسروں کی پوسٹس میں شامل ہو سکتے ہیں۔';

  @override
  String get haftaninEnIyileri => 'ہفتہ کا بہترین';

  @override
  String get acikTema => 'تھیم کھولیں۔';

  @override
  String get turkiye => 'ترکی';

  @override
  String get sesli => 'اونچی آواز میں';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'آپ نے سوچا کہ آپ پھنس گئے ہیں، لیکن آپ نے خود کو ایک جدید زیر زمین شہر میں پایا...';

  @override
  String get ispremiumonly => 'صرف پریمیم ہے۔';

  @override
  String get enAktifAksam => 'سب سے زیادہ فعال: شام';

  @override
  String get gezinmekIcinYonTuslari =>
      'تیر کی چابیاں / نیویگیٹ کرنے کے لیے اسپیس بار';

  @override
  String get narrationBasariylaYuklendi =>
      'بیان کامیابی کے ساتھ اپ لوڈ ہو گیا!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/${currentUserId_}_P1X__.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'تصویری انتخاب کی خرابی: $e';
  }

  @override
  String get topluSistemMesaji1 => 'بلک سسٹم کا پیغام';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'پیراگراف۔$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'ٹائم ٹریول';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'ترتیب سننے میں خرابی: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'مارکر شامل کیا گیا: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [تشخیصی] پروفائل چیک ریپر -> ریٹرننگ لوڈنگ اسکافولڈ';

  @override
  String get kullaniciDilDagilimi => '🌐 صارف کی زبان کی تقسیم';

  @override
  String get hikayeninBirSonrakiBolumunde => 'کہانی میں آگے کیا ہوتا ہے؟';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'آپ مصنف کی رکنیت کے نظام میں شامل ہو سکتے ہیں اور اپنے قارئین سے تعاون حاصل کرنے کے لیے اپنی درخواست جمع کر سکتے ہیں۔ آپ کی درخواست کا منتظمین کے ذریعے جائزہ لیا جائے گا۔';

  @override
  String get bagimsizCody => 'آزاد کوڈی';

  @override
  String konumHatasiE(Object e) {
    return 'مقام کی خرابی: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'گرمی کے نقشے کے لیے ابھی تک کوئی سیکشن شائع نہیں ہوا ہے۔';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'پاس ورڈ دوبارہ ترتیب دینے کا لنک ای میل پر بھیج دیا گیا ہے۔ اپنا ان باکس اور اسپام فولڈر چیک کریں۔';

  @override
  String get yazmayaDevamEtmekIcin => 'لکھنا جاری رکھنے کے لیے کلک کریں۔';

  @override
  String get yorumunuBegendi => 'آپ کا تبصرہ پسند آیا۔';

  @override
  String get studyoAraclari => 'اسٹوڈیو ٹولز';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'اندھیرا آنے والا ہے، آپ کو تیار رہنا چاہیے۔';

  @override
  String get turkce => '🇹🇷 ترکی';

  @override
  String get yeniKoleksiyonOlustur => 'نیا مجموعہ بنائیں';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'مبارک ہو! آپ کو جنگل میں کھویا ہوا خزانہ مل گیا اور آپ امیر ہو گئے۔';

  @override
  String get yazarAbonesi => 'مصنف سبسکرائبر';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'مینو سے جس صارف کو آپ بلاک کرنا چاہتے ہیں اس کے پروفائل پیج پر جائیں۔';

  @override
  String get ozelLinkUrl => 'حسب ضرورت لنک URL';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'لائبریری چیک کی خرابی: $e';
  }

  @override
  String get str1Bolum1 => 'حصہ 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Firebase کو شروع کرنے میں ناکام - Skipping Auth';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] نے آپ کی پوسٹ کا حوالہ دیا: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'ثالث - سب خوش رہیں';

  @override
  String get turkceAhmetemel => 'ترکی (احمد/ایمل)';

  @override
  String get codexKullanimKosullariVe =>
      'کوڈیکس کے استعمال کی شرائط اور کمیونٹی رہنما خطوط۔';

  @override
  String get coinGelir => 'سکے اور آمدنی';

  @override
  String get devamEtmekIcinRecord => 'جاری رکھنے کے لیے ریکارڈ کریں۔';

  @override
  String get hazirlaniyor => 'تیار ہو رہا ہے...';

  @override
  String get moderasyonBasvuru => 'اعتدال اور درخواست';

  @override
  String get codexAiLetsYou =>
      'Codex AI آپ کو مصنوعی ذہانت کا استعمال کرتے ہوئے کہانی کے کرداروں کے ساتھ چیٹ کرنے دیتا ہے۔ AI ماڈل (Codex AI 2B) مکمل طور پر آپ کے آلے پر چلتا ہے، اسے انٹرنیٹ کی ضرورت نہیں ہے، اور آپ کا ڈیٹا کبھی بھی آپ کے فون سے نہیں نکلتا۔ کہانی کی تفصیل والے صفحے سے کریکٹر چیٹ تک رسائی حاصل کریں۔';

  @override
  String get iniKesfet => 'دریافت کریں۔';

  @override
  String get platformIstatistikleri => 'پلیٹ فارم کے اعدادوشمار';

  @override
  String get charactername => 'کردار کا نام';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'اپنا اکاؤنٹ مستقل طور پر حذف کریں۔ اس کارروائی کو کالعدم نہیں کیا جا سکتا۔';

  @override
  String get sadeceAbonelerIcin => 'صرف سبسکرائبرز کے لیے';

  @override
  String get buyuBilgiGuctur => 'جادو - علم طاقت ہے۔';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'اصل سیریز کی کہانیوں کے کچھ ابواب بند ہو سکتے ہیں۔ آپ سکے خرچ کرکے ان حصوں کو کھول سکتے ہیں۔ جب آپ کسی مقفل حصے پر کلک کرتے ہیں تو سککوں کی مطلوبہ مقدار دکھائی دیتی ہے۔ اگر آپ کے پاس کافی رقم نہیں ہے تو سکے اسٹور پر جائیں\\';

  @override
  String get ilgiAlanlariTurler => 'دلچسپیاں اور انواع';

  @override
  String get ozelAbonelikSistemiIle =>
      'خصوصی سبسکرپشن سسٹم کے ساتھ آمدنی کمانا شروع کریں۔';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — کوڈیکس کے ساتھ تخلیق کیا گیا۔';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'کل $sortedEntries.length مختلف زبان';
  }

  @override
  String get firstappearance => 'پہلی ظاہری شکل';

  @override
  String get kalabaliklaraIlhamVerdigini => 'ہجوم کو متاثر کرنا';

  @override
  String get toplamOkunma1 => 'کل پڑھے۔';

  @override
  String get secenekEklenmemisYolKesik =>
      'کوئی آپشن شامل نہیں کیا گیا (ڈیڈ اینڈ)';

  @override
  String get oGeceSokakLambalari1 =>
      'اس رات سٹریٹ لائٹس کبھی نہیں بجیں۔ لیکن اندھیرا پہلے سے زیادہ تیز تھا۔';

  @override
  String get ask1 => 'محبت';

  @override
  String get hikayenizeCarpiciBirIsim => 'اپنی کہانی کو ایک شاندار نام دیں۔';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return '$userName کے لیے خصوصی پیغام';
  }

  @override
  String get henuzBirBolumYok => 'ابھی تک کوئی باب نہیں ہیں۔';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.عربی';
  }

  @override
  String get mesajlarCodex => 'پیغامات - کوڈیکس';

  @override
  String get kullaniciAdiHandle => 'صارف نام (@ ہینڈل)';

  @override
  String get appStoreUzerinden => 'ایپ اسٹور کے ذریعے';

  @override
  String get anaKarakterler => 'اہم کردار';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost Coin';
  }

  @override
  String get baslik => 'عنوان *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'مصنف سب سے زیادہ ووٹوں کے ساتھ آپشن کے مطابق اگلا باب لکھے گا! ($poll. کل ووٹ ڈالے گئے ووٹ)';
  }

  @override
  String get efektlerUygulaniyor => 'اثرات لاگو ہوتے ہیں...';

  @override
  String get muzikManuelOlarakDurduruldu =>
      'موسیقی کو دستی طور پر روک دیا گیا تھا۔';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'ایک مختصر تفصیل لکھیں جو قارئین کو راغب کرے۔ یہ آپ کی کہانی کا نمائشی متن ہے...';

  @override
  String get hikayeTaslagaAlindi => 'کہانی کا مسودہ تیار کیا گیا۔';

  @override
  String hataEmessage(Object e) {
    return 'خرابی: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(انجن شروع ہونے میں ناکام)';

  @override
  String get icgudumeGuvenirim => 'مجھے اپنی جبلت پر بھروسہ ہے۔';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return '$coinCost سکے کے ساتھ غیر مقفل کریں۔';
  }

  @override
  String get kahramaninZihninden => 'ہیرو کے دماغ سے';

  @override
  String get enCokOkunanlar => 'سب سے زیادہ پڑھا گیا۔';

  @override
  String get birKullanici => 'ایک صارف';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'جی ہاں! بطور مصنف، آپ اپنے ابواب میں صوتی نوٹ شامل کر سکتے ہیں۔ قارئین باب کو پڑھتے ہوئے مصنف کا صوتی نوٹ سن سکتے ہیں۔ یہ خصوصیت قاری اور مصنف کے بندھن کو مضبوط کرتی ہے۔';

  @override
  String get fransizcaFrancais => '🇫🇷 فرانسیسی (فرانسیسی)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'کنفیگ لوڈ کی خرابی: $e';
  }

  @override
  String get populerYazarlar => 'مشہور مصنفین';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'نئے افسانے، براہ راست ابواب لکھیں، اور اپنے قارئین کی تعداد بڑھائیں۔';

  @override
  String yorumHatasiE(Object e) {
    return 'تبصرہ کی خرابی: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'پرجوش محبتیں، ناقابل فراموش ملاقاتیں اور شدید جذبات';

  @override
  String get premiumOnly => 'صرف پریمیم';

  @override
  String get seniEnIyiTanimlayan => 'کون سی خصوصیت آپ کی بہترین وضاحت کرتی ہے؟';

  @override
  String get uyeliginizAktif => 'آپ کی رکنیت فعال ہے۔';

  @override
  String get cografiKonum => 'جغرافیائی مقام';

  @override
  String get kararNoktasi => 'فیصلہ کن نقطہ';

  @override
  String get example1WeekEarly =>
      'مثال: ابواب تک 1 ہفتہ قبل رسائی، کردار کے نام کے حقوق...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'پیغام رسانی شروع کرنے یا نئی گفتگو کھولنے کے لیے بائیں پینل کا استعمال کریں۔';

  @override
  String get editorunVitrini => 'ایڈیٹر کا شوکیس';

  @override
  String get paylastiginBirSeyiBegendi => 'آپ کی شئیر کردہ چیز پسند آئی';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'آپ اس صارف کے ساتھ تعامل نہیں کر سکتے۔';

  @override
  String get str0Coin => ']?? 0 COIN';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count صارفین (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'مدد کے لیے کال کریں';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'جادوئی سلطنتیں، ڈریگن اور افسانوی سفر';

  @override
  String get bolumBitirmeOrani => 'محکمہ تکمیل کی شرح';

  @override
  String get yetersiz => 'ناکافی';

  @override
  String get alintiBegeni => 'اقتباس/ پسند کرنا';

  @override
  String get sonAktiviteler => 'تازہ ترین سرگرمیاں';

  @override
  String get codexOrijinal => 'کوڈیکس اوریجنل';

  @override
  String get ingiltere => 'انگلینڈ';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'تصدیق شدہ مصنف کا بیج حاصل کر کے اپنی ساکھ میں اضافہ کریں۔';

  @override
  String get gunlukOkuma => 'روزانہ پڑھنا';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'صارفین کو ایپ کی طرف راغب کرنے کے لیے ایموجیز کے ساتھ پرکشش اطلاعات بھیجیں۔';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'سیکشن کے آخر میں ایک پول شامل کریں جہاں قارئین ووٹ دے سکیں۔';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'متن نکالنے کی خرابی: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'آؤٹ پٹ کی خرابی: $e';
  }

  @override
  String get yasDagilimi => '🎂 عمر کی تقسیم';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'آمدنی کا مشورہ: آپ کی تبدیلی کی شرح $conversionRate.toStringAsFixed(1)% پر ہے! سکے کی قیمت فی قسط: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'پریمیم اسٹیٹس چیک ناکام ہوگیا: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 GENDER ڈسٹری بیوشن';

  @override
  String get birKullanici1 => 'ایک صارف';

  @override
  String get henuzBirMesajlasmaGecmisi =>
      'ابھی تک کوئی پیغام رسانی کی تاریخ نہیں ہے۔';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM سننے والے کی خرابی: $e';
  }

  @override
  String get normalBolumUcreti => 'نارمل سیکشن فیس';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'کہانی کی تفصیل ابھی شامل نہیں کی گئی ہے۔';

  @override
  String get sesNetlestirme => 'صوتی وضاحت';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'کور تصویر کے انتخاب کی خرابی: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length مجموعہ میں شامل کریں۔';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name بھیجا گیا!';
  }

  @override
  String get seviyeAtladin => 'آپ نے لیول کر دیا! 🎉';

  @override
  String get birGruptaHangiRolu => 'آپ گروپ میں کیا کردار ادا کرتے ہیں؟';

  @override
  String get finansMagaza => 'فنانس اور اسٹور';

  @override
  String get sagUstMenudekiCekmece1 =>
      'آپ اوپری دائیں مینو میں دراز مینو سے تھیم ٹوگل سوئچ کا استعمال کرتے ہوئے نائٹ موڈ اور ڈے موڈ کے درمیان سوئچ کر سکتے ہیں۔';

  @override
  String get enCokTakipciliYazarlar => 'سب سے زیادہ پیروی کرنے والے مصنفین';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(سیاق و سباق)! پیراگراف $AppLocalizations! + 1 - $AppLocalizations.of(سیاق و سباق)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'اس نے اپنا حصہ تحفے میں دیا!';

  @override
  String get firtinaHerSeyiYok =>
      'طوفان نے سب کچھ تباہ کر دیا۔ اب آپ اس جزیرے کے نئے حکمران ہیں...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'کوڈیکس ایپ میں یہ زبردست انٹرایکٹو کہانی پڑھیں: $storyTitle';
  }

  @override
  String get akisKayip => 'بہاؤ اور نقصان';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'رجحان بازیافت کی خرابی: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'ابھی تک کوئی سوانح عمری شامل نہیں کی گئی۔';

  @override
  String get coinprice => 'سکے کی قیمت';

  @override
  String get sonYildizGemisi => 'دی لاسٹ سٹار شپ';

  @override
  String get iyiBirBaslikVe =>
      'ایک اچھا عنوان اور خلاصہ آپ کے قارئین کو 60% زیادہ متوجہ کرتا ہے۔ مختصر اور دلکش لکھیں۔';

  @override
  String get profileimg => 'profileImg';

  @override
  String get ozgurluk => 'آزادی';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'اگر آپ چلے جاتے ہیں تو آپ کا رجسٹریشن حذف کر دیا جائے گا۔ کیا آپ کو یقین ہے؟';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'خصوصی پریمیم بیج آپ کے پروفائل اور تبصروں پر ظاہر ہوتا ہے۔';

  @override
  String get isvicre => 'سوئٹزرلینڈ';

  @override
  String bolumDocid(Object doc) {
    return 'سیکشن $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'سب سے زیادہ تبصرہ کیا';

  @override
  String get kizilGezegendeYasaminIlk => 'سرخ سیارے پر زندگی کا پہلا قدم۔';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'چیٹ بنانے میں خرابی: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'اس علاقے کے بارے میں ابھی تک کوئی تفصیلی تاریخ یا وضاحت نہیں ہے۔';

  @override
  String get yukle => 'اپ لوڈ کریں۔';

  @override
  String get efsaneOlarakHatirlananBir =>
      'ایک ہیرو کے ساتھ جسے ایک لیجنڈ کے طور پر یاد کیا جاتا ہے۔';

  @override
  String get hataOlustu1 => 'خرابی پیش آگئی:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'آپ شروع سے شروع کر سکتے ہیں یا ہماری ریڈی میڈ ٹیمپلیٹ کا استعمال کر کے سیکنڈوں میں اپنی کہانی ترتیب دے سکتے ہیں۔';

  @override
  String get girisYapKayitOl => 'لاگ ان / سائن اپ کریں۔';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'پیش منظر میں پیغام موصول ہوا: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'کمرے کا نام تبدیل کریں۔';

  @override
  String get onemliBilgilendirme => '⚠️ اہم معلومات';

  @override
  String get isimsizDugum => 'بلا عنوان نوڈ';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 مہینے پہلے';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'اپنے اکاؤنٹ کا پاس ورڈ محفوظ طریقے سے اپ ڈیٹ کریں۔';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'آپ کے پاس ابھی تک پڑھنے کی کوئی سرگزشت نہیں ہے۔\\nایک کہانی پڑھنا شروع کریں!';

  @override
  String bolumI11(Object i) {
    return 'سیکشن $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'خطرناک ترک کرنے کا نقطہ';

  @override
  String get gizliGucSessizceHallederim =>
      'پوشیدہ طاقت - میں اسے خاموشی سے سنبھالتا ہوں۔';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'جب آپ نے آنکھیں کھولیں تو آپ نے اپنے آپ کو ایک انجان جزیرے پر پایا۔ تمہارے سامنے دو راستے ہیں...';

  @override
  String hosGeldinUsername(String userName) {
    return 'خوش آمدید، $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'گوگل لاگ ان کی خرابی: $e';
  }

  @override
  String get cikVeSil => 'چھوڑیں اور حذف کریں۔';

  @override
  String get codexIkiAnaHikaye =>
      'کوڈیکس کہانی کے دو اہم فارمیٹس پیش کرتا ہے:\\n\\n• عام کہانی: روایتی کتابی انداز میں باب لکھنا۔\\n• چیٹ اسٹوری: پیغام رسانی کی شکل میں کہانی سنانا (WhatsApp طرز کا مکالمہ)۔\\n\\nآپ دونوں فارمیٹس میں ابواب شامل، ترمیم اور شائع کر سکتے ہیں۔';

  @override
  String get codexPremiumMonthlySubscription =>
      'Codex Premium ماہانہ سبسکرپشن فراہم کرتا ہے:\\n\\n• اشتہار سے پاک تجربہ\\n• 45 Codex Coins ہر ماہ\\n• آپ کے پروفائل اور تبصروں پر خصوصی پریمیم بیج\\n\\nسبسکرپشن کا نظم Google Play کے ذریعے کیا جاتا ہے۔';

  @override
  String get twitterXKullaniciAdi => 'ٹویٹر/X صارف نام';

  @override
  String get bolumSayisi => 'اقساط کی تعداد';

  @override
  String get kitaplikta => 'لائبریری میں';

  @override
  String get okurunYapabilecegi2Farkli =>
      '2 مختلف فیصلوں کی فہرست بنائیں جو قاری کر سکتا ہے۔';

  @override
  String get yazarOnaylariMaviTik => 'مصنف کی منظوری (بلیو ٹک)';

  @override
  String get yayinlananHikaye => 'شائع شدہ کہانی';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'ایپلیکیشن کھولنے والے صارفین کو خصوصی اعلان دکھانے کے لیے اوپر کلک کریں۔';

  @override
  String get yayinlaniyor => 'شائع ہو رہا ہے...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price سکے/مہینہ';
  }

  @override
  String get farkliHesaplaGirisYap =>
      'مختلف اکاؤنٹ کے ساتھ لاگ ان/لاگ آؤٹ کریں۔';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'یہ پیغام بغیر کسی استثناء کے پلیٹ فارم پر موجود تمام صارفین کو بھیجا جائے گا۔ برائے مہربانی احتیاط سے استعمال کریں۔';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'وقت ختم ہو رہا ہے۔ کیا ہمیں سچائی مل جائے گی؟';

  @override
  String get yazarStudyosu1 => 'رائٹر اسٹوڈیو';

  @override
  String get secki => 'انتخاب';

  @override
  String get danismanPlanYaparim => 'کنسلٹنٹ - میں منصوبہ بناتا ہوں۔';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'جب میں کائنات کے آخری کنارے پر کھڑا ہوا تو پیچھے مڑ کر دیکھنے کے لیے کچھ نہیں بچا تھا۔ بس ایک سرگوشی اور ایک چمکتی ہوئی یاد۔';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'وائس میمو اپ لوڈ کی خرابی: $e';
  }

  @override
  String get herTurluSoruVe => 'کسی بھی سوال اور تجاویز کے لیے';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'ہلکی بارش اور لوفی کی تال خاموش کمرے میں قارئین کے ساتھ مطابقت پذیر ہے۔';

  @override
  String get profilCodex1 => '- پروفائل - کوڈیکس';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'میوزک پلے بیک کی خرابی: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'باب کے بارے میں تبصرہ لکھنے کے لیے پڑھنے کی اسکرین کے نیچے تبصرہ کے آئیکن کو تھپتھپائیں۔ آپ اس مخصوص حصے پر براہ راست ان لائن تبصرہ کرنے کے لیے ایک پیراگراف بھی منتخب کر سکتے ہیں۔';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'کل $DateFormat.Hm().format(date)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 آنکھوں کا آرام (بلیو لائٹ فلٹر)';

  @override
  String get podcastTarzi => 'پوڈ کاسٹ انداز';

  @override
  String get tumHikayeler => 'تمام کہانیاں';

  @override
  String get baslangic => 'شروع کریں۔';

  @override
  String get kararAnketiEkle => 'فیصلہ سروے شامل کریں۔';

  @override
  String get buttonInTheBottom =>
      'ایک نئی کہانی بنانے کے لیے نیچے والے مینو میں بٹن کو دبائیں۔ عنوان، کور کی تصویر، زمرہ، ٹیگز اور کردار کی معلومات شامل کریں۔ پھر ان کے درمیان انتخاب کریں۔';

  @override
  String get dileGoreBildirimGonder => 'زبان کے لحاظ سے اطلاع بھیجیں۔';

  @override
  String get anaSayfadaVeyaKesfet =>
      'ہوم پیج پر یا ایکسپلور سیکشن میں کہانی پر کلک کریں۔ کہانی کی تفصیل کے صفحے پر';

  @override
  String get oGeceSokakLambalari2 =>
      'اس رات سٹریٹ لائٹس کبھی نہیں بجیں۔ لیکن اندھیرا پہلے سے زیادہ تیز تھا...';

  @override
  String get interaktif => 'انٹرایکٹو';

  @override
  String get codexYazari => 'کوڈیکس مصنف';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: سوائپس کو پڑھنے میں خرابی (قواعد چیک کریں): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'اس مصنف کو سبسکرائب کر کے، آپ کو خصوصی اقساط، پس پردہ مواد، اور مصنف کمیونٹی کے مراعات تک رسائی حاصل ہوتی ہے۔';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.in گھنٹے پہلے';
  }

  @override
  String get comez => 'نوسکھئیے';

  @override
  String get introduceTuCorreoPara =>
      'tu correo para recibir un enlace de restablecimiento متعارف کروائیں۔';

  @override
  String get dileGoreBildirim => 'زبان کے لحاظ سے اطلاع';

  @override
  String get topluAlimdaBolumUcreti => 'بلک خریداری کے لیے سیکشن فیس';

  @override
  String get fotograf => 'تصویر';

  @override
  String get donusumOrani => 'تبادلوں کی شرح';

  @override
  String get kategoriSecin => 'زمرہ منتخب کریں۔';

  @override
  String get netGelirYazaraKalan => 'خالص آمدنی (مصنف کے لیے باقی)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'آڈیو بیان کے ابواب میں، ایک پریمیم آڈیو پلیئر کھلتا ہے۔ یہ کراوکی طرز ٹیکسٹ ٹریکنگ، ایکویلائزر، بک مارکنگ، اسپیڈ کنٹرول، سلیپ ٹائمر اور ڈاؤن لوڈ جیسی خصوصیات پیش کرتا ہے۔';

  @override
  String get geceOkumalari => 'نائٹ ریڈنگز';

  @override
  String get ahmetYilmaz => 'احمد یلماز';

  @override
  String get anExclusiveBadgeAppears =>
      'آپ کے پروفائل اور تبصروں پر ایک خصوصی بیج ظاہر ہوتا ہے۔';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'یہ کہانی مفت ہے۔ سکے کمانا شروع کرنے کے لیے سیٹنگز میں قیمتوں کے اختیارات کو تبدیل کریں۔';

  @override
  String get kullaniciDuzeltildi => '] صارف نے درست کیا۔';

  @override
  String get buradaHerSeyGorundugunden =>
      'یہاں سب کچھ اس سے بہت مختلف ہے جیسا کہ لگتا ہے...';

  @override
  String get genelBakis => 'جائزہ';

  @override
  String countKisi(int count) {
    return '$count لوگ';
  }

  @override
  String hataE1(Object e) {
    return 'خرابی: $e';
  }

  @override
  String get secenekB => 'آپشن بی';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(؟:کہا|اس نے پوچھا|چلا کر کہا';

  @override
  String get codexCoin1 => '] کوڈیکس کوائن';

  @override
  String get codexCoinsAreThe =>
      'کوڈیکس سکے درون ایپ ورچوئل کرنسی ہیں۔ آپ انہیں بذریعہ کما سکتے ہیں:\\n\\n• روزانہ لاگ ان\\n• کہانیاں پڑھنا\\n• چھوڑنا\\n• کامیابی کے بیجز حاصل کرنا\\n• لیڈر بورڈ پر اعلی درجہ بندی\\n\\nآپ کوائن اسٹور سے گوگل پلے کے ذریعے سکے بھی خرید سکتے ہیں۔';

  @override
  String get yonetDuzenle => 'نظم کریں اور ترمیم کریں۔';

  @override
  String get sonSoruSeninHikyen =>
      'آخری سوال: آپ کی کہانی کیسے ختم ہونی چاہیے؟';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'آپ بٹن دبا کر پڑھنا شروع کر سکتے ہیں۔ آپ ریڈنگ اسکرین پر ٹیکسٹ سائز، فونٹ، لائن اسپیسنگ اور ریڈنگ تھیم (لائٹ، ڈارک، سیپیا، پیپر) تبدیل کر سکتے ہیں۔';

  @override
  String get tamamlandi1 => 'مکمل';

  @override
  String get takipciler => 'پیروکار';

  @override
  String get dugum => 'نوڈ';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'اپنی کہانی لکھنے، کمیونٹی کے ساتھ بات چیت اور مزید بہت کچھ کرنے کے لیے ہمارے ساتھ شامل ہوں۔';

  @override
  String get premiumEserinizBulunmuyor => 'آپ کے پاس پریمیم کام نہیں ہے۔';

  @override
  String get huzun => '#اداسی';

  @override
  String get buyukSavaslarVeZaferler => 'عظیم لڑائیاں اور فتوحات';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [تشخیصی] پروفائل چیک ریپر -> مکمل پروفائل اسکرین لوٹنا';

  @override
  String get takipEt => 'فالو کریں';

  @override
  String get noPremiumStoriesYet => 'ابھی تک کوئی پریمیم کہانیاں نہیں۔';

  @override
  String get turkceTr => 'ترکی (TR)';

  @override
  String get islemler => 'لین دین';

  @override
  String get dengeliOkuma => 'متوازن پڑھنا';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'ماضی کے سائے ہمارا پیچھا کرتے ہیں...';

  @override
  String get ortKalmaSuresi => 'اوسط قیام کی لمبائی';

  @override
  String get kufur1 => 'حلف اٹھانا 1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'سیکشن: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'اس مصنف کو بہتر کہانیاں تیار کرنے اور اس کی مدد کرکے نئی دنیا بنانے میں مدد کریں! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'اپنی شائع شدہ کہانی سے آپ کو لنک کریں۔';

  @override
  String get aktifKullanicilarGorecek => 'فعال (صارفین دیکھیں گے)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders اس حصے میں پڑھتا ہے۔';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - دریافت - کوڈیکس';
  }

  @override
  String get butonunaTiklayin => 'بٹن پر کلک کریں۔';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'میرے پاس ایک بہت بڑا راز ہے آپ کو بتانا... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount لوگ فی الحال آپ کے ساتھ یہ کہانی پڑھ رہے ہیں۔';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - مباحثے - کوڈیکس';
  }

  @override
  String get channelNameOnProfile => 'پروفائل پر چینل کا نام';

  @override
  String initialMessageHatasiE(Object e) {
    return 'ابتدائی پیغام کی خرابی: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'دن کے فعال پڑھنے کے اوقات';

  @override
  String get profilimCodex => 'میرا پروفائل - کوڈیکس';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'پر کلک کرکے، آپ اپنی پڑھی ہوئی تمام کہانیاں، آپ نے چھوڑی ہوئی آخری قسط اور پڑھنے کا وقت دیکھ سکتے ہیں۔';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [تشخیصی] پروفائل چیک ریپر -> مین اسکرین کی واپسی!';

  @override
  String get bunuOkuyanlarSunuDa => 'جو لوگ اسے پڑھتے ہیں وہ بھی پڑھیں';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'ان اعلانات کا نظم کریں جو صارفین کے ایپلیکیشن یا ویب سائٹ کھولنے پر ظاہر ہوتے ہیں، ان کا دورانیہ اور دیکھنے/کلک کی شرحیں یہاں دیکھیں۔';

  @override
  String get banaGercektenGuveniyorMusun =>
      'کیا آپ واقعی مجھ پر بھروسہ کرتے ہیں؟';

  @override
  String get yazaski => 'سمر لو';

  @override
  String get kagit1 => 'کاغذ';

  @override
  String get chaptersWithAudioNarration =>
      'آڈیو بیان کے ساتھ ابواب ایک پریمیم آڈیو پلیئر کھولتے ہیں جس میں کراوکی طرز کے ٹیکسٹ ٹریکنگ، ایک برابری، بک مارکنگ، اسپیڈ کنٹرول، سلیپ ٹائمر اور ڈاؤن لوڈ کے اختیارات شامل ہیں۔';

  @override
  String get isimsizEser => 'بلا عنوان کام';

  @override
  String get henuzHikayeBulunamadi => 'ابھی تک کوئی کہانیاں نہیں ملی';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - دریافت کریں - کوڈیکس';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'آنکھیں بند کرکے جو آواز سنائی دیتی ہے وہ دراصل ماضی کی خاموش چیخ ہے۔';

  @override
  String get kullaniciYok => 'کوئی صارف نہیں!';

  @override
  String get str1824Yas => '18 - 24 سال';

  @override
  String get yorumOrani => 'تبصرہ کی شرح';

  @override
  String get isimsizKitap => 'بے عنوان کتاب';

  @override
  String get muzikJustaudioIleBaslatildi => 'موسیقی کا آغاز just_audio سے ہوا۔';

  @override
  String get terkNoktasi => '🔴 ترک کرنے کا مقام';

  @override
  String get italya => 'اٹلی';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount سکے';
  }

  @override
  String get sistemYapilandirma => 'سسٹم اور کنفیگریشن';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inمنٹ منٹ پہلے';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'آپ اپنے فارغ وقت میں کیا کرتے ہیں؟';

  @override
  String get ara => 'تلاش کریں...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.in گھنٹے پہلے';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned سکے';
  }

  @override
  String get acilisPopupDuyurulari => 'پاپ اپ اعلانات کھولنا';

  @override
  String get zorBirKararVermek =>
      'آپ کو ایک مشکل فیصلہ کرنا ہوگا۔ تم جو بھی کرو۔';

  @override
  String get paylastiginBirSeyiBegendi1 => '] آپ کی شیئر کردہ چیز کو پسند کیا۔';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin => 'اسے محل میں خفیہ دروازہ کھولنے دو';

  @override
  String get sistemMesaji => 'سسٹم کا پیغام';

  @override
  String get codex => 'کوڈیکس ✨';

  @override
  String get hedefDil => 'ہدف کی زبان';

  @override
  String get ozet => 'خلاصہ';

  @override
  String get satislar => 'سیلز';

  @override
  String get odemeler => 'ادائیگیاں';

  @override
  String get magaza => 'اسٹور';

  @override
  String get belirtmekIstemiyorum => 'نہ کہنے کو ترجیح دیں۔';

  @override
  String get sohbetEt => 'گپ شپ';

  @override
  String get begeni => 'پسند';

  @override
  String get yeniYanit => 'نیا جواب';

  @override
  String get konumIzniReddedildi => 'مقام کی اجازت مسترد کر دی گئی۔';

  @override
  String get harikaBirHikayeYaz => 'ایک عظیم کہانی لکھیں!';

  @override
  String get paylas => 'شیئر کریں۔';

  @override
  String get yolunSonuBelirsiz => 'راستے کا اختتام غیر یقینی ہے...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'کمائی، خریداری اور ذمہ داریاں';

  @override
  String get codexWrapped1 => 'کوڈیکس لپیٹ';

  @override
  String get memberAddedSuccessfully => 'ممبر کامیابی کے ساتھ شامل ہو گئے!';

  @override
  String get addMember => 'ممبر شامل کریں۔';

  @override
  String get searchByUsername => 'صارف نام سے تلاش کریں...';

  @override
  String get shareChannel => 'چینل کو شیئر کریں۔';

  @override
  String get addMembers1 => 'ممبرز کو شامل کریں۔';

  @override
  String get editChannel1 => 'چینل میں ترمیم کریں۔';

  @override
  String get deleteChannel => 'چینل کو حذف کریں۔';

  @override
  String get thisActionCannotBeUndone =>
      'اس کارروائی کو کالعدم نہیں کیا جا سکتا';

  @override
  String get deleteChannel1 => 'چینل کو حذف کریں؟';

  @override
  String get leaveChannel => 'چینل چھوڑ دیں۔';

  @override
  String get youWillNoLongerReceiveMessages =>
      'آپ کو مزید پیغامات موصول نہیں ہوں گے۔';

  @override
  String get leaveChannel1 => 'چینل چھوڑیں؟';

  @override
  String get inviteOthersToJoin => 'دوسروں کو بھی شامل ہونے کی دعوت دیں۔';

  @override
  String get channelId => 'چینل آئی ڈی';

  @override
  String get channelIdCopiedToClipboard => 'چینل ID کلپ بورڈ پر کاپی ہو گئی۔';

  @override
  String get channelOwner => 'چینل کا مالک';

  @override
  String get roomManagement => 'کمرے کا انتظام';

  @override
  String get changePassword1 => 'پاس ورڈ تبدیل کریں۔';

  @override
  String get detayPaneli => 'تفصیلی پینل';

  @override
  String get dilLanguage => 'زبان';

  @override
  String get hedefDil1 => 'حدف دل:';

  @override
  String get sistemiOnar => 'مرمت کا نظام';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'قارئین کو اپنی طرف متوجہ کرنے کے لیے ایک شاندار جملہ یا اقتباس لکھیں۔';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'آپ ایک مختصر ذیلی عنوان یا سیاق و سباق شامل کر سکتے ہیں۔';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'ایک حسب ضرورت پس منظر کی تصویر اپ لوڈ کریں یا رنگین میلان کو حسب ضرورت بنائیں۔';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'اپنی کہانی کو ایک شاندار نام دیں۔';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'میرے پاس اس کہانی کے کاپی رائٹ ہیں۔';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'یہ کہانی بالغوں کے مواد پر مشتمل ہے۔';

  @override
  String get codexOriginals1 => 'کوڈیکس اوریجنلز';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'کمیونٹی کی طرف سے سب سے زیادہ پڑھی اور زیر بحث کہانیاں';

  @override
  String get enCokOkunan10Hikaye =>
      'سرفہرست 10 سب سے زیادہ پڑھی جانے والی کہانیاں';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'جادو، ایڈونچر، اسکول اور عمیق کائنات';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'اعلیٰ درجہ کے، چھپے ہوئے جواہرات دریافت ہونے کے منتظر ہیں۔';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'اپنے اکاؤنٹ کی سیکیورٹی اور صارف کی ترجیحات کا نظم کریں۔';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'اپنے کاموں سے کمائیں، اپنے مصنف کی حیثیت کو اپ گریڈ کریں اور ایونٹس میں شامل ہوں۔';

  @override
  String get toplulukEtkinlikler => 'کمیونٹی اور واقعات';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'پلیٹ فارم کے قواعد، استعمال کی شرائط اور رازداری کی پالیسیاں۔';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'سسٹم مینجمنٹ، اعتدال، فنانس اور شوکیس ٹولز تک رسائی حاصل کریں۔';

  @override
  String get kutuphane => 'لائبریری';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'ایک ناول یا کہانی افسانہ بنائیں';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'یہ چینل درون ایپ الرٹس کے لیے ہے۔';

  @override
  String get codexPremium1 => 'کوڈیکس پریمیم';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'آلہ کی زبان کی بنیاد پر ایموجی اطلاعات بھیجتا ہے۔';

  @override
  String get addPeopleToRoom => 'لوگوں کو کمرے میں شامل کریں۔';

  @override
  String get searchMembers1 => 'اراکین کو تلاش کریں۔';

  @override
  String get noAccessibleMembersFound => 'کوئی قابل رسائی ممبر نہیں ملا۔';

  @override
  String get roomName => 'کمرے کا نام';

  @override
  String get categoryName => 'زمرہ کا نام';

  @override
  String get voiceRoomFree => 'وائس روم (مفت)';

  @override
  String get imageUrlOptional => 'تصویری URL (اختیاری)';

  @override
  String get perdePitch => 'پچ';

  @override
  String get syncStats => 'مطابقت پذیری کے اعدادوشمار';

  @override
  String get shareToChannel => 'چینل پر شیئر کریں۔';

  @override
  String commentCountYorum(int count) {
    return '$count تبصرے';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories کہانیاں • $stories پیروکار';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — کوڈیکس کے ساتھ تخلیق کیا گیا۔';
  }

  @override
  String priceCoinAy(String price) {
    return '$price سکے/مہینہ';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes منٹ';
  }

  @override
  String wordCountKelime(int count) {
    return '$count الفاظ';
  }

  @override
  String durumStatus(String status) {
    return 'حالت: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'لوگو کا سائز: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'تاریخ: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'ایک ٹیگ ٹائپ کریں اور انٹر دبائیں۔';

  @override
  String get karakterAdiYazipEnterBasin =>
      'کریکٹر کا نام ٹائپ کریں اور انٹر دبائیں۔';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'خصوصی سیریز آپ صرف کوڈیکس پر پڑھ سکتے ہیں۔';

  @override
  String codexWrappedYear(String year) {
    return 'کوڈیکس لپیٹ دیا گیا $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 کوڈیکس لپیٹ دیا گیا $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle - $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'مارکر $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'میں $name ہوں! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ سسٹم کی مرمت: $result';
  }

  @override
  String get varsayilan => 'ڈیفالٹ';

  @override
  String get ornBolum4tenDiyalog =>
      'مثال کے طور پر، باب 4 سے ایک ناقابل فراموش مکالمہ...';

  @override
  String get profilFotografiSubtitle =>
      'سرکلر اوتار جو آپ کی کہانیوں اور تبصروں میں ظاہر ہوگا۔';

  @override
  String get kapakFotografiSubtitle =>
      'آپ کے پروفائل کے اوپری حصے میں ظاہر ہونے کے لیے وسیع بصری۔ تجویز کردہ: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName نے آپ کو باب \"$senderName\" تحفے میں دیا!';
  }

  @override
  String get birOkur => 'ایک قاری';

  @override
  String get codysStudyo => 'کوڈی اسٹوڈیو';

  @override
  String get yeniCodysTeaserOlustur => 'کوڈی کا نیا ٹیزر بنائیں';

  @override
  String get codysYayinla => 'کوڈی کو شائع کریں۔';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'ایکسپلور پر کوڈی کا ٹیزر شائع کریں۔';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. کہانی کا تعلق (اختیاری)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'اپنے کوڈی کے ٹیزر کو اپنی شائع شدہ کہانیوں میں سے ایک سے لنک کریں۔';

  @override
  String get alintiTeaserMetni => '2. اقتباس اور ٹیزر ٹیکسٹ';

  @override
  String get yazarNotuAciklama => '3. مصنف کا نوٹ / تفصیل (اختیاری)';

  @override
  String get gorselDegradeTasarimi => '4. بصری اور تدریجی ڈیزائن';

  @override
  String get bagimsizCodys => 'آزاد کوڈی کی';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'آپ کے پاس کوئی شائع شدہ کہانیاں نہیں ہیں۔ آپ کوڈی کو آزادانہ طور پر بھی شائع کر سکتے ہیں۔';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'کوڈی کا اشتراک کرنے کے لیے آپ کو لاگ ان کرنا ہوگا۔';

  @override
  String get codysBasariylaYayinlandi => 'کوڈی کامیابی کے ساتھ شائع ہوا! 🎉';

  @override
  String get codysOlusturCodex => 'کوڈیز - کوڈیکس بنائیں';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'کیا آپ واقعی نوڈ \"$title\" کو حذف کرنا چاہتے ہیں؟';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" کو حذف کر دیا گیا۔';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'کوڈیکس ایپ پر یہ حیرت انگیز انٹرایکٹو کہانی پڑھیں: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'قارئین کو موہ لینے کے لیے ایک مختصر تفصیل لکھیں۔ یہ آپ کی کہانی کا نمائشی متن ہے...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'پاس ورڈ نہیں بنایا جا سکا: $error';
  }

  @override
  String get buradanBaslaUst => '1. یہاں شروع کریں۔';

  @override
  String get hikayeSonuUst => 'کہانی کا اختتام';

  @override
  String get kararNoktasiUst => 'فیصلہ کن نقطہ';

  @override
  String get son => 'ختم';

  @override
  String get eksik => 'لاپتہ';

  @override
  String get baslikZorunlu => 'عنوان *';

  @override
  String get kategoriZorunlu => 'زمرہ *';

  @override
  String get dilZorunlu => 'زبان *';

  @override
  String get hedefKitle => 'سامعین کو ہدف بنائیں';

  @override
  String get kapakResmiUst => 'کور امیج';

  @override
  String get orijinal => 'اصل';

  @override
  String get isimsizHikaye => 'بلا عنوان کہانی';

  @override
  String get azOnce => 'ابھی ابھی';

  @override
  String get begen => 'پسند';

  @override
  String get yorum => 'تبصرہ';

  @override
  String get hediye => 'تحفہ';

  @override
  String get geri => 'پیچھے';

  @override
  String get yetiskin => 'بالغ';

  @override
  String get karakterler => 'کردار';

  @override
  String get evet => 'جی ہاں';

  @override
  String get hayir => 'نہیں';

  @override
  String get genel => 'جنرل';

  @override
  String get detaylar => 'تفصیلات';

  @override
  String get ayarlar => 'ترتیبات';

  @override
  String get yeniHikayeOlustur => 'نئی کہانی بنائیں';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'اپنی کہانی کی بنیادی معلومات کی وضاحت کریں۔';

  @override
  String get anonim => 'گمنام';

  @override
  String get bolumlerUpper => 'ابواب';

  @override
  String get yazarUpper => 'مصنف';

  @override
  String get yorumlarUpper => 'تبصرے';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'انٹرایکٹو';

  @override
  String get goruntulenmeStat => 'مناظر';

  @override
  String get begeniStat => 'پسند کرتا ہے۔';

  @override
  String get yorumStat => 'تبصرے';

  @override
  String get kelimeStat => 'الفاظ';

  @override
  String get okumaStat => 'پڑھنے کا وقت';

  @override
  String get yayinTarihiLabel => 'اشاعت کی تاریخ';

  @override
  String get durumLabel => 'حیثیت';

  @override
  String get dilLabel => 'زبان';

  @override
  String get telifLabel => 'کاپی رائٹ';

  @override
  String get hedefKitleLabel => 'ہدفی سامعین';

  @override
  String get kelimeSuffix => 'الفاظ';

  @override
  String get dakikaSuffix => 'منٹ';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return 'باب $number';
  }

  @override
  String get badgeOriginal => 'اصل';

  @override
  String get readsCountSuffix => 'پڑھتا ہے۔';

  @override
  String get likesCountSuffix => 'پسند کرتا ہے۔';

  @override
  String get collectionNightReadsTitle => 'نائٹ ریڈز';

  @override
  String get collectionNightReadsSubtitle =>
      'سونے سے پہلے عمیق اسرار اور سنسنی خیز کہانیاں';

  @override
  String get collectionEpicWorldsTitle => 'ایپک ورلڈز';

  @override
  String get collectionEpicWorldsSubtitle =>
      'جادوئی سلطنتیں، ڈریگن اور افسانوی سفر';

  @override
  String get collectionHeartbeatTitle => 'دل کی دھڑکن';

  @override
  String get collectionHeartbeatSubtitle =>
      'پرجوش رومانس، ناقابل فراموش ملاقاتیں، اور شدید جذبات';

  @override
  String get tagTrailers => '🎬 ٹریلرز';

  @override
  String get tagAudio => '🎙️ آڈیو';

  @override
  String get tagNewDiscoveries => '✨ نئی دریافتیں۔';

  @override
  String get startCodysFeed => 'کوڈی کی فیڈ شروع کریں۔';

  @override
  String get firstChapter => 'باب 1';

  @override
  String get untitledBook => 'بے عنوان کتاب';

  @override
  String get tagGlobal => 'عالمی';

  @override
  String get enYeni => 'تازہ ترین';

  @override
  String get sonuc => 'نتائج';

  @override
  String get aboutUs => 'ہمارے بارے میں';

  @override
  String get rules => 'کمیونٹی کے قوانین';

  @override
  String get contact => 'رابطہ اور تعاون';

  @override
  String get legalNotice => 'قانونی نوٹس';

  @override
  String get aboutUsTitle => 'کوڈیکس کے بارے میں';

  @override
  String get aboutUsContent =>
      'کوڈیکس میں خوش آمدید - ڈیجیٹل کہانی سنانے کا مستقبل\n\n1. ہم کون ہیں۔\nCodex ایک اگلی نسل کا انٹرایکٹو کہانی پڑھنے اور تخلیقی تحریری پلیٹ فارم ہے جو دنیا بھر کے قارئین اور مصنفین کے لیے ڈیزائن کیا گیا ہے۔ ہم عمیق بصری ڈیزائن، برانچ پر مبنی بیانیہ انتخاب میکینکس، کمیونٹی ڈسکشنز، اور تخلیق کار منیٹائزیشن کو ویب، iOS، اور اینڈرائیڈ پر دستیاب ایک ہموار کراس پلیٹ فارم کے تجربے میں ملاتے ہیں۔\n\n2. انٹرایکٹو پڑھنے کا تجربہ\n- قارئین کے انتخاب: اہم جنکشن پوائنٹس پر اسٹوری لائن کی شکل دیں اور متبادل اختتام کو تلاش کریں۔\n- کوڈی شارٹ کوٹس: اپنی مرضی کے مطابق گریڈینٹ کارڈز کے ساتھ تیار کردہ دلکش کہانی کے لمحات، اقتباسات، اور ٹیزرز دریافت کریں۔\n- آڈیو اور بیان: بھرپور بیانیہ آڈیو اور عمیق ساؤنڈ ٹریک پلے بیک کے ساتھ کہانیاں سنیں۔\n- لائیو مباحثے اور ان لائن تبصرے: ساتھی قارئین کے ساتھ باب کے پیراگراف کے اندر ہی رابطہ کریں۔\n\n3. مصنفین اور تخلیق کاروں کے لیے\n- تخلیق کار منیٹائزیشن: پریمیم چیپٹر لاکس، ریڈر ٹِپنگ، اور مصنف کی خصوصی سبسکرپشنز کے ذریعے اپنی کہانیوں سے آمدنی حاصل کریں۔\n- تخلیق کار اسٹوڈیو: کہانیوں کا مسودہ بنائیں، کریکٹر شیٹس کا نظم کریں، برانچ نوڈس سیٹ کریں، تجزیات کو ٹریک کریں، اور باب کو غیر مقفل قیمتوں کو اپنی مرضی کے مطابق بنائیں۔\n- تصدیق شدہ مصنف کے بیجز: ساکھ بنائیں، ٹرینڈنگ بل بورڈز پر دریافت کی اہلیت حاصل کریں، اور آمدنی براہ راست اپنے بینک اکاؤنٹ میں نکالیں۔\n\n4. عالمی رسائی\nکوڈیکس کو 60 عالمی زبانوں میں فوری ترجمہ اور جوابی ویب ڈیزائن کے ساتھ مقامی بنایا گیا ہے، جو ہر براعظم میں کہانی سنانے والوں اور قارئین کو بااختیار بناتا ہے۔\n\nمشن: ہر آواز کو اپنی کہانی سنانے کے لیے بااختیار بنانا اور قارئین کو لامحدود عمیق دنیا فراہم کرنا۔';

  @override
  String get communityRulesTitle => 'کمیونٹی کے رہنما خطوط اور مواد کے قواعد';

  @override
  String get communityRulesContent =>
      'کوڈیکس کمیونٹی گائیڈلائنز اور مواد کی پالیسیاں\nآخری اپ ڈیٹ: 2026\n\n1. احترام اور حفاظت\nکوڈیکس تخلیقی اظہار کے لیے ایک خوش آئند کمیونٹی ہے۔ ہم اس کے لیے صفر رواداری برقرار رکھتے ہیں:\n- ہراساں کرنا، دھونس، دھمکیاں، یا نفرت انگیز تقریر نسل، نسل، مذہب، معذوری، جنس، یا جنسی رجحان کو نشانہ بنانا۔\n- Doxxing، نجی ذاتی تفصیلات کا اشتراک، یا دوسرے افراد یا تخلیق کاروں کی نقالی کرنا۔\n\n2. دانشورانہ املاک اور اصل کام\n- آپ کوڈیکس پر شائع ہونے والی اصل کہانیوں کے لیے اپنے دانشورانہ املاک کے حقوق کا 100% برقرار رکھتے ہیں۔\n- سرقہ، نقل کرنا، واضح اجازت کے بغیر ترجمہ کرنا، یا کاپی رائٹ شدہ کاموں کو اپ لوڈ کرنا سختی سے ممنوع ہے۔\n- دوبارہ کاپی رائٹ کی خلاف ورزی کے نتیجے میں اکاؤنٹ کی مستقل معطلی اور مواد کو ہٹا دیا جائے گا۔\n\n3. بالغ اور حساس مواد\n- بالغ موضوعات (تشدد، واضح رومانس، نفسیاتی تھرلرز) پر مشتمل کہانیوں کو اشاعت پر 18+ بالغ لیبل کے ساتھ مناسب طریقے سے ٹیگ کیا جانا چاہیے۔\n- بغیر لیبل والا واضح مواد یا نابالغوں کو نقصان پہنچانے والے مواد کو فوری طور پر مستقل طور پر حذف کر دیا جائے گا۔\n\n4. منصفانہ استعمال اور کمیونٹی کنڈکٹ\n- تبصرے کے سیکشنز، ڈسکشن بورڈز، یا پروموشنل لنکس یا غیر متعلقہ مواد کے ساتھ پڑھنے کی فہرستیں سپیم نہ کریں۔\n- پڑھنے کے میٹرکس میں ہیرا پھیری، مصنوعی ووٹ بڑھانے، یا بوٹنگ اکاؤنٹس پر سختی سے پابندی ہے۔';

  @override
  String get contactUsTitle => 'رابطہ اور امدادی مرکز';

  @override
  String get contactUsContent =>
      'مدد کی ضرورت ہے یا سوالات ہیں؟ ہم آپ کے لیے حاضر ہیں۔\n\n1. آفیشل سپورٹ ای میل\nتکنیکی مدد، اکاؤنٹ کی پوچھ گچھ، ادائیگی/والٹ کے سوالات، یا عمومی تاثرات کے لیے:\n- ای میل: hello@codexstories.com\n- عام ردعمل کا وقت: 24-48 کاروباری گھنٹوں کے اندر۔\n\n2. مصنف اور تصدیق کی حمایت\nاگر آپ تصدیق شدہ بیج اسٹیٹس، سبسکرپشن ریونیو پارٹنرشپ، یا کنٹریکٹ انکوائریوں کے لیے درخواست دینے والے مصنف ہیں:\n- سبجیکٹ لائن کا سابقہ: [مصنف کی حمایت] یا [تصدیق کی درخواست]\n- اس پر بھیجیں: hello@codexstories.com\n\n3. کاپی رائٹ اور DMCA کے نوٹسز\nاگر آپ کو یقین ہے کہ کوڈیکس پر موجود مواد آپ کے حق اشاعت کی خلاف ورزی کرتا ہے، تو براہ کرم فراہم کریں:\n- کاپی رائٹ والے کام کی شناخت۔\n- خلاف ورزی کرنے والے مواد کا URL/لنک۔\n- ملکیت کا ثبوت اور رابطے کی معلومات۔\n- اس پر بھیجیں: hello@codexstories.com مضمون کے ساتھ [DMCA نوٹس]۔\n\n4. سماجی اور برادری\nپلیٹ فارم اپ ڈیٹس، تحریری مقابلوں، اور پڑھنے کے چیلنجز کے لیے ہمارے آفیشل چینلز کو فالو کریں۔';

  @override
  String get legalDisclosureFullContent =>
      'قانونی معلومات، منیٹائزیشن پالیسی اور ڈس کلیمر\nآخری اپ ڈیٹ: 2026\n\n1. ڈیجیٹل سکے کی معیشت\n- Codex کے اندر خریدے گئے سکے ورچوئل درون ایپ سامان ہیں جو خصوصی طور پر پریمیم چیپٹرز، ٹپ مصنفین، اور خصوصی مواد تک رسائی کے لیے استعمال ہوتے ہیں۔\n- ورچوئل کوائنز میں کوئی نقد رقم کے مساوی نہیں ہے اور اسے پلیٹ فارم سے باہر واپس یا منتقل نہیں کیا جا سکتا۔\n\n2. مصنف کی کمائی اور واپسی\n- تصدیق شدہ مصنفین جو مقفل ابواب، سبسکرائبر پاسز، اور ٹپس کے ذریعے سکے کماتے ہیں وہ رائٹر والیٹ کے ذریعے فیاٹ ادائیگی کی درخواست کر سکتے ہیں۔\n- ادائیگی کی درخواستیں کم از کم واپسی کی حد، معیاری پروسیسنگ کی تصدیق، اور علاقائی ٹیکس کے ضوابط سے مشروط ہیں۔\n\n3. پلیٹ فارم فیس اور آپریٹنگ لاگت\n- کوڈیکس سرور کے بنیادی ڈھانچے، کلاؤڈ ڈیٹا اسٹوریج، ادائیگی کے پروسیسر کمیشن، اور مسلسل فیچر کی دیکھ بھال کے لیے ایک معیاری پلیٹ فارم فیس برقرار رکھتا ہے۔\n\n4. ذمہ داری کی تردید\n- تمام صارف کی تخلیق کردہ کہانیاں، تبصرے، اور مباحثے صرف ان کے متعلقہ مصنفین کے خیالات کی نمائندگی کرتے ہیں۔\n- کوڈیکس اس بات کی ضمانت نہیں دیتا ہے کہ سروس بلاتعطل یا غلطی سے پاک ہوگی، لیکن زیادہ سے زیادہ بھروسے اور ڈیٹا کی سالمیت کے لیے کوشاں ہے۔';

  @override
  String get webGuestBannerText =>
      'براہ کرم کوڈیکس پر کہانیاں اور ابواب پڑھنے کے لیے لاگ ان کریں۔';

  @override
  String get storyPricingSettings => 'کہانی کی قیمتوں کی ترتیبات';

  @override
  String get manageStory => 'انتظام کریں۔';

  @override
  String get notificationsSeoDesc => 'کوڈیکس نوٹیفیکیشنز اور فیڈ بیک سینٹر۔';

  @override
  String get notificationsSubtitle =>
      'آپ کی کہانیوں، پڑھنے کے تعاملات، اور کمیونٹی کے اعلانات پر سرگرمی';

  @override
  String get markAllReadSuccess =>
      'تمام اطلاعات کو پڑھا ہوا نشان زد کیا گیا ہے۔';

  @override
  String get supportAndFeedback => 'سپورٹ اور فیڈ بیک';

  @override
  String get noNotificationsYet => 'ابھی تک کوئی اطلاع نہیں ہے۔';

  @override
  String get contactCodexTeam => 'کوڈیکس ٹیم سے رابطہ کریں۔';

  @override
  String get contactCodexTeamDesc =>
      'اپنے تاثرات، فیچر آئیڈیاز، یا تکنیکی مسائل ہمارے ساتھ شیئر کریں۔';

  @override
  String get feedbackSentSuccess =>
      'آپ کی رائے کامیابی کے ساتھ بھیج دی گئی ہے۔ شکریہ!';

  @override
  String get loginToViewNotifications =>
      'اپنی اطلاعات دیکھنے کے لیے لاگ ان کریں۔';

  @override
  String get leaderboardSeoDesc =>
      'کوڈیکس لیڈر بورڈ: ٹاپ رینکنگ رائٹرز، ٹرینڈنگ ورکس، اور سب سے زیادہ فعال قارئین۔';

  @override
  String get leaderboardSubtitle =>
      'اعلی درجے کے مصنفین، رجحان ساز کام، اور Codex پر سب سے زیادہ فعال قارئین';

  @override
  String get metricReads => 'پڑھتا ہے۔';

  @override
  String get liste => 'فہرست';

  @override
  String get alinti => 'اقتباس';

  @override
  String get kategorilerVeKanallar => 'زمرہ جات اور چینلز';

  @override
  String get tartismaBaslatAciklama =>
      'کمیونٹی کے ساتھ اپنے خیالات کا اشتراک کریں، سوالات پوچھیں یا نظریات پر تبادلہ خیال کریں۔';

  @override
  String get reklamKoduHtmlScript =>
      'اشتھاراتی کوڈ (HTML / Script / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'جلدی سے شائع کرنے کے لیے';

  @override
  String get gundemdekiKonular => 'رجحان ساز موضوعات';

  @override
  String get ilkTartismayiSenBaslat =>
      'یہاں ابھی تک کوئی عنوان نہیں کھولا گیا ہے۔ بحث شروع کرنے والے پہلے بنیں!';

  @override
  String get etiketEkleHint =>
      'ٹیگز شامل کریں (مثال کے طور پر #fantasy، # کردار)...';

  @override
  String get tartismaIcerigi => 'بحث کا مواد';

  @override
  String get hikayeBagla => 'کہانی منسلک کریں۔';

  @override
  String get reklamKoduHint =>
      'اپنا <script>...</script> یا <ins class=\'adsbygoogle\'>...</ins> کوڈ یہاں چسپاں کریں۔';

  @override
  String get inceleDetay => 'دریافت کریں۔';

  @override
  String get sohbetlerdeAra => 'چیٹس میں تلاش کریں...';

  @override
  String get bannerBaslik => 'بینر کا عنوان';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'پوری ویب سائٹ پر مقامی اور اسکرپٹ اشتہار کی جگہوں کو فعال کرتا ہے۔';

  @override
  String get saatOnce => 'گھنٹے پہلے';

  @override
  String get lutfenBirBaslikGirin => 'براہ کرم ایک عنوان درج کریں۔';

  @override
  String get sponsorlu => 'سپانسر شدہ';

  @override
  String get sponsorluIcerik => 'سپانسر شدہ مواد';

  @override
  String get gorsel => 'تصویر';

  @override
  String get kanallardaAra => 'چینلز میں تلاش کریں...';

  @override
  String get sen => 'آپ';

  @override
  String get tartismaBasariylaOlusturuldu => 'بحث کامیابی کے ساتھ شائع ہوئی!';

  @override
  String get oku => 'پڑھیں';

  @override
  String get tartismaIcerikHint =>
      'آپ کے کیا خیالات ہیں؟ تفصیلات یہاں لکھیں...';

  @override
  String get hikayeSec => 'ایک کہانی منتخب کریں۔';

  @override
  String get tartismaBasligiHint =>
      'مرکزی موضوع کا خلاصہ کرتے ہوئے ایک زبردست عنوان لکھیں...';

  @override
  String get sponsorluIcerikAciklama =>
      'ہماری کمیونٹی کے لیے تیار کردہ تجاویز اور پبلشر کے اعلانات۔';

  @override
  String get baglantiPanoyaKopyalandi => 'لنک کلپ بورڈ پر کاپی ہو گیا!';

  @override
  String get haftaninYazarlari => 'ہفتہ کے مصنفین';

  @override
  String get egik => 'ترچھا';

  @override
  String get birHataOlustu => 'ایک خرابی پیش آگئی';

  @override
  String get teoriVeInceleme => 'نظریہ اور جائزہ';

  @override
  String get yenile => 'ریفریش کریں۔';

  @override
  String get gorselEkle => 'تصویر شامل کریں۔';

  @override
  String get ayarlarBasariylaKaydedildi =>
      'ترتیبات کامیابی کے ساتھ محفوظ ہو گئیں!';

  @override
  String get lutfenBirIcerikGirin => 'براہ کرم بحث کا مواد درج کریں۔';

  @override
  String get yazarlarYukleniyor => 'مصنفین کو لوڈ کیا جا رہا ہے...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'کسٹم اسپانسر / پروموشن بینر کی ترتیبات';

  @override
  String get sonucBulunamadi => 'کوئی نتیجہ نہیں ملا';

  @override
  String get ornekBannerAciklama =>
      'مثال کے طور پر: ابھی ہماری نئی فنتاسی سیریز دریافت کریں!';

  @override
  String get yeniBirTartismaBaslat => 'ایک نئی بحث شروع کریں۔';

  @override
  String get iptal => 'منسوخ کریں۔';

  @override
  String get dakikaOnce => 'منٹ پہلے';

  @override
  String get mesajlar => 'پیغامات';

  @override
  String get toplulukKurallariKisa =>
      'قابل احترام زبان استعمال کریں، بگاڑنے والوں کے بارے میں خبردار کریں، اور کاپی رائٹ کا احترام کریں۔';

  @override
  String get ornekBannerBaslik => 'مثال کے طور پر: ہفتہ کی نمایاں کتاب';

  @override
  String get birKanalSecin => 'ایک چینل منتخب کریں۔';

  @override
  String get reklamAyarlariniKaydet => 'اشتہار کی ترتیبات کو محفوظ کریں۔';

  @override
  String get bannerHedefBaglanti => 'بینر ٹارگٹ لنک (URL)';

  @override
  String get kanallar => 'چینلز';

  @override
  String get reklamlariEtkinlestir => 'اشتہارات کو فعال کریں۔';

  @override
  String get tartismaBasligi => 'بحث کا عنوان';

  @override
  String get kalin => 'بولڈ';

  @override
  String get hikayeAraHint => 'کہانی کا عنوان یا مصنف تلاش کریں...';

  @override
  String get bagliHikaye => 'منسلک کہانی';

  @override
  String get yeniBirSohbetBaslatin =>
      'کسی قاری یا مصنف کے ساتھ چیٹنگ شروع کرنے کے لیے نیا پیغام بٹن تلاش کریں یا استعمال کریں۔';

  @override
  String get tartismayiYayinla => 'بحث شائع کریں۔';

  @override
  String get profil => 'پروفائل';

  @override
  String get yazarlikTavsiyesi => 'لکھنے کا مشورہ';

  @override
  String get kod => 'کوڈ';

  @override
  String get reklamYonetimi => 'اشتہار کا انتظام';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'کمیونٹی کے ساتھ اپنے خیالات، نظریات یا سوالات کا اشتراک کریں...';

  @override
  String get reklamYonetimiAciklama =>
      'پوری ویب سائٹ پر اشتہار اور اسپانسر کی جگہیں ترتیب دیں۔';

  @override
  String get toplulukKurallari => 'کمیونٹی گائیڈ لائنز';

  @override
  String get hikayeHakkinda => 'کہانی کے بارے میں';

  @override
  String get bannerAciklama => 'بینر کی تفصیل';

  @override
  String get bannerGorselUrl => 'بینر کی تصویر کا URL';

  @override
  String get direktMesajlar => 'براہ راست پیغامات';

  @override
  String get kesfet => 'دریافت کریں۔';

  @override
  String get birSohbetSecin => 'ایک چیٹ منتخب کریں۔';

  @override
  String get pulseSixtyLanguagesLiterature => '60 زبانوں میں ادب';

  @override
  String get pulseAudioStoriesAndNarration => 'آڈیو کہانیاں اور بیان';

  @override
  String get pulseInteractiveAndCoAuthored => 'انٹرایکٹو اور کثیر المصنفین';

  @override
  String get pulseWriterAndReaderClubs => 'مصنفین اور قارئین کے کلب';

  @override
  String get appleSignInAdminTitle => 'Apple کے ساتھ سائن ان کریں';

  @override
  String get appleSignInAdminSubtitle =>
      'ویب اور موبائل صارفین کے لیے Apple کے ساتھ سائن ان کا اختیار دکھائیں یا چھپائیں۔';

  @override
  String get secureAuthNote =>
      'محفوظ اور خفیہ کردہ لاگ ان • آپ کی رازداری محفوظ ہے';

  @override
  String get kitapKulubu => 'بک کلب';

  @override
  String get yazarlikTavsiyeleri => 'لکھنے کے مشورے';

  @override
  String get karakterAnalizi => 'کردار کا تجزیہ';

  @override
  String get evrenTasarimi => 'دنیا کی تعمیر';

  @override
  String get sesliHikayeler => 'آڈیو کہانیاں';

  @override
  String get codexUyesi => 'Codex ممبر';

  @override
  String get tartisma => 'بحث';

  @override
  String get tumAkis => 'تمام فیڈز';

  @override
  String get populerVeTrend => 'مقبول اور رجحان ساز';

  @override
  String get benimBasliklarim => 'میرے موضوعات';

  @override
  String get okur => 'قاری';

  @override
  String get anladim => 'سمجھ گیا';

  @override
  String get baglantiyiKopyala => 'لنک کاپی کریں';

  @override
  String get tartisBaglantiKopyalandi => 'بحث کا لنک کلپ بورڈ پر کاپی ہو گیا!';

  @override
  String get buYorumuSilmekIstediginize =>
      'کیا آپ واقعی یہ تبصرہ حذف کرنا چاہتے ہیں؟';

  @override
  String get yorumuSil => 'تبصرہ حذف کریں';

  @override
  String get userProfileNotFoundDesc =>
      'آپ جس صارف کا پروفائل تلاش کر رہے ہیں وہ موجود نہیں ہے یا حذف کر دیا گیا ہے۔';

  @override
  String get accountDeleted => 'اکاؤنٹ حذف ہو گیا';

  @override
  String get accountDeletedDesc =>
      'اس صارف نے اپنا اکاؤنٹ حذف کر دیا ہے یا اکاؤنٹ اب فعال نہیں ہے۔';

  @override
  String get yazaraAboneOl => 'مصنف کو سبسکرائب کریں';

  @override
  String get jetonPaketleri => 'سکے کے پیکجز';

  @override
  String get codyBaglantisiKopyalandi => 'Cody\'s لنک کلپ بورڈ پر کاپی ہو گیا!';

  @override
  String get seckinIcerik => 'پریمیم مواد';

  @override
  String get yazarProfilineGit => 'پروفائل پر جائیں';

  @override
  String get kayitliKitaplar => 'محفوظ شدہ کہانیاں';

  @override
  String get kutuphanemdeAraHint => 'لائبریری میں تلاش کریں (عنوان، مصنف)...';

  @override
  String get sonEklenenler => 'حال ہی میں شامل کیا گیا';

  @override
  String get sonOkunanlar => 'حال ہی میں پڑھا گیا';

  @override
  String get dilVeBolge => 'زبان اور علاقہ';

  @override
  String get gorselIipucu => 'تصویر کا مشورہ';

  @override
  String get galeriyiAc => 'گیلری کھولیں';

  @override
  String get versiyon => 'ورژن';

  @override
  String get bugunKatildin => 'آج شامل ہوا';

  @override
  String get bugunKatildi => 'آج شامل ہوا';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'آپ نے ابھی تک کسی مصنف کو سبسکرائب نہیں کیا ہے۔';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'آپ اپنے پسندیدہ مصنفین کی حمایت کے لیے ان کو سبسکرائب کر سکتے ہیں۔';

  @override
  String get toplamAbonelik => 'کل سبسکرپشنز';

  @override
  String get sizeOzelAvantajlar => 'آپ کے خصوصی فوائد:';

  @override
  String get bolumOkundu => 'ابواب پڑھے گئے';

  @override
  String get kararSorusu => 'فیصلے کا سوال';

  @override
  String get kararSorusuOrnek => 'مثال: کیا سارہ کو دروازہ کھولنا چاہیے؟';

  @override
  String get henuzAbonenizBulunmuyor =>
      'آپ کے پاس ابھی تک کوئی سبسکرائبر نہیں ہے۔';

  @override
  String get satinAlAction => 'خریدیں';

  @override
  String get tumunuSatinAl => 'تمام ابواب خریدیں';

  @override
  String get tumBolumleriTekSeferdeAc => 'تمام ابواب ایک ساتھ انلاک کریں';

  @override
  String get tumBolumlerAcildi => 'تمام ابواب انلاک ہو گئے! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'قیمتیں کامیابی سے اپ ڈیٹ ہو گئیں! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'ابواب اور بلک انلاکنگ کی قیمتیں مقرر کریں';

  @override
  String get yetersizBakiyeHata => 'ناکافی بیلنس یا کوئی خرابی پیش آگئی۔';

  @override
  String get readAction => 'پڑھیں';

  @override
  String get inceleAction => 'دیکھیں';

  @override
  String get yeniListeOlustur => 'نئی فہرست بنائیں';

  @override
  String get koleksiyonOlusturuldu => 'مجموعہ بن گیا!';

  @override
  String get listeyiSil => 'فہرست حذف کریں';

  @override
  String get listeSilindi => 'فہرست حذف ہو گئی۔';

  @override
  String get inLibrary => 'لائبریری میں';

  @override
  String get addToLibrary => 'لائبریری میں شامل کریں';

  @override
  String get harikaExclamation => 'بہت خوب!';

  @override
  String get abonelereSunulanAvantajlar => 'سبسکرائبرز کے لیے فوائد:';

  @override
  String get toplamAbone => 'کل سبسکرائبرز';

  @override
  String get communityNewsHeadline => 'کمیونٹی پلس';

  @override
  String get communityLiveBadge => 'براہ راست';

  @override
  String communityUserJoined(String name) {
    return '$name Codex میں شامل ہو گئے! خوش آمدید! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name نے اپنی پہلی کتاب شائع کی: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name نے ایک نئی کہانی شیئر کی: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» اب ٹرینڈ کر رہی ہے! 🔥';
  }

  @override
  String get communityJustNow => 'ابھی ابھی';

  @override
  String get communityViewAction => 'دیکھیں';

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
  String get exploreSubtitle => 'کہانیاں، کائناتیں اور مصنفین دریافت کریں';

  @override
  String get popularGenres => 'مقبول انواع';

  @override
  String get genresCountSuffix => 'انواع';

  @override
  String get curatedBadge => 'منتخب';

  @override
  String get topTenBadge => 'ٹاپ 10';

  @override
  String get trendingRankBadge => 'ٹرینڈنگ';

  @override
  String get storyCountUnit => 'تخلیقات';

  @override
  String get codexOriginalBadge => 'CODEX اصل';

  @override
  String get newReleases => 'نئی ریلیزز';

  @override
  String get popularAuthors => 'مقبول مصنفین';

  @override
  String get anonymousUser => 'گمنام';

  @override
  String get newBadge => 'نیا';

  @override
  String get chapterDecisionPoll => 'باب کے اختتام کا فیصلہ کن پول';

  @override
  String get pollClosed => 'ختم ہو گیا';

  @override
  String pollSubtitleDesc(int count) {
    return 'مصنف اگلے باب کو سب سے زیادہ ووٹ ملنے والے انتخاب کے مطابق ڈھال سکتا ہے • $count ووٹ';
  }

  @override
  String pollVoteCount(int count) {
    return '$count ووٹ';
  }

  @override
  String get endOfChapterPollTitle => 'باب کے اختتام کا فیصلہ / پیش گوئی پول';

  @override
  String get addEndOfChapterPoll => 'باب کے اختتام کا پول شامل کریں';

  @override
  String get endOfChapterPollDesc =>
      'قارئین باب کے اختتام پر کہانی کے انتخابات پر ووٹ دے سکتے ہیں۔';

  @override
  String get updateChapterAndPollDesc =>
      'تبدیلیوں اور پول کی ترتیبات کو اپ ڈیٹ کریں۔';

  @override
  String get pollBadge => 'پول';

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
