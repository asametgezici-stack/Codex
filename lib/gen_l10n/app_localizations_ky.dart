// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kirghiz Kyrgyz (`ky`).
class AppLocalizationsKy extends AppLocalizations {
  AppLocalizationsKy([String locale = 'ky']) : super(locale);

  @override
  String get appName => 'Кодекс';

  @override
  String get codyTitle => 'Коди';

  @override
  String get codySubtitle => 'Серпүү аркылуу жаңы окуяларды табыңыз';

  @override
  String get publish => 'Жарыялоо';

  @override
  String get selectStoryOptional => '1. Окуяны тандаңыз (кошумча)';

  @override
  String get noStoryNeeded => 'Постуңузду окуяга байланыштыруунун кереги жок.';

  @override
  String get independentPost => 'Көз карандысыз пост';

  @override
  String get selectColor => 'Түстү тандаңыз';

  @override
  String get sendMessage => 'Билдирүү катары жөнөтүү';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nМен бул сонун Кодиди Codex колдонмосунан таптым! ✨\nАзыр жүктөп алыңыз: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Коди түзүү';

  @override
  String get livePreview => 'ТИВ АЛДЫН АЛА КӨРҮҮ';

  @override
  String get quoteHint => 'Бул жерге укмуштуудай цитата жазыңыз...';

  @override
  String get gradientPresets => 'Градиент алдын ала орнотуулары';

  @override
  String get codySuccess => 'Коди ийгиликтүү кошулду! 🎉';

  @override
  String get codyEmpty => 'Азырынча Codys жок.';

  @override
  String get saved => 'Сакталган';

  @override
  String get savedTeasersSubtitle => 'Сакталган постторуңуз';

  @override
  String get noSavedTeasers => 'Сиз азырынча бир дагы постту сактай элексиз.';

  @override
  String get readingList => 'ОКУУ ТИЗМЕСИ';

  @override
  String get premiumMembership => 'Премиум мүчөлүк';

  @override
  String get premiumBenefit => 'Чексиз окуу жана жазуу';

  @override
  String get readingHistory => 'Тарыхты окуу';

  @override
  String get coinStore => 'Монета дүкөнү';

  @override
  String get dayMode => 'Күн режими';

  @override
  String get nightMode => 'Түнкү режим';

  @override
  String get helpSupport => 'Жардам & Колдоо';

  @override
  String get shareApp => 'Колдонмону бөлүшүү';

  @override
  String get viewProfile => 'Профильди көрүү';

  @override
  String get shareAppText =>
      'Codex - Окуяларды окуу жана жазуу платформасы\n\nМиңдеген окуяларды таап, өзүңүздүн оюңузду жазыңыз!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Discover';

  @override
  String get noDiscoverContent => 'Азырынча ачыла турган мазмун жок.';

  @override
  String sharedTeaser(String title) {
    return 'Коди бөлүштү: $title';
  }

  @override
  String sentTo(String name) {
    return '$name жөнөтүлдү';
  }

  @override
  String get sendToFriend => 'Доско жөнөтүү';

  @override
  String get searchFriend => 'Досторду издөө...';

  @override
  String get ok => 'макул';

  @override
  String get cancel => 'Жокко чыгаруу';

  @override
  String get delete => 'Жок кылуу';

  @override
  String error(String errorMessage) {
    return 'Ката: $errorMessage';
  }

  @override
  String get loading => 'Жүктөлүүдө...';

  @override
  String get trendingStories => 'Көптөгөн окуялар 🔥';

  @override
  String get bestOfWeek => 'Аптанын мыктысы';

  @override
  String get bestOfWeekDesc => 'Көпчүлүк ушул аптада окушат';

  @override
  String get hiddenGems => 'Hidden Gems';

  @override
  String get hiddenGemsDesc => 'Ачылышын күтүүдө';

  @override
  String get shortAndSweet => 'Кыска жана таттуу';

  @override
  String get shortAndSweetDesc => 'Бир отуруп бүтүрө турган окуялар';

  @override
  String get featuredCollections => 'Өзгөчөлөнгөн жыйнактар';

  @override
  String get freshAuthors => 'ЖАҢЫ АВТОРЛОР 🌟';

  @override
  String get waitingToBeDiscovered => 'АЧЫЛУУНУ КҮТӨБҮЗ 💎';

  @override
  String get whatsYourMood => 'Маанайыңыз кандай?';

  @override
  String get moodSad => 'Кайгылуу';

  @override
  String get moodExciting => 'кызыктуу';

  @override
  String get moodRomantic => 'Romantic';

  @override
  String get moodScary => 'Коркунучтуу';

  @override
  String get moodRelaxing => 'Эс алуу';

  @override
  String get moodMysterious => 'Сырдуу';

  @override
  String get moodFunny => 'Funny';

  @override
  String get processing => 'Иштелүүдө...';

  @override
  String get save => 'Сактоо';

  @override
  String get update => 'Жаңыртуу';

  @override
  String get add => 'кошуу';

  @override
  String get close => 'Жабуу';

  @override
  String get send => 'Жөнөтүү';

  @override
  String get share => 'Бөлүшүү';

  @override
  String get message => 'Кабар';

  @override
  String get linkCopied => 'Шилтеме алмашуу буферине көчүрүлдү';

  @override
  String get edit => 'Түзөтүү';

  @override
  String get remove => 'Алып салуу';

  @override
  String get unknown => 'Белгисиз';

  @override
  String get status => 'Статус';

  @override
  String get reject => 'Четке кагуу';

  @override
  String get pay => 'Төлө';

  @override
  String get price => 'Баасы';

  @override
  String get yes => 'Ооба';

  @override
  String get no => 'жок';

  @override
  String get all => 'Баары';

  @override
  String loginFailed(String error) {
    return 'Кирүү ишке ашкан жок: $error';
  }

  @override
  String generalError(String message) {
    return 'Жалпы ката: $message';
  }

  @override
  String get googleUser => 'Google Колдонуучусу';

  @override
  String get defaultBioReader => 'Салам, мен жаңы окурманмын!';

  @override
  String get defaultBioWriter => 'Салам, мен жаңы жазуучумун!';

  @override
  String get fillAllFields => 'Сураныч, бардык талааларды толтуруңуз.';

  @override
  String get ageRestrictionError =>
      'Бул колдонмону колдонуу үчүн сиз кеминде 13 жашта болушуңуз керек.';

  @override
  String get unknownError => 'Ката кетти, кайра аракет кылыңыз.';

  @override
  String get login => 'Кирүү';

  @override
  String get signup => 'Катталыңыз';

  @override
  String get email => 'Email';

  @override
  String get invalidEmail =>
      'Сиз жараксыз электрондук почта дарегин киргиздиңиз.';

  @override
  String get username => 'Колдонуучунун аты';

  @override
  String get usernameHint => 'Мисалы: китеп курту';

  @override
  String get usernameLengthError => 'Кеминде 4 белги.';

  @override
  String get usernameSpaceError => 'Боштуктарды камтышы мүмкүн эмес.';

  @override
  String get password => 'Сырсөз';

  @override
  String get passwordLengthError => 'Кеминде 6 белги.';

  @override
  String get gender => 'Гендер';

  @override
  String get female => 'Аял';

  @override
  String get male => 'Эркек';

  @override
  String get preferNotToSay => 'Айтпоону жакшы көрөм';

  @override
  String get birthDate => 'Туулган датасы';

  @override
  String get select => 'Тандоо';

  @override
  String get or => 'же';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Каттоо эсебиңиз жокпу? Катталыңыз';

  @override
  String get haveAccountLogin => 'Каттоо эсебиңиз барбы? Кирүү';

  @override
  String get oneLastStep => 'Акыркы кадам! 🎉';

  @override
  String get completeInfoToContinue =>
      'Улантуу үчүн маалыматыңызды толтуруңуз.';

  @override
  String get chooseUsername => 'Колдонуучунун атын тандаңыз';

  @override
  String get completeRegistration => 'Каттоодон өтүңүз';

  @override
  String get loginNeededTitle => 'Кирүү талап кылынат';

  @override
  String get loginNeededSubtitle =>
      'Бул аракетти аткаруу үчүн сиз киришиңиз керек.';

  @override
  String get signInWithGoogle => 'Google менен кириңиз';

  @override
  String get signInWithApple => 'Apple менен кириңиз';

  @override
  String get otherLoginOptions => 'Башка Кирүү параметрлери';

  @override
  String get writerPortal => 'ЖАЗУУЧУ ПОРТАЛЫ';

  @override
  String get continuingStories => 'УЛАНТУУДА';

  @override
  String get completedStories => 'АЯКТАЛДЫ';

  @override
  String get saving => 'САКТАЛУУДА...';

  @override
  String get storyPublished => 'ОКУЯ ЖАРИЯЛАНДЫ!';

  @override
  String get draftCreated => 'ДООР ЖАЗЫЛДЫ!';

  @override
  String get writeNewStory => 'ЖАНЫ ОКУЯ ЖАЗ';

  @override
  String get noCompletedStories => 'Сизде азырынча аягына чыккан окуялар жок.';

  @override
  String get noStoriesYet => 'Сизде азырынча эч кандай окуялар жок.';

  @override
  String get untitled => 'АТАЛБАС';

  @override
  String get draft => 'ДОЛООМ';

  @override
  String get createNewStory => 'ЖАҢЫ ОКУЯ ТҮЗҮҮ';

  @override
  String get create => 'ТҮЗҮҮ';

  @override
  String get selectCover => 'КАПКАНЫ ТАНДОО';

  @override
  String get storyTitleLabel => 'ОКУЯНЫН АТЫ';

  @override
  String get categoriesLabel => 'КАТЕГОРИЯЛАР (1 ГАНА ТАНДОО)';

  @override
  String get selectCategory => 'КАТЕГОРИЯ ТАНДОО';

  @override
  String get selectCategorySingle => 'КАТЕГОРИЯ ТАНДОО (1 гана)';

  @override
  String get heroes => 'БААТЫРЛАР';

  @override
  String get addCharacterName => 'КАРАКТЕР АТЫН КОШУУ';

  @override
  String get targetAudience => 'МАКСАТ АУДИЕНТ';

  @override
  String get adultLabel => 'УЛУУ (18+)';

  @override
  String get descriptionIntro => 'СҮРӨТ / КИРИШҮҮ';

  @override
  String get writeIntroWithAI => 'AI менен киришүү жаз';

  @override
  String get summaryHint =>
      'Окурмандарды кызыктырган киришүү же корутунду жазыңыз...';

  @override
  String get addTagHint => 'Тег кошуу (Enter баскычын басыңыз)';

  @override
  String get copyrights => 'АВТОРДУК УКУКТАРЫ';

  @override
  String get copyrightType => 'АВТОРДУК УКУКТУН ТҮРҮ';

  @override
  String get allRightsReserved => 'Бардык укуктар корголгон';

  @override
  String get allRightsReservedDesc =>
      'Бул чыгармага бардык укуктар авторго таандык. Анын эч бир бөлүгүн уруксатсыз кайра чыгарууга болбойт.';

  @override
  String get publicDomain => 'Коомдук домен';

  @override
  String get publicDomainDesc =>
      'Бул эмгек автордук укуктун чектөөлөрү жок. Аны каалаган адам колдоно, өзгөртүп жана тарата алат.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (аттрибуция)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Башкалар бул чыгарманы авторго тиешелүү баа беришсе, бөлүшө алышат.';

  @override
  String get creativeCommonsNonCommercial =>
      'Creative Commons (Коммерциялык эмес)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Башкалар бул ишти коммерциялык эмес максаттарда гана насыя менен бөлүшө алышат.';

  @override
  String get copyrightAccept =>
      'Мен автордук укуктун эрежелерин окуп чыктым жана менин окуямдын оригиналдуу экенине макулмун.';

  @override
  String get aiRequirementWarning =>
      'Сураныч, AI үчүн аталышты, категорияны жана жок дегенде бир белгини киргизиңиз.';

  @override
  String get aiGenerating => 'AI окуянын киришүүсүн жазып жатат... 🤖';

  @override
  String get introCreated => 'Intro түзүлдү! ✨';

  @override
  String get aiNoResponse => 'AI жооп бере алган жок.';

  @override
  String get draftManagement => 'БАШКАРУУ ДОЛБООРУ';

  @override
  String get published => 'ЖАРЫЯЛАНГАН';

  @override
  String get completed => 'АЯКТАЛДЫ';

  @override
  String get storyCompletedMsg =>
      'Окуя АЯКТАДЫ деп белгиленет.\nБул окуя аяктаганын жана жаңы бөлүмдөр келбей турганын көрсөтөт.\n\nОкуя \"Аятырылды\" өтмөгүнө жылат.';

  @override
  String get storyContinuingMsg =>
      'Окуя УЛАНТУУЧУ деп белгиленип, \"Улантуу\" өтмөгүнө жылдырылат.';

  @override
  String get completeStoryQuestion => 'Толук окуябы?';

  @override
  String get continueStoryQuestion => 'Окуяны улантасызбы?';

  @override
  String get storyCompletedSuccess => 'Окуя аяктады! 🎉';

  @override
  String get storyReactivated => 'Окуя кайра жандырылды.';

  @override
  String get editStoryDetails => 'Окуянын чоо-жайын түзөтүү';

  @override
  String get isStoryPaidQuestion => 'Бул окуя төлөнөбү?';

  @override
  String get publishing => 'Жарыяланууда...';

  @override
  String get storyPublishedSuccess => 'Окуя жарыяланды!';

  @override
  String get chapterUpdated => 'Бөлүм жаңыртылды!';

  @override
  String get chapterAdded => 'Бөлүм кошулду';

  @override
  String get wordCountBonus => '🌟 1000+ сөз! Упайлар топтолду.';

  @override
  String get chapterDeleted => 'Бөлүм өчүрүлдү.';

  @override
  String get deleteStoryQuestion => 'ОКУЯ ЖОК КЫЛСЫНБЫ?';

  @override
  String get deleteStoryWarning =>
      'Бул аракетти артка кайтаруу мүмкүн эмес.\n\n- Окуя маалымат базасынан өчүрүлөт.\n- Бардык бөлүмдөр өчүрүлөт.\n- Окурмандардын китепканаларынан алынып салынат.\n\nИшенесиңби?';

  @override
  String get yesDelete => 'Ооба, жок кылуу';

  @override
  String get generalStats => 'ЖАЛПЫ СТАТИСТИКА';

  @override
  String get totalWords => 'БАРДЫГЫ СӨЗДӨР';

  @override
  String get totalComments => 'ЖАЛПЫ КОММЕНТАРИЙ';

  @override
  String get totalLikes => 'ЖАЛПЫ ЖАКШЫ';

  @override
  String get readDuration => 'ОКУУ УЧАКТЫГЫ';

  @override
  String get chapterInteractionAnalysis => 'БӨЛҮМДӨРДҮН ӨЗ АРА АРАКЕТИН ТАЛДАУ';

  @override
  String get mostRatedChapter => 'ЭҢ БААЛУУ БӨЛҮМ';

  @override
  String get mostCommentedChapter => 'КӨҢҮЛ ЖӨНҮНДӨГӨН БӨЛҮМ';

  @override
  String get scopeAnalysis => 'КОЛДОНУУ ТАЛДАУ';

  @override
  String get longestChapter => 'ЭҢ УЗУН БӨЛҮМ';

  @override
  String get shortestChapter => 'ЭҢ КЫСКАЧА БӨЛҮМ';

  @override
  String get noData => 'Дайындар жок';

  @override
  String get noChaptersAdded => 'ЭЧ БӨЛҮМ КОШУЛГАН ЭМЕС.';

  @override
  String get scheduled => 'ГРАФИКТЕГИ';

  @override
  String get publishToAddChapters =>
      'БӨЛҮМДӨРДҮ КОШУУ ҮЧҮН БИРИНЧИ ОКУЯны ЖАРИЯЛАҢЫЗ.';

  @override
  String get writeNewChapter => 'ЖАҢЫ БӨЛҮМ ЖАЗ';

  @override
  String get untitledChapter => 'Аты жок бөлүм';

  @override
  String get editorLoadError => 'Редакторду жүктөө катасы';

  @override
  String get chapterUpper => 'БӨЛҮМ';

  @override
  String get aiWriterAssistant => '✨ AI жазуучу жардамчысы';

  @override
  String get continueStory => 'Окуяны улантуу';

  @override
  String get aiContinueDesc => 'Мурунку бөлүмдөрдү талдап, улантат.';

  @override
  String get createDraftScene => 'Долбоорду / Сахнаны түзүү';

  @override
  String get aiDraftDesc =>
      'Теманы жана каармандарды бериңиз, көрүнүштү түзүңүз.';

  @override
  String get fixGrammar => 'Грамматиканы жана агымды оңдоо';

  @override
  String get aiFixDesc => 'Учурдагы текстти түзөтөт.';

  @override
  String get sceneCreator => 'Сахна жаратуучусу';

  @override
  String get sceneTopic => 'Сахна темасы / Окуя';

  @override
  String get sceneTopicHint => 'Мисалы: Ахмед эски сандыкты таап алды...';

  @override
  String get sceneCharacters => 'Сахнадагы каармандар';

  @override
  String get sceneCharactersHint => 'Мисалы: Ахмед, Айсе...';

  @override
  String get aiReadingHistory => 'Өткөн бөлүмдөрдү окуп, улантуу... 📖';

  @override
  String get storyContinued => 'Окуя уланды! ✨';

  @override
  String get turkish => 'түрк';

  @override
  String get english => 'Англисче';

  @override
  String get russian => 'орус';

  @override
  String get german => 'немис';

  @override
  String get french => 'French';

  @override
  String get spanish => 'испанча';

  @override
  String get italian => 'Италиялык';

  @override
  String get aiThinking => 'AI ойлонуп жатат... 🤖';

  @override
  String get added => 'Кошулган';

  @override
  String get aiResults => 'AI натыйжалары';

  @override
  String get publishingOptions => 'Жарыялоо параметрлери';

  @override
  String get publishNow => 'Азыр жарыялоо';

  @override
  String get publishNowDesc => 'Бөлүм дароо көрүнүп калат.';

  @override
  String get schedulePublish => 'Жарыялоонун тартиби';

  @override
  String get schedulePublishDesc =>
      'Дата менен убакытты тандоо үчүн жылдырыңыз.';

  @override
  String get selectDate => 'Дата танда';

  @override
  String get deleteChapter => 'Бөлүмдү өчүрүү';

  @override
  String get deleteChapterConfirm => 'Бул бөлүмдү чын эле жок кылгыңыз келеби?';

  @override
  String get draftSaved => 'Долбоор сакталды.';

  @override
  String get editChapter => 'Бөлүмдү түзөтүү';

  @override
  String get newChapter => 'Жаңы бөлүм';

  @override
  String get chapterTitleLabel => 'Бөлүмдүн аталышы';

  @override
  String wordCount(int count) {
    return '$count Сөздөр';
  }

  @override
  String get attention => 'КӨҢҮЛ БЕРҮҮ!';

  @override
  String get seederWarning =>
      'Бул маалымат базасына 50 колдонуучу жана жүздөгөн окуяларды кошот. Улантасызбы?';

  @override
  String get seederSuccess => 'Сыноо дайындары ийгиликтүү түзүлдү!';

  @override
  String get fixingData => 'Дайындар оңдолууда... Күтө туруңуз.';

  @override
  String get dataFixed => 'Дайындар ийгиликтүү оңдолду! Сиз азыр издей аласыз.';

  @override
  String get logoUpdated => 'ЛОГО ЖАҢЫРТЫЛГАН!';

  @override
  String get logoReset => 'Демейки ЛОГОГО КАЙТАРУУ.';

  @override
  String get paymentSuccess => 'ТӨЛӨМ ИЙГИЛИКТҮҮ.';

  @override
  String get requestRejected => 'СУРАНЫЧ КАБЫЛ АЛЫНДЫ';

  @override
  String get userVerified => 'КОЛДОНУУЧУ ТЕКСЕРИЛДИ! КӨК КЕЛЕ БЕРИЛДИ.';

  @override
  String get featuredLimitError => 'КӨРСӨТҮҮ ҮЧҮН 5 ГАНА КИТЕП КОШУНА АЛАСЫЗ.';

  @override
  String get addedToFeatured => 'КИТЕП КӨРГҮЗГӨ КОШУЛГАН!';

  @override
  String get removedFromFeatured => 'КИТЕП КӨРСӨТМӨДӨН ЧЫГАРЫЛДЫ!';

  @override
  String get addNewPackage => 'ЖАҢЫ ПАКЕТ КОШУУ';

  @override
  String get editPackage => 'ПАКТАНЫ ТҮЗӨТҮҮ';

  @override
  String get coinAmountHint => 'МОНЕТА СУМАСЫ (МИС: 100)';

  @override
  String get priceHint => 'БААСЫ (TL) (МИС: 39,99)';

  @override
  String get deleteConfirmation => 'Ырастоону жок кылуу';

  @override
  String get packageDeleteWarning => 'БУЛ ПАКЕТ ДҮКҮНДӨН ЧЫГАРЫЛАТ.';

  @override
  String get adminPanel => 'АДМИН ПАНЕЛИ';

  @override
  String get dashboard => 'КӨРСӨТҮҮ ТАКТАСЫ';

  @override
  String get sales => 'САТУУ';

  @override
  String get payments => 'ТӨЛӨМДӨР';

  @override
  String get approvals => 'БЕКИЛҮҮЛӨР';

  @override
  String get store => 'СТО';

  @override
  String get showcase => 'КӨРГӨНҮҮ';

  @override
  String get settings => 'ЖӨНДӨӨЛӨР';

  @override
  String get generalStatus => 'ЖАЛПЫ АБАЛЫ';

  @override
  String get totalRevenue => 'ЖАЛПЫ КИРЕШЕ';

  @override
  String get totalExpense => 'ЖАЛПЫ ЧЫГЫМДАРЫ';

  @override
  String get netProfit => 'ТАЗА ПАЙДА';

  @override
  String get totalSales => 'ЖАЛПЫ САТУУ';

  @override
  String get paidRequests => 'ТӨЛӨНҮҮЧҮ СУРАНЫЧТАР';

  @override
  String get databaseTools => 'МААЛЫМАТ БАЗАСЫ КУРАЛДАР';

  @override
  String get createTestData => 'ТЕСТ МААЛЫМАТТАРЫН ТҮЗҮҮ (50 КОЛДОНУУЧУ)';

  @override
  String get fixData => 'БҮТКӨН МААЛЫМАТТАРДЫ ОҢДОО (Ачкыч сөздөрдү кошуу)';

  @override
  String get searchNameOrEmail => 'АТЫ ЖЕ ЭЛЕКТРОНУН ИЗДӨӨ';

  @override
  String get noRecordFound => 'ЭЧ ЖАЗУУ ТАБЫЛГАН ЭМЕС.';

  @override
  String get noRequests => 'КАЙРЫЛУУ ЖОК.';

  @override
  String get noPendingRequests => 'КҮТҮЛДӨГӨН АКЦИЯЛАР ЖОК.';

  @override
  String get noEmail => 'Э-ПОЧТА ЖОК';

  @override
  String get noPackagesAdd => 'ПАКЕТТЕР ЖОК. КОШУУ (+)';

  @override
  String get codexCoin => 'CODEX COIN';

  @override
  String get searchBookTitle => 'КИТЕП АТАМЫН ИЗДӨӨ...';

  @override
  String get bookNotFound => 'КИТЕП ТАБЫЛБАДЫ.';

  @override
  String showcaseNumber(int number) {
    return 'Көргөзмө номери: $number';
  }

  @override
  String get addToShowcase => 'КӨРСӨТҮҮГӨ КОШУУ';

  @override
  String get full5of5 => 'ТОЛУК (5/5)';

  @override
  String get appearanceLogo => 'КӨРҮНҮШ ЖАНА ЛОГО';

  @override
  String get currentLogo => 'УЧУРДАГЫ ЛОГО';

  @override
  String get uploadLogo => 'ЛОГОДУ ЖҮКТӨӨ';

  @override
  String get resetToDefault => 'ДЕҢГЭЭЛГЕ КАЙТАРУУ';

  @override
  String logoSize(int size) {
    return 'ЛОГО ӨЛЧӨМҮ: ${size}px';
  }

  @override
  String get themeColors => 'ТЕМА Түстөр';

  @override
  String get primaryColor => 'Негизги түс';

  @override
  String get backgroundColor => 'фон түсү';

  @override
  String get pickColor => 'Түс тандоо';

  @override
  String get editorsChoice => 'РЕДАКЦИЯНЫН ТАНДООСУ';

  @override
  String get readNow => 'АЗЫР ОКУ';

  @override
  String get storiesOfTheDay => 'КҮНДҮН ОКУЯЛАРЫ 📅';

  @override
  String get completedStoriesSection => 'АЯКТАЛГАН ОКУЯЛАР ✅';

  @override
  String get codexPicks => 'КОДЕКС ТАНДОО ✨';

  @override
  String get immersiveStories => 'КЫЗЫКТУУ ОКУЯЛАР 😲';

  @override
  String get codexOriginals => 'КОДЕКС оригиналдары';

  @override
  String get popularTrend => 'POPULAR & TRENDING';

  @override
  String get browseCategories => 'КАТЕГОРИЯЛАРДЫ КАРОО';

  @override
  String get homeTab => 'Үй';

  @override
  String get exploreTab => 'ИЗИЛДӨӨ';

  @override
  String get writeTab => 'Жаз';

  @override
  String get libraryTab => 'КИТЕПКАНА';

  @override
  String get profileTab => 'PROFILE';

  @override
  String get codexAiEnabled => 'CODEX AI ИШТЕГЕН';

  @override
  String get aiRequirementTitle => '💡 Системалык талаптар';

  @override
  String get aiRequirementBody =>
      'Codex AI - бул окуянын каармандары менен реалдуу убакытта өз ара аракеттенүүгө мүмкүндүк берген жогорку натыйжалуу интеллект. Мыкты тажрыйба үчүн, биз төмөнкү мүнөздөмөлөрдү сунуштайбыз:';

  @override
  String get aiWarningRisk =>
      '⚠️ Эскертүү: Төмөнкү талаптарга жооп берген түзмөктөр артта калуу же күтүлбөгөн каталарга учурашы мүмкүн.';

  @override
  String get aiMinRam => '• Минималдуу 4 ГБ RAM (6 ГБ+ сунушталат)';

  @override
  String get aiGpuRequired => '• OpenCL колдоосу менен GPU';

  @override
  String get startAiChat => 'AI чатын баштаңыз';

  @override
  String get writersOfWeek => 'ЖУМАНЫН ЖАЗУУЧУЛАРЫ';

  @override
  String get mostActive => 'ЭҢ АКТИВДҮҮ';

  @override
  String get continueReading => 'ОКУУНУ УЛАНТУУ';

  @override
  String get whereYouLeftOff => 'Кайда калдыңыз';

  @override
  String get noStories => 'Азырынча окуялар жок.';

  @override
  String get writersFlow => 'Жазуучулардын агымы';

  @override
  String get storyDownloading => 'Окуя жүктөлүүдө...';

  @override
  String get downloadComplete => 'Жүктөлүп бүттү!';

  @override
  String get deleteConfirmationTitle => 'Жок кылынсынбы?';

  @override
  String get deleteConfirmationBody => 'Бул окуя түзмөгүңүздөн өчүрүлөт.';

  @override
  String get downloadsDeleted => 'Жүктөлүп алынгандар жок кылынды.';

  @override
  String get addedToLibrary => 'Китепканага кошулду!';

  @override
  String get removedFromLibrary => 'Китепканадан алынып салынды.';

  @override
  String get offlineWarning => 'Интернет жок жана окуя жүктөлгөн жок.';

  @override
  String get offlineSelectChapter =>
      'Оффлайн режими: Сураныч, бөлүмдү тандаңыз.';

  @override
  String get noChapters => 'Азырынча бөлүмдөр жок.';

  @override
  String get chapter => 'бөлүм';

  @override
  String get chapters => 'Бөлүмдөр';

  @override
  String get chapterNotDownloaded => 'Бул бөлүм жүктөлгөн эмес!';

  @override
  String get lockedChapter => 'Кулпуланган бөлүм';

  @override
  String get lockedContentWarning =>
      'Бул Codex Original мазмуну. Окуу үчүн кулпусун ачышыңыз керек.';

  @override
  String get unlock => 'Кулпуну ачуу';

  @override
  String get unlockCost => 'Баасы: 5 тыйын';

  @override
  String get chapterUnlockedEnjoy => 'Бөлүм ачылды! ырахат алыңыз.';

  @override
  String get insufficientCoins => 'Монеталар жетишсиз';

  @override
  String get insufficientCoinsBody =>
      'Сизде баланс жетишсиз. Дүкөнгө барасызбы?';

  @override
  String get goToStore => 'Дүкөнгө өтүңүз';

  @override
  String get tipSent => 'Кеңеш жөнөтүлдү!';

  @override
  String get supportAuthor => 'Колдоо автору';

  @override
  String get supportAuthorBody =>
      'Бул окуя сизге жакса, авторду колдоо үчүн тыйындарды жөнөтсөңүз болот.';

  @override
  String get likes => 'Жактырат';

  @override
  String get comments => 'Комментарийлер';

  @override
  String get views => 'көрүүлөр';

  @override
  String get readingTime => 'мин окуу';

  @override
  String get offlineMode => 'Оффлайн режими';

  @override
  String get storyDownloadedOfflineMsg =>
      'Бул окуя жүктөлүп алынган. Сиз окуп баштасаңыз болот.';

  @override
  String get deleteOfflineData => 'Окуяны жок кылуу (Оффлайн дайындары)';

  @override
  String get noInternetOrStoryNotFound => 'Интернет же окуя табылган жок.';

  @override
  String get author => 'Автор';

  @override
  String get noSummary => 'Жыйынтык жок.';

  @override
  String get summary => 'Жыйынтык';

  @override
  String get characters => 'Баатырлар';

  @override
  String get adultWarning => 'УЛУУ (18+)';

  @override
  String get general => 'Генерал';

  @override
  String get copyrightUnknown => 'Автордук укук белгисиз';

  @override
  String get startReading => 'Окууну баштоо';

  @override
  String get youMayAlsoLike => 'Сизге да жакса болот';

  @override
  String get cost5Coins => 'Баасы: 5 тыйын';

  @override
  String get chapterUnlockedMsg => 'Бөлүм ачылды! ырахат алыңыз.';

  @override
  String get tipSentMsg => 'Кеңеш жөнөтүлдү!';

  @override
  String get downloadCompleteMsg => 'Жүктөлүп бүттү!';

  @override
  String get insufficientBalance => 'БАЛАНС ЖЕТИШсиз';

  @override
  String get tipSentSuccess => 'КЕҢЕШ ЖӨНӨТ! 🎉';

  @override
  String get chapterLockedTitle => 'Бөлүм Кулпуланган';

  @override
  String get chapterLockedDesc =>
      'Окуу үчүн бул Codex Original бөлүмүн ачуу керек.';

  @override
  String get unlockWith5Coins => '5 тыйын менен кулпусун ачыңыз';

  @override
  String get addInlineComment => 'Inline комментарий кошуу';

  @override
  String get commentedText => 'Комментарий жазылган текст:';

  @override
  String get yourComment => 'Сиздин комментарий:';

  @override
  String get writeYourOpinion => 'Ой пикириңизди жазыңыз...';

  @override
  String get saveComment => 'Комментарийди сактоо';

  @override
  String get inlineCommentSaved => 'Сатылган жорум сакталды!';

  @override
  String get chapterComments => 'Бөлүм комментарийлери';

  @override
  String get inlineComments => 'Inline Comments';

  @override
  String get beFirstToComment => 'Биринчи болуп комментарий бериңиз!';

  @override
  String get noInlineComments =>
      'Азырынча ички комментарийлер жок. Бирөөнү кошуу үчүн текстти тандаңыз!';

  @override
  String get writeChapterComment => 'Комментарийиңизди жазыңыз...';

  @override
  String get commentSent => 'Комментарий жөнөтүлдү!';

  @override
  String get appearanceSettings => 'Көрүнүү жөндөөлөрү';

  @override
  String get theme => 'Тема';

  @override
  String get dayTheme => 'күн';

  @override
  String get sepiaTheme => 'Сепия';

  @override
  String get nightTheme => 'Түн';

  @override
  String get fontSize => 'Шрифт өлчөмү';

  @override
  String get fontType => 'Шрифт түрү';

  @override
  String get defaultFont => 'Демейки';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Мономейкиндик';

  @override
  String get supportWriterTitle => 'КОЛДОО ЖАЗУУЧУ 🎁';

  @override
  String get supportWriterDesc =>
      'Авторго ыраазычылык билдирүү үчүн тыйындарды жөнөтүңүз.';

  @override
  String get editProfile => 'ПРОФИЛДИ ТҮЗӨТҮҮ';

  @override
  String get setProfilePic => 'Профиль сүрөтүн коюу';

  @override
  String get setCoverPic => 'Мукаба сүрөтүн коюу';

  @override
  String get usernameError =>
      'Колдонуучунун аты кеминде 4 белгиден жана боштуксуз болушу керек.';

  @override
  String get basicInfo => 'НЕГИЗГИ МААЛЫМАТ';

  @override
  String get displayName => 'АТТЫ КӨРСӨТҮҮ';

  @override
  String get usernameLabel => 'USERNAME';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'ЧОЛУГУ';

  @override
  String get location => 'LOCATION';

  @override
  String get birthDateLabel => 'ТУУЛГАН КҮН (КК-АА-ЖЖЖЖ)';

  @override
  String get writingStyle => 'Жазуу стили';

  @override
  String get website => 'WEBSITE';

  @override
  String get favGenre => 'Сүйүктүү жанр';

  @override
  String get updateFullStory => 'Толук окуяны жаңыртуу';

  @override
  String get updated => 'Жаңыртылган!';

  @override
  String get writerWallet => 'Жазуучу капчыгы 💰';

  @override
  String get pleaseLogin => 'Сураныч, кириңиз.';

  @override
  String get walletNotFound => 'Капчык дайындары табылган жок.';

  @override
  String get activateWallet => 'Капчыкты активдештирүү';

  @override
  String get totalEarnings => 'Жалпы кирешелер';

  @override
  String get earned => 'Тапкан';

  @override
  String get commission => 'Комиссия';

  @override
  String get net => 'тор';

  @override
  String get withdrawMoney => 'Акча алуу';

  @override
  String get lastTransactions => 'Акыркы транзакциялар';

  @override
  String get noTransactions => 'Азырынча транзакциялар жок.';

  @override
  String get boughtChapter => 'бөлүмүн сатып алды';

  @override
  String get withdrawalRequest => 'Акча алуу өтүнүчү';

  @override
  String withdrawableAmount(double amount) {
    return 'Алынуучу: $amount ₺';
  }

  @override
  String get fullName => 'Толук аты-жөнү';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Суммасы (TL)';

  @override
  String get submitRequest => 'Сурам тапшыруу';

  @override
  String get requestReceived => 'Чыгаруу өтүнүчү кабыл алынды!';

  @override
  String get newFollower => 'Жаңы жазылуучу 🎉';

  @override
  String get startedFollowingYou => 'сени ээрчий баштады!';

  @override
  String get unfollow => 'ЖАЗЫЛУУНУ БЕТТҮҮ';

  @override
  String get follow => 'Издөө';

  @override
  String get weeklyRank => 'ЖУМАЛЫК РАНК';

  @override
  String youAreRanked(int rank) {
    return 'СИЗ ОРУНДАСЫЗ #$rank';
  }

  @override
  String get readingStats => 'ОКУУ СТАТАСЫ';

  @override
  String get words => 'СӨЗДӨР';

  @override
  String get books => 'КИТЕПТЕР';

  @override
  String get points => 'УПКАЛАР';

  @override
  String get streak => 'STREAK';

  @override
  String get badgeCollection => 'ТӨШ БЕЛГИЛИКТЕР ЖЫЙНАГЫ';

  @override
  String get favGenres => 'СҮЙҮКТҮҮ ЖАНРЛАР';

  @override
  String get viewTable => 'ТАБЛИЦАНЫ КӨРҮҮ';

  @override
  String get stories => 'ОКУЯЛАР';

  @override
  String get boards => 'ТАКТАЛАР';

  @override
  String get achievements => 'ЖЕТИШКЕНДЕР';

  @override
  String get about => 'ЖӨНҮНДӨ';

  @override
  String get addNewPhoto => 'ЖАҢЫ СҮРӨТ КОШУУ';

  @override
  String get uploading => 'Жүктөлүүдө...';

  @override
  String get boardEmpty => 'ТАКТА БОШ';

  @override
  String get sharePhoto => 'СҮРӨТТҮ БӨЛҮШҮҮ';

  @override
  String get writeDescription => 'Описание жаз...';

  @override
  String get fastUploadStarted => 'Тез жүктөө башталды...';

  @override
  String get success => 'ИЙГИЛИК!';

  @override
  String get deletePhotoWarning => 'Бул сүрөт тактаңыздан биротоло өчүрүлөт.';

  @override
  String get photoDeleted => 'Сүрөт өчүрүлдү.';

  @override
  String get wordHunter => 'WORD HUNTER';

  @override
  String get chapterBeast => 'БӨЛҮМ ЖЫРТКЫЧ';

  @override
  String get masterWriter => 'ЧЕБЕР ЖАЗУУЧУ';

  @override
  String get wordWizard => 'СӨЗ СЫЙЫРЧЫСЫ';

  @override
  String get commentator => 'КОММЕНТАТОР';

  @override
  String get critic => 'СЫН';

  @override
  String get phenomenon => 'ФЕНОМЕН';

  @override
  String get explorer => 'EXPLORER';

  @override
  String get streakCatcher => 'STREAK CATCHER';

  @override
  String get librarian => 'КИТЕПКАНАЧЫ';

  @override
  String noStoriesInCat(String category) {
    return '\'$category\' ичинде окуялар жок.';
  }

  @override
  String get messages => 'Кабарлар';

  @override
  String get noMessagesYet => 'Азырынча билдирүүлөр жок.';

  @override
  String get searchUser => 'Колдонуучуну издөө...';

  @override
  String get userNotFound => 'Колдонуучу табылган жок';

  @override
  String get noChatHistory => 'Тарых жок. Салам айт! 👋';

  @override
  String get photoMessage => '📷 Сүрөт';

  @override
  String get writeMessage => 'Билдирүү жазуу...';

  @override
  String get rooms => 'Бөлмөлөр';

  @override
  String get pinnedMessages => 'Кадалган билдирүүлөр';

  @override
  String slowModeHint(int count) {
    return 'Жай режим активдүү (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return '$roomName ичиндеги билдирүү...';
  }

  @override
  String get searchMessagesHint => 'Билдирүүлөрдөн издөө...';

  @override
  String get channelType => 'Канал түрү';

  @override
  String get generalChannel => 'Жалпы (Ар бир адам жаза алат)';

  @override
  String get announcementChannel => 'Анонс каналы';

  @override
  String get onlyAdminsCanPost => 'Админ гана жаза алат.';

  @override
  String get channelName => 'Канал аты';

  @override
  String get readingBuddy => 'Reading Buddy';

  @override
  String get matchModeClosed => 'Дал келүү режими жабык';

  @override
  String get matchModeDesc =>
      'Сиз сыяктуу китептерди окуган адамдар менен таанышуу үчүн дал келүү тутумун иштетиңиз.\n\nСүрөттөрүңүз жана кызыкчылыктарыңыз картаңыз катары иштейт.';

  @override
  String get startMatching => 'Дал келүүнү баштоо';

  @override
  String get whoAreYouLookingFor => 'Сен кимди издеп жатасың?';

  @override
  String get everyone => 'Баары';

  @override
  String get matchFound => '🔥 ДААЛАШ ТАБЫЛДЫ!';

  @override
  String matchedWith(String name) {
    return 'Сиз $name менен дал келдиңиз!';
  }

  @override
  String get startChattingDesc =>
      'Сиз Кабарлар экранында маектешип баштасаңыз болот.';

  @override
  String get keepSwiping => 'Серпүүнү улантыңыз';

  @override
  String get writeMessageBtn => 'Кабар жазуу';

  @override
  String get noOneLeft => 'Азырынча матчтар калган жок.';

  @override
  String noOneInCat(String category) {
    return '$category эч ким табылган жок.';
  }

  @override
  String get resetHistoryRetry =>
      'Таржымалды баштапкы абалга келтирүү жана кайра аракет кылуу';

  @override
  String get sameBookReason => 'Бир эле китепти окуу 📖';

  @override
  String get commonInterestsReason => 'Жалпы кызыкчылыктар 🎭';

  @override
  String get discoverNewReason => 'Жаңы бирөөлөрдү табыңыз 👋';

  @override
  String get myLibrary => 'МЕНИН КИТЕПКАНАМ';

  @override
  String get downloads => 'ЖҮКТӨЛҮҮЛӨР';

  @override
  String get libraryEmpty => 'Китепкана бош.\nExplore\'дан окуяларды кошуңуз!';

  @override
  String get downloadsEmpty =>
      'Жүктөлүп алынгандар жок.\nОкуянын чоо-жайынан жүктөп алсаңыз болот.';

  @override
  String get deletingAllNotifications => 'Бардык эскертмелер жок кылынууда...';

  @override
  String get noNotificationsToDelete => 'Жок кыла турган эскертмелер жок.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count эскертмелер жок кылынды.';
  }

  @override
  String deleteError(String error) {
    return 'Жок кылуу катасы: $error';
  }

  @override
  String get notifications => 'Эскертмелер';

  @override
  String get deleteAllConfirm => 'Баарын жок кылуу';

  @override
  String get deleteAllWarning => 'Бардык эскертмелер жок кылынат. Ишенесиңби?';

  @override
  String get profileInfoMissing =>
      'Профиль маалыматы жок. Билдирүүнү каттоо катасы.';

  @override
  String get noNotifications => 'Азырынча билдирмелер жок.';

  @override
  String get newChapterPrefix => 'Жаңы бөлүм:';

  @override
  String get newInlineCommentTitle => 'Жаңы Inline Комментарий 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name сиздин тандооңузга комментарий берди.';
  }

  @override
  String get deleteAccountWarning =>
      'Эгер сиз 30 күндүн ичинде кирсеңиз, аккаунтуңузду калыбына келтире аласыз.\n30 күндөн кийин, бардык маалыматтар биротоло ЖОК кылынат.';

  @override
  String get continueBtn => 'УЛАНТУУ';

  @override
  String get securityCheck => 'КООПСУЗДУК ТЕКШЕРИ';

  @override
  String get enterPasswordConfirm => 'Ырастоо үчүн сырсөздү киргизиңиз.';

  @override
  String get verificationRequest => 'ТЕКШЕРҮҮ СУРООСУ';

  @override
  String get verificationRequestDesc =>
      'Аккаунтуңуздун оригиналдуу жана көрүнүктүү экенин ырастайсызбы?\n\nСурам Администрация панелинде түзүлөт.';

  @override
  String get submitApplication => 'ТАПШЫРМА ТАПШЫРУУ';

  @override
  String get applicationSent => 'Колдонмо ийгиликтүү жөнөтүлдү!';

  @override
  String get verifiedAccount => 'ТЕКСЕРИЛГЕН ЭСЕП';

  @override
  String get applicationUnderReview => 'ТИРКЕМЕ КАРАЛУУДА';

  @override
  String get requestVerification => 'ТЕКШЕРҮҮНҮ СУРОО';

  @override
  String get account => 'ACCOUNT';

  @override
  String get logout => 'ЧЫГУУ';

  @override
  String get codexStore => 'Codex дүкөнү 💎';

  @override
  String get webPaymentNotSupported => 'Веб төлөм колдоого алынбайт';

  @override
  String get useMobileForCoins =>
      'Монеталарды сатып алуу же жарнамаларды көрүү үчүн мобилдик колдонмобузду колдонуңуз.';

  @override
  String get paymentFailed => 'Төлөм ишке ашкан жок.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Ийгилик! $amount Монеталар жүктөлдү.';
  }

  @override
  String get freeCoin => 'Free Coin';

  @override
  String get watchAdEarnCoin => 'Жарнама көрүңүз, 1 тыйын табыңыз!';

  @override
  String get watch => 'КӨРҮҮ';

  @override
  String get googlePlayPackages => 'Google Play топтомдору';

  @override
  String get appStorePackages => 'App Store топтомдору';

  @override
  String get productNotFound => 'Продукт табылган жок.';

  @override
  String get storeConnectionFailed => 'Дүкөн туташуусу ишке ашкан жок.';

  @override
  String get leaderboard => 'Лидер тактасы 🏆';

  @override
  String get metricWord => 'Сөз';

  @override
  String get metricRating => 'Рейтинг';

  @override
  String get metricFollower => 'Жолдоочу';

  @override
  String shareImageText(String url) {
    return 'Муну Codex колдонмосунда текшериңиз: $url';
  }

  @override
  String get ended => 'БҮТКӨН';

  @override
  String get continueReadingBtn => 'Окууну улантуу';

  @override
  String get newMatchGreeting => 'Бул матч! Салам айт 👋';

  @override
  String get ongoing => 'Уланууда';

  @override
  String get newStory => 'Жаңы окуя';

  @override
  String get categorySelectLabel => 'Категория тандоо';

  @override
  String get youngAdult => 'Жаш бойго жеткен';

  @override
  String get newAdult => 'Жаңы бойго жеткен';

  @override
  String get adult => 'бойго жеткен';

  @override
  String get createStoryTitle => 'Окуя түзүү';

  @override
  String get createButton => 'Түзүү';

  @override
  String get coverSelect => 'Cover тандаңыз';

  @override
  String get pickCategory => 'Категорияны тандаңыз';

  @override
  String get addCharacterLabel => 'Тамга кошуу';

  @override
  String get targetAudienceLabel => 'Максаттуу аудитория';

  @override
  String get descriptionIntroLabel => 'Intro / Description';

  @override
  String get aiIntroButton => 'AI менен киришүү жаз';

  @override
  String get introHint => 'Окуяңызды кыскача тааныштырсаңыз...';

  @override
  String get addTagLabel => 'Тег кошуу';

  @override
  String get copyrightsLabel => 'Автордук укуктар';

  @override
  String get copyrightTypeLabel => 'Автордук укук түрү';

  @override
  String get copyrightAcceptLabel =>
      'Мен автордук укуктарды жана эрежелерди кабыл алам.';

  @override
  String get searchHint => 'Китеп, тема же тег издөө...';

  @override
  String categorySearchHint(String categoryName) {
    return '$categoryName ичинде издөө...';
  }

  @override
  String get works => 'Works';

  @override
  String get woman => 'аял';

  @override
  String get man => 'Man';

  @override
  String get startChatting => 'Чат баштоо';

  @override
  String get matchScreenTitle => 'Дал келген экран';

  @override
  String get filter => 'Фильтр';

  @override
  String get noMatchesLeft => 'Эч кандай дал келген жок';

  @override
  String noMatchesFilter(String gender) {
    return '$gender ичинде дал келгендер жок';
  }

  @override
  String get resetHistory => 'Таржымалды баштапкы абалга келтирүү';

  @override
  String get notSpecified => 'Белгиленген эмес';

  @override
  String get catAction => 'Акция';

  @override
  String get catSciFi => 'Sci-Fi';

  @override
  String get catDystopia => 'Дистопиялык';

  @override
  String get catFantasy => 'Фантазия';

  @override
  String get catTeen => 'Өспүрүм фантастикасы';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Триллер';

  @override
  String get catMystery => 'Mystery';

  @override
  String get catHorror => 'Ужас';

  @override
  String get catWerewolf => 'Wolf';

  @override
  String get catNonFiction => 'Fiction эмес';

  @override
  String get catHumor => 'Юмор';

  @override
  String get catParanormal => 'паранормальный';

  @override
  String get catRomance => 'Романтика';

  @override
  String get catSpiritual => 'Рухий';

  @override
  String get catPoetry => 'Поэзия';

  @override
  String get catHistorical => 'Тарыхый фантастика';

  @override
  String get catVampire => 'Вампир';

  @override
  String get catLiterary => 'Көркөм адабий адабият';

  @override
  String get catFanfic => 'Фанфик';

  @override
  String get catDrama => 'Драма';

  @override
  String get catFuturistic => 'Футуристтик';

  @override
  String get catClassics => 'Классика';

  @override
  String get catBiography => 'Өмүр баяны';

  @override
  String get catPhilosophy => 'Философия';

  @override
  String get catNovella => 'роман';

  @override
  String get cantStopReading => 'Окууну токтото албайт';

  @override
  String get home => 'Үй';

  @override
  String get explore => 'Изилдөө';

  @override
  String get write => 'Жаз';

  @override
  String get library => 'Китепкана';

  @override
  String get profile => 'Профиль';

  @override
  String get writersOfTheWeek => 'Аптанын жазуучулары';

  @override
  String get downloaded => 'Жүктөлүп алынды';

  @override
  String get emptyLibrary =>
      'Китепкана бош. Изилдөөдөн жаңы окуяларды кошуңуз.';

  @override
  String get emptyDownloads => 'Азырынча эч кандай окуялар жүктөлгөн жок.';

  @override
  String get sendTip => 'Кеңешти жөнөтүү';

  @override
  String get profileTitle => 'Профиль';

  @override
  String get followers => 'катталуучу';

  @override
  String get following => 'Кийинки';

  @override
  String get readingLists => 'ЖЫЙНАКТАРЫ';

  @override
  String get aboutMe => 'Мен жөнүндө';

  @override
  String get joined => 'Кошулду';

  @override
  String get logOut => 'ЧЫГУУ';

  @override
  String get deleteAccount => 'Каттоо эсебин жок кылуу';

  @override
  String get noWorksYet => 'Азырынча эч кандай эмгек бөлүшүлгөн.';

  @override
  String get noReadingLists => 'Азырынча окуу тизмелери түзүлгөн жок.';

  @override
  String get editProfileTitle => 'Профильди түзөтүү';

  @override
  String get changeProfilePhoto => 'Профиль сүрөтүн өзгөртүү';

  @override
  String get changeCoverPhoto => 'Мукаба сүрөтүн өзгөртүү';

  @override
  String get enterUsername => 'Колдонуучунун атын киргизиңиз';

  @override
  String get bioHint => 'Өзүңдү кыскача сүрөттөп берчи...';

  @override
  String get websiteHint => 'Вебсайт же социалдык медиа шилтемеси';

  @override
  String get locationHint => 'Шаар, өлкө';

  @override
  String get saveChanges => 'Өзгөртүүлөрдү сактоо';

  @override
  String get profileUpdated => 'Профиль ийгиликтүү жаңыртылды!';

  @override
  String get uploadingImage => 'Сүрөт жүктөлүүдө...';

  @override
  String get imageUploadError => 'Сүрөт жүктөөдө ката кетти.';

  @override
  String get enterValidUrl => 'Жарактуу URL киргизиңиз.';

  @override
  String get createdBoards => 'Түзүлгөн такталар';

  @override
  String get earnedBadges => 'Тапкан Белгилер';

  @override
  String get totalPoints => 'Жалпы упайлар';

  @override
  String get userBio => 'Колдонуучунун Bio';

  @override
  String get noBadgesYet => 'Азырынча бейджиктер алынган жок.';

  @override
  String get supportButton => 'Колдоо';

  @override
  String get sendGift => 'Белек жөнөтүү';

  @override
  String get gift => 'Белек';

  @override
  String get supportConfirmTitle => 'Жазуучуну колдоо';

  @override
  String get supportConfirmMsg =>
      'Бул окуяны колдоо үчүн тыйындарды жөнөткүңүз келеби?';

  @override
  String get giftSentThanks => 'Колдооңуз үчүн рахмат! 🎁';

  @override
  String get onlineStatus => 'Онлайн';

  @override
  String get offlineStatus => 'Оффлайн';

  @override
  String get typingStatus => 'Терилип жатат...';

  @override
  String lastSeen(String time) {
    return 'Акыркы жолу көрүлгөн: $time';
  }

  @override
  String get typeSomething => 'Бир нерсе териңиз...';

  @override
  String get deleteChatTitle => 'Чатты жок кылуу';

  @override
  String get deleteChatConfirm => 'Бул чат биротоло жок кылынат. Ишенесиңби?';

  @override
  String get blockUserTitle => 'Колдонуучуну бөгөттөө';

  @override
  String get blockUserConfirm =>
      'Бул колдонуучуну чын эле бөгөттөгүңүз келеби?';

  @override
  String get muteNotifications => 'Эскертмелерди өчүрүү';

  @override
  String get unmuteNotifications => 'Эскертмелердин үнүн чыгаруу';

  @override
  String get yesterday => 'Кечээ';

  @override
  String get audioMessage => 'Аудио билдирүү';

  @override
  String get videoMessage => 'видео';

  @override
  String get fileMessage => 'Файл';

  @override
  String get markAllRead => 'Баарын окулду деп белгиле';

  @override
  String get clearAll => 'Баарын тазалоо';

  @override
  String get notificationSettings => 'Эскертме жөндөөлөрү';

  @override
  String newFollowerNotif(String name) {
    return '$name сизди ээрчий баштады.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name сиздин окуяңыз жакты: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name сиздин окуяңызга комментарий берди.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Жаңы бөлүм';
  }

  @override
  String get systemMessage => 'Системалык билдирүү';

  @override
  String get earlier => 'Мурда';

  @override
  String get newNotif => 'Жаңы';

  @override
  String get monthlyRank => 'Айлык даража';

  @override
  String get allTimeRank => 'Бардык убакыт';

  @override
  String get topWriters => 'Top Writers';

  @override
  String get topReaders => 'Мыкты окурмандар';

  @override
  String get rankColumn => 'Rank';

  @override
  String get scoreColumn => 'Упай';

  @override
  String get userColumn => 'Колдонуучу';

  @override
  String get retention => 'Сактоо';

  @override
  String get audience => 'Аудитория';

  @override
  String get avgReadingTime => 'Орт. Окуу убактысы';

  @override
  String get readerRetention => 'Окурманды кармоо';

  @override
  String get ageGroups => 'Жаш топтору';

  @override
  String get dailyReadsTitle => 'Күнүмдүк окуулар (акыркы 14 күн)';

  @override
  String get noDailyData => 'Азырынча күнүмдүк маалымат жок.';

  @override
  String get dailyDataDesc =>
      'Окуулар башталганда бул жерден датага негизделген графикти көрөсүз.';

  @override
  String get noReadingData => 'Азырынча окуу маалыматы жок.';

  @override
  String get readingDataDesc =>
      'Окурмандар бөлүмдөрдү окуп жатканда график пайда болот.';

  @override
  String get realReadingStats => 'Бөлүм боюнча реалдуу окуу статистикасы';

  @override
  String get noAudienceData => 'Аудитория маалыматы жетишсиз.';

  @override
  String get audienceDataDesc =>
      'Дайындар аудитория көбөйгөн сайын пайда болот.';

  @override
  String get writerSubscription => 'Жазуучуга жазылуу';

  @override
  String get subscribe => 'ЖАЗЫЛЫҢЫЗ';

  @override
  String get subscribed => 'Жазылган';

  @override
  String subscriptionInfo(int amount) {
    return 'Жазылуу: $amount Монеталар / Ай';
  }

  @override
  String get subscribeConfirm => 'Жазылууну каалайсызбы?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Ай сайын жазылуу менен авторду $name колдоо.\n\nБаасы: $name тыйын';
  }

  @override
  String get insufficientCoinsSub => 'Баланс жетишсиз. Дүкөнгө барасызбы?';

  @override
  String get subscriptionSuccess => 'Ийгиликтүү жазылдыңыз!';

  @override
  String get subscriptionRevenue => 'Киреше артыкчылыгынан пайда алуу';

  @override
  String get shareQuote => 'Цитата бөлүшүү';

  @override
  String get shareAsImage => 'Сүрөт катары бөлүшүү';

  @override
  String get shareOnInstagram => 'Бөлүшүү';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Цитата $storyTitle...';
  }

  @override
  String get codexOriginal => 'CODEX ORIGINAL';

  @override
  String get subscriptionApply => 'Абоненттин автордук арызы';

  @override
  String get subscriptionActive => 'Жазылуу активдүү';

  @override
  String get subscriptionPending => 'Жазылуу арызы күтүүдө';

  @override
  String get subscriptionDialogTitle => 'ЖАЗЫЛУУ';

  @override
  String get subscriptionRequirementMsg =>
      'Киреше алуу жана жазылууларды ачуу үчүн сизге жооп беришиңиз керек:';

  @override
  String get subscriptionRequirement1 => 'Жок дегенде 1 китеп чыгарыңыз';

  @override
  String get subscriptionRequirement2 => '10 000 жалпы окуу';

  @override
  String get verificationRequirement3 => '1,000 жазылуучулар';

  @override
  String get verificationRequirementMsg =>
      'Текшерилген бейджик (көк белги) үчүн сиз төмөнкүлөргө жооп беришиңиз керек:';

  @override
  String get verificationApply => 'Каттоо эсебин текшерүү колдонмосу';

  @override
  String get verificationPending => 'Текшерүү арызы күтүлүүдө';

  @override
  String get verificationActive => 'Текшерилген каттоо эсеби';

  @override
  String get sendApplication => 'ТАПШЫРМА ТАПШЫРУУ';

  @override
  String get cleanupFeatured => 'ЖАРАКСЫЗ ЖАЗУУЛАРДЫ ТАЗАЛОО';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Тазаланган $count жараксыз жазуулар.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return '$name жазылыңыз!';
  }

  @override
  String get subscribeBenefit =>
      'Эксклюзивдүү мазмунга кириңиз жана авторуңузду колдоңуз.';

  @override
  String get startSubscription => 'ЖАЗЫЛУУ БАШТАЛУУ';

  @override
  String get searchPlaceholder => 'Китепти же авторду издөө...';

  @override
  String get noResultsFound => 'Эч натыйжа табылган жок';

  @override
  String get offlineSyncError =>
      'Оффлайн берилиштерин шайкештештирүү ишке ашкан жок.';

  @override
  String get minWithdrawLimit => 'Минималдуу алуу чеги';

  @override
  String get minWithdrawLimitShort => 'Мин. тартып алуу';

  @override
  String get insufficientLimit => 'Лимит жетишсиз';

  @override
  String get giftAndSales => 'Белектер жана бөлүм сатуулар';

  @override
  String get subscriptionEarnings => 'Жазылуу кирешелери';

  @override
  String get grossEarnings => 'Жалпы киреше:';

  @override
  String get deductionRate => 'Чечимдин баасы:';

  @override
  String get netEarnings => 'Таза киреше:';

  @override
  String get subscriptionIncome => 'Жазылуу кирешеси';

  @override
  String get chapterSaleIncome => 'Бөлүм Сатуудан түшкөн киреше';

  @override
  String get unknownReader => 'Белгисиз окурман';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / Wallet ID';

  @override
  String get sponsoredAd => 'Жарнама демөөрчүсү';

  @override
  String get adDescription => 'Premium алуу менен жарнамаларды алып салыңыз!';

  @override
  String get lookNow => 'Азыр текшерүү';

  @override
  String crossedPathMsg(String roadName) {
    return 'Жолдоруңуз $roadName кесилишинде';
  }

  @override
  String get reportUser => 'Колдонуучуну кабарлоо';

  @override
  String get reportReasonDesc => 'Себебин айтыңыз:';

  @override
  String get reason => 'Себеби...';

  @override
  String get userUnblocked => 'Колдонуучу бөгөттөн чыгарылды.';

  @override
  String get youBlockedThisUser =>
      'Сиз бул колдонуучуну бөгөттөдүңүз. Билдирүү жөнөтүлбөй жатат.';

  @override
  String get editMessage => 'Түзөтүү';

  @override
  String get deleteMessage => 'Кабарды жок кылуу';

  @override
  String get replyMessage => 'Жооп бер';

  @override
  String get messageDeleted => 'Бул билдирүү өчүрүлдү';

  @override
  String get messageEdited => '(түзөтүлгөн)';

  @override
  String get you => 'сен';

  @override
  String get privacyPolicyTitle => 'Купуялык саясаты';

  @override
  String get termsOfUseTitle => 'Колдонуу шарттары';

  @override
  String get privacyPolicyContent =>
      'КАППИЯЛЫК САЯСАТЫ ЖАНА МААЛЫМАТТАРДЫ КОРГОО\nАкыркы жаңыртылган: 27-декабрь, 2025-жыл\n\n1. КИРИШҮҮ\nCodex («Колдонмо», «Биз»), биздин колдонуучулардын («Колдонуучу», «Сиз») купуялуулугун коргоого милдеттенет. Бул Купуялык саясаты биздин мобилдик тиркемени колдонгондо сиздин жеке маалыматтарыңыз кантип чогултулуп, иштетилет, сакталат жана бөлүшүлөөрүн кеңири түшүндүрөт.\n\n2. МААЛЫМАТТАР ЖОГОРУЛАТ\nБиздин кызматтарды көрсөтүү жана жакшыртуу үчүн биз маалыматтардын төмөнкү түрлөрүн чогултабыз:\n\nA. Сиз берген маалымат:\n• Каттоо эсеби жөнүндө маалымат: Каттоо учурунда берилген электрондук почта дареги, колдонуучунун аты, сырсөз (шифрленген) жана профилдин сүрөтү.\n• Колдонуучунун мазмуну (UGC): Жазылган окуялар, китептер, бөлүмдүн мазмуну, комментарийлер, саптагы комментарийлер жана түзүлгөн окуу тизмелери.\n• Байланыш: Биздин колдоо тобу менен кат алышуу.\n\nB. Автоматтык түрдө чогултулган маалымат:\n• Түзмөк маалыматы: Түзмөктүн модели, операциялык системанын версиясы, уникалдуу түзмөк идентификаторлору (Түзмөк ID), IP дареги.\n• Колдонуу дайындары: Окуу узактыгы, көрүлгөн барактар, чыкылдатуулар, өз ара аракеттер жана колдонмодогу навигация таржымалы.\n• Жайгашкан жердин дайындары: Жайгашкан жердин жалпы маалыматтары (өлкө/шаар деңгээли) аналитика үчүн колдонулушу мүмкүн (так GPS көз салуусу жок).\n\n3. МААЛЫМАТТАРДЫ КОЛДОНУУНУН МАКСАТЫ\nБиз чогултулган маалыматтарды төмөнкү максаттар үчүн колдонобуз:\n• Кызмат көрсөтүү: Негизги функцияларды камсыз кылуу (окуу/жазуу).\n• Жекелештирүү: Кызыгууларыңызга ылайыктуу китептерди сунуштоо жана тиешелүү жарнамаларды көрсөтүү.\n• Коопсуздук: алдамчылыктын алдын алуу үчүн, спам мазмунун бөгөттөө жана каттоо эсебине кирүүнү коопсуз кылуу.\n• Аналитика: Колдонмонун натыйжалуулугун өлчөө жана мүчүлүштүктөрдү оңдоо.\n• Юридикалык милдеттенмелер: Юридикалык суроо-талаптарга жооп берүү.\n\n4. ҮЧҮНЧҮ ТАРАП КЫЗМАТТАРЫ ЖАНА БӨЛҮШҮҮ\nКолдонмонун иштеши үчүн маалыматтарыңыз төмөнкү ишенимдүү үчүнчү тараптын кызмат көрсөтүүчүлөрү менен бөлүшүлүшү мүмкүн:\n\n• Google Firebase:\n  - Аутентификация: Идентификацияны коопсуз текшерүү үчүн.\n  - Firestore & Storage: Булуттагы маалыматтарды жана сүрөттөрдү сактоо үчүн.\n  - Аналитика: колдонуу статистикасын жашыруун талдоо.\n  - Crashlytics: Колдонмонун бузулуу отчетторун текшерүү.\n\n• Google AdMob:\n  - Колдонмодо жекелештирилген жарнамаларды тейлөө үчүн түзмөктүн идентификаторлорун (Жарнама ID) колдонот.\n\n5. МААЛЫМАТ КООПСУЗДУГУ\nДайындарыңыз тармактык стандарттуу коопсуздук протоколдору (SSL/TLS шифрлөө) менен корголот жана коопсуз Firebase серверлеринде сакталат. Бирок, интернет аркылуу эч кандай берүү 100% коопсуз кепилдик бере албайт.\n\n6. БАЛДАРДЫН ЖАПАСЫ\nБиздин тиркеме 13 жашка чыга элек балдарга арналган эмес. Эгерде биз 13 жашка чыга элек баланын жеке маалыматын билип туруп чогултканыбызды аныктасак, аны дароо жок кылабыз.\n\n7. МААЛЫМАТТАРДЫ ЖОК КЫЛУУ (АККАУНТТУ ЖОК КЫЛУУ)\nКолдонуучулар каалаган убакта Жөндөөлөрдөгү \"Каттоо эсебин жок кылуу\" опциясын колдонуп, каттоо эсебин жана бардык жеке маалыматтарды биротоло жок кыла алышат. Жок кылуу процесси кайра кайтарылгыс болуп саналат жана бардык мазмун (окуялар, комментарийлер) маалымат базасынан алынып салынат же анонимдүү.\n\n8. БИЗГЕ БАЙЛАНЫШ\nБул саясат боюнча суроолоруңуз болсо, биз менен байланышыңыз:\nЭлектрондук почта: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'КОЛДОНУУ ШАРТтары (EULA)\nАкыркы жаңыртылган: 27-декабрь, 2025-жыл\n\n1. ТАРАПТАР ЖАНА КАБЫЛ АЛУУ\nБул Колдонуу шарттары Codex тиркемесин (\"Колдонуучу\") жана Codexти (\"Компания\") жүктөп алып, колдонгондордун ортосундагы милдеттүү келишим болуп саналат. Тиркемени колдонуу менен сиз бул шарттарга макулсуз.\n\n2. ЭСЕПТИН КООПСУЗДУГУ\n• Колдонуучулар аккаунтунун коопсуздугу үчүн жеке жоопкерчилик тартышат.\n• Сырсөздү бөлүшүүгө катуу тыюу салынат.\n• Башкалардын атынан аккаунттарды түзүүгө же жасалма эсептерди түзүүгө жол берилбейт.\n\n3. МАЗМУН САЯСАТЫ ЖАНА КОЛДОНУУЧУЛАРДЫН ЖҮРҮМҮ (UGC)\nCodex колдонуучуларга мазмунду чыгарууга мүмкүндүк берет. Төмөнкү аракеттерге КАТУУ ТЫЮУ САЛЫНГАН жана эсептин биротоло жабылышына алып келет (тыйым салуу):\n\nA. Тыюу салынган мазмун:\n• Жек көрүү сөздөрү: расасына, динине, жынысына, сексуалдык ориентациясына же этникалык тегине негизделген дискриминация жана кемсинтүү.\n• Зордук-зомбулук жана бейбаштык: коркутуулар, куугунтуктоо, өзүн өзү өлтүрүүгө үндөгөн же өтө зордук-зомбулукту камтыган тексттер.\n• Порнография: Ачык сексуалдык материалдар жана балдарга зордук-зомбулук көрсөткөн бардык мазмун.\n• Мыйзамсыз иш-аракеттер: Баңгизаттарды сатуу, курал сатуу же кылмыштуулукка чакыруу.\n\nB. Спам жана Манипуляция:\n• Кайталануучу жорумдар, жалган окуулар же системаны манипуляциялоо.\n\n4. ИНТЕЛЛЕКТУАЛДЫК МЕНЧИК ЖАНА АВТОРДУК УКУК\n• Автордук укуктар: Codexте жазылган аңгемелердин жана китептердин автордук укугу 100% СИЗГЕ таандык. Codex сиздин жумушуңузга эч кандай менчик укугу жок деп ырастайт.\n• Лицензиялык грант: Колдонмого мазмунду жүктөө менен, сиз Codexке бул мазмунду колдонмонун ичинде көрсөтүү, жарыялоо, жайылтуу жана сактоо үчүн дүйнөлүк, роялтисиз лицензия бересиз.\n• Автордук укукту бузуу: Башка адамдын эмгегин уруксатсыз көчүрүүгө (плагиат) тыюу салынат. Автордук укукту бузган мазмун өчүрүлөт жана кайталанган укук бузуучулардын аккаунттары жабылат.\n\n5. ЖАЗЫЛУУ ЖАНА ВИРТУАЛДЫК ПРОДУКЦИЯЛАР (МОНЕТА)\n• Монета системасы: Колдонмодо сатылып алынган \"Монеталар\" чыныгы валюта эмес, виртуалдык продуктулар.\n• Төлөмдү кайтаруу саясаты: Санариптик товарлардын мүнөзүнө байланыштуу, Монета сатып алуулар кайтарылбайт.\n• Киреше модели: Авторлор Codex тарабынан белгиленген эрежелердин жана чектердин чегинде жазылуу системасы аркылуу тапкан төлөмдөрдү талап кыла алышат.\n\n6. ЭСКЕРТҮҮ\nӨтүнмө \"БОЛГОНДОЙ\" берилет. Codex үзгүлтүксүз же катасыз иштөөгө же маалыматтарды бардык жоготуулардан коргоого кепилдик бербейт. Codex колдонуучу бөлүшкөн мазмун үчүн жоопкерчилик тартпайт.\n\n7. ӨЗГӨРҮҮЛӨР\nCodex бул шарттарды каалаган убакта жаңыртуу укугун өзүнө калтырат. Негизги өзгөртүүлөр колдонмонун ичинде билдирилет.';

  @override
  String get genreTraveler => 'Жанр саякатчысы';

  @override
  String get marathonRunner => 'Марафончу';

  @override
  String get speedReader => 'Speed Reader';

  @override
  String get libraryWorm => 'Library Worm';

  @override
  String get loyalReader => 'Ишенимдүү окурман';

  @override
  String get consistencyKing => 'Consistency King';

  @override
  String get bestSeller => 'Best Seller';

  @override
  String get lordOfWords => 'Сөздөрдүн ээси';

  @override
  String get firstStep => 'Биринчи кадам';

  @override
  String get sharer => 'Бөлүшүүчү';

  @override
  String get patron => 'Патрон';

  @override
  String get founder => 'Уюштуруучу мүчөсү';

  @override
  String get level => 'Деңгээл';

  @override
  String get locked => 'КУЛПУЛГАН';

  @override
  String get writersOfTheDay => 'Күндүн жазуучулары';

  @override
  String get noCommentsYet => 'Азырынча комментарийлер жок.';

  @override
  String get storyWorld => 'Окуя дүйнөсү';

  @override
  String get exploreStoryWorld => 'Окуя дүйнөсүн изилдеңиз';

  @override
  String get worldAndGlossary => 'Дүйнө жана Глоссарий';

  @override
  String get timeline => 'Убакыт тилкеси';

  @override
  String get addCharacter => 'Тамга кошуу';

  @override
  String get editCharacter => 'Edit Character';

  @override
  String get charNameLabel => 'аты';

  @override
  String get charRoleLabel => 'Роль (Мыс: Каарман)';

  @override
  String get charDescLabel => 'Өзгөчөлүктөрү/Инсандык';

  @override
  String get noCharactersYet => 'Азырынча символдор кошулган жок.';

  @override
  String get unnamed => 'Аты жок';

  @override
  String get newEntry => 'Жаңы кириш';

  @override
  String get termNameLabel => 'Термин аты';

  @override
  String get descriptionLabel => 'Description';

  @override
  String get typeLocation => 'Жайгашкан жер';

  @override
  String get typeTerm => 'Мөөнөтү';

  @override
  String get typeLocationLabel => 'Жайгашкан жер';

  @override
  String get typeTermLabel => 'Мөөнөтү';

  @override
  String get typeItem => 'пункт';

  @override
  String get typeMagic => 'Сыйкыр';

  @override
  String get noDescription => 'Сүрөттөмө жок.';

  @override
  String get addEvent => 'Окуя кошуу';

  @override
  String get eventHint => 'Окуя боюнча кеңеш';

  @override
  String get addToPlaylist => 'Тизмеге кошуу';

  @override
  String get createPlaylist => 'Жаңы тизме түзүү';

  @override
  String get playlistNameHint =>
      'Тизме аты (Мис: Эң мыкты коркунучтуу окуялар)';

  @override
  String get noPlaylists => 'Сизде тизмелер жок.';

  @override
  String get noPublicPlaylists => 'Бул колдонуучу үчүн ачык тизмелер жок.';

  @override
  String get addedToPlaylist => 'Тизмеге кошулду';

  @override
  String get removedFromPlaylist => 'Тизмеден алынып салынды';

  @override
  String get deletePlaylistQuestion =>
      'Бул тизмени чын эле жок кылгыңыз келеби?';

  @override
  String get discussionTitle => 'Талкуулар';

  @override
  String get discussionPlaceholder => 'Ой бөлүшүңүз...';

  @override
  String get globalFeed => 'Global';

  @override
  String get followingFeed => 'Кийинки';

  @override
  String get repost => 'Репост';

  @override
  String get reply => 'Жооп бер';

  @override
  String get loadMore => 'Дагы жүктөө';

  @override
  String characterLimit(int count) {
    return 'Калган: $count';
  }

  @override
  String get reposted => 'Кайра жарыяланды';

  @override
  String get discussionDetailTitle => 'Талкуу чоо-жайы';

  @override
  String get discussionDeleted => 'Бул талкуу өчүрүлдү.';

  @override
  String get commentsTitle => 'Комментарийлер';

  @override
  String get noComments => 'Азырынча комментарийлер жок.';

  @override
  String get writeComment => 'Комментарий жаз...';

  @override
  String replyingTo(String userName) {
    return '$userName жооп берүү';
  }

  @override
  String get hintReply => 'Жооп жаз...';

  @override
  String get hintComment => 'Комментарий жаз...';

  @override
  String get selectStory => 'Окуяны тандаңыз';

  @override
  String get searchBook => 'Китеп издөө...';

  @override
  String get noResults => 'Натыйжа жок.';

  @override
  String get anonymous => 'Anonymous';

  @override
  String get emptyFollowing => 'Кийинки түрмөк бош.';

  @override
  String get quoteShared => 'Цитата бөлүшүлдү!';

  @override
  String get quote => 'Цитата';

  @override
  String get quoteSubtitle => 'Комментарий менен бөлүшүңүз';

  @override
  String get reportReason => 'Себебин билдирүү...';

  @override
  String get writeSomething => 'Бир нерсе жаз...';

  @override
  String get authorLabel => 'Автор';

  @override
  String get readButton => 'ОКУ';

  @override
  String shareText(String content) {
    return '$content \n\nCodex колдонмосунда бөлүшүлгөн.';
  }

  @override
  String get timeJustNow => 'Азыр эле';

  @override
  String timeMinutes(int count) {
    return '$count мүнөт мурун';
  }

  @override
  String timeHours(int count) {
    return '$count саат мурун';
  }

  @override
  String timeDays(int count) {
    return '$count күн мурун';
  }

  @override
  String get popularSearches => 'Популярдуу издөөлөр';

  @override
  String get discussionsTab => 'Талкуулар';

  @override
  String get booksTab => 'Китептер';

  @override
  String get noDiscussionFound => 'Дал келген талкуу табылган жок.';

  @override
  String get incomeSection => 'Киреше';

  @override
  String get blockUser => 'Бөгөттөлгөн колдонуучулар';

  @override
  String get noBlockedUsers => 'Бөгөттөлгөн колдонуучулар жок.';

  @override
  String get unblockSuccess => 'Колдонуучу бөгөттөн чыгарылды.';

  @override
  String get userBlocked => 'Колдонуучу бөгөттөлгөн';

  @override
  String get reportSent => 'Отчет жөнөтүлдү.';

  @override
  String get userBlockedDescription =>
      'Сиз бул профилди көрө албайсыз, анткени сиз бул колдонуучуну бөгөттөп койгонсуз.';

  @override
  String get unblockUserCapital => 'БЛОКТОН АЛУУ';

  @override
  String get addToList => 'Тизмеге кошуу';

  @override
  String get createNewList => 'Жаңы тизме түзүү';

  @override
  String get listNameHint => 'Тизме аты (Мис: Кайгылуу окуялар)';

  @override
  String get noListsYet => 'Сизде азырынча тизмелер жок.';

  @override
  String get untitledList => 'Аталбаган тизме';

  @override
  String get seeAll => 'Баарын көрүү';

  @override
  String get noTrendingTags => 'Азырынча трендде болгон тэгдер жок';

  @override
  String get quickSearch => 'Ыкчам издөө';

  @override
  String get trendingTitle => 'Сиз үчүн тренд';

  @override
  String get confirmPassword => 'Жаңы сырсөздү ырастоо';

  @override
  String get passwordsDoNotMatch => 'Сырсөздөр дал келбейт.';

  @override
  String get usernameAlreadyExists =>
      'Колдонуучунун аты мурунтан эле алынган, башкасын байкап көрүңүз.';

  @override
  String get googleAccountRestored =>
      'Эски каттоо эсеби ийгиликтүү калыбына келтирилди.';

  @override
  String get ageRequiredForGoogle => 'Улантуу үчүн туулган күндү тандаңыз.';

  @override
  String get emailAlreadyInUse =>
      'Электрондук почта мурунтан эле колдонулууда.';

  @override
  String get weakPassword => 'Сырсөз өтө начар.';

  @override
  String get passwordWrong => 'Туура эмес сырсөз';

  @override
  String get logoutConfirmation => 'Чын эле чыгасызбы?';

  @override
  String get pioneerBadge => 'Пионер';

  @override
  String get pioneerBadgeDesc => 'Кодекстин алгачкы мүчөсү';

  @override
  String registrationRank(int rank) {
    return 'Каттоо даражасы: $rank';
  }

  @override
  String get verifiedBadge => 'Текшерилди';

  @override
  String get verifiedBadgeDesc => 'Текшерилген жазуучу';

  @override
  String get wordHunterDesc => '10 000 сөз табылган';

  @override
  String get chapterBeastDesc => '50 бөлүмдү окуу';

  @override
  String get genreTravelerDesc => '5 түрдүү жанрда окуу';

  @override
  String get marathonRunnerDesc => 'Үч саат тынымсыз окуу';

  @override
  String get speedReaderDesc => 'Бир күндө бир китепти бүтүрдү';

  @override
  String get libraryWormDesc => 'Китепканага 20 китеп кошулду';

  @override
  String get loyalReaderDesc => '7 күн катары менен кирди';

  @override
  String get consistencyKingDesc => 'Бир ай бою күн сайын жаздым';

  @override
  String get bestSellerDesc => '1000 окурманга жетти';

  @override
  String get lordOfWordsDesc => '100 000ден ашык сөздөрдү жазган';

  @override
  String get firstStepDesc => 'Биринчи окуя жарыяланган';

  @override
  String get sharerDesc => 'Достор менен 10 окуяны бөлүштү';

  @override
  String get patronDesc => 'Авторду тыйындар менен колдогон';

  @override
  String get founderDesc => 'Биринчи 100 мүчөнүн бири';

  @override
  String get like => 'Like';

  @override
  String get nope => 'Жок';

  @override
  String get superLike => 'Супер лайк';

  @override
  String get swipeLimitReached => 'Күнүмдүк серпүүнүн чегине жеттиңиз!';

  @override
  String get hour => 'саат';

  @override
  String get minute => 'мин';

  @override
  String get second => 'сек';

  @override
  String get charImageLabel => 'Каарман сүрөтү';

  @override
  String get editEntry => 'Жазууну түзөтүү';

  @override
  String get type => 'Түр';

  @override
  String get noEntriesYet => 'Азырынча жазуулар жок.';

  @override
  String get editEvent => 'Окуяны түзөтүү';

  @override
  String get noEventsYet => 'Азырынча иш-чаралар жок.';

  @override
  String get search => 'Издөө';

  @override
  String get matureContentInfo =>
      'Бул окуя чоңдорго арналган мазмунду (зордук-зомбулук, жаргон же сексуалдык) камтыйбы?';

  @override
  String get freeChaptersCount => 'Акысыз бөлүмдөрдүн саны';

  @override
  String get storyTitleHint => 'Окуяңыздын аталышын бериңиз...';

  @override
  String get freeChaptersCountLabel => 'Акысыз бөлүмдөрдүн саны';

  @override
  String get storySummaryHint => 'Окурмандарга кыскача корутунду жазыңыз.';

  @override
  String get trending => 'Трендде';

  @override
  String get newLabel => 'ЖАНЫ';

  @override
  String get mostPopularWork => 'Эң популярдуу иш';

  @override
  String get joinedAt => 'Кошулган';

  @override
  String get socialMedia => 'Социалдык медиа';

  @override
  String get months => 'айлар';

  @override
  String get paymentMethodInfo => 'Төлөм ыкмасы жөнүндө маалымат';

  @override
  String get paymentMethodHint => 'Төлөм ыкмасын тандаңыз же кошуңуз';

  @override
  String get systemDeduction => 'Системалык чегерүү';

  @override
  String get popularFeed => 'Популярдуу канал';

  @override
  String get discussionSearchHint => 'Китеп, тема же тег издөө...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count жоопту көрүү',
      one: '1 жоопту көрүү',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Окуялар',
      one: '1 Окуя',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return '\'$name\' тизмесин карап көрүңүз! $name окуяларды камтыйт.';
  }

  @override
  String get sharePost => 'Бөлүшүү';

  @override
  String get noDiscussions => 'Бул жерде тынч. Тынчтыкты буз!';

  @override
  String get social => 'Социалдык';

  @override
  String get system => 'Система';

  @override
  String get notificationsTitle => 'Эскертмелер';

  @override
  String get unblockUser => 'Бөгөттөн чыгаруу';

  @override
  String get charactersLabel => 'Каармандар';

  @override
  String get today => 'Бүгүн';

  @override
  String get startDiscussion => 'Талкууну баштоо';

  @override
  String get reportPost => 'Баяндама';

  @override
  String get legalSection => 'Юридикалык';

  @override
  String get noTrending => 'Азырынча тренд жок';

  @override
  String get amount => 'Суммасы';

  @override
  String get invalidFeaturedCleared =>
      'Жараксыз өзгөчөлөнгөн жазуулар тазаланды.';

  @override
  String get blockConfirmation =>
      'Бул колдонуучуну чын эле бөгөттөгүңүз келеби?';

  @override
  String get recommendationsForYou => 'Сиз үчүн сунуштар';

  @override
  String get noRecommendations => 'Азырынча сунуштар жок.';

  @override
  String get noStoriesFound => 'Окуялар табылган жок.';

  @override
  String get users => 'Колдонуучулар';

  @override
  String get searchForUsers => 'Колдонуучуларды издөө үчүн териңиз...';

  @override
  String get noUsersFound => 'Колдонуучулар табылган жок.';

  @override
  String get requests => 'Суранычтар';

  @override
  String get matches => 'Матчтар';

  @override
  String get noMatchesYet => 'Азырынча дал келгендер жок.';

  @override
  String get selected => 'Тандалган';

  @override
  String get mostLikedChapter => 'Эң көп жактырылган бөлүм';

  @override
  String get cantMessage => 'Билдирүү жөнөтүлбөй жатат';

  @override
  String get copy => 'Көчүрүү';

  @override
  String get addSection => 'Бөлүм кошуу';

  @override
  String get popularTags => 'Популярдуу тегдер';

  @override
  String get writerStats => 'Жазуучу статистикасы';

  @override
  String get mustLogin => 'Сиз кирүү керек';

  @override
  String get readyToExploreWorld => 'Жаңы дүйнөлөрдү изилдөөгө даярсызбы?';

  @override
  String get viewWorld => 'Дүйнөнү көрүү';

  @override
  String get resume => 'Резюме';

  @override
  String get finish => 'Бүтүрүү';

  @override
  String get tags => 'Тегдер';

  @override
  String get adultContentWarning => 'Чоңдор үчүн эскертүү (18+)';

  @override
  String get freeChapters => 'Акысыз бөлүмдөр';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Колдонуучу';

  @override
  String get photoSent => '📸 Сүрөт жөнөтүлдү';

  @override
  String get photoMessage2 => '📸 Сүрөт';

  @override
  String get contentLoadError => 'Мазмунду жүктөө катасы.';

  @override
  String get paymentError => 'Төлөм катасы';

  @override
  String get errorGeneric => 'Ката';

  @override
  String get storyLanguage => 'Окуя тили';

  @override
  String get contentLanguagePref => 'Мазмун тилинин артыкчылыктары';

  @override
  String get contentLangDesc =>
      'Изилдөө бетинде кайсы тилдеги мазмунду көргүңүз келет?';

  @override
  String get contentSection => 'МАЗМУНУ';

  @override
  String get chinese => 'кытай';

  @override
  String get hindi => 'хинди';

  @override
  String get portuguese => 'португалча';

  @override
  String get japanese => 'япон';

  @override
  String get arabic => 'арабча';

  @override
  String get korean => 'корейче';

  @override
  String get sendFeedback => 'Пикир жөнөтүү';

  @override
  String get feedbackPlaceholder => 'Ката, сунуш же даттануу жазуу...';

  @override
  String get feedbackSent => 'Билдирүү жөнөтүлдү!';

  @override
  String get noFeedback => 'Азырынча билдирүүлөр жок.';

  @override
  String get writeReply => 'Жообуңузду жазыңыз...';

  @override
  String get replySent => 'Жооп жөнөтүлдү!';

  @override
  String get systemAndFeedback => 'Система';

  @override
  String get signature => 'Кол коюу';

  @override
  String get codexTeam => 'CODEX командасы';

  @override
  String get feedbackTitle => 'Пикир';

  @override
  String get feedbackSubtitle => 'Биз сизден уккубуз келет!';

  @override
  String get feedbackHint => 'Пикириңизди бул жерге жазыңыз...';

  @override
  String get feedbackError =>
      'Пикир жөнөтүлбөй койду. Сураныч, кийинчерээк кайра аракет кылыңыз.';

  @override
  String get feedbackTypeLabel => 'Пикир түрү';

  @override
  String get bugReport => 'Мүчүлүштүк тууралуу отчет';

  @override
  String get featureRequest => 'Функция сурамы';

  @override
  String get generalFeedback => 'Жалпы пикир';

  @override
  String get selectFeedbackType => 'Пикир түрүн тандаңыз';

  @override
  String get feedbackTypeRequired => 'Пикирдин түрү талап кылынат.';

  @override
  String get yourMessage => 'Сиздин билдирүү';

  @override
  String get adminReply => 'Админ жооп';

  @override
  String get waitingForReply => 'Жооп күтүүдө...';

  @override
  String get updateAvailableTitle => 'Жаңы жаңыртуу жеткиликтүү!';

  @override
  String get updateAvailableDesc =>
      'Жакшыраак тажрыйба жана жаңы функциялар үчүн жаңыртууну жүктөп алыңыз.';

  @override
  String get updateRequiredDesc =>
      'Колдонмону колдонууну улантуу үчүн бул жаңыртууну орнотушуңуз керек.';

  @override
  String get updateNowButton => 'Азыр жаңыртуу';

  @override
  String get updateLaterButton => 'Кийинчерээк';

  @override
  String get updateRequiredWarning => 'Бул жаңыртуу талап кылынат';

  @override
  String get tutorialHomeWalletTitle => 'Капчык жана дүкөн';

  @override
  String get tutorialHomeWalletDesc =>
      'Codex Coin балансыңызды көрүп, дүкөндөн жаңы тыйындарды сатып алыңыз.';

  @override
  String get tutorialHomeNotificationsTitle => 'Эскертмелер';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Окуяларыңыз жана жаңы жолдоочуларыңыз тууралуу заматта эскертмелерди алыңыз.';

  @override
  String get tutorialHomeChatTitle => 'Кабарлар';

  @override
  String get tutorialHomeChatDesc =>
      'Башка жазуучулар жана окурмандар менен билдирүү.';

  @override
  String get tutorialHomeForumTitle => 'Форум жана талкуу';

  @override
  String get tutorialHomeForumDesc =>
      'Коомчулук менен баарлашуу жана темаларды талкуулоо үчүн бул жерде колдонуңуз.';

  @override
  String get tutorialHomeWriteTitle => 'Окуя жаз';

  @override
  String get tutorialHomeWriteDesc =>
      'Өзүңүздүн окуяңызды түзүү жана аны дүйнөгө жарыялоо үчүн бул баскычты басыңыз.';

  @override
  String get tutorialHomeProfileTitle => 'Менин профилим';

  @override
  String get tutorialHomeProfileDesc =>
      'Окуяларыңызды жана профилиңиздин жөндөөлөрүн башкаруу үчүн бул жерге өтүңүз.';

  @override
  String get tutorialHomeMatchTitle => 'Writer Match';

  @override
  String get tutorialHomeMatchDesc =>
      'Жаңы жазуучуларды таап, дал келүү үчүн бул баскычты колдонуңуз! Келгиле, аракет кылалы.';

  @override
  String get tutorialChatNewMsgTitle => 'Жаңы билдирүү';

  @override
  String get tutorialChatNewMsgDesc => 'Бул жерден жаңы чатты баштаңыз.';

  @override
  String get tutorialChatSearchTitle => 'Издөө';

  @override
  String get tutorialChatSearchDesc => 'Учурдагы чаттарыңыздан издеңиз.';

  @override
  String get tutorialProfileEditTitle => 'Профильди түзөтүү';

  @override
  String get tutorialProfileEditDesc =>
      'Биографияңызды, колдонуучу атыңызды жана профиль сүрөттөрүңүздү бул жерден жаңыртыңыз.';

  @override
  String get tutorialProfileSettingsTitle => 'Орнотуулар';

  @override
  String get tutorialProfileSettingsDesc =>
      'Колдонмонун тандоолорун, купуялык жөндөөлөрүн жана теманы бул жерден башкарыңыз.';

  @override
  String get tutorialSearchTitle => 'Комплекстүү издөө';

  @override
  String get tutorialSearchDesc =>
      'Окуянын аты, автору же ачкыч сөздөрү боюнча издеңиз.';

  @override
  String get tutorialSearchCategoriesTitle => 'Категориялар';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Сизди кызыктырган жанрларды тандоо менен окуяларды чыпкалаңыз.';

  @override
  String get tutorialDiscussionTitle => 'Талкуу темалары';

  @override
  String get tutorialDiscussionDesc =>
      'Коомчулук менен баарлаша ала турган учурдагы талкууларды көрүңүз.';

  @override
  String get tutorialDiscussionAddTitle => 'Жаңы Теманы ачуу';

  @override
  String get tutorialDiscussionAddDesc =>
      'Өзүңүздүн талкуу темаңызды баштоо үчүн бул баскычты колдонуңуз.';

  @override
  String get tutorialCoinPackagesTitle => 'Codex Coin пакеттери';

  @override
  String get tutorialCoinPackagesDesc =>
      'Оригиналдуу окуяларга жетүү жана жазуучуларды колдоо үчүн тыйындарды алыңыз.';

  @override
  String get tutorialCoinFreeTitle => 'Free Coin';

  @override
  String get tutorialCoinFreeDesc =>
      'Жарнамаларды же күнүмдүк бонустарды көрүү аркылуу бекер тыйын табыңыз.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Даража чыпкалары';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Апта сайын, ай сайын же бардык убактагы мыктыларды көрүңүз.';

  @override
  String get tutorialLeaderboardListTitle => 'Подиум';

  @override
  String get tutorialLeaderboardListDesc =>
      'Колдонмонун эң популярдуу жазуучуларын жана окуяларын табыңыз.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Story Cover';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Окурмандарды таасирлентүү үчүн укмуштуудай мукаба сүрөтүн жүктөңүз.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Окуянын чоо-жайы';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Аталышын, кыскача баяндамасын жана жанрларын коюу менен окуяңызды аныктаңыз.';

  @override
  String get tutorialWriteStatsTitle => 'Жазуучу статистикасы';

  @override
  String get tutorialWriteStatsDesc =>
      'Окуяларыңыздын жалпы окулганына, жактырууларына жана жолдоочуларына бул жерден көз салыңыз.';

  @override
  String get tutorialWriteCreateTitle => 'Жаңы окуя түзүү';

  @override
  String get tutorialWriteCreateDesc =>
      'Фантазияңызды ачыңыз! Жаңы окуя жазуу үчүн бул баскычты колдонуңуз.';

  @override
  String get tutorialReadingSettingsTitle => 'Көрүнүү жөндөөлөрү';

  @override
  String get tutorialReadingSettingsDesc =>
      'Ариптин өлчөмүн, түрүн жана фон түсүн өзүңүз каалагандай тууралаңыз.';

  @override
  String get tutorialReadingTtsTitle => 'Үн окуу';

  @override
  String get tutorialReadingTtsDesc =>
      'Окуяны уккуңуз келеби? Бул баскыч менен үн менен окууну баштаңыз.';

  @override
  String get tutorialReadingLikeTitle => 'Лайк жана Комментарий';

  @override
  String get tutorialReadingLikeDesc =>
      'Авторду колдоо үчүн окуяга лайк басып, комментарийлерде ой бөлүшүңүз.';

  @override
  String get tutorialMatchCardTitle => 'Жазуучу карталары';

  @override
  String get tutorialMatchCardDesc =>
      'Жазуучунун профилдерин жана популярдуу окуяларды бул жерден көрүңүз.';

  @override
  String get tutorialMatchLikeTitle => 'Like';

  @override
  String get tutorialMatchLikeDesc =>
      'Жазуучуну жактыруу үчүн оңго сүрүңүз же бул баскычты басыңыз.';

  @override
  String get tutorialMatchDislikeTitle => 'Өтүү';

  @override
  String get tutorialMatchDislikeDesc =>
      'Солго сүрүңүз же кызыкпасаңыз бул баскычты басыңыз.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Супер лайк';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Аябай жактыбы? Көңүл буруу үчүн супер лайк!';

  @override
  String get tutorialSkip => 'ӨТКӨРҮҮ';

  @override
  String get tutorialContinueReadingTitle => 'Окууну улантуу';

  @override
  String get tutorialContinueReadingDesc =>
      'Окуяларыңызды токтогон жерден улантыңыз.';

  @override
  String get tutorialStoryCardsTitle => 'Окуя карталары';

  @override
  String get tutorialStoryCardsDesc =>
      'Окууну баштоо же чоо-жайын көрүү үчүн таптап коюңуз.';

  @override
  String get tutorialLibraryTitle => 'Сиздин китепкана';

  @override
  String get tutorialLibraryDesc =>
      'Сакталган окуяларыңызга, жүктөп алууларыңызга жана окуу тизмелериңизге бул жерден кириңиз.';

  @override
  String get tutorialMenuSettingsTitle => 'Меню жана Орнотуулар';

  @override
  String get tutorialMenuSettingsDesc =>
      'Бул менюдан жөндөөлөрдү, тема параметрлерин, лидер тактасын жана башкаларды табыңыз.';

  @override
  String get tutorialWelcomeTitle => 'Codexке кош келиңиз!';

  @override
  String get tutorialWelcomeDesc =>
      'Келгиле, сизди колдонмо менен тааныштыралы. Улантуу же сапарды өткөрүп жиберүү үчүн каалаган жерди таптаңыз.';

  @override
  String get totalLabel => 'жалпы';

  @override
  String get reactionsLabel => 'Реакциялар';

  @override
  String get voiceNotesLabel => 'Үн жазуулары';

  @override
  String get recordLabel => 'Жаздыруу';

  @override
  String get noVoiceNotes => 'Азырынча үн жазуулары жок';

  @override
  String get firstVoiceNotePrompt => 'Биринчи үн жазуусун калтырыңыз!';

  @override
  String get microphonePermissionRequired => 'Микрофонго уруксат талап кылынат';

  @override
  String get saveVoiceNote => 'Үн эскертүүсүн сактоо';

  @override
  String paragraphRecordingLabel(int index) {
    return '$index абзац үчүн үн жаздыруу';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Макс $time';
  }

  @override
  String get startRecordingPrompt => 'Жазууну баштоо үчүн баскычты басыңыз';

  @override
  String get voiceNoteUploadError => 'Үн жазуу жүктөлбөй калды';

  @override
  String get report => 'Баяндама';

  @override
  String get podcastStudio => 'Подкаст студиясы';

  @override
  String get soundEffects => 'Үн эффекттери';

  @override
  String get startNarrationPrompt =>
      'Бөлүмдү баяндап баштоо үчүн жаздыруу баскычын таптаңыз';

  @override
  String get narrationUploading => 'Баяндама жүктөлүүдө...';

  @override
  String get narrationUploadSuccess => 'Ийгиликтүү жүктөлүп берилди!';

  @override
  String get narrationUploadError => 'Жүктөп берүү ишке ашкан жок';

  @override
  String get selectNarration => 'Баяндоону тандаңыз';

  @override
  String narratorLabel(String name) {
    return 'Баяндоочу: $name';
  }

  @override
  String get noNarrations => 'Азырынча баяндар жок';

  @override
  String get firstNarrationPrompt => 'Биринчи аудиокитепти жазыңыз!';

  @override
  String get pendingNarrationsEmpty => 'Күтүүдөгү баяндар жок';

  @override
  String get approve => 'Кабыл алуу';

  @override
  String get nowPlaying => 'АЗЫР ОЙНОЙТ';

  @override
  String get sleepTimer => 'Уйку таймери';

  @override
  String minutesLabel(int minutes) {
    return '$minutes мүнөт';
  }

  @override
  String get endOfChapter => 'Бөлүмдүн аягы';

  @override
  String stopAfterMinutes(int minutes) {
    return '$minutes мүнөттөн кийин токтоңуз';
  }

  @override
  String get newAudioChapter => 'Жаңы аудио бөлүмү';

  @override
  String get editAudioChapter => 'Бөлүмдү түзөтүү';

  @override
  String get recordingStatusLabel => 'Жаздырууда...';

  @override
  String get recordingCompleteLabel => 'Жаздыруу аяктады';

  @override
  String get rerecordLabel => 'Кайра жаздыруу';

  @override
  String get readyToRecordLabel => 'Жаздырууга даяр';

  @override
  String get startRecordingActionLabel =>
      'Жазууну баштоо үчүн баскычты басыңыз';

  @override
  String get storyFormat => 'Окуя форматы';

  @override
  String get writtenStory => 'Жазылган окуя';

  @override
  String get writeText => 'Текст катары жаз';

  @override
  String get audioStory => 'Аудио окуя';

  @override
  String get recordAudio => 'Аудио катары жазыңыз';

  @override
  String get audioStoryInfo =>
      'Окуяңызды аудио катары жаздырасыз. Ар бир бөлүмдү микрофон менен окуй аласыз.';

  @override
  String get effectRain => 'Жамгыр';

  @override
  String get effectThunder => 'Күн күркүрөө';

  @override
  String get effectWind => 'шамал';

  @override
  String get effectFire => 'Өрт';

  @override
  String get effectOcean => 'Океан толкундары';

  @override
  String get effectBirds => 'Канаттуулар';

  @override
  String get effectFootsteps => 'Кадамдар';

  @override
  String get effectDoor => 'Эшиктин ачылышы';

  @override
  String get effectKnock => 'Эшик тыкылдатуу';

  @override
  String get effectGlass => 'Glass Breaking';

  @override
  String get effectSuspense => 'Суспенз';

  @override
  String get effectRomantic => 'Romantic';

  @override
  String get effectHappy => 'бактылуу';

  @override
  String get effectSad => 'Кайгылуу';

  @override
  String get effectHorror => 'Ужас';

  @override
  String get effectCrowd => 'Эл';

  @override
  String get effectCity => 'City';

  @override
  String get effectForest => 'Токой';

  @override
  String get anonymousLabel => 'Anonymous';

  @override
  String get categoryNature => 'Жаратылыш';

  @override
  String get categoryAction => 'Акция';

  @override
  String get categoryMusic => 'Музыка';

  @override
  String get categoryAmbience => 'Атмосфера';

  @override
  String get pleaseEnterChapterTitle => 'Сураныч, бөлүмдүн аталышын киргизиңиз';

  @override
  String get pleaseRecordAudio => 'Сураныч аудио жаздырыңыз';

  @override
  String get paragraph => 'Абзац';

  @override
  String get noPendingNarrations => 'Күтүүдөгү баяндар жок';

  @override
  String effectsCount(int count) {
    return '$count эффектилери';
  }

  @override
  String get studioGain => 'Пайда';

  @override
  String get studioReverb => 'Reverb';

  @override
  String get studioNoiseReduction => 'Noise Reduction';

  @override
  String get micSettings => 'Микрофон жөндөөлөрү';

  @override
  String get waveform => 'Толкун формасы';

  @override
  String get fromYourVoice => 'Сиздин үнүңүздөн';

  @override
  String get listenNow => 'Азыр ук';

  @override
  String get minutes => 'Мүнөттөр';

  @override
  String get effectPiano => 'Пианино';

  @override
  String get speed => 'Ылдамдык';

  @override
  String get likeVerb => 'Like';

  @override
  String get studioRecording => 'Жаздыруу';

  @override
  String get studioPaused => 'Тындырылды';

  @override
  String get studioResume => 'Резюме';

  @override
  String get studioStop => 'Токто';

  @override
  String get studioTrimStart => 'Кыркып баштоо';

  @override
  String get studioTrimEnd => 'Аягын кыркыңыз';

  @override
  String get studioDeleteSegment => 'Сегменти жок кылуу';

  @override
  String get studioNoiseRemoval => 'Noise Removal';

  @override
  String get studioAudioCleaning => 'Аудио тазалоо';

  @override
  String get studioEffectsLibrary => 'Effects Library';

  @override
  String get authorNote => 'Автордун эскертүүсү';

  @override
  String get listenAuthorNote => 'Автордун эскертүүсүн угуңуз';

  @override
  String get addToCollection => 'Коллекцияга кошуу';

  @override
  String get createCollection => 'Коллекция түзүү';

  @override
  String get collectionName => 'Коллекциянын аты';

  @override
  String get myCollections => 'Менин коллекцияларым';

  @override
  String get readyToRecord => 'Жаздырууга даяр';

  @override
  String get script => 'Скрипт';

  @override
  String get autoScroll => 'Auto Scroll';

  @override
  String get discardRecordingTitle => 'Жаздырууну жокко чыгаруу';

  @override
  String get discardRecordingDesc => 'Жаздыруу сүрөттөмөсүн жокко чыгаруу';

  @override
  String get uploadSuccess => 'Жүктөп берүү ийгиликтүү болду';

  @override
  String uploadFailed(String error) {
    return 'Жүктөп берүү ишке ашкан жок';
  }

  @override
  String get narrationPublishedTitle => 'Баяндама жарыяланды';

  @override
  String get narrationPublishedDesc => 'Баяндама Жарыяланган Description';

  @override
  String get micPermissionRequired => 'Микрофонго уруксат талап кылынат';

  @override
  String get giftLabel => 'Белек белгиси';

  @override
  String get bookmark => 'Bookmark';

  @override
  String get bookmarkAdded => 'Кыстарма кошулду';

  @override
  String get bookmarkRemoved => 'Кыстарма алынып салынды';

  @override
  String get selectGift => 'Белекти тандаңыз';

  @override
  String giftSent(String name) {
    return 'Белек төмөнкүгө жөнөтүлдү: $name';
  }

  @override
  String get premiumListening => 'Premium угуу';

  @override
  String get noCollectionsYet => 'Азырынча коллекциялар жок.';

  @override
  String get createFirstCollection => 'Биринчи коллекцияңызды түзүңүз!';

  @override
  String storiesCount(int count) {
    return '$count окуялар';
  }

  @override
  String get addedToCollection => 'Коллекцияга кошулду';

  @override
  String get removedFromCollection => 'Коллекциядан алынып салынды';

  @override
  String get reviewRecording => 'Жазууну карап чыгуу';

  @override
  String get rerecord => 'Кайра жаздыруу';

  @override
  String get exitRecordingTitle => 'Жаздыруудан чыгуу';

  @override
  String get exitRecordingMessage => 'Жазып жаткан билдирүүдөн чыгуу';

  @override
  String get effectAdded => 'Эффект кошулду';

  @override
  String get cutRegions => 'Региондорду кесип';

  @override
  String get recording => 'Жаздыруу';

  @override
  String get ready => 'Даяр';

  @override
  String get voiceNote => 'Үн эскертүүсү';

  @override
  String get ecoCancellation => 'Эко жокко чыгаруу';

  @override
  String get audioCompression => 'Аудио кысуу';

  @override
  String get scriptReading => 'Окуу';

  @override
  String get scriptWriting => 'Жазуу';

  @override
  String get scriptWritingHint => 'Сценарий жазуу боюнча кеңеш';

  @override
  String get enterScriptHint => 'Скрипт кеңешин киргизиңиз';

  @override
  String get audioEditor => 'Аудио редактор';

  @override
  String get trimAudio => 'Аудио кыркыңыз';

  @override
  String get audioEffects => 'Аудио эффекттер';

  @override
  String get fadeEffects => 'Өчүрүүчү эффекттер';

  @override
  String get backgroundMusic => 'Фондук музыка';

  @override
  String get noiseReduction => 'Noise Reduction';

  @override
  String get bassBoost => 'Bass Boost';

  @override
  String get reverb => 'Reverb';

  @override
  String get duration => 'Узактыгы';

  @override
  String get applyChanges => 'Өзгөртүүлөрдү колдонуу';

  @override
  String get bgMusicRain => 'Жамгыр';

  @override
  String get bgMusicForest => 'Токой';

  @override
  String get bgMusicPiano => 'пианино';

  @override
  String get bgMusicLofi => 'Lofi';

  @override
  String get bgMusicOcean => 'Океан';

  @override
  String get bgMusicCafe => 'Кафе';

  @override
  String get equalizer => 'Эквалайзер';

  @override
  String get bass => 'Бас';

  @override
  String get treble => 'Үч эсе';

  @override
  String get reset => 'Калыбына келтирүү';

  @override
  String get addBookmark => 'Кыстарма кошуу';

  @override
  String get bookmarks => 'Кыстармалар';

  @override
  String get noBookmarks => 'Азырынча кыстармалар жок.';

  @override
  String get downloadForOffline => 'Оффлайн жүктөп алыңыз';

  @override
  String get downloading => 'Жүктөлүүдө...';

  @override
  String get deleteDownload => 'Жүктөөнү жок кылуу';

  @override
  String get deleteDownloadConfirm => 'Жок кылуу Жүктөөнү ырастоо';

  @override
  String get shareAtTime => 'Убагында бөлүшүү';

  @override
  String get searchWord => 'Издөө Word';

  @override
  String get chapterTitle => 'Бөлүмдүн аталышы';

  @override
  String get apply => 'Колдонуу';

  @override
  String get maxDistance => 'Max Distance';

  @override
  String get defaultUserName => 'Колдонуучу';

  @override
  String get insufficientCoinsForSuperLike =>
      'Редактордун тандоосу үчүн тыйындар жетишсиз!';

  @override
  String get km => 'км';

  @override
  String get storyNotFound => 'Окуя табылган жок';

  @override
  String get continueListening => 'Укууну улантуу';

  @override
  String get continueReadingPrefix => 'Кайда кеттиңиз:';

  @override
  String get startListening => 'УКТАЙБЫЗ';

  @override
  String get minutesAbbr => 'мин';

  @override
  String get audioNote => 'Аудио эскертүү';

  @override
  String get commentAction => 'Комментарий';

  @override
  String get commentNotificationTitle => 'Окуяңызга жаңы комментарий! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username цитатага комментарий берди: \"$username\"';
  }

  @override
  String get tokenError => 'Токен маалыматы жеткиликсиз.';

  @override
  String get socialLikeNotifTitle => 'Жаңы Like';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name сиздин постуңуз жакты: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'Жаңы жооп';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name сиздин билдирүүңүзгө жооп берди: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Цитаталанган';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name сиздин постуңуздан цитата келтирди: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'Кайра жарыяланды';

  @override
  String socialRepostNotifBody(String name) {
    return '$name сиздин постуңузду репост кылды.';
  }

  @override
  String get codexCoinRateTR => '1 Codex монетасы = 3.00 TL';

  @override
  String get codexCoinRateUSD => '1 Кодекстин монетасы = 0,20';

  @override
  String codexCoinLabel(int amount) {
    return 'суммасы CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Башкаруу жана орнотуулар';

  @override
  String get loginRequired => 'Сураныч, кириңиз';

  @override
  String get noDrafts => 'Сомолор табылган жок.';

  @override
  String get defaultShareText => 'Codex окуяларынан цитата...';

  @override
  String get requiredField => 'Бул талаа талап кылынат';

  @override
  String get passwordMismatch => 'Сырсөздөр дал келбейт';

  @override
  String get other => 'Башка';

  @override
  String get postUpdated => 'Пост жаңырды!';

  @override
  String get commentDeleted => 'Комментарий өчүрүлдү!';

  @override
  String get editComment => 'Комментарийди түзөтүү';

  @override
  String get commentUpdated => 'Комментарий жаңырды!';

  @override
  String get userBlockedYou => 'Бул колдонуучу сизди бөгөттөп койду';

  @override
  String get unblock => 'Бөгөттөн чыгаруу';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'АКТИВДҮҮ';

  @override
  String get premiumFeatureNoAds => 'Жарнамасыз тажрыйба';

  @override
  String get premiumFeatureMonthlyCoins => '45 Codex монеталары ай сайын';

  @override
  String get premiumFeatureBadge => 'Эксклюзивдүү премиум төш белги';

  @override
  String premiumExpiryDate(String date) {
    return 'Мөөнөтү бүтөт: $date';
  }

  @override
  String get purchaseButton => 'Сатып алуу';

  @override
  String get restorePurchases => 'Сатып алууларды калыбына келтирүү';

  @override
  String get coinPackageSubtitle => 'Codex Coin пакети';

  @override
  String get premiumActivated => 'Премиум мүчөлүк жандырылды! 🎉';

  @override
  String get giftReceivedTitle => 'Белек алынды! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName сизге $senderName тыйындарды \'$senderName\' үчүн жөнөттү!';
  }

  @override
  String get giftSentTitle => 'Белек жөнөтүлдү✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Сиз авторго $amount тыйын жөнөттүңүз $amount.';
  }

  @override
  String get premiumActiveTitle => 'Premium Active! 🌟';

  @override
  String get premiumActiveBody =>
      'Codex Premium мүчөлүгүңүз ийгиликтүү жандырылды. Рахмат!';

  @override
  String get coinsLoadedTitle => 'Тыйындар жүктөлдү 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Монеталар сиздин эсебиңизге кошулду. Бактылуу окуу!';
  }

  @override
  String get editorsChoiceDesc => 'Сөзсүз окуш керек, текшерип көрүңүз';

  @override
  String get channels => 'Каналдар';

  @override
  String get createChannel => 'Канал түзүү';

  @override
  String get channelDesc => 'Description';

  @override
  String get channelNameHint => 'Мисалы: Китеп клубу';

  @override
  String get joinChannel => 'Каналга кошул';

  @override
  String get channelMembers => 'Мүчөлөр';

  @override
  String get noChannels => 'Азырынча каналдар жок. Бир түзүү!';

  @override
  String get createChannelTitle => 'Канал түзүү';

  @override
  String get noPinnedMessages => 'Кадалган билдирүүлөр жок.';

  @override
  String pinnedBy(String senderName) {
    return 'Кадалган $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Жай режим активдүү. Сураныч, күтө туруңуз ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Медиа жүктөлүп берилүүдө...';

  @override
  String get shareImage => 'Сүрөттү бөлүшүү';

  @override
  String get shareVideo => 'Видеону бөлүшүү';

  @override
  String get camera => 'Камера';

  @override
  String get moderationSettings => 'Модерация орнотуулары';

  @override
  String get slowMode => 'Жай режим';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s билдирүүлөрдүн ортосундагы күтүү убактысы';
  }

  @override
  String get selectDuration => 'Узактыгы тандаңыз';

  @override
  String userMutedFor(String duration) {
    return 'Колдонуучунун үнү $duration үчүн өчүрүлгөн';
  }

  @override
  String get myProfile => 'Менин профилим';

  @override
  String get promoteToAdmin => 'Админге жылдыруу';

  @override
  String get demoteAdmin => 'Админди алып салуу';

  @override
  String get muteUser => 'Үнсүз';

  @override
  String get kick => 'Kick';

  @override
  String get ban => 'тыюу салуу';

  @override
  String get unpinMessage => 'Кабарды бошотуу';

  @override
  String get pinMessage => 'Pin Message';

  @override
  String welcomeToRoom(String roomName) {
    return '# $roomName бөлмөсүнө кош келиңиз!';
  }

  @override
  String get startConversation => 'Сүйлөшүүнү баштоо.';

  @override
  String get typeToSearch => 'Издөө үчүн териңиз';

  @override
  String noResultsFor(String query) {
    return '\"$query\" боюнча жыйынтык жок';
  }

  @override
  String get changePassword => 'Сырсөздү өзгөртүү';

  @override
  String get oldPassword => 'Эски сырсөз';

  @override
  String get newPassword => 'Жаңы сырсөз';

  @override
  String get passwordRequired => 'Сырсөз талап кылынат';

  @override
  String get incorrectPassword => 'Туура эмес сырсөз';

  @override
  String get passwordUpdated => 'Сырсөз ийгиликтүү жаңыртылды';

  @override
  String enterRoomPassword(String roomName) {
    return '#$roomName үчүн сырсөздү киргизиңиз';
  }

  @override
  String get textChannels => 'ТЕКСТ КАНАЛДАР';

  @override
  String get createTextChannel => 'Текст каналын түзүү';

  @override
  String get textChannel => 'Текст каналы';

  @override
  String get lockedChannel => 'Кулпуланган канал (шифрленген)';

  @override
  String get editChannel => 'Каналды түзөтүү';

  @override
  String get channelDescription => 'Каналдын сүрөттөлүшү';

  @override
  String get members => 'МҮЧӨЛӨР';

  @override
  String get online => 'ОНЛАЙН';

  @override
  String get offline => 'Оффлайн';

  @override
  String get owner => 'Ээси';

  @override
  String get admin => 'Админ';

  @override
  String slowModeDesc(int seconds) {
    return 'Мүчөлөр ар бир $seconds секунд сайын билдирүү жөнөтө алышат.';
  }

  @override
  String get channelCreated => 'Канал ийгиликтүү түзүлдү';

  @override
  String get channelDeleted => 'Канал жок кылынды';

  @override
  String get deleteChannelConfirm =>
      'Бул каналды чын эле жок кылгыңыз келеби? Артка кайтаруу мүмкүн эмес.';

  @override
  String get leaveChannelConfirm => 'Бул каналдан чын эле чыккыңыз келеби?';

  @override
  String get messagePinned => 'Билдирүү кадалган';

  @override
  String get messageUnpinned => 'Билдирүү кадоодон чыгарылды';

  @override
  String get searchChannels => 'Каналдарды издөө';

  @override
  String get searchMembers => 'Мүчөлөрдү издөө';

  @override
  String get noMembers => 'Мүчөлөр табылган жок';

  @override
  String get gallery => 'Галерея';

  @override
  String get copyText => 'Текстти көчүрүү';

  @override
  String get readingListCreated => 'Окуу тизмеси түзүлдү';

  @override
  String get readingListDeleted => 'Окуу тизмеси өчүрүлдү';

  @override
  String get addToReadingList => 'Окуу тизмесине кошуу';

  @override
  String get createReadingList => 'Окуу тизмесин түзүү';

  @override
  String get publicList => 'Коомдук';

  @override
  String get privateList => 'Жеке тизме';

  @override
  String get emptyReadingList => 'Бул окуу тизмеси бош';

  @override
  String get join => 'Кошулуу';

  @override
  String get required => 'Талап кылынат';

  @override
  String get closeSearch => 'Издөөнү жабуу';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Мен Codexте жасаган \'$listName\' окуу тизмесин карап көрүңүз! $listName сонун окуяларды камтыйт.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Менин Codex окуу тизмем: $listName';
  }

  @override
  String get noReadingListsCreated =>
      'Сиз азырынча эч кандай тизме түзө элексиз.';

  @override
  String get noPublicReadingLists => 'Бул колдонуучу үчүн ачык тизмелер жок.';

  @override
  String get untitledCollection => 'Аталбаган жыйнак';

  @override
  String get shareList => 'Бөлүшүү тизмеси';

  @override
  String get addMembers => 'Мүчөлөрдү кошуу';

  @override
  String get broadcastChannel => 'Берүү каналы';

  @override
  String get broadcastRoom => 'Берүү бөлмөсү';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Бул бөлмөгө администраторлор гана пост жаза алат.';

  @override
  String get roomCapacity => 'Бөлмө сыйымдуулугу';

  @override
  String get unlimited => 'Чексиз';

  @override
  String usersCount(int count) {
    return '$count Колдонуучулар';
  }

  @override
  String get roomFull => 'Бөлмө толук';

  @override
  String get joinRoom => 'Бөлмөгө кошулуу';

  @override
  String chapterAge(String age) {
    return '$age бөлүм';
  }

  @override
  String get synopsis => 'Конспект';

  @override
  String get nextBook => 'Кийинки китеп';

  @override
  String get currentlyReading => 'Учурда Окууда';

  @override
  String get editorsChoiceAction => 'Редактордун тандоосу';

  @override
  String matchScore(int score) {
    return '%$score дал келүү';
  }

  @override
  String get nearby => 'Жакын жерде';

  @override
  String get editMatchProfile => 'Дал келүү профилин түзөтүү';

  @override
  String get photosMax5 => 'Сүрөттөр (макс. 6)';

  @override
  String get booksReadCount => 'Окулган китептер';

  @override
  String get favoriteBook => 'Сүйүктүү китеп';

  @override
  String get top10Books => 'Сүйүктүү китептер';

  @override
  String get bookLabel => 'Китеп';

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
  String get publishedANewStory => 'жаңы аңгемесин жарыялады';

  @override
  String get publishedANewChapter => 'жаңы бөлүмүн жарыялады';

  @override
  String get codexChatTitle => 'Codex менен баарлашуу';

  @override
  String get codexChatSubtitle => 'Каармандар менен баарлашуу';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Codex даярдалууда...';

  @override
  String get codexActivate => 'Codexти иштетүү';

  @override
  String get codexLoadingInfo =>
      'Codex кыймылдаткычы жүктөлүүдө (~2,5 ГБ). Бул толугу менен оффлайн режиминде колдонуу үчүн бир жолку процесс.';

  @override
  String get codexFirstTimeInfo =>
      'Бул каарман менен баарлашуу үчүн мен телефонуңузга Codex кыймылдаткычын жүктөп алышым керек (~2,5 ГБ). Жүктөлүп алынгандан кийин, ал 100% оффлайн режиминде иштейт.';

  @override
  String get stopDownload => 'Жүктөөнү токтотуу';

  @override
  String get codexOfflineSupport =>
      'Жүктөп алгандан кийин интернет талап кылынбайт';

  @override
  String get poweredByCodex => 'Codex менен иштейт';

  @override
  String get aboutCodex => 'Codex жөнүндө';

  @override
  String get codexDescription =>
      'Codex - бул Codex Story үчүн атайын иштелип чыккан AI кыймылдаткычы. Бардык иштетүү түзмөгүңүздө түз болот.';

  @override
  String get codexLabelEngine => '🚀 Мотор';

  @override
  String get codexLabelPrivacy => '🔒 Купуялык';

  @override
  String get codexLabelInternet => '🌐 Интернет';

  @override
  String get codexLabelChat => '💬 Чат';

  @override
  String get codexStatusUnlimitedChat => 'Чексиз билдирүү';

  @override
  String get codexStatusPrivacyInfo => 'Дайындар түзмөктөн эч качан кетпейт';

  @override
  String get codexStatusNoInternet => 'Талап кылынбайт (Толугу менен оффлайн)';

  @override
  String get codexStatusCheckingDevice => 'Түзмөк текшерилүүдө...';

  @override
  String get codexStatusCheckingModel => 'Модель файлы текшерилүүдө...';

  @override
  String get codexStatusLoadingContext =>
      'Бөлүмдөр жана каармандардын контексти жүктөлүүдө...';

  @override
  String get codexStatusStartingSession => 'Символ сеансы башталууда...';

  @override
  String get codexToChatWith => 'менен баарлашуу';

  @override
  String codexChatHint(String characterName) {
    return '$characterName менен сүйлөшүү...';
  }

  @override
  String get codexModelNotReady =>
      'Модел файл табылган жок. Сураныч, биринчи жүктөп алыңыз.';

  @override
  String get storyWorldTitle => 'Окуя дүйнөсү';

  @override
  String get charactersTab => 'Каармандар';

  @override
  String get glossaryTab => 'Глоссарий';

  @override
  String get timelineTab => 'Убакыт тилкеси';

  @override
  String get factionsTab => 'Фракциялар';

  @override
  String get worldMapTab => 'Дүйнөлүк карта';

  @override
  String get relationMapTab => 'Relation Map';

  @override
  String get factionName => 'Фракция аты';

  @override
  String get factionMotto => 'Девиз';

  @override
  String get factionMottoHint => 'Мисалы: Биримдик - бул күч...';

  @override
  String get factionDescription => 'Description';

  @override
  String get factionColor => 'Түс';

  @override
  String get factionMembers => 'Мүчөлөр';

  @override
  String get addFaction => 'Фракция кошуу';

  @override
  String get editFaction => 'Фракцияны түзөтүү';

  @override
  String get noFactionsYet => 'Азырынча фракциялар кошулган жок.';

  @override
  String get selectMembers => 'Мүчөлөрдү тандаңыз';

  @override
  String memberCount(int count) {
    return '$count мучелеру';
  }

  @override
  String get addRelation => 'Relation кошуу';

  @override
  String get editRelation => 'Түзөтүү байланышы';

  @override
  String get relationType => 'Түр';

  @override
  String get relationRomantic => '❤️ Романтикалык';

  @override
  String get relationEnemy => '⚔️ Душман';

  @override
  String get relationFamily => '👨‍👩‍👧 Үй-бүлө';

  @override
  String get relationAlly => '🤝 Алли';

  @override
  String get relationRival => '🔥 Атаандашы';

  @override
  String get relationMentor => '🎓 Насаатчы';

  @override
  String get relationBetrayal => '💔 Чыккынчылык';

  @override
  String get relationServant => '🛡️ Кызматчы';

  @override
  String get relationPolitical => '🏛️ Саясий';

  @override
  String get relationMysterious => '❓ Сырдуу';

  @override
  String get relationDescription => 'Description';

  @override
  String get relationStrength => 'Relation Strength';

  @override
  String get relationDirection => 'Багыт';

  @override
  String get oneWay => 'One Way';

  @override
  String get twoWay => 'Эки жол';

  @override
  String get showAll => 'Баары';

  @override
  String get connections => 'байланыштар';

  @override
  String get noRelationsYet =>
      'Азырынча эч кандай мүнөздөгү мамилелер кошулган.';

  @override
  String get selectCharacter => 'Белги танда';

  @override
  String get fromCharacter => 'From';

  @override
  String get toCharacter => 'үчүн';

  @override
  String get characterStatus => 'Статус';

  @override
  String get statusAlive => 'Alive';

  @override
  String get statusDead => 'Өлдү';

  @override
  String get statusMissing => 'Жок';

  @override
  String get statusUnknown => 'Белгисиз';

  @override
  String get firstAppearance => 'Биринчи көрүнүш';

  @override
  String get firstAppearanceHint => 'Мисалы: 3-бөлүм';

  @override
  String get personalityTraits => 'Жеке сапаттар';

  @override
  String get addTrait => 'Өзгөчөлүк кошуу';

  @override
  String get traitName => 'Аты-жөнү';

  @override
  String get traitNameHint => 'Мисалы: Кайрат';

  @override
  String get traitValue => 'Маани (1-10)';

  @override
  String get characterGallery => 'Каармандар галереясы';

  @override
  String get addImage => 'Сүрөт кошуу';

  @override
  String get characterProfile => 'Каарман профили';

  @override
  String get worldMap => 'Дүйнөлүк карта';

  @override
  String get uploadMap => 'Картаны жүктөө';

  @override
  String get addPin => 'Pin кошуу';

  @override
  String get editPin => 'Пинди түзөтүү';

  @override
  String get pinTitle => 'Жайгашкан жердин аты';

  @override
  String get pinDescription => 'Жайгашкан жердин сүрөттөлүшү';

  @override
  String get noPinsYet => 'Азырынча пиндер кошула элек.';

  @override
  String get noMapYet => 'Азырынча дүйнөлүк карта жүктөлө элек.';

  @override
  String get tapToAddPin => 'PIN кошуу үчүн картаны басыңыз';

  @override
  String get authorControls => 'Author Controls';

  @override
  String get visibilitySettings => 'Көрүнүү жөндөөлөрү';

  @override
  String get hideItem => 'Жашыруу';

  @override
  String get showItem => 'Show';

  @override
  String get spoilerProtection => 'Спойлер коргоо';

  @override
  String get visibleAfterChapter => 'Бөлүмдөн кийин көрүнөт';

  @override
  String get worldStats => 'Дүйнөлүк статистика';

  @override
  String get hiddenItems => 'Жашырылган нерселер';

  @override
  String get visibleItems => 'Visible Items';

  @override
  String get exploreWorld => 'Explore World';

  @override
  String get worldBuilding => 'World Building';

  @override
  String get noContentYet => 'Азырынча эч кандай мазмун кошулган.';

  @override
  String get writeToCreateStory => 'Окуя түзүү үчүн жаз';

  @override
  String get recordToCreateStory => 'Окуя түзүү үчүн жазыңыз';

  @override
  String get voiceNoteManagementDesc =>
      'Окуяңызга үн жазуусу тиркелген. Эмне кылгыңыз келет?';

  @override
  String get draftAutoLoaded => 'Долбоор автоматтык түрдө жүктөлдү';

  @override
  String get draftFound => 'Долбоор табылды';

  @override
  String get draftRestoreQuestion =>
      'Сизде сактала элек сом бар. Аны жүктөгүңүз келеби?';

  @override
  String get noDelete => 'Жок, жок кылуу';

  @override
  String get yesLoad => 'Ооба, жүк';

  @override
  String get selectHint => 'Тандоо...';

  @override
  String get currentMembers => 'Учурдагы мүчөлөр';

  @override
  String get charactersCount => 'Символдорду сана';

  @override
  String get wordCountLabel => 'Сөздөрдү сана';

  @override
  String get overview => 'Обзор';

  @override
  String get analytics => 'Аналитика';

  @override
  String get quickLook => 'Тез карап';

  @override
  String get likesNoun => 'Жактырат';

  @override
  String get commentsNoun => 'Комментарийлер';

  @override
  String get libraryNoun => 'Китепкана';

  @override
  String get authorNoteTab => 'Автордун эскертүүсү';

  @override
  String get storyTip => 'Окуя боюнча кеңеш';

  @override
  String get dashboardAuthorNoteDesc =>
      'Сиздин мукаба сүрөтү жогорку сапатта экенин текшериңиз. Окурмандар жагымдуу мукабаларды 40% көбүрөөк басышат.';

  @override
  String get formatInteractive => 'Интерактивдүү окуя';

  @override
  String get formatStandard => 'Стандарт';

  @override
  String get interactiveStoryDesc =>
      'Окурмандардын тандоосунун негизинде бутакталган жолдор жана ар кандай аягы бар интерактивдүү фантастика түзүңүз.';

  @override
  String get standardStoryDesc =>
      'Салттуу сызыктуу окуу тажрыйбасы бөлүмдөн бөлүмгө жазылган.';

  @override
  String get nodes => 'Түйүндөр';

  @override
  String get roadmap => 'Жол картасы';

  @override
  String get howToWriteInteractive =>
      'Интерактивдүү окуяны кантип жазуу керек?';

  @override
  String get howToWriteStep1Title => 'Баштоо түйүн түзүү';

  @override
  String get howToWriteStep1Desc =>
      'Сиз кошкон биринчи түйүн окуянын кирүү чекити болуп калат.';

  @override
  String get howToWriteStep2Title => 'Окуянын текстин жаз';

  @override
  String get howToWriteStep2Desc =>
      'Түйүндүн ичинде окурман көрө турган абзацтарды жазыңыз.';

  @override
  String get howToWriteStep3Title => 'Чечим параметрлерин кошуу';

  @override
  String get howToWriteStep3Desc =>
      'Окурман үчүн \"Солго баруу\", \"Оңго өтүү\" сыяктуу баскычтарды кошуңуз.';

  @override
  String get howToWriteStep4Title => 'Түйүндөрдү бириктирүү';

  @override
  String get howToWriteStep4Desc =>
      'Ар бир чечим кайсы түйүнгө алып келерин тандаңыз.';

  @override
  String get howToWriteStep5Title => 'Аяктоо чекиттерин коюу';

  @override
  String get howToWriteStep5Desc =>
      'Окуя аяктаган түйүндөрдү \"Аягы чекит\" деп белгилеңиз.';

  @override
  String get gotItClose => 'Түшүндүм, жакын';

  @override
  String get totalNodes => 'Жалпы түйүндөр';

  @override
  String get endPoints => 'Аяктоо пункттары';

  @override
  String get noChoiceNodes => 'Тандоо жок';

  @override
  String get unlinkedOptions => 'Ажыратылды';

  @override
  String get fullyLinked => 'Толугу менен байланышкан';

  @override
  String get missingLink => 'Шилтеме жок';

  @override
  String get noOptions => 'Жолдор жок';

  @override
  String get endNode => 'End Node';

  @override
  String get unlinked => 'Ажыратылды';

  @override
  String get notSet => 'Коюлган эмес';

  @override
  String nodeOptions(int count) {
    return 'Параметрлер: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Бул түйүндү жана ага байланышкан параметрлерди чын эле жок кылгыңыз келеби?';

  @override
  String get treeStartNode => 'Start Node';

  @override
  String get treeNormalNode => 'Кадимки түйүн';

  @override
  String get treeEndNode => 'End Node';

  @override
  String get treeWarning => 'Жок/Ката';

  @override
  String routeTo(String target) {
    return 'Максат: $target';
  }

  @override
  String get nodeEditor => 'Түйүн редактору';

  @override
  String get addNode => 'Жаңы түйүн кошуу';

  @override
  String get editNode => 'Түйүндү түзөтүү';

  @override
  String get nodeTitle => 'Түйүндүн аталышы';

  @override
  String get nodeContent => 'Окуянын мазмуну';

  @override
  String get nodeTitleHint => 'Мисалы: Кара токой';

  @override
  String get nodeContentHint =>
      'Окуянын бул бөлүгүндө эмне болот? Сахнаны сүрөттөп бер...';

  @override
  String get nodeIsEnd => 'Бул АЯКТЫ чекитпи?';

  @override
  String get nodeIsEndDesc =>
      'Эгер тандалган болсо, эч кандай варианттар берилбейт жана окуя ушул жерде аяктайт.';

  @override
  String get options => 'Параметрлер';

  @override
  String get addOption => 'Опция кошуу';

  @override
  String get optionTextHint => 'Мисалы: Токойго тереңирээк барыңыз';

  @override
  String get targetNodeNotSet => 'Максаттуу түйүн коюлган эмес';

  @override
  String targetNodeSet(String target) {
    return 'Максат: $target';
  }

  @override
  String get selectTargetNode => 'Максаттуу түйүн тандаңыз';

  @override
  String get nodeStartStart => 'Кайра баштоо';

  @override
  String nodeTransitions(int count) {
    return 'Кадам $count';
  }

  @override
  String get decisionRequired => 'Чечим талап кылынат:';

  @override
  String get noOptionForReader =>
      'Бул жерде окурман үчүн эч кандай опциялар кошулган жок.';

  @override
  String get optionNotLinked =>
      'Бул параметр азырынча бир дагы түйүн менен байланыштырыла элек!';

  @override
  String get storyEnd => 'АКЫРКЫ';

  @override
  String storyEndSteps(int count) {
    return 'Сиз бул аягына $count кадам менен жеттиңиз!';
  }

  @override
  String get storyEndChoices => 'Сиздин тандооңуз сени ушул акырга алып келди.';

  @override
  String get playAgainDiff => 'Ар кандай тандоолор менен кайра ойноңуз';

  @override
  String get badgeInteractive => 'ИНТЕРАКТИВ';

  @override
  String get badgeDuet => 'ДУЭТ';

  @override
  String get badgeAudioBook => 'АУДИОКИТЕП';

  @override
  String get likeLoginRequired => 'Жактырыш үчүн кирүү керек.';

  @override
  String get giftLoginRequired => 'Белек жөнөтүү үчүн кирүү керек.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Монеталар авторго жөнөтүлдү! Рахмат 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Белек жөнөтүлбөй калды: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Ката кетти: $error';
  }

  @override
  String get targetNodeNotFound => 'Максаттуу түйүн табылган жок.';

  @override
  String get noDataFound => 'Эч кандай маалымат табылган жок.';

  @override
  String get goBack => 'Артка кайтуу';

  @override
  String welcomeUser(String name) {
    return 'Кош келиңиз, $name';
  }

  @override
  String get writeJourneyReady =>
      'Бүгүн автордук сапарыңызда эмне кыла аласыз?';

  @override
  String get coAuthors => 'Co-Authors';

  @override
  String get addCoAuthor => 'кошуу';

  @override
  String get noCoAuthorsYet => 'Азырынча авторлоштор жок.';

  @override
  String get searchUserHint => 'Колдонуучунун аты менен издөө...';

  @override
  String get coAuthorInviteTitle => 'Авторлоштук чакыруу';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName сизди \'$senderName\' аңгемесинин автору катары кошту!';
  }

  @override
  String get unnamedStory => 'Аты жок окуя';

  @override
  String get anonymousWriter => 'Жазуучу';

  @override
  String currentlyEditing(String name) {
    return 'Учурда түзөтүүдө: $name';
  }

  @override
  String get unnamedCoAuthor => 'Co-Author';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Codex Originals үчүн кеминде 3 бөлүмдү бекер калтырууну сунуштайбыз. Эгер окурмандар биринчи бөлүмдөрдү жактырышса, алар окуянын калган бөлүгүн сатып алууну каалашат.';

  @override
  String get swipeUpForNextCody => 'Кийинки Коди үчүн экранды өйдө сүрүңүз';

  @override
  String get featuresSection => 'ФУНКЦИЯЛАРЫ';

  @override
  String get codexWrapped => 'Codex Wrapped';

  @override
  String get codexWrappedDesc => 'Сиздин жылдык окуу корутундусу';

  @override
  String get readingChallenges => 'Reading Challenges';

  @override
  String get readingChallengesDesc => 'Окуу максаттарыңызды кой';

  @override
  String get writingStreak => 'Writing Streak';

  @override
  String get writingStreakDesc => 'Күнүмдүк жазуу адатыңызды байкаңыз';

  @override
  String get bookClubs => 'Китеп клубдары';

  @override
  String get bookClubsDesc => 'Бирге окуп, талкуулагыла';

  @override
  String get writingMarathon => 'Жазуу марафону';

  @override
  String get writingMarathonDesc => 'NaNoWriMo стилиндеги окуялар';

  @override
  String get wrappedLoading => 'Жылды жыйынтыктап...';

  @override
  String get wrappedNoData => 'Азырынча маалымат жетишсиз';

  @override
  String get wrappedNoDataDesc =>
      'Codex Wrapped кулпусун ачуу үчүн окуп жана жазыңыз!';

  @override
  String get wrappedSwipe => 'Серпиңиз';

  @override
  String wrappedYourYear(int year) {
    return '$year Сиздин жылыңыз болду!';
  }

  @override
  String get wrappedStoriesRead => 'окулган окуялар';

  @override
  String get wrappedTopGenre => 'Жогорку жанр';

  @override
  String get wrappedTopGenreDesc => 'Жүрөгүңүздү уурдаган жанр';

  @override
  String get wrappedReadingTime => 'Жалпы окуу убактысы';

  @override
  String get wrappedReadingTimeDesc => 'окуяларга сүңгүп кеткен сааттар';

  @override
  String get wrappedWordsRead => 'Сөз марафону';

  @override
  String get wrappedWordsReadDesc => 'сөздөр окулат';

  @override
  String get wrappedWriterSoul => 'Жазуучунун жаны';

  @override
  String get wrappedWriterSoulDesc => 'сөздөр жазылган';

  @override
  String wrappedPercentile(int percentile) {
    return 'Сиз жогорку $percentile%дасыз!';
  }

  @override
  String get wrappedPercentileDesc => 'Кодекстин окурмандарынын арасында';

  @override
  String get wrappedLongestStreak => 'Эң узун сызык';

  @override
  String get wrappedLongestStreakDesc => 'ырааттуу жазуу күндөрү - укмуш!';

  @override
  String get quizTitle => 'Сиз кайсы каармансыз?';

  @override
  String get quizDesc => 'Жеке мүнөздөгү сынактан өтүңүз!';

  @override
  String get quizYouAre => 'Сиз...';

  @override
  String quizShareText(String name) {
    return 'Мен $name алдым! Сиз кайсы каармансыз? #Кодекс';
  }

  @override
  String get quizChatBtn => 'Чат';

  @override
  String get quoteStudioTitle => 'Цитата картасы';

  @override
  String get quoteStudioShareBtn => 'Бөлүшүү';

  @override
  String get quoteCardTitle => 'Цитата картасы';

  @override
  String get quoteShare => 'Бөлүшүү';

  @override
  String get challengesTitle => 'Reading Challenges';

  @override
  String get challengesEmpty => 'Азырынча максаттар жок';

  @override
  String get challengesEmptyDesc =>
      'Мотивацияңызды жогорулатуу үчүн окуу максаттарын коюңуз!';

  @override
  String get challengesAddGoal => 'Максат кошуу';

  @override
  String get challengesPickGoal => 'Максат тандаңыз';

  @override
  String get challengesSetTarget => 'Максатыңызды кой';

  @override
  String challengesGoalSet(int target) {
    return 'Максат коюу: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Окуу максаты';
  }

  @override
  String get challengeGenreExplorer => 'Жанр изилдөөчүсү';

  @override
  String get challengeNewAuthors => 'Жаңы автордун ачылышы';

  @override
  String get challengeReadingMarathon => 'Окуу марафону';

  @override
  String get challengeChapterHunter => 'Бөлүм Hunter';

  @override
  String get streakTitle => 'Writing Streak';

  @override
  String get streakDaysInRow => 'күн катары менен';

  @override
  String streakLongest(int days) {
    return 'Эң узак: $days күн';
  }

  @override
  String get streakCalendar => 'Жазуу календары';

  @override
  String get streakDailyGoal => 'Күнүмдүк Максат';

  @override
  String get streakRecordStreak => 'Record Streak';

  @override
  String get streakFreezing => 'Стрейк суук болуп баратат!';

  @override
  String get streakFreezingDesc =>
      'Сиз бүгүн жазган жоксуз. 10 тыйынга сызыгыңызды сактап калыңыз!';

  @override
  String get streakRescue => 'Куткаруу';

  @override
  String get streakRescued => 'Стрейк куткарылды! 🔥';

  @override
  String get streakNotEnoughCoins => 'Монеталар жетишсиз';

  @override
  String get streakLessLabel => 'Азыраак';

  @override
  String get streakMoreLabel => 'Дагы';

  @override
  String get streakWords => 'Сөздөр';

  @override
  String get bookClubTitle => 'Китеп клубдары';

  @override
  String get bookClubDiscover => 'Discover';

  @override
  String get bookClubMine => 'Менин клубдарым';

  @override
  String get bookClubCreate => 'Клуб түзүү';

  @override
  String get bookClubJoin => 'Кошулуу';

  @override
  String get bookClubJoined => 'Клубка кошулду! 🎉';

  @override
  String get bookClubCreated => 'Клуб түзүлдү! 🎉';

  @override
  String get bookClubNoClubs => 'Азырынча клубдар жок. Биринчисин түзүңүз!';

  @override
  String get bookClubNoJoined => 'Сиз азырынча бир дагы клубга кошула элексиз';

  @override
  String get bookClubName => 'Club Name';

  @override
  String get bookClubDescription => 'Description';

  @override
  String get bookClubStoryId => 'Окуя ID (милдеттүү эмес)';

  @override
  String bookClubMembers(int count) {
    return '$count мүчөлөрү';
  }

  @override
  String get liveReadingTitle => 'Жандуу окуу';

  @override
  String get liveLabel => 'LIVE';

  @override
  String get liveListeners => 'угуучулар';

  @override
  String get liveYouAreReading => 'Сиз окуп жатасыз';

  @override
  String get liveYouAreListening => 'угуу';

  @override
  String get liveReading => 'Сиз окуп жатасыз';

  @override
  String get liveListening => 'угуу';

  @override
  String get liveWriteMsg => 'Билдирүү жаз...';

  @override
  String get liveChatHint => 'Билдирүү териңиз...';

  @override
  String get liveSessionEnded => 'Сессия аяктады';

  @override
  String get betaReaderTitle => 'Beta Readers тандаңыз';

  @override
  String get betaReaderInfo =>
      'Тандалган окурмандар бөлүм жарыяланганга чейин окуп, комментарий бере алышат. Сиз 5 кишиге чейин тандай аласыз.';

  @override
  String betaReaderSend(int count) {
    return 'Жөнөтүү ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return '$count бета окурмандарына жөнөтүлдү! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Жолдоочулар табылган жок';

  @override
  String get betaInviteTitle => '📝 Бета окууга чакыруу';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Сиз \"$storyTitle\" — $storyTitle жарыяланганга чейин окууга чакырылдыңыз!';
  }

  @override
  String get marathonTitle => 'Жазуу марафону';

  @override
  String get marathonStyle => 'NaNoWriMo Style';

  @override
  String get marathonActiveEvents => 'Активдүү окуялар';

  @override
  String get marathonLeaderboard => '🏆 Лидер тактасы';

  @override
  String get marathonNoEvents => 'Учурда активдүү иш-чаралар жок';

  @override
  String get marathonComingSoon => 'Ноябрда чоң марафон башталат!';

  @override
  String get marathonJoin => 'Кошулуу';

  @override
  String marathonTargetWords(int target) {
    return 'Максат: $target сөздөр';
  }

  @override
  String get marathonJoined => 'Сиз марафонго кошулдуңуз! ✍️';

  @override
  String get marathonWords => 'сөздөр';

  @override
  String marathonTarget(int count) {
    return 'Максат: $count сөздөр';
  }

  @override
  String marathonWordCount(int count) {
    return '$count сөздөр';
  }

  @override
  String get giftChapterTitle => '🎁 Эпизод белек!';

  @override
  String get giftChapterPrice => '5 тыйын үчүн';

  @override
  String get giftSearchUser => 'Колдонуучуну издөө...';

  @override
  String get giftSendBtn => 'Жөнөтүү 🎁';

  @override
  String get giftNotEnoughCoins => 'Монеталар жетишсиз';

  @override
  String get giftAlreadyOwned => 'Бул колдонуучу мурунтан эле бул бөлүмгө ээ';

  @override
  String get giftNotifTitle => '🎁 Бөлүм белек!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender сизге \"$sender\" бөлүмүн белек кылды!';
  }

  @override
  String get audioComments => 'Аудио комментарийлер';

  @override
  String get audioCommentsRecord => 'Жаздыруу';

  @override
  String get audioCommentsStop => 'Токто';

  @override
  String get audioCommentsEmpty =>
      'Азырынча аудио комментарийлер жок. Биринчи бол! 🎙️';

  @override
  String get audioCommentAdded => 'Аудио комментарий кошулду!';

  @override
  String get spoilerLabel => '⚠️ Спойлер — Ачыктоо үчүн таптаңыз';

  @override
  String purchaseBuyAll(int price) {
    return 'Баарын сатып алуу ($price тыйын)';
  }

  @override
  String get purchaseBuyAllDesc =>
      'Бир убакта бардык бөлүмдөрдүн кулпусун ачыңыз';

  @override
  String get purchaseBuyAllTitle => 'Бардык бөлүмдөрдү сатып алыңыз';

  @override
  String purchaseBuyAllConfirm(int price) {
    return '$price монеталар үчүн бардык бөлүмдөрдүн кулпусун ачасызбы? (20% арзандатуу!)';
  }

  @override
  String get purchaseBuyBtn => 'САТЫП АЛ';

  @override
  String get purchaseSuccess => 'Бардык бөлүмдөрдүн кулпусу ачылды! 🎉';

  @override
  String get pdfExportTitle => 'PDF катары жүктөп алыңыз';

  @override
  String get pdfExportDesc => 'Окуяны оффлайн режиминде окуңуз';

  @override
  String get pdfGenerating => 'PDF түзүлүүдө...';

  @override
  String get pdfGenerateError => 'PDF түзүлбөй койду';

  @override
  String get voiceMappingTitle => 'Үн картасы';

  @override
  String get voiceMappingSave => 'Сактоо';

  @override
  String get voiceMappingInfo =>
      'Ар бир каарман үчүн башка үндү тандаңыз. TTS окуу учурунда диалогдор карталанган үн менен окулат.';

  @override
  String get voiceMappingSaved => 'Үн карталары сакталды! 🎙️';

  @override
  String get voiceMappingNarrator => 'Баяндоочу';

  @override
  String get fanficLabel => 'Fan Fiction';

  @override
  String get fanficOriginalStory => 'Original Story';

  @override
  String get fanficBadge => 'ФАН ФИКЦИЯ';

  @override
  String get fanficCreateLabel => 'Бул фанфикпи?';

  @override
  String get fanficSelectOriginal => 'Түпнуска окуяны тандаңыз';

  @override
  String get storyViews => 'Көрүүлөр';

  @override
  String get storyLikes => 'Жактырат';

  @override
  String get storyStatus => 'Статус';

  @override
  String get storyCompleted => 'Аякталды';

  @override
  String get storyOngoing => 'Уланууда';

  @override
  String get storyCopyright => 'Автордук укук';

  @override
  String get storyAllRightsReserved => 'Бардык укуктар корголгон';

  @override
  String get storyTargetAudience => 'Максаттуу аудитория';

  @override
  String get storyGeneral => 'Генерал';

  @override
  String storyChapter(int num) {
    return '$num бөлүм';
  }

  @override
  String get settingsLibrary => 'Китепкана';

  @override
  String get editorPicksManagement => 'Редактордун тандоосун башкаруу';

  @override
  String get editorPicksAddList => 'Тизме кошуу';

  @override
  String get editorPicksCreateNew => 'Жаңы түзүү';

  @override
  String get editorPicksShowOnHome => 'Башкы бетте көрсөтүү';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Бул функция өчүк болгондо, тандоолор башкы бетте көрүнбөйт.';

  @override
  String get editorPicksNoneYet => 'Азырынча редактордун тандоосу жок';

  @override
  String get editorPicksGetStarted =>
      '\"Тизме кошуу\" же \"Жаңы түзүү\" менен баштаңыз';

  @override
  String get editorPicksUntitled => 'Аталышы жок';

  @override
  String get editorPicksUnknown => 'Белгисиз';

  @override
  String editorPicksStoryCount(int count) {
    return '$count окуялар';
  }

  @override
  String get editorPicksDeactivate => 'Өчүрүү';

  @override
  String get editorPicksActivate => 'Иштетүү';

  @override
  String get editorPicksChangePriority => 'Приоритетти өзгөртүү';

  @override
  String get editorPicksEdit => 'Түзөтүү';

  @override
  String get editorPicksDeleteLabel => 'Жок кылуу';

  @override
  String get editorPicksPriorityHint => 'Артыкчылык (жогорку = жогору)';

  @override
  String get editorPicksCancel => 'ЖОК КЫЛУУ';

  @override
  String get editorPicksSave => 'САКТОО';

  @override
  String get editorPicksDeleteTitle => 'Тандоону жок кылуу';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" жок кылынат. Ишенесиңби?';
  }

  @override
  String get editorPicksDeleteButton => 'ЖОК';

  @override
  String get editorPicksImportPublicLists => 'Коомдук тизмелерди импорттоо';

  @override
  String get editorPicksNoPublicLists => 'Коомдук окуу тизмелери табылган жок';

  @override
  String get editorPicksUnnamed => 'Аты жок';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator аңгемелер';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" редактордун тандоосуна кошулду!';
  }

  @override
  String get editorPicksDefaultCurator => 'Codex Editors';

  @override
  String get editorPicksNewPickTitle => 'Жаңы редактордун тандоосу';

  @override
  String get editorPicksTitleLabel => 'Title';

  @override
  String get editorPicksTitleHint => 'Жамгырлуу күндөр үчүн...';

  @override
  String get editorPicksCuratorLabel => 'Редактордун аты';

  @override
  String get editorPicksCoverUrlLabel => 'Cover URL (милдеттүү эмес)';

  @override
  String get editorPicksTagsLabel => 'Тегдер (үтүр менен бөлүнгөн)';

  @override
  String get editorPicksTagsHint => 'романтикалык, укмуштуу';

  @override
  String get editorPicksCreateButton => 'ТҮЗҮҮ';

  @override
  String get editorPicksCreatedSuccess => 'Жаңы тандоо түзүлдү!';

  @override
  String get editorPicksEditTitle => 'Тандоону түзөтүү';

  @override
  String get editorPicksCoverUrlShort => 'Cover URL';

  @override
  String get editorPicksTagsShortLabel => 'Тегдер (үтүр)';

  @override
  String get editorPicksUpdateButton => 'ЖАҢЫРТУУ';

  @override
  String get editorPicksSectionTitle => 'Редактордун тандоолору';

  @override
  String get storyDnaTitle => 'Сиздин окуянын ДНКсы';

  @override
  String get storyDnaSubtitle => 'Сиздин окуу адаттарыңыз';

  @override
  String get writerStories => 'Окуялар';

  @override
  String get writerReads => 'окуйт';

  @override
  String get writerFollowers => 'Жолдоочулар';

  @override
  String get searchInStories => 'Окуялардан издөө...';

  @override
  String get collaboratorsTab => 'Кызматташтар';

  @override
  String get quickActions => 'Ыкчам аракеттер';

  @override
  String get previewAction => 'Алдын ала көрүү';

  @override
  String get finishAction => 'Бүтүрүү';

  @override
  String get continueAction => 'Улантуу';

  @override
  String get mapTab => 'Карта';

  @override
  String get relationsTab => 'мамилелер';

  @override
  String get detailedAnalysis => 'Толук талдоо';

  @override
  String get analyticsSubtitle =>
      'Окуяңыздын аткарылышын жана аудиторияңызды табыңыз.';

  @override
  String get editMetadata => 'Метадайындарды түзөтүү';

  @override
  String get markAsCompleted => 'Аякталды деп белгилөө';

  @override
  String get markAsOngoing => 'Улантуу деп белгилөө';

  @override
  String get dangerZone => 'Кооптуу аймак';

  @override
  String get deleteStoryPermanently => 'Окуяны биротоло жок кылуу';

  @override
  String get globalRanking => 'ГЛОБАЛДЫК РЕЙТИНГ';

  @override
  String get newAudioChapterTitle => 'Жаңы аудио бөлүмү';

  @override
  String get untitledStory => 'Аталышсыз';

  @override
  String get anAuthor => 'An Author';

  @override
  String get tapToContinue => 'Улантуу үчүн таптаңыз';

  @override
  String get deleteDraft => 'Долбоорду жок кылуу';

  @override
  String get deleteDraftConfirm =>
      'Чын эле бул долбоорду биротоло жок кылгыңыз келеби?';

  @override
  String get deleteAction => 'Жок кылуу';

  @override
  String get analysisTab => 'Анализ';

  @override
  String get notEnoughChaptersForAnalysis => 'Талдоо үчүн бөлүмдөр жетишсиз.';

  @override
  String get engagementScore => 'Иштетүү упай';

  @override
  String get readingConsistency => 'Окуу ырааттуулугу';

  @override
  String get chapterTransitionRate => 'Бөлүмдүн өтүү ылдамдыгы (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Жазылууну башкаруу';

  @override
  String get mySubscribers => 'Менин жазылуучуларым';

  @override
  String get mySubscribersDesc => 'Жазылуучуларыңызды көрүңүз';

  @override
  String get appearance => 'Көрүнүш';

  @override
  String get mySubscriptionsTitle => 'Менин жазылууларым';

  @override
  String get webVersionBeta => 'ВЕБ ВЕРСИЯ (BETA)';

  @override
  String get webServer => 'Веб сервер';

  @override
  String webServerRunning(String url) {
    return 'Иштеп жатат: $url';
  }

  @override
  String get webServerDesc =>
      'Окуяларыңызды иш тактаңыздагы браузерден жазыңыз';

  @override
  String get addressCopied => 'Дарек алмашуу буферине көчүрүлдү!';

  @override
  String get webVersionTitle => 'Codex Web Version';

  @override
  String get betaLabel => 'БЕТА';

  @override
  String get webVersionDesc =>
      'Codex веб версиясы учурда бета жана активдүү иштеп чыгууда. Бул өзгөчөлүк колдонмону колдонгон авторлор үчүн гана жеткиликтүү.';

  @override
  String get whyWebVersion => 'Эмне үчүн Web Version?';

  @override
  String get webFeature1 =>
      'Чоң экранда ыңгайлуу жазыңыз — окуяларыңызды кыйла натыйжалуу жазуу үчүн иш тактаңыздын кең экранын жана толук баскычтопту колдонуңуз.';

  @override
  String get webFeature2 =>
      'Ыкчам синхрондоштуруу — телефонуңузга же интернетке жазганыңыздын баары ошол замат башка платформада пайда болот.';

  @override
  String get webFeature3 =>
      'Кесиптик жазуу тажрыйбасы — кененирээк редактор, өркүндөтүлгөн куралдар панели жана иш тактасына ылайыкташтырылган интерфейс менен автордук тажрыйбаңызды кийинки деңгээлге көтөрүңүз.';

  @override
  String get connectionInfo => 'Туташуу маалыматы';

  @override
  String get connectionDesc =>
      'Жогорудагы даректи компьютериңиздин браузеринен ачыңыз. Телефонуңуз менен компьютериңиз бир Wi-Fi тармагында болушу керек.';

  @override
  String get betaWarning =>
      'Кээ бир функциялар бета учурунда чектелиши мүмкүн же күтүлбөгөн каталар пайда болушу мүмкүн. Ал 13 башка тилди колдойт, бирок котормолору жок болушу мүмкүн. Сиздин пикириңиз биз үчүн абдан баалуу.';

  @override
  String get okButton => 'макул';

  @override
  String get themeTitle => 'Тема';

  @override
  String get themeLight => 'Жарык';

  @override
  String get themeDark => 'Караңгы';

  @override
  String get themeSystem => 'Система';

  @override
  String get chooseTheme => 'Теманы тандоо';

  @override
  String get followDeviceSetting => 'Түзмөктүн жөндөөлөрүн аткарыңыз';

  @override
  String get brightTheme => 'Жаркын тема';

  @override
  String get darkThemeDesc => 'Караңгы тема';

  @override
  String get wrappedTotalReadTime => 'Жалпы окуу убактысы';

  @override
  String get wrappedReadHoursDesc => 'саат окуяларга чөмүлдү';

  @override
  String get wrappedWordMarathon => 'Сөз марафону';

  @override
  String get wrappedAuthorSoul => 'Автор Жан';

  @override
  String get wrappedWordsWrittenDesc => 'сөздөр жазылган';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Жогорку $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Кодекстин окурмандарынын арасында';

  @override
  String wrappedStreakDays(int days) {
    return '$days күн';
  }

  @override
  String get wrappedStreakDesc => 'катары менен жазган - укмуш!';

  @override
  String get wrappedKeepExploring => 'Изилдөөнү улантыңыз!';

  @override
  String get challengeYearlyBooksDesc => 'Быйыл канча аңгеме окуйсуз?';

  @override
  String get challengeMonthlyGenres => 'Жанр изилдөөчүсү';

  @override
  String get challengeMonthlyGenresDesc =>
      'Бул айда ар кандай жанрдагы окуяларды окуңуз';

  @override
  String get challengeNewAuthorsDesc => 'Бул жылы жаңы авторлорду табыңыз';

  @override
  String get challengeReadingHours => 'Окуу марафону';

  @override
  String get challengeReadingHoursDesc => 'Быйыл канча саат окуйсуз?';

  @override
  String get challengeChaptersRead => 'Бөлүм Hunter';

  @override
  String get challengeChaptersReadDesc => 'Быйыл канча бөлүм бүтүрөсүз?';

  @override
  String get challengeTypeTitle1 => 'Жылдык окуу максаты';

  @override
  String get challengeTypeTitle2 => 'Жанр изилдөөчүсү';

  @override
  String get challengeTypeTitle3 => 'Жаңы автордун ачылышы';

  @override
  String get challengeTypeTitle4 => 'Окуу марафону';

  @override
  String get challengeTypeTitle5 => 'Бөлүм Hunter';

  @override
  String get challengeTypeDesc1 => 'окуяларды окуу';

  @override
  String get challengeTypeDesc2 => 'ар кандай жанрларды табуу';

  @override
  String get challengeTypeDesc3 => 'жаңы авторлорду табуу';

  @override
  String get challengeTypeDesc4 => 'окуу сааттары';

  @override
  String get challengeTypeDesc5 => 'бөлүмдөрдү бүтүрүү';

  @override
  String get bookClubNotStarted => 'Азырынча баштала элек';

  @override
  String get bookClubDefaultName => 'Китеп клубу';

  @override
  String get bookClubWeek1 => '1-жума';

  @override
  String get challengeDefault => 'чакырык';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Терилип жатат...';

  @override
  String get startChatConversation =>
      'Сүйлөшүүнү баштоо үчүн биринчи билдирүүнү жөнөтүңүз.';

  @override
  String get chatBubblePost => 'Пост';

  @override
  String get chatBubblePostNotFound => 'Пост табылган жок';

  @override
  String get chatBubbleAnonymous => 'Anonymous';

  @override
  String get chatBubbleStory => 'Окуя';

  @override
  String get chatBubbleRead => 'Оку';

  @override
  String get errorLoadingContent => 'Мазмунду жүктөө катасы.';

  @override
  String get newLikeTitle => 'Жаңы Like!';

  @override
  String chapterWithNumber(int number) {
    return '$number бөлүм';
  }

  @override
  String get nextChapter => 'КИЙИНКИ БӨЛҮМ';

  @override
  String get prevChapter => 'МУРУНКУ БӨЛҮМ';

  @override
  String get shareSelectedText => 'Тандалган текстти бөлүшүү';

  @override
  String get selectTextFirst => 'Алгач текстти тандаңыз';

  @override
  String get shareAsDiscussionDescription =>
      'Талкууларда пост катары бөлүшүңүз';

  @override
  String get shareStoryToFriendDescription =>
      'Окуяны билдирүү катары жөнөтүңүз';

  @override
  String get selectTextToShare => 'Бөлүшө турган текстти тандаңыз';

  @override
  String get autoArrange => 'Автоматташтыруу';

  @override
  String get factionPowerInfluence => 'Күч жана таасир баалуулуктары';

  @override
  String get factionPower => 'Күч';

  @override
  String get factionInfluence => 'таасир';

  @override
  String get factionLeader => 'Фракция лидери';

  @override
  String get factionLeaderRole => 'Лидер';

  @override
  String get factionNoLeaderSelected => 'Лидер тандалган жок';

  @override
  String get factionNoLeader => 'Лидер жок';

  @override
  String get factionNoMembers => 'Бул фракцияда азырынча бир дагы депутат жок.';

  @override
  String factionPowerPercent(String value) {
    return 'Фракциянын күчү: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Таасири: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Лидер: $name';
  }

  @override
  String get factionPowerLabel => 'Күч';

  @override
  String get factionInfluenceLabel => 'таасир';

  @override
  String get timelineDateLabel => 'Дата / Убакыт';

  @override
  String get mapLoadError => 'Карта жүктөлгөн жок (CORS / Network)';

  @override
  String get mapCartographyPanel => 'КАРТОГРАФИЯ ПАНЕЛИ';

  @override
  String get mapAllLocations => 'Бардык жерлер';

  @override
  String get mapNoLocationsFound => 'Жайгашкан жерлер табылган жок.';

  @override
  String get mapPinLocationType => 'Жайгашкан жер түрү';

  @override
  String get mapPinDefault => 'Стандарттык пункт';

  @override
  String get mapPinCastle => 'Castle / Stronghold';

  @override
  String get mapPinCity => 'Шаар / поселок';

  @override
  String get mapPinForest => 'Токой / Аймак';

  @override
  String get mapPinDungeon => 'Зындан / Погреб';

  @override
  String get mapPinTemple => 'Temple / Ыйык аймак';

  @override
  String get relationTreeView => 'Family Tree';

  @override
  String get relationNetworkView => 'Relation Network';

  @override
  String generationLevel(int level) {
    return 'Муун $level';
  }

  @override
  String get spouse => 'Жубай';

  @override
  String get siblings => 'Бир туугандар';

  @override
  String get descendants => 'Урпактары';

  @override
  String get ancestors => 'Ата-бабалар';

  @override
  String get familyTreeTab => 'Family Tree';

  @override
  String get moreFamilyTrees => 'Дагы';

  @override
  String get createFamilyTree => 'Үй-бүлө дарагын түзүү';

  @override
  String get familyTreeName => 'Фамилия';

  @override
  String get familyTreeNameHint => 'мис. Кроули үй-бүлөсү';

  @override
  String get addFamilyMember => 'Мүчө кошуу';

  @override
  String get editFamilyMember => 'Мүчө түзөт';

  @override
  String get memberName => 'аты';

  @override
  String get memberNameHint => 'Адамдын атын киргизиңиз';

  @override
  String get relatedTo => 'менен байланышкан';

  @override
  String get relationLabelTitle => 'Мамиле';

  @override
  String get relationLabelHint => 'мис. Уулум, кызым, жубайым, небереси...';

  @override
  String get familyFounder => 'Үй-бүлөнүн негиздөөчүсү';

  @override
  String get noFamilyTreesYet => 'Азырынча үй-бүлөлүк дарактар түзүлгөн.';

  @override
  String get noMembersYet =>
      'Бул даракта азырынча мүчөлөр жок.\nУюштуруучуну кошуу менен баштаңыз.';

  @override
  String get deleteFamilyTree => 'Үй-бүлөлүк даракты жок кылуу';

  @override
  String get deleteMember => 'Мүчөнү жок кылуу';

  @override
  String get familyTreeDeleteConfirm =>
      'Бул үй-бүлө дарагын жана анын бардык мүчөлөрүн чын эле жок кылгыңыз келеби?';

  @override
  String get memberDeleteConfirm => 'Бул мүчөнү чын эле жок кылгыңыз келеби?';

  @override
  String get familyTreeCreated => 'Үй-бүлө дарагы түзүлгөн.';

  @override
  String get selectNone => 'Эч ким (тамыр түпкү теги)';

  @override
  String get founderLabel => 'Негиздөөчүсү';

  @override
  String get swipeUpDiscover => 'Табуу үчүн өйдө сүрүңүз';

  @override
  String get postSaved => 'Пост сакталды!';

  @override
  String get postUnsaved => 'Пост сакталгандардан өчүрүлдү.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Күнүмдүк солго сүрүү: $count';
  }

  @override
  String get matchEveryone => 'Баары';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Бөлүшүлгөн кызыкчылык: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Жалпы фантастикалык даамы ✍️';

  @override
  String get authorCompatibility => 'Автордук шайкештик ✨';

  @override
  String get itsAMatch => 'БУЛ МАТЧА! 🎉';

  @override
  String get icebreakerPrompt =>
      'Муз жаргыч: Алардан сура:\n— Жазып жатканыңызда сизди эмне көбүрөөк шыктандырат? ✍️';

  @override
  String get addBook => 'Китеп кошуу';

  @override
  String get matchProfilePreviewReason => 'Профилди алдын ала көрүү ✨';

  @override
  String get profileDefaultName => 'аты';

  @override
  String get genrePsychology => 'Психология';

  @override
  String get genrePersonalGrowth => 'Жеке өсүү';

  @override
  String get focusModeTitle => 'Фокус режими (Pomodoro)';

  @override
  String get focusModeTooltip => 'Фокус режими (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Окуу убактыңызды коюп, көңүлүңүздү буруңуз. Убакыт бүткөндө 25 XP аласыз!';

  @override
  String get focusModeComplete =>
      'Фокус режимин ийгиликтүү аяктадыңыз! Сиз 25 XP алдыңыз.';

  @override
  String get focusModeCongrats => 'Куттуктайбыз!';

  @override
  String get focusModeClose => 'Жабуу';

  @override
  String get focusModePause => 'Тыныгуу';

  @override
  String get focusModeResume => 'Резюме';

  @override
  String get focusModeStop => 'Токто';

  @override
  String get focusModeTestLabel => '10 сек (Сыноо режими)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Мин';
  }

  @override
  String get messagesTab => 'Кабарлар';

  @override
  String get newDiscussion => 'ЖАНЫ ТАЛКУУЛОО';

  @override
  String get filters => 'ФИЛТРЛЕР';

  @override
  String get allPosts => 'Бардык билдирүүлөр';

  @override
  String get popularTopics => 'Популярдуу темалар';

  @override
  String get myPosts => 'Менин постторум';

  @override
  String get communityFeed => 'Community Feed';

  @override
  String get searchDiscussionsHint => 'Талкууларды издөө...';

  @override
  String get popupAnnouncements => 'Калкыма кулактандыруулар';

  @override
  String get popupAnnouncementsDesc =>
      'Колдонмонун жана интернетти ишке киргизүүдө колдонуучуларга көрсөтүлүүчү ыңгайлаштырылган жарыя калкып чыкмаларын башкарыңыз.';

  @override
  String get newPopupAnnouncement => 'Жаңы калкып чыкма кулактандыруу';

  @override
  String get editPopupAnnouncement => 'Жарыяны түзөтүү';

  @override
  String get popupTitle => 'Жарыянын аталышы';

  @override
  String get popupMessage => 'Жарыялоо билдирүүсү';

  @override
  String get popupImageUrl => 'Баннер сүрөтүнүн URL\'и (кошумча)';

  @override
  String get popupButtonText => 'Текст баскычы';

  @override
  String get popupActionUrl => 'Action Link (URL - Кошумча)';

  @override
  String get popupActiveDays => 'Көрсөтүү Узактыгы';

  @override
  String get popupPlatform => 'Максаттуу платформа';

  @override
  String get popupAllPlatforms => 'Бардык платформалар';

  @override
  String get popupOnlyMobile => 'Мобилдик гана';

  @override
  String get popupOnlyWeb => 'Желе гана';

  @override
  String get popupPublishNow => 'Азыр жарыялоо';

  @override
  String get popupAutoTranslateAll => 'Бардык тилдерге которуу';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ 13 тилге ийгиликтүү автоматтык түрдө которулду! Карап чыгуу үчүн өтмөктөрдү текшериңиз.';

  @override
  String get popupPreview => 'Алдын ала көрүү';

  @override
  String get popupPreviewMode => 'Алдын ала көрүү режими (Admin Test)';

  @override
  String get popupStatistics => 'Статистика';

  @override
  String get popupViews => 'Көрүүлөр';

  @override
  String get popupClicks => 'Чыкылдатуулар';

  @override
  String get popupCtr => 'Click-through Rate (CTR)';

  @override
  String get popupRemainingDays => 'Калган узактыгы';

  @override
  String get popupUnlimited => 'Чексиз / Чексиз';

  @override
  String get popupResetStats => 'Статистиканы баштапкы абалга келтирүү';

  @override
  String get popupDeleteConfirm => 'Бул жарыяны чын эле жок кылгыңыз келеби?';

  @override
  String get popupResetStatsConfirm =>
      'Чын эле статистикалык эсептегичтерди баштапкы абалга келтиргиңиз келеби?';

  @override
  String get popupNoAnnouncements =>
      'Азырынча калкып чыкма кулактандыруулар кошула элек.';

  @override
  String get popupInspectNow => 'Азыр текшерүү';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Авторго жазылуу жана премиум мазмунга кирүү үчүн Codex мобилдик колдонмосун колдонуңуз.';

  @override
  String get subscriptionRequiredNotice =>
      'Жазылуу колдонмосу жактырылган эмес же активдүү эмес.';

  @override
  String get directMessages => 'Түз билдирүүлөр';

  @override
  String get selectChatToStart =>
      'Маекти баштоо үчүн тизмеден сүйлөшүүнү тандаңыз.';

  @override
  String get searchChats => 'Чаттарды же колдонуучуларды издөө...';

  @override
  String get typeYourMessage => 'Билдирүү териңиз...';

  @override
  String get onlineNow => 'Онлайн';

  @override
  String get adminPortal => 'Codex Admin Portal';

  @override
  String get adminPortalSubtitle =>
      'Толук система, мазмун жана колдонуучу башкаруу борбору';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Окуяны жок кылуу';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Ал колдонуучулардын түзмөк тилине ылайык эмодзи гүл эскертмелерин жөнөтөт.';

  @override
  String get profilBasariylaTamamlandi => 'Профиль ийгиликтүү аяктады!';

  @override
  String get yetkisizErisim => '⛔ УРУКСАТСЫЗ КИРГИЗҮҮ';

  @override
  String get yeniHikayeBaslat => 'Жаңы окуяны баштаңыз';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Профилиңиздин жогору жагында пайда боло турган чоң сүрөт. Сунушталган: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Колдонуучуну эсептөө үчүн билдирүү жөнөтүлдү!';

  @override
  String get buHikayeYetiskinIcerik =>
      'Бул окуя чоңдорго арналган мазмунду камтыйт.';

  @override
  String get gider => 'ЧЫГЫМДАРЫ';

  @override
  String get dugumKaydedildi => 'Түйүн сакталды.';

  @override
  String get str1Bolum => '1 эпизод';

  @override
  String get yeniBolumYaz => 'Жаңы бөлүм жазыңыз';

  @override
  String get hikayeYayinlansinMi => 'Окуяны жарыялайсызбы?';

  @override
  String get kanalBulunamadi => 'Канал табылган жок.';

  @override
  String get str7Gun1Hafta => '7 күн (1 жума)';

  @override
  String get hataNexterror => 'Ката: next.error';

  @override
  String get paraKazanmaSatinAlma => 'Акча табуу, сатып алуу жана жоопкерчилик';

  @override
  String get istatistiklerSifirlandi =>
      'Статистика баштапкы абалга келтирилди.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Азырынча комментарий жок.\\nБиринчи болуп комментарий бериңиз!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Hands Free Smart Scrolling';

  @override
  String get bolumBasligiYazin => 'Бөлүмдүн аталышын жазыңыз...';

  @override
  String get hikayeyiSil1 => 'ОКУЯНЫ ЖОК';

  @override
  String get bosBolumEkle => 'Бош бөлүм кошуу';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Сиз өз окуяңызга белек жөнөтө албайсыз!';

  @override
  String get ortalamaOkumaSuresi => 'ОРТОЧО ОКУУ УБАКЫТЫ';

  @override
  String get kapakFotografiGuncellendi => 'Мукаба сүрөтү жаңырды!';

  @override
  String get buHikayeIcinHediye =>
      'Белек жөнөтүү функциясы бул окуя үчүн активдүү эмес.';

  @override
  String get henuzTartismaBulunmuyor => 'Азырынча талкуулар жок.';

  @override
  String get girisYapmalisiniz => 'Сиз киришиңиз керек.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Сыйкырчы сиздин укмуштуу окуяңызды даярдады!';

  @override
  String get magazaUrunIdSku => 'Дүкөн продуктунун идентификатору (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'БАРДЫК КОЛДОНУУЧУЛАРГА ЭСКЕРТҮҮ ЖӨНӨТҮҮ';

  @override
  String get bolumleriYonet => 'Бөлүмдөрдү башкаруу';

  @override
  String get girisYapmanizGerekiyor => 'Сиз кирүү керек';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Сиз түйүндөрдү кошкондо, жол картасы автоматтык түрдө түзүлөт.';

  @override
  String get islemYapiliyor => 'Транзакция аткарылууда...';

  @override
  String get ulkeDagilimi => '🌍 ӨЛКӨ БОЮНЧА ТАРТУУ';

  @override
  String get tarihformatdatedata => 'DATE: _formatDate(маалыматтар[';

  @override
  String get metinKopyalandi => 'Текст көчүрүлдү';

  @override
  String get secenekI1Orn => 'Параметр i + 1 (Мисалы: Солго жылдыруу)';

  @override
  String get profilFotografi => 'Профиль сүрөтү';

  @override
  String get sonGuncellenen => 'Акыркы жаңыртылган';

  @override
  String get sesDosyasiBasariylaYuklendi => 'Аудио файл ийгиликтүү жүктөлдү.';

  @override
  String get buyut => 'чоңойтуу';

  @override
  String get hikayeBasariylaSilindi => 'Окуя ийгиликтүү өчүрүлдү.';

  @override
  String get henuzKullaniciDilVerisi =>
      'Колдонуучунун тили дайындары азырынча жок.';

  @override
  String get codexYoneticiKonsolu => 'Codex Admin Console';

  @override
  String get str30Gun1Ay => '30 күн (1 ай)';

  @override
  String get sesEsleme => 'Voice Matching';

  @override
  String get pleaseSelectAChannel => 'Сураныч, каналдын сүрөтүн тандаңыз';

  @override
  String get coinMiktari => 'MOIN СУМА';

  @override
  String get siralamayiGuncelle => 'Рейтингди жаңыртуу';

  @override
  String get str2026CodexTumHaklari =>
      '© 2026 Codex. Бардык укуктар корголгон.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Сиздин добушуңуз ийгиликтүү катталды! Окуянын тагдыры аныкталып жатат.';

  @override
  String get gelir => 'КИРЕШЕ';

  @override
  String get birMesajYazinGondermek =>
      'Билдирүү териңиз... (Жөнөтүү үчүн Enter, жаңы сап үчүн Shift+Enter)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Каттоо эсебиңиздин коопсуздугун жана колдонуучунун тандоолорун башкарыңыз.';

  @override
  String get profilFotografiGuncellendi => 'Профиль сүрөтү жаңырды!';

  @override
  String get profiliGor => 'Профильди караңыз';

  @override
  String get gelismisOzellikler => 'өнүккөн өзгөчөлүктөр';

  @override
  String get sekmeBulunamadi => 'Өтмөк табылган жок';

  @override
  String get appleGirisHatasiE => 'Apple кирүү катасы: e';

  @override
  String get profiliGoruntule => 'Профильди көрүү';

  @override
  String get detayIcinTikla => 'чоо-жайын билүү үчүн басыңыз';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Бардык колдонуучулар үчүн AI функцияларын күйгүзүңүз/өчүңүз.';

  @override
  String get str1BuradanBasla => '1. БУЛ ЖЕРДЕ БАШТАҢЫЗ';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Каттоо эсебиңизден чын эле чыккыңыз келеби?';

  @override
  String get ornekAlintiEkle => '🎲 Цитата үлгүсүн кошуу';

  @override
  String get str3Gun => '3 күн';

  @override
  String get hikayeDallanmaHaritasi => 'Окуянын Тармактык картасы';

  @override
  String get enCokOkunan10 => 'Эң көп окулган 10 окуя';

  @override
  String get yazarVeyaKullaniciAra => 'Авторду же колдонуучуну издөө...';

  @override
  String get buyuMaceraOkulVe =>
      'Сыйкыр, укмуштуу окуялар, мектеп жана иммерсивдүү ааламдар';

  @override
  String get ornCodex32Buyuk => 'Мисалы: Codex 3.2 Негизги Жаңыртуу!';

  @override
  String get yeniBolumOlusturVe => 'Жаңы бөлүмдү түзүңүз жана орнотуңуз';

  @override
  String get otomatikTaslakOlusturur => 'Автоматтык түрдө долбоорлорду түзөт';

  @override
  String get yorumunuzuYazin => 'Комментарийиңизди жазыңыз...';

  @override
  String get lutfenBirHikayeSecin => 'Сураныч, окуя тандаңыз.';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'Акы төлөнүүчү окуя катары жарыялоо';

  @override
  String get degistir => 'өзгөртүү';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Колдонуучуну [selectedLanguage] тилдеринде эсептөө үчүн эскертме жөнөтүлдү!';

  @override
  String get oynatilacakDosyaBulunamadi => 'Ойнотуу үчүн файлдар табылган жок';

  @override
  String get yoneticiPaneliniAc => 'Админ панелин ачыңыз';

  @override
  String get siralama => 'Аранжировка';

  @override
  String get henuzMesajinizYok => 'Сизде азырынча билдирүүлөр жок';

  @override
  String get str10801620Onerilir => '1080×1620 сунушталат';

  @override
  String get okumaHizi => 'Окуу ылдамдыгы';

  @override
  String get lutfenEnAzBir =>
      'Сураныч, аталышты жана жарыянын текстин жок дегенде бир тилде толтуруңуз.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Реферал шилтемеси (URL - бардык тилдер үчүн жалпы)';

  @override
  String get str14Gun2Hafta => '14 күн (2 жума)';

  @override
  String get str10Bolum => '10 эпизод';

  @override
  String get henuzCinsiyetVerisiBulunmuyor =>
      'Азырынча гендердик маалымат жок.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Платформа эрежелери, колдонуу шарттары жана купуялык саясаты.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Окуяларыңызда жана комментарийлериңизде пайда боло турган тегерек аватар.';

  @override
  String get sehirDagilimi => '🏙️ ШААРДЫК ТАРТУУ';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Бардык колдонуучуларга эскертме жөнөтөт.';

  @override
  String get tumHayaletVerileriSiler =>
      'Бардык элес берилиштерин жок кылат жана эсептегичтерди реалдуу маалыматтарга шайкештештирет.';

  @override
  String get altin => 'Алтын';

  @override
  String get enCokBegenilen => 'Эң жакты';

  @override
  String get magazaUrunId => 'СТОРЕ ПРОДУКЦИЯ ID';

  @override
  String get enFazla2Secenek => 'Максималдуу 2 вариант';

  @override
  String get kisaBirAltNot => 'Сиз кыскача шилтеме же контекст кошо аласыз.';

  @override
  String get kapakResmiSec => 'Мукаба сүрөтүн тандаңыз';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Колдонуучуларга көрсөтүлө турган кулактандыруу тексти...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Бул бөлүмдү чын эле жок кылгыңыз келеби? Бул аракетти артка кайтаруу мүмкүн эмес.';

  @override
  String get nasilYapilir => 'Кантип?';

  @override
  String get dileOzelBildirim => 'ТИЛ БОЮНЧА ЭСКЕРТҮҮ';

  @override
  String get fotografYuklenemediE => 'Сүрөт жүктөлгөн жок: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Жаңы бөлүм түзүлүп, байланыштырылды: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Каналга азырынча билдирүүлөр жөнөтүлө элек.';

  @override
  String get ozelBirArkaPlan =>
      'Ыңгайлаштырылган фон сүрөтүн жүктөп бериңиз же түс градиенттерин ыңгайлаштырыңыз.';

  @override
  String get yeniDuyuru => 'ЖАНЫ БИЛДИРУУ';

  @override
  String get str90Gun3Ay => '90 күн (3 ай)';

  @override
  String get duyuruSilindi => 'Жарыя өчүрүлдү.';

  @override
  String get hataSnapshoterror => 'Ката: snapshot.error';

  @override
  String get yorumGonderilemedi => 'Комментарий жөнөтүлгөн жок.';

  @override
  String get duyuruyuSil => 'Жарыяны жок кылуу';

  @override
  String get buHikayeyeIlkYorumu =>
      'Бул окуяга биринчилерден болуп комментарий бериңиз!';

  @override
  String get ilkBolumuYaz => 'Биринчи бөлүмдү жаз';

  @override
  String get gelismisDuzenleyici => 'Өркүндөтүлгөн редактор';

  @override
  String get bildirimIcerigi => 'Эскертме мазмуну';

  @override
  String get bolumBasligi => 'Бөлүмдүн аталышы...';

  @override
  String get buHikayeninTelifHaklari =>
      'Бул окуянын автордук укуктары мага таандык.';

  @override
  String get coinMiktari1 => 'Монеталардын суммасы';

  @override
  String get sesEslemeleriKaydedildi => 'Үн дал келүүлөрү жаздырылды!';

  @override
  String get str3YazarNotuAciklama =>
      '3. Автордун эскертүүсү / Сүрөттөө (милдеттүү эмес)';

  @override
  String get kirpBaslangic => 'Кыркып баштоо';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Чыгармаларыңыздан акча табыңыз, автор статусуңузду жогорулатыңыз жана иш-чараларга катышыңыз.';

  @override
  String get enCokOkunan => 'Эң көп окулган';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Көп тилдүү калкыма жарыя ийгиликтүү жарыяланды!';

  @override
  String get sesliOkumaTts => 'Үн чыгарып окуу (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (currencySym)';

  @override
  String get onizleTest => 'Алдын ала көрүү (сыноо)';

  @override
  String get ceviriHatasiE => 'Котормо катасы: e';

  @override
  String get hataE => 'Ката: e';

  @override
  String get sesDosyasiSecilirkenHata => 'Аудио файлды тандоодо ката кетти: e';

  @override
  String get konumAlinamadiE => 'Жайгашкан жер алынбай калды: e';

  @override
  String get kayitSirasiVerileriniOnarir => 'Ремонт ырааттуулугун сактайт.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Бардык колдонуучуларга ийгиликтүү жеткирилди.';

  @override
  String get anaSayfayaDon => 'Башкы бетке кайтуу';

  @override
  String get yeniSohbetBaslat => 'Жаңы чатты баштоо';

  @override
  String get satis => 'САТУУ';

  @override
  String get vazgec => 'Жокко чыгаруу';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Окурмандардын көңүлүн бура турган тыкан сүйлөм же цитата жазыңыз.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Жарнамасыз тажрыйба, эксклюзивдүү эпизоддор жана башкалар үчүн жаңыртыңыз.';

  @override
  String get koleksiyonAdi => 'Коллекциянын аты...';

  @override
  String get yeniYorum => 'Жаңы комментарий';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Сиздин окуя окурмандарга көрүнүп калат. Улангыңыз келеби?';

  @override
  String get kucult => 'азайтуу';

  @override
  String get sistemOnarildiResult => '✅ Тутум оңдолду: натыйжа[';

  @override
  String get topluSistemMesaji => 'Жапырт система билдирүүсү';

  @override
  String get str365Gun1Yil => '365 күн (1 жыл)';

  @override
  String get burasiHenuzBaglanmadi => 'Бул жер дагы эле туташкан эмес!';

  @override
  String get dileOzelTopluBildirim => 'Тилге тиешелүү жапырт эскертме';

  @override
  String get mesajIcerigi => 'Кабардын мазмуну';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Сиз мастер үн актерлорунун уга аласыз эпизоддор';

  @override
  String get ayarlarYakindaEklenecek => 'Жөндөөлөр жакында кошулат';

  @override
  String get simdiYukselt => 'АЗЫР ЖАКШЫРТУУ';

  @override
  String get yorumBegenisi => 'Комментарий Лайк';

  @override
  String get oynatmaHatasiE => 'Ойнотуу катасы: e';

  @override
  String get gorselAfisUrlIstege => 'Сүрөт/Баннер URL (Милдеттүү эмес - Жалпы)';

  @override
  String get hemenBaslayalim => 'Келгиле, азыр баштайлы!';

  @override
  String get gecersizGorselUrl => '⚠️ Сүрөттүн URL дареги жараксыз';

  @override
  String get ileri => 'Алга';

  @override
  String get gumus => 'Silver';

  @override
  String get yazarlar => 'Авторлор';

  @override
  String get siteyeDon => 'Сайтка кайтуу';

  @override
  String get destekYaniti => 'Колдоо жооп';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'Ачылыш түрмөгүндө цитаталарды бөлүшүңүз';

  @override
  String get str1HikayeBaglantisiIstege => '1. Окуяга шилтеме (милдеттүү эмес)';

  @override
  String get usernameStreakGunSeri => '@username • 🔥 сериал күнү • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Автоматтык түрдө ай сайын жаңыртылат';

  @override
  String get ornIncele => 'Мисалы: карап чыгуу';

  @override
  String get yetiskinIcerik18 => 'Чоңдорго арналган мазмун (18+)';

  @override
  String get yorumunuzGonderildi => 'Сиздин комментарий жөнөтүлдү!';

  @override
  String get baskaBirHikayedenIlham => 'Башка окуядан шыктандырылган';

  @override
  String get baslikVeIcerikBos => 'Аталышы жана мазмуну бош болбошу керек!';

  @override
  String get lutfenOnceBirDilde =>
      'Адегенде аталышты жана билдирүүнү бир тилде жазыңыз, андан кийин автоматтык түрдө которуңуз.';

  @override
  String get herkeseGonder => 'БААРЫНА ЖӨНӨТ';

  @override
  String get kapakFotografi => 'Мукаба сүрөтү';

  @override
  String get cikar => 'КЫЗЫГЫМ';

  @override
  String get henuzYasVerisiBulunmuyor => 'Азырынча жашы тууралуу маалымат жок.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Аталышы (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => 'Цитата же тизер текстин киргизиңиз.';

  @override
  String get mesajiniz => 'Сиздин билдирүү...';

  @override
  String get hataOlustuE => 'Ката кетти: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Билдирмелер жөнөтүлүүдө...';

  @override
  String get yalnizcaCodex => 'Codex гана';

  @override
  String get toplulugunEnCokOkudugu =>
      'Коомчулук эң көп окуган жана сүйлөшкөн окуялар';

  @override
  String get ortakliktanCikar => 'Өнөктөштүктөн чыгуу';

  @override
  String get bolumKaydedildi => 'Эпизод жазылды';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Системаны башкаруу, модерация, каржы жана көргөзмө куралдарына кирүү.';

  @override
  String get alintilandi => 'Цитаталанган';

  @override
  String get dahaFazlaGor => 'Дагы көрүү';

  @override
  String get sihirbazlaBaslaGiris2 => 'Устат менен баштаңыз (Кириш + 2 аягы)';

  @override
  String get str1Gun => '1 күн';

  @override
  String get gorselGonder => 'Сүрөт жөнөтүү';

  @override
  String get bekleyenAbonelikBasvurusuYok => 'КҮТҮЛГӨН ЖАЗЫЛУУ АРНАЛАРЫ ЖОК.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Аудио окуялар жана баяндар';

  @override
  String get bolumSilindi => 'Бөлүм жок кылынды';

  @override
  String get ornHarikaHaber => 'Мисалы: Улуу жаңылык! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Окуяңыздын чоо-жайын айтып, аны дүйнө менен бөлүшүңүз';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Окуяларыңызды таап, жазыңыз жана бөлүшүңүз.';

  @override
  String get hikayeyiGoruntule => 'Окуяны көрүү';

  @override
  String get bildirimBasligi => 'Эскертме аталышы';

  @override
  String get ornYeniBolumYayinlandi =>
      'Мисалы: Жаңы эпизод чыкты, азыр окуңуз! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Коомчулуктун жаңы жаркыраган жазуучулары';

  @override
  String get silinecek => 'Өчүрүлөт';

  @override
  String get buPaneleErismekIcin => 'Бул панелге кирүү үчүн кирүү керек.';

  @override
  String get str2AlintiTeaserMetni => '2. Цитата жана Тизер Текст';

  @override
  String get henuzAktifOkurVerisi =>
      'Азырынча активдүү окурман маалыматтары жок.';

  @override
  String get tirnakIcineAl => '❝ Аны тырмакчага коюңуз';

  @override
  String get ornBolum4 => 'Мисалы: 4-бөлүм';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ Көп тилдүү жарыя жаңыртылды!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ Колдонуучулардын саны жаңыртылган, жок профилди оңдогон!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Ачылышын күткөн жогорку упайлары бар жашыруун берметтер';

  @override
  String get fiyat => 'БААСЫ (\\)';

  @override
  String get kirpBitisSil => 'Кыркып бүтүрүү (жок кылуу)';

  @override
  String get kapsamliSistemOnarimi => 'Комплекстүү системаны оңдоо';

  @override
  String get romanVeyaOykuKurgusu => 'Роман же аңгеме түзүңүз';

  @override
  String get str4GorselDegradeTasarimi =>
      '4. Визуалдык жана градиенттик дизайн';

  @override
  String get henuzBolumEklenmemis => 'Азырынча бөлүмдөр кошула элек.';

  @override
  String get lutfenBirAlintiVeya1 => 'Сураныч, цитата же кыстырма жазыңыз.';

  @override
  String get teaserPaylas => 'Тизер менен бөлүшүү';

  @override
  String get monetizationAndResponsibilities =>
      'Акча табуу, сатып алуу жана жоопкерчилик';

  @override
  String get voiceMappingsSaved => 'Үн дал келүүлөрү жаздырылды!';

  @override
  String get storyLinkOptional => '1. Окуяга шилтеме (милдеттүү эмес)';

  @override
  String get quoteTeaserTextTitle => '2. Цитата жана Тизер Текст';

  @override
  String get writeCatchySentenceOrQuote =>
      'Окурмандардын көңүлүн бура турган тыкан сүйлөм же цитата жазыңыз.';

  @override
  String get authorNoteOptional =>
      '3. Автордун эскертүүсү / Сүрөттөө (милдеттүү эмес)';

  @override
  String get addShortNoteOrContext =>
      'Сиз кыскача шилтеме же контекст кошо аласыз.';

  @override
  String get imageAndGradientDesign => '4. Визуалдык жана градиенттик дизайн';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Ыңгайлаштырылган фон сүрөтүн жүктөп бериңиз же түс градиенттерин ыңгайлаштырыңыз.';

  @override
  String get copyrightBelongsToMe =>
      'Бул окуянын автордук укуктары мага таандык.';

  @override
  String get matureContent18 => 'Чоңдорго арналган мазмун (18+)';

  @override
  String get storyContainsMatureContent =>
      'Бул окуя чоңдорго арналган мазмунду камтыйт.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Сиз Codexтен гана окуй турган эксклюзивдүү сериялар';

  @override
  String get mostReadAndDiscussedStories =>
      'Коомчулук эң көп окуган жана сүйлөшкөн окуялар';

  @override
  String get top10ReadStories => 'Эң көп окулган 10 окуя';

  @override
  String get audioStoriesAndNarrations => '🎙️ Аудио окуялар жана баяндар';

  @override
  String get episodesNarratedByMasters =>
      'Сиз мастер үн актерлорунун уга аласыз эпизоддор';

  @override
  String get magicAdventureSchoolUniverses =>
      'Сыйкыр, укмуштуу окуялар, мектеп жана иммерсивдүү ааламдар';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Коомчулуктун жаңы жаркыраган жазуучулары';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Ачылышын күткөн жогорку упайлары бар жашыруун берметтер';

  @override
  String get manageAccountSecurityPreferences =>
      'Каттоо эсебиңиздин коопсуздугун жана колдонуучунун тандоолорун башкарыңыз.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Чыгармаларыңыздан акча табыңыз, автор статусуңузду жогорулатыңыз жана иш-чараларга катышыңыз.';

  @override
  String get platformRulesTermsPrivacy =>
      'Платформа эрежелери, колдонуу шарттары жана купуялык саясаты.';

  @override
  String get accessAdminToolsAndFinance =>
      'Системаны башкаруу, модерация, каржы жана көргөзмө куралдарына кирүү.';

  @override
  String get startNewStory => 'Жаңы окуяны баштаңыз';

  @override
  String get createNovelOrStoryPlot => 'Роман же аңгеме түзүңүз';

  @override
  String get shareQuoteInExploreFeed =>
      'Ачылыш түрмөгүндө цитаталарды бөлүшүңүз';

  @override
  String get supportReply => 'Колдоо жооп';

  @override
  String get invalidImageUrlWarning => '⚠️ Сүрөттүн URL дареги жараксыз';

  @override
  String get incomeHeader => 'КИРЕШЕ';

  @override
  String get expenseHeader => 'GOES';

  @override
  String get salesHeader => 'САТУУ';

  @override
  String get bulkSystemMessage => 'Жапырт система билдирүүсү';

  @override
  String get sendsNotificationToAllUsers =>
      'Бардык колдонуучуларга эскертме жөнөтөт.';

  @override
  String get languageSpecificBulkNotification =>
      'Тилге тиешелүү жапырт эскертме';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Ал колдонуучулардын түзмөк тилине ылайык эмодзи гүл эскертмелерин жөнөтөт.';

  @override
  String get updateRankings => 'Рейтингди жаңыртуу';

  @override
  String get repairsRecordOrderData => 'Ремонт ырааттуулугун сактайт.';

  @override
  String get comprehensiveSystemRepair => 'Комплекстүү системаны оңдоо';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Бардык элес берилиштерин жок кылат жана эсептегичтерди реалдуу маалыматтарга шайкештештирет.';

  @override
  String get coverPhotoLabel => 'Мукаба сүрөтү';

  @override
  String get coverPhotoDesc =>
      'Профилиңиздин жогору жагында пайда боло турган чоң сүрөт. Сунушталган: 1500x500px';

  @override
  String get profilePhotoLabel => 'Профиль сүрөтү';

  @override
  String get profilePhotoDesc =>
      'Окуяларыңызда жана комментарийлериңизде пайда боло турган тегерек аватар.';

  @override
  String get silverTier => 'күмүш';

  @override
  String get goldTier => 'алтын';

  @override
  String get payAction => 'ТӨЛӨӨ';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Бул аракетти артка кайтаруу мүмкүн эмес. Окуяңыз, анын бөлүмдөрү жана каармандары толугу менен жок кылынат.';

  @override
  String get sendAction => 'ЖӨНӨТ';

  @override
  String get quotedLabel => 'Цитаталанган';

  @override
  String get likesLabel => 'сыяктуу';

  @override
  String get commentLikesLabel => 'Комментарий Лайк';

  @override
  String get newReplyLabel => 'Жаңы жооп';

  @override
  String get chaptersHeader => 'БӨЛҮМДӨР';

  @override
  String get appearanceHeader => 'КӨРҮҮ';

  @override
  String get libraryNav => 'китепкана';

  @override
  String get evetOkumaEkraninda => 'Ооба! Окуу экранында';

  @override
  String get epikDunyalar => 'Эпикалык дүйнө';

  @override
  String get kaldiginYerdenDevamEt => 'Калган жериңизден уланта бериңиз';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Убакыт элес болгон; Биз ошол элестен адашкан эки жан болдук.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Баа орнотууларын түзөтүү үчүн сиз адегенде автордук порталдан акы төлөнүүчү оригиналдуу чыгарманы жарыялашыңыз керек.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Сиз аны жөн гана MainScreenден алышыңыз керек болушу мүмкүн';

  @override
  String get sifremiUnuttum => 'Сырсөзүмдү унутуп калдыңызбы?';

  @override
  String get kalbimeDanisirim => 'Жүрөгүм менен кеңешем';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World - бул окуянын ааламын майда-чүйдөсүнө чейин чагылдырууга мүмкүндүк берген атайын бөлүм. Анын үч өтмөгү бар:\\n\\n• Каармандар: Окуядагы каармандардын профилдери, мүнөздөмөлөрү жана мамилелери.\\n• Дүйнө жана Сөздүк: Окуяга тиешелүү терминдер, жерлер жана түшүнүктөр.\\n• Убакыт тилкеси: Окуядагы окуялардын хронологиялык тартиби.\\n\\nОкуя чоо-жайы барагында.';

  @override
  String get tartismaCodex => 'Талкуу - Кодекс';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Глава';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Автордук бейджик катасы: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'АТКАРУУ МЕТРИКАСЫ';

  @override
  String get hikayeDiliniSecin => 'Окуянын тилин тандаңыз';

  @override
  String get maceraVeKesif => 'Укмуштуу окуялар жана чалгындоо';

  @override
  String get baglanmadi => 'Туташкан жок!';

  @override
  String get islemIptalEdildi => 'Транзакция жокко чыгарылды.';

  @override
  String get googlePlayStoreGuvenli => 'Google Play дүкөнү коопсуз төлөм';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Катталган колдонуучу';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Аяктоо убактысы башталгычтан алдыда болушу керек!';

  @override
  String get kuslar => 'канаттуулар';

  @override
  String get ispanya => 'Испания';

  @override
  String get ctrOrani => 'CTR Rate';

  @override
  String get premium => 'Premium\\';

  @override
  String get hizliGecildi => 'ТЕЗ БОЛГОН';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return '$coinCost тыйындар менен кулпусун ачыңыз';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Кошулган: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Фондук билдирүү иштеткич катасы: $e';
  }

  @override
  String get topluAlimIndirimiTum =>
      'Жаппай сатып алууда арзандатуу (бүт китеп)';

  @override
  String get aytugCan => 'Айтуг Жан';

  @override
  String get empatiVeSefkat => 'Эмпатия жана боорукердик';

  @override
  String get yetersizBakiyeVeyaBir => 'Каражат жетишсиз же ката кетти.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Бул бөлүмдү жазылуучуларыңыз үчүн гана жасаңыз.';

  @override
  String get codexCoinPackage => 'Codex Coin пакети';

  @override
  String get muzikZatenCaliyor => 'Музыка мурунтан эле ойноп жатат.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper мүчүлүштүктөрдү оңдоо: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Сатуу отчеттору';

  @override
  String get subscriptionpricecoins => 'subscriptionPriceCoins';

  @override
  String get goToProfileSettings =>
      'Түрк, англис жана башка колдоого алынган тилдердин ортосунда которуу үчүн Профиль > Орнотуулар > Тилге өтүңүз.';

  @override
  String get hakkimizda => 'Биз жөнүндө';

  @override
  String get kategori => 'Категория';

  @override
  String get guvendigimInsanlaraSorarim => 'Мен ишенген адамдардан сурайм';

  @override
  String get kalpCarpintisi => 'Жүрөктүн кагышы';

  @override
  String get sistemTemaAyarlari => 'Система жана Тема Орнотуулары';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x ылдамдыгы';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Монеталар';
  }

  @override
  String get butonuylaErisebilirsiniz => 'Сиз баскычы менен кире аласыз.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Эгерде сиз электрондук почтаңыздын кат кутусунда көрүнбөсө, **Спам** папкаңызды текшериңиз.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg мурун';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Согушта кайсы куралды тандайт элеңиз?';

  @override
  String get insanSesiniOnPlana => 'Адамдын үнүн алдыңкы планга чыгарат';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'Биринчи окуяңызды түзүү үчүн';

  @override
  String get aylikAbonelik => 'айлык жазылуу';

  @override
  String get gonderiniYenidenPaylasti => '] постуңузду кайра бөлүштү.';

  @override
  String get elaraYilmaz => 'Элара Йылмаз';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Популярдуу агым катасы: $e';
  }

  @override
  String get istatistiklerPerformans => 'Статистика жана аткаруу';

  @override
  String get butonunuKullanin => 'баскычын колдонуңуз.';

  @override
  String get morRuya => 'Purple Dream';

  @override
  String get ruyalarindaNeGorursun => 'Түшүңүздө эмнени көрөсүз?';

  @override
  String get liderBenYonetirim => 'Лидер — мен жетектеймин';

  @override
  String get studyoYankisi => 'Studio Echo';

  @override
  String get yazarinMelekYatirimcisiOl => 'Автордун периште инвестору болуңуз';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex монетасы ай сайын автоматтык түрдө эсебиңизге чегерилет.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Сиз эскертмелериңизге жогорку тилкедеги коңгуроо сүрөтчөсүнөн кире аласыз. Жаңы жолдоочулар, эпизодду жактыруулар, комментарийлер жана дал келүүлөр сыяктуу окуялар тууралуу эскертмелерди аласыз.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Форматтардын бирин тандап, бөлүмдөрүңүздү жаза баштаңыз. Текстиңизди өркүндөтүлгөн бай текст редактору менен форматтасаңыз болот.';

  @override
  String get baskalariniKorumayaCalisirim => 'Башкаларды коргоого аракет кылам';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Окуянын бул бөлүгүн азырынча жаза элексиз...';

  @override
  String get digerBelirtilmemis => 'Башка / Белгисиз';

  @override
  String get hikayeTamamlandiMi => 'Окуя аяктадыбы?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Профилди алуу катасы: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Каттоо эсебиңизди Профиль > Орнотуулар > Каттоо эсебин башкаруу бөлүмүнөн биротоло жок кылсаңыз болот. Жок кылуу үчүн сырсөздү текшерүү талап кылынат. Бул аракет артка кайтарылгыс жана бардык окуяларыңыз, жорумдарыңыз жана дайындарыңыз биротоло жок кылынат.';

  @override
  String get abonelikBasarili => 'Жазылу ийгиликтүү!';

  @override
  String get esi => 'аял';

  @override
  String get sirlar => 'сырлар';

  @override
  String get enKaliteliGorunumIcin =>
      'Эң жакшы сапатта көрүү үчүн 1:1 катышы (Квадрат) жана кеминде 1080x1080px өлчөмүндөгү сүрөттү тандоону сунуштайбыз.';

  @override
  String get rusca => '🇷🇺 Орусча (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb =>
      'Кыскача баяндама (Синопсис / Кыскача баяндама)';

  @override
  String get kalkisaSonOnSaniye =>
      'Учууга он секунд калды. Дүйнө ылдыйда кичинекей көк чекит болуп калганга чейин артыма караган жокмун. Биз тирүү калган акыркы адамдар болдук.';

  @override
  String get ogle => 'түш';

  @override
  String get eserUcretlendirmesi => 'Жумуштун баасы';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays күн';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'ЭЧ ЖЕРГЕ БАЙЛАНЫШКАН ЭМЕС (Тандоо үчүн таптаңыз)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Окуянын периште инвесторлору (Boss Wall)';

  @override
  String get yonetimPaneli => 'Башкаруу панели';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'Текшерүү электрондук каты кайра жөнөтүлдү. Сураныч, почтаңызды текшериңиз.';

  @override
  String get yeniProfilCercevenAktif => 'Сиздин жаңы профилиңиз активдүү!';

  @override
  String get karanlikOrmanaDogruKossun => 'Кара токойду көздөй чуркайсын';

  @override
  String get yasSiniri => 'Жаш чеги';

  @override
  String get kategori1 => 'CATEGORY *';

  @override
  String get seftali => '🍑 Шабдалы';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'ийгиликтүү';

  @override
  String get ispanyolcaEs => 'Испанча (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Бардык жарнамалар алынып салынат, үзгүлтүксүз окуу тажрыйбасы.';

  @override
  String get ortalamaOkunmaHikaye => 'ОРТОЧО ОКУУ / ОКУЯЛАР';

  @override
  String get derinSulardaGecenBir => 'Терең сууларда жашоо үчүн күрөш.';

  @override
  String get cevrimici => ') • Онлайн';

  @override
  String get gecmistenSil => 'Тарыхтан өчүрүү';

  @override
  String get sosyalMedyaBaglantilar => 'Социалдык медиа жана шилтемелер';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle түз эфирде! Азыр окуп баштаңыз.';
  }

  @override
  String get userProfileSynced => '👤 Колдонуучунун профили шайкештирилди';

  @override
  String get kapakResmi => 'МУКАБАК СҮРӨТ';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Профиль - Codex';
  }

  @override
  String get yazili => 'жазылган';

  @override
  String get tartismaKonusu => 'Талкуунун темасы';

  @override
  String get googlePlayUzerinden => 'Google Play аркылуу';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return '$widget.storyTitle - $widget.chapterTitle\'ден угуңуз\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount жапырт арзандатуу';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'абзацтар.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Окуянын аталышы';

  @override
  String get hizSpeed => 'Ылдамдык';

  @override
  String get yeniMesajYaz => 'Жаңы билдирүү жаз';

  @override
  String get yildizTozuGunlukleri => 'Жылдыз чаңынын хроникасы';

  @override
  String get affederimHerkesHataYapar => 'Кечиресиз, ар бир адам ката кетирет';

  @override
  String get topluBildirimGonder => 'МАССАЛЫК БИЛДИРҮҮ ЖӨНӨТҮҮ';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'профиль_сүрөт_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Сырдуу арал: Биринчи кадам';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Билдирүүгө уруксат берилди!';

  @override
  String get magarayaSaklan => 'үңкүргө жашын';

  @override
  String get arabic1 => 'арабча';

  @override
  String get kitapOkurArastirmaYaparim => 'Мен китеп окуйм, изилдөө жүргүзөм.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Монеталар / Глава';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(көрүү) Көрүүлөр';
  }

  @override
  String get earnedcoins => 'earnedCoins';

  @override
  String get birHikayeninDetaySayfasinda => 'Окуянын чоо-жайынын бетинде';

  @override
  String get arkadaslarimlaVakitGeciririm =>
      'Мен досторум менен убакыт өткөрөм';

  @override
  String get geriBildirimlerIletisim => 'Пикир жана байланыш';

  @override
  String get aylikAbonelikUcretiCodex => 'Ай сайын жазылуу акысы (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Жаппай эскертме жок кылуу катасы (айрымдары мурунтан эле жок кылынган болушу мүмкүн): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'баскычын чыкылдатуу менен жаңы окуя түзө аласыз. Окуяңызга аталышты, мукаба сүрөтүн, категорияны, тэгдерди жана каармандын маалыматын кошуңуз. Анда';

  @override
  String get satinAlmalarGeriYukleniyor =>
      'Сатып алуулар калыбына келтирилүүдө...';

  @override
  String get bolumlerHalinde => 'бөлүмдөрүндө';

  @override
  String get okumaEkranininAltKismindaki =>
      'Окуу экранынын ылдый жагындагы комментарий белгисин чыкылдатуу менен эпизод боюнча комментарий бере аласыз. Сиз ошондой эле тексттеги абзацты тандап, ошол бөлүмгө түз комментарий калтырсаңыз болот.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Колдонуучунун профилин синхрондоштуруу катасы: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Унчукпай синхрондоштуруу статистикасы катасы: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Апталык лидер тактасы';

  @override
  String get toplamBegeni => 'Жалпы жактыруулар';

  @override
  String get okuyucuSeviyeGruplariRpg =>
      'ОКУРМАНДЫН ДЕҢгээлиндеги ТОПТОР (RPG)';

  @override
  String get ingilizceEn => 'Англисче (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'Дүйнөнү өзгөрткөн ойлоп табуу менен';

  @override
  String get mutluDonus => 'Бактылуу кайтуу';

  @override
  String get terkSayisi => 'Окууну таштап кеткендердин саны';

  @override
  String get karanlikSular => 'Dark Waters';

  @override
  String get studyoMikseri => 'Studio Mixer';

  @override
  String get golgeSehir => 'Shadow City';

  @override
  String get hikayeBasariylaYayinlandi => 'Окуя ийгиликтүү жарыяланды!';

  @override
  String get zirveOdakClimax => 'SUMMIT FOCUS (CLIMAX)';

  @override
  String get okumayaHazirMisin => 'Сиз окууга даярсызбы?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Окуяңызды жазып же түзөтө турган авторлоруңузду кошуңуз.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Колдонуучунун атын өзгөртүүгө чектөө коюлган. $days кийин сиз жаңы ат тандай аласыз.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'болдум]! Сиз кайсы каармансыз? #Кодекс';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Ааламдын эң акыркы четинде турганымда, артымды карай турган эч нерсе калбады.';

  @override
  String get kitaplar => 'КИТЕПТЕР';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Колдонуучунун профили кэштелген: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin – бул колдонмодогу виртуалдык валюта. Төмөнкү жолдор менен акча тапсаңыз болот:\\n\\n• Күнүмдүк кирүү\\n• Окуяларды окуу\\n• Пикир калтыруу\\n• Жетишкендиктин бейджиктерин алуу\\n• Лидер тактасында жогорку орунду ээлөө\\n\\nОшондой эле Монета дүкөнү\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Сиз сүрөтчөнү чыкылдатуу менен авторго тыйын жөнөтө аласыз. Бул авторду колдоонун эң сонун жолу.';

  @override
  String get tumVerileriToplarim => 'Мен бардык маалыматтарды чогултам';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Дал ушул окуу табити окшош башка окурмандар менен дал келүүгө мүмкүндүк берген социалдык функция. Сиз Tinder сыяктуу серпүү интерфейси менен башка колдонуучуларды жактырсаңыз же өткөрө аласыз. Эгерде өз ара лайк бар болсо, сиз дал келесиз жана сиз түз маекти баштасаңыз болот. Сиз каалаган жанр жана тил критерийлерин чыпка орнотуулары менен белгилей аласыз.';

  @override
  String get populer => 'POPULAR';

  @override
  String get dunya => 'дүйнө';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Сиз азырынча окурмандын чечимин кошо элексиз.\\nСиз эң көп дегенде 2 башка жолду кошо аласыз.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'AudioPlayer түзүлбөй койду: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Жазылуу Google Play аркылуу башкарылат. Жарамдуулук мөөнөтү аяктаганга 24 саат калганда жокко чыгарылбаса, ал автоматтык түрдө жаңыланат.';

  @override
  String get buyu => 'сыйкыр';

  @override
  String get yuksekOnemliBildirimler => 'Жогорку маанилүү эскертмелер';

  @override
  String get isimsiz => 'Аталышы жок';

  @override
  String get belcika => 'Бельгия';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Баалар ийгиликтүү жаңыртылды! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Электрондук почтаны жөнөтүңүз. Bitte überprüfen Sie Ihren Posteingang (жана Spam-Ordner) жана Шилтемени басыңыз.';

  @override
  String get degradeRengiSecin => 'Градиент түсүн тандаңыз';

  @override
  String get yazardanOzel => '📖 Автордон атайын';

  @override
  String get ozelLinkUrlHttps => 'Ыңгайлаштырылган шилтеме URL (https://...)';

  @override
  String get etiketler => 'ТАГЛАР';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Тутум оңдолду: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Мен дароо чара көрөм';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Окуя издөө катасы: $e';
  }

  @override
  String get bildirim => 'билдирүү';

  @override
  String get hayattaEnOnemliDegerin =>
      'Жашоодогу эң негизги баалуулугуң кайсы?';

  @override
  String get buBolumSadeceYazarin =>
      'Бул бөлүм автордун жазылуучуларына гана таандык. Аны окуу үчүн авторго жазылышыңыз керек.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] комментарийге жооп берди: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'жазуучуга тыйын жөнөтүү үчүн окуу экранындагы сөлөкөт. Бул\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'Электрондук почта азырынча ырастала элек. Сураныч, почтаңыздагы шилтемени басыңыз.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Бөгөттөгөн колдонуучуларды тизмектеп, башкарыңыз.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Мен андан көзүмдү ала албадым. Жамгырда экөөбүз эле болуп, убакыт токтоп калгандай болду.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio - бул сиздин окуяңызды аудио менен жаздырууга мүмкүндүк берген профессионалдуу курал. Сиз аудио жаздыра аласыз, аны тындыра аласыз, маркерлерди кошсоңуз, ылдамдыкты тууралап, жаздырууну өзгөртө аласыз. Жазылган үндөрдү аңгемеңиздин бөлүктөрүнө үн баяны катары кошууга болот.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Калыбына келтирүү электрондук почтасы жөнөтүлбөй калды:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Ката: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'Бүттү!';

  @override
  String get instagramKullaniciAdi => 'Instagram колдонуучу аты';

  @override
  String get reenviarEmailDeVerificaco =>
      'Reenviar электрондук почтасы да текшерүү';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Фондо алынган билдирүү: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Чат түзүү катасы: Колдонуучунун дайындары табылган жок';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- туулган күнү=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Жөн гана Аудио плагин табылган жок: $e';
  }

  @override
  String get profildekiKanalAdi => 'Профилдеги каналдын аталышы';

  @override
  String get yonet => 'Башкаруу';

  @override
  String get yazarAdiVeyaKullanici =>
      'Автордун атын же колдонуучу атын киргизиңиз';

  @override
  String get hikayeAyarlariMetaVerileri =>
      'Окуянын жөндөөлөрү жана метадайындар';

  @override
  String get toplulukGundemi => 'Коомчулуктун күн тартиби';

  @override
  String get userProfileSynced1 => '✅ Колдонуучунун профили шайкештештирилди';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Аргумент издөө катасы: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Эгер окуяңыз толук болсо, бул параметрди күйгүзүңүз.';

  @override
  String countKullanici(int count, String pct) {
    return '$count колдонуучулар (%$count)';
  }

  @override
  String get caylak => 'жаңы оюнчу';

  @override
  String get baslangicSecildiIlerletip => 'Тандалган баштоо. алдын ала';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Сиз ырастагандан кийин, көрсөтүлгөн сумма капчыгыңыздан алынып салынат. Сиздин колдооңуз авторго түз жетет!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Музыка кызматы жеткиликсиз - өткөрүп жиберилди.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Киргизүү файлы табылган жок: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Сизде мурунтан эле канал бар. Сиз бир гана канал түзө аласыз.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ ЭҢ АКТИВДҮҮ КОЛДОНУУЧУЛАР ЖАНА ОКУУ УБАКЫТЫ';

  @override
  String get toplamBolum => 'ЖАЛПЫ БӨЛҮМ';

  @override
  String get emailAdresineBirDogrulama =>
      'Биз электрондук почтага текшерүү шилтемесин жөнөттүк. Сураныч, почтаңызды (жана спам) текшерип, шилтемени басыңыз.';

  @override
  String get isiHaritasi => 'Жылуулук картасы';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'Интерактивдүү аңгемелерде окурмандар окуянын жүрүшүн тандоосу менен аныкташат.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Авторлор алардын кулпуланган бөлүмдөрүндөгү монеталардын кирешесинин бир бөлүгүн реалдуу акчага айландыра алышат. Капчыгыңыздын экранынан дүң кирешеңизди, салыктык чегерүүлөрдү жана таза кирешени көрө аласыз. Сиз минималдуу суммага жеткенде алуу өтүнүчүн түзө аласыз.';

  @override
  String get favoriRepligimOldu => 'Бул менин сүйүктүү линиясы болуп калды';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Жарыя тексти ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Монеталар';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Миңдеген оригиналдуу окуяларды окуп, өз дүйнөңүздү жазыңыз жана окурмандардын чоң коомчулугу менен баарлашыңыз.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutesmin мурун';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Ката колдонуучу профили: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Сиз коркунучка туш болгондо биринчи реакцияңыз кандай?';

  @override
  String get maincharacters => 'негизги каармандар';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ ШААР ЖАНА ӨЛКӨ БОЮНЧА БӨЛҮШҮ';

  @override
  String get deniseFrancais => 'Дениз (Франча)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Бардык административдик инструменттер, анын ичинде статистика, сатуулар, акчаны алып салуу өтүнүчтөрү, автордун ырастоолору, дүкөндүн маңдайкы жана тутум жөндөөлөрү.';

  @override
  String get kelimelerDiplomasiEnIyi => 'Сөздөр — дипломатия эң жакшы курал';

  @override
  String get barisGetirenBirLider => 'Тынчтыкка алып келген лидер катары';

  @override
  String get abonelikBasvurulari => 'Жазылуу колдонмолору';

  @override
  String get icerikBos => 'Мазмун бош...';

  @override
  String get silver => 'КҮМҮШ';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'колдонуучунун_профили_$userId';
  }

  @override
  String get finansalGelirPipeline => 'ФИНАНСЫЛЫК КИРЕШЕ ТУРУУ';

  @override
  String get emojiEkleHizliDokun => 'Быйтыкчаларды кошуу (тез басуу):';

  @override
  String get ortalamaBegeniHikaye => 'ОРТОЧО ЖАКШЫ / ОКУЯЛАР';

  @override
  String get murdum => '🌙 Өрүк';

  @override
  String get epostamiDogruladim => 'Мен электрондук почтамды ырастадым';

  @override
  String get buEserUcretsizdirGelir =>
      'Бул иш бекер. Киреше статистикасын көрүү үчүн, сиз жөндөөлөр панелинен продуктту премиум/төөлөшүңүз керек.';

  @override
  String unlockAllChaptersFor(Object price) {
    return '$price монеталар үчүн бардык бөлүмдөрдүн кулпусун ачасызбы? (20% арзандатуу!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'CompleteProfileScreen\'де колдонуучу эсептегичи алынбай калды: $e';
  }

  @override
  String get inceleniyor => 'КАРАЛУУДА';

  @override
  String get premiumUyeliginizAktif => 'Премиум мүчөлүгүңүз активдүү!';

  @override
  String get enPopuler => 'Эң популярдуу';

  @override
  String get ispremium => 'isPremium';

  @override
  String get bizeUlasin => 'Биз менен байланышыңыз';

  @override
  String get sesiTakipEt => 'үндү ээрчи';

  @override
  String get startingCharacterSession => '🤖 Каарман сеансы башталды...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Профилди жүктөө катасы: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Колдонмодогу билдирүүлөр аркылуу башка колдонуучулар менен жекеме-жеке баарлаша аласыз. Сиз ошондой эле жамааттык каналдарга кошулуу менен топтук чаттарга катыша аласыз. Каналдар белгилүү темалардын тегерегинде уюштурулган.';

  @override
  String get yeniKesifler => '✨ Жаңы ачылыштар';

  @override
  String get okumaAlaniGenisligi => 'Окуу аянтынын туурасы';

  @override
  String kesfetHatasiE(Object e) {
    return 'Ката табуу: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Лидер тактасы авторлордун рейтингин ар кандай көрсөткүчтөр боюнча берет:\\n\\n• Сөздөрдүн саны\\n• Чыгармалардын саны\\n• Окулгандардын саны\\n• Бөлүмдөрдүн саны\\n• Карап чыгуу упайлары\\n• Жорумдардын саны\\n• Жазылгандардын саны\\n\\nАр түрдүү көрсөткүчтөрдү тандоо менен чыпкалай аласыз. Алдыңкы 3 колдонуучу атайын подиумда көрсөтүлөт.';

  @override
  String get bolumBasinaUcret => 'Эпизоддун баасы';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays күн мурун';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Codex Coin менен колдоочу болуңуз';
  }

  @override
  String get codexTarziYorumlar => 'Codex Style Comments';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Эскертүү: Тармактуу окуяларды жазуу олуттуу көңүл бурууну жана пландаштырууну талап кылат. Бул абдан татаал түр. Тажрыйбалуу жазуучуларга гана сунушталат.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Окуу экранындагы куралдар тилкесиндеги динамиктин сөлөкөтүн чыкылдатуу менен үн чыгарып окуу режимин күйгүзсөңүз болот. Колдонмо бөлүмдү сизге үн чыгарып окуйт. Сиз окуу ылдамдыгын жана көлөмүн тууралай аласыз. Прогрессиңиз автоматтык түрдө сакталат.';

  @override
  String get kategoriOlustur => 'Категория түзүү';

  @override
  String get premiumexpirydate => 'premiumExpiryDate';

  @override
  String get premiumSubscriptionProductNot =>
      'Премиум жазылуу продукт табылган жок';

  @override
  String get buOzellikSuAn =>
      'Бул функция учурда администратор тарабынан өчүрүлгөн.';

  @override
  String get premiumBenefits => 'Premium артыкчылыктары';

  @override
  String get katiliSimdiAnladim => 'Мен өлтүргөндү азыр түшүндүм';

  @override
  String get gemiSeniFarkEtti =>
      'Кеме сени байкады! Сиз үй-бүлөңүз менен, үйүңүз менен аман-эсен кошулдуңуз.';

  @override
  String get onceki => 'Мурунку';

  @override
  String get satirAraligi => 'Сап аралыгы';

  @override
  String get str0Bolum => '] ?? 0 Бөлүм';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Сиз баскычты чыкылдатуу менен колдонуучу атыңызды, өмүр баяныңызды, профилиңизди жана мукаба сүрөтүңүздү жаңырта аласыз.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Баштоо катасы: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Сатып алуулар калыбына келтирилген жок: $e';
  }

  @override
  String get guncellendi => 'Жаңыртылган';

  @override
  String get ozetBlurb => 'КЫСКАЧА / БУЛ';

  @override
  String get henuzAktifVeyaKayitli =>
      'Азырынча активдүү же катталган кулактандыруулар жок';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI окуя каармандары менен AI-кубаттуу баарлашууга мүмкүнчүлүк берет. AI модели түз түзмөгүңүздө иштейт (Codex AI 2B), интернетти талап кылбайт жана маалыматыңыз түзмөгүңүздөн кетпейт. Окуянын чоо-жайы барагынан каармандын чатына кире аласыз.';

  @override
  String get gencKizEdebiyati => 'Жаш кыздар адабияты';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Аудио бөлүмү: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'Баарын көрүү >';

  @override
  String get bilgiler => 'МААЛЫМАТ';

  @override
  String get aksam => 'кечинде';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Сырсөздү калыбына келтирүү шилтемесин алуу үчүн электрондук почтаңыздын дарегин киргизиңиз.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Бөлүмдөр ($count.length)';
  }

  @override
  String get bilinmiyor => 'Белгисиз';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Окурмандарыңызды, өз ара аракеттенишиңизди жана окуяңыздын өсүү диаграммасын карап көрүңүз.';

  @override
  String get kaydirarakHikayeKesfet => 'Окуяларды серпүү аркылуу табыңыз';

  @override
  String get dil => 'ТИЛ *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Аудио орнотуу катасы: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Эстетикалык окуу темалары';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] өзүнүн постуна комментарий калтырды: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'Адабияттын жана кыялдын санариптик дүйнөсү';

  @override
  String get vitrinIcerik => 'КӨРСӨТҮҮ ЖАНА МАЗМУНУ';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Аудио эпизод: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'БАШКАРУУ МЕНЮСУ';

  @override
  String get ozelKoleksiyonlar => 'Атайын жыйнактар';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Тегди териңиз жана киргизиңиз';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Бейджикти баштапкы абалга келтирүү катасы: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Жаңы бөлүм!';
  }

  @override
  String get characterThoughts => 'КААРМАНДЫН ОЙЛОРУ';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. ГЛАВА';
  }

  @override
  String hataOlustu(String error) {
    return 'Ката кетти: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Талкуу - Кодекс';
  }

  @override
  String get fiyatUsd => 'Баасы (\$ USD)';

  @override
  String get gunBatimi => 'күн батышы';

  @override
  String get netKazanc => 'Таза киреше';

  @override
  String get onceAnalizEderim => 'Мен биринчи анализ жасайм';

  @override
  String get kapiCalma => 'Эшик тыкылдатуу';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Бардык эшиктер жабылганда, терезелерден жылдыздар жаркырай баштады.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Жашы 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Балансыңызга көз салып, төлөм сурамдарыңызды башкарыңыз.';

  @override
  String get kapagiDegistir => 'Капкакты алмаштырыңыз';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Apple кирүү катасы: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Толук профилди сактоодо ката кетти: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [ДИАГНОСТИКАЛЫК] ProfileCheckWrapper -> Кайтарылып жаткан AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'Абоненттер үчүн өзгөчө артыкчылыктар:';

  @override
  String get cinsiyetDagilimi => 'ГЕНДЕРДИК БӨЛҮШҮ';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Комментарийлерде жана профилде жаркырап турган атайын Босс төш белгиси';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Оюнчунун катасы: $e';
  }

  @override
  String get youCanCreateReading =>
      'Профилиңизден же Изилдөө бөлүмүнөн окуу тизмелерин түзө аласыз. Башка колдонуучулар менен бөлүшүү үчүн тематикалык коллекцияларды түзүңүз (мис.,';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Редакторду жүктөө катасы: $e';
  }

  @override
  String get yazarStudyosu => 'Жазуучу студия';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Дайындарыңыз кандайча иштетилет.';

  @override
  String get yoneticiPaneliCodex => 'Админ панели - Codex';

  @override
  String get aliciBulunamadi => 'Сатып алуучу табылган жок';

  @override
  String get buHikayeyiVeDiger =>
      'Бул окуяны жана башка бөлүмдөрдү окуу үчүн Codex аккаунтуңузга кириңиз.';

  @override
  String get hikayeSayfasindaki => '👑 Окуя баракчасында';

  @override
  String get epostaniziDogrulayin => 'Электрондук почтаңызды текшериңиз';

  @override
  String get yanitAlinamadi => 'Жооп алынган жок.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Бөлүшүү катасы: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Жазылуу жөндөөлөрүн башкарыңыз';

  @override
  String bolumI1(Object i) {
    return 'Бөлүм $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Чат кыймылдаткычы иштебей калды. Сураныч, колдонмону жаап жана ачуу менен кайра аракет кылыңыз.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium ай сайын жазылуу менен төмөнкү артыкчылыктарды камсыз кылат:\\n\\n• Жарнамасыз тажрыйба\\n• Ай сайын 45 Codex тыйыны\\n• Профилиңиздеги жана жорумдарыңыздагы атайын премиум бейджик\\n\\nЖазылуу Google Play аркылуу башкарылат.';

  @override
  String get emailDeVerificacoReenviado =>
      'Электрондук почтаны кайра жөнөтүү. Verfique sua caixa de entrada.';

  @override
  String get francais => 'frençais';

  @override
  String get yetersizCodexCoinBakiyesi => 'Codex Coin балансы жетишсиз.';

  @override
  String get bolumdekiDigerOkurlar => 'Бөлүмдөгү башка окурмандар';

  @override
  String get kategorisiz => 'Uncategorized';

  @override
  String get yasGruplari => 'ЖАШ ТОПТОРУ';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Ай сайын жазылуу акысы (Codex Coin):';

  @override
  String get isaret => 'белги';

  @override
  String get parazitFiltresi => 'Noise Filter';

  @override
  String paragrafIndex1(int index) {
    return '№$index абзац';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 Тең салмактуу агым';

  @override
  String get okumaEkranindaBirMetin =>
      'Окуу экранында тексттин бир бөлүгүн узакка басып, анан тандаңыз';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Окуянын чоо-жайы барагындагы жүктөп алуу баскычын чыкылдатуу менен окуяны түзмөгүңүзгө сактай аласыз. Жүктөлүп алынган окуяларды интернет байланышысыз окуса болот. Жүктөлгөн окуялардын бардыгына Китепкана > Жүктөөлөр өтмөгүнөн кире аласыз.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Агымга көз салуу катасы: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Мен кырдаалды талдап, анын себебин түшүнүүгө аракет кылам';

  @override
  String get ilkYorumuSenYaz => 'Биринчи болуп комментарий бериңиз! ✨';

  @override
  String get erisimi => 'мүмкүндүк алуу';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Auth статусун текшерүү катасы: $e';
  }

  @override
  String get eBasin => 'басыңыз.';

  @override
  String get kaydetVeUygula => 'САКТАП ЖАНА КОЛДОНУУ';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Комментарий';
  }

  @override
  String get biyografiHakkimda => 'Биография / Мен жөнүндө';

  @override
  String get kararlilikVeGuc => 'Чечкиндүүлүк жана күч';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Окуяны алгачкы этапта колдоп, өзгөчө артыкчылыктарга ээ болуңуз!';

  @override
  String get characteranalysis => 'мүнөздү анализдөө';

  @override
  String get edebiEstetikYaziTipleri => 'Адабий жана эстетикалык шрифттер';

  @override
  String paragraphsidxviews(Object idx) {
    return 'абзацтар.$idx.көз караштар';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) Мүнөт / Колдонуучу';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 Испанча (Испанол)';

  @override
  String get pasif => 'ПАССИВ';

  @override
  String get studyodanCik => 'Студиядан чыгасызбы?';

  @override
  String get hedefKitleyiSecin => 'Максаттуу аудиторияны тандаңыз';

  @override
  String get yuzlesirimDogrudanKonusurum => 'Мен каршымын, түз сүйлөйм';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.length Натыйжа)';
  }

  @override
  String get takipEdiliyor => 'КАРУУДА';

  @override
  String get premiumAvantajlari => 'Premium артыкчылыктары';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Биз белгилеген жерлерге тийип дароо жазып баштасаңыз болот!';

  @override
  String get isminiSuAnGeri => 'Атыңызды азыр эле кайтарып алсаңыз болот.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(лайк) Жакты';
  }

  @override
  String get henuzYeniBirAktivite => 'Азырынча жаңы иш-чаралар жок.';

  @override
  String get str3544Yas => '35 - 44 Жаштар';

  @override
  String get francais1 => '🇫🇷Fransais';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Бөлүмдөрдү үзгүлтүксүз жарыялоо жана окурмандарыңыздын комментарийлерине жооп берүү окуяңыздын ачылышын 60% га жогорулатат.';

  @override
  String get gecersizDugum => 'Жараксыз түйүн!';

  @override
  String get okuyucuSayfasi => 'Окурман бети';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Кэшти тазалоо Бардык ката: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Категориянын атын өзгөртүү';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'Текшерүү электрондук почтасын кайра жөнөтүү';

  @override
  String get authorispremium => 'authorIsPremium';

  @override
  String get llBeDirectedTo => 'Монета дүкөнүнө багытталат.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Администратор панели системалык администраторлор үчүн гана жеткиликтүү. Бул баракка кирүүгө уруксатыңыз жок.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Колдонуучунун билдирүүлөрүн алуу катасы: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 жыл мурун';
  }

  @override
  String get paragraphindex => 'paragraphIndex';

  @override
  String get yeniPaketEkle => 'Жаңы пакет кошуу';

  @override
  String get coin => 'Монета';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Окуялардын эң таасирдүү цитаталарды жана аудио трейлерлерин ролик форматында көрүңүз жана угуңуз.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName жаңы окуяны жарыялады: $authorName';
  }

  @override
  String get buycoins => 'сатып алууМонеталар';

  @override
  String get henriFrancais => 'Анри (Français)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Системаны башкаруу жана башкаруу станциясы';

  @override
  String get hikayeBulunamadi => 'Окуя табылган жок.';

  @override
  String get italyancaIt => 'Италиялык (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Киреше боюнча кеңеш: Сиздин конвертацияңыз $conversionRate.toStringAsFixed(1)%! Таза кирешени дээрлик 60% га жогорулатуу үчүн бөлүмдүн баасын 5тен 8 тыйынга чейин тууралоону карап көрүңүз.';
  }

  @override
  String get karakterAdiYazipEnter => 'Символдун атын териңиз жана Enter';

  @override
  String get arapca => '🇸🇦 Арабча (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Бардык бөлүмдөрдү $price тыйындар менен ачкыңыз келеби? (20% арзандатуу!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Жазуу студиясы - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Сырсөз түзүлбөй койду: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Монета / Бөлүм';
  }

  @override
  String get bildirimlerCodex => 'Эскертүүлөр - Codex';

  @override
  String get okumaModuTercihi => 'ОКУУ РЕЖИМИНИН АРТЫКЧЫЛЫГЫ';

  @override
  String get ilkBolumeTiklaVe =>
      'Биринчи бөлүмдү басып, окуяңызды айтып баштаңыз.';

  @override
  String get istatistik => 'СТАТИСТИКА';

  @override
  String get suresiDoldu => 'МӨӨНӨТҮ БҮТКӨН';

  @override
  String get epostaGonder => 'Email жөнөтүү';

  @override
  String get newProfileFrameUnlocked => 'Жаңы профилдин алкагы кулпусу ачылды!';

  @override
  String get coinMagazasiCodex => 'Монета дүкөнү - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length коллекцияга кошулду';
  }

  @override
  String get sistemDuyurusu => 'Системанын жарыясы';

  @override
  String get hikayeOzeti => 'ОКУЯНЫН КЫСКАЧА';

  @override
  String get spirituel => 'рухий';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Codex монеталары ай сайын эсебиңизге автоматтык түрдө кошулуп турат.';

  @override
  String get henuzCody => 'Коди дагы';

  @override
  String get sagUstMenudekiCekmece =>
      'Жогорку оң жактагы менюдагы тартма менюдан';

  @override
  String get oGeceSokakLambalari =>
      'Ошол түнү көчө жарыктары өчкөн эмес. Бирок караңгылык мурдагыдан да курч болду. Мени эмне күтүп турганын билбедим...';

  @override
  String get ingilizceEnglish => '🇬🇧 Англисче';

  @override
  String get goToProfileSettings1 =>
      'Каттоо эсебиңизди биротоло жок кылуу үчүн Профиль > Орнотуулар > Каттоо эсебин башкаруу бөлүмүнө өтүңүз. Сырсөздү текшерүү талап кылынат. Бул аракетти артка кайтаруу мүмкүн эмес жана бардык окуяларыңыз, жорумдарыңыз жана дайындарыңыз биротоло жок кылынат.';

  @override
  String get birDildeYazinTek =>
      'Бир тилде жазыңыз жана ал бир чыкылдатуу менен бардык тилдерге автоматтык түрдө которулат.';

  @override
  String get yourPremiumMembershipIs => 'Премиум мүчөлүгүңүз активдүү!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIC] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Профиль сүрөтүн тандоо катасы: $e';
  }

  @override
  String get editorunSeckileri => 'Редактордун тандоолору';

  @override
  String get begeniOrani => 'Like Rate';

  @override
  String get someChaptersInOriginal =>
      'Түпнуска сериялардын окуяларынын кээ бир бөлүмдөрү кулпуланган болушу мүмкүн. Монеталарды сарптоо менен алардын кулпусун ача аласыз. Кулпуланган бөлүмдү таптаганыңызда, керектүү тыйындын суммасы көрсөтүлөт. Эгер жок болсо';

  @override
  String get kaderiniSec => 'ТАГДЫРЫҢЫЗДЫ ТАНДАЙТ';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Эскертме сактоо катасы: $e';
  }

  @override
  String get yazarBulunamadi => 'Автор табылган жок.';

  @override
  String get diplomatikBirSekildeCozum =>
      'Мен дипломатиялык жол менен чечим табам';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Колдонуучу профилинин синхрондоштуруу катасы: $e';
  }

  @override
  String get hizliEmojiEkle => 'Ыкчам быйтыкчаларды кошуу:';

  @override
  String get latestversion => 'акыркы версия';

  @override
  String get buKanalUygulamaIci => 'Бул канал колдонмодогу эскертүүлөр үчүн.';

  @override
  String get kilicDogrudanVeGuclu => 'Кылыч - түз жана күчтүү';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Колдонуучунун профилин жүктөө катасы: $e';
  }

  @override
  String get suresiz => 'Чексиз';

  @override
  String get duyurular => 'ЖАРЫЯЛАР';

  @override
  String get bilinmeyenYazar => 'Белгисиз автор';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Профилиңиздин барагынан же Изилдөө бөлүмүнөн окуу тизмелерин түзө аласыз. Сиз тематикалык тизмелерди даярдап, аларды башка колдонуучулар менен бөлүшө аласыз (мис.';

  @override
  String get gizliSehir => 'Жашыруун шаар';

  @override
  String get toUpdateYourUsername =>
      'колдонуучу атыңызды, био, профиль сүрөтүңүздү жана мукаба сүрөтүңүздү жаңыртуу үчүн.';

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
      'Бак-дарактардан чыккан кызык үндөр сени коркутат. Эмне кыласың?';

  @override
  String get kesfetCodex => 'Discover - Codex';

  @override
  String get cevriliyor => 'Которулууда...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Монеталар';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Баасы ($currencySym)';
  }

  @override
  String get grossCoins => 'гросс монеталар';

  @override
  String get linkDeRedefinicoEnviado =>
      'Электрондук почта үчүн шилтемени кайра аныктоо. Тастыктоо же спам.';

  @override
  String get sevdikleriyleHuzurluBirYasamla => 'Жакындар менен тынч жашоо';

  @override
  String get immersifKaydirma => 'Immersive Shift';

  @override
  String get platformPayi30 => 'Платформанын үлүшү (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.биринчи көрүнүшү: $l10n';
  }

  @override
  String get issizSahil => 'Ээн жээк';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'профиль_сүрөт_$currentUserId';
  }

  @override
  String get kagit => '📄 Кагаз';

  @override
  String get ozetHizliAksiyon => 'Кыскача маалымат жана тез аракет';

  @override
  String get profilEkraninizda => 'Профилиңиздин экранында';

  @override
  String get enCokBegeniAlan => 'ЭҢ ЖАКШЫ АВТОРЛОР';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Жапырт билдирүү';

  @override
  String get ask => '#сүйүү';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Башкаруу - Codex';
  }

  @override
  String get silindi => ']!) (Жок кылынды)';

  @override
  String get etkilesim => 'АРА АКЦИЯ';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Discover - Codex';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Сизде жарыяланган окуя жок. Коди да өз алдынча';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'баскычын колдонуу менен каалаган авторду чакыра аласыз.';

  @override
  String get platformOzeti => 'ПЛАТФОРМА КЫСКАЧА';

  @override
  String get sessizOkumaOdasiSilent => 'Тынч окуу залы (Тынч зал)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Салам, мен $characterName. Бул менин үнүм.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Профил > Орнотуулар > Тил бөлүмүндө түрк, англис же башка колдоого алынган тилдердин ортосунда колдонмо тилин өзгөртө аласыз.';

  @override
  String get kesifAkisi => 'Discovery Stream';

  @override
  String get str14GunlukOkumaGrafigi => '14 күндүк окуу диаграммасы';

  @override
  String get marsGunlukleri => 'Марс хроникасы';

  @override
  String get ruscaRu => 'Орусча (RU)';

  @override
  String get str2534Yas => '25 - 34 Жаштар';

  @override
  String get sikSorulanSorular => 'Көп берилүүчү суроолор';

  @override
  String get sicakKumlarVeUcsuz =>
      'Жылуу кумдар жана чексиз деңиз... Горизонтто бир силуэт бар.';

  @override
  String get toplamOkunma => 'Жалпы окуулар';

  @override
  String genderprofiledata(Object profileData) {
    return '- жынысы=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Авторго жазылуу үчүн Codex мобилдик тиркемеси аркылуу жазылыңыз.';

  @override
  String get tiktokKullaniciAdi => 'TikTok колдонуучу аты';

  @override
  String get kapali => 'Жабык';

  @override
  String get kapakResmiIcin169 =>
      'Мукаба сүрөтү үчүн 16:9 катышы (Кең экран) (Мис: 1920x1080px) менен жогорку чечилиштеги сүрөттү тандоо сунушталат.';

  @override
  String get emelKadin => 'Эмел (аял)';

  @override
  String get esyazar => 'Co-Author';

  @override
  String get profilepic => 'profilePic';

  @override
  String failedToUpdateUser(Object e) {
    return 'CompleteProfileScreen ичиндеги колдонуучу эсептегичи жаңыртылган жок: $e';
  }

  @override
  String get onYourProfileScreen => 'Профилиңиздин экранында таптаңыз';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Агым боюнча сунуш: %$completionRate окурмандар китепти аягына чейин окушат. Сиз биринчи бөлүмдөрдө cliffhanger (кызыкчылык элементи) чендерин күчөтө аласыз.';
  }

  @override
  String get yeniEklenenler => 'Жаңы кошулган';

  @override
  String get insiraSeuEmailPara =>
      'Insira seu e-mail үчүн шилтемени кайра аныктоо.';

  @override
  String get authorsCanConvertA =>
      'Авторлор алардын кулпуланган бөлүмдөрүндөгү монетадан түшкөн кирешенин үлүшүн реалдуу акчага айландыра алышат. Капчыгыңыздын экранында сиз дүң кирешеңизди, салык чегерүүлөрүн жана таза кирешени көрө аласыз. Минималдуу босогого жеткенден кийин, акчаны алуу өтүнүчүн тапшыра аласыз.';

  @override
  String get enCokYorumAlan => 'КӨП КОММЕНТАРИЙ АЙТКАН АВТОРЛОР';

  @override
  String get abonelik => 'ЖАЗЫЛУУ';

  @override
  String get tekrarGonderSecondss => 'Кайра жөнөтүү (секунд)';

  @override
  String get appleAppStoreGuvenli =>
      'Apple App Store коопсуз төлөмү (StoreKit)';

  @override
  String get cince => '🇨🇳 кытайча (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Куттуктайбыз! Сиз $widget.storyTitle расмий периште инвестору болуп калдыңыз!';
  }

  @override
  String get okumakIcinGirisYapin => 'Окуу үчүн кириңиз';

  @override
  String get yayindanAl => 'алуу';

  @override
  String get oglu => 'уулу';

  @override
  String get stratejikOyunlarOynarim => 'Мен стратегиялык оюндарды ойнойм';

  @override
  String tokenHatasiE(Object e) {
    return 'Токен катасы: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Ар бир каарман үчүн башка үнүн тандаңыз. TTS окуу учурунда диалогдор жупташкан үн менен автоматтык түрдө окулат.';

  @override
  String get kizi => 'кызы';

  @override
  String get hazirDegradeTemalari => 'Даяр градиент темалары';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.length абзац';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Китепкананын иштөө катасы: $e';
  }

  @override
  String get ayarlarCodex => 'Орнотуулар - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Көбөйтүү аркылуу таза кирешеңизди 60% га көбөйтүңүз';

  @override
  String get telifSecin => 'Автордук укукту тандаңыз';

  @override
  String get anaKategori => 'Негизги категория';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Мисал: жаңы эпизоддорго 1 жума эрте жетүү, каармандын атын коюу укугу...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Алмашуу курсун алуу катасы: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Платформа катасы (музыка): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: инициализациялоо 15 секунддан кийин бүттү';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Опцияны колдонуңуз. Сиз бөгөттөгөн колдонуучуларды Жөндөөлөр > Бөгөттөлгөн колдонуучулардан башкарса болот.';

  @override
  String get okunmaOrani => 'Окуу баасы';

  @override
  String get brutKazanc => 'Жалпы киреше';

  @override
  String get amerikaBirlesikDevletleri => 'Америка Кошмо Штаттары';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Колдонуучу атыңызды 2 жума сайын өзгөртө аласыз. 2 жуманын ичинде эски атыңызды кайра ала аласыз.';

  @override
  String get cormorantGaramond => 'Корморант Гарамонд';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Кабарлоо кызматынын катасы: $e';
  }

  @override
  String get epostaBasariylaDogrulandi =>
      'Электрондук почта ийгиликтүү ырасталды!';

  @override
  String get kufur2 => 'ант берүү2';

  @override
  String get telifHakki => 'Автордук укук';

  @override
  String get konumSehir => 'Жайгашкан жери / Шаар';

  @override
  String get gorselYuklenemedi => 'Сүрөт жүктөлбөй койду';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Азырынча эч кандай эпизод чыгарылган же жазылган эмес';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: текшерүү талаптары аткарылбай калды же күтүлбөй калды: $e';
  }

  @override
  String get tartismalarCodex => 'Талкуулар - Codex';

  @override
  String get yazarlikAraclari => 'ЖАЗУУ КУРАЛДАР';

  @override
  String get kapi => 'эшик';

  @override
  String get birArkadasinSeniHayal =>
      'Бир досум сени капа кылды. Эмне кылсаң да?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Окурмандын тандоосуна жараша 2 түрдүү аяктоо жазыңыз.';

  @override
  String get coinSales => 'Монета жана сатуу';

  @override
  String get ucretsizEser => 'Бекер иш';

  @override
  String hataOlustuE1(Object e) {
    return 'Ката кетти: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Кийинчерээк кайра көрүшкөнчө! 👋';

  @override
  String get iletisim => 'Байланыш';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Сүрөт жүктөө катасы: $e';
  }

  @override
  String get telifHakkiLisansi => 'Автордук укук лицензиясы';

  @override
  String get muzikBittiVeDurdu => 'Музыка бүтүп, токтоду.';

  @override
  String get altMenudeki => 'Субменюда';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Link zum Zurücksetzen электрондук почта аркылуу. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Белгисиз колдонуучу';

  @override
  String get seninleEtkilesimeGecti => 'сени менен баарлашкан';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'DATE: $formatDate(маалымат[';
  }

  @override
  String get str1317Yas => '13 - 17 жыл';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Сиз баскычты чыкылдатуу менен окуяны китепканаңызга кошо аласыз. Китепканаңыз эки бөлүктөн турат: Окуу тизмеси (сиз сактаган окуялар) жана Жүктөлүп алынгандар (сиз оффлайн окуу үчүн жүктөп алган окуялар).';

  @override
  String get paraCekmeTalepleri => 'Акча алуу өтүнүчтөрү';

  @override
  String get silver1 => 'Silver';

  @override
  String get basliksiz => 'АТАЛБАС';

  @override
  String get enCokBegenilenler => 'ЭҢ ЖАКШЫ';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Дүкөн катасы: $response.error';
  }

  @override
  String get tanitimlar => '🎬 Акциялар';

  @override
  String get ortakYazarAraEkle => 'Биргелешип авторлорду издөө жана кошуу';

  @override
  String get yazarlikStudyosu => 'Жазуу студиясы';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Мен кырдаалды дипломатиялык жол менен чечүүгө аракет кылам.';

  @override
  String get ozelLinkBasligi => 'Ыңгайлаштырылган шилтеме аталышы';

  @override
  String get okuyucuReaksiyonlariDuygu => 'ОКУРМАНДЫН РЕАКЦИЯСЫ (ЭМОЦИЯ)';

  @override
  String profileInitErrorE(Object e) {
    return 'Профилди баштоо катасы: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Демөөрчүлүк процесси аягына чыккан жок. Каражат жетишсиз болушу мүмкүн.';

  @override
  String get hikayeyiYayinla => 'Окуяны жарыялоо';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Токтотуу катасы: $e';
  }

  @override
  String get yazarTavsiyesi => 'Автордун сунушу';

  @override
  String get henuzBirOrtakYazar => 'Азырынча авторлоштор кошула элек.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Жазылуу App Store аркылуу башкарылат. Жарамдуулук мөөнөтү аяктаганга 24 саат калганда жокко чыгарылбаса, ал автоматтык түрдө жаңыланат.';

  @override
  String get maraton => 'марафон';

  @override
  String get characterdescription => 'characterDescription';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Каарман эски сепилге кириши керекпи же токойго качышы керекпи?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Биринчи билдирүүнү жөнөтүү менен сүйлөшүүнү баштаңыз!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Уктаар алдында укмуштуу сырдуу жана триллер окуялары';

  @override
  String get yayinlananHikayeler => 'Жарыяланган окуялар';

  @override
  String get newprofileimage => 'newProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Кадам $currentStep + 1/3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Опцияны колдонуңуз. Сиздин цитатаңыз окуянын мукабасы менен стилдүү визуал катары түзүлөт жана сиз аны социалдык медиада бөлүшө аласыз.';

  @override
  String get cokDilliDuyuruSistemi => 'Көп тилдүү кулактандыруу системасы';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Окуу тажрыйбаңызды кийинки деңгээлге көтөрүңүз';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Окуя • $stories (жолдоочулар) Жолдоочулар';
  }

  @override
  String get hizliAtlanan => '⚡ Ыкчам өткөрүп жиберүү';

  @override
  String get profilCodex => 'Профиль - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Эстетикалык окуу темалары жана пастел режимдери';

  @override
  String usernameprofiledata(Object profileData) {
    return '- колдонуучунун аты=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Жумуштун баасын орнотуулар';

  @override
  String get askinBinbirTonu => 'Сүйүүнүн миң өңү';

  @override
  String get fransizcaFr => 'Французча (FR)';

  @override
  String get kaldir => 'Алып салуу';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Көрсөтүү: $lang / 5';
  }

  @override
  String get premiumprovider => 'premiumProvider';

  @override
  String get secenekA => 'А варианты';

  @override
  String get incele => 'карап чыгуу';

  @override
  String get enviamosUmLinkDe =>
      'Электрондук почта аркылуу текшерүү шилтемеси. Verifique sua caixa de entrada (е макарон де спам) жана эч кандай шилтеме.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Талкуулар – бул коомчулуктун мүчөлөрү окуялар же жалпы темалар жөнүндө пост жаза турган форум аймагы. Сиз постторду түзүп, пикир калтырып, лайк басып, башкалардын постторуна кошула аласыз.';

  @override
  String get haftaninEnIyileri => 'ЖУМАНЫН МЫКТЫ';

  @override
  String get acikTema => 'Теманы ачуу';

  @override
  String get turkiye => 'Түркия';

  @override
  String get sesli => 'КАТУУ';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Сиз камалып калдым деп ойлодуңуз, бирок өзүңүздү өнүккөн жер астындагы шаарда таптыңыз...';

  @override
  String get ispremiumonly => 'isPremiumOnly';

  @override
  String get enAktifAksam => 'Эң активдүү: Кечинде';

  @override
  String get gezinmekIcinYonTuslari => 'Жебе баскычтары / Чабыттоо үчүн боштук';

  @override
  String get narrationBasariylaYuklendi => 'Баяндама ийгиликтүү жүктөлдү!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Сүрөт тандоо катасы: $e';
  }

  @override
  String get topluSistemMesaji1 => 'ЖАЛПЫ СИСТЕМАЛЫК БИЛДИРҮҮ';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'абзацтар.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'TimeTravel';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Конфигурациялоо угуу катасы: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Маркер кошулду: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [ДИАГНОСТИКАЛЫК] ProfileCheckWrapper -> Кайтуу жүктөө склад';

  @override
  String get kullaniciDilDagilimi => '🌐 КОЛДОНУУЧУ ТИЛИН БӨЛҮШҮ';

  @override
  String get hikayeninBirSonrakiBolumunde => 'Окуяда андан ары эмне болот?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Сиз автордук жазылуу системасына кошулуп, окурмандарыңыздан колдоо алуу үчүн арызыңызды тапшырсаңыз болот. Сиздин арыз администраторлор тарабынан каралат.';

  @override
  String get bagimsizCody => 'Көз карандысыз Коди';

  @override
  String konumHatasiE(Object e) {
    return 'Жайгашкан жер катасы: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Азырынча жылуулук картасы үчүн жарыяланган бөлүм жок.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Сырсөздү калыбына келтирүү шилтемеси электрондук почтага жөнөтүлдү. Кирүүчү кутуну жана спам папкаңызды текшериңиз.';

  @override
  String get yazmayaDevamEtmekIcin => 'Жазууну улантуу үчүн чыкылдатыңыз';

  @override
  String get yorumunuBegendi => 'комментарийиңиз жакты.';

  @override
  String get studyoAraclari => 'Studio Tools';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Караңгылык келе жатат, сен даяр болушуң керек.';

  @override
  String get turkce => '🇹🇷 түрк';

  @override
  String get yeniKoleksiyonOlustur => 'Жаңы коллекция түзүү';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Куттуктайбыз! Жоголгон кенчти токойдон таап, байып кеттиң.';

  @override
  String get yazarAbonesi => 'АВТОР ЖАЗЫЛУУЧУ';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Бөгөттөгөн колдонуучунун профилдик барагына жана менюдан өтүңүз';

  @override
  String get ozelLinkUrl => 'Ыңгайлаштырылган шилтеме URL';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Китепкана текшерүү катасы: $e';
  }

  @override
  String get str1Bolum1 => '1-бөлүк';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Firebase инициализацияланбай калды - Автордукту өткөрүп жиберүү';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] сиздин постуңуздан цитата келтирди: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'Ортомчу — баары бактылуу болсун';

  @override
  String get turkceAhmetemel => 'Түрк (Ахмет/Эмель)';

  @override
  String get codexKullanimKosullariVe =>
      'Codex колдонуу шарттары жана коомчулуктун көрсөтмөлөрү.';

  @override
  String get coinGelir => 'Монета жана киреше';

  @override
  String get devamEtmekIcinRecord => 'Улантуу үчүн жазыңыз.';

  @override
  String get hazirlaniyor => 'Даярланууда...';

  @override
  String get moderasyonBasvuru => 'МОДЕРАЦИЯ ЖАНА КОЛДОНУУ';

  @override
  String get codexAiLetsYou =>
      'Codex AI сизге жасалма интеллект аркылуу окуянын каармандары менен баарлашууга мүмкүнчүлүк берет. AI модели (Codex AI 2B) толугу менен түзмөгүңүздө иштейт, интернетти талап кылбайт жана маалыматыңыз телефонуңуздан эч качан кетпейт. Окуянын чоо-жайы барагынан каармандын чатына кириңиз.';

  @override
  String get iniKesfet => 'Discover';

  @override
  String get platformIstatistikleri => 'Платформа статистикасы';

  @override
  String get charactername => 'characterName';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Каттоо эсебиңизди биротоло жок кылыңыз. Бул аракетти артка кайтаруу мүмкүн эмес.';

  @override
  String get sadeceAbonelerIcin => 'Абоненттер үчүн гана';

  @override
  String get buyuBilgiGuctur => 'Сыйкыр - билим күч';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Түпнуска сериясындагы окуялардын кээ бир бөлүмдөрү кулпуланган болушу мүмкүн. Бул бөлүмдөрдү монеталарды сарптоо менен ача аласыз. Сиз кулпуланган бөлүмдү басканда, монеталардын керектүү көлөмү көрсөтүлөт. Эгер акчаңыз жетишсиз болсо, Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Кызыкчылыктар жана жанрлар';

  @override
  String get ozelAbonelikSistemiIle =>
      'Атайын жазылуу системасы менен киреше таба баштаңыз.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Codex менен түзүлгөн';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Жалпы $sortedEntries.length Ар кандай тил';
  }

  @override
  String get firstappearance => 'биринчи көрүнүш';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Элди шыктандырат';

  @override
  String get toplamOkunma1 => 'БАРДЫГЫ ОКУУ';

  @override
  String get secenekEklenmemisYolKesik => 'Кошулган опциялар жок (Туюк)';

  @override
  String get oGeceSokakLambalari1 =>
      'Ошол түнү көчө жарыктары өчкөн эмес. Бирок караңгылык мурдагыдан да курч болду.';

  @override
  String get ask1 => 'сүйүү';

  @override
  String get hikayenizeCarpiciBirIsim => 'Окуяңызга укмуштуудай ат бериңиз';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return '$userName ҮЧҮН АТАЙЫН БИЛДИРҮҮ';
  }

  @override
  String get henuzBirBolumYok => 'Азырынча бөлүмдөр жок';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.арабча';
  }

  @override
  String get mesajlarCodex => 'Кабарлар - Codex';

  @override
  String get kullaniciAdiHandle => 'Колдонуучунун аты (@handle)';

  @override
  String get appStoreUzerinden => 'App Store аркылуу';

  @override
  String get anaKarakterler => 'НЕГИЗГИ КААРМАНДАР';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.баасы Монета';
  }

  @override
  String get baslik => 'ТАМОЛУ *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Автор кийинки бөлүмдү эң көп добуш алган вариантка ылайык жазат! ($poll.totalVotes берилген добуштар)';
  }

  @override
  String get efektlerUygulaniyor => 'Эффекттер колдонулат...';

  @override
  String get muzikManuelOlarakDurduruldu => 'Музыка кол менен токтотулду.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Окурмандарды тарта турган кыскача сүрөттөмө жазыңыз. Бул сиздин окуяңыздын көргөзмө тексти...';

  @override
  String get hikayeTaslagaAlindi => 'Окуя даярдалган';

  @override
  String hataEmessage(Object e) {
    return 'Ката: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(Кыймылдаткыч иштетилбей калды)';

  @override
  String get icgudumeGuvenirim => 'Мен инстинктиме ишенем';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return '$coinCost Coin менен кулпусун ачыңыз';
  }

  @override
  String get kahramaninZihninden => 'БААТЫРДЫН АКЫЛЫНАН';

  @override
  String get enCokOkunanlar => 'КӨП ОКУГАН';

  @override
  String get birKullanici => 'колдонуучу';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Ооба! Автор катары сиз бөлүмдөрүңүзгө үн жазууларын кошо аласыз. Окурмандар бөлүмдү окуп жатканда автордун үн нотасын уга алышат. Бул өзгөчөлүк окурман менен жазуучунун байланышын бекемдейт.';

  @override
  String get fransizcaFrancais => '🇫🇷 Французча (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Конфигурация жүктөө катасы: $e';
  }

  @override
  String get populerYazarlar => 'Популярдуу авторлор';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Жаңы көркөм адабияттарды, түз бөлүмдөрдү жазыңыз жана окурмандарыңызды өстүрүңүз.';

  @override
  String yorumHatasiE(Object e) {
    return 'Комментарий катасы: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Жалындуу сүйүү, унутулгус жолугушуулар жана күчтүү эмоциялар';

  @override
  String get premiumOnly => 'Premium гана';

  @override
  String get seniEnIyiTanimlayan => 'Кайсы өзгөчөлүк сизди жакшыраак аныктайт?';

  @override
  String get uyeliginizAktif => 'Мүчөлүгүңүз активдүү';

  @override
  String get cografiKonum => 'ГЕОГРАФИЯЛЫК ОРН';

  @override
  String get kararNoktasi => 'ЧЕЧИМ КАБЫЛ АЛУУ';

  @override
  String get example1WeekEarly =>
      'Мисал: бөлүмдөргө 1 жума эрте жетүү, каармандын аталышы...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Кабарлашууну баштоо же жаңы сүйлөшүүнү ачуу үчүн сол панелди колдонуңуз.';

  @override
  String get editorunVitrini => 'РЕДАКЦИЯНЫН КОРГОНУ';

  @override
  String get paylastiginBirSeyiBegendi => 'бөлүшкөн нерсеңиз жакты';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Бул колдонуучу менен иштеше албайсыз.';

  @override
  String get str0Coin => '] ?? 0 COIN';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count колдонуучулар (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'жардамга чакыруу';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Сыйкырдуу падышалыктар, ажыдаарлар жана легендарлуу саякаттар';

  @override
  String get bolumBitirmeOrani => 'Бөлүмдүн бүтүрүү көрсөткүчү';

  @override
  String get yetersiz => 'ЖЕТИШсиз';

  @override
  String get alintiBegeni => 'Цитата / Like';

  @override
  String get sonAktiviteler => 'АКЫРКЫ ИШТЕР';

  @override
  String get codexOrijinal => 'CODEX ORIGINAL';

  @override
  String get ingiltere => 'Англия';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Текшерилген автор төш белгисин алуу менен ишенимдүүлүгүңүздү арттырыңыз.';

  @override
  String get gunlukOkuma => 'Күнүмдүк окуу';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Колдонмого колдонуучуларды тартуу үчүн эмодзилер менен кызыктуу билдирмелерди жөнөтүңүз.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Окурмандар добуш бере турган бөлүмдүн аягында сурамжылоону кошуңуз.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Текст чыгаруу катасы: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Чыгуу катасы: $e';
  }

  @override
  String get yasDagilimi => '🎂 ЖАШЫ БОЮНЧА БӨЛҮШҮҮ';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Киреше боюнча кеңеш: Сиздин конвертацияңыз $conversionRate.toStringAsFixed(1)%! Бир эпизод үчүн монета баасы: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Премиум статусун текшерүү ишке ашкан жок: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 ГЕНДЕРДИН БӨЛҮШҮ';

  @override
  String get birKullanici1 => 'Колдонуучу';

  @override
  String get henuzBirMesajlasmaGecmisi => 'Азырынча билдирүү таржымалы жок.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM угуучу катасы: $e';
  }

  @override
  String get normalBolumUcreti => 'Кадимки бөлүмдүн акысы';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Окуянын сүрөттөмөсү азырынча кошула элек.';

  @override
  String get sesNetlestirme => 'Үн тактоо';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Мукаба сүрөтүн тандоо катасы: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Коллекцияга кошуу';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Жөнөтүлдү!';
  }

  @override
  String get seviyeAtladin => 'СИЗ ДЕҢГЭЭЛЕРДИ ЖОГОРУЛАТТЫҢЫЗ! 🎉';

  @override
  String get birGruptaHangiRolu => 'Топто кандай роль ойнойсуз?';

  @override
  String get finansMagaza => 'ФИНАНС ЖАНА ДҮКӨН';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Түнкү режим менен күндүзгү режимдин ортосунда жогорку оң менюдагы тартма менюсунан теманы которуштурууну колдонуу менен которсоңуз болот.';

  @override
  String get enCokTakipciliYazarlar => 'КӨБҮРӨК АЗАМАТТАР';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(контекст)!.параграф $AppLocalizations! + 1 - $AppLocalizations.of(контекст)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Ал өз бөлүгүн белек кылды!';

  @override
  String get firtinaHerSeyiYok =>
      'Бороон баарын талкалады. Сиз эми бул аралдын жаңы башкаруучусусуз...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Бул сонун интерактивдүү окуяны Codex колдонмосунан окуңуз: $storyTitle';
  }

  @override
  String get akisKayip => 'Агым жана жоготуу';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Тренд алуу катасы: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis => 'Азырынча өмүр баяны кошула элек.';

  @override
  String get coinprice => 'coinPrice';

  @override
  String get sonYildizGemisi => 'Акыркы жылдыз кемеси';

  @override
  String get iyiBirBaslikVe =>
      'Жакшы аталыш жана кыскача окурманды 60% көбүрөөк тартат. Кыска жана кызыктуу жаз.';

  @override
  String get profileimg => 'profileImg';

  @override
  String get ozgurluk => 'эркиндик';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Эгер чыксаңыз, каттооңуз өчүрүлөт. Ишенесиңби?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Атайын премиум бейджик профилиңизде жана комментарийлериңизде пайда болот.';

  @override
  String get isvicre => 'Швейцария';

  @override
  String bolumDocid(Object doc) {
    return 'Бөлүм $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'ЭҢ КОММЕНТАРИЙ';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Кызыл планетадагы жашоонун алгачкы кадамдары.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıoşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Чат түзүү катасы: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Азырынча бул аймак тууралуу кеңири хроника же түшүндүрмө жок.';

  @override
  String get yukle => 'Жүктөө';

  @override
  String get efsaneOlarakHatirlananBir =>
      'Легенда катары эсте калган баатыр менен';

  @override
  String get hataOlustu1 => 'Ката кетти:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Биздин даяр шаблонду колдонуп, нөлдөн баштап же окуяңызды секунданын ичинде орното аласыз.';

  @override
  String get girisYapKayitOl => 'Кирүү / Катталыңыз';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Алдынкы пландагы билдирүү: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Бөлмөнүн атын өзгөртүү';

  @override
  String get onemliBilgilendirme => '⚠️ МААНИЛҮҮ МААЛЫМАТ';

  @override
  String get isimsizDugum => 'Untitled Node';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 ай мурун';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Каттоо эсебиңиздин сырсөзүн коопсуз жаңыртыңыз.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Сизде азырынча окуу тарыхы жок.\\nОкуя окуп баштаңыз!';

  @override
  String bolumI11(Object i) {
    return 'Бөлүм $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'КОРКУНУЧТУУ ТАРТУУ ПУНКТ';

  @override
  String get gizliGucSessizceHallederim =>
      'Жашыруун күч - мен аны унчукпай чечем';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Көзүңдү ачканда бейтааныш аралга туш болдуң. Алдыңызда эки жол турат...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Кош келиңиз, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google кирүү катасы: $e';
  }

  @override
  String get cikVeSil => 'Чыгыңыз жана жок кылыңыз';

  @override
  String get codexIkiAnaHikaye =>
      'Codex эки негизги аңгеме форматын сунуштайт:\\n\\n• Кадимки аңгеме: бөлүмдөрдү салттуу китеп стилинде жазуу.\\n• Чат окуясы: билдирүү форматында аңгеме айтуу (WhatsApp стилиндеги диалог).\\n\\nСиз эки форматта тең бөлүмдөрдү кошуп, түзөтүп жана жарыялай аласыз.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Codex Premium ай сайын жазылуусу төмөнкүлөрдү камсыз кылат:\\n\\n• Жарнамасыз тажрыйба\\n• Ай сайын 45 Codex Coins\\n• Профилиңиздеги жана жорумдарыңыздагы эксклюзивдүү премиум бейджик\\n\\nЖазылуу Google Play аркылуу башкарылат.';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X Колдонуучунун аты';

  @override
  String get bolumSayisi => 'Эпизоддордун саны';

  @override
  String get kitaplikta => 'китепканада';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Окурман чыгара ала турган 2 башка чечимди тизмектеңиз.';

  @override
  String get yazarOnaylariMaviTik => 'Авторду бекитүү (көк белги)';

  @override
  String get yayinlananHikaye => 'ЖАРЫЯЛАНГАН ОКУЯ';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Тиркемени ачкан колдонуучуларга атайын жарыяны көрсөтүү үчүн жогорудагы баскычты басыңыз.';

  @override
  String get yayinlaniyor => 'Жарыяланууда...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price Монета/ай';
  }

  @override
  String get farkliHesaplaGirisYap => 'Башка аккаунт менен кирүү/чыгуу';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Бул билдирүү платформадагы бардык колдонуучуларга жөнөтүлөт. Сураныч, кылдаттык менен колдонуңуз.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Убакыт өтүп баратат. Чындыкты табабызбы?';

  @override
  String get yazarStudyosu1 => 'ЖАЗУУЧУ СТУДИЯ';

  @override
  String get secki => 'ТАНДОО';

  @override
  String get danismanPlanYaparim => 'Консультант — Мен пландарды түзөм';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Ааламдын эң акыркы четинде турганымда, артымды карай турган эч нерсе калбады. Жөн гана шыбыр жана жаркыраган эскерүү.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Үн эскертмесин жүктөө катасы: $e';
  }

  @override
  String get herTurluSoruVe => 'Бардык суроолор жана сунуштар үчүн';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Жеңил жамгыр жана lofi ритми тынч бөлмөдө окурмандар менен шайкеш келет';

  @override
  String get profilCodex1 => '- Профиль - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Музыка ойнотуу катасы: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Бөлүм жөнүндө комментарий жазуу үчүн окуу экранынын ылдый жагындагы комментарий сөлөкөтүн таптаңыз. Ошондой эле, сиз ошол конкреттүү бөлүмгө түз комментарий калтыруу үчүн абзацты тандай аласыз.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Кечээ $DateFormat.Hm().формат(дата)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 Көз эс алуу (көк жарык чыпкасы)';

  @override
  String get podcastTarzi => 'подкаст стили';

  @override
  String get tumHikayeler => 'Бардык окуялар';

  @override
  String get baslangic => 'Баштоо';

  @override
  String get kararAnketiEkle => 'Чечим сурамжылоосун кошуу';

  @override
  String get buttonInTheBottom =>
      'жаңы окуяны түзүү үчүн төмөнкү менюдагы баскычты басыңыз. Аталышын, мукаба сүрөтүн, категорияны, тэгдерди жана каармандын маалыматын кошуңуз. Андан кийин тандаңыз';

  @override
  String get dileGoreBildirimGonder => 'ТИЛ БОЮНЧА ЭСКЕРТҮҮ ЖӨНӨТҮҮ';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Башкы беттеги же Изилдөө бөлүмүндөгү окуяны чыкылдатыңыз. Окуянын чоо-жайы бетинде';

  @override
  String get oGeceSokakLambalari2 =>
      'Ошол түнү көчө жарыктары өчкөн эмес. Бирок караңгылык мурдагыдан да курч болду...';

  @override
  String get interaktif => 'интерактивдүү';

  @override
  String get codexYazari => 'Codex Author';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Swipes окуу катасы (Эрежелерди текшерүү): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Бул авторго жазылуу менен сиз эксклюзивдүү эпизоддорго, көшөгө артындагы мазмунга жана автордук коомчулуктун артыкчылыктарына мүмкүнчүлүк аласыз.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inHourss мурун';
  }

  @override
  String get comez => 'башталгыч';

  @override
  String get introduceTuCorreoPara =>
      'Tu correo para recibir un enlace de restablecimiento киргизүү.';

  @override
  String get dileGoreBildirim => 'Тил боюнча эскертме';

  @override
  String get topluAlimdaBolumUcreti => 'Жаппай сатып алуу үчүн бөлүмдүн акысы';

  @override
  String get fotograf => 'сүрөт';

  @override
  String get donusumOrani => 'Conversion Rate';

  @override
  String get kategoriSecin => 'Категория тандаңыз';

  @override
  String get netGelirYazaraKalan => 'Таза киреше (автордо калган)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'Аудио баяны бар бөлүмдөрдө премиум аудио ойноткуч ачылат. Ал караоке стилиндеги текстке көз салуу, эквалайзер, кыстарма, ылдамдыкты көзөмөлдөө, уйку таймери жана жүктөө сыяктуу функцияларды сунуштайт.';

  @override
  String get geceOkumalari => 'Түнкү окуулар';

  @override
  String get ahmetYilmaz => 'Ахмет Йылмаз';

  @override
  String get anExclusiveBadgeAppears =>
      'Эксклюзивдүү бейджик профилиңизде жана комментарийлериңизде пайда болот.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'Бул окуя бекер. Монеталарды таап баштоо үчүн орнотуулардагы баа параметрлерин өзгөртүңүз.';

  @override
  String get kullaniciDuzeltildi => '] колдонуучу оңдолду.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Бул жерде баары көрүнгөндөн башкача...';

  @override
  String get genelBakis => 'ОБЗОР';

  @override
  String countKisi(int count) {
    return '$count адамдар';
  }

  @override
  String hataE1(Object e) {
    return 'Ката: $e';
  }

  @override
  String get secenekB => 'В варианты';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:саид|сурады|кыкырды|шыбырады|деди)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODEX COIN';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins - бул колдонмодогу виртуалдык валюта. Аларды төмөнкү жолдор менен тапсаңыз болот:\\n\\n• Күнүмдүк кирүү\\n• Окуяларды окуу\\n• Чыгуу\\n• Жетишкендик бейджиктерин алуу\\n• Лидер тактасында жогорку орунду ээлөө\\n\\nОшондой эле Google Play аркылуу Монета дүкөнүнөн тыйын сатып алсаңыз болот.';

  @override
  String get yonetDuzenle => 'Башкаруу жана түзөтүү';

  @override
  String get sonSoruSeninHikyen =>
      'Акыркы суроо: Сиздин окуя кандай аякташы керек?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'баскычын басуу менен окуй баштасаңыз болот. Окуу экранында тексттин өлчөмүн, шрифти, сап аралыгын жана окуу темасын (Жарык, Караңгы, Сепия, Кагаз) өзгөртө аласыз.';

  @override
  String get tamamlandi1 => 'аяктады';

  @override
  String get takipciler => 'жолдоочулары';

  @override
  String get dugum => 'Түйүн';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Өз окуяңызды жазуу, коомчулук менен талкуулоо жана башкалар үчүн бизге кошулуңуз.';

  @override
  String get premiumEserinizBulunmuyor => 'Сизде премиум жумуш жок';

  @override
  String get huzun => '#кайгы';

  @override
  String get buyukSavaslarVeZaferler => 'Улуу салгылашуулар жана жеңиштер';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [ДИАГНОСТИКАЛЫК] ProfileCheckWrapper -> Толук профиль экранын кайтаруу';

  @override
  String get takipEt => 'ФОЛОВ';

  @override
  String get noPremiumStoriesYet => 'Азырынча Premium Stories жок';

  @override
  String get turkceTr => 'түрк (TR)';

  @override
  String get islemler => 'Транзакциялар';

  @override
  String get dengeliOkuma => 'БАЛАНСТАЛГАН ОКУУ';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Өткөндүн көлөкөлөрү бизди ээрчийт...';

  @override
  String get ortKalmaSuresi => 'Орт. Болуунун узактыгы';

  @override
  String get kufur1 => 'ант берүү1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Бөлүм: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Бул авторду колдоо менен жакшы окуяларды жаратууга жана жаңы дүйнөлөрдү түзүүгө жардам бериңиз! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Жарыяланган окуяңызга өзүңүздүн шилтемеңиз.';

  @override
  String get aktifKullanicilarGorecek => 'Активдүү (Колдонуучулар көрүшөт)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders бул бөлүмдө окуйт';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Discover - Codex';
  }

  @override
  String get butonunaTiklayin => 'баскычын басыңыз.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'Менин сизге айта турган чоң сырым бар...🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount адамдар учурда сиз менен бул окуяны окуп жатышат';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Талкуулар - Кодекс';
  }

  @override
  String get channelNameOnProfile => 'Профилдеги каналдын аталышы';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Алгачкы билдирүү катасы: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'АКТИВДУУ ОКУУ СААТТАРЫ';

  @override
  String get profilimCodex => 'Менин профилим - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'чыкылдатуу менен, сиз окуган бардык окуяларды, сиз калтырган акыркы эпизодду жана окуу убакытыңызды көрө аласыз.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [ДИАГНОСТИКАЛЫК] ProfileCheckWrapper -> Башкы экранды кайтаруу!';

  @override
  String get bunuOkuyanlarSunuDa => 'Муну окугандар да окушат';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Колдонуучулар тиркемени же веб-сайтты ачканда пайда болгон жарыяларды, алардын узактыгын жана көрүү/чыкылдатуу ылдамдыгын бул жерден башкарыңыз.';

  @override
  String get banaGercektenGuveniyorMusun => 'Сен мага чындап ишенесиңби?';

  @override
  String get yazaski => 'SummerLove';

  @override
  String get kagit1 => 'кагаз';

  @override
  String get chaptersWithAudioNarration =>
      'Аудио баяны бар бөлүмдөр караоке стилиндеги текстке көз салуу, эквалайзер, кыстарма, ылдамдыкты көзөмөлдөө, уйку таймери жана жүктөө параметрлери камтылган премиум аудио ойноткучту ачат.';

  @override
  String get isimsizEser => 'Аталбаган эмгек';

  @override
  String get henuzHikayeBulunamadi => 'Азырынча окуялар табылган жок';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Explore - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Көзүңүздү жумганыңызда уккан үн чындыгында өткөндүн үнсүз кыйкырыгы.';

  @override
  String get kullaniciYok => 'Колдонуучулар жок!';

  @override
  String get str1824Yas => '18 - 24 жаш';

  @override
  String get yorumOrani => 'Комментарий баасы';

  @override
  String get isimsizKitap => 'Аты жок китеп';

  @override
  String get muzikJustaudioIleBaslatildi => 'Музыка just_audio менен башталды.';

  @override
  String get terkNoktasi => '🔴 Таштоо пункту';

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
  String get sistemYapilandirma => 'СИСТЕМА ЖАНА КОНФИГУРАЦИЯ';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMunutes мүнөт мурун';
  }

  @override
  String get bosZamanlarindaNeYaparsin =>
      'Бош убактыңызда эмне менен алектенесиз?';

  @override
  String get ara => 'Издөө...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours саат мурун';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Монеталар';
  }

  @override
  String get acilisPopupDuyurulari => 'Калкып чыкма кулактандырууларды ачуу';

  @override
  String get zorBirKararVermek =>
      'Сиз кыйын чечим кабыл алышыңыз керек. Эмне кылсаң да?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] сиз бөлүшкөн нерсеңизди жактырды.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin => 'Ал сепилдеги жашыруун эшикти ачсын';

  @override
  String get sistemMesaji => 'Системалык билдирүү';

  @override
  String get codex => 'Кодекс ✨';

  @override
  String get hedefDil => 'Максаттуу тил';

  @override
  String get ozet => 'КЫСКАЧА';

  @override
  String get satislar => 'САТУУ';

  @override
  String get odemeler => 'ТӨЛӨМДӨР';

  @override
  String get magaza => 'СТО';

  @override
  String get belirtmekIstemiyorum => 'Айтпоону артык көр';

  @override
  String get sohbetEt => 'Чат';

  @override
  String get begeni => 'Like';

  @override
  String get yeniYanit => 'Жаңы жооп';

  @override
  String get konumIzniReddedildi =>
      'Жайгашкан жерди аныктоо уруксаты четке кагылды';

  @override
  String get harikaBirHikayeYaz => 'Улуу Окуя жаз!';

  @override
  String get paylas => 'Бөлүшүү';

  @override
  String get yolunSonuBelirsiz => 'Жолдун аягы белгисиз...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Табыш, сатып алуу жана жоопкерчилик';

  @override
  String get codexWrapped1 => 'Codex Wrapped';

  @override
  String get memberAddedSuccessfully => 'Мүчө ийгиликтүү кошулду!';

  @override
  String get addMember => 'Мүчө кошуу';

  @override
  String get searchByUsername => 'Колдонуучунун аты боюнча издөө...';

  @override
  String get shareChannel => 'Каналды бөлүшүү';

  @override
  String get addMembers1 => 'Мүчөлөрдү кошуу';

  @override
  String get editChannel1 => 'Каналды түзөтүү';

  @override
  String get deleteChannel => 'Каналды жок кылуу';

  @override
  String get thisActionCannotBeUndone =>
      'Бул аракетти артка кайтаруу мүмкүн эмес';

  @override
  String get deleteChannel1 => 'Канал жок кылынсынбы?';

  @override
  String get leaveChannel => 'Каналдан кет';

  @override
  String get youWillNoLongerReceiveMessages =>
      'Сиз мындан ары билдирүүлөрдү албайсыз';

  @override
  String get leaveChannel1 => 'Каналдан чыгасызбы?';

  @override
  String get inviteOthersToJoin => 'Башкаларды кошулууга чакырыңыз';

  @override
  String get channelId => 'Канал ID';

  @override
  String get channelIdCopiedToClipboard =>
      'Канал ID алмашуу буферине көчүрүлдү';

  @override
  String get channelOwner => 'КАНАЛ ЭЭСИ';

  @override
  String get roomManagement => 'БӨЛМӨ БАШКАРУУ';

  @override
  String get changePassword1 => 'Сырсөздү өзгөртүү';

  @override
  String get detayPaneli => 'Детал панели';

  @override
  String get dilLanguage => 'Тил';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Оңдоо системасы';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Окурмандарды тартуу үчүн укмуштуудай сүйлөм же цитата жазыңыз.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Сиз кыска субтитр же контекст кошо аласыз.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Ыңгайлаштырылган фон сүрөтүн жүктөп бериңиз же түс градиенттерин ыңгайлаштырыңыз.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'Окуяңызга укмуштуудай ат бериңиз';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Бул окуянын автордук укугу мага таандык.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Бул окуя чоңдорго арналган мазмунду камтыйт.';

  @override
  String get codexOriginals1 => 'Codex Originals';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Коомчулукта эң көп окулган жана талкууланган окуялар';

  @override
  String get enCokOkunan10Hikaye => 'Эң көп окулган 10 окуя';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Сыйкыр, укмуштуу окуялар, мектеп жана иммерсивдүү ааламдар';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Жогорку бааланган, жашыруун асыл таштар ачылууну күтүп жатат';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Каттоо эсебиңиздин коопсуздугун жана колдонуучунун тандоолорун башкарыңыз.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Чыгармаларыңыздан акча табыңыз, автор статусуңузду жогорулатыңыз жана иш-чараларга кошулуңуз.';

  @override
  String get toplulukEtkinlikler => 'Коомчулук жана окуялар';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Платформа эрежелери, колдонуу шарттары жана купуялык саясаты.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Системаны башкаруу, модерация, каржы жана көргөзмө куралдарына кирүү.';

  @override
  String get kutuphane => 'Китепкана';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'Роман же аңгеме жаратыңыз';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Бул канал колдонмодогу эскертүүлөр үчүн.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Түзмөктүн тилине негизделген эмодзи эскертмелерин жөнөтөт.';

  @override
  String get addPeopleToRoom => 'Бөлмөгө адамдарды кошуу';

  @override
  String get searchMembers1 => 'Мүчөлөрдү издөө';

  @override
  String get noAccessibleMembersFound => 'Жеткиликтүү мүчөлөр табылган жок.';

  @override
  String get roomName => 'Бөлмө аты';

  @override
  String get categoryName => 'Категориянын аталышы';

  @override
  String get voiceRoomFree => 'Үн бөлмөсү (акысыз)';

  @override
  String get imageUrlOptional => 'Сүрөт URL (Милдеттүү эмес)';

  @override
  String get perdePitch => 'Пич';

  @override
  String get syncStats => 'Синхрондоо статистикасы';

  @override
  String get shareToChannel => 'Каналга бөлүшүү';

  @override
  String commentCountYorum(int count) {
    return '$count Комментарийлер';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Окуялар • $stories Жолдоочулар';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Codex менен түзүлгөн';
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
    return '$count Сөздөр';
  }

  @override
  String durumStatus(String status) {
    return 'АБАЛЫ: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'ЛОГО ӨЛЧӨМҮ: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'ДАТА: $date';
  }

  @override
  String get etiketYazipEnterBasin =>
      'Тегди териңиз жана Enter баскычын басыңыз';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Символдун атын териңиз жана Enter баскычын басыңыз';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Эксклюзивдүү серияларды сиз Codexтен гана окуй аласыз';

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
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'Маркер $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'Мен $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ Тутум оңдолду: $result';
  }

  @override
  String get varsayilan => 'DEFAULT';

  @override
  String get ornBolum4tenDiyalog => 'Мисалы, 4-бөлүмдөгү унутулгус диалог...';

  @override
  String get profilFotografiSubtitle =>
      'Окуяларыңызда жана комментарийлериңизде пайда боло турган тегерек аватар.';

  @override
  String get kapakFotografiSubtitle =>
      'Профилиңиздин жогору жагында көрүнүү үчүн кеңири визуалдык. Сунушталган: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName сизге \"$senderName\" бөлүмүн белек кылды!';
  }

  @override
  String get birOkur => 'Окурман';

  @override
  String get codysStudyo => 'КОДИНИН СТУДИЯСЫ';

  @override
  String get yeniCodysTeaserOlustur => 'Жаңы Кодинин тизерин түзүү';

  @override
  String get codysYayinla => 'Cody\'s жарыялоо';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Кодинин тизерин Explore сайтында жарыялаңыз';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Окуя байланышы (кошумча)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Кодинин тизерин жарыяланган окуяларыңыздын бирине байланыштырыңыз.';

  @override
  String get alintiTeaserMetni => '2. Цитата жана Тизер Текст';

  @override
  String get yazarNotuAciklama =>
      '3. Автордун эскертүүсү / Сүрөттөмөсү (кошумча)';

  @override
  String get gorselDegradeTasarimi => '4. Визуалдык жана градиенттик дизайн';

  @override
  String get bagimsizCodys => 'Көз карандысыз Коди';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Жарыяланган окуяларыңыз жок. Сиз ошондой эле өз алдынча Cody жарыялай аласыз.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Сиз Cody менен бөлүшүү үчүн киришиңиз керек.';

  @override
  String get codysBasariylaYayinlandi => 'Коди ийгиликтүү жарыяланды! 🎉';

  @override
  String get codysOlusturCodex => 'Cody\'s - Codex түзүү';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return '\"$title\" түйүнүн чын эле жок кылгыңыз келеби?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" жок кылынды.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Codex колдонмосунда бул укмуштуудай интерактивдүү окуяны окуңуз: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Окурмандарды кызыктыруу үчүн кыскача сүрөттөмө жазыңыз. Бул сиздин окуяңыздын көргөзмө тексти...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Сырсөз түзүлгөн жок: $error';
  }

  @override
  String get buradanBaslaUst => '1. БУЛ ЖЕРДЕ БАШТАҢЫЗ';

  @override
  String get hikayeSonuUst => 'ОКУЯНЫН аягы';

  @override
  String get kararNoktasiUst => 'ЧЕЧИМ КАБЫЛ АЛУУ';

  @override
  String get son => 'Аягы';

  @override
  String get eksik => 'Жок';

  @override
  String get baslikZorunlu => 'ТАМОЛУ *';

  @override
  String get kategoriZorunlu => 'CATEGORY *';

  @override
  String get dilZorunlu => 'ТИЛ *';

  @override
  String get hedefKitle => 'МАКСАТ АУДИЕНТ';

  @override
  String get kapakResmiUst => 'МУКАБАК СҮРӨТ';

  @override
  String get orijinal => 'Original';

  @override
  String get isimsizHikaye => 'Аты жок окуя';

  @override
  String get azOnce => 'Азыр эле';

  @override
  String get begen => 'Like';

  @override
  String get yorum => 'Комментарий';

  @override
  String get hediye => 'Белек';

  @override
  String get geri => 'Артка';

  @override
  String get yetiskin => 'Жетилген';

  @override
  String get karakterler => 'Каармандар';

  @override
  String get evet => 'Ооба';

  @override
  String get hayir => 'жок';

  @override
  String get genel => 'Генерал';

  @override
  String get detaylar => 'Толук маалымат';

  @override
  String get ayarlar => 'Орнотуулар';

  @override
  String get yeniHikayeOlustur => 'Жаңы окуя түзүү';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Окуяңыздын негизги маалыматын аныктаңыз';

  @override
  String get anonim => 'Anonymous';

  @override
  String get bolumlerUpper => 'БӨЛҮМДӨР';

  @override
  String get yazarUpper => 'АВТОР';

  @override
  String get yorumlarUpper => 'КОММЕНТАРИЙ';

  @override
  String get duetBadge => 'ДУЭТ';

  @override
  String get interaktifUpper => 'ИНТЕРАКТИВ';

  @override
  String get goruntulenmeStat => 'Көрүүлөр';

  @override
  String get begeniStat => 'Жактырат';

  @override
  String get yorumStat => 'Комментарийлер';

  @override
  String get kelimeStat => 'Сөздөр';

  @override
  String get okumaStat => 'Окуу убактысы';

  @override
  String get yayinTarihiLabel => 'Жарыяланган датасы';

  @override
  String get durumLabel => 'Статус';

  @override
  String get dilLabel => 'Тил';

  @override
  String get telifLabel => 'Автордук укук';

  @override
  String get hedefKitleLabel => 'Максаттуу аудитория';

  @override
  String get kelimeSuffix => 'сөздөр';

  @override
  String get dakikaSuffix => 'мин';

  @override
  String get saatSuffix => 'ч';

  @override
  String bolumParam(Object number) {
    return '$number бөлүм';
  }

  @override
  String get badgeOriginal => 'ОРИГИНАЛ';

  @override
  String get readsCountSuffix => 'окуйт';

  @override
  String get likesCountSuffix => 'Жактырат';

  @override
  String get collectionNightReadsTitle => 'Түнкү окуулар';

  @override
  String get collectionNightReadsSubtitle =>
      'Уктаар алдында укмуштуу сырдуу жана триллер окуялары';

  @override
  String get collectionEpicWorldsTitle => 'Эпикалык дүйнө';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Сыйкырдуу падышалыктар, ажыдаарлар жана легендарлуу саякаттар';

  @override
  String get collectionHeartbeatTitle => 'Жүрөктүн согушу';

  @override
  String get collectionHeartbeatSubtitle =>
      'Кумарлуу романстар, унутулгус жолугушуулар жана күчтүү эмоциялар';

  @override
  String get tagTrailers => '🎬 Трейлерлер';

  @override
  String get tagAudio => '🎙️ Аудио';

  @override
  String get tagNewDiscoveries => '✨ Жаңы ачылыштар';

  @override
  String get startCodysFeed => 'Кодинин түрмөгүн баштаңыз';

  @override
  String get firstChapter => '1-бөлүм';

  @override
  String get untitledBook => 'Аты жок китеп';

  @override
  String get tagGlobal => 'Global';

  @override
  String get enYeni => 'Эң жаңы';

  @override
  String get sonuc => 'Жыйынтыктар';

  @override
  String get aboutUs => 'Биз жөнүндө';

  @override
  String get rules => 'Коомчулуктун эрежелери';

  @override
  String get contact => 'Байланыш жана колдоо';

  @override
  String get legalNotice => 'Юридикалык эскертүү';

  @override
  String get aboutUsTitle => 'Codex жөнүндө';

  @override
  String get aboutUsContent =>
      'КОДЕКСКЕ КОШ КЕЛИҢИЗ - САНАРАЙДЫК АЙТКАНДЫН КЕЛЕЧЕГИ\n\n1. БИЗ КИМБИЗ\nCodex дүйнө жүзү боюнча окурмандар жана авторлор үчүн иштелип чыккан кийинки муундагы интерактивдүү аңгемелерди окуу жана чыгармачыл жазуу платформасы. Биз иммерсивдүү визуалдык дизайнды, тармакка негизделген баяндоо тандоо механикасын, жамааттык талкууларды жана жаратуучулардын акча табуусун Web, iOS жана Android\'де жеткиликтүү болгон үзгүлтүксүз кайчылаш платформа тажрыйбасына айкалыштырабыз.\n\n2. ИНТЕРАКТИВДҮҮ ОКУУ ТАЖРЫЙБАСЫ\n- Окурмандын тандоосу: негизги түйүндөрдө сюжет линиясын түзүңүз жана башка аяктоолорду изилдеңиз.\n- Коди кыска цитаталары: ыңгайлаштырылган градиент карталары менен жасалган кызыктуу окуяларды, цитаталарды жана тизерлерди табыңыз.\n- Аудио жана баяндоо: Баяндоочу бай аудио жана иммерсивдүү саундтрек ойнотуу менен окуяларды угуңуз.\n- Жандуу талкуулар жана саптагы комментарийлер: бөлүмдүн абзацтарынын ичинде башка окурмандар менен байланышыңыз.\n\n3. ЖАЗУУЧУЛАР ЖАНА ЖАРАТУУЧУЛАР ҮЧҮН\n- Жаратуучудан акча табуу: премиум бөлүмдөрдүн кулпулары, окурмандардын кеңештери жана эксклюзивдүү авторго жазылуулар аркылуу окуяларыңыздан киреше табыңыз.\n- Жаратуучу студиясы: Окуяларды долбоорлоо, каарман барактарын башкаруу, бутак түйүндөрүн коюу, аналитикага көз салуу жана бөлүмдүн кулпусун ачуу баасын ыңгайлаштыруу.\n- Текшерилген автордук төш белгилер: аброюңузду арттырыңыз, трендде турган көрнөк-жарнак такталарында ачык-айкындуулукка ээ болуңуз жана кирешени түздөн-түз банк эсебиңизге алыңыз.\n\n4. ГЛОБАЛДЫК ЖЕТЕКТҮҮЛҮК\nCodex заматта котормо жана жооп берүүчү веб-дизайн менен 60 дүйнөлүк тилге локализацияланган, бул ар бир континенттеги жомокчуларга жана окурмандарга мүмкүнчүлүк берет.\n\nМиссиясы: Ар бир үнгө өз окуясын айтууга мүмкүнчүлүк берүү жана окурмандарга чексиз иммерсивдүү дүйнөлөрдү берүү.';

  @override
  String get communityRulesTitle =>
      'Коомдоштук эрежелери жана Мазмун эрежелери';

  @override
  String get communityRulesContent =>
      'КОДЕКС КООМЧУЛУК ЖӨНҮНДӨЛӨРҮ ЖАНА МАЗМУНУ САЯСАТТАР\nАкыркы жаңыртылган: 2026\n\n1. СЫЙЛАУ ЖАНА КООПСУЗДУК\nCodex чыгармачыл ой жүгүртүү үчүн жагымдуу коомчулук болуп саналат. Биз нөлдүк толеранттуулукту сактайбыз:\n- расасына, улутуна, динине, майыптыгына, жынысына же сексуалдык ориентациясына багытталган куугунтуктоо, коркутуу, коркутуу же жек көрүү сөздөрү.\n- Доксинг, жеке жеке маалыматтарды бөлүшүү, же башка адамдарды же жаратуучуларды имитациялоо.\n\n2. ИНТЕЛЛЕКТУАЛДЫК МЕНЧИК & ОРИГИНАЛДЫК ИШ\n- Codexте жарыяланган оригиналдуу окуялар үчүн 100% интеллектуалдык менчик укугуңузду сактап каласыз.\n- Плагиат, көчүрүү, ачык уруксатсыз которуу, же автордук укук менен корголгон чыгармаларды жүктөөгө катуу тыюу салынат.\n- Автордук укукту кайталап бузуу каттоо эсебинин убактылуу токтотулушуна жана мазмундун өчүрүлүшүнө алып келет.\n\n3. ЖЕТИЛГЕН ЖАНА СЕЗГИЛ МАЗМУНУ\n- Жетилген темаларды камтыган аңгемелер (зордук-зомбулук, ачык романтика, психологиялык триллер) жарыялангандан кийин 18+ жетилген энбелгиси менен тийиштүү түрдө белгилениши керек.\n- Белгисиз ачык-айкын мазмун же жашы жете электерге зыян келтирген мазмун дароо биротоло жок кылынат.\n\n4. АДИЛЕТТҮҮ КОЛДОНУУ ЖАНА КООМЧУЛУК ЖҮРҮМ\n- Комментарий бөлүмдөрүн, талкуу такталарын же окуу тизмелерин жарнамалык шилтемелер же тиешеси жок мазмун менен спам кылбаңыз.\n- Өлчөмдөрдү окуу, жасалма добуштарды көбөйтүү же аккаунттарды боттоо менен манипуляциялоого катуу тыюу салынат.';

  @override
  String get contactUsTitle => 'Байланыш жана Жардам борбору';

  @override
  String get contactUsContent =>
      'ЖАРДАМ КЕРЕКПИ ЖЕ СУРООЛОРБУЗ БОЛБО? БИЗ СИЗДЕР ҮЧҮН МЫНДАЙБЫЗ\n\n1. РАСМИЙ КОЛДОО ЭЛЕКТР\nТехникалык жардам, эсеп суроосу, төлөм/капчык суроолору же жалпы пикир үчүн:\n- Электрондук почта: hello@codexstories.com\n- типтүү жооп убактысы: 24-48 иш сааттын ичинде.\n\n2. АВТОРДУК ЖАНА ТЕКШЕРҮҮ КОЛДООСУ\nЭгер сиз ырасталган бейджик статусуна, жазылуудан түшкөн киреше шериктештигине же контракт суроосуна кайрылган жазуучу болсоңуз:\n- Тема сабынын префикси: [Автордук колдоо] же [Текшерүү өтүнүчү]\n- Жөнөтүү: hello@codexstories.com\n\n3. АВТОРДУК УКУК & DMCA АЛЫНГАН ЭСКЕРТҮҮЛӨР\nЭгер сиз Codexтеги мазмун сиздин автордук укугуңузду бузат деп ойлосоңуз, төмөнкүнү бериңиз:\n- автордук укук менен корголгон чыгарманы идентификациялоо.\n- укук бузган материалдын URL/Шилтемеси.\n- Менчиктин жана байланыш маалыматтарынын далили.\n- Темасы [DMCA Notice] менен hello@codexstories.com дарегине жөнөтүңүз.\n\n4. СОЦИАЛДЫК ЖАНА КООМЧУЛУК\nПлатформаны жаңыртуу, жазуу сынактары жана окуу чакырыктары үчүн расмий каналдарыбызга көз салыңыз.';

  @override
  String get legalDisclosureFullContent =>
      'ЮРИДИКАЛЫК МААЛЫМАТ, АКЧА АЛУУ САЯСАТЫ ЖАНА БАШКАРУУ\nАкыркы жаңыртылган: 2026\n\n1. ЦИФРАЛДЫК МОНЕТА ЭКОНОМИКАСЫ\n- Codex ичинде сатылып алынган монеталар премиум бөлүмдөрдүн кулпусун ачуу, кеңештин авторлорун ачуу жана эксклюзивдүү мазмунга кирүү үчүн гана колдонулган виртуалдык колдонмодогу товарлар.\n- Виртуалдык монеталар накталай эквивалентке ээ эмес жана аларды кайтарып берүү же платформадан тышкары которуу мүмкүн эмес.\n\n2. ЖАЗУУЧУЛАРДЫН АКЫСЫ ЖАНА ЧЫГАРУУ\n- Бекитилген бөлүмдөр, жазылуучу билеттери жана кеңештер аркылуу тыйын тапкан тастыкталган жазуучулар Жазуучу капчыгы аркылуу fiat төлөмдөрүн талап кыла алышат.\n- Төлөмдөрдү төлөө өтүнүчтөрү минималдуу алуу босоголоруна, стандарттык кайра иштетүү текшерүүсүнө жана аймактык салык эрежелерине ылайык келет.\n\n3. ПЛАТФОРМА АКЫСЫ ЖАНА ОПЕРАЦИЯЛЫК ЧЫГЫМДАРЫ\n- Codex сервердик инфраструктураны, булуттагы маалыматтарды сактоону, төлөм процессорлорунун комиссияларын жана функцияларды үзгүлтүксүз тейлөөнү жабуу үчүн стандарттык платформа акысын сактап калат.\n\n4. ЖООПКЕРЧИЛИКТИ ТАРТУУ\n- Колдонуучу тарабынан түзүлгөн бардык окуялар, комментарийлер жана талкуулар алардын авторлорунун гана көз караштарын билдирет.\n- Codex кызмат үзгүлтүксүз же катасыз болоруна кепилдик бербейт, бирок максималдуу ишенимдүүлүккө жана маалыматтардын бүтүндүгүнө умтулат.';

  @override
  String get webGuestBannerText =>
      'Codexтеги окуяларды жана бөлүмдөрдү окуу үчүн кириңиз.';

  @override
  String get storyPricingSettings => 'Окуянын баа орнотуулары';

  @override
  String get manageStory => 'Башкаруу';

  @override
  String get notificationsSeoDesc => 'Codex эскертмелери жана пикир борбору.';

  @override
  String get notificationsSubtitle =>
      'Окуяларыңыз, окууларыңыз жана коомчулуктун жарыялары боюнча аракет';

  @override
  String get markAllReadSuccess => 'Бардык эскертмелер окулду деп белгиленген.';

  @override
  String get supportAndFeedback => 'Колдоо & Пикир';

  @override
  String get noNotificationsYet => 'Азырынча билдирмелер жок.';

  @override
  String get contactCodexTeam => 'Codex командасы менен байланышыңыз';

  @override
  String get contactCodexTeamDesc =>
      'Пикириңизди, функциялык идеяларыңызды же техникалык көйгөйлөрүңүздү биз менен бөлүшүңүз.';

  @override
  String get feedbackSentSuccess => 'Пикириңиз ийгиликтүү жөнөтүлдү. Рахмат!';

  @override
  String get loginToViewNotifications => 'Билдирмелериңизди көрүү үчүн кириңиз';

  @override
  String get leaderboardSeoDesc =>
      'Codex Leaderboard: Жогорку даражалуу жазуучулар, тренддеги чыгармалар жана эң активдүү окурмандар.';

  @override
  String get leaderboardSubtitle =>
      'Эң мыкты жазуучулар, тренддеги чыгармалар жана Codexтин эң активдүү окурмандары';

  @override
  String get metricReads => 'окуйт';

  @override
  String get liste => 'Тизме';

  @override
  String get alinti => 'Цитата';

  @override
  String get kategorilerVeKanallar => 'Категориялар жана каналдар';

  @override
  String get tartismaBaslatAciklama =>
      'Коомчулук менен ой бөлүшүңүз, суроолорду бериңиз же теорияларды талкуулаңыз.';

  @override
  String get reklamKoduHtmlScript =>
      'Жарнама коду (HTML / Script / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'тез жарыялоо үчүн';

  @override
  String get gundemdekiKonular => 'Жаңы темалар';

  @override
  String get ilkTartismayiSenBaslat =>
      'Бул жерде азырынча эч кандай тема ачыла элек. Талкууну биринчилерден болуп баштаңыз!';

  @override
  String get etiketEkleHint =>
      'Тегдерди кошуу (мисалы, #фантазия, #каармандар)...';

  @override
  String get tartismaIcerigi => 'Талкуунун мазмуну';

  @override
  String get hikayeBagla => 'Окуяны тиркөө';

  @override
  String get reklamKoduHint =>
      '<script>...</script> же <ins class=\'adsbygoogle\'>...</ins> кодуңузду бул жерге чаптаңыз';

  @override
  String get inceleDetay => 'Изилдөө';

  @override
  String get sohbetlerdeAra => 'Чаттардан издөө...';

  @override
  String get bannerBaslik => 'Баннердин аталышы';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Вебсайтта түпнуска жана скрипттик жарнамаларды жайгаштырууну иштетет.';

  @override
  String get saatOnce => 'саат мурун';

  @override
  String get lutfenBirBaslikGirin => 'Сураныч, аталыш киргизиңиз';

  @override
  String get sponsorlu => 'Демөөрчүлүк кылган';

  @override
  String get sponsorluIcerik => 'Демөөрчүлүк Мазмун';

  @override
  String get gorsel => 'Сүрөт';

  @override
  String get kanallardaAra => 'Каналдардан издөө...';

  @override
  String get sen => 'сен';

  @override
  String get tartismaBasariylaOlusturuldu => 'Талкуу ийгиликтүү жарыяланды!';

  @override
  String get oku => 'Оку';

  @override
  String get tartismaIcerikHint =>
      'Сиздин оюңуз кандай? Толук маалыматты бул жерге жазыңыз...';

  @override
  String get hikayeSec => 'Окуяны тандаңыз';

  @override
  String get tartismaBasligiHint =>
      'Негизги теманы кыскача ынанымдуу аталыш жазыңыз...';

  @override
  String get sponsorluIcerikAciklama =>
      'Коомдоштугубуз үчүн тандалып алынган сунуштар жана жарыялоочулардын жарыялары.';

  @override
  String get baglantiPanoyaKopyalandi => 'Шилтеме алмашуу буферине көчүрүлдү!';

  @override
  String get haftaninYazarlari => 'Аптанын жазуучулары';

  @override
  String get egik => 'курсив';

  @override
  String get birHataOlustu => 'Ката кетти';

  @override
  String get teoriVeInceleme => 'Теория жана карап чыгуу';

  @override
  String get yenile => 'Жаңылоо';

  @override
  String get gorselEkle => 'Сүрөт кошуу';

  @override
  String get ayarlarBasariylaKaydedildi => 'Орнотуулар ийгиликтүү сакталды!';

  @override
  String get lutfenBirIcerikGirin => 'Сураныч, талкуунун мазмунун киргизиңиз';

  @override
  String get yazarlarYukleniyor => 'Жазуучулар жүктөлүүдө...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Ыңгайлаштырылган демөөрчү / Жарнама баннеринин жөндөөлөрү';

  @override
  String get sonucBulunamadi => 'Эч натыйжа табылган жок';

  @override
  String get ornekBannerAciklama =>
      'мис.: Биздин жаңы фантастикалык серияларды азыр табыңыз!';

  @override
  String get yeniBirTartismaBaslat => 'Жаңы талкууну баштаңыз';

  @override
  String get iptal => 'Жокко чыгаруу';

  @override
  String get dakikaOnce => 'мүнөт мурун';

  @override
  String get mesajlar => 'Кабарлар';

  @override
  String get toplulukKurallariKisa =>
      'Урматтуу тилди колдонуңуз, бузукулар жөнүндө эскертиңиз жана автордук укукту сыйлаңыз.';

  @override
  String get ornekBannerBaslik => 'мис.: Аптанын тандалган китеби';

  @override
  String get birKanalSecin => 'Каналды тандаңыз';

  @override
  String get reklamAyarlariniKaydet => 'Жарнама жөндөөлөрүн сактоо';

  @override
  String get bannerHedefBaglanti => 'Баннер максаттуу шилтемеси (URL)';

  @override
  String get kanallar => 'Каналдар';

  @override
  String get reklamlariEtkinlestir => 'Жарнамаларды иштетүү';

  @override
  String get tartismaBasligi => 'Талкуунун аталышы';

  @override
  String get kalin => 'Bold';

  @override
  String get hikayeAraHint => 'Окуянын аталышын же авторун издөө...';

  @override
  String get bagliHikaye => 'Тиркелген окуя';

  @override
  String get yeniBirSohbetBaslatin =>
      'Окурман же жазуучу менен баарлашууну баштоо үчүн жаңы билдирүү баскычын издеңиз же колдонуңуз.';

  @override
  String get tartismayiYayinla => 'Талкууну жарыялоо';

  @override
  String get profil => 'Профиль';

  @override
  String get yazarlikTavsiyesi => 'Жазуу боюнча кеңеш';

  @override
  String get kod => 'Code';

  @override
  String get reklamYonetimi => 'Жарнамаларды башкаруу';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Коомчулук менен пикириңизди, теорияңызды же суроолоруңузду бөлүшүңүз...';

  @override
  String get reklamYonetimiAciklama =>
      'Вебсайттагы жарнама жана демөөрчү мейкиндиктерди конфигурациялаңыз.';

  @override
  String get toplulukKurallari => 'Коомчулуктун эрежелери';

  @override
  String get hikayeHakkinda => 'Окуя жөнүндө';

  @override
  String get bannerAciklama => 'Баннердин сүрөттөлүшү';

  @override
  String get bannerGorselUrl => 'Баннер сүрөтү URL';

  @override
  String get direktMesajlar => 'Түз билдирүүлөр';

  @override
  String get kesfet => 'Изилдөө';

  @override
  String get birSohbetSecin => 'Чат тандаңыз';

  @override
  String get pulseSixtyLanguagesLiterature => '60 тилдеги адабият';

  @override
  String get pulseAudioStoriesAndNarration => 'Аудио аңгемелер жана баяндоо';

  @override
  String get pulseInteractiveAndCoAuthored => 'Интерактивдүү жана көп авторлуу';

  @override
  String get pulseWriterAndReaderClubs => 'Жазуучулар жана окурмандар клубдары';

  @override
  String get appleSignInAdminTitle => 'Apple менен кирүү';

  @override
  String get appleSignInAdminSubtitle =>
      'Веб жана мобилдик колдонуучулар үчүн Apple менен кирүү опциясын көрсөтүү же жашыруу.';

  @override
  String get secureAuthNote =>
      'Коопсуз жана шифрленген кирүү • Купуялыгыңыз корголгон';

  @override
  String get kitapKulubu => 'Китеп клубу';

  @override
  String get yazarlikTavsiyeleri => 'Жазуу кеңештери';

  @override
  String get karakterAnalizi => 'Каарманды талдоо';

  @override
  String get evrenTasarimi => 'Дүйнө куруу';

  @override
  String get sesliHikayeler => 'Аудио аңгемелер';

  @override
  String get codexUyesi => 'Codex мүчөсү';

  @override
  String get tartisma => 'Талкуу';

  @override
  String get tumAkis => 'Бардык түрмөктөр';

  @override
  String get populerVeTrend => 'Популярдуу жана тренд';

  @override
  String get benimBasliklarim => 'Менин темаларым';

  @override
  String get okur => 'Окурман';

  @override
  String get anladim => 'TUSUNDUM';

  @override
  String get baglantiyiKopyala => 'Шилтемени көчүрүү';

  @override
  String get tartisBaglantiKopyalandi => 'Талкуулоо шилтемеси көчүрүлдү!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Бул комментарийди өчүрүүнү каалайсызбы?';

  @override
  String get yorumuSil => 'Комментарийди өчүрүү';

  @override
  String get userProfileNotFoundDesc =>
      'Сиз издеген колдонуучу профили жок же өчүрүлгөн.';

  @override
  String get accountDeleted => 'Аккаунт өчүрүлдү';

  @override
  String get accountDeletedDesc =>
      'Бул колдонуучу аккаунтун өчүргөн же аккаунт активдүү эмес.';

  @override
  String get yazaraAboneOl => 'Автиорго жазылуу';

  @override
  String get jetonPaketleri => 'Монета пакеттери';

  @override
  String get codyBaglantisiKopyalandi => 'Cody\'s шилтемеси көчүрүлдү!';

  @override
  String get seckinIcerik => 'Премиум мазмун';

  @override
  String get yazarProfilineGit => 'ПРОФИЛГЕ ӨТҮҮ';

  @override
  String get kayitliKitaplar => 'Сакталган окуялар';

  @override
  String get kutuphanemdeAraHint => 'Китепканадан издөө (аталышы, автору)...';

  @override
  String get sonEklenenler => 'Жакында кошулгандар';

  @override
  String get sonOkunanlar => 'Жакында окулгандар';

  @override
  String get dilVeBolge => 'Тил жана аймак';

  @override
  String get gorselIipucu => 'Сүрөт кеңеши';

  @override
  String get galeriyiAc => 'Галереяны ачуу';

  @override
  String get versiyon => 'Версия';

  @override
  String get bugunKatildin => 'Бүгүн кошулду';

  @override
  String get bugunKatildi => 'Бүгүн кошулду';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Сиз азырынча эч бир авторго жазыла элексиз.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Сүйүктүү авторлоруңузду колдоо үчүн аларга жазылсаңыз болот.';

  @override
  String get toplamAbonelik => 'Жалпы жазылуулар';

  @override
  String get sizeOzelAvantajlar => 'Сиздин өзгөчө артыкчылыктарыңыз:';

  @override
  String get bolumOkundu => 'бөлүм окулду';

  @override
  String get kararSorusu => 'Чечим суроосу';

  @override
  String get kararSorusuOrnek => 'Мис: Сара эшикти ачышы керекпи?';

  @override
  String get henuzAbonenizBulunmuyor => 'Сизде азырынча жазылуучулар жок.';

  @override
  String get satinAlAction => 'САТЫП АЛУУ';

  @override
  String get tumunuSatinAl => 'Бардык бөлүмдөрдү сатып алуу';

  @override
  String get tumBolumleriTekSeferdeAc => 'Бардык бөлүмдөрдү бир убакта ачуу';

  @override
  String get tumBolumlerAcildi => 'Бардык бөлүмдөр ачылды! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'Баалар ийгиликтүү жаңыртылды! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Бөлүмдөрдүн жана массалык ачуунун бааларын орнотуңуз';

  @override
  String get yetersizBakiyeHata => 'Баланс жетишсиз же ката кетти.';

  @override
  String get readAction => 'Окуу';

  @override
  String get inceleAction => 'Көрүү';

  @override
  String get yeniListeOlustur => 'Жаңы тизме түзүү';

  @override
  String get koleksiyonOlusturuldu => 'Коллекция түзүлдү!';

  @override
  String get listeyiSil => 'Тизмени өчүрүү';

  @override
  String get listeSilindi => 'Тизме өчүрүлдү.';

  @override
  String get inLibrary => 'Китепканада';

  @override
  String get addToLibrary => 'Китепканага кошуу';

  @override
  String get harikaExclamation => 'Азаматсыз!';

  @override
  String get abonelereSunulanAvantajlar => 'Жазылуучулар үчүн артыкчылыктар:';

  @override
  String get toplamAbone => 'Жалпы жазылуучулар';

  @override
  String get communityNewsHeadline => 'Коомдоштуктун деми';

  @override
  String get communityLiveBadge => 'ТҮЗ ЭФИР';

  @override
  String communityUserJoined(String name) {
    return '$name Codex коомуна кошулду! Кош келиңиз! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name өзүнүн биринчи китебин чыгарды: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name жаңы окуя бөлүштү: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» азыр трендде! 🔥';
  }

  @override
  String get communityJustNow => 'Жаңы эле';

  @override
  String get communityViewAction => 'Көрүү';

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
  String get exploreSubtitle => 'Окуяларды, ааламдарды жана авторлорду ачыңыз';

  @override
  String get popularGenres => 'Популярдуу жанрлар';

  @override
  String get genresCountSuffix => 'Жанрлар';

  @override
  String get curatedBadge => 'Тандалган';

  @override
  String get topTenBadge => 'ТОП 10';

  @override
  String get trendingRankBadge => 'ТРЕНДДЕ';

  @override
  String get storyCountUnit => 'чыгарма';

  @override
  String get codexOriginalBadge => 'CODEX ТҮПНУСКА';

  @override
  String get newReleases => 'Жаңы чыгарылыштар';

  @override
  String get popularAuthors => 'Популярдуу авторлор';

  @override
  String get anonymousUser => 'Аноним';

  @override
  String get newBadge => 'ЖАҢЫ';

  @override
  String get chapterDecisionPoll => 'БАПТЫН АЯГЫНДАГЫ ЧЕЧИМ СУРАМЖЫЛООСУ';

  @override
  String get pollClosed => 'Аяктады';

  @override
  String pollSubtitleDesc(int count) {
    return 'Автор кийинки бапты эң көп добуш алган тандоого жараша жаза алат • $count добуш';
  }

  @override
  String pollVoteCount(int count) {
    return '$count добуш';
  }

  @override
  String get endOfChapterPollTitle =>
      'Баптын аягындагы чечим / болжолдоо сурамжылоосу';

  @override
  String get addEndOfChapterPoll => 'Баптын аягына сурамжылоо кошуу';

  @override
  String get endOfChapterPollDesc =>
      'Окурмандар баптын аягында окуянын жүрүшүнө добуш бере алышат.';

  @override
  String get updateChapterAndPollDesc =>
      'Өзгөртүүлөрдү жана сурамжылоо жөндөөлөрүн жаңыртуу.';

  @override
  String get pollBadge => 'Сурамжылоо';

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
