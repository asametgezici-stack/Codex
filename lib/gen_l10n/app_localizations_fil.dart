// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get appName => 'Codex';

  @override
  String get codyTitle => 'kay Cody';

  @override
  String get codySubtitle =>
      'Maghanap ng mga bagong kwento sa pamamagitan ng pag-swipe';

  @override
  String get publish => 'I-publish';

  @override
  String get selectStoryOptional => '1. Piliin ang Kwento (Opsyonal)';

  @override
  String get noStoryNeeded =>
      'Hindi mo kailangang i-link ang iyong post sa isang kuwento.';

  @override
  String get independentPost => 'Independent Post';

  @override
  String get selectColor => 'Piliin ang Kulay';

  @override
  String get sendMessage => 'Ipadala bilang Mensahe';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nNatuklasan ko ang mahusay na Cody na ito sa Codex app! ✨\nI-download ngayon: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Gumawa ng Cody';

  @override
  String get livePreview => 'LIVE PREVIEW';

  @override
  String get quoteHint => 'Sumulat ng isang kapansin-pansing quote dito...';

  @override
  String get gradientPresets => 'Gradient Preset';

  @override
  String get codySuccess => 'Matagumpay na naidagdag si Cody! 🎉';

  @override
  String get codyEmpty => 'Wala pang Codys.';

  @override
  String get saved => 'Nai-save';

  @override
  String get savedTeasersSubtitle => 'Ang iyong mga naka-save na post';

  @override
  String get noSavedTeasers => 'Hindi ka pa nagse-save ng anumang mga post.';

  @override
  String get readingList => 'LISTAHAN NG PAGBASA';

  @override
  String get premiumMembership => 'Premium Membership';

  @override
  String get premiumBenefit => 'Walang limitasyong pagbabasa at pagsusulat';

  @override
  String get readingHistory => 'Kasaysayan ng Pagbasa';

  @override
  String get coinStore => 'Tindahan ng barya';

  @override
  String get dayMode => 'Day Mode';

  @override
  String get nightMode => 'Night Mode';

  @override
  String get helpSupport => 'Tulong at Suporta';

  @override
  String get shareApp => 'Ibahagi ang App';

  @override
  String get viewProfile => 'Tingnan ang Profile';

  @override
  String get shareAppText =>
      'Codex - Platform sa Pagbasa at Pagsulat ng Kwento\n\nTumuklas ng libu-libong mga kuwento, magsulat ng iyong sarili!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Tuklasin';

  @override
  String get noDiscoverContent => 'Wala pang content na matutuklasan.';

  @override
  String sharedTeaser(String title) {
    return 'Nagbahagi ng Cody: $title';
  }

  @override
  String sentTo(String name) {
    return 'Ipinadala sa $name';
  }

  @override
  String get sendToFriend => 'Ipadala sa Kaibigan';

  @override
  String get searchFriend => 'Maghanap ng mga kaibigan...';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Kanselahin';

  @override
  String get delete => 'Tanggalin';

  @override
  String error(String errorMessage) {
    return 'Error: $errorMessage';
  }

  @override
  String get loading => 'Naglo-load...';

  @override
  String get trendingStories => 'Mga Trending na Kwento 🔥';

  @override
  String get bestOfWeek => 'Pinakamahusay sa Linggo';

  @override
  String get bestOfWeekDesc => 'Karamihan sa mga nagbabasa ngayong linggo';

  @override
  String get hiddenGems => 'Mga Hidden Gems';

  @override
  String get hiddenGemsDesc => 'Naghihintay na matuklasan';

  @override
  String get shortAndSweet => 'Maikli at Matamis';

  @override
  String get shortAndSweetDesc =>
      'Mga kwentong maaari mong tapusin sa isang upuan';

  @override
  String get featuredCollections => 'Mga Itinatampok na Koleksyon';

  @override
  String get freshAuthors => 'MGA FRESH AUTHORS 🌟';

  @override
  String get waitingToBeDiscovered => 'NAGHIHINTAY NA MATUKLA 💎';

  @override
  String get whatsYourMood => 'Ano ang iyong kalooban?';

  @override
  String get moodSad => 'Malungkot';

  @override
  String get moodExciting => 'Nakatutuwa';

  @override
  String get moodRomantic => 'Romantiko';

  @override
  String get moodScary => 'Nakakatakot';

  @override
  String get moodRelaxing => 'Nakakarelax';

  @override
  String get moodMysterious => 'Mahiwaga';

  @override
  String get moodFunny => 'Nakakatuwa';

  @override
  String get processing => 'Pinoproseso...';

  @override
  String get save => 'I-save';

  @override
  String get update => 'Update';

  @override
  String get add => 'Idagdag';

  @override
  String get close => 'Isara';

  @override
  String get send => 'Ipadala';

  @override
  String get share => 'Ibahagi';

  @override
  String get message => 'Mensahe';

  @override
  String get linkCopied => 'Nakopya ang link sa clipboard';

  @override
  String get edit => 'I-edit';

  @override
  String get remove => 'Alisin';

  @override
  String get unknown => 'Hindi alam';

  @override
  String get status => 'Katayuan';

  @override
  String get reject => 'Tanggihan';

  @override
  String get pay => 'Magbayad';

  @override
  String get price => 'Presyo';

  @override
  String get yes => 'Oo';

  @override
  String get no => 'Hindi';

  @override
  String get all => 'Lahat';

  @override
  String loginFailed(String error) {
    return 'Nabigo ang pag-log in: $error';
  }

  @override
  String generalError(String message) {
    return 'Pangkalahatang Error: $message';
  }

  @override
  String get googleUser => 'Gumagamit ng Google';

  @override
  String get defaultBioReader => 'Hello, bagong reader ako!';

  @override
  String get defaultBioWriter => 'Hello, ako ay isang bagong manunulat!';

  @override
  String get fillAllFields => 'Mangyaring punan ang lahat ng mga patlang.';

  @override
  String get ageRestrictionError =>
      'Dapat ay hindi bababa sa 13 taong gulang ka upang magamit ang app na ito.';

  @override
  String get unknownError => 'May naganap na error, pakisubukang muli.';

  @override
  String get login => 'Mag-login';

  @override
  String get signup => 'Mag-sign Up';

  @override
  String get email => 'Email';

  @override
  String get invalidEmail => 'Naglagay ka ng di-wastong email address.';

  @override
  String get username => 'Username';

  @override
  String get usernameHint => 'Hal: bookworm';

  @override
  String get usernameLengthError => 'Hindi bababa sa 4 na character.';

  @override
  String get usernameSpaceError => 'Hindi maaaring maglaman ng mga puwang.';

  @override
  String get password => 'Password';

  @override
  String get passwordLengthError => 'Hindi bababa sa 6 na character.';

  @override
  String get gender => 'Kasarian';

  @override
  String get female => 'Babae';

  @override
  String get male => 'Lalaki';

  @override
  String get preferNotToSay => 'Mas piniling hindi sabihin';

  @override
  String get birthDate => 'Petsa ng Kapanganakan';

  @override
  String get select => 'Pumili';

  @override
  String get or => 'o';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Walang account? Mag-sign Up';

  @override
  String get haveAccountLogin => 'Mayroon ka nang account? Mag-login';

  @override
  String get oneLastStep => 'Isang huling hakbang! 🎉';

  @override
  String get completeInfoToContinue =>
      'Kumpletuhin ang iyong impormasyon upang magpatuloy.';

  @override
  String get chooseUsername => 'Piliin ang Username';

  @override
  String get completeRegistration => 'Kumpletuhin ang Pagpaparehistro';

  @override
  String get loginNeededTitle => 'Kinakailangan ang Pag-login';

  @override
  String get loginNeededSubtitle =>
      'Kailangan mong mag-log in upang maisagawa ang pagkilos na ito.';

  @override
  String get signInWithGoogle => 'Mag-sign in gamit ang Google';

  @override
  String get signInWithApple => 'Mag-sign in gamit ang Apple';

  @override
  String get otherLoginOptions => 'Iba pang Mga Opsyon sa Pag-login';

  @override
  String get writerPortal => 'PORTAL NG MANUNULAT';

  @override
  String get continuingStories => 'NAGPAPATULOY';

  @override
  String get completedStories => 'KUMPLETO';

  @override
  String get saving => 'NAGTITIPON...';

  @override
  String get storyPublished => 'STORY PUBLISHED!';

  @override
  String get draftCreated => 'DRAFT NILIKHA!';

  @override
  String get writeNewStory => 'MAGSULAT NG BAGONG KWENTO';

  @override
  String get noCompletedStories => 'Wala ka pang nakumpletong kwento.';

  @override
  String get noStoriesYet => 'Wala ka pang kwento.';

  @override
  String get untitled => 'WALANG PAMAGAT';

  @override
  String get draft => 'DRAFT';

  @override
  String get createNewStory => 'GUMAWA NG BAGONG KWENTO';

  @override
  String get create => 'GUMAWA';

  @override
  String get selectCover => 'PUMILI NG COVER';

  @override
  String get storyTitleLabel => 'PAMAGAT NG KWENTO';

  @override
  String get categoriesLabel => 'MGA KATEGORYA (PILING 1 LAMANG)';

  @override
  String get selectCategory => 'PUMILI NG KATEGORYA';

  @override
  String get selectCategorySingle => 'PUMILI NG KATEGORYA (1 LANG)';

  @override
  String get heroes => 'MGA BAYANI';

  @override
  String get addCharacterName => 'MAGDAGDAG NG CHARACTER NAME';

  @override
  String get targetAudience => 'TARGET AUDIENCE';

  @override
  String get adultLabel => 'MATANDA (18+)';

  @override
  String get descriptionIntro => 'DESCRIPTION / INTRO';

  @override
  String get writeIntroWithAI => 'Sumulat ng Intro gamit ang AI';

  @override
  String get summaryHint =>
      'Sumulat ng intro o buod na umaakit sa mga mambabasa...';

  @override
  String get addTagHint => 'Magdagdag ng Tag (Pindutin ang Enter)';

  @override
  String get copyrights => 'MGA COPYRIGHT';

  @override
  String get copyrightType => 'URI NG COPYRIGHT';

  @override
  String get allRightsReserved => 'Lahat ng Karapatan ay Nakalaan';

  @override
  String get allRightsReservedDesc =>
      'Pagmamay-ari ng may-akda ang lahat ng karapatan sa gawaing ito. Walang bahagi nito ang maaaring kopyahin nang walang pahintulot.';

  @override
  String get publicDomain => 'Pampublikong Domain';

  @override
  String get publicDomainDesc =>
      'Ang gawaing ito ay walang mga paghihigpit sa copyright. Maaaring gamitin, baguhin, at ipamahagi ito ng sinuman.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (Attribution)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Maaaring ibahagi at iangkop ng iba ang gawaing ito hangga\'t nagbibigay sila ng naaangkop na kredito sa may-akda.';

  @override
  String get creativeCommonsNonCommercial =>
      'Creative Commons (Non-Commercial)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Maaaring ibahagi at ibagay ng iba ang gawaing ito para sa mga layuning hindi pangkomersyal lamang, nang may kredito.';

  @override
  String get copyrightAccept =>
      'Nabasa ko ang mga panuntunan sa copyright at sumasang-ayon ako na ang aking kuwento ay orihinal.';

  @override
  String get aiRequirementWarning =>
      'Pakilagay ang Pamagat, Kategorya at kahit isang Character para sa AI.';

  @override
  String get aiGenerating => 'Sinusulat ni AI ang story intro... 🤖';

  @override
  String get introCreated => 'Nagawa ang intro! ✨';

  @override
  String get aiNoResponse => 'Hindi makasagot si AI.';

  @override
  String get draftManagement => 'DRAFT MANAGEMENT';

  @override
  String get published => 'NA-publish';

  @override
  String get completed => 'KUMPLETO';

  @override
  String get storyCompletedMsg =>
      'Ang kwento ay mamarkahan bilang KUMPLETO.\nIto ay nagpapakita na ang kuwento ay tapos na at walang bagong kabanata na darating.\n\nAng kwento ay lilipat sa tab na \'Nakumpleto\'.';

  @override
  String get storyContinuingMsg =>
      'Ang kuwento ay mamarkahan bilang ONOING at ililipat sa \'Ongoing\' na tab.';

  @override
  String get completeStoryQuestion => 'Kumpletong Kuwento?';

  @override
  String get continueStoryQuestion => 'Ipagpatuloy ang Kwento?';

  @override
  String get storyCompletedSuccess => 'Kumpleto na ang kwento! 🎉';

  @override
  String get storyReactivated => 'Muling na-activate ang kwento.';

  @override
  String get editStoryDetails => 'I-edit ang Mga Detalye ng Kwento';

  @override
  String get isStoryPaidQuestion => 'Mababayaran ba ang kwentong ito?';

  @override
  String get publishing => 'Pina-publish...';

  @override
  String get storyPublishedSuccess => 'Nai-publish ang Kuwento!';

  @override
  String get chapterUpdated => 'Updated ang chapter!';

  @override
  String get chapterAdded => 'Idinagdag ang Kabanata';

  @override
  String get wordCountBonus => '🌟 1000+ salita! Mga puntos na nakuha.';

  @override
  String get chapterDeleted => 'Tinanggal ang kabanata.';

  @override
  String get deleteStoryQuestion => 'I-delete ang STORY?';

  @override
  String get deleteStoryWarning =>
      'Ang pagkilos na ito ay hindi maaaring i-undo.\n\n- Ang kwento ay tatanggalin mula sa database.\n- Lahat ng mga kabanata ay tatanggalin.\n- Ito ay aalisin sa mga aklatan ng mga mambabasa.\n\nSigurado ka ba?';

  @override
  String get yesDelete => 'Oo, Tanggalin';

  @override
  String get generalStats => 'PANGKALAHATANG STATS';

  @override
  String get totalWords => 'KABUUANG MGA SALITA';

  @override
  String get totalComments => 'KABUUANG KOMENTO';

  @override
  String get totalLikes => 'TOTAL LIKES';

  @override
  String get readDuration => 'DURATION NG PAGBASA';

  @override
  String get chapterInteractionAnalysis => 'CHAPTER INTERACTION ANALYSIS';

  @override
  String get mostRatedChapter => 'PINAKA RATE CHAPTER';

  @override
  String get mostCommentedChapter => 'MOST COMMENTED CHAPTER';

  @override
  String get scopeAnalysis => 'PAGSUSURI SA SAKLAW';

  @override
  String get longestChapter => 'PINAKAMAHABANG KABANATA';

  @override
  String get shortestChapter => 'PINAKA MAIKLING KABANATA';

  @override
  String get noData => 'Walang Data';

  @override
  String get noChaptersAdded => 'WALANG CHAPTERS ADDED PA.';

  @override
  String get scheduled => 'Naka-iskedyul';

  @override
  String get publishToAddChapters =>
      'I-PUBLISH MUNA ANG STORY PARA MAGDAGDAG NG MGA CHAPTER.';

  @override
  String get writeNewChapter => 'SUMULAT NG BAGONG KABANATA';

  @override
  String get untitledChapter => 'Walang Pamagat na Kabanata';

  @override
  String get editorLoadError => 'Error sa pag-load ng editor';

  @override
  String get chapterUpper => 'KABANATA';

  @override
  String get aiWriterAssistant => '✨ AI Writer Assistant';

  @override
  String get continueStory => 'Ituloy ang Kwento';

  @override
  String get aiContinueDesc =>
      'Sinusuri ang mga nakaraang kabanata at nagpapatuloy.';

  @override
  String get createDraftScene => 'Gumawa ng Draft / Eksena';

  @override
  String get aiDraftDesc =>
      'Magbigay ng paksa at mga karakter, bumuo ng eksena.';

  @override
  String get fixGrammar => 'Ayusin ang Grammar at Daloy';

  @override
  String get aiFixDesc => 'Ine-edit ang kasalukuyang teksto.';

  @override
  String get sceneCreator => 'Tagalikha ng Eksena';

  @override
  String get sceneTopic => 'Eksena Paksa / Pangyayari';

  @override
  String get sceneTopicHint =>
      'Hal: Nakahanap si Ahmed ng isang lumang dibdib...';

  @override
  String get sceneCharacters => 'Mga Tauhan sa Eksena';

  @override
  String get sceneCharactersHint => 'Hal: Ahmed, Ayse...';

  @override
  String get aiReadingHistory =>
      'Pagbabasa ng mga nakaraang kabanata at pagpapatuloy... 📖';

  @override
  String get storyContinued => 'Nagpatuloy ang kwento! ✨';

  @override
  String get turkish => 'Turkish';

  @override
  String get english => 'Ingles';

  @override
  String get russian => 'Ruso';

  @override
  String get german => 'Aleman';

  @override
  String get french => 'Pranses';

  @override
  String get spanish => 'Espanyol';

  @override
  String get italian => 'Italyano';

  @override
  String get aiThinking => 'Nag-iisip si AI... 🤖';

  @override
  String get added => 'Idinagdag';

  @override
  String get aiResults => 'Mga Resulta ng AI';

  @override
  String get publishingOptions => 'Mga Opsyon sa Pag-publish';

  @override
  String get publishNow => 'I-publish Ngayon';

  @override
  String get publishNowDesc => 'Ang kabanata ay makikita kaagad.';

  @override
  String get schedulePublish => 'Mag-iskedyul ng Pag-publish';

  @override
  String get schedulePublishDesc => 'Mag-scroll upang pumili ng petsa at oras.';

  @override
  String get selectDate => 'Piliin ang Petsa';

  @override
  String get deleteChapter => 'Tanggalin ang Kabanata';

  @override
  String get deleteChapterConfirm =>
      'Sigurado ka bang gusto mong tanggalin ang kabanatang ito?';

  @override
  String get draftSaved => 'Na-save ang draft.';

  @override
  String get editChapter => 'I-edit ang Kabanata';

  @override
  String get newChapter => 'Bagong Kabanata';

  @override
  String get chapterTitleLabel => 'Pamagat ng Kabanata';

  @override
  String wordCount(int count) {
    return '$count Mga Salita';
  }

  @override
  String get attention => 'PANSIN!';

  @override
  String get seederWarning =>
      'Magdaragdag ito ng 50 user at daan-daang kwento sa database. Magpatuloy?';

  @override
  String get seederSuccess => 'Matagumpay na nalikha ang data ng pagsubok!';

  @override
  String get fixingData => 'Inaayos ang data... Mangyaring maghintay.';

  @override
  String get dataFixed =>
      'Matagumpay na naayos ang data! Maaari kang maghanap ngayon.';

  @override
  String get logoUpdated => 'NA-UPDATE ANG LOGO!';

  @override
  String get logoReset => 'I-RESET SA DEFAULT LOGO.';

  @override
  String get paymentSuccess => 'MATAGUMPAY ANG PAGBAYAD.';

  @override
  String get requestRejected => 'REQUEST REJECTED';

  @override
  String get userVerified => 'NA-verify ng USER! BIGAY ANG BLUE TICK.';

  @override
  String get featuredLimitError =>
      'PWEDE KA LANG MAGDAGDAG NG 5 BOOKS TO SHOWCASE.';

  @override
  String get addedToFeatured => 'Idinagdag ang BOOK SA SHOWCASE!';

  @override
  String get removedFromFeatured => 'INALIS ANG LIBRO SA SHOWCASE!';

  @override
  String get addNewPackage => 'MAGDAGDAG NG BAGONG PACKAGE';

  @override
  String get editPackage => 'I-EDIT ANG PACKAGE';

  @override
  String get coinAmountHint => 'HALAGA NG COIN (EX: 100)';

  @override
  String get priceHint => 'PRICE (TL) (EX: 39.99)';

  @override
  String get deleteConfirmation => 'Tanggalin ang Kumpirmasyon';

  @override
  String get packageDeleteWarning => 'ANG PACKAGE NA ITO AY ALIS SA TINDAHAN.';

  @override
  String get adminPanel => 'ADMIN PANEL';

  @override
  String get dashboard => 'DASHBOARD';

  @override
  String get sales => 'BENTA';

  @override
  String get payments => 'MGA BAYAD';

  @override
  String get approvals => 'MGA PAGPAPATIBAY';

  @override
  String get store => 'TINDAHAN';

  @override
  String get showcase => 'SHOWCASE';

  @override
  String get settings => 'MGA SETTING';

  @override
  String get generalStatus => 'PANGKALAHATANG STATUS';

  @override
  String get totalRevenue => 'KABUUANG KITA';

  @override
  String get totalExpense => 'KABUUANG GASTOS';

  @override
  String get netProfit => 'NET PROFIT';

  @override
  String get totalSales => 'KABUUANG BENTA';

  @override
  String get paidRequests => 'BAYAD NA KAHILINGAN';

  @override
  String get databaseTools => 'MGA TOOL NG DATABASE';

  @override
  String get createTestData => 'GUMAWA NG TEST DATA (50 USER)';

  @override
  String get fixData => 'AYUSIN ANG KANILANG DATA (Magdagdag ng Mga Keyword)';

  @override
  String get searchNameOrEmail => 'HANAPIN ANG PANGALAN O EMAIL';

  @override
  String get noRecordFound => 'WALANG RECORD Natagpuan.';

  @override
  String get noRequests => 'WALANG Apela.';

  @override
  String get noPendingRequests => 'WALANG NABIBIBING Apela.';

  @override
  String get noEmail => 'WALANG EMAIL';

  @override
  String get noPackagesAdd => 'WALANG PACKAGES. ADD (+)';

  @override
  String get codexCoin => 'CODEX COIN';

  @override
  String get searchBookTitle => 'HANAPIN ANG PAMAGAT NG AKLAT...';

  @override
  String get bookNotFound => 'HINDI Natagpuan ang AKLAT.';

  @override
  String showcaseNumber(int number) {
    return 'Numero ng Showcase: $number';
  }

  @override
  String get addToShowcase => 'Idagdag SA SHOWCASE';

  @override
  String get full5of5 => 'BUONG (5/5)';

  @override
  String get appearanceLogo => 'Hitsura at LOGO';

  @override
  String get currentLogo => 'KASALUKUYANG LOGO';

  @override
  String get uploadLogo => 'MAG-UPLOAD NG LOGO';

  @override
  String get resetToDefault => 'I-reset SA DEFAULT';

  @override
  String logoSize(int size) {
    return 'LAKI NG LOGO: ${size}px';
  }

  @override
  String get themeColors => 'MGA KULAY NG TEMA';

  @override
  String get primaryColor => 'Pangunahing Kulay';

  @override
  String get backgroundColor => 'KULAY NG BACKGROUND';

  @override
  String get pickColor => 'Pumili ng Kulay';

  @override
  String get editorsChoice => 'PAGPILI NG EDITOR';

  @override
  String get readNow => 'BASAHIN MO NA';

  @override
  String get storiesOfTheDay => 'MGA KWENTO NG ARAW 📅';

  @override
  String get completedStoriesSection => 'KUMPLETO NA KWENTO ✅';

  @override
  String get codexPicks => 'MGA PINILI NG CODEX ✨';

  @override
  String get immersiveStories => 'IMMERSIVE NA KWENTO 😲';

  @override
  String get codexOriginals => 'MGA ORIHINAL NG CODEX';

  @override
  String get popularTrend => 'SIKAT at NAG-TRENDING';

  @override
  String get browseCategories => 'I-Browse ANG MGA KATEGORYA';

  @override
  String get homeTab => 'Bahay';

  @override
  String get exploreTab => 'MAG-EXPLORE';

  @override
  String get writeTab => 'Sumulat';

  @override
  String get libraryTab => 'LIBRARY';

  @override
  String get profileTab => 'PROFILE';

  @override
  String get codexAiEnabled => 'PINAKA-ENABLE ang CODEX AI';

  @override
  String get aiRequirementTitle => '💡 Mga Kinakailangan sa System';

  @override
  String get aiRequirementBody =>
      'Ang Codex AI ay isang high-performance intelligence na nagbibigay-daan sa real-time na pakikipag-ugnayan sa mga character ng kuwento. Para sa pinakamahusay na karanasan, inirerekomenda namin ang mga sumusunod na spec:';

  @override
  String get aiWarningRisk =>
      '⚠️ Babala: Maaaring makaranas ng lag o hindi inaasahang pag-crash ang mga device na nasa ibaba ng mga kinakailangan.';

  @override
  String get aiMinRam => '• Minimum na 4GB RAM (6GB+ inirerekomenda)';

  @override
  String get aiGpuRequired => '• GPU na may suporta sa OpenCL';

  @override
  String get startAiChat => 'Simulan ang AI Chat';

  @override
  String get writersOfWeek => 'MGA MANUNULAT NG LINGGO';

  @override
  String get mostActive => 'PINAKA AKTIBO';

  @override
  String get continueReading => 'IPATULOY ANG PAGBASA';

  @override
  String get whereYouLeftOff => 'Kung Saan Ka Umalis';

  @override
  String get noStories => 'Wala pang kwento.';

  @override
  String get writersFlow => 'Daloy ng mga Manunulat';

  @override
  String get storyDownloading => 'Dina-download ang Kwento...';

  @override
  String get downloadComplete => 'Kumpleto na ang pag-download!';

  @override
  String get deleteConfirmationTitle => 'Tanggalin?';

  @override
  String get deleteConfirmationBody =>
      'Ide-delete ang kwentong ito sa iyong device.';

  @override
  String get downloadsDeleted => 'Tinanggal ang Mga Download.';

  @override
  String get addedToLibrary => 'Idinagdag sa Library!';

  @override
  String get removedFromLibrary => 'Inalis sa Library.';

  @override
  String get offlineWarning => 'Walang internet at kwentong hindi na-download.';

  @override
  String get offlineSelectChapter =>
      'Offline Mode: Mangyaring pumili ng isang kabanata.';

  @override
  String get noChapters => 'Wala pang chapters.';

  @override
  String get chapter => 'Kabanata';

  @override
  String get chapters => 'Mga kabanata';

  @override
  String get chapterNotDownloaded => 'Ang kabanatang ito ay hindi na-download!';

  @override
  String get lockedChapter => 'Naka-lock na Kabanata';

  @override
  String get lockedContentWarning =>
      'Ito ay isang orihinal na nilalaman ng Codex. Dapat mong i-unlock para mabasa.';

  @override
  String get unlock => 'I-unlock';

  @override
  String get unlockCost => 'Halaga: 5 barya';

  @override
  String get chapterUnlockedEnjoy => 'Na-unlock ang Kabanata! Enjoy.';

  @override
  String get insufficientCoins => 'Hindi sapat na mga barya';

  @override
  String get insufficientCoinsBody =>
      'Wala kang sapat na balanse. Pumunta sa tindahan?';

  @override
  String get goToStore => 'Pumunta sa Store';

  @override
  String get tipSent => 'Naipadala ang Tip!';

  @override
  String get supportAuthor => 'Suporta sa May-akda';

  @override
  String get supportAuthorBody =>
      'Kung nagustuhan mo ang kwentong ito, maaari kang magpadala ng Coins upang suportahan ang may-akda.';

  @override
  String get likes => 'Mga gusto';

  @override
  String get comments => 'Mga komento';

  @override
  String get views => 'mga pananaw';

  @override
  String get readingTime => 'min basahin';

  @override
  String get offlineMode => 'Offline na Mode';

  @override
  String get storyDownloadedOfflineMsg =>
      'Ang kwentong ito ay na-download. Maaari mong simulan ang pagbabasa.';

  @override
  String get deleteOfflineData => 'Tanggalin ang Kwento (Offline na Data)';

  @override
  String get noInternetOrStoryNotFound =>
      'Walang internet o kwentong hindi nahanap.';

  @override
  String get author => 'May-akda';

  @override
  String get noSummary => 'Walang buod.';

  @override
  String get summary => 'Buod';

  @override
  String get characters => 'Mga bayani';

  @override
  String get adultWarning => 'MATANDA (18+)';

  @override
  String get general => 'Heneral';

  @override
  String get copyrightUnknown => 'Hindi Alam ang Copyright';

  @override
  String get startReading => 'Simulan ang Pagbasa';

  @override
  String get youMayAlsoLike => 'Maaari mo ring magustuhan';

  @override
  String get cost5Coins => 'Halaga: 5 barya';

  @override
  String get chapterUnlockedMsg => 'Na-unlock ang Kabanata! Enjoy.';

  @override
  String get tipSentMsg => 'Naipadala ang Tip!';

  @override
  String get downloadCompleteMsg => 'Kumpleto na ang pag-download!';

  @override
  String get insufficientBalance => 'HINDI SAPAT NA BALANSE';

  @override
  String get tipSentSuccess => 'TIP SENT! 🎉';

  @override
  String get chapterLockedTitle => 'Naka-lock ang Kabanata';

  @override
  String get chapterLockedDesc =>
      'Dapat mong i-unlock itong Codex Original chapter para mabasa.';

  @override
  String get unlockWith5Coins => 'I-unlock gamit ang 5 Coins';

  @override
  String get addInlineComment => 'Magdagdag ng Inline na Komento';

  @override
  String get commentedText => 'Nagkomento na Teksto:';

  @override
  String get yourComment => 'Iyong Komento:';

  @override
  String get writeYourOpinion => 'Isulat ang iyong opinyon...';

  @override
  String get saveComment => 'I-save ang Komento';

  @override
  String get inlineCommentSaved => 'Na-save ang inline na komento!';

  @override
  String get chapterComments => 'Mga Komento sa Kabanata';

  @override
  String get inlineComments => 'Mga Inline na Komento';

  @override
  String get beFirstToComment => 'Maunang magkomento!';

  @override
  String get noInlineComments =>
      'Wala pang inline na komento. Pumili ng teksto upang magdagdag ng isa!';

  @override
  String get writeChapterComment => 'Isulat ang iyong komento...';

  @override
  String get commentSent => 'Naipadala ang komento!';

  @override
  String get appearanceSettings => 'Mga Setting ng Hitsura';

  @override
  String get theme => 'Tema';

  @override
  String get dayTheme => 'Araw';

  @override
  String get sepiaTheme => 'Sepia';

  @override
  String get nightTheme => 'Gabi';

  @override
  String get fontSize => 'Laki ng Font';

  @override
  String get fontType => 'Uri ng Font';

  @override
  String get defaultFont => 'Default';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Monospace';

  @override
  String get supportWriterTitle => 'SUPPORT WRITER 🎁';

  @override
  String get supportWriterDesc =>
      'Magpadala ng mga barya upang pasalamatan ang may-akda.';

  @override
  String get editProfile => 'I-EDIT ANG PROFILE';

  @override
  String get setProfilePic => 'Itakda ang Larawan sa Profile';

  @override
  String get setCoverPic => 'Itakda ang Cover Picture';

  @override
  String get usernameError =>
      'Ang username ay dapat na hindi bababa sa 4 na character at walang mga puwang.';

  @override
  String get basicInfo => 'BATAYANG IMPORMASYON';

  @override
  String get displayName => 'DISPLAY NAME';

  @override
  String get usernameLabel => 'USERNAME';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'MGA DETALYE';

  @override
  String get location => 'LOKASYON';

  @override
  String get birthDateLabel => 'PETSA NG KApanganakan (DD-MM-YYYY)';

  @override
  String get writingStyle => 'Estilo ng Pagsulat';

  @override
  String get website => 'WEBSITE';

  @override
  String get favGenre => 'Paboritong Genre';

  @override
  String get updateFullStory => 'I-update ang Buong Kwento';

  @override
  String get updated => 'Na-update!';

  @override
  String get writerWallet => 'Wallet ng Manunulat 💰';

  @override
  String get pleaseLogin => 'Mangyaring mag-login.';

  @override
  String get walletNotFound => 'Hindi nakita ang data ng pitaka.';

  @override
  String get activateWallet => 'I-activate ang Wallet';

  @override
  String get totalEarnings => 'Kabuuang Kita';

  @override
  String get earned => 'Nakuha';

  @override
  String get commission => 'Komisyon';

  @override
  String get net => 'net';

  @override
  String get withdrawMoney => 'Mag-withdraw ng Pera';

  @override
  String get lastTransactions => 'Mga Huling Transaksyon';

  @override
  String get noTransactions => 'Wala pang transaksyon.';

  @override
  String get boughtChapter => 'bumili ng isang kabanata';

  @override
  String get withdrawalRequest => 'Kahilingan sa Pag-withdraw';

  @override
  String withdrawableAmount(double amount) {
    return 'Maaaring i-withdraw: $amount ₺';
  }

  @override
  String get fullName => 'Buong Pangalan';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Halaga (TL)';

  @override
  String get submitRequest => 'Isumite ang Kahilingan';

  @override
  String get requestReceived => 'Natanggap ang kahilingan sa withdrawal!';

  @override
  String get newFollower => 'Bagong Tagasubaybay 🎉';

  @override
  String get startedFollowingYou => 'nagsimula kang sundan!';

  @override
  String get unfollow => 'UNFOLLOW';

  @override
  String get follow => 'Sundin';

  @override
  String get weeklyRank => 'WEEKLY RANK';

  @override
  String youAreRanked(int rank) {
    return 'NAKA-RANKE KA #$rank';
  }

  @override
  String get readingStats => 'PAGBASA STATS';

  @override
  String get words => 'MGA SALITA';

  @override
  String get books => 'MGA LIBRO';

  @override
  String get points => 'MGA PUNTOS';

  @override
  String get streak => 'BALITA';

  @override
  String get badgeCollection => 'KOLEKSYON NG BADGE';

  @override
  String get favGenres => 'MGA PABORITO NA GENRE';

  @override
  String get viewTable => 'TINGNAN ANG TABLE';

  @override
  String get stories => 'MGA KWENTO';

  @override
  String get boards => 'MGA LUPON';

  @override
  String get achievements => 'MGA ACHIEVEMENTS';

  @override
  String get about => 'TUNGKOL SA';

  @override
  String get addNewPhoto => 'MAGDAGDAG NG BAGONG LARAWAN';

  @override
  String get uploading => 'Ina-upload...';

  @override
  String get boardEmpty => 'WALANG laman ang board';

  @override
  String get sharePhoto => 'IBAHAGI ANG LARAWAN';

  @override
  String get writeDescription => 'Sumulat ng paglalarawan...';

  @override
  String get fastUploadStarted => 'Nagsimula ang mabilis na pag-upload...';

  @override
  String get success => 'TAGUMPAY!';

  @override
  String get deletePhotoWarning =>
      'Ang larawang ito ay permanenteng tatanggalin mula sa iyong board.';

  @override
  String get photoDeleted => 'Na-delete ang larawan.';

  @override
  String get wordHunter => 'WORD HUNTER';

  @override
  String get chapterBeast => 'CHAPTER BEAST';

  @override
  String get masterWriter => 'MASTER WRITER';

  @override
  String get wordWizard => 'WORD WIZARD';

  @override
  String get commentator => 'COMMENTATOR';

  @override
  String get critic => 'KRITIKO';

  @override
  String get phenomenon => 'PENOMENA';

  @override
  String get explorer => 'EXPLORER';

  @override
  String get streakCatcher => 'STREAK CATCHER';

  @override
  String get librarian => 'LIBRARIAN';

  @override
  String noStoriesInCat(String category) {
    return 'Walang kwento sa \'$category\'.';
  }

  @override
  String get messages => 'Mga mensahe';

  @override
  String get noMessagesYet => 'Wala pang mensahe.';

  @override
  String get searchUser => 'Maghanap ng user...';

  @override
  String get userNotFound => 'Hindi nahanap ang user';

  @override
  String get noChatHistory => 'Walang kasaysayan. kamustahin! 👋';

  @override
  String get photoMessage => '📷 Larawan';

  @override
  String get writeMessage => 'Sumulat ng mensahe...';

  @override
  String get rooms => 'Mga silid';

  @override
  String get pinnedMessages => 'Mga Naka-pin na Mensahe';

  @override
  String slowModeHint(int count) {
    return 'Aktibo ang slow mode (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Mensahe sa $roomName...';
  }

  @override
  String get searchMessagesHint => 'Maghanap sa mga mensahe...';

  @override
  String get channelType => 'Uri ng Channel';

  @override
  String get generalChannel => 'Pangkalahatan (Lahat ay maaaring mag-post)';

  @override
  String get announcementChannel => 'Channel ng Anunsyo';

  @override
  String get onlyAdminsCanPost => 'Mga admin lang ang makakapagpost.';

  @override
  String get channelName => 'Pangalan ng Channel';

  @override
  String get readingBuddy => 'Nagbabasa Buddy';

  @override
  String get matchModeClosed => 'Isinara ang Match Mode';

  @override
  String get matchModeDesc =>
      'Paganahin ang sistema ng pagtutugma upang matugunan ang mga taong nagbabasa ng mga aklat na katulad mo.\n\nAng iyong mga larawan at interes ay magsisilbing iyong card.';

  @override
  String get startMatching => 'Simulan ang Pagtutugma';

  @override
  String get whoAreYouLookingFor => 'Sinong hinahanap mo?';

  @override
  String get everyone => 'lahat';

  @override
  String get matchFound => '🔥 Natagpuan ang tugma!';

  @override
  String matchedWith(String name) {
    return 'Nagtugma ka sa $name!';
  }

  @override
  String get startChattingDesc =>
      'Maaari kang magsimulang makipag-chat sa screen ng Mga Mensahe.';

  @override
  String get keepSwiping => 'Patuloy na Mag-swipe';

  @override
  String get writeMessageBtn => 'Sumulat ng Mensahe';

  @override
  String get noOneLeft => 'Walang natitira sa ngayon.';

  @override
  String noOneInCat(String category) {
    return 'Walang natagpuan sa $category.';
  }

  @override
  String get resetHistoryRetry => 'I-reset ang Kasaysayan at Subukang Muli';

  @override
  String get sameBookReason => 'Nagbabasa ng Parehong Aklat 📖';

  @override
  String get commonInterestsReason => 'Mga Karaniwang Interes 🎭';

  @override
  String get discoverNewReason => 'Tumuklas ng Bago 👋';

  @override
  String get myLibrary => 'AKING LIBRARY';

  @override
  String get downloads => 'MGA DOWNLOAD';

  @override
  String get libraryEmpty =>
      'Walang laman ang library.\nMagdagdag ng mga kwento mula sa Explore!';

  @override
  String get downloadsEmpty =>
      'Walang mga download.\nMaaari mong i-download mula sa mga detalye ng kuwento.';

  @override
  String get deletingAllNotifications =>
      'Tinatanggal ang lahat ng notification...';

  @override
  String get noNotificationsToDelete =>
      'Walang mga notification na tatanggalin.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count na mga notification ay tinanggal.';
  }

  @override
  String deleteError(String error) {
    return 'Error sa pagtanggal: $error';
  }

  @override
  String get notifications => 'Mga abiso';

  @override
  String get deleteAllConfirm => 'Tanggalin Lahat';

  @override
  String get deleteAllWarning =>
      'Ang lahat ng mga notification ay tatanggalin. Sigurado ka ba?';

  @override
  String get profileInfoMissing =>
      'Nawawala ang impormasyon ng profile. Error sa pagpaparehistro ng notification.';

  @override
  String get noNotifications => 'Wala pang notification.';

  @override
  String get newChapterPrefix => 'Bagong Kabanata:';

  @override
  String get newInlineCommentTitle => 'Bagong Inline na Komento 💬';

  @override
  String commentedOnSelection(String name) {
    return 'Nagkomento si $name sa iyong pinili.';
  }

  @override
  String get deleteAccountWarning =>
      'Kung mag-log in ka sa loob ng 30 araw, maaari mong ibalik ang iyong account.\nPagkalipas ng 30 araw, ang lahat ng data ay PERMANENTENG MABUBURA.';

  @override
  String get continueBtn => 'MAGPATULOY';

  @override
  String get securityCheck => 'PAGSUSURI NG SEGURIDAD';

  @override
  String get enterPasswordConfirm =>
      'Mangyaring ipasok ang password upang kumpirmahin.';

  @override
  String get verificationRequest => 'KAHILINGAN SA VERIFICATION';

  @override
  String get verificationRequestDesc =>
      'Kinukumpirma mo ba na ang iyong account ay orihinal at kapansin-pansin?\n\nIsang kahilingan ang gagawin sa Admin Panel.';

  @override
  String get submitApplication => 'Isumite ang APPLICATION';

  @override
  String get applicationSent => 'Matagumpay na naipadala ang aplikasyon!';

  @override
  String get verifiedAccount => 'VERIFIED ACCOUNT';

  @override
  String get applicationUnderReview => 'APPLICATION UNDER REVIEW';

  @override
  String get requestVerification => 'HUMILING NG VERIFICATION';

  @override
  String get account => 'ACCOUNT';

  @override
  String get logout => 'LOGOUT';

  @override
  String get codexStore => 'Tindahan ng Codex 💎';

  @override
  String get webPaymentNotSupported =>
      'Hindi Sinusuportahan ang Pagbabayad sa Web';

  @override
  String get useMobileForCoins =>
      'Mangyaring gamitin ang aming mobile app upang bumili ng mga barya o manood ng mga ad.';

  @override
  String get paymentFailed => 'Nabigo ang pagbabayad.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Tagumpay! $amount Na-load ang mga barya.';
  }

  @override
  String get freeCoin => 'Libreng Barya';

  @override
  String get watchAdEarnCoin => 'Manood ng Ad, Kumita ng 1 Coin!';

  @override
  String get watch => 'PANOORIN';

  @override
  String get googlePlayPackages => 'Mga Pakete ng Google Play';

  @override
  String get appStorePackages => 'Mga Package ng App Store';

  @override
  String get productNotFound => 'Hindi nahanap ang produkto.';

  @override
  String get storeConnectionFailed => 'Nabigo ang koneksyon sa tindahan.';

  @override
  String get leaderboard => 'Leaderboard 🏆';

  @override
  String get metricWord => 'salita';

  @override
  String get metricRating => 'Rating';

  @override
  String get metricFollower => 'Tagasunod';

  @override
  String shareImageText(String url) {
    return 'Tingnan ito sa Codex app: $url';
  }

  @override
  String get ended => 'NATAPOS';

  @override
  String get continueReadingBtn => 'Magpatuloy sa Pagbabasa';

  @override
  String get newMatchGreeting => 'Ito ay isang Tugma! Kamusta 👋';

  @override
  String get ongoing => 'Patuloy';

  @override
  String get newStory => 'Bagong Kwento';

  @override
  String get categorySelectLabel => 'Pagpili ng Kategorya';

  @override
  String get youngAdult => 'Young Adult';

  @override
  String get newAdult => 'Bagong Matanda';

  @override
  String get adult => 'Matanda';

  @override
  String get createStoryTitle => 'Lumikha ng Kwento';

  @override
  String get createButton => 'Lumikha';

  @override
  String get coverSelect => 'Piliin ang Cover';

  @override
  String get pickCategory => 'Pumili ng Kategorya';

  @override
  String get addCharacterLabel => 'Magdagdag ng Character';

  @override
  String get targetAudienceLabel => 'Target na Audience';

  @override
  String get descriptionIntroLabel => 'Panimula / Paglalarawan';

  @override
  String get aiIntroButton => 'Sumulat ng Intro gamit ang AI';

  @override
  String get introHint => 'Ipakilala sa madaling sabi ang iyong kwento...';

  @override
  String get addTagLabel => 'Magdagdag ng Tag';

  @override
  String get copyrightsLabel => 'Mga copyright';

  @override
  String get copyrightTypeLabel => 'Uri ng Copyright';

  @override
  String get copyrightAcceptLabel =>
      'Tumatanggap ako ng mga copyright at panuntunan.';

  @override
  String get searchHint => 'Maghanap ng libro, paksa o tag...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Maghanap sa $categoryName...';
  }

  @override
  String get works => 'Gumagana';

  @override
  String get woman => 'Babae';

  @override
  String get man => 'Lalaki';

  @override
  String get startChatting => 'Simulan ang Chat';

  @override
  String get matchScreenTitle => 'Match Screen';

  @override
  String get filter => 'Salain';

  @override
  String get noMatchesLeft => 'Wala nang Tugma';

  @override
  String noMatchesFilter(String gender) {
    return 'Walang tugma sa $gender';
  }

  @override
  String get resetHistory => 'I-reset ang Kasaysayan';

  @override
  String get notSpecified => 'Hindi Tinukoy';

  @override
  String get catAction => 'Aksyon';

  @override
  String get catSciFi => 'Sci-Fi';

  @override
  String get catDystopia => 'Dystopian';

  @override
  String get catFantasy => 'Pantasya';

  @override
  String get catTeen => 'Teen Fiction';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Thriller';

  @override
  String get catMystery => 'Misteryo';

  @override
  String get catHorror => 'Horror';

  @override
  String get catWerewolf => 'Werewolf';

  @override
  String get catNonFiction => 'Non-Fiction';

  @override
  String get catHumor => 'Katatawanan';

  @override
  String get catParanormal => 'paranormal';

  @override
  String get catRomance => 'Romansa';

  @override
  String get catSpiritual => 'Espirituwal';

  @override
  String get catPoetry => 'Tula';

  @override
  String get catHistorical => 'Historical Fiction';

  @override
  String get catVampire => 'Bampira';

  @override
  String get catLiterary => 'Pampanitikan Fiction';

  @override
  String get catFanfic => 'Fanfic';

  @override
  String get catDrama => 'Drama';

  @override
  String get catFuturistic => 'Futuristic';

  @override
  String get catClassics => 'Mga klasiko';

  @override
  String get catBiography => 'Talambuhay';

  @override
  String get catPhilosophy => 'Pilosopiya';

  @override
  String get catNovella => 'novella';

  @override
  String get cantStopReading => 'Hindi Matigil sa Pagbabasa';

  @override
  String get home => 'Bahay';

  @override
  String get explore => 'Galugarin';

  @override
  String get write => 'Sumulat';

  @override
  String get library => 'Aklatan';

  @override
  String get profile => 'Profile';

  @override
  String get writersOfTheWeek => 'Mga Manunulat ng Linggo';

  @override
  String get downloaded => 'Na-download';

  @override
  String get emptyLibrary =>
      'Walang laman ang library. Magdagdag ng mga bagong kwento mula sa Explore.';

  @override
  String get emptyDownloads => 'Wala pang na-download na kwento.';

  @override
  String get sendTip => 'Magpadala ng Tip';

  @override
  String get profileTitle => 'Profile';

  @override
  String get followers => 'mga tagasubaybay';

  @override
  String get following => 'Sumusunod';

  @override
  String get readingLists => 'MGA KOLEKSYON';

  @override
  String get aboutMe => 'Tungkol sa Akin';

  @override
  String get joined => 'Sumali';

  @override
  String get logOut => 'LOGOUT';

  @override
  String get deleteAccount => 'Tanggalin ang Account';

  @override
  String get noWorksYet => 'Wala pang naibahaging gawa.';

  @override
  String get noReadingLists => 'Wala pang nagagawang reading list.';

  @override
  String get editProfileTitle => 'I-edit ang Profile';

  @override
  String get changeProfilePhoto => 'Baguhin ang Larawan sa Profile';

  @override
  String get changeCoverPhoto => 'Baguhin ang Cover Photo';

  @override
  String get enterUsername => 'Ipasok ang username';

  @override
  String get bioHint => 'Maikling ilarawan ang iyong sarili...';

  @override
  String get websiteHint => 'Link sa website o social media';

  @override
  String get locationHint => 'Lungsod, Bansa';

  @override
  String get saveChanges => 'I-save ang Mga Pagbabago';

  @override
  String get profileUpdated => 'Matagumpay na na-update ang profile!';

  @override
  String get uploadingImage => 'Ina-upload ang larawan...';

  @override
  String get imageUploadError => 'Error sa pag-upload ng larawan.';

  @override
  String get enterValidUrl => 'Mangyaring magpasok ng wastong URL.';

  @override
  String get createdBoards => 'Mga Nilikhang Lupon';

  @override
  String get earnedBadges => 'Mga Nakuhang Badge';

  @override
  String get totalPoints => 'Kabuuang Mga Puntos';

  @override
  String get userBio => 'User Bio';

  @override
  String get noBadgesYet => 'Wala pang badge na nakuha.';

  @override
  String get supportButton => 'Suporta';

  @override
  String get sendGift => 'Magpadala ng Regalo';

  @override
  String get gift => 'Regalo';

  @override
  String get supportConfirmTitle => 'Suporta sa Manunulat';

  @override
  String get supportConfirmMsg =>
      'Gusto mo bang magpadala ng Coins para suportahan ang kwentong ito?';

  @override
  String get giftSentThanks => 'Salamat sa iyong suporta! 🎁';

  @override
  String get onlineStatus => 'Online';

  @override
  String get offlineStatus => 'Offline';

  @override
  String get typingStatus => 'Nagta-type...';

  @override
  String lastSeen(String time) {
    return 'Huling nakita: $time';
  }

  @override
  String get typeSomething => 'Mag-type ng isang bagay...';

  @override
  String get deleteChatTitle => 'Tanggalin ang Chat';

  @override
  String get deleteChatConfirm =>
      'Ang chat na ito ay permanenteng tatanggalin. Sigurado ka ba?';

  @override
  String get blockUserTitle => 'I-block ang User';

  @override
  String get blockUserConfirm =>
      'Sigurado ka bang gusto mong i-block ang user na ito?';

  @override
  String get muteNotifications => 'I-mute ang Mga Notification';

  @override
  String get unmuteNotifications => 'I-unmute ang Mga Notification';

  @override
  String get yesterday => 'Kahapon';

  @override
  String get audioMessage => 'Mensahe sa Audio';

  @override
  String get videoMessage => 'video';

  @override
  String get fileMessage => 'file';

  @override
  String get markAllRead => 'Markahan ang lahat bilang nabasa na';

  @override
  String get clearAll => 'I-clear ang Lahat';

  @override
  String get notificationSettings => 'Mga Setting ng Notification';

  @override
  String newFollowerNotif(String name) {
    return 'Nagsimulang sundan ka ni $name.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return 'Nagustuhan ni $name ang iyong kuwento: $name';
  }

  @override
  String commentedNotif(String name) {
    return 'Nagkomento si $name sa iyong kwento.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Bagong Kabanata';
  }

  @override
  String get systemMessage => 'Mensahe ng System';

  @override
  String get earlier => 'Kanina';

  @override
  String get newNotif => 'Bago';

  @override
  String get monthlyRank => 'Buwanang Ranggo';

  @override
  String get allTimeRank => 'Lahat ng Panahon';

  @override
  String get topWriters => 'Mga Nangungunang Manunulat';

  @override
  String get topReaders => 'Mga Nangungunang Mambabasa';

  @override
  String get rankColumn => 'Ranggo';

  @override
  String get scoreColumn => 'Puntos';

  @override
  String get userColumn => 'Gumagamit';

  @override
  String get retention => 'Pagpapanatili';

  @override
  String get audience => 'Madla';

  @override
  String get avgReadingTime => 'Avg. Oras ng Pagbasa';

  @override
  String get readerRetention => 'Pagpapanatili ng Mambabasa';

  @override
  String get ageGroups => 'Mga Pangkat ng Edad';

  @override
  String get dailyReadsTitle => 'Pang-araw-araw na Pagbasa (Huling 14 na Araw)';

  @override
  String get noDailyData => 'Wala pang pang-araw-araw na data.';

  @override
  String get dailyDataDesc =>
      'Makakakita ka ng graph na nakabatay sa petsa dito habang nagsisimula ang mga pagbabasa.';

  @override
  String get noReadingData => 'Wala pang nagbabasa ng data.';

  @override
  String get readingDataDesc =>
      'Lalabas ang graph habang binabasa ng mga mambabasa ang mga kabanata.';

  @override
  String get realReadingStats =>
      'Mga istatistika ng totoong pagbasa ayon sa kabanata';

  @override
  String get noAudienceData => 'Hindi sapat na data ng audience.';

  @override
  String get audienceDataDesc =>
      'Lalabas ang data habang lumalaki ang audience.';

  @override
  String get writerSubscription => 'Subscription ng Manunulat';

  @override
  String get subscribe => 'MAG-SUBSCRIBE';

  @override
  String get subscribed => 'Naka-subscribe';

  @override
  String subscriptionInfo(int amount) {
    return 'Subscription: $amount Coin / Buwan';
  }

  @override
  String get subscribeConfirm => 'Gusto mo bang mag-subscribe?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Suportahan ang may-akda $name sa pamamagitan ng pag-subscribe buwan-buwan.\n\nHalaga: $name Barya';
  }

  @override
  String get insufficientCoinsSub =>
      'Hindi Sapat na Balanse. Pumunta sa tindahan?';

  @override
  String get subscriptionSuccess => 'Matagumpay na Naka-subscribe!';

  @override
  String get subscriptionRevenue => 'Nakikinabang sa bentahe ng kita';

  @override
  String get shareQuote => 'Ibahagi ang Quote';

  @override
  String get shareAsImage => 'Ibahagi bilang Larawan';

  @override
  String get shareOnInstagram => 'Ibahagi';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Sipi mula kay $storyTitle...';
  }

  @override
  String get codexOriginal => 'CODEX ORIGINAL';

  @override
  String get subscriptionApply => 'Aplikasyon ng Subscriber Author';

  @override
  String get subscriptionActive => 'Aktibo ang Subscription';

  @override
  String get subscriptionPending => 'Nakabinbin ang Aplikasyon ng Subscription';

  @override
  String get subscriptionDialogTitle => 'APLIKASYON NG SUBSCRIPTION';

  @override
  String get subscriptionRequirementMsg =>
      'Upang kumita ng kita at bukas na mga subscription, dapat mong matugunan ang:';

  @override
  String get subscriptionRequirement1 =>
      'Mag-publish ng hindi bababa sa 1 aklat';

  @override
  String get subscriptionRequirement2 => '10,000 kabuuang nabasa';

  @override
  String get verificationRequirement3 => '1,000 Followers';

  @override
  String get verificationRequirementMsg =>
      'Para sa Na-verify na Badge (Blue Tick), dapat mong matugunan ang:';

  @override
  String get verificationApply => 'Aplikasyon sa Pag-verify ng Account';

  @override
  String get verificationPending => 'Nakabinbin ang Aplikasyon sa Pag-verify';

  @override
  String get verificationActive => 'Na-verify na Account';

  @override
  String get sendApplication => 'Isumite ang APPLICATION';

  @override
  String get cleanupFeatured => 'CLEANUP INVALID ENTRIES';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Nilinis ang $count di-wastong mga entry.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Mag-subscribe sa $name!';
  }

  @override
  String get subscribeBenefit =>
      'I-access ang eksklusibong nilalaman at suportahan ang iyong may-akda.';

  @override
  String get startSubscription => 'SIMULAN ANG PAG-SUBSCRIPTION';

  @override
  String get searchPlaceholder => 'Maghanap ng libro o may-akda...';

  @override
  String get noResultsFound => 'Walang nakitang resulta';

  @override
  String get offlineSyncError => 'Nabigo ang pag-sync ng offline na data.';

  @override
  String get minWithdrawLimit => 'Minimum na limitasyon sa pag-withdraw';

  @override
  String get minWithdrawLimitShort => 'Min. Mag-withdraw';

  @override
  String get insufficientLimit => 'Hindi Sapat na Limitasyon';

  @override
  String get giftAndSales => 'Mga Regalo at Benta ng Kabanata';

  @override
  String get subscriptionEarnings => 'Mga Kita sa Subscription';

  @override
  String get grossEarnings => 'Gross na Kita:';

  @override
  String get deductionRate => 'Rate ng Pagbawas:';

  @override
  String get netEarnings => 'Mga Net na Kita:';

  @override
  String get subscriptionIncome => 'Kita sa Subscription';

  @override
  String get chapterSaleIncome => 'Kita sa Pagbebenta ng Kabanata';

  @override
  String get unknownReader => 'Hindi kilalang Reader';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / Wallet ID';

  @override
  String get sponsoredAd => 'Naka-sponsor na Ad';

  @override
  String get adDescription =>
      'Alisin ang mga ad sa pamamagitan ng pagkuha ng Premium!';

  @override
  String get lookNow => 'Suriin Ngayon';

  @override
  String crossedPathMsg(String roadName) {
    return 'Nagkrus ang landas mo sa $roadName';
  }

  @override
  String get reportUser => 'Iulat ang User';

  @override
  String get reportReasonDesc => 'Mangyaring sabihin ang iyong dahilan:';

  @override
  String get reason => 'Dahilan...';

  @override
  String get userUnblocked => 'Na-unblock ang user.';

  @override
  String get youBlockedThisUser =>
      'Hinarangan mo ang user na ito. Hindi makapagpadala ng mensahe.';

  @override
  String get editMessage => 'I-edit';

  @override
  String get deleteMessage => 'Tanggalin ang Mensahe';

  @override
  String get replyMessage => 'Sumagot';

  @override
  String get messageDeleted => 'Ang mensaheng ito ay tinanggal';

  @override
  String get messageEdited => '(na-edit)';

  @override
  String get you => 'Ikaw';

  @override
  String get privacyPolicyTitle => 'Patakaran sa Privacy';

  @override
  String get termsOfUseTitle => 'Mga Tuntunin sa Paggamit';

  @override
  String get privacyPolicyContent =>
      'PATAKARAN SA PRIVACY AT PROTEKSYON SA DATA\nHuling Na-update: Disyembre 27, 2025\n\n1. PANIMULA\nAng Codex (\"Application\", \"Kami\"), ay nakatuon sa pagprotekta sa privacy ng aming mga user (\"User\", \"Ikaw\"). Ang Patakaran sa Privacy na ito ay nagpapaliwanag nang detalyado kung paano kinokolekta, pinoproseso, iniimbak, at ibinabahagi ang iyong personal na data kapag ginamit mo ang aming mobile application.\n\n2. NAKOLEKTA NG DATOS\nUpang maibigay at mapabuti ang aming mga serbisyo, kinokolekta namin ang mga sumusunod na uri ng data:\n\nA. Impormasyong Ibinibigay Mo:\n• Impormasyon ng Account: Email address, Username, Password (naka-encrypt), at Profile Photo na ibinigay habang nagpaparehistro.\n• Nilalaman ng User (UGC): Mga kwentong isinulat, mga aklat, nilalaman ng kabanata, mga komento, mga inline na komento, at mga listahan ng babasahin na ginawa.\n• Komunikasyon: Pakikipag-ugnayan sa aming team ng suporta.\n\nB. Awtomatikong Kinokolektang Impormasyon:\n• Impormasyon ng Device: Modelo ng device, bersyon ng operating system, mga natatanging identifier ng device (Device ID), IP address.\n• Data ng Paggamit: Tagal ng pagbabasa, mga page na tiningnan, mga pag-click, mga pakikipag-ugnayan, at in-app na navigation history.\n• Data ng Lokasyon: Maaaring gamitin ang pangkalahatang data ng lokasyon (antas ng bansa/lungsod) para sa analytics (walang tumpak na pagsubaybay sa GPS).\n\n3. LAYUNIN NG PAGGAMIT NG DATA\nGinagamit namin ang nakolektang data para sa mga sumusunod na layunin:\n• Paglalaan ng Serbisyo: Upang magbigay ng mga pangunahing tampok (pagbabasa/pagsusulat ng mga kuwento).\n• Pag-personalize: Upang magrekomenda ng mga aklat na angkop sa iyong mga interes at magpakita ng mga nauugnay na ad.\n• Seguridad: Upang maiwasan ang panloloko, i-block ang nilalamang spam, at i-secure ang access sa account.\n• Analytics: Upang sukatin ang pagganap ng application at ayusin ang mga bug.\n• Mga Legal na Obligasyon: Upang tumugon sa mga legal na kahilingan.\n\n4. THIRD-PARTY SERVICES & SHARING\nMaaaring ibahagi ang iyong data sa mga sumusunod na pinagkakatiwalaang third-party na service provider para sa pagpapatakbo ng application:\n\n• Google Firebase:\n  - Authentication: Para sa secure na identity authentication.\n  - Firestore at Storage: Upang iimbak ang iyong data at mga larawan sa cloud.\n  - Analytics: Upang masuri nang hindi nagpapakilala ang mga istatistika ng paggamit.\n  - Crashlytics: Upang suriin ang mga ulat ng pag-crash ng application.\n\n• Google AdMob:\n  - Gumagamit ng mga identifier ng device (Advertising ID) para maghatid ng mga personalized na ad sa app.\n\n5. SEGURIDAD NG DATA\nAng iyong data ay pinoprotektahan ng pamantayang pang-industriya na mga protocol ng seguridad (SSL/TLS encryption) at nakaimbak sa mga secure na server ng Firebase. Gayunpaman, walang pagpapadala sa internet ang matitiyak na 100% ligtas.\n\n6. PRIVACY NG MGA BATA\nAng aming aplikasyon ay hindi inilaan para sa mga batang wala pang 13 taong gulang. Kung matuklasan namin na sadyang nakolekta namin ang personal na data mula sa isang batang wala pang 13 taong gulang, tatanggalin namin ito kaagad.\n\n7. DATA DELETION (ACCOUNT DELETION)\nMaaaring permanenteng tanggalin ng mga user ang kanilang account at lahat ng personal na data anumang oras gamit ang opsyong \"Delete Account\" sa Mga Setting. Ang proseso ng pagtanggal ay hindi maibabalik, at lahat ng nilalaman (mga kwento, komento) ay tinanggal mula sa database o hindi nagpapakilala.\n\n8. CONTACT US\nKung mayroon kang mga tanong tungkol sa patakarang ito, mangyaring makipag-ugnayan sa amin:\nEmail: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'MGA TUNTUNIN NG PAGGAMIT (EULA)\nHuling Na-update: Disyembre 27, 2025\n\n1. PARTIDO AT PAGTANGGAP\nAng Mga Tuntunin ng Paggamit na ito ay isang umiiral na kontrata sa pagitan ng sinumang magda-download at gumamit ng Codex application (\"User\") at Codex (\"Kumpanya\"). Sa paggamit ng application, sumasang-ayon ka sa mga tuntuning ito.\n\n2. SEGURIDAD NG ACCOUNT\n• Personal na responsable ang mga user para sa seguridad ng kanilang account.\n• Ang pagbabahagi ng password ay mahigpit na ipinagbabawal.\n• Ang paggawa ng mga account sa ngalan ng iba o mga account ng pagpapanggap ay hindi pinapayagan.\n\n3. PATAKARAN NG NILALAMAN at PAG-AAL NG USER (UGC)\nBinibigyang-daan ng Codex ang mga user na gumawa ng content. Ang mga sumusunod na aksyon ay MAHIGPIT na IPINAGBABAWAL at magreresulta sa permanenteng pagwawakas ng account (pagbabawal):\n\nA. Ipinagbabawal na Nilalaman:\n• Mapoot na Pagsasalita: Diskriminasyon at insulto batay sa lahi, relihiyon, kasarian, oryentasyong sekswal, o etnikong pinagmulan.\n• Karahasan at Pananakot: Mga pananakot, panliligalig, panghihikayat sa pagpapakamatay, o mga text na naglalaman ng matinding karahasan.\n• Pornograpiya: Mga tahasang sekswal na materyal at anumang nilalamang kinasasangkutan ng pang-aabuso sa bata.\n• Mga Ilegal na Aktibidad: Pagtutulak ng droga, pagbebenta ng armas, o pag-uudyok sa krimen.\n\nB. Spam at Pagmamanipula:\n• Mga paulit-ulit na komento, pekeng bilang ng nabasa, o pagmamanipula ng system.\n\n4. INTELLECTUAL PROPERTY & COPYRIGHT\n• Mga Karapatan ng May-akda: Ang copyright ng mga kuwento at aklat na nakasulat sa Codex ay 100% SA IYO. Hindi inaangkin ng Codex ang pagmamay-ari sa iyong trabaho.\n• License Grant: Sa pamamagitan ng pag-upload ng content sa app, binibigyan mo ang Codex ng pandaigdigang lisensyang walang royalty para ipakita, i-publish, i-promote, at iimbak ang content na ito sa loob ng app.\n• Paglabag sa Copyright: Ang pagkopya ng gawa ng ibang tao nang walang pahintulot (plagiarism) ay ipinagbabawal. Aalisin ang lumalabag na nilalaman, at isasara ang mga account ng umuulit na nagkasala.\n\n5. SUBSCRIPTION at VIRTUAL PRODUCTS (COIN)\n• Coin System: Ang \"mga barya\" na binili sa app ay mga virtual na produkto at hindi totoong pera.\n• Patakaran sa Refund: Dahil sa likas na katangian ng mga digital na produkto, ang mga pagbili ng Coin ay hindi maibabalik.\n• Modelo ng Mga Kita: Maaaring humiling ang mga may-akda ng mga payout na nakuha sa pamamagitan ng sistema ng subscription sa loob ng mga panuntunan at mga limitasyon na itinakda ng Codex.\n\n6. DISCLAIMER\nAng application ay ibinigay \"AS IS\". Hindi ginagarantiya ng Codex ang tuluy-tuloy o walang error na operasyon o proteksyon ng data laban sa lahat ng pagkalugi. Hindi mananagot ang Codex para sa nilalamang ibinahagi ng user.\n\n7. MGA PAGBABAGO\nInilalaan ng Codex ang karapatang i-update ang mga tuntuning ito anumang oras. Ang mga pangunahing pagbabago ay aabisuhan sa loob ng aplikasyon.';

  @override
  String get genreTraveler => 'Genre Traveler';

  @override
  String get marathonRunner => 'Marathon Runner';

  @override
  String get speedReader => 'Speed Reader';

  @override
  String get libraryWorm => 'Uod sa Aklatan';

  @override
  String get loyalReader => 'Tapat na Mambabasa';

  @override
  String get consistencyKing => 'Consistency King';

  @override
  String get bestSeller => 'Pinakamabenta';

  @override
  String get lordOfWords => 'Panginoon ng mga Salita';

  @override
  String get firstStep => 'Unang Hakbang';

  @override
  String get sharer => 'Sharer';

  @override
  String get patron => 'Patron';

  @override
  String get founder => 'Miyembro ng Tagapagtatag';

  @override
  String get level => 'Antas';

  @override
  String get locked => 'NAKA-LOCK';

  @override
  String get writersOfTheDay => 'Mga Manunulat ng Araw';

  @override
  String get noCommentsYet => 'Wala pang komento.';

  @override
  String get storyWorld => 'Mundo ng Kwento';

  @override
  String get exploreStoryWorld => 'I-explore ang Story World';

  @override
  String get worldAndGlossary => 'Mundo at Glossary';

  @override
  String get timeline => 'Timeline';

  @override
  String get addCharacter => 'Magdagdag ng Character';

  @override
  String get editCharacter => 'I-edit ang Character';

  @override
  String get charNameLabel => 'Pangalan';

  @override
  String get charRoleLabel => 'Tungkulin (Hal: Protagonist)';

  @override
  String get charDescLabel => 'Mga Katangian/Pagkakatao';

  @override
  String get noCharactersYet => 'Wala pang mga character na naidagdag.';

  @override
  String get unnamed => 'Walang pangalan';

  @override
  String get newEntry => 'Bagong Entry';

  @override
  String get termNameLabel => 'Pangalan ng Termino';

  @override
  String get descriptionLabel => 'Paglalarawan';

  @override
  String get typeLocation => 'Lokasyon';

  @override
  String get typeTerm => 'Termino';

  @override
  String get typeLocationLabel => 'Lokasyon';

  @override
  String get typeTermLabel => 'Termino';

  @override
  String get typeItem => 'item';

  @override
  String get typeMagic => 'Salamangka';

  @override
  String get noDescription => 'Walang paglalarawan.';

  @override
  String get addEvent => 'Magdagdag ng Kaganapan';

  @override
  String get eventHint => 'Hint ng Kaganapan';

  @override
  String get addToPlaylist => 'Idagdag sa Listahan';

  @override
  String get createPlaylist => 'Gumawa ng Bagong Listahan';

  @override
  String get playlistNameHint =>
      'Pangalan ng Listahan (Hal: Pinakamahusay na Kwentong Horror)';

  @override
  String get noPlaylists => 'Wala kang mga listahan.';

  @override
  String get noPublicPlaylists =>
      'Walang pampublikong listahan para sa user na ito.';

  @override
  String get addedToPlaylist => 'Idinagdag sa listahan';

  @override
  String get removedFromPlaylist => 'Inalis sa listahan';

  @override
  String get deletePlaylistQuestion =>
      'Sigurado ka bang gusto mong tanggalin ang listahang ito?';

  @override
  String get discussionTitle => 'Mga talakayan';

  @override
  String get discussionPlaceholder => 'Ibahagi ang iyong mga saloobin...';

  @override
  String get globalFeed => 'Global';

  @override
  String get followingFeed => 'Sumusunod';

  @override
  String get repost => 'I-repost';

  @override
  String get reply => 'Sumagot';

  @override
  String get loadMore => 'Mag-load ng Higit Pa';

  @override
  String characterLimit(int count) {
    return 'Natitira: $count';
  }

  @override
  String get reposted => 'Na-repost';

  @override
  String get discussionDetailTitle => 'Detalye ng Talakayan';

  @override
  String get discussionDeleted => 'Ang talakayang ito ay tinanggal.';

  @override
  String get commentsTitle => 'Mga komento';

  @override
  String get noComments => 'Wala pang komento.';

  @override
  String get writeComment => 'Sumulat ng komento...';

  @override
  String replyingTo(String userName) {
    return 'Sumasagot sa $userName';
  }

  @override
  String get hintReply => 'Sumulat ng tugon...';

  @override
  String get hintComment => 'Sumulat ng komento...';

  @override
  String get selectStory => 'Piliin ang Kwento';

  @override
  String get searchBook => 'Maghanap ng libro...';

  @override
  String get noResults => 'Walang resulta.';

  @override
  String get anonymous => 'Anonymous';

  @override
  String get emptyFollowing => 'Walang laman ang sumusunod na feed.';

  @override
  String get quoteShared => 'Ibinahagi ang quote!';

  @override
  String get quote => 'Quote';

  @override
  String get quoteSubtitle => 'Ibahagi sa komento';

  @override
  String get reportReason => 'Iulat ang dahilan...';

  @override
  String get writeSomething => 'Sumulat ng isang bagay...';

  @override
  String get authorLabel => 'May-akda';

  @override
  String get readButton => 'BASAHIN';

  @override
  String shareText(String content) {
    return '$content \n\nIbinahagi sa Codex app.';
  }

  @override
  String get timeJustNow => 'Ngayon lang';

  @override
  String timeMinutes(int count) {
    return '$count minuto ang nakalipas';
  }

  @override
  String timeHours(int count) {
    return '$count oras ang nakalipas';
  }

  @override
  String timeDays(int count) {
    return '$count araw ang nakalipas';
  }

  @override
  String get popularSearches => 'Mga Patok na Paghahanap';

  @override
  String get discussionsTab => 'Mga talakayan';

  @override
  String get booksTab => 'Mga libro';

  @override
  String get noDiscussionFound => 'Walang nakitang katugmang talakayan.';

  @override
  String get incomeSection => 'Kita';

  @override
  String get blockUser => 'Mga Naka-block na User';

  @override
  String get noBlockedUsers => 'Walang mga naka-block na user.';

  @override
  String get unblockSuccess => 'Na-unblock ang user.';

  @override
  String get userBlocked => 'Naka-block ang User';

  @override
  String get reportSent => 'Ipinadala ang ulat.';

  @override
  String get userBlockedDescription =>
      'Hindi mo matingnan ang profile na ito dahil na-block mo ang user na ito.';

  @override
  String get unblockUserCapital => 'I-UNBLOCK';

  @override
  String get addToList => 'Idagdag sa Listahan';

  @override
  String get createNewList => 'Gumawa ng Bagong Listahan';

  @override
  String get listNameHint => 'Pangalan ng Listahan (Hal: Mga Sad Stories)';

  @override
  String get noListsYet => 'Wala ka pang listahan.';

  @override
  String get untitledList => 'Walang Pamagat na Listahan';

  @override
  String get seeAll => 'Tingnan Lahat';

  @override
  String get noTrendingTags => 'Wala pang trending na tag';

  @override
  String get quickSearch => 'Mabilis na Paghahanap';

  @override
  String get trendingTitle => 'Trending para sa Iyo';

  @override
  String get confirmPassword => 'Kumpirmahin ang Bagong Password';

  @override
  String get passwordsDoNotMatch => 'Hindi tugma ang mga password.';

  @override
  String get usernameAlreadyExists =>
      'Nakuha na ang username, mangyaring sumubok ng isa pa.';

  @override
  String get googleAccountRestored =>
      'Matagumpay na naibalik ang lumang account.';

  @override
  String get ageRequiredForGoogle =>
      'Mangyaring piliin ang petsa ng kapanganakan upang magpatuloy.';

  @override
  String get emailAlreadyInUse => 'Ginagamit na ang email.';

  @override
  String get weakPassword => 'Masyadong mahina ang password.';

  @override
  String get passwordWrong => 'Maling password';

  @override
  String get logoutConfirmation => 'Sigurado ka bang gusto mong mag-logout?';

  @override
  String get pioneerBadge => 'Pioneer';

  @override
  String get pioneerBadgeDesc => 'Maagang miyembro ng Codex';

  @override
  String registrationRank(int rank) {
    return 'Ranggo ng Pagpaparehistro: $rank';
  }

  @override
  String get verifiedBadge => 'Na-verify';

  @override
  String get verifiedBadgeDesc => 'Na-verify na Manunulat';

  @override
  String get wordHunterDesc => 'Nakahanap ng 10,000 salita';

  @override
  String get chapterBeastDesc => 'Basahin ang 50 kabanata';

  @override
  String get genreTravelerDesc => 'Basahin sa 5 iba\'t ibang genre';

  @override
  String get marathonRunnerDesc => 'Magbasa ng 3 oras na walang tigil';

  @override
  String get speedReaderDesc => 'Natapos ang isang libro sa isang araw';

  @override
  String get libraryWormDesc => 'Nagdagdag ng 20 aklat sa library';

  @override
  String get loyalReaderDesc => 'Naka-log in nang 7 araw na sunud-sunod';

  @override
  String get consistencyKingDesc => 'Nagsulat araw-araw sa loob ng isang buwan';

  @override
  String get bestSellerDesc => 'Umabot sa 1,000 readers';

  @override
  String get lordOfWordsDesc => 'Sumulat ng higit sa 100,000 salita';

  @override
  String get firstStepDesc => 'Nai-publish ang unang kuwento';

  @override
  String get sharerDesc => 'Nagbahagi ng 10 kwento sa mga kaibigan';

  @override
  String get patronDesc =>
      'Sinuportahan ang isang may-akda gamit ang mga barya';

  @override
  String get founderDesc => 'Isa sa unang 100 miyembro';

  @override
  String get like => 'Parang';

  @override
  String get nope => 'Hindi';

  @override
  String get superLike => 'Super Like';

  @override
  String get swipeLimitReached =>
      'Naabot na ang pang-araw-araw na limitasyon sa pag-swipe!';

  @override
  String get hour => 'oras';

  @override
  String get minute => 'min';

  @override
  String get second => 'sec';

  @override
  String get charImageLabel => 'Larawan ng Character';

  @override
  String get editEntry => 'I-edit ang Entry';

  @override
  String get type => 'Uri';

  @override
  String get noEntriesYet => 'Wala pang entry.';

  @override
  String get editEvent => 'I-edit ang Kaganapan';

  @override
  String get noEventsYet => 'Wala pang kaganapan.';

  @override
  String get search => 'Maghanap';

  @override
  String get matureContentInfo =>
      'Naglalaman ba ang kuwentong ito ng mature na content (karahasan, slang, o sekswalidad)?';

  @override
  String get freeChaptersCount => 'Bilang ng Libreng Kabanata';

  @override
  String get storyTitleHint => 'Bigyan ng pamagat ang iyong kwento...';

  @override
  String get freeChaptersCountLabel => 'Bilang ng Libreng Kabanata';

  @override
  String get storySummaryHint =>
      'Sumulat ng isang maikling buod upang maakit ang mga mambabasa.';

  @override
  String get trending => 'Trending';

  @override
  String get newLabel => 'BAGO';

  @override
  String get mostPopularWork => 'Pinakatanyag na Trabaho';

  @override
  String get joinedAt => 'Sumali Sa';

  @override
  String get socialMedia => 'Social Media';

  @override
  String get months => 'buwan';

  @override
  String get paymentMethodInfo => 'Impormasyon sa Paraan ng Pagbabayad';

  @override
  String get paymentMethodHint => 'Pumili o magdagdag ng paraan ng pagbabayad';

  @override
  String get systemDeduction => 'System Deduction';

  @override
  String get popularFeed => 'Popular Feed';

  @override
  String get discussionSearchHint => 'Maghanap ng libro, paksa o tag...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tingnan ang $count tugon',
      one: 'Tingnan ang 1 tugon',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mga Kwento',
      one: '1 Kwento',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Tingnan ang listahan ng \'$name\'! Naglalaman ng $name kwento.';
  }

  @override
  String get sharePost => 'Ibahagi';

  @override
  String get noDiscussions => 'Tahimik dito. Basagin ang katahimikan!';

  @override
  String get social => 'Sosyal';

  @override
  String get system => 'Sistema';

  @override
  String get notificationsTitle => 'Mga abiso';

  @override
  String get unblockUser => 'I-unblock';

  @override
  String get charactersLabel => 'Mga tauhan';

  @override
  String get today => 'Ngayong araw';

  @override
  String get startDiscussion => 'Simulan ang Talakayan';

  @override
  String get reportPost => 'Ulat';

  @override
  String get legalSection => 'Legal';

  @override
  String get noTrending => 'Wala pang trending';

  @override
  String get amount => 'Halaga';

  @override
  String get invalidFeaturedCleared =>
      'Nalinis ang mga di-wastong itinatampok na entry.';

  @override
  String get blockConfirmation =>
      'Sigurado ka bang gusto mong i-block ang user na ito?';

  @override
  String get recommendationsForYou => 'Mga Rekomendasyon para sa Iyo';

  @override
  String get noRecommendations => 'Wala pang rekomendasyon.';

  @override
  String get noStoriesFound => 'Walang nakitang kwento.';

  @override
  String get users => 'Mga gumagamit';

  @override
  String get searchForUsers => 'Mag-type para maghanap ng mga user...';

  @override
  String get noUsersFound => 'Walang nakitang mga user.';

  @override
  String get requests => 'Mga kahilingan';

  @override
  String get matches => 'Mga tugma';

  @override
  String get noMatchesYet => 'Wala pang tugma.';

  @override
  String get selected => 'Napili';

  @override
  String get mostLikedChapter => 'Most Liked Chapter';

  @override
  String get cantMessage => 'Hindi makapagpadala ng mensahe';

  @override
  String get copy => 'Kopyahin';

  @override
  String get addSection => 'Magdagdag ng Seksyon';

  @override
  String get popularTags => 'Mga Sikat na Tag';

  @override
  String get writerStats => 'Istatistika ng manunulat';

  @override
  String get mustLogin => 'Dapat kang Mag-login';

  @override
  String get readyToExploreWorld =>
      'Handa nang galugarin ang mga bagong mundo?';

  @override
  String get viewWorld => 'Tingnan ang Mundo';

  @override
  String get resume => 'Ipagpatuloy';

  @override
  String get finish => 'Tapusin';

  @override
  String get tags => 'Mga tag';

  @override
  String get adultContentWarning => 'Babala sa Mature Content (18+)';

  @override
  String get freeChapters => 'Libreng mga Kabanata';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Gumagamit';

  @override
  String get photoSent => '📸 Naipadala ang larawan';

  @override
  String get photoMessage2 => '📸 Larawan';

  @override
  String get contentLoadError => 'Error sa paglo-load ng content.';

  @override
  String get paymentError => 'Error sa pagbabayad';

  @override
  String get errorGeneric => 'Error';

  @override
  String get storyLanguage => 'Wika ng Kwento';

  @override
  String get contentLanguagePref => 'Kagustuhan sa Wika ng Nilalaman';

  @override
  String get contentLangDesc =>
      'Aling nilalaman ng wika ang gusto mong makita sa pahina ng Explore?';

  @override
  String get contentSection => 'NILALAMAN';

  @override
  String get chinese => 'Intsik';

  @override
  String get hindi => 'Hindi';

  @override
  String get portuguese => 'Portuges';

  @override
  String get japanese => 'Hapon';

  @override
  String get arabic => 'Arabic';

  @override
  String get korean => 'Koreano';

  @override
  String get sendFeedback => 'Magpadala ng Feedback';

  @override
  String get feedbackPlaceholder => 'Magsulat ng error, mungkahi o reklamo...';

  @override
  String get feedbackSent => 'Naipadala na ang mensahe!';

  @override
  String get noFeedback => 'Wala pang mensahe.';

  @override
  String get writeReply => 'Isulat ang iyong tugon...';

  @override
  String get replySent => 'Ipinadala ang tugon!';

  @override
  String get systemAndFeedback => 'Sistema';

  @override
  String get signature => 'Lagda';

  @override
  String get codexTeam => 'Koponan ng CODEX';

  @override
  String get feedbackTitle => 'Feedback';

  @override
  String get feedbackSubtitle => 'Nais naming marinig mula sa iyo!';

  @override
  String get feedbackHint => 'Isulat ang iyong feedback dito...';

  @override
  String get feedbackError =>
      'Hindi maipadala ang feedback. Pakisubukang muli mamaya.';

  @override
  String get feedbackTypeLabel => 'Uri ng Feedback';

  @override
  String get bugReport => 'Ulat ng Bug';

  @override
  String get featureRequest => 'Kahilingan sa Tampok';

  @override
  String get generalFeedback => 'Pangkalahatang Feedback';

  @override
  String get selectFeedbackType => 'Pumili ng uri ng feedback';

  @override
  String get feedbackTypeRequired => 'Kinakailangan ang uri ng feedback.';

  @override
  String get yourMessage => 'Iyong Mensahe';

  @override
  String get adminReply => 'Sagot ng Admin';

  @override
  String get waitingForReply => 'Naghihintay ng tugon...';

  @override
  String get updateAvailableTitle => 'Available ang Bagong Update!';

  @override
  String get updateAvailableDesc =>
      'I-download ang update para sa mas magandang karanasan at mga bagong feature.';

  @override
  String get updateRequiredDesc =>
      'Dapat mong i-install ang update na ito upang magpatuloy sa paggamit ng app.';

  @override
  String get updateNowButton => 'Update Ngayon';

  @override
  String get updateLaterButton => 'Mamaya';

  @override
  String get updateRequiredWarning => 'Kinakailangan ang update na ito';

  @override
  String get tutorialHomeWalletTitle => 'Wallet at Tindahan';

  @override
  String get tutorialHomeWalletDesc =>
      'Tingnan ang balanse ng iyong Codex Coin at bumili ng mga bagong barya mula sa tindahan.';

  @override
  String get tutorialHomeNotificationsTitle => 'Mga abiso';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Makakuha ng mga agarang abiso tungkol sa iyong mga kwento at mga bagong tagasubaybay.';

  @override
  String get tutorialHomeChatTitle => 'Mga mensahe';

  @override
  String get tutorialHomeChatDesc =>
      'Mensahe sa ibang mga manunulat at mambabasa.';

  @override
  String get tutorialHomeForumTitle => 'Forum at Talakayan';

  @override
  String get tutorialHomeForumDesc =>
      'Gamitin dito upang makipag-ugnayan sa komunidad at talakayin ang mga paksa.';

  @override
  String get tutorialHomeWriteTitle => 'Sumulat ng Kwento';

  @override
  String get tutorialHomeWriteDesc =>
      'I-click ang button na ito para gumawa ng sarili mong kwento at ipahayag ito sa mundo.';

  @override
  String get tutorialHomeProfileTitle => 'Aking Profile';

  @override
  String get tutorialHomeProfileDesc =>
      'Pumunta dito para pamahalaan ang iyong mga kwento at mga setting ng profile.';

  @override
  String get tutorialHomeMatchTitle => 'Tugma sa manunulat';

  @override
  String get tutorialHomeMatchDesc =>
      'Gamitin ang button na ito para tumuklas at tumugma sa mga bagong manunulat! Subukan natin.';

  @override
  String get tutorialChatNewMsgTitle => 'Bagong Mensahe';

  @override
  String get tutorialChatNewMsgDesc => 'Magsimula ng bagong chat mula rito.';

  @override
  String get tutorialChatSearchTitle => 'Maghanap';

  @override
  String get tutorialChatSearchDesc =>
      'Maghanap sa loob ng iyong mga kasalukuyang chat.';

  @override
  String get tutorialProfileEditTitle => 'I-edit ang Profile';

  @override
  String get tutorialProfileEditDesc =>
      'I-update ang iyong bio, username at mga larawan sa profile dito.';

  @override
  String get tutorialProfileSettingsTitle => 'Mga setting';

  @override
  String get tutorialProfileSettingsDesc =>
      'Pamahalaan ang mga kagustuhan sa app, mga setting ng privacy at tema dito.';

  @override
  String get tutorialSearchTitle => 'Komprehensibong Paghahanap';

  @override
  String get tutorialSearchDesc =>
      'Maghanap ayon sa pangalan ng kuwento, may-akda o mga keyword.';

  @override
  String get tutorialSearchCategoriesTitle => 'Mga kategorya';

  @override
  String get tutorialSearchCategoriesDesc =>
      'I-filter ang mga kwento sa pamamagitan ng pagpili ng mga genre na interesado ka.';

  @override
  String get tutorialDiscussionTitle => 'Mga Paksa ng Talakayan';

  @override
  String get tutorialDiscussionDesc =>
      'Tingnan ang mga kasalukuyang talakayan kung saan maaari kang makipag-ugnayan sa komunidad.';

  @override
  String get tutorialDiscussionAddTitle => 'Buksan ang Bagong Paksa';

  @override
  String get tutorialDiscussionAddDesc =>
      'Gamitin ang button na ito upang simulan ang iyong sariling paksa ng talakayan.';

  @override
  String get tutorialCoinPackagesTitle => 'Mga Pakete ng Codex Coin';

  @override
  String get tutorialCoinPackagesDesc =>
      'Kumuha ng mga barya para ma-access ang mga orihinal na kwento at suportahan ang mga manunulat.';

  @override
  String get tutorialCoinFreeTitle => 'Libreng Barya';

  @override
  String get tutorialCoinFreeDesc =>
      'Makakuha ng mga libreng barya sa pamamagitan ng panonood ng mga ad o pang-araw-araw na bonus.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Mga Filter ng Ranggo';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Tingnan ang lingguhan, buwanan o lahat ng pinakamahusay na oras.';

  @override
  String get tutorialLeaderboardListTitle => 'Podium';

  @override
  String get tutorialLeaderboardListDesc =>
      'Tuklasin ang mga pinakasikat na manunulat at kwento ng app.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Pabalat ng Kwento';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Mag-upload ng kapansin-pansing larawan sa cover para mapabilib ang mga mambabasa.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Mga Detalye ng Kwento';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Tukuyin ang iyong kuwento sa pamamagitan ng pagtatakda ng pamagat, buod at mga genre.';

  @override
  String get tutorialWriteStatsTitle => 'Istatistika ng manunulat';

  @override
  String get tutorialWriteStatsDesc =>
      'Subaybayan ang kabuuang mga nabasa, gusto at tagasubaybay ng iyong mga kwento dito.';

  @override
  String get tutorialWriteCreateTitle => 'Gumawa ng Bagong Kwento';

  @override
  String get tutorialWriteCreateDesc =>
      'Ilabas ang iyong imahinasyon! Gamitin ang button na ito para magsimulang magsulat ng bagong kwento.';

  @override
  String get tutorialReadingSettingsTitle => 'Mga Setting ng Hitsura';

  @override
  String get tutorialReadingSettingsDesc =>
      'Ayusin ang laki ng font, uri at kulay ng background ayon sa gusto mo.';

  @override
  String get tutorialReadingTtsTitle => 'Pagbasa ng Boses';

  @override
  String get tutorialReadingTtsDesc =>
      'Gusto mo bang makinig sa kwento? Simulan ang pagbabasa ng boses gamit ang button na ito.';

  @override
  String get tutorialReadingLikeTitle => 'Like at Comment';

  @override
  String get tutorialReadingLikeDesc =>
      'I-like ang kwento para suportahan ang may-akda at ibahagi ang mga saloobin sa mga komento.';

  @override
  String get tutorialMatchCardTitle => 'Mga Writer Card';

  @override
  String get tutorialMatchCardDesc =>
      'Tingnan ang mga profile ng manunulat at mga sikat na kwento dito.';

  @override
  String get tutorialMatchLikeTitle => 'Parang';

  @override
  String get tutorialMatchLikeDesc =>
      'Mag-swipe pakanan o pindutin ang button na ito para magustuhan ang manunulat.';

  @override
  String get tutorialMatchDislikeTitle => 'Pass';

  @override
  String get tutorialMatchDislikeDesc =>
      'Mag-swipe pakaliwa o pindutin ang button na ito kung hindi interesado.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Super Like';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Nagustuhan ng marami? Super Like para makakuha ng atensyon!';

  @override
  String get tutorialSkip => 'Laktawan';

  @override
  String get tutorialContinueReadingTitle => 'Magpatuloy sa Pagbabasa';

  @override
  String get tutorialContinueReadingDesc =>
      'Ipagpatuloy ang iyong mga kwento mula sa kung saan ka tumigil.';

  @override
  String get tutorialStoryCardsTitle => 'Mga Story Card';

  @override
  String get tutorialStoryCardsDesc =>
      'I-tap para simulan ang pagbabasa o makita ang mga detalye.';

  @override
  String get tutorialLibraryTitle => 'Ang iyong Library';

  @override
  String get tutorialLibraryDesc =>
      'I-access ang iyong mga naka-save na kwento, pag-download at listahan ng pagbabasa dito.';

  @override
  String get tutorialMenuSettingsTitle => 'Menu at Mga Setting';

  @override
  String get tutorialMenuSettingsDesc =>
      'Maghanap ng mga setting, mga opsyon sa tema, leaderboard at higit pa sa menu na ito.';

  @override
  String get tutorialWelcomeTitle => 'Maligayang pagdating sa Codex!';

  @override
  String get tutorialWelcomeDesc =>
      'Ipakilala natin sa iyo ang app. Mag-tap kahit saan para magpatuloy o laktawan ang paglilibot.';

  @override
  String get totalLabel => 'kabuuan';

  @override
  String get reactionsLabel => 'Mga reaksyon';

  @override
  String get voiceNotesLabel => 'Mga Tala ng Boses';

  @override
  String get recordLabel => 'Itala';

  @override
  String get noVoiceNotes => 'Wala pang voice notes';

  @override
  String get firstVoiceNotePrompt => 'Iwanan ang unang voice note!';

  @override
  String get microphonePermissionRequired =>
      'Kinakailangan ang pahintulot sa mikropono';

  @override
  String get saveVoiceNote => 'I-save ang Voice Note';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Pag-record ng boses para sa talata $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Max $time';
  }

  @override
  String get startRecordingPrompt =>
      'I-tap ang button para simulan ang pagre-record';

  @override
  String get voiceNoteUploadError => 'Nabigo ang pag-upload ng voice note';

  @override
  String get report => 'Ulat';

  @override
  String get podcastStudio => 'Podcast Studio';

  @override
  String get soundEffects => 'Mga Sound Effect';

  @override
  String get startNarrationPrompt =>
      'I-tap ang record button para simulan ang pagsasalaysay ng kabanata';

  @override
  String get narrationUploading => 'Ina-upload ang pagsasalaysay...';

  @override
  String get narrationUploadSuccess => 'Matagumpay na na-upload!';

  @override
  String get narrationUploadError => 'Nabigo ang pag-upload';

  @override
  String get selectNarration => 'Piliin ang Narration';

  @override
  String narratorLabel(String name) {
    return 'Narrator: $name';
  }

  @override
  String get noNarrations => 'Wala pang narration';

  @override
  String get firstNarrationPrompt => 'I-record ang unang audiobook!';

  @override
  String get pendingNarrationsEmpty => 'Walang nakabinbing mga pagsasalaysay';

  @override
  String get approve => 'Aprubahan';

  @override
  String get nowPlaying => 'NAGLALARO NGAYON';

  @override
  String get sleepTimer => 'Sleep Timer';

  @override
  String minutesLabel(int minutes) {
    return '$minutes minuto';
  }

  @override
  String get endOfChapter => 'Katapusan ng kabanata';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Huminto pagkatapos ng $minutes minuto';
  }

  @override
  String get newAudioChapter => 'Bagong Audio Chapter';

  @override
  String get editAudioChapter => 'I-edit ang Kabanata';

  @override
  String get recordingStatusLabel => 'Nagre-record...';

  @override
  String get recordingCompleteLabel => 'Kumpleto na ang pagre-record';

  @override
  String get rerecordLabel => 'Re-record';

  @override
  String get readyToRecordLabel => 'Handa nang i-record';

  @override
  String get startRecordingActionLabel =>
      'I-tap ang button para simulan ang pagre-record';

  @override
  String get storyFormat => 'Format ng Kwento';

  @override
  String get writtenStory => 'Nakasulat na Kwento';

  @override
  String get writeText => 'Sumulat bilang teksto';

  @override
  String get audioStory => 'Audio Story';

  @override
  String get recordAudio => 'Mag-record bilang audio';

  @override
  String get audioStoryInfo =>
      'Ire-record mo ang iyong kwento bilang audio. Maaari mong basahin ang bawat kabanata gamit ang mikropono.';

  @override
  String get effectRain => 'Ulan';

  @override
  String get effectThunder => 'Kulog';

  @override
  String get effectWind => 'Hangin';

  @override
  String get effectFire => 'Sunog';

  @override
  String get effectOcean => 'Mga Alon sa Karagatan';

  @override
  String get effectBirds => 'Mga ibon';

  @override
  String get effectFootsteps => 'Mga yabag';

  @override
  String get effectDoor => 'Pagbukas ng Pinto';

  @override
  String get effectKnock => 'Kumakatok ng Pinto';

  @override
  String get effectGlass => 'Pagbasag ng Salamin';

  @override
  String get effectSuspense => 'Suspense';

  @override
  String get effectRomantic => 'Romantiko';

  @override
  String get effectHappy => 'Masaya';

  @override
  String get effectSad => 'Malungkot';

  @override
  String get effectHorror => 'Horror';

  @override
  String get effectCrowd => 'karamihan ng tao';

  @override
  String get effectCity => 'lungsod';

  @override
  String get effectForest => 'kagubatan';

  @override
  String get anonymousLabel => 'Anonymous';

  @override
  String get categoryNature => 'Kalikasan';

  @override
  String get categoryAction => 'Aksyon';

  @override
  String get categoryMusic => 'Musika';

  @override
  String get categoryAmbience => 'Ambience';

  @override
  String get pleaseEnterChapterTitle => 'Pakilagay ang pamagat ng kabanata';

  @override
  String get pleaseRecordAudio => 'Mangyaring mag-record ng audio';

  @override
  String get paragraph => 'Talata';

  @override
  String get noPendingNarrations => 'Walang nakabinbing mga pagsasalaysay';

  @override
  String effectsCount(int count) {
    return '$count mga epekto';
  }

  @override
  String get studioGain => 'Makakuha';

  @override
  String get studioReverb => 'Reverb';

  @override
  String get studioNoiseReduction => 'Pagbawas ng Ingay';

  @override
  String get micSettings => 'Mga Setting ng Mic';

  @override
  String get waveform => 'Anyong alon';

  @override
  String get fromYourVoice => 'Mula sa Iyong Boses';

  @override
  String get listenNow => 'Makinig Ngayon';

  @override
  String get minutes => 'Mga minuto';

  @override
  String get effectPiano => 'Piano';

  @override
  String get speed => 'Bilis';

  @override
  String get likeVerb => 'Parang';

  @override
  String get studioRecording => 'Pagre-record';

  @override
  String get studioPaused => 'Naka-pause';

  @override
  String get studioResume => 'Ipagpatuloy';

  @override
  String get studioStop => 'Tumigil ka';

  @override
  String get studioTrimStart => 'Trim Start';

  @override
  String get studioTrimEnd => 'Trim End';

  @override
  String get studioDeleteSegment => 'Tanggalin ang Segment';

  @override
  String get studioNoiseRemoval => 'Pag-alis ng Ingay';

  @override
  String get studioAudioCleaning => 'Paglilinis ng Audio';

  @override
  String get studioEffectsLibrary => 'Library ng Effects';

  @override
  String get authorNote => 'Author\'s Note';

  @override
  String get listenAuthorNote => 'Makinig sa Author Note';

  @override
  String get addToCollection => 'Idagdag sa Koleksyon';

  @override
  String get createCollection => 'Lumikha ng Koleksyon';

  @override
  String get collectionName => 'Pangalan ng Koleksyon';

  @override
  String get myCollections => 'Aking Mga Koleksyon';

  @override
  String get readyToRecord => 'Handa nang i-record';

  @override
  String get script => 'Script';

  @override
  String get autoScroll => 'Auto Scroll';

  @override
  String get discardRecordingTitle => 'Itapon ang Pagre-record';

  @override
  String get discardRecordingDesc => 'Itapon ang Paglalarawan ng Pagre-record';

  @override
  String get uploadSuccess => 'Tagumpay sa Pag-upload';

  @override
  String uploadFailed(String error) {
    return 'Nabigo ang pag-upload';
  }

  @override
  String get narrationPublishedTitle => 'Nai-publish ang pagsasalaysay';

  @override
  String get narrationPublishedDesc => 'Narration Published Description';

  @override
  String get micPermissionRequired =>
      'Kinakailangan ang pahintulot sa mikropono';

  @override
  String get giftLabel => 'Label ng Regalo';

  @override
  String get bookmark => 'Bookmark';

  @override
  String get bookmarkAdded => 'Idinagdag ang bookmark';

  @override
  String get bookmarkRemoved => 'Inalis ang bookmark';

  @override
  String get selectGift => 'Piliin ang Regalo';

  @override
  String giftSent(String name) {
    return 'Ipinadala ang regalo sa: $name';
  }

  @override
  String get premiumListening => 'Premium na Pakikinig';

  @override
  String get noCollectionsYet => 'Wala pang mga koleksyon.';

  @override
  String get createFirstCollection => 'Lumikha ng iyong unang koleksyon!';

  @override
  String storiesCount(int count) {
    return '$count kwento';
  }

  @override
  String get addedToCollection => 'Idinagdag sa koleksyon';

  @override
  String get removedFromCollection => 'Inalis sa koleksyon';

  @override
  String get reviewRecording => 'Pagre-record ng Review';

  @override
  String get rerecord => 'Rerecord';

  @override
  String get exitRecordingTitle => 'Lumabas sa Pagre-record';

  @override
  String get exitRecordingMessage => 'Lumabas sa Pagre-record ng Mensahe';

  @override
  String get effectAdded => 'Idinagdag ang Epekto';

  @override
  String get cutRegions => 'Gupitin ang mga Rehiyon';

  @override
  String get recording => 'Pagre-record';

  @override
  String get ready => 'handa na';

  @override
  String get voiceNote => 'Tala ng Boses';

  @override
  String get ecoCancellation => 'Pagkansela ng Eco';

  @override
  String get audioCompression => 'Audio Compression';

  @override
  String get scriptReading => 'Nagbabasa';

  @override
  String get scriptWriting => 'Pagsusulat';

  @override
  String get scriptWritingHint => 'Pahiwatig sa Pagsulat ng Iskrip';

  @override
  String get enterScriptHint => 'Ipasok ang Script Hint';

  @override
  String get audioEditor => 'Audio Editor';

  @override
  String get trimAudio => 'Trim Audio';

  @override
  String get audioEffects => 'Mga Audio Effect';

  @override
  String get fadeEffects => 'Fade Effects';

  @override
  String get backgroundMusic => 'Background Music';

  @override
  String get noiseReduction => 'Pagbawas ng Ingay';

  @override
  String get bassBoost => 'Bass Boost';

  @override
  String get reverb => 'Reverb';

  @override
  String get duration => 'Tagal';

  @override
  String get applyChanges => 'Ilapat ang Mga Pagbabago';

  @override
  String get bgMusicRain => 'Ulan';

  @override
  String get bgMusicForest => 'kagubatan';

  @override
  String get bgMusicPiano => 'piano';

  @override
  String get bgMusicLofi => 'Lofi';

  @override
  String get bgMusicOcean => 'Karagatan';

  @override
  String get bgMusicCafe => 'Cafe';

  @override
  String get equalizer => 'Equalizer';

  @override
  String get bass => 'Bass';

  @override
  String get treble => 'Treble';

  @override
  String get reset => 'I-reset';

  @override
  String get addBookmark => 'Magdagdag ng Bookmark';

  @override
  String get bookmarks => 'Mga bookmark';

  @override
  String get noBookmarks => 'Wala pang bookmark.';

  @override
  String get downloadForOffline => 'I-download ang Offline';

  @override
  String get downloading => 'Dina-download...';

  @override
  String get deleteDownload => 'Tanggalin ang Download';

  @override
  String get deleteDownloadConfirm =>
      'Tanggalin ang Kumpirmahin ang Pag-download';

  @override
  String get shareAtTime => 'Ibahagi sa Oras';

  @override
  String get searchWord => 'Maghanap ng Salita';

  @override
  String get chapterTitle => 'Pamagat ng Kabanata';

  @override
  String get apply => 'Mag-apply';

  @override
  String get maxDistance => 'Max Distansya';

  @override
  String get defaultUserName => 'Gumagamit';

  @override
  String get insufficientCoinsForSuperLike =>
      'Hindi sapat na mga barya para sa Editor\'s Choice!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'Hindi nahanap ang kwento';

  @override
  String get continueListening => 'Ipagpatuloy ang Pakikinig';

  @override
  String get continueReadingPrefix => 'Kung saan ka umalis:';

  @override
  String get startListening => 'MAGSIMULA NG PAKIKINIG';

  @override
  String get minutesAbbr => 'min';

  @override
  String get audioNote => 'Audio Note';

  @override
  String get commentAction => 'Magkomento';

  @override
  String get commentNotificationTitle => 'Bagong Komento sa Iyong Kwento! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return 'Nagkomento si $username sa isang quote: \"$username\"';
  }

  @override
  String get tokenError => 'Hindi available ang impormasyon ng token.';

  @override
  String get socialLikeNotifTitle => 'Bagong Like';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return 'Nagustuhan ni $name ang iyong post: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'Bagong Tugon';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return 'Tumugon si $name sa iyong post: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Sinipi';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return 'Sinipi ni $name ang iyong post: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'Na-repost';

  @override
  String socialRepostNotifBody(String name) {
    return '$name ni-repost ang iyong post.';
  }

  @override
  String get codexCoinRateTR => '1 Codex Coin = 3.00 TL';

  @override
  String get codexCoinRateUSD => '1 Codex Coin = 0.20';

  @override
  String codexCoinLabel(int amount) {
    return 'halaga CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Pamamahala at mga setting';

  @override
  String get loginRequired => 'Mangyaring mag-login';

  @override
  String get noDrafts => 'Walang nakitang draft.';

  @override
  String get defaultShareText => 'Sipi mula sa mga kwento ng Codex...';

  @override
  String get requiredField => 'Kinakailangan ang field na ito';

  @override
  String get passwordMismatch => 'Hindi tugma ang mga password';

  @override
  String get other => 'Iba pa';

  @override
  String get postUpdated => 'Na-update ang post!';

  @override
  String get commentDeleted => 'Nabura ang komento!';

  @override
  String get editComment => 'I-edit ang Komento';

  @override
  String get commentUpdated => 'Na-update ang komento!';

  @override
  String get userBlockedYou => 'Hinarangan ka ng user na ito';

  @override
  String get unblock => 'I-unblock';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'ACTIVE';

  @override
  String get premiumFeatureNoAds => 'Karanasan na walang ad';

  @override
  String get premiumFeatureMonthlyCoins => '45 Codex Coins bawat buwan';

  @override
  String get premiumFeatureBadge => 'Eksklusibong premium na badge';

  @override
  String premiumExpiryDate(String date) {
    return 'Mag-e-expire: $date';
  }

  @override
  String get purchaseButton => 'Bumili';

  @override
  String get restorePurchases => 'Ibalik ang Mga Pagbili';

  @override
  String get coinPackageSubtitle => 'Codex Coin Package';

  @override
  String get premiumActivated => 'Na-activate na ang premium membership! 🎉';

  @override
  String get giftReceivedTitle => 'Regalo Natanggap! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName nagpadala sa iyo ng $senderName Coins para sa \'$senderName\'!';
  }

  @override
  String get giftSentTitle => 'Ipinadala ang Regalo ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Nagpadala ka ng $amount Coins sa may-akda $amount.';
  }

  @override
  String get premiumActiveTitle => 'Premium Active! 🌟';

  @override
  String get premiumActiveBody =>
      'Matagumpay na na-activate ang iyong membership sa Codex Premium. Salamat!';

  @override
  String get coinsLoadedTitle => 'Na-load ang mga barya 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Mga barya na idinagdag sa iyong account. Maligayang pagbabasa!';
  }

  @override
  String get editorsChoiceDesc => 'Dapat basahin, tiyak na tingnan';

  @override
  String get channels => 'Mga channel';

  @override
  String get createChannel => 'Lumikha ng Channel';

  @override
  String get channelDesc => 'Paglalarawan';

  @override
  String get channelNameHint => 'Hal: Book Club';

  @override
  String get joinChannel => 'Sumali sa Channel';

  @override
  String get channelMembers => 'Mga miyembro';

  @override
  String get noChannels => 'Wala pang channel. Lumikha ng isa!';

  @override
  String get createChannelTitle => 'Lumikha ng Channel';

  @override
  String get noPinnedMessages => 'Walang naka-pin na mensahe.';

  @override
  String pinnedBy(String senderName) {
    return 'Na-pin ni $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Aktibo ang slow mode. Mangyaring maghintay ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Nag-a-upload ng media...';

  @override
  String get shareImage => 'Ibahagi ang Larawan';

  @override
  String get shareVideo => 'Ibahagi ang Video';

  @override
  String get camera => 'Camera';

  @override
  String get moderationSettings => 'Mga Setting ng Moderation';

  @override
  String get slowMode => 'Mabagal na Mode';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s oras ng paghihintay sa pagitan ng mga mensahe';
  }

  @override
  String get selectDuration => 'Piliin ang tagal';

  @override
  String userMutedFor(String duration) {
    return 'Naka-mute ang user para sa $duration';
  }

  @override
  String get myProfile => 'Aking Profile';

  @override
  String get promoteToAdmin => 'I-promote sa Admin';

  @override
  String get demoteAdmin => 'Alisin ang Admin';

  @override
  String get muteUser => 'I-mute';

  @override
  String get kick => 'Sipa';

  @override
  String get ban => 'Pagbabawal';

  @override
  String get unpinMessage => 'I-unpin ang Mensahe';

  @override
  String get pinMessage => 'Pin Message';

  @override
  String welcomeToRoom(String roomName) {
    return 'Welcome sa # $roomName room!';
  }

  @override
  String get startConversation => 'Simulan ang pag-uusap.';

  @override
  String get typeToSearch => 'Mag-type para maghanap';

  @override
  String noResultsFor(String query) {
    return 'Walang mga resulta para sa \"$query\"';
  }

  @override
  String get changePassword => 'Baguhin ang Password';

  @override
  String get oldPassword => 'Lumang Password';

  @override
  String get newPassword => 'Bagong Password';

  @override
  String get passwordRequired => 'Kinakailangan ang password';

  @override
  String get incorrectPassword => 'Maling Password';

  @override
  String get passwordUpdated => 'Matagumpay na na-update ang password';

  @override
  String enterRoomPassword(String roomName) {
    return 'Ilagay ang Password para sa #$roomName';
  }

  @override
  String get textChannels => 'MGA TEXT CHANNELS';

  @override
  String get createTextChannel => 'Lumikha ng Text Channel';

  @override
  String get textChannel => 'Text Channel';

  @override
  String get lockedChannel => 'Naka-lock na Channel (Naka-encrypt)';

  @override
  String get editChannel => 'I-edit ang Channel';

  @override
  String get channelDescription => 'Paglalarawan ng Channel';

  @override
  String get members => 'MGA MIYEMBRO';

  @override
  String get online => 'ONLINE';

  @override
  String get offline => 'Offline';

  @override
  String get owner => 'May-ari';

  @override
  String get admin => 'Admin';

  @override
  String slowModeDesc(int seconds) {
    return 'Maaaring magpadala ng mensahe ang mga miyembro bawat $seconds segundo.';
  }

  @override
  String get channelCreated => 'Matagumpay na nagawa ang channel';

  @override
  String get channelDeleted => 'Tinanggal ang channel';

  @override
  String get deleteChannelConfirm =>
      'Sigurado ka bang gusto mong tanggalin ang channel na ito? Hindi maaaring i-undo.';

  @override
  String get leaveChannelConfirm =>
      'Sigurado ka bang gusto mong umalis sa channel na ito?';

  @override
  String get messagePinned => 'Naka-pin ang mensahe';

  @override
  String get messageUnpinned => 'Na-unpin ang mensahe';

  @override
  String get searchChannels => 'Maghanap ng Mga Channel';

  @override
  String get searchMembers => 'Maghanap ng mga Miyembro';

  @override
  String get noMembers => 'Walang nakitang miyembro';

  @override
  String get gallery => 'Gallery';

  @override
  String get copyText => 'Kopyahin ang Teksto';

  @override
  String get readingListCreated => 'Nagawa ang listahan ng babasahin';

  @override
  String get readingListDeleted => 'Tinanggal ang listahan ng babasahin';

  @override
  String get addToReadingList => 'Idagdag sa Reading List';

  @override
  String get createReadingList => 'Gumawa ng Listahan ng Babasahin';

  @override
  String get publicList => 'Pampubliko';

  @override
  String get privateList => 'Pribadong Listahan';

  @override
  String get emptyReadingList => 'Walang laman ang reading list na ito';

  @override
  String get join => 'Sumali';

  @override
  String get required => 'Kinakailangan';

  @override
  String get closeSearch => 'Isara ang Paghahanap';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Tingnan ang listahan ng babasahin na \'$listName\' na ginawa ko sa Codex! Naglalaman ng $listName magagandang kwento.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Aking Codex Reading List: $listName';
  }

  @override
  String get noReadingListsCreated =>
      'Hindi ka pa nakakagawa ng anumang mga listahan.';

  @override
  String get noPublicReadingLists =>
      'Walang pampublikong listahan para sa user na ito.';

  @override
  String get untitledCollection => 'Walang Pamagat na Koleksyon';

  @override
  String get shareList => 'Listahan ng Ibahagi';

  @override
  String get addMembers => 'Magdagdag ng mga Miyembro';

  @override
  String get broadcastChannel => 'Broadcast Channel';

  @override
  String get broadcastRoom => 'Broadcast Room';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Mga admin lang ang makakapag-post sa kwartong ito.';

  @override
  String get roomCapacity => 'Kapasidad ng Kwarto';

  @override
  String get unlimited => 'Walang limitasyon';

  @override
  String usersCount(int count) {
    return '$count Mga Gumagamit';
  }

  @override
  String get roomFull => 'Puno ang Kwarto';

  @override
  String get joinRoom => 'Join Room';

  @override
  String chapterAge(String age) {
    return 'Kabanata $age';
  }

  @override
  String get synopsis => 'buod';

  @override
  String get nextBook => 'Susunod na Aklat';

  @override
  String get currentlyReading => 'Kasalukuyang Nagbabasa';

  @override
  String get editorsChoiceAction => 'Pinili ng Editor';

  @override
  String matchScore(int score) {
    return '%$score Tugma';
  }

  @override
  String get nearby => 'Malapit';

  @override
  String get editMatchProfile => 'I-edit ang Profile ng Pagtutugma';

  @override
  String get photosMax5 => 'Mga Larawan (Max 6)';

  @override
  String get booksReadCount => 'Mga Aklat na Binasa';

  @override
  String get favoriteBook => 'Paboritong Aklat';

  @override
  String get top10Books => 'Mga Paboritong Libro';

  @override
  String get bookLabel => 'Aklat';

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
  String get publishedANewStory => 'naglathala ng bagong kwento';

  @override
  String get publishedANewChapter => 'naglathala ng bagong kabanata';

  @override
  String get codexChatTitle => 'Makipag-chat sa Codex';

  @override
  String get codexChatSubtitle => 'Makipag-chat sa mga character';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Inihahanda ang Codex...';

  @override
  String get codexActivate => 'I-activate ang Codex';

  @override
  String get codexLoadingInfo =>
      'Nagda-download ng Codex engine (~2.5 GB). Ito ay isang minsanang proseso para sa ganap na offline na paggamit.';

  @override
  String get codexFirstTimeInfo =>
      'Para makipag-chat sa karakter na ito, kailangan kong i-download ang Codex engine sa iyong telepono (~2.5 GB). Kapag na-download, ito ay gumagana nang 100% offline.';

  @override
  String get stopDownload => 'Itigil ang Pag-download';

  @override
  String get codexOfflineSupport =>
      'Walang kinakailangang internet pagkatapos ng pag-download';

  @override
  String get poweredByCodex => 'Pinapatakbo ng Codex';

  @override
  String get aboutCodex => 'Tungkol sa Codex';

  @override
  String get codexDescription =>
      'Ang Codex ay isang proprietary AI engine na partikular na binuo para sa Codex Story. Lahat ng pagpoproseso ay nangyayari nang direkta sa iyong device.';

  @override
  String get codexLabelEngine => '🚀 Makina';

  @override
  String get codexLabelPrivacy => '🔒 Privacy';

  @override
  String get codexLabelInternet => '🌐 Internet';

  @override
  String get codexLabelChat => '💬 Makipag-chat';

  @override
  String get codexStatusUnlimitedChat => 'Walang limitasyong pagmemensahe';

  @override
  String get codexStatusPrivacyInfo => 'Hindi umaalis sa device ang data';

  @override
  String get codexStatusNoInternet => 'Hindi kinakailangan (Ganap na offline)';

  @override
  String get codexStatusCheckingDevice => 'Sinusuri ang device...';

  @override
  String get codexStatusCheckingModel => 'Sinusuri ang file ng modelo...';

  @override
  String get codexStatusLoadingContext =>
      'Nilo-load ang mga kabanata at konteksto ng character...';

  @override
  String get codexStatusStartingSession =>
      'Sinisimulan ang session ng character...';

  @override
  String get codexToChatWith => 'upang makipag-chat sa';

  @override
  String codexChatHint(String characterName) {
    return 'Makipag-usap kay $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'Hindi nakita ang file ng modelo. Paki download muna.';

  @override
  String get storyWorldTitle => 'Mundo ng Kwento';

  @override
  String get charactersTab => 'Mga tauhan';

  @override
  String get glossaryTab => 'Talasalitaan';

  @override
  String get timelineTab => 'Timeline';

  @override
  String get factionsTab => 'Mga paksyon';

  @override
  String get worldMapTab => 'Mapa ng Daigdig';

  @override
  String get relationMapTab => 'Mapa ng Relasyon';

  @override
  String get factionName => 'Pangalan ng pangkat';

  @override
  String get factionMotto => 'Motto';

  @override
  String get factionMottoHint => 'Hal: Ang pagkakaisa ay lakas...';

  @override
  String get factionDescription => 'Paglalarawan';

  @override
  String get factionColor => 'Kulay';

  @override
  String get factionMembers => 'Mga miyembro';

  @override
  String get addFaction => 'Magdagdag ng Faction';

  @override
  String get editFaction => 'I-edit ang Faction';

  @override
  String get noFactionsYet => 'Wala pang mga paksyon na idinagdag.';

  @override
  String get selectMembers => 'Pumili ng Mga Miyembro';

  @override
  String memberCount(int count) {
    return '$count Mga Miyembro';
  }

  @override
  String get addRelation => 'Magdagdag ng Relasyon';

  @override
  String get editRelation => 'I-edit ang Relasyon';

  @override
  String get relationType => 'Uri';

  @override
  String get relationRomantic => '❤️ Romantiko';

  @override
  String get relationEnemy => '⚔️ Kaaway';

  @override
  String get relationFamily => '👨‍👩‍👧 Pamilya';

  @override
  String get relationAlly => '🤝 Kakampi';

  @override
  String get relationRival => '🔥 Karibal';

  @override
  String get relationMentor => '🎓 Mentor';

  @override
  String get relationBetrayal => '💔 Pagkakanulo';

  @override
  String get relationServant => '🛡️ Lingkod';

  @override
  String get relationPolitical => '🏛️ Pulitika';

  @override
  String get relationMysterious => '❓ Mahiwaga';

  @override
  String get relationDescription => 'Paglalarawan';

  @override
  String get relationStrength => 'Lakas ng Relasyon';

  @override
  String get relationDirection => 'Direksyon';

  @override
  String get oneWay => 'Isang Daan';

  @override
  String get twoWay => 'Dalawang Daan';

  @override
  String get showAll => 'Lahat';

  @override
  String get connections => 'mga koneksyon';

  @override
  String get noRelationsYet => 'Wala pang idinagdag na ugnayan ng karakter.';

  @override
  String get selectCharacter => 'Piliin ang Character';

  @override
  String get fromCharacter => 'Mula sa';

  @override
  String get toCharacter => 'Upang';

  @override
  String get characterStatus => 'Katayuan';

  @override
  String get statusAlive => 'Buhay';

  @override
  String get statusDead => 'Patay';

  @override
  String get statusMissing => 'Nawawala';

  @override
  String get statusUnknown => 'Hindi alam';

  @override
  String get firstAppearance => 'Unang Pagpapakita';

  @override
  String get firstAppearanceHint => 'Hal: Kabanata 3';

  @override
  String get personalityTraits => 'Mga Katangian ng Pagkatao';

  @override
  String get addTrait => 'Magdagdag ng Trait';

  @override
  String get traitName => 'Pangalan ng Katangian';

  @override
  String get traitNameHint => 'Hal: Lakas ng loob';

  @override
  String get traitValue => 'Halaga (1-10)';

  @override
  String get characterGallery => 'Gallery ng Character';

  @override
  String get addImage => 'Magdagdag ng Larawan';

  @override
  String get characterProfile => 'Profile ng Character';

  @override
  String get worldMap => 'Mapa ng Daigdig';

  @override
  String get uploadMap => 'Mag-upload ng Mapa';

  @override
  String get addPin => 'Magdagdag ng Pin';

  @override
  String get editPin => 'I-edit ang Pin';

  @override
  String get pinTitle => 'Pangalan ng Lokasyon';

  @override
  String get pinDescription => 'Paglalarawan ng Lokasyon';

  @override
  String get noPinsYet => 'Wala pang idinagdag na pin.';

  @override
  String get noMapYet => 'Wala pang na-upload na mapa ng mundo.';

  @override
  String get tapToAddPin => 'Mag-tap sa mapa para magdagdag ng pin';

  @override
  String get authorControls => 'Mga Kontrol ng May-akda';

  @override
  String get visibilitySettings => 'Mga Setting ng Visibility';

  @override
  String get hideItem => 'Magtago';

  @override
  String get showItem => 'Ipakita';

  @override
  String get spoilerProtection => 'Proteksyon ng Spoiler';

  @override
  String get visibleAfterChapter => 'Makikita pagkatapos ng kabanata';

  @override
  String get worldStats => 'World Stats';

  @override
  String get hiddenItems => 'Mga Nakatagong Item';

  @override
  String get visibleItems => 'Mga Nakikitang Item';

  @override
  String get exploreWorld => 'Galugarin ang Mundo';

  @override
  String get worldBuilding => 'Gusali ng Mundo';

  @override
  String get noContentYet => 'Wala pang naidagdag na nilalaman.';

  @override
  String get writeToCreateStory => 'Sumulat upang lumikha ng isang kuwento';

  @override
  String get recordToCreateStory => 'Mag-record para makabuo ng kwento';

  @override
  String get voiceNoteManagementDesc =>
      'May voice note na nakakabit sa iyong kwento. Ano ang gusto mong gawin?';

  @override
  String get draftAutoLoaded => 'Awtomatikong na-load ang draft';

  @override
  String get draftFound => 'Natagpuan ang Draft';

  @override
  String get draftRestoreQuestion =>
      'Mayroon kang hindi na-save na draft. Gusto mo bang i-load ito?';

  @override
  String get noDelete => 'Hindi, Tanggalin';

  @override
  String get yesLoad => 'Oo, Load';

  @override
  String get selectHint => 'Pumili...';

  @override
  String get currentMembers => 'Mga Kasalukuyang Miyembro';

  @override
  String get charactersCount => 'bilangin ang mga Character';

  @override
  String get wordCountLabel => 'bilangin ang mga Salita';

  @override
  String get overview => 'Pangkalahatang-ideya';

  @override
  String get analytics => 'Analytics';

  @override
  String get quickLook => 'Mabilis na Tumingin';

  @override
  String get likesNoun => 'Mga gusto';

  @override
  String get commentsNoun => 'Mga komento';

  @override
  String get libraryNoun => 'Aklatan';

  @override
  String get authorNoteTab => 'Author\'s Note';

  @override
  String get storyTip => 'Tip sa Kwento';

  @override
  String get dashboardAuthorNoteDesc =>
      'Tiyaking mataas ang kalidad ng iyong cover image. Ang mga mambabasa ay nag-click sa mga kaakit-akit na pabalat na 40% pa.';

  @override
  String get formatInteractive => 'Interactive na Kwento';

  @override
  String get formatStandard => 'Pamantayan';

  @override
  String get interactiveStoryDesc =>
      'Gumawa ng interactive na fiction na may mga sumasanga na landas at iba\'t ibang mga pagtatapos batay sa mga pagpipilian ng mambabasa.';

  @override
  String get standardStoryDesc =>
      'Tradisyunal na linear na karanasan sa pagbasa na nakasulat sa bawat kabanata.';

  @override
  String get nodes => 'Mga node';

  @override
  String get roadmap => 'Roadmap';

  @override
  String get howToWriteInteractive => 'Paano Sumulat ng Interactive Story?';

  @override
  String get howToWriteStep1Title => 'Lumikha ng Start Node';

  @override
  String get howToWriteStep1Desc =>
      'Ang unang node na idaragdag mo ay nagiging entry point ng kuwento.';

  @override
  String get howToWriteStep2Title => 'Sumulat ng Teksto ng Kwento';

  @override
  String get howToWriteStep2Desc =>
      'Isulat ang mga talata na makikita ng mambabasa sa loob ng node.';

  @override
  String get howToWriteStep3Title => 'Magdagdag ng mga Opsyon sa Desisyon';

  @override
  String get howToWriteStep3Desc =>
      'Magdagdag ng mga button tulad ng \'Go left\', \'Go right\' para sa mambabasa.';

  @override
  String get howToWriteStep4Title => 'Mag-link ng mga Node';

  @override
  String get howToWriteStep4Desc =>
      'Piliin kung saang node hahantong ang bawat desisyon.';

  @override
  String get howToWriteStep5Title => 'Itakda ang Mga End Point';

  @override
  String get howToWriteStep5Desc =>
      'Markahan ang mga node kung saan nagtatapos ang kuwento bilang \'End Point\'.';

  @override
  String get gotItClose => 'Nakuha ko, malapit na';

  @override
  String get totalNodes => 'Kabuuang mga Node';

  @override
  String get endPoints => 'Mga Punto ng Pagtatapos';

  @override
  String get noChoiceNodes => 'Walang Pagpipilian';

  @override
  String get unlinkedOptions => 'Na-unlink';

  @override
  String get fullyLinked => 'Ganap na Naka-link';

  @override
  String get missingLink => 'Nawawalang Link';

  @override
  String get noOptions => 'Walang Opsyon';

  @override
  String get endNode => 'Tapusin ang Node';

  @override
  String get unlinked => 'Na-unlink';

  @override
  String get notSet => 'Hindi Nakatakda';

  @override
  String nodeOptions(int count) {
    return 'Mga Pagpipilian: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Sigurado ka bang gusto mong tanggalin ang node na ito at ang mga naka-link na opsyon nito?';

  @override
  String get treeStartNode => 'Simulan ang Node';

  @override
  String get treeNormalNode => 'Regular na Node';

  @override
  String get treeEndNode => 'Tapusin ang Node';

  @override
  String get treeWarning => 'Nawawala/Error';

  @override
  String routeTo(String target) {
    return 'Target: $target';
  }

  @override
  String get nodeEditor => 'Editor ng Node';

  @override
  String get addNode => 'Magdagdag ng Bagong Node';

  @override
  String get editNode => 'I-edit ang Node';

  @override
  String get nodeTitle => 'Pamagat ng Node';

  @override
  String get nodeContent => 'Nilalaman ng Kwento';

  @override
  String get nodeTitleHint => 'Hal: Ang Madilim na Kagubatan';

  @override
  String get nodeContentHint =>
      'Ano ang nangyayari sa bahaging ito ng kuwento? Ilarawan ang eksena...';

  @override
  String get nodeIsEnd => 'Ito ba ay isang END point?';

  @override
  String get nodeIsEndDesc =>
      'Kung pipiliin, walang mga pagpipilian na ibibigay at ang kuwento ay nagtatapos dito.';

  @override
  String get options => 'Mga pagpipilian';

  @override
  String get addOption => 'Magdagdag ng Opsyon';

  @override
  String get optionTextHint => 'Hal: Pumunta sa mas malalim na kagubatan';

  @override
  String get targetNodeNotSet => 'Hindi nakatakda ang target na node';

  @override
  String targetNodeSet(String target) {
    return 'Target: $target';
  }

  @override
  String get selectTargetNode => 'Piliin ang Target na Node';

  @override
  String get nodeStartStart => 'Magsimulang Muli';

  @override
  String nodeTransitions(int count) {
    return 'Hakbang $count';
  }

  @override
  String get decisionRequired => 'Kinakailangan ang Desisyon:';

  @override
  String get noOptionForReader =>
      'Walang idinagdag na opsyon para sa mambabasa dito.';

  @override
  String get optionNotLinked =>
      'Ang opsyong ito ay hindi pa naka-link sa anumang node!';

  @override
  String get storyEnd => 'ANG WAKAS';

  @override
  String storyEndSteps(int count) {
    return 'Naabot mo ang pagtatapos na ito sa $count na mga hakbang!';
  }

  @override
  String get storyEndChoices =>
      'Ang iyong mga pagpipilian ay humantong sa iyo sa pagtatapos na ito.';

  @override
  String get playAgainDiff => 'Maglaro Muli gamit ang Iba\'t ibang Pagpipilian';

  @override
  String get badgeInteractive => 'INTERACTIVE';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'AUDIOBOOK';

  @override
  String get likeLoginRequired => 'Kailangan mong mag-log in para magustuhan.';

  @override
  String get giftLoginRequired =>
      'Kailangan mong mag-log in para magpadala ng regalo.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Mga barya na ipinadala sa may-akda! Salamat 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Nabigong magpadala ng regalo: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Nagkaroon ng error: $error';
  }

  @override
  String get targetNodeNotFound => 'Hindi nakita ang target na node.';

  @override
  String get noDataFound => 'Walang nakitang data.';

  @override
  String get goBack => 'Bumalik ka';

  @override
  String welcomeUser(String name) {
    return 'Maligayang pagdating, $name';
  }

  @override
  String get writeJourneyReady =>
      'Ano ang maaari mong gawin ngayon sa iyong paglalakbay sa pag-akda?';

  @override
  String get coAuthors => 'Mga Co-Authors';

  @override
  String get addCoAuthor => 'Idagdag';

  @override
  String get noCoAuthorsYet => 'Wala pang co-authors.';

  @override
  String get searchUserHint => 'Maghanap gamit ang username...';

  @override
  String get coAuthorInviteTitle => 'Co-Author Imbitasyon';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return 'Idinagdag ka ni $senderName bilang co-author sa kwentong \'$senderName\'!';
  }

  @override
  String get unnamedStory => 'Kuwento na walang pangalan';

  @override
  String get anonymousWriter => 'Isang manunulat';

  @override
  String currentlyEditing(String name) {
    return 'Kasalukuyang ine-edit: $name';
  }

  @override
  String get unnamedCoAuthor => 'Kasamang May-akda';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Inirerekomenda naming mag-iwan ng kahit man lang 3 kabanata nang libre para sa Codex Originals. Kung nasiyahan ang mga mambabasa sa mga unang kabanata, gugustuhin nilang bilhin ang natitirang bahagi ng kuwento.';

  @override
  String get swipeUpForNextCody =>
      'Mag-swipe pataas para sa susunod na Cody\'s';

  @override
  String get featuresSection => 'MGA TAMPOK';

  @override
  String get codexWrapped => 'Nakabalot ang Codex';

  @override
  String get codexWrappedDesc => 'Ang iyong taunang buod ng pagbabasa';

  @override
  String get readingChallenges => 'Mga Hamon sa Pagbasa';

  @override
  String get readingChallengesDesc =>
      'Itakda ang iyong mga layunin sa pagbabasa';

  @override
  String get writingStreak => 'Writing Streak';

  @override
  String get writingStreakDesc =>
      'Subaybayan ang iyong pang-araw-araw na gawi sa pagsusulat';

  @override
  String get bookClubs => 'Mga Book Club';

  @override
  String get bookClubsDesc => 'Basahin at talakayin nang magkasama';

  @override
  String get writingMarathon => 'Pagsusulat ng Marathon';

  @override
  String get writingMarathonDesc => 'NaNoWriMo-style na mga kaganapan';

  @override
  String get wrappedLoading => 'Pagbubuod ng iyong taon...';

  @override
  String get wrappedNoData => 'Hindi pa sapat ang data';

  @override
  String get wrappedNoDataDesc =>
      'Panatilihin ang pagbabasa at pagsusulat upang i-unlock ang iyong Codex Wrapped!';

  @override
  String get wrappedSwipe => 'Mag-swipe';

  @override
  String wrappedYourYear(int year) {
    return '$year Ang Iyong Taon!';
  }

  @override
  String get wrappedStoriesRead => 'mga kwentong binasa';

  @override
  String get wrappedTopGenre => 'Nangungunang Genre';

  @override
  String get wrappedTopGenreDesc => 'Ang genre na nagnakaw ng iyong puso';

  @override
  String get wrappedReadingTime => 'Kabuuang Oras ng Pagbasa';

  @override
  String get wrappedReadingTimeDesc =>
      'oras na ginugol sa pagsisid sa mga kuwento';

  @override
  String get wrappedWordsRead => 'Word Marathon';

  @override
  String get wrappedWordsReadDesc => 'mga salitang binabasa';

  @override
  String get wrappedWriterSoul => 'Kaluluwa ng Manunulat';

  @override
  String get wrappedWriterSoulDesc => 'mga salitang nakasulat';

  @override
  String wrappedPercentile(int percentile) {
    return 'Ikaw ay nasa tuktok $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Sa mga mambabasa ng Codex';

  @override
  String get wrappedLongestStreak => 'Pinakamahabang Streak';

  @override
  String get wrappedLongestStreakDesc =>
      'magkakasunod na araw ng pagsulat — kahanga-hanga!';

  @override
  String get quizTitle => 'Aling Character ka?';

  @override
  String get quizDesc => 'Kumuha ng pagsusulit sa personalidad!';

  @override
  String get quizYouAre => 'ikaw ay...';

  @override
  String quizShareText(String name) {
    return 'Nakakuha ako ng $name! Aling karakter ka? #Codex';
  }

  @override
  String get quizChatBtn => 'Chat';

  @override
  String get quoteStudioTitle => 'Quote Card';

  @override
  String get quoteStudioShareBtn => 'Ibahagi';

  @override
  String get quoteCardTitle => 'Quote Card';

  @override
  String get quoteShare => 'Ibahagi';

  @override
  String get challengesTitle => 'Mga Hamon sa Pagbasa';

  @override
  String get challengesEmpty => 'Wala pang nakatakdang layunin';

  @override
  String get challengesEmptyDesc =>
      'Magtakda ng mga layunin sa pagbabasa upang mapalakas ang iyong pagganyak!';

  @override
  String get challengesAddGoal => 'Magdagdag ng Layunin';

  @override
  String get challengesPickGoal => 'Pumili ng Layunin';

  @override
  String get challengesSetTarget => 'Itakda ang Iyong Target';

  @override
  String challengesGoalSet(int target) {
    return 'Itakda ang layunin: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Layunin sa Pagbasa';
  }

  @override
  String get challengeGenreExplorer => 'Genre Explorer';

  @override
  String get challengeNewAuthors => 'Pagtuklas ng Bagong May-akda';

  @override
  String get challengeReadingMarathon => 'Pagbabasa ng Marathon';

  @override
  String get challengeChapterHunter => 'Mangangaso ng Kabanata';

  @override
  String get streakTitle => 'Writing Streak';

  @override
  String get streakDaysInRow => 'sunud-sunod na araw';

  @override
  String streakLongest(int days) {
    return 'Pinakamatagal: $days araw';
  }

  @override
  String get streakCalendar => 'Pagsusulat ng Kalendaryo';

  @override
  String get streakDailyGoal => 'Pang-araw-araw na Layunin';

  @override
  String get streakRecordStreak => 'Record Streak';

  @override
  String get streakFreezing => 'Nagyeyelo ang streak!';

  @override
  String get streakFreezingDesc =>
      'Hindi ka nagsulat ngayon. Iligtas ang iyong streak para sa 10 barya!';

  @override
  String get streakRescue => 'Pagsagip';

  @override
  String get streakRescued => 'Nailigtas si streak! 🔥';

  @override
  String get streakNotEnoughCoins => 'Hindi sapat ang mga barya';

  @override
  String get streakLessLabel => 'Mas kaunti';

  @override
  String get streakMoreLabel => 'Higit pa';

  @override
  String get streakWords => 'Mga salita';

  @override
  String get bookClubTitle => 'Mga Book Club';

  @override
  String get bookClubDiscover => 'Tuklasin';

  @override
  String get bookClubMine => 'Aking mga Club';

  @override
  String get bookClubCreate => 'Lumikha ng Club';

  @override
  String get bookClubJoin => 'Sumali';

  @override
  String get bookClubJoined => 'Sumali sa club! 🎉';

  @override
  String get bookClubCreated => 'Nagawa ang club! 🎉';

  @override
  String get bookClubNoClubs => 'Wala pang club. Lumikha ng una!';

  @override
  String get bookClubNoJoined => 'Hindi ka pa sumasali sa anumang club';

  @override
  String get bookClubName => 'Pangalan ng Club';

  @override
  String get bookClubDescription => 'Paglalarawan';

  @override
  String get bookClubStoryId => 'Story ID (opsyonal)';

  @override
  String bookClubMembers(int count) {
    return '$count miyembro';
  }

  @override
  String get liveReadingTitle => 'Live na Pagbasa';

  @override
  String get liveLabel => 'LIVE';

  @override
  String get liveListeners => 'mga tagapakinig';

  @override
  String get liveYouAreReading => 'Nagbabasa ka';

  @override
  String get liveYouAreListening => 'Nakikinig';

  @override
  String get liveReading => 'Nagbabasa ka';

  @override
  String get liveListening => 'Nakikinig';

  @override
  String get liveWriteMsg => 'Sumulat ng mensahe...';

  @override
  String get liveChatHint => 'Mag-type ng mensahe...';

  @override
  String get liveSessionEnded => 'Natapos ang session';

  @override
  String get betaReaderTitle => 'Pumili ng Mga Beta Reader';

  @override
  String get betaReaderInfo =>
      'Maaaring magbasa at magkomento ang mga piling mambabasa sa kabanata bago ito mai-publish. Maaari kang pumili ng hanggang 5 tao.';

  @override
  String betaReaderSend(int count) {
    return 'Ipadala ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Ipinadala sa $count beta reader! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Walang nakitang mga tagasunod';

  @override
  String get betaInviteTitle => '📝 Beta Reading Invite';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Inimbitahan kang basahin ang \"$storyTitle\" — $storyTitle bago ito ma-publish!';
  }

  @override
  String get marathonTitle => 'Pagsusulat ng Marathon';

  @override
  String get marathonStyle => 'NaNoWriMo Style';

  @override
  String get marathonActiveEvents => 'Mga Aktibong Kaganapan';

  @override
  String get marathonLeaderboard => '🏆 Leaderboard';

  @override
  String get marathonNoEvents => 'Walang aktibong kaganapan sa ngayon';

  @override
  String get marathonComingSoon =>
      'Magsisimula ang malaking marathon sa Nobyembre!';

  @override
  String get marathonJoin => 'Sumali';

  @override
  String marathonTargetWords(int target) {
    return 'Target: $target salita';
  }

  @override
  String get marathonJoined => 'Sumali ka sa marathon! ✍️';

  @override
  String get marathonWords => 'mga salita';

  @override
  String marathonTarget(int count) {
    return 'Target: $count salita';
  }

  @override
  String marathonWordCount(int count) {
    return '$count salita';
  }

  @override
  String get giftChapterTitle => '🎁 Regalo sa Episode!';

  @override
  String get giftChapterPrice => 'Para sa 5 barya';

  @override
  String get giftSearchUser => 'Maghanap ng user...';

  @override
  String get giftSendBtn => 'Ipadala 🎁';

  @override
  String get giftNotEnoughCoins => 'Hindi sapat ang mga barya';

  @override
  String get giftAlreadyOwned =>
      'Pagmamay-ari na ng user na ito ang kabanatang ito';

  @override
  String get giftNotifTitle => '🎁 Regalo sa Kabanata!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return 'Niregaluhan ka ni $sender ng chapter na \"$sender\"!';
  }

  @override
  String get audioComments => 'Mga Komento sa Audio';

  @override
  String get audioCommentsRecord => 'Itala';

  @override
  String get audioCommentsStop => 'Tumigil ka';

  @override
  String get audioCommentsEmpty =>
      'Wala pang audio na komento. Maging una! 🎙️';

  @override
  String get audioCommentAdded => 'Idinagdag ang komento sa audio!';

  @override
  String get spoilerLabel => '⚠️ Spoiler — I-tap para ipakita';

  @override
  String purchaseBuyAll(int price) {
    return 'Bilhin Lahat ($price coin)';
  }

  @override
  String get purchaseBuyAllDesc =>
      'I-unlock ang lahat ng mga kabanata nang sabay-sabay';

  @override
  String get purchaseBuyAllTitle => 'Bilhin ang Lahat ng Kabanata';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'I-unlock ang lahat ng kabanata para sa $price na mga barya? (20% na diskwento!)';
  }

  @override
  String get purchaseBuyBtn => 'BUMILI';

  @override
  String get purchaseSuccess => 'Na-unlock ang lahat ng mga kabanata! 🎉';

  @override
  String get pdfExportTitle => 'I-download bilang PDF';

  @override
  String get pdfExportDesc => 'Basahin ang kwento offline';

  @override
  String get pdfGenerating => 'Bumubuo ng PDF...';

  @override
  String get pdfGenerateError => 'Hindi makabuo ng PDF';

  @override
  String get voiceMappingTitle => 'Voice Mapping';

  @override
  String get voiceMappingSave => 'I-save';

  @override
  String get voiceMappingInfo =>
      'Pumili ng ibang boses para sa bawat karakter. Sa panahon ng pagbabasa ng TTS, babasahin ang mga diyalogo gamit ang nakamapang boses.';

  @override
  String get voiceMappingSaved => 'Na-save ang mga voice mapping! 🎙️';

  @override
  String get voiceMappingNarrator => 'Narrator';

  @override
  String get fanficLabel => 'Fan Fiction';

  @override
  String get fanficOriginalStory => 'Orihinal na Kwento';

  @override
  String get fanficBadge => 'FAN FICTION';

  @override
  String get fanficCreateLabel => 'Fan fiction ba ito?';

  @override
  String get fanficSelectOriginal => 'Piliin ang orihinal na kuwento';

  @override
  String get storyViews => 'Mga view';

  @override
  String get storyLikes => 'Mga gusto';

  @override
  String get storyStatus => 'Katayuan';

  @override
  String get storyCompleted => 'Nakumpleto';

  @override
  String get storyOngoing => 'Patuloy';

  @override
  String get storyCopyright => 'Copyright';

  @override
  String get storyAllRightsReserved => 'Lahat ng Karapatan ay Nakalaan';

  @override
  String get storyTargetAudience => 'Target na Audience';

  @override
  String get storyGeneral => 'Heneral';

  @override
  String storyChapter(int num) {
    return 'Kabanata $num';
  }

  @override
  String get settingsLibrary => 'Aklatan';

  @override
  String get editorPicksManagement => 'Pamamahala ng Mga Pinili ng Editor';

  @override
  String get editorPicksAddList => 'Magdagdag ng Listahan';

  @override
  String get editorPicksCreateNew => 'Lumikha ng Bago';

  @override
  String get editorPicksShowOnHome => 'Ipakita sa Home';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Kapag naka-off ang feature na ito, hindi lalabas ang mga pick sa home page.';

  @override
  String get editorPicksNoneYet => 'Wala pang napiling editor';

  @override
  String get editorPicksGetStarted =>
      'Magsimula sa \"Magdagdag ng Listahan\" o \"Gumawa ng Bago\"';

  @override
  String get editorPicksUntitled => 'Walang pamagat';

  @override
  String get editorPicksUnknown => 'Hindi alam';

  @override
  String editorPicksStoryCount(int count) {
    return '$count kwento';
  }

  @override
  String get editorPicksDeactivate => 'I-deactivate';

  @override
  String get editorPicksActivate => 'I-activate';

  @override
  String get editorPicksChangePriority => 'Baguhin ang Priyoridad';

  @override
  String get editorPicksEdit => 'I-edit';

  @override
  String get editorPicksDeleteLabel => 'Tanggalin';

  @override
  String get editorPicksPriorityHint => 'Priyoridad (mas mataas = tuktok)';

  @override
  String get editorPicksCancel => 'KANSELAHIN';

  @override
  String get editorPicksSave => 'MAGTIPID';

  @override
  String get editorPicksDeleteTitle => 'Tanggalin ang Pick';

  @override
  String editorPicksDeleteConfirm(String title) {
    return 'Ang \"$title\" ay tatanggalin. Sigurado ka ba?';
  }

  @override
  String get editorPicksDeleteButton => 'I-DELETE';

  @override
  String get editorPicksImportPublicLists =>
      'Mag-import ng mga Pampublikong Listahan';

  @override
  String get editorPicksNoPublicLists =>
      'Walang nakitang pampublikong listahan ng babasahin';

  @override
  String get editorPicksUnnamed => 'Walang pangalan';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator kwento';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" idinagdag sa mga pinili ng editor!';
  }

  @override
  String get editorPicksDefaultCurator => 'Mga Editor ng Codex';

  @override
  String get editorPicksNewPickTitle => 'Bagong Pinili ng Editor';

  @override
  String get editorPicksTitleLabel => 'Pamagat';

  @override
  String get editorPicksTitleHint => 'Para sa Tag-ulan...';

  @override
  String get editorPicksCuratorLabel => 'Pangalan ng Editor';

  @override
  String get editorPicksCoverUrlLabel => 'Cover URL (opsyonal)';

  @override
  String get editorPicksTagsLabel => 'Mga Tag (pinaghihiwalay ng kuwit)';

  @override
  String get editorPicksTagsHint => 'romantiko, pakikipagsapalaran';

  @override
  String get editorPicksCreateButton => 'GUMAWA';

  @override
  String get editorPicksCreatedSuccess => 'Nagawa ang bagong pick!';

  @override
  String get editorPicksEditTitle => 'I-edit ang Pick';

  @override
  String get editorPicksCoverUrlShort => 'Cover URL';

  @override
  String get editorPicksTagsShortLabel => 'Mga tag (kuwit)';

  @override
  String get editorPicksUpdateButton => 'I-UPDATE';

  @override
  String get editorPicksSectionTitle => 'Mga Pinili ng Editor';

  @override
  String get storyDnaTitle => 'Iyong Story DNA';

  @override
  String get storyDnaSubtitle => 'Ang iyong mga gawi sa pagbabasa';

  @override
  String get writerStories => 'Mga kwento';

  @override
  String get writerReads => 'Nagbabasa';

  @override
  String get writerFollowers => 'Mga tagasunod';

  @override
  String get searchInStories => 'Maghanap sa mga kwento...';

  @override
  String get collaboratorsTab => 'Mga collaborator';

  @override
  String get quickActions => 'Mabilis na Aksyon';

  @override
  String get previewAction => 'Silipin';

  @override
  String get finishAction => 'Tapusin';

  @override
  String get continueAction => 'Magpatuloy';

  @override
  String get mapTab => 'Mapa';

  @override
  String get relationsTab => 'Relasyon';

  @override
  String get detailedAnalysis => 'Detalyadong Pagsusuri';

  @override
  String get analyticsSubtitle =>
      'Tuklasin ang pagganap ng iyong kwento at madla.';

  @override
  String get editMetadata => 'I-edit ang Metadata';

  @override
  String get markAsCompleted => 'Markahan bilang Nakumpleto';

  @override
  String get markAsOngoing => 'Markahan bilang Ongoing';

  @override
  String get dangerZone => 'Danger Zone';

  @override
  String get deleteStoryPermanently => 'Permanenteng Tanggalin ang Kwento';

  @override
  String get globalRanking => 'GLOBAL RANKING';

  @override
  String get newAudioChapterTitle => 'Bagong Audio Chapter';

  @override
  String get untitledStory => 'Walang Pamagat';

  @override
  String get anAuthor => 'Isang May-akda';

  @override
  String get tapToContinue => 'I-tap para magpatuloy';

  @override
  String get deleteDraft => 'Tanggalin ang Draft';

  @override
  String get deleteDraftConfirm =>
      'Sigurado ka bang gusto mong permanenteng tanggalin ang draft na ito?';

  @override
  String get deleteAction => 'Tanggalin';

  @override
  String get analysisTab => 'Pagsusuri';

  @override
  String get notEnoughChaptersForAnalysis =>
      'Hindi sapat ang mga kabanata para sa pagsusuri.';

  @override
  String get engagementScore => 'Iskor ng Pakikipag-ugnayan';

  @override
  String get readingConsistency => 'Consistency sa Pagbasa';

  @override
  String get chapterTransitionRate => 'Rate ng Transition ng Kabanata (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Pamahalaan ang Subscription';

  @override
  String get mySubscribers => 'Aking mga Subscriber';

  @override
  String get mySubscribersDesc => 'Tingnan ang iyong mga subscriber';

  @override
  String get appearance => 'Hitsura';

  @override
  String get mySubscriptionsTitle => 'Aking Mga Subscription';

  @override
  String get webVersionBeta => 'WEB VERSION (BETA)';

  @override
  String get webServer => 'Web Server';

  @override
  String webServerRunning(String url) {
    return 'Tumatakbo: $url';
  }

  @override
  String get webServerDesc =>
      'Isulat ang iyong mga kuwento mula sa iyong desktop browser';

  @override
  String get addressCopied => 'Nakopya ang address sa clipboard!';

  @override
  String get webVersionTitle => 'Bersyon ng Codex Web';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'Ang bersyon ng web ng Codex ay kasalukuyang nasa beta at nasa ilalim ng aktibong pagbuo. Ang tampok na ito ay eksklusibong magagamit sa mga may-akda gamit ang app.';

  @override
  String get whyWebVersion => 'Bakit Web Version?';

  @override
  String get webFeature1 =>
      'Sumulat nang kumportable sa isang malaking screen — gamitin ang malawak na screen ng iyong desktop at buong keyboard upang maisulat ang iyong mga kwento nang mas mahusay.';

  @override
  String get webFeature2 =>
      'Instant synchronization — lahat ng isinulat mo sa iyong telepono o web ay agad na lalabas sa kabilang platform.';

  @override
  String get webFeature3 =>
      'Propesyonal na karanasan sa pagsusulat — dalhin ang iyong karanasan sa may-akda sa susunod na antas na may mas malawak na editor, advanced na toolbar, at interface na pinasadya sa desktop.';

  @override
  String get connectionInfo => 'Impormasyon ng Koneksyon';

  @override
  String get connectionDesc =>
      'Buksan ang address sa itaas sa browser ng iyong computer. Dapat ay nasa parehong Wi-Fi network ang iyong telepono at computer.';

  @override
  String get betaWarning =>
      'Maaaring limitado ang ilang feature sa panahon ng beta, o maaaring mangyari ang mga hindi inaasahang error. Sinusuportahan nito ang 13 iba\'t ibang wika ngunit maaaring may mga nawawalang pagsasalin. Ang iyong feedback ay napakahalaga sa amin.';

  @override
  String get okButton => 'OK';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeLight => 'Liwanag';

  @override
  String get themeDark => 'Madilim';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get chooseTheme => 'Pumili ng tema';

  @override
  String get followDeviceSetting => 'Sundin ang setting ng device';

  @override
  String get brightTheme => 'Maliwanag na tema';

  @override
  String get darkThemeDesc => 'Madilim na tema';

  @override
  String get wrappedTotalReadTime => 'Kabuuang Oras ng Pagbasa';

  @override
  String get wrappedReadHoursDesc => 'oras na sumisid sa mga kuwento';

  @override
  String get wrappedWordMarathon => 'Word Marathon';

  @override
  String get wrappedAuthorSoul => 'May-akda Soul';

  @override
  String get wrappedWordsWrittenDesc => 'mga salitang nakasulat';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Nangungunang $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Sa mga mambabasa ng Codex';

  @override
  String wrappedStreakDays(int days) {
    return '$days araw';
  }

  @override
  String get wrappedStreakDesc => 'nagsulat ng magkasunod — nakakamangha!';

  @override
  String get wrappedKeepExploring => 'Patuloy na mag-explore!';

  @override
  String get challengeYearlyBooksDesc =>
      'Ilang kwento ang babasahin mo ngayong taon?';

  @override
  String get challengeMonthlyGenres => 'Genre Explorer';

  @override
  String get challengeMonthlyGenresDesc =>
      'Magbasa ng mga kuwento sa iba\'t ibang genre ngayong buwan';

  @override
  String get challengeNewAuthorsDesc =>
      'Tumuklas ng mga bagong may-akda ngayong taon';

  @override
  String get challengeReadingHours => 'Pagbabasa ng Marathon';

  @override
  String get challengeReadingHoursDesc =>
      'Ilang oras ka magbabasa ngayong taon?';

  @override
  String get challengeChaptersRead => 'Mangangaso ng Kabanata';

  @override
  String get challengeChaptersReadDesc =>
      'Ilang kabanata ang tatapusin mo ngayong taon?';

  @override
  String get challengeTypeTitle1 => 'Taunang Layunin sa Pagbasa';

  @override
  String get challengeTypeTitle2 => 'Genre Explorer';

  @override
  String get challengeTypeTitle3 => 'Pagtuklas ng Bagong May-akda';

  @override
  String get challengeTypeTitle4 => 'Pagbabasa ng Marathon';

  @override
  String get challengeTypeTitle5 => 'Mangangaso ng Kabanata';

  @override
  String get challengeTypeDesc1 => 'magbasa ng mga kwento';

  @override
  String get challengeTypeDesc2 => 'tumuklas ng iba\'t ibang genre';

  @override
  String get challengeTypeDesc3 => 'tumuklas ng mga bagong may-akda';

  @override
  String get challengeTypeDesc4 => 'magbasa ng mga oras';

  @override
  String get challengeTypeDesc5 => 'tapusin ang mga kabanata';

  @override
  String get bookClubNotStarted => 'Hindi pa nagsisimula';

  @override
  String get bookClubDefaultName => 'Book Club';

  @override
  String get bookClubWeek1 => 'Linggo 1';

  @override
  String get challengeDefault => 'hamon';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Nagta-type...';

  @override
  String get startChatConversation =>
      'Ipadala ang unang mensahe upang simulan ang pag-uusap.';

  @override
  String get chatBubblePost => 'Post';

  @override
  String get chatBubblePostNotFound => 'Hindi nahanap ang post';

  @override
  String get chatBubbleAnonymous => 'Anonymous';

  @override
  String get chatBubbleStory => 'Kwento';

  @override
  String get chatBubbleRead => 'Basahin';

  @override
  String get errorLoadingContent => 'Error sa paglo-load ng content.';

  @override
  String get newLikeTitle => 'Bagong Like!';

  @override
  String chapterWithNumber(int number) {
    return 'Kabanata $number';
  }

  @override
  String get nextChapter => 'SUSUNOD NA KABANATA';

  @override
  String get prevChapter => 'DATING KABANATA';

  @override
  String get shareSelectedText => 'Ibahagi ang napiling teksto';

  @override
  String get selectTextFirst => 'Pumili muna ng text';

  @override
  String get shareAsDiscussionDescription =>
      'Ibahagi bilang isang post sa mga talakayan';

  @override
  String get shareStoryToFriendDescription =>
      'Ipadala ang kwento bilang isang mensahe';

  @override
  String get selectTextToShare => 'Pumili ng text na ibabahagi';

  @override
  String get autoArrange => 'Auto-Arrange';

  @override
  String get factionPowerInfluence =>
      'Mga Halaga ng Kapangyarihan at Impluwensiya';

  @override
  String get factionPower => 'kapangyarihan';

  @override
  String get factionInfluence => 'Impluwensya';

  @override
  String get factionLeader => 'Pinuno ng paksyon';

  @override
  String get factionLeaderRole => 'Pinuno';

  @override
  String get factionNoLeaderSelected => 'Walang Pinili na Pinuno';

  @override
  String get factionNoLeader => 'Walang Pinuno';

  @override
  String get factionNoMembers => 'Wala pang miyembro sa paksyon na ito.';

  @override
  String factionPowerPercent(String value) {
    return 'Lakas ng paksyon: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Impluwensiya: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Pinuno: $name';
  }

  @override
  String get factionPowerLabel => 'kapangyarihan';

  @override
  String get factionInfluenceLabel => 'Impluwensya';

  @override
  String get timelineDateLabel => 'Petsa / Oras';

  @override
  String get mapLoadError => 'Hindi ma-load ang mapa (CORS / Network)';

  @override
  String get mapCartographyPanel => 'CARTOGRAPHY PANEL';

  @override
  String get mapAllLocations => 'Lahat ng Lokasyon';

  @override
  String get mapNoLocationsFound => 'Walang nakitang lokasyon.';

  @override
  String get mapPinLocationType => 'Uri ng Lokasyon';

  @override
  String get mapPinDefault => 'Pamantayang Punto';

  @override
  String get mapPinCastle => 'Castle / Stronghold';

  @override
  String get mapPinCity => 'Lungsod / Settlement';

  @override
  String get mapPinForest => 'Kagubatan / Rehiyon';

  @override
  String get mapPinDungeon => 'Piitan / Cellar';

  @override
  String get mapPinTemple => 'Templo / Sagradong Lugar';

  @override
  String get relationTreeView => 'Family Tree';

  @override
  String get relationNetworkView => 'Relasyon Network';

  @override
  String generationLevel(int level) {
    return 'Henerasyon $level';
  }

  @override
  String get spouse => 'asawa';

  @override
  String get siblings => 'Magkapatid';

  @override
  String get descendants => 'Mga inapo';

  @override
  String get ancestors => 'Mga ninuno';

  @override
  String get familyTreeTab => 'Family Tree';

  @override
  String get moreFamilyTrees => 'Higit pa';

  @override
  String get createFamilyTree => 'Gumawa ng Family Tree';

  @override
  String get familyTreeName => 'Pangalan ng Pamilya';

  @override
  String get familyTreeNameHint => 'hal. Pamilya Crawley';

  @override
  String get addFamilyMember => 'Magdagdag ng Miyembro';

  @override
  String get editFamilyMember => 'I-edit ang Miyembro';

  @override
  String get memberName => 'Pangalan';

  @override
  String get memberNameHint => 'Ilagay ang pangalan ng tao';

  @override
  String get relatedTo => 'Kaugnay Sa';

  @override
  String get relationLabelTitle => 'Relasyon';

  @override
  String get relationLabelHint => 'hal. Anak, Anak, Asawa, Apo...';

  @override
  String get familyFounder => 'Tagapagtatag ng Pamilya';

  @override
  String get noFamilyTreesYet => 'Wala pang nagagawang family tree.';

  @override
  String get noMembersYet =>
      'Wala pang miyembro sa punong ito.\nMagsimula sa pamamagitan ng pagdaragdag ng tagapagtatag.';

  @override
  String get deleteFamilyTree => 'Tanggalin ang Family Tree';

  @override
  String get deleteMember => 'Tanggalin ang Miyembro';

  @override
  String get familyTreeDeleteConfirm =>
      'Sigurado ka bang gusto mong tanggalin ang family tree na ito at ang lahat ng miyembro nito?';

  @override
  String get memberDeleteConfirm =>
      'Sigurado ka bang gusto mong tanggalin ang miyembrong ito?';

  @override
  String get familyTreeCreated => 'Nagawa ang family tree.';

  @override
  String get selectNone => 'Wala (Root Ancestor)';

  @override
  String get founderLabel => 'Tagapagtatag';

  @override
  String get swipeUpDiscover => 'Mag-swipe pataas para matuklasan';

  @override
  String get postSaved => 'Na-save ang post!';

  @override
  String get postUnsaved => 'Inalis ang post mula sa na-save.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Pang-araw-araw na Pag-swipe Pakaliwa: $count';
  }

  @override
  String get matchEveryone => 'lahat';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Nakabahaging Interes: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Nakabahaging Fiction Taste ✍️';

  @override
  String get authorCompatibility => 'Pagkakatugma ng May-akda ✨';

  @override
  String get itsAMatch => 'IT\'S A MATCH! 🎉';

  @override
  String get icebreakerPrompt =>
      'Icebreaker: Tanungin sila:\n\"Ano ang higit na nagbibigay inspirasyon sa iyo kapag nagsusulat?\" ✍️';

  @override
  String get addBook => 'Magdagdag ng Aklat';

  @override
  String get matchProfilePreviewReason => 'Preview ng Profile ✨';

  @override
  String get profileDefaultName => 'Pangalan';

  @override
  String get genrePsychology => 'Sikolohiya';

  @override
  String get genrePersonalGrowth => 'Personal na Paglago';

  @override
  String get focusModeTitle => 'Focus Mode (Pomodoro)';

  @override
  String get focusModeTooltip => 'Focus Mode (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Itakda ang iyong oras ng pagbabasa at manatiling nakatutok. Kikita ka ng 25 XP kapag tapos na ang oras!';

  @override
  String get focusModeComplete =>
      'Matagumpay mong nakumpleto ang Focus Mode! Nakakuha ka ng 25 XP.';

  @override
  String get focusModeCongrats => 'Binabati kita!';

  @override
  String get focusModeClose => 'Isara';

  @override
  String get focusModePause => 'I-pause';

  @override
  String get focusModeResume => 'Ipagpatuloy';

  @override
  String get focusModeStop => 'Tumigil ka';

  @override
  String get focusModeTestLabel => '10 Seg (Test Mode)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Min';
  }

  @override
  String get messagesTab => 'Mga mensahe';

  @override
  String get newDiscussion => 'BAGONG TALAKAYAN';

  @override
  String get filters => 'MGA FILTER';

  @override
  String get allPosts => 'Lahat ng Post';

  @override
  String get popularTopics => 'Mga Popular na Paksa';

  @override
  String get myPosts => 'Aking Mga Post';

  @override
  String get communityFeed => 'Feed ng Komunidad';

  @override
  String get searchDiscussionsHint => 'Maghanap ng mga talakayan...';

  @override
  String get popupAnnouncements => 'Mga Popup na Anunsyo';

  @override
  String get popupAnnouncementsDesc =>
      'Pamahalaan ang mga popup ng custom na anunsyo na ipinapakita sa mga user sa paglulunsad ng app at web.';

  @override
  String get newPopupAnnouncement => 'Bagong Popup Announcement';

  @override
  String get editPopupAnnouncement => 'I-edit ang Anunsyo';

  @override
  String get popupTitle => 'Pamagat ng Anunsyo';

  @override
  String get popupMessage => 'Mensahe ng Anunsyo';

  @override
  String get popupImageUrl => 'URL ng Larawan ng Banner (Opsyonal)';

  @override
  String get popupButtonText => 'Teksto ng Pindutan';

  @override
  String get popupActionUrl => 'Link ng Aksyon (URL - Opsyonal)';

  @override
  String get popupActiveDays => 'Tagal ng Display';

  @override
  String get popupPlatform => 'Target na Platform';

  @override
  String get popupAllPlatforms => 'Lahat ng Platform';

  @override
  String get popupOnlyMobile => 'Mobile lang';

  @override
  String get popupOnlyWeb => 'Lamang Web';

  @override
  String get popupPublishNow => 'I-publish Ngayon';

  @override
  String get popupAutoTranslateAll => 'Isalin sa Lahat ng Wika';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Matagumpay na awtomatikong naisalin sa 13 wika! Suriin ang mga tab upang suriin.';

  @override
  String get popupPreview => 'Silipin';

  @override
  String get popupPreviewMode => 'Preview Mode (Admin Test)';

  @override
  String get popupStatistics => 'Mga istatistika';

  @override
  String get popupViews => 'Mga view';

  @override
  String get popupClicks => 'Mga pag-click';

  @override
  String get popupCtr => 'Click-Through Rate (CTR)';

  @override
  String get popupRemainingDays => 'Natitirang Tagal';

  @override
  String get popupUnlimited => 'Walang limitasyon / Walang Katiyakan';

  @override
  String get popupResetStats => 'I-reset ang Mga Istatistika';

  @override
  String get popupDeleteConfirm =>
      'Sigurado ka bang gusto mong tanggalin ang anunsyo na ito?';

  @override
  String get popupResetStatsConfirm =>
      'Sigurado ka bang gusto mong i-reset ang mga istatistikal na counter?';

  @override
  String get popupNoAnnouncements =>
      'Wala pang naidagdag na mga anunsyo ng popup.';

  @override
  String get popupInspectNow => 'Siyasatin Ngayon';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Upang mag-subscribe sa may-akda at ma-access ang premium na nilalaman, mangyaring gamitin ang Codex mobile app.';

  @override
  String get subscriptionRequiredNotice =>
      'Ang aplikasyon sa subscription ay hindi naaprubahan o aktibo.';

  @override
  String get directMessages => 'Mga Direktang Mensahe';

  @override
  String get selectChatToStart =>
      'Pumili ng isang pag-uusap mula sa listahan upang simulan ang pakikipag-chat.';

  @override
  String get searchChats => 'Maghanap ng mga chat o user...';

  @override
  String get typeYourMessage => 'Mag-type ng mensahe...';

  @override
  String get onlineNow => 'Online';

  @override
  String get adminPortal => 'Codex Admin Portal';

  @override
  String get adminPortalSubtitle =>
      'Kumpletuhin ang system, content, at user management center';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Tanggalin ang Kwento';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Nagpapadala ito ng mga notification ng emoji flower ayon sa wika ng device ng mga user.';

  @override
  String get profilBasariylaTamamlandi =>
      'Matagumpay na nakumpleto ang profile!';

  @override
  String get yetkisizErisim => '⛔ HINDI AUTHORIZED ACCESS';

  @override
  String get yeniHikayeBaslat => 'Magsimula ng Bagong Kwento';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Malaking larawan na lalabas sa itaas ng iyong profile. Inirerekomenda: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Ipinadala ang abiso upang mabilang ang gumagamit!';

  @override
  String get buHikayeYetiskinIcerik =>
      'Ang kwentong ito ay naglalaman ng nilalamang pang-adulto.';

  @override
  String get gider => 'GASTOS';

  @override
  String get dugumKaydedildi => 'Ang node ay nai-save.';

  @override
  String get str1Bolum => '1 episode';

  @override
  String get yeniBolumYaz => 'Sumulat ng Bagong Kabanata';

  @override
  String get hikayeYayinlansinMi => 'I-publish ang Kwento?';

  @override
  String get kanalBulunamadi => 'Hindi nahanap ang channel.';

  @override
  String get str7Gun1Hafta => '7 Araw (1 Linggo)';

  @override
  String get hataNexterror => 'Error: next.error';

  @override
  String get paraKazanmaSatinAlma =>
      'Kumita ng pera, pagbili at mga responsibilidad';

  @override
  String get istatistiklerSifirlandi => 'Na-reset ang mga istatistika.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Wala pang komento.\\nMauna kang magkomento!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Hands-Free Smart Scrolling';

  @override
  String get bolumBasligiYazin => 'Sumulat ng Pamagat ng Seksyon...';

  @override
  String get hikayeyiSil1 => 'I-DELETE ANG STORY';

  @override
  String get bosBolumEkle => 'Magdagdag ng Walang Lamang Seksyon';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Hindi ka maaaring magpadala ng mga regalo sa iyong sariling kuwento!';

  @override
  String get ortalamaOkumaSuresi => 'AVERAGE NA ORAS NG PAGBASA';

  @override
  String get kapakFotografiGuncellendi => 'Na-update ang cover photo!';

  @override
  String get buHikayeIcinHediye =>
      'Ang tampok na pagpapadala ng regalo ay hindi aktibo para sa kuwentong ito.';

  @override
  String get henuzTartismaBulunmuyor => 'Wala pang diskusyon.';

  @override
  String get girisYapmalisiniz => 'Dapat kang mag-log in.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Inihanda ng wizard ang iyong pakikipagsapalaran!';

  @override
  String get magazaUrunIdSku => 'Store Product ID (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'MAGPADALA NG NOTIFICATION SA LAHAT NG USER';

  @override
  String get bolumleriYonet => 'Pamahalaan ang mga Seksyon';

  @override
  String get girisYapmanizGerekiyor => 'Kailangan mong mag-log in';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Habang nagdaragdag ka ng mga node, awtomatikong malilikha ang road map.';

  @override
  String get islemYapiliyor => 'Kasalukuyang Transaksyon...';

  @override
  String get ulkeDagilimi => '🌍 PAHAGI NG BANSA';

  @override
  String get tarihformatdatedata => 'DATE: _formatDate(data[';

  @override
  String get metinKopyalandi => 'Kinopya ang text';

  @override
  String get secenekI1Orn => 'Opsyon i + 1 (Hal: Lumipat pakaliwa)';

  @override
  String get profilFotografi => 'Larawan sa Profile';

  @override
  String get sonGuncellenen => 'Huling Na-update';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'Matagumpay na na-upload ang audio file.';

  @override
  String get buyut => 'palakihin';

  @override
  String get hikayeBasariylaSilindi => 'Ang kwento ay matagumpay na natanggal.';

  @override
  String get henuzKullaniciDilVerisi => 'Wala pang data ng user language.';

  @override
  String get codexYoneticiKonsolu => 'Codex Admin Console';

  @override
  String get str30Gun1Ay => '30 Araw (1 Buwan)';

  @override
  String get sesEsleme => 'Voice Matching';

  @override
  String get pleaseSelectAChannel => 'Mangyaring pumili ng larawan ng channel';

  @override
  String get coinMiktari => 'HALAGA NG BARYA';

  @override
  String get siralamayiGuncelle => 'I-update ang Ranking';

  @override
  String get str2026CodexTumHaklari =>
      '© 2026 Codex. Lahat ng karapatan ay nakalaan.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Ang iyong boto ay matagumpay na nairehistro! Ang kapalaran ng kuwento ay tinutukoy.';

  @override
  String get gelir => 'KITA';

  @override
  String get birMesajYazinGondermek =>
      'Mag-type ng mensahe... (Enter para ipadala, Shift+Enter para sa bagong linya)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Pamahalaan ang seguridad ng iyong account at mga kagustuhan ng user.';

  @override
  String get profilFotografiGuncellendi => 'Na-update ang larawan sa profile!';

  @override
  String get profiliGor => 'Tingnan ang Profile';

  @override
  String get gelismisOzellikler => 'MGA ADVANCED NA TAMPOK';

  @override
  String get sekmeBulunamadi => 'Hindi nahanap ang tab';

  @override
  String get appleGirisHatasiE => 'Apple Login Error: e';

  @override
  String get profiliGoruntule => 'Tingnan ang Profile';

  @override
  String get detayIcinTikla => 'I-click para sa mga detalye';

  @override
  String get yapayZekaOzellikleriniTum =>
      'I-on/i-off ang mga feature ng AI para sa lahat ng user.';

  @override
  String get str1BuradanBasla => '1. MAGSIMULA DITO';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Sigurado ka bang gusto mong mag-log out sa iyong account?';

  @override
  String get ornekAlintiEkle => '🎲 Magdagdag ng Sample Quote';

  @override
  String get str3Gun => '3 Araw';

  @override
  String get hikayeDallanmaHaritasi => 'Story Branching Map';

  @override
  String get enCokOkunan10 => 'Nangungunang 10 Pinakamaraming Nabasang Kwento';

  @override
  String get yazarVeyaKullaniciAra => 'Maghanap ng may-akda o gumagamit...';

  @override
  String get buyuMaceraOkulVe =>
      'Magic, adventure, paaralan at immersive universe';

  @override
  String get ornCodex32Buyuk => 'Hal: Codex 3.2 Major Update!';

  @override
  String get yeniBolumOlusturVe => 'Gumawa at I-mount ang Bagong Partition';

  @override
  String get otomatikTaslakOlusturur => 'Awtomatikong gumagawa ng mga draft';

  @override
  String get yorumunuzuYazin => 'Isulat ang iyong komento...';

  @override
  String get lutfenBirHikayeSecin => 'Mangyaring pumili ng isang kuwento.';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'I-publish bilang isang bayad na kuwento';

  @override
  String get degistir => 'Baguhin';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Naipadala ang notification para mabilang ang user sa mga wika[selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi => 'Walang nakitang file na ipe-play';

  @override
  String get yoneticiPaneliniAc => 'Buksan ang Admin Panel';

  @override
  String get siralama => 'Pag-aayos';

  @override
  String get henuzMesajinizYok => 'Wala ka pang mensahe';

  @override
  String get str10801620Onerilir => 'Inirerekomenda ang 1080×1620';

  @override
  String get okumaHizi => 'Bilis ng Pagbasa';

  @override
  String get lutfenEnAzBir =>
      'Mangyaring punan ang pamagat at teksto ng anunsyo sa hindi bababa sa isang wika.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Referral Link (URL - Karaniwan para sa Lahat ng Wika)';

  @override
  String get str14Gun2Hafta => '14 na Araw (2 Linggo)';

  @override
  String get str10Bolum => '10 episodes';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'Wala pang data ng kasarian.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Mga panuntunan sa platform, tuntunin ng paggamit at mga patakaran sa privacy.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Pabilog na avatar na lalabas sa iyong mga kwento at komento.';

  @override
  String get sehirDagilimi => '🏙️ PAMAMAGITAN NG LUNGSOD';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Nagpapadala ng notification sa lahat ng user.';

  @override
  String get tumHayaletVerileriSiler =>
      'Tinatanggal ang lahat ng ghost data at sini-sync ang mga counter sa totoong data.';

  @override
  String get altin => 'ginto';

  @override
  String get enCokBegenilen => 'Pinaka Nagustuhan';

  @override
  String get magazaUrunId => 'STORE PRODUCT ID';

  @override
  String get enFazla2Secenek => 'Pinakamataas na 2 pagpipilian';

  @override
  String get kisaBirAltNot =>
      'Maaari kang magdagdag ng maikling footnote o konteksto.';

  @override
  String get kapakResmiSec => 'Piliin ang Cover Image';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Text ng anunsyo na ipapakita sa mga user...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Sigurado ka bang gusto mong tanggalin ang seksyong ito? Ang pagkilos na ito ay hindi maaaring i-undo.';

  @override
  String get nasilYapilir => 'Paano?';

  @override
  String get dileOzelBildirim => 'PAUNAWA SA TIYAK NA WIKA';

  @override
  String get fotografYuklenemediE => 'Nabigong i-load ang larawan: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Bagong seksyon na ginawa at naka-link: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Wala pang mensaheng naipadala sa channel.';

  @override
  String get ozelBirArkaPlan =>
      'Mag-upload ng custom na larawan sa background o i-customize ang mga gradient ng kulay.';

  @override
  String get yeniDuyuru => 'BAGONG ANNOUNCEMENT';

  @override
  String get str90Gun3Ay => '90 Araw (3 Buwan)';

  @override
  String get duyuruSilindi => 'Ang anunsyo ay tinanggal.';

  @override
  String get hataSnapshoterror => 'Error: snapshot.error';

  @override
  String get yorumGonderilemedi => 'Hindi maipadala ang komento.';

  @override
  String get duyuruyuSil => 'Tanggalin ang Anunsyo';

  @override
  String get buHikayeyeIlkYorumu => 'Maunang magkomento sa kwentong ito!';

  @override
  String get ilkBolumuYaz => 'Isulat ang Unang Kabanata';

  @override
  String get gelismisDuzenleyici => 'Advanced na Editor';

  @override
  String get bildirimIcerigi => 'Nilalaman ng Notification';

  @override
  String get bolumBasligi => 'Pamagat ng Seksyon...';

  @override
  String get buHikayeninTelifHaklari =>
      'Ang copyright ng kwentong ito ay sa akin.';

  @override
  String get coinMiktari1 => 'Dami ng Barya';

  @override
  String get sesEslemeleriKaydedildi => 'Nai-record ang mga voice match!';

  @override
  String get str3YazarNotuAciklama =>
      '3. Tala / Paglalarawan ng May-akda (Opsyonal)';

  @override
  String get kirpBaslangic => 'Trim Start';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Kumita ng pera mula sa iyong mga gawa, taasan ang katayuan ng iyong may-akda at lumahok sa mga kaganapan.';

  @override
  String get enCokOkunan => 'Karamihan Nabasa';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Matagumpay na nai-publish ang multilingual na pop-up na anunsyo!';

  @override
  String get sesliOkumaTts => 'Basahin nang malakas (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (currencySym)';

  @override
  String get onizleTest => 'Preview (Pagsusulit)';

  @override
  String get ceviriHatasiE => 'Error sa pagsasalin: e';

  @override
  String get hataE => 'Error: e';

  @override
  String get sesDosyasiSecilirkenHata => 'Error sa pagpili ng audio file: e';

  @override
  String get konumAlinamadiE => 'Nabigong makuha ang lokasyon: e';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'Ang pag-aayos ay nagse-save ng data ng sequence.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Matagumpay na naihatid sa lahat ng gumagamit.';

  @override
  String get anaSayfayaDon => 'Bumalik sa Home Page';

  @override
  String get yeniSohbetBaslat => 'Magsimula ng Bagong Chat';

  @override
  String get satis => 'BENTA';

  @override
  String get vazgec => 'Kanselahin';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Sumulat ng isang sunud-sunod na pangungusap o quote na kukuha ng atensyon ng mga mambabasa.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Mag-upgrade para sa karanasang walang ad, mga eksklusibong episode at higit pa.';

  @override
  String get koleksiyonAdi => 'Pangalan ng koleksyon...';

  @override
  String get yeniYorum => 'Bagong Komento';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Ang iyong kwento ay makikita ng mga mambabasa. Gusto mo bang magpatuloy?';

  @override
  String get kucult => 'bawasan';

  @override
  String get sistemOnarildiResult => '✅ System Repair: resulta[';

  @override
  String get topluSistemMesaji => 'Bulk System Message';

  @override
  String get str365Gun1Yil => '365 Araw (1 Taon)';

  @override
  String get burasiHenuzBaglanmadi =>
      'Ang Lugar na Ito ay Hindi Pa Nakakonekta!';

  @override
  String get dileOzelTopluBildirim => 'Bulk Notification na Partikular sa Wika';

  @override
  String get mesajIcerigi => 'Nilalaman ng Mensahe';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Mga episode na maaari mong pakinggan mula sa mga master voice actor';

  @override
  String get ayarlarYakindaEklenecek => 'Malapit nang idagdag ang mga setting';

  @override
  String get simdiYukselt => 'MAG-UPGRADE NGAYON';

  @override
  String get yorumBegenisi => 'Comment Likes';

  @override
  String get oynatmaHatasiE => 'Error sa pag-playback: e';

  @override
  String get gorselAfisUrlIstege =>
      'URL ng Larawan / Banner (Opsyonal - Karaniwan)';

  @override
  String get hemenBaslayalim => 'Magsimula Na Natin!';

  @override
  String get gecersizGorselUrl => '⚠️ Di-wastong URL ng Larawan';

  @override
  String get ileri => 'Pasulong';

  @override
  String get gumus => 'pilak';

  @override
  String get yazarlar => 'Mga may-akda';

  @override
  String get siteyeDon => 'Bumalik sa Site';

  @override
  String get destekYaniti => 'Tugon sa Suporta';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'Magbahagi ng mga quote sa discovery feed';

  @override
  String get str1HikayeBaglantisiIstege => '1. Link ng Kwento (Opsyonal)';

  @override
  String get usernameStreakGunSeri => '@username • 🔥 streak day serial • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Awtomatikong nire-renew buwan-buwan';

  @override
  String get ornIncele => 'Hal: Balik-aral';

  @override
  String get yetiskinIcerik18 => 'Pang-adultong Nilalaman (18+)';

  @override
  String get yorumunuzGonderildi => 'Naipadala na ang iyong komento!';

  @override
  String get baskaBirHikayedenIlham => 'Inspired sa ibang story';

  @override
  String get baslikVeIcerikBos =>
      'Ang pamagat at nilalaman ay hindi maaaring walang laman!';

  @override
  String get lutfenOnceBirDilde =>
      'Pakisulat muna ang pamagat at mensahe sa isang wika, pagkatapos ay awtomatikong isalin.';

  @override
  String get herkeseGonder => 'IPADALA SA LAHAT';

  @override
  String get kapakFotografi => 'Larawan sa Pabalat';

  @override
  String get cikar => 'INTERES';

  @override
  String get henuzYasVerisiBulunmuyor => 'Wala pang data ng edad.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Pamagat (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'Mangyaring maglagay ng quote o teaser text.';

  @override
  String get mesajiniz => 'Ang iyong mensahe...';

  @override
  String get hataOlustuE => 'Nagkaroon ng error: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Ang mga abiso ay ipinapadala...';

  @override
  String get yalnizcaCodex => 'Codex lang';

  @override
  String get toplulugunEnCokOkudugu =>
      'Ang mga kuwentong pinakanabasa at pinag-uusapan ng komunidad';

  @override
  String get ortakliktanCikar => 'Lumabas sa Partnership';

  @override
  String get bolumKaydedildi => 'Naitala ang episode';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'I-access ang system administration, moderation, finance at showcase na mga tool.';

  @override
  String get alintilandi => 'Sinipi';

  @override
  String get dahaFazlaGor => 'Tingnan ang Higit Pa';

  @override
  String get sihirbazlaBaslaGiris2 => 'Magsimula sa Wizard (Intro + 2 Endings)';

  @override
  String get str1Gun => '1 Araw';

  @override
  String get gorselGonder => 'Magpadala ng Larawan';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'WALANG NAKAKABINTANG MGA APLIKASYON SA PAGSUBSCRIPTION.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Mga Audio na Kwento at Salaysay';

  @override
  String get bolumSilindi => 'Tinanggal ang seksyon';

  @override
  String get ornHarikaHaber => 'Hal: Magandang Balita! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Idetalye ang iyong kwento at ibahagi ito sa mundo';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Tuklasin, isulat at ibahagi ang iyong mga kwento.';

  @override
  String get hikayeyiGoruntule => 'Tingnan ang Kwento';

  @override
  String get bildirimBasligi => 'Pamagat ng Abiso';

  @override
  String get ornYeniBolumYayinlandi =>
      'Hal: Ang bagong episode ay inilabas na, basahin ito ngayon! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Mga bagong kumikinang na manunulat ng komunidad';

  @override
  String get silinecek => 'Matatanggal';

  @override
  String get buPaneleErismekIcin =>
      'Dapat kang mag-log in upang ma-access ang panel na ito.';

  @override
  String get str2AlintiTeaserMetni => '2. Quote at Teaser Text';

  @override
  String get henuzAktifOkurVerisi => 'Wala pang aktibong data ng mambabasa.';

  @override
  String get tirnakIcineAl => '❝ Ilakip ito sa mga quote';

  @override
  String get ornBolum4 => 'Hal: Kabanata 4';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ Na-update ang anunsyo sa maraming wika!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ bilangin ang user na na-update, inayos ang nawawalang profile!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Mga nakatagong perlas na may matataas na marka na naghihintay na matuklasan';

  @override
  String get fiyat => 'PRICE (\\)';

  @override
  String get kirpBitisSil => 'Trim End (Tanggalin)';

  @override
  String get kapsamliSistemOnarimi => 'Comprehensive System Repair';

  @override
  String get romanVeyaOykuKurgusu => 'Gumawa ng nobela o maikling kwento';

  @override
  String get str4GorselDegradeTasarimi => '4. Visual at Gradient na Disenyo';

  @override
  String get henuzBolumEklenmemis => 'Wala pang naidagdag na mga kabanata.';

  @override
  String get lutfenBirAlintiVeya1 =>
      'Mangyaring sumulat ng isang quote o blurb.';

  @override
  String get teaserPaylas => 'Ibahagi ang Teaser';

  @override
  String get monetizationAndResponsibilities =>
      'Kumita ng pera, pagbili at mga responsibilidad';

  @override
  String get voiceMappingsSaved => 'Nai-record ang mga voice match!';

  @override
  String get storyLinkOptional => '1. Link ng Kwento (Opsyonal)';

  @override
  String get quoteTeaserTextTitle => '2. Quote at Teaser Text';

  @override
  String get writeCatchySentenceOrQuote =>
      'Sumulat ng isang sunud-sunod na pangungusap o quote na kukuha ng atensyon ng mga mambabasa.';

  @override
  String get authorNoteOptional =>
      '3. Tala / Paglalarawan ng May-akda (Opsyonal)';

  @override
  String get addShortNoteOrContext =>
      'Maaari kang magdagdag ng maikling footnote o konteksto.';

  @override
  String get imageAndGradientDesign => '4. Visual at Gradient na Disenyo';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Mag-upload ng custom na larawan sa background o i-customize ang mga gradient ng kulay.';

  @override
  String get copyrightBelongsToMe =>
      'Ang copyright ng kwentong ito ay sa akin.';

  @override
  String get matureContent18 => 'Pang-adultong Nilalaman (18+)';

  @override
  String get storyContainsMatureContent =>
      'Ang kwentong ito ay naglalaman ng nilalamang pang-adulto.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Eksklusibong serye na mababasa mo lang sa Codex';

  @override
  String get mostReadAndDiscussedStories =>
      'Ang mga kuwentong pinakanabasa at pinag-uusapan ng komunidad';

  @override
  String get top10ReadStories =>
      'Nangungunang 10 Pinakamaraming Nabasang Kwento';

  @override
  String get audioStoriesAndNarrations => '🎙️ Mga Audio na Kwento at Salaysay';

  @override
  String get episodesNarratedByMasters =>
      'Mga episode na maaari mong pakinggan mula sa mga master voice actor';

  @override
  String get magicAdventureSchoolUniverses =>
      'Magic, adventure, paaralan at immersive universe';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Mga bagong kumikinang na manunulat ng komunidad';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Mga nakatagong perlas na may matataas na marka na naghihintay na matuklasan';

  @override
  String get manageAccountSecurityPreferences =>
      'Pamahalaan ang seguridad ng iyong account at mga kagustuhan ng user.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Kumita ng pera mula sa iyong mga gawa, taasan ang katayuan ng iyong may-akda at lumahok sa mga kaganapan.';

  @override
  String get platformRulesTermsPrivacy =>
      'Mga panuntunan sa platform, tuntunin ng paggamit at mga patakaran sa privacy.';

  @override
  String get accessAdminToolsAndFinance =>
      'I-access ang system administration, moderation, finance at showcase na mga tool.';

  @override
  String get startNewStory => 'Magsimula ng Bagong Kwento';

  @override
  String get createNovelOrStoryPlot => 'Gumawa ng nobela o maikling kwento';

  @override
  String get shareQuoteInExploreFeed =>
      'Magbahagi ng mga quote sa discovery feed';

  @override
  String get supportReply => 'Tugon sa Suporta';

  @override
  String get invalidImageUrlWarning => '⚠️ Di-wastong URL ng Larawan';

  @override
  String get incomeHeader => 'KITA';

  @override
  String get expenseHeader => 'PUMUNTA';

  @override
  String get salesHeader => 'SALE';

  @override
  String get bulkSystemMessage => 'Bulk System Message';

  @override
  String get sendsNotificationToAllUsers =>
      'Nagpapadala ng notification sa lahat ng user.';

  @override
  String get languageSpecificBulkNotification =>
      'Bulk Notification na Partikular sa Wika';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Nagpapadala ito ng mga notification ng emoji flower ayon sa wika ng device ng mga user.';

  @override
  String get updateRankings => 'I-update ang Ranking';

  @override
  String get repairsRecordOrderData =>
      'Ang pag-aayos ay nagse-save ng data ng sequence.';

  @override
  String get comprehensiveSystemRepair => 'Comprehensive System Repair';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Tinatanggal ang lahat ng ghost data at sini-sync ang mga counter sa totoong data.';

  @override
  String get coverPhotoLabel => 'Larawan sa Pabalat';

  @override
  String get coverPhotoDesc =>
      'Malaking larawan na lalabas sa itaas ng iyong profile. Inirerekomenda: 1500x500px';

  @override
  String get profilePhotoLabel => 'Larawan sa Profile';

  @override
  String get profilePhotoDesc =>
      'Pabilog na avatar na lalabas sa iyong mga kwento at komento.';

  @override
  String get silverTier => 'pilak';

  @override
  String get goldTier => 'ginto';

  @override
  String get payAction => 'MAGBAYAD';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Ang pagkilos na ito ay hindi maaaring i-undo. Ang iyong kwento, ang mga kabanata at mga karakter nito ay ganap na tinanggal.';

  @override
  String get sendAction => 'IPADALA';

  @override
  String get quotedLabel => 'Sinipi';

  @override
  String get likesLabel => 'parang';

  @override
  String get commentLikesLabel => 'Comment Likes';

  @override
  String get newReplyLabel => 'Bagong Tugon';

  @override
  String get chaptersHeader => 'MGA SEKSYON';

  @override
  String get appearanceHeader => 'TINGNAN';

  @override
  String get libraryNav => 'aklatan';

  @override
  String get evetOkumaEkraninda => 'Oo! Sa screen ng pagbabasa';

  @override
  String get epikDunyalar => 'Mga Epikong Mundo';

  @override
  String get kaldiginYerdenDevamEt => 'Magpatuloy Kung Saan Ka Huminto';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Ang oras ay isang ilusyon; Dalawang kaluluwa kaming nawala sa ilusyon na iyon.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Upang i-edit ang mga setting ng pagpepresyo, dapat ay nai-publish mo muna ang isang bayad na orihinal na gawa mula sa portal ng may-akda.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Maaaring kailanganin mong kunin ito mula sa o simpleng MainScreen';

  @override
  String get sifremiUnuttum => 'Nakalimutan ang aking password?';

  @override
  String get kalbimeDanisirim => 'Kinunsulta ko ang aking puso';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Ang Story World ay isang espesyal na seksyon na nagbibigay-daan sa iyong i-detalye ang uniberso ng isang kuwento. Mayroon itong tatlong tab:\\n\\n• Mga Tauhan: Mga profile, katangian at relasyon ng mga tauhan sa kuwento.\\n• Mundo at Diksyunaryo: Mga tuntunin, lugar at konseptong partikular sa kuwento.\\n• Timeline: Kronolohikal na pagkakasunud-sunod ng mga pangyayari sa kuwento.\\n\\nSa pahina ng detalye ng kuwento.';

  @override
  String get tartismaCodex => 'Pagtalakay - Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Kabanata';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Error sa authorship badge: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'MGA SUKAT NG PAGGANAP';

  @override
  String get hikayeDiliniSecin => 'Pumili ng wika ng kuwento';

  @override
  String get maceraVeKesif => 'Pakikipagsapalaran at paggalugad';

  @override
  String get baglanmadi => 'Hindi konektado!';

  @override
  String get islemIptalEdildi => 'Kinansela ang transaksyon.';

  @override
  String get googlePlayStoreGuvenli =>
      'Secure na Pagbabayad sa Google Play Store';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Nakarehistrong User';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Ang oras ng pagtatapos ay dapat na mauna sa simula!';

  @override
  String get kuslar => 'mga ibon';

  @override
  String get ispanya => 'Espanya';

  @override
  String get ctrOrani => 'Rate ng CTR';

  @override
  String get premium => 'Premium\\';

  @override
  String get hizliGecildi => 'MABILIS ITO';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'I-unlock gamit ang $coinCost Coins';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Idinagdag: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Error sa tagapangasiwa ng mensahe sa background: $e';
  }

  @override
  String get topluAlimIndirimiTum =>
      'Maramihang Diskwento sa Pagbili (Buong Aklat)';

  @override
  String get aytugCan => 'Aytug Can';

  @override
  String get empatiVeSefkat => 'Empatiya at pakikiramay';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Hindi sapat ang pondo o may naganap na error.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Gawin ang seksyong ito para lamang sa iyong mga subscriber.';

  @override
  String get codexCoinPackage => 'Codex Coin Package';

  @override
  String get muzikZatenCaliyor => 'Tumutugtog na ang musika.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Mga Ulat sa Pagbebenta';

  @override
  String get subscriptionpricecoins => 'subscriptionPriceCoins';

  @override
  String get goToProfileSettings =>
      'Pumunta sa Profile > Mga Setting > Wika upang lumipat sa pagitan ng Turkish, English, at iba pang sinusuportahang wika.';

  @override
  String get hakkimizda => 'Tungkol sa amin';

  @override
  String get kategori => 'Kategorya';

  @override
  String get guvendigimInsanlaraSorarim =>
      'Tanong ko sa mga taong pinagkakatiwalaan ko';

  @override
  String get kalpCarpintisi => 'Mga Palpitations sa Puso';

  @override
  String get sistemTemaAyarlari => 'Mga Setting ng System at Tema';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Bilis';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Barya';
  }

  @override
  String get butonuylaErisebilirsiniz =>
      'Maa-access mo ito gamit ang pindutan.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Kung hindi mo makita ang email sa iyong inbox, pakitingnan ang iyong **Spam** na folder.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg ago';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Aling armas ang pipiliin mo sa labanan?';

  @override
  String get insanSesiniOnPlana => 'Dinadala ang boses ng tao sa unahan';

  @override
  String get ilkHikayeniziOlusturmakIcin =>
      'Upang lumikha ng iyong unang kuwento';

  @override
  String get aylikAbonelik => 'buwanang subscription';

  @override
  String get gonderiniYenidenPaylasti => 'Ibinahagi muli ni ] ang iyong post.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Popular Stream Error: $e';
  }

  @override
  String get istatistiklerPerformans => 'Mga Istatistika at Pagganap';

  @override
  String get butonunuKullanin => 'Gamitin ang pindutan.';

  @override
  String get morRuya => 'Purple Dream';

  @override
  String get ruyalarindaNeGorursun => 'Ano ang nakikita mo sa iyong panaginip?';

  @override
  String get liderBenYonetirim => 'Pinuno - pinamumunuan ko';

  @override
  String get studyoYankisi => 'Studio Echo';

  @override
  String get yazarinMelekYatirimcisiOl => 'Maging Angel Investor ng May-akda';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex Coins awtomatikong na-credit sa iyong account bawat buwan.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Maa-access mo ang iyong mga notification mula sa bell icon sa itaas na bar. Makakatanggap ka ng mga abiso ng mga kaganapan tulad ng mga bagong tagasubaybay, pag-like ng episode, komento at mga laban.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Simulan ang pagsulat ng iyong mga kabanata sa pamamagitan ng pagpili ng isa sa mga format. Maaari mong i-format ang iyong teksto gamit ang advanced na rich text editor.';

  @override
  String get baskalariniKorumayaCalisirim =>
      'Sinusubukan kong protektahan ang iba';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Hindi mo pa naisusulat ang bahaging ito ng kwento...';

  @override
  String get digerBelirtilmemis => 'Iba pa / Hindi natukoy';

  @override
  String get hikayeTamamlandiMi => 'Kumpleto na ba ang Kwento?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Error sa pagkuha ng profile: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Maaari mong permanenteng tanggalin ang iyong account mula sa Profile > Mga Setting > Pamamahala ng Account. Kinakailangan ang pag-verify ng password para sa pagtanggal. Hindi na mababawi ang pagkilos na ito at permanenteng ide-delete ang lahat ng iyong kwento, komento, at data.';

  @override
  String get abonelikBasarili => 'Matagumpay ang subscription!';

  @override
  String get esi => 'asawa';

  @override
  String get sirlar => 'mga sikreto';

  @override
  String get enKaliteliGorunumIcin =>
      'Para sa pinakamahusay na kalidad ng view, inirerekomenda namin ang pagpili ng larawang may 1:1 ratio (Kuwadrado) at hindi bababa sa 1080x1080px ang laki.';

  @override
  String get rusca => '🇷🇺 Russian (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb =>
      'Maikling Paglalarawan (Synopsis / Blurb)';

  @override
  String get kalkisaSonOnSaniye =>
      'Sampung segundo bago lumipad. Hindi ako lumingon hanggang sa ang mundo ay naging isang maliit na asul na tuldok sa ibaba. Kami ang huling taong nabuhay.';

  @override
  String get ogle => 'tanghali';

  @override
  String get eserUcretlendirmesi => 'Pagpepresyo sa Trabaho';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays araw';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'HINDI KONEKTADO SA KAHIT SAAN (I-tap para piliin)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Angel Investors of the Story (Boss Wall)';

  @override
  String get yonetimPaneli => 'Panel ng Administrasyon';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'Naipadala na muli ang email ng pagpapatunay. Mangyaring suriin ang iyong inbox.';

  @override
  String get yeniProfilCercevenAktif =>
      'Aktibo ang iyong bagong profile frame!';

  @override
  String get karanlikOrmanaDogruKossun =>
      'Hayaan siyang tumakbo patungo sa madilim na kagubatan';

  @override
  String get yasSiniri => 'Limitasyon ng Edad';

  @override
  String get kategori1 => 'CATEGORY *';

  @override
  String get seftali => '🍑 Peach';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'matagumpay';

  @override
  String get ispanyolcaEs => 'Espanyol (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Ang lahat ng mga ad ay inalis, walang patid na karanasan sa pagbabasa.';

  @override
  String get ortalamaOkunmaHikaye => 'AVERAGE NA PAGBASA / KWENTO';

  @override
  String get derinSulardaGecenBir =>
      'Isang pakikibaka para mabuhay sa malalim na tubig.';

  @override
  String get cevrimici => ') • Online';

  @override
  String get gecmistenSil => 'Tanggalin sa History';

  @override
  String get sosyalMedyaBaglantilar => 'Social Media at Mga Link';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return 'Live si $chapterTitle! Simulan ang pagbabasa ngayon.';
  }

  @override
  String get userProfileSynced => '👤 Naka-sync ang profile ng user';

  @override
  String get kapakResmi => 'LARAWAN NG PANTAkip';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Profile - Codex';
  }

  @override
  String get yazili => 'nakasulat';

  @override
  String get tartismaKonusu => 'Paksa ng Talakayan';

  @override
  String get googlePlayUzerinden => 'sa pamamagitan ng Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Makinig mula sa $widget.storyTitle - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Maramihang Diskwento';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'mga talata.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Pamagat ng Kwento';

  @override
  String get hizSpeed => 'Bilis';

  @override
  String get yeniMesajYaz => 'Sumulat ng Bagong Mensahe';

  @override
  String get yildizTozuGunlukleri => 'Stardust Chronicles';

  @override
  String get affederimHerkesHataYapar => 'Paumanhin, lahat ay nagkakamali';

  @override
  String get topluBildirimGonder => 'MAGPADALA NG MASS NOTIFICATION';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Mahiwagang Isla: Unang Hakbang';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Ipinagkaloob ang pahintulot sa pag-abiso!';

  @override
  String get magarayaSaklan => 'magtago sa kweba';

  @override
  String get arabic1 => 'Arabic';

  @override
  String get kitapOkurArastirmaYaparim =>
      'Nagbabasa ako ng mga libro at nagsasaliksik.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Barya / Kabanata';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(views) Views';
  }

  @override
  String get earnedcoins => 'mga nakuhang barya';

  @override
  String get birHikayeninDetaySayfasinda =>
      'Sa pahina ng detalye ng isang kuwento';

  @override
  String get arkadaslarimlaVakitGeciririm =>
      'Gumugugol ako ng oras sa aking mga kaibigan';

  @override
  String get geriBildirimlerIletisim => 'Feedback at Contact';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Buwanang Bayarin sa Subscription (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Error sa pagtanggal ng maramihang notification (maaaring natanggal na ang ilan): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Maaari kang lumikha ng isang bagong kuwento sa pamamagitan ng pag-click sa pindutan. Magdagdag ng pamagat, larawan ng pabalat, kategorya, mga tag at impormasyon ng karakter sa iyong kuwento. Pagkatapos';

  @override
  String get satinAlmalarGeriYukleniyor => 'Nire-restore ang mga binili...';

  @override
  String get bolumlerHalinde => 'sa mga seksyon';

  @override
  String get okumaEkranininAltKismindaki =>
      'Maaari kang magkomento sa episode sa pamamagitan ng pag-click sa icon ng komento sa ibaba ng screen ng pagbabasa. Maaari ka ring pumili ng isang talata sa teksto at mag-iwan ng inline na komento nang direkta sa seksyong iyon.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Error sa pag-sync ng profile ng user: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Error sa silent sync stats: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Lingguhang Leaderboard';

  @override
  String get toplamBegeni => 'Kabuuang Likes';

  @override
  String get okuyucuSeviyeGruplariRpg => 'READER LEVEL GROUPS (RPG)';

  @override
  String get ingilizceEn => 'English (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'Sa isang imbensyon na nagpabago sa mundo';

  @override
  String get mutluDonus => 'Maligayang Pagbabalik';

  @override
  String get terkSayisi => 'Bilang ng mga Dropout';

  @override
  String get karanlikSular => 'Madilim na Tubig';

  @override
  String get studyoMikseri => 'Studio Mixer';

  @override
  String get golgeSehir => 'Shadow City';

  @override
  String get hikayeBasariylaYayinlandi =>
      'Matagumpay na nai-publish ang kwento!';

  @override
  String get zirveOdakClimax => 'SUMMIT FOCUS (CLIMAX)';

  @override
  String get okumayaHazirMisin => 'Handa Ka Na Bang Magbasa?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Magdagdag ng mga kasamang may-akda kung kanino mo maaaring magsulat o mag-edit ng iyong kuwento.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Pinaghihigpitan ang mga pagbabago sa username. Pagkatapos ng $days maaari kang pumili ng bagong pangalan.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'naging ] ako! Aling karakter ka? #Codex';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Nang tumayo ako sa huling gilid ng uniberso, wala nang natitira pang lingunin.';

  @override
  String get kitaplar => 'MGA LIBRO';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Naka-cache ang profile ng user: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Ang Codex Coin ay isang in-app na virtual na pera. Maaari kang kumita sa mga sumusunod na paraan:\\n\\n• Pang-araw-araw na pag-log in\\n• Pagbabasa ng mga kwento\\n• Pagkokomento\\n• Mga badge ng pagkamit ng tagumpay\\n• Mataas na ranggo sa leaderboard\\n\\nGayundin sa Coin Store\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Maaari kang magpadala ng coin tip sa may-akda sa pamamagitan ng pag-click sa icon. Ito ay isang mahusay na paraan upang suportahan ang may-akda.';

  @override
  String get tumVerileriToplarim => 'Kinokolekta ko ang lahat ng data';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Ang tugma ay isang social feature na nagbibigay-daan sa iyong tumugma sa iba pang mga mambabasa na may katulad na panlasa sa pagbabasa. Maaari mong i-like o ipasa ang iba pang mga user gamit ang Tinder-like swipe interface. Kung may mutual like, ikaw ay mapapantayan at maaari kang magsimula ng chat nang direkta. Maaari mong tukuyin ang iyong gustong genre at pamantayan ng wika gamit ang mga setting ng filter.';

  @override
  String get populer => 'SIKAT';

  @override
  String get dunya => 'mundo';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Hindi ka pa nagdaragdag ng desisyon ng mambabasa.\\nMaaari kang magdagdag ng maximum na 2 magkaibang paraan.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Hindi makagawa ng AudioPlayer: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Ang subscription ay pinamamahalaan sa pamamagitan ng Google Play. Awtomatiko itong magre-renew maliban kung kinansela nang hindi bababa sa 24 na oras bago ang petsa ng pag-expire.';

  @override
  String get buyu => 'mahika';

  @override
  String get yuksekOnemliBildirimler => 'Mataas na Mahalagang Notification';

  @override
  String get isimsiz => 'Walang pamagat';

  @override
  String get belcika => 'Belgium';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Matagumpay na na-update ang pagpepresyo! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink ng isang email na ipinadala. Bitte überprüfen Sie Ihren Posteingang (and Spam-Ordner) at i-click ang Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Pumili ng Gradient Color';

  @override
  String get yazardanOzel => '📖 Espesyal mula sa may-akda';

  @override
  String get ozelLinkUrlHttps => 'Custom na Link URL (https://...)';

  @override
  String get etiketler => 'MGA TAGS';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Inayos ang System: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Aaksyunan ko agad';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Error sa Paghahanap ng Kwento: $e';
  }

  @override
  String get bildirim => 'abiso';

  @override
  String get hayattaEnOnemliDegerin =>
      'Ano ang iyong pinakamahalagang halaga sa buhay?';

  @override
  String get buBolumSadeceYazarin =>
      'Ang seksyong ito ay eksklusibo sa mga subscriber ng may-akda lamang. Dapat kang mag-subscribe sa may-akda upang mabasa ito.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] sumagot sa komento: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'icon sa screen ng pagbabasa upang magpadala ng tip sa barya sa may-akda. ito\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'Hindi pa nabe-verify ang email. Paki-click ang link sa iyong inbox.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Ilista at pamahalaan ang mga user na iyong na-block.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Hindi ko maalis ang tingin ko sa kanya. Kaming dalawa lang ang nasa ulanan at parang huminto ang oras.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Ang Podcast Studio ay isang propesyonal na tool na nagbibigay-daan sa iyong i-record ang iyong kuwento gamit ang audio. Maaari kang mag-record ng audio, i-pause ito, magdagdag ng mga marker, ayusin ang bilis at i-edit ang iyong pag-record. Maaaring idagdag ang mga na-record na tunog sa mga bahagi ng iyong kuwento bilang pagsasalaysay ng boses.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Nabigong magpadala ng reset email:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Error: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'Tapos na!';

  @override
  String get instagramKullaniciAdi => 'Instagram Username';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar e-mail din verificação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Natanggap ang mensahe sa background: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Error sa paggawa ng chat: Walang nakitang data ng user';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- birthDate=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Hindi nahanap ang Audio plugin lang: $e';
  }

  @override
  String get profildekiKanalAdi => 'Pangalan ng Channel sa Profile';

  @override
  String get yonet => 'Pamahalaan';

  @override
  String get yazarAdiVeyaKullanici =>
      'Ilagay ang pangalan ng may-akda o username';

  @override
  String get hikayeAyarlariMetaVerileri => 'Mga Setting ng Kwento at Metadata';

  @override
  String get toplulukGundemi => 'Agenda ng Komunidad';

  @override
  String get userProfileSynced1 => '✅ Naka-sync ang profile ng user';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Error sa Paghahanap ng Argumento: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Kung kumpleto na ang iyong kwento, i-on ang opsyong ito.';

  @override
  String countKullanici(int count, String pct) {
    return '$count user (%$count)';
  }

  @override
  String get caylak => 'baguhan';

  @override
  String get baslangicSecildiIlerletip => 'Simulan ang napili. advance';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Kapag nakumpirma mo, ang tinukoy na halaga ay ibabawas sa iyong wallet. Direktang nakarating sa may-akda ang iyong suporta!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Hindi available ang serbisyo ng musika - nilaktawan.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Hindi nahanap ang input file: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'May channel ka na. Maaari ka lang gumawa ng isang channel.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ PINAKA AKTIBONG USER at ORAS NG PAGBASA';

  @override
  String get toplamBolum => 'KABUUANG SEKSYON';

  @override
  String get emailAdresineBirDogrulama =>
      'Nagpadala kami ng link ng pagpapatunay sa email. Pakisuri ang iyong inbox (at spam) at mag-click sa link.';

  @override
  String get isiHaritasi => 'Heatmap';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'Sa mga interactive na kwento, tinutukoy ng mga mambabasa ang takbo ng kuwento sa mga pagpipiliang kanilang gagawin.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Maaaring i-convert ng mga may-akda ang ilan sa kita ng barya mula sa kanilang mga naka-lock na seksyon sa totoong pera. Makikita mo ang iyong mga kabuuang kita, bawas sa buwis, at netong kita sa screen ng iyong wallet. Maaari kang lumikha ng kahilingan sa pag-withdraw kapag naabot mo ang pinakamababang halaga.';

  @override
  String get favoriRepligimOldu => 'Naging paborito kong linya';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Text ng Anunsyo ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Barya';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Magbasa ng libu-libong orihinal na kuwento, magsulat ng sarili mong mundo, at makipag-ugnayan sa isang malaking komunidad ng mga mambabasa.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutesmin ago';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Error sa profile ng user: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Ano ang iyong unang reaksyon kapag nakatagpo ka ng isang panganib?';

  @override
  String get maincharacters => 'pangunahing mga Character';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ PAMAMAGITAN NG LUNGSOD AT BANSA';

  @override
  String get deniseFrancais => 'Denise (Français)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'I-access ang lahat ng mga tool na pang-administratibo kabilang ang mga istatistika, mga benta, mga kahilingan sa pag-withdraw, mga pagkumpirma ng may-akda, storefront at mga setting ng system.';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'Mga salita — ang diplomasya ang pinakamahusay na sandata';

  @override
  String get barisGetirenBirLider =>
      'Bilang isang pinunong nagdudulot ng kapayapaan';

  @override
  String get abonelikBasvurulari => 'Mga Application sa Subscription';

  @override
  String get icerikBos => 'Walang laman ang nilalaman...';

  @override
  String get silver => 'PILAK';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'user_profile_$userId';
  }

  @override
  String get finansalGelirPipeline => 'PINANCIAL INCOME PIPELINE';

  @override
  String get emojiEkleHizliDokun => 'Magdagdag ng Emoji (Quick Tap):';

  @override
  String get ortalamaBegeniHikaye => 'AVERAGE NA LIKE / STORIES';

  @override
  String get murdum => '🌙 Plum';

  @override
  String get epostamiDogruladim => 'Na-verify Ko ang Aking Email';

  @override
  String get buEserUcretsizdirGelir =>
      'Ang gawaing ito ay libre. Upang makita ang mga istatistika ng kita, dapat mong gawing premium / binayaran ang produkto mula sa panel ng mga setting.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'I-unlock ang lahat ng kabanata para sa $price na mga barya? (20% na diskwento!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Nabigong kunin ang counter ng user sa CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'SINASABI';

  @override
  String get premiumUyeliginizAktif => 'Aktibo ang iyong premium membership!';

  @override
  String get enPopuler => 'Pinakasikat';

  @override
  String get ispremium => 'ayPremium';

  @override
  String get bizeUlasin => 'Makipag-ugnayan sa Amin';

  @override
  String get sesiTakipEt => 'sundin ang boses';

  @override
  String get startingCharacterSession =>
      '🤖 Sinisimulan ang Character Session...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Error sa paglo-load ng profile: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Maaari kang makipag-chat nang one-on-one sa iba pang mga user sa pamamagitan ng in-app na pagmemensahe. Maaari ka ring lumahok sa mga panggrupong chat sa pamamagitan ng pagsali sa mga channel ng komunidad. Ang mga channel ay nakaayos ayon sa mga partikular na paksa.';

  @override
  String get yeniKesifler => '✨ Mga Bagong Tuklas';

  @override
  String get okumaAlaniGenisligi => 'Lapad ng Lugar ng Pagbasa';

  @override
  String kesfetHatasiE(Object e) {
    return 'Error sa Discover: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Niraranggo ng Leaderboard ang mga may-akda ayon sa iba\'t ibang sukatan:\\n\\n• Bilang ng mga salita\\n• Bilang ng mga gawa\\n• Bilang ng mga nabasa\\n• Bilang ng mga kabanata\\n• Marka ng pagsusuri\\n• Bilang ng mga komento\\n• Bilang ng mga tagasubaybay\\n\\nMaaari kang mag-filter sa pamamagitan ng pagpili ng iba\'t ibang sukatan. Ang nangungunang 3 user ay espesyal na itinampok sa podium.';

  @override
  String get bolumBasinaUcret => 'Presyo bawat Episode';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays days ago';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Maging Supporter gamit ang Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Mga Komento sa Estilo ng Codex';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Babala: Ang pagsusulat ng mga sumasanga na kwento ay nangangailangan ng seryosong pagtuon at pagpaplano. Ito ay isang napakahirap na species. Inirerekomenda lamang para sa mga may karanasang manunulat.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Maaari mong i-on ang Reading Aloud mode sa pamamagitan ng pag-click sa icon ng speaker sa toolbar sa screen ng pagbabasa. Binabasa ng app ang seksyon nang malakas sa iyo. Maaari mong ayusin ang bilis at volume ng pagbabasa. Awtomatikong nase-save ang iyong pag-unlad.';

  @override
  String get kategoriOlustur => 'Lumikha ng Kategorya';

  @override
  String get premiumexpirydate => 'premiumExpiryDate';

  @override
  String get premiumSubscriptionProductNot =>
      'Hindi nakita ang produktong premium na subscription';

  @override
  String get buOzellikSuAn =>
      'Ang tampok na ito ay kasalukuyang hindi pinagana ng administrator.';

  @override
  String get premiumBenefits => 'Mga Premium na Benepisyo';

  @override
  String get katiliSimdiAnladim => 'Naiintindihan ko na ngayon ang pumatay';

  @override
  String get gemiSeniFarkEtti =>
      'Napansin ka ng barko! Nakasama mong muli ang iyong pamilya at tahanan nang ligtas.';

  @override
  String get onceki => 'Nakaraang';

  @override
  String get satirAraligi => 'Line Spacing';

  @override
  String get str0Bolum => '] ?? 0 Seksyon';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Maaari mong i-update ang iyong username, talambuhay, profile at larawan sa cover sa pamamagitan ng pag-click sa button.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Error sa pagsisimula: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Hindi maibalik ang mga binili: $e';
  }

  @override
  String get guncellendi => 'Na-update';

  @override
  String get ozetBlurb => 'BUOD / BLURB';

  @override
  String get henuzAktifVeyaKayitli =>
      'Wala pang aktibo o nakarehistrong anunsyo';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Binibigyang-daan ka ng Codex AI na magkaroon ng AI-powered na chat sa mga character ng kuwento. Direktang gumagana ang modelo ng AI sa iyong device (Codex AI 2B), hindi nangangailangan ng internet at hindi umaalis ang iyong data sa iyong device. Maa-access mo ang chat ng character mula sa pahina ng detalye ng kuwento.';

  @override
  String get gencKizEdebiyati => 'Panitikan ng Young Girls';

  @override
  String get coinbalance => 'coinBalanse';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Seksyon ng Audio: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'Tingnan Lahat >';

  @override
  String get bilgiler => 'IMPORMASYON';

  @override
  String get aksam => 'gabi';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Ilagay ang iyong email address upang makatanggap ng link sa pag-reset ng password.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Mga Kabanata ($count.haba)';
  }

  @override
  String get bilinmiyor => 'HINDI ALAM';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Suriin ang iyong pagiging mambabasa, mga pakikipag-ugnayan, at ang tsart ng paglago ng iyong kuwento.';

  @override
  String get kaydirarakHikayeKesfet =>
      'Tuklasin ang Mga Kuwento sa pamamagitan ng Pag-swipe';

  @override
  String get dil => 'WIKA *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Error sa pag-setup ng audio: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Mga Tema ng Aesthetic na Pagbasa';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] nagkomento sa kanyang post: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'Ang Digital na Daigdig ng Literatura at Imahinasyon';

  @override
  String get vitrinIcerik => 'SHOWCASE at NILALAMAN';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Episode ng Audio: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'MANAGEMENT MENU';

  @override
  String get ozelKoleksiyonlar => 'Mga Espesyal na Koleksyon';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Mag-type ng tag at Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Error sa pag-reset ng badge: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Bagong Kabanata!';
  }

  @override
  String get characterThoughts => 'CHARACTER THOUGHS';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. KABANATA';
  }

  @override
  String hataOlustu(String error) {
    return 'Nagkaroon ng error: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Talakayan - Codex';
  }

  @override
  String get fiyatUsd => 'Presyo (\$ USD)';

  @override
  String get gunBatimi => 'paglubog ng araw';

  @override
  String get netKazanc => 'Mga Net na Kita';

  @override
  String get onceAnalizEderim => 'Analyze ko muna';

  @override
  String get kapiCalma => 'Kumakatok ng Pinto';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Nang maisara ang lahat ng pinto, nagsimulang sumilaw ang mga bituin sa mga bintana.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Edad 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Subaybayan ang iyong balanse at pamahalaan ang iyong mga kahilingan sa pagbabayad.';

  @override
  String get kapagiDegistir => 'Palitan ang Cover';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Error sa Pag-login sa Apple: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Error sa pag-save ng kumpletong profile: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Bumabalik na AuthScreen';

  @override
  String get abonelereOzelAvantajlar =>
      'Mga Espesyal na Bentahe para sa Mga Subscriber:';

  @override
  String get cinsiyetDagilimi => 'DISTRIBUTION NG KASARIAN';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Espesyal na Boss Badge na kumikinang sa mga komento at profile';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Error sa pagtatapon ng manlalaro: $e';
  }

  @override
  String get youCanCreateReading =>
      'Maaari kang lumikha ng mga listahan ng pagbabasa mula sa iyong profile o sa seksyong Mag-explore. Bumuo ng mga koleksyon na may temang ibabahagi sa ibang mga user (hal.,';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Error sa paglo-load ng editor: $e';
  }

  @override
  String get yazarStudyosu => 'Studio ng Manunulat';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Matuto tungkol sa kung paano pinoproseso ang iyong data.';

  @override
  String get yoneticiPaneliCodex => 'Admin Panel - Codex';

  @override
  String get aliciBulunamadi => 'Hindi nahanap ang mamimili';

  @override
  String get buHikayeyiVeDiger =>
      'Upang basahin ang kuwentong ito at iba pang mga kabanata, mangyaring mag-log in sa iyong Codex account.';

  @override
  String get hikayeSayfasindaki => '👑 Sa pahina ng kwento';

  @override
  String get epostaniziDogrulayin => 'I-verify ang Iyong Email';

  @override
  String get yanitAlinamadi => 'Walang natanggap na tugon.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Error sa pagbabahagi: $e';
  }

  @override
  String get abonelikAyarlariniYonet =>
      'Pamahalaan ang Mga Setting ng Subscription';

  @override
  String bolumI1(Object i) {
    return 'Seksyon $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Nabigong magsimula ang chat engine. Pakisubukang muli sa pamamagitan ng pagsasara at pagbubukas ng application.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Nagbibigay ang Codex Premium ng mga sumusunod na benepisyo sa buwanang subscription:\\n\\n• Karanasan na walang ad\\n• 45 Codex Coins bawat buwan\\n• Espesyal na premium na badge sa iyong profile at mga komento\\n\\nPinamamahalaan ang subscription sa pamamagitan ng Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'Pagpapatunay muli ng e-mail. Verifique sua caixa de entrada.';

  @override
  String get francais => 'frençais';

  @override
  String get yetersizCodexCoinBakiyesi =>
      'Hindi sapat na balanse ng Codex Coin.';

  @override
  String get bolumdekiDigerOkurlar => 'Iba pang mga Mambabasa sa Seksyon';

  @override
  String get kategorisiz => 'Uncategorized';

  @override
  String get yasGruplari => 'MGA GRUPO NG EDAD';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Buwanang Bayarin sa Subscription (Codex Coin):';

  @override
  String get isaret => 'tanda';

  @override
  String get parazitFiltresi => 'Filter ng Ingay';

  @override
  String paragrafIndex1(int index) {
    return 'Talata #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 Balanseng Daloy';

  @override
  String get okumaEkranindaBirMetin =>
      'Sa screen ng pagbabasa, pumili ng isang piraso ng text sa pamamagitan ng pagpindot dito nang matagal, pagkatapos';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Maaari mong i-save ang kuwento sa iyong device sa pamamagitan ng pag-click sa button ng pag-download sa page ng detalye ng kuwento. Mababasa ang mga nai-download na kwento nang walang koneksyon sa internet. Maa-access mo ang lahat ng kwentong na-download mo mula sa tab na Library > Mga Download.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Follow Stream Error: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Sinusuri ko ang sitwasyon at sinisikap kong unawain kung bakit';

  @override
  String get ilkYorumuSenYaz => 'Maunang magkomento! ✨';

  @override
  String get erisimi => 'access';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Error sa pagsusuri sa status ng auth: $e';
  }

  @override
  String get eBasin => 'Pindutin ang .';

  @override
  String get kaydetVeUygula => 'MAG-IPON AT MAG-APPLY';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Puna';
  }

  @override
  String get biyografiHakkimda => 'Talambuhay / Tungkol sa Akin';

  @override
  String get kararlilikVeGuc => 'Pagpapasiya at lakas';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Suportahan ang kuwento sa isang maagang yugto at makakuha ng mga espesyal na pribilehiyo!';

  @override
  String get characteranalysis => 'Pagsusuri ng karakter';

  @override
  String get edebiEstetikYaziTipleri => 'Literary at Aesthetic Font';

  @override
  String paragraphsidxviews(Object idx) {
    return 'mga talata.$idx.mga view';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) Minuto / User';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 Espanyol (Español)';

  @override
  String get pasif => 'BALINTIYAK';

  @override
  String get studyodanCik => 'Umalis sa Studio?';

  @override
  String get hedefKitleyiSecin => 'Pumili ng target na madla';

  @override
  String get yuzlesirimDogrudanKonusurum =>
      'Pagharap ko, diretso akong nagsasalita';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.haba ng Resulta)';
  }

  @override
  String get takipEdiliyor => 'SUMUSUNOD';

  @override
  String get premiumAvantajlari => 'Mga Premium na Benepisyo';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Maaari kang magsimulang magsulat kaagad sa pamamagitan ng pagpindot sa mga lugar na minarkahan namin!';

  @override
  String get isminiSuAnGeri => 'Maaari mong ibalik ang iyong pangalan ngayon.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(gusto) Gusto';
  }

  @override
  String get henuzYeniBirAktivite => 'Wala pang bagong aktibidad.';

  @override
  String get str3544Yas => '35 - 44 Taon';

  @override
  String get francais1 => '🇫🇷Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Ang regular na pag-publish ng iyong mga kabanata at pagtugon sa mga komento ng iyong mga mambabasa ay nagpapataas ng rate ng pagtuklas ng iyong kuwento ng 60%.';

  @override
  String get gecersizDugum => 'Di-wastong Node!';

  @override
  String get okuyucuSayfasi => 'Pahina ng Mambabasa';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ I-clear ang cacheLahat ng error: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Palitan ang Pangalan ng Kategorya';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'Muling Ipadala ang Verification Email';

  @override
  String get authorispremium => 'may-akdaIsPremium';

  @override
  String get llBeDirectedTo => 'Ididirekta sa Coin Store.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Ang admin panel ay magagamit lamang sa mga administrator ng system. Wala kang pahintulot na i-access ang pahinang ito.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Error sa Pagkuha ng Mga Post ng User: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 taon na ang nakalipas';
  }

  @override
  String get paragraphindex => 'talataIndex';

  @override
  String get yeniPaketEkle => 'Magdagdag ng Bagong Package';

  @override
  String get coin => 'barya';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Panoorin at pakinggan ang pinakakapansin-pansing mga quote at audio trailer ng mga kuwento sa format na reels.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return 'Nag-publish si $authorName ng bagong kuwento: $authorName';
  }

  @override
  String get buycoins => 'bumili ng mga barya';

  @override
  String get henriFrancais => 'Henri (Français)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'System Management at Control Station';

  @override
  String get hikayeBulunamadi => 'Walang nakitang kwento.';

  @override
  String get italyancaIt => 'Italyano (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Tip sa Kita: Ang iyong rate ng conversion ay $conversionRate.toStringAsFixed(1)%! Pag-isipang ayusin ang pagpepresyo ng kabanata mula 5 hanggang 8 Coins para mapalaki ang netong kita ng halos 60%.';
  }

  @override
  String get karakterAdiYazipEnter =>
      'I-type ang pangalan ng character at Enter';

  @override
  String get arapca => '🇸🇦 Arabic (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Gusto mo bang i-unlock ang lahat ng kabanata gamit ang $price na mga barya? (20% diskwento!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Writing Studio - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Hindi makalikha ng password: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Coin / Kabanata';
  }

  @override
  String get bildirimlerCodex => 'Mga Abiso - Codex';

  @override
  String get okumaModuTercihi => 'READING MODE PREFERENCE';

  @override
  String get ilkBolumeTiklaVe =>
      'Mag-click sa unang kabanata at simulan ang pagsasabi ng iyong kuwento.';

  @override
  String get istatistik => 'STATISTICS';

  @override
  String get suresiDoldu => 'EXPIRED';

  @override
  String get epostaGonder => 'Magpadala ng Email';

  @override
  String get newProfileFrameUnlocked =>
      'Na-unlock ang bagong frame ng profile!';

  @override
  String get coinMagazasiCodex => 'Tindahan ng Barya - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.haba ang idinagdag sa koleksyon';
  }

  @override
  String get sistemDuyurusu => 'System Announcement';

  @override
  String get hikayeOzeti => 'BUOD NG KWENTO';

  @override
  String get spirituel => 'espirituwal';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Codex Coins ay awtomatikong idinaragdag sa iyong account bawat buwan.';

  @override
  String get henuzCody => 'Cody pa';

  @override
  String get sagUstMenudekiCekmece =>
      'Mula sa menu ng drawer sa kanang tuktok na menu';

  @override
  String get oGeceSokakLambalari =>
      'Hindi namamatay ang mga ilaw sa kalye noong gabing iyon. Ngunit ang kadiliman ay mas matalas kaysa dati. Hindi ko alam kung ano ang naghihintay sa akin...';

  @override
  String get ingilizceEnglish => '🇬🇧 Ingles';

  @override
  String get goToProfileSettings1 =>
      'Pumunta sa Profile > Settings > Account Management para permanenteng tanggalin ang iyong account. Kinakailangan ang pag-verify ng password. Hindi na mababawi ang pagkilos na ito at permanenteng aalisin ang lahat ng iyong kwento, komento, at data.';

  @override
  String get birDildeYazinTek =>
      'Sumulat sa isang wika at awtomatiko itong isasalin sa lahat ng mga wika sa isang pag-click.';

  @override
  String get yourPremiumMembershipIs => 'Aktibo ang iyong premium membership!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIC] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Error sa pagpili ng larawan sa profile: $e';
  }

  @override
  String get editorunSeckileri => 'Mga Pinili ng Editor';

  @override
  String get begeniOrani => 'Tulad ng Rate';

  @override
  String get someChaptersInOriginal =>
      'Maaaring naka-lock ang ilang kabanata sa Orihinal na mga kwento ng serye. Maaari mong i-unlock ang mga ito sa pamamagitan ng paggastos ng mga barya. Kapag nag-tap ka ng naka-lock na kabanata, ipapakita ang kinakailangang halaga ng barya. Kung hindi mo';

  @override
  String get kaderiniSec => 'PILIIN MO ANG IYONG DESTINY';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Error sa pag-save ng notification: $e';
  }

  @override
  String get yazarBulunamadi => 'Hindi nahanap ang may-akda.';

  @override
  String get diplomatikBirSekildeCozum =>
      'Hahanap ako ng solusyon sa diplomatikong paraan';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Error sa pag-sync ng profile ng user: $e';
  }

  @override
  String get hizliEmojiEkle => 'Magdagdag ng Mabilis na Emoji:';

  @override
  String get latestversion => 'pinakabagongBersyon';

  @override
  String get buKanalUygulamaIci =>
      'Ang channel na ito ay para sa mga in-app na alerto.';

  @override
  String get kilicDogrudanVeGuclu => 'Espada — direkta at makapangyarihan';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Error sa paglo-load ng profile ng user: $e';
  }

  @override
  String get suresiz => 'Walang katiyakan';

  @override
  String get duyurular => 'MGA ANUNSYO';

  @override
  String get bilinmeyenYazar => 'Hindi Kilalang May-akda';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Maaari kang lumikha ng mga listahan ng pagbabasa mula sa iyong pahina ng profile o sa seksyong Mag-explore. Maaari kang maghanda ng mga pampakay na listahan at ibahagi ang mga ito sa ibang mga user (hal.';

  @override
  String get gizliSehir => 'Lihim na Lungsod';

  @override
  String get toUpdateYourUsername =>
      'upang i-update ang iyong username, bio, larawan sa profile, at larawan sa pabalat.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Coin';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Nakakatakot sa iyo ang mga kakaibang tunog na nagmumula sa mga puno. ano gagawin mo';

  @override
  String get kesfetCodex => 'Tuklasin - Codex';

  @override
  String get cevriliyor => 'Nagsasalin...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Barya';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Presyo ($currencySym)';
  }

  @override
  String get grossCoins => 'gross na barya';

  @override
  String get linkDeRedefinicoEnviado =>
      'Link de redefinição enviado para sa email. I-verify o spam.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'Isang mapayapang buhay kasama ang mga mahal sa buhay';

  @override
  String get immersifKaydirma => 'Immersive Shift';

  @override
  String get platformPayi30 => 'Bahagi ng Platform (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.unang Hitsura: $l10n';
  }

  @override
  String get issizSahil => 'Deserted Shore';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Papel';

  @override
  String get ozetHizliAksiyon => 'Buod at Mabilis na Aksyon';

  @override
  String get profilEkraninizda => 'Sa screen ng iyong profile';

  @override
  String get enCokBegeniAlan => 'PINAKA GUSTO NG MGA AUTHOR';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Maramihang Mensahe';

  @override
  String get ask => '#pagmamahal';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Pamahalaan - Codex';
  }

  @override
  String get silindi => ']!) (Tinanggal)';

  @override
  String get etkilesim => 'INTERAKSIYON';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Discover - Codex';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Wala kang nai-publish na kuwento. Nagsasarili rin si Cody';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Maaari kang mag-imbita ng sinumang may-akda na gusto mo sa pamamagitan ng paggamit ng button.';

  @override
  String get platformOzeti => 'BUOD NG PLATFORM';

  @override
  String get sessizOkumaOdasiSilent => 'Silent Reading Room (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Hello, ako si $characterName. Ito ang boses ko.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Maaari mong baguhin ang wika ng application sa pagitan ng Turkish, English o iba pang sinusuportahang wika sa seksyong Profile > Mga Setting > Wika.';

  @override
  String get kesifAkisi => 'Discovery Stream';

  @override
  String get str14GunlukOkumaGrafigi => '14 na Araw na Tsart ng Pagbasa';

  @override
  String get marsGunlukleri => 'Mars Chronicles';

  @override
  String get ruscaRu => 'Russian (RU)';

  @override
  String get str2534Yas => '25 - 34 Taon';

  @override
  String get sikSorulanSorular => 'Mga Madalas Itanong';

  @override
  String get sicakKumlarVeUcsuz =>
      'Mainit na buhangin at walang katapusang dagat... May silhouette sa abot-tanaw.';

  @override
  String get toplamOkunma => 'Kabuuang nabasa';

  @override
  String genderprofiledata(Object profileData) {
    return '- kasarian=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Upang mag-subscribe sa may-akda, mangyaring mag-subscribe sa pamamagitan ng Codex mobile application.';

  @override
  String get tiktokKullaniciAdi => 'Username ng TikTok';

  @override
  String get kapali => 'sarado';

  @override
  String get kapakResmiIcin169 =>
      'Para sa larawan sa pabalat, inirerekomenda na pumili ka ng isang larawang may mataas na resolution na may ratio na 16:9 (Widescreen) (Hal: 1920x1080px).';

  @override
  String get emelKadin => 'Emel (Babae)';

  @override
  String get esyazar => 'Kasamang May-akda';

  @override
  String get profilepic => 'profilePic';

  @override
  String failedToUpdateUser(Object e) {
    return 'Nabigong i-update ang counter ng user sa CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'Sa screen ng iyong profile, i-tap';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Rekomendasyon sa Pag-stream: %$completionRate ng mga mambabasa ang nagbasa ng aklat hanggang sa huli. Maaari mong palakasin ang cliffhanger (curiosity element) na mga rate sa mga unang kabanata.';
  }

  @override
  String get yeniEklenenler => 'Bagong Idinagdag';

  @override
  String get insiraSeuEmailPara =>
      'Ipasok ang e-mail para matanggap ang link ng muling pagtukoy.';

  @override
  String get authorsCanConvertA =>
      'Maaaring i-convert ng mga may-akda ang isang bahagi ng kita ng barya mula sa kanilang mga naka-lock na kabanata sa totoong pera. Sa screen ng iyong Wallet, makikita mo ang iyong mga kabuuang kita, bawas sa buwis, at netong kita. Kapag naabot mo na ang minimum na threshold, maaari kang magsumite ng kahilingan sa pag-withdraw.';

  @override
  String get enCokYorumAlan => 'MGA MAY-AKDA NA MAY PINAKARAMING COMMENTS';

  @override
  String get abonelik => 'SUBSCRIPTION';

  @override
  String get tekrarGonderSecondss => 'Muling ipadala (segundo)';

  @override
  String get appleAppStoreGuvenli =>
      'Apple App Store Secure Payment (StoreKit)';

  @override
  String get cince => '🇨🇳 Chinese (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Binabati kita! Ikaw ay naging opisyal na Angel Investor ng $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'Mag-login para Magbasa';

  @override
  String get yayindanAl => 'Kunin';

  @override
  String get oglu => 'anak';

  @override
  String get stratejikOyunlarOynarim =>
      'Naglalaro ako ng mga madiskarteng laro';

  @override
  String tokenHatasiE(Object e) {
    return 'Error sa token: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Pumili ng ibang boses para sa bawat karakter. Sa panahon ng pagbabasa ng TTS, awtomatikong mababasa ang mga diyalogo gamit ang ipinares na boses.';

  @override
  String get kizi => 'anak na babae';

  @override
  String get hazirDegradeTemalari => 'Ready Gradient na Mga Tema';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.haba ng talata';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Error sa pagpapatakbo ng library: $e';
  }

  @override
  String get ayarlarCodex => 'Mga Setting - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Palakihin ang iyong netong kita ng 60% sa pamamagitan ng pagtaas';

  @override
  String get telifSecin => 'Pumili ng copyright';

  @override
  String get anaKategori => 'Pangunahing Kategorya';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Halimbawa: 1 linggong maagang pag-access sa mga bagong episode, ang karapatang pangalanan ang karakter...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Error sa withdrawal ng exchange rate: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Error sa platform (musika): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: nag-time out ang initialization pagkatapos ng 15s';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Gamitin ang opsyon. Ang mga user na iyong na-block ay maaaring pamahalaan sa Mga Setting > Mga Naka-block na User.';

  @override
  String get okunmaOrani => 'Read Rate';

  @override
  String get brutKazanc => 'Gross na Kita';

  @override
  String get amerikaBirlesikDevletleri => 'Estados Unidos';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Maaari mong baguhin ang iyong username tuwing 2 linggo. Maaari mong ibalik ang iyong lumang pangalan sa loob ng 2 linggo.';

  @override
  String get cormorantGaramond => 'Cormorant Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Error sa serbisyo ng notification: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'Matagumpay na na-verify ang email!';

  @override
  String get kufur2 => 'pagmumura2';

  @override
  String get telifHakki => 'COPYRIGHT';

  @override
  String get konumSehir => 'Lokasyon / Lungsod';

  @override
  String get gorselYuklenemedi => 'Nabigong Mag-load ang Larawan';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Wala pang mga episode na inilabas o naitala';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: nabigo o nag-time out ang mga kinakailangan sa pagsusuri: $e';
  }

  @override
  String get tartismalarCodex => 'Mga Talakayan - Codex';

  @override
  String get yazarlikAraclari => 'MGA TOOL SA PAGSULAT';

  @override
  String get kapi => 'pinto';

  @override
  String get birArkadasinSeniHayal =>
      'Binigo ka ng isang kaibigan. Kahit anong gawin mo?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Sumulat ng 2 magkaibang wakas depende sa pinili ng mambabasa.';

  @override
  String get coinSales => 'Barya at Benta';

  @override
  String get ucretsizEser => 'Libreng Trabaho';

  @override
  String hataOlustuE1(Object e) {
    return 'Nagkaroon ng error: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Magkita tayo ulit mamaya! 👋';

  @override
  String get iletisim => 'Makipag-ugnayan';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Error sa pag-upload ng larawan: $e';
  }

  @override
  String get telifHakkiLisansi => 'Lisensya sa Copyright';

  @override
  String get muzikBittiVeDurdu => 'Natapos ang musika at huminto.';

  @override
  String get altMenudeki => 'Sa submenu';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'I-link ang Zurücksetzen sa isang email na ipinadala. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Hindi Kilalang User';

  @override
  String get seninleEtkilesimeGecti => 'nakipag-ugnayan sa iyo';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'PETSA: $formatDate(data[';
  }

  @override
  String get str1317Yas => '13 - 17 Taon';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Maaari mong idagdag ang kuwento sa iyong library sa pamamagitan ng pag-click sa button. Ang iyong library ay binubuo ng dalawang bahagi: Reading List (mga kwentong na-save mo) at Mga Download (mga kwentong na-download mo para sa offline na pagbabasa).';

  @override
  String get paraCekmeTalepleri => 'Mga Kahilingan sa Pag-withdraw';

  @override
  String get silver1 => 'pilak';

  @override
  String get basliksiz => 'WALANG PAMAGAT';

  @override
  String get enCokBegenilenler => 'PINAKA GUSTO';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Error sa tindahan: $response.error';
  }

  @override
  String get tanitimlar => '🎬 Mga promosyon';

  @override
  String get ortakYazarAraEkle => 'Maghanap at Magdagdag ng Mga Co-Authors';

  @override
  String get yazarlikStudyosu => 'Studio ng Pagsusulat';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Susubukan kong lutasin ang sitwasyon sa diplomatikong paraan.';

  @override
  String get ozelLinkBasligi => 'Pamagat ng Custom na Link';

  @override
  String get okuyucuReaksiyonlariDuygu => 'MGA REAKSYON NG READER (EMOTION)';

  @override
  String profileInitErrorE(Object e) {
    return 'Error sa profile init: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Hindi makumpleto ang proseso ng pag-sponsor. Maaaring walang sapat na pondo.';

  @override
  String get hikayeyiYayinla => 'I-publish ang Kwento';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Error sa paghinto: $e';
  }

  @override
  String get yazarTavsiyesi => 'Rekomendasyon ng May-akda';

  @override
  String get henuzBirOrtakYazar => 'Wala pang naidagdag na co-authors.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Ang subscription ay pinamamahalaan sa pamamagitan ng App Store. Awtomatiko itong magre-renew maliban kung kinansela nang hindi bababa sa 24 na oras bago ang petsa ng pag-expire.';

  @override
  String get maraton => 'marathon';

  @override
  String get characterdescription => 'karakterPaglalarawan';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Dapat bang pumasok ang karakter sa lumang kastilyo o tumakas sa kagubatan?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Simulan ang pag-uusap sa pamamagitan ng pagpapadala ng unang mensahe!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Nakaka-engganyong misteryo at nakakakilig na kwento bago matulog';

  @override
  String get yayinlananHikayeler => 'Nai-publish na Mga Kuwento';

  @override
  String get newprofileimage => 'bagongProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Hakbang $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Gamitin ang opsyon. Gagawin ang iyong quote bilang isang naka-istilong visual na may cover ng kuwento at maaari mo itong ibahagi sa social media.';

  @override
  String get cokDilliDuyuruSistemi => 'Multilingual Announcement System';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Dalhin ang iyong karanasan sa pagbabasa sa susunod na antas';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Story • $stories(followers) Followers';
  }

  @override
  String get hizliAtlanan => '⚡ Mabilis na Laktawan';

  @override
  String get profilCodex => 'Profile - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Aesthetic Reading Theme at Pastel Mode';

  @override
  String usernameprofiledata(Object profileData) {
    return '- username=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari =>
      'Mga Setting ng Pagpepresyo sa Trabaho';

  @override
  String get askinBinbirTonu => 'Isang Thousand Shades of Love';

  @override
  String get fransizcaFr => 'Pranses (FR)';

  @override
  String get kaldir => 'Alisin';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Showcase: $lang / 5';
  }

  @override
  String get premiumprovider => 'premiumProvider';

  @override
  String get secenekA => 'Pagpipilian A';

  @override
  String get incele => 'Balik-aral';

  @override
  String get enviamosUmLinkDe =>
      'Enviamos um link de verificação para sa email. I-verify ito sa pamamagitan ng pagpasok sa entrada (e mga pasta ng spam) at i-click ang walang link.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Ang mga talakayan ay isang lugar ng forum kung saan maaaring mag-post ang mga miyembro ng komunidad tungkol sa mga kuwento o pangkalahatang paksa. Maaari kang lumikha ng mga post, magkomento, mag-like at sumali sa mga post ng iba.';

  @override
  String get haftaninEnIyileri => 'PINAKAMAHUSAY NG LINGGO';

  @override
  String get acikTema => 'Buksan ang Tema';

  @override
  String get turkiye => 'Turkey';

  @override
  String get sesli => 'MALIGAY';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Akala mo ay nakulong ka, ngunit natagpuan mo ang iyong sarili sa isang advanced underground city...';

  @override
  String get ispremiumonly => 'ayPremiumOnly';

  @override
  String get enAktifAksam => 'Pinaka Aktibo: Gabi';

  @override
  String get gezinmekIcinYonTuslari =>
      'Mga Arrow Key / Spacebar para Mag-navigate';

  @override
  String get narrationBasariylaYuklendi =>
      'Matagumpay na na-upload ang pagsasalaysay!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Error sa pagpili ng larawan: $e';
  }

  @override
  String get topluSistemMesaji1 => 'BULK SYSTEM MESSAGE';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'mga talata.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'TimeTravel';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Error sa pakikinig ng configuration: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Idinagdag ang marker: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Nagbabalik na Naglo-load ng Scaffold';

  @override
  String get kullaniciDilDagilimi => '🌐 DISTRIBUTION NG WIKA NG USER';

  @override
  String get hikayeninBirSonrakiBolumunde =>
      'Ano ang susunod na mangyayari sa kwento?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Maaari kang sumali sa sistema ng subscription ng may-akda at isumite ang iyong aplikasyon upang makakuha ng suporta mula sa iyong mga mambabasa. Ang iyong aplikasyon ay susuriin ng mga administrator.';

  @override
  String get bagimsizCody => 'Malayang Cody';

  @override
  String konumHatasiE(Object e) {
    return 'Error sa lokasyon: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Wala pang naka-publish na seksyon para sa heat map.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Ang link sa pag-reset ng password ay naipadala sa email. Suriin ang iyong inbox at spam folder.';

  @override
  String get yazmayaDevamEtmekIcin => 'I-click upang magpatuloy sa pagsusulat';

  @override
  String get yorumunuBegendi => 'nagustuhan ang iyong komento.';

  @override
  String get studyoAraclari => 'Mga Tool sa Studio';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Darating ang dilim, dapat handa ka.';

  @override
  String get turkce => '🇹🇷 Turkish';

  @override
  String get yeniKoleksiyonOlustur => 'Gumawa ng Bagong Koleksyon';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Binabati kita! Natagpuan mo ang nawalang kayamanan sa malalim na kagubatan at yumaman ka.';

  @override
  String get yazarAbonesi => 'AUTHOR SUBSCRIBER';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Pumunta sa pahina ng profile ng user na gusto mong i-block at mula sa menu';

  @override
  String get ozelLinkUrl => 'Custom na Link URL';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Error sa pagsusuri sa library: $e';
  }

  @override
  String get str1Bolum1 => 'Bahagi 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Nabigong simulan ang Firebase - Nilaktawan ang Auth';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] sinipi ang iyong post: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun =>
      'Tagapamagitan - nawa\'y maging masaya ang lahat';

  @override
  String get turkceAhmetemel => 'Turkish (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Mga tuntunin ng paggamit ng Codex at mga alituntunin ng komunidad.';

  @override
  String get coinGelir => 'Barya at Kita';

  @override
  String get devamEtmekIcinRecord => 'Record\\upang magpatuloy.';

  @override
  String get hazirlaniyor => 'Naghahanda...';

  @override
  String get moderasyonBasvuru => 'MODERATION at APPLICATION';

  @override
  String get codexAiLetsYou =>
      'Hinahayaan ka ng Codex AI na makipag-chat sa mga character ng kuwento gamit ang artificial intelligence. Ang modelo ng AI (Codex AI 2B) ay ganap na tumatakbo sa iyong device, hindi nangangailangan ng internet, at hindi umaalis sa iyong telepono ang iyong data. I-access ang chat ng character mula sa pahina ng detalye ng kuwento.';

  @override
  String get iniKesfet => 'Tuklasin';

  @override
  String get platformIstatistikleri => 'Mga Istatistika ng Platform';

  @override
  String get charactername => 'characterName';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Permanenteng tanggalin ang iyong account. Ang pagkilos na ito ay hindi maaaring i-undo.';

  @override
  String get sadeceAbonelerIcin => 'Para sa mga Subscriber Lang';

  @override
  String get buyuBilgiGuctur => 'Magic — ang kaalaman ay kapangyarihan';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Maaaring naka-lock ang ilang kabanata sa orihinal na mga kwento ng serye. Maaari mong buksan ang mga seksyong ito sa pamamagitan ng paggastos ng mga barya. Kapag nag-click ka sa isang naka-lock na seksyon, ang kinakailangang halaga ng mga barya ay ipapakita. Kung wala kang sapat na pondo, bisitahin ang Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Mga Interes at Genre';

  @override
  String get ozelAbonelikSistemiIle =>
      'Magsimulang kumita gamit ang isang espesyal na sistema ng subscription.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Ginawa gamit ang Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Kabuuan $sortedEntries.haba Iba\'t ibang Wika';
  }

  @override
  String get firstappearance => 'unang Hitsura';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Nagbibigay inspirasyon sa mga tao';

  @override
  String get toplamOkunma1 => 'KABUUANG NABASA';

  @override
  String get secenekEklenmemisYolKesik =>
      'Walang Idinagdag na Opsyon (Dead End)';

  @override
  String get oGeceSokakLambalari1 =>
      'Hindi namamatay ang mga ilaw sa kalye noong gabing iyon. Ngunit ang kadiliman ay mas matalas kaysa dati.';

  @override
  String get ask1 => 'pag-ibig';

  @override
  String get hikayenizeCarpiciBirIsim =>
      'Bigyan ang iyong kuwento ng isang kapansin-pansing pangalan';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'ESPESYAL NA MENSAHE PARA kay $userName';
  }

  @override
  String get henuzBirBolumYok => 'Wala pang mga kabanata';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabic';
  }

  @override
  String get mesajlarCodex => 'Mga Mensahe - Codex';

  @override
  String get kullaniciAdiHandle => 'Username (@handle)';

  @override
  String get appStoreUzerinden => 'sa pamamagitan ng App Store';

  @override
  String get anaKarakterler => 'PANGUNAHING TAUHAN';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost Coin';
  }

  @override
  String get baslik => 'TITLE *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Isusulat ng may-akda ang susunod na kabanata ayon sa opsyon na may pinakamaraming boto! ($poll.totalVotes votes cast)';
  }

  @override
  String get efektlerUygulaniyor => 'Inilapat ang mga epekto...';

  @override
  String get muzikManuelOlarakDurduruldu =>
      'Ang musika ay pinahinto nang manu-mano.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Sumulat ng isang maikling paglalarawan na makaakit ng mga mambabasa. Ito ang showcase text para sa iyong kwento...';

  @override
  String get hikayeTaslagaAlindi => 'Na-draft ang kwento';

  @override
  String hataEmessage(Object e) {
    return 'Error: $e.mensahe';
  }

  @override
  String get motorBaslatilamadi => '(Nabigong simulan ang makina)';

  @override
  String get icgudumeGuvenirim => 'Nagtitiwala ako sa aking instinct';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'I-unlock gamit ang $coinCost Coin';
  }

  @override
  String get kahramaninZihninden => 'MULA SA ISIP NG BAYANI';

  @override
  String get enCokOkunanlar => 'PINAKABASA';

  @override
  String get birKullanici => 'isang gumagamit';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Oo! Bilang isang may-akda, maaari kang magdagdag ng mga tala ng boses sa iyong mga kabanata. Maaaring makinig ang mga mambabasa sa voice note ng may-akda habang binabasa ang kabanata. Ang tampok na ito ay nagpapatibay sa ugnayan ng mambabasa-manunulat.';

  @override
  String get fransizcaFrancais => '🇫🇷 Pranses (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Error sa pag-load ng config: $e';
  }

  @override
  String get populerYazarlar => 'Mga sikat na May-akda';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Sumulat ng bagong fiction, direktang mga kabanata, at palaguin ang iyong mambabasa.';

  @override
  String yorumHatasiE(Object e) {
    return 'Error sa komento: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Mga madamdaming pag-ibig, hindi malilimutang pagtatagpo at matinding damdamin';

  @override
  String get premiumOnly => 'Premium Lang';

  @override
  String get seniEnIyiTanimlayan =>
      'Aling feature ang pinakamahusay na tumutukoy sa iyo?';

  @override
  String get uyeliginizAktif => 'Aktibo ang iyong Membership';

  @override
  String get cografiKonum => 'HEOGRAPIKAL NA LOKASYON';

  @override
  String get kararNoktasi => 'PUNTO NG DESISYON';

  @override
  String get example1WeekEarly =>
      'Halimbawa: 1 linggong maagang pag-access sa mga kabanata, mga karapatan sa pagpapangalan ng karakter...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Gamitin ang kaliwang panel upang simulan ang pagmemensahe o magbukas ng bagong pag-uusap.';

  @override
  String get editorunVitrini => 'SHOWCASE NG EDITOR';

  @override
  String get paylastiginBirSeyiBegendi =>
      'nagustuhan ang isang bagay na ibinahagi mo';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Hindi ka maaaring makipag-ugnayan sa user na ito.';

  @override
  String get str0Coin => '] ?? 0 BARYA';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count user (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'tumawag ng tulong';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Mga mahiwagang kaharian, dragon at maalamat na paglalakbay';

  @override
  String get bolumBitirmeOrani => 'Rate ng Pagkumpleto ng Kagawaran';

  @override
  String get yetersiz => 'HINDI SAPAT';

  @override
  String get alintiBegeni => 'Quote / Like';

  @override
  String get sonAktiviteler => 'PINAKABAGONG GAWAIN';

  @override
  String get codexOrijinal => 'CODEX ORIGINAL';

  @override
  String get ingiltere => 'england';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Palakihin ang iyong kredibilidad sa pamamagitan ng pagkuha ng na-verify na author badge.';

  @override
  String get gunlukOkuma => 'Araw-araw na Pagbasa';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Magpadala ng mga nakakaengganyong notification gamit ang mga emojis para maakit ang mga user sa app.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Magdagdag ng poll sa dulo ng seksyon kung saan maaaring bumoto ang mga mambabasa.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Error sa pagkuha ng text: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Error sa output: $e';
  }

  @override
  String get yasDagilimi => '🎂 DISTRIBUTION NG EDAD';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Tip sa Kita: Ang iyong rate ng conversion ay nasa $conversionRate.toStringAsFixed(1)%! Gastos ng barya bawat episode: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Nabigo ang pagsusuri sa katayuan ng premium: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 DISTRIBUTION NG KASARIAN';

  @override
  String get birKullanici1 => 'Isang Gumagamit';

  @override
  String get henuzBirMesajlasmaGecmisi => 'Wala pang history ng pagmemensahe.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'Error sa tagapakinig ng FCM: $e';
  }

  @override
  String get normalBolumUcreti => 'Normal na Bayad sa Seksyon';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Ang paglalarawan ng kuwento ay hindi pa naidagdag.';

  @override
  String get sesNetlestirme => 'Paglilinaw ng Boses';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Error sa pagpili ng larawan sa cover: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.haba Idagdag sa Koleksyon';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Naipadala!';
  }

  @override
  String get seviyeAtladin => 'NAG LEVEL UP KA! 🎉';

  @override
  String get birGruptaHangiRolu =>
      'Anong papel ang ginagampanan mo sa isang grupo?';

  @override
  String get finansMagaza => 'PANANALAPI at TINDAHAN';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Maaari kang lumipat sa pagitan ng Night Mode at Day Mode gamit ang theme toggle switch mula sa drawer menu sa kanang itaas na menu.';

  @override
  String get enCokTakipciliYazarlar => 'PINAKASINUSUNOD NA MGA AUTHOR';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.ng(konteksto)!.talata $AppLocalizations! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Regalo niya ang kanyang bahagi!';

  @override
  String get firtinaHerSeyiYok =>
      'Sinira ng bagyo ang lahat. Ikaw na ngayon ang bagong pinuno ng islang ito...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Basahin ang magandang interactive na kwentong ito sa Codex app: $storyTitle';
  }

  @override
  String get akisKayip => 'Daloy at Pagkawala';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Error sa Pagkuha ng Trend: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'Wala pang talambuhay na naidagdag.';

  @override
  String get coinprice => 'coinPrice';

  @override
  String get sonYildizGemisi => 'Ang Huling Starship';

  @override
  String get iyiBirBaslikVe =>
      'Ang isang magandang pamagat at buod ay umaakit sa iyong mambabasa ng 60% higit pa. Sumulat ng maikli at nakakaengganyo.';

  @override
  String get profileimg => 'profileImg';

  @override
  String get ozgurluk => 'kalayaan';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Kung aalis ka, tatanggalin ang iyong pagpaparehistro. Sigurado ka ba?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Lumalabas ang espesyal na premium na badge sa iyong profile at mga komento.';

  @override
  String get isvicre => 'Switzerland';

  @override
  String bolumDocid(Object doc) {
    return 'Seksyon $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'PINAKA-COMMENTED';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Ang mga unang hakbang ng buhay sa pulang planeta.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Error sa paglikha ng chat: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Wala pang detalyadong salaysay o paliwanag tungkol sa rehiyong ito.';

  @override
  String get yukle => 'Mag-upload';

  @override
  String get efsaneOlarakHatirlananBir =>
      'Sa isang bayani na naaalala bilang isang alamat';

  @override
  String get hataOlustu1 => 'Nagkaroon ng error:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Maaari kang magsimula sa simula o i-set up ang iyong kuwento sa ilang segundo gamit ang aming yari na template.';

  @override
  String get girisYapKayitOl => 'Mag-login / Mag-sign Up';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Natanggap ang mensahe sa foreground: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Palitan ang pangalan ng Kwarto';

  @override
  String get onemliBilgilendirme => '⚠️ MAHALAGANG IMPORMASYON';

  @override
  String get isimsizDugum => 'Walang Pamagat na Node';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 buwan ang nakalipas';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'I-update ang password ng iyong account nang secure.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Wala ka pang history ng pagbabasa.\\nSimulan mong magbasa ng kwento!';

  @override
  String bolumI11(Object i) {
    return 'Seksyon $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'RISKY ABANDONMENT POINT';

  @override
  String get gizliGucSessizceHallederim =>
      'Hidden power - Hinahawakan ko ito ng tahimik';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Nang imulat mo ang iyong mga mata, natagpuan mo ang iyong sarili sa isang hindi pamilyar na isla. May dalawang landas sa harap mo...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Maligayang pagdating, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google Login Error: $e';
  }

  @override
  String get cikVeSil => 'Mag-quit at Magtanggal';

  @override
  String get codexIkiAnaHikaye =>
      'Nag-aalok ang Codex ng dalawang pangunahing format ng kuwento:\\n\\n• Normal na Kuwento: Pagsusulat ng mga kabanata sa tradisyonal na istilo ng aklat.\\n• Kwento ng Chat: Pagkukuwento sa format ng pagmemensahe (Istilo ng Whatsapp na dialogue).\\n\\nMaaari kang magdagdag, mag-edit at mag-publish ng mga kabanata sa parehong mga format.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Ang buwanang subscription ng Codex Premium ay nagbibigay ng:\\n\\n• Karanasan na walang ad\\n• 45 Codex Coins bawat buwan\\n• Ang eksklusibong premium na badge sa iyong profile at mga komento\\n\\nPinamamahalaan ang subscription sa pamamagitan ng Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X Username';

  @override
  String get bolumSayisi => 'Bilang ng mga Episode';

  @override
  String get kitaplikta => 'sa library';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Maglista ng 2 magkakaibang desisyon na maaaring gawin ng mambabasa.';

  @override
  String get yazarOnaylariMaviTik => 'Pag-apruba ng May-akda (Blue Tick)';

  @override
  String get yayinlananHikaye => 'PUBLISHED STORY';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Mag-click sa itaas upang magpakita ng espesyal na anunsyo sa mga user na nagbubukas ng application.';

  @override
  String get yayinlaniyor => 'Pina-publish...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price Coin/buwan';
  }

  @override
  String get farkliHesaplaGirisYap =>
      'Mag-log In/Mag-log Out Gamit ang Iba\'t ibang Account';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Ipapadala ang mensaheng ito sa lahat ng user sa platform nang walang pagbubukod. Mangyaring gamitin nang mabuti.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Ubos na ang oras. Mahahanap ba natin ang katotohanan?';

  @override
  String get yazarStudyosu1 => 'WRITER STUDIO';

  @override
  String get secki => 'PAGPILI';

  @override
  String get danismanPlanYaparim => 'Consultant — Gumagawa ako ng mga plano';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Nang tumayo ako sa huling gilid ng uniberso, wala nang natitira pang lingunin. Isang bulong lang at nagniningning na alaala.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Error sa pag-upload ng voice memo: $e';
  }

  @override
  String get herTurluSoruVe => 'Para sa anumang mga katanungan at mungkahi';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Mahina na ulan at lofi na ritmo na kasabay ng mga mambabasa sa tahimik na silid';

  @override
  String get profilCodex1 => '- Profile - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Error sa pag-playback ng musika: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'I-tap ang icon ng komento sa ibaba ng screen ng pagbabasa upang magsulat ng komento tungkol sa kabanata. Maaari ka ring pumili ng talata upang direktang mag-iwan ng inline na komento sa partikular na seksyong iyon.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Kahapon $DateFormat.Hm().format(petsa)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 Eye Rest (Blue Light Filter)';

  @override
  String get podcastTarzi => 'istilo ng podcast';

  @override
  String get tumHikayeler => 'Lahat ng Kuwento';

  @override
  String get baslangic => 'Magsimula';

  @override
  String get kararAnketiEkle => 'Magdagdag ng Desisyon Survey';

  @override
  String get buttonInTheBottom =>
      'button sa ibabang menu upang lumikha ng bagong kuwento. Magdagdag ng pamagat, larawan sa pabalat, kategorya, mga tag, at impormasyon ng karakter. Pagkatapos ay pumili sa pagitan';

  @override
  String get dileGoreBildirimGonder =>
      'MAGPADALA NG NOTIFICATION SA PAMAMAGITAN NG WIKA';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Mag-click ng kuwento sa home page o sa seksyong Mag-explore. Sa pahina ng detalye ng kwento';

  @override
  String get oGeceSokakLambalari2 =>
      'Hindi namamatay ang mga ilaw sa kalye noong gabing iyon. Ngunit ang kadiliman ay mas matalas kaysa dati...';

  @override
  String get interaktif => 'interactive';

  @override
  String get codexYazari => 'May-akda ng Codex';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Error sa pagbabasa ng Mga Swipe (Suriin ang Mga Panuntunan): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Sa pamamagitan ng pag-subscribe sa may-akda na ito, makakakuha ka ng access sa mga eksklusibong yugto, nilalaman sa likod ng mga eksena, at mga pribilehiyo ng komunidad ng may-akda.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inHours ago';
  }

  @override
  String get comez => 'baguhan';

  @override
  String get introduceTuCorreoPara =>
      'Introduce tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'Abiso ayon sa Wika';

  @override
  String get topluAlimdaBolumUcreti =>
      'Bayad sa Seksyon para sa Maramihang Pagbili';

  @override
  String get fotograf => 'larawan';

  @override
  String get donusumOrani => 'Rate ng Conversion';

  @override
  String get kategoriSecin => 'Pumili ng kategorya';

  @override
  String get netGelirYazaraKalan => 'Netong Kita (Natitira sa May-akda)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'Sa mga kabanata na may audio narration, magbubukas ang isang premium na audio player. Nag-aalok ito ng mga feature tulad ng karaoke-style na text tracking, equalizer, bookmark, speed control, sleep timer at mga download.';

  @override
  String get geceOkumalari => 'Mga Pagbabasa sa Gabi';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'May lalabas na eksklusibong badge sa iyong profile at mga komento.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'Ang kwentong ito ay libre. Baguhin ang mga opsyon sa pagpepresyo sa mga setting para magsimulang kumita ng mga barya.';

  @override
  String get kullaniciDuzeltildi => '] naitama ng user.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Ang lahat dito ay ibang-iba kaysa sa tila...';

  @override
  String get genelBakis => 'PANGKALAHATANG-IDEYA';

  @override
  String countKisi(int count) {
    return '$count tao';
  }

  @override
  String hataE1(Object e) {
    return 'Error: $e';
  }

  @override
  String get secenekB => 'Pagpipilian B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:sabi|tanong niya|sigaw|pabulong|sabi)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODEX COIN';

  @override
  String get codexCoinsAreThe =>
      'Ang Codex Coins ay ang in-app na virtual na pera. Makukuha mo ang mga ito sa pamamagitan ng:\\n\\n• Pang-araw-araw na pag-log in\\n• Pagbabasa ng mga kwento\\n• Pag-alis\\n• Pagkuha ng mga achievement badge\\n• Pag-rank ng mataas sa Leaderboard\\n\\nMaaari ka ring bumili ng mga coin mula sa Coin Store sa pamamagitan ng Google Play.';

  @override
  String get yonetDuzenle => 'Pamahalaan at I-edit';

  @override
  String get sonSoruSeninHikyen =>
      'Huling tanong: Paano dapat magtapos ang iyong kwento?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Maaari mong simulan ang pagbabasa sa pamamagitan ng pagpindot sa pindutan. Maaari mong baguhin ang laki ng text, font, line spacing at tema ng pagbabasa (Light, Dark, Sepia, Paper) sa reading screen.';

  @override
  String get tamamlandi1 => 'natapos';

  @override
  String get takipciler => 'mga tagasunod';

  @override
  String get dugum => 'Node';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Samahan kami na magsulat ng sarili mong kwento, makipag-usap sa komunidad at higit pa.';

  @override
  String get premiumEserinizBulunmuyor => 'Wala kang Premium na Trabaho';

  @override
  String get huzun => '#kalungkutan';

  @override
  String get buyukSavaslarVeZaferler => 'Mahusay na laban at tagumpay';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Nagbabalik ng CompleteProfileScreen';

  @override
  String get takipEt => 'SUNDIN';

  @override
  String get noPremiumStoriesYet => 'Wala pang Premium na Kuwento';

  @override
  String get turkceTr => 'Turkish (TR)';

  @override
  String get islemler => 'Mga transaksyon';

  @override
  String get dengeliOkuma => 'BALANCED NA PAGBASA';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Sinusundan tayo ng mga anino ng nakaraan...';

  @override
  String get ortKalmaSuresi => 'Avg. Tagal ng Pananatili';

  @override
  String get kufur1 => 'pagmumura1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Seksyon: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Tulungan ang may-akda na ito na gumawa ng mas magagandang kwento at lumikha ng mga bagong mundo sa pamamagitan ng pagsuporta sa kanya! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'I-link ang sa iyo sa isang nai-publish na kuwento mo.';

  @override
  String get aktifKullanicilarGorecek => 'Aktibo (Makikita ng mga gumagamit)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return 'Mababasa ang $activeReaders sa seksyong ito';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Tuklasin - Codex';
  }

  @override
  String get butonunaTiklayin => 'I-click ang button.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'May malaking sikreto akong sasabihin sayo... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount people are currently reading this story with you';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Mga Talakayan - Codex';
  }

  @override
  String get channelNameOnProfile => 'Pangalan ng Channel sa Profile';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Error sa paunang mensahe: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'AKTIBONG ORAS NG PAGBASA NG ARAW';

  @override
  String get profilimCodex => 'Aking Profile - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Sa pamamagitan ng pag-click sa , makikita mo ang lahat ng kwentong nabasa mo, ang huling episode na iyong iniwan at ang oras ng iyong pagbabasa.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Bumabalik na MainScreen!';

  @override
  String get bunuOkuyanlarSunuDa =>
      'Binabasa din ito ng mga taong nagbabasa nito';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Pamahalaan ang mga anunsyo na lumalabas kapag binuksan ng mga user ang application o website, ang kanilang tagal at mga rate ng view/click dito.';

  @override
  String get banaGercektenGuveniyorMusun => 'May tiwala ka ba talaga sa akin?';

  @override
  String get yazaski => 'SummerLove';

  @override
  String get kagit1 => 'papel';

  @override
  String get chaptersWithAudioNarration =>
      'Ang mga kabanata na may audio narration ay nagbubukas ng isang premium na audio player na nagtatampok ng karaoke-style na pagsubaybay sa teksto, isang equalizer, pag-bookmark, kontrol sa bilis, sleep timer, at mga opsyon sa pag-download.';

  @override
  String get isimsizEser => 'Walang Pamagat na Gawain';

  @override
  String get henuzHikayeBulunamadi => 'Wala pang nahanap na kwento';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Mag-explore - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Ang tunog na maririnig mo kapag nakapikit ka ay talagang tahimik na sigaw ng nakaraan.';

  @override
  String get kullaniciYok => 'Walang gumagamit!';

  @override
  String get str1824Yas => '18 - 24 Taon';

  @override
  String get yorumOrani => 'Rate ng Komento';

  @override
  String get isimsizKitap => 'Walang Pamagat na Aklat';

  @override
  String get muzikJustaudioIleBaslatildi =>
      'Nagsimula ang musika sa just_audio.';

  @override
  String get terkNoktasi => '🔴 Punto ng Pag-abandona';

  @override
  String get italya => 'Italya';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Barya';
  }

  @override
  String get sistemYapilandirma => 'SYSTEM & CONFIGURATION';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinutes minuto ang nakalipas';
  }

  @override
  String get bosZamanlarindaNeYaparsin =>
      'Ano ang ginagawa mo sa iyong bakanteng oras?';

  @override
  String get ara => 'Hanapin...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inOras oras ang nakalipas';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Barya';
  }

  @override
  String get acilisPopupDuyurulari => 'Pagbubukas ng Mga Anunsyo ng Pop-up';

  @override
  String get zorBirKararVermek =>
      'Kailangan mong gumawa ng isang mahirap na desisyon. Kahit anong gawin mo?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      'Nagustuhan ni ] ang isang bagay na ibinahagi mo.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'Hayaang buksan niya ang sikretong pinto sa kastilyo';

  @override
  String get sistemMesaji => 'Mensahe ng System';

  @override
  String get codex => 'Codex ✨';

  @override
  String get hedefDil => 'Target na Wika';

  @override
  String get ozet => 'BUOD';

  @override
  String get satislar => 'BENTA';

  @override
  String get odemeler => 'MGA BAYAD';

  @override
  String get magaza => 'TINDAHAN';

  @override
  String get belirtmekIstemiyorum => 'Mas Gustong Hindi Sabihin';

  @override
  String get sohbetEt => 'Chat';

  @override
  String get begeni => 'Parang';

  @override
  String get yeniYanit => 'Bagong Tugon';

  @override
  String get konumIzniReddedildi => 'Tinanggihan ang pahintulot sa lokasyon';

  @override
  String get harikaBirHikayeYaz => 'Sumulat ng isang Mahusay na Kuwento!';

  @override
  String get paylas => 'Ibahagi';

  @override
  String get yolunSonuBelirsiz => 'Ang dulo ng landas ay hindi tiyak...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Kumita, pagbili at mga responsibilidad';

  @override
  String get codexWrapped1 => 'Nakabalot ang Codex';

  @override
  String get memberAddedSuccessfully => 'Matagumpay na naidagdag ang miyembro!';

  @override
  String get addMember => 'Magdagdag ng Miyembro';

  @override
  String get searchByUsername => 'Maghanap sa pamamagitan ng username...';

  @override
  String get shareChannel => 'Ibahagi ang Channel';

  @override
  String get addMembers1 => 'Magdagdag ng mga Miyembro';

  @override
  String get editChannel1 => 'I-edit ang Channel';

  @override
  String get deleteChannel => 'Tanggalin ang Channel';

  @override
  String get thisActionCannotBeUndone =>
      'Ang pagkilos na ito ay hindi maaaring i-undo';

  @override
  String get deleteChannel1 => 'Tanggalin ang Channel?';

  @override
  String get leaveChannel => 'Umalis sa Channel';

  @override
  String get youWillNoLongerReceiveMessages =>
      'Hindi ka na makakatanggap ng mga mensahe';

  @override
  String get leaveChannel1 => 'Umalis sa Channel?';

  @override
  String get inviteOthersToJoin => 'Anyayahan ang iba na sumali';

  @override
  String get channelId => 'Channel ID';

  @override
  String get channelIdCopiedToClipboard =>
      'Nakopya ang Channel ID sa clipboard';

  @override
  String get channelOwner => 'MAY-ARI NG CHANNEL';

  @override
  String get roomManagement => 'PAMAMAHALA NG KWARTO';

  @override
  String get changePassword1 => 'Baguhin ang Password';

  @override
  String get detayPaneli => 'Panel ng Detalye';

  @override
  String get dilLanguage => 'Wika';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Sistema ng Pag-aayos';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Sumulat ng isang kapansin-pansing pangungusap o quote upang maakit ang mga mambabasa.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Maaari kang magdagdag ng maikling subtitle o konteksto.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Mag-upload ng custom na larawan sa background o i-customize ang mga gradient ng kulay.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'Bigyan ang iyong kuwento ng isang kapansin-pansing pangalan';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Pagmamay-ari ko ang copyright ng kwentong ito.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Ang kwentong ito ay naglalaman ng nilalamang pang-adulto.';

  @override
  String get codexOriginals1 => 'Mga Orihinal na Codex';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Karamihan sa mga kuwentong binabasa at tinatalakay ng komunidad';

  @override
  String get enCokOkunan10Hikaye =>
      'Nangungunang 10 Pinakamaraming Nabasang Kwento';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Magic, adventure, paaralan at immersive universe';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Mataas ang rating, mga nakatagong hiyas na naghihintay na matuklasan';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Pamahalaan ang seguridad ng iyong account at mga kagustuhan ng user.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Kumita mula sa iyong mga gawa, i-upgrade ang iyong katayuan ng may-akda at sumali sa mga kaganapan.';

  @override
  String get toplulukEtkinlikler => 'Komunidad at Mga Kaganapan';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Mga panuntunan sa platform, tuntunin ng paggamit at mga patakaran sa privacy.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'I-access ang system management, moderation, finance at showcase na mga tool.';

  @override
  String get kutuphane => 'Aklatan';

  @override
  String get romanVeyaOykuKurgusuOlusturun =>
      'Gumawa ng nobela o kwentong kathang-isip';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Ang channel na ito ay para sa mga in-app na alerto.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Nagpapadala ng mga notification ng emoji batay sa wika ng device.';

  @override
  String get addPeopleToRoom => 'Magdagdag ng Mga Tao sa Kwarto';

  @override
  String get searchMembers1 => 'Maghanap ng mga miyembro';

  @override
  String get noAccessibleMembersFound =>
      'Walang nakitang naa-access na mga miyembro.';

  @override
  String get roomName => 'Pangalan ng Kwarto';

  @override
  String get categoryName => 'Pangalan ng Kategorya';

  @override
  String get voiceRoomFree => 'Voice Room (Libre)';

  @override
  String get imageUrlOptional => 'URL ng Larawan (Opsyonal)';

  @override
  String get perdePitch => 'Pitch';

  @override
  String get syncStats => 'I-sync ang Stats';

  @override
  String get shareToChannel => 'Ibahagi sa Channel';

  @override
  String commentCountYorum(int count) {
    return '$count Mga Komento';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Mga Kuwento • $stories Mga Tagasubaybay';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Ginawa gamit ang Codex';
  }

  @override
  String priceCoinAy(String price) {
    return '$price Barya/buwan';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes min';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Mga Salita';
  }

  @override
  String durumStatus(String status) {
    return 'STATUS: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'LAKI NG LOGO: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'PETSA: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Mag-type ng tag at pindutin ang Enter';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Mag-type ng pangalan ng character at pindutin ang Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Eksklusibong serye mababasa mo lang sa Codex';

  @override
  String codexWrappedYear(String year) {
    return 'Binalot ng Codex $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 Nakabalot ang Codex $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'Marker $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'Ako ay $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ Inayos ang System: $result';
  }

  @override
  String get varsayilan => 'DEFAULT';

  @override
  String get ornBolum4tenDiyalog =>
      'Hal., Isang di-malilimutang dialogue mula sa Kabanata 4...';

  @override
  String get profilFotografiSubtitle =>
      'Pabilog na avatar na lalabas sa iyong mga kwento at komento.';

  @override
  String get kapakFotografiSubtitle =>
      'Malapad na visual na lalabas sa itaas ng iyong profile. Inirerekomenda: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return 'Niregaluhan ka ni $senderName ng chapter na \"$senderName\"!';
  }

  @override
  String get birOkur => 'Isang Mambabasa';

  @override
  String get codysStudyo => 'CODY\'S STUDIO';

  @override
  String get yeniCodysTeaserOlustur => 'Gumawa ng Bagong Teaser ni Cody';

  @override
  String get codysYayinla => 'I-publish ang Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'I-publish ang Teaser ni Cody sa Explore';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Story Connection (Opsyonal)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'I-link ang teaser ng iyong Cody sa isa sa iyong mga na-publish na kwento.';

  @override
  String get alintiTeaserMetni => '2. Quote at Teaser Text';

  @override
  String get yazarNotuAciklama =>
      '3. Tala ng May-akda / Paglalarawan (Opsyonal)';

  @override
  String get gorselDegradeTasarimi => '4. Visual at Gradient na Disenyo';

  @override
  String get bagimsizCodys => 'Independent Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Wala kang anumang nai-publish na mga kuwento. Maaari mo ring i-publish ang Cody\'s nang nakapag-iisa.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Dapat kang mag-log in upang ibahagi ang isang Cody\'s.';

  @override
  String get codysBasariylaYayinlandi =>
      'Matagumpay na nai-publish si Cody! 🎉';

  @override
  String get codysOlusturCodex => 'Lumikha ng Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Sigurado ka bang gusto mong tanggalin ang node na \"$title\"?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" ay tinanggal.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Basahin ang kamangha-manghang interactive na kwentong ito sa Codex app: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Sumulat ng isang maikling paglalarawan upang maakit ang mga mambabasa. Ito ang showcase text para sa iyong kwento...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Hindi malikha ang password: $error';
  }

  @override
  String get buradanBaslaUst => '1. MAGSIMULA DITO';

  @override
  String get hikayeSonuUst => 'WAKAS NG KWENTO';

  @override
  String get kararNoktasiUst => 'PUNTO NG DESISYON';

  @override
  String get son => 'Tapusin';

  @override
  String get eksik => 'Nawawala';

  @override
  String get baslikZorunlu => 'TITLE *';

  @override
  String get kategoriZorunlu => 'CATEGORY *';

  @override
  String get dilZorunlu => 'WIKA *';

  @override
  String get hedefKitle => 'TARGET AUDIENCE';

  @override
  String get kapakResmiUst => 'LARAWAN NG PANTAkip';

  @override
  String get orijinal => 'Orihinal';

  @override
  String get isimsizHikaye => 'Walang Pamagat na Kwento';

  @override
  String get azOnce => 'Ngayon lang';

  @override
  String get begen => 'Parang';

  @override
  String get yorum => 'Magkomento';

  @override
  String get hediye => 'Regalo';

  @override
  String get geri => 'Bumalik';

  @override
  String get yetiskin => 'Mature';

  @override
  String get karakterler => 'Mga tauhan';

  @override
  String get evet => 'Oo';

  @override
  String get hayir => 'Hindi';

  @override
  String get genel => 'Heneral';

  @override
  String get detaylar => 'Mga Detalye';

  @override
  String get ayarlar => 'Mga setting';

  @override
  String get yeniHikayeOlustur => 'Gumawa ng Bagong Kwento';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Tukuyin ang pangunahing impormasyon ng iyong kuwento';

  @override
  String get anonim => 'Anonymous';

  @override
  String get bolumlerUpper => 'MGA KABANATA';

  @override
  String get yazarUpper => 'AUTHOR';

  @override
  String get yorumlarUpper => 'MGA KOMENTO';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'INTERACTIVE';

  @override
  String get goruntulenmeStat => 'Mga view';

  @override
  String get begeniStat => 'Mga gusto';

  @override
  String get yorumStat => 'Mga komento';

  @override
  String get kelimeStat => 'Mga salita';

  @override
  String get okumaStat => 'Oras ng Pagbasa';

  @override
  String get yayinTarihiLabel => 'Petsa ng Na-publish';

  @override
  String get durumLabel => 'Katayuan';

  @override
  String get dilLabel => 'Wika';

  @override
  String get telifLabel => 'Copyright';

  @override
  String get hedefKitleLabel => 'Target na Audience';

  @override
  String get kelimeSuffix => 'mga salita';

  @override
  String get dakikaSuffix => 'min';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return 'Kabanata $number';
  }

  @override
  String get badgeOriginal => 'ORIHINAL';

  @override
  String get readsCountSuffix => 'Nagbabasa';

  @override
  String get likesCountSuffix => 'Mga gusto';

  @override
  String get collectionNightReadsTitle => 'Mga Pagbabasa sa Gabi';

  @override
  String get collectionNightReadsSubtitle =>
      'Nakaka-engganyong misteryo at nakakakilig na kwento bago matulog';

  @override
  String get collectionEpicWorldsTitle => 'Mga Epikong Mundo';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Mga mahiwagang kaharian, dragon, at maalamat na paglalakbay';

  @override
  String get collectionHeartbeatTitle => 'Tibok ng puso';

  @override
  String get collectionHeartbeatSubtitle =>
      'Mga madamdaming romansa, hindi malilimutang pagtatagpo, at matinding emosyon';

  @override
  String get tagTrailers => '🎬 Mga trailer';

  @override
  String get tagAudio => '🎙️ Audio';

  @override
  String get tagNewDiscoveries => '✨ Mga Bagong Tuklas';

  @override
  String get startCodysFeed => 'Simulan ang Feed ni Cody';

  @override
  String get firstChapter => 'Kabanata 1';

  @override
  String get untitledBook => 'Walang Pamagat na Aklat';

  @override
  String get tagGlobal => 'Global';

  @override
  String get enYeni => 'Pinakabago';

  @override
  String get sonuc => 'Mga resulta';

  @override
  String get aboutUs => 'Tungkol sa Amin';

  @override
  String get rules => 'Mga Panuntunan ng Komunidad';

  @override
  String get contact => 'Makipag-ugnayan at Suporta';

  @override
  String get legalNotice => 'Legal na Paunawa';

  @override
  String get aboutUsTitle => 'Tungkol sa Codex';

  @override
  String get aboutUsContent =>
      'WELCOME TO CODEX - ANG KINABUKASAN NG DIGITAL STORYTELLING\n\n1. SINO TAYO\nAng Codex ay isang susunod na henerasyong interactive na story reading at creative writing platform na idinisenyo para sa mga mambabasa at may-akda sa buong mundo. Pinagsasama namin ang nakaka-engganyong visual na disenyo, mga mekanika ng pagpili ng pagsasalaysay na nakabatay sa sangay, mga talakayan sa komunidad, at monetization ng creator sa isang tuluy-tuloy na karanasan sa cross-platform na available sa Web, iOS, at Android.\n\n2. INTERACTIVE READING EXPERIENCE\n- Mga Pagpipilian sa Mambabasa: Hugis ang storyline sa mga pangunahing junction point at galugarin ang mga alternatibong pagtatapos.\n- Cody Maikling Quote: Tuklasin ang mapang-akit na mga sandali ng kuwento, quote, at teaser na ginawa gamit ang mga custom na gradient card.\n- Audio at Pagsasalaysay: Makinig sa mga kwentong may masaganang pagsasalaysay na audio at nakaka-engganyong pag-playback ng soundtrack.\n- Mga Live na Talakayan at In-Line na Komento: Kumonekta sa mga kapwa mambabasa sa loob mismo ng mga talata ng kabanata.\n\n3. PARA SA MGA MANUNULAT at CREATOR\n- Monetization ng Creator: Kumita ng kita mula sa iyong mga kwento sa pamamagitan ng mga premium na chapter lock, reader tipping, at eksklusibong mga subscription sa may-akda.\n- Creator Studio: Mag-draft ng mga kuwento, pamahalaan ang mga character sheet, magtakda ng mga node ng sangay, subaybayan ang analytics, at i-customize ang pagpepresyo sa pag-unlock ng kabanata.\n- Mga Badge ng Na-verify na May-akda: Bumuo ng reputasyon, makakuha ng kakayahang matuklasan sa mga nagte-trend na billboard, at direktang mag-withdraw ng mga kita sa iyong bank account.\n\n4. GLOBAL ACCESSIBILITY\nNa-localize ang Codex sa 60 pandaigdigang wika na may agarang pagsasalin at tumutugon na disenyo ng web, na nagbibigay-kapangyarihan sa mga storyteller at mambabasa sa bawat kontinente.\n\nMisyon: Upang bigyan ng kapangyarihan ang bawat boses na sabihin ang kanilang kuwento at bigyan ang mga mambabasa ng walang hanggan na nakaka-engganyong mundo.';

  @override
  String get communityRulesTitle =>
      'Mga Alituntunin ng Komunidad at Mga Panuntunan sa Nilalaman';

  @override
  String get communityRulesContent =>
      'CODEX COMMUNITY GUIDELINES & CONTENT POLICIES\nHuling Na-update: 2026\n\n1. RESPETO AT KALIGTASAN\nAng Codex ay isang malugod na komunidad para sa malikhaing pagpapahayag. Pinapanatili namin ang zero tolerance para sa:\n- Panliligalig, pananakot, pagbabanta, o mapoot na salita na nagta-target ng lahi, etnisidad, relihiyon, kapansanan, kasarian, o oryentasyong sekswal.\n- Doxxing, pagbabahagi ng mga pribadong personal na detalye, o pagpapanggap bilang ibang indibidwal o creator.\n\n2. INTELLECTUAL PROPERTY & ORIHINAL NA GAWA\n- Pinapanatili mo ang 100% ng iyong mga karapatan sa intelektwal na ari-arian para sa mga orihinal na kwentong na-publish sa Codex.\n- Mahigpit na ipinagbabawal ang plagiarism, pagkopya, pagsasalin nang walang tahasang pahintulot, o pag-upload ng mga naka-copyright na gawa.\n- Ang paulit-ulit na paglabag sa copyright ay nagreresulta sa permanenteng pagsususpinde ng account at pag-aalis ng nilalaman.\n\n3. MATURE & SENSITIVE CONTENT\n- Ang mga kwentong naglalaman ng mga mature na tema (karahasan, tahasang pag-iibigan, psychological thriller) ay dapat na maayos na na-tag ng 18+ Mature na label sa oras na ma-publish.\n- Ang walang label na tahasang nilalaman o nilalamang kinasasangkutan ng pinsala sa mga menor de edad ay permanenteng tatanggalin kaagad.\n\n4. PATAS NA PAGGAMIT at PAG-UUGALI NG KOMUNIDAD\n- Huwag mag-spam ng mga seksyon ng komento, mga discussion board, o mga listahan ng pagbabasa na may mga link na pang-promosyon o walang kaugnayang nilalaman.\n- Mahigpit na ipinagbabawal ang pagmamanipula ng mga sukatan sa pagbabasa, pagpapalakas ng artipisyal na boto, o pagbo-bot.';

  @override
  String get contactUsTitle => 'Contact at Help Center';

  @override
  String get contactUsContent =>
      'KAILANGAN NG TULONG O MAY MGA TANONG? NANDITO KAMI PARA SAYO\n\n1. OPISYAL NA SUPPORT EMAIL\nPara sa teknikal na tulong, mga katanungan sa account, mga tanong sa pagbabayad/wallet, o pangkalahatang feedback:\n- Email: hello@codexstories.com\n- Karaniwang Oras ng Pagtugon: Sa loob ng 24-48 oras ng negosyo.\n\n2. SUPPORTA NG MAY-AKDA at PAG-VERIFICATION\nKung ikaw ay isang manunulat na nag-a-apply para sa na-verify na status ng badge, pakikipagsosyo sa kita ng subscription, o mga katanungan sa kontrata:\n- Prefix ng linya ng paksa: [Suporta sa May-akda] o [Kahilingan sa Pag-verify]\n- Ipadala sa: hello@codexstories.com\n\n3. COPYRIGHT & DMCA TAKEDOWN NOTICES\nKung naniniwala kang ang nilalaman sa Codex ay lumalabag sa iyong copyright, mangyaring magbigay ng:\n- Pagkilala sa naka-copyright na gawa.\n- URL/Link ng lumalabag na materyal.\n- Katibayan ng pagmamay-ari at impormasyon sa pakikipag-ugnayan.\n- Ipadala sa: hello@codexstories.com na may paksa [Abiso ng DMCA].\n\n4. PANLIPUNAN at KOMUNIDAD\nSundin ang aming mga opisyal na channel para sa mga update sa platform, mga paligsahan sa pagsusulat, at mga hamon sa pagbabasa.';

  @override
  String get legalDisclosureFullContent =>
      'LEGAL NA IMPORMASYON, MONETISATION POLICY & DISCLAIMER\nHuling Na-update: 2026\n\n1. DIGITAL COIN ECONOMY\n- Ang mga barya na binili sa loob ng Codex ay mga virtual na in-app na produkto na eksklusibong ginagamit upang i-unlock ang mga premium na kabanata, mga may-akda ng tip, at i-access ang eksklusibong nilalaman.\n- Ang mga virtual na barya ay walang katumbas na pera at hindi maibabalik o mailipat sa labas ng platform.\n\n2. MGA KITA NG MANUNULAT & WITDRAWALS\n- Ang mga na-verify na manunulat na kumikita ng mga barya sa pamamagitan ng mga naka-lock na kabanata, subscriber pass, at mga tip ay maaaring humiling ng mga fiat na payout sa pamamagitan ng Writer Wallet.\n- Ang mga kahilingan sa pagbabayad ay napapailalim sa mga minimum na limitasyon ng withdrawal, karaniwang pag-verify sa pagproseso, at mga regulasyon sa buwis sa rehiyon.\n\n3. BAYAD SA PLATFORM AT MGA GASTOS SA OPERATING\n- Ang Codex ay nagpapanatili ng isang karaniwang bayad sa platform upang masakop ang imprastraktura ng server, cloud data storage, mga komisyon sa processor ng pagbabayad, at patuloy na pagpapanatili ng tampok.\n\n4. DISCLAIMER NG PANANAGUTAN\n- Ang lahat ng mga kwento, komento, at talakayan na binuo ng gumagamit ay kumakatawan lamang sa mga pananaw ng kani-kanilang mga may-akda.\n- Hindi ginagarantiyahan ng Codex na ang serbisyo ay hindi maaantala o walang error, ngunit nagsusumikap para sa maximum na pagiging maaasahan at integridad ng data.';

  @override
  String get webGuestBannerText =>
      'Mangyaring mag-log in upang basahin ang mga kuwento at mga kabanata sa Codex.';

  @override
  String get storyPricingSettings => 'Mga Setting ng Pagpepresyo ng Kwento';

  @override
  String get manageStory => 'Pamahalaan';

  @override
  String get notificationsSeoDesc => 'Codex Notifications and Feedback Center.';

  @override
  String get notificationsSubtitle =>
      'Aktibidad sa iyong mga kwento, pakikipag-ugnayan sa pagbabasa, at mga anunsyo ng komunidad';

  @override
  String get markAllReadSuccess =>
      'Lahat ng notification ay minarkahan bilang nabasa na.';

  @override
  String get supportAndFeedback => 'Suporta at Feedback';

  @override
  String get noNotificationsYet => 'Wala pang notification.';

  @override
  String get contactCodexTeam => 'Makipag-ugnayan sa Koponan ng Codex';

  @override
  String get contactCodexTeamDesc =>
      'Ibahagi sa amin ang iyong feedback, mga ideya sa feature, o teknikal na isyu.';

  @override
  String get feedbackSentSuccess =>
      'Ang iyong feedback ay matagumpay na naipadala. salamat po!';

  @override
  String get loginToViewNotifications =>
      'Mag-log in para tingnan ang iyong mga notification';

  @override
  String get leaderboardSeoDesc =>
      'Codex Leaderboard: Mga nangungunang manunulat, nagte-trend na gawa, at pinaka-aktibong mambabasa.';

  @override
  String get leaderboardSubtitle =>
      'Mga nangungunang manunulat, nagte-trend na mga gawa, at pinaka-aktibong mambabasa sa Codex';

  @override
  String get metricReads => 'Nagbabasa';

  @override
  String get liste => 'Listahan';

  @override
  String get alinti => 'Quote';

  @override
  String get kategorilerVeKanallar => 'Mga Kategorya at Channel';

  @override
  String get tartismaBaslatAciklama =>
      'Ibahagi ang iyong mga saloobin sa komunidad, magtanong o talakayin ang mga teorya.';

  @override
  String get reklamKoduHtmlScript => 'Ad Code (HTML / Script / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'para mabilis na mai-publish';

  @override
  String get gundemdekiKonular => 'Mga Trending na Paksa';

  @override
  String get ilkTartismayiSenBaslat =>
      'Wala pang nabubuksang paksa dito. Maging una sa pagsisimula ng talakayan!';

  @override
  String get etiketEkleHint =>
      'Magdagdag ng mga tag (hal. #fantasy, #characters)...';

  @override
  String get tartismaIcerigi => 'Nilalaman ng Talakayan';

  @override
  String get hikayeBagla => 'Ilakip ang Kwento';

  @override
  String get reklamKoduHint =>
      'I-paste ang iyong <script>...</script> o <ins class=\'adsbygoogle\'>...</ins> code dito';

  @override
  String get inceleDetay => 'Galugarin';

  @override
  String get sohbetlerdeAra => 'Maghanap sa mga chat...';

  @override
  String get bannerBaslik => 'Pamagat ng Banner';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Pinapagana ang native at script na mga placement ng ad sa buong website.';

  @override
  String get saatOnce => 'oras ang nakalipas';

  @override
  String get lutfenBirBaslikGirin => 'Mangyaring maglagay ng pamagat';

  @override
  String get sponsorlu => 'Naka-sponsor';

  @override
  String get sponsorluIcerik => 'Naka-sponsor na Nilalaman';

  @override
  String get gorsel => 'Imahe';

  @override
  String get kanallardaAra => 'Maghanap sa mga channel...';

  @override
  String get sen => 'Ikaw';

  @override
  String get tartismaBasariylaOlusturuldu =>
      'Matagumpay na nai-publish ang talakayan!';

  @override
  String get oku => 'Basahin';

  @override
  String get tartismaIcerikHint =>
      'Ano ang iyong mga iniisip? Isulat ang mga detalye dito...';

  @override
  String get hikayeSec => 'Pumili ng Kwento';

  @override
  String get tartismaBasligiHint =>
      'Sumulat ng isang nakakahimok na pamagat na nagbubuod sa pangunahing paksa...';

  @override
  String get sponsorluIcerikAciklama =>
      'Mga na-curate na rekomendasyon at mga anunsyo ng publisher para sa aming komunidad.';

  @override
  String get baglantiPanoyaKopyalandi => 'Nakopya ang link sa clipboard!';

  @override
  String get haftaninYazarlari => 'Mga Manunulat ng Linggo';

  @override
  String get egik => 'Italic';

  @override
  String get birHataOlustu => 'May naganap na error';

  @override
  String get teoriVeInceleme => 'Teorya at Pagsusuri';

  @override
  String get yenile => 'I-refresh';

  @override
  String get gorselEkle => 'Magdagdag ng Larawan';

  @override
  String get ayarlarBasariylaKaydedildi =>
      'Matagumpay na na-save ang mga setting!';

  @override
  String get lutfenBirIcerikGirin => 'Pakipasok ang nilalaman ng talakayan';

  @override
  String get yazarlarYukleniyor => 'Naglo-load ng mga manunulat...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Mga Setting ng Custom na Sponsor / Promotion Banner';

  @override
  String get sonucBulunamadi => 'Walang nakitang resulta';

  @override
  String get ornekBannerAciklama =>
      'hal.: Tuklasin ang aming bagong fantasy series ngayon!';

  @override
  String get yeniBirTartismaBaslat => 'Magsimula ng Bagong Talakayan';

  @override
  String get iptal => 'Kanselahin';

  @override
  String get dakikaOnce => 'minuto ang nakalipas';

  @override
  String get mesajlar => 'Mga mensahe';

  @override
  String get toplulukKurallariKisa =>
      'Gumamit ng magalang na pananalita, magbabala tungkol sa mga spoiler, at igalang ang copyright.';

  @override
  String get ornekBannerBaslik => 'hal.: Itinatampok na Aklat ng Linggo';

  @override
  String get birKanalSecin => 'Pumili ng Channel';

  @override
  String get reklamAyarlariniKaydet => 'I-save ang Mga Setting ng Ad';

  @override
  String get bannerHedefBaglanti => 'Banner Target Link (URL)';

  @override
  String get kanallar => 'Mga channel';

  @override
  String get reklamlariEtkinlestir => 'Paganahin ang Mga Ad';

  @override
  String get tartismaBasligi => 'Pamagat ng Talakayan';

  @override
  String get kalin => 'Matapang';

  @override
  String get hikayeAraHint => 'Hanapin ang pamagat ng kwento o may-akda...';

  @override
  String get bagliHikaye => 'Kalakip na Kwento';

  @override
  String get yeniBirSohbetBaslatin =>
      'Maghanap o gamitin ang button ng bagong mensahe upang magsimulang makipag-chat sa isang mambabasa o manunulat.';

  @override
  String get tartismayiYayinla => 'I-publish ang Talakayan';

  @override
  String get profil => 'Profile';

  @override
  String get yazarlikTavsiyesi => 'Payo sa Pagsulat';

  @override
  String get kod => 'Code';

  @override
  String get reklamYonetimi => 'Pamamahala ng Ad';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Ibahagi ang iyong mga saloobin, teorya, o tanong sa komunidad...';

  @override
  String get reklamYonetimiAciklama =>
      'I-configure ang mga puwang ng ad at sponsor sa buong website.';

  @override
  String get toplulukKurallari => 'Mga Alituntunin ng Komunidad';

  @override
  String get hikayeHakkinda => 'Tungkol sa Kwento';

  @override
  String get bannerAciklama => 'Paglalarawan ng Banner';

  @override
  String get bannerGorselUrl => 'URL ng Larawan ng Banner';

  @override
  String get direktMesajlar => 'Mga Direktang Mensahe';

  @override
  String get kesfet => 'Galugarin';

  @override
  String get birSohbetSecin => 'Pumili ng Chat';

  @override
  String get pulseSixtyLanguagesLiterature => 'Panitikan sa 60 Wika';

  @override
  String get pulseAudioStoriesAndNarration => 'Mga Kwentong Audio at Salaysay';

  @override
  String get pulseInteractiveAndCoAuthored =>
      'Interactive at Maramihang May-akda';

  @override
  String get pulseWriterAndReaderClubs =>
      'Mga Samahan ng Manunulat at Mambabasa';

  @override
  String get appleSignInAdminTitle => 'Mag-sign in gamit ang Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Ipakita o itago ang opsyong Mag-sign in gamit ang Apple para sa mga gumagamit sa web at mobile.';

  @override
  String get secureAuthNote =>
      'Ligtas at naka-encrypt na pag-login • Protektado ang iyong privacy';

  @override
  String get kitapKulubu => 'Klab ng Libro';

  @override
  String get yazarlikTavsiyeleri => 'Payo sa Pagsusulat';

  @override
  String get karakterAnalizi => 'Pagsusuri ng Karakter';

  @override
  String get evrenTasarimi => 'Pagbuo ng Mundo';

  @override
  String get sesliHikayeler => 'Mga Kwentong Audio';

  @override
  String get codexUyesi => 'Miyembro ng Codex';

  @override
  String get tartisma => 'Talakayan';

  @override
  String get tumAkis => 'Lahat ng Feed';

  @override
  String get populerVeTrend => 'Sikat at Trending';

  @override
  String get benimBasliklarim => 'Aking mga Paksa';

  @override
  String get okur => 'Mambabasa';

  @override
  String get anladim => 'NAINTINDIHAN';

  @override
  String get baglantiyiKopyala => 'Kopyahin ang Link';

  @override
  String get tartisBaglantiKopyalandi =>
      'Nakopya ang link ng diskusyon sa clipboard!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Sigurado ka bang gusto mong tanggalin ang komentong ito?';

  @override
  String get yorumuSil => 'Tanggalin ang Komento';

  @override
  String get userProfileNotFoundDesc =>
      'Ang profile ng user na hinahanap mo ay hindi umiiral o tinanggal na.';

  @override
  String get accountDeleted => 'Tinanggal ang Account';

  @override
  String get accountDeletedDesc =>
      'Tinanggal ng user na ito ang kanilang account o hindi na aktibo ang account.';

  @override
  String get yazaraAboneOl => 'Mag-subscribe sa May-akda';

  @override
  String get jetonPaketleri => 'Mga Package ng Barya';

  @override
  String get codyBaglantisiKopyalandi =>
      'Nakopya ang link ng Cody\'s sa clipboard!';

  @override
  String get seckinIcerik => 'Premium na Nilalaman';

  @override
  String get yazarProfilineGit => 'PUMUNTA SA PROFILE';

  @override
  String get kayitliKitaplar => 'Mga Na-save na Kwento';

  @override
  String get kutuphanemdeAraHint =>
      'Maghanap sa library (pamagat, may-akda)...';

  @override
  String get sonEklenenler => 'Kamakailang Idinagdag';

  @override
  String get sonOkunanlar => 'Kamakailang Nabasa';

  @override
  String get dilVeBolge => 'Wika at Rehiyon';

  @override
  String get gorselIipucu => 'Tip sa Larawan';

  @override
  String get galeriyiAc => 'Buksan ang Gallery';

  @override
  String get versiyon => 'Bersyon';

  @override
  String get bugunKatildin => 'Sumali ngayon';

  @override
  String get bugunKatildi => 'Sumali ngayon';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Wala ka pang mga subscription.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Maaari kang mag-subscribe sa iyong mga paboritong manunulat upang suportahan sila.';

  @override
  String get toplamAbonelik => 'Kabuuang Mga Subscription';

  @override
  String get sizeOzelAvantajlar => 'Ang Iyong Mga Eksklusibong Benepisyo:';

  @override
  String get bolumOkundu => 'kabanata ang nabasa';

  @override
  String get kararSorusu => 'Tanong sa Desisyon';

  @override
  String get kararSorusuOrnek => 'hal. Dapat bang buksan ni Sarah ang pinto?';

  @override
  String get henuzAbonenizBulunmuyor => 'Wala ka pang mga subscriber.';

  @override
  String get satinAlAction => 'BUMILI';

  @override
  String get tumunuSatinAl => 'Bilhin ang Lahat ng Kabanata';

  @override
  String get tumBolumleriTekSeferdeAc =>
      'I-unlock ang lahat ng mga kabanata nang sabay-sabay';

  @override
  String get tumBolumlerAcildi => 'Na-unlock ang lahat ng mga kabanata! 🎉';

  @override
  String get fiyatlandirmaGuncellendi =>
      'Matagumpay na na-update ang pagpepresyo! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Magtakda ng custom na kabanata at maramihang pag-unlock ng pagpepresyo';

  @override
  String get yetersizBakiyeHata => 'Kulang ang balanse o nagkaroon ng error.';

  @override
  String get readAction => 'Basahin';

  @override
  String get inceleAction => 'Tingnan';

  @override
  String get yeniListeOlustur => 'Lumikha ng Bagong Listahan';

  @override
  String get koleksiyonOlusturuldu => 'Nagawa ang koleksyon!';

  @override
  String get listeyiSil => 'Tanggalin ang Listahan';

  @override
  String get listeSilindi => 'Tinanggal ang listahan.';

  @override
  String get inLibrary => 'Nasa Library';

  @override
  String get addToLibrary => 'Idagdag sa Library';

  @override
  String get harikaExclamation => 'Kahanga-hanga!';

  @override
  String get abonelereSunulanAvantajlar =>
      'Mga Benepisyo para sa mga Subscriber:';

  @override
  String get toplamAbone => 'Kabuuang Mga Subscriber';

  @override
  String get communityNewsHeadline => 'Pulso ng Komunidad';

  @override
  String get communityLiveBadge => 'LIVE';

  @override
  String communityUserJoined(String name) {
    return 'Sumali si $name sa Codex! Maligayang pagdating! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return 'Inilathala ni $name ang kanyang unang libro: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return 'Nagbahagi si $name ng bagong kuwento: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return 'Nagti-trend ang «$title» ngayon! 🔥';
  }

  @override
  String get communityJustNow => 'Kani-kanina lang';

  @override
  String get communityViewAction => 'Tingnan';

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
  String get exploreSubtitle => 'Tuklasin ang mga kwento, uniberso at may-akda';

  @override
  String get popularGenres => 'Mga Popular na Genre';

  @override
  String get genresCountSuffix => 'Genre';

  @override
  String get curatedBadge => 'Pinili';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'TRENDING';

  @override
  String get storyCountUnit => 'akda';

  @override
  String get codexOriginalBadge => 'CODEX ORIGINAL';

  @override
  String get newReleases => 'Mga Bagong Labas';

  @override
  String get popularAuthors => 'Mga Popular na May-akda';

  @override
  String get anonymousUser => 'Hindi kilala';

  @override
  String get newBadge => 'BAGO';

  @override
  String get chapterDecisionPoll => 'POLL NG PAGPAPASYA SA DULO NG KABANATA';

  @override
  String get pollClosed => 'Nagsara na';

  @override
  String pollSubtitleDesc(int count) {
    return 'Maaaring buuin ng may-akda ang susunod na kabanata ayon sa may pinakamaraming boto • $count boto';
  }

  @override
  String pollVoteCount(int count) {
    return '$count boto';
  }

  @override
  String get endOfChapterPollTitle =>
      'Poll ng Pagpapasya / Hula sa Dulo ng Kabanata';

  @override
  String get addEndOfChapterPoll => 'Magdagdag ng Poll sa Dulo ng Kabanata';

  @override
  String get endOfChapterPollDesc =>
      'Maaaring bumoto ang mga mambabasa sa mga pagpipilian ng kwento sa dulo ng kabanata.';

  @override
  String get updateChapterAndPollDesc =>
      'I-update ang mga pagbabago at setting ng poll.';

  @override
  String get pollBadge => 'Poll';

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
