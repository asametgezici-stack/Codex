// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get appName => 'Codex';

  @override
  String get codyTitle => 'Cody\'s';

  @override
  String get codySubtitle => 'Find nye historier ved at stryge';

  @override
  String get publish => 'Udgiv';

  @override
  String get selectStoryOptional => '1. Vælg historie (valgfrit)';

  @override
  String get noStoryNeeded =>
      'Du behøver ikke at linke dit indlæg til en historie.';

  @override
  String get independentPost => 'Uafhængig post';

  @override
  String get selectColor => 'Vælg Farve';

  @override
  String get sendMessage => 'Send som besked';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nJeg opdagede denne fantastiske Cody på Codex-appen! ✨\nDownload nu: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Opret Cody';

  @override
  String get livePreview => 'LIVE FORSIDE';

  @override
  String get quoteHint => 'Skriv et slående citat her...';

  @override
  String get gradientPresets => 'Forudindstillinger for gradient';

  @override
  String get codySuccess => 'Cody tilføjet med succes! 🎉';

  @override
  String get codyEmpty => 'Ingen Codys endnu.';

  @override
  String get saved => 'Gemt';

  @override
  String get savedTeasersSubtitle => 'Dine gemte indlæg';

  @override
  String get noSavedTeasers => 'Du har ikke gemt nogen indlæg endnu.';

  @override
  String get readingList => 'LÆSELISTE';

  @override
  String get premiumMembership => 'Premium medlemskab';

  @override
  String get premiumBenefit => 'Ubegrænset læsning og skrivning';

  @override
  String get readingHistory => 'Læsehistorie';

  @override
  String get coinStore => 'Møntforretning';

  @override
  String get dayMode => 'Dagstilstand';

  @override
  String get nightMode => 'Nattilstand';

  @override
  String get helpSupport => 'Hjælp & Support';

  @override
  String get shareApp => 'Del app';

  @override
  String get viewProfile => 'Se profil';

  @override
  String get shareAppText =>
      'Codex - Story Reading & Writing Platform\n\nOplev tusindvis af historier, skriv din egen!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Opdag';

  @override
  String get noDiscoverContent => 'Intet indhold at opdage endnu.';

  @override
  String sharedTeaser(String title) {
    return 'Delte en Cody: $title';
  }

  @override
  String sentTo(String name) {
    return 'Sendt til $name';
  }

  @override
  String get sendToFriend => 'Send til ven';

  @override
  String get searchFriend => 'Søg efter venner...';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Annuller';

  @override
  String get delete => 'Slet';

  @override
  String error(String errorMessage) {
    return 'Fejl: $errorMessage';
  }

  @override
  String get loading => 'Indlæser...';

  @override
  String get trendingStories => 'Trendende historier 🔥';

  @override
  String get bestOfWeek => 'Ugens bedste';

  @override
  String get bestOfWeekDesc => 'Mest læst i denne uge';

  @override
  String get hiddenGems => 'Skjulte ædelstene';

  @override
  String get hiddenGemsDesc => 'Venter på at blive opdaget';

  @override
  String get shortAndSweet => 'Kort og sødt';

  @override
  String get shortAndSweetDesc => 'Historier, du kan afslutte på én gang';

  @override
  String get featuredCollections => 'Udvalgte samlinger';

  @override
  String get freshAuthors => 'FRISKE FORFATTER 🌟';

  @override
  String get waitingToBeDiscovered => 'VENTER PÅ AT BLIVER OPDAGET 💎';

  @override
  String get whatsYourMood => 'Hvad er dit humør?';

  @override
  String get moodSad => 'Trist';

  @override
  String get moodExciting => 'Spændende';

  @override
  String get moodRomantic => 'Romantisk';

  @override
  String get moodScary => 'Skræmmende';

  @override
  String get moodRelaxing => 'Afslappende';

  @override
  String get moodMysterious => 'Mystisk';

  @override
  String get moodFunny => 'Sjovt';

  @override
  String get processing => 'Behandler...';

  @override
  String get save => 'Gem';

  @override
  String get update => 'Opdatering';

  @override
  String get add => 'Tilføj';

  @override
  String get close => 'Luk';

  @override
  String get send => 'Send';

  @override
  String get share => 'Del';

  @override
  String get message => 'Besked';

  @override
  String get linkCopied => 'Linket er kopieret til udklipsholderen';

  @override
  String get edit => 'Rediger';

  @override
  String get remove => 'Fjern';

  @override
  String get unknown => 'Ukendt';

  @override
  String get status => 'Status';

  @override
  String get reject => 'Afvis';

  @override
  String get pay => 'Betal';

  @override
  String get price => 'Pris';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nej';

  @override
  String get all => 'Alle';

  @override
  String loginFailed(String error) {
    return 'Login mislykkedes: $error';
  }

  @override
  String generalError(String message) {
    return 'Generel fejl: $message';
  }

  @override
  String get googleUser => 'Google bruger';

  @override
  String get defaultBioReader => 'Hej, jeg er ny læser!';

  @override
  String get defaultBioWriter => 'Hej, jeg er ny forfatter!';

  @override
  String get fillAllFields => 'Udfyld venligst alle felter.';

  @override
  String get ageRestrictionError =>
      'Du skal være mindst 13 år gammel for at bruge denne app.';

  @override
  String get unknownError => 'Der opstod en fejl, prøv venligst igen.';

  @override
  String get login => 'Log ind';

  @override
  String get signup => 'Tilmeld dig';

  @override
  String get email => 'E-mail';

  @override
  String get invalidEmail => 'Du har indtastet en ugyldig e-mailadresse.';

  @override
  String get username => 'Brugernavn';

  @override
  String get usernameHint => 'Eks: bogorm';

  @override
  String get usernameLengthError => 'Mindst 4 tegn.';

  @override
  String get usernameSpaceError => 'Kan ikke indeholde mellemrum.';

  @override
  String get password => 'Adgangskode';

  @override
  String get passwordLengthError => 'Mindst 6 tegn.';

  @override
  String get gender => 'Køn';

  @override
  String get female => 'Kvinde';

  @override
  String get male => 'Mand';

  @override
  String get preferNotToSay => 'Foretrækker ikke at sige';

  @override
  String get birthDate => 'Fødselsdato';

  @override
  String get select => 'Vælg';

  @override
  String get or => 'eller';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Har du ikke en konto? Tilmeld dig';

  @override
  String get haveAccountLogin => 'Har du allerede en konto? Log ind';

  @override
  String get oneLastStep => 'Et sidste skridt! 🎉';

  @override
  String get completeInfoToContinue =>
      'Udfyld dine oplysninger for at fortsætte.';

  @override
  String get chooseUsername => 'Vælg Brugernavn';

  @override
  String get completeRegistration => 'Fuldfør registrering';

  @override
  String get loginNeededTitle => 'Login påkrævet';

  @override
  String get loginNeededSubtitle =>
      'Du skal logge ind for at udføre denne handling.';

  @override
  String get signInWithGoogle => 'Log ind med Google';

  @override
  String get signInWithApple => 'Log ind med Apple';

  @override
  String get otherLoginOptions => 'Andre login-muligheder';

  @override
  String get writerPortal => 'SKRIVERENS PORTAL';

  @override
  String get continuingStories => 'LØBENDE';

  @override
  String get completedStories => 'FULDFØRT';

  @override
  String get saving => 'GEMMER...';

  @override
  String get storyPublished => 'HISTORIE UDGIVET!';

  @override
  String get draftCreated => 'UDKAST OPRETTET!';

  @override
  String get writeNewStory => 'SKRIV NY HISTORIE';

  @override
  String get noCompletedStories => 'Du har ingen færdige historier endnu.';

  @override
  String get noStoriesYet => 'Du har ingen historier endnu.';

  @override
  String get untitled => 'UDEN TITEL';

  @override
  String get draft => 'UDKAST';

  @override
  String get createNewStory => 'OPRET NY HISTORIE';

  @override
  String get create => 'OPRET';

  @override
  String get selectCover => 'VÆLG DÆKSEL';

  @override
  String get storyTitleLabel => 'HISTORIETITEL';

  @override
  String get categoriesLabel => 'KATEGORIER (VÆLG KUN 1)';

  @override
  String get selectCategory => 'VÆLG KATEGORI';

  @override
  String get selectCategorySingle => 'VÆLG KATEGORI (KUN 1)';

  @override
  String get heroes => 'HELTE';

  @override
  String get addCharacterName => 'TILFØJ KARAKTERNAVN';

  @override
  String get targetAudience => 'MÅL PUBLIKUM';

  @override
  String get adultLabel => 'VOKSEN (18+)';

  @override
  String get descriptionIntro => 'BESKRIVELSE / INTRO';

  @override
  String get writeIntroWithAI => 'Skriv intro med AI';

  @override
  String get summaryHint =>
      'Skriv en introduktion eller et resumé, der fanger læserne...';

  @override
  String get addTagHint => 'Tilføj tag (tryk på Enter)';

  @override
  String get copyrights => 'COPYRIGHTS';

  @override
  String get copyrightType => 'COPYRIGHT TYPE';

  @override
  String get allRightsReserved => 'Alle rettigheder forbeholdes';

  @override
  String get allRightsReservedDesc =>
      'Forfatteren ejer alle rettigheder til dette værk. Ingen del af den må gengives uden tilladelse.';

  @override
  String get publicDomain => 'Offentligt domæne';

  @override
  String get publicDomainDesc =>
      'Dette værk er fri for copyright-begrænsninger. Alle kan bruge, ændre og distribuere det.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (tilskrivning)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Andre kan dele og tilpasse dette værk, så længe de giver passende kredit til forfatteren.';

  @override
  String get creativeCommonsNonCommercial =>
      'Creative Commons (ikke-kommerciel)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Andre kan dele og tilpasse dette arbejde udelukkende til ikke-kommercielle formål med kredit.';

  @override
  String get copyrightAccept =>
      'Jeg har læst ophavsretsreglerne, og jeg accepterer, at min historie er original.';

  @override
  String get aiRequirementWarning =>
      'Indtast venligst titel, kategori og mindst én karakter for AI.';

  @override
  String get aiGenerating => 'AI skriver historieintroen... 🤖';

  @override
  String get introCreated => 'Intro oprettet! ✨';

  @override
  String get aiNoResponse => 'AI kunne ikke svare.';

  @override
  String get draftManagement => 'UDKAST TIL LEDELSE';

  @override
  String get published => 'UDGIVET';

  @override
  String get completed => 'FULDFØRT';

  @override
  String get storyCompletedMsg =>
      'Historien vil blive markeret som FULDFØRT.\nDette viser, at historien er færdig, og at der ikke kommer nye kapitler.\n\nHistorien flyttes til fanen \'Udført\'.';

  @override
  String get storyContinuingMsg =>
      'Historien vil blive markeret som PÅGÅENDE og flyttet til fanen \'Igangværende\'.';

  @override
  String get completeStoryQuestion => 'Fuldstændig historie?';

  @override
  String get continueStoryQuestion => 'Vil du fortsætte historien?';

  @override
  String get storyCompletedSuccess => 'Historien færdig! 🎉';

  @override
  String get storyReactivated => 'Historien er genaktiveret.';

  @override
  String get editStoryDetails => 'Rediger historiedetaljer';

  @override
  String get isStoryPaidQuestion => 'Vil denne historie blive betalt?';

  @override
  String get publishing => 'Udgiver...';

  @override
  String get storyPublishedSuccess => 'Historie udgivet!';

  @override
  String get chapterUpdated => 'Kapitel opdateret!';

  @override
  String get chapterAdded => 'Kapitel tilføjet';

  @override
  String get wordCountBonus => '🌟 1000+ ord! Optjente point.';

  @override
  String get chapterDeleted => 'Kapitel slettet.';

  @override
  String get deleteStoryQuestion => 'SLETTE HISTORIE?';

  @override
  String get deleteStoryWarning =>
      'Denne handling kan ikke fortrydes.\n\n- Historien slettes fra databasen.\n- Alle kapitler vil blive slettet.\n- Det bliver fjernet fra læsernes biblioteker.\n\nEr du sikker?';

  @override
  String get yesDelete => 'Ja, Slet';

  @override
  String get generalStats => 'GENEREL STATISTIK';

  @override
  String get totalWords => 'ALT ORD';

  @override
  String get totalComments => 'I ALT KOMMENTARER';

  @override
  String get totalLikes => 'ALT LIKES';

  @override
  String get readDuration => 'LÆS VARIGHED';

  @override
  String get chapterInteractionAnalysis => 'KAPITEL INTERAKTIONSANALYSE';

  @override
  String get mostRatedChapter => 'MEST VURDET KAPITEL';

  @override
  String get mostCommentedChapter => 'MEST KOMMENTEREDE KAPITEL';

  @override
  String get scopeAnalysis => 'OMFANGSANALYSE';

  @override
  String get longestChapter => 'LÆNGSTE KAPITEL';

  @override
  String get shortestChapter => 'KORTESTE KAPITEL';

  @override
  String get noData => 'Ingen data';

  @override
  String get noChaptersAdded => 'INGEN KAPITEL TILFØJET ENDNU.';

  @override
  String get scheduled => 'PLANLAGT';

  @override
  String get publishToAddChapters =>
      'UDGIV HISTORIE FØRST FOR AT TILFØJE KAPITEL.';

  @override
  String get writeNewChapter => 'SKRIV NYT KAPITEL';

  @override
  String get untitledChapter => 'Unavngivet kapitel';

  @override
  String get editorLoadError => 'Fejl ved indlæsning af editor';

  @override
  String get chapterUpper => 'KAPITEL';

  @override
  String get aiWriterAssistant => '✨ AI Writer Assistant';

  @override
  String get continueStory => 'Fortsæt historie';

  @override
  String get aiContinueDesc => 'Analyserer tidligere kapitler og fortsætter.';

  @override
  String get createDraftScene => 'Opret udkast/scene';

  @override
  String get aiDraftDesc => 'Giv emne og karakterer, generer scene.';

  @override
  String get fixGrammar => 'Rette grammatik og flow';

  @override
  String get aiFixDesc => 'Redigerer den aktuelle tekst.';

  @override
  String get sceneCreator => 'Scene skaber';

  @override
  String get sceneTopic => 'Scene emne / begivenhed';

  @override
  String get sceneTopicHint => 'Eks: Ahmed finder en gammel kiste...';

  @override
  String get sceneCharacters => 'Karakterer i scene';

  @override
  String get sceneCharactersHint => 'Eks: Ahmed, Ayse...';

  @override
  String get aiReadingHistory => 'Læser tidligere kapitler og fortsætter... 📖';

  @override
  String get storyContinued => 'Historien fortsatte! ✨';

  @override
  String get turkish => 'tyrkisk';

  @override
  String get english => 'engelsk';

  @override
  String get russian => 'russisk';

  @override
  String get german => 'tysk';

  @override
  String get french => 'fransk';

  @override
  String get spanish => 'spansk';

  @override
  String get italian => 'italiensk';

  @override
  String get aiThinking => 'AI tænker... 🤖';

  @override
  String get added => 'Tilføjet';

  @override
  String get aiResults => 'AI-resultater';

  @override
  String get publishingOptions => 'Udgivelsesmuligheder';

  @override
  String get publishNow => 'Udgiv nu';

  @override
  String get publishNowDesc => 'Kapitel bliver synligt med det samme.';

  @override
  String get schedulePublish => 'Planlæg udgivelse';

  @override
  String get schedulePublishDesc => 'Rul for at vælge dato og klokkeslæt.';

  @override
  String get selectDate => 'Vælg dato';

  @override
  String get deleteChapter => 'Slet kapitel';

  @override
  String get deleteChapterConfirm =>
      'Er du sikker på, at du vil slette dette kapitel?';

  @override
  String get draftSaved => 'Kladde er gemt.';

  @override
  String get editChapter => 'Rediger kapitel';

  @override
  String get newChapter => 'Nyt kapitel';

  @override
  String get chapterTitleLabel => 'Kapiteltitel';

  @override
  String wordCount(int count) {
    return '$count Ord';
  }

  @override
  String get attention => 'OBS!';

  @override
  String get seederWarning =>
      'Dette vil tilføje 50 brugere og hundredvis af historier til databasen. Fortsætte?';

  @override
  String get seederSuccess => 'Testdata oprettet med succes!';

  @override
  String get fixingData => 'Retter data... Vent venligst.';

  @override
  String get dataFixed => 'Data blev rettet! Du kan søge nu.';

  @override
  String get logoUpdated => 'LOGO OPDATERET!';

  @override
  String get logoReset => 'NULSTIL TIL STANDARDLOGO.';

  @override
  String get paymentSuccess => 'BETALING LYKKES.';

  @override
  String get requestRejected => 'ANMODNING AFVISET';

  @override
  String get userVerified => 'BRUGERBEKRÆFTET! BLÅT FLOT GIvet.';

  @override
  String get featuredLimitError => 'DU KAN KUN TILFØJE 5 BØGER TIL AT UDVISE.';

  @override
  String get addedToFeatured => 'BOG TILFØJET TIL UDVISNING!';

  @override
  String get removedFromFeatured => 'BOGEN FJERNET FRA UDSTILLING!';

  @override
  String get addNewPackage => 'TILFØJ NY PAKKE';

  @override
  String get editPackage => 'REDIGER PAKKE';

  @override
  String get coinAmountHint => 'MØNTBELØB (EX: 100)';

  @override
  String get priceHint => 'PRIS (TL) (EX: 39,99)';

  @override
  String get deleteConfirmation => 'Slet bekræftelse';

  @override
  String get packageDeleteWarning => 'DENNE PAKKE FJERNES FRA BUTIKKEN.';

  @override
  String get adminPanel => 'ADMIN PANEL';

  @override
  String get dashboard => 'DASHBOARD';

  @override
  String get sales => 'SALG';

  @override
  String get payments => 'BETALINGER';

  @override
  String get approvals => 'GODKENDELSER';

  @override
  String get store => 'BUTIK';

  @override
  String get showcase => 'UDVISNING';

  @override
  String get settings => 'INDSTILLINGER';

  @override
  String get generalStatus => 'GENEREL STATUS';

  @override
  String get totalRevenue => 'SAMLET OMSÆTNING';

  @override
  String get totalExpense => 'SAMLEDE UDGIFTER';

  @override
  String get netProfit => 'NETTORESULTAT';

  @override
  String get totalSales => 'SAMLET SALG';

  @override
  String get paidRequests => 'BETALTE ANMODNINGER';

  @override
  String get databaseTools => 'DATABASEVÆRKTØJER';

  @override
  String get createTestData => 'OPRET TESTDATA (50 BRUGERE)';

  @override
  String get fixData => 'RETS EKSISTERENDE DATA (Tilføj søgeord)';

  @override
  String get searchNameOrEmail => 'SØG NAVN ELLER EMAIL';

  @override
  String get noRecordFound => 'INGEN REGISTRATION FUNDET.';

  @override
  String get noRequests => 'INGEN APPEL.';

  @override
  String get noPendingRequests => 'INGEN AFVENTENDE APPEL.';

  @override
  String get noEmail => 'INGEN EMAIL';

  @override
  String get noPackagesAdd => 'INGEN PAKKER. TILFØJ (+)';

  @override
  String get codexCoin => 'CODEX MØNT';

  @override
  String get searchBookTitle => 'SØG BOGEN TITEL...';

  @override
  String get bookNotFound => 'BOGEN IKKE FUNDET.';

  @override
  String showcaseNumber(int number) {
    return 'Udstillingsnummer: $number';
  }

  @override
  String get addToShowcase => 'TILFØJ TIL UDVISNING';

  @override
  String get full5of5 => 'FULD (5/5)';

  @override
  String get appearanceLogo => 'UDSEENDE & LOGO';

  @override
  String get currentLogo => 'AKTUELLE LOGO';

  @override
  String get uploadLogo => 'UPLOAD LOGO';

  @override
  String get resetToDefault => 'NULSTIL TIL STANDARD';

  @override
  String logoSize(int size) {
    return 'LOGO STØRRELSE: ${size}px';
  }

  @override
  String get themeColors => 'TEMA FARVER';

  @override
  String get primaryColor => 'Primær farve';

  @override
  String get backgroundColor => 'BAGGRUNDSFARVE';

  @override
  String get pickColor => 'Vælg farve';

  @override
  String get editorsChoice => 'REDAKTØRENS VALG';

  @override
  String get readNow => 'LÆS NU';

  @override
  String get storiesOfTheDay => 'DAGENS HISTORIER 📅';

  @override
  String get completedStoriesSection => 'FULDFØRTE HISTORIER ✅';

  @override
  String get codexPicks => 'CODEX PICKS ✨';

  @override
  String get immersiveStories => 'IMMERSIVE HISTORIER 😲';

  @override
  String get codexOriginals => 'CODEX ORIGINALER';

  @override
  String get popularTrend => 'POPULÆR OG TRENDING';

  @override
  String get browseCategories => 'GENNEMSE KATEGORIER';

  @override
  String get homeTab => 'Hjem';

  @override
  String get exploreTab => 'UDFORSK';

  @override
  String get writeTab => 'Skriv';

  @override
  String get libraryTab => 'BIBLIOTEK';

  @override
  String get profileTab => 'PROFIL';

  @override
  String get codexAiEnabled => 'CODEX AI AKTIVERET';

  @override
  String get aiRequirementTitle => '💡 Systemkrav';

  @override
  String get aiRequirementBody =>
      'Codex AI er en højtydende intelligens, der tillader interaktion i realtid med historiekarakterer. For den bedste oplevelse anbefaler vi følgende specifikationer:';

  @override
  String get aiWarningRisk =>
      '⚠️ Advarsel: Enheder under kravene kan opleve forsinkelse eller uventede nedbrud.';

  @override
  String get aiMinRam => '• Minimum 4 GB RAM (6 GB+ anbefales)';

  @override
  String get aiGpuRequired => '• GPU med OpenCL-understøttelse';

  @override
  String get startAiChat => 'Start AI Chat';

  @override
  String get writersOfWeek => 'UGENS FORRETTER';

  @override
  String get mostActive => 'MEST AKTIVE';

  @override
  String get continueReading => 'FORTSÆT AT LÆSE';

  @override
  String get whereYouLeftOff => 'Hvor du slap';

  @override
  String get noStories => 'Ingen historier endnu.';

  @override
  String get writersFlow => 'Writers\' Flow';

  @override
  String get storyDownloading => 'Historien downloader...';

  @override
  String get downloadComplete => 'Download fuldført!';

  @override
  String get deleteConfirmationTitle => 'Vil du slette?';

  @override
  String get deleteConfirmationBody =>
      'Denne historie vil blive slettet fra din enhed.';

  @override
  String get downloadsDeleted => 'Downloads slettet.';

  @override
  String get addedToLibrary => 'Tilføjet til biblioteket!';

  @override
  String get removedFromLibrary => 'Fjernet fra biblioteket.';

  @override
  String get offlineWarning => 'Intet internet og historie ikke downloadet.';

  @override
  String get offlineSelectChapter =>
      'Offline tilstand: Vælg venligst et kapitel.';

  @override
  String get noChapters => 'Ingen kapitler endnu.';

  @override
  String get chapter => 'Kapitel';

  @override
  String get chapters => 'kapitler';

  @override
  String get chapterNotDownloaded => 'Dette kapitel er ikke downloadet!';

  @override
  String get lockedChapter => 'Låst kapitel';

  @override
  String get lockedContentWarning =>
      'Dette er et Codex Original-indhold. Du skal låse op for at læse.';

  @override
  String get unlock => 'Lås op';

  @override
  String get unlockCost => 'Pris: 5 mønter';

  @override
  String get chapterUnlockedEnjoy => 'Kapitel ulåst! Nyde.';

  @override
  String get insufficientCoins => 'Utilstrækkelige mønter';

  @override
  String get insufficientCoinsBody => 'Du har ikke balance nok. Gå i butik?';

  @override
  String get goToStore => 'Gå til butik';

  @override
  String get tipSent => 'Tip sendt!';

  @override
  String get supportAuthor => 'Support forfatter';

  @override
  String get supportAuthorBody =>
      'Hvis du kunne lide denne historie, kan du sende mønter for at støtte forfatteren.';

  @override
  String get likes => 'Synes godt om';

  @override
  String get comments => 'Kommentarer';

  @override
  String get views => 'visninger';

  @override
  String get readingTime => 'min læst';

  @override
  String get offlineMode => 'Offline tilstand';

  @override
  String get storyDownloadedOfflineMsg =>
      'Denne historie er downloadet. Du kan begynde at læse.';

  @override
  String get deleteOfflineData => 'Slet historie (offlinedata)';

  @override
  String get noInternetOrStoryNotFound =>
      'Intet internet eller historie blev ikke fundet.';

  @override
  String get author => 'Forfatter';

  @override
  String get noSummary => 'Ingen opsummering.';

  @override
  String get summary => 'Resumé';

  @override
  String get characters => 'Helte';

  @override
  String get adultWarning => 'VOKSEN (18+)';

  @override
  String get general => 'Generelt';

  @override
  String get copyrightUnknown => 'Copyright ukendt';

  @override
  String get startReading => 'Begynd at læse';

  @override
  String get youMayAlsoLike => 'Du kan også lide';

  @override
  String get cost5Coins => 'Pris: 5 mønter';

  @override
  String get chapterUnlockedMsg => 'Kapitel ulåst! Nyde.';

  @override
  String get tipSentMsg => 'Tip sendt!';

  @override
  String get downloadCompleteMsg => 'Download fuldført!';

  @override
  String get insufficientBalance => 'UTILSTRÆKKELIG BALANCE';

  @override
  String get tipSentSuccess => 'TIP SENDT! 🎉';

  @override
  String get chapterLockedTitle => 'Kapitel låst';

  @override
  String get chapterLockedDesc =>
      'Du skal låse dette Codex Original-kapitel op for at læse.';

  @override
  String get unlockWith5Coins => 'Lås op med 5 mønter';

  @override
  String get addInlineComment => 'Tilføj indlejret kommentar';

  @override
  String get commentedText => 'Kommenteret tekst:';

  @override
  String get yourComment => 'Din kommentar:';

  @override
  String get writeYourOpinion => 'Skriv din mening...';

  @override
  String get saveComment => 'Gem kommentar';

  @override
  String get inlineCommentSaved => 'Indlejret kommentar gemt!';

  @override
  String get chapterComments => 'Kapitelkommentarer';

  @override
  String get inlineComments => 'Indlejrede kommentarer';

  @override
  String get beFirstToComment => 'Vær den første til at kommentere!';

  @override
  String get noInlineComments =>
      'Ingen indlejrede kommentarer endnu. Vælg tekst for at tilføje en!';

  @override
  String get writeChapterComment => 'Skriv din kommentar...';

  @override
  String get commentSent => 'Kommentar sendt!';

  @override
  String get appearanceSettings => 'Indstillinger for udseende';

  @override
  String get theme => 'Tema';

  @override
  String get dayTheme => 'dag';

  @override
  String get sepiaTheme => 'Sepia';

  @override
  String get nightTheme => 'Nat';

  @override
  String get fontSize => 'Skriftstørrelse';

  @override
  String get fontType => 'Skrifttype';

  @override
  String get defaultFont => 'Standard';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Monospace';

  @override
  String get supportWriterTitle => 'STØT SKRIVER 🎁';

  @override
  String get supportWriterDesc => 'Send mønter for at takke forfatteren.';

  @override
  String get editProfile => 'REDIGER PROFIL';

  @override
  String get setProfilePic => 'Indstil profilbillede';

  @override
  String get setCoverPic => 'Sæt forsidebillede';

  @override
  String get usernameError =>
      'Brugernavn skal være på mindst 4 tegn og ingen mellemrum.';

  @override
  String get basicInfo => 'GRUNDLÆGGENDE INFO';

  @override
  String get displayName => 'DISPLAYNAVN';

  @override
  String get usernameLabel => 'BRUGERNAVN';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'DETALJER';

  @override
  String get location => 'BELIGGENHED';

  @override
  String get birthDateLabel => 'FØDSELSDATO (DD-MM-ÅÅÅÅ)';

  @override
  String get writingStyle => 'Skrivestil';

  @override
  String get website => 'WEBSITE';

  @override
  String get favGenre => 'Yndlingsgenre';

  @override
  String get updateFullStory => 'Opdater hele historien';

  @override
  String get updated => 'Opdateret!';

  @override
  String get writerWallet => 'Writer Wallet 💰';

  @override
  String get pleaseLogin => 'Log venligst ind.';

  @override
  String get walletNotFound => 'Wallet-data blev ikke fundet.';

  @override
  String get activateWallet => 'Aktiver Wallet';

  @override
  String get totalEarnings => 'Samlet indtjening';

  @override
  String get earned => 'Optjent';

  @override
  String get commission => 'Kommissionen';

  @override
  String get net => 'netto';

  @override
  String get withdrawMoney => 'Hæv penge';

  @override
  String get lastTransactions => 'Sidste transaktioner';

  @override
  String get noTransactions => 'Ingen transaktioner endnu.';

  @override
  String get boughtChapter => 'købte et kapitel';

  @override
  String get withdrawalRequest => 'Anmodning om tilbagetrækning';

  @override
  String withdrawableAmount(double amount) {
    return 'Kan trækkes tilbage: $amount ₺';
  }

  @override
  String get fullName => 'Fuldt navn';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Beløb (TL)';

  @override
  String get submitRequest => 'Indsend anmodning';

  @override
  String get requestReceived => 'Anmodning om tilbagetrækning modtaget!';

  @override
  String get newFollower => 'Ny følger 🎉';

  @override
  String get startedFollowingYou => 'begyndte at følge dig!';

  @override
  String get unfollow => 'FØLG AF';

  @override
  String get follow => 'Følg med';

  @override
  String get weeklyRank => 'UGENTLIG RANK';

  @override
  String youAreRanked(int rank) {
    return 'DU ER RANGET #$rank';
  }

  @override
  String get readingStats => 'LÆSE STATISTIK';

  @override
  String get words => 'ORD';

  @override
  String get books => 'BØGER';

  @override
  String get points => 'PUNKTER';

  @override
  String get streak => 'STREAK';

  @override
  String get badgeCollection => 'MÆRKESAMLING';

  @override
  String get favGenres => 'FAVORITGENRE';

  @override
  String get viewTable => 'SE TABEL';

  @override
  String get stories => 'HISTORIER';

  @override
  String get boards => 'BÆLDER';

  @override
  String get achievements => 'RESULTATER';

  @override
  String get about => 'OM';

  @override
  String get addNewPhoto => 'TILFØJ NYT FOTO';

  @override
  String get uploading => 'Uploader...';

  @override
  String get boardEmpty => 'BORD TOM';

  @override
  String get sharePhoto => 'DEL FOTO';

  @override
  String get writeDescription => 'Skriv beskrivelse...';

  @override
  String get fastUploadStarted => 'Hurtig upload startet...';

  @override
  String get success => 'SUCCES!';

  @override
  String get deletePhotoWarning =>
      'Dette billede slettes permanent fra dit board.';

  @override
  String get photoDeleted => 'Foto slettet.';

  @override
  String get wordHunter => 'ORDJÆGER';

  @override
  String get chapterBeast => 'KAPITEL DYR';

  @override
  String get masterWriter => 'MESTERSKRIFTVER';

  @override
  String get wordWizard => 'ORD WIZARD';

  @override
  String get commentator => 'KOMMENTATOR';

  @override
  String get critic => 'KRITIKKER';

  @override
  String get phenomenon => 'FÆNOMEN';

  @override
  String get explorer => 'EXPLORER';

  @override
  String get streakCatcher => 'STREAK FANGER';

  @override
  String get librarian => 'BIBLIOTEKAR';

  @override
  String noStoriesInCat(String category) {
    return 'Ingen historier i \'$category\'.';
  }

  @override
  String get messages => 'Beskeder';

  @override
  String get noMessagesYet => 'Ingen beskeder endnu.';

  @override
  String get searchUser => 'Søg bruger...';

  @override
  String get userNotFound => 'Bruger ikke fundet';

  @override
  String get noChatHistory => 'Ingen historie. Sig hej! 👋';

  @override
  String get photoMessage => '📷 Foto';

  @override
  String get writeMessage => 'Skriv besked...';

  @override
  String get rooms => 'Værelser';

  @override
  String get pinnedMessages => 'Fastgjorte meddelelser';

  @override
  String slowModeHint(int count) {
    return 'Langsom tilstand aktiv (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Besked i $roomName...';
  }

  @override
  String get searchMessagesHint => 'Søg i beskeder...';

  @override
  String get channelType => 'Kanaltype';

  @override
  String get generalChannel => 'Generelt (alle kan skrive)';

  @override
  String get announcementChannel => 'Annoncekanal';

  @override
  String get onlyAdminsCanPost => 'Kun administratorer kan skrive.';

  @override
  String get channelName => 'Kanalnavn';

  @override
  String get readingBuddy => 'Læsekammerat';

  @override
  String get matchModeClosed => 'Match Mode Lukket';

  @override
  String get matchModeDesc =>
      'Aktiver matchsystem for at møde folk, der læser samme bøger som dig.\n\nDine billeder og interesser vil fungere som dit kort.';

  @override
  String get startMatching => 'Begynd at matche';

  @override
  String get whoAreYouLookingFor => 'Hvem leder du efter?';

  @override
  String get everyone => 'Alle sammen';

  @override
  String get matchFound => '🔥 MATCH FUNDET!';

  @override
  String matchedWith(String name) {
    return 'Du matchede med $name!';
  }

  @override
  String get startChattingDesc =>
      'Du kan begynde at chatte på skærmen Beskeder.';

  @override
  String get keepSwiping => 'Fortsæt med at stryge';

  @override
  String get writeMessageBtn => 'Skriv besked';

  @override
  String get noOneLeft => 'Ingen kampe tilbage for nu.';

  @override
  String noOneInCat(String category) {
    return 'Ingen fundet i $category.';
  }

  @override
  String get resetHistoryRetry => 'Nulstil historik og prøv igen';

  @override
  String get sameBookReason => 'Læser samme bog 📖';

  @override
  String get commonInterestsReason => 'Fælles interesser 🎭';

  @override
  String get discoverNewReason => 'Opdag en ny 👋';

  @override
  String get myLibrary => 'MIT BIBLIOTEK';

  @override
  String get downloads => 'DOWNLOADS';

  @override
  String get libraryEmpty =>
      'Biblioteket er tomt.\nTilføj historier fra Udforsk!';

  @override
  String get downloadsEmpty =>
      'Ingen downloads.\nDu kan downloade fra historiedetaljer.';

  @override
  String get deletingAllNotifications => 'Sletter alle notifikationer...';

  @override
  String get noNotificationsToDelete => 'Ingen notifikationer at slette.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count meddelelser slettet.';
  }

  @override
  String deleteError(String error) {
    return 'Fejl ved sletning: $error';
  }

  @override
  String get notifications => 'Meddelelser';

  @override
  String get deleteAllConfirm => 'Slet alle';

  @override
  String get deleteAllWarning =>
      'Alle notifikationer vil blive slettet. Er du sikker?';

  @override
  String get profileInfoMissing =>
      'Profiloplysninger mangler. Notifikationsregistreringsfejl.';

  @override
  String get noNotifications => 'Ingen notifikationer endnu.';

  @override
  String get newChapterPrefix => 'Nyt kapitel:';

  @override
  String get newInlineCommentTitle => 'Ny inline kommentar 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name kommenterede dit valg.';
  }

  @override
  String get deleteAccountWarning =>
      'Hvis du logger ind inden for 30 dage, kan du gendanne din konto.\nEfter 30 dage vil alle data blive SLETTET PERMANENT.';

  @override
  String get continueBtn => 'FORTSÆT';

  @override
  String get securityCheck => 'SIKKERHEDSKONTROL';

  @override
  String get enterPasswordConfirm =>
      'Indtast venligst adgangskoden for at bekræfte.';

  @override
  String get verificationRequest => 'VERIFIKATIONSANMODNING';

  @override
  String get verificationRequestDesc =>
      'Bekræfter du, at din konto er original og bemærkelsesværdig?\n\nEn anmodning vil blive oprettet i Admin Panel.';

  @override
  String get submitApplication => 'INDSEND ANSØGNING';

  @override
  String get applicationSent => 'Ansøgning sendt med succes!';

  @override
  String get verifiedAccount => 'VERIFICERET KONTO';

  @override
  String get applicationUnderReview => 'ANSØGNING UNDER GENNEMGANG';

  @override
  String get requestVerification => 'ANMOD TIL VERIFIKATION';

  @override
  String get account => 'KONTO';

  @override
  String get logout => 'LOG UD';

  @override
  String get codexStore => 'Codex Store 💎';

  @override
  String get webPaymentNotSupported => 'Webbetaling understøttes ikke';

  @override
  String get useMobileForCoins =>
      'Brug venligst vores mobilapp til at købe mønter eller se annoncer.';

  @override
  String get paymentFailed => 'Betaling mislykkedes.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Succes! $amount Mønter indlæst.';
  }

  @override
  String get freeCoin => 'Gratis mønt';

  @override
  String get watchAdEarnCoin => 'Se annoncen, tjen 1 mønt!';

  @override
  String get watch => 'SE';

  @override
  String get googlePlayPackages => 'Google Play-pakker';

  @override
  String get appStorePackages => 'App Store-pakker';

  @override
  String get productNotFound => 'Produkt ikke fundet.';

  @override
  String get storeConnectionFailed => 'Butiksforbindelse mislykkedes.';

  @override
  String get leaderboard => 'Leaderboard 🏆';

  @override
  String get metricWord => 'Ord';

  @override
  String get metricRating => 'Bedømmelse';

  @override
  String get metricFollower => 'Følger';

  @override
  String shareImageText(String url) {
    return 'Tjek dette ud på Codex-appen: $url';
  }

  @override
  String get ended => 'SLUTTEDE';

  @override
  String get continueReadingBtn => 'Fortsæt med at læse';

  @override
  String get newMatchGreeting => 'Det er et match! Sig hej 👋';

  @override
  String get ongoing => 'Løbende';

  @override
  String get newStory => 'Ny historie';

  @override
  String get categorySelectLabel => 'Kategorivalg';

  @override
  String get youngAdult => 'Ung voksen';

  @override
  String get newAdult => 'Ny voksen';

  @override
  String get adult => 'Voksen';

  @override
  String get createStoryTitle => 'Opret historie';

  @override
  String get createButton => 'Opret';

  @override
  String get coverSelect => 'Vælg Cover';

  @override
  String get pickCategory => 'Vælg kategori';

  @override
  String get addCharacterLabel => 'Tilføj karakter';

  @override
  String get targetAudienceLabel => 'Målgruppe';

  @override
  String get descriptionIntroLabel => 'Intro/beskrivelse';

  @override
  String get aiIntroButton => 'Skriv intro med AI';

  @override
  String get introHint => 'Introducer din historie kort...';

  @override
  String get addTagLabel => 'Tilføj tag';

  @override
  String get copyrightsLabel => 'Ophavsret';

  @override
  String get copyrightTypeLabel => 'Copyright Type';

  @override
  String get copyrightAcceptLabel => 'Jeg accepterer copyrights og regler.';

  @override
  String get searchHint => 'Søg i bog, emne eller tag...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Søg i $categoryName...';
  }

  @override
  String get works => 'Virker';

  @override
  String get woman => 'Kvinde';

  @override
  String get man => 'Mand';

  @override
  String get startChatting => 'Begynd at chatte';

  @override
  String get matchScreenTitle => 'Match skærm';

  @override
  String get filter => 'Filter';

  @override
  String get noMatchesLeft => 'Ingen kampe tilbage';

  @override
  String noMatchesFilter(String gender) {
    return 'Ingen kampe i $gender';
  }

  @override
  String get resetHistory => 'Nulstil historik';

  @override
  String get notSpecified => 'Ikke specificeret';

  @override
  String get catAction => 'Handling';

  @override
  String get catSciFi => 'Sci-Fi';

  @override
  String get catDystopia => 'Dystopisk';

  @override
  String get catFantasy => 'Fantasy';

  @override
  String get catTeen => 'Teenager fiktion';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Thriller';

  @override
  String get catMystery => 'Mystik';

  @override
  String get catHorror => 'Rædsel';

  @override
  String get catWerewolf => 'Varulv';

  @override
  String get catNonFiction => 'Faglitteratur';

  @override
  String get catHumor => 'Humor';

  @override
  String get catParanormal => 'paranormale';

  @override
  String get catRomance => 'Romantik';

  @override
  String get catSpiritual => 'Åndelig';

  @override
  String get catPoetry => 'Poesi';

  @override
  String get catHistorical => 'Historisk fiktion';

  @override
  String get catVampire => 'Vampyr';

  @override
  String get catLiterary => 'Litterær skønlitteratur';

  @override
  String get catFanfic => 'Fanfic';

  @override
  String get catDrama => 'Drama';

  @override
  String get catFuturistic => 'Futuristisk';

  @override
  String get catClassics => 'Klassikere';

  @override
  String get catBiography => 'Biografi';

  @override
  String get catPhilosophy => 'Filosofi';

  @override
  String get catNovella => 'novelle';

  @override
  String get cantStopReading => 'Kan ikke stoppe med at læse';

  @override
  String get home => 'Hjem';

  @override
  String get explore => 'Udforsk';

  @override
  String get write => 'Skriv';

  @override
  String get library => 'Bibliotek';

  @override
  String get profile => 'Profil';

  @override
  String get writersOfTheWeek => 'Ugens forfattere';

  @override
  String get downloaded => 'Downloadet';

  @override
  String get emptyLibrary =>
      'Biblioteket er tomt. Tilføj nye historier fra Udforsk.';

  @override
  String get emptyDownloads => 'Ingen historier er downloadet endnu.';

  @override
  String get sendTip => 'Send tip';

  @override
  String get profileTitle => 'Profil';

  @override
  String get followers => 'følgere';

  @override
  String get following => 'Følger';

  @override
  String get readingLists => 'SAMLINGER';

  @override
  String get aboutMe => 'Om mig';

  @override
  String get joined => 'Tiltrådte';

  @override
  String get logOut => 'LOG UD';

  @override
  String get deleteAccount => 'Slet konto';

  @override
  String get noWorksYet => 'Ingen værker delt endnu.';

  @override
  String get noReadingLists => 'Ingen læselister oprettet endnu.';

  @override
  String get editProfileTitle => 'Rediger profil';

  @override
  String get changeProfilePhoto => 'Skift profilbillede';

  @override
  String get changeCoverPhoto => 'Skift forsidebillede';

  @override
  String get enterUsername => 'Indtast brugernavn';

  @override
  String get bioHint => 'Beskriv dig selv kort...';

  @override
  String get websiteHint => 'Link til hjemmeside eller sociale medier';

  @override
  String get locationHint => 'By, Land';

  @override
  String get saveChanges => 'Gem ændringer';

  @override
  String get profileUpdated => 'Profilen blev opdateret!';

  @override
  String get uploadingImage => 'Uploader billede...';

  @override
  String get imageUploadError => 'Fejl ved upload af billede.';

  @override
  String get enterValidUrl => 'Indtast venligst en gyldig URL.';

  @override
  String get createdBoards => 'Oprettede tavler';

  @override
  String get earnedBadges => 'Optjente badges';

  @override
  String get totalPoints => 'Samlet antal point';

  @override
  String get userBio => 'Brugerbio';

  @override
  String get noBadgesYet => 'Ingen badges optjent endnu.';

  @override
  String get supportButton => 'Support';

  @override
  String get sendGift => 'Send gave';

  @override
  String get gift => 'Gave';

  @override
  String get supportConfirmTitle => 'Supportforfatter';

  @override
  String get supportConfirmMsg =>
      'Vil du sende mønter for at støtte denne historie?';

  @override
  String get giftSentThanks => 'Tak for din støtte! 🎁';

  @override
  String get onlineStatus => 'Online';

  @override
  String get offlineStatus => 'Offline';

  @override
  String get typingStatus => 'Skriver...';

  @override
  String lastSeen(String time) {
    return 'Sidst set: $time';
  }

  @override
  String get typeSomething => 'Skriv noget...';

  @override
  String get deleteChatTitle => 'Slet chat';

  @override
  String get deleteChatConfirm =>
      'Denne chat vil blive slettet permanent. Er du sikker?';

  @override
  String get blockUserTitle => 'Bloker bruger';

  @override
  String get blockUserConfirm =>
      'Er du sikker på, at du vil blokere denne bruger?';

  @override
  String get muteNotifications => 'Slå meddelelser fra';

  @override
  String get unmuteNotifications => 'Slå meddelelser til';

  @override
  String get yesterday => 'I går';

  @override
  String get audioMessage => 'Lydmeddelelse';

  @override
  String get videoMessage => 'video';

  @override
  String get fileMessage => 'Fil';

  @override
  String get markAllRead => 'Marker alle som læst';

  @override
  String get clearAll => 'Ryd alle';

  @override
  String get notificationSettings => 'Notifikationsindstillinger';

  @override
  String newFollowerNotif(String name) {
    return '$name begyndte at følge dig.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name kunne lide din historie: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name kommenterede din historie.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Nyt kapitel';
  }

  @override
  String get systemMessage => 'Systemmeddelelse';

  @override
  String get earlier => 'tidligere';

  @override
  String get newNotif => 'Ny';

  @override
  String get monthlyRank => 'Månedlig rang';

  @override
  String get allTimeRank => 'Alle Tider';

  @override
  String get topWriters => 'Top forfattere';

  @override
  String get topReaders => 'Top læsere';

  @override
  String get rankColumn => 'Rang';

  @override
  String get scoreColumn => 'Score';

  @override
  String get userColumn => 'Bruger';

  @override
  String get retention => 'Fastholdelse';

  @override
  String get audience => 'Publikum';

  @override
  String get avgReadingTime => 'Gns. Læsetid';

  @override
  String get readerRetention => 'Fastholdelse af læser';

  @override
  String get ageGroups => 'Aldersgrupper';

  @override
  String get dailyReadsTitle => 'Daglige læsninger (sidste 14 dage)';

  @override
  String get noDailyData => 'Ingen daglige data endnu.';

  @override
  String get dailyDataDesc =>
      'Du vil se en datobaseret graf her, når læsningen starter.';

  @override
  String get noReadingData => 'Ingen læsedata endnu.';

  @override
  String get readingDataDesc => 'Grafen vises, når læserne læser kapitler.';

  @override
  String get realReadingStats => 'Ægte læsestatistik efter kapitel';

  @override
  String get noAudienceData => 'Ikke nok publikumsdata.';

  @override
  String get audienceDataDesc => 'Data vises, efterhånden som publikum vokser.';

  @override
  String get writerSubscription => 'Forfatter abonnement';

  @override
  String get subscribe => 'ABONNER';

  @override
  String get subscribed => 'Tilmeldt';

  @override
  String subscriptionInfo(int amount) {
    return 'Abonnement: $amount Mønter / Måned';
  }

  @override
  String get subscribeConfirm => 'Vil du abonnere?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Støt forfatteren $name ved at abonnere månedligt.\n\nPris: $name mønter';
  }

  @override
  String get insufficientCoinsSub => 'Utilstrækkelig balance. Gå i butik?';

  @override
  String get subscriptionSuccess => 'Tilmeldt med succes!';

  @override
  String get subscriptionRevenue => 'Nyd godt af indtjeningsfordele';

  @override
  String get shareQuote => 'Del citat';

  @override
  String get shareAsImage => 'Del som billede';

  @override
  String get shareOnInstagram => 'Del';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Citat fra $storyTitle...';
  }

  @override
  String get codexOriginal => 'CODEX ORIGINAL';

  @override
  String get subscriptionApply => 'Ansøgning om abonnentforfatter';

  @override
  String get subscriptionActive => 'Abonnement aktivt';

  @override
  String get subscriptionPending => 'Abonnementsansøgning afventer';

  @override
  String get subscriptionDialogTitle => 'ABONNEMENTSANSØGNING';

  @override
  String get subscriptionRequirementMsg =>
      'For at tjene penge og åbne abonnementer skal du opfylde:';

  @override
  String get subscriptionRequirement1 => 'Udgiv mindst 1 bog';

  @override
  String get subscriptionRequirement2 => '10.000 aflæsninger i alt';

  @override
  String get verificationRequirement3 => '1.000 følgere';

  @override
  String get verificationRequirementMsg =>
      'For Verified Badge (Blue Tick) skal du opfylde:';

  @override
  String get verificationApply => 'Ansøgning om kontobekræftelse';

  @override
  String get verificationPending => 'Bekræftelsesansøgning afventer';

  @override
  String get verificationActive => 'Verificeret konto';

  @override
  String get sendApplication => 'INDSEND ANSØGNING';

  @override
  String get cleanupFeatured => 'UGYLDIGE OPLYSNINGER';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Renset $count ugyldige poster.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Abonner på $name!';
  }

  @override
  String get subscribeBenefit =>
      'Få adgang til eksklusivt indhold og støt din forfatter.';

  @override
  String get startSubscription => 'START ABONNEMENT';

  @override
  String get searchPlaceholder => 'Søg bog eller forfatter...';

  @override
  String get noResultsFound => 'Ingen resultater fundet';

  @override
  String get offlineSyncError => 'Synkronisering af offlinedata mislykkedes.';

  @override
  String get minWithdrawLimit => 'Minimum tilbagetrækningsgrænse';

  @override
  String get minWithdrawLimitShort => 'Min. Træk tilbage';

  @override
  String get insufficientLimit => 'Utilstrækkelig grænse';

  @override
  String get giftAndSales => 'Gaver & Kapitelsalg';

  @override
  String get subscriptionEarnings => 'Abonnementsindtjening';

  @override
  String get grossEarnings => 'Bruttoindtjening:';

  @override
  String get deductionRate => 'Fradragssats:';

  @override
  String get netEarnings => 'Nettoindtjening:';

  @override
  String get subscriptionIncome => 'Abonnementsindtægt';

  @override
  String get chapterSaleIncome => 'Kapitel Salgsindtægt';

  @override
  String get unknownReader => 'Ukendt læser';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / Wallet ID';

  @override
  String get sponsoredAd => 'Sponsoreret annonce';

  @override
  String get adDescription => 'Fjern annoncer ved at få Premium!';

  @override
  String get lookNow => 'Tjek nu';

  @override
  String crossedPathMsg(String roadName) {
    return 'Du krydsede stier ved $roadName';
  }

  @override
  String get reportUser => 'Rapportér bruger';

  @override
  String get reportReasonDesc => 'Angiv venligst din grund:';

  @override
  String get reason => 'Årsag...';

  @override
  String get userUnblocked => 'Bruger ophævet blokering.';

  @override
  String get youBlockedThisUser =>
      'Du blokerede denne bruger. Kan ikke sende besked.';

  @override
  String get editMessage => 'Rediger';

  @override
  String get deleteMessage => 'Slet besked';

  @override
  String get replyMessage => 'Svar';

  @override
  String get messageDeleted => 'Denne besked blev slettet';

  @override
  String get messageEdited => '(redigeret)';

  @override
  String get you => 'Dig';

  @override
  String get privacyPolicyTitle => 'Privatlivspolitik';

  @override
  String get termsOfUseTitle => 'Vilkår for brug';

  @override
  String get privacyPolicyContent =>
      'FORTROLIGHEDSPOLITIK OG DATABESKYTTELSE\nSidst opdateret: 27. december 2025\n\n1. INTRODUKTION\nCodex (\"Applikation\", \"Vi\"), er forpligtet til at beskytte vores brugeres privatliv (\"Bruger\", \"Du\"). Denne privatlivspolitik forklarer i detaljer, hvordan dine personlige data indsamles, behandles, opbevares og deles, når du bruger vores mobilapplikation.\n\n2. DATA INDSAMLET\nFor at levere og forbedre vores tjenester indsamler vi følgende typer data:\n\nA. Oplysninger, du giver:\n• Kontooplysninger: E-mail-adresse, brugernavn, adgangskode (krypteret) og profilbillede angivet under registreringen.\n• Brugerindhold (UGC): Skrevne historier, bøger, kapitelindhold, kommentarer, indlejrede kommentarer og læselister oprettet.\n• Kommunikation: Korrespondance med vores supportteam.\n\nB. Automatisk indsamlede oplysninger:\n• Enhedsoplysninger: Enhedsmodel, operativsystemversion, unikke enhedsidentifikatorer (enheds-id), IP-adresse.\n• Brugsdata: Læsevarighed, viste sider, klik, interaktioner og navigationshistorik i appen.\n• Placeringsdata: Generelle placeringsdata (lande/byniveau) kan bruges til analyser (ingen præcis GPS-sporing).\n\n3. FORMÅL MED DATABRUG\nVi bruger de indsamlede data til følgende formål:\n• Tjenesteydelse: At levere kernefunktioner (læse/skrive historier).\n• Personalisering: At anbefale bøger, der passer til dine interesser, og vise relevante annoncer.\n• Sikkerhed: For at forhindre svindel skal du blokere spamindhold og sikre kontoadgang.\n• Analyse: Til at måle applikationens ydeevne og rette fejl.\n• Juridiske forpligtelser: At reagere på juridiske anmodninger.\n\n4. TREDJEPARTS SERVICES OG DELING\nDine data kan blive delt med følgende betroede tredjepartstjenesteudbydere til applikationsdrift:\n\n• Google Firebase:\n  - Godkendelse: Til sikker identitetsgodkendelse.\n  - Firestore & Storage: For at gemme dine data og billeder i skyen.\n  - Analyse: At analysere brugsstatistikker anonymt.\n  - Crashlytics: For at undersøge applikationsnedbrudsrapporter.\n\n• Google AdMob:\n  - Bruger enhedsidentifikatorer (annonce-id) til at vise personlige annoncer i appen.\n\n5. DATASIKKERHED\nDine data er beskyttet af branchestandard sikkerhedsprotokoller (SSL/TLS-kryptering) og lagret på sikre Firebase-servere. Ingen transmission over internettet kan dog garanteres 100 % sikker.\n\n6. BØRNS FORTROLIGHED\nVores applikation er ikke beregnet til børn under 13. Hvis vi opdager, at vi bevidst har indsamlet personoplysninger fra et barn under 13 år, sletter vi dem med det samme.\n\n7. DATASLETTNING (SLETTNING AF KONTO)\nBrugere kan permanent slette deres konto og alle personlige data til enhver tid ved at bruge muligheden \"Slet konto\" i Indstillinger. Sletningsprocessen er irreversibel, og alt indhold (historier, kommentarer) fjernes fra databasen eller anonymiseres.\n\n8. KONTAKT OS\nHvis du har spørgsmål til denne politik, bedes du kontakte os:\nE-mail: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'VILKÅR FOR BRUG (EULA)\nSidst opdateret: 27. december 2025\n\n1. PARTER OG ACCEPT\nDisse vilkår for brug er en bindende kontrakt mellem enhver, der downloader og bruger Codex-applikationen (\"Bruger\") og Codex (\"Virksomhed\"). Ved at bruge applikationen accepterer du disse vilkår.\n\n2. KONTOSIKKERHED\n• Brugere er personligt ansvarlige for deres kontosikkerhed.\n• Adgangskodedeling er strengt forbudt.\n• Oprettelse af konti på vegne af andre eller efterligning af konti er ikke tilladt.\n\n3. INDHOLDSPOLITIK OG BRUGERADFÆRD (UGC)\nCodex giver brugerne mulighed for at producere indhold. Følgende handlinger er STRENGT FORBUDT og vil resultere i permanent kontolukning (forbud):\n\nA. Forbudt indhold:\n• Hadefulde ytringer: Diskrimination og fornærmelse baseret på race, religion, køn, seksuel orientering eller etnisk oprindelse.\n• Vold og mobning: Trusler, chikane, opmuntring til selvmord eller tekster, der indeholder ekstrem vold.\n• Pornografi: Eksplicit seksuelt materiale og alt indhold, der involverer børnemishandling.\n• Ulovlige aktiviteter: Narkotikasmugling, våbensalg eller tilskyndelse til kriminalitet.\n\nB. Spam og manipulation:\n• Gentagne kommentarer, falske læsetællinger eller systemmanipulation.\n\n4. INTELLEKTUEL EJENDOM OG OPHAVSRET\n• Forfatterrettigheder: Ophavsretten til historier og bøger skrevet på Codex TILHØRER DIG 100 %. Codex hævder intet ejerskab over dit arbejde.\n• Licenstildeling: Ved at uploade indhold til appen giver du Codex en verdensomspændende, royaltyfri licens til at vise, udgive, promovere og gemme dette indhold i appen.\n• Krænkelse af ophavsret: Kopiering af en anden persons værk uden tilladelse (plagiat) er forbudt. Krænkende indhold vil blive fjernet, og gentagne lovovertræderes konti vil blive lukket.\n\n5. ABONNEMENT OG VIRTUELLE PRODUKTER (COIN)\n• Møntsystem: \"Mønter\" købt i appen er virtuelle produkter og ikke ægte valuta.\n• Refusionspolitik: På grund af arten af ​​digitale varer kan møntkøb ikke refunderes.\n• Indtjeningsmodel: Forfattere kan anmode om udbetalinger optjent gennem abonnementssystemet inden for de regler og tærskler, der er fastsat af Codex.\n\n6. ANSVARSFRASKRIVELSE\nAnsøgningen leveres \"SOM DEN ER\". Codex garanterer ikke uafbrudt eller fejlfri drift eller databeskyttelse mod alle tab. Codex er ikke ansvarlig for brugerdelt indhold.\n\n7. ÆNDRINGER\nCodex forbeholder sig retten til at opdatere disse vilkår til enhver tid. Større ændringer vil blive meddelt i ansøgningen.';

  @override
  String get genreTraveler => 'Genrerejsende';

  @override
  String get marathonRunner => 'Marathonløber';

  @override
  String get speedReader => 'Speed Reader';

  @override
  String get libraryWorm => 'Biblioteksorm';

  @override
  String get loyalReader => 'Loyal læser';

  @override
  String get consistencyKing => 'Konsistens Konge';

  @override
  String get bestSeller => 'Bedst sælger';

  @override
  String get lordOfWords => 'Ordenes Herre';

  @override
  String get firstStep => 'Første skridt';

  @override
  String get sharer => 'Deler';

  @override
  String get patron => 'Patron';

  @override
  String get founder => 'Stifter medlem';

  @override
  String get level => 'Niveau';

  @override
  String get locked => 'LÅST';

  @override
  String get writersOfTheDay => 'Dagens forfattere';

  @override
  String get noCommentsYet => 'Ingen kommentarer endnu.';

  @override
  String get storyWorld => 'Historiens verden';

  @override
  String get exploreStoryWorld => 'Udforsk Story World';

  @override
  String get worldAndGlossary => 'Verden & Ordliste';

  @override
  String get timeline => 'Tidslinje';

  @override
  String get addCharacter => 'Tilføj karakter';

  @override
  String get editCharacter => 'Rediger karakter';

  @override
  String get charNameLabel => 'Navn';

  @override
  String get charRoleLabel => 'Rolle (eks: hovedperson)';

  @override
  String get charDescLabel => 'Træk/personlighed';

  @override
  String get noCharactersYet => 'Ingen tegn tilføjet endnu.';

  @override
  String get unnamed => 'Unavngivet';

  @override
  String get newEntry => 'Ny indgang';

  @override
  String get termNameLabel => 'Term navn';

  @override
  String get descriptionLabel => 'Beskrivelse';

  @override
  String get typeLocation => 'Beliggenhed';

  @override
  String get typeTerm => 'Termin';

  @override
  String get typeLocationLabel => 'Beliggenhed';

  @override
  String get typeTermLabel => 'Termin';

  @override
  String get typeItem => 'Vare';

  @override
  String get typeMagic => 'Magi';

  @override
  String get noDescription => 'Ingen beskrivelse.';

  @override
  String get addEvent => 'Tilføj begivenhed';

  @override
  String get eventHint => 'Begivenhedstip';

  @override
  String get addToPlaylist => 'Tilføj til listen';

  @override
  String get createPlaylist => 'Opret ny liste';

  @override
  String get playlistNameHint => 'Listenavn (eks.: Bedste gyserhistorier)';

  @override
  String get noPlaylists => 'Du har ingen lister.';

  @override
  String get noPublicPlaylists => 'Ingen offentlige lister for denne bruger.';

  @override
  String get addedToPlaylist => 'Tilføjet til listen';

  @override
  String get removedFromPlaylist => 'Fjernet fra listen';

  @override
  String get deletePlaylistQuestion =>
      'Er du sikker på, at du vil slette denne liste?';

  @override
  String get discussionTitle => 'Diskussioner';

  @override
  String get discussionPlaceholder => 'Del dine tanker...';

  @override
  String get globalFeed => 'Globalt';

  @override
  String get followingFeed => 'Følger';

  @override
  String get repost => 'Repost';

  @override
  String get reply => 'Svar';

  @override
  String get loadMore => 'Indlæs mere';

  @override
  String characterLimit(int count) {
    return 'Tilbage: $count';
  }

  @override
  String get reposted => 'Genindsendt';

  @override
  String get discussionDetailTitle => 'Diskussionsdetaljer';

  @override
  String get discussionDeleted => 'Denne diskussion er slettet.';

  @override
  String get commentsTitle => 'Kommentarer';

  @override
  String get noComments => 'Ingen kommentarer endnu.';

  @override
  String get writeComment => 'Skriv kommentar...';

  @override
  String replyingTo(String userName) {
    return 'Svarer til $userName';
  }

  @override
  String get hintReply => 'Skriv svar...';

  @override
  String get hintComment => 'Skriv kommentar...';

  @override
  String get selectStory => 'Vælg Historie';

  @override
  String get searchBook => 'Søg bog...';

  @override
  String get noResults => 'Ingen resultater.';

  @override
  String get anonymous => 'Anonym';

  @override
  String get emptyFollowing => 'Følgende feed er tomt.';

  @override
  String get quoteShared => 'Citat delt!';

  @override
  String get quote => 'Citat';

  @override
  String get quoteSubtitle => 'Del med kommentar';

  @override
  String get reportReason => 'Rapportér årsag...';

  @override
  String get writeSomething => 'Skriv noget...';

  @override
  String get authorLabel => 'Forfatter';

  @override
  String get readButton => 'LÆS';

  @override
  String shareText(String content) {
    return '$content \n\nDelt på Codex-appen.';
  }

  @override
  String get timeJustNow => 'Lige nu';

  @override
  String timeMinutes(int count) {
    return '$count minutter siden';
  }

  @override
  String timeHours(int count) {
    return '$count timer siden';
  }

  @override
  String timeDays(int count) {
    return '$count dage siden';
  }

  @override
  String get popularSearches => 'Populære søgninger';

  @override
  String get discussionsTab => 'Diskussioner';

  @override
  String get booksTab => 'Bøger';

  @override
  String get noDiscussionFound =>
      'Der blev ikke fundet nogen matchende diskussion.';

  @override
  String get incomeSection => 'Indkomst';

  @override
  String get blockUser => 'Blokerede brugere';

  @override
  String get noBlockedUsers => 'Ingen blokerede brugere.';

  @override
  String get unblockSuccess => 'Bruger ophævet blokering.';

  @override
  String get userBlocked => 'Bruger blokeret';

  @override
  String get reportSent => 'Rapport sendt.';

  @override
  String get userBlockedDescription =>
      'Du kan ikke se denne profil, fordi du har blokeret denne bruger.';

  @override
  String get unblockUserCapital => 'LØS OP';

  @override
  String get addToList => 'Tilføj til listen';

  @override
  String get createNewList => 'Opret ny liste';

  @override
  String get listNameHint => 'Listenavn (eks.: triste historier)';

  @override
  String get noListsYet => 'Du har ingen lister endnu.';

  @override
  String get untitledList => 'Unavngivet liste';

  @override
  String get seeAll => 'Se alle';

  @override
  String get noTrendingTags => 'Ingen populære tags endnu';

  @override
  String get quickSearch => 'Hurtig søgning';

  @override
  String get trendingTitle => 'Trending for dig';

  @override
  String get confirmPassword => 'Bekræft ny adgangskode';

  @override
  String get passwordsDoNotMatch => 'Adgangskoder stemmer ikke overens.';

  @override
  String get usernameAlreadyExists =>
      'Brugernavnet er allerede taget, prøv et andet.';

  @override
  String get googleAccountRestored => 'Den gamle konto blev gendannet.';

  @override
  String get ageRequiredForGoogle =>
      'Vælg venligst fødselsdato for at fortsætte.';

  @override
  String get emailAlreadyInUse => 'E-mail er allerede i brug.';

  @override
  String get weakPassword => 'Adgangskoden er for svag.';

  @override
  String get passwordWrong => 'Forkert adgangskode';

  @override
  String get logoutConfirmation => 'Er du sikker på, at du vil logge ud?';

  @override
  String get pioneerBadge => 'Pioner';

  @override
  String get pioneerBadgeDesc => 'Tidligt medlem af Codex';

  @override
  String registrationRank(int rank) {
    return 'Registreringsrang: $rank';
  }

  @override
  String get verifiedBadge => 'Verificeret';

  @override
  String get verifiedBadgeDesc => 'Verificeret forfatter';

  @override
  String get wordHunterDesc => 'Fandt 10.000 ord';

  @override
  String get chapterBeastDesc => 'Læs 50 kapitler';

  @override
  String get genreTravelerDesc => 'Læs i 5 forskellige genrer';

  @override
  String get marathonRunnerDesc => 'Læs i 3 timer uafbrudt';

  @override
  String get speedReaderDesc => 'Fik færdig med en bog på én dag';

  @override
  String get libraryWormDesc => 'Tilføjet 20 bøger til biblioteket';

  @override
  String get loyalReaderDesc => 'Logget ind i 7 dage i træk';

  @override
  String get consistencyKingDesc => 'Skrev hver dag i en måned';

  @override
  String get bestSellerDesc => 'Nåede 1.000 læsere';

  @override
  String get lordOfWordsDesc => 'Skrev over 100.000 ord';

  @override
  String get firstStepDesc => 'Udgivet første historie';

  @override
  String get sharerDesc => 'Delte 10 historier med venner';

  @override
  String get patronDesc => 'Støttede en forfatter med mønter';

  @override
  String get founderDesc => 'Et af de første 100 medlemmer';

  @override
  String get like => 'Ligesom';

  @override
  String get nope => 'Nej';

  @override
  String get superLike => 'Super Like';

  @override
  String get swipeLimitReached => 'Den daglige swipe-grænse er nået!';

  @override
  String get hour => 'time';

  @override
  String get minute => 'min';

  @override
  String get second => 'sek';

  @override
  String get charImageLabel => 'Karakter billede';

  @override
  String get editEntry => 'Rediger indtastning';

  @override
  String get type => 'Type';

  @override
  String get noEntriesYet => 'Ingen poster endnu.';

  @override
  String get editEvent => 'Rediger begivenhed';

  @override
  String get noEventsYet => 'Ingen begivenheder endnu.';

  @override
  String get search => 'Søg';

  @override
  String get matureContentInfo =>
      'Indeholder denne historie voksent indhold (vold, slang eller seksualitet)?';

  @override
  String get freeChaptersCount => 'Gratis kapitler tæller';

  @override
  String get storyTitleHint => 'Giv din historie en titel...';

  @override
  String get freeChaptersCountLabel => 'Gratis kapitler tæller';

  @override
  String get storySummaryHint => 'Skriv et kort resumé for at fange læsere.';

  @override
  String get trending => 'Trending';

  @override
  String get newLabel => 'NYT';

  @override
  String get mostPopularWork => 'Mest populære arbejde';

  @override
  String get joinedAt => 'Tiltrådte kl';

  @override
  String get socialMedia => 'Sociale medier';

  @override
  String get months => 'måneder';

  @override
  String get paymentMethodInfo => 'Betalingsmetode info';

  @override
  String get paymentMethodHint => 'Vælg eller tilføj betalingsmetode';

  @override
  String get systemDeduction => 'Systemfradrag';

  @override
  String get popularFeed => 'Populært feed';

  @override
  String get discussionSearchHint => 'Søg i bog, emne eller tag...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se $count svar',
      one: 'Se 1 svar',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Historier',
      one: '1 Historie',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Tjek \'$name\' listen! Indeholder $name historier.';
  }

  @override
  String get sharePost => 'Del';

  @override
  String get noDiscussions => 'Stille her. Bryd stilheden!';

  @override
  String get social => 'Socialt';

  @override
  String get system => 'System';

  @override
  String get notificationsTitle => 'Meddelelser';

  @override
  String get unblockUser => 'Fjern blokering';

  @override
  String get charactersLabel => 'Karakterer';

  @override
  String get today => 'I dag';

  @override
  String get startDiscussion => 'Start diskussion';

  @override
  String get reportPost => 'Rapport';

  @override
  String get legalSection => 'Juridisk';

  @override
  String get noTrending => 'Ingen trend endnu';

  @override
  String get amount => 'Beløb';

  @override
  String get invalidFeaturedCleared => 'Ugyldige fremhævede poster renset.';

  @override
  String get blockConfirmation =>
      'Er du sikker på, at du vil blokere denne bruger?';

  @override
  String get recommendationsForYou => 'Anbefalinger til dig';

  @override
  String get noRecommendations => 'Ingen anbefalinger endnu.';

  @override
  String get noStoriesFound => 'Ingen historier fundet.';

  @override
  String get users => 'Brugere';

  @override
  String get searchForUsers => 'Skriv for at søge efter brugere...';

  @override
  String get noUsersFound => 'Ingen brugere fundet.';

  @override
  String get requests => 'Forespørgsler';

  @override
  String get matches => 'Matcher';

  @override
  String get noMatchesYet => 'Ingen kampe endnu.';

  @override
  String get selected => 'Valgt';

  @override
  String get mostLikedChapter => 'Mest liked kapitel';

  @override
  String get cantMessage => 'Kan ikke sende besked';

  @override
  String get copy => 'Kopiér';

  @override
  String get addSection => 'Tilføj sektion';

  @override
  String get popularTags => 'Populære tags';

  @override
  String get writerStats => 'Forfatterstatistik';

  @override
  String get mustLogin => 'Du skal logge ind';

  @override
  String get readyToExploreWorld => 'Klar til at udforske nye verdener?';

  @override
  String get viewWorld => 'Se verden';

  @override
  String get resume => 'Genoptag';

  @override
  String get finish => 'Afslut';

  @override
  String get tags => 'Tags';

  @override
  String get adultContentWarning => 'Advarsel mod voksent indhold (18+)';

  @override
  String get freeChapters => 'Gratis kapitler';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Bruger';

  @override
  String get photoSent => '📸 Foto sendt';

  @override
  String get photoMessage2 => '📸 Foto';

  @override
  String get contentLoadError => 'Fejl ved indlæsning af indhold.';

  @override
  String get paymentError => 'Betalingsfejl';

  @override
  String get errorGeneric => 'Fejl';

  @override
  String get storyLanguage => 'Historiens sprog';

  @override
  String get contentLanguagePref => 'Indholdssprogpræference';

  @override
  String get contentLangDesc =>
      'Hvilket sprogindhold vil du gerne se på siden Udforsk?';

  @override
  String get contentSection => 'INDHOLD';

  @override
  String get chinese => 'kinesisk';

  @override
  String get hindi => 'hindi';

  @override
  String get portuguese => 'portugisisk';

  @override
  String get japanese => 'japansk';

  @override
  String get arabic => 'arabisk';

  @override
  String get korean => 'koreansk';

  @override
  String get sendFeedback => 'Send feedback';

  @override
  String get feedbackPlaceholder => 'Skriv fejl, forslag eller klage...';

  @override
  String get feedbackSent => 'Besked sendt!';

  @override
  String get noFeedback => 'Ingen beskeder endnu.';

  @override
  String get writeReply => 'Skriv dit svar...';

  @override
  String get replySent => 'Svar sendt!';

  @override
  String get systemAndFeedback => 'System';

  @override
  String get signature => 'Signatur';

  @override
  String get codexTeam => 'CODEX Team';

  @override
  String get feedbackTitle => 'Feedback';

  @override
  String get feedbackSubtitle => 'Vi vil gerne høre fra dig!';

  @override
  String get feedbackHint => 'Skriv din feedback her...';

  @override
  String get feedbackError =>
      'Feedback kunne ikke sendes. Prøv venligst igen senere.';

  @override
  String get feedbackTypeLabel => 'Feedback Type';

  @override
  String get bugReport => 'Fejlrapport';

  @override
  String get featureRequest => 'Funktionsanmodning';

  @override
  String get generalFeedback => 'Generel feedback';

  @override
  String get selectFeedbackType => 'Vælg feedbacktype';

  @override
  String get feedbackTypeRequired => 'Feedbacktype er påkrævet.';

  @override
  String get yourMessage => 'Din besked';

  @override
  String get adminReply => 'Admin svar';

  @override
  String get waitingForReply => 'Venter på svar...';

  @override
  String get updateAvailableTitle => 'Ny opdatering tilgængelig!';

  @override
  String get updateAvailableDesc =>
      'Download opdateringen for en bedre oplevelse og nye funktioner.';

  @override
  String get updateRequiredDesc =>
      'Du skal installere denne opdatering for at fortsætte med at bruge appen.';

  @override
  String get updateNowButton => 'Opdater nu';

  @override
  String get updateLaterButton => 'Senere';

  @override
  String get updateRequiredWarning => 'Denne opdatering er påkrævet';

  @override
  String get tutorialHomeWalletTitle => 'Tegnebog & Butik';

  @override
  String get tutorialHomeWalletDesc =>
      'Se din Codex Coin-saldo og køb nye mønter i butikken.';

  @override
  String get tutorialHomeNotificationsTitle => 'Meddelelser';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Få øjeblikkelige notifikationer om dine historier og nye følgere.';

  @override
  String get tutorialHomeChatTitle => 'Beskeder';

  @override
  String get tutorialHomeChatDesc => 'Besked med andre forfattere og læsere.';

  @override
  String get tutorialHomeForumTitle => 'Forum & diskussion';

  @override
  String get tutorialHomeForumDesc =>
      'Brug her til at interagere med samfundet og diskutere emner.';

  @override
  String get tutorialHomeWriteTitle => 'Skriv historie';

  @override
  String get tutorialHomeWriteDesc =>
      'Klik på denne knap for at oprette din egen historie og annoncere den til verden.';

  @override
  String get tutorialHomeProfileTitle => 'Min profil';

  @override
  String get tutorialHomeProfileDesc =>
      'Gå her for at administrere dine historier og profilindstillinger.';

  @override
  String get tutorialHomeMatchTitle => 'Forfattermatch';

  @override
  String get tutorialHomeMatchDesc =>
      'Brug denne knap til at opdage og matche med nye forfattere! Lad os prøve.';

  @override
  String get tutorialChatNewMsgTitle => 'Ny besked';

  @override
  String get tutorialChatNewMsgDesc => 'Start en ny chat herfra.';

  @override
  String get tutorialChatSearchTitle => 'Søg';

  @override
  String get tutorialChatSearchDesc => 'Søg i dine eksisterende chats.';

  @override
  String get tutorialProfileEditTitle => 'Rediger profil';

  @override
  String get tutorialProfileEditDesc =>
      'Opdater din bio, brugernavn og profilbilleder her.';

  @override
  String get tutorialProfileSettingsTitle => 'Indstillinger';

  @override
  String get tutorialProfileSettingsDesc =>
      'Administrer apppræferencer, privatlivsindstillinger og tema her.';

  @override
  String get tutorialSearchTitle => 'Omfattende søgning';

  @override
  String get tutorialSearchDesc =>
      'Søg efter historienavn, forfatter eller nøgleord.';

  @override
  String get tutorialSearchCategoriesTitle => 'Kategorier';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Filtrer historier ved at vælge genrer, du er interesseret i.';

  @override
  String get tutorialDiscussionTitle => 'Diskussionsemner';

  @override
  String get tutorialDiscussionDesc =>
      'Se aktuelle diskussioner, hvor du kan interagere med fællesskabet.';

  @override
  String get tutorialDiscussionAddTitle => 'Åbn nyt emne';

  @override
  String get tutorialDiscussionAddDesc =>
      'Brug denne knap til at starte dit eget diskussionsemne.';

  @override
  String get tutorialCoinPackagesTitle => 'Codex møntpakker';

  @override
  String get tutorialCoinPackagesDesc =>
      'Få mønter for at få adgang til originale historier og støtte forfattere.';

  @override
  String get tutorialCoinFreeTitle => 'Gratis mønt';

  @override
  String get tutorialCoinFreeDesc =>
      'Tjen gratis mønter ved at se annoncer eller daglige bonusser.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Rang filtre';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Se ugentlige, månedlige eller alle tiders bedste.';

  @override
  String get tutorialLeaderboardListTitle => 'Podium';

  @override
  String get tutorialLeaderboardListDesc =>
      'Oplev appens mest populære forfattere og historier.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Historieomslag';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Upload et slående forsidebillede for at imponere læserne.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Historiedetaljer';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Definer din historie ved at angive titel, resumé og genrer.';

  @override
  String get tutorialWriteStatsTitle => 'Forfatterstatistik';

  @override
  String get tutorialWriteStatsDesc =>
      'Spor det samlede antal læste, likes og følgere af dine historier her.';

  @override
  String get tutorialWriteCreateTitle => 'Opret ny historie';

  @override
  String get tutorialWriteCreateDesc =>
      'Slip din fantasi løs! Brug denne knap til at begynde at skrive en ny historie.';

  @override
  String get tutorialReadingSettingsTitle => 'Indstillinger for udseende';

  @override
  String get tutorialReadingSettingsDesc =>
      'Juster skriftstørrelse, type og baggrundsfarve som du vil.';

  @override
  String get tutorialReadingTtsTitle => 'Stemmelæsning';

  @override
  String get tutorialReadingTtsDesc =>
      'Vil du lytte til historien? Start stemmelæsning med denne knap.';

  @override
  String get tutorialReadingLikeTitle => 'Like og kommenter';

  @override
  String get tutorialReadingLikeDesc =>
      'Like historien for at støtte forfatteren og dele tanker i kommentarer.';

  @override
  String get tutorialMatchCardTitle => 'Forfatterkort';

  @override
  String get tutorialMatchCardDesc =>
      'Se forfatterprofiler og populære historier her.';

  @override
  String get tutorialMatchLikeTitle => 'Ligesom';

  @override
  String get tutorialMatchLikeDesc =>
      'Stryg til højre eller tryk på denne knap for at kunne lide forfatteren.';

  @override
  String get tutorialMatchDislikeTitle => 'Bestå';

  @override
  String get tutorialMatchDislikeDesc =>
      'Stryg til venstre eller tryk på denne knap, hvis du ikke er interesseret.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Super Like';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Kan du lide meget? Kan godt lide at få opmærksomhed!';

  @override
  String get tutorialSkip => 'SKIP OVER';

  @override
  String get tutorialContinueReadingTitle => 'Fortsæt med at læse';

  @override
  String get tutorialContinueReadingDesc =>
      'Fortsæt dine historier, hvor du slap.';

  @override
  String get tutorialStoryCardsTitle => 'Historiekort';

  @override
  String get tutorialStoryCardsDesc =>
      'Tryk for at begynde at læse eller se detaljer.';

  @override
  String get tutorialLibraryTitle => 'Dit bibliotek';

  @override
  String get tutorialLibraryDesc =>
      'Få adgang til dine gemte historier, downloads og læselister her.';

  @override
  String get tutorialMenuSettingsTitle => 'Menu og indstillinger';

  @override
  String get tutorialMenuSettingsDesc =>
      'Find indstillinger, temaindstillinger, leaderboard og mere i denne menu.';

  @override
  String get tutorialWelcomeTitle => 'Velkommen til Codex!';

  @override
  String get tutorialWelcomeDesc =>
      'Lad os præsentere dig for appen. Tryk et vilkårligt sted for at fortsætte eller springe turen over.';

  @override
  String get totalLabel => 'i alt';

  @override
  String get reactionsLabel => 'Reaktioner';

  @override
  String get voiceNotesLabel => 'Stemmenoter';

  @override
  String get recordLabel => 'Optag';

  @override
  String get noVoiceNotes => 'Ingen stemmebeskeder endnu';

  @override
  String get firstVoiceNotePrompt => 'Efterlad den første stemmenote!';

  @override
  String get microphonePermissionRequired => 'Mikrofontilladelse påkrævet';

  @override
  String get saveVoiceNote => 'Gem stemmenotat';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Stemmeoptagelse til afsnit $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Max $time';
  }

  @override
  String get startRecordingPrompt => 'Tryk på knappen for at starte optagelsen';

  @override
  String get voiceNoteUploadError => 'Upload af stemmebeskeder mislykkedes';

  @override
  String get report => 'Rapport';

  @override
  String get podcastStudio => 'Podcast Studio';

  @override
  String get soundEffects => 'Lydeffekter';

  @override
  String get startNarrationPrompt =>
      'Tryk på optag-knappen for at begynde at fortælle kapitlet';

  @override
  String get narrationUploading => 'Fortælling uploader...';

  @override
  String get narrationUploadSuccess => 'Uploadet med succes!';

  @override
  String get narrationUploadError => 'Upload mislykkedes';

  @override
  String get selectNarration => 'Vælg Fortælling';

  @override
  String narratorLabel(String name) {
    return 'Fortæller: $name';
  }

  @override
  String get noNarrations => 'Ingen fortællinger endnu';

  @override
  String get firstNarrationPrompt => 'Optag den første lydbog!';

  @override
  String get pendingNarrationsEmpty => 'Ingen afventende fortællinger';

  @override
  String get approve => 'Godkend';

  @override
  String get nowPlaying => 'SPILLER NU';

  @override
  String get sleepTimer => 'Sleep Timer';

  @override
  String minutesLabel(int minutes) {
    return '$minutes minutter';
  }

  @override
  String get endOfChapter => 'Slut på kapitel';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Stop efter $minutes minutter';
  }

  @override
  String get newAudioChapter => 'Nyt lydkapitel';

  @override
  String get editAudioChapter => 'Rediger kapitel';

  @override
  String get recordingStatusLabel => 'Optager...';

  @override
  String get recordingCompleteLabel => 'Optagelse færdig';

  @override
  String get rerecordLabel => 'Genoptag';

  @override
  String get readyToRecordLabel => 'Klar til at optage';

  @override
  String get startRecordingActionLabel =>
      'Tryk på knappen for at starte optagelsen';

  @override
  String get storyFormat => 'Historieformat';

  @override
  String get writtenStory => 'Skrevet Historie';

  @override
  String get writeText => 'Skriv som tekst';

  @override
  String get audioStory => 'Lydhistorie';

  @override
  String get recordAudio => 'Optag som lyd';

  @override
  String get audioStoryInfo =>
      'Du optager din historie som lyd. Du kan læse hvert kapitel med mikrofon.';

  @override
  String get effectRain => 'Regn';

  @override
  String get effectThunder => 'Torden';

  @override
  String get effectWind => 'Vind';

  @override
  String get effectFire => 'Brand';

  @override
  String get effectOcean => 'Ocean Bølger';

  @override
  String get effectBirds => 'Fugle';

  @override
  String get effectFootsteps => 'Fodtrin';

  @override
  String get effectDoor => 'Døråbning';

  @override
  String get effectKnock => 'Banker på døren';

  @override
  String get effectGlass => 'Glas knuses';

  @override
  String get effectSuspense => 'Spænding';

  @override
  String get effectRomantic => 'Romantisk';

  @override
  String get effectHappy => 'Glad';

  @override
  String get effectSad => 'Trist';

  @override
  String get effectHorror => 'Rædsel';

  @override
  String get effectCrowd => 'Crowd';

  @override
  String get effectCity => 'By';

  @override
  String get effectForest => 'Skov';

  @override
  String get anonymousLabel => 'Anonym';

  @override
  String get categoryNature => 'Naturen';

  @override
  String get categoryAction => 'Handling';

  @override
  String get categoryMusic => 'Musik';

  @override
  String get categoryAmbience => 'Stemning';

  @override
  String get pleaseEnterChapterTitle => 'Indtast venligst kapiteltitel';

  @override
  String get pleaseRecordAudio => 'Optag venligst lyd';

  @override
  String get paragraph => 'Afsnit';

  @override
  String get noPendingNarrations => 'Ingen afventende fortællinger';

  @override
  String effectsCount(int count) {
    return '$count effekter';
  }

  @override
  String get studioGain => 'Gevinst';

  @override
  String get studioReverb => 'rumklang';

  @override
  String get studioNoiseReduction => 'Støjreduktion';

  @override
  String get micSettings => 'Mikrofonindstillinger';

  @override
  String get waveform => 'Bølgeform';

  @override
  String get fromYourVoice => 'Fra din stemme';

  @override
  String get listenNow => 'Lyt nu';

  @override
  String get minutes => 'Referater';

  @override
  String get effectPiano => 'Klaver';

  @override
  String get speed => 'Hastighed';

  @override
  String get likeVerb => 'Ligesom';

  @override
  String get studioRecording => 'Optagelse';

  @override
  String get studioPaused => 'Pause';

  @override
  String get studioResume => 'Genoptag';

  @override
  String get studioStop => 'Stop';

  @override
  String get studioTrimStart => 'Trim start';

  @override
  String get studioTrimEnd => 'Trim ende';

  @override
  String get studioDeleteSegment => 'Slet segment';

  @override
  String get studioNoiseRemoval => 'Fjernelse af støj';

  @override
  String get studioAudioCleaning => 'Audio rengøring';

  @override
  String get studioEffectsLibrary => 'Effektbibliotek';

  @override
  String get authorNote => 'Forfatterens note';

  @override
  String get listenAuthorNote => 'Lyt til forfatternotat';

  @override
  String get addToCollection => 'Tilføj til samling';

  @override
  String get createCollection => 'Opret samling';

  @override
  String get collectionName => 'Samlingens navn';

  @override
  String get myCollections => 'Mine Samlinger';

  @override
  String get readyToRecord => 'Klar til at optage';

  @override
  String get script => 'Script';

  @override
  String get autoScroll => 'Automatisk rulning';

  @override
  String get discardRecordingTitle => 'Kassér optagelse';

  @override
  String get discardRecordingDesc => 'Kassér optagelsesbeskrivelse';

  @override
  String get uploadSuccess => 'Upload succes';

  @override
  String uploadFailed(String error) {
    return 'Upload mislykkedes';
  }

  @override
  String get narrationPublishedTitle => 'Fortælling udgivet';

  @override
  String get narrationPublishedDesc => 'Fortælling Udgivet Beskrivelse';

  @override
  String get micPermissionRequired => 'Mikrofontilladelse påkrævet';

  @override
  String get giftLabel => 'Gavelabel';

  @override
  String get bookmark => 'Bogmærke';

  @override
  String get bookmarkAdded => 'Bogmærke tilføjet';

  @override
  String get bookmarkRemoved => 'Bogmærke fjernet';

  @override
  String get selectGift => 'Vælg Gave';

  @override
  String giftSent(String name) {
    return 'Gave sendt til: $name';
  }

  @override
  String get premiumListening => 'Premium lytning';

  @override
  String get noCollectionsYet => 'Ingen samlinger endnu.';

  @override
  String get createFirstCollection => 'Opret din første samling!';

  @override
  String storiesCount(int count) {
    return '$count historier';
  }

  @override
  String get addedToCollection => 'Tilføjet til samling';

  @override
  String get removedFromCollection => 'Fjernet fra samlingen';

  @override
  String get reviewRecording => 'Gennemgå optagelse';

  @override
  String get rerecord => 'Genoptag';

  @override
  String get exitRecordingTitle => 'Afslut optagelse';

  @override
  String get exitRecordingMessage => 'Afslut optagelsesmeddelelse';

  @override
  String get effectAdded => 'Effekt tilføjet';

  @override
  String get cutRegions => 'Klip regioner';

  @override
  String get recording => 'Optagelse';

  @override
  String get ready => 'Klar';

  @override
  String get voiceNote => 'Stemmenote';

  @override
  String get ecoCancellation => 'Øko-annullering';

  @override
  String get audioCompression => 'Lydkomprimering';

  @override
  String get scriptReading => 'Læsning';

  @override
  String get scriptWriting => 'Skrivning';

  @override
  String get scriptWritingHint => 'Tip til manuskriptskrivning';

  @override
  String get enterScriptHint => 'Indtast scripttip';

  @override
  String get audioEditor => 'Audio Editor';

  @override
  String get trimAudio => 'Trim lyd';

  @override
  String get audioEffects => 'Lydeffekter';

  @override
  String get fadeEffects => 'Fade effekter';

  @override
  String get backgroundMusic => 'Baggrundsmusik';

  @override
  String get noiseReduction => 'Støjreduktion';

  @override
  String get bassBoost => 'Bas Boost';

  @override
  String get reverb => 'rumklang';

  @override
  String get duration => 'Varighed';

  @override
  String get applyChanges => 'Anvend ændringer';

  @override
  String get bgMusicRain => 'Regn';

  @override
  String get bgMusicForest => 'Skov';

  @override
  String get bgMusicPiano => 'klaver';

  @override
  String get bgMusicLofi => 'Lofi';

  @override
  String get bgMusicOcean => 'Ocean';

  @override
  String get bgMusicCafe => 'Cafe';

  @override
  String get equalizer => 'Equalizer';

  @override
  String get bass => 'Bas';

  @override
  String get treble => 'Diskant';

  @override
  String get reset => 'Nulstil';

  @override
  String get addBookmark => 'Tilføj bogmærke';

  @override
  String get bookmarks => 'Bogmærker';

  @override
  String get noBookmarks => 'Ingen bogmærker endnu.';

  @override
  String get downloadForOffline => 'Download offline';

  @override
  String get downloading => 'Downloader...';

  @override
  String get deleteDownload => 'Slet download';

  @override
  String get deleteDownloadConfirm => 'Slet Download Bekræft';

  @override
  String get shareAtTime => 'Del til tiden';

  @override
  String get searchWord => 'Søg i Word';

  @override
  String get chapterTitle => 'Kapiteltitel';

  @override
  String get apply => 'Ansøg';

  @override
  String get maxDistance => 'Max afstand';

  @override
  String get defaultUserName => 'Bruger';

  @override
  String get insufficientCoinsForSuperLike =>
      'Utilstrækkelige mønter til Editor\'s Choice!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'Historien blev ikke fundet';

  @override
  String get continueListening => 'Fortsæt med at lytte';

  @override
  String get continueReadingPrefix => 'Hvor du tog afsted:';

  @override
  String get startListening => 'START AT LYTTE';

  @override
  String get minutesAbbr => 'min';

  @override
  String get audioNote => 'Lydnote';

  @override
  String get commentAction => 'Kommentar';

  @override
  String get commentNotificationTitle => 'Ny kommentar til din historie! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username kommenterede et citat: \"$username\"';
  }

  @override
  String get tokenError => 'Tokenoplysninger er ikke tilgængelige.';

  @override
  String get socialLikeNotifTitle => 'Nyt like';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name kunne lide dit indlæg: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'Nyt svar';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name svarede på dit indlæg: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Citeret';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name citerede dit indlæg: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'Genindsendt';

  @override
  String socialRepostNotifBody(String name) {
    return '$name genindsendte dit indlæg.';
  }

  @override
  String get codexCoinRateTR => '1 Codex-mønt = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 Codex-mønt = 0,20';

  @override
  String codexCoinLabel(int amount) {
    return 'beløb CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Administration og indstillinger';

  @override
  String get loginRequired => 'Log venligst ind';

  @override
  String get noDrafts => 'Ingen kladder fundet.';

  @override
  String get defaultShareText => 'Citat fra Codex-historier...';

  @override
  String get requiredField => 'Dette felt er påkrævet';

  @override
  String get passwordMismatch => 'Adgangskoder stemmer ikke overens';

  @override
  String get other => 'Andet';

  @override
  String get postUpdated => 'Opslaget er opdateret!';

  @override
  String get commentDeleted => 'Kommentar slettet!';

  @override
  String get editComment => 'Rediger kommentar';

  @override
  String get commentUpdated => 'Kommentar opdateret!';

  @override
  String get userBlockedYou => 'Denne bruger blokerede dig';

  @override
  String get unblock => 'Fjern blokering';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'AKTIV';

  @override
  String get premiumFeatureNoAds => 'Annoncefri oplevelse';

  @override
  String get premiumFeatureMonthlyCoins => '45 Codex-mønter hver måned';

  @override
  String get premiumFeatureBadge => 'Eksklusivt premium-badge';

  @override
  String premiumExpiryDate(String date) {
    return 'Udløber: $date';
  }

  @override
  String get purchaseButton => 'Køb';

  @override
  String get restorePurchases => 'Gendan køb';

  @override
  String get coinPackageSubtitle => 'Codex møntpakke';

  @override
  String get premiumActivated => 'Premium-medlemskab aktiveret! 🎉';

  @override
  String get giftReceivedTitle => 'Gave modtaget! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName sendte dig $senderName mønter for \'$senderName\'!';
  }

  @override
  String get giftSentTitle => 'Gave sendt ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Du sendte $amount-mønter til forfatteren $amount.';
  }

  @override
  String get premiumActiveTitle => 'Premium aktiv! 🌟';

  @override
  String get premiumActiveBody =>
      'Dit Codex Premium-medlemskab er blevet aktiveret. Tak!';

  @override
  String get coinsLoadedTitle => 'Mønter indlæst 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Mønter tilføjet til din konto. God læsning!';
  }

  @override
  String get editorsChoiceDesc => 'Skal læses, tjek bestemt ud';

  @override
  String get channels => 'Kanaler';

  @override
  String get createChannel => 'Opret kanal';

  @override
  String get channelDesc => 'Beskrivelse';

  @override
  String get channelNameHint => 'Eks: Bogklub';

  @override
  String get joinChannel => 'Tilmeld dig kanalen';

  @override
  String get channelMembers => 'Medlemmer';

  @override
  String get noChannels => 'Ingen kanaler endnu. Opret en!';

  @override
  String get createChannelTitle => 'Opret kanal';

  @override
  String get noPinnedMessages => 'Ingen fastgjorte beskeder.';

  @override
  String pinnedBy(String senderName) {
    return 'Fastgjort af $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Langsom tilstand aktiv. Vent venligst ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Uploader medier...';

  @override
  String get shareImage => 'Del billede';

  @override
  String get shareVideo => 'Del video';

  @override
  String get camera => 'Kamera';

  @override
  String get moderationSettings => 'Modereringsindstillinger';

  @override
  String get slowMode => 'Langsom tilstand';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s ventetid mellem beskeder';
  }

  @override
  String get selectDuration => 'Vælg varighed';

  @override
  String userMutedFor(String duration) {
    return 'Bruger slået fra for $duration';
  }

  @override
  String get myProfile => 'Min profil';

  @override
  String get promoteToAdmin => 'Forfrem til Admin';

  @override
  String get demoteAdmin => 'Fjern Admin';

  @override
  String get muteUser => 'Lydløs';

  @override
  String get kick => 'Spark';

  @override
  String get ban => 'Forbud';

  @override
  String get unpinMessage => 'Frigør besked';

  @override
  String get pinMessage => 'Pin besked';

  @override
  String welcomeToRoom(String roomName) {
    return 'Velkommen til # $roomName værelse!';
  }

  @override
  String get startConversation => 'Start samtale.';

  @override
  String get typeToSearch => 'Skriv for at søge';

  @override
  String noResultsFor(String query) {
    return 'Ingen resultater for \"$query\"';
  }

  @override
  String get changePassword => 'Skift adgangskode';

  @override
  String get oldPassword => 'Gammel adgangskode';

  @override
  String get newPassword => 'Ny adgangskode';

  @override
  String get passwordRequired => 'Adgangskode påkrævet';

  @override
  String get incorrectPassword => 'Forkert adgangskode';

  @override
  String get passwordUpdated => 'Adgangskoden blev opdateret';

  @override
  String enterRoomPassword(String roomName) {
    return 'Indtast adgangskode til #$roomName';
  }

  @override
  String get textChannels => 'TEKSTKANALER';

  @override
  String get createTextChannel => 'Opret tekstkanal';

  @override
  String get textChannel => 'Tekstkanal';

  @override
  String get lockedChannel => 'Låst kanal (krypteret)';

  @override
  String get editChannel => 'Rediger kanal';

  @override
  String get channelDescription => 'Kanalbeskrivelse';

  @override
  String get members => 'MEDLEMMER';

  @override
  String get online => 'ONLINE';

  @override
  String get offline => 'Offline';

  @override
  String get owner => 'Ejer';

  @override
  String get admin => 'Admin';

  @override
  String slowModeDesc(int seconds) {
    return 'Medlemmer kan sende beskeder hvert $seconds sekund.';
  }

  @override
  String get channelCreated => 'Kanal oprettet';

  @override
  String get channelDeleted => 'Kanal slettet';

  @override
  String get deleteChannelConfirm =>
      'Er du sikker på, at du vil slette denne kanal? Kan ikke fortrydes.';

  @override
  String get leaveChannelConfirm =>
      'Er du sikker på, at du vil forlade denne kanal?';

  @override
  String get messagePinned => 'Meddelelsen er fastgjort';

  @override
  String get messageUnpinned => 'Beskeden er frigjort';

  @override
  String get searchChannels => 'Søg efter kanaler';

  @override
  String get searchMembers => 'Søg medlemmer';

  @override
  String get noMembers => 'Ingen medlemmer fundet';

  @override
  String get gallery => 'Galleri';

  @override
  String get copyText => 'Kopier tekst';

  @override
  String get readingListCreated => 'Læseliste oprettet';

  @override
  String get readingListDeleted => 'Læseliste slettet';

  @override
  String get addToReadingList => 'Tilføj til læseliste';

  @override
  String get createReadingList => 'Opret læseliste';

  @override
  String get publicList => 'Offentlig';

  @override
  String get privateList => 'Privat liste';

  @override
  String get emptyReadingList => 'Denne læseliste er tom';

  @override
  String get join => 'Deltag';

  @override
  String get required => 'Påkrævet';

  @override
  String get closeSearch => 'Luk søgning';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Tjek læselisten \'$listName\' jeg lavede på Codex! Indeholder $listName fantastiske historier.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Min Codex læseliste: $listName';
  }

  @override
  String get noReadingListsCreated =>
      'Du har ikke oprettet nogen lister endnu.';

  @override
  String get noPublicReadingLists =>
      'Ingen offentlige lister for denne bruger.';

  @override
  String get untitledCollection => 'Unavngivet samling';

  @override
  String get shareList => 'Del liste';

  @override
  String get addMembers => 'Tilføj medlemmer';

  @override
  String get broadcastChannel => 'Broadcast Channel';

  @override
  String get broadcastRoom => 'Udsendelsesrum';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Kun administratorer kan skrive indlæg i dette rum.';

  @override
  String get roomCapacity => 'Rum kapacitet';

  @override
  String get unlimited => 'Ubegrænset';

  @override
  String usersCount(int count) {
    return '$count Brugere';
  }

  @override
  String get roomFull => 'Værelse fuld';

  @override
  String get joinRoom => 'Deltag i værelset';

  @override
  String chapterAge(String age) {
    return 'Kapitel $age';
  }

  @override
  String get synopsis => 'Synopsis';

  @override
  String get nextBook => 'Næste bog';

  @override
  String get currentlyReading => 'Læser i øjeblikket';

  @override
  String get editorsChoiceAction => 'Redaktørens valg';

  @override
  String matchScore(int score) {
    return '%$score Match';
  }

  @override
  String get nearby => 'I nærheden';

  @override
  String get editMatchProfile => 'Rediger matchprofil';

  @override
  String get photosMax5 => 'Billeder (maks. 6)';

  @override
  String get booksReadCount => 'Læste bøger';

  @override
  String get favoriteBook => 'Yndlingsbog';

  @override
  String get top10Books => 'Yndlingsbøger';

  @override
  String get bookLabel => 'Bog';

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
  String get publishedANewStory => 'udgivet en ny historie';

  @override
  String get publishedANewChapter => 'udgivet et nyt kapitel';

  @override
  String get codexChatTitle => 'Chat med Codex';

  @override
  String get codexChatSubtitle => 'Chat med karakterer';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Forbereder Codex...';

  @override
  String get codexActivate => 'Aktiver Codex';

  @override
  String get codexLoadingInfo =>
      'Downloader Codex-motor (~2,5 GB). Dette er en engangsproces til fuldt offline brug.';

  @override
  String get codexFirstTimeInfo =>
      'For at chatte med denne karakter skal jeg downloade Codex-motoren til din telefon (~2,5 GB). Når den er downloadet, fungerer den 100 % offline.';

  @override
  String get stopDownload => 'Stop download';

  @override
  String get codexOfflineSupport => 'Intet internet påkrævet efter download';

  @override
  String get poweredByCodex => 'Drevet af Codex';

  @override
  String get aboutCodex => 'Om Codex';

  @override
  String get codexDescription =>
      'Codex er en proprietær AI-motor udviklet specifikt til Codex Story. Al behandling sker direkte på din enhed.';

  @override
  String get codexLabelEngine => '🚀 Motor';

  @override
  String get codexLabelPrivacy => '🔒 Privatliv';

  @override
  String get codexLabelInternet => '🌐 Internet';

  @override
  String get codexLabelChat => '💬 Chat';

  @override
  String get codexStatusUnlimitedChat => 'Ubegrænset beskeder';

  @override
  String get codexStatusPrivacyInfo => 'Data forlader aldrig enheden';

  @override
  String get codexStatusNoInternet => 'Ikke påkrævet (Fuldt offline)';

  @override
  String get codexStatusCheckingDevice => 'Kontrollerer enhed...';

  @override
  String get codexStatusCheckingModel => 'Kontrollerer modelfil...';

  @override
  String get codexStatusLoadingContext =>
      'Indlæser kapitler og karakterkontekst...';

  @override
  String get codexStatusStartingSession => 'Starter karaktersession...';

  @override
  String get codexToChatWith => 'at chatte med';

  @override
  String codexChatHint(String characterName) {
    return 'Tal med $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'Modelfil blev ikke fundet. Download venligst først.';

  @override
  String get storyWorldTitle => 'Historiens verden';

  @override
  String get charactersTab => 'Karakterer';

  @override
  String get glossaryTab => 'Ordliste';

  @override
  String get timelineTab => 'Tidslinje';

  @override
  String get factionsTab => 'Fraktioner';

  @override
  String get worldMapTab => 'Verdenskort';

  @override
  String get relationMapTab => 'Relationskort';

  @override
  String get factionName => 'Fraktionens navn';

  @override
  String get factionMotto => 'Motto';

  @override
  String get factionMottoHint => 'Eks: Sammenhold er styrke...';

  @override
  String get factionDescription => 'Beskrivelse';

  @override
  String get factionColor => 'Farve';

  @override
  String get factionMembers => 'Medlemmer';

  @override
  String get addFaction => 'Tilføj fraktion';

  @override
  String get editFaction => 'Rediger fraktion';

  @override
  String get noFactionsYet => 'Ingen fraktioner tilføjet endnu.';

  @override
  String get selectMembers => 'Vælg medlemmer';

  @override
  String memberCount(int count) {
    return '$count Medlemmer';
  }

  @override
  String get addRelation => 'Tilføj relation';

  @override
  String get editRelation => 'Rediger relation';

  @override
  String get relationType => 'Type';

  @override
  String get relationRomantic => '❤️ Romantisk';

  @override
  String get relationEnemy => '⚔️ Fjende';

  @override
  String get relationFamily => '👨‍👩‍👧 Familie';

  @override
  String get relationAlly => '🤝 Allierede';

  @override
  String get relationRival => '🔥 Rival';

  @override
  String get relationMentor => '🎓 Mentor';

  @override
  String get relationBetrayal => '💔 Forræderi';

  @override
  String get relationServant => '🛡️ Tjener';

  @override
  String get relationPolitical => '🏛️ Politisk';

  @override
  String get relationMysterious => '❓ Mystisk';

  @override
  String get relationDescription => 'Beskrivelse';

  @override
  String get relationStrength => 'Relationsstyrke';

  @override
  String get relationDirection => 'Retning';

  @override
  String get oneWay => 'En vej';

  @override
  String get twoWay => 'To vejs';

  @override
  String get showAll => 'Alle';

  @override
  String get connections => 'forbindelser';

  @override
  String get noRelationsYet => 'Ingen karakterrelationer tilføjet endnu.';

  @override
  String get selectCharacter => 'Vælg Tegn';

  @override
  String get fromCharacter => 'Fra';

  @override
  String get toCharacter => 'Til';

  @override
  String get characterStatus => 'Status';

  @override
  String get statusAlive => 'I live';

  @override
  String get statusDead => 'Død';

  @override
  String get statusMissing => 'Mangler';

  @override
  String get statusUnknown => 'Ukendt';

  @override
  String get firstAppearance => 'Første optræden';

  @override
  String get firstAppearanceHint => 'Eksempel: Kapitel 3';

  @override
  String get personalityTraits => 'Personlighedstræk';

  @override
  String get addTrait => 'Tilføj egenskab';

  @override
  String get traitName => 'Egenskabsnavn';

  @override
  String get traitNameHint => 'Eks: Mod';

  @override
  String get traitValue => 'Værdi (1-10)';

  @override
  String get characterGallery => 'Karaktergalleri';

  @override
  String get addImage => 'Tilføj billede';

  @override
  String get characterProfile => 'Karakterprofil';

  @override
  String get worldMap => 'Verdenskort';

  @override
  String get uploadMap => 'Upload kort';

  @override
  String get addPin => 'Tilføj pin';

  @override
  String get editPin => 'Rediger pin';

  @override
  String get pinTitle => 'Stedsnavn';

  @override
  String get pinDescription => 'Placeringsbeskrivelse';

  @override
  String get noPinsYet => 'Ingen pins tilføjet endnu.';

  @override
  String get noMapYet => 'Intet verdenskort er uploadet endnu.';

  @override
  String get tapToAddPin => 'Tryk på kortet for at tilføje en nål';

  @override
  String get authorControls => 'Forfatterkontrol';

  @override
  String get visibilitySettings => 'Indstillinger for synlighed';

  @override
  String get hideItem => 'Skjul';

  @override
  String get showItem => 'Vis';

  @override
  String get spoilerProtection => 'Spoiler beskyttelse';

  @override
  String get visibleAfterChapter => 'Synlig efter kapitel';

  @override
  String get worldStats => 'Verdensstatistik';

  @override
  String get hiddenItems => 'Skjulte genstande';

  @override
  String get visibleItems => 'Synlige genstande';

  @override
  String get exploreWorld => 'Udforsk verden';

  @override
  String get worldBuilding => 'Verdensbygning';

  @override
  String get noContentYet => 'Intet indhold tilføjet endnu.';

  @override
  String get writeToCreateStory => 'Skriv for at skabe en historie';

  @override
  String get recordToCreateStory => 'Optag for at skabe en historie';

  @override
  String get voiceNoteManagementDesc =>
      'Der er knyttet en stemmebesked til din historie. Hvad vil du gerne lave?';

  @override
  String get draftAutoLoaded => 'Udkast automatisk indlæst';

  @override
  String get draftFound => 'Udkast fundet';

  @override
  String get draftRestoreQuestion =>
      'Du har en ikke-gemt kladde. Vil du indlæse den?';

  @override
  String get noDelete => 'Nej, slet';

  @override
  String get yesLoad => 'Ja, Load';

  @override
  String get selectHint => 'Vælg...';

  @override
  String get currentMembers => 'Nuværende medlemmer';

  @override
  String get charactersCount => 'tælle tegn';

  @override
  String get wordCountLabel => 'tælle ord';

  @override
  String get overview => 'Oversigt';

  @override
  String get analytics => 'Analytics';

  @override
  String get quickLook => 'Hurtigt kig';

  @override
  String get likesNoun => 'Synes godt om';

  @override
  String get commentsNoun => 'Kommentarer';

  @override
  String get libraryNoun => 'Bibliotek';

  @override
  String get authorNoteTab => 'Forfatterens note';

  @override
  String get storyTip => 'Story tip';

  @override
  String get dashboardAuthorNoteDesc =>
      'Sørg for, at dit forsidebillede er af høj kvalitet. Læsere klikker på attraktive forsider 40 % mere.';

  @override
  String get formatInteractive => 'Interaktiv historie';

  @override
  String get formatStandard => 'Standard';

  @override
  String get interactiveStoryDesc =>
      'Skab en interaktiv fiktion med forgrenede stier og forskellige slutninger baseret på læserens valg.';

  @override
  String get standardStoryDesc =>
      'Traditionel lineær læseoplevelse skrevet kapitel for kapitel.';

  @override
  String get nodes => 'Noder';

  @override
  String get roadmap => 'Køreplan';

  @override
  String get howToWriteInteractive =>
      'Hvordan skriver man en interaktiv historie?';

  @override
  String get howToWriteStep1Title => 'Opret startnode';

  @override
  String get howToWriteStep1Desc =>
      'Den første node, du tilføjer, bliver historiens indgangspunkt.';

  @override
  String get howToWriteStep2Title => 'Skriv historietekst';

  @override
  String get howToWriteStep2Desc =>
      'Skriv de afsnit, som læseren vil se inde i noden.';

  @override
  String get howToWriteStep3Title => 'Tilføj beslutningsmuligheder';

  @override
  String get howToWriteStep3Desc =>
      'Tilføj knapper som \'Gå til venstre\', \'Gå til højre\' for læseren.';

  @override
  String get howToWriteStep4Title => 'Link noder sammen';

  @override
  String get howToWriteStep4Desc =>
      'Vælg hvilken node hver beslutning fører til.';

  @override
  String get howToWriteStep5Title => 'Indstil slutpunkter';

  @override
  String get howToWriteStep5Desc =>
      'Marker noder, hvor historien ender, som \'End Point\'.';

  @override
  String get gotItClose => 'Forstår det, tæt på';

  @override
  String get totalNodes => 'Total noder';

  @override
  String get endPoints => 'Slutpunkter';

  @override
  String get noChoiceNodes => 'Ingen valg';

  @override
  String get unlinkedOptions => 'Frakoblet';

  @override
  String get fullyLinked => 'Fuldt forbundet';

  @override
  String get missingLink => 'Manglende link';

  @override
  String get noOptions => 'Ingen muligheder';

  @override
  String get endNode => 'Slut node';

  @override
  String get unlinked => 'Frakoblet';

  @override
  String get notSet => 'Ikke indstillet';

  @override
  String nodeOptions(int count) {
    return 'Valgmuligheder: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Er du sikker på, at du vil slette denne node og dens tilknyttede muligheder?';

  @override
  String get treeStartNode => 'Start node';

  @override
  String get treeNormalNode => 'Almindelig Node';

  @override
  String get treeEndNode => 'Slut node';

  @override
  String get treeWarning => 'Mangler/fejl';

  @override
  String routeTo(String target) {
    return 'Mål: $target';
  }

  @override
  String get nodeEditor => 'Node Editor';

  @override
  String get addNode => 'Tilføj ny node';

  @override
  String get editNode => 'Rediger node';

  @override
  String get nodeTitle => 'Node titel';

  @override
  String get nodeContent => 'Historieindhold';

  @override
  String get nodeTitleHint => 'Eks: Den mørke skov';

  @override
  String get nodeContentHint =>
      'Hvad sker der i denne del af historien? Beskriv scenen...';

  @override
  String get nodeIsEnd => 'Er dette et SLUTpunkt?';

  @override
  String get nodeIsEndDesc =>
      'Hvis valgt, gives der ingen muligheder, og historien slutter her.';

  @override
  String get options => 'Valgmuligheder';

  @override
  String get addOption => 'Tilføj mulighed';

  @override
  String get optionTextHint => 'Eks: Gå dybere ind i skoven';

  @override
  String get targetNodeNotSet => 'Målknude ikke angivet';

  @override
  String targetNodeSet(String target) {
    return 'Mål: $target';
  }

  @override
  String get selectTargetNode => 'Vælg Target Node';

  @override
  String get nodeStartStart => 'Start forfra';

  @override
  String nodeTransitions(int count) {
    return 'Trin $count';
  }

  @override
  String get decisionRequired => 'Nødvendig beslutning:';

  @override
  String get noOptionForReader => 'Ingen muligheder tilføjet for læseren her.';

  @override
  String get optionNotLinked =>
      'Denne mulighed er ikke knyttet til nogen node endnu!';

  @override
  String get storyEnd => 'SLUTTEN';

  @override
  String storyEndSteps(int count) {
    return 'Du nåede denne ende i $count trin!';
  }

  @override
  String get storyEndChoices => 'Dine valg førte dig til denne afslutning.';

  @override
  String get playAgainDiff => 'Spil igen med forskellige valg';

  @override
  String get badgeInteractive => 'INTERAKTIV';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'LYDBOG';

  @override
  String get likeLoginRequired => 'Du skal logge ind for at like.';

  @override
  String get giftLoginRequired => 'Du skal logge ind for at sende en gave.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Mønter sendt til forfatter! Tak 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Kunne ikke sende gave: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Der opstod en fejl: $error';
  }

  @override
  String get targetNodeNotFound => 'Målknudepunktet blev ikke fundet.';

  @override
  String get noDataFound => 'Ingen data fundet.';

  @override
  String get goBack => 'Gå tilbage';

  @override
  String welcomeUser(String name) {
    return 'Velkommen, $name';
  }

  @override
  String get writeJourneyReady =>
      'Hvad kan du gøre i dag på din forfatterrejse?';

  @override
  String get coAuthors => 'Medforfattere';

  @override
  String get addCoAuthor => 'Tilføj';

  @override
  String get noCoAuthorsYet => 'Ingen medforfattere endnu.';

  @override
  String get searchUserHint => 'Søg med brugernavn...';

  @override
  String get coAuthorInviteTitle => 'Invitation til medforfatter';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName føjede dig som medforfatter til historien \'$senderName\'!';
  }

  @override
  String get unnamedStory => 'Unavngiven historie';

  @override
  String get anonymousWriter => 'En forfatter';

  @override
  String currentlyEditing(String name) {
    return 'Redigerer i øjeblikket: $name';
  }

  @override
  String get unnamedCoAuthor => 'Medforfatter';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Vi anbefaler at lade mindst 3 kapitler være fri til Codex Originals. Hvis læserne nyder de første kapitler, vil de gerne købe resten af ​​historien.';

  @override
  String get swipeUpForNextCody => 'Swipe op for næste Cody\'s';

  @override
  String get featuresSection => 'FUNKTIONER';

  @override
  String get codexWrapped => 'Codex indpakket';

  @override
  String get codexWrappedDesc => 'Dit årlige læseresumé';

  @override
  String get readingChallenges => 'Læseudfordringer';

  @override
  String get readingChallengesDesc => 'Sæt dine læsemål';

  @override
  String get writingStreak => 'Skriverække';

  @override
  String get writingStreakDesc => 'Spor din daglige skrivevane';

  @override
  String get bookClubs => 'Bogklubber';

  @override
  String get bookClubsDesc => 'Læs og diskuter sammen';

  @override
  String get writingMarathon => 'Skrivemaraton';

  @override
  String get writingMarathonDesc => 'Begivenheder i NaNoWriMo-stil';

  @override
  String get wrappedLoading => 'Opsummerer dit år...';

  @override
  String get wrappedNoData => 'Ikke nok data endnu';

  @override
  String get wrappedNoDataDesc =>
      'Fortsæt med at læse og skrive for at låse din Codex Wrapped op!';

  @override
  String get wrappedSwipe => 'Swipe';

  @override
  String wrappedYourYear(int year) {
    return '$year var dit år!';
  }

  @override
  String get wrappedStoriesRead => 'læste historier';

  @override
  String get wrappedTopGenre => 'Top genre';

  @override
  String get wrappedTopGenreDesc => 'Genren, der stjal dit hjerte';

  @override
  String get wrappedReadingTime => 'Samlet læsetid';

  @override
  String get wrappedReadingTimeDesc =>
      'timer brugt på at dykke ned i historier';

  @override
  String get wrappedWordsRead => 'Ord Marathon';

  @override
  String get wrappedWordsReadDesc => 'ord læst';

  @override
  String get wrappedWriterSoul => 'Forfatterens sjæl';

  @override
  String get wrappedWriterSoulDesc => 'ord skrevet';

  @override
  String wrappedPercentile(int percentile) {
    return 'Du er i top $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Blandt Codex-læsere';

  @override
  String get wrappedLongestStreak => 'Længste Streak';

  @override
  String get wrappedLongestStreakDesc =>
      'på hinanden følgende skrivedage - fantastisk!';

  @override
  String get quizTitle => 'Hvilken karakter er du?';

  @override
  String get quizDesc => 'Tag personlighedsquizzen!';

  @override
  String get quizYouAre => 'Du er...';

  @override
  String quizShareText(String name) {
    return 'Jeg fik $name! Hvilken karakter er du? #Codex';
  }

  @override
  String get quizChatBtn => 'Chat';

  @override
  String get quoteStudioTitle => 'Citatkort';

  @override
  String get quoteStudioShareBtn => 'Del';

  @override
  String get quoteCardTitle => 'Citatkort';

  @override
  String get quoteShare => 'Del';

  @override
  String get challengesTitle => 'Læseudfordringer';

  @override
  String get challengesEmpty => 'Der er ikke sat mål endnu';

  @override
  String get challengesEmptyDesc => 'Sæt læsemål for at booste din motivation!';

  @override
  String get challengesAddGoal => 'Tilføj mål';

  @override
  String get challengesPickGoal => 'Vælg et mål';

  @override
  String get challengesSetTarget => 'Indstil dit mål';

  @override
  String challengesGoalSet(int target) {
    return 'Målsæt: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Læsemål';
  }

  @override
  String get challengeGenreExplorer => 'Genre Explorer';

  @override
  String get challengeNewAuthors => 'Ny forfatteropdagelse';

  @override
  String get challengeReadingMarathon => 'Læsemarathon';

  @override
  String get challengeChapterHunter => 'Kapiteljæger';

  @override
  String get streakTitle => 'Skriverække';

  @override
  String get streakDaysInRow => 'dage i træk';

  @override
  String streakLongest(int days) {
    return 'Længste: $days dage';
  }

  @override
  String get streakCalendar => 'Skrive kalender';

  @override
  String get streakDailyGoal => 'Dagligt mål';

  @override
  String get streakRecordStreak => 'Record Streak';

  @override
  String get streakFreezing => 'Streak fryser!';

  @override
  String get streakFreezingDesc =>
      'Du har ikke skrevet i dag. Red din streak for 10 mønter!';

  @override
  String get streakRescue => 'Redning';

  @override
  String get streakRescued => 'Streak reddet! 🔥';

  @override
  String get streakNotEnoughCoins => 'Ikke nok mønter';

  @override
  String get streakLessLabel => 'Mindre';

  @override
  String get streakMoreLabel => 'Mere';

  @override
  String get streakWords => 'Ord';

  @override
  String get bookClubTitle => 'Bogklubber';

  @override
  String get bookClubDiscover => 'Opdag';

  @override
  String get bookClubMine => 'Mine klubber';

  @override
  String get bookClubCreate => 'Opret klub';

  @override
  String get bookClubJoin => 'Deltag';

  @override
  String get bookClubJoined => 'Meldte sig ind i klubben! 🎉';

  @override
  String get bookClubCreated => 'Klubben oprettet! 🎉';

  @override
  String get bookClubNoClubs => 'Ingen klubber endnu. Opret den første!';

  @override
  String get bookClubNoJoined =>
      'Du har ikke meldt dig ind i nogen klubber endnu';

  @override
  String get bookClubName => 'Klubbens navn';

  @override
  String get bookClubDescription => 'Beskrivelse';

  @override
  String get bookClubStoryId => 'Historie-id (valgfrit)';

  @override
  String bookClubMembers(int count) {
    return '$count medlemmer';
  }

  @override
  String get liveReadingTitle => 'Live læsning';

  @override
  String get liveLabel => 'LIVE';

  @override
  String get liveListeners => 'lyttere';

  @override
  String get liveYouAreReading => 'Du læser';

  @override
  String get liveYouAreListening => 'At lytte';

  @override
  String get liveReading => 'Du læser';

  @override
  String get liveListening => 'At lytte';

  @override
  String get liveWriteMsg => 'Skriv en besked...';

  @override
  String get liveChatHint => 'Skriv en besked...';

  @override
  String get liveSessionEnded => 'Session afsluttet';

  @override
  String get betaReaderTitle => 'Vælg Beta-læsere';

  @override
  String get betaReaderInfo =>
      'Udvalgte læsere kan læse og kommentere kapitlet, inden det udgives. Du kan vælge op til 5 personer.';

  @override
  String betaReaderSend(int count) {
    return 'Send ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Sendt til $count beta-læsere! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Ingen følgere fundet';

  @override
  String get betaInviteTitle => '📝 Invitation til betalæsning';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Du er blevet inviteret til at læse \"$storyTitle\" — $storyTitle før den udgives!';
  }

  @override
  String get marathonTitle => 'Skrivemaraton';

  @override
  String get marathonStyle => 'NaNoWriMo stil';

  @override
  String get marathonActiveEvents => 'Aktive begivenheder';

  @override
  String get marathonLeaderboard => '🏆 Leaderboard';

  @override
  String get marathonNoEvents => 'Ingen aktive begivenheder lige nu';

  @override
  String get marathonComingSoon => 'Det store maraton starter i november!';

  @override
  String get marathonJoin => 'Deltag';

  @override
  String marathonTargetWords(int target) {
    return 'Mål: $target ord';
  }

  @override
  String get marathonJoined => 'Du deltog i maraton! ✍️';

  @override
  String get marathonWords => 'ord';

  @override
  String marathonTarget(int count) {
    return 'Mål: $count ord';
  }

  @override
  String marathonWordCount(int count) {
    return '$count ord';
  }

  @override
  String get giftChapterTitle => '🎁 Episodegave!';

  @override
  String get giftChapterPrice => 'For 5 mønter';

  @override
  String get giftSearchUser => 'Søg bruger...';

  @override
  String get giftSendBtn => 'Send 🎁';

  @override
  String get giftNotEnoughCoins => 'Ikke nok mønter';

  @override
  String get giftAlreadyOwned => 'Denne bruger ejer allerede dette kapitel';

  @override
  String get giftNotifTitle => '🎁 Kapitelgave!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender gav dig kapitlet \"$sender\"!';
  }

  @override
  String get audioComments => 'Lydkommentarer';

  @override
  String get audioCommentsRecord => 'Optag';

  @override
  String get audioCommentsStop => 'Stop';

  @override
  String get audioCommentsEmpty =>
      'Ingen lydkommentarer endnu. Vær den første! 🎙️';

  @override
  String get audioCommentAdded => 'Lydkommentar tilføjet!';

  @override
  String get spoilerLabel => '⚠️ Spoiler — Tryk for at afsløre';

  @override
  String purchaseBuyAll(int price) {
    return 'Køb alle ($price mønter)';
  }

  @override
  String get purchaseBuyAllDesc => 'Lås alle kapitler op på én gang';

  @override
  String get purchaseBuyAllTitle => 'Køb alle kapitler';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Låse alle kapitler op for $price-mønter? (20% rabat!)';
  }

  @override
  String get purchaseBuyBtn => 'KØB';

  @override
  String get purchaseSuccess => 'Alle kapitler er låst op! 🎉';

  @override
  String get pdfExportTitle => 'Download som PDF';

  @override
  String get pdfExportDesc => 'Læs historien offline';

  @override
  String get pdfGenerating => 'Genererer PDF...';

  @override
  String get pdfGenerateError => 'Kunne ikke generere PDF';

  @override
  String get voiceMappingTitle => 'Stemmekortlægning';

  @override
  String get voiceMappingSave => 'Gem';

  @override
  String get voiceMappingInfo =>
      'Vælg en anden stemme for hver karakter. Under TTS-læsning vil dialoger blive læst med den tilknyttede stemme.';

  @override
  String get voiceMappingSaved => 'Stemmekortlægninger gemt! 🎙️';

  @override
  String get voiceMappingNarrator => 'Fortæller';

  @override
  String get fanficLabel => 'Fan Fiction';

  @override
  String get fanficOriginalStory => 'Original historie';

  @override
  String get fanficBadge => 'FAN FICTION';

  @override
  String get fanficCreateLabel => 'Er dette en fan fiction?';

  @override
  String get fanficSelectOriginal => 'Vælg den originale historie';

  @override
  String get storyViews => 'Visninger';

  @override
  String get storyLikes => 'Synes godt om';

  @override
  String get storyStatus => 'Status';

  @override
  String get storyCompleted => 'Afsluttet';

  @override
  String get storyOngoing => 'Løbende';

  @override
  String get storyCopyright => 'Copyright';

  @override
  String get storyAllRightsReserved => 'Alle rettigheder forbeholdes';

  @override
  String get storyTargetAudience => 'Målgruppe';

  @override
  String get storyGeneral => 'Generelt';

  @override
  String storyChapter(int num) {
    return 'Kapitel $num';
  }

  @override
  String get settingsLibrary => 'Bibliotek';

  @override
  String get editorPicksManagement => 'Editor\'s Picks Management';

  @override
  String get editorPicksAddList => 'Tilføj liste';

  @override
  String get editorPicksCreateNew => 'Opret ny';

  @override
  String get editorPicksShowOnHome => 'Vis på Hjem';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Når denne funktion er slået fra, vises valg ikke på startsiden.';

  @override
  String get editorPicksNoneYet => 'Ingen redaktørens valg endnu';

  @override
  String get editorPicksGetStarted =>
      'Kom godt i gang med \"Tilføj liste\" eller \"Opret ny\"';

  @override
  String get editorPicksUntitled => 'Uden titel';

  @override
  String get editorPicksUnknown => 'Ukendt';

  @override
  String editorPicksStoryCount(int count) {
    return '$count historier';
  }

  @override
  String get editorPicksDeactivate => 'Deaktiver';

  @override
  String get editorPicksActivate => 'Aktiver';

  @override
  String get editorPicksChangePriority => 'Skift prioritet';

  @override
  String get editorPicksEdit => 'Rediger';

  @override
  String get editorPicksDeleteLabel => 'Slet';

  @override
  String get editorPicksPriorityHint => 'Prioritet (højere = top)';

  @override
  String get editorPicksCancel => 'ANNULLER';

  @override
  String get editorPicksSave => 'GEM';

  @override
  String get editorPicksDeleteTitle => 'Slet Vælg';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" vil blive slettet. Er du sikker?';
  }

  @override
  String get editorPicksDeleteButton => 'SLET';

  @override
  String get editorPicksImportPublicLists => 'Importer offentlige lister';

  @override
  String get editorPicksNoPublicLists => 'Ingen offentlige læselister fundet';

  @override
  String get editorPicksUnnamed => 'Unavngivet';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator historier';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" tilføjet til redaktørens valg!';
  }

  @override
  String get editorPicksDefaultCurator => 'Codex redaktører';

  @override
  String get editorPicksNewPickTitle => 'Nyt redaktørvalg';

  @override
  String get editorPicksTitleLabel => 'Titel';

  @override
  String get editorPicksTitleHint => 'Til regnvejrsdage...';

  @override
  String get editorPicksCuratorLabel => 'Redaktør navn';

  @override
  String get editorPicksCoverUrlLabel => 'Cover URL (valgfrit)';

  @override
  String get editorPicksTagsLabel => 'Tags (kommasepareret)';

  @override
  String get editorPicksTagsHint => 'romantisk, eventyr';

  @override
  String get editorPicksCreateButton => 'OPRET';

  @override
  String get editorPicksCreatedSuccess => 'Nyt valg oprettet!';

  @override
  String get editorPicksEditTitle => 'Rediger Vælg';

  @override
  String get editorPicksCoverUrlShort => 'Cover URL';

  @override
  String get editorPicksTagsShortLabel => 'Tags (komma)';

  @override
  String get editorPicksUpdateButton => 'OPDATERING';

  @override
  String get editorPicksSectionTitle => 'Redaktørens valg';

  @override
  String get storyDnaTitle => 'Din historie DNA';

  @override
  String get storyDnaSubtitle => 'Dine læsevaner';

  @override
  String get writerStories => 'Historier';

  @override
  String get writerReads => 'Læser';

  @override
  String get writerFollowers => 'Tilhængere';

  @override
  String get searchInStories => 'Søg i historier...';

  @override
  String get collaboratorsTab => 'Samarbejdspartnere';

  @override
  String get quickActions => 'Hurtige handlinger';

  @override
  String get previewAction => 'Forhåndsvisning';

  @override
  String get finishAction => 'Afslut';

  @override
  String get continueAction => 'Fortsæt';

  @override
  String get mapTab => 'Kort';

  @override
  String get relationsTab => 'Relationer';

  @override
  String get detailedAnalysis => 'Detaljeret Analyse';

  @override
  String get analyticsSubtitle => 'Oplev din historiepræstation og publikum.';

  @override
  String get editMetadata => 'Rediger metadata';

  @override
  String get markAsCompleted => 'Markér som afsluttet';

  @override
  String get markAsOngoing => 'Markér som igangværende';

  @override
  String get dangerZone => 'Farezone';

  @override
  String get deleteStoryPermanently => 'Slet historie permanent';

  @override
  String get globalRanking => 'GLOBAL RANKING';

  @override
  String get newAudioChapterTitle => 'Nyt lydkapitel';

  @override
  String get untitledStory => 'Uden titel';

  @override
  String get anAuthor => 'En forfatter';

  @override
  String get tapToContinue => 'Tryk for at fortsætte';

  @override
  String get deleteDraft => 'Slet kladde';

  @override
  String get deleteDraftConfirm =>
      'Er du sikker på, at du vil slette denne kladde permanent?';

  @override
  String get deleteAction => 'Slet';

  @override
  String get analysisTab => 'Analyse';

  @override
  String get notEnoughChaptersForAnalysis => 'Ikke nok kapitler til analyse.';

  @override
  String get engagementScore => 'Engagement Score';

  @override
  String get readingConsistency => 'Læsekonsistens';

  @override
  String get chapterTransitionRate => 'Kapitelovergangshastighed (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Administrer abonnement';

  @override
  String get mySubscribers => 'Mine abonnenter';

  @override
  String get mySubscribersDesc => 'Se dine abonnenter';

  @override
  String get appearance => 'Udseende';

  @override
  String get mySubscriptionsTitle => 'Mine abonnementer';

  @override
  String get webVersionBeta => 'WEBVERSION (BETA)';

  @override
  String get webServer => 'Webserver';

  @override
  String webServerRunning(String url) {
    return 'Kører: $url';
  }

  @override
  String get webServerDesc => 'Skriv dine historier fra din computerbrowser';

  @override
  String get addressCopied => 'Adressen er kopieret til udklipsholderen!';

  @override
  String get webVersionTitle => 'Codex webversion';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'Codex webversion er i øjeblikket i beta og under aktiv udvikling. Denne funktion er udelukkende tilgængelig for forfattere, der bruger appen.';

  @override
  String get whyWebVersion => 'Hvorfor webversion?';

  @override
  String get webFeature1 =>
      'Skriv komfortabelt på en stor skærm — brug dit skrivebords brede skærm og fulde tastatur til at skrive dine historier meget mere effektivt.';

  @override
  String get webFeature2 =>
      'Øjeblikkelig synkronisering – alt, hvad du skriver på din telefon eller web, vises øjeblikkeligt på den anden platform.';

  @override
  String get webFeature3 =>
      'Professionel skriveerfaring - tag din forfatteroplevelse til det næste niveau med en bredere editor, avanceret værktøjslinje og desktop-skræddersyet grænseflade.';

  @override
  String get connectionInfo => 'Tilslutning info';

  @override
  String get connectionDesc =>
      'Åbn adressen ovenfor i din computers browser. Din telefon og computer skal være på det samme Wi-Fi-netværk.';

  @override
  String get betaWarning =>
      'Nogle funktioner kan være begrænset under beta, eller der kan opstå uventede fejl. Det understøtter 13 forskellige sprog, men der kan mangle oversættelser. Din feedback er meget værdifuld for os.';

  @override
  String get okButton => 'OK';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeLight => 'Lys';

  @override
  String get themeDark => 'Mørk';

  @override
  String get themeSystem => 'System';

  @override
  String get chooseTheme => 'Vælg tema';

  @override
  String get followDeviceSetting => 'Følg enhedsindstillingen';

  @override
  String get brightTheme => 'Lyst tema';

  @override
  String get darkThemeDesc => 'Mørkt tema';

  @override
  String get wrappedTotalReadTime => 'Samlet læsetid';

  @override
  String get wrappedReadHoursDesc => 'timer dykket ned i historier';

  @override
  String get wrappedWordMarathon => 'Ord Marathon';

  @override
  String get wrappedAuthorSoul => 'Forfatter sjæl';

  @override
  String get wrappedWordsWrittenDesc => 'ord skrevet';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Top $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Blandt Codex-læsere';

  @override
  String wrappedStreakDays(int days) {
    return '$days dage';
  }

  @override
  String get wrappedStreakDesc => 'skrev fortløbende - fantastisk!';

  @override
  String get wrappedKeepExploring => 'Fortsæt med at udforske!';

  @override
  String get challengeYearlyBooksDesc =>
      'Hvor mange historier vil du læse i år?';

  @override
  String get challengeMonthlyGenres => 'Genre Explorer';

  @override
  String get challengeMonthlyGenresDesc =>
      'Læs historier i forskellige genrer i denne måned';

  @override
  String get challengeNewAuthorsDesc => 'Opdag nye forfattere i år';

  @override
  String get challengeReadingHours => 'Læsemarathon';

  @override
  String get challengeReadingHoursDesc => 'Hvor mange timer vil du læse i år?';

  @override
  String get challengeChaptersRead => 'Kapiteljæger';

  @override
  String get challengeChaptersReadDesc =>
      'Hvor mange kapitler afslutter du i år?';

  @override
  String get challengeTypeTitle1 => 'Årligt læsemål';

  @override
  String get challengeTypeTitle2 => 'Genre Explorer';

  @override
  String get challengeTypeTitle3 => 'Ny forfatteropdagelse';

  @override
  String get challengeTypeTitle4 => 'Læsemarathon';

  @override
  String get challengeTypeTitle5 => 'Kapiteljæger';

  @override
  String get challengeTypeDesc1 => 'læse historier';

  @override
  String get challengeTypeDesc2 => 'opdage forskellige genrer';

  @override
  String get challengeTypeDesc3 => 'opdage nye forfattere';

  @override
  String get challengeTypeDesc4 => 'læse timer';

  @override
  String get challengeTypeDesc5 => 'afslutte kapitler';

  @override
  String get bookClubNotStarted => 'Ikke startet endnu';

  @override
  String get bookClubDefaultName => 'Bogklub';

  @override
  String get bookClubWeek1 => 'Uge 1';

  @override
  String get challengeDefault => 'udfordring';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Skriver...';

  @override
  String get startChatConversation =>
      'Send den første besked for at starte samtalen.';

  @override
  String get chatBubblePost => 'Indlæg';

  @override
  String get chatBubblePostNotFound => 'Indlægget blev ikke fundet';

  @override
  String get chatBubbleAnonymous => 'Anonym';

  @override
  String get chatBubbleStory => 'Historie';

  @override
  String get chatBubbleRead => 'Læs';

  @override
  String get errorLoadingContent => 'Fejl ved indlæsning af indhold.';

  @override
  String get newLikeTitle => 'Nyt like!';

  @override
  String chapterWithNumber(int number) {
    return 'Kapitel $number';
  }

  @override
  String get nextChapter => 'NÆSTE KAPITEL';

  @override
  String get prevChapter => 'TIDLIGERE KAPITEL';

  @override
  String get shareSelectedText => 'Del valgt tekst';

  @override
  String get selectTextFirst => 'Vælg tekst først';

  @override
  String get shareAsDiscussionDescription => 'Del som et opslag i diskussioner';

  @override
  String get shareStoryToFriendDescription => 'Send historien som en besked';

  @override
  String get selectTextToShare => 'Vælg tekst at dele';

  @override
  String get autoArrange => 'Auto-arranger';

  @override
  String get factionPowerInfluence => 'Magt- og indflydelsesværdier';

  @override
  String get factionPower => 'Strøm';

  @override
  String get factionInfluence => 'Indflydelse';

  @override
  String get factionLeader => 'Fraktionsleder';

  @override
  String get factionLeaderRole => 'Leder';

  @override
  String get factionNoLeaderSelected => 'Ingen leder valgt';

  @override
  String get factionNoLeader => 'Ingen leder';

  @override
  String get factionNoMembers =>
      'Der er endnu ingen medlemmer i denne fraktion.';

  @override
  String factionPowerPercent(String value) {
    return 'Fraktionsstyrke: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Indflydelse: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Leder: $name';
  }

  @override
  String get factionPowerLabel => 'Strøm';

  @override
  String get factionInfluenceLabel => 'Indflydelse';

  @override
  String get timelineDateLabel => 'Dato/tid';

  @override
  String get mapLoadError => 'Kort kunne ikke indlæses (CORS / netværk)';

  @override
  String get mapCartographyPanel => 'KARTOGRAFI PANEL';

  @override
  String get mapAllLocations => 'Alle lokationer';

  @override
  String get mapNoLocationsFound => 'Ingen steder fundet.';

  @override
  String get mapPinLocationType => 'Placeringstype';

  @override
  String get mapPinDefault => 'Standard punkt';

  @override
  String get mapPinCastle => 'Slot / højborg';

  @override
  String get mapPinCity => 'By / Bebyggelse';

  @override
  String get mapPinForest => 'Skov / Region';

  @override
  String get mapPinDungeon => 'Dungeon / Kælder';

  @override
  String get mapPinTemple => 'Tempel/hellig område';

  @override
  String get relationTreeView => 'Slægtstræ';

  @override
  String get relationNetworkView => 'Relationsnetværk';

  @override
  String generationLevel(int level) {
    return 'Generation $level';
  }

  @override
  String get spouse => 'Ægtefælle';

  @override
  String get siblings => 'Søskende';

  @override
  String get descendants => 'Efterkommere';

  @override
  String get ancestors => 'Forfædre';

  @override
  String get familyTreeTab => 'Slægtstræ';

  @override
  String get moreFamilyTrees => 'Mere';

  @override
  String get createFamilyTree => 'Opret slægtstræ';

  @override
  String get familyTreeName => 'Familienavn';

  @override
  String get familyTreeNameHint => 'f.eks. Crawley familie';

  @override
  String get addFamilyMember => 'Tilføj medlem';

  @override
  String get editFamilyMember => 'Rediger medlem';

  @override
  String get memberName => 'Navn';

  @override
  String get memberNameHint => 'Indtast personens navn';

  @override
  String get relatedTo => 'Relateret til';

  @override
  String get relationLabelTitle => 'Forhold';

  @override
  String get relationLabelHint => 'f.eks. Søn, datter, ægtefælle, barnebarn...';

  @override
  String get familyFounder => 'Familiens grundlægger';

  @override
  String get noFamilyTreesYet => 'Ingen stamtræer oprettet endnu.';

  @override
  String get noMembersYet =>
      'Ingen medlemmer i dette træ endnu.\nStart med at tilføje grundlæggeren.';

  @override
  String get deleteFamilyTree => 'Slet stamtræ';

  @override
  String get deleteMember => 'Slet medlem';

  @override
  String get familyTreeDeleteConfirm =>
      'Er du sikker på, at du vil slette dette stamtræ og alle dets medlemmer?';

  @override
  String get memberDeleteConfirm =>
      'Er du sikker på, at du vil slette dette medlem?';

  @override
  String get familyTreeCreated => 'Stamtræ oprettet.';

  @override
  String get selectNone => 'Ingen (Root Ancestor)';

  @override
  String get founderLabel => 'Grundlægger';

  @override
  String get swipeUpDiscover => 'Stryg op for at opdage';

  @override
  String get postSaved => 'Indlægget er gemt!';

  @override
  String get postUnsaved => 'Indlæg fjernet fra gemt.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Daglige stryg til venstre: $count';
  }

  @override
  String get matchEveryone => 'Alle sammen';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Delt interesse: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Delt fiktionssmag ✍️';

  @override
  String get authorCompatibility => 'Forfatterkompatibilitet ✨';

  @override
  String get itsAMatch => 'DET ER EN KAMP! 🎉';

  @override
  String get icebreakerPrompt =>
      'Icebreaker: Spørg dem:\n\"Hvad inspirerer dig mest, når du skriver?\" ✍️';

  @override
  String get addBook => 'Tilføj bog';

  @override
  String get matchProfilePreviewReason => 'Forhåndsvisning af profil ✨';

  @override
  String get profileDefaultName => 'Navn';

  @override
  String get genrePsychology => 'Psykologi';

  @override
  String get genrePersonalGrowth => 'Personlig vækst';

  @override
  String get focusModeTitle => 'Fokustilstand (Pomodoro)';

  @override
  String get focusModeTooltip => 'Fokustilstand (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Indstil din læsetid og hold fokus. Du vil tjene 25 XP, når tiden er gået!';

  @override
  String get focusModeComplete =>
      'Du har fuldført fokustilstand! Du har optjent 25 XP.';

  @override
  String get focusModeCongrats => 'Tillykke!';

  @override
  String get focusModeClose => 'Luk';

  @override
  String get focusModePause => 'Pause';

  @override
  String get focusModeResume => 'Genoptag';

  @override
  String get focusModeStop => 'Stop';

  @override
  String get focusModeTestLabel => '10 sek (testtilstand)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Min';
  }

  @override
  String get messagesTab => 'Beskeder';

  @override
  String get newDiscussion => 'NY DISKUSSION';

  @override
  String get filters => 'FILTRE';

  @override
  String get allPosts => 'Alle indlæg';

  @override
  String get popularTopics => 'Populære emner';

  @override
  String get myPosts => 'Mine indlæg';

  @override
  String get communityFeed => 'Fællesskabsfeed';

  @override
  String get searchDiscussionsHint => 'Søg efter diskussioner...';

  @override
  String get popupAnnouncements => 'Popup-meddelelser';

  @override
  String get popupAnnouncementsDesc =>
      'Administrer tilpassede meddelelses-popups, der vises til brugere ved app- og weblancering.';

  @override
  String get newPopupAnnouncement => 'Ny popup-meddelelse';

  @override
  String get editPopupAnnouncement => 'Rediger meddelelse';

  @override
  String get popupTitle => 'Meddelelsens titel';

  @override
  String get popupMessage => 'Meddelelse Besked';

  @override
  String get popupImageUrl => 'Bannerbillede URL (valgfrit)';

  @override
  String get popupButtonText => 'Knaptekst';

  @override
  String get popupActionUrl => 'Handlingslink (URL – valgfrit)';

  @override
  String get popupActiveDays => 'Visningsvarighed';

  @override
  String get popupPlatform => 'Målplatform';

  @override
  String get popupAllPlatforms => 'Alle platforme';

  @override
  String get popupOnlyMobile => 'Kun mobil';

  @override
  String get popupOnlyWeb => 'Kun web';

  @override
  String get popupPublishNow => 'Udgiv nu';

  @override
  String get popupAutoTranslateAll => 'Oversæt til alle sprog';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Automatisk oversat til 13 sprog med succes! Tjek fanerne for at gennemgå.';

  @override
  String get popupPreview => 'Forhåndsvisning';

  @override
  String get popupPreviewMode => 'Forhåndsvisningstilstand (administratortest)';

  @override
  String get popupStatistics => 'Statistik';

  @override
  String get popupViews => 'Visninger';

  @override
  String get popupClicks => 'Klik';

  @override
  String get popupCtr => 'Klikfrekvens (CTR)';

  @override
  String get popupRemainingDays => 'Resterende varighed';

  @override
  String get popupUnlimited => 'Ubegrænset / Ubestemt';

  @override
  String get popupResetStats => 'Nulstil statistik';

  @override
  String get popupDeleteConfirm =>
      'Er du sikker på, at du vil slette denne meddelelse?';

  @override
  String get popupResetStatsConfirm =>
      'Er du sikker på, at du vil nulstille statistiske tællere?';

  @override
  String get popupNoAnnouncements => 'Ingen popup-meddelelser tilføjet endnu.';

  @override
  String get popupInspectNow => 'Undersøg nu';

  @override
  String get subscriptionMobileOnlyNotice =>
      'For at abonnere på forfatteren og få adgang til premium-indhold skal du bruge Codex-mobilappen.';

  @override
  String get subscriptionRequiredNotice =>
      'Abonnementsansøgning er ikke godkendt eller aktiv.';

  @override
  String get directMessages => 'Direkte beskeder';

  @override
  String get selectChatToStart =>
      'Vælg en samtale fra listen for at begynde at chatte.';

  @override
  String get searchChats => 'Søg i chats eller brugere...';

  @override
  String get typeYourMessage => 'Skriv en besked...';

  @override
  String get onlineNow => 'Online';

  @override
  String get adminPortal => 'Codex Admin Portal';

  @override
  String get adminPortalSubtitle =>
      'Komplet system-, indholds- og brugeradministrationscenter';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Slet historie';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Den sender emoji-blomstnotifikationer i henhold til brugernes enhedssprog.';

  @override
  String get profilBasariylaTamamlandi => 'Profil afsluttet med succes!';

  @override
  String get yetkisizErisim => '⛔ UAUTORISERET ADGANG';

  @override
  String get yeniHikayeBaslat => 'Start ny historie';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Stort billede, der vises øverst på din profil. Anbefalet: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Meddelelse sendt til tælle bruger!';

  @override
  String get buHikayeYetiskinIcerik =>
      'Denne historie indeholder voksenindhold.';

  @override
  String get gider => 'UDGIFT';

  @override
  String get dugumKaydedildi => 'Noden er gemt.';

  @override
  String get str1Bolum => '1 afsnit';

  @override
  String get yeniBolumYaz => 'Skriv et nyt kapitel';

  @override
  String get hikayeYayinlansinMi => 'Udgive historien?';

  @override
  String get kanalBulunamadi => 'Kanal ikke fundet.';

  @override
  String get str7Gun1Hafta => '7 dage (1 uge)';

  @override
  String get hataNexterror => 'Fejl: næste.fejl';

  @override
  String get paraKazanmaSatinAlma => 'Tjen penge, indkøb og ansvar';

  @override
  String get istatistiklerSifirlandi => 'Statistikken er blevet nulstillet.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Ingen kommentarer endnu.\\nVær den første til at kommentere!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Håndfri Smart Scrolling';

  @override
  String get bolumBasligiYazin => 'Skriv en afsnitstitel...';

  @override
  String get hikayeyiSil1 => 'SLET HISTORIE';

  @override
  String get bosBolumEkle => 'Tilføj tom sektion';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Du kan ikke sende gaver til din egen historie!';

  @override
  String get ortalamaOkumaSuresi => 'GENNEMSNITLIG LÆSETID';

  @override
  String get kapakFotografiGuncellendi => 'Forsidebillede opdateret!';

  @override
  String get buHikayeIcinHediye =>
      'Gaveafsendelsesfunktionen er ikke aktiv for denne historie.';

  @override
  String get henuzTartismaBulunmuyor => 'Der er ingen diskussioner endnu.';

  @override
  String get girisYapmalisiniz => 'Du skal logge ind.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Troldmanden har forberedt dit eventyr!';

  @override
  String get magazaUrunIdSku => 'Butiksprodukt-id (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'SEND MEDDELELSE TIL ALLE BRUGERE';

  @override
  String get bolumleriYonet => 'Administrer sektioner';

  @override
  String get girisYapmanizGerekiyor => 'Du skal logge ind';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Når du tilføjer noder, oprettes kørekortet automatisk.';

  @override
  String get islemYapiliyor => 'Transaktion i gang...';

  @override
  String get ulkeDagilimi => '🌍 LANDSDISTRIBUTION';

  @override
  String get tarihformatdatedata => 'DATO: _formatDato(data[';

  @override
  String get metinKopyalandi => 'Tekst kopieret';

  @override
  String get secenekI1Orn => 'Mulighed i + 1 (eks.: Flyt til venstre)';

  @override
  String get profilFotografi => 'Profilbillede';

  @override
  String get sonGuncellenen => 'Sidst opdateret';

  @override
  String get sesDosyasiBasariylaYuklendi => 'Lydfilen er blevet uploadet.';

  @override
  String get buyut => 'forstørre';

  @override
  String get hikayeBasariylaSilindi => 'Historien er blevet slettet.';

  @override
  String get henuzKullaniciDilVerisi => 'Der er endnu ingen brugersprogdata.';

  @override
  String get codexYoneticiKonsolu => 'Codex Admin Console';

  @override
  String get str30Gun1Ay => '30 dage (1 måned)';

  @override
  String get sesEsleme => 'Stemmematching';

  @override
  String get pleaseSelectAChannel => 'Vælg venligst et kanalbillede';

  @override
  String get coinMiktari => 'MØNTBELØB';

  @override
  String get siralamayiGuncelle => 'Opdater rangering';

  @override
  String get str2026CodexTumHaklari =>
      '© 2026 Codex. Alle rettigheder forbeholdes.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Din stemme er blevet registreret! Historiens skæbne er ved at blive bestemt.';

  @override
  String get gelir => 'INDKOMST';

  @override
  String get birMesajYazinGondermek =>
      'Skriv en besked... (Enter for at sende, Shift+Enter for ny linje)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Administrer din kontosikkerhed og brugerpræferencer.';

  @override
  String get profilFotografiGuncellendi => 'Profilbilledet er opdateret!';

  @override
  String get profiliGor => 'Se profil';

  @override
  String get gelismisOzellikler => 'AVANCEREDE FUNKTIONER';

  @override
  String get sekmeBulunamadi => 'Fanen blev ikke fundet';

  @override
  String get appleGirisHatasiE => 'Apple Login Fejl: e';

  @override
  String get profiliGoruntule => 'Se profil';

  @override
  String get detayIcinTikla => 'Klik for detaljer';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Slå AI-funktioner til/fra for alle brugere.';

  @override
  String get str1BuradanBasla => '1. START HER';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Er du sikker på, at du vil logge ud af din konto?';

  @override
  String get ornekAlintiEkle => '🎲 Tilføj prøvetilbud';

  @override
  String get str3Gun => '3 dage';

  @override
  String get hikayeDallanmaHaritasi => 'Historieforgreningskort';

  @override
  String get enCokOkunan10 => 'Top 10 mest læste historier';

  @override
  String get yazarVeyaKullaniciAra => 'Søg efter forfatter eller bruger...';

  @override
  String get buyuMaceraOkulVe => 'Magi, eventyr, skole og fordybende universer';

  @override
  String get ornCodex32Buyuk => 'Eks: Codex 3.2 Større opdatering!';

  @override
  String get yeniBolumOlusturVe => 'Opret og monter ny partition';

  @override
  String get otomatikTaslakOlusturur => 'Opretter automatisk kladder';

  @override
  String get yorumunuzuYazin => 'Skriv din kommentar...';

  @override
  String get lutfenBirHikayeSecin => 'Vælg venligst en historie.';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'Udgiv som en betalt historie';

  @override
  String get degistir => 'Skift';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Meddelelse sendt for at tælle bruger på sprog[selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi => 'Ingen filer fundet at afspille';

  @override
  String get yoneticiPaneliniAc => 'Åbn Admin Panel';

  @override
  String get siralama => 'Arrangement';

  @override
  String get henuzMesajinizYok => 'Du har ingen beskeder endnu';

  @override
  String get str10801620Onerilir => '1080×1620 anbefales';

  @override
  String get okumaHizi => 'Læsehastighed';

  @override
  String get lutfenEnAzBir =>
      'Udfyld venligst titlen og meddelelsesteksten på mindst ét sprog.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Henvisningslink (URL - fælles for alle sprog)';

  @override
  String get str14Gun2Hafta => '14 dage (2 uger)';

  @override
  String get str10Bolum => '10 afsnit';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'Der er endnu ingen kønsdata.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Platformregler, vilkår for brug og privatlivspolitikker.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Cirkulær avatar, der vises i dine historier og kommentarer.';

  @override
  String get sehirDagilimi => '🏙️ BYDISTRIBUTION';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Sender besked til alle brugere.';

  @override
  String get tumHayaletVerileriSiler =>
      'Sletter alle spøgelsesdata og synkroniserer tællerne til rigtige data.';

  @override
  String get altin => 'Guld';

  @override
  String get enCokBegenilen => 'Mest kunne lide';

  @override
  String get magazaUrunId => 'BUTIK PRODUKT ID';

  @override
  String get enFazla2Secenek => 'Maksimalt 2 muligheder';

  @override
  String get kisaBirAltNot => 'Du kan tilføje en kort fodnote eller kontekst.';

  @override
  String get kapakResmiSec => 'Vælg Forsidebillede';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Meddelelsestekst, der skal vises til brugere...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Er du sikker på, at du vil slette denne sektion? Denne handling kan ikke fortrydes.';

  @override
  String get nasilYapilir => 'Hvordan?';

  @override
  String get dileOzelBildirim => 'SPROGSSPECIFIK MEDDELELSE';

  @override
  String get fotografYuklenemediE => 'Kunne ikke indlæse billede: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Ny sektion oprettet og linket: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Der er endnu ikke sendt beskeder til kanalen.';

  @override
  String get ozelBirArkaPlan =>
      'Upload et brugerdefineret baggrundsbillede eller tilpas farvegradienter.';

  @override
  String get yeniDuyuru => 'NY MEDDELELSE';

  @override
  String get str90Gun3Ay => '90 dage (3 måneder)';

  @override
  String get duyuruSilindi => 'Meddelelsen er blevet slettet.';

  @override
  String get hataSnapshoterror => 'Fejl: snapshot.error';

  @override
  String get yorumGonderilemedi => 'Kommentar kunne ikke sendes.';

  @override
  String get duyuruyuSil => 'Slet meddelelse';

  @override
  String get buHikayeyeIlkYorumu =>
      'Vær den første til at kommentere denne historie!';

  @override
  String get ilkBolumuYaz => 'Skriv det første kapitel';

  @override
  String get gelismisDuzenleyici => 'Avanceret editor';

  @override
  String get bildirimIcerigi => 'Meddelelsesindhold';

  @override
  String get bolumBasligi => 'Afsnitstitel...';

  @override
  String get buHikayeninTelifHaklari =>
      'Ophavsretten til denne historie tilhører mig.';

  @override
  String get coinMiktari1 => 'Møntmængde';

  @override
  String get sesEslemeleriKaydedildi => 'Stemmematches optaget!';

  @override
  String get str3YazarNotuAciklama =>
      '3. Forfatterens note/beskrivelse (valgfrit)';

  @override
  String get kirpBaslangic => 'Trim start';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Tjen penge på dine værker, øg din forfatterstatus og deltag i begivenheder.';

  @override
  String get enCokOkunan => 'Mest læste';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Flersproget pop-up-meddelelse blev offentliggjort med succes!';

  @override
  String get sesliOkumaTts => 'Læs højt (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (valutaSym)';

  @override
  String get onizleTest => 'Eksempel (test)';

  @override
  String get ceviriHatasiE => 'Oversættelsesfejl: e';

  @override
  String get hataE => 'Fejl: e';

  @override
  String get sesDosyasiSecilirkenHata => 'Fejl ved valg af lydfil: e';

  @override
  String get konumAlinamadiE => 'Kunne ikke hente placering: e';

  @override
  String get kayitSirasiVerileriniOnarir => 'Reparationer gemmer sekvensdata.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Succesfuldt leveret til alle brugere.';

  @override
  String get anaSayfayaDon => 'Vend tilbage til startsiden';

  @override
  String get yeniSohbetBaslat => 'Start ny chat';

  @override
  String get satis => 'SALG';

  @override
  String get vazgec => 'Annuller';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Skriv en kraftfuld sætning eller et citat, der vil fange læsernes opmærksomhed.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Opgrader for en annoncefri oplevelse, eksklusive episoder og mere.';

  @override
  String get koleksiyonAdi => 'Samlingens navn...';

  @override
  String get yeniYorum => 'Ny kommentar';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Din historie bliver synlig for læserne. Vil du fortsætte?';

  @override
  String get kucult => 'reducere';

  @override
  String get sistemOnarildiResult => '✅ System repareret: resultat[';

  @override
  String get topluSistemMesaji => 'Bulk systemmeddelelse';

  @override
  String get str365Gun1Yil => '365 dage (1 år)';

  @override
  String get burasiHenuzBaglanmadi => 'Dette sted er ikke forbundet endnu!';

  @override
  String get dileOzelTopluBildirim => 'Sprogspecifik massemeddelelse';

  @override
  String get mesajIcerigi => 'Besked indhold';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Episoder du kan lytte til fra mesterstemmeskuespillere';

  @override
  String get ayarlarYakindaEklenecek =>
      'Indstillinger vil snart blive tilføjet';

  @override
  String get simdiYukselt => 'OPGRADER NU';

  @override
  String get yorumBegenisi => 'Kommenter Synes godt om';

  @override
  String get oynatmaHatasiE => 'Afspilningsfejl: e';

  @override
  String get gorselAfisUrlIstege =>
      'Billede/banner-URL (valgfrit – almindeligt)';

  @override
  String get hemenBaslayalim => 'Lad os komme i gang nu!';

  @override
  String get gecersizGorselUrl => '⚠️ Ugyldig billed-URL';

  @override
  String get ileri => 'Fremad';

  @override
  String get gumus => 'Sølv';

  @override
  String get yazarlar => 'Forfattere';

  @override
  String get siteyeDon => 'Tilbage til webstedet';

  @override
  String get destekYaniti => 'Support svar';

  @override
  String get kesifAkisindaAlintiPaylasin => 'Del citater i opdagelsesfeedet';

  @override
  String get str1HikayeBaglantisiIstege => '1. Historielink (valgfrit)';

  @override
  String get usernameStreakGunSeri =>
      '@brugernavn • 🔥 streak day føljeton • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Automatisk fornyet månedligt';

  @override
  String get ornIncele => 'Eks: Anmeldelse';

  @override
  String get yetiskinIcerik18 => 'Voksenindhold (18+)';

  @override
  String get yorumunuzGonderildi => 'Din kommentar er blevet sendt!';

  @override
  String get baskaBirHikayedenIlham => 'Inspireret af en anden historie';

  @override
  String get baslikVeIcerikBos => 'Titel og indhold må ikke være tomme!';

  @override
  String get lutfenOnceBirDilde =>
      'Skriv venligst titel og besked på ét sprog først, og oversæt derefter automatisk.';

  @override
  String get herkeseGonder => 'SEND TIL ALLE';

  @override
  String get kapakFotografi => 'Forsidefoto';

  @override
  String get cikar => 'INTERESSE';

  @override
  String get henuzYasVerisiBulunmuyor => 'Der er endnu ingen aldersdata.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Titel (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'Indtast venligst et citat eller teaser-tekst.';

  @override
  String get mesajiniz => 'Din besked...';

  @override
  String get hataOlustuE => 'Der opstod en fejl: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Notifikationer bliver sendt...';

  @override
  String get yalnizcaCodex => 'Kun Codex';

  @override
  String get toplulugunEnCokOkudugu =>
      'De historier samfundet læser og taler mest om';

  @override
  String get ortakliktanCikar => 'Afslut partnerskab';

  @override
  String get bolumKaydedildi => 'Episode optaget';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Få adgang til systemadministration, moderation, økonomi og udstillingsværktøjer.';

  @override
  String get alintilandi => 'Citeret';

  @override
  String get dahaFazlaGor => 'Se mere';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'Start med guiden (intro + 2 afslutninger)';

  @override
  String get str1Gun => '1 dag';

  @override
  String get gorselGonder => 'Send billede';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'DER ER INGEN AFVENTENDE ABONNEMENTANSØGNINGER.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Lydhistorier og fortællinger';

  @override
  String get bolumSilindi => 'Sektion slettet';

  @override
  String get ornHarikaHaber => 'Eks: Gode nyheder! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Detaljer din historie og del den med verden';

  @override
  String get hikayeleriniKesfetYazVe => 'Opdag, skriv og del dine historier.';

  @override
  String get hikayeyiGoruntule => 'Se historie';

  @override
  String get bildirimBasligi => 'Underretningens titel';

  @override
  String get ornYeniBolumYayinlandi =>
      'Eks: Det nye afsnit er udgivet, læs det nu! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Nye skinnende forfattere af samfundet';

  @override
  String get silinecek => 'Vil blive slettet';

  @override
  String get buPaneleErismekIcin =>
      'Du skal logge ind for at få adgang til dette panel.';

  @override
  String get str2AlintiTeaserMetni => '2. Citat & Teaser Tekst';

  @override
  String get henuzAktifOkurVerisi => 'Der er endnu ingen aktive læserdata.';

  @override
  String get tirnakIcineAl => '❝ Indsæt det i anførselstegn';

  @override
  String get ornBolum4 => 'Eksempel: Kapitel 4';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ Flersproget meddelelse opdateret!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ tæl bruger opdateret, repareret manglende profil!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Skjulte perler med høj score, der venter på at blive opdaget';

  @override
  String get fiyat => 'PRIS (\\)';

  @override
  String get kirpBitisSil => 'Trim slut (Slet)';

  @override
  String get kapsamliSistemOnarimi => 'Omfattende systemreparation';

  @override
  String get romanVeyaOykuKurgusu => 'Lav en roman eller novelle';

  @override
  String get str4GorselDegradeTasarimi => '4. Visuelt & Gradient Design';

  @override
  String get henuzBolumEklenmemis => 'Ingen kapitler er tilføjet endnu.';

  @override
  String get lutfenBirAlintiVeya1 =>
      'Skriv venligst et tilbud eller forklaring.';

  @override
  String get teaserPaylas => 'Del teaser';

  @override
  String get monetizationAndResponsibilities => 'Tjen penge, indkøb og ansvar';

  @override
  String get voiceMappingsSaved => 'Stemmematches optaget!';

  @override
  String get storyLinkOptional => '1. Historielink (valgfrit)';

  @override
  String get quoteTeaserTextTitle => '2. Citat & Teaser Tekst';

  @override
  String get writeCatchySentenceOrQuote =>
      'Skriv en kraftfuld sætning eller et citat, der vil fange læsernes opmærksomhed.';

  @override
  String get authorNoteOptional =>
      '3. Forfatterens note/beskrivelse (valgfrit)';

  @override
  String get addShortNoteOrContext =>
      'Du kan tilføje en kort fodnote eller kontekst.';

  @override
  String get imageAndGradientDesign => '4. Visuelt & Gradient Design';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Upload et brugerdefineret baggrundsbillede eller tilpas farvegradienter.';

  @override
  String get copyrightBelongsToMe =>
      'Ophavsretten til denne historie tilhører mig.';

  @override
  String get matureContent18 => 'Voksenindhold (18+)';

  @override
  String get storyContainsMatureContent =>
      'Denne historie indeholder voksenindhold.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Eksklusiv serie, som du kun kan læse på Codex';

  @override
  String get mostReadAndDiscussedStories =>
      'De historier samfundet læser og taler mest om';

  @override
  String get top10ReadStories => 'Top 10 mest læste historier';

  @override
  String get audioStoriesAndNarrations => '🎙️ Lydhistorier og fortællinger';

  @override
  String get episodesNarratedByMasters =>
      'Episoder du kan lytte til fra mesterstemmeskuespillere';

  @override
  String get magicAdventureSchoolUniverses =>
      'Magi, eventyr, skole og fordybende universer';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Nye skinnende forfattere af samfundet';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Skjulte perler med høj score, der venter på at blive opdaget';

  @override
  String get manageAccountSecurityPreferences =>
      'Administrer din kontosikkerhed og brugerpræferencer.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Tjen penge på dine værker, øg din forfatterstatus og deltag i begivenheder.';

  @override
  String get platformRulesTermsPrivacy =>
      'Platformregler, vilkår for brug og privatlivspolitikker.';

  @override
  String get accessAdminToolsAndFinance =>
      'Få adgang til systemadministration, moderation, økonomi og udstillingsværktøjer.';

  @override
  String get startNewStory => 'Start ny historie';

  @override
  String get createNovelOrStoryPlot => 'Lav en roman eller novelle';

  @override
  String get shareQuoteInExploreFeed => 'Del citater i opdagelsesfeedet';

  @override
  String get supportReply => 'Support svar';

  @override
  String get invalidImageUrlWarning => '⚠️ Ugyldig billed-URL';

  @override
  String get incomeHeader => 'INDKOMST';

  @override
  String get expenseHeader => 'GÅR';

  @override
  String get salesHeader => 'UDSALG';

  @override
  String get bulkSystemMessage => 'Bulk systemmeddelelse';

  @override
  String get sendsNotificationToAllUsers => 'Sender besked til alle brugere.';

  @override
  String get languageSpecificBulkNotification =>
      'Sprogspecifik massemeddelelse';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Den sender emoji-blomstnotifikationer i henhold til brugernes enhedssprog.';

  @override
  String get updateRankings => 'Opdater rangering';

  @override
  String get repairsRecordOrderData => 'Reparationer gemmer sekvensdata.';

  @override
  String get comprehensiveSystemRepair => 'Omfattende systemreparation';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Sletter alle spøgelsesdata og synkroniserer tællerne til rigtige data.';

  @override
  String get coverPhotoLabel => 'Forsidefoto';

  @override
  String get coverPhotoDesc =>
      'Stort billede, der vises øverst på din profil. Anbefalet: 1500x500px';

  @override
  String get profilePhotoLabel => 'Profilbillede';

  @override
  String get profilePhotoDesc =>
      'Cirkulær avatar, der vises i dine historier og kommentarer.';

  @override
  String get silverTier => 'sølv';

  @override
  String get goldTier => 'guld';

  @override
  String get payAction => 'BETAL';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Denne handling kan ikke fortrydes. Din historie, dens kapitler og karakterer er fuldstændig slettet.';

  @override
  String get sendAction => 'SEND';

  @override
  String get quotedLabel => 'Citeret';

  @override
  String get likesLabel => 'ligesom';

  @override
  String get commentLikesLabel => 'Kommenter Synes godt om';

  @override
  String get newReplyLabel => 'Nyt svar';

  @override
  String get chaptersHeader => 'AFSNIT';

  @override
  String get appearanceHeader => 'SE';

  @override
  String get libraryNav => 'bibliotek';

  @override
  String get evetOkumaEkraninda => 'Ja! På læseskærmen';

  @override
  String get epikDunyalar => 'Episke verdener';

  @override
  String get kaldiginYerdenDevamEt => 'Fortsæt, hvor du slap';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Tiden var en illusion; Vi var to sjæle tabt i den illusion.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'For at redigere prisindstillinger skal du først have udgivet et betalt originalt værk fra forfatterportalen.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Du skal muligvis hente det fra eller blot MainScreen';

  @override
  String get sifremiUnuttum => 'Glemt min adgangskode?';

  @override
  String get kalbimeDanisirim => 'Jeg rådfører mig med mit hjerte';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World er en speciel sektion, der giver dig mulighed for at detaljere en histories univers. Den har tre faner:\\n\\n• Karakterer: Profiler, karakteristika og relationer mellem karaktererne i historien.\\n• Verden og ordbog: Termer, steder og begreber, der er specifikke for historien.\\n• Tidslinje: Kronologisk rækkefølge af begivenheder i historien.\\n\\nPå historiens detaljeside.';

  @override
  String get tartismaCodex => 'Diskussion - Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Kapitel';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Fejl ved forfatterskabsmærket: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'PERFORMANCE METRIK';

  @override
  String get hikayeDiliniSecin => 'Vælg historiesprog';

  @override
  String get maceraVeKesif => 'Eventyr og udforskning';

  @override
  String get baglanmadi => 'Ikke forbundet!';

  @override
  String get islemIptalEdildi => 'Transaktionen er blevet annulleret.';

  @override
  String get googlePlayStoreGuvenli => 'Sikker betaling i Google Play Butik';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Registreret bruger';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Sluttidspunktet skal være forud for starten!';

  @override
  String get kuslar => 'fugle';

  @override
  String get ispanya => 'Spanien';

  @override
  String get ctrOrani => 'CTR rate';

  @override
  String get premium => 'Premium\\';

  @override
  String get hizliGecildi => 'DET VAR HURTIG';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Lås op med $coinCost-mønter';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Tilføjet: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Baggrundsmeddelelseshåndteringsfejl: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'Massekøbsrabat (hele bogen)';

  @override
  String get aytugCan => 'Aytug kan';

  @override
  String get empatiVeSefkat => 'Empati og medfølelse';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Utilstrækkelige midler, eller der er opstået en fejl.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Lav kun denne sektion for dine abonnenter.';

  @override
  String get codexCoinPackage => 'Codex møntpakke';

  @override
  String get muzikZatenCaliyor => 'Musikken spiller allerede.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Salgsrapporter';

  @override
  String get subscriptionpricecoins => 'abonnementPrismønter';

  @override
  String get goToProfileSettings =>
      'Gå til Profil > Indstillinger > Sprog for at skifte mellem tyrkisk, engelsk og andre understøttede sprog.';

  @override
  String get hakkimizda => 'Om os';

  @override
  String get kategori => 'Kategori';

  @override
  String get guvendigimInsanlaraSorarim => 'Jeg spørger folk, jeg stoler på';

  @override
  String get kalpCarpintisi => 'Hjertebanken';

  @override
  String get sistemTemaAyarlari => 'System- og temaindstillinger';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x hastighed';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Mønter';
  }

  @override
  String get butonuylaErisebilirsiniz =>
      'Du kan få adgang til den med knappen.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Hvis du ikke kan se e-mailen i din indbakke, skal du tjekke din **Spam**-mappe.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg siden';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Hvilket våben ville du vælge i kamp?';

  @override
  String get insanSesiniOnPlana =>
      'Sætter den menneskelige stemme i forgrunden';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'At skabe din første historie';

  @override
  String get aylikAbonelik => 'månedligt abonnement';

  @override
  String get gonderiniYenidenPaylasti => '] videredelte dit opslag.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Populær streamfejl: $e';
  }

  @override
  String get istatistiklerPerformans => 'Statistik & Ydelse';

  @override
  String get butonunuKullanin => 'Brug knappen.';

  @override
  String get morRuya => 'Lilla drøm';

  @override
  String get ruyalarindaNeGorursun => 'Hvad ser du i dine drømme?';

  @override
  String get liderBenYonetirim => 'Leder - jeg leder';

  @override
  String get studyoYankisi => 'Studio Echo';

  @override
  String get yazarinMelekYatirimcisiOl => 'Bliv forfatterens engleinvestor';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex-mønter krediteres automatisk på din konto hver måned.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Du kan få adgang til dine notifikationer fra klokkeikonet i den øverste bjælke. Du vil modtage meddelelser om begivenheder såsom nye følgere, episode-likes, kommentarer og kampe.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Begynd at skrive dine kapitler ved at vælge et af formaterne. Du kan formatere din tekst med den avancerede Rich Text Editor.';

  @override
  String get baskalariniKorumayaCalisirim => 'Jeg prøver at beskytte andre';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Du har ikke skrevet denne del af historien endnu...';

  @override
  String get digerBelirtilmemis => 'Andet / Uspecificeret';

  @override
  String get hikayeTamamlandiMi => 'Er historien komplet?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Fejl ved hentning af profil: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Du kan permanent slette din konto fra Profil > Indstillinger > Kontostyring. Adgangskodebekræftelse er påkrævet for sletning. Denne handling er irreversibel, og alle dine historier, kommentarer og data vil blive slettet permanent.';

  @override
  String get abonelikBasarili => 'Abonnementet lykkedes!';

  @override
  String get esi => 'kone';

  @override
  String get sirlar => 'hemmeligheder';

  @override
  String get enKaliteliGorunumIcin =>
      'For at få den bedste billedkvalitet anbefaler vi at vælge et billede med et 1:1-forhold (Square) og mindst 1080x1080px i størrelse.';

  @override
  String get rusca => '🇷🇺 russisk (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'Kort beskrivelse (Synopsis / Blurb)';

  @override
  String get kalkisaSonOnSaniye =>
      'Ti sekunder til start. Jeg så mig ikke tilbage, før verden blev en lille blå prik forneden. Vi var de sidste mennesker i live.';

  @override
  String get ogle => 'middag';

  @override
  String get eserUcretlendirmesi => 'Priser for arbejde';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.resterende dage dage';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'IKKE FORBUNDET TIL NOGEN STEDER (Tryk for at vælge)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Angel Investors of the Story (Boss Wall)';

  @override
  String get yonetimPaneli => 'Administrationspanel';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'Bekræftelsesmailen er blevet sendt igen. Tjek venligst din indbakke.';

  @override
  String get yeniProfilCercevenAktif => 'Din nye profilramme er aktiv!';

  @override
  String get karanlikOrmanaDogruKossun => 'Lad ham løbe mod den mørke skov';

  @override
  String get yasSiniri => 'Aldersgrænse';

  @override
  String get kategori1 => 'KATEGORI *';

  @override
  String get seftali => '🍑 Fersken';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'vellykket';

  @override
  String get ispanyolcaEs => 'spansk (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Alle annoncer fjernes, uafbrudt læseoplevelse.';

  @override
  String get ortalamaOkunmaHikaye => 'GENNEMSNITLIG LÆSNING / HISTORIER';

  @override
  String get derinSulardaGecenBir => 'En kamp for overlevelse på dybt vand.';

  @override
  String get cevrimici => ') • Online';

  @override
  String get gecmistenSil => 'Slet fra historikken';

  @override
  String get sosyalMedyaBaglantilar => 'Sociale medier og links';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle er live! Begynd at læse nu.';
  }

  @override
  String get userProfileSynced => '👤 Brugerprofil synkroniseret';

  @override
  String get kapakResmi => 'FORSIDEBILLEDE';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Profil - Codex';
  }

  @override
  String get yazili => 'skrevet';

  @override
  String get tartismaKonusu => 'Diskussionsemne';

  @override
  String get googlePlayUzerinden => 'via Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Lyt fra $widget.storyTitle - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Masserabat';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'afsnit.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Historiens titel';

  @override
  String get hizSpeed => 'Hastighed';

  @override
  String get yeniMesajYaz => 'Skriv ny besked';

  @override
  String get yildizTozuGunlukleri => 'Stardust Chronicles';

  @override
  String get affederimHerkesHataYapar => 'Jeg beklager, alle laver fejl';

  @override
  String get topluBildirimGonder => 'SEND MASSE MEDDELELSE';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Mystisk ø: Første skridt';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Meddelelsestilladelse er givet!';

  @override
  String get magarayaSaklan => 'gemme sig i hulen';

  @override
  String get arabic1 => 'arabisk';

  @override
  String get kitapOkurArastirmaYaparim => 'Jeg læser bøger og laver research.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Mønter / Kapitel';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(visninger) Visninger';
  }

  @override
  String get earnedcoins => 'optjente mønter';

  @override
  String get birHikayeninDetaySayfasinda => 'På detaljesiden af en historie';

  @override
  String get arkadaslarimlaVakitGeciririm =>
      'Jeg bruger tid sammen med mine venner';

  @override
  String get geriBildirimlerIletisim => 'Feedback & kontakt';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Månedligt abonnementsgebyr (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Massemeddelelsessletningsfejl (nogle er muligvis allerede blevet slettet): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Du kan oprette en ny historie ved at klikke på knappen. Tilføj titel, forsidebillede, kategori, tags og karakteroplysninger til din historie. Så';

  @override
  String get satinAlmalarGeriYukleniyor => 'Gendanner køb...';

  @override
  String get bolumlerHalinde => 'i afsnit';

  @override
  String get okumaEkranininAltKismindaki =>
      'Du kan kommentere episoden ved at klikke på kommentarikonet nederst på læseskærmen. Du kan også vælge et afsnit i teksten og efterlade en indlejret kommentar direkte til den sektion.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Fejl ved synkronisering af brugerprofil: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Tavs synkroniseringsstatistikfejl: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Ugentlig Leaderboard';

  @override
  String get toplamBegeni => 'Samlet likes';

  @override
  String get okuyucuSeviyeGruplariRpg => 'LÆSERNIVEAU GRUPPER (RPG)';

  @override
  String get ingilizceEn => 'engelsk (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'Med en opfindelse, der ændrede verden';

  @override
  String get mutluDonus => 'God tilbagevenden';

  @override
  String get terkSayisi => 'Antal frafald';

  @override
  String get karanlikSular => 'Mørkt vand';

  @override
  String get studyoMikseri => 'Studio mixer';

  @override
  String get golgeSehir => 'Skyggeby';

  @override
  String get hikayeBasariylaYayinlandi => 'Historien blev udgivet med succes!';

  @override
  String get zirveOdakClimax => 'TOPPEFOKUS (KLIMAKS)';

  @override
  String get okumayaHazirMisin => 'Er du klar til at læse?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Tilføj medforfattere, som du kan skrive eller redigere din historie med.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Brugernavnsændringer er begrænset. Efter $days kan du vælge et nyt navn.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'jeg blev ]! Hvilken karakter er du? #Codex';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Da jeg stod på den sidste kant af universet, var der intet tilbage at se tilbage på.';

  @override
  String get kitaplar => 'BØGER';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Brugerprofil cachelagret: $cachedUser.brugernavn';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin er en virtuel valuta i appen. Du kan tjene på følgende måder:\\n\\n• Dagligt login\\n• Læse historier\\n• Kommentere\\n• Optjening af præstationsmærker\\n• Rangering højt på ranglisten\\n\\nOgså Coin Store\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Du kan sende et mønttips til forfatteren ved at klikke på ikonet. Det er en god måde at støtte forfatteren på.';

  @override
  String get tumVerileriToplarim => 'Jeg indsamler alle data';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match er en social funktion, der lader dig matche med andre læsere med lignende læsesmag. Du kan like eller passere andre brugere med den Tinder-lignende swipe-grænseflade. Hvis der er et fælles like, vil du blive matchet, og du kan starte en chat direkte. Du kan angive dine foretrukne genre- og sprogkriterier med filterindstillinger.';

  @override
  String get populer => 'POPULÆR';

  @override
  String get dunya => 'verden';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Du har ikke tilføjet en læserbeslutning endnu.\\nDu kan maksimalt tilføje 2 forskellige måder.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Kunne ikke oprette AudioPlayer: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Abonnementet administreres via Google Play. Den fornyes automatisk, medmindre den annulleres mindst 24 timer før udløbsdatoen.';

  @override
  String get buyu => 'magi';

  @override
  String get yuksekOnemliBildirimler => 'Høje vigtige meddelelser';

  @override
  String get isimsiz => 'Uden titel';

  @override
  String get belcika => 'Belgien';

  @override
  String get ucretlendirmeBasariylaGuncellendi => 'Prisen blev opdateret! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir have ben einen Bestätigungslink and email gesendet. Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) og klik på Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Vælg Gradient Color';

  @override
  String get yazardanOzel => '📖 Specielt fra forfatteren';

  @override
  String get ozelLinkUrlHttps => 'Tilpasset link-URL (https://...)';

  @override
  String get etiketler => 'TAGS';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ System repareret: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Jeg vil tage affære med det samme';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Historiesøgningsfejl: $e';
  }

  @override
  String get bildirim => 'underretning';

  @override
  String get hayattaEnOnemliDegerin => 'Hvad er din vigtigste værdi i livet?';

  @override
  String get buBolumSadeceYazarin =>
      'Dette afsnit er kun for forfatterens abonnenter. Du skal abonnere på forfatteren for at læse den.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] svarede på kommentaren: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'ikon på læseskærmen for at sende et mønttips til forfatteren. det\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'E-mailen er ikke blevet bekræftet endnu. Klik venligst på linket i din indbakke.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Liste over og administrer brugere, du har blokeret.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Jeg kunne ikke tage øjnene fra ham. Det var kun os to i regnen, og det var som om tiden var stoppet.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio er et professionelt værktøj, der giver dig mulighed for at optage din historie med lyd. Du kan optage lyd, sætte den på pause, tilføje markører, justere hastigheden og redigere din optagelse. Optagede lyde kan føjes til dele af din historie som stemmefortælling.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Kunne ikke sende nulstillings-e-mail:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Fejl: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'Færdig!';

  @override
  String get instagramKullaniciAdi => 'Instagram brugernavn';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar e-mail også verificação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Besked modtaget i baggrunden: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Fejl ved oprettelse af chat: Ingen brugerdata fundet';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- fødselsdato=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Kun lydplugin ikke fundet: $e';
  }

  @override
  String get profildekiKanalAdi => 'Kanalnavn i profil';

  @override
  String get yonet => 'Administrer';

  @override
  String get yazarAdiVeyaKullanici => 'Indtast forfatternavn eller brugernavn';

  @override
  String get hikayeAyarlariMetaVerileri => 'Historieindstillinger og metadata';

  @override
  String get toplulukGundemi => 'Fællesskabets dagsorden';

  @override
  String get userProfileSynced1 => '✅ Brugerprofil synkroniseret';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Argumentsøgningsfejl: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Hvis din historie er færdig, skal du aktivere denne mulighed.';

  @override
  String countKullanici(int count, String pct) {
    return '$count brugere (%$count)';
  }

  @override
  String get caylak => 'rookie';

  @override
  String get baslangicSecildiIlerletip => 'Start valgt. forskud';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Når du bekræfter, vil det angivne beløb blive trukket fra din pung. Din støtte når forfatteren direkte!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Musiktjenesten er ikke tilgængelig - sprunget over.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Inputfil ikke fundet: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Du har allerede en kanal. Du kan kun oprette én kanal.';

  @override
  String get enAktifKullanicilarOkuma => '⏱️ MEST AKTIVE BRUGERE & LÆSETID';

  @override
  String get toplamBolum => 'SAMLET AFSNIT';

  @override
  String get emailAdresineBirDogrulama =>
      'Vi har sendt et bekræftelseslink til e-mail. Tjek venligst din indbakke (og spam) og klik på linket.';

  @override
  String get isiHaritasi => 'Heatmap';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'I interaktive historier bestemmer læserne historiens gang med de valg, de træffer.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Forfattere kan konvertere nogle af møntindtægterne fra deres låste sektioner til rigtige penge. Du kan se din bruttoindtjening, skattefradrag og nettoindtjening på din tegnebogsskærm. Du kan oprette en udbetalingsanmodning, når du når minimumsbeløbet.';

  @override
  String get favoriRepligimOldu => 'Det blev min yndlingslinje';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Meddelelsestekst ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Mønter';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Læs tusindvis af originale historier, skriv din egen verden, og interager med et stort fællesskab af læsere.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutesmin siden';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Fejlbrugerprofil: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Hvad er din første reaktion, når du støder på en fare?';

  @override
  String get maincharacters => 'hovedkarakterer';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ BY OG LAND DISTRIBUTION';

  @override
  String get deniseFrancais => 'Denise (Français)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Få adgang til alle administrative værktøjer, herunder statistik, salg, anmodninger om tilbagetrækning, forfatterbekræftelser, butiksfacade og systemindstillinger.';

  @override
  String get kelimelerDiplomasiEnIyi => 'Ord - diplomati er det bedste våben';

  @override
  String get barisGetirenBirLider => 'Som en leder, der bringer fred';

  @override
  String get abonelikBasvurulari => 'Abonnementsapplikationer';

  @override
  String get icerikBos => 'Indholdet er tomt...';

  @override
  String get silver => 'SØLV';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'brugerprofil$userId';
  }

  @override
  String get finansalGelirPipeline => 'FINANSIELLE INDKOMSTPIPELINE';

  @override
  String get emojiEkleHizliDokun => 'Tilføj emoji (hurtigt tryk):';

  @override
  String get ortalamaBegeniHikaye => 'GENNEMSNITLIG LIKES/STORIES';

  @override
  String get murdum => '🌙 Blomme';

  @override
  String get epostamiDogruladim => 'Jeg har bekræftet min e-mail';

  @override
  String get buEserUcretsizdirGelir =>
      'Dette arbejde er gratis. For at se omsætningsstatistik skal du lave produktet præmie/betalt fra indstillingspanelet.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Låse alle kapitler op for $price-mønter? (20% rabat!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Kunne ikke hente brugertæller i CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'UNDER ANMELDELSE';

  @override
  String get premiumUyeliginizAktif => 'Dit premium-medlemskab er aktivt!';

  @override
  String get enPopuler => 'Mest populær';

  @override
  String get ispremium => 'er Premium';

  @override
  String get bizeUlasin => 'Kontakt os';

  @override
  String get sesiTakipEt => 'følg stemmen';

  @override
  String get startingCharacterSession => '🤖 Starter karaktersession...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Profilindlæsningsfejl: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Du kan chatte en-til-en med andre brugere via beskeder i appen. Du kan også deltage i gruppechat ved at deltage i fællesskabskanaler. Kanaler er organiseret omkring specifikke emner.';

  @override
  String get yeniKesifler => '✨ Nye opdagelser';

  @override
  String get okumaAlaniGenisligi => 'Læseområdets bredde';

  @override
  String kesfetHatasiE(Object e) {
    return 'Opdag fejl: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Leaderboardet rangerer forfattere i henhold til forskellige metrics:\\n\\n• Ordantal\\n• Antal værker\\n• Antal læsninger\\n• Antal kapitler\\n• Gennemgangsresultat\\n• Antal kommentarer\\n• Antal følgere\\n\\nDu kan filtrere ved at vælge forskellige metrics. De 3 bedste brugere er specielt fremhævet på podiet.';

  @override
  String get bolumBasinaUcret => 'Pris pr. afsnit';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays dage siden';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Bliv supporter med Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Codex Style Kommentarer';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Advarsel: At skrive forgreningshistorier kræver seriøs fokus og planlægning. Det er en meget svær art. Anbefales kun til erfarne forfattere.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Du kan slå højtlæsningstilstanden til ved at klikke på højttalerikonet på værktøjslinjen på læseskærmen. Appen læser afsnittet højt for dig. Du kan justere læsehastigheden og lydstyrken. Dine fremskridt gemmes automatisk.';

  @override
  String get kategoriOlustur => 'Opret kategori';

  @override
  String get premiumexpirydate => 'premiumUdløbsdato';

  @override
  String get premiumSubscriptionProductNot =>
      'Premium abonnementsprodukt blev ikke fundet';

  @override
  String get buOzellikSuAn =>
      'Denne funktion er i øjeblikket deaktiveret af administratoren.';

  @override
  String get premiumBenefits => 'Premium fordele';

  @override
  String get katiliSimdiAnladim => 'Jeg forstår morderen nu';

  @override
  String get gemiSeniFarkEtti =>
      'Skibet lagde mærke til dig! Du genforenet med din familie og sikkert hjem.';

  @override
  String get onceki => 'Forrige';

  @override
  String get satirAraligi => 'Linjeafstand';

  @override
  String get str0Bolum => '] ?? 0 Sektion';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Du kan opdatere dit brugernavn, biografi, profil og forsidebillede ved at klikke på knappen.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Initialiseringsfejl: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Køb kunne ikke gendannes: $e';
  }

  @override
  String get guncellendi => 'Opdateret';

  @override
  String get ozetBlurb => 'RESUMÉ / BLURB';

  @override
  String get henuzAktifVeyaKayitli =>
      'Der er endnu ingen aktive eller registrerede annonceringer';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI giver dig mulighed for at have AI-drevet chat med historiefigurer. AI-modellen fungerer direkte på din enhed (Codex AI 2B), kræver ikke internet, og dine data forlader ikke din enhed. Du kan få adgang til karakterchatten fra historiens detaljeside.';

  @override
  String get gencKizEdebiyati => 'Unge piger litteratur';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Lydafsnit: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'Se alle >';

  @override
  String get bilgiler => 'INFORMATION';

  @override
  String get aksam => 'aften';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Indtast din e-mail-adresse for at modtage et link til nulstilling af adgangskode.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Kapitler ($count.length)';
  }

  @override
  String get bilinmiyor => 'UKENDT';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Undersøg din læserskare, interaktioner og din histories vækstdiagram.';

  @override
  String get kaydirarakHikayeKesfet => 'Opdag historier ved at stryge';

  @override
  String get dil => 'SPROG *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Lydopsætningsfejl: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Æstetiske læsetemaer';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] kommenterede sit indlæg: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'Den digitale verden af litteratur og fantasi';

  @override
  String get vitrinIcerik => 'SHOWCASE & INDHOLD';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Lydafsnit: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'LEDELSESMENU';

  @override
  String get ozelKoleksiyonlar => 'Særlige Samlinger';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Indtast et tag og Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Fejl ved nulstilling af badge: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Nyt kapitel!';
  }

  @override
  String get characterThoughts => 'KARAKTER Tanker';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. KAPITEL';
  }

  @override
  String hataOlustu(String error) {
    return 'Der opstod en fejl: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Diskussion - Codex';
  }

  @override
  String get fiyatUsd => 'Pris (\$ USD)';

  @override
  String get gunBatimi => 'solnedgang';

  @override
  String get netKazanc => 'Netto indtjening';

  @override
  String get onceAnalizEderim => 'Jeg analyserer først';

  @override
  String get kapiCalma => 'Banker på døren';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Da alle døre var lukket, begyndte stjerner at skinne gennem vinduerne.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut sendt. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Alder 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Spor din saldo og administrer dine betalingsanmodninger.';

  @override
  String get kapagiDegistir => 'Udskift låget';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Apple Login Fejl: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Fejl ved lagring af komplet profil: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Returnerer AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'Særlige fordele for abonnenter:';

  @override
  String get cinsiyetDagilimi => 'KØNSFORDELING';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Specielt Boss Badge, der skinner i kommentarer og profil';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Afspillerens bortskaffelsesfejl: $e';
  }

  @override
  String get youCanCreateReading =>
      'Du kan oprette læselister fra din profil eller sektionen Udforsk. Byg temasamlinger til at dele med andre brugere (f.eks.';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Editor indlæsningsfejl: $e';
  }

  @override
  String get yazarStudyosu => 'Writer Studio';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Lær om, hvordan dine data behandles.';

  @override
  String get yoneticiPaneliCodex => 'Admin Panel - Codex';

  @override
  String get aliciBulunamadi => 'Køber ikke fundet';

  @override
  String get buHikayeyiVeDiger =>
      'For at læse denne historie og andre kapitler skal du logge ind på din Codex-konto.';

  @override
  String get hikayeSayfasindaki => '👑 På historiesiden';

  @override
  String get epostaniziDogrulayin => 'Bekræft din e-mail';

  @override
  String get yanitAlinamadi => 'Intet svar modtaget.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Delingsfejl: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Administrer abonnementsindstillinger';

  @override
  String bolumI1(Object i) {
    return 'Afsnit $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Chatmotoren kunne ikke starte. Prøv venligst igen ved at lukke og åbne applikationen.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium giver følgende fordele med et månedligt abonnement:\\n\\n• Annoncefri oplevelse\\n• 45 Codex Coins hver måned\\n• Særligt premium-badge på din profil og kommentarer\\n\\nAbonnementet administreres via Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'Bekræft reenviado e-mail. Verifique sua caixa de entrada.';

  @override
  String get francais => 'fransk';

  @override
  String get yetersizCodexCoinBakiyesi => 'Utilstrækkelig Codex Coin-balance.';

  @override
  String get bolumdekiDigerOkurlar => 'Andre læsere i sektionen';

  @override
  String get kategorisiz => 'Ikke kategoriseret';

  @override
  String get yasGruplari => 'ALDERSGRUPPER';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Månedligt abonnementsgebyr (Codex Coin):';

  @override
  String get isaret => 'underskrive';

  @override
  String get parazitFiltresi => 'Støjfilter';

  @override
  String paragrafIndex1(int index) {
    return 'Afsnit #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => 'Balanceret flow';

  @override
  String get okumaEkranindaBirMetin =>
      'På læseskærmen skal du vælge et stykke tekst ved at trykke længe på det';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Du kan gemme historien på din enhed ved at klikke på download-knappen på historiens detaljeside. Downloadede historier kan læses uden internetforbindelse. Du kan få adgang til alle de historier, du har downloadet, fra fanen Bibliotek > Downloads.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Følg stream-fejl: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Jeg analyserer situationen og forsøger at forstå hvorfor';

  @override
  String get ilkYorumuSenYaz => 'Vær den første til at kommentere! ✨';

  @override
  String get erisimi => 'adgang';

  @override
  String get codexcoins => 'codexmønter';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Auth status check fejl: $e';
  }

  @override
  String get eBasin => 'Tryk på .';

  @override
  String get kaydetVeUygula => 'GEM OG ANSØG';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Kommentar';
  }

  @override
  String get biyografiHakkimda => 'Biografi / Om mig';

  @override
  String get kararlilikVeGuc => 'Beslutsomhed og styrke';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Støt historien på et tidligt tidspunkt og få særlige privilegier!';

  @override
  String get characteranalysis => 'karakteranalyse';

  @override
  String get edebiEstetikYaziTipleri => 'Litterære og æstetiske skrifttyper';

  @override
  String paragraphsidxviews(Object idx) {
    return 'afsnit.$idx.visninger';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) minutter / bruger';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 Spansk (Español)';

  @override
  String get pasif => 'PASSIV';

  @override
  String get studyodanCik => 'Forlade studiet?';

  @override
  String get hedefKitleyiSecin => 'Vælg målgruppe';

  @override
  String get yuzlesirimDogrudanKonusurum =>
      'Jeg konfronterer, jeg taler direkte';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.length Resultat)';
  }

  @override
  String get takipEdiliyor => 'FØLGES';

  @override
  String get premiumAvantajlari => 'Premium fordele';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Du kan begynde at skrive med det samme ved at trykke på de steder, vi har markeret!';

  @override
  String get isminiSuAnGeri => 'Du kan få dit navn tilbage lige nu.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(synes godt om) Synes godt om';
  }

  @override
  String get henuzYeniBirAktivite => 'Der er endnu ingen nye aktiviteter.';

  @override
  String get str3544Yas => '35 - 44 år';

  @override
  String get francais1 => '🇫🇷Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Hvis du udgiver dine kapitler regelmæssigt og svarer på dine læseres kommentarer, øges din histories opdagelsesrate med 60 %.';

  @override
  String get gecersizDugum => 'Ugyldig node!';

  @override
  String get okuyucuSayfasi => 'Læser side';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Cache clearAll fejl: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Omdøb kategori';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'Send bekræftelses-e-mail igen';

  @override
  String get authorispremium => 'AuthorIsPremium';

  @override
  String get llBeDirectedTo => 'vil blive sendt til Møntbutikken.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Adminpanelet er kun tilgængeligt for systemadministratorer. Du har ikke tilladelse til at få adgang til denne side.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Fejl ved hentning af brugerindlæg: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 år siden';
  }

  @override
  String get paragraphindex => 'afsnitsindeks';

  @override
  String get yeniPaketEkle => 'Tilføj ny pakke';

  @override
  String get coin => 'Mønt';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Se og lyt til de mest slående citater og lydtrailere af historierne i rulleformat.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName udgav en ny historie: $authorName';
  }

  @override
  String get buycoins => 'køb Mønter';

  @override
  String get henriFrancais => 'Henri (Français)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'System Management & Control Station';

  @override
  String get hikayeBulunamadi => 'Ingen historie fundet.';

  @override
  String get italyancaIt => 'italiensk (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Indtægtstip: Din konverteringsrate er $conversionRate.toStringAsFixed(1)%! Overvej at justere kapitelpriserne fra 5 til 8 mønter for at øge nettoindkomsten med næsten 60 %.';
  }

  @override
  String get karakterAdiYazipEnter => 'Indtast tegnnavn og Enter';

  @override
  String get arapca => '🇸🇦 arabisk (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Vil du låse alle kapitler op med $price-mønter? (20% rabat!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Skrivestudie - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Kunne ikke oprette adgangskode: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Mønt / Kapitel';
  }

  @override
  String get bildirimlerCodex => 'Meddelelser - Codex';

  @override
  String get okumaModuTercihi => 'PRÆFERENCE FOR LÆSEMIDDEL';

  @override
  String get ilkBolumeTiklaVe =>
      'Klik på det første kapitel og begynd at fortælle din historie.';

  @override
  String get istatistik => 'STATISTIK';

  @override
  String get suresiDoldu => 'UDLØB';

  @override
  String get epostaGonder => 'Send e-mail';

  @override
  String get newProfileFrameUnlocked => 'Ny profilramme låst op!';

  @override
  String get coinMagazasiCodex => 'Møntbutik - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length tilføjet til samlingen';
  }

  @override
  String get sistemDuyurusu => 'Systemmeddelelse';

  @override
  String get hikayeOzeti => 'HISTORIERESUMÉ';

  @override
  String get spirituel => 'åndelig';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Codex-mønter tilføjes automatisk til din konto hver måned.';

  @override
  String get henuzCody => 'Cody endnu';

  @override
  String get sagUstMenudekiCekmece =>
      'Fra skuffemenuen i menuen øverst til højre';

  @override
  String get oGeceSokakLambalari =>
      'Gadelyset gik aldrig ud den aften. Men mørket var skarpere end nogensinde. Jeg vidste ikke, hvad der ventede mig...';

  @override
  String get ingilizceEnglish => '🇬🇧 Engelsk';

  @override
  String get goToProfileSettings1 =>
      'Gå til Profil > Indstillinger > Kontostyring for permanent at slette din konto. Adgangskodebekræftelse er påkrævet. Denne handling kan ikke fortrydes og vil permanent fjerne alle dine historier, kommentarer og data.';

  @override
  String get birDildeYazinTek =>
      'Skriv på ét sprog, og det vil automatisk blive oversat til alle sprog med et enkelt klik.';

  @override
  String get yourPremiumMembershipIs => 'Dit premium-medlemskab er aktivt!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIC] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Fejl ved valg af profilbillede: $e';
  }

  @override
  String get editorunSeckileri => 'Redaktørens valg';

  @override
  String get begeniOrani => 'Synes godt om';

  @override
  String get someChaptersInOriginal =>
      'Nogle kapitler i historier i den originale serie kan være låst. Du kan låse dem op ved at bruge mønter. Når du trykker på et låst kapitel, vises det nødvendige møntbeløb. Hvis du ikke gør det';

  @override
  String get kaderiniSec => 'VÆLG DIN SKÆBNE';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Besked gemme fejl: $e';
  }

  @override
  String get yazarBulunamadi => 'Forfatteren blev ikke fundet.';

  @override
  String get diplomatikBirSekildeCozum =>
      'Jeg vil finde en løsning diplomatisk';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Synkroniseringsfejl i brugerprofil: $e';
  }

  @override
  String get hizliEmojiEkle => 'Tilføj Quick Emoji:';

  @override
  String get latestversion => 'seneste version';

  @override
  String get buKanalUygulamaIci => 'Denne kanal er til advarsler i appen.';

  @override
  String get kilicDogrudanVeGuclu => 'Sværd - direkte og kraftfuld';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Fejl ved indlæsning af brugerprofil: $e';
  }

  @override
  String get suresiz => 'På ubestemt tid';

  @override
  String get duyurular => 'MEDDELELSER';

  @override
  String get bilinmeyenYazar => 'Ukendt forfatter';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Du kan oprette læselister fra din profilside eller sektionen Udforsk. Du kan udarbejde tematiske lister og dele dem med andre brugere (f.eks.';

  @override
  String get gizliSehir => 'Hemmelig by';

  @override
  String get toUpdateYourUsername =>
      'for at opdatere dit brugernavn, biografi, profilbillede og forsidebillede.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount mønt';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Mærkelige lyde fra træerne skræmmer dig. Hvad vil du gøre?';

  @override
  String get kesfetCodex => 'Opdag - Codex';

  @override
  String get cevriliyor => 'Oversætter...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Mønter';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Pris ($currencySym)';
  }

  @override
  String get grossCoins => 'brutto mønter';

  @override
  String get linkDeRedefinicoEnviado =>
      'Omdefineret link til e-mail. Bekræftelse af spam.';

  @override
  String get sevdikleriyleHuzurluBirYasamla => 'Et fredeligt liv med sine kære';

  @override
  String get immersifKaydirma => 'Immersive Shift';

  @override
  String get platformPayi30 => 'Platformandel (30 %)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.firstAppearance: $l10n';
  }

  @override
  String get issizSahil => 'Øde Kyst';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Papir';

  @override
  String get ozetHizliAksiyon => 'Resumé & hurtig handling';

  @override
  String get profilEkraninizda => 'På din profilskærm';

  @override
  String get enCokBegeniAlan => 'MEST LIKEDE FORFATTER';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Bulk besked';

  @override
  String get ask => '#kærlighed';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Administrer - Codex';
  }

  @override
  String get silindi => ']!) (Slettet)';

  @override
  String get etkilesim => 'INTERAKTION';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Opdag - Codex';
  }

  @override
  String get matchprofile => 'matchProfil';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Du har ikke en offentliggjort historie. Cody også selvstændigt';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Du kan invitere enhver forfatter, du ønsker, ved at bruge knappen.';

  @override
  String get platformOzeti => 'PLATFORMRESUMÉ';

  @override
  String get sessizOkumaOdasiSilent => 'Silent Reading Room (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Hej, jeg hedder $characterName. Dette er min stemme.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Du kan ændre applikationssproget mellem tyrkisk, engelsk eller andre understøttede sprog i afsnittet Profil > Indstillinger > Sprog.';

  @override
  String get kesifAkisi => 'Discovery Stream';

  @override
  String get str14GunlukOkumaGrafigi => '14 dages læseskema';

  @override
  String get marsGunlukleri => 'Mars Chronicles';

  @override
  String get ruscaRu => 'russisk (RU)';

  @override
  String get str2534Yas => '25 - 34 år';

  @override
  String get sikSorulanSorular => 'Ofte stillede spørgsmål';

  @override
  String get sicakKumlarVeUcsuz =>
      'Varmt sand og endeløst hav... Der er en silhuet i horisonten.';

  @override
  String get toplamOkunma => 'Samlet antal aflæsninger';

  @override
  String genderprofiledata(Object profileData) {
    return '- køn=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'For at abonnere på forfatteren skal du abonnere via Codex-mobilapplikationen.';

  @override
  String get tiktokKullaniciAdi => 'TikTok brugernavn';

  @override
  String get kapali => 'Lukket';

  @override
  String get kapakResmiIcin169 =>
      'Til forsidebilledet anbefales det, at du vælger et billede i høj opløsning med et 16:9-forhold (Widescreen) (Eks.: 1920x1080px).';

  @override
  String get emelKadin => 'Emel (kvinde)';

  @override
  String get esyazar => 'Medforfatter';

  @override
  String get profilepic => 'profilbillede';

  @override
  String failedToUpdateUser(Object e) {
    return 'Kunne ikke opdatere brugertælleren i CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'Tryk på på din profilskærm';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Streaminganbefaling: %$completionRate af læserne læser bogen til slutningen. Du kan styrke cliffhanger-raterne (nysgerrighedselementet) i de første kapitler.';
  }

  @override
  String get yeniEklenenler => 'Nyligt tilføjet';

  @override
  String get insiraSeuEmailPara =>
      'Få en e-mail til at modtage et link til omdefinering.';

  @override
  String get authorsCanConvertA =>
      'Forfattere kan konvertere en andel af møntindtægterne fra deres låste kapitler til rigtige penge. På din Wallet-skærm kan du se din bruttoindtjening, skattefradrag og nettoindtjening. Når du når minimumstærsklen, kan du indsende en anmodning om udbetaling.';

  @override
  String get enCokYorumAlan => 'FORFATTER MED FLESTE KOMMENTARER';

  @override
  String get abonelik => 'ABONNEMENT';

  @override
  String get tekrarGonderSecondss => 'Send igen (sekunder)';

  @override
  String get appleAppStoreGuvenli =>
      'Apple App Store Sikker betaling (StoreKit)';

  @override
  String get cince => '🇨🇳 kinesisk (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Tillykke! Du er blevet den officielle Angel Investor af $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'Log ind for at læse';

  @override
  String get yayindanAl => 'Hent';

  @override
  String get oglu => 'søn';

  @override
  String get stratejikOyunlarOynarim => 'Jeg spiller strategiske spil';

  @override
  String tokenHatasiE(Object e) {
    return 'Token fejl: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Vælg en anden stemme for hver karakter. Under TTS-læsning vil dialoger automatisk blive læst med den parrede stemme.';

  @override
  String get kizi => 'datter';

  @override
  String get hazirDegradeTemalari => 'Klare gradienttemaer';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.længde afsnit';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Biblioteksbetjeningsfejl: $e';
  }

  @override
  String get ayarlarCodex => 'Indstillinger - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Forøg din nettoindkomst med 60 % ved at øge';

  @override
  String get telifSecin => 'Vælg copyright';

  @override
  String get anaKategori => 'Hovedkategori';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Eksempel: 1 uges tidlig adgang til nye episoder, ret til at navngive karakteren...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Valutakurstilbagetrækningsfejl: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Platformfejl (musik): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: initialisering timeout efter 15s';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Brug muligheden. De brugere, du har blokeret, kan administreres i Indstillinger > Blokerede brugere.';

  @override
  String get okunmaOrani => 'Læs rate';

  @override
  String get brutKazanc => 'Bruttoindtjening';

  @override
  String get amerikaBirlesikDevletleri => 'USA';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Du kan ændre dit brugernavn hver 2. uge. Du kan få dit gamle navn tilbage inden for 2 uger.';

  @override
  String get cormorantGaramond => 'Skarv Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Notifikationstjenestefejl: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'E-mail bekræftet!';

  @override
  String get kufur2 => 'bande 2';

  @override
  String get telifHakki => 'COPYRIGHT';

  @override
  String get konumSehir => 'Beliggenhed / by';

  @override
  String get gorselYuklenemedi => 'Billedet kunne ikke indlæses';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Ingen episoder udgivet eller optaget endnu';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: kontrolkrav mislykkedes eller timeout: $e';
  }

  @override
  String get tartismalarCodex => 'Diskussioner - Codex';

  @override
  String get yazarlikAraclari => 'SKRIVEVÆRKTØJ';

  @override
  String get kapi => 'dør';

  @override
  String get birArkadasinSeniHayal => 'En ven skuffede dig. Hvad end du gør?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Skriv 2 forskellige slutninger alt efter læserens valg.';

  @override
  String get coinSales => 'Mønt & salg';

  @override
  String get ucretsizEser => 'Gratis arbejde';

  @override
  String hataOlustuE1(Object e) {
    return 'Der opstod en fejl: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Vi ses igen senere! 👋';

  @override
  String get iletisim => 'Kontakt';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Foto upload fejl: $e';
  }

  @override
  String get telifHakkiLisansi => 'Copyright-licens';

  @override
  String get muzikBittiVeDurdu => 'Musikken sluttede og stoppede.';

  @override
  String get altMenudeki => 'I undermenuen';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Link zum Zurücksetzen en e-mail sendt. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Ukendt bruger';

  @override
  String get seninleEtkilesimeGecti => 'interageret med dig';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'DATO: $formatDate(data[';
  }

  @override
  String get str1317Yas => '13 - 17 år';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Du kan tilføje historien til dit bibliotek ved at klikke på knappen. Dit bibliotek består af to dele: Læseliste (historier, du har gemt) og Downloads (historier, du har downloadet til offlinelæsning).';

  @override
  String get paraCekmeTalepleri => 'Anmodninger om tilbagetrækning';

  @override
  String get silver1 => 'Sølv';

  @override
  String get basliksiz => 'UDEN TITEL';

  @override
  String get enCokBegenilenler => 'MEST LIKES';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Gem fejl: $response.fejl';
  }

  @override
  String get tanitimlar => '🎬 Kampagner';

  @override
  String get ortakYazarAraEkle => 'Søg og tilføj medforfattere';

  @override
  String get yazarlikStudyosu => 'Skrivestudie';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Jeg vil forsøge at løse situationen diplomatisk.';

  @override
  String get ozelLinkBasligi => 'Tilpasset linktitel';

  @override
  String get okuyucuReaksiyonlariDuygu => 'LÆSERREAKTIONER (FØLELSER)';

  @override
  String profileInitErrorE(Object e) {
    return 'Profil init fejl: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Sponsoreringsprocessen kunne ikke gennemføres. Der kan være utilstrækkelige midler.';

  @override
  String get hikayeyiYayinla => 'Udgiv historien';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Stop fejl: $e';
  }

  @override
  String get yazarTavsiyesi => 'Forfatteranbefaling';

  @override
  String get henuzBirOrtakYazar =>
      'Der er endnu ikke tilføjet nogen medforfattere.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Abonnement administreres gennem App Store. Den fornyes automatisk, medmindre den annulleres mindst 24 timer før udløbsdatoen.';

  @override
  String get maraton => 'maraton';

  @override
  String get characterdescription => 'karakterbeskrivelse';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Skal karakteren ind i det gamle slot eller flygte ind i skoven?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Start samtalen ved at sende den første besked!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Fordybende mystik og thrillerhistorier før søvn';

  @override
  String get yayinlananHikayeler => 'Udgivet Stories';

  @override
  String get newprofileimage => 'newProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Trin $currentStep + 1/3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Brug muligheden. Dit citat vil blive skabt som et stilfuldt billede med historieomslaget, og du kan dele det på sociale medier.';

  @override
  String get cokDilliDuyuruSistemi => 'Flersproget meddelelsessystem';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Tag din læseoplevelse til næste niveau';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Historie • $stories(følgere) Følgere';
  }

  @override
  String get hizliAtlanan => '⚡ Hurtigt spring';

  @override
  String get profilCodex => 'Profil - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Æstetiske læsetemaer og pasteltilstande';

  @override
  String usernameprofiledata(Object profileData) {
    return '- brugernavn=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Indstillinger for arbejdspris';

  @override
  String get askinBinbirTonu => 'Tusind nuancer af kærlighed';

  @override
  String get fransizcaFr => 'fransk (FR)';

  @override
  String get kaldir => 'Fjern';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Fremvisning: $lang / 5';
  }

  @override
  String get premiumprovider => 'premiumudbyder';

  @override
  String get secenekA => 'Mulighed A';

  @override
  String get incele => 'Gennemgå';

  @override
  String get enviamosUmLinkDe =>
      'Send et link til bekræftelse af e-mail. Verifique sua caixa de entrada (e pasta de spam) og klik ingen link.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Diskussioner er et forumområde, hvor fællesskabsmedlemmer kan skrive om historier eller generelle emner. Du kan oprette opslag, kommentere, synes godt om og deltage i andres opslag.';

  @override
  String get haftaninEnIyileri => 'UGENS BEDSTE';

  @override
  String get acikTema => 'Åbn tema';

  @override
  String get turkiye => 'Tyrkiet';

  @override
  String get sesli => 'HØJT';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Du troede, du var fanget, men du befandt dig i en avanceret underjordisk by...';

  @override
  String get ispremiumonly => 'er kun Premium';

  @override
  String get enAktifAksam => 'Mest aktive: Aften';

  @override
  String get gezinmekIcinYonTuslari =>
      'Piletaster / mellemrumstasten for at navigere';

  @override
  String get narrationBasariylaYuklendi => 'Fortælling blev uploadet!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Billedvalgsfejl: $e';
  }

  @override
  String get topluSistemMesaji1 => 'BULK SYSTEM MEDDELELSE';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'afsnit.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'Tidsrejse';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Konfig lyttefejl: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Markør tilføjet: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Returnerende læssestillads';

  @override
  String get kullaniciDilDagilimi => '🌐 DISTRIBUTION AF BRUGERSPROG';

  @override
  String get hikayeninBirSonrakiBolumunde => 'Hvad sker der så i historien?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Du kan tilmelde dig forfatterabonnementssystemet og indsende din ansøgning for at få støtte fra dine læsere. Din ansøgning vil blive gennemgået af administratorer.';

  @override
  String get bagimsizCody => 'Uafhængig Cody';

  @override
  String konumHatasiE(Object e) {
    return 'Placeringsfejl: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Der er endnu ikke offentliggjort et afsnit til varmekortet.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Linket til nulstilling af adgangskode er blevet sendt til e-mail. Tjek din indbakke og spam-mappe.';

  @override
  String get yazmayaDevamEtmekIcin => 'Klik for at fortsætte med at skrive';

  @override
  String get yorumunuBegendi => 'kunne lide din kommentar.';

  @override
  String get studyoAraclari => 'Studio værktøjer';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Mørket kommer, du skal være forberedt.';

  @override
  String get turkce => '🇹🇷 tyrkisk';

  @override
  String get yeniKoleksiyonOlustur => 'Opret ny samling';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Tillykke! Du fandt den tabte skat dybt inde i skoven og blev rig.';

  @override
  String get yazarAbonesi => 'FORFATTER ABONENT';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Gå til profilsiden for den bruger, du vil blokere, og fra menuen';

  @override
  String get ozelLinkUrl => 'Tilpasset link-URL';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Bibliotekskontrolfejl: $e';
  }

  @override
  String get str1Bolum1 => 'Del 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Kunne ikke initialisere Firebase - Spring godkendelse over';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] citerede dit indlæg: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'Mægler - må alle være glade';

  @override
  String get turkceAhmetemel => 'Tyrkisk (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Codex vilkår for brug og retningslinjer for fællesskabet.';

  @override
  String get coinGelir => 'Mønt & Indkomst';

  @override
  String get devamEtmekIcinRecord => 'Optag\\for at fortsætte.';

  @override
  String get hazirlaniyor => 'Gør klar...';

  @override
  String get moderasyonBasvuru => 'MODERERING & ANVENDELSE';

  @override
  String get codexAiLetsYou =>
      'Codex AI lader dig chatte med historiefigurer ved hjælp af kunstig intelligens. AI-modellen (Codex AI 2B) kører udelukkende på din enhed, kræver intet internet, og dine data forlader aldrig din telefon. Få adgang til karakterchat fra historiedetaljesiden.';

  @override
  String get iniKesfet => 'Opdag';

  @override
  String get platformIstatistikleri => 'Platformstatistik';

  @override
  String get charactername => 'karakternavn';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Slet din konto permanent. Denne handling kan ikke fortrydes.';

  @override
  String get sadeceAbonelerIcin => 'Kun for abonnenter';

  @override
  String get buyuBilgiGuctur => 'Magi - viden er magt';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Nogle kapitler i Original-seriens historier kan være låst. Du kan åbne disse sektioner ved at bruge mønter. Når du klikker på en låst sektion, vises den nødvendige mængde mønter. Hvis du ikke har penge nok, kan du besøge Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Interesser og genrer';

  @override
  String get ozelAbonelikSistemiIle =>
      'Begynd at tjene penge med et særligt abonnementssystem.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Skabt med Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Total $sortedEntries.length Forskelligt sprog';
  }

  @override
  String get firstappearance => 'første optræden';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Inspirerer folkemængderne';

  @override
  String get toplamOkunma1 => 'ALT AF LÆSNINGER';

  @override
  String get secenekEklenmemisYolKesik =>
      'Ingen indstillinger tilføjet (blindgyde)';

  @override
  String get oGeceSokakLambalari1 =>
      'Gadelyset gik aldrig ud den aften. Men mørket var skarpere end nogensinde.';

  @override
  String get ask1 => 'kærlighed';

  @override
  String get hikayenizeCarpiciBirIsim => 'Giv din historie et slående navn';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'SÆRLIG MEDDELELSE TIL $userName';
  }

  @override
  String get henuzBirBolumYok => 'Der er ingen kapitler endnu';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabisk';
  }

  @override
  String get mesajlarCodex => 'Beskeder - Codex';

  @override
  String get kullaniciAdiHandle => 'Brugernavn (@handle)';

  @override
  String get appStoreUzerinden => 'via App Store';

  @override
  String get anaKarakterler => 'HOVEDKARAKTER';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost Mønt';
  }

  @override
  String get baslik => 'TITEL *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Forfatteren vil skrive det næste kapitel efter den mulighed med flest stemmer! ($poll.totalVotes afgivne stemmer)';
  }

  @override
  String get efektlerUygulaniyor => 'Effekter anvendes...';

  @override
  String get muzikManuelOlarakDurduruldu => 'Musikken blev stoppet manuelt.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Skriv en kort beskrivelse, der vil tiltrække læsere. Dette er udstillingsteksten til din historie...';

  @override
  String get hikayeTaslagaAlindi => 'Historien er udarbejdet';

  @override
  String hataEmessage(Object e) {
    return 'Fejl: $e.meddelelse';
  }

  @override
  String get motorBaslatilamadi => '(Motoren kunne ikke starte)';

  @override
  String get icgudumeGuvenirim => 'Jeg stoler på mit instinkt';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Lås op med $coinCost mønt';
  }

  @override
  String get kahramaninZihninden => 'FRA HELTENS SIND';

  @override
  String get enCokOkunanlar => 'MEST LÆSTE';

  @override
  String get birKullanici => 'en bruger';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Ja! Som forfatter kan du tilføje stemmenoter til dine kapitler. Læsere kan lytte til forfatterens stemmenote, mens de læser kapitlet. Denne funktion styrker læser-skribent-båndet.';

  @override
  String get fransizcaFrancais => '🇫🇷 Fransk (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Konfigurationsindlæsningsfejl: $e';
  }

  @override
  String get populerYazarlar => 'Populære forfattere';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Skriv ny fiktion, instruer kapitler, og øg din læserskare.';

  @override
  String yorumHatasiE(Object e) {
    return 'Kommentarfejl: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Lidenskabelige kærligheder, uforglemmelige møder og intense følelser';

  @override
  String get premiumOnly => 'Kun premium';

  @override
  String get seniEnIyiTanimlayan => 'Hvilken funktion definerer dig bedst?';

  @override
  String get uyeliginizAktif => 'Dit medlemskab er aktivt';

  @override
  String get cografiKonum => 'GEOGRAFISK BELIGGENHED';

  @override
  String get kararNoktasi => 'BESLUTNINGSPUNKT';

  @override
  String get example1WeekEarly =>
      'Eksempel: 1 uges tidlig adgang til kapitler, navngivning af karakterer...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Brug det venstre panel til at starte beskeder eller åbne en ny samtale.';

  @override
  String get editorunVitrini => 'REDAKTØRENS SHOWCASE';

  @override
  String get paylastiginBirSeyiBegendi => 'kunne lide noget, du delte';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Du kan ikke interagere med denne bruger.';

  @override
  String get str0Coin => '] ?? 0 MØNT';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count brugere (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'ringe efter hjælp';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Magiske kongeriger, drager og legendariske rejser';

  @override
  String get bolumBitirmeOrani => 'Afdelingsgennemførelsesgrad';

  @override
  String get yetersiz => 'UTILSTRÆKKELIG';

  @override
  String get alintiBegeni => 'Citat / Synes godt om';

  @override
  String get sonAktiviteler => 'SENESTE AKTIVITETER';

  @override
  String get codexOrijinal => 'CODEX ORIGINAL';

  @override
  String get ingiltere => 'england';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Øg din troværdighed ved at få et verificeret forfatterbadge.';

  @override
  String get gunlukOkuma => 'Daglig læsning';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Send engagerende notifikationer med emojis for at tiltrække brugere til appen.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Tilføj en afstemning i slutningen af afsnittet, hvor læserne kan stemme.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Tekstudtræksfejl: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Outputfejl: $e';
  }

  @override
  String get yasDagilimi => '🎂 ALDERSFORDELING';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Indkomsttip: Din konverteringsrate er på $conversionRate.toStringAsFixed(1)%! Møntpris pr. episode: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Premium statuskontrol mislykkedes: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 KØNSFORDELING';

  @override
  String get birKullanici1 => 'En bruger';

  @override
  String get henuzBirMesajlasmaGecmisi => 'Der er endnu ingen beskedhistorik.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM lytter fejl: $e';
  }

  @override
  String get normalBolumUcreti => 'Normalt afsnitsgebyr';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Historiebeskrivelsen er ikke tilføjet endnu.';

  @override
  String get sesNetlestirme => 'Stemmeafklaring';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Fejl ved valg af forsidebillede: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Tilføj til samling';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Sendt!';
  }

  @override
  String get seviyeAtladin => 'DU KOM I NIVEAU OP! 🎉';

  @override
  String get birGruptaHangiRolu => 'Hvilken rolle spiller du i en gruppe?';

  @override
  String get finansMagaza => 'FINANS & BUTIK';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Du kan skifte mellem Nattilstand og Dagtilstand ved at bruge temaomskifteren fra skuffemenuen i menuen øverst til højre.';

  @override
  String get enCokTakipciliYazarlar => 'MEST FØLGTE FORFATTER';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.af(kontekst)!.afsnit $AppLocalizations! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Han gav sin del!';

  @override
  String get firtinaHerSeyiYok =>
      'Stormen ødelagde alt. Du er nu den nye hersker over denne ø...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Læs denne fantastiske interaktive historie i Codex-appen: $storyTitle';
  }

  @override
  String get akisKayip => 'Flow & tab';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Trendhentningsfejl: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'Der er ikke tilføjet nogen biografi endnu.';

  @override
  String get coinprice => 'møntPris';

  @override
  String get sonYildizGemisi => 'Det sidste rumskib';

  @override
  String get iyiBirBaslikVe =>
      'En god titel og resumé tiltrækker din læser 60 % mere. Skriv kort og engagerende.';

  @override
  String get profileimg => 'profilImg';

  @override
  String get ozgurluk => 'frihed';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Hvis du forlader, vil din tilmelding blive slettet. Er du sikker?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Særligt premium-badge vises på din profil og kommentarer.';

  @override
  String get isvicre => 'Schweiz';

  @override
  String bolumDocid(Object doc) {
    return 'Afsnit $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'MEST KOMMENTEREDE';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Livets første skridt på den røde planet.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Chatoprettelsesfejl: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Der er endnu ingen detaljeret kronik eller forklaring om denne region.';

  @override
  String get yukle => 'Upload';

  @override
  String get efsaneOlarakHatirlananBir => 'Med en helt husket som en legende';

  @override
  String get hataOlustu1 => 'Der opstod en fejl:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Du kan starte fra bunden eller sætte din historie op på få sekunder ved hjælp af vores færdiglavede skabelon.';

  @override
  String get girisYapKayitOl => 'Log ind / Tilmeld dig';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Besked modtaget i forgrunden: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Omdøb værelse';

  @override
  String get onemliBilgilendirme => '⚠️ VIGTIG INFORMATION';

  @override
  String get isimsizDugum => 'Unavngivet node';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 måneder siden';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Opdater adgangskoden til din konto sikkert.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Du har ikke nogen læsehistorik endnu.\\nBegynd at læse en historie!';

  @override
  String bolumI11(Object i) {
    return 'Afsnit $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'RISIKO OPLADNINGSPUNKT';

  @override
  String get gizliGucSessizceHallederim =>
      'Skjult magt – jeg håndterer det stille og roligt';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Da du åbnede dine øjne, befandt du dig på en ukendt ø. Der er to veje før dig...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Velkommen, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google Login Fejl: $e';
  }

  @override
  String get cikVeSil => 'Afslut og slet';

  @override
  String get codexIkiAnaHikaye =>
      'Codex tilbyder to hovedhistorieformater:\\n\\n• Normal historie: Skrivning af kapitler i traditionel bogstil.\\n• Chathistorie: Historiefortælling i meddelelsesformat (dialog i WhatsApp-stil).\\n\\nDu kan tilføje, redigere og udgive kapitler i begge formater.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Codex Premium månedligt abonnement giver:\\n\\n• Annoncefri oplevelse\\n• 45 Codex Coins hver måned\\n• Eksklusivt premium-badge på din profil og kommentarer\\n\\nAbonnementet administreres via Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X brugernavn';

  @override
  String get bolumSayisi => 'Antal episoder';

  @override
  String get kitaplikta => 'i biblioteket';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Nævn 2 forskellige beslutninger, som læseren kan træffe.';

  @override
  String get yazarOnaylariMaviTik => 'Forfattergodkendelse (Blue Tick)';

  @override
  String get yayinlananHikaye => 'UDGIVET HISTORIE';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Klik ovenfor for at vise en særlig meddelelse til brugere, der åbner applikationen.';

  @override
  String get yayinlaniyor => 'Udgiver...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price Mønt/måned';
  }

  @override
  String get farkliHesaplaGirisYap => 'Log ind/log ud med en anden konto';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Denne besked sendes til alle brugere på platformen uden undtagelse. Brug venligst omhyggeligt.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Tiden løber ud. Finder vi sandheden?';

  @override
  String get yazarStudyosu1 => 'SKRIFTERSTUDIO';

  @override
  String get secki => 'UDVALG';

  @override
  String get danismanPlanYaparim => 'Konsulent - Jeg laver planer';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Da jeg stod på den sidste kant af universet, var der intet tilbage at se tilbage på. Bare en hvisken og et skinnende minde.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Fejl ved upload af stemmememo: $e';
  }

  @override
  String get herTurluSoruVe => 'For eventuelle spørgsmål og forslag';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Let regn og lofi-rytme synkroniseret med læsere i stille rum';

  @override
  String get profilCodex1 => '- Profil - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Musikafspilningsfejl: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Tryk på kommentarikonet nederst på læseskærmen for at skrive en kommentar om kapitlet. Du kan også vælge et afsnit for at efterlade en indlejret kommentar direkte til det specifikke afsnit.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'I går $DateFormat.Hm().format(dato)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 Øjenstøtte (blåt lysfilter)';

  @override
  String get podcastTarzi => 'podcast stil';

  @override
  String get tumHikayeler => 'Alle historier';

  @override
  String get baslangic => 'Start';

  @override
  String get kararAnketiEkle => 'Tilføj Beslutningsundersøgelse';

  @override
  String get buttonInTheBottom =>
      'knappen i den nederste menu for at oprette en ny historie. Tilføj en titel, forsidebillede, kategori, tags og karakteroplysninger. Så vælg mellem';

  @override
  String get dileGoreBildirimGonder => 'SEND MEDDELELSE PÅ SPROG';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Klik på en historie på startsiden eller i sektionen Udforsk. På historiens detaljeside';

  @override
  String get oGeceSokakLambalari2 =>
      'Gadelyset gik aldrig ud den aften. Men mørket var skarpere end nogensinde...';

  @override
  String get interaktif => 'interaktive';

  @override
  String get codexYazari => 'Codex forfatter';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Fejl ved læsning af swipes (tjek regler): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Ved at abonnere på denne forfatter får du adgang til eksklusive episoder, indhold bag kulisserne og forfatterfællesskabsprivilegier.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.i timer siden';
  }

  @override
  String get comez => 'nybegynder';

  @override
  String get introduceTuCorreoPara =>
      'Introducer tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'Meddelelse efter sprog';

  @override
  String get topluAlimdaBolumUcreti => 'Sektionsgebyr for massekøb';

  @override
  String get fotograf => 'foto';

  @override
  String get donusumOrani => 'Konverteringsrate';

  @override
  String get kategoriSecin => 'Vælg kategori';

  @override
  String get netGelirYazaraKalan => 'Nettoindkomst (resten til forfatter)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'I kapitler med lydfortælling åbnes en førsteklasses lydafspiller. Den tilbyder funktioner såsom tekstsporing i karaoke-stil, equalizer, bogmærke, hastighedskontrol, sleep-timer og downloads.';

  @override
  String get geceOkumalari => 'Natlæsninger';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'Et eksklusivt badge vises på din profil og kommentarer.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'Denne historie er gratis. Skift prisindstillinger i indstillingerne for at begynde at tjene mønter.';

  @override
  String get kullaniciDuzeltildi => '] bruger rettet.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Alt her er meget anderledes, end det ser ud til...';

  @override
  String get genelBakis => 'OVERSIGT';

  @override
  String countKisi(int count) {
    return '$count mennesker';
  }

  @override
  String hataE1(Object e) {
    return 'Fejl: $e';
  }

  @override
  String get secenekB => 'Mulighed B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:sagde|han spurgte|råbte|hviskede|sagde)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODEX MØNT';

  @override
  String get codexCoinsAreThe =>
      'Codex-mønter er den virtuelle valuta i appen. Du kan optjene dem ved at:\\n\\n• Dagligt login\\n• Læse historier\\n• Forlade\\n• Optjene præstationsmærker\\n• Rangere højt på ranglisten\\n\\nDu kan også købe mønter fra Coin Store via Google Play.';

  @override
  String get yonetDuzenle => 'Administrer & Rediger';

  @override
  String get sonSoruSeninHikyen =>
      'Sidste spørgsmål: Hvordan skal din historie ende?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Du kan begynde at læse ved at trykke på knappen. Du kan ændre tekststørrelse, skrifttype, linjeafstand og læsetema (Lys, Mørk, Sepia, Papir) på læseskærmen.';

  @override
  String get tamamlandi1 => 'afsluttet';

  @override
  String get takipciler => 'følgere';

  @override
  String get dugum => 'Node';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Slut dig til os for at skrive din egen historie, diskutere med fællesskabet og mere.';

  @override
  String get premiumEserinizBulunmuyor => 'Du har ikke et premium arbejde';

  @override
  String get huzun => '#tristhed';

  @override
  String get buyukSavaslarVeZaferler => 'Store kampe og sejre';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Returnerer CompleteProfileScreen';

  @override
  String get takipEt => 'FØLG';

  @override
  String get noPremiumStoriesYet => 'Ingen premiumhistorier endnu';

  @override
  String get turkceTr => 'tyrkisk (TR)';

  @override
  String get islemler => 'Transaktioner';

  @override
  String get dengeliOkuma => 'BALANCERET LÆSNING';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Fortidens skygger følger os...';

  @override
  String get ortKalmaSuresi => 'Gns. Opholdets længde';

  @override
  String get kufur1 => 'bande 1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Sektion: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Hjælp denne forfatter med at producere bedre historier og skabe nye verdener ved at støtte ham! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Link din til en offentliggjort historie om dig.';

  @override
  String get aktifKullanicilarGorecek => 'Aktiv (brugere vil se)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders står i dette afsnit';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Opdag - Codex';
  }

  @override
  String get butonunaTiklayin => 'Klik på knappen.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'Jeg har en stor hemmelighed at fortælle dig... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount personer læser i øjeblikket denne historie med dig';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Diskussioner - Codex';
  }

  @override
  String get channelNameOnProfile => 'Kanalnavn på profil';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Indledende meddelelsesfejl: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'DAGENS AKTIVE LÆSETIDER';

  @override
  String get profilimCodex => 'Min profil - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Ved at klikke på kan du se alle de historier, du har læst, den sidste episode, du slap og din læsetid.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTISK] ProfileCheckWrapper -> Returnerer hovedskærm!';

  @override
  String get bunuOkuyanlarSunuDa => 'Folk, der læser dette, læser også dette';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Administrer de meddelelser, der vises, når brugere åbner applikationen eller webstedet, deres varighed og se/klik rater her.';

  @override
  String get banaGercektenGuveniyorMusun => 'Stoler du virkelig på mig?';

  @override
  String get yazaski => 'Sommerkærlighed';

  @override
  String get kagit1 => 'papir';

  @override
  String get chaptersWithAudioNarration =>
      'Kapitler med lydfortælling åbner en førsteklasses lydafspiller med karaoke-lignende tekstsporing, en equalizer, bogmærke, hastighedskontrol, sleep-timer og downloadmuligheder.';

  @override
  String get isimsizEser => 'Unavngivet værk';

  @override
  String get henuzHikayeBulunamadi => 'Ingen historier fundet endnu';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Udforsk - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Lyden du hører, når du lukker øjnene, er faktisk fortidens tavse skrig.';

  @override
  String get kullaniciYok => 'Ingen brugere!';

  @override
  String get str1824Yas => '18-24 år';

  @override
  String get yorumOrani => 'Kommentarrate';

  @override
  String get isimsizKitap => 'Uden titel bog';

  @override
  String get muzikJustaudioIleBaslatildi => 'Musik startede med just_audio.';

  @override
  String get terkNoktasi => '🔴 Opgivelsespunkt';

  @override
  String get italya => 'Italien';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Mønter';
  }

  @override
  String get sistemYapilandirma => 'SYSTEM & KONFIGURATION';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinutes minutter siden';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'Hvad laver du i din fritid?';

  @override
  String get ara => 'Søg...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours timer siden';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Mønter';
  }

  @override
  String get acilisPopupDuyurulari => 'Åbning af pop-up-meddelelser';

  @override
  String get zorBirKararVermek =>
      'Du skal tage en svær beslutning. Hvad end du gør?';

  @override
  String get paylastiginBirSeyiBegendi1 => '] kunne lide noget, du har delt.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'Lad ham åbne den hemmelige dør på slottet';

  @override
  String get sistemMesaji => 'Systemmeddelelse';

  @override
  String get codex => 'Codex ✨';

  @override
  String get hedefDil => 'Målsprog';

  @override
  String get ozet => 'RESUMÉ';

  @override
  String get satislar => 'SALG';

  @override
  String get odemeler => 'BETALINGER';

  @override
  String get magaza => 'BUTIK';

  @override
  String get belirtmekIstemiyorum => 'Foretrækker ikke at sige';

  @override
  String get sohbetEt => 'Chat';

  @override
  String get begeni => 'Ligesom';

  @override
  String get yeniYanit => 'Nyt svar';

  @override
  String get konumIzniReddedildi => 'Placeringstilladelse nægtet';

  @override
  String get harikaBirHikayeYaz => 'Skriv en god historie!';

  @override
  String get paylas => 'Del';

  @override
  String get yolunSonuBelirsiz => 'Enden på stien er usikker...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Indtjening, indkøb og ansvar';

  @override
  String get codexWrapped1 => 'Codex indpakket';

  @override
  String get memberAddedSuccessfully => 'Medlem tilføjet med succes!';

  @override
  String get addMember => 'Tilføj medlem';

  @override
  String get searchByUsername => 'Søg efter brugernavn...';

  @override
  String get shareChannel => 'Del kanal';

  @override
  String get addMembers1 => 'Tilføj medlemmer';

  @override
  String get editChannel1 => 'Rediger kanal';

  @override
  String get deleteChannel => 'Slet kanal';

  @override
  String get thisActionCannotBeUndone => 'Denne handling kan ikke fortrydes';

  @override
  String get deleteChannel1 => 'Vil du slette kanal?';

  @override
  String get leaveChannel => 'Forlad kanalen';

  @override
  String get youWillNoLongerReceiveMessages =>
      'Du vil ikke længere modtage beskeder';

  @override
  String get leaveChannel1 => 'Forlade kanalen?';

  @override
  String get inviteOthersToJoin => 'Inviter andre til at deltage';

  @override
  String get channelId => 'Kanal-id';

  @override
  String get channelIdCopiedToClipboard =>
      'Kanal-id kopieret til udklipsholder';

  @override
  String get channelOwner => 'KANALEJER';

  @override
  String get roomManagement => 'RUMLEDELSE';

  @override
  String get changePassword1 => 'Skift adgangskode';

  @override
  String get detayPaneli => 'Detaljepanel';

  @override
  String get dilLanguage => 'Sprog';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Reparationssystem';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Skriv en slående sætning eller et citat for at tiltrække læsere.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Du kan tilføje en kort undertekst eller kontekst.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Upload et brugerdefineret baggrundsbillede eller tilpas farvegradienter.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'Giv din historie et slående navn';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Jeg ejer ophavsretten til denne historie.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Denne historie indeholder voksenindhold.';

  @override
  String get codexOriginals1 => 'Codex originaler';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Mest læste og diskuterede historier af samfundet';

  @override
  String get enCokOkunan10Hikaye => 'Top 10 mest læste historier';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Magi, eventyr, skole og fordybende universer';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Højt vurderede, skjulte perler, der venter på at blive opdaget';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Administrer din kontosikkerhed og brugerpræferencer.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Tjen på dine værker, opgrader din forfatterstatus og deltag i begivenheder.';

  @override
  String get toplulukEtkinlikler => 'Fællesskab og begivenheder';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Platformregler, vilkår for brug og privatlivspolitikker.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Få adgang til systemstyring, moderation, økonomi og fremvisningsværktøjer.';

  @override
  String get kutuphane => 'Bibliotek';

  @override
  String get romanVeyaOykuKurgusuOlusturun =>
      'Skab en roman eller historiefiktion';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Denne kanal er til advarsler i appen.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Sender emoji-notifikationer baseret på enhedssprog.';

  @override
  String get addPeopleToRoom => 'Føj personer til rummet';

  @override
  String get searchMembers1 => 'Søg medlemmer';

  @override
  String get noAccessibleMembersFound => 'Ingen tilgængelige medlemmer fundet.';

  @override
  String get roomName => 'Værelsesnavn';

  @override
  String get categoryName => 'Kategorinavn';

  @override
  String get voiceRoomFree => 'Voice Room (gratis)';

  @override
  String get imageUrlOptional => 'Billed-URL (valgfrit)';

  @override
  String get perdePitch => 'Pitch';

  @override
  String get syncStats => 'Synkroniser statistik';

  @override
  String get shareToChannel => 'Del til kanal';

  @override
  String commentCountYorum(int count) {
    return '$count Kommentarer';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories historier • $stories følgere';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Skabt med Codex';
  }

  @override
  String priceCoinAy(String price) {
    return '$price Mønter/måned';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes min';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Ord';
  }

  @override
  String durumStatus(String status) {
    return 'STATUS: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'LOGO STØRRELSE: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'DATO: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Indtast et tag, og tryk på Enter';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Indtast et tegnnavn, og tryk på Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Eksklusive serier du kun kan læse på Codex';

  @override
  String codexWrappedYear(String year) {
    return 'Codex indpakket $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 Codex indpakket $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'Markør $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'Jeg er $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ System repareret: $result';
  }

  @override
  String get varsayilan => 'STANDARD';

  @override
  String get ornBolum4tenDiyalog =>
      'F.eks. En uforglemmelig dialog fra kapitel 4...';

  @override
  String get profilFotografiSubtitle =>
      'Cirkulær avatar, der vises i dine historier og kommentarer.';

  @override
  String get kapakFotografiSubtitle =>
      'Bred visuel til at blive vist øverst på din profil. Anbefalet: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName gav dig kapitlet \"$senderName\"!';
  }

  @override
  String get birOkur => 'En læser';

  @override
  String get codysStudyo => 'CODYS STUDIO';

  @override
  String get yeniCodysTeaserOlustur => 'Opret ny Codys teaser';

  @override
  String get codysYayinla => 'Udgiv Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla => 'Udgiv Cody\'s Teaser på Udforsk';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Historieforbindelse (valgfrit)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Link din Cody\'s teaser til en af dine offentliggjorte historier.';

  @override
  String get alintiTeaserMetni => '2. Citat & Teaser Tekst';

  @override
  String get yazarNotuAciklama => '3. Forfatternote/beskrivelse (valgfrit)';

  @override
  String get gorselDegradeTasarimi => '4. Visuelt & Gradient Design';

  @override
  String get bagimsizCodys => 'Uafhængige Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Du har ingen offentliggjorte historier. Du kan også udgive Cody\'s uafhængigt.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Du skal logge ind for at dele en Cody\'s.';

  @override
  String get codysBasariylaYayinlandi => 'Cody er udgivet med succes! 🎉';

  @override
  String get codysOlusturCodex => 'Opret Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Er du sikker på, at du vil slette node \"$title\"?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" slettet.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Læs denne fantastiske interaktive historie på Codex-appen: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Skriv en kort beskrivelse for at fange læserne. Dette er udstillingsteksten til din historie...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Adgangskoden kunne ikke oprettes: $error';
  }

  @override
  String get buradanBaslaUst => '1. START HER';

  @override
  String get hikayeSonuUst => 'HISTORIE SLUT';

  @override
  String get kararNoktasiUst => 'BESLUTNINGSPUNKT';

  @override
  String get son => 'Slut';

  @override
  String get eksik => 'Mangler';

  @override
  String get baslikZorunlu => 'TITEL *';

  @override
  String get kategoriZorunlu => 'KATEGORI *';

  @override
  String get dilZorunlu => 'SPROG *';

  @override
  String get hedefKitle => 'MÅL PUBLIKUM';

  @override
  String get kapakResmiUst => 'FORSIDEBILLEDE';

  @override
  String get orijinal => 'Original';

  @override
  String get isimsizHikaye => 'Unavngivet historie';

  @override
  String get azOnce => 'Lige nu';

  @override
  String get begen => 'Ligesom';

  @override
  String get yorum => 'Kommentar';

  @override
  String get hediye => 'Gave';

  @override
  String get geri => 'Tilbage';

  @override
  String get yetiskin => 'Moden';

  @override
  String get karakterler => 'Karakterer';

  @override
  String get evet => 'Ja';

  @override
  String get hayir => 'Nej';

  @override
  String get genel => 'Generelt';

  @override
  String get detaylar => 'Detaljer';

  @override
  String get ayarlar => 'Indstillinger';

  @override
  String get yeniHikayeOlustur => 'Opret ny historie';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Definer de grundlæggende oplysninger i din historie';

  @override
  String get anonim => 'Anonym';

  @override
  String get bolumlerUpper => 'KAPITLER';

  @override
  String get yazarUpper => 'FORFATTER';

  @override
  String get yorumlarUpper => 'KOMMENTARER';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'INTERAKTIV';

  @override
  String get goruntulenmeStat => 'Visninger';

  @override
  String get begeniStat => 'Synes godt om';

  @override
  String get yorumStat => 'Kommentarer';

  @override
  String get kelimeStat => 'Ord';

  @override
  String get okumaStat => 'Læsetid';

  @override
  String get yayinTarihiLabel => 'Udgivet dato';

  @override
  String get durumLabel => 'Status';

  @override
  String get dilLabel => 'Sprog';

  @override
  String get telifLabel => 'Copyright';

  @override
  String get hedefKitleLabel => 'Målgruppe';

  @override
  String get kelimeSuffix => 'ord';

  @override
  String get dakikaSuffix => 'min';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return 'Kapitel $number';
  }

  @override
  String get badgeOriginal => 'ORIGINAL';

  @override
  String get readsCountSuffix => 'Læser';

  @override
  String get likesCountSuffix => 'Synes godt om';

  @override
  String get collectionNightReadsTitle => 'Natlæsning';

  @override
  String get collectionNightReadsSubtitle =>
      'Fordybende mystik og thrillerhistorier før søvn';

  @override
  String get collectionEpicWorldsTitle => 'Episke verdener';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Magiske kongeriger, drager og legendariske rejser';

  @override
  String get collectionHeartbeatTitle => 'Hjerteslag';

  @override
  String get collectionHeartbeatSubtitle =>
      'Lidenskabelige romancer, uforglemmelige møder og intense følelser';

  @override
  String get tagTrailers => '🎬 Trailere';

  @override
  String get tagAudio => '🎙️ Lyd';

  @override
  String get tagNewDiscoveries => '✨ Nye opdagelser';

  @override
  String get startCodysFeed => 'Start Cody\'s Feed';

  @override
  String get firstChapter => 'Kapitel 1';

  @override
  String get untitledBook => 'Uden titel bog';

  @override
  String get tagGlobal => 'Globalt';

  @override
  String get enYeni => 'Nyeste';

  @override
  String get sonuc => 'Resultater';

  @override
  String get aboutUs => 'Om os';

  @override
  String get rules => 'Fællesskabsregler';

  @override
  String get contact => 'Kontakt & Support';

  @override
  String get legalNotice => 'Juridisk meddelelse';

  @override
  String get aboutUsTitle => 'Om Codex';

  @override
  String get aboutUsContent =>
      'VELKOMMEN TIL CODEX - FREMTIDEN FOR DIGITAL FORTÆLLING\n\n1. HVEM ER VI\nCodex er en næste generations interaktiv historielæsning og kreativ skrivningsplatform designet til læsere og forfattere over hele verden. Vi blander fordybende visuelt design, branchebaseret narrativ valgmekanik, communitydiskussioner og skaberindtægtsgenerering til en problemfri oplevelse på tværs af platforme, der er tilgængelig på web, iOS og Android.\n\n2. INTERAKTIV LÆSEOPLEVELSE\n- Læservalg: Form historien ved vigtige knudepunkter, og udforsk alternative slutninger.\n- Korte citater fra Cody: Oplev fængslende historieøjeblikke, citater og teasere lavet med tilpassede gradientkort.\n- Lyd og fortælling: Lyt til historier med rig fortællingslyd og fordybende afspilning af lydspor.\n- Live-diskussioner og in-line-kommentarer: Få forbindelse til andre læsere lige inde i kapitelafsnit.\n\n3. TIL FORSKRIVERE & SKABERE\n- Skaberindtægtsgenerering: Tjen indtægter fra dine historier gennem premium kapitellåse, læsertips og eksklusive forfatterabonnementer.\n- Creator Studio: Udkast til historier, administrer karakterark, sæt grenknuder, spor analyser og tilpas priser for kapiteloplåsning.\n- Verificerede forfatteremblemer: Opbyg omdømme, få synlighed på populære reklametavler, og træk indtjening direkte til din bankkonto.\n\n4. GLOBAL TILGÆNGELIGHED\nCodex er lokaliseret til 60 globale sprog med øjeblikkelig oversættelse og responsivt webdesign, der styrker historiefortællere og læsere på tværs af alle kontinenter.\n\nMission: At give enhver stemme mulighed for at fortælle deres historie og give læserne grænseløse fordybende verdener.';

  @override
  String get communityRulesTitle =>
      'Fællesskabsretningslinjer og indholdsregler';

  @override
  String get communityRulesContent =>
      'CODEX FÆLLESSKABETS RETNINGSLINJER OG INDHOLDSPOLITIKKER\nSidst opdateret: 2026\n\n1. RESPEKT OG SIKKERHED\nCodex er et indbydende fællesskab for kreative udtryk. Vi opretholder nultolerance over for:\n- Chikane, mobning, trusler eller hadefulde ytringer rettet mod race, etnicitet, religion, handicap, køn eller seksuel orientering.\n- Doxxing, deling af private personlige oplysninger eller efterligning af andre individer eller skabere.\n\n2. IMMATERIELLE EJENDOM OG ORIGINAL ARBEJDE\n- Du beholder 100 % af dine intellektuelle ejendomsrettigheder til originale historier udgivet på Codex.\n- Plagiat, kopiering, oversættelse uden udtrykkelig tilladelse eller upload af ophavsretligt beskyttede værker er strengt forbudt.\n- Gentagen krænkelse af ophavsret resulterer i permanent kontosuspendering og fjernelse af indhold.\n\n3. MODENT & FØLSOMT INDHOLD\n- Historier, der indeholder modne temaer (vold, eksplicit romantik, psykologiske thrillere) skal mærkes korrekt med 18+ Mature-etiketten ved udgivelse.\n- Umærket eksplicit indhold eller indhold, der involverer skade på mindreårige, slettes permanent med det samme.\n\n4. RETTIG BRUG & FÆLLESSKABSADFØRSEL\n- Spam ikke kommentarsektioner, diskussionsforum eller læselister med salgsfremmende links eller irrelevant indhold.\n- Manipulation af læsemålinger, kunstig stemmeforøgelse eller botting-konti er strengt forbudt.';

  @override
  String get contactUsTitle => 'Kontakt & Hjælp Center';

  @override
  String get contactUsContent =>
      'BRUG FOR HJÆLP ELLER HAR DU SPØRGSMÅL? VI ER HER FOR DIG\n\n1. OFFICIEL SUPPORT-EMAIL\nFor teknisk assistance, kontoforespørgsler, spørgsmål om betaling/pung eller generel feedback:\n- E-mail: hello@codexstories.com\n- Typisk responstid: Inden for 24-48 arbejdstimer.\n\n2. STØTTE TIL FORFATTER OG VERIFIKATION\nHvis du er en forfatter, der ansøger om verificeret badgestatus, abonnementsindtægtspartnerskab eller kontraktforespørgsler:\n- Emnelinjepræfiks: [Forfattersupport] eller [Bekræftelsesanmodning]\n- Send til: hello@codexstories.com\n\n3. MEDDELELSER OM OPHAVSRET OG DMCA UDTAGELSE\nHvis du mener, at indhold på Codex krænker din ophavsret, bedes du angive:\n- Identifikation af det ophavsretligt beskyttede værk.\n- URL/link til det krænkende materiale.\n- Bevis for ejerskab og kontaktoplysninger.\n- Send til: hello@codexstories.com med emnet [DMCA Notice].\n\n4. SOCIALT & FÆLLESSKAB\nFølg vores officielle kanaler for platformopdateringer, skrivekonkurrencer og læseudfordringer.';

  @override
  String get legalDisclosureFullContent =>
      'JURIDISKE OPLYSNINGER, POLITIK FOR PENGE- OG ANSVARSFRASKRIVELSE\nSidst opdateret: 2026\n\n1. DIGITAL MØNTØKONOMI\n- Mønter købt i Codex er virtuelle varer i appen, der udelukkende bruges til at låse op for premiumkapitler, tipforfattere og få adgang til eksklusivt indhold.\n- Virtuelle mønter rummer ingen kontantækvivalenter og kan ikke refunderes eller overføres uden for platformen.\n\n2. FORSKRIFTENS OPTJÆNSTER & UDTAGNINGER\n- Verificerede forfattere, der tjener mønter gennem låste kapitler, abonnentkort og tips kan anmode om fiat-udbetalinger via Writer Wallet.\n- Udbetalingsanmodninger er underlagt minimumsudbetalingstærskler, standardbehandlingsbekræftelse og regionale skatteregler.\n\n3. PLATFORMGEBYR & DRIFTSOMKOSTNINGER\n- Codex beholder et standardplatformsgebyr til dækning af serverinfrastruktur, cloud-datalagring, betalingsprocessorkommissioner og løbende funktionsvedligeholdelse.\n\n4. ANSVARSFRASKRIVELSE\n- Alle brugergenererede historier, kommentarer og diskussioner repræsenterer udelukkende deres respektive forfatteres synspunkter.\n- Codex garanterer ikke, at tjenesten vil være uafbrudt eller fejlfri, men stræber efter maksimal pålidelighed og dataintegritet.';

  @override
  String get webGuestBannerText =>
      'Log venligst ind for at læse historier og kapitler om Codex.';

  @override
  String get storyPricingSettings => 'Indstillinger for historiepris';

  @override
  String get manageStory => 'Styre';

  @override
  String get notificationsSeoDesc => 'Codex-meddelelser og feedbackcenter.';

  @override
  String get notificationsSubtitle =>
      'Aktivitet på dine historier, læsning af interaktioner og meddelelser fra lokalsamfundet';

  @override
  String get markAllReadSuccess => 'Alle notifikationer er markeret som læst.';

  @override
  String get supportAndFeedback => 'Support & Feedback';

  @override
  String get noNotificationsYet => 'Ingen notifikationer endnu.';

  @override
  String get contactCodexTeam => 'Kontakt Codex Team';

  @override
  String get contactCodexTeamDesc =>
      'Del din feedback, funktionsideer eller tekniske problemer med os.';

  @override
  String get feedbackSentSuccess => 'Din feedback er blevet sendt. Tak!';

  @override
  String get loginToViewNotifications =>
      'Log ind for at se dine notifikationer';

  @override
  String get leaderboardSeoDesc =>
      'Codex Leaderboard: Toprangerende forfattere, populære værker og mest aktive læsere.';

  @override
  String get leaderboardSubtitle =>
      'Toprangerende forfattere, trendværker og mest aktive læsere på Codex';

  @override
  String get metricReads => 'Læser';

  @override
  String get liste => 'Liste';

  @override
  String get alinti => 'Citat';

  @override
  String get kategorilerVeKanallar => 'Kategorier og kanaler';

  @override
  String get tartismaBaslatAciklama =>
      'Del dine tanker med fællesskabet, stil spørgsmål eller diskuter teorier.';

  @override
  String get reklamKoduHtmlScript =>
      'Annoncekode (HTML / Script / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'for hurtigt at udgive';

  @override
  String get gundemdekiKonular => 'Populære emner';

  @override
  String get ilkTartismayiSenBaslat =>
      'Ingen emner er blevet åbnet her endnu. Vær den første til at starte en diskussion!';

  @override
  String get etiketEkleHint => 'Tilføj tags (f.eks. #fantasy, #characters)...';

  @override
  String get tartismaIcerigi => 'Diskussionsindhold';

  @override
  String get hikayeBagla => 'Vedhæft historie';

  @override
  String get reklamKoduHint =>
      'Indsæt din <script>...</script> eller <ins class=\'adsbygoogle\'>...</ins> kode her';

  @override
  String get inceleDetay => 'Udforsk';

  @override
  String get sohbetlerdeAra => 'Søg i chats...';

  @override
  String get bannerBaslik => 'Banner titel';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Aktiverer native- og scriptannonceplaceringer på tværs af webstedet.';

  @override
  String get saatOnce => 'timer siden';

  @override
  String get lutfenBirBaslikGirin => 'Indtast venligst en titel';

  @override
  String get sponsorlu => 'Sponsoreret';

  @override
  String get sponsorluIcerik => 'Sponsoreret indhold';

  @override
  String get gorsel => 'Billede';

  @override
  String get kanallardaAra => 'Søg i kanaler...';

  @override
  String get sen => 'Dig';

  @override
  String get tartismaBasariylaOlusturuldu => 'Diskussion blev offentliggjort!';

  @override
  String get oku => 'Læs';

  @override
  String get tartismaIcerikHint => 'Hvad er dine tanker? Skriv detaljer her...';

  @override
  String get hikayeSec => 'Vælg en historie';

  @override
  String get tartismaBasligiHint =>
      'Skriv en overbevisende titel, der opsummerer hovedemnet...';

  @override
  String get sponsorluIcerikAciklama =>
      'Kurerede anbefalinger og udgivermeddelelser til vores fællesskab.';

  @override
  String get baglantiPanoyaKopyalandi => 'Link kopieret til udklipsholder!';

  @override
  String get haftaninYazarlari => 'Ugens forfattere';

  @override
  String get egik => 'Kursiv';

  @override
  String get birHataOlustu => 'Der opstod en fejl';

  @override
  String get teoriVeInceleme => 'Teori & gennemgang';

  @override
  String get yenile => 'Opdater';

  @override
  String get gorselEkle => 'Tilføj billede';

  @override
  String get ayarlarBasariylaKaydedildi => 'Indstillinger blev gemt!';

  @override
  String get lutfenBirIcerikGirin => 'Indtast venligst diskussionsindhold';

  @override
  String get yazarlarYukleniyor => 'Indlæser forfattere...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Brugerdefinerede indstillinger for sponsor/kampagnebanner';

  @override
  String get sonucBulunamadi => 'Ingen resultater fundet';

  @override
  String get ornekBannerAciklama => 'f.eks.: Oplev vores nye fantasy-serie nu!';

  @override
  String get yeniBirTartismaBaslat => 'Start en ny diskussion';

  @override
  String get iptal => 'Annuller';

  @override
  String get dakikaOnce => 'minutter siden';

  @override
  String get mesajlar => 'Beskeder';

  @override
  String get toplulukKurallariKisa =>
      'Brug et respektfuldt sprog, advar om spoilere og respekter ophavsretten.';

  @override
  String get ornekBannerBaslik => 'f.eks.: Ugens udvalgte bog';

  @override
  String get birKanalSecin => 'Vælg en kanal';

  @override
  String get reklamAyarlariniKaydet => 'Gem annonceindstillinger';

  @override
  String get bannerHedefBaglanti => 'Bannermållink (URL)';

  @override
  String get kanallar => 'Kanaler';

  @override
  String get reklamlariEtkinlestir => 'Aktiver annoncer';

  @override
  String get tartismaBasligi => 'Diskussionens titel';

  @override
  String get kalin => 'Fed';

  @override
  String get hikayeAraHint => 'Søg historietitel eller forfatter...';

  @override
  String get bagliHikaye => 'Vedhæftet historie';

  @override
  String get yeniBirSohbetBaslatin =>
      'Søg eller brug knappen Ny besked til at begynde at chatte med en læser eller forfatter.';

  @override
  String get tartismayiYayinla => 'Udgiv diskussion';

  @override
  String get profil => 'Profil';

  @override
  String get yazarlikTavsiyesi => 'Skriveråd';

  @override
  String get kod => 'Kode';

  @override
  String get reklamYonetimi => 'Ad Management';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Del dine tanker, teorier eller spørgsmål med fællesskabet...';

  @override
  String get reklamYonetimiAciklama =>
      'Konfigurer annonce- og sponsorpladser på tværs af webstedet.';

  @override
  String get toplulukKurallari => 'Fællesskabsretningslinjer';

  @override
  String get hikayeHakkinda => 'Om historien';

  @override
  String get bannerAciklama => 'Bannerbeskrivelse';

  @override
  String get bannerGorselUrl => 'Bannerbillede URL';

  @override
  String get direktMesajlar => 'Direkte beskeder';

  @override
  String get kesfet => 'Udforsk';

  @override
  String get birSohbetSecin => 'Vælg en chat';

  @override
  String get pulseSixtyLanguagesLiterature => 'Litteratur på 60 sprog';

  @override
  String get pulseAudioStoriesAndNarration => 'Lydhistorier og fortælling';

  @override
  String get pulseInteractiveAndCoAuthored => 'Interaktivt og flere forfattere';

  @override
  String get pulseWriterAndReaderClubs => 'Forfatter- og læseklubber';

  @override
  String get appleSignInAdminTitle => 'Log ind med Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Vis eller skjul muligheden Log ind med Apple for web- og mobilbrugere.';

  @override
  String get secureAuthNote =>
      'Sikker og krypteret login • Dit privatliv er beskyttet';

  @override
  String get kitapKulubu => 'Bogklub';

  @override
  String get yazarlikTavsiyeleri => 'Skriveråd';

  @override
  String get karakterAnalizi => 'Karakteranalyse';

  @override
  String get evrenTasarimi => 'Verdensopbygning';

  @override
  String get sesliHikayeler => 'Lydhistorier';

  @override
  String get codexUyesi => 'Codex-medlem';

  @override
  String get tartisma => 'Diskussion';

  @override
  String get tumAkis => 'Alle feeds';

  @override
  String get populerVeTrend => 'Populært & Trending';

  @override
  String get benimBasliklarim => 'Mine emner';

  @override
  String get okur => 'Læser';

  @override
  String get anladim => 'GOT IT';

  @override
  String get baglantiyiKopyala => 'Copy Link';

  @override
  String get tartisBaglantiKopyalandi => 'Discussion link copied to clipboard!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Are you sure you want to delete this comment?';

  @override
  String get yorumuSil => 'Delete Comment';

  @override
  String get userProfileNotFoundDesc =>
      'The user profile you are looking for does not exist or has been deleted.';

  @override
  String get accountDeleted => 'Account Deleted';

  @override
  String get accountDeletedDesc =>
      'This user has deleted their account or the account is no longer active.';

  @override
  String get yazaraAboneOl => 'Subscribe to Author';

  @override
  String get jetonPaketleri => 'Coin Packages';

  @override
  String get codyBaglantisiKopyalandi => 'Cody\'s link copied to clipboard!';

  @override
  String get seckinIcerik => 'Premium Content';

  @override
  String get yazarProfilineGit => 'GO TO PROFILE';

  @override
  String get kayitliKitaplar => 'Saved Stories';

  @override
  String get kutuphanemdeAraHint => 'Search in library (title, author)...';

  @override
  String get sonEklenenler => 'Recently Added';

  @override
  String get sonOkunanlar => 'Recently Read';

  @override
  String get dilVeBolge => 'Language & Region';

  @override
  String get gorselIipucu => 'Image Tip';

  @override
  String get galeriyiAc => 'Open Gallery';

  @override
  String get versiyon => 'Version';

  @override
  String get bugunKatildin => 'Joined today';

  @override
  String get bugunKatildi => 'Joined today';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'You have no subscriptions yet.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'You can subscribe to your favorite writers to support them.';

  @override
  String get toplamAbonelik => 'Total Subscriptions';

  @override
  String get sizeOzelAvantajlar => 'Your Exclusive Benefits:';

  @override
  String get bolumOkundu => 'ch. read';

  @override
  String get kararSorusu => 'Decision Question';

  @override
  String get kararSorusuOrnek => 'e.g. Should Sarah open the door?';

  @override
  String get henuzAbonenizBulunmuyor => 'You have no subscribers yet.';

  @override
  String get satinAlAction => 'BUY';

  @override
  String get tumunuSatinAl => 'Buy All Chapters';

  @override
  String get tumBolumleriTekSeferdeAc => 'Unlock all chapters at once';

  @override
  String get tumBolumlerAcildi => 'All chapters unlocked! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'Pricing updated successfully! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Set custom chapter and bulk unlock pricing';

  @override
  String get yetersizBakiyeHata => 'Insufficient balance or an error occurred.';

  @override
  String get readAction => 'Read';

  @override
  String get inceleAction => 'View';

  @override
  String get yeniListeOlustur => 'Create New List';

  @override
  String get koleksiyonOlusturuldu => 'Collection created!';

  @override
  String get listeyiSil => 'Delete List';

  @override
  String get listeSilindi => 'List deleted.';

  @override
  String get inLibrary => 'In Library';

  @override
  String get addToLibrary => 'Add to Library';

  @override
  String get harikaExclamation => 'Awesome!';

  @override
  String get abonelereSunulanAvantajlar => 'Benefits for Subscribers:';

  @override
  String get toplamAbone => 'Total Subscribers';

  @override
  String get communityNewsHeadline => 'Fællesskabspuls';

  @override
  String get communityLiveBadge => 'LIVE';

  @override
  String communityUserJoined(String name) {
    return '$name har tilsluttet sig Codex! Velkommen! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name har udgivet sin første bog: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name har delt en ny historie: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» trender lige nu! 🔥';
  }

  @override
  String get communityJustNow => 'Lige nu';

  @override
  String get communityViewAction => 'Vis';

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
  String get exploreSubtitle => 'Opdag historier, universer og forfattere';

  @override
  String get popularGenres => 'Populære genrer';

  @override
  String get genresCountSuffix => 'Genrer';

  @override
  String get curatedBadge => 'Udvalgt';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'TRENDING';

  @override
  String get storyCountUnit => 'værker';

  @override
  String get codexOriginalBadge => 'CODEX ORIGINAL';

  @override
  String get newReleases => 'Nye udgivelser';

  @override
  String get popularAuthors => 'Populære forfattere';

  @override
  String get anonymousUser => 'Anonym';

  @override
  String get newBadge => 'NY';

  @override
  String get chapterDecisionPoll => 'AFSLUTTENDE BESLUTNINGSAFSTEMNING';

  @override
  String get pollClosed => 'Afsluttet';

  @override
  String pollSubtitleDesc(int count) {
    return 'Forfatteren kan forme næste kapitel efter den mest stemte mulighed • $count stemmer';
  }

  @override
  String pollVoteCount(int count) {
    return '$count stemmer';
  }

  @override
  String get endOfChapterPollTitle =>
      'Beslutnings- / forudsigelsesafstemning i kapitelslutning';

  @override
  String get addEndOfChapterPoll => 'Tilføj afstemning ved kapitelslut';

  @override
  String get endOfChapterPollDesc =>
      'Læserne kan stemme om historiens valg ved slutningen af kapitlet.';

  @override
  String get updateChapterAndPollDesc =>
      'Opdater ændringer og afstemningsindstillinger.';

  @override
  String get pollBadge => 'Afstemning';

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
