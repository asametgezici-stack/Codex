// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kazakh (`kk`).
class AppLocalizationsKk extends AppLocalizations {
  AppLocalizationsKk([String locale = 'kk']) : super(locale);

  @override
  String get appName => 'Кодекс';

  @override
  String get codyTitle => 'Кодидікі';

  @override
  String get codySubtitle => 'Сырғыту арқылы жаңа оқиғаларды табыңыз';

  @override
  String get publish => 'Жариялау';

  @override
  String get selectStoryOptional => '1. Story таңдаңыз (қосымша)';

  @override
  String get noStoryNeeded => 'Жазбаңызды оқиғаға байланыстырудың қажеті жоқ.';

  @override
  String get independentPost => 'Тәуелсіз пост';

  @override
  String get selectColor => 'Түсті таңдаңыз';

  @override
  String get sendMessage => 'Хабар ретінде жіберу';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nМен бұл керемет Кодиді Codex қолданбасынан таптым! ✨\nҚазір жүктеп алу: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Коди жасаңыз';

  @override
  String get livePreview => 'ТІКЕЛЕЙ КӨРСЕТУ';

  @override
  String get quoteHint => 'Мұнда таңқаларлық дәйексөз жазыңыз ...';

  @override
  String get gradientPresets => 'Градиенттің алдын ала орнатулары';

  @override
  String get codySuccess => 'Коди сәтті қосылды! 🎉';

  @override
  String get codyEmpty => 'Кодис әлі жоқ.';

  @override
  String get saved => 'Сақталды';

  @override
  String get savedTeasersSubtitle => 'Сақталған жазбаларыңыз';

  @override
  String get noSavedTeasers => 'Сіз әлі ешбір жазбаны сақтамадыңыз.';

  @override
  String get readingList => 'ОҚУ ТІЗІМІ';

  @override
  String get premiumMembership => 'Премиум мүшелік';

  @override
  String get premiumBenefit => 'Шектеусіз оқу және жазу';

  @override
  String get readingHistory => 'Тарихты оқу';

  @override
  String get coinStore => 'Монета дүкені';

  @override
  String get dayMode => 'Күндізгі режим';

  @override
  String get nightMode => 'Түнгі режим';

  @override
  String get helpSupport => 'Анықтама және қолдау';

  @override
  String get shareApp => 'Қолданбаны бөлісу';

  @override
  String get viewProfile => 'Профильді қарау';

  @override
  String get shareAppText =>
      'Codex - әңгімелерді оқу және жазу платформасы\n\nМыңдаған оқиғаларды ашыңыз, өзіңізді жазыңыз!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Ашу';

  @override
  String get noDiscoverContent => 'Әлі ашылатын мазмұн жоқ.';

  @override
  String sharedTeaser(String title) {
    return 'Коди бөлісті: $title';
  }

  @override
  String sentTo(String name) {
    return '$name мекенжайына жіберілді';
  }

  @override
  String get sendToFriend => 'Досқа жіберу';

  @override
  String get searchFriend => 'Достарды іздеу...';

  @override
  String get ok => 'Жарайды';

  @override
  String get cancel => 'Болдырмау';

  @override
  String get delete => 'Жою';

  @override
  String error(String errorMessage) {
    return 'Қате: $errorMessage';
  }

  @override
  String get loading => 'Жүктелуде...';

  @override
  String get trendingStories => 'Танымал оқиғалар 🔥';

  @override
  String get bestOfWeek => 'Аптаның үздіктері';

  @override
  String get bestOfWeekDesc => 'Көбісі осы аптада оқыды';

  @override
  String get hiddenGems => 'Жасырын асыл тастар';

  @override
  String get hiddenGemsDesc => 'Ашылуын күтуде';

  @override
  String get shortAndSweet => 'Қысқа және тәтті';

  @override
  String get shortAndSweetDesc => 'Бір отырыста аяқтауға болатын әңгімелер';

  @override
  String get featuredCollections => 'Таңдаулы жинақтар';

  @override
  String get freshAuthors => 'ЖАҢА АВТОРЛАР 🌟';

  @override
  String get waitingToBeDiscovered => 'АШЫЛУЫН КҮТЕМІН 💎';

  @override
  String get whatsYourMood => 'Көңіл-күйіңіз қандай?';

  @override
  String get moodSad => 'Қайғылы';

  @override
  String get moodExciting => 'Қызықты';

  @override
  String get moodRomantic => 'Романтикалық';

  @override
  String get moodScary => 'Қорқынышты';

  @override
  String get moodRelaxing => 'Демалу';

  @override
  String get moodMysterious => 'Жұмбақ';

  @override
  String get moodFunny => 'Күлкілі';

  @override
  String get processing => 'Өңдеуде...';

  @override
  String get save => 'Сақтау';

  @override
  String get update => 'Жаңарту';

  @override
  String get add => 'қосу';

  @override
  String get close => 'Жабу';

  @override
  String get send => 'Жіберу';

  @override
  String get share => 'Бөлісу';

  @override
  String get message => 'Хабарлама';

  @override
  String get linkCopied => 'Сілтеме алмасу буферіне көшірілді';

  @override
  String get edit => 'Өңдеу';

  @override
  String get remove => 'Жою';

  @override
  String get unknown => 'Белгісіз';

  @override
  String get status => 'Күй';

  @override
  String get reject => 'Қабылдамау';

  @override
  String get pay => 'Төлеу';

  @override
  String get price => 'Бағасы';

  @override
  String get yes => 'Иә';

  @override
  String get no => 'Жоқ';

  @override
  String get all => 'Барлығы';

  @override
  String loginFailed(String error) {
    return 'Жүйеге кіру сәтсіз аяқталды: $error';
  }

  @override
  String generalError(String message) {
    return 'Жалпы қате: $message';
  }

  @override
  String get googleUser => 'Google пайдаланушысы';

  @override
  String get defaultBioReader => 'Сәлем, мен жаңа оқырманмын!';

  @override
  String get defaultBioWriter => 'Сәлем, мен жаңадан келген жазушымын!';

  @override
  String get fillAllFields => 'Барлық өрістерді толтырыңыз.';

  @override
  String get ageRestrictionError =>
      'Бұл қолданбаны пайдалану үшін сіз кемінде 13 жаста болуыңыз керек.';

  @override
  String get unknownError => 'Қате орын алды, әрекетті қайталаңыз.';

  @override
  String get login => 'Жүйеге кіру';

  @override
  String get signup => 'Тіркелу';

  @override
  String get email => 'Электрондық пошта';

  @override
  String get invalidEmail =>
      'Жарамсыз электрондық пошта мекенжайын енгіздіңіз.';

  @override
  String get username => 'Пайдаланушы аты';

  @override
  String get usernameHint => 'Мысалы: кітап құрты';

  @override
  String get usernameLengthError => 'Кемінде 4 таңба.';

  @override
  String get usernameSpaceError => 'Бос орындарды қамтуға болмайды.';

  @override
  String get password => 'Құпия сөз';

  @override
  String get passwordLengthError => 'Кемінде 6 таңба.';

  @override
  String get gender => 'Жыныс';

  @override
  String get female => 'Әйел';

  @override
  String get male => 'Еркек';

  @override
  String get preferNotToSay => 'Айтпағанды жөн көр';

  @override
  String get birthDate => 'Туған күні';

  @override
  String get select => 'таңдаңыз';

  @override
  String get or => 'немесе';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Есептік жазбаңыз жоқ па? Тіркелу';

  @override
  String get haveAccountLogin => 'Есептік жазбаңыз бар ма? Жүйеге кіру';

  @override
  String get oneLastStep => 'Соңғы қадам! 🎉';

  @override
  String get completeInfoToContinue =>
      'Жалғастыру үшін ақпаратыңызды толтырыңыз.';

  @override
  String get chooseUsername => 'Пайдаланушы атын таңдаңыз';

  @override
  String get completeRegistration => 'Тіркеуді аяқтаңыз';

  @override
  String get loginNeededTitle => 'Жүйеге кіру қажет';

  @override
  String get loginNeededSubtitle =>
      'Бұл әрекетті орындау үшін жүйеге кіру керек.';

  @override
  String get signInWithGoogle => 'Google арқылы жүйеге кіріңіз';

  @override
  String get signInWithApple => 'Apple арқылы жүйеге кіріңіз';

  @override
  String get otherLoginOptions => 'Басқа кіру опциялары';

  @override
  String get writerPortal => 'ЖАЗУ ПОРТАЛЫ';

  @override
  String get continuingStories => 'ЖАЛҒАСТЫРУДА';

  @override
  String get completedStories => 'АЯҚТАЛДЫ';

  @override
  String get saving => 'САҚТАУДА...';

  @override
  String get storyPublished => 'ӘҢГІМЕ ЖАРИЯЛАНДЫ!';

  @override
  String get draftCreated => 'ЖОБА ҚҰРЫЛДЫ!';

  @override
  String get writeNewStory => 'ЖАҢА ӘҢГІМЕ ЖАЗЫҢЫЗ';

  @override
  String get noCompletedStories => 'Сізде әлі аяқталған оқиғалар жоқ.';

  @override
  String get noStoriesYet => 'Сізде әлі әңгіме жоқ.';

  @override
  String get untitled => 'АТАУСЫЗ';

  @override
  String get draft => 'ЖОБА';

  @override
  String get createNewStory => 'ЖАҢА ӘҢГІМЕ ЖАСАУ';

  @override
  String get create => 'ЖАСАУ';

  @override
  String get selectCover => 'ҚАҚПАНЫ ТАҢДАУ';

  @override
  String get storyTitleLabel => 'ӘҢГІМЕ ТАҚЫРЫБЫ';

  @override
  String get categoriesLabel => 'САНАТТАР (ТЕК 1 ТАҢДАУ)';

  @override
  String get selectCategory => 'САНАТТЫ ТАҢДАУ';

  @override
  String get selectCategorySingle => 'САНАТТЫ ТАҢДАУ (ТЕК 1)';

  @override
  String get heroes => 'БАТЫРЛАР';

  @override
  String get addCharacterName => 'ТАҢБА АТЫН ҚОСУ';

  @override
  String get targetAudience => 'МАҚСАТТЫ АУДЕРИЯ';

  @override
  String get adultLabel => 'ЕРЕСЕК (18+)';

  @override
  String get descriptionIntro => 'СИПАТТАМАСЫ / КІРІСПЕ';

  @override
  String get writeIntroWithAI => 'AI көмегімен кіріспе жазыңыз';

  @override
  String get summaryHint =>
      'Оқырмандарды қызықтыратын кіріспе немесе түйіндеме жазыңыз...';

  @override
  String get addTagHint => 'Тег қосу (Enter пернесін басыңыз)';

  @override
  String get copyrights => 'АВТОРЛЫҚ ҚҰҚЫҚТАР';

  @override
  String get copyrightType => 'АВТОРЛЫҚ ҚҰҚЫҚ ТҮРІ';

  @override
  String get allRightsReserved => 'Барлық құқықтар қорғалған';

  @override
  String get allRightsReservedDesc =>
      'Бұл шығармаға барлық құқықтар авторға тиесілі. Оның ешбір бөлігін рұқсатсыз көшіруге болмайды.';

  @override
  String get publicDomain => 'Қоғамдық домен';

  @override
  String get publicDomainDesc =>
      'Бұл жұмыс авторлық құқық шектеулерінен босатылған. Оны кез келген адам пайдалана алады, өзгерте алады және тарата алады.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (атрибуция)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Басқалар бұл жұмысты авторға лайықты баға берген жағдайда бөлісіп, бейімдей алады.';

  @override
  String get creativeCommonsNonCommercial =>
      'Creative Commons (коммерциялық емес)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Басқалар бұл жұмысты тек коммерциялық емес мақсаттар үшін несие арқылы бөлісе және бейімдей алады.';

  @override
  String get copyrightAccept =>
      'Мен авторлық құқық ережелерін оқыдым және әңгімемнің түпнұсқа екеніне келісемін.';

  @override
  String get aiRequirementWarning =>
      'AI үшін тақырыпты, санатты және кем дегенде бір таңбаны енгізіңіз.';

  @override
  String get aiGenerating => 'AI оқиғаның кіріспесін жазып жатыр... 🤖';

  @override
  String get introCreated => 'Кіріспе жасалды! ✨';

  @override
  String get aiNoResponse => 'AI жауап бере алмады.';

  @override
  String get draftManagement => 'ЖОБА БАСҚАРУ';

  @override
  String get published => 'ЖАРИЯЛАНДЫ';

  @override
  String get completed => 'АЯҚТАЛДЫ';

  @override
  String get storyCompletedMsg =>
      'Әңгіме АЯҚТАЛДЫ деп белгіленеді.\nБұл оқиғаның аяқталғанын және жаңа тараулар келмейтінін көрсетеді.\n\nӘңгіме «Аяқталды» қойындысына өтеді.';

  @override
  String get storyContinuingMsg =>
      'Әңгіме ЖАЛҒЫСТЫ деп белгіленіп, \"Ағымдағы\" қойындысына жылжытылады.';

  @override
  String get completeStoryQuestion => 'Толық оқиға?';

  @override
  String get continueStoryQuestion => 'Әңгімені жалғастыру керек пе?';

  @override
  String get storyCompletedSuccess => 'Әңгіме аяқталды! 🎉';

  @override
  String get storyReactivated => 'Сюжет қайта іске қосылды.';

  @override
  String get editStoryDetails => 'Оқиға мәліметтерін өңдеу';

  @override
  String get isStoryPaidQuestion => 'Бұл оқиға ақылы бола ма?';

  @override
  String get publishing => 'Жариялануда...';

  @override
  String get storyPublishedSuccess => 'Әңгіме жарияланды!';

  @override
  String get chapterUpdated => 'Бөлім жаңартылды!';

  @override
  String get chapterAdded => 'Бөлім қосылды';

  @override
  String get wordCountBonus => '🌟 1000+ сөз! Жиналған ұпайлар.';

  @override
  String get chapterDeleted => 'Бөлім жойылды.';

  @override
  String get deleteStoryQuestion => 'ӘҢГІМЕ ЖОЮ?';

  @override
  String get deleteStoryWarning =>
      'Бұл әрекетті қайтару мүмкін емес.\n\n- Әңгіме дерекқордан жойылады.\n- Барлық тараулар жойылады.\n– Оқырмандар кітапханасынан жойылады.\n\nСіз сенімдісіз бе?';

  @override
  String get yesDelete => 'Иә, Жою';

  @override
  String get generalStats => 'ЖАЛПЫ СТАТИСТИКА';

  @override
  String get totalWords => 'ЖАЛПЫ СӨЗДЕР';

  @override
  String get totalComments => 'ЖАЛПЫ ПІКІРЛЕР';

  @override
  String get totalLikes => 'ЖАЛПЫ ҰНАУ';

  @override
  String get readDuration => 'ОҚУ ҰЗАҚТЫҒЫ';

  @override
  String get chapterInteractionAnalysis => 'БӨЛІМДЕРДІҢ ӨЗАРА ӘСЕРЛЕРІН ТАЛДАУ';

  @override
  String get mostRatedChapter => 'ЕҢ БАҒАЛАУ БАРАУ';

  @override
  String get mostCommentedChapter => 'ЕҢ КӨП ПІКІРЛЕНДІ ТАРАУ';

  @override
  String get scopeAnalysis => 'АУҚАТЫ ТАЛДАУ';

  @override
  String get longestChapter => 'ЕҢ ҰЗЫН ТАРАУ';

  @override
  String get shortestChapter => 'ЕҢ ҚЫСҚА ТАРАУ';

  @override
  String get noData => 'Деректер жоқ';

  @override
  String get noChaptersAdded => 'ӘЛІ ЕШҚАНДАЙ ТАРАУЛАР ҚОСЫЛМАЙДЫ.';

  @override
  String get scheduled => 'ЖОСПАРЛАНДЫРЫЛҒАН';

  @override
  String get publishToAddChapters =>
      'БӨЛІМДЕР ҚОСУ ҮШІН ӘҢГІМЕЛЕРДІ ЖАРИЯЛАҢЫЗ.';

  @override
  String get writeNewChapter => 'ЖАҢА ТАРАУ ЖАЗУ';

  @override
  String get untitledChapter => 'Атаусыз тарау';

  @override
  String get editorLoadError => 'Редакторды жүктеу қатесі';

  @override
  String get chapterUpper => 'ТАРАУ';

  @override
  String get aiWriterAssistant => '✨ AI жазушы көмекшісі';

  @override
  String get continueStory => 'Әңгімені жалғастыру';

  @override
  String get aiContinueDesc => 'Өткен тарауларды талдап, жалғастырады.';

  @override
  String get createDraftScene => 'Нобай/көрініс жасау';

  @override
  String get aiDraftDesc =>
      'Тақырып пен кейіпкерлерді беріңіз, көрініс жасаңыз.';

  @override
  String get fixGrammar => 'Грамматиканы және ағынды түзетіңіз';

  @override
  String get aiFixDesc => 'Ағымдағы мәтінді өңдейді.';

  @override
  String get sceneCreator => 'Сахна жасаушы';

  @override
  String get sceneTopic => 'Көрініс тақырыбы / Оқиға';

  @override
  String get sceneTopicHint => 'Мысалы: Ахмет ескі сандықты тауып алды...';

  @override
  String get sceneCharacters => 'Сахнадағы кейіпкерлер';

  @override
  String get sceneCharactersHint => 'Мысалы: Ахмед, Айсе...';

  @override
  String get aiReadingHistory => 'Өткен тарауларды оқып, жалғастыру... 📖';

  @override
  String get storyContinued => 'Әңгіме жалғасын тапты! ✨';

  @override
  String get turkish => 'түрік';

  @override
  String get english => 'Ағылшын';

  @override
  String get russian => 'орыс';

  @override
  String get german => 'неміс';

  @override
  String get french => 'француз';

  @override
  String get spanish => 'испан';

  @override
  String get italian => 'итальян';

  @override
  String get aiThinking => 'АИ ойланып жатыр... 🤖';

  @override
  String get added => 'Қосылды';

  @override
  String get aiResults => 'AI нәтижелері';

  @override
  String get publishingOptions => 'Жариялау опциялары';

  @override
  String get publishNow => 'Қазір жариялау';

  @override
  String get publishNowDesc => 'Бөлім бірден көрінеді.';

  @override
  String get schedulePublish => 'Жариялауды жоспарлау';

  @override
  String get schedulePublishDesc => 'Күн мен уақытты таңдау үшін жылжыңыз.';

  @override
  String get selectDate => 'Күнді таңдаңыз';

  @override
  String get deleteChapter => 'тарауды жою';

  @override
  String get deleteChapterConfirm => 'Осы тарауды шынымен жойғыңыз келе ме?';

  @override
  String get draftSaved => 'Нобай сақталды.';

  @override
  String get editChapter => 'Тарауды өңдеу';

  @override
  String get newChapter => 'Жаңа тарау';

  @override
  String get chapterTitleLabel => 'Тарау тақырыбы';

  @override
  String wordCount(int count) {
    return '$count Сөздер';
  }

  @override
  String get attention => 'НАЗАР АУДАРЫҢЫЗ!';

  @override
  String get seederWarning =>
      'Бұл дерекқорға 50 пайдаланушы мен жүздеген оқиғаларды қосады. Жалғастыру керек пе?';

  @override
  String get seederSuccess => 'Сынақ деректері сәтті жасалды!';

  @override
  String get fixingData => 'Деректер түзетілуде... Күте тұрыңыз.';

  @override
  String get dataFixed => 'Деректер сәтті түзетілді! Қазір іздеуге болады.';

  @override
  String get logoUpdated => 'ЛОГО ЖАҢАРТЫЛДЫ!';

  @override
  String get logoReset => 'Әдепкі логотипке қалпына келтіру.';

  @override
  String get paymentSuccess => 'ТӨЛЕМ СӘТТІ.';

  @override
  String get requestRejected => 'СҰРАНЫМ ҚАБЫЛДАДЫ';

  @override
  String get userVerified => 'ПАЙДАЛАНУШЫ ТЕКСЕЛДІ! КӨК БЕЛГІ БЕРІЛДІ.';

  @override
  String get featuredLimitError => 'КӨРМЕ ҮШІН 5 КІТАП ҚОСА АЛАСЫЗ.';

  @override
  String get addedToFeatured => 'КІТАП КӨРМЕМЕН ҚОСЫЛДЫ!';

  @override
  String get removedFromFeatured => 'КІТАП КӨРМЕҢДЕН АЛЫНДЫ!';

  @override
  String get addNewPackage => 'ЖАҢА ПАКЕТ ҚОСУ';

  @override
  String get editPackage => 'ПАКЕТТИ ӨҢДЕУ';

  @override
  String get coinAmountHint => 'ТИЫН СОМАНЫ (Мыс.: 100)';

  @override
  String get priceHint => 'БАҒАСЫ (TL) (Мыс.: 39,99)';

  @override
  String get deleteConfirmation => 'Растауды жою';

  @override
  String get packageDeleteWarning => 'БҰЛ ПАКЕТ ДҮКЕНДЕН АЛЫНАТЫН.';

  @override
  String get adminPanel => 'БАСҚАРУ ПАНЕЛІ';

  @override
  String get dashboard => 'БАСҚАРУ ТАҚТАСЫ';

  @override
  String get sales => 'САТУ';

  @override
  String get payments => 'ТӨЛЕМДЕР';

  @override
  String get approvals => 'БЕКІТУ';

  @override
  String get store => 'ДҮКЕН';

  @override
  String get showcase => 'КӨРНЕЛЕУ';

  @override
  String get settings => 'ПАРАМЕТРЛЕР';

  @override
  String get generalStatus => 'ЖАЛПЫ МӘРТЕБЕСІ';

  @override
  String get totalRevenue => 'ЖАЛПЫ ТАБЫС';

  @override
  String get totalExpense => 'ЖАЛПЫ ШЫҒЫНДАР';

  @override
  String get netProfit => 'ТАЗА ПАЙДА';

  @override
  String get totalSales => 'ЖАЛПЫ САТУ';

  @override
  String get paidRequests => 'АҚЫЛЫ СҰРАНЫСТАР';

  @override
  String get databaseTools => 'ДЕРЕКТЕР БАЗАСЫ ҚҰРАЛДАР';

  @override
  String get createTestData => 'ТЕСТ ДЕРЕКТЕРІН ЖАСАУ (50 ПАЙДАЛАНУШЫ)';

  @override
  String get fixData => 'БАР ДЕРЕКТЕРДІ ТҮЗЕТУ (Кілтсөздерді қосу)';

  @override
  String get searchNameOrEmail => 'АТЫ НЕМЕСЕ ЭЛЕКТРОНДЫҚ ПОЧТА ІЗДЕУ';

  @override
  String get noRecordFound => 'ЖАЗБА ТАБЫЛМАДЫ.';

  @override
  String get noRequests => 'АПЛЕНЦИЯЛАР ЖОҚ.';

  @override
  String get noPendingRequests => 'КҮТІЛГЕН АПЛЕНЦИЯЛАР ЖОҚ.';

  @override
  String get noEmail => 'ЭЛЕКТРОНДЫҚ ПОЧТА ЖОҚ';

  @override
  String get noPackagesAdd => 'ПАКЕТТЕР ЖОҚ. ҚОСУ (+)';

  @override
  String get codexCoin => 'CODEX MOIN';

  @override
  String get searchBookTitle => 'КІТАП ТАҚЫРЫПЫН ІЗДЕУ...';

  @override
  String get bookNotFound => 'КІТАП ТАБЫЛМАДЫ.';

  @override
  String showcaseNumber(int number) {
    return 'Көрме нөмірі: $number';
  }

  @override
  String get addToShowcase => 'КӨРМЕЗГЕ ҚОСУ';

  @override
  String get full5of5 => 'ТОЛЫҚ (5/5)';

  @override
  String get appearanceLogo => 'КӨРІНІСІ ЖӘНЕ ЛОГО';

  @override
  String get currentLogo => 'АҒЫМДАҒЫ ЛОГО';

  @override
  String get uploadLogo => 'ЛОГОГО ЖҮКТЕП АЛУ';

  @override
  String get resetToDefault => 'Әдепкі бойынша ҚАЛПЫНА ҚОСУ';

  @override
  String logoSize(int size) {
    return 'ЛОГО ӨЛШЕМІ: ${size}px';
  }

  @override
  String get themeColors => 'ТАҚЫРЫП ТҮСТЕРІ';

  @override
  String get primaryColor => 'Негізгі түс';

  @override
  String get backgroundColor => 'ФОН ТҮСІ';

  @override
  String get pickColor => 'Түс таңдау';

  @override
  String get editorsChoice => 'РЕДАКТОР ТАҢДАУЫ';

  @override
  String get readNow => 'ҚАЗІР ОҚУ';

  @override
  String get storiesOfTheDay => 'КҮНДІҢ ОҚИҒАЛАРЫ 📅';

  @override
  String get completedStoriesSection => 'АЯҚТАЛҒАН ӘҢГІМЕЛЕР ✅';

  @override
  String get codexPicks => 'КОДЕКС ТАҢДАУЛАР ✨';

  @override
  String get immersiveStories => 'ҚЫЗМЕТТІ ӘҢГІМЕЛЕР 😲';

  @override
  String get codexOriginals => 'КОДЕКС ТҰПНЫҚТАР';

  @override
  String get popularTrend => 'ТАНЫМАЛ ЖӘНЕ ТРЕНДТІ';

  @override
  String get browseCategories => 'КАТЕГОРИЯЛАРДЫ ШАРУ';

  @override
  String get homeTab => 'Үй';

  @override
  String get exploreTab => 'ЗЕРТТЕУ';

  @override
  String get writeTab => 'Жазыңыз';

  @override
  String get libraryTab => 'КІТАПХАНА';

  @override
  String get profileTab => 'ПРОФИЛЬ';

  @override
  String get codexAiEnabled => 'CODEX AI ҚОСУ';

  @override
  String get aiRequirementTitle => '💡 Жүйе талаптары';

  @override
  String get aiRequirementBody =>
      'Codex AI - оқиға кейіпкерлерімен нақты уақыт режимінде өзара әрекеттесуге мүмкіндік беретін жоғары өнімді интеллект. Ең жақсы тәжірибе үшін келесі сипаттамаларды ұсынамыз:';

  @override
  String get aiWarningRisk =>
      '⚠️ Ескерту: талаптардан төмен құрылғылар кешігуі немесе күтпеген апатқа ұшырауы мүмкін.';

  @override
  String get aiMinRam => '• Ең аз 4 ГБ жедел жады (6 ГБ+ ұсынылады)';

  @override
  String get aiGpuRequired => '• OpenCL қолдауы бар GPU';

  @override
  String get startAiChat => 'AI чатын бастаңыз';

  @override
  String get writersOfWeek => 'АПТА ЖАЗУШЫЛАРЫ';

  @override
  String get mostActive => 'ЕҢ БЕЛСЕНДІ';

  @override
  String get continueReading => 'ОҚУДЫ ЖАЛҒАСТЫРУ';

  @override
  String get whereYouLeftOff => 'Сіз қалдырған жер';

  @override
  String get noStories => 'Әзірге әңгіме жоқ.';

  @override
  String get writersFlow => 'Жазушылар ағыны';

  @override
  String get storyDownloading => 'Әңгіме жүктеп алынуда...';

  @override
  String get downloadComplete => 'Жүктеп алу аяқталды!';

  @override
  String get deleteConfirmationTitle => 'Жою керек пе?';

  @override
  String get deleteConfirmationBody => 'Бұл оқиға құрылғыңыздан жойылады.';

  @override
  String get downloadsDeleted => 'Жүктеулер жойылды.';

  @override
  String get addedToLibrary => 'Кітапханаға қосылды!';

  @override
  String get removedFromLibrary => 'Кітапханадан жойылды.';

  @override
  String get offlineWarning => 'Интернет жоқ және әңгіме жүктелмеді.';

  @override
  String get offlineSelectChapter => 'Офлайн режимі: тарауды таңдаңыз.';

  @override
  String get noChapters => 'Әлі тараулар жоқ.';

  @override
  String get chapter => 'тарау';

  @override
  String get chapters => 'тараулар';

  @override
  String get chapterNotDownloaded => 'Бұл тарау жүктелмеген!';

  @override
  String get lockedChapter => 'Құлыпталған тарау';

  @override
  String get lockedContentWarning =>
      'Бұл Codex Original мазмұны. Оқу үшін құлыпты ашу керек.';

  @override
  String get unlock => 'Құлыпты ашу';

  @override
  String get unlockCost => 'Құны: 5 тиын';

  @override
  String get chapterUnlockedEnjoy => 'Бөлім құлпы ашылды! Ләззат алыңыз.';

  @override
  String get insufficientCoins => 'Монеталар жеткіліксіз';

  @override
  String get insufficientCoinsBody =>
      'Сізде теңгерім жеткіліксіз. Дүкенге бару керек пе?';

  @override
  String get goToStore => 'Дүкенге өтіңіз';

  @override
  String get tipSent => 'Кеңес жіберілді!';

  @override
  String get supportAuthor => 'Қолдау авторы';

  @override
  String get supportAuthorBody =>
      'Егер сізге бұл оқиға ұнаса, авторды қолдау үшін монеталарды жіберуге болады.';

  @override
  String get likes => 'Ұнатады';

  @override
  String get comments => 'Пікірлер';

  @override
  String get views => 'көріністер';

  @override
  String get readingTime => 'мин оқу';

  @override
  String get offlineMode => 'Офлайн режимі';

  @override
  String get storyDownloadedOfflineMsg =>
      'Бұл оқиға жүктелді. Сіз оқуды бастай аласыз.';

  @override
  String get deleteOfflineData => 'Сюжетті жою (офлайн деректер)';

  @override
  String get noInternetOrStoryNotFound => 'Интернет немесе оқиға табылмады.';

  @override
  String get author => 'Автор';

  @override
  String get noSummary => 'Түйіндеме жоқ.';

  @override
  String get summary => 'Түйіндеме';

  @override
  String get characters => 'Батырлар';

  @override
  String get adultWarning => 'ЕРЕСЕК (18+)';

  @override
  String get general => 'Жалпы';

  @override
  String get copyrightUnknown => 'Авторлық құқық белгісіз';

  @override
  String get startReading => 'Оқуды бастау';

  @override
  String get youMayAlsoLike => 'Сізге де ұнауы мүмкін';

  @override
  String get cost5Coins => 'Құны: 5 тиын';

  @override
  String get chapterUnlockedMsg => 'Бөлім құлпы ашылды! Ләззат алыңыз.';

  @override
  String get tipSentMsg => 'Кеңес жіберілді!';

  @override
  String get downloadCompleteMsg => 'Жүктеп алу аяқталды!';

  @override
  String get insufficientBalance => 'БАЛАНС ЖЕТІСТІК';

  @override
  String get tipSentSuccess => 'КЕҢЕС ЖІБЕРІЛДІ! 🎉';

  @override
  String get chapterLockedTitle => 'Бөлім құлыпталған';

  @override
  String get chapterLockedDesc =>
      'Оқу үшін осы Кодекстің түпнұсқа тарауының құлпын ашу керек.';

  @override
  String get unlockWith5Coins => '5 монетамен құлыпты ашыңыз';

  @override
  String get addInlineComment => 'Кірістірілген түсініктеме қосыңыз';

  @override
  String get commentedText => 'Түсініктеме берілген мәтін:';

  @override
  String get yourComment => 'Сіздің пікіріңіз:';

  @override
  String get writeYourOpinion => 'Өз пікіріңізді жазыңыз...';

  @override
  String get saveComment => 'Пікірді сақтау';

  @override
  String get inlineCommentSaved => 'Кірістірілген түсініктеме сақталды!';

  @override
  String get chapterComments => 'Тарау пікірлері';

  @override
  String get inlineComments => 'Кірістірілген пікірлер';

  @override
  String get beFirstToComment => 'Бірінші болып пікір қалдырыңыз!';

  @override
  String get noInlineComments =>
      'Әзірге кірістірілген пікірлер жоқ. Біреуін қосу үшін мәтінді таңдаңыз!';

  @override
  String get writeChapterComment => 'Пікіріңізді жазыңыз...';

  @override
  String get commentSent => 'Пікір жіберілді!';

  @override
  String get appearanceSettings => 'Көрініс параметрлері';

  @override
  String get theme => 'Тақырып';

  @override
  String get dayTheme => 'Күн';

  @override
  String get sepiaTheme => 'Сепия';

  @override
  String get nightTheme => 'Түн';

  @override
  String get fontSize => 'Қаріп өлшемі';

  @override
  String get fontType => 'Қаріп түрі';

  @override
  String get defaultFont => 'Әдепкі';

  @override
  String get serifFont => 'Сериф';

  @override
  String get monospaceFont => 'Моноғарыш';

  @override
  String get supportWriterTitle => 'ҚОЛДАУ ЖАЗУШЫ 🎁';

  @override
  String get supportWriterDesc =>
      'Авторға алғыс білдіру үшін тиындар жіберіңіз.';

  @override
  String get editProfile => 'ПРОФИЛЬДІ ӨҢДЕУ';

  @override
  String get setProfilePic => 'Профиль суретін орнату';

  @override
  String get setCoverPic => 'Мұқаба суретін орнату';

  @override
  String get usernameError =>
      'Пайдаланушы аты кемінде 4 таңбадан тұруы және бос орын болмауы керек.';

  @override
  String get basicInfo => 'НЕГІЗГІ АҚПАРАТ';

  @override
  String get displayName => 'АТТЫ КӨРСЕТУ';

  @override
  String get usernameLabel => 'USERNAME';

  @override
  String get bioLabel => 'БИО';

  @override
  String get details => 'МӘЛІМЕТТЕР';

  @override
  String get location => 'ЖЕРІ';

  @override
  String get birthDateLabel => 'ТУҒАН КҮН (КК-АА-ЖЖЖЖ)';

  @override
  String get writingStyle => 'Жазу стилі';

  @override
  String get website => 'ВЕБ САЙТ';

  @override
  String get favGenre => 'Сүйікті жанр';

  @override
  String get updateFullStory => 'Толық оқиғаны жаңарту';

  @override
  String get updated => 'Жаңартылған!';

  @override
  String get writerWallet => 'Жазушы әмиян 💰';

  @override
  String get pleaseLogin => 'Жүйеге кіріңіз.';

  @override
  String get walletNotFound => 'Әмиян деректері табылмады.';

  @override
  String get activateWallet => 'Әмиянды іске қосыңыз';

  @override
  String get totalEarnings => 'Жалпы табыс';

  @override
  String get earned => 'Табылды';

  @override
  String get commission => 'Комиссия';

  @override
  String get net => 'тор';

  @override
  String get withdrawMoney => 'Ақшаны алу';

  @override
  String get lastTransactions => 'Соңғы транзакциялар';

  @override
  String get noTransactions => 'Әзірге транзакциялар жоқ.';

  @override
  String get boughtChapter => 'тарауын сатып алды';

  @override
  String get withdrawalRequest => 'Шығару туралы өтініш';

  @override
  String withdrawableAmount(double amount) {
    return 'Алынатын: $amount ₺';
  }

  @override
  String get fullName => 'Толық аты-жөні';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Сома (TL)';

  @override
  String get submitRequest => 'Сұраныс жіберу';

  @override
  String get requestReceived => 'Шығару туралы өтініш қабылданды!';

  @override
  String get newFollower => 'Жаңа жазылушы 🎉';

  @override
  String get startedFollowingYou => 'сізге ілесе бастады!';

  @override
  String get unfollow => 'ЖАЗЫЛМАУ';

  @override
  String get follow => 'Бақылаңыз';

  @override
  String get weeklyRank => 'АПТАЛЫҚ РЕТ';

  @override
  String youAreRanked(int rank) {
    return 'СІЗ №$rank ОРЫНДАЛСЫЗ';
  }

  @override
  String get readingStats => 'ОҚУ СТАТИСТИКАСЫН';

  @override
  String get words => 'СӨЗДЕР';

  @override
  String get books => 'КІТАПТАР';

  @override
  String get points => 'Ұпайлар';

  @override
  String get streak => 'СТРЕК';

  @override
  String get badgeCollection => 'БЕЛГІЛІК ЖИНАУ';

  @override
  String get favGenres => 'СҮЙІКТІ ЖАНРЛАР';

  @override
  String get viewTable => 'КЕСТЕНІ ҚАРАУ';

  @override
  String get stories => 'ӘҢГІМЕЛЕР';

  @override
  String get boards => 'ТАҚТАЛАР';

  @override
  String get achievements => 'ЖЕТІСТІКТЕР';

  @override
  String get about => 'ТУРАЛЫ';

  @override
  String get addNewPhoto => 'ЖАҢА ФОТО ҚОСУ';

  @override
  String get uploading => 'Жүктеп салынуда...';

  @override
  String get boardEmpty => 'ТАҚТА БОС';

  @override
  String get sharePhoto => 'ФОТОМЕН БӨЛІСІҢІЗ';

  @override
  String get writeDescription => 'Сипаттама жазу...';

  @override
  String get fastUploadStarted => 'Жылдам жүктеп салу басталды...';

  @override
  String get success => 'СӘТТІЛІК!';

  @override
  String get deletePhotoWarning => 'Бұл фотосурет тақтадан біржола жойылады.';

  @override
  String get photoDeleted => 'Фото жойылды.';

  @override
  String get wordHunter => 'WORD HUNTER';

  @override
  String get chapterBeast => 'ЖАҢҒЫЗ ТАРАУ';

  @override
  String get masterWriter => 'ШЕБЕР ЖАЗУШЫ';

  @override
  String get wordWizard => 'СӨЗ ШЕБЕРІ';

  @override
  String get commentator => 'КОММЕНТАТОР';

  @override
  String get critic => 'СЫН';

  @override
  String get phenomenon => 'ФЕНОМЕН';

  @override
  String get explorer => 'EXPLORER';

  @override
  String get streakCatcher => 'СТРЕК АУАУШЫ';

  @override
  String get librarian => 'КІТАПХАНАШЫ';

  @override
  String noStoriesInCat(String category) {
    return '\'$category\' ішінде оқиғалар жоқ.';
  }

  @override
  String get messages => 'Хабарламалар';

  @override
  String get noMessagesYet => 'Әлі хабарлар жоқ.';

  @override
  String get searchUser => 'Пайдаланушыны іздеу...';

  @override
  String get userNotFound => 'Пайдаланушы табылмады';

  @override
  String get noChatHistory => 'Тарих жоқ. Сәлем айт! 👋';

  @override
  String get photoMessage => '📷 Фото';

  @override
  String get writeMessage => 'Хабарлама жазу...';

  @override
  String get rooms => 'Бөлмелер';

  @override
  String get pinnedMessages => 'Бекітілген хабарлар';

  @override
  String slowModeHint(int count) {
    return 'Баяу режим белсенді (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return '$roomName ішіндегі хабар...';
  }

  @override
  String get searchMessagesHint => 'Хабарламалардан іздеу...';

  @override
  String get channelType => 'Арна түрі';

  @override
  String get generalChannel => 'Жалпы (әркім жариялай алады)';

  @override
  String get announcementChannel => 'Хабарландыру арнасы';

  @override
  String get onlyAdminsCanPost => 'Тек админдер ғана жаза алады.';

  @override
  String get channelName => 'Арна атауы';

  @override
  String get readingBuddy => 'Оқушы дос';

  @override
  String get matchModeClosed => 'Сәйкестік режимі жабық';

  @override
  String get matchModeDesc =>
      'Сіз сияқты кітаптарды оқитын адамдармен кездесу үшін сәйкестік жүйесін қосыңыз.\n\nСіздің фотосуреттеріңіз бен қызығушылықтарыңыз сіздің картаңыз ретінде әрекет етеді.';

  @override
  String get startMatching => 'Сәйкестендіруді бастау';

  @override
  String get whoAreYouLookingFor => 'Кімді іздеп жүрсің?';

  @override
  String get everyone => 'Барлығы';

  @override
  String get matchFound => '🔥 СӘйкестік табылды!';

  @override
  String matchedWith(String name) {
    return 'Сіз $name сәйкес келдіңіз!';
  }

  @override
  String get startChattingDesc =>
      'Хабарламалар экранында сөйлесуді бастауға болады.';

  @override
  String get keepSwiping => 'Сырғытуды жалғастырыңыз';

  @override
  String get writeMessageBtn => 'Хабарлама жазу';

  @override
  String get noOneLeft => 'Әзірге матчтар қалмады.';

  @override
  String noOneInCat(String category) {
    return '$category ішінен ешкім табылмады.';
  }

  @override
  String get resetHistoryRetry => 'Тарихты қалпына келтіру және қайталау';

  @override
  String get sameBookReason => 'Бір кітапты оқу 📖';

  @override
  String get commonInterestsReason => 'Ортақ мүдделер 🎭';

  @override
  String get discoverNewReason => 'Жаңа біреуді ашыңыз 👋';

  @override
  String get myLibrary => 'МЕНІҢ КІТАПХАНАМ';

  @override
  String get downloads => 'ЖҮКТЕП АЛУ';

  @override
  String get libraryEmpty => 'Кітапхана бос.\nExplore жаңалықтарын қосыңыз!';

  @override
  String get downloadsEmpty =>
      'Жүктеп алулар жоқ.\nОқиға мәліметтерінен жүктеп алуға болады.';

  @override
  String get deletingAllNotifications => 'Барлық хабарландырулар жойылуда...';

  @override
  String get noNotificationsToDelete => 'Жойылатын хабарландырулар жоқ.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count хабарландырулар жойылды.';
  }

  @override
  String deleteError(String error) {
    return 'Жою қатесі: $error';
  }

  @override
  String get notifications => 'Хабарландырулар';

  @override
  String get deleteAllConfirm => 'Барлығын жою';

  @override
  String get deleteAllWarning =>
      'Барлық хабарландырулар жойылады. Сіз сенімдісіз бе?';

  @override
  String get profileInfoMissing =>
      'Профиль ақпараты жоқ. Хабарламаны тіркеу қатесі.';

  @override
  String get noNotifications => 'Әзірге хабарландырулар жоқ.';

  @override
  String get newChapterPrefix => 'Жаңа тарау:';

  @override
  String get newInlineCommentTitle => 'Жаңа кірістірілген түсініктеме 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name таңдауыңызға пікір қалдырды.';
  }

  @override
  String get deleteAccountWarning =>
      '30 күн ішінде жүйеге кірсеңіз, есептік жазбаңызды қалпына келтіруге болады.\n30 күннен кейін барлық деректер біржола жойылады.';

  @override
  String get continueBtn => 'ЖАЛҒАСТЫРУ';

  @override
  String get securityCheck => 'ҚАУІПСІЗДІК ТЕКСЕРІСІ';

  @override
  String get enterPasswordConfirm => 'Растау үшін құпия сөзді енгізіңіз.';

  @override
  String get verificationRequest => 'ТЕКСЕРУ СҰРАНЫ';

  @override
  String get verificationRequestDesc =>
      'Тіркелгіңіздің түпнұсқа және маңызды екенін растайсыз ба?\n\nСұрау әкімші тақтасында жасалады.';

  @override
  String get submitApplication => 'ӨТІНІМДІ ЖІБЕРУ';

  @override
  String get applicationSent => 'Өтінім сәтті жіберілді!';

  @override
  String get verifiedAccount => 'ТЕКСЕЛГЕН ЕСЕПТІК';

  @override
  String get applicationUnderReview => 'ҚОЛДАНБА ҚАРАЛУДА';

  @override
  String get requestVerification => 'ТЕКСЕРУДІ СҰРАУ';

  @override
  String get account => 'ACCOUNT';

  @override
  String get logout => 'ШЫҒУ';

  @override
  String get codexStore => 'Codex дүкені 💎';

  @override
  String get webPaymentNotSupported => 'Веб төлемге қолдау көрсетілмейді';

  @override
  String get useMobileForCoins =>
      'Монеталарды сатып алу немесе жарнамаларды көру үшін мобильді қолданбаны пайдаланыңыз.';

  @override
  String get paymentFailed => 'Төлем орындалмады.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Сәттілік! $amount Монеталар жүктелді.';
  }

  @override
  String get freeCoin => 'Тегін монета';

  @override
  String get watchAdEarnCoin => 'Жарнаманы қараңыз, 1 тиын алыңыз!';

  @override
  String get watch => 'КӨРІҢІЗ';

  @override
  String get googlePlayPackages => 'Google Play пакеттері';

  @override
  String get appStorePackages => 'App Store пакеттері';

  @override
  String get productNotFound => 'Өнім табылмады.';

  @override
  String get storeConnectionFailed => 'Дүкен байланысы сәтсіз аяқталды.';

  @override
  String get leaderboard => 'Көшбасшылар тақтасы 🏆';

  @override
  String get metricWord => 'Сөз';

  @override
  String get metricRating => 'Рейтинг';

  @override
  String get metricFollower => 'Ізбасар';

  @override
  String shareImageText(String url) {
    return 'Мұны Codex қолданбасында тексеріңіз: $url';
  }

  @override
  String get ended => 'АЯҚТАЛДЫ';

  @override
  String get continueReadingBtn => 'Оқуды жалғастыру';

  @override
  String get newMatchGreeting => 'Бұл матч! Сәлем айтыңыз 👋';

  @override
  String get ongoing => 'Ағымдағы';

  @override
  String get newStory => 'Жаңа әңгіме';

  @override
  String get categorySelectLabel => 'Санат таңдау';

  @override
  String get youngAdult => 'Жас ересек';

  @override
  String get newAdult => 'Жаңа ересек';

  @override
  String get adult => 'Ересек';

  @override
  String get createStoryTitle => 'Story жасау';

  @override
  String get createButton => 'Жасау';

  @override
  String get coverSelect => 'Cover таңдаңыз';

  @override
  String get pickCategory => 'Санатты таңдаңыз';

  @override
  String get addCharacterLabel => 'Таңба қосу';

  @override
  String get targetAudienceLabel => 'Мақсатты аудитория';

  @override
  String get descriptionIntroLabel => 'Кіріспе / Сипаттама';

  @override
  String get aiIntroButton => 'AI көмегімен кіріспе жазыңыз';

  @override
  String get introHint => 'Әңгімеңізбен қысқаша таныстырып өтсеңіз...';

  @override
  String get addTagLabel => 'Тег қосу';

  @override
  String get copyrightsLabel => 'Авторлық құқықтар';

  @override
  String get copyrightTypeLabel => 'Авторлық құқық түрі';

  @override
  String get copyrightAcceptLabel =>
      'Мен авторлық құқықтар мен ережелерді қабылдаймын.';

  @override
  String get searchHint => 'Кітапты, тақырыпты немесе тегті іздеу...';

  @override
  String categorySearchHint(String categoryName) {
    return '$categoryName ішінен іздеу...';
  }

  @override
  String get works => 'Жұмыстар';

  @override
  String get woman => 'Әйел';

  @override
  String get man => 'Адам';

  @override
  String get startChatting => 'Сөйлесуді бастау';

  @override
  String get matchScreenTitle => 'Сәйкестік экраны';

  @override
  String get filter => 'Сүзгі';

  @override
  String get noMatchesLeft => 'Сәйкестіктер қалмады';

  @override
  String noMatchesFilter(String gender) {
    return '$gender бойынша сәйкестіктер жоқ';
  }

  @override
  String get resetHistory => 'Тарихты қалпына келтіру';

  @override
  String get notSpecified => 'Көрсетілмеген';

  @override
  String get catAction => 'Әрекет';

  @override
  String get catSciFi => 'Ғылыми фантастика';

  @override
  String get catDystopia => 'Дистопиялық';

  @override
  String get catFantasy => 'Қиял';

  @override
  String get catTeen => 'Жасөспірімдер фантастикасы';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Триллер';

  @override
  String get catMystery => 'Жұмбақ';

  @override
  String get catHorror => 'Ужас';

  @override
  String get catWerewolf => 'Қасқыр';

  @override
  String get catNonFiction => 'Фантастика';

  @override
  String get catHumor => 'Әзіл';

  @override
  String get catParanormal => 'паранормальдық';

  @override
  String get catRomance => 'Романтика';

  @override
  String get catSpiritual => 'Рухани';

  @override
  String get catPoetry => 'Поэзия';

  @override
  String get catHistorical => 'Тарихи фантастика';

  @override
  String get catVampire => 'Вампир';

  @override
  String get catLiterary => 'Әдеби фантастика';

  @override
  String get catFanfic => 'Фанфик';

  @override
  String get catDrama => 'Драма';

  @override
  String get catFuturistic => 'Футуристік';

  @override
  String get catClassics => 'Классика';

  @override
  String get catBiography => 'Өмірбаяны';

  @override
  String get catPhilosophy => 'Философия';

  @override
  String get catNovella => 'роман';

  @override
  String get cantStopReading => 'Оқуды тоқтату мүмкін емес';

  @override
  String get home => 'Үй';

  @override
  String get explore => 'Зерттеу';

  @override
  String get write => 'Жазыңыз';

  @override
  String get library => 'Кітапхана';

  @override
  String get profile => 'Профиль';

  @override
  String get writersOfTheWeek => 'Аптаның жазушылары';

  @override
  String get downloaded => 'Жүктеп алынды';

  @override
  String get emptyLibrary =>
      'Кітапхана бос. Explore қолданбасынан жаңа оқиғаларды қосыңыз.';

  @override
  String get emptyDownloads => 'Әзірге ешқандай оқиғалар жүктеп алынбады.';

  @override
  String get sendTip => 'Кеңес жіберу';

  @override
  String get profileTitle => 'Профиль';

  @override
  String get followers => 'жазылушы';

  @override
  String get following => 'Бақылау';

  @override
  String get readingLists => 'ЖИНАҚТАР';

  @override
  String get aboutMe => 'Мен туралы';

  @override
  String get joined => 'Қосылды';

  @override
  String get logOut => 'ШЫҒУ';

  @override
  String get deleteAccount => 'Есептік жазбаны жою';

  @override
  String get noWorksYet => 'Әлі бөлісілген жұмыстар жоқ.';

  @override
  String get noReadingLists => 'Оқу тізімдері әлі жасалмаған.';

  @override
  String get editProfileTitle => 'Профильді өңдеу';

  @override
  String get changeProfilePhoto => 'Профиль фотосуретін өзгерту';

  @override
  String get changeCoverPhoto => 'Мұқаба фотосуретін өзгерту';

  @override
  String get enterUsername => 'Пайдаланушы атын енгізіңіз';

  @override
  String get bioHint => 'Өзіңізді қысқаша сипаттаңыз...';

  @override
  String get websiteHint => 'Веб-сайт немесе әлеуметтік желі сілтемесі';

  @override
  String get locationHint => 'Қала, ел';

  @override
  String get saveChanges => 'Өзгерістерді сақтау';

  @override
  String get profileUpdated => 'Профиль сәтті жаңартылды!';

  @override
  String get uploadingImage => 'Кескін жүктеп салынуда...';

  @override
  String get imageUploadError => 'Кескінді жүктеп салу қатесі.';

  @override
  String get enterValidUrl => 'Жарамды URL мекенжайын енгізіңіз.';

  @override
  String get createdBoards => 'Құрылған тақталар';

  @override
  String get earnedBadges => 'Алынған төсбелгілер';

  @override
  String get totalPoints => 'Жалпы ұпайлар';

  @override
  String get userBio => 'Пайдаланушы биосы';

  @override
  String get noBadgesYet => 'Әлі ешқандай танымбелгі алынған жоқ.';

  @override
  String get supportButton => 'Қолдау';

  @override
  String get sendGift => 'Сыйлық жіберу';

  @override
  String get gift => 'Сыйлық';

  @override
  String get supportConfirmTitle => 'Жазушыны қолдау';

  @override
  String get supportConfirmMsg =>
      'Осы оқиғаны қолдау үшін монеталарды жібергіңіз келе ме?';

  @override
  String get giftSentThanks => 'Қолдауыңызға рахмет! 🎁';

  @override
  String get onlineStatus => 'Онлайн';

  @override
  String get offlineStatus => 'Офлайн';

  @override
  String get typingStatus => 'Терілуде...';

  @override
  String lastSeen(String time) {
    return 'Соңғы көрген уақыты: $time';
  }

  @override
  String get typeSomething => 'Бірдеңе теріңіз...';

  @override
  String get deleteChatTitle => 'Чатты жою';

  @override
  String get deleteChatConfirm =>
      'Бұл чат біржола жойылады. Сіз сенімдісіз бе?';

  @override
  String get blockUserTitle => 'Пайдаланушыны блоктау';

  @override
  String get blockUserConfirm =>
      'Бұл пайдаланушыны шынымен блоктағыңыз келе ме?';

  @override
  String get muteNotifications => 'Хабарландырулардың дыбысын өшіру';

  @override
  String get unmuteNotifications => 'Хабарландырулардың дыбысын қосу';

  @override
  String get yesterday => 'Кеше';

  @override
  String get audioMessage => 'Аудио хабарлама';

  @override
  String get videoMessage => 'бейне';

  @override
  String get fileMessage => 'Файл';

  @override
  String get markAllRead => 'Барлығын оқылған деп белгілеңіз';

  @override
  String get clearAll => 'Барлығын өшіру';

  @override
  String get notificationSettings => 'Хабарландыру параметрлері';

  @override
  String newFollowerNotif(String name) {
    return '$name сізге жазыла бастады.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name сіздің әңгімеңіз ұнады: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name сіздің әңгімеңізге түсініктеме берді.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Жаңа тарау';
  }

  @override
  String get systemMessage => 'Жүйелік хабар';

  @override
  String get earlier => 'Бұрын';

  @override
  String get newNotif => 'Жаңа';

  @override
  String get monthlyRank => 'Айлық дәреже';

  @override
  String get allTimeRank => 'Барлық уақытта';

  @override
  String get topWriters => 'Үздік жазушылар';

  @override
  String get topReaders => 'Үздік оқырмандар';

  @override
  String get rankColumn => 'Дәреже';

  @override
  String get scoreColumn => 'Ұпай';

  @override
  String get userColumn => 'Пайдаланушы';

  @override
  String get retention => 'Сақтау';

  @override
  String get audience => 'Аудитория';

  @override
  String get avgReadingTime => 'Орт. Оқу уақыты';

  @override
  String get readerRetention => 'Оқырманды сақтау';

  @override
  String get ageGroups => 'Жас топтары';

  @override
  String get dailyReadsTitle => 'Күнделікті оқулар (соңғы 14 күн)';

  @override
  String get noDailyData => 'Күнделікті деректер әлі жоқ.';

  @override
  String get dailyDataDesc =>
      'Оқылымдар басталған кезде сіз мұнда күн негізіндегі графикті көресіз.';

  @override
  String get noReadingData => 'Әзірге оқу деректері жоқ.';

  @override
  String get readingDataDesc =>
      'Оқырмандар тарауларды оқығанда диаграмма пайда болады.';

  @override
  String get realReadingStats => 'Тараулар бойынша нақты оқу статистикасы';

  @override
  String get noAudienceData => 'Аудитория деректері жеткіліксіз.';

  @override
  String get audienceDataDesc => 'Деректер аудитория өскен сайын пайда болады.';

  @override
  String get writerSubscription => 'Жазушыға жазылу';

  @override
  String get subscribe => 'ЖАЗЫЛУ';

  @override
  String get subscribed => 'Жазылды';

  @override
  String subscriptionInfo(int amount) {
    return 'Жазылым: $amount Монеталар / ай';
  }

  @override
  String get subscribeConfirm => 'Жазылғыңыз келе ме?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Ай сайын жазылу арқылы авторға $name қолдау көрсетіңіз.\n\nҚұны: $name Монеталар';
  }

  @override
  String get insufficientCoinsSub =>
      'Баланс жеткіліксіз. Дүкенге бару керек пе?';

  @override
  String get subscriptionSuccess => 'Сәтті жазылды!';

  @override
  String get subscriptionRevenue => 'Табыс артықшылығынан пайда алу';

  @override
  String get shareQuote => 'Дәйексөзмен бөлісу';

  @override
  String get shareAsImage => 'Кескін ретінде бөлісіңіз';

  @override
  String get shareOnInstagram => 'Бөлісу';

  @override
  String quoteFromStory(String storyTitle) {
    return '$storyTitle дәйексөз...';
  }

  @override
  String get codexOriginal => 'КОДЕКС ТҰПНЫ';

  @override
  String get subscriptionApply => 'Жазылушының авторлық қосымшасы';

  @override
  String get subscriptionActive => 'Жазылым белсенді';

  @override
  String get subscriptionPending => 'Жазылым қолданбасы күтілуде';

  @override
  String get subscriptionDialogTitle => 'ЖАЗЫЛУҒА ӨТІНІШ';

  @override
  String get subscriptionRequirementMsg =>
      'Табыс алу және жазылымдарды ашу үшін сізге жауап беру керек:';

  @override
  String get subscriptionRequirement1 => 'Кем дегенде 1 кітап шығарыңыз';

  @override
  String get subscriptionRequirement2 => '10 000 жалпы оқылым';

  @override
  String get verificationRequirement3 => '1000 жазылушы';

  @override
  String get verificationRequirementMsg =>
      'Расталған белгі (Көк белгі) үшін сіз мыналарды орындауыңыз керек:';

  @override
  String get verificationApply => 'Есептік жазбаны растау қолданбасы';

  @override
  String get verificationPending => 'Тексеру өтініші күтілуде';

  @override
  String get verificationActive => 'Расталған тіркелгі';

  @override
  String get sendApplication => 'ӨТІНІМДІ ЖІБЕРУ';

  @override
  String get cleanupFeatured => 'ЖАРАМЫЗ ЖАЗБАЛАРДЫ ТАЗАЛАУ';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Тазаланған $count жарамсыз жазбалар.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return '$name жазылыңыз!';
  }

  @override
  String get subscribeBenefit =>
      'Эксклюзивті мазмұнға қол жеткізіңіз және авторыңызға қолдау көрсетіңіз.';

  @override
  String get startSubscription => 'ЖАЗЫЛУДЫ БАСТАУ';

  @override
  String get searchPlaceholder => 'Кітапты немесе авторды іздеу...';

  @override
  String get noResultsFound => 'Нәтиже табылмады';

  @override
  String get offlineSyncError => 'Деректер офлайн синхрондалмады.';

  @override
  String get minWithdrawLimit => 'Ең аз алу шегі';

  @override
  String get minWithdrawLimitShort => 'Мин. Алып тастау';

  @override
  String get insufficientLimit => 'Лимит жеткіліксіз';

  @override
  String get giftAndSales => 'Сыйлықтар және тарауларды сату';

  @override
  String get subscriptionEarnings => 'Жазылымнан түскен табыс';

  @override
  String get grossEarnings => 'Жалпы табыс:';

  @override
  String get deductionRate => 'Шегерім мөлшерлемесі:';

  @override
  String get netEarnings => 'Таза пайда:';

  @override
  String get subscriptionIncome => 'Жазылым кірісі';

  @override
  String get chapterSaleIncome => 'Бөлім сатудан түскен кіріс';

  @override
  String get unknownReader => 'Белгісіз оқырман';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / Әмиян идентификаторы';

  @override
  String get sponsoredAd => 'Демеушілік жарнама';

  @override
  String get adDescription => 'Premium алу арқылы жарнамаларды жойыңыз!';

  @override
  String get lookNow => 'Қазір тексеріңіз';

  @override
  String crossedPathMsg(String roadName) {
    return 'Сіз жолдарыңызды $roadName кезінде қиып өттіңіз';
  }

  @override
  String get reportUser => 'Пайдаланушыға есеп беру';

  @override
  String get reportReasonDesc => 'Себебін көрсетіңіз:';

  @override
  String get reason => 'Себебі...';

  @override
  String get userUnblocked => 'Пайдаланушы блоктан шығарылды.';

  @override
  String get youBlockedThisUser =>
      'Сіз бұл пайдаланушыны блоктадыңыз. Хабарлама жіберу мүмкін емес.';

  @override
  String get editMessage => 'Өңдеу';

  @override
  String get deleteMessage => 'Хабарды жою';

  @override
  String get replyMessage => 'Жауап беру';

  @override
  String get messageDeleted => 'Бұл хабар жойылды';

  @override
  String get messageEdited => '(өңделген)';

  @override
  String get you => 'Сіз';

  @override
  String get privacyPolicyTitle => 'Құпиялық саясаты';

  @override
  String get termsOfUseTitle => 'Пайдалану шарттары';

  @override
  String get privacyPolicyContent =>
      'ҚҰПИЯЛЫҚ САЯСАТЫ ЖӘНЕ ДЕРЕКТЕРДІ ҚОРҒАУ\nСоңғы жаңартылған күні: 27 желтоқсан 2025 ж\n\n1. КІРІСПЕ\nCodex («Қолданба», «Біз») пайдаланушыларымыздың («Пайдаланушы», «Сіз») құпиялылығын қорғауды міндеттейді. Бұл Құпиялылық саясаты мобильді қолданбаны пайдаланған кезде жеке деректеріңіздің қалай жиналатыны, өңделетіні, сақталатыны және ортақтасатыны егжей-тегжейлі түсіндіреді.\n\n2. ДЕРЕКТЕР ЖИНАУ\nҚызметтерімізді ұсыну және жақсарту үшін біз келесі деректер түрлерін жинаймыз:\n\nA. Сіз беретін ақпарат:\n• Тіркелгі туралы ақпарат: электрондық пошта мекенжайы, пайдаланушы аты, құпия сөз (шифрланған) және тіркеу кезінде берілген профиль фотосы.\n• Пайдаланушы мазмұны (UGC): Жазылған әңгімелер, кітаптар, тарау мазмұны, пікірлер, кірістірілген түсініктемелер және жасалған оқу тізімдері.\n• Байланыс: қолдау көрсету тобымен хат алмасу.\n\nB. Автоматты түрде жиналатын ақпарат:\n• Құрылғы туралы ақпарат: құрылғы үлгісі, операциялық жүйе нұсқасы, бірегей құрылғы идентификаторлары (құрылғы идентификаторы), IP мекенжайы.\n• Пайдалану деректері: оқу ұзақтығы, қаралған беттер, басулар, өзара әрекеттесулер және қолданбадағы шарлау тарихы.\n• Орын деректері: жалпы орналасу деректері (ел/қала деңгейі) талдау үшін пайдаланылуы мүмкін (дәл GPS бақылауы жоқ).\n\n3. ДЕРЕКТЕРДІ ПАЙДАЛАНУ МАҚСАТЫ\nБіз жиналған деректерді келесі мақсаттарда пайдаланамыз:\n• Қызмет көрсету: негізгі мүмкіндіктерді қамтамасыз ету (оқу/жазу).\n• Жекелендіру: қызығушылықтарыңызға сай кітаптарды ұсыну және сәйкес жарнамаларды көрсету.\n• Қауіпсіздік: алаяқтықты болдырмау, спам мазмұнын блоктау және есептік жазбаға кіруді қауіпсіз ету.\n• Аналитика: қолданба өнімділігін өлшеу және қателерді түзету үшін.\n• Заңды міндеттер: заңды сұрауларға жауап беру.\n\n4. ҮШІНШІ ТАРАП ҚЫЗМЕТТЕРІ ЖӘНЕ БӨЛІСУ\nҚолданбаның жұмыс істеуі үшін деректеріңіз келесі сенімді үшінші тарап қызмет провайдерлерімен ортақ пайдаланылуы мүмкін:\n\n• Google Firebase:\n  - Аутентификация: Қауіпсіз сәйкестендіру аутентификациясы үшін.\n  - Firestore & Storage: деректер мен кескіндерді бұлтта сақтауға арналған.\n  - Аналитика: пайдалану статистикасын анонимді түрде талдау үшін.\n  - Crashlytics: қолданбаның бұзылу есептерін тексеру үшін.\n\n• Google AdMob:\n  - Қолданбада жекелендірілген жарнамаларды көрсету үшін құрылғы идентификаторларын (Жарнама идентификаторы) пайдаланады.\n\n5. ДЕРЕКТЕР ҚАУІПСІЗДІГІ\nДеректеріңіз салалық стандартты қауіпсіздік протоколдарымен (SSL/TLS шифрлау) қорғалған және қауіпсіз Firebase серверлерінде сақталады. Дегенмен, интернет арқылы ешбір жіберуге 100% қауіпсіз кепілдік берілмейді.\n\n6. БАЛАЛАРДЫҢ ЖЕКЕ ҚҰЗЫЛЫҒЫ\nБіздің қолданба 13 жасқа толмаған балаларға арналмаған. Егер біз 13 жасқа толмаған баладан жеке деректерді әдейі жинағанымызды анықтасақ, оны дереу жоямыз.\n\n7. ДЕРЕКТЕРДІ ЖОЮ (ТЕГІН ЖОЮ)\nПайдаланушылар кез келген уақытта Параметрлердегі «Тіркелгіні жою» опциясын пайдаланып, өздерінің тіркелгісін және барлық жеке деректерін біржола жоя алады. Жою процесі қайтымсыз және барлық мазмұн (әңгімелер, пікірлер) дерекқордан жойылады немесе анонимді болады.\n\n8. БІЗ ХАБАРЛАСЫҢЫЗ\nОсы саясатқа қатысты сұрақтарыңыз болса, бізге хабарласыңыз:\nЭлектрондық пошта: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'ПАЙДАЛАНУ ШАРТТАРЫ (EULA)\nСоңғы жаңартылған күні: 27 желтоқсан 2025 ж\n\n1. ТАРАПТАР ЖӘНЕ ҚАБЫЛДАУ\nБұл Пайдалану шарттары Codex қолданбасын («Пайдаланушы») және Codex («Компания») жүктеп алатын және пайдаланатын кез келген адам арасындағы міндетті шарт болып табылады. Қолданбаны пайдалану арқылы сіз осы шарттармен келісесіз.\n\n2. ЕСЕПТІК ҚАУІПСІЗДІК\n• Пайдаланушылар өздерінің есептік жазбаларының қауіпсіздігіне жеке жауап береді.\n• Құпия сөзді бөлісуге қатаң тыйым салынады.\n• Басқалардың атынан есептік жазбалар жасауға немесе еліктеу шоттарын жасауға рұқсат етілмейді.\n\n3. МАЗМҰН САЯСАТЫ ЖӘНЕ ПАЙДАЛАНУШЫНЫҢ ТҮЗІЛІГІ (UGC)\nCodex пайдаланушыларға мазмұн жасауға мүмкіндік береді. Төмендегі әрекеттерге ҚАТАҢ ТЫЙЫМ САЛЫНАДЫ және есептік жазбаны біржола тоқтатуға (тыйым салу) әкеледі:\n\nA. Тыйым салынған мазмұн:\n• Өшпенділік сөздері: нәсіліне, дініне, жынысына, жыныстық бағдарына немесе этникалық шығу тегіне байланысты кемсіту және қорлау.\n• Зорлық-зомбылық және қорлау: қорқытулар, қудалаулар, өзін-өзі өлтіруге шақыру немесе шектен тыс зорлық-зомбылық бар мәтіндер.\n• Порнография: ашық сексуалдық материалдар және балаларды қорлауды қамтитын кез келген мазмұн.\n• Заңсыз әрекеттер: есірткі саудасы, қару сату немесе қылмысқа шақыру.\n\nB. Спам және манипуляция:\n• Қайталанатын пікірлер, жалған оқылған сандар немесе жүйені басқару.\n\n4. ЗИЯТКЕРЛІК МЕНШІК ЖӘНЕ АВТОРЛЫҚ ҚҰҚЫҚ\n• Авторлық құқықтар: Codex-те жазылған әңгімелер мен кітаптардың авторлық құқығы 100% СІЗГЕ ТИІС. Codex сіздің жұмысыңызға иелік етпейтінін мәлімдейді.\n• Лицензия беру: қолданбаға мазмұнды жүктеп салу арқылы сіз Codex компаниясына осы мазмұнды қолданба ішінде көрсету, жариялау, жылжыту және сақтау үшін дүниежүзілік, роялтисіз лицензия бересіз.\n• Авторлық құқықты бұзу: Басқа адамның жұмысын рұқсатсыз көшіруге (плагиат) тыйым салынады. Құқық бұзушы мазмұн жойылады және қайталанатын құқық бұзушылардың аккаунттары жабылады.\n\n5. ЖАЗЫЛУ ЖӘНЕ ВИРТУАЛДЫ ӨНІМДЕР (ТИЫН)\n• Монеталар жүйесі: қолданбада сатып алынған «тиындар» нақты валюта емес, виртуалды өнім болып табылады.\n• Қайтару саясаты: Сандық тауарлардың сипатына байланысты монеталарды сатып алу қайтарылмайды.\n• Табыс үлгісі: Авторлар Codex белгілеген ережелер мен шектерде жазылым жүйесі арқылы алынған төлемдерді сұрай алады.\n\n6. БАС ТАРТУ\nӨтінім «ҚОЛДАҒЫСЫНДА» берілген. Codex үзіліссіз немесе қатесіз жұмыс істеуге немесе деректерді барлық жоғалтулардан қорғауға кепілдік бермейді. Codex пайдаланушы бөліскен мазмұнға жауапты емес.\n\n7. ӨЗГЕРІСТЕР\nCodex осы шарттарды кез келген уақытта жаңарту құқығын өзіне қалдырады. Негізгі өзгерістер қолданба ішінде хабарланады.';

  @override
  String get genreTraveler => 'Жанр саяхатшысы';

  @override
  String get marathonRunner => 'Марафон жүгіруші';

  @override
  String get speedReader => 'Жылдам оқу құралы';

  @override
  String get libraryWorm => 'Кітапхана құрты';

  @override
  String get loyalReader => 'Адал оқырман';

  @override
  String get consistencyKing => 'Консистенция патшасы';

  @override
  String get bestSeller => 'Ең жақсы сатушы';

  @override
  String get lordOfWords => 'Сөздердің Иесі';

  @override
  String get firstStep => 'Бірінші қадам';

  @override
  String get sharer => 'Бөлісуші';

  @override
  String get patron => 'Меценат';

  @override
  String get founder => 'Құрылтайшы мүшесі';

  @override
  String get level => 'Деңгей';

  @override
  String get locked => 'ҚҰЛПталған';

  @override
  String get writersOfTheDay => 'Күннің жазушылары';

  @override
  String get noCommentsYet => 'Пікірлер әлі жоқ.';

  @override
  String get storyWorld => 'Әңгіме әлемі';

  @override
  String get exploreStoryWorld => 'Әңгіме әлемін зерттеңіз';

  @override
  String get worldAndGlossary => 'Әлем және Глоссарий';

  @override
  String get timeline => 'Хронология';

  @override
  String get addCharacter => 'Таңба қосу';

  @override
  String get editCharacter => 'Таңбаны өңдеу';

  @override
  String get charNameLabel => 'Аты';

  @override
  String get charRoleLabel => 'Рөл (Мыс: Бас кейіпкер)';

  @override
  String get charDescLabel => 'Қасиеттер/Тұлға';

  @override
  String get noCharactersYet => 'Әлі ешқандай таңба қосылмаған.';

  @override
  String get unnamed => 'Аты жоқ';

  @override
  String get newEntry => 'Жаңа жазба';

  @override
  String get termNameLabel => 'Термин атауы';

  @override
  String get descriptionLabel => 'Сипаттама';

  @override
  String get typeLocation => 'Орналасқан жері';

  @override
  String get typeTerm => 'Мерзімі';

  @override
  String get typeLocationLabel => 'Орналасқан жері';

  @override
  String get typeTermLabel => 'Мерзімі';

  @override
  String get typeItem => 'Элемент';

  @override
  String get typeMagic => 'Сиқыр';

  @override
  String get noDescription => 'Сипаттама жоқ.';

  @override
  String get addEvent => 'Оқиға қосу';

  @override
  String get eventHint => 'Оқиға туралы кеңес';

  @override
  String get addToPlaylist => 'Тізімге қосу';

  @override
  String get createPlaylist => 'Жаңа тізім жасау';

  @override
  String get playlistNameHint =>
      'Тізім атауы (Мысалы: Үздік қорқынышты оқиғалар)';

  @override
  String get noPlaylists => 'Сізде тізімдер жоқ.';

  @override
  String get noPublicPlaylists => 'Бұл пайдаланушы үшін жалпы тізімдер жоқ.';

  @override
  String get addedToPlaylist => 'Тізімге қосылды';

  @override
  String get removedFromPlaylist => 'Тізімнен жойылды';

  @override
  String get deletePlaylistQuestion => 'Бұл тізімді шынымен жойғыңыз келе ме?';

  @override
  String get discussionTitle => 'Талқылаулар';

  @override
  String get discussionPlaceholder => 'Ойларыңызбен бөлісіңіз...';

  @override
  String get globalFeed => 'Ғаламдық';

  @override
  String get followingFeed => 'Бақылау';

  @override
  String get repost => 'Репост жасау';

  @override
  String get reply => 'Жауап беру';

  @override
  String get loadMore => 'Қосымша жүктеу';

  @override
  String characterLimit(int count) {
    return 'Қалған: $count';
  }

  @override
  String get reposted => 'Қайта жарияланды';

  @override
  String get discussionDetailTitle => 'Талқылау мәліметтері';

  @override
  String get discussionDeleted => 'Бұл талқылау жойылды.';

  @override
  String get commentsTitle => 'Пікірлер';

  @override
  String get noComments => 'Пікірлер әлі жоқ.';

  @override
  String get writeComment => 'Пікір жазу...';

  @override
  String replyingTo(String userName) {
    return '$userName жауап беру';
  }

  @override
  String get hintReply => 'Жауап жазу...';

  @override
  String get hintComment => 'Пікір жазу...';

  @override
  String get selectStory => 'Story таңдаңыз';

  @override
  String get searchBook => 'Кітап іздеу...';

  @override
  String get noResults => 'Нәтиже жоқ.';

  @override
  String get anonymous => 'Анонимді';

  @override
  String get emptyFollowing => 'Келесі арна бос.';

  @override
  String get quoteShared => 'Дәйексөз бөлісілді!';

  @override
  String get quote => 'Дәйексөз';

  @override
  String get quoteSubtitle => 'Пікірмен бөлісіңіз';

  @override
  String get reportReason => 'Себебін хабарлау...';

  @override
  String get writeSomething => 'Бірдеңе жаз...';

  @override
  String get authorLabel => 'Автор';

  @override
  String get readButton => 'ОҚУ';

  @override
  String shareText(String content) {
    return '$content \n\nCodex қолданбасында ортақ.';
  }

  @override
  String get timeJustNow => 'Дәл қазір';

  @override
  String timeMinutes(int count) {
    return '$count минут бұрын';
  }

  @override
  String timeHours(int count) {
    return '$count сағат бұрын';
  }

  @override
  String timeDays(int count) {
    return '$count күн бұрын';
  }

  @override
  String get popularSearches => 'Танымал іздеулер';

  @override
  String get discussionsTab => 'Талқылаулар';

  @override
  String get booksTab => 'Кітаптар';

  @override
  String get noDiscussionFound => 'Сәйкес талқылау табылмады.';

  @override
  String get incomeSection => 'Кіріс';

  @override
  String get blockUser => 'Блокталған пайдаланушылар';

  @override
  String get noBlockedUsers => 'Блокталған пайдаланушылар жоқ.';

  @override
  String get unblockSuccess => 'Пайдаланушы блоктан шығарылды.';

  @override
  String get userBlocked => 'Пайдаланушы бұғатталған';

  @override
  String get reportSent => 'Есеп жіберілді.';

  @override
  String get userBlockedDescription =>
      'Сіз бұл профильді көре алмайсыз, себебі сіз бұл пайдаланушыны блоктадыңыз.';

  @override
  String get unblockUserCapital => 'БӨЛГЕНІ АЛУ';

  @override
  String get addToList => 'Тізімге қосу';

  @override
  String get createNewList => 'Жаңа тізім жасау';

  @override
  String get listNameHint => 'Тізім атауы (Мысалы: қайғылы оқиғалар)';

  @override
  String get noListsYet => 'Сізде әлі тізімдер жоқ.';

  @override
  String get untitledList => 'Атаусыз тізім';

  @override
  String get seeAll => 'Барлығын көру';

  @override
  String get noTrendingTags => 'Әзірге тренд тегтері жоқ';

  @override
  String get quickSearch => 'Жылдам іздеу';

  @override
  String get trendingTitle => 'Сізге арналған тренд';

  @override
  String get confirmPassword => 'Жаңа құпия сөзді растау';

  @override
  String get passwordsDoNotMatch => 'Құпия сөздер сәйкес келмейді.';

  @override
  String get usernameAlreadyExists =>
      'Пайдаланушы аты әлдеқашан алынған, басқасын қолданып көріңіз.';

  @override
  String get googleAccountRestored =>
      'Ескі есептік жазба сәтті қалпына келтірілді.';

  @override
  String get ageRequiredForGoogle => 'Жалғастыру үшін туған күнді таңдаңыз.';

  @override
  String get emailAlreadyInUse => 'Электрондық пошта бұрыннан қолданыста.';

  @override
  String get weakPassword => 'Құпия сөз тым әлсіз.';

  @override
  String get passwordWrong => 'Қате құпия сөз';

  @override
  String get logoutConfirmation => 'Шығуды қалайсыз ба?';

  @override
  String get pioneerBadge => 'Пионер';

  @override
  String get pioneerBadgeDesc => 'Кодекстің алғашқы мүшесі';

  @override
  String registrationRank(int rank) {
    return 'Тіркеу дәрежесі: $rank';
  }

  @override
  String get verifiedBadge => 'Тексерілді';

  @override
  String get verifiedBadgeDesc => 'Расталған жазушы';

  @override
  String get wordHunterDesc => '10 000 сөз табылды';

  @override
  String get chapterBeastDesc => '50 тарауды оқыңыз';

  @override
  String get genreTravelerDesc => '5 түрлі жанрда оқыңыз';

  @override
  String get marathonRunnerDesc => 'Үш сағат үзіліссіз оқыңыз';

  @override
  String get speedReaderDesc => 'Бір күнде бір кітапты бітірдім';

  @override
  String get libraryWormDesc => 'Кітапханаға 20 кітап қосылды';

  @override
  String get loyalReaderDesc => 'Жүйеге 7 күн қатарынан кірді';

  @override
  String get consistencyKingDesc => 'Бір ай бойы күнде жазды';

  @override
  String get bestSellerDesc => '1000 оқырманға жетті';

  @override
  String get lordOfWordsDesc => '100 000-нан астам сөз жазды';

  @override
  String get firstStepDesc => 'Алғашқы әңгімесі жарияланды';

  @override
  String get sharerDesc => 'Достарымен 10 оқиғамен бөлісті';

  @override
  String get patronDesc => 'Авторға тиындармен қолдау көрсетті';

  @override
  String get founderDesc => 'Алғашқы 100 мүшенің бірі';

  @override
  String get like => 'Ұнайды';

  @override
  String get nope => 'Жоқ';

  @override
  String get superLike => 'Супер лайк';

  @override
  String get swipeLimitReached => 'Күнделікті сырғыту шегіне жетті!';

  @override
  String get hour => 'сағат';

  @override
  String get minute => 'мин';

  @override
  String get second => 'сек';

  @override
  String get charImageLabel => 'Кейіпкер бейнесі';

  @override
  String get editEntry => 'Жазбаны өңдеу';

  @override
  String get type => 'Түр';

  @override
  String get noEntriesYet => 'Әзірге жазбалар жоқ.';

  @override
  String get editEvent => 'Оқиғаны өңдеу';

  @override
  String get noEventsYet => 'Әзірге іс-шаралар жоқ.';

  @override
  String get search => 'Іздеу';

  @override
  String get matureContentInfo =>
      'Бұл оқиғада ересектерге арналған мазмұн (зорлық-зомбылық, жаргон немесе сексуалдық) бар ма?';

  @override
  String get freeChaptersCount => 'Тегін тараулар саны';

  @override
  String get storyTitleHint => 'Әңгімеңізге тақырып қойыңыз...';

  @override
  String get freeChaptersCountLabel => 'Тегін тараулар саны';

  @override
  String get storySummaryHint => 'Оқырмандарға қысқаша түйіндеме жазыңыз.';

  @override
  String get trending => 'Тренд';

  @override
  String get newLabel => 'ЖАҢА';

  @override
  String get mostPopularWork => 'Ең танымал жұмыс';

  @override
  String get joinedAt => 'Қосылды';

  @override
  String get socialMedia => 'Әлеуметтік медиа';

  @override
  String get months => 'айлар';

  @override
  String get paymentMethodInfo => 'Төлем әдісі туралы ақпарат';

  @override
  String get paymentMethodHint => 'Төлем әдісін таңдаңыз немесе қосыңыз';

  @override
  String get systemDeduction => 'Жүйелік шегерім';

  @override
  String get popularFeed => 'Танымал арна';

  @override
  String get discussionSearchHint => 'Кітапты, тақырыпты немесе тегті іздеу...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count жауапты көру',
      one: '1 жауапты көру',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Әңгімелер',
      one: '1 Әңгіме',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return '\'$name\' тізімін тексеріңіз! Құрамында $name оқиғалары бар.';
  }

  @override
  String get sharePost => 'Бөлісу';

  @override
  String get noDiscussions => 'Мұнда тыныш. Тыныштықты бұз!';

  @override
  String get social => 'Әлеуметтік';

  @override
  String get system => 'Жүйе';

  @override
  String get notificationsTitle => 'Хабарландырулар';

  @override
  String get unblockUser => 'Блоктан шығару';

  @override
  String get charactersLabel => 'Кейіпкерлер';

  @override
  String get today => 'Бүгін';

  @override
  String get startDiscussion => 'Талқылауды бастау';

  @override
  String get reportPost => 'Есеп беру';

  @override
  String get legalSection => 'Заңды';

  @override
  String get noTrending => 'Әзірге тренд жоқ';

  @override
  String get amount => 'Сома';

  @override
  String get invalidFeaturedCleared => 'Жарамсыз таңдаулы жазбалар тазартылды.';

  @override
  String get blockConfirmation =>
      'Бұл пайдаланушыны шынымен блоктағыңыз келе ме?';

  @override
  String get recommendationsForYou => 'Сізге арналған ұсыныстар';

  @override
  String get noRecommendations => 'Әзірге ұсыныстар жоқ.';

  @override
  String get noStoriesFound => 'Ешбір әңгімелер табылмады.';

  @override
  String get users => 'Пайдаланушылар';

  @override
  String get searchForUsers => 'Пайдаланушыларды іздеу үшін теріңіз...';

  @override
  String get noUsersFound => 'Ешбір пайдаланушы табылмады.';

  @override
  String get requests => 'Сұраулар';

  @override
  String get matches => 'Сәйкестіктер';

  @override
  String get noMatchesYet => 'Әзірге сәйкестік жоқ.';

  @override
  String get selected => 'Таңдалған';

  @override
  String get mostLikedChapter => 'Ең ұнаған тарау';

  @override
  String get cantMessage => 'Хабарлама жіберу мүмкін емес';

  @override
  String get copy => 'Көшіру';

  @override
  String get addSection => 'Бөлім қосу';

  @override
  String get popularTags => 'Танымал тегтер';

  @override
  String get writerStats => 'Жазушы статистикасы';

  @override
  String get mustLogin => 'Жүйеге кіруіңіз керек';

  @override
  String get readyToExploreWorld => 'Жаңа әлемдерді зерттеуге дайынсыз ба?';

  @override
  String get viewWorld => 'Дүниені көру';

  @override
  String get resume => 'Резюме';

  @override
  String get finish => 'Аяқтау';

  @override
  String get tags => 'Тегтер';

  @override
  String get adultContentWarning =>
      'Ересектерге арналған мазмұн туралы ескерту (18+)';

  @override
  String get freeChapters => 'Тегін тараулар';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Пайдаланушы';

  @override
  String get photoSent => '📸 Фото жіберілді';

  @override
  String get photoMessage2 => '📸 Фото';

  @override
  String get contentLoadError => 'Мазмұнды жүктеу қатесі.';

  @override
  String get paymentError => 'Төлем қатесі';

  @override
  String get errorGeneric => 'Қате';

  @override
  String get storyLanguage => 'Әңгіме тілі';

  @override
  String get contentLanguagePref => 'Мазмұн тілінің артықшылығы';

  @override
  String get contentLangDesc =>
      '\"Зерттеу\" бетінде қай тілдегі мазмұнды көргіңіз келеді?';

  @override
  String get contentSection => 'МАЗМҰН';

  @override
  String get chinese => 'қытай';

  @override
  String get hindi => 'хинди';

  @override
  String get portuguese => 'португал';

  @override
  String get japanese => 'жапон';

  @override
  String get arabic => 'араб';

  @override
  String get korean => 'корей';

  @override
  String get sendFeedback => 'Кері байланыс жіберу';

  @override
  String get feedbackPlaceholder => 'Қате, ұсыныс немесе шағым жазу...';

  @override
  String get feedbackSent => 'Хабар жіберілді!';

  @override
  String get noFeedback => 'Әлі хабарлар жоқ.';

  @override
  String get writeReply => 'Жауабыңызды жазыңыз...';

  @override
  String get replySent => 'Жауап жіберілді!';

  @override
  String get systemAndFeedback => 'Жүйе';

  @override
  String get signature => 'Қол қою';

  @override
  String get codexTeam => 'CODEX командасы';

  @override
  String get feedbackTitle => 'Кері байланыс';

  @override
  String get feedbackSubtitle => 'Сізден естігіміз келеді!';

  @override
  String get feedbackHint => 'Пікіріңізді осында жазыңыз...';

  @override
  String get feedbackError =>
      'Пікір жіберу мүмкін болмады. Тағы жасауды сәл кейінірек көріңізді өтінеміз.';

  @override
  String get feedbackTypeLabel => 'Кері байланыс түрі';

  @override
  String get bugReport => 'Қате туралы есеп';

  @override
  String get featureRequest => 'Мүмкіндік сұрауы';

  @override
  String get generalFeedback => 'Жалпы кері байланыс';

  @override
  String get selectFeedbackType => 'Кері байланыс түрін таңдаңыз';

  @override
  String get feedbackTypeRequired => 'Кері байланыс түрі қажет.';

  @override
  String get yourMessage => 'Сіздің хабарламаңыз';

  @override
  String get adminReply => 'Әкімші жауабы';

  @override
  String get waitingForReply => 'Жауап күтілуде...';

  @override
  String get updateAvailableTitle => 'Жаңа жаңарту қолжетімді!';

  @override
  String get updateAvailableDesc =>
      'Жақсырақ тәжірибе мен жаңа мүмкіндіктер үшін жаңартуды жүктеп алыңыз.';

  @override
  String get updateRequiredDesc =>
      'Қолданбаны пайдалануды жалғастыру үшін осы жаңартуды орнату керек.';

  @override
  String get updateNowButton => 'Қазір жаңарту';

  @override
  String get updateLaterButton => 'Кейінірек';

  @override
  String get updateRequiredWarning => 'Бұл жаңарту қажет';

  @override
  String get tutorialHomeWalletTitle => 'Әмиян және дүкен';

  @override
  String get tutorialHomeWalletDesc =>
      'Codex Coin балансын қараңыз және дүкеннен жаңа монеталарды сатып алыңыз.';

  @override
  String get tutorialHomeNotificationsTitle => 'Хабарландырулар';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Әңгімелеріңіз бен жаңа жазылушыларыңыз туралы жедел хабарландырулар алыңыз.';

  @override
  String get tutorialHomeChatTitle => 'Хабарламалар';

  @override
  String get tutorialHomeChatDesc =>
      'Басқа жазушылармен және оқырмандармен хабарлама.';

  @override
  String get tutorialHomeForumTitle => 'Форум және талқылау';

  @override
  String get tutorialHomeForumDesc =>
      'Мұнда қауымдастықпен араласу және тақырыптарды талқылау үшін пайдаланыңыз.';

  @override
  String get tutorialHomeWriteTitle => 'Әңгіме жазу';

  @override
  String get tutorialHomeWriteDesc =>
      'Өз тарихыңызды жасау және оны әлемге жариялау үшін осы түймені басыңыз.';

  @override
  String get tutorialHomeProfileTitle => 'Менің профилім';

  @override
  String get tutorialHomeProfileDesc =>
      'Сюжеттер мен профиль параметрлерін басқару үшін осы жерге өтіңіз.';

  @override
  String get tutorialHomeMatchTitle => 'Жазушы сәйкестігі';

  @override
  String get tutorialHomeMatchDesc =>
      'Жаңа жазушыларды табу және олармен сәйкестендіру үшін осы түймені пайдаланыңыз! Тырысып көрейік.';

  @override
  String get tutorialChatNewMsgTitle => 'Жаңа хабарлама';

  @override
  String get tutorialChatNewMsgDesc => 'Осы жерден жаңа чатты бастаңыз.';

  @override
  String get tutorialChatSearchTitle => 'Іздеу';

  @override
  String get tutorialChatSearchDesc => 'Бар чаттарыңыздан іздеңіз.';

  @override
  String get tutorialProfileEditTitle => 'Профильді өңдеу';

  @override
  String get tutorialProfileEditDesc =>
      'Мұнда био, пайдаланушы аты және профиль фотосуреттерін жаңартыңыз.';

  @override
  String get tutorialProfileSettingsTitle => 'Параметрлер';

  @override
  String get tutorialProfileSettingsDesc =>
      'Қолданба параметрлерін, құпиялылық параметрлерін және тақырыпты осы жерден басқарыңыз.';

  @override
  String get tutorialSearchTitle => 'Кешенді іздеу';

  @override
  String get tutorialSearchDesc =>
      'Әңгіменің аты, авторы немесе кілт сөздері бойынша іздеңіз.';

  @override
  String get tutorialSearchCategoriesTitle => 'Санаттар';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Сізді қызықтыратын жанрларды таңдау арқылы әңгімелерді сүзіңіз.';

  @override
  String get tutorialDiscussionTitle => 'Талқылау тақырыптары';

  @override
  String get tutorialDiscussionDesc =>
      'Қауымдастықпен араласуға болатын ағымдағы талқылауларды қараңыз.';

  @override
  String get tutorialDiscussionAddTitle => 'Жаңа тақырыпты ашу';

  @override
  String get tutorialDiscussionAddDesc =>
      'Өзіңіздің талқылау тақырыбыңызды бастау үшін осы түймені пайдаланыңыз.';

  @override
  String get tutorialCoinPackagesTitle => 'Codex монета пакеттері';

  @override
  String get tutorialCoinPackagesDesc =>
      'Түпнұсқа оқиғаларға қол жеткізу және жазушыларды қолдау үшін монеталарды алыңыз.';

  @override
  String get tutorialCoinFreeTitle => 'Тегін монета';

  @override
  String get tutorialCoinFreeDesc =>
      'Жарнамалар немесе күнделікті бонустар көру арқылы тегін тиын табыңыз.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Дәреже сүзгілері';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Апталық, айлық немесе барлық уақыттағы үздіктерді қараңыз.';

  @override
  String get tutorialLeaderboardListTitle => 'Подиум';

  @override
  String get tutorialLeaderboardListDesc =>
      'Қолданбаның ең танымал жазушылары мен әңгімелерін табыңыз.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Әңгіме мұқабасы';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Оқырмандарды таң қалдыру үшін керемет мұқаба фотосуретін жүктеңіз.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Әңгіме мәліметтері';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Тақырып, түйіндеме және жанрларды орнату арқылы тарихыңызды анықтаңыз.';

  @override
  String get tutorialWriteStatsTitle => 'Жазушы статистикасы';

  @override
  String get tutorialWriteStatsDesc =>
      'Оқиғаларыңыздың жалпы оқылуын, ұнатуларын және жазылушыларын осы жерден бақылаңыз.';

  @override
  String get tutorialWriteCreateTitle => 'Жаңа әңгіме құру';

  @override
  String get tutorialWriteCreateDesc =>
      'Қиялыңызды ашыңыз! Жаңа әңгіме жазуды бастау үшін осы түймені пайдаланыңыз.';

  @override
  String get tutorialReadingSettingsTitle => 'Көрініс параметрлері';

  @override
  String get tutorialReadingSettingsDesc =>
      'Қаріп өлшемін, түрін және фон түсін қалауыңызша реттеңіз.';

  @override
  String get tutorialReadingTtsTitle => 'Дауыспен оқу';

  @override
  String get tutorialReadingTtsDesc =>
      'Әңгімені тыңдағыңыз келе ме? Осы түймемен дауысты оқуды бастаңыз.';

  @override
  String get tutorialReadingLikeTitle => 'Лайк басып, Пікір қалдыр';

  @override
  String get tutorialReadingLikeDesc =>
      'Авторды қолдау үшін оқиғаға лайк басып, түсініктемелерде ой бөлісіңіз.';

  @override
  String get tutorialMatchCardTitle => 'Жазушы карталары';

  @override
  String get tutorialMatchCardDesc =>
      'Жазушы профильдері мен танымал оқиғаларды осы жерден қараңыз.';

  @override
  String get tutorialMatchLikeTitle => 'Ұнайды';

  @override
  String get tutorialMatchLikeDesc =>
      'Жазушыны ұнату үшін оңға сырғытыңыз немесе осы түймені басыңыз.';

  @override
  String get tutorialMatchDislikeTitle => 'Өту';

  @override
  String get tutorialMatchDislikeDesc =>
      'Солға сырғытыңыз немесе қызық болмаса, осы түймені басыңыз.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Супер лайк';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Қатты ұнады ма? Назар аударғанды ​​ұнатыңыз!';

  @override
  String get tutorialSkip => 'ӨТКІЗУ';

  @override
  String get tutorialContinueReadingTitle => 'Оқуды жалғастыру';

  @override
  String get tutorialContinueReadingDesc =>
      'Әңгімелеріңізді қалдырған жеріңізден жалғастырыңыз.';

  @override
  String get tutorialStoryCardsTitle => 'Сюжеттік карталар';

  @override
  String get tutorialStoryCardsDesc =>
      'Оқуды бастау немесе мәліметтерді көру үшін түртіңіз.';

  @override
  String get tutorialLibraryTitle => 'Сіздің кітапханаңыз';

  @override
  String get tutorialLibraryDesc =>
      'Сақталған әңгімелеріңізге, жүктеп алынғандарыңызға және оқу тізімдеріне осы жерден қол жеткізіңіз.';

  @override
  String get tutorialMenuSettingsTitle => 'Мәзір және Параметрлер';

  @override
  String get tutorialMenuSettingsDesc =>
      'Осы мәзірден параметрлерді, тақырып опцияларын, көшбасшылар тақтасын және т.б. табыңыз.';

  @override
  String get tutorialWelcomeTitle => 'Codex-ке қош келдіңіз!';

  @override
  String get tutorialWelcomeDesc =>
      'Сізге қолданбаны таныстырайық. Жалғастыру немесе турды өткізіп жіберу үшін кез келген жерді түртіңіз.';

  @override
  String get totalLabel => 'жалпы';

  @override
  String get reactionsLabel => 'Реакциялар';

  @override
  String get voiceNotesLabel => 'Дауыстық жазбалар';

  @override
  String get recordLabel => 'Жазба';

  @override
  String get noVoiceNotes => 'Әзірге дауыстық жазбалар жоқ';

  @override
  String get firstVoiceNotePrompt => 'Бірінші дауыстық жазбаны қалдырыңыз!';

  @override
  String get microphonePermissionRequired => 'Микрофон рұқсаты қажет';

  @override
  String get saveVoiceNote => 'Дауыстық жазбаны сақтау';

  @override
  String paragraphRecordingLabel(int index) {
    return '$index параграфы үшін дауысты жазу';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Макс $time';
  }

  @override
  String get startRecordingPrompt => 'Жазуды бастау үшін түймені түртіңіз';

  @override
  String get voiceNoteUploadError =>
      'Дауыстық жазбаны жүктеп салу сәтсіз аяқталды';

  @override
  String get report => 'Есеп беру';

  @override
  String get podcastStudio => 'Подкаст студиясы';

  @override
  String get soundEffects => 'Дыбыс әсерлері';

  @override
  String get startNarrationPrompt =>
      'Тарауды баяндау үшін жазу түймесін түртіңіз';

  @override
  String get narrationUploading => 'Баяндама жүктеп салынуда...';

  @override
  String get narrationUploadSuccess => 'Жүктеп салынды!';

  @override
  String get narrationUploadError => 'Жүктеп салу сәтсіз аяқталды';

  @override
  String get selectNarration => 'Баяндау опциясын таңдаңыз';

  @override
  String narratorLabel(String name) {
    return 'Баяндауыш: $name';
  }

  @override
  String get noNarrations => 'Әзірге әңгіме жоқ';

  @override
  String get firstNarrationPrompt => 'Алғашқы аудиокітапты жазып алыңыз!';

  @override
  String get pendingNarrationsEmpty => 'Күтудегі әңгімелер жоқ';

  @override
  String get approve => 'Мақұлдау';

  @override
  String get nowPlaying => 'ҚАЗІР ОЙНАЛУДА';

  @override
  String get sleepTimer => 'Ұйқы таймері';

  @override
  String minutesLabel(int minutes) {
    return '$minutes минут';
  }

  @override
  String get endOfChapter => 'Тараудың соңы';

  @override
  String stopAfterMinutes(int minutes) {
    return '$minutes минуттан кейін тоқтаңыз';
  }

  @override
  String get newAudioChapter => 'Жаңа аудио тарау';

  @override
  String get editAudioChapter => 'Тарауды өңдеу';

  @override
  String get recordingStatusLabel => 'Жазылуда...';

  @override
  String get recordingCompleteLabel => 'Жазу аяқталды';

  @override
  String get rerecordLabel => 'Қайта жазу';

  @override
  String get readyToRecordLabel => 'Жазуға дайын';

  @override
  String get startRecordingActionLabel => 'Жазуды бастау үшін түймені түртіңіз';

  @override
  String get storyFormat => 'Әңгіме пішімі';

  @override
  String get writtenStory => 'Жазбаша әңгіме';

  @override
  String get writeText => 'Мәтін ретінде жазыңыз';

  @override
  String get audioStory => 'Аудио әңгіме';

  @override
  String get recordAudio => 'Аудио ретінде жазыңыз';

  @override
  String get audioStoryInfo =>
      'Сіз өз тарихыңызды аудио ретінде жазасыз. Әрбір тарауды микрофонмен оқуға болады.';

  @override
  String get effectRain => 'Жаңбыр';

  @override
  String get effectThunder => 'Найзағай';

  @override
  String get effectWind => 'Жел';

  @override
  String get effectFire => 'Өрт';

  @override
  String get effectOcean => 'Мұхит толқындары';

  @override
  String get effectBirds => 'Құстар';

  @override
  String get effectFootsteps => 'Аяқ дыбыстары';

  @override
  String get effectDoor => 'Есікті ашу';

  @override
  String get effectKnock => 'Есік қағу';

  @override
  String get effectGlass => 'Әйнектің сынуы';

  @override
  String get effectSuspense => 'Күдікті';

  @override
  String get effectRomantic => 'Романтикалық';

  @override
  String get effectHappy => 'Бақытты';

  @override
  String get effectSad => 'Қайғылы';

  @override
  String get effectHorror => 'Ужас';

  @override
  String get effectCrowd => 'Көпшілік';

  @override
  String get effectCity => 'Қала';

  @override
  String get effectForest => 'Орман';

  @override
  String get anonymousLabel => 'Анонимді';

  @override
  String get categoryNature => 'Табиғат';

  @override
  String get categoryAction => 'Әрекет';

  @override
  String get categoryMusic => 'Музыка';

  @override
  String get categoryAmbience => 'Атмосфера';

  @override
  String get pleaseEnterChapterTitle => 'Тарау тақырыбын енгізіңіз';

  @override
  String get pleaseRecordAudio => 'Аудио жазып алыңыз';

  @override
  String get paragraph => 'Параграф';

  @override
  String get noPendingNarrations => 'Күтудегі әңгімелер жоқ';

  @override
  String effectsCount(int count) {
    return '$count әсерлері';
  }

  @override
  String get studioGain => 'Табыс';

  @override
  String get studioReverb => 'Реверб';

  @override
  String get studioNoiseReduction => 'Шуды азайту';

  @override
  String get micSettings => 'Микрофон параметрлері';

  @override
  String get waveform => 'Толқын пішіні';

  @override
  String get fromYourVoice => 'Сіздің дауысыңыздан';

  @override
  String get listenNow => 'Қазір тыңдаңыз';

  @override
  String get minutes => 'Минут';

  @override
  String get effectPiano => 'Фортепиано';

  @override
  String get speed => 'Жылдамдық';

  @override
  String get likeVerb => 'Ұнайды';

  @override
  String get studioRecording => 'Жазылу';

  @override
  String get studioPaused => 'Кідіртілді';

  @override
  String get studioResume => 'Резюме';

  @override
  String get studioStop => 'Тоқта';

  @override
  String get studioTrimStart => 'Кесуді бастау';

  @override
  String get studioTrimEnd => 'Соңын кесу';

  @override
  String get studioDeleteSegment => 'Сегментті жою';

  @override
  String get studioNoiseRemoval => 'Шуды жою';

  @override
  String get studioAudioCleaning => 'Аудио тазалау';

  @override
  String get studioEffectsLibrary => 'Әсерлер кітапханасы';

  @override
  String get authorNote => 'Авторлық ескерту';

  @override
  String get listenAuthorNote => 'Автордың жазбасын тыңдау';

  @override
  String get addToCollection => 'Жинаққа қосу';

  @override
  String get createCollection => 'Жинақ жасау';

  @override
  String get collectionName => 'Жинақ атауы';

  @override
  String get myCollections => 'Менің жинақтарым';

  @override
  String get readyToRecord => 'Жазуға дайын';

  @override
  String get script => 'Сценарий';

  @override
  String get autoScroll => 'Автоматты айналдыру';

  @override
  String get discardRecordingTitle => 'Жазбаны алып тастау';

  @override
  String get discardRecordingDesc => 'Жазба сипаттамасын алып тастау';

  @override
  String get uploadSuccess => 'Жүктеп салу сәтті болды';

  @override
  String uploadFailed(String error) {
    return 'Жүктеп салу сәтсіз аяқталды';
  }

  @override
  String get narrationPublishedTitle => 'Баяндама жарияланды';

  @override
  String get narrationPublishedDesc => 'Баяндама Жарияланған Сипаттама';

  @override
  String get micPermissionRequired => 'Микрофон рұқсаты қажет';

  @override
  String get giftLabel => 'Сыйлық жапсырмасы';

  @override
  String get bookmark => 'Бетбелгі';

  @override
  String get bookmarkAdded => 'Бетбелгі қосылды';

  @override
  String get bookmarkRemoved => 'Бетбелгі жойылды';

  @override
  String get selectGift => 'Сыйлықты таңдаңыз';

  @override
  String giftSent(String name) {
    return 'Сыйлық жіберілді: $name';
  }

  @override
  String get premiumListening => 'Премиум тыңдау';

  @override
  String get noCollectionsYet => 'Әлі жинақтар жоқ.';

  @override
  String get createFirstCollection => 'Алғашқы коллекцияңызды жасаңыз!';

  @override
  String storiesCount(int count) {
    return '$count әңгімелер';
  }

  @override
  String get addedToCollection => 'Жинаққа қосылды';

  @override
  String get removedFromCollection => 'Жинақтан жойылды';

  @override
  String get reviewRecording => 'Жазбаны қарап шығу';

  @override
  String get rerecord => 'Қайта жазу';

  @override
  String get exitRecordingTitle => 'Жазудан шығу';

  @override
  String get exitRecordingMessage => 'Жазу хабарламасынан шығу';

  @override
  String get effectAdded => 'Әсер қосылды';

  @override
  String get cutRegions => 'Аймақтарды кесу';

  @override
  String get recording => 'Жазылу';

  @override
  String get ready => 'Дайын';

  @override
  String get voiceNote => 'Дауыстық жазба';

  @override
  String get ecoCancellation => 'Эко жою';

  @override
  String get audioCompression => 'Аудио қысу';

  @override
  String get scriptReading => 'Оқу';

  @override
  String get scriptWriting => 'Жазу';

  @override
  String get scriptWritingHint => 'Сценарий жазу туралы кеңес';

  @override
  String get enterScriptHint => 'Сценарий кеңесін енгізіңіз';

  @override
  String get audioEditor => 'Аудио редактор';

  @override
  String get trimAudio => 'Дыбысты кесу';

  @override
  String get audioEffects => 'Аудио әсерлері';

  @override
  String get fadeEffects => 'Өшіру әсерлері';

  @override
  String get backgroundMusic => 'Фондық музыка';

  @override
  String get noiseReduction => 'Шуды азайту';

  @override
  String get bassBoost => 'Басты күшейту';

  @override
  String get reverb => 'Реверб';

  @override
  String get duration => 'Ұзақтығы';

  @override
  String get applyChanges => 'Өзгерістерді қолдану';

  @override
  String get bgMusicRain => 'Жаңбыр';

  @override
  String get bgMusicForest => 'Орман';

  @override
  String get bgMusicPiano => 'фортепиано';

  @override
  String get bgMusicLofi => 'Лофи';

  @override
  String get bgMusicOcean => 'Мұхит';

  @override
  String get bgMusicCafe => 'Кафе';

  @override
  String get equalizer => 'Эквалайзер';

  @override
  String get bass => 'Бас';

  @override
  String get treble => 'Үш еселік';

  @override
  String get reset => 'Қалпына келтіру';

  @override
  String get addBookmark => 'Бетбелгі қосу';

  @override
  String get bookmarks => 'Бетбелгілер';

  @override
  String get noBookmarks => 'Әлі бетбелгілер жоқ.';

  @override
  String get downloadForOffline => 'Офлайн жүктеп алыңыз';

  @override
  String get downloading => 'Жүктеп алынуда...';

  @override
  String get deleteDownload => 'Жүктеп алуды жою';

  @override
  String get deleteDownloadConfirm => 'Жою Жүктеп алуды растау';

  @override
  String get shareAtTime => 'Уақытында бөлісіңіз';

  @override
  String get searchWord => 'Word іздеу';

  @override
  String get chapterTitle => 'Тарау тақырыбы';

  @override
  String get apply => 'Қолдану';

  @override
  String get maxDistance => 'Максималды қашықтық';

  @override
  String get defaultUserName => 'Пайдаланушы';

  @override
  String get insufficientCoinsForSuperLike =>
      'Редактор таңдауы үшін тиындар жеткіліксіз!';

  @override
  String get km => 'км';

  @override
  String get storyNotFound => 'Әңгіме табылмады';

  @override
  String get continueListening => 'Тыңдауды жалғастыру';

  @override
  String get continueReadingPrefix => 'Қай жерде қалдыңыз:';

  @override
  String get startListening => 'ТЫҢДАУДЫ БАСТАУ';

  @override
  String get minutesAbbr => 'мин';

  @override
  String get audioNote => 'Аудио жазба';

  @override
  String get commentAction => 'Түсініктеме';

  @override
  String get commentNotificationTitle =>
      'Сіздің тарихыңызға жаңа түсініктеме! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username дәйексөзге түсініктеме берді: \"$username\"';
  }

  @override
  String get tokenError => 'Токен туралы ақпарат қолжетімді емес.';

  @override
  String get socialLikeNotifTitle => 'Жаңа лайк';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name сіздің жазбаңызды ұнатты: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'Жаңа жауап';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name сіздің жазбаңызға жауап берді: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Дәйексөз келтірілді';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name сіздің жазбаңызды келтірді: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'Қайта жарияланды';

  @override
  String socialRepostNotifBody(String name) {
    return '$name сіздің жазбаңызды қайта жариялады.';
  }

  @override
  String get codexCoinRateTR => '1 Codex монетасы = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 Кодекс монетасы = 0,20';

  @override
  String codexCoinLabel(int amount) {
    return 'сомасы CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Басқару және параметрлер';

  @override
  String get loginRequired => 'Жүйеге кіріңіз';

  @override
  String get noDrafts => 'Нобайлар табылмады.';

  @override
  String get defaultShareText => 'Codex әңгімелерінен үзінді...';

  @override
  String get requiredField => 'Бұл өріс қажет';

  @override
  String get passwordMismatch => 'Құпия сөздер сәйкес келмейді';

  @override
  String get other => 'Басқа';

  @override
  String get postUpdated => 'Пост жаңартылды!';

  @override
  String get commentDeleted => 'Пікір жойылды!';

  @override
  String get editComment => 'Пікірді өңдеу';

  @override
  String get commentUpdated => 'Пікір жаңартылды!';

  @override
  String get userBlockedYou => 'Бұл пайдаланушы сізді блоктады';

  @override
  String get unblock => 'Блоктан шығару';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'БЕЛСЕНДІ';

  @override
  String get premiumFeatureNoAds => 'Жарнамасыз тәжірибе';

  @override
  String get premiumFeatureMonthlyCoins => 'Ай сайын 45 Codex монетасы';

  @override
  String get premiumFeatureBadge => 'Эксклюзивті премиум белгі';

  @override
  String premiumExpiryDate(String date) {
    return 'Мерзімі бітеді: $date';
  }

  @override
  String get purchaseButton => 'Сатып алу';

  @override
  String get restorePurchases => 'Сатып алуларды қалпына келтіру';

  @override
  String get coinPackageSubtitle => 'Codex монета пакеті';

  @override
  String get premiumActivated => 'Премиум мүшелік белсендірілді! 🎉';

  @override
  String get giftReceivedTitle => 'Сыйлық алынды! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName сізге \"$senderName\" үшін $senderName тиындарын жіберді!';
  }

  @override
  String get giftSentTitle => 'Сыйлық жіберілді✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Сіз $amount авторына $amount монеталарын жібердіңіз.';
  }

  @override
  String get premiumActiveTitle => 'Premium белсенді! 🌟';

  @override
  String get premiumActiveBody =>
      'Codex Premium мүшелігіңіз сәтті іске қосылды. Рахмет!';

  @override
  String get coinsLoadedTitle => 'Тиындар жүктелді 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Монеталар тіркелгіңізге қосылды. Бақытты оқу!';
  }

  @override
  String get editorsChoiceDesc =>
      'Міндетті түрде оқыңыз, міндетті түрде қараңыз';

  @override
  String get channels => 'Арналар';

  @override
  String get createChannel => 'Арна жасау';

  @override
  String get channelDesc => 'Сипаттама';

  @override
  String get channelNameHint => 'Мысалы: Кітап клубы';

  @override
  String get joinChannel => 'Арнаға қосылу';

  @override
  String get channelMembers => 'Мүшелер';

  @override
  String get noChannels => 'Әлі арналар жоқ. Біреуін жасаңыз!';

  @override
  String get createChannelTitle => 'Арна жасау';

  @override
  String get noPinnedMessages => 'Бекітілген хабарлар жоқ.';

  @override
  String pinnedBy(String senderName) {
    return 'Бекіткен $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Баяу режим белсенді. ${seconds}s күтіңіз.';
  }

  @override
  String get uploadingMedia => 'Мультимедиа жүктеп салынуда...';

  @override
  String get shareImage => 'Кескінді бөлісу';

  @override
  String get shareVideo => 'Бейнені бөлісу';

  @override
  String get camera => 'Камера';

  @override
  String get moderationSettings => 'Модерация параметрлері';

  @override
  String get slowMode => 'Баяу режим';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s хабарлар арасындағы күту уақыты';
  }

  @override
  String get selectDuration => 'Ұзақтығын таңдаңыз';

  @override
  String userMutedFor(String duration) {
    return '$duration үшін пайдаланушының дыбысы өшірілді';
  }

  @override
  String get myProfile => 'Менің профилім';

  @override
  String get promoteToAdmin => 'Әкімшіге көтеріңіз';

  @override
  String get demoteAdmin => 'Әкімші жою';

  @override
  String get muteUser => 'Дыбысты өшіру';

  @override
  String get kick => 'Соққы';

  @override
  String get ban => 'Тыйым салу';

  @override
  String get unpinMessage => 'Хабарды босату';

  @override
  String get pinMessage => 'PIN хабары';

  @override
  String welcomeToRoom(String roomName) {
    return '# $roomName бөлмесіне қош келдіңіз!';
  }

  @override
  String get startConversation => 'Әңгімені бастаңыз.';

  @override
  String get typeToSearch => 'Іздеу үшін теріңіз';

  @override
  String noResultsFor(String query) {
    return '\"$query\" бойынша нәтижелер жоқ';
  }

  @override
  String get changePassword => 'Құпия сөзді өзгерту';

  @override
  String get oldPassword => 'Ескі құпия сөз';

  @override
  String get newPassword => 'Жаңа құпия сөз';

  @override
  String get passwordRequired => 'Құпия сөз қажет';

  @override
  String get incorrectPassword => 'Құпия сөз дұрыс емес';

  @override
  String get passwordUpdated => 'Құпия сөз сәтті жаңартылды';

  @override
  String enterRoomPassword(String roomName) {
    return '#$roomName үшін құпия сөзді енгізіңіз';
  }

  @override
  String get textChannels => 'МӘТІН КАНАЛАРЫ';

  @override
  String get createTextChannel => 'Мәтіндік арна жасау';

  @override
  String get textChannel => 'Мәтіндік арна';

  @override
  String get lockedChannel => 'Құлыпталған арна (шифрланған)';

  @override
  String get editChannel => 'Арнаны өңдеу';

  @override
  String get channelDescription => 'Арна сипаттамасы';

  @override
  String get members => 'МҮШЕЛЕР';

  @override
  String get online => 'ОНЛАЙН';

  @override
  String get offline => 'Офлайн';

  @override
  String get owner => 'Меншік иесі';

  @override
  String get admin => 'Админ';

  @override
  String slowModeDesc(int seconds) {
    return 'Мүшелер әр $seconds секунд сайын хабарлама жібере алады.';
  }

  @override
  String get channelCreated => 'Арна сәтті жасалды';

  @override
  String get channelDeleted => 'Арна жойылды';

  @override
  String get deleteChannelConfirm =>
      'Бұл арнаны шынымен жойғыңыз келе ме? Қайтару мүмкін емес.';

  @override
  String get leaveChannelConfirm => 'Бұл арнадан шынымен шыққыңыз келе ме?';

  @override
  String get messagePinned => 'Хабар бекітілді';

  @override
  String get messageUnpinned => 'Хабар бекітілді';

  @override
  String get searchChannels => 'Арналарды іздеу';

  @override
  String get searchMembers => 'Мүшелерді іздеу';

  @override
  String get noMembers => 'Ешбір мүше табылмады';

  @override
  String get gallery => 'Галерея';

  @override
  String get copyText => 'Мәтінді көшіру';

  @override
  String get readingListCreated => 'Оқу тізімі жасалды';

  @override
  String get readingListDeleted => 'Оқу тізімі жойылды';

  @override
  String get addToReadingList => 'Оқу тізіміне қосу';

  @override
  String get createReadingList => 'Оқу тізімін жасау';

  @override
  String get publicList => 'Қоғамдық';

  @override
  String get privateList => 'Жеке тізім';

  @override
  String get emptyReadingList => 'Бұл оқу тізімі бос';

  @override
  String get join => 'Қосылыңыз';

  @override
  String get required => 'Міндетті';

  @override
  String get closeSearch => 'Іздеуді жабу';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Мен Codex-те жасаған \'$listName\' оқу тізімін қараңыз! Құрамында $listName тамаша оқиғалар бар.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Менің Codex оқу тізімім: $listName';
  }

  @override
  String get noReadingListsCreated => 'Сіз әлі ешқандай тізім жасаған жоқсыз.';

  @override
  String get noPublicReadingLists => 'Бұл пайдаланушы үшін жалпы тізімдер жоқ.';

  @override
  String get untitledCollection => 'Атаусыз жинақ';

  @override
  String get shareList => 'Бөлісу тізімі';

  @override
  String get addMembers => 'Мүшелерді қосу';

  @override
  String get broadcastChannel => 'Хабар тарату арнасы';

  @override
  String get broadcastRoom => 'Хабар тарату бөлмесі';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Бұл бөлмеде тек әкімшілер ғана жаза алады.';

  @override
  String get roomCapacity => 'Бөлменің сыйымдылығы';

  @override
  String get unlimited => 'Шексіз';

  @override
  String usersCount(int count) {
    return '$count Пайдаланушылар';
  }

  @override
  String get roomFull => 'Бөлме толық';

  @override
  String get joinRoom => 'Бөлмеге қосылу';

  @override
  String chapterAge(String age) {
    return '$age тарау';
  }

  @override
  String get synopsis => 'Конспект';

  @override
  String get nextBook => 'Келесі кітап';

  @override
  String get currentlyReading => 'Қазіргі уақытта оқуда';

  @override
  String get editorsChoiceAction => 'Редактор таңдауы';

  @override
  String matchScore(int score) {
    return '%$score Сәйкестік';
  }

  @override
  String get nearby => 'Жақын жерде';

  @override
  String get editMatchProfile => 'Сәйкестік профилін өңдеу';

  @override
  String get photosMax5 => 'Фотосуреттер (ең көбі 6)';

  @override
  String get booksReadCount => 'Оқыған кітаптар';

  @override
  String get favoriteBook => 'Сүйікті кітап';

  @override
  String get top10Books => 'Сүйікті кітаптар';

  @override
  String get bookLabel => 'Кітап';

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
  String get publishedANewStory => 'жаңа әңгімесін жариялады';

  @override
  String get publishedANewChapter => 'жаңа тарауын жариялады';

  @override
  String get codexChatTitle => 'Codex-пен сөйлесу';

  @override
  String get codexChatSubtitle => 'Кейіпкерлермен сөйлесу';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Кодекс дайындалуда...';

  @override
  String get codexActivate => 'Codex-ті іске қосыңыз';

  @override
  String get codexLoadingInfo =>
      'Codex қозғалтқышы жүктелуде (~2,5 ГБ). Бұл толығымен офлайн режимінде пайдалануға арналған бір реттік процесс.';

  @override
  String get codexFirstTimeInfo =>
      'Бұл кейіпкермен сөйлесу үшін телефоныңызға Codex қозғалтқышын жүктеп алуым керек (~2,5 ГБ). Жүктеп алғаннан кейін ол 100% офлайн режимінде жұмыс істейді.';

  @override
  String get stopDownload => 'Жүктеп алуды тоқтату';

  @override
  String get codexOfflineSupport => 'Жүктеп алғаннан кейін интернет қажет емес';

  @override
  String get poweredByCodex => 'Codex арқылы қамтамасыз етілген';

  @override
  String get aboutCodex => 'Кодекс туралы';

  @override
  String get codexDescription =>
      'Codex - бұл Codex Story үшін арнайы әзірленген AI қозғалтқышы. Барлық өңдеулер тікелей құрылғыда орындалады.';

  @override
  String get codexLabelEngine => '🚀 Қозғалтқыш';

  @override
  String get codexLabelPrivacy => '🔒 Құпиялылық';

  @override
  String get codexLabelInternet => '🌐 Интернет';

  @override
  String get codexLabelChat => '💬 Чат';

  @override
  String get codexStatusUnlimitedChat => 'Шексіз хабар алмасу';

  @override
  String get codexStatusPrivacyInfo => 'Деректер ешқашан құрылғыдан шықпайды';

  @override
  String get codexStatusNoInternet => 'Міндетті емес (толық желіден тыс)';

  @override
  String get codexStatusCheckingDevice => 'Құрылғы тексерілуде...';

  @override
  String get codexStatusCheckingModel => 'Үлгі файлы тексерілуде...';

  @override
  String get codexStatusLoadingContext =>
      'Тараулар мен кейіпкер контексі жүктелуде...';

  @override
  String get codexStatusStartingSession => 'Таңбалар сеансы басталуда...';

  @override
  String get codexToChatWith => 'сөйлесу үшін';

  @override
  String codexChatHint(String characterName) {
    return '$characterName-мен сөйлесіңіз...';
  }

  @override
  String get codexModelNotReady =>
      'Үлгі файлы табылмады. Алдымен жүктеп алыңыз.';

  @override
  String get storyWorldTitle => 'Әңгіме әлемі';

  @override
  String get charactersTab => 'Кейіпкерлер';

  @override
  String get glossaryTab => 'Глоссарий';

  @override
  String get timelineTab => 'Хронология';

  @override
  String get factionsTab => 'Фракциялар';

  @override
  String get worldMapTab => 'Әлем картасы';

  @override
  String get relationMapTab => 'Қарым-қатынас картасы';

  @override
  String get factionName => 'Фракция атауы';

  @override
  String get factionMotto => 'Ұран';

  @override
  String get factionMottoHint => 'Мысалы: Бірлік – күш...';

  @override
  String get factionDescription => 'Сипаттама';

  @override
  String get factionColor => 'Түс';

  @override
  String get factionMembers => 'Мүшелер';

  @override
  String get addFaction => 'Фракция қосу';

  @override
  String get editFaction => 'Фракцияны өңдеу';

  @override
  String get noFactionsYet => 'Әлі ешқандай фракция қосылмаған.';

  @override
  String get selectMembers => 'Мүшелерді таңдаңыз';

  @override
  String memberCount(int count) {
    return '$count Мүшелер';
  }

  @override
  String get addRelation => 'Қатынас қосу';

  @override
  String get editRelation => 'Қатынасты өңдеу';

  @override
  String get relationType => 'Түр';

  @override
  String get relationRomantic => '❤️ Романтикалық';

  @override
  String get relationEnemy => '⚔️ Жау';

  @override
  String get relationFamily => '👨‍👩‍👧 Отбасы';

  @override
  String get relationAlly => '🤝 Алли';

  @override
  String get relationRival => '🔥 Қарсылас';

  @override
  String get relationMentor => '🎓 Тәлімгер';

  @override
  String get relationBetrayal => '💔 Сатқындық';

  @override
  String get relationServant => '🛡️ Қызметші';

  @override
  String get relationPolitical => '🏛️ Саяси';

  @override
  String get relationMysterious => '❓ Жұмбақ';

  @override
  String get relationDescription => 'Сипаттама';

  @override
  String get relationStrength => 'Қатынас күші';

  @override
  String get relationDirection => 'Бағыт';

  @override
  String get oneWay => 'Бір жол';

  @override
  String get twoWay => 'Екі жол';

  @override
  String get showAll => 'Барлығы';

  @override
  String get connections => 'байланыстар';

  @override
  String get noRelationsYet => 'Ешбір кейіпкер қатынасы әлі қосылмаған.';

  @override
  String get selectCharacter => 'Таңбаны таңдаңыз';

  @override
  String get fromCharacter => 'бастап';

  @override
  String get toCharacter => 'Кімге';

  @override
  String get characterStatus => 'Күй';

  @override
  String get statusAlive => 'Тірі';

  @override
  String get statusDead => 'Өлген';

  @override
  String get statusMissing => 'Жоқ';

  @override
  String get statusUnknown => 'Белгісіз';

  @override
  String get firstAppearance => 'Бірінші көрініс';

  @override
  String get firstAppearanceHint => 'Мысалы: 3 тарау';

  @override
  String get personalityTraits => 'Тұлға қасиеттері';

  @override
  String get addTrait => 'Қасиетті қосу';

  @override
  String get traitName => 'Қасиет атауы';

  @override
  String get traitNameHint => 'Мысалы: Батылдық';

  @override
  String get traitValue => 'Мән (1-10)';

  @override
  String get characterGallery => 'Кейіпкерлер галереясы';

  @override
  String get addImage => 'Кескін қосу';

  @override
  String get characterProfile => 'Таңба профилі';

  @override
  String get worldMap => 'Әлем картасы';

  @override
  String get uploadMap => 'Картаны жүктеп салу';

  @override
  String get addPin => 'PIN қосу';

  @override
  String get editPin => 'PIN кодын өңдеу';

  @override
  String get pinTitle => 'Орын атауы';

  @override
  String get pinDescription => 'Орын сипаттамасы';

  @override
  String get noPinsYet => 'Әлі ешқандай түйреуіш қосылмаған.';

  @override
  String get noMapYet => 'Әлем картасы әлі жүктеп салынбаған.';

  @override
  String get tapToAddPin => 'PIN кодын қосу үшін картаны түртіңіз';

  @override
  String get authorControls => 'Авторлық басқару элементтері';

  @override
  String get visibilitySettings => 'Көріну параметрлері';

  @override
  String get hideItem => 'Жасыру';

  @override
  String get showItem => 'Көрсету';

  @override
  String get spoilerProtection => 'Спойлерден қорғау';

  @override
  String get visibleAfterChapter => 'Бөлімнен кейін көрінеді';

  @override
  String get worldStats => 'Әлемдік статистика';

  @override
  String get hiddenItems => 'Жасырын элементтер';

  @override
  String get visibleItems => 'Көрінетін элементтер';

  @override
  String get exploreWorld => 'Әлемді зерттеңіз';

  @override
  String get worldBuilding => 'Әлемдік құрылыс';

  @override
  String get noContentYet => 'Әзірге мазмұн қосылмаған.';

  @override
  String get writeToCreateStory => 'Әңгіме құру үшін жазыңыз';

  @override
  String get recordToCreateStory => 'Әңгіме құру үшін жазып алыңыз';

  @override
  String get voiceNoteManagementDesc =>
      'Сіздің әңгімеңізге дауыстық жазба бар. Сіз не істегіңіз келеді?';

  @override
  String get draftAutoLoaded => 'Нобай автоматты түрде жүктелді';

  @override
  String get draftFound => 'Жоба табылды';

  @override
  String get draftRestoreQuestion =>
      'Сізде сақталмаған нобай бар. Оны жүктегіңіз келе ме?';

  @override
  String get noDelete => 'Жоқ, жою';

  @override
  String get yesLoad => 'Иә, жүк';

  @override
  String get selectHint => 'Таңдау...';

  @override
  String get currentMembers => 'Қазіргі мүшелер';

  @override
  String get charactersCount => 'Таңбаларды санау';

  @override
  String get wordCountLabel => 'сөздерді санау';

  @override
  String get overview => 'Шолу';

  @override
  String get analytics => 'Аналитика';

  @override
  String get quickLook => 'Жылдам қарау';

  @override
  String get likesNoun => 'Ұнатады';

  @override
  String get commentsNoun => 'Пікірлер';

  @override
  String get libraryNoun => 'Кітапхана';

  @override
  String get authorNoteTab => 'Авторлық ескерту';

  @override
  String get storyTip => 'Әңгіме кеңесі';

  @override
  String get dashboardAuthorNoteDesc =>
      'Мұқаба суретіңіздің сапасы жоғары екеніне көз жеткізіңіз. Оқырмандар тартымды мұқабаларды 40% көбірек басады.';

  @override
  String get formatInteractive => 'Интерактивті әңгіме';

  @override
  String get formatStandard => 'Стандартты';

  @override
  String get interactiveStoryDesc =>
      'Оқырман таңдауы негізінде тармақталған жолдар мен әртүрлі аяқталулары бар интерактивті фантастика жасаңыз.';

  @override
  String get standardStoryDesc =>
      'Тарау бойынша жазылған дәстүрлі сызықтық оқу тәжірибесі.';

  @override
  String get nodes => 'Түйіндер';

  @override
  String get roadmap => 'Жол картасы';

  @override
  String get howToWriteInteractive =>
      'Интерактивті әңгімені қалай жазуға болады?';

  @override
  String get howToWriteStep1Title => 'Бастау түйінін жасаңыз';

  @override
  String get howToWriteStep1Desc =>
      'Сіз қосқан бірінші түйін оқиғаның кіру нүктесі болады.';

  @override
  String get howToWriteStep2Title => 'Әңгіме мәтінін жазу';

  @override
  String get howToWriteStep2Desc =>
      'Түйін ішінде оқырман көретін абзацтарды жазыңыз.';

  @override
  String get howToWriteStep3Title => 'Шешім опцияларын қосыңыз';

  @override
  String get howToWriteStep3Desc =>
      'Оқырман үшін «Солға өту», «Оңға өту» сияқты түймелерді қосыңыз.';

  @override
  String get howToWriteStep4Title => 'Түйіндерді біріктіру';

  @override
  String get howToWriteStep4Desc =>
      'Әрбір шешім қай түйінге әкелетінін таңдаңыз.';

  @override
  String get howToWriteStep5Title => 'Соңғы нүктелерді орнату';

  @override
  String get howToWriteStep5Desc =>
      'Оқиға аяқталатын түйіндерді «Соңғы нүкте» деп белгілеңіз.';

  @override
  String get gotItClose => 'Түсіндім, жақын';

  @override
  String get totalNodes => 'Жалпы түйіндер';

  @override
  String get endPoints => 'Соңғы нүктелер';

  @override
  String get noChoiceNodes => 'Таңдау жоқ';

  @override
  String get unlinkedOptions => 'Байланысы жойылды';

  @override
  String get fullyLinked => 'Толығымен байланысты';

  @override
  String get missingLink => 'Сілтеме жоқ';

  @override
  String get noOptions => 'Параметрлер жоқ';

  @override
  String get endNode => 'Соңғы түйін';

  @override
  String get unlinked => 'Байланысы жойылды';

  @override
  String get notSet => 'Орнатылмаған';

  @override
  String nodeOptions(int count) {
    return 'Опциялар: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Осы түйінді және оған байланысты опцияларды жойғыңыз келетініне сенімдісіз бе?';

  @override
  String get treeStartNode => 'Бастау түйіні';

  @override
  String get treeNormalNode => 'Тұрақты түйін';

  @override
  String get treeEndNode => 'Соңғы түйін';

  @override
  String get treeWarning => 'Жоқ/Қате';

  @override
  String routeTo(String target) {
    return 'Мақсат: $target';
  }

  @override
  String get nodeEditor => 'Түйін редакторы';

  @override
  String get addNode => 'Жаңа түйін қосу';

  @override
  String get editNode => 'Түйінді өңдеу';

  @override
  String get nodeTitle => 'Түйін тақырыбы';

  @override
  String get nodeContent => 'Әңгіме мазмұны';

  @override
  String get nodeTitleHint => 'Мысалы: Қараңғы орман';

  @override
  String get nodeContentHint =>
      'Әңгіменің бұл бөлігінде не болады? Сахнаны сипаттап беріңізші...';

  @override
  String get nodeIsEnd => 'Бұл АЯҚТАУ нүктесі ме?';

  @override
  String get nodeIsEndDesc =>
      'Таңдалған болса, ешқандай опциялар берілмейді және оқиға осы жерде аяқталады.';

  @override
  String get options => 'Параметрлер';

  @override
  String get addOption => 'Опция қосу';

  @override
  String get optionTextHint => 'Мысалы: Орманға тереңірек барыңыз';

  @override
  String get targetNodeNotSet => 'Мақсатты түйін орнатылмаған';

  @override
  String targetNodeSet(String target) {
    return 'Мақсат: $target';
  }

  @override
  String get selectTargetNode => 'Мақсатты түйінді таңдаңыз';

  @override
  String get nodeStartStart => 'Қайтадан бастау';

  @override
  String nodeTransitions(int count) {
    return 'Қадам $count';
  }

  @override
  String get decisionRequired => 'Міндетті шешім:';

  @override
  String get noOptionForReader => 'Мұнда оқырманға ешқандай опция қосылмаған.';

  @override
  String get optionNotLinked => 'Бұл опция әлі ешбір түйінмен байланысты емес!';

  @override
  String get storyEnd => 'СОҢЫ';

  @override
  String storyEndSteps(int count) {
    return 'Сіз бұл соңына $count қадаммен жеттіңіз!';
  }

  @override
  String get storyEndChoices =>
      'Сіздің таңдауыңыз сізді осы күнге дейін жетеледі.';

  @override
  String get playAgainDiff => 'Әртүрлі таңдаулармен қайта ойнаңыз';

  @override
  String get badgeInteractive => 'ИНТЕРАКТИВТІ';

  @override
  String get badgeDuet => 'ДУЭТ';

  @override
  String get badgeAudioBook => 'АУДИОКІТАГ';

  @override
  String get likeLoginRequired => 'Ұнату үшін жүйеге кіру керек.';

  @override
  String get giftLoginRequired => 'Сыйлықты жіберу үшін жүйеге кіру керек.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Монеталар авторға жіберілді! Рахмет 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Сыйлықты жіберу мүмкін болмады: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Қате орын алды: $error';
  }

  @override
  String get targetNodeNotFound => 'Мақсатты түйін табылмады.';

  @override
  String get noDataFound => 'Деректер табылмады.';

  @override
  String get goBack => 'Қайту';

  @override
  String welcomeUser(String name) {
    return 'Қош келдіңіз, $name';
  }

  @override
  String get writeJourneyReady => 'Бүгін авторлық сапарыңызда не істей аласыз?';

  @override
  String get coAuthors => 'Бірлескен авторлар';

  @override
  String get addCoAuthor => 'қосу';

  @override
  String get noCoAuthorsYet => 'Әзірге бірлескен авторлар жоқ.';

  @override
  String get searchUserHint => 'Пайдаланушы атымен іздеу...';

  @override
  String get coAuthorInviteTitle => 'Бірлескен авторды шақыру';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName сізді \'$senderName\' әңгімесінің авторы ретінде қосты!';
  }

  @override
  String get unnamedStory => 'Аты жоқ әңгіме';

  @override
  String get anonymousWriter => 'Жазушы';

  @override
  String currentlyEditing(String name) {
    return 'Қазір өңделуде: $name';
  }

  @override
  String get unnamedCoAuthor => 'Бірлескен автор';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Codex Originals үшін кемінде 3 тарауды тегін қалдыруды ұсынамыз. Оқырмандарға бірінші тараулар ұнаса, олар әңгіменің қалған бөлігін сатып алғысы келеді.';

  @override
  String get swipeUpForNextCody => 'Келесі Cody\'s үшін жоғары сырғытыңыз';

  @override
  String get featuresSection => 'МҮМКІНДІКТЕР';

  @override
  String get codexWrapped => 'Кодекске оралған';

  @override
  String get codexWrappedDesc => 'Сіздің жылдық оқу қорытындыңыз';

  @override
  String get readingChallenges => 'Оқу қиындықтары';

  @override
  String get readingChallengesDesc => 'Оқу мақсаттарыңызды қойыңыз';

  @override
  String get writingStreak => 'Жазу сызығы';

  @override
  String get writingStreakDesc => 'Күнделікті жазу әдетіңізді қадағалаңыз';

  @override
  String get bookClubs => 'Кітап клубтары';

  @override
  String get bookClubsDesc => 'Бірге оқып, талқылаңыз';

  @override
  String get writingMarathon => 'Жазу марафоны';

  @override
  String get writingMarathonDesc => 'NaNoWriMo стиліндегі оқиғалар';

  @override
  String get wrappedLoading => 'Жылды қорытындылау...';

  @override
  String get wrappedNoData => 'Деректер әлі жеткіліксіз';

  @override
  String get wrappedNoDataDesc =>
      'Codex Wrapped құлпын ашу үшін оқуды және жазуды жалғастырыңыз!';

  @override
  String get wrappedSwipe => 'Сырғытыңыз';

  @override
  String wrappedYourYear(int year) {
    return '$year Сіздің жылыңыз болды!';
  }

  @override
  String get wrappedStoriesRead => 'оқылған әңгімелер';

  @override
  String get wrappedTopGenre => 'Үздік жанр';

  @override
  String get wrappedTopGenreDesc => 'Жүрегіңізді жаулап алған жанр';

  @override
  String get wrappedReadingTime => 'Жалпы оқу уақыты';

  @override
  String get wrappedReadingTimeDesc => 'әңгімелерге сүңгуге жұмсалған сағаттар';

  @override
  String get wrappedWordsRead => 'Сөз марафоны';

  @override
  String get wrappedWordsReadDesc => 'сөздер оқылады';

  @override
  String get wrappedWriterSoul => 'Жазушының жаны';

  @override
  String get wrappedWriterSoulDesc => 'жазылған сөздер';

  @override
  String wrappedPercentile(int percentile) {
    return 'Сіз жоғарғы $percentile% қатарындасыз!';
  }

  @override
  String get wrappedPercentileDesc => 'Кодекс оқырмандары арасында';

  @override
  String get wrappedLongestStreak => 'Ең ұзақ жолақ';

  @override
  String get wrappedLongestStreakDesc => 'қатарынан жазу күндері — тамаша!';

  @override
  String get quizTitle => 'Сіз қай кейіпкерсіз?';

  @override
  String get quizDesc => 'Тұлға викторинасын алыңыз!';

  @override
  String get quizYouAre => 'Сіз...';

  @override
  String quizShareText(String name) {
    return 'Мен $name алдым! Сіз қай кейіпкерсіз? #Кодекс';
  }

  @override
  String get quizChatBtn => 'Чат';

  @override
  String get quoteStudioTitle => 'Дәйексөз картасы';

  @override
  String get quoteStudioShareBtn => 'Бөлісу';

  @override
  String get quoteCardTitle => 'Дәйексөз картасы';

  @override
  String get quoteShare => 'Бөлісу';

  @override
  String get challengesTitle => 'Оқу қиындықтары';

  @override
  String get challengesEmpty => 'Әлі қойылған мақсаттар жоқ';

  @override
  String get challengesEmptyDesc =>
      'Мотивацияңызды арттыру үшін оқу мақсаттарын қойыңыз!';

  @override
  String get challengesAddGoal => 'Мақсат қосу';

  @override
  String get challengesPickGoal => 'Мақсатты таңдаңыз';

  @override
  String get challengesSetTarget => 'Мақсатыңызды қойыңыз';

  @override
  String challengesGoalSet(int target) {
    return 'Қойылған мақсат: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Оқу мақсаты';
  }

  @override
  String get challengeGenreExplorer => 'Жанр зерттеушісі';

  @override
  String get challengeNewAuthors => 'Жаңа автордың ашылуы';

  @override
  String get challengeReadingMarathon => 'Оқу марафоны';

  @override
  String get challengeChapterHunter => 'Бөлім аңшысы';

  @override
  String get streakTitle => 'Жазу сызығы';

  @override
  String get streakDaysInRow => 'күн қатарынан';

  @override
  String streakLongest(int days) {
    return 'Ең ұзақ: $days күн';
  }

  @override
  String get streakCalendar => 'Күнтізбе жазу';

  @override
  String get streakDailyGoal => 'Күнделікті мақсат';

  @override
  String get streakRecordStreak => 'Рекордтық жолақ';

  @override
  String get streakFreezing => 'Стрейк қатып тұр!';

  @override
  String get streakFreezingDesc =>
      'Сен бүгін жазбадың. Өз жолыңызды 10 тиынға құтқарыңыз!';

  @override
  String get streakRescue => 'Құтқару';

  @override
  String get streakRescued => 'Стрейк құтқарылды! 🔥';

  @override
  String get streakNotEnoughCoins => 'Тиындар жеткіліксіз';

  @override
  String get streakLessLabel => 'Аз';

  @override
  String get streakMoreLabel => 'Көбірек';

  @override
  String get streakWords => 'Сөздер';

  @override
  String get bookClubTitle => 'Кітап клубтары';

  @override
  String get bookClubDiscover => 'Ашу';

  @override
  String get bookClubMine => 'Менің клубтарым';

  @override
  String get bookClubCreate => 'Клуб құру';

  @override
  String get bookClubJoin => 'Қосылыңыз';

  @override
  String get bookClubJoined => 'Клубқа қосылды! 🎉';

  @override
  String get bookClubCreated => 'Клуб құрылды! 🎉';

  @override
  String get bookClubNoClubs => 'Әлі клубтар жоқ. Біріншісін жасаңыз!';

  @override
  String get bookClubNoJoined => 'Сіз әлі ешбір клубқа қосылған жоқсыз';

  @override
  String get bookClubName => 'Клуб атауы';

  @override
  String get bookClubDescription => 'Сипаттама';

  @override
  String get bookClubStoryId => 'Story ID (қосымша)';

  @override
  String bookClubMembers(int count) {
    return '$count мүшелері';
  }

  @override
  String get liveReadingTitle => 'Тікелей оқу';

  @override
  String get liveLabel => 'ТІКЕЛЕЙ ЭФИР';

  @override
  String get liveListeners => 'тыңдаушылар';

  @override
  String get liveYouAreReading => 'Сіз оқып жатырсыз';

  @override
  String get liveYouAreListening => 'Тыңдау';

  @override
  String get liveReading => 'Сіз оқып жатырсыз';

  @override
  String get liveListening => 'Тыңдау';

  @override
  String get liveWriteMsg => 'Хабарлама жазу...';

  @override
  String get liveChatHint => 'Хабарды теріңіз...';

  @override
  String get liveSessionEnded => 'Сеанс аяқталды';

  @override
  String get betaReaderTitle => 'Бета оқу бағдарламаларын таңдаңыз';

  @override
  String get betaReaderInfo =>
      'Таңдалған оқырмандар тарау жарияланғанға дейін оқып, түсініктеме бере алады. Сіз 5 адамға дейін таңдай аласыз.';

  @override
  String betaReaderSend(int count) {
    return 'Жіберу ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return '$count бета оқырмандарына жіберілді! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Жазылушылар табылмады';

  @override
  String get betaInviteTitle => '📝 Бета оқуға шақыру';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Сізді \"$storyTitle\" — $storyTitle жарияланғанға дейін оқуға шақырды!';
  }

  @override
  String get marathonTitle => 'Жазу марафоны';

  @override
  String get marathonStyle => 'NaNoWriMo стилі';

  @override
  String get marathonActiveEvents => 'Белсенді оқиғалар';

  @override
  String get marathonLeaderboard => '🏆 Көшбасшылар тақтасы';

  @override
  String get marathonNoEvents => 'Дәл қазір белсенді іс-шаралар жоқ';

  @override
  String get marathonComingSoon => 'Қараша айында үлкен марафон басталады!';

  @override
  String get marathonJoin => 'Қосылыңыз';

  @override
  String marathonTargetWords(int target) {
    return 'Мақсат: $target сөздер';
  }

  @override
  String get marathonJoined => 'Сіз марафонға қосылдыңыз! ✍️';

  @override
  String get marathonWords => 'сөздер';

  @override
  String marathonTarget(int count) {
    return 'Мақсат: $count сөздер';
  }

  @override
  String marathonWordCount(int count) {
    return '$count сөздер';
  }

  @override
  String get giftChapterTitle => '🎁 Эпизод сыйлығы!';

  @override
  String get giftChapterPrice => '5 монета үшін';

  @override
  String get giftSearchUser => 'Пайдаланушыны іздеу...';

  @override
  String get giftSendBtn => 'Жіберіңіз 🎁';

  @override
  String get giftNotEnoughCoins => 'Тиындар жеткіліксіз';

  @override
  String get giftAlreadyOwned => 'Бұл пайдаланушы бұрыннан осы тарауға ие';

  @override
  String get giftNotifTitle => '🎁 Бөлім сыйлығы!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender сізге \"$sender\" тарауын сыйға тартты!';
  }

  @override
  String get audioComments => 'Аудио пікірлер';

  @override
  String get audioCommentsRecord => 'Жазба';

  @override
  String get audioCommentsStop => 'Тоқта';

  @override
  String get audioCommentsEmpty =>
      'Әлі аудио пікірлер жоқ. Бірінші болыңыз! 🎙️';

  @override
  String get audioCommentAdded => 'Аудио түсініктеме қосылды!';

  @override
  String get spoilerLabel => '⚠️ Спойлер — көрсету үшін түртіңіз';

  @override
  String purchaseBuyAll(int price) {
    return 'Барлығын сатып алу ($price монеталар)';
  }

  @override
  String get purchaseBuyAllDesc => 'Барлық тарауларды бірден ашыңыз';

  @override
  String get purchaseBuyAllTitle => 'Барлық тарауларды сатып алыңыз';

  @override
  String purchaseBuyAllConfirm(int price) {
    return '$price монеталарының барлық тарауларының құлпын ашу керек пе? (20% жеңілдік!)';
  }

  @override
  String get purchaseBuyBtn => 'САТЫП АЛУ';

  @override
  String get purchaseSuccess => 'Барлық тараулардың құлпы ашылды! 🎉';

  @override
  String get pdfExportTitle => 'PDF ретінде жүктеп алыңыз';

  @override
  String get pdfExportDesc => 'Сюжетті желіден тыс оқыңыз';

  @override
  String get pdfGenerating => 'PDF жасалуда...';

  @override
  String get pdfGenerateError => 'PDF жасау мүмкін емес';

  @override
  String get voiceMappingTitle => 'Дауыстық карта';

  @override
  String get voiceMappingSave => 'Сақтау';

  @override
  String get voiceMappingInfo =>
      'Әр кейіпкер үшін басқа дауысты таңдаңыз. TTS оқу кезінде диалогтар картаға түсірілген дауыспен оқылады.';

  @override
  String get voiceMappingSaved => 'Дауыстық салыстырулар сақталды! 🎙️';

  @override
  String get voiceMappingNarrator => 'Баяндауыш';

  @override
  String get fanficLabel => 'Фанфик';

  @override
  String get fanficOriginalStory => 'Түпнұсқа оқиға';

  @override
  String get fanficBadge => 'ФАН-ФИКЦИЯ';

  @override
  String get fanficCreateLabel => 'Бұл фанфик пе?';

  @override
  String get fanficSelectOriginal => 'Түпнұсқа оқиғаны таңдаңыз';

  @override
  String get storyViews => 'Көрулер';

  @override
  String get storyLikes => 'Ұнатады';

  @override
  String get storyStatus => 'Күй';

  @override
  String get storyCompleted => 'Аяқталды';

  @override
  String get storyOngoing => 'Ағымдағы';

  @override
  String get storyCopyright => 'Авторлық құқық';

  @override
  String get storyAllRightsReserved => 'Барлық құқықтар қорғалған';

  @override
  String get storyTargetAudience => 'Мақсатты аудитория';

  @override
  String get storyGeneral => 'Жалпы';

  @override
  String storyChapter(int num) {
    return '$num тарау';
  }

  @override
  String get settingsLibrary => 'Кітапхана';

  @override
  String get editorPicksManagement => 'Редактор таңдауын басқару';

  @override
  String get editorPicksAddList => 'Тізім қосу';

  @override
  String get editorPicksCreateNew => 'Жаңа жасау';

  @override
  String get editorPicksShowOnHome => 'Үйде көрсету';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Бұл мүмкіндік өшірулі болғанда, таңдаулар басты бетте көрсетілмейді.';

  @override
  String get editorPicksNoneYet => 'Әзірге редактордың таңдауы жоқ';

  @override
  String get editorPicksGetStarted =>
      '«Тізім қосу» немесе «Жаңа жасау» арқылы бастау';

  @override
  String get editorPicksUntitled => 'Атаусыз';

  @override
  String get editorPicksUnknown => 'Белгісіз';

  @override
  String editorPicksStoryCount(int count) {
    return '$count әңгімелер';
  }

  @override
  String get editorPicksDeactivate => 'Өшіру';

  @override
  String get editorPicksActivate => 'Іске қосу';

  @override
  String get editorPicksChangePriority => 'Басымдылықты өзгерту';

  @override
  String get editorPicksEdit => 'Өңдеу';

  @override
  String get editorPicksDeleteLabel => 'Жою';

  @override
  String get editorPicksPriorityHint => 'Басымдық (жоғары = жоғары)';

  @override
  String get editorPicksCancel => 'БАС ТАРТУ';

  @override
  String get editorPicksSave => 'САҚТАУ';

  @override
  String get editorPicksDeleteTitle => 'Таңдауды жою';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" жойылады. Сіз сенімдісіз бе?';
  }

  @override
  String get editorPicksDeleteButton => 'ЖОЮ';

  @override
  String get editorPicksImportPublicLists => 'Жалпы тізімдерді импорттау';

  @override
  String get editorPicksNoPublicLists => 'Қоғамдық оқу тізімдері табылмады';

  @override
  String get editorPicksUnnamed => 'Аты жоқ';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator әңгімелер';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" редактордың таңдауына қосылды!';
  }

  @override
  String get editorPicksDefaultCurator => 'Codex редакторлары';

  @override
  String get editorPicksNewPickTitle => 'Жаңа редактор таңдауы';

  @override
  String get editorPicksTitleLabel => 'Тақырып';

  @override
  String get editorPicksTitleHint => 'Жаңбырлы күндерге...';

  @override
  String get editorPicksCuratorLabel => 'Редактор аты';

  @override
  String get editorPicksCoverUrlLabel => 'Мұқаба URL (міндетті емес)';

  @override
  String get editorPicksTagsLabel => 'Тегтер (үтірмен бөлінген)';

  @override
  String get editorPicksTagsHint => 'романтикалық, шытырман оқиғалы';

  @override
  String get editorPicksCreateButton => 'ЖАСАУ';

  @override
  String get editorPicksCreatedSuccess => 'Жаңа таңдау жасалды!';

  @override
  String get editorPicksEditTitle => 'Таңдауды өңдеу';

  @override
  String get editorPicksCoverUrlShort => 'Мұқаба URL мекенжайы';

  @override
  String get editorPicksTagsShortLabel => 'Тегтер (үтір)';

  @override
  String get editorPicksUpdateButton => 'ЖАҢАРТУ';

  @override
  String get editorPicksSectionTitle => 'Редактор таңдаулары';

  @override
  String get storyDnaTitle => 'Сіздің тарихыңыздың ДНҚ';

  @override
  String get storyDnaSubtitle => 'Сіздің оқу әдеттеріңіз';

  @override
  String get writerStories => 'Әңгімелер';

  @override
  String get writerReads => 'Оқиды';

  @override
  String get writerFollowers => 'Жазылушылар';

  @override
  String get searchInStories => 'Хикаялардан іздеу...';

  @override
  String get collaboratorsTab => 'Серіктестік';

  @override
  String get quickActions => 'Жылдам әрекеттер';

  @override
  String get previewAction => 'Алдын ала қарау';

  @override
  String get finishAction => 'Аяқтау';

  @override
  String get continueAction => 'Жалғастыру';

  @override
  String get mapTab => 'Карта';

  @override
  String get relationsTab => 'Қарым-қатынастар';

  @override
  String get detailedAnalysis => 'Егжей-тегжейлі талдау';

  @override
  String get analyticsSubtitle =>
      'Сюжетті орындауыңыз бен аудиторияңызды ашыңыз.';

  @override
  String get editMetadata => 'Метадеректерді өңдеу';

  @override
  String get markAsCompleted => 'Аяқталған деп белгілеңіз';

  @override
  String get markAsOngoing => 'Ағымдағы деп белгілеңіз';

  @override
  String get dangerZone => 'Қауіпті аймақ';

  @override
  String get deleteStoryPermanently => 'Сюжетті біржола жою';

  @override
  String get globalRanking => 'ЖАҢАЛЫҚ РЕЙТИНГ';

  @override
  String get newAudioChapterTitle => 'Жаңа аудио тарау';

  @override
  String get untitledStory => 'Атаусыз';

  @override
  String get anAuthor => 'Автор';

  @override
  String get tapToContinue => 'Жалғастыру үшін түртіңіз';

  @override
  String get deleteDraft => 'Жобаны жою';

  @override
  String get deleteDraftConfirm =>
      'Осы жобаны біржола жойғыңыз келетініне сенімдісіз бе?';

  @override
  String get deleteAction => 'Жою';

  @override
  String get analysisTab => 'Талдау';

  @override
  String get notEnoughChaptersForAnalysis =>
      'Талдау үшін тараулар жеткіліксіз.';

  @override
  String get engagementScore => 'Қатысу ұпайы';

  @override
  String get readingConsistency => 'Оқу жүйелілігі';

  @override
  String get chapterTransitionRate => 'тараудың өту жылдамдығы (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Жазылымды басқару';

  @override
  String get mySubscribers => 'Менің жазылушыларым';

  @override
  String get mySubscribersDesc => 'Жазылушыларыңызды қараңыз';

  @override
  String get appearance => 'Сыртқы түрі';

  @override
  String get mySubscriptionsTitle => 'Менің жазылымдарым';

  @override
  String get webVersionBeta => 'WEB НҰСҚАСЫ (BETA)';

  @override
  String get webServer => 'Веб-сервер';

  @override
  String webServerRunning(String url) {
    return 'Орындалуы: $url';
  }

  @override
  String get webServerDesc =>
      'Жұмыс үстелі браузерінен әңгімелеріңізді жазыңыз';

  @override
  String get addressCopied => 'Мекенжай алмасу буферіне көшірілді!';

  @override
  String get webVersionTitle => 'Codex веб-нұсқасы';

  @override
  String get betaLabel => 'БЕТА';

  @override
  String get webVersionDesc =>
      'Codex веб-нұсқасы қазір бета-нұсқада және белсенді әзірленуде. Бұл мүмкіндік қолданбаны пайдаланатын авторларға ғана қолжетімді.';

  @override
  String get whyWebVersion => 'Неліктен веб-нұсқа?';

  @override
  String get webFeature1 =>
      'Үлкен экранда ыңғайлы жазыңыз — әңгімелеріңізді әлдеқайда тиімді жазу үшін жұмыс үстелінің кең экраны мен толық пернетақтасын пайдаланыңыз.';

  @override
  String get webFeature2 =>
      'Жылдам синхрондау — телефонда немесе интернетте жазғанның бәрі басқа платформада бірден пайда болады.';

  @override
  String get webFeature3 =>
      'Кәсіби жазу тәжірибесі — кеңірек редактор, кеңейтілген құралдар тақтасы және жұмыс үстеліне бейімделген интерфейс арқылы авторлық тәжірибеңізді келесі деңгейге көтеріңіз.';

  @override
  String get connectionInfo => 'Қосылым ақпараты';

  @override
  String get connectionDesc =>
      'Жоғарыдағы мекенжайды компьютеріңіздің шолғышында ашыңыз. Телефон мен компьютер бір Wi-Fi желісінде болуы керек.';

  @override
  String get betaWarning =>
      'Кейбір мүмкіндіктер бета нұсқасы кезінде шектелуі мүмкін немесе күтпеген қателер орын алуы мүмкін. Ол 13 түрлі тілді қолдайды, бірақ аудармалар жетіспеуі мүмкін. Сіздің пікіріңіз біз үшін өте құнды.';

  @override
  String get okButton => 'Жарайды';

  @override
  String get themeTitle => 'Тақырып';

  @override
  String get themeLight => 'Жарық';

  @override
  String get themeDark => 'Қараңғы';

  @override
  String get themeSystem => 'Жүйе';

  @override
  String get chooseTheme => 'Тақырыпты таңдаңыз';

  @override
  String get followDeviceSetting => 'Құрылғы параметрін орындаңыз';

  @override
  String get brightTheme => 'Жарқын тақырып';

  @override
  String get darkThemeDesc => 'Қараңғы тақырып';

  @override
  String get wrappedTotalReadTime => 'Жалпы оқу уақыты';

  @override
  String get wrappedReadHoursDesc => 'сағаттар әңгімеге айналды';

  @override
  String get wrappedWordMarathon => 'Сөз марафоны';

  @override
  String get wrappedAuthorSoul => 'Автор Жан';

  @override
  String get wrappedWordsWrittenDesc => 'жазылған сөздер';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Жоғарғы $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Кодекс оқырмандары арасында';

  @override
  String wrappedStreakDays(int days) {
    return '$days күн';
  }

  @override
  String get wrappedStreakDesc => 'қатарынан жазды — керемет!';

  @override
  String get wrappedKeepExploring => 'Зерттеуді жалғастырыңыз!';

  @override
  String get challengeYearlyBooksDesc => 'Осы жылы қанша әңгіме оқисыз?';

  @override
  String get challengeMonthlyGenres => 'Жанр зерттеушісі';

  @override
  String get challengeMonthlyGenresDesc =>
      'Осы айда әртүрлі жанрдағы әңгімелерді оқыңыз';

  @override
  String get challengeNewAuthorsDesc => 'Осы жылы жаңа авторларды табыңыз';

  @override
  String get challengeReadingHours => 'Оқу марафоны';

  @override
  String get challengeReadingHoursDesc => 'Сіз биыл қанша сағат оқисыз?';

  @override
  String get challengeChaptersRead => 'Бөлім аңшысы';

  @override
  String get challengeChaptersReadDesc => 'Осы жылы қанша тарауды аяқтайсыз?';

  @override
  String get challengeTypeTitle1 => 'Жыл сайынғы оқу мақсаты';

  @override
  String get challengeTypeTitle2 => 'Жанр зерттеушісі';

  @override
  String get challengeTypeTitle3 => 'Жаңа автордың ашылуы';

  @override
  String get challengeTypeTitle4 => 'Оқу марафоны';

  @override
  String get challengeTypeTitle5 => 'Бөлім аңшысы';

  @override
  String get challengeTypeDesc1 => 'әңгімелерді оқу';

  @override
  String get challengeTypeDesc2 => 'түрлі жанрларды ашу';

  @override
  String get challengeTypeDesc3 => 'жаңа авторларды табу';

  @override
  String get challengeTypeDesc4 => 'оқу сағаттары';

  @override
  String get challengeTypeDesc5 => 'тарауларды аяқтау';

  @override
  String get bookClubNotStarted => 'Әлі басталған жоқ';

  @override
  String get bookClubDefaultName => 'Кітап клубы';

  @override
  String get bookClubWeek1 => '1-апта';

  @override
  String get challengeDefault => 'шақыру';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Терілуде...';

  @override
  String get startChatConversation =>
      'Әңгімені бастау үшін бірінші хабарды жіберіңіз.';

  @override
  String get chatBubblePost => 'Пост';

  @override
  String get chatBubblePostNotFound => 'Пост табылмады';

  @override
  String get chatBubbleAnonymous => 'Анонимді';

  @override
  String get chatBubbleStory => 'Әңгіме';

  @override
  String get chatBubbleRead => 'Оқы';

  @override
  String get errorLoadingContent => 'Мазмұнды жүктеу қатесі.';

  @override
  String get newLikeTitle => 'Жаңа лайк!';

  @override
  String chapterWithNumber(int number) {
    return '$number тарау';
  }

  @override
  String get nextChapter => 'КЕЛЕСІ ТАРАУ';

  @override
  String get prevChapter => 'Алдыңғы тарау';

  @override
  String get shareSelectedText => 'Таңдалған мәтінді бөлісу';

  @override
  String get selectTextFirst => 'Алдымен мәтінді таңдаңыз';

  @override
  String get shareAsDiscussionDescription =>
      'Талқылауларда жазба ретінде бөлісіңіз';

  @override
  String get shareStoryToFriendDescription =>
      'Сюжетті хабарлама ретінде жіберіңіз';

  @override
  String get selectTextToShare => 'Бөлісетін мәтінді таңдаңыз';

  @override
  String get autoArrange => 'Автоматты реттеу';

  @override
  String get factionPowerInfluence => 'Күш және әсер ету мәндері';

  @override
  String get factionPower => 'Қуат';

  @override
  String get factionInfluence => 'Әсер ету';

  @override
  String get factionLeader => 'Фракция жетекшісі';

  @override
  String get factionLeaderRole => 'Көшбасшы';

  @override
  String get factionNoLeaderSelected => 'Ешбір көшбасшы таңдалмады';

  @override
  String get factionNoLeader => 'Көшбасшы жоқ';

  @override
  String get factionNoMembers => 'Бұл фракцияда әлі бірде-бір мүше жоқ.';

  @override
  String factionPowerPercent(String value) {
    return 'Фракция қуаты: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Әсері: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Жетекші: $name';
  }

  @override
  String get factionPowerLabel => 'Қуат';

  @override
  String get factionInfluenceLabel => 'Әсер ету';

  @override
  String get timelineDateLabel => 'Күні/Уақыты';

  @override
  String get mapLoadError => 'Картаны жүктеу мүмкін емес (CORS / желі)';

  @override
  String get mapCartographyPanel => 'КАРТОГРАФИЯ ПАНЕЛІ';

  @override
  String get mapAllLocations => 'Барлық орындар';

  @override
  String get mapNoLocationsFound => 'Орындар табылмады.';

  @override
  String get mapPinLocationType => 'Орын түрі';

  @override
  String get mapPinDefault => 'Стандартты нүкте';

  @override
  String get mapPinCastle => 'Қамал / Бекініс';

  @override
  String get mapPinCity => 'Қала / Елді мекен';

  @override
  String get mapPinForest => 'Орман / Аймақ';

  @override
  String get mapPinDungeon => 'Зидан / Жертөле';

  @override
  String get mapPinTemple => 'Ғибадатхана / Қасиетті аймақ';

  @override
  String get relationTreeView => 'Отбасылық ағаш';

  @override
  String get relationNetworkView => 'Қатынас желісі';

  @override
  String generationLevel(int level) {
    return '$level буыны';
  }

  @override
  String get spouse => 'Жұбайы';

  @override
  String get siblings => 'Ағайындылар';

  @override
  String get descendants => 'Ұрпақтары';

  @override
  String get ancestors => 'Ата-бабалар';

  @override
  String get familyTreeTab => 'Отбасылық ағаш';

  @override
  String get moreFamilyTrees => 'Көбірек';

  @override
  String get createFamilyTree => 'Отбасылық ағаш құру';

  @override
  String get familyTreeName => 'Тегі';

  @override
  String get familyTreeNameHint => 'мысалы Кроули отбасы';

  @override
  String get addFamilyMember => 'Мүше қосу';

  @override
  String get editFamilyMember => 'Мүшені өңдеу';

  @override
  String get memberName => 'Аты';

  @override
  String get memberNameHint => 'Адамның атын енгізіңіз';

  @override
  String get relatedTo => 'қатысты';

  @override
  String get relationLabelTitle => 'Қарым-қатынас';

  @override
  String get relationLabelHint => 'мысалы Ұлы, қызы, жұбайы, немересі...';

  @override
  String get familyFounder => 'Отбасының негізін қалаушы';

  @override
  String get noFamilyTreesYet => 'Отбасылық ағаштар әлі жасалмаған.';

  @override
  String get noMembersYet =>
      'Бұл ағашта әлі мүшелер жоқ.\nҚұрылтайшыны қосу арқылы бастаңыз.';

  @override
  String get deleteFamilyTree => 'Отбасылық ағашты жою';

  @override
  String get deleteMember => 'Мүшені жою';

  @override
  String get familyTreeDeleteConfirm =>
      'Осы отбасылық ағашты және оның барлық мүшелерін шынымен жойғыңыз келе ме?';

  @override
  String get memberDeleteConfirm => 'Осы мүшені шынымен жойғыңыз келе ме?';

  @override
  String get familyTreeCreated => 'Отбасылық ағаш құрылды.';

  @override
  String get selectNone => 'Ешбір (түбір ата)';

  @override
  String get founderLabel => 'негізін қалаушы';

  @override
  String get swipeUpDiscover => 'Ашу үшін жоғары сырғытыңыз';

  @override
  String get postSaved => 'Пост сақталды!';

  @override
  String get postUnsaved => 'Жазба сақталғандардан жойылды.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Күнделікті солға сырғыту: $count';
  }

  @override
  String get matchEveryone => 'Барлығы';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Ортақ қызығушылық: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Ортақ көркем әдебиет дәмі ✍️';

  @override
  String get authorCompatibility => 'Авторлық үйлесімділік ✨';

  @override
  String get itsAMatch => 'БҰЛ матч! 🎉';

  @override
  String get icebreakerPrompt =>
      'Мұзжарғыш: Олардан сұра:\n«Жазу кезінде сізді не шабыттандырады?» ✍️';

  @override
  String get addBook => 'Кітап қосу';

  @override
  String get matchProfilePreviewReason => 'Профильді алдын ала қарау ✨';

  @override
  String get profileDefaultName => 'Аты';

  @override
  String get genrePsychology => 'Психология';

  @override
  String get genrePersonalGrowth => 'Жеке өсу';

  @override
  String get focusModeTitle => 'Фокус режимі (Pomodoro)';

  @override
  String get focusModeTooltip => 'Фокус режимі (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Оқу уақытын белгілеңіз және назарыңызды аударыңыз. Уақыт біткенде 25 XP аласыз!';

  @override
  String get focusModeComplete =>
      'Фокус режимін сәтті аяқтадыңыз! Сіз 25 XP жинадыңыз.';

  @override
  String get focusModeCongrats => 'Құттықтаймыз!';

  @override
  String get focusModeClose => 'Жабу';

  @override
  String get focusModePause => 'Кідірту';

  @override
  String get focusModeResume => 'Резюме';

  @override
  String get focusModeStop => 'Тоқта';

  @override
  String get focusModeTestLabel => '10 сек (сынақ режимі)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Мин';
  }

  @override
  String get messagesTab => 'Хабарламалар';

  @override
  String get newDiscussion => 'ЖАҢА ТАЛҚЫУ';

  @override
  String get filters => 'СҮЗГІЛЕР';

  @override
  String get allPosts => 'Барлық хабарламалар';

  @override
  String get popularTopics => 'Танымал тақырыптар';

  @override
  String get myPosts => 'Менің жазбаларым';

  @override
  String get communityFeed => 'Қауымдастық арнасы';

  @override
  String get searchDiscussionsHint => 'Талқылауларды іздеу...';

  @override
  String get popupAnnouncements => 'Қалқымалы хабарландырулар';

  @override
  String get popupAnnouncementsDesc =>
      'Қолданба мен вебті іске қосу кезінде пайдаланушыларға көрсетілетін реттелетін хабарландыру қалқымалы терезелерін басқарыңыз.';

  @override
  String get newPopupAnnouncement => 'Жаңа қалқымалы терезе хабарландыруы';

  @override
  String get editPopupAnnouncement => 'Хабарландыруды өңдеу';

  @override
  String get popupTitle => 'Хабарландыру тақырыбы';

  @override
  String get popupMessage => 'Хабарландыру хабарламасы';

  @override
  String get popupImageUrl => 'Баннер суретінің URL мекенжайы (қосымша)';

  @override
  String get popupButtonText => 'Түйме мәтіні';

  @override
  String get popupActionUrl => 'Әрекет сілтемесі (URL - қосымша)';

  @override
  String get popupActiveDays => 'Ұзақтығын көрсету';

  @override
  String get popupPlatform => 'Мақсатты платформа';

  @override
  String get popupAllPlatforms => 'Барлық платформалар';

  @override
  String get popupOnlyMobile => 'Тек ұялы';

  @override
  String get popupOnlyWeb => 'Тек веб';

  @override
  String get popupPublishNow => 'Қазір жариялау';

  @override
  String get popupAutoTranslateAll => 'Барлық тілдерге аудару';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ 13 тілге сәтті автоматты түрде аударылды! Қарау үшін қойындыларды тексеріңіз.';

  @override
  String get popupPreview => 'Алдын ала қарау';

  @override
  String get popupPreviewMode => 'Алдын ала қарау режимі (әкімші сынағы)';

  @override
  String get popupStatistics => 'Статистика';

  @override
  String get popupViews => 'Көрулер';

  @override
  String get popupClicks => 'Басулар';

  @override
  String get popupCtr => 'Басу жылдамдығы (CTR)';

  @override
  String get popupRemainingDays => 'Қалған ұзақтығы';

  @override
  String get popupUnlimited => 'Шексіз / Шексіз';

  @override
  String get popupResetStats => 'Статистиканы қалпына келтіру';

  @override
  String get popupDeleteConfirm =>
      'Бұл хабарландыруды шынымен жойғыңыз келе ме?';

  @override
  String get popupResetStatsConfirm =>
      'Статистикалық есептегіштерді қалпына келтіргіңіз келетініне сенімдісіз бе?';

  @override
  String get popupNoAnnouncements =>
      'Қалқымалы хабарландырулар әлі қосылмаған.';

  @override
  String get popupInspectNow => 'Қазір тексеріңіз';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Авторға жазылу және премиум мазмұнға қол жеткізу үшін Codex мобильді қолданбасын пайдаланыңыз.';

  @override
  String get subscriptionRequiredNotice =>
      'Жазылым қолданбасы мақұлданбаған немесе белсенді емес.';

  @override
  String get directMessages => 'Тікелей хабарламалар';

  @override
  String get selectChatToStart =>
      'Сөйлесуді бастау үшін тізімнен сөйлесуді таңдаңыз.';

  @override
  String get searchChats => 'Чаттарды немесе пайдаланушыларды іздеу...';

  @override
  String get typeYourMessage => 'Хабарды теріңіз...';

  @override
  String get onlineNow => 'Онлайн';

  @override
  String get adminPortal => 'Codex әкімші порталы';

  @override
  String get adminPortalSubtitle =>
      'Толық жүйе, мазмұн және пайдаланушыны басқару орталығы';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Story жою';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Ол пайдаланушылардың құрылғы тіліне сәйкес эмодзи гүлдері туралы хабарландыруларды жібереді.';

  @override
  String get profilBasariylaTamamlandi => 'Профиль сәтті аяқталды!';

  @override
  String get yetkisizErisim => '⛔ РҰҚСАТСЫЗ ҚОСУ';

  @override
  String get yeniHikayeBaslat => 'Жаңа оқиғаны бастау';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Профильдің жоғарғы жағында пайда болатын үлкен сурет. Ұсынылған: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Пайдаланушыны санау үшін хабарландыру жіберілді!';

  @override
  String get buHikayeYetiskinIcerik =>
      'Бұл әңгіме ересектерге арналған мазмұнды қамтиды.';

  @override
  String get gider => 'ШЫҒЫНДАР';

  @override
  String get dugumKaydedildi => 'Түйін сақталады.';

  @override
  String get str1Bolum => '1 эпизод';

  @override
  String get yeniBolumYaz => 'Жаңа тарау жазу';

  @override
  String get hikayeYayinlansinMi => 'Сюжетті жариялау керек пе?';

  @override
  String get kanalBulunamadi => 'Арна табылмады.';

  @override
  String get str7Gun1Hafta => '7 күн (1 апта)';

  @override
  String get hataNexterror => 'Қате: келесі.қате';

  @override
  String get paraKazanmaSatinAlma => 'Ақша табу, сатып алу және жауапкершілік';

  @override
  String get istatistiklerSifirlandi => 'Статистика қалпына келтірілді.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Пікірлер әлі жоқ.\\nБірінші болып пікір қалдырыңыз!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Hands Free Smart Scrolling';

  @override
  String get bolumBasligiYazin => 'Бөлім тақырыбын жазыңыз...';

  @override
  String get hikayeyiSil1 => 'ОҚИҒАНЫ ЖОЮ';

  @override
  String get bosBolumEkle => 'Бос бөлімді қосыңыз';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Сіз өзіңіздің тарихыңызға сыйлық жібере алмайсыз!';

  @override
  String get ortalamaOkumaSuresi => 'ОРТАША ОҚУ УАҚЫТЫ';

  @override
  String get kapakFotografiGuncellendi => 'Мұқаба суреті жаңартылды!';

  @override
  String get buHikayeIcinHediye =>
      'Сыйлық жіберу мүмкіндігі бұл оқиға үшін белсенді емес.';

  @override
  String get henuzTartismaBulunmuyor => 'Әзірге талқылаулар жоқ.';

  @override
  String get girisYapmalisiniz => 'Жүйеге кіруіңіз керек.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Сиқыршы сіздің шытырман оқиғаңызды дайындады!';

  @override
  String get magazaUrunIdSku => 'Дүкен өнімінің идентификаторы (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'БАРЛЫҚ ПАЙДАЛАНУШЫЛАРҒА ХАБАРЛАМА ЖІБЕРІҢІЗ';

  @override
  String get bolumleriYonet => 'Бөлімдерді басқару';

  @override
  String get girisYapmanizGerekiyor => 'Жүйеге кіруіңіз керек';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Түйіндерді қосқанда жол картасы автоматты түрде жасалады.';

  @override
  String get islemYapiliyor => 'Транзакция орындалуда...';

  @override
  String get ulkeDagilimi => '🌍 ЕЛ БОЙЫНША ТАРАУ';

  @override
  String get tarihformatdatedata => 'КҮН: _formatDate(деректер[';

  @override
  String get metinKopyalandi => 'Мәтін көшірілді';

  @override
  String get secenekI1Orn => 'i + 1 опция (Мысалы: солға жылжыту)';

  @override
  String get profilFotografi => 'Профиль фотосы';

  @override
  String get sonGuncellenen => 'Соңғы жаңартылған';

  @override
  String get sesDosyasiBasariylaYuklendi => 'Аудио файл сәтті жүктеп салынды.';

  @override
  String get buyut => 'үлкейту';

  @override
  String get hikayeBasariylaSilindi => 'Әңгіме сәтті жойылды.';

  @override
  String get henuzKullaniciDilVerisi =>
      'Әзірге пайдаланушы тілінің деректері жоқ.';

  @override
  String get codexYoneticiKonsolu => 'Codex Admin Console';

  @override
  String get str30Gun1Ay => '30 күн (1 ай)';

  @override
  String get sesEsleme => 'Дауысты сәйкестендіру';

  @override
  String get pleaseSelectAChannel => 'Арна кескінін таңдаңыз';

  @override
  String get coinMiktari => 'MOINA SOMA';

  @override
  String get siralamayiGuncelle => 'Рейтингті жаңарту';

  @override
  String get str2026CodexTumHaklari =>
      '© 2026 Кодекс. Барлық құқықтар қорғалған.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Сіздің дауысыңыз сәтті тіркелді! Әңгіменің тағдыры анықталу үстінде.';

  @override
  String get gelir => 'ТАБЫС';

  @override
  String get birMesajYazinGondermek =>
      'Хабарды теріңіз... (Жіберу үшін Enter, жаңа жол үшін Shift+Enter)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Тіркелгі қауіпсіздігін және пайдаланушы теңшелімдерін басқарыңыз.';

  @override
  String get profilFotografiGuncellendi => 'Профиль суреті жаңартылды!';

  @override
  String get profiliGor => 'Профильді қараңыз';

  @override
  String get gelismisOzellikler => 'ҚОСЫМША МҮМКІНДІКТЕР';

  @override
  String get sekmeBulunamadi => 'Қойынды табылмады';

  @override
  String get appleGirisHatasiE => 'Apple жүйесіне кіру қатесі: e';

  @override
  String get profiliGoruntule => 'Профильді қарау';

  @override
  String get detayIcinTikla => 'Толық ақпарат алу үшін басыңыз';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Барлық пайдаланушылар үшін AI мүмкіндіктерін қосыңыз/өшіріңіз.';

  @override
  String get str1BuradanBasla => '1. ОСЫ ЖЕРДЕ БАСТАҢЫЗ';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Тіркелгіңізден шынымен шыққыңыз келе ме?';

  @override
  String get ornekAlintiEkle => '🎲 Дәйексөз үлгісін қосыңыз';

  @override
  String get str3Gun => '3 күн';

  @override
  String get hikayeDallanmaHaritasi => 'Сюжетті тармақтау картасы';

  @override
  String get enCokOkunan10 => 'Ең көп оқылған 10 әңгіме';

  @override
  String get yazarVeyaKullaniciAra => 'Авторды немесе пайдаланушыны іздеу...';

  @override
  String get buyuMaceraOkulVe =>
      'Сиқыр, шытырман оқиға, мектеп және иммерсивті ғаламдар';

  @override
  String get ornCodex32Buyuk => 'Мысалы: Codex 3.2 Негізгі жаңарту!';

  @override
  String get yeniBolumOlusturVe => 'Жаңа бөлімді жасаңыз және орнатыңыз';

  @override
  String get otomatikTaslakOlusturur => 'Нобайларды автоматты түрде жасайды';

  @override
  String get yorumunuzuYazin => 'Пікіріңізді жазыңыз...';

  @override
  String get lutfenBirHikayeSecin => 'Әңгімені таңдаңыз.';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'Ақылы әңгіме ретінде жариялау';

  @override
  String get degistir => 'Өзгерту';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Хабарландыру [selectedLanguage] тілдеріндегі пайдаланушыларды санау үшін жіберілді!';

  @override
  String get oynatilacakDosyaBulunamadi => 'Ойнату үшін файлдар табылмады';

  @override
  String get yoneticiPaneliniAc => 'Әкімші тақтасын ашыңыз';

  @override
  String get siralama => 'Аранжировка';

  @override
  String get henuzMesajinizYok => 'Сізде әлі хабар жоқ';

  @override
  String get str10801620Onerilir => '1080×1620 ұсынылады';

  @override
  String get okumaHizi => 'Оқу жылдамдығы';

  @override
  String get lutfenEnAzBir =>
      'Тақырып пен хабарландыру мәтінін кем дегенде бір тілде толтырыңыз.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Анықтамалық сілтеме (URL - барлық тілдерге ортақ)';

  @override
  String get str14Gun2Hafta => '14 күн (2 апта)';

  @override
  String get str10Bolum => '10 эпизод';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'Әзірге гендерлік деректер жоқ.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Платформа ережелері, пайдалану шарттары және құпиялылық саясаты.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Әңгімелеріңіз бен пікірлеріңізде пайда болатын дөңгелек аватар.';

  @override
  String get sehirDagilimi => '🏙️ ҚАЛА БӨЛІМІ';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Барлық пайдаланушыларға хабарландыру жібереді.';

  @override
  String get tumHayaletVerileriSiler =>
      'Барлық елес деректерді жояды және есептегіштерді нақты деректермен синхрондайды.';

  @override
  String get altin => 'Алтын';

  @override
  String get enCokBegenilen => 'Ең ұнаған';

  @override
  String get magazaUrunId => 'ДҮКЕН ӨНІМДЕРІ';

  @override
  String get enFazla2Secenek => 'Ең көбі 2 опция';

  @override
  String get kisaBirAltNot =>
      'Қысқаша түсіндірме немесе контекст қосуға болады.';

  @override
  String get kapakResmiSec => 'Мұқаба суретін таңдаңыз';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Пайдаланушыларға көрсетілетін хабарландыру мәтіні...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Бұл бөлімді шынымен жойғыңыз келе ме? Бұл әрекетті қайтару мүмкін емес.';

  @override
  String get nasilYapilir => 'Қалай?';

  @override
  String get dileOzelBildirim => 'ТІЛДІ АРНАЙЫ ЕСКЕРТПЕ';

  @override
  String get fotografYuklenemediE => 'Фотосурет жүктелмеді: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Жаңа бөлім жасалды және байланыстырылды: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Арнаға әлі хабар жіберілген жоқ.';

  @override
  String get ozelBirArkaPlan =>
      'Арнаулы фондық фотосуретті жүктеп салыңыз немесе түс градиенттерін реттеңіз.';

  @override
  String get yeniDuyuru => 'ЖАҢА ХАБАРЛАНДЫРУ';

  @override
  String get str90Gun3Ay => '90 күн (3 ай)';

  @override
  String get duyuruSilindi => 'Хабарландыру жойылды.';

  @override
  String get hataSnapshoterror => 'Қате: snapshot.error';

  @override
  String get yorumGonderilemedi => 'Пікір жіберу мүмкін емес.';

  @override
  String get duyuruyuSil => 'Хабарландыруды жою';

  @override
  String get buHikayeyeIlkYorumu =>
      'Осы оқиғаға бірінші болып пікір қалдырыңыз!';

  @override
  String get ilkBolumuYaz => 'Бірінші тарауды жаз';

  @override
  String get gelismisDuzenleyici => 'Жетілдірілген редактор';

  @override
  String get bildirimIcerigi => 'Хабарландыру мазмұны';

  @override
  String get bolumBasligi => 'Бөлім атауы...';

  @override
  String get buHikayeninTelifHaklari =>
      'Бұл оқиғаның авторлық құқығы маған тиесілі.';

  @override
  String get coinMiktari1 => 'Монеталар сомасы';

  @override
  String get sesEslemeleriKaydedildi => 'Дауыстық сәйкестіктер жазылды!';

  @override
  String get str3YazarNotuAciklama =>
      '3. Автордың ескертуі / Сипаттама (міндетті емес)';

  @override
  String get kirpBaslangic => 'Кесуді бастау';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Жұмыстарыңыздан ақша табыңыз, авторлық мәртебеңізді арттырыңыз және іс-шараларға қатысыңыз.';

  @override
  String get enCokOkunan => 'Ең көп оқылған';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Көптілді қалқымалы хабарландыру сәтті жарияланды!';

  @override
  String get sesliOkumaTts => 'Дауысты оқу (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (currencySym)';

  @override
  String get onizleTest => 'Алдын ала қарау (сынақ)';

  @override
  String get ceviriHatasiE => 'Аударма қатесі: e';

  @override
  String get hataE => 'Қате: e';

  @override
  String get sesDosyasiSecilirkenHata => 'Аудио файлды таңдау қатесі: e';

  @override
  String get konumAlinamadiE => 'Орынды алу мүмкін болмады: e';

  @override
  String get kayitSirasiVerileriniOnarir => 'Жөндеу реті деректерін сақтайды.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Барлық пайдаланушыларға сәтті жеткізілді.';

  @override
  String get anaSayfayaDon => 'Басты бетке оралу';

  @override
  String get yeniSohbetBaslat => 'Жаңа чатты бастау';

  @override
  String get satis => 'САТУ';

  @override
  String get vazgec => 'Болдырмау';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Оқырмандардың назарын аударатын өткір сөйлем немесе дәйексөз жазыңыз.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Жарнамасыз тәжірибе, эксклюзивті эпизодтар және т.б. алу үшін жаңартыңыз.';

  @override
  String get koleksiyonAdi => 'Жинақ атауы...';

  @override
  String get yeniYorum => 'Жаңа түсініктеме';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Сіздің тарихыңыз оқырмандарға көрінетін болады. Жалғастырғыңыз келе ме?';

  @override
  String get kucult => 'азайту';

  @override
  String get sistemOnarildiResult => '✅ Жүйе жөнделді: нәтиже[';

  @override
  String get topluSistemMesaji => 'Жаппай жүйелік хабар';

  @override
  String get str365Gun1Yil => '365 күн (1 жыл)';

  @override
  String get burasiHenuzBaglanmadi => 'Бұл орын әлі қосылмаған!';

  @override
  String get dileOzelTopluBildirim => 'Тілге қатысты жаппай хабарландыру';

  @override
  String get mesajIcerigi => 'Хабарлама мазмұны';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Шебер дауысты актерлерден тыңдауға болатын эпизодтар';

  @override
  String get ayarlarYakindaEklenecek => 'Параметрлер жақында қосылады';

  @override
  String get simdiYukselt => 'ҚАЗІР ЖАҢАРТУ';

  @override
  String get yorumBegenisi => 'Пікір лайктар';

  @override
  String get oynatmaHatasiE => 'Ойнату қатесі: e';

  @override
  String get gorselAfisUrlIstege =>
      'Сурет/баннер URL мекенжайы (міндетті емес - жалпы)';

  @override
  String get hemenBaslayalim => 'Қазір бастайық!';

  @override
  String get gecersizGorselUrl => '⚠️ Сурет URL мекенжайы жарамсыз';

  @override
  String get ileri => 'Алға';

  @override
  String get gumus => 'Күміс';

  @override
  String get yazarlar => 'Авторлар';

  @override
  String get siteyeDon => 'Сайтқа оралу';

  @override
  String get destekYaniti => 'Қолдау жауабы';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'Табылған арнада баға ұсыныстарын бөлісіңіз';

  @override
  String get str1HikayeBaglantisiIstege => '1. Story сілтемесі (қосымша)';

  @override
  String get usernameStreakGunSeri =>
      '@username • 🔥 сериялық күндік серия • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Ай сайын автоматты түрде жаңартылады';

  @override
  String get ornIncele => 'Мысалы: шолу';

  @override
  String get yetiskinIcerik18 => 'Ересектерге арналған мазмұн (18+)';

  @override
  String get yorumunuzGonderildi => 'Пікіріңіз жіберілді!';

  @override
  String get baskaBirHikayedenIlham => 'Басқа оқиғадан шабыттанды';

  @override
  String get baslikVeIcerikBos => 'Тақырып пен мазмұн бос болмауы керек!';

  @override
  String get lutfenOnceBirDilde =>
      'Алдымен тақырып пен хабарламаны бір тілде жазыңыз, содан кейін автоматты түрде аударыңыз.';

  @override
  String get herkeseGonder => 'БАРЛЫҒЫНА ЖІБЕР';

  @override
  String get kapakFotografi => 'Мұқаба фотосы';

  @override
  String get cikar => 'ҚЫЗЫҚ';

  @override
  String get henuzYasVerisiBulunmuyor => 'Әзірге жас туралы деректер жоқ.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Тақырып (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => 'Дәйексөз немесе тизер мәтінін енгізіңіз.';

  @override
  String get mesajiniz => 'Сіздің хабарламаңыз...';

  @override
  String get hataOlustuE => 'Қате орын алды: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Хабарландырулар жіберілуде...';

  @override
  String get yalnizcaCodex => 'Тек кодекс';

  @override
  String get toplulugunEnCokOkudugu =>
      'Қоғамдастық ең көп оқитын және айтатын әңгімелер';

  @override
  String get ortakliktanCikar => 'Серіктестіктен шығу';

  @override
  String get bolumKaydedildi => 'Эпизод жазылды';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Жүйені басқару, модерация, қаржы және көрме құралдарына қол жеткізіңіз.';

  @override
  String get alintilandi => 'Дәйексөз келтірілді';

  @override
  String get dahaFazlaGor => 'Толығырақ көру';

  @override
  String get sihirbazlaBaslaGiris2 => 'Шеберден бастаңыз (Кіріспе + 2 соңы)';

  @override
  String get str1Gun => '1 күн';

  @override
  String get gorselGonder => 'Суретті жіберу';

  @override
  String get bekleyenAbonelikBasvurusuYok => 'ЖАЗЫЛУҒА КҮТІЛГЕН ӨТІНІШТЕР ЖОҚ.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Аудио әңгімелер мен әңгімелер';

  @override
  String get bolumSilindi => 'Бөлім жойылды';

  @override
  String get ornHarikaHaber => 'Мысалы: Керемет жаңалық! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Өз тарихыңызды егжей-тегжейлі айтып, оны әлеммен бөлісіңіз';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Өз оқиғаларыңызды ашыңыз, жазыңыз және бөлісіңіз.';

  @override
  String get hikayeyiGoruntule => 'Сюжетті көру';

  @override
  String get bildirimBasligi => 'Хабарландыру тақырыбы';

  @override
  String get ornYeniBolumYayinlandi =>
      'Мысалы: Жаңа эпизод шықты, қазір оқыңыз! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Қоғамның жаңа жарқыраған жазушылары';

  @override
  String get silinecek => 'Жойылады';

  @override
  String get buPaneleErismekIcin =>
      'Бұл панельге кіру үшін жүйеге кіруіңіз керек.';

  @override
  String get str2AlintiTeaserMetni => '2. Дәйексөз және тизер мәтіні';

  @override
  String get henuzAktifOkurVerisi => 'Әзірге белсенді оқырман деректері жоқ.';

  @override
  String get tirnakIcineAl => '❝ Оны тырнақшаға алыңыз';

  @override
  String get ornBolum4 => 'Мысалы: 4-тарау';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ Көптілді хабарландыру жаңартылды!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ Жаңартылған, жетіспейтін профильді жөндеген пайдаланушылар саны!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Ашылуын күткен жоғары ұпайлары бар жасырын інжу-маржандар';

  @override
  String get fiyat => 'БАҒА (\\)';

  @override
  String get kirpBitisSil => 'Кесу соңы (жою)';

  @override
  String get kapsamliSistemOnarimi => 'Жүйені кешенді жөндеу';

  @override
  String get romanVeyaOykuKurgusu => 'Роман немесе қысқа әңгіме жасаңыз';

  @override
  String get str4GorselDegradeTasarimi => '4. Визуалды және градиентті дизайн';

  @override
  String get henuzBolumEklenmemis => 'Ешқандай тараулар әлі қосылмаған.';

  @override
  String get lutfenBirAlintiVeya1 => 'Дәйексөз немесе тырнақша жазыңыз.';

  @override
  String get teaserPaylas => 'Тизермен бөлісу';

  @override
  String get monetizationAndResponsibilities =>
      'Ақша табу, сатып алу және жауапкершілік';

  @override
  String get voiceMappingsSaved => 'Дауыстық сәйкестіктер жазылды!';

  @override
  String get storyLinkOptional => '1. Story сілтемесі (қосымша)';

  @override
  String get quoteTeaserTextTitle => '2. Дәйексөз және тизер мәтіні';

  @override
  String get writeCatchySentenceOrQuote =>
      'Оқырмандардың назарын аударатын өткір сөйлем немесе дәйексөз жазыңыз.';

  @override
  String get authorNoteOptional =>
      '3. Автордың ескертуі / Сипаттама (міндетті емес)';

  @override
  String get addShortNoteOrContext =>
      'Қысқаша түсіндірме немесе контекст қосуға болады.';

  @override
  String get imageAndGradientDesign => '4. Визуалды және градиентті дизайн';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Арнаулы фондық фотосуретті жүктеп салыңыз немесе түс градиенттерін реттеңіз.';

  @override
  String get copyrightBelongsToMe =>
      'Бұл оқиғаның авторлық құқығы маған тиесілі.';

  @override
  String get matureContent18 => 'Ересектерге арналған мазмұн (18+)';

  @override
  String get storyContainsMatureContent =>
      'Бұл әңгіме ересектерге арналған мазмұнды қамтиды.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Сіз тек Кодексте оқи алатын эксклюзивті сериялар';

  @override
  String get mostReadAndDiscussedStories =>
      'Қоғамдастық ең көп оқитын және айтатын әңгімелер';

  @override
  String get top10ReadStories => 'Ең көп оқылған 10 әңгіме';

  @override
  String get audioStoriesAndNarrations => '🎙️ Аудио әңгімелер мен әңгімелер';

  @override
  String get episodesNarratedByMasters =>
      'Шебер дауысты актерлерден тыңдауға болатын эпизодтар';

  @override
  String get magicAdventureSchoolUniverses =>
      'Сиқыр, шытырман оқиға, мектеп және иммерсивті ғаламдар';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Қоғамның жаңа жарқыраған жазушылары';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Ашылуын күткен жоғары ұпайлары бар жасырын інжу-маржандар';

  @override
  String get manageAccountSecurityPreferences =>
      'Тіркелгі қауіпсіздігін және пайдаланушы теңшелімдерін басқарыңыз.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Жұмыстарыңыздан ақша табыңыз, авторлық мәртебеңізді арттырыңыз және іс-шараларға қатысыңыз.';

  @override
  String get platformRulesTermsPrivacy =>
      'Платформа ережелері, пайдалану шарттары және құпиялылық саясаты.';

  @override
  String get accessAdminToolsAndFinance =>
      'Жүйені басқару, модерация, қаржы және көрме құралдарына қол жеткізіңіз.';

  @override
  String get startNewStory => 'Жаңа оқиғаны бастау';

  @override
  String get createNovelOrStoryPlot => 'Роман немесе қысқа әңгіме жасаңыз';

  @override
  String get shareQuoteInExploreFeed =>
      'Табылған арнада баға ұсыныстарын бөлісіңіз';

  @override
  String get supportReply => 'Қолдау жауабы';

  @override
  String get invalidImageUrlWarning => '⚠️ Сурет URL мекенжайы жарамсыз';

  @override
  String get incomeHeader => 'ТАБЫС';

  @override
  String get expenseHeader => 'БАРДЫ';

  @override
  String get salesHeader => 'САТУ';

  @override
  String get bulkSystemMessage => 'Жаппай жүйелік хабар';

  @override
  String get sendsNotificationToAllUsers =>
      'Барлық пайдаланушыларға хабарландыру жібереді.';

  @override
  String get languageSpecificBulkNotification =>
      'Тілге қатысты жаппай хабарландыру';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Ол пайдаланушылардың құрылғы тіліне сәйкес эмодзи гүлдері туралы хабарландыруларды жібереді.';

  @override
  String get updateRankings => 'Рейтингті жаңарту';

  @override
  String get repairsRecordOrderData => 'Жөндеу реті деректерін сақтайды.';

  @override
  String get comprehensiveSystemRepair => 'Жүйені кешенді жөндеу';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Барлық елес деректерді жояды және есептегіштерді нақты деректермен синхрондайды.';

  @override
  String get coverPhotoLabel => 'Мұқаба фотосы';

  @override
  String get coverPhotoDesc =>
      'Профильдің жоғарғы жағында пайда болатын үлкен сурет. Ұсынылған: 1500x500px';

  @override
  String get profilePhotoLabel => 'Профиль фотосы';

  @override
  String get profilePhotoDesc =>
      'Әңгімелеріңіз бен пікірлеріңізде пайда болатын дөңгелек аватар.';

  @override
  String get silverTier => 'күміс';

  @override
  String get goldTier => 'алтын';

  @override
  String get payAction => 'ТӨЛЕ';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Бұл әрекетті қайтару мүмкін емес. Сіздің тарихыңыз, оның тараулары мен кейіпкерлері толығымен жойылды.';

  @override
  String get sendAction => 'ЖІБЕРУ';

  @override
  String get quotedLabel => 'Дәйексөз келтірілді';

  @override
  String get likesLabel => 'сияқты';

  @override
  String get commentLikesLabel => 'Пікір лайктар';

  @override
  String get newReplyLabel => 'Жаңа жауап';

  @override
  String get chaptersHeader => 'БӨЛІМДЕР';

  @override
  String get appearanceHeader => 'ҚАРАУ';

  @override
  String get libraryNav => 'кітапхана';

  @override
  String get evetOkumaEkraninda => 'Иә! Оқу экранында';

  @override
  String get epikDunyalar => 'Эпикалық әлемдер';

  @override
  String get kaldiginYerdenDevamEt => 'Қалған жерден жалғастырыңыз';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Уақыт елес болды; Біз сол елестің жетегінде кеткен екі жан едік.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Баға параметрлерін өңдеу үшін алдымен авторлық порталдан ақылы түпнұсқа жұмысты жариялауыңыз керек.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Сізге оны негізгі экраннан немесе жай ғана алу қажет болуы мүмкін';

  @override
  String get sifremiUnuttum => 'Құпия сөзімді ұмытып қалдыңыз ба?';

  @override
  String get kalbimeDanisirim => 'Жүрегіммен ақылдасамын';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World - бұл оқиға әлемін егжей-тегжейлі көрсетуге мүмкіндік беретін арнайы бөлім. Оның үш қойындысы бар:\\n\\n• Кейіпкерлер: әңгімедегі кейіпкерлердің профилі, сипаттамалары және қарым-қатынасы.\\n• Дүниежүзі және сөздік: оқиғаға тән терминдер, орындар және түсініктер.\\n• Хронология: оқиғадағы оқиғалардың хронологиялық реті.\\n\\nОқиға мәліметтері бетінде.';

  @override
  String get tartismaCodex => 'Талқылау - Кодекс';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount тарау';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Авторлық белгі қатесі: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'НӘТИЖЕЛІК МЕТРИКАЛАР';

  @override
  String get hikayeDiliniSecin => 'Әңгіме тілін таңдаңыз';

  @override
  String get maceraVeKesif => 'Шытырман оқиға және барлау';

  @override
  String get baglanmadi => 'Қосылмаған!';

  @override
  String get islemIptalEdildi => 'Транзакция тоқтатылды.';

  @override
  String get googlePlayStoreGuvenli => 'Google Play Store қауіпсіз төлемі';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Тіркелген пайдаланушы';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Аяқталу уақыты басынан бұрын болуы керек!';

  @override
  String get kuslar => 'құстар';

  @override
  String get ispanya => 'Испания';

  @override
  String get ctrOrani => 'CTR жылдамдығы';

  @override
  String get premium => 'Премиум\\';

  @override
  String get hizliGecildi => 'БҰЛ ТЕЗ БОЛДЫ';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return '$coinCost тиындарымен құлыпты ашыңыз';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Қосылды: $widget.currentEffects!.ұзындығы';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Фондық хабар өңдеушісі қатесі: $e';
  }

  @override
  String get topluAlimIndirimiTum =>
      'Жаппай сатып алуға жеңілдік (барлық кітап)';

  @override
  String get aytugCan => 'Айтұғ Жан';

  @override
  String get empatiVeSefkat => 'Эмпатия және жанашырлық';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Қаражат жеткіліксіз немесе қате орын алды.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Бұл бөлімді тек жазылушыларыңыз үшін жасаңыз.';

  @override
  String get codexCoinPackage => 'Codex монета пакеті';

  @override
  String get muzikZatenCaliyor => 'Музыка ойнап тұр.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Сату есептері';

  @override
  String get subscriptionpricecoins => 'subscriptionPriceCoins';

  @override
  String get goToProfileSettings =>
      'Түрік, ағылшын және басқа қолдау көрсетілетін тілдер арасында ауысу үшін Профиль > Параметрлер > Тіл тармағына өтіңіз.';

  @override
  String get hakkimizda => 'Біз туралы';

  @override
  String get kategori => 'Санат';

  @override
  String get guvendigimInsanlaraSorarim => 'Мен сенетін адамдардан сұраймын';

  @override
  String get kalpCarpintisi => 'Жүрек соғуы';

  @override
  String get sistemTemaAyarlari => 'Жүйе және тақырып параметрлері';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Жылдамдық';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Монеталар';
  }

  @override
  String get butonuylaErisebilirsiniz =>
      'Сіз оған түйме арқылы қол жеткізе аласыз.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Кіріс жәшігіңізде электрондық поштаны көрмесеңіз, **Спам** қалтасын тексеріңіз.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg бұрын';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Сіз шайқаста қай қаруды таңдар едіңіз?';

  @override
  String get insanSesiniOnPlana => 'Адамның дауысын алға шығарады';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'Алғашқы әңгімеңізді жасау үшін';

  @override
  String get aylikAbonelik => 'ай сайынғы жазылым';

  @override
  String get gonderiniYenidenPaylasti => '] жазбаңызды қайта бөлісті.';

  @override
  String get elaraYilmaz => 'Элара Йылмаз';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Танымал ағын қатесі: $e';
  }

  @override
  String get istatistiklerPerformans => 'Статистика және өнімділік';

  @override
  String get butonunuKullanin => 'түймешігін пайдаланыңыз.';

  @override
  String get morRuya => 'Күлгін арман';

  @override
  String get ruyalarindaNeGorursun => 'Түсіңізде не көресіз?';

  @override
  String get liderBenYonetirim => 'Көшбасшы - мен басқарамын';

  @override
  String get studyoYankisi => 'Studio Echo';

  @override
  String get yazarinMelekYatirimcisiOl => 'Автордың періште инвесторы болыңыз';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex монетасы сіздің шотыңызға ай сайын автоматты түрде түседі.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Хабарландыруларға жоғарғы жолақтағы қоңырау белгішесі арқылы қол жеткізе аласыз. Жаңа жазылушылар, эпизод ұнатулары, пікірлер және сәйкестіктер сияқты оқиғалар туралы хабарландырулар аласыз.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Пішімдердің бірін таңдау арқылы тарауларыңызды жазуды бастаңыз. Мәтінді кеңейтілген пішімделген мәтін өңдегішімен пішімдеуге болады.';

  @override
  String get baskalariniKorumayaCalisirim =>
      'Мен басқаларды қорғауға тырысамын';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Сіз әңгіменің бұл бөлігін әлі жазған жоқсыз...';

  @override
  String get digerBelirtilmemis => 'Басқа / Анықталмаған';

  @override
  String get hikayeTamamlandiMi => 'Әңгіме аяқталды ма?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Профильді алу қатесі: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Тіркелгіні Профиль > Параметрлер > Тіркелгіні басқару тармағынан біржола жоюға болады. Жою үшін құпия сөзді растау қажет. Бұл әрекет қайтымсыз және сіздің барлық әңгімелеріңіз, пікірлеріңіз және деректеріңіз біржола жойылады.';

  @override
  String get abonelikBasarili => 'Жазылым сәтті өтті!';

  @override
  String get esi => 'әйелі';

  @override
  String get sirlar => 'құпиялар';

  @override
  String get enKaliteliGorunumIcin =>
      'Ең жақсы сапалы көрініс үшін 1:1 қатынасы (Квадрат) және өлшемі кемінде 1080x1080px кескінді таңдауды ұсынамыз.';

  @override
  String get rusca => '🇷🇺 Орыс (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'Қысқаша сипаттама (Конспект/Кеңес)';

  @override
  String get kalkisaSonOnSaniye =>
      'Ұшуға он секунд қалды. Дүние астындағы кішкентай көк нүктеге айналғанша артыма қарамадым. Біз тірі қалған соңғы адамдар болдық.';

  @override
  String get ogle => 'түс';

  @override
  String get eserUcretlendirmesi => 'Жұмыс бағасы';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.қалған күндер';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'ЕШ ЖЕРГЕ ҚОСЫЛМАЙДЫ (Таңдау үшін түртіңіз)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Әңгіменің періште инвесторлары (Босс қабырғасы)';

  @override
  String get yonetimPaneli => 'Басқару тақтасы';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'Растау электрондық поштасы қайтадан жіберілді. Кіріс жәшігіңізді тексеріңіз.';

  @override
  String get yeniProfilCercevenAktif => 'Жаңа профиль жақтауыңыз белсенді!';

  @override
  String get karanlikOrmanaDogruKossun => 'Қараңғы орманға қарай жүгірсін';

  @override
  String get yasSiniri => 'Жас шегі';

  @override
  String get kategori1 => 'САНАТ *';

  @override
  String get seftali => '🍑 Шабдалы';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'табысты';

  @override
  String get ispanyolcaEs => 'Испан (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Барлық жарнамалар жойылды, үзіліссіз оқу тәжірибесі.';

  @override
  String get ortalamaOkunmaHikaye => 'ОРТАША ОҚЫЛУ / ӘҢГІМЕЛЕР';

  @override
  String get derinSulardaGecenBir => 'Терең суларда өмір сүру үшін күрес.';

  @override
  String get cevrimici => ') • Онлайн';

  @override
  String get gecmistenSil => 'Тарихтан жою';

  @override
  String get sosyalMedyaBaglantilar => 'Әлеуметтік медиа және сілтемелер';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle тікелей эфирде! Қазір оқуды бастаңыз.';
  }

  @override
  String get userProfileSynced => '👤 Пайдаланушы профилі синхрондалды';

  @override
  String get kapakResmi => 'Мұқаба суреті';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Профиль - Кодекс';
  }

  @override
  String get yazili => 'жазылған';

  @override
  String get tartismaKonusu => 'Талқылау тақырыбы';

  @override
  String get googlePlayUzerinden => 'Google Play арқылы';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return '$widget.storyTitle - $widget.chapterTitle арқылы тыңдаңыз\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Жаппай жеңілдік';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'абзацтар.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Әңгіме атауы';

  @override
  String get hizSpeed => 'Жылдамдық';

  @override
  String get yeniMesajYaz => 'Жаңа хабарлама жазу';

  @override
  String get yildizTozuGunlukleri => 'Жұлдызды шаң шежіресі';

  @override
  String get affederimHerkesHataYapar => 'Кешіріңіз, бәрі қателеседі';

  @override
  String get topluBildirimGonder => 'ЖАППА ХАБАРЛАНДЫРУ ЖІБЕРУ';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'профиль_сурет_P0X__';
  }

  @override
  String get gizemliAdaIlkAdim => 'Жұмбақ арал: бірінші қадам';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Хабарландыруға рұқсат берілді!';

  @override
  String get magarayaSaklan => 'үңгірге жасырыну';

  @override
  String get arabic1 => 'араб';

  @override
  String get kitapOkurArastirmaYaparim => 'Мен кітап оқып, зерттеу жүргіземін.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Монеталар / тарау';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(көрулер) Көрулер';
  }

  @override
  String get earnedcoins => 'тапқан монеталар';

  @override
  String get birHikayeninDetaySayfasinda => 'Әңгіменің егжей-тегжейлі бетінде';

  @override
  String get arkadaslarimlaVakitGeciririm => 'Мен достарыммен уақыт өткіземін';

  @override
  String get geriBildirimlerIletisim => 'Кері байланыс және байланыс';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Ай сайынғы жазылым ақысы (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Жаппай хабарландыруды жою қатесі (кейбіреулері әлдеқашан жойылған болуы мүмкін): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Түймені басу арқылы жаңа әңгіме құра аласыз. Сюжетке тақырып, мұқаба суреті, санат, тегтер және кейіпкер туралы ақпаратты қосыңыз. Содан кейін';

  @override
  String get satinAlmalarGeriYukleniyor =>
      'Сатып алулар қалпына келтірілуде...';

  @override
  String get bolumlerHalinde => 'бөлімдерде';

  @override
  String get okumaEkranininAltKismindaki =>
      'Оқу экранының төменгі жағындағы түсініктеме белгішесін басу арқылы эпизодқа түсініктеме бере аласыз. Сондай-ақ мәтіндегі абзацты таңдап, тікелей сол бөлімге кірістірілген түсініктеме қалдыра аласыз.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Пайдаланушы профилін синхрондау қатесі: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Үнсіз синхрондау статистикасының қатесі: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Апталық көшбасшылар тақтасы';

  @override
  String get toplamBegeni => 'Жалпы ұнатулар';

  @override
  String get okuyucuSeviyeGruplariRpg => 'ОҚЫРМАНДАР ДЕҢГЕЙІ ТОПТАРЫ (RPG)';

  @override
  String get ingilizceEn => 'Ағылшын (EN)';

  @override
  String get dunyayiDegistirenBirBulusla => 'Әлемді өзгерткен өнертабыспен';

  @override
  String get mutluDonus => 'Бақытты оралу';

  @override
  String get terkSayisi => 'Кеткендер саны';

  @override
  String get karanlikSular => 'Қараңғы сулар';

  @override
  String get studyoMikseri => 'Студиялық араластырғыш';

  @override
  String get golgeSehir => 'Көлеңке қала';

  @override
  String get hikayeBasariylaYayinlandi => 'Сюжет сәтті жарияланды!';

  @override
  String get zirveOdakClimax => 'SUMMIT FOCUS (CLIMAX)';

  @override
  String get okumayaHazirMisin => 'Сіз оқуға дайынсыз ба?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Өз тарихыңызды жазуға немесе өңдеуге болатын бірлескен авторларды қосыңыз.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Пайдаланушы атын өзгертуге шектеу қойылған. $days кейін жаңа атауды таңдауға болады.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'болдым]! Сіз қай кейіпкерсіз? #Кодекс';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Мен ғаламның соңғы шетінде тұрғанымда, артыма қарайтын ештеңе қалмады.';

  @override
  String get kitaplar => 'КІТАПТАР';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Пайдаланушы профилі кэштелген: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin - қолданбадағы виртуалды валюта. Төмендегі жолдармен табыс табуға болады:\\n\\n• Күнделікті кіру\\n• Оқиғаларды оқу\\n• Пікір жазу\\n• Жетістік белгілерін алу\\n• Көшбасшылар тақтасындағы жоғары рейтинг\\n\\nСонымен қатар монета дүкені\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Белгішені басу арқылы авторға тиын ұшын жіберуге болады. Бұл авторды қолдаудың тамаша тәсілі.';

  @override
  String get tumVerileriToplarim => 'Мен барлық деректерді жинаймын';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Сәйкестік – оқу талғамы ұқсас басқа оқырмандармен сәйкестендіруге мүмкіндік беретін әлеуметтік мүмкіндік. Сіз басқа пайдаланушыларды Tinder тәрізді сырғыту интерфейсімен ұната аласыз немесе өткізе аласыз. Егер өзара лайк болса, сізге сәйкес келеді және сіз тікелей чатты бастай аласыз. Сүзгі параметрлері арқылы қалаған жанр мен тіл критерийлерін көрсетуге болады.';

  @override
  String get populer => 'ТАНЫМАЛ';

  @override
  String get dunya => 'әлем';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Сіз әлі оқырман шешімін қосқан жоқсыз.\\nЕң көбі 2 түрлі жолды қосуға болады.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'AudioPlayer жасау мүмкін емес: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Жазылым Google Play арқылы басқарылады. Жарамдылық мерзімі аяқталғанға дейін кемінде 24 сағат бұрын жойылмаса, ол автоматты түрде жаңартылады.';

  @override
  String get buyu => 'сиқыр';

  @override
  String get yuksekOnemliBildirimler => 'Жоғары маңызды хабарландырулар';

  @override
  String get isimsiz => 'Атаусыз';

  @override
  String get belcika => 'Бельгия';

  @override
  String get ucretlendirmeBasariylaGuncellendi => 'Баға сәтті жаңартылды! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Электрондық поштаны жіберу үшін ең жақсы сілтеме. Sie Ihren Posteingang (және Спам-Тапсырыс) түймесін басыңыз және Сілтемені басыңыз.';

  @override
  String get degradeRengiSecin => 'Градиент түсін таңдаңыз';

  @override
  String get yazardanOzel => '📖 Автордан арнайы';

  @override
  String get ozelLinkUrlHttps => 'Арнаулы сілтеме URL (https://...)';

  @override
  String get etiketler => 'ТЕГТЕР';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Жүйе жөнделді: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Мен дереу шара қолданамын';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Сюжетті іздеу қатесі: $e';
  }

  @override
  String get bildirim => 'хабарландыру';

  @override
  String get hayattaEnOnemliDegerin =>
      'Сіздің өмірдегі ең маңызды құндылығыңыз қандай?';

  @override
  String get buBolumSadeceYazarin =>
      'Бұл бөлім тек автордың жазылушыларына ғана арналған. Оны оқу үшін авторға жазылу керек.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] түсініктемеге жауап берді: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'авторға тиын ұшын жіберу үшін оқу экранындағы белгішені басыңыз. Ол\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'Электрондық пошта әлі расталмаған. Кіріс жәшігіндегі сілтемені басыңыз.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Сіз блоктаған пайдаланушыларды тізімдеңіз және басқарыңыз.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Мен одан көзімді ала алмадым. Жаңбырда екеуміз ғана болдық, уақыт тоқтағандай болды.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio - бұл сіздің тарихыңызды дыбыспен жазуға мүмкіндік беретін кәсіби құрал. Аудио жазуға, оны кідіртуге, маркерлерді қосуға, жылдамдықты реттеуге және жазбаңызды өңдеуге болады. Жазылған дыбыстарды әңгімеңіздің бөліктеріне дауыспен баяндау ретінде қосуға болады.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Қалпына келтіру электрондық поштасын жіберу мүмкін болмады:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Қате: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'Дайын!';

  @override
  String get instagramKullaniciAdi => 'Instagram пайдаланушы аты';

  @override
  String get reenviarEmailDeVerificaco =>
      'Reenviar электрондық поштасы да расталады';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Фондық режимде алынған хабарлама: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Чат жасау қатесі: пайдаланушы деректері табылмады';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- туған күні=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Жай ғана аудио плагині табылмады: $e';
  }

  @override
  String get profildekiKanalAdi => 'Профильдегі арна атауы';

  @override
  String get yonet => 'Басқару';

  @override
  String get yazarAdiVeyaKullanici =>
      'Автордың атын немесе пайдаланушы атын енгізіңіз';

  @override
  String get hikayeAyarlariMetaVerileri =>
      'Сюжет параметрлері және метадеректер';

  @override
  String get toplulukGundemi => 'Қоғамдастық күн тәртібі';

  @override
  String get userProfileSynced1 => '✅ Пайдаланушы профилі синхрондалады';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Аргументті іздеу қатесі: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Егер әңгімеңіз аяқталса, осы опцияны қосыңыз.';

  @override
  String countKullanici(int count, String pct) {
    return '$count пайдаланушылары (%$count)';
  }

  @override
  String get caylak => 'жаңадан келген ойыншы';

  @override
  String get baslangicSecildiIlerletip => 'Бастау таңдалды. алдын ала';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Растаудан кейін көрсетілген сома әмияныңыздан алынады. Сіздің қолдауыңыз авторға тікелей жетеді!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Музыкалық қызмет қолжетімсіз - өткізіп жіберді.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Енгізу файлы табылмады: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Арнаңыз бар. Сіз тек бір арна жасай аласыз.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ ЕҢ БЕЛСЕНДІ ПАЙДАЛАНУШЫЛАР ЖӘНЕ ОҚУ УАҚЫТЫ';

  @override
  String get toplamBolum => 'ЖАЛПЫ БӨЛІМ';

  @override
  String get emailAdresineBirDogrulama =>
      'Біз электрондық поштаға растау сілтемесін жібердік. Кіріс жәшігіңізді (және спам) тексеріп, сілтемені басыңыз.';

  @override
  String get isiHaritasi => 'Жылу картасы';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'Интерактивті әңгімелерде оқырмандар өздері жасаған таңдаулары арқылы оқиғаның барысын анықтайды.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Авторлар өздерінің құлыпталған бөлімдеріндегі монета табысының бір бөлігін нақты ақшаға айналдыра алады. Сіз әмияныңыздың экранында жалпы табысыңызды, салық шегерімдерін және таза пайдаңызды көре аласыз. Ең аз сомаға жеткенде ақшаны алу туралы сұрауды жасауға болады.';

  @override
  String get favoriRepligimOldu => 'Бұл менің сүйікті желісі болды';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Хабарландыру мәтіні ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Монеталар';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Мыңдаған түпнұсқа оқиғаларды оқыңыз, өз әлеміңізді жазыңыз және оқырмандардың үлкен қауымдастығымен қарым-қатынас жасаңыз.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutesмин бұрын';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Қате пайдаланушы профилі: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Қауіп-қатерге тап болған кездегі бірінші әрекетіңіз қандай?';

  @override
  String get maincharacters => 'негізгі кейіпкерлер';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ ҚАЛА ЖӘНЕ ЕЛ БОЙЫНША БӨЛУ';

  @override
  String get deniseFrancais => 'Денис (Франча)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Барлық әкімшілік құралдарға қол жеткізіңіз, соның ішінде статистика, сатылымдар, ақшаны қайтарып алу сұраулары, авторды растаулар, дүкен сөресі және жүйе параметрлері.';

  @override
  String get kelimelerDiplomasiEnIyi => 'Сөздер — дипломатия – ең жақсы қару';

  @override
  String get barisGetirenBirLider => 'Бейбітшілік әкелетін көшбасшы ретінде';

  @override
  String get abonelikBasvurulari => 'Жазылым қолданбалары';

  @override
  String get icerikBos => 'Мазмұн бос...';

  @override
  String get silver => 'КҮМІС';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'пайдаланушы_профиль_$userId';
  }

  @override
  String get finansalGelirPipeline => 'ҚАРЖЫЛЫҚ ТАБЫС ҚҰБЫРЫ';

  @override
  String get emojiEkleHizliDokun => 'Эмодзи қосу (жылдам түрту):';

  @override
  String get ortalamaBegeniHikaye => 'ОРТАША ЛАЙКТАР / ӘҢГІМЕЛЕР';

  @override
  String get murdum => '🌙 Өрік';

  @override
  String get epostamiDogruladim => 'Мен электрондық поштамды растадым';

  @override
  String get buEserUcretsizdirGelir =>
      'Бұл жұмыс тегін. Табыс статистикасын көру үшін параметрлер тақтасынан өнім премиумын/төленетінін жасауыңыз керек.';

  @override
  String unlockAllChaptersFor(Object price) {
    return '$price монеталарының барлық тарауларының құлпын ашу керек пе? (20% жеңілдік!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'CompleteProfileScreen ішінде пайдаланушы есептегішін алу мүмкін болмады: $e';
  }

  @override
  String get inceleniyor => 'ҚАРАЛУДА';

  @override
  String get premiumUyeliginizAktif => 'Сіздің премиум мүшелігіңіз белсенді!';

  @override
  String get enPopuler => 'Ең танымал';

  @override
  String get ispremium => 'премиум';

  @override
  String get bizeUlasin => 'Бізбен байланысыңыз';

  @override
  String get sesiTakipEt => 'дауысты орындаңыз';

  @override
  String get startingCharacterSession => '🤖 Кейіпкерлер сеансын бастау...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Профильді жүктеу қатесі: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Қолданба ішіндегі хабар алмасу арқылы басқа пайдаланушылармен жеке сөйлесуге болады. Сондай-ақ қауымдастық арналарына қосылу арқылы топтық чаттарға қатыса аласыз. Арналар белгілі бір тақырыптар төңірегінде ұйымдастырылған.';

  @override
  String get yeniKesifler => '✨ Жаңа ашылулар';

  @override
  String get okumaAlaniGenisligi => 'Оқу аймағының ені';

  @override
  String kesfetHatasiE(Object e) {
    return 'Қате табу: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Көшбасшылар тақтасы әртүрлі көрсеткіштерге сәйкес авторларды рейтингтейді:\\n\\n• Сөздер саны\\n• Жұмыстар саны\\n• Оқулар саны\\n• Тараулар саны\\n• Қарау ұпайы\\n• Пікірлер саны\\n• Жазушылар саны\\n\\nӘртүрлі көрсеткіштерді таңдау арқылы сүзуге болады. Үздік 3 пайдаланушы подиумда арнайы көрсетіледі.';

  @override
  String get bolumBasinaUcret => 'Бір эпизодтың бағасы';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays күн бұрын';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Codex Coin арқылы қолдаушы болыңыз';
  }

  @override
  String get codexTarziYorumlar => 'Codex Style Түсініктемелері';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Ескерту: Тармақталған әңгімелерді жазу үлкен назар мен жоспарлауды қажет етеді. Бұл өте қиын түр. Тек тәжірибелі жазушыларға ұсынылады.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Оқу экранындағы құралдар тақтасындағы динамик белгішесін басу арқылы дауыстап оқу режимін қосуға болады. Қолданба бөлімді сізге дауыстап оқиды. Оқу жылдамдығы мен дыбыс деңгейін реттеуге болады. Прогресс автоматты түрде сақталады.';

  @override
  String get kategoriOlustur => 'Санат жасау';

  @override
  String get premiumexpirydate => 'премиумның жарамдылық мерзімі';

  @override
  String get premiumSubscriptionProductNot => 'Премиум жазылым өнімі табылмады';

  @override
  String get buOzellikSuAn => 'Бұл мүмкіндікті қазір әкімші өшірген.';

  @override
  String get premiumBenefits => 'Премиум артықшылықтар';

  @override
  String get katiliSimdiAnladim => 'Мен өлтірушіні енді түсінемін';

  @override
  String get gemiSeniFarkEtti =>
      'Кеме сізді байқады! Отбасыңмен, үйіңмен аман-есен қосылдың.';

  @override
  String get onceki => 'Алдыңғы';

  @override
  String get satirAraligi => 'Жол аралығы';

  @override
  String get str0Bolum => '] ?? 0 Бөлім';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Түймені басу арқылы пайдаланушы атыңызды, өмірбаяныңызды, профиліңізді және мұқаба фотосуретіңізді жаңарта аласыз.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Инициализация қатесі: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Сатып алуларды қалпына келтіру мүмкін емес: $e';
  }

  @override
  String get guncellendi => 'Жаңартылған';

  @override
  String get ozetBlurb => 'ТҮЙІН / КӨҢІЛДЕР';

  @override
  String get henuzAktifVeyaKayitli =>
      'Белсенді немесе тіркелген хабарландырулар әлі жоқ';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI оқиға кейіпкерлерімен AI арқылы сөйлесуге мүмкіндік береді. AI моделі тікелей құрылғыңызда жұмыс істейді (Codex AI 2B), интернетті қажет етпейді және деректеріңіз құрылғыңыздан кетпейді. Сіз кейіпкерлер чатына оқиға туралы мәліметтер бетінен қол жеткізе аласыз.';

  @override
  String get gencKizEdebiyati => 'Жас қыздар әдебиеті';

  @override
  String get coinbalance => 'coinBalans';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Аудио бөлімі: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'Барлығын көру >';

  @override
  String get bilgiler => 'АҚПАРАТ';

  @override
  String get aksam => 'кеш';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Құпия сөзді қалпына келтіру сілтемесін алу үшін электрондық пошта мекенжайыңызды енгізіңіз.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Тараулар ($count.length)';
  }

  @override
  String get bilinmiyor => 'БЕЛГІСІЗ';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Оқырмандарыңызды, өзара әрекеттесулеріңізді және әңгімеңіздің өсу кестесін тексеріңіз.';

  @override
  String get kaydirarakHikayeKesfet => 'Сырғыту арқылы оқиғаларды ашыңыз';

  @override
  String get dil => 'ТІЛ*';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Аудио орнату қатесі: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Эстетикалық оқу тақырыптары';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] өзінің жазбасына пікір қалдырды: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun => 'Әдебиет пен қиялдың сандық әлемі';

  @override
  String get vitrinIcerik => 'КӨРНЕЛЕУ ЖӘНЕ МАЗМҰН';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Аудио эпизод: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'БАСҚАРУ МӘЗІРІ';

  @override
  String get ozelKoleksiyonlar => 'Арнайы жинақтар';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Тегті теріп, Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Танымбелгіні қалпына келтіру қатесі: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Жаңа тарау!';
  }

  @override
  String get characterThoughts => 'КЕЙІПКЕР ОЙЛАРЫ';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. ТАРАУ';
  }

  @override
  String hataOlustu(String error) {
    return 'Қате орын алды: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Талқылау - Кодекс';
  }

  @override
  String get fiyatUsd => 'Бағасы (\$ USD)';

  @override
  String get gunBatimi => 'күн батуы';

  @override
  String get netKazanc => 'Таза пайда';

  @override
  String get onceAnalizEderim => 'Мен алдымен талдаймын';

  @override
  String get kapiCalma => 'Есік қағу';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Барлық есіктер жабылған кезде, терезелерден жұлдыздар жарқырай бастады.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Ең жақсы электрондық пошта. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Жасы 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Балансыңызды қадағалаңыз және төлем сұрауларыңызды басқарыңыз.';

  @override
  String get kapagiDegistir => 'Қақпақты ауыстырыңыз';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Apple жүйесіне кіру қатесі: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Толық профильді сақтау қатесі: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [ДИАГНОСТИКА] ProfileCheckWrapper -> AuthScreen қайтару';

  @override
  String get abonelereOzelAvantajlar =>
      'Жазылушылар үшін ерекше артықшылықтар:';

  @override
  String get cinsiyetDagilimi => 'ГЕНДЕРДІК ТАРТУ';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Пікірлер мен профильде жарқырайтын арнайы бастық белгісі';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Ойыншыны жою қатесі: $e';
  }

  @override
  String get youCanCreateReading =>
      'Профильден немесе Зерттеу бөлімінен оқу тізімдерін жасауға болады. Басқа пайдаланушылармен бөлісу үшін тақырыптық жинақтарды жасаңыз (мысалы,';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Редакторды жүктеу қатесі: $e';
  }

  @override
  String get yazarStudyosu => 'Жазушы студиясы';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Деректеріңіз қалай өңделетінін біліңіз.';

  @override
  String get yoneticiPaneliCodex => 'Басқару тақтасы - Codex';

  @override
  String get aliciBulunamadi => 'Сатып алушы табылмады';

  @override
  String get buHikayeyiVeDiger =>
      'Осы оқиғаны және басқа тарауларды оқу үшін Codex тіркелгіңізге кіріңіз.';

  @override
  String get hikayeSayfasindaki => '👑 Сюжет парақшасында';

  @override
  String get epostaniziDogrulayin => 'Электрондық поштаңызды растаңыз';

  @override
  String get yanitAlinamadi => 'Жауап алынған жоқ.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Бөлісу қатесі: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Жазылым параметрлерін басқару';

  @override
  String bolumI1(Object i) {
    return '$i+1 бөлімі';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Сөйлесу механизмі іске қосылмады. Қолданбаны жабу және ашу арқылы әрекетті қайталаңыз.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium ай сайынғы жазылыммен келесі артықшылықтарды қамтамасыз етеді:\\n\\n• Жарнамасыз тәжірибе\\n• Ай сайын 45 Codex монетасы\\n• Профильдегі және пікірлердегі арнайы премиум белгішесі\\n\\nЖазылым Google Play арқылы басқарылады.';

  @override
  String get emailDeVerificacoReenviado =>
      'Электрондық поштаны қайта жіберу. Тексеру қажет.';

  @override
  String get francais => 'француз';

  @override
  String get yetersizCodexCoinBakiyesi => 'Codex Coin теңгерімі жеткіліксіз.';

  @override
  String get bolumdekiDigerOkurlar => 'Бөлімдегі басқа оқырмандар';

  @override
  String get kategorisiz => 'Санатсыз';

  @override
  String get yasGruplari => 'ЖАС ТОПТАРЫ';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Ай сайынғы жазылым ақысы (Codex Coin):';

  @override
  String get isaret => 'белгісі';

  @override
  String get parazitFiltresi => 'Шу сүзгісі';

  @override
  String paragrafIndex1(int index) {
    return '№$index параграф';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '📢 Теңгерімді ағын';

  @override
  String get okumaEkranindaBirMetin =>
      'Оқу экранында мәтін бөлігін ұзақ басу арқылы таңдаңыз, содан кейін';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Оқиға мәліметтері бетіндегі жүктеп алу түймесін басу арқылы оқиғаны құрылғыңызға сақтауға болады. Жүктеп алынған әңгімелерді интернет байланысынсыз оқуға болады. Жүктеп алынған барлық оқиғаларға Кітапхана > Жүктеулер қойындысынан қол жеткізуге болады.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Ағынды қадағалау қатесі: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Мен жағдайды талдап, себебін түсінуге тырысамын';

  @override
  String get ilkYorumuSenYaz => 'Бірінші болып пікір қалдырыңыз! ✨';

  @override
  String get erisimi => 'қол жеткізу';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Аутентификация күйін тексеру қатесі: $e';
  }

  @override
  String get eBasin => 'түймесін басыңыз.';

  @override
  String get kaydetVeUygula => 'САҚТАУ ЖӘНЕ ҚОЛДАНУ';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Пікір';
  }

  @override
  String get biyografiHakkimda => 'Өмірбаян / Мен туралы';

  @override
  String get kararlilikVeGuc => 'Шешімділік пен күш';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Сюжетті ертерек қолдап, ерекше артықшылықтарға ие болыңыз!';

  @override
  String get characteranalysis => 'мінезді талдау';

  @override
  String get edebiEstetikYaziTipleri => 'Әдеби және эстетикалық қаріптер';

  @override
  String paragraphsidxviews(Object idx) {
    return 'абзацтар.$idx.көрулер';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) Минут / Пайдаланушы';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 Испан (Испанол)';

  @override
  String get pasif => 'ПАССИВТІ';

  @override
  String get studyodanCik => 'Студиядан шығасыз ба?';

  @override
  String get hedefKitleyiSecin => 'Мақсатты аудиторияны таңдаңыз';

  @override
  String get yuzlesirimDogrudanKonusurum =>
      'Мен қарсы тұрамын, тікелей сөйлеймін';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.ұзындық нәтижесі)';
  }

  @override
  String get takipEdiliyor => 'ІЗДЕНІЛУ';

  @override
  String get premiumAvantajlari => 'Премиум артықшылықтар';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Біз белгілеген жерлерді түрту арқылы бірден жазуды бастай аласыз!';

  @override
  String get isminiSuAnGeri => 'Сіз өз атыңызды дәл қазір қайтара аласыз.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(лайк) Ұнатады';
  }

  @override
  String get henuzYeniBirAktivite => 'Жаңа әрекеттер әлі жоқ.';

  @override
  String get str3544Yas => '35 - 44 жас';

  @override
  String get francais1 => '🇫🇷Франса';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Тарауларыңызды жүйелі түрде жариялау және оқырмандарыңыздың пікірлеріне жауап беру тарихыңыздың ашылу жылдамдығын 60%-ға арттырады.';

  @override
  String get gecersizDugum => 'Жарамсыз түйін!';

  @override
  String get okuyucuSayfasi => 'Оқырман беті';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Кэшті тазалауБарлық қатесі: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Санат атауын өзгерту';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'Растау электрондық поштасын қайта жіберу';

  @override
  String get authorispremium => 'авторы премиум';

  @override
  String get llBeDirectedTo => 'Монета дүкеніне бағытталады.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Әкімші тақтасы тек жүйелік әкімшілерге қолжетімді. Бұл бетке кіруге рұқсатыңыз жоқ.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Пайдаланушы жазбаларын алу қатесі: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 жыл бұрын';
  }

  @override
  String get paragraphindex => 'paragraphIndex';

  @override
  String get yeniPaketEkle => 'Жаңа пакет қосу';

  @override
  String get coin => 'Монета';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Ролик форматындағы әңгімелердің ең таңғаларлық дәйексөздері мен аудио трейлерлерін қараңыз және тыңдаңыз.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName жаңа әңгіме жариялады: $authorName';
  }

  @override
  String get buycoins => 'монеталарды сатып алу';

  @override
  String get henriFrancais => 'Анри (Франча)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Жүйені басқару және басқару станциясы';

  @override
  String get hikayeBulunamadi => 'Ешбір оқиға табылмады.';

  @override
  String get italyancaIt => 'Итальяндық (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Табыс туралы кеңес: Сіздің конверсия жылдамдығыңыз $conversionRate.toStringAsFixed(1)%! Таза кірісті шамамен 60% арттыру үшін тарау бағасын 5-тен 8 монетаға дейін реттеуді қарастырыңыз.';
  }

  @override
  String get karakterAdiYazipEnter => 'Таңба атын теріңіз және Enter';

  @override
  String get arapca => '🇸🇦 араб (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Барлық тараулардың құлпын $price тиындарымен ашқыңыз келе ме? (20% жеңілдік!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Жазу студиясы - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Құпия сөзді жасау мүмкін болмады: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Монета / тарау';
  }

  @override
  String get bildirimlerCodex => 'Хабарландырулар - Codex';

  @override
  String get okumaModuTercihi => 'ОҚУ РЕЖИМІНІҢ АРТЫҚШЫЛЫҒЫ';

  @override
  String get ilkBolumeTiklaVe =>
      'Бірінші тарауды басып, өз тарихыңызды айта бастаңыз.';

  @override
  String get istatistik => 'СТАТИСТИКА';

  @override
  String get suresiDoldu => 'МЕРЗІМІ ӨТКЕН';

  @override
  String get epostaGonder => 'Электрондық поштаны жіберу';

  @override
  String get newProfileFrameUnlocked => 'Жаңа профиль жақтауының құлпы ашылды!';

  @override
  String get coinMagazasiCodex => 'Монета дүкені - Кодекс';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.ұзындығы жинаққа қосылды';
  }

  @override
  String get sistemDuyurusu => 'Жүйе туралы хабарландыру';

  @override
  String get hikayeOzeti => 'ОҚИҒА ТҮЙІН';

  @override
  String get spirituel => 'рухани';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Codex монетасы сіздің есептік жазбаңызға ай сайын автоматты түрде қосылады.';

  @override
  String get henuzCody => 'Коди әлі';

  @override
  String get sagUstMenudekiCekmece =>
      'Жоғарғы оң жақ мәзірдегі тартпа мәзірінен';

  @override
  String get oGeceSokakLambalari =>
      'Сол түні көше шамдары сөнбеді. Бірақ қараңғылық бұрынғыдан да өткір болды. Мені не күтіп тұрғанын білмедім...';

  @override
  String get ingilizceEnglish => '🇬🇧 Ағылшын тілі';

  @override
  String get goToProfileSettings1 =>
      'Тіркелгіні біржола жою үшін Профиль > Параметрлер > Тіркелгіні басқару тармағына өтіңіз. Құпия сөзді растау қажет. Бұл әрекетті қайтару мүмкін емес және сіздің барлық оқиғаларыңызды, пікірлеріңізді және деректеріңізді біржола жояды.';

  @override
  String get birDildeYazinTek =>
      'Бір тілде жазыңыз және ол бір рет басу арқылы барлық тілдерге автоматты түрде аударылады.';

  @override
  String get yourPremiumMembershipIs => 'Сіздің премиум мүшелігіңіз белсенді!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIC] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Профиль суретін таңдау қатесі: $e';
  }

  @override
  String get editorunSeckileri => 'Редактор таңдаулары';

  @override
  String get begeniOrani => 'Ұнаған баға';

  @override
  String get someChaptersInOriginal =>
      'Түпнұсқа сериясының әңгімелерінің кейбір тараулары құлыпталған болуы мүмкін. Монеталарды жұмсау арқылы олардың құлпын ашуға болады. Құлыпталған тарауды түрткенде, қажетті тиын сомасы көрсетіледі. Болмасаңыз';

  @override
  String get kaderiniSec => 'ТАҒДЫРЫҢДЫ ТАҢДА';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Хабарламаны сақтау қатесі: $e';
  }

  @override
  String get yazarBulunamadi => 'Авторы табылмады.';

  @override
  String get diplomatikBirSekildeCozum =>
      'Мен дипломатиялық жолмен шешім табамын';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Пайдаланушы профилін синхрондау қатесі: $e';
  }

  @override
  String get hizliEmojiEkle => 'Жылдам эмодзи қосу:';

  @override
  String get latestversion => 'соңғы нұсқасы';

  @override
  String get buKanalUygulamaIci =>
      'Бұл арна қолданбадағы ескертулерге арналған.';

  @override
  String get kilicDogrudanVeGuclu => 'Қылыш - тікелей және күшті';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Пайдаланушы профилін жүктеу қатесі: $e';
  }

  @override
  String get suresiz => 'Шексіз';

  @override
  String get duyurular => 'ХАБАРЛАМАЛАР';

  @override
  String get bilinmeyenYazar => 'Белгісіз автор';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Профиль бетінен немесе Зерттеу бөлімінен оқу тізімдерін жасауға болады. Тақырыптық тізімдерді дайындауға және оларды басқа пайдаланушылармен бөлісуге болады (мысалы,';

  @override
  String get gizliSehir => 'Құпия қала';

  @override
  String get toUpdateYourUsername =>
      'пайдаланушы атыңызды, био, профиль фотосуретін және мұқаба суретін жаңарту үшін.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Монета';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Ағаштардан шыққан оғаш дыбыстар сізді қорқытады. Сіз не істейсіз?';

  @override
  String get kesfetCodex => 'Ашу - Кодекс';

  @override
  String get cevriliyor => 'Аударылуда...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Монеталар';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Бағасы ($currencySym)';
  }

  @override
  String get grossCoins => 'жалпы монеталар';

  @override
  String get linkDeRedefinicoEnviado =>
      'Электрондық пошта үшін қайта анықтау сілтемесі. Растау немесе спам.';

  @override
  String get sevdikleriyleHuzurluBirYasamla => 'Жақындармен бейбіт өмір';

  @override
  String get immersifKaydirma => 'Иммерсивті ауысым';

  @override
  String get platformPayi30 => 'Платформаның үлесі (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.Алғашқы көрінісі: $l10n';
  }

  @override
  String get issizSahil => 'Елсіз жағалау';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'профиль_сурет_P0X__';
  }

  @override
  String get kagit => '📄 Қағаз';

  @override
  String get ozetHizliAksiyon => 'Қорытынды және жылдам әрекет';

  @override
  String get profilEkraninizda => 'Профиль экранында';

  @override
  String get enCokBegeniAlan => 'ЕҢ ЖАҚСЫ АВТОРЛАР';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Жаппай хабар';

  @override
  String get ask => '#махаббат';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Басқару - Кодекс';
  }

  @override
  String get silindi => ']!) (Жойылған)';

  @override
  String get etkilesim => 'ӨЗАРА ӘРЕКЕТ';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Ашу - Кодекс';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Сізде жарияланған оқиға жоқ. Коди де тәуелсіз';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Түймені пайдаланып қалаған авторды шақыруға болады.';

  @override
  String get platformOzeti => 'ПЛАТФОРМА ҚОРЫТЫНАСЫ';

  @override
  String get sessizOkumaOdasiSilent => 'Үнсіз оқу залы (Үнсіз зал)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Сәлем, мен $characterName. Бұл менің дауысым.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Профиль > Параметрлер > Тіл бөлімінде түрік, ағылшын немесе басқа қолдау көрсетілетін тілдер арасында қолданба тілін өзгертуге болады.';

  @override
  String get kesifAkisi => 'Discovery Stream';

  @override
  String get str14GunlukOkumaGrafigi => '14 күндік оқу кестесі';

  @override
  String get marsGunlukleri => 'Марс хроникасы';

  @override
  String get ruscaRu => 'Орыс (RU)';

  @override
  String get str2534Yas => '25 - 34 жас';

  @override
  String get sikSorulanSorular => 'Жиі қойылатын сұрақтар';

  @override
  String get sicakKumlarVeUcsuz =>
      'Жылы құмдар мен шексіз теңіз... Көкжиекте сұлба бар.';

  @override
  String get toplamOkunma => 'Жалпы оқылғандар';

  @override
  String genderprofiledata(Object profileData) {
    return '- жынысы=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Авторға жазылу үшін Codex мобильді қосымшасы арқылы жазылыңыз.';

  @override
  String get tiktokKullaniciAdi => 'TikTok пайдаланушы аты';

  @override
  String get kapali => 'Жабық';

  @override
  String get kapakResmiIcin169 =>
      'Мұқаба суреті үшін 16:9 қатынасы бар жоғары ажыратымдылықтағы кескінді таңдау ұсынылады (Кең экран) (Мыс: 1920x1080px).';

  @override
  String get emelKadin => 'Эмел (әйел)';

  @override
  String get esyazar => 'Бірлескен автор';

  @override
  String get profilepic => 'профиль суреті';

  @override
  String failedToUpdateUser(Object e) {
    return 'CompleteProfileScreen ішіндегі пайдаланушы есептегішін жаңарту сәтсіз аяқталды: $e';
  }

  @override
  String get onYourProfileScreen => 'Профиль экранында түймесін түртіңіз';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Ағындық ұсыныс: %$completionRate оқырман кітапты соңына дейін оқыды. Сіз бірінші тарауларда құлдырау (қызығу элементі) мөлшерлемелерін күшейте аласыз.';
  }

  @override
  String get yeniEklenenler => 'Жаңадан қосылған';

  @override
  String get insiraSeuEmailPara =>
      'Қайта анықтау сілтемесін алу үшін электрондық поштаны жіберіңіз.';

  @override
  String get authorsCanConvertA =>
      'Авторлар құлыпталған тарауларындағы монета кірісінің бір бөлігін нақты ақшаға айналдыра алады. Әмиян экранында жалпы табысыңызды, салық шегерімдерін және таза пайданы көре аласыз. Ең төменгі шекке жеткеннен кейін ақшаны алу туралы өтініш жібере аласыз.';

  @override
  String get enCokYorumAlan => 'ЕҢ КӨП ПІКІР ЖАТҚАН АВТОРЛАР';

  @override
  String get abonelik => 'ЖАЗЫЛУ';

  @override
  String get tekrarGonderSecondss => 'Қайта жіберу (секунд)';

  @override
  String get appleAppStoreGuvenli =>
      'Apple App Store қауіпсіз төлемі (StoreKit)';

  @override
  String get cince => '🇨🇳 қытай (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Құттықтаймыз! Сіз $widget.storyTitle ресми періште инвесторы болдыңыз!';
  }

  @override
  String get okumakIcinGirisYapin => 'Оқуға кіріңіз';

  @override
  String get yayindanAl => 'Қайта алу';

  @override
  String get oglu => 'ұлы';

  @override
  String get stratejikOyunlarOynarim => 'Мен стратегиялық ойындар ойнаймын';

  @override
  String tokenHatasiE(Object e) {
    return 'Токен қатесі: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Әр кейіпкер үшін әртүрлі дауысты таңдаңыз. TTS оқу кезінде диалогтар жұптастырылған дауыспен автоматты түрде оқылады.';

  @override
  String get kizi => 'қызы';

  @override
  String get hazirDegradeTemalari => 'Дайын градиент тақырыптары';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.ұзындық абзац';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Кітапхана жұмысының қатесі: $e';
  }

  @override
  String get ayarlarCodex => 'Параметрлер - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Таза табысыңызды көбейту арқылы 60%-ға арттырыңыз';

  @override
  String get telifSecin => 'Авторлық құқықты таңдаңыз';

  @override
  String get anaKategori => 'Негізгі категория';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Мысал: жаңа эпизодтарға 1 апта ерте қол жеткізу, кейіпкердің атын қою құқығы...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Валюта бағамын алу қатесі: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Платформа қатесі (музыка): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: баптандыру 15 секундтан кейін аяқталды';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Опцияны пайдаланыңыз. Сіз бұғаттаған пайдаланушыларды Параметрлер > Блокталған пайдаланушылар тармағында басқаруға болады.';

  @override
  String get okunmaOrani => 'Оқу жылдамдығы';

  @override
  String get brutKazanc => 'Жалпы табыс';

  @override
  String get amerikaBirlesikDevletleri => 'Америка Құрама Штаттары';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Пайдаланушы атыңызды 2 апта сайын өзгертуге болады. Ескі атыңызды 2 апта ішінде қайтаруға болады.';

  @override
  String get cormorantGaramond => 'Корморант Гарамонд';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Хабарландыру қызметінің қатесі: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'Электрондық пошта сәтті расталды!';

  @override
  String get kufur2 => 'ант беру2';

  @override
  String get telifHakki => 'АВТОРЛЫҚ ҚҰҚЫҚ';

  @override
  String get konumSehir => 'Орналасқан жері / Қала';

  @override
  String get gorselYuklenemedi => 'Кескін жүктелмеді';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Әзірге бірде-бір эпизод шығарылған немесе жазылған жоқ';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: тексеру талаптары орындалмады немесе күту уақыты бітті: $e';
  }

  @override
  String get tartismalarCodex => 'Талқылаулар - Кодекс';

  @override
  String get yazarlikAraclari => 'ЖАЗУ ҚҰРАЛдары';

  @override
  String get kapi => 'есік';

  @override
  String get birArkadasinSeniHayal =>
      'Бір досың көңіліңді қалдырды. Не істесең де?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Оқырман таңдауына байланысты 2 түрлі жалғау жазыңыз.';

  @override
  String get coinSales => 'Монета және сату';

  @override
  String get ucretsizEser => 'Еркін жұмыс';

  @override
  String hataOlustuE1(Object e) {
    return 'Қате орын алды: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Кейінірек кездескенше! 👋';

  @override
  String get iletisim => 'Байланыс';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Фотосуретті жүктеп салу қатесі: $e';
  }

  @override
  String get telifHakkiLisansi => 'Авторлық құқық лицензиясы';

  @override
  String get muzikBittiVeDurdu => 'Музыка аяқталды және тоқтады.';

  @override
  String get altMenudeki => 'Ішкі мәзірде';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Электрондық поштаны жіберіңіз. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Белгісіз пайдаланушы';

  @override
  String get seninleEtkilesimeGecti => 'сізбен араласты';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'КҮН: $formatDate(деректер[';
  }

  @override
  String get str1317Yas => '13 - 17 жас';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Түймені басу арқылы әңгімені кітапханаңызға қосуға болады. Кітапханаңыз екі бөліктен тұрады: Оқу тізімі (сіз сақтаған әңгімелер) және Жүктеулер (сіз офлайн оқу үшін жүктеп алған әңгімелер).';

  @override
  String get paraCekmeTalepleri => 'Шығару туралы өтініштер';

  @override
  String get silver1 => 'Күміс';

  @override
  String get basliksiz => 'АТАУСЫЗ';

  @override
  String get enCokBegenilenler => 'ЕҢ ҰНАҒАН';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Дүкен қатесі: $response.error';
  }

  @override
  String get tanitimlar => '🎬 Акциялар';

  @override
  String get ortakYazarAraEkle => 'Бірлескен авторларды іздеу және қосу';

  @override
  String get yazarlikStudyosu => 'Жазу студиясы';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Мен жағдайды дипломатиялық жолмен шешуге тырысамын.';

  @override
  String get ozelLinkBasligi => 'Арнаулы сілтеме тақырыбы';

  @override
  String get okuyucuReaksiyonlariDuygu => 'ОҚЫРМАНДАРДЫҢ РЕАКЦИЯСЫ (ЭМОЦИЯ)';

  @override
  String profileInitErrorE(Object e) {
    return 'Профильді іске қосу қатесі: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Демеушілік процесі аяқталмады. Қаражат жеткіліксіз болуы мүмкін.';

  @override
  String get hikayeyiYayinla => 'Әңгімені жариялау';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Тоқтату қатесі: $e';
  }

  @override
  String get yazarTavsiyesi => 'Авторлық ұсыныс';

  @override
  String get henuzBirOrtakYazar => 'Бірлескен авторлар әлі қосылмаған.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Жазылым App Store дүкені арқылы басқарылады. Жарамдылық мерзімі аяқталғанға дейін кемінде 24 сағат бұрын жойылмаса, ол автоматты түрде жаңартылады.';

  @override
  String get maraton => 'марафон';

  @override
  String get characterdescription => 'кейіпкер сипаттамасы';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Кейіпкер ескі қамалға кіру керек пе, әлде орманға қашу керек пе?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Бірінші хабарламаны жіберу арқылы әңгімені бастаңыз!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Ұйқы алдында таң қалдыратын жұмбақ және триллер оқиғалары';

  @override
  String get yayinlananHikayeler => 'Жарияланған әңгімелер';

  @override
  String get newprofileimage => 'newProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Қадам $currentStep + 1/3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Опцияны пайдаланыңыз. Сіздің дәйексөзіңіз оқиғаның мұқабасы бар стильді көрнекі ретінде жасалады және оны әлеуметтік желілерде бөлісе аласыз.';

  @override
  String get cokDilliDuyuruSistemi => 'Көптілді хабарландыру жүйесі';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Оқу тәжірибеңізді келесі деңгейге көтеріңіз';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Әңгіме • $stories (ізбасарлар) Жазушылар';
  }

  @override
  String get hizliAtlanan => '⚡ Жылдам өткізіп жіберу';

  @override
  String get profilCodex => 'Профиль - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Эстетикалық оқу тақырыптары және пастель режимдері';

  @override
  String usernameprofiledata(Object profileData) {
    return '- пайдаланушы аты=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Жұмыс бағасының параметрлері';

  @override
  String get askinBinbirTonu => 'Махаббаттың мың реңктері';

  @override
  String get fransizcaFr => 'Француз (FR)';

  @override
  String get kaldir => 'Жою';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Көрме: $lang / 5';
  }

  @override
  String get premiumprovider => 'премиумпровайдер';

  @override
  String get secenekA => 'А нұсқасы';

  @override
  String get incele => 'Қарау';

  @override
  String get enviamosUmLinkDe =>
      'Электрондық поштаның растау сілтемесі. Тексеру суа caixa de entrada (е спам макарон) және сілтеме жоқ клик.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Талқылаулар – қауымдастық мүшелері әңгімелер немесе жалпы тақырыптар туралы жариялай алатын форум аймағы. Сіз жазбалар жасай аласыз, пікір қалдыра аласыз, ұнайды және басқалардың жазбаларына қосыла аласыз.';

  @override
  String get haftaninEnIyileri => 'АПТА ҮЗДІКТЕРІ';

  @override
  String get acikTema => 'Тақырыпты ашу';

  @override
  String get turkiye => 'Түркия';

  @override
  String get sesli => 'ҚАТТЫ';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Сіз өзіңізді тұзаққа түсірдім деп ойладыңыз, бірақ сіз өзіңізді дамыған жерасты қаласында таптыңыз ...';

  @override
  String get ispremiumonly => 'Тек премиум';

  @override
  String get enAktifAksam => 'Ең белсенді: кеш';

  @override
  String get gezinmekIcinYonTuslari =>
      'Шарлау үшін көрсеткі пернелер / бос орын';

  @override
  String get narrationBasariylaYuklendi => 'Баяндама сәтті жүктеп салынды!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Кескінді таңдау қатесі: $e';
  }

  @override
  String get topluSistemMesaji1 => 'ЖАЛПЫ ЖҮЙЕ ХАБАРЛАРЫ';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'абзацтар.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'TimeTravel';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Конфигурация тыңдау қатесі: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Маркер қосылды: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [ДИАГНОСТИКА] ProfileCheckWrapper -> Қайтарылатын жүк тиеу тірегі';

  @override
  String get kullaniciDilDagilimi => '🌐 ПАЙДАЛАНУШЫ ТІЛІН БӨЛУ';

  @override
  String get hikayeninBirSonrakiBolumunde => 'Әңгімеде әрі қарай не болады?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Сіз авторлық жазылым жүйесіне қосылып, оқырмандарыңыздан қолдау алу үшін өтінішіңізді бере аласыз. Өтінішіңізді әкімшілер қарайды.';

  @override
  String get bagimsizCody => 'Тәуелсіз Коди';

  @override
  String konumHatasiE(Object e) {
    return 'Орын қатесі: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Жылу картасына арналған бөлім әлі жарияланған жоқ.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Құпия сөзді қалпына келтіру сілтемесі электрондық поштаға жіберілді. Кіріс жәшігін және спам қалтасын тексеріңіз.';

  @override
  String get yazmayaDevamEtmekIcin => 'Жазуды жалғастыру үшін басыңыз';

  @override
  String get yorumunuBegendi => 'пікіріңіз ұнады.';

  @override
  String get studyoAraclari => 'Студия құралдары';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Қараңғылық келеді, дайындалу керек.';

  @override
  String get turkce => '🇹🇷 түрік';

  @override
  String get yeniKoleksiyonOlustur => 'Жаңа жинақ жасау';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Құттықтаймыз! Жоғалған қазынаны орманның тереңінен тауып, байып кеттің.';

  @override
  String get yazarAbonesi => 'АВТОР ЖАЗЫЛУШЫ';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Сіз блоктағыңыз келетін пайдаланушының профиль бетіне және мәзірден өтіңіз';

  @override
  String get ozelLinkUrl => 'Арнаулы сілтеме URL';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Кітапхананы тексеру қатесі: $e';
  }

  @override
  String get str1Bolum1 => '1-бөлім';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Firebase инициализациясы орындалмады – аутентификацияны өткізіп жіберу';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] сіздің постыңыздан дәйексөз келтірді: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'Медиатор — бәрі бақытты болсын';

  @override
  String get turkceAhmetemel => 'түрік (Ахмет/Эмель)';

  @override
  String get codexKullanimKosullariVe =>
      'Кодексті пайдалану шарттары және қауымдастық нұсқаулары.';

  @override
  String get coinGelir => 'Монета және кіріс';

  @override
  String get devamEtmekIcinRecord => 'Жалғастыру үшін\\жазыңыз.';

  @override
  String get hazirlaniyor => 'Дайындалуда...';

  @override
  String get moderasyonBasvuru => 'МОДЕРАЦИЯ ЖӘНЕ ҚОЛДАНУ';

  @override
  String get codexAiLetsYou =>
      'Codex AI жасанды интеллект арқылы оқиға кейіпкерлерімен сөйлесуге мүмкіндік береді. AI моделі (Codex AI 2B) толығымен сіздің құрылғыңызда жұмыс істейді, интернетті қажет етпейді және деректер телефоныңыздан ешқашан кетпейді. Оқиға мәліметтері бетінен кейіпкерлер чатын ашыңыз.';

  @override
  String get iniKesfet => 'Ашу';

  @override
  String get platformIstatistikleri => 'Платформа статистикасы';

  @override
  String get charactername => 'таңба атауы';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Есептік жазбаңызды біржола жойыңыз. Бұл әрекетті қайтару мүмкін емес.';

  @override
  String get sadeceAbonelerIcin => 'Тек жазылушыларға арналған';

  @override
  String get buyuBilgiGuctur => 'Сиқыр – білім – күш';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Түпнұсқа сериясының әңгімелеріндегі кейбір тараулар құлыпталған болуы мүмкін. Бұл бөлімдерді тиындарды жұмсау арқылы ашуға болады. Құлыпталған бөлімді басқан кезде монеталардың қажетті мөлшері көрсетіледі. Егер сізде қаражат жеткіліксіз болса, Coin Store дүкеніне кіріңіз\\';

  @override
  String get ilgiAlanlariTurler => 'Қызығушылықтар мен жанрлар';

  @override
  String get ozelAbonelikSistemiIle =>
      'Арнайы жазылым жүйесі арқылы табыс табуды бастаңыз.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Codex көмегімен жасалған';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Жалпы $sortedEntries.ұзындығы Әртүрлі тіл';
  }

  @override
  String get firstappearance => 'бірінші көрінісі';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Көпшілікті шабыттандырады';

  @override
  String get toplamOkunma1 => 'ЖАЛПЫ ОҚЫЛУ';

  @override
  String get secenekEklenmemisYolKesik => 'Опциялар қосылмаған (тұйық нүкте)';

  @override
  String get oGeceSokakLambalari1 =>
      'Сол түні көше шамдары сөнбеді. Бірақ қараңғылық бұрынғыдан да өткір болды.';

  @override
  String get ask1 => 'махаббат';

  @override
  String get hikayenizeCarpiciBirIsim => 'Әңгімеңізге әсерлі атау беріңіз';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return '$userName ҮШІН АРНАЙЫ ХАБАР';
  }

  @override
  String get henuzBirBolumYok => 'Әлі тараулар жоқ';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.араб';
  }

  @override
  String get mesajlarCodex => 'Хабарламалар - Codex';

  @override
  String get kullaniciAdiHandle => 'Пайдаланушы аты (@handle)';

  @override
  String get appStoreUzerinden => 'App Store арқылы';

  @override
  String get anaKarakterler => 'НЕГІЗГІ КИІМДЕР';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.құны Монета';
  }

  @override
  String get baslik => 'ТАҚЫРЫП *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Автор келесі тарауды ең көп дауыс жинаған нұсқаға сәйкес жазады! ($poll.totalVotes берілген дауыс)';
  }

  @override
  String get efektlerUygulaniyor => 'Әсерлер қолданылады...';

  @override
  String get muzikManuelOlarakDurduruldu => 'Музыка қолмен тоқтатылды.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Оқырмандарды қызықтыратын қысқаша сипаттама жазыңыз. Бұл сіздің әңгімеңіздің көрнекі мәтіні...';

  @override
  String get hikayeTaslagaAlindi => 'Әңгіме құрастырылған';

  @override
  String hataEmessage(Object e) {
    return 'Қате: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(Қозғалтқыш іске қосылмады)';

  @override
  String get icgudumeGuvenirim => 'Мен инстинктіме сенемін';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return '$coinCost монетасымен құлыпты ашыңыз';
  }

  @override
  String get kahramaninZihninden => 'БАТЫРДЫҢ ОЙЫНАН';

  @override
  String get enCokOkunanlar => 'ЕҢ ОҚЫҒАН';

  @override
  String get birKullanici => 'пайдаланушы';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Иә! Автор ретінде тарауларыңызға дауыстық жазбаларды қосуға болады. Оқырмандар тарауды оқу барысында автордың дауыстық жазбасын тыңдай алады. Бұл қасиет оқырман мен жазушы арасындағы байланысты нығайтады.';

  @override
  String get fransizcaFrancais => '🇫🇷 Француз (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Конфигурацияны жүктеу қатесі: $e';
  }

  @override
  String get populerYazarlar => 'Танымал авторлар';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Жаңа көркем әдебиеттер, тікелей тараулар жазыңыз және оқырмандарыңызды арттырыңыз.';

  @override
  String yorumHatasiE(Object e) {
    return 'Түсініктеме қатесі: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Жалынды махаббаттар, ұмытылмас кездесулер және күшті эмоциялар';

  @override
  String get premiumOnly => 'Тек премиум';

  @override
  String get seniEnIyiTanimlayan => 'Қай қасиет сізді жақсырақ анықтайды?';

  @override
  String get uyeliginizAktif => 'Мүшелігіңіз белсенді';

  @override
  String get cografiKonum => 'ГЕОГРАФИЯЛЫҚ ОРН';

  @override
  String get kararNoktasi => 'ШЕШІМ ҚАБЫЛДАУ НҮКТЕГІ';

  @override
  String get example1WeekEarly =>
      'Мысал: тарауларға 1 апта ерте қол жеткізу, кейіпкерлерді атау құқығы...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Хабар алмасуды бастау немесе жаңа сөйлесуді ашу үшін сол жақ тақтаны пайдаланыңыз.';

  @override
  String get editorunVitrini => 'РЕДАКТОРДЫҢ КӨРСЕТКІШІ';

  @override
  String get paylastiginBirSeyiBegendi => 'сіз бөліскен нәрсе ұнады';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Сіз бұл пайдаланушымен әрекеттесе алмайсыз.';

  @override
  String get str0Coin => '] ?? 0 COIN';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count пайдаланушылары (% $count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'көмекке шақыру';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Сиқырлы патшалықтар, айдаһарлар және аңызға айналған саяхаттар';

  @override
  String get bolumBitirmeOrani => 'Бөлімдерді аяқтау көрсеткіші';

  @override
  String get yetersiz => 'ЖЕТІСІЗ';

  @override
  String get alintiBegeni => 'Дәйексөз / лайк';

  @override
  String get sonAktiviteler => 'СОҢҒЫ ӘРЕКЕТТЕР';

  @override
  String get codexOrijinal => 'КОДЕКС ТҰПНЫ';

  @override
  String get ingiltere => 'Англия';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Тексерілген автор белгісін алу арқылы сенімділікті арттырыңыз.';

  @override
  String get gunlukOkuma => 'Күнделікті оқу';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Қолданбаға пайдаланушыларды тарту үшін эмодзилері бар қызықты хабарландыруларды жіберіңіз.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Оқырмандар дауыс бере алатын бөлімнің соңына сауалнама қосыңыз.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Мәтінді шығару қатесі: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Шығару қатесі: $e';
  }

  @override
  String get yasDagilimi => '🎂 ЖАСТЫ БӨЛУ';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Табыс туралы кеңес: Сіздің конверсия мөлшерлемесі $conversionRate.toStringAsFixed(1)%! Бір эпизод үшін монета құны: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Премиум күйді тексеру сәтсіз аяқталды: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 ГЕНДЕРЛІК БӨЛУ';

  @override
  String get birKullanici1 => 'Пайдаланушы';

  @override
  String get henuzBirMesajlasmaGecmisi => 'Хабар алмасу тарихы әлі жоқ.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM тыңдаушы қатесі: $e';
  }

  @override
  String get normalBolumUcreti => 'Қалыпты бөлімнің ақысы';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Оқиға сипаттамасы әлі қосылмаған.';

  @override
  String get sesNetlestirme => 'Дауысты нақтылау';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Мұқаба суретін таңдау қатесі: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Жинаққа қосу';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Жіберілді!';
  }

  @override
  String get seviyeAtladin => 'СІЗ ДЕҢГЕЙГЕ ЖОҒАРТТЫҢЫЗ! 🎉';

  @override
  String get birGruptaHangiRolu => 'Сіз топта қандай рөл атқарасыз?';

  @override
  String get finansMagaza => 'ҚАРЖЫ ЖӘНЕ ДҮКЕН';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Жоғарғы оң жақ мәзірдегі тартпа мәзіріндегі тақырыпты ауыстырып қосқышты пайдаланып түнгі режим мен күндізгі режим арасында ауысуға болады.';

  @override
  String get enCokTakipciliYazarlar => 'ЕҢ КӨРСЕТІЛГЕН АВТОРЛАР';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(контекст)!.параграф $AppLocalizations! + 1 - $AppLocalizations.of(контекст)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Ол өз бөлігін сыйға тартты!';

  @override
  String get firtinaHerSeyiYok =>
      'Дауыл бәрін жойып жіберді. Сіз енді осы аралдың жаңа билеушісісіз...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Codex қолданбасында осы тамаша интерактивті оқиғаны оқыңыз: $storyTitle';
  }

  @override
  String get akisKayip => 'Ағын және жоғалту';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Трендті алу қатесі: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis => 'Өмірбаяны әлі қосылмаған.';

  @override
  String get coinprice => 'монетаБағасы';

  @override
  String get sonYildizGemisi => 'Соңғы жұлдызды кеме';

  @override
  String get iyiBirBaslikVe =>
      'Жақсы тақырып пен түйіндеме оқырманды 60% көбірек тартады. Қысқа және тартымды жазыңыз.';

  @override
  String get profileimg => 'profileImg';

  @override
  String get ozgurluk => 'еркіндік';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Егер сіз кетсеңіз, тіркеуіңіз жойылады. Сіз сенімдісіз бе?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Арнайы премиум бейджик профиліңізде және пікірлеріңізде пайда болады.';

  @override
  String get isvicre => 'Швейцария';

  @override
  String bolumDocid(Object doc) {
    return 'Бөлім $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'ЕҢ КӨП ПІКІРЛЕР';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Қызыл планетадағы өмірдің алғашқы қадамдары.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Чат құру қатесі: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Бұл аймақ туралы әзірге егжей-тегжейлі шежіре де, түсініктеме де жоқ.';

  @override
  String get yukle => 'Жүктеп салу';

  @override
  String get efsaneOlarakHatirlananBir => 'Аңыз болып есте қалған батырмен';

  @override
  String get hataOlustu1 => 'Қате орын алды:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Біздің дайын үлгіні пайдаланып, нөлден бастауға немесе тарихыңызды бірнеше секунд ішінде орнатуға болады.';

  @override
  String get girisYapKayitOl => 'Кіру / Тіркелу';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Алдыңғы қатарда алынған хабарлама: $message.хабарлама?.тақырып';
  }

  @override
  String get odayiYenidenAdlandir => 'Бөлменің атын өзгерту';

  @override
  String get onemliBilgilendirme => '⚠️ МАҢЫЗДЫ АҚПАРАТ';

  @override
  String get isimsizDugum => 'Атаусыз түйін';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 ай бұрын';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Тіркелгі құпия сөзін қауіпсіз жаңартыңыз.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Сізде әлі оқу тарихы жоқ.\\nӘңгімені оқи бастаңыз!';

  @override
  String bolumI11(Object i) {
    return 'Бөлім $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'ТӘУЕКЕЛДІ ТАСТАУ НҮКТЕГІ';

  @override
  String get gizliGucSessizceHallederim =>
      'Жасырын күш - мен оны тыныш ұстаймын';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Көзіңізді ашқанда бейтаныс аралға тап болдыңыз. Алдыңызда екі жол бар...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Қош келдіңіз, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google кіру қатесі: $e';
  }

  @override
  String get cikVeSil => 'Шығу және жою';

  @override
  String get codexIkiAnaHikaye =>
      'Codex екі негізгі әңгіме пішімін ұсынады:\\n\\n• Қалыпты әңгіме: тарауларды дәстүрлі кітап стилінде жазу.\\n• Чат әңгімесі: хабар алмасу пішімінде әңгімелеу (WhatsApp стиліндегі диалог).\\n\\nЕкі форматта да тарауларды қосуға, өңдеуге және жариялауға болады.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Codex Premium ай сайынғы жазылымы мыналарды қамтамасыз етеді:\\n\\n• Жарнамасыз тәжірибе\\n• Ай сайын 45 Codex монетасы\\n• Профильдегі және пікірлердегі эксклюзивті премиум белгішесі\\n\\nЖазылым Google Play арқылы басқарылады.';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X пайдаланушы аты';

  @override
  String get bolumSayisi => 'Эпизодтардың саны';

  @override
  String get kitaplikta => 'кітапханада';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Оқырман қабылдай алатын 2 түрлі шешімді көрсетіңіз.';

  @override
  String get yazarOnaylariMaviTik => 'Авторды мақұлдау (Көк белгі)';

  @override
  String get yayinlananHikaye => 'ЖАРИЯЛАНҒАН ӘҢГІМЕ';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Қолданбаны ашатын пайдаланушыларға арнайы хабарландыруды көрсету үшін жоғарыдан басыңыз.';

  @override
  String get yayinlaniyor => 'Жариялануда...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price Монета/ай';
  }

  @override
  String get farkliHesaplaGirisYap => 'Басқа тіркелгімен кіру/шығу';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Бұл хабарлама платформадағы барлық пайдаланушыларға ерекшеліксіз жіберіледі. Мұқият пайдаланыңыз.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Уақыт өтіп жатыр. Біз шындықты табамыз ба?';

  @override
  String get yazarStudyosu1 => 'WRITER СТУДИЯСЫ';

  @override
  String get secki => 'ТАҢДАУ';

  @override
  String get danismanPlanYaparim => 'Кеңесші — Мен жоспар жасаймын';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Мен ғаламның соңғы шетінде тұрғанымда, артыма қарайтын ештеңе қалмады. Жай ғана сыбырлау және жарқыраған естелік.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Дауыстық жазбаны жүктеп салу қатесі: $e';
  }

  @override
  String get herTurluSoruVe => 'Кез келген сұрақтар мен ұсыныстар үшін';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Тыныш бөлмедегі оқырмандармен синхрондалған жеңіл жаңбыр және lofi ырғағы';

  @override
  String get profilCodex1 => '- Профиль - Кодекс';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Музыканы ойнату қатесі: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Тарау туралы пікір жазу үшін оқу экранының төменгі жағындағы түсініктеме белгішесін түртіңіз. Сондай-ақ, нақты бөлімге тікелей кірістірілген түсініктеме қалдыру үшін абзацты таңдауға болады.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Кеше $DateFormat.Hm().формат(күн)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 Көзге демалу (көк жарық сүзгісі)';

  @override
  String get podcastTarzi => 'подкаст стилі';

  @override
  String get tumHikayeler => 'Барлық әңгімелер';

  @override
  String get baslangic => 'Бастау';

  @override
  String get kararAnketiEkle => 'Шешім сауалнамасын қосыңыз';

  @override
  String get buttonInTheBottom =>
      'жаңа әңгіме жасау үшін төменгі мәзірдегі түймешігін басыңыз. Тақырыпты, мұқаба суретін, санатты, тегтерді және кейіпкер туралы ақпаратты қосыңыз. Содан кейін біреуін таңдаңыз';

  @override
  String get dileGoreBildirimGonder => 'ТІЛ БОЙЫНША ХАБАРЛАМА ЖІБЕРУ';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Негізгі бетте немесе Зерттеу бөлімінде оқиғаны басыңыз. Оқиғаның егжей-тегжейлі бетінде';

  @override
  String get oGeceSokakLambalari2 =>
      'Сол түні көше шамдары сөнбеді. Бірақ қараңғылық бұрынғыдан да өткір болды ...';

  @override
  String get interaktif => 'интерактивті';

  @override
  String get codexYazari => 'Кодекстің авторы';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Сырғытуларды оқу қатесі (Ережелерді тексеру): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Осы авторға жазылу арқылы сіз эксклюзивті эпизодтарға, сахна артындағы мазмұнға және автор қауымдастығы артықшылықтарына қол жеткізесіз.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inHourss бұрын';
  }

  @override
  String get comez => 'бастаушы';

  @override
  String get introduceTuCorreoPara =>
      'Recibir un enlace de restablecimiento үшін recibir correo енгізіңіз.';

  @override
  String get dileGoreBildirim => 'Тіл бойынша хабарландыру';

  @override
  String get topluAlimdaBolumUcreti => 'Жаппай сатып алу үшін бөлім ақысы';

  @override
  String get fotograf => 'фото';

  @override
  String get donusumOrani => 'Конверсия жылдамдығы';

  @override
  String get kategoriSecin => 'Санатты таңдаңыз';

  @override
  String get netGelirYazaraKalan => 'Таза кіріс (авторға қалдырылған)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'Аудио баяндауы бар тарауларда премиум аудио ойнатқыш ашылады. Ол караоке стиліндегі мәтінді қадағалау, эквалайзер, бетбелгі қою, жылдамдықты басқару, ұйқы таймері және жүктеп алу сияқты мүмкіндіктерді ұсынады.';

  @override
  String get geceOkumalari => 'Түнгі оқулар';

  @override
  String get ahmetYilmaz => 'Ахмет Йылмаз';

  @override
  String get anExclusiveBadgeAppears =>
      'Эксклюзивті бейдж профиліңізде және пікірлеріңізде пайда болады.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'Бұл әңгіме тегін. Монеталарды табуды бастау үшін параметрлердегі баға опцияларын өзгертіңіз.';

  @override
  String get kullaniciDuzeltildi => '] пайдаланушы түзетілді.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Мұнда бәрі көрінгеннен әлдеқайда өзгеше...';

  @override
  String get genelBakis => 'ШОЛУ';

  @override
  String countKisi(int count) {
    return '$count адамдар';
  }

  @override
  String hataE1(Object e) {
    return 'Қате: $e';
  }

  @override
  String get secenekB => 'В нұсқасы';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:саид|сұрады|айқайлады|сыбырлады|деді)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODEX COIN';

  @override
  String get codexCoinsAreThe =>
      'Codex монеталары қолданбадағы виртуалды валюта болып табылады. Оларды мына жолдар арқылы табуға болады:\\n\\n• Күнделікті кіру\\n• Әңгімелерді оқу\\n• Шығу\\n• Жетістік белгілерін алу\\n• Көшбасшылар тақтасындағы жоғары рейтинг\\n\\nСонымен қатар Google Play арқылы Coin Store дүкенінен монеталарды сатып алуға болады.';

  @override
  String get yonetDuzenle => 'Басқару және өңдеу';

  @override
  String get sonSoruSeninHikyen =>
      'Соңғы сұрақ: Сіздің тарихыңыз қалай аяқталуы керек?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Түймені басу арқылы оқуды бастауға болады. Оқу экранында мәтін өлшемін, қаріпті, жол аралығын және оқу тақырыбын (Ашық, Қараңғы, Сепия, Қағаз) өзгертуге болады.';

  @override
  String get tamamlandi1 => 'аяқталды';

  @override
  String get takipciler => 'ізбасарлары';

  @override
  String get dugum => 'Түйін';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Өз тарихыңызды жазу, қауымдастықпен талқылау және т.б. үшін бізге қосылыңыз.';

  @override
  String get premiumEserinizBulunmuyor => 'Сізде премиум жұмыс жоқ';

  @override
  String get huzun => '#қайғы';

  @override
  String get buyukSavaslarVeZaferler => 'Ұлы шайқастар мен жеңістер';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [ДИАГНОСТИКА] ProfileCheckWrapper -> Толық профиль экранын қайтару';

  @override
  String get takipEt => 'ҚОЛДАНУ';

  @override
  String get noPremiumStoriesYet => 'Әлі Premium Stories жоқ';

  @override
  String get turkceTr => 'Түрік (TR)';

  @override
  String get islemler => 'Мәмілелер';

  @override
  String get dengeliOkuma => 'ТЕҢГЕРТТІ ОҚУ';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Өткен күннің көлеңкелері артымыздан келеді...';

  @override
  String get ortKalmaSuresi => 'Орт. Тұру ұзақтығы';

  @override
  String get kufur1 => 'ант беру1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Бөлім: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Бұл авторға жақсырақ әңгімелер шығаруға және оған қолдау көрсету арқылы жаңа дүниелер жасауға көмектесіңіз! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Өзіңіздің әңгімеңізді жарияланған оқиғамен байланыстырыңыз.';

  @override
  String get aktifKullanicilarGorecek => 'Белсенді (пайдаланушылар көреді)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders осы бөлімде оқиды';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Ашу - Кодекс';
  }

  @override
  String get butonunaTiklayin => 'түймешігін басыңыз.';

  @override
  String get sanaAnlatmamGerekenBuyuk => 'Саған айтар үлкен сырым бар...🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount адамдар қазір бұл оқиғаны сізбен бірге оқып жатыр';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Талқылаулар - Кодекс';
  }

  @override
  String get channelNameOnProfile => 'Профильдегі арна атауы';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Бастапқы хабарлама қатесі: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'КҮНДІҢ БЕЛСЕНДІ ОҚУ САҒАТТАРЫ';

  @override
  String get profilimCodex => 'Менің профилім - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'түймесін басу арқылы сіз оқыған барлық оқиғаларды, қалдырған соңғы эпизодты және оқу уақытын көре аласыз.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [ДИАГНОСТИКА] ProfileCheckWrapper -> Негізгі экранды қайтару!';

  @override
  String get bunuOkuyanlarSunuDa => 'Мұны оқыған адамдар да оқиды';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Пайдаланушылар қолданбаны немесе веб-сайтты ашқанда пайда болатын хабарландыруларды, олардың ұзақтығын және көру/басу жылдамдығын осы жерден басқарыңыз.';

  @override
  String get banaGercektenGuveniyorMusun => 'Сіз маған шынымен сенесіз бе?';

  @override
  String get yazaski => 'Жазғы махаббат';

  @override
  String get kagit1 => 'қағаз';

  @override
  String get chaptersWithAudioNarration =>
      'Аудио баяны бар тараулар караоке стиліндегі мәтінді бақылау, эквалайзер, бетбелгі қою, жылдамдықты басқару, ұйқы таймері және жүктеп алу опциялары бар премиум аудио ойнатқышты ашады.';

  @override
  String get isimsizEser => 'Атаусыз жұмыс';

  @override
  String get henuzHikayeBulunamadi => 'Әзірге ешқандай әңгімелер табылмады';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Explore - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Көзіңізді жұмған кезде еститін дыбыс шын мәнінде өткеннің үнсіз айқайы.';

  @override
  String get kullaniciYok => 'Пайдаланушылар жоқ!';

  @override
  String get str1824Yas => '18 - 24 жас';

  @override
  String get yorumOrani => 'Пікір бағасы';

  @override
  String get isimsizKitap => 'Атаусыз кітап';

  @override
  String get muzikJustaudioIleBaslatildi =>
      'Музыка just_audio арқылы басталды.';

  @override
  String get terkNoktasi => '🔴 Бас тарту нүктесі';

  @override
  String get italya => 'Италия';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Монеталар';
  }

  @override
  String get sistemYapilandirma => 'ЖҮЙЕ ЖӘНЕ КОНФИГУРАЦИЯ';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinutes минут бұрын';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'Сіз бос уақытыңызда не істейсіз?';

  @override
  String get ara => 'Іздеу...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours сағат бұрын';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Монеталар';
  }

  @override
  String get acilisPopupDuyurulari => 'Қалқымалы хабарландыруларды ашу';

  @override
  String get zorBirKararVermek =>
      'Сізге қиын шешім қабылдау керек. Не істесең де?';

  @override
  String get paylastiginBirSeyiBegendi1 => '] сіз бөліскен нәрсе ұнады.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin => 'Ол қамалдағы құпия есікті ашсын';

  @override
  String get sistemMesaji => 'Жүйелік хабар';

  @override
  String get codex => 'Кодекс ✨';

  @override
  String get hedefDil => 'Мақсатты тіл';

  @override
  String get ozet => 'ТҮЙІН';

  @override
  String get satislar => 'САТУ';

  @override
  String get odemeler => 'ТӨЛЕМДЕР';

  @override
  String get magaza => 'ДҮКЕН';

  @override
  String get belirtmekIstemiyorum => 'Айтпағанды жөн көр';

  @override
  String get sohbetEt => 'Чат';

  @override
  String get begeni => 'Ұнайды';

  @override
  String get yeniYanit => 'Жаңа жауап';

  @override
  String get konumIzniReddedildi => 'Орынды анықтау рұқсаты қабылданбады';

  @override
  String get harikaBirHikayeYaz => 'Керемет әңгіме жазыңыз!';

  @override
  String get paylas => 'Бөлісу';

  @override
  String get yolunSonuBelirsiz => 'Жолдың соңы белгісіз...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Табыс, сатып алу және жауапкершілік';

  @override
  String get codexWrapped1 => 'Кодекске оралған';

  @override
  String get memberAddedSuccessfully => 'Мүше сәтті қосылды!';

  @override
  String get addMember => 'Мүше қосу';

  @override
  String get searchByUsername => 'Пайдаланушы аты бойынша іздеу...';

  @override
  String get shareChannel => 'Арнаны бөлісу';

  @override
  String get addMembers1 => 'Мүшелерді қосу';

  @override
  String get editChannel1 => 'Арнаны өңдеу';

  @override
  String get deleteChannel => 'Арнаны жою';

  @override
  String get thisActionCannotBeUndone => 'Бұл әрекетті қайтару мүмкін емес';

  @override
  String get deleteChannel1 => 'Арнаны жою керек пе?';

  @override
  String get leaveChannel => 'Арнадан шығу';

  @override
  String get youWillNoLongerReceiveMessages =>
      'Сіз бұдан былай хабарларды алмайсыз';

  @override
  String get leaveChannel1 => 'Арнадан шығу керек пе?';

  @override
  String get inviteOthersToJoin => 'Басқаларды қосылуға шақырыңыз';

  @override
  String get channelId => 'Арна идентификаторы';

  @override
  String get channelIdCopiedToClipboard =>
      'Арна идентификаторы алмасу буферіне көшірілді';

  @override
  String get channelOwner => 'АРНА ИЕСІ';

  @override
  String get roomManagement => 'БӨЛМЕНІ БАСҚАРУ';

  @override
  String get changePassword1 => 'Құпия сөзді өзгерту';

  @override
  String get detayPaneli => 'Мәліметтер тақтасы';

  @override
  String get dilLanguage => 'Тіл';

  @override
  String get hedefDil1 => 'Хедеф Диль:';

  @override
  String get sistemiOnar => 'Жөндеу жүйесі';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Оқырмандарды тарту үшін әсерлі сөйлем немесе дәйексөз жазыңыз.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Қысқа субтитр немесе контекст қосуға болады.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Арнаулы фондық фотосуретті жүктеп салыңыз немесе түс градиенттерін реттеңіз.';

  @override
  String get hikayenizeCarpiciBirIsimVerin => 'Әңгімеңізге әсерлі атау беріңіз';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Бұл оқиғаның авторлық құқығы маған тиесілі.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Бұл әңгіме ересектерге арналған мазмұнды қамтиды.';

  @override
  String get codexOriginals1 => 'Codex түпнұсқалары';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Қоғамдастықтың ең көп оқылған және талқыланатын оқиғалары';

  @override
  String get enCokOkunan10Hikaye => 'Ең көп оқылған 10 әңгіме';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Сиқыр, шытырман оқиға, мектеп және иммерсивті ғаламдар';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Жоғары бағаланған, жасырын асыл тастар ашылуын күтуде';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Тіркелгі қауіпсіздігін және пайдаланушы теңшелімдерін басқарыңыз.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Жұмыстарыңыздан табыс табыңыз, авторлық мәртебеңізді жаңартыңыз және оқиғаларға қосылыңыз.';

  @override
  String get toplulukEtkinlikler => 'Қауымдастық және оқиғалар';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Платформа ережелері, пайдалану шарттары және құпиялылық саясаты.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Жүйені басқару, модерация, қаржы және көрме құралдарына қол жеткізіңіз.';

  @override
  String get kutuphane => 'Кітапхана';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'Роман немесе фантастика жасаңыз';

  @override
  String get bolumHediyesi => '🎁 Бөлім Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Бұл арна қолданбадағы ескертулерге арналған.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Құрылғы тіліне негізделген эмодзи хабарландыруларын жібереді.';

  @override
  String get addPeopleToRoom => 'Бөлмеге адамдарды қосыңыз';

  @override
  String get searchMembers1 => 'Мүшелерді іздеу';

  @override
  String get noAccessibleMembersFound => 'Қолжетімді мүшелер табылмады.';

  @override
  String get roomName => 'Бөлме атауы';

  @override
  String get categoryName => 'Санат атауы';

  @override
  String get voiceRoomFree => 'Дауыс бөлмесі (тегін)';

  @override
  String get imageUrlOptional => 'Суреттің URL мекенжайы (қосымша)';

  @override
  String get perdePitch => 'Қадам';

  @override
  String get syncStats => 'Синхрондау статистикасы';

  @override
  String get shareToChannel => 'Арнаға бөлісу';

  @override
  String commentCountYorum(int count) {
    return '$count Пікірлер';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Stories • $stories Жазушылар';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Codex көмегімен жасалған';
  }

  @override
  String priceCoinAy(String price) {
    return '$price Монеталар/ай';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes мин';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Сөздер';
  }

  @override
  String durumStatus(String status) {
    return 'МӘРТЕБЕСІ: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'ЛОГО ӨЛШЕМІ: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'КҮНІ: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Тегті теріп, Enter пернесін басыңыз';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Таңба атын енгізіп, Enter пернесін басыңыз';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Эксклюзивті серияларды тек Codex-те оқи аласыз';

  @override
  String codexWrappedYear(String year) {
    return 'Кодекске оралған $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 Кодекспен оралған $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'Маркер $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'Мен $nameмын! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ Жүйе жөнделді: $result';
  }

  @override
  String get varsayilan => 'Әдепкі';

  @override
  String get ornBolum4tenDiyalog => 'Мысалы, 4-тараудағы ұмытылмас диалог...';

  @override
  String get profilFotografiSubtitle =>
      'Әңгімелеріңіз бен пікірлеріңізде пайда болатын дөңгелек аватар.';

  @override
  String get kapakFotografiSubtitle =>
      'Профильдің жоғарғы жағында көрінетін кең көрнекі. Ұсынылған: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName сізге \"$senderName\" тарауын сыйға тартты!';
  }

  @override
  String get birOkur => 'Оқырман';

  @override
  String get codysStudyo => 'CODY\'S СТУДИЯСЫ';

  @override
  String get yeniCodysTeaserOlustur => 'Жаңа Кодидің тизерін жасаңыз';

  @override
  String get codysYayinla => 'Коди жариялау';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Explore сайтында Кодидің тизерін жариялаңыз';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Story Connection (қосымша)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Кодидің тизерін жарияланған оқиғаларыңыздың біріне байланыстырыңыз.';

  @override
  String get alintiTeaserMetni => '2. Дәйексөз және тизер мәтіні';

  @override
  String get yazarNotuAciklama => '3. Автор ескертпесі / Сипаттама (қосымша)';

  @override
  String get gorselDegradeTasarimi => '4. Визуалды және градиентті дизайн';

  @override
  String get bagimsizCodys => 'Тәуелсіз Коди';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Сізде жарияланған оқиғалар жоқ. Сіз сондай-ақ Cody\'s-ті дербес жариялай аласыз.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Cody\'s бөлісу үшін жүйеге кіруіңіз керек.';

  @override
  String get codysBasariylaYayinlandi => 'Коди сәтті жарияланды! 🎉';

  @override
  String get codysOlusturCodex => 'Cody\'s - Codex жасаңыз';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return '\"$title\" түйінін шынымен жойғыңыз келе ме?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" жойылды.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Codex қолданбасында осы таңғажайып интерактивті оқиғаны оқыңыз: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Оқырмандарды баурап алу үшін қысқаша сипаттама жазыңыз. Бұл сіздің әңгімеңіздің көрнекі мәтіні...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Құпия сөзді жасау мүмкін емес: $error';
  }

  @override
  String get buradanBaslaUst => '1. ОСЫ ЖЕРДЕ БАСТАҢЫЗ';

  @override
  String get hikayeSonuUst => 'ӘҢГІМЕ СОҢЫ';

  @override
  String get kararNoktasiUst => 'ШЕШІМ ҚАБЫЛДАУ НҮКТЕГІ';

  @override
  String get son => 'Аяқтау';

  @override
  String get eksik => 'Жоқ';

  @override
  String get baslikZorunlu => 'ТАҚЫРЫП *';

  @override
  String get kategoriZorunlu => 'САНАТ *';

  @override
  String get dilZorunlu => 'ТІЛ*';

  @override
  String get hedefKitle => 'МАҚСАТТЫ АУДЕРИЯ';

  @override
  String get kapakResmiUst => 'Мұқаба суреті';

  @override
  String get orijinal => 'Түпнұсқа';

  @override
  String get isimsizHikaye => 'Атаусыз әңгіме';

  @override
  String get azOnce => 'Дәл қазір';

  @override
  String get begen => 'Ұнайды';

  @override
  String get yorum => 'Түсініктеме';

  @override
  String get hediye => 'Сыйлық';

  @override
  String get geri => 'Артқа';

  @override
  String get yetiskin => 'Ересек';

  @override
  String get karakterler => 'Кейіпкерлер';

  @override
  String get evet => 'Иә';

  @override
  String get hayir => 'Жоқ';

  @override
  String get genel => 'Жалпы';

  @override
  String get detaylar => 'Мәліметтер';

  @override
  String get ayarlar => 'Параметрлер';

  @override
  String get yeniHikayeOlustur => 'Жаңа әңгіме құру';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Әңгімеңіздің негізгі ақпаратын анықтаңыз';

  @override
  String get anonim => 'Анонимді';

  @override
  String get bolumlerUpper => 'ТАРАУЛАР';

  @override
  String get yazarUpper => 'АВТОР';

  @override
  String get yorumlarUpper => 'Пікірлер';

  @override
  String get duetBadge => 'ДУЭТ';

  @override
  String get interaktifUpper => 'ИНТЕРАКТИВТІ';

  @override
  String get goruntulenmeStat => 'Көрулер';

  @override
  String get begeniStat => 'Ұнатады';

  @override
  String get yorumStat => 'Пікірлер';

  @override
  String get kelimeStat => 'Сөздер';

  @override
  String get okumaStat => 'Оқу уақыты';

  @override
  String get yayinTarihiLabel => 'Жарияланған күні';

  @override
  String get durumLabel => 'Күй';

  @override
  String get dilLabel => 'Тіл';

  @override
  String get telifLabel => 'Авторлық құқық';

  @override
  String get hedefKitleLabel => 'Мақсатты аудитория';

  @override
  String get kelimeSuffix => 'сөздер';

  @override
  String get dakikaSuffix => 'мин';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return '$number тарау';
  }

  @override
  String get badgeOriginal => 'Түпнұсқа';

  @override
  String get readsCountSuffix => 'Оқиды';

  @override
  String get likesCountSuffix => 'Ұнатады';

  @override
  String get collectionNightReadsTitle => 'Түнгі оқулар';

  @override
  String get collectionNightReadsSubtitle =>
      'Ұйқы алдында таң қалдыратын жұмбақ және триллер оқиғалары';

  @override
  String get collectionEpicWorldsTitle => 'Эпикалық әлемдер';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Сиқырлы патшалықтар, айдаһарлар және аңызға айналған саяхаттар';

  @override
  String get collectionHeartbeatTitle => 'Жүрек соғысы';

  @override
  String get collectionHeartbeatSubtitle =>
      'Құмарлық романстар, ұмытылмас кездесулер және күшті эмоциялар';

  @override
  String get tagTrailers => '🎬 Трейлерлер';

  @override
  String get tagAudio => '🎙️ Аудио';

  @override
  String get tagNewDiscoveries => '✨ Жаңа ашылулар';

  @override
  String get startCodysFeed => 'Cody\'s арнасын іске қосыңыз';

  @override
  String get firstChapter => '1-тарау';

  @override
  String get untitledBook => 'Атаусыз кітап';

  @override
  String get tagGlobal => 'Ғаламдық';

  @override
  String get enYeni => 'Ең жаңасы';

  @override
  String get sonuc => 'Нәтижелер';

  @override
  String get aboutUs => 'Біз туралы';

  @override
  String get rules => 'Қауымдастық ережелері';

  @override
  String get contact => 'Байланыс және қолдау';

  @override
  String get legalNotice => 'Заңды ескерту';

  @override
  String get aboutUsTitle => 'Кодекс туралы';

  @override
  String get aboutUsContent =>
      'CODEX-КЕ ҚОШ КЕЛДІҢІЗ - ЦИФРЛІ ӘҢГІМЕЛЕРДІҢ БОЛАШАҒЫ\n\n1. БІЗ КІМБІЗ\nCodex – бүкіл әлем бойынша оқырмандар мен авторларға арналған жаңа буын интерактивті әңгімелерді оқу және шығармашылық жазу платформасы. Біз иммерсивті визуалды дизайнды, салаға негізделген баяндау таңдау механикасын, қауымдастық талқылауларын және авторлардың монетизациясын Web, iOS және Android жүйелерінде қол жетімді үздіксіз платформааралық тәжірибеге біріктіреміз.\n\n2. ИНТЕРАКТивті ОҚУ ТӘЖІРИБЕСІ\n- Оқырман таңдауы: негізгі түйісу нүктелерінде оқиға желісін қалыптастырыңыз және балама аяқталуларын зерттеңіз.\n- Коди қысқа дәйексөздері: реттелетін градиент карталарымен жасалған қызықты оқиғаларды, дәйексөздерді және тизерлерді табыңыз.\n- Аудио және баяндау: мазмұнды баяндау дыбысы және саундтректі иммерсивті ойнату арқылы әңгімелерді тыңдаңыз.\n- Тікелей талқылаулар және желідегі түсініктемелер: тікелей тарау параграфтарының ішінде басқа оқырмандармен байланысыңыз.\n\n3. ЖАЗУШЫЛАР ЖӘНЕ ШЫҒАРУШЫЛАР ҮШІН\n- Авторлардың монетизациясы: премиум тарауларды құлыптау, оқырмандарға кеңес беру және эксклюзивті авторлық жазылымдар арқылы әңгімелеріңізден табыс табыңыз.\n- Creator Studio: әңгімелерді жобалаңыз, кейіпкерлер парағын басқарыңыз, тармақ түйіндерін орнатыңыз, аналитиканы бақылаңыз және тарау құлпын ашу бағасын реттеңіз.\n- Тексерілген авторлық белгілер: беделді арттырыңыз, танымал билбордтарда көріну мүмкіндігіне ие болыңыз және кірісті тікелей банк шотыңызға аударыңыз.\n\n4. Жаһандық қол жетімділік\nCodex лездік аудармасы және жауап беретін веб-дизайнымен 60 жаһандық тілге локализацияланған, бұл әр континенттегі әңгімешілер мен оқырмандарға мүмкіндік береді.\n\nМиссиясы: әр дауысқа өз тарихын айтуға мүмкіндік беру және оқырмандарға шексіз иммерсивті әлемдер беру.';

  @override
  String get communityRulesTitle =>
      'Қауымдастық нұсқаулары және мазмұн ережелері';

  @override
  String get communityRulesContent =>
      'CODEX ҚОҒАМДЫҚ НҰСҚАУЛАРЫ ЖӘНЕ МАЗМҰН САЯСАТЫ\nСоңғы жаңартылған жылы: 2026\n\n1. ҚҰРМЕТ ЖӘНЕ ҚАУІПСІЗДІК\nCodex - бұл шығармашылықпен айналысатын қауымдастық. Біз нөлдік төзімділікті сақтаймыз:\n- Нәсілге, ұлтқа, дінге, мүгедектікке, жынысқа немесе жыныстық бағдарға бағытталған қудалау, қорлау, қорқыту немесе өшпенділік.\n- Доксинг, жеке жеке мәліметтерді бөлісу немесе басқа тұлғаларды немесе жасаушыларды елестету.\n\n2. ЗИЯТКЕРЛІК МЕНШІК ЖӘНЕ ТҰПНЫ ЖҰМЫС\n- Codex сайтында жарияланған түпнұсқа оқиғаларға 100% зияткерлік меншік құқықтарыңызды сақтайсыз.\n- Плагиатқа, көшіруге, нақты рұқсатсыз аударуға немесе авторлық құқықпен қорғалған жұмыстарды жүктеуге қатаң тыйым салынады.\n- Авторлық құқықты қайталап бұзу есептік жазбаның уақытша тоқтатылуына және мазмұнның жойылуына әкеледі.\n\n3. ЖЕТІЛГЕН ЖӘНЕ НЕГІЗГІ МАЗМҰН\n- Ересектерге арналған тақырыптарды қамтитын әңгімелер (зорлық-зомбылық, ашық романтика, психологиялық триллер) жарияланғаннан кейін 18+ ересектер белгісімен дұрыс белгіленуі керек.\n- Белгісіз ашық мазмұн немесе кәмелетке толмағандарға зиян келтіретін мазмұн бірден біржола жойылады.\n\n4. ӘДІЛДІ ПАЙДАЛАНУ ЖӘНЕ ҚОҒАМДЫҚ ТҰРҒЫС\n- Жарнамалық сілтемелері немесе маңызды емес мазмұны бар түсініктеме бөлімдерін, талқылау тақталарын немесе оқу тізімдерін спаммен жібермеңіз.\n- Көрсеткіштерді оқуға, дауыс беруді жасанды түрде арттыруға немесе тіркелгілерді ботингке қатаң тыйым салынады.';

  @override
  String get contactUsTitle => 'Байланыс және анықтама орталығы';

  @override
  String get contactUsContent =>
      'КӨМЕК КЕРЕКПЕ НЕМЕСЕ СҰРАҚТАРЫҢЫЗ БА? БІЗ СІЗ ҮШІН ОСЫНДАМЫЗ\n\n1. РЕСМИ ҚОЛДАУ ЭЛЕКТРОНДЫҚ ПОЧТА\nТехникалық көмек, шот сұраулары, төлем/әмиян сұрақтары немесе жалпы кері байланыс үшін:\n- Электрондық пошта: hello@codexstories.com\n- Әдеттегі жауап беру уақыты: 24-48 жұмыс сағатының ішінде.\n\n2. АВТОРЛЫҚ ЖӘНЕ ТЕКСЕРУГЕ ҚОЛДАУ\nЕгер сіз расталған танымбелгі мәртебесіне, жазылымнан түскен табыс серіктестігіне немесе келісімшарт сұрауларына өтініш білдіретін жазушы болсаңыз:\n- Тақырып жолының префиксі: [Авторды қолдау] немесе [Тексеру сұрауы]\n- Codexappco@gmail.com мекенжайына жіберу\n\n3. АВТОРЛЫҚ ҚҰҚЫҚ ЖӘНЕ DMCA АЛУ ТУРАЛЫ ХАБАРЛАМАЛАР\nCodex-тегі мазмұн сіздің авторлық құқығыңызды бұзады деп ойласаңыз, мынаны көрсетіңіз:\n- авторлық құқықпен қорғалған туындыны анықтау.\n- Бұзатын материалдың URL/Сілтемесі.\n- Меншік құқығын растау және байланыс ақпараты.\n- Тақырыппен hello@codexstories.com мекенжайына жіберіңіз [DMCA хабарламасы].\n\n4. ӘЛЕУМЕТТІК ЖӘНЕ ҚОҒАМДЫҚ\nПлатформа жаңартулары, жазу жарыстары және оқу тапсырмалары үшін ресми арналарымызды бақылаңыз.';

  @override
  String get legalDisclosureFullContent =>
      'ҚҰҚЫҚТЫҚ АҚПАРАТ, МОнетизациялау САЯСАТЫ ЖӘНЕ БАС ТАРТУ\nСоңғы жаңартылған жылы: 2026\n\n1. ЦИФРЛІК ТИЫН ЭКОНОМИКАСЫ\n- Codex арқылы сатып алынған монеталар тек премиум тараулардың, кеңес авторларының құлпын ашу және эксклюзивті мазмұнға қол жеткізу үшін пайдаланылатын виртуалды қолданбадағы тауарлар болып табылады.\n- Виртуалды монеталарда қолма-қол ақша баламасы жоқ және оны қайтару немесе платформадан тыс аудару мүмкін емес.\n\n2. ЖАЗУШЫНЫҢ ТАБЫСЫ ЖӘНЕ ШЫҒАРУ\n- Құлыпталған тараулар, жазылу билеттері және кеңестер арқылы тиын алатын расталған жазушылар Writer Wallet арқылы фиат төлемдерін сұрай алады.\n- Төлем сұраулары ең төменгі алу шегіне, стандартты өңдеуді тексеруге және аймақтық салық ережелеріне сәйкес келеді.\n\n3. ПЛАТФОРМА ТӨЛЕМІ ЖӘНЕ ОПЕРАЦИЯЛЫҚ ШЫҒЫНДАР\n- Codex сервер инфрақұрылымын, бұлттық деректерді сақтауды, төлем процессорының комиссияларын және мүмкіндіктерге үздіксіз қызмет көрсетуді жабу үшін стандартты платформа ақысын сақтайды.\n\n4. ЖАУАПКЕРШІЛІКТЕН БАС ТАРТУ\n- Пайдаланушы жасаған барлық әңгімелер, пікірлер және талқылаулар тек олардың сәйкес авторларының көзқарастарын білдіреді.\n- Codex қызметтің үзіліссіз немесе қатесіз болатынына кепілдік бермейді, бірақ максималды сенімділік пен деректер тұтастығына ұмтылады.';

  @override
  String get webGuestBannerText =>
      'Codex туралы әңгімелер мен тарауларды оқу үшін жүйеге кіріңіз.';

  @override
  String get storyPricingSettings => 'Сюжет бағасының параметрлері';

  @override
  String get manageStory => 'Басқару';

  @override
  String get notificationsSeoDesc =>
      'Codex хабарландырулары және кері байланыс орталығы.';

  @override
  String get notificationsSubtitle =>
      'Әңгімелеріңіздегі белсенділік, өзара әрекеттестіктерді оқу және қауымдастық хабарландырулары';

  @override
  String get markAllReadSuccess =>
      'Барлық хабарландырулар оқылған деп белгіленді.';

  @override
  String get supportAndFeedback => 'Қолдау және кері байланыс';

  @override
  String get noNotificationsYet => 'Әзірге хабарландырулар жоқ.';

  @override
  String get contactCodexTeam => 'Codex командасына хабарласыңыз';

  @override
  String get contactCodexTeamDesc =>
      'Пікіріңізді, мүмкіндік идеяларын немесе техникалық мәселелеріңізді бізбен бөлісіңіз.';

  @override
  String get feedbackSentSuccess => 'Пікіріңіз сәтті жіберілді. Рақмет сізге!';

  @override
  String get loginToViewNotifications =>
      'Хабарландыруларыңызды көру үшін жүйеге кіріңіз';

  @override
  String get leaderboardSeoDesc =>
      'Codex Leaderboard: ең танымал жазушылар, танымал шығармалар және ең белсенді оқырмандар.';

  @override
  String get leaderboardSubtitle =>
      'Ең танымал жазушылар, танымал шығармалар және Кодекстегі ең белсенді оқырмандар';

  @override
  String get metricReads => 'Оқиды';

  @override
  String get liste => 'Тізім';

  @override
  String get alinti => 'Дәйексөз';

  @override
  String get kategorilerVeKanallar => 'Санаттар мен арналар';

  @override
  String get tartismaBaslatAciklama =>
      'Өз ойларыңызды қоғамдастықпен бөлісіңіз, сұрақтар қойыңыз немесе теорияларды талқылаңыз.';

  @override
  String get reklamKoduHtmlScript =>
      'Жарнама коды (HTML / Script / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'жылдам жариялау үшін';

  @override
  String get gundemdekiKonular => 'Танымал тақырыптар';

  @override
  String get ilkTartismayiSenBaslat =>
      'Бұл жерде әлі ешқандай тақырып ашылған жоқ. Бірінші болып талқылауды бастаңыз!';

  @override
  String get etiketEkleHint =>
      'Тегтерді қосу (мысалы, #фантазия, #кейіпкерлер)...';

  @override
  String get tartismaIcerigi => 'Талқылау мазмұны';

  @override
  String get hikayeBagla => 'Story тіркеңіз';

  @override
  String get reklamKoduHint =>
      '<script>...</script> немесе <ins class=\'adsbygoogle\'>...</ins> кодын осы жерге қойыңыз.';

  @override
  String get inceleDetay => 'Зерттеу';

  @override
  String get sohbetlerdeAra => 'Чаттарда іздеу...';

  @override
  String get bannerBaslik => 'Баннер атауы';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Веб-сайтта жергілікті және сценарийлік жарнамаларды орналастыруға мүмкіндік береді.';

  @override
  String get saatOnce => 'сағат бұрын';

  @override
  String get lutfenBirBaslikGirin => 'Тақырып енгізіңіз';

  @override
  String get sponsorlu => 'Демеушілік жасады';

  @override
  String get sponsorluIcerik => 'Демеушілік мазмұн';

  @override
  String get gorsel => 'Сурет';

  @override
  String get kanallardaAra => 'Арналардан іздеу...';

  @override
  String get sen => 'Сіз';

  @override
  String get tartismaBasariylaOlusturuldu => 'Талқылау сәтті жарияланды!';

  @override
  String get oku => 'Оқы';

  @override
  String get tartismaIcerikHint =>
      'Сіздің ойларыңыз қандай? Толық ақпаратты осында жазыңыз...';

  @override
  String get hikayeSec => 'Story таңдаңыз';

  @override
  String get tartismaBasligiHint =>
      'Негізгі тақырыпты қорытындылайтын әсерлі тақырып жазыңыз...';

  @override
  String get sponsorluIcerikAciklama =>
      'Біздің қауымдастық үшін таңдалған ұсыныстар мен жариялаушы хабарландырулары.';

  @override
  String get baglantiPanoyaKopyalandi => 'Сілтеме алмасу буферіне көшірілді!';

  @override
  String get haftaninYazarlari => 'Аптаның жазушылары';

  @override
  String get egik => 'курсив';

  @override
  String get birHataOlustu => 'Қате орын алды';

  @override
  String get teoriVeInceleme => 'Теория және шолу';

  @override
  String get yenile => 'Жаңарту';

  @override
  String get gorselEkle => 'Кескін қосу';

  @override
  String get ayarlarBasariylaKaydedildi => 'Параметрлер сәтті сақталды!';

  @override
  String get lutfenBirIcerikGirin => 'Талқылау мазмұнын енгізіңіз';

  @override
  String get yazarlarYukleniyor => 'Жазушылар жүктелуде...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Арнайы демеуші / жарнамалық баннер параметрлері';

  @override
  String get sonucBulunamadi => 'Нәтиже табылмады';

  @override
  String get ornekBannerAciklama =>
      'мысалы: Біздің жаңа фантастикалық сериалымызды қазір табыңыз!';

  @override
  String get yeniBirTartismaBaslat => 'Жаңа талқылауды бастау';

  @override
  String get iptal => 'Болдырмау';

  @override
  String get dakikaOnce => 'минут бұрын';

  @override
  String get mesajlar => 'Хабарламалар';

  @override
  String get toplulukKurallariKisa =>
      'Спойлерлерді ескертіңіз және авторлық құқықты құрметтеңіз.';

  @override
  String get ornekBannerBaslik => 'мысалы: Аптаның таңдаулы кітабы';

  @override
  String get birKanalSecin => 'Арнаны таңдаңыз';

  @override
  String get reklamAyarlariniKaydet => 'Жарнама параметрлерін сақтаңыз';

  @override
  String get bannerHedefBaglanti => 'Баннерлік мақсатты сілтеме (URL)';

  @override
  String get kanallar => 'Арналар';

  @override
  String get reklamlariEtkinlestir => 'Жарнамаларды қосыңыз';

  @override
  String get tartismaBasligi => 'Талқылау тақырыбы';

  @override
  String get kalin => 'Қалың';

  @override
  String get hikayeAraHint => 'Әңгіменің атауын немесе авторын іздеу...';

  @override
  String get bagliHikaye => 'Қосылған оқиға';

  @override
  String get yeniBirSohbetBaslatin =>
      'Оқырманмен немесе жазушымен сөйлесуді бастау үшін жаңа хабар түймесін іздеңіз немесе пайдаланыңыз.';

  @override
  String get tartismayiYayinla => 'Талқылауды жариялау';

  @override
  String get profil => 'Профиль';

  @override
  String get yazarlikTavsiyesi => 'Жазу бойынша кеңес';

  @override
  String get kod => 'Код';

  @override
  String get reklamYonetimi => 'Жарнамаларды басқару';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Ойларыңызды, теорияларыңызды немесе сұрақтарыңызды қоғамдастықпен бөлісіңіз...';

  @override
  String get reklamYonetimiAciklama =>
      'Веб-сайттағы жарнама және демеушілік кеңістіктерді конфигурациялаңыз.';

  @override
  String get toplulukKurallari => 'Қауымдастық нұсқаулары';

  @override
  String get hikayeHakkinda => 'Әңгіме туралы';

  @override
  String get bannerAciklama => 'Баннер сипаттамасы';

  @override
  String get bannerGorselUrl => 'Баннер суретінің URL мекенжайы';

  @override
  String get direktMesajlar => 'Тікелей хабарламалар';

  @override
  String get kesfet => 'Зерттеу';

  @override
  String get birSohbetSecin => 'Чатты таңдаңыз';

  @override
  String get pulseSixtyLanguagesLiterature => '60 тілдегі әдебиет';

  @override
  String get pulseAudioStoriesAndNarration => 'Аудио әңгімелер және баяндау';

  @override
  String get pulseInteractiveAndCoAuthored => 'Интерактивті және көп авторлы';

  @override
  String get pulseWriterAndReaderClubs => 'Жазушылар мен оқырмандар клубтары';

  @override
  String get appleSignInAdminTitle => 'Apple арқылы кіру';

  @override
  String get appleSignInAdminSubtitle =>
      'Веб және мобильді пайдаланушылар үшін Apple арқылы кіру опциясын көрсету немесе жасыру.';

  @override
  String get secureAuthNote =>
      'Қауіпсіз және шифрланған кіру • Құпиялылығыңыз қорғалған';

  @override
  String get kitapKulubu => 'Кітап клубы';

  @override
  String get yazarlikTavsiyeleri => 'Жазушылық кеңестер';

  @override
  String get karakterAnalizi => 'Кейіпкерді талдау';

  @override
  String get evrenTasarimi => 'Әлемді құру';

  @override
  String get sesliHikayeler => 'Аудио әңгімелер';

  @override
  String get codexUyesi => 'Codex мүшесі';

  @override
  String get tartisma => 'Талқылау';

  @override
  String get tumAkis => 'Барлық таспалар';

  @override
  String get populerVeTrend => 'Танымал және тренд';

  @override
  String get benimBasliklarim => 'Менің тақырыптарым';

  @override
  String get okur => 'Оқырман';

  @override
  String get anladim => 'TUSINDIM';

  @override
  String get baglantiyiKopyala => 'Сілтемені көшіру';

  @override
  String get tartisBaglantiKopyalandi => 'Талқылау сілтемесі көшірілді!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Бұл пікірді жойғыңыз келетініне сенімдісіз бе?';

  @override
  String get yorumuSil => 'Пікірді жою';

  @override
  String get userProfileNotFoundDesc =>
      'Іздеген пайдаланушы профилі жоқ немесе жойылған.';

  @override
  String get accountDeleted => 'Тіркелгі жойылды';

  @override
  String get accountDeletedDesc =>
      'Бұл пайдаланушы тіркелгісін жойған немесе тіркелгі белсенді емес.';

  @override
  String get yazaraAboneOl => 'Авторға жазылу';

  @override
  String get jetonPaketleri => 'Тиын топтамалары';

  @override
  String get codyBaglantisiKopyalandi => 'Cody\'s сілтемесі көшірілді!';

  @override
  String get seckinIcerik => 'Премиум мазмұн';

  @override
  String get yazarProfilineGit => 'ПРОФИЛЬГЕ ӨТУ';

  @override
  String get kayitliKitaplar => 'Сақталған оқиғалар';

  @override
  String get kutuphanemdeAraHint => 'Кітапханадан іздеу (тақырып, автор)...';

  @override
  String get sonEklenenler => 'Жақында қосылғандар';

  @override
  String get sonOkunanlar => 'Жақында оқылғандар';

  @override
  String get dilVeBolge => 'Тіл және аймақ';

  @override
  String get gorselIipucu => 'Сурет кеңесі';

  @override
  String get galeriyiAc => 'Галереяны ашу';

  @override
  String get versiyon => 'Нұсқа';

  @override
  String get bugunKatildin => 'Бүгін қосылды';

  @override
  String get bugunKatildi => 'Бүгін қосылды';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Әзірге ешбір авторға жазылмағансыз.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Сүйікті авторларыңызды қолдау үшін оларға жазыла аласыз.';

  @override
  String get toplamAbonelik => 'Жалпы жазылымдар';

  @override
  String get sizeOzelAvantajlar => 'Сіздің арнайы артықшылықтарыңыз:';

  @override
  String get bolumOkundu => 'тарау оқылды';

  @override
  String get kararSorusu => 'Шешім сұрағы';

  @override
  String get kararSorusuOrnek => 'Мыс: Сара есікті ашуы керек пе?';

  @override
  String get henuzAbonenizBulunmuyor => 'Әзірге жазылушыларыңыз жоқ.';

  @override
  String get satinAlAction => 'САТЫП АЛУ';

  @override
  String get tumunuSatinAl => 'Барлық тарауларды сатып алу';

  @override
  String get tumBolumleriTekSeferdeAc => 'Барлық тарауларды бірден ашу';

  @override
  String get tumBolumlerAcildi => 'Барлық тараулар ашылды! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'Бағалар сәтті жаңартылды! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Тараулар мен топтық ашу бағаларын орнатыңыз';

  @override
  String get yetersizBakiyeHata => 'Қалдық жеткіліксіз немесе қате орын алды.';

  @override
  String get readAction => 'Оқу';

  @override
  String get inceleAction => 'Көру';

  @override
  String get yeniListeOlustur => 'Жаңа тізім жасау';

  @override
  String get koleksiyonOlusturuldu => 'Топтама жасалды!';

  @override
  String get listeyiSil => 'Тізімді жою';

  @override
  String get listeSilindi => 'Тізім жойылды.';

  @override
  String get inLibrary => 'Кітапханада';

  @override
  String get addToLibrary => 'Кітапханаға қосу';

  @override
  String get harikaExclamation => 'Керемет!';

  @override
  String get abonelereSunulanAvantajlar =>
      'Жазылушыларға арналған артықшылықтар:';

  @override
  String get toplamAbone => 'Жалпы жазылушылар';

  @override
  String get communityNewsHeadline => 'Қоғамдастық тынысы';

  @override
  String get communityLiveBadge => 'ТІКЕЛЕЙ';

  @override
  String communityUserJoined(String name) {
    return '$name Codex қатарына қосылды! Қош келдіңіз! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name өзінің алғашқы кітабын жариялады: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name жаңа әңгімемен бөлісті: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» қазір трендте! 🔥';
  }

  @override
  String get communityJustNow => 'Жаңа ғана';

  @override
  String get communityViewAction => 'Көру';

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
  String get exploreSubtitle => 'Оқиғаларды, әлемдерді және авторларды ашыңыз';

  @override
  String get popularGenres => 'Танымал жанрлар';

  @override
  String get genresCountSuffix => 'Жанрлар';

  @override
  String get curatedBadge => 'Таңдаулы';

  @override
  String get topTenBadge => 'ТОП 10';

  @override
  String get trendingRankBadge => 'ТРЕНДТЕ';

  @override
  String get storyCountUnit => 'туынды';

  @override
  String get codexOriginalBadge => 'CODEX ТҮПНҰСҚА';

  @override
  String get newReleases => 'Жаңа шығарылымдар';

  @override
  String get popularAuthors => 'Танымал авторлар';

  @override
  String get anonymousUser => 'Аноним';

  @override
  String get newBadge => 'ЖАҢА';

  @override
  String get chapterDecisionPoll => 'ТАРАУ СОҢЫНДАҒЫ ШЕШІМ САУАЛНАМАСЫ';

  @override
  String get pollClosed => 'Аяқталды';

  @override
  String pollSubtitleDesc(int count) {
    return 'Автор келесі тарауды ең көп дауыс жинаған таңдауға сай жаза алады • $count дауыс';
  }

  @override
  String pollVoteCount(int count) {
    return '$count дауыс';
  }

  @override
  String get endOfChapterPollTitle =>
      'Тарау соңындағы шешім / болжам сауалнамасы';

  @override
  String get addEndOfChapterPoll => 'Тарау соңына сауалнама қосу';

  @override
  String get endOfChapterPollDesc =>
      'Оқырмандар тарау соңында оқиға желісіне дауыс берсін.';

  @override
  String get updateChapterAndPollDesc =>
      'Өзгерістер мен сауалнама баптауларын жаңарту.';

  @override
  String get pollBadge => 'Сауалнама';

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
