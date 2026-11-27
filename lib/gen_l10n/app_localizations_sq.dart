// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Albanian (`sq`).
class AppLocalizationsSq extends AppLocalizations {
  AppLocalizationsSq([String locale = 'sq']) : super(locale);

  @override
  String get appName => 'Kodiku';

  @override
  String get codyTitle => 'Cody\'s';

  @override
  String get codySubtitle => 'Gjeni histori të reja duke rrëshqitur';

  @override
  String get publish => 'Publikoni';

  @override
  String get selectStoryOptional => '1. Zgjidhni Story (Opsionale)';

  @override
  String get noStoryNeeded =>
      'Ju nuk keni pse ta lidhni postimin tuaj me një histori.';

  @override
  String get independentPost => 'Postë e Pavarur';

  @override
  String get selectColor => 'Zgjidhni Ngjyra';

  @override
  String get sendMessage => 'Dërgo si mesazh';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nE zbulova këtë Cody të mrekullueshëm në aplikacionin Codex! ✨\nShkarkoni tani: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Krijo Cody';

  @override
  String get livePreview => 'PARAPRAKE LIVE';

  @override
  String get quoteHint => 'Shkruani një citim të mrekullueshëm këtu...';

  @override
  String get gradientPresets => 'Paracaktimet e gradientit';

  @override
  String get codySuccess => 'Cody u shtua me sukses! 🎉';

  @override
  String get codyEmpty => 'Ende nuk ka Codys.';

  @override
  String get saved => 'U ruajt';

  @override
  String get savedTeasersSubtitle => 'Postimet tuaja të ruajtura';

  @override
  String get noSavedTeasers => 'Nuk ke ruajtur ende asnjë postim.';

  @override
  String get readingList => 'LISTA E LEXIMIT';

  @override
  String get premiumMembership => 'Anëtarësimi Premium';

  @override
  String get premiumBenefit => 'Lexim dhe shkrim i pakufizuar';

  @override
  String get readingHistory => 'Leximi i Historisë';

  @override
  String get coinStore => 'Dyqan monedhash';

  @override
  String get dayMode => 'Modaliteti i ditës';

  @override
  String get nightMode => 'Modaliteti i natës';

  @override
  String get helpSupport => 'Ndihmë & Mbështetje';

  @override
  String get shareApp => 'Ndani aplikacionin';

  @override
  String get viewProfile => 'Shiko profilin';

  @override
  String get shareAppText =>
      'Codex - Platforma e leximit dhe shkrimit të tregimeve\n\nZbuloni mijëra histori, shkruani tuajat!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Zbuloni';

  @override
  String get noDiscoverContent => 'Nuk ka ende përmbajtje për të zbuluar.';

  @override
  String sharedTeaser(String title) {
    return 'Ka ndarë një kod: $title';
  }

  @override
  String sentTo(String name) {
    return 'Dërguar te $name';
  }

  @override
  String get sendToFriend => 'Dërgo te Miku';

  @override
  String get searchFriend => 'Kërkoni miq...';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Anulo';

  @override
  String get delete => 'Fshije';

  @override
  String error(String errorMessage) {
    return 'Gabim: $errorMessage';
  }

  @override
  String get loading => 'Po ngarkohet...';

  @override
  String get trendingStories => 'Tregime në trend 🔥';

  @override
  String get bestOfWeek => 'Më e mira e javës';

  @override
  String get bestOfWeekDesc => 'Më të lexuarit këtë javë';

  @override
  String get hiddenGems => 'Gurë Kristali të Fshehur';

  @override
  String get hiddenGemsDesc => 'Në pritje për t\'u zbuluar';

  @override
  String get shortAndSweet => 'E shkurtër dhe e ëmbël';

  @override
  String get shortAndSweetDesc =>
      'Tregime që mund t\'i përfundoni me një seancë';

  @override
  String get featuredCollections => 'Koleksionet e veçuara';

  @override
  String get freshAuthors => 'AUTORË TË FRESHTË 🌟';

  @override
  String get waitingToBeDiscovered => 'PRIT TE ZBULOHET 💎';

  @override
  String get whatsYourMood => 'Cili është disponimi juaj?';

  @override
  String get moodSad => 'E trishtuar';

  @override
  String get moodExciting => 'Emocionuese';

  @override
  String get moodRomantic => 'Romantike';

  @override
  String get moodScary => 'E frikshme';

  @override
  String get moodRelaxing => 'Relaksuese';

  @override
  String get moodMysterious => 'Misterioze';

  @override
  String get moodFunny => 'Qesharak';

  @override
  String get processing => 'Po përpunohet...';

  @override
  String get save => 'Ruaj';

  @override
  String get update => 'Përditëso';

  @override
  String get add => 'Shtoni';

  @override
  String get close => 'Mbylle';

  @override
  String get send => 'Dërgo';

  @override
  String get share => 'Shpërndaje';

  @override
  String get message => 'Mesazh';

  @override
  String get linkCopied => 'Lidhja u kopjua në kujtesën e fragmenteve';

  @override
  String get edit => 'Redakto';

  @override
  String get remove => 'Hiq';

  @override
  String get unknown => 'E panjohur';

  @override
  String get status => 'Statusi';

  @override
  String get reject => 'Refuzo';

  @override
  String get pay => 'Paguaj';

  @override
  String get price => 'Çmimi';

  @override
  String get yes => 'po';

  @override
  String get no => 'Nr';

  @override
  String get all => 'Të gjitha';

  @override
  String loginFailed(String error) {
    return 'Identifikimi dështoi: $error';
  }

  @override
  String generalError(String message) {
    return 'Gabim i përgjithshëm: $message';
  }

  @override
  String get googleUser => 'Përdoruesi i Google';

  @override
  String get defaultBioReader => 'Përshëndetje, unë jam një lexues i ri!';

  @override
  String get defaultBioWriter => 'Përshëndetje, unë jam një shkrimtar i ri!';

  @override
  String get fillAllFields => 'Ju lutemi plotësoni të gjitha fushat.';

  @override
  String get ageRestrictionError =>
      'Duhet të jeni të paktën 13 vjeç për të përdorur këtë aplikacion.';

  @override
  String get unknownError => 'Ndodhi një gabim, ju lutemi provoni përsëri.';

  @override
  String get login => 'Identifikohu';

  @override
  String get signup => 'Regjistrohu';

  @override
  String get email => 'Email';

  @override
  String get invalidEmail => 'Ke futur një adresë emaili të pavlefshme.';

  @override
  String get username => 'Emri i përdoruesit';

  @override
  String get usernameHint => 'P.sh.: krimbi i librave';

  @override
  String get usernameLengthError => 'Të paktën 4 karaktere.';

  @override
  String get usernameSpaceError => 'Nuk mund të përmbajë hapësira.';

  @override
  String get password => 'Fjalëkalimi';

  @override
  String get passwordLengthError => 'Të paktën 6 karaktere.';

  @override
  String get gender => 'Gjinia';

  @override
  String get female => 'Femër';

  @override
  String get male => 'Mashkull';

  @override
  String get preferNotToSay => 'Preferoni të mos thoni';

  @override
  String get birthDate => 'Data e lindjes';

  @override
  String get select => 'Zgjidhni';

  @override
  String get or => 'ose';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Nuk keni një llogari? Regjistrohu';

  @override
  String get haveAccountLogin => 'Keni tashmë një llogari? Identifikohu';

  @override
  String get oneLastStep => 'Një hap i fundit! 🎉';

  @override
  String get completeInfoToContinue =>
      'Plotësoni informacionin tuaj për të vazhduar.';

  @override
  String get chooseUsername => 'Zgjidhni emrin e përdoruesit';

  @override
  String get completeRegistration => 'Regjistrimi i plotë';

  @override
  String get loginNeededTitle => 'Kërkohet hyrje';

  @override
  String get loginNeededSubtitle =>
      'Ju duhet të identifikoheni për të kryer këtë veprim.';

  @override
  String get signInWithGoogle => 'Identifikohu me Google';

  @override
  String get signInWithApple => 'Hyni me Apple';

  @override
  String get otherLoginOptions => 'Opsione të tjera të hyrjes';

  @override
  String get writerPortal => 'PORTAL SHKRIMITAR';

  @override
  String get continuingStories => 'VAZHDIM';

  @override
  String get completedStories => 'KOMPLETUAR';

  @override
  String get saving => 'PO RUAN...';

  @override
  String get storyPublished => 'TREGIMI I PUBLIKUAR!';

  @override
  String get draftCreated => 'DRAFT I KRIJUAR!';

  @override
  String get writeNewStory => 'SHKRUAJ TREGIM TË RI';

  @override
  String get noCompletedStories =>
      'Nuk keni ende ndonjë histori të përfunduar.';

  @override
  String get noStoriesYet => 'Nuk keni ende ndonjë histori.';

  @override
  String get untitled => 'PA TITULL';

  @override
  String get draft => 'DRAFT';

  @override
  String get createNewStory => 'KRIJONI TREGIM TË RI';

  @override
  String get create => 'KRIJONI';

  @override
  String get selectCover => 'ZGJIDH KAPELIN';

  @override
  String get storyTitleLabel => 'TITULLI I TREGIMIT';

  @override
  String get categoriesLabel => 'KATEGORITË (ZGJIDH VETËM 1)';

  @override
  String get selectCategory => 'ZGJIDH KATEGORINË';

  @override
  String get selectCategorySingle => 'ZGJIDH KATEGORINË (VETËM 1)';

  @override
  String get heroes => 'HEROJTË';

  @override
  String get addCharacterName => 'SHTO EMRIN E KARAKTERIT';

  @override
  String get targetAudience => 'AUDIENCA e synuar';

  @override
  String get adultLabel => 'TË RRITUR (18+)';

  @override
  String get descriptionIntro => 'PËRSHKRIMI / HYRJE';

  @override
  String get writeIntroWithAI => 'Shkruani hyrjen me AI';

  @override
  String get summaryHint =>
      'Shkruani një hyrje ose përmbledhje që tërheq lexuesit...';

  @override
  String get addTagHint => 'Shto etiketë (shtyp Enter)';

  @override
  String get copyrights => 'TË DREJTAT E AUTORIT';

  @override
  String get copyrightType => 'LLOJI I TË DREJTAVE TË AUTORIT';

  @override
  String get allRightsReserved => 'Të gjitha të drejtat e rezervuara';

  @override
  String get allRightsReservedDesc =>
      'Autori zotëron të gjitha të drejtat për këtë vepër. Asnjë pjesë e tij nuk mund të riprodhohet pa leje.';

  @override
  String get publicDomain => 'Domain Publik';

  @override
  String get publicDomainDesc =>
      'Kjo vepër është pa kufizime të së drejtës së autorit. Çdokush mund ta përdorë, modifikojë dhe shpërndajë atë.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (Atribut)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Të tjerët mund ta ndajnë dhe ta përshtatin këtë vepër për sa kohë që i japin meritat e duhura autorit.';

  @override
  String get creativeCommonsNonCommercial => 'Creative Commons (jo komerciale)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Të tjerët mund ta ndajnë dhe ta përshtatin këtë vepër vetëm për qëllime jo komerciale, me kredi.';

  @override
  String get copyrightAccept =>
      'Kam lexuar rregullat e të drejtave të autorit dhe jam dakord që historia ime është origjinale.';

  @override
  String get aiRequirementWarning =>
      'Ju lutemi shkruani titullin, kategorinë dhe të paktën një karakter për AI.';

  @override
  String get aiGenerating => 'AI po shkruan hyrjen e historisë... 🤖';

  @override
  String get introCreated => 'U krijua prezantimi! ✨';

  @override
  String get aiNoResponse => 'AI nuk mund të përgjigjej.';

  @override
  String get draftManagement => 'MENAXHIMI I DRAFTIT';

  @override
  String get published => 'PUBLIKUAR';

  @override
  String get completed => 'KOMPLETUAR';

  @override
  String get storyCompletedMsg =>
      'Historia do të shënohet si E PLOTËSUAR.\nKjo tregon se historia ka përfunduar dhe nuk do të vijnë kapituj të rinj.\n\nHistoria do të zhvendoset në skedën \"Përfunduar\".';

  @override
  String get storyContinuingMsg =>
      'Historia do të shënohet si VAZHDIM dhe do të zhvendoset në skedën \"Në vazhdim\".';

  @override
  String get completeStoryQuestion => 'Histori e plotë?';

  @override
  String get continueStoryQuestion => 'Të vazhdohet historia?';

  @override
  String get storyCompletedSuccess => 'Historia e përfunduar! 🎉';

  @override
  String get storyReactivated => 'Historia u riaktivizua.';

  @override
  String get editStoryDetails => 'Redakto detajet e historisë';

  @override
  String get isStoryPaidQuestion => 'A do të paguhet kjo histori?';

  @override
  String get publishing => 'Po publikon...';

  @override
  String get storyPublishedSuccess => 'Historia e publikuar!';

  @override
  String get chapterUpdated => 'Kapitulli u përditësua!';

  @override
  String get chapterAdded => 'Kapitulli u shtua';

  @override
  String get wordCountBonus => '🌟 1000+ fjalë! Pikët e fituara.';

  @override
  String get chapterDeleted => 'Kapitulli u fshi.';

  @override
  String get deleteStoryQuestion => 'TË fshihet historia?';

  @override
  String get deleteStoryWarning =>
      'Ky veprim nuk mund të zhbëhet.\n\n- Historia do të fshihet nga baza e të dhënave.\n- Të gjithë kapitujt do të fshihen.\n- Do të hiqet nga bibliotekat e lexuesve.\n\nje i sigurt?';

  @override
  String get yesDelete => 'Po, Fshije';

  @override
  String get generalStats => 'STATISTIKAT E PËRGJITHSHME';

  @override
  String get totalWords => 'TOTALI FJALË';

  @override
  String get totalComments => 'KOMENTE TOTALI';

  @override
  String get totalLikes => 'Pëlqime TOTALE';

  @override
  String get readDuration => 'KOHËZGJATJA E LEXIMIT';

  @override
  String get chapterInteractionAnalysis =>
      'ANALIZA E NDËRVEPRIMIT TË KAPITULLIT';

  @override
  String get mostRatedChapter => 'KAPITULLI MË I VLERËSUAR';

  @override
  String get mostCommentedChapter => 'KAPITULLI MË I KOMENTUAR';

  @override
  String get scopeAnalysis => 'ANALIZA E FUSHËSISË';

  @override
  String get longestChapter => 'KAPITULLI MË I GJATË';

  @override
  String get shortestChapter => 'KAPITULLI MË I SHKURTËR';

  @override
  String get noData => 'Nuk ka të dhëna';

  @override
  String get noChaptersAdded => 'ASNJË KAPITUJ TË SHTUAR ENDE.';

  @override
  String get scheduled => 'I PLANIFIKUR';

  @override
  String get publishToAddChapters => 'PUBLIKONI SIPARË PËR TË SHTUAR KAPITUJT.';

  @override
  String get writeNewChapter => 'SHKRUANI KAPITULLI I RI';

  @override
  String get untitledChapter => 'Kapitull pa titull';

  @override
  String get editorLoadError => 'Gabim i ngarkimit të redaktorit';

  @override
  String get chapterUpper => 'KAPITULLI';

  @override
  String get aiWriterAssistant => '✨ Asistent i Shkrimtarit të AI';

  @override
  String get continueStory => 'Vazhdo Historinë';

  @override
  String get aiContinueDesc => 'Analizon kapitujt e mëparshëm dhe vazhdon.';

  @override
  String get createDraftScene => 'Krijo draft / skenë';

  @override
  String get aiDraftDesc => 'Jepni temën dhe personazhet, krijoni skenë.';

  @override
  String get fixGrammar => 'Rregulloni gramatikën dhe rrjedhën';

  @override
  String get aiFixDesc => 'Redakton tekstin aktual.';

  @override
  String get sceneCreator => 'Krijuesi i skenës';

  @override
  String get sceneTopic => 'Tema e skenës / Ngjarja';

  @override
  String get sceneTopicHint => 'Shembull: Ahmedi gjen një gjoks të vjetër...';

  @override
  String get sceneCharacters => 'Personazhet në skenë';

  @override
  String get sceneCharactersHint => 'P.sh.: Ahmed, Ayse...';

  @override
  String get aiReadingHistory =>
      'Duke lexuar kapitujt e kaluar dhe duke vazhduar... 📖';

  @override
  String get storyContinued => 'Historia vazhdoi! ✨';

  @override
  String get turkish => 'turqisht';

  @override
  String get english => 'anglisht';

  @override
  String get russian => 'rusisht';

  @override
  String get german => 'gjermane';

  @override
  String get french => 'frëngjisht';

  @override
  String get spanish => 'spanjisht';

  @override
  String get italian => 'italisht';

  @override
  String get aiThinking => 'AI po mendon... 🤖';

  @override
  String get added => 'Shtuar';

  @override
  String get aiResults => 'Rezultatet e AI';

  @override
  String get publishingOptions => 'Opsionet e publikimit';

  @override
  String get publishNow => 'Publiko Tani';

  @override
  String get publishNowDesc => 'Kapitulli bëhet i dukshëm menjëherë.';

  @override
  String get schedulePublish => 'Publikimi i orarit';

  @override
  String get schedulePublishDesc => 'Lëvizni për të zgjedhur datën dhe orën.';

  @override
  String get selectDate => 'Zgjidhni Data';

  @override
  String get deleteChapter => 'Fshi kapitullin';

  @override
  String get deleteChapterConfirm =>
      'Jeni i sigurt që dëshironi ta fshini këtë kapitull?';

  @override
  String get draftSaved => 'Drafti u ruajt.';

  @override
  String get editChapter => 'Redakto kapitullin';

  @override
  String get newChapter => 'Kapitulli i ri';

  @override
  String get chapterTitleLabel => 'Titulli i kapitullit';

  @override
  String wordCount(int count) {
    return '$count Fjalë';
  }

  @override
  String get attention => 'KUJDES!';

  @override
  String get seederWarning =>
      'Kjo do të shtojë 50 përdorues dhe qindra histori në bazën e të dhënave. Të vazhdohet?';

  @override
  String get seederSuccess => 'Të dhënat e testimit u krijuan me sukses!';

  @override
  String get fixingData => 'Të dhënat po rregullohen... Prit.';

  @override
  String get dataFixed =>
      'Të dhënat u rregulluan me sukses! Mund të kërkoni tani.';

  @override
  String get logoUpdated => 'LOGO E PËRDITËSUAR!';

  @override
  String get logoReset => 'RIVESH TEK LOGOJA E PARAKALIZUAR.';

  @override
  String get paymentSuccess => 'PAGESA E SUKSESSHME.';

  @override
  String get requestRejected => 'KËRKESA E REFUZUAR';

  @override
  String get userVerified => 'VERIFIKOHET PËRDORUESI! E DHUR TIK BLU.';

  @override
  String get featuredLimitError =>
      'MUND TË SHTOJNI VETËM 5 LIBRA PËR VITRIMIN.';

  @override
  String get addedToFeatured => 'LIBRI I SHTUAR NË VITRINA!';

  @override
  String get removedFromFeatured => 'LIBRI I HEQUR NGA VITRINA!';

  @override
  String get addNewPackage => 'SHTO PAKETË TË RE';

  @override
  String get editPackage => 'EDIT PAKETË';

  @override
  String get coinAmountHint => 'SHUMËSIA E MONEDHËS (SHP.: 100)';

  @override
  String get priceHint => 'ÇMIMI (TL) (EX: 39,99)';

  @override
  String get deleteConfirmation => 'Fshi konfirmimin';

  @override
  String get packageDeleteWarning => 'KJO PAKO DO TË HIQET NGA DYQANI.';

  @override
  String get adminPanel => 'PANELI ADMIN';

  @override
  String get dashboard => 'Pult Pult';

  @override
  String get sales => 'SHITJE';

  @override
  String get payments => 'PAGESAT';

  @override
  String get approvals => 'MIRATIVE';

  @override
  String get store => 'DYQANI';

  @override
  String get showcase => 'VITRINA';

  @override
  String get settings => 'CILËSIMET';

  @override
  String get generalStatus => 'STATUSI I PËRGJITHSHËM';

  @override
  String get totalRevenue => 'TË ARDHURA TOTALE';

  @override
  String get totalExpense => 'SHPENZIME TOTALE';

  @override
  String get netProfit => 'FITIMI NETO';

  @override
  String get totalSales => 'SHITJE TOTALE';

  @override
  String get paidRequests => 'KËRKESAT E PAGUARA';

  @override
  String get databaseTools => 'MJETET E BAZAVE TË TË DHËNAVE';

  @override
  String get createTestData => 'KRIJO TË DHËNAT E TESTIMIT (50 PËRDORËS)';

  @override
  String get fixData => 'RREGULLONI TË DHËNAT EKZISTUESE (Shto fjalë kyçe)';

  @override
  String get searchNameOrEmail => 'KËRKONI EMRIN OSE EMAIL';

  @override
  String get noRecordFound => 'NUK U GJET REGJISTRI.';

  @override
  String get noRequests => 'JO APELIM.';

  @override
  String get noPendingRequests => 'ASNJË Apelime në pritje.';

  @override
  String get noEmail => 'JO EMAIL';

  @override
  String get noPackagesAdd => 'JO PAKO. SHTO (+)';

  @override
  String get codexCoin => 'MONEDHA KODIKE';

  @override
  String get searchBookTitle => 'KËRKO TITULLI I LIBRIT...';

  @override
  String get bookNotFound => 'LIBRI NUK GJET.';

  @override
  String showcaseNumber(int number) {
    return 'Numri i vitrinës: $number';
  }

  @override
  String get addToShowcase => 'SHTO NË VITRINA';

  @override
  String get full5of5 => 'PLOTË (5/5)';

  @override
  String get appearanceLogo => 'PARAMJA DHE LOGO';

  @override
  String get currentLogo => 'LOGO AKTUALE';

  @override
  String get uploadLogo => 'NGARKO LOGO';

  @override
  String get resetToDefault => 'RIVESHTE NE PARAKULLTJE';

  @override
  String logoSize(int size) {
    return 'MADHËSIA LOGO: ${size}px';
  }

  @override
  String get themeColors => 'NGJYRAT E TEMAVE';

  @override
  String get primaryColor => 'Ngjyra primare';

  @override
  String get backgroundColor => 'NGJYRA E Sfondit';

  @override
  String get pickColor => 'Zgjidh ngjyrën';

  @override
  String get editorsChoice => 'ZGJEDHJA E EDAKTORIT';

  @override
  String get readNow => 'LEXO TANI';

  @override
  String get storiesOfTheDay => 'TREGIMET E DITËS 📅';

  @override
  String get completedStoriesSection => 'TREGIME TE KOMPLETUARA ✅';

  @override
  String get codexPicks => 'ZGJEDHJET E KODEKSIT ✨';

  @override
  String get immersiveStories => 'TREGIME MBËSHTETJESE 😲';

  @override
  String get codexOriginals => 'ORIGJINALET E KODIVE';

  @override
  String get popularTrend => 'POPULLORE DHE TENDENCA';

  @override
  String get browseCategories => 'SHFELKO KATEGORITË';

  @override
  String get homeTab => 'Shtëpi';

  @override
  String get exploreTab => 'Eksploroni';

  @override
  String get writeTab => 'Shkruani';

  @override
  String get libraryTab => 'BIBLIOTEKA';

  @override
  String get profileTab => 'PROFILI';

  @override
  String get codexAiEnabled => 'CODEX AI AKTIVIZUAR';

  @override
  String get aiRequirementTitle => '💡 Kërkesat e sistemit';

  @override
  String get aiRequirementBody =>
      'Codex AI është një inteligjencë me performancë të lartë që lejon ndërveprim në kohë reale me personazhet e historisë. Për përvojën më të mirë, ne rekomandojmë specifikat e mëposhtme:';

  @override
  String get aiWarningRisk =>
      '⚠️ Paralajmërim: Pajisjet nën kërkesat mund të pësojnë vonesa ose përplasje të papritura.';

  @override
  String get aiMinRam => '• Minimumi 4 GB RAM (rekomandohet + 6 GB)';

  @override
  String get aiGpuRequired => '• GPU me mbështetje OpenCL';

  @override
  String get startAiChat => 'Filloni Chat me AI';

  @override
  String get writersOfWeek => 'SHKRIMTARËT E JAVËS';

  @override
  String get mostActive => 'MË AKTIVI';

  @override
  String get continueReading => 'VAZHDO TË LEXONI';

  @override
  String get whereYouLeftOff => 'Aty ku e latë';

  @override
  String get noStories => 'Ende nuk ka histori.';

  @override
  String get writersFlow => 'Rrjedha e Shkrimtarëve';

  @override
  String get storyDownloading => 'Historia po shkarkohet...';

  @override
  String get downloadComplete => 'Shkarkimi u përfundua!';

  @override
  String get deleteConfirmationTitle => 'Të fshihet?';

  @override
  String get deleteConfirmationBody =>
      'Kjo histori do të fshihet nga pajisja juaj.';

  @override
  String get downloadsDeleted => 'Shkarkimet u fshinë.';

  @override
  String get addedToLibrary => 'Shtuar në Bibliotekë!';

  @override
  String get removedFromLibrary => 'U hoq nga Biblioteka.';

  @override
  String get offlineWarning =>
      'Nuk ka internet dhe histori nuk është shkarkuar.';

  @override
  String get offlineSelectChapter =>
      'Modaliteti jashtë linje: Ju lutemi zgjidhni një kapitull.';

  @override
  String get noChapters => 'Ende nuk ka kapituj.';

  @override
  String get chapter => 'Kapitulli';

  @override
  String get chapters => 'Kapitujt';

  @override
  String get chapterNotDownloaded => 'Ky kapitull nuk është shkarkuar!';

  @override
  String get lockedChapter => 'Kapitulli i mbyllur';

  @override
  String get lockedContentWarning =>
      'Kjo është një përmbajtje origjinale e Codex. Duhet të zhbllokosh për të lexuar.';

  @override
  String get unlock => 'Zhblloko';

  @override
  String get unlockCost => 'Kostoja: 5 monedha';

  @override
  String get chapterUnlockedEnjoy => 'Kapitulli u hap! Kënaquni.';

  @override
  String get insufficientCoins => 'Monedha të pamjaftueshme';

  @override
  String get insufficientCoinsBody =>
      'Nuk keni ekuilibër të mjaftueshëm. Shkoni në dyqan?';

  @override
  String get goToStore => 'Shkoni te Dyqani';

  @override
  String get tipSent => 'Këshilla u dërgua!';

  @override
  String get supportAuthor => 'Autori mbështetës';

  @override
  String get supportAuthorBody =>
      'Nëse ju pëlqeu kjo histori, mund të dërgoni monedha për të mbështetur autorin.';

  @override
  String get likes => 'Pëlqimet';

  @override
  String get comments => 'Komentet';

  @override
  String get views => 'pikëpamjet';

  @override
  String get readingTime => 'min lexim';

  @override
  String get offlineMode => 'Modaliteti jashtë linje';

  @override
  String get storyDownloadedOfflineMsg =>
      'Kjo histori është shkarkuar. Mund të filloni të lexoni.';

  @override
  String get deleteOfflineData => 'Fshi historinë (të dhënat jashtë linje)';

  @override
  String get noInternetOrStoryNotFound =>
      'Nuk u gjet asnjë internet ose histori.';

  @override
  String get author => 'Autori';

  @override
  String get noSummary => 'Asnjë përmbledhje.';

  @override
  String get summary => 'Përmbledhje';

  @override
  String get characters => 'Heronjtë';

  @override
  String get adultWarning => 'TË RRITUR (18+)';

  @override
  String get general => 'Gjeneral';

  @override
  String get copyrightUnknown => 'E drejta e autorit e panjohur';

  @override
  String get startReading => 'Filloni të lexoni';

  @override
  String get youMayAlsoLike => 'Ju gjithashtu mund të pëlqeni';

  @override
  String get cost5Coins => 'Kostoja: 5 monedha';

  @override
  String get chapterUnlockedMsg => 'Kapitulli u hap! Kënaquni.';

  @override
  String get tipSentMsg => 'Këshilla u dërgua!';

  @override
  String get downloadCompleteMsg => 'Shkarkimi u përfundua!';

  @override
  String get insufficientBalance => 'BILANCI I PAMJAFTUESHËM';

  @override
  String get tipSentSuccess => 'KËSHILLA E DËRGUAR! 🎉';

  @override
  String get chapterLockedTitle => 'Kapitulli i kyçur';

  @override
  String get chapterLockedDesc =>
      'Duhet ta zhbllokoni këtë kapitull origjinal të Codex për ta lexuar.';

  @override
  String get unlockWith5Coins => 'Zhbllokoni me 5 monedha';

  @override
  String get addInlineComment => 'Shto koment në linjë';

  @override
  String get commentedText => 'Teksti i komentuar:';

  @override
  String get yourComment => 'Komenti juaj:';

  @override
  String get writeYourOpinion => 'Shkruani mendimin tuaj...';

  @override
  String get saveComment => 'Ruaj komentin';

  @override
  String get inlineCommentSaved => 'Komenti në linjë u ruajt!';

  @override
  String get chapterComments => 'Komentet e kapitullit';

  @override
  String get inlineComments => 'Komentet në linjë';

  @override
  String get beFirstToComment => 'Bëhu i pari që komenton!';

  @override
  String get noInlineComments =>
      'Ende nuk ka komente inline. Zgjidhni tekstin për të shtuar një!';

  @override
  String get writeChapterComment => 'Shkruani komentin tuaj...';

  @override
  String get commentSent => 'Komenti u dërgua!';

  @override
  String get appearanceSettings => 'Cilësimet e paraqitjes';

  @override
  String get theme => 'Tema';

  @override
  String get dayTheme => 'Dita';

  @override
  String get sepiaTheme => 'Sepia';

  @override
  String get nightTheme => 'Natën';

  @override
  String get fontSize => 'Madhësia e shkronjave';

  @override
  String get fontType => 'Lloji i shkronjave';

  @override
  String get defaultFont => 'E paracaktuar';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Monohapësirë';

  @override
  String get supportWriterTitle => 'MBËSHTETJE SHKRIMTAR 🎁';

  @override
  String get supportWriterDesc => 'Dërgoni monedha për të falënderuar autorin.';

  @override
  String get editProfile => 'EDITO PROFILI';

  @override
  String get setProfilePic => 'Cakto fotografinë e profilit';

  @override
  String get setCoverPic => 'Vendosja e figurës së kopertinës';

  @override
  String get usernameError =>
      'Emri i përdoruesit duhet të ketë të paktën 4 karaktere dhe pa hapësira.';

  @override
  String get basicInfo => 'INFO BAZË';

  @override
  String get displayName => 'SHPALL EMRI';

  @override
  String get usernameLabel => 'EMRI PERDORUES';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'DETAJE';

  @override
  String get location => 'VENDNDODHJA';

  @override
  String get birthDateLabel => 'DATA E LINDJES (DD-MM-VVVV)';

  @override
  String get writingStyle => 'Stili i të shkruarit';

  @override
  String get website => 'FAQJA E FAQEVE';

  @override
  String get favGenre => 'Zhanri i preferuar';

  @override
  String get updateFullStory => 'Përditëso Historinë e plotë';

  @override
  String get updated => 'Përditësuar!';

  @override
  String get writerWallet => 'Portofoli i Shkrimtarit 💰';

  @override
  String get pleaseLogin => 'Ju lutemi identifikohuni.';

  @override
  String get walletNotFound => 'Të dhënat e portofolit nuk u gjetën.';

  @override
  String get activateWallet => 'Aktivizo Portofolin';

  @override
  String get totalEarnings => 'Fitimet totale';

  @override
  String get earned => 'Të fituara';

  @override
  String get commission => 'Komisioni';

  @override
  String get net => 'neto';

  @override
  String get withdrawMoney => 'Tërhiq para';

  @override
  String get lastTransactions => 'Transaksionet e fundit';

  @override
  String get noTransactions => 'Nuk ka ende transaksione.';

  @override
  String get boughtChapter => 'bleu një kapitull';

  @override
  String get withdrawalRequest => 'Kërkesa për tërheqje';

  @override
  String withdrawableAmount(double amount) {
    return 'Tërheqshme: $amount ₺';
  }

  @override
  String get fullName => 'Emri i plotë';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Shuma (TL)';

  @override
  String get submitRequest => 'Paraqisni Kërkesën';

  @override
  String get requestReceived => 'Kërkesa për tërheqje u mor!';

  @override
  String get newFollower => 'Ndjekësi i ri 🎉';

  @override
  String get startedFollowingYou => 'filloi të të ndjek!';

  @override
  String get unfollow => 'UNFOLLOW';

  @override
  String get follow => 'Ndiqni';

  @override
  String get weeklyRank => 'RENDITJA JAVORE';

  @override
  String youAreRanked(int rank) {
    return 'JU RENDOSET #$rank';
  }

  @override
  String get readingStats => 'STATISTIKAT E LEXIMIT';

  @override
  String get words => 'FJALËT';

  @override
  String get books => 'LIBRA';

  @override
  String get points => 'PIKAT';

  @override
  String get streak => 'RREGULL';

  @override
  String get badgeCollection => 'MBLEDHJA E BADGE';

  @override
  String get favGenres => 'Zhanret e PREFERUARA';

  @override
  String get viewTable => 'SHIKO TABELA';

  @override
  String get stories => 'TREGIME';

  @override
  String get boards => 'BORDET';

  @override
  String get achievements => 'ARRITJET';

  @override
  String get about => 'RRETH';

  @override
  String get addNewPhoto => 'SHTO FOTO TË RE';

  @override
  String get uploading => 'Po ngarkohet...';

  @override
  String get boardEmpty => 'BOSHAT BOSH';

  @override
  String get sharePhoto => 'SHPERNDAJE FOTO';

  @override
  String get writeDescription => 'Shkruani përshkrimin...';

  @override
  String get fastUploadStarted => 'Filloi ngarkimi i shpejtë...';

  @override
  String get success => 'SUKSES!';

  @override
  String get deletePhotoWarning =>
      'Kjo foto do të fshihet përgjithmonë nga bordi juaj.';

  @override
  String get photoDeleted => 'Fotoja u fshi.';

  @override
  String get wordHunter => 'GJUETAR I FJALËVE';

  @override
  String get chapterBeast => 'KAPITULLI BISHË';

  @override
  String get masterWriter => 'MJESHTRI SHKRIMTAR';

  @override
  String get wordWizard => 'MAGJISTAR I FJALËVE';

  @override
  String get commentator => 'KOMENTATOR';

  @override
  String get critic => 'KRITIK';

  @override
  String get phenomenon => 'FENOMENI';

  @override
  String get explorer => 'EKSPLORER';

  @override
  String get streakCatcher => 'RREGUES';

  @override
  String get librarian => 'Bibliotekar';

  @override
  String noStoriesInCat(String category) {
    return 'Nuk ka histori në \"$category\".';
  }

  @override
  String get messages => 'Mesazhet';

  @override
  String get noMessagesYet => 'Nuk ka ende mesazhe.';

  @override
  String get searchUser => 'Kërko përdorues...';

  @override
  String get userNotFound => 'Përdoruesi nuk u gjet';

  @override
  String get noChatHistory => 'Asnjë histori. thuaj përshëndetje! 👋';

  @override
  String get photoMessage => '📷 Foto';

  @override
  String get writeMessage => 'Shkruaj mesazh...';

  @override
  String get rooms => 'Dhomat';

  @override
  String get pinnedMessages => 'Mesazhet e gozhduara';

  @override
  String slowModeHint(int count) {
    return 'Modaliteti i ngadaltë aktiv (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Mesazh në $roomName...';
  }

  @override
  String get searchMessagesHint => 'Kërko në mesazhe...';

  @override
  String get channelType => 'Lloji i kanalit';

  @override
  String get generalChannel => 'Të përgjithshme (të gjithë mund të postojnë)';

  @override
  String get announcementChannel => 'Kanali i Njoftimit';

  @override
  String get onlyAdminsCanPost => 'Vetëm administratorët mund të postojnë.';

  @override
  String get channelName => 'Emri i kanalit';

  @override
  String get readingBuddy => 'Duke lexuar Buddy';

  @override
  String get matchModeClosed => 'Modaliteti i ndeshjes u mbyll';

  @override
  String get matchModeDesc =>
      'Aktivizo sistemin e përputhjes për të takuar njerëz që lexojnë të njëjtat libra si ju.\n\nFotot dhe interesat tuaja do të veprojnë si kartela juaj.';

  @override
  String get startMatching => 'Filloni të përputheni';

  @override
  String get whoAreYouLookingFor => 'kë po kërkoni?';

  @override
  String get everyone => 'Të gjithë';

  @override
  String get matchFound => '🔥 Ndeshja u gjet!';

  @override
  String matchedWith(String name) {
    return 'Ju përputheni me $name!';
  }

  @override
  String get startChattingDesc =>
      'Mund të filloni të bisedoni në ekranin e Mesazheve.';

  @override
  String get keepSwiping => 'Vazhdo të rrëshqitësh';

  @override
  String get writeMessageBtn => 'Shkruani Mesazh';

  @override
  String get noOneLeft => 'Nuk ka mbetur asnjë ndeshje për momentin.';

  @override
  String noOneInCat(String category) {
    return 'Askush nuk u gjet në $category.';
  }

  @override
  String get resetHistoryRetry => 'Rivendos historikun dhe provo sërish';

  @override
  String get sameBookReason => 'Leximi i të njëjtit libër 📖';

  @override
  String get commonInterestsReason => 'Interesat e përbashkëta 🎭';

  @override
  String get discoverNewReason => 'Zbuloni dikë të ri 👋';

  @override
  String get myLibrary => 'BIBLIOTEKA IME';

  @override
  String get downloads => 'SHKARKONI';

  @override
  String get libraryEmpty =>
      'Biblioteka është bosh.\nShto histori nga Explore!';

  @override
  String get downloadsEmpty =>
      'Nuk ka shkarkime.\nMund ta shkarkoni nga detajet e historisë.';

  @override
  String get deletingAllNotifications => 'Po fshihen të gjitha njoftimet...';

  @override
  String get noNotificationsToDelete => 'Nuk ka njoftime për të fshirë.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count njoftimet u fshinë.';
  }

  @override
  String deleteError(String error) {
    return 'Gabim gjatë fshirjes: $error';
  }

  @override
  String get notifications => 'Njoftimet';

  @override
  String get deleteAllConfirm => 'Fshi të gjitha';

  @override
  String get deleteAllWarning =>
      'Të gjitha njoftimet do të fshihen. je i sigurt?';

  @override
  String get profileInfoMissing =>
      'Mungojnë informacionet e profilit. Gabim në regjistrimin e njoftimit.';

  @override
  String get noNotifications => 'Nuk ka ende njoftime.';

  @override
  String get newChapterPrefix => 'Kapitulli i ri:';

  @override
  String get newInlineCommentTitle => 'Koment i ri në linjë 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name komentoi zgjedhjen tuaj.';
  }

  @override
  String get deleteAccountWarning =>
      'Nëse identifikoheni brenda 30 ditëve, mund të rivendosni llogarinë tuaj.\nPas 30 ditësh, të gjitha të dhënat do të fshihen përgjithmonë.';

  @override
  String get continueBtn => 'VAZHDO';

  @override
  String get securityCheck => 'KONTROLLI I SIGURISË';

  @override
  String get enterPasswordConfirm =>
      'Ju lutemi shkruani fjalëkalimin për të konfirmuar.';

  @override
  String get verificationRequest => 'KËRKESË PËR VERIFIKIM';

  @override
  String get verificationRequestDesc =>
      'A konfirmoni se llogaria juaj është origjinale dhe e dukshme?\n\nNjë kërkesë do të krijohet në panelin e administratorit.';

  @override
  String get submitApplication => 'DORËZO APLIKACIONIN';

  @override
  String get applicationSent => 'Aplikacioni u dërgua me sukses!';

  @override
  String get verifiedAccount => 'LLOGARIA E VERIFIKUAR';

  @override
  String get applicationUnderReview => 'APLIKACIONI NË SHQYRTIM';

  @override
  String get requestVerification => 'KËRKONI VERIFIKIM';

  @override
  String get account => 'LLOGARI';

  @override
  String get logout => 'DILONI';

  @override
  String get codexStore => 'Dyqani Codex 💎';

  @override
  String get webPaymentNotSupported => 'Pagesa në ueb nuk mbështetet';

  @override
  String get useMobileForCoins =>
      'Ju lutemi përdorni aplikacionin tonë celular për të blerë monedha ose për të parë reklama.';

  @override
  String get paymentFailed => 'Pagesa dështoi.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Suksese! $amount Monedhat e ngarkuara.';
  }

  @override
  String get freeCoin => 'Monedhë falas';

  @override
  String get watchAdEarnCoin => 'Shikoni reklamën, fitoni 1 monedhë!';

  @override
  String get watch => 'SHOKË';

  @override
  String get googlePlayPackages => 'Paketat e Google Play';

  @override
  String get appStorePackages => 'Paketat e App Store';

  @override
  String get productNotFound => 'Produkti nuk u gjet.';

  @override
  String get storeConnectionFailed => 'Lidhja e dyqanit dështoi.';

  @override
  String get leaderboard => 'Tabela e drejtuesve 🏆';

  @override
  String get metricWord => 'fjalë';

  @override
  String get metricRating => 'Vlerësimi';

  @override
  String get metricFollower => 'Ndjekësi';

  @override
  String shareImageText(String url) {
    return 'Shikojeni këtë në aplikacionin Codex: $url';
  }

  @override
  String get ended => 'PËRFUNDOI';

  @override
  String get continueReadingBtn => 'Vazhdo Leximi';

  @override
  String get newMatchGreeting => 'Është një ndeshje! Thuaj përshëndetje 👋';

  @override
  String get ongoing => 'Në vazhdim';

  @override
  String get newStory => 'Histori e re';

  @override
  String get categorySelectLabel => 'Përzgjedhja e kategorive';

  @override
  String get youngAdult => 'I ri i rritur';

  @override
  String get newAdult => 'I ri i rritur';

  @override
  String get adult => 'I rritur';

  @override
  String get createStoryTitle => 'Krijo Histori';

  @override
  String get createButton => 'Krijo';

  @override
  String get coverSelect => 'Zgjidhni Cover';

  @override
  String get pickCategory => 'Zgjidh kategorinë';

  @override
  String get addCharacterLabel => 'Shto karakter';

  @override
  String get targetAudienceLabel => 'Audienca e synuar';

  @override
  String get descriptionIntroLabel => 'Hyrje / Përshkrimi';

  @override
  String get aiIntroButton => 'Shkruani hyrjen me AI';

  @override
  String get introHint => 'Prezantoni shkurtimisht historinë tuaj...';

  @override
  String get addTagLabel => 'Shto etiketë';

  @override
  String get copyrightsLabel => 'Të drejtat e autorit';

  @override
  String get copyrightTypeLabel => 'Lloji i së drejtës së autorit';

  @override
  String get copyrightAcceptLabel =>
      'Unë pranoj të drejtat e autorit dhe rregullat.';

  @override
  String get searchHint => 'Kërko librin, temën ose etiketën...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Kërko në $categoryName...';
  }

  @override
  String get works => 'Punimet';

  @override
  String get woman => 'Gruaja';

  @override
  String get man => 'Njeri';

  @override
  String get startChatting => 'Filloni të bisedoni';

  @override
  String get matchScreenTitle => 'Ekrani i ndeshjes';

  @override
  String get filter => 'Filtro';

  @override
  String get noMatchesLeft => 'Nuk ka mbetur asnjë ndeshje';

  @override
  String noMatchesFilter(String gender) {
    return 'Nuk ka ndeshje në $gender';
  }

  @override
  String get resetHistory => 'Rivendos Historinë';

  @override
  String get notSpecified => 'Nuk është specifikuar';

  @override
  String get catAction => 'Veprimi';

  @override
  String get catSciFi => 'Sci-Fi';

  @override
  String get catDystopia => 'Distopike';

  @override
  String get catFantasy => 'Fantazi';

  @override
  String get catTeen => 'Fiksi për adoleshentët';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Thriller';

  @override
  String get catMystery => 'Mister';

  @override
  String get catHorror => 'Tmerr';

  @override
  String get catWerewolf => 'Ujk';

  @override
  String get catNonFiction => 'Jo-fiksion';

  @override
  String get catHumor => 'Humor';

  @override
  String get catParanormal => 'paranormale';

  @override
  String get catRomance => 'Romancë';

  @override
  String get catSpiritual => 'Shpirtërore';

  @override
  String get catPoetry => 'Poezia';

  @override
  String get catHistorical => 'Fiksi historik';

  @override
  String get catVampire => 'Vampir';

  @override
  String get catLiterary => 'Fiksi letrar';

  @override
  String get catFanfic => 'Fanfik';

  @override
  String get catDrama => 'Dramë';

  @override
  String get catFuturistic => 'Futuriste';

  @override
  String get catClassics => 'Klasikët';

  @override
  String get catBiography => 'Biografia';

  @override
  String get catPhilosophy => 'Filozofia';

  @override
  String get catNovella => 'novela';

  @override
  String get cantStopReading => 'Nuk mund të ndaloj së lexuari';

  @override
  String get home => 'Shtëpi';

  @override
  String get explore => 'Eksploroni';

  @override
  String get write => 'Shkruani';

  @override
  String get library => 'Biblioteka';

  @override
  String get profile => 'Profili';

  @override
  String get writersOfTheWeek => 'Shkrimtarët e javës';

  @override
  String get downloaded => 'U shkarkua';

  @override
  String get emptyLibrary =>
      'Biblioteka bosh. Shto histori të reja nga Explore.';

  @override
  String get emptyDownloads => 'Nuk është shkarkuar ende asnjë histori.';

  @override
  String get sendTip => 'Dërgo Këshillë';

  @override
  String get profileTitle => 'Profili';

  @override
  String get followers => 'ndjekës';

  @override
  String get following => 'Në vijim';

  @override
  String get readingLists => 'KOLLEKSIONET';

  @override
  String get aboutMe => 'Rreth meje';

  @override
  String get joined => 'U bashkua';

  @override
  String get logOut => 'DILONI';

  @override
  String get deleteAccount => 'Fshi llogarinë';

  @override
  String get noWorksYet => 'Asnjë punë e ndarë ende.';

  @override
  String get noReadingLists => 'Nuk janë krijuar ende lista leximi.';

  @override
  String get editProfileTitle => 'Redakto profilin';

  @override
  String get changeProfilePhoto => 'Ndrysho foton e profilit';

  @override
  String get changeCoverPhoto => 'Ndrysho foton e kopertinës';

  @override
  String get enterUsername => 'Futni emrin e përdoruesit';

  @override
  String get bioHint => 'Përshkruani shkurtimisht veten...';

  @override
  String get websiteHint => 'Lidhja e faqes në internet ose e mediave sociale';

  @override
  String get locationHint => 'Qyteti, Vendi';

  @override
  String get saveChanges => 'Ruaj Ndryshimet';

  @override
  String get profileUpdated => 'Profili u përditësua me sukses!';

  @override
  String get uploadingImage => 'Po ngarkohet imazhi...';

  @override
  String get imageUploadError => 'Gabim gjatë ngarkimit të imazhit.';

  @override
  String get enterValidUrl => 'Ju lutemi shkruani një URL të vlefshme.';

  @override
  String get createdBoards => 'Bordet e krijuara';

  @override
  String get earnedBadges => 'Shenjat e fituara';

  @override
  String get totalPoints => 'Totali i pikëve';

  @override
  String get userBio => 'Biografia e përdoruesit';

  @override
  String get noBadgesYet => 'Nuk janë fituar ende distinktivë.';

  @override
  String get supportButton => 'Mbështetje';

  @override
  String get sendGift => 'Dërgo Dhuratë';

  @override
  String get gift => 'Dhuratë';

  @override
  String get supportConfirmTitle => 'Mbështetja e shkrimtarit';

  @override
  String get supportConfirmMsg =>
      'Dëshironi të dërgoni monedha për të mbështetur këtë histori?';

  @override
  String get giftSentThanks => 'Faleminderit për mbështetjen tuaj! 🎁';

  @override
  String get onlineStatus => 'Online';

  @override
  String get offlineStatus => 'Jashtë linje';

  @override
  String get typingStatus => 'Po shkruan...';

  @override
  String lastSeen(String time) {
    return 'E parë për herë të fundit: $time';
  }

  @override
  String get typeSomething => 'Shkruani diçka...';

  @override
  String get deleteChatTitle => 'Fshi Chat';

  @override
  String get deleteChatConfirm =>
      'Kjo bisedë do të fshihet përgjithmonë. je i sigurt?';

  @override
  String get blockUserTitle => 'Blloko përdoruesin';

  @override
  String get blockUserConfirm =>
      'Jeni i sigurt që dëshironi ta bllokoni këtë përdorues?';

  @override
  String get muteNotifications => 'Heshtja e njoftimeve';

  @override
  String get unmuteNotifications => 'Hiq zërin e njoftimeve';

  @override
  String get yesterday => 'Dje';

  @override
  String get audioMessage => 'Mesazh audio';

  @override
  String get videoMessage => 'video';

  @override
  String get fileMessage => 'Skedari';

  @override
  String get markAllRead => 'Shënoni të gjitha si të lexuara';

  @override
  String get clearAll => 'Pastro të gjitha';

  @override
  String get notificationSettings => 'Cilësimet e njoftimit';

  @override
  String newFollowerNotif(String name) {
    return '$name filloi të të ndiqte.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name i pëlqeu historia juaj: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name komentoi historinë tuaj.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Kapitulli i ri';
  }

  @override
  String get systemMessage => 'Mesazhi i sistemit';

  @override
  String get earlier => 'Më herët';

  @override
  String get newNotif => 'E re';

  @override
  String get monthlyRank => 'Renditja mujore';

  @override
  String get allTimeRank => 'Gjithë Kohën';

  @override
  String get topWriters => 'Shkrimtarët më të mirë';

  @override
  String get topReaders => 'Lexuesit kryesorë';

  @override
  String get rankColumn => 'Rendit';

  @override
  String get scoreColumn => 'Rezultati';

  @override
  String get userColumn => 'Përdoruesi';

  @override
  String get retention => 'Mbajtja';

  @override
  String get audience => 'Audienca';

  @override
  String get avgReadingTime => 'Mesatar Koha e Leximit';

  @override
  String get readerRetention => 'Mbajtja e lexuesve';

  @override
  String get ageGroups => 'Grupmoshat';

  @override
  String get dailyReadsTitle => 'Leximet ditore (14 ditët e fundit)';

  @override
  String get noDailyData => 'Nuk ka ende të dhëna ditore.';

  @override
  String get dailyDataDesc =>
      'Ju do të shihni grafikun e bazuar në datë këtu kur fillon leximi.';

  @override
  String get noReadingData => 'Nuk ka ende të dhëna leximi.';

  @override
  String get readingDataDesc =>
      'Grafiku do të shfaqet ndërsa lexuesit lexojnë kapitujt.';

  @override
  String get realReadingStats =>
      'Statistikat reale të leximit sipas kapitullit';

  @override
  String get noAudienceData => 'Nuk ka të dhëna të mjaftueshme për audiencën.';

  @override
  String get audienceDataDesc =>
      'Të dhënat do të shfaqen ndërsa audienca rritet.';

  @override
  String get writerSubscription => 'Abonimi i shkrimtarit';

  @override
  String get subscribe => 'ABONIM';

  @override
  String get subscribed => 'Abonuar';

  @override
  String subscriptionInfo(int amount) {
    return 'Abonimi: $amount Monedha / Muaj';
  }

  @override
  String get subscribeConfirm => 'Dëshironi të abonoheni?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Mbështetni autorin $name duke u abonuar çdo muaj.\n\nKostoja: $name Monedha';
  }

  @override
  String get insufficientCoinsSub =>
      'Bilanci i pamjaftueshëm. Shkoni në dyqan?';

  @override
  String get subscriptionSuccess => 'Abonuar me sukses!';

  @override
  String get subscriptionRevenue => 'Përfitimi nga avantazhi i të ardhurave';

  @override
  String get shareQuote => 'Shpërndaje kuotën';

  @override
  String get shareAsImage => 'Ndani si imazh';

  @override
  String get shareOnInstagram => 'Shpërndaje';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Citim nga $storyTitle...';
  }

  @override
  String get codexOriginal => 'KODI ORIGINAL';

  @override
  String get subscriptionApply => 'Aplikimi i autorit të pajtimtarit';

  @override
  String get subscriptionActive => 'Abonimi aktiv';

  @override
  String get subscriptionPending => 'Aplikimi për abonim në pritje';

  @override
  String get subscriptionDialogTitle => 'APLIKACIONI PËR ABONIM';

  @override
  String get subscriptionRequirementMsg =>
      'Për të fituar të ardhura dhe për të hapur abonime, duhet të plotësoni:';

  @override
  String get subscriptionRequirement1 => 'Botoni të paktën 1 libër';

  @override
  String get subscriptionRequirement2 => '10,000 lexime në total';

  @override
  String get verificationRequirement3 => '1000 ndjekës';

  @override
  String get verificationRequirementMsg =>
      'Për distinktivin e verifikuar (shënoni blu), duhet të plotësoni:';

  @override
  String get verificationApply => 'Aplikimi për verifikimin e llogarisë';

  @override
  String get verificationPending => 'Aplikimi për verifikim në pritje';

  @override
  String get verificationActive => 'Llogaria e verifikuar';

  @override
  String get sendApplication => 'DORËZO APLIKACIONIN';

  @override
  String get cleanupFeatured => 'PASTRIMI I HYRJEVE TË PAVLEFSHME';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Pastroi $count hyrje të pavlefshme.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Abonohu në $name!';
  }

  @override
  String get subscribeBenefit =>
      'Hyni në përmbajtje ekskluzive dhe mbështetni autorin tuaj.';

  @override
  String get startSubscription => 'FILLO ABONIMIN';

  @override
  String get searchPlaceholder => 'Kërkoni librin ose autorin...';

  @override
  String get noResultsFound => 'Nuk u gjet asnjë rezultat';

  @override
  String get offlineSyncError =>
      'Sinkronizimi i të dhënave jashtë linje dështoi.';

  @override
  String get minWithdrawLimit => 'Kufiri minimal i tërheqjes';

  @override
  String get minWithdrawLimitShort => 'Min. Tërhiqet';

  @override
  String get insufficientLimit => 'Kufiri i pamjaftueshëm';

  @override
  String get giftAndSales => 'Dhuratat & Shitjet e Kapitullit';

  @override
  String get subscriptionEarnings => 'Fitimet nga abonimi';

  @override
  String get grossEarnings => 'Fitimet bruto:';

  @override
  String get deductionRate => 'Shkalla e zbritjes:';

  @override
  String get netEarnings => 'Fitimet neto:';

  @override
  String get subscriptionIncome => 'Të ardhurat nga abonimi';

  @override
  String get chapterSaleIncome => 'Kapitulli Të ardhurat nga Shitja';

  @override
  String get unknownReader => 'Lexues i panjohur';

  @override
  String get globalPaymentInfo => 'ID-ja e Swift / Payoneer / Portofoli';

  @override
  String get sponsoredAd => 'Reklama e sponsorizuar';

  @override
  String get adDescription => 'Hiqni reklamat duke marrë Premium!';

  @override
  String get lookNow => 'Kontrollo tani';

  @override
  String crossedPathMsg(String roadName) {
    return 'Keni kryqëzuar rrugët në $roadName';
  }

  @override
  String get reportUser => 'Raporto përdoruesin';

  @override
  String get reportReasonDesc => 'Ju lutemi tregoni arsyen tuaj:';

  @override
  String get reason => 'Arsyeja...';

  @override
  String get userUnblocked => 'Përdoruesi u zhbllokua.';

  @override
  String get youBlockedThisUser =>
      'Ju bllokuat këtë përdorues. Nuk mund të dërgohet mesazh.';

  @override
  String get editMessage => 'Redakto';

  @override
  String get deleteMessage => 'Fshi Mesazhin';

  @override
  String get replyMessage => 'Përgjigju';

  @override
  String get messageDeleted => 'Ky mesazh u fshi';

  @override
  String get messageEdited => '(e redaktuar)';

  @override
  String get you => 'Ju';

  @override
  String get privacyPolicyTitle => 'Politika e privatësisë';

  @override
  String get termsOfUseTitle => 'Kushtet e Përdorimit';

  @override
  String get privacyPolicyContent =>
      'POLITIKA E PRIVATËSISË DHE MBROJTJA E TË DHËNAVE\nPërditësimi i fundit: 27 dhjetor 2025\n\n1. HYRJE\nCodex (\"Aplikacioni\", \"Ne\"), është i përkushtuar për të mbrojtur privatësinë e përdoruesve tanë (\"Përdoruesi\", \"Ju\"). Kjo Politikë e Privatësisë shpjegon në detaje se si të dhënat tuaja personale mblidhen, përpunohen, ruhen dhe ndahen kur përdorni aplikacionin tonë celular.\n\n2. TË DHËNAT E MBLEDHURA\nPër të ofruar dhe përmirësuar shërbimet tona, ne mbledhim llojet e mëposhtme të të dhënave:\n\nA. Informacioni që jepni:\n• Informacioni i llogarisë: Adresa e emailit, emri i përdoruesit, fjalëkalimi (i koduar) dhe fotografia e profilit të ofruara gjatë regjistrimit.\n• Përmbajtja e përdoruesit (UGC): Historitë e shkruara, librat, përmbajtja e kapitullit, komentet, komentet në linjë dhe listat e leximit të krijuara.\n• Komunikimi: Korrespondencë me ekipin tonë mbështetës.\n\nB. Informacioni i mbledhur automatikisht:\n• Informacioni i pajisjes: Modeli i pajisjes, versioni i sistemit operativ, identifikuesit unikë të pajisjes (ID-ja e pajisjes), adresa IP.\n• Të dhënat e përdorimit: Kohëzgjatja e leximit, faqet e shikuara, klikimet, ndërveprimet dhe historiku i navigimit brenda aplikacionit.\n• Të dhënat e vendndodhjes: Të dhënat e përgjithshme të vendndodhjes (niveli i vendit/qytetit) mund të përdoren për analitikë (pa gjurmim të saktë GPS).\n\n3. QËLLIMI I PËRDORIMIT TË TË DHËNAVE\nNe përdorim të dhënat e mbledhura për qëllimet e mëposhtme:\n• Ofrimi i shërbimit: Për të ofruar veçori thelbësore (leximi/shkrimi i tregimeve).\n• Personalizimi: Për të rekomanduar libra të përshtatshëm për interesat tuaja dhe për të shfaqur reklama përkatëse.\n• Siguria: Për të parandaluar mashtrimin, për të bllokuar përmbajtjen e padëshiruar dhe për të siguruar aksesin në llogari.\n• Analiza: Për të matur performancën e aplikacionit dhe për të rregulluar gabimet.\n• Detyrimet ligjore: Për t\'iu përgjigjur kërkesave ligjore.\n\n4. SHËRBIMET DHE NDARJA E PALËS SË TRETË\nTë dhënat tuaja mund të ndahen me ofruesit e mëposhtëm të shërbimeve të palëve të treta të besuara për funksionimin e aplikacionit:\n\n• Google Firebase:\n  - Autentifikimi: Për vërtetim të sigurt të identitetit.\n  - Firestore & Storage: Për të ruajtur të dhënat dhe imazhet tuaja në cloud.\n  - Analiza: Për të analizuar në mënyrë anonime statistikat e përdorimit.\n  - Crashlytics: Për të ekzaminuar raportet e përplasjeve të aplikacionit.\n\n• Google AdMob:\n  - Përdor identifikuesit e pajisjes (ID-ja e reklamimit) për të shërbyer reklama të personalizuara në aplikacion.\n\n5. SIGURIA E TË DHËNAVE\nTë dhënat tuaja mbrohen nga protokollet e sigurisë standarde të industrisë (kriptimi SSL/TLS) dhe ruhen në serverë të sigurt Firebase. Megjithatë, asnjë transmetim përmes internetit nuk mund të garantohet 100% i sigurt.\n\n6. PRIVATIA E FËMIJËVE\nAplikacioni ynë nuk është i destinuar për fëmijët nën 13 vjeç. Nëse zbulojmë se kemi mbledhur me vetëdije të dhëna personale nga një fëmijë nën 13 vjeç, do t\'i fshijmë ato menjëherë.\n\n7. FSHIJA E TË DHËNAVE (FSHIJA E LLOGARISË)\nPërdoruesit mund të fshijnë përgjithmonë llogarinë e tyre dhe të gjitha të dhënat personale në çdo kohë duke përdorur opsionin \"Fshi llogarinë\" te \"Cilësimet\". Procesi i fshirjes është i pakthyeshëm dhe e gjithë përmbajtja (historitë, komentet) hiqet nga baza e të dhënave ose anonimizohet.\n\n8. NA KONTAKTONI\nNëse keni pyetje në lidhje me këtë politikë, ju lutemi na kontaktoni:\nEmail: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'KUSHTET E PËRDORIMIT (EULA)\nPërditësimi i fundit: 27 dhjetor 2025\n\n1. PALET DHE PRANIMI\nKëto Kushte Përdorimi janë një kontratë detyruese ndërmjet kujtdo që shkarkon dhe përdor aplikacionin Codex (\"Përdoruesi\") dhe Codex (\"Kompania\"). Duke përdorur aplikacionin, ju pranoni këto kushte.\n\n2. SIGURIA E LLOGARISË\n• Përdoruesit janë personalisht përgjegjës për sigurinë e llogarisë së tyre.\n• Ndalohet rreptësisht ndarja e fjalëkalimit.\n• Krijimi i llogarive në emër të të tjerëve ose llogarive të imitimit nuk lejohet.\n\n3. POLITIKA E PËRMBAJTJES DHE SJELLJA E PËRDORËSVE (UGC)\nCodex i lejon përdoruesit të prodhojnë përmbajtje. Veprimet e mëposhtme janë rreptësisht të ndaluara dhe do të rezultojnë në mbyllje të përhershme të llogarisë (ndalim):\n\nA. Përmbajtja e ndaluar:\n• Gjuha e urrejtjes: Diskriminim dhe fyerje në bazë të racës, fesë, gjinisë, orientimit seksual ose origjinës etnike.\n• Dhuna dhe ngacmimi: Kërcënime, ngacmime, nxitje për vetëvrasje ose tekste që përmbajnë dhunë ekstreme.\n• Pornografi: Materiale të qarta seksuale dhe çdo përmbajtje që përfshin abuzimin e fëmijëve.\n• Veprimtaritë e paligjshme: trafik droge, shitje armësh ose nxitje për krim.\n\nB. Spam dhe manipulim:\n• Komentet e përsëritura, numërimet e rreme të leximeve ose manipulimi i sistemit.\n\n4. PRONËSIA INTELEKTUALE DHE E DREJTA E AUTORIT\n• Të drejtat e autorit: E drejta e autorit për tregimet dhe librat e shkruar në Codex I TAKA 100% JU. Codex nuk pretendon pronësi mbi punën tuaj.\n• Granti i licencës: Duke ngarkuar përmbajtje në aplikacion, ju i jepni Codex-it një licencë mbarëbotërore pa honorare për të shfaqur, publikuar, promovuar dhe ruajtur këtë përmbajtje brenda aplikacionit.\n• Shkelja e të drejtës së autorit: Ndalohet kopjimi i punës së një personi tjetër pa leje (plagjiaturë). Përmbajtja shkelëse do të hiqet dhe llogaritë e shkelësve të përsëritur do të mbyllen.\n\n5. ABONIM DHE PRODUKTET VIRTUALE (MONEDHA)\n• Sistemi i monedhave: \"Monedhat\" e blera në aplikacion janë produkte virtuale dhe jo monedhë reale.\n• Politika e rimbursimit: Për shkak të natyrës së mallrave dixhitale, blerjet e monedhave janë të pakthyeshme.\n• Modeli i Fitimeve: Autorët mund të kërkojnë pagesa të fituara përmes sistemit të abonimit brenda rregullave dhe pragjeve të përcaktuara nga Codex.\n\n6. MOFIMI\nAplikacioni ofrohet \"SI ËSHTË\". Codex nuk garanton funksionim të pandërprerë ose pa gabime ose mbrojtje të të dhënave kundër të gjitha humbjeve. Codex nuk është përgjegjës për përmbajtjen e përbashkët nga përdoruesit.\n\n7. NDRYSHIMET\nCodex rezervon të drejtën të përditësojë këto kushte në çdo kohë. Ndryshimet e mëdha do të njoftohen brenda aplikacionit.';

  @override
  String get genreTraveler => 'Zhanri Udhëtar';

  @override
  String get marathonRunner => 'Vrapues maratonë';

  @override
  String get speedReader => 'Lexues i shpejtësisë';

  @override
  String get libraryWorm => 'Krimbi i Bibliotekës';

  @override
  String get loyalReader => 'Lexues besnik';

  @override
  String get consistencyKing => 'Mbreti i konsistencës';

  @override
  String get bestSeller => 'Best Seller';

  @override
  String get lordOfWords => 'Zoti i fjalëve';

  @override
  String get firstStep => 'Hapi i Parë';

  @override
  String get sharer => 'Ndarës';

  @override
  String get patron => 'Mbrojtës';

  @override
  String get founder => 'Anëtar themelues';

  @override
  String get level => 'Niveli';

  @override
  String get locked => 'MBYLLUR';

  @override
  String get writersOfTheDay => 'Shkrimtarët e ditës';

  @override
  String get noCommentsYet => 'Ende nuk ka komente.';

  @override
  String get storyWorld => 'Bota e tregimit';

  @override
  String get exploreStoryWorld => 'Eksploroni Botën e Tregimeve';

  @override
  String get worldAndGlossary => 'Bota & Fjalori';

  @override
  String get timeline => 'Afati kohor';

  @override
  String get addCharacter => 'Shto karakter';

  @override
  String get editCharacter => 'Redakto karakterin';

  @override
  String get charNameLabel => 'Emri';

  @override
  String get charRoleLabel => 'Roli (p.sh: protagonist)';

  @override
  String get charDescLabel => 'Tipare/Personalitet';

  @override
  String get noCharactersYet => 'Nuk ka karaktere të shtuara ende.';

  @override
  String get unnamed => 'Pa emër';

  @override
  String get newEntry => 'Hyrja e Re';

  @override
  String get termNameLabel => 'Emri i termit';

  @override
  String get descriptionLabel => 'Përshkrimi';

  @override
  String get typeLocation => 'Vendndodhja';

  @override
  String get typeTerm => 'Afati';

  @override
  String get typeLocationLabel => 'Vendndodhja';

  @override
  String get typeTermLabel => 'Afati';

  @override
  String get typeItem => 'Artikulli';

  @override
  String get typeMagic => 'Magjike';

  @override
  String get noDescription => 'Asnjë përshkrim.';

  @override
  String get addEvent => 'Shto ngjarje';

  @override
  String get eventHint => 'Këshillë për ngjarjen';

  @override
  String get addToPlaylist => 'Shto në listë';

  @override
  String get createPlaylist => 'Krijo listë të re';

  @override
  String get playlistNameHint =>
      'Emri i listës (P.sh.: Tregimet më të mira horror)';

  @override
  String get noPlaylists => 'Nuk keni lista.';

  @override
  String get noPublicPlaylists => 'Nuk ka lista publike për këtë përdorues.';

  @override
  String get addedToPlaylist => 'Shtuar në listë';

  @override
  String get removedFromPlaylist => 'U hoq nga lista';

  @override
  String get deletePlaylistQuestion =>
      'Jeni i sigurt që dëshironi ta fshini këtë listë?';

  @override
  String get discussionTitle => 'Diskutimet';

  @override
  String get discussionPlaceholder => 'Ndani mendimet tuaja...';

  @override
  String get globalFeed => 'globale';

  @override
  String get followingFeed => 'Në vijim';

  @override
  String get repost => 'Riposto';

  @override
  String get reply => 'Përgjigju';

  @override
  String get loadMore => 'Ngarko më shumë';

  @override
  String characterLimit(int count) {
    return 'E mbetur: $count';
  }

  @override
  String get reposted => 'Ripostuar';

  @override
  String get discussionDetailTitle => 'Detaje diskutimi';

  @override
  String get discussionDeleted => 'Ky diskutim është fshirë.';

  @override
  String get commentsTitle => 'Komentet';

  @override
  String get noComments => 'Ende nuk ka komente.';

  @override
  String get writeComment => 'Shkruaj koment...';

  @override
  String replyingTo(String userName) {
    return 'Duke iu përgjigjur $userName';
  }

  @override
  String get hintReply => 'Shkruaj përgjigje...';

  @override
  String get hintComment => 'Shkruaj koment...';

  @override
  String get selectStory => 'Zgjidhni Story';

  @override
  String get searchBook => 'Kërko librin...';

  @override
  String get noResults => 'Nuk ka rezultate.';

  @override
  String get anonymous => 'Anonim';

  @override
  String get emptyFollowing => 'Furnizimi i mëposhtëm është bosh.';

  @override
  String get quoteShared => 'Citat i përbashkët!';

  @override
  String get quote => 'Citim';

  @override
  String get quoteSubtitle => 'Ndani me koment';

  @override
  String get reportReason => 'Raporto arsyen...';

  @override
  String get writeSomething => 'Shkruaj dicka...';

  @override
  String get authorLabel => 'Autori';

  @override
  String get readButton => 'LEXO';

  @override
  String shareText(String content) {
    return '$content \n\nShpërndarë në aplikacionin Codex.';
  }

  @override
  String get timeJustNow => 'Vetëm tani';

  @override
  String timeMinutes(int count) {
    return '$count minuta më parë';
  }

  @override
  String timeHours(int count) {
    return '$count orë më parë';
  }

  @override
  String timeDays(int count) {
    return '$count ditë më parë';
  }

  @override
  String get popularSearches => 'Kërkimet popullore';

  @override
  String get discussionsTab => 'Diskutimet';

  @override
  String get booksTab => 'libra';

  @override
  String get noDiscussionFound => 'Nuk u gjet asnjë diskutim që përputhet.';

  @override
  String get incomeSection => 'Të ardhurat';

  @override
  String get blockUser => 'Përdoruesit e bllokuar';

  @override
  String get noBlockedUsers => 'Nuk ka përdorues të bllokuar.';

  @override
  String get unblockSuccess => 'Përdoruesi u zhbllokua.';

  @override
  String get userBlocked => 'Përdoruesi u bllokua';

  @override
  String get reportSent => 'Raporti u dërgua.';

  @override
  String get userBlockedDescription =>
      'Nuk mund ta shikosh këtë profil sepse e ke bllokuar këtë përdorues.';

  @override
  String get unblockUserCapital => 'ZBLOKO';

  @override
  String get addToList => 'Shto në listë';

  @override
  String get createNewList => 'Krijo listë të re';

  @override
  String get listNameHint => 'Emri i listës (P.sh.: Sad Stories)';

  @override
  String get noListsYet => 'Nuk keni ende lista.';

  @override
  String get untitledList => 'Lista pa titull';

  @override
  String get seeAll => 'Shih të gjitha';

  @override
  String get noTrendingTags => 'Nuk ka ende etiketa në trend';

  @override
  String get quickSearch => 'Kërkim i Shpejtë';

  @override
  String get trendingTitle => 'Trendi për ju';

  @override
  String get confirmPassword => 'Konfirmo fjalëkalimin e ri';

  @override
  String get passwordsDoNotMatch => 'Fjalëkalimet nuk përputhen.';

  @override
  String get usernameAlreadyExists =>
      'Emri i përdoruesit është marrë tashmë, ju lutemi provoni një tjetër.';

  @override
  String get googleAccountRestored => 'Llogaria e vjetër u rivendos me sukses.';

  @override
  String get ageRequiredForGoogle =>
      'Ju lutemi zgjidhni datën e lindjes për të vazhduar.';

  @override
  String get emailAlreadyInUse => 'Email tashmë në përdorim.';

  @override
  String get weakPassword => 'Fjalëkalimi shumë i dobët.';

  @override
  String get passwordWrong => 'Fjalëkalim i pasaktë';

  @override
  String get logoutConfirmation => 'Jeni i sigurt që dëshironi të dilni?';

  @override
  String get pioneerBadge => 'Pionier';

  @override
  String get pioneerBadgeDesc => 'Anëtar i hershëm i Codex';

  @override
  String registrationRank(int rank) {
    return 'Renditja e regjistrimit: $rank';
  }

  @override
  String get verifiedBadge => 'Verifikuar';

  @override
  String get verifiedBadgeDesc => 'Shkrimtar i verifikuar';

  @override
  String get wordHunterDesc => 'U gjetën 10,000 fjalë';

  @override
  String get chapterBeastDesc => 'Lexoni 50 kapituj';

  @override
  String get genreTravelerDesc => 'Lexoni në 5 zhanre të ndryshme';

  @override
  String get marathonRunnerDesc => 'Lexoni për 3 orë pa pushim';

  @override
  String get speedReaderDesc => 'Përfundoi një libër në një ditë';

  @override
  String get libraryWormDesc => 'U shtuan 20 libra në bibliotekë';

  @override
  String get loyalReaderDesc => 'Identifikohu për 7 ditë me radhë';

  @override
  String get consistencyKingDesc => 'Shkruani çdo ditë për një muaj';

  @override
  String get bestSellerDesc => 'Arriti 1000 lexues';

  @override
  String get lordOfWordsDesc => 'Shkroi mbi 100,000 fjalë';

  @override
  String get firstStepDesc => 'Publikuar tregimin e parë';

  @override
  String get sharerDesc => 'Ndani 10 histori me miqtë';

  @override
  String get patronDesc => 'Mbështeti një autor me monedha';

  @override
  String get founderDesc => 'Një nga 100 anëtarët e parë';

  @override
  String get like => 'si';

  @override
  String get nope => 'Jo';

  @override
  String get superLike => 'Super Like';

  @override
  String get swipeLimitReached => 'Arriti kufirin ditor të rrëshqitjes!';

  @override
  String get hour => 'orë';

  @override
  String get minute => 'min';

  @override
  String get second => 'sek';

  @override
  String get charImageLabel => 'Imazhi i personazhit';

  @override
  String get editEntry => 'Redakto hyrjen';

  @override
  String get type => 'Lloji';

  @override
  String get noEntriesYet => 'Nuk ka ende hyrje.';

  @override
  String get editEvent => 'Redakto ngjarjen';

  @override
  String get noEventsYet => 'Nuk ka ende ngjarje.';

  @override
  String get search => 'Kërko';

  @override
  String get matureContentInfo =>
      'A përmban kjo histori përmbajtje për të rritur (dhunë, zhargon ose seksualitet)?';

  @override
  String get freeChaptersCount => 'Numërimi i kapitujve falas';

  @override
  String get storyTitleHint => 'Jepi një titull historisë tënde...';

  @override
  String get freeChaptersCountLabel => 'Numërimi i kapitujve falas';

  @override
  String get storySummaryHint =>
      'Shkruani një përmbledhje të shkurtër për lexuesit.';

  @override
  String get trending => 'Në trend';

  @override
  String get newLabel => 'E RE';

  @override
  String get mostPopularWork => 'Puna më popullore';

  @override
  String get joinedAt => 'U bashkua në';

  @override
  String get socialMedia => 'Media sociale';

  @override
  String get months => 'muaj';

  @override
  String get paymentMethodInfo => 'Informacione për mënyrën e pagesës';

  @override
  String get paymentMethodHint => 'Zgjidh ose shto mënyrën e pagesës';

  @override
  String get systemDeduction => 'Zbritja e sistemit';

  @override
  String get popularFeed => 'Furnizimi popullor';

  @override
  String get discussionSearchHint => 'Kërko librin, temën ose etiketën...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Shiko $count përgjigje',
      one: 'Shiko 1 përgjigje',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Histori',
      one: '1 Histori',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Shikoni listën \'$name\'! Përmban histori $name.';
  }

  @override
  String get sharePost => 'Shpërndaje';

  @override
  String get noDiscussions => 'Qete ketu. Thye heshtjen!';

  @override
  String get social => 'Sociale';

  @override
  String get system => 'Sistemi';

  @override
  String get notificationsTitle => 'Njoftimet';

  @override
  String get unblockUser => 'Zhblloko';

  @override
  String get charactersLabel => 'Personazhet';

  @override
  String get today => 'Sot';

  @override
  String get startDiscussion => 'Filloni Diskutimin';

  @override
  String get reportPost => 'Raportoni';

  @override
  String get legalSection => 'Ligjore';

  @override
  String get noTrending => 'Nuk ka ende trend';

  @override
  String get amount => 'Shuma';

  @override
  String get invalidFeaturedCleared =>
      'Regjistrimet e pavlefshme të veçuara u pastruan.';

  @override
  String get blockConfirmation =>
      'Jeni i sigurt që dëshironi ta bllokoni këtë përdorues?';

  @override
  String get recommendationsForYou => 'Rekomandime për ju';

  @override
  String get noRecommendations => 'Ende nuk ka rekomandime.';

  @override
  String get noStoriesFound => 'Nuk u gjet asnjë histori.';

  @override
  String get users => 'Përdoruesit';

  @override
  String get searchForUsers => 'Shkruani për të kërkuar përdoruesit...';

  @override
  String get noUsersFound => 'Nuk u gjet asnjë përdorues.';

  @override
  String get requests => 'Kërkesat';

  @override
  String get matches => 'Ndeshjet';

  @override
  String get noMatchesYet => 'Ende nuk ka ndeshje.';

  @override
  String get selected => 'Zgjedhur';

  @override
  String get mostLikedChapter => 'Kapitulli më i pëlqyer';

  @override
  String get cantMessage => 'Nuk mund të dërgohet mesazh';

  @override
  String get copy => 'Kopjo';

  @override
  String get addSection => 'Shto seksion';

  @override
  String get popularTags => 'Etiketat popullore';

  @override
  String get writerStats => 'Statistikat e Shkrimtarëve';

  @override
  String get mustLogin => 'Ju duhet të identifikoheni';

  @override
  String get readyToExploreWorld => 'Gati për të eksploruar botë të reja?';

  @override
  String get viewWorld => 'Shiko Botën';

  @override
  String get resume => 'Rezyme';

  @override
  String get finish => 'Përfundo';

  @override
  String get tags => 'Etiketat';

  @override
  String get adultContentWarning =>
      'Paralajmërim për përmbajtjen për të rritur (18+)';

  @override
  String get freeChapters => 'Kapituj të lirë';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Përdoruesi';

  @override
  String get photoSent => '📸 Fotografi e dërguar';

  @override
  String get photoMessage2 => '📸 Foto';

  @override
  String get contentLoadError => 'Gabim gjatë ngarkimit të përmbajtjes.';

  @override
  String get paymentError => 'Gabim pagese';

  @override
  String get errorGeneric => 'Gabim';

  @override
  String get storyLanguage => 'Gjuha e tregimit';

  @override
  String get contentLanguagePref => 'Preferenca e gjuhës së përmbajtjes';

  @override
  String get contentLangDesc =>
      'Çfarë përmbajtje gjuhe dëshironi të shihni në faqen \"Eksploro\"?';

  @override
  String get contentSection => 'PËRMBAJTJA';

  @override
  String get chinese => 'kineze';

  @override
  String get hindi => 'Hindi';

  @override
  String get portuguese => 'portugeze';

  @override
  String get japanese => 'japoneze';

  @override
  String get arabic => 'arabisht';

  @override
  String get korean => 'koreane';

  @override
  String get sendFeedback => 'Dërgo koment';

  @override
  String get feedbackPlaceholder => 'Shkruani gabim, sugjerim ose ankesë...';

  @override
  String get feedbackSent => 'Mesazhi u dërgua!';

  @override
  String get noFeedback => 'Nuk ka ende mesazhe.';

  @override
  String get writeReply => 'Shkruani përgjigjen tuaj...';

  @override
  String get replySent => 'Përgjigja u dërgua!';

  @override
  String get systemAndFeedback => 'Sistemi';

  @override
  String get signature => 'Nënshkrimi';

  @override
  String get codexTeam => 'Ekipi i CODEX';

  @override
  String get feedbackTitle => 'Feedback';

  @override
  String get feedbackSubtitle => 'Ne do të dëshironim të dëgjonim nga ju!';

  @override
  String get feedbackHint => 'Shkruani komentet tuaja këtu...';

  @override
  String get feedbackError =>
      'Komentet nuk mund të dërgoheshin. Ju lutemi provoni përsëri më vonë.';

  @override
  String get feedbackTypeLabel => 'Lloji i komenteve';

  @override
  String get bugReport => 'Raporti i gabimeve';

  @override
  String get featureRequest => 'Kërkesë për veçori';

  @override
  String get generalFeedback => 'Reagime të përgjithshme';

  @override
  String get selectFeedbackType => 'Zgjidhni llojin e komenteve';

  @override
  String get feedbackTypeRequired => 'Kërkohet lloji i komenteve.';

  @override
  String get yourMessage => 'Mesazhi juaj';

  @override
  String get adminReply => 'Përgjigja e administratorit';

  @override
  String get waitingForReply => 'Në pritje të përgjigjes...';

  @override
  String get updateAvailableTitle => 'Ofrohet përditësim i ri!';

  @override
  String get updateAvailableDesc =>
      'Shkarkoni përditësimin për përvojë më të mirë dhe veçori të reja.';

  @override
  String get updateRequiredDesc =>
      'Duhet ta instaloni këtë përditësim për të vazhduar përdorimin e aplikacionit.';

  @override
  String get updateNowButton => 'Përditëso Tani';

  @override
  String get updateLaterButton => 'Më vonë';

  @override
  String get updateRequiredWarning => 'Ky përditësim kërkohet';

  @override
  String get tutorialHomeWalletTitle => 'Portofoli dhe dyqani';

  @override
  String get tutorialHomeWalletDesc =>
      'Shikoni bilancin tuaj të Codex Coin dhe blini monedha të reja nga dyqani.';

  @override
  String get tutorialHomeNotificationsTitle => 'Njoftimet';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Merrni njoftime të menjëhershme për tregimet tuaja dhe ndjekësit e rinj.';

  @override
  String get tutorialHomeChatTitle => 'Mesazhet';

  @override
  String get tutorialHomeChatDesc =>
      'Mesazh me shkrimtarë dhe lexues të tjerë.';

  @override
  String get tutorialHomeForumTitle => 'Forum & Diskutim';

  @override
  String get tutorialHomeForumDesc =>
      'Përdoreni këtu për të bashkëvepruar me komunitetin dhe për të diskutuar tema.';

  @override
  String get tutorialHomeWriteTitle => 'Shkruani histori';

  @override
  String get tutorialHomeWriteDesc =>
      'Klikoni këtë buton për të krijuar historinë tuaj dhe për ta njoftuar atë në botë.';

  @override
  String get tutorialHomeProfileTitle => 'Profili im';

  @override
  String get tutorialHomeProfileDesc =>
      'Shkoni këtu për të menaxhuar historitë tuaja dhe cilësimet e profilit.';

  @override
  String get tutorialHomeMatchTitle => 'Ndeshja e shkrimtarit';

  @override
  String get tutorialHomeMatchDesc =>
      'Përdorni këtë buton për të zbuluar dhe përputhur me shkrimtarët e rinj! Le të provojmë.';

  @override
  String get tutorialChatNewMsgTitle => 'Mesazh i ri';

  @override
  String get tutorialChatNewMsgDesc => 'Filloni një bisedë të re nga këtu.';

  @override
  String get tutorialChatSearchTitle => 'Kërko';

  @override
  String get tutorialChatSearchDesc =>
      'Kërkoni brenda bisedave tuaja ekzistuese.';

  @override
  String get tutorialProfileEditTitle => 'Redakto profilin';

  @override
  String get tutorialProfileEditDesc =>
      'Përditësoni biografinë tuaj, emrin e përdoruesit dhe fotot e profilit këtu.';

  @override
  String get tutorialProfileSettingsTitle => 'Cilësimet';

  @override
  String get tutorialProfileSettingsDesc =>
      'Menaxho këtu preferencat e aplikacionit, cilësimet e privatësisë dhe temën.';

  @override
  String get tutorialSearchTitle => 'Kërkim Gjithëpërfshirës';

  @override
  String get tutorialSearchDesc =>
      'Kërkoni sipas emrit të tregimit, autorit ose fjalëve kyçe.';

  @override
  String get tutorialSearchCategoriesTitle => 'Kategoritë';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Filtro tregimet duke zgjedhur zhanret që ju interesojnë.';

  @override
  String get tutorialDiscussionTitle => 'Temat e diskutimit';

  @override
  String get tutorialDiscussionDesc =>
      'Shikoni diskutimet aktuale ku mund të ndërveproni me komunitetin.';

  @override
  String get tutorialDiscussionAddTitle => 'Hapni temën e re';

  @override
  String get tutorialDiscussionAddDesc =>
      'Përdorni këtë buton për të filluar temën tuaj të diskutimit.';

  @override
  String get tutorialCoinPackagesTitle => 'Paketat e monedhave Codex';

  @override
  String get tutorialCoinPackagesDesc =>
      'Merrni monedha për të hyrë në tregimet origjinale dhe për të mbështetur shkrimtarët.';

  @override
  String get tutorialCoinFreeTitle => 'Monedhë falas';

  @override
  String get tutorialCoinFreeDesc =>
      'Fitoni monedha falas duke shikuar reklama ose bonuse ditore.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Filtrat e renditjes';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Shikoni më të mirat javore, mujore ose të gjitha kohërave.';

  @override
  String get tutorialLeaderboardListTitle => 'Podiumi';

  @override
  String get tutorialLeaderboardListDesc =>
      'Zbuloni shkrimtarët dhe tregimet më të njohura të aplikacionit.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Kopertina e tregimit';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Ngarko një foto të mrekullueshme të kopertinës për t\'i bërë përshtypje lexuesve.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Detajet e historisë';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Përcaktoni historinë tuaj duke vendosur titullin, përmbledhjen dhe zhanret.';

  @override
  String get tutorialWriteStatsTitle => 'Statistikat e Shkrimtarëve';

  @override
  String get tutorialWriteStatsDesc =>
      'Gjurmo gjithsej leximet, pëlqimet dhe ndjekësit e tregimeve tuaja këtu.';

  @override
  String get tutorialWriteCreateTitle => 'Krijo histori të re';

  @override
  String get tutorialWriteCreateDesc =>
      'Çlironi imagjinatën tuaj! Përdorni këtë buton për të filluar të shkruani një histori të re.';

  @override
  String get tutorialReadingSettingsTitle => 'Cilësimet e paraqitjes';

  @override
  String get tutorialReadingSettingsDesc =>
      'Rregulloni madhësinë e shkronjave, llojin dhe ngjyrën e sfondit sipas dëshirës tuaj.';

  @override
  String get tutorialReadingTtsTitle => 'Lexim me zë';

  @override
  String get tutorialReadingTtsDesc =>
      'Dëshironi të dëgjoni historinë? Filloni leximin me zë me këtë buton.';

  @override
  String get tutorialReadingLikeTitle => 'Pëlqeje dhe koment';

  @override
  String get tutorialReadingLikeDesc =>
      'Pëlqeni historinë për të mbështetur autorin dhe për të ndarë mendimet në komente.';

  @override
  String get tutorialMatchCardTitle => 'Kartat e Shkrimtarëve';

  @override
  String get tutorialMatchCardDesc =>
      'Shikoni profilet e shkrimtarëve dhe tregimet e njohura këtu.';

  @override
  String get tutorialMatchLikeTitle => 'si';

  @override
  String get tutorialMatchLikeDesc =>
      'Rrëshqitni djathtas ose shtypni këtë buton për të pëlqyer shkrimtarin.';

  @override
  String get tutorialMatchDislikeTitle => 'Kaloni';

  @override
  String get tutorialMatchDislikeDesc =>
      'Rrëshqitni majtas ose shtypni këtë buton nëse nuk jeni të interesuar.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Super Like';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Të pëlqeu shumë? Super Like për të tërhequr vëmendjen!';

  @override
  String get tutorialSkip => 'KAQ';

  @override
  String get tutorialContinueReadingTitle => 'Vazhdo Leximi';

  @override
  String get tutorialContinueReadingDesc =>
      'Vazhdoni historitë tuaja nga ku e latë.';

  @override
  String get tutorialStoryCardsTitle => 'Kartat e tregimeve';

  @override
  String get tutorialStoryCardsDesc =>
      'Prekni për të filluar leximin ose për të parë detajet.';

  @override
  String get tutorialLibraryTitle => 'Biblioteka juaj';

  @override
  String get tutorialLibraryDesc =>
      'Hyni këtu në tregimet tuaja të ruajtura, shkarkimet dhe listat e leximit.';

  @override
  String get tutorialMenuSettingsTitle => 'Menyja dhe Cilësimet';

  @override
  String get tutorialMenuSettingsDesc =>
      'Gjeni cilësimet, opsionet e temave, tabelën e drejtuesve dhe më shumë në këtë meny.';

  @override
  String get tutorialWelcomeTitle => 'Mirë se vini në Codex!';

  @override
  String get tutorialWelcomeDesc =>
      'Le t\'ju prezantojmë aplikacionin. Trokit kudo për të vazhduar ose për të kapërcyer turneun.';

  @override
  String get totalLabel => 'total';

  @override
  String get reactionsLabel => 'Reagimet';

  @override
  String get voiceNotesLabel => 'Shënime zanore';

  @override
  String get recordLabel => 'Regjistro';

  @override
  String get noVoiceNotes => 'Ende nuk ka shënime zanore';

  @override
  String get firstVoiceNotePrompt => 'Lini notën e parë të zërit!';

  @override
  String get microphonePermissionRequired => 'Kërkohet leja e mikrofonit';

  @override
  String get saveVoiceNote => 'Ruaj shënimin zanor';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Regjistrimi i zërit për paragrafin $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Maksimumi $time';
  }

  @override
  String get startRecordingPrompt =>
      'Prekni butonin për të filluar regjistrimin';

  @override
  String get voiceNoteUploadError => 'Ngarkimi i shënimit zanor dështoi';

  @override
  String get report => 'Raportoni';

  @override
  String get podcastStudio => 'Studio e podkasteve';

  @override
  String get soundEffects => 'Efektet zanore';

  @override
  String get startNarrationPrompt =>
      'Prekni butonin e regjistrimit për të filluar rrëfimin e kapitullit';

  @override
  String get narrationUploading => 'Rrëfimi po ngarkohet...';

  @override
  String get narrationUploadSuccess => 'Ngarkuar me sukses!';

  @override
  String get narrationUploadError => 'Ngarkimi dështoi';

  @override
  String get selectNarration => 'Zgjidhni Narration';

  @override
  String narratorLabel(String name) {
    return 'Treguesi: $name';
  }

  @override
  String get noNarrations => 'Nuk ka ende transmetime';

  @override
  String get firstNarrationPrompt => 'Regjistro librin e parë audio!';

  @override
  String get pendingNarrationsEmpty => 'Nuk ka transmetime në pritje';

  @override
  String get approve => 'Mirato';

  @override
  String get nowPlaying => 'TANI LUANI';

  @override
  String get sleepTimer => 'Kohëmatësi i gjumit';

  @override
  String minutesLabel(int minutes) {
    return '$minutes minuta';
  }

  @override
  String get endOfChapter => 'Fundi i kapitullit';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Ndalo pas $minutes minutash';
  }

  @override
  String get newAudioChapter => 'Kapitulli i ri audio';

  @override
  String get editAudioChapter => 'Redakto kapitullin';

  @override
  String get recordingStatusLabel => 'Po regjistron...';

  @override
  String get recordingCompleteLabel => 'Regjistrimi përfundoi';

  @override
  String get rerecordLabel => 'Regjistro sërish';

  @override
  String get readyToRecordLabel => 'Gati për regjistrim';

  @override
  String get startRecordingActionLabel =>
      'Prekni butonin për të filluar regjistrimin';

  @override
  String get storyFormat => 'Formati i tregimit';

  @override
  String get writtenStory => 'Histori e shkruar';

  @override
  String get writeText => 'Shkruani si tekst';

  @override
  String get audioStory => 'Historia audio';

  @override
  String get recordAudio => 'Regjistro si audio';

  @override
  String get audioStoryInfo =>
      'Ju do të regjistroni historinë tuaj si audio. Ju mund të lexoni çdo kapitull me mikrofon.';

  @override
  String get effectRain => 'Shiu';

  @override
  String get effectThunder => 'Bubullima';

  @override
  String get effectWind => 'Era';

  @override
  String get effectFire => 'zjarr';

  @override
  String get effectOcean => 'Valët e Oqeanit';

  @override
  String get effectBirds => 'Zogjtë';

  @override
  String get effectFootsteps => 'Gjurmët';

  @override
  String get effectDoor => 'Hapja e derës';

  @override
  String get effectKnock => 'Trokitje e derës';

  @override
  String get effectGlass => 'Thyerja e xhamit';

  @override
  String get effectSuspense => 'Pezullim';

  @override
  String get effectRomantic => 'Romantike';

  @override
  String get effectHappy => 'Gëzuar';

  @override
  String get effectSad => 'E trishtuar';

  @override
  String get effectHorror => 'Tmerr';

  @override
  String get effectCrowd => 'Turma';

  @override
  String get effectCity => 'Qyteti';

  @override
  String get effectForest => 'Pyll';

  @override
  String get anonymousLabel => 'Anonim';

  @override
  String get categoryNature => 'Natyra';

  @override
  String get categoryAction => 'Veprimi';

  @override
  String get categoryMusic => 'Muzikë';

  @override
  String get categoryAmbience => 'Ambienti';

  @override
  String get pleaseEnterChapterTitle =>
      'Ju lutemi shkruani titullin e kapitullit';

  @override
  String get pleaseRecordAudio => 'Ju lutemi regjistroni audio';

  @override
  String get paragraph => 'Paragrafi';

  @override
  String get noPendingNarrations => 'Nuk ka transmetime në pritje';

  @override
  String effectsCount(int count) {
    return 'efektet $count';
  }

  @override
  String get studioGain => 'Fitimi';

  @override
  String get studioReverb => 'Reverb';

  @override
  String get studioNoiseReduction => 'Reduktimi i zhurmës';

  @override
  String get micSettings => 'Cilësimet e mikrofonit';

  @override
  String get waveform => 'Forma valore';

  @override
  String get fromYourVoice => 'Nga Zëri juaj';

  @override
  String get listenNow => 'Dëgjo tani';

  @override
  String get minutes => 'Minutat';

  @override
  String get effectPiano => 'Piano';

  @override
  String get speed => 'Shpejtësia';

  @override
  String get likeVerb => 'si';

  @override
  String get studioRecording => 'Regjistrimi';

  @override
  String get studioPaused => 'Në pauzë';

  @override
  String get studioResume => 'Rezyme';

  @override
  String get studioStop => 'Ndalo';

  @override
  String get studioTrimStart => 'Fillimi i shkurtimit';

  @override
  String get studioTrimEnd => 'Shkurtoni fundin';

  @override
  String get studioDeleteSegment => 'Fshi Segmentin';

  @override
  String get studioNoiseRemoval => 'Heqja e zhurmës';

  @override
  String get studioAudioCleaning => 'Pastrimi i audios';

  @override
  String get studioEffectsLibrary => 'Biblioteka e efekteve';

  @override
  String get authorNote => 'Shënim i autorit';

  @override
  String get listenAuthorNote => 'Dëgjoni shënimin e autorit';

  @override
  String get addToCollection => 'Shto në Koleksion';

  @override
  String get createCollection => 'Krijo Koleksion';

  @override
  String get collectionName => 'Emri i koleksionit';

  @override
  String get myCollections => 'Koleksionet e Mia';

  @override
  String get readyToRecord => 'Gati për regjistrim';

  @override
  String get script => 'Script';

  @override
  String get autoScroll => 'Lëvizja automatike';

  @override
  String get discardRecordingTitle => 'Hiq regjistrimin';

  @override
  String get discardRecordingDesc => 'Hidhni përshkrimin e regjistrimit';

  @override
  String get uploadSuccess => 'Ngarkimi me sukses';

  @override
  String uploadFailed(String error) {
    return 'Ngarkimi dështoi';
  }

  @override
  String get narrationPublishedTitle => 'Narration Publikuar';

  @override
  String get narrationPublishedDesc => 'Tregim Përshkrimi i publikuar';

  @override
  String get micPermissionRequired => 'Kërkohet leja e mikrofonit';

  @override
  String get giftLabel => 'Etiketa e dhuratave';

  @override
  String get bookmark => 'Faqerojtës';

  @override
  String get bookmarkAdded => 'Faqeshënuesi u shtua';

  @override
  String get bookmarkRemoved => 'Faqeshënuesi u hoq';

  @override
  String get selectGift => 'Zgjidhni Dhurata';

  @override
  String giftSent(String name) {
    return 'Dhurata u dërgua në: $name';
  }

  @override
  String get premiumListening => 'Dëgjim Premium';

  @override
  String get noCollectionsYet => 'Ende nuk ka koleksione.';

  @override
  String get createFirstCollection => 'Krijoni koleksionin tuaj të parë!';

  @override
  String storiesCount(int count) {
    return '$count tregime';
  }

  @override
  String get addedToCollection => 'Shtuar në koleksion';

  @override
  String get removedFromCollection => 'U hoq nga koleksioni';

  @override
  String get reviewRecording => 'Rishikimi i regjistrimit';

  @override
  String get rerecord => 'Regjistro sërish';

  @override
  String get exitRecordingTitle => 'Dilni nga regjistrimi';

  @override
  String get exitRecordingMessage => 'Dil nga mesazhi i regjistrimit';

  @override
  String get effectAdded => 'Efekti u shtua';

  @override
  String get cutRegions => 'Rajonet e prera';

  @override
  String get recording => 'Regjistrimi';

  @override
  String get ready => 'Gati';

  @override
  String get voiceNote => 'Shënim zanor';

  @override
  String get ecoCancellation => 'Anulimi Eko';

  @override
  String get audioCompression => 'Kompresimi i audios';

  @override
  String get scriptReading => 'Leximi';

  @override
  String get scriptWriting => 'Shkrimi';

  @override
  String get scriptWritingHint => 'Këshillë për shkrimin e skenarit';

  @override
  String get enterScriptHint => 'Fut udhëzimin e skriptit';

  @override
  String get audioEditor => 'Redaktori audio';

  @override
  String get trimAudio => 'Prerja e audios';

  @override
  String get audioEffects => 'Efektet audio';

  @override
  String get fadeEffects => 'Efektet e zbehjes';

  @override
  String get backgroundMusic => 'Muzikë në sfond';

  @override
  String get noiseReduction => 'Reduktimi i zhurmës';

  @override
  String get bassBoost => 'Përforcimi i basit';

  @override
  String get reverb => 'Reverb';

  @override
  String get duration => 'Kohëzgjatja';

  @override
  String get applyChanges => 'Aplikoni Ndryshimet';

  @override
  String get bgMusicRain => 'Shiu';

  @override
  String get bgMusicForest => 'Pyll';

  @override
  String get bgMusicPiano => 'piano';

  @override
  String get bgMusicLofi => 'Lofi';

  @override
  String get bgMusicOcean => 'Oqeani';

  @override
  String get bgMusicCafe => 'Kafene';

  @override
  String get equalizer => 'Barazues';

  @override
  String get bass => 'Bass';

  @override
  String get treble => 'Trefishi';

  @override
  String get reset => 'Rivendos';

  @override
  String get addBookmark => 'Shto faqeshënues';

  @override
  String get bookmarks => 'Faqerojtësit';

  @override
  String get noBookmarks => 'Nuk ka ende faqeshënues.';

  @override
  String get downloadForOffline => 'Shkarkoni Offline';

  @override
  String get downloading => 'Po shkarkohet...';

  @override
  String get deleteDownload => 'Fshi shkarkimin';

  @override
  String get deleteDownloadConfirm => 'Fshije Shkarko Konfirmo';

  @override
  String get shareAtTime => 'Shpërndaje në kohë';

  @override
  String get searchWord => 'Kërko Fjalën';

  @override
  String get chapterTitle => 'Titulli i kapitullit';

  @override
  String get apply => 'Aplikoni';

  @override
  String get maxDistance => 'Distanca maksimale';

  @override
  String get defaultUserName => 'Përdoruesi';

  @override
  String get insufficientCoinsForSuperLike =>
      'Monedha të pamjaftueshme për zgjedhjen e redaktorit!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'Historia nuk u gjet';

  @override
  String get continueListening => 'Vazhdoni të dëgjoni';

  @override
  String get continueReadingPrefix => 'Ku u largove:';

  @override
  String get startListening => 'FILLO TË DËGJON';

  @override
  String get minutesAbbr => 'min';

  @override
  String get audioNote => 'Shënim audio';

  @override
  String get commentAction => 'Komentoni';

  @override
  String get commentNotificationTitle => 'Koment i ri në historinë tuaj! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username komentoi në një citat: \"$username\"';
  }

  @override
  String get tokenError => 'Informacioni i kodit nuk ofrohet.';

  @override
  String get socialLikeNotifTitle => 'Like e re';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name i pëlqeu postimi juaj: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'Përgjigje e re';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name iu përgjigj postimit tuaj: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Cituar';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name citoi postimin tuaj: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'Ripostuar';

  @override
  String socialRepostNotifBody(String name) {
    return '$name ripostoi postimin tuaj.';
  }

  @override
  String get codexCoinRateTR => '1 monedhë Codex = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 monedhë Codex = 0,20';

  @override
  String codexCoinLabel(int amount) {
    return 'sasia CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Menaxhimi dhe cilësimet';

  @override
  String get loginRequired => 'Ju lutemi identifikohuni';

  @override
  String get noDrafts => 'Nuk u gjet asnjë draft.';

  @override
  String get defaultShareText => 'Citate nga tregimet e Codex...';

  @override
  String get requiredField => 'Kjo fushë është e nevojshme';

  @override
  String get passwordMismatch => 'Fjalëkalimet nuk përputhen';

  @override
  String get other => 'Të tjera';

  @override
  String get postUpdated => 'Postimi u përditësua!';

  @override
  String get commentDeleted => 'Komenti u fshi!';

  @override
  String get editComment => 'Redakto komentin';

  @override
  String get commentUpdated => 'Komenti u përditësua!';

  @override
  String get userBlockedYou => 'Ky përdorues ju ka bllokuar';

  @override
  String get unblock => 'Zhblloko';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'AKTIVE';

  @override
  String get premiumFeatureNoAds => 'Përvojë pa reklama';

  @override
  String get premiumFeatureMonthlyCoins => '45 monedha Codex çdo muaj';

  @override
  String get premiumFeatureBadge => 'Distinktiv premium ekskluziv';

  @override
  String premiumExpiryDate(String date) {
    return 'Skadon: $date';
  }

  @override
  String get purchaseButton => 'Blerje';

  @override
  String get restorePurchases => 'Rivendos blerjet';

  @override
  String get coinPackageSubtitle => 'Paketa e monedhës Codex';

  @override
  String get premiumActivated => 'Anëtarësimi premium u aktivizua! 🎉';

  @override
  String get giftReceivedTitle => 'Dhurata e marrë! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName ju dërgoi $senderName monedha për \'$senderName\'!';
  }

  @override
  String get giftSentTitle => 'Dhuratë e dërguar ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Ju dërguat $amount monedha autorit $amount.';
  }

  @override
  String get premiumActiveTitle => 'Premium Active! 🌟';

  @override
  String get premiumActiveBody =>
      'Anëtarësimi juaj në Codex Premium është aktivizuar me sukses. Faleminderit!';

  @override
  String get coinsLoadedTitle => 'Monedhat e ngarkuara 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Monedhat u shtuan në llogarinë tuaj. Gëzuar lexim!';
  }

  @override
  String get editorsChoiceDesc => 'Duhet të lexoni, shikoni patjetër';

  @override
  String get channels => 'Kanalet';

  @override
  String get createChannel => 'Krijo Kanal';

  @override
  String get channelDesc => 'Përshkrimi';

  @override
  String get channelNameHint => 'P.sh.: Klubi i librit';

  @override
  String get joinChannel => 'Bashkohu në kanal';

  @override
  String get channelMembers => 'Anëtarët';

  @override
  String get noChannels => 'Nuk ka ende kanale. Krijo një!';

  @override
  String get createChannelTitle => 'Krijo Kanal';

  @override
  String get noPinnedMessages => 'Nuk ka mesazhe të gozhduara.';

  @override
  String pinnedBy(String senderName) {
    return 'Gozhduar nga $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Modaliteti i ngadaltë është aktiv. Ju lutemi prisni ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Po ngarkon media...';

  @override
  String get shareImage => 'Ndani imazhin';

  @override
  String get shareVideo => 'Ndani Video';

  @override
  String get camera => 'Kamera';

  @override
  String get moderationSettings => 'Cilësimet e moderimit';

  @override
  String get slowMode => 'Modaliteti i ngadaltë';

  @override
  String slowModeCooldownDesc(int seconds) {
    return 'Koha e pritjes ${seconds}s midis mesazheve';
  }

  @override
  String get selectDuration => 'Zgjidhni kohëzgjatjen';

  @override
  String userMutedFor(String duration) {
    return 'Përdoruesi u mbyll për $duration';
  }

  @override
  String get myProfile => 'Profili im';

  @override
  String get promoteToAdmin => 'Promovoni te Admin';

  @override
  String get demoteAdmin => 'Hiq administratorin';

  @override
  String get muteUser => 'Hesht';

  @override
  String get kick => 'Goditje';

  @override
  String get ban => 'Ndalimi';

  @override
  String get unpinMessage => 'Zhgozhdoni mesazhin';

  @override
  String get pinMessage => 'Gozhdoni mesazhin';

  @override
  String welcomeToRoom(String roomName) {
    return 'Mirë se vini në dhomën # $roomName!';
  }

  @override
  String get startConversation => 'Filloni bisedën.';

  @override
  String get typeToSearch => 'Shkruani për të kërkuar';

  @override
  String noResultsFor(String query) {
    return 'Nuk ka rezultate për \"$query\"';
  }

  @override
  String get changePassword => 'Ndrysho fjalëkalimin';

  @override
  String get oldPassword => 'Fjalëkalimi i vjetër';

  @override
  String get newPassword => 'Fjalëkalim i ri';

  @override
  String get passwordRequired => 'Kërkohet fjalëkalimi';

  @override
  String get incorrectPassword => 'Fjalëkalim i pasaktë';

  @override
  String get passwordUpdated => 'Fjalëkalimi u përditësua me sukses';

  @override
  String enterRoomPassword(String roomName) {
    return 'Fut fjalëkalimin për #$roomName';
  }

  @override
  String get textChannels => 'KANALET E TEKSTIT';

  @override
  String get createTextChannel => 'Krijo kanal teksti';

  @override
  String get textChannel => 'Kanali i tekstit';

  @override
  String get lockedChannel => 'Kanali i kyçur (i koduar)';

  @override
  String get editChannel => 'Redakto kanalin';

  @override
  String get channelDescription => 'Përshkrimi i kanalit';

  @override
  String get members => 'ANËTARËT';

  @override
  String get online => 'ONLINE';

  @override
  String get offline => 'Jashtë linje';

  @override
  String get owner => 'Pronari';

  @override
  String get admin => 'Admin';

  @override
  String slowModeDesc(int seconds) {
    return 'Anëtarët mund të dërgojnë mesazh çdo $seconds sekonda.';
  }

  @override
  String get channelCreated => 'Kanali u krijua me sukses';

  @override
  String get channelDeleted => 'Kanali u fshi';

  @override
  String get deleteChannelConfirm =>
      'Je i sigurt që dëshiron ta fshish këtë kanal? Nuk mund të zhbëhet.';

  @override
  String get leaveChannelConfirm =>
      'Je i sigurt që dëshiron të largohesh nga ky kanal?';

  @override
  String get messagePinned => 'Mesazhi u gozhdua';

  @override
  String get messageUnpinned => 'Mesazhi u zhgozhdua';

  @override
  String get searchChannels => 'Kërko kanale';

  @override
  String get searchMembers => 'Kërko anëtarët';

  @override
  String get noMembers => 'Nuk u gjet asnjë anëtar';

  @override
  String get gallery => 'Galeria';

  @override
  String get copyText => 'Kopjoni tekstin';

  @override
  String get readingListCreated => 'Lista e leximit u krijua';

  @override
  String get readingListDeleted => 'Lista e leximit u fshi';

  @override
  String get addToReadingList => 'Shto në listën e leximit';

  @override
  String get createReadingList => 'Krijoni listën e leximit';

  @override
  String get publicList => 'Publike';

  @override
  String get privateList => 'Lista Private';

  @override
  String get emptyReadingList => 'Kjo listë leximi është bosh';

  @override
  String get join => 'Bashkohu';

  @override
  String get required => 'E detyrueshme';

  @override
  String get closeSearch => 'Mbyll \"Kërkimin\".';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Shikoni listën e leximit \'$listName\' që kam bërë në Codex! Përmban $listName histori të shkëlqyera.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Lista ime e leximit të Codex: $listName';
  }

  @override
  String get noReadingListsCreated => 'Nuk keni krijuar ende asnjë listë.';

  @override
  String get noPublicReadingLists => 'Nuk ka lista publike për këtë përdorues.';

  @override
  String get untitledCollection => 'Koleksion pa titull';

  @override
  String get shareList => 'Lista e Ndarjes';

  @override
  String get addMembers => 'Shto anëtarë';

  @override
  String get broadcastChannel => 'Kanali i transmetimit';

  @override
  String get broadcastRoom => 'Dhoma e transmetimit';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Vetëm administratorët mund të postojnë në këtë dhomë.';

  @override
  String get roomCapacity => 'Kapaciteti i dhomës';

  @override
  String get unlimited => 'E pakufizuar';

  @override
  String usersCount(int count) {
    return '$count Përdoruesit';
  }

  @override
  String get roomFull => 'Dhoma plot';

  @override
  String get joinRoom => 'Bashkohu në dhomë';

  @override
  String chapterAge(String age) {
    return 'Kapitulli $age';
  }

  @override
  String get synopsis => 'Përmbledhje';

  @override
  String get nextBook => 'Libri tjetër';

  @override
  String get currentlyReading => 'Aktualisht duke lexuar';

  @override
  String get editorsChoiceAction => 'Zgjedhja e redaktorit';

  @override
  String matchScore(int score) {
    return '%$score Ndeshje';
  }

  @override
  String get nearby => 'Aty pranë';

  @override
  String get editMatchProfile => 'Redakto profilin e ndeshjes';

  @override
  String get photosMax5 => 'Fotografitë (maksimumi 6)';

  @override
  String get booksReadCount => 'Librat e lexuar';

  @override
  String get favoriteBook => 'Libri i preferuar';

  @override
  String get top10Books => 'Librat e preferuar';

  @override
  String get bookLabel => 'Libër';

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
  String get publishedANewStory => 'publikoi një histori të re';

  @override
  String get publishedANewChapter => 'botoi një kapitull të ri';

  @override
  String get codexChatTitle => 'Bisedoni me Codex';

  @override
  String get codexChatSubtitle => 'Bisedoni me personazhet';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Përgatitja e Kodikut...';

  @override
  String get codexActivate => 'Aktivizoni Codex';

  @override
  String get codexLoadingInfo =>
      'Shkarkimi i motorit Codex (~2,5 GB). Ky është një proces një herë për përdorim plotësisht jashtë linje.';

  @override
  String get codexFirstTimeInfo =>
      'Për të biseduar me këtë personazh, më duhet të shkarkoj motorin Codex në telefonin tuaj (~2,5 GB). Pasi të shkarkohet, funksionon 100% jashtë linje.';

  @override
  String get stopDownload => 'Ndalo shkarkimin';

  @override
  String get codexOfflineSupport => 'Nuk kërkohet internet pas shkarkimit';

  @override
  String get poweredByCodex => 'Mundësuar nga Codex';

  @override
  String get aboutCodex => 'Rreth Codex';

  @override
  String get codexDescription =>
      'Codex është një motor pronësor i AI i zhvilluar posaçërisht për Codex Story. I gjithë përpunimi ndodh direkt në pajisjen tuaj.';

  @override
  String get codexLabelEngine => '🚀 Motor';

  @override
  String get codexLabelPrivacy => '🔒 Privatësia';

  @override
  String get codexLabelInternet => '🌐 Internet';

  @override
  String get codexLabelChat => '💬 Bisedë';

  @override
  String get codexStatusUnlimitedChat => 'Mesazhe të pakufizuara';

  @override
  String get codexStatusPrivacyInfo =>
      'Të dhënat nuk largohen kurrë nga pajisja';

  @override
  String get codexStatusNoInternet => 'Nuk kërkohet (Plotësisht jashtë linje)';

  @override
  String get codexStatusCheckingDevice => 'Po kontrollon pajisjen...';

  @override
  String get codexStatusCheckingModel => 'Po kontrollon skedarin e modelit...';

  @override
  String get codexStatusLoadingContext =>
      'Po ngarkon kapitujt dhe kontekstin e personazheve...';

  @override
  String get codexStatusStartingSession => 'Nis sesioni i personazheve...';

  @override
  String get codexToChatWith => 'për të biseduar me';

  @override
  String codexChatHint(String characterName) {
    return 'Flisni me $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'Skedari i modelit nuk u gjet. Ju lutemi shkarkoni fillimisht.';

  @override
  String get storyWorldTitle => 'Bota e tregimit';

  @override
  String get charactersTab => 'Personazhet';

  @override
  String get glossaryTab => 'Fjalorth';

  @override
  String get timelineTab => 'Afati kohor';

  @override
  String get factionsTab => 'Fraksionet';

  @override
  String get worldMapTab => 'Harta e Botës';

  @override
  String get relationMapTab => 'Harta e marrëdhënieve';

  @override
  String get factionName => 'Emri i fraksionit';

  @override
  String get factionMotto => 'Motoja';

  @override
  String get factionMottoHint => 'Shembull: Uniteti është forcë...';

  @override
  String get factionDescription => 'Përshkrimi';

  @override
  String get factionColor => 'Ngjyra';

  @override
  String get factionMembers => 'Anëtarët';

  @override
  String get addFaction => 'Shto fraksion';

  @override
  String get editFaction => 'Redakto fraksionin';

  @override
  String get noFactionsYet => 'Asnjë fraksion i shtuar ende.';

  @override
  String get selectMembers => 'Zgjidhni Anëtarët';

  @override
  String memberCount(int count) {
    return '$count Anëtarët';
  }

  @override
  String get addRelation => 'Shto relacion';

  @override
  String get editRelation => 'Edit Relation';

  @override
  String get relationType => 'Lloji';

  @override
  String get relationRomantic => '❤️ Romantike';

  @override
  String get relationEnemy => '⚔️ Armik';

  @override
  String get relationFamily => '👨‍👩‍👧 Familje';

  @override
  String get relationAlly => '🤝 Aleat';

  @override
  String get relationRival => '🔥 Rival';

  @override
  String get relationMentor => '🎓 Mentor';

  @override
  String get relationBetrayal => '💔 Tradhti';

  @override
  String get relationServant => '🛡️ Shërbëtor';

  @override
  String get relationPolitical => '🏛️ Politik';

  @override
  String get relationMysterious => '❓ Misterioze';

  @override
  String get relationDescription => 'Përshkrimi';

  @override
  String get relationStrength => 'Forca e Marrëdhënies';

  @override
  String get relationDirection => 'Drejtimi';

  @override
  String get oneWay => 'Një Rrugë';

  @override
  String get twoWay => 'Dy drejtime';

  @override
  String get showAll => 'Të gjitha';

  @override
  String get connections => 'lidhjet';

  @override
  String get noRelationsYet => 'Nuk është shtuar ende asnjë lidhje karakteri.';

  @override
  String get selectCharacter => 'Zgjidhni Karakterin';

  @override
  String get fromCharacter => 'Nga';

  @override
  String get toCharacter => 'te';

  @override
  String get characterStatus => 'Statusi';

  @override
  String get statusAlive => 'I gjallë';

  @override
  String get statusDead => 'I vdekur';

  @override
  String get statusMissing => 'Mungon';

  @override
  String get statusUnknown => 'E panjohur';

  @override
  String get firstAppearance => 'Paraqitja e parë';

  @override
  String get firstAppearanceHint => 'Shembull: Kapitulli 3';

  @override
  String get personalityTraits => 'Tiparet e personalitetit';

  @override
  String get addTrait => 'Shto tipar';

  @override
  String get traitName => 'Emër tipar';

  @override
  String get traitNameHint => 'P.sh.: Guximi';

  @override
  String get traitValue => 'Vlera (1-10)';

  @override
  String get characterGallery => 'Galeria e Personazheve';

  @override
  String get addImage => 'Shto imazh';

  @override
  String get characterProfile => 'Profili i personazhit';

  @override
  String get worldMap => 'Harta e Botës';

  @override
  String get uploadMap => 'Ngarko hartën';

  @override
  String get addPin => 'Shto pin';

  @override
  String get editPin => 'Redakto PIN';

  @override
  String get pinTitle => 'Emri i vendndodhjes';

  @override
  String get pinDescription => 'Përshkrimi i vendndodhjes';

  @override
  String get noPinsYet => 'Asnjë kunja nuk është shtuar ende.';

  @override
  String get noMapYet => 'Asnjë hartë e botës nuk është ngarkuar ende.';

  @override
  String get tapToAddPin => 'Prekni në hartë për të shtuar një kunj';

  @override
  String get authorControls => 'Kontrollet e autorit';

  @override
  String get visibilitySettings => 'Cilësimet e dukshmërisë';

  @override
  String get hideItem => 'Fshih';

  @override
  String get showItem => 'Shfaq';

  @override
  String get spoilerProtection => 'Mbrojtje spoiler';

  @override
  String get visibleAfterChapter => 'E dukshme pas kapitullit';

  @override
  String get worldStats => 'Statistikat Botërore';

  @override
  String get hiddenItems => 'Artikuj të Fshehur';

  @override
  String get visibleItems => 'Artikuj të dukshëm';

  @override
  String get exploreWorld => 'Eksploroni botën';

  @override
  String get worldBuilding => 'Ndërtesa Botërore';

  @override
  String get noContentYet => 'Nuk është shtuar ende asnjë përmbajtje.';

  @override
  String get writeToCreateStory => 'Shkruani për të krijuar një histori';

  @override
  String get recordToCreateStory => 'Regjistroni për të krijuar një histori';

  @override
  String get voiceNoteManagementDesc =>
      'Tregimit tuaj i është bashkangjitur një shënim zanor. Çfarë do të dëshironit të bënit?';

  @override
  String get draftAutoLoaded => 'Drafti u ngarkua automatikisht';

  @override
  String get draftFound => 'Drafti i gjetur';

  @override
  String get draftRestoreQuestion =>
      'Ju keni një draft të paruajtur. Dëshiron ta ngarkosh?';

  @override
  String get noDelete => 'Jo, Fshije';

  @override
  String get yesLoad => 'Po, Ngarko';

  @override
  String get selectHint => 'Zgjidh...';

  @override
  String get currentMembers => 'Anëtarët aktualë';

  @override
  String get charactersCount => 'numëroni Personazhet';

  @override
  String get wordCountLabel => 'numëroni Fjalët';

  @override
  String get overview => 'Vështrim i përgjithshëm';

  @override
  String get analytics => 'Analiza';

  @override
  String get quickLook => 'Shikim i Shpejtë';

  @override
  String get likesNoun => 'Pëlqimet';

  @override
  String get commentsNoun => 'Komentet';

  @override
  String get libraryNoun => 'Biblioteka';

  @override
  String get authorNoteTab => 'Shënim i autorit';

  @override
  String get storyTip => 'Këshillë për tregimin';

  @override
  String get dashboardAuthorNoteDesc =>
      'Sigurohuni që imazhi juaj i kopertinës të jetë me cilësi të lartë. Lexuesit klikojnë në kopertina tërheqëse 40% më shumë.';

  @override
  String get formatInteractive => 'Histori interaktive';

  @override
  String get formatStandard => 'Standard';

  @override
  String get interactiveStoryDesc =>
      'Krijoni një trillim ndërveprues me shtigje degëzimi dhe përfundime të ndryshme bazuar në zgjedhjet e lexuesit.';

  @override
  String get standardStoryDesc =>
      'Përvoja tradicionale e leximit linear e shkruar kapitull pas kapitulli.';

  @override
  String get nodes => 'Nyjet';

  @override
  String get roadmap => 'Udhërrëfyes';

  @override
  String get howToWriteInteractive => 'Si të shkruani një histori interaktive?';

  @override
  String get howToWriteStep1Title => 'Krijo nyjen e fillimit';

  @override
  String get howToWriteStep1Desc =>
      'Nyja e parë që shtoni bëhet pika hyrëse e tregimit.';

  @override
  String get howToWriteStep2Title => 'Shkruaj një tekst tregimi';

  @override
  String get howToWriteStep2Desc =>
      'Shkruani paragrafët që lexuesi do të shohë brenda nyjës.';

  @override
  String get howToWriteStep3Title => 'Shtoni opsionet e vendimit';

  @override
  String get howToWriteStep3Desc =>
      'Shtoni butona si \'Shko majtas\', \'Shko djathtas\' për lexuesin.';

  @override
  String get howToWriteStep4Title => 'Lidhni nyjet së bashku';

  @override
  String get howToWriteStep4Desc =>
      'Zgjidhni se në cilën nyje çon secili vendim.';

  @override
  String get howToWriteStep5Title => 'Vendosni pikat e fundit';

  @override
  String get howToWriteStep5Desc =>
      'Shënoni nyjet ku historia përfundon si \'Pika e Fundit\'.';

  @override
  String get gotItClose => 'E kuptova, mbylle';

  @override
  String get totalNodes => 'Nyjet totale';

  @override
  String get endPoints => 'Pikat e Fundit';

  @override
  String get noChoiceNodes => 'Nuk ka Zgjedhje';

  @override
  String get unlinkedOptions => 'E shkëputur';

  @override
  String get fullyLinked => 'Plotësisht i lidhur';

  @override
  String get missingLink => 'Mungon Lidhja';

  @override
  String get noOptions => 'Nuk ka opsione';

  @override
  String get endNode => 'Nyja fundore';

  @override
  String get unlinked => 'E shkëputur';

  @override
  String get notSet => 'Nuk është caktuar';

  @override
  String nodeOptions(int count) {
    return 'Opsionet: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Jeni i sigurt që dëshironi të fshini këtë nyje dhe opsionet e lidhura me të?';

  @override
  String get treeStartNode => 'Nyja e fillimit';

  @override
  String get treeNormalNode => 'Nyja e rregullt';

  @override
  String get treeEndNode => 'Nyja fundore';

  @override
  String get treeWarning => 'Mungon/Gabim';

  @override
  String routeTo(String target) {
    return 'Objektivi: $target';
  }

  @override
  String get nodeEditor => 'Redaktori i nyjeve';

  @override
  String get addNode => 'Shto nyje të re';

  @override
  String get editNode => 'Redakto Nyjen';

  @override
  String get nodeTitle => 'Titulli i nyjës';

  @override
  String get nodeContent => 'Përmbajtja e tregimit';

  @override
  String get nodeTitleHint => 'P.sh.: Pylli i errët';

  @override
  String get nodeContentHint =>
      'Çfarë ndodh në këtë pjesë të tregimit? Përshkruani skenën...';

  @override
  String get nodeIsEnd => 'A është kjo një pikë FUNDIT?';

  @override
  String get nodeIsEndDesc =>
      'Nëse zgjidhet, nuk jepet asnjë opsion dhe historia përfundon këtu.';

  @override
  String get options => 'Opsionet';

  @override
  String get addOption => 'Shto opsion';

  @override
  String get optionTextHint => 'P.sh.: Shkoni më thellë në pyll';

  @override
  String get targetNodeNotSet => 'Nyja e synuar nuk është vendosur';

  @override
  String targetNodeSet(String target) {
    return 'Objektivi: $target';
  }

  @override
  String get selectTargetNode => 'Zgjidhni Nyjen e synuar';

  @override
  String get nodeStartStart => 'Fillo nga e para';

  @override
  String nodeTransitions(int count) {
    return 'Hapi $count';
  }

  @override
  String get decisionRequired => 'Vendimi i kërkuar:';

  @override
  String get noOptionForReader =>
      'Nuk ka opsione të shtuara për lexuesin këtu.';

  @override
  String get optionNotLinked =>
      'Ky opsion nuk është ende i lidhur me asnjë nyje!';

  @override
  String get storyEnd => 'FUNDIT';

  @override
  String storyEndSteps(int count) {
    return 'E arrite këtë me $count hapa!';
  }

  @override
  String get storyEndChoices => 'Zgjedhjet tuaja ju çuan në këtë përfundim.';

  @override
  String get playAgainDiff => 'Luaj përsëri me zgjedhje të ndryshme';

  @override
  String get badgeInteractive => 'INTERAKTIV';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'AUDIOLIBER';

  @override
  String get likeLoginRequired => 'Duhet të identifikohesh për të pëlqyer.';

  @override
  String get giftLoginRequired =>
      'Ju duhet të identifikoheni për të dërguar një dhuratë.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Monedhat i dërgohen autorit! Faleminderit 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Dërgimi i dhuratës dështoi: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Ndodhi një gabim: $error';
  }

  @override
  String get targetNodeNotFound => 'Nyja e synuar nuk u gjet.';

  @override
  String get noDataFound => 'Nuk u gjetën të dhëna.';

  @override
  String get goBack => 'Kthehu prapa';

  @override
  String welcomeUser(String name) {
    return 'Mirësevini, $name';
  }

  @override
  String get writeJourneyReady =>
      'Çfarë mund të bëni sot në rrugëtimin tuaj të autorësisë?';

  @override
  String get coAuthors => 'Bashkautorë';

  @override
  String get addCoAuthor => 'Shtoni';

  @override
  String get noCoAuthorsYet => 'Nuk ka ende bashkëautorë.';

  @override
  String get searchUserHint => 'Kërko me emrin e përdoruesit...';

  @override
  String get coAuthorInviteTitle => 'Ftesa e Bashkautorit';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName ju shtoi si bashkautor në tregimin \'$senderName\'!';
  }

  @override
  String get unnamedStory => 'Histori pa emër';

  @override
  String get anonymousWriter => 'Një shkrimtar';

  @override
  String currentlyEditing(String name) {
    return 'Aktualisht redaktimi: $name';
  }

  @override
  String get unnamedCoAuthor => 'Bashkëautor';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Ne rekomandojmë të lini të paktën 3 kapituj falas për Codex Originals. Nëse lexuesit kënaqen me kapitujt e parë, ata do të duan të blejnë pjesën tjetër të tregimit.';

  @override
  String get swipeUpForNextCody => 'Rrëshqitni lart për Cody\'s tjetër';

  @override
  String get featuresSection => 'TIPARET';

  @override
  String get codexWrapped => 'Kodiku i mbështjellë';

  @override
  String get codexWrappedDesc => 'Përmbledhja juaj e leximit vjetor';

  @override
  String get readingChallenges => 'Sfidat e leximit';

  @override
  String get readingChallengesDesc => 'Vendosni qëllimet tuaja të leximit';

  @override
  String get writingStreak => 'Rrjedha e të shkruarit';

  @override
  String get writingStreakDesc =>
      'Ndiqni zakonin tuaj të përditshëm të të shkruarit';

  @override
  String get bookClubs => 'Klubet e librit';

  @override
  String get bookClubsDesc => 'Lexoni dhe diskutoni së bashku';

  @override
  String get writingMarathon => 'Maratona e të shkruarit';

  @override
  String get writingMarathonDesc => 'Ngjarjet e stilit NaNoWriMo';

  @override
  String get wrappedLoading => 'Duke përmbledhur vitin tuaj...';

  @override
  String get wrappedNoData => 'Nuk ka ende të dhëna të mjaftueshme';

  @override
  String get wrappedNoDataDesc =>
      'Vazhdoni të lexoni dhe shkruani për të zhbllokuar Codex Wrapped!';

  @override
  String get wrappedSwipe => 'Rrëshqitni';

  @override
  String wrappedYourYear(int year) {
    return '$year Ishte viti juaj!';
  }

  @override
  String get wrappedStoriesRead => 'tregime të lexuara';

  @override
  String get wrappedTopGenre => 'Top Zhanri';

  @override
  String get wrappedTopGenreDesc => 'Zhanri që ju ka rrëmbyer zemrën';

  @override
  String get wrappedReadingTime => 'Koha totale e leximit';

  @override
  String get wrappedReadingTimeDesc =>
      'orë të shpenzuara duke u zhytur në histori';

  @override
  String get wrappedWordsRead => 'Maratona e fjalëve';

  @override
  String get wrappedWordsReadDesc => 'fjalët e lexuara';

  @override
  String get wrappedWriterSoul => 'Shpirti i Shkrimtarit';

  @override
  String get wrappedWriterSoulDesc => 'fjalët e shkruara';

  @override
  String wrappedPercentile(int percentile) {
    return 'Ju jeni në krye $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Ndër lexuesit e Codex';

  @override
  String get wrappedLongestStreak => 'Rrjedha më e gjatë';

  @override
  String get wrappedLongestStreakDesc =>
      'ditë të njëpasnjëshme shkrimi - fantastike!';

  @override
  String get quizTitle => 'Cili personazh jeni ju?';

  @override
  String get quizDesc => 'Merrni kuizin e personalitetit!';

  @override
  String get quizYouAre => 'Ju jeni...';

  @override
  String quizShareText(String name) {
    return 'Kam $name! Cili personazh jeni ju? #Kodiku';
  }

  @override
  String get quizChatBtn => 'Biseda';

  @override
  String get quoteStudioTitle => 'Karta e kuotave';

  @override
  String get quoteStudioShareBtn => 'Shpërndaje';

  @override
  String get quoteCardTitle => 'Karta e kuotave';

  @override
  String get quoteShare => 'Shpërndaje';

  @override
  String get challengesTitle => 'Sfidat e leximit';

  @override
  String get challengesEmpty => 'Nuk ka objektiva të vendosur ende';

  @override
  String get challengesEmptyDesc =>
      'Vendosni objektiva të leximit për të rritur motivimin tuaj!';

  @override
  String get challengesAddGoal => 'Shto objektiv';

  @override
  String get challengesPickGoal => 'Zgjidh një qëllim';

  @override
  String get challengesSetTarget => 'Vendosni objektivin tuaj';

  @override
  String challengesGoalSet(int target) {
    return 'Objektivi i caktuar: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Qëllimi i leximit';
  }

  @override
  String get challengeGenreExplorer => 'Eksploruesi i zhanrit';

  @override
  String get challengeNewAuthors => 'Zbulimi i autorit të ri';

  @override
  String get challengeReadingMarathon => 'Maratona e Leximit';

  @override
  String get challengeChapterHunter => 'Kapitulli Hunter';

  @override
  String get streakTitle => 'Rrjedha e të shkruarit';

  @override
  String get streakDaysInRow => 'ditë me radhë';

  @override
  String streakLongest(int days) {
    return 'Më e gjata: $days ditë';
  }

  @override
  String get streakCalendar => 'Shkrimi i kalendarit';

  @override
  String get streakDailyGoal => 'Qëllimi ditor';

  @override
  String get streakRecordStreak => 'Rrjeti rekord';

  @override
  String get streakFreezing => 'Rrija po ngrin!';

  @override
  String get streakFreezingDesc =>
      'Nuk ke shkruar sot. Shpëtoni brezin tuaj për 10 monedha!';

  @override
  String get streakRescue => 'Shpëtim';

  @override
  String get streakRescued => 'Rri i shpëtuar! 🔥';

  @override
  String get streakNotEnoughCoins => 'Nuk mjaftojnë monedha';

  @override
  String get streakLessLabel => 'Më pak';

  @override
  String get streakMoreLabel => 'Më shumë';

  @override
  String get streakWords => 'Fjalët';

  @override
  String get bookClubTitle => 'Klubet e librit';

  @override
  String get bookClubDiscover => 'Zbuloni';

  @override
  String get bookClubMine => 'Klubet e mia';

  @override
  String get bookClubCreate => 'Krijo klub';

  @override
  String get bookClubJoin => 'Bashkohu';

  @override
  String get bookClubJoined => 'U bashkua me klubin! 🎉';

  @override
  String get bookClubCreated => 'Klubi u krijua! 🎉';

  @override
  String get bookClubNoClubs => 'Ende nuk ka klube. Krijo të parën!';

  @override
  String get bookClubNoJoined => 'Ju nuk jeni bashkuar ende në asnjë klub';

  @override
  String get bookClubName => 'Emri i klubit';

  @override
  String get bookClubDescription => 'Përshkrimi';

  @override
  String get bookClubStoryId => 'ID-ja e tregimit (opsionale)';

  @override
  String bookClubMembers(int count) {
    return '$count anëtarë';
  }

  @override
  String get liveReadingTitle => 'Leximi i drejtpërdrejtë';

  @override
  String get liveLabel => 'LIVE';

  @override
  String get liveListeners => 'dëgjuesit';

  @override
  String get liveYouAreReading => 'Ju jeni duke lexuar';

  @override
  String get liveYouAreListening => 'Duke dëgjuar';

  @override
  String get liveReading => 'Ju jeni duke lexuar';

  @override
  String get liveListening => 'Duke dëgjuar';

  @override
  String get liveWriteMsg => 'Shkruaj nje mesazh...';

  @override
  String get liveChatHint => 'Shkruani një mesazh...';

  @override
  String get liveSessionEnded => 'Seanca përfundoi';

  @override
  String get betaReaderTitle => 'Zgjidhni Beta Readers';

  @override
  String get betaReaderInfo =>
      'Lexuesit e përzgjedhur mund të lexojnë dhe komentojnë kapitullin përpara se të publikohet. Mund të zgjidhni deri në 5 persona.';

  @override
  String betaReaderSend(int count) {
    return 'Dërgo ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Dërguar te $count lexuesit beta! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Nuk u gjetën ndjekës';

  @override
  String get betaInviteTitle => '📝 Ftesë për leximin Beta';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Jeni ftuar të lexoni \"$storyTitle\" — $storyTitle përpara se të publikohet!';
  }

  @override
  String get marathonTitle => 'Maratona e të shkruarit';

  @override
  String get marathonStyle => 'Stili NaNoWriMo';

  @override
  String get marathonActiveEvents => 'Ngjarje aktive';

  @override
  String get marathonLeaderboard => '🏆 Tabela e liderëve';

  @override
  String get marathonNoEvents => 'Nuk ka ngjarje aktive për momentin';

  @override
  String get marathonComingSoon => 'Maratona e madhe fillon në nëntor!';

  @override
  String get marathonJoin => 'Bashkohu';

  @override
  String marathonTargetWords(int target) {
    return 'Synimi: $target fjalë';
  }

  @override
  String get marathonJoined => 'Ju u bashkuat në maratonë! ✍️';

  @override
  String get marathonWords => 'fjalët';

  @override
  String marathonTarget(int count) {
    return 'Synimi: $count fjalë';
  }

  @override
  String marathonWordCount(int count) {
    return '$count fjalë';
  }

  @override
  String get giftChapterTitle => '🎁 Dhuratë episodi!';

  @override
  String get giftChapterPrice => 'Për 5 monedha';

  @override
  String get giftSearchUser => 'Kërko përdorues...';

  @override
  String get giftSendBtn => 'Dërgo 🎁';

  @override
  String get giftNotEnoughCoins => 'Nuk mjaftojnë monedha';

  @override
  String get giftAlreadyOwned => 'Ky përdorues tashmë e zotëron këtë kapitull';

  @override
  String get giftNotifTitle => '🎁 Dhurata e kapitullit!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender ju dhuroi kapitullin \"$sender\"!';
  }

  @override
  String get audioComments => 'Komente audio';

  @override
  String get audioCommentsRecord => 'Regjistro';

  @override
  String get audioCommentsStop => 'Ndalo';

  @override
  String get audioCommentsEmpty =>
      'Nuk ka ende komente audio. Bëhu i pari! 🎙️';

  @override
  String get audioCommentAdded => 'Komenti audio u shtua!';

  @override
  String get spoilerLabel => '⚠️ Spoiler - Prekni për të zbuluar';

  @override
  String purchaseBuyAll(int price) {
    return 'Blini të gjitha ($price monedha)';
  }

  @override
  String get purchaseBuyAllDesc => 'Zhbllokoni të gjithë kapitujt menjëherë';

  @override
  String get purchaseBuyAllTitle => 'Blini të gjithë kapitujt';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Zhbllokoni të gjithë kapitujt për monedhat $price? (20% zbritje!)';
  }

  @override
  String get purchaseBuyBtn => 'BLEJ';

  @override
  String get purchaseSuccess => 'Të gjithë kapitujt u hapën! 🎉';

  @override
  String get pdfExportTitle => 'Shkarkoni si PDF';

  @override
  String get pdfExportDesc => 'Lexoni historinë jashtë linje';

  @override
  String get pdfGenerating => 'Po gjenerohet PDF...';

  @override
  String get pdfGenerateError => 'PDF nuk mund të gjenerohej';

  @override
  String get voiceMappingTitle => 'Harta e zërit';

  @override
  String get voiceMappingSave => 'Ruaj';

  @override
  String get voiceMappingInfo =>
      'Zgjidhni një zë të ndryshëm për çdo personazh. Gjatë leximit të TTS, dialogët do të lexohen me zërin e hartuar.';

  @override
  String get voiceMappingSaved => 'Hartat zanore u ruajtën! 🎙️';

  @override
  String get voiceMappingNarrator => 'Tregimtari';

  @override
  String get fanficLabel => 'Fan Fiction';

  @override
  String get fanficOriginalStory => 'Histori origjinale';

  @override
  String get fanficBadge => 'FAN FICTION';

  @override
  String get fanficCreateLabel => 'A është ky një trillim i fansave?';

  @override
  String get fanficSelectOriginal => 'Zgjidhni historinë origjinale';

  @override
  String get storyViews => 'Pamje';

  @override
  String get storyLikes => 'Pëlqimet';

  @override
  String get storyStatus => 'Statusi';

  @override
  String get storyCompleted => 'E përfunduar';

  @override
  String get storyOngoing => 'Në vazhdim';

  @override
  String get storyCopyright => 'E drejta e autorit';

  @override
  String get storyAllRightsReserved => 'Të gjitha të drejtat e rezervuara';

  @override
  String get storyTargetAudience => 'Audienca e synuar';

  @override
  String get storyGeneral => 'Gjeneral';

  @override
  String storyChapter(int num) {
    return 'Kapitulli $num';
  }

  @override
  String get settingsLibrary => 'Biblioteka';

  @override
  String get editorPicksManagement => 'Menaxhimi i zgjedhjeve të redaktorit';

  @override
  String get editorPicksAddList => 'Shto listë';

  @override
  String get editorPicksCreateNew => 'Krijo të Re';

  @override
  String get editorPicksShowOnHome => 'Shfaq në Shtëpi';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Kur kjo veçori është e çaktivizuar, zgjedhjet nuk do të shfaqen në faqen kryesore.';

  @override
  String get editorPicksNoneYet => 'Ende nuk ka zgjedhje të redaktorit';

  @override
  String get editorPicksGetStarted =>
      'Filloni me \"Shto listë\" ose \"Krijo të re\"';

  @override
  String get editorPicksUntitled => 'Pa titull';

  @override
  String get editorPicksUnknown => 'E panjohur';

  @override
  String editorPicksStoryCount(int count) {
    return '$count tregime';
  }

  @override
  String get editorPicksDeactivate => 'Çaktivizo';

  @override
  String get editorPicksActivate => 'Aktivizoni';

  @override
  String get editorPicksChangePriority => 'Ndrysho Prioritetin';

  @override
  String get editorPicksEdit => 'Redakto';

  @override
  String get editorPicksDeleteLabel => 'Fshije';

  @override
  String get editorPicksPriorityHint => 'Prioriteti (më i lartë = lartë)';

  @override
  String get editorPicksCancel => 'ANULON';

  @override
  String get editorPicksSave => 'RUAJ';

  @override
  String get editorPicksDeleteTitle => 'Fshi zgjedhjen';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" do të fshihet. je i sigurt?';
  }

  @override
  String get editorPicksDeleteButton => 'FSHIJE';

  @override
  String get editorPicksImportPublicLists => 'Importoni listat publike';

  @override
  String get editorPicksNoPublicLists =>
      'Nuk u gjet asnjë listë publike leximi';

  @override
  String get editorPicksUnnamed => 'Pa emër';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator tregime';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" u shtua në zgjedhjet e redaktorit!';
  }

  @override
  String get editorPicksDefaultCurator => 'Redaktorët e Kodikut';

  @override
  String get editorPicksNewPickTitle => 'Zgjedhja e redaktorit të ri';

  @override
  String get editorPicksTitleLabel => 'Titulli';

  @override
  String get editorPicksTitleHint => 'Për ditët me shi...';

  @override
  String get editorPicksCuratorLabel => 'Emri i redaktorit';

  @override
  String get editorPicksCoverUrlLabel => 'URL e kopertinës (opsionale)';

  @override
  String get editorPicksTagsLabel => 'Etiketat (të ndara me presje)';

  @override
  String get editorPicksTagsHint => 'romantike, aventurore';

  @override
  String get editorPicksCreateButton => 'KRIJONI';

  @override
  String get editorPicksCreatedSuccess => 'Zgjedhja e re u krijua!';

  @override
  String get editorPicksEditTitle => 'Redakto zgjedhjen';

  @override
  String get editorPicksCoverUrlShort => 'URL e kopertinës';

  @override
  String get editorPicksTagsShortLabel => 'Etiketat (presje)';

  @override
  String get editorPicksUpdateButton => 'PËRDITËSOJE';

  @override
  String get editorPicksSectionTitle => 'Zgjedhjet e redaktorit';

  @override
  String get storyDnaTitle => 'ADN-ja e historisë suaj';

  @override
  String get storyDnaSubtitle => 'Zakonet tuaja të leximit';

  @override
  String get writerStories => 'Tregime';

  @override
  String get writerReads => 'Lexon';

  @override
  String get writerFollowers => 'Ndjekësit';

  @override
  String get searchInStories => 'Kërkoni në histori...';

  @override
  String get collaboratorsTab => 'Bashkëpunëtorët';

  @override
  String get quickActions => 'Veprimet e shpejta';

  @override
  String get previewAction => 'Parapamje';

  @override
  String get finishAction => 'Përfundo';

  @override
  String get continueAction => 'Vazhdoni';

  @override
  String get mapTab => 'Harta';

  @override
  String get relationsTab => 'Marrëdhëniet';

  @override
  String get detailedAnalysis => 'Analizë e Detajuar';

  @override
  String get analyticsSubtitle =>
      'Zbuloni performancën dhe audiencën tuaj të tregimit.';

  @override
  String get editMetadata => 'Redakto të dhënat meta';

  @override
  String get markAsCompleted => 'Shënoni si të përfunduar';

  @override
  String get markAsOngoing => 'Shëno si në vazhdim';

  @override
  String get dangerZone => 'Zona e rrezikut';

  @override
  String get deleteStoryPermanently => 'Fshije historinë përgjithmonë';

  @override
  String get globalRanking => 'RANGIMI GLOBAL';

  @override
  String get newAudioChapterTitle => 'Kapitulli i ri audio';

  @override
  String get untitledStory => 'Pa titull';

  @override
  String get anAuthor => 'Një Autor';

  @override
  String get tapToContinue => 'Trokit për të vazhduar';

  @override
  String get deleteDraft => 'Fshi draftin';

  @override
  String get deleteDraftConfirm =>
      'Je i sigurt që dëshiron ta fshish përgjithmonë këtë draft?';

  @override
  String get deleteAction => 'Fshije';

  @override
  String get analysisTab => 'Analiza';

  @override
  String get notEnoughChaptersForAnalysis =>
      'Nuk ka kapituj të mjaftueshëm për analizë.';

  @override
  String get engagementScore => 'Rezultati i angazhimit';

  @override
  String get readingConsistency => 'Konsistenca e leximit';

  @override
  String get chapterTransitionRate => 'Norma e tranzicionit të kapitullit (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Menaxho abonimin';

  @override
  String get mySubscribers => 'Abonentët e mi';

  @override
  String get mySubscribersDesc => 'Shikoni abonentët tuaj';

  @override
  String get appearance => 'Pamja e jashtme';

  @override
  String get mySubscriptionsTitle => 'Abonimet e mia';

  @override
  String get webVersionBeta => 'VERSIONI WEB (BETA)';

  @override
  String get webServer => 'Web Server';

  @override
  String webServerRunning(String url) {
    return 'Vrapimi: $url';
  }

  @override
  String get webServerDesc =>
      'Shkruani historitë tuaja nga shfletuesi juaj i desktopit';

  @override
  String get addressCopied => 'Adresa u kopjua në kujtesën e fragmenteve!';

  @override
  String get webVersionTitle => 'Versioni Web Codex';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'Versioni i uebit i Codex është aktualisht në beta dhe në zhvillim aktiv. Ky funksion është ekskluzivisht i disponueshëm për autorët që përdorin aplikacionin.';

  @override
  String get whyWebVersion => 'Pse Web Version?';

  @override
  String get webFeature1 =>
      'Shkruani rehat në një ekran të madh — përdorni ekranin e gjerë dhe tastierën e plotë të desktopit tuaj për të shkruar historitë tuaja në mënyrë shumë më efikase.';

  @override
  String get webFeature2 =>
      'Sinkronizimi i menjëhershëm — gjithçka që shkruani në telefon ose në ueb shfaqet menjëherë në platformën tjetër.';

  @override
  String get webFeature3 =>
      'Përvoja profesionale e shkrimit — çoni përvojën tuaj të autorit në nivelin tjetër me një redaktues më të gjerë, shirit të avancuar veglash dhe ndërfaqe të përshtatur për desktop.';

  @override
  String get connectionInfo => 'Informacioni i lidhjes';

  @override
  String get connectionDesc =>
      'Hapni adresën e mësipërme në shfletuesin e kompjuterit tuaj. Telefoni dhe kompjuteri juaj duhet të jenë në të njëjtin rrjet Wi-Fi.';

  @override
  String get betaWarning =>
      'Disa veçori mund të kufizohen gjatë beta ose mund të ndodhin gabime të papritura. Ai mbështet 13 gjuhë të ndryshme, por mund të mungojnë përkthimet. Komentet tuaja janë shumë të vlefshme për ne.';

  @override
  String get okButton => 'OK';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeLight => 'Drita';

  @override
  String get themeDark => 'E errët';

  @override
  String get themeSystem => 'Sistemi';

  @override
  String get chooseTheme => 'Zgjidhni temën';

  @override
  String get followDeviceSetting => 'Ndiqni cilësimet e pajisjes';

  @override
  String get brightTheme => 'Tema e ndritshme';

  @override
  String get darkThemeDesc => 'Tema e errët';

  @override
  String get wrappedTotalReadTime => 'Koha totale e leximit';

  @override
  String get wrappedReadHoursDesc => 'orë të zhytura në histori';

  @override
  String get wrappedWordMarathon => 'Maratona e fjalëve';

  @override
  String get wrappedAuthorSoul => 'Shpirti i autorit';

  @override
  String get wrappedWordsWrittenDesc => 'fjalët e shkruara';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'krye $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Ndër lexuesit e Codex';

  @override
  String wrappedStreakDays(int days) {
    return '$days ditë';
  }

  @override
  String get wrappedStreakDesc => 'shkroi radhazi - e mahnitshme!';

  @override
  String get wrappedKeepExploring => 'Vazhdoni të eksploroni!';

  @override
  String get challengeYearlyBooksDesc => 'Sa tregime do të lexoni këtë vit?';

  @override
  String get challengeMonthlyGenres => 'Eksploruesi i zhanrit';

  @override
  String get challengeMonthlyGenresDesc =>
      'Lexoni histori në zhanre të ndryshme këtë muaj';

  @override
  String get challengeNewAuthorsDesc => 'Zbuloni autorë të rinj këtë vit';

  @override
  String get challengeReadingHours => 'Maratona e Leximit';

  @override
  String get challengeReadingHoursDesc => 'Sa orë do të lexoni këtë vit?';

  @override
  String get challengeChaptersRead => 'Kapitulli Hunter';

  @override
  String get challengeChaptersReadDesc =>
      'Sa kapituj do të përfundoni këtë vit?';

  @override
  String get challengeTypeTitle1 => 'Synimi vjetor i leximit';

  @override
  String get challengeTypeTitle2 => 'Eksploruesi i zhanrit';

  @override
  String get challengeTypeTitle3 => 'Zbulimi i autorit të ri';

  @override
  String get challengeTypeTitle4 => 'Maratona e Leximit';

  @override
  String get challengeTypeTitle5 => 'Kapitulli Hunter';

  @override
  String get challengeTypeDesc1 => 'lexoni tregime';

  @override
  String get challengeTypeDesc2 => 'zbuloni zhanre të ndryshme';

  @override
  String get challengeTypeDesc3 => 'zbuloni autorë të rinj';

  @override
  String get challengeTypeDesc4 => 'orë të lexuara';

  @override
  String get challengeTypeDesc5 => 'përfundoni kapitujt';

  @override
  String get bookClubNotStarted => 'Nuk ka filluar ende';

  @override
  String get bookClubDefaultName => 'Klubi i Librit';

  @override
  String get bookClubWeek1 => 'Java 1';

  @override
  String get challengeDefault => 'sfidë';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Po shkruan...';

  @override
  String get startChatConversation =>
      'Dërgoni mesazhin e parë për të filluar bisedën.';

  @override
  String get chatBubblePost => 'Posto';

  @override
  String get chatBubblePostNotFound => 'Postimi nuk u gjet';

  @override
  String get chatBubbleAnonymous => 'Anonim';

  @override
  String get chatBubbleStory => 'Histori';

  @override
  String get chatBubbleRead => 'Lexoni';

  @override
  String get errorLoadingContent => 'Gabim gjatë ngarkimit të përmbajtjes.';

  @override
  String get newLikeTitle => 'Like e re!';

  @override
  String chapterWithNumber(int number) {
    return 'Kapitulli $number';
  }

  @override
  String get nextChapter => 'KAPITULLI TJETËR';

  @override
  String get prevChapter => 'KAPITULLI I PARAQITUR';

  @override
  String get shareSelectedText => 'Ndani tekstin e zgjedhur';

  @override
  String get selectTextFirst => 'Së pari zgjidhni tekstin';

  @override
  String get shareAsDiscussionDescription => 'Ndani si postim në diskutime';

  @override
  String get shareStoryToFriendDescription => 'Dërgo historinë si mesazh';

  @override
  String get selectTextToShare => 'Zgjidhni tekstin për të ndarë';

  @override
  String get autoArrange => 'Rregullo automatikisht';

  @override
  String get factionPowerInfluence => 'Vlerat e fuqisë dhe ndikimit';

  @override
  String get factionPower => 'Fuqia';

  @override
  String get factionInfluence => 'Ndikimi';

  @override
  String get factionLeader => 'Kryetari i fraksionit';

  @override
  String get factionLeaderRole => 'Udhëheqës';

  @override
  String get factionNoLeaderSelected => 'Asnjë udhëheqës i zgjedhur';

  @override
  String get factionNoLeader => 'Asnjë Udhëheqës';

  @override
  String get factionNoMembers => 'Në këtë fraksion ende nuk ka anëtarë.';

  @override
  String factionPowerPercent(String value) {
    return 'Fuqia e fraksionit: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Ndikimi: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Udhëheqësi: $name';
  }

  @override
  String get factionPowerLabel => 'Fuqia';

  @override
  String get factionInfluenceLabel => 'Ndikimi';

  @override
  String get timelineDateLabel => 'Data / Ora';

  @override
  String get mapLoadError => 'Harta nuk mund të ngarkohej (CORS / Rrjeti)';

  @override
  String get mapCartographyPanel => 'PANELI HARTOGRAFIK';

  @override
  String get mapAllLocations => 'Të gjitha vendndodhjet';

  @override
  String get mapNoLocationsFound => 'Nuk u gjetën vendndodhje.';

  @override
  String get mapPinLocationType => 'Lloji i vendndodhjes';

  @override
  String get mapPinDefault => 'Pika standarde';

  @override
  String get mapPinCastle => 'Kalaja / Kalaja';

  @override
  String get mapPinCity => 'Qyteti / Vendbanim';

  @override
  String get mapPinForest => 'Pyll / Rajoni';

  @override
  String get mapPinDungeon => 'Birucë / Bodrum';

  @override
  String get mapPinTemple => 'Tempulli / Zona e Shenjtë';

  @override
  String get relationTreeView => 'Pema familjare';

  @override
  String get relationNetworkView => 'Rrjeti i marrëdhënieve';

  @override
  String generationLevel(int level) {
    return 'Gjenerata $level';
  }

  @override
  String get spouse => 'Bashkëshorti';

  @override
  String get siblings => 'vëllezërit e motrat';

  @override
  String get descendants => 'Pasardhësit';

  @override
  String get ancestors => 'Paraardhësit';

  @override
  String get familyTreeTab => 'Pema familjare';

  @override
  String get moreFamilyTrees => 'Më shumë';

  @override
  String get createFamilyTree => 'Krijoni Pemën Familjare';

  @override
  String get familyTreeName => 'Emri i familjes';

  @override
  String get familyTreeNameHint => 'p.sh. Familja Crawley';

  @override
  String get addFamilyMember => 'Shto Anëtar';

  @override
  String get editFamilyMember => 'Redakto Anëtar';

  @override
  String get memberName => 'Emri';

  @override
  String get memberNameHint => 'Shkruani emrin e personit';

  @override
  String get relatedTo => 'Lidhur me';

  @override
  String get relationLabelTitle => 'Marrëdhënia';

  @override
  String get relationLabelHint => 'p.sh. Djali, vajza, bashkëshorti, nipi...';

  @override
  String get familyFounder => 'Themeluesi i Familjes';

  @override
  String get noFamilyTreesYet => 'Nuk është krijuar ende asnjë pemë familjare.';

  @override
  String get noMembersYet =>
      'Ende nuk ka anëtarë në këtë pemë.\nFilloni duke shtuar themeluesin.';

  @override
  String get deleteFamilyTree => 'Fshi Pemën Familjare';

  @override
  String get deleteMember => 'Fshi Anëtarin';

  @override
  String get familyTreeDeleteConfirm =>
      'Jeni i sigurt që dëshironi të fshini këtë pemë familjare dhe të gjithë anëtarët e saj?';

  @override
  String get memberDeleteConfirm =>
      'Jeni i sigurt që dëshironi ta fshini këtë anëtar?';

  @override
  String get familyTreeCreated => 'Krijohet pema familjare.';

  @override
  String get selectNone => 'Asnjë (Paraardhësi rrënjësor)';

  @override
  String get founderLabel => 'Themelues';

  @override
  String get swipeUpDiscover => 'Rrëshqitni lart për ta zbuluar';

  @override
  String get postSaved => 'Postimi u ruajt!';

  @override
  String get postUnsaved => 'Postimi u hoq nga i ruajtur.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Rrëshqitjet ditore majtas: $count';
  }

  @override
  String get matchEveryone => 'Të gjithë';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Interesi i përbashkët: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Fiction Shije e përbashkët ✍️';

  @override
  String get authorCompatibility => 'Përputhshmëria e autorit ✨';

  @override
  String get itsAMatch => 'ESHTE NJE NDESHJE! 🎉';

  @override
  String get icebreakerPrompt =>
      'Akullthyesi: Pyetini ata:\n\"Çfarë ju frymëzon më shumë kur shkruani?\" ✍️';

  @override
  String get addBook => 'Shto Libër';

  @override
  String get matchProfilePreviewReason => 'Pamja paraprake e profilit ✨';

  @override
  String get profileDefaultName => 'Emri';

  @override
  String get genrePsychology => 'Psikologjia';

  @override
  String get genrePersonalGrowth => 'Rritja Personale';

  @override
  String get focusModeTitle => 'Modaliteti i fokusimit (Pomodoro)';

  @override
  String get focusModeTooltip => 'Modaliteti i fokusimit (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Vendosni kohën tuaj të leximit dhe qëndroni të fokusuar. Do të fitoni 25 XP kur të mbarojë koha!';

  @override
  String get focusModeComplete =>
      'Ju keni përfunduar me sukses \"Modaliteti i fokusimit\"! Ju keni fituar 25 XP.';

  @override
  String get focusModeCongrats => 'urime!';

  @override
  String get focusModeClose => 'Mbylle';

  @override
  String get focusModePause => 'Ndalo';

  @override
  String get focusModeResume => 'Rezyme';

  @override
  String get focusModeStop => 'Ndalo';

  @override
  String get focusModeTestLabel => '10 sekonda (Modaliteti i testimit)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Min';
  }

  @override
  String get messagesTab => 'Mesazhet';

  @override
  String get newDiscussion => 'DISKUTIM I RI';

  @override
  String get filters => 'FILTRAT';

  @override
  String get allPosts => 'Të gjitha postimet';

  @override
  String get popularTopics => 'Temat popullore';

  @override
  String get myPosts => 'Postimet e mia';

  @override
  String get communityFeed => 'Furnizimi i komunitetit';

  @override
  String get searchDiscussionsHint => 'Kërko diskutime...';

  @override
  String get popupAnnouncements => 'Njoftimet kërcyese';

  @override
  String get popupAnnouncementsDesc =>
      'Menaxho dritaret kërcyese të njoftimeve të personalizuara që u shfaqen përdoruesve gjatë nisjes së aplikacionit dhe uebit.';

  @override
  String get newPopupAnnouncement => 'Njoftim i ri kërcyes';

  @override
  String get editPopupAnnouncement => 'Redaktoni Njoftimin';

  @override
  String get popupTitle => 'Titulli i Njoftimit';

  @override
  String get popupMessage => 'Mesazh Njoftimi';

  @override
  String get popupImageUrl => 'URL-ja e imazhit të banerit (opsionale)';

  @override
  String get popupButtonText => 'Teksti i butonit';

  @override
  String get popupActionUrl => 'Lidhja e veprimit (URL - Opsionale)';

  @override
  String get popupActiveDays => 'Kohëzgjatja e shfaqjes';

  @override
  String get popupPlatform => 'Platforma e synuar';

  @override
  String get popupAllPlatforms => 'Të gjitha platformat';

  @override
  String get popupOnlyMobile => 'Vetëm celular';

  @override
  String get popupOnlyWeb => 'Vetëm Web';

  @override
  String get popupPublishNow => 'Publiko Tani';

  @override
  String get popupAutoTranslateAll => 'Përkthe në të gjitha gjuhët';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Përkthyer me sukses automatikisht në 13 gjuhë! Kontrolloni skedat për të shqyrtuar.';

  @override
  String get popupPreview => 'Parapamje';

  @override
  String get popupPreviewMode =>
      'Modaliteti i shikimit paraprak (Testi i administratorit)';

  @override
  String get popupStatistics => 'Statistikat';

  @override
  String get popupViews => 'Pamje';

  @override
  String get popupClicks => 'Klikimet';

  @override
  String get popupCtr => 'Norma e klikimeve (CTR)';

  @override
  String get popupRemainingDays => 'Kohëzgjatja e mbetur';

  @override
  String get popupUnlimited => 'E pakufizuar / e pacaktuar';

  @override
  String get popupResetStats => 'Rivendos statistikat';

  @override
  String get popupDeleteConfirm =>
      'Jeni i sigurt që dëshironi ta fshini këtë njoftim?';

  @override
  String get popupResetStatsConfirm =>
      'Jeni i sigurt që dëshironi të rivendosni numëruesit statistikorë?';

  @override
  String get popupNoAnnouncements =>
      'Nuk është shtuar ende asnjë njoftim kërcyes.';

  @override
  String get popupInspectNow => 'Inspektoni Tani';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Për t\'u abonuar te autori dhe për të hyrë në përmbajtjen premium, ju lutemi përdorni aplikacionin celular Codex.';

  @override
  String get subscriptionRequiredNotice =>
      'Aplikacioni për abonim nuk është miratuar ose aktiv.';

  @override
  String get directMessages => 'Mesazhe direkte';

  @override
  String get selectChatToStart =>
      'Zgjidhni një bisedë nga lista për të filluar bisedën.';

  @override
  String get searchChats => 'Kërkoni bisedat ose përdoruesit...';

  @override
  String get typeYourMessage => 'Shkruani një mesazh...';

  @override
  String get onlineNow => 'Online';

  @override
  String get adminPortal => 'Portali Admin Codex';

  @override
  String get adminPortalSubtitle =>
      'Sistemi i plotë, qendra e menaxhimit të përmbajtjes dhe përdoruesit';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Fshi historinë';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Ai dërgon njoftime për lule emoji sipas gjuhës së pajisjes së përdoruesit.';

  @override
  String get profilBasariylaTamamlandi => 'Profili u përfundua me sukses!';

  @override
  String get yetkisizErisim => '⛔ QASJE E PAAUTORIZUAR';

  @override
  String get yeniHikayeBaslat => 'Filloni një histori të re';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Imazhi i madh që do të shfaqet në krye të profilit tuaj. Rekomandohet: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅Njoftimi u dërgua për numërimin e përdoruesve!';

  @override
  String get buHikayeYetiskinIcerik =>
      'Kjo histori përmban përmbajtje për të rritur.';

  @override
  String get gider => 'SHPENZIME';

  @override
  String get dugumKaydedildi => 'Nyja ruhet.';

  @override
  String get str1Bolum => '1 episod';

  @override
  String get yeniBolumYaz => 'Shkruani një kapitull të ri';

  @override
  String get hikayeYayinlansinMi => 'Të publikohet historia?';

  @override
  String get kanalBulunamadi => 'Kanali nuk u gjet.';

  @override
  String get str7Gun1Hafta => '7 ditë (1 javë)';

  @override
  String get hataNexterror => 'Gabim: tjetër.gabim';

  @override
  String get paraKazanmaSatinAlma =>
      'Fitimi i parave, blerjet dhe përgjegjësitë';

  @override
  String get istatistiklerSifirlandi => 'Statistikat janë rivendosur.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Ende nuk ka komente.\\nBëhu i pari që komenton!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Lëvizje inteligjente pa duar';

  @override
  String get bolumBasligiYazin => 'Shkruani një titull seksioni...';

  @override
  String get hikayeyiSil1 => 'FSHI Historinë';

  @override
  String get bosBolumEkle => 'Shto seksionin bosh';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Ju nuk mund të dërgoni dhurata në historinë tuaj!';

  @override
  String get ortalamaOkumaSuresi => 'KOHA MESATARA E LEXIMIT';

  @override
  String get kapakFotografiGuncellendi =>
      'Fotografia e kopertinës u përditësua!';

  @override
  String get buHikayeIcinHediye =>
      'Funksioni i dërgimit të dhuratave nuk është aktiv për këtë histori.';

  @override
  String get henuzTartismaBulunmuyor => 'Nuk ka ende diskutime.';

  @override
  String get girisYapmalisiniz => 'Ju duhet të identifikoheni.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Magjistari ka përgatitur aventurën tuaj!';

  @override
  String get magazaUrunIdSku => 'ID-ja e produktit të dyqanit (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'DËRGONI NJOFTIM PËR TË GJITHË PËRDORËSIT';

  @override
  String get bolumleriYonet => 'Menaxho seksionet';

  @override
  String get girisYapmanizGerekiyor => 'Ju duhet të identifikoheni';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Ndërsa shtoni nyje, harta rrugore do të krijohet automatikisht.';

  @override
  String get islemYapiliyor => 'Transaksioni në vazhdim...';

  @override
  String get ulkeDagilimi => '🌍 SHPËRNDARJE NË VEND';

  @override
  String get tarihformatdatedata => 'DATE: _formatDate(të dhënat[';

  @override
  String get metinKopyalandi => 'Teksti u kopjua';

  @override
  String get secenekI1Orn => 'Opsioni i + 1 (P.sh.: Lëviz majtas)';

  @override
  String get profilFotografi => 'Foto e profilit';

  @override
  String get sonGuncellenen => 'Përditësimi i fundit';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'Skedari audio është ngarkuar me sukses.';

  @override
  String get buyut => 'zmadhohet';

  @override
  String get hikayeBasariylaSilindi => 'Historia është fshirë me sukses.';

  @override
  String get henuzKullaniciDilVerisi =>
      'Nuk ka ende të dhëna për gjuhën e përdoruesit.';

  @override
  String get codexYoneticiKonsolu => 'Console Admin Codex';

  @override
  String get str30Gun1Ay => '30 ditë (1 muaj)';

  @override
  String get sesEsleme => 'Përputhja e zërit';

  @override
  String get pleaseSelectAChannel => 'Ju lutemi zgjidhni një imazh kanali';

  @override
  String get coinMiktari => 'SHUMIA E MONEDHAVE';

  @override
  String get siralamayiGuncelle => 'Përditëso renditjen';

  @override
  String get str2026CodexTumHaklari =>
      '© 2026 Codex. Të gjitha të drejtat e rezervuara.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Vota juaj është regjistruar me sukses! Fati i historisë po përcaktohet.';

  @override
  String get gelir => 'TË ARDHURAT';

  @override
  String get birMesajYazinGondermek =>
      'Shkruani një mesazh... (Enter për të dërguar, Shift+Enter për linjën e re)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Menaxhoni sigurinë e llogarisë tuaj dhe preferencat e përdoruesit.';

  @override
  String get profilFotografiGuncellendi =>
      'Fotografia e profilit u përditësua!';

  @override
  String get profiliGor => 'Shikoni Profilin';

  @override
  String get gelismisOzellikler => 'TIPARET E AVANCUARA';

  @override
  String get sekmeBulunamadi => 'Skeda nuk u gjet';

  @override
  String get appleGirisHatasiE => 'Gabim i hyrjes në Apple: e';

  @override
  String get profiliGoruntule => 'Shiko profilin';

  @override
  String get detayIcinTikla => 'Klikoni për detaje';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Aktivizoni/fikni veçoritë e AI për të gjithë përdoruesit.';

  @override
  String get str1BuradanBasla => '1. FILLO KËTU';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Jeni i sigurt që dëshironi të dilni nga llogaria juaj?';

  @override
  String get ornekAlintiEkle => '🎲 Shto një ofertë shembulli';

  @override
  String get str3Gun => '3 Dite';

  @override
  String get hikayeDallanmaHaritasi => 'Harta e degëzimit të tregimit';

  @override
  String get enCokOkunan10 => 'Top 10 tregimet më të lexuara';

  @override
  String get yazarVeyaKullaniciAra => 'Kërkoni për autor ose përdorues...';

  @override
  String get buyuMaceraOkulVe =>
      'Magji, aventurë, shkollë dhe universe zhytëse';

  @override
  String get ornCodex32Buyuk => 'Shembull: Përditësim i madh i Codex 3.2!';

  @override
  String get yeniBolumOlusturVe => 'Krijoni dhe montoni një ndarje të re';

  @override
  String get otomatikTaslakOlusturur => 'Krijon automatikisht drafte';

  @override
  String get yorumunuzuYazin => 'Shkruani komentin tuaj...';

  @override
  String get lutfenBirHikayeSecin => 'Ju lutemi zgjidhni një histori.';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'Publikoni si një histori me pagesë';

  @override
  String get degistir => 'Ndryshimi';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Dërguar njoftim për numërimin e përdoruesve në gjuhët[selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi =>
      'Nuk u gjet asnjë skedar për t\'u luajtur';

  @override
  String get yoneticiPaneliniAc => 'Hapni panelin e administratorit';

  @override
  String get siralama => 'Rregullimi';

  @override
  String get henuzMesajinizYok => 'Nuk ke ende mesazhe';

  @override
  String get str10801620Onerilir => 'Rekomandohet 1080×1620';

  @override
  String get okumaHizi => 'Shpejtësia e leximit';

  @override
  String get lutfenEnAzBir =>
      'Ju lutemi plotësoni titullin dhe tekstin e njoftimit në të paktën një gjuhë.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Lidhja e referimit (URL - E zakonshme për të gjitha gjuhët)';

  @override
  String get str14Gun2Hafta => '14 ditë (2 javë)';

  @override
  String get str10Bolum => '10 episode';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'Nuk ka ende të dhëna gjinore.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Rregullat e platformës, kushtet e përdorimit dhe politikat e privatësisë.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Avatar rrethor që do të shfaqet në tregimet dhe komentet tuaja.';

  @override
  String get sehirDagilimi => '🏙️ SHPËRNDARJE TË QYTETIT';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Dërgon njoftim për të gjithë përdoruesit.';

  @override
  String get tumHayaletVerileriSiler =>
      'Fshin të gjitha të dhënat fantazmë dhe sinkronizon numëruesit me të dhënat reale.';

  @override
  String get altin => 'Ari';

  @override
  String get enCokBegenilen => 'Më të pëlqyerit';

  @override
  String get magazaUrunId => 'ID-ja e PRODUKTIT DYQANI';

  @override
  String get enFazla2Secenek => 'Maksimumi 2 opsione';

  @override
  String get kisaBirAltNot =>
      'Mund të shtoni një fusnotë ose kontekst të shkurtër.';

  @override
  String get kapakResmiSec => 'Zgjidhni imazhin e kopertinës';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Teksti i njoftimit që do t\'u shfaqet përdoruesve...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Jeni i sigurt që dëshironi ta fshini këtë seksion? Ky veprim nuk mund të zhbëhet.';

  @override
  String get nasilYapilir => 'Si të?';

  @override
  String get dileOzelBildirim => 'NJOFTIM SPECIFIK PËR GJUHËN';

  @override
  String get fotografYuklenemediE => 'Ngarkimi i fotografisë dështoi: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Seksion i ri u krijua dhe u lidh: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Asnjë mesazh nuk është dërguar ende në kanal.';

  @override
  String get ozelBirArkaPlan =>
      'Ngarko një foto të personalizuar të sfondit ose personalizo gradientët e ngjyrave.';

  @override
  String get yeniDuyuru => 'NJOFTIM I RI';

  @override
  String get str90Gun3Ay => '90 ditë (3 muaj)';

  @override
  String get duyuruSilindi => 'Njoftimi është fshirë.';

  @override
  String get hataSnapshoterror => 'Gabim: fotografi.gabim';

  @override
  String get yorumGonderilemedi => 'Komenti nuk mund të dërgohej.';

  @override
  String get duyuruyuSil => 'Fshi Njoftimin';

  @override
  String get buHikayeyeIlkYorumu => 'Bëhu i pari që komenton këtë histori!';

  @override
  String get ilkBolumuYaz => 'Shkruani kapitullin e parë';

  @override
  String get gelismisDuzenleyici => 'Redaktues i avancuar';

  @override
  String get bildirimIcerigi => 'Përmbajtja e njoftimit';

  @override
  String get bolumBasligi => 'Titulli i seksionit...';

  @override
  String get buHikayeninTelifHaklari =>
      'Të drejtat e autorit të kësaj historie më përkasin mua.';

  @override
  String get coinMiktari1 => 'Sasia e monedhave';

  @override
  String get sesEslemeleriKaydedildi => 'Ndeshjet zanore të regjistruara!';

  @override
  String get str3YazarNotuAciklama =>
      '3. Shënimi / Përshkrimi i autorit (Opsionale)';

  @override
  String get kirpBaslangic => 'Fillimi i shkurtimit';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Fitoni para nga veprat tuaja, rrisni statusin tuaj të autorit dhe merrni pjesë në ngjarje.';

  @override
  String get enCokOkunan => 'Më të lexuarit';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Njoftimi pop-up shumëgjuhësh i publikuar me sukses!';

  @override
  String get sesliOkumaTts => 'Lexo me zë (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (monedhaSym)';

  @override
  String get onizleTest => 'Pamje paraprake (Test)';

  @override
  String get ceviriHatasiE => 'Gabim në përkthim: e';

  @override
  String get hataE => 'Gabim: e';

  @override
  String get sesDosyasiSecilirkenHata =>
      'Gabim në zgjedhjen e skedarit audio: e';

  @override
  String get konumAlinamadiE => 'Vendndodhja dështoi: e';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'Riparimet ruajnë të dhënat e sekuencës.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Dorëzuar me sukses për të gjithë përdoruesit.';

  @override
  String get anaSayfayaDon => 'Kthehu në faqen kryesore';

  @override
  String get yeniSohbetBaslat => 'Filloni një bisedë të re';

  @override
  String get satis => 'SHITJE';

  @override
  String get vazgec => 'Anulo';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Shkruani një fjali të mprehtë ose citim që do të tërheqë vëmendjen e lexuesve.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Përmirëso për një përvojë pa reklama, episode ekskluzive dhe më shumë.';

  @override
  String get koleksiyonAdi => 'Emri i koleksionit...';

  @override
  String get yeniYorum => 'Koment i ri';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Historia juaj do të bëhet e dukshme për lexuesit. Dëshironi të vazhdoni?';

  @override
  String get kucult => 'zvogëloni';

  @override
  String get sistemOnarildiResult => '✅ Sistemi i riparuar: rezultati[';

  @override
  String get topluSistemMesaji => 'Mesazh me shumicë të sistemit';

  @override
  String get str365Gun1Yil => '365 ditë (1 vit)';

  @override
  String get burasiHenuzBaglanmadi => 'Ky vend nuk është ende i lidhur!';

  @override
  String get dileOzelTopluBildirim => 'Njoftim masiv specifik për gjuhën';

  @override
  String get mesajIcerigi => 'Përmbajtja e mesazhit';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Episodet që mund të dëgjoni nga aktorët mjeshtër të zërit';

  @override
  String get ayarlarYakindaEklenecek => 'Cilësimet do të shtohen së shpejti';

  @override
  String get simdiYukselt => 'PËRDITËSI TANI';

  @override
  String get yorumBegenisi => 'Koment Pëlqime';

  @override
  String get oynatmaHatasiE => 'Gabim riprodhimi: e';

  @override
  String get gorselAfisUrlIstege =>
      'URL-ja e imazhit/bannerit (opsionale - e zakonshme)';

  @override
  String get hemenBaslayalim => 'Le të Fillojmë Tani!';

  @override
  String get gecersizGorselUrl => '⚠️ URL e pavlefshme e imazhit';

  @override
  String get ileri => 'Përpara';

  @override
  String get gumus => 'Argjendi';

  @override
  String get yazarlar => 'Autorët';

  @override
  String get siteyeDon => 'Kthehu tek faqja';

  @override
  String get destekYaniti => 'Përgjigja e mbështetjes';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'Ndani kuotat në furnizimin e zbulimeve';

  @override
  String get str1HikayeBaglantisiIstege => '1. Lidhja e tregimit (opsionale)';

  @override
  String get usernameStreakGunSeri => '@username • 🔥 streak day serial • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Rinovohet automatikisht çdo muaj';

  @override
  String get ornIncele => 'P.sh.: Rishikim';

  @override
  String get yetiskinIcerik18 => 'Përmbajtje për të rritur (18+)';

  @override
  String get yorumunuzGonderildi => 'Komenti juaj është dërguar!';

  @override
  String get baskaBirHikayedenIlham => 'Frymëzuar nga një histori tjetër';

  @override
  String get baslikVeIcerikBos =>
      'Titulli dhe përmbajtja nuk mund të jenë bosh!';

  @override
  String get lutfenOnceBirDilde =>
      'Ju lutemi shkruani fillimisht titullin dhe mesazhin në një gjuhë, më pas përkthejeni automatikisht.';

  @override
  String get herkeseGonder => 'DËRGONI TË GJITHËVE';

  @override
  String get kapakFotografi => 'Foto e kopertinës';

  @override
  String get cikar => 'INTERES';

  @override
  String get henuzYasVerisiBulunmuyor => 'Nuk ka ende të dhëna për moshën.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Titulli (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'Ju lutemi shkruani një citim ose tekst ngacmues.';

  @override
  String get mesajiniz => 'Mesazhi juaj...';

  @override
  String get hataOlustuE => 'Ndodhi një gabim: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Njoftimet po dërgohen...';

  @override
  String get yalnizcaCodex => 'Vetëm Codex';

  @override
  String get toplulugunEnCokOkudugu =>
      'Historitë që komuniteti lexon dhe flet më shumë';

  @override
  String get ortakliktanCikar => 'Dilni nga Partneriteti';

  @override
  String get bolumKaydedildi => 'Episodi i regjistruar';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Hyni në administrimin e sistemit, moderimin, financat dhe mjetet e ekspozimit.';

  @override
  String get alintilandi => 'Cituar';

  @override
  String get dahaFazlaGor => 'Shih më shumë';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'Filloni me Wizard (Hyrje + 2 Përfundime)';

  @override
  String get str1Gun => '1 dite';

  @override
  String get gorselGonder => 'Dërgo imazhin';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'NUK KA APLIKIME PËR ABONIM TË PRITUR.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Tregime dhe tregime audio';

  @override
  String get bolumSilindi => 'Seksioni u fshi';

  @override
  String get ornHarikaHaber => 'P.sh.: Lajm i shkëlqyeshëm! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Detajoni historinë tuaj dhe ndajeni atë me botën';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Zbuloni, shkruani dhe ndani historitë tuaja.';

  @override
  String get hikayeyiGoruntule => 'Shiko Historinë';

  @override
  String get bildirimBasligi => 'Titulli i njoftimit';

  @override
  String get ornYeniBolumYayinlandi =>
      'Shembull: Episodi i ri u publikua, lexojeni tani! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Shkrimtarë të rinj të shndritshëm të komunitetit';

  @override
  String get silinecek => 'Do të fshihet';

  @override
  String get buPaneleErismekIcin =>
      'Ju duhet të identifikoheni për të hyrë në këtë panel.';

  @override
  String get str2AlintiTeaserMetni => '2. Text & Teaser Text';

  @override
  String get henuzAktifOkurVerisi => 'Nuk ka ende të dhëna aktive të lexuesit.';

  @override
  String get tirnakIcineAl => '❝ Vendoseni në thonjëza';

  @override
  String get ornBolum4 => 'Shembull: Kapitulli 4';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ Njoftimi shumëgjuhësh i përditësuar!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ Numërimi i përdoruesve i përditësuar, i riparuar profili që mungon!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Perlat e fshehura me rezultate të larta që presin të zbulohen';

  @override
  String get fiyat => 'ÇMIMI (\\)';

  @override
  String get kirpBitisSil => 'Shkurtimi i fundit (Fshi)';

  @override
  String get kapsamliSistemOnarimi => 'Riparim gjithëpërfshirës i sistemit';

  @override
  String get romanVeyaOykuKurgusu => 'Krijo një roman ose tregim të shkurtër';

  @override
  String get str4GorselDegradeTasarimi => '4. Visual & Gradient Design';

  @override
  String get henuzBolumEklenmemis => 'Asnjë kapitull nuk është shtuar ende.';

  @override
  String get lutfenBirAlintiVeya1 => 'Ju lutemi shkruani një citat ose rrëfim.';

  @override
  String get teaserPaylas => 'Ndani Teaser';

  @override
  String get monetizationAndResponsibilities =>
      'Fitimi i parave, blerjet dhe përgjegjësitë';

  @override
  String get voiceMappingsSaved => 'Ndeshjet zanore të regjistruara!';

  @override
  String get storyLinkOptional => '1. Lidhja e tregimit (opsionale)';

  @override
  String get quoteTeaserTextTitle => '2. Text & Teaser Text';

  @override
  String get writeCatchySentenceOrQuote =>
      'Shkruani një fjali të mprehtë ose citim që do të tërheqë vëmendjen e lexuesve.';

  @override
  String get authorNoteOptional =>
      '3. Shënimi / Përshkrimi i autorit (Opsionale)';

  @override
  String get addShortNoteOrContext =>
      'Mund të shtoni një fusnotë ose kontekst të shkurtër.';

  @override
  String get imageAndGradientDesign => '4. Visual & Gradient Design';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Ngarko një foto të personalizuar të sfondit ose personalizo gradientët e ngjyrave.';

  @override
  String get copyrightBelongsToMe =>
      'Të drejtat e autorit të kësaj historie më përkasin mua.';

  @override
  String get matureContent18 => 'Përmbajtje për të rritur (18+)';

  @override
  String get storyContainsMatureContent =>
      'Kjo histori përmban përmbajtje për të rritur.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Seri ekskluzive që mund ta lexoni vetëm në Codex';

  @override
  String get mostReadAndDiscussedStories =>
      'Historitë që komuniteti lexon dhe flet më shumë';

  @override
  String get top10ReadStories => 'Top 10 tregimet më të lexuara';

  @override
  String get audioStoriesAndNarrations => '🎙️ Tregime dhe tregime audio';

  @override
  String get episodesNarratedByMasters =>
      'Episodet që mund të dëgjoni nga aktorët mjeshtër të zërit';

  @override
  String get magicAdventureSchoolUniverses =>
      'Magji, aventurë, shkollë dhe universe zhytëse';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Shkrimtarë të rinj të shndritshëm të komunitetit';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Perlat e fshehura me rezultate të larta që presin të zbulohen';

  @override
  String get manageAccountSecurityPreferences =>
      'Menaxhoni sigurinë e llogarisë tuaj dhe preferencat e përdoruesit.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Fitoni para nga veprat tuaja, rrisni statusin tuaj të autorit dhe merrni pjesë në ngjarje.';

  @override
  String get platformRulesTermsPrivacy =>
      'Rregullat e platformës, kushtet e përdorimit dhe politikat e privatësisë.';

  @override
  String get accessAdminToolsAndFinance =>
      'Hyni në administrimin e sistemit, moderimin, financat dhe mjetet e ekspozimit.';

  @override
  String get startNewStory => 'Filloni një histori të re';

  @override
  String get createNovelOrStoryPlot => 'Krijo një roman ose tregim të shkurtër';

  @override
  String get shareQuoteInExploreFeed =>
      'Ndani kuotat në furnizimin e zbulimeve';

  @override
  String get supportReply => 'Përgjigja e mbështetjes';

  @override
  String get invalidImageUrlWarning => '⚠️ URL e pavlefshme e imazhit';

  @override
  String get incomeHeader => 'TË ARDHURAT';

  @override
  String get expenseHeader => 'SHKON';

  @override
  String get salesHeader => 'SHITJE';

  @override
  String get bulkSystemMessage => 'Mesazh me shumicë të sistemit';

  @override
  String get sendsNotificationToAllUsers =>
      'Dërgon njoftim për të gjithë përdoruesit.';

  @override
  String get languageSpecificBulkNotification =>
      'Njoftim masiv specifik për gjuhën';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Ai dërgon njoftime për lule emoji sipas gjuhës së pajisjes së përdoruesit.';

  @override
  String get updateRankings => 'Përditëso renditjen';

  @override
  String get repairsRecordOrderData =>
      'Riparimet ruajnë të dhënat e sekuencës.';

  @override
  String get comprehensiveSystemRepair => 'Riparim gjithëpërfshirës i sistemit';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Fshin të gjitha të dhënat fantazmë dhe sinkronizon numëruesit me të dhënat reale.';

  @override
  String get coverPhotoLabel => 'Foto e kopertinës';

  @override
  String get coverPhotoDesc =>
      'Imazhi i madh që do të shfaqet në krye të profilit tuaj. Rekomandohet: 1500x500px';

  @override
  String get profilePhotoLabel => 'Foto e profilit';

  @override
  String get profilePhotoDesc =>
      'Avatar rrethor që do të shfaqet në tregimet dhe komentet tuaja.';

  @override
  String get silverTier => 'argjendi';

  @override
  String get goldTier => 'ari';

  @override
  String get payAction => 'PAGUANI';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Ky veprim nuk mund të zhbëhet. Historia juaj, kapitujt dhe personazhet e saj janë fshirë plotësisht.';

  @override
  String get sendAction => 'DËRGONI';

  @override
  String get quotedLabel => 'Cituar';

  @override
  String get likesLabel => 'si';

  @override
  String get commentLikesLabel => 'Koment Pëlqime';

  @override
  String get newReplyLabel => 'Përgjigje e re';

  @override
  String get chaptersHeader => 'SEKSIONET';

  @override
  String get appearanceHeader => 'PAMJE';

  @override
  String get libraryNav => 'bibliotekë';

  @override
  String get evetOkumaEkraninda => 'po! Në ekranin e leximit';

  @override
  String get epikDunyalar => 'Botë epike';

  @override
  String get kaldiginYerdenDevamEt => 'Vazhdoni aty ku e latë';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Koha ishte një iluzion; Ishim dy shpirtra të humbur në atë iluzion.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Për të modifikuar cilësimet e çmimeve, fillimisht duhet të keni publikuar një vepër origjinale me pagesë nga portali i autorit.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Mund t\'ju duhet ta merrni nga ose thjesht nga MainScreen';

  @override
  String get sifremiUnuttum => 'Keni harruar fjalëkalimin tim?';

  @override
  String get kalbimeDanisirim => 'Unë konsultohem me zemrën time';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World është një seksion i veçantë që ju lejon të detajoni universin e një historie. Ai ka tre skeda:\\n\\n• Personazhet: profilet, karakteristikat dhe marrëdhëniet e personazheve në tregim.\\n• Bota dhe fjalori: Terma, vende dhe koncepte specifike për historinë.\\n• Afati kohor: Rendi kronologjik i ngjarjeve në histori.\\n\\nNë faqen e detajeve të historisë.';

  @override
  String get tartismaCodex => 'Diskutim - Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Kapitulli';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Gabim i distinktivit të autorësisë: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyProfilePublic$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'METRIKA E PERFORMANCËS';

  @override
  String get hikayeDiliniSecin => 'Zgjidhni gjuhën e tregimit';

  @override
  String get maceraVeKesif => 'Aventurë dhe eksplorim';

  @override
  String get baglanmadi => 'Nuk është i lidhur!';

  @override
  String get islemIptalEdildi => 'Transaksioni është anuluar.';

  @override
  String get googlePlayStoreGuvenli => 'Pagesë e sigurt e Google Play Store';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Përdorues i regjistruar';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Koha e përfundimit duhet të jetë përpara fillimit!';

  @override
  String get kuslar => 'zogjtë';

  @override
  String get ispanya => 'Spanja';

  @override
  String get ctrOrani => 'Norma CTR';

  @override
  String get premium => 'Premium\\';

  @override
  String get hizliGecildi => 'ISHTE SHPEJTË';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Zhblloko me monedha $coinCost';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Shtuar: $widget.Efektet aktuale!.gjatësia';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Gabim i mbajtësit të mesazheve në sfond: $e';
  }

  @override
  String get topluAlimIndirimiTum =>
      'Zbritje për blerje me shumicë (I gjithë libri)';

  @override
  String get aytugCan => 'Aytug Can';

  @override
  String get empatiVeSefkat => 'Empati dhe dhembshuri';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Fonde të pamjaftueshme ose ka ndodhur një gabim.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Bëni këtë seksion vetëm për abonentët tuaj.';

  @override
  String get codexCoinPackage => 'Paketa e monedhës Codex';

  @override
  String get muzikZatenCaliyor => 'Muzika tashmë po luhet.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 Korrigjimi i ProfileCheckWrapper: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Raportet e Shitjeve';

  @override
  String get subscriptionpricecoins => 'abonimÇmimi Monedha';

  @override
  String get goToProfileSettings =>
      'Shkoni te Profili > Cilësimet > Gjuha për të kaluar midis turqishtes, anglishtes dhe gjuhëve të tjera të mbështetura.';

  @override
  String get hakkimizda => 'Rreth nesh';

  @override
  String get kategori => 'Kategoria';

  @override
  String get guvendigimInsanlaraSorarim => 'Unë pyes njerëzit që kam besim';

  @override
  String get kalpCarpintisi => 'Palpitacionet e zemrës';

  @override
  String get sistemTemaAyarlari => 'Cilësimet e sistemit dhe temës';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Shpejtësia';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Monedha';
  }

  @override
  String get butonuylaErisebilirsiniz => 'Ju mund ta përdorni atë me butonin.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Nëse nuk e shihni emailin në kutinë tuaj hyrëse, ju lutemi kontrolloni dosjen tuaj **Spam**.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.ditë më parë';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Cilën armë do të zgjidhnit në betejë?';

  @override
  String get insanSesiniOnPlana => 'E nxjerr zërin e njeriut në plan të parë';

  @override
  String get ilkHikayeniziOlusturmakIcin =>
      'Për të krijuar historinë tuaj të parë';

  @override
  String get aylikAbonelik => 'abonim mujor';

  @override
  String get gonderiniYenidenPaylasti => '] rindau postimin tuaj.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Gabim i transmetimit popullor: $e';
  }

  @override
  String get istatistiklerPerformans => 'Statistikat & Performanca';

  @override
  String get butonunuKullanin => 'Përdorni butonin.';

  @override
  String get morRuya => 'Ëndrra e purpurt';

  @override
  String get ruyalarindaNeGorursun => 'Çfarë shihni në ëndrrat tuaja?';

  @override
  String get liderBenYonetirim => 'Udhëheqës - Unë drejtoj';

  @override
  String get studyoYankisi => 'Studio Echo';

  @override
  String get yazarinMelekYatirimcisiOl =>
      'Bëhuni Investitor Engjëlli i Autorit';

  @override
  String get str45CodexCoinsCredited =>
      '45 Coins Codex kreditohen automatikisht në llogarinë tuaj çdo muaj.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Mund të hyni në njoftimet tuaja nga ikona e ziles në shiritin e sipërm. Do të merrni njoftime për ngjarje të tilla si ndjekësit e rinj, pëlqimet e episodeve, komentet dhe ndeshjet.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Filloni të shkruani kapitujt tuaj duke zgjedhur një nga formatet. Mund ta formatoni tekstin tuaj me redaktuesin e avancuar të tekstit të pasur.';

  @override
  String get baskalariniKorumayaCalisirim => 'Mundohem të mbroj të tjerët';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Nuk e keni shkruar ende këtë pjesë të tregimit...';

  @override
  String get digerBelirtilmemis => 'Të tjera / të paspecifikuara';

  @override
  String get hikayeTamamlandiMi => 'A është historia e plotë?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Gabim në marrjen e profilit: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Mund ta fshini përgjithmonë llogarinë tuaj nga Profili > Cilësimet > Menaxhimi i llogarisë. Për fshirje kërkohet verifikimi i fjalëkalimit. Ky veprim është i pakthyeshëm dhe të gjitha historitë, komentet dhe të dhënat tuaja do të fshihen përgjithmonë.';

  @override
  String get abonelikBasarili => 'Abonimi i suksesshëm!';

  @override
  String get esi => 'gruaja';

  @override
  String get sirlar => 'sekretet';

  @override
  String get enKaliteliGorunumIcin =>
      'Për pamjen më cilësore, ju rekomandojmë të zgjidhni një imazh me një raport 1:1 (katror) dhe të paktën 1080x1080 px në madhësi.';

  @override
  String get rusca => '🇷🇺 Rusisht (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb =>
      'Përshkrim i shkurtër (Sinopsis / Blurb)';

  @override
  String get kalkisaSonOnSaniye =>
      'Dhjetë sekonda deri në nisje. Nuk shikova prapa derisa bota u bë pak pikë blu poshtë. Ne ishim njerëzit e fundit të gjallë.';

  @override
  String get ogle => 'mesditë';

  @override
  String get eserUcretlendirmesi => 'Çmimi i punës';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.ditë të mbetura ditë';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'NUK I LIDHUR ME KUNDËR (Trokitni për të zgjedhur)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Investitorët e engjëjve të tregimit (Boss Wall)';

  @override
  String get yonetimPaneli => 'Paneli Administrativ';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'Email-i i verifikimit është dërguar sërish. Ju lutemi kontrolloni kutinë tuaj hyrëse.';

  @override
  String get yeniProfilCercevenAktif =>
      'Korniza e profilit tuaj të ri është aktive!';

  @override
  String get karanlikOrmanaDogruKossun =>
      'Lëreni të vrapojë drejt pyllit të errët';

  @override
  String get yasSiniri => 'Kufiri i moshës';

  @override
  String get kategori1 => 'KATEGORIA *';

  @override
  String get seftali => '🍑 Pjeshkë';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'i suksesshëm';

  @override
  String get ispanyolcaEs => 'spanjisht (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Të gjitha reklamat janë hequr, një përvojë e pandërprerë leximi.';

  @override
  String get ortalamaOkunmaHikaye => 'MESATAR TË LEXUARA / TREGIME';

  @override
  String get derinSulardaGecenBir =>
      'Një luftë për mbijetesë në ujërat e thella.';

  @override
  String get cevrimici => ') • Online';

  @override
  String get gecmistenSil => 'Fshi nga Historia';

  @override
  String get sosyalMedyaBaglantilar => 'Media dhe lidhje sociale';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle është drejtpërdrejt! Filloni të lexoni tani.';
  }

  @override
  String get userProfileSynced => '👤 Profili i përdoruesit u sinkronizua';

  @override
  String get kapakResmi => 'FOTO KOPERTINE';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Profili - Codex';
  }

  @override
  String get yazili => 'shkruar';

  @override
  String get tartismaKonusu => 'Tema e diskutimit';

  @override
  String get googlePlayUzerinden => 'nëpërmjet Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Dëgjoni nga $widget.storyTitle - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Zbritje me shumicë';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'paragrafët.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Titulli i tregimit';

  @override
  String get hizSpeed => 'Shpejtësia';

  @override
  String get yeniMesajYaz => 'Shkruani një mesazh të ri';

  @override
  String get yildizTozuGunlukleri => 'Stardust Chronicles';

  @override
  String get affederimHerkesHataYapar => 'Më vjen keq, të gjithë bëjnë gabime';

  @override
  String get topluBildirimGonder => 'DËRGONI NJOFTIM MASIV';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profili_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Ishulli misterioz: Hapi i parë';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Leja e njoftimit është dhënë!';

  @override
  String get magarayaSaklan => 'fshihu në shpellë';

  @override
  String get arabic1 => 'arabisht';

  @override
  String get kitapOkurArastirmaYaparim => 'Unë lexoj libra dhe bëj kërkime.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Monedhat / Kapitulli';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(shikime) Shikime';
  }

  @override
  String get earnedcoins => 'monedha të fituara';

  @override
  String get birHikayeninDetaySayfasinda =>
      'Në faqen e detajeve të një historie';

  @override
  String get arkadaslarimlaVakitGeciririm => 'Kaloj kohë me miqtë e mi';

  @override
  String get geriBildirimlerIletisim => 'Feedback & Kontakt';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Tarifa mujore e abonimit (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Gabim i fshirjes së njoftimit masiv (disa mund të jenë fshirë tashmë): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Mund të krijoni një histori të re duke klikuar butonin. Shtoni titullin, imazhin e kopertinës, kategorinë, etiketat dhe informacionin e personazheve në tregimin tuaj. Pastaj';

  @override
  String get satinAlmalarGeriYukleniyor => 'Po rivendos blerjet...';

  @override
  String get bolumlerHalinde => 'në seksione';

  @override
  String get okumaEkranininAltKismindaki =>
      'Mund të komentoni episodin duke klikuar në ikonën e komenteve në fund të ekranit të leximit. Ju gjithashtu mund të zgjidhni një paragraf në tekst dhe të lini një koment në linjë direkt në atë seksion.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Gabim në sinkronizimin e profilit të përdoruesit: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Gabim i statistikave të sinkronizimit të heshtur: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Tabela e liderëve javor';

  @override
  String get toplamBegeni => 'Pëlqimet totale';

  @override
  String get okuyucuSeviyeGruplariRpg => 'GRUPET E NIVELIT TË LEXUESVE (RPG)';

  @override
  String get ingilizceEn => 'anglisht (EN)';

  @override
  String get dunyayiDegistirenBirBulusla => 'Me një shpikje që ndryshoi botën';

  @override
  String get mutluDonus => 'Gëzuar Kthimin';

  @override
  String get terkSayisi => 'Numri i braktisjeve';

  @override
  String get karanlikSular => 'Ujërat e Errëta';

  @override
  String get studyoMikseri => 'Mikser në studio';

  @override
  String get golgeSehir => 'Qyteti hije';

  @override
  String get hikayeBasariylaYayinlandi => 'Historia u publikua me sukses!';

  @override
  String get zirveOdakClimax => 'FOKUSI I SAMITIT (KULMA)';

  @override
  String get okumayaHazirMisin => 'A jeni gati për të lexuar?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Shtoni bashkëautorë me të cilët mund të shkruani ose modifikoni historinë tuaj.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Ndryshimet e emrit të përdoruesit janë të kufizuara. Pas $days ju mund të zgjidhni një emër të ri.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'u bëra ]! Cili personazh jeni ju? #Kodiku';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Kur qëndrova në skajin e fundit të universit, nuk kishte mbetur asgjë për të parë prapa.';

  @override
  String get kitaplar => 'LIBRA';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Profili i përdoruesit u ruajt: $cachedUser.emri i përdoruesit';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin është një monedhë virtuale brenda aplikacionit. Mund të fitoni në mënyrat e mëposhtme:\\n\\n• Identifikimi ditor\\n• Leximi i tregimeve\\n• Komentimi\\n• Fitimi i distinktivëve të arritjeve\\n• Renditja lart në tabelën e liderëve\\n\\nGjithashtu Dyqani i monedhave\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Ju mund t\'i dërgoni një bakshish monedhe autorit duke klikuar ikonën. Është një mënyrë e shkëlqyer për të mbështetur autorin.';

  @override
  String get tumVerileriToplarim => 'Unë mbledh të gjitha të dhënat';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Përputhja është një veçori sociale që të lejon të përputhesh me lexues të tjerë me shije të ngjashme leximi. Mund t\'i pëlqesh ose t\'u kalosh përdoruesve të tjerë me ndërfaqen rrëshqitëse të ngjashme me Tinder. Nëse ka një pëlqim të ndërsjellë, do të përputheni dhe mund të filloni një bisedë drejtpërdrejt. Ju mund të specifikoni zhanrin tuaj të preferuar dhe kriteret e gjuhës me cilësimet e filtrit.';

  @override
  String get populer => 'POPULLORE';

  @override
  String get dunya => 'botë';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Nuk keni shtuar ende një vendim lexuesi.\\nMund të shtoni maksimumi 2 mënyra të ndryshme.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'AudioPlayer nuk mund të krijohej: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Abonimi menaxhohet përmes Google Play. Ai do të rinovohet automatikisht nëse nuk anulohet të paktën 24 orë përpara datës së skadimit.';

  @override
  String get buyu => 'magjike';

  @override
  String get yuksekOnemliBildirimler => 'Njoftimet me rëndësi të lartë';

  @override
  String get isimsiz => 'Pa titull';

  @override
  String get belcika => 'Belgjika';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Çmimi u përditësua me sukses! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink një email gesendet. Shtypni dhe kliko Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Zgjidhni ngjyrën e gradientit';

  @override
  String get yazardanOzel => '📖 Speciale nga autori';

  @override
  String get ozelLinkUrlHttps =>
      'URL-ja e lidhjes së personalizuar (https://...)';

  @override
  String get etiketler => 'TAGS';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Sistemi i riparuar: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Unë do të marr masa menjëherë';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Gabim i kërkimit të historisë: $e';
  }

  @override
  String get bildirim => 'njoftim';

  @override
  String get hayattaEnOnemliDegerin =>
      'Cila është vlera juaj më e rëndësishme në jetë?';

  @override
  String get buBolumSadeceYazarin =>
      'Ky seksion është ekskluziv vetëm për abonentët e autorit. Duhet të abonoheni te autori për ta lexuar.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] iu përgjigj komentit: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'ikonën në ekranin e leximit për t\'i dërguar një bakshish monedhë autorit. ajo';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'Email-i nuk është verifikuar ende. Ju lutemi klikoni lidhjen në kutinë tuaj hyrëse.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Listoni dhe menaxhoni përdoruesit që keni bllokuar.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Nuk mund t\'i hiqja sytë nga ai. Ishim vetëm ne të dy në shi dhe ishte sikur koha kishte ndalur.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio është një mjet profesional që ju lejon të regjistroni historinë tuaj me audio. Mund të regjistroni audio, ta ndaloni atë, të shtoni shënues, të rregulloni shpejtësinë dhe të modifikoni regjistrimin tuaj. Tingujt e regjistruar mund të shtohen në pjesë të tregimit tuaj si rrëfim zanor.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Dërgimi i email-it të rivendosur dështoi:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Gabim: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'U krye!';

  @override
  String get instagramKullaniciAdi => 'Emri i përdoruesit në Instagram';

  @override
  String get reenviarEmailDeVerificaco =>
      'Reenviar e-mail gjithashtu verifikuar';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Mesazhi i marrë në sfond: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Gabim në krijimin e bisedës: Nuk u gjetën të dhëna përdoruesi';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- Data e lindjes=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Thjesht shtojca audio nuk u gjet: $e';
  }

  @override
  String get profildekiKanalAdi => 'Emri i kanalit në profil';

  @override
  String get yonet => 'Menaxhoni';

  @override
  String get yazarAdiVeyaKullanici =>
      'Futni emrin e autorit ose emrin e përdoruesit';

  @override
  String get hikayeAyarlariMetaVerileri =>
      'Cilësimet e historisë dhe të dhënat meta';

  @override
  String get toplulukGundemi => 'Axhenda e Komunitetit';

  @override
  String get userProfileSynced1 => '✅ Profili i përdoruesit u sinkronizua';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Gabim i kërkimit të argumentit: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Nëse historia juaj është e plotë, aktivizoni këtë opsion.';

  @override
  String countKullanici(int count, String pct) {
    return '$count përdorues (%$count)';
  }

  @override
  String get caylak => 'rishtar';

  @override
  String get baslangicSecildiIlerletip => 'Filloni të zgjedhur. përpara';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Pasi të konfirmoni, shuma e specifikuar do të zbritet nga portofoli juaj. Mbështetja juaj arrin drejtpërdrejt te autori!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Shërbimi muzikor i padisponueshëm - u anashkalua.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Skedari hyrës nuk u gjet: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Ju tashmë keni një kanal. Mund të krijoni vetëm një kanal.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ PËRDORUES MË AKTIV DHE KOHA E LEXIMIT';

  @override
  String get toplamBolum => 'SEKSIONI TOTALI';

  @override
  String get emailAdresineBirDogrulama =>
      'Ne kemi dërguar një lidhje verifikimi në email. Ju lutemi kontrolloni kutinë tuaj hyrëse (dhe postën e padëshiruar) dhe klikoni në lidhjen.';

  @override
  String get isiHaritasi => 'Harta e nxehtësisë';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'Në tregimet ndërvepruese, lexuesit përcaktojnë rrjedhën e tregimit me zgjedhjet që bëjnë.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Autorët mund të konvertojnë disa nga të ardhurat e monedhave nga seksionet e tyre të kyçura në para reale. Ju mund t\'i shihni të ardhurat tuaja bruto, zbritjet e taksave dhe fitimet neto në ekranin e portofolit tuaj. Ju mund të krijoni një kërkesë për tërheqje kur të arrini shumën minimale.';

  @override
  String get favoriRepligimOldu => 'U bë linja ime e preferuar';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Teksti i njoftimit ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Monedha';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Lexoni mijëra histori origjinale, shkruani botën tuaj dhe ndërveproni me një komunitet të madh lexuesish.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.në minuta minuta më parë';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Gabim në profilin e përdoruesit: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Cili është reagimi juaj i parë kur hasni një rrezik?';

  @override
  String get maincharacters => 'Personazhet kryesore';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ SHPËRNDARJE TË QYTETIT DHE VENDIT';

  @override
  String get deniseFrancais => 'Denise (Français)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Hyni në të gjitha mjetet administrative duke përfshirë statistikat, shitjet, kërkesat për tërheqje, konfirmimet e autorit, vitrinën dhe cilësimet e sistemit.';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'Fjalët - diplomacia është arma më e mirë';

  @override
  String get barisGetirenBirLider => 'Si një lider që sjell paqe';

  @override
  String get abonelikBasvurulari => 'Aplikacionet e Abonimit';

  @override
  String get icerikBos => 'Përmbajtja është bosh...';

  @override
  String get silver => 'ARGJENDI';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'user_profile_$userId';
  }

  @override
  String get finansalGelirPipeline => 'GAZËZIMI I TË ARDHURAVE FINANCIARE';

  @override
  String get emojiEkleHizliDokun => 'Shto Emoji (Trokitje e Shpejtë):';

  @override
  String get ortalamaBegeniHikaye => 'MESATARA Pëlqime / TREGIME';

  @override
  String get murdum => '🌙 Kumbulla';

  @override
  String get epostamiDogruladim => 'Kam verifikuar emailin tim';

  @override
  String get buEserUcretsizdirGelir =>
      'Kjo punë është falas. Për të parë statistikat e të ardhurave, duhet ta bëni produktin premium / të paguar nga paneli i cilësimeve.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Zhbllokoni të gjithë kapitujt për monedhat $price? (20% zbritje!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Marrja e numëruesit të përdoruesit në CompleteProfileScreen dështoi: $e';
  }

  @override
  String get inceleniyor => 'NË SHQYRTIM';

  @override
  String get premiumUyeliginizAktif => 'Anëtarësimi juaj premium është aktiv!';

  @override
  String get enPopuler => 'Më popullorja';

  @override
  String get ispremium => 'ështëPremium';

  @override
  String get bizeUlasin => 'Na kontaktoni';

  @override
  String get sesiTakipEt => 'ndiqni zërin';

  @override
  String get startingCharacterSession =>
      '🤖 Fillimi i sesionit të personazheve...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Gabim në ngarkimin e profilit: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Ju mund të bisedoni një-në-një me përdoruesit e tjerë përmes mesazheve brenda aplikacionit. Ju gjithashtu mund të merrni pjesë në biseda në grup duke u bashkuar në kanalet e komunitetit. Kanalet organizohen rreth temave specifike.';

  @override
  String get yeniKesifler => '✨ Zbulime të reja';

  @override
  String get okumaAlaniGenisligi => 'Gjerësia e zonës së leximit';

  @override
  String kesfetHatasiE(Object e) {
    return 'Gabim zbulimi: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Tabela e renditjes i rendit autorët sipas metrikave të ndryshme:\\n\\n• Numri i fjalëve\\n• Numri i veprave\\n• Numri i leximeve\\n• Numri i kapitujve\\n• Rezultati i rishikimit\\n• Numri i komenteve\\n• Numri i ndjekësve\\n\\nMund të filtrosh duke zgjedhur metrika të ndryshme. 3 përdoruesit kryesorë janë paraqitur posaçërisht në podium.';

  @override
  String get bolumBasinaUcret => 'Çmimi për Episod';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.ditë ditë më parë';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Bëhuni një mbështetës me Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Komentet e stilit Codex';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Paralajmërim: Shkrimi i tregimeve të degëzuara kërkon fokus dhe planifikim serioz. Është një specie shumë e vështirë. Rekomandohet vetëm për shkrimtarë me përvojë.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Mund të aktivizoni modalitetin Leximi me zë të lartë duke klikuar ikonën e altoparlantit në shiritin e veglave në ekranin e leximit. Aplikacioni ju lexon me zë të lartë seksionin. Mund të rregulloni shpejtësinë dhe volumin e leximit. Progresi juaj ruhet automatikisht.';

  @override
  String get kategoriOlustur => 'Krijo kategori';

  @override
  String get premiumexpirydate => 'premium Data e skadimit';

  @override
  String get premiumSubscriptionProductNot =>
      'Produkti i abonimit premium nuk u gjet';

  @override
  String get buOzellikSuAn =>
      'Ky funksion aktualisht është i çaktivizuar nga administratori.';

  @override
  String get premiumBenefits => 'Përfitimet Premium';

  @override
  String get katiliSimdiAnladim => 'Tani e kuptoj vrasësin';

  @override
  String get gemiSeniFarkEtti =>
      'Anija ju vuri re! Ju u ribashkuat me familjen dhe shtëpinë tuaj të sigurt.';

  @override
  String get onceki => 'E mëparshme';

  @override
  String get satirAraligi => 'Hapësira e vijës';

  @override
  String get str0Bolum => '] ?? 0 Seksioni';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Ju mund të përditësoni emrin e përdoruesit, biografinë, profilin dhe foton e kopertinës duke klikuar butonin.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Gabim inicializimi: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Blerjet nuk mund të restauroheshin: $e';
  }

  @override
  String get guncellendi => 'Përditësuar';

  @override
  String get ozetBlurb => 'PËRMBLEDHJE / E turbullt';

  @override
  String get henuzAktifVeyaKayitli =>
      'Nuk ka ende njoftime aktive apo të regjistruara';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI ju lejon të keni një bisedë me personazhe të tregimit të mbështetur nga AI. Modeli i AI funksionon drejtpërdrejt në pajisjen tuaj (Codex AI 2B), nuk kërkon internet dhe të dhënat tuaja nuk largohen nga pajisja juaj. Mund të hyni në bisedën e personazheve nga faqja e detajeve të tregimit.';

  @override
  String get gencKizEdebiyati => 'Letërsi për vajzat e reja';

  @override
  String get coinbalance => 'Bilanci i monedhës';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Seksioni audio: $titleController.tekst ($titleController)';
  }

  @override
  String get tumunuGor => 'Shihni të gjitha >';

  @override
  String get bilgiler => 'INFORMACION';

  @override
  String get aksam => 'mbrëmje';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Futni adresën tuaj të emailit për të marrë një lidhje të rivendosjes së fjalëkalimit.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Kapitujt ($count.gjatësia)';
  }

  @override
  String get bilinmiyor => 'I PANJOHUR';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Shqyrtoni lexuesit tuaj, ndërveprimet dhe grafikun e rritjes së tregimit tuaj.';

  @override
  String get kaydirarakHikayeKesfet => 'Zbuloni histori duke rrëshqitur';

  @override
  String get dil => 'GJUHA *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Gabim i konfigurimit të audios: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Temat e leximit estetik';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] komentoi në postimin e tij: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'Bota Dixhitale e Letërsisë dhe Imagjinatës';

  @override
  String get vitrinIcerik => 'VITRINA DHE PËRMBAJTJA';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Episodi audio: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'MENYJA E MENAXHIMIT';

  @override
  String get ozelKoleksiyonlar => 'Koleksione të veçanta';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Shkruani një etiketë dhe Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Gabim i rivendosjes së distinktivit: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Kapitull i ri!';
  }

  @override
  String get characterThoughts => 'MENDIMET E KARAKTERIT';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. KAPITULLI';
  }

  @override
  String hataOlustu(String error) {
    return 'Ndodhi një gabim: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Diskutim - Codex';
  }

  @override
  String get fiyatUsd => 'Çmimi (\$ USD)';

  @override
  String get gunBatimi => 'perëndimi i diellit';

  @override
  String get netKazanc => 'Fitimet neto';

  @override
  String get onceAnalizEderim => 'Unë analizoj së pari';

  @override
  String get kapiCalma => 'Trokitje e derës';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Kur të gjitha dyert u mbyllën, yjet filluan të shkëlqejnë nga dritaret.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Mosha 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Ndiqni bilancin tuaj dhe menaxhoni kërkesat tuaja për pagesa.';

  @override
  String get kapagiDegistir => 'Zëvendësoni kapakun';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Gabim i hyrjes në Apple: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Gabim gjatë ruajtjes së profilit të plotë: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Kthimi AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'Përparësitë e veçanta për abonentët:';

  @override
  String get cinsiyetDagilimi => 'SHPËRNDARJA GJINORE';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Distinktivi Special Boss që shkëlqen në komente dhe profil';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Gabim i hedhjes së lojtarit: $e';
  }

  @override
  String get youCanCreateReading =>
      'Ju mund të krijoni lista leximi nga profili juaj ose seksioni Eksploro. Ndërtoni koleksione me temë për t\'i ndarë me përdoruesit e tjerë (p.sh.';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Gabim në ngarkimin e redaktorit: $e';
  }

  @override
  String get yazarStudyosu => 'Studio e shkrimtarit';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Mësoni se si përpunohen të dhënat tuaja.';

  @override
  String get yoneticiPaneliCodex => 'Paneli i Administrimit - Codex';

  @override
  String get aliciBulunamadi => 'Blerësi nuk u gjet';

  @override
  String get buHikayeyiVeDiger =>
      'Për të lexuar këtë histori dhe kapituj të tjerë, ju lutemi identifikohuni në llogarinë tuaj Codex.';

  @override
  String get hikayeSayfasindaki => '👑 Në faqen e historisë';

  @override
  String get epostaniziDogrulayin => 'Verifikoni emailin tuaj';

  @override
  String get yanitAlinamadi => 'Asnjë përgjigje nuk është marrë.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Gabim i ndarjes: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Menaxho cilësimet e abonimit';

  @override
  String bolumI1(Object i) {
    return 'Seksioni $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Motori i bisedës nuk u ndez. Ju lutemi provoni përsëri duke mbyllur dhe hapur aplikacionin.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 Korrigjimi i ProfileCheckWrapper: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium ofron përfitimet e mëposhtme me një abonim mujor:\\n\\n• Përvojë pa reklama\\n• 45 monedha Codex çdo muaj\\n• Distinktiv special premium në profilin dhe komentet tuaja\\n\\nAbonimi menaxhohet përmes Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'Verificação reenviado e-mail. Verifique sua caixa de entrada.';

  @override
  String get francais => 'français';

  @override
  String get yetersizCodexCoinBakiyesi =>
      'Bilanci i pamjaftueshëm i Codex Coin.';

  @override
  String get bolumdekiDigerOkurlar => 'Lexues të tjerë në seksion';

  @override
  String get kategorisiz => 'E pakategorizuar';

  @override
  String get yasGruplari => 'GRUPET MOSHA';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Tarifa mujore e abonimit (Codex Coin):';

  @override
  String get isaret => 'shenjë';

  @override
  String get parazitFiltresi => 'Filtri i zhurmës';

  @override
  String paragrafIndex1(int index) {
    return 'Paragrafi #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Email-i juaj nuk është më i ri në Ihrem Posteingang, dhe ju mund të lexoni **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🢢 Rrjedha e ekuilibruar';

  @override
  String get okumaEkranindaBirMetin =>
      'Në ekranin e leximit, zgjidhni një pjesë të tekstit duke e shtypur gjatë, më pas';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Mund ta ruani historinë në pajisjen tuaj duke klikuar butonin e shkarkimit në faqen e detajeve të historisë. Tregimet e shkarkuara mund të lexohen pa lidhje interneti. Mund të përdorni të gjitha historitë që keni shkarkuar nga skeda Biblioteka > Shkarkime.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Ndiq gabimin e transmetimit: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Unë analizoj situatën dhe përpiqem të kuptoj pse';

  @override
  String get ilkYorumuSenYaz => 'Bëhu i pari që komenton! ✨';

  @override
  String get erisimi => 'akses';

  @override
  String get codexcoins => 'kodekMonedhat';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Gabim i kontrollit të statusit të vërtetimit: $e';
  }

  @override
  String get eBasin => 'Shtypni .';

  @override
  String get kaydetVeUygula => 'RUANI DHE APLIKONI';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Koment';
  }

  @override
  String get biyografiHakkimda => 'Biografia / Rreth meje';

  @override
  String get kararlilikVeGuc => 'Vendosmëria dhe forca';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Mbështetni historinë në një fazë të hershme dhe merrni privilegje të veçanta!';

  @override
  String get characteranalysis => 'Analiza e karakterit';

  @override
  String get edebiEstetikYaziTipleri => 'Fontet letrare dhe estetike';

  @override
  String paragraphsidxviews(Object idx) {
    return 'paragrafët.$idx.shikime';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) Minuta / Përdoruesi';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 Spanjisht (Español)';

  @override
  String get pasif => 'PASIVE';

  @override
  String get studyodanCik => 'Të largohesh nga studio?';

  @override
  String get hedefKitleyiSecin => 'Zgjidhni audiencën e synuar';

  @override
  String get yuzlesirimDogrudanKonusurum => 'Përballem, flas drejtpërdrejt';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.gjatësia Rezultati)';
  }

  @override
  String get takipEdiliyor => 'TË NDJEKUR';

  @override
  String get premiumAvantajlari => 'Përfitimet Premium';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Mund të filloni të shkruani menjëherë duke prekur vendet që kemi shënuar!';

  @override
  String get isminiSuAnGeri => 'Ju mund ta ktheni emrin tuaj tani.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(pëlqime) Pëlqime';
  }

  @override
  String get henuzYeniBirAktivite => 'Nuk ka ende aktivitete të reja.';

  @override
  String get str3544Yas => '35-44 vjeç';

  @override
  String get francais1 => '🇫🇷Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Publikimi rregullisht i kapitujve tuaj dhe përgjigjja ndaj komenteve të lexuesve tuaj rrit shkallën e zbulimit të tregimit tuaj me 60%.';

  @override
  String get gecersizDugum => 'Nyje e pavlefshme!';

  @override
  String get okuyucuSayfasi => 'Faqja e lexuesit';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Gabim në cache pastroni të gjitha: $e';
  }

  @override
  String get isprofilesetupdone => 'ështëProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Riemërto kategorinë';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'Ridërgo email verifikimi';

  @override
  String get authorispremium => 'autorIsPremium';

  @override
  String get llBeDirectedTo => 'Do të drejtohet te Dyqani i Monedhave.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Paneli i administratorit është i disponueshëm vetëm për administratorët e sistemit. Ju nuk keni leje për të hyrë në këtë faqe.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Gabim në marrjen e postimeve të përdoruesit: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.në ditë ~/ 365 vjet më parë';
  }

  @override
  String get paragraphindex => 'paragrafIndeksi';

  @override
  String get yeniPaketEkle => 'Shto paketë të re';

  @override
  String get coin => 'Monedhë';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Shikoni dhe dëgjoni citatet më të habitshme dhe trailerat audio të tregimeve në formatin e rrotullave.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName publikoi një histori të re: $authorName';
  }

  @override
  String get buycoins => 'blej monedha';

  @override
  String get henriFrancais => 'Henri (Français)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Stacioni i Menaxhimit dhe Kontrollit të Sistemit';

  @override
  String get hikayeBulunamadi => 'Nuk u gjet asnjë histori.';

  @override
  String get italyancaIt => 'italisht (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Këshillë për të ardhurat: Norma juaj e konvertimit është $conversionRate.toStringAsFixed(1)%! Merrni parasysh rregullimin e çmimeve të kapitullit nga 5 në 8 monedha për të rritur të ardhurat neto me gati 60%.';
  }

  @override
  String get karakterAdiYazipEnter => 'Shkruani emrin e karakterit dhe Enter';

  @override
  String get arapca => '🇸🇦 Arabisht (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Dëshiron të zhbllokosh të gjithë kapitujt me monedha $price? (20% ulje!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Studio e shkrimit - Kodeks';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Fjalëkalimi nuk mund të krijohej: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Monedhë / Kapitull';
  }

  @override
  String get bildirimlerCodex => 'Njoftimet - Codex';

  @override
  String get okumaModuTercihi => 'PREFERENCA E MËNYRËS SË LEXIMIT';

  @override
  String get ilkBolumeTiklaVe =>
      'Klikoni në kapitullin e parë dhe filloni të tregoni historinë tuaj.';

  @override
  String get istatistik => 'STATISTIKA';

  @override
  String get suresiDoldu => 'I SKADUAR';

  @override
  String get epostaGonder => 'Dërgo Email';

  @override
  String get newProfileFrameUnlocked => 'Korniza e re e profilit u shkyç!';

  @override
  String get coinMagazasiCodex => 'Dyqan monedhash - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.gjatësia e shtuar në koleksion';
  }

  @override
  String get sistemDuyurusu => 'Njoftimi i Sistemit';

  @override
  String get hikayeOzeti => 'PËRMBLEDHJE E TREGIMIT';

  @override
  String get spirituel => 'shpirtërore';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Coins Codex shtohen automatikisht në llogarinë tuaj çdo muaj.';

  @override
  String get henuzCody => 'Cody ende';

  @override
  String get sagUstMenudekiCekmece =>
      'Nga menyja e sirtarit në menunë e sipërme djathtas';

  @override
  String get oGeceSokakLambalari =>
      'Dritat e rrugës nuk u fikën kurrë atë natë. Por errësira ishte më e mprehtë se kurrë. Nuk e dija se çfarë më priste...';

  @override
  String get ingilizceEnglish => '🇬🇧 anglisht';

  @override
  String get goToProfileSettings1 =>
      'Shkoni te Profili > Cilësimet > Menaxhimi i llogarisë për të fshirë përgjithmonë llogarinë tuaj. Kërkohet verifikimi i fjalëkalimit. Ky veprim nuk mund të zhbëhet dhe do të heqë përgjithmonë të gjitha historitë, komentet dhe të dhënat tuaja.';

  @override
  String get birDildeYazinTek =>
      'Shkruani në një gjuhë dhe do të përkthehet automatikisht në të gjitha gjuhët me një klikim.';

  @override
  String get yourPremiumMembershipIs => 'Anëtarësimi juaj premium është aktiv!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIC] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Gabim në përzgjedhjen e fotografisë së profilit: $e';
  }

  @override
  String get editorunSeckileri => 'Zgjedhjet e redaktorit';

  @override
  String get begeniOrani => 'Pëlqeje Rate';

  @override
  String get someChaptersInOriginal =>
      'Disa kapituj në tregimet e serive origjinale mund të jenë të kyçur. Ju mund t\'i zhbllokoni ato duke shpenzuar monedha. Kur trokitni lehtë mbi një kapitull të kyçur, shfaqet shuma e kërkuar e monedhës. Nëse nuk e bëni';

  @override
  String get kaderiniSec => 'ZGJIDHNI FATIN TUAJ';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Gabim i ruajtjes së njoftimit: $e';
  }

  @override
  String get yazarBulunamadi => 'Autori nuk u gjet.';

  @override
  String get diplomatikBirSekildeCozum =>
      'Unë do të gjej një zgjidhje diplomatike';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Gabim sinkronizimi i profilit të përdoruesit: $e';
  }

  @override
  String get hizliEmojiEkle => 'Shto Emoji të Shpejtë:';

  @override
  String get latestversion => 'Versioni i fundit';

  @override
  String get buKanalUygulamaIci =>
      'Ky kanal është për sinjalizimet brenda aplikacionit.';

  @override
  String get kilicDogrudanVeGuclu => 'Shpata - e drejtpërdrejtë dhe e fuqishme';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Gabim gjatë ngarkimit të profilit të përdoruesit: $e';
  }

  @override
  String get suresiz => 'në mënyrë të pacaktuar';

  @override
  String get duyurular => 'NJOFTIMET';

  @override
  String get bilinmeyenYazar => 'Autor i panjohur';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Ju mund të krijoni lista leximi nga faqja e profilit tuaj ose seksioni \"Eksploro\". Ju mund të përgatisni lista tematike dhe t\'i ndani ato me përdorues të tjerë (p.sh.';

  @override
  String get gizliSehir => 'Qyteti sekret';

  @override
  String get toUpdateYourUsername =>
      'për të përditësuar emrin e përdoruesit, biografinë, foton e profilit dhe imazhin e kopertinës.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Monedhë';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Tingujt e çuditshëm që vijnë nga pemët ju trembin. Çfarë do të bëni?';

  @override
  String get kesfetCodex => 'Zbulo - Codex';

  @override
  String get cevriliyor => 'Po përkthen...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Monedha';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Çmimi ($currencySym)';
  }

  @override
  String get grossCoins => 'monedha bruto';

  @override
  String get linkDeRedefinicoEnviado =>
      'Lidhja për ripërcaktimin e emailit. Verifiko ose spam.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'Një jetë e qetë me njerëzit e dashur';

  @override
  String get immersifKaydirma => 'Zhvendosja zhytëse';

  @override
  String get platformPayi30 => 'Ndarja e platformës (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.Pamja e parë: $l10n';
  }

  @override
  String get issizSahil => 'Breg i shkretë';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profili_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Letër';

  @override
  String get ozetHizliAksiyon => 'Përmbledhje & Veprim i Shpejtë';

  @override
  String get profilEkraninizda => 'Në ekranin e profilit tuaj';

  @override
  String get enCokBegeniAlan => 'AUTORET MË TË Pëlqyer';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.Profili i çelësit$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Mesazh me shumicë';

  @override
  String get ask => '#dashuri';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Menaxho - Codex';
  }

  @override
  String get silindi => ']!) (Fshirë)';

  @override
  String get etkilesim => 'NDËRVEPRIM';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Discover - Codex';
  }

  @override
  String get matchprofile => 'matchProfil';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Ju nuk keni një histori të publikuar. Cody gjithashtu në mënyrë të pavarur';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Ju mund të ftoni cilindo autor që dëshironi duke përdorur butonin.';

  @override
  String get platformOzeti => 'PËRMBLEDHJE E PLATFORMËS';

  @override
  String get sessizOkumaOdasiSilent => 'Sallë leximi e heshtur (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Përshëndetje, unë jam $characterName. Ky është zëri im.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Mund ta ndryshoni gjuhën e aplikacionit midis turqishtes, anglishtes ose gjuhëve të tjera të mbështetura në seksionin Profili > Cilësimet > Gjuha.';

  @override
  String get kesifAkisi => 'Rrjedha e zbulimit';

  @override
  String get str14GunlukOkumaGrafigi => 'Tabela e leximit 14 ditor';

  @override
  String get marsGunlukleri => 'Kronikat e Marsit';

  @override
  String get ruscaRu => 'Rusisht (RU)';

  @override
  String get str2534Yas => '25-34 vjeç';

  @override
  String get sikSorulanSorular => 'Pyetjet e bëra më shpesh';

  @override
  String get sicakKumlarVeUcsuz =>
      'Rërë e ngrohtë dhe det i pafund... Ka një siluetë në horizont.';

  @override
  String get toplamOkunma => 'Gjithsej lexime';

  @override
  String genderprofiledata(Object profileData) {
    return '- gjinia=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Për t\'u abonuar te autori, ju lutemi abonohuni përmes aplikacionit celular Codex.';

  @override
  String get tiktokKullaniciAdi => 'Emri i përdoruesit TikTok';

  @override
  String get kapali => 'Mbyllur';

  @override
  String get kapakResmiIcin169 =>
      'Për imazhin e kopertinës, rekomandohet të zgjidhni një imazh me rezolucion të lartë me një raport 16:9 (ekran i gjerë) (P.sh.: 1920x1080px).';

  @override
  String get emelKadin => 'Emel (Femër)';

  @override
  String get esyazar => 'Bashkëautor';

  @override
  String get profilepic => 'profiliFoto';

  @override
  String failedToUpdateUser(Object e) {
    return 'Përditësimi i numëruesit të përdoruesit në CompleteProfileScreen dështoi: $e';
  }

  @override
  String get onYourProfileScreen =>
      'Në ekranin e profilit tuaj, trokitni lehtë mbi';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Rekomandim për transmetim: %$completionRate e lexuesve e lexojnë librin deri në fund. Ju mund të forconi normat e cliffhanger (elementi i kuriozitetit) në kapitujt e parë.';
  }

  @override
  String get yeniEklenenler => 'E sapo shtuar';

  @override
  String get insiraSeuEmailPara =>
      'Insira seu e-mail për të marrë një lidhje të redefinição.';

  @override
  String get authorsCanConvertA =>
      'Autorët mund të konvertojnë një pjesë të të ardhurave të monedhave nga kapitujt e tyre të mbyllur në para reale. Në ekranin e Portofolit tuaj, mund të shihni fitimet tuaja bruto, zbritjet tatimore dhe fitimet neto. Pasi të keni arritur pragun minimal, mund të paraqisni një kërkesë për tërheqje.';

  @override
  String get enCokYorumAlan => 'AUTORËT ME SHUMË KOMENTE';

  @override
  String get abonelik => 'ABONIM';

  @override
  String get tekrarGonderSecondss => 'Ridërgo (sekonda)';

  @override
  String get appleAppStoreGuvenli =>
      'Pagesa e sigurt e Apple App Store (StoreKit)';

  @override
  String get cince => '🇨🇳 Kinez (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'urime! Ju jeni bërë investitori zyrtar i engjëllit të $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'Identifikohu për të lexuar';

  @override
  String get yayindanAl => 'Merr';

  @override
  String get oglu => 'djalin';

  @override
  String get stratejikOyunlarOynarim => 'Unë luaj lojëra strategjike';

  @override
  String tokenHatasiE(Object e) {
    return 'Gabim në shenjë: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Zgjidhni një zë të ndryshëm për çdo personazh. Gjatë leximit të TTS, dialogët do të lexohen automatikisht me zërin e çiftuar.';

  @override
  String get kizi => 'vajza';

  @override
  String get hazirDegradeTemalari => 'Temat e gradientit të gatshëm';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.paragrafi i gjatësisë';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Gabim i funksionimit të bibliotekës: $e';
  }

  @override
  String get ayarlarCodex => 'Cilësimet - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Rritni të ardhurat tuaja neto me 60% duke rritur';

  @override
  String get telifSecin => 'Zgjidhni të drejtën e autorit';

  @override
  String get anaKategori => 'Kategoria kryesore';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.maratonëFjalë';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Shembull: 1 javë qasje e hershme në episodet e reja, e drejta për të emërtuar personazhin...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Gabim i tërheqjes së kursit të këmbimit: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Gabim në platformë (muzikë): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: koha e inicializimit mbaroi pas 15 sekondash';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Përdorni opsionin. Përdoruesit që keni bllokuar mund të menaxhohen te Cilësimet > Përdoruesit e bllokuar.';

  @override
  String get okunmaOrani => 'Lexoni normën';

  @override
  String get brutKazanc => 'Fitimet bruto';

  @override
  String get amerikaBirlesikDevletleri => 'Shtetet e Bashkuara';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Ju mund ta ndryshoni emrin e përdoruesit çdo 2 javë. Ju mund ta ktheni emrin tuaj të vjetër brenda 2 javësh.';

  @override
  String get cormorantGaramond => 'Kormoran Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Gabim i shërbimit të njoftimit: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'Email-i u verifikua me sukses!';

  @override
  String get kufur2 => 'sharje2';

  @override
  String get telifHakki => 'E DREJTA E AUTORIT';

  @override
  String get konumSehir => 'Vendndodhja / Qyteti';

  @override
  String get gorselYuklenemedi => 'Ngarkimi i imazhit dështoi';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Ende nuk ka asnjë episode të publikuar apo regjistruar';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfile Screen: kërkesat e kontrollit dështuan ose mbaruan: $e';
  }

  @override
  String get tartismalarCodex => 'Diskutime - Kodeks';

  @override
  String get yazarlikAraclari => 'MJETET E SHKRIMIT';

  @override
  String get kapi => 'dera';

  @override
  String get birArkadasinSeniHayal =>
      'Një mik ju ka zhgënjyer. Çfarëdo që të bëni?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Shkruani 2 mbaresa të ndryshme në varësi të zgjedhjes së lexuesit.';

  @override
  String get coinSales => 'Monedha dhe shitje';

  @override
  String get ucretsizEser => 'Punë Falas';

  @override
  String hataOlustuE1(Object e) {
    return 'Ndodhi një gabim: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Shihemi sërish më vonë! 👋';

  @override
  String get iletisim => 'Kontaktoni';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Gabim i ngarkimit të fotografisë: $e';
  }

  @override
  String get telifHakkiLisansi => 'Licenca e autorit';

  @override
  String get muzikBittiVeDurdu => 'Muzika mbaroi dhe ndaloi.';

  @override
  String get altMenudeki => 'Në nënmenu';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Lidhni zum Zurücksetzen me një email gesendet. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Përdorues i panjohur';

  @override
  String get seninleEtkilesimeGecti => 'ndërveproi me ju';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'DATA: $formatDate(të dhënat[';
  }

  @override
  String get str1317Yas => '13-17 vjeç';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Mund ta shtoni historinë në bibliotekën tuaj duke klikuar butonin. Biblioteka juaj përbëhet nga dy pjesë: Lista e leximit (tregimet që keni ruajtur) dhe Shkarkimet (historitë që keni shkarkuar për lexim jashtë linje).';

  @override
  String get paraCekmeTalepleri => 'Kërkesat për tërheqje';

  @override
  String get silver1 => 'Argjendi';

  @override
  String get basliksiz => 'PA TITULL';

  @override
  String get enCokBegenilenler => 'MË E Pëlqyer';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Gabim në dyqan: $response.gabim';
  }

  @override
  String get tanitimlar => '🎬 Promocione';

  @override
  String get ortakYazarAraEkle => 'Kërko & Shto Bashkautorë';

  @override
  String get yazarlikStudyosu => 'Studio e shkrimit';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Do të përpiqem ta zgjidh situatën në mënyrë diplomatike.';

  @override
  String get ozelLinkBasligi => 'Titulli i personalizuar i lidhjes';

  @override
  String get okuyucuReaksiyonlariDuygu => 'REAGIMET E LEXUESVE (EMOCIONI)';

  @override
  String profileInitErrorE(Object e) {
    return 'Gabim në fillim të profilit: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Procesi i sponsorizimit nuk mund të përfundonte. Mund të ketë fonde të pamjaftueshme.';

  @override
  String get hikayeyiYayinla => 'Publikoni Historinë';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Gabim ndalimi: $e';
  }

  @override
  String get yazarTavsiyesi => 'Rekomandim autori';

  @override
  String get henuzBirOrtakYazar => 'Asnjë bashkautor nuk është shtuar ende.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Abonimi menaxhohet përmes App Store. Ai do të rinovohet automatikisht nëse nuk anulohet të paktën 24 orë përpara datës së skadimit.';

  @override
  String get maraton => 'maratonë';

  @override
  String get characterdescription => 'Pershkrimi i personazhit';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'A duhet personazhi të hyjë në kështjellën e vjetër apo të arratiset në pyll?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Filloni bisedën duke dërguar mesazhin e parë!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Histori zhytëse misterioze dhe thriller para gjumit';

  @override
  String get yayinlananHikayeler => 'Tregime të publikuara';

  @override
  String get newprofileimage => 'imazhi i profilit të ri';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Hapi $currentStep + 1/3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Përdorni opsionin. Kuotimi juaj do të krijohet si një vizual elegant me kopertinën e historisë dhe mund ta shpërndani atë në mediat sociale.';

  @override
  String get cokDilliDuyuruSistemi => 'Sistemi i Njoftimeve Shumëgjuhëshe';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Çojeni përvojën tuaj të leximit në nivelin tjetër';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Histori • $stories(ndjekës) Ndjekësit';
  }

  @override
  String get hizliAtlanan => '⚡ Kapërcim i shpejtë';

  @override
  String get profilCodex => 'Profili - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Temat estetike të leximit dhe mënyrat pastel';

  @override
  String usernameprofiledata(Object profileData) {
    return '- emri i përdoruesit=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Cilësimet e çmimeve të punës';

  @override
  String get askinBinbirTonu => 'Një mijë hije dashurie';

  @override
  String get fransizcaFr => 'Frëngjisht (FR)';

  @override
  String get kaldir => 'Hiq';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Vitrinë: $lang / 5';
  }

  @override
  String get premiumprovider => 'Ofruesi premium';

  @override
  String get secenekA => 'Opsioni A';

  @override
  String get incele => 'Rishikimi';

  @override
  String get enviamosUmLinkDe =>
      'Shijoni lidhjen për verifikimin e emailit. Verifique sua caixa de entrada (e pasta de spam) dhe kliko pa lidhje.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Diskutimet janë një zonë forumi ku anëtarët e komunitetit mund të postojnë rreth historive ose temave të përgjithshme. Mund të krijoni postime, të komentoni, të pëlqeni dhe t\'u bashkoheni postimeve të të tjerëve.';

  @override
  String get haftaninEnIyileri => 'MË MIRA E JAVËS';

  @override
  String get acikTema => 'Hap Temën';

  @override
  String get turkiye => 'Turqia';

  @override
  String get sesli => 'me zë të lartë';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Keni menduar se ishit të bllokuar, por e gjetët veten në një qytet të përparuar nëntokësor...';

  @override
  String get ispremiumonly => 'ështëPremiumOnly';

  @override
  String get enAktifAksam => 'Më aktive: Mbrëmje';

  @override
  String get gezinmekIcinYonTuslari =>
      'Shigjetat / Shiriti i hapësirës për të lundruar';

  @override
  String get narrationBasariylaYuklendi => 'Rrëfimi u ngarkua me sukses!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Gabim në zgjedhjen e imazhit: $e';
  }

  @override
  String get topluSistemMesaji1 => 'MESAZH ME SISTEM';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'paragrafët.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'Udhëtimi në kohë';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Gabim dëgjimi i konfigurimit: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Shënuesi i shtuar: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Skela e ngarkimit në kthim';

  @override
  String get kullaniciDilDagilimi => '🌐 SHPËRNDARJA E GJUHËS SË PËRDORËSVE';

  @override
  String get hikayeninBirSonrakiBolumunde => 'Çfarë ndodh më pas në histori?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Ju mund të bashkoheni me sistemin e abonimit të autorit dhe të paraqisni aplikacionin tuaj për të marrë mbështetje nga lexuesit tuaj. Aplikacioni juaj do të shqyrtohet nga administratorët.';

  @override
  String get bagimsizCody => 'Kodi i pavarur';

  @override
  String konumHatasiE(Object e) {
    return 'Gabim i vendndodhjes: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Nuk ka ende asnjë seksion të publikuar për hartën e nxehtësisë.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Lidhja e rivendosjes së fjalëkalimit është dërguar në email. Kontrolloni kutinë tuaj hyrëse dhe dosjen e postës elektronike.';

  @override
  String get yazmayaDevamEtmekIcin => 'Klikoni për të vazhduar shkrimin';

  @override
  String get yorumunuBegendi => 'ju pëlqeu komenti juaj.';

  @override
  String get studyoAraclari => 'Mjete Studio';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Errësira po vjen, ju duhet të jeni të përgatitur.';

  @override
  String get turkce => '🇹🇷 turqisht';

  @override
  String get yeniKoleksiyonOlustur => 'Krijo Koleksion të Ri';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'urime! E gjete thesarin e humbur thellë në pyll dhe u bëre i pasur.';

  @override
  String get yazarAbonesi => 'AUTOR ABONIN';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Shkoni në faqen e profilit të përdoruesit që dëshironi të bllokoni dhe nga menyja';

  @override
  String get ozelLinkUrl => 'URL e personalizuar e lidhjes';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Gabim i kontrollit të bibliotekës: $e';
  }

  @override
  String get str1Bolum1 => 'Pjesa 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Dështoi në inicializimin e Firebase - Skipping Auth';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] citoi postimin tuaj: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun =>
      'Ndërmjetësues - qofshin të gjithë të lumtur';

  @override
  String get turkceAhmetemel => 'turqisht (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Kushtet e përdorimit të Codex dhe udhëzimet e komunitetit.';

  @override
  String get coinGelir => 'Monedha dhe të ardhura';

  @override
  String get devamEtmekIcinRecord => 'Regjistro\\për të vazhduar.';

  @override
  String get hazirlaniyor => 'Duke u përgatitur...';

  @override
  String get moderasyonBasvuru => 'MODERIMI DHE APLIKIMI';

  @override
  String get codexAiLetsYou =>
      'Codex AI ju lejon të bisedoni me personazhet e historisë duke përdorur inteligjencën artificiale. Modeli i AI (Codex AI 2B) funksionon tërësisht në pajisjen tuaj, nuk kërkon internet dhe të dhënat tuaja nuk largohen kurrë nga telefoni juaj. Hyni në bisedën e personazheve nga faqja e detajeve të tregimit.';

  @override
  String get iniKesfet => 'Zbuloni';

  @override
  String get platformIstatistikleri => 'Statistikat e platformës';

  @override
  String get charactername => 'Emri i personazhit';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Fshini përgjithmonë llogarinë tuaj. Ky veprim nuk mund të zhbëhet.';

  @override
  String get sadeceAbonelerIcin => 'Vetëm për abonentët';

  @override
  String get buyuBilgiGuctur => 'Magjia - dija është fuqi';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Disa kapituj në tregimet e serisë origjinale mund të jenë të kyçur. Ju mund t\'i hapni këto seksione duke shpenzuar monedha. Kur klikoni në një seksion të kyçur, shfaqet sasia e kërkuar e monedhave. Nëse nuk keni fonde të mjaftueshme, vizitoni Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Interesat dhe zhanret';

  @override
  String get ozelAbonelikSistemiIle =>
      'Filloni të fitoni të ardhura me një sistem të veçantë abonimi.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Krijuar me Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Totali $sortedEntries.gjatësia Gjuhë e ndryshme';
  }

  @override
  String get firstappearance => 'Paraqitja e parë';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Duke frymëzuar turmat';

  @override
  String get toplamOkunma1 => 'TOTALI TË LEXUARA';

  @override
  String get secenekEklenmemisYolKesik =>
      'Asnjë opsion i shtuar (Fundi pa krye)';

  @override
  String get oGeceSokakLambalari1 =>
      'Dritat e rrugës nuk u fikën kurrë atë natë. Por errësira ishte më e mprehtë se kurrë.';

  @override
  String get ask1 => 'dashuri';

  @override
  String get hikayenizeCarpiciBirIsim =>
      'Jepini historisë suaj një emër të mrekullueshëm';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'MESAZH SPECIALE PER $userName';
  }

  @override
  String get henuzBirBolumYok => 'Nuk ka ende kapituj';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabisht';
  }

  @override
  String get mesajlarCodex => 'Messages - Codex';

  @override
  String get kullaniciAdiHandle => 'Emri i përdoruesit (@handle)';

  @override
  String get appStoreUzerinden => 'nëpërmjet App Store';

  @override
  String get anaKarakterler => 'PERSONAZHET KRYESORE';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.kosto Monedhë';
  }

  @override
  String get baslik => 'TITULLI *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Autori do të shkruajë kapitullin tjetër sipas opsionit me më shumë vota! ($poll.totalVotat e hedhura)';
  }

  @override
  String get efektlerUygulaniyor => 'Efektet aplikohen...';

  @override
  String get muzikManuelOlarakDurduruldu => 'Muzika u ndërpre me dorë.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Shkruani një përshkrim të shkurtër që do të tërheqë lexuesit. Ky është teksti i ekspozitës për historinë tuaj...';

  @override
  String get hikayeTaslagaAlindi => 'Historia e hartuar';

  @override
  String hataEmessage(Object e) {
    return 'Gabim: $e.mesazh';
  }

  @override
  String get motorBaslatilamadi => '(Motori nuk nisi)';

  @override
  String get icgudumeGuvenirim => 'Unë i besoj instinktit tim';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Zhbllokoni me monedhë $coinCost';
  }

  @override
  String get kahramaninZihninden => 'NGA MENDJA E HEROIT';

  @override
  String get enCokOkunanlar => 'MË E LEXUARA';

  @override
  String get birKullanici => 'një përdorues';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'po! Si autor, ju mund të shtoni shënime zanore në kapitujt tuaj. Lexuesit mund të dëgjojnë notën zanore të autorit gjatë leximit të kapitullit. Kjo veçori forcon lidhjen lexues-shkrimtar.';

  @override
  String get fransizcaFrancais => '🇫🇷 Frëngjisht (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Gabim i ngarkesës së konfigurimit: $e';
  }

  @override
  String get populerYazarlar => 'Autorë të njohur';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Shkruani trillime të reja, drejtoni kapitujt dhe rritni lexuesit tuaj.';

  @override
  String yorumHatasiE(Object e) {
    return 'Gabim komenti: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Dashuri pasionante, takime të paharrueshme dhe emocione të forta';

  @override
  String get premiumOnly => 'Vetëm Premium';

  @override
  String get seniEnIyiTanimlayan => 'Cila veçori ju përcakton më mirë?';

  @override
  String get uyeliginizAktif => 'Anëtarësimi juaj është aktiv';

  @override
  String get cografiKonum => 'VENDNDODHJA GJEOGRAFIKE';

  @override
  String get kararNoktasi => 'PIKA E VENDIMIT';

  @override
  String get example1WeekEarly =>
      'Shembull: 1 javë qasje e hershme te kapitujt, të drejtat e emërtimit të personazheve...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Përdorni panelin e majtë për të filluar dërgimin e mesazheve ose për të hapur një bisedë të re.';

  @override
  String get editorunVitrini => 'VITRINA E EDITORIT';

  @override
  String get paylastiginBirSeyiBegendi => 'ju pëlqeu diçka që keni ndarë';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Ju nuk mund të ndërveproni me këtë përdorues.';

  @override
  String get str0Coin => '] ?? 0 MONEDHA';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return 'përdoruesit $count (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'thirrje për ndihmë';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Mbretëri magjike, dragonj dhe udhëtime legjendare';

  @override
  String get bolumBitirmeOrani => 'Norma e Përfundimit të Departamentit';

  @override
  String get yetersiz => 'I PAMJAFTUESHEM';

  @override
  String get alintiBegeni => 'Citim / Pëlqeje';

  @override
  String get sonAktiviteler => 'AKTIVITETET E FUNDIT';

  @override
  String get codexOrijinal => 'KODI ORIGINAL';

  @override
  String get ingiltere => 'anglia';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Rritni besueshmërinë tuaj duke marrë një distinktiv të verifikuar të autorit.';

  @override
  String get gunlukOkuma => 'Leximi ditor';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Dërgoni njoftime tërheqëse me emoji për të tërhequr përdoruesit në aplikacion.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Shtoni një sondazh në fund të seksionit ku lexuesit mund të votojnë.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Gabim në nxjerrjen e tekstit: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Gabim në dalje: $e';
  }

  @override
  String get yasDagilimi => '🎂 SHPËRNDARJA MOSHA';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Këshillë për të ardhurat: Norma juaj e konvertimit është në $conversionRate.toStringAsFixed(1)%! Kostoja e monedhës për episod: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Kontrolli i statusit premium dështoi: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 SHPËRNDARJE GJINORE';

  @override
  String get birKullanici1 => 'Një Përdorues';

  @override
  String get henuzBirMesajlasmaGecmisi => 'Nuk ka ende histori të mesazheve.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'Gabim dëgjues FCM: $e';
  }

  @override
  String get normalBolumUcreti => 'Tarifa normale e seksionit';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Përshkrimi i historisë nuk është shtuar ende.';

  @override
  String get sesNetlestirme => 'Sqarim zëri';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Gabim në zgjedhjen e imazhit të kopertinës: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.gjatësia Shto në koleksion';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Dërguar!';
  }

  @override
  String get seviyeAtladin => 'TI NIVELE! 🎉';

  @override
  String get birGruptaHangiRolu => 'Çfarë roli luani në një grup?';

  @override
  String get finansMagaza => 'FINANCA & DYQANI';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Mund të kaloni ndërmjet modalitetit të natës dhe modalitetit të ditës duke përdorur çelësin e ndërrimit të temës nga menyja e sirtarit në menynë lart djathtas.';

  @override
  String get enCokTakipciliYazarlar => 'AUTORET ME TE NDJEKUR';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(konteksti)!.paragrafi $AppLocalizations! + 1 - $AppLocalizations.of(konteksti)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Ai dhuroi pjesën e tij!';

  @override
  String get firtinaHerSeyiYok =>
      'Stuhia shkatërroi gjithçka. Ju jeni tani sundimtari i ri i këtij ishulli...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Lexoni këtë histori të mrekullueshme interaktive në aplikacionin Codex: $storyTitle';
  }

  @override
  String get akisKayip => 'Rrjedha dhe Humbja';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Gabim në marrjen e tendencës: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'Asnjë biografi nuk është shtuar ende.';

  @override
  String get coinprice => 'monedhëÇmimi';

  @override
  String get sonYildizGemisi => 'Starship i fundit';

  @override
  String get iyiBirBaslikVe =>
      'Një titull dhe përmbledhje e mirë tërheq lexuesin tuaj 60% më shumë. Shkruani shkurt dhe tërheqës.';

  @override
  String get profileimg => 'profiliImg';

  @override
  String get ozgurluk => 'lirinë';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Nëse largoheni, regjistrimi juaj do të fshihet. je i sigurt?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Distinktivi special premium shfaqet në profilin dhe komentet tuaja.';

  @override
  String get isvicre => 'Zvicra';

  @override
  String bolumDocid(Object doc) {
    return 'Seksioni $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'ME TE KOMENTUARA';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Hapat e parë të jetës në planetin e kuq.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Gabim në krijimin e bisedës: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Nuk ka ende një kronikë apo shpjegim të detajuar për këtë rajon.';

  @override
  String get yukle => 'Ngarko';

  @override
  String get efsaneOlarakHatirlananBir =>
      'Me një hero që mbahet mend si legjendë';

  @override
  String get hataOlustu1 => 'Ndodhi një gabim:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Mund të filloni nga e para ose të konfiguroni historinë tuaj në sekonda duke përdorur shabllonin tonë të gatshëm.';

  @override
  String get girisYapKayitOl => 'Identifikohu / Regjistrohu';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Mesazhi i marrë në plan të parë: $message.njoftim?.titull';
  }

  @override
  String get odayiYenidenAdlandir => 'Riemërtoni dhomën';

  @override
  String get onemliBilgilendirme => '⚠️ INFORMACION I RËNDËSISHËM';

  @override
  String get isimsizDugum => 'Nyja pa titull';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.në ditë ~/ 30 muaj më parë';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Përditësoni fjalëkalimin e llogarisë tuaj në mënyrë të sigurt.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Nuk ke ende histori leximi.\\nFillo të lexosh një histori!';

  @override
  String bolumI11(Object i) {
    return 'Seksioni $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'PIKË E BRAKTISJES E RREZIKSHME';

  @override
  String get gizliGucSessizceHallederim =>
      'Fuqia e fshehur - E trajtoj në heshtje';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Kur hapët sytë, u gjetët në një ishull të panjohur. Para teje ka dy rrugë...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Mirësevini, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Gabim identifikimi në Google: $e';
  }

  @override
  String get cikVeSil => 'Dil dhe Fshi';

  @override
  String get codexIkiAnaHikaye =>
      'Codex ofron dy formate kryesore të tregimeve:\\n\\n• Histori normale: Shkrimi i kapitujve në stilin tradicional të librit.\\n• Historia e bisedës: Tregimi i tregimeve në formatin e mesazheve (dialogu i stilit të WhatsApp).\\n\\nMund të shtoni, modifikoni dhe publikoni kapituj në të dy formatet.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Abonimi mujor i Codex Premium ofron:\\n\\n• Përvojë pa reklama\\n• 45 monedha Codex çdo muaj\\n• Distinktiv premium ekskluziv në profilin dhe komentet tuaja\\n\\nAbonimi menaxhohet përmes Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X Emri i përdoruesit';

  @override
  String get bolumSayisi => 'Numri i episodeve';

  @override
  String get kitaplikta => 'në bibliotekë';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Rendisni 2 vendime të ndryshme që lexuesi mund të marrë.';

  @override
  String get yazarOnaylariMaviTik => 'Miratimi i autorit (shënoni blu)';

  @override
  String get yayinlananHikaye => 'TREGIM I PUBLIKUAR';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Klikoni më lart për të shfaqur një njoftim të veçantë për përdoruesit që hapin aplikacionin.';

  @override
  String get yayinlaniyor => 'Po publikon...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price Monedhë/muaj';
  }

  @override
  String get farkliHesaplaGirisYap =>
      'Identifikohu / Dil me llogari të ndryshme';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Ky mesazh do t\'u dërgohet të gjithë përdoruesve në platformë pa përjashtim. Ju lutemi përdorni me kujdes.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Koha po mbaron. A do ta gjejmë të vërtetën?';

  @override
  String get yazarStudyosu1 => 'STUDIO SHKRIMITAR';

  @override
  String get secki => 'PËRZGJEDHJA';

  @override
  String get danismanPlanYaparim => 'Konsulenti — Unë bëj plane';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Kur qëndrova në skajin e fundit të universit, nuk kishte mbetur asgjë për të parë prapa. Vetëm një pëshpëritje dhe një kujtim i ndritshëm.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Gabim i ngarkimit të shënimeve zanore: $e';
  }

  @override
  String get herTurluSoruVe => 'Për çdo pyetje dhe sugjerim';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Shi i lehtë dhe ritmi lofi në sinkron me lexuesit në dhomë të qetë';

  @override
  String get profilCodex1 => '- Profili - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Gabim i riprodhimit të muzikës: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Prekni ikonën e komentit në fund të ekranit të leximit për të shkruar një koment rreth kapitullit. Ju gjithashtu mund të zgjidhni një paragraf për të lënë një koment në linjë direkt në atë seksion specifik.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Dje $DateFormat.Hm().format(datë)';
  }

  @override
  String get gozDinlendirmeMaviIsik =>
      '👁 Pushimi i syve (filtri i dritës blu)';

  @override
  String get podcastTarzi => 'stil podcast';

  @override
  String get tumHikayeler => 'Të gjitha tregimet';

  @override
  String get baslangic => 'Filloni';

  @override
  String get kararAnketiEkle => 'Shto Anketën e Vendimeve';

  @override
  String get buttonInTheBottom =>
      'butonin në menunë e poshtme për të krijuar një histori të re. Shtoni një titull, imazh të kopertinës, kategori, etiketa dhe informacione të karaktereve. Pastaj zgjidhni midis';

  @override
  String get dileGoreBildirimGonder => 'DËRGONI NJOFTIM SIPAS GJUHËS';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Klikoni një histori në faqen kryesore ose në seksionin \"Eksploro\". Në faqen e detajeve të tregimit';

  @override
  String get oGeceSokakLambalari2 =>
      'Dritat e rrugës nuk u fikën kurrë atë natë. Por errësira ishte më e mprehtë se kurrë ...';

  @override
  String get interaktif => 'interaktive';

  @override
  String get codexYazari => 'Autori i Kodikut';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Gabim gjatë leximit të rrëshqitjeve (Kontrollo rregullat): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Duke u abonuar te ky autor, ju keni akses në episodet ekskluzive, përmbajtjen e prapaskenës dhe privilegjet e komunitetit të autorit.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff. disa orë më parë';
  }

  @override
  String get comez => 'fillestare';

  @override
  String get introduceTuCorreoPara =>
      'Prezantoni tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'Njoftimi sipas gjuhës';

  @override
  String get topluAlimdaBolumUcreti =>
      'Tarifa e seksionit për blerjet me shumicë';

  @override
  String get fotograf => 'foto';

  @override
  String get donusumOrani => 'Norma e Konvertimit';

  @override
  String get kategoriSecin => 'Zgjidhni kategorinë';

  @override
  String get netGelirYazaraKalan => 'Të ardhurat neto (të mbetura tek autori)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'Në kapitujt me rrëfim audio, hapet një riprodhues audio premium. Ai ofron veçori të tilla si gjurmimi i tekstit në stilin karaoke, barazuesi, shënimi i faqeve, kontrolli i shpejtësisë, kohëmatësi i gjumit dhe shkarkimet.';

  @override
  String get geceOkumalari => 'Leximet e natës';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'Një distinktiv ekskluziv shfaqet në profilin dhe komentet tuaja.';

  @override
  String get profileimageurl => 'profilinImageUrl';

  @override
  String get thisStoryIsFree =>
      'Kjo histori është falas. Ndryshoni opsionet e çmimeve në cilësimet për të filluar të fitoni monedha.';

  @override
  String get kullaniciDuzeltildi => '] përdoruesi është korrigjuar.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Gjithçka këtu është shumë më ndryshe nga sa duket...';

  @override
  String get genelBakis => 'PËRMBLEDHJE';

  @override
  String countKisi(int count) {
    return '$count njerëz';
  }

  @override
  String hataE1(Object e) {
    return 'Gabim: $e';
  }

  @override
  String get secenekB => 'Opsioni B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:said|ai pyeti|bërtiti|pëshpëriti|tha)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] MONEDHA KODI';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins janë monedha virtuale brenda aplikacionit. Mund t\'i fitoni duke:\\n\\n• Identifikimi ditor\\n• Leximi i tregimeve\\n• Largimi\\n• Fitimet e distinktivëve të arritjeve\\n• Duke u renditur lart në tabelën e klasifikimit\\n\\nMund të blini gjithashtu monedha nga Dyqani i monedhave përmes Google Play.';

  @override
  String get yonetDuzenle => 'Menaxho & Redakto';

  @override
  String get sonSoruSeninHikyen =>
      'Pyetja e fundit: Si duhet të përfundojë historia juaj?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Mund të filloni të lexoni duke shtypur butonin. Mund të ndryshoni madhësinë e tekstit, fontin, ndarjen e rreshtave dhe temën e leximit (Drita, Errësirë, Sepia, Letër) në ekranin e leximit.';

  @override
  String get tamamlandi1 => 'përfunduar';

  @override
  String get takipciler => 'ndjekësit';

  @override
  String get dugum => 'Nyja';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Bashkohuni me ne për të shkruar historinë tuaj, për të diskutuar me komunitetin dhe më shumë.';

  @override
  String get premiumEserinizBulunmuyor => 'Ju nuk keni një punë premium';

  @override
  String get huzun => '#trishtim';

  @override
  String get buyukSavaslarVeZaferler => 'Beteja dhe fitore të mëdha';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Kthimi i CompleteProfileScreen';

  @override
  String get takipEt => 'NDJEKONI';

  @override
  String get noPremiumStoriesYet => 'Nuk ka ende histori premium';

  @override
  String get turkceTr => 'Turqisht (TR)';

  @override
  String get islemler => 'Transaksionet';

  @override
  String get dengeliOkuma => 'LEXIM I BALANCUR';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Hijet e së shkuarës na ndjekin...';

  @override
  String get ortKalmaSuresi => 'Mesatar Kohëzgjatja e Qëndrimit';

  @override
  String get kufur1 => 'sharje1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Seksioni: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Ndihmojeni këtë autor të prodhojë tregime më të mira dhe të krijojë botë të reja duke e mbështetur atë! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Lidhni tuajën me një histori tuajën e publikuar.';

  @override
  String get aktifKullanicilarGorecek => 'Aktiv (Përdoruesit do të shohin)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders lexohet në këtë pjesë';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Zbulo - Codex';
  }

  @override
  String get butonunaTiklayin => 'Klikoni butonin.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'Unë kam një sekret të madh për t\'ju thënë... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerNumër njerëz aktualisht po e lexojnë këtë histori me ju';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Diskutime - Kodeks';
  }

  @override
  String get channelNameOnProfile => 'Emri i kanalit në profil';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Gabim fillestar i mesazhit: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'ORËT E LEXIMIT AKTIV TË DITËS';

  @override
  String get profilimCodex => 'Profili im - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Duke klikuar , ju mund të shihni të gjitha historitë që keni lexuar, episodin e fundit që keni lënë dhe kohën tuaj të leximit.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Kthimi i Ekranit Kryesor!';

  @override
  String get bunuOkuyanlarSunuDa =>
      'Njerëzit që e lexojnë këtë lexojnë gjithashtu këtë';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Menaxhoni njoftimet që shfaqen kur përdoruesit hapin aplikacionin ose faqen e internetit, kohëzgjatjen e tyre dhe tarifat e shikimit/klikimit këtu.';

  @override
  String get banaGercektenGuveniyorMusun => 'A keni vërtet besim tek unë?';

  @override
  String get yazaski => 'Dashuri Verore';

  @override
  String get kagit1 => 'letër';

  @override
  String get chaptersWithAudioNarration =>
      'Kapitujt me rrëfim audio hapin një riprodhues audio premium që përmban gjurmimin e tekstit të stilit karaoke, një barazues, shënimin e faqeve, kontrollin e shpejtësisë, kohëmatësin e gjumit dhe opsionet e shkarkimit.';

  @override
  String get isimsizEser => 'Punë pa titull';

  @override
  String get henuzHikayeBulunamadi => 'Nuk janë gjetur ende histori';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Eksploro - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Tingulli që dëgjoni kur mbyllni sytë është në fakt ulërima e heshtur e së shkuarës.';

  @override
  String get kullaniciYok => 'Nuk ka përdorues!';

  @override
  String get str1824Yas => '18-24 vjeç';

  @override
  String get yorumOrani => 'Norma e komenteve';

  @override
  String get isimsizKitap => 'Libër pa titull';

  @override
  String get muzikJustaudioIleBaslatildi => 'Muzika filloi me just_audio.';

  @override
  String get terkNoktasi => '🔴 Pika e Braktisjes';

  @override
  String get italya => 'Italia';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Monedha';
  }

  @override
  String get sistemYapilandirma => 'SISTEMI DHE KONFIGURIMI';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.në minuta minuta më parë';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'Çfarë bëni në kohën tuaj të lirë?';

  @override
  String get ara => 'Kërko...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.në orë orë më parë';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Monedha';
  }

  @override
  String get acilisPopupDuyurulari => 'Hapja e njoftimeve pop-up';

  @override
  String get zorBirKararVermek =>
      'Ju duhet të merrni një vendim të vështirë. Çfarëdo që të bëni?';

  @override
  String get paylastiginBirSeyiBegendi1 => '] ju pëlqeu diçka që keni ndarë.';

  @override
  String get profilepicurl => 'profiliPicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'Lëreni të hapë derën e fshehtë në kështjellë';

  @override
  String get sistemMesaji => 'Mesazhi i sistemit';

  @override
  String get codex => 'Kodiku ✨';

  @override
  String get hedefDil => 'Gjuha e synuar';

  @override
  String get ozet => 'PËRMBLEDHJE';

  @override
  String get satislar => 'SHITJE';

  @override
  String get odemeler => 'PAGESAT';

  @override
  String get magaza => 'DYQANI';

  @override
  String get belirtmekIstemiyorum => 'Preferoni të mos Thoni';

  @override
  String get sohbetEt => 'Biseda';

  @override
  String get begeni => 'si';

  @override
  String get yeniYanit => 'Përgjigje e re';

  @override
  String get konumIzniReddedildi => 'Leja e vendndodhjes u refuzua';

  @override
  String get harikaBirHikayeYaz => 'Shkruani një histori të mrekullueshme!';

  @override
  String get paylas => 'Shpërndaje';

  @override
  String get yolunSonuBelirsiz => 'Fundi i rrugës është i pasigurt...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Fitimi, blerja dhe përgjegjësitë';

  @override
  String get codexWrapped1 => 'Kodiku i mbështjellë';

  @override
  String get memberAddedSuccessfully => 'Anëtari u shtua me sukses!';

  @override
  String get addMember => 'Shto Anëtar';

  @override
  String get searchByUsername => 'Kërko sipas emrit të përdoruesit...';

  @override
  String get shareChannel => 'Ndani kanalin';

  @override
  String get addMembers1 => 'Shto anëtarë';

  @override
  String get editChannel1 => 'Redakto kanalin';

  @override
  String get deleteChannel => 'Fshi kanalin';

  @override
  String get thisActionCannotBeUndone => 'Ky veprim nuk mund të zhbëhet';

  @override
  String get deleteChannel1 => 'Të fshihet kanali?';

  @override
  String get leaveChannel => 'Largohuni nga kanali';

  @override
  String get youWillNoLongerReceiveMessages => 'Nuk do të merrni më mesazhe';

  @override
  String get leaveChannel1 => 'Të largohesh nga kanali?';

  @override
  String get inviteOthersToJoin => 'Fto të tjerët të bashkohen';

  @override
  String get channelId => 'ID e kanalit';

  @override
  String get channelIdCopiedToClipboard =>
      'ID-ja e kanalit u kopjua në kujtesën e fragmenteve';

  @override
  String get channelOwner => 'PRONAR I KANALIT';

  @override
  String get roomManagement => 'MENAXHIMI I DHOMEVE';

  @override
  String get changePassword1 => 'Ndrysho fjalëkalimin';

  @override
  String get detayPaneli => 'Paneli i detajeve';

  @override
  String get dilLanguage => 'Gjuha';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Sistemi i riparimit';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Shkruani një fjali ose citim goditës për të tërhequr lexuesit.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Mund të shtoni një nëntitull ose kontekst të shkurtër.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Ngarko një foto të personalizuar të sfondit ose personalizo gradientët e ngjyrave.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'Jepini historisë suaj një emër të mrekullueshëm';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Unë zotëroj të drejtat e autorit të kësaj historie.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Kjo histori përmban përmbajtje për të rritur.';

  @override
  String get codexOriginals1 => 'Originals Codex';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Tregimet më të lexuara dhe të diskutuara nga komuniteti';

  @override
  String get enCokOkunan10Hikaye => 'Top 10 tregimet më të lexuara';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Magji, aventurë, shkollë dhe universe zhytëse';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Gurë të çmuar të fshehur me vlerësim të lartë që presin të zbulohen';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Menaxhoni sigurinë e llogarisë tuaj dhe preferencat e përdoruesit.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Fitoni nga veprat tuaja, përmirësoni statusin tuaj të autorit dhe bashkohuni në ngjarje.';

  @override
  String get toplulukEtkinlikler => 'Komuniteti & Ngjarjet';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Rregullat e platformës, kushtet e përdorimit dhe politikat e privatësisë.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Hyni në menaxhimin e sistemit, moderimin, financat dhe mjetet e ekspozimit.';

  @override
  String get kutuphane => 'Biblioteka';

  @override
  String get romanVeyaOykuKurgusuOlusturun =>
      'Krijo një roman ose tregim trillim';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Ky kanal është për sinjalizimet brenda aplikacionit.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Dërgon njoftime emoji bazuar në gjuhën e pajisjes.';

  @override
  String get addPeopleToRoom => 'Shto njerëz në dhomë';

  @override
  String get searchMembers1 => 'Kërko anëtarët';

  @override
  String get noAccessibleMembersFound => 'Nuk u gjetën anëtarë të aksesueshëm.';

  @override
  String get roomName => 'Emri i dhomës';

  @override
  String get categoryName => 'Emri i kategorisë';

  @override
  String get voiceRoomFree => 'Dhoma e zërit (falas)';

  @override
  String get imageUrlOptional => 'URL e imazhit (opsionale)';

  @override
  String get perdePitch => 'Katrani';

  @override
  String get syncStats => 'Sinkronizimi i statistikave';

  @override
  String get shareToChannel => 'Ndani në Kanal';

  @override
  String commentCountYorum(int count) {
    return '$count Komentet';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Tregime • $stories Ndjekësit';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Krijuar me Codex';
  }

  @override
  String priceCoinAy(String price) {
    return '$price Monedha/muaj';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes min';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Fjalë';
  }

  @override
  String durumStatus(String status) {
    return 'STATUSI: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'MADHËSIA LOGO: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'DATA: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Shkruani një etiketë dhe shtypni Enter';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Shkruani një emër karakteri dhe shtypni Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Seritë ekskluzive që mund t\'i lexoni vetëm në Codex';

  @override
  String codexWrappedYear(String year) {
    return 'Kodiku i mbështjellë $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 Kodiku i mbështjellë $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'Shënuesi $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'Unë jam $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ Sistemi i riparuar: $result';
  }

  @override
  String get varsayilan => 'PARALAKTUAR';

  @override
  String get ornBolum4tenDiyalog =>
      'P.sh., Një dialog i paharrueshëm nga Kapitulli 4...';

  @override
  String get profilFotografiSubtitle =>
      'Avatar rrethor që do të shfaqet në tregimet dhe komentet tuaja.';

  @override
  String get kapakFotografiSubtitle =>
      'Vizual i gjerë për t\'u shfaqur në krye të profilit tuaj. Rekomandohet: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName ju dhuroi kapitullin \"$senderName\"!';
  }

  @override
  String get birOkur => 'Një lexues';

  @override
  String get codysStudyo => 'CODY\'S STUDIO';

  @override
  String get yeniCodysTeaserOlustur => 'Krijo Teaser të Ri Cody';

  @override
  String get codysYayinla => 'Publikoni Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Publikoni Teaser-in e Cody në Explore';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Lidhja e historisë (opsionale)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Lidhni ngacmimin tuaj të Cody me një nga tregimet tuaja të publikuara.';

  @override
  String get alintiTeaserMetni => '2. Text & Teaser Text';

  @override
  String get yazarNotuAciklama =>
      '3. Shënim / Përshkrimi i autorit (Opsionale)';

  @override
  String get gorselDegradeTasarimi => '4. Visual & Gradient Design';

  @override
  String get bagimsizCodys => 'Independent Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Nuk keni asnjë histori të publikuar. Ju gjithashtu mund të publikoni Cody\'s në mënyrë të pavarur.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Ju duhet të identifikoheni për të ndarë një Cody\'s.';

  @override
  String get codysBasariylaYayinlandi => 'Cody\'s u botua me sukses! 🎉';

  @override
  String get codysOlusturCodex => 'Krijo Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Jeni i sigurt që dëshironi të fshini nyjen \"$title\"?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" u fshi.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Lexoni këtë histori të mahnitshme interaktive në aplikacionin Codex: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Shkruani një përshkrim të shkurtër për të mahnitur lexuesit. Ky është teksti i ekspozitës për historinë tuaj...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Fjalëkalimi nuk mund të krijohej: $error';
  }

  @override
  String get buradanBaslaUst => '1. FILLO KËTU';

  @override
  String get hikayeSonuUst => 'FUNDI I TREGIMIT';

  @override
  String get kararNoktasiUst => 'PIKA E VENDIMIT';

  @override
  String get son => 'fund';

  @override
  String get eksik => 'Mungon';

  @override
  String get baslikZorunlu => 'TITULLI *';

  @override
  String get kategoriZorunlu => 'KATEGORIA *';

  @override
  String get dilZorunlu => 'GJUHA *';

  @override
  String get hedefKitle => 'AUDIENCA e synuar';

  @override
  String get kapakResmiUst => 'FOTO KOPERTINE';

  @override
  String get orijinal => 'Origjinale';

  @override
  String get isimsizHikaye => 'Histori pa titull';

  @override
  String get azOnce => 'Vetëm tani';

  @override
  String get begen => 'si';

  @override
  String get yorum => 'Komentoni';

  @override
  String get hediye => 'Dhuratë';

  @override
  String get geri => 'Mbrapa';

  @override
  String get yetiskin => 'I pjekur';

  @override
  String get karakterler => 'Personazhet';

  @override
  String get evet => 'po';

  @override
  String get hayir => 'Nr';

  @override
  String get genel => 'Gjeneral';

  @override
  String get detaylar => 'Detajet';

  @override
  String get ayarlar => 'Cilësimet';

  @override
  String get yeniHikayeOlustur => 'Krijo histori të re';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Përcaktoni informacionin bazë të tregimit tuaj';

  @override
  String get anonim => 'Anonim';

  @override
  String get bolumlerUpper => 'KAPITULLI';

  @override
  String get yazarUpper => 'AUTORI';

  @override
  String get yorumlarUpper => 'KOMENTE';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'INTERAKTIV';

  @override
  String get goruntulenmeStat => 'Pamje';

  @override
  String get begeniStat => 'Pëlqimet';

  @override
  String get yorumStat => 'Komentet';

  @override
  String get kelimeStat => 'Fjalët';

  @override
  String get okumaStat => 'Koha e leximit';

  @override
  String get yayinTarihiLabel => 'Data e Publikimit';

  @override
  String get durumLabel => 'Statusi';

  @override
  String get dilLabel => 'Gjuha';

  @override
  String get telifLabel => 'E drejta e autorit';

  @override
  String get hedefKitleLabel => 'Audienca e synuar';

  @override
  String get kelimeSuffix => 'fjalët';

  @override
  String get dakikaSuffix => 'min';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return 'Kapitulli $number';
  }

  @override
  String get badgeOriginal => 'ORIGJINALE';

  @override
  String get readsCountSuffix => 'Lexon';

  @override
  String get likesCountSuffix => 'Pëlqimet';

  @override
  String get collectionNightReadsTitle => 'Nata Lexon';

  @override
  String get collectionNightReadsSubtitle =>
      'Histori zhytëse misterioze dhe thriller para gjumit';

  @override
  String get collectionEpicWorldsTitle => 'Botë epike';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Mbretëri magjike, dragonj dhe udhëtime legjendare';

  @override
  String get collectionHeartbeatTitle => 'Rrahjet e zemrës';

  @override
  String get collectionHeartbeatSubtitle =>
      'Romanca pasionante, takime të paharrueshme dhe emocione të forta';

  @override
  String get tagTrailers => '🎬 Trailers';

  @override
  String get tagAudio => '🎙️ Audio';

  @override
  String get tagNewDiscoveries => '✨ Zbulime të reja';

  @override
  String get startCodysFeed => 'Filloni Cody\'s Feed';

  @override
  String get firstChapter => 'Kapitulli 1';

  @override
  String get untitledBook => 'Libër pa titull';

  @override
  String get tagGlobal => 'globale';

  @override
  String get enYeni => 'Më të rejat';

  @override
  String get sonuc => 'Rezultatet';

  @override
  String get aboutUs => 'Rreth Nesh';

  @override
  String get rules => 'Rregullat e Komunitetit';

  @override
  String get contact => 'Kontakto & Mbështetje';

  @override
  String get legalNotice => 'Njoftim Ligjor';

  @override
  String get aboutUsTitle => 'Rreth Codex';

  @override
  String get aboutUsContent =>
      'MIRË SE VINI NË CODEX - E ARDHMJA E TREGIMIT DIGJITAL\n\n1. KUSH JEMI NE\nCodex është një platformë leximi ndërvepruese dhe shkrimi krijues i tregimeve të gjeneratës së ardhshme e krijuar për lexuesit dhe autorët në mbarë botën. Ne përziejmë dizajnin vizual gjithëpërfshirës, ​​mekanikën e zgjedhjes narrative të bazuar në degë, diskutimet në komunitet dhe fitimin e parave të krijuesve në një përvojë të pandërprerë ndër-platformë të disponueshme në Ueb, iOS dhe Android.\n\n2. PËRVOJA INTERAKTIVE TË LEXIMIT\n- Zgjedhjet e lexuesit: Formoni historinë në pikat kyçe të kryqëzimit dhe eksploroni përfundimet alternative.\n- Citate të shkurtra Cody: Zbuloni momente magjepsëse, citate dhe ngacmime të krijuara me karta gradienti të personalizuar.\n- Audio dhe rrëfim: Dëgjoni tregime me audio të pasur të rrëfimit dhe riprodhim zhytës të kolonës zanore.\n- Diskutime të drejtpërdrejta dhe komente në linjë: Lidhuni me lexuesit e tjerë pikërisht brenda paragrafëve të kapitullit.\n\n3. PËR SHKRIMITARËT DHE KRIJUESIT\n- Fitimi i parave nga krijuesi: Fitoni të ardhura nga tregimet tuaja përmes kyçjeve të kapitujve premium, bakshishit të lexuesve dhe abonimeve ekskluzive të autorëve.\n- Creator Studio: Hartoni histori, menaxhoni fletët e karaktereve, vendosni nyjet e degëve, gjurmoni analitikën dhe personalizoni çmimin e shkyçjes së kapitujve.\n- Shenjat e verifikuara të autorit: Krijoni reputacion, fitoni zbulueshmëri në tabelat në trend dhe tërheqni fitimet direkt në llogarinë tuaj bankare.\n\n4. AKSESUESHMËRIA GLOBAL\nCodex është lokalizuar në 60 gjuhë globale me përkthim të menjëhershëm dhe dizajn të përgjegjshëm në internet, duke fuqizuar tregimtarët dhe lexuesit në çdo kontinent.\n\nMisioni: Për të fuqizuar çdo zë për të treguar historinë e tyre dhe për t\'u ofruar lexuesve botë të pakufishme zhytëse.';

  @override
  String get communityRulesTitle =>
      'Udhëzimet e komunitetit dhe rregullat e përmbajtjes';

  @override
  String get communityRulesContent =>
      'UDHËZIMET DHE POLITIKAT E PËRMBAJTJES SË KOMUNITETIT CODEX\nPërditësimi i fundit: 2026\n\n1. RESPEKT DHE SIGURIA\nCodex është një komunitet mikpritës për shprehje krijuese. Ne mbajmë tolerancë zero për:\n- Ngacmimi, ngacmimi, kërcënimet ose gjuha e urrejtjes që synon racën, përkatësinë etnike, fenë, paaftësinë, gjininë ose orientimin seksual.\n- Doxxing, ndarja e të dhënave personale private ose imitimi i individëve ose krijuesve të tjerë.\n\n2. PRONESI INTELEKTUALE & PUNE ORIGJINALE\n- Ju ruani 100% të të drejtave tuaja të pronësisë intelektuale për tregimet origjinale të publikuara në Codex.\n- Plagjiatura, kopjimi, përkthimi pa leje të qartë ose ngarkimi i veprave të mbrojtura me të drejtë autori është rreptësisht i ndaluar.\n- Shkelja e përsëritur e të drejtës së autorit rezulton në pezullim të përhershëm të llogarisë dhe heqje të përmbajtjes.\n\n3. PËRMBAJTJE E PJEKUR DHE E NDJESHME\n- Tregimet që përmbajnë tema të pjekura (dhunë, romancë eksplicite, trillera psikologjikë) duhet të etiketohen siç duhet me etiketën 18+ Mature pas publikimit.\n- Përmbajtja e qartë e paetiketuar ose përmbajtja që përfshin dëmtim të të miturve do të fshihet menjëherë përgjithmonë.\n\n4. PËRDORIMI I DREJTË DHE SJELLJA E KOMUNITETIT\n- Mos postoni postime të padëshiruara për komente, tabela diskutimi ose lista leximi me lidhje promovuese ose përmbajtje të parëndësishme.\n- Manipulimi i metrikës së leximit, rritja artificiale e votave, ose botimi i llogarive është rreptësisht i ndaluar.';

  @override
  String get contactUsTitle => 'Kontakti dhe Qendra e Ndihmës';

  @override
  String get contactUsContent =>
      'KENI NEVOJË PËR NDIHMË APO KENI PYETJE? JEMI KËTU PËR JU\n\n1. EMAIL MBËSHTETJES ZYRTARE\nPër asistencë teknike, pyetje për llogari, pyetje për pagesa/portofol ose komente të përgjithshme:\n- Email: hello@codexstories.com\n- Koha tipike e përgjigjes: Brenda 24-48 orëve të punës.\n\n2. MBËSHTETJA E AUTORIT DHE VERIFIKIMIT\nNëse jeni një shkrimtar që aplikoni për statusin e distinktivit të verifikuar, partneritetin e të ardhurave nga abonimi ose pyetjet e kontratës:\n- Parashtesa e linjës së temës: [Mbështetje e autorit] ose [Kërkesë për verifikim]\n- Dërgo në: hello@codexstories.com\n\n3. NJOFTIMET PËR SHKERQJEN E TË DREJTAVE TË AUTORIT DHE DMCA\nNëse besoni se përmbajtja në Codex cenon të drejtat tuaja të autorit, ju lutemi jepni:\n- Identifikimi i veprës me të drejtë autori.\n- URL/Lidhja e materialit shkelës.\n- Dëshmia e pronësisë dhe informacioni i kontaktit.\n- Dërgo në: hello@codexstories.com me subjekt [DMCA Notice].\n\n4. SOCIALE DHE KOMUNITETI\nNdiqni kanalet tona zyrtare për përditësimet e platformës, konkurset e shkrimit dhe sfidat e leximit.';

  @override
  String get legalDisclosureFullContent =>
      'INFORMACION LIGJOR, POLITIKA E MONETIZIMIT DHE MOFIMI\nPërditësimi i fundit: 2026\n\n1. EKONOMIA E MONEDHAVE DIGJITALE\n- Monedhat e blera brenda Codex janë mallra virtuale brenda aplikacionit të përdorura ekskluzivisht për të zhbllokuar kapitujt premium, autorë bakshish dhe për të hyrë në përmbajtje ekskluzive.\n- Monedhat virtuale nuk mbajnë ekuivalent parash dhe nuk mund të rimbursohen ose transferohen jashtë platformës.\n\n2. FITIMET DHE TERHEQJET E WRITER\n- Shkrimtarët e verifikuar që fitojnë monedha përmes kapitujve të kyçur, lejeve të abonentit dhe bakshisheve mund të kërkojnë pagesa fiat nëpërmjet Writer Wallet.\n- Kërkesat për pagesë i nënshtrohen pragjeve minimale të tërheqjes, verifikimit standard të përpunimit dhe rregulloreve rajonale tatimore.\n\n3. TARIFA E PLATFORMËS DHE KOSTOT OPERATIVE\n- Codex ruan një tarifë standarde të platformës për të mbuluar infrastrukturën e serverit, ruajtjen e të dhënave cloud, komisionet e procesorit të pagesave dhe mirëmbajtjen e vazhdueshme të veçorive.\n\n4. HEQJA E PËRGJEGJËSISË\n- Të gjitha tregimet, komentet dhe diskutimet e krijuara nga përdoruesit përfaqësojnë vetëm pikëpamjet e autorëve të tyre përkatës.\n- Codex nuk garanton që shërbimi do të jetë i pandërprerë ose pa gabime, por përpiqet për besueshmëri maksimale dhe integritet të të dhënave.';

  @override
  String get webGuestBannerText =>
      'Ju lutemi identifikohuni për të lexuar tregime dhe kapituj mbi Codex.';

  @override
  String get storyPricingSettings => 'Cilësimet e çmimeve të tregimit';

  @override
  String get manageStory => 'Menaxhoni';

  @override
  String get notificationsSeoDesc =>
      'Qendra e Njoftimeve dhe Reagimeve të Codex.';

  @override
  String get notificationsSubtitle =>
      'Aktivitet në tregimet tuaja, ndërveprime leximi dhe njoftime në komunitet';

  @override
  String get markAllReadSuccess =>
      'Të gjitha njoftimet janë shënuar si të lexuara.';

  @override
  String get supportAndFeedback => 'Mbështetje & Feedback';

  @override
  String get noNotificationsYet => 'Nuk ka ende njoftime.';

  @override
  String get contactCodexTeam => 'Kontaktoni ekipin e Codex';

  @override
  String get contactCodexTeamDesc =>
      'Ndani komentet tuaja, idetë e veçorive ose problemet teknike me ne.';

  @override
  String get feedbackSentSuccess =>
      'Komentet tuaja janë dërguar me sukses. faleminderit!';

  @override
  String get loginToViewNotifications => 'Hyni për të parë njoftimet tuaja';

  @override
  String get leaderboardSeoDesc =>
      'Codex Leaderboard: Shkrimtarë të rangut më të mirë, vepra në trend dhe lexuesit më aktivë.';

  @override
  String get leaderboardSubtitle =>
      'Shkrimtarë të rangut më të lartë, vepra në trend dhe lexuesit më aktivë në Codex';

  @override
  String get metricReads => 'Lexon';

  @override
  String get liste => 'Lista';

  @override
  String get alinti => 'Citim';

  @override
  String get kategorilerVeKanallar => 'Kategoritë dhe kanalet';

  @override
  String get tartismaBaslatAciklama =>
      'Ndani mendimet tuaja me komunitetin, bëni pyetje ose diskutoni teori.';

  @override
  String get reklamKoduHtmlScript =>
      'Kodi i reklamës (HTML / Skript / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'për të publikuar shpejt';

  @override
  String get gundemdekiKonular => 'Temat në tendencë';

  @override
  String get ilkTartismayiSenBaslat =>
      'Këtu ende nuk është hapur asnjë temë. Bëhu i pari që fillon një diskutim!';

  @override
  String get etiketEkleHint => 'Shto etiketa (p.sh. #fantazi, #personazhe)...';

  @override
  String get tartismaIcerigi => 'Përmbajtja e diskutimit';

  @override
  String get hikayeBagla => 'Bashkangjit histori';

  @override
  String get reklamKoduHint =>
      'Ngjit kodin tuaj <script>...</script> ose <ins class=\'adsbygoogle\'>...</ins> këtu';

  @override
  String get inceleDetay => 'Eksploroni';

  @override
  String get sohbetlerdeAra => 'Kërko në chat...';

  @override
  String get bannerBaslik => 'Titulli i banerit';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Aktivizon vendosjen e reklamave vendase dhe të skripteve në të gjithë faqen e internetit.';

  @override
  String get saatOnce => 'orë më parë';

  @override
  String get lutfenBirBaslikGirin => 'Ju lutemi shkruani një titull';

  @override
  String get sponsorlu => 'Sponsorizuar';

  @override
  String get sponsorluIcerik => 'Përmbajtja e sponsorizuar';

  @override
  String get gorsel => 'Imazhi';

  @override
  String get kanallardaAra => 'Kërko në kanale...';

  @override
  String get sen => 'Ju';

  @override
  String get tartismaBasariylaOlusturuldu => 'Diskutimi u publikua me sukses!';

  @override
  String get oku => 'Lexoni';

  @override
  String get tartismaIcerikHint =>
      'Cilat janë mendimet tuaja? Shkruani detajet këtu...';

  @override
  String get hikayeSec => 'Zgjidhni një histori';

  @override
  String get tartismaBasligiHint =>
      'Shkruani një titull bindës duke përmbledhur temën kryesore...';

  @override
  String get sponsorluIcerikAciklama =>
      'Rekomandime të kuruara dhe njoftime të botuesve për komunitetin tonë.';

  @override
  String get baglantiPanoyaKopyalandi =>
      'Lidhja u kopjua në kujtesën e fragmenteve!';

  @override
  String get haftaninYazarlari => 'Shkrimtarët e javës';

  @override
  String get egik => 'Kursivë';

  @override
  String get birHataOlustu => 'Ndodhi një gabim';

  @override
  String get teoriVeInceleme => 'Teori & Rishikim';

  @override
  String get yenile => 'Rifresko';

  @override
  String get gorselEkle => 'Shto imazh';

  @override
  String get ayarlarBasariylaKaydedildi => 'Cilësimet u ruajtën me sukses!';

  @override
  String get lutfenBirIcerikGirin =>
      'Ju lutemi shkruani përmbajtjen e diskutimit';

  @override
  String get yazarlarYukleniyor => 'Shkrimtarët po ngarkohen...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Cilësimet e banderolave të personalizuara të sponsorit / promovimit';

  @override
  String get sonucBulunamadi => 'Nuk u gjet asnjë rezultat';

  @override
  String get ornekBannerAciklama =>
      'p.sh.: Zbuloni serialin tonë të ri të fantazisë tani!';

  @override
  String get yeniBirTartismaBaslat => 'Filloni një diskutim të ri';

  @override
  String get iptal => 'Anulo';

  @override
  String get dakikaOnce => 'minuta më parë';

  @override
  String get mesajlar => 'Mesazhet';

  @override
  String get toplulukKurallariKisa =>
      'Përdorni gjuhë respektuese, paralajmëroni për prishësit dhe respektoni të drejtat e autorit.';

  @override
  String get ornekBannerBaslik => 'p.sh.: Libri i veçuar i javës';

  @override
  String get birKanalSecin => 'Zgjidhni një kanal';

  @override
  String get reklamAyarlariniKaydet => 'Ruaj cilësimet e reklamave';

  @override
  String get bannerHedefBaglanti => 'Lidhja e objektivit të bannerit (URL)';

  @override
  String get kanallar => 'Kanalet';

  @override
  String get reklamlariEtkinlestir => 'Aktivizo reklamat';

  @override
  String get tartismaBasligi => 'Titulli i diskutimit';

  @override
  String get kalin => 'E guximshme';

  @override
  String get hikayeAraHint => 'Kërko titullin ose autorin e tregimit...';

  @override
  String get bagliHikaye => 'Historia e bashkangjitur';

  @override
  String get yeniBirSohbetBaslatin =>
      'Kërkoni ose përdorni butonin e mesazhit të ri për të filluar bisedën me një lexues ose shkrimtar.';

  @override
  String get tartismayiYayinla => 'Publikimi i Diskutimit';

  @override
  String get profil => 'Profili';

  @override
  String get yazarlikTavsiyesi => 'Këshilla për të shkruar';

  @override
  String get kod => 'Kodi';

  @override
  String get reklamYonetimi => 'Menaxhimi i reklamave';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Ndani mendimet, teoritë ose pyetjet tuaja me komunitetin...';

  @override
  String get reklamYonetimiAciklama =>
      'Konfiguro hapësirat e reklamave dhe sponsorizimeve në të gjithë faqen e internetit.';

  @override
  String get toplulukKurallari => 'Udhëzimet e komunitetit';

  @override
  String get hikayeHakkinda => 'Rreth Historisë';

  @override
  String get bannerAciklama => 'Përshkrimi i banerit';

  @override
  String get bannerGorselUrl => 'URL e imazhit të banerit';

  @override
  String get direktMesajlar => 'Mesazhe direkte';

  @override
  String get kesfet => 'Eksploroni';

  @override
  String get birSohbetSecin => 'Zgjidhni një Chat';

  @override
  String get pulseSixtyLanguagesLiterature => 'Letërsi në 60 Gjuhë';

  @override
  String get pulseAudioStoriesAndNarration => 'Tregime me Zë dhe Rrëfime';

  @override
  String get pulseInteractiveAndCoAuthored => 'Interaktive dhe me Shumë Autorë';

  @override
  String get pulseWriterAndReaderClubs => 'Klube të Shkrimtarëve dhe Lexuesve';

  @override
  String get appleSignInAdminTitle => 'Hyni me Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Shfaqni ose fshihni opsionin Hyni me Apple për përdoruesit e uebit dhe celularit.';

  @override
  String get secureAuthNote =>
      'Hyrje e sigurt dhe e koduar • Privatësia juaj është e mbrojtur';

  @override
  String get kitapKulubu => 'Klubi i librit';

  @override
  String get yazarlikTavsiyeleri => 'Këshilla për shkrim';

  @override
  String get karakterAnalizi => 'Analiza e personazheve';

  @override
  String get evrenTasarimi => 'Ndërtimi i botës';

  @override
  String get sesliHikayeler => 'Histori me zë';

  @override
  String get codexUyesi => 'Anëtar i Codex';

  @override
  String get tartisma => 'Diskutim';

  @override
  String get tumAkis => 'Të gjitha burimet';

  @override
  String get populerVeTrend => 'Popullore & Në trend';

  @override
  String get benimBasliklarim => 'Temat e mia';

  @override
  String get okur => 'Lexues';

  @override
  String get anladim => 'E KUPTOVA';

  @override
  String get baglantiyiKopyala => 'Kopjo lidhjen';

  @override
  String get tartisBaglantiKopyalandi =>
      'Lidhja e diskutimit u kopjua në kujtesën e fragmenteve!';

  @override
  String get buYorumuSilmekIstediginize =>
      'A jeni i sigurt që dëshironi ta fshini këtë koment?';

  @override
  String get yorumuSil => 'Fshi komentin';

  @override
  String get userProfileNotFoundDesc =>
      'Profili i përdoruesit që po kërkoni nuk ekziston ose është fshirë.';

  @override
  String get accountDeleted => 'Llogaria u fshi';

  @override
  String get accountDeletedDesc =>
      'Ky përdorues ka fshirë llogarinë e tij ose llogaria nuk është më aktive.';

  @override
  String get yazaraAboneOl => 'Abonohuni te autori';

  @override
  String get jetonPaketleri => 'Paketat e monedhave';

  @override
  String get codyBaglantisiKopyalandi =>
      'Lidhja e Cody\'s u kopjua në kujtesën e fragmenteve!';

  @override
  String get seckinIcerik => 'Përmbajtje premium';

  @override
  String get yazarProfilineGit => 'SHKO TE PROFILI';

  @override
  String get kayitliKitaplar => 'Tregime të ruajtura';

  @override
  String get kutuphanemdeAraHint => 'Kërko në bibliotekë (titull, autor)...';

  @override
  String get sonEklenenler => 'Të shtuara së fundmi';

  @override
  String get sonOkunanlar => 'Të lexuara së fundmi';

  @override
  String get dilVeBolge => 'Gjuha dhe rajoni';

  @override
  String get gorselIipucu => 'Këshillë për imazhin';

  @override
  String get galeriyiAc => 'Hap galerinë';

  @override
  String get versiyon => 'Versioni';

  @override
  String get bugunKatildin => 'U bashkua sot';

  @override
  String get bugunKatildi => 'U bashkua sot';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Ende nuk jeni abonuar te asnjë autor.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Mund të abonoheni te autorët tuaj të preferuar për t\'i mbështetur ata.';

  @override
  String get toplamAbonelik => 'Abonimet totale';

  @override
  String get sizeOzelAvantajlar => 'Përfitimet tuaja ekskluzive:';

  @override
  String get bolumOkundu => 'kapituj të lexuar';

  @override
  String get kararSorusu => 'Pyetje vendimmarrëse';

  @override
  String get kararSorusuOrnek => 'p.sh. A duhet Sarah të hapë derën?';

  @override
  String get henuzAbonenizBulunmuyor => 'Ende nuk keni abonentë.';

  @override
  String get satinAlAction => 'BLI';

  @override
  String get tumunuSatinAl => 'Bli të gjithë kapitujt';

  @override
  String get tumBolumleriTekSeferdeAc =>
      'Zhbllokoni të gjithë kapitujt menjëherë';

  @override
  String get tumBolumlerAcildi => 'Të gjithë kapitujt u zhbllokuan! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'Çmimet u përditësuan me sukses! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Vendosni çmimet e kapitujve dhe zhbllokimit në grup';

  @override
  String get yetersizBakiyeHata =>
      'Balancë e pamjaftueshme ose ndodhi një gabim.';

  @override
  String get readAction => 'Lexo';

  @override
  String get inceleAction => 'Shiko';

  @override
  String get yeniListeOlustur => 'Krijo listë të re';

  @override
  String get koleksiyonOlusturuldu => 'Koleksioni u krijua!';

  @override
  String get listeyiSil => 'Fshi listën';

  @override
  String get listeSilindi => 'Lista u fshi.';

  @override
  String get inLibrary => 'Në bibliotekë';

  @override
  String get addToLibrary => 'Shto në bibliotekë';

  @override
  String get harikaExclamation => 'Shkëlqyeshëm!';

  @override
  String get abonelereSunulanAvantajlar => 'Përfitimet për abonentët:';

  @override
  String get toplamAbone => 'Abonentët totalë';

  @override
  String get communityNewsHeadline => 'Pulsi i Komunitetit';

  @override
  String get communityLiveBadge => 'LIVE';

  @override
  String communityUserJoined(String name) {
    return '$name iu bashkua Codex! Mirë se vini! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name botoi librin e tij/saj të parë: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name ndau një tregim të ri: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» është në trend tani! 🔥';
  }

  @override
  String get communityJustNow => 'Pikërisht tani';

  @override
  String get communityViewAction => 'Shiko';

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
  String get exploreSubtitle => 'Zbuloni tregime, universe dhe autorë';

  @override
  String get popularGenres => 'Zhanret Popullore';

  @override
  String get genresCountSuffix => 'Zhanre';

  @override
  String get curatedBadge => 'E përzgjedhur';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'NË TREND';

  @override
  String get storyCountUnit => 'vepra';

  @override
  String get codexOriginalBadge => 'CODEX ORIGJINALE';

  @override
  String get newReleases => 'Publikime të Reja';

  @override
  String get popularAuthors => 'Autorë Popullorë';

  @override
  String get anonymousUser => 'Anonim';

  @override
  String get newBadge => 'E RE';

  @override
  String get chapterDecisionPoll => 'SONDAZH VENDIMMARRJE NË FUND TË KREUT';

  @override
  String get pollClosed => 'Përfunduar';

  @override
  String pollSubtitleDesc(int count) {
    return 'Autori mund të formësojë kreun tjetër sipas votave kryesore • $count vota';
  }

  @override
  String pollVoteCount(int count) {
    return '$count vota';
  }

  @override
  String get endOfChapterPollTitle =>
      'Sondazh vendimmarrje / parashikimi në fund të kreut';

  @override
  String get addEndOfChapterPoll => 'Shto sondazh në fund të kreut';

  @override
  String get endOfChapterPollDesc =>
      'Lexuesit mund të votojnë për zgjedhjet e historisë në fund të kreut.';

  @override
  String get updateChapterAndPollDesc =>
      'Përditëso ndryshimet dhe cilësimet e sondazhit.';

  @override
  String get pollBadge => 'Sondazh';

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
