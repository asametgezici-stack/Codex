// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appName => 'کدکس';

  @override
  String get codyTitle => 'کودی';

  @override
  String get codySubtitle => 'داستان های جدید را با کشیدن انگشت پیدا کنید';

  @override
  String get publish => 'منتشر کنید';

  @override
  String get selectStoryOptional => '1. داستان (اختیاری) را انتخاب کنید';

  @override
  String get noStoryNeeded => 'لازم نیست پست خود را به یک داستان پیوند دهید.';

  @override
  String get independentPost => 'پست مستقل';

  @override
  String get selectColor => 'رنگ را انتخاب کنید';

  @override
  String get sendMessage => 'ارسال به عنوان پیام';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nمن این Cody عالی را در برنامه Codex کشف کردم! ✨\nاکنون دانلود کنید: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'کدی را ایجاد کنید';

  @override
  String get livePreview => 'پیش نمایش زنده';

  @override
  String get quoteHint => 'یک نقل قول جالب اینجا بنویس...';

  @override
  String get gradientPresets => 'از پیش تنظیم گرادیان';

  @override
  String get codySuccess => 'کودی با موفقیت اضافه شد! 🎉';

  @override
  String get codyEmpty => 'هنوز کدی وجود ندارد.';

  @override
  String get saved => 'ذخیره شد';

  @override
  String get savedTeasersSubtitle => 'پست های ذخیره شده شما';

  @override
  String get noSavedTeasers => 'شما هنوز هیچ پستی را ذخیره نکرده اید.';

  @override
  String get readingList => 'لیست خواندن';

  @override
  String get premiumMembership => 'عضویت ممتاز';

  @override
  String get premiumBenefit => 'خواندن و نوشتن نامحدود';

  @override
  String get readingHistory => 'خواندن تاریخ';

  @override
  String get coinStore => 'فروشگاه سکه';

  @override
  String get dayMode => 'حالت روز';

  @override
  String get nightMode => 'حالت شب';

  @override
  String get helpSupport => 'راهنما و پشتیبانی';

  @override
  String get shareApp => 'اشتراک گذاری برنامه';

  @override
  String get viewProfile => 'مشاهده نمایه';

  @override
  String get shareAppText =>
      'Codex - بستر خواندن و نوشتن داستان\n\nهزاران داستان را کشف کنید، داستان خود را بنویسید!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'کشف کنید';

  @override
  String get noDiscoverContent => 'هنوز محتوایی برای کشف وجود ندارد.';

  @override
  String sharedTeaser(String title) {
    return 'کدی را به اشتراک گذاشت: $title';
  }

  @override
  String sentTo(String name) {
    return 'ارسال به $name';
  }

  @override
  String get sendToFriend => 'ارسال به دوست';

  @override
  String get searchFriend => 'جستجوی دوستان...';

  @override
  String get ok => 'باشه';

  @override
  String get cancel => 'لغو کنید';

  @override
  String get delete => 'حذف کنید';

  @override
  String error(String errorMessage) {
    return 'خطا: $errorMessage';
  }

  @override
  String get loading => 'در حال بارگیری...';

  @override
  String get trendingStories => 'داستان های پرطرفدار 🔥';

  @override
  String get bestOfWeek => 'بهترین های هفته';

  @override
  String get bestOfWeekDesc => 'بیشترین خوانده شده در این هفته';

  @override
  String get hiddenGems => 'جواهرات پنهان';

  @override
  String get hiddenGemsDesc => 'در انتظار کشف شدن';

  @override
  String get shortAndSweet => 'کوتاه و شیرین';

  @override
  String get shortAndSweetDesc =>
      'داستان هایی که می توانید در یک جلسه تمام کنید';

  @override
  String get featuredCollections => 'مجموعه های ویژه';

  @override
  String get freshAuthors => 'نویسندگان تازه 🌟';

  @override
  String get waitingToBeDiscovered => 'در انتظار کشف شدن 💎';

  @override
  String get whatsYourMood => 'حال و هوای شما چیست؟';

  @override
  String get moodSad => 'غمگین';

  @override
  String get moodExciting => 'هیجان انگیز';

  @override
  String get moodRomantic => 'عاشقانه';

  @override
  String get moodScary => 'ترسناک';

  @override
  String get moodRelaxing => 'آرامش بخش';

  @override
  String get moodMysterious => 'مرموز';

  @override
  String get moodFunny => 'خنده دار';

  @override
  String get processing => 'در حال پردازش...';

  @override
  String get save => 'ذخیره کنید';

  @override
  String get update => 'به روز رسانی';

  @override
  String get add => 'اضافه کنید';

  @override
  String get close => 'بستن';

  @override
  String get send => 'ارسال کنید';

  @override
  String get share => 'به اشتراک بگذارید';

  @override
  String get message => 'پیام';

  @override
  String get linkCopied => 'پیوند در کلیپ بورد کپی شد';

  @override
  String get edit => 'ویرایش کنید';

  @override
  String get remove => 'حذف کنید';

  @override
  String get unknown => 'ناشناس';

  @override
  String get status => 'وضعیت';

  @override
  String get reject => 'رد کردن';

  @override
  String get pay => 'پرداخت کنید';

  @override
  String get price => 'قیمت';

  @override
  String get yes => 'بله';

  @override
  String get no => 'خیر';

  @override
  String get all => 'همه';

  @override
  String loginFailed(String error) {
    return 'ورود ناموفق بود: $error';
  }

  @override
  String generalError(String message) {
    return 'خطای عمومی: $message';
  }

  @override
  String get googleUser => 'کاربر گوگل';

  @override
  String get defaultBioReader => 'سلام، من یک خواننده جدید هستم!';

  @override
  String get defaultBioWriter => 'سلام، من یک نویسنده جدید هستم!';

  @override
  String get fillAllFields => 'لطفا تمام فیلدها را پر کنید.';

  @override
  String get ageRestrictionError =>
      'برای استفاده از این برنامه باید حداقل 13 سال سن داشته باشید.';

  @override
  String get unknownError => 'خطایی روی داد، لطفا دوباره امتحان کنید.';

  @override
  String get login => 'وارد شوید';

  @override
  String get signup => 'ثبت نام کنید';

  @override
  String get email => 'ایمیل';

  @override
  String get invalidEmail => 'شما یک آدرس ایمیل نامعتبر وارد کرده اید.';

  @override
  String get username => 'نام کاربری';

  @override
  String get usernameHint => 'مثال: کرم کتاب';

  @override
  String get usernameLengthError => 'حداقل 4 کاراکتر';

  @override
  String get usernameSpaceError => 'نمی تواند حاوی فاصله باشد.';

  @override
  String get password => 'رمز عبور';

  @override
  String get passwordLengthError => 'حداقل 6 کاراکتر.';

  @override
  String get gender => 'جنسیت';

  @override
  String get female => 'زن';

  @override
  String get male => 'مرد';

  @override
  String get preferNotToSay => 'ترجیح می دهم نگوییم';

  @override
  String get birthDate => 'تاریخ تولد';

  @override
  String get select => 'انتخاب کنید';

  @override
  String get or => 'یا';

  @override
  String get google => 'گوگل';

  @override
  String get noAccountSignup => 'حساب کاربری ندارید؟ ثبت نام کنید';

  @override
  String get haveAccountLogin => 'از قبل حساب کاربری دارید؟ وارد شوید';

  @override
  String get oneLastStep => 'آخرین قدم! 🎉';

  @override
  String get completeInfoToContinue => 'برای ادامه، اطلاعات خود را تکمیل کنید.';

  @override
  String get chooseUsername => 'نام کاربری را انتخاب کنید';

  @override
  String get completeRegistration => 'ثبت نام کامل';

  @override
  String get loginNeededTitle => 'ورود لازم است';

  @override
  String get loginNeededSubtitle => 'برای انجام این عمل باید وارد شوید.';

  @override
  String get signInWithGoogle => 'با گوگل وارد شوید';

  @override
  String get signInWithApple => 'با اپل وارد شوید';

  @override
  String get otherLoginOptions => 'سایر گزینه های ورود';

  @override
  String get writerPortal => 'پورتال نویسنده';

  @override
  String get continuingStories => 'در حال انجام';

  @override
  String get completedStories => 'تکمیل شد';

  @override
  String get saving => 'در حال ذخیره...';

  @override
  String get storyPublished => 'داستان منتشر شد!';

  @override
  String get draftCreated => 'پیش نویس ایجاد شد!';

  @override
  String get writeNewStory => 'داستان جدید بنویس';

  @override
  String get noCompletedStories => 'شما هنوز هیچ داستان تکمیل شده ای ندارید.';

  @override
  String get noStoriesYet => 'شما هنوز هیچ داستانی ندارید.';

  @override
  String get untitled => 'بدون عنوان';

  @override
  String get draft => 'پیش نویس';

  @override
  String get createNewStory => 'ایجاد داستان جدید';

  @override
  String get create => 'ایجاد کنید';

  @override
  String get selectCover => 'جلد را انتخاب کنید';

  @override
  String get storyTitleLabel => 'عنوان داستان';

  @override
  String get categoriesLabel => 'دسته بندی ها (فقط 1 انتخاب کنید)';

  @override
  String get selectCategory => 'دسته بندی را انتخاب کنید';

  @override
  String get selectCategorySingle => 'انتخاب دسته (فقط 1)';

  @override
  String get heroes => 'قهرمانان';

  @override
  String get addCharacterName => 'نام کاراکتر را اضافه کنید';

  @override
  String get targetAudience => 'مخاطبان هدف';

  @override
  String get adultLabel => 'بزرگسالان (18+)';

  @override
  String get descriptionIntro => 'توضیحات / مقدمه';

  @override
  String get writeIntroWithAI => 'با هوش مصنوعی مقدمه بنویسید';

  @override
  String get summaryHint =>
      'مقدمه یا خلاصه ای بنویسید که خوانندگان را جذب کند...';

  @override
  String get addTagHint => 'افزودن برچسب (Enter را فشار دهید)';

  @override
  String get copyrights => 'کپی رایت';

  @override
  String get copyrightType => 'نوع حق چاپ';

  @override
  String get allRightsReserved => 'تمامی حقوق محفوظ است';

  @override
  String get allRightsReservedDesc =>
      'تمام حقوق این اثر متعلق به نویسنده است. هیچ بخشی از آن بدون اجازه قابل تکثیر نیست.';

  @override
  String get publicDomain => 'دامنه عمومی';

  @override
  String get publicDomainDesc =>
      'این اثر بدون محدودیت حق چاپ است. هر کسی می تواند از آن استفاده کند، آن را تغییر دهد و توزیع کند.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (Atribution)';

  @override
  String get creativeCommonsAttributionDesc =>
      'دیگران می توانند این اثر را به اشتراک بگذارند و اقتباس کنند به شرط آنکه اعتبار مناسبی برای نویسنده قائل شوند.';

  @override
  String get creativeCommonsNonCommercial => 'Creative Commons (غیر تجاری)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'دیگران می توانند این اثر را فقط برای مقاصد غیرتجاری با اعتبار به اشتراک بگذارند و تطبیق دهند.';

  @override
  String get copyrightAccept =>
      'من قوانین کپی رایت را خوانده ام و موافقم که داستان من اصلی است.';

  @override
  String get aiRequirementWarning =>
      'لطفاً عنوان، دسته و حداقل یک کاراکتر را برای هوش مصنوعی وارد کنید.';

  @override
  String get aiGenerating => 'هوش مصنوعی در حال نوشتن مقدمه داستان است... 🤖';

  @override
  String get introCreated => 'معرفی ایجاد شد! ✨';

  @override
  String get aiNoResponse => 'هوش مصنوعی نتوانست پاسخ دهد.';

  @override
  String get draftManagement => 'مدیریت پیش نویس';

  @override
  String get published => 'منتشر شد';

  @override
  String get completed => 'تکمیل شد';

  @override
  String get storyCompletedMsg =>
      'داستان به عنوان تکمیل شده علامت گذاری می شود.\nاین نشان می دهد که داستان تمام شده است و فصل جدیدی نخواهد آمد.\n\nداستان به برگه \"تکمیل\" منتقل می شود.';

  @override
  String get storyContinuingMsg =>
      'داستان به عنوان در حال انجام علامت گذاری می شود و به برگه \"در حال انجام\" منتقل می شود.';

  @override
  String get completeStoryQuestion => 'داستان کامل؟';

  @override
  String get continueStoryQuestion => 'ادامه داستان؟';

  @override
  String get storyCompletedSuccess => 'داستان تکمیل شد! 🎉';

  @override
  String get storyReactivated => 'داستان دوباره فعال شد';

  @override
  String get editStoryDetails => 'ویرایش جزئیات داستان';

  @override
  String get isStoryPaidQuestion => 'آیا این داستان پرداخت خواهد شد؟';

  @override
  String get publishing => 'در حال انتشار...';

  @override
  String get storyPublishedSuccess => 'داستان منتشر شد!';

  @override
  String get chapterUpdated => 'فصل به روز شد!';

  @override
  String get chapterAdded => 'فصل اضافه شد';

  @override
  String get wordCountBonus => '🌟 1000+ کلمه! امتیازهای کسب شده';

  @override
  String get chapterDeleted => 'فصل حذف شد';

  @override
  String get deleteStoryQuestion => 'داستان حذف شود؟';

  @override
  String get deleteStoryWarning =>
      'این عمل قابل لغو نیست.\n\n- داستان از پایگاه داده حذف خواهد شد.\n- تمام فصل ها حذف خواهند شد.\n- از کتابخانه خوانندگان حذف خواهد شد.\n\nمطمئنی؟';

  @override
  String get yesDelete => 'بله حذف کنید';

  @override
  String get generalStats => 'آمار کلی';

  @override
  String get totalWords => 'کل کلمات';

  @override
  String get totalComments => 'کل نظرات';

  @override
  String get totalLikes => 'کل لایک ها';

  @override
  String get readDuration => 'مدت زمان خواندن';

  @override
  String get chapterInteractionAnalysis => 'تجزیه و تحلیل تعامل فصل';

  @override
  String get mostRatedChapter => 'فصل با بیشترین امتیاز';

  @override
  String get mostCommentedChapter => 'فصلی که بیش از همه نظر داده شده است';

  @override
  String get scopeAnalysis => 'تجزیه و تحلیل دامنه';

  @override
  String get longestChapter => 'طولانی ترین فصل';

  @override
  String get shortestChapter => 'کوتاه ترین فصل';

  @override
  String get noData => 'داده ای وجود ندارد';

  @override
  String get noChaptersAdded => 'هنوز هیچ فصلی اضافه نشده است.';

  @override
  String get scheduled => 'برنامه ریزی شده';

  @override
  String get publishToAddChapters =>
      'برای افزودن فصل، ابتدا داستان را منتشر کنید.';

  @override
  String get writeNewChapter => 'فصل جدید را بنویسید';

  @override
  String get untitledChapter => 'فصل بدون عنوان';

  @override
  String get editorLoadError => 'خطای بارگذاری ویرایشگر';

  @override
  String get chapterUpper => 'فصل';

  @override
  String get aiWriterAssistant => '✨ دستیار نویسنده هوش مصنوعی';

  @override
  String get continueStory => 'ادامه داستان';

  @override
  String get aiContinueDesc =>
      'فصل های قبلی را تجزیه و تحلیل می کند و ادامه می دهد.';

  @override
  String get createDraftScene => 'پیش نویس / صحنه را ایجاد کنید';

  @override
  String get aiDraftDesc => 'موضوع و شخصیت بدهید، صحنه بسازید.';

  @override
  String get fixGrammar => 'گرامر و جریان را اصلاح کنید';

  @override
  String get aiFixDesc => 'متن فعلی را ویرایش می کند.';

  @override
  String get sceneCreator => 'خالق صحنه';

  @override
  String get sceneTopic => 'موضوع صحنه / رویداد';

  @override
  String get sceneTopicHint => 'مثال: احمد یک صندوقچه قدیمی پیدا می کند...';

  @override
  String get sceneCharacters => 'شخصیت ها در صحنه';

  @override
  String get sceneCharactersHint => 'مثال: احمد، آیسه...';

  @override
  String get aiReadingHistory => 'خواندن فصل های گذشته و ادامه... 📖';

  @override
  String get storyContinued => 'داستان ادامه داشت! ✨';

  @override
  String get turkish => 'ترکی';

  @override
  String get english => 'انگلیسی';

  @override
  String get russian => 'روسی';

  @override
  String get german => 'آلمانی';

  @override
  String get french => 'فرانسوی';

  @override
  String get spanish => 'اسپانیایی';

  @override
  String get italian => 'ایتالیایی';

  @override
  String get aiThinking => 'هوش مصنوعی در حال فکر کردن است... 🤖';

  @override
  String get added => 'اضافه شد';

  @override
  String get aiResults => 'نتایج هوش مصنوعی';

  @override
  String get publishingOptions => 'گزینه های انتشار';

  @override
  String get publishNow => 'اکنون منتشر کنید';

  @override
  String get publishNowDesc => 'فصل بلافاصله قابل مشاهده می شود.';

  @override
  String get schedulePublish => 'انتشار برنامه زمانبندی';

  @override
  String get schedulePublishDesc => 'برای انتخاب تاریخ و زمان پیمایش کنید.';

  @override
  String get selectDate => 'تاریخ را انتخاب کنید';

  @override
  String get deleteChapter => 'حذف فصل';

  @override
  String get deleteChapterConfirm =>
      'آیا مطمئن هستید که می خواهید این فصل را حذف کنید؟';

  @override
  String get draftSaved => 'پیش نویس ذخیره شد.';

  @override
  String get editChapter => 'ویرایش فصل';

  @override
  String get newChapter => 'فصل جدید';

  @override
  String get chapterTitleLabel => 'عنوان فصل';

  @override
  String wordCount(int count) {
    return '$count کلمات';
  }

  @override
  String get attention => 'توجه!';

  @override
  String get seederWarning =>
      'با این کار 50 کاربر و صدها داستان به پایگاه داده اضافه می شود. ادامه دهید؟';

  @override
  String get seederSuccess => 'داده های آزمایشی با موفقیت ایجاد شد!';

  @override
  String get fixingData => 'در حال تعمیر داده ها... لطفاً صبر کنید.';

  @override
  String get dataFixed =>
      'داده ها با موفقیت ثابت شدند! اکنون می توانید جستجو کنید.';

  @override
  String get logoUpdated => 'لوگو به روز شد!';

  @override
  String get logoReset => 'بازنشانی به نشان‌واره پیش‌فرض.';

  @override
  String get paymentSuccess => 'پرداخت با موفقیت انجام شد.';

  @override
  String get requestRejected => 'درخواست رد شد';

  @override
  String get userVerified => 'کاربر تأیید شد! تیک آبی داده شده است.';

  @override
  String get featuredLimitError =>
      'شما فقط می توانید 5 کتاب را به ویترین اضافه کنید.';

  @override
  String get addedToFeatured => 'کتاب به ویترین اضافه شد!';

  @override
  String get removedFromFeatured => 'کتاب از ویترین حذف شد!';

  @override
  String get addNewPackage => 'افزودن بسته جدید';

  @override
  String get editPackage => 'ویرایش بسته';

  @override
  String get coinAmountHint => 'مقدار سکه (EX: 100)';

  @override
  String get priceHint => 'PRICE (TL) (EX: 39.99)';

  @override
  String get deleteConfirmation => 'حذف تاییدیه';

  @override
  String get packageDeleteWarning => 'این بسته از فروشگاه حذف خواهد شد.';

  @override
  String get adminPanel => 'پنل مدیریت';

  @override
  String get dashboard => 'داشبورد';

  @override
  String get sales => 'فروش';

  @override
  String get payments => 'پرداخت ها';

  @override
  String get approvals => 'تاییدیه ها';

  @override
  String get store => 'فروشگاه';

  @override
  String get showcase => 'ویترین';

  @override
  String get settings => 'تنظیمات';

  @override
  String get generalStatus => 'وضعیت عمومی';

  @override
  String get totalRevenue => 'درآمد کل';

  @override
  String get totalExpense => 'کل هزینه';

  @override
  String get netProfit => 'سود خالص';

  @override
  String get totalSales => 'فروش کل';

  @override
  String get paidRequests => 'درخواست های پرداخت شده';

  @override
  String get databaseTools => 'ابزارهای پایگاه داده';

  @override
  String get createTestData => 'ایجاد داده های آزمایشی (50 کاربر)';

  @override
  String get fixData => 'اصلاح داده های موجود (افزودن کلمات کلیدی)';

  @override
  String get searchNameOrEmail => 'نام یا ایمیل را جستجو کنید';

  @override
  String get noRecordFound => 'هیچ سابقه ای یافت نشد.';

  @override
  String get noRequests => 'بدون درخواست تجدید نظر.';

  @override
  String get noPendingRequests => 'بدون درخواست تجدید نظر معلق.';

  @override
  String get noEmail => 'بدون ایمیل';

  @override
  String get noPackagesAdd => 'بدون بسته. افزودن (+)';

  @override
  String get codexCoin => 'سکه کدکس';

  @override
  String get searchBookTitle => 'جستجوی عنوان کتاب...';

  @override
  String get bookNotFound => 'کتاب پیدا نشد.';

  @override
  String showcaseNumber(int number) {
    return 'شماره ویترین: $number';
  }

  @override
  String get addToShowcase => 'به ویترین اضافه کنید';

  @override
  String get full5of5 => 'کامل (5/5)';

  @override
  String get appearanceLogo => 'ظاهر و لوگو';

  @override
  String get currentLogo => 'لوگوی فعلی';

  @override
  String get uploadLogo => 'آپلود لوگو';

  @override
  String get resetToDefault => 'بازنشانی به پیش فرض';

  @override
  String logoSize(int size) {
    return 'اندازه لوگو: ${size}px';
  }

  @override
  String get themeColors => 'رنگ های تم';

  @override
  String get primaryColor => 'رنگ اولیه';

  @override
  String get backgroundColor => 'رنگ پس زمینه';

  @override
  String get pickColor => 'رنگ را انتخاب کنید';

  @override
  String get editorsChoice => 'انتخاب سردبیر';

  @override
  String get readNow => 'اکنون بخوانید';

  @override
  String get storiesOfTheDay => 'داستان های روز 📅';

  @override
  String get completedStoriesSection => 'داستان های تکمیل شده ✅';

  @override
  String get codexPicks => 'انتخاب کدکس ✨';

  @override
  String get immersiveStories => 'داستان های همه جانبه 😲';

  @override
  String get codexOriginals => 'کدکس اصلی';

  @override
  String get popularTrend => 'محبوب و پرطرفدار';

  @override
  String get browseCategories => 'دسته بندی ها را مرور کنید';

  @override
  String get homeTab => 'صفحه اصلی';

  @override
  String get exploreTab => 'کاوش کنید';

  @override
  String get writeTab => 'بنویسید';

  @override
  String get libraryTab => 'کتابخانه';

  @override
  String get profileTab => 'نمایه';

  @override
  String get codexAiEnabled => 'CODEX AI فعال است';

  @override
  String get aiRequirementTitle => '💡 سیستم مورد نیاز';

  @override
  String get aiRequirementBody =>
      'Codex AI یک هوش با کارایی بالا است که امکان تعامل بی‌درنگ با شخصیت‌های داستان را فراهم می‌کند. برای بهترین تجربه، ما مشخصات زیر را توصیه می کنیم:';

  @override
  String get aiWarningRisk =>
      '⚠️ هشدار: دستگاه‌های زیر الزامات ممکن است با تاخیر یا خرابی‌های غیرمنتظره مواجه شوند.';

  @override
  String get aiMinRam =>
      '• حداقل 4 گیگابایت رم (6 گیگابایت و بالاتر توصیه می شود)';

  @override
  String get aiGpuRequired => '• GPU با پشتیبانی OpenCL';

  @override
  String get startAiChat => 'چت هوش مصنوعی را شروع کنید';

  @override
  String get writersOfWeek => 'نویسندگان هفته';

  @override
  String get mostActive => 'فعال ترین';

  @override
  String get continueReading => 'به خواندن ادامه دهید';

  @override
  String get whereYouLeftOff => 'جایی که شما را ترک کردن';

  @override
  String get noStories => 'هنوز داستانی وجود ندارد.';

  @override
  String get writersFlow => 'جریان نویسندگان';

  @override
  String get storyDownloading => 'دانلود داستان...';

  @override
  String get downloadComplete => 'دانلود کامل شد!';

  @override
  String get deleteConfirmationTitle => 'حذف شود؟';

  @override
  String get deleteConfirmationBody => 'این داستان از دستگاه شما حذف خواهد شد.';

  @override
  String get downloadsDeleted => 'دانلودها حذف شدند.';

  @override
  String get addedToLibrary => 'به کتابخانه اضافه شد!';

  @override
  String get removedFromLibrary => 'از کتابخانه حذف شد.';

  @override
  String get offlineWarning => 'بدون اینترنت و داستان دانلود نشده است.';

  @override
  String get offlineSelectChapter =>
      'حالت آفلاین: لطفاً یک فصل را انتخاب کنید.';

  @override
  String get noChapters => 'هنوز فصلی وجود ندارد.';

  @override
  String get chapter => 'فصل';

  @override
  String get chapters => 'فصل ها';

  @override
  String get chapterNotDownloaded => 'این فصل دانلود نمی شود!';

  @override
  String get lockedChapter => 'فصل قفل شده';

  @override
  String get lockedContentWarning =>
      'این یک محتوای اصلی Codex است. برای خواندن باید قفل را باز کنید.';

  @override
  String get unlock => 'باز کردن قفل';

  @override
  String get unlockCost => 'هزینه: 5 سکه';

  @override
  String get chapterUnlockedEnjoy => 'قفل فصل باز شد! لذت ببرید.';

  @override
  String get insufficientCoins => 'سکه های ناکافی';

  @override
  String get insufficientCoinsBody => 'تعادل کافی ندارید رفتن به فروشگاه؟';

  @override
  String get goToStore => 'به فروشگاه بروید';

  @override
  String get tipSent => 'نکته ارسال شد';

  @override
  String get supportAuthor => 'نویسنده پشتیبانی';

  @override
  String get supportAuthorBody =>
      'اگر این داستان را دوست داشتید، می توانید برای حمایت از نویسنده سکه ارسال کنید.';

  @override
  String get likes => 'دوست دارد';

  @override
  String get comments => 'نظرات';

  @override
  String get views => 'دیدگاه ها';

  @override
  String get readingTime => 'دقیقه خواندن';

  @override
  String get offlineMode => 'حالت آفلاین';

  @override
  String get storyDownloadedOfflineMsg =>
      'این داستان دانلود شده است. می توانید شروع به خواندن کنید.';

  @override
  String get deleteOfflineData => 'حذف داستان (داده های آفلاین)';

  @override
  String get noInternetOrStoryNotFound => 'هیچ اینترنت یا داستانی پیدا نشد.';

  @override
  String get author => 'نویسنده';

  @override
  String get noSummary => 'بدون خلاصه';

  @override
  String get summary => 'خلاصه';

  @override
  String get characters => 'قهرمانان';

  @override
  String get adultWarning => 'بزرگسالان (18+)';

  @override
  String get general => 'ژنرال';

  @override
  String get copyrightUnknown => 'حق چاپ ناشناخته';

  @override
  String get startReading => 'شروع به خواندن کنید';

  @override
  String get youMayAlsoLike => 'شما همچنین ممکن است دوست داشته باشید';

  @override
  String get cost5Coins => 'هزینه: 5 سکه';

  @override
  String get chapterUnlockedMsg => 'قفل فصل باز شد! لذت ببرید.';

  @override
  String get tipSentMsg => 'نکته ارسال شد';

  @override
  String get downloadCompleteMsg => 'دانلود کامل شد!';

  @override
  String get insufficientBalance => 'تعادل ناکافی';

  @override
  String get tipSentSuccess => 'نکته ارسال شد 🎉';

  @override
  String get chapterLockedTitle => 'فصل قفل شد';

  @override
  String get chapterLockedDesc =>
      'برای خواندن باید قفل این فصل Codex Original را باز کنید.';

  @override
  String get unlockWith5Coins => 'قفل را با 5 سکه باز کنید';

  @override
  String get addInlineComment => 'افزودن نظر درون خطی';

  @override
  String get commentedText => 'متن نظر:';

  @override
  String get yourComment => 'نظر شما:';

  @override
  String get writeYourOpinion => 'نظرتون رو بنویسید...';

  @override
  String get saveComment => 'ذخیره نظر';

  @override
  String get inlineCommentSaved => 'نظر درونی ذخیره شد!';

  @override
  String get chapterComments => 'نظرات فصل';

  @override
  String get inlineComments => 'نظرات درون خطی';

  @override
  String get beFirstToComment => 'اولین نفری باشید که نظر می دهد!';

  @override
  String get noInlineComments =>
      'هنوز نظر درون خطی وجود ندارد. متن را برای اضافه کردن انتخاب کنید!';

  @override
  String get writeChapterComment => 'نظر خود را بنویسید...';

  @override
  String get commentSent => 'نظر ارسال شد!';

  @override
  String get appearanceSettings => 'تنظیمات ظاهری';

  @override
  String get theme => 'موضوع';

  @override
  String get dayTheme => 'روز';

  @override
  String get sepiaTheme => 'سپیا';

  @override
  String get nightTheme => 'شب';

  @override
  String get fontSize => 'اندازه فونت';

  @override
  String get fontType => 'نوع قلم';

  @override
  String get defaultFont => 'پیش فرض';

  @override
  String get serifFont => 'سریف';

  @override
  String get monospaceFont => 'تک فضا';

  @override
  String get supportWriterTitle => 'حمایت از نویسنده 🎁';

  @override
  String get supportWriterDesc => 'برای تشکر از نویسنده سکه ارسال کنید.';

  @override
  String get editProfile => 'ویرایش نمایه';

  @override
  String get setProfilePic => 'تنظیم تصویر نمایه';

  @override
  String get setCoverPic => 'تنظیم تصویر جلد';

  @override
  String get usernameError =>
      'نام کاربری باید حداقل 4 کاراکتر و بدون فاصله باشد.';

  @override
  String get basicInfo => 'اطلاعات اولیه';

  @override
  String get displayName => 'نمایش نام';

  @override
  String get usernameLabel => 'USERNAME';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'جزئیات';

  @override
  String get location => 'مکان';

  @override
  String get birthDateLabel => 'تاریخ تولد (DD-MM-YYYY)';

  @override
  String get writingStyle => 'سبک نوشتن';

  @override
  String get website => 'وب سایت';

  @override
  String get favGenre => 'ژانر مورد علاقه';

  @override
  String get updateFullStory => 'داستان کامل را به روز کنید';

  @override
  String get updated => 'به روز شد!';

  @override
  String get writerWallet => 'کیف پول نویسنده 💰';

  @override
  String get pleaseLogin => 'لطفا وارد شوید.';

  @override
  String get walletNotFound => 'داده های کیف پول یافت نشد.';

  @override
  String get activateWallet => 'کیف پول را فعال کنید';

  @override
  String get totalEarnings => 'کل درآمد';

  @override
  String get earned => 'به دست آورده است';

  @override
  String get commission => 'کمیسیون';

  @override
  String get net => 'خالص';

  @override
  String get withdrawMoney => 'برداشت پول';

  @override
  String get lastTransactions => 'آخرین معاملات';

  @override
  String get noTransactions => 'هنوز هیچ تراکنشی وجود ندارد.';

  @override
  String get boughtChapter => 'یک فصل خرید';

  @override
  String get withdrawalRequest => 'درخواست برداشت';

  @override
  String withdrawableAmount(double amount) {
    return 'قابل برداشت: $amount ₺';
  }

  @override
  String get fullName => 'نام کامل';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'مقدار (TL)';

  @override
  String get submitRequest => 'ارسال درخواست';

  @override
  String get requestReceived => 'درخواست برداشت دریافت شد!';

  @override
  String get newFollower => 'فالوور جدید 🎉';

  @override
  String get startedFollowingYou => 'شروع به دنبال کردن شما کرد!';

  @override
  String get unfollow => 'UNFOLLOW';

  @override
  String get follow => 'دنبال کنید';

  @override
  String get weeklyRank => 'رتبه هفتگی';

  @override
  String youAreRanked(int rank) {
    return 'شما در رتبه #$rank هستید';
  }

  @override
  String get readingStats => 'آمار خواندن';

  @override
  String get words => 'کلمات';

  @override
  String get books => 'کتاب ها';

  @override
  String get points => 'امتیاز';

  @override
  String get streak => 'رگه';

  @override
  String get badgeCollection => 'مجموعه نشان';

  @override
  String get favGenres => 'ژانرهای مورد علاقه';

  @override
  String get viewTable => 'مشاهده جدول';

  @override
  String get stories => 'داستان ها';

  @override
  String get boards => 'تابلوها';

  @override
  String get achievements => 'دستاوردها';

  @override
  String get about => 'در مورد';

  @override
  String get addNewPhoto => 'افزودن عکس جدید';

  @override
  String get uploading => 'در حال آپلود...';

  @override
  String get boardEmpty => 'تابلو خالی';

  @override
  String get sharePhoto => 'عکس را به اشتراک بگذارید';

  @override
  String get writeDescription => 'توضیحات را بنویس...';

  @override
  String get fastUploadStarted => 'آپلود سریع شروع شد...';

  @override
  String get success => 'موفقیت!';

  @override
  String get deletePhotoWarning =>
      'این عکس برای همیشه از تابلوی شما حذف خواهد شد.';

  @override
  String get photoDeleted => 'عکس حذف شد';

  @override
  String get wordHunter => 'شکارچی کلمه';

  @override
  String get chapterBeast => 'فصل جانور';

  @override
  String get masterWriter => 'استاد نویسنده';

  @override
  String get wordWizard => 'WORD WIZARD';

  @override
  String get commentator => 'مفسر';

  @override
  String get critic => 'منتقد';

  @override
  String get phenomenon => 'پدیده';

  @override
  String get explorer => 'کاوشگر';

  @override
  String get streakCatcher => 'رگه گیر';

  @override
  String get librarian => 'کتابدار';

  @override
  String noStoriesInCat(String category) {
    return 'هیچ داستانی در \"$category\" وجود ندارد.';
  }

  @override
  String get messages => 'پیام ها';

  @override
  String get noMessagesYet => 'هنوز پیامی وجود ندارد.';

  @override
  String get searchUser => 'جستجوی کاربر...';

  @override
  String get userNotFound => 'کاربر پیدا نشد';

  @override
  String get noChatHistory => 'بدون سابقه بگو سلام! 👋';

  @override
  String get photoMessage => '📷 عکس';

  @override
  String get writeMessage => 'پیام بنویس...';

  @override
  String get rooms => 'اتاق ها';

  @override
  String get pinnedMessages => 'پیام های پین شده';

  @override
  String slowModeHint(int count) {
    return 'حالت آهسته فعال (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'پیام در $roomName...';
  }

  @override
  String get searchMessagesHint => 'جستجو در پیام ها...';

  @override
  String get channelType => 'نوع کانال';

  @override
  String get generalChannel => 'عمومی (همه می توانند پست کنند)';

  @override
  String get announcementChannel => 'کانال اطلاعیه';

  @override
  String get onlyAdminsCanPost => 'فقط ادمین ها می توانند پست بگذارند.';

  @override
  String get channelName => 'نام کانال';

  @override
  String get readingBuddy => 'خواندن رفیق';

  @override
  String get matchModeClosed => 'حالت مسابقه بسته شد';

  @override
  String get matchModeDesc =>
      'سیستم مطابقت را برای ملاقات با افرادی که کتاب‌های مشابه شما را می‌خوانند، فعال کنید.\n\nعکس ها و علایق شما به عنوان کارت شما عمل خواهند کرد.';

  @override
  String get startMatching => 'شروع به تطبیق';

  @override
  String get whoAreYouLookingFor => 'به دنبال چه کسی هستید؟';

  @override
  String get everyone => 'همه';

  @override
  String get matchFound => '🔥 مسابقه پیدا شد!';

  @override
  String matchedWith(String name) {
    return 'شما با $name مطابقت داشتید!';
  }

  @override
  String get startChattingDesc => 'می توانید در صفحه پیام ها چت را شروع کنید.';

  @override
  String get keepSwiping => 'به کشیدن انگشت خود ادامه دهید';

  @override
  String get writeMessageBtn => 'پیام بنویس';

  @override
  String get noOneLeft => 'در حال حاضر هیچ مسابقه ای باقی نمانده است.';

  @override
  String noOneInCat(String category) {
    return 'کسی در $category پیدا نشد.';
  }

  @override
  String get resetHistoryRetry => 'بازنشانی سابقه و تلاش مجدد';

  @override
  String get sameBookReason => 'خواندن همان کتاب 📖';

  @override
  String get commonInterestsReason => 'علایق مشترک 🎭';

  @override
  String get discoverNewReason => 'شخص جدیدی را کشف کنید 👋';

  @override
  String get myLibrary => 'کتابخانه من';

  @override
  String get downloads => 'دانلودها';

  @override
  String get libraryEmpty => 'کتابخانه خالی است\nاضافه کردن داستان از کاوش!';

  @override
  String get downloadsEmpty =>
      'بدون دانلود.\nمی توانید از جزئیات داستان دانلود کنید.';

  @override
  String get deletingAllNotifications => 'در حال حذف همه اعلان ها...';

  @override
  String get noNotificationsToDelete => 'هیچ اعلانی برای حذف وجود ندارد.';

  @override
  String notificationsDeletedSuccess(int count) {
    return 'اعلان‌های $count حذف شدند.';
  }

  @override
  String deleteError(String error) {
    return 'خطا در حذف: $error';
  }

  @override
  String get notifications => 'اطلاعیه ها';

  @override
  String get deleteAllConfirm => 'حذف همه';

  @override
  String get deleteAllWarning => 'تمام اعلان ها حذف خواهند شد. مطمئنی؟';

  @override
  String get profileInfoMissing => 'اطلاعات نمایه وجود ندارد. خطای ثبت اعلان';

  @override
  String get noNotifications => 'هنوز اطلاعیه ای وجود ندارد.';

  @override
  String get newChapterPrefix => 'فصل جدید:';

  @override
  String get newInlineCommentTitle => 'نظر درون خطی جدید 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name در مورد انتخاب شما نظر داد.';
  }

  @override
  String get deleteAccountWarning =>
      'اگر ظرف 30 روز وارد شوید، می توانید حساب خود را بازیابی کنید.\nپس از 30 روز، همه داده ها برای همیشه حذف می شوند.';

  @override
  String get continueBtn => 'ادامه دهید';

  @override
  String get securityCheck => 'بررسی امنیت';

  @override
  String get enterPasswordConfirm => 'لطفا رمز عبور را برای تایید وارد کنید.';

  @override
  String get verificationRequest => 'درخواست تأیید';

  @override
  String get verificationRequestDesc =>
      'آیا تأیید می‌کنید که حساب شما اصلی و قابل توجه است؟\n\nیک درخواست در پنل مدیریت ایجاد می شود.';

  @override
  String get submitApplication => 'ارسال درخواست';

  @override
  String get applicationSent => 'برنامه با موفقیت ارسال شد!';

  @override
  String get verifiedAccount => 'حساب تایید شده';

  @override
  String get applicationUnderReview => 'برنامه در دست بررسی است';

  @override
  String get requestVerification => 'درخواست تأیید';

  @override
  String get account => 'حساب کاربری';

  @override
  String get logout => 'خروج';

  @override
  String get codexStore => 'فروشگاه کدکس 💎';

  @override
  String get webPaymentNotSupported => 'پرداخت تحت وب پشتیبانی نمی شود';

  @override
  String get useMobileForCoins =>
      'لطفاً از برنامه تلفن همراه ما برای خرید سکه یا تماشای تبلیغات استفاده کنید.';

  @override
  String get paymentFailed => 'پرداخت انجام نشد.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'موفقیت! $amount سکه بارگیری شد.';
  }

  @override
  String get freeCoin => 'سکه رایگان';

  @override
  String get watchAdEarnCoin => 'تبلیغ را تماشا کنید، 1 سکه به دست آورید!';

  @override
  String get watch => 'تماشا کنید';

  @override
  String get googlePlayPackages => 'بسته های Google Play';

  @override
  String get appStorePackages => 'بسته های فروشگاه App';

  @override
  String get productNotFound => 'محصول یافت نشد';

  @override
  String get storeConnectionFailed => 'اتصال فروشگاه ناموفق بود.';

  @override
  String get leaderboard => 'تابلوی امتیازات 🏆';

  @override
  String get metricWord => 'کلمه';

  @override
  String get metricRating => 'رتبه بندی';

  @override
  String get metricFollower => 'دنبال کننده';

  @override
  String shareImageText(String url) {
    return 'این را در برنامه Codex بررسی کنید: $url';
  }

  @override
  String get ended => 'به پایان رسید';

  @override
  String get continueReadingBtn => 'به خواندن ادامه دهید';

  @override
  String get newMatchGreeting => 'این یک مسابقه است! سلام کنید👋';

  @override
  String get ongoing => 'در حال انجام است';

  @override
  String get newStory => 'داستان جدید';

  @override
  String get categorySelectLabel => 'انتخاب دسته';

  @override
  String get youngAdult => 'بزرگسال جوان';

  @override
  String get newAdult => 'بزرگسال جدید';

  @override
  String get adult => 'بالغ';

  @override
  String get createStoryTitle => 'ایجاد داستان';

  @override
  String get createButton => 'ایجاد کنید';

  @override
  String get coverSelect => 'جلد را انتخاب کنید';

  @override
  String get pickCategory => 'دسته را انتخاب کنید';

  @override
  String get addCharacterLabel => 'اضافه کردن کاراکتر';

  @override
  String get targetAudienceLabel => 'مخاطب هدف';

  @override
  String get descriptionIntroLabel => 'مقدمه / توضیحات';

  @override
  String get aiIntroButton => 'با هوش مصنوعی مقدمه بنویسید';

  @override
  String get introHint => 'داستان خود را به طور خلاصه معرفی کنید...';

  @override
  String get addTagLabel => 'برچسب اضافه کنید';

  @override
  String get copyrightsLabel => 'حق چاپ';

  @override
  String get copyrightTypeLabel => 'نوع حق چاپ';

  @override
  String get copyrightAcceptLabel => 'من حق چاپ و قوانین را می پذیرم.';

  @override
  String get searchHint => 'جستجوی کتاب، موضوع یا برچسب...';

  @override
  String categorySearchHint(String categoryName) {
    return 'جستجو در $categoryName...';
  }

  @override
  String get works => 'کار می کند';

  @override
  String get woman => 'زن';

  @override
  String get man => 'مرد';

  @override
  String get startChatting => 'شروع به چت کنید';

  @override
  String get matchScreenTitle => 'صفحه مطابقت';

  @override
  String get filter => 'فیلتر کنید';

  @override
  String get noMatchesLeft => 'هیچ مسابقه ای باقی نمانده است';

  @override
  String noMatchesFilter(String gender) {
    return 'هیچ منطبقی در $gender وجود ندارد';
  }

  @override
  String get resetHistory => 'بازنشانی تاریخچه';

  @override
  String get notSpecified => 'مشخص نشده است';

  @override
  String get catAction => 'اقدام';

  @override
  String get catSciFi => 'علمی تخیلی';

  @override
  String get catDystopia => 'دیستوپیایی';

  @override
  String get catFantasy => 'فانتزی';

  @override
  String get catTeen => 'داستان نوجوان';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'هیجان انگیز';

  @override
  String get catMystery => 'رمز و راز';

  @override
  String get catHorror => 'وحشت';

  @override
  String get catWerewolf => 'گرگینه';

  @override
  String get catNonFiction => 'غیر داستانی';

  @override
  String get catHumor => 'طنز';

  @override
  String get catParanormal => 'ماوراء الطبیعه';

  @override
  String get catRomance => 'عاشقانه';

  @override
  String get catSpiritual => 'معنوی';

  @override
  String get catPoetry => 'شعر';

  @override
  String get catHistorical => 'داستان تاریخی';

  @override
  String get catVampire => 'خون آشام';

  @override
  String get catLiterary => 'داستان ادبی';

  @override
  String get catFanfic => 'فنفیک';

  @override
  String get catDrama => 'درام';

  @override
  String get catFuturistic => 'آینده نگر';

  @override
  String get catClassics => 'کلاسیک';

  @override
  String get catBiography => 'بیوگرافی';

  @override
  String get catPhilosophy => 'فلسفه';

  @override
  String get catNovella => 'رمان';

  @override
  String get cantStopReading => 'نمی توانی خواندن را متوقف کنم';

  @override
  String get home => 'صفحه اصلی';

  @override
  String get explore => 'کاوش کنید';

  @override
  String get write => 'بنویسید';

  @override
  String get library => 'کتابخانه';

  @override
  String get profile => 'نمایه';

  @override
  String get writersOfTheWeek => 'نویسندگان هفته';

  @override
  String get downloaded => 'دانلود شد';

  @override
  String get emptyLibrary =>
      'کتابخانه خالی است داستان های جدید را از کاوش اضافه کنید.';

  @override
  String get emptyDownloads => 'هنوز داستانی دانلود نشده است.';

  @override
  String get sendTip => 'ارسال نکته';

  @override
  String get profileTitle => 'نمایه';

  @override
  String get followers => 'دنبال‌کننده';

  @override
  String get following => 'دنبال کردن';

  @override
  String get readingLists => 'مجموعه ها';

  @override
  String get aboutMe => 'درباره من';

  @override
  String get joined => 'پیوست';

  @override
  String get logOut => 'خروج';

  @override
  String get deleteAccount => 'حذف اکانت';

  @override
  String get noWorksYet => 'هنوز هیچ اثری به اشتراک گذاشته نشده است.';

  @override
  String get noReadingLists => 'هنوز هیچ لیست خواندنی ایجاد نشده است.';

  @override
  String get editProfileTitle => 'ویرایش نمایه';

  @override
  String get changeProfilePhoto => 'تغییر عکس پروفایل';

  @override
  String get changeCoverPhoto => 'عکس روی جلد را تغییر دهید';

  @override
  String get enterUsername => 'نام کاربری را وارد کنید';

  @override
  String get bioHint => 'مختصراً خودتان را توصیف کنید ...';

  @override
  String get websiteHint => 'لینک وب سایت یا رسانه های اجتماعی';

  @override
  String get locationHint => 'شهر، کشور';

  @override
  String get saveChanges => 'ذخیره تغییرات';

  @override
  String get profileUpdated => 'نمایه با موفقیت به روز شد!';

  @override
  String get uploadingImage => 'در حال آپلود تصویر...';

  @override
  String get imageUploadError => 'خطا در آپلود تصویر.';

  @override
  String get enterValidUrl => 'لطفاً یک URL معتبر وارد کنید.';

  @override
  String get createdBoards => 'تابلوهای ایجاد شده';

  @override
  String get earnedBadges => 'نشان های کسب شده';

  @override
  String get totalPoints => 'مجموع امتیازات';

  @override
  String get userBio => 'بیوگرافی کاربر';

  @override
  String get noBadgesYet => 'هنوز نشانی کسب نشده است.';

  @override
  String get supportButton => 'پشتیبانی کنید';

  @override
  String get sendGift => 'ارسال هدیه';

  @override
  String get gift => 'هدیه';

  @override
  String get supportConfirmTitle => 'پشتیبانی نویسنده';

  @override
  String get supportConfirmMsg =>
      'آیا می خواهید برای حمایت از این داستان سکه بفرستید؟';

  @override
  String get giftSentThanks => 'با تشکر از حمایت شما! 🎁';

  @override
  String get onlineStatus => 'آنلاین';

  @override
  String get offlineStatus => 'آفلاین';

  @override
  String get typingStatus => 'در حال تایپ...';

  @override
  String lastSeen(String time) {
    return 'آخرین حضور: $time';
  }

  @override
  String get typeSomething => 'چیزی تایپ کن...';

  @override
  String get deleteChatTitle => 'چت را حذف کنید';

  @override
  String get deleteChatConfirm => 'این چت برای همیشه حذف خواهد شد. مطمئنی؟';

  @override
  String get blockUserTitle => 'مسدود کردن کاربر';

  @override
  String get blockUserConfirm =>
      'آیا مطمئن هستید که می خواهید این کاربر را مسدود کنید؟';

  @override
  String get muteNotifications => 'نادیده گرفتن اعلان ها';

  @override
  String get unmuteNotifications => 'لغو نادیده گرفتن اعلان‌ها';

  @override
  String get yesterday => 'دیروز';

  @override
  String get audioMessage => 'پیام صوتی';

  @override
  String get videoMessage => 'ویدئو';

  @override
  String get fileMessage => 'فایل';

  @override
  String get markAllRead => 'همه را به عنوان خوانده شده علامت گذاری کنید';

  @override
  String get clearAll => 'پاک کردن همه';

  @override
  String get notificationSettings => 'تنظیمات اعلان';

  @override
  String newFollowerNotif(String name) {
    return '$name شروع به دنبال کردن شما کرد.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name داستان شما را پسندید: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name در مورد داستان شما نظر داد.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'فصل جدید';
  }

  @override
  String get systemMessage => 'پیام سیستم';

  @override
  String get earlier => 'اوایل';

  @override
  String get newNotif => 'جدید';

  @override
  String get monthlyRank => 'رتبه ماهانه';

  @override
  String get allTimeRank => 'همه زمان ها';

  @override
  String get topWriters => 'نویسندگان برتر';

  @override
  String get topReaders => 'خوانندگان برتر';

  @override
  String get rankColumn => 'رتبه';

  @override
  String get scoreColumn => 'امتیاز';

  @override
  String get userColumn => 'کاربر';

  @override
  String get retention => 'حفظ';

  @override
  String get audience => 'مخاطب';

  @override
  String get avgReadingTime => 'میانگین زمان خواندن';

  @override
  String get readerRetention => 'حفظ خواننده';

  @override
  String get ageGroups => 'گروه های سنی';

  @override
  String get dailyReadsTitle => 'مطالب روزانه (14 روز گذشته)';

  @override
  String get noDailyData => 'هنوز اطلاعات روزانه وجود ندارد.';

  @override
  String get dailyDataDesc =>
      'در اینجا با شروع خواندن، نمودار مبتنی بر تاریخ را مشاهده خواهید کرد.';

  @override
  String get noReadingData => 'هنوز اطلاعات خواندنی وجود ندارد.';

  @override
  String get readingDataDesc =>
      'وقتی خوانندگان فصل ها را می خوانند، نمودار ظاهر می شود.';

  @override
  String get realReadingStats => 'آمار خواندن واقعی به فصل';

  @override
  String get noAudienceData => 'داده های مخاطب کافی نیست.';

  @override
  String get audienceDataDesc => 'با افزایش مخاطب، داده ها ظاهر می شوند.';

  @override
  String get writerSubscription => 'اشتراک نویسنده';

  @override
  String get subscribe => 'مشترک شوید';

  @override
  String get subscribed => 'مشترک شد';

  @override
  String subscriptionInfo(int amount) {
    return 'اشتراک: $amount سکه / ماه';
  }

  @override
  String get subscribeConfirm => 'آیا می خواهید مشترک شوید؟';

  @override
  String subscribeDesc(String name, int amount) {
    return 'با اشتراک ماهانه از نویسنده $name حمایت کنید.\n\nهزینه: $name سکه';
  }

  @override
  String get insufficientCoinsSub => 'تعادل ناکافی رفتن به فروشگاه؟';

  @override
  String get subscriptionSuccess => 'با موفقیت مشترک شد!';

  @override
  String get subscriptionRevenue => 'بهره مندی از مزیت درآمد';

  @override
  String get shareQuote => 'نقل قول را به اشتراک بگذارید';

  @override
  String get shareAsImage => 'اشتراک گذاری به عنوان تصویر';

  @override
  String get shareOnInstagram => 'به اشتراک بگذارید';

  @override
  String quoteFromStory(String storyTitle) {
    return 'نقل قول از $storyTitle...';
  }

  @override
  String get codexOriginal => 'کدکس اصلی';

  @override
  String get subscriptionApply => 'برنامه مشترک نویسنده';

  @override
  String get subscriptionActive => 'اشتراک فعال';

  @override
  String get subscriptionPending => 'درخواست اشتراک در انتظار';

  @override
  String get subscriptionDialogTitle => 'درخواست اشتراک';

  @override
  String get subscriptionRequirementMsg =>
      'برای کسب درآمد و باز کردن اشتراک، باید موارد زیر را رعایت کنید:';

  @override
  String get subscriptionRequirement1 => 'حداقل 1 کتاب منتشر کنید';

  @override
  String get subscriptionRequirement2 => '10000 در کل خوانده شده';

  @override
  String get verificationRequirement3 => '1000 فالوور';

  @override
  String get verificationRequirementMsg =>
      'برای نشان تأیید شده (تیک آبی)، باید موارد زیر را داشته باشید:';

  @override
  String get verificationApply => 'برنامه تأیید حساب';

  @override
  String get verificationPending => 'درخواست تأیید در انتظار';

  @override
  String get verificationActive => 'حساب تایید شده';

  @override
  String get sendApplication => 'ارسال درخواست';

  @override
  String get cleanupFeatured => 'پاکسازی ورودی های نامعتبر';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'ورودی های نامعتبر $count را پاک کرد.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'مشترک شدن در $name!';
  }

  @override
  String get subscribeBenefit =>
      'به محتوای انحصاری دسترسی داشته باشید و از نویسنده خود حمایت کنید.';

  @override
  String get startSubscription => 'شروع اشتراک';

  @override
  String get searchPlaceholder => 'جستجوی کتاب یا نویسنده...';

  @override
  String get noResultsFound => 'هیچ نتیجه ای یافت نشد';

  @override
  String get offlineSyncError => 'همگام سازی داده های آفلاین انجام نشد.';

  @override
  String get minWithdrawLimit => 'حداقل محدودیت برداشت';

  @override
  String get minWithdrawLimitShort => 'حداقل برداشت';

  @override
  String get insufficientLimit => 'حد ناکافی';

  @override
  String get giftAndSales => 'هدایا و فروش فصل';

  @override
  String get subscriptionEarnings => 'درآمد اشتراک';

  @override
  String get grossEarnings => 'درآمد ناخالص:';

  @override
  String get deductionRate => 'نرخ کسر:';

  @override
  String get netEarnings => 'سود خالص:';

  @override
  String get subscriptionIncome => 'درآمد اشتراک';

  @override
  String get chapterSaleIncome => 'فصل درآمد فروش';

  @override
  String get unknownReader => 'خواننده ناشناس';

  @override
  String get globalPaymentInfo => 'شناسه Swift / Payoneer / Wallet';

  @override
  String get sponsoredAd => 'آگهی حمایت شده';

  @override
  String get adDescription => 'با دریافت حق بیمه، تبلیغات را حذف کنید!';

  @override
  String get lookNow => 'اکنون بررسی کنید';

  @override
  String crossedPathMsg(String roadName) {
    return 'شما از مسیرهای $roadName عبور کردید';
  }

  @override
  String get reportUser => 'گزارش کاربر';

  @override
  String get reportReasonDesc => 'لطفا دلیل خود را بیان کنید:';

  @override
  String get reason => 'دلیل...';

  @override
  String get userUnblocked => 'کاربر رفع انسداد شد.';

  @override
  String get youBlockedThisUser =>
      'شما این کاربر را مسدود کردید. امکان ارسال پیام وجود ندارد.';

  @override
  String get editMessage => 'ویرایش کنید';

  @override
  String get deleteMessage => 'حذف پیام';

  @override
  String get replyMessage => 'پاسخ دهید';

  @override
  String get messageDeleted => 'این پیام حذف شد';

  @override
  String get messageEdited => '(ویرایش شده)';

  @override
  String get you => 'شما';

  @override
  String get privacyPolicyTitle => 'سیاست حفظ حریم خصوصی';

  @override
  String get termsOfUseTitle => 'شرایط استفاده';

  @override
  String get privacyPolicyContent =>
      'سیاست حفظ حریم خصوصی و حفاظت از داده ها\nآخرین به روز رسانی: 27 دسامبر 2025\n\n1. مقدمه\nCodex (\"برنامه\"، \"ما\")، متعهد به محافظت از حریم خصوصی کاربران ما (\"کاربر\"، \"شما\") است. این خط مشی رازداری به تفصیل توضیح می دهد که چگونه داده های شخصی شما هنگام استفاده از برنامه تلفن همراه ما جمع آوری، پردازش، ذخیره و به اشتراک گذاشته می شود.\n\n2. داده های جمع آوری شده\nبرای ارائه و بهبود خدمات خود، انواع داده های زیر را جمع آوری می کنیم:\n\nالف. اطلاعاتی که ارائه می کنید:\n• اطلاعات حساب: آدرس ایمیل، نام کاربری، رمز عبور (رمزگذاری شده)، و عکس نمایه ارائه شده در هنگام ثبت نام.\n• محتوای کاربر (UGC): داستان های نوشته شده، کتاب ها، محتوای فصل، نظرات، نظرات درون خطی، و فهرست های خواندن ایجاد شده است.\n• ارتباط: مکاتبه با تیم پشتیبانی ما.\n\nب. اطلاعات جمع آوری شده به صورت خودکار:\n• اطلاعات دستگاه: مدل دستگاه، نسخه سیستم عامل، شناسه های منحصر به فرد دستگاه (شناسه دستگاه)، آدرس IP.\n• داده های استفاده: مدت زمان خواندن، صفحات مشاهده شده، کلیک ها، تعاملات، و سابقه پیمایش درون برنامه ای.\n• داده های موقعیت مکانی: داده های موقعیت مکانی عمومی (سطح کشور/شهر) ممکن است برای تجزیه و تحلیل استفاده شود (بدون ردیابی دقیق GPS).\n\n3. هدف از استفاده از داده ها\nما از داده های جمع آوری شده برای اهداف زیر استفاده می کنیم:\n• ارائه خدمات: برای ارائه ویژگی های اصلی (خواندن/نوشتن داستان).\n• شخصی سازی: برای توصیه کتاب های متناسب با علایق شما و نمایش تبلیغات مرتبط.\n• امنیت: برای جلوگیری از کلاهبرداری، مسدود کردن محتوای هرزنامه و دسترسی ایمن به حساب.\n• تجزیه و تحلیل: برای اندازه گیری عملکرد برنامه و رفع اشکال.\n• تعهدات قانونی: برای پاسخگویی به درخواست های قانونی.\n\n4. خدمات شخص ثالث و اشتراک گذاری\nداده های شما ممکن است با ارائه دهندگان خدمات شخص ثالث مورد اعتماد زیر برای عملیات برنامه به اشتراک گذاشته شود:\n\n• Google Firebase:\n  - احراز هویت: برای احراز هویت امن.\n  - Firestore & Storage: برای ذخیره داده ها و تصاویر خود در فضای ابری.\n  - تجزیه و تحلیل: برای تجزیه و تحلیل ناشناس آمار استفاده.\n  - Crashlytics: برای بررسی گزارش های خرابی برنامه.\n\n• Google AdMob:\n  - از شناسه های دستگاه (شناسه تبلیغاتی) برای ارائه تبلیغات شخصی سازی شده در برنامه استفاده می کند.\n\n5. امنیت داده ها\nداده های شما توسط پروتکل های امنیتی استاندارد صنعتی (رمزگذاری SSL/TLS) محافظت می شود و در سرورهای Firebase ایمن ذخیره می شود. با این حال، هیچ انتقالی از طریق اینترنت را نمی توان 100٪ ایمن تضمین کرد.\n\n6. حریم خصوصی کودکان\nبرنامه ما برای کودکان زیر 13 سال در نظر گرفته نشده است. اگر متوجه شویم که آگاهانه داده های شخصی یک کودک زیر 13 سال را جمع آوری کرده ایم، بلافاصله آن را حذف خواهیم کرد.\n\n7. حذف داده ها (حذف حساب)\nکاربران می توانند در هر زمانی که بخواهند با استفاده از گزینه \"حذف حساب\" در تنظیمات، حساب کاربری و تمام داده های شخصی خود را برای همیشه حذف کنند. فرآیند حذف غیرقابل برگشت است و تمام مطالب (داستان ها، نظرات) از پایگاه داده حذف یا ناشناس می شوند.\n\n8. با ما تماس بگیرید\nاگر در مورد این سیاست سوالی دارید، لطفا با ما تماس بگیرید:\nایمیل: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'شرایط استفاده (EULA)\nآخرین به روز رسانی: 27 دسامبر 2025\n\n1. احزاب و پذیرش\nاین شرایط استفاده یک قرارداد الزام آور بین هر کسی است که برنامه Codex (\"کاربر\") و Codex (\"شرکت\") را دانلود و استفاده می کند. با استفاده از برنامه، شما با این شرایط موافقت می کنید.\n\n2. امنیت حساب\n• کاربران شخصاً مسئول امنیت حساب خود هستند.\n• اشتراک گذاری رمز عبور اکیدا ممنوع است.\n• ایجاد اکانت از طرف دیگران یا اکانت جعل هویت مجاز نیست.\n\n3. سیاست محتوا و رفتار کاربر (UGC)\nCodex به کاربران امکان تولید محتوا را می دهد. اقدامات زیر اکیداً ممنوع است و منجر به فسخ دائمی حساب (ممنوع) می شود:\n\nالف. محتوای ممنوعه:\n• سخنان نفرت انگیز: تبعیض و توهین بر اساس نژاد، مذهب، جنسیت، گرایش جنسی، یا منشاء قومی.\n• خشونت و قلدری: تهدید، آزار و اذیت، تشویق به خودکشی، یا متون حاوی خشونت شدید.\n• پورنوگرافی: مطالب صریح جنسی و هر محتوایی که کودک آزاری داشته باشد.\n• فعالیت های غیرقانونی: قاچاق مواد مخدر، فروش اسلحه، یا تحریک به جرم.\n\nب. هرزنامه و دستکاری:\n• نظرات تکراری، تعداد خواندن جعلی، یا دستکاری سیستم.\n\n4. مالکیت معنوی و کپی رایت\n• حقوق نویسنده: حق چاپ داستان ها و کتاب های نوشته شده در Codex 100% متعلق به شماست. Codex هیچ مالکیتی بر کار شما ندارد.\n• اعطای مجوز: با آپلود محتوا در برنامه، به Codex یک مجوز جهانی و بدون حق امتیاز برای نمایش، انتشار، تبلیغ و ذخیره این محتوا در برنامه اعطا می کنید.\n• نقض حق چاپ: کپی برداری از اثر شخص دیگری بدون اجازه (سرقت علمی) ممنوع است. محتوای متخلف حذف خواهد شد و حساب های متخلفان مکرر بسته خواهد شد.\n\n5. اشتراک و محصولات مجازی (سکه)\n• سیستم سکه: «سکه‌های» خریداری شده در اپلیکیشن، محصولات مجازی هستند و ارز واقعی نیستند.\n• سیاست بازپرداخت: با توجه به ماهیت کالاهای دیجیتال، خرید سکه غیرقابل استرداد است.\n• مدل درآمد: نویسندگان می توانند در چارچوب قوانین و آستانه های تعیین شده توسط Codex، پرداخت های دریافت شده از طریق سیستم اشتراک را درخواست کنند.\n\n6. سلب مسئولیت\nبرنامه \"همانطور که هست\" ارائه شده است. Codex عملکرد بدون وقفه یا بدون خطا یا حفاظت از داده ها را در برابر همه ضررها تضمین نمی کند. Codex مسئولیتی در قبال محتوای به اشتراک گذاشته شده توسط کاربر ندارد.\n\n7. تغییرات\nCodex این حق را برای خود محفوظ می دارد که در هر زمان این شرایط را به روز کند. تغییرات عمده در داخل برنامه اطلاع رسانی خواهد شد.';

  @override
  String get genreTraveler => 'ژانر مسافر';

  @override
  String get marathonRunner => 'دونده ماراتن';

  @override
  String get speedReader => 'سرعت خوان';

  @override
  String get libraryWorm => 'کرم کتابخانه';

  @override
  String get loyalReader => 'خواننده وفادار';

  @override
  String get consistencyKing => 'قوام پادشاه';

  @override
  String get bestSeller => 'پرفروش ترین';

  @override
  String get lordOfWords => 'پروردگار کلمات';

  @override
  String get firstStep => 'مرحله اول';

  @override
  String get sharer => 'اشتراک‌گذار';

  @override
  String get patron => 'حامی';

  @override
  String get founder => 'عضو موسس';

  @override
  String get level => 'سطح';

  @override
  String get locked => 'قفل شده است';

  @override
  String get writersOfTheDay => 'نویسندگان روز';

  @override
  String get noCommentsYet => 'هنوز نظری وجود ندارد.';

  @override
  String get storyWorld => 'دنیای داستان';

  @override
  String get exploreStoryWorld => 'دنیای داستان را کاوش کنید';

  @override
  String get worldAndGlossary => 'جهان و واژه نامه';

  @override
  String get timeline => 'جدول زمانی';

  @override
  String get addCharacter => 'اضافه کردن کاراکتر';

  @override
  String get editCharacter => 'ویرایش شخصیت';

  @override
  String get charNameLabel => 'نام';

  @override
  String get charRoleLabel => 'نقش (مثلاً: قهرمان داستان)';

  @override
  String get charDescLabel => 'صفات/شخصیت';

  @override
  String get noCharactersYet => 'هنوز هیچ شخصیتی اضافه نشده است.';

  @override
  String get unnamed => 'بی نام';

  @override
  String get newEntry => 'ورودی جدید';

  @override
  String get termNameLabel => 'نام اصطلاح';

  @override
  String get descriptionLabel => 'توضیحات';

  @override
  String get typeLocation => 'مکان';

  @override
  String get typeTerm => 'مدت';

  @override
  String get typeLocationLabel => 'مکان';

  @override
  String get typeTermLabel => 'مدت';

  @override
  String get typeItem => 'مورد';

  @override
  String get typeMagic => 'سحر و جادو';

  @override
  String get noDescription => 'بدون شرح';

  @override
  String get addEvent => 'افزودن رویداد';

  @override
  String get eventHint => 'نکته رویداد';

  @override
  String get addToPlaylist => 'به لیست اضافه کنید';

  @override
  String get createPlaylist => 'فهرست جدید ایجاد کنید';

  @override
  String get playlistNameHint => 'نام فهرست (مثلاً: بهترین داستان های ترسناک)';

  @override
  String get noPlaylists => 'شما هیچ لیستی ندارید';

  @override
  String get noPublicPlaylists => 'هیچ لیست عمومی برای این کاربر وجود ندارد.';

  @override
  String get addedToPlaylist => 'به لیست اضافه شد';

  @override
  String get removedFromPlaylist => 'از لیست حذف شد';

  @override
  String get deletePlaylistQuestion =>
      'آیا مطمئن هستید که می خواهید این لیست را حذف کنید؟';

  @override
  String get discussionTitle => 'بحث ها';

  @override
  String get discussionPlaceholder => 'نظرات خود را به اشتراک بگذارید...';

  @override
  String get globalFeed => 'جهانی';

  @override
  String get followingFeed => 'دنبال کردن';

  @override
  String get repost => 'بازنشر کنید';

  @override
  String get reply => 'پاسخ دهید';

  @override
  String get loadMore => 'بارگذاری بیشتر';

  @override
  String characterLimit(int count) {
    return 'باقیمانده: $count';
  }

  @override
  String get reposted => 'بازنشر شد';

  @override
  String get discussionDetailTitle => 'جزئیات بحث';

  @override
  String get discussionDeleted => 'این بحث حذف شد';

  @override
  String get commentsTitle => 'نظرات';

  @override
  String get noComments => 'هنوز نظری وجود ندارد.';

  @override
  String get writeComment => 'نظر بنویس...';

  @override
  String replyingTo(String userName) {
    return 'در حال پاسخ به $userName';
  }

  @override
  String get hintReply => 'پاسخ را بنویسید...';

  @override
  String get hintComment => 'نظر بنویس...';

  @override
  String get selectStory => 'داستان را انتخاب کنید';

  @override
  String get searchBook => 'جستجوی کتاب ...';

  @override
  String get noResults => 'هیچ نتیجه ای وجود ندارد.';

  @override
  String get anonymous => 'ناشناس';

  @override
  String get emptyFollowing => 'فید زیر خالی است.';

  @override
  String get quoteShared => 'نقل قول به اشتراک گذاشته شد!';

  @override
  String get quote => 'نقل قول';

  @override
  String get quoteSubtitle => 'با نظر به اشتراک بگذارید';

  @override
  String get reportReason => 'گزارش دلیل...';

  @override
  String get writeSomething => 'چیزی بنویس...';

  @override
  String get authorLabel => 'نویسنده';

  @override
  String get readButton => 'بخوانید';

  @override
  String shareText(String content) {
    return '$content \n\nبه اشتراک گذاشته شده در برنامه Codex.';
  }

  @override
  String get timeJustNow => 'همین الان';

  @override
  String timeMinutes(int count) {
    return '$count دقیقه پیش';
  }

  @override
  String timeHours(int count) {
    return '$count ساعت پیش';
  }

  @override
  String timeDays(int count) {
    return '$count روز پیش';
  }

  @override
  String get popularSearches => 'جستجوهای محبوب';

  @override
  String get discussionsTab => 'بحث ها';

  @override
  String get booksTab => 'کتاب ها';

  @override
  String get noDiscussionFound => 'هیچ بحث منطبقی پیدا نشد.';

  @override
  String get incomeSection => 'درآمد';

  @override
  String get blockUser => 'کاربران مسدود شده';

  @override
  String get noBlockedUsers => 'هیچ کاربر مسدود شده ای وجود ندارد.';

  @override
  String get unblockSuccess => 'کاربر رفع انسداد شد.';

  @override
  String get userBlocked => 'کاربر مسدود شده است';

  @override
  String get reportSent => 'گزارش ارسال شد.';

  @override
  String get userBlockedDescription =>
      'شما نمی توانید این نمایه را مشاهده کنید زیرا این کاربر را مسدود کرده اید.';

  @override
  String get unblockUserCapital => 'رفع انسداد';

  @override
  String get addToList => 'به لیست اضافه کنید';

  @override
  String get createNewList => 'فهرست جدید ایجاد کنید';

  @override
  String get listNameHint => 'نام فهرست (مثلاً: داستان های غم انگیز)';

  @override
  String get noListsYet => 'شما هنوز لیستی ندارید.';

  @override
  String get untitledList => 'لیست بدون عنوان';

  @override
  String get seeAll => 'مشاهده همه';

  @override
  String get noTrendingTags => 'هنوز هیچ برچسب پرطرفداری وجود ندارد';

  @override
  String get quickSearch => 'جستجوی سریع';

  @override
  String get trendingTitle => 'پرطرفدار برای شما';

  @override
  String get confirmPassword => 'رمز عبور جدید را تأیید کنید';

  @override
  String get passwordsDoNotMatch => 'گذرواژه ها مطابقت ندارند.';

  @override
  String get usernameAlreadyExists =>
      'نام کاربری قبلاً گرفته شده است، لطفاً نام کاربری دیگری را امتحان کنید.';

  @override
  String get googleAccountRestored => 'حساب قدیمی با موفقیت بازیابی شد.';

  @override
  String get ageRequiredForGoogle =>
      'لطفاً تاریخ تولد را برای ادامه انتخاب کنید.';

  @override
  String get emailAlreadyInUse => 'ایمیل از قبل در حال استفاده است.';

  @override
  String get weakPassword => 'رمز عبور خیلی ضعیف است';

  @override
  String get passwordWrong => 'رمز عبور نادرست';

  @override
  String get logoutConfirmation =>
      'آیا مطمئن هستید که می خواهید از سیستم خارج شوید؟';

  @override
  String get pioneerBadge => 'پیشگام';

  @override
  String get pioneerBadgeDesc => 'عضو اولیه Codex';

  @override
  String registrationRank(int rank) {
    return 'رتبه ثبت نام: $rank';
  }

  @override
  String get verifiedBadge => 'تایید شده است';

  @override
  String get verifiedBadgeDesc => 'نویسنده تایید شده';

  @override
  String get wordHunterDesc => '10000 کلمه پیدا شد';

  @override
  String get chapterBeastDesc => '50 فصل را بخوانید';

  @override
  String get genreTravelerDesc => 'در 5 ژانر مختلف بخوانید';

  @override
  String get marathonRunnerDesc => '3 ساعت بدون وقفه بخوانید';

  @override
  String get speedReaderDesc => 'یک کتاب را در یک روز تمام کرد';

  @override
  String get libraryWormDesc => '20 کتاب به کتابخانه اضافه شد';

  @override
  String get loyalReaderDesc => 'برای 7 روز متوالی وارد سیستم شده است';

  @override
  String get consistencyKingDesc => 'یک ماه هر روز نوشت';

  @override
  String get bestSellerDesc => 'به 1000 خواننده رسید';

  @override
  String get lordOfWordsDesc => 'بیش از 100000 کلمه نوشت';

  @override
  String get firstStepDesc => 'اولین داستان منتشر شد';

  @override
  String get sharerDesc => '10 داستان را با دوستان به اشتراک گذاشت';

  @override
  String get patronDesc => 'از یک نویسنده با سکه حمایت کرد';

  @override
  String get founderDesc => 'یکی از 100 عضو اول';

  @override
  String get like => 'مانند';

  @override
  String get nope => 'نه';

  @override
  String get superLike => 'فوق العاده لایک';

  @override
  String get swipeLimitReached => 'به محدودیت روزانه تند کشیدن رسید!';

  @override
  String get hour => 'ساعت';

  @override
  String get minute => 'دقیقه';

  @override
  String get second => 'ثانیه';

  @override
  String get charImageLabel => 'تصویر شخصیت';

  @override
  String get editEntry => 'ویرایش ورودی';

  @override
  String get type => 'تایپ کنید';

  @override
  String get noEntriesYet => 'هنوز هیچ ورودی وجود ندارد.';

  @override
  String get editEvent => 'ویرایش رویداد';

  @override
  String get noEventsYet => 'هنوز هیچ رویدادی وجود ندارد.';

  @override
  String get search => 'جستجو کنید';

  @override
  String get matureContentInfo =>
      'آیا این داستان حاوی محتوای بزرگسالان (خشونت، عامیانه، یا جنسیت) است؟';

  @override
  String get freeChaptersCount => 'تعداد فصل های رایگان';

  @override
  String get storyTitleHint => 'به داستان خود عنوان بدهید...';

  @override
  String get freeChaptersCountLabel => 'تعداد فصل های رایگان';

  @override
  String get storySummaryHint => 'یک خلاصه کوتاه برای خوانندگان قلاب بنویسید.';

  @override
  String get trending => 'پرطرفدار';

  @override
  String get newLabel => 'جدید';

  @override
  String get mostPopularWork => 'محبوب ترین کار';

  @override
  String get joinedAt => 'در پیوست';

  @override
  String get socialMedia => 'رسانه های اجتماعی';

  @override
  String get months => 'ماه ها';

  @override
  String get paymentMethodInfo => 'اطلاعات روش پرداخت';

  @override
  String get paymentMethodHint => 'روش پرداخت را انتخاب یا اضافه کنید';

  @override
  String get systemDeduction => 'کسر سیستم';

  @override
  String get popularFeed => 'فید محبوب';

  @override
  String get discussionSearchHint => 'جستجوی کتاب، موضوع یا برچسب...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مشاهده $count پاسخ',
      one: 'مشاهده ۱ پاسخ',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count داستان',
      one: '۱ داستان',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'لیست \"$name\" را بررسی کنید! حاوی داستان های $name است.';
  }

  @override
  String get sharePost => 'به اشتراک بگذارید';

  @override
  String get noDiscussions => 'اینجا ساکت سکوت را بشکن!';

  @override
  String get social => 'اجتماعی';

  @override
  String get system => 'سیستم';

  @override
  String get notificationsTitle => 'اطلاعیه ها';

  @override
  String get unblockUser => 'رفع انسداد';

  @override
  String get charactersLabel => 'شخصیت ها';

  @override
  String get today => 'امروز';

  @override
  String get startDiscussion => 'شروع بحث';

  @override
  String get reportPost => 'گزارش دهید';

  @override
  String get legalSection => 'قانونی';

  @override
  String get noTrending => 'هنوز هیچ روندی وجود ندارد';

  @override
  String get amount => 'مقدار';

  @override
  String get invalidFeaturedCleared => 'ورودی های نامعتبر برجسته پاک شد.';

  @override
  String get blockConfirmation =>
      'آیا مطمئن هستید که می خواهید این کاربر را مسدود کنید؟';

  @override
  String get recommendationsForYou => 'توصیه هایی برای شما';

  @override
  String get noRecommendations => 'هنوز هیچ توصیه ای وجود ندارد.';

  @override
  String get noStoriesFound => 'داستانی یافت نشد';

  @override
  String get users => 'کاربران';

  @override
  String get searchForUsers => 'برای جستجوی کاربران تایپ کنید...';

  @override
  String get noUsersFound => 'هیچ کاربری پیدا نشد';

  @override
  String get requests => 'درخواست ها';

  @override
  String get matches => 'مسابقات';

  @override
  String get noMatchesYet => 'هنوز هیچ مسابقه ای وجود ندارد.';

  @override
  String get selected => 'انتخاب شده است';

  @override
  String get mostLikedChapter => 'فصل پرطرفدار';

  @override
  String get cantMessage => 'امکان ارسال پیام وجود ندارد';

  @override
  String get copy => 'کپی کنید';

  @override
  String get addSection => 'افزودن بخش';

  @override
  String get popularTags => 'برچسب های محبوب';

  @override
  String get writerStats => 'آمار نویسنده';

  @override
  String get mustLogin => 'شما باید وارد شوید';

  @override
  String get readyToExploreWorld => 'برای کشف دنیاهای جدید آماده اید؟';

  @override
  String get viewWorld => 'مشاهده جهان';

  @override
  String get resume => 'رزومه';

  @override
  String get finish => 'پایان';

  @override
  String get tags => 'برچسب ها';

  @override
  String get adultContentWarning => 'هشدار محتوای بزرگسالان (18+)';

  @override
  String get freeChapters => 'فصل های رایگان';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'کاربر';

  @override
  String get photoSent => '📸 عکس ارسال شد';

  @override
  String get photoMessage2 => '📸 عکس';

  @override
  String get contentLoadError => 'خطا در بارگیری محتوا.';

  @override
  String get paymentError => 'خطای پرداخت';

  @override
  String get errorGeneric => 'خطا';

  @override
  String get storyLanguage => 'زبان داستان';

  @override
  String get contentLanguagePref => 'ترجیح زبان محتوا';

  @override
  String get contentLangDesc =>
      'دوست دارید محتوای کدام زبان را در صفحه کاوش ببینید؟';

  @override
  String get contentSection => 'محتوا';

  @override
  String get chinese => 'چینی';

  @override
  String get hindi => 'هندی';

  @override
  String get portuguese => 'پرتغالی';

  @override
  String get japanese => 'ژاپنی';

  @override
  String get arabic => 'عربی';

  @override
  String get korean => 'کره ای';

  @override
  String get sendFeedback => 'ارسال بازخورد';

  @override
  String get feedbackPlaceholder => 'نوشتن خطا، پیشنهاد یا شکایت...';

  @override
  String get feedbackSent => 'پیام ارسال شد!';

  @override
  String get noFeedback => 'هنوز پیامی وجود ندارد.';

  @override
  String get writeReply => 'پاسخ خود را بنویسید...';

  @override
  String get replySent => 'پاسخ ارسال شد!';

  @override
  String get systemAndFeedback => 'سیستم';

  @override
  String get signature => 'امضا';

  @override
  String get codexTeam => 'تیم CODEX';

  @override
  String get feedbackTitle => 'بازخورد';

  @override
  String get feedbackSubtitle => 'ما دوست داریم از شما بشنویم!';

  @override
  String get feedbackHint => 'نظرات خود را اینجا بنویسید...';

  @override
  String get feedbackError =>
      'بازخورد ارسال نشد. لطفاً بعداً دوباره امتحان کنید.';

  @override
  String get feedbackTypeLabel => 'نوع بازخورد';

  @override
  String get bugReport => 'گزارش اشکال';

  @override
  String get featureRequest => 'درخواست ویژگی';

  @override
  String get generalFeedback => 'بازخورد عمومی';

  @override
  String get selectFeedbackType => 'نوع بازخورد را انتخاب کنید';

  @override
  String get feedbackTypeRequired => 'نوع بازخورد مورد نیاز است.';

  @override
  String get yourMessage => 'پیام شما';

  @override
  String get adminReply => 'پاسخ مدیر';

  @override
  String get waitingForReply => 'منتظر پاسخ...';

  @override
  String get updateAvailableTitle => 'به روز رسانی جدید در دسترس است!';

  @override
  String get updateAvailableDesc =>
      'برای تجربه بهتر و ویژگی های جدید آپدیت را دانلود کنید.';

  @override
  String get updateRequiredDesc =>
      'برای ادامه استفاده از برنامه باید این به‌روزرسانی را نصب کنید.';

  @override
  String get updateNowButton => 'اکنون به روز رسانی کنید';

  @override
  String get updateLaterButton => 'بعدا';

  @override
  String get updateRequiredWarning => 'این به روز رسانی مورد نیاز است';

  @override
  String get tutorialHomeWalletTitle => 'کیف پول و فروشگاه';

  @override
  String get tutorialHomeWalletDesc =>
      'موجودی Codex Coin خود را ببینید و سکه های جدید را از فروشگاه خریداری کنید.';

  @override
  String get tutorialHomeNotificationsTitle => 'اطلاعیه ها';

  @override
  String get tutorialHomeNotificationsDesc =>
      'اعلان های فوری در مورد استوری ها و دنبال کنندگان جدید خود دریافت کنید.';

  @override
  String get tutorialHomeChatTitle => 'پیام ها';

  @override
  String get tutorialHomeChatDesc => 'با سایر نویسندگان و خوانندگان پیام دهید.';

  @override
  String get tutorialHomeForumTitle => 'انجمن و بحث';

  @override
  String get tutorialHomeForumDesc =>
      'از اینجا برای تعامل با جامعه و بحث در مورد موضوعات استفاده کنید.';

  @override
  String get tutorialHomeWriteTitle => 'داستان بنویس';

  @override
  String get tutorialHomeWriteDesc =>
      'روی این دکمه کلیک کنید تا داستان خود را بسازید و آن را به دنیا اعلام کنید.';

  @override
  String get tutorialHomeProfileTitle => 'نمایه من';

  @override
  String get tutorialHomeProfileDesc =>
      'برای مدیریت استوری ها و تنظیمات نمایه خود به اینجا بروید.';

  @override
  String get tutorialHomeMatchTitle => 'مسابقه نویسنده';

  @override
  String get tutorialHomeMatchDesc =>
      'از این دکمه برای کشف و مطابقت با نویسندگان جدید استفاده کنید! بیایید تلاش کنیم.';

  @override
  String get tutorialChatNewMsgTitle => 'پیام جدید';

  @override
  String get tutorialChatNewMsgDesc => 'یک چت جدید از اینجا شروع کنید.';

  @override
  String get tutorialChatSearchTitle => 'جستجو کنید';

  @override
  String get tutorialChatSearchDesc => 'در چت های موجود خود جستجو کنید.';

  @override
  String get tutorialProfileEditTitle => 'ویرایش نمایه';

  @override
  String get tutorialProfileEditDesc =>
      'بیو، نام کاربری و عکس های نمایه خود را در اینجا به روز کنید.';

  @override
  String get tutorialProfileSettingsTitle => 'تنظیمات';

  @override
  String get tutorialProfileSettingsDesc =>
      'تنظیمات برگزیده برنامه، تنظیمات حریم خصوصی و طرح زمینه را در اینجا مدیریت کنید.';

  @override
  String get tutorialSearchTitle => 'جستجوی جامع';

  @override
  String get tutorialSearchDesc =>
      'جستجو بر اساس نام داستان، نویسنده یا کلمات کلیدی.';

  @override
  String get tutorialSearchCategoriesTitle => 'دسته بندی ها';

  @override
  String get tutorialSearchCategoriesDesc =>
      'داستان ها را با انتخاب ژانرهای مورد علاقه خود فیلتر کنید.';

  @override
  String get tutorialDiscussionTitle => 'موضوعات بحث';

  @override
  String get tutorialDiscussionDesc =>
      'بحث‌های جاری را ببینید که در آن می‌توانید با جامعه تعامل داشته باشید.';

  @override
  String get tutorialDiscussionAddTitle => 'موضوع جدید را باز کنید';

  @override
  String get tutorialDiscussionAddDesc =>
      'از این دکمه برای شروع موضوع بحث خود استفاده کنید.';

  @override
  String get tutorialCoinPackagesTitle => 'بسته های سکه کدکس';

  @override
  String get tutorialCoinPackagesDesc =>
      'برای دسترسی به داستان های اصلی و حمایت از نویسندگان، سکه دریافت کنید.';

  @override
  String get tutorialCoinFreeTitle => 'سکه رایگان';

  @override
  String get tutorialCoinFreeDesc =>
      'با تماشای تبلیغات یا پاداش های روزانه سکه های رایگان به دست آورید.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'فیلترهای رتبه';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'بهترین های هفتگی، ماهانه یا همه زمان ها را مشاهده کنید.';

  @override
  String get tutorialLeaderboardListTitle => 'تریبون';

  @override
  String get tutorialLeaderboardListDesc =>
      'محبوب ترین نویسندگان و داستان های برنامه را کشف کنید.';

  @override
  String get tutorialCreateStoryCoverTitle => 'جلد داستان';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'برای تحت تاثیر قرار دادن خوانندگان، یک عکس روی جلد قابل توجه آپلود کنید.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'جزئیات داستان';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'داستان خود را با تنظیم عنوان، خلاصه و ژانر تعریف کنید.';

  @override
  String get tutorialWriteStatsTitle => 'آمار نویسنده';

  @override
  String get tutorialWriteStatsDesc =>
      'تعداد کل خوانده‌ها، لایک‌ها و دنبال‌کنندگان داستان‌های خود را اینجا دنبال کنید.';

  @override
  String get tutorialWriteCreateTitle => 'داستان جدید ایجاد کنید';

  @override
  String get tutorialWriteCreateDesc =>
      'تخیل خود را آزاد کنید! از این دکمه برای شروع نوشتن یک داستان جدید استفاده کنید.';

  @override
  String get tutorialReadingSettingsTitle => 'تنظیمات ظاهری';

  @override
  String get tutorialReadingSettingsDesc =>
      'اندازه فونت، نوع و رنگ پس زمینه را به دلخواه تنظیم کنید.';

  @override
  String get tutorialReadingTtsTitle => 'خواندن صدا';

  @override
  String get tutorialReadingTtsDesc =>
      'آیا می خواهید به داستان گوش دهید؟ با این دکمه خواندن صدا را شروع کنید.';

  @override
  String get tutorialReadingLikeTitle => 'لایک و نظر';

  @override
  String get tutorialReadingLikeDesc =>
      'برای حمایت از نویسنده، داستان را لایک کنید و نظرات خود را در نظرات به اشتراک بگذارید.';

  @override
  String get tutorialMatchCardTitle => 'کارت های نویسنده';

  @override
  String get tutorialMatchCardDesc =>
      'نمایه های نویسنده و داستان های محبوب را اینجا ببینید.';

  @override
  String get tutorialMatchLikeTitle => 'مانند';

  @override
  String get tutorialMatchLikeDesc =>
      'برای لایک کردن نویسنده، انگشت خود را به سمت راست بکشید یا این دکمه را فشار دهید.';

  @override
  String get tutorialMatchDislikeTitle => 'پاس';

  @override
  String get tutorialMatchDislikeDesc =>
      'انگشت خود را به چپ بکشید یا اگر علاقه ندارید این دکمه را فشار دهید.';

  @override
  String get tutorialMatchSuperLikeTitle => 'فوق العاده لایک';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'خیلی دوست داشت؟ سوپر لایک برای جلب توجه!';

  @override
  String get tutorialSkip => 'پرش';

  @override
  String get tutorialContinueReadingTitle => 'به خواندن ادامه دهید';

  @override
  String get tutorialContinueReadingDesc =>
      'داستان های خود را از جایی که متوقف کردید ادامه دهید.';

  @override
  String get tutorialStoryCardsTitle => 'کارت های داستان';

  @override
  String get tutorialStoryCardsDesc =>
      'برای شروع خواندن یا دیدن جزئیات ضربه بزنید.';

  @override
  String get tutorialLibraryTitle => 'کتابخانه شما';

  @override
  String get tutorialLibraryDesc =>
      'در اینجا به داستان‌های ذخیره‌شده، دانلودها و فهرست‌های خواندنی خود دسترسی داشته باشید.';

  @override
  String get tutorialMenuSettingsTitle => 'منو و تنظیمات';

  @override
  String get tutorialMenuSettingsDesc =>
      'تنظیمات، گزینه‌های تم، تابلوی امتیازات و موارد دیگر را در این منو پیدا کنید.';

  @override
  String get tutorialWelcomeTitle => 'به Codex خوش آمدید!';

  @override
  String get tutorialWelcomeDesc =>
      'بیایید اپلیکیشن را به شما معرفی کنیم. برای ادامه یا رد شدن از تور، روی هر جایی ضربه بزنید.';

  @override
  String get totalLabel => 'کل';

  @override
  String get reactionsLabel => 'واکنش ها';

  @override
  String get voiceNotesLabel => 'یادداشت های صوتی';

  @override
  String get recordLabel => 'ضبط کنید';

  @override
  String get noVoiceNotes => 'هنوز یادداشت صوتی وجود ندارد';

  @override
  String get firstVoiceNotePrompt => 'اولین یادداشت صوتی را بگذارید!';

  @override
  String get microphonePermissionRequired => 'اجازه میکروفون مورد نیاز است';

  @override
  String get saveVoiceNote => 'ذخیره یادداشت صوتی';

  @override
  String paragraphRecordingLabel(int index) {
    return 'ضبط صدا برای پاراگراف $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'حداکثر $time';
  }

  @override
  String get startRecordingPrompt => 'برای شروع ضبط روی دکمه ضربه بزنید';

  @override
  String get voiceNoteUploadError => 'بارگذاری یادداشت صوتی انجام نشد';

  @override
  String get report => 'گزارش دهید';

  @override
  String get podcastStudio => 'استودیو پادکست';

  @override
  String get soundEffects => 'جلوه های صوتی';

  @override
  String get startNarrationPrompt =>
      'برای شروع روایت فصل روی دکمه ضبط ضربه بزنید';

  @override
  String get narrationUploading => 'در حال آپلود روایت...';

  @override
  String get narrationUploadSuccess => 'با موفقیت آپلود شد!';

  @override
  String get narrationUploadError => 'آپلود انجام نشد';

  @override
  String get selectNarration => 'روایت را انتخاب کنید';

  @override
  String narratorLabel(String name) {
    return 'راوی: $name';
  }

  @override
  String get noNarrations => 'هنوز هیچ روایتی وجود ندارد';

  @override
  String get firstNarrationPrompt => 'ضبط اولین کتاب صوتی!';

  @override
  String get pendingNarrationsEmpty => 'بدون روایات معلق';

  @override
  String get approve => 'تایید کنید';

  @override
  String get nowPlaying => 'در حال حاضر بازی';

  @override
  String get sleepTimer => 'تایمر خواب';

  @override
  String minutesLabel(int minutes) {
    return '$minutes دقیقه';
  }

  @override
  String get endOfChapter => 'پایان فصل';

  @override
  String stopAfterMinutes(int minutes) {
    return 'بعد از $minutes دقیقه توقف کنید';
  }

  @override
  String get newAudioChapter => 'فصل جدید صوتی';

  @override
  String get editAudioChapter => 'ویرایش فصل';

  @override
  String get recordingStatusLabel => 'در حال ضبط ...';

  @override
  String get recordingCompleteLabel => 'ضبط کامل شد';

  @override
  String get rerecordLabel => 'دوباره ضبط کنید';

  @override
  String get readyToRecordLabel => 'آماده ضبط';

  @override
  String get startRecordingActionLabel => 'برای شروع ضبط روی دکمه ضربه بزنید';

  @override
  String get storyFormat => 'قالب داستان';

  @override
  String get writtenStory => 'داستان نوشته شده';

  @override
  String get writeText => 'به صورت متن بنویسید';

  @override
  String get audioStory => 'داستان صوتی';

  @override
  String get recordAudio => 'ضبط به صورت صوتی';

  @override
  String get audioStoryInfo =>
      'شما داستان خود را به صورت صوتی ضبط خواهید کرد. شما می توانید هر فصل را با میکروفون بخوانید.';

  @override
  String get effectRain => 'باران';

  @override
  String get effectThunder => 'تندر';

  @override
  String get effectWind => 'باد';

  @override
  String get effectFire => 'آتش';

  @override
  String get effectOcean => 'امواج اقیانوس';

  @override
  String get effectBirds => 'پرندگان';

  @override
  String get effectFootsteps => 'رد پا';

  @override
  String get effectDoor => 'باز شدن درب';

  @override
  String get effectKnock => 'در کوبیدن';

  @override
  String get effectGlass => 'شکستن شیشه';

  @override
  String get effectSuspense => 'تعلیق';

  @override
  String get effectRomantic => 'عاشقانه';

  @override
  String get effectHappy => 'شاد';

  @override
  String get effectSad => 'غمگین';

  @override
  String get effectHorror => 'وحشت';

  @override
  String get effectCrowd => 'جمعیت';

  @override
  String get effectCity => 'شهر';

  @override
  String get effectForest => 'جنگل';

  @override
  String get anonymousLabel => 'ناشناس';

  @override
  String get categoryNature => 'طبیعت';

  @override
  String get categoryAction => 'اقدام';

  @override
  String get categoryMusic => 'موسیقی';

  @override
  String get categoryAmbience => 'محیط';

  @override
  String get pleaseEnterChapterTitle => 'لطفا عنوان فصل را وارد کنید';

  @override
  String get pleaseRecordAudio => 'لطفا صدا را ضبط کنید';

  @override
  String get paragraph => 'پاراگراف';

  @override
  String get noPendingNarrations => 'بدون روایات معلق';

  @override
  String effectsCount(int count) {
    return 'اثرات $count';
  }

  @override
  String get studioGain => 'به دست آوردن';

  @override
  String get studioReverb => 'ریورب';

  @override
  String get studioNoiseReduction => 'کاهش نویز';

  @override
  String get micSettings => 'تنظیمات میکروفون';

  @override
  String get waveform => 'شکل موج';

  @override
  String get fromYourVoice => 'از صدای تو';

  @override
  String get listenNow => 'اکنون گوش کن';

  @override
  String get minutes => 'دقیقه';

  @override
  String get effectPiano => 'پیانو';

  @override
  String get speed => 'سرعت';

  @override
  String get likeVerb => 'مانند';

  @override
  String get studioRecording => 'در حال ضبط';

  @override
  String get studioPaused => 'مکث کرد';

  @override
  String get studioResume => 'رزومه';

  @override
  String get studioStop => 'توقف کنید';

  @override
  String get studioTrimStart => 'برش شروع';

  @override
  String get studioTrimEnd => 'پایان را برش دهید';

  @override
  String get studioDeleteSegment => 'حذف بخش';

  @override
  String get studioNoiseRemoval => 'حذف نویز';

  @override
  String get studioAudioCleaning => 'تمیز کردن صدا';

  @override
  String get studioEffectsLibrary => 'کتابخانه جلوه ها';

  @override
  String get authorNote => 'یادداشت نویسنده';

  @override
  String get listenAuthorNote => 'به یادداشت نویسنده گوش دهید';

  @override
  String get addToCollection => 'به مجموعه اضافه کنید';

  @override
  String get createCollection => 'ایجاد مجموعه';

  @override
  String get collectionName => 'نام مجموعه';

  @override
  String get myCollections => 'مجموعه های من';

  @override
  String get readyToRecord => 'آماده ضبط';

  @override
  String get script => 'اسکریپت';

  @override
  String get autoScroll => 'اسکرول خودکار';

  @override
  String get discardRecordingTitle => 'حذف ضبط';

  @override
  String get discardRecordingDesc => 'شرح ضبط را کنار بگذارید';

  @override
  String get uploadSuccess => 'بارگذاری با موفقیت انجام شد';

  @override
  String uploadFailed(String error) {
    return 'آپلود انجام نشد';
  }

  @override
  String get narrationPublishedTitle => 'روایت منتشر شد';

  @override
  String get narrationPublishedDesc => 'شرح منتشر شده روایت';

  @override
  String get micPermissionRequired => 'اجازه میکروفون مورد نیاز است';

  @override
  String get giftLabel => 'برچسب هدیه';

  @override
  String get bookmark => 'نشانک';

  @override
  String get bookmarkAdded => 'نشانک اضافه شد';

  @override
  String get bookmarkRemoved => 'نشانک حذف شد';

  @override
  String get selectGift => 'هدیه را انتخاب کنید';

  @override
  String giftSent(String name) {
    return 'هدیه ارسال شده به: $name';
  }

  @override
  String get premiumListening => 'گوش دادن پریمیوم';

  @override
  String get noCollectionsYet => 'هنوز مجموعه ای وجود ندارد.';

  @override
  String get createFirstCollection => 'اولین مجموعه خود را ایجاد کنید!';

  @override
  String storiesCount(int count) {
    return '$count داستان';
  }

  @override
  String get addedToCollection => 'به مجموعه اضافه شد';

  @override
  String get removedFromCollection => 'از مجموعه حذف شد';

  @override
  String get reviewRecording => 'بررسی ضبط';

  @override
  String get rerecord => 'ضبط مجدد';

  @override
  String get exitRecordingTitle => 'خروج از ضبط';

  @override
  String get exitRecordingMessage => 'خروج از پیام ضبط';

  @override
  String get effectAdded => 'افکت اضافه شد';

  @override
  String get cutRegions => 'برش مناطق';

  @override
  String get recording => 'در حال ضبط';

  @override
  String get ready => 'آماده است';

  @override
  String get voiceNote => 'یادداشت صوتی';

  @override
  String get ecoCancellation => 'لغو اکو';

  @override
  String get audioCompression => 'فشرده سازی صدا';

  @override
  String get scriptReading => 'خواندن';

  @override
  String get scriptWriting => 'نوشتن';

  @override
  String get scriptWritingHint => 'نکته نوشتن اسکریپت';

  @override
  String get enterScriptHint => 'راهنمای اسکریپت را وارد کنید';

  @override
  String get audioEditor => 'ویرایشگر صدا';

  @override
  String get trimAudio => 'کوتاه کردن صدا';

  @override
  String get audioEffects => 'جلوه های صوتی';

  @override
  String get fadeEffects => 'جلوه های محو شدن';

  @override
  String get backgroundMusic => 'موسیقی پس زمینه';

  @override
  String get noiseReduction => 'کاهش نویز';

  @override
  String get bassBoost => 'تقویت باس';

  @override
  String get reverb => 'ریورب';

  @override
  String get duration => 'مدت زمان';

  @override
  String get applyChanges => 'اعمال تغییرات';

  @override
  String get bgMusicRain => 'باران';

  @override
  String get bgMusicForest => 'جنگل';

  @override
  String get bgMusicPiano => 'پیانو';

  @override
  String get bgMusicLofi => 'لوفی';

  @override
  String get bgMusicOcean => 'اقیانوس';

  @override
  String get bgMusicCafe => 'کافه';

  @override
  String get equalizer => 'اکولایزر';

  @override
  String get bass => 'باس';

  @override
  String get treble => 'سه گانه';

  @override
  String get reset => 'بازنشانی کنید';

  @override
  String get addBookmark => 'اضافه کردن نشانک';

  @override
  String get bookmarks => 'نشانک ها';

  @override
  String get noBookmarks => 'هنوز هیچ نشانکی وجود ندارد.';

  @override
  String get downloadForOffline => 'دانلود آفلاین';

  @override
  String get downloading => 'در حال دانلود...';

  @override
  String get deleteDownload => 'حذف دانلود';

  @override
  String get deleteDownloadConfirm => 'حذف دانلود تایید';

  @override
  String get shareAtTime => 'در زمان به اشتراک بگذارید';

  @override
  String get searchWord => 'جستجوی کلمه';

  @override
  String get chapterTitle => 'عنوان فصل';

  @override
  String get apply => 'درخواست کنید';

  @override
  String get maxDistance => 'حداکثر فاصله';

  @override
  String get defaultUserName => 'کاربر';

  @override
  String get insufficientCoinsForSuperLike =>
      'سکه های ناکافی برای انتخاب ویرایشگر!';

  @override
  String get km => 'کیلومتر';

  @override
  String get storyNotFound => 'داستان پیدا نشد';

  @override
  String get continueListening => 'به گوش دادن ادامه دهید';

  @override
  String get continueReadingPrefix => 'جایی که رفتی:';

  @override
  String get startListening => 'شروع به گوش دادن کنید';

  @override
  String get minutesAbbr => 'دقیقه';

  @override
  String get audioNote => 'یادداشت صوتی';

  @override
  String get commentAction => 'نظر دهید';

  @override
  String get commentNotificationTitle => 'نظر جدید در مورد داستان شما! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username در مورد یک نقل قول نظر داد: \"$username\"';
  }

  @override
  String get tokenError => 'اطلاعات رمز در دسترس نیست.';

  @override
  String get socialLikeNotifTitle => 'لایک جدید';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name پست شما را پسندید: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'پاسخ جدید';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name به پست شما پاسخ داد: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'نقل شده';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name پست شما را نقل کرد: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'بازنشر شد';

  @override
  String socialRepostNotifBody(String name) {
    return '$name پست شما را بازنشر کرد.';
  }

  @override
  String get codexCoinRateTR => '1 سکه کدکس = 3.00 لیر';

  @override
  String get codexCoinRateUSD => '1 سکه کدکس = 0.20';

  @override
  String codexCoinLabel(int amount) {
    return 'مقدار CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'مدیریت و تنظیمات';

  @override
  String get loginRequired => 'لطفا وارد شوید';

  @override
  String get noDrafts => 'هیچ پیش نویسی یافت نشد.';

  @override
  String get defaultShareText => 'نقل قول از داستان های Codex ...';

  @override
  String get requiredField => 'این فیلد الزامی است';

  @override
  String get passwordMismatch => 'گذرواژه ها مطابقت ندارند';

  @override
  String get other => 'دیگر';

  @override
  String get postUpdated => 'پست به روز شد!';

  @override
  String get commentDeleted => 'نظر حذف شد!';

  @override
  String get editComment => 'ویرایش نظر';

  @override
  String get commentUpdated => 'نظر به روز شد!';

  @override
  String get userBlockedYou => 'این کاربر شما را بلاک کرده است';

  @override
  String get unblock => 'رفع انسداد';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'فعال';

  @override
  String get premiumFeatureNoAds => 'تجربه بدون آگهی';

  @override
  String get premiumFeatureMonthlyCoins => '45 سکه کدکس هر ماه';

  @override
  String get premiumFeatureBadge => 'نشان حق بیمه انحصاری';

  @override
  String premiumExpiryDate(String date) {
    return 'منقضی می شود: $date';
  }

  @override
  String get purchaseButton => 'خرید';

  @override
  String get restorePurchases => 'بازیابی خریدها';

  @override
  String get coinPackageSubtitle => 'بسته سکه کدکس';

  @override
  String get premiumActivated => 'عضویت ممتاز فعال شد! 🎉';

  @override
  String get giftReceivedTitle => 'هدیه دریافت شد! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName برای شما سکه های $senderName برای \'$senderName\' فرستاد!';
  }

  @override
  String get giftSentTitle => 'هدیه ارسال شد✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'شما سکه های $amount را برای نویسنده $amount ارسال کردید.';
  }

  @override
  String get premiumActiveTitle => 'پرمیوم فعال! 🌟';

  @override
  String get premiumActiveBody =>
      'عضویت Codex Premium شما با موفقیت فعال شد. با تشکر';

  @override
  String get coinsLoadedTitle => 'سکه های بارگذاری شده 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount سکه به حساب شما اضافه شد. خواندن مبارک!';
  }

  @override
  String get editorsChoiceDesc => 'حتما بخوانید، حتما ببینید';

  @override
  String get channels => 'کانال ها';

  @override
  String get createChannel => 'ایجاد کانال';

  @override
  String get channelDesc => 'توضیحات';

  @override
  String get channelNameHint => 'مثال: باشگاه کتاب';

  @override
  String get joinChannel => 'به کانال بپیوندید';

  @override
  String get channelMembers => 'اعضا';

  @override
  String get noChannels => 'هنوز کانالی وجود ندارد یکی را ایجاد کنید!';

  @override
  String get createChannelTitle => 'ایجاد کانال';

  @override
  String get noPinnedMessages => 'هیچ پیام پین شده ای وجود ندارد.';

  @override
  String pinnedBy(String senderName) {
    return 'پین شده توسط $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'حالت آهسته فعال است. لطفا ${seconds}s صبر کنید.';
  }

  @override
  String get uploadingMedia => 'در حال بارگذاری رسانه...';

  @override
  String get shareImage => 'اشتراک گذاری تصویر';

  @override
  String get shareVideo => 'اشتراک گذاری ویدیو';

  @override
  String get camera => 'دوربین';

  @override
  String get moderationSettings => 'تنظیمات تعدیل';

  @override
  String get slowMode => 'حالت آهسته';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s زمان انتظار بین پیام ها';
  }

  @override
  String get selectDuration => 'مدت زمان را انتخاب کنید';

  @override
  String userMutedFor(String duration) {
    return 'کاربر برای $duration بی‌صدا شد';
  }

  @override
  String get myProfile => 'نمایه من';

  @override
  String get promoteToAdmin => 'به Admin ارتقا دهید';

  @override
  String get demoteAdmin => 'حذف Admin';

  @override
  String get muteUser => 'بی صدا';

  @override
  String get kick => 'لگد زدن';

  @override
  String get ban => 'ممنوع کردن';

  @override
  String get unpinMessage => 'پین پیام را بردارید';

  @override
  String get pinMessage => 'پین کردن پیام';

  @override
  String welcomeToRoom(String roomName) {
    return 'به # اتاق $roomName خوش آمدید!';
  }

  @override
  String get startConversation => 'شروع مکالمه';

  @override
  String get typeToSearch => 'برای جستجو تایپ کنید';

  @override
  String noResultsFor(String query) {
    return 'هیچ نتیجه ای برای \"$query\" وجود ندارد';
  }

  @override
  String get changePassword => 'رمز عبور را تغییر دهید';

  @override
  String get oldPassword => 'رمز عبور قدیمی';

  @override
  String get newPassword => 'رمز عبور جدید';

  @override
  String get passwordRequired => 'رمز عبور لازم است';

  @override
  String get incorrectPassword => 'رمز عبور نادرست';

  @override
  String get passwordUpdated => 'رمز عبور با موفقیت به روز شد';

  @override
  String enterRoomPassword(String roomName) {
    return 'رمز عبور #$roomName را وارد کنید';
  }

  @override
  String get textChannels => 'کانال های متنی';

  @override
  String get createTextChannel => 'ایجاد کانال متنی';

  @override
  String get textChannel => 'کانال متن';

  @override
  String get lockedChannel => 'کانال قفل شده (رمزگذاری شده)';

  @override
  String get editChannel => 'ویرایش کانال';

  @override
  String get channelDescription => 'توضیحات کانال';

  @override
  String get members => 'اعضا';

  @override
  String get online => 'آنلاین';

  @override
  String get offline => 'آفلاین';

  @override
  String get owner => 'مالک';

  @override
  String get admin => 'مدیر';

  @override
  String slowModeDesc(int seconds) {
    return 'اعضا می توانند هر $seconds ثانیه پیام ارسال کنند.';
  }

  @override
  String get channelCreated => 'کانال با موفقیت ایجاد شد';

  @override
  String get channelDeleted => 'کانال حذف شد';

  @override
  String get deleteChannelConfirm =>
      'آیا مطمئن هستید که می خواهید این کانال را حذف کنید؟ قابل واگرد نیست.';

  @override
  String get leaveChannelConfirm =>
      'آیا مطمئنید که می خواهید این کانال را ترک کنید؟';

  @override
  String get messagePinned => 'پیام پین شد';

  @override
  String get messageUnpinned => 'پین پیام برداشته شد';

  @override
  String get searchChannels => 'جستجو در کانال ها';

  @override
  String get searchMembers => 'جستجوی اعضا';

  @override
  String get noMembers => 'هیچ عضوی پیدا نشد';

  @override
  String get gallery => 'گالری';

  @override
  String get copyText => 'متن را کپی کنید';

  @override
  String get readingListCreated => 'لیست خواندن ایجاد شد';

  @override
  String get readingListDeleted => 'لیست خواندن حذف شد';

  @override
  String get addToReadingList => 'به لیست خواندن اضافه کنید';

  @override
  String get createReadingList => 'ایجاد لیست خواندن';

  @override
  String get publicList => 'عمومی';

  @override
  String get privateList => 'لیست خصوصی';

  @override
  String get emptyReadingList => 'این لیست خواندن خالی است';

  @override
  String get join => 'بپیوندید';

  @override
  String get required => 'مورد نیاز';

  @override
  String get closeSearch => 'جستجو را ببندید';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'فهرست خواندن «$listName» را که در Codex ساخته‌ام، بررسی کنید! حاوی $listName داستان های عالی است.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'لیست خواندن کدکس من: $listName';
  }

  @override
  String get noReadingListsCreated => 'شما هنوز هیچ لیستی ایجاد نکرده اید.';

  @override
  String get noPublicReadingLists =>
      'هیچ لیست عمومی برای این کاربر وجود ندارد.';

  @override
  String get untitledCollection => 'مجموعه بدون عنوان';

  @override
  String get shareList => 'اشتراک گذاری لیست';

  @override
  String get addMembers => 'اضافه کردن اعضا';

  @override
  String get broadcastChannel => 'کانال پخش';

  @override
  String get broadcastRoom => 'اتاق پخش';

  @override
  String get onlyAdminsCanPostInRoom =>
      'فقط ادمین ها می توانند در این اتاق پست بگذارند.';

  @override
  String get roomCapacity => 'ظرفیت اتاق';

  @override
  String get unlimited => 'نامحدود';

  @override
  String usersCount(int count) {
    return '$count کاربران';
  }

  @override
  String get roomFull => 'اتاق پر';

  @override
  String get joinRoom => 'به اتاق بپیوندید';

  @override
  String chapterAge(String age) {
    return 'فصل $age';
  }

  @override
  String get synopsis => 'خلاصه داستان';

  @override
  String get nextBook => 'کتاب بعدی';

  @override
  String get currentlyReading => 'در حال حاضر در حال خواندن';

  @override
  String get editorsChoiceAction => 'انتخاب سردبیر';

  @override
  String matchScore(int score) {
    return '%$score مطابقت';
  }

  @override
  String get nearby => 'همین نزدیکی';

  @override
  String get editMatchProfile => 'ویرایش نمایه مطابقت';

  @override
  String get photosMax5 => 'عکس (حداکثر 6)';

  @override
  String get booksReadCount => 'کتاب های خوانده شده';

  @override
  String get favoriteBook => 'کتاب مورد علاقه';

  @override
  String get top10Books => 'کتاب های مورد علاقه';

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
  String get publishedANewStory => 'داستان جدیدی منتشر کرد';

  @override
  String get publishedANewChapter => 'فصل جدیدی منتشر کرد';

  @override
  String get codexChatTitle => 'با Codex چت کنید';

  @override
  String get codexChatSubtitle => 'چت با شخصیت ها';

  @override
  String get codexChatBadge => 'هوش مصنوعی';

  @override
  String get codexPreparing => 'آماده سازی کدکس...';

  @override
  String get codexActivate => 'کدکس را فعال کنید';

  @override
  String get codexLoadingInfo =>
      'دانلود موتور Codex (~2.5 گیگابایت). این یک فرآیند یکبار مصرف برای استفاده کاملا آفلاین است.';

  @override
  String get codexFirstTimeInfo =>
      'برای چت کردن با این شخصیت، باید موتور Codex را در گوشی شما دانلود کنم (~2.5 گیگابایت). پس از دانلود، 100% آفلاین کار می کند.';

  @override
  String get stopDownload => 'توقف دانلود';

  @override
  String get codexOfflineSupport => 'بعد از دانلود نیازی به اینترنت نیست';

  @override
  String get poweredByCodex => 'پشتیبانی شده توسط Codex';

  @override
  String get aboutCodex => 'درباره Codex';

  @override
  String get codexDescription =>
      'Codex یک موتور اختصاصی هوش مصنوعی است که به طور خاص برای Codex Story توسعه یافته است. تمام پردازش ها مستقیماً در دستگاه شما انجام می شود.';

  @override
  String get codexLabelEngine => '🚀 موتور';

  @override
  String get codexLabelPrivacy => '🔒 حریم خصوصی';

  @override
  String get codexLabelInternet => '🌐 اینترنت';

  @override
  String get codexLabelChat => '💬 چت';

  @override
  String get codexStatusUnlimitedChat => 'پیام رسانی نامحدود';

  @override
  String get codexStatusPrivacyInfo => 'داده ها هرگز دستگاه را ترک نمی کنند';

  @override
  String get codexStatusNoInternet => 'لازم نیست (کاملا آفلاین)';

  @override
  String get codexStatusCheckingDevice => 'در حال بررسی دستگاه...';

  @override
  String get codexStatusCheckingModel => 'در حال بررسی فایل مدل...';

  @override
  String get codexStatusLoadingContext =>
      'در حال بارگیری فصل ها و زمینه شخصیت...';

  @override
  String get codexStatusStartingSession => 'شروع جلسه شخصیت...';

  @override
  String get codexToChatWith => 'برای چت کردن';

  @override
  String codexChatHint(String characterName) {
    return 'با $characterName صحبت کنید...';
  }

  @override
  String get codexModelNotReady => 'فایل مدل پیدا نشد. لطفا ابتدا دانلود کنید';

  @override
  String get storyWorldTitle => 'دنیای داستان';

  @override
  String get charactersTab => 'شخصیت ها';

  @override
  String get glossaryTab => 'واژه نامه';

  @override
  String get timelineTab => 'جدول زمانی';

  @override
  String get factionsTab => 'جناح ها';

  @override
  String get worldMapTab => 'نقشه جهان';

  @override
  String get relationMapTab => 'نقشه رابطه';

  @override
  String get factionName => 'نام جناح';

  @override
  String get factionMotto => 'شعار';

  @override
  String get factionMottoHint => 'مثال: اتحاد قدرت است...';

  @override
  String get factionDescription => 'توضیحات';

  @override
  String get factionColor => 'رنگ';

  @override
  String get factionMembers => 'اعضا';

  @override
  String get addFaction => 'فراکسیون را اضافه کنید';

  @override
  String get editFaction => 'ویرایش جناح';

  @override
  String get noFactionsYet => 'هنوز هیچ جناحی اضافه نشده است.';

  @override
  String get selectMembers => 'اعضا را انتخاب کنید';

  @override
  String memberCount(int count) {
    return '$count اعضا';
  }

  @override
  String get addRelation => 'افزودن رابطه';

  @override
  String get editRelation => 'ویرایش رابطه';

  @override
  String get relationType => 'تایپ کنید';

  @override
  String get relationRomantic => '❤️ عاشقانه';

  @override
  String get relationEnemy => '⚔️ دشمن';

  @override
  String get relationFamily => '👨‍👩‍👧 خانواده';

  @override
  String get relationAlly => '🤝 متحد';

  @override
  String get relationRival => '🔥 رقیب';

  @override
  String get relationMentor => '🎓 مربی';

  @override
  String get relationBetrayal => '💔 خیانت';

  @override
  String get relationServant => '🛡️ بنده';

  @override
  String get relationPolitical => '🏛️ سیاسی';

  @override
  String get relationMysterious => '❓ مرموز';

  @override
  String get relationDescription => 'توضیحات';

  @override
  String get relationStrength => 'قدرت رابطه';

  @override
  String get relationDirection => 'جهت';

  @override
  String get oneWay => 'یک راه';

  @override
  String get twoWay => 'دو طرفه';

  @override
  String get showAll => 'همه';

  @override
  String get connections => 'اتصالات';

  @override
  String get noRelationsYet => 'هنوز هیچ رابطه شخصیتی اضافه نشده است.';

  @override
  String get selectCharacter => 'شخصیت را انتخاب کنید';

  @override
  String get fromCharacter => 'از';

  @override
  String get toCharacter => 'به';

  @override
  String get characterStatus => 'وضعیت';

  @override
  String get statusAlive => 'زنده';

  @override
  String get statusDead => 'مرده';

  @override
  String get statusMissing => 'گم شده';

  @override
  String get statusUnknown => 'ناشناس';

  @override
  String get firstAppearance => 'اولین ظهور';

  @override
  String get firstAppearanceHint => 'مثال: فصل 3';

  @override
  String get personalityTraits => 'ویژگی های شخصیتی';

  @override
  String get addTrait => 'صفت را اضافه کنید';

  @override
  String get traitName => 'نام صفت';

  @override
  String get traitNameHint => 'مثال: شجاعت';

  @override
  String get traitValue => 'مقدار (1-10)';

  @override
  String get characterGallery => 'گالری شخصیت ها';

  @override
  String get addImage => 'اضافه کردن تصویر';

  @override
  String get characterProfile => 'نمایه کاراکتر';

  @override
  String get worldMap => 'نقشه جهان';

  @override
  String get uploadMap => 'بارگذاری نقشه';

  @override
  String get addPin => 'پین را اضافه کنید';

  @override
  String get editPin => 'ویرایش پین';

  @override
  String get pinTitle => 'نام مکان';

  @override
  String get pinDescription => 'توضیحات مکان';

  @override
  String get noPinsYet => 'هنوز پینی اضافه نشده است.';

  @override
  String get noMapYet => 'هنوز نقشه جهانی آپلود نشده است.';

  @override
  String get tapToAddPin => 'برای افزودن پین روی نقشه ضربه بزنید';

  @override
  String get authorControls => 'کنترل های نویسنده';

  @override
  String get visibilitySettings => 'تنظیمات دید';

  @override
  String get hideItem => 'پنهان کردن';

  @override
  String get showItem => 'نمایش دهید';

  @override
  String get spoilerProtection => 'حفاظت از اسپویلر';

  @override
  String get visibleAfterChapter => 'بعد از فصل قابل مشاهده است';

  @override
  String get worldStats => 'آمار جهانی';

  @override
  String get hiddenItems => 'موارد پنهان';

  @override
  String get visibleItems => 'موارد قابل مشاهده';

  @override
  String get exploreWorld => 'جهان را کاوش کنید';

  @override
  String get worldBuilding => 'ساختمان جهان';

  @override
  String get noContentYet => 'هنوز محتوایی اضافه نشده است.';

  @override
  String get writeToCreateStory => 'برای ساختن داستان بنویسید';

  @override
  String get recordToCreateStory => 'ضبط برای ایجاد یک داستان';

  @override
  String get voiceNoteManagementDesc =>
      'یک یادداشت صوتی به داستان شما پیوست شده است. دوست دارید چه کار کنید؟';

  @override
  String get draftAutoLoaded => 'پیش نویس بارگیری خودکار';

  @override
  String get draftFound => 'پیش نویس پیدا شد';

  @override
  String get draftRestoreQuestion =>
      'شما یک پیش نویس ذخیره نشده دارید. آیا می خواهید آن را بارگذاری کنید؟';

  @override
  String get noDelete => 'نه حذف کن';

  @override
  String get yesLoad => 'بله، بارگذاری';

  @override
  String get selectHint => 'انتخاب کنید...';

  @override
  String get currentMembers => 'اعضای فعلی';

  @override
  String get charactersCount => 'تعداد شخصیت ها';

  @override
  String get wordCountLabel => 'کلمات را بشمار';

  @override
  String get overview => 'نمای کلی';

  @override
  String get analytics => 'تجزیه و تحلیل';

  @override
  String get quickLook => 'نگاه سریع';

  @override
  String get likesNoun => 'دوست دارد';

  @override
  String get commentsNoun => 'نظرات';

  @override
  String get libraryNoun => 'کتابخانه';

  @override
  String get authorNoteTab => 'یادداشت نویسنده';

  @override
  String get storyTip => 'نکته داستان';

  @override
  String get dashboardAuthorNoteDesc =>
      'مطمئن شوید که تصویر جلد شما با کیفیت است. خوانندگان روی جلدهای جذاب 40 درصد بیشتر کلیک می کنند.';

  @override
  String get formatInteractive => 'داستان تعاملی';

  @override
  String get formatStandard => 'استاندارد';

  @override
  String get interactiveStoryDesc =>
      'یک داستان تعاملی با مسیرهای منشعب و پایان های مختلف بر اساس انتخاب خواننده ایجاد کنید.';

  @override
  String get standardStoryDesc =>
      'تجربه خواندن خطی سنتی فصل به فصل نوشته شده است.';

  @override
  String get nodes => 'گره ها';

  @override
  String get roadmap => 'نقشه راه';

  @override
  String get howToWriteInteractive => 'چگونه یک داستان تعاملی بنویسیم؟';

  @override
  String get howToWriteStep1Title => 'گره شروع را ایجاد کنید';

  @override
  String get howToWriteStep1Desc =>
      'اولین گره ای که اضافه می کنید نقطه ورود داستان می شود.';

  @override
  String get howToWriteStep2Title => 'متن داستان بنویس';

  @override
  String get howToWriteStep2Desc =>
      'پاراگراف هایی را که خواننده در داخل گره می بیند بنویسید.';

  @override
  String get howToWriteStep3Title => 'گزینه های تصمیم را اضافه کنید';

  @override
  String get howToWriteStep3Desc =>
      'دکمه هایی مانند «به چپ»، «به راست» برای خواننده اضافه کنید.';

  @override
  String get howToWriteStep4Title => 'گره ها را با هم پیوند دهید';

  @override
  String get howToWriteStep4Desc =>
      'انتخاب کنید که هر تصمیم به کدام گره منتهی شود.';

  @override
  String get howToWriteStep5Title => 'نقطه پایان را تنظیم کنید';

  @override
  String get howToWriteStep5Desc =>
      'گره هایی را که داستان در آن به پایان می رسد به عنوان \"نقطه پایان\" علامت گذاری کنید.';

  @override
  String get gotItClose => 'فهمیدم، ببند';

  @override
  String get totalNodes => 'مجموع گره ها';

  @override
  String get endPoints => 'نقاط پایانی';

  @override
  String get noChoiceNodes => 'بدون انتخاب';

  @override
  String get unlinkedOptions => 'بدون پیوند';

  @override
  String get fullyLinked => 'کاملا لینک شده';

  @override
  String get missingLink => 'پیوند گم شده';

  @override
  String get noOptions => 'هیچ گزینه ای وجود ندارد';

  @override
  String get endNode => 'گره پایانی';

  @override
  String get unlinked => 'بدون پیوند';

  @override
  String get notSet => 'تنظیم نشده است';

  @override
  String nodeOptions(int count) {
    return 'گزینه ها: $count';
  }

  @override
  String get deleteNodeWarning =>
      'آیا مطمئن هستید که می خواهید این گره و گزینه های مرتبط با آن را حذف کنید؟';

  @override
  String get treeStartNode => 'شروع گره';

  @override
  String get treeNormalNode => 'گره منظم';

  @override
  String get treeEndNode => 'گره پایانی';

  @override
  String get treeWarning => 'از دست رفته/خطا';

  @override
  String routeTo(String target) {
    return 'هدف: $target';
  }

  @override
  String get nodeEditor => 'ویرایشگر گره';

  @override
  String get addNode => 'اضافه کردن گره جدید';

  @override
  String get editNode => 'ویرایش گره';

  @override
  String get nodeTitle => 'عنوان گره';

  @override
  String get nodeContent => 'محتوای داستان';

  @override
  String get nodeTitleHint => 'مثال: جنگل تاریک';

  @override
  String get nodeContentHint =>
      'در این قسمت از داستان چه اتفاقی می افتد؟ توصیف صحنه ...';

  @override
  String get nodeIsEnd => 'آیا این یک نقطه پایان است؟';

  @override
  String get nodeIsEndDesc =>
      'در صورت انتخاب، هیچ گزینه ای داده نمی شود و داستان در اینجا به پایان می رسد.';

  @override
  String get options => 'گزینه ها';

  @override
  String get addOption => 'افزودن گزینه';

  @override
  String get optionTextHint => 'مثال: به عمق جنگل بروید';

  @override
  String get targetNodeNotSet => 'گره هدف تنظیم نشده است';

  @override
  String targetNodeSet(String target) {
    return 'هدف: $target';
  }

  @override
  String get selectTargetNode => 'گره هدف را انتخاب کنید';

  @override
  String get nodeStartStart => 'شروع دوباره';

  @override
  String nodeTransitions(int count) {
    return 'مرحله $count';
  }

  @override
  String get decisionRequired => 'تصمیم مورد نیاز:';

  @override
  String get noOptionForReader =>
      'هیچ گزینه ای برای خواننده در اینجا اضافه نشده است.';

  @override
  String get optionNotLinked => 'این گزینه هنوز به هیچ گره ای متصل نشده است!';

  @override
  String get storyEnd => 'پایان';

  @override
  String storyEndSteps(int count) {
    return 'شما در مرحله $count به این پایان رسیدید!';
  }

  @override
  String get storyEndChoices => 'انتخاب های شما شما را به این پایان رساند.';

  @override
  String get playAgainDiff => 'دوباره با انتخاب های مختلف بازی کنید';

  @override
  String get badgeInteractive => 'تعاملی';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'کتاب صوتی';

  @override
  String get likeLoginRequired => 'برای لایک کردن باید وارد شوید';

  @override
  String get giftLoginRequired => 'برای ارسال هدیه باید وارد شوید.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount سکه برای نویسنده ارسال شد! ممنون 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'هدیه ارسال نشد: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'خطایی روی داد: $error';
  }

  @override
  String get targetNodeNotFound => 'گره هدف پیدا نشد.';

  @override
  String get noDataFound => 'داده ای یافت نشد';

  @override
  String get goBack => 'به عقب برگرد';

  @override
  String welcomeUser(String name) {
    return 'خوش آمدید، $name';
  }

  @override
  String get writeJourneyReady =>
      'امروز در سفر نویسندگی خود چه کاری می توانید انجام دهید؟';

  @override
  String get coAuthors => 'نویسندگان مشترک';

  @override
  String get addCoAuthor => 'اضافه کنید';

  @override
  String get noCoAuthorsYet => 'هنوز هیچ نویسنده مشترکی وجود ندارد.';

  @override
  String get searchUserHint => 'جستجو با نام کاربری...';

  @override
  String get coAuthorInviteTitle => 'دعوت از نویسنده همکار';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName شما را به عنوان یکی از نویسندگان به داستان \"$senderName\" اضافه کرد!';
  }

  @override
  String get unnamedStory => 'داستان بی نام';

  @override
  String get anonymousWriter => 'یک نویسنده';

  @override
  String currentlyEditing(String name) {
    return 'در حال ویرایش: $name';
  }

  @override
  String get unnamedCoAuthor => 'نویسنده مشترک';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'توصیه می کنیم حداقل 3 فصل را برای Codex Originals رایگان بگذارید. اگر خوانندگان از فصل اول لذت ببرند، مایلند بقیه داستان را بخرند.';

  @override
  String get swipeUpForNextCody => 'برای Cody\'s بعدی تند به بالا بکشید';

  @override
  String get featuresSection => 'ویژگی ها';

  @override
  String get codexWrapped => 'کدکس پیچیده شده';

  @override
  String get codexWrappedDesc => 'خلاصه مطالعه سالانه شما';

  @override
  String get readingChallenges => 'چالش های خواندن';

  @override
  String get readingChallengesDesc => 'اهداف خواندن خود را تعیین کنید';

  @override
  String get writingStreak => 'رگه نوشتن';

  @override
  String get writingStreakDesc => 'عادت نوشتن روزانه خود را دنبال کنید';

  @override
  String get bookClubs => 'باشگاه های کتابخوانی';

  @override
  String get bookClubsDesc => 'با هم بخوانید و بحث کنید';

  @override
  String get writingMarathon => 'ماراتن نوشتن';

  @override
  String get writingMarathonDesc => 'رویدادهای به سبک NaNoWriMo';

  @override
  String get wrappedLoading => 'خلاصه سال شما...';

  @override
  String get wrappedNoData => 'هنوز داده کافی نیست';

  @override
  String get wrappedNoDataDesc =>
      'به خواندن و نوشتن ادامه دهید تا Codex Wrapped خود را باز کنید!';

  @override
  String get wrappedSwipe => 'انگشت خود را بکشید';

  @override
  String wrappedYourYear(int year) {
    return '$year سال شما بود!';
  }

  @override
  String get wrappedStoriesRead => 'داستان های خوانده شده';

  @override
  String get wrappedTopGenre => 'ژانر برتر';

  @override
  String get wrappedTopGenreDesc => 'ژانری که قلب شما را ربود';

  @override
  String get wrappedReadingTime => 'کل زمان مطالعه';

  @override
  String get wrappedReadingTimeDesc => 'ساعت ها صرف غواصی در داستان ها شده است';

  @override
  String get wrappedWordsRead => 'ماراتن کلمه';

  @override
  String get wrappedWordsReadDesc => 'کلمات خوانده شده';

  @override
  String get wrappedWriterSoul => 'روح نویسنده';

  @override
  String get wrappedWriterSoulDesc => 'کلمات نوشته شده';

  @override
  String wrappedPercentile(int percentile) {
    return 'شما در $percentile% برتر هستید!';
  }

  @override
  String get wrappedPercentileDesc => 'در میان خوانندگان Codex';

  @override
  String get wrappedLongestStreak => 'طولانی ترین رگه';

  @override
  String get wrappedLongestStreakDesc => 'روزهای نوشتن متوالی - عالی!';

  @override
  String get quizTitle => 'شما کدام شخصیت هستید؟';

  @override
  String get quizDesc => 'در مسابقه شخصیت شناسی شرکت کنید!';

  @override
  String get quizYouAre => 'تو هستی...';

  @override
  String quizShareText(String name) {
    return 'من $name گرفتم! شما کدام شخصیت هستید؟ #کدکس';
  }

  @override
  String get quizChatBtn => 'چت کنید';

  @override
  String get quoteStudioTitle => 'کارت نقل قول';

  @override
  String get quoteStudioShareBtn => 'به اشتراک بگذارید';

  @override
  String get quoteCardTitle => 'کارت نقل قول';

  @override
  String get quoteShare => 'به اشتراک بگذارید';

  @override
  String get challengesTitle => 'چالش های خواندن';

  @override
  String get challengesEmpty => 'هنوز هدفی تعیین نشده است';

  @override
  String get challengesEmptyDesc =>
      'اهداف خواندن را برای تقویت انگیزه خود تعیین کنید!';

  @override
  String get challengesAddGoal => 'افزودن هدف';

  @override
  String get challengesPickGoal => 'یک هدف را انتخاب کنید';

  @override
  String get challengesSetTarget => 'هدف خود را تعیین کنید';

  @override
  String challengesGoalSet(int target) {
    return 'هدف تعیین شده: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year هدف خواندن';
  }

  @override
  String get challengeGenreExplorer => 'کاوشگر ژانر';

  @override
  String get challengeNewAuthors => 'کشف نویسنده جدید';

  @override
  String get challengeReadingMarathon => 'خواندن ماراتن';

  @override
  String get challengeChapterHunter => 'فصل شکارچی';

  @override
  String get streakTitle => 'رگه نوشتن';

  @override
  String get streakDaysInRow => 'روزهای متوالی';

  @override
  String streakLongest(int days) {
    return 'طولانی ترین: $days روز';
  }

  @override
  String get streakCalendar => 'نوشتن تقویم';

  @override
  String get streakDailyGoal => 'هدف روزانه';

  @override
  String get streakRecordStreak => 'رکورد رگه';

  @override
  String get streakFreezing => 'رگه در حال یخ زدن است!';

  @override
  String get streakFreezingDesc =>
      'امروز ننوشته ای رگه خود را برای 10 سکه نجات دهید!';

  @override
  String get streakRescue => 'نجات';

  @override
  String get streakRescued => 'رگه نجات یافت! 🔥';

  @override
  String get streakNotEnoughCoins => 'سکه کافی نیست';

  @override
  String get streakLessLabel => 'کمتر';

  @override
  String get streakMoreLabel => 'بیشتر';

  @override
  String get streakWords => 'کلمات';

  @override
  String get bookClubTitle => 'باشگاه های کتابخوانی';

  @override
  String get bookClubDiscover => 'کشف کنید';

  @override
  String get bookClubMine => 'باشگاه های من';

  @override
  String get bookClubCreate => 'باشگاه ایجاد کنید';

  @override
  String get bookClubJoin => 'بپیوندید';

  @override
  String get bookClubJoined => 'به باشگاه پیوست! 🎉';

  @override
  String get bookClubCreated => 'باشگاه ایجاد شد! 🎉';

  @override
  String get bookClubNoClubs =>
      'هنوز هیچ باشگاهی وجود ندارد. اولین مورد را ایجاد کنید!';

  @override
  String get bookClubNoJoined => 'شما هنوز به هیچ باشگاهی نپیوسته اید';

  @override
  String get bookClubName => 'نام باشگاه';

  @override
  String get bookClubDescription => 'توضیحات';

  @override
  String get bookClubStoryId => 'شناسه داستان (اختیاری)';

  @override
  String bookClubMembers(int count) {
    return '$count اعضا';
  }

  @override
  String get liveReadingTitle => 'خواندن زنده';

  @override
  String get liveLabel => 'زنده';

  @override
  String get liveListeners => 'شنوندگان';

  @override
  String get liveYouAreReading => 'شما در حال خواندن هستید';

  @override
  String get liveYouAreListening => 'گوش دادن';

  @override
  String get liveReading => 'شما در حال خواندن هستید';

  @override
  String get liveListening => 'گوش دادن';

  @override
  String get liveWriteMsg => 'پیام بنویس...';

  @override
  String get liveChatHint => 'یک پیام تایپ کنید...';

  @override
  String get liveSessionEnded => 'جلسه به پایان رسید';

  @override
  String get betaReaderTitle => 'خوانندگان بتا را انتخاب کنید';

  @override
  String get betaReaderInfo =>
      'خوانندگان منتخب می توانند قبل از انتشار فصل را بخوانند و درباره آن نظر دهند. می توانید حداکثر 5 نفر را انتخاب کنید.';

  @override
  String betaReaderSend(int count) {
    return 'ارسال ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'برای $count خوانندگان بتا ارسال شد! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'هیچ دنبال کننده ای پیدا نشد';

  @override
  String get betaInviteTitle => '📝 دعوتنامه خواندن بتا';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'شما برای خواندن \"$storyTitle\" - $storyTitle قبل از انتشار دعوت شده اید!';
  }

  @override
  String get marathonTitle => 'ماراتن نوشتن';

  @override
  String get marathonStyle => 'سبک NaNoWriMo';

  @override
  String get marathonActiveEvents => 'رویدادهای فعال';

  @override
  String get marathonLeaderboard => '🏆 جدول امتیازات';

  @override
  String get marathonNoEvents => 'هیچ رویداد فعالی در حال حاضر وجود ندارد';

  @override
  String get marathonComingSoon => 'ماراتن بزرگ در نوامبر آغاز می شود!';

  @override
  String get marathonJoin => 'بپیوندید';

  @override
  String marathonTargetWords(int target) {
    return 'هدف: $target کلمه';
  }

  @override
  String get marathonJoined => 'شما به ماراتن پیوستید! ✍️';

  @override
  String get marathonWords => 'کلمات';

  @override
  String marathonTarget(int count) {
    return 'هدف: $count کلمه';
  }

  @override
  String marathonWordCount(int count) {
    return '$count کلمات';
  }

  @override
  String get giftChapterTitle => '🎁 هدیه قسمت!';

  @override
  String get giftChapterPrice => 'برای 5 سکه';

  @override
  String get giftSearchUser => 'جستجوی کاربر...';

  @override
  String get giftSendBtn => 'ارسال 🎁';

  @override
  String get giftNotEnoughCoins => 'سکه کافی نیست';

  @override
  String get giftAlreadyOwned => 'این کاربر قبلاً مالک این فصل است';

  @override
  String get giftNotifTitle => '🎁 هدیه فصل!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender فصل \"$sender\" را به شما هدیه داد!';
  }

  @override
  String get audioComments => 'نظرات صوتی';

  @override
  String get audioCommentsRecord => 'ضبط کنید';

  @override
  String get audioCommentsStop => 'توقف کنید';

  @override
  String get audioCommentsEmpty => 'هنوز نظر صوتی وجود ندارد. اولین باشید! 🎙️';

  @override
  String get audioCommentAdded => 'نظر صوتی اضافه شد!';

  @override
  String get spoilerLabel => '⚠️ اسپویلر - برای نمایش ضربه بزنید';

  @override
  String purchaseBuyAll(int price) {
    return 'خرید همه ($price سکه)';
  }

  @override
  String get purchaseBuyAllDesc => 'قفل تمام فصل ها را به یکباره باز کنید';

  @override
  String get purchaseBuyAllTitle => 'خرید تمام فصل ها';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'قفل تمام فصل ها برای سکه های $price باز شود؟ (20% تخفیف!)';
  }

  @override
  String get purchaseBuyBtn => 'خرید کنید';

  @override
  String get purchaseSuccess => 'تمام فصل ها باز شد! 🎉';

  @override
  String get pdfExportTitle => 'دانلود به صورت PDF';

  @override
  String get pdfExportDesc => 'داستان را بصورت آفلاین بخوانید';

  @override
  String get pdfGenerating => 'در حال تولید PDF...';

  @override
  String get pdfGenerateError => 'PDF تولید نشد';

  @override
  String get voiceMappingTitle => 'نقشه برداری صدا';

  @override
  String get voiceMappingSave => 'ذخیره کنید';

  @override
  String get voiceMappingInfo =>
      'برای هر شخصیت صدای متفاوتی انتخاب کنید. در طول خواندن TTS، دیالوگ ها با صدای نقشه برداری شده خوانده می شوند.';

  @override
  String get voiceMappingSaved => 'نگاشت صوتی ذخیره شد! 🎙️';

  @override
  String get voiceMappingNarrator => 'راوی';

  @override
  String get fanficLabel => 'فن فیکشن';

  @override
  String get fanficOriginalStory => 'داستان اصلی';

  @override
  String get fanficBadge => 'FAN FICTION';

  @override
  String get fanficCreateLabel => 'آیا این یک فن فیکشن است؟';

  @override
  String get fanficSelectOriginal => 'داستان اصلی را انتخاب کنید';

  @override
  String get storyViews => 'بازدیدها';

  @override
  String get storyLikes => 'دوست دارد';

  @override
  String get storyStatus => 'وضعیت';

  @override
  String get storyCompleted => 'تکمیل شد';

  @override
  String get storyOngoing => 'در حال انجام است';

  @override
  String get storyCopyright => 'حق چاپ';

  @override
  String get storyAllRightsReserved => 'تمامی حقوق محفوظ است';

  @override
  String get storyTargetAudience => 'مخاطب هدف';

  @override
  String get storyGeneral => 'ژنرال';

  @override
  String storyChapter(int num) {
    return 'فصل $num';
  }

  @override
  String get settingsLibrary => 'کتابخانه';

  @override
  String get editorPicksManagement => 'مدیریت انتخاب های ویرایشگر';

  @override
  String get editorPicksAddList => 'افزودن لیست';

  @override
  String get editorPicksCreateNew => 'ایجاد جدید';

  @override
  String get editorPicksShowOnHome => 'نمایش در صفحه اصلی';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'وقتی این ویژگی خاموش است، انتخاب‌ها در صفحه اصلی ظاهر نمی‌شوند.';

  @override
  String get editorPicksNoneYet => 'هنوز انتخابی از سوی ویرایشگر وجود ندارد';

  @override
  String get editorPicksGetStarted =>
      'با «افزودن فهرست» یا «ایجاد جدید» شروع کنید';

  @override
  String get editorPicksUntitled => 'بدون عنوان';

  @override
  String get editorPicksUnknown => 'ناشناس';

  @override
  String editorPicksStoryCount(int count) {
    return '$count داستان';
  }

  @override
  String get editorPicksDeactivate => 'غیر فعال کردن';

  @override
  String get editorPicksActivate => 'فعال کنید';

  @override
  String get editorPicksChangePriority => 'تغییر اولویت';

  @override
  String get editorPicksEdit => 'ویرایش کنید';

  @override
  String get editorPicksDeleteLabel => 'حذف کنید';

  @override
  String get editorPicksPriorityHint => 'اولویت (بالاتر = بالا)';

  @override
  String get editorPicksCancel => 'لغو';

  @override
  String get editorPicksSave => 'ذخیره کنید';

  @override
  String get editorPicksDeleteTitle => 'حذف انتخاب';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" حذف خواهد شد. مطمئنی؟';
  }

  @override
  String get editorPicksDeleteButton => 'حذف کنید';

  @override
  String get editorPicksImportPublicLists => 'وارد کردن لیست های عمومی';

  @override
  String get editorPicksNoPublicLists => 'هیچ لیست خواندن عمومی یافت نشد';

  @override
  String get editorPicksUnnamed => 'بی نام';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • داستان $creator';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" به انتخاب های ویرایشگر اضافه شد!';
  }

  @override
  String get editorPicksDefaultCurator => 'ویراستاران کدکس';

  @override
  String get editorPicksNewPickTitle => 'انتخاب ویرایشگر جدید';

  @override
  String get editorPicksTitleLabel => 'عنوان';

  @override
  String get editorPicksTitleHint => 'برای روزهای بارانی...';

  @override
  String get editorPicksCuratorLabel => 'نام ویرایشگر';

  @override
  String get editorPicksCoverUrlLabel => 'URL جلد (اختیاری)';

  @override
  String get editorPicksTagsLabel => 'برچسب ها (با کاما از هم جدا شده اند)';

  @override
  String get editorPicksTagsHint => 'عاشقانه، ماجراجویی';

  @override
  String get editorPicksCreateButton => 'ایجاد کنید';

  @override
  String get editorPicksCreatedSuccess => 'انتخاب جدید ایجاد شد!';

  @override
  String get editorPicksEditTitle => 'ویرایش انتخاب';

  @override
  String get editorPicksCoverUrlShort => 'URL جلد';

  @override
  String get editorPicksTagsShortLabel => 'برچسب ها (کاما)';

  @override
  String get editorPicksUpdateButton => 'به روز رسانی';

  @override
  String get editorPicksSectionTitle => 'انتخاب های سردبیر';

  @override
  String get storyDnaTitle => 'DNA داستان شما';

  @override
  String get storyDnaSubtitle => 'عادات خواندن شما';

  @override
  String get writerStories => 'داستان ها';

  @override
  String get writerReads => 'می خواند';

  @override
  String get writerFollowers => 'پیروان';

  @override
  String get searchInStories => 'جستجو در استوری...';

  @override
  String get collaboratorsTab => 'همکاران';

  @override
  String get quickActions => 'اقدامات سریع';

  @override
  String get previewAction => 'پیش نمایش';

  @override
  String get finishAction => 'پایان';

  @override
  String get continueAction => 'ادامه دهید';

  @override
  String get mapTab => 'نقشه';

  @override
  String get relationsTab => 'روابط';

  @override
  String get detailedAnalysis => 'تحلیل تفصیلی';

  @override
  String get analyticsSubtitle => 'عملکرد داستان و مخاطب خود را کشف کنید.';

  @override
  String get editMetadata => 'ویرایش متادیتا';

  @override
  String get markAsCompleted => 'علامت گذاری به عنوان تکمیل شده';

  @override
  String get markAsOngoing => 'علامت گذاری به عنوان در حال انجام';

  @override
  String get dangerZone => 'منطقه خطر';

  @override
  String get deleteStoryPermanently => 'استوری را برای همیشه حذف کنید';

  @override
  String get globalRanking => 'رتبه بندی جهانی';

  @override
  String get newAudioChapterTitle => 'فصل جدید صوتی';

  @override
  String get untitledStory => 'بدون عنوان';

  @override
  String get anAuthor => 'یک نویسنده';

  @override
  String get tapToContinue => 'برای ادامه ضربه بزنید';

  @override
  String get deleteDraft => 'حذف پیش نویس';

  @override
  String get deleteDraftConfirm =>
      'آیا مطمئن هستید که می خواهید این پیش نویس را برای همیشه حذف کنید؟';

  @override
  String get deleteAction => 'حذف کنید';

  @override
  String get analysisTab => 'تجزیه و تحلیل';

  @override
  String get notEnoughChaptersForAnalysis =>
      'فصل های کافی برای تحلیل وجود ندارد.';

  @override
  String get engagementScore => 'امتیاز مشارکت';

  @override
  String get readingConsistency => 'سازگاری خواندن';

  @override
  String get chapterTransitionRate => 'نرخ انتقال فصل (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'مدیریت اشتراک';

  @override
  String get mySubscribers => 'مشترکین من';

  @override
  String get mySubscribersDesc => 'مشاهده مشترکین خود';

  @override
  String get appearance => 'ظاهر';

  @override
  String get mySubscriptionsTitle => 'اشتراک های من';

  @override
  String get webVersionBeta => 'نسخه وب (بتا)';

  @override
  String get webServer => 'وب سرور';

  @override
  String webServerRunning(String url) {
    return 'دویدن: $url';
  }

  @override
  String get webServerDesc => 'داستان های خود را از مرورگر دسکتاپ خود بنویسید';

  @override
  String get addressCopied => 'آدرس در کلیپ بورد کپی شد!';

  @override
  String get webVersionTitle => 'نسخه وب کدکس';

  @override
  String get betaLabel => 'بتا';

  @override
  String get webVersionDesc =>
      'نسخه وب Codex در حال حاضر در مرحله بتا و در حال توسعه فعال است. این ویژگی منحصراً برای نویسندگانی که از برنامه استفاده می کنند در دسترس است.';

  @override
  String get whyWebVersion => 'چرا نسخه وب؟';

  @override
  String get webFeature1 =>
      'راحت روی یک صفحه نمایش بزرگ بنویسید — از صفحه‌کلید عریض و کامل دسکتاپ خود استفاده کنید تا داستان‌های خود را بسیار کارآمدتر بنویسید.';

  @override
  String get webFeature2 =>
      'همگام سازی فوری - هر چیزی که در تلفن یا وب خود می نویسید فوراً در پلتفرم دیگر ظاهر می شود.';

  @override
  String get webFeature3 =>
      'تجربه نوشتن حرفه ای — تجربه نویسنده خود را با ویرایشگر گسترده تر، نوار ابزار پیشرفته و رابط کاربری دسکتاپ به سطح بالاتری ببرید.';

  @override
  String get connectionInfo => 'اطلاعات اتصال';

  @override
  String get connectionDesc =>
      'آدرس بالا را در مرورگر رایانه خود باز کنید. تلفن و رایانه شما باید در یک شبکه Wi-Fi باشند.';

  @override
  String get betaWarning =>
      'برخی از ویژگی‌ها ممکن است در طول بتا محدود شوند یا ممکن است خطاهای غیرمنتظره‌ای رخ دهد. از 13 زبان مختلف پشتیبانی می‌کند، اما ممکن است ترجمه‌هایی وجود نداشته باشد. نظرات شما برای ما بسیار ارزشمند است.';

  @override
  String get okButton => 'باشه';

  @override
  String get themeTitle => 'موضوع';

  @override
  String get themeLight => 'نور';

  @override
  String get themeDark => 'تاریک';

  @override
  String get themeSystem => 'سیستم';

  @override
  String get chooseTheme => 'موضوع را انتخاب کنید';

  @override
  String get followDeviceSetting => 'تنظیمات دستگاه را دنبال کنید';

  @override
  String get brightTheme => 'تم روشن';

  @override
  String get darkThemeDesc => 'تم تاریک';

  @override
  String get wrappedTotalReadTime => 'کل زمان خواندن';

  @override
  String get wrappedReadHoursDesc => 'ساعت ها در داستان ها غوطه ور شد';

  @override
  String get wrappedWordMarathon => 'ماراتن کلمه';

  @override
  String get wrappedAuthorSoul => 'روح نویسنده';

  @override
  String get wrappedWordsWrittenDesc => 'کلمات نوشته شده';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'بالا $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'در میان خوانندگان Codex';

  @override
  String wrappedStreakDays(int days) {
    return '$days روز';
  }

  @override
  String get wrappedStreakDesc => 'به طور متوالی نوشت - شگفت انگیز!';

  @override
  String get wrappedKeepExploring => 'به کاوش ادامه دهید!';

  @override
  String get challengeYearlyBooksDesc => 'امسال چند داستان خواهید خواند؟';

  @override
  String get challengeMonthlyGenres => 'کاوشگر ژانر';

  @override
  String get challengeMonthlyGenresDesc =>
      'در این ماه داستان هایی در ژانرهای مختلف بخوانید';

  @override
  String get challengeNewAuthorsDesc => 'امسال نویسندگان جدید را کشف کنید';

  @override
  String get challengeReadingHours => 'خواندن ماراتن';

  @override
  String get challengeReadingHoursDesc => 'امسال چند ساعت مطالعه خواهید کرد؟';

  @override
  String get challengeChaptersRead => 'فصل شکارچی';

  @override
  String get challengeChaptersReadDesc => 'امسال چند فصل را تمام می کنید؟';

  @override
  String get challengeTypeTitle1 => 'هدف مطالعه سالانه';

  @override
  String get challengeTypeTitle2 => 'کاوشگر ژانر';

  @override
  String get challengeTypeTitle3 => 'کشف نویسنده جدید';

  @override
  String get challengeTypeTitle4 => 'خواندن ماراتن';

  @override
  String get challengeTypeTitle5 => 'فصل شکارچی';

  @override
  String get challengeTypeDesc1 => 'داستان بخوان';

  @override
  String get challengeTypeDesc2 => 'کشف ژانرهای مختلف';

  @override
  String get challengeTypeDesc3 => 'نویسندگان جدید را کشف کنید';

  @override
  String get challengeTypeDesc4 => 'ساعت خواندن';

  @override
  String get challengeTypeDesc5 => 'فصل ها را تمام کنید';

  @override
  String get bookClubNotStarted => 'هنوز شروع نشده';

  @override
  String get bookClubDefaultName => 'باشگاه کتاب';

  @override
  String get bookClubWeek1 => 'هفته 1';

  @override
  String get challengeDefault => 'چالش';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'در حال تایپ...';

  @override
  String get startChatConversation =>
      'برای شروع مکالمه اولین پیام را ارسال کنید.';

  @override
  String get chatBubblePost => 'ارسال کنید';

  @override
  String get chatBubblePostNotFound => 'پست پیدا نشد';

  @override
  String get chatBubbleAnonymous => 'ناشناس';

  @override
  String get chatBubbleStory => 'داستان';

  @override
  String get chatBubbleRead => 'بخوانید';

  @override
  String get errorLoadingContent => 'خطا در بارگیری محتوا.';

  @override
  String get newLikeTitle => 'لایک جدید!';

  @override
  String chapterWithNumber(int number) {
    return 'فصل $number';
  }

  @override
  String get nextChapter => 'فصل بعد';

  @override
  String get prevChapter => 'فصل قبل';

  @override
  String get shareSelectedText => 'متن انتخابی را به اشتراک بگذارید';

  @override
  String get selectTextFirst => 'ابتدا متن را انتخاب کنید';

  @override
  String get shareAsDiscussionDescription =>
      'به عنوان یک پست در بحث به اشتراک بگذارید';

  @override
  String get shareStoryToFriendDescription =>
      'داستان را به صورت پیام ارسال کنید';

  @override
  String get selectTextToShare => 'متن را برای اشتراک‌گذاری انتخاب کنید';

  @override
  String get autoArrange => 'تنظیم خودکار';

  @override
  String get factionPowerInfluence => 'ارزش‌های قدرت و نفوذ';

  @override
  String get factionPower => 'قدرت';

  @override
  String get factionInfluence => 'نفوذ';

  @override
  String get factionLeader => 'رهبر جناح';

  @override
  String get factionLeaderRole => 'رهبر';

  @override
  String get factionNoLeaderSelected => 'هیچ رهبر انتخاب نشده است';

  @override
  String get factionNoLeader => 'بدون رهبر';

  @override
  String get factionNoMembers => 'هنوز هیچ عضوی در این فراکسیون وجود ندارد.';

  @override
  String factionPowerPercent(String value) {
    return 'قدرت جناحی: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'تأثیر: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'رهبر: $name';
  }

  @override
  String get factionPowerLabel => 'قدرت';

  @override
  String get factionInfluenceLabel => 'نفوذ';

  @override
  String get timelineDateLabel => 'تاریخ / زمان';

  @override
  String get mapLoadError => 'نقشه بارگیری نشد (CORS / شبکه)';

  @override
  String get mapCartographyPanel => 'تابلوی نقشه برداری';

  @override
  String get mapAllLocations => 'همه مکان ها';

  @override
  String get mapNoLocationsFound => 'هیچ مکانی یافت نشد.';

  @override
  String get mapPinLocationType => 'نوع مکان';

  @override
  String get mapPinDefault => 'نقطه استاندارد';

  @override
  String get mapPinCastle => 'قلعه / دژ';

  @override
  String get mapPinCity => 'شهر / شهرک';

  @override
  String get mapPinForest => 'جنگل / منطقه';

  @override
  String get mapPinDungeon => 'سیاه چال / زیرزمین';

  @override
  String get mapPinTemple => 'معبد / منطقه مقدس';

  @override
  String get relationTreeView => 'درخت خانواده';

  @override
  String get relationNetworkView => 'شبکه ارتباط';

  @override
  String generationLevel(int level) {
    return 'نسل $level';
  }

  @override
  String get spouse => 'همسر';

  @override
  String get siblings => 'خواهر و برادر';

  @override
  String get descendants => 'نوادگان';

  @override
  String get ancestors => 'اجداد';

  @override
  String get familyTreeTab => 'درخت خانواده';

  @override
  String get moreFamilyTrees => 'بیشتر';

  @override
  String get createFamilyTree => 'درخت خانواده ایجاد کنید';

  @override
  String get familyTreeName => 'نام خانوادگی';

  @override
  String get familyTreeNameHint => 'به عنوان مثال خانواده کرالی';

  @override
  String get addFamilyMember => 'اضافه کردن عضو';

  @override
  String get editFamilyMember => 'ویرایش عضو';

  @override
  String get memberName => 'نام';

  @override
  String get memberNameHint => 'نام شخص را وارد کنید';

  @override
  String get relatedTo => 'مربوط به';

  @override
  String get relationLabelTitle => 'رابطه';

  @override
  String get relationLabelHint => 'به عنوان مثال پسر، دختر، همسر، نوه...';

  @override
  String get familyFounder => 'موسس خانواده';

  @override
  String get noFamilyTreesYet => 'هنوز هیچ درخت خانوادگی ایجاد نشده است.';

  @override
  String get noMembersYet =>
      'هنوز عضوی در این درخت وجود ندارد.\nبا اضافه کردن موسس شروع کنید.';

  @override
  String get deleteFamilyTree => 'حذف درخت خانواده';

  @override
  String get deleteMember => 'حذف عضو';

  @override
  String get familyTreeDeleteConfirm =>
      'آیا مطمئن هستید که می خواهید این شجره نامه و همه اعضای آن را حذف کنید؟';

  @override
  String get memberDeleteConfirm =>
      'آیا مطمئن هستید که می خواهید این عضو را حذف کنید؟';

  @override
  String get familyTreeCreated => 'شجره نامه ایجاد شد.';

  @override
  String get selectNone => 'هیچ (نیای ریشه)';

  @override
  String get founderLabel => 'بنیانگذار';

  @override
  String get swipeUpDiscover => 'برای کشف، انگشت خود را به بالا بکشید';

  @override
  String get postSaved => 'پست ذخیره شد!';

  @override
  String get postUnsaved => 'پست از ذخیره شده حذف شد.';

  @override
  String dailySwipesRemaining(int count) {
    return 'تند کشیدن روزانه به چپ: $count';
  }

  @override
  String get matchEveryone => 'همه';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'علاقه مشترک: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'طعم داستانی مشترک ✍️';

  @override
  String get authorCompatibility => 'سازگاری نویسنده ✨';

  @override
  String get itsAMatch => 'این یک مسابقه است! 🎉';

  @override
  String get icebreakerPrompt =>
      'یخ شکن: از آنها بپرسید:\n\"چه چیزی هنگام نوشتن بیشتر از همه به شما الهام می دهد؟\" ✍️';

  @override
  String get addBook => 'افزودن کتاب';

  @override
  String get matchProfilePreviewReason => 'پیش نمایش نمایه ✨';

  @override
  String get profileDefaultName => 'نام';

  @override
  String get genrePsychology => 'روانشناسی';

  @override
  String get genrePersonalGrowth => 'رشد شخصی';

  @override
  String get focusModeTitle => 'حالت فوکوس (Pomodoro)';

  @override
  String get focusModeTooltip => 'حالت فوکوس (Pomodoro)';

  @override
  String get focusModeDescription =>
      'زمان مطالعه خود را تنظیم کنید و متمرکز بمانید. وقتی زمان تمام شد، 25 XP کسب خواهید کرد!';

  @override
  String get focusModeComplete =>
      'حالت فوکوس را با موفقیت کامل کردید! شما 25 XP کسب کردید.';

  @override
  String get focusModeCongrats => 'تبریک می گویم!';

  @override
  String get focusModeClose => 'بستن';

  @override
  String get focusModePause => 'مکث کنید';

  @override
  String get focusModeResume => 'رزومه';

  @override
  String get focusModeStop => 'توقف کنید';

  @override
  String get focusModeTestLabel => '10 ثانیه (حالت تست)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes حداقل';
  }

  @override
  String get messagesTab => 'پیام ها';

  @override
  String get newDiscussion => 'بحث جدید';

  @override
  String get filters => 'فیلترها';

  @override
  String get allPosts => 'همه پست ها';

  @override
  String get popularTopics => 'موضوعات محبوب';

  @override
  String get myPosts => 'پست های من';

  @override
  String get communityFeed => 'فید انجمن';

  @override
  String get searchDiscussionsHint => 'جستجوی بحث ها...';

  @override
  String get popupAnnouncements => 'اطلاعیه های پاپ آپ';

  @override
  String get popupAnnouncementsDesc =>
      'پنجره های اعلامیه سفارشی که در راه اندازی برنامه و وب به کاربران نمایش داده می شود را مدیریت کنید.';

  @override
  String get newPopupAnnouncement => 'اطلاعیه پاپ آپ جدید';

  @override
  String get editPopupAnnouncement => 'ویرایش اعلامیه';

  @override
  String get popupTitle => 'عنوان اطلاعیه';

  @override
  String get popupMessage => 'پیام اطلاعیه';

  @override
  String get popupImageUrl => 'URL تصویر بنر (اختیاری)';

  @override
  String get popupButtonText => 'متن دکمه';

  @override
  String get popupActionUrl => 'پیوند اقدام (URL - اختیاری)';

  @override
  String get popupActiveDays => 'مدت زمان نمایش';

  @override
  String get popupPlatform => 'پلتفرم هدف';

  @override
  String get popupAllPlatforms => 'همه پلتفرم ها';

  @override
  String get popupOnlyMobile => 'فقط موبایل';

  @override
  String get popupOnlyWeb => 'فقط وب';

  @override
  String get popupPublishNow => 'اکنون منتشر کنید';

  @override
  String get popupAutoTranslateAll => 'ترجمه به همه زبان ها';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ با موفقیت به صورت خودکار به 13 زبان ترجمه شد! برای بررسی، برگه ها را بررسی کنید.';

  @override
  String get popupPreview => 'پیش نمایش';

  @override
  String get popupPreviewMode => 'حالت پیش نمایش (تست مدیریت)';

  @override
  String get popupStatistics => 'آمار';

  @override
  String get popupViews => 'بازدیدها';

  @override
  String get popupClicks => 'کلیک می کند';

  @override
  String get popupCtr => 'نرخ کلیک (CTR)';

  @override
  String get popupRemainingDays => 'مدت زمان باقی مانده';

  @override
  String get popupUnlimited => 'نامحدود / نامحدود';

  @override
  String get popupResetStats => 'بازنشانی آمار';

  @override
  String get popupDeleteConfirm =>
      'آیا مطمئنید که می خواهید این اعلامیه را حذف کنید؟';

  @override
  String get popupResetStatsConfirm =>
      'آیا مطمئن هستید که می خواهید شمارنده های آماری را بازنشانی کنید؟';

  @override
  String get popupNoAnnouncements => 'هنوز هیچ اطلاعیه بازشو اضافه نشده است.';

  @override
  String get popupInspectNow => 'اکنون بازرسی کنید';

  @override
  String get subscriptionMobileOnlyNotice =>
      'برای عضویت در نویسنده و دسترسی به محتوای برتر، لطفاً از برنامه تلفن همراه Codex استفاده کنید.';

  @override
  String get subscriptionRequiredNotice => 'درخواست اشتراک تایید یا فعال نیست.';

  @override
  String get directMessages => 'پیام های مستقیم';

  @override
  String get selectChatToStart =>
      'برای شروع چت، یک مکالمه را از لیست انتخاب کنید.';

  @override
  String get searchChats => 'جستجو در چت ها یا کاربران...';

  @override
  String get typeYourMessage => 'یک پیام تایپ کنید...';

  @override
  String get onlineNow => 'آنلاین';

  @override
  String get adminPortal => 'پورتال مدیریت کدکس';

  @override
  String get adminPortalSubtitle => 'مرکز مدیریت کامل سیستم، محتوا و کاربر';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'حذف استوری';

  @override
  String get kullanicilarinCihazDilineGore =>
      'اعلان های گل ایموجی را مطابق با زبان دستگاه کاربران ارسال می کند.';

  @override
  String get profilBasariylaTamamlandi => 'نمایه با موفقیت تکمیل شد!';

  @override
  String get yetkisizErisim => '⛔ دسترسی غیرمجاز';

  @override
  String get yeniHikayeBaslat => 'شروع داستان جدید';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'تصویر بزرگی که در بالای نمایه شما ظاهر می شود. توصیه شده: 1500x500 پیکسل';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ اعلان برای شمارش کاربر ارسال شد!';

  @override
  String get buHikayeYetiskinIcerik => 'این داستان حاوی محتوای بزرگسالان است.';

  @override
  String get gider => 'هزینه';

  @override
  String get dugumKaydedildi => 'گره ذخیره می شود.';

  @override
  String get str1Bolum => '1 قسمت';

  @override
  String get yeniBolumYaz => 'یک فصل جدید بنویسید';

  @override
  String get hikayeYayinlansinMi => 'داستان را منتشر کنیم؟';

  @override
  String get kanalBulunamadi => 'کانال پیدا نشد';

  @override
  String get str7Gun1Hafta => '7 روز (1 هفته)';

  @override
  String get hataNexterror => 'خطا: next.error';

  @override
  String get paraKazanmaSatinAlma => 'کسب درآمد، خرید و مسئولیت';

  @override
  String get istatistiklerSifirlandi => 'آمار بازنشانی شده است.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'هنوز نظری وجود ندارد.\\nاولین کسی باشید که نظر می دهد!';

  @override
  String get ellerSerbestAkilliKaydirma => 'اسکرول هوشمند هندزفری';

  @override
  String get bolumBasligiYazin => 'عنوان بخش بنویسید...';

  @override
  String get hikayeyiSil1 => 'حذف داستان';

  @override
  String get bosBolumEkle => 'اضافه کردن بخش خالی';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'شما نمی توانید برای داستان خود هدیه بفرستید!';

  @override
  String get ortalamaOkumaSuresi => 'میانگین زمان مطالعه';

  @override
  String get kapakFotografiGuncellendi => 'عکس روی جلد به روز شد!';

  @override
  String get buHikayeIcinHediye =>
      'قابلیت ارسال هدیه برای این داستان فعال نیست.';

  @override
  String get henuzTartismaBulunmuyor => 'هنوز هیچ بحثی وجود ندارد.';

  @override
  String get girisYapmalisiniz => 'شما باید وارد شوید.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'جادوگر ماجراجویی شما را آماده کرده است!';

  @override
  String get magazaUrunIdSku => 'شناسه محصول فروشگاه (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder => 'ارسال اعلان برای همه کاربران';

  @override
  String get bolumleriYonet => 'مدیریت بخش ها';

  @override
  String get girisYapmanizGerekiyor => 'شما باید وارد شوید';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'همانطور که گره ها را اضافه می کنید، نقشه راه به طور خودکار ایجاد می شود.';

  @override
  String get islemYapiliyor => 'معامله در حال انجام ...';

  @override
  String get ulkeDagilimi => '🌍 توزیع کشوری';

  @override
  String get tarihformatdatedata => 'DATE: _formatDate(داده[';

  @override
  String get metinKopyalandi => 'متن کپی شد';

  @override
  String get secenekI1Orn => 'گزینه i + 1 (مثلاً: حرکت به چپ)';

  @override
  String get profilFotografi => 'عکس پروفایل';

  @override
  String get sonGuncellenen => 'آخرین به روز رسانی';

  @override
  String get sesDosyasiBasariylaYuklendi => 'فایل صوتی با موفقیت آپلود شد.';

  @override
  String get buyut => 'بزرگ کردن';

  @override
  String get hikayeBasariylaSilindi => 'داستان با موفقیت حذف شد.';

  @override
  String get henuzKullaniciDilVerisi => 'هنوز هیچ داده زبان کاربری وجود ندارد.';

  @override
  String get codexYoneticiKonsolu => 'کنسول مدیریت کدکس';

  @override
  String get str30Gun1Ay => '30 روز (1 ماه)';

  @override
  String get sesEsleme => 'تطبیق صدا';

  @override
  String get pleaseSelectAChannel => 'لطفا تصویر کانال را انتخاب کنید';

  @override
  String get coinMiktari => 'مقدار سکه';

  @override
  String get siralamayiGuncelle => 'به روز رسانی رتبه بندی';

  @override
  String get str2026CodexTumHaklari => '© 2026 Codex. تمامی حقوق محفوظ است.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'رای شما با موفقیت ثبت شد! سرنوشت داستان در حال مشخص شدن است.';

  @override
  String get gelir => 'درآمد';

  @override
  String get birMesajYazinGondermek =>
      'پیامی را تایپ کنید... (برای ارسال وارد کنید، برای خط جدید Shift+Enter)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'امنیت حساب و تنظیمات کاربر را مدیریت کنید.';

  @override
  String get profilFotografiGuncellendi => 'عکس پروفایل به روز شد';

  @override
  String get profiliGor => 'نمایه را ببینید';

  @override
  String get gelismisOzellikler => 'ویژگی های پیشرفته';

  @override
  String get sekmeBulunamadi => 'برگه پیدا نشد';

  @override
  String get appleGirisHatasiE => 'خطای ورود اپل: e';

  @override
  String get profiliGoruntule => 'مشاهده نمایه';

  @override
  String get detayIcinTikla => 'برای جزئیات کلیک کنید';

  @override
  String get yapayZekaOzellikleriniTum =>
      'ویژگی های هوش مصنوعی را برای همه کاربران روشن/خاموش کنید.';

  @override
  String get str1BuradanBasla => '1. از اینجا شروع کنید';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'آیا مطمئن هستید که می خواهید از حساب خود خارج شوید؟';

  @override
  String get ornekAlintiEkle => '🎲 نمونه نقل قول اضافه کنید';

  @override
  String get str3Gun => '3 روز';

  @override
  String get hikayeDallanmaHaritasi => 'نقشه انشعاب داستان';

  @override
  String get enCokOkunan10 => '10 داستان برتر';

  @override
  String get yazarVeyaKullaniciAra => 'جستجوی نویسنده یا کاربر...';

  @override
  String get buyuMaceraOkulVe => 'جادو، ماجراجویی، مدرسه و جهان های غوطه ور';

  @override
  String get ornCodex32Buyuk => 'مثال: به‌روزرسانی اصلی Codex 3.2!';

  @override
  String get yeniBolumOlusturVe => 'ایجاد و نصب پارتیشن جدید';

  @override
  String get otomatikTaslakOlusturur =>
      'به طور خودکار پیش نویس ها را ایجاد می کند';

  @override
  String get yorumunuzuYazin => 'نظر خود را بنویسید...';

  @override
  String get lutfenBirHikayeSecin => 'لطفا یک داستان انتخاب کنید';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'به عنوان یک داستان پولی منتشر کنید';

  @override
  String get degistir => 'تغییر دهید';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ اعلان برای شمارش کاربر به زبان ها [selectedLanguage] ارسال شد!';

  @override
  String get oynatilacakDosyaBulunamadi => 'هیچ فایلی برای پخش یافت نشد';

  @override
  String get yoneticiPaneliniAc => 'پنل مدیریت را باز کنید';

  @override
  String get siralama => 'ترتیب';

  @override
  String get henuzMesajinizYok => 'شما هنوز هیچ پیامی ندارید';

  @override
  String get str10801620Onerilir => '1080×1620 توصیه می شود';

  @override
  String get okumaHizi => 'سرعت خواندن';

  @override
  String get lutfenEnAzBir =>
      'لطفا عنوان و متن اطلاعیه را حداقل به یک زبان پر کنید.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'پیوند ارجاع (URL - مشترک برای همه زبان ها)';

  @override
  String get str14Gun2Hafta => '14 روز (2 هفته)';

  @override
  String get str10Bolum => '10 قسمت';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'هنوز اطلاعات جنسیتی وجود ندارد.';

  @override
  String get platformKurallariKullanimKosullari =>
      'قوانین پلت فرم، شرایط استفاده و سیاست های حفظ حریم خصوصی.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'آواتار دایره ای که در استوری ها و نظرات شما ظاهر می شود.';

  @override
  String get sehirDagilimi => '🏙️ توزیع شهر';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'برای همه کاربران اعلان ارسال می کند.';

  @override
  String get tumHayaletVerileriSiler =>
      'تمام داده های ارواح را حذف می کند و شمارنده ها را با داده های واقعی همگام می کند.';

  @override
  String get altin => 'طلا';

  @override
  String get enCokBegenilen => 'بیشترین پسند';

  @override
  String get magazaUrunId => 'شناسه محصول فروشگاه';

  @override
  String get enFazla2Secenek => 'حداکثر 2 گزینه';

  @override
  String get kisaBirAltNot => 'می توانید پاورقی یا زمینه مختصری اضافه کنید.';

  @override
  String get kapakResmiSec => 'تصویر جلد را انتخاب کنید';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'متن اطلاعیه برای نمایش به کاربران...';

  @override
  String get buBolumuSilmekIstediginize =>
      'آیا مطمئن هستید که می خواهید این بخش را حذف کنید؟ این عمل قابل لغو نیست.';

  @override
  String get nasilYapilir => 'چگونه؟';

  @override
  String get dileOzelBildirim => 'اطلاعیه خاص زبان';

  @override
  String get fotografYuklenemediE => 'عکس بارگیری نشد: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'بخش جدید ایجاد و پیوند داده شد: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'هنوز هیچ پیامی به کانال ارسال نشده است.';

  @override
  String get ozelBirArkaPlan =>
      'یک عکس پس‌زمینه سفارشی آپلود کنید یا شیب‌های رنگی را سفارشی کنید.';

  @override
  String get yeniDuyuru => 'اطلاعیه جدید';

  @override
  String get str90Gun3Ay => '90 روز (3 ماه)';

  @override
  String get duyuruSilindi => 'اطلاعیه حذف شده است.';

  @override
  String get hataSnapshoterror => 'خطا: snapshot.error';

  @override
  String get yorumGonderilemedi => 'نظر ارسال نشد.';

  @override
  String get duyuruyuSil => 'حذف اعلامیه';

  @override
  String get buHikayeyeIlkYorumu =>
      'اولین نفری باشید که در مورد این داستان نظر می دهد!';

  @override
  String get ilkBolumuYaz => 'فصل اول را بنویسید';

  @override
  String get gelismisDuzenleyici => 'ویرایشگر پیشرفته';

  @override
  String get bildirimIcerigi => 'محتوای اطلاع رسانی';

  @override
  String get bolumBasligi => 'عنوان بخش ...';

  @override
  String get buHikayeninTelifHaklari => 'حق چاپ این داستان متعلق به من است.';

  @override
  String get coinMiktari1 => 'مقدار سکه';

  @override
  String get sesEslemeleriKaydedildi => 'مسابقات صوتی ضبط شد!';

  @override
  String get str3YazarNotuAciklama => '3. یادداشت / توضیحات نویسنده (اختیاری)';

  @override
  String get kirpBaslangic => 'برش شروع';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'از آثار خود درآمد کسب کنید، وضعیت نویسنده خود را افزایش دهید و در رویدادها شرکت کنید.';

  @override
  String get enCokOkunan => 'بیشترین خوانده شده';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ اعلامیه پاپ آپ چند زبانه با موفقیت منتشر شد!';

  @override
  String get sesliOkumaTts => 'خواندن با صدای بلند (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (currencySym)';

  @override
  String get onizleTest => 'پیش نمایش (تست)';

  @override
  String get ceviriHatasiE => 'خطای ترجمه: e';

  @override
  String get hataE => 'خطا: e';

  @override
  String get sesDosyasiSecilirkenHata => 'خطا در انتخاب فایل صوتی: e';

  @override
  String get konumAlinamadiE => 'مکان به دست نیامد: e';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'تعمیرات داده های توالی را ذخیره می کند.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ با موفقیت به تمامی کاربران تحویل داده شد.';

  @override
  String get anaSayfayaDon => 'بازگشت به صفحه اصلی';

  @override
  String get yeniSohbetBaslat => 'گپ جدید را شروع کنید';

  @override
  String get satis => 'فروش';

  @override
  String get vazgec => 'لغو کنید';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'جمله یا نقل قولی بنویسید که توجه خوانندگان را جلب کند.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'برای تجربه ای بدون آگهی، قسمت های انحصاری و موارد دیگر ارتقا دهید.';

  @override
  String get koleksiyonAdi => 'نام مجموعه ...';

  @override
  String get yeniYorum => 'نظر جدید';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'داستان شما برای خوانندگان قابل مشاهده خواهد بود. آیا می خواهید ادامه دهید؟';

  @override
  String get kucult => 'کاهش دهد';

  @override
  String get sistemOnarildiResult => '✅ سیستم تعمیر شده: نتیجه[';

  @override
  String get topluSistemMesaji => 'پیام سیستم انبوه';

  @override
  String get str365Gun1Yil => '365 روز (1 سال)';

  @override
  String get burasiHenuzBaglanmadi => 'این مکان هنوز متصل نیست!';

  @override
  String get dileOzelTopluBildirim => 'اعلان انبوه خاص زبان';

  @override
  String get mesajIcerigi => 'محتوای پیام';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'قسمت هایی که می توانید از صداپیشگان استاد گوش دهید';

  @override
  String get ayarlarYakindaEklenecek => 'تنظیمات به زودی اضافه خواهد شد';

  @override
  String get simdiYukselt => 'اکنون ارتقا دهید';

  @override
  String get yorumBegenisi => 'کامنت لایک';

  @override
  String get oynatmaHatasiE => 'خطای پخش: e';

  @override
  String get gorselAfisUrlIstege => 'نشانی وب تصویر / بنر (اختیاری - رایج)';

  @override
  String get hemenBaslayalim => 'بیایید شروع کنیم!';

  @override
  String get gecersizGorselUrl => '⚠️ URL تصویر نامعتبر است';

  @override
  String get ileri => 'به جلو';

  @override
  String get gumus => 'نقره ای';

  @override
  String get yazarlar => 'نویسندگان';

  @override
  String get siteyeDon => 'بازگشت به سایت';

  @override
  String get destekYaniti => 'پاسخ پشتیبانی';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'نقل قول ها را در فید اکتشاف به اشتراک بگذارید';

  @override
  String get str1HikayeBaglantisiIstege => '1. پیوند داستان (اختیاری)';

  @override
  String get usernameStreakGunSeri => '@username • 🔥 streak day serial • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'به طور خودکار ماهانه تمدید می شود';

  @override
  String get ornIncele => 'مثال: بررسی';

  @override
  String get yetiskinIcerik18 => 'محتوای بزرگسالان (18+)';

  @override
  String get yorumunuzGonderildi => 'نظر شما ارسال شد!';

  @override
  String get baskaBirHikayedenIlham => 'با الهام از داستان دیگری';

  @override
  String get baslikVeIcerikBos => 'عنوان و محتوا نمی تواند خالی باشد!';

  @override
  String get lutfenOnceBirDilde =>
      'لطفاً ابتدا عنوان و پیام را به یک زبان بنویسید، سپس به صورت خودکار ترجمه کنید.';

  @override
  String get herkeseGonder => 'برای همه ارسال کنید';

  @override
  String get kapakFotografi => 'عکس روی جلد';

  @override
  String get cikar => 'علاقه';

  @override
  String get henuzYasVerisiBulunmuyor => 'هنوز اطلاعات سنی وجود ندارد.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'عنوان (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => 'لطفا یک نقل قول یا متن تیزر وارد کنید.';

  @override
  String get mesajiniz => 'پیام شما...';

  @override
  String get hataOlustuE => 'خطا رخ داده است: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 اطلاعیه ها در حال ارسال هستند...';

  @override
  String get yalnizcaCodex => 'فقط کدکس';

  @override
  String get toplulugunEnCokOkudugu =>
      'داستان هایی که جامعه بیشتر از همه در مورد آنها می خواند و صحبت می کند';

  @override
  String get ortakliktanCikar => 'خروج از مشارکت';

  @override
  String get bolumKaydedildi => 'اپیزود ضبط شد';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'به ابزارهای مدیریت سیستم، تعدیل، امور مالی و نمایش دسترسی داشته باشید.';

  @override
  String get alintilandi => 'نقل شده';

  @override
  String get dahaFazlaGor => 'بیشتر ببینید';

  @override
  String get sihirbazlaBaslaGiris2 => 'شروع با Wizard (مقدمه + 2 پایان)';

  @override
  String get str1Gun => '1 روز';

  @override
  String get gorselGonder => 'ارسال تصویر';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'هیچ برنامه اشتراک معلقی وجود ندارد.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ داستان ها و روایت های صوتی';

  @override
  String get bolumSilindi => 'بخش حذف شد';

  @override
  String get ornHarikaHaber => 'مثال: خبر عالی! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'جزئیات داستان خود را و به اشتراک گذاری آن با جهان';

  @override
  String get hikayeleriniKesfetYazVe =>
      'داستان های خود را کشف کنید، بنویسید و به اشتراک بگذارید.';

  @override
  String get hikayeyiGoruntule => 'مشاهده داستان';

  @override
  String get bildirimBasligi => 'عنوان اطلاعیه';

  @override
  String get ornYeniBolumYayinlandi =>
      'مثال: قسمت جدید منتشر شده است، اکنون آن را بخوانید! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari => 'نویسندگان درخشان جدید جامعه';

  @override
  String get silinecek => 'حذف خواهد شد';

  @override
  String get buPaneleErismekIcin => 'برای دسترسی به این پنل باید وارد شوید.';

  @override
  String get str2AlintiTeaserMetni => '2. نقل قول و متن تیزر';

  @override
  String get henuzAktifOkurVerisi => 'هنوز هیچ داده خواننده فعالی وجود ندارد.';

  @override
  String get tirnakIcineAl => '❝ آن را در گیومه قرار دهید';

  @override
  String get ornBolum4 => 'مثال: فصل 4';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ اعلامیه چند زبانه به روز شد!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ تعداد کاربر به روز شده، نمایه گمشده تعمیر شده!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'مرواریدهای پنهان با نمرات بالا در انتظار کشف شدن';

  @override
  String get fiyat => 'PRICE (\\)';

  @override
  String get kirpBitisSil => 'برش پایان (حذف)';

  @override
  String get kapsamliSistemOnarimi => 'تعمیرات جامع سیستم';

  @override
  String get romanVeyaOykuKurgusu => 'یک رمان یا داستان کوتاه بسازید';

  @override
  String get str4GorselDegradeTasarimi => '4. طراحی بصری و گرادیان';

  @override
  String get henuzBolumEklenmemis => 'هنوز هیچ فصلی اضافه نشده است.';

  @override
  String get lutfenBirAlintiVeya1 => 'لطفا یک نقل قول یا تار بنویسید.';

  @override
  String get teaserPaylas => 'تیزر را به اشتراک بگذارید';

  @override
  String get monetizationAndResponsibilities => 'کسب درآمد، خرید و مسئولیت';

  @override
  String get voiceMappingsSaved => 'مسابقات صوتی ضبط شد!';

  @override
  String get storyLinkOptional => '1. پیوند داستان (اختیاری)';

  @override
  String get quoteTeaserTextTitle => '2. نقل قول و متن تیزر';

  @override
  String get writeCatchySentenceOrQuote =>
      'جمله یا نقل قولی بنویسید که توجه خوانندگان را جلب کند.';

  @override
  String get authorNoteOptional => '3. یادداشت / توضیحات نویسنده (اختیاری)';

  @override
  String get addShortNoteOrContext =>
      'می توانید پاورقی یا زمینه مختصری اضافه کنید.';

  @override
  String get imageAndGradientDesign => '4. طراحی بصری و گرادیان';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'یک عکس پس‌زمینه سفارشی آپلود کنید یا شیب‌های رنگی را سفارشی کنید.';

  @override
  String get copyrightBelongsToMe => 'حق چاپ این داستان متعلق به من است.';

  @override
  String get matureContent18 => 'محتوای بزرگسالان (18+)';

  @override
  String get storyContainsMatureContent =>
      'این داستان حاوی محتوای بزرگسالان است.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'سریال های انحصاری که فقط در کدکس می توانید آن ها را بخوانید';

  @override
  String get mostReadAndDiscussedStories =>
      'داستان هایی که جامعه بیشتر از همه در مورد آنها می خواند و صحبت می کند';

  @override
  String get top10ReadStories => '10 داستان برتر';

  @override
  String get audioStoriesAndNarrations => '🎙️ داستان ها و روایت های صوتی';

  @override
  String get episodesNarratedByMasters =>
      'قسمت هایی که می توانید از صداپیشگان استاد گوش دهید';

  @override
  String get magicAdventureSchoolUniverses =>
      'جادو، ماجراجویی، مدرسه و جهان های غوطه ور';

  @override
  String get newShiningAuthorsOfCommunity => 'نویسندگان درخشان جدید جامعه';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'مرواریدهای پنهان با نمرات بالا در انتظار کشف شدن';

  @override
  String get manageAccountSecurityPreferences =>
      'امنیت حساب و تنظیمات کاربر را مدیریت کنید.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'از آثار خود درآمد کسب کنید، وضعیت نویسنده خود را افزایش دهید و در رویدادها شرکت کنید.';

  @override
  String get platformRulesTermsPrivacy =>
      'قوانین پلت فرم، شرایط استفاده و سیاست های حفظ حریم خصوصی.';

  @override
  String get accessAdminToolsAndFinance =>
      'به ابزارهای مدیریت سیستم، تعدیل، امور مالی و نمایش دسترسی داشته باشید.';

  @override
  String get startNewStory => 'شروع داستان جدید';

  @override
  String get createNovelOrStoryPlot => 'یک رمان یا داستان کوتاه بسازید';

  @override
  String get shareQuoteInExploreFeed =>
      'نقل قول ها را در فید اکتشاف به اشتراک بگذارید';

  @override
  String get supportReply => 'پاسخ پشتیبانی';

  @override
  String get invalidImageUrlWarning => '⚠️ URL تصویر نامعتبر است';

  @override
  String get incomeHeader => 'درآمد';

  @override
  String get expenseHeader => 'می رود';

  @override
  String get salesHeader => 'فروش';

  @override
  String get bulkSystemMessage => 'پیام سیستم انبوه';

  @override
  String get sendsNotificationToAllUsers =>
      'برای همه کاربران اعلان ارسال می کند.';

  @override
  String get languageSpecificBulkNotification => 'اعلان انبوه خاص زبان';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'اعلان های گل ایموجی را مطابق با زبان دستگاه کاربران ارسال می کند.';

  @override
  String get updateRankings => 'به روز رسانی رتبه بندی';

  @override
  String get repairsRecordOrderData =>
      'تعمیرات داده های توالی را ذخیره می کند.';

  @override
  String get comprehensiveSystemRepair => 'تعمیرات جامع سیستم';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'تمام داده های ارواح را حذف می کند و شمارنده ها را با داده های واقعی همگام می کند.';

  @override
  String get coverPhotoLabel => 'عکس روی جلد';

  @override
  String get coverPhotoDesc =>
      'تصویر بزرگی که در بالای نمایه شما ظاهر می شود. توصیه شده: 1500x500 پیکسل';

  @override
  String get profilePhotoLabel => 'عکس پروفایل';

  @override
  String get profilePhotoDesc =>
      'آواتار دایره ای که در استوری ها و نظرات شما ظاهر می شود.';

  @override
  String get silverTier => 'نقره ای';

  @override
  String get goldTier => 'طلا';

  @override
  String get payAction => 'پرداخت';

  @override
  String get deleteStoryPermanentlyDesc =>
      'این عمل قابل لغو نیست. داستان شما، فصل ها و شخصیت های آن به طور کامل حذف شده است.';

  @override
  String get sendAction => 'ارسال کنید';

  @override
  String get quotedLabel => 'نقل شده';

  @override
  String get likesLabel => 'مانند';

  @override
  String get commentLikesLabel => 'کامنت لایک';

  @override
  String get newReplyLabel => 'پاسخ جدید';

  @override
  String get chaptersHeader => 'بخش ها';

  @override
  String get appearanceHeader => 'مشاهده کنید';

  @override
  String get libraryNav => 'کتابخانه';

  @override
  String get evetOkumaEkraninda => 'بله! روی صفحه خواندن';

  @override
  String get epikDunyalar => 'دنیای حماسی';

  @override
  String get kaldiginYerdenDevamEt => 'از جایی که رها کردید ادامه دهید';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'زمان یک توهم بود. ما دو روح گمشده در آن توهم بودیم.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'برای ویرایش تنظیمات قیمت، ابتدا باید یک اثر اصلی پولی را از پورتال نویسنده منتشر کرده باشید.';

  @override
  String get danAlmakGerekebilirVeya =>
      'ممکن است لازم باشد آن را از صفحه اصلی یا به سادگی از صفحه اصلی دریافت کنید';

  @override
  String get sifremiUnuttum => 'رمز عبور من را فراموش کرده اید؟';

  @override
  String get kalbimeDanisirim => 'با قلبم مشورت میکنم';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World بخش ویژه ای است که به شما امکان می دهد جهان یک داستان را با جزئیات بیان کنید. دارای سه برگه است:\\n\\n• شخصیت‌ها: نمایه‌ها، ویژگی‌ها و روابط شخصیت‌های داستان.\\n• جهان و فرهنگ لغت: اصطلاحات، مکان‌ها و مفاهیم خاص داستان.\\n• جدول زمانی: ترتیب زمانی رویدادها در داستان.\\n\\nدر صفحه جزئیات داستان.';

  @override
  String get tartismaCodex => 'بحث - کدکس';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount فصل';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'خطای نشان نویسندگی: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'معیارهای عملکرد';

  @override
  String get hikayeDiliniSecin => 'زبان داستان را انتخاب کنید';

  @override
  String get maceraVeKesif => 'ماجراجویی و اکتشاف';

  @override
  String get baglanmadi => 'متصل نیست!';

  @override
  String get islemIptalEdildi => 'معامله لغو شده است.';

  @override
  String get googlePlayStoreGuvenli => 'پرداخت امن فروشگاه Google Play';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs کاربر ثبت نام شده';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'زمان پایان باید جلوتر از شروع باشد!';

  @override
  String get kuslar => 'پرندگان';

  @override
  String get ispanya => 'اسپانیا';

  @override
  String get ctrOrani => 'نرخ CTR';

  @override
  String get premium => 'حق بیمه\\';

  @override
  String get hizliGecildi => 'سریع بود';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'قفل را با سکه $coinCost باز کنید';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'اضافه شده: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'خطای کنترل کننده پیام پس زمینه: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'تخفیف خرید عمده (کل کتاب)';

  @override
  String get aytugCan => 'آیتوگ کان';

  @override
  String get empatiVeSefkat => 'همدلی و شفقت';

  @override
  String get yetersizBakiyeVeyaBir => 'بودجه کافی نیست یا خطایی رخ داده است.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'این بخش را فقط برای مشترکین خود بسازید.';

  @override
  String get codexCoinPackage => 'بسته سکه کدکس';

  @override
  String get muzikZatenCaliyor => 'موسیقی در حال پخش است.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 اشکال زدایی ProfileCheckWrapper: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'گزارش های فروش';

  @override
  String get subscriptionpricecoins => 'اشتراک قیمت سکه';

  @override
  String get goToProfileSettings =>
      'به نمایه > تنظیمات > زبان بروید تا بین ترکی، انگلیسی و سایر زبان های پشتیبانی شده جابجا شوید.';

  @override
  String get hakkimizda => 'درباره ما';

  @override
  String get kategori => 'دسته بندی';

  @override
  String get guvendigimInsanlaraSorarim =>
      'از افرادی که به آنها اعتماد دارم می پرسم';

  @override
  String get kalpCarpintisi => 'تپش قلب';

  @override
  String get sistemTemaAyarlari => 'تنظیمات سیستم و تم';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Speed';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee سکه';
  }

  @override
  String get butonuylaErisebilirsiniz =>
      'با دکمه می توانید به آن دسترسی پیدا کنید.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'اگر ایمیل را در صندوق ورودی خود نمی بینید، لطفاً پوشه **هرزنامه** خود را بررسی کنید.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg پیش';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'کدام سلاح را در جنگ انتخاب می کنید؟';

  @override
  String get insanSesiniOnPlana => 'صدای انسان را به منصه ظهور می رساند';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'برای ساختن اولین داستان';

  @override
  String get aylikAbonelik => 'اشتراک ماهانه';

  @override
  String get gonderiniYenidenPaylasti => '] پست شما را دوباره به اشتراک گذاشت.';

  @override
  String get elaraYilmaz => 'الرا یلماز';

  @override
  String populerAkisHatasiE(Object e) {
    return 'خطای رایج جریان: $e';
  }

  @override
  String get istatistiklerPerformans => 'آمار و عملکرد';

  @override
  String get butonunuKullanin => 'از دکمه استفاده کنید.';

  @override
  String get morRuya => 'رویای بنفش';

  @override
  String get ruyalarindaNeGorursun => 'در رویاهای خود چه می بینید؟';

  @override
  String get liderBenYonetirim => 'رهبر - من رهبری می کنم';

  @override
  String get studyoYankisi => 'استودیو اکو';

  @override
  String get yazarinMelekYatirimcisiOl => 'سرمایه گذار فرشته نویسنده شوید';

  @override
  String get str45CodexCoinsCredited =>
      '45 سکه Codex به طور خودکار هر ماه به حساب شما واریز می شود.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'می توانید از نماد زنگ در نوار بالا به اعلان های خود دسترسی پیدا کنید. شما اعلان رویدادهایی مانند دنبال کنندگان جدید، لایک قسمت ها، نظرات و مسابقات را دریافت خواهید کرد.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'با انتخاب یکی از قالب ها شروع به نوشتن فصل های خود کنید. می توانید متن خود را با ویرایشگر پیشرفته متن غنی فرمت کنید.';

  @override
  String get baskalariniKorumayaCalisirim =>
      'من سعی می کنم از دیگران محافظت کنم';

  @override
  String get hikayeninBuKisminiHenuz =>
      'هنوز این قسمت از داستان را ننوشته ای...';

  @override
  String get digerBelirtilmemis => 'دیگر / نامشخص';

  @override
  String get hikayeTamamlandiMi => 'آیا داستان کامل است؟';

  @override
  String errorFetchingProfileE(Object e) {
    return 'خطا در واکشی نمایه: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'می توانید حساب خود را برای همیشه از نمایه > تنظیمات > مدیریت حساب حذف کنید. تأیید رمز عبور برای حذف لازم است. این عمل غیرقابل برگشت است و تمام داستان‌ها، نظرات و داده‌های شما برای همیشه حذف خواهند شد.';

  @override
  String get abonelikBasarili => 'اشتراک با موفقیت انجام شد!';

  @override
  String get esi => 'همسر';

  @override
  String get sirlar => 'اسرار';

  @override
  String get enKaliteliGorunumIcin =>
      'برای نمایش بهترین کیفیت، توصیه می کنیم تصویری با نسبت 1:1 (مربع) و حداقل اندازه 1080x1080 پیکسل انتخاب کنید.';

  @override
  String get rusca => '🇷🇺 روسی (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'توضیحات مختصر (خلاصه / تاپیک)';

  @override
  String get kalkisaSonOnSaniye =>
      'ده ثانیه تا برخاستن. به عقب نگاه نکردم تا اینکه دنیا کمی آبی شد. ما آخرین افرادی بودیم که زنده بودند.';

  @override
  String get ogle => 'ظهر';

  @override
  String get eserUcretlendirmesi => 'قیمت گذاری کار';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.days remainingDays';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'به هیچ جا متصل نیست (برای انتخاب ضربه بزنید)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'فرشته سرمایه گذاران داستان (وال رئیس)';

  @override
  String get yonetimPaneli => 'پنل مدیریت';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'ایمیل تایید دوباره ارسال شد. لطفا صندوق ورودی خود را بررسی کنید.';

  @override
  String get yeniProfilCercevenAktif => 'قاب نمایه جدید شما فعال است!';

  @override
  String get karanlikOrmanaDogruKossun => 'بگذارید به سمت جنگل تاریک بدود';

  @override
  String get yasSiniri => 'محدودیت سنی';

  @override
  String get kategori1 => 'CATEGORY *';

  @override
  String get seftali => '🍑 هلو';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'موفق';

  @override
  String get ispanyolcaEs => 'اسپانیایی (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'همه تبلیغات حذف می شوند، تجربه خواندن بدون وقفه.';

  @override
  String get ortalamaOkunmaHikaye => 'میانگین خواندن / داستان';

  @override
  String get derinSulardaGecenBir => 'مبارزه برای بقا در آبهای عمیق.';

  @override
  String get cevrimici => ') • آنلاین';

  @override
  String get gecmistenSil => 'حذف از تاریخچه';

  @override
  String get sosyalMedyaBaglantilar => 'رسانه های اجتماعی و پیوندها';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle زنده است! همین الان شروع به خواندن کنید.';
  }

  @override
  String get userProfileSynced => '👤 نمایه کاربر همگام سازی شد';

  @override
  String get kapakResmi => 'تصویر جلد';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - نمایه - Codex';
  }

  @override
  String get yazili => 'نوشته شده است';

  @override
  String get tartismaKonusu => 'موضوع بحث';

  @override
  String get googlePlayUzerinden => 'از طریق گوگل پلی';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'گوش دادن از $widget.storyTitle - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount تخفیف عمده';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'پاراگراف.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'عنوان داستان';

  @override
  String get hizSpeed => 'سرعت';

  @override
  String get yeniMesajYaz => 'پیام جدید بنویس';

  @override
  String get yildizTozuGunlukleri => 'Stardust Chronicles';

  @override
  String get affederimHerkesHataYapar => 'متاسفم، همه اشتباه می کنند';

  @override
  String get topluBildirimGonder => 'ارسال اعلان انبوه';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'جزیره اسرارآمیز: قدم اول';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'مجوز اعلان داده شد!';

  @override
  String get magarayaSaklan => 'در غار پنهان شوید';

  @override
  String get arabic1 => 'عربی';

  @override
  String get kitapOkurArastirmaYaparim => 'کتاب می خوانم و تحقیق می کنم.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice سکه / فصل';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(بازدیدها) بازدیدها';
  }

  @override
  String get earnedcoins => 'سکه های کسب شده';

  @override
  String get birHikayeninDetaySayfasinda => 'در صفحه جزئیات یک داستان';

  @override
  String get arkadaslarimlaVakitGeciririm => 'با دوستانم وقت می گذرانم';

  @override
  String get geriBildirimlerIletisim => 'بازخورد و تماس';

  @override
  String get aylikAbonelikUcretiCodex => 'هزینه اشتراک ماهانه (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'خطای حذف اعلان انبوه (ممکن است برخی قبلاً حذف شده باشند): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'با کلیک بر روی دکمه می توانید یک داستان جدید ایجاد کنید. عنوان، تصویر جلد، دسته، برچسب ها و اطلاعات شخصیت را به داستان خود اضافه کنید. سپس';

  @override
  String get satinAlmalarGeriYukleniyor => 'بازیابی خریدها...';

  @override
  String get bolumlerHalinde => 'در بخش ها';

  @override
  String get okumaEkranininAltKismindaki =>
      'می توانید با کلیک بر روی نماد نظر در پایین صفحه خواندن، در مورد قسمت نظر دهید. همچنین می توانید یک پاراگراف را در متن انتخاب کنید و یک نظر درونی مستقیماً در آن بخش بگذارید.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ خطا در همگام‌سازی نمایه کاربر: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'خطای آمار همگام‌سازی بی‌صدا: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'تابلوی امتیازات هفتگی';

  @override
  String get toplamBegeni => 'کل لایک ها';

  @override
  String get okuyucuSeviyeGruplariRpg => 'گروه‌های سطح خواننده (RPG)';

  @override
  String get ingilizceEn => 'انگلیسی (EN)';

  @override
  String get dunyayiDegistirenBirBulusla => 'با اختراعی که دنیا را تغییر داد';

  @override
  String get mutluDonus => 'بازگشت مبارک';

  @override
  String get terkSayisi => 'تعداد ترک تحصیل';

  @override
  String get karanlikSular => 'آبهای تاریک';

  @override
  String get studyoMikseri => 'استودیو میکسر';

  @override
  String get golgeSehir => 'شهر سایه';

  @override
  String get hikayeBasariylaYayinlandi => 'داستان با موفقیت منتشر شد!';

  @override
  String get zirveOdakClimax => 'تمرکز قله (CLIMAX)';

  @override
  String get okumayaHazirMisin => 'آیا شما آماده خواندن هستید؟';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'نویسندگانی را اضافه کنید که بتوانید داستان خود را با آنها بنویسید یا ویرایش کنید.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'تغییرات نام کاربری محدود شده است. بعد از $days می توانید نام جدیدی انتخاب کنید.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'من شدم ]! شما کدام شخصیت هستید؟ #کدکس';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'وقتی در آخرین لبه کیهان ایستادم، چیزی برای نگاه کردن به آن باقی نمانده بود.';

  @override
  String get kitaplar => 'کتاب ها';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 نمایه کاربر کش شد: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin یک ارز مجازی درون برنامه ای است. می‌توانید از راه‌های زیر درآمد کسب کنید:\\n\\n• ورود روزانه\\n• خواندن داستان‌ها\\n• نظر دادن\\n• نشان‌های کسب درآمد\\n• رتبه بالا در تابلوی امتیازات\\n\\nهمچنین فروشگاه سکه\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'شما می توانید با کلیک بر روی نماد، یک نوک سکه برای نویسنده ارسال کنید. این یک راه عالی برای حمایت از نویسنده است.';

  @override
  String get tumVerileriToplarim => 'من تمام داده ها را جمع آوری می کنم';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match یک ویژگی اجتماعی است که به شما امکان می دهد با سایر خوانندگان با سلیقه خواندن مشابه هماهنگ شوید. می‌توانید با استفاده از رابط تند کشیدن مانند Tinder، سایر کاربران را لایک کنید یا از آنها عبور کنید. اگر یک لایک متقابل وجود داشته باشد، با شما مطابقت داده می شود و می توانید مستقیماً یک چت را شروع کنید. شما می توانید معیارهای سبک و زبان دلخواه خود را با تنظیمات فیلتر مشخص کنید.';

  @override
  String get populer => 'محبوب';

  @override
  String get dunya => 'جهان';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'شما هنوز یک تصمیم خواننده اضافه نکرده اید.\\nحداکثر 2 روش مختلف می توانید اضافه کنید.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'AudioPlayer ایجاد نشد: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'اشتراک از طریق Google Play مدیریت می شود. به طور خودکار تمدید می شود مگر اینکه حداقل 24 ساعت قبل از تاریخ انقضا لغو شود.';

  @override
  String get buyu => 'سحر و جادو';

  @override
  String get yuksekOnemliBildirimler => 'اطلاعیه های بسیار مهم';

  @override
  String get isimsiz => 'بدون عنوان';

  @override
  String get belcika => 'بلژیک';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'قیمت با موفقیت به روز شد! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungs لینک یک ایمیل gesendet. به منظور ارسال پیام (و Spam-Ordner) را انتخاب کنید و روی لینک کلیک کنید.';

  @override
  String get degradeRengiSecin => 'رنگ گرادیان را انتخاب کنید';

  @override
  String get yazardanOzel => '📖 ویژه نویسنده';

  @override
  String get ozelLinkUrlHttps => 'آدرس لینک سفارشی (https://...)';

  @override
  String get etiketler => 'برچسب ها';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ سیستم تعمیر شده: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'من فورا اقدام خواهم کرد';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'خطای جستجوی داستان: $e';
  }

  @override
  String get bildirim => 'اطلاع رسانی';

  @override
  String get hayattaEnOnemliDegerin => 'مهمترین ارزش شما در زندگی چیست؟';

  @override
  String get buBolumSadeceYazarin =>
      'این بخش فقط مختص مشترکین نویسنده است. برای خواندن آن باید با نویسنده مشترک شوید.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] به نظر پاسخ داد: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'نماد در صفحه خواندن برای ارسال نوک سکه به نویسنده. آن\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'ایمیل هنوز تایید نشده است. لطفا روی لینک موجود در صندوق ورودی خود کلیک کنید.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'کاربرانی را که مسدود کرده اید فهرست و مدیریت کنید.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'نمی توانستم چشم از او بردارم. فقط ما دو نفر زیر باران بودیم و انگار زمان متوقف شده بود.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio ابزاری حرفه ای است که به شما امکان می دهد داستان خود را با صدا ضبط کنید. می توانید صدا را ضبط کنید، آن را مکث کنید، نشانگر اضافه کنید، سرعت را تنظیم کنید و ضبط خود را ویرایش کنید. صداهای ضبط شده را می توان به عنوان روایت صوتی به بخش هایی از داستان شما اضافه کرد.';

  @override
  String get sifirlamaMailiGonderilemedi => 'ایمیل بازنشانی ارسال نشد:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'خطا: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'انجام شد!';

  @override
  String get instagramKullaniciAdi => 'نام کاربری اینستاگرام';

  @override
  String get reenviarEmailDeVerificaco => 'ایمیل Reenviar نیز تایید می کند';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'پیام دریافت شده در پس زمینه: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'خطای ایجاد گپ: هیچ اطلاعات کاربری یافت نشد';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- تاریخ تولد=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'فقط افزونه صوتی پیدا نشد: $e';
  }

  @override
  String get profildekiKanalAdi => 'نام کانال در پروفایل';

  @override
  String get yonet => 'مدیریت کنید';

  @override
  String get yazarAdiVeyaKullanici => 'نام نویسنده یا نام کاربری را وارد کنید';

  @override
  String get hikayeAyarlariMetaVerileri => 'تنظیمات داستان و فراداده';

  @override
  String get toplulukGundemi => 'دستور کار جامعه';

  @override
  String get userProfileSynced1 => '✅ نمایه کاربر همگام سازی شد';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'خطای جستجوی آرگومان: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'اگر داستان شما کامل است، این گزینه را روشن کنید.';

  @override
  String countKullanici(int count, String pct) {
    return 'کاربران $count (%$count)';
  }

  @override
  String get caylak => 'تازه کار';

  @override
  String get baslangicSecildiIlerletip => 'شروع انتخاب شده است. پیشبرد';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'پس از تایید، مبلغ مشخص شده از کیف پول شما کسر خواهد شد. پشتیبانی شما مستقیماً به نویسنده می رسد!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'سرویس موسیقی در دسترس نیست - رد شد.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'فایل ورودی پیدا نشد: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'شما در حال حاضر یک کانال دارید. شما فقط می توانید یک کانال ایجاد کنید.';

  @override
  String get enAktifKullanicilarOkuma => '⏱️ فعال ترین کاربران و زمان مطالعه';

  @override
  String get toplamBolum => 'TOTAL SECTION';

  @override
  String get emailAdresineBirDogrulama =>
      'ما یک پیوند تأیید به ایمیل ارسال کرده ایم. لطفا صندوق ورودی (و هرزنامه) خود را بررسی کنید و روی پیوند کلیک کنید.';

  @override
  String get isiHaritasi => 'نقشه حرارتی';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'در داستان های تعاملی، خوانندگان با انتخاب هایی که انجام می دهند، مسیر داستان را تعیین می کنند.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'نویسندگان می توانند بخشی از درآمد سکه را از بخش های قفل شده خود به پول واقعی تبدیل کنند. می توانید درآمد ناخالص، کسر مالیات و درآمد خالص خود را در صفحه کیف پول خود مشاهده کنید. وقتی به حداقل مقدار رسیدید می توانید درخواست برداشت ایجاد کنید.';

  @override
  String get favoriRepligimOldu => 'این خط مورد علاقه من شد';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'متن اعلامیه ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice سکه';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'هزاران داستان اصلی را بخوانید، دنیای خود را بنویسید و با جامعه بزرگی از خوانندگان تعامل داشته باشید.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inminutesmin ago';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'خطای نمایه کاربر: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'اولین واکنش شما در مواجهه با خطر چیست؟';

  @override
  String get maincharacters => 'شخصیت های اصلی';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ توزیع شهر و کشور';

  @override
  String get deniseFrancais => 'دنیز (فرانسه)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'به تمام ابزارهای مدیریتی از جمله آمار، فروش، درخواست‌های برداشت، تأییدیه‌های نویسنده، ویترین فروشگاه و تنظیمات سیستم دسترسی داشته باشید.';

  @override
  String get kelimelerDiplomasiEnIyi => 'کلمات - دیپلماسی بهترین سلاح است';

  @override
  String get barisGetirenBirLider =>
      'به عنوان رهبری که صلح را به ارمغان می آورد';

  @override
  String get abonelikBasvurulari => 'برنامه های اشتراک';

  @override
  String get icerikBos => 'مطالب خالی...';

  @override
  String get silver => 'نقره ای';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'user_profile_$userId';
  }

  @override
  String get finansalGelirPipeline => 'خط لوله درآمد مالی';

  @override
  String get emojiEkleHizliDokun => 'افزودن ایموجی (ضربه سریع):';

  @override
  String get ortalamaBegeniHikaye => 'میانگین لایک ها / داستان ها';

  @override
  String get murdum => '🌙 آلو';

  @override
  String get epostamiDogruladim => 'من ایمیل خود را تأیید کردم';

  @override
  String get buEserUcretsizdirGelir =>
      'این کار رایگان است. برای مشاهده آمار درآمد، باید محصول را از پنل تنظیمات حق بیمه/پرداخت کنید.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'قفل تمام فصل ها برای سکه های $price باز شود؟ (20% تخفیف!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'شمارنده کاربر در CompleteProfileScreen واکشی نشد: $e';
  }

  @override
  String get inceleniyor => 'تحت بررسی';

  @override
  String get premiumUyeliginizAktif => 'عضویت ممتاز شما فعال است!';

  @override
  String get enPopuler => 'محبوب ترین';

  @override
  String get ispremium => 'isPremium است';

  @override
  String get bizeUlasin => 'تماس با ما';

  @override
  String get sesiTakipEt => 'صدا را دنبال کنید';

  @override
  String get startingCharacterSession => '🤖 شروع جلسه شخصیت...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'خطای بارگیری نمایه: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'می‌توانید از طریق پیام‌رسانی درون‌برنامه با سایر کاربران چت کنید. همچنین می توانید با پیوستن به کانال های انجمن در چت های گروهی شرکت کنید. کانال ها حول موضوعات خاص سازماندهی شده اند.';

  @override
  String get yeniKesifler => '✨ اکتشافات جدید';

  @override
  String get okumaAlaniGenisligi => 'پهنای ناحیه خواندن';

  @override
  String kesfetHatasiE(Object e) {
    return 'خطای کشف: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'تابلوی امتیازات نویسندگان را بر اساس معیارهای مختلف رتبه‌بندی می‌کند:\\n\\n• تعداد کلمات\\n• تعداد آثار\\n• تعداد خوانده‌ها\\n• تعداد فصل‌ها\\n• امتیاز مرور\\n• تعداد نظرات\\n• تعداد دنبال‌کنندگان\\n\\nمی‌توانید با انتخاب معیارهای مختلف فیلتر کنید. 3 کاربر برتر به طور ویژه روی تریبون قرار می گیرند.';

  @override
  String get bolumBasinaUcret => 'قیمت هر قسمت';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.در چند روز پیش';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) با Codex Coin یک حامی شوید';
  }

  @override
  String get codexTarziYorumlar => 'نظرات به سبک Codex';

  @override
  String get uyariDallananHikayelerYazmak =>
      'هشدار: نوشتن داستان های منشعب به تمرکز و برنامه ریزی جدی نیاز دارد. این یک گونه بسیار دشوار است. فقط برای نویسندگان با تجربه توصیه می شود.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'می‌توانید با کلیک کردن روی نماد بلندگو در نوار ابزار در صفحه خواندن، حالت Reading Aloud را روشن کنید. برنامه بخش را با صدای بلند برای شما می خواند. می توانید سرعت و حجم خواندن را تنظیم کنید. پیشرفت شما به طور خودکار ذخیره می شود.';

  @override
  String get kategoriOlustur => 'ایجاد دسته';

  @override
  String get premiumexpirydate => 'premium ExpiryDate';

  @override
  String get premiumSubscriptionProductNot => 'محصول اشتراک ممتاز یافت نشد';

  @override
  String get buOzellikSuAn =>
      'این ویژگی در حال حاضر توسط مدیر غیرفعال شده است.';

  @override
  String get premiumBenefits => 'مزایای حق بیمه';

  @override
  String get katiliSimdiAnladim => 'الان قاتل رو درک کردم';

  @override
  String get gemiSeniFarkEtti =>
      'کشتی متوجه شما شد! شما به سلامت به خانواده و خانه خود پیوستید.';

  @override
  String get onceki => 'قبلی';

  @override
  String get satirAraligi => 'فاصله خطوط';

  @override
  String get str0Bolum => '] ?? 0 بخش';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'با کلیک بر روی دکمه می توانید نام کاربری، بیوگرافی، نمایه و عکس روی جلد خود را به روز کنید.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'خطای راه اندازی: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'خریدها قابل بازیابی نیستند: $e';
  }

  @override
  String get guncellendi => 'به روز شد';

  @override
  String get ozetBlurb => 'خلاصه / BLURB';

  @override
  String get henuzAktifVeyaKayitli =>
      'هنوز هیچ اطلاعیه فعال یا ثبت شده ای وجود ندارد';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI به شما این امکان را می دهد که با شخصیت های داستان چت مبتنی بر هوش مصنوعی داشته باشید. مدل هوش مصنوعی مستقیماً روی دستگاه شما (Codex AI 2B) کار می کند، به اینترنت نیاز ندارد و داده های شما از دستگاه شما خارج نمی شود. می توانید از صفحه جزئیات داستان به چت شخصیت دسترسی داشته باشید.';

  @override
  String get gencKizEdebiyati => 'ادبیات دختران جوان';

  @override
  String get coinbalance => 'موجودی سکه';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'بخش صوتی: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'مشاهده همه >';

  @override
  String get bilgiler => 'اطلاعات';

  @override
  String get aksam => 'عصر';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'آدرس ایمیل خود را برای دریافت لینک بازنشانی رمز عبور وارد کنید.';

  @override
  String bolumlerChapterslength(int count) {
    return 'فصل‌ها ($count. طول)';
  }

  @override
  String get bilinmiyor => 'ناشناخته';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'خوانندگان، تعاملات و نمودار رشد داستان خود را بررسی کنید.';

  @override
  String get kaydirarakHikayeKesfet => 'داستان‌ها را با کشیدن انگشت کشف کنید';

  @override
  String get dil => 'زبان *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'خطای تنظیم صدا: $e';
  }

  @override
  String get estetikOkumaTemalari => 'مضامین خواندن زیباشناختی';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] در مورد پست خود نظر داد: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun => 'دنیای دیجیتال ادبیات و تخیل';

  @override
  String get vitrinIcerik => 'ویترین و محتوا';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'قسمت صوتی: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'منوی مدیریت';

  @override
  String get ozelKoleksiyonlar => 'مجموعه های ویژه';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'یک تگ تایپ کرده و Enter کنید';

  @override
  String badgeResetHatasiE(Object e) {
    return 'خطای بازنشانی نشان: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - فصل جدید!';
  }

  @override
  String get characterThoughts => 'افکار شخصیت';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. فصل';
  }

  @override
  String hataOlustu(String error) {
    return 'خطایی روی داد: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName بحث - کدکس';
  }

  @override
  String get fiyatUsd => 'قیمت (\$ USD)';

  @override
  String get gunBatimi => 'غروب آفتاب';

  @override
  String get netKazanc => 'درآمد خالص';

  @override
  String get onceAnalizEderim => 'اول تحلیل می کنم';

  @override
  String get kapiCalma => 'در کوبیدن';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'وقتی همه درها بسته شد، ستاره ها از پنجره ها شروع به درخشیدن کردند.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'سن 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'موجودی خود را پیگیری کنید و درخواست های پرداخت خود را مدیریت کنید.';

  @override
  String get kapagiDegistir => 'پوشش را تعویض کنید';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'خطای ورود اپل: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'خطا در ذخیره نمایه کامل: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Returning AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'مزایای ویژه برای مشترکین:';

  @override
  String get cinsiyetDagilimi => 'توزیع جنسیتی';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 نشان رئیس ویژه که در نظرات و نمایه می درخشد';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'خطای دفع بازیکن: $e';
  }

  @override
  String get youCanCreateReading =>
      'می توانید لیست های خواندن را از نمایه خود یا بخش کاوش ایجاد کنید. مجموعه هایی با موضوع بسازید تا با سایر کاربران به اشتراک بگذارید (به عنوان مثال،';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'خطای بارگیری ویرایشگر: $e';
  }

  @override
  String get yazarStudyosu => 'استودیو نویسنده';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'درباره نحوه پردازش داده های خود بیاموزید.';

  @override
  String get yoneticiPaneliCodex => 'پنل مدیریت - Codex';

  @override
  String get aliciBulunamadi => 'خریدار پیدا نشد';

  @override
  String get buHikayeyiVeDiger =>
      'برای خواندن این داستان و فصل های دیگر، لطفا وارد حساب کاربری Codex خود شوید.';

  @override
  String get hikayeSayfasindaki => '👑 در صفحه استوری';

  @override
  String get epostaniziDogrulayin => 'ایمیل خود را تأیید کنید';

  @override
  String get yanitAlinamadi => 'هیچ پاسخی دریافت نشد.';

  @override
  String paylasimHatasiE(Object e) {
    return 'خطای اشتراک‌گذاری: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'مدیریت تنظیمات اشتراک';

  @override
  String bolumI1(Object i) {
    return 'بخش $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'موتور چت روشن نشد. لطفاً با بستن و باز کردن برنامه دوباره امتحان کنید.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 اشکال زدایی ProfileCheckWrapper: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium مزایای زیر را با اشتراک ماهانه ارائه می‌کند:\\n\\n• تجربه بدون آگهی\\n• 45 سکه Codex در هر ماه\\n• نشان ویژه ویژه در نمایه و نظرات شما\\n\\nاشتراک از طریق Google Play مدیریت می‌شود.';

  @override
  String get emailDeVerificacoReenviado =>
      'تایید مجدد ایمیل. Verifique sua caixa de entrada.';

  @override
  String get francais => 'فرانسوی';

  @override
  String get yetersizCodexCoinBakiyesi => 'موجودی Codex Coin کافی نیست.';

  @override
  String get bolumdekiDigerOkurlar => 'سایر خوانندگان در بخش';

  @override
  String get kategorisiz => 'دسته بندی نشده';

  @override
  String get yasGruplari => 'گروه های سنی';

  @override
  String get monthlySubscriptionFeeCodex => 'هزینه اشتراک ماهانه (Codex Coin):';

  @override
  String get isaret => 'علامت بزنید';

  @override
  String get parazitFiltresi => 'فیلتر نویز';

  @override
  String paragrafIndex1(int index) {
    return 'پاراگراف #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **اسپم/هرزنامه/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🢔 جریان متعادل';

  @override
  String get okumaEkranindaBirMetin =>
      'در صفحه خواندن، با فشار طولانی یک متن را انتخاب کنید، سپس';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'می توانید با کلیک بر روی دکمه دانلود در صفحه جزئیات داستان، داستان را در دستگاه خود ذخیره کنید. داستان های دانلود شده را می توان بدون اتصال به اینترنت خواند. می‌توانید به تمام داستان‌هایی که دانلود کرده‌اید از برگه کتابخانه > دانلودها دسترسی داشته باشید.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'خطای جریان را دنبال کنید: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'من موقعیت را تجزیه و تحلیل می کنم و سعی می کنم دلیل آن را بفهمم';

  @override
  String get ilkYorumuSenYaz => 'اولین نفری باشید که نظر می دهد! ✨';

  @override
  String get erisimi => 'دسترسی داشته باشید';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'خطای بررسی وضعیت احراز هویت: $e';
  }

  @override
  String get eBasin => 'را فشار دهید.';

  @override
  String get kaydetVeUygula => 'ذخیره و اعمال کنید';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount نظر دهید';
  }

  @override
  String get biyografiHakkimda => 'بیوگرافی / درباره من';

  @override
  String get kararlilikVeGuc => 'عزم و قدرت';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'از داستان در مراحل اولیه حمایت کنید و امتیازات ویژه ای دریافت کنید!';

  @override
  String get characteranalysis => 'تجزیه و تحلیل شخصیت';

  @override
  String get edebiEstetikYaziTipleri => 'قلم های ادبی و زیبایی شناختی';

  @override
  String paragraphsidxviews(Object idx) {
    return 'پاراگراف.$idx.نمایش';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) دقیقه / کاربر';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 اسپانیایی (اسپانیول)';

  @override
  String get pasif => 'منفعل';

  @override
  String get studyodanCik => 'استودیو را ترک کنید؟';

  @override
  String get hedefKitleyiSecin => 'مخاطب هدف را انتخاب کنید';

  @override
  String get yuzlesirimDogrudanKonusurum => 'مقابله می کنم، مستقیم صحبت می کنم';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.نتیجه طول)';
  }

  @override
  String get takipEdiliyor => 'در حال پیگیری';

  @override
  String get premiumAvantajlari => 'مزایای حق بیمه';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'می توانید بلافاصله با لمس مکان هایی که علامت گذاری کردیم شروع به نوشتن کنید!';

  @override
  String get isminiSuAnGeri => 'شما می توانید نام خود را همین الان برگردانید.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(دوست دارد) لایک';
  }

  @override
  String get henuzYeniBirAktivite => 'هنوز هیچ فعالیت جدیدی وجود ندارد.';

  @override
  String get str3544Yas => '35-44 سال';

  @override
  String get francais1 => '🇫🇷فرانسه';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'انتشار فصل های خود به طور منظم و پاسخ به نظرات خوانندگان، نرخ کشف داستان شما را 60٪ افزایش می دهد.';

  @override
  String get gecersizDugum => 'گره نامعتبر است!';

  @override
  String get okuyucuSayfasi => 'صفحه خواننده';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ خطای Cache clearAll: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'تغییر نام دسته';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'ارسال مجدد ایمیل تایید';

  @override
  String get authorispremium => 'authorIsPremium';

  @override
  String get llBeDirectedTo => 'به فروشگاه سکه هدایت می شود.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'پنل مدیریت فقط برای مدیران سیستم در دسترس است. شما اجازه دسترسی به این صفحه را ندارید.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'خطا در واکشی پست های کاربر: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 سال پیش';
  }

  @override
  String get paragraphindex => 'پاراگرافشاخص';

  @override
  String get yeniPaketEkle => 'افزودن بسته جدید';

  @override
  String get coin => 'سکه';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'چشمگیرترین نقل قول ها و تریلرهای صوتی داستان ها را در قالب حلقه تماشا و گوش دهید.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName یک داستان جدید منتشر کرد: $authorName';
  }

  @override
  String get buycoins => 'خرید سکه';

  @override
  String get henriFrancais => 'هانری (فرانسه)';

  @override
  String get sistemYonetimDenetlemeIstasyonu => 'ایستگاه مدیریت و کنترل سیستم';

  @override
  String get hikayeBulunamadi => 'داستانی پیدا نشد';

  @override
  String get italyancaIt => 'ایتالیایی (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'نکته درآمد: نرخ تبدیل شما $conversionRate.toStringAsFixed(1)٪ است! تنظیم قیمت فصل از 5 به 8 سکه را در نظر بگیرید تا درآمد خالص را نزدیک به 60٪ افزایش دهید.';
  }

  @override
  String get karakterAdiYazipEnter => 'نام کاراکتر را تایپ کرده و Enter کنید';

  @override
  String get arapca => '🇸🇦 عربی (العربیة)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'آیا می خواهید تمام فصل ها را با سکه های $price باز کنید؟ (20% تخفیف!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Writing Studio - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'رمز عبور ایجاد نشد: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice سکه / فصل';
  }

  @override
  String get bildirimlerCodex => 'اطلاعیه ها - Codex';

  @override
  String get okumaModuTercihi => 'ترجیح حالت خواندن';

  @override
  String get ilkBolumeTiklaVe =>
      'روی فصل اول کلیک کنید و شروع به گفتن داستان خود کنید.';

  @override
  String get istatistik => 'آمار';

  @override
  String get suresiDoldu => 'منقضی شده';

  @override
  String get epostaGonder => 'ارسال ایمیل';

  @override
  String get newProfileFrameUnlocked => 'قاب نمایه جدید باز شد!';

  @override
  String get coinMagazasiCodex => 'فروشگاه سکه - کدکس';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections. طول به مجموعه اضافه شد';
  }

  @override
  String get sistemDuyurusu => 'اطلاعیه سیستم';

  @override
  String get hikayeOzeti => 'خلاصه داستان';

  @override
  String get spirituel => 'معنوی';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 سکه Codex هر ماه به طور خودکار به حساب شما اضافه می شود.';

  @override
  String get henuzCody => 'کودی هنوز';

  @override
  String get sagUstMenudekiCekmece => 'از منوی کشو در منوی بالا سمت راست';

  @override
  String get oGeceSokakLambalari =>
      'آن شب چراغ های خیابان هرگز خاموش نشد. اما تاریکی تندتر از همیشه بود. نمی دانستم چه چیزی در انتظارم است...';

  @override
  String get ingilizceEnglish => '🇬🇧 انگلیسی';

  @override
  String get goToProfileSettings1 =>
      'برای حذف دائمی حساب خود به نمایه > تنظیمات > مدیریت حساب بروید. تأیید رمز عبور لازم است. این عمل قابل واگرد نیست و همه داستان‌ها، نظرات و داده‌های شما را برای همیشه حذف می‌کند.';

  @override
  String get birDildeYazinTek =>
      'به یک زبان بنویسید و با یک کلیک به طور خودکار به همه زبان ها ترجمه می شود.';

  @override
  String get yourPremiumMembershipIs => 'عضویت ممتاز شما فعال است!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIC] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'خطای انتخاب تصویر نمایه: $e';
  }

  @override
  String get editorunSeckileri => 'انتخاب های سردبیر';

  @override
  String get begeniOrani => 'مانند Rate';

  @override
  String get someChaptersInOriginal =>
      'ممکن است برخی از فصل‌های داستان‌های سری اصلی قفل شده باشند. با خرج کردن سکه می توانید قفل آنها را باز کنید. وقتی روی یک فصل قفل شده ضربه می زنید، مقدار سکه مورد نیاز نمایش داده می شود. اگر نداری';

  @override
  String get kaderiniSec => 'سرنوشت خود را انتخاب کنید';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'خطای ذخیره اعلان: $e';
  }

  @override
  String get yazarBulunamadi => 'نویسنده پیدا نشد';

  @override
  String get diplomatikBirSekildeCozum => 'من راه حلی دیپلماتیک پیدا خواهم کرد';

  @override
  String userProfileSyncError(Object e) {
    return '❌ خطای همگام سازی نمایه کاربر: $e';
  }

  @override
  String get hizliEmojiEkle => 'افزودن ایموجی سریع:';

  @override
  String get latestversion => 'آخرین نسخه';

  @override
  String get buKanalUygulamaIci =>
      'این کانال برای هشدارهای درون برنامه ای است.';

  @override
  String get kilicDogrudanVeGuclu => 'شمشیر - مستقیم و قدرتمند';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ خطا در بارگیری نمایه کاربر: $e';
  }

  @override
  String get suresiz => 'به طور نامحدود';

  @override
  String get duyurular => 'اطلاعیه ها';

  @override
  String get bilinmeyenYazar => 'نویسنده ناشناس';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'می توانید لیست های خواندن را از صفحه نمایه خود یا بخش کاوش ایجاد کنید. می‌توانید فهرست‌های موضوعی تهیه کرده و با سایر کاربران به اشتراک بگذارید (مثلاً';

  @override
  String get gizliSehir => 'شهر مخفی';

  @override
  String get toUpdateYourUsername =>
      'برای به روز رسانی نام کاربری، بیو، عکس نمایه و تصویر روی جلد.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount سکه';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'صداهای عجیب و غریب از درختان شما را می ترساند. چه خواهید کرد؟';

  @override
  String get kesfetCodex => 'کشف - Codex';

  @override
  String get cevriliyor => 'در حال ترجمه...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned سکه';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'قیمت ($currencySym)';
  }

  @override
  String get grossCoins => 'سکه های ناخالص';

  @override
  String get linkDeRedefinicoEnviado =>
      'پیوند مجدد تعریف مجدد برای ایمیل. تایید یا هرزنامه';

  @override
  String get sevdikleriyleHuzurluBirYasamla => 'یک زندگی آرام در کنار عزیزان';

  @override
  String get immersifKaydirma => 'Immersive Shift';

  @override
  String get platformPayi30 => 'اشتراک پلت فرم (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n. FirstPearance: $l10n';
  }

  @override
  String get issizSahil => 'ساحل متروک';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 کاغذ';

  @override
  String get ozetHizliAksiyon => 'خلاصه و اقدام سریع';

  @override
  String get profilEkraninizda => 'در صفحه نمایه شما';

  @override
  String get enCokBegeniAlan => 'محبوب ترین نویسندگان';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'پیام انبوه';

  @override
  String get ask => '#عشق';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - مدیریت - Codex';
  }

  @override
  String get silindi => ']!) (حذف شده)';

  @override
  String get etkilesim => 'تعامل';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Discover - Codex';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'شما داستان منتشر شده ای ندارید. کودی نیز به طور مستقل';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'با استفاده از دکمه می توانید هر نویسنده ای را که می خواهید دعوت کنید.';

  @override
  String get platformOzeti => 'خلاصه پلت فرم';

  @override
  String get sessizOkumaOdasiSilent => 'اتاق مطالعه بی صدا (سالن سایلنت)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'سلام، من $characterName هستم. این صدای من است.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'می توانید زبان برنامه را بین ترکی، انگلیسی یا سایر زبان های پشتیبانی شده در قسمت نمایه > تنظیمات > زبان تغییر دهید.';

  @override
  String get kesifAkisi => 'جریان کشف';

  @override
  String get str14GunlukOkumaGrafigi => 'نمودار خواندن 14 روزه';

  @override
  String get marsGunlukleri => 'تواریخ مریخ';

  @override
  String get ruscaRu => 'روسی (RU)';

  @override
  String get str2534Yas => '25-34 سال';

  @override
  String get sikSorulanSorular => 'سوالات متداول';

  @override
  String get sicakKumlarVeUcsuz =>
      'شن‌های گرم و دریای بی‌پایان... شباهتی در افق دیده می‌شود.';

  @override
  String get toplamOkunma => 'کل خوانده شده';

  @override
  String genderprofiledata(Object profileData) {
    return '- جنسیت=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'برای عضویت در نویسنده، لطفاً از طریق برنامه تلفن همراه Codex مشترک شوید.';

  @override
  String get tiktokKullaniciAdi => 'نام کاربری TikTok';

  @override
  String get kapali => 'بسته شد';

  @override
  String get kapakResmiIcin169 =>
      'برای تصویر جلد، توصیه می شود تصویری با وضوح بالا با نسبت 16:9 (صفحه عریض) (مثلا: 1920x1080 پیکسل) انتخاب کنید.';

  @override
  String get emelKadin => 'امل (مونث)';

  @override
  String get esyazar => 'نویسنده مشترک';

  @override
  String get profilepic => 'عکس پروفایل';

  @override
  String failedToUpdateUser(Object e) {
    return 'شمارنده کاربر در CompleteProfileScreen به روز نشد: $e';
  }

  @override
  String get onYourProfileScreen => 'در صفحه نمایه خود، روی ضربه بزنید';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'توصیه پخش جریانی: %$completionRate از خوانندگان کتاب را تا انتها مطالعه کنند. شما می توانید نرخ های cliffhanger (عنصر کنجکاوی) را در فصل های اول تقویت کنید.';
  }

  @override
  String get yeniEklenenler => 'تازه اضافه شده';

  @override
  String get insiraSeuEmailPara =>
      'از طریق ایمیل برای دریافت پیوند مجدد تعریف کنید.';

  @override
  String get authorsCanConvertA =>
      'نویسندگان می توانند سهمی از درآمد سکه را از فصل های قفل شده خود به پول واقعی تبدیل کنند. در صفحه Wallet خود، می توانید درآمد ناخالص، کسر مالیات و درآمد خالص خود را ببینید. پس از رسیدن به حداقل آستانه، می توانید درخواست برداشت را ارسال کنید.';

  @override
  String get enCokYorumAlan => 'نویسندگان با بیشترین نظرات';

  @override
  String get abonelik => 'اشتراک';

  @override
  String get tekrarGonderSecondss => 'ارسال مجدد (ثانیه)';

  @override
  String get appleAppStoreGuvenli => 'پرداخت امن Apple App Store (StoreKit)';

  @override
  String get cince => '🇨🇳 چینی (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'تبریک می گویم! شما فرشته سرمایه گذار رسمی $widget.storyTitle شده اید!';
  }

  @override
  String get okumakIcinGirisYapin => 'برای خواندن وارد شوید';

  @override
  String get yayindanAl => 'بازیابی';

  @override
  String get oglu => 'پسر';

  @override
  String get stratejikOyunlarOynarim => 'من بازی های استراتژیک انجام می دهم';

  @override
  String tokenHatasiE(Object e) {
    return 'خطای رمز: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'برای هر شخصیت صدای متفاوتی انتخاب کنید. در طول خواندن TTS، دیالوگ ها به طور خودکار با صدای جفت خوانده می شوند.';

  @override
  String get kizi => 'دختر';

  @override
  String get hazirDegradeTemalari => 'تم های گرادیان آماده';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.طول پاراگراف';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'خطای عملیات کتابخانه: $e';
  }

  @override
  String get ayarlarCodex => 'تنظیمات - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'با افزایش درآمد خالص خود را 60 درصد افزایش دهید';

  @override
  String get telifSecin => 'کپی رایت را انتخاب کنید';

  @override
  String get anaKategori => 'دسته اصلی';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'مثال: ۱ هفته دسترسی زودهنگام به قسمت‌های جدید، حق نام‌گذاری شخصیت...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'خطای برداشت نرخ ارز: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'خطای پلتفرم (موسیقی): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: زمان اولیه سازی پس از 15 ثانیه تمام شد';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'از گزینه استفاده کنید. کاربرانی که مسدود کرده اید را می توان در تنظیمات > کاربران مسدود شده مدیریت کرد.';

  @override
  String get okunmaOrani => 'خواندن نرخ';

  @override
  String get brutKazanc => 'درآمد ناخالص';

  @override
  String get amerikaBirlesikDevletleri => 'ایالات متحده';

  @override
  String get kullaniciAdinizi2Haftada =>
      'هر 2 هفته یکبار می توانید نام کاربری خود را تغییر دهید. می توانید نام قدیمی خود را در عرض 2 هفته برگردانید.';

  @override
  String get cormorantGaramond => 'باکلان گاراموند';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'خطای سرویس اعلان: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'ایمیل با موفقیت تأیید شد!';

  @override
  String get kufur2 => 'سوگند خوردن 2';

  @override
  String get telifHakki => 'کپی رایت';

  @override
  String get konumSehir => 'مکان / شهر';

  @override
  String get gorselYuklenemedi => 'تصویر بارگیری نشد';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'هنوز هیچ قسمتی منتشر یا ضبط نشده است';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: الزامات بررسی ناموفق بود یا به پایان رسید: $e';
  }

  @override
  String get tartismalarCodex => 'بحث - کدکس';

  @override
  String get yazarlikAraclari => 'ابزار نوشتن';

  @override
  String get kapi => 'درب';

  @override
  String get birArkadasinSeniHayal =>
      'یکی از دوستان شما را ناامید کرد. هر کاری که می کنی؟';

  @override
  String get okurunSecimineGoreVaracagi =>
      'بسته به انتخاب خواننده 2 پایان مختلف بنویسید.';

  @override
  String get coinSales => 'سکه و فروش';

  @override
  String get ucretsizEser => 'کار رایگان';

  @override
  String hataOlustuE1(Object e) {
    return 'خطا رخ داد: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'بعدا دوباره می بینمت! 👋';

  @override
  String get iletisim => 'تماس بگیرید';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'خطای آپلود عکس: $e';
  }

  @override
  String get telifHakkiLisansi => 'مجوز حق چاپ';

  @override
  String get muzikBittiVeDurdu => 'موزیک تمام شد و قطع شد.';

  @override
  String get altMenudeki => 'در منوی فرعی';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'zum Zurücksetzen را به ایمیل gesendet پیوند دهید. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'کاربر ناشناس';

  @override
  String get seninleEtkilesimeGecti => 'با شما تعامل کرد';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'تاریخ: $formatDate(داده[';
  }

  @override
  String get str1317Yas => '13-17 سال';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'با کلیک بر روی دکمه می توانید داستان را به کتابخانه خود اضافه کنید. کتابخانه شما از دو بخش تشکیل شده است: فهرست خواندن (داستان هایی که ذخیره کرده اید) و دانلودها (داستان هایی که برای خواندن آفلاین دانلود کرده اید).';

  @override
  String get paraCekmeTalepleri => 'درخواست های برداشت';

  @override
  String get silver1 => 'نقره ای';

  @override
  String get basliksiz => 'بدون عنوان';

  @override
  String get enCokBegenilenler => 'محبوب ترین';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'خطای فروشگاه: $response.error';
  }

  @override
  String get tanitimlar => '🎬 تبلیغات';

  @override
  String get ortakYazarAraEkle => 'جستجو و افزودن نویسندگان مشترک';

  @override
  String get yazarlikStudyosu => 'استودیو نوشتن';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'من سعی خواهم کرد وضعیت را از طریق دیپلماتیک حل کنم.';

  @override
  String get ozelLinkBasligi => 'عنوان پیوند سفارشی';

  @override
  String get okuyucuReaksiyonlariDuygu => 'واکنش‌های خواننده (احساسات)';

  @override
  String profileInitErrorE(Object e) {
    return 'خطای اولیه نمایه: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'فرآیند حمایت مالی تکمیل نشد. ممکن است بودجه کافی وجود نداشته باشد.';

  @override
  String get hikayeyiYayinla => 'داستان را منتشر کنید';

  @override
  String durdurmaHatasiE(Object e) {
    return 'خطای توقف: $e';
  }

  @override
  String get yazarTavsiyesi => 'توصیه نویسنده';

  @override
  String get henuzBirOrtakYazar => 'هنوز هیچ نویسنده مشترکی اضافه نشده است.';

  @override
  String get abonelikAppStoreUzerinden =>
      'اشتراک از طریق اپ استور مدیریت می شود. به طور خودکار تمدید می شود مگر اینکه حداقل 24 ساعت قبل از تاریخ انقضا لغو شود.';

  @override
  String get maraton => 'ماراتن';

  @override
  String get characterdescription => 'توصیف شخصیت';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'آیا شخصیت باید وارد قلعه قدیمی شود یا به جنگل فرار کند؟';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'مکالمه را با ارسال اولین پیام شروع کنید!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'داستان های معمایی و هیجان انگیز همهجانبه قبل از خواب';

  @override
  String get yayinlananHikayeler => 'داستان های منتشر شده';

  @override
  String get newprofileimage => 'newProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'مرحله $currentStep + 1/3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'از گزینه استفاده کنید. نقل قول شما به عنوان تصویری شیک با جلد داستان ایجاد می شود و می توانید آن را در رسانه های اجتماعی به اشتراک بگذارید.';

  @override
  String get cokDilliDuyuruSistemi => 'سیستم اعلام چند زبانه';

  @override
  String get okumaDeneyiminiziBirUst => 'تجربه خواندن خود را به سطح بعدی ببرید';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories داستان • $stories(دنبال کنندگان) دنبال کنندگان';
  }

  @override
  String get hizliAtlanan => '⚡ پرش سریع';

  @override
  String get profilCodex => 'مشخصات - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'تم‌های خواندن زیبایی‌شناسانه و حالت‌های پاستلی';

  @override
  String usernameprofiledata(Object profileData) {
    return '- نام کاربری=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'تنظیمات قیمت کار';

  @override
  String get askinBinbirTonu => 'هزار سایه عشق';

  @override
  String get fransizcaFr => 'فرانسوی (FR)';

  @override
  String get kaldir => 'حذف کنید';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] ویترین: $lang / 5';
  }

  @override
  String get premiumprovider => 'premium Provider';

  @override
  String get secenekA => 'گزینه A';

  @override
  String get incele => 'مرور کنید';

  @override
  String get enviamosUmLinkDe =>
      'برای ارسال ایمیل، پیوند مورد نظر را ارسال کنید. بررسی sua caixa de entrada (و ماکارونی هرزنامه) و کلیک بدون پیوند.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'بحث‌ها منطقه‌ای است که اعضای انجمن می‌توانند درباره داستان‌ها یا موضوعات کلی پست کنند. می توانید پست ایجاد کنید، نظر بدهید، لایک کنید و به پست های دیگران بپیوندید.';

  @override
  String get haftaninEnIyileri => 'بهترین های هفته';

  @override
  String get acikTema => 'تم را باز کنید';

  @override
  String get turkiye => 'ترکیه';

  @override
  String get sesli => 'با صدای بلند';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'فکر می کردی گرفتار شده ای، اما خودت را در یک شهر زیرزمینی پیشرفته یافتی...';

  @override
  String get ispremiumonly => 'isPremiumOnly';

  @override
  String get enAktifAksam => 'فعال ترین: عصر';

  @override
  String get gezinmekIcinYonTuslari => 'کلیدهای پیکان / فاصله برای پیمایش';

  @override
  String get narrationBasariylaYuklendi => 'روایت با موفقیت آپلود شد!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'خطای انتخاب تصویر: $e';
  }

  @override
  String get topluSistemMesaji1 => 'پیام سیستم انبوه';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'پاراگراف ها.$lastActiveParagraph.افتاده ها';
  }

  @override
  String get zamanyolculugu => 'سفر در زمان';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'خطای گوش دادن پیکربندی: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'نشانگر اضافه شد: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> داربست بارگیری برگشتی';

  @override
  String get kullaniciDilDagilimi => '🌐 توزیع زبان کاربر';

  @override
  String get hikayeninBirSonrakiBolumunde => 'بعد در داستان چه اتفاقی می افتد؟';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'می توانید به سیستم اشتراک نویسنده بپیوندید و درخواست خود را برای دریافت پشتیبانی از خوانندگان خود ارسال کنید. درخواست شما توسط مدیران بررسی خواهد شد.';

  @override
  String get bagimsizCody => 'کودی مستقل';

  @override
  String konumHatasiE(Object e) {
    return 'خطای مکان: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'هنوز قسمتی برای نقشه حرارتی منتشر نشده است.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'لینک بازنشانی رمز عبور به ایمیل ارسال شده است. صندوق ورودی و پوشه اسپم خود را بررسی کنید.';

  @override
  String get yazmayaDevamEtmekIcin => 'برای ادامه نوشتن کلیک کنید';

  @override
  String get yorumunuBegendi => 'نظر شما را پسندید';

  @override
  String get studyoAraclari => 'ابزارهای استودیو';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'تاریکی در راه است، شما باید آماده باشید.';

  @override
  String get turkce => '🇹🇷 ترکی';

  @override
  String get yeniKoleksiyonOlustur => 'ایجاد مجموعه جدید';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'تبریک می گویم! گنج گمشده را در اعماق جنگل پیدا کردی و ثروتمند شدی.';

  @override
  String get yazarAbonesi => 'AUTHOR مشترک';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'به صفحه پروفایل کاربری که می خواهید بلاک کنید و از منو بروید';

  @override
  String get ozelLinkUrl => 'URL پیوند سفارشی';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'خطای بررسی کتابخانه: $e';
  }

  @override
  String get str1Bolum1 => 'قسمت 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Firebase راه اندازی نشد - رد شدن از Auth';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] پست شما را نقل کرد: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'میانجی - باشد که همه خوشحال باشند';

  @override
  String get turkceAhmetemel => 'ترکی (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'شرایط استفاده از Codex و دستورالعمل های انجمن.';

  @override
  String get coinGelir => 'سکه و درآمد';

  @override
  String get devamEtmekIcinRecord => 'ضبط\\برای ادامه.';

  @override
  String get hazirlaniyor => 'آماده شدن...';

  @override
  String get moderasyonBasvuru => 'اعتدال و کاربرد';

  @override
  String get codexAiLetsYou =>
      'Codex AI به شما امکان می دهد با استفاده از هوش مصنوعی با شخصیت های داستان چت کنید. مدل هوش مصنوعی (Codex AI 2B) به طور کامل بر روی دستگاه شما اجرا می شود، نیازی به اینترنت ندارد و اطلاعات شما هرگز از گوشی شما خارج نمی شود. از صفحه جزئیات داستان به چت شخصیت دسترسی پیدا کنید.';

  @override
  String get iniKesfet => 'کشف کنید';

  @override
  String get platformIstatistikleri => 'آمار پلتفرم';

  @override
  String get charactername => 'نام شخصیت';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'اکانت خود را برای همیشه حذف کنید این عمل قابل لغو نیست.';

  @override
  String get sadeceAbonelerIcin => 'فقط برای مشترکین';

  @override
  String get buyuBilgiGuctur => 'جادو - دانش قدرت است';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'ممکن است برخی از فصل‌های داستان‌های سری اصلی قفل شده باشند. شما می توانید این بخش ها را با خرج کردن سکه باز کنید. وقتی روی قسمت قفل شده کلیک می کنید، مقدار مورد نیاز سکه نشان داده می شود. اگر بودجه کافی ندارید، به فروشگاه کوین مراجعه کنید\\';

  @override
  String get ilgiAlanlariTurler => 'علایق و ژانرها';

  @override
  String get ozelAbonelikSistemiIle =>
      'با سیستم اشتراک ویژه شروع به کسب درآمد کنید.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle - ایجاد شده با Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'مجموع $sortedEntries.length زبان های مختلف';
  }

  @override
  String get firstappearance => 'اولین ظاهر';

  @override
  String get kalabaliklaraIlhamVerdigini => 'الهام بخشیدن به جمعیت';

  @override
  String get toplamOkunma1 => 'کل خوانده شده';

  @override
  String get secenekEklenmemisYolKesik => 'هیچ گزینه ای اضافه نشده (بن بست)';

  @override
  String get oGeceSokakLambalari1 =>
      'آن شب چراغ های خیابان هرگز خاموش نشد. اما تاریکی تندتر از همیشه بود.';

  @override
  String get ask1 => 'عشق';

  @override
  String get hikayenizeCarpiciBirIsim => 'به داستان خود یک نام قابل توجه بدهید';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'پیام ویژه برای $userName';
  }

  @override
  String get henuzBirBolumYok => 'هنوز هیچ فصلی وجود ندارد';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.عربی';
  }

  @override
  String get mesajlarCodex => 'پیام ها - Codex';

  @override
  String get kullaniciAdiHandle => 'نام کاربری (@handle)';

  @override
  String get appStoreUzerinden => 'از طریق اپ استور';

  @override
  String get anaKarakterler => 'شخصیت های اصلی';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost Coin';
  }

  @override
  String get baslik => 'عنوان *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'نویسنده فصل بعدی را با توجه به گزینه ای که بیشترین رای را دارد می نویسد! ($poll.totalVotes رای داده شده)';
  }

  @override
  String get efektlerUygulaniyor => 'جلوه ها اعمال می شود ...';

  @override
  String get muzikManuelOlarakDurduruldu => 'موسیقی به صورت دستی متوقف شد.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'شرح کوتاهی بنویسید که خوانندگان را جذب کند. این متن ویترین داستان شماست...';

  @override
  String get hikayeTaslagaAlindi => 'داستان پیش نویس شد';

  @override
  String hataEmessage(Object e) {
    return 'خطا: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(موتور روشن نشد)';

  @override
  String get icgudumeGuvenirim => 'من به غریزه ام اعتماد دارم';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'قفل را با سکه $coinCost باز کنید';
  }

  @override
  String get kahramaninZihninden => 'از ذهن قهرمان';

  @override
  String get enCokOkunanlar => 'بیشترین خوانده شده';

  @override
  String get birKullanici => 'یک کاربر';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'بله! به عنوان یک نویسنده، می توانید یادداشت های صوتی را به فصل های خود اضافه کنید. خوانندگان می توانند هنگام خواندن فصل به نت صدای نویسنده گوش دهند. این ویژگی پیوند خواننده و نویسنده را تقویت می کند.';

  @override
  String get fransizcaFrancais => '🇫🇷 فرانسوی (فرانسه)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'خطای بارگذاری پیکربندی: $e';
  }

  @override
  String get populerYazarlar => 'نویسندگان محبوب';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'داستان های جدید بنویسید، فصل ها را هدایت کنید و خوانندگان خود را افزایش دهید.';

  @override
  String yorumHatasiE(Object e) {
    return 'خطای نظر: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'عشق های پرشور، برخوردهای فراموش نشدنی و احساسات شدید';

  @override
  String get premiumOnly => 'فقط حق بیمه';

  @override
  String get seniEnIyiTanimlayan => 'کدام ویژگی شما را بهتر تعریف می کند؟';

  @override
  String get uyeliginizAktif => 'عضویت شما فعال است';

  @override
  String get cografiKonum => 'موقعیت جغرافیایی';

  @override
  String get kararNoktasi => 'نقطه تصمیم';

  @override
  String get example1WeekEarly =>
      'مثال: ۱ هفته دسترسی زودهنگام به فصل‌ها، حقوق نام‌گذاری شخصیت‌ها...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'از پانل سمت چپ برای شروع پیام رسانی یا باز کردن مکالمه جدید استفاده کنید.';

  @override
  String get editorunVitrini => 'ویترین سردبیر';

  @override
  String get paylastiginBirSeyiBegendi =>
      'چیزی را که به اشتراک گذاشتید دوست داشت';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'شما نمی توانید با این کاربر تعامل داشته باشید.';

  @override
  String get str0Coin => '] ?? 0 سکه';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return 'کاربران $count (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'برای کمک تماس بگیرید';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'پادشاهی های جادویی، اژدها و سفرهای افسانه ای';

  @override
  String get bolumBitirmeOrani => 'نرخ تکمیل بخش';

  @override
  String get yetersiz => 'ناکافی';

  @override
  String get alintiBegeni => 'نقل قول / لایک';

  @override
  String get sonAktiviteler => 'آخرین فعالیت ها';

  @override
  String get codexOrijinal => 'کدکس اصلی';

  @override
  String get ingiltere => 'انگلستان';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'با دریافت نشان نویسنده تایید شده اعتبار خود را افزایش دهید.';

  @override
  String get gunlukOkuma => 'خواندن روزانه';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'برای جذب کاربران به برنامه، اعلان های جذاب را با ایموجی ارسال کنید.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'یک نظرسنجی در انتهای بخش اضافه کنید تا خوانندگان بتوانند در آن رأی دهند.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'خطای استخراج متن: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'خطای خروجی: $e';
  }

  @override
  String get yasDagilimi => '🎂 توزیع سنی';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'نکته درآمد: نرخ تبدیل شما در $conversionRate.toStringAsFixed(1)٪ است! هزینه سکه در هر قسمت: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'بررسی وضعیت حق بیمه ناموفق بود: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 توزیع جنسیتی';

  @override
  String get birKullanici1 => 'یک کاربر';

  @override
  String get henuzBirMesajlasmaGecmisi => 'هنوز سابقه پیام رسانی وجود ندارد.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'خطای شنونده FCM: $e';
  }

  @override
  String get normalBolumUcreti => 'هزینه بخش عادی';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'شرح داستان هنوز اضافه نشده است.';

  @override
  String get sesNetlestirme => 'شفاف سازی صدا';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'خطای انتخاب تصویر جلد: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length افزودن به مجموعه';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name ارسال شد!';
  }

  @override
  String get seviyeAtladin => 'شما به سطح بالا رفتید! 🎉';

  @override
  String get birGruptaHangiRolu => 'در یک گروه چه نقشی ایفا می کنید؟';

  @override
  String get finansMagaza => 'مالی و فروشگاه';

  @override
  String get sagUstMenudekiCekmece1 =>
      'می توانید با استفاده از سوئیچ تغییر موضوع از منوی کشو در منوی بالا سمت راست، بین حالت شب و حالت روز جابجا شوید.';

  @override
  String get enCokTakipciliYazarlar => 'بیشترین نویسندگان دنبال شده';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(context)!.بند $AppLocalizations! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'او بخشش را هدیه داد!';

  @override
  String get firtinaHerSeyiYok =>
      'طوفان همه چیز را نابود کرد. شما اکنون حاکم جدید این جزیره هستید...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'این داستان تعاملی عالی را در برنامه Codex بخوانید: $storyTitle';
  }

  @override
  String get akisKayip => 'جریان و از دست دادن';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'خطای واکشی روند: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis => 'هنوز بیوگرافی اضافه نشده است.';

  @override
  String get coinprice => 'قیمت سکه';

  @override
  String get sonYildizGemisi => 'آخرین کشتی ستاره ای';

  @override
  String get iyiBirBaslikVe =>
      'یک عنوان و خلاصه خوب خواننده شما را 60 درصد بیشتر جذب می کند. کوتاه و جذاب بنویسید.';

  @override
  String get profileimg => 'profileImg';

  @override
  String get ozgurluk => 'آزادی';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'در صورت خروج، ثبت نام شما حذف خواهد شد. مطمئنی؟';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'نشان حق بیمه ویژه در نمایه و نظرات شما ظاهر می شود.';

  @override
  String get isvicre => 'سوئیس';

  @override
  String bolumDocid(Object doc) {
    return 'بخش $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'بیشترین نظر';

  @override
  String get kizilGezegendeYasaminIlk => 'اولین قدم های زندگی در سیاره سرخ.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'خطای ایجاد گپ: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'هنوز تواریخ یا توضیح دقیقی در مورد این منطقه وجود ندارد.';

  @override
  String get yukle => 'آپلود کنید';

  @override
  String get efsaneOlarakHatirlananBir =>
      'با قهرمانی که به عنوان یک افسانه از آن یاد می شود';

  @override
  String get hataOlustu1 => 'خطا رخ داد:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'می توانید با استفاده از قالب آماده ما، از ابتدا شروع کنید یا داستان خود را در چند ثانیه تنظیم کنید.';

  @override
  String get girisYapKayitOl => 'ورود / ثبت نام';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'پیام دریافت شده در پیش زمینه: $message. اطلاع رسانی؟. عنوان';
  }

  @override
  String get odayiYenidenAdlandir => 'تغییر نام اتاق';

  @override
  String get onemliBilgilendirme => '⚠️ اطلاعات مهم';

  @override
  String get isimsizDugum => 'گره بدون عنوان';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 ماه پیش';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'رمز عبور حساب خود را ایمن به روز کنید.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'شما هنوز سابقه خواندن ندارید.\\nشروع به خواندن داستان کنید!';

  @override
  String bolumI11(Object i) {
    return 'بخش $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'نقطه رها شدن پرخطر';

  @override
  String get gizliGucSessizceHallederim =>
      'قدرت پنهان - من آن را بی سر و صدا مدیریت می کنم';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'وقتی چشمان خود را باز کردید، خود را در جزیره ای ناآشنا دیدید. دو راه پیش روی توست...';

  @override
  String hosGeldinUsername(String userName) {
    return 'خوش آمدید، $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'خطای ورود به سیستم Google: $e';
  }

  @override
  String get cikVeSil => 'خروج و حذف کنید';

  @override
  String get codexIkiAnaHikaye =>
      'Codex دو قالب داستان اصلی ارائه می‌کند:\\n\\n• داستان عادی: نوشتن فصل‌ها به سبک سنتی کتاب.\\n• داستان چت: داستان‌گویی در قالب پیام (گفتگوی به سبک واتساپ).\\n\\nمی‌توانید فصل‌ها را در هر دو قالب اضافه، ویرایش و منتشر کنید.';

  @override
  String get codexPremiumMonthlySubscription =>
      'اشتراک ماهانه Codex Premium ارائه می‌کند:\\n\\n• تجربه بدون آگهی\\n• 45 کوین Codex در هر ماه\\n• نشان ممتاز انحصاری در نمایه و نظرات شما\\n\\nاشتراک از طریق Google Play مدیریت می‌شود.';

  @override
  String get twitterXKullaniciAdi => 'نام کاربری Twitter/X';

  @override
  String get bolumSayisi => 'تعداد قسمت ها';

  @override
  String get kitaplikta => 'در کتابخانه';

  @override
  String get okurunYapabilecegi2Farkli =>
      '2 تصمیم متفاوتی که خواننده می تواند بگیرد را فهرست کنید.';

  @override
  String get yazarOnaylariMaviTik => 'تایید نویسنده (تیک آبی)';

  @override
  String get yayinlananHikaye => 'داستان منتشر شده';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'برای نمایش یک اعلامیه ویژه به کاربرانی که برنامه را باز می کنند، روی بالا کلیک کنید.';

  @override
  String get yayinlaniyor => 'در حال انتشار...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price سکه/ماه';
  }

  @override
  String get farkliHesaplaGirisYap => 'ورود/خروج با حساب های مختلف';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'این پیام بدون استثنا برای همه کاربران در پلتفرم ارسال می شود. لطفا با دقت استفاده کنید.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'زمان رو به اتمام است. آیا حقیقت را خواهیم یافت؟';

  @override
  String get yazarStudyosu1 => 'WRITER STUDIO';

  @override
  String get secki => 'انتخاب';

  @override
  String get danismanPlanYaparim => 'مشاور - من برنامه ریزی می کنم';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'وقتی در آخرین لبه کیهان ایستادم، چیزی برای نگاه کردن به آن باقی نمانده بود. فقط یک زمزمه و یک خاطره درخشان.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'خطای آپلود یادداشت صوتی: $e';
  }

  @override
  String get herTurluSoruVe => 'برای هرگونه سوال و پیشنهاد';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'باران ملایم و ریتم لوفی همگام با خوانندگان در اتاقی ساکت';

  @override
  String get profilCodex1 => '- نمایه - کدکس';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'خطای پخش موسیقی: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'برای نوشتن نظر درباره فصل، روی نماد نظر در پایین صفحه خواندن ضربه بزنید. همچنین می توانید یک پاراگراف را برای گذاشتن نظر درونی مستقیماً در آن بخش خاص انتخاب کنید.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'دیروز $DateFormat.Hm().قالب(تاریخ)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 استراحت چشم (فیلتر نور آبی)';

  @override
  String get podcastTarzi => 'سبک پادکست';

  @override
  String get tumHikayeler => 'همه داستان ها';

  @override
  String get baslangic => 'شروع کنید';

  @override
  String get kararAnketiEkle => 'نظرسنجی تصمیم را اضافه کنید';

  @override
  String get buttonInTheBottom =>
      'در منوی پایینی را فشار دهید تا یک داستان جدید ایجاد کنید. عنوان، تصویر جلد، دسته، برچسب‌ها و اطلاعات شخصیت را اضافه کنید. سپس بین را انتخاب کنید';

  @override
  String get dileGoreBildirimGonder => 'ارسال اعلان از طریق زبان';

  @override
  String get anaSayfadaVeyaKesfet =>
      'روی یک داستان در صفحه اصلی یا در بخش کاوش کلیک کنید. در صفحه جزئیات داستان';

  @override
  String get oGeceSokakLambalari2 =>
      'آن شب چراغ های خیابان هرگز خاموش نشد. اما تاریکی تندتر از همیشه بود...';

  @override
  String get interaktif => 'تعاملی';

  @override
  String get codexYazari => 'نویسنده کدکس';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: خطا در خواندن سوایپ ها (بررسی قوانین): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'با عضویت در این نویسنده، به قسمت های انحصاری، محتوای پشت صحنه و امتیازات انجمن نویسنده دسترسی پیدا می کنید.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.در چند ساعت پیش';
  }

  @override
  String get comez => 'تازه کار';

  @override
  String get introduceTuCorreoPara =>
      'معرفی tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'اطلاع رسانی توسط زبان';

  @override
  String get topluAlimdaBolumUcreti => 'هزینه بخش برای خرید عمده';

  @override
  String get fotograf => 'عکس';

  @override
  String get donusumOrani => 'نرخ تبدیل';

  @override
  String get kategoriSecin => 'دسته را انتخاب کنید';

  @override
  String get netGelirYazaraKalan => 'درآمد خالص (باقی مانده به نویسنده)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'در فصل هایی با روایت صوتی، یک پخش کننده صوتی ممتاز باز می شود. ویژگی هایی مانند ردیابی متن به سبک کارائوکه، اکولایزر، نشانه گذاری، کنترل سرعت، تایمر خواب و دانلود را ارائه می دهد.';

  @override
  String get geceOkumalari => 'خواندن های شبانه';

  @override
  String get ahmetYilmaz => 'احمد یلماز';

  @override
  String get anExclusiveBadgeAppears =>
      'یک نشان انحصاری در نمایه و نظرات شما ظاهر می شود.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'این داستان رایگان است. گزینه های قیمت گذاری را در تنظیمات تغییر دهید تا شروع به کسب سکه کنید.';

  @override
  String get kullaniciDuzeltildi => '] کاربر تصحیح شد.';

  @override
  String get buradaHerSeyGorundugunden =>
      'همه چیز در اینجا بسیار متفاوت از چیزی است که به نظر می رسد ...';

  @override
  String get genelBakis => 'نمای کلی';

  @override
  String countKisi(int count) {
    return '$count نفر';
  }

  @override
  String hataE1(Object e) {
    return 'خطا: $e';
  }

  @override
  String get secenekB => 'گزینه B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:said|پرسید|فریاد زد|زمزمه کرد|گفت)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODEX COIN';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins یک ارز مجازی درون برنامه ای است. می‌توانید آنها را با موارد زیر به دست آورید:\\n\\n• ورود روزانه\\n• خواندن داستان‌ها\\n• ترک\\n• نشان‌های کسب درآمد\\n• رتبه‌بندی بالا در تابلوی امتیازات\\n\\nهمچنین می‌توانید از فروشگاه Coin از طریق Google Play سکه خریداری کنید.';

  @override
  String get yonetDuzenle => 'مدیریت و ویرایش';

  @override
  String get sonSoruSeninHikyen =>
      'سوال آخر: داستان شما چگونه باید به پایان برسد؟';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'با فشار دادن دکمه می توانید شروع به خواندن کنید. می توانید اندازه متن، فونت، فاصله بین خطوط و تم خواندن (روشن، تاریک، قهوه ای، کاغذ) را در صفحه خواندن تغییر دهید.';

  @override
  String get tamamlandi1 => 'تکمیل شد';

  @override
  String get takipciler => 'پیروان';

  @override
  String get dugum => 'گره';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'به ما بپیوندید تا داستان خود را بنویسید، با جامعه گفتگو کنید و موارد دیگر.';

  @override
  String get premiumEserinizBulunmuyor => 'شما یک کار ممتاز ندارید';

  @override
  String get huzun => '#غم و اندوه';

  @override
  String get buyukSavaslarVeZaferler => 'نبردها و پیروزی های بزرگ';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> برگشتی CompleteProfileScreen';

  @override
  String get takipEt => 'دنبال کنید';

  @override
  String get noPremiumStoriesYet => 'هنوز داستان ممتازی وجود ندارد';

  @override
  String get turkceTr => 'ترکی (TR)';

  @override
  String get islemler => 'معاملات';

  @override
  String get dengeliOkuma => 'خواندن متعادل';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'سایه های گذشته ما را دنبال می کنند...';

  @override
  String get ortKalmaSuresi => 'میانگین مدت اقامت';

  @override
  String get kufur1 => 'سوگند خوردن 1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'بخش: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'به این نویسنده کمک کنید تا داستان های بهتری تولید کند و با حمایت از او جهان های جدیدی خلق کند! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'داستان خود را به داستان منتشر شده خود پیوند دهید.';

  @override
  String get aktifKullanicilarGorecek => 'فعال (کاربران خواهند دید)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders در این بخش می خواند';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - کشف - کدکس';
  }

  @override
  String get butonunaTiklayin => 'روی دکمه کلیک کنید.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'یه راز بزرگ دارم که باید بهت بگم...🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.reader تعداد افراد در حال حاضر این داستان را با شما می خوانند';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - بحث ها - کدکس';
  }

  @override
  String get channelNameOnProfile => 'نام کانال در پروفایل';

  @override
  String initialMessageHatasiE(Object e) {
    return 'خطای پیام اولیه: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'ساعت خواندن فعال در روز';

  @override
  String get profilimCodex => 'نمایه من - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'با کلیک کردن روی، می‌توانید تمام داستان‌هایی را که خوانده‌اید، آخرین قسمتی که ترک کرده‌اید و زمان مطالعه‌تان را ببینید.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> بازگشت صفحه اصلی!';

  @override
  String get bunuOkuyanlarSunuDa =>
      'افرادی که این را می خوانند این را نیز می خوانند';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'اعلان‌هایی را که هنگام باز کردن برنامه یا وب‌سایت توسط کاربران ظاهر می‌شوند، مدت زمان و نرخ‌های مشاهده/کلیک در اینجا مدیریت کنید.';

  @override
  String get banaGercektenGuveniyorMusun => 'واقعا به من اعتماد داری؟';

  @override
  String get yazaski => 'SummerLove';

  @override
  String get kagit1 => 'کاغذ';

  @override
  String get chaptersWithAudioNarration =>
      'فصل‌هایی با روایت صوتی یک پخش‌کننده صوتی ممتاز را باز می‌کنند که دارای ردیابی متن به سبک کارائوکه، اکولایزر، نشانک‌گذاری، کنترل سرعت، تایمر خواب و گزینه‌های دانلود است.';

  @override
  String get isimsizEser => 'کار بدون عنوان';

  @override
  String get henuzHikayeBulunamadi => 'هنوز داستانی پیدا نشده است';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - کاوش - کدکس';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'صدایی که با بستن چشمان خود می شنوید در واقع فریاد بی صدا گذشته است.';

  @override
  String get kullaniciYok => 'بدون کاربر!';

  @override
  String get str1824Yas => '18-24 سال';

  @override
  String get yorumOrani => 'نرخ نظر';

  @override
  String get isimsizKitap => 'کتاب بدون عنوان';

  @override
  String get muzikJustaudioIleBaslatildi => 'موسیقی با just_audio شروع شد.';

  @override
  String get terkNoktasi => '🔴 نقطه رهاسازی';

  @override
  String get italya => 'ایتالیا';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount سکه';
  }

  @override
  String get sistemYapilandirma => 'سیستم و پیکربندی';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.در دقیقه دقیقه پیش';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'در اوقات فراغت خود چه می کنید؟';

  @override
  String get ara => 'جستجو...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.در ساعت‌ها قبل';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned سکه';
  }

  @override
  String get acilisPopupDuyurulari => 'باز کردن اعلامیه های پاپ آپ';

  @override
  String get zorBirKararVermek =>
      'شما باید یک تصمیم سخت بگیرید. هر کاری که می کنی؟';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] چیزی را که به اشتراک گذاشتید پسندید.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin => 'بگذار در راز قلعه را باز کند';

  @override
  String get sistemMesaji => 'پیام سیستم';

  @override
  String get codex => 'کدکس ✨';

  @override
  String get hedefDil => 'زبان مقصد';

  @override
  String get ozet => 'خلاصه';

  @override
  String get satislar => 'فروش';

  @override
  String get odemeler => 'پرداخت ها';

  @override
  String get magaza => 'فروشگاه';

  @override
  String get belirtmekIstemiyorum => 'ترجیح می دهم نگویم';

  @override
  String get sohbetEt => 'چت کنید';

  @override
  String get begeni => 'مانند';

  @override
  String get yeniYanit => 'پاسخ جدید';

  @override
  String get konumIzniReddedildi => 'مجوز مکان رد شد';

  @override
  String get harikaBirHikayeYaz => 'یک داستان عالی بنویس!';

  @override
  String get paylas => 'به اشتراک بگذارید';

  @override
  String get yolunSonuBelirsiz => 'پایان راه نامعلوم است...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar => 'درآمد، خرید و مسئولیت';

  @override
  String get codexWrapped1 => 'کدکس پیچیده شده';

  @override
  String get memberAddedSuccessfully => 'عضو با موفقیت اضافه شد!';

  @override
  String get addMember => 'اضافه کردن عضو';

  @override
  String get searchByUsername => 'جستجو بر اساس نام کاربری...';

  @override
  String get shareChannel => 'کانال را به اشتراک بگذارید';

  @override
  String get addMembers1 => 'اضافه کردن اعضا';

  @override
  String get editChannel1 => 'ویرایش کانال';

  @override
  String get deleteChannel => 'حذف کانال';

  @override
  String get thisActionCannotBeUndone => 'این عمل قابل بازگشت نیست';

  @override
  String get deleteChannel1 => 'کانال حذف شود؟';

  @override
  String get leaveChannel => 'ترک کانال';

  @override
  String get youWillNoLongerReceiveMessages => 'دیگر پیامی دریافت نخواهید کرد';

  @override
  String get leaveChannel1 => 'کانال را ترک کنید؟';

  @override
  String get inviteOthersToJoin => 'دیگران را برای پیوستن دعوت کنید';

  @override
  String get channelId => 'آیدی کانال';

  @override
  String get channelIdCopiedToClipboard => 'شناسه کانال در کلیپ بورد کپی شد';

  @override
  String get channelOwner => 'صاحب کانال';

  @override
  String get roomManagement => 'مدیریت اتاق';

  @override
  String get changePassword1 => 'رمز عبور را تغییر دهید';

  @override
  String get detayPaneli => 'پنل جزئیات';

  @override
  String get dilLanguage => 'زبان';

  @override
  String get hedefDil1 => 'هدف دیل:';

  @override
  String get sistemiOnar => 'سیستم تعمیر';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'یک جمله یا نقل قول قابل توجه بنویسید تا خوانندگان را جذب کنید.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'می توانید یک زیرنویس کوتاه یا زمینه اضافه کنید.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'یک عکس پس‌زمینه سفارشی آپلود کنید یا شیب‌های رنگی را سفارشی کنید.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'به داستان خود یک نام قابل توجه بدهید';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'حق چاپ این داستان متعلق به من است.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'این داستان حاوی محتوای بزرگسالان است.';

  @override
  String get codexOriginals1 => 'کدکس اورجینال';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'بیشترین داستان های خوانده شده و بحث شده توسط جامعه';

  @override
  String get enCokOkunan10Hikaye => '10 داستان برتر';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'جادو، ماجراجویی، مدرسه و جهان های غوطه ور';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'جواهرات با رتبه بالا و پنهان در انتظار کشف شدن';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'امنیت حساب و تنظیمات کاربر را مدیریت کنید.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'از آثار خود درآمد کسب کنید، وضعیت نویسنده خود را ارتقا دهید و به رویدادها بپیوندید.';

  @override
  String get toplulukEtkinlikler => 'انجمن و رویدادها';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'قوانین پلت فرم، شرایط استفاده و سیاست های حفظ حریم خصوصی.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'به ابزارهای مدیریت سیستم، تعدیل، امور مالی و نمایش دسترسی داشته باشید.';

  @override
  String get kutuphane => 'کتابخانه';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'یک رمان یا داستان تخیلی بسازید';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'این کانال برای هشدارهای درون برنامه ای است.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'اعلان های ایموجی را بر اساس زبان دستگاه ارسال می کند.';

  @override
  String get addPeopleToRoom => 'افراد را به اتاق اضافه کنید';

  @override
  String get searchMembers1 => 'جستجوی اعضا';

  @override
  String get noAccessibleMembersFound => 'هیچ عضو قابل دسترسی یافت نشد.';

  @override
  String get roomName => 'نام اتاق';

  @override
  String get categoryName => 'نام دسته';

  @override
  String get voiceRoomFree => 'اتاق صدا (رایگان)';

  @override
  String get imageUrlOptional => 'URL تصویر (اختیاری)';

  @override
  String get perdePitch => 'زمین';

  @override
  String get syncStats => 'همگام سازی آمار';

  @override
  String get shareToChannel => 'در کانال به اشتراک بگذارید';

  @override
  String commentCountYorum(int count) {
    return '$count نظرات';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories داستان • $stories دنبال کننده';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle - ایجاد شده با Codex';
  }

  @override
  String priceCoinAy(String price) {
    return '$price سکه در ماه';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes دقیقه';
  }

  @override
  String wordCountKelime(int count) {
    return '$count کلمات';
  }

  @override
  String durumStatus(String status) {
    return 'وضعیت: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'اندازه لوگو: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'تاریخ: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'یک تگ تایپ کنید و Enter را فشار دهید';

  @override
  String get karakterAdiYazipEnterBasin =>
      'یک نام کاراکتر را تایپ کرده و Enter را فشار دهید';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'سریال های انحصاری که فقط می توانید در Codex بخوانید';

  @override
  String codexWrappedYear(String year) {
    return 'کدکس پیچیده شده $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 کدکس بسته بندی شده $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'نشانگر $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'من $name هستم! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ سیستم تعمیر شده: $result';
  }

  @override
  String get varsayilan => 'پیش فرض';

  @override
  String get ornBolum4tenDiyalog =>
      'به عنوان مثال، یک دیالوگ فراموش نشدنی از فصل 4 ...';

  @override
  String get profilFotografiSubtitle =>
      'آواتار دایره ای که در استوری ها و نظرات شما ظاهر می شود.';

  @override
  String get kapakFotografiSubtitle =>
      'تصویری گسترده برای نمایش در بالای نمایه شما. توصیه شده: 1500x500 پیکسل';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName فصل \"$senderName\" را به شما هدیه داد!';
  }

  @override
  String get birOkur => 'یک خواننده';

  @override
  String get codysStudyo => 'استودیو CODY\'S';

  @override
  String get yeniCodysTeaserOlustur => 'ایجاد تیزر جدید Cody';

  @override
  String get codysYayinla => 'Cody\'s را منتشر کنید';

  @override
  String get codysTeaseriniKesfetteYayinla => 'تیزر کودی را در کاوش منتشر کنید';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. اتصال داستان (اختیاری)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'تیزر Cody خود را به یکی از داستان های منتشر شده خود پیوند دهید.';

  @override
  String get alintiTeaserMetni => '2. نقل قول و متن تیزر';

  @override
  String get yazarNotuAciklama => '3. یادداشت / توضیحات نویسنده (اختیاری)';

  @override
  String get gorselDegradeTasarimi => '4. طراحی بصری و گرادیان';

  @override
  String get bagimsizCodys => 'کودی مستقل';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'شما هیچ داستان منتشر شده ای ندارید. شما همچنین می توانید Cody\'s را به طور مستقل منتشر کنید.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'برای اشتراک گذاری Cody\'s باید وارد شوید.';

  @override
  String get codysBasariylaYayinlandi => 'کودی با موفقیت منتشر شد! 🎉';

  @override
  String get codysOlusturCodex => 'ایجاد Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'آیا مطمئن هستید که می خواهید گره \"$title\" را حذف کنید؟';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" حذف شد.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'این داستان تعاملی شگفت انگیز را در برنامه Codex بخوانید: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'شرح کوتاهی بنویسید تا خوانندگان را مجذوب خود کند. این متن ویترین داستان شماست...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'رمز عبور ایجاد نشد: $error';
  }

  @override
  String get buradanBaslaUst => '1. از اینجا شروع کنید';

  @override
  String get hikayeSonuUst => 'پایان داستان';

  @override
  String get kararNoktasiUst => 'نقطه تصمیم';

  @override
  String get son => 'پایان';

  @override
  String get eksik => 'گم شده';

  @override
  String get baslikZorunlu => 'عنوان *';

  @override
  String get kategoriZorunlu => 'CATEGORY *';

  @override
  String get dilZorunlu => 'زبان *';

  @override
  String get hedefKitle => 'مخاطبان هدف';

  @override
  String get kapakResmiUst => 'تصویر جلد';

  @override
  String get orijinal => 'اصل';

  @override
  String get isimsizHikaye => 'داستان بدون عنوان';

  @override
  String get azOnce => 'همین الان';

  @override
  String get begen => 'مانند';

  @override
  String get yorum => 'نظر دهید';

  @override
  String get hediye => 'هدیه';

  @override
  String get geri => 'برگشت';

  @override
  String get yetiskin => 'بالغ';

  @override
  String get karakterler => 'شخصیت ها';

  @override
  String get evet => 'بله';

  @override
  String get hayir => 'خیر';

  @override
  String get genel => 'ژنرال';

  @override
  String get detaylar => 'جزئیات';

  @override
  String get ayarlar => 'تنظیمات';

  @override
  String get yeniHikayeOlustur => 'داستان جدید ایجاد کنید';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'اطلاعات اولیه داستان خود را تعریف کنید';

  @override
  String get anonim => 'ناشناس';

  @override
  String get bolumlerUpper => 'فصل ها';

  @override
  String get yazarUpper => 'نویسنده';

  @override
  String get yorumlarUpper => 'نظرات';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'تعاملی';

  @override
  String get goruntulenmeStat => 'بازدیدها';

  @override
  String get begeniStat => 'دوست دارد';

  @override
  String get yorumStat => 'نظرات';

  @override
  String get kelimeStat => 'کلمات';

  @override
  String get okumaStat => 'زمان را بخوانید';

  @override
  String get yayinTarihiLabel => 'تاریخ انتشار';

  @override
  String get durumLabel => 'وضعیت';

  @override
  String get dilLabel => 'زبان';

  @override
  String get telifLabel => 'حق چاپ';

  @override
  String get hedefKitleLabel => 'مخاطب هدف';

  @override
  String get kelimeSuffix => 'کلمات';

  @override
  String get dakikaSuffix => 'دقیقه';

  @override
  String get saatSuffix => 'ساعت';

  @override
  String bolumParam(Object number) {
    return 'فصل $number';
  }

  @override
  String get badgeOriginal => 'اورجینال';

  @override
  String get readsCountSuffix => 'می خواند';

  @override
  String get likesCountSuffix => 'دوست دارد';

  @override
  String get collectionNightReadsTitle => 'شب می خواند';

  @override
  String get collectionNightReadsSubtitle =>
      'داستان های معمایی و هیجان انگیز همهجانبه قبل از خواب';

  @override
  String get collectionEpicWorldsTitle => 'دنیای حماسی';

  @override
  String get collectionEpicWorldsSubtitle =>
      'پادشاهی های جادویی، اژدهاها و سفرهای افسانه ای';

  @override
  String get collectionHeartbeatTitle => 'ضربان قلب';

  @override
  String get collectionHeartbeatSubtitle =>
      'عاشقانه های پرشور، برخوردهای فراموش نشدنی و احساسات شدید';

  @override
  String get tagTrailers => '🎬 تریلر';

  @override
  String get tagAudio => '🎙️ صوتی';

  @override
  String get tagNewDiscoveries => '✨ اکتشافات جدید';

  @override
  String get startCodysFeed => 'Cody\'s Feed را شروع کنید';

  @override
  String get firstChapter => 'فصل 1';

  @override
  String get untitledBook => 'کتاب بدون عنوان';

  @override
  String get tagGlobal => 'جهانی';

  @override
  String get enYeni => 'جدیدترین';

  @override
  String get sonuc => 'نتایج';

  @override
  String get aboutUs => 'درباره ما';

  @override
  String get rules => 'قوانین جامعه';

  @override
  String get contact => 'تماس و پشتیبانی';

  @override
  String get legalNotice => 'اطلاعیه حقوقی';

  @override
  String get aboutUsTitle => 'درباره Codex';

  @override
  String get aboutUsContent =>
      'به CODEX خوش آمدید - آینده داستان سرایی دیجیتال\n\n1. ما که هستیم\nCodex یک پلت فرم داستان خوانی تعاملی و نوشتن خلاق نسل بعدی است که برای خوانندگان و نویسندگان در سراسر جهان طراحی شده است. ما طراحی بصری همهجانبه، مکانیک‌های انتخاب روایت مبتنی بر شاخه، بحث‌های اجتماعی و کسب درآمد از سازندگان را در یک تجربه یکپارچه بین پلتفرمی موجود در وب، iOS و Android ترکیب می‌کنیم.\n\n2. تجربه خواندن تعاملی\n- انتخاب های خواننده: خط داستان را در نقاط اتصال کلیدی شکل دهید و پایان های متناوب را کشف کنید.\n- نقل قول های کوتاه Cody: لحظات داستانی جذاب، نقل قول ها و تیزرهای ساخته شده با کارت های شیب سفارشی را کشف کنید.\n- صدا و روایت: به داستان هایی با صدای روایت غنی و پخش موسیقی متن فراگیر گوش دهید.\n- بحث های زنده و نظرات درون خطی: با خوانندگان همکار درست در پاراگراف های فصل ارتباط برقرار کنید.\n\n3. برای نویسندگان و خالقان\n- کسب درآمد از سازندگان: از داستان‌های خود از طریق قفل‌های فصل ممتاز، انعام خواننده و اشتراک‌های انحصاری نویسنده کسب درآمد کنید.\n- Creator Studio: داستان‌ها را پیش‌نویس کنید، برگه‌های شخصیت را مدیریت کنید، گره‌های شاخه را تنظیم کنید، تجزیه و تحلیل‌ها را پیگیری کنید و قیمت‌گذاری قفل فصل را سفارشی کنید.\n- نشان های تأیید شده نویسنده: شهرت بسازید، در بیلبوردهای پرطرفدار قابل کشف شوید و درآمد را مستقیماً به حساب بانکی خود برداشت کنید.\n\n4. دسترسی جهانی\nCodex با ترجمه فوری و طراحی وب پاسخگو به 60 زبان جهانی بومی سازی شده است که داستان نویسان و خوانندگان را در هر قاره قدرتمند می کند.\n\nماموریت: توانمندسازی هر صدایی برای گفتن داستان خود و ارائه جهان های غوطه ور بی حد و حصر به خوانندگان.';

  @override
  String get communityRulesTitle => 'دستورالعمل‌های انجمن و قوانین محتوا';

  @override
  String get communityRulesContent =>
      'رهنمودهای انجمن CODEX و خط مشی های محتوا\nآخرین به روز رسانی: 2026\n\n1. احترام و ایمنی\nCodex یک جامعه استقبال کننده برای بیان خلاق است. ما تحمل صفر را برای موارد زیر حفظ می کنیم:\n- آزار و اذیت، قلدری، تهدید، یا سخنان نفرت انگیز با هدف قرار دادن نژاد، قومیت، مذهب، ناتوانی، جنسیت یا گرایش جنسی.\n- Doxxing، به اشتراک گذاری اطلاعات شخصی خصوصی، یا جعل هویت افراد یا سازندگان دیگر.\n\n2. مالکیت فکری و کار اصلی\n- شما 100٪ از حقوق مالکیت معنوی خود را برای داستان های اصلی منتشر شده در Codex حفظ می کنید.\n- سرقت ادبی، کپی برداری، ترجمه بدون اجازه صریح و یا بارگذاری آثار دارای حق چاپ اکیدا ممنوع است.\n- تکرار نقض حق چاپ منجر به تعلیق دائمی حساب و حذف محتوا می شود.\n\n3. محتوای بالغ و حساس\n- داستان‌های حاوی مضامین بالغ (خشونت، عاشقانه صریح، هیجان‌انگیز روان‌شناختی) باید پس از انتشار با برچسب 18+ Mature برچسب‌گذاری شوند.\n- محتوای صریح بدون برچسب یا محتوایی که به خردسالان آسیب می رساند فوراً برای همیشه حذف می شود.\n\n4. استفاده منصفانه و رفتار جامعه\n- بخش‌های نظرات، تابلوهای بحث، یا فهرست‌های خواندنی با لینک‌های تبلیغاتی یا محتوای نامربوط را اسپم نکنید.\n- دستکاری معیارهای خواندن، افزایش رأی مصنوعی یا ربات کردن حساب ها به شدت ممنوع است.';

  @override
  String get contactUsTitle => 'تماس و مرکز راهنمایی';

  @override
  String get contactUsContent =>
      'به کمک نیاز دارید یا سؤالی دارید؟ ما اینجا برای شما هستیم\n\n1. ایمیل پشتیبانی رسمی\nبرای کمک فنی، سؤالات حساب، سؤالات پرداخت / کیف پول، یا بازخورد کلی:\n- ایمیل: hello@codexstories.com\n- زمان پاسخگویی معمولی: ظرف 24-48 ساعت کاری.\n\n2. AUTHOR & VERIFICATION SUPPORT\nاگر نویسنده ای هستید که برای وضعیت نشان تأیید شده، مشارکت درآمد اشتراک یا درخواست قرارداد درخواست می دهید:\n- پیشوند خط موضوع: [پشتیبانی نویسنده] یا [درخواست تأیید]\n- ارسال به: hello@codexstories.com\n\n3. اعلامیه‌های حذف حق نسخه‌برداری و DMCA\nاگر فکر می کنید محتوای موجود در Codex حق نسخه برداری شما را نقض می کند، لطفاً ارائه دهید:\n- شناسایی اثر دارای حق چاپ.\n- URL/پیوند مطالب نقض کننده\n- مدارک مالکیت و اطلاعات تماس.\n- ارسال به: hello@codexstories.com با موضوع [ اطلاعیه DMCA].\n\n4. اجتماعی و اجتماعی\nکانال‌های رسمی ما را برای به‌روزرسانی‌های پلتفرم، مسابقات نوشتن و چالش‌های خواندن دنبال کنید.';

  @override
  String get legalDisclosureFullContent =>
      'اطلاعات حقوقی، سیاست کسب درآمد و سلب مسئولیت\nآخرین به روز رسانی: 2026\n\n1. اقتصاد سکه دیجیتال\n- سکه‌های خریداری‌شده در Codex، کالاهای درون‌برنامه‌ای مجازی هستند که منحصراً برای باز کردن قفل فصل‌های برتر، نویسندگان نکات و دسترسی به محتوای انحصاری استفاده می‌شوند.\n- سکه های مجازی فاقد معادل نقدی هستند و قابل بازپرداخت یا انتقال به خارج از پلتفرم نیستند.\n\n2. درآمد نویسنده و برداشت\n- نویسندگان تأیید شده که از طریق فصل‌های قفل شده، مجوزهای مشترک و نکات، سکه کسب می‌کنند، می‌توانند از طریق Writer Wallet درخواست پرداخت فیات کنند.\n- درخواست‌های پرداخت مشمول حداقل آستانه برداشت، تأیید پردازش استاندارد و مقررات مالیاتی منطقه‌ای هستند.\n\n3. هزینه پلت فرم و هزینه های عملیاتی\n- Codex هزینه پلتفرم استانداردی را برای پوشش زیرساخت سرور، ذخیره سازی داده های ابری، کمیسیون های پردازشگر پرداخت و نگهداری مداوم ویژگی ها حفظ می کند.\n\n4. سلب مسئولیت\n- همه داستان‌ها، نظرات و بحث‌های ایجاد شده توسط کاربر صرفاً دیدگاه‌های نویسندگان مربوطه را نشان می‌دهند.\n- Codex تضمین نمی کند که سرویس بدون وقفه یا بدون خطا باشد، اما برای حداکثر قابلیت اطمینان و یکپارچگی داده ها تلاش می کند.';

  @override
  String get webGuestBannerText =>
      'لطفا برای خواندن داستان ها و فصل های Codex وارد شوید.';

  @override
  String get storyPricingSettings => 'تنظیمات قیمت گذاری داستان';

  @override
  String get manageStory => 'مدیریت کنید';

  @override
  String get notificationsSeoDesc => 'مرکز اطلاع رسانی و بازخورد Codex.';

  @override
  String get notificationsSubtitle =>
      'فعالیت در داستان های شما، تعاملات خواندنی، و اطلاعیه های جامعه';

  @override
  String get markAllReadSuccess =>
      'همه اعلان ها به عنوان خوانده شده علامت گذاری شدند.';

  @override
  String get supportAndFeedback => 'پشتیبانی و بازخورد';

  @override
  String get noNotificationsYet => 'هنوز اطلاعیه ای وجود ندارد.';

  @override
  String get contactCodexTeam => 'با تیم Codex تماس بگیرید';

  @override
  String get contactCodexTeamDesc =>
      'بازخورد، ایده های ویژگی یا مشکلات فنی خود را با ما در میان بگذارید.';

  @override
  String get feedbackSentSuccess => 'بازخورد شما با موفقیت ارسال شد. متشکرم';

  @override
  String get loginToViewNotifications => 'برای مشاهده اعلان های خود وارد شوید';

  @override
  String get leaderboardSeoDesc =>
      'Codex Leaderboard: نویسندگان با رتبه برتر، آثار پرطرفدار و فعال ترین خوانندگان.';

  @override
  String get leaderboardSubtitle =>
      'نویسندگان با رتبه برتر، آثار پرطرفدار و فعال ترین خوانندگان در Codex';

  @override
  String get metricReads => 'می خواند';

  @override
  String get liste => 'فهرست کنید';

  @override
  String get alinti => 'نقل قول';

  @override
  String get kategorilerVeKanallar => 'دسته ها و کانال ها';

  @override
  String get tartismaBaslatAciklama =>
      'افکار خود را با جامعه به اشتراک بگذارید، سؤال بپرسید یا در مورد نظریه ها بحث کنید.';

  @override
  String get reklamKoduHtmlScript =>
      'کد آگهی (HTML / اسکریپت / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'برای انتشار سریع';

  @override
  String get gundemdekiKonular => 'موضوعات پرطرفدار';

  @override
  String get ilkTartismayiSenBaslat =>
      'هنوز هیچ موضوعی در اینجا باز نشده است. اولین نفری باشید که بحث را شروع می کند!';

  @override
  String get etiketEkleHint =>
      'اضافه کردن برچسب (به عنوان مثال #فانتزی، #شخصیت)...';

  @override
  String get tartismaIcerigi => 'محتوای بحث';

  @override
  String get hikayeBagla => 'داستان را پیوست کنید';

  @override
  String get reklamKoduHint =>
      'کد <script>...</script> یا <ins class=\'adsbygoogle\'>...</ins> خود را در اینجا جای‌گذاری کنید';

  @override
  String get inceleDetay => 'کاوش کنید';

  @override
  String get sohbetlerdeAra => 'جستجو در چت ...';

  @override
  String get bannerBaslik => 'عنوان بنر';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'قرار دادن تبلیغات بومی و اسکریپت را در سراسر وب سایت فعال می کند.';

  @override
  String get saatOnce => 'ساعت قبل';

  @override
  String get lutfenBirBaslikGirin => 'لطفا یک عنوان وارد کنید';

  @override
  String get sponsorlu => 'حمایت مالی شد';

  @override
  String get sponsorluIcerik => 'محتوای حمایت شده';

  @override
  String get gorsel => 'تصویر';

  @override
  String get kanallardaAra => 'جستجو در کانال های ...';

  @override
  String get sen => 'شما';

  @override
  String get tartismaBasariylaOlusturuldu => 'بحث با موفقیت منتشر شد!';

  @override
  String get oku => 'بخوانید';

  @override
  String get tartismaIcerikHint => 'نظر شما چیست؟ جزئیات را اینجا بنویسید...';

  @override
  String get hikayeSec => 'یک داستان را انتخاب کنید';

  @override
  String get tartismaBasligiHint =>
      'عنوانی جذاب بنویسید که موضوع اصلی را خلاصه کند...';

  @override
  String get sponsorluIcerikAciklama =>
      'توصیه‌ها و اعلامیه‌های ناشر برای انجمن ما.';

  @override
  String get baglantiPanoyaKopyalandi => 'پیوند در کلیپ بورد کپی شد!';

  @override
  String get haftaninYazarlari => 'نویسندگان هفته';

  @override
  String get egik => 'کج';

  @override
  String get birHataOlustu => 'خطایی رخ داد';

  @override
  String get teoriVeInceleme => 'نظریه و بررسی';

  @override
  String get yenile => 'تازه کردن';

  @override
  String get gorselEkle => 'اضافه کردن تصویر';

  @override
  String get ayarlarBasariylaKaydedildi => 'تنظیمات با موفقیت ذخیره شد!';

  @override
  String get lutfenBirIcerikGirin => 'لطفا محتوای بحث را وارد کنید';

  @override
  String get yazarlarYukleniyor => 'در حال بارگیری نویسندگان...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'پشتیبانی سفارشی / تنظیمات بنر تبلیغاتی';

  @override
  String get sonucBulunamadi => 'هیچ نتیجه ای یافت نشد';

  @override
  String get ornekBannerAciklama =>
      'به عنوان مثال: اکنون سری جدید فانتزی ما را کشف کنید!';

  @override
  String get yeniBirTartismaBaslat => 'شروع یک بحث جدید';

  @override
  String get iptal => 'لغو کنید';

  @override
  String get dakikaOnce => 'دقایقی پیش';

  @override
  String get mesajlar => 'پیام ها';

  @override
  String get toplulukKurallariKisa =>
      'از زبان محترمانه استفاده کنید، در مورد اسپویلرها هشدار دهید و به حق چاپ احترام بگذارید.';

  @override
  String get ornekBannerBaslik => 'به عنوان مثال: کتاب برگزیده هفته';

  @override
  String get birKanalSecin => 'یک کانال را انتخاب کنید';

  @override
  String get reklamAyarlariniKaydet => 'ذخیره تنظیمات تبلیغات';

  @override
  String get bannerHedefBaglanti => 'پیوند هدف بنر (URL)';

  @override
  String get kanallar => 'کانال ها';

  @override
  String get reklamlariEtkinlestir => 'تبلیغات را فعال کنید';

  @override
  String get tartismaBasligi => 'عنوان بحث';

  @override
  String get kalin => 'پررنگ';

  @override
  String get hikayeAraHint => 'جستجوی عنوان داستان یا نویسنده...';

  @override
  String get bagliHikaye => 'داستان پیوست';

  @override
  String get yeniBirSohbetBaslatin =>
      'جستجو کنید یا از دکمه پیام جدید برای شروع چت با خواننده یا نویسنده استفاده کنید.';

  @override
  String get tartismayiYayinla => 'انتشار بحث';

  @override
  String get profil => 'نمایه';

  @override
  String get yazarlikTavsiyesi => 'مشاوره نوشتن';

  @override
  String get kod => 'کد';

  @override
  String get reklamYonetimi => 'مدیریت تبلیغات';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'افکار، نظریه ها یا سوالات خود را با جامعه به اشتراک بگذارید...';

  @override
  String get reklamYonetimiAciklama =>
      'فضاهای تبلیغاتی و حامیان مالی را در سراسر وب سایت پیکربندی کنید.';

  @override
  String get toplulukKurallari => 'دستورالعمل های انجمن';

  @override
  String get hikayeHakkinda => 'درباره داستان';

  @override
  String get bannerAciklama => 'توضیحات بنر';

  @override
  String get bannerGorselUrl => 'آدرس تصویر بنر';

  @override
  String get direktMesajlar => 'پیام های مستقیم';

  @override
  String get kesfet => 'کاوش کنید';

  @override
  String get birSohbetSecin => 'یک چت را انتخاب کنید';

  @override
  String get pulseSixtyLanguagesLiterature => 'ادبیات به ۶۰ زبان';

  @override
  String get pulseAudioStoriesAndNarration => 'داستان‌های صوتی و روایت';

  @override
  String get pulseInteractiveAndCoAuthored => 'تعاملی و چند نویسنده‌ای';

  @override
  String get pulseWriterAndReaderClubs => 'باشگاه‌های نویسندگان و خوانندگان';

  @override
  String get appleSignInAdminTitle => 'ورود با Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'نمایش یا پنهان کردن گزینه ورود با Apple برای کاربران وب و موبایل.';

  @override
  String get secureAuthNote =>
      'ورود امن و رمزگذاری شده • حریم خصوصی شما محفوظ است';

  @override
  String get kitapKulubu => 'باشگاه کتاب';

  @override
  String get yazarlikTavsiyeleri => 'توصیه‌های نویسندگی';

  @override
  String get karakterAnalizi => 'تحلیل شخصیت';

  @override
  String get evrenTasarimi => 'جهان‌سازی';

  @override
  String get sesliHikayeler => 'داستان‌های صوتی';

  @override
  String get codexUyesi => 'عضو Codex';

  @override
  String get tartisma => 'گفتگو';

  @override
  String get tumAkis => 'همه فیدها';

  @override
  String get populerVeTrend => 'محبوب و پرطرفدار';

  @override
  String get benimBasliklarim => 'موضوعات من';

  @override
  String get okur => 'خواننده';

  @override
  String get anladim => 'متوجه شدم';

  @override
  String get baglantiyiKopyala => 'کپی پیوند';

  @override
  String get tartisBaglantiKopyalandi => 'پیوند بحث در کلیپ‌بورد کپی شد!';

  @override
  String get buYorumuSilmekIstediginize =>
      'آیا مطمئن هستید که می‌خواهید این نظر را حذف کنید؟';

  @override
  String get yorumuSil => 'حذف نظر';

  @override
  String get userProfileNotFoundDesc =>
      'پروفایل کاربری مورد نظر شما وجود ندارد یا حذف شده است.';

  @override
  String get accountDeleted => 'حساب حذف شد';

  @override
  String get accountDeletedDesc =>
      'این کاربر حساب خود را حذف کرده است یا حساب دیگر فعال نیست.';

  @override
  String get yazaraAboneOl => 'اشتراک در نویسنده';

  @override
  String get jetonPaketleri => 'بسته‌های سکه';

  @override
  String get codyBaglantisiKopyalandi => 'پیوند Cody\'s در کلیپ‌بورد کپی شد!';

  @override
  String get seckinIcerik => 'محتوای ممتاز';

  @override
  String get yazarProfilineGit => 'رفتن به نمایه';

  @override
  String get kayitliKitaplar => 'داستان‌های ذخیره شده';

  @override
  String get kutuphanemdeAraHint => 'جستجو در کتابخانه (عنوان، نویسنده)...';

  @override
  String get sonEklenenler => 'به تازگی اضافه شده';

  @override
  String get sonOkunanlar => 'به تازگی خوانده شده';

  @override
  String get dilVeBolge => 'زبان و منطقه';

  @override
  String get gorselIipucu => 'نکته تصویر';

  @override
  String get galeriyiAc => 'باز کردن گالری';

  @override
  String get versiyon => 'نسخه';

  @override
  String get bugunKatildin => 'امروز پیوست';

  @override
  String get bugunKatildi => 'امروز پیوست';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz => 'شما هنوز هیچ اشتراکی ندارید.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'می‌توانید برای حمایت از نویسندگان مورد علاقه خود در آنها مشترک شوید.';

  @override
  String get toplamAbonelik => 'مجموع اشتراک‌ها';

  @override
  String get sizeOzelAvantajlar => 'مزایای اختصاصی شما:';

  @override
  String get bolumOkundu => 'فصل خوانده شد';

  @override
  String get kararSorusu => 'سوال تصمیم‌گیری';

  @override
  String get kararSorusuOrnek => 'مثال: آیا سارا باید در را باز کند؟';

  @override
  String get henuzAbonenizBulunmuyor => 'شما هنوز هیچ مشترکی ندارید.';

  @override
  String get satinAlAction => 'خرید';

  @override
  String get tumunuSatinAl => 'خرید تمام فصل‌ها';

  @override
  String get tumBolumleriTekSeferdeAc =>
      'باز کردن قفل تمام فصل‌ها به طور همزمان';

  @override
  String get tumBolumlerAcildi => 'تمام فصل‌ها باز شدند! 🎉';

  @override
  String get fiyatlandirmaGuncellendi =>
      'قیمت‌گذاری با موفقیت به‌روزرسانی شد! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'تنظیم قیمت فصل‌ها و باز کردن انبوه';

  @override
  String get yetersizBakiyeHata => 'موجودی کافی نیست یا خطایی رخ داده است.';

  @override
  String get readAction => 'خواندن';

  @override
  String get inceleAction => 'مشاهده';

  @override
  String get yeniListeOlustur => 'ایجاد لیست جدید';

  @override
  String get koleksiyonOlusturuldu => 'مجموعه ایجاد شد!';

  @override
  String get listeyiSil => 'حذف لیست';

  @override
  String get listeSilindi => 'لیست حذف شد.';

  @override
  String get inLibrary => 'در کتابخانه';

  @override
  String get addToLibrary => 'افزودن به کتابخانه';

  @override
  String get harikaExclamation => 'عالی!';

  @override
  String get abonelereSunulanAvantajlar => 'مزایا برای مشترکین:';

  @override
  String get toplamAbone => 'مجموع مشترکین';

  @override
  String get communityNewsHeadline => 'نبض انجمن';

  @override
  String get communityLiveBadge => 'زنده';

  @override
  String communityUserJoined(String name) {
    return '$name به Codex پیوست! خوش آمدید! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name اولین کتاب خود را منتشر کرد: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name یک داستان جدید به اشتراک گذاشت: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» اکنون در حال ترند شدن است! 🔥';
  }

  @override
  String get communityJustNow => 'همین الان';

  @override
  String get communityViewAction => 'مشاهده';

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
  String get exploreSubtitle => 'داستان‌ها، جهان‌ها و نویسندگان را کشف کنید';

  @override
  String get popularGenres => 'ژانرهای محبوب';

  @override
  String get genresCountSuffix => 'ژانر';

  @override
  String get curatedBadge => 'برگزیده';

  @override
  String get topTenBadge => '۱۰ برتر';

  @override
  String get trendingRankBadge => 'پرطرفدار';

  @override
  String get storyCountUnit => 'اثر';

  @override
  String get codexOriginalBadge => 'CODEX اصل';

  @override
  String get newReleases => 'تازه‌ها';

  @override
  String get popularAuthors => 'نویسندگان محبوب';

  @override
  String get anonymousUser => 'ناشناس';

  @override
  String get newBadge => 'جدید';

  @override
  String get chapterDecisionPoll => 'نظرسنجی تصمیم‌گیری پایان فصل';

  @override
  String get pollClosed => 'پایان یافته';

  @override
  String pollSubtitleDesc(int count) {
    return 'نویسنده می‌تواند فصل بعدی را بر اساس بیشترین آرا پیش ببرد • $count رأی';
  }

  @override
  String pollVoteCount(int count) {
    return '$count رأی';
  }

  @override
  String get endOfChapterPollTitle => 'نظرسنجی تصمیم‌گیری / پیش‌بینی پایان فصل';

  @override
  String get addEndOfChapterPoll => 'افزودن نظرسنجی پایان فصل';

  @override
  String get endOfChapterPollDesc =>
      'خوانندگان می‌توانند در پایان فصل به انتخاب‌های داستان رأی دهند.';

  @override
  String get updateChapterAndPollDesc =>
      'به‌روزرسانی تغییرات و تنظیمات نظرسنجی.';

  @override
  String get pollBadge => 'نظرسنجی';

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
