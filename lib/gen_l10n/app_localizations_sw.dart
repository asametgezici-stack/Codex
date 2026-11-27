// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swahili (`sw`).
class AppLocalizationsSw extends AppLocalizations {
  AppLocalizationsSw([String locale = 'sw']) : super(locale);

  @override
  String get appName => 'Kodeksi';

  @override
  String get codyTitle => 'Cody\'s';

  @override
  String get codySubtitle => 'Pata hadithi mpya kwa kutelezesha kidole';

  @override
  String get publish => 'Chapisha';

  @override
  String get selectStoryOptional => '1. Chagua Hadithi (Si lazima)';

  @override
  String get noStoryNeeded =>
      'Sio lazima kuunganisha chapisho lako na hadithi.';

  @override
  String get independentPost => 'Chapisho la Kujitegemea';

  @override
  String get selectColor => 'Chagua Rangi';

  @override
  String get sendMessage => 'Tuma kama Ujumbe';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nNiligundua Cody huyu mzuri kwenye programu ya Codex! ✨\nPakua sasa: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Unda Cody';

  @override
  String get livePreview => 'UHAKIKI WA MOJA KWA MOJA';

  @override
  String get quoteHint => 'Andika nukuu ya kushangaza hapa...';

  @override
  String get gradientPresets => 'Mipangilio ya awali ya Gradient';

  @override
  String get codySuccess => 'Cody imeongezwa! 🎉';

  @override
  String get codyEmpty => 'Hakuna Codys bado.';

  @override
  String get saved => 'Imehifadhiwa';

  @override
  String get savedTeasersSubtitle => 'Machapisho yako uliyohifadhi';

  @override
  String get noSavedTeasers => 'Bado hujahifadhi machapisho yoyote.';

  @override
  String get readingList => 'ORODHA YA KUSOMA';

  @override
  String get premiumMembership => 'Uanachama wa Kulipiwa';

  @override
  String get premiumBenefit => 'Kusoma na kuandika bila kikomo';

  @override
  String get readingHistory => 'Historia ya Kusoma';

  @override
  String get coinStore => 'Hifadhi ya Sarafu';

  @override
  String get dayMode => 'Hali ya Siku';

  @override
  String get nightMode => 'Hali ya Usiku';

  @override
  String get helpSupport => 'Usaidizi na Usaidizi';

  @override
  String get shareApp => 'Shiriki Programu';

  @override
  String get viewProfile => 'Tazama Wasifu';

  @override
  String get shareAppText =>
      'Codex - Jukwaa la Kusoma na Kuandika Hadithi\n\nGundua maelfu ya hadithi, andika yako mwenyewe!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Gundua';

  @override
  String get noDiscoverContent => 'Bado hakuna maudhui ya kugundua.';

  @override
  String sharedTeaser(String title) {
    return 'Alishiriki Cody: $title';
  }

  @override
  String sentTo(String name) {
    return 'Imetumwa kwa $name';
  }

  @override
  String get sendToFriend => 'Tuma kwa Rafiki';

  @override
  String get searchFriend => 'Tafuta marafiki...';

  @override
  String get ok => 'Sawa';

  @override
  String get cancel => 'Ghairi';

  @override
  String get delete => 'Futa';

  @override
  String error(String errorMessage) {
    return 'Hitilafu: $errorMessage';
  }

  @override
  String get loading => 'Inapakia...';

  @override
  String get trendingStories => 'Hadithi Zinazovuma 🔥';

  @override
  String get bestOfWeek => 'Bora Wiki';

  @override
  String get bestOfWeekDesc => 'Wengi wamesoma wiki hii';

  @override
  String get hiddenGems => 'Vito Vilivyofichwa';

  @override
  String get hiddenGemsDesc => 'Inasubiri kugunduliwa';

  @override
  String get shortAndSweet => 'Fupi na Tamu';

  @override
  String get shortAndSweetDesc => 'Hadithi unaweza kumaliza kwa muda mmoja';

  @override
  String get featuredCollections => 'Mikusanyiko Iliyoangaziwa';

  @override
  String get freshAuthors => 'WAANDISHI SASA 🌟';

  @override
  String get waitingToBeDiscovered => 'INASUBIRI KUGUNDULIWA 💎';

  @override
  String get whatsYourMood => 'Nini mood yako?';

  @override
  String get moodSad => 'Inasikitisha';

  @override
  String get moodExciting => 'Inasisimua';

  @override
  String get moodRomantic => 'Kimapenzi';

  @override
  String get moodScary => 'Inatisha';

  @override
  String get moodRelaxing => 'Kupumzika';

  @override
  String get moodMysterious => 'Ya ajabu';

  @override
  String get moodFunny => 'Mapenzi';

  @override
  String get processing => 'Inachakata...';

  @override
  String get save => 'Hifadhi';

  @override
  String get update => 'Sasisha';

  @override
  String get add => 'Ongeza';

  @override
  String get close => 'Funga';

  @override
  String get send => 'Tuma';

  @override
  String get share => 'Shiriki';

  @override
  String get message => 'Ujumbe';

  @override
  String get linkCopied => 'Kiungo kimenakiliwa kwenye ubao wa kunakili';

  @override
  String get edit => 'Hariri';

  @override
  String get remove => 'Ondoa';

  @override
  String get unknown => 'Haijulikani';

  @override
  String get status => 'Hali';

  @override
  String get reject => 'Kataa';

  @override
  String get pay => 'Lipa';

  @override
  String get price => 'Bei';

  @override
  String get yes => 'Ndiyo';

  @override
  String get no => 'Hapana';

  @override
  String get all => 'Wote';

  @override
  String loginFailed(String error) {
    return 'Kuingia kumeshindwa: $error';
  }

  @override
  String generalError(String message) {
    return 'Hitilafu ya Jumla: $message';
  }

  @override
  String get googleUser => 'Mtumiaji wa Google';

  @override
  String get defaultBioReader => 'Habari, mimi ni msomaji mpya!';

  @override
  String get defaultBioWriter => 'Habari, mimi ni mwandishi mpya!';

  @override
  String get fillAllFields => 'Tafadhali jaza sehemu zote.';

  @override
  String get ageRestrictionError =>
      'Lazima uwe na angalau umri wa miaka 13 ili kutumia programu hii.';

  @override
  String get unknownError => 'Hitilafu imetokea, tafadhali jaribu tena.';

  @override
  String get login => 'Ingia';

  @override
  String get signup => 'Jisajili';

  @override
  String get email => 'Barua pepe';

  @override
  String get invalidEmail => 'Umeweka anwani ya barua pepe isiyo sahihi.';

  @override
  String get username => 'Jina la mtumiaji';

  @override
  String get usernameHint => 'Mfano: mtunzi wa vitabu';

  @override
  String get usernameLengthError => 'Angalau herufi 4.';

  @override
  String get usernameSpaceError => 'Haiwezi kuwa na nafasi.';

  @override
  String get password => 'Nenosiri';

  @override
  String get passwordLengthError => 'Angalau herufi 6.';

  @override
  String get gender => 'Jinsia';

  @override
  String get female => 'Kike';

  @override
  String get male => 'Mwanaume';

  @override
  String get preferNotToSay => 'Pendelea kutosema';

  @override
  String get birthDate => 'Tarehe ya Kuzaliwa';

  @override
  String get select => 'Chagua';

  @override
  String get or => 'au';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Je, huna akaunti? Jisajili';

  @override
  String get haveAccountLogin => 'Je, tayari una akaunti? Ingia';

  @override
  String get oneLastStep => 'Hatua moja ya mwisho! 🎉';

  @override
  String get completeInfoToContinue => 'Kamilisha maelezo yako ili kuendelea.';

  @override
  String get chooseUsername => 'Chagua Jina la mtumiaji';

  @override
  String get completeRegistration => 'Kamilisha Usajili';

  @override
  String get loginNeededTitle => 'Kuingia Kunahitajika';

  @override
  String get loginNeededSubtitle =>
      'Unahitaji kuingia ili kutekeleza kitendo hiki.';

  @override
  String get signInWithGoogle => 'Ingia kwa kutumia Google';

  @override
  String get signInWithApple => 'Ingia kwa kutumia Apple';

  @override
  String get otherLoginOptions => 'Chaguzi Nyingine za Kuingia';

  @override
  String get writerPortal => 'MWANDISHI PORTAL';

  @override
  String get continuingStories => 'INAENDELEA';

  @override
  String get completedStories => 'IMEKAMILIKA';

  @override
  String get saving => 'INAHIFADHI...';

  @override
  String get storyPublished => 'HADITHI IMECHAPISHWA!';

  @override
  String get draftCreated => 'RASIMU IMEUMBWA!';

  @override
  String get writeNewStory => 'ANDIKA HADITHI MPYA';

  @override
  String get noCompletedStories => 'Bado huna hadithi zilizokamilishwa.';

  @override
  String get noStoriesYet => 'Bado huna hadithi zozote.';

  @override
  String get untitled => 'HAKUNA TITLE';

  @override
  String get draft => 'RASIMU';

  @override
  String get createNewStory => 'TUNZA HADITHI MPYA';

  @override
  String get create => 'UNDA';

  @override
  String get selectCover => 'CHAGUA JALADA';

  @override
  String get storyTitleLabel => 'KICHWA CHA HADITHI';

  @override
  String get categoriesLabel => 'AINA (CHAGUA 1 TU)';

  @override
  String get selectCategory => 'CHAGUA Ktego';

  @override
  String get selectCategorySingle => 'CHAGUA Ktego (1 TU)';

  @override
  String get heroes => 'MASHUJAA';

  @override
  String get addCharacterName => 'ONGEZA JINA LA TABIA';

  @override
  String get targetAudience => 'WATU LENGO';

  @override
  String get adultLabel => 'MTU MZIMA (18+)';

  @override
  String get descriptionIntro => 'MAELEZO / INTRO';

  @override
  String get writeIntroWithAI => 'Andika Utangulizi na AI';

  @override
  String get summaryHint =>
      'Andika utangulizi au muhtasari unaowavutia wasomaji...';

  @override
  String get addTagHint => 'Ongeza Lebo (Bonyeza Ingiza)';

  @override
  String get copyrights => 'HATIMAYE';

  @override
  String get copyrightType => 'COPYRIGHT AINA';

  @override
  String get allRightsReserved => 'Haki Zote Zimehifadhiwa';

  @override
  String get allRightsReservedDesc =>
      'Mwandishi anamiliki haki zote za kazi hii. Hakuna sehemu yake inayoweza kunakiliwa tena bila ruhusa.';

  @override
  String get publicDomain => 'Kikoa cha Umma';

  @override
  String get publicDomainDesc =>
      'Kazi hii haina vikwazo vya hakimiliki. Mtu yeyote anaweza kuitumia, kuirekebisha na kuisambaza.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (Sifa)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Wengine wanaweza kushiriki na kurekebisha kazi hii mradi tu watoe sifa ifaayo kwa mwandishi.';

  @override
  String get creativeCommonsNonCommercial =>
      'Creative Commons (Zisizo za Kibiashara)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Wengine wanaweza kushiriki na kurekebisha kazi hii kwa madhumuni yasiyo ya kibiashara pekee, kwa mkopo.';

  @override
  String get copyrightAccept =>
      'Nimesoma sheria za hakimiliki na ninakubali kwamba hadithi yangu ni ya asili.';

  @override
  String get aiRequirementWarning =>
      'Tafadhali weka Kichwa, Kitengo na angalau Herufi moja ya AI.';

  @override
  String get aiGenerating => 'AI anaandika utangulizi wa hadithi... 🤖';

  @override
  String get introCreated => 'Utangulizi umeundwa! ✨';

  @override
  String get aiNoResponse => 'AI haikuweza kujibu.';

  @override
  String get draftManagement => 'USIMAMIZI WA RASIMU';

  @override
  String get published => 'IMECHAPISHWA';

  @override
  String get completed => 'IMEKAMILIKA';

  @override
  String get storyCompletedMsg =>
      'Hadithi itatiwa alama kuwa IMEKWISHA.\nHii inaonyesha kuwa hadithi imekamilika na hakuna sura mpya zitakazokuja.\n\nHadithi itahamia kwenye kichupo cha \'Imekamilika\'.';

  @override
  String get storyContinuingMsg =>
      'Hadithi itatiwa alama kuwa INAENDELEA na kuhamishiwa kwenye kichupo cha \'Inaendelea\'.';

  @override
  String get completeStoryQuestion => 'Je, umekamilisha Hadithi?';

  @override
  String get continueStoryQuestion => 'Ungependa kuendelea Hadithi?';

  @override
  String get storyCompletedSuccess => 'Hadithi imekamilika! 🎉';

  @override
  String get storyReactivated => 'Hadithi imewashwa tena.';

  @override
  String get editStoryDetails => 'Hariri Maelezo ya Hadithi';

  @override
  String get isStoryPaidQuestion => 'Hadithi hii italipwa?';

  @override
  String get publishing => 'Inachapisha...';

  @override
  String get storyPublishedSuccess => 'Hadithi Imechapishwa!';

  @override
  String get chapterUpdated => 'Sura imesasishwa!';

  @override
  String get chapterAdded => 'Sura Imeongezwa';

  @override
  String get wordCountBonus => '🌟 Maneno 1000+! Alama ulizopata.';

  @override
  String get chapterDeleted => 'Sura imefutwa.';

  @override
  String get deleteStoryQuestion => 'FUTA HADITHI?';

  @override
  String get deleteStoryWarning =>
      'Kitendo hiki hakiwezi kutenduliwa.\n\n- Hadithi itafutwa kutoka kwa hifadhidata.\n- Sura zote zitafutwa.\n- Itaondolewa kwenye maktaba za wasomaji.\n\nJe, una uhakika?';

  @override
  String get yesDelete => 'Ndiyo, Futa';

  @override
  String get generalStats => 'TAKWIMU ZA JUMLA';

  @override
  String get totalWords => 'MANENO JUMLA';

  @override
  String get totalComments => 'JUMLA YA MAONI';

  @override
  String get totalLikes => 'JUMLA YA KUPENDA';

  @override
  String get readDuration => 'MUDA WA KUSOMA';

  @override
  String get chapterInteractionAnalysis => 'SURA YA UCHAMBUZI WA MAINGILIANO';

  @override
  String get mostRatedChapter => 'SURA INAYOPEWA ZAIDI';

  @override
  String get mostCommentedChapter => 'SURA INAYOTOLEWA SANA';

  @override
  String get scopeAnalysis => 'UCHAMBUZI WA UPEO';

  @override
  String get longestChapter => 'SURA NDEFU ZAIDI';

  @override
  String get shortestChapter => 'SURA FUPI';

  @override
  String get noData => 'Hakuna Data';

  @override
  String get noChaptersAdded => 'BADO HAKUNA SURA ILIYOONGEZWA.';

  @override
  String get scheduled => 'IMERATIWA';

  @override
  String get publishToAddChapters =>
      'CHAPISHA HADITHI KWANZA ILI KUONGEZA SURA.';

  @override
  String get writeNewChapter => 'ANDIKA SURA MPYA';

  @override
  String get untitledChapter => 'Sura Isiyo na Kichwa';

  @override
  String get editorLoadError => 'Hitilafu ya upakiaji wa kihariri';

  @override
  String get chapterUpper => 'SURA';

  @override
  String get aiWriterAssistant => '✨ Msaidizi wa Mwandishi wa AI';

  @override
  String get continueStory => 'Endelea Hadithi';

  @override
  String get aiContinueDesc => 'Huchambua sura zilizopita na kuendelea.';

  @override
  String get createDraftScene => 'Unda Rasimu / Onyesho';

  @override
  String get aiDraftDesc => 'Toa mada na wahusika, toa eneo.';

  @override
  String get fixGrammar => 'Rekebisha Sarufi na Mtiririko';

  @override
  String get aiFixDesc => 'Huhariri maandishi ya sasa.';

  @override
  String get sceneCreator => 'Muumbaji wa Scene';

  @override
  String get sceneTopic => 'Mada / Tukio la Eneo';

  @override
  String get sceneTopicHint => 'Kwa mfano: Ahmed anapata kifua kizee...';

  @override
  String get sceneCharacters => 'Wahusika katika Onyesho';

  @override
  String get sceneCharactersHint => 'Mfano: Ahmed, Ayse...';

  @override
  String get aiReadingHistory => 'Kusoma sura zilizopita na kuendelea... 📖';

  @override
  String get storyContinued => 'Hadithi iliendelea! ✨';

  @override
  String get turkish => 'Kituruki';

  @override
  String get english => 'Kiingereza';

  @override
  String get russian => 'Kirusi';

  @override
  String get german => 'Kijerumani';

  @override
  String get french => 'Kifaransa';

  @override
  String get spanish => 'Kihispania';

  @override
  String get italian => 'Kiitaliano';

  @override
  String get aiThinking => 'AI inafikiria... 🤖';

  @override
  String get added => 'Imeongezwa';

  @override
  String get aiResults => 'Matokeo ya AI';

  @override
  String get publishingOptions => 'Chaguzi za Uchapishaji';

  @override
  String get publishNow => 'Chapisha Sasa';

  @override
  String get publishNowDesc => 'Sura inaonekana mara moja.';

  @override
  String get schedulePublish => 'Ratiba Chapisha';

  @override
  String get schedulePublishDesc => 'Tembeza ili kuchagua tarehe na saa.';

  @override
  String get selectDate => 'Chagua Tarehe';

  @override
  String get deleteChapter => 'Futa Sura';

  @override
  String get deleteChapterConfirm => 'Je, una uhakika unataka kufuta sura hii?';

  @override
  String get draftSaved => 'Rasimu imehifadhiwa.';

  @override
  String get editChapter => 'Hariri Sura';

  @override
  String get newChapter => 'Sura Mpya';

  @override
  String get chapterTitleLabel => 'Kichwa cha Sura';

  @override
  String wordCount(int count) {
    return '$count Maneno';
  }

  @override
  String get attention => 'TAZAMA!';

  @override
  String get seederWarning =>
      'Hii itaongeza watumiaji 50 na mamia ya hadithi kwenye hifadhidata. Ungependa kuendelea?';

  @override
  String get seederSuccess => 'Data ya jaribio imeundwa!';

  @override
  String get fixingData => 'Inarekebisha data... Tafadhali subiri.';

  @override
  String get dataFixed => 'Data imerekebishwa! Unaweza kutafuta sasa.';

  @override
  String get logoUpdated => 'NEMBO IMESASISHA!';

  @override
  String get logoReset => 'WEKA UPYA ILI NEMBO CHAGUO-MSINGI.';

  @override
  String get paymentSuccess => 'MALIPO YAMEFANIKIWA.';

  @override
  String get requestRejected => 'OMBI LIMEKATAA';

  @override
  String get userVerified => 'MTUMIAJI AMETHIBITISHWA! TICK YA BLUU IMEPEWA.';

  @override
  String get featuredLimitError =>
      'UNAWEZA KUONGEZA VITABU 5 TU ILI KUONYESHA.';

  @override
  String get addedToFeatured => 'KITABU KIMEONGEZWA ILI KUONYESHA!';

  @override
  String get removedFromFeatured => 'KITABU KIMEONDOLEWA KWENYE ONYESHO!';

  @override
  String get addNewPackage => 'ONGEZA KIFURUSHI KIPYA';

  @override
  String get editPackage => 'BADILISHA KIFURUSHI';

  @override
  String get coinAmountHint => 'KIASI CHA SARAFU (EX: 100)';

  @override
  String get priceHint => 'BEI (TL) (EX: 39.99)';

  @override
  String get deleteConfirmation => 'Futa Uthibitishaji';

  @override
  String get packageDeleteWarning => 'KIFURUSHI HIKI KITAONDOLEWA DUKANI.';

  @override
  String get adminPanel => 'JOPO LA ADMIN';

  @override
  String get dashboard => 'DASHBODI';

  @override
  String get sales => 'MAUZO';

  @override
  String get payments => 'MALIPO';

  @override
  String get approvals => 'VIBALI';

  @override
  String get store => 'DUKA';

  @override
  String get showcase => 'MAONYESHO';

  @override
  String get settings => 'MIPANGILIO';

  @override
  String get generalStatus => 'HALI YA JUMLA';

  @override
  String get totalRevenue => 'JUMLA YA MAPATO';

  @override
  String get totalExpense => 'GHARAMA JUMLA';

  @override
  String get netProfit => 'FAIDA HALISI';

  @override
  String get totalSales => 'MAUZO JUMLA';

  @override
  String get paidRequests => 'MAOMBI YANAYOLIPWA';

  @override
  String get databaseTools => 'VYOMBO VYA HABARI';

  @override
  String get createTestData => 'TUNZA DATA YA JARIBIO (WATUMIAJI 50)';

  @override
  String get fixData => 'REKEBISHA DATA ILIYOPO (Ongeza Maneno Muhimu)';

  @override
  String get searchNameOrEmail => 'TAFUTA JINA AU BARUA PEPE';

  @override
  String get noRecordFound => 'HAKUNA REKODI ILIYOPATIKANA.';

  @override
  String get noRequests => 'HAKUNA RUFAA.';

  @override
  String get noPendingRequests => 'HAKUNA RUFAA ZINAZOSUBIRI.';

  @override
  String get noEmail => 'HAKUNA BARUA PEPE';

  @override
  String get noPackagesAdd => 'HAKUNA VIFURUSHI. ONGEZA (+)';

  @override
  String get codexCoin => 'CODEX COIN';

  @override
  String get searchBookTitle => 'TAFUTA KICHWA CHA KITABU...';

  @override
  String get bookNotFound => 'KITABU HAIJAPATIKANA.';

  @override
  String showcaseNumber(int number) {
    return 'Nambari ya Onyesho: $number';
  }

  @override
  String get addToShowcase => 'ONGEZA KWA KUONYESHA';

  @override
  String get full5of5 => 'KAMILI (5/5)';

  @override
  String get appearanceLogo => 'INAVYOONEKANA NA NEMBO';

  @override
  String get currentLogo => 'NEMBO YA SASA';

  @override
  String get uploadLogo => 'PAKIA NEMBO';

  @override
  String get resetToDefault => 'WEKA UPYA ILI HIFADHIHI';

  @override
  String logoSize(int size) {
    return 'UKUBWA WA NEMBO: ${size}px';
  }

  @override
  String get themeColors => 'RANGI ZA MADA';

  @override
  String get primaryColor => 'Rangi ya Msingi';

  @override
  String get backgroundColor => 'RANGI YA USULI';

  @override
  String get pickColor => 'Chagua Rangi';

  @override
  String get editorsChoice => 'CHAGUO LA MHARIRI';

  @override
  String get readNow => 'SOMA SASA';

  @override
  String get storiesOfTheDay => 'HADITHI ZA SIKU 📅';

  @override
  String get completedStoriesSection => 'HADITHI ZILIZOKAMILIKA ✅';

  @override
  String get codexPicks => 'CODEX PICKS ✨';

  @override
  String get immersiveStories => 'HADITHI ZA KUZINGATIA 😲';

  @override
  String get codexOriginals => 'CODEX ASILI';

  @override
  String get popularTrend => 'MAARUFU NA INAYOTENDELEA';

  @override
  String get browseCategories => 'ANGALIA AINA';

  @override
  String get homeTab => 'Nyumbani';

  @override
  String get exploreTab => 'GUNDUA';

  @override
  String get writeTab => 'Andika';

  @override
  String get libraryTab => 'MAKTABA';

  @override
  String get profileTab => 'WASIFU';

  @override
  String get codexAiEnabled => 'CODEX AI IMEWASHWA';

  @override
  String get aiRequirementTitle => '💡 Mahitaji ya Mfumo';

  @override
  String get aiRequirementBody =>
      'Codex AI ni akili ya utendaji wa juu ambayo inaruhusu mwingiliano wa wakati halisi na wahusika wa hadithi. Kwa matumizi bora, tunapendekeza specs zifuatazo:';

  @override
  String get aiWarningRisk =>
      '⚠️ Onyo: Vifaa vilivyo chini ya mahitaji vinaweza kukumbwa na hitilafu au ajali zisizotarajiwa.';

  @override
  String get aiMinRam => '• Kiwango cha chini cha 4GB RAM (6GB+ inapendekezwa)';

  @override
  String get aiGpuRequired => '• GPU yenye usaidizi wa OpenCL';

  @override
  String get startAiChat => 'Anzisha Gumzo la AI';

  @override
  String get writersOfWeek => 'WAANDISHI WA WIKI';

  @override
  String get mostActive => 'INAENDELEA ZAIDI';

  @override
  String get continueReading => 'ENDELEA KUSOMA';

  @override
  String get whereYouLeftOff => 'Mahali Ulipoachia';

  @override
  String get noStories => 'Hakuna hadithi bado.';

  @override
  String get writersFlow => 'Mtiririko wa Waandishi';

  @override
  String get storyDownloading => 'Inapakua Hadithi...';

  @override
  String get downloadComplete => 'Upakuaji umekamilika!';

  @override
  String get deleteConfirmationTitle => 'Ungependa kufuta?';

  @override
  String get deleteConfirmationBody =>
      'Hadithi hii itafutwa kutoka kwa kifaa chako.';

  @override
  String get downloadsDeleted => 'Vipakuliwa Vimefutwa.';

  @override
  String get addedToLibrary => 'Imeongezwa kwenye Maktaba!';

  @override
  String get removedFromLibrary => 'Imeondolewa kwenye Maktaba.';

  @override
  String get offlineWarning => 'Hakuna mtandao na hadithi haijapakuliwa.';

  @override
  String get offlineSelectChapter =>
      'Hali ya Nje ya Mtandao: Tafadhali chagua sura.';

  @override
  String get noChapters => 'Bado hakuna sura.';

  @override
  String get chapter => 'Sura';

  @override
  String get chapters => 'Sura';

  @override
  String get chapterNotDownloaded => 'Sura hii haijapakuliwa!';

  @override
  String get lockedChapter => 'Sura Iliyofungwa';

  @override
  String get lockedContentWarning =>
      'Haya ni maudhui ya Kodeksi Asilia. Lazima ufungue ili kusoma.';

  @override
  String get unlock => 'Fungua';

  @override
  String get unlockCost => 'Gharama: 5 sarafu';

  @override
  String get chapterUnlockedEnjoy => 'Sura Imefunguliwa! Furahia.';

  @override
  String get insufficientCoins => 'Sarafu zisizotosha';

  @override
  String get insufficientCoinsBody => 'Huna usawa wa kutosha. Nenda dukani?';

  @override
  String get goToStore => 'Nenda kwenye Hifadhi';

  @override
  String get tipSent => 'Kidokezo Kimetumwa!';

  @override
  String get supportAuthor => 'Mwandishi wa Msaada';

  @override
  String get supportAuthorBody =>
      'Ikiwa ulipenda hadithi hii, unaweza kutuma Sarafu ili kusaidia mwandishi.';

  @override
  String get likes => 'Anapenda';

  @override
  String get comments => 'Maoni';

  @override
  String get views => 'maoni';

  @override
  String get readingTime => 'dk kusoma';

  @override
  String get offlineMode => 'Hali ya Nje ya Mtandao';

  @override
  String get storyDownloadedOfflineMsg =>
      'Hadithi hii imepakuliwa. Unaweza kuanza kusoma.';

  @override
  String get deleteOfflineData => 'Futa Hadithi (Data ya Nje ya Mtandao)';

  @override
  String get noInternetOrStoryNotFound =>
      'Hakuna mtandao au hadithi haijapatikana.';

  @override
  String get author => 'Mwandishi';

  @override
  String get noSummary => 'Hakuna muhtasari.';

  @override
  String get summary => 'Muhtasari';

  @override
  String get characters => 'Mashujaa';

  @override
  String get adultWarning => 'MTU MZIMA (18+)';

  @override
  String get general => 'Mkuu';

  @override
  String get copyrightUnknown => 'Hakimiliki Haijulikani';

  @override
  String get startReading => 'Anza Kusoma';

  @override
  String get youMayAlsoLike => 'Unaweza Pia Kupenda';

  @override
  String get cost5Coins => 'Gharama: 5 sarafu';

  @override
  String get chapterUnlockedMsg => 'Sura Imefunguliwa! Furahia.';

  @override
  String get tipSentMsg => 'Kidokezo Kimetumwa!';

  @override
  String get downloadCompleteMsg => 'Upakuaji umekamilika!';

  @override
  String get insufficientBalance => 'USAWA WA KUTOTOSHA';

  @override
  String get tipSentSuccess => 'KIDOKEZO KIMETUMA! 🎉';

  @override
  String get chapterLockedTitle => 'Sura Imefungwa';

  @override
  String get chapterLockedDesc =>
      'Lazima ufungue sura hii ya Codex Original ili kusoma.';

  @override
  String get unlockWith5Coins => 'Fungua na Sarafu 5';

  @override
  String get addInlineComment => 'Ongeza Maoni ya Ndani';

  @override
  String get commentedText => 'Maandishi ya Maoni:';

  @override
  String get yourComment => 'Maoni yako:';

  @override
  String get writeYourOpinion => 'Andika maoni yako...';

  @override
  String get saveComment => 'Hifadhi Maoni';

  @override
  String get inlineCommentSaved => 'Maoni ya ndani yamehifadhiwa!';

  @override
  String get chapterComments => 'Maoni ya Sura';

  @override
  String get inlineComments => 'Maoni ya Ndani';

  @override
  String get beFirstToComment => 'Kuwa wa kwanza kutoa maoni!';

  @override
  String get noInlineComments =>
      'Bado hakuna maoni ya ndani. Chagua maandishi ili kuongeza moja!';

  @override
  String get writeChapterComment => 'Andika maoni yako...';

  @override
  String get commentSent => 'Maoni yametumwa!';

  @override
  String get appearanceSettings => 'Mipangilio ya Mwonekano';

  @override
  String get theme => 'Mandhari';

  @override
  String get dayTheme => 'Siku';

  @override
  String get sepiaTheme => 'Sepia';

  @override
  String get nightTheme => 'Usiku';

  @override
  String get fontSize => 'Ukubwa wa herufi';

  @override
  String get fontType => 'Aina ya Fonti';

  @override
  String get defaultFont => 'Chaguomsingi';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Nafasi moja';

  @override
  String get supportWriterTitle => 'MWANDISHI MSAADA 🎁';

  @override
  String get supportWriterDesc => 'Tuma sarafu kumshukuru mwandishi.';

  @override
  String get editProfile => 'BADILISHA WASIFU';

  @override
  String get setProfilePic => 'Weka Picha ya Wasifu';

  @override
  String get setCoverPic => 'Weka Picha ya Jalada';

  @override
  String get usernameError =>
      'Jina la mtumiaji lazima liwe na angalau vibambo 4 na hakuna nafasi.';

  @override
  String get basicInfo => 'TAARIFA ZA MSINGI';

  @override
  String get displayName => 'ONYESHA JINA';

  @override
  String get usernameLabel => 'USERNAME';

  @override
  String get bioLabel => 'WASIFU';

  @override
  String get details => 'MAELEZO';

  @override
  String get location => 'MAHALI';

  @override
  String get birthDateLabel => 'TAREHE YA KUZALIWA (DD-MM-YYYY)';

  @override
  String get writingStyle => 'Mtindo wa Kuandika';

  @override
  String get website => 'TOVUTI';

  @override
  String get favGenre => 'Aina unayoipenda';

  @override
  String get updateFullStory => 'Sasisha Hadithi Kamili';

  @override
  String get updated => 'Imesasishwa!';

  @override
  String get writerWallet => 'Mkoba wa Mwandishi 💰';

  @override
  String get pleaseLogin => 'Tafadhali ingia.';

  @override
  String get walletNotFound => 'Data ya Wallet haijapatikana.';

  @override
  String get activateWallet => 'Washa Wallet';

  @override
  String get totalEarnings => 'Jumla ya Mapato';

  @override
  String get earned => 'Imepatikana';

  @override
  String get commission => 'Tume';

  @override
  String get net => 'wavu';

  @override
  String get withdrawMoney => 'Toa Pesa';

  @override
  String get lastTransactions => 'Miamala ya Mwisho';

  @override
  String get noTransactions => 'Bado hakuna miamala.';

  @override
  String get boughtChapter => 'alinunua sura';

  @override
  String get withdrawalRequest => 'Ombi la Kujiondoa';

  @override
  String withdrawableAmount(double amount) {
    return 'Inaweza kutolewa: $amount ₺';
  }

  @override
  String get fullName => 'Jina Kamili';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Kiasi (TL)';

  @override
  String get submitRequest => 'Wasilisha Ombi';

  @override
  String get requestReceived => 'Ombi la kujiondoa limepokelewa!';

  @override
  String get newFollower => 'Mfuasi Mpya 🎉';

  @override
  String get startedFollowingYou => 'akaanza kukufuata!';

  @override
  String get unfollow => 'FUATA';

  @override
  String get follow => 'Fuata';

  @override
  String get weeklyRank => 'CHEO CHA WIKI';

  @override
  String youAreRanked(int rank) {
    return 'UMEWEKWA CHEO #$rank';
  }

  @override
  String get readingStats => 'TAKWIMU ZA KUSOMA';

  @override
  String get words => 'MANENO';

  @override
  String get books => 'VITABU';

  @override
  String get points => 'HOJA';

  @override
  String get streak => 'STREAK';

  @override
  String get badgeCollection => 'UKUSANYAJI WA BEJI';

  @override
  String get favGenres => 'AINA UPENDO';

  @override
  String get viewTable => 'TAZAMA JEDWALI';

  @override
  String get stories => 'HADITHI';

  @override
  String get boards => 'BODI';

  @override
  String get achievements => 'MAFANIKIO';

  @override
  String get about => 'KUHUSU';

  @override
  String get addNewPhoto => 'ONGEZA PICHA MPYA';

  @override
  String get uploading => 'Inapakia...';

  @override
  String get boardEmpty => 'BODI TUPU';

  @override
  String get sharePhoto => 'SHIRIKI PICHA';

  @override
  String get writeDescription => 'Andika maelezo...';

  @override
  String get fastUploadStarted => 'Upakiaji wa haraka umeanza...';

  @override
  String get success => 'MAFANIKIO!';

  @override
  String get deletePhotoWarning =>
      'Picha hii itafutwa kabisa kwenye ubao wako.';

  @override
  String get photoDeleted => 'Picha imefutwa.';

  @override
  String get wordHunter => 'MWINDA WA NENO';

  @override
  String get chapterBeast => 'SURA YA MNYAMA';

  @override
  String get masterWriter => 'MWANDISHI MKUU';

  @override
  String get wordWizard => 'NENO MCHAWI';

  @override
  String get commentator => 'MTOA MAONI';

  @override
  String get critic => 'CRITIC';

  @override
  String get phenomenon => 'UZUSHI';

  @override
  String get explorer => 'MPEKUZI';

  @override
  String get streakCatcher => 'Mshikaji wa STREAK';

  @override
  String get librarian => 'MTABIRI';

  @override
  String noStoriesInCat(String category) {
    return 'Hakuna hadithi katika \'$category\'.';
  }

  @override
  String get messages => 'Ujumbe';

  @override
  String get noMessagesYet => 'Bado hakuna ujumbe.';

  @override
  String get searchUser => 'Tafuta mtumiaji...';

  @override
  String get userNotFound => 'Mtumiaji hajapatikana';

  @override
  String get noChatHistory => 'Hakuna historia. Sema hello! 👋';

  @override
  String get photoMessage => '📷 Picha';

  @override
  String get writeMessage => 'Andika ujumbe...';

  @override
  String get rooms => 'Vyumba';

  @override
  String get pinnedMessages => 'Ujumbe Uliobandikwa';

  @override
  String slowModeHint(int count) {
    return 'Hali ya polepole inatumika (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Ujumbe katika $roomName...';
  }

  @override
  String get searchMessagesHint => 'Tafuta katika ujumbe...';

  @override
  String get channelType => 'Aina ya Kituo';

  @override
  String get generalChannel => 'Jumla (Kila mtu anaweza kuchapisha)';

  @override
  String get announcementChannel => 'Idhaa ya Tangazo';

  @override
  String get onlyAdminsCanPost => 'Wasimamizi pekee ndio wanaoweza kuchapisha.';

  @override
  String get channelName => 'Jina la Kituo';

  @override
  String get readingBuddy => 'Kusoma Rafiki';

  @override
  String get matchModeClosed => 'Hali ya Kulingana Imefungwa';

  @override
  String get matchModeDesc =>
      'Washa mfumo wa mechi ili kukutana na watu wanaosoma vitabu sawa na wewe.\n\nPicha na mambo yanayokuvutia yatatumika kama kadi yako.';

  @override
  String get startMatching => 'Anza Kulinganisha';

  @override
  String get whoAreYouLookingFor => 'Unamtafuta nani?';

  @override
  String get everyone => 'Kila mtu';

  @override
  String get matchFound => '🔥 MECHI IMEPATIKANA!';

  @override
  String matchedWith(String name) {
    return 'Ulilingana na $name!';
  }

  @override
  String get startChattingDesc =>
      'Unaweza kuanza kupiga gumzo kwenye skrini ya Messages.';

  @override
  String get keepSwiping => 'Endelea Kutelezesha kidole';

  @override
  String get writeMessageBtn => 'Andika Ujumbe';

  @override
  String get noOneLeft => 'Hakuna mechi zilizosalia kwa sasa.';

  @override
  String noOneInCat(String category) {
    return 'Hakuna aliyepatikana katika $category.';
  }

  @override
  String get resetHistoryRetry => 'Weka Upya Historia na Ujaribu Tena';

  @override
  String get sameBookReason => 'Kusoma Kitabu Kimoja 📖';

  @override
  String get commonInterestsReason => 'Maslahi ya Kawaida 🎭';

  @override
  String get discoverNewReason => 'Gundua Mtu Mpya 👋';

  @override
  String get myLibrary => 'MAKTABA YANGU';

  @override
  String get downloads => 'PAKUA';

  @override
  String get libraryEmpty => 'Maktaba ni tupu.\nOngeza hadithi kutoka Gundua!';

  @override
  String get downloadsEmpty =>
      'Hakuna vipakuliwa.\nUnaweza kupakua kutoka kwa maelezo ya hadithi.';

  @override
  String get deletingAllNotifications => 'Inafuta arifa zote...';

  @override
  String get noNotificationsToDelete => 'Hakuna arifa za kufuta.';

  @override
  String notificationsDeletedSuccess(int count) {
    return 'Arifa $count zimefutwa.';
  }

  @override
  String deleteError(String error) {
    return 'Hitilafu katika kufuta: $error';
  }

  @override
  String get notifications => 'Arifa';

  @override
  String get deleteAllConfirm => 'Futa Zote';

  @override
  String get deleteAllWarning => 'Arifa zote zitafutwa. Je, una uhakika?';

  @override
  String get profileInfoMissing =>
      'Maelezo ya wasifu hayapo. Hitilafu ya usajili wa arifa.';

  @override
  String get noNotifications => 'Bado hakuna arifa.';

  @override
  String get newChapterPrefix => 'Sura Mpya:';

  @override
  String get newInlineCommentTitle => 'Maoni Mapya ya Ndani 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name alitoa maoni kuhusu chaguo lako.';
  }

  @override
  String get deleteAccountWarning =>
      'Ukiingia ndani ya siku 30, unaweza kurejesha akaunti yako.\nBaada ya siku 30, data yote ITAFUTWA KABISA.';

  @override
  String get continueBtn => 'ENDELEA';

  @override
  String get securityCheck => 'ANGALIA USALAMA';

  @override
  String get enterPasswordConfirm =>
      'Tafadhali weka nenosiri ili kuthibitisha.';

  @override
  String get verificationRequest => 'OMBI LA UTHIBITISHO';

  @override
  String get verificationRequestDesc =>
      'Je, unathibitisha kuwa akaunti yako ni halisi na inajulikana?\n\nOmbi litaundwa katika Paneli ya Msimamizi.';

  @override
  String get submitApplication => 'WASILISHA MAOMBI';

  @override
  String get applicationSent => 'Ombi limetumwa kwa mafanikio!';

  @override
  String get verifiedAccount => 'AKAUNTI ILIYOTHIBITISHWA';

  @override
  String get applicationUnderReview => 'MAOMBI YANAYOANGALIWA';

  @override
  String get requestVerification => 'OMBA UTHIBITISHO';

  @override
  String get account => 'AKAUNTI';

  @override
  String get logout => 'ONDOKA';

  @override
  String get codexStore => 'Duka la Codex 💎';

  @override
  String get webPaymentNotSupported => 'Malipo ya Wavuti hayatumiki';

  @override
  String get useMobileForCoins =>
      'Tafadhali tumia programu yetu ya simu kununua sarafu au kutazama matangazo.';

  @override
  String get paymentFailed => 'Malipo yameshindwa.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Mafanikio! $amount Sarafu zimepakiwa.';
  }

  @override
  String get freeCoin => 'Sarafu ya Bure';

  @override
  String get watchAdEarnCoin => 'Tazama Tangazo, Pata Sarafu 1!';

  @override
  String get watch => 'TAZAMA';

  @override
  String get googlePlayPackages => 'Vifurushi vya Google Play';

  @override
  String get appStorePackages => 'Vifurushi vya Duka la Programu';

  @override
  String get productNotFound => 'Bidhaa haijapatikana.';

  @override
  String get storeConnectionFailed => 'Muunganisho wa duka umeshindwa.';

  @override
  String get leaderboard => 'Ubao wa wanaoongoza 🏆';

  @override
  String get metricWord => 'Neno';

  @override
  String get metricRating => 'Ukadiriaji';

  @override
  String get metricFollower => 'Mfuasi';

  @override
  String shareImageText(String url) {
    return 'Angalia hii kwenye programu ya Codex: $url';
  }

  @override
  String get ended => 'ILIPOISHIA';

  @override
  String get continueReadingBtn => 'Endelea Kusoma';

  @override
  String get newMatchGreeting => 'Ni Mechi! Sema Hujambo 👋';

  @override
  String get ongoing => 'Inaendelea';

  @override
  String get newStory => 'Hadithi Mpya';

  @override
  String get categorySelectLabel => 'Uteuzi wa Kategoria';

  @override
  String get youngAdult => 'Vijana Wazima';

  @override
  String get newAdult => 'Mtu mzima Mpya';

  @override
  String get adult => 'Mtu mzima';

  @override
  String get createStoryTitle => 'Unda Hadithi';

  @override
  String get createButton => 'Unda';

  @override
  String get coverSelect => 'Chagua Jalada';

  @override
  String get pickCategory => 'Chagua Kitengo';

  @override
  String get addCharacterLabel => 'Ongeza Tabia';

  @override
  String get targetAudienceLabel => 'Watazamaji Walengwa';

  @override
  String get descriptionIntroLabel => 'Utangulizi / Maelezo';

  @override
  String get aiIntroButton => 'Andika Utangulizi na AI';

  @override
  String get introHint => 'Tambulisha hadithi yako kwa ufupi...';

  @override
  String get addTagLabel => 'Ongeza Lebo';

  @override
  String get copyrightsLabel => 'Hakimiliki';

  @override
  String get copyrightTypeLabel => 'Aina ya Hakimiliki';

  @override
  String get copyrightAcceptLabel => 'Ninakubali hakimiliki na sheria.';

  @override
  String get searchHint => 'Tafuta kitabu, mada au tagi...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Tafuta katika $categoryName...';
  }

  @override
  String get works => 'Inafanya kazi';

  @override
  String get woman => 'Mwanamke';

  @override
  String get man => 'Mwanaume';

  @override
  String get startChatting => 'Anza Kupiga Soga';

  @override
  String get matchScreenTitle => 'Skrini ya Kulinganisha';

  @override
  String get filter => 'Chuja';

  @override
  String get noMatchesLeft => 'Hakuna Ulinganifu Uliosalia';

  @override
  String noMatchesFilter(String gender) {
    return 'Hakuna zinazolingana katika $gender';
  }

  @override
  String get resetHistory => 'Weka Upya Historia';

  @override
  String get notSpecified => 'Haijabainishwa';

  @override
  String get catAction => 'Kitendo';

  @override
  String get catSciFi => 'Sayansi-Fi';

  @override
  String get catDystopia => 'Dystopian';

  @override
  String get catFantasy => 'Ndoto';

  @override
  String get catTeen => 'Fiction ya Vijana';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Msisimko';

  @override
  String get catMystery => 'Siri';

  @override
  String get catHorror => 'Hofu';

  @override
  String get catWerewolf => 'Werewolf';

  @override
  String get catNonFiction => 'Isiyo ya Kutunga';

  @override
  String get catHumor => 'Ucheshi';

  @override
  String get catParanormal => 'isiyo ya kawaida';

  @override
  String get catRomance => 'Mahaba';

  @override
  String get catSpiritual => 'Kiroho';

  @override
  String get catPoetry => 'Ushairi';

  @override
  String get catHistorical => 'Hadithi za Kihistoria';

  @override
  String get catVampire => 'Vampire';

  @override
  String get catLiterary => 'Fasihi Fiction';

  @override
  String get catFanfic => 'Fanfic';

  @override
  String get catDrama => 'Drama';

  @override
  String get catFuturistic => 'Futuristic';

  @override
  String get catClassics => 'Classics';

  @override
  String get catBiography => 'Wasifu';

  @override
  String get catPhilosophy => 'Falsafa';

  @override
  String get catNovella => 'novela';

  @override
  String get cantStopReading => 'Siwezi Kuacha Kusoma';

  @override
  String get home => 'Nyumbani';

  @override
  String get explore => 'Chunguza';

  @override
  String get write => 'Andika';

  @override
  String get library => 'Maktaba';

  @override
  String get profile => 'Wasifu';

  @override
  String get writersOfTheWeek => 'Waandishi wa Wiki';

  @override
  String get downloaded => 'Imepakuliwa';

  @override
  String get emptyLibrary => 'Maktaba tupu. Ongeza hadithi mpya kutoka Gundua.';

  @override
  String get emptyDownloads => 'Bado hakuna hadithi zilizopakuliwa.';

  @override
  String get sendTip => 'Tuma Kidokezo';

  @override
  String get profileTitle => 'Wasifu';

  @override
  String get followers => 'wafuasi';

  @override
  String get following => 'Kufuatia';

  @override
  String get readingLists => 'MAKUSANYIKO';

  @override
  String get aboutMe => 'Kuhusu Mimi';

  @override
  String get joined => 'Imejiunga';

  @override
  String get logOut => 'ONDOKA';

  @override
  String get deleteAccount => 'Futa Akaunti';

  @override
  String get noWorksYet => 'Bado hakuna kazi zilizoshirikiwa.';

  @override
  String get noReadingLists => 'Bado hakuna orodha za kusoma zilizoundwa.';

  @override
  String get editProfileTitle => 'Badilisha Wasifu';

  @override
  String get changeProfilePhoto => 'Badilisha Picha ya Wasifu';

  @override
  String get changeCoverPhoto => 'Badilisha Picha ya Jalada';

  @override
  String get enterUsername => 'Ingiza jina la mtumiaji';

  @override
  String get bioHint => 'Jieleze kwa ufupi...';

  @override
  String get websiteHint => 'Tovuti au kiungo cha mitandao ya kijamii';

  @override
  String get locationHint => 'Jiji, Nchi';

  @override
  String get saveChanges => 'Hifadhi Mabadiliko';

  @override
  String get profileUpdated => 'Wasifu umesasishwa!';

  @override
  String get uploadingImage => 'Inapakia picha...';

  @override
  String get imageUploadError => 'Hitilafu katika kupakia picha.';

  @override
  String get enterValidUrl => 'Tafadhali weka URL halali.';

  @override
  String get createdBoards => 'Bodi Zilizoundwa';

  @override
  String get earnedBadges => 'Beji zilizopatikana';

  @override
  String get totalPoints => 'Jumla ya Alama';

  @override
  String get userBio => 'Wasifu wa Mtumiaji';

  @override
  String get noBadgesYet => 'Bado hakuna beji zilizopatikana.';

  @override
  String get supportButton => 'Msaada';

  @override
  String get sendGift => 'Tuma Zawadi';

  @override
  String get gift => 'Zawadi';

  @override
  String get supportConfirmTitle => 'Mwandishi wa Msaada';

  @override
  String get supportConfirmMsg =>
      'Je, ungependa kutuma Sarafu ili kuunga mkono hadithi hii?';

  @override
  String get giftSentThanks => 'Asante kwa usaidizi wako! 🎁';

  @override
  String get onlineStatus => 'Mtandaoni';

  @override
  String get offlineStatus => 'Nje ya mtandao';

  @override
  String get typingStatus => 'Inaandika...';

  @override
  String lastSeen(String time) {
    return 'Mara ya mwisho kuonekana: $time';
  }

  @override
  String get typeSomething => 'Andika kitu...';

  @override
  String get deleteChatTitle => 'Futa Gumzo';

  @override
  String get deleteChatConfirm =>
      'Gumzo hili litafutwa kabisa. Je, una uhakika?';

  @override
  String get blockUserTitle => 'Zuia Mtumiaji';

  @override
  String get blockUserConfirm =>
      'Je, una uhakika unataka kumzuia mtumiaji huyu?';

  @override
  String get muteNotifications => 'Nyamazisha Arifa';

  @override
  String get unmuteNotifications => 'Rejesha arifa';

  @override
  String get yesterday => 'Jana';

  @override
  String get audioMessage => 'Ujumbe wa Sauti';

  @override
  String get videoMessage => 'video';

  @override
  String get fileMessage => 'Faili';

  @override
  String get markAllRead => 'Weka alama zote kama zimesomwa';

  @override
  String get clearAll => 'Futa Zote';

  @override
  String get notificationSettings => 'Mipangilio ya Arifa';

  @override
  String newFollowerNotif(String name) {
    return '$name alianza kukufuata.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name alipenda hadithi yako: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name alitoa maoni kuhusu hadithi yako.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Sura Mpya';
  }

  @override
  String get systemMessage => 'Ujumbe wa Mfumo';

  @override
  String get earlier => 'Mapema';

  @override
  String get newNotif => 'Mpya';

  @override
  String get monthlyRank => 'Cheo cha Mwezi';

  @override
  String get allTimeRank => 'Wakati Wote';

  @override
  String get topWriters => 'Waandishi wa Juu';

  @override
  String get topReaders => 'Wasomaji wa Juu';

  @override
  String get rankColumn => 'Cheo';

  @override
  String get scoreColumn => 'Alama';

  @override
  String get userColumn => 'Mtumiaji';

  @override
  String get retention => 'Uhifadhi';

  @override
  String get audience => 'Hadhira';

  @override
  String get avgReadingTime => 'Wastani. Wakati wa Kusoma';

  @override
  String get readerRetention => 'Uhifadhi wa Msomaji';

  @override
  String get ageGroups => 'Vikundi vya Umri';

  @override
  String get dailyReadsTitle => 'Masomo ya Kila Siku (Siku 14 Zilizopita)';

  @override
  String get noDailyData => 'Bado hakuna data ya kila siku.';

  @override
  String get dailyDataDesc =>
      'Utaona grafu inayotegemea tarehe hapa kadiri usomaji unavyoanza.';

  @override
  String get noReadingData => 'Bado hakuna data ya kusoma.';

  @override
  String get readingDataDesc => 'Grafu itaonekana wasomaji wanaposoma sura.';

  @override
  String get realReadingStats => 'Takwimu halisi za kusoma kwa sura';

  @override
  String get noAudienceData => 'Hakuna data ya kutosha ya hadhira.';

  @override
  String get audienceDataDesc =>
      'Data itaonekana kadiri hadhira inavyoongezeka.';

  @override
  String get writerSubscription => 'Usajili wa Mwandishi';

  @override
  String get subscribe => 'SUBSCRIBE';

  @override
  String get subscribed => 'Umejisajili';

  @override
  String subscriptionInfo(int amount) {
    return 'Usajili: $amount Sarafu / Mwezi';
  }

  @override
  String get subscribeConfirm => 'Je, ungependa kujiandikisha?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Saidia mwandishi $name kwa kujisajili kila mwezi.\n\nGharama: $name Sarafu';
  }

  @override
  String get insufficientCoinsSub => 'Mizani isiyotosha. Nenda dukani?';

  @override
  String get subscriptionSuccess => 'Umefaulu Kujisajili!';

  @override
  String get subscriptionRevenue => 'Kufaidika na faida ya mapato';

  @override
  String get shareQuote => 'Shiriki Nukuu';

  @override
  String get shareAsImage => 'Shiriki kama Picha';

  @override
  String get shareOnInstagram => 'Shiriki';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Nukuu kutoka kwa $storyTitle...';
  }

  @override
  String get codexOriginal => 'CODEX ORIGINAL';

  @override
  String get subscriptionApply => 'Ombi la Mwandishi wa Msajili';

  @override
  String get subscriptionActive => 'Usajili Unatumika';

  @override
  String get subscriptionPending => 'Ombi la Usajili Linasubiri';

  @override
  String get subscriptionDialogTitle => 'MAOMBI YA KUJIANDIKISHA';

  @override
  String get subscriptionRequirementMsg =>
      'Ili kupata mapato na usajili wazi, lazima ukute:';

  @override
  String get subscriptionRequirement1 => 'Chapisha angalau kitabu 1';

  @override
  String get subscriptionRequirement2 => '10,000 jumla ya kusoma';

  @override
  String get verificationRequirement3 => 'Wafuasi 1,000';

  @override
  String get verificationRequirementMsg =>
      'Kwa Beji Iliyothibitishwa (Tiki ya Bluu), lazima ukutane na:';

  @override
  String get verificationApply => 'Maombi ya Uthibitishaji wa Akaunti';

  @override
  String get verificationPending => 'Ombi la Uthibitishaji Linasubiri';

  @override
  String get verificationActive => 'Akaunti Iliyothibitishwa';

  @override
  String get sendApplication => 'WASILISHA MAOMBI';

  @override
  String get cleanupFeatured => 'SAFISHA MAINGILIO BATILI';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Imesafisha $count maingizo batili.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Jisajili kwa $name!';
  }

  @override
  String get subscribeBenefit =>
      'Fikia maudhui ya kipekee na usaidie mwandishi wako.';

  @override
  String get startSubscription => 'ANZA KUJIANDIKISHA';

  @override
  String get searchPlaceholder => 'Tafuta kitabu au mwandishi...';

  @override
  String get noResultsFound => 'Hakuna matokeo yaliyopatikana';

  @override
  String get offlineSyncError =>
      'Usawazishaji wa data ya nje ya mtandao umeshindwa.';

  @override
  String get minWithdrawLimit => 'Kikomo cha chini cha uondoaji';

  @override
  String get minWithdrawLimitShort => 'Dak. Ondoa';

  @override
  String get insufficientLimit => 'Kikomo kisichotosha';

  @override
  String get giftAndSales => 'Zawadi na Mauzo ya Sura';

  @override
  String get subscriptionEarnings => 'Mapato ya Usajili';

  @override
  String get grossEarnings => 'Mapato ya Jumla:';

  @override
  String get deductionRate => 'Kiwango cha Kupunguza:';

  @override
  String get netEarnings => 'Mapato halisi:';

  @override
  String get subscriptionIncome => 'Mapato ya Usajili';

  @override
  String get chapterSaleIncome => 'Sura ya Mapato ya Uuzaji';

  @override
  String get unknownReader => 'Msomaji asiyejulikana';

  @override
  String get globalPaymentInfo => 'Kitambulisho cha Swift / Payoneer / Wallet';

  @override
  String get sponsoredAd => 'Tangazo Lililofadhiliwa';

  @override
  String get adDescription => 'Ondoa matangazo kwa kupata Premium!';

  @override
  String get lookNow => 'Angalia Sasa';

  @override
  String crossedPathMsg(String roadName) {
    return 'Ulivuka njia kwa $roadName';
  }

  @override
  String get reportUser => 'Ripoti Mtumiaji';

  @override
  String get reportReasonDesc => 'Tafadhali sema sababu yako:';

  @override
  String get reason => 'Sababu...';

  @override
  String get userUnblocked => 'Mtumiaji amefunguliwa.';

  @override
  String get youBlockedThisUser =>
      'Umemzuia mtumiaji huyu. Haiwezi kutuma ujumbe.';

  @override
  String get editMessage => 'Hariri';

  @override
  String get deleteMessage => 'Futa Ujumbe';

  @override
  String get replyMessage => 'Jibu';

  @override
  String get messageDeleted => 'Ujumbe huu ulifutwa';

  @override
  String get messageEdited => '(imehaririwa)';

  @override
  String get you => 'Wewe';

  @override
  String get privacyPolicyTitle => 'Sera ya Faragha';

  @override
  String get termsOfUseTitle => 'Masharti ya Matumizi';

  @override
  String get privacyPolicyContent =>
      'SERA YA FARAGHA NA ULINZI WA DATA\nIlisasishwa Mwisho: Desemba 27, 2025\n\n1. UTANGULIZI\nCodex (\"Maombi\", \"Sisi\"), imejitolea kulinda faragha ya watumiaji wetu (\"Mtumiaji\", \"Wewe\"). Sera hii ya Faragha inaeleza kwa kina jinsi data yako ya kibinafsi inavyokusanywa, kuchakatwa, kuhifadhiwa na kushirikiwa unapotumia programu yetu ya simu.\n\n2. DATA ILIYOCHUKUA\nIli kutoa na kuboresha huduma zetu, tunakusanya aina zifuatazo za data:\n\nA. Taarifa Unazotoa:\n• Taarifa ya Akaunti: Anwani ya barua pepe, Jina la mtumiaji, Nenosiri (iliyosimbwa), na Picha ya Wasifu iliyotolewa wakati wa usajili.\n• Maudhui ya Mtumiaji (UGC): Hadithi zilizoandikwa, vitabu, maudhui ya sura, maoni, maoni ya ndani, na orodha za kusoma zimeundwa.\n• Mawasiliano: Mawasiliano na timu yetu ya usaidizi.\n\nB. Taarifa Zilizokusanywa Kiotomatiki:\n• Maelezo ya Kifaa: Muundo wa kifaa, toleo la mfumo wa uendeshaji, vitambulishi vya kipekee vya kifaa (Kitambulisho cha Kifaa), anwani ya IP.\n• Data ya Matumizi: Muda wa kusoma, kurasa zilizotazamwa, mibofyo, mwingiliano na historia ya urambazaji wa ndani ya programu.\n• Data ya Mahali: Data ya jumla ya eneo (kiwango cha nchi/mji) inaweza kutumika kwa uchanganuzi (hakuna ufuatiliaji mahususi wa GPS).\n\n3. KUSUDI LA MATUMIZI YA DATA\nTunatumia data iliyokusanywa kwa madhumuni yafuatayo:\n• Utoaji wa Huduma: Kutoa vipengele vya msingi (kusoma/kuandika hadithi).\n• Kubinafsisha: Kupendekeza vitabu vinavyofaa kwa mambo yanayokuvutia na kuonyesha matangazo muhimu.\n• Usalama: Ili kuzuia ulaghai, zuia maudhui ya barua taka na upate ufikiaji wa akaunti salama.\n• Uchanganuzi: Ili kupima utendaji wa programu na kurekebisha hitilafu.\n• Majukumu ya Kisheria: Kujibu maombi ya kisheria.\n\n4. HUDUMA NA KUSHIRIKIWA KWA WATU WA TATU\nData yako inaweza kushirikiwa na watoa huduma wafuatao wanaoaminika wa wahusika wengine kwa ajili ya uendeshaji wa programu:\n\n• Google Firebase:\n  - Uthibitishaji: Kwa uthibitishaji salama wa kitambulisho.\n  - Hifadhi ya Moto na Uhifadhi: Kuhifadhi data na picha zako kwenye wingu.\n  - Analytics: Ili kuchambua takwimu za matumizi bila kujulikana.\n  - Crashlytics: Kuchunguza ripoti za programu kuacha kufanya kazi.\n\n• Google AdMob:\n  - Hutumia vitambulishi vya kifaa (Kitambulisho cha Utangazaji) kutoa matangazo yaliyobinafsishwa kwenye programu.\n\n5. USALAMA WA DATA\nData yako inalindwa na itifaki za usalama za kiwango cha sekta (usimbaji fiche wa SSL/TLS) na kuhifadhiwa kwenye seva salama za Firebase. Hata hivyo, hakuna utumaji kwenye mtandao unaoweza kuhakikishiwa usalama wa 100%.\n\n6. FARAGHA YA WATOTO\nProgramu yetu haijakusudiwa watoto walio na umri wa chini ya miaka 13. Tukigundua kwamba tumekusanya data ya kibinafsi kutoka kwa mtoto chini ya miaka 13 kwa kujua, tutaifuta mara moja.\n\n7. KUFUTA DATA (KUFUTA AKAUNTI)\nWatumiaji wanaweza kufuta kabisa akaunti zao na data yote ya kibinafsi wakati wowote kwa kutumia chaguo la \"Futa Akaunti\" katika Mipangilio. Mchakato wa kufuta hauwezi kutenduliwa, na maudhui yote (hadithi, maoni) huondolewa kwenye hifadhidata au kufichuliwa.\n\n8. WASILIANA NASI\nIkiwa una maswali kuhusu sera hii, tafadhali wasiliana nasi:\nBarua pepe: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'MASHARTI YA MATUMIZI (EULA)\nIlisasishwa Mwisho: Desemba 27, 2025\n\n1. VYAMA NA KUKUBALI\nSheria na Masharti haya ni mkataba wa lazima kati ya mtu yeyote anayepakua na kutumia programu ya Kodeksi (\"Mtumiaji\") na Codex (\"Kampuni\"). Kwa kutumia programu, unakubali masharti haya.\n\n2. USALAMA WA AKAUNTI\n• Watumiaji wanawajibika kibinafsi kwa usalama wa akaunti zao.\n• Kushiriki nenosiri ni marufuku kabisa.\n• Kufungua akaunti kwa niaba ya wengine au akaunti za uigaji hakuruhusiwi.\n\n3. SERA YA MAUDHUI & MAADILI YA MTUMIAJI (UGC)\nCodex inaruhusu watumiaji kutoa maudhui. Vitendo vifuatavyo IMEPIGWA MARUFUKU KABISA na vitasababisha kufungwa kwa akaunti kabisa (marufuku):\n\nA. Maudhui Yanayopigwa Marufuku:\n• Matamshi ya Chuki: Ubaguzi na matusi kwa misingi ya rangi, dini, jinsia, mwelekeo wa kingono, au asili ya kabila.\n• Vurugu na Uchokozi: Vitisho, unyanyasaji, kutia moyo kujitoa mhanga, au maandishi yenye vurugu kali.\n• Ponografia: Nyenzo za ngono wazi na maudhui yoyote yanayohusu unyanyasaji wa watoto.\n• Shughuli Haramu: Usafirishaji wa dawa za kulevya, uuzaji wa silaha, au uchochezi wa uhalifu.\n\nB. Barua taka na Udhibiti:\n• Maoni yanayojirudia, hesabu ghushi zilizosomwa, au upotoshaji wa mfumo.\n\n4. MALI AKILI & HAKI HAKI\n• Haki za Mwandishi: Hakimiliki ya hadithi na vitabu vilivyoandikwa kwenye Codex NI 100% YAKO. Codex inadai hakuna umiliki juu ya kazi yako.\n• Ruzuku ya Leseni: Kwa kupakia maudhui kwenye programu, unaipatia Codex leseni ya ulimwenguni pote, bila malipo ya mrabaha ya kuonyesha, kuchapisha, kutangaza na kuhifadhi maudhui haya ndani ya programu.\n• Ukiukaji wa Hakimiliki: Kunakili kazi ya mtu mwingine bila ruhusa (wizi) ni marufuku. Maudhui yanayokiuka yataondolewa, na akaunti za wakosaji wanaorudia zitafungwa.\n\n5. USAJILI NA BIDHAA HALISI (Sarafu)\n• Mfumo wa Sarafu: \"Sarafu\" zinazonunuliwa katika programu ni bidhaa pepe na si sarafu halisi.\n• Sera ya Kurejesha Pesa: Kwa sababu ya asili ya bidhaa za kidijitali, ununuzi wa sarafu hauwezi kurejeshwa.\n• Muundo wa Mapato: Waandishi wanaweza kuomba malipo yanayopatikana kupitia mfumo wa usajili ndani ya sheria na viwango vilivyowekwa na Codex.\n\n6. KANUSHO\nMaombi yametolewa \"KAMA ILIVYO\". Codex haihakikishii utendakazi usiokatizwa au usio na hitilafu au ulinzi wa data dhidi ya hasara zote. Codex haiwajibikiwi kwa maudhui yaliyoshirikiwa na mtumiaji.\n\n7. MABADILIKO\nCodex inahifadhi haki ya kusasisha sheria na masharti haya wakati wowote. Mabadiliko makubwa yataarifiwa ndani ya programu.';

  @override
  String get genreTraveler => 'Msafiri wa aina';

  @override
  String get marathonRunner => 'Mkimbiaji wa Marathon';

  @override
  String get speedReader => 'Msomaji wa kasi';

  @override
  String get libraryWorm => 'Mdudu wa Maktaba';

  @override
  String get loyalReader => 'Msomaji Mwaminifu';

  @override
  String get consistencyKing => 'Mfalme wa Uthabiti';

  @override
  String get bestSeller => 'Muuzaji Bora';

  @override
  String get lordOfWords => 'Bwana wa Maneno';

  @override
  String get firstStep => 'Hatua ya Kwanza';

  @override
  String get sharer => 'Mshiriki';

  @override
  String get patron => 'Mlinzi';

  @override
  String get founder => 'Mwanachama mwanzilishi';

  @override
  String get level => 'Kiwango';

  @override
  String get locked => 'IMEFUNGWA';

  @override
  String get writersOfTheDay => 'Waandishi wa Siku';

  @override
  String get noCommentsYet => 'Hakuna maoni bado.';

  @override
  String get storyWorld => 'Ulimwengu wa Hadithi';

  @override
  String get exploreStoryWorld => 'Gundua Ulimwengu wa Hadithi';

  @override
  String get worldAndGlossary => 'Ulimwengu na Faharasa';

  @override
  String get timeline => 'Rekodi ya matukio';

  @override
  String get addCharacter => 'Ongeza Tabia';

  @override
  String get editCharacter => 'Badilisha Tabia';

  @override
  String get charNameLabel => 'Jina';

  @override
  String get charRoleLabel => 'Jukumu (Mf: Mhusika Mkuu)';

  @override
  String get charDescLabel => 'Sifa/Utu';

  @override
  String get noCharactersYet => 'Bado hakuna herufi zilizoongezwa.';

  @override
  String get unnamed => 'Bila jina';

  @override
  String get newEntry => 'Ingizo Mpya';

  @override
  String get termNameLabel => 'Jina la Muda';

  @override
  String get descriptionLabel => 'Maelezo';

  @override
  String get typeLocation => 'Mahali';

  @override
  String get typeTerm => 'Muda';

  @override
  String get typeLocationLabel => 'Mahali';

  @override
  String get typeTermLabel => 'Muda';

  @override
  String get typeItem => 'Kipengee';

  @override
  String get typeMagic => 'Uchawi';

  @override
  String get noDescription => 'Hakuna maelezo.';

  @override
  String get addEvent => 'Ongeza Tukio';

  @override
  String get eventHint => 'Kidokezo cha Tukio';

  @override
  String get addToPlaylist => 'Ongeza kwenye Orodha';

  @override
  String get createPlaylist => 'Unda Orodha Mpya';

  @override
  String get playlistNameHint => 'Jina la Orodha (Mf: Hadithi Bora za Kutisha)';

  @override
  String get noPlaylists => 'Huna orodha.';

  @override
  String get noPublicPlaylists => 'Hakuna orodha za umma kwa mtumiaji huyu.';

  @override
  String get addedToPlaylist => 'Imeongezwa kwenye orodha';

  @override
  String get removedFromPlaylist => 'Imeondolewa kwenye orodha';

  @override
  String get deletePlaylistQuestion =>
      'Je, una uhakika unataka kufuta orodha hii?';

  @override
  String get discussionTitle => 'Majadiliano';

  @override
  String get discussionPlaceholder => 'Shiriki mawazo yako...';

  @override
  String get globalFeed => 'Ulimwenguni';

  @override
  String get followingFeed => 'Kufuatia';

  @override
  String get repost => 'Chapisha tena';

  @override
  String get reply => 'Jibu';

  @override
  String get loadMore => 'Pakia Zaidi';

  @override
  String characterLimit(int count) {
    return 'Iliyosalia: $count';
  }

  @override
  String get reposted => 'Imechapishwa tena';

  @override
  String get discussionDetailTitle => 'Maelezo ya Majadiliano';

  @override
  String get discussionDeleted => 'Mjadala huu umefutwa.';

  @override
  String get commentsTitle => 'Maoni';

  @override
  String get noComments => 'Hakuna maoni bado.';

  @override
  String get writeComment => 'Andika maoni...';

  @override
  String replyingTo(String userName) {
    return 'Kujibu $userName';
  }

  @override
  String get hintReply => 'Andika jibu...';

  @override
  String get hintComment => 'Andika maoni...';

  @override
  String get selectStory => 'Chagua Hadithi';

  @override
  String get searchBook => 'Tafuta kitabu...';

  @override
  String get noResults => 'Hakuna matokeo.';

  @override
  String get anonymous => 'Asiyejulikana';

  @override
  String get emptyFollowing => 'Mlisho unaofuata ni tupu.';

  @override
  String get quoteShared => 'Nukuu imeshirikiwa!';

  @override
  String get quote => 'Nukuu';

  @override
  String get quoteSubtitle => 'Shiriki na maoni';

  @override
  String get reportReason => 'Ripoti sababu...';

  @override
  String get writeSomething => 'Andika kitu...';

  @override
  String get authorLabel => 'Mwandishi';

  @override
  String get readButton => 'SOMA';

  @override
  String shareText(String content) {
    return '$content \n\nImeshirikiwa kwenye programu ya Codex.';
  }

  @override
  String get timeJustNow => 'Sasa hivi';

  @override
  String timeMinutes(int count) {
    return 'dakika $count zilizopita';
  }

  @override
  String timeHours(int count) {
    return 'saa $count zilizopita';
  }

  @override
  String timeDays(int count) {
    return 'Siku $count zilizopita';
  }

  @override
  String get popularSearches => 'Utafutaji Maarufu';

  @override
  String get discussionsTab => 'Majadiliano';

  @override
  String get booksTab => 'Vitabu';

  @override
  String get noDiscussionFound =>
      'Hakuna majadiliano yanayolingana yaliyopatikana.';

  @override
  String get incomeSection => 'Mapato';

  @override
  String get blockUser => 'Watumiaji Waliozuiwa';

  @override
  String get noBlockedUsers => 'Hakuna watumiaji waliozuiwa.';

  @override
  String get unblockSuccess => 'Mtumiaji amefunguliwa.';

  @override
  String get userBlocked => 'Mtumiaji Amezuiwa';

  @override
  String get reportSent => 'Ripoti imetumwa.';

  @override
  String get userBlockedDescription =>
      'Huwezi kutazama wasifu huu kwa sababu ulimzuia mtumiaji huyu.';

  @override
  String get unblockUserCapital => 'FUNGUA KIZUIZI';

  @override
  String get addToList => 'Ongeza kwenye Orodha';

  @override
  String get createNewList => 'Unda Orodha Mpya';

  @override
  String get listNameHint => 'Jina la Orodha (Mf: Hadithi za Kuhuzunisha)';

  @override
  String get noListsYet => 'Bado huna orodha.';

  @override
  String get untitledList => 'Orodha Isiyo na Kichwa';

  @override
  String get seeAll => 'Tazama Yote';

  @override
  String get noTrendingTags => 'Bado hakuna lebo zinazovuma';

  @override
  String get quickSearch => 'Utafutaji wa Haraka';

  @override
  String get trendingTitle => 'Zinazovuma kwa Ajili Yako';

  @override
  String get confirmPassword => 'Thibitisha Nenosiri Jipya';

  @override
  String get passwordsDoNotMatch => 'Manenosiri hayalingani.';

  @override
  String get usernameAlreadyExists =>
      'Jina la mtumiaji tayari limechukuliwa, tafadhali jaribu lingine.';

  @override
  String get googleAccountRestored => 'Akaunti ya zamani imerejeshwa.';

  @override
  String get ageRequiredForGoogle =>
      'Tafadhali chagua tarehe ya kuzaliwa ili kuendelea.';

  @override
  String get emailAlreadyInUse => 'Barua pepe tayari inatumika.';

  @override
  String get weakPassword => 'Nenosiri dhaifu sana.';

  @override
  String get passwordWrong => 'Nenosiri si sahihi';

  @override
  String get logoutConfirmation => 'Je, una uhakika unataka kuondoka?';

  @override
  String get pioneerBadge => 'Painia';

  @override
  String get pioneerBadgeDesc => 'Mwanachama wa mapema wa Codex';

  @override
  String registrationRank(int rank) {
    return 'Cheo cha Usajili: $rank';
  }

  @override
  String get verifiedBadge => 'Imethibitishwa';

  @override
  String get verifiedBadgeDesc => 'Mwandishi Aliyethibitishwa';

  @override
  String get wordHunterDesc => 'Imepata maneno 10,000';

  @override
  String get chapterBeastDesc => 'Soma sura 50';

  @override
  String get genreTravelerDesc => 'Soma katika aina 5 tofauti';

  @override
  String get marathonRunnerDesc => 'Soma kwa saa 3 bila kukoma';

  @override
  String get speedReaderDesc => 'Alimaliza kitabu kwa siku moja';

  @override
  String get libraryWormDesc => 'Imeongeza vitabu 20 kwenye maktaba';

  @override
  String get loyalReaderDesc => 'Umeingia kwa siku 7 mfululizo';

  @override
  String get consistencyKingDesc => 'Aliandika kila siku kwa mwezi';

  @override
  String get bestSellerDesc => 'Imefikia wasomaji 1,000';

  @override
  String get lordOfWordsDesc => 'Aliandika zaidi ya maneno 100,000';

  @override
  String get firstStepDesc => 'Hadithi ya kwanza iliyochapishwa';

  @override
  String get sharerDesc => 'Alishiriki hadithi 10 na marafiki';

  @override
  String get patronDesc => 'Imeungwa mkono na mwandishi kwa sarafu';

  @override
  String get founderDesc => 'Mmoja wa wanachama 100 wa kwanza';

  @override
  String get like => 'Kama';

  @override
  String get nope => 'Hapana';

  @override
  String get superLike => 'Super Like';

  @override
  String get swipeLimitReached =>
      'Umefikia kikomo cha kila siku cha kutelezesha kidole!';

  @override
  String get hour => 'saa';

  @override
  String get minute => 'min';

  @override
  String get second => 'sekunde';

  @override
  String get charImageLabel => 'Taswira ya Tabia';

  @override
  String get editEntry => 'Badilisha Ingizo';

  @override
  String get type => 'Aina';

  @override
  String get noEntriesYet => 'Hakuna maingizo bado.';

  @override
  String get editEvent => 'Hariri Tukio';

  @override
  String get noEventsYet => 'Hakuna matukio bado.';

  @override
  String get search => 'Tafuta';

  @override
  String get matureContentInfo =>
      'Je, hadithi hii ina maudhui ya watu wazima (vurugu, misimu, au ngono)?';

  @override
  String get freeChaptersCount => 'Hesabu ya Sura za Bure';

  @override
  String get storyTitleHint => 'Ipe hadithi yako kichwa...';

  @override
  String get freeChaptersCountLabel => 'Hesabu ya Sura za Bure';

  @override
  String get storySummaryHint =>
      'Andika muhtasari mfupi ili kuwavutia wasomaji.';

  @override
  String get trending => 'Zinazovuma';

  @override
  String get newLabel => 'MPYA';

  @override
  String get mostPopularWork => 'Kazi Maarufu Zaidi';

  @override
  String get joinedAt => 'Alijiunga Na';

  @override
  String get socialMedia => 'Mitandao ya Kijamii';

  @override
  String get months => 'miezi';

  @override
  String get paymentMethodInfo => 'Maelezo ya Njia ya Malipo';

  @override
  String get paymentMethodHint => 'Chagua au uongeze njia ya kulipa';

  @override
  String get systemDeduction => 'Kupunguzwa kwa Mfumo';

  @override
  String get popularFeed => 'Mipasho Maarufu';

  @override
  String get discussionSearchHint => 'Tafuta kitabu, mada au tagi...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tazama majibu $count',
      one: 'Tazama jibu 1',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hadithi $count',
      one: 'Hadithi 1',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Angalia orodha ya \'$name\'! Ina hadithi $name.';
  }

  @override
  String get sharePost => 'Shiriki';

  @override
  String get noDiscussions => 'Kimya hapa. Vunja ukimya!';

  @override
  String get social => 'Kijamii';

  @override
  String get system => 'Mfumo';

  @override
  String get notificationsTitle => 'Arifa';

  @override
  String get unblockUser => 'Ondoa kizuizi';

  @override
  String get charactersLabel => 'Wahusika';

  @override
  String get today => 'Leo';

  @override
  String get startDiscussion => 'Anza Majadiliano';

  @override
  String get reportPost => 'Ripoti';

  @override
  String get legalSection => 'Kisheria';

  @override
  String get noTrending => 'Bado hakuna zinazovuma';

  @override
  String get amount => 'Kiasi';

  @override
  String get invalidFeaturedCleared =>
      'Maingizo yaliyoangaziwa batili yamesafishwa.';

  @override
  String get blockConfirmation =>
      'Je, una uhakika unataka kumzuia mtumiaji huyu?';

  @override
  String get recommendationsForYou => 'Mapendekezo Kwako';

  @override
  String get noRecommendations => 'Bado hakuna mapendekezo.';

  @override
  String get noStoriesFound => 'Hakuna hadithi zilizopatikana.';

  @override
  String get users => 'Watumiaji';

  @override
  String get searchForUsers => 'Andika ili kutafuta watumiaji...';

  @override
  String get noUsersFound => 'Hakuna watumiaji waliopatikana.';

  @override
  String get requests => 'Maombi';

  @override
  String get matches => 'Mechi';

  @override
  String get noMatchesYet => 'Bado hakuna zinazolingana.';

  @override
  String get selected => 'Imechaguliwa';

  @override
  String get mostLikedChapter => 'Sura Inayopendwa Zaidi';

  @override
  String get cantMessage => 'Haiwezi kutuma ujumbe';

  @override
  String get copy => 'Nakili';

  @override
  String get addSection => 'Ongeza Sehemu';

  @override
  String get popularTags => 'Lebo maarufu';

  @override
  String get writerStats => 'Takwimu za Waandishi';

  @override
  String get mustLogin => 'Lazima Uingie';

  @override
  String get readyToExploreWorld => 'Je, uko tayari kuchunguza ulimwengu mpya?';

  @override
  String get viewWorld => 'Tazama Ulimwengu';

  @override
  String get resume => 'Endelea';

  @override
  String get finish => 'Maliza';

  @override
  String get tags => 'Lebo';

  @override
  String get adultContentWarning => 'Onyo la Maudhui ya Watu Wazima (18+)';

  @override
  String get freeChapters => 'Sura za Bure';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Mtumiaji';

  @override
  String get photoSent => '📸 Picha imetumwa';

  @override
  String get photoMessage2 => '📸 Picha';

  @override
  String get contentLoadError => 'Hitilafu katika kupakia maudhui.';

  @override
  String get paymentError => 'Hitilafu ya malipo';

  @override
  String get errorGeneric => 'Hitilafu';

  @override
  String get storyLanguage => 'Lugha ya Hadithi';

  @override
  String get contentLanguagePref => 'Upendeleo wa Lugha ya Maudhui';

  @override
  String get contentLangDesc =>
      'Ni maudhui gani ya lugha ungependa kuona kwenye ukurasa wa Gundua?';

  @override
  String get contentSection => 'MAUDHUI';

  @override
  String get chinese => 'Kichina';

  @override
  String get hindi => 'Kihindi';

  @override
  String get portuguese => 'Kireno';

  @override
  String get japanese => 'Kijapani';

  @override
  String get arabic => 'Kiarabu';

  @override
  String get korean => 'Kikorea';

  @override
  String get sendFeedback => 'Tuma Maoni';

  @override
  String get feedbackPlaceholder =>
      'Andika hitilafu, pendekezo au malalamiko...';

  @override
  String get feedbackSent => 'Ujumbe umetumwa!';

  @override
  String get noFeedback => 'Bado hakuna ujumbe.';

  @override
  String get writeReply => 'Andika jibu lako...';

  @override
  String get replySent => 'Jibu limetumwa!';

  @override
  String get systemAndFeedback => 'Mfumo';

  @override
  String get signature => 'Sahihi';

  @override
  String get codexTeam => 'Timu ya CODEX';

  @override
  String get feedbackTitle => 'Maoni';

  @override
  String get feedbackSubtitle => 'Tungependa kusikia kutoka kwako!';

  @override
  String get feedbackHint => 'Andika maoni yako hapa...';

  @override
  String get feedbackError =>
      'Maoni hayakuweza kutumwa. Tafadhali jaribu tena baadaye.';

  @override
  String get feedbackTypeLabel => 'Aina ya Maoni';

  @override
  String get bugReport => 'Ripoti ya Mdudu';

  @override
  String get featureRequest => 'Ombi la Kipengele';

  @override
  String get generalFeedback => 'Maoni ya Jumla';

  @override
  String get selectFeedbackType => 'Chagua aina ya maoni';

  @override
  String get feedbackTypeRequired => 'Aina ya maoni inahitajika.';

  @override
  String get yourMessage => 'Ujumbe Wako';

  @override
  String get adminReply => 'Jibu la Msimamizi';

  @override
  String get waitingForReply => 'Inasubiri jibu...';

  @override
  String get updateAvailableTitle => 'Sasisho Jipya Linapatikana!';

  @override
  String get updateAvailableDesc =>
      'Pakua sasisho kwa matumizi bora na vipengele vipya.';

  @override
  String get updateRequiredDesc =>
      'Ni lazima usakinishe sasisho hili ili kuendelea kutumia programu.';

  @override
  String get updateNowButton => 'Sasisha Sasa';

  @override
  String get updateLaterButton => 'Baadaye';

  @override
  String get updateRequiredWarning => 'Sasisho hili linahitajika';

  @override
  String get tutorialHomeWalletTitle => 'Mkoba na Hifadhi';

  @override
  String get tutorialHomeWalletDesc =>
      'Tazama salio lako la Codex Coin na ununue sarafu mpya dukani.';

  @override
  String get tutorialHomeNotificationsTitle => 'Arifa';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Pata arifa za papo hapo kuhusu hadithi zako na wafuasi wapya.';

  @override
  String get tutorialHomeChatTitle => 'Ujumbe';

  @override
  String get tutorialHomeChatDesc => 'Ujumbe na waandishi na wasomaji wengine.';

  @override
  String get tutorialHomeForumTitle => 'Jukwaa na Majadiliano';

  @override
  String get tutorialHomeForumDesc =>
      'Tumia hapa kuingiliana na jumuiya na kujadili mada.';

  @override
  String get tutorialHomeWriteTitle => 'Andika Hadithi';

  @override
  String get tutorialHomeWriteDesc =>
      'Bofya kitufe hiki ili kuunda hadithi yako mwenyewe na kuitangaza kwa ulimwengu.';

  @override
  String get tutorialHomeProfileTitle => 'Wasifu Wangu';

  @override
  String get tutorialHomeProfileDesc =>
      'Nenda hapa ili kudhibiti hadithi zako na mipangilio ya wasifu.';

  @override
  String get tutorialHomeMatchTitle => 'Mechi ya Waandishi';

  @override
  String get tutorialHomeMatchDesc =>
      'Tumia kitufe hiki kugundua na kulinganisha na waandishi wapya! Hebu tujaribu.';

  @override
  String get tutorialChatNewMsgTitle => 'Ujumbe Mpya';

  @override
  String get tutorialChatNewMsgDesc => 'Anzisha gumzo jipya kutoka hapa.';

  @override
  String get tutorialChatSearchTitle => 'Tafuta';

  @override
  String get tutorialChatSearchDesc => 'Tafuta ndani ya gumzo zako zilizopo.';

  @override
  String get tutorialProfileEditTitle => 'Badilisha Wasifu';

  @override
  String get tutorialProfileEditDesc =>
      'Sasisha wasifu wako, jina la mtumiaji na picha za wasifu hapa.';

  @override
  String get tutorialProfileSettingsTitle => 'Mipangilio';

  @override
  String get tutorialProfileSettingsDesc =>
      'Dhibiti mapendeleo ya programu, mipangilio ya faragha na mandhari hapa.';

  @override
  String get tutorialSearchTitle => 'Utafutaji wa Kina';

  @override
  String get tutorialSearchDesc =>
      'Tafuta kwa jina la hadithi, mwandishi au maneno muhimu.';

  @override
  String get tutorialSearchCategoriesTitle => 'Kategoria';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Chuja hadithi kwa kuchagua aina unazopenda.';

  @override
  String get tutorialDiscussionTitle => 'Mada za Majadiliano';

  @override
  String get tutorialDiscussionDesc =>
      'Tazama mijadala ya sasa ambapo unaweza kuingiliana na jumuiya.';

  @override
  String get tutorialDiscussionAddTitle => 'Fungua Mada Mpya';

  @override
  String get tutorialDiscussionAddDesc =>
      'Tumia kitufe hiki kuanza mada yako mwenyewe ya majadiliano.';

  @override
  String get tutorialCoinPackagesTitle => 'Vifurushi vya Sarafu ya Codex';

  @override
  String get tutorialCoinPackagesDesc =>
      'Pata sarafu ili upate hadithi asili na usaidizi wa waandishi.';

  @override
  String get tutorialCoinFreeTitle => 'Sarafu ya Bure';

  @override
  String get tutorialCoinFreeDesc =>
      'Pata sarafu za bure kwa kutazama matangazo au bonasi za kila siku.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Vichujio vya Cheo';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Tazama bora za kila wiki, mwezi au wakati wote.';

  @override
  String get tutorialLeaderboardListTitle => 'Podium';

  @override
  String get tutorialLeaderboardListDesc =>
      'Gundua waandishi maarufu na hadithi za programu.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Jalada la Hadithi';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Pakia picha ya jalada ya kuvutia ili kuwavutia wasomaji.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Maelezo ya Hadithi';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Bainisha hadithi yako kwa kuweka kichwa, muhtasari na aina.';

  @override
  String get tutorialWriteStatsTitle => 'Takwimu za Waandishi';

  @override
  String get tutorialWriteStatsDesc =>
      'Fuatilia jumla ya zilizosomwa, zilizopendwa na wafuasi wa hadithi zako hapa.';

  @override
  String get tutorialWriteCreateTitle => 'Unda Hadithi Mpya';

  @override
  String get tutorialWriteCreateDesc =>
      'Unleash mawazo yako! Tumia kitufe hiki kuanza kuandika hadithi mpya.';

  @override
  String get tutorialReadingSettingsTitle => 'Mipangilio ya Mwonekano';

  @override
  String get tutorialReadingSettingsDesc =>
      'Rekebisha saizi ya fonti, aina na rangi ya usuli upendavyo.';

  @override
  String get tutorialReadingTtsTitle => 'Kusoma kwa Sauti';

  @override
  String get tutorialReadingTtsDesc =>
      'Unataka kusikiliza hadithi? Anza kusoma kwa sauti kwa kitufe hiki.';

  @override
  String get tutorialReadingLikeTitle => 'Like na Comment';

  @override
  String get tutorialReadingLikeDesc =>
      'Kama hadithi ili kusaidia mwandishi na kushiriki mawazo katika maoni.';

  @override
  String get tutorialMatchCardTitle => 'Kadi za Waandishi';

  @override
  String get tutorialMatchCardDesc =>
      'Tazama wasifu wa mwandishi na hadithi maarufu hapa.';

  @override
  String get tutorialMatchLikeTitle => 'Kama';

  @override
  String get tutorialMatchLikeDesc =>
      'Telezesha kidole kulia au ubonyeze kitufe hiki ili kumpendeza mwandishi.';

  @override
  String get tutorialMatchDislikeTitle => 'Pasi';

  @override
  String get tutorialMatchDislikeDesc =>
      'Telezesha kidole kushoto au ubonyeze kitufe hiki ikiwa hutaki.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Super Like';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Umependa sana? Super Like ili kupata umakini!';

  @override
  String get tutorialSkip => 'RUKA';

  @override
  String get tutorialContinueReadingTitle => 'Endelea Kusoma';

  @override
  String get tutorialContinueReadingDesc =>
      'Endelea hadithi zako kutoka mahali ulipoishia.';

  @override
  String get tutorialStoryCardsTitle => 'Kadi za Hadithi';

  @override
  String get tutorialStoryCardsDesc =>
      'Gusa ili kuanza kusoma au kuona maelezo.';

  @override
  String get tutorialLibraryTitle => 'Maktaba yako';

  @override
  String get tutorialLibraryDesc =>
      'Fikia hadithi zako zilizohifadhiwa, vipakuliwa na orodha za kusoma hapa.';

  @override
  String get tutorialMenuSettingsTitle => 'Menyu na Mipangilio';

  @override
  String get tutorialMenuSettingsDesc =>
      'Pata mipangilio, chaguo za mandhari, ubao wa wanaoongoza na zaidi katika menyu hii.';

  @override
  String get tutorialWelcomeTitle => 'Karibu kwenye Codex!';

  @override
  String get tutorialWelcomeDesc =>
      'Hebu tukujulishe programu. Gusa popote ili kuendelea au kuruka ziara.';

  @override
  String get totalLabel => 'jumla';

  @override
  String get reactionsLabel => 'Miitikio';

  @override
  String get voiceNotesLabel => 'Vidokezo vya Sauti';

  @override
  String get recordLabel => 'Rekodi';

  @override
  String get noVoiceNotes => 'Bado hakuna madokezo ya sauti';

  @override
  String get firstVoiceNotePrompt => 'Acha daftari la kwanza la sauti!';

  @override
  String get microphonePermissionRequired => 'Ruhusa ya maikrofoni inahitajika';

  @override
  String get saveVoiceNote => 'Hifadhi Kidokezo cha Sauti';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Kurekodi sauti kwa aya $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Upeo $time';
  }

  @override
  String get startRecordingPrompt => 'Gusa kitufe ili kuanza kurekodi';

  @override
  String get voiceNoteUploadError => 'Upakiaji wa dokezo la sauti umeshindwa';

  @override
  String get report => 'Ripoti';

  @override
  String get podcastStudio => 'Studio ya Podcast';

  @override
  String get soundEffects => 'Athari za Sauti';

  @override
  String get startNarrationPrompt =>
      'Gusa kitufe cha kurekodi ili kuanza kusimulia sura';

  @override
  String get narrationUploading => 'Inapakia simulizi...';

  @override
  String get narrationUploadSuccess => 'Imepakiwa!';

  @override
  String get narrationUploadError => 'Imeshindwa kupakia';

  @override
  String get selectNarration => 'Chagua Simulizi';

  @override
  String narratorLabel(String name) {
    return 'Msimulizi: $name';
  }

  @override
  String get noNarrations => 'Bado hakuna masimulizi';

  @override
  String get firstNarrationPrompt => 'Rekodi kitabu cha sauti cha kwanza!';

  @override
  String get pendingNarrationsEmpty => 'Hakuna masimulizi yanayosubiri';

  @override
  String get approve => 'Idhinisha';

  @override
  String get nowPlaying => 'INACHEZA SASA';

  @override
  String get sleepTimer => 'Kipima saa cha Kulala';

  @override
  String minutesLabel(int minutes) {
    return 'Dakika $minutes';
  }

  @override
  String get endOfChapter => 'Mwisho wa sura';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Simamisha baada ya dakika $minutes';
  }

  @override
  String get newAudioChapter => 'Sura Mpya ya Sauti';

  @override
  String get editAudioChapter => 'Hariri Sura';

  @override
  String get recordingStatusLabel => 'Inarekodi...';

  @override
  String get recordingCompleteLabel => 'Kurekodi Kumekamilika';

  @override
  String get rerecordLabel => 'Rekodi upya';

  @override
  String get readyToRecordLabel => 'Tayari Kurekodi';

  @override
  String get startRecordingActionLabel => 'Gusa kitufe ili kuanza kurekodi';

  @override
  String get storyFormat => 'Muundo wa Hadithi';

  @override
  String get writtenStory => 'Hadithi Iliyoandikwa';

  @override
  String get writeText => 'Andika kama maandishi';

  @override
  String get audioStory => 'Hadithi ya Sauti';

  @override
  String get recordAudio => 'Rekodi kama sauti';

  @override
  String get audioStoryInfo =>
      'Utarekodi hadithi yako kama sauti. Unaweza kusoma kila sura na maikrofoni.';

  @override
  String get effectRain => 'Mvua';

  @override
  String get effectThunder => 'Ngurumo';

  @override
  String get effectWind => 'Upepo';

  @override
  String get effectFire => 'Moto';

  @override
  String get effectOcean => 'Mawimbi ya Bahari';

  @override
  String get effectBirds => 'Ndege';

  @override
  String get effectFootsteps => 'Nyayo';

  @override
  String get effectDoor => 'Ufunguzi wa Mlango';

  @override
  String get effectKnock => 'Kugonga Mlango';

  @override
  String get effectGlass => 'Kuvunja Kioo';

  @override
  String get effectSuspense => 'Mashaka';

  @override
  String get effectRomantic => 'Kimapenzi';

  @override
  String get effectHappy => 'Furaha';

  @override
  String get effectSad => 'Inasikitisha';

  @override
  String get effectHorror => 'Hofu';

  @override
  String get effectCrowd => 'Umati';

  @override
  String get effectCity => 'Jiji';

  @override
  String get effectForest => 'Msitu';

  @override
  String get anonymousLabel => 'Asiyejulikana';

  @override
  String get categoryNature => 'Asili';

  @override
  String get categoryAction => 'Kitendo';

  @override
  String get categoryMusic => 'Muziki';

  @override
  String get categoryAmbience => 'Mazingira';

  @override
  String get pleaseEnterChapterTitle => 'Tafadhali weka kichwa cha sura';

  @override
  String get pleaseRecordAudio => 'Tafadhali rekodi sauti';

  @override
  String get paragraph => 'Aya';

  @override
  String get noPendingNarrations => 'Hakuna masimulizi yanayosubiri';

  @override
  String effectsCount(int count) {
    return '$count athari';
  }

  @override
  String get studioGain => 'Faida';

  @override
  String get studioReverb => 'Kitenzi';

  @override
  String get studioNoiseReduction => 'Kupunguza Kelele';

  @override
  String get micSettings => 'Mipangilio ya Maikrofoni';

  @override
  String get waveform => 'Umbo la wimbi';

  @override
  String get fromYourVoice => 'Kutoka kwa Sauti Yako';

  @override
  String get listenNow => 'Sikiliza Sasa';

  @override
  String get minutes => 'Dakika';

  @override
  String get effectPiano => 'Piano';

  @override
  String get speed => 'Kasi';

  @override
  String get likeVerb => 'Kama';

  @override
  String get studioRecording => 'Kurekodi';

  @override
  String get studioPaused => 'Imesitishwa';

  @override
  String get studioResume => 'Endelea';

  @override
  String get studioStop => 'Acha';

  @override
  String get studioTrimStart => 'Punguza Anza';

  @override
  String get studioTrimEnd => 'Punguza Mwisho';

  @override
  String get studioDeleteSegment => 'Futa Sehemu';

  @override
  String get studioNoiseRemoval => 'Kuondoa Kelele';

  @override
  String get studioAudioCleaning => 'Usafishaji wa Sauti';

  @override
  String get studioEffectsLibrary => 'Maktaba ya Athari';

  @override
  String get authorNote => 'Ujumbe wa Mwandishi';

  @override
  String get listenAuthorNote => 'Sikiliza Dokezo la Mwandishi';

  @override
  String get addToCollection => 'Ongeza kwenye Mkusanyiko';

  @override
  String get createCollection => 'Unda Mkusanyiko';

  @override
  String get collectionName => 'Jina la Mkusanyiko';

  @override
  String get myCollections => 'Mikusanyiko Yangu';

  @override
  String get readyToRecord => 'Tayari Kurekodi';

  @override
  String get script => 'Hati';

  @override
  String get autoScroll => 'Usogeza kiotomatiki';

  @override
  String get discardRecordingTitle => 'Tupa Kurekodi';

  @override
  String get discardRecordingDesc => 'Tupa Maelezo ya Kurekodi';

  @override
  String get uploadSuccess => 'Upakiaji Mafanikio';

  @override
  String uploadFailed(String error) {
    return 'Imeshindwa Kupakia';
  }

  @override
  String get narrationPublishedTitle => 'Simulizi Imechapishwa';

  @override
  String get narrationPublishedDesc => 'Simulizi Iliyochapishwa Maelezo';

  @override
  String get micPermissionRequired => 'Ruhusa ya maikrofoni inahitajika';

  @override
  String get giftLabel => 'Lebo ya Zawadi';

  @override
  String get bookmark => 'Alamisho';

  @override
  String get bookmarkAdded => 'Alamisho imeongezwa';

  @override
  String get bookmarkRemoved => 'Alamisho imeondolewa';

  @override
  String get selectGift => 'Chagua Zawadi';

  @override
  String giftSent(String name) {
    return 'Zawadi imetumwa kwa: $name';
  }

  @override
  String get premiumListening => 'Usikivu wa Kulipiwa';

  @override
  String get noCollectionsYet => 'Bado hakuna mikusanyiko.';

  @override
  String get createFirstCollection => 'Unda mkusanyiko wako wa kwanza!';

  @override
  String storiesCount(int count) {
    return 'Hadithi $count';
  }

  @override
  String get addedToCollection => 'Imeongezwa kwenye mkusanyiko';

  @override
  String get removedFromCollection => 'Imeondolewa kwenye mkusanyiko';

  @override
  String get reviewRecording => 'Kagua Rekodi';

  @override
  String get rerecord => 'Rekodi tena';

  @override
  String get exitRecordingTitle => 'Ondoka kwenye Kurekodi';

  @override
  String get exitRecordingMessage => 'Ondoka kwenye Ujumbe wa Kurekodi';

  @override
  String get effectAdded => 'Athari Imeongezwa';

  @override
  String get cutRegions => 'Kata Mikoa';

  @override
  String get recording => 'Kurekodi';

  @override
  String get ready => 'Tayari';

  @override
  String get voiceNote => 'Ujumbe wa Sauti';

  @override
  String get ecoCancellation => 'Ughairi wa Mazingira';

  @override
  String get audioCompression => 'Mfinyazo wa Sauti';

  @override
  String get scriptReading => 'Kusoma';

  @override
  String get scriptWriting => 'Kuandika';

  @override
  String get scriptWritingHint => 'Kidokezo cha Kuandika Hati';

  @override
  String get enterScriptHint => 'Weka Kidokezo cha Hati';

  @override
  String get audioEditor => 'Mhariri wa Sauti';

  @override
  String get trimAudio => 'Punguza Sauti';

  @override
  String get audioEffects => 'Athari za Sauti';

  @override
  String get fadeEffects => 'Fifisha Athari';

  @override
  String get backgroundMusic => 'Muziki wa Usuli';

  @override
  String get noiseReduction => 'Kupunguza Kelele';

  @override
  String get bassBoost => 'Kuongeza Bass';

  @override
  String get reverb => 'Kitenzi';

  @override
  String get duration => 'Muda';

  @override
  String get applyChanges => 'Tekeleza Mabadiliko';

  @override
  String get bgMusicRain => 'Mvua';

  @override
  String get bgMusicForest => 'Msitu';

  @override
  String get bgMusicPiano => 'piano';

  @override
  String get bgMusicLofi => 'Lofi';

  @override
  String get bgMusicOcean => 'Bahari';

  @override
  String get bgMusicCafe => 'Mkahawa';

  @override
  String get equalizer => 'Msawazishaji';

  @override
  String get bass => 'Bass';

  @override
  String get treble => 'Treble';

  @override
  String get reset => 'Weka upya';

  @override
  String get addBookmark => 'Ongeza Alamisho';

  @override
  String get bookmarks => 'Alamisho';

  @override
  String get noBookmarks => 'Bado hakuna alamisho.';

  @override
  String get downloadForOffline => 'Pakua Nje ya Mtandao';

  @override
  String get downloading => 'Inapakua...';

  @override
  String get deleteDownload => 'Futa Upakuaji';

  @override
  String get deleteDownloadConfirm => 'Futa Thibitisha Upakuaji';

  @override
  String get shareAtTime => 'Shiriki kwa Wakati';

  @override
  String get searchWord => 'Tafuta Neno';

  @override
  String get chapterTitle => 'Kichwa cha Sura';

  @override
  String get apply => 'Omba';

  @override
  String get maxDistance => 'Umbali wa Juu';

  @override
  String get defaultUserName => 'Mtumiaji';

  @override
  String get insufficientCoinsForSuperLike =>
      'Sarafu zisizotosha kwa Chaguo la Mhariri!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'Hadithi haijapatikana';

  @override
  String get continueListening => 'Endelea Kusikiliza';

  @override
  String get continueReadingPrefix => 'Ulipoondoka:';

  @override
  String get startListening => 'ANZA KUSIKILIZA';

  @override
  String get minutesAbbr => 'min';

  @override
  String get audioNote => 'Ujumbe wa Sauti';

  @override
  String get commentAction => 'Maoni';

  @override
  String get commentNotificationTitle => 'Maoni Mapya kwenye Hadithi Yako! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username alitoa maoni kuhusu nukuu: \"$username\"';
  }

  @override
  String get tokenError => 'Maelezo ya ishara hayapatikani.';

  @override
  String get socialLikeNotifTitle => 'Kama Mpya';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name alipenda chapisho lako: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'Jibu Jipya';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name alijibu chapisho lako: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Imenukuliwa';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name alinukuu chapisho lako: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'Imechapishwa tena';

  @override
  String socialRepostNotifBody(String name) {
    return '$name alichapisha tena chapisho lako.';
  }

  @override
  String get codexCoinRateTR => '1 Codex Coin = 3.00 TL';

  @override
  String get codexCoinRateUSD => '1 Codex Coin = 0.20';

  @override
  String codexCoinLabel(int amount) {
    return 'kiasi CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Usimamizi na mipangilio';

  @override
  String get loginRequired => 'Tafadhali ingia';

  @override
  String get noDrafts => 'Hakuna rasimu zilizopatikana.';

  @override
  String get defaultShareText => 'Nukuu kutoka kwa hadithi za Codex...';

  @override
  String get requiredField => 'Sehemu hii inahitajika';

  @override
  String get passwordMismatch => 'Manenosiri hayalingani';

  @override
  String get other => 'Nyingine';

  @override
  String get postUpdated => 'Chapisho limesasishwa!';

  @override
  String get commentDeleted => 'Maoni yamefutwa!';

  @override
  String get editComment => 'Hariri Maoni';

  @override
  String get commentUpdated => 'Maoni yamesasishwa!';

  @override
  String get userBlockedYou => 'Mtumiaji huyu alikuzuia';

  @override
  String get unblock => 'Ondoa kizuizi';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'INAENDELEA';

  @override
  String get premiumFeatureNoAds => 'Utumiaji bila matangazo';

  @override
  String get premiumFeatureMonthlyCoins => '45 Codex Coins kila mwezi';

  @override
  String get premiumFeatureBadge => 'Beji ya kipekee ya malipo';

  @override
  String premiumExpiryDate(String date) {
    return 'Muda wake unaisha: $date';
  }

  @override
  String get purchaseButton => 'Nunua';

  @override
  String get restorePurchases => 'Rejesha Ununuzi';

  @override
  String get coinPackageSubtitle => 'Kifurushi cha Sarafu ya Codex';

  @override
  String get premiumActivated => 'Uanachama unaolipishwa umewezeshwa! 🎉';

  @override
  String get giftReceivedTitle => 'Zawadi Imepokelewa! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName ilikutumia $senderName Sarafu za \'$senderName\'!';
  }

  @override
  String get giftSentTitle => 'Zawadi Imetumwa ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Ulituma $amount Sarafu kwa mwandishi $amount.';
  }

  @override
  String get premiumActiveTitle => 'Inayolipwa Inatumika! 🌟';

  @override
  String get premiumActiveBody =>
      'Uanachama wako wa Codex Premium umewezeshwa. Asante!';

  @override
  String get coinsLoadedTitle => 'Sarafu Zilizopakiwa 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Sarafu zimeongezwa kwenye akaunti yako. Furaha ya kusoma!';
  }

  @override
  String get editorsChoiceDesc => 'Lazima-kusoma, hakika angalia';

  @override
  String get channels => 'Vituo';

  @override
  String get createChannel => 'Unda Kituo';

  @override
  String get channelDesc => 'Maelezo';

  @override
  String get channelNameHint => 'Kwa mfano: Klabu ya Vitabu';

  @override
  String get joinChannel => 'Jiunge na Kituo';

  @override
  String get channelMembers => 'Wanachama';

  @override
  String get noChannels => 'Bado hakuna chaneli. Unda moja!';

  @override
  String get createChannelTitle => 'Unda Kituo';

  @override
  String get noPinnedMessages => 'Hakuna ujumbe uliobandikwa.';

  @override
  String pinnedBy(String senderName) {
    return 'Imebandikwa na $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Hali ya polepole inatumika. Tafadhali subiri ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Inapakia midia...';

  @override
  String get shareImage => 'Shiriki Picha';

  @override
  String get shareVideo => 'Shiriki Video';

  @override
  String get camera => 'Kamera';

  @override
  String get moderationSettings => 'Mipangilio ya Kudhibiti';

  @override
  String get slowMode => 'Hali ya polepole';

  @override
  String slowModeCooldownDesc(int seconds) {
    return 'Muda wa kusubiri wa $seconds kati ya ujumbe';
  }

  @override
  String get selectDuration => 'Chagua muda';

  @override
  String userMutedFor(String duration) {
    return 'Mtumiaji amenyamazishwa kwa $duration';
  }

  @override
  String get myProfile => 'Wasifu Wangu';

  @override
  String get promoteToAdmin => 'Pandisha cheo hadi Msimamizi';

  @override
  String get demoteAdmin => 'Ondoa Admin';

  @override
  String get muteUser => 'Nyamazisha';

  @override
  String get kick => 'Kick';

  @override
  String get ban => 'Piga marufuku';

  @override
  String get unpinMessage => 'Bandua Ujumbe';

  @override
  String get pinMessage => 'Bandika Ujumbe';

  @override
  String welcomeToRoom(String roomName) {
    return 'Karibu kwenye chumba # $roomName!';
  }

  @override
  String get startConversation => 'Anza mazungumzo.';

  @override
  String get typeToSearch => 'Andika ili kutafuta';

  @override
  String noResultsFor(String query) {
    return 'Hakuna matokeo ya \"$query\"';
  }

  @override
  String get changePassword => 'Badilisha Nenosiri';

  @override
  String get oldPassword => 'Nenosiri la zamani';

  @override
  String get newPassword => 'Nenosiri Mpya';

  @override
  String get passwordRequired => 'Nenosiri linahitajika';

  @override
  String get incorrectPassword => 'Nenosiri Si Sahihi';

  @override
  String get passwordUpdated => 'Nenosiri limesasishwa';

  @override
  String enterRoomPassword(String roomName) {
    return 'Weka Nenosiri la #$roomName';
  }

  @override
  String get textChannels => 'VITUO VYA MAANDISHI';

  @override
  String get createTextChannel => 'Unda Idhaa ya Maandishi';

  @override
  String get textChannel => 'Idhaa ya maandishi';

  @override
  String get lockedChannel => 'Kituo Kilichofungwa (Kilichosimbwa)';

  @override
  String get editChannel => 'Badilisha Kituo';

  @override
  String get channelDescription => 'Maelezo ya Kituo';

  @override
  String get members => 'WANACHAMA';

  @override
  String get online => 'MTANDAONI';

  @override
  String get offline => 'Nje ya mtandao';

  @override
  String get owner => 'Mmiliki';

  @override
  String get admin => 'Msimamizi';

  @override
  String slowModeDesc(int seconds) {
    return 'Wanachama wanaweza kutuma ujumbe kila sekunde $seconds.';
  }

  @override
  String get channelCreated => 'Kituo kimeundwa';

  @override
  String get channelDeleted => 'Kituo kimefutwa';

  @override
  String get deleteChannelConfirm =>
      'Je, una uhakika unataka kufuta kituo hiki? Haiwezi kutenduliwa.';

  @override
  String get leaveChannelConfirm =>
      'Je, una uhakika unataka kuondoka kwenye kituo hiki?';

  @override
  String get messagePinned => 'Ujumbe umebandikwa';

  @override
  String get messageUnpinned => 'Ujumbe umebanduliwa';

  @override
  String get searchChannels => 'Tafuta Vituo';

  @override
  String get searchMembers => 'Tafuta Wanachama';

  @override
  String get noMembers => 'Hakuna wanachama waliopatikana';

  @override
  String get gallery => 'Matunzio';

  @override
  String get copyText => 'Nakili Maandishi';

  @override
  String get readingListCreated => 'Orodha ya kusoma imeundwa';

  @override
  String get readingListDeleted => 'Orodha ya kusoma imefutwa';

  @override
  String get addToReadingList => 'Ongeza kwenye Orodha ya Kusoma';

  @override
  String get createReadingList => 'Unda Orodha ya Kusoma';

  @override
  String get publicList => 'Hadharani';

  @override
  String get privateList => 'Orodha ya Kibinafsi';

  @override
  String get emptyReadingList => 'Orodha hii ya kusoma ni tupu';

  @override
  String get join => 'Jiunge';

  @override
  String get required => 'Inahitajika';

  @override
  String get closeSearch => 'Funga Utafutaji';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Angalia orodha ya kusoma \'$listName\' niliyotengeneza kwenye Codex! Ina $listName hadithi kuu.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Orodha Yangu ya Kusoma Kodeksi: $listName';
  }

  @override
  String get noReadingListsCreated => 'Bado hujaunda orodha zozote.';

  @override
  String get noPublicReadingLists => 'Hakuna orodha za umma kwa mtumiaji huyu.';

  @override
  String get untitledCollection => 'Mkusanyiko Usio na Kichwa';

  @override
  String get shareList => 'Shiriki Orodha';

  @override
  String get addMembers => 'Ongeza Wanachama';

  @override
  String get broadcastChannel => 'Idhaa ya Utangazaji';

  @override
  String get broadcastRoom => 'Chumba cha Utangazaji';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Wasimamizi pekee ndio wanaoweza kuchapisha katika chumba hiki cha mkutano.';

  @override
  String get roomCapacity => 'Uwezo wa Chumba';

  @override
  String get unlimited => 'Bila kikomo';

  @override
  String usersCount(int count) {
    return '$count Watumiaji';
  }

  @override
  String get roomFull => 'Chumba Kimejaa';

  @override
  String get joinRoom => 'Jiunge na Chumba';

  @override
  String chapterAge(String age) {
    return 'Sura ya $age';
  }

  @override
  String get synopsis => 'Muhtasari';

  @override
  String get nextBook => 'Kitabu Kinachofuata';

  @override
  String get currentlyReading => 'Hivi sasa Inasoma';

  @override
  String get editorsChoiceAction => 'Chaguo la Mhariri';

  @override
  String matchScore(int score) {
    return '%$score Mechi';
  }

  @override
  String get nearby => 'Karibu';

  @override
  String get editMatchProfile => 'Badilisha Wasifu unaolingana';

  @override
  String get photosMax5 => 'Picha (Upeo 6)';

  @override
  String get booksReadCount => 'Vitabu Vilivyosomwa';

  @override
  String get favoriteBook => 'Kitabu Kipendwa';

  @override
  String get top10Books => 'Vitabu Vipendwa';

  @override
  String get bookLabel => 'Kitabu';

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
  String get publishedANewStory => 'alichapisha hadithi mpya';

  @override
  String get publishedANewChapter => 'ilichapisha sura mpya';

  @override
  String get codexChatTitle => 'Sogoa na Codex';

  @override
  String get codexChatSubtitle => 'Piga gumzo na wahusika';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Inatayarisha Codex...';

  @override
  String get codexActivate => 'Washa Kodeksi';

  @override
  String get codexLoadingInfo =>
      'Inapakua injini ya Codex (~ GB 2.5). Huu ni mchakato wa mara moja kwa matumizi kamili ya nje ya mtandao.';

  @override
  String get codexFirstTimeInfo =>
      'Ili kupiga gumzo na mhusika huyu, ninahitaji kupakua injini ya Codex kwenye simu yako (~GB 2.5). Ikipakuliwa, inafanya kazi 100% nje ya mtandao.';

  @override
  String get stopDownload => 'Acha Kupakua';

  @override
  String get codexOfflineSupport =>
      'Hakuna intaneti inayohitajika baada ya kupakua';

  @override
  String get poweredByCodex => 'Inaendeshwa na Codex';

  @override
  String get aboutCodex => 'Kuhusu Codex';

  @override
  String get codexDescription =>
      'Codex ni injini ya AI inayomilikiwa iliyoundwa mahsusi kwa Hadithi ya Codex. Uchakataji wote hufanyika moja kwa moja kwenye kifaa chako.';

  @override
  String get codexLabelEngine => '🚀 Injini';

  @override
  String get codexLabelPrivacy => '🔒 Faragha';

  @override
  String get codexLabelInternet => '🌐 Mtandao';

  @override
  String get codexLabelChat => '💬 Soga';

  @override
  String get codexStatusUnlimitedChat => 'Ujumbe usio na kikomo';

  @override
  String get codexStatusPrivacyInfo => 'Data haiachi kamwe kifaa';

  @override
  String get codexStatusNoInternet => 'Haihitajiki (Kabisa nje ya mtandao)';

  @override
  String get codexStatusCheckingDevice => 'Inaangalia kifaa...';

  @override
  String get codexStatusCheckingModel => 'Inakagua faili ya muundo...';

  @override
  String get codexStatusLoadingContext =>
      'Inapakia sura na muktadha wa tabia...';

  @override
  String get codexStatusStartingSession => 'Inaanza kipindi cha wahusika...';

  @override
  String get codexToChatWith => 'kuzungumza na';

  @override
  String codexChatHint(String characterName) {
    return 'Zungumza na $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'Faili ya mfano haijapatikana. Tafadhali pakua kwanza.';

  @override
  String get storyWorldTitle => 'Ulimwengu wa Hadithi';

  @override
  String get charactersTab => 'Wahusika';

  @override
  String get glossaryTab => 'Faharasa';

  @override
  String get timelineTab => 'Rekodi ya matukio';

  @override
  String get factionsTab => 'Makundi';

  @override
  String get worldMapTab => 'Ramani ya Dunia';

  @override
  String get relationMapTab => 'Ramani ya Uhusiano';

  @override
  String get factionName => 'Jina la Kikundi';

  @override
  String get factionMotto => 'Kauli mbiu';

  @override
  String get factionMottoHint => 'Kwa mfano: Umoja ni nguvu...';

  @override
  String get factionDescription => 'Maelezo';

  @override
  String get factionColor => 'Rangi';

  @override
  String get factionMembers => 'Wanachama';

  @override
  String get addFaction => 'Ongeza Kikundi';

  @override
  String get editFaction => 'Hariri Kikundi';

  @override
  String get noFactionsYet => 'Bado hakuna vikundi vilivyoongezwa.';

  @override
  String get selectMembers => 'Chagua Wanachama';

  @override
  String memberCount(int count) {
    return '$count Wanachama';
  }

  @override
  String get addRelation => 'Ongeza Uhusiano';

  @override
  String get editRelation => 'Hariri Uhusiano';

  @override
  String get relationType => 'Aina';

  @override
  String get relationRomantic => '❤️ Kimapenzi';

  @override
  String get relationEnemy => '⚔️ Adui';

  @override
  String get relationFamily => '👨‍👩‍👧 Familia';

  @override
  String get relationAlly => '🤝 Mshirika';

  @override
  String get relationRival => '🔥 mpinzani';

  @override
  String get relationMentor => '🎓 Mshauri';

  @override
  String get relationBetrayal => '💔 Usaliti';

  @override
  String get relationServant => '🛡️ Mtumishi';

  @override
  String get relationPolitical => '🏛️ Kisiasa';

  @override
  String get relationMysterious => '❓ Ya ajabu';

  @override
  String get relationDescription => 'Maelezo';

  @override
  String get relationStrength => 'Nguvu ya Uhusiano';

  @override
  String get relationDirection => 'Mwelekeo';

  @override
  String get oneWay => 'Njia Moja';

  @override
  String get twoWay => 'Njia Mbili';

  @override
  String get showAll => 'Wote';

  @override
  String get connections => 'miunganisho';

  @override
  String get noRelationsYet => 'Bado hakuna uhusiano wa wahusika ulioongezwa.';

  @override
  String get selectCharacter => 'Chagua Tabia';

  @override
  String get fromCharacter => 'Kutoka';

  @override
  String get toCharacter => 'Kwa';

  @override
  String get characterStatus => 'Hali';

  @override
  String get statusAlive => 'Hai';

  @override
  String get statusDead => 'Wafu';

  @override
  String get statusMissing => 'Haipo';

  @override
  String get statusUnknown => 'Haijulikani';

  @override
  String get firstAppearance => 'Muonekano wa Kwanza';

  @override
  String get firstAppearanceHint => 'Mfano: Sura ya 3';

  @override
  String get personalityTraits => 'Tabia za Utu';

  @override
  String get addTrait => 'Ongeza Tabia';

  @override
  String get traitName => 'Jina la Tabia';

  @override
  String get traitNameHint => 'Kwa mfano: Ujasiri';

  @override
  String get traitValue => 'Thamani (1-10)';

  @override
  String get characterGallery => 'Matunzio ya Wahusika';

  @override
  String get addImage => 'Ongeza Picha';

  @override
  String get characterProfile => 'Wasifu wa Tabia';

  @override
  String get worldMap => 'Ramani ya Dunia';

  @override
  String get uploadMap => 'Pakia Ramani';

  @override
  String get addPin => 'Ongeza Pini';

  @override
  String get editPin => 'Badilisha Pini';

  @override
  String get pinTitle => 'Jina la Mahali';

  @override
  String get pinDescription => 'Maelezo ya Mahali';

  @override
  String get noPinsYet => 'Bado hakuna pini zilizoongezwa.';

  @override
  String get noMapYet => 'Bado hakuna ramani ya dunia iliyopakiwa.';

  @override
  String get tapToAddPin => 'Gonga kwenye ramani ili kuongeza pini';

  @override
  String get authorControls => 'Udhibiti wa Mwandishi';

  @override
  String get visibilitySettings => 'Mipangilio ya Kuonekana';

  @override
  String get hideItem => 'Ficha';

  @override
  String get showItem => 'Onyesha';

  @override
  String get spoilerProtection => 'Ulinzi wa Spoiler';

  @override
  String get visibleAfterChapter => 'Inaonekana baada ya sura';

  @override
  String get worldStats => 'Takwimu za Dunia';

  @override
  String get hiddenItems => 'Vipengee Vilivyofichwa';

  @override
  String get visibleItems => 'Vipengee Vinavyoonekana';

  @override
  String get exploreWorld => 'Chunguza Ulimwengu';

  @override
  String get worldBuilding => 'Jengo la Dunia';

  @override
  String get noContentYet => 'Bado hakuna maudhui yaliyoongezwa.';

  @override
  String get writeToCreateStory => 'Andika ili kuunda hadithi';

  @override
  String get recordToCreateStory => 'Rekodi ili kuunda hadithi';

  @override
  String get voiceNoteManagementDesc =>
      'Kuna ujumbe wa sauti ulioambatishwa kwenye hadithi yako. Je, ungependa kufanya nini?';

  @override
  String get draftAutoLoaded => 'Rasimu imepakiwa kiotomatiki';

  @override
  String get draftFound => 'Rasimu Imepatikana';

  @override
  String get draftRestoreQuestion =>
      'Una rasimu ambayo haijahifadhiwa. Je, ungependa kuipakia?';

  @override
  String get noDelete => 'Hapana, Futa';

  @override
  String get yesLoad => 'Ndiyo, Mzigo';

  @override
  String get selectHint => 'Chagua...';

  @override
  String get currentMembers => 'Wanachama wa Sasa';

  @override
  String get charactersCount => 'hesabu Wahusika';

  @override
  String get wordCountLabel => 'hesabu Maneno';

  @override
  String get overview => 'Muhtasari';

  @override
  String get analytics => 'Uchanganuzi';

  @override
  String get quickLook => 'Kuangalia Haraka';

  @override
  String get likesNoun => 'Anapenda';

  @override
  String get commentsNoun => 'Maoni';

  @override
  String get libraryNoun => 'Maktaba';

  @override
  String get authorNoteTab => 'Ujumbe wa Mwandishi';

  @override
  String get storyTip => 'Kidokezo cha Hadithi';

  @override
  String get dashboardAuthorNoteDesc =>
      'Hakikisha kuwa picha yako ya jalada ni ya ubora wa juu. Wasomaji wanabofya vifuniko vya kuvutia 40% zaidi.';

  @override
  String get formatInteractive => 'Hadithi Maingiliano';

  @override
  String get formatStandard => 'Kawaida';

  @override
  String get interactiveStoryDesc =>
      'Unda hadithi shirikishi yenye njia za matawi na miisho tofauti kulingana na chaguo za wasomaji.';

  @override
  String get standardStoryDesc =>
      'Uzoefu wa kawaida wa usomaji wa mstari ulioandikwa sura baada ya sura.';

  @override
  String get nodes => 'Nodi';

  @override
  String get roadmap => 'Ramani ya barabara';

  @override
  String get howToWriteInteractive => 'Jinsi ya Kuandika Hadithi Maingiliano?';

  @override
  String get howToWriteStep1Title => 'Unda Njia ya Kuanza';

  @override
  String get howToWriteStep1Desc =>
      'Nodi ya kwanza unayoongeza inakuwa mahali pa kuingilia hadithi.';

  @override
  String get howToWriteStep2Title => 'Andika Nakala ya Hadithi';

  @override
  String get howToWriteStep2Desc =>
      'Andika aya ambazo msomaji ataona ndani ya nodi.';

  @override
  String get howToWriteStep3Title => 'Ongeza Chaguzi za Uamuzi';

  @override
  String get howToWriteStep3Desc =>
      'Ongeza vitufe kama \'Nenda kushoto\', \'Nenda kulia\' kwa msomaji.';

  @override
  String get howToWriteStep4Title => 'Viunga vya Viunga Pamoja';

  @override
  String get howToWriteStep4Desc =>
      'Chagua ni nodi gani kila uamuzi unaongoza.';

  @override
  String get howToWriteStep5Title => 'Weka Alama za Mwisho';

  @override
  String get howToWriteStep5Desc =>
      'Weka alama kwenye nodi ambapo hadithi inaishia kama \'End Point\'.';

  @override
  String get gotItClose => 'Nimeelewa, karibu';

  @override
  String get totalNodes => 'Jumla ya Nodi';

  @override
  String get endPoints => 'Alama za Mwisho';

  @override
  String get noChoiceNodes => 'Hakuna Chaguo';

  @override
  String get unlinkedOptions => 'Imetenganishwa';

  @override
  String get fullyLinked => 'Imeunganishwa kikamilifu';

  @override
  String get missingLink => 'Kiungo Kimekosekana';

  @override
  String get noOptions => 'Hakuna Chaguo';

  @override
  String get endNode => 'Mwisho wa Nodi';

  @override
  String get unlinked => 'Imetenganishwa';

  @override
  String get notSet => 'Haijawekwa';

  @override
  String nodeOptions(int count) {
    return 'Chaguo: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Je, una uhakika unataka kufuta nodi hii na chaguo zake zilizounganishwa?';

  @override
  String get treeStartNode => 'Anza Nodi';

  @override
  String get treeNormalNode => 'Node ya Kawaida';

  @override
  String get treeEndNode => 'Mwisho wa Nodi';

  @override
  String get treeWarning => 'Haipo/Hitilafu';

  @override
  String routeTo(String target) {
    return 'Lengo: $target';
  }

  @override
  String get nodeEditor => 'Mhariri wa Nodi';

  @override
  String get addNode => 'Ongeza Nodi Mpya';

  @override
  String get editNode => 'Hariri Nodi';

  @override
  String get nodeTitle => 'Kichwa cha Nodi';

  @override
  String get nodeContent => 'Maudhui ya Hadithi';

  @override
  String get nodeTitleHint => 'Mfano: Msitu wa Giza';

  @override
  String get nodeContentHint =>
      'Ni nini kinatokea katika sehemu hii ya hadithi? Eleza tukio...';

  @override
  String get nodeIsEnd => 'Je, hii ni hatua ya MWISHO?';

  @override
  String get nodeIsEndDesc =>
      'Ikiwa imechaguliwa, hakuna chaguo zinazotolewa na hadithi inaishia hapa.';

  @override
  String get options => 'Chaguo';

  @override
  String get addOption => 'Ongeza Chaguo';

  @override
  String get optionTextHint => 'Kwa mfano: Nenda ndani kabisa ya msitu';

  @override
  String get targetNodeNotSet => 'Nodi lengwa haijawekwa';

  @override
  String targetNodeSet(String target) {
    return 'Lengo: $target';
  }

  @override
  String get selectTargetNode => 'Chagua Nodi Lengwa';

  @override
  String get nodeStartStart => 'Anza upya';

  @override
  String nodeTransitions(int count) {
    return 'Hatua $count';
  }

  @override
  String get decisionRequired => 'Uamuzi Unahitajika:';

  @override
  String get noOptionForReader =>
      'Hakuna chaguo zilizoongezwa kwa msomaji hapa.';

  @override
  String get optionNotLinked =>
      'Chaguo hili bado halijaunganishwa na nodi yoyote!';

  @override
  String get storyEnd => 'MWISHO';

  @override
  String storyEndSteps(int count) {
    return 'Umefikia mwisho huu kwa hatua $count!';
  }

  @override
  String get storyEndChoices => 'Chaguo zako zilikuongoza kwenye mwisho huu.';

  @override
  String get playAgainDiff => 'Cheza Tena na Chaguo Tofauti';

  @override
  String get badgeInteractive => 'INTERACTIVE';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'KITABU CHA SAUTI';

  @override
  String get likeLoginRequired => 'Unahitaji kuingia ili kupenda.';

  @override
  String get giftLoginRequired => 'Unahitaji kuingia ili kutuma zawadi.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Sarafu zilizotumwa kwa mwandishi! Asante 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Imeshindwa kutuma zawadi: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Hitilafu imetokea: $error';
  }

  @override
  String get targetNodeNotFound => 'Nodi lengwa halijapatikana.';

  @override
  String get noDataFound => 'Hakuna data iliyopatikana.';

  @override
  String get goBack => 'Rudi Nyuma';

  @override
  String welcomeUser(String name) {
    return 'Karibu, $name';
  }

  @override
  String get writeJourneyReady =>
      'Unaweza kufanya nini leo kwenye safari yako ya uandishi?';

  @override
  String get coAuthors => 'Waandishi wenza';

  @override
  String get addCoAuthor => 'Ongeza';

  @override
  String get noCoAuthorsYet => 'Bado hakuna waandishi wenza.';

  @override
  String get searchUserHint => 'Tafuta kwa kutumia jina la mtumiaji...';

  @override
  String get coAuthorInviteTitle => 'Mwaliko wa Mwandishi Mwenza';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName alikuongeza kama mwandishi mwenza wa hadithi \'$senderName\'!';
  }

  @override
  String get unnamedStory => 'Hadithi isiyo na jina';

  @override
  String get anonymousWriter => 'Mwandishi';

  @override
  String currentlyEditing(String name) {
    return 'Inahaririwa sasa: $name';
  }

  @override
  String get unnamedCoAuthor => 'Mwandishi Mwenza';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Tunapendekeza kuacha angalau sura 3 bila malipo kwa Codex Originals. Ikiwa wasomaji watafurahia sura za kwanza, watataka kununua hadithi iliyosalia.';

  @override
  String get swipeUpForNextCody => 'Telezesha kidole juu kwa Cody zinazofuata';

  @override
  String get featuresSection => 'VIPENGELE';

  @override
  String get codexWrapped => 'Codex Imefungwa';

  @override
  String get codexWrappedDesc => 'Muhtasari wa usomaji wako wa kila mwaka';

  @override
  String get readingChallenges => 'Changamoto za Kusoma';

  @override
  String get readingChallengesDesc => 'Weka malengo yako ya kusoma';

  @override
  String get writingStreak => 'Mfululizo wa Kuandika';

  @override
  String get writingStreakDesc => 'Fuatilia tabia yako ya kuandika kila siku';

  @override
  String get bookClubs => 'Vilabu vya Kitabu';

  @override
  String get bookClubsDesc => 'Soma na jadili pamoja';

  @override
  String get writingMarathon => 'Kuandika Marathon';

  @override
  String get writingMarathonDesc => 'Matukio ya mtindo wa NaNoWriMo';

  @override
  String get wrappedLoading => 'Kwa muhtasari wa mwaka wako...';

  @override
  String get wrappedNoData => 'Bado hakuna data ya kutosha';

  @override
  String get wrappedNoDataDesc =>
      'Endelea kusoma na kuandika ili kufungua Codex yako Iliyofungwa!';

  @override
  String get wrappedSwipe => 'Telezesha kidole';

  @override
  String wrappedYourYear(int year) {
    return '$year Ulikuwa Mwaka Wako!';
  }

  @override
  String get wrappedStoriesRead => 'hadithi zilizosomwa';

  @override
  String get wrappedTopGenre => 'Aina ya Juu';

  @override
  String get wrappedTopGenreDesc => 'Aina ambayo iliiba moyo wako';

  @override
  String get wrappedReadingTime => 'Jumla ya Muda wa Kusoma';

  @override
  String get wrappedReadingTimeDesc =>
      'masaa yaliyotumika kupiga mbizi kwenye hadithi';

  @override
  String get wrappedWordsRead => 'Neno Marathon';

  @override
  String get wrappedWordsReadDesc => 'maneno yaliyosomwa';

  @override
  String get wrappedWriterSoul => 'Nafsi ya Mwandishi';

  @override
  String get wrappedWriterSoulDesc => 'maneno yaliyoandikwa';

  @override
  String wrappedPercentile(int percentile) {
    return 'Uko juu $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Miongoni mwa wasomaji wa Codex';

  @override
  String get wrappedLongestStreak => 'Msururu mrefu zaidi';

  @override
  String get wrappedLongestStreakDesc =>
      'siku za uandishi zinazofuatana - za kushangaza!';

  @override
  String get quizTitle => 'Wewe ni Mhusika Gani?';

  @override
  String get quizDesc => 'Chukua jaribio la utu!';

  @override
  String get quizYouAre => 'Wewe ni...';

  @override
  String quizShareText(String name) {
    return 'Nimepata $name! Je wewe ni mhusika gani? #Kodeksi';
  }

  @override
  String get quizChatBtn => 'Soga';

  @override
  String get quoteStudioTitle => 'Kadi ya Nukuu';

  @override
  String get quoteStudioShareBtn => 'Shiriki';

  @override
  String get quoteCardTitle => 'Kadi ya Nukuu';

  @override
  String get quoteShare => 'Shiriki';

  @override
  String get challengesTitle => 'Changamoto za Kusoma';

  @override
  String get challengesEmpty => 'Bado hakuna malengo yaliyowekwa';

  @override
  String get challengesEmptyDesc =>
      'Weka malengo ya kusoma ili kuongeza motisha yako!';

  @override
  String get challengesAddGoal => 'Ongeza Lengo';

  @override
  String get challengesPickGoal => 'Chagua Lengo';

  @override
  String get challengesSetTarget => 'Weka Lengo lako';

  @override
  String challengesGoalSet(int target) {
    return 'Lengo limewekwa: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Lengo la Kusoma';
  }

  @override
  String get challengeGenreExplorer => 'Aina ya Explorer';

  @override
  String get challengeNewAuthors => 'Ugunduzi Mpya wa Mwandishi';

  @override
  String get challengeReadingMarathon => 'Kusoma Marathon';

  @override
  String get challengeChapterHunter => 'Sura ya Mwindaji';

  @override
  String get streakTitle => 'Mfululizo wa Kuandika';

  @override
  String get streakDaysInRow => 'siku mfululizo';

  @override
  String streakLongest(int days) {
    return 'Muda mrefu zaidi: siku $days';
  }

  @override
  String get streakCalendar => 'Kalenda ya Kuandika';

  @override
  String get streakDailyGoal => 'Lengo la Kila Siku';

  @override
  String get streakRecordStreak => 'Rekodi Mfululizo';

  @override
  String get streakFreezing => 'Mfululizo unaganda!';

  @override
  String get streakFreezingDesc =>
      'Hujaandika leo. Okoa mfululizo wako kwa sarafu 10!';

  @override
  String get streakRescue => 'Uokoaji';

  @override
  String get streakRescued => 'Mfululizo umeokolewa! 🔥';

  @override
  String get streakNotEnoughCoins => 'Hakuna sarafu za kutosha';

  @override
  String get streakLessLabel => 'Chini';

  @override
  String get streakMoreLabel => 'Zaidi';

  @override
  String get streakWords => 'Maneno';

  @override
  String get bookClubTitle => 'Vilabu vya Kitabu';

  @override
  String get bookClubDiscover => 'Gundua';

  @override
  String get bookClubMine => 'Vilabu vyangu';

  @override
  String get bookClubCreate => 'Unda Klabu';

  @override
  String get bookClubJoin => 'Jiunge';

  @override
  String get bookClubJoined => 'Alijiunga na klabu! 🎉';

  @override
  String get bookClubCreated => 'Klabu imeundwa! 🎉';

  @override
  String get bookClubNoClubs => 'Bado hakuna vilabu. Unda ya kwanza!';

  @override
  String get bookClubNoJoined => 'Bado hujajiunga na vilabu vyovyote';

  @override
  String get bookClubName => 'Jina la Klabu';

  @override
  String get bookClubDescription => 'Maelezo';

  @override
  String get bookClubStoryId => 'Kitambulisho cha Hadithi (si lazima)';

  @override
  String bookClubMembers(int count) {
    return 'Wanachama $count';
  }

  @override
  String get liveReadingTitle => 'Kusoma Moja kwa Moja';

  @override
  String get liveLabel => 'LIVE';

  @override
  String get liveListeners => 'wasikilizaji';

  @override
  String get liveYouAreReading => 'Unasoma';

  @override
  String get liveYouAreListening => 'Kusikiliza';

  @override
  String get liveReading => 'Unasoma';

  @override
  String get liveListening => 'Kusikiliza';

  @override
  String get liveWriteMsg => 'Andika ujumbe...';

  @override
  String get liveChatHint => 'Andika ujumbe...';

  @override
  String get liveSessionEnded => 'Kikao kimemalizika';

  @override
  String get betaReaderTitle => 'Chagua Visomaji Beta';

  @override
  String get betaReaderInfo =>
      'Wasomaji waliochaguliwa wanaweza kusoma na kutoa maoni kwenye sura kabla ya kuchapishwa. Unaweza kuchagua hadi watu 5.';

  @override
  String betaReaderSend(int count) {
    return 'Tuma ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Imetumwa kwa $count wasomaji wa beta! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Hakuna wafuasi waliopatikana';

  @override
  String get betaInviteTitle => '📝 Mwaliko wa Kusoma Beta';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Umealikwa kusoma \"$storyTitle\" — $storyTitle kabla ya kuchapishwa!';
  }

  @override
  String get marathonTitle => 'Kuandika Marathon';

  @override
  String get marathonStyle => 'Mtindo wa NaNoWriMo';

  @override
  String get marathonActiveEvents => 'Matukio Amilifu';

  @override
  String get marathonLeaderboard => '🏆 Ubao wa wanaoongoza';

  @override
  String get marathonNoEvents => 'Hakuna matukio yanayoendelea kwa sasa';

  @override
  String get marathonComingSoon => 'Marathon kubwa huanza Novemba!';

  @override
  String get marathonJoin => 'Jiunge';

  @override
  String marathonTargetWords(int target) {
    return 'Lengo: $target maneno';
  }

  @override
  String get marathonJoined => 'Umejiunga na marathon! ✍️';

  @override
  String get marathonWords => 'maneno';

  @override
  String marathonTarget(int count) {
    return 'Lengo: $count maneno';
  }

  @override
  String marathonWordCount(int count) {
    return '$count maneno';
  }

  @override
  String get giftChapterTitle => '🎁 Zawadi ya Kipindi!';

  @override
  String get giftChapterPrice => 'Kwa sarafu 5';

  @override
  String get giftSearchUser => 'Tafuta mtumiaji...';

  @override
  String get giftSendBtn => 'Tuma 🎁';

  @override
  String get giftNotEnoughCoins => 'Hakuna sarafu za kutosha';

  @override
  String get giftAlreadyOwned => 'Mtumiaji huyu tayari anamiliki sura hii';

  @override
  String get giftNotifTitle => '🎁 Zawadi ya Sura!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender ilikupa zawadi ya sura \"$sender\"!';
  }

  @override
  String get audioComments => 'Maoni ya Sauti';

  @override
  String get audioCommentsRecord => 'Rekodi';

  @override
  String get audioCommentsStop => 'Acha';

  @override
  String get audioCommentsEmpty =>
      'Bado hakuna maoni ya sauti. Kuwa wa kwanza! 🎙️';

  @override
  String get audioCommentAdded => 'Maoni ya sauti yameongezwa!';

  @override
  String get spoilerLabel => '⚠️ Mharibifu — Gusa ili ufichue';

  @override
  String purchaseBuyAll(int price) {
    return 'Nunua Zote ($price sarafu)';
  }

  @override
  String get purchaseBuyAllDesc => 'Fungua sura zote mara moja';

  @override
  String get purchaseBuyAllTitle => 'Nunua Sura Zote';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Ungependa kufungua sura zote za sarafu $price? (20% punguzo!)';
  }

  @override
  String get purchaseBuyBtn => 'NUNUA';

  @override
  String get purchaseSuccess => 'Sura zote zimefunguliwa! 🎉';

  @override
  String get pdfExportTitle => 'Pakua kama PDF';

  @override
  String get pdfExportDesc => 'Soma hadithi nje ya mtandao';

  @override
  String get pdfGenerating => 'Inazalisha PDF...';

  @override
  String get pdfGenerateError => 'Haikuweza kuzalisha PDF';

  @override
  String get voiceMappingTitle => 'Ramani ya Sauti';

  @override
  String get voiceMappingSave => 'Hifadhi';

  @override
  String get voiceMappingInfo =>
      'Chagua sauti tofauti kwa kila mhusika. Wakati wa usomaji wa TTS, mazungumzo yatasomwa kwa sauti iliyopangwa.';

  @override
  String get voiceMappingSaved => 'Ramani za sauti zimehifadhiwa! 🎙️';

  @override
  String get voiceMappingNarrator => 'Msimulizi';

  @override
  String get fanficLabel => 'Hadithi za Mashabiki';

  @override
  String get fanficOriginalStory => 'Hadithi Asilia';

  @override
  String get fanficBadge => 'UONGO WA MASHABIKI';

  @override
  String get fanficCreateLabel => 'Je, hii ni hadithi ya shabiki?';

  @override
  String get fanficSelectOriginal => 'Chagua hadithi asili';

  @override
  String get storyViews => 'Maoni';

  @override
  String get storyLikes => 'Anapenda';

  @override
  String get storyStatus => 'Hali';

  @override
  String get storyCompleted => 'Imekamilika';

  @override
  String get storyOngoing => 'Inaendelea';

  @override
  String get storyCopyright => 'Hakimiliki';

  @override
  String get storyAllRightsReserved => 'Haki Zote Zimehifadhiwa';

  @override
  String get storyTargetAudience => 'Watazamaji Walengwa';

  @override
  String get storyGeneral => 'Mkuu';

  @override
  String storyChapter(int num) {
    return 'Sura ya $num';
  }

  @override
  String get settingsLibrary => 'Maktaba';

  @override
  String get editorPicksManagement => 'Usimamizi wa Chaguzi za Mhariri';

  @override
  String get editorPicksAddList => 'Ongeza Orodha';

  @override
  String get editorPicksCreateNew => 'Unda Mpya';

  @override
  String get editorPicksShowOnHome => 'Onyesha kwenye Nyumbani';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Wakati kipengele hiki kimezimwa, chaguo hazitaonekana kwenye ukurasa wa nyumbani.';

  @override
  String get editorPicksNoneYet => 'Bado hakuna chaguo za mhariri';

  @override
  String get editorPicksGetStarted =>
      'Anza na \"Ongeza Orodha\" au \"Unda Mpya\"';

  @override
  String get editorPicksUntitled => 'Haina jina';

  @override
  String get editorPicksUnknown => 'Haijulikani';

  @override
  String editorPicksStoryCount(int count) {
    return 'Hadithi $count';
  }

  @override
  String get editorPicksDeactivate => 'Zima';

  @override
  String get editorPicksActivate => 'Washa';

  @override
  String get editorPicksChangePriority => 'Badilisha Kipaumbele';

  @override
  String get editorPicksEdit => 'Hariri';

  @override
  String get editorPicksDeleteLabel => 'Futa';

  @override
  String get editorPicksPriorityHint => 'Kipaumbele (juu = juu)';

  @override
  String get editorPicksCancel => 'GHAIRI';

  @override
  String get editorPicksSave => 'HIFADHI';

  @override
  String get editorPicksDeleteTitle => 'Futa Chagua';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" itafutwa. Je, una uhakika?';
  }

  @override
  String get editorPicksDeleteButton => 'FUTA';

  @override
  String get editorPicksImportPublicLists => 'Ingiza Orodha za Umma';

  @override
  String get editorPicksNoPublicLists =>
      'Hakuna orodha za usomaji wa umma zilizopatikana';

  @override
  String get editorPicksUnnamed => 'Bila jina';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator hadithi';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" imeongezwa kwa chaguo za kihariri!';
  }

  @override
  String get editorPicksDefaultCurator => 'Wahariri wa Codex';

  @override
  String get editorPicksNewPickTitle => 'Chaguo la Mhariri Mpya';

  @override
  String get editorPicksTitleLabel => 'Kichwa';

  @override
  String get editorPicksTitleHint => 'Kwa Siku za Mvua...';

  @override
  String get editorPicksCuratorLabel => 'Jina la Mhariri';

  @override
  String get editorPicksCoverUrlLabel => 'URL ya Jalada (hiari)';

  @override
  String get editorPicksTagsLabel => 'Lebo (koma zimetenganishwa)';

  @override
  String get editorPicksTagsHint => 'kimapenzi, adventure';

  @override
  String get editorPicksCreateButton => 'UNDA';

  @override
  String get editorPicksCreatedSuccess => 'Chaguo jipya limeundwa!';

  @override
  String get editorPicksEditTitle => 'Hariri Chagua';

  @override
  String get editorPicksCoverUrlShort => 'Jalada la URL';

  @override
  String get editorPicksTagsShortLabel => 'Lebo (koma)';

  @override
  String get editorPicksUpdateButton => 'UPDATE';

  @override
  String get editorPicksSectionTitle => 'Chaguo za Mhariri';

  @override
  String get storyDnaTitle => 'DNA ya Hadithi yako';

  @override
  String get storyDnaSubtitle => 'Tabia zako za kusoma';

  @override
  String get writerStories => 'Hadithi';

  @override
  String get writerReads => 'Inasoma';

  @override
  String get writerFollowers => 'Wafuasi';

  @override
  String get searchInStories => 'Tafuta katika hadithi...';

  @override
  String get collaboratorsTab => 'Washiriki';

  @override
  String get quickActions => 'Vitendo vya Haraka';

  @override
  String get previewAction => 'Hakiki';

  @override
  String get finishAction => 'Maliza';

  @override
  String get continueAction => 'Endelea';

  @override
  String get mapTab => 'Ramani';

  @override
  String get relationsTab => 'Mahusiano';

  @override
  String get detailedAnalysis => 'Uchambuzi wa Kina';

  @override
  String get analyticsSubtitle =>
      'Gundua utendakazi wa hadithi yako na hadhira.';

  @override
  String get editMetadata => 'Badilisha Metadata';

  @override
  String get markAsCompleted => 'Weka alama kuwa Umekamilika';

  @override
  String get markAsOngoing => 'Weka alama kuwa Inaendelea';

  @override
  String get dangerZone => 'Eneo la Hatari';

  @override
  String get deleteStoryPermanently => 'Futa Hadithi Kabisa';

  @override
  String get globalRanking => 'CHEO KIMATAIFA';

  @override
  String get newAudioChapterTitle => 'Sura Mpya ya Sauti';

  @override
  String get untitledStory => 'Isiyo na kichwa';

  @override
  String get anAuthor => 'Mwandishi';

  @override
  String get tapToContinue => 'Gusa ili kuendelea';

  @override
  String get deleteDraft => 'Futa Rasimu';

  @override
  String get deleteDraftConfirm =>
      'Je, una uhakika unataka kufuta rasimu hii kabisa?';

  @override
  String get deleteAction => 'Futa';

  @override
  String get analysisTab => 'Uchambuzi';

  @override
  String get notEnoughChaptersForAnalysis =>
      'Hakuna sura za kutosha kwa uchambuzi.';

  @override
  String get engagementScore => 'Alama ya Uchumba';

  @override
  String get readingConsistency => 'Uthabiti wa Kusoma';

  @override
  String get chapterTransitionRate => 'Kiwango cha Mpito cha Sura (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Dhibiti Usajili';

  @override
  String get mySubscribers => 'Wateja Wangu';

  @override
  String get mySubscribersDesc => 'Tazama waliojisajili';

  @override
  String get appearance => 'Muonekano';

  @override
  String get mySubscriptionsTitle => 'Usajili Wangu';

  @override
  String get webVersionBeta => 'TOLEO LA WAVUTI (BETA)';

  @override
  String get webServer => 'Seva ya Wavuti';

  @override
  String webServerRunning(String url) {
    return 'Inaendesha: $url';
  }

  @override
  String get webServerDesc =>
      'Andika hadithi zako kutoka kwa kivinjari chako cha mezani';

  @override
  String get addressCopied => 'Anwani imenakiliwa kwenye ubao wa kunakili!';

  @override
  String get webVersionTitle => 'Toleo la Wavuti la Codex';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'Toleo la wavuti la Codex kwa sasa liko katika toleo la beta na linaendelezwa amilifu. Kipengele hiki kinapatikana kwa waandishi wanaotumia programu pekee.';

  @override
  String get whyWebVersion => 'Kwa nini Toleo la Wavuti?';

  @override
  String get webFeature1 =>
      'Andika kwa raha kwenye skrini kubwa - tumia skrini pana ya eneo-kazi lako na kibodi kamili kuandika hadithi zako kwa ufasaha zaidi.';

  @override
  String get webFeature2 =>
      'Usawazishaji wa papo hapo - kila kitu unachoandika kwenye simu au wavuti yako huonekana mara moja kwenye jukwaa lingine.';

  @override
  String get webFeature3 =>
      'Uzoefu wa uandishi wa kitaalamu - peleka uzoefu wako wa mwandishi kwenye kiwango kinachofuata ukitumia kihariri kipana, upau wa vidhibiti wa hali ya juu, na kiolesura kinacholengwa na eneo-kazi.';

  @override
  String get connectionInfo => 'Maelezo ya Muunganisho';

  @override
  String get connectionDesc =>
      'Fungua anwani iliyo hapo juu kwenye kivinjari cha kompyuta yako. Simu na kompyuta yako lazima ziwe kwenye mtandao sawa wa Wi-Fi.';

  @override
  String get betaWarning =>
      'Baadhi ya vipengele vinaweza kupunguzwa wakati wa beta, au hitilafu zisizotarajiwa zinaweza kutokea. Inaauni lugha 13 tofauti lakini kunaweza kukosa tafsiri. Maoni yako ni ya thamani sana kwetu.';

  @override
  String get okButton => 'Sawa';

  @override
  String get themeTitle => 'Mandhari';

  @override
  String get themeLight => 'Mwanga';

  @override
  String get themeDark => 'Giza';

  @override
  String get themeSystem => 'Mfumo';

  @override
  String get chooseTheme => 'Chagua mandhari';

  @override
  String get followDeviceSetting => 'Fuata mpangilio wa kifaa';

  @override
  String get brightTheme => 'Mandhari angavu';

  @override
  String get darkThemeDesc => 'Mandhari meusi';

  @override
  String get wrappedTotalReadTime => 'Jumla ya Muda wa Kusoma';

  @override
  String get wrappedReadHoursDesc => 'masaa yaliingia kwenye hadithi';

  @override
  String get wrappedWordMarathon => 'Neno Marathon';

  @override
  String get wrappedAuthorSoul => 'Mwandishi Soul';

  @override
  String get wrappedWordsWrittenDesc => 'maneno yaliyoandikwa';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Juu $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Miongoni mwa wasomaji wa Codex';

  @override
  String wrappedStreakDays(int days) {
    return 'Siku $days';
  }

  @override
  String get wrappedStreakDesc => 'aliandika mfululizo - ajabu!';

  @override
  String get wrappedKeepExploring => 'Endelea kuchunguza!';

  @override
  String get challengeYearlyBooksDesc => 'Je, mwaka huu utasoma hadithi ngapi?';

  @override
  String get challengeMonthlyGenres => 'Aina ya Explorer';

  @override
  String get challengeMonthlyGenresDesc =>
      'Soma hadithi katika aina tofauti mwezi huu';

  @override
  String get challengeNewAuthorsDesc => 'Gundua waandishi wapya mwaka huu';

  @override
  String get challengeReadingHours => 'Kusoma Marathon';

  @override
  String get challengeReadingHoursDesc => 'Utasoma saa ngapi mwaka huu?';

  @override
  String get challengeChaptersRead => 'Sura ya Mwindaji';

  @override
  String get challengeChaptersReadDesc => 'Je, mwaka huu utamaliza sura ngapi?';

  @override
  String get challengeTypeTitle1 => 'Lengo la Kusoma la Mwaka';

  @override
  String get challengeTypeTitle2 => 'Aina ya Explorer';

  @override
  String get challengeTypeTitle3 => 'Ugunduzi Mpya wa Mwandishi';

  @override
  String get challengeTypeTitle4 => 'Kusoma Marathon';

  @override
  String get challengeTypeTitle5 => 'Sura ya Mwindaji';

  @override
  String get challengeTypeDesc1 => 'soma hadithi';

  @override
  String get challengeTypeDesc2 => 'gundua aina tofauti';

  @override
  String get challengeTypeDesc3 => 'kugundua waandishi wapya';

  @override
  String get challengeTypeDesc4 => 'kusoma masaa';

  @override
  String get challengeTypeDesc5 => 'kumaliza sura';

  @override
  String get bookClubNotStarted => 'Bado haijaanza';

  @override
  String get bookClubDefaultName => 'Klabu ya vitabu';

  @override
  String get bookClubWeek1 => 'Wiki ya 1';

  @override
  String get challengeDefault => 'changamoto';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Inaandika...';

  @override
  String get startChatConversation =>
      'Tuma ujumbe wa kwanza ili kuanzisha mazungumzo.';

  @override
  String get chatBubblePost => 'Chapisha';

  @override
  String get chatBubblePostNotFound => 'Chapisho halijapatikana';

  @override
  String get chatBubbleAnonymous => 'Asiyejulikana';

  @override
  String get chatBubbleStory => 'Hadithi';

  @override
  String get chatBubbleRead => 'Soma';

  @override
  String get errorLoadingContent => 'Hitilafu katika kupakia maudhui.';

  @override
  String get newLikeTitle => 'Kama Mpya!';

  @override
  String chapterWithNumber(int number) {
    return 'Sura ya $number';
  }

  @override
  String get nextChapter => 'SURA INAYOFUATA';

  @override
  String get prevChapter => 'SURA ILIYOPITA';

  @override
  String get shareSelectedText => 'Shiriki maandishi uliyochagua';

  @override
  String get selectTextFirst => 'Chagua maandishi kwanza';

  @override
  String get shareAsDiscussionDescription =>
      'Shiriki kama chapisho katika majadiliano';

  @override
  String get shareStoryToFriendDescription => 'Tuma hadithi kama ujumbe';

  @override
  String get selectTextToShare => 'Chagua maandishi ya kushiriki';

  @override
  String get autoArrange => 'Panga Kiotomatiki';

  @override
  String get factionPowerInfluence => 'Nguvu na Maadili ya Ushawishi';

  @override
  String get factionPower => 'Nguvu';

  @override
  String get factionInfluence => 'Ushawishi';

  @override
  String get factionLeader => 'Kiongozi wa kikundi';

  @override
  String get factionLeaderRole => 'Kiongozi';

  @override
  String get factionNoLeaderSelected => 'Hakuna Kiongozi Aliyechaguliwa';

  @override
  String get factionNoLeader => 'Hakuna Kiongozi';

  @override
  String get factionNoMembers => 'Bado hakuna wanachama katika kikundi hiki.';

  @override
  String factionPowerPercent(String value) {
    return 'Nguvu ya Makundi: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Ushawishi: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Kiongozi: $name';
  }

  @override
  String get factionPowerLabel => 'Nguvu';

  @override
  String get factionInfluenceLabel => 'Ushawishi';

  @override
  String get timelineDateLabel => 'Tarehe / Saa';

  @override
  String get mapLoadError => 'Ramani haikuweza kupakiwa (CORS / Mtandao)';

  @override
  String get mapCartographyPanel => 'JOPO LA KATOGRAFI';

  @override
  String get mapAllLocations => 'Maeneo Yote';

  @override
  String get mapNoLocationsFound => 'Hakuna maeneo yaliyopatikana.';

  @override
  String get mapPinLocationType => 'Aina ya Mahali';

  @override
  String get mapPinDefault => 'Kiwango cha Kawaida';

  @override
  String get mapPinCastle => 'Ngome / Ngome';

  @override
  String get mapPinCity => 'Jiji / Makazi';

  @override
  String get mapPinForest => 'Msitu/Mkoa';

  @override
  String get mapPinDungeon => 'Shimoni / Pishi';

  @override
  String get mapPinTemple => 'Hekalu / Eneo Takatifu';

  @override
  String get relationTreeView => 'Mti wa Familia';

  @override
  String get relationNetworkView => 'Mtandao wa Mahusiano';

  @override
  String generationLevel(int level) {
    return 'Kizazi $level';
  }

  @override
  String get spouse => 'Mwenzi';

  @override
  String get siblings => 'Ndugu';

  @override
  String get descendants => 'Wazao';

  @override
  String get ancestors => 'Wahenga';

  @override
  String get familyTreeTab => 'Mti wa Familia';

  @override
  String get moreFamilyTrees => 'Zaidi';

  @override
  String get createFamilyTree => 'Unda Mti wa Familia';

  @override
  String get familyTreeName => 'Jina la Familia';

  @override
  String get familyTreeNameHint => 'k.m. Familia ya Crawley';

  @override
  String get addFamilyMember => 'Ongeza Mwanachama';

  @override
  String get editFamilyMember => 'Hariri Mwanachama';

  @override
  String get memberName => 'Jina';

  @override
  String get memberNameHint => 'Ingiza jina la mtu';

  @override
  String get relatedTo => 'Kuhusiana Na';

  @override
  String get relationLabelTitle => 'Uhusiano';

  @override
  String get relationLabelHint => 'k.m. Mwana, Binti, Mchumba, Mjukuu ...';

  @override
  String get familyFounder => 'Mwanzilishi wa Familia';

  @override
  String get noFamilyTreesYet => 'Bado hakuna miti ya familia iliyoundwa.';

  @override
  String get noMembersYet =>
      'Bado hakuna wanachama kwenye mti huu.\nAnza kwa kuongeza mwanzilishi.';

  @override
  String get deleteFamilyTree => 'Futa Mti wa Familia';

  @override
  String get deleteMember => 'Futa Mwanachama';

  @override
  String get familyTreeDeleteConfirm =>
      'Je, una uhakika unataka kufuta familia hii na wanafamilia wote?';

  @override
  String get memberDeleteConfirm =>
      'Je, una uhakika unataka kufuta mwanachama huyu?';

  @override
  String get familyTreeCreated => 'Mti wa familia umeundwa.';

  @override
  String get selectNone => 'Hakuna (Mzizi wa babu)';

  @override
  String get founderLabel => 'Mwanzilishi';

  @override
  String get swipeUpDiscover => 'Telezesha kidole juu ili kugundua';

  @override
  String get postSaved => 'Chapisho limehifadhiwa!';

  @override
  String get postUnsaved => 'Chapisho limeondolewa kutoka kwa kuhifadhiwa.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Swipes za Kila Siku Kushoto: $count';
  }

  @override
  String get matchEveryone => 'Kila mtu';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Maslahi ya Pamoja: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Ladha ya Hadithi Zilizoshirikiwa ✍️';

  @override
  String get authorCompatibility => 'Utangamano wa Mwandishi ✨';

  @override
  String get itsAMatch => 'NI MECHI! 🎉';

  @override
  String get icebreakerPrompt =>
      'Kivunja barafu: Waulize:\n\"Ni nini kinachokuhimiza zaidi unapoandika?\" ✍️';

  @override
  String get addBook => 'Ongeza Kitabu';

  @override
  String get matchProfilePreviewReason => 'Onyesho la Kuchungulia Wasifu ✨';

  @override
  String get profileDefaultName => 'Jina';

  @override
  String get genrePsychology => 'Saikolojia';

  @override
  String get genrePersonalGrowth => 'Ukuaji wa kibinafsi';

  @override
  String get focusModeTitle => 'Hali ya Kuzingatia (Pomodoro)';

  @override
  String get focusModeTooltip => 'Hali ya Kuzingatia (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Weka wakati wako wa kusoma na uendelee kuzingatia. Utapata XP 25 wakati umekwisha!';

  @override
  String get focusModeComplete =>
      'Umemaliza Kuzingatia Modi! Umejishindia 25 XP.';

  @override
  String get focusModeCongrats => 'Hongera!';

  @override
  String get focusModeClose => 'Funga';

  @override
  String get focusModePause => 'Sitisha';

  @override
  String get focusModeResume => 'Endelea';

  @override
  String get focusModeStop => 'Acha';

  @override
  String get focusModeTestLabel => 'Sekunde 10 (Hali ya Mtihani)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Dak';
  }

  @override
  String get messagesTab => 'Ujumbe';

  @override
  String get newDiscussion => 'MJADALA MPYA';

  @override
  String get filters => 'VICHUJIO';

  @override
  String get allPosts => 'Machapisho Yote';

  @override
  String get popularTopics => 'Mada Maarufu';

  @override
  String get myPosts => 'Machapisho Yangu';

  @override
  String get communityFeed => 'Mlisho wa Jumuiya';

  @override
  String get searchDiscussionsHint => 'Tafuta mijadala...';

  @override
  String get popupAnnouncements => 'Matangazo Ibukizi';

  @override
  String get popupAnnouncementsDesc =>
      'Dhibiti madirisha ibukizi ya matangazo yanayoonyeshwa kwa watumiaji kwenye uzinduzi wa programu na wavuti.';

  @override
  String get newPopupAnnouncement => 'Tangazo Jipya Ibukizi';

  @override
  String get editPopupAnnouncement => 'Badilisha Tangazo';

  @override
  String get popupTitle => 'Kichwa cha Tangazo';

  @override
  String get popupMessage => 'Ujumbe wa Tangazo';

  @override
  String get popupImageUrl => 'URL ya Picha ya Bango (Si lazima)';

  @override
  String get popupButtonText => 'Maandishi ya Kitufe';

  @override
  String get popupActionUrl => 'Kiungo cha Kitendo (URL - Hiari)';

  @override
  String get popupActiveDays => 'Muda wa Kuonyesha';

  @override
  String get popupPlatform => 'Jukwaa Lengwa';

  @override
  String get popupAllPlatforms => 'Majukwaa Yote';

  @override
  String get popupOnlyMobile => 'Simu ya Mkononi pekee';

  @override
  String get popupOnlyWeb => 'Mtandao pekee';

  @override
  String get popupPublishNow => 'Chapisha Sasa';

  @override
  String get popupAutoTranslateAll => 'Tafsiri kwa Lugha Zote';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Imefasiriwa kiotomatiki katika lugha 13! Angalia vichupo vya kukagua.';

  @override
  String get popupPreview => 'Hakiki';

  @override
  String get popupPreviewMode => 'Hali ya Hakiki (Jaribio la Msimamizi)';

  @override
  String get popupStatistics => 'Takwimu';

  @override
  String get popupViews => 'Maoni';

  @override
  String get popupClicks => 'Mibofyo';

  @override
  String get popupCtr => 'Kiwango cha Kubofya (CTR)';

  @override
  String get popupRemainingDays => 'Muda Uliosalia';

  @override
  String get popupUnlimited => 'Isiyo na kikomo / isiyo na kikomo';

  @override
  String get popupResetStats => 'Weka upya Takwimu';

  @override
  String get popupDeleteConfirm =>
      'Je, una uhakika unataka kufuta tangazo hili?';

  @override
  String get popupResetStatsConfirm =>
      'Je, una uhakika unataka kuweka upya vihesabio vya takwimu?';

  @override
  String get popupNoAnnouncements =>
      'Bado hakuna matangazo ibukizi yaliyoongezwa.';

  @override
  String get popupInspectNow => 'Kagua Sasa';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Ili kujisajili kwa mwandishi na kufikia maudhui yanayolipiwa, tafadhali tumia programu ya simu ya Codex.';

  @override
  String get subscriptionRequiredNotice =>
      'Ombi la usajili halijaidhinishwa au linatumika.';

  @override
  String get directMessages => 'Ujumbe wa moja kwa moja';

  @override
  String get selectChatToStart =>
      'Chagua mazungumzo kutoka kwenye orodha ili kuanza kupiga gumzo.';

  @override
  String get searchChats => 'Tafuta gumzo au watumiaji...';

  @override
  String get typeYourMessage => 'Andika ujumbe...';

  @override
  String get onlineNow => 'Mtandaoni';

  @override
  String get adminPortal => 'Tovuti ya Usimamizi wa Codex';

  @override
  String get adminPortalSubtitle =>
      'Kamilisha mfumo, yaliyomo na kituo cha usimamizi wa watumiaji';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Futa Hadithi';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Hutuma arifa za maua ya emoji kulingana na lugha ya kifaa cha watumiaji.';

  @override
  String get profilBasariylaTamamlandi => 'Wasifu umekamilika!';

  @override
  String get yetkisizErisim => '⛔ UPATIKANAJI BILA KIBALI';

  @override
  String get yeniHikayeBaslat => 'Anzisha Hadithi Mpya';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Picha kubwa ambayo itaonekana juu ya wasifu wako. Inayopendekezwa: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Arifa imetumwa kuhesabu mtumiaji!';

  @override
  String get buHikayeYetiskinIcerik =>
      'Hadithi hii ina maudhui ya watu wazima.';

  @override
  String get gider => 'GHARAMA';

  @override
  String get dugumKaydedildi => 'Node imehifadhiwa.';

  @override
  String get str1Bolum => 'Kipindi 1';

  @override
  String get yeniBolumYaz => 'Andika Sura Mpya';

  @override
  String get hikayeYayinlansinMi => 'Ungependa Kuchapisha Hadithi?';

  @override
  String get kanalBulunamadi => 'Kituo hakijapatikana.';

  @override
  String get str7Gun1Hafta => 'Siku 7 (Wiki 1)';

  @override
  String get hataNexterror => 'Hitilafu: next.error';

  @override
  String get paraKazanmaSatinAlma => 'Kupata pesa, ununuzi na majukumu';

  @override
  String get istatistiklerSifirlandi => 'Takwimu zimewekwa upya.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Bado hakuna maoni.\\nKuwa wa kwanza kutoa maoni!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Usogezaji Mahiri Bila Mikono';

  @override
  String get bolumBasligiYazin => 'Andika Kichwa cha Sehemu...';

  @override
  String get hikayeyiSil1 => 'FUTA HADITHI';

  @override
  String get bosBolumEkle => 'Ongeza Sehemu Tupu';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Huwezi kutuma zawadi kwa hadithi yako mwenyewe!';

  @override
  String get ortalamaOkumaSuresi => 'WASTANI WA MUDA WA KUSOMA';

  @override
  String get kapakFotografiGuncellendi => 'Picha ya jalada imesasishwa!';

  @override
  String get buHikayeIcinHediye =>
      'Kipengele cha kutuma zawadi hakitumiki kwa hadithi hii.';

  @override
  String get henuzTartismaBulunmuyor => 'Bado hakuna majadiliano.';

  @override
  String get girisYapmalisiniz => 'Lazima uingie.';

  @override
  String get sihirbazMaceraniziHazirladi => 'Mchawi ametayarisha matukio yako!';

  @override
  String get magazaUrunIdSku => 'Kitambulisho cha Bidhaa cha Hifadhi (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'TUMA TAARIFA KWA WATUMIAJI WOTE';

  @override
  String get bolumleriYonet => 'Dhibiti Sehemu';

  @override
  String get girisYapmanizGerekiyor => 'Unahitaji kuingia';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Unapoongeza nodi, ramani ya barabara itaundwa kiotomatiki.';

  @override
  String get islemYapiliyor => 'Muamala unaendelea...';

  @override
  String get ulkeDagilimi => '🌍 MGAWANYO WA NCHI';

  @override
  String get tarihformatdatedata => 'TAREHE: _formatDate(data[';

  @override
  String get metinKopyalandi => 'Maandishi yamenakiliwa';

  @override
  String get secenekI1Orn => 'Chaguo i + 1 (Mf: Sogeza kushoto)';

  @override
  String get profilFotografi => 'Picha ya Wasifu';

  @override
  String get sonGuncellenen => 'Ilisasishwa Mwisho';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'Faili ya sauti imepakiwa kwa mafanikio.';

  @override
  String get buyut => 'kupanua';

  @override
  String get hikayeBasariylaSilindi => 'Hadithi imefutwa.';

  @override
  String get henuzKullaniciDilVerisi =>
      'Bado hakuna data ya lugha ya mtumiaji.';

  @override
  String get codexYoneticiKonsolu => 'Codex Admin Console';

  @override
  String get str30Gun1Ay => 'Siku 30 (Mwezi 1)';

  @override
  String get sesEsleme => 'Kulinganisha Sauti';

  @override
  String get pleaseSelectAChannel => 'Tafadhali chagua picha ya kituo';

  @override
  String get coinMiktari => 'KIASI CHA SARAFU';

  @override
  String get siralamayiGuncelle => 'Sasisha Nafasi';

  @override
  String get str2026CodexTumHaklari => '© 2026 Codex. Haki zote zimehifadhiwa.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Kura yako imesajiliwa kwa ufanisi! Hatima ya hadithi inaamuliwa.';

  @override
  String get gelir => 'MAPATO';

  @override
  String get birMesajYazinGondermek =>
      'Andika ujumbe... (Ingiza ili kutuma, Shift+Enter kwa laini mpya)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Dhibiti usalama wa akaunti yako na mapendeleo ya mtumiaji.';

  @override
  String get profilFotografiGuncellendi => 'Picha ya wasifu imesasishwa!';

  @override
  String get profiliGor => 'Tazama Wasifu';

  @override
  String get gelismisOzellikler => 'SIFA ZA JUU';

  @override
  String get sekmeBulunamadi => 'Kichupo hakijapatikana';

  @override
  String get appleGirisHatasiE => 'Hitilafu ya Kuingia kwa Apple: e';

  @override
  String get profiliGoruntule => 'Tazama Wasifu';

  @override
  String get detayIcinTikla => 'Bofya kwa maelezo';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Washa/zima vipengele vya AI kwa watumiaji wote.';

  @override
  String get str1BuradanBasla => '1. ANZA HAPA';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Je, una uhakika unataka kuondoka kwenye akaunti yako?';

  @override
  String get ornekAlintiEkle => '🎲 Ongeza Mfano wa Nukuu';

  @override
  String get str3Gun => 'Siku 3';

  @override
  String get hikayeDallanmaHaritasi => 'Ramani ya Matawi ya Hadithi';

  @override
  String get enCokOkunan10 => 'Hadithi 10 Bora Zinazosomwa Zaidi';

  @override
  String get yazarVeyaKullaniciAra => 'Tafuta mwandishi au mtumiaji...';

  @override
  String get buyuMaceraOkulVe => 'Uchawi, matukio, shule na ulimwengu unaozama';

  @override
  String get ornCodex32Buyuk => 'Mf: Kodeksi 3.2 Sasisho Kuu!';

  @override
  String get yeniBolumOlusturVe => 'Unda na Uweke Sehemu Mpya';

  @override
  String get otomatikTaslakOlusturur => 'Huunda rasimu kiotomatiki';

  @override
  String get yorumunuzuYazin => 'Andika maoni yako...';

  @override
  String get lutfenBirHikayeSecin => 'Tafadhali chagua hadithi.';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'Chapisha kama hadithi inayolipwa';

  @override
  String get degistir => 'Badilika';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Arifa iliyotumwa kuhesabu mtumiaji katika lugha[selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi =>
      'Hakuna faili zilizopatikana za kucheza';

  @override
  String get yoneticiPaneliniAc => 'Fungua Paneli ya Msimamizi';

  @override
  String get siralama => 'Mpangilio';

  @override
  String get henuzMesajinizYok => 'Bado huna ujumbe';

  @override
  String get str10801620Onerilir => '1080×1620 ilipendekezwa';

  @override
  String get okumaHizi => 'Kasi ya Kusoma';

  @override
  String get lutfenEnAzBir =>
      'Tafadhali jaza kichwa na maandishi ya tangazo katika angalau lugha moja.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Kiungo cha Rufaa (URL - Kawaida kwa Lugha Zote)';

  @override
  String get str14Gun2Hafta => 'Siku 14 (Wiki 2)';

  @override
  String get str10Bolum => 'Vipindi 10';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'Bado hakuna data ya jinsia.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Sheria za jukwaa, masharti ya matumizi na sera za faragha.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Ishara ya mduara ambayo itaonekana katika hadithi na maoni yako.';

  @override
  String get sehirDagilimi => '🏙️ USAMBAZAJI WA JIJI';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Inatuma arifa kwa watumiaji wote.';

  @override
  String get tumHayaletVerileriSiler =>
      'Hufuta data zote za ghost na kusawazisha kaunta kwa data halisi.';

  @override
  String get altin => 'Dhahabu';

  @override
  String get enCokBegenilen => 'Zilizopendwa Zaidi';

  @override
  String get magazaUrunId => 'KITAMBULISHO CHA BIDHAA HIFADHI';

  @override
  String get enFazla2Secenek => 'Chaguo 2 za juu zaidi';

  @override
  String get kisaBirAltNot => 'Unaweza kuongeza tanbihi fupi au muktadha.';

  @override
  String get kapakResmiSec => 'Chagua Picha ya Jalada';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Maandishi ya tangazo yataonyeshwa kwa watumiaji...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Je, una uhakika unataka kufuta sehemu hii? Kitendo hiki hakiwezi kutenduliwa.';

  @override
  String get nasilYapilir => 'Jinsi gani?';

  @override
  String get dileOzelBildirim => 'ILANI MAALUM';

  @override
  String get fotografYuklenemediE => 'Imeshindwa kupakia picha: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Sehemu mpya iliyoundwa na kuunganishwa: Kishika nafasiKichwa';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Bado hakuna ujumbe uliotumwa kwa kituo.';

  @override
  String get ozelBirArkaPlan =>
      'Pakia picha ya mandharinyuma maalum au ubadilishe viwango vya rangi kukufaa.';

  @override
  String get yeniDuyuru => 'TANGAZO JIPYA';

  @override
  String get str90Gun3Ay => 'Siku 90 (Miezi 3)';

  @override
  String get duyuruSilindi => 'Tangazo limefutwa.';

  @override
  String get hataSnapshoterror => 'Hitilafu: snapshot.error';

  @override
  String get yorumGonderilemedi => 'Maoni hayakuweza kutumwa.';

  @override
  String get duyuruyuSil => 'Futa Tangazo';

  @override
  String get buHikayeyeIlkYorumu =>
      'Kuwa wa kwanza kutoa maoni juu ya hadithi hii!';

  @override
  String get ilkBolumuYaz => 'Andika Sura ya Kwanza';

  @override
  String get gelismisDuzenleyici => 'Mhariri wa hali ya juu';

  @override
  String get bildirimIcerigi => 'Maudhui ya Arifa';

  @override
  String get bolumBasligi => 'Kichwa cha Sehemu...';

  @override
  String get buHikayeninTelifHaklari => 'Hakimiliki za hadithi hii ni zangu.';

  @override
  String get coinMiktari1 => 'Kiasi cha Sarafu';

  @override
  String get sesEslemeleriKaydedildi => 'Ulinganisho wa sauti umerekodiwa!';

  @override
  String get str3YazarNotuAciklama =>
      '3. Dokezo / Maelezo ya Mwandishi (Si lazima)';

  @override
  String get kirpBaslangic => 'Punguza Anza';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Pata pesa kutokana na kazi zako, ongeza hadhi yako ya mwandishi na ushiriki katika matukio.';

  @override
  String get enCokOkunan => 'Iliyosomwa Zaidi';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Tangazo la pop-up la lugha nyingi limechapishwa kwa mafanikio!';

  @override
  String get sesliOkumaTts => 'Soma kwa sauti (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (sarafuSym)';

  @override
  String get onizleTest => 'Hakiki (Jaribio)';

  @override
  String get ceviriHatasiE => 'Hitilafu ya tafsiri: e';

  @override
  String get hataE => 'Hitilafu: e';

  @override
  String get sesDosyasiSecilirkenHata =>
      'Hitilafu katika kuchagua faili ya sauti: e';

  @override
  String get konumAlinamadiE => 'Imeshindwa kupata eneo: e';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'Matengenezo huhifadhi data ya mfuatano.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Imewasilishwa kwa watumiaji wote.';

  @override
  String get anaSayfayaDon => 'Rudi kwa Ukurasa wa Nyumbani';

  @override
  String get yeniSohbetBaslat => 'Anzisha Gumzo Jipya';

  @override
  String get satis => 'MAUZO';

  @override
  String get vazgec => 'Ghairi';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Andika sentensi ngumu au nukuu ambayo itavutia umakini wa wasomaji.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Pata toleo jipya la matumizi bila matangazo, vipindi vya kipekee na zaidi.';

  @override
  String get koleksiyonAdi => 'Jina la mkusanyiko...';

  @override
  String get yeniYorum => 'Maoni Mapya';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Hadithi yako itaonekana kwa wasomaji. Je, ungependa kuendelea?';

  @override
  String get kucult => 'kupunguza';

  @override
  String get sistemOnarildiResult => '✅ Mfumo Umerekebishwa: matokeo[';

  @override
  String get topluSistemMesaji => 'Ujumbe wa Mfumo wa Wingi';

  @override
  String get str365Gun1Yil => 'Siku 365 (Mwaka 1)';

  @override
  String get burasiHenuzBaglanmadi => 'Mahali Hapa Bado Hajaunganishwa!';

  @override
  String get dileOzelTopluBildirim => 'Arifa ya Wingi ya Lugha Maalum';

  @override
  String get mesajIcerigi => 'Maudhui ya Ujumbe';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Vipindi unavyoweza kusikiliza kutoka kwa waigizaji wakuu wa sauti';

  @override
  String get ayarlarYakindaEklenecek => 'Mipangilio itaongezwa hivi karibuni';

  @override
  String get simdiYukselt => 'BONYEZA SASA';

  @override
  String get yorumBegenisi => 'Maoni Yanayopendeza';

  @override
  String get oynatmaHatasiE => 'Hitilafu ya uchezaji: e';

  @override
  String get gorselAfisUrlIstege =>
      'URL ya Picha / Bango (Si lazima - Kawaida)';

  @override
  String get hemenBaslayalim => 'Tuanze Sasa!';

  @override
  String get gecersizGorselUrl => '⚠️ URL ya Picha si Sahihi';

  @override
  String get ileri => 'Mbele';

  @override
  String get gumus => 'Fedha';

  @override
  String get yazarlar => 'Waandishi';

  @override
  String get siteyeDon => 'Rudi kwenye Tovuti';

  @override
  String get destekYaniti => 'Majibu ya Msaada';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'Shiriki manukuu katika mpasho wa ugunduzi';

  @override
  String get str1HikayeBaglantisiIstege => '1. Kiungo cha Hadithi (Si lazima)';

  @override
  String get usernameStreakGunSeri =>
      '@jina la mtumiaji • 🔥 mfululizo wa siku ya mfululizo • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Inasasishwa kiotomatiki kila mwezi';

  @override
  String get ornIncele => 'Kwa mfano: Mapitio';

  @override
  String get yetiskinIcerik18 => 'Maudhui ya Watu Wazima (18+)';

  @override
  String get yorumunuzGonderildi => 'Maoni yako yametumwa!';

  @override
  String get baskaBirHikayedenIlham => 'Imehamasishwa na hadithi nyingine';

  @override
  String get baslikVeIcerikBos => 'Kichwa na maudhui hayawezi kuwa tupu!';

  @override
  String get lutfenOnceBirDilde =>
      'Tafadhali andika kichwa na ujumbe katika lugha moja kwanza, kisha utafsiri kiotomatiki.';

  @override
  String get herkeseGonder => 'TUMA KWA KILA MTU';

  @override
  String get kapakFotografi => 'Picha ya Jalada';

  @override
  String get cikar => 'RIBA';

  @override
  String get henuzYasVerisiBulunmuyor => 'Bado hakuna data ya umri.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Kichwa (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'Tafadhali weka maandishi ya nukuu au kivutio.';

  @override
  String get mesajiniz => 'Ujumbe wako...';

  @override
  String get hataOlustuE => 'Hitilafu ilitokea: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Arifa zinatumwa...';

  @override
  String get yalnizcaCodex => 'Codex pekee';

  @override
  String get toplulugunEnCokOkudugu =>
      'Hadithi ambazo jamii husoma na kuzizungumzia zaidi';

  @override
  String get ortakliktanCikar => 'Ondoka kwa Ushirikiano';

  @override
  String get bolumKaydedildi => 'Kipindi kimerekodiwa';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Fikia usimamizi wa mfumo, udhibiti, fedha na zana za maonyesho.';

  @override
  String get alintilandi => 'Imenukuliwa';

  @override
  String get dahaFazlaGor => 'Tazama Zaidi';

  @override
  String get sihirbazlaBaslaGiris2 => 'Anza na Mchawi (Intro + 2 Endings)';

  @override
  String get str1Gun => 'Siku 1';

  @override
  String get gorselGonder => 'Tuma Picha';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'HAKUNA MAOMBI YA KUJIANDIKISHA YANAYOSUBIRI.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Hadithi za Sauti na Masimulizi';

  @override
  String get bolumSilindi => 'Sehemu imefutwa';

  @override
  String get ornHarikaHaber => 'Kwa mfano: Habari Njema! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Eleza hadithi yako na ushiriki na ulimwengu';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Gundua, andika na ushiriki hadithi zako.';

  @override
  String get hikayeyiGoruntule => 'Tazama Hadithi';

  @override
  String get bildirimBasligi => 'Kichwa cha Arifa';

  @override
  String get ornYeniBolumYayinlandi =>
      'Kwa mfano: Kipindi kipya kimetolewa, kisome sasa! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari => 'Waandishi wapya wa jamii';

  @override
  String get silinecek => 'Itafutwa';

  @override
  String get buPaneleErismekIcin => 'Lazima uingie ili kufikia paneli hii.';

  @override
  String get str2AlintiTeaserMetni => '2. Maandishi ya Nukuu na Kichochezi';

  @override
  String get henuzAktifOkurVerisi => 'Bado hakuna data amilifu ya msomaji.';

  @override
  String get tirnakIcineAl => '❝ Iambatanishe katika manukuu';

  @override
  String get ornBolum4 => 'Mfano: Sura ya 4';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ Tangazo la lugha nyingi limesasishwa!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ hesabu ya mtumiaji iliyosasishwa, iliyorekebishwa ambayo haipo!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Lulu zilizofichwa na alama za juu zinazosubiri kugunduliwa';

  @override
  String get fiyat => 'BEI (\\)';

  @override
  String get kirpBitisSil => 'Punguza Mwisho (Futa)';

  @override
  String get kapsamliSistemOnarimi => 'Urekebishaji wa Mfumo wa Kina';

  @override
  String get romanVeyaOykuKurgusu => 'Unda riwaya au hadithi fupi';

  @override
  String get str4GorselDegradeTasarimi => '4. Muundo wa Visual & Gradient';

  @override
  String get henuzBolumEklenmemis => 'Bado hakuna sura zilizoongezwa.';

  @override
  String get lutfenBirAlintiVeya1 => 'Tafadhali andika nukuu au ukungu.';

  @override
  String get teaserPaylas => 'Shiriki Teaser';

  @override
  String get monetizationAndResponsibilities =>
      'Kupata pesa, ununuzi na majukumu';

  @override
  String get voiceMappingsSaved => 'Ulinganisho wa sauti umerekodiwa!';

  @override
  String get storyLinkOptional => '1. Kiungo cha Hadithi (Si lazima)';

  @override
  String get quoteTeaserTextTitle => '2. Maandishi ya Nukuu na Kichochezi';

  @override
  String get writeCatchySentenceOrQuote =>
      'Andika sentensi ngumu au nukuu ambayo itavutia umakini wa wasomaji.';

  @override
  String get authorNoteOptional =>
      '3. Dokezo / Maelezo ya Mwandishi (Si lazima)';

  @override
  String get addShortNoteOrContext =>
      'Unaweza kuongeza tanbihi fupi au muktadha.';

  @override
  String get imageAndGradientDesign => '4. Muundo wa Visual & Gradient';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Pakia picha ya mandharinyuma maalum au ubadilishe viwango vya rangi kukufaa.';

  @override
  String get copyrightBelongsToMe => 'Hakimiliki za hadithi hii ni zangu.';

  @override
  String get matureContent18 => 'Maudhui ya Watu Wazima (18+)';

  @override
  String get storyContainsMatureContent =>
      'Hadithi hii ina maudhui ya watu wazima.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Mfululizo wa kipekee ambao unaweza kusoma kwenye Codex pekee';

  @override
  String get mostReadAndDiscussedStories =>
      'Hadithi ambazo jamii husoma na kuzizungumzia zaidi';

  @override
  String get top10ReadStories => 'Hadithi 10 Bora Zinazosomwa Zaidi';

  @override
  String get audioStoriesAndNarrations => '🎙️ Hadithi za Sauti na Masimulizi';

  @override
  String get episodesNarratedByMasters =>
      'Vipindi unavyoweza kusikiliza kutoka kwa waigizaji wakuu wa sauti';

  @override
  String get magicAdventureSchoolUniverses =>
      'Uchawi, matukio, shule na ulimwengu unaozama';

  @override
  String get newShiningAuthorsOfCommunity => 'Waandishi wapya wa jamii';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Lulu zilizofichwa na alama za juu zinazosubiri kugunduliwa';

  @override
  String get manageAccountSecurityPreferences =>
      'Dhibiti usalama wa akaunti yako na mapendeleo ya mtumiaji.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Pata pesa kutokana na kazi zako, ongeza hadhi yako ya mwandishi na ushiriki katika matukio.';

  @override
  String get platformRulesTermsPrivacy =>
      'Sheria za jukwaa, masharti ya matumizi na sera za faragha.';

  @override
  String get accessAdminToolsAndFinance =>
      'Fikia usimamizi wa mfumo, udhibiti, fedha na zana za maonyesho.';

  @override
  String get startNewStory => 'Anzisha Hadithi Mpya';

  @override
  String get createNovelOrStoryPlot => 'Unda riwaya au hadithi fupi';

  @override
  String get shareQuoteInExploreFeed =>
      'Shiriki manukuu katika mpasho wa ugunduzi';

  @override
  String get supportReply => 'Majibu ya Msaada';

  @override
  String get invalidImageUrlWarning => '⚠️ URL ya Picha si Sahihi';

  @override
  String get incomeHeader => 'MAPATO';

  @override
  String get expenseHeader => 'INAENDA';

  @override
  String get salesHeader => 'SALE';

  @override
  String get bulkSystemMessage => 'Ujumbe wa Mfumo wa Wingi';

  @override
  String get sendsNotificationToAllUsers => 'Inatuma arifa kwa watumiaji wote.';

  @override
  String get languageSpecificBulkNotification =>
      'Arifa ya Wingi ya Lugha Maalum';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Hutuma arifa za maua ya emoji kulingana na lugha ya kifaa cha watumiaji.';

  @override
  String get updateRankings => 'Sasisha Nafasi';

  @override
  String get repairsRecordOrderData =>
      'Matengenezo huhifadhi data ya mfuatano.';

  @override
  String get comprehensiveSystemRepair => 'Urekebishaji wa Mfumo wa Kina';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Hufuta data zote za ghost na kusawazisha kaunta kwa data halisi.';

  @override
  String get coverPhotoLabel => 'Picha ya Jalada';

  @override
  String get coverPhotoDesc =>
      'Picha kubwa ambayo itaonekana juu ya wasifu wako. Inayopendekezwa: 1500x500px';

  @override
  String get profilePhotoLabel => 'Picha ya Wasifu';

  @override
  String get profilePhotoDesc =>
      'Ishara ya mduara ambayo itaonekana katika hadithi na maoni yako.';

  @override
  String get silverTier => 'fedha';

  @override
  String get goldTier => 'dhahabu';

  @override
  String get payAction => 'LIPA';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Kitendo hiki hakiwezi kutenduliwa. Hadithi yako, sura na wahusika wake zimefutwa kabisa.';

  @override
  String get sendAction => 'TUMA';

  @override
  String get quotedLabel => 'Imenukuliwa';

  @override
  String get likesLabel => 'kama';

  @override
  String get commentLikesLabel => 'Maoni Yanayopendeza';

  @override
  String get newReplyLabel => 'Jibu Jipya';

  @override
  String get chaptersHeader => 'SEHEMU';

  @override
  String get appearanceHeader => 'TAZAMA';

  @override
  String get libraryNav => 'maktaba';

  @override
  String get evetOkumaEkraninda => 'Ndiyo! Kwenye skrini ya kusoma';

  @override
  String get epikDunyalar => 'Ulimwengu wa Epic';

  @override
  String get kaldiginYerdenDevamEt => 'Endelea Ulipoishia';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Wakati ulikuwa udanganyifu; Tulikuwa nafsi mbili zilizopotea katika udanganyifu huo.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Ili kuhariri mipangilio ya bei, lazima kwanza uwe umechapisha kazi asili iliyolipiwa kutoka kwa tovuti ya mwandishi.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Huenda ukahitaji kuipata kutoka au kwa urahisi MainScreen';

  @override
  String get sifremiUnuttum => 'Je, umesahau nenosiri langu?';

  @override
  String get kalbimeDanisirim => 'Nashauri moyo wangu';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Ulimwengu wa Hadithi ni sehemu maalum ambayo hukuruhusu kuelezea kwa undani ulimwengu wa hadithi. Ina vichupo vitatu:\\n\\n• Wahusika: Wasifu, sifa na uhusiano wa wahusika katika hadithi.\\n• Ulimwengu na Kamusi: Masharti, maeneo na dhana mahususi kwa hadithi.\\n• Rekodi ya matukio: Mpangilio wa matukio katika hadithi.\\n\\nKwenye ukurasa wa maelezo ya hadithi.';

  @override
  String get tartismaCodex => 'Majadiliano - Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Sura';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Hitilafu ya beji ya uandishi: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.kitambulisho cha mtumiaji';
  }

  @override
  String get performansMetrikleri => 'VIPIMO VYA UTENDAJI';

  @override
  String get hikayeDiliniSecin => 'Chagua lugha ya hadithi';

  @override
  String get maceraVeKesif => 'Adventure na utafutaji';

  @override
  String get baglanmadi => 'Haijaunganishwa!';

  @override
  String get islemIptalEdildi => 'Muamala umeghairiwa.';

  @override
  String get googlePlayStoreGuvenli => 'Malipo Salama ya Duka la Google Play';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Mtumiaji Aliyesajiliwa';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Wakati wa mwisho lazima uwe kabla ya kuanza!';

  @override
  String get kuslar => 'ndege';

  @override
  String get ispanya => 'Uhispania';

  @override
  String get ctrOrani => 'Kiwango cha biashara cha CTR';

  @override
  String get premium => 'Inalipiwa\\';

  @override
  String get hizliGecildi => 'ILIKUWA KASI';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Fungua kwa $coinCost Sarafu';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Imeongezwa: $widget.currentEffects!.urefu';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Hitilafu ya kidhibiti ujumbe wa usuli: $e';
  }

  @override
  String get topluAlimIndirimiTum =>
      'Punguzo la Ununuzi wa Wingi (Kitabu Kizima)';

  @override
  String get aytugCan => 'Aytug Can';

  @override
  String get empatiVeSefkat => 'Huruma na huruma';

  @override
  String get yetersizBakiyeVeyaBir => 'Pesa haitoshi au hitilafu imetokea.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Tengeneza sehemu hii kwa wateja wako pekee.';

  @override
  String get codexCoinPackage => 'Kifurushi cha Sarafu ya Codex';

  @override
  String get muzikZatenCaliyor => 'Muziki tayari unachezwa.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfailiCheckWrapper Debug: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Ripoti za mauzo';

  @override
  String get subscriptionpricecoins => 'usajiliPriceCoins';

  @override
  String get goToProfileSettings =>
      'Nenda kwenye Wasifu > Mipangilio > Lugha ili kubadilisha kati ya Kituruki, Kiingereza na lugha zingine zinazotumika.';

  @override
  String get hakkimizda => 'Kuhusu sisi';

  @override
  String get kategori => 'Kategoria';

  @override
  String get guvendigimInsanlaraSorarim => 'Nauliza watu ninaowaamini';

  @override
  String get kalpCarpintisi => 'Mapigo ya Moyo';

  @override
  String get sistemTemaAyarlari => 'Mipangilio ya Mfumo na Mandhari';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Kasi';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Sarafu';
  }

  @override
  String get butonuylaErisebilirsiniz => 'Unaweza kuipata kwa kitufe.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Ikiwa huoni barua pepe kwenye kikasha chako, tafadhali angalia folda yako ya **Barua Taka**.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.katikaSiku zilizopita';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Je, ungechagua silaha gani kwenye vita?';

  @override
  String get insanSesiniOnPlana => 'Huleta sauti ya mwanadamu mbele';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'Ili kuunda hadithi yako ya kwanza';

  @override
  String get aylikAbonelik => 'usajili wa kila mwezi';

  @override
  String get gonderiniYenidenPaylasti => '] alishiriki upya chapisho lako.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Hitilafu Maarufu ya Utiririshaji: $e';
  }

  @override
  String get istatistiklerPerformans => 'Takwimu na Utendaji';

  @override
  String get butonunuKullanin => 'Tumia kitufe.';

  @override
  String get morRuya => 'Ndoto ya Zambarau';

  @override
  String get ruyalarindaNeGorursun => 'Unaona nini katika ndoto zako?';

  @override
  String get liderBenYonetirim => 'Kiongozi - ninaongoza';

  @override
  String get studyoYankisi => 'Echo ya Studio';

  @override
  String get yazarinMelekYatirimcisiOl => 'Kuwa Mwekezaji Malaika wa Mwandishi';

  @override
  String get str45CodexCoinsCredited =>
      'Sarafu 45 za Codex huwekwa kwenye akaunti yako kiotomatiki kila mwezi.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Unaweza kufikia arifa zako kutoka kwa ikoni ya kengele kwenye upau wa juu. Utapokea arifa za matukio kama vile wafuasi wapya, vipindi vilivyopendwa, maoni na mechi.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Anza kuandika sura zako kwa kuchagua mojawapo ya umbizo. Unaweza kuunda maandishi yako na kihariri cha maandishi cha hali ya juu.';

  @override
  String get baskalariniKorumayaCalisirim => 'Ninajaribu kuwalinda wengine';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Bado hujaandika sehemu hii ya hadithi...';

  @override
  String get digerBelirtilmemis => 'Nyingine / Haijabainishwa';

  @override
  String get hikayeTamamlandiMi => 'Je! Hadithi Imekamilika?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Hitilafu katika kuleta wasifu: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Unaweza kufuta kabisa akaunti yako kutoka kwa Wasifu > Mipangilio > Usimamizi wa Akaunti. Uthibitishaji wa nenosiri unahitajika ili kufutwa. Hatua hii haiwezi kutenduliwa na hadithi, maoni na data zako zote zitafutwa kabisa.';

  @override
  String get abonelikBasarili => 'Usajili umefaulu!';

  @override
  String get esi => 'mke';

  @override
  String get sirlar => 'siri';

  @override
  String get enKaliteliGorunumIcin =>
      'Kwa mwonekano bora zaidi, tunapendekeza kuchagua picha iliyo na uwiano wa 1:1 (Mraba) na angalau 1080x1080px kwa ukubwa.';

  @override
  String get rusca => '🇷🇺 Kirusi (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'Maelezo Mafupi (Muhtasari / Blurb)';

  @override
  String get kalkisaSonOnSaniye =>
      'Sekunde kumi kabla ya kuondoka. Sikutazama nyuma hadi ulimwengu ukawa nukta ndogo ya samawati chini. Tulikuwa watu wa mwisho kuwa hai.';

  @override
  String get ogle => 'mchana';

  @override
  String get eserUcretlendirmesi => 'Bei ya Kazi';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.siku zilizobaki';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'HAIJAUNGANISHWA NA MAHALI POPOTE (Gusa ili uchague)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Wawekezaji wa Malaika wa Hadithi (Ukuta wa Bosi)';

  @override
  String get yonetimPaneli => 'Jopo la Utawala';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'Barua pepe ya uthibitishaji imetumwa tena. Tafadhali angalia kisanduku pokezi chako.';

  @override
  String get yeniProfilCercevenAktif => 'Fremu yako mpya ya wasifu inatumika!';

  @override
  String get karanlikOrmanaDogruKossun => 'Hebu akimbie kuelekea msitu wa giza';

  @override
  String get yasSiniri => 'Kikomo cha Umri';

  @override
  String get kategori1 => 'KAtegoria *';

  @override
  String get seftali => '🍑 Peach';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'mafanikio';

  @override
  String get ispanyolcaEs => 'Kihispania (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Matangazo yote yanaondolewa, uzoefu wa kusoma bila kukatizwa.';

  @override
  String get ortalamaOkunmaHikaye => 'WASTANI USOMAJI / HADITHI';

  @override
  String get derinSulardaGecenBir =>
      'Mapambano ya kuishi katika maji ya kina kirefu.';

  @override
  String get cevrimici => ') • Mtandaoni';

  @override
  String get gecmistenSil => 'Futa kutoka kwa Historia';

  @override
  String get sosyalMedyaBaglantilar => 'Mitandao ya Kijamii na Viungo';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle iko hewani! Anza kusoma sasa.';
  }

  @override
  String get userProfileSynced => '👤 Wasifu wa mtumiaji ulisawazishwa';

  @override
  String get kapakResmi => 'PICHA YA JALADA';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Wasifu - Kodeksi';
  }

  @override
  String get yazili => 'iliyoandikwa';

  @override
  String get tartismaKonusu => 'Mada ya Majadiliano';

  @override
  String get googlePlayUzerinden => 'kupitia Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Sikiliza kutoka $widget.storyTitle - $widget.chapterTitle\\n$widget(_nafasi):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Punguzo la Wingi';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'aya.$idx.jumlaKaa';
  }

  @override
  String get hikayeBasligi => 'Kichwa cha Hadithi';

  @override
  String get hizSpeed => 'Kasi';

  @override
  String get yeniMesajYaz => 'Andika Ujumbe Mpya';

  @override
  String get yildizTozuGunlukleri => 'Mambo ya Nyakati ya Stardust';

  @override
  String get affederimHerkesHataYapar => 'Samahani, kila mtu hufanya makosa';

  @override
  String get topluBildirimGonder => 'TUMA TAARIFA YA MISA';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'picha_ya wasifu_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Kisiwa cha Ajabu: Hatua ya Kwanza';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Ruhusa ya arifa imetolewa!';

  @override
  String get magarayaSaklan => 'kujificha kwenye pango';

  @override
  String get arabic1 => 'Kiarabu';

  @override
  String get kitapOkurArastirmaYaparim => 'Ninasoma vitabu na kufanya utafiti.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Sarafu / Sura';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(mionekano) Mionekano';
  }

  @override
  String get earnedcoins => 'earnedCoins';

  @override
  String get birHikayeninDetaySayfasinda => 'Kwenye ukurasa wa kina wa hadithi';

  @override
  String get arkadaslarimlaVakitGeciririm =>
      'Mimi hutumia wakati na marafiki zangu';

  @override
  String get geriBildirimlerIletisim => 'Maoni na Mawasiliano';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Ada ya Usajili ya Kila Mwezi (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Hitilafu ya kufuta arifa nyingi (huenda zingine tayari zimefutwa): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Unaweza kuunda hadithi mpya kwa kubofya kitufe. Ongeza kichwa, picha ya jalada, kitengo, lebo na maelezo ya wahusika kwenye hadithi yako. Kisha';

  @override
  String get satinAlmalarGeriYukleniyor => 'Inarejesha ununuzi...';

  @override
  String get bolumlerHalinde => 'katika sehemu';

  @override
  String get okumaEkranininAltKismindaki =>
      'Unaweza kutoa maoni kwenye kipindi kwa kubofya ikoni ya maoni iliyo chini ya skrini ya kusoma. Unaweza pia kuchagua aya katika maandishi na kuacha maoni ya ndani moja kwa moja kwa sehemu hiyo.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Hitilafu katika kusawazisha wasifu wa mtumiaji: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Hitilafu ya takwimu za kusawazisha kimya: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Ubao wa Wanaoongoza wa Kila Wiki';

  @override
  String get toplamBegeni => 'Jumla ya Vipendwa';

  @override
  String get okuyucuSeviyeGruplariRpg => 'VIKUNDI VYA NGAZI YA WASOMAJI (RPG)';

  @override
  String get ingilizceEn => 'Kiingereza (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'Kwa uvumbuzi ambao ulibadilisha ulimwengu';

  @override
  String get mutluDonus => 'Furaha ya Kurudi';

  @override
  String get terkSayisi => 'Idadi ya Walioacha';

  @override
  String get karanlikSular => 'Maji ya Giza';

  @override
  String get studyoMikseri => 'Mchanganyiko wa Studio';

  @override
  String get golgeSehir => 'Mji wa Kivuli';

  @override
  String get hikayeBasariylaYayinlandi => 'Hadithi imechapishwa!';

  @override
  String get zirveOdakClimax => 'SUMMIT FOCUS (CLIMAX)';

  @override
  String get okumayaHazirMisin => 'Je, Uko Tayari Kusoma?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Ongeza waandishi wenza ambao unaweza kuandika nao au kuhariri hadithi yako.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Mabadiliko ya jina la mtumiaji yamezuiwa. Baada ya $days unaweza kuchagua jina jipya.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'Nikawa]! Je wewe ni mhusika gani? #Kodeksi';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Niliposimama kwenye ukingo wa mwisho wa ulimwengu, hakuna kitu kilichosalia cha kutazama nyuma.';

  @override
  String get kitaplar => 'VITABU';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Wasifu wa mtumiaji umehifadhiwa: $cachedUser.jina la mtumiaji';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin ni sarafu pepe ya ndani ya programu. Unaweza kupata mapato kwa njia zifuatazo:\\n\\n• Kuingia kila siku\\n• Kusoma hadithi\\n• Kutoa maoni\\n• Kupata beji za mafanikio\\n• Kupewa nafasi ya juu kwenye ubao wa wanaoongoza\\n\\nPia Duka la Sarafu\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Unaweza kutuma kidokezo cha sarafu kwa mwandishi kwa kubofya ikoni. Ni njia nzuri ya kumuunga mkono mwandishi.';

  @override
  String get tumVerileriToplarim => 'Ninakusanya data zote';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Mechi ni kipengele cha kijamii ambacho hukuwezesha kulinganisha na wasomaji wengine walio na vionjo sawa vya usomaji. Unaweza kupenda au kupitisha watumiaji wengine na kiolesura cha kutelezesha kidole cha Tinder. Ikiwa kuna kupenda kwa pande zote, utalinganishwa na unaweza kuanza gumzo moja kwa moja. Unaweza kubainisha aina na vigezo vya lugha unavyopendelea kwa mipangilio ya kichujio.';

  @override
  String get populer => 'MAARUFU';

  @override
  String get dunya => 'dunia';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Bado hujaongeza uamuzi wa msomaji.\\nUnaweza kuongeza upeo wa njia 2 tofauti.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Haikuweza kuunda Kicheza Sauti: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Usajili unadhibitiwa kupitia Google Play. Itajisasisha kiotomatiki isipokuwa ikiwa imeghairiwa angalau saa 24 kabla ya tarehe ya mwisho wa matumizi.';

  @override
  String get buyu => 'uchawi';

  @override
  String get yuksekOnemliBildirimler => 'Arifa Muhimu za Juu';

  @override
  String get isimsiz => 'Haina jina';

  @override
  String get belcika => 'Ubelgiji';

  @override
  String get ucretlendirmeBasariylaGuncellendi => 'Bei imesasishwa! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink barua pepe. Bitte überprüfen Sie Ihren Posteingang (na Spam-Ordner) na ubofye Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Chagua Rangi ya Gradient';

  @override
  String get yazardanOzel => '📖 Maalum kutoka kwa mwandishi';

  @override
  String get ozelLinkUrlHttps => 'URL Maalum ya Kiungo ( https://...)';

  @override
  String get etiketler => 'TAGS';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Mfumo Umerekebishwa: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Nitachukua hatua mara moja';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Hitilafu ya Utafutaji wa Hadithi: $e';
  }

  @override
  String get bildirim => 'taarifa';

  @override
  String get hayattaEnOnemliDegerin =>
      'Ni nini thamani yako muhimu zaidi maishani?';

  @override
  String get buBolumSadeceYazarin =>
      'Sehemu hii ni ya kipekee kwa waliojisajili na mwandishi pekee. Lazima ujiandikishe kwa mwandishi ili kuisoma.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] alijibu maoni: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.Wasifu wa Mtumiaji muhimu$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'ikoni kwenye skrini ya kusoma ili kutuma kidokezo cha sarafu kwa mwandishi. Ni\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'Barua pepe bado haijathibitishwa. Tafadhali bofya kiungo kwenye kikasha chako.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Orodhesha na udhibiti watumiaji uliowazuia.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Sikuweza kuondoa macho yangu kwake. Ilikuwa ni sisi wawili tu kwenye mvua na ilikuwa kama muda ulikuwa umesimama.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio ni zana ya kitaalamu ambayo hukuruhusu kurekodi hadithi yako kwa sauti. Unaweza kurekodi sauti, kuisimamisha, kuongeza alama, kurekebisha kasi na kuhariri rekodi yako. Sauti zilizorekodiwa zinaweza kuongezwa kwa sehemu za hadithi yako kama masimulizi ya sauti.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Imeshindwa kutuma barua pepe ya kuweka upya:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Hitilafu: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'Imekamilika!';

  @override
  String get instagramKullaniciAdi => 'Jina la mtumiaji la Instagram';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar e-mail pia verrificação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Ujumbe uliopokelewa chinichini: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Hitilafu ya kuunda gumzo: Hakuna data ya mtumiaji iliyopatikana';

  @override
  String birthdateprofiledata(Object profileData) {
    return '-Tarehe ya kuzaliwa=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Programu-jalizi ya Sauti pekee haijapatikana: $e';
  }

  @override
  String get profildekiKanalAdi => 'Jina la Kituo katika Wasifu';

  @override
  String get yonet => 'Dhibiti';

  @override
  String get yazarAdiVeyaKullanici =>
      'Ingiza jina la mwandishi au jina la mtumiaji';

  @override
  String get hikayeAyarlariMetaVerileri => 'Mipangilio ya Hadithi na Metadata';

  @override
  String get toplulukGundemi => 'Agenda ya Jumuiya';

  @override
  String get userProfileSynced1 => '✅ Profaili ya mtumiaji imesawazishwa';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Hitilafu ya Utafutaji wa Hoja: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Ikiwa hadithi yako imekamilika, washa chaguo hili.';

  @override
  String countKullanici(int count, String pct) {
    return '$count watumiaji (%$count)';
  }

  @override
  String get caylak => 'rookie';

  @override
  String get baslangicSecildiIlerletip => 'Anza kuchaguliwa. mapema';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Mara baada ya kuthibitisha, kiasi maalum kitatolewa kutoka kwa mkoba wako. Usaidizi wako unamfikia mwandishi moja kwa moja!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Huduma ya muziki haipatikani - imerukwa.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Faili ya ingizo haijapatikana: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Tayari una kituo. Unaweza kuunda kituo kimoja pekee.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ WATUMIAJI WENGI WANAOENDELEA NA MUDA WA KUSOMA';

  @override
  String get toplamBolum => 'SEHEMU JUMLA';

  @override
  String get emailAdresineBirDogrulama =>
      'Tumetuma kiungo cha uthibitishaji kwa barua pepe. Tafadhali angalia kisanduku pokezi chako (na barua taka) na ubofye kiungo.';

  @override
  String get isiHaritasi => 'Ramani ya joto';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'Katika hadithi shirikishi, wasomaji huamua mwendo wa hadithi kwa chaguo wanalofanya.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Waandishi wanaweza kubadilisha baadhi ya mapato ya sarafu kutoka sehemu zao zilizofungwa kuwa pesa halisi. Unaweza kuona mapato yako yote, makato ya kodi na mapato halisi kwenye skrini ya mkoba wako. Unaweza kuunda ombi la kujiondoa unapofikia kiwango cha chini zaidi.';

  @override
  String get favoriRepligimOldu => 'Ikawa mstari wangu ninaoupenda';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Maandishi ya Tangazo ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Sarafu';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Soma maelfu ya hadithi asili, andika ulimwengu wako mwenyewe, na uwasiliane na jumuiya kubwa ya wasomaji.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.katikaDakika chache zilizopita';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Wasifu wa mtumiaji wa hitilafu: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Je, ni nini mwitikio wako wa kwanza unapokumbana na hatari?';

  @override
  String get maincharacters => 'Wahusika wakuu';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ USAMBAZAJI WA JIJI NA NCHI';

  @override
  String get deniseFrancais => 'Denise (Kifaransa)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Fikia zana zote za usimamizi ikiwa ni pamoja na takwimu, mauzo, maombi ya kujiondoa, uthibitishaji wa waandishi, mbele ya duka na mipangilio ya mfumo.';

  @override
  String get kelimelerDiplomasiEnIyi => 'Maneno - diplomasia ni silaha bora';

  @override
  String get barisGetirenBirLider => 'Kama kiongozi anayeleta amani';

  @override
  String get abonelikBasvurulari => 'Maombi ya Usajili';

  @override
  String get icerikBos => 'Maudhui ni tupu...';

  @override
  String get silver => 'FEDHA';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'wasifu_wa_mtumiaji_$userId';
  }

  @override
  String get finansalGelirPipeline => 'BOMBA LA MAPATO YA FEDHA';

  @override
  String get emojiEkleHizliDokun => 'Ongeza Emoji (Gonga Haraka):';

  @override
  String get ortalamaBegeniHikaye => 'WASTANI WA KUPENDA / HADITHI';

  @override
  String get murdum => '🌙 Plum';

  @override
  String get epostamiDogruladim => 'Nimethibitisha Barua Pepe Yangu';

  @override
  String get buEserUcretsizdirGelir =>
      'Kazi hii ni bure. Ili kuona takwimu za mapato, lazima ulipe bidhaa ili iwe ya kwanza/ilipwe kutoka kwa paneli ya mipangilio.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Ungependa kufungua sura zote za sarafu $price? (20% punguzo!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Imeshindwa kuleta kaunta ya mtumiaji katika CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'INAHAKIKIWA';

  @override
  String get premiumUyeliginizAktif => 'Uanachama wako unaolipiwa unatumika!';

  @override
  String get enPopuler => 'Maarufu Zaidi';

  @override
  String get ispremium => 'isPremium';

  @override
  String get bizeUlasin => 'Wasiliana Nasi';

  @override
  String get sesiTakipEt => 'kufuata sauti';

  @override
  String get startingCharacterSession => '🤖 Kuanzisha Kipindi cha Wahusika...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Hitilafu ya upakiaji wa wasifu: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Unaweza kuzungumza moja kwa moja na watumiaji wengine kupitia ujumbe wa ndani ya programu. Unaweza pia kushiriki katika gumzo za kikundi kwa kujiunga na chaneli za jumuiya. Vituo vimepangwa kulingana na mada mahususi.';

  @override
  String get yeniKesifler => '✨ Mavumbuzi Mapya';

  @override
  String get okumaAlaniGenisligi => 'Upana wa Eneo la Kusoma';

  @override
  String kesfetHatasiE(Object e) {
    return 'Hitilafu ya Gundua: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Ubao wa Wanaoongoza huwaweka waandishi kulingana na vipimo mbalimbali:\\n\\n• Idadi ya maneno\\n• Idadi ya kazi\\n• Idadi ya kazi\\n• Idadi ya sura\\n• Alama ya ukaguzi\\n• Idadi ya maoni\\n• Idadi ya wafuasi\\n\\nUnaweza kuchuja kwa kuchagua vipimo tofauti. Watumiaji 3 wakuu wameangaziwa maalum kwenye jukwaa.';

  @override
  String get bolumBasinaUcret => 'Bei kwa Kipindi';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.katikaSiku zilizopita';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Kuwa Msaidizi wa Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Maoni ya Mtindo wa Codex';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Onyo: Kuandika hadithi za matawi huchukua umakini na upangaji wa kina. Ni aina ngumu sana. Inapendekezwa kwa waandishi wenye uzoefu pekee.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Unaweza kuwasha modi ya Kusoma kwa Sauti kwa kubofya aikoni ya spika kwenye upau wa vidhibiti kwenye skrini ya kusoma. Programu inakusomea sehemu hiyo kwa sauti kubwa. Unaweza kurekebisha kasi ya kusoma na sauti. Maendeleo yako yanahifadhiwa kiotomatiki.';

  @override
  String get kategoriOlustur => 'Unda Kategoria';

  @override
  String get premiumexpirydate => 'premiumExpiryDate';

  @override
  String get premiumSubscriptionProductNot =>
      'Bidhaa ya usajili wa malipo haipatikani';

  @override
  String get buOzellikSuAn => 'Kipengele hiki kwa sasa kimezimwa na msimamizi.';

  @override
  String get premiumBenefits => 'Faida za Premium';

  @override
  String get katiliSimdiAnladim => 'Nimemuelewa muuaji sasa';

  @override
  String get gemiSeniFarkEtti =>
      'Meli ilikuona! Uliungana tena na familia yako na nyumbani salama.';

  @override
  String get onceki => 'Iliyotangulia';

  @override
  String get satirAraligi => 'Nafasi ya Mistari';

  @override
  String get str0Bolum => '] ?? 0 Sehemu';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Unaweza kusasisha jina lako la mtumiaji, wasifu, wasifu na picha ya jalada kwa kubofya kitufe.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Hitilafu ya uanzishaji: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Ununuzi haukuweza kurejeshwa: $e';
  }

  @override
  String get guncellendi => 'Imesasishwa';

  @override
  String get ozetBlurb => 'MUHTASARI / BLURB';

  @override
  String get henuzAktifVeyaKayitli =>
      'Bado hakuna matangazo yanayoendelea au yaliyosajiliwa';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI hukuruhusu kuwa na gumzo linaloendeshwa na AI na wahusika wa hadithi. Muundo wa AI hufanya kazi moja kwa moja kwenye kifaa chako (Codex AI 2B), hauhitaji intaneti na data yako haiondoki kwenye kifaa chako. Unaweza kufikia gumzo la mhusika kutoka kwa ukurasa wa maelezo ya hadithi.';

  @override
  String get gencKizEdebiyati => 'Vijana Wasichana Fasihi';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Sehemu ya Sauti: $titleController.maandishi ($titleController)';
  }

  @override
  String get tumunuGor => 'Angalia Zote >';

  @override
  String get bilgiler => 'HABARI';

  @override
  String get aksam => 'jioni';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Weka barua pepe yako ili kupokea kiungo cha kuweka upya nenosiri.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Sura ($count.urefu)';
  }

  @override
  String get bilinmiyor => 'USIOJULIKANA';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Chunguza usomaji wako, mwingiliano, na chati ya ukuaji wa hadithi yako.';

  @override
  String get kaydirarakHikayeKesfet => 'Gundua Hadithi kwa Kutelezesha kidole';

  @override
  String get dil => 'LUGHA *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Hitilafu ya kusanidi sauti: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Mandhari ya Kusoma kwa Urembo';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] alitoa maoni kuhusu chapisho lake: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'Ulimwengu wa Kidijitali wa Fasihi na Mawazo';

  @override
  String get vitrinIcerik => 'MAONYESHO & MAUDHUI';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Kipindi cha Sauti: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'MENU YA USIMAMIZI';

  @override
  String get ozelKoleksiyonlar => 'Mikusanyiko Maalum';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Andika lebo na Ingiza';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Hitilafu ya kuweka upya beji: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Sura Mpya!';
  }

  @override
  String get characterThoughts => 'MAWAZO YA TABIA';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. SURA';
  }

  @override
  String hataOlustu(String error) {
    return 'Hitilafu imetokea: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Majadiliano - Kodeksi';
  }

  @override
  String get fiyatUsd => 'Bei (\$ USD)';

  @override
  String get gunBatimi => 'machweo';

  @override
  String get netKazanc => 'Mapato halisi';

  @override
  String get onceAnalizEderim => 'Nichambue kwanza';

  @override
  String get kapiCalma => 'Kugonga Mlango';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Wakati milango yote imefungwa, nyota zilianza kuangaza kupitia madirisha.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Umri 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Fuatilia salio lako na udhibiti maombi yako ya malipo.';

  @override
  String get kapagiDegistir => 'Badilisha Jalada';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Hitilafu ya Kuingia kwa Apple: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Hitilafu katika kuhifadhi wasifu kamili: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Returning AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'Manufaa Maalum kwa Wasajili:';

  @override
  String get cinsiyetDagilimi => 'MGAWANYO WA JINSIA';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Beji Maalum ya Bosi inayong\'aa katika maoni na wasifu';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Hitilafu ya mchezaji kutupa: $e';
  }

  @override
  String get youCanCreateReading =>
      'Unaweza kuunda orodha za kusoma kutoka kwa wasifu wako au sehemu ya Gundua. Unda mikusanyiko yenye mada ili kushiriki na watumiaji wengine (k.m.,';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Hitilafu ya upakiaji wa kihariri: $e';
  }

  @override
  String get yazarStudyosu => 'Mwandishi wa Studio';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Pata maelezo kuhusu jinsi data yako inavyochakatwa.';

  @override
  String get yoneticiPaneliCodex => 'Paneli ya Msimamizi - Codex';

  @override
  String get aliciBulunamadi => 'Mnunuzi hajapatikana';

  @override
  String get buHikayeyiVeDiger =>
      'Ili kusoma hadithi hii na sura zingine, tafadhali ingia katika akaunti yako ya Codex.';

  @override
  String get hikayeSayfasindaki => '👑 Kwenye ukurasa wa hadithi';

  @override
  String get epostaniziDogrulayin => 'Thibitisha Barua pepe Yako';

  @override
  String get yanitAlinamadi => 'Hakuna jibu lililopokelewa.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Hitilafu ya kushiriki: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Dhibiti Mipangilio ya Usajili';

  @override
  String bolumI1(Object i) {
    return 'Sehemu ya $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Injini ya gumzo imeshindwa kuwasha. Tafadhali jaribu tena kwa kufunga na kufungua programu.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 Utatuzi wa ProfailiCheckWrapper: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium hutoa manufaa yafuatayo kwa kujisajili kila mwezi:\\n\\n• Hali bila matangazo\\n• Sarafu 45 za Codex kila mwezi\\n• Beji maalum ya kulipia kwenye wasifu na maoni yako\\n\\nUsajili unadhibitiwa kupitia Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'Verificação reenviado e-mail. Thibitisha suala la kuingia.';

  @override
  String get francais => 'kifaransa';

  @override
  String get yetersizCodexCoinBakiyesi => 'Salio la Codex Coin haitoshi.';

  @override
  String get bolumdekiDigerOkurlar => 'Wasomaji Wengine katika Sehemu';

  @override
  String get kategorisiz => 'Isiyowekwa katika kundi';

  @override
  String get yasGruplari => 'VIKUNDI VYA UMRI';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Ada ya Usajili ya Kila Mwezi (Codex Coin):';

  @override
  String get isaret => 'ishara';

  @override
  String get parazitFiltresi => 'Kichujio cha Kelele';

  @override
  String paragrafIndex1(int index) {
    return 'Aya #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 Mtiririko Sawa';

  @override
  String get okumaEkranindaBirMetin =>
      'Kwenye skrini ya kusoma, chagua kipande cha maandishi kwa kukibonyeza kwa muda, kisha';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Unaweza kuhifadhi hadithi kwenye kifaa chako kwa kubofya kitufe cha kupakua kwenye ukurasa wa maelezo ya hadithi. Hadithi zilizopakuliwa zinaweza kusomwa bila muunganisho wa intaneti. Unaweza kufikia hadithi zote ambazo umepakua kutoka kwa Maktaba > kichupo cha Vipakuliwa.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Hitilafu ya Kufuata Utiririshaji: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Ninachambua hali hiyo na kujaribu kuelewa kwa nini';

  @override
  String get ilkYorumuSenYaz => 'Kuwa wa kwanza kutoa maoni! ✨';

  @override
  String get erisimi => 'ufikiaji';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Hitilafu ya kuangalia hali ya uthibitishaji: $e';
  }

  @override
  String get eBasin => 'Bonyeza .';

  @override
  String get kaydetVeUygula => 'HIFADHI NA UOMBE';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Maoni';
  }

  @override
  String get biyografiHakkimda => 'Wasifu / Kuhusu Mimi';

  @override
  String get kararlilikVeGuc => 'Uamuzi na nguvu';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Saidia hadithi katika hatua ya awali na upate mapendeleo maalum!';

  @override
  String get characteranalysis => 'Uchambuzi wa tabia';

  @override
  String get edebiEstetikYaziTipleri => 'Fonti za Fasihi na Urembo';

  @override
  String paragraphsidxviews(Object idx) {
    return 'aya.$idx.maoni';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) Dakika / Mtumiaji';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 Kihispania (Kihispania)';

  @override
  String get pasif => 'PASSIVE';

  @override
  String get studyodanCik => 'Ungependa kuondoka kwenye Studio?';

  @override
  String get hedefKitleyiSecin => 'Chagua hadhira lengwa';

  @override
  String get yuzlesirimDogrudanKonusurum =>
      'Ninakabiliana, nazungumza moja kwa moja';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.matokeo ya urefu)';
  }

  @override
  String get takipEdiliyor => 'KUFUATWA';

  @override
  String get premiumAvantajlari => 'Faida za Premium';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Unaweza kuanza kuandika mara moja kwa kugusa maeneo tuliyoweka alama!';

  @override
  String get isminiSuAnGeri => 'Unaweza kurejesha jina lako sasa hivi.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(inapenda) Imependeza';
  }

  @override
  String get henuzYeniBirAktivite => 'Bado hakuna shughuli mpya.';

  @override
  String get str3544Yas => 'Miaka 35-44';

  @override
  String get francais1 => '🇫🇷Kifaransa';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Kuchapisha sura zako mara kwa mara na kujibu maoni ya wasomaji wako huongeza kiwango cha ugunduzi wa hadithi yako kwa 60%.';

  @override
  String get gecersizDugum => 'Nodi batili!';

  @override
  String get okuyucuSayfasi => 'Ukurasa wa Msomaji';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Cache clearAll Hitilafu: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Badilisha Kitengo';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'Tuma tena Barua pepe ya Uthibitishaji';

  @override
  String get authorispremium => 'mwandishiIsPremium';

  @override
  String get llBeDirectedTo => 'itaelekezwa kwenye Hifadhi ya Sarafu.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Paneli ya msimamizi inapatikana tu kwa wasimamizi wa mfumo. Huna ruhusa ya kufikia ukurasa huu.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Hitilafu katika Kuleta Machapisho ya Mtumiaji: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ miaka 365 iliyopita';
  }

  @override
  String get paragraphindex => 'paragraphIndex';

  @override
  String get yeniPaketEkle => 'Ongeza Kifurushi Kipya';

  @override
  String get coin => 'Sarafu';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Tazama na usikilize manukuu na vionjo vya sauti vya kuvutia zaidi vya hadithi katika umbizo la reli.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName ilichapisha hadithi mpya: $authorName';
  }

  @override
  String get buycoins => 'buyCoins';

  @override
  String get henriFrancais => 'Henri (Kifaransa)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Kituo cha Usimamizi na Udhibiti wa Mfumo';

  @override
  String get hikayeBulunamadi => 'Hakuna hadithi iliyopatikana.';

  @override
  String get italyancaIt => 'Kiitaliano (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Kidokezo cha Mapato: Kiwango chako cha ubadilishaji ni $conversionRate.toStringAsFixed(1)%! Fikiria kurekebisha bei ya sura kutoka Sarafu 5 hadi 8 ili kuongeza mapato halisi kwa karibu 60%.';
  }

  @override
  String get karakterAdiYazipEnter => 'Andika jina la mhusika na Ingiza';

  @override
  String get arapca => '🇸🇦 Kiarabu (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Je, ungependa kufungua sura zote kwa sarafu $price? (Punguzo la 20%!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Studio ya Kuandika - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Haikuweza kuunda nenosiri: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Sarafu / Sura';
  }

  @override
  String get bildirimlerCodex => 'Arifa - Codex';

  @override
  String get okumaModuTercihi => 'UPENDELEO WA HALI YA KUSOMA';

  @override
  String get ilkBolumeTiklaVe =>
      'Bofya kwenye sura ya kwanza na uanze kusimulia hadithi yako.';

  @override
  String get istatistik => 'TAKWIMU';

  @override
  String get suresiDoldu => 'IMEMALIZIKA';

  @override
  String get epostaGonder => 'Tuma Barua Pepe';

  @override
  String get newProfileFrameUnlocked => 'Fremu mpya ya wasifu imefunguliwa!';

  @override
  String get coinMagazasiCodex => 'Hifadhi ya Sarafu - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.urefu umeongezwa kwenye mkusanyiko';
  }

  @override
  String get sistemDuyurusu => 'Tangazo la Mfumo';

  @override
  String get hikayeOzeti => 'MUHTASARI WA HADITHI';

  @override
  String get spirituel => 'kiroho';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Codex Coins huongezwa kiotomatiki kwa akaunti yako kila mwezi.';

  @override
  String get henuzCody => 'Cody bado';

  @override
  String get sagUstMenudekiCekmece =>
      'Kutoka kwa menyu ya droo kwenye menyu ya juu kulia';

  @override
  String get oGeceSokakLambalari =>
      'Taa za barabarani hazikuzimika usiku huo. Lakini giza lilikuwa kali zaidi kuliko hapo awali. Sikujua ni nini kilikuwa kinanisubiri...';

  @override
  String get ingilizceEnglish => '🇬🇧 Kiingereza';

  @override
  String get goToProfileSettings1 =>
      'Nenda kwa Wasifu > Mipangilio > Usimamizi wa Akaunti ili kufuta kabisa akaunti yako. Uthibitishaji wa nenosiri unahitajika. Kitendo hiki hakiwezi kutenduliwa na kitaondoa kabisa hadithi, maoni na data zako zote.';

  @override
  String get birDildeYazinTek =>
      'Andika kwa lugha moja na itatafsiriwa kiotomatiki katika lugha zote kwa mbofyo mmoja.';

  @override
  String get yourPremiumMembershipIs => 'Uanachama wako unaolipiwa unatumika!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIC] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Hitilafu ya uteuzi wa picha ya wasifu: $e';
  }

  @override
  String get editorunSeckileri => 'Chaguo za Mhariri';

  @override
  String get begeniOrani => 'Kama Kiwango';

  @override
  String get someChaptersInOriginal =>
      'Baadhi ya sura katika hadithi za mfululizo halisi zinaweza kufungwa. Unaweza kuzifungua kwa kutumia sarafu. Unapogonga sura iliyofungwa, kiasi kinachohitajika cha sarafu huonyeshwa. Kama huna';

  @override
  String get kaderiniSec => 'CHAGUA HATIMA YAKO';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Hitilafu ya kuhifadhi arifa: $e';
  }

  @override
  String get yazarBulunamadi => 'Mwandishi hajapatikana.';

  @override
  String get diplomatikBirSekildeCozum => 'Nitapata suluhu kidiplomasia';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Hitilafu ya kusawazisha wasifu wa mtumiaji: $e';
  }

  @override
  String get hizliEmojiEkle => 'Ongeza Emoji Haraka:';

  @override
  String get latestversion => 'karibuniVersion';

  @override
  String get buKanalUygulamaIci =>
      'Kituo hiki ni cha arifa za ndani ya programu.';

  @override
  String get kilicDogrudanVeGuclu => 'Upanga - moja kwa moja na yenye nguvu';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Hitilafu katika kupakia wasifu wa mtumiaji: $e';
  }

  @override
  String get suresiz => 'Kwa muda usiojulikana';

  @override
  String get duyurular => 'MATANGAZO';

  @override
  String get bilinmeyenYazar => 'Mwandishi asiyejulikana';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Unaweza kuunda orodha za kusoma kutoka kwa ukurasa wako wa wasifu au sehemu ya Gundua. Unaweza kuandaa orodha za mada na kuzishiriki na watumiaji wengine (k.m.';

  @override
  String get gizliSehir => 'Mji wa Siri';

  @override
  String get toUpdateYourUsername =>
      'kusasisha jina lako la mtumiaji, wasifu, picha ya wasifu na picha ya jalada.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Sarafu';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Sauti za ajabu zinazotoka kwenye miti zinakuogopesha. Utafanya nini?';

  @override
  String get kesfetCodex => 'Gundua - Codex';

  @override
  String get cevriliyor => 'Inatafsiri...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Sarafu';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Bei ($currencySym)';
  }

  @override
  String get grossCoins => 'sarafu za jumla';

  @override
  String get linkDeRedefinicoEnviado =>
      'Link de redefinição enviado for email. Thibitisha au barua taka.';

  @override
  String get sevdikleriyleHuzurluBirYasamla => 'Maisha ya amani na wapendwa';

  @override
  String get immersifKaydirma => 'Shift Inayozama';

  @override
  String get platformPayi30 => 'Shiriki kwenye Mfumo (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.Muonekano wa kwanza: $l10n';
  }

  @override
  String get issizSahil => 'Pwani Iliyotengwa';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'picha_ya wasifu_$currentUserId';
  }

  @override
  String get kagit => '📄 Karatasi';

  @override
  String get ozetHizliAksiyon => 'Muhtasari & Hatua ya Haraka';

  @override
  String get profilEkraninizda => 'Kwenye skrini ya wasifu wako';

  @override
  String get enCokBegeniAlan => 'WAANDISHI WANAOPENDWA SANA';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Ujumbe Mkubwa';

  @override
  String get ask => '#upendo';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Dhibiti - Kodeksi';
  }

  @override
  String get silindi => ']!) (Imefutwa)';

  @override
  String get etkilesim => 'MAINGILIANO';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Gundua - Kodeksi';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Huna hadithi iliyochapishwa. Cody pia kwa kujitegemea';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Unaweza kualika mwandishi yeyote unayemtaka kwa kutumia kitufe.';

  @override
  String get platformOzeti => 'MUHTASARI WA JUKWAA';

  @override
  String get sessizOkumaOdasiSilent =>
      'Chumba cha Kusoma Kimya (Sebule ya Kimya)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Habari, mimi ni $characterName. Hii ni sauti yangu.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Unaweza kubadilisha lugha ya programu kati ya Kituruki, Kiingereza au lugha zingine zinazotumika katika sehemu ya Wasifu > Mipangilio > Lugha.';

  @override
  String get kesifAkisi => 'Mtiririko wa Ugunduzi';

  @override
  String get str14GunlukOkumaGrafigi => 'Chati ya Kusoma ya Siku 14';

  @override
  String get marsGunlukleri => 'Mambo ya Nyakati ya Mirihi';

  @override
  String get ruscaRu => 'Kirusi (RU)';

  @override
  String get str2534Yas => 'Miaka 25-34';

  @override
  String get sikSorulanSorular => 'Maswali Yanayoulizwa Mara Kwa Mara';

  @override
  String get sicakKumlarVeUcsuz =>
      'Mchanga wa joto na bahari isiyo na mwisho ... Kuna silhouette kwenye upeo wa macho.';

  @override
  String get toplamOkunma => 'Jumla ya Usomaji';

  @override
  String genderprofiledata(Object profileData) {
    return '- jinsia=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Ili kujiandikisha kwa mwandishi, tafadhali jiandikishe kupitia programu ya simu ya Codex.';

  @override
  String get tiktokKullaniciAdi => 'Jina la mtumiaji la TikTok';

  @override
  String get kapali => 'Imefungwa';

  @override
  String get kapakResmiIcin169 =>
      'Kwa picha ya jalada, inashauriwa kuchagua picha ya mwonekano wa juu yenye uwiano wa 16:9 (Skrini pana) (Mf: 1920x1080px).';

  @override
  String get emelKadin => 'Emel (Mwanamke)';

  @override
  String get esyazar => 'Mwandishi Mwenza';

  @override
  String get profilepic => 'profilePic';

  @override
  String failedToUpdateUser(Object e) {
    return 'Imeshindwa kusasisha kaunta ya mtumiaji katika CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'Kwenye skrini yako ya wasifu, gusa';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Pendekezo la Kutiririsha: %$completionRate ya wasomaji walisoma kitabu hadi mwisho. Unaweza kuimarisha viwango vya cliffhanger (kipengele cha udadisi) katika sura za kwanza.';
  }

  @override
  String get yeniEklenenler => 'Iliyoongezwa Mpya';

  @override
  String get insiraSeuEmailPara =>
      'Weka barua pepe kwa ajili ya kupokea kiungo kwa kufafanua upya.';

  @override
  String get authorsCanConvertA =>
      'Waandishi wanaweza kubadilisha sehemu ya mapato ya sarafu kutoka kwa sura zao zilizofungwa kuwa pesa halisi. Katika skrini yako ya Wallet, unaweza kuona mapato yako yote, makato ya kodi na mapato halisi. Baada ya kufikia kiwango cha chini zaidi, unaweza kuwasilisha ombi la kujiondoa.';

  @override
  String get enCokYorumAlan => 'WAANDISHI WENYE MAONI NYINGI';

  @override
  String get abonelik => 'KUJIANDIKISHA';

  @override
  String get tekrarGonderSecondss => 'Tuma tena (sekunde)';

  @override
  String get appleAppStoreGuvenli =>
      'Malipo Salama ya Duka la Apple (StoreKit)';

  @override
  String get cince => '🇨🇳 Kichina (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Hongera! Umekuwa Malaika Mwekezaji rasmi wa $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'Ingia ili Usome';

  @override
  String get yayindanAl => 'Rejesha';

  @override
  String get oglu => 'mwana';

  @override
  String get stratejikOyunlarOynarim => 'Ninacheza michezo ya kimkakati';

  @override
  String tokenHatasiE(Object e) {
    return 'Hitilafu ya ishara: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Chagua sauti tofauti kwa kila mhusika. Wakati wa kusoma TTS, mazungumzo yatasomwa kiotomatiki kwa sauti iliyooanishwa.';

  @override
  String get kizi => 'binti';

  @override
  String get hazirDegradeTemalari => 'Mandhari ya Gradient Tayari';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.abara ya urefu';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Hitilafu ya uendeshaji wa maktaba: $e';
  }

  @override
  String get ayarlarCodex => 'Mipangilio - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Ongeza mapato yako halisi kwa 60% kwa kuongeza';

  @override
  String get telifSecin => 'Chagua hakimiliki';

  @override
  String get anaKategori => 'Kategoria Kuu';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Mfano: Wiki 1 ufikiaji wa mapema wa vipindi vipya, haki ya kutaja mhusika...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Hitilafu ya uondoaji wa kiwango cha ubadilishaji: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Hitilafu ya jukwaa (muziki): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: uanzishaji umekwisha baada ya 15s';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Tumia chaguo. Watumiaji uliowazuia wanaweza kudhibitiwa katika Mipangilio > Watumiaji Waliozuiwa.';

  @override
  String get okunmaOrani => 'Kiwango cha kusoma';

  @override
  String get brutKazanc => 'Mapato ya Jumla';

  @override
  String get amerikaBirlesikDevletleri => 'Marekani';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Unaweza kubadilisha jina lako la mtumiaji kila baada ya wiki 2. Unaweza kurejesha jina lako la zamani ndani ya wiki 2.';

  @override
  String get cormorantGaramond => 'Cormorant Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Hitilafu ya huduma ya arifa: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'Barua pepe imethibitishwa!';

  @override
  String get kufur2 => 'kuapa2';

  @override
  String get telifHakki => 'HAKI HAKILI';

  @override
  String get konumSehir => 'Mahali / Jiji';

  @override
  String get gorselYuklenemedi => 'Picha Imeshindwa Kupakia';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Bado hakuna vipindi vilivyotolewa au kurekodiwa';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ Skrini kamili ya Wasifu: mahitaji ya ukaguzi yameshindwa au muda umeisha: $e';
  }

  @override
  String get tartismalarCodex => 'Majadiliano - Codex';

  @override
  String get yazarlikAraclari => 'ZANA ZA KUANDIKIA';

  @override
  String get kapi => 'mlango';

  @override
  String get birArkadasinSeniHayal =>
      'Rafiki alikukatisha tamaa. Chochote unachofanya?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Andika miisho 2 tofauti kulingana na chaguo la msomaji.';

  @override
  String get coinSales => 'Sarafu na Mauzo';

  @override
  String get ucretsizEser => 'Kazi Bure';

  @override
  String hataOlustuE1(Object e) {
    return 'Hitilafu ilitokea: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Tuonane tena baadaye! 👋';

  @override
  String get iletisim => 'Wasiliana';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Hitilafu ya upakiaji wa picha: $e';
  }

  @override
  String get telifHakkiLisansi => 'Leseni ya Hakimiliki';

  @override
  String get muzikBittiVeDurdu => 'Muziki ukaisha na kusimama.';

  @override
  String get altMenudeki => 'Katika menyu ndogo';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Unganisha Zurücksetzen kwa barua pepe. Huduma ya Bitte Spam-Ordner.';

  @override
  String get bilinmeyenKullanici => 'Mtumiaji asiyejulikana';

  @override
  String get seninleEtkilesimeGecti => 'aliingiliana na wewe';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'TAREHE: $formatDate(data[';
  }

  @override
  String get str1317Yas => 'Miaka 13-17';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Unaweza kuongeza hadithi kwenye maktaba yako kwa kubofya kitufe. Maktaba yako ina sehemu mbili: Orodha ya Kusoma (hadithi ambazo umehifadhi) na Vipakuliwa (hadithi ambazo umepakua kwa kusoma nje ya mtandao).';

  @override
  String get paraCekmeTalepleri => 'Maombi ya Kujitoa';

  @override
  String get silver1 => 'Fedha';

  @override
  String get basliksiz => 'HAKUNA TITLE';

  @override
  String get enCokBegenilenler => 'ZINAZOPENDWA ZAIDI';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Hitilafu ya duka: $response.hitilafu';
  }

  @override
  String get tanitimlar => '🎬 Matangazo';

  @override
  String get ortakYazarAraEkle => 'Tafuta na Uongeze Waandishi Wenza';

  @override
  String get yazarlikStudyosu => 'Studio ya Kuandika';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Nitajaribu kutatua hali hiyo kidiplomasia.';

  @override
  String get ozelLinkBasligi => 'Kichwa Maalum cha Kiungo';

  @override
  String get okuyucuReaksiyonlariDuygu => 'Mitikio ya MSOMAJI (HISIA)';

  @override
  String profileInitErrorE(Object e) {
    return 'Hitilafu ya kuanzisha wasifu: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Mchakato wa ufadhili haukuweza kukamilika. Kunaweza kuwa na fedha za kutosha.';

  @override
  String get hikayeyiYayinla => 'Chapisha Hadithi';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Komesha hitilafu: $e';
  }

  @override
  String get yazarTavsiyesi => 'Pendekezo la Mwandishi';

  @override
  String get henuzBirOrtakYazar => 'Bado hakuna waandishi wenza walioongezwa.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Usajili unadhibitiwa kupitia Duka la Programu. Itajisasisha kiotomatiki isipokuwa ikiwa imeghairiwa angalau saa 24 kabla ya tarehe ya mwisho wa matumizi.';

  @override
  String get maraton => 'mbio za marathoni';

  @override
  String get characterdescription => 'TabiaMaelezo';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Je, mhusika aingie kwenye ngome ya zamani au atoroke msituni?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Anza mazungumzo kwa kutuma ujumbe wa kwanza!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Hadithi za siri na za kusisimua kabla ya kulala';

  @override
  String get yayinlananHikayeler => 'Hadithi Zilizochapishwa';

  @override
  String get newprofileimage => 'newProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Hatua $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Tumia chaguo. Nukuu yako itaundwa kama taswira maridadi na jalada la hadithi na unaweza kuishiriki kwenye mitandao ya kijamii.';

  @override
  String get cokDilliDuyuruSistemi => 'Mfumo wa Kutangaza kwa Lugha nyingi';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Chukua uzoefu wako wa kusoma hadi kiwango kinachofuata';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Hadithi • $stories(wafuasi) Wafuasi';
  }

  @override
  String get hizliAtlanan => '⚡ Ruka Haraka';

  @override
  String get profilCodex => 'Profaili - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Mandhari ya Urembo ya Kusoma na Njia za Pastel';

  @override
  String usernameprofiledata(Object profileData) {
    return '- jina la mtumiaji=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Mipangilio ya Bei ya Kazi';

  @override
  String get askinBinbirTonu => 'Vivuli Elfu vya Upendo';

  @override
  String get fransizcaFr => 'Kifaransa (FR)';

  @override
  String get kaldir => 'Ondoa';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Onyesho: $lang / 5';
  }

  @override
  String get premiumprovider => 'premiumProvider';

  @override
  String get secenekA => 'Chaguo A';

  @override
  String get incele => 'Kagua';

  @override
  String get enviamosUmLinkDe =>
      'Enviamos um link ya kuthibitishwa kwa email. Thibitisha suala la entrada (e pasta de spam) na ubonyeze bila kiungo.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Majadiliano ni eneo la jukwaa ambapo wanajamii wanaweza kuchapisha kuhusu hadithi au mada za jumla. Unaweza kuunda machapisho, kutoa maoni, kupenda na kujiunga na machapisho ya wengine.';

  @override
  String get haftaninEnIyileri => 'BORA KWA WIKI';

  @override
  String get acikTema => 'Fungua Mandhari';

  @override
  String get turkiye => 'Uturuki';

  @override
  String get sesli => 'KWA SAUTI';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Ulidhani umenaswa, lakini ulijikuta katika jiji la chini la ardhi lililoendelea ...';

  @override
  String get ispremiumonly => 'isPremiumOnly';

  @override
  String get enAktifAksam => 'Inayotumika Zaidi: Jioni';

  @override
  String get gezinmekIcinYonTuslari =>
      'Vifunguo vya Mishale / Upau wa Anga ili Kusogeza';

  @override
  String get narrationBasariylaYuklendi => 'Simulizi imepakiwa!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'wasifu_wa_mtumiaji/${currentUserId_}P1X__.sasa().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Hitilafu ya uteuzi wa picha: $e';
  }

  @override
  String get topluSistemMesaji1 => 'UJUMBE MKUBWA WA MFUMO';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'aya.$lastActiveParagraph. dropOffs';
  }

  @override
  String get zamanyolculugu => 'TimeTravel';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Sanidi hitilafu ya usikilizaji: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Alama imeongezwa: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Inarudi Inapakia Kiunzi';

  @override
  String get kullaniciDilDagilimi => '🌐 UGAWAJI WA LUGHA YA MTUMIAJI';

  @override
  String get hikayeninBirSonrakiBolumunde =>
      'Ni nini kinafuata katika hadithi?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Unaweza kujiunga na mfumo wa usajili wa mwandishi na kutuma maombi yako ili kupata usaidizi kutoka kwa wasomaji wako. Maombi yako yatakaguliwa na wasimamizi.';

  @override
  String get bagimsizCody => 'Cody ya Kujitegemea';

  @override
  String konumHatasiE(Object e) {
    return 'Hitilafu ya eneo: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Bado hakuna sehemu iliyochapishwa ya ramani ya joto.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Kiungo cha kuweka upya nenosiri kimetumwa kwa barua pepe. Angalia kikasha chako na folda ya barua taka.';

  @override
  String get yazmayaDevamEtmekIcin => 'Bofya ili kuendelea kuandika';

  @override
  String get yorumunuBegendi => 'amependa maoni yako.';

  @override
  String get studyoAraclari => 'Vyombo vya Studio';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Giza linakuja, lazima uwe tayari.';

  @override
  String get turkce => '🇹🇷 Kituruki';

  @override
  String get yeniKoleksiyonOlustur => 'Unda Mkusanyiko Mpya';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Hongera! Ulipata hazina iliyopotea ndani ya msitu na ukawa tajiri.';

  @override
  String get yazarAbonesi => 'MWANDISHI SUBSCRIBER';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Nenda kwenye ukurasa wa wasifu wa mtumiaji unayetaka kumzuia na kutoka kwenye menyu';

  @override
  String get ozelLinkUrl => 'URL Maalum ya Kiungo';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Hitilafu ya ukaguzi wa maktaba: $e';
  }

  @override
  String get str1Bolum1 => 'Sehemu ya 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Imeshindwa kuanzisha Firebase - Skipping Auth';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] alinukuu chapisho lako: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'Mpatanishi - kila mtu awe na furaha';

  @override
  String get turkceAhmetemel => 'Kituruki (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Masharti ya matumizi ya Codex na miongozo ya jumuiya.';

  @override
  String get coinGelir => 'Sarafu na Mapato';

  @override
  String get devamEtmekIcinRecord => 'Rekodi\\ ili kuendelea.';

  @override
  String get hazirlaniyor => 'Inajitayarisha...';

  @override
  String get moderasyonBasvuru => 'KIASI NA MATUMIZI';

  @override
  String get codexAiLetsYou =>
      'Codex AI hukuruhusu kuzungumza na wahusika wa hadithi kwa kutumia akili ya bandia. Muundo wa AI (Codex AI 2B) hutumika kabisa kwenye kifaa chako, hauhitaji intaneti, na data yako haiachi kamwe kwenye simu yako. Fikia gumzo la wahusika kutoka kwa ukurasa wa maelezo ya hadithi.';

  @override
  String get iniKesfet => 'Gundua';

  @override
  String get platformIstatistikleri => 'Takwimu za Jukwaa';

  @override
  String get charactername => 'characterName';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Futa akaunti yako kabisa. Kitendo hiki hakiwezi kutenduliwa.';

  @override
  String get sadeceAbonelerIcin => 'Kwa Wasajili Pekee';

  @override
  String get buyuBilgiGuctur => 'Uchawi - maarifa ni nguvu';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Baadhi ya sura katika hadithi za mfululizo wa Asili zinaweza kufungwa. Unaweza kufungua sehemu hizi kwa kutumia sarafu. Unapobofya sehemu iliyofungwa, kiasi kinachohitajika cha sarafu kinaonyeshwa. Ikiwa huna fedha za kutosha, tembelea Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Maslahi na Aina';

  @override
  String get ozelAbonelikSistemiIle =>
      'Anza kupata mapato kwa kutumia mfumo maalum wa usajili.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Imeundwa kwa Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Jumla $sortedEntries.urefu Lugha Tofauti';
  }

  @override
  String get firstappearance => 'kwanza Muonekano';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Kuhamasisha umati';

  @override
  String get toplamOkunma1 => 'JUMLA YA KUSOMA';

  @override
  String get secenekEklenmemisYolKesik =>
      'Hakuna Chaguo Zilizoongezwa (Mwisho Uliokufa)';

  @override
  String get oGeceSokakLambalari1 =>
      'Taa za barabarani hazikuzimika usiku huo. Lakini giza lilikuwa kali zaidi kuliko hapo awali.';

  @override
  String get ask1 => 'upendo';

  @override
  String get hikayenizeCarpiciBirIsim => 'Ipe hadithi yako jina la kuvutia';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'UJUMBE MAALUM KWA $userName';
  }

  @override
  String get henuzBirBolumYok => 'Bado hakuna sura';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.kiarabu';
  }

  @override
  String get mesajlarCodex => 'Ujumbe - Codex';

  @override
  String get kullaniciAdiHandle => 'Jina la mtumiaji (@shikio)';

  @override
  String get appStoreUzerinden => 'kupitia App Store';

  @override
  String get anaKarakterler => 'WAHUSIKA WAKUU';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.Cost Coin';
  }

  @override
  String get baslik => 'TITLE *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Mwandishi ataandika sura inayofuata kulingana na chaguo lenye kura nyingi! ($poll.jumla ya Kura zilizopigwa)';
  }

  @override
  String get efektlerUygulaniyor => 'Madhara yanatumika...';

  @override
  String get muzikManuelOlarakDurduruldu => 'Muziki ulisimamishwa kwa mikono.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Andika maelezo mafupi yatakayovutia wasomaji. Haya ni maandishi ya onyesho la hadithi yako...';

  @override
  String get hikayeTaslagaAlindi => 'Hadithi imeandaliwa';

  @override
  String hataEmessage(Object e) {
    return 'Hitilafu: $e.ujumbe';
  }

  @override
  String get motorBaslatilamadi => '(Injini imeshindwa kuanza)';

  @override
  String get icgudumeGuvenirim => 'Ninaamini silika yangu';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Fungua kwa $coinCost Coin';
  }

  @override
  String get kahramaninZihninden => 'KUTOKA KWA AKILI YA SHUJAA';

  @override
  String get enCokOkunanlar => 'WENGI WALIOSOMA';

  @override
  String get birKullanici => 'mtumiaji';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Ndiyo! Kama mwandishi, unaweza kuongeza madokezo ya sauti kwenye sura zako. Wasomaji wanaweza kusikiliza sauti ya mwandishi wakati wa kusoma sura. Kipengele hiki huimarisha uhusiano wa msomaji na mwandishi.';

  @override
  String get fransizcaFrancais => '🇫🇷 Kifaransa (Kifaransa)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Hitilafu ya upakiaji: $e';
  }

  @override
  String get populerYazarlar => 'Waandishi Maarufu';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Andika hadithi mpya, sura za moja kwa moja, na kukuza usomaji wako.';

  @override
  String yorumHatasiE(Object e) {
    return 'Hitilafu ya maoni: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Mapenzi ya shauku, kukutana bila kusahaulika na hisia kali';

  @override
  String get premiumOnly => 'Premium Pekee';

  @override
  String get seniEnIyiTanimlayan =>
      'Ni kipengele gani kinakufafanua vyema zaidi?';

  @override
  String get uyeliginizAktif => 'Uanachama wako Unatumika';

  @override
  String get cografiKonum => 'ENEO LA KIJIOGRAFIA';

  @override
  String get kararNoktasi => 'HATUA YA MAAMUZI';

  @override
  String get example1WeekEarly =>
      'Mfano: Wiki 1 ufikiaji wa mapema wa sura, haki za majina ya wahusika...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Tumia kidirisha cha kushoto ili kuanza kutuma ujumbe au kufungua mazungumzo mapya.';

  @override
  String get editorunVitrini => 'MAONYESHO YA MHARIRI';

  @override
  String get paylastiginBirSeyiBegendi => 'alipenda kitu ulichoshiriki';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Huwezi kuingiliana na mtumiaji huyu.';

  @override
  String get str0Coin => '] ?? 0 COIN';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count watumiaji (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'piga simu kwa msaada';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Falme za kichawi, dragons na safari za hadithi';

  @override
  String get bolumBitirmeOrani => 'Kiwango cha Kukamilisha Idara';

  @override
  String get yetersiz => 'KUTOTOSHA';

  @override
  String get alintiBegeni => 'Nukuu / Kama';

  @override
  String get sonAktiviteler => 'SHUGHULI ZA HIVI KARIBUNI';

  @override
  String get codexOrijinal => 'CODEX ORIGINAL';

  @override
  String get ingiltere => 'uingereza';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Ongeza uaminifu wako kwa kupata beji ya mwandishi iliyothibitishwa.';

  @override
  String get gunlukOkuma => 'Kusoma Kila Siku';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Tuma arifa za kuvutia ukitumia emojis ili kuvutia watumiaji kwenye programu.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Ongeza kura mwishoni mwa sehemu ambapo wasomaji wanaweza kupiga kura.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Hitilafu ya kutoa maandishi: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Hitilafu ya pato: $e';
  }

  @override
  String get yasDagilimi => '🎂 MGAWANYO WA UMRI';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Kidokezo cha Mapato: Kiwango chako cha ubadilishaji kiko $conversionRate.toStringAsFixed(1)%! Gharama ya sarafu kwa kila kipindi: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Ukaguzi wa hali ya juu haujafaulu: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 MGAWANYO WA JINSIA';

  @override
  String get birKullanici1 => 'Mtumiaji';

  @override
  String get henuzBirMesajlasmaGecmisi => 'Bado hakuna historia ya ujumbe.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'Hitilafu ya msikilizaji wa FCM: $e';
  }

  @override
  String get normalBolumUcreti => 'Ada ya Sehemu ya Kawaida';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Maelezo ya hadithi bado hayajaongezwa.';

  @override
  String get sesNetlestirme => 'Ufafanuzi wa Sauti';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Hitilafu ya uteuzi wa picha ya jalada: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.urefu Ongeza kwenye Mkusanyiko';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Imetumwa!';
  }

  @override
  String get seviyeAtladin => 'ULIINUA! 🎉';

  @override
  String get birGruptaHangiRolu => 'Una jukumu gani katika kikundi?';

  @override
  String get finansMagaza => 'FEDHA NA DUKA';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Unaweza kubadilisha kati ya Hali ya Usiku na Hali ya Mchana kwa kutumia swichi ya kugeuza mandhari kutoka kwenye menyu ya droo iliyo kwenye menyu ya juu kulia.';

  @override
  String get enCokTakipciliYazarlar => 'WAANDISHI WANAOFUATWA WENGI';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.ya(muktadha)!.aya $AppLocalizations! + 1 - $AppLocalizations.ya(muktadha)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Alitoa zawadi kwa sehemu yake!';

  @override
  String get firtinaHerSeyiYok =>
      'Dhoruba iliharibu kila kitu. Sasa wewe ndiye mtawala mpya wa kisiwa hiki ...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Soma hadithi hii nzuri ya mwingiliano katika programu ya Codex: $storyTitle';
  }

  @override
  String get akisKayip => 'Mtiririko na Hasara';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Hitilafu ya Kuleta Mwenendo: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis => 'Bado hakuna wasifu ulioongezwa.';

  @override
  String get coinprice => 'coinPrice';

  @override
  String get sonYildizGemisi => 'Nyota ya Mwisho';

  @override
  String get iyiBirBaslikVe =>
      'Kichwa kizuri na muhtasari huvutia msomaji wako 60% zaidi. Andika fupi na ya kuvutia.';

  @override
  String get profileimg => 'wasifuImg';

  @override
  String get ozgurluk => 'uhuru';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Ukiondoka, usajili wako utafutwa. Je, una uhakika?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Beji maalum ya malipo inaonekana kwenye wasifu na maoni yako.';

  @override
  String get isvicre => 'Uswisi';

  @override
  String bolumDocid(Object doc) {
    return 'Sehemu ya $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'WENGI WALITOA MAONI';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Hatua za kwanza za maisha kwenye sayari nyekundu.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Hitilafu ya kuunda gumzo: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Bado hakuna historia ya kina au maelezo kuhusu eneo hili.';

  @override
  String get yukle => 'Pakia';

  @override
  String get efsaneOlarakHatirlananBir =>
      'Na shujaa anayekumbukwa kama hadithi';

  @override
  String get hataOlustu1 => 'Hitilafu imetokea:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Unaweza kuanza kutoka mwanzo au kusanidi hadithi yako kwa sekunde chache ukitumia kiolezo chetu kilichotengenezwa tayari.';

  @override
  String get girisYapKayitOl => 'Ingia / Jisajili';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Ujumbe uliopokelewa kwa mbele: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Badilisha Jina la Chumba';

  @override
  String get onemliBilgilendirme => '⚠️ TAARIFA MUHIMU';

  @override
  String get isimsizDugum => 'Node isiyo na jina';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.katikaSiku ~/ miezi 30 iliyopita';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Sasisha nenosiri la akaunti yako kwa usalama.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Bado huna historia yoyote ya kusoma.\\nAnza kusoma hadithi!';

  @override
  String bolumI11(Object i) {
    return 'Sehemu $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'HATARI KUACHA';

  @override
  String get gizliGucSessizceHallederim =>
      'Nguvu iliyofichwa - ninaishughulikia kimya kimya';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Ulipofungua macho yako, ulijikuta kwenye kisiwa kisichojulikana. Kuna njia mbili mbele yako ...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Karibu, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Hitilafu ya Kuingia kwenye Google: $e';
  }

  @override
  String get cikVeSil => 'Acha na Futa';

  @override
  String get codexIkiAnaHikaye =>
      'Codex inatoa miundo miwili kuu ya hadithi:\\n\\n• Hadithi ya Kawaida: Kuandika sura kwa mtindo wa kitamaduni wa vitabu.\\n• Hadithi ya Gumzo: Kusimulia hadithi katika muundo wa ujumbe (mazungumzo ya mtindo wa WhatsApp).\\n\\nUnaweza kuongeza, kuhariri na kuchapisha sura katika miundo yote miwili.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Usajili wa kila mwezi wa Codex Premium hutoa:\\n\\n• Hali bila matangazo\\n• Codex 45 Coins kila mwezi\\n• Beji ya kipekee kwenye wasifu na maoni yako\\n\\nUsajili unadhibitiwa kupitia Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X Jina la mtumiaji';

  @override
  String get bolumSayisi => 'Idadi ya Vipindi';

  @override
  String get kitaplikta => 'katika maktaba';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Orodhesha maamuzi 2 tofauti ambayo msomaji anaweza kufanya.';

  @override
  String get yazarOnaylariMaviTik => 'Idhini ya Mwandishi (Tiki ya Bluu)';

  @override
  String get yayinlananHikaye => 'STORI ILIYOCHAPISHWA';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Bofya hapo juu ili kuonyesha tangazo maalum kwa watumiaji wanaofungua programu.';

  @override
  String get yayinlaniyor => 'Inachapisha...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price Sarafu/mwezi';
  }

  @override
  String get farkliHesaplaGirisYap => 'Ingia/Toka Kwa Akaunti Tofauti';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Ujumbe huu utatumwa kwa watumiaji wote kwenye jukwaa bila ubaguzi. Tafadhali tumia kwa uangalifu.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Muda unakwenda. Je, tutapata ukweli?';

  @override
  String get yazarStudyosu1 => 'STUDIO YA MWANDISHI';

  @override
  String get secki => 'SELECTION';

  @override
  String get danismanPlanYaparim => 'Mshauri - Ninapanga mipango';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Niliposimama kwenye ukingo wa mwisho wa ulimwengu, hakuna kitu kilichosalia cha kutazama nyuma. Mnong\'ono tu na kumbukumbu inayoangaza.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Hitilafu ya kupakia memo ya sauti: $e';
  }

  @override
  String get herTurluSoruVe => 'Kwa maswali na mapendekezo yoyote';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Mvua nyepesi & mdundo wa lofi katika kusawazisha na wasomaji katika chumba tulivu';

  @override
  String get profilCodex1 => '- Profaili - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Hitilafu ya kucheza muziki: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Gonga aikoni ya maoni iliyo chini ya skrini ya kusoma ili kuandika maoni kuhusu sura hiyo. Unaweza pia kuchagua aya ili kuacha maoni ya ndani moja kwa moja kwenye sehemu hiyo mahususi.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Jana $DateFormat.Hm().muundo(tarehe)';
  }

  @override
  String get gozDinlendirmeMaviIsik =>
      '👁 Mapumziko ya Macho (Kichujio cha Mwanga wa Bluu)';

  @override
  String get podcastTarzi => 'mtindo wa podcast';

  @override
  String get tumHikayeler => 'Hadithi Zote';

  @override
  String get baslangic => 'Anza';

  @override
  String get kararAnketiEkle => 'Ongeza Utafiti wa Uamuzi';

  @override
  String get buttonInTheBottom =>
      'kitufe kwenye menyu ya chini ili kuunda hadithi mpya. Ongeza kichwa, picha ya jalada, kategoria, lebo na maelezo ya mhusika. Kisha chagua kati ya';

  @override
  String get dileGoreBildirimGonder => 'TUMA TAARIFA KWA LUGHA';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Bofya hadithi kwenye ukurasa wa nyumbani au katika sehemu ya Gundua. Kwenye ukurasa wa maelezo ya hadithi';

  @override
  String get oGeceSokakLambalari2 =>
      'Taa za barabarani hazikuzimika usiku huo. Lakini giza lilikuwa kali kuliko hapo awali ...';

  @override
  String get interaktif => 'mwingiliano';

  @override
  String get codexYazari => 'Mwandishi wa Codex';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Hitilafu katika kusoma Swipes (Angalia Kanuni): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Kwa kujisajili kwa mwandishi huyu, unapata ufikiaji wa vipindi vya kipekee, maudhui ya nyuma ya pazia, na haki za jumuiya ya waandishi.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.katikaSaa zilizopita';
  }

  @override
  String get comez => 'novice';

  @override
  String get introduceTuCorreoPara =>
      'Tambulisha tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'Arifa kwa Lugha';

  @override
  String get topluAlimdaBolumUcreti => 'Ada ya Sehemu kwa Ununuzi wa Wingi';

  @override
  String get fotograf => 'picha';

  @override
  String get donusumOrani => 'Kiwango cha ubadilishaji';

  @override
  String get kategoriSecin => 'Chagua kategoria';

  @override
  String get netGelirYazaraKalan => 'Mapato halisi (Salio kwa Mwandishi)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'Katika sura zilizo na masimulizi ya sauti, kicheza sauti cha ubora hufungua. Inatoa vipengele kama vile ufuatiliaji wa maandishi wa mtindo wa karaoke, kusawazisha, kuweka alamisho, udhibiti wa kasi, kipima muda na vipakuliwa.';

  @override
  String get geceOkumalari => 'Masomo ya Usiku';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'Beji ya kipekee inaonekana kwenye wasifu na maoni yako.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'Hadithi hii ni bure. Badilisha chaguo za bei katika mipangilio ili uanze kupata sarafu.';

  @override
  String get kullaniciDuzeltildi => '] mtumiaji amesahihishwa.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Kila kitu hapa ni tofauti sana na inaonekana ...';

  @override
  String get genelBakis => 'MUHTASARI';

  @override
  String countKisi(int count) {
    return '$count watu';
  }

  @override
  String hataE1(Object e) {
    return 'Hitilafu: $e';
  }

  @override
  String get secenekB => 'Chaguo B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:alisema|aliuliza|akapiga kelele|alinong\'ona|akasema)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODEX COIN';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins ndio sarafu pepe ya ndani ya programu. Unaweza kuzipata kwa:\\n\\n• Kuingia kila siku\\n• Kusoma hadithi\\n• Kuondoka\\n• Kujishindia beji za mafanikio\\n• Kuweka nafasi ya juu kwenye Ubao wa Wanaoongoza\\n\\nUnaweza pia kununua sarafu kutoka kwa Coin Store kupitia Google Play.';

  @override
  String get yonetDuzenle => 'Dhibiti na Uhariri';

  @override
  String get sonSoruSeninHikyen =>
      'Swali la mwisho: Hadithi yako inapaswa kuishaje?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Unaweza kuanza kusoma kwa kubonyeza kitufe. Unaweza kubadilisha ukubwa wa maandishi, fonti, nafasi ya mstari na mandhari ya kusoma (Nuru, Giza, Sepia, Karatasi) kwenye skrini ya kusoma.';

  @override
  String get tamamlandi1 => 'imekamilika';

  @override
  String get takipciler => 'wafuasi';

  @override
  String get dugum => 'Nodi';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Jiunge nasi kuandika hadithi yako mwenyewe, kujadili na jamii na zaidi.';

  @override
  String get premiumEserinizBulunmuyor => 'Huna Kazi ya Kulipiwa';

  @override
  String get huzun => '#huzuni';

  @override
  String get buyukSavaslarVeZaferler => 'Vita kubwa na ushindi';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Returning CompleteProfileScreen';

  @override
  String get takipEt => 'FUATA';

  @override
  String get noPremiumStoriesYet => 'Bado Hakuna Hadithi Zinazolipiwa';

  @override
  String get turkceTr => 'Kituruki (TR)';

  @override
  String get islemler => 'Shughuli';

  @override
  String get dengeliOkuma => 'KUSOMA KWA USAWAZIKO';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Vivuli vya zamani vinatufuata...';

  @override
  String get ortKalmaSuresi => 'Wastani. Urefu wa Kukaa';

  @override
  String get kufur1 => 'kuapa1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Sehemu: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Msaidie mwandishi huyu kutoa hadithi bora na kuunda ulimwengu mpya kwa kumuunga mkono! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Unganisha yako na hadithi yako iliyochapishwa.';

  @override
  String get aktifKullanicilarGorecek => 'Imetumika (Watumiaji wataona)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders inasomwa katika sehemu hii';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Gundua - Kodeksi';
  }

  @override
  String get butonunaTiklayin => 'Bofya kitufe.';

  @override
  String get sanaAnlatmamGerekenBuyuk => 'Nina siri kubwa ya kukueleza... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount watu kwa sasa wanasoma hadithi hii na wewe';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Majadiliano - Kodeksi';
  }

  @override
  String get channelNameOnProfile => 'Jina la Kituo kwenye Wasifu';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Hitilafu ya awali ya ujumbe: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'SAA HALISI ZA KUSOMA ZA SIKU';

  @override
  String get profilimCodex => 'Wasifu Wangu - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Kwa kubofya , unaweza kuona hadithi zote ambazo umesoma, kipindi cha mwisho ulichoacha na muda wako wa kusoma.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Returning MainScreen!';

  @override
  String get bunuOkuyanlarSunuDa => 'Watu Waliosoma Hii Pia Waliisoma Hii';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Dhibiti matangazo yanayoonekana watumiaji wanapofungua programu au tovuti, muda wao na viwango vyao vya kutazama/bofya hapa.';

  @override
  String get banaGercektenGuveniyorMusun => 'Je, unaniamini kweli?';

  @override
  String get yazaski => 'SummerLove';

  @override
  String get kagit1 => 'karatasi';

  @override
  String get chaptersWithAudioNarration =>
      'Sura zenye masimulizi ya sauti hufungua kicheza sauti cha hali ya juu kinachoangazia ufuatiliaji wa maandishi kwa mtindo wa karaoke, kisawazisha, alamisho, udhibiti wa kasi, kipima muda na chaguzi za kupakua.';

  @override
  String get isimsizEser => 'Kazi Isiyo na Jina';

  @override
  String get henuzHikayeBulunamadi => 'Bado hakuna hadithi zilizopatikana';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Chunguza - Kodeksi';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Sauti unayosikia unapofunga macho yako kwa kweli ni mlio wa kimya wa zamani.';

  @override
  String get kullaniciYok => 'Hakuna watumiaji!';

  @override
  String get str1824Yas => 'Miaka 18-24';

  @override
  String get yorumOrani => 'Kiwango cha Maoni';

  @override
  String get isimsizKitap => 'Kitabu Kisicho na Jina';

  @override
  String get muzikJustaudioIleBaslatildi => 'Muziki ulianza kwa sauti_tu.';

  @override
  String get terkNoktasi => '🔴 Sehemu ya Kuacha';

  @override
  String get italya => 'Italia';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Sarafu';
  }

  @override
  String get sistemYapilandirma => 'MFUMO & USAFIRISHAJI';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.katikaDakika zilizopita';
  }

  @override
  String get bosZamanlarindaNeYaparsin =>
      'Unafanya nini katika muda wako wa ziada?';

  @override
  String get ara => 'Tafuta...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.katikaSaa zilizopita';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Sarafu';
  }

  @override
  String get acilisPopupDuyurulari => 'Kufungua Matangazo Ibukizi';

  @override
  String get zorBirKararVermek =>
      'Unapaswa kufanya uamuzi mgumu. Chochote unachofanya?';

  @override
  String get paylastiginBirSeyiBegendi1 => '] alipenda kitu ulichoshiriki.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'Hebu afungue mlango wa siri katika ngome';

  @override
  String get sistemMesaji => 'Ujumbe wa Mfumo';

  @override
  String get codex => 'Kodeksi ✨';

  @override
  String get hedefDil => 'Lugha Lengwa';

  @override
  String get ozet => 'MUHTASARI';

  @override
  String get satislar => 'MAUZO';

  @override
  String get odemeler => 'MALIPO';

  @override
  String get magaza => 'DUKA';

  @override
  String get belirtmekIstemiyorum => 'Pendelea Kutosema';

  @override
  String get sohbetEt => 'Soga';

  @override
  String get begeni => 'Kama';

  @override
  String get yeniYanit => 'Jibu Jipya';

  @override
  String get konumIzniReddedildi => 'Ruhusa ya eneo imekataliwa';

  @override
  String get harikaBirHikayeYaz => 'Andika Hadithi Kubwa!';

  @override
  String get paylas => 'Shiriki';

  @override
  String get yolunSonuBelirsiz => 'Mwisho wa njia hauna uhakika...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Mapato, ununuzi na majukumu';

  @override
  String get codexWrapped1 => 'Codex Imefungwa';

  @override
  String get memberAddedSuccessfully => 'Mwanachama ameongezwa!';

  @override
  String get addMember => 'Ongeza Mwanachama';

  @override
  String get searchByUsername => 'Tafuta kwa jina la mtumiaji...';

  @override
  String get shareChannel => 'Shiriki Kituo';

  @override
  String get addMembers1 => 'Ongeza Wanachama';

  @override
  String get editChannel1 => 'Badilisha Kituo';

  @override
  String get deleteChannel => 'Futa Kituo';

  @override
  String get thisActionCannotBeUndone => 'Kitendo hiki hakiwezi kutenduliwa';

  @override
  String get deleteChannel1 => 'Ungependa kufuta Kituo?';

  @override
  String get leaveChannel => 'Ondoka kwenye Kituo';

  @override
  String get youWillNoLongerReceiveMessages => 'Hutapokea tena ujumbe';

  @override
  String get leaveChannel1 => 'Ungependa kuondoka kwenye Kituo?';

  @override
  String get inviteOthersToJoin => 'Alika wengine kujiunga';

  @override
  String get channelId => 'Kitambulisho cha Kituo';

  @override
  String get channelIdCopiedToClipboard =>
      'Kitambulisho cha kituo kimenakiliwa kwenye ubao wa kunakili';

  @override
  String get channelOwner => 'MMILIKI WA KITUO';

  @override
  String get roomManagement => 'USIMAMIZI WA CHUMBA';

  @override
  String get changePassword1 => 'Badilisha Nenosiri';

  @override
  String get detayPaneli => 'Jopo la Maelezo';

  @override
  String get dilLanguage => 'Lugha';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Mfumo wa Urekebishaji';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Andika sentensi ya kuvutia au nukuu ili kuvutia wasomaji.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Unaweza kuongeza manukuu au muktadha mfupi.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Pakia picha ya mandharinyuma maalum au ubadilishe viwango vya rangi kukufaa.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'Ipe hadithi yako jina la kuvutia';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Ninamiliki hakimiliki ya hadithi hii.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Hadithi hii ina maudhui ya watu wazima.';

  @override
  String get codexOriginals1 => 'Asili za Codex';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Hadithi nyingi zilizosomwa na kujadiliwa na jamii';

  @override
  String get enCokOkunan10Hikaye => 'Hadithi 10 Bora Zinazosomwa Zaidi';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Uchawi, matukio, shule na ulimwengu unaozama';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Vito vya juu, vilivyofichwa vinavyosubiri kugunduliwa';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Dhibiti usalama wa akaunti yako na mapendeleo ya mtumiaji.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Pata pesa kutokana na kazi zako, boresha hali yako ya mwandishi na ujiunge na matukio.';

  @override
  String get toplulukEtkinlikler => 'Jumuiya na Matukio';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Sheria za jukwaa, masharti ya matumizi na sera za faragha.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Fikia usimamizi wa mfumo, udhibiti, fedha na zana za maonyesho.';

  @override
  String get kutuphane => 'Maktaba';

  @override
  String get romanVeyaOykuKurgusuOlusturun =>
      'Unda riwaya au hadithi ya kubuni';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Kituo hiki ni cha arifa za ndani ya programu.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Hutuma arifa za emoji kulingana na lugha ya kifaa.';

  @override
  String get addPeopleToRoom => 'Ongeza Watu kwenye Chumba';

  @override
  String get searchMembers1 => 'Tafuta wanachama';

  @override
  String get noAccessibleMembersFound =>
      'Hakuna wanachama wanaoweza kufikiwa waliopatikana.';

  @override
  String get roomName => 'Jina la Chumba';

  @override
  String get categoryName => 'Jina la Kategoria';

  @override
  String get voiceRoomFree => 'Chumba cha Sauti (Bure)';

  @override
  String get imageUrlOptional => 'URL ya Picha (Si lazima)';

  @override
  String get perdePitch => 'Lami';

  @override
  String get syncStats => 'Sawazisha Takwimu';

  @override
  String get shareToChannel => 'Shiriki kwenye Kituo';

  @override
  String commentCountYorum(int count) {
    return '$count Maoni';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Hadithi • $stories Wafuasi';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Imeundwa kwa Codex';
  }

  @override
  String priceCoinAy(String price) {
    return '$price Sarafu kwa mwezi';
  }

  @override
  String sleepTimerDk(int minutes) {
    return 'Dak $minutes';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Maneno';
  }

  @override
  String durumStatus(String status) {
    return 'HALI: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'UKUBWA WA NEMBO: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'TAREHE: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Andika lebo na ubonyeze Ingiza';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Andika jina la mhusika na ubonyeze Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Mfululizo wa kipekee unaweza kusoma kwenye Codex pekee';

  @override
  String codexWrappedYear(String year) {
    return 'Kodeksi Iliyofungwa $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 Kodeksi Iliyofungwa $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'Alama $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'Mimi ni $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ Mfumo Umerekebishwa: $result';
  }

  @override
  String get varsayilan => 'CHAGUO';

  @override
  String get ornBolum4tenDiyalog =>
      'K.m., Mazungumzo yasiyoweza kusahaulika kutoka Sura ya 4...';

  @override
  String get profilFotografiSubtitle =>
      'Ishara ya mduara ambayo itaonekana katika hadithi na maoni yako.';

  @override
  String get kapakFotografiSubtitle =>
      'Mwonekano mpana wa kuonekana juu ya wasifu wako. Inayopendekezwa: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName ilikupa zawadi ya sura \"$senderName\"!';
  }

  @override
  String get birOkur => 'Msomaji';

  @override
  String get codysStudyo => 'STUDIO YA CODY';

  @override
  String get yeniCodysTeaserOlustur => 'Unda Kichapishi Kipya cha Cody';

  @override
  String get codysYayinla => 'Chapisha Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Chapisha Tea ya Cody kwenye Gundua';

  @override
  String get hikayeBaglantisiIstegeBagli =>
      '1. Muunganisho wa Hadithi (Si lazima)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Unganisha kichochezi chako cha Cody na mojawapo ya hadithi zako zilizochapishwa.';

  @override
  String get alintiTeaserMetni => '2. Maandishi ya Nukuu na Kichochezi';

  @override
  String get yazarNotuAciklama =>
      '3. Ujumbe wa Mwandishi / Maelezo (Si lazima)';

  @override
  String get gorselDegradeTasarimi => '4. Muundo wa Visual & Gradient';

  @override
  String get bagimsizCodys => 'Cody ya Kujitegemea';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Huna hadithi zozote zilizochapishwa. Unaweza pia kuchapisha Cody kwa kujitegemea.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Lazima uingie ili kushiriki Cody\'s.';

  @override
  String get codysBasariylaYayinlandi => 'Cody imechapishwa kwa mafanikio! 🎉';

  @override
  String get codysOlusturCodex => 'Unda Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Je, una uhakika unataka kufuta nodi \"$title\"?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" imefutwa.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Soma hadithi hii ya ajabu ya mwingiliano kwenye programu ya Codex: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Andika maelezo mafupi ili kuvutia wasomaji. Haya ni maandishi ya onyesho la hadithi yako...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Nenosiri halikuweza kuundwa: $error';
  }

  @override
  String get buradanBaslaUst => '1. ANZA HAPA';

  @override
  String get hikayeSonuUst => 'HADITHI MWISHO';

  @override
  String get kararNoktasiUst => 'HATUA YA MAAMUZI';

  @override
  String get son => 'Mwisho';

  @override
  String get eksik => 'Haipo';

  @override
  String get baslikZorunlu => 'TITLE *';

  @override
  String get kategoriZorunlu => 'KAtegoria *';

  @override
  String get dilZorunlu => 'LUGHA *';

  @override
  String get hedefKitle => 'WATU LENGO';

  @override
  String get kapakResmiUst => 'PICHA YA JALADA';

  @override
  String get orijinal => 'Asili';

  @override
  String get isimsizHikaye => 'Hadithi Isiyo na Kichwa';

  @override
  String get azOnce => 'Sasa hivi';

  @override
  String get begen => 'Kama';

  @override
  String get yorum => 'Maoni';

  @override
  String get hediye => 'Zawadi';

  @override
  String get geri => 'Nyuma';

  @override
  String get yetiskin => 'Mzima';

  @override
  String get karakterler => 'Wahusika';

  @override
  String get evet => 'Ndiyo';

  @override
  String get hayir => 'Hapana';

  @override
  String get genel => 'Mkuu';

  @override
  String get detaylar => 'Maelezo';

  @override
  String get ayarlar => 'Mipangilio';

  @override
  String get yeniHikayeOlustur => 'Unda Hadithi Mpya';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Bainisha maelezo ya msingi ya hadithi yako';

  @override
  String get anonim => 'Asiyejulikana';

  @override
  String get bolumlerUpper => 'SURA';

  @override
  String get yazarUpper => 'MWANDISHI';

  @override
  String get yorumlarUpper => 'MAONI';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'INTERACTIVE';

  @override
  String get goruntulenmeStat => 'Maoni';

  @override
  String get begeniStat => 'Anapenda';

  @override
  String get yorumStat => 'Maoni';

  @override
  String get kelimeStat => 'Maneno';

  @override
  String get okumaStat => 'Muda wa Kusoma';

  @override
  String get yayinTarihiLabel => 'Tarehe Iliyochapishwa';

  @override
  String get durumLabel => 'Hali';

  @override
  String get dilLabel => 'Lugha';

  @override
  String get telifLabel => 'Hakimiliki';

  @override
  String get hedefKitleLabel => 'Watazamaji Walengwa';

  @override
  String get kelimeSuffix => 'maneno';

  @override
  String get dakikaSuffix => 'min';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return 'Sura ya $number';
  }

  @override
  String get badgeOriginal => 'ASILI';

  @override
  String get readsCountSuffix => 'Inasoma';

  @override
  String get likesCountSuffix => 'Anapenda';

  @override
  String get collectionNightReadsTitle => 'Inasoma Usiku';

  @override
  String get collectionNightReadsSubtitle =>
      'Hadithi za siri na za kusisimua kabla ya kulala';

  @override
  String get collectionEpicWorldsTitle => 'Ulimwengu wa Epic';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Falme za kichawi, mazimwi, na safari za hadithi';

  @override
  String get collectionHeartbeatTitle => 'Mapigo ya moyo';

  @override
  String get collectionHeartbeatSubtitle =>
      'Mapenzi yenye shauku, mikutano isiyosahaulika, na hisia kali';

  @override
  String get tagTrailers => '🎬 Trela';

  @override
  String get tagAudio => '🎙️ Sauti';

  @override
  String get tagNewDiscoveries => '✨ Mavumbuzi Mapya';

  @override
  String get startCodysFeed => 'Anzisha Milisho ya Cody';

  @override
  String get firstChapter => 'Sura ya 1';

  @override
  String get untitledBook => 'Kitabu Kisicho na Jina';

  @override
  String get tagGlobal => 'Ulimwenguni';

  @override
  String get enYeni => 'Mpya zaidi';

  @override
  String get sonuc => 'Matokeo';

  @override
  String get aboutUs => 'Kuhusu Sisi';

  @override
  String get rules => 'Kanuni za Jumuiya';

  @override
  String get contact => 'Wasiliana na Usaidizi';

  @override
  String get legalNotice => 'Notisi ya Kisheria';

  @override
  String get aboutUsTitle => 'Kuhusu Codex';

  @override
  String get aboutUsContent =>
      'KARIBU KWENYE CODEX - BAADAYE YA USIMULIZI WA STORY ZA KIDIJITALI\n\n1. SISI NI NANI\nCodex ni jukwaa shirikishi la kizazi kijacho la usomaji wa hadithi na uandishi wa ubunifu iliyoundwa kwa ajili ya wasomaji na waandishi duniani kote. Tunachanganya muundo wa kuvutia wa kuona, mbinu za uchaguzi wa masimulizi kulingana na tawi, mijadala ya jumuiya na uchumaji wa mapato wa watayarishi katika utumiaji wa mifumo mtambuka unaopatikana kwenye Wavuti, iOS na Android.\n\n2. UZOEFU WA KUSOMA MWINGILIANO\n- Chaguo za Msomaji: Unda hadithi katika sehemu kuu za makutano na uchunguze miisho mbadala.\n- Nukuu Fupi za Cody: Gundua matukio ya hadithi ya kuvutia, manukuu na vivutio vilivyoundwa kwa kadi maalum za upinde rangi.\n- Sauti na Simulizi: Sikiliza hadithi zilizo na sauti nzuri ya simulizi na uchezaji wa sauti wa kina.\n- Majadiliano ya Moja kwa Moja na Maoni ya Ndani: Ungana na wasomaji wenzako ndani ya aya za sura.\n\n3. KWA WAANDISHI NA WAUNDISHI\n- Uchumaji wa Mapato kwa Watayarishi: Pata mapato kutokana na hadithi zako kupitia kufuli za sura zinazolipishwa, vidokezo vya wasomaji na usajili wa kipekee wa waandishi.\n- Studio ya Watayarishi: Rasimu ya hadithi, dhibiti laha za wahusika, weka nodi za matawi, fuatilia uchanganuzi na uweke mapendeleo ya bei ya kufungua sura.\n- Beji Za Mwandishi Zilizothibitishwa: Jenga sifa, pata uwezo wa kutambulika kwenye mabango yanayovuma na utoe mapato moja kwa moja kwenye akaunti yako ya benki.\n\n4. UPATIKANAJI WA KIMATAIFA\nCodex imejanibishwa katika lugha 60 za kimataifa kwa tafsiri ya papo hapo na muundo wa wavuti unaoitikia, unaowawezesha wasimulizi na wasomaji katika kila bara.\n\nDhamira: Kuwezesha kila sauti kusimulia hadithi yao na kuwapa wasomaji ulimwengu wa kuzama usio na mipaka.';

  @override
  String get communityRulesTitle => 'Miongozo ya Jumuiya na Kanuni za Maudhui';

  @override
  String get communityRulesContent =>
      'MIONGOZO YA JUMUIYA YA CODEX & SERA ZA MAUDHUI\nIlisasishwa Mwisho: 2026\n\n1. HESHIMA NA USALAMA\nCodex ni jumuiya inayokaribisha kwa usemi wa ubunifu. Tunadumisha uvumilivu wa sifuri kwa:\n- Unyanyasaji, uonevu, vitisho au matamshi ya chuki yanayolenga rangi, kabila, dini, ulemavu, jinsia au mwelekeo wa kingono.\n- Doxxing, kushiriki maelezo ya kibinafsi ya kibinafsi, au kuiga watu wengine au waundaji.\n\n2. MALI AKILI & KAZI HALISI\n- Unahifadhi 100% ya haki zako za uvumbuzi kwa hadithi asili zilizochapishwa kwenye Codex.\n- Wizi, kunakili, kutafsiri bila idhini ya wazi, au kupakia kazi zilizo na hakimiliki ni marufuku kabisa.\n- Kurudia ukiukaji wa hakimiliki husababisha kusimamishwa kwa akaunti kwa kudumu na kuondolewa kwa maudhui.\n\n3. MAUDHUI YALIYOKOMAA NA NYETI\n- Hadithi zilizo na mandhari ya watu wazima (vurugu, mahaba waziwazi, vichekesho vya kisaikolojia) lazima zitambulishwe ipasavyo na lebo ya 18+ Mature inapochapishwa.\n- Maudhui ya lugha chafu isiyo na lebo au maudhui yanayohusisha madhara kwa watoto yatafutwa kabisa mara moja.\n\n4. MATUMIZI HAKI NA MWENENDO WA JAMII\n- Usitume maoni kwenye sehemu za maoni, ubao wa majadiliano, au orodha za kusoma zilizo na viungo vya utangazaji au maudhui yasiyohusika.\n- Udanganyifu wa vipimo vya usomaji, uongezaji kura bandia au akaunti za roboti umepigwa marufuku kabisa.';

  @override
  String get contactUsTitle => 'Anwani na Kituo cha Usaidizi';

  @override
  String get contactUsContent =>
      'UNAHITAJI MSAADA AU UNA MASWALI? TUKO HAPA KWA AJILI YAKO\n\n1. BARUA RASMI YA MSAADA\nKwa usaidizi wa kiufundi, maswali ya akaunti, maswali ya malipo/wallet au maoni ya jumla:\n- Barua pepe: hello@codexstories.com\n- Muda wa Kawaida wa Kujibu: Ndani ya saa 24-48 za kazi.\n\n2. MWANDISHI & MSAADA WA UHAKIKI\nIkiwa wewe ni mwandishi unaomba hali ya beji iliyothibitishwa, ubia wa mapato ya usajili, au maswali ya mkataba:\n- Kiambishi awali cha mstari wa mada: [Msaada wa Mwandishi] au [Ombi la Uthibitishaji]\n- Tuma kwa: hello@codexstories.com\n\n3. ANGALIZO ZA COPYRIGHT & DMCA\nIkiwa unaamini kuwa maudhui kwenye Codex yanakiuka hakimiliki yako, tafadhali toa:\n- Utambulisho wa kazi iliyo na hakimiliki.\n- URL/Kiungo cha nyenzo inayokiuka.\n- Uthibitisho wa umiliki na maelezo ya mawasiliano.\n- Tuma kwa: hello@codexstories.com na somo [Notisi ya DMCA].\n\n4. KIJAMII NA KIJAMII\nFuata chaneli zetu rasmi kwa masasisho ya jukwaa, mashindano ya uandishi, na changamoto za kusoma.';

  @override
  String get legalDisclosureFullContent =>
      'HABARI ZA KISHERIA, SERA YA UCHUMIZAJI NA KANUSHO\nIlisasishwa Mwisho: 2026\n\n1. UCHUMI WA SARAFU YA DIGITAL\n- Sarafu zinazonunuliwa ndani ya Codex ni bidhaa pepe za ndani ya programu zinazotumiwa pekee kufungua sura zinazolipiwa, watoa vidokezo na kufikia maudhui ya kipekee.\n- Sarafu za mtandao hazina pesa sawa na haziwezi kurejeshwa au kuhamishwa nje ya jukwaa.\n\n2. MAPATO YA WAANDISHI NA KUONDOLEWA\n- Waandishi walioidhinishwa ambao hupata sarafu kupitia sura zilizofungwa, pasi za mteja, na vidokezo wanaweza kuomba malipo ya fiat kupitia Wallet Wallet.\n- Maombi ya malipo yanategemea viwango vya chini vya uondoaji, uthibitishaji wa kawaida wa uchakataji na kanuni za kodi za eneo.\n\n3. ADA YA JUKWAA & GHARAMA ZA UENDESHAJI\n- Codex inabaki na ada ya kawaida ya jukwaa ili kugharamia miundombinu ya seva, hifadhi ya data ya wingu, kamisheni za kichakataji malipo na urekebishaji wa vipengele unaoendelea.\n\n4. KANUSHO LA DHIMA\n- Hadithi, maoni na mijadala yote inayotokana na watumiaji huwakilisha tu maoni ya waandishi husika.\n- Codex haitoi uthibitisho kwamba huduma haitakatizwa au bila hitilafu, lakini inajitahidi kupata uaminifu wa juu zaidi na uadilifu wa data.';

  @override
  String get webGuestBannerText =>
      'Tafadhali ingia ili kusoma hadithi na sura kwenye Codex.';

  @override
  String get storyPricingSettings => 'Mipangilio ya Bei ya Hadithi';

  @override
  String get manageStory => 'Dhibiti';

  @override
  String get notificationsSeoDesc => 'Arifa za Codex na Kituo cha Maoni.';

  @override
  String get notificationsSubtitle =>
      'Shughuli kwenye hadithi zako, mwingiliano wa kusoma, na matangazo ya jumuiya';

  @override
  String get markAllReadSuccess => 'Arifa zote zimetiwa alama kuwa zimesomwa.';

  @override
  String get supportAndFeedback => 'Usaidizi na Maoni';

  @override
  String get noNotificationsYet => 'Bado hakuna arifa.';

  @override
  String get contactCodexTeam => 'Wasiliana na Timu ya Codex';

  @override
  String get contactCodexTeamDesc =>
      'Shiriki maoni yako, mawazo ya vipengele, au masuala ya kiufundi nasi.';

  @override
  String get feedbackSentSuccess =>
      'Maoni yako yametumwa kwa mafanikio. Asante!';

  @override
  String get loginToViewNotifications => 'Ingia ili kuona arifa zako';

  @override
  String get leaderboardSeoDesc =>
      'Ubao wa Viongozi wa Codex: Waandishi wa cheo cha juu, kazi zinazovuma na wasomaji wengi wanaofanya kazi.';

  @override
  String get leaderboardSubtitle =>
      'Waandishi wa nafasi za juu, kazi zinazovuma, na wasomaji wengi wanaofanya kazi kwenye Codex';

  @override
  String get metricReads => 'Inasoma';

  @override
  String get liste => 'Orodha';

  @override
  String get alinti => 'Nukuu';

  @override
  String get kategorilerVeKanallar => 'Kategoria na Idhaa';

  @override
  String get tartismaBaslatAciklama =>
      'Shiriki mawazo yako na jamii, uliza maswali au jadili nadharia.';

  @override
  String get reklamKoduHtmlScript =>
      'Msimbo wa Tangazo (HTML / Hati / Google Adsense)';

  @override
  String get yayinlaKisaYol => 'kuchapisha haraka';

  @override
  String get gundemdekiKonular => 'Mada Zinazovuma';

  @override
  String get ilkTartismayiSenBaslat =>
      'Bado hakuna mada zilizofunguliwa hapa. Kuwa wa kwanza kuanza mjadala!';

  @override
  String get etiketEkleHint => 'Ongeza lebo (k.m. #fantasia, #wahusika)...';

  @override
  String get tartismaIcerigi => 'Maudhui ya Majadiliano';

  @override
  String get hikayeBagla => 'Ambatanisha Hadithi';

  @override
  String get reklamKoduHint =>
      'Bandika <script>...</script> au <ins class=\'adsbygoogle\'>...</ins> msimbo wako hapa';

  @override
  String get inceleDetay => 'Chunguza';

  @override
  String get sohbetlerdeAra => 'Tafuta kwenye gumzo...';

  @override
  String get bannerBaslik => 'Kichwa cha Bango';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Huwasha uwekaji wa tangazo asili na hati kwenye tovuti.';

  @override
  String get saatOnce => 'saa zilizopita';

  @override
  String get lutfenBirBaslikGirin => 'Tafadhali weka kichwa';

  @override
  String get sponsorlu => 'Imefadhiliwa';

  @override
  String get sponsorluIcerik => 'Maudhui Yanayofadhiliwa';

  @override
  String get gorsel => 'Picha';

  @override
  String get kanallardaAra => 'Tafuta katika vituo...';

  @override
  String get sen => 'Wewe';

  @override
  String get tartismaBasariylaOlusturuldu => 'Majadiliano yamechapishwa!';

  @override
  String get oku => 'Soma';

  @override
  String get tartismaIcerikHint => 'Nini maoni yako? Andika maelezo hapa...';

  @override
  String get hikayeSec => 'Chagua Hadithi';

  @override
  String get tartismaBasligiHint =>
      'Andika kichwa cha kuvutia kwa muhtasari wa mada kuu...';

  @override
  String get sponsorluIcerikAciklama =>
      'Mapendekezo yaliyoratibiwa na matangazo ya wachapishaji kwa jumuiya yetu.';

  @override
  String get baglantiPanoyaKopyalandi =>
      'Kiungo kimenakiliwa kwenye ubao wa kunakili!';

  @override
  String get haftaninYazarlari => 'Waandishi wa Wiki';

  @override
  String get egik => 'Italiki';

  @override
  String get birHataOlustu => 'Hitilafu imetokea';

  @override
  String get teoriVeInceleme => 'Nadharia na Uhakiki';

  @override
  String get yenile => 'Onyesha upya';

  @override
  String get gorselEkle => 'Ongeza Picha';

  @override
  String get ayarlarBasariylaKaydedildi => 'Mipangilio imehifadhiwa!';

  @override
  String get lutfenBirIcerikGirin => 'Tafadhali ingiza maudhui ya majadiliano';

  @override
  String get yazarlarYukleniyor => 'Inapakia waandishi...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Mipangilio ya Bango la Mfadhili/Matangazo Maalum';

  @override
  String get sonucBulunamadi => 'Hakuna matokeo yaliyopatikana';

  @override
  String get ornekBannerAciklama =>
      'k.m.: Gundua mfululizo wetu mpya wa njozi sasa!';

  @override
  String get yeniBirTartismaBaslat => 'Anzisha Mazungumzo Mapya';

  @override
  String get iptal => 'Ghairi';

  @override
  String get dakikaOnce => 'dakika zilizopita';

  @override
  String get mesajlar => 'Ujumbe';

  @override
  String get toplulukKurallariKisa =>
      'Tumia lugha ya heshima, onya kuhusu waharibifu na uheshimu hakimiliki.';

  @override
  String get ornekBannerBaslik => 'k.m.: Kitabu Kinachoangaziwa cha Wiki';

  @override
  String get birKanalSecin => 'Chagua Kituo';

  @override
  String get reklamAyarlariniKaydet => 'Hifadhi Mipangilio ya Matangazo';

  @override
  String get bannerHedefBaglanti => 'Kiungo Kilengwa cha Bango (URL)';

  @override
  String get kanallar => 'Vituo';

  @override
  String get reklamlariEtkinlestir => 'Washa Matangazo';

  @override
  String get tartismaBasligi => 'Kichwa cha Majadiliano';

  @override
  String get kalin => 'Ujasiri';

  @override
  String get hikayeAraHint => 'Tafuta kichwa cha hadithi au mwandishi...';

  @override
  String get bagliHikaye => 'Hadithi Iliyoambatishwa';

  @override
  String get yeniBirSohbetBaslatin =>
      'Tafuta au utumie kitufe kipya cha ujumbe ili kuanza kupiga gumzo na msomaji au mwandishi.';

  @override
  String get tartismayiYayinla => 'Chapisha Mazungumzo';

  @override
  String get profil => 'Wasifu';

  @override
  String get yazarlikTavsiyesi => 'Ushauri wa Kuandika';

  @override
  String get kod => 'Kanuni';

  @override
  String get reklamYonetimi => 'Usimamizi wa Tangazo';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Shiriki mawazo yako, nadharia, au maswali na jumuiya...';

  @override
  String get reklamYonetimiAciklama =>
      'Sanidi nafasi za matangazo na wafadhili kwenye tovuti.';

  @override
  String get toplulukKurallari => 'Miongozo ya Jumuiya';

  @override
  String get hikayeHakkinda => 'Kuhusu Hadithi';

  @override
  String get bannerAciklama => 'Maelezo ya Bango';

  @override
  String get bannerGorselUrl => 'URL ya Picha ya Bango';

  @override
  String get direktMesajlar => 'Ujumbe wa moja kwa moja';

  @override
  String get kesfet => 'Chunguza';

  @override
  String get birSohbetSecin => 'Chagua Gumzo';

  @override
  String get pulseSixtyLanguagesLiterature => 'Fasihi katika Lugha 60';

  @override
  String get pulseAudioStoriesAndNarration => 'Hadithi za Sauti na Simulizi';

  @override
  String get pulseInteractiveAndCoAuthored => 'Muingiliano na Waandishi Wengi';

  @override
  String get pulseWriterAndReaderClubs => 'Vilabu vya Waandishi na Wasomaji';

  @override
  String get appleSignInAdminTitle => 'Ingia na Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Onyesha au ficha chaguo la Ingia na Apple kwa watumiaji wa wavuti na simu.';

  @override
  String get secureAuthNote =>
      'Kuingia salama na kusimbwa • Faragha yako inalindwa';

  @override
  String get kitapKulubu => 'Klabu ya Vitabu';

  @override
  String get yazarlikTavsiyeleri => 'Ushauri wa Uandishi';

  @override
  String get karakterAnalizi => 'Uchambuzi wa Wahusika';

  @override
  String get evrenTasarimi => 'Ujenzi wa Ulimwengu';

  @override
  String get sesliHikayeler => 'Hadithi za Sauti';

  @override
  String get codexUyesi => 'Mwanachama wa Codex';

  @override
  String get tartisma => 'Mjadala';

  @override
  String get tumAkis => 'Milo Yote';

  @override
  String get populerVeTrend => 'Maarufu & Zinazovuma';

  @override
  String get benimBasliklarim => 'Mada Zangu';

  @override
  String get okur => 'Msomaji';

  @override
  String get anladim => 'NIMEELEWA';

  @override
  String get baglantiyiKopyala => 'Nakili Kiungo';

  @override
  String get tartisBaglantiKopyalandi =>
      'Kiungo cha majadiliano kimenakiliwa kwenye ubao wa kunakili!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Je, una uhakika unataka kufuta maoni haya?';

  @override
  String get yorumuSil => 'Futa Maoni';

  @override
  String get userProfileNotFoundDesc =>
      'Wasifu wa mtumiaji unaotafuta haupo au umefutwa.';

  @override
  String get accountDeleted => 'Akaunti Imefutwa';

  @override
  String get accountDeletedDesc =>
      'Mtumiaji huyu amefuta akaunti yake au akaunti haifanyi kazi tena.';

  @override
  String get yazaraAboneOl => 'Jiandikishe kwa Mwandishi';

  @override
  String get jetonPaketleri => 'Vifurushi vya Sarafu';

  @override
  String get codyBaglantisiKopyalandi =>
      'Kiungo cha Cody\'s kimenakiliwa kwenye ubao wa kunakili!';

  @override
  String get seckinIcerik => 'Maudhui ya Malipo';

  @override
  String get yazarProfilineGit => 'NENDA KWENYE WASIFU';

  @override
  String get kayitliKitaplar => 'Hadithi Zilizohifadhiwa';

  @override
  String get kutuphanemdeAraHint =>
      'Tafuta kwenye maktaba (kichwa, mwandishi)...';

  @override
  String get sonEklenenler => 'Imeongezwa Hivi Karibuni';

  @override
  String get sonOkunanlar => 'Umesoma Hivi Karibuni';

  @override
  String get dilVeBolge => 'Lugha na Eneo';

  @override
  String get gorselIipucu => 'Kidokezo cha Picha';

  @override
  String get galeriyiAc => 'Fungua Matunzio';

  @override
  String get versiyon => 'Toleo';

  @override
  String get bugunKatildin => 'Umejiunga leo';

  @override
  String get bugunKatildi => 'Amejiunga leo';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz => 'Huna usajili wowote bado.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Unaweza kujiandikisha kwa waandishi uwapendao ili kuwaunga mkono.';

  @override
  String get toplamAbonelik => 'Jumla ya Usajili';

  @override
  String get sizeOzelAvantajlar => 'Manufaa Yako ya Kipekee:';

  @override
  String get bolumOkundu => 'sura zimesomwa';

  @override
  String get kararSorusu => 'Swali la Uamuzi';

  @override
  String get kararSorusuOrnek => 'mfano: Je, Sarah afungue mlango?';

  @override
  String get henuzAbonenizBulunmuyor => 'Huna waliojisajili bado.';

  @override
  String get satinAlAction => 'NUNUA';

  @override
  String get tumunuSatinAl => 'Nunua Sura Zote';

  @override
  String get tumBolumleriTekSeferdeAc => 'Fungua sura zote mara moja';

  @override
  String get tumBolumlerAcildi => 'Sura zote zimefunguliwa! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'Bei imesasishwa kwa mafanikio! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Weka bei maalum ya sura na kufungua kwa wingi';

  @override
  String get yetersizBakiyeHata => 'Salio haitoshi au hitilafu imetokea.';

  @override
  String get readAction => 'Soma';

  @override
  String get inceleAction => 'Tazama';

  @override
  String get yeniListeOlustur => 'Unda Orodha Mpya';

  @override
  String get koleksiyonOlusturuldu => 'Mkusanyiko umeundwa!';

  @override
  String get listeyiSil => 'Futa Orodha';

  @override
  String get listeSilindi => 'Orodha imefutwa.';

  @override
  String get inLibrary => 'Kwenye Maktaba';

  @override
  String get addToLibrary => 'Ongeza kwenye Maktaba';

  @override
  String get harikaExclamation => 'Nzuri sana!';

  @override
  String get abonelereSunulanAvantajlar => 'Manufaa kwa Wasajili:';

  @override
  String get toplamAbone => 'Jumla ya Wasajili';

  @override
  String get communityNewsHeadline => 'Mdundo wa Jamii';

  @override
  String get communityLiveBadge => 'MOJA KWA MOJA';

  @override
  String communityUserJoined(String name) {
    return '$name amejiunga na Codex! Karibu! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name amechapisha kitabu chake cha kwanza: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name ameshiriki hadithi mpya: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» inavuma sasa hivi! 🔥';
  }

  @override
  String get communityJustNow => 'Sasa hivi';

  @override
  String get communityViewAction => 'Tazama';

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
  String get exploreSubtitle => 'Gundua hadithi, ulimwengu na waandishi';

  @override
  String get popularGenres => 'Aina Maarufu';

  @override
  String get genresCountSuffix => 'Aina';

  @override
  String get curatedBadge => 'Iliyoteuliwa';

  @override
  String get topTenBadge => 'BORA 10';

  @override
  String get trendingRankBadge => 'INAYOVUMA';

  @override
  String get storyCountUnit => 'kazi';

  @override
  String get codexOriginalBadge => 'CODEX ASILI';

  @override
  String get newReleases => 'Matoleo Mapya';

  @override
  String get popularAuthors => 'Waandishi Maarufu';

  @override
  String get anonymousUser => 'Bila jina';

  @override
  String get newBadge => 'MPYA';

  @override
  String get chapterDecisionPoll => 'KURA YA MAAMUZI YA MWISHO WA SURA';

  @override
  String get pollClosed => 'Imefungwa';

  @override
  String pollSubtitleDesc(int count) {
    return 'Mwandishi anaweza kuunda sura inayofuata kulingana na kura nyingi • kura $count';
  }

  @override
  String pollVoteCount(int count) {
    return 'kura $count';
  }

  @override
  String get endOfChapterPollTitle =>
      'Kura ya Maamuzi / Utabiri ya Mwisho wa Sura';

  @override
  String get addEndOfChapterPoll => 'Weka Kura ya Mwisho wa Sura';

  @override
  String get endOfChapterPollDesc =>
      'Wasomaji wanaweza kupiga kura kuhusu machaguo ya hadithi mwishoni mwa sura.';

  @override
  String get updateChapterAndPollDesc =>
      'Sasisha mabadiliko na mipangilio ya kura.';

  @override
  String get pollBadge => 'Kura';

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
