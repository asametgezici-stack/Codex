// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'الدستور الغذائي';

  @override
  String get codyTitle => 'كودي';

  @override
  String get codySubtitle => 'ابحث عن قصص جديدة عن طريق الضرب';

  @override
  String get publish => 'نشر';

  @override
  String get selectStoryOptional => '1. حدد القصة (اختياري)';

  @override
  String get noStoryNeeded => 'ليس عليك ربط منشورك بقصة.';

  @override
  String get independentPost => 'مشاركة مستقلة';

  @override
  String get selectColor => 'حدد اللون';

  @override
  String get sendMessage => 'إرسال كرسالة';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nلقد اكتشفت هذا الكودي الرائع على تطبيق Codex! ✨\nالتنزيل الآن: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'إنشاء كودي';

  @override
  String get livePreview => 'معاينة مباشرة';

  @override
  String get quoteHint => 'أكتب مقولة مؤثرة هنا...';

  @override
  String get gradientPresets => 'الإعدادات المسبقة التدرج';

  @override
  String get codySuccess => 'تمت إضافة كودي بنجاح! 🎉';

  @override
  String get codyEmpty => 'لا يوجد كوديز بعد.';

  @override
  String get saved => 'أنقذ';

  @override
  String get savedTeasersSubtitle => 'مشاركاتك المحفوظة';

  @override
  String get noSavedTeasers => 'لم تقم بحفظ أية مشاركات بعد.';

  @override
  String get readingList => 'قائمة القراءة';

  @override
  String get premiumMembership => 'العضوية المميزة';

  @override
  String get premiumBenefit => 'قراءة وكتابة غير محدودة';

  @override
  String get readingHistory => 'قراءة التاريخ';

  @override
  String get coinStore => 'متجر العملات';

  @override
  String get dayMode => 'وضع اليوم';

  @override
  String get nightMode => 'الوضع الليلي';

  @override
  String get helpSupport => 'المساعدة والدعم';

  @override
  String get shareApp => 'مشاركة التطبيق';

  @override
  String get viewProfile => 'عرض الملف';

  @override
  String get shareAppText =>
      'Codex - منصة قراءة وكتابة القصة\n\nاكتشف الآلاف من القصص، واكتب قصصك الخاصة!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'اكتشاف';

  @override
  String get noDiscoverContent => 'لا يوجد محتوى لاكتشافه بعد.';

  @override
  String sharedTeaser(String title) {
    return 'تمت مشاركة كودي: $title';
  }

  @override
  String sentTo(String name) {
    return 'تم الإرسال إلى $name';
  }

  @override
  String get sendToFriend => 'أرسل إلى صديق';

  @override
  String get searchFriend => 'البحث عن أصدقاء...';

  @override
  String get ok => 'موافق';

  @override
  String get cancel => 'إلغاء';

  @override
  String get delete => 'حذف';

  @override
  String error(String errorMessage) {
    return 'خطأ: $errorMessage';
  }

  @override
  String get loading => 'جارٍ التحميل...';

  @override
  String get trendingStories => 'قصص صاعدة 🔥';

  @override
  String get bestOfWeek => 'الأفضل لهذا الأسبوع';

  @override
  String get bestOfWeekDesc => 'الأكثر قراءة هذا الأسبوع';

  @override
  String get hiddenGems => 'جواهر خفية';

  @override
  String get hiddenGemsDesc => 'في انتظار من يكتشفها';

  @override
  String get shortAndSweet => 'قصيرة وممتعة';

  @override
  String get shortAndSweetDesc => 'قصص تنتهي في جلسة واحدة';

  @override
  String get featuredCollections => 'مجموعات مختارة';

  @override
  String get freshAuthors => 'كتاب جدد 🌟';

  @override
  String get waitingToBeDiscovered => 'في انتظار الاكتشاف 💎';

  @override
  String get whatsYourMood => 'ما هو مزاجك اليوم؟';

  @override
  String get moodSad => 'حزين';

  @override
  String get moodExciting => 'حماسي';

  @override
  String get moodRomantic => 'رومانسي';

  @override
  String get moodScary => 'مرعب';

  @override
  String get moodRelaxing => 'مريح';

  @override
  String get moodMysterious => 'غامض';

  @override
  String get moodFunny => 'مضحك';

  @override
  String get processing => 'جاري المعالجة...';

  @override
  String get save => 'حفظ';

  @override
  String get update => 'تحديث';

  @override
  String get add => 'إضافة';

  @override
  String get close => 'إغلاق';

  @override
  String get send => 'إرسال';

  @override
  String get share => 'مشاركة';

  @override
  String get message => 'رسالة';

  @override
  String get linkCopied => 'تم نسخ الرابط إلى الحافظة';

  @override
  String get edit => 'تعديل';

  @override
  String get remove => 'إزالة';

  @override
  String get unknown => 'غير معروف';

  @override
  String get status => 'الحالة';

  @override
  String get reject => 'رفض';

  @override
  String get pay => 'دفع';

  @override
  String get price => 'السعر';

  @override
  String get yes => 'نعم';

  @override
  String get no => 'لا';

  @override
  String get all => 'الكل';

  @override
  String loginFailed(String error) {
    return 'فشل تسجيل الدخول: $error';
  }

  @override
  String generalError(String message) {
    return 'خطأ عام: $message';
  }

  @override
  String get googleUser => 'مستخدم جوجل';

  @override
  String get defaultBioReader => 'مرحباً، أنا قارئ جديد!';

  @override
  String get defaultBioWriter => 'مرحباً، أنا كاتب جديد!';

  @override
  String get fillAllFields => 'يرجى ملء جميع الحقول.';

  @override
  String get ageRestrictionError =>
      'يجب أن يكون عمرك 13 عاماً على الأقل لاستخدام التطبيق.';

  @override
  String get unknownError => 'حدث خطأ ما، يرجى المحاولة مرة أخرى.';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get signup => 'إنشاء حساب';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get invalidEmail => 'أدخل بريداً إلكترونياً صالحاً.';

  @override
  String get username => 'اسم المستخدم';

  @override
  String get usernameHint => 'مثال: bookworm';

  @override
  String get usernameLengthError => '4 أحرف على الأقل.';

  @override
  String get usernameSpaceError => 'لا يمكن أن يحتوي على مسافات.';

  @override
  String get password => 'كلمة المرور';

  @override
  String get passwordLengthError => '6 أحرف على الأقل.';

  @override
  String get gender => 'الجنس';

  @override
  String get female => 'أنثى';

  @override
  String get male => 'ذكر';

  @override
  String get preferNotToSay => 'أفضل عدم التصريح';

  @override
  String get birthDate => 'تاريخ الميلاد';

  @override
  String get select => 'اختيار';

  @override
  String get or => 'أو';

  @override
  String get google => 'جوجل';

  @override
  String get noAccountSignup => 'ليس لديك حساب؟ سجل الآن';

  @override
  String get haveAccountLogin => 'لديك حساب بالفعل؟ سجل الدخول';

  @override
  String get oneLastStep => 'خطوة واحدة أخيرة! 🎉';

  @override
  String get completeInfoToContinue => 'أكمل معلوماتك للمتابعة.';

  @override
  String get chooseUsername => 'اختر اسم المستخدم';

  @override
  String get completeRegistration => 'إكمال التسجيل';

  @override
  String get loginNeededTitle => 'تسجيل الدخول مطلوب';

  @override
  String get loginNeededSubtitle =>
      'تحتاج إلى تسجيل الدخول لتنفيذ هذا الإجراء.';

  @override
  String get signInWithGoogle => 'قم بتسجيل الدخول باستخدام جوجل';

  @override
  String get signInWithApple => 'تسجيل الدخول مع أبل';

  @override
  String get otherLoginOptions => 'خيارات تسجيل الدخول الأخرى';

  @override
  String get writerPortal => 'بوابة الكاتب';

  @override
  String get continuingStories => 'مستمرة';

  @override
  String get completedStories => 'مكتملة';

  @override
  String get saving => 'جارٍ الحفظ...';

  @override
  String get storyPublished => 'تم نشر القصة!';

  @override
  String get draftCreated => 'تم إنشاء المسودة!';

  @override
  String get writeNewStory => 'كتابة قصة جديدة';

  @override
  String get noCompletedStories => 'لا توجد قصص مكتملة بعد.';

  @override
  String get noStoriesYet => 'لا توجد قصص بعد.';

  @override
  String get untitled => 'بدون عنوان';

  @override
  String get draft => 'مسودة';

  @override
  String get createNewStory => 'إنشاء قصة جديدة';

  @override
  String get create => 'إنشاء';

  @override
  String get selectCover => 'اختر الغلاف';

  @override
  String get storyTitleLabel => 'عنوان القصة';

  @override
  String get categoriesLabel => 'الفئات (اختر 1)';

  @override
  String get selectCategory => 'اختر الفئة';

  @override
  String get selectCategorySingle => 'اختر فئة واحدة فقط';

  @override
  String get heroes => 'الأبطال';

  @override
  String get addCharacterName => 'أضف اسم الشخصية';

  @override
  String get targetAudience => 'الجمهور المستهدف';

  @override
  String get adultLabel => 'بالغين (+18)';

  @override
  String get descriptionIntro => 'الوصف / المقدمة';

  @override
  String get writeIntroWithAI => 'كتابة المقدمة بالذكاء الاصطناعي';

  @override
  String get summaryHint => 'اكتب مقدمة لجذب القراء...';

  @override
  String get addTagHint => 'أضف وسم (اضغط Enter)';

  @override
  String get copyrights => 'حقوق الطبع والنشر';

  @override
  String get copyrightType => 'نوع الحقوق';

  @override
  String get allRightsReserved => 'جميع الحقوق محفوظة';

  @override
  String get allRightsReservedDesc =>
      'يمتلك المؤلف جميع الحقوق في هذا العمل. ولا يجوز إعادة إنتاج أي جزء منه دون إذن.';

  @override
  String get publicDomain => 'المجال العام';

  @override
  String get publicDomainDesc =>
      'هذا العمل خالي من قيود حقوق النشر. يمكن لأي شخص استخدامه وتعديله وتوزيعه.';

  @override
  String get creativeCommonsAttribution => 'المشاع الإبداعي (الإسناد)';

  @override
  String get creativeCommonsAttributionDesc =>
      'يمكن للآخرين مشاركة هذا العمل وتكييفه طالما أنهم يمنحون الفضل المناسب للمؤلف.';

  @override
  String get creativeCommonsNonCommercial => 'المشاع الإبداعي (غير التجاري)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'يمكن للآخرين مشاركة هذا العمل وتكييفه لأغراض غير تجارية فقط، مع الائتمان.';

  @override
  String get copyrightAccept => 'أقر بأن قصتي أصلية وأوافق على القواعد.';

  @override
  String get aiRequirementWarning =>
      'أدخل العنوان والفئة وشخصية واحدة للذكاء الاصطناعي.';

  @override
  String get aiGenerating => 'الذكاء الاصطناعي يكتب المقدمة... 🤖';

  @override
  String get introCreated => 'تم إنشاء المقدمة! ✨';

  @override
  String get aiNoResponse => 'لم يتمكن الذكاء الاصطناعي من الرد.';

  @override
  String get draftManagement => 'إدارة المسودات';

  @override
  String get published => 'منشور';

  @override
  String get completed => 'مكتمل';

  @override
  String get storyCompletedMsg =>
      'سيتم تعليم القصة كمكتملة ولن تضاف فصول جديدة.';

  @override
  String get storyContinuingMsg => 'سيتم إعادة القصة إلى حالة مستمرة.';

  @override
  String get completeStoryQuestion => 'إكمال القصة؟';

  @override
  String get continueStoryQuestion => 'متابعة القصة؟';

  @override
  String get storyCompletedSuccess => 'اكتملت القصة! 🎉';

  @override
  String get storyReactivated => 'تم إعادة تفعيل القصة.';

  @override
  String get editStoryDetails => 'تعديل تفاصيل القصة';

  @override
  String get isStoryPaidQuestion => 'هل ستكون هذه القصة مدفوعة؟';

  @override
  String get publishing => 'جارٍ النشر...';

  @override
  String get storyPublishedSuccess => 'تم نشر القصة بنجاح!';

  @override
  String get chapterUpdated => 'تم تحديث الفصل!';

  @override
  String get chapterAdded => 'تم إضافة الفصل';

  @override
  String get wordCountBonus => '🌟 أكثر من 1000 كلمة! تم كسب نقاط.';

  @override
  String get chapterDeleted => 'تم حذف الفصل.';

  @override
  String get deleteStoryQuestion => 'حذف القصة؟';

  @override
  String get deleteStoryWarning =>
      'لا يمكن التراجع عن هذا الإجراء وسيتم حذف كل شيء.';

  @override
  String get yesDelete => 'نعم، احذف';

  @override
  String get generalStats => 'إحصائيات عامة';

  @override
  String get totalWords => 'إجمالي الكلمات';

  @override
  String get totalComments => 'إجمالي التعليقات';

  @override
  String get totalLikes => 'إجمالي الإعجابات';

  @override
  String get readDuration => 'مدة القراءة';

  @override
  String get chapterInteractionAnalysis => 'تحليل تفاعل الفصول';

  @override
  String get mostRatedChapter => 'الفصل الأكثر تقييماً';

  @override
  String get mostCommentedChapter => 'الفصل الأكثر تعليقاً';

  @override
  String get scopeAnalysis => 'تحليل النطاق';

  @override
  String get longestChapter => 'أطول فصل';

  @override
  String get shortestChapter => 'أقصر فصل';

  @override
  String get noData => 'لا توجد بيانات';

  @override
  String get noChaptersAdded => 'لم يتم إضافة فصول بعد.';

  @override
  String get scheduled => 'مجدول';

  @override
  String get publishToAddChapters => 'انشر القصة لإضافة فصول.';

  @override
  String get writeNewChapter => 'كتابة فصل جديد';

  @override
  String get untitledChapter => 'فصل بدون عنوان';

  @override
  String get editorLoadError => 'خطأ في تحميل المحرر';

  @override
  String get chapterUpper => 'فصل';

  @override
  String get aiWriterAssistant => '✨ مساعد الكاتب الذكي';

  @override
  String get continueStory => 'متابعة القصة';

  @override
  String get aiContinueDesc => 'يكتب من خلال تحليل الفصول السابقة.';

  @override
  String get createDraftScene => 'إنشاء مسودة / مشهد';

  @override
  String get aiDraftDesc => 'توليد مشهد من خلال إعطاء موضوع وشخصيات.';

  @override
  String get fixGrammar => 'تصحيح القواعد والتدفق';

  @override
  String get aiFixDesc => 'يعدل النص الحالي.';

  @override
  String get sceneCreator => 'منشئ المشاهد';

  @override
  String get sceneTopic => 'موضوع المشهد';

  @override
  String get sceneTopicHint => 'مثال: أحمد يجد صندوقاً قديماً...';

  @override
  String get sceneCharacters => 'الشخصيات في المشهد';

  @override
  String get sceneCharactersHint => 'مثال: أحمد، عائشة...';

  @override
  String get aiReadingHistory => 'قراءة الفصول السابقة والمتابعة... 📖';

  @override
  String get storyContinued => 'تمت متابعة القصة! ✨';

  @override
  String get turkish => 'التركية';

  @override
  String get english => 'الإنجليزية';

  @override
  String get russian => 'الروسية';

  @override
  String get german => 'الألمانية';

  @override
  String get french => 'الفرنسية';

  @override
  String get spanish => 'الإسبانية';

  @override
  String get italian => 'الإيطالية';

  @override
  String get aiThinking => 'الذكاء الاصطناعي يفكر... 🤖';

  @override
  String get added => 'تمت الإضافة';

  @override
  String get aiResults => 'نتائج الذكاء الاصطناعي';

  @override
  String get publishingOptions => 'خيارات النشر';

  @override
  String get publishNow => 'انشر الآن';

  @override
  String get publishNowDesc => 'يصبح الفصل مرئياً للقراء فوراً.';

  @override
  String get schedulePublish => 'جدولة النشر';

  @override
  String get schedulePublishDesc => 'اختر التاريخ والوقت.';

  @override
  String get selectDate => 'اختر التاريخ';

  @override
  String get deleteChapter => 'حذف الفصل';

  @override
  String get deleteChapterConfirm =>
      'سيتم حذف هذا الفصل نهائياً. هل أنت متأكد؟';

  @override
  String get draftSaved => 'تم حفظ المسودة.';

  @override
  String get editChapter => 'تعديل الفصل';

  @override
  String get newChapter => 'فصل جديد';

  @override
  String get chapterTitleLabel => 'عنوان الفصل';

  @override
  String wordCount(int count) {
    return 'عدد الكلمات: $count';
  }

  @override
  String get attention => 'تنبيه!';

  @override
  String get seederWarning => 'هذه العملية ستضيف بيانات تجريبية كثيرة. متابعة؟';

  @override
  String get seederSuccess => 'تم إنشاء البيانات التجريبية بنجاح!';

  @override
  String get fixingData => 'جارٍ إصلاح البيانات...';

  @override
  String get dataFixed => 'تم إصلاح البيانات بنجاح!';

  @override
  String get logoUpdated => 'تم تحديث الشعار!';

  @override
  String get logoReset => 'تمت إعادة تعيين الشعار.';

  @override
  String get paymentSuccess => 'تمت عملية الدفع بنجاح.';

  @override
  String get requestRejected => 'تم رفض الطلب';

  @override
  String get userVerified => 'تم توثيق المستخدم!';

  @override
  String get featuredLimitError => 'الحد الأقصى 5 كتب للعرض.';

  @override
  String get addedToFeatured => 'تم إضافة الكتاب إلى الواجهة!';

  @override
  String get removedFromFeatured => 'تم إزالة الكتاب من الواجهة!';

  @override
  String get addNewPackage => 'إضافة حزمة جديدة';

  @override
  String get editPackage => 'تعديل الحزمة';

  @override
  String get coinAmountHint => 'كمية العملات (مثال: 100)';

  @override
  String get priceHint => 'السعر (مثال: 39.99)';

  @override
  String get deleteConfirmation => 'تأكيد الحذف';

  @override
  String get packageDeleteWarning => 'سيتم حذف هذه الحزمة.';

  @override
  String get adminPanel => 'لوحة الإدارة';

  @override
  String get dashboard => 'لوحة القيادة';

  @override
  String get sales => 'المبيعات';

  @override
  String get payments => 'المدفوعات';

  @override
  String get approvals => 'الموافقات';

  @override
  String get store => 'المتجر';

  @override
  String get showcase => 'الواجهة';

  @override
  String get settings => 'الإعدادات';

  @override
  String get generalStatus => 'الحالة العامة';

  @override
  String get totalRevenue => 'إجمالي الإيرادات';

  @override
  String get totalExpense => 'إجمالي المصاريف';

  @override
  String get netProfit => 'صافي الربح';

  @override
  String get totalSales => 'إجمالي المبيعات';

  @override
  String get paidRequests => 'الطلبات المدفوعة';

  @override
  String get databaseTools => 'أدوات قاعدة البيانات';

  @override
  String get createTestData => 'إنشاء بيانات تجريبية';

  @override
  String get fixData => 'إصلاح البيانات الموجودة';

  @override
  String get searchNameOrEmail => 'البحث بالاسم أو البريد';

  @override
  String get noRecordFound => 'لم يتم العثور على سجلات.';

  @override
  String get noRequests => 'لا توجد طلبات.';

  @override
  String get noPendingRequests => 'لا توجد طلبات معلقة.';

  @override
  String get noEmail => 'لا يوجد بريد إلكتروني';

  @override
  String get noPackagesAdd => 'لا توجد حزم.';

  @override
  String get codexCoin => 'عملة كوديكس';

  @override
  String get searchBookTitle => 'البحث عن عنوان كتاب...';

  @override
  String get bookNotFound => 'الكتاب غير موجود.';

  @override
  String showcaseNumber(int number) {
    return 'رقم الواجهة: $number';
  }

  @override
  String get addToShowcase => 'إضافة إلى الواجهة';

  @override
  String get full5of5 => 'ممتلئ (5/5)';

  @override
  String get appearanceLogo => 'المظهر والشعار';

  @override
  String get currentLogo => 'الشعار الحالي';

  @override
  String get uploadLogo => 'رفع شعار';

  @override
  String get resetToDefault => 'إعادة تعيين';

  @override
  String logoSize(int size) {
    return 'حجم الشعار: $size بكسل';
  }

  @override
  String get themeColors => 'ألوان السمة';

  @override
  String get primaryColor => 'اللون الأساسي';

  @override
  String get backgroundColor => 'لون الخلفية';

  @override
  String get pickColor => 'اختر اللون';

  @override
  String get editorsChoice => 'اختيار المحرر';

  @override
  String get readNow => 'اقرأ الآن';

  @override
  String get storiesOfTheDay => 'قصص اليوم 📅';

  @override
  String get completedStoriesSection => 'قصص مكتملة ✅';

  @override
  String get codexPicks => 'اختيارات كوديكس ✨';

  @override
  String get immersiveStories => 'قصص غامرة 😲';

  @override
  String get codexOriginals => 'أصلي كوديكس';

  @override
  String get popularTrend => 'شائع ورائج';

  @override
  String get browseCategories => 'تصفح الفئات';

  @override
  String get homeTab => 'الرئيسية';

  @override
  String get exploreTab => 'استكشاف';

  @override
  String get writeTab => 'كتابة';

  @override
  String get libraryTab => 'المكتبة';

  @override
  String get profileTab => 'الملف الشخصي';

  @override
  String get codexAiEnabled => 'تم تمكين CODEX AI';

  @override
  String get aiRequirementTitle => '💡 متطلبات النظام';

  @override
  String get aiRequirementBody =>
      'Codex AI عبارة عن ذكاء عالي الأداء يسمح بالتفاعل في الوقت الفعلي مع شخصيات القصة. للحصول على أفضل تجربة، نوصي بالمواصفات التالية:';

  @override
  String get aiWarningRisk =>
      '⚠️ تحذير: قد تواجه الأجهزة الأقل من المتطلبات تأخيرًا أو أعطالًا غير متوقعة.';

  @override
  String get aiMinRam =>
      '• ذاكرة وصول عشوائي (RAM) بسعة 4 غيغابايت كحد أدنى (يُوصى بسعة 6 غيغابايت أو أكثر)';

  @override
  String get aiGpuRequired => '• GPU مع دعم OpenCL';

  @override
  String get startAiChat => 'ابدأ محادثة الذكاء الاصطناعي';

  @override
  String get writersOfWeek => 'كتاب الأسبوع';

  @override
  String get mostActive => 'الأكثر نشاطاً';

  @override
  String get continueReading => 'متابعة القراءة';

  @override
  String get whereYouLeftOff => 'من حيث توقفت';

  @override
  String get noStories => 'لا توجد قصص بعد.';

  @override
  String get writersFlow => 'تدفق كتاب الأسبوع';

  @override
  String get storyDownloading => 'جارٍ تحميل القصة...';

  @override
  String get downloadComplete => 'اكتمل التحميل!';

  @override
  String get deleteConfirmationTitle => 'حذف؟';

  @override
  String get deleteConfirmationBody => 'سيتم حذف هذه القصة من جهازك.';

  @override
  String get downloadsDeleted => 'تم حذف التحميلات.';

  @override
  String get addedToLibrary => 'تمت الإضافة للمكتبة!';

  @override
  String get removedFromLibrary => 'تمت الإزالة من المكتبة.';

  @override
  String get offlineWarning => 'لا يوجد إنترنت ولم يتم تحميل القصة.';

  @override
  String get offlineSelectChapter => 'وضع عدم الاتصال: اختر فصلاً.';

  @override
  String get noChapters => 'لا توجد فصول بعد.';

  @override
  String get chapter => 'فصل';

  @override
  String get chapters => 'فصول';

  @override
  String get chapterNotDownloaded => 'الفصل لم يتم تحميله!';

  @override
  String get lockedChapter => 'فصل مقفل';

  @override
  String get lockedContentWarning => 'هذا محتوى أصلي من كوديكس.';

  @override
  String get unlock => 'فتح القفل';

  @override
  String get unlockCost => 'السعر: 5 عملات';

  @override
  String get chapterUnlockedEnjoy => 'استمتع بالقراءة!';

  @override
  String get insufficientCoins => 'عملات غير كافية';

  @override
  String get insufficientCoinsBody => 'لا توجد عملات كافية، اذهب للمتجر؟';

  @override
  String get goToStore => 'الذهاب للمتجر';

  @override
  String get tipSent => 'تم إرسال الإكرامية!';

  @override
  String get supportAuthor => 'دعم المؤلف';

  @override
  String get supportAuthorBody => 'اشكر المؤلف بإرسال عملات.';

  @override
  String get likes => 'إعجابات';

  @override
  String get comments => 'تعليقات';

  @override
  String get views => 'مشاهدات';

  @override
  String get readingTime => 'وقت القراءة';

  @override
  String get offlineMode => 'وضع عدم الاتصال';

  @override
  String get storyDownloadedOfflineMsg => 'القصة محملة، ابدأ القراءة.';

  @override
  String get deleteOfflineData => 'حذف بيانات عدم الاتصال';

  @override
  String get noInternetOrStoryNotFound => 'لا يوجد إنترنت أو القصة غير موجودة.';

  @override
  String get author => 'المؤلف';

  @override
  String get noSummary => 'لا يوجد ملخص متاح.';

  @override
  String get summary => 'الوصف';

  @override
  String get characters => 'الشخصيات';

  @override
  String get adultWarning => 'بالغين (+18)';

  @override
  String get general => 'عام';

  @override
  String get copyrightUnknown => 'الحقوق غير معروفة';

  @override
  String get startReading => 'ابدأ القراءة';

  @override
  String get youMayAlsoLike => 'قد يعجبك أيضاً';

  @override
  String get cost5Coins => 'التكلفة: 5 عملات';

  @override
  String get chapterUnlockedMsg => 'تم فتح القفل! استمتع بالقراءة.';

  @override
  String get tipSentMsg => 'تم إرسال الإكرامية!';

  @override
  String get downloadCompleteMsg => 'اكتمل التحميل!';

  @override
  String get insufficientBalance => 'الرصيد غير كافٍ!';

  @override
  String get tipSentSuccess => 'تم إرسال الإكرامية! 🎉';

  @override
  String get chapterLockedTitle => 'هذا الفصل مقفل';

  @override
  String get chapterLockedDesc => 'هذا محتوى أصلي، افتح القفل للقراءة.';

  @override
  String get unlockWith5Coins => 'فتح القفل بـ 5 عملات';

  @override
  String get addInlineComment => 'أضف تعليقاً في النص';

  @override
  String get commentedText => 'النص المعلق عليه:';

  @override
  String get yourComment => 'تعليقك:';

  @override
  String get writeYourOpinion => 'اكتب رأيك...';

  @override
  String get saveComment => 'حفظ التعليق';

  @override
  String get inlineCommentSaved => 'تم حفظ تعليقك في النص!';

  @override
  String get chapterComments => 'تعليقات الفصل';

  @override
  String get inlineComments => 'التعليقات في النص';

  @override
  String get beFirstToComment => 'كن أول من يعلق!';

  @override
  String get noInlineComments => 'لا توجد تعليقات في النص بعد.';

  @override
  String get writeChapterComment => 'اكتب تعليقك على الفصل...';

  @override
  String get commentSent => 'تم إرسال التعليق!';

  @override
  String get appearanceSettings => 'إعدادات المظهر';

  @override
  String get theme => 'السمة';

  @override
  String get dayTheme => 'نهاري';

  @override
  String get sepiaTheme => 'سيبيّا';

  @override
  String get nightTheme => 'ليلي';

  @override
  String get fontSize => 'حجم الخط';

  @override
  String get fontType => 'نوع الخط';

  @override
  String get defaultFont => 'الافتراضي';

  @override
  String get serifFont => 'شريف';

  @override
  String get monospaceFont => 'مونوسبيس';

  @override
  String get supportWriterTitle => 'دعم المؤلف 🎁';

  @override
  String get supportWriterDesc => 'اشكر المؤلف بالعملات.';

  @override
  String get editProfile => 'تعديل الملف الشخصي';

  @override
  String get setProfilePic => 'تعيين صورة الملف الشخصي';

  @override
  String get setCoverPic => 'تعيين صورة الغلاف';

  @override
  String get usernameError => 'اسم المستخدم قصير جداً.';

  @override
  String get basicInfo => 'المعلومات الأساسية';

  @override
  String get displayName => 'الاسم المعروض';

  @override
  String get usernameLabel => 'اسم المستخدم';

  @override
  String get bioLabel => 'السيرة الذاتية';

  @override
  String get details => 'التفاصيل';

  @override
  String get location => 'الموقع';

  @override
  String get birthDateLabel => 'تاريخ الميلاد';

  @override
  String get writingStyle => 'أسلوب الكتابة';

  @override
  String get website => 'الموقع الإلكتروني';

  @override
  String get favGenre => 'النوع المفضل';

  @override
  String get updateFullStory => 'تحديث القصة كاملة';

  @override
  String get updated => 'تم التحديث!';

  @override
  String get writerWallet => 'محفظة المؤلف 💰';

  @override
  String get pleaseLogin => 'يرجى تسجيل الدخول.';

  @override
  String get walletNotFound => 'بيانات المحفظة غير موجودة.';

  @override
  String get activateWallet => 'تفعيل المحفظة';

  @override
  String get totalEarnings => 'إجمالي الأرباح';

  @override
  String get earned => 'تم كسبه';

  @override
  String get commission => 'الرسوم';

  @override
  String get net => 'الصافي';

  @override
  String get withdrawMoney => 'سحب الأموال';

  @override
  String get lastTransactions => 'العمليات الأخيرة';

  @override
  String get noTransactions => 'لا توجد عمليات بعد.';

  @override
  String get boughtChapter => 'اشترى فصلاً';

  @override
  String get withdrawalRequest => 'طلب سحب';

  @override
  String withdrawableAmount(double amount) {
    return 'المبلغ القابل للسحب: $amount ₺';
  }

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get iban => 'رقم الحساب المصرفي الدولي';

  @override
  String get amountTL => 'المبلغ';

  @override
  String get submitRequest => 'تقديم الطلب';

  @override
  String get requestReceived => 'تم استلام طلب السحب!';

  @override
  String get newFollower => 'متابع جديد 🎉';

  @override
  String get startedFollowingYou => 'بدأ بمتابعتك!';

  @override
  String get unfollow => 'إلغاء المتابعة';

  @override
  String get follow => 'متابعة';

  @override
  String get weeklyRank => 'التصنيف الأسبوعي';

  @override
  String youAreRanked(int rank) {
    return 'تصنيفك هو #$rank';
  }

  @override
  String get readingStats => 'إحصائيات القراءة';

  @override
  String get words => 'كلمات';

  @override
  String get books => 'كتب';

  @override
  String get points => 'نقاط';

  @override
  String get streak => 'سلسلة';

  @override
  String get badgeCollection => 'مجموعة الأوسمة';

  @override
  String get favGenres => 'الأنواع المفضلة';

  @override
  String get viewTable => 'عرض الجدول';

  @override
  String get stories => 'قصص';

  @override
  String get boards => 'لوحات';

  @override
  String get achievements => 'الإنجازات';

  @override
  String get about => 'حول';

  @override
  String get addNewPhoto => 'إضافة صورة جديدة';

  @override
  String get uploading => 'جاري التحميل...';

  @override
  String get boardEmpty => 'اللوحة فارغة';

  @override
  String get sharePhoto => 'مشاركة الصورة';

  @override
  String get writeDescription => 'اكتب وصفاً...';

  @override
  String get fastUploadStarted => 'بدأ الرفع السريع...';

  @override
  String get success => 'نجاح!';

  @override
  String get deletePhotoWarning => 'سيتم حذف هذه الصورة نهائياً.';

  @override
  String get photoDeleted => 'تم حذف الصورة.';

  @override
  String get wordHunter => 'صياد الكلمات';

  @override
  String get chapterBeast => 'وحش الفصول';

  @override
  String get masterWriter => 'الكاتب الماستر';

  @override
  String get wordWizard => 'ساحر الكلمات';

  @override
  String get commentator => 'المعلق';

  @override
  String get critic => 'الناقد';

  @override
  String get phenomenon => 'الظاهرة';

  @override
  String get explorer => 'المستكشف';

  @override
  String get streakCatcher => 'صائد السلاسل';

  @override
  String get librarian => 'أمين المكتبة';

  @override
  String noStoriesInCat(String category) {
    return 'لا توجد قصص في \'$category\'.';
  }

  @override
  String get messages => 'الرسائل';

  @override
  String get noMessagesYet => 'لا توجد رسائل بعد.';

  @override
  String get searchUser => 'البحث عن مستخدم...';

  @override
  String get userNotFound => 'المستخدم غير موجود';

  @override
  String get noChatHistory => 'قل مرحباً! 👋';

  @override
  String get photoMessage => '📷 صورة';

  @override
  String get writeMessage => 'إرسال رسالة';

  @override
  String get rooms => 'الغرف';

  @override
  String get pinnedMessages => 'الرسائل المثبتة';

  @override
  String slowModeHint(int count) {
    return 'الوضع البطيء نشط ($count ثانية)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'أرسل رسالة إلى $roomName...';
  }

  @override
  String get searchMessagesHint => 'البحث في الرسائل...';

  @override
  String get channelType => 'نوع القناة';

  @override
  String get generalChannel => 'عام (يمكن للجميع الكتابة)';

  @override
  String get announcementChannel => 'إعلانات (للمسؤولين فقط)';

  @override
  String get onlyAdminsCanPost => 'المسؤولون فقط يمكنهم النشر هنا.';

  @override
  String get channelName => 'اسم القناة';

  @override
  String get readingBuddy => 'زميل القراءة';

  @override
  String get matchModeClosed => 'وضع المطابقة مغلق';

  @override
  String get matchModeDesc =>
      'فعل نظام المطابقة للتعرف على أشخاص يقرأون نفس كتبك.';

  @override
  String get startMatching => 'ابدأ المطابقة';

  @override
  String get whoAreYouLookingFor => 'عن من تبحث؟';

  @override
  String get everyone => 'الجميع';

  @override
  String get matchFound => '🔥 مطابقة!';

  @override
  String matchedWith(String name) {
    return 'تطابقت مع $name!';
  }

  @override
  String get startChattingDesc => 'ابدأ الدردشة في شاشة الرسائل.';

  @override
  String get keepSwiping => 'استمر في السحب';

  @override
  String get writeMessageBtn => 'اكتب رسالة';

  @override
  String get noOneLeft => 'لم يتبق أحد للمطابقة.';

  @override
  String noOneInCat(String category) {
    return 'لم يتم العثور على أحد في $category.';
  }

  @override
  String get resetHistoryRetry => 'إعادة تعيين والمحاولة';

  @override
  String get sameBookReason => 'يقرأ نفس الكتاب 📖';

  @override
  String get commonInterestsReason => 'اهتمامات مشتركة 🎭';

  @override
  String get discoverNewReason => 'اكتشف شخصاً جديداً 👋';

  @override
  String get myLibrary => 'مكتبتي';

  @override
  String get downloads => 'التحميلات';

  @override
  String get libraryEmpty => 'مكتبتك فارغة.';

  @override
  String get downloadsEmpty => 'لا توجد قصص محملة.';

  @override
  String get deletingAllNotifications => 'جارٍ حذف جميع التنبيهات...';

  @override
  String get noNotificationsToDelete => 'لا توجد تنبيهات لحذفها.';

  @override
  String notificationsDeletedSuccess(int count) {
    return 'تم حذف $count تنبيه.';
  }

  @override
  String deleteError(String error) {
    return 'خطأ في الحذف: $error';
  }

  @override
  String get notifications => 'التنبيهات';

  @override
  String get deleteAllConfirm => 'حذف الكل';

  @override
  String get deleteAllWarning => 'هل أنت متأكد من حذف الكل؟';

  @override
  String get profileInfoMissing => 'معلومات الملف الشخصي ناقصة.';

  @override
  String get noNotifications => 'لا توجد تنبيهات بعد.';

  @override
  String get newChapterPrefix => 'فصل جديد: ';

  @override
  String get newInlineCommentTitle => 'تعليق نصي جديد 💬';

  @override
  String commentedOnSelection(String name) {
    return 'علق $name على اختيارك.';
  }

  @override
  String get deleteAccountWarning => 'سيتم حذف الحساب نهائياً بعد 30 يوماً.';

  @override
  String get continueBtn => 'متابعة';

  @override
  String get securityCheck => 'فحص أمني';

  @override
  String get enterPasswordConfirm => 'أدخل كلمة المرور للتأكيد.';

  @override
  String get verificationRequest => 'طلب توثيق';

  @override
  String get verificationRequestDesc => 'هل تطلب شارة التوثيق لحسابك؟';

  @override
  String get submitApplication => 'تقديم الطلب';

  @override
  String get applicationSent => 'تم إرسال الطلب!';

  @override
  String get verifiedAccount => 'حساب موثق';

  @override
  String get applicationUnderReview => 'الطلب تحت المراجعة';

  @override
  String get requestVerification => 'طلب توثيق';

  @override
  String get account => 'الحساب';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get codexStore => 'متجر كوديكس 💎';

  @override
  String get webPaymentNotSupported => 'الدفع غير مدعوم على الويب';

  @override
  String get useMobileForCoins => 'استخدم التطبيق لشراء العملات.';

  @override
  String get paymentFailed => 'فشلت عملية الدفع.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'نجاح! تم شحن $amount عملة.';
  }

  @override
  String get freeCoin => 'عملة مجانية';

  @override
  String get watchAdEarnCoin => 'شاهد إعلان واكسب عملة!';

  @override
  String get watch => 'مشاهدة';

  @override
  String get googlePlayPackages => 'حزم جوجل بلاي';

  @override
  String get appStorePackages => 'حزم آب ستور';

  @override
  String get productNotFound => 'المنتج غير موجود.';

  @override
  String get storeConnectionFailed => 'فشل الاتصال بالمتجر.';

  @override
  String get leaderboard => 'لوحة المتصدرين 🏆';

  @override
  String get metricWord => 'كلمات';

  @override
  String get metricRating => 'تقييم';

  @override
  String get metricFollower => 'متابعون';

  @override
  String shareImageText(String url) {
    return 'شاهد هذا على كوديكس: $url';
  }

  @override
  String get ended => 'انتهى';

  @override
  String get continueReadingBtn => 'متابعة القراءة';

  @override
  String get newMatchGreeting => 'قل مرحباً 👋';

  @override
  String get ongoing => 'مستمرة';

  @override
  String get newStory => 'قصة جديدة';

  @override
  String get categorySelectLabel => 'اختيار الفئة';

  @override
  String get youngAdult => 'شباب';

  @override
  String get newAdult => 'بالغين جدد';

  @override
  String get adult => 'بالغين';

  @override
  String get createStoryTitle => 'إنشاء قصة';

  @override
  String get createButton => 'إنشاء';

  @override
  String get coverSelect => 'اختيار الغلاف';

  @override
  String get pickCategory => 'اختر فئة';

  @override
  String get addCharacterLabel => 'إضافة شخصية';

  @override
  String get targetAudienceLabel => 'الجمهور المستهدف';

  @override
  String get descriptionIntroLabel => 'ملخص';

  @override
  String get aiIntroButton => 'كتابة بالذكاء الاصطناعي';

  @override
  String get introHint => 'قدم قصتك بإيجاز...';

  @override
  String get addTagLabel => 'إضافة وسم';

  @override
  String get copyrightsLabel => 'حقوق النشر';

  @override
  String get copyrightTypeLabel => 'نوع الحقوق';

  @override
  String get copyrightAcceptLabel => 'أوافق على القواعد.';

  @override
  String get searchHint => 'بحث عن كتب أو أوسمة...';

  @override
  String categorySearchHint(String categoryName) {
    return 'البحث في $categoryName...';
  }

  @override
  String get works => 'الأعمال';

  @override
  String get woman => 'امرأة';

  @override
  String get man => 'رجل';

  @override
  String get startChatting => 'ابدأ الدردشة';

  @override
  String get matchScreenTitle => 'شاشة المطابقة';

  @override
  String get filter => 'تصفية';

  @override
  String get noMatchesLeft => 'لم يتبق مطابقات';

  @override
  String noMatchesFilter(String gender) {
    return 'لا توجد مطابقات في فئة $gender';
  }

  @override
  String get resetHistory => 'إعادة تعيين السجل';

  @override
  String get notSpecified => 'غير محدد';

  @override
  String get catAction => 'أكشن';

  @override
  String get catSciFi => 'خيال علمي';

  @override
  String get catDystopia => 'ديستوبيا';

  @override
  String get catFantasy => 'فانتازيا';

  @override
  String get catTeen => 'شباب';

  @override
  String get catChickLit => 'أدب نسائي';

  @override
  String get catThriller => 'إثارة';

  @override
  String get catMystery => 'غموض';

  @override
  String get catHorror => 'رعب';

  @override
  String get catWerewolf => 'مستذئب';

  @override
  String get catNonFiction => 'واقعي';

  @override
  String get catHumor => 'فكاهة';

  @override
  String get catParanormal => 'خوارق';

  @override
  String get catRomance => 'رومانسية';

  @override
  String get catSpiritual => 'روحاني';

  @override
  String get catPoetry => 'شعر';

  @override
  String get catHistorical => 'تاريخي';

  @override
  String get catVampire => 'مصاص دماء';

  @override
  String get catLiterary => 'أدبي';

  @override
  String get catFanfic => 'فان فيكشن';

  @override
  String get catDrama => 'دراما';

  @override
  String get catFuturistic => 'مستقبلي';

  @override
  String get catClassics => 'كلاسيكيات';

  @override
  String get catBiography => 'سيرة ذاتية';

  @override
  String get catPhilosophy => 'فلسفة';

  @override
  String get catNovella => 'رواية قصيرة';

  @override
  String get cantStopReading => 'لن تتوقف عن القراءة';

  @override
  String get home => 'الرئيسية';

  @override
  String get explore => 'استكشاف';

  @override
  String get write => 'كتابة';

  @override
  String get library => 'المكتبة';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get writersOfTheWeek => 'كتاب الأسبوع';

  @override
  String get downloaded => 'محمل';

  @override
  String get emptyLibrary => 'مكتبتك فارغة.';

  @override
  String get emptyDownloads => 'لا توجد تحميلات.';

  @override
  String get sendTip => 'إرسال إكرامية';

  @override
  String get profileTitle => 'الملف الشخصي';

  @override
  String get followers => 'متابع';

  @override
  String get following => 'متابعة';

  @override
  String get readingLists => 'المجموعات';

  @override
  String get aboutMe => 'عني';

  @override
  String get joined => 'انضم في';

  @override
  String get logOut => 'تسجيل الخروج';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get noWorksYet => 'لا توجد أعمال منشورة.';

  @override
  String get noReadingLists => 'لا توجد قوائم قراءة.';

  @override
  String get editProfileTitle => 'تعديل الملف الشخصي';

  @override
  String get changeProfilePhoto => 'تغيير صورة الملف';

  @override
  String get changeCoverPhoto => 'تغيير صورة الغلاف';

  @override
  String get enterUsername => 'أدخل اسم المستخدم';

  @override
  String get bioHint => 'أخبرنا عن نفسك...';

  @override
  String get websiteHint => 'رابط الموقع';

  @override
  String get locationHint => 'المدينة، الدولة';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get profileUpdated => 'تم تحديث الملف الشخصي!';

  @override
  String get uploadingImage => 'جارٍ رفع الصورة...';

  @override
  String get imageUploadError => 'خطأ في رفع الصورة.';

  @override
  String get enterValidUrl => 'أدخل رابطاً صالحاً.';

  @override
  String get createdBoards => 'اللوحات المنشأة';

  @override
  String get earnedBadges => 'الأوسمة المكتسبة';

  @override
  String get totalPoints => 'إجمالي النقاط';

  @override
  String get userBio => 'سيرة المستخدم';

  @override
  String get noBadgesYet => 'لا توجد أوسمة بعد.';

  @override
  String get supportButton => 'دعم';

  @override
  String get sendGift => 'إرسال هدية';

  @override
  String get gift => 'هدية';

  @override
  String get supportConfirmTitle => 'دعم المؤلف';

  @override
  String get supportConfirmMsg => 'دعم هذه القصة بالعملات؟';

  @override
  String get giftSentThanks => 'شكراً لدعمك! 🎁';

  @override
  String get onlineStatus => 'متصل';

  @override
  String get offlineStatus => 'غير متصل';

  @override
  String get typingStatus => 'يكتب...';

  @override
  String lastSeen(String time) {
    return 'آخر ظهور: $time';
  }

  @override
  String get typeSomething => 'اكتب شيئاً...';

  @override
  String get deleteChatTitle => 'حذف الدردشة';

  @override
  String get deleteChatConfirm => 'سيتم حذف الدردشة نهائياً.';

  @override
  String get blockUserTitle => 'حظر المستخدم';

  @override
  String get blockUserConfirm => 'هل أنت متأكد من الحظر؟';

  @override
  String get muteNotifications => 'كتم التنبيهات';

  @override
  String get unmuteNotifications => 'إلغاء كتم التنبيهات';

  @override
  String get yesterday => 'أمس';

  @override
  String get audioMessage => 'رسالة صوتية';

  @override
  String get videoMessage => 'فيديو';

  @override
  String get fileMessage => 'ملف';

  @override
  String get markAllRead => 'تحديد الكل كمقروء';

  @override
  String get clearAll => 'مسح الكل';

  @override
  String get notificationSettings => 'إعدادات التنبيهات';

  @override
  String newFollowerNotif(String name) {
    return 'بدأ $name بمتابعتك.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return 'أعجب $name بقصتك: $storyTitle';
  }

  @override
  String commentedNotif(String name) {
    return 'علق $name على قصتك.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'فصل جديد في \"$storyTitle\"!';
  }

  @override
  String get systemMessage => 'رسالة نظام';

  @override
  String get earlier => 'سابقاً';

  @override
  String get newNotif => 'جديد';

  @override
  String get monthlyRank => 'التصنيف الشهري';

  @override
  String get allTimeRank => 'كل الوقت';

  @override
  String get topWriters => 'أفضل الكتاب';

  @override
  String get topReaders => 'أفضل القراء';

  @override
  String get rankColumn => 'الرتبة';

  @override
  String get scoreColumn => 'النتيجة';

  @override
  String get userColumn => 'المستخدم';

  @override
  String get retention => 'الاحتفاظ';

  @override
  String get audience => 'الجمهور';

  @override
  String get avgReadingTime => 'متوسط وقت القراءة';

  @override
  String get readerRetention => 'احتفاظ القراء';

  @override
  String get ageGroups => 'الفئات العمرية';

  @override
  String get dailyReadsTitle => 'القراءات اليومية';

  @override
  String get noDailyData => 'لا توجد بيانات يومية بعد.';

  @override
  String get dailyDataDesc => 'ستظهر الرسوم البيانية عند بدء القراءات.';

  @override
  String get noReadingData => 'لا توجد بيانات قراءة بعد.';

  @override
  String get readingDataDesc => 'ستظهر الرسوم البيانية مع تقدم القراء.';

  @override
  String get realReadingStats => 'أعداد القراءة الحقيقية للفصول';

  @override
  String get noAudienceData => 'بيانات الجمهور غير كافية.';

  @override
  String get audienceDataDesc => 'ستظهر البيانات مع نمو جمهورك.';

  @override
  String get writerSubscription => 'اشتراك الكاتب';

  @override
  String get subscribe => 'اشتراك';

  @override
  String get subscribed => 'مشترك';

  @override
  String subscriptionInfo(int amount) {
    return 'الاشتراك: $amount عملة / شهر';
  }

  @override
  String get subscribeConfirm => 'هل تريد الاشتراك؟';

  @override
  String subscribeDesc(String name, int amount) {
    return 'اشترك في $name مقابل $amount عملة.';
  }

  @override
  String get insufficientCoinsSub => 'الرصيد غير كافٍ، اذهب للمتجر؟';

  @override
  String get subscriptionSuccess => 'تم الاشتراك بنجاح!';

  @override
  String get subscriptionRevenue => 'إيرادات الاشتراك';

  @override
  String get shareQuote => 'مشاركة اقتباس';

  @override
  String get shareAsImage => 'مشاركة كصورة';

  @override
  String get shareOnInstagram => 'مشاركة';

  @override
  String quoteFromStory(String storyTitle) {
    return 'اقتباس من $storyTitle...';
  }

  @override
  String get codexOriginal => 'أصلي كوديكس';

  @override
  String get subscriptionApply => 'طلب تفعيل الاشتراك';

  @override
  String get subscriptionActive => 'الاشتراك نشط';

  @override
  String get subscriptionPending => 'الاشتراك قيد المراجعة';

  @override
  String get subscriptionDialogTitle => 'طلب اشتراك';

  @override
  String get subscriptionRequirementMsg =>
      'للحصول على دخل، يجب استيفاء الشروط:';

  @override
  String get subscriptionRequirement1 => 'كتاب واحد على الأقل';

  @override
  String get subscriptionRequirement2 => '10,000 قراءة';

  @override
  String get verificationRequirement3 => '1,000 متابع';

  @override
  String get verificationRequirementMsg =>
      'للتوثيق (الموجة الزرقاء)، يجب استيفاء:';

  @override
  String get verificationApply => 'طلب توثيق';

  @override
  String get verificationPending => 'التوثيق قيد المراجعة';

  @override
  String get verificationActive => 'حساب موثق';

  @override
  String get sendApplication => 'إرسال الطلب';

  @override
  String get cleanupFeatured => 'تنظيف السجلات غير الصالحة';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'تم تنظيف $count سجل.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'اشترك في $name!';
  }

  @override
  String get subscribeBenefit => 'احصل على محتوى حصري ودعم كاتبك.';

  @override
  String get startSubscription => 'بدء الاشتراك';

  @override
  String get searchPlaceholder => 'بحث عن كتاب أو مؤلف...';

  @override
  String get noResultsFound => 'لم يتم العثور على نتائج.';

  @override
  String get offlineSyncError => 'فشل مزامنة البيانات.';

  @override
  String get minWithdrawLimit => 'الحد الأدنى للسحب';

  @override
  String get minWithdrawLimitShort => 'أدنى سحب';

  @override
  String get insufficientLimit => 'الرصيد غير كافٍ';

  @override
  String get giftAndSales => 'هدايا ومبيعات الفصول';

  @override
  String get subscriptionEarnings => 'أرباح الاشتراكات';

  @override
  String get grossEarnings => 'إجمالي الأرباح:';

  @override
  String get deductionRate => 'معدل الخصم:';

  @override
  String get netEarnings => 'صافي الأرباح:';

  @override
  String get subscriptionIncome => 'دخل الاشتراك';

  @override
  String get chapterSaleIncome => 'دخل مبيعات الفصول';

  @override
  String get unknownReader => 'قارئ مجهول';

  @override
  String get globalPaymentInfo => 'معلومات الدفع العالمية';

  @override
  String get sponsoredAd => 'إعلان ممول';

  @override
  String get adDescription => 'احصل على بريميوم لإزالة الإعلانات!';

  @override
  String get lookNow => 'ألقِ نظرة';

  @override
  String crossedPathMsg(String roadName) {
    return 'تقاطعت الطرق في $roadName';
  }

  @override
  String get reportUser => 'الإبلاغ عن مستخدم';

  @override
  String get reportReasonDesc => 'حدد سبب الإبلاغ:';

  @override
  String get reason => 'السبب...';

  @override
  String get userUnblocked => 'تم إلغاء الحظر.';

  @override
  String get youBlockedThisUser => 'لقد حظرت هذا المستخدم.';

  @override
  String get editMessage => 'تعديل';

  @override
  String get deleteMessage => 'حذف الرسالة';

  @override
  String get replyMessage => 'رد';

  @override
  String get messageDeleted => 'تم حذف الرسالة';

  @override
  String get messageEdited => '(معدلة)';

  @override
  String get you => 'أنت';

  @override
  String get privacyPolicyTitle => 'سياسة الخصوصية';

  @override
  String get termsOfUseTitle => 'شروط الاستخدام';

  @override
  String get privacyPolicyContent => 'سياسة الخصوصية هنا...';

  @override
  String get termsOfUseContent => 'شروط الاستخدام هنا...';

  @override
  String get genreTraveler => 'مسافر الأنواع';

  @override
  String get marathonRunner => 'عداء الماراثون';

  @override
  String get speedReader => 'القارئ السريع';

  @override
  String get libraryWorm => 'دودة الكتب';

  @override
  String get loyalReader => 'القارئ الوفي';

  @override
  String get consistencyKing => 'ملك الاستمرارية';

  @override
  String get bestSeller => 'الأكثر مبيعاً';

  @override
  String get lordOfWords => 'سيد الكلمات';

  @override
  String get firstStep => 'الخطوة الأولى';

  @override
  String get sharer => 'المشارك';

  @override
  String get patron => 'الراعي';

  @override
  String get founder => 'عضو مؤسس';

  @override
  String get level => 'المستوى';

  @override
  String get locked => 'مقفل';

  @override
  String get writersOfTheDay => 'كتاب اليوم';

  @override
  String get noCommentsYet => 'لا توجد تعليقات بعد.';

  @override
  String get storyWorld => 'عالم القصة';

  @override
  String get exploreStoryWorld => 'استكشف عالم القصة';

  @override
  String get worldAndGlossary => 'العالم والقاموس';

  @override
  String get timeline => 'الخط الزمني';

  @override
  String get addCharacter => 'إضافة شخصية';

  @override
  String get editCharacter => 'تعديل الشخصية';

  @override
  String get charNameLabel => 'الاسم';

  @override
  String get charRoleLabel => 'الدور';

  @override
  String get charDescLabel => 'الصفات';

  @override
  String get noCharactersYet => 'لا توجد شخصيات بعد.';

  @override
  String get unnamed => 'بدون اسم';

  @override
  String get newEntry => 'إدخال جديد';

  @override
  String get termNameLabel => 'المصطلح/الاسم';

  @override
  String get descriptionLabel => 'الوصف';

  @override
  String get typeLocation => 'الموقع';

  @override
  String get typeTerm => 'مصطلح';

  @override
  String get typeLocationLabel => 'موقع';

  @override
  String get typeTermLabel => 'شرط';

  @override
  String get typeItem => 'عنصر';

  @override
  String get typeMagic => 'سحر';

  @override
  String get noDescription => 'لا يوجد وصف.';

  @override
  String get addEvent => 'إضافة حدث';

  @override
  String get eventHint => 'ما هو الحدث؟';

  @override
  String get addToPlaylist => 'إضافة للقائمة';

  @override
  String get createPlaylist => 'إنشاء قائمة';

  @override
  String get playlistNameHint => 'اسم القائمة';

  @override
  String get noPlaylists => 'لا توجد قوائم لديك.';

  @override
  String get noPublicPlaylists => 'لا توجد قوائم عامة.';

  @override
  String get addedToPlaylist => 'تمت الإضافة للقائمة';

  @override
  String get removedFromPlaylist => 'تمت الإزالة من القائمة';

  @override
  String get deletePlaylistQuestion => 'هل أنت متأكد من حذف القائمة؟';

  @override
  String get discussionTitle => 'مناقشة';

  @override
  String get discussionPlaceholder => 'شارك أفكارك...';

  @override
  String get globalFeed => 'استكشاف';

  @override
  String get followingFeed => 'المتابعة';

  @override
  String get repost => 'إعادة نشر';

  @override
  String get reply => 'رد';

  @override
  String get loadMore => 'المزيد';

  @override
  String characterLimit(int count) {
    return 'المتبقي: $count';
  }

  @override
  String get reposted => 'تمت إعادة النشر';

  @override
  String get discussionDetailTitle => 'تفاصيل المناقشة';

  @override
  String get discussionDeleted => 'المناقشة محذوفة.';

  @override
  String get commentsTitle => 'التعليقات';

  @override
  String get noComments => 'لا توجد تعليقات بعد.';

  @override
  String get writeComment => 'اكتب تعليقاً...';

  @override
  String replyingTo(String userName) {
    return 'الرد على $userName';
  }

  @override
  String get hintReply => 'اكتب رداً...';

  @override
  String get hintComment => 'اكتب تعليقاً...';

  @override
  String get selectStory => 'اختر القصة';

  @override
  String get searchBook => 'البحث عن كتاب...';

  @override
  String get noResults => 'لا توجد نتائج.';

  @override
  String get anonymous => 'مجهول';

  @override
  String get emptyFollowing => 'خلاصة المتابعة فارغة.';

  @override
  String get quoteShared => 'تم مشاركة الاقتباس!';

  @override
  String get quote => 'اقتباس';

  @override
  String get quoteSubtitle => 'مشاركة مع تعليق';

  @override
  String get reportReason => 'سبب الإبلاغ...';

  @override
  String get writeSomething => 'اكتب شيئاً...';

  @override
  String get authorLabel => 'المؤلف';

  @override
  String get readButton => 'اقرأ';

  @override
  String shareText(String content) {
    return '$content \n\nتمت المشاركة عبر كوديكس.';
  }

  @override
  String get timeJustNow => 'الآن';

  @override
  String timeMinutes(int count) {
    return 'قبل $count دقيقة';
  }

  @override
  String timeHours(int count) {
    return 'قبل $count ساعة';
  }

  @override
  String timeDays(int count) {
    return 'قبل $count يوم';
  }

  @override
  String get popularSearches => 'البحث الشائع';

  @override
  String get discussionsTab => 'مناقشات';

  @override
  String get booksTab => 'كتب';

  @override
  String get noDiscussionFound => 'لم يتم العثور على مناقشات.';

  @override
  String get incomeSection => 'الدخل والطلبات';

  @override
  String get blockUser => 'المستخدمون المحظورون';

  @override
  String get noBlockedUsers => 'لا يوجد مستخدمون محظورون.';

  @override
  String get unblockSuccess => 'تم إلغاء الحظر.';

  @override
  String get userBlocked => 'المستخدم محظور';

  @override
  String get reportSent => 'تم إرسال الإبلاغ.';

  @override
  String get userBlockedDescription => 'لقد حظرت هذا المستخدم ولن ترى محتواه.';

  @override
  String get unblockUserCapital => 'إلغاء الحظر';

  @override
  String get addToList => 'إضافة للقائمة';

  @override
  String get createNewList => 'إنشاء قائمة جديدة';

  @override
  String get listNameHint => 'اسم القائمة';

  @override
  String get noListsYet => 'لا توجد قوائم بعد.';

  @override
  String get untitledList => 'قائمة بدون عنوان';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get noTrendingTags => 'لا توجد اتجاهات بعد';

  @override
  String get quickSearch => 'بحث سريع';

  @override
  String get trendingTitle => 'رائج لك';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get passwordsDoNotMatch => 'كلمات المرور غير متطابقة.';

  @override
  String get usernameAlreadyExists => 'اسم المستخدم مأخوذ.';

  @override
  String get googleAccountRestored => 'تم استعادة الحساب بنجاح.';

  @override
  String get ageRequiredForGoogle => 'اختر تاريخ الميلاد للمتابعة.';

  @override
  String get emailAlreadyInUse => 'البريد مستخدم بالفعل.';

  @override
  String get weakPassword => 'كلمة المرور ضعيفة جداً.';

  @override
  String get passwordWrong => 'كلمة المرور خاطئة.';

  @override
  String get logoutConfirmation => 'هل أنت متأكد من تسجيل الخروج؟';

  @override
  String get pioneerBadge => 'الرائد';

  @override
  String get pioneerBadgeDesc => 'عضو مبكر في كوديكس';

  @override
  String registrationRank(int rank) {
    return 'ترتيب التسجيل: $rank';
  }

  @override
  String get verifiedBadge => 'موثق';

  @override
  String get verifiedBadgeDesc => 'مؤلف موثق';

  @override
  String get wordHunterDesc => 'عثر على 10,000 كلمة';

  @override
  String get chapterBeastDesc => 'قرأ 50 فصلاً';

  @override
  String get genreTravelerDesc => 'قرأ في 5 أنواع مختلفة';

  @override
  String get marathonRunnerDesc => 'قراءة مستمرة لـ 3 ساعات';

  @override
  String get speedReaderDesc => 'أنهى كتاباً في يوم واحد';

  @override
  String get libraryWormDesc => 'أضاف 20 كتاباً للمكتبة';

  @override
  String get loyalReaderDesc => 'سجل دخول لـ 7 أيام متتالية';

  @override
  String get consistencyKingDesc => 'كتب يومياً لمدة شهر';

  @override
  String get bestSellerDesc => 'وصل لـ 1,000 قارئ';

  @override
  String get lordOfWordsDesc => 'كتب أكثر من 100,000 كلمة';

  @override
  String get firstStepDesc => 'نشر قصته الأولى';

  @override
  String get sharerDesc => 'شارك 10 قصص مع الأصدقاء';

  @override
  String get patronDesc => 'دعم مؤلفاً بالعملات';

  @override
  String get founderDesc => 'من أول 100 عضو';

  @override
  String get like => 'إعجاب';

  @override
  String get nope => 'تخطي';

  @override
  String get superLike => 'إعجاب فائق';

  @override
  String get swipeLimitReached => 'تم الوصول لحد السحب اليومي!';

  @override
  String get hour => 'ساعة';

  @override
  String get minute => 'دقيقة';

  @override
  String get second => 'ثانية';

  @override
  String get charImageLabel => 'صورة الشخصية';

  @override
  String get editEntry => 'تعديل القيد';

  @override
  String get type => 'النوع';

  @override
  String get noEntriesYet => 'لا توجد قيود بعد.';

  @override
  String get editEvent => 'تعديل الحدث';

  @override
  String get noEventsYet => 'لا توجد أحداث بعد.';

  @override
  String get search => 'بحث';

  @override
  String get matureContentInfo => 'هل تحتوي هذه القصة على محتوى للبالغين؟';

  @override
  String get freeChaptersCount => 'عدد الفصول المجانية';

  @override
  String get storyTitleHint => 'عنوان القصة...';

  @override
  String get freeChaptersCountLabel => 'عدد الفصول المجانية';

  @override
  String get storySummaryHint => 'ملخص القصة...';

  @override
  String get trending => 'رائج';

  @override
  String get newLabel => 'جديد';

  @override
  String get mostPopularWork => 'العمل الأكثر شهرة';

  @override
  String get joinedAt => 'تاريخ الانضمام';

  @override
  String get socialMedia => 'وسائل التواصل الاجتماعي';

  @override
  String get months => 'شهور';

  @override
  String get paymentMethodInfo => 'معلومات طريقة الدفع';

  @override
  String get paymentMethodHint => 'اختر طريقة الدفع';

  @override
  String get systemDeduction => 'خصم النظام';

  @override
  String get popularFeed => 'الخلاصة الشائعة';

  @override
  String get discussionSearchHint => 'بحث...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عرض $count ردود',
      one: 'عرض رد واحد',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قصص',
      one: 'قصة واحدة',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'شاهد قائمة \'$name\'! تحتوي على $count قصص.';
  }

  @override
  String get sharePost => 'مشاركة';

  @override
  String get noDiscussions => 'هدوء هنا، اكسر الصمت!';

  @override
  String get social => 'اجتماعي';

  @override
  String get system => 'النظام';

  @override
  String get notificationsTitle => 'التنبيهات';

  @override
  String get unblockUser => 'إلغاء الحظر';

  @override
  String get charactersLabel => 'الشخصيات';

  @override
  String get today => 'اليوم';

  @override
  String get startDiscussion => 'بدء مناقشة';

  @override
  String get reportPost => 'إبلاغ عن المنشور';

  @override
  String get legalSection => 'قانوني';

  @override
  String get noTrending => 'لا توجد اتجاهات';

  @override
  String get amount => 'المبلغ';

  @override
  String get invalidFeaturedCleared => 'تم تنظيف السجلات غير الصالحة.';

  @override
  String get blockConfirmation => 'هل أنت متأكد من حظر هذا المستخدم؟';

  @override
  String get recommendationsForYou => 'توصيات لك';

  @override
  String get noRecommendations => 'لا توجد توصيات حالياً.';

  @override
  String get noStoriesFound => 'لم يتم العثور على قصص.';

  @override
  String get users => 'المستخدمون';

  @override
  String get searchForUsers => 'اكتب للبحث عن مستخدمين...';

  @override
  String get noUsersFound => 'لم يتم العثور على مستخدمين.';

  @override
  String get requests => 'الطلبات';

  @override
  String get matches => 'المطابقات';

  @override
  String get noMatchesYet => 'لا توجد مطابقات بعد.';

  @override
  String get selected => 'مختار';

  @override
  String get mostLikedChapter => 'الفصل الأكثر إعجاباً';

  @override
  String get cantMessage => 'لا يمكنك إرسال رسالة';

  @override
  String get copy => 'نسخ';

  @override
  String get addSection => 'إضافة قسم';

  @override
  String get popularTags => 'الأوسمة الشائعة';

  @override
  String get writerStats => 'إحصائيات الكاتب';

  @override
  String get mustLogin => 'يجب تسجيل الدخول';

  @override
  String get readyToExploreWorld => 'مستعد لاستكشاف عوالم جديدة؟';

  @override
  String get viewWorld => 'عرض العالم';

  @override
  String get resume => 'استئناف';

  @override
  String get finish => 'إنهاء';

  @override
  String get tags => 'أوسمة';

  @override
  String get adultContentWarning => 'تحذير محتوى للبالغين (+18)';

  @override
  String get freeChapters => 'فصول مجانية';

  @override
  String get codexPremium => 'كوديكس بريميوم';

  @override
  String get proLabel => 'برو';

  @override
  String get user => 'مستخدم';

  @override
  String get photoSent => '📸 أرسل صورة';

  @override
  String get photoMessage2 => '📸 صورة';

  @override
  String get contentLoadError => 'خطأ في تحميل المحتوى.';

  @override
  String get paymentError => 'خطأ في الدفع';

  @override
  String get errorGeneric => 'خطأ';

  @override
  String get storyLanguage => 'لغة القصة';

  @override
  String get contentLanguagePref => 'تفضيل لغة المحتوى';

  @override
  String get contentLangDesc => 'بأي لغة تريد عرض القصص؟';

  @override
  String get contentSection => 'المحتوى';

  @override
  String get chinese => 'الصينية';

  @override
  String get hindi => 'الهندية';

  @override
  String get portuguese => 'البرتغالية';

  @override
  String get japanese => 'اليابانية';

  @override
  String get arabic => 'العربية';

  @override
  String get korean => 'الكورية';

  @override
  String get sendFeedback => 'إرسال رسالة';

  @override
  String get feedbackPlaceholder => 'اكتب الخطأ أو الاقتراح...';

  @override
  String get feedbackSent => 'تم إرسال رسالتك!';

  @override
  String get noFeedback => 'لا توجد رسائل.';

  @override
  String get writeReply => 'اكتب ردك...';

  @override
  String get replySent => 'تم إرسال الرد!';

  @override
  String get systemAndFeedback => 'النظام';

  @override
  String get signature => 'التوقيع';

  @override
  String get codexTeam => 'فريق كوديكس';

  @override
  String get feedbackTitle => 'التعليقات';

  @override
  String get feedbackSubtitle => 'نحب سماع أفكارك!';

  @override
  String get feedbackHint => 'اكتب تعليقاتك هنا...';

  @override
  String get feedbackError => 'فشل الإرسال، حاول لاحقاً.';

  @override
  String get feedbackTypeLabel => 'نوع التعليق';

  @override
  String get bugReport => 'تقرير خطأ';

  @override
  String get featureRequest => 'طلب ميزة';

  @override
  String get generalFeedback => 'تعليق عام';

  @override
  String get selectFeedbackType => 'اختر نوع التعليق';

  @override
  String get feedbackTypeRequired => 'النوع مطلوب.';

  @override
  String get yourMessage => 'رسالتك';

  @override
  String get adminReply => 'رد المسؤول';

  @override
  String get waitingForReply => 'في انتظار الرد...';

  @override
  String get updateAvailableTitle => 'تحديث جديد متاح!';

  @override
  String get updateAvailableDesc => 'حمل التحديث للحصول على مميزات جديدة.';

  @override
  String get updateRequiredDesc => 'يجب تثبيت التحديث للمتابعة.';

  @override
  String get updateNowButton => 'تحديث الآن';

  @override
  String get updateLaterButton => 'لاحقاً';

  @override
  String get updateRequiredWarning => 'التحديث إلزامي';

  @override
  String get tutorialHomeWalletTitle => 'المحفظة والمتجر';

  @override
  String get tutorialHomeWalletDesc => 'شاهد رصيدك واشترِ عملات من هنا.';

  @override
  String get tutorialHomeNotificationsTitle => 'التنبيهات';

  @override
  String get tutorialHomeNotificationsDesc => 'كن على علم بجديد قصصك ومتابعيك.';

  @override
  String get tutorialHomeChatTitle => 'الرسائل';

  @override
  String get tutorialHomeChatDesc => 'راسل الكتاب والقراء الآخرين.';

  @override
  String get tutorialHomeForumTitle => 'المنتدى';

  @override
  String get tutorialHomeForumDesc => 'تفاعل مع المجتمع وناقش المواضيع.';

  @override
  String get tutorialHomeWriteTitle => 'كتابة قصة';

  @override
  String get tutorialHomeWriteDesc => 'أنشئ قصتك الخاصة وشاركها.';

  @override
  String get tutorialHomeProfileTitle => 'الملف الشخصي';

  @override
  String get tutorialHomeProfileDesc => 'إدارة قصصك وإعداداتك.';

  @override
  String get tutorialHomeMatchTitle => 'مطابقة المؤلف';

  @override
  String get tutorialHomeMatchDesc => 'اكتشف مؤلفين جدد وطابق معهم.';

  @override
  String get tutorialChatNewMsgTitle => 'رسالة جديدة';

  @override
  String get tutorialChatNewMsgDesc => 'ابدأ محادثة جديدة.';

  @override
  String get tutorialChatSearchTitle => 'بحث';

  @override
  String get tutorialChatSearchDesc => 'بحث في محادثاتك.';

  @override
  String get tutorialProfileEditTitle => 'تعديل الملف الشخصي';

  @override
  String get tutorialProfileEditDesc => 'تحديث سيرتك وصورك الشخصية.';

  @override
  String get tutorialProfileSettingsTitle => 'الإعدادات';

  @override
  String get tutorialProfileSettingsDesc => 'ضبط الخصوصية والمظهر.';

  @override
  String get tutorialSearchTitle => 'بحث شامل';

  @override
  String get tutorialSearchDesc => 'بحث بالاسم أو الكاتب أو الوسم.';

  @override
  String get tutorialSearchCategoriesTitle => 'الفئات';

  @override
  String get tutorialSearchCategoriesDesc => 'تصفية القصص حسب الأنواع.';

  @override
  String get tutorialDiscussionTitle => 'مواضيع النقاش';

  @override
  String get tutorialDiscussionDesc => 'شاهد التفاعلات الجارية في المجتمع.';

  @override
  String get tutorialDiscussionAddTitle => 'بدء نقاش';

  @override
  String get tutorialDiscussionAddDesc => 'ابدأ موضوع نقاش خاص بك.';

  @override
  String get tutorialCoinPackagesTitle => 'حزم العملات';

  @override
  String get tutorialCoinPackagesDesc => 'احصل على عملات لدعم الكتاب.';

  @override
  String get tutorialCoinFreeTitle => 'عملات مجانية';

  @override
  String get tutorialCoinFreeDesc => 'شاهد إعلانات واكسب عملات.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'فلاتر التصنيف';

  @override
  String get tutorialLeaderboardFiltersDesc => 'الأفضل أسبوعياً أو شهرياً.';

  @override
  String get tutorialLeaderboardListTitle => 'المنصة';

  @override
  String get tutorialLeaderboardListDesc => 'اكتشف القصص الأكثر شهرة.';

  @override
  String get tutorialCreateStoryCoverTitle => 'غلاف القصة';

  @override
  String get tutorialCreateStoryCoverDesc => 'ارفع صورة غلاف جذابة.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'تفاصيل القصة';

  @override
  String get tutorialCreateStoryDetailsDesc => 'حدد العنوان والملخص والنوع.';

  @override
  String get tutorialWriteStatsTitle => 'إحصائيات الكاتب';

  @override
  String get tutorialWriteStatsDesc => 'تتبع القراءات والإعجابات والمتابعين.';

  @override
  String get tutorialWriteCreateTitle => 'إنشاء قصة جديدة';

  @override
  String get tutorialWriteCreateDesc => 'ابدأ كتابة قصة جديدة الآن.';

  @override
  String get tutorialReadingSettingsTitle => 'إعدادات المظهر';

  @override
  String get tutorialReadingSettingsDesc =>
      'تعديل الخط واللون للقراءة المريحة.';

  @override
  String get tutorialReadingTtsTitle => 'القراءة الصوتية';

  @override
  String get tutorialReadingTtsDesc => 'استمع للقصة بدلاً من قراءتها.';

  @override
  String get tutorialReadingLikeTitle => 'أعجب وعلق';

  @override
  String get tutorialReadingLikeDesc => 'ادعم الكاتب برأيك وإعجابك.';

  @override
  String get tutorialMatchCardTitle => 'بطاقات المؤلف';

  @override
  String get tutorialMatchCardDesc => 'شاهد الملفات الشخصية للمؤلفين.';

  @override
  String get tutorialMatchLikeTitle => 'إعجاب';

  @override
  String get tutorialMatchLikeDesc => 'اسحب لليمين للإعجاب.';

  @override
  String get tutorialMatchDislikeTitle => 'تخطي';

  @override
  String get tutorialMatchDislikeDesc => 'اسحب لليسار للتخطي.';

  @override
  String get tutorialMatchSuperLikeTitle => 'سوبر لايك';

  @override
  String get tutorialMatchSuperLikeDesc => 'لفت الانتباه بإعجاب فائق.';

  @override
  String get tutorialSkip => 'تخطي';

  @override
  String get tutorialContinueReadingTitle => 'متابعة القراءة';

  @override
  String get tutorialContinueReadingDesc => 'أكمل من حيث توقفت.';

  @override
  String get tutorialStoryCardsTitle => 'بطاقات القصص';

  @override
  String get tutorialStoryCardsDesc => 'اضغط للبدء أو رؤية التفاصيل.';

  @override
  String get tutorialLibraryTitle => 'مكتبتك';

  @override
  String get tutorialLibraryDesc => 'الوصول السريع لقصصك المحفوظة.';

  @override
  String get tutorialMenuSettingsTitle => 'القائمة';

  @override
  String get tutorialMenuSettingsDesc => 'الإعدادات، الثيمات، ولوحة الصدارة.';

  @override
  String get tutorialWelcomeTitle => 'مرحباً بك في كوديكس!';

  @override
  String get tutorialWelcomeDesc => 'دعنا نأخذك في جولة سريعة.';

  @override
  String get totalLabel => 'إجمالي';

  @override
  String get reactionsLabel => 'التفاعلات';

  @override
  String get voiceNotesLabel => 'ملاحظات صوتية';

  @override
  String get recordLabel => 'تسجيل';

  @override
  String get noVoiceNotes => 'لا توجد ملاحظات صوتية بعد';

  @override
  String get firstVoiceNotePrompt => 'كن أول من يترك ملاحظة صوتية!';

  @override
  String get microphonePermissionRequired => 'مطلوب إذن الميكروفون';

  @override
  String get saveVoiceNote => 'حفظ الملاحظة';

  @override
  String paragraphRecordingLabel(int index) {
    return 'تسجيل صوتي للفقرة $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'الحد الأقصى $time';
  }

  @override
  String get startRecordingPrompt => 'اضغط للتسجيل';

  @override
  String get voiceNoteUploadError => 'فشل تحميل الملاحظة';

  @override
  String get report => 'إبلاغ';

  @override
  String get podcastStudio => 'استوديو البودكاست';

  @override
  String get soundEffects => 'مؤثرات صوتية';

  @override
  String get startNarrationPrompt => 'اضغط لبدء سرد الفصل';

  @override
  String get narrationUploading => 'جاري التحميل...';

  @override
  String get narrationUploadSuccess => 'تم التحميل بنجاح!';

  @override
  String get narrationUploadError => 'فشل التحميل';

  @override
  String get selectNarration => 'اختر السرد';

  @override
  String narratorLabel(String name) {
    return 'رواية: $name';
  }

  @override
  String get noNarrations => 'لا توجد تسجيلات بعد';

  @override
  String get firstNarrationPrompt => 'سجل أول كتاب صوتي!';

  @override
  String get pendingNarrationsEmpty => 'لا توجد سرديات معلقة';

  @override
  String get approve => 'موافقة';

  @override
  String get nowPlaying => 'قيد التشغيل الآن';

  @override
  String get sleepTimer => 'مؤقت النوم';

  @override
  String minutesLabel(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String get endOfChapter => 'عند نهاية الفصل';

  @override
  String stopAfterMinutes(int minutes) {
    return 'سيتوقف بعد $minutes دقيقة';
  }

  @override
  String get newAudioChapter => 'فصل صوتي جديد';

  @override
  String get editAudioChapter => 'تعديل الفصل';

  @override
  String get recordingStatusLabel => 'جاري التسجيل...';

  @override
  String get recordingCompleteLabel => 'اكتمل التسجيل';

  @override
  String get rerecordLabel => 'إعادة التسجيل';

  @override
  String get readyToRecordLabel => 'جاهز للتسجيل';

  @override
  String get startRecordingActionLabel => 'اضغط لبدء التسجيل';

  @override
  String get storyFormat => 'تنسيق القصة';

  @override
  String get writtenStory => 'قصة مكتوبة';

  @override
  String get writeText => 'كتابة نصية';

  @override
  String get audioStory => 'قصة صوتية';

  @override
  String get recordAudio => 'سجل صوتياً';

  @override
  String get audioStoryInfo => 'في الوضع الصوتي، تسجل صوتك لكل فصل.';

  @override
  String get effectRain => 'مطر';

  @override
  String get effectThunder => 'رعد';

  @override
  String get effectWind => 'رياح';

  @override
  String get effectFire => 'نار';

  @override
  String get effectOcean => 'أمواج';

  @override
  String get effectBirds => 'عصافير';

  @override
  String get effectFootsteps => 'خطوات';

  @override
  String get effectDoor => 'باب';

  @override
  String get effectKnock => 'طرق';

  @override
  String get effectGlass => 'زجاج';

  @override
  String get effectSuspense => 'تشويق';

  @override
  String get effectRomantic => 'رومانسي';

  @override
  String get effectHappy => 'سعيد';

  @override
  String get effectSad => 'حزين';

  @override
  String get effectHorror => 'رعب';

  @override
  String get effectCrowd => 'جمهور';

  @override
  String get effectCity => 'مدينة';

  @override
  String get effectForest => 'غابة';

  @override
  String get anonymousLabel => 'مجهول';

  @override
  String get categoryNature => 'طبيعة';

  @override
  String get categoryAction => 'أكشن';

  @override
  String get categoryMusic => 'موسيقى';

  @override
  String get categoryAmbience => 'أجواء';

  @override
  String get pleaseEnterChapterTitle => 'أدخل عنوان الفصل';

  @override
  String get pleaseRecordAudio => 'يرجى تسجيل الصوت';

  @override
  String get paragraph => 'فقرة';

  @override
  String get noPendingNarrations => 'لا توجد تسجيلات معلقة';

  @override
  String effectsCount(int count) {
    return '$count مؤثرات';
  }

  @override
  String get studioGain => 'الكسب';

  @override
  String get studioReverb => 'الصدى';

  @override
  String get studioNoiseReduction => 'تقليل الضوضاء';

  @override
  String get micSettings => 'إعدادات الميكروفون';

  @override
  String get waveform => 'شكل الموجة';

  @override
  String get fromYourVoice => 'من صوتك';

  @override
  String get listenNow => 'استمع الآن';

  @override
  String get minutes => 'دقائق';

  @override
  String get effectPiano => 'بيانو';

  @override
  String get speed => 'السرعة';

  @override
  String get likeVerb => 'إعجاب';

  @override
  String get studioRecording => 'جاري التسجيل';

  @override
  String get studioPaused => 'متوقف مؤقتاً';

  @override
  String get studioResume => 'استئناف';

  @override
  String get studioStop => 'إيقاف';

  @override
  String get studioTrimStart => 'قص البداية';

  @override
  String get studioTrimEnd => 'قص النهاية';

  @override
  String get studioDeleteSegment => 'حذف مقطع';

  @override
  String get studioNoiseRemoval => 'إزالة الضوضاء';

  @override
  String get studioAudioCleaning => 'تنظيف الصوت';

  @override
  String get studioEffectsLibrary => 'مكتبة المؤثرات';

  @override
  String get authorNote => 'ملاحظة المؤلف';

  @override
  String get listenAuthorNote => 'استمع لملاحظة المؤلف';

  @override
  String get addToCollection => 'إضافة للمجموعة';

  @override
  String get createCollection => 'إنشاء مجموعة';

  @override
  String get collectionName => 'اسم المجموعة';

  @override
  String get myCollections => 'مجموعاتي';

  @override
  String get readyToRecord => 'جاهز للتسجيل';

  @override
  String get script => 'النص';

  @override
  String get autoScroll => 'تمرير تلقائي';

  @override
  String get discardRecordingTitle => 'حذف التسجيل؟';

  @override
  String get discardRecordingDesc => 'سيتم حذف التسجيل الحالي.';

  @override
  String get uploadSuccess => 'تم الرفع بنجاح!';

  @override
  String uploadFailed(String error) {
    return 'فشل الرفع: $error';
  }

  @override
  String get narrationPublishedTitle => 'تم نشر السرد!';

  @override
  String get narrationPublishedDesc => 'سردك متاح الآن للقراء.';

  @override
  String get micPermissionRequired => 'إذن الميكروفون مطلوب';

  @override
  String get giftLabel => 'هدية';

  @override
  String get bookmark => 'إشارة مرجعية';

  @override
  String get bookmarkAdded => 'تمت الإضافة';

  @override
  String get bookmarkRemoved => 'تمت الإزالة';

  @override
  String get selectGift => 'اختر هدية';

  @override
  String giftSent(String name) {
    return 'تم إرسال الهدية!';
  }

  @override
  String get premiumListening => 'استماع بريميوم';

  @override
  String get noCollectionsYet => 'لا توجد مجموعات بعد.';

  @override
  String get createFirstCollection => 'أنشئ مجموعتك الأولى!';

  @override
  String storiesCount(int count) {
    return '$count قصص';
  }

  @override
  String get addedToCollection => 'تمت الإضافة';

  @override
  String get removedFromCollection => 'تمت الإزالة';

  @override
  String get reviewRecording => 'مراجعة التسجيل';

  @override
  String get rerecord => 'إعادة التسجيل';

  @override
  String get exitRecordingTitle => 'التسجيل قيد التقدم';

  @override
  String get exitRecordingMessage => 'ستفقد التسجيل إذا خرجت. هل أنت متأكد؟';

  @override
  String get effectAdded => 'تمت إضافة المؤثر';

  @override
  String get cutRegions => 'المناطق المقصوصة';

  @override
  String get recording => 'تسجيل';

  @override
  String get ready => 'جاهز';

  @override
  String get voiceNote => 'ملاحظة صوتية';

  @override
  String get ecoCancellation => 'إلغاء الصدى';

  @override
  String get audioCompression => 'ضغط الصوت';

  @override
  String get scriptReading => 'قراءة';

  @override
  String get scriptWriting => 'كتابة';

  @override
  String get scriptWritingHint => 'اكتب النص الذي سيتابعه المستمعون.';

  @override
  String get enterScriptHint => 'اكتب نص القصة هنا...';

  @override
  String get audioEditor => 'محرر الصوت';

  @override
  String get trimAudio => 'قص';

  @override
  String get audioEffects => 'مؤثرات صوتية';

  @override
  String get fadeEffects => 'تلاشي';

  @override
  String get backgroundMusic => 'موسيقى خلفية';

  @override
  String get noiseReduction => 'تقليل الضوضاء';

  @override
  String get bassBoost => 'تضخيم الباس';

  @override
  String get reverb => 'الصدى';

  @override
  String get duration => 'المدة';

  @override
  String get applyChanges => 'تطبيق التغييرات';

  @override
  String get bgMusicRain => 'مطر';

  @override
  String get bgMusicForest => 'غابة';

  @override
  String get bgMusicPiano => 'بيانو';

  @override
  String get bgMusicLofi => 'لوفي';

  @override
  String get bgMusicOcean => 'محيط';

  @override
  String get bgMusicCafe => 'مقهى';

  @override
  String get equalizer => 'معادل الصوت';

  @override
  String get bass => 'باس';

  @override
  String get treble => 'تربل';

  @override
  String get reset => 'إعادة تعيين';

  @override
  String get addBookmark => 'إضافة إشارة';

  @override
  String get bookmarks => 'إشارات مرجعية';

  @override
  String get noBookmarks => 'لا توجد إشارات.';

  @override
  String get downloadForOffline => 'تحميل للاستماع بدون إنترنت';

  @override
  String get downloading => 'جاري التحميل...';

  @override
  String get deleteDownload => 'حذف التحميل';

  @override
  String get deleteDownloadConfirm => 'هل تريد حذف الملف؟';

  @override
  String get shareAtTime => 'مشاركة عند هذا الوقت';

  @override
  String get searchWord => 'بحث في القاموس';

  @override
  String get chapterTitle => 'عنوان الفصل';

  @override
  String get apply => 'تطبيق';

  @override
  String get maxDistance => 'أقصى مسافة';

  @override
  String get defaultUserName => 'مستخدم';

  @override
  String get insufficientCoinsForSuperLike => 'العملات غير كافية للسوبر لايك!';

  @override
  String get km => 'كم';

  @override
  String get storyNotFound => 'القصة غير موجودة';

  @override
  String get continueListening => 'متابعة الاستماع';

  @override
  String get continueReadingPrefix => 'من حيث توقفت: ';

  @override
  String get startListening => 'ابدأ الاستماع';

  @override
  String get minutesAbbr => 'د';

  @override
  String get audioNote => 'ملاحظة صوتية';

  @override
  String get commentAction => 'تعليق';

  @override
  String get commentNotificationTitle => 'تعليق جديد على قصتك!';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return 'علق $username على اقتباس: \"$comment\"';
  }

  @override
  String get tokenError => 'التوكن غير متاح.';

  @override
  String get socialLikeNotifTitle => 'إعجاب جديد';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return 'أعجب $name بمنشورك: \"$postSnippet\"';
  }

  @override
  String get socialCommentNotifTitle => 'رد جديد';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return 'رد $name على منشورك: \"$commentText\"';
  }

  @override
  String get socialQuoteNotifTitle => 'تم الاقتباس';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return 'اقتبس $name منشورك: \"$quoteText\"';
  }

  @override
  String get socialRepostNotifTitle => 'تمت إعادة النشر';

  @override
  String socialRepostNotifBody(String name) {
    return 'أعاد $name نشر منشورك.';
  }

  @override
  String get codexCoinRateTR => '1 عملة = 3.00 TL';

  @override
  String get codexCoinRateUSD => '1 عملة = 0.20 ';

  @override
  String codexCoinLabel(int amount) {
    return '$amount عملة كوديكس';
  }

  @override
  String get adminPanelSubtitle => 'إدارة النظام والإحصائيات';

  @override
  String get loginRequired => 'يرجى تسجيل الدخول';

  @override
  String get noDrafts => 'لا توجد مسودات.';

  @override
  String get defaultShareText => 'اقتباس من قصص كوديكس...';

  @override
  String get requiredField => 'هذا الحقل مطلوب';

  @override
  String get passwordMismatch => 'كلمات المرور غير متطابقة';

  @override
  String get other => 'أخرى';

  @override
  String get postUpdated => 'تم تحديث المنشور!';

  @override
  String get commentDeleted => 'تم حذف التعليق!';

  @override
  String get editComment => 'تعديل التعليق';

  @override
  String get commentUpdated => 'تم تحديث التعليق!';

  @override
  String get userBlockedYou => 'هذا المستخدم قام بحظرك';

  @override
  String get unblock => 'إلغاء الحظر';

  @override
  String get premiumSubscription => 'كوديكس بريميوم';

  @override
  String get premiumActive => 'نشط';

  @override
  String get premiumFeatureNoAds => 'تجربة بدون إعلانات';

  @override
  String get premiumFeatureMonthlyCoins => '45 عملة شهرياً';

  @override
  String get premiumFeatureBadge => 'شارة بريميوم حصرية';

  @override
  String premiumExpiryDate(String date) {
    return 'تنتهي في: $date';
  }

  @override
  String get purchaseButton => 'شراء';

  @override
  String get restorePurchases => 'استعادة المشتريات';

  @override
  String get coinPackageSubtitle => 'حزمة عملات كوديكس';

  @override
  String get premiumActivated => 'تم تفعيل البريميوم! 🎉';

  @override
  String get giftReceivedTitle => 'استلمت هدية! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return 'أرسل لك $senderName $amount عملة لـ \'$storyTitle\'!';
  }

  @override
  String get giftSentTitle => 'تم إرسال الهدية ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'أرسلت $amount عملة للمؤلف $authorName.';
  }

  @override
  String get premiumActiveTitle => 'البريميوم نشط! 🌟';

  @override
  String get premiumActiveBody => 'شكراً لاشتراكك في كوديكس بريميوم.';

  @override
  String get coinsLoadedTitle => 'تم شحن العملات 💰';

  @override
  String coinsLoadedBody(int amount) {
    return 'تم إضافة $amount عملة لحسابك.';
  }

  @override
  String get editorsChoiceDesc => 'مختارات المحررين التي لا تفوت';

  @override
  String get channels => 'القنوات';

  @override
  String get createChannel => 'إنشاء قناة';

  @override
  String get channelDesc => 'الوصف';

  @override
  String get channelNameHint => 'مثال: نادي الكتاب';

  @override
  String get joinChannel => 'الانضمام للقناة';

  @override
  String get channelMembers => 'الأعضاء';

  @override
  String get noChannels => 'لا توجد قنوات بعد.';

  @override
  String get createChannelTitle => 'إنشاء قناة';

  @override
  String get noPinnedMessages => 'لا توجد رسائل مثبتة.';

  @override
  String pinnedBy(String senderName) {
    return 'مثبت بواسطة $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'الوضع البطيء نشط. انتظر $seconds ثانية.';
  }

  @override
  String get uploadingMedia => 'جاري رفع الوسائط...';

  @override
  String get shareImage => 'مشاركة صورة';

  @override
  String get shareVideo => 'مشاركة فيديو';

  @override
  String get camera => 'الكاميرا';

  @override
  String get moderationSettings => 'إعدادات الإشراف';

  @override
  String get slowMode => 'الوضع البطيء';

  @override
  String slowModeCooldownDesc(int seconds) {
    return 'انتظار $seconds ثانية بين الرسائل';
  }

  @override
  String get selectDuration => 'اختر المدة';

  @override
  String userMutedFor(String duration) {
    return 'تم كتم المستخدم لمدة $duration';
  }

  @override
  String get myProfile => 'ملفي الشخصي';

  @override
  String get promoteToAdmin => 'ترقية لمسؤول';

  @override
  String get demoteAdmin => 'إلغاء المسؤولية';

  @override
  String get muteUser => 'كتم';

  @override
  String get kick => 'طرد';

  @override
  String get ban => 'حظر';

  @override
  String get unpinMessage => 'إلغاء التثبيت';

  @override
  String get pinMessage => 'تثبيت الرسالة';

  @override
  String welcomeToRoom(String roomName) {
    return 'مرحباً بكم في غرفة # $roomName!';
  }

  @override
  String get startConversation => 'ابدأ المحادثة.';

  @override
  String get typeToSearch => 'اكتب للبحث';

  @override
  String noResultsFor(String query) {
    return 'لا نتائج لـ \"$query\"';
  }

  @override
  String get changePassword => 'تغيير كلمة المرور';

  @override
  String get oldPassword => 'كلمة المرور القديمة';

  @override
  String get newPassword => 'كلمة المرور الجديدة';

  @override
  String get passwordRequired => 'كلمة المرور مطلوبة';

  @override
  String get incorrectPassword => 'كلمة المرور خاطئة';

  @override
  String get passwordUpdated => 'تم تحديث كلمة المرور';

  @override
  String enterRoomPassword(String roomName) {
    return 'أدخل كلمة مرور الغرفة #$roomName';
  }

  @override
  String get textChannels => 'القنوات النصية';

  @override
  String get createTextChannel => 'إنشاء قناة نصية';

  @override
  String get textChannel => 'قناة نصية';

  @override
  String get lockedChannel => 'قناة مقفلة (مشفرة)';

  @override
  String get editChannel => 'تعديل القناة';

  @override
  String get channelDescription => 'وصف القناة';

  @override
  String get members => 'الأعضاء';

  @override
  String get online => 'متصل';

  @override
  String get offline => 'غير متصل';

  @override
  String get owner => 'المالك';

  @override
  String get admin => 'مسؤول';

  @override
  String slowModeDesc(int seconds) {
    return 'يمكن للأعضاء إرسال رسالة كل $seconds ثانية.';
  }

  @override
  String get channelCreated => 'تم إنشاء القناة بنجاح';

  @override
  String get channelDeleted => 'تم حذف القناة';

  @override
  String get deleteChannelConfirm => 'هل أنت متأكد؟ لا يمكن التراجع.';

  @override
  String get leaveChannelConfirm => 'هل تريد مغادرة القناة؟';

  @override
  String get messagePinned => 'تم تثبيت الرسالة';

  @override
  String get messageUnpinned => 'تم إلغاء التثبيت';

  @override
  String get searchChannels => 'بحث عن قنوات';

  @override
  String get searchMembers => 'بحث عن أعضاء';

  @override
  String get noMembers => 'لم يتم العثور على أعضاء';

  @override
  String get gallery => 'المعرض';

  @override
  String get copyText => 'نسخ النص';

  @override
  String get readingListCreated => 'تم إنشاء القائمة';

  @override
  String get readingListDeleted => 'تم حذف القائمة';

  @override
  String get addToReadingList => 'إضافة لقائمة القراءة';

  @override
  String get createReadingList => 'إنشاء قائمة قراءة';

  @override
  String get publicList => 'عامة';

  @override
  String get privateList => 'خاصة';

  @override
  String get emptyReadingList => 'القائمة فارغة';

  @override
  String get join => 'انضمام';

  @override
  String get required => 'مطلوب';

  @override
  String get closeSearch => 'إغلاق البحث';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'شاهد قائمة القراءة \'$listName\' على كوديكس! تحتوي على $count قصص.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'قائمة قراءة كوديكس: $listName';
  }

  @override
  String get noReadingListsCreated => 'لم تنشئ أي قائمة بعد.';

  @override
  String get noPublicReadingLists => 'لا توجد قوائم عامة.';

  @override
  String get untitledCollection => 'مجموعة بدون عنوان';

  @override
  String get shareList => 'مشاركة القائمة';

  @override
  String get addMembers => 'إضافة أعضاء';

  @override
  String get broadcastChannel => 'إعلانات (للمسؤولين)';

  @override
  String get broadcastRoom => 'غرفة إعلانات';

  @override
  String get onlyAdminsCanPostInRoom => 'المسؤولون فقط يمكنهم النشر.';

  @override
  String get roomCapacity => 'سعة الغرفة';

  @override
  String get unlimited => 'غير محدود';

  @override
  String usersCount(int count) {
    return '$count مستخدمين';
  }

  @override
  String get roomFull => 'الغرفة ممتلئة';

  @override
  String get joinRoom => 'انضمام للغرفة';

  @override
  String chapterAge(String age) {
    return 'الفصل $age';
  }

  @override
  String get synopsis => 'نبذة';

  @override
  String get nextBook => 'الكتاب التالي';

  @override
  String get currentlyReading => 'يقرأ حالياً';

  @override
  String get editorsChoiceAction => 'اختيار المحرر';

  @override
  String matchScore(int score) {
    return 'توافق بنسبة $score%';
  }

  @override
  String get nearby => 'بالقرب منك';

  @override
  String get editMatchProfile => 'تعديل ملف المطابقة';

  @override
  String get photosMax5 => 'الصور (بحد أقصى 5)';

  @override
  String get booksReadCount => 'عدد الكتب المقروءة';

  @override
  String get favoriteBook => 'كتابك المفضل';

  @override
  String get top10Books => 'أفضل 10 كتب';

  @override
  String get bookLabel => 'كتاب';

  @override
  String get favGenresMax5 => 'الأنواع المفضلة (بحد أقصى 5)';

  @override
  String get max5GenresError => 'يمكنك اختيار 5 أنواع فقط';

  @override
  String get matchBio => 'سيرة المطابقة';

  @override
  String get matchBioHint =>
      'سيظهر ما تكتبه هنا على بطاقة المطابقة الخاصة بك...';

  @override
  String get uploadAtLeastOnePhoto => 'يجب رفع صورة واحدة على الأقل';

  @override
  String get profileSavedSuccess => 'تم حفظ الملف بنجاح';

  @override
  String get favoriteBooks => 'الكتب المفضلة';

  @override
  String get removeAdsDescription => 'اشترك في بريميوم لإزالة الإعلانات!';

  @override
  String get premiumCTA => 'ألقِ نظرة';

  @override
  String get reasonSameFavBook => 'نفس الكتاب المفضل! 📖';

  @override
  String reasonCommonBooks(String books) {
    return 'كتب مشتركة: $books';
  }

  @override
  String reasonCommonGenres(String genres) {
    return 'أنواع مشتركة: $genres';
  }

  @override
  String get reasonReadingSameBook => 'يقرأ نفس الكتاب 📖';

  @override
  String get reasonNewDiscovery => 'اكتشف شخصاً جديداً 👋';

  @override
  String matchScoreCommon(String common) {
    return 'المشترك: $common';
  }

  @override
  String get initialMatchMessage => 'لقد تمت المطابقة! قل مرحباً 👋';

  @override
  String get legalDisclosureTitle => 'المعلومات القانونية وإخلاء المسؤولية';

  @override
  String get legalHeaderWarning =>
      'يرجى قراءة هذه المعلومات القانونية بعناية قبل استخدام منصة الدستور الغذائي. تأكد من أنك تفهم جميع حقوقك ومسؤولياتك قبل المشاركة في أنشطة تحقيق الدخل والإهداء والشراء والاشتراك على المنصة.';

  @override
  String get legalTableOfContents => 'جدول المحتويات';

  @override
  String get legalEarningMechTitle => 'آلية الكسب';

  @override
  String get legalEarningMechContent =>
      '1. نموذج الكسب للمؤلفين\n\nباعتبارك مؤلفًا على منصة Codex، يمكنك كسب الإيرادات من خلال الطرق التالية:\n\n• الفصول المقفلة: يمكنك وضع علامة على فصول معينة من قصتك كمحتوى متميز. يدفع القراء عملات معدنية لقراءة هذه الفصول.\n\n• نصائح/هدايا: يمكن للقراء أن يرسلوا لك عملات معدنية مباشرة إذا استمتعوا بقصتك.\n\n• إيرادات الاشتراك: يتمتع المؤلفون المشتركون في الدستور الغذائي بمزايا خاصة ويحصلون على حصة أعلى من الإيرادات.\n\n2. إشعارات هامة\n\n• يتم احتساب أرباحك بعد خصم عمولة المنصة.\n• يوجد حد أدنى للسحب (راجع قسم الإعدادات).\n• تتم معالجة طلبات الدفع خلال 7-14 يوم عمل.\n• قد تكون موافقة إدارة المنصة مطلوبة.\n\n3. المسؤولية القانونية\n\n• أنت مسؤول عن دخلك المكتسب.\n• يجب عليك الوفاء بالتزاماتك الضريبية.\n• تعمل هيئة الدستور الغذائي فقط كمنصة وسيطة.';

  @override
  String get legalGiftSystemTitle => 'نظام الهدايا والبقشيش';

  @override
  String get legalGiftSystemContent =>
      '1. كيف يعمل نظام الهدايا\n\nيمكن للقراء دعم مؤلفيهم المفضلين عن طريق إرسال العملات المعدنية:\n\n• يمكن إرسال عملة معدنية واحدة على الأقل.\n• لا يوجد حد أقصى للهدية.\n• الهدايا المرسلة غير قابلة للاسترداد.\n\n2. للمؤلفين\n\n• يتم خصم 30% عمولة المنصة من الهدايا التي تتلقاها.\n• يتم إضافة المبلغ المتبقي إلى محفظتك.\n• يمكنك البدء بالسحب من محفظتك.\n\n3. للقراء\n\n• لا يمكن استرداد العملات بعد إرسال الهدية.\n• إذا قمت بإرسال هدية إلى الشخص الخطأ، فالمنصة ليست مسؤولة.\n• تتم معالجة معاملات الهدايا على الفور.\n\n4. مسؤولية المنصة\n\n• تعمل هيئة الدستور الغذائي فقط كوسيط في معاملات الهدايا بين المستخدمين.\n• الاتصال بفريق الدعم في حالة حدوث خطأ فني بعد إرسال الهدية.\n• لا تضمن المنصة استرداد قيمة الهدايا تحت أي ظرف من الظروف.';

  @override
  String get legalLockedContentTitle => 'سياسة المحتوى والشراء المقفلة';

  @override
  String get legalLockedContentContent =>
      '1. ما هو المحتوى المقفل؟\n\nيمكن للمؤلفين وضع علامة على فصول معينة من قصصهم على أنها \"Codex Original\". هذه الفصول:\n\n• مطالبة القراء بدفع العملات المعدنية لفتحها.\n• تكلف عادة 5 عملات معدنية لكل فصل (يمكن للمؤلف تعديلها).\n• يمكن الوصول إليها بشكل دائم بمجرد فتحها.\n\n2. قواعد الشراء\n\n• لا يمكن استرداد الفصول المقفلة بعد الشراء.\n• لديك وصول غير محدود إلى المحتوى.\n• اتصل بفريق الدعم إذا واجهت مشاكل فنية.\n\n3. استخدام العملة\n\n• يتم خصم معاملة الشراء على الفور من رصيد العملة الخاصة بك.\n• لن تكتمل المعاملة إذا لم يكن هناك رصيد كافي.\n• يمكنك استخدام قسم المتجر لشراء العملات المعدنية.\n\n4. جودة المحتوى والمسؤولية\n\n• هيئة الدستور الغذائي ليست مسؤولة عن جودة المحتوى الذي ينتجه المؤلفون.\n• يمكنك الإبلاغ عن شكاوى المحتوى إلى فريق الدعم.\n• تحتفظ المنصة بالحق في إزالة المحتوى غير المناسب.';

  @override
  String get legalSubscriptionTitle => 'نظام الاشتراك والعملة';

  @override
  String get legalSubscriptionContent =>
      '1. نظام كوديكس للعملات المعدنية\n\nالعملة هي العملة الافتراضية لمنصة Codex:\n\n• تم شراؤها بأموال حقيقية.\n• يستخدم لفتح المحتوى المقفل.\n• تستخدم لإرسال النصائح للمؤلفين.\n• مشتريات العملة غير قابلة للاسترداد.\n\n2. شراء العملات المعدنية\n\n• تم شراؤها من خلال متجر Google Play أو متجر التطبيقات.\n• يمكن استخدام الدفع عبر الهاتف المحمول أو بطاقة الائتمان أو طرق الدفع الأخرى.\n• يتم تحميل العملات المشتراة على الفور إلى حسابك.\n\n3. نظام الاشتراك (للمؤلفين)\n\nيمكن للمؤلفين التقدم ليصبحوا \"مؤلفين مشتركين في الدستور الغذائي\":\n\n• مطلوب موافقة إدارة المنصة.\n• يستفيد المؤلفون المشتركون من انخفاض معدلات العمولة.\n• يقدم شارات خاصة ومزايا الرؤية.\n\n4. تحذيرات هامة\n\n• لا يمكن تحويل العملات إلى أموال حقيقية (يمكن سحب أرباح المؤلفين فقط).\n• إذا قمت بحذف حسابك، فلن يتم استرداد العملات غير المستخدمة.\n• رصيد العملة الخاص بك ليس له تاريخ انتهاء الصلاحية.';

  @override
  String get legalCommissionTitle => 'لجنة المنصة';

  @override
  String get legalCommissionContent =>
      '1. أسعار العمولات\n\nتأخذ منصة Codex العمولة من المعاملات التالية:\n\n• من مبيعات الفصول المقفلة: 30%\n• من إيرادات الإكراميات/الهدايا: 30%\n• قد تتغير هذه الأسعار (سيتم إخطار المستخدمين مقدما).\n\n2. حساب العمولة\n\nمثال:\n• يرسل القارئ 10 عملات معدنية كإكرامية.\n• عمولة المنصة: 3 عملات معدنية (30%)\n• تُضاف إلى محفظة المؤلف: 7 عملات معدنية\n\n3. لماذا يتم تحصيل العمولة؟\n\n• تكاليف الخادم\n• تطوير التطبيقات وصيانتها\n• رسوم معالجة الدفع\n• دعم العملاء والاعتدال\n• الأمن وحماية البيانات\n\n4. فوائد الاشتراك\n\nمعدلات العمولة أقل بالنسبة للمؤلفين المشتركين في Codex:\n\n• العمولة القياسية: 30%\n• عمولة المؤلف المشترك: 20% (يمكن تحديدها بعد تقديم الطلب)\n\n5. الشفافية\n\n• يمكنك عرض تفاصيل العمولة من شاشة محفظتك.\n• يظهر مبلغ صافي الأرباح لكل معاملة.';

  @override
  String get legalDisclaimerTitle => 'تنصل';

  @override
  String get legalDisclaimerContent =>
      '1. مسؤولية المنصة\n\nمنصة الدستور الغذائي:\n\n• يعمل فقط كمنصة وسيطة بين المستخدمين.\n• ليست مسؤولة عن المحتوى الذي ينتجه المستخدمون.\n• يوفر فقط البنية التحتية التقنية للمعاملات المالية بين المستخدمين.\n\n2. مسؤولية المحتوى\n\n• يعلن المؤلفون أنهم يمتلكون حقوق الطبع والنشر للمحتوى الذي ينتجونه.\n• هيئة الدستور الغذائي ليست مسؤولة عن المحتوى الذي ينتهك حقوق الطبع والنشر.\n• تتم مراجعة المحتوى المبلغ عنه وإزالته إذا لزم الأمر.\n\n3. الدفع والمسؤولية المالية\n\n• تستخدم المنصة خدمات الطرف الثالث لمعاملات الدفع (Google Play، وApp Store).\n• تطبق شروط وأحكام هذه الخدمات.\n• الدستور الغذائي ليس مسؤولاً عن الأخطاء الفنية أثناء معاملات الدفع (ولكنه يقدم الدعم).\n\n4. انقطاع الخدمة\n\n• قد تكون المنصة خارج الخدمة مؤقتاً بسبب أعمال الصيانة أو الطوارئ.\n• سيتم إخطار المستخدمين مقدما عندما يكون ذلك ممكنا.\n• المنصة ليست مسؤولة عن الخسائر الناجمة عن انقطاع الخدمة.\n\n5. مسؤوليات المستخدم\n\n• أنت مسؤول عن أمان حسابك.\n• لا تشارك كلمة المرور الخاصة بك مع أي شخص.\n• الاتصال بفريق الدعم على الفور في حالة الوصول غير المصرح به.\n\n6. التحذيرات القانونية\n\n• يقع استخدام المنصة بالكامل على مسؤولية المستخدم الخاصة.\n• لا تقدم هيئة الدستور الغذائي أي ضمانات (ضمان الخدمة، ضمان الأرباح، وما إلى ذلك).\n• تحتفظ المنصة بالحق في إجراء التغييرات وفقًا لما تقتضيه اللوائح القانونية.';

  @override
  String get legalTaxTitle => 'المسؤولية الضريبية';

  @override
  String get legalTaxContent =>
      '1. المسؤولية الضريبية للمستخدم\n\n⚠️ هام: المسؤولية الضريبية عن كل الدخل الذي تكسبه من خلال منصة Codex تقع على عاتقك أنت.\n\n• لا تقوم المنصة بتقديم الإقرارات الضريبية نيابة عنك.\n• يجب عليك الإعلان عن أرباحك وفقًا للتشريعات الضريبية المحلية لديك.\n• لا تقدم هيئة الدستور الغذائي خدمات الاستشارات الضريبية.\n\n2. وثائق الدخل\n\n• يمكنك تنزيل سجل معاملاتك من شاشة محفظتك.\n• يمكن استخدام هذه المستندات لإقرارك الضريبي.\n• اتصل بفريق الدعم لطلبات المستندات الأكثر تفصيلاً.\n\n3. المستخدمين الدوليين\n\n• أنت ملزم بالامتثال لقوانين الضرائب في بلدك.\n• الدستور الغذائي ليس مسؤولاً عن اللوائح الضريبية الدولية.\n• قد تحتاج إلى دفع الضرائب وفقًا لقوانين البلد الذي تكسب فيه الدخل.\n\n4. المسؤولية الضريبية\n\n• قد تحتاج إلى أن تصبح دافع ضرائب عندما تتجاوز حد دخل معين.\n• نوصي باستشارة مكتب الضرائب المحلي أو المستشار المالي في هذا الشأن.\n\n5. سجلات المنصة\n\n• قد تقوم هيئة الدستور الغذائي بمشاركة المعلومات مع السلطات الضريبية عندما يكون ذلك مطلوبًا قانونًا.\n• يتم تسجيل كافة المعاملات الخاصة بك.\n• يوصى بشدة بإجراء معاملات شفافة وقانونية.\n\n6. التوصيات\n\n• الاحتفاظ بسجلات منتظمة للمصروفات والدخل.\n• تتبع أرباحك في حساب منفصل.\n• احصل على الدعم المهني في المسائل الضريبية.\n• الوفاء بالتزاماتك القانونية في الوقت المحدد.';

  @override
  String get legalRefundTitle => 'سياسة استرداد الأموال';

  @override
  String get legalRefundContent =>
      '1. سياسة الاسترداد العامة\n\n⚠️ هام جدًا: العملات المعدنية والمحتوى الرقمي الذي تم شراؤه على منصة Codex غير قابلة للاسترداد.\n\nالأسباب:\n• التسليم الفوري للمحتوى الرقمي\n• لا يمكن إرجاع المحتوى المستهلك\n• الاستدامة التشغيلية للمنصة\n\n2. المنتجات غير القابلة للاسترداد\n\n• حزم العملة المشتراة\n• فصول القصة مقفلة\n• إرسال النصائح / الهدايا\n• الميزات المتميزة المستخدمة\n\n3. حالات استثنائية\n\nيمكنك طلب استرداد الأموال فقط في الحالات التالية:\n\n• إذا تم السداد المزدوج بسبب خطأ فني\n• إذا اكتملت معاملة الشراء ولكن لم يتم تسليم المحتوى\n• إذا تم إجراء معاملة غير مصرح بها من حسابك بسبب الوصول غير المصرح به\n\n4. عملية طلب استرداد الأموال\n\nإذا كان لديك موقف استثنائي:\n\n• الاتصال بفريق الدعم\n• تقديم تفاصيل المعاملة (التاريخ، المبلغ، معرف المعاملة)\n• إرسال لقطات الشاشة والأدلة\n• الرد خلال 7-14 يوم عمل\n\n5. المبالغ المستردة في متجر التطبيقات / GOOGLE PLAY\n\n• يجب تقديم طلبات استرداد قيمة مشتريات العملات إلى المتجر ذي الصلة (App Store أو Google Play).\n• تخضع Codex لسياسات استرداد الأموال الخاصة بهذه المتاجر.\n• قد تختلف سياسات المتجر.\n\n6. تحذيرنا\n\nقبل إجراء عملية الشراء:\n• تحقق بعناية مما تشتريه\n• التحقق من كمية العملة والسعر\n• تذكر أنه لا يمكن استرداد المبالغ المدفوعة\n• اتصل بفريق الدعم أولاً إذا كانت لديك أسئلة';

  @override
  String get legalUserRightsTitle => 'حقوق المستخدم وخصوصية البيانات';

  @override
  String get legalUserRightsContent =>
      '1. KVKK وخصوصية البيانات\n\nتحمي هيئة الدستور الغذائي بيانات المستخدم بموجب قانون حماية البيانات الشخصية (KVKK) واللائحة العامة لحماية البيانات (GDPR).\n\n• بياناتك الشخصية مشفرة\n• لا تتم مشاركتها مع أطراف ثالثة دون إذن\n• مخزنة على خوادم آمنة\n\n2. حقوق المستخدم\n\nحقوقك كمستخدمين:\n\n• الحق في الوصول إلى البيانات الخاصة بك\n• الحق في طلب تصحيح البيانات\n• الحق في طلب حذف البيانات (\"الحق في النسيان\")\n• الحق في إمكانية نقل البيانات\n• الحق في الاعتراض على عمليات اتخاذ القرار الآلي\n\n3. جمع البيانات واستخدامها\n\nيقوم الدستور الغذائي بجمع البيانات التالية:\n\n• معلومات الحساب (البريد الإلكتروني، اسم المستخدم)\n• معلومات الملف الشخصي (السيرة الذاتية، الصورة)\n• بيانات الاستخدام (عادات القراءة، الإعجابات)\n• سجل المعاملات (المشتريات والأرباح)\n\nيتم استخدام هذه البيانات من أجل:\n• تقديم الخدمة وتحسينها\n• نظام توصية شخصي\n• الأمن ومنع الاحتيال\n• الوفاء بالالتزامات القانونية\n\n4. ملفات تعريف الارتباط\n\n• يستخدم النظام ملفات تعريف الارتباط لتحسين تجربة المستخدم\n• ملفات تعريف الارتباط الأساسية: مطلوبة لوظائف التطبيق\n• ملفات تعريف الارتباط التحليلية: تستخدم لإحصائيات الاستخدام\n• يمكنك إدارة تفضيلات ملفات تعريف الارتباط من الإعدادات\n\n5. حذف الحساب\n\nيمكنك حذف حسابك في أي وقت:\n\n• استخدم الإعدادات > خيار حذف الحساب\n• إمكانية الاسترداد خلال 30 يومًا\n• يتم حذف جميع بياناتك نهائيًا بعد 30 يومًا\n• لا يتم استرداد رصيد العملة غير المستخدم\n\n6. أمن البيانات\n\nيحمي Codex بياناتك من خلال:\n\n• استخدام تشفير SSL/TLS\n• إجراء عمليات تدقيق أمنية منتظمة\n• مراقبة ومنع الوصول غير المصرح به\n• تطبيق التحديثات الأمنية بانتظام\n\n7. اتصل بنا للحصول على الدعم\n\nللأسئلة حول خصوصية البيانات أو حقوق المستخدم الخاصة بك:\n• نظام الدعم داخل التطبيق\n• البريد الإلكتروني: support@codexapp.com\n• بالنسبة لسياسة الخصوصية: الإعدادات > سياسة الخصوصية\n\n8. تغييرات السياسة\n\n• تحتفظ هيئة الدستور الغذائي بالحق في تحديث هذه المعلومات القانونية\n• سيتم إخطار المستخدمين بالتغييرات الهامة\n• يوصى بالمراجعة المنتظمة لهذه الصفحة';

  @override
  String get legalFooterText =>
      'تشرح هذه المعلومات القانونية حقوقك ومسؤولياتك وحقوق المنصة أثناء استخدام منصة الدستور الغذائي. إذا كان لديك أي أسئلة أو استفسارات، يرجى الاتصال بفريق الدعم لدينا.';

  @override
  String get legalLastUpdated => 'آخر تحديث: فبراير 2026';

  @override
  String get legalAndDisclaimer => 'القانونية وإخلاء المسؤولية';

  @override
  String get noBioYet => 'لم تتم إضافة السيرة الذاتية بعد.';

  @override
  String get currentPassword => 'كلمة المرور الحالية';

  @override
  String get wrongPassword => 'كلمة المرور الحالية خاطئة.';

  @override
  String get likedYourPost => 'أحب رسالتك';

  @override
  String get commentedOnYourPost => 'علق على مشاركتك';

  @override
  String get repliedToYourLine => 'تم الرد على خطك';

  @override
  String get sentYouAGift => 'أرسلت لك هدية';

  @override
  String get repostedYourPost => 'إعادة نشر مشاركتك';

  @override
  String get repliedToYourPost => 'رد على رسالتك';

  @override
  String get mentionedYou => 'ذكرتك';

  @override
  String get publishedANewStory => 'نشرت قصة جديدة';

  @override
  String get publishedANewChapter => 'نشرت فصلا جديدا';

  @override
  String get codexChatTitle => 'تحدث مع كوديكس';

  @override
  String get codexChatSubtitle => 'دردش مع الشخصيات';

  @override
  String get codexChatBadge => 'منظمة العفو الدولية';

  @override
  String get codexPreparing => 'جاري تحضير كوديكس...';

  @override
  String get codexActivate => 'تفعيل كوديكس';

  @override
  String get codexLoadingInfo =>
      'جاري تحميل محرك كوديكس. يحدث هذا مرة واحدة فقط.';

  @override
  String get codexFirstTimeInfo =>
      'أحتاج إلى تحميل محرك كوديكس على هاتفك (~2.5 جيجابايت) للدردشة مع الشخصيات. يتم تحميله مرة واحدة ويعمل تماماً بدون إنترنت.';

  @override
  String get stopDownload => 'إيقاف التحميل';

  @override
  String get codexOfflineSupport => 'لا يتطلب إنترنت بعد التحميل';

  @override
  String get poweredByCodex => 'مدعوم من المخطوطة';

  @override
  String get aboutCodex => 'حول كوديكس';

  @override
  String get codexDescription =>
      'كوديكس هو محرك ذكاء اصطناعي خاص تم تطويره خصيصاً لـ Codex Story. تتم جميع العمليات مباشرة على جهازك.';

  @override
  String get codexLabelEngine => '🚀 المحرك';

  @override
  String get codexLabelPrivacy => '🔒 الخصوصية';

  @override
  String get codexLabelInternet => '🌐 الإنترنت';

  @override
  String get codexLabelChat => '💬 الدردشة';

  @override
  String get codexStatusUnlimitedChat => 'مراسلة غير محدودة';

  @override
  String get codexStatusPrivacyInfo => 'البيانات لا تغادر الجهاز أبداً';

  @override
  String get codexStatusNoInternet => 'غير مطلوب (بدون إنترنت تماماً)';

  @override
  String get codexStatusCheckingDevice => 'جاري فحص الجهاز...';

  @override
  String get codexStatusCheckingModel => 'جاري فحص ملف النموذج...';

  @override
  String get codexStatusLoadingContext => 'جاري تحميل الفصول وسياق الشخصية...';

  @override
  String get codexStatusStartingSession => 'جاري بدء جلسة الشخصية...';

  @override
  String get codexToChatWith => 'للدردشة مع';

  @override
  String codexChatHint(String characterName) {
    return 'تحدث مع $characterName...';
  }

  @override
  String get codexModelNotReady => 'ملف النموذج غير موجود. يرجى التحميل أولاً.';

  @override
  String get storyWorldTitle => 'عالم القصة';

  @override
  String get charactersTab => 'الشخصيات';

  @override
  String get glossaryTab => 'مسرد';

  @override
  String get timelineTab => 'الجدول الزمني';

  @override
  String get factionsTab => 'الفصائل';

  @override
  String get worldMapTab => 'خريطة العالم';

  @override
  String get relationMapTab => 'خريطة العلاقة';

  @override
  String get factionName => 'اسم الفصيل';

  @override
  String get factionMotto => 'شعار';

  @override
  String get factionMottoHint => 'مثل: الوحدة قوة..';

  @override
  String get factionDescription => 'وصف';

  @override
  String get factionColor => 'لون';

  @override
  String get factionMembers => 'أعضاء';

  @override
  String get addFaction => 'إضافة فصيل';

  @override
  String get editFaction => 'تحرير الفصيل';

  @override
  String get noFactionsYet => 'ولم تتم إضافة أي فصائل بعد.';

  @override
  String get selectMembers => 'حدد الأعضاء';

  @override
  String memberCount(int count) {
    return '$count الأعضاء';
  }

  @override
  String get addRelation => 'أضف العلاقة';

  @override
  String get editRelation => 'تحرير العلاقة';

  @override
  String get relationType => 'يكتب';

  @override
  String get relationRomantic => '❤️ رومانسي';

  @override
  String get relationEnemy => '⚔️ العدو';

  @override
  String get relationFamily => '👨‍👩‍👧 العائلة';

  @override
  String get relationAlly => '🤝 حليف';

  @override
  String get relationRival => '🔥 منافس';

  @override
  String get relationMentor => '🎓مرشد';

  @override
  String get relationBetrayal => '💔 الخيانة';

  @override
  String get relationServant => '🛡️ خادم';

  @override
  String get relationPolitical => '🏛️ سياسية';

  @override
  String get relationMysterious => '❓غامض';

  @override
  String get relationDescription => 'وصف';

  @override
  String get relationStrength => 'قوة العلاقة';

  @override
  String get relationDirection => 'اتجاه';

  @override
  String get oneWay => 'طريقة واحدة';

  @override
  String get twoWay => 'اتجاهين';

  @override
  String get showAll => 'الجميع';

  @override
  String get connections => 'اتصالات';

  @override
  String get noRelationsYet => 'لم تتم إضافة أي علاقات شخصية حتى الآن.';

  @override
  String get selectCharacter => 'حدد الحرف';

  @override
  String get fromCharacter => 'من';

  @override
  String get toCharacter => 'ل';

  @override
  String get characterStatus => 'حالة';

  @override
  String get statusAlive => 'على قيد الحياة';

  @override
  String get statusDead => 'ميت';

  @override
  String get statusMissing => 'مفتقد';

  @override
  String get statusUnknown => 'مجهول';

  @override
  String get firstAppearance => 'الظهور الأول';

  @override
  String get firstAppearanceHint => 'على سبيل المثال: الفصل 3';

  @override
  String get personalityTraits => 'سمات الشخصية';

  @override
  String get addTrait => 'أضف سمة';

  @override
  String get traitName => 'اسم الصفة';

  @override
  String get traitNameHint => 'مثل: الشجاعة';

  @override
  String get traitValue => 'القيمة (1-10)';

  @override
  String get characterGallery => 'معرض الشخصيات';

  @override
  String get addImage => 'إضافة صورة';

  @override
  String get characterProfile => 'الملف الشخصي للشخصية';

  @override
  String get worldMap => 'خريطة العالم';

  @override
  String get uploadMap => 'تحميل الخريطة';

  @override
  String get addPin => 'إضافة دبوس';

  @override
  String get editPin => 'تحرير الدبوس';

  @override
  String get pinTitle => 'اسم الموقع';

  @override
  String get pinDescription => 'وصف الموقع';

  @override
  String get noPinsYet => 'لم تتم إضافة أي دبابيس حتى الآن.';

  @override
  String get noMapYet => 'لم يتم تحميل خريطة العالم بعد.';

  @override
  String get tapToAddPin => 'اضغط على الخريطة لإضافة دبوس';

  @override
  String get authorControls => 'ضوابط المؤلف';

  @override
  String get visibilitySettings => 'إعدادات الرؤية';

  @override
  String get hideItem => 'يخفي';

  @override
  String get showItem => 'يعرض';

  @override
  String get spoilerProtection => 'حماية المفسد';

  @override
  String get visibleAfterChapter => 'مرئية بعد الفصل';

  @override
  String get worldStats => 'إحصائيات العالم';

  @override
  String get hiddenItems => 'العناصر المخفية';

  @override
  String get visibleItems => 'العناصر المرئية';

  @override
  String get exploreWorld => 'اكتشف العالم';

  @override
  String get worldBuilding => 'بناء العالم';

  @override
  String get noContentYet => 'لم تتم إضافة أي محتوى حتى الآن.';

  @override
  String get writeToCreateStory => 'اكتب لتصنع قصة';

  @override
  String get recordToCreateStory => 'سجل لإنشاء قصة';

  @override
  String get voiceNoteManagementDesc =>
      'هناك ملاحظة صوتية مرفقة بقصتك. ماذا تريد أن تفعل؟';

  @override
  String get draftAutoLoaded => 'تم تحميل المسودة تلقائيًا';

  @override
  String get draftFound => 'تم العثور على مسودة';

  @override
  String get draftRestoreQuestion =>
      'لديك مسودة غير محفوظة. هل ترغب في تحميله؟';

  @override
  String get noDelete => 'لا، احذف';

  @override
  String get yesLoad => 'نعم تحميل';

  @override
  String get selectHint => 'يختار...';

  @override
  String get currentMembers => 'الأعضاء الحاليين';

  @override
  String get charactersCount => 'count الشخصيات';

  @override
  String get wordCountLabel => 'count كلمات';

  @override
  String get overview => 'ملخص';

  @override
  String get analytics => 'التحليلات';

  @override
  String get quickLook => 'نظرة سريعة';

  @override
  String get likesNoun => 'يحب';

  @override
  String get commentsNoun => 'تعليقات';

  @override
  String get libraryNoun => 'مكتبة';

  @override
  String get authorNoteTab => 'ملاحظة المؤلف';

  @override
  String get storyTip => 'نصيحة القصة';

  @override
  String get dashboardAuthorNoteDesc =>
      'تأكد من أن صورة الغلاف الخاصة بك ذات جودة عالية. ينقر القراء على الأغلفة الجذابة بنسبة 40% أكثر.';

  @override
  String get formatInteractive => 'قصة تفاعلية';

  @override
  String get formatStandard => 'معيار';

  @override
  String get interactiveStoryDesc =>
      'قم بإنشاء رواية تفاعلية بمسارات متفرعة ونهايات مختلفة بناءً على اختيارات القارئ.';

  @override
  String get standardStoryDesc =>
      'تجربة القراءة الخطية التقليدية مكتوبة فصلا فصلا.';

  @override
  String get nodes => 'العقد';

  @override
  String get roadmap => 'خريطة الطريق';

  @override
  String get howToWriteInteractive => 'كيف تكتب قصة تفاعلية؟';

  @override
  String get howToWriteStep1Title => 'إنشاء عقدة البداية';

  @override
  String get howToWriteStep1Desc =>
      'العقدة الأولى التي تضيفها تصبح نقطة دخول القصة.';

  @override
  String get howToWriteStep2Title => 'كتابة نص القصة';

  @override
  String get howToWriteStep2Desc =>
      'اكتب الفقرات التي سيراها القارئ داخل العقدة.';

  @override
  String get howToWriteStep3Title => 'إضافة خيارات القرار';

  @override
  String get howToWriteStep3Desc =>
      'أضف أزرارًا مثل \"اتجه يسارًا\" و\"اتجه يمينًا\" للقارئ.';

  @override
  String get howToWriteStep4Title => 'ربط العقد معًا';

  @override
  String get howToWriteStep4Desc => 'حدد العقدة التي يؤدي إليها كل قرار.';

  @override
  String get howToWriteStep5Title => 'تعيين نقاط النهاية';

  @override
  String get howToWriteStep5Desc =>
      'قم بتمييز العقد التي تنتهي فيها القصة باسم \"نقطة النهاية\".';

  @override
  String get gotItClose => 'فهمت، قريب';

  @override
  String get totalNodes => 'إجمالي العقد';

  @override
  String get endPoints => 'نقاط النهاية';

  @override
  String get noChoiceNodes => 'لا توجد خيارات';

  @override
  String get unlinkedOptions => 'غير مرتبط';

  @override
  String get fullyLinked => 'مرتبطة بالكامل';

  @override
  String get missingLink => 'الرابط المفقود';

  @override
  String get noOptions => 'لا توجد خيارات';

  @override
  String get endNode => 'عقدة النهاية';

  @override
  String get unlinked => 'غير مرتبط';

  @override
  String get notSet => 'غير محدد';

  @override
  String nodeOptions(int count) {
    return 'الخيارات: $count';
  }

  @override
  String get deleteNodeWarning =>
      'هل أنت متأكد من أنك تريد حذف هذه العقدة والخيارات المرتبطة بها؟';

  @override
  String get treeStartNode => 'عقدة البداية';

  @override
  String get treeNormalNode => 'العقدة العادية';

  @override
  String get treeEndNode => 'عقدة النهاية';

  @override
  String get treeWarning => 'مفقود/خطأ';

  @override
  String routeTo(String target) {
    return 'الهدف: $target';
  }

  @override
  String get nodeEditor => 'محرر العقدة';

  @override
  String get addNode => 'إضافة عقدة جديدة';

  @override
  String get editNode => 'تحرير العقدة';

  @override
  String get nodeTitle => 'عنوان العقدة';

  @override
  String get nodeContent => 'محتوى القصة';

  @override
  String get nodeTitleHint => 'على سبيل المثال: الغابة المظلمة';

  @override
  String get nodeContentHint =>
      'ماذا يحدث في هذا الجزء من القصة؟ اوصف المشهد...';

  @override
  String get nodeIsEnd => 'هل هذه نقطة النهاية؟';

  @override
  String get nodeIsEndDesc =>
      'إذا تم تحديده، فلن يتم تقديم أي خيارات وتنتهي القصة هنا.';

  @override
  String get options => 'خيارات';

  @override
  String get addOption => 'إضافة خيار';

  @override
  String get optionTextHint => 'على سبيل المثال: تعمق في الغابة';

  @override
  String get targetNodeNotSet => 'لم يتم تعيين العقدة الهدف';

  @override
  String targetNodeSet(String target) {
    return 'الهدف: $target';
  }

  @override
  String get selectTargetNode => 'حدد العقدة المستهدفة';

  @override
  String get nodeStartStart => 'البدء من جديد';

  @override
  String nodeTransitions(int count) {
    return 'الخطوة $count';
  }

  @override
  String get decisionRequired => 'القرار المطلوب:';

  @override
  String get noOptionForReader => 'لا توجد خيارات مضافة للقارئ هنا.';

  @override
  String get optionNotLinked => 'هذا الخيار غير مرتبط بأي عقدة حتى الآن!';

  @override
  String get storyEnd => 'النهاية';

  @override
  String storyEndSteps(int count) {
    return 'لقد وصلت إلى هذه النهاية في $count خطوات!';
  }

  @override
  String get storyEndChoices => 'اختياراتك قادتك إلى هذه النهاية.';

  @override
  String get playAgainDiff => 'العب مرة أخرى مع خيارات مختلفة';

  @override
  String get badgeInteractive => 'تفاعلية';

  @override
  String get badgeDuet => 'دويتو';

  @override
  String get badgeAudioBook => 'كتاب صوتي';

  @override
  String get likeLoginRequired => 'تحتاج إلى تسجيل الدخول للإعجاب.';

  @override
  String get giftLoginRequired => 'تحتاج إلى تسجيل الدخول لإرسال هدية.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount العملات المعدنية المرسلة إلى المؤلف! شكرا 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'فشل إرسال الهدية: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'حدث خطأ ما';
  }

  @override
  String get targetNodeNotFound => 'لم يتم العثور على العقدة الهدف.';

  @override
  String get noDataFound => 'لم يتم العثور على بيانات.';

  @override
  String get goBack => 'عُد';

  @override
  String welcomeUser(String name) {
    return 'مرحبًا $name';
  }

  @override
  String get writeJourneyReady => 'ماذا يمكنك أن تفعل اليوم في رحلة التأليف؟';

  @override
  String get coAuthors => 'المؤلفون المشاركون';

  @override
  String get addCoAuthor => 'يضيف';

  @override
  String get noCoAuthorsYet => 'لا يوجد مؤلفين مشاركين حتى الآن.';

  @override
  String get searchUserHint => 'البحث باسم المستخدم...';

  @override
  String get coAuthorInviteTitle => 'دعوة للمؤلف المشارك';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName added you as a co-author to the story \'$storyTitle\'!';
  }

  @override
  String get unnamedStory => 'قصة غير محددة';

  @override
  String get anonymousWriter => 'كاتب';

  @override
  String currentlyEditing(String name) {
    return 'جاري التحرير: $name';
  }

  @override
  String get unnamedCoAuthor => 'مؤلف مشارك';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'نوصي بترك 3 فصول على الأقل مجانًا لأصول Codex Originals. إذا استمتع القراء بالفصول الأولى، فسوف يرغبون في شراء بقية القصة.';

  @override
  String get swipeUpForNextCody => 'اسحب لأعلى للحصول على Cody\'s التالي';

  @override
  String get featuresSection => 'سمات';

  @override
  String get codexWrapped => 'ملفوفة الدستور الغذائي';

  @override
  String get codexWrappedDesc => 'ملخص القراءة السنوي الخاص بك';

  @override
  String get readingChallenges => 'تحديات القراءة';

  @override
  String get readingChallengesDesc => 'حدد أهداف القراءة الخاصة بك';

  @override
  String get writingStreak => 'خط الكتابة';

  @override
  String get writingStreakDesc => 'تتبع عادة الكتابة اليومية الخاصة بك';

  @override
  String get bookClubs => 'نوادي الكتاب';

  @override
  String get bookClubsDesc => 'اقرأ وناقش معًا';

  @override
  String get writingMarathon => 'ماراثون الكتابة';

  @override
  String get writingMarathonDesc => 'أحداث على غرار NaNoWriMo';

  @override
  String get wrappedLoading => 'تلخيص عامك...';

  @override
  String get wrappedNoData => 'لا توجد بيانات كافية حتى الآن';

  @override
  String get wrappedNoDataDesc =>
      'استمر في القراءة والكتابة لفتح ملف Codex Wrapped الخاص بك!';

  @override
  String get wrappedSwipe => 'انتقد';

  @override
  String wrappedYourYear(int year) {
    return '$year كان عامك!';
  }

  @override
  String get wrappedStoriesRead => 'قراءة القصص';

  @override
  String get wrappedTopGenre => 'النوع الأعلى';

  @override
  String get wrappedTopGenreDesc => 'النوع الذي سرق قلبك';

  @override
  String get wrappedReadingTime => 'إجمالي وقت القراءة';

  @override
  String get wrappedReadingTimeDesc => 'ساعات أمضيتها في الغوص في القصص';

  @override
  String get wrappedWordsRead => 'ماراثون الكلمة';

  @override
  String get wrappedWordsReadDesc => 'قراءة الكلمات';

  @override
  String get wrappedWriterSoul => 'روح الكاتب';

  @override
  String get wrappedWriterSoulDesc => 'كلمات مكتوبة';

  @override
  String wrappedPercentile(int percentile) {
    return 'أنت في القمة $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'بين قراء الدستور الغذائي';

  @override
  String get wrappedLongestStreak => 'أطول خط';

  @override
  String get wrappedLongestStreakDesc => 'أيام كتابة متتالية - رائع!';

  @override
  String get quizTitle => 'أي شخصية أنت؟';

  @override
  String get quizDesc => 'خذ اختبار الشخصية!';

  @override
  String get quizYouAre => 'أنت...';

  @override
  String quizShareText(String name) {
    return 'حصلت على $name! أي شخصية أنت؟ #الدستور';
  }

  @override
  String get quizChatBtn => 'محادثة';

  @override
  String get quoteStudioTitle => 'بطاقة الاقتباس';

  @override
  String get quoteStudioShareBtn => 'يشارك';

  @override
  String get quoteCardTitle => 'بطاقة الاقتباس';

  @override
  String get quoteShare => 'يشارك';

  @override
  String get challengesTitle => 'تحديات القراءة';

  @override
  String get challengesEmpty => 'لم يتم تحديد الأهداف بعد';

  @override
  String get challengesEmptyDesc => 'حدد أهداف القراءة لتعزيز دوافعك!';

  @override
  String get challengesAddGoal => 'أضف هدف';

  @override
  String get challengesPickGoal => 'اختر هدفا';

  @override
  String get challengesSetTarget => 'حدد هدفك';

  @override
  String challengesGoalSet(int target) {
    return 'مجموعة الأهداف: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year هدف القراءة';
  }

  @override
  String get challengeGenreExplorer => 'مستكشف النوع';

  @override
  String get challengeNewAuthors => 'اكتشاف المؤلف الجديد';

  @override
  String get challengeReadingMarathon => 'ماراثون القراءة';

  @override
  String get challengeChapterHunter => 'الفصل هنتر';

  @override
  String get streakTitle => 'خط الكتابة';

  @override
  String get streakDaysInRow => 'أيام متتالية';

  @override
  String streakLongest(int days) {
    return 'الأطول: $days يومًا';
  }

  @override
  String get streakCalendar => 'كتابة التقويم';

  @override
  String get streakDailyGoal => 'الهدف اليومي';

  @override
  String get streakRecordStreak => 'سجل خط';

  @override
  String get streakFreezing => 'الخط متجمد!';

  @override
  String get streakFreezingDesc =>
      'أنت لم تكتب اليوم. أنقذ خطك مقابل 10 عملات معدنية!';

  @override
  String get streakRescue => 'ينقذ';

  @override
  String get streakRescued => 'تم إنقاذ الخط! 🔥';

  @override
  String get streakNotEnoughCoins => 'لا توجد عملات كافية';

  @override
  String get streakLessLabel => 'أقل';

  @override
  String get streakMoreLabel => 'أكثر';

  @override
  String get streakWords => 'كلمات';

  @override
  String get bookClubTitle => 'نوادي الكتاب';

  @override
  String get bookClubDiscover => 'يكتشف';

  @override
  String get bookClubMine => 'الأندية الخاصة بي';

  @override
  String get bookClubCreate => 'إنشاء نادي';

  @override
  String get bookClubJoin => 'ينضم';

  @override
  String get bookClubJoined => 'انضم إلى النادي! 🎉';

  @override
  String get bookClubCreated => 'تم إنشاء النادي! 🎉';

  @override
  String get bookClubNoClubs => 'لا توجد أندية حتى الآن. إنشاء أول واحد!';

  @override
  String get bookClubNoJoined => 'لم تنضم إلى أي الأندية حتى الآن';

  @override
  String get bookClubName => 'اسم النادي';

  @override
  String get bookClubDescription => 'وصف';

  @override
  String get bookClubStoryId => 'معرف القصة (اختياري)';

  @override
  String bookClubMembers(int count) {
    return '$count الأعضاء';
  }

  @override
  String get liveReadingTitle => 'القراءة الحية';

  @override
  String get liveLabel => 'يعيش';

  @override
  String get liveListeners => 'المستمعين';

  @override
  String get liveYouAreReading => 'أنت تقرأ';

  @override
  String get liveYouAreListening => 'الاستماع';

  @override
  String get liveReading => 'أنت تقرأ';

  @override
  String get liveListening => 'الاستماع';

  @override
  String get liveWriteMsg => 'أكتب رسالة...';

  @override
  String get liveChatHint => 'اكتب رسالة...';

  @override
  String get liveSessionEnded => 'انتهت الجلسة';

  @override
  String get betaReaderTitle => 'حدد قراء بيتا';

  @override
  String get betaReaderInfo =>
      'يمكن للقراء المختارين قراءة الفصل والتعليق عليه قبل نشره. يمكنك اختيار ما يصل إلى 5 أشخاص.';

  @override
  String betaReaderSend(int count) {
    return 'إرسال ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'تم الإرسال إلى قراء النسخة التجريبية $count! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'لم يتم العثور على المتابعين';

  @override
  String get betaInviteTitle => '📝 دعوة للقراءة التجريبية';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'You\'ve been invited to read \"$storyTitle\" — $chapterTitle before it\'s published!';
  }

  @override
  String get marathonTitle => 'ماراثون الكتابة';

  @override
  String get marathonStyle => 'أسلوب NaNoWriMo';

  @override
  String get marathonActiveEvents => 'الأحداث النشطة';

  @override
  String get marathonLeaderboard => '🏆 المتصدرين';

  @override
  String get marathonNoEvents => 'لا توجد أحداث نشطة الآن';

  @override
  String get marathonComingSoon => 'الماراثون الكبير يبدأ في نوفمبر!';

  @override
  String get marathonJoin => 'ينضم';

  @override
  String marathonTargetWords(int target) {
    return 'الهدف: $target الكلمات';
  }

  @override
  String get marathonJoined => 'لقد انضممت إلى الماراثون! ✍️';

  @override
  String get marathonWords => 'كلمات';

  @override
  String marathonTarget(int count) {
    return 'الهدف: $count الكلمات';
  }

  @override
  String marathonWordCount(int count) {
    return '$count الكلمات';
  }

  @override
  String get giftChapterTitle => '🎁 هدية الحلقة!';

  @override
  String get giftChapterPrice => 'مقابل 5 عملات معدنية';

  @override
  String get giftSearchUser => 'مستخدم البحث...';

  @override
  String get giftSendBtn => 'أرسل 🎁';

  @override
  String get giftNotEnoughCoins => 'لا توجد عملات كافية';

  @override
  String get giftAlreadyOwned => 'هذا المستخدم يملك هذا الفصل بالفعل';

  @override
  String get giftNotifTitle => '🎁 هدية الفصل!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender gifted you the chapter \"$chapter\"!';
  }

  @override
  String get audioComments => 'التعليقات الصوتية';

  @override
  String get audioCommentsRecord => 'سِجِلّ';

  @override
  String get audioCommentsStop => 'قف';

  @override
  String get audioCommentsEmpty =>
      'لا توجد تعليقات صوتية حتى الآن. كن الأول! 🎙️';

  @override
  String get audioCommentAdded => 'تمت إضافة التعليق الصوتي!';

  @override
  String get spoilerLabel => '⚠️ حرق - انقر للكشف';

  @override
  String purchaseBuyAll(int price) {
    return 'شراء الكل ($price عملات معدنية)';
  }

  @override
  String get purchaseBuyAllDesc => 'فتح جميع الفصول في وقت واحد';

  @override
  String get purchaseBuyAllTitle => 'شراء جميع الفصول';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'فتح جميع الفصول لعملات $price؟ (خصم 20%!)';
  }

  @override
  String get purchaseBuyBtn => 'يشتري';

  @override
  String get purchaseSuccess => 'جميع الفصول مقفلة! 🎉';

  @override
  String get pdfExportTitle => 'تحميل بصيغة PDF';

  @override
  String get pdfExportDesc => 'قراءة القصة حاليا';

  @override
  String get pdfGenerating => 'جارٍ إنشاء ملف PDF...';

  @override
  String get pdfGenerateError => 'لا يمكن إنشاء ملف PDF';

  @override
  String get voiceMappingTitle => 'رسم الخرائط الصوتية';

  @override
  String get voiceMappingSave => 'يحفظ';

  @override
  String get voiceMappingInfo =>
      'حدد صوتًا مختلفًا لكل شخصية. أثناء قراءة تحويل النص إلى كلام (TTS)، سيتم قراءة الحوارات بالصوت المعين.';

  @override
  String get voiceMappingSaved => 'تم حفظ التعيينات الصوتية! 🎙️';

  @override
  String get voiceMappingNarrator => 'الراوي';

  @override
  String get fanficLabel => 'خيال المعجبين';

  @override
  String get fanficOriginalStory => 'القصة الأصلية';

  @override
  String get fanficBadge => 'خيال المعجبين';

  @override
  String get fanficCreateLabel => 'هل هذا خيال المعجبين؟';

  @override
  String get fanficSelectOriginal => 'حدد القصة الأصلية';

  @override
  String get storyViews => 'وجهات النظر';

  @override
  String get storyLikes => 'يحب';

  @override
  String get storyStatus => 'حالة';

  @override
  String get storyCompleted => 'مكتمل';

  @override
  String get storyOngoing => 'مستمر';

  @override
  String get storyCopyright => 'حقوق الطبع والنشر';

  @override
  String get storyAllRightsReserved => 'جميع الحقوق محفوظة';

  @override
  String get storyTargetAudience => 'الجمهور المستهدف';

  @override
  String get storyGeneral => 'عام';

  @override
  String storyChapter(int num) {
    return 'الفصل $num';
  }

  @override
  String get settingsLibrary => 'مكتبة';

  @override
  String get editorPicksManagement => 'إدارة اختيارات المحرر';

  @override
  String get editorPicksAddList => 'إضافة قائمة';

  @override
  String get editorPicksCreateNew => 'إنشاء جديد';

  @override
  String get editorPicksShowOnHome => 'عرض على الصفحة الرئيسية';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'عند إيقاف تشغيل هذه الميزة، لن تظهر الاختيارات على الصفحة الرئيسية.';

  @override
  String get editorPicksNoneYet => 'لا يوجد اختيارات المحرر حتى الآن';

  @override
  String get editorPicksGetStarted =>
      'ابدأ باستخدام \"إضافة قائمة\" أو \"إنشاء جديد\"';

  @override
  String get editorPicksUntitled => 'بدون عنوان';

  @override
  String get editorPicksUnknown => 'مجهول';

  @override
  String editorPicksStoryCount(int count) {
    return '$count القصص';
  }

  @override
  String get editorPicksDeactivate => 'إلغاء التنشيط';

  @override
  String get editorPicksActivate => 'فعل';

  @override
  String get editorPicksChangePriority => 'تغيير الأولوية';

  @override
  String get editorPicksEdit => 'يحرر';

  @override
  String get editorPicksDeleteLabel => 'يمسح';

  @override
  String get editorPicksPriorityHint => 'الأولوية (أعلى = أعلى)';

  @override
  String get editorPicksCancel => 'يلغي';

  @override
  String get editorPicksSave => 'يحفظ';

  @override
  String get editorPicksDeleteTitle => 'حذف اختيار';

  @override
  String editorPicksDeleteConfirm(String title) {
    return 'سيتم حذف \"$title\". هل أنت متأكد؟';
  }

  @override
  String get editorPicksDeleteButton => 'يمسح';

  @override
  String get editorPicksImportPublicLists => 'استيراد القوائم العامة';

  @override
  String get editorPicksNoPublicLists =>
      'لم يتم العثور على قوائم القراءة العامة';

  @override
  String get editorPicksUnnamed => 'لم يذكر اسمه';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $count stories';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return 'تمت إضافة \"$title\" إلى اختيارات المحرر!';
  }

  @override
  String get editorPicksDefaultCurator => 'محررو الدستور الغذائي';

  @override
  String get editorPicksNewPickTitle => 'اختيار المحرر الجديد';

  @override
  String get editorPicksTitleLabel => 'عنوان';

  @override
  String get editorPicksTitleHint => 'للأيام الممطرة...';

  @override
  String get editorPicksCuratorLabel => 'اسم المحرر';

  @override
  String get editorPicksCoverUrlLabel => 'عنوان URL للغلاف (اختياري)';

  @override
  String get editorPicksTagsLabel => 'العلامات (مفصولة بفواصل)';

  @override
  String get editorPicksTagsHint => 'رومانسية، مغامرة';

  @override
  String get editorPicksCreateButton => 'يخلق';

  @override
  String get editorPicksCreatedSuccess => 'تم إنشاء اختيار جديد!';

  @override
  String get editorPicksEditTitle => 'تحرير الاختيار';

  @override
  String get editorPicksCoverUrlShort => 'عنوان URL للغلاف';

  @override
  String get editorPicksTagsShortLabel => 'العلامات (فاصلة)';

  @override
  String get editorPicksUpdateButton => 'تحديث';

  @override
  String get editorPicksSectionTitle => 'اختيارات المحرر';

  @override
  String get storyDnaTitle => 'قصتك الحمض النووي';

  @override
  String get storyDnaSubtitle => 'عادات القراءة الخاصة بك';

  @override
  String get writerStories => 'قصص';

  @override
  String get writerReads => 'يقرأ';

  @override
  String get writerFollowers => 'المتابعون';

  @override
  String get searchInStories => 'البحث في القصص...';

  @override
  String get collaboratorsTab => 'المتعاونون';

  @override
  String get quickActions => 'إجراءات سريعة';

  @override
  String get previewAction => 'معاينة';

  @override
  String get finishAction => 'ينهي';

  @override
  String get continueAction => 'يكمل';

  @override
  String get mapTab => 'رسم خريطة';

  @override
  String get relationsTab => 'العلاقات';

  @override
  String get detailedAnalysis => 'تحليل مفصل';

  @override
  String get analyticsSubtitle => 'اكتشف أداء قصتك وجمهورك.';

  @override
  String get editMetadata => 'تحرير البيانات الوصفية';

  @override
  String get markAsCompleted => 'وضع علامة كمكتمل';

  @override
  String get markAsOngoing => 'وضع علامة \"مستمرة\".';

  @override
  String get dangerZone => 'منطقة الخطر';

  @override
  String get deleteStoryPermanently => 'حذف القصة نهائيا';

  @override
  String get globalRanking => 'التصنيف العالمي';

  @override
  String get newAudioChapterTitle => 'فصل صوتي جديد';

  @override
  String get untitledStory => 'بدون عنوان';

  @override
  String get anAuthor => 'مؤلف';

  @override
  String get tapToContinue => 'انقر للمتابعة';

  @override
  String get deleteDraft => 'حذف المسودة';

  @override
  String get deleteDraftConfirm =>
      'هل أنت متأكد أنك تريد حذف هذه المسودة نهائيًا؟';

  @override
  String get deleteAction => 'يمسح';

  @override
  String get analysisTab => 'تحليل';

  @override
  String get notEnoughChaptersForAnalysis => 'لا توجد فصول كافية للتحليل.';

  @override
  String get engagementScore => 'نقاط المشاركة';

  @override
  String get readingConsistency => 'اتساق القراءة';

  @override
  String get chapterTransitionRate => 'معدل انتقال الفصل (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'إدارة الاشتراك';

  @override
  String get mySubscribers => 'المشتركين عندي';

  @override
  String get mySubscribersDesc => 'عرض المشتركين لديك';

  @override
  String get appearance => 'مظهر';

  @override
  String get mySubscriptionsTitle => 'اشتراكاتي';

  @override
  String get webVersionBeta => 'نسخة الويب (بيتا)';

  @override
  String get webServer => 'خادم الويب';

  @override
  String webServerRunning(String url) {
    return 'الجري: $url';
  }

  @override
  String get webServerDesc => 'اكتب قصصك من متصفح سطح المكتب الخاص بك';

  @override
  String get addressCopied => 'تم نسخ العنوان إلى الحافظة!';

  @override
  String get webVersionTitle => 'نسخة الويب من الدستور الغذائي';

  @override
  String get betaLabel => 'بيتا';

  @override
  String get webVersionDesc =>
      'إصدار الويب من Codex هو حاليًا في مرحلة تجريبية وقيد التطوير النشط. هذه الميزة متاحة حصريًا للمؤلفين الذين يستخدمون التطبيق.';

  @override
  String get whyWebVersion => 'لماذا نسخة الويب؟';

  @override
  String get webFeature1 =>
      'اكتب بشكل مريح على شاشة كبيرة - استخدم شاشة سطح المكتب العريضة ولوحة المفاتيح الكاملة لكتابة قصصك بكفاءة أكبر.';

  @override
  String get webFeature2 =>
      'مزامنة فورية - كل ما تكتبه على هاتفك أو الويب يظهر فورًا على النظام الأساسي الآخر.';

  @override
  String get webFeature3 =>
      'تجربة كتابة احترافية - انتقل بتجربة المؤلف إلى المستوى التالي باستخدام محرر أوسع وشريط أدوات متقدم وواجهة مصممة خصيصًا لسطح المكتب.';

  @override
  String get connectionInfo => 'معلومات الاتصال';

  @override
  String get connectionDesc =>
      'افتح العنوان أعلاه في متصفح جهاز الكمبيوتر الخاص بك. يجب أن يكون هاتفك وجهاز الكمبيوتر لديك على نفس شبكة Wi-Fi.';

  @override
  String get betaWarning =>
      'قد تكون بعض الميزات محدودة أثناء الإصدار التجريبي، أو قد تحدث أخطاء غير متوقعة. وهو يدعم 13 لغة مختلفة ولكن قد تكون هناك ترجمات مفقودة. ملاحظاتك قيمة للغاية بالنسبة لنا.';

  @override
  String get okButton => 'نعم';

  @override
  String get themeTitle => 'سمة';

  @override
  String get themeLight => 'ضوء';

  @override
  String get themeDark => 'مظلم';

  @override
  String get themeSystem => 'نظام';

  @override
  String get chooseTheme => 'اختر الموضوع';

  @override
  String get followDeviceSetting => 'اتبع إعداد الجهاز';

  @override
  String get brightTheme => 'موضوع مشرق';

  @override
  String get darkThemeDesc => 'موضوع مظلم';

  @override
  String get wrappedTotalReadTime => 'إجمالي وقت القراءة';

  @override
  String get wrappedReadHoursDesc => 'ساعات غاصت في القصص';

  @override
  String get wrappedWordMarathon => 'ماراثون الكلمة';

  @override
  String get wrappedAuthorSoul => 'روح المؤلف';

  @override
  String get wrappedWordsWrittenDesc => 'كلمات مكتوبة';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'أعلى $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'بين قراء الدستور الغذائي';

  @override
  String wrappedStreakDays(int days) {
    return '$days أيام';
  }

  @override
  String get wrappedStreakDesc => 'كتب على التوالي - مذهل!';

  @override
  String get wrappedKeepExploring => 'استمر في الاستكشاف!';

  @override
  String get challengeYearlyBooksDesc => 'كم قصة ستقرأ هذا العام؟';

  @override
  String get challengeMonthlyGenres => 'مستكشف النوع';

  @override
  String get challengeMonthlyGenresDesc =>
      'اقرأ قصصًا من مختلف الأنواع هذا الشهر';

  @override
  String get challengeNewAuthorsDesc => 'اكتشف مؤلفين جدد هذا العام';

  @override
  String get challengeReadingHours => 'ماراثون القراءة';

  @override
  String get challengeReadingHoursDesc => 'كم ساعة ستقرأ هذا العام؟';

  @override
  String get challengeChaptersRead => 'الفصل هنتر';

  @override
  String get challengeChaptersReadDesc =>
      'كم عدد الفصول التي سوف تنتهي هذا العام؟';

  @override
  String get challengeTypeTitle1 => 'هدف القراءة السنوي';

  @override
  String get challengeTypeTitle2 => 'مستكشف النوع';

  @override
  String get challengeTypeTitle3 => 'اكتشاف المؤلف الجديد';

  @override
  String get challengeTypeTitle4 => 'ماراثون القراءة';

  @override
  String get challengeTypeTitle5 => 'الفصل هنتر';

  @override
  String get challengeTypeDesc1 => 'قراءة القصص';

  @override
  String get challengeTypeDesc2 => 'اكتشاف أنواع مختلفة';

  @override
  String get challengeTypeDesc3 => 'اكتشاف المؤلفين الجدد';

  @override
  String get challengeTypeDesc4 => 'قراءة ساعات';

  @override
  String get challengeTypeDesc5 => 'إنهاء الفصول';

  @override
  String get bookClubNotStarted => 'لم تبدأ بعد';

  @override
  String get bookClubDefaultName => 'نادي الكتاب';

  @override
  String get bookClubWeek1 => 'الأسبوع 1';

  @override
  String get challengeDefault => 'تحدي';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'جاري الكتابة...';

  @override
  String get startChatConversation => 'أرسل الرسالة الأولى لبدء المحادثة.';

  @override
  String get chatBubblePost => 'بريد';

  @override
  String get chatBubblePostNotFound => 'لم يتم العثور على آخر';

  @override
  String get chatBubbleAnonymous => 'مجهول';

  @override
  String get chatBubbleStory => 'قصة';

  @override
  String get chatBubbleRead => 'يقرأ';

  @override
  String get errorLoadingContent => 'حدث خطأ أثناء تحميل المحتوى.';

  @override
  String get newLikeTitle => 'إعجاب جديد!';

  @override
  String chapterWithNumber(int number) {
    return 'الفصل $number';
  }

  @override
  String get nextChapter => 'الفصل التالي';

  @override
  String get prevChapter => 'الفصل السابق';

  @override
  String get shareSelectedText => 'مشاركة النص المحدد';

  @override
  String get selectTextFirst => 'حدد النص أولاً';

  @override
  String get shareAsDiscussionDescription => 'شارك كمنشور في المناقشات';

  @override
  String get shareStoryToFriendDescription => 'أرسل القصة كرسالة';

  @override
  String get selectTextToShare => 'حدد النص لمشاركته';

  @override
  String get autoArrange => 'الترتيب التلقائي';

  @override
  String get factionPowerInfluence => 'قيم القوة والتأثير';

  @override
  String get factionPower => 'قوة';

  @override
  String get factionInfluence => 'تأثير';

  @override
  String get factionLeader => 'زعيم الفصيل';

  @override
  String get factionLeaderRole => 'قائد';

  @override
  String get factionNoLeaderSelected => 'لم يتم اختيار قائد';

  @override
  String get factionNoLeader => 'لا زعيم';

  @override
  String get factionNoMembers => 'لا يوجد أعضاء في هذا الفصيل حتى الآن.';

  @override
  String factionPowerPercent(String value) {
    return 'قوة الفصيل: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'التأثير: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'القائد: $name';
  }

  @override
  String get factionPowerLabel => 'قوة';

  @override
  String get factionInfluenceLabel => 'تأثير';

  @override
  String get timelineDateLabel => 'التاريخ / الوقت';

  @override
  String get mapLoadError => 'لا يمكن تحميل الخريطة (CORS / الشبكة)';

  @override
  String get mapCartographyPanel => 'لوحة رسم الخرائط';

  @override
  String get mapAllLocations => 'جميع المواقع';

  @override
  String get mapNoLocationsFound => 'لم يتم العثور على مواقع.';

  @override
  String get mapPinLocationType => 'نوع الموقع';

  @override
  String get mapPinDefault => 'النقطة القياسية';

  @override
  String get mapPinCastle => 'القلعة / المعقل';

  @override
  String get mapPinCity => 'المدينة / المستوطنة';

  @override
  String get mapPinForest => 'الغابة / المنطقة';

  @override
  String get mapPinDungeon => 'زنزانة / قبو';

  @override
  String get mapPinTemple => 'المعبد / المنطقة المقدسة';

  @override
  String get relationTreeView => 'شجرة العائلة';

  @override
  String get relationNetworkView => 'شبكة العلاقات';

  @override
  String generationLevel(int level) {
    return 'الجيل $level';
  }

  @override
  String get spouse => 'زوج';

  @override
  String get siblings => 'إخوة';

  @override
  String get descendants => 'أحفاد';

  @override
  String get ancestors => 'الأجداد';

  @override
  String get familyTreeTab => 'شجرة العائلة';

  @override
  String get moreFamilyTrees => 'أكثر';

  @override
  String get createFamilyTree => 'إنشاء شجرة العائلة';

  @override
  String get familyTreeName => 'اسم العائلة';

  @override
  String get familyTreeNameHint => 'على سبيل المثال عائلة كرولي';

  @override
  String get addFamilyMember => 'إضافة عضو';

  @override
  String get editFamilyMember => 'تحرير العضو';

  @override
  String get memberName => 'اسم';

  @override
  String get memberNameHint => 'أدخل اسم الشخص';

  @override
  String get relatedTo => 'ذات صلة ب';

  @override
  String get relationLabelTitle => 'علاقة';

  @override
  String get relationLabelHint => 'على سبيل المثال ابن، ابنة، زوج، حفيد...';

  @override
  String get familyFounder => 'مؤسس العائلة';

  @override
  String get noFamilyTreesYet => 'لم يتم إنشاء أشجار العائلة بعد.';

  @override
  String get noMembersYet =>
      'لا يوجد أعضاء في هذه الشجرة حتى الآن.\nابدأ بإضافة المؤسس.';

  @override
  String get deleteFamilyTree => 'حذف شجرة العائلة';

  @override
  String get deleteMember => 'حذف العضو';

  @override
  String get familyTreeDeleteConfirm =>
      'هل أنت متأكد أنك تريد حذف شجرة العائلة هذه وجميع أعضائها؟';

  @override
  String get memberDeleteConfirm => 'هل أنت متأكد أنك تريد حذف هذا العضو؟';

  @override
  String get familyTreeCreated => 'تم إنشاء شجرة العائلة.';

  @override
  String get selectNone => 'لا شيء (سلف الجذر)';

  @override
  String get founderLabel => 'مؤسس';

  @override
  String get swipeUpDiscover => 'اسحب لأعلى للاكتشاف';

  @override
  String get postSaved => 'تم حفظ المشاركة!';

  @override
  String get postUnsaved => 'تمت إزالة المشاركة من المحفوظة.';

  @override
  String dailySwipesRemaining(int count) {
    return 'الضربات الشديدة اليومية لليسار: $count';
  }

  @override
  String get matchEveryone => 'الجميع';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Shared Interest: $genre $emoji';
  }

  @override
  String get sharedFictionTaste => 'الذوق الخيالي المشترك ✍️';

  @override
  String get authorCompatibility => 'توافق المؤلف ✨';

  @override
  String get itsAMatch => 'إنها مباراة! 🎉';

  @override
  String get icebreakerPrompt =>
      'كاسحة الجليد: اسألهم:\n\"ما هو أكثر ما يلهمك عند الكتابة؟\" ✍️';

  @override
  String get addBook => 'إضافة كتاب';

  @override
  String get matchProfilePreviewReason => 'معاينة الملف الشخصي ✨';

  @override
  String get profileDefaultName => 'اسم';

  @override
  String get genrePsychology => 'علم النفس';

  @override
  String get genrePersonalGrowth => 'النمو الشخصي';

  @override
  String get focusModeTitle => 'وضع التركيز (بومودورو)';

  @override
  String get focusModeTooltip => 'وضع التركيز (بومودورو)';

  @override
  String get focusModeDescription =>
      'حدد وقت القراءة وابقَ مركزًا. ستحصل على 25 نقطة خبرة عند انتهاء الوقت!';

  @override
  String get focusModeComplete =>
      'لقد أكملت وضع التركيز بنجاح! حصلت على 25 نقطة خبرة.';

  @override
  String get focusModeCongrats => 'تهانينا!';

  @override
  String get focusModeClose => 'إغلاق';

  @override
  String get focusModePause => 'إيقاف مؤقت';

  @override
  String get focusModeResume => 'متابعة';

  @override
  String get focusModeStop => 'إنهاء';

  @override
  String get focusModeTestLabel => '10 ثانية (وضع الاختبار)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String get messagesTab => 'رسائل';

  @override
  String get newDiscussion => 'مناقشة جديدة';

  @override
  String get filters => 'المرشحات';

  @override
  String get allPosts => 'جميع المشاركات';

  @override
  String get popularTopics => 'موضوعات شعبية';

  @override
  String get myPosts => 'مشاركاتي';

  @override
  String get communityFeed => 'تغذية المجتمع';

  @override
  String get searchDiscussionsHint => 'بحث في المناقشات...';

  @override
  String get popupAnnouncements => 'الإعلانات المنبثقة';

  @override
  String get popupAnnouncementsDesc =>
      'إدارة النوافذ المنبثقة للإعلانات المخصصة المعروضة للمستخدمين عند تشغيل التطبيق والويب.';

  @override
  String get newPopupAnnouncement => 'إعلان منبثق جديد';

  @override
  String get editPopupAnnouncement => 'تحرير إعلان';

  @override
  String get popupTitle => 'عنوان الإعلان';

  @override
  String get popupMessage => 'رسالة إعلانية';

  @override
  String get popupImageUrl => 'عنوان URL لصورة البانر (اختياري)';

  @override
  String get popupButtonText => 'نص الزر';

  @override
  String get popupActionUrl => 'رابط الإجراء (عنوان URL - اختياري)';

  @override
  String get popupActiveDays => 'مدة العرض';

  @override
  String get popupPlatform => 'منصة الهدف';

  @override
  String get popupAllPlatforms => 'جميع المنصات';

  @override
  String get popupOnlyMobile => 'الجوال فقط';

  @override
  String get popupOnlyWeb => 'الويب فقط';

  @override
  String get popupPublishNow => 'انشر الآن';

  @override
  String get popupAutoTranslateAll => 'ترجمة إلى جميع اللغات';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ تمت الترجمة التلقائية بنجاح إلى 13 لغة! تحقق من علامات التبويب للمراجعة.';

  @override
  String get popupPreview => 'معاينة';

  @override
  String get popupPreviewMode => 'وضع المعاينة (اختبار المسؤول)';

  @override
  String get popupStatistics => 'إحصائيات';

  @override
  String get popupViews => 'وجهات النظر';

  @override
  String get popupClicks => 'النقرات';

  @override
  String get popupCtr => 'نسبة النقر إلى الظهور (CTR)';

  @override
  String get popupRemainingDays => 'المدة المتبقية';

  @override
  String get popupUnlimited => 'غير محدود / غير محدد';

  @override
  String get popupResetStats => 'إعادة تعيين الإحصائيات';

  @override
  String get popupDeleteConfirm => 'هل أنت متأكد أنك تريد حذف هذا الإعلان؟';

  @override
  String get popupResetStatsConfirm =>
      'هل أنت متأكد أنك تريد إعادة تعيين العدادات الإحصائية؟';

  @override
  String get popupNoAnnouncements => 'لم تتم إضافة أي إعلانات منبثقة حتى الآن.';

  @override
  String get popupInspectNow => 'افحص الآن';

  @override
  String get subscriptionMobileOnlyNotice =>
      'للاشتراك في المؤلف والوصول إلى المحتوى المتميز، يرجى استخدام تطبيق Codex للهاتف المحمول.';

  @override
  String get subscriptionRequiredNotice => 'طلب الاشتراك غير معتمد أو نشط.';

  @override
  String get directMessages => 'الرسائل المباشرة';

  @override
  String get selectChatToStart => 'حدد محادثة من القائمة لبدء الدردشة.';

  @override
  String get searchChats => 'البحث في الدردشات أو المستخدمين...';

  @override
  String get typeYourMessage => 'اكتب رسالة...';

  @override
  String get onlineNow => 'متصل';

  @override
  String get adminPortal => 'بوابة إدارة الدستور الغذائي';

  @override
  String get adminPortalSubtitle =>
      'النظام الكامل والمحتوى ومركز إدارة المستخدم';

  @override
  String get creativeCommons => 'المشاع الإبداعي';

  @override
  String get hikayeyiSil => 'حذف القصة';

  @override
  String get kullanicilarinCihazDilineGore =>
      'يرسل إشعارات زهرة الرموز التعبيرية وفقًا للغة جهاز المستخدمين.';

  @override
  String get profilBasariylaTamamlandi => 'تم إكمال الملف الشخصي بنجاح!';

  @override
  String get yetkisizErisim => '⛔ الوصول غير المصرح به';

  @override
  String get yeniHikayeBaslat => 'ابدأ قصة جديدة';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'صورة كبيرة ستظهر في الجزء العلوي من ملفك الشخصي. الموصى بها: 1500 × 500 بكسل';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ تم إرسال إشعار لحساب المستخدم!';

  @override
  String get buHikayeYetiskinIcerik => 'تحتوي هذه القصة على محتوى للبالغين.';

  @override
  String get gider => 'يذهب';

  @override
  String get dugumKaydedildi => 'تم حفظ العقدة.';

  @override
  String get str1Bolum => '1 حلقة';

  @override
  String get yeniBolumYaz => 'اكتب فصلا جديدا';

  @override
  String get hikayeYayinlansinMi => 'نشر القصة؟';

  @override
  String get kanalBulunamadi => 'لم يتم العثور على القناة.';

  @override
  String get str7Gun1Hafta => '7 أيام (أسبوع واحد)';

  @override
  String get hataNexterror => 'الخطأ: الخطأ التالي';

  @override
  String get paraKazanmaSatinAlma => 'كسب المال والشراء والمسؤوليات';

  @override
  String get istatistiklerSifirlandi => 'تمت إعادة تعيين الإحصائيات.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'لا توجد تعليقات حتى الآن.\\nكن أول من يعلق!';

  @override
  String get ellerSerbestAkilliKaydirma => 'التمرير الذكي بدون استخدام اليدين';

  @override
  String get bolumBasligiYazin => 'كتابة عنوان القسم...';

  @override
  String get hikayeyiSil1 => 'حذف القصة';

  @override
  String get bosBolumEkle => 'إضافة قسم فارغ';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'لا يمكنك إرسال الهدايا إلى قصتك الخاصة!';

  @override
  String get ortalamaOkumaSuresi => 'متوسط وقت القراءة';

  @override
  String get kapakFotografiGuncellendi => 'تم تحديث صورة الغلاف!';

  @override
  String get buHikayeIcinHediye => 'ميزة إرسال الهدايا غير نشطة لهذه القصة.';

  @override
  String get henuzTartismaBulunmuyor => 'لا توجد مناقشات حتى الآن.';

  @override
  String get girisYapmalisiniz => 'يجب عليك تسجيل الدخول.';

  @override
  String get sihirbazMaceraniziHazirladi => 'لقد أعد المعالج مغامرتك!';

  @override
  String get magazaUrunIdSku => 'معرف منتج المتجر (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder => 'إرسال إشعار لجميع المستخدمين';

  @override
  String get bolumleriYonet => 'إدارة الأقسام';

  @override
  String get girisYapmanizGerekiyor => 'تحتاج إلى تسجيل الدخول';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'أثناء إضافة العقد، سيتم إنشاء خريطة الطريق تلقائيًا.';

  @override
  String get islemYapiliyor => 'المعاملة قيد التقدم...';

  @override
  String get ulkeDagilimi => '🌍 التوزيع على مستوى البلاد';

  @override
  String get tarihformatdatedata => 'التاريخ: _formatDate(بيانات[';

  @override
  String get metinKopyalandi => 'تم نسخ النص';

  @override
  String get secenekI1Orn => 'الخيار i + 1 (على سبيل المثال: التحرك لليسار)';

  @override
  String get profilFotografi => 'صورة الملف الشخصي';

  @override
  String get sonGuncellenen => 'آخر تحديث';

  @override
  String get sesDosyasiBasariylaYuklendi => 'تم تحميل الملف الصوتي بنجاح.';

  @override
  String get buyut => 'تكبير';

  @override
  String get hikayeBasariylaSilindi => 'تم حذف القصة بنجاح.';

  @override
  String get henuzKullaniciDilVerisi => 'لا توجد بيانات لغة المستخدم حتى الآن.';

  @override
  String get codexYoneticiKonsolu => 'وحدة تحكم مسؤول الدستور الغذائي';

  @override
  String get str30Gun1Ay => '30 يومًا (شهر واحد)';

  @override
  String get sesEsleme => 'مطابقة الصوت';

  @override
  String get pleaseSelectAChannel => 'الرجاء تحديد صورة القناة';

  @override
  String get coinMiktari => 'مبلغ العملة';

  @override
  String get siralamayiGuncelle => 'تحديث الترتيب';

  @override
  String get str2026CodexTumHaklari =>
      '© 2026 الدستور الغذائي. جميع الحقوق محفوظة.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'لقد تم تسجيل صوتك بنجاح! ويجري تحديد مصير القصة.';

  @override
  String get gelir => 'الدخل';

  @override
  String get birMesajYazinGondermek =>
      'اكتب رسالة... (Enter للإرسال، Shift+Enter للسطر الجديد)';

  @override
  String get hesapGuvenligiVeKullanici => 'إدارة أمان حسابك وتفضيلات المستخدم.';

  @override
  String get profilFotografiGuncellendi => 'تم تحديث صورة الملف الشخصي!';

  @override
  String get profiliGor => 'انظر الملف الشخصي';

  @override
  String get gelismisOzellikler => 'الميزات المتقدمة';

  @override
  String get sekmeBulunamadi => 'لم يتم العثور على علامة التبويب';

  @override
  String get appleGirisHatasiE => 'خطأ في تسجيل الدخول إلى Apple: e';

  @override
  String get profiliGoruntule => 'عرض الملف الشخصي';

  @override
  String get detayIcinTikla => 'انقر للحصول على التفاصيل';

  @override
  String get yapayZekaOzellikleriniTum =>
      'تشغيل/إيقاف تشغيل ميزات الذكاء الاصطناعي لجميع المستخدمين.';

  @override
  String get str1BuradanBasla => '1. ابدأ هنا';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'هل أنت متأكد أنك تريد تسجيل الخروج من حسابك؟';

  @override
  String get ornekAlintiEkle => '🎲 إضافة نموذج الاقتباس';

  @override
  String get str3Gun => '3 أيام';

  @override
  String get hikayeDallanmaHaritasi => 'خريطة تفرع القصة';

  @override
  String get enCokOkunan10 => 'أكثر 10 قصص قراءة';

  @override
  String get yazarVeyaKullaniciAra => 'البحث عن المؤلف أو المستخدم...';

  @override
  String get buyuMaceraOkulVe => 'السحر والمغامرة والمدرسة والأكوان الغامرة';

  @override
  String get ornCodex32Buyuk =>
      'على سبيل المثال: التحديث الرئيسي لـ Codex 3.2!';

  @override
  String get yeniBolumOlusturVe => 'إنشاء وتركيب قسم جديد';

  @override
  String get otomatikTaslakOlusturur => 'يقوم بإنشاء المسودات تلقائيًا';

  @override
  String get yorumunuzuYazin => 'أكتب تعليقك...';

  @override
  String get lutfenBirHikayeSecin => 'الرجاء اختيار القصة.';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'نشر كقصة مدفوعة الأجر';

  @override
  String get degistir => 'التغيير';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ تم إرسال إشعار لحساب عدد المستخدمين باللغات[selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi => 'لم يتم العثور على ملفات للعب';

  @override
  String get yoneticiPaneliniAc => 'افتح لوحة الإدارة';

  @override
  String get siralama => 'الترتيب حسب';

  @override
  String get henuzMesajinizYok => 'ليس لديك رسائل حتى الآن';

  @override
  String get str10801620Onerilir => 'يوصى بـ 1080 × 1620';

  @override
  String get okumaHizi => 'سرعة القراءة';

  @override
  String get lutfenEnAzBir =>
      'يرجى ملء العنوان ونص الإعلان بلغة واحدة على الأقل.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'رابط الإحالة (عنوان URL - مشترك لجميع اللغات)';

  @override
  String get str14Gun2Hafta => '14 يومًا (أسبوعين)';

  @override
  String get str10Bolum => '10 حلقات';

  @override
  String get henuzCinsiyetVerisiBulunmuyor =>
      'لا توجد بيانات جنسانية حتى الآن.';

  @override
  String get platformKurallariKullanimKosullari =>
      'قواعد المنصة وشروط الاستخدام وسياسات الخصوصية.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'الصورة الرمزية الدائرية التي ستظهر في قصصك وتعليقاتك.';

  @override
  String get sehirDagilimi => '🏙️ توزيع المدينة';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'يرسل إشعارًا لجميع المستخدمين.';

  @override
  String get tumHayaletVerileriSiler =>
      'يقوم بحذف كافة البيانات المخفية ومزامنة العدادات مع البيانات الحقيقية.';

  @override
  String get altin => 'ذهب';

  @override
  String get enCokBegenilen => 'الأكثر إعجابًا';

  @override
  String get magazaUrunId => 'قم بتخزين معرف المنتج';

  @override
  String get enFazla2Secenek => 'الحد الأقصى 2 خيار';

  @override
  String get kisaBirAltNot => 'يمكنك إضافة حاشية سفلية أو سياق مختصر.';

  @override
  String get kapakResmiSec => 'حدد صورة الغلاف';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'نص الإعلان الذي سيتم عرضه للمستخدمين...';

  @override
  String get buBolumuSilmekIstediginize =>
      'هل أنت متأكد أنك تريد حذف هذا القسم؟ لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get nasilYapilir => 'كيف؟';

  @override
  String get dileOzelBildirim => 'إشعار خاص باللغة';

  @override
  String get fotografYuklenemediE => 'فشل تحميل الصورة: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'تم إنشاء قسم جديد وربطه: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'لم يتم إرسال أي رسائل إلى القناة حتى الآن.';

  @override
  String get ozelBirArkaPlan =>
      'قم بتحميل صورة خلفية مخصصة أو قم بتخصيص تدرجات الألوان.';

  @override
  String get yeniDuyuru => 'إعلان جديد';

  @override
  String get str90Gun3Ay => '90 يومًا (3 أشهر)';

  @override
  String get duyuruSilindi => 'تم حذف الإعلان.';

  @override
  String get hataSnapshoterror => 'الخطأ: snapshot.error';

  @override
  String get yorumGonderilemedi => 'لا يمكن إرسال التعليق.';

  @override
  String get duyuruyuSil => 'إعلان حذف';

  @override
  String get buHikayeyeIlkYorumu => 'كن أول من يعلق على هذه القصة!';

  @override
  String get ilkBolumuYaz => 'اكتب الفصل الأول';

  @override
  String get gelismisDuzenleyici => 'محرر متقدم';

  @override
  String get bildirimIcerigi => 'محتوى الإخطار';

  @override
  String get bolumBasligi => 'عنوان القسم...';

  @override
  String get buHikayeninTelifHaklari =>
      'حقوق الطبع والنشر لهذه القصة مملوكة لي.';

  @override
  String get coinMiktari1 => 'كمية العملات';

  @override
  String get sesEslemeleriKaydedildi => 'تم تسجيل المباريات الصوتية!';

  @override
  String get str3YazarNotuAciklama => '3. ملاحظة / وصف المؤلف (اختياري)';

  @override
  String get kirpBaslangic => 'بداية القطع';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'اربح المال من أعمالك وزد من مكانة المؤلف وشارك في الأحداث.';

  @override
  String get enCokOkunan => 'الأكثر قراءة';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ تم نشر الإعلان المنبثق متعدد اللغات بنجاح!';

  @override
  String get sesliOkumaTts => 'القراءة بصوت عالٍ (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (currencySym)';

  @override
  String get onizleTest => 'معاينة (اختبار)';

  @override
  String get ceviriHatasiE => 'خطأ في الترجمة: ه';

  @override
  String get hataE => 'خطأ: ه';

  @override
  String get sesDosyasiSecilirkenHata => 'خطأ في تحديد ملف صوتي: e';

  @override
  String get konumAlinamadiE => 'فشل في الحصول على الموقع: ه';

  @override
  String get kayitSirasiVerileriniOnarir => 'إصلاحات حفظ بيانات التسلسل.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ تم تسليمه بنجاح لجميع المستخدمين.';

  @override
  String get anaSayfayaDon => 'العودة إلى الصفحة الرئيسية';

  @override
  String get yeniSohbetBaslat => 'ابدأ محادثة جديدة';

  @override
  String get satis => 'بيع';

  @override
  String get vazgec => 'إلغاء';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'اكتب جملة أو اقتباسًا مؤثرًا يجذب انتباه القراء.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'قم بالترقية للحصول على تجربة خالية من الإعلانات وحلقات حصرية والمزيد.';

  @override
  String get koleksiyonAdi => 'إسم المجموعة...';

  @override
  String get yeniYorum => 'تعليق جديد';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'سوف تصبح قصتك مرئية للقراء. هل تريد الاستمرار؟';

  @override
  String get kucult => 'تقليل';

  @override
  String get sistemOnarildiResult => '✅ تم إصلاح النظام: النتيجة[';

  @override
  String get topluSistemMesaji => 'رسالة النظام المجمعة';

  @override
  String get str365Gun1Yil => '365 يومًا (سنة واحدة)';

  @override
  String get burasiHenuzBaglanmadi => 'هذا المكان غير متصل بعد!';

  @override
  String get dileOzelTopluBildirim => 'الإشعارات المجمعة الخاصة باللغة';

  @override
  String get mesajIcerigi => 'محتوى الرسالة';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'الحلقات التي يمكنك الاستماع إليها من الممثلين الصوتيين الرئيسيين';

  @override
  String get ayarlarYakindaEklenecek => 'سيتم إضافة الإعدادات قريبا';

  @override
  String get simdiYukselt => 'قم بالترقية الآن';

  @override
  String get yorumBegenisi => 'الإعجابات بالتعليقات';

  @override
  String get oynatmaHatasiE => 'خطأ في التشغيل: ه';

  @override
  String get gorselAfisUrlIstege => 'عنوان URL للصورة/الشعار (اختياري - مشترك)';

  @override
  String get hemenBaslayalim => 'فلنبدأ الآن!';

  @override
  String get gecersizGorselUrl => '⚠️ عنوان URL للصورة غير صالح';

  @override
  String get ileri => 'التالي';

  @override
  String get gumus => 'الفضة';

  @override
  String get yazarlar => 'المؤلفون';

  @override
  String get siteyeDon => 'العودة إلى الموقع';

  @override
  String get destekYaniti => 'استجابة الدعم';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'مشاركة الاقتباسات في موجز الاكتشاف';

  @override
  String get str1HikayeBaglantisiIstege => '1. رابط القصة (اختياري)';

  @override
  String get usernameStreakGunSeri => '@username • 🔥 مسلسل يوم متواصل • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'يتم تجديدها تلقائيا شهريا';

  @override
  String get ornIncele => 'على سبيل المثال: مراجعة';

  @override
  String get yetiskinIcerik18 => 'محتوى للبالغين (18+)';

  @override
  String get yorumunuzGonderildi => 'لقد تم إرسال تعليقك!';

  @override
  String get baskaBirHikayedenIlham => 'مستوحاة من قصة أخرى';

  @override
  String get baslikVeIcerikBos => 'لا يمكن أن يكون العنوان والمحتوى فارغين!';

  @override
  String get lutfenOnceBirDilde =>
      'يرجى كتابة العنوان والرسالة بلغة واحدة أولاً، ثم الترجمة التلقائية.';

  @override
  String get herkeseGonder => 'أرسل إلى الجميع';

  @override
  String get kapakFotografi => 'صورة الغلاف';

  @override
  String get cikar => 'إزالة';

  @override
  String get henuzYasVerisiBulunmuyor => 'لا توجد بيانات عمرية حتى الآن.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'العنوان (kLanguageNames[selectedLangTab] ؟؟ SelectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => 'الرجاء إدخال اقتباس أو نص تشويقي.';

  @override
  String get mesajiniz => 'رسالتك...';

  @override
  String get hataOlustuE => 'حدث خطأ: ه';

  @override
  String get bildirimlerGonderiliyor => '🚀 جارٍ إرسال الإشعارات...';

  @override
  String get yalnizcaCodex => 'الدستور الغذائي فقط';

  @override
  String get toplulugunEnCokOkudugu =>
      'القصص التي يقرأها المجتمع ويتحدث عنها أكثر من غيرها';

  @override
  String get ortakliktanCikar => 'الخروج من الشراكة';

  @override
  String get bolumKaydedildi => 'تم تسجيل الحلقة';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'الوصول إلى أدوات إدارة النظام والإشراف والتمويل والعرض.';

  @override
  String get alintilandi => 'مقتبس';

  @override
  String get dahaFazlaGor => 'شاهد المزيد';

  @override
  String get sihirbazlaBaslaGiris2 => 'ابدأ بالمعالج (مقدمة + نهايتين)';

  @override
  String get str1Gun => '1 يوم';

  @override
  String get gorselGonder => 'إرسال الصورة';

  @override
  String get bekleyenAbonelikBasvurusuYok => 'لا توجد طلبات اشتراك معلقة.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ قصص وروايات صوتية';

  @override
  String get bolumSilindi => 'تم حذف القسم';

  @override
  String get ornHarikaHaber => 'على سبيل المثال: أخبار عظيمة! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'تفاصيل قصتك ومشاركتها مع العالم';

  @override
  String get hikayeleriniKesfetYazVe => 'اكتشاف وكتابة ومشاركة قصصك.';

  @override
  String get hikayeyiGoruntule => 'عرض القصة';

  @override
  String get bildirimBasligi => 'عنوان الإخطار';

  @override
  String get ornYeniBolumYayinlandi =>
      'على سبيل المثال: تم إصدار الحلقة الجديدة، اقرأها الآن! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'الكتاب اللامعين الجدد في المجتمع';

  @override
  String get silinecek => 'سيتم حذفها';

  @override
  String get buPaneleErismekIcin =>
      'يجب عليك تسجيل الدخول للوصول إلى هذه اللوحة.';

  @override
  String get str2AlintiTeaserMetni => '2. اقتباس ونص تشويقي';

  @override
  String get henuzAktifOkurVerisi => 'لا توجد بيانات قارئ نشط حتى الآن.';

  @override
  String get tirnakIcineAl => '❝ أرفقها بين علامتي اقتباس';

  @override
  String get ornBolum4 => 'على سبيل المثال: الفصل 4';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ تم تحديث إعلان متعدد اللغات!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ حساب عدد المستخدمين المحدثين، وإصلاح الملف الشخصي المفقود!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'اللآلئ المخفية ذات الدرجات العالية في انتظار اكتشافها';

  @override
  String get fiyat => 'السعر (\\)';

  @override
  String get kirpBitisSil => 'نهاية القطع (حذف)';

  @override
  String get kapsamliSistemOnarimi => 'إصلاح شامل للنظام';

  @override
  String get romanVeyaOykuKurgusu => 'إنشاء رواية أو قصة قصيرة';

  @override
  String get str4GorselDegradeTasarimi => '4. التصميم البصري والتدرج';

  @override
  String get henuzBolumEklenmemis => 'لم تتم إضافة أي فصول حتى الآن.';

  @override
  String get lutfenBirAlintiVeya1 => 'الرجاء كتابة اقتباس أو دعاية مغالى فيها.';

  @override
  String get teaserPaylas => 'مشاركة الجملة التشويقية';

  @override
  String get monetizationAndResponsibilities => 'كسب المال والشراء والمسؤوليات';

  @override
  String get voiceMappingsSaved => 'تم تسجيل المباريات الصوتية!';

  @override
  String get storyLinkOptional => '1. رابط القصة (اختياري)';

  @override
  String get quoteTeaserTextTitle => '2. اقتباس ونص تشويقي';

  @override
  String get writeCatchySentenceOrQuote =>
      'اكتب جملة أو اقتباسًا مؤثرًا يجذب انتباه القراء.';

  @override
  String get authorNoteOptional => '3. ملاحظة / وصف المؤلف (اختياري)';

  @override
  String get addShortNoteOrContext => 'يمكنك إضافة حاشية سفلية أو سياق مختصر.';

  @override
  String get imageAndGradientDesign => '4. التصميم البصري والتدرج';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'قم بتحميل صورة خلفية مخصصة أو قم بتخصيص تدرجات الألوان.';

  @override
  String get copyrightBelongsToMe => 'حقوق الطبع والنشر لهذه القصة مملوكة لي.';

  @override
  String get matureContent18 => 'محتوى للبالغين (18+)';

  @override
  String get storyContainsMatureContent =>
      'تحتوي هذه القصة على محتوى للبالغين.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'سلسلة حصرية لا يمكنك قراءتها إلا على Codex';

  @override
  String get mostReadAndDiscussedStories =>
      'القصص التي يقرأها المجتمع ويتحدث عنها أكثر من غيرها';

  @override
  String get top10ReadStories => 'أكثر 10 قصص قراءة';

  @override
  String get audioStoriesAndNarrations => '🎙️ قصص وروايات صوتية';

  @override
  String get episodesNarratedByMasters =>
      'الحلقات التي يمكنك الاستماع إليها من الممثلين الصوتيين الرئيسيين';

  @override
  String get magicAdventureSchoolUniverses =>
      'السحر والمغامرة والمدرسة والأكوان الغامرة';

  @override
  String get newShiningAuthorsOfCommunity => 'الكتاب اللامعين الجدد في المجتمع';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'اللآلئ المخفية ذات الدرجات العالية في انتظار اكتشافها';

  @override
  String get manageAccountSecurityPreferences =>
      'إدارة أمان حسابك وتفضيلات المستخدم.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'اربح المال من أعمالك وزد من مكانة المؤلف وشارك في الأحداث.';

  @override
  String get platformRulesTermsPrivacy =>
      'قواعد المنصة وشروط الاستخدام وسياسات الخصوصية.';

  @override
  String get accessAdminToolsAndFinance =>
      'الوصول إلى أدوات إدارة النظام والإشراف والتمويل والعرض.';

  @override
  String get startNewStory => 'ابدأ قصة جديدة';

  @override
  String get createNovelOrStoryPlot => 'إنشاء رواية أو قصة قصيرة';

  @override
  String get shareQuoteInExploreFeed => 'مشاركة الاقتباسات في موجز الاكتشاف';

  @override
  String get supportReply => 'استجابة الدعم';

  @override
  String get invalidImageUrlWarning => '⚠️ عنوان URL للصورة غير صالح';

  @override
  String get incomeHeader => 'الدخل';

  @override
  String get expenseHeader => 'يذهب';

  @override
  String get salesHeader => 'بيع';

  @override
  String get bulkSystemMessage => 'رسالة النظام المجمعة';

  @override
  String get sendsNotificationToAllUsers => 'يرسل إشعارًا لجميع المستخدمين.';

  @override
  String get languageSpecificBulkNotification =>
      'الإشعارات المجمعة الخاصة باللغة';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'يرسل إشعارات زهرة الرموز التعبيرية وفقًا للغة جهاز المستخدمين.';

  @override
  String get updateRankings => 'تحديث الترتيب';

  @override
  String get repairsRecordOrderData => 'إصلاحات حفظ بيانات التسلسل.';

  @override
  String get comprehensiveSystemRepair => 'إصلاح شامل للنظام';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'يقوم بحذف كافة البيانات المخفية ومزامنة العدادات مع البيانات الحقيقية.';

  @override
  String get coverPhotoLabel => 'صورة الغلاف';

  @override
  String get coverPhotoDesc =>
      'صورة كبيرة ستظهر في الجزء العلوي من ملفك الشخصي. الموصى بها: 1500 × 500 بكسل';

  @override
  String get profilePhotoLabel => 'صورة الملف الشخصي';

  @override
  String get profilePhotoDesc =>
      'الصورة الرمزية الدائرية التي ستظهر في قصصك وتعليقاتك.';

  @override
  String get silverTier => 'الفضة';

  @override
  String get goldTier => 'ذهب';

  @override
  String get payAction => 'ادفع';

  @override
  String get deleteStoryPermanentlyDesc =>
      'لا يمكن التراجع عن هذا الإجراء. تم حذف قصتك وفصولها وشخصياتها بالكامل.';

  @override
  String get sendAction => 'إرسال';

  @override
  String get quotedLabel => 'مقتبس';

  @override
  String get likesLabel => 'مثل';

  @override
  String get commentLikesLabel => 'الإعجابات بالتعليقات';

  @override
  String get newReplyLabel => 'رد جديد';

  @override
  String get chaptersHeader => 'الأقسام';

  @override
  String get appearanceHeader => 'عرض';

  @override
  String get libraryNav => 'مكتبة';

  @override
  String get evetOkumaEkraninda => 'نعم! على شاشة القراءة';

  @override
  String get epikDunyalar => 'عوالم ملحمية';

  @override
  String get kaldiginYerdenDevamEt => 'استمر من حيث توقفت';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'كان الوقت وهمًا. كنا روحين ضائعتين في هذا الوهم.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'لتعديل إعدادات التسعير، يجب عليك أولاً نشر عمل أصلي مدفوع الأجر من بوابة المؤلف.';

  @override
  String get danAlmakGerekebilirVeya =>
      'قد تحتاج إلى الحصول عليه من MainScreen أو ببساطة';

  @override
  String get sifremiUnuttum => 'هل نسيت كلمة المرور الخاصة بي؟';

  @override
  String get kalbimeDanisirim => 'أستشير قلبي';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World هو قسم خاص يسمح لك بتفصيل عالم القصة. تحتوي على ثلاث علامات تبويب:\\n\\n• الشخصيات: الملفات الشخصية والخصائص والعلاقات بين الشخصيات في القصة.\\n• العالم والقاموس: المصطلحات والأماكن والمفاهيم الخاصة بالقصة.\\n• المخطط الزمني: الترتيب الزمني للأحداث في القصة.\\n\\nفي صفحة تفاصيل القصة.';

  @override
  String get tartismaCodex => 'مناقشة - الدستور الغذائي';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount الفصل';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'خطأ في شارة التأليف: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$widget.userId';
  }

  @override
  String get performansMetrikleri => 'مقاييس الأداء';

  @override
  String get hikayeDiliniSecin => 'اختر لغة القصة';

  @override
  String get maceraVeKesif => 'المغامرة والاستكشاف';

  @override
  String get baglanmadi => 'غير متصل!';

  @override
  String get islemIptalEdildi => 'تم إلغاء الصفقة.';

  @override
  String get googlePlayStoreGuvenli => 'متجر Google Play الدفع الآمن';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs مستخدم مسجل';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'يجب أن يكون وقت النهاية قبل البداية!';

  @override
  String get kuslar => 'الطيور';

  @override
  String get ispanya => 'اسبانيا';

  @override
  String get ctrOrani => 'معدل نسبة النقر إلى الظهور';

  @override
  String get premium => 'قسط\\';

  @override
  String get hizliGecildi => 'كان الأمر سريعًا';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'افتح باستخدام عملات $coinCost';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'تمت الإضافة: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'خطأ في معالج رسالة الخلفية: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'خصم الشراء بالجملة (الكتاب بأكمله)';

  @override
  String get aytugCan => 'أيتوج كان';

  @override
  String get empatiVeSefkat => 'التعاطف والرحمة';

  @override
  String get yetersizBakiyeVeyaBir => 'الأموال غير كافية أو حدث خطأ.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'اجعل هذا القسم خاصًا بالمشتركين لديك فقط.';

  @override
  String get codexCoinPackage => 'حزمة عملة الدستور الغذائي';

  @override
  String get muzikZatenCaliyor => 'الموسيقى قيد التشغيل بالفعل.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 تصحيح أخطاء ProfileCheckWrapper: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'تقارير المبيعات';

  @override
  String get subscriptionpricecoins => 'سعر الاشتراكعملات';

  @override
  String get goToProfileSettings =>
      'انتقل إلى ملف التعريف > الإعدادات > اللغة للتبديل بين اللغات التركية والإنجليزية واللغات المدعومة الأخرى.';

  @override
  String get hakkimizda => 'عنا';

  @override
  String get kategori => 'الفئة';

  @override
  String get guvendigimInsanlaraSorarim => 'أسأل الناس الذين أثق بهم';

  @override
  String get kalpCarpintisi => 'خفقان القلب';

  @override
  String get sistemTemaAyarlari => 'إعدادات النظام والموضوع';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x السرعة';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '- عملات رسوم المنصة \$';
  }

  @override
  String get butonuylaErisebilirsiniz => 'يمكنك الوصول إليه عن طريق الزر.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'إذا كنت لا ترى البريد الإلكتروني في صندوق الوارد الخاص بك، يرجى التحقق من مجلد **البريد العشوائي** الخاص بك.';

  @override
  String diffindaysgOnce(Object diff) {
    return 'منذ $diff.inDaysg';
  }

  @override
  String get savastaHangiSilahiSecersin => 'أي سلاح ستختار في المعركة؟';

  @override
  String get insanSesiniOnPlana => 'يجلب صوت الإنسان إلى الواجهة';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'لإنشاء قصتك الأولى';

  @override
  String get aylikAbonelik => 'الاشتراك الشهري';

  @override
  String get gonderiniYenidenPaylasti => '] قام بإعادة نشر مشاركتك.';

  @override
  String get elaraYilmaz => 'إيلارا يلماز';

  @override
  String populerAkisHatasiE(Object e) {
    return 'خطأ في الدفق الشائع: $e';
  }

  @override
  String get istatistiklerPerformans => 'الإحصائيات والأداء';

  @override
  String get butonunuKullanin => 'استخدم الزر.';

  @override
  String get morRuya => 'الحلم الأرجواني';

  @override
  String get ruyalarindaNeGorursun => 'ماذا ترى في أحلامك؟';

  @override
  String get liderBenYonetirim => 'القائد - أنا أقود';

  @override
  String get studyoYankisi => 'استوديو صدى';

  @override
  String get yazarinMelekYatirimcisiOl => 'كن المستثمر الملائكي للمؤلف';

  @override
  String get str45CodexCoinsCredited =>
      'يتم إضافة 45 عملة Codex إلى حسابك تلقائيًا كل شهر.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'يمكنك الوصول إلى إشعاراتك من أيقونة الجرس في الشريط العلوي. ستتلقى إشعارات بالأحداث مثل المتابعين الجدد وإعجابات الحلقة والتعليقات والمطابقات.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'ابدأ بكتابة فصولك باختيار أحد التنسيقات. يمكنك تنسيق النص الخاص بك باستخدام محرر النص المنسق المتقدم.';

  @override
  String get baskalariniKorumayaCalisirim => 'أحاول حماية الآخرين';

  @override
  String get hikayeninBuKisminiHenuz => 'لم تكتب هذا الجزء من القصة بعد..';

  @override
  String get digerBelirtilmemis => 'أخرى/غير محدد';

  @override
  String get hikayeTamamlandiMi => 'هل القصة كاملة؟';

  @override
  String errorFetchingProfileE(Object e) {
    return 'خطأ في جلب الملف الشخصي: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'يمكنك حذف حسابك نهائيًا من الملف الشخصي > الإعدادات > إدارة الحساب. مطلوب التحقق من كلمة المرور للحذف. لا يمكن التراجع عن هذا الإجراء وسيتم حذف جميع قصصك وتعليقاتك وبياناتك نهائيًا.';

  @override
  String get abonelikBasarili => 'الاشتراك ناجح!';

  @override
  String get esi => 'زوجة';

  @override
  String get sirlar => 'أسرار';

  @override
  String get enKaliteliGorunumIcin =>
      'للحصول على أفضل جودة عرض، نوصي باختيار صورة بنسبة 1:1 (مربع) وحجمها 1080 × 1080 بكسل على الأقل.';

  @override
  String get rusca => '🇷🇺 الروسية (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'وصف موجز (ملخص / دعاية مبسطة)';

  @override
  String get kalkisaSonOnSaniye =>
      'عشر ثوان حتى الإقلاع. لم أنظر إلى الوراء حتى أصبح العالم نقطة زرقاء صغيرة بالأسفل. كنا آخر الناس على قيد الحياة.';

  @override
  String get ogle => 'ظهرا';

  @override
  String get eserUcretlendirmesi => 'تسعير العمل';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays يوم';
  }

  @override
  String get birYereBaglanmadiSecmek => 'غير متصل بأي مكان (انقر للاختيار)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'المستثمرون الملائكيون للقصة (بوس وول)';

  @override
  String get yonetimPaneli => 'لوحة الإدارة';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'تم إرسال رسالة التحقق بالبريد الإلكتروني مرة أخرى. يرجى التحقق من البريد الوارد الخاص بك.';

  @override
  String get yeniProfilCercevenAktif => 'إطار ملفك الشخصي الجديد نشط!';

  @override
  String get karanlikOrmanaDogruKossun => 'دعه يركض نحو الغابة المظلمة';

  @override
  String get yasSiniri => 'الحد العمري';

  @override
  String get kategori1 => 'الفئة *';

  @override
  String get seftali => '🍑 خوخ';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return 'عملات معدنية \$';
  }

  @override
  String get basarili => 'ناجح';

  @override
  String get ispanyolcaEs => 'الإسبانية (إسبانيا)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'تتم إزالة جميع الإعلانات، تجربة القراءة دون انقطاع.';

  @override
  String get ortalamaOkunmaHikaye => 'متوسط القراءات/القصص';

  @override
  String get derinSulardaGecenBir => 'صراع من أجل البقاء في المياه العميقة.';

  @override
  String get cevrimici => ') • عبر الإنترنت';

  @override
  String get gecmistenSil => 'حذف من التاريخ';

  @override
  String get sosyalMedyaBaglantilar => 'وسائل التواصل الاجتماعي والروابط';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle موجود الآن! ابدأ القراءة الآن.';
  }

  @override
  String get userProfileSynced => '👤 تمت مزامنة ملف تعريف المستخدم';

  @override
  String get kapakResmi => 'صورة الغلاف';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - الملف الشخصي - Codex';
  }

  @override
  String get yazili => 'مكتوب';

  @override
  String get tartismaKonusu => 'موضوع المناقشة';

  @override
  String get googlePlayUzerinden => 'عبر جوجل بلاي';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'استمع من $widget.storyTitle - $widget.chapterTitle\\n$formatDuration(_position):\\n$link';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%\$ خصم خصم بالجملة';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'الفقرات.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'عنوان القصة';

  @override
  String get hizSpeed => 'السرعة';

  @override
  String get yeniMesajYaz => 'اكتب رسالة جديدة';

  @override
  String get yildizTozuGunlukleri => 'سجلات ستاردست';

  @override
  String get affederimHerkesHataYapar => 'أنا آسف، الجميع يرتكب أخطاء';

  @override
  String get topluBildirimGonder => 'إرسال إشعار جماعي';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'Profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'الجزيرة الغامضة: الخطوة الأولى';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$fileName.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'تم منح إذن الإخطار!';

  @override
  String get magarayaSaklan => 'الاختباء في الكهف';

  @override
  String get arabic1 => 'العربية';

  @override
  String get kitapOkurArastirmaYaparim => 'أقرأ الكتب وأجري الأبحاث.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return 'عملات $chapterPrice / Chapter';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(views) مشاهدات';
  }

  @override
  String get earnedcoins => 'عملات مكتسبة';

  @override
  String get birHikayeninDetaySayfasinda => 'في صفحة تفاصيل القصة';

  @override
  String get arkadaslarimlaVakitGeciririm => 'أقضي الوقت مع أصدقائي';

  @override
  String get geriBildirimlerIletisim => 'ردود الفعل والاتصال';

  @override
  String get aylikAbonelikUcretiCodex =>
      'رسوم الاشتراك الشهري (عملة الدستور الغذائي):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'خطأ في حذف الإشعارات المجمعة (ربما تم حذف بعضها بالفعل): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'يمكنك إنشاء قصة جديدة بالضغط على الزر. أضف العنوان وصورة الغلاف والفئة والعلامات ومعلومات الشخصية إلى قصتك. ثم';

  @override
  String get satinAlmalarGeriYukleniyor => 'جارٍ استعادة عمليات الشراء...';

  @override
  String get bolumlerHalinde => 'في الأقسام';

  @override
  String get okumaEkranininAltKismindaki =>
      'يمكنكم التعليق على الحلقة بالضغط على أيقونة التعليق الموجودة أسفل شاشة القراءة. يمكنك أيضًا تحديد فقرة في النص وترك تعليق مضمن مباشرةً على هذا القسم.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ خطأ في مزامنة ملف تعريف المستخدم: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'خطأ في إحصائيات المزامنة الصامتة: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'المتصدرين الأسبوعية';

  @override
  String get toplamBegeni => 'إجمالي الإعجابات';

  @override
  String get okuyucuSeviyeGruplariRpg => 'مجموعات مستوى القارئ (RPG)';

  @override
  String get ingilizceEn => 'الإنجليزية (إن)';

  @override
  String get dunyayiDegistirenBirBulusla => 'مع الاختراع الذي غير العالم';

  @override
  String get mutluDonus => 'عودة سعيدة';

  @override
  String get terkSayisi => 'عدد المتسربين';

  @override
  String get karanlikSular => 'المياه المظلمة';

  @override
  String get studyoMikseri => 'خلاط الاستوديو';

  @override
  String get golgeSehir => 'مدينة الظل';

  @override
  String get hikayeBasariylaYayinlandi => 'تم نشر القصة بنجاح!';

  @override
  String get zirveOdakClimax => 'التركيز على القمة (الذروة)';

  @override
  String get okumayaHazirMisin => 'هل أنت مستعد للقراءة؟';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'أضف مؤلفين مشاركين يمكنك كتابة قصتك أو تحريرها معهم.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'تغييرات اسم المستخدم مقيدة. بعد $days يمكنك اختيار اسم جديد.';
  }

  @override
  String get oldumSenHangiKaraktersin => 'أصبحت ]! أي شخصية أنت؟ #الدستور';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'عندما وقفت على الحافة الأخيرة للكون، لم يبق هناك شيء لأنظر إليه.';

  @override
  String get kitaplar => 'كتب';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 ملف تعريف المستخدم المخبأ: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin هي عملة افتراضية داخل التطبيق. يمكنك الربح بالطرق التالية:\\n\\n• تسجيل الدخول اليومي\\n• قراءة القصص\\n• التعليق\\n• الحصول على شارات الإنجاز\\n• الحصول على مرتبة عالية في لوحة المتصدرين\\n\\nأيضًا متجر العملات\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'يمكنك إرسال إكرامية عملة معدنية إلى المؤلف من خلال النقر على الأيقونة. إنها طريقة رائعة لدعم المؤلف.';

  @override
  String get tumVerileriToplarim => 'أقوم بجمع كافة البيانات';

  @override
  String get matchBenzerOkumaZevklerine =>
      'المطابقة هي ميزة اجتماعية تتيح لك التوافق مع القراء الآخرين الذين لديهم أذواق قراءة مماثلة. يمكنك الإعجاب بالمستخدمين الآخرين أو تجاوزهم باستخدام واجهة التمرير التي تشبه Tinder. إذا كان هناك إعجاب متبادل، فستتم مطابقتك ويمكنك بدء محادثة مباشرة. يمكنك تحديد معايير النوع واللغة المفضلة لديك من خلال إعدادات التصفية.';

  @override
  String get populer => 'شعبية';

  @override
  String get dunya => 'العالم';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'لم تقم بإضافة قرار القارئ بعد.\\nيمكنك إضافة طريقتين مختلفتين كحد أقصى.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'تعذر إنشاء مشغل الصوت: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'تتم إدارة الاشتراك من خلال Google Play. سيتم تجديده تلقائيًا ما لم يتم إلغاؤه قبل 24 ساعة على الأقل من تاريخ انتهاء الصلاحية.';

  @override
  String get buyu => 'سحر';

  @override
  String get yuksekOnemliBildirimler => 'إشعارات هامة عالية';

  @override
  String get isimsiz => 'بدون عنوان';

  @override
  String get belcika => 'بلجيكا';

  @override
  String get ucretlendirmeBasariylaGuncellendi => 'تم تحديث الأسعار بنجاح! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'سنرسل إليك رابطًا أفضل عبر البريد الإلكتروني. قم بفحص رسائلك البريدية (ورسائل البريد العشوائي) وانقر فوق الزر \"سحب\" على الرابط.';

  @override
  String get degradeRengiSecin => 'اختر لون التدرج';

  @override
  String get yazardanOzel => '📖خاص من المؤلف';

  @override
  String get ozelLinkUrlHttps => 'عنوان URL للرابط المخصص (https://...)';

  @override
  String get etiketler => 'العلامات';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ تم إصلاح النظام: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'سأتخذ الإجراء على الفور';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'خطأ في البحث عن القصة: $e';
  }

  @override
  String get bildirim => 'إشعار';

  @override
  String get hayattaEnOnemliDegerin => 'ما هي أهم قيمة لديك في الحياة؟';

  @override
  String get buBolumSadeceYazarin =>
      'هذا القسم حصري لمشتركي المؤلف فقط. يجب عليك الاشتراك مع المؤلف لقراءتها.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] رد على التعليق: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$currentUserId';
  }

  @override
  String get iconInTheReading =>
      'أيقونة في شاشة القراءة لإرسال عملة معدنية إلى المؤلف. إنه\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'لم يتم التحقق من البريد الإلكتروني بعد. الرجاء الضغط على الرابط في صندوق الوارد الخاص بك.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'قم بإدراج وإدارة المستخدمين الذين قمت بحظرهم.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'لم أستطع أن أرفع عيني عنه. لقد كنا نحن الاثنان فقط تحت المطر وكان الأمر كما لو أن الوقت قد توقف.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'يعد Podcast Studio أداة احترافية تتيح لك تسجيل قصتك بالصوت. يمكنك تسجيل الصوت وإيقافه مؤقتًا وإضافة علامات وضبط السرعة وتعديل التسجيل. يمكن إضافة الأصوات المسجلة إلى أجزاء من قصتك كسرد صوتي.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'فشل إرسال البريد الإلكتروني لإعادة التعيين:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'خطأ: $logs\\n$failStackTrace';
  }

  @override
  String get tamamlandi => 'تم!';

  @override
  String get instagramKullaniciAdi => 'اسم مستخدم انستقرام';

  @override
  String get reenviarEmailDeVerificaco =>
      'Reenviar البريد الإلكتروني أيضا التحقق';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'الرسالة المستلمة في الخلفية: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'خطأ في إنشاء الدردشة: لم يتم العثور على بيانات المستخدم';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- تاريخ الميلاد=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'لم يتم العثور على البرنامج المساعد الصوتي فقط: $e';
  }

  @override
  String get profildekiKanalAdi => 'اسم القناة في الملف الشخصي';

  @override
  String get yonet => 'إدارة';

  @override
  String get yazarAdiVeyaKullanici => 'أدخل اسم المؤلف أو اسم المستخدم';

  @override
  String get hikayeAyarlariMetaVerileri => 'إعدادات القصة والبيانات الوصفية';

  @override
  String get toplulukGundemi => 'أجندة المجتمع';

  @override
  String get userProfileSynced1 => '✅ تمت مزامنة ملف تعريف المستخدم';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'خطأ في البحث عن الوسيطة: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'إذا اكتملت قصتك، قم بتشغيل هذا الخيار.';

  @override
  String countKullanici(int count, String pct) {
    return '$count users (%$pct)';
  }

  @override
  String get caylak => 'مبتدئ';

  @override
  String get baslangicSecildiIlerletip => 'البدء المحدد. تقدم';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'بمجرد التأكيد، سيتم خصم المبلغ المحدد من محفظتك. دعمكم يصل إلى المؤلف مباشرة!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'خدمة الموسيقى غير متاحة - تم تخطيها.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'لم يتم العثور على ملف الإدخال: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'لديك قناة بالفعل. يمكنك إنشاء قناة واحدة فقط.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ أكثر المستخدمين نشاطًا ووقت القراءة';

  @override
  String get toplamBolum => 'القسم الإجمالي';

  @override
  String get emailAdresineBirDogrulama =>
      'لقد أرسلنا رابط التحقق إلى email. يرجى التحقق من صندوق الوارد الخاص بك (والرسائل غير المرغوب فيها) وانقر على الرابط.';

  @override
  String get isiHaritasi => 'خريطة الحرارة';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'في القصص التفاعلية، يحدد القراء مسار القصة من خلال الاختيارات التي يقومون بها.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'يمكن للمؤلفين تحويل بعض دخل العملة من أقسامهم المقفلة إلى أموال حقيقية. يمكنك رؤية إجمالي أرباحك والخصومات الضريبية وصافي الأرباح على شاشة محفظتك. يمكنك إنشاء طلب سحب عندما تصل إلى الحد الأدنى للمبلغ.';

  @override
  String get favoriRepligimOldu => 'لقد أصبح خطي المفضل';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'نص الإعلان ($kLanguageNames[selectedLangTab] ??selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return 'عملات السعر المحلي \$';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'اقرأ الآلاف من القصص الأصلية، واكتب عالمك الخاص، وتفاعل مع مجتمع كبير من القراء.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return 'منذ $diff.inMinutes دقيقة';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'خطأ في ملف تعريف المستخدم: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'ما هو رد فعلك الأول عندما تواجه خطرا ما؟';

  @override
  String get maincharacters => 'mainCharacters';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ التوزيع بين المدن والدول';

  @override
  String get deniseFrancais => 'دينيس (الفرنسية)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'الوصول إلى جميع الأدوات الإدارية بما في ذلك الإحصائيات والمبيعات وطلبات السحب وتأكيدات المؤلف وواجهة المتجر وإعدادات النظام.';

  @override
  String get kelimelerDiplomasiEnIyi => 'الكلمات - الدبلوماسية هي أفضل سلاح';

  @override
  String get barisGetirenBirLider => 'كقائد يجلب السلام';

  @override
  String get abonelikBasvurulari => 'تطبيقات الاشتراك';

  @override
  String get icerikBos => 'المحتوى فارغ...';

  @override
  String get silver => 'فضي';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'user_profile_$userId';
  }

  @override
  String get finansalGelirPipeline => 'خط أنابيب الدخل المالي';

  @override
  String get emojiEkleHizliDokun => 'إضافة رموز تعبيرية (النقر السريع):';

  @override
  String get ortalamaBegeniHikaye => 'متوسط الإعجابات/القصص';

  @override
  String get murdum => '🌙 البرقوق';

  @override
  String get epostamiDogruladim => 'لقد قمت بالتحقق من بريدي الإلكتروني';

  @override
  String get buEserUcretsizdirGelir =>
      'هذا العمل مجاني. لكي تتمكن من رؤية إحصائيات الإيرادات، يجب عليك جعل المنتج مميز/مدفوع من لوحة الإعدادات.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'فتح جميع الفصول لعملات السعر \$؟ (خصم 20%!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'فشل جلب عداد المستخدم في CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'قيد المراجعة';

  @override
  String get premiumUyeliginizAktif => 'عضويتك المميزة نشطة!';

  @override
  String get enPopuler => 'الأكثر شعبية';

  @override
  String get ispremium => 'com.isPremium';

  @override
  String get bizeUlasin => 'اتصل بنا';

  @override
  String get sesiTakipEt => 'اتبع الصوت';

  @override
  String get startingCharacterSession => '🤖بدء جلسة الشخصيات...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'خطأ في تحميل الملف الشخصي: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'يمكنك الدردشة وجهًا لوجه مع مستخدمين آخرين عبر المراسلة داخل التطبيق. يمكنك أيضًا المشاركة في الدردشات الجماعية من خلال الانضمام إلى قنوات المجتمع. يتم تنظيم القنوات حول موضوعات محددة.';

  @override
  String get yeniKesifler => '✨ اكتشافات جديدة';

  @override
  String get okumaAlaniGenisligi => 'عرض منطقة القراءة';

  @override
  String kesfetHatasiE(Object e) {
    return 'اكتشاف الخطأ: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'تقوم لوحة المتصدرين بتصنيف المؤلفين وفقًا لمقاييس مختلفة:\\n\\n• عدد الكلمات\\n• عدد الأعمال\\n• عدد القراءات\\n• عدد الفصول\\n• نتيجة المراجعة\\n• عدد التعليقات\\n• عدد المتابعين\\n\\nيمكنك التصفية عن طريق تحديد مقاييس مختلفة. يتم عرض أفضل 3 مستخدمين خصيصًا على المنصة.';

  @override
  String get bolumBasinaUcret => 'السعر لكل حلقة';

  @override
  String diffindaysGunOnce(Object diff) {
    return 'منذ $diff.inDays من الأيام';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) كن داعمًا باستخدام Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'تعليقات نمط الدستور الغذائي';

  @override
  String get uyariDallananHikayelerYazmak =>
      'تحذير: كتابة القصص المتفرعة تتطلب التركيز والتخطيط الجاد. وهو نوع صعب للغاية. يوصى به فقط للكتاب ذوي الخبرة.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'يمكنك تشغيل وضع القراءة بصوت عالٍ من خلال النقر على أيقونة مكبر الصوت في شريط الأدوات على شاشة القراءة. يقرأ التطبيق القسم بصوت عالٍ لك. يمكنك ضبط سرعة القراءة وحجمها. يتم حفظ تقدمك تلقائيًا.';

  @override
  String get kategoriOlustur => 'إنشاء فئة';

  @override
  String get premiumexpirydate => 'premiumExpiryDate';

  @override
  String get premiumSubscriptionProductNot =>
      'لم يتم العثور على منتج الاشتراك المميز';

  @override
  String get buOzellikSuAn => 'هذه الميزة معطلة حاليا من قبل المسؤول.';

  @override
  String get premiumBenefits => 'فوائد متميزة';

  @override
  String get katiliSimdiAnladim => 'لقد فهمت القاتل الآن';

  @override
  String get gemiSeniFarkEtti =>
      'السفينة لاحظتك! لقد تم لم شملك مع عائلتك ومنزلك بأمان.';

  @override
  String get onceki => 'السابق';

  @override
  String get satirAraligi => 'تباعد الأسطر';

  @override
  String get str0Bolum => '] ؟؟ 0 القسم';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'يمكنك تحديث اسم المستخدم والسيرة الذاتية والملف الشخصي وصورة الغلاف عن طريق النقر فوق الزر.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'خطأ في التهيئة: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'لا يمكن استعادة المشتريات: $e';
  }

  @override
  String get guncellendi => 'تم التحديث';

  @override
  String get ozetBlurb => 'الملخص / نبذة';

  @override
  String get henuzAktifVeyaKayitli => 'لا توجد إعلانات نشطة أو مسجلة حتى الآن';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'يتيح لك Codex AI إجراء محادثة مدعومة بالذكاء الاصطناعي مع شخصيات القصة. يعمل نموذج الذكاء الاصطناعي مباشرة على جهازك (Codex AI 2B)، ولا يتطلب الإنترنت ولا تغادر بياناتك جهازك. يمكنك الوصول إلى دردشة الشخصيات من صفحة تفاصيل القصة.';

  @override
  String get gencKizEdebiyati => 'أدب الفتيات الصغيرات';

  @override
  String get coinbalance => 'com.coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'قسم الصوت: $titleController.text ($formattedTime)';
  }

  @override
  String get tumunuGor => 'شاهد الكل >';

  @override
  String get bilgiler => 'معلومات';

  @override
  String get aksam => 'مساء';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'أدخل عنوان بريدك الإلكتروني لتلقي رابط إعادة تعيين كلمة المرور.';

  @override
  String bolumlerChapterslength(int count) {
    return 'الفصول ($count.length)';
  }

  @override
  String get bilinmiyor => 'غير معروف';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'افحص قرائك وتفاعلاتك ومخطط نمو قصتك.';

  @override
  String get kaydirarakHikayeKesfet => 'اكتشف القصص عن طريق الضرب';

  @override
  String get dil => 'اللغة *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'خطأ في إعداد الصوت: $e';
  }

  @override
  String get estetikOkumaTemalari => 'مواضيع القراءة الجمالية';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] علق على منشوره: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun => 'العالم الرقمي للأدب والخيال';

  @override
  String get vitrinIcerik => 'العرض والمحتوى';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'الحلقة الصوتية: $chapterTitle ؟؟';
  }

  @override
  String get yonetimMenusu => 'قائمة الإدارة';

  @override
  String get ozelKoleksiyonlar => 'مجموعات خاصة';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'اكتب علامة وأدخل';

  @override
  String badgeResetHatasiE(Object e) {
    return 'خطأ في إعادة تعيين الشارة: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - فصل جديد!';
  }

  @override
  String get characterThoughts => 'أفكار الشخصيات';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. الفصل';
  }

  @override
  String hataOlustu(String error) {
    return 'An error occurred: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return 'مناقشة $authorName - Codex';
  }

  @override
  String get fiyatUsd => 'السعر (\$ دولار)';

  @override
  String get gunBatimi => 'غروب الشمس';

  @override
  String get netKazanc => 'صافي الأرباح';

  @override
  String get onceAnalizEderim => 'أقوم بالتحليل أولاً';

  @override
  String get kapiCalma => 'طرق الباب';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'عندما أغلقت جميع الأبواب، بدأت النجوم تتألق من خلال النوافذ.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'تم إنشاء أفضل تصنيفات البريد الإلكتروني. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'العمر 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'تتبع رصيدك وإدارة طلبات الدفع الخاصة بك.';

  @override
  String get kapagiDegistir => 'استبدال الغطاء';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'خطأ في تسجيل الدخول إلى Apple: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'خطأ في حفظ الملف الشخصي الكامل: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [تشخيصي] ملف التحقق من ملف التعريف -> إرجاع شاشة المصادقة';

  @override
  String get abonelereOzelAvantajlar => 'مزايا خاصة للمشتركين:';

  @override
  String get cinsiyetDagilimi => 'التوزيع بين الجنسين';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 شارة الزعيم الخاصة التي تتألق في التعليقات والملف الشخصي';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'خطأ في التخلص من اللاعب: $e';
  }

  @override
  String get youCanCreateReading =>
      'يمكنك إنشاء قوائم قراءة من ملفك الشخصي أو من قسم الاستكشاف. أنشئ مجموعات ذات طابع خاص لمشاركتها مع مستخدمين آخرين (على سبيل المثال،';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'خطأ في تحميل المحرر: $e';
  }

  @override
  String get yazarStudyosu => 'استوديو الكاتب';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'تعرف على كيفية معالجة بياناتك.';

  @override
  String get yoneticiPaneliCodex => 'لوحة الإدارة - الدستور الغذائي';

  @override
  String get aliciBulunamadi => 'لم يتم العثور على المشتري';

  @override
  String get buHikayeyiVeDiger =>
      'لقراءة هذه القصة والفصول الأخرى، يرجى تسجيل الدخول إلى حساب Codex الخاص بك.';

  @override
  String get hikayeSayfasindaki => '👑 على صفحة القصة';

  @override
  String get epostaniziDogrulayin => 'التحقق من البريد الإلكتروني الخاص بك';

  @override
  String get yanitAlinamadi => 'لم يتم تلقي أي رد.';

  @override
  String paylasimHatasiE(Object e) {
    return 'خطأ في المشاركة: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'إدارة إعدادات الاشتراك';

  @override
  String bolumI1(Object i) {
    return 'القسم $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'فشل محرك الدردشة في البدء. يرجى المحاولة مرة أخرى عن طريق إغلاق التطبيق وفتحه.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 تصحيح أخطاء ProfileCheckWrapper:providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'يوفر Codex Premium المزايا التالية من خلال اشتراك شهري:\\n\\n• تجربة خالية من الإعلانات\\n• 45 عملة Codex كل شهر\\n• شارة متميزة خاصة في ملفك الشخصي وتعليقاتك\\n\\nتتم إدارة الاشتراك من خلال Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'التحقق من البريد الإلكتروني مرة أخرى. تحقق من صندوق الإدخال الخاص بك.';

  @override
  String get francais => 'فرنسي';

  @override
  String get yetersizCodexCoinBakiyesi => 'رصيد عملة Codex غير كافٍ.';

  @override
  String get bolumdekiDigerOkurlar => 'قراء آخرون في القسم';

  @override
  String get kategorisiz => 'غير مصنف';

  @override
  String get yasGruplari => 'الفئات العمرية';

  @override
  String get monthlySubscriptionFeeCodex =>
      'رسوم الاشتراك الشهري (عملة الدستور الغذائي):';

  @override
  String get isaret => 'علامة';

  @override
  String get parazitFiltresi => 'مرشح الضوضاء';

  @override
  String paragrafIndex1(int index) {
    return 'الفقرة #$index';
  }

  @override
  String get wennSieDieEmail =>
      'إذا لم تقم بإرسال بريد إلكتروني إليك، تأكد من إرسال بريدك الإلكتروني **البريد العشوائي/الرسائل غير المرغوب فيها**.';

  @override
  String get dengeliAkis => '🟢 التدفق المتوازن';

  @override
  String get okumaEkranindaBirMetin =>
      'في شاشة القراءة، حدد جزءًا من النص بالضغط عليه لفترة طويلة، ثم';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'يمكنك حفظ القصة على جهازك بالنقر فوق زر التنزيل في صفحة تفاصيل القصة. يمكن قراءة القصص التي تم تنزيلها دون اتصال بالإنترنت. يمكنك الوصول إلى جميع القصص التي قمت بتنزيلها من علامة التبويب \"المكتبة\" > \"التنزيلات\".';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'خطأ في متابعة الدفق: $e';
  }

  @override
  String get durumuAnalizEdipNeden => 'أقوم بتحليل الوضع وأحاول أن أفهم السبب';

  @override
  String get ilkYorumuSenYaz => 'كن أول من يعلق! ✨';

  @override
  String get erisimi => 'الوصول';

  @override
  String get codexcoins => 'com.codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'خطأ في التحقق من حالة المصادقة: $e';
  }

  @override
  String get eBasin => 'اضغط .';

  @override
  String get kaydetVeUygula => 'حفظ وتطبيق';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount تعليق';
  }

  @override
  String get biyografiHakkimda => 'السيرة الذاتية / عني';

  @override
  String get kararlilikVeGuc => 'العزم والقوة';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'ادعم القصة في مرحلة مبكرة واحصل على امتيازات خاصة!';

  @override
  String get characteranalysis => 'تحليل الشخصية';

  @override
  String get edebiEstetikYaziTipleri => 'الخطوط الأدبية والجمالية';

  @override
  String paragraphsidxviews(Object idx) {
    return 'الفقرات.$idx.views';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) دقيقة / مستخدم';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 الإسبانية (Español)';

  @override
  String get pasif => 'سلبي';

  @override
  String get studyodanCik => 'هل تريد مغادرة الاستوديو؟';

  @override
  String get hedefKitleyiSecin => 'اختر الجمهور المستهدف';

  @override
  String get yuzlesirimDogrudanKonusurum => 'أنا أواجه، وأتحدث مباشرة';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory (نتيجة _stories.length)';
  }

  @override
  String get takipEdiliyor => 'يجري متابعتها';

  @override
  String get premiumAvantajlari => 'فوائد متميزة';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'يمكنك البدء بالكتابة فورًا عن طريق لمس الأماكن التي حددناها!';

  @override
  String get isminiSuAnGeri => 'يمكنك استعادة اسمك الآن.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(likes) إعجابات';
  }

  @override
  String get henuzYeniBirAktivite => 'لا توجد أنشطة جديدة حتى الآن.';

  @override
  String get str3544Yas => '35 - 44 سنة';

  @override
  String get francais1 => '🇫🇷Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'يؤدي نشر فصولك بانتظام والرد على تعليقات القراء إلى زيادة معدل اكتشاف قصتك بنسبة 60%.';

  @override
  String get gecersizDugum => 'عقدة غير صالحة!';

  @override
  String get okuyucuSayfasi => 'صفحة القارئ';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ خطأ ClearAll في ذاكرة التخزين المؤقت: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'إعادة تسمية الفئة';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'إعادة إرسال البريد الإلكتروني للتحقق';

  @override
  String get authorispremium => 'AuthorIsPremium';

  @override
  String get llBeDirectedTo => 'سيتم توجيهك إلى متجر العملات.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'لوحة الإدارة متاحة فقط لمسؤولي النظام. ليس لديك إذن للوصول إلى هذه الصفحة.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'خطأ في جلب مشاركات المستخدم: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 سنة مضت';
  }

  @override
  String get paragraphindex => 'فهرس الفقرة';

  @override
  String get yeniPaketEkle => 'إضافة باقة جديدة';

  @override
  String get coin => 'عملة';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'شاهد واستمع إلى أبرز الاقتباسات والمقاطع الصوتية للقصص بتنسيق بكرات.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return 'نشر $authorName قصة جديدة: $storyTitle';
  }

  @override
  String get buycoins => 'buyCoins';

  @override
  String get henriFrancais => 'هنري (فرنسي)';

  @override
  String get sistemYonetimDenetlemeIstasyonu => 'محطة إدارة النظام والتحكم';

  @override
  String get hikayeBulunamadi => 'لم يتم العثور على قصة.';

  @override
  String get italyancaIt => 'الإيطالية (إيطاليا)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'نصيحة بشأن الإيرادات: معدل التحويل الخاص بك هو $conversionRate.toStringAsFixed(1)%! فكر في تعديل تسعير الفصل من 5 إلى 8 عملات معدنية لتعزيز صافي الدخل بنسبة 60% تقريبًا.';
  }

  @override
  String get karakterAdiYazipEnter => 'اكتب اسم الحرف وأدخل';

  @override
  String get arapca => '🇸🇦 العربية (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'هل تريد فتح جميع الفصول باستخدام عملات معدنية بسعر \$؟ (خصم 20%!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'استوديو الكتابة – الدستور الغذائي';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'تعذر إنشاء كلمة المرور: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice العملة / الفصل';
  }

  @override
  String get bildirimlerCodex => 'الإخطارات - الدستور الغذائي';

  @override
  String get okumaModuTercihi => 'وضع القراءة المفضل';

  @override
  String get ilkBolumeTiklaVe => 'انقر على الفصل الأول وابدأ في رواية قصتك.';

  @override
  String get istatistik => 'الإحصائيات';

  @override
  String get suresiDoldu => 'انتهت صلاحيتها';

  @override
  String get epostaGonder => 'إرسال البريد الإلكتروني';

  @override
  String get newProfileFrameUnlocked => 'تم فتح إطار الملف الشخصي الجديد!';

  @override
  String get coinMagazasiCodex => 'متجر العملات – الدستور الغذائي';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return 'تمت إضافة $selectedCollections.length إلى المجموعة';
  }

  @override
  String get sistemDuyurusu => 'إعلان النظام';

  @override
  String get hikayeOzeti => 'ملخص القصة';

  @override
  String get spirituel => 'روحي';

  @override
  String get herAyHesabinizaOtomatik =>
      'تتم إضافة 45 عملة Codex تلقائيًا إلى حسابك كل شهر.';

  @override
  String get henuzCody => 'كودي بعد';

  @override
  String get sagUstMenudekiCekmece =>
      'من قائمة الدرج في القائمة العلوية اليمنى';

  @override
  String get oGeceSokakLambalari =>
      'لم تنطفئ أضواء الشوارع مطلقًا في تلك الليلة. لكن الظلام كان أكثر حدة من أي وقت مضى. ولم أعلم ماذا كان ينتظرني..';

  @override
  String get ingilizceEnglish => '🇬🇧 الإنجليزية';

  @override
  String get goToProfileSettings1 =>
      'انتقل إلى الملف الشخصي > الإعدادات > إدارة الحساب لحذف حسابك نهائيًا. التحقق من كلمة المرور مطلوب. لا يمكن التراجع عن هذا الإجراء وسيؤدي إلى إزالة جميع قصصك وتعليقاتك وبياناتك نهائيًا.';

  @override
  String get birDildeYazinTek =>
      'اكتب بلغة واحدة وسيتم ترجمتها تلقائيًا إلى جميع اللغات بنقرة واحدة.';

  @override
  String get yourPremiumMembershipIs => 'عضويتك المميزة نشطة!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [تشخيص] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$isProfileLoaded';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'خطأ في اختيار صورة الملف الشخصي: $e';
  }

  @override
  String get editorunSeckileri => 'اختيارات المحرر';

  @override
  String get begeniOrani => 'معدل الإعجاب';

  @override
  String get someChaptersInOriginal =>
      'قد تكون بعض الفصول في قصص السلسلة الأصلية مقفلة. يمكنك فتحها عن طريق إنفاق العملات المعدنية. عند النقر على فصل مقفل، يتم عرض مبلغ العملة المطلوبة. إذا لم تفعل ذلك';

  @override
  String get kaderiniSec => 'اختر مصيرك';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'خطأ في حفظ الإشعار: $e';
  }

  @override
  String get yazarBulunamadi => 'لم يتم العثور على المؤلف.';

  @override
  String get diplomatikBirSekildeCozum => 'سأجد حلا دبلوماسيا';

  @override
  String userProfileSyncError(Object e) {
    return '❌ خطأ في مزامنة ملف تعريف المستخدم: $e';
  }

  @override
  String get hizliEmojiEkle => 'إضافة رموز تعبيرية سريعة:';

  @override
  String get latestversion => 'أحدث نسخة';

  @override
  String get buKanalUygulamaIci => 'هذه القناة مخصصة للتنبيهات داخل التطبيق.';

  @override
  String get kilicDogrudanVeGuclu => 'السيف — مباشر وقوي';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ خطأ في تحميل ملف تعريف المستخدم: $e';
  }

  @override
  String get suresiz => 'إلى أجل غير مسمى';

  @override
  String get duyurular => 'الإعلانات';

  @override
  String get bilinmeyenYazar => 'مؤلف غير معروف';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'يمكنك إنشاء قوائم قراءة من صفحة ملفك الشخصي أو قسم الاستكشاف. يمكنك إعداد قوائم مواضيعية ومشاركتها مع مستخدمين آخرين (على سبيل المثال.';

  @override
  String get gizliSehir => 'المدينة السرية';

  @override
  String get toUpdateYourUsername =>
      'لتحديث اسم المستخدم والسيرة الذاتية وصورة الملف الشخصي وصورة الغلاف.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~\$السعر المحسوب لكل فصل مع عملة الخصم';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'الأصوات الغريبة القادمة من الأشجار تخيفك. ماذا ستفعل؟';

  @override
  String get kesfetCodex => 'اكتشف - الدستور الغذائي';

  @override
  String get cevriliyor => 'ترجمة...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '\$العملات الخامالعملات المكتسبة';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'السعر ($currencySym)';
  }

  @override
  String get grossCoins => 'العملات الإجمالية';

  @override
  String get linkDeRedefinicoEnviado =>
      'رابط إعادة التعريف المرسل إلى البريد الإلكتروني. التحقق من البريد العشوائي.';

  @override
  String get sevdikleriyleHuzurluBirYasamla => 'حياة سلمية مع أحبائهم';

  @override
  String get immersifKaydirma => 'التحول غامرة';

  @override
  String get platformPayi30 => 'حصة المنصة (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$latestVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.firstAppearance: $firstAppearance';
  }

  @override
  String get issizSahil => 'الشاطئ المهجور';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'Profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄ورقية';

  @override
  String get ozetHizliAksiyon => 'ملخص وعمل سريع';

  @override
  String get profilEkraninizda => 'على شاشة ملفك الشخصي';

  @override
  String get enCokBegeniAlan => 'المؤلفون الأكثر إعجابًا';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$currentUserId';
  }

  @override
  String get topluMesaj => 'رسالة مجمعة';

  @override
  String get ask => '#حب';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - إدارة - Codex';
  }

  @override
  String get silindi => ']!) (محذوف)';

  @override
  String get etkilesim => 'التفاعل';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - اكتشف - الدستور الغذائي';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'ليس لديك قصة منشورة. كودي أيضا بشكل مستقل';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'يمكنك دعوة أي مؤلف تريده باستخدام الزر.';

  @override
  String get platformOzeti => 'ملخص المنصة';

  @override
  String get sessizOkumaOdasiSilent => 'غرفة القراءة الصامتة (الصالة الصامتة)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'مرحبًا، أنا $characterName. هذا صوتي.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'يمكنك تغيير لغة التطبيق بين التركية أو الإنجليزية أو اللغات الأخرى المدعومة في ملف التعريف > الإعدادات > قسم اللغة.';

  @override
  String get kesifAkisi => 'تيار الاكتشاف';

  @override
  String get str14GunlukOkumaGrafigi => 'مخطط القراءة لمدة 14 يومًا';

  @override
  String get marsGunlukleri => 'سجلات المريخ';

  @override
  String get ruscaRu => 'الروسية (RU)';

  @override
  String get str2534Yas => '25 - 34 سنة';

  @override
  String get sikSorulanSorular => 'الأسئلة المتداولة';

  @override
  String get sicakKumlarVeUcsuz =>
      'رمال دافئة وبحر لا نهاية له... هناك صورة ظلية في الأفق.';

  @override
  String get toplamOkunma => 'إجمالي القراءات';

  @override
  String genderprofiledata(Object profileData) {
    return '- الجنس=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'للاشتراك في المؤلف، يرجى الاشتراك عبر تطبيق Codex للهاتف المحمول.';

  @override
  String get tiktokKullaniciAdi => 'اسم مستخدم تيك توك';

  @override
  String get kapali => 'مغلق';

  @override
  String get kapakResmiIcin169 =>
      'بالنسبة لصورة الغلاف، يوصى باختيار صورة عالية الدقة بنسبة 16:9 (شاشة عريضة) (على سبيل المثال: 1920x1080 بكسل).';

  @override
  String get emelKadin => 'أمل (أنثى)';

  @override
  String get esyazar => 'مؤلف مشارك';

  @override
  String get profilepic => 'الصورة الشخصية';

  @override
  String failedToUpdateUser(Object e) {
    return 'فشل تحديث عداد المستخدم في CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'على شاشة ملف التعريف الخاص بك، انقر فوق';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'توصية البث: %$completionRate القراء الذين قرأوا الكتاب حتى النهاية. يمكنك تعزيز معدلات التشويق (عنصر الفضول) في الفصول الأولى.';
  }

  @override
  String get yeniEklenenler => 'أضيفت حديثا';

  @override
  String get insiraSeuEmailPara =>
      'أدخل بريدك الإلكتروني لتلقي رابط إعادة التعريف.';

  @override
  String get authorsCanConvertA =>
      'يمكن للمؤلفين تحويل حصة من إيرادات العملة من فصولهم المقفلة إلى أموال حقيقية. في شاشة محفظتك، يمكنك رؤية إجمالي أرباحك، والخصومات الضريبية، وصافي الأرباح. بمجرد وصولك إلى الحد الأدنى، يمكنك تقديم طلب السحب.';

  @override
  String get enCokYorumAlan => 'المؤلفون الذين حصلوا على أكبر عدد من التعليقات';

  @override
  String get abonelik => 'الاشتراك';

  @override
  String get tekrarGonderSecondss => 'إعادة الإرسال (ثواني ثانية)';

  @override
  String get appleAppStoreGuvenli =>
      'الدفع الآمن لمتجر تطبيقات Apple (StoreKit)';

  @override
  String get cince => '🇨🇳 الصينية (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'تهانينا! لقد أصبحت المستثمر الملائكي الرسمي لـ $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'تسجيل الدخول للقراءة';

  @override
  String get yayindanAl => 'استرداد';

  @override
  String get oglu => 'ابن';

  @override
  String get stratejikOyunlarOynarim => 'ألعب الألعاب الاستراتيجية';

  @override
  String tokenHatasiE(Object e) {
    return 'خطأ في الرمز: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return 'عملات معدنية \$';
  }

  @override
  String get herKarakterIcinFarkli =>
      'اختر صوتًا مختلفًا لكل شخصية. أثناء قراءة تحويل النص إلى كلام (TTS)، سيتم قراءة الحوارات تلقائيًا بالصوت المقترن.';

  @override
  String get kizi => 'ابنة';

  @override
  String get hazirDegradeTemalari => 'مواضيع متدرجة جاهزة';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return 'فقرة $paragraphs.length.';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'خطأ في تشغيل المكتبة: $e';
  }

  @override
  String get ayarlarCodex => 'الإعدادات - الدستور الغذائي';

  @override
  String get eYukselterekNetGelirinizi =>
      'زيادة صافي دخلك بنسبة 60% عن طريق الزيادة';

  @override
  String get telifSecin => 'حدد حقوق الطبع والنشر';

  @override
  String get anaKategori => 'الفئة الرئيسية';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'مثال: الوصول مبكرًا بأسبوع واحد إلى الحلقات الجديدة، الحق في تسمية الشخصية...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'خطأ في سحب سعر الصرف: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'خطأ في النظام الأساسي (الموسيقى): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: انتهت مهلة التهيئة بعد 15 ثانية';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'استخدم الخيار. يمكن إدارة المستخدمين الذين قمت بحظرهم في الإعدادات > المستخدمون المحظورون.';

  @override
  String get okunmaOrani => 'معدل القراءة';

  @override
  String get brutKazanc => 'إجمالي الأرباح';

  @override
  String get amerikaBirlesikDevletleri => 'الولايات المتحدة';

  @override
  String get kullaniciAdinizi2Haftada =>
      'يمكنك تغيير اسم المستخدم الخاص بك كل أسبوعين. يمكنك استعادة اسمك القديم خلال أسبوعين.';

  @override
  String get cormorantGaramond => 'الغاق جاراموند';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'خطأ في خدمة الإشعارات: $e';
  }

  @override
  String get epostaBasariylaDogrulandi =>
      'تم التحقق من البريد الإلكتروني بنجاح!';

  @override
  String get kufur2 => 'الشتائم2';

  @override
  String get telifHakki => 'حقوق النشر';

  @override
  String get konumSehir => 'الموقع / المدينة';

  @override
  String get gorselYuklenemedi => 'فشل تحميل الصورة';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'لم يتم إصدار أو تسجيل أي حلقات حتى الآن';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: فشل التحقق من المتطلبات أو انتهت مهلتها: $e';
  }

  @override
  String get tartismalarCodex => 'المناقشات - الدستور الغذائي';

  @override
  String get yazarlikAraclari => 'أدوات الكتابة';

  @override
  String get kapi => 'باب';

  @override
  String get birArkadasinSeniHayal => 'صديق خيب ظنك. مهما فعلت؟';

  @override
  String get okurunSecimineGoreVaracagi =>
      'اكتب نهايتين مختلفتين حسب اختيار القارئ.';

  @override
  String get coinSales => 'العملة والمبيعات';

  @override
  String get ucretsizEser => 'عمل حر';

  @override
  String hataOlustuE1(Object e) {
    return 'حدث خطأ: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'نراكم مرة أخرى لاحقا! 👋';

  @override
  String get iletisim => 'الاتصال';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'خطأ في تحميل الصورة: $e';
  }

  @override
  String get telifHakkiLisansi => 'رخصة حقوق النشر';

  @override
  String get muzikBittiVeDurdu => 'انتهت الموسيقى وتوقفت.';

  @override
  String get altMenudeki => 'في القائمة الفرعية';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'Hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'قم بربط zum Zurückssetzen بـ email gesendet. قم بفحص رسائل البريد العشوائي.';

  @override
  String get bilinmeyenKullanici => 'مستخدم غير معروف';

  @override
  String get seninleEtkilesimeGecti => 'تفاعلت معك';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'التاريخ: $formatDate(بيانات[';
  }

  @override
  String get str1317Yas => '13 - 17 سنة';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'يمكنك إضافة القصة إلى مكتبتك بالضغط على الزر. تتكون مكتبتك من جزأين: قائمة القراءة (القصص التي قمت بحفظها) والتنزيلات (القصص التي قمت بتنزيلها للقراءة في وضع عدم الاتصال).';

  @override
  String get paraCekmeTalepleri => 'طلبات السحب';

  @override
  String get silver1 => 'الفضة';

  @override
  String get basliksiz => 'بلا عنوان';

  @override
  String get enCokBegenilenler => 'الأكثر إعجابًا';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'خطأ في المتجر: $response.error';
  }

  @override
  String get tanitimlar => '🎬 العروض الترويجية';

  @override
  String get ortakYazarAraEkle => 'بحث وإضافة المؤلفين المشاركين';

  @override
  String get yazarlikStudyosu => 'استوديو الكتابة';

  @override
  String get durumuDiplomatikCozmeyeCalisirim => 'سأحاول حل الوضع دبلوماسيا.';

  @override
  String get ozelLinkBasligi => 'عنوان الارتباط المخصص';

  @override
  String get okuyucuReaksiyonlariDuygu => 'ردود أفعال القارئ (العاطفة)';

  @override
  String profileInitErrorE(Object e) {
    return 'خطأ في بدء الملف الشخصي: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'لا يمكن إكمال عملية الرعاية. قد لا يكون هناك أموال كافية.';

  @override
  String get hikayeyiYayinla => 'نشر القصة';

  @override
  String durdurmaHatasiE(Object e) {
    return 'خطأ الإيقاف: $e';
  }

  @override
  String get yazarTavsiyesi => 'توصية المؤلف';

  @override
  String get henuzBirOrtakYazar => 'لم تتم إضافة أي مؤلفين مشاركين حتى الآن.';

  @override
  String get abonelikAppStoreUzerinden =>
      'تتم إدارة الاشتراك من خلال متجر التطبيقات. سيتم تجديده تلقائيًا ما لم يتم إلغاؤه قبل 24 ساعة على الأقل من تاريخ انتهاء الصلاحية.';

  @override
  String get maraton => 'ماراثون';

  @override
  String get characterdescription => 'وصف الحرف';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'هل يجب على الشخصية أن تدخل القلعة القديمة أم تهرب إلى الغابة؟';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'ابدأ المحادثة بإرسال الرسالة الأولى!';

  @override
  String get uykudanOnceSurukleyiciGizem => 'قصص غامضة ومثيرة قبل النوم';

  @override
  String get yayinlananHikayeler => 'القصص المنشورة';

  @override
  String get newprofileimage => 'newProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'الخطوة $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'استخدم الخيار. سيتم إنشاء عرض الأسعار الخاص بك كمظهر مرئي أنيق مع غلاف القصة ويمكنك مشاركته على وسائل التواصل الاجتماعي.';

  @override
  String get cokDilliDuyuruSistemi => 'نظام إعلان متعدد اللغات';

  @override
  String get okumaDeneyiminiziBirUst =>
      'خذ تجربة القراءة الخاصة بك إلى المستوى التالي';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return 'قصة $stories • $fmt(followers) متابعون';
  }

  @override
  String get hizliAtlanan => '⚡ تخطي سريع';

  @override
  String get profilCodex => 'الملف الشخصي - الدستور الغذائي';

  @override
  String get estetikOkumaTemalariPastel =>
      'موضوعات القراءة الجمالية وأوضاع الباستيل';

  @override
  String usernameprofiledata(Object profileData) {
    return '- اسم المستخدم=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'إعدادات تسعير العمل';

  @override
  String get askinBinbirTonu => 'ألف ظلال من الحب';

  @override
  String get fransizcaFr => 'الفرنسية (الفرنسية)';

  @override
  String get kaldir => 'إزالة';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Showcase: $count / 5';
  }

  @override
  String get premiumprovider => 'premiumProvider';

  @override
  String get secenekA => 'الخيار أ';

  @override
  String get incele => 'مراجعة';

  @override
  String get enviamosUmLinkDe =>
      'أرسل رابط التحقق إلى البريد الإلكتروني. تحقق من صندوق الإدخال (البريد العشوائي) وانقر فوق أي رابط.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'المناقشات عبارة عن منطقة منتدى حيث يمكن لأعضاء المجتمع النشر حول القصص أو المواضيع العامة. يمكنك إنشاء منشورات والتعليق والإعجاب والانضمام إلى منشورات الآخرين.';

  @override
  String get haftaninEnIyileri => 'أفضل ما في الأسبوع';

  @override
  String get acikTema => 'فتح الموضوع';

  @override
  String get turkiye => 'تركيا';

  @override
  String get sesli => 'بصوت عال';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'كنت تعتقد أنك محاصر، ولكنك وجدت نفسك في مدينة متقدمة تحت الأرض...';

  @override
  String get ispremiumonly => 'isPremiumOnly';

  @override
  String get enAktifAksam => 'الأكثر نشاطاً: مساءً';

  @override
  String get gezinmekIcinYonTuslari => 'مفاتيح الأسهم / مفتاح المسافة للتنقل';

  @override
  String get narrationBasariylaYuklendi => 'تم تحميل السرد بنجاح!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$DateTime.now().millithansSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'خطأ في اختيار الصورة: $e';
  }

  @override
  String get topluSistemMesaji1 => 'رسالة النظام المجمعة';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'الفقرات.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'السفر عبر الزمن';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'خطأ في الاستماع للتكوين: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'تمت إضافة العلامة: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [تشخيصي] ProfileCheckWrapper -> إرجاع سقالة التحميل';

  @override
  String get kullaniciDilDagilimi => '🌐 توزيع لغة المستخدم';

  @override
  String get hikayeninBirSonrakiBolumunde => 'ماذا سيحدث بعد ذلك في القصة؟';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'يمكنك الانضمام إلى نظام اشتراك المؤلف وإرسال طلبك للحصول على الدعم من القراء. ستتم مراجعة طلبك من قبل المسؤولين.';

  @override
  String get bagimsizCody => 'كودي المستقلة';

  @override
  String konumHatasiE(Object e) {
    return 'خطأ في الموقع: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'لم يتم نشر أي قسم للخريطة الحرارية حتى الآن.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'تم إرسال رابط إعادة تعيين كلمة المرور إلى email. تحقق من صندوق الوارد الخاص بك ومجلد البريد العشوائي.';

  @override
  String get yazmayaDevamEtmekIcin => 'انقر لمواصلة الكتابة';

  @override
  String get yorumunuBegendi => ' أعجبني تعليقك.';

  @override
  String get studyoAraclari => 'أدوات الاستوديو';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'الظلام قادم، يجب أن تكون مستعدًا.';

  @override
  String get turkce => '🇹🇷 تركي';

  @override
  String get yeniKoleksiyonOlustur => 'إنشاء مجموعة جديدة';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'تهانينا! لقد عثرت على الكنز المفقود في أعماق الغابة وأصبحت ثريًا.';

  @override
  String get yazarAbonesi => 'المؤلف المشترك';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'انتقل إلى صفحة الملف الشخصي للمستخدم الذي تريد حظره ومن القائمة';

  @override
  String get ozelLinkUrl => 'عنوان URL للرابط المخصص';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'خطأ في التحقق من المكتبة: $e';
  }

  @override
  String get str1Bolum1 => 'الجزء 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'فشل في تهيئة Firebase - تخطي المصادقة';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] اقتبست رسالتك: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'الوسيط - أتمنى أن يكون الجميع سعداء';

  @override
  String get turkceAhmetemel => 'التركية (أحمد/إميل)';

  @override
  String get codexKullanimKosullariVe =>
      'شروط استخدام الدستور الغذائي وإرشادات المجتمع.';

  @override
  String get coinGelir => 'العملة والدخل';

  @override
  String get devamEtmekIcinRecord => 'سجل\\للمتابعة.';

  @override
  String get hazirlaniyor => 'الاستعداد...';

  @override
  String get moderasyonBasvuru => 'الاعتدال والتطبيق';

  @override
  String get codexAiLetsYou =>
      'يتيح لك Codex AI الدردشة مع شخصيات القصة باستخدام الذكاء الاصطناعي. يعمل نموذج الذكاء الاصطناعي (Codex AI 2B) بالكامل على جهازك، ولا يتطلب إنترنت، ولا تترك بياناتك هاتفك أبدًا. قم بالوصول إلى دردشة الشخصيات من صفحة تفاصيل القصة.';

  @override
  String get iniKesfet => 'اكتشف';

  @override
  String get platformIstatistikleri => 'إحصائيات المنصة';

  @override
  String get charactername => 'اسم الحرف';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'حذف حسابك نهائيًا. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get sadeceAbonelerIcin => 'للمشتركين فقط';

  @override
  String get buyuBilgiGuctur => 'السحر - المعرفة قوة';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'قد تكون بعض الفصول في قصص السلسلة الأصلية مقفلة. يمكنك فتح هذه الأقسام عن طريق إنفاق العملات المعدنية. عند النقر على قسم مغلق، يظهر المبلغ المطلوب من العملات المعدنية. إذا لم يكن لديك أموال كافية، قم بزيارة Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'الاهتمامات والأنواع';

  @override
  String get ozelAbonelikSistemiIle =>
      'ابدأ في كسب الدخل باستخدام نظام اشتراك خاص.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — تم الإنشاء باستخدام Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'إجمالي $sortedEntries.length لغة مختلفة';
  }

  @override
  String get firstappearance => 'firstAppearance';

  @override
  String get kalabaliklaraIlhamVerdigini => 'إلهام الحشود';

  @override
  String get toplamOkunma1 => 'إجمالي القراءات';

  @override
  String get secenekEklenmemisYolKesik => 'لم تتم إضافة خيارات (طريق مسدود)';

  @override
  String get oGeceSokakLambalari1 =>
      'لم تنطفئ أضواء الشوارع مطلقًا في تلك الليلة. لكن الظلام كان أكثر حدة من أي وقت مضى.';

  @override
  String get ask1 => 'الحب';

  @override
  String get hikayenizeCarpiciBirIsim => 'امنح قصتك اسمًا ملفتًا للنظر';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'رسالة خاصة لـ $userName';
  }

  @override
  String get henuzBirBolumYok => 'لا توجد فصول بعد';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦$l10n.arabic';
  }

  @override
  String get mesajlarCodex => 'الرسائل – الدستور الغذائي';

  @override
  String get kullaniciAdiHandle => 'اسم المستخدم (@المقبض)';

  @override
  String get appStoreUzerinden => 'عبر متجر التطبيقات';

  @override
  String get anaKarakterler => 'الشخصيات الرئيسية';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return 'عملة $selectedGift!.cost';
  }

  @override
  String get baslik => 'العنوان *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'سيكتب المؤلف الفصل التالي وفقًا للخيار الذي حصل على أكبر عدد من الأصوات! ($poll.totalVotes الأصوات التي تم الإدلاء بها)';
  }

  @override
  String get efektlerUygulaniyor => 'يتم تطبيق التأثيرات...';

  @override
  String get muzikManuelOlarakDurduruldu => 'تم إيقاف الموسيقى يدويًا.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'اكتب وصفًا قصيرًا يجذب القراء. هذا هو النص العرضي لقصتك...';

  @override
  String get hikayeTaslagaAlindi => 'القصة مصاغة';

  @override
  String hataEmessage(Object e) {
    return 'الخطأ: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(فشل المحرك في البدء)';

  @override
  String get icgudumeGuvenirim => 'أنا أثق بغريزتي';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'افتح القفل باستخدام عملة $coinCost Coin';
  }

  @override
  String get kahramaninZihninden => 'من عقل البطل';

  @override
  String get enCokOkunanlar => 'الأكثر قراءة';

  @override
  String get birKullanici => 'مستخدم';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'نعم! كمؤلف، يمكنك إضافة ملاحظات صوتية إلى فصولك. يمكن للقراء الاستماع إلى الملاحظة الصوتية للمؤلف أثناء قراءة الفصل. تعمل هذه الميزة على تقوية الرابطة بين القارئ والكاتب.';

  @override
  String get fransizcaFrancais => '🇫🇷 الفرنسية (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'خطأ في تحميل التكوين: $e';
  }

  @override
  String get populerYazarlar => 'المؤلفون المشهورون';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'اكتب خيالًا جديدًا، وفصولًا مباشرة، وقم بتنمية عدد قرائك.';

  @override
  String yorumHatasiE(Object e) {
    return 'خطأ في التعليق: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'حب عاطفي ولقاءات لا تنسى ومشاعر شديدة';

  @override
  String get premiumOnly => 'بريميوم فقط';

  @override
  String get seniEnIyiTanimlayan => 'ما هي الميزة التي تحددك بشكل أفضل؟';

  @override
  String get uyeliginizAktif => 'عضويتك نشطة';

  @override
  String get cografiKonum => 'الموقع الجغرافي';

  @override
  String get kararNoktasi => 'نقطة القرار';

  @override
  String get example1WeekEarly =>
      'مثال: الوصول مبكرًا بأسبوع واحد إلى الفصول وحقوق تسمية الأحرف...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'استخدم اللوحة اليسرى لبدء المراسلة أو فتح محادثة جديدة.';

  @override
  String get editorunVitrini => 'عرض المحرر';

  @override
  String get paylastiginBirSeyiBegendi => 'أحب شيئا قمت بمشاركته';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'لا يمكنك التفاعل مع هذا المستخدم.';

  @override
  String get str0Coin => '] ؟؟ 0 عملة معدنية';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count المستخدمين (%$percentage.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'طلب المساعدة';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'الممالك السحرية والتنانين والرحلات الأسطورية';

  @override
  String get bolumBitirmeOrani => 'معدل إنجاز القسم';

  @override
  String get yetersiz => 'غير كافية';

  @override
  String get alintiBegeni => 'اقتباس / إعجاب';

  @override
  String get sonAktiviteler => 'أحدث الأنشطة';

  @override
  String get codexOrijinal => 'أصلي كوديكس';

  @override
  String get ingiltere => 'انجلترا';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'قم بزيادة مصداقيتك من خلال الحصول على شارة مؤلف تم التحقق منها.';

  @override
  String get gunlukOkuma => 'القراءة اليومية';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'أرسل إشعارات جذابة باستخدام الرموز التعبيرية لجذب المستخدمين إلى التطبيق.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'أضف استطلاعًا في نهاية القسم حيث يمكن للقراء التصويت.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'خطأ في استخراج النص: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'خطأ في الإخراج: $e';
  }

  @override
  String get yasDagilimi => '🎂 التوزيع العمري';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'نصيحة بشأن الدخل: معدل التحويل الخاص بك هو $conversionRate.toStringAsFixed(1)%! تكلفة العملة لكل حلقة: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'فشل التحقق من حالة الإصدار المميز: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 التوزيع بين الجنسين';

  @override
  String get birKullanici1 => 'مستخدم';

  @override
  String get henuzBirMesajlasmaGecmisi => 'لا يوجد سجل للمراسلة حتى الآن.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'خطأ مستمع FCM: $e';
  }

  @override
  String get normalBolumUcreti => 'رسوم القسم العادي';

  @override
  String get hikayeAciklamasiHenuzEklenmemis => 'لم تتم إضافة وصف القصة بعد.';

  @override
  String get sesNetlestirme => 'توضيح الصوت';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'خطأ في اختيار صورة الغلاف: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length أضف إلى المجموعة';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return 'تم إرسال $widget.gift.name!';
  }

  @override
  String get seviyeAtladin => 'لقد ارتقيت! 🎉';

  @override
  String get birGruptaHangiRolu => 'ما هو الدور الذي تلعبه في المجموعة؟';

  @override
  String get finansMagaza => 'التمويل والمتجر';

  @override
  String get sagUstMenudekiCekmece1 =>
      'يمكنك التبديل بين الوضع الليلي والوضع النهاري باستخدام مفتاح تبديل السمة من قائمة الدرج في القائمة اليمنى العلوية.';

  @override
  String get enCokTakipciliYazarlar => 'المؤلفون الأكثر متابعة';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(context)!.paragraph $paragraphIndex! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'لقد أهدى نصيبه!';

  @override
  String get firtinaHerSeyiYok =>
      'دمرت العاصفة كل شيء. أنت الآن الحاكم الجديد لهذه الجزيرة...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'اقرأ هذه القصة التفاعلية الرائعة في تطبيق Codex: $storyTitle';
  }

  @override
  String get akisKayip => 'التدفق والخسارة';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'خطأ في جلب الاتجاه: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'لم تتم إضافة أي سيرة ذاتية حتى الآن.';

  @override
  String get coinprice => 'سعر العملة';

  @override
  String get sonYildizGemisi => 'المركبة الفضائية الأخيرة';

  @override
  String get iyiBirBaslikVe =>
      'العنوان والملخص الجيدان يجذبان القارئ بنسبة 60% أكثر. اكتب قصيرة وجذابة.';

  @override
  String get profileimg => 'ProfileImg';

  @override
  String get ozgurluk => 'حرية';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'إذا غادرت، سيتم حذف تسجيلك. هل أنت متأكد؟';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'تظهر شارة مميزة خاصة على ملفك الشخصي وتعليقاتك.';

  @override
  String get isvicre => 'سويسرا';

  @override
  String bolumDocid(Object doc) {
    return 'القسم $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'الأكثر تعليقا';

  @override
  String get kizilGezegendeYasaminIlk => 'أولى خطوات الحياة على الكوكب الأحمر.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüŞÜŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'خطأ في إنشاء الدردشة: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'لا يوجد تاريخ أو وصف مفصل حول هذه المنطقة حتى الآن.';

  @override
  String get yukle => 'تحميل';

  @override
  String get efsaneOlarakHatirlananBir => 'مع بطل يُذكر كأسطورة';

  @override
  String get hataOlustu1 => 'حدث خطأ:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'يمكنك البدء من الصفر أو إعداد قصتك في ثوانٍ باستخدام القالب الجاهز الخاص بنا.';

  @override
  String get girisYapKayitOl => 'تسجيل الدخول / الاشتراك';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'الرسالة المستلمة في المقدمة: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'إعادة تسمية الغرفة';

  @override
  String get onemliBilgilendirme => '⚠️ معلومات هامة';

  @override
  String get isimsizDugum => 'عقدة بدون عنوان';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 شهرًا مضت';
  }

  @override
  String get hesapSifreniziGuvenliBir => 'قم بتحديث كلمة مرور حسابك بشكل آمن.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'ليس لديك أي سجل قراءة حتى الآن.\\nابدأ بقراءة قصة!';

  @override
  String bolumI11(Object i) {
    return 'القسم \$ط + 1';
  }

  @override
  String get riskliTerkNoktasi => 'نقطة التخلي المحفوفة بالمخاطر';

  @override
  String get gizliGucSessizceHallederim => 'القوة الخفية - أتعامل معها بهدوء';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'عندما فتحت عينيك، وجدت نفسك في جزيرة غير مألوفة. أمامك طريقان..';

  @override
  String hosGeldinUsername(String userName) {
    return 'مرحبًا، $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'خطأ في تسجيل الدخول إلى Google: $e';
  }

  @override
  String get cikVeSil => 'إنهاء وحذف';

  @override
  String get codexIkiAnaHikaye =>
      'يقدم Codex تنسيقين رئيسيين للقصة:\\n\\n• القصة العادية: كتابة الفصول بأسلوب الكتاب التقليدي.\\n• قصة الدردشة: سرد القصص بتنسيق المراسلة (حوار بأسلوب WhatsApp).\\n\\nيمكنك إضافة الفصول وتحريرها ونشرها بكلا التنسيقين.';

  @override
  String get codexPremiumMonthlySubscription =>
      'يوفر الاشتراك الشهري Codex Premium ما يلي:\\n\\n• تجربة خالية من الإعلانات\\n• 45 عملة Codex كل شهر\\n• شارة مميزة حصرية على ملفك الشخصي وتعليقاتك\\n\\nتتم إدارة الاشتراك من خلال Google Play.';

  @override
  String get twitterXKullaniciAdi => 'تويتر/X اسم المستخدم';

  @override
  String get bolumSayisi => 'عدد الحلقات';

  @override
  String get kitaplikta => 'في المكتبة';

  @override
  String get okurunYapabilecegi2Farkli =>
      'اذكر قرارين مختلفين يمكن للقارئ اتخاذهما.';

  @override
  String get yazarOnaylariMaviTik => 'موافقة المؤلف (علامة زرقاء)';

  @override
  String get yayinlananHikaye => 'قصة منشورة';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'انقر أعلاه لإظهار إعلان خاص للمستخدمين الذين يفتحون التطبيق.';

  @override
  String get yayinlaniyor => 'النشر...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return 'سعر العملة \$/الشهر';
  }

  @override
  String get farkliHesaplaGirisYap => 'تسجيل الدخول/تسجيل الخروج بحساب مختلف';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'سيتم إرسال هذه الرسالة إلى جميع مستخدمي المنصة دون استثناء. يرجى الاستخدام بعناية.';

  @override
  String get zamanDaraliyorGercegiBulabilecek => 'الوقت ينفد. هل سنجد الحقيقة؟';

  @override
  String get yazarStudyosu1 => 'استوديو الكاتب';

  @override
  String get secki => 'اختيار';

  @override
  String get danismanPlanYaparim => 'مستشار - أنا أضع الخطط';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'عندما وقفت على الحافة الأخيرة للكون، لم يبق هناك شيء لأنظر إليه. مجرد همسة وذكرى مشرقة.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'خطأ في تحميل المذكرة الصوتية: $e';
  }

  @override
  String get herTurluSoruVe => 'لأية أسئلة واقتراحات';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'يتزامن المطر الخفيف وإيقاع لوفي مع القراء في غرفة هادئة';

  @override
  String get profilCodex1 => ' - الملف الشخصي - الدستور الغذائي';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'خطأ في تشغيل الموسيقى: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'اضغط على أيقونة التعليق الموجودة أسفل شاشة القراءة لكتابة تعليق حول الفصل. يمكنك أيضًا تحديد فقرة لترك تعليق مضمن مباشرةً على هذا القسم المحدد.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'الأمس $DateFormat.Hm().format(date)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 مسند العين (فلتر الضوء الأزرق)';

  @override
  String get podcastTarzi => 'أسلوب البودكاست';

  @override
  String get tumHikayeler => 'جميع القصص';

  @override
  String get baslangic => 'البداية';

  @override
  String get kararAnketiEkle => 'إضافة مسح القرار';

  @override
  String get buttonInTheBottom =>
      'الزر الموجود في القائمة السفلية لإنشاء قصة جديدة. أضف عنوانًا وصورة الغلاف والفئة والعلامات ومعلومات الشخصية. ثم اختر بين';

  @override
  String get dileGoreBildirimGonder => 'إرسال الإخطار حسب اللغة';

  @override
  String get anaSayfadaVeyaKesfet =>
      'انقر فوق قصة في الصفحة الرئيسية أو في قسم الاستكشاف. في صفحة تفاصيل القصة';

  @override
  String get oGeceSokakLambalari2 =>
      'لم تنطفئ أضواء الشوارع مطلقًا في تلك الليلة. ولكن الظلام كان أشد حدة من أي وقت مضى ...';

  @override
  String get interaktif => 'تفاعلية';

  @override
  String get codexYazari => 'مؤلف الدستور الغذائي';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: خطأ في قراءة الضربات الشديدة (تحقق من القواعد): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'من خلال الاشتراك في هذا المؤلف، يمكنك الوصول إلى الحلقات الحصرية والمحتوى من وراء الكواليس وامتيازات مجتمع المؤلف.';

  @override
  String diffinhourssOnce(Object diff) {
    return 'منذ $diff.inHours.';
  }

  @override
  String get comez => 'مبتدئ';

  @override
  String get introduceTuCorreoPara =>
      'أدخل البريد الإلكتروني الخاص بك لتلقي رابط إعادة الاستقرار.';

  @override
  String get dileGoreBildirim => 'الإخطار حسب اللغة';

  @override
  String get topluAlimdaBolumUcreti => 'رسوم القسم للشراء بالجملة';

  @override
  String get fotograf => 'الصورة';

  @override
  String get donusumOrani => 'معدل التحويل';

  @override
  String get kategoriSecin => 'اختر فئة';

  @override
  String get netGelirYazaraKalan => 'صافي الدخل (الباقي للمؤلف)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'في الفصول التي تحتوي على سرد صوتي، يتم فتح مشغل صوتي متميز. وهو يوفر ميزات مثل تتبع النص بنمط الكاريوكي والمعادل والإشارات المرجعية والتحكم في السرعة ومؤقت النوم والتنزيلات.';

  @override
  String get geceOkumalari => 'قراءات ليلية';

  @override
  String get ahmetYilmaz => 'أحمد يلماز';

  @override
  String get anExclusiveBadgeAppears =>
      'تظهر شارة حصرية على ملفك الشخصي وتعليقاتك.';

  @override
  String get profileimageurl => 'ProfileImageUrl';

  @override
  String get thisStoryIsFree =>
      'هذه القصة مجانية. قم بتغيير خيارات التسعير في الإعدادات لبدء كسب العملات المعدنية.';

  @override
  String get kullaniciDuzeltildi => '] تم تصحيح المستخدم.';

  @override
  String get buradaHerSeyGorundugunden => 'كل شيء هنا مختلف كثيراً عما يبدو..';

  @override
  String get genelBakis => 'نظرة عامة';

  @override
  String countKisi(int count) {
    return '$count people';
  }

  @override
  String hataE1(Object e) {
    return 'خطأ: $e';
  }

  @override
  String get secenekB => 'الخيار ب';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:قال|سأل|صرخ|همس|قال)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] عملة المخطوطة';

  @override
  String get codexCoinsAreThe =>
      'عملات Codex هي العملة الافتراضية داخل التطبيق. يمكنك ربحها من خلال:\\n\\n• تسجيل الدخول اليومي\\n• قراءة القصص\\n• المغادرة\\n• الحصول على شارات الإنجاز\\n• الحصول على مرتبة عالية في لوحة المتصدرين\\n\\nيمكنك أيضًا شراء العملات المعدنية من Coin Store عبر Google Play.';

  @override
  String get yonetDuzenle => 'إدارة وتحرير';

  @override
  String get sonSoruSeninHikyen => 'السؤال الأخير: كيف يجب أن تنتهي قصتك؟';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'يمكنك البدء بالقراءة بالضغط على الزر. يمكنك تغيير حجم النص والخط وتباعد الأسطر وموضوع القراءة (فاتح، داكن، بني داكن، ورقي) على شاشة القراءة.';

  @override
  String get tamamlandi1 => 'اكتمل';

  @override
  String get takipciler => 'أتباع';

  @override
  String get dugum => 'عقدة';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'انضم إلينا لكتابة قصتك الخاصة والمناقشة مع المجتمع والمزيد.';

  @override
  String get premiumEserinizBulunmuyor => 'ليس لديك عمل مميز';

  @override
  String get huzun => '#حزن';

  @override
  String get buyukSavaslarVeZaferler => 'معارك وانتصارات عظيمة';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [تشخيص] ملف التحقق من ملف التعريف -> إرجاع شاشة الملف الشخصي الكاملة';

  @override
  String get takipEt => 'اتبع';

  @override
  String get noPremiumStoriesYet => 'لا توجد قصص مميزة حتى الآن';

  @override
  String get turkceTr => 'التركية (TR)';

  @override
  String get islemler => 'المعاملات';

  @override
  String get dengeliOkuma => 'القراءة المتوازنة';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor => 'ظلال الماضي تتبعنا..';

  @override
  String get ortKalmaSuresi => 'متوسط مدة الإقامة';

  @override
  String get kufur1 => 'الشتائم1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'القسم: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'ساعد هذا المؤلف على إنتاج قصص أفضل وإنشاء عوالم جديدة من خلال دعمه! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle => 'اربط قصتك بقصة منشورة لك.';

  @override
  String get aktifKullanicilarGorecek => 'نشط (سيرى المستخدمون)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return 'يقرأ $activeReaders في هذا القسم';
  }

  @override
  String queryKesfetCodex(Object query) {
    return 'الاستعلام \$ - اكتشف - الدستور الغذائي';
  }

  @override
  String get butonunaTiklayin => 'انقر فوق الزر.';

  @override
  String get sanaAnlatmamGerekenBuyuk => 'عندي سر كبير أقوله لك... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return 'يقرأ $widget.readerCount من الأشخاص حاليًا هذه القصة معك';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - المناقشات - الدستور الغذائي';
  }

  @override
  String get channelNameOnProfile => 'اسم القناة في الملف الشخصي';

  @override
  String initialMessageHatasiE(Object e) {
    return 'خطأ الرسالة الأولية: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'ساعات القراءة النشطة في اليوم';

  @override
  String get profilimCodex => 'ملفي الشخصي - الدستور الغذائي';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'من خلال النقر على ، يمكنك رؤية جميع القصص التي قرأتها وآخر حلقة توقفت عنها ووقت القراءة.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [تشخيصي] ملف التحقق من ملف التعريف -> إرجاع الشاشة الرئيسية!';

  @override
  String get bunuOkuyanlarSunuDa => 'الأشخاص الذين قرأوا هذا قرأوا هذا أيضًا';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'إدارة الإعلانات التي تظهر عندما يفتح المستخدمون التطبيق أو موقع الويب ومدتها ومعدلات العرض/النقر هنا.';

  @override
  String get banaGercektenGuveniyorMusun => 'هل تثق بي حقا؟';

  @override
  String get yazaski => 'SummerLove';

  @override
  String get kagit1 => 'ورقة';

  @override
  String get chaptersWithAudioNarration =>
      'تفتح الفصول ذات السرد الصوتي مشغل صوت متميز يتميز بتتبع النص بنمط الكاريوكي، ومعادل الصوت، والإشارات المرجعية، والتحكم في السرعة، ومؤقت النوم، وخيارات التنزيل.';

  @override
  String get isimsizEser => 'عمل بلا عنوان';

  @override
  String get henuzHikayeBulunamadi => 'لم يتم العثور على قصص حتى الآن';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return 'فئة \$ - استكشاف - الدستور الغذائي';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'الصوت الذي تسمعه عندما تغمض عينيك هو في الواقع صرخة الماضي الصامتة.';

  @override
  String get kullaniciYok => 'لا يوجد مستخدمين!';

  @override
  String get str1824Yas => '18 - 24 سنة';

  @override
  String get yorumOrani => 'معدل التعليق';

  @override
  String get isimsizKitap => 'كتاب بلا عنوان';

  @override
  String get muzikJustaudioIleBaslatildi => 'بدأت الموسيقى بـ just_audio.';

  @override
  String get terkNoktasi => '🔴 نقطة الهجر';

  @override
  String get italya => 'إيطاليا';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~\$السعر المحسوب لكل فصل مع عملات الخصم';
  }

  @override
  String get sistemYapilandirma => 'النظام والتكوين';

  @override
  String diffinminutesDkOnce(Object diff) {
    return 'منذ $diff.inMinutes دقائق';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'ماذا تفعل في وقت فراغك؟';

  @override
  String get ara => 'بحث...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return 'منذ $diff.inHours قبل ساعات';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned المعدنية المكتسبة';
  }

  @override
  String get acilisPopupDuyurulari => 'فتح الإعلانات المنبثقة';

  @override
  String get zorBirKararVermek => 'عليك أن تتخذ قرارا صعبا. مهما فعلت؟';

  @override
  String get paylastiginBirSeyiBegendi1 => '] أعجبك شيء قمت بمشاركته.';

  @override
  String get profilepicurl => 'ProfilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin => 'دعه يفتح الباب السري في القلعة';

  @override
  String get sistemMesaji => 'System Message';

  @override
  String get codex => 'Codex ✨';

  @override
  String get hedefDil => 'Target Language';

  @override
  String get ozet => 'SUMMARY';

  @override
  String get satislar => 'SALES';

  @override
  String get odemeler => 'PAYMENTS';

  @override
  String get magaza => 'STORE';

  @override
  String get belirtmekIstemiyorum => 'Prefer Not to Say';

  @override
  String get sohbetEt => 'Chat';

  @override
  String get begeni => 'Like';

  @override
  String get yeniYanit => 'New Reply';

  @override
  String get konumIzniReddedildi => 'Location permission denied';

  @override
  String get harikaBirHikayeYaz => 'Write a Great Story!';

  @override
  String get paylas => 'Share';

  @override
  String get yolunSonuBelirsiz => 'The end of the path is uncertain...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Earning, purchasing and responsibilities';

  @override
  String get codexWrapped1 => 'Codex Wrapped';

  @override
  String get memberAddedSuccessfully => 'Member added successfully!';

  @override
  String get addMember => 'Add Member';

  @override
  String get searchByUsername => 'Search by username...';

  @override
  String get shareChannel => 'Share Channel';

  @override
  String get addMembers1 => 'Add Members';

  @override
  String get editChannel1 => 'Edit Channel';

  @override
  String get deleteChannel => 'Delete Channel';

  @override
  String get thisActionCannotBeUndone => 'This action cannot be undone';

  @override
  String get deleteChannel1 => 'Delete Channel?';

  @override
  String get leaveChannel => 'Leave Channel';

  @override
  String get youWillNoLongerReceiveMessages =>
      'You will no longer receive messages';

  @override
  String get leaveChannel1 => 'Leave Channel?';

  @override
  String get inviteOthersToJoin => 'Invite others to join';

  @override
  String get channelId => 'Channel ID';

  @override
  String get channelIdCopiedToClipboard => 'Channel ID copied to clipboard';

  @override
  String get channelOwner => 'CHANNEL OWNER';

  @override
  String get roomManagement => 'ROOM MANAGEMENT';

  @override
  String get changePassword1 => 'Change Password';

  @override
  String get detayPaneli => 'Detail Panel';

  @override
  String get dilLanguage => 'Language';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Repair System';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Write a striking sentence or quote to attract readers.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'You can add a short subtitle or context.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Upload a custom background photo or customize color gradients.';

  @override
  String get hikayenizeCarpiciBirIsimVerin => 'Give your story a striking name';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'I own the copyright of this story.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'This story contains adult content.';

  @override
  String get codexOriginals1 => 'Codex Originals';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Most read and discussed stories by the community';

  @override
  String get enCokOkunan10Hikaye => 'Top 10 Most Read Stories';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Magic, adventure, school and immersive universes';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'High-rated, hidden gems waiting to be discovered';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Manage your account security and user preferences.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Earn from your works, upgrade your author status and join events.';

  @override
  String get toplulukEtkinlikler => 'Community & Events';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Platform rules, terms of use and privacy policies.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Access system management, moderation, finance and showcase tools.';

  @override
  String get kutuphane => 'Library';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'Create a novel or story fiction';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'This channel is for in-app alerts.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Sends emoji notifications based on device language.';

  @override
  String get addPeopleToRoom => 'Add People to Room';

  @override
  String get searchMembers1 => 'Search members';

  @override
  String get noAccessibleMembersFound => 'No accessible members found.';

  @override
  String get roomName => 'Room Name';

  @override
  String get categoryName => 'Category Name';

  @override
  String get voiceRoomFree => 'Voice Room (Free)';

  @override
  String get imageUrlOptional => 'Image URL (Optional)';

  @override
  String get perdePitch => 'Pitch';

  @override
  String get syncStats => 'Sync Stats';

  @override
  String get shareToChannel => 'Share to Channel';

  @override
  String commentCountYorum(int count) {
    return '$count Comments';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Stories • $followers Followers';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Created with Codex';
  }

  @override
  String priceCoinAy(String price) {
    return '$price Coins/month';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes min';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Words';
  }

  @override
  String durumStatus(String status) {
    return 'STATUS: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'LOGO SIZE: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'DATE: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Type a tag and press Enter';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Type a character name and press Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Exclusive series you can only read on Codex';

  @override
  String codexWrappedYear(String year) {
    return 'Codex Wrapped $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 Codex Wrapped $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $authorName';
  }

  @override
  String markerIndex(int index) {
    return 'Marker $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'I\'m $name! $description';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ System Repaired: $result';
  }

  @override
  String get varsayilan => 'DEFAULT';

  @override
  String get ornBolum4tenDiyalog => 'مثال: حوار لا يُنسى من الفصل الرابع...';

  @override
  String get profilFotografiSubtitle =>
      'الصورة الرمزية الدائرية التي ستظهر في قصصك وتعليقاتك.';

  @override
  String get kapakFotografiSubtitle =>
      'صورة عريضة ستظهر في أعلى ملفك الشخصي. الموصى به: 1500x500 بكسل';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return 'أهداك $senderName فصل \"$chapterTitle\"!';
  }

  @override
  String get birOkur => 'قارئ';

  @override
  String get codysStudyo => 'استوديو كوديز';

  @override
  String get yeniCodysTeaserOlustur => 'إنشاء تشويقة كوديز جديدة';

  @override
  String get codysYayinla => 'نشر كوديز';

  @override
  String get codysTeaseriniKesfetteYayinla => 'نشر تشويقة كوديز في استكشاف';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. ربط القصة (اختياري)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'اربط تشويقة كوديز بإحدى قصصك المنشورة.';

  @override
  String get alintiTeaserMetni => '2. الاقتباس ونص التشويقة';

  @override
  String get yazarNotuAciklama => '3. ملاحظة الكاتب / الوصف (اختياري)';

  @override
  String get gorselDegradeTasarimi => '4. تصميم الصورة والتدرج';

  @override
  String get bagimsizCodys => 'كوديز مستقل';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'ليس لديك أي قصص منشورة. يمكنك أيضاً نشر كوديز بشكل مستقل.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'يجب تسجيل الدخول لمشاركة كوديز.';

  @override
  String get codysBasariylaYayinlandi => 'تم نشر كوديز بنجاح! 🎉';

  @override
  String get codysOlusturCodex => 'إنشاء كوديز - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'هل أنت متأكد من حذف العقدة \"$title\"؟';
  }

  @override
  String dugumSilindi(String title) {
    return 'تم حذف \"$title\".';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'اقرأ هذه القصة التفاعلية الرائعة على تطبيق Codex: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'اكتب وصفاً قصيراً لجذب القراء. هذا هو نص واجهة قصتك...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'تعذر إنشاء كلمة المرور: $error';
  }

  @override
  String get buradanBaslaUst => '1. ابدأ من هنا';

  @override
  String get hikayeSonuUst => 'نهاية القصة';

  @override
  String get kararNoktasiUst => 'نقطة القرار';

  @override
  String get son => 'النهاية';

  @override
  String get eksik => 'مفقود';

  @override
  String get baslikZorunlu => 'العنوان *';

  @override
  String get kategoriZorunlu => 'الفئة *';

  @override
  String get dilZorunlu => 'اللغة *';

  @override
  String get hedefKitle => 'الجمهور المستهدف';

  @override
  String get kapakResmiUst => 'صورة الغلاف';

  @override
  String get orijinal => 'أصلي';

  @override
  String get isimsizHikaye => 'قصة بدون عنوان';

  @override
  String get azOnce => 'منذ قليل';

  @override
  String get begen => 'إعجاب';

  @override
  String get yorum => 'تعليق';

  @override
  String get hediye => 'هدية';

  @override
  String get geri => 'رجوع';

  @override
  String get yetiskin => 'للبالغين';

  @override
  String get karakterler => 'الشخصيات';

  @override
  String get evet => 'نعم';

  @override
  String get hayir => 'لا';

  @override
  String get genel => 'عام';

  @override
  String get detaylar => 'تفاصيل';

  @override
  String get ayarlar => 'الإعدادات';

  @override
  String get yeniHikayeOlustur => 'إنشاء قصة جديدة';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'حدد المعلومات الأساسية لقصتك';

  @override
  String get anonim => 'مجهول';

  @override
  String get bolumlerUpper => 'الفصول';

  @override
  String get yazarUpper => 'الكاتب';

  @override
  String get yorumlarUpper => 'التعليقات';

  @override
  String get duetBadge => 'دويتو';

  @override
  String get interaktifUpper => 'تفاعلي';

  @override
  String get goruntulenmeStat => 'المشاهدات';

  @override
  String get begeniStat => 'الإعجابات';

  @override
  String get yorumStat => 'تعليقات';

  @override
  String get kelimeStat => 'الكلمات';

  @override
  String get okumaStat => 'وقت القراءة';

  @override
  String get yayinTarihiLabel => 'تاريخ النشر';

  @override
  String get durumLabel => 'الحالة';

  @override
  String get dilLabel => 'اللغة';

  @override
  String get telifLabel => 'حقوق النشر';

  @override
  String get hedefKitleLabel => 'الجمهور المستهدف';

  @override
  String get kelimeSuffix => 'كلمة';

  @override
  String get dakikaSuffix => 'د';

  @override
  String get saatSuffix => 'س';

  @override
  String bolumParam(Object number) {
    return 'الفصل $number';
  }

  @override
  String get badgeOriginal => 'أصلي';

  @override
  String get readsCountSuffix => 'قراءة';

  @override
  String get likesCountSuffix => 'إعجاب';

  @override
  String get collectionNightReadsTitle => 'قراءات الليل';

  @override
  String get collectionNightReadsSubtitle => 'قصص غموض وإثارة مشوقة قبل النوم';

  @override
  String get collectionEpicWorldsTitle => 'عوالم ملحمية';

  @override
  String get collectionEpicWorldsSubtitle =>
      'ممالك سحرية وتنانين ورحلات أسطورية';

  @override
  String get collectionHeartbeatTitle => 'خفقان القلب';

  @override
  String get collectionHeartbeatSubtitle =>
      'حب شغوف ولقاءات لا تُنسى ومشاعر جياشة';

  @override
  String get tagTrailers => '🎬 عروض دعائية';

  @override
  String get tagAudio => '🎙️ صوتي';

  @override
  String get tagNewDiscoveries => '✨ اكتشافات جديدة';

  @override
  String get startCodysFeed => 'بدء بث كوديز';

  @override
  String get firstChapter => 'الفصل 1';

  @override
  String get untitledBook => 'كتاب بدون عنوان';

  @override
  String get tagGlobal => 'عالمي';

  @override
  String get enYeni => 'الأحدث';

  @override
  String get sonuc => 'نتائج';

  @override
  String get aboutUs => 'About Us';

  @override
  String get rules => 'Community Rules';

  @override
  String get contact => 'Contact & Support';

  @override
  String get legalNotice => 'Legal Notice';

  @override
  String get aboutUsTitle => 'About Codex';

  @override
  String get aboutUsContent =>
      'WELCOME TO CODEX - THE FUTURE OF DIGITAL STORYTELLING\n\n1. WHO WE ARE\nCodex is a next-generation interactive story reading and creative writing platform designed for readers and authors worldwide. We blend immersive visual design, branch-based narrative choice mechanics, community discussions, and creator monetization into a seamless cross-platform experience available on Web, iOS, and Android.\n\n2. INTERACTIVE READING EXPERIENCE\n- Reader Choices: Shape the storyline at key junction points and explore alternate endings.\n- Cody Short Quotes: Discover captivating story moments, quotes, and teasers crafted with custom gradient cards.\n- Audio & Narration: Listen to stories with rich narration audio and immersive soundtrack playback.\n- Live Discussions & In-Line Comments: Connect with fellow readers right inside chapter paragraphs.\n\n3. FOR WRITERS & CREATORS\n- Creator Monetization: Earn income from your stories through premium chapter locks, reader tipping, and exclusive author subscriptions.\n- Creator Studio: Draft stories, manage character sheets, set branch nodes, track analytics, and customize chapter unlock pricing.\n- Verified Author Badges: Build reputation, gain discoverability on trending billboards, and withdraw earnings directly to your bank account.\n\n4. GLOBAL ACCESSIBILITY\nCodex is localized into 60 global languages with instantaneous translation and responsive web design, empowering storytellers and readers across every continent.\n\nMission: To empower every voice to tell their story and provide readers with boundless immersive worlds.';

  @override
  String get communityRulesTitle => 'Community Guidelines & Content Rules';

  @override
  String get communityRulesContent =>
      'CODEX COMMUNITY GUIDELINES & CONTENT POLICIES\nLast Updated: 2026\n\n1. RESPECT AND SAFETY\nCodex is a welcoming community for creative expression. We maintain zero tolerance for:\n- Harassment, bullying, threats, or hate speech targeting race, ethnicity, religion, disability, gender, or sexual orientation.\n- Doxxing, sharing private personal details, or impersonating other individuals or creators.\n\n2. INTELLECTUAL PROPERTY & ORIGINAL WORK\n- You retain 100% of your intellectual property rights for original stories published on Codex.\n- Plagiarism, copying, translating without explicit permission, or uploading copyrighted works is strictly prohibited.\n- Repeat copyright infringement results in permanent account suspension and content removal.\n\n3. MATURE & SENSITIVE CONTENT\n- Stories containing mature themes (violence, explicit romance, psychological thrillers) must be properly tagged with the 18+ Mature label upon publication.\n- Unlabeled explicit content or content involving harm to minors will be permanently deleted immediately.\n\n4. FAIR USE & COMMUNITY CONDUCT\n- Do not spam comment sections, discussion boards, or reading lists with promotional links or irrelevant content.\n- Manipulation of reading metrics, artificial vote boosting, or botting accounts is strictly banned.';

  @override
  String get contactUsTitle => 'Contact & Help Center';

  @override
  String get contactUsContent =>
      'NEED HELP OR HAVE QUESTIONS? WE ARE HERE FOR YOU\n\n1. OFFICIAL SUPPORT EMAIL\nFor technical assistance, account inquiries, payment/wallet questions, or general feedback:\n- Email: hello@codexstories.com\n- Typical Response Time: Within 24-48 business hours.\n\n2. AUTHOR & VERIFICATION SUPPORT\nIf you are a writer applying for verified badge status, subscription revenue partnership, or contract inquiries:\n- Subject line prefix: [Author Support] or [Verification Request]\n- Send to: hello@codexstories.com\n\n3. COPYRIGHT & DMCA TAKEDOWN NOTICES\nIf you believe content on Codex infringes your copyright, please provide:\n- Identification of the copyrighted work.\n- URL/Link of the infringing material.\n- Proof of ownership and contact information.\n- Send to: hello@codexstories.com with subject [DMCA Notice].\n\n4. SOCIAL & COMMUNITY\nFollow our official channels for platform updates, writing competitions, and reading challenges.';

  @override
  String get legalDisclosureFullContent =>
      'LEGAL INFORMATION, MONETIZATION POLICY & DISCLAIMER\nLast Updated: 2026\n\n1. DIGITAL COIN ECONOMY\n- Coins purchased within Codex are virtual in-app goods used exclusively to unlock premium chapters, tip authors, and access exclusive content.\n- Virtual coins hold no cash equivalent and cannot be refunded or transferred outside of the platform.\n\n2. WRITER EARNINGS & WITHDRAWALS\n- Verified writers who earn coins through locked chapters, subscriber passes, and tips can request fiat payouts via the Writer Wallet.\n- Payout requests are subject to minimum withdrawal thresholds, standard processing verification, and regional tax regulations.\n\n3. PLATFORM FEE & OPERATING COSTS\n- Codex retains a standard platform fee to cover server infrastructure, cloud data storage, payment processor commissions, and continuous feature maintenance.\n\n4. DISCLAIMER OF LIABILITY\n- All user-generated stories, comments, and discussions represent solely the views of their respective authors.\n- Codex does not warrant that the service will be uninterrupted or error-free, but strives for maximum reliability and data integrity.';

  @override
  String get webGuestBannerText =>
      'يرجى تسجيل الدخول لقراءة القصص والفصول الموجودة في الدستور الغذائي.';

  @override
  String get storyPricingSettings => 'إعدادات تسعير القصة';

  @override
  String get manageStory => 'يدير';

  @override
  String get notificationsSeoDesc => 'مركز إخطارات وملاحظات الدستور الغذائي.';

  @override
  String get notificationsSubtitle =>
      'نشاط على قصصك وتفاعلات القراءة وإعلانات المجتمع';

  @override
  String get markAllReadSuccess =>
      'تم وضع علامة \"مقروءة\" على جميع الإشعارات.';

  @override
  String get supportAndFeedback => 'الدعم والتعليقات';

  @override
  String get noNotificationsYet => 'لا توجد إخطارات حتى الآن.';

  @override
  String get contactCodexTeam => 'اتصل بفريق الدستور الغذائي';

  @override
  String get contactCodexTeamDesc =>
      'شارك بتعليقاتك أو أفكارك المميزة أو المشكلات الفنية معنا.';

  @override
  String get feedbackSentSuccess => 'لقد تم إرسال ملاحظاتك بنجاح. شكرًا لك!';

  @override
  String get loginToViewNotifications =>
      'قم بتسجيل الدخول لعرض الإخطارات الخاصة بك';

  @override
  String get leaderboardSeoDesc =>
      'لوحة المتصدرين Codex: أفضل الكتاب، والأعمال الشائعة، والقراء الأكثر نشاطًا.';

  @override
  String get leaderboardSubtitle =>
      'كبار الكتاب، والأعمال الشائعة، والقراء الأكثر نشاطًا على Codex';

  @override
  String get metricReads => 'يقرأ';

  @override
  String get liste => 'قائمة';

  @override
  String get alinti => 'اقتباس';

  @override
  String get kategorilerVeKanallar => 'الفئات والقنوات';

  @override
  String get tartismaBaslatAciklama =>
      'شارك أفكارك مع المجتمع أو اطرح الأسئلة أو ناقش النظريات.';

  @override
  String get reklamKoduHtmlScript =>
      'رمز الإعلان (HTML / البرنامج النصي / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'للنشر بسرعة';

  @override
  String get gundemdekiKonular => 'المواضيع الشائعة';

  @override
  String get ilkTartismayiSenBaslat =>
      'لم يتم فتح أي مواضيع هنا حتى الآن. كن أول من يبدأ المناقشة!';

  @override
  String get etiketEkleHint =>
      'أضف علامات (على سبيل المثال، #خيال، #شخصيات)...';

  @override
  String get tartismaIcerigi => 'محتوى المناقشة';

  @override
  String get hikayeBagla => 'إرفاق القصة';

  @override
  String get reklamKoduHint =>
      'الصق الكود <script>...</script> أو <ins class=\'adsbygoogle\'>...</ins> هنا';

  @override
  String get inceleDetay => 'استكشاف';

  @override
  String get sohbetlerdeAra => 'البحث في الدردشات...';

  @override
  String get bannerBaslik => 'عنوان البانر';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'تمكين مواضع الإعلانات الأصلية والنصية عبر موقع الويب.';

  @override
  String get saatOnce => 'منذ ساعات';

  @override
  String get lutfenBirBaslikGirin => 'الرجاء إدخال عنوان';

  @override
  String get sponsorlu => 'برعاية';

  @override
  String get sponsorluIcerik => 'المحتوى المدعوم';

  @override
  String get gorsel => 'صورة';

  @override
  String get kanallardaAra => 'البحث في القنوات...';

  @override
  String get sen => 'أنت';

  @override
  String get tartismaBasariylaOlusturuldu => 'تم نشر المناقشة بنجاح!';

  @override
  String get oku => 'اقرأ';

  @override
  String get tartismaIcerikHint => 'ما هي أفكارك؟ أكتب التفاصيل هنا...';

  @override
  String get hikayeSec => 'اختر قصة';

  @override
  String get tartismaBasligiHint => 'أكتب عنوان مقنع يلخص الموضوع الرئيسي...';

  @override
  String get sponsorluIcerikAciklama =>
      'توصيات منسقة وإعلانات الناشرين لمجتمعنا.';

  @override
  String get baglantiPanoyaKopyalandi => 'تم نسخ الرابط إلى الحافظة!';

  @override
  String get haftaninYazarlari => 'كتاب الاسبوع';

  @override
  String get egik => 'مائل';

  @override
  String get birHataOlustu => 'حدث خطأ';

  @override
  String get teoriVeInceleme => 'النظرية والمراجعة';

  @override
  String get yenile => 'تحديث';

  @override
  String get gorselEkle => 'إضافة صورة';

  @override
  String get ayarlarBasariylaKaydedildi => 'تم حفظ الإعدادات بنجاح!';

  @override
  String get lutfenBirIcerikGirin => 'الرجاء إدخال محتوى المناقشة';

  @override
  String get yazarlarYukleniyor => 'جارٍ تحميل الكتّاب...';

  @override
  String get ozelSponsorBannerAyarlari => 'إعدادات شعار الراعي/الترويج المخصص';

  @override
  String get sonucBulunamadi => 'لم يتم العثور على نتائج';

  @override
  String get ornekBannerAciklama =>
      'على سبيل المثال: اكتشف سلسلتنا الخيالية الجديدة الآن!';

  @override
  String get yeniBirTartismaBaslat => 'ابدأ مناقشة جديدة';

  @override
  String get iptal => 'إلغاء';

  @override
  String get dakikaOnce => 'قبل دقائق';

  @override
  String get mesajlar => 'الرسائل';

  @override
  String get toplulukKurallariKisa =>
      'استخدم لغة محترمة، وحذر من المفسدين، واحترم حقوق النشر.';

  @override
  String get ornekBannerBaslik => 'على سبيل المثال: كتاب الأسبوع المميز';

  @override
  String get birKanalSecin => 'حدد قناة';

  @override
  String get reklamAyarlariniKaydet => 'حفظ إعدادات الإعلان';

  @override
  String get bannerHedefBaglanti => 'الرابط المستهدف للشعار (URL)';

  @override
  String get kanallar => 'القنوات';

  @override
  String get reklamlariEtkinlestir => 'تمكين الإعلانات';

  @override
  String get tartismaBasligi => 'عنوان المناقشة';

  @override
  String get kalin => 'جريئة';

  @override
  String get hikayeAraHint => 'البحث عن عنوان القصة أو المؤلف...';

  @override
  String get bagliHikaye => 'القصة المرفقة';

  @override
  String get yeniBirSohbetBaslatin =>
      'ابحث أو استخدم زر الرسالة الجديدة لبدء الدردشة مع القارئ أو الكاتب.';

  @override
  String get tartismayiYayinla => 'نشر المناقشة';

  @override
  String get profil => 'الملف الشخصي';

  @override
  String get yazarlikTavsiyesi => 'نصيحة الكتابة';

  @override
  String get kod => 'الكود';

  @override
  String get reklamYonetimi => 'إدارة الإعلانات';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'شارك أفكارك أو نظرياتك أو أسئلتك مع المجتمع...';

  @override
  String get reklamYonetimiAciklama =>
      'قم بتكوين المساحات الإعلانية والرعاية عبر موقع الويب.';

  @override
  String get toplulukKurallari => 'إرشادات المجتمع';

  @override
  String get hikayeHakkinda => 'حول القصة';

  @override
  String get bannerAciklama => 'وصف البانر';

  @override
  String get bannerGorselUrl => 'عنوان URL لصورة البانر';

  @override
  String get direktMesajlar => 'الرسائل المباشرة';

  @override
  String get kesfet => 'استكشاف';

  @override
  String get birSohbetSecin => 'حدد دردشة';

  @override
  String get pulseSixtyLanguagesLiterature => 'الأدب بـ 60 لغة';

  @override
  String get pulseAudioStoriesAndNarration => 'قصص صوتية وسرد';

  @override
  String get pulseInteractiveAndCoAuthored => 'تفاعلي ومتعدد المؤلفين';

  @override
  String get pulseWriterAndReaderClubs => 'نوادي الكتاب والقراء';

  @override
  String get appleSignInAdminTitle => 'تسجيل الدخول باستخدام Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'إظهار أو إخفاء خيار تسجيل الدخول باستخدام Apple لمستخدمي الويب والجوال.';

  @override
  String get secureAuthNote => 'تسجيل دخول آمن ومشفر • خصوصيتك محمية';

  @override
  String get kitapKulubu => 'نادي الكتاب';

  @override
  String get yazarlikTavsiyeleri => 'نصائح الكتابة';

  @override
  String get karakterAnalizi => 'تحليل الشخصيات';

  @override
  String get evrenTasarimi => 'بناء العوالم';

  @override
  String get sesliHikayeler => 'قصص صوتية';

  @override
  String get codexUyesi => 'عضو Codex';

  @override
  String get tartisma => 'نقاش';

  @override
  String get tumAkis => 'جميع الخلاصات';

  @override
  String get populerVeTrend => 'شائع ومتداول';

  @override
  String get benimBasliklarim => 'مواضيعي';

  @override
  String get okur => 'قارئ';

  @override
  String get anladim => 'فهمت';

  @override
  String get baglantiyiKopyala => 'نسخ الرابط';

  @override
  String get tartisBaglantiKopyalandi => 'تم نسخ رابط المناقشة إلى الحافظة!';

  @override
  String get buYorumuSilmekIstediginize =>
      'هل أنت متأكد أنك تريد حذف هذا التعليق؟';

  @override
  String get yorumuSil => 'حذف التعليق';

  @override
  String get userProfileNotFoundDesc =>
      'الملف الشخصي للمستخدم الذي تبحث عنه غير موجود أو تم حذفه.';

  @override
  String get accountDeleted => 'تم حذف الحساب';

  @override
  String get accountDeletedDesc =>
      'قام هذا المستخدم بحذف حسابه أو لم يعد الحساب نشطًا.';

  @override
  String get yazaraAboneOl => 'الاشتراك في الكاتب';

  @override
  String get jetonPaketleri => 'باقات العملات';

  @override
  String get codyBaglantisiKopyalandi => 'تم نسخ رابط Cody\'s إلى الحافظة!';

  @override
  String get seckinIcerik => 'محتوى مميز';

  @override
  String get yazarProfilineGit => 'الانتقال إلى الملف الشخصي';

  @override
  String get kayitliKitaplar => 'القصص المحفوظة';

  @override
  String get kutuphanemdeAraHint => 'البحث في المكتبة (العنوان، الكاتب)...';

  @override
  String get sonEklenenler => 'أضيفت حديثا';

  @override
  String get sonOkunanlar => 'المقروءة حديثا';

  @override
  String get dilVeBolge => 'اللغة والمنطقة';

  @override
  String get gorselIipucu => 'نصيحة الصورة';

  @override
  String get galeriyiAc => 'فتح المعرض';

  @override
  String get versiyon => 'الإصدار';

  @override
  String get bugunKatildin => 'انضممت اليوم';

  @override
  String get bugunKatildi => 'انضم اليوم';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'ليس لديك أي اشتراكات حتى الآن.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'يمكنك الاشتراك في كتابك المفضلين لدعمهم.';

  @override
  String get toplamAbonelik => 'إجمالي الاشتراكات';

  @override
  String get sizeOzelAvantajlar => 'مزاياك الحصرية:';

  @override
  String get bolumOkundu => 'فصل تمت قراءته';

  @override
  String get kararSorusu => 'سؤال القرار';

  @override
  String get kararSorusuOrnek => 'مثال: هل يجب على سارة فتح الباب؟';

  @override
  String get henuzAbonenizBulunmuyor => 'ليس لديك أي مشتركين حتى الآن.';

  @override
  String get satinAlAction => 'شراء';

  @override
  String get tumunuSatinAl => 'شراء جميع الفصول';

  @override
  String get tumBolumleriTekSeferdeAc => 'فتح جميع الفصول دفعة واحدة';

  @override
  String get tumBolumlerAcildi => 'تم فتح جميع الفصول! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'تم تحديث الأسعار بنجاح! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'تعيين أسعار الفصول وفتح القفل المجمع';

  @override
  String get yetersizBakiyeHata => 'رصيد غير كافٍ أو حدث خطأ.';

  @override
  String get readAction => 'قراءة';

  @override
  String get inceleAction => 'عرض';

  @override
  String get yeniListeOlustur => 'إنشاء قائمة جديدة';

  @override
  String get koleksiyonOlusturuldu => 'تم إنشاء المجموعة!';

  @override
  String get listeyiSil => 'حذف القائمة';

  @override
  String get listeSilindi => 'تم حذف القائمة.';

  @override
  String get inLibrary => 'في المكتبة';

  @override
  String get addToLibrary => 'إضافة إلى المكتبة';

  @override
  String get harikaExclamation => 'رائع!';

  @override
  String get abonelereSunulanAvantajlar => 'مزايا للمشتركين:';

  @override
  String get toplamAbone => 'إجمالي المشتركين';

  @override
  String get communityNewsHeadline => 'نبض المجتمع';

  @override
  String get communityLiveBadge => 'مباشر';

  @override
  String communityUserJoined(String name) {
    return 'انضم $name إلى Codex! أهلاً وسهلاً! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return 'نشر $name كتابه الأول: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return 'شارك $name قصة جديدة: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» يتصدر قائمة الشائع الآن! 🔥';
  }

  @override
  String get communityJustNow => 'الآن';

  @override
  String get communityViewAction => 'عرض';

  @override
  String get differentExperiences => 'تجارب فريدة';

  @override
  String get interactiveStoriesTitle => 'قصص تفاعلية';

  @override
  String get interactiveStoriesSubtitle => 'حدد النهاية باختياراتك';

  @override
  String get interactiveStoriesBadge => 'خيارك';

  @override
  String get duetStoriesTitle => 'قصص ثنائية';

  @override
  String get duetStoriesSubtitle => 'مؤلفان، أسطورة واحدة';

  @override
  String get duetStoriesBadge => 'تأليف مشترك';

  @override
  String dailyReadingStreak(int count) {
    return 'سلسلة قراءة $count أيام';
  }

  @override
  String dailyGoalProgress(int current, int target) {
    return 'تمت قراءة $current/$target دقيقة اليوم • رائع!';
  }

  @override
  String get dailyQuoteTitle => 'اقتباس اليوم';

  @override
  String get quoteSampleText =>
      '«الكلمات كنجوم السماء، تضيء بمفردها لكنها معاً تصنع كوناً.»';

  @override
  String get quoteAuthor => 'نادي كودكس الأدبي';

  @override
  String get quoteStory => 'همس النجوم';

  @override
  String shareProfileMessage(String name, String username, String url) {
    return 'تحقق من الملف الشخصي لـ $name (@$username) على Codex:\n$url';
  }

  @override
  String get channelTitle => 'قناة';

  @override
  String monthlySupportCoins(int price) {
    return 'الدعم الشهري: $price عملة كودكس';
  }

  @override
  String get confirmUpper => 'تأكيد';

  @override
  String get newReadingListTitle => 'قائمة قراءة جديدة';

  @override
  String get enterListNameHint => 'أدخل اسم القائمة...';

  @override
  String get addFirstBoardPhoto => 'أضف صورتك الأولى للوحة';

  @override
  String get codysTeasersTitle => 'إعلانات كوديز';

  @override
  String get followingStatus => 'مُتابع';

  @override
  String get followAction => 'متابعة';

  @override
  String get ratingUpper => 'التقييم';

  @override
  String get savedUpper => 'محفوظ';

  @override
  String get authorsNoteUpper => 'ملاحظة المؤلف';

  @override
  String get showLess => 'عرض أقل';

  @override
  String get readMore => 'اقرأ المزيد';

  @override
  String charactersCountNoun(int count) {
    return '$count شخصيات';
  }

  @override
  String get vibeDarkAtmosphere => 'أجواء مظلمة';

  @override
  String get vibeTimeTravel => 'السفر عبر الزمن';

  @override
  String get vibeEmotionalDepth => 'عمق عاطفي';

  @override
  String get vibeMysteryIntrigue => 'غموض وتشويق';

  @override
  String get vibeFastPaced => 'إيقاع سريع';

  @override
  String get vibeEpicMagic => 'سحر ملحمي';

  @override
  String get vibeImmersiveStory => 'قصة غامرة';

  @override
  String get vibeUniqueWorld => 'عالم فريد';

  @override
  String get storyVibesUpper => 'أجواء القصة';

  @override
  String get characterThoughtsUpper => 'خواطر البطل';

  @override
  String get tableOfContentsUpper => 'جدول المحتويات';

  @override
  String get searchChaptersTooltip => 'البحث في الفصول';

  @override
  String get sortNewestFirst => 'الأحدث أولاً';

  @override
  String get sortOldestFirst => 'الأقدم أولاً';

  @override
  String get searchChapterHint => 'ابحث عن اسم الفصل أو رقمه...';

  @override
  String get noMatchingChapters => 'لم يتم العثور على فصول مطابقة';

  @override
  String get audioUpper => 'صوتي';

  @override
  String get nextUpper => 'التالي';

  @override
  String readingTimeRemaining(int minutes) {
    return 'متبقي $minutes دقيقة للقراءة';
  }

  @override
  String get bookCompletedMessage => 'اكتمل الكتاب! 🎉';

  @override
  String get readingProgressUpper => 'تقدم القراءة';

  @override
  String reviewsCount(int count) {
    return '$count مراجعات';
  }

  @override
  String get rateAndReview => 'تقييم ومراجعة';

  @override
  String get rateAndReviewUpper => 'تقييم';

  @override
  String get rateAndReviewDesc => 'شارك أفكارك حول القصة مع القراء.';

  @override
  String get writeReviewHint => 'اكتب مراجعتك هنا...';

  @override
  String get reviewSharedSuccess => 'تمت مشاركة التقييم بنجاح!';

  @override
  String get submitReviewUpper => 'إرسال التقييم';

  @override
  String get reReadUpper => 'إعادة القراءة';

  @override
  String continueFromChapter(int chapter, int pct) {
    return 'متابعة من الفصل $chapter ($pct%)';
  }

  @override
  String get readersAlsoRead => 'قرأ القراء أيضاً';

  @override
  String angelInvestorSuccess(String title) {
    return 'تهانينا! لقد أصبحت المستثمر الملاك الرسمي لقصة $title!';
  }

  @override
  String get angelInvestorFailed =>
      'تعذر إكمال الرعاية. قد يكون رصيدك غير كافٍ.';

  @override
  String get tierGold => 'ذهبي';

  @override
  String get perkPatronWall => 'اسم دائم على \'جدار الداعمين\' في صفحة القصة';

  @override
  String get perkSecretEpilogue =>
      'الوصول إلى \'الخاتمة السرية / خلف الكواليس\' الحصرية للكاتب';

  @override
  String get perkPatronBadge =>
      'شارة راعٍ حصرية تتألق في التعليقات والملف الشخصي';

  @override
  String becomePatronWithCoins(int coins) {
    return 'كن داعماً مقابل $coins عملة كودكس';
  }

  @override
  String get exploreSubtitle => 'اكتشف القصص والأكوان والمؤلفين';

  @override
  String get popularGenres => 'الأنواع الشائعة';

  @override
  String get genresCountSuffix => 'أنواع';

  @override
  String get curatedBadge => 'مختارة';

  @override
  String get topTenBadge => 'أفضل 10';

  @override
  String get trendingRankBadge => 'شائع';

  @override
  String get storyCountUnit => 'أعمال';

  @override
  String get codexOriginalBadge => 'CODEX أصلي';

  @override
  String get newReleases => 'إصدارات جديدة';

  @override
  String get popularAuthors => 'المؤلفون المشهورون';

  @override
  String get anonymousUser => 'مجهول';

  @override
  String get newBadge => 'جديد';

  @override
  String get chapterDecisionPoll => 'استطلاع قرار نهاية الفصل';

  @override
  String get pollClosed => 'منتهي';

  @override
  String pollSubtitleDesc(int count) {
    return 'قد يصيغ المؤلف الفصل التالي بناءً على الخيار الأكثر تصويتاً • $count صوت';
  }

  @override
  String pollVoteCount(int count) {
    return '$count صوت';
  }

  @override
  String get endOfChapterPollTitle => 'استطلاع قرار / توقعات نهاية الفصل';

  @override
  String get addEndOfChapterPoll => 'إضافة استطلاع نهاية الفصل';

  @override
  String get endOfChapterPollDesc =>
      'يمكن للقراء التصويت على اختيارات القصة أو التوقعات في نهاية الفصل.';

  @override
  String get updateChapterAndPollDesc => 'تحديث التغييرات وإعدادات الاستطلاع.';

  @override
  String get pollBadge => 'استطلاع';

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
