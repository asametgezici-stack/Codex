// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovenian (`sl`).
class AppLocalizationsSl extends AppLocalizations {
  AppLocalizationsSl([String locale = 'sl']) : super(locale);

  @override
  String get appName => 'Codex';

  @override
  String get codyTitle => 'pri Codyju';

  @override
  String get codySubtitle => 'Poiščite nove zgodbe z vlečenjem';

  @override
  String get publish => 'Objavi';

  @override
  String get selectStoryOptional => '1. Izberite zgodbo (neobvezno)';

  @override
  String get noStoryNeeded => 'Ni vam treba svoje objave povezati z zgodbo.';

  @override
  String get independentPost => 'Neodvisna pošta';

  @override
  String get selectColor => 'Izberite Barva';

  @override
  String get sendMessage => 'Pošlji kot sporočilo';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nV aplikaciji Codex sem odkril tega odličnega Codyja! ✨\nPrenesite zdaj: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Ustvari Codyja';

  @override
  String get livePreview => 'PREDOGLED V ŽIVO';

  @override
  String get quoteHint => 'Tukaj napišite osupljiv citat ...';

  @override
  String get gradientPresets => 'Prednastavitve preliva';

  @override
  String get codySuccess => 'Cody je uspešno dodan! 🎉';

  @override
  String get codyEmpty => 'Brez Codyjev še.';

  @override
  String get saved => 'Shranjeno';

  @override
  String get savedTeasersSubtitle => 'Vaše shranjene objave';

  @override
  String get noSavedTeasers => 'Shranili niste še nobene objave.';

  @override
  String get readingList => 'BRALNI SEZNAM';

  @override
  String get premiumMembership => 'Premium članstvo';

  @override
  String get premiumBenefit => 'Neomejeno branje in pisanje';

  @override
  String get readingHistory => 'Zgodovina branja';

  @override
  String get coinStore => 'Trgovina s kovanci';

  @override
  String get dayMode => 'Dnevni način';

  @override
  String get nightMode => 'Nočni način';

  @override
  String get helpSupport => 'Pomoč in podpora';

  @override
  String get shareApp => 'Deli aplikacijo';

  @override
  String get viewProfile => 'Ogled profila';

  @override
  String get shareAppText =>
      'Codex - platforma za branje in pisanje zgodb\n\nOdkrijte na tisoče zgodb, napišite svojo!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Odkrij';

  @override
  String get noDiscoverContent => 'Ni še vsebine za odkrivanje.';

  @override
  String sharedTeaser(String title) {
    return 'Delil Codyja: $title';
  }

  @override
  String sentTo(String name) {
    return 'Poslano na $name';
  }

  @override
  String get sendToFriend => 'Pošlji prijatelju';

  @override
  String get searchFriend => 'Iskanje prijateljev ...';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Prekliči';

  @override
  String get delete => 'Izbriši';

  @override
  String error(String errorMessage) {
    return 'Napaka: $errorMessage';
  }

  @override
  String get loading => 'Nalaganje...';

  @override
  String get trendingStories => 'Priljubljene zgodbe 🔥';

  @override
  String get bestOfWeek => 'Najboljše v tednu';

  @override
  String get bestOfWeekDesc => 'Najbolj brano ta teden';

  @override
  String get hiddenGems => 'Skriti dragulji';

  @override
  String get hiddenGemsDesc => 'Čakanje na odkritje';

  @override
  String get shortAndSweet => 'Kratko in sladko';

  @override
  String get shortAndSweetDesc => 'Zgodbe, ki jih lahko dokončate v eni seji';

  @override
  String get featuredCollections => 'Predstavljene zbirke';

  @override
  String get freshAuthors => 'SVEŽI AVTORJI 🌟';

  @override
  String get waitingToBeDiscovered => 'ČAKAJO, DA VAS ODKRIJEJO 💎';

  @override
  String get whatsYourMood => 'Kakšno je vaše razpoloženje?';

  @override
  String get moodSad => 'žalostno';

  @override
  String get moodExciting => 'Razburljivo';

  @override
  String get moodRomantic => 'Romantično';

  @override
  String get moodScary => 'Strašljivo';

  @override
  String get moodRelaxing => 'Sproščujoče';

  @override
  String get moodMysterious => 'Skrivnostno';

  @override
  String get moodFunny => 'Smešno';

  @override
  String get processing => 'Obdelava ...';

  @override
  String get save => 'Shrani';

  @override
  String get update => 'posodobitev';

  @override
  String get add => 'Dodaj';

  @override
  String get close => 'Zapri';

  @override
  String get send => 'Pošlji';

  @override
  String get share => 'Delite';

  @override
  String get message => 'Sporočilo';

  @override
  String get linkCopied => 'Povezava je bila kopirana v odložišče';

  @override
  String get edit => 'Uredi';

  @override
  String get remove => 'Odstrani';

  @override
  String get unknown => 'Neznano';

  @override
  String get status => 'Stanje';

  @override
  String get reject => 'Zavrni';

  @override
  String get pay => 'plačaj';

  @override
  String get price => 'Cena';

  @override
  String get yes => 'ja';

  @override
  String get no => 'št';

  @override
  String get all => 'Vse';

  @override
  String loginFailed(String error) {
    return 'Prijava ni uspela: $error';
  }

  @override
  String generalError(String message) {
    return 'Splošna napaka: $message';
  }

  @override
  String get googleUser => 'Googlov uporabnik';

  @override
  String get defaultBioReader => 'Pozdravljeni, sem nova bralka!';

  @override
  String get defaultBioWriter => 'Pozdravljeni, sem novi pisatelj!';

  @override
  String get fillAllFields => 'Prosimo izpolnite vsa polja.';

  @override
  String get ageRestrictionError =>
      'Za uporabo te aplikacije morate biti stari vsaj 13 let.';

  @override
  String get unknownError => 'Prišlo je do napake, poskusite znova.';

  @override
  String get login => 'Prijava';

  @override
  String get signup => 'Prijavite se';

  @override
  String get email => 'E-pošta';

  @override
  String get invalidEmail => 'Vnesli ste neveljaven e-poštni naslov.';

  @override
  String get username => 'Uporabniško ime';

  @override
  String get usernameHint => 'Primer: knjižni molj';

  @override
  String get usernameLengthError => 'Vsaj 4 znaki.';

  @override
  String get usernameSpaceError => 'Ne sme vsebovati presledkov.';

  @override
  String get password => 'Geslo';

  @override
  String get passwordLengthError => 'Vsaj 6 znakov.';

  @override
  String get gender => 'Spol';

  @override
  String get female => 'ženska';

  @override
  String get male => 'moški';

  @override
  String get preferNotToSay => 'Raje ne povej';

  @override
  String get birthDate => 'Rojstni datum';

  @override
  String get select => 'Izberite';

  @override
  String get or => 'oz';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Nimate računa? Prijavite se';

  @override
  String get haveAccountLogin => 'Že imate račun? Prijava';

  @override
  String get oneLastStep => 'Še zadnji korak! 🎉';

  @override
  String get completeInfoToContinue =>
      'Za nadaljevanje izpolnite svoje podatke.';

  @override
  String get chooseUsername => 'Izberite uporabniško ime';

  @override
  String get completeRegistration => 'Popolna registracija';

  @override
  String get loginNeededTitle => 'Prijava je obvezna';

  @override
  String get loginNeededSubtitle =>
      'Za izvedbo tega dejanja se morate prijaviti.';

  @override
  String get signInWithGoogle => 'Prijavite se z Googlom';

  @override
  String get signInWithApple => 'Prijavite se z Appleom';

  @override
  String get otherLoginOptions => 'Druge možnosti prijave';

  @override
  String get writerPortal => 'PISATELJSKI PORTAL';

  @override
  String get continuingStories => 'V POTEKU';

  @override
  String get completedStories => 'DOKONČANO';

  @override
  String get saving => 'SHRANJEVANJE ...';

  @override
  String get storyPublished => 'ZGODBA JE OBJAVLJENA!';

  @override
  String get draftCreated => 'OSNUTEK USTVARJEN!';

  @override
  String get writeNewStory => 'NAPIŠI NOVO ZGODBO';

  @override
  String get noCompletedStories => 'Nimate še nobene dokončane zgodbe.';

  @override
  String get noStoriesYet => 'Nimate še nobene zgodbe.';

  @override
  String get untitled => 'BREZ NAMENA';

  @override
  String get draft => 'OSNUTEK';

  @override
  String get createNewStory => 'USTVARITE NOVO ZGODBO';

  @override
  String get create => 'USTVARJANJE';

  @override
  String get selectCover => 'IZBERI NASLOV';

  @override
  String get storyTitleLabel => 'NASLOV ZGODBE';

  @override
  String get categoriesLabel => 'KATEGORIJE (IZBERITE SAMO 1)';

  @override
  String get selectCategory => 'IZBERI KATEGORIJO';

  @override
  String get selectCategorySingle => 'IZBERI KATEGORIJO (SAMO 1)';

  @override
  String get heroes => 'JUNAKI';

  @override
  String get addCharacterName => 'DODAJ IME LIKA';

  @override
  String get targetAudience => 'CILJNO OBČINSTVO';

  @override
  String get adultLabel => 'ODRASLI (18+)';

  @override
  String get descriptionIntro => 'OPIS / UVOD';

  @override
  String get writeIntroWithAI => 'Napišite uvod z AI';

  @override
  String get summaryHint =>
      'Napišite uvod ali povzetek, ki pritegne bralce ...';

  @override
  String get addTagHint => 'Dodaj oznako (pritisnite Enter)';

  @override
  String get copyrights => 'AVTORSKE PRAVICE';

  @override
  String get copyrightType => 'AVTORSKA VRSTA';

  @override
  String get allRightsReserved => 'Vse pravice pridržane';

  @override
  String get allRightsReservedDesc =>
      'Avtor ima vse pravice do tega dela. Nobenega dela ni dovoljeno reproducirati brez dovoljenja.';

  @override
  String get publicDomain => 'Javna domena';

  @override
  String get publicDomainDesc =>
      'To delo je brez omejitev avtorskih pravic. Vsakdo ga lahko uporablja, spreminja in distribuira.';

  @override
  String get creativeCommonsAttribution =>
      'Creative Commons (priznanje avtorstva)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Drugi lahko delijo in prilagodijo to delo, če navedejo ustrezno priznanje avtorju.';

  @override
  String get creativeCommonsNonCommercial => 'Creative Commons (nekomercialno)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Drugi lahko delijo in prilagodijo to delo samo za nekomercialne namene, s kreditom.';

  @override
  String get copyrightAccept =>
      'Prebral sem pravila o avtorskih pravicah in se strinjam, da je moja zgodba izvirna.';

  @override
  String get aiRequirementWarning =>
      'Vnesite naslov, kategorijo in vsaj en znak za AI.';

  @override
  String get aiGenerating => 'AI piše uvod v zgodbo ... 🤖';

  @override
  String get introCreated => 'Uvod ustvarjen! ✨';

  @override
  String get aiNoResponse => 'AI se ni mogel odzvati.';

  @override
  String get draftManagement => 'VODENJE OSNUTEK';

  @override
  String get published => 'OBJAVLJENO';

  @override
  String get completed => 'DOKONČANO';

  @override
  String get storyCompletedMsg =>
      'Zgodba bo označena kot KONČANA.\nTo kaže, da je zgodba končana in da ne bo novih poglavij.\n\nZgodba se bo premaknila na zavihek »Dokončano«.';

  @override
  String get storyContinuingMsg =>
      'Zgodba bo označena kot V TEKU in premaknjena na zavihek »V teku«.';

  @override
  String get completeStoryQuestion => 'Celotna zgodba?';

  @override
  String get continueStoryQuestion => 'Nadaljevanje zgodbe?';

  @override
  String get storyCompletedSuccess => 'Zgodba končana! 🎉';

  @override
  String get storyReactivated => 'Zgodba ponovno aktivirana.';

  @override
  String get editStoryDetails => 'Uredi podrobnosti zgodbe';

  @override
  String get isStoryPaidQuestion => 'Bo ta zgodba plačana?';

  @override
  String get publishing => 'Objava ...';

  @override
  String get storyPublishedSuccess => 'Zgodba objavljena!';

  @override
  String get chapterUpdated => 'Poglavje posodobljeno!';

  @override
  String get chapterAdded => 'Dodano poglavje';

  @override
  String get wordCountBonus => '🌟 1000+ besed! Zaslužene točke.';

  @override
  String get chapterDeleted => 'Poglavje izbrisano.';

  @override
  String get deleteStoryQuestion => 'IZBRISATI ZGODBO?';

  @override
  String get deleteStoryWarning =>
      'Tega dejanja ni mogoče razveljaviti.\n\n- Zgodba bo izbrisana iz baze podatkov.\n- Vsa poglavja bodo izbrisana.\n- Odstranjeno bo iz knjižnic bralcev.\n\nSte prepričani?';

  @override
  String get yesDelete => 'Da, Izbriši';

  @override
  String get generalStats => 'SPLOŠNA STATISTIKA';

  @override
  String get totalWords => 'SKUPAJ BESEDE';

  @override
  String get totalComments => 'SKUPAJ KOMENTARJEV';

  @override
  String get totalLikes => 'SKUPAJ VŠEČKI';

  @override
  String get readDuration => 'PREBERI TRAJANJE';

  @override
  String get chapterInteractionAnalysis => 'POGLAVJE ANALIZA INTERAKCIJ';

  @override
  String get mostRatedChapter => 'NAJBOLJ OCENJENO POGLAVJE';

  @override
  String get mostCommentedChapter => 'NAJBOLJ KOMENTIRANO POGLAVJE';

  @override
  String get scopeAnalysis => 'ANALIZA OBSEGA';

  @override
  String get longestChapter => 'NAJDALJŠE POGLAVJE';

  @override
  String get shortestChapter => 'NAJKRAJŠE POGLAVJE';

  @override
  String get noData => 'Ni podatkov';

  @override
  String get noChaptersAdded => 'DODANO ŠE NOBENO POGLAVJE.';

  @override
  String get scheduled => 'NAČRTOVANO';

  @override
  String get publishToAddChapters =>
      'NAJPREJ OBJAVI ZGODBO, DA SI DODAL POGLAVJA.';

  @override
  String get writeNewChapter => 'NAPIŠI NOVO POGLAVJE';

  @override
  String get untitledChapter => 'Poglavje brez naslova';

  @override
  String get editorLoadError => 'Napaka pri nalaganju urejevalnika';

  @override
  String get chapterUpper => 'POGLAVJE';

  @override
  String get aiWriterAssistant => '✨ AI Writer Assistant';

  @override
  String get continueStory => 'Nadaljuj zgodbo';

  @override
  String get aiContinueDesc => 'Analizira prejšnja poglavja in nadaljuje.';

  @override
  String get createDraftScene => 'Ustvari osnutek/sceno';

  @override
  String get aiDraftDesc => 'Podajte temo in like, ustvarite sceno.';

  @override
  String get fixGrammar => 'Popravite slovnico in tok';

  @override
  String get aiFixDesc => 'Ureja trenutno besedilo.';

  @override
  String get sceneCreator => 'Scene Creator';

  @override
  String get sceneTopic => 'Scena Tema / dogodek';

  @override
  String get sceneTopicHint => 'Primer: Ahmed najde staro skrinjo ...';

  @override
  String get sceneCharacters => 'Liki v sceni';

  @override
  String get sceneCharactersHint => 'Primer: Ahmed, Ayse ...';

  @override
  String get aiReadingHistory =>
      'Branje preteklih poglavij in nadaljevanje ... 📖';

  @override
  String get storyContinued => 'Zgodba se nadaljuje! ✨';

  @override
  String get turkish => 'turško';

  @override
  String get english => 'angleščina';

  @override
  String get russian => 'ruski';

  @override
  String get german => 'nemški';

  @override
  String get french => 'francosko';

  @override
  String get spanish => 'španščina';

  @override
  String get italian => 'Italijanski';

  @override
  String get aiThinking => 'AI razmišlja ... 🤖';

  @override
  String get added => 'Dodano';

  @override
  String get aiResults => 'Rezultati AI';

  @override
  String get publishingOptions => 'Možnosti objave';

  @override
  String get publishNow => 'Objavi zdaj';

  @override
  String get publishNowDesc => 'Poglavje postane takoj vidno.';

  @override
  String get schedulePublish => 'Objava urnika';

  @override
  String get schedulePublishDesc => 'Pomaknite se, da izberete datum in uro.';

  @override
  String get selectDate => 'Izberite Datum';

  @override
  String get deleteChapter => 'Izbriši poglavje';

  @override
  String get deleteChapterConfirm =>
      'Ali ste prepričani, da želite izbrisati to poglavje?';

  @override
  String get draftSaved => 'Osnutek shranjen.';

  @override
  String get editChapter => 'Uredi poglavje';

  @override
  String get newChapter => 'Novo poglavje';

  @override
  String get chapterTitleLabel => 'Naslov poglavja';

  @override
  String wordCount(int count) {
    return '$count Besede';
  }

  @override
  String get attention => 'POZOR!';

  @override
  String get seederWarning =>
      'To bo v podatkovno bazo dodalo 50 uporabnikov in na stotine zgodb. Nadaljevati?';

  @override
  String get seederSuccess => 'Testni podatki so uspešno ustvarjeni!';

  @override
  String get fixingData => 'Popravljanje podatkov ... Počakajte.';

  @override
  String get dataFixed => 'Podatki uspešno popravljeni! Zdaj lahko iščete.';

  @override
  String get logoUpdated => 'LOGO POSODOBLJEN!';

  @override
  String get logoReset => 'PONASTAVI NA PRIVZETI LOGO.';

  @override
  String get paymentSuccess => 'PLAČILO USPEŠNO.';

  @override
  String get requestRejected => 'ZAHTEVA ZAVRNJENA';

  @override
  String get userVerified => 'UPORABNIK PREVERJENO! PODANA MODRA KLJUČICA.';

  @override
  String get featuredLimitError => 'V IZLOŽBO LAHKO DODATE SAMO 5 KNJIG.';

  @override
  String get addedToFeatured => 'KNJIGA DODANA V IZLOŽBO!';

  @override
  String get removedFromFeatured => 'KNJIGA ODSTRANJENA IZ VITRINE!';

  @override
  String get addNewPackage => 'DODAJ NOV PAKET';

  @override
  String get editPackage => 'UREDI PAKET';

  @override
  String get coinAmountHint => 'ZNESEK KOVANCA (PR.: 100)';

  @override
  String get priceHint => 'CENA (TL) (EX: 39,99)';

  @override
  String get deleteConfirmation => 'Potrditev brisanja';

  @override
  String get packageDeleteWarning => 'TA PAKET BO ODSTRANJEN IZ TRGOVINE.';

  @override
  String get adminPanel => 'SKRBNIŠKA PLOŠČA';

  @override
  String get dashboard => 'NADZORNA PLOŠČA';

  @override
  String get sales => 'PRODAJA';

  @override
  String get payments => 'PLAČILA';

  @override
  String get approvals => 'HODOLOGIJE';

  @override
  String get store => 'TRGOVINA';

  @override
  String get showcase => 'VITRINA';

  @override
  String get settings => 'NASTAVITVE';

  @override
  String get generalStatus => 'SPLOŠNO STANJE';

  @override
  String get totalRevenue => 'SKUPNI PRIHODEK';

  @override
  String get totalExpense => 'SKUPNI STROŠEK';

  @override
  String get netProfit => 'ČISTI DOBIČEK';

  @override
  String get totalSales => 'SKUPNA PRODAJA';

  @override
  String get paidRequests => 'PLAČANE ZAHTEVE';

  @override
  String get databaseTools => 'ORODJA ZA BAZE PODATKOV';

  @override
  String get createTestData => 'USTVARJANJE TESTNIH PODATKOV (50 UPORABNIKOV)';

  @override
  String get fixData => 'POPRAVITE OBSTOJEČE PODATKE (dodajte ključne besede)';

  @override
  String get searchNameOrEmail => 'ISKANJE IME ALI E-POŠTA';

  @override
  String get noRecordFound => 'ZAPISA NI NAJDEN.';

  @override
  String get noRequests => 'NI PRITOŽB.';

  @override
  String get noPendingRequests => 'NI ČAKAJOČIH PRITOŽB.';

  @override
  String get noEmail => 'NI E-POŠTE';

  @override
  String get noPackagesAdd => 'NI PAKETOV. DODAJ (+)';

  @override
  String get codexCoin => 'CODEX COIN';

  @override
  String get searchBookTitle => 'ISKANJE NASLOV KNJIGE ...';

  @override
  String get bookNotFound => 'KNJIGE NI NAJDENO.';

  @override
  String showcaseNumber(int number) {
    return 'Številka vitrine: $number';
  }

  @override
  String get addToShowcase => 'DODAJ V PREDLOŽITEV';

  @override
  String get full5of5 => 'POLNO (5/5)';

  @override
  String get appearanceLogo => 'VIDEZ IN LOGO';

  @override
  String get currentLogo => 'TRENUTNI LOGO';

  @override
  String get uploadLogo => 'NALOŽI LOGO';

  @override
  String get resetToDefault => 'PONASTAVI NA PRIVZETO';

  @override
  String logoSize(int size) {
    return 'VELIKOST LOGOTIPA: ${size}px';
  }

  @override
  String get themeColors => 'TEMA BARVE';

  @override
  String get primaryColor => 'Primarna barva';

  @override
  String get backgroundColor => 'BARVA OZADJA';

  @override
  String get pickColor => 'Izberite barvo';

  @override
  String get editorsChoice => 'IZBIRA UREDNIKA';

  @override
  String get readNow => 'PREBERITE ZDAJ';

  @override
  String get storiesOfTheDay => 'ZGODBE DNEVA 📅';

  @override
  String get completedStoriesSection => 'DOKONČANE ZGODBE ✅';

  @override
  String get codexPicks => 'IZBOR CODEX ✨';

  @override
  String get immersiveStories => 'IMERZIVNE ZGODBE 😲';

  @override
  String get codexOriginals => 'CODEX ORIGINALI';

  @override
  String get popularTrend => 'PRILJUBLJENO IN V TRENDU';

  @override
  String get browseCategories => 'BRSKAJTE PO KATEGORIJAH';

  @override
  String get homeTab => 'domov';

  @override
  String get exploreTab => 'RAZISKOVANJE';

  @override
  String get writeTab => 'Write';

  @override
  String get libraryTab => 'KNJIŽNICA';

  @override
  String get profileTab => 'PROFIL';

  @override
  String get codexAiEnabled => 'CODEX AI ENABLED';

  @override
  String get aiRequirementTitle => '💡 System Requirements';

  @override
  String get aiRequirementBody =>
      'Codex AI je visoko zmogljiva inteligenca, ki omogoča interakcijo z junaki zgodbe v realnem času. Za najboljšo izkušnjo priporočamo naslednje specifikacije:';

  @override
  String get aiWarningRisk =>
      '⚠️ Opozorilo: Pri napravah, ki ne izpolnjujejo zahtev, lahko pride do zakasnitve ali nepričakovanih zrušitev.';

  @override
  String get aiMinRam => '• Najmanj 4 GB RAM (priporočeno 6 GB+)';

  @override
  String get aiGpuRequired => '• GPU s podporo za OpenCL';

  @override
  String get startAiChat => 'Start AI Chat';

  @override
  String get writersOfWeek => 'WRITERS OF THE WEEK';

  @override
  String get mostActive => 'NAJBOLJ AKTIVEN';

  @override
  String get continueReading => 'CONTINUE READING';

  @override
  String get whereYouLeftOff => 'Kjer ste končali';

  @override
  String get noStories => 'No stories yet.';

  @override
  String get writersFlow => 'Pisateljski tok';

  @override
  String get storyDownloading => 'Story Downloading...';

  @override
  String get downloadComplete => 'Download Complete!';

  @override
  String get deleteConfirmationTitle => 'izbrisati?';

  @override
  String get deleteConfirmationBody =>
      'Ta zgodba bo izbrisana iz vaše naprave.';

  @override
  String get downloadsDeleted => 'Prenosi izbrisani.';

  @override
  String get addedToLibrary => 'Dodano v knjižnico!';

  @override
  String get removedFromLibrary => 'Removed from Library.';

  @override
  String get offlineWarning => 'Ni interneta in zgodba ni prenesena.';

  @override
  String get offlineSelectChapter => 'Način brez povezave: izberite poglavje.';

  @override
  String get noChapters => 'No chapters yet.';

  @override
  String get chapter => 'poglavje';

  @override
  String get chapters => 'Poglavja';

  @override
  String get chapterNotDownloaded => 'To poglavje ni naloženo!';

  @override
  String get lockedChapter => 'Locked Chapter';

  @override
  String get lockedContentWarning =>
      'To je izvirna vsebina Codexa. You must unlock to read.';

  @override
  String get unlock => 'Unlock';

  @override
  String get unlockCost => 'Cost: 5 Coins';

  @override
  String get chapterUnlockedEnjoy => 'Poglavje odklenjeno! Uživajte.';

  @override
  String get insufficientCoins => 'Insufficient Coins';

  @override
  String get insufficientCoinsBody =>
      'Nimaš dovolj ravnovesja. Iti v trgovino?';

  @override
  String get goToStore => 'Go to Store';

  @override
  String get tipSent => 'Tip Sent!';

  @override
  String get supportAuthor => 'Support Author';

  @override
  String get supportAuthorBody =>
      'Če vam je bila ta zgodba všeč, lahko avtorju pošljete kovance.';

  @override
  String get likes => 'Všeč mi je';

  @override
  String get comments => 'Komentarji';

  @override
  String get views => 'pogledi';

  @override
  String get readingTime => 'min read';

  @override
  String get offlineMode => 'Način brez povezave';

  @override
  String get storyDownloadedOfflineMsg =>
      'Ta zgodba je prenesena. You can start reading.';

  @override
  String get deleteOfflineData => 'Izbriši zgodbo (podatki brez povezave)';

  @override
  String get noInternetOrStoryNotFound =>
      'Ni interneta ali zgodbe ni bilo mogoče najti.';

  @override
  String get author => 'Author';

  @override
  String get noSummary => 'Brez povzetka.';

  @override
  String get summary => 'Povzetek';

  @override
  String get characters => 'Heroji';

  @override
  String get adultWarning => 'ODRASLI (18+)';

  @override
  String get general => 'Splošno';

  @override
  String get copyrightUnknown => 'Avtorska pravica neznana';

  @override
  String get startReading => 'Začni brati';

  @override
  String get youMayAlsoLike => 'Morda vam je tudi všeč';

  @override
  String get cost5Coins => 'Cena: 5 kovancev';

  @override
  String get chapterUnlockedMsg => 'Poglavje odklenjeno! Uživajte.';

  @override
  String get tipSentMsg => 'Nasvet poslan!';

  @override
  String get downloadCompleteMsg => 'Prenos končan!';

  @override
  String get insufficientBalance => 'NEDOSTATNO STANJE';

  @override
  String get tipSentSuccess => 'NAMIG POSLAN! 🎉';

  @override
  String get chapterLockedTitle => 'Poglavje zaklenjeno';

  @override
  String get chapterLockedDesc =>
      'Za branje morate odkleniti to poglavje Codex Original.';

  @override
  String get unlockWith5Coins => 'Odkleni s 5 kovanci';

  @override
  String get addInlineComment => 'Dodaj komentar v vrstici';

  @override
  String get commentedText => 'Komentirano besedilo:';

  @override
  String get yourComment => 'Vaš komentar:';

  @override
  String get writeYourOpinion => 'Napiši svoje mnenje...';

  @override
  String get saveComment => 'Shrani komentar';

  @override
  String get inlineCommentSaved => 'Vmesni komentar shranjen!';

  @override
  String get chapterComments => 'Komentarji poglavja';

  @override
  String get inlineComments => 'Komentarji v vrstici';

  @override
  String get beFirstToComment => 'Bodite prvi in komentirajte!';

  @override
  String get noInlineComments =>
      'Nobenih komentarjev še ni. Izberite besedilo, da ga dodate!';

  @override
  String get writeChapterComment => 'Napišite svoj komentar...';

  @override
  String get commentSent => 'Komentar poslan!';

  @override
  String get appearanceSettings => 'Nastavitve videza';

  @override
  String get theme => 'Tema';

  @override
  String get dayTheme => 'Dan';

  @override
  String get sepiaTheme => 'Sepia';

  @override
  String get nightTheme => 'Noč';

  @override
  String get fontSize => 'Velikost pisave';

  @override
  String get fontType => 'Vrsta pisave';

  @override
  String get defaultFont => 'Privzeto';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Monospace';

  @override
  String get supportWriterTitle => 'PISAC PODPORE 🎁';

  @override
  String get supportWriterDesc => 'Pošljite kovance v zahvalo avtorju.';

  @override
  String get editProfile => 'UREDI PROFIL';

  @override
  String get setProfilePic => 'Nastavi sliko profila';

  @override
  String get setCoverPic => 'Nastavi naslovno sliko';

  @override
  String get usernameError =>
      'Uporabniško ime mora vsebovati vsaj 4 znake in brez presledkov.';

  @override
  String get basicInfo => 'OSNOVNE INFORMACIJE';

  @override
  String get displayName => 'PRIKAZNO IME';

  @override
  String get usernameLabel => 'UPORABNIŠKO IME';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'PODROBNOSTI';

  @override
  String get location => 'LOKACIJA';

  @override
  String get birthDateLabel => 'ROJSTNI DATUM (DD-MM-LLLL)';

  @override
  String get writingStyle => 'Slog pisanja';

  @override
  String get website => 'SPLETNO STRAN';

  @override
  String get favGenre => 'Najljubši žanr';

  @override
  String get updateFullStory => 'Posodobi celotno zgodbo';

  @override
  String get updated => 'Posodobljeno!';

  @override
  String get writerWallet => 'Writer Wallet 💰';

  @override
  String get pleaseLogin => 'prosim prijavite se';

  @override
  String get walletNotFound => 'Podatki denarnice niso bili najdeni.';

  @override
  String get activateWallet => 'Aktivirajte Denarnico';

  @override
  String get totalEarnings => 'Skupni zaslužek';

  @override
  String get earned => 'Zasluženo';

  @override
  String get commission => 'Komisija';

  @override
  String get net => 'net';

  @override
  String get withdrawMoney => 'Dvig denarja';

  @override
  String get lastTransactions => 'Zadnje transakcije';

  @override
  String get noTransactions => 'Ni še transakcij.';

  @override
  String get boughtChapter => 'kupil poglavje';

  @override
  String get withdrawalRequest => 'Zahteva za dvig';

  @override
  String withdrawableAmount(double amount) {
    return 'Možnost dviga: $amount ₺';
  }

  @override
  String get fullName => 'Polno ime';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Znesek (TL)';

  @override
  String get submitRequest => 'Oddaj zahtevo';

  @override
  String get requestReceived => 'Prejeta zahteva za dvig!';

  @override
  String get newFollower => 'Nov sledilec 🎉';

  @override
  String get startedFollowingYou => 'te začel spremljati!';

  @override
  String get unfollow => 'PREKINI SPREMLJANJE';

  @override
  String get follow => 'Sledi';

  @override
  String get weeklyRank => 'TEDENSKI RANG';

  @override
  String youAreRanked(int rank) {
    return 'UVRŠČEN STE NA #$rank';
  }

  @override
  String get readingStats => 'STATISTIKA BRANJA';

  @override
  String get words => 'BESEDE';

  @override
  String get books => 'KNJIGE';

  @override
  String get points => 'TOČKE';

  @override
  String get streak => 'NIZ';

  @override
  String get badgeCollection => 'ZBIRANJE ZNAČK';

  @override
  String get favGenres => 'NAJLJUBŠI ŽANRI';

  @override
  String get viewTable => 'OGLED TABELE';

  @override
  String get stories => 'ZGODBE';

  @override
  String get boards => 'DESKE';

  @override
  String get achievements => 'DOSEŽKI';

  @override
  String get about => 'O';

  @override
  String get addNewPhoto => 'DODAJ NOVO FOTOGRAFIJO';

  @override
  String get uploading => 'Nalaganje ...';

  @override
  String get boardEmpty => 'TABLA PRAZNA';

  @override
  String get sharePhoto => 'DELI FOTOGRAFIJO';

  @override
  String get writeDescription => 'Napišite opis ...';

  @override
  String get fastUploadStarted => 'Začelo se je hitro nalaganje ...';

  @override
  String get success => 'USPEH!';

  @override
  String get deletePhotoWarning =>
      'Ta fotografija bo trajno izbrisana z vaše plošče.';

  @override
  String get photoDeleted => 'Fotografija izbrisana.';

  @override
  String get wordHunter => 'LOVEC NA BESEDE';

  @override
  String get chapterBeast => 'POGLAVJE ZVER';

  @override
  String get masterWriter => 'MOJSTERSKI PISATELJ';

  @override
  String get wordWizard => 'ČAROVNIK ZA BESEDE';

  @override
  String get commentator => 'KOMENTATOR';

  @override
  String get critic => 'KRITIK';

  @override
  String get phenomenon => 'FENOMEN';

  @override
  String get explorer => 'RAZISKOVALEC';

  @override
  String get streakCatcher => 'LOVILEC PROG';

  @override
  String get librarian => 'KNJIŽNIČARKA';

  @override
  String noStoriesInCat(String category) {
    return 'Ni zgodb v \'$category\'.';
  }

  @override
  String get messages => 'Sporočila';

  @override
  String get noMessagesYet => 'Še ni sporočil.';

  @override
  String get searchUser => 'Išči uporabnika ...';

  @override
  String get userNotFound => 'Uporabnik ni bil najden';

  @override
  String get noChatHistory => 'Brez zgodovine. pozdravi se! 👋';

  @override
  String get photoMessage => '📷 Fotografija';

  @override
  String get writeMessage => 'Napiši sporočilo ...';

  @override
  String get rooms => 'Sobe';

  @override
  String get pinnedMessages => 'Pripeta sporočila';

  @override
  String slowModeHint(int count) {
    return 'Počasni način je aktiven (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Sporočilo v $roomName ...';
  }

  @override
  String get searchMessagesHint => 'Išči v sporočilih ...';

  @override
  String get channelType => 'Vrsta kanala';

  @override
  String get generalChannel => 'Splošno (objavlja lahko vsak)';

  @override
  String get announcementChannel => 'Kanal za napovedi';

  @override
  String get onlyAdminsCanPost => 'Samo administratorji lahko objavljajo.';

  @override
  String get channelName => 'Ime kanala';

  @override
  String get readingBuddy => 'Reading Buddy';

  @override
  String get matchModeClosed => 'Način ujemanja zaprt';

  @override
  String get matchModeDesc =>
      'Omogočite sistem ujemanja, da spoznate ljudi, ki berejo iste knjige kot vi.\n\nVaše fotografije in zanimanja bodo delovala kot vaša kartica.';

  @override
  String get startMatching => 'Začnite ujemati';

  @override
  String get whoAreYouLookingFor => 'koga iščeš';

  @override
  String get everyone => 'Vsi';

  @override
  String get matchFound => '🔥 UJEMANJE NAJDENO!';

  @override
  String matchedWith(String name) {
    return 'Ujemali ste se z $name!';
  }

  @override
  String get startChattingDesc => 'Klepet lahko začnete na zaslonu Sporočila.';

  @override
  String get keepSwiping => 'Nadaljujte s potegom';

  @override
  String get writeMessageBtn => 'Napiši sporočilo';

  @override
  String get noOneLeft => 'Trenutno ni preostalih tekem.';

  @override
  String noOneInCat(String category) {
    return 'V $category ni bilo mogoče najti nikogar.';
  }

  @override
  String get resetHistoryRetry => 'Ponastavi zgodovino in poskusi znova';

  @override
  String get sameBookReason => 'Branje iste knjige 📖';

  @override
  String get commonInterestsReason => 'Skupni interesi 🎭';

  @override
  String get discoverNewReason => 'Odkrijte nekoga novega 👋';

  @override
  String get myLibrary => 'MOJA KNJIŽNICA';

  @override
  String get downloads => 'PRENOSI';

  @override
  String get libraryEmpty => 'Knjižnica je prazna.\nDodajte zgodbe iz Explore!';

  @override
  String get downloadsEmpty =>
      'Brez prenosov.\nLahko prenesete iz podrobnosti zgodbe.';

  @override
  String get deletingAllNotifications => 'Brisanje vseh obvestil ...';

  @override
  String get noNotificationsToDelete => 'Ni obvestil za brisanje.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count obvestila izbrisana.';
  }

  @override
  String deleteError(String error) {
    return 'Napaka pri brisanju: $error';
  }

  @override
  String get notifications => 'Obvestila';

  @override
  String get deleteAllConfirm => 'Izbriši vse';

  @override
  String get deleteAllWarning =>
      'Vsa obvestila bodo izbrisana. Ste prepričani?';

  @override
  String get profileInfoMissing =>
      'Manjkajo podatki o profilu. Napaka pri registraciji obvestila.';

  @override
  String get noNotifications => 'Ni še obvestil.';

  @override
  String get newChapterPrefix => 'Novo poglavje:';

  @override
  String get newInlineCommentTitle => 'Nov komentar v vrstici 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name je komentiral vaš izbor.';
  }

  @override
  String get deleteAccountWarning =>
      'Če se prijavite v 30 dneh, lahko obnovite svoj račun.\nPo 30 dneh bodo vsi podatki TRAJNO IZBRISANI.';

  @override
  String get continueBtn => 'NADALJUJ';

  @override
  String get securityCheck => 'VARNOSTNI PREVERJ';

  @override
  String get enterPasswordConfirm => 'Za potrditev vnesite geslo.';

  @override
  String get verificationRequest => 'ZAHTEVA ZA PREVERJANJE';

  @override
  String get verificationRequestDesc =>
      'Ali potrjujete, da je vaš račun izviren in opazen?\n\nZahteva bo ustvarjena na skrbniški plošči.';

  @override
  String get submitApplication => 'ODDAJ PRIJAVO';

  @override
  String get applicationSent => 'Prijava uspešno poslana!';

  @override
  String get verifiedAccount => 'PREVERJEN RAČUN';

  @override
  String get applicationUnderReview => 'VLOGA V PREGLEDU';

  @override
  String get requestVerification => 'ZAHTEVAJTE PREVERJANJE';

  @override
  String get account => 'RAČUN';

  @override
  String get logout => 'ODJAVA';

  @override
  String get codexStore => 'Trgovina Codex 💎';

  @override
  String get webPaymentNotSupported => 'Spletno plačilo ni podprto';

  @override
  String get useMobileForCoins =>
      'Uporabite našo mobilno aplikacijo za nakup kovancev ali gledanje oglasov.';

  @override
  String get paymentFailed => 'Plačilo ni uspelo.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'uspeh! $amount Naloženi kovanci.';
  }

  @override
  String get freeCoin => 'Brezplačni kovanci';

  @override
  String get watchAdEarnCoin => 'Oglejte si oglas, zaslužite 1 kovanec!';

  @override
  String get watch => 'GLEJTE';

  @override
  String get googlePlayPackages => 'Paketi Google Play';

  @override
  String get appStorePackages => 'Paketi App Store';

  @override
  String get productNotFound => 'Izdelek ni bil najden.';

  @override
  String get storeConnectionFailed => 'Povezava s trgovino ni uspela.';

  @override
  String get leaderboard => 'Lestvica najboljših 🏆';

  @override
  String get metricWord => 'Beseda';

  @override
  String get metricRating => 'Ocena';

  @override
  String get metricFollower => 'Sledilec';

  @override
  String shareImageText(String url) {
    return 'Oglejte si to v aplikaciji Codex: $url';
  }

  @override
  String get ended => 'KONČANO';

  @override
  String get continueReadingBtn => 'Nadaljujte z branjem';

  @override
  String get newMatchGreeting => 'To je ujemanje! Pozdravi 👋';

  @override
  String get ongoing => 'V teku';

  @override
  String get newStory => 'Nova zgodba';

  @override
  String get categorySelectLabel => 'Izbira kategorije';

  @override
  String get youngAdult => 'Mladi odrasli';

  @override
  String get newAdult => 'Nova odrasla oseba';

  @override
  String get adult => 'Odrasel';

  @override
  String get createStoryTitle => 'Ustvari zgodbo';

  @override
  String get createButton => 'Ustvari';

  @override
  String get coverSelect => 'Izberite Cover';

  @override
  String get pickCategory => 'Izberite kategorijo';

  @override
  String get addCharacterLabel => 'Dodaj znak';

  @override
  String get targetAudienceLabel => 'Ciljna publika';

  @override
  String get descriptionIntroLabel => 'Uvod / Opis';

  @override
  String get aiIntroButton => 'Napišite uvod z AI';

  @override
  String get introHint => 'Na kratko predstavite svojo zgodbo ...';

  @override
  String get addTagLabel => 'Dodaj oznako';

  @override
  String get copyrightsLabel => 'Avtorske pravice';

  @override
  String get copyrightTypeLabel => 'Vrsta avtorskih pravic';

  @override
  String get copyrightAcceptLabel => 'Sprejemam avtorske pravice in pravila.';

  @override
  String get searchHint => 'Išči knjigo, temo ali oznako ...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Išči v $categoryName ...';
  }

  @override
  String get works => 'dela';

  @override
  String get woman => 'ženska';

  @override
  String get man => 'Človek';

  @override
  String get startChatting => 'Začnite klepetati';

  @override
  String get matchScreenTitle => 'Zaslon za ujemanje';

  @override
  String get filter => 'Filter';

  @override
  String get noMatchesLeft => 'Ni zadetkov';

  @override
  String noMatchesFilter(String gender) {
    return 'Ni zadetkov v $gender';
  }

  @override
  String get resetHistory => 'Ponastavi zgodovino';

  @override
  String get notSpecified => 'Ni določeno';

  @override
  String get catAction => 'Akcija';

  @override
  String get catSciFi => 'Znanstvena fantastika';

  @override
  String get catDystopia => 'Distopijski';

  @override
  String get catFantasy => 'Fantazija';

  @override
  String get catTeen => 'Leposlovje za najstnike';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Triler';

  @override
  String get catMystery => 'Skrivnost';

  @override
  String get catHorror => 'Groza';

  @override
  String get catWerewolf => 'volkodlak';

  @override
  String get catNonFiction => 'Neleposlovje';

  @override
  String get catHumor => 'Humor';

  @override
  String get catParanormal => 'paranormalno';

  @override
  String get catRomance => 'Romantika';

  @override
  String get catSpiritual => 'Duhovno';

  @override
  String get catPoetry => 'Poezija';

  @override
  String get catHistorical => 'Zgodovinska fikcija';

  @override
  String get catVampire => 'Vampir';

  @override
  String get catLiterary => 'Literarna fikcija';

  @override
  String get catFanfic => 'Fanfic';

  @override
  String get catDrama => 'Drama';

  @override
  String get catFuturistic => 'Futuristično';

  @override
  String get catClassics => 'Klasike';

  @override
  String get catBiography => 'Biografija';

  @override
  String get catPhilosophy => 'Filozofija';

  @override
  String get catNovella => 'novela';

  @override
  String get cantStopReading => 'Ne morem nehati brati';

  @override
  String get home => 'domov';

  @override
  String get explore => 'Raziščite';

  @override
  String get write => 'Pišite';

  @override
  String get library => 'Knjižnica';

  @override
  String get profile => 'Profil';

  @override
  String get writersOfTheWeek => 'Pisatelji tedna';

  @override
  String get downloaded => 'Preneseno';

  @override
  String get emptyLibrary =>
      'Knjižnica prazna. Dodajte nove zgodbe iz Explore.';

  @override
  String get emptyDownloads => 'Nobena zgodba še ni prenesena.';

  @override
  String get sendTip => 'Pošlji namig';

  @override
  String get profileTitle => 'Profil';

  @override
  String get followers => 'sledilcev';

  @override
  String get following => 'Sledim';

  @override
  String get readingLists => 'ZBIRKE';

  @override
  String get aboutMe => 'O meni';

  @override
  String get joined => 'Pridružen';

  @override
  String get logOut => 'ODJAVA';

  @override
  String get deleteAccount => 'Izbriši račun';

  @override
  String get noWorksYet => 'Dela še niso deljena.';

  @override
  String get noReadingLists => 'Ustvarjen še ni noben bralni seznam.';

  @override
  String get editProfileTitle => 'Uredi profil';

  @override
  String get changeProfilePhoto => 'Spremeni fotografijo profila';

  @override
  String get changeCoverPhoto => 'Spremeni naslovno fotografijo';

  @override
  String get enterUsername => 'Vnesite uporabniško ime';

  @override
  String get bioHint => 'Na kratko opišite sebe...';

  @override
  String get websiteHint => 'Povezava do spletne strani ali družbenega medija';

  @override
  String get locationHint => 'Mesto, država';

  @override
  String get saveChanges => 'Shrani spremembe';

  @override
  String get profileUpdated => 'Profil je bil uspešno posodobljen!';

  @override
  String get uploadingImage => 'Nalaganje slike ...';

  @override
  String get imageUploadError => 'Napaka pri nalaganju slike.';

  @override
  String get enterValidUrl => 'Vnesite veljaven URL.';

  @override
  String get createdBoards => 'Ustvarjene plošče';

  @override
  String get earnedBadges => 'Prislužene značke';

  @override
  String get totalPoints => 'Skupno število točk';

  @override
  String get userBio => 'Biografija uporabnika';

  @override
  String get noBadgesYet => 'Nobena značka še ni prislužena.';

  @override
  String get supportButton => 'Podpora';

  @override
  String get sendGift => 'Pošlji darilo';

  @override
  String get gift => 'Darilo';

  @override
  String get supportConfirmTitle => 'Support Writer';

  @override
  String get supportConfirmMsg =>
      'Ali želite poslati kovance v podporo tej zgodbi?';

  @override
  String get giftSentThanks => 'Hvala za vašo podporo! 🎁';

  @override
  String get onlineStatus => 'Na spletu';

  @override
  String get offlineStatus => 'Brez povezave';

  @override
  String get typingStatus => 'Tipkanje ...';

  @override
  String lastSeen(String time) {
    return 'Zadnjič viden: $time';
  }

  @override
  String get typeSomething => 'Vnesite nekaj ...';

  @override
  String get deleteChatTitle => 'Izbriši klepet';

  @override
  String get deleteChatConfirm =>
      'Ta klepet bo trajno izbrisan. Ste prepričani?';

  @override
  String get blockUserTitle => 'Blokiraj uporabnika';

  @override
  String get blockUserConfirm =>
      'Ali ste prepričani, da želite blokirati tega uporabnika?';

  @override
  String get muteNotifications => 'Izklopi obvestila';

  @override
  String get unmuteNotifications => 'Vklopi zvok obvestil';

  @override
  String get yesterday => 'včeraj';

  @override
  String get audioMessage => 'Zvočno sporočilo';

  @override
  String get videoMessage => 'video';

  @override
  String get fileMessage => 'File';

  @override
  String get markAllRead => 'Označi vse kot prebrano';

  @override
  String get clearAll => 'Počisti vse';

  @override
  String get notificationSettings => 'Nastavitve obvestil';

  @override
  String newFollowerNotif(String name) {
    return '$name started following you.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name liked your story: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name je komentiral vašo zgodbo.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Novo poglavje';
  }

  @override
  String get systemMessage => 'Sistemsko sporočilo';

  @override
  String get earlier => 'Prej';

  @override
  String get newNotif => 'Novo';

  @override
  String get monthlyRank => 'Mesečna uvrstitev';

  @override
  String get allTimeRank => 'Ves čas';

  @override
  String get topWriters => 'Vrhunski pisci';

  @override
  String get topReaders => 'Najboljši bralci';

  @override
  String get rankColumn => 'Rank';

  @override
  String get scoreColumn => 'rezultat';

  @override
  String get userColumn => 'Uporabnik';

  @override
  String get retention => 'Zadrževanje';

  @override
  String get audience => 'Občinstvo';

  @override
  String get avgReadingTime => 'Povpr. Čas branja';

  @override
  String get readerRetention => 'Reader Retention';

  @override
  String get ageGroups => 'Starostne skupine';

  @override
  String get dailyReadsTitle => 'Daily Reads (Last 14 Days)';

  @override
  String get noDailyData => 'Dnevnih podatkov še ni.';

  @override
  String get dailyDataDesc =>
      'Ko se branje začne, boste tukaj videli graf na podlagi datuma.';

  @override
  String get noReadingData => 'Podatkov o branju še ni.';

  @override
  String get readingDataDesc => 'Graf se prikaže, ko bralci berejo poglavja.';

  @override
  String get realReadingStats => 'Dejanska statistika branja po poglavjih';

  @override
  String get noAudienceData => 'Ni dovolj podatkov o občinstvu.';

  @override
  String get audienceDataDesc =>
      'Podatki se bodo prikazali, ko bo občinstvo raslo.';

  @override
  String get writerSubscription => 'Pisateljska naročnina';

  @override
  String get subscribe => 'NAROČI SE';

  @override
  String get subscribed => 'Naročen';

  @override
  String subscriptionInfo(int amount) {
    return 'Naročnina: $amount kovancev / mesec';
  }

  @override
  String get subscribeConfirm => 'Ali se želite naročiti?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Podprite avtorja $name z mesečno naročnino.\n\nCena: $name kovancev';
  }

  @override
  String get insufficientCoinsSub => 'Nezadostno stanje. Iti v trgovino?';

  @override
  String get subscriptionSuccess => 'Uspešno naročen!';

  @override
  String get subscriptionRevenue => 'Izkoriščanje prihodkovne prednosti';

  @override
  String get shareQuote => 'Delite citat';

  @override
  String get shareAsImage => 'Delite kot sliko';

  @override
  String get shareOnInstagram => 'Delite';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Citat od $storyTitle ...';
  }

  @override
  String get codexOriginal => 'CODEX ORIGINAL';

  @override
  String get subscriptionApply => 'Naročniška avtorska aplikacija';

  @override
  String get subscriptionActive => 'Naročnina aktivna';

  @override
  String get subscriptionPending => 'Vloga za naročnino je v teku';

  @override
  String get subscriptionDialogTitle => 'VLOGA ZA NAROČNIŠTVO';

  @override
  String get subscriptionRequirementMsg =>
      'Če želite zaslužiti in odpreti naročnine, morate izpolnjevati:';

  @override
  String get subscriptionRequirement1 => 'Objavi vsaj 1 knjigo';

  @override
  String get subscriptionRequirement2 => 'Skupaj 10.000 branj';

  @override
  String get verificationRequirement3 => '1.000 sledilcev';

  @override
  String get verificationRequirementMsg =>
      'Za preverjeno značko (modra kljukica) morate izpolnjevati:';

  @override
  String get verificationApply => 'Aplikacija za preverjanje računa';

  @override
  String get verificationPending => 'Prijava za preverjanje v teku';

  @override
  String get verificationActive => 'Preverjen račun';

  @override
  String get sendApplication => 'ODDAJ PRIJAVO';

  @override
  String get cleanupFeatured => 'POČISTI NEVELJAVNE VNOSE';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Očiščenih $count neveljavnih vnosov.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Naročite se na $name!';
  }

  @override
  String get subscribeBenefit =>
      'Dostopajte do ekskluzivne vsebine in podprite svojega avtorja.';

  @override
  String get startSubscription => 'ZAČNI NAROČNIŠTVO';

  @override
  String get searchPlaceholder => 'Iskanje knjige ali avtorja ...';

  @override
  String get noResultsFound => 'Ni rezultatov';

  @override
  String get offlineSyncError =>
      'Sinhronizacija podatkov brez povezave ni uspela.';

  @override
  String get minWithdrawLimit => 'Najmanjša omejitev dviga';

  @override
  String get minWithdrawLimitShort => 'Min. Umakni se';

  @override
  String get insufficientLimit => 'Nezadostna omejitev';

  @override
  String get giftAndSales => 'Darila in poglavitna prodaja';

  @override
  String get subscriptionEarnings => 'Naročniški zaslužek';

  @override
  String get grossEarnings => 'Bruto zaslužek:';

  @override
  String get deductionRate => 'Stopnja odbitka:';

  @override
  String get netEarnings => 'Čisti zaslužek:';

  @override
  String get subscriptionIncome => 'Prihodki od naročnin';

  @override
  String get chapterSaleIncome => 'Poglavje Prihodki od prodaje';

  @override
  String get unknownReader => 'Neznani bralec';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / ID denarnice';

  @override
  String get sponsoredAd => 'Sponzoriran oglas';

  @override
  String get adDescription => 'Odstranite oglase z nakupom Premium!';

  @override
  String get lookNow => 'Preverite zdaj';

  @override
  String crossedPathMsg(String roadName) {
    return 'Poti sta se križali pri $roadName';
  }

  @override
  String get reportUser => 'Prijavite uporabnika';

  @override
  String get reportReasonDesc => 'Navedite svoj razlog:';

  @override
  String get reason => 'razlog...';

  @override
  String get userUnblocked => 'Uporabnik odblokiran.';

  @override
  String get youBlockedThisUser =>
      'Tega uporabnika ste blokirali. Sporočila ni mogoče poslati.';

  @override
  String get editMessage => 'Uredi';

  @override
  String get deleteMessage => 'Izbriši sporočilo';

  @override
  String get replyMessage => 'Odgovori';

  @override
  String get messageDeleted => 'To sporočilo je bilo izbrisano';

  @override
  String get messageEdited => '(urejeno)';

  @override
  String get you => 'Ti';

  @override
  String get privacyPolicyTitle => 'Politika zasebnosti';

  @override
  String get termsOfUseTitle => 'Pogoji uporabe';

  @override
  String get privacyPolicyContent =>
      'POLITIKA ZASEBNOSTI IN VARSTVO PODATKOV\nZadnja posodobitev: 27. december 2025\n\n1. UVOD\nCodex (\"Aplikacija\", \"Mi\") je zavezan varovanju zasebnosti naših uporabnikov (\"Uporabnik\", \"Vi\"). Ta pravilnik o zasebnosti podrobno pojasnjuje, kako se zbirajo, obdelujejo, shranjujejo in delijo vaši osebni podatki, ko uporabljate našo mobilno aplikacijo.\n\n2. ZBRANI PODATKI\nZa zagotavljanje in izboljšanje naših storitev zbiramo naslednje vrste podatkov:\n\nA. Informacije, ki jih posredujete:\n• Podatki o računu: e-poštni naslov, uporabniško ime, geslo (šifrirano) in fotografija profila, posredovana med registracijo.\n• Uporabniška vsebina (UGC): napisane zgodbe, knjige, vsebina poglavij, komentarji, komentarji v vrstici in ustvarjeni seznami za branje.\n• Komunikacija: dopisovanje z našo skupino za podporo.\n\nB. Samodejno zbrane informacije:\n• Informacije o napravi: model naprave, različica operacijskega sistema, enolični identifikatorji naprave (ID naprave), naslov IP.\n• Podatki o uporabi: trajanje branja, ogledane strani, kliki, interakcije in zgodovina navigacije v aplikaciji.\n• Podatki o lokaciji: splošni podatki o lokaciji (raven države/mesta) se lahko uporabljajo za analitiko (ni natančnega sledenja GPS).\n\n3. NAMEN UPORABE PODATKOV\nZbrane podatke uporabljamo za naslednje namene:\n• Zagotavljanje storitev: zagotavljanje osnovnih funkcij (branje/pisanje zgodb).\n• Prilagajanje: za priporočanje knjig, ki ustrezajo vašim zanimanjem, in prikaz ustreznih oglasov.\n• Varnost: preprečite goljufije, blokirajte neželeno vsebino in zaščitite dostop do računa.\n• Analitika: za merjenje delovanja aplikacije in odpravljanje napak.\n• Pravne obveznosti: za odgovarjanje na pravne zahteve.\n\n4. STORITVE IN DELITEV TRETJIH OSEB\nVaši podatki se lahko delijo z naslednjimi zaupanja vrednimi ponudniki storitev tretjih oseb za delovanje aplikacije:\n\n• Google Firebase:\n  - Avtentikacija: Za varno avtentikacijo identitete.\n  - Firestore & Storage: Za shranjevanje vaših podatkov in slik v oblaku.\n  - Analitika: Za anonimno analizo statistike uporabe.\n  - Crashlytics: Za pregled poročil o zrušitvah aplikacije.\n\n• Google AdMob:\n  - Uporablja identifikatorje naprave (ID oglaševanja) za prikazovanje prilagojenih oglasov v aplikaciji.\n\n5. VARNOST PODATKOV\nVaši podatki so zaščiteni z industrijskimi standardnimi varnostnimi protokoli (šifriranje SSL/TLS) in shranjeni na varnih strežnikih Firebase. Vendar pa noben prenos prek interneta ne more biti 100-odstotno varen.\n\n6. ZASEBNOST OTROK\nNaša aplikacija ni namenjena otrokom, mlajšim od 13 let. Če ugotovimo, da smo zavestno zbirali osebne podatke otroka, mlajšega od 13 let, jih bomo takoj izbrisali.\n\n7. IZBRIS PODATKOV (IZBRIS RAČUNA)\nUporabniki lahko kadar koli trajno izbrišejo svoj račun in vse osebne podatke z možnostjo »Izbriši račun« v nastavitvah. Postopek brisanja je nepovraten in vsa vsebina (zgodbe, komentarji) je odstranjena iz baze podatkov ali anonimizirana.\n\n8. KONTAKTIRAJTE NAS\nČe imate vprašanja o tem pravilniku, se obrnite na nas:\nE-pošta: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'POGOJI UPORABE (EULA)\nZadnja posodobitev: 27. december 2025\n\n1. STRANKE IN SPREJEM\nTi pogoji uporabe so zavezujoča pogodba med vsemi, ki prenesejo in uporabljajo aplikacijo Codex (»uporabnik«) in Codex (»podjetje«). Z uporabo aplikacije se strinjate s temi pogoji.\n\n2. VARNOST RAČUNA\n• Uporabniki so osebno odgovorni za varnost svojega računa.\n• Skupna raba gesel je strogo prepovedana.\n• Ustvarjanje računov v imenu drugih ali lažno predstavljanje ni dovoljeno.\n\n3. POLITIKA VSEBINE IN VEDENJE UPORABNIKOV (UGC)\nCodex uporabnikom omogoča ustvarjanje vsebin. Naslednja dejanja so STROGO PREPOVEDANA in bodo povzročila trajno ukinitev računa (ban):\n\nA. Prepovedana vsebina:\n• Sovražni govor: diskriminacija in žalitev na podlagi rase, vere, spola, spolne usmerjenosti ali etničnega izvora.\n• Nasilje in ustrahovanje: Grožnje, nadlegovanje, spodbujanje k samomoru ali besedila, ki vsebujejo ekstremno nasilje.\n• Pornografija: eksplicitno spolno gradivo in kakršna koli vsebina, ki vključuje zlorabo otrok.\n• Nezakonite dejavnosti: trgovina z mamili, prodaja orožja ali napeljevanje h kriminalu.\n\nB. Neželena pošta in manipulacija:\n• Ponavljajoči se komentarji, lažno štetje branja ali sistemska manipulacija.\n\n4. INTELEKTUALNA LASTNINA IN AVTORSKE PRAVICE\n• Avtorske pravice: Avtorske pravice zgodb in knjig, napisanih na Codexu, 100 % PRIPADAJO VAM. Codex ne zahteva lastništva nad vašim delom.\n• Podelitev licence: z nalaganjem vsebine v aplikacijo Codexu podelite svetovno brezplačno licenco za prikaz, objavo, promocijo in shranjevanje te vsebine v aplikaciji.\n• Kršitev avtorskih pravic: Kopiranje dela druge osebe brez dovoljenja (plagiat) je prepovedano. Vsebina, ki krši avtorske pravice, bo odstranjena, računi večkratnih kršiteljev pa zaprti.\n\n5. NAROČNIŠTVO IN VIRTUALNI IZDELKI (KOVANCI)\n• Sistem kovancev: \"kovanci\", kupljeni v aplikaciji, so virtualni izdelki in ne prava valuta.\n• Politika vračila: zaradi narave digitalnega blaga nakupi kovancev niso vračljivi.\n• Model zaslužka: Avtorji lahko zahtevajo izplačila, zaslužena prek naročniškega sistema v okviru pravil in pragov, ki jih določa Codex.\n\n6. ODPOVED ODGOVORNOSTI\nAplikacija je na voljo \"TAKŠNA JE\". Codex ne jamči neprekinjenega ali brezhibnega delovanja ali zaščite podatkov pred kakršno koli izgubo. Codex ni odgovoren za vsebino, ki jo delijo uporabniki.\n\n7. SPREMEMBE\nCodex si pridržuje pravico do posodobitve teh pogojev kadar koli. Večje spremembe bodo obveščene v aplikaciji.';

  @override
  String get genreTraveler => 'Žanrski popotnik';

  @override
  String get marathonRunner => 'Maratonec';

  @override
  String get speedReader => 'Hitri bralnik';

  @override
  String get libraryWorm => 'Knjižnični črv';

  @override
  String get loyalReader => 'Zvesti bralec';

  @override
  String get consistencyKing => 'Kralj doslednosti';

  @override
  String get bestSeller => 'Najboljši prodajalec';

  @override
  String get lordOfWords => 'Gospodar besed';

  @override
  String get firstStep => 'Prvi korak';

  @override
  String get sharer => 'delilec';

  @override
  String get patron => 'pokrovitelj';

  @override
  String get founder => 'Ustanovni član';

  @override
  String get level => 'Raven';

  @override
  String get locked => 'ZAKLENJENO';

  @override
  String get writersOfTheDay => 'Pisatelji dneva';

  @override
  String get noCommentsYet => 'Še ni komentarjev.';

  @override
  String get storyWorld => 'Svet zgodbe';

  @override
  String get exploreStoryWorld => 'Raziščite svet zgodb';

  @override
  String get worldAndGlossary => 'Svet & Glosar';

  @override
  String get timeline => 'Časovnica';

  @override
  String get addCharacter => 'Dodaj znak';

  @override
  String get editCharacter => 'Uredi lik';

  @override
  String get charNameLabel => 'Ime';

  @override
  String get charRoleLabel => 'Vloga (npr. protagonist)';

  @override
  String get charDescLabel => 'Lastnosti/osebnost';

  @override
  String get noCharactersYet => 'Dodan še ni noben znak.';

  @override
  String get unnamed => 'Neimenovano';

  @override
  String get newEntry => 'Nov vnos';

  @override
  String get termNameLabel => 'Ime izraza';

  @override
  String get descriptionLabel => 'Opis';

  @override
  String get typeLocation => 'Lokacija';

  @override
  String get typeTerm => 'Izraz';

  @override
  String get typeLocationLabel => 'Lokacija';

  @override
  String get typeTermLabel => 'Izraz';

  @override
  String get typeItem => 'Postavka';

  @override
  String get typeMagic => 'Čarovnija';

  @override
  String get noDescription => 'Brez opisa.';

  @override
  String get addEvent => 'Dodaj dogodek';

  @override
  String get eventHint => 'Namig o dogodku';

  @override
  String get addToPlaylist => 'Dodaj na seznam';

  @override
  String get createPlaylist => 'Ustvari nov seznam';

  @override
  String get playlistNameHint => 'Ime seznama (npr. Najboljše grozljivke)';

  @override
  String get noPlaylists => 'Nimate seznamov.';

  @override
  String get noPublicPlaylists => 'Za tega uporabnika ni javnih seznamov.';

  @override
  String get addedToPlaylist => 'Dodano na seznam';

  @override
  String get removedFromPlaylist => 'Odstranjeno s seznama';

  @override
  String get deletePlaylistQuestion =>
      'Ali ste prepričani, da želite izbrisati ta seznam?';

  @override
  String get discussionTitle => 'Razprave';

  @override
  String get discussionPlaceholder => 'Delite svoje misli ...';

  @override
  String get globalFeed => 'Globalno';

  @override
  String get followingFeed => 'Sledim';

  @override
  String get repost => 'Ponovno objavi';

  @override
  String get reply => 'Odgovori';

  @override
  String get loadMore => 'Naloži več';

  @override
  String characterLimit(int count) {
    return 'Preostalo: $count';
  }

  @override
  String get reposted => 'Ponovno objavljeno';

  @override
  String get discussionDetailTitle => 'Podrobnosti razprave';

  @override
  String get discussionDeleted => 'Ta razprava je izbrisana.';

  @override
  String get commentsTitle => 'Komentarji';

  @override
  String get noComments => 'Še ni komentarjev.';

  @override
  String get writeComment => 'Napišite komentar ...';

  @override
  String replyingTo(String userName) {
    return 'Odgovarjam na $userName';
  }

  @override
  String get hintReply => 'Napiši odgovor ...';

  @override
  String get hintComment => 'Napišite komentar ...';

  @override
  String get selectStory => 'Izberite Story';

  @override
  String get searchBook => 'Iskanje knjige ...';

  @override
  String get noResults => 'Brez rezultatov.';

  @override
  String get anonymous => 'Anonimno';

  @override
  String get emptyFollowing => 'Naslednji vir je prazen.';

  @override
  String get quoteShared => 'Citat deljen!';

  @override
  String get quote => 'Citat';

  @override
  String get quoteSubtitle => 'Deli s komentarjem';

  @override
  String get reportReason => 'Prijavite razlog ...';

  @override
  String get writeSomething => 'Napiši kaj...';

  @override
  String get authorLabel => 'Avtor';

  @override
  String get readButton => 'PREBERI';

  @override
  String shareText(String content) {
    return '$content \n\nV skupni rabi v aplikaciji Codex.';
  }

  @override
  String get timeJustNow => 'Pravkar';

  @override
  String timeMinutes(int count) {
    return 'Pred $count minutami';
  }

  @override
  String timeHours(int count) {
    return 'Pred $count urami';
  }

  @override
  String timeDays(int count) {
    return 'Pred $count dnevi';
  }

  @override
  String get popularSearches => 'Priljubljena iskanja';

  @override
  String get discussionsTab => 'Razprave';

  @override
  String get booksTab => 'knjige';

  @override
  String get noDiscussionFound => 'Ni ustrezne razprave.';

  @override
  String get incomeSection => 'dohodek';

  @override
  String get blockUser => 'Blokirani uporabniki';

  @override
  String get noBlockedUsers => 'Ni blokiranih uporabnikov.';

  @override
  String get unblockSuccess => 'Uporabnik odblokiran.';

  @override
  String get userBlocked => 'Uporabnik blokiran';

  @override
  String get reportSent => 'Poročilo poslano.';

  @override
  String get userBlockedDescription =>
      'Ne morete si ogledati tega profila, ker ste blokirali tega uporabnika.';

  @override
  String get unblockUserCapital => 'ODBLOKIRAJ';

  @override
  String get addToList => 'Dodaj na seznam';

  @override
  String get createNewList => 'Ustvari nov seznam';

  @override
  String get listNameHint => 'Ime seznama (npr.: žalostne zgodbe)';

  @override
  String get noListsYet => 'Nimate še nobenega seznama.';

  @override
  String get untitledList => 'Seznam brez naslova';

  @override
  String get seeAll => 'Poglej vse';

  @override
  String get noTrendingTags => 'Ni še nobenih priljubljenih oznak';

  @override
  String get quickSearch => 'Hitro iskanje';

  @override
  String get trendingTitle => 'Priljubljeno za vas';

  @override
  String get confirmPassword => 'Potrdite novo geslo';

  @override
  String get passwordsDoNotMatch => 'Gesli se ne ujemata.';

  @override
  String get usernameAlreadyExists =>
      'Uporabniško ime je že zasedeno, poskusite z drugim.';

  @override
  String get googleAccountRestored => 'Stari račun je bil uspešno obnovljen.';

  @override
  String get ageRequiredForGoogle => 'Za nadaljevanje izberite datum rojstva.';

  @override
  String get emailAlreadyInUse => 'E-pošta je že v uporabi.';

  @override
  String get weakPassword => 'Geslo je prešibko.';

  @override
  String get passwordWrong => 'Napačno geslo';

  @override
  String get logoutConfirmation => 'Ste prepričani, da se želite odjaviti?';

  @override
  String get pioneerBadge => 'Pionir';

  @override
  String get pioneerBadgeDesc => 'Prvi član Codexa';

  @override
  String registrationRank(int rank) {
    return 'Registracijski rang: $rank';
  }

  @override
  String get verifiedBadge => 'Preverjeno';

  @override
  String get verifiedBadgeDesc => 'Preverjeni pisec';

  @override
  String get wordHunterDesc => 'Najdenih 10.000 besed';

  @override
  String get chapterBeastDesc => 'Preberite 50 poglavij';

  @override
  String get genreTravelerDesc => 'Berite v 5 različnih žanrih';

  @override
  String get marathonRunnerDesc => 'Beri 3 ure brez prestanka';

  @override
  String get speedReaderDesc => 'Končal knjigo v enem dnevu';

  @override
  String get libraryWormDesc => 'V knjižnico dodanih 20 knjig';

  @override
  String get loyalReaderDesc => 'Prijavljen 7 dni zapored';

  @override
  String get consistencyKingDesc => 'Pisal vsak dan en mesec';

  @override
  String get bestSellerDesc => 'Dosegel 1000 bralcev';

  @override
  String get lordOfWordsDesc => 'Napisal več kot 100.000 besed';

  @override
  String get firstStepDesc => 'Objavljena prva zgodba';

  @override
  String get sharerDesc => 'Delil 10 zgodb s prijatelji';

  @override
  String get patronDesc => 'Podprl avtorja s kovanci';

  @override
  String get founderDesc => 'Eden od prvih 100 članov';

  @override
  String get like => 'Všeč mi je';

  @override
  String get nope => 'ne';

  @override
  String get superLike => 'Super Like';

  @override
  String get swipeLimitReached => 'Dosežena dnevna omejitev vlečenja!';

  @override
  String get hour => 'uro';

  @override
  String get minute => 'min';

  @override
  String get second => 'sek';

  @override
  String get charImageLabel => 'Slika lika';

  @override
  String get editEntry => 'Uredi vnos';

  @override
  String get type => 'Vrsta';

  @override
  String get noEntriesYet => 'Ni še vnosov.';

  @override
  String get editEvent => 'Uredi dogodek';

  @override
  String get noEventsYet => 'Ni še dogodkov.';

  @override
  String get search => 'Iskanje';

  @override
  String get matureContentInfo =>
      'Ali ta zgodba vsebuje vsebino za odrasle (nasilje, sleng ali spolnost)?';

  @override
  String get freeChaptersCount => 'Brezplačno štetje poglavij';

  @override
  String get storyTitleHint => 'Daj naslov svoji zgodbi ...';

  @override
  String get freeChaptersCountLabel => 'Brezplačno štetje poglavij';

  @override
  String get storySummaryHint => 'Napišite kratek povzetek za bralce.';

  @override
  String get trending => 'V trendu';

  @override
  String get newLabel => 'NOVO';

  @override
  String get mostPopularWork => 'Najbolj priljubljeno delo';

  @override
  String get joinedAt => 'Pridružil se je At';

  @override
  String get socialMedia => 'Družbeni mediji';

  @override
  String get months => 'mesecih';

  @override
  String get paymentMethodInfo => 'Informacije o načinu plačila';

  @override
  String get paymentMethodHint => 'Izberite ali dodajte način plačila';

  @override
  String get systemDeduction => 'Sistemski odbitek';

  @override
  String get popularFeed => 'Priljubljeni vir';

  @override
  String get discussionSearchHint => 'Išči knjigo, temo ali oznako ...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogled $count odgovorov',
      one: 'Ogled 1 odgovora',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zgodbe',
      one: '1 Zgodba',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Oglejte si seznam \'$name\'! Vsebuje $name zgodb.';
  }

  @override
  String get sharePost => 'Delite';

  @override
  String get noDiscussions => 'Tiho tukaj. Prekini tišino!';

  @override
  String get social => 'Socialno';

  @override
  String get system => 'Sistem';

  @override
  String get notificationsTitle => 'Obvestila';

  @override
  String get unblockUser => 'Odblokiraj';

  @override
  String get charactersLabel => 'Znaki';

  @override
  String get today => 'Danes';

  @override
  String get startDiscussion => 'Začni razpravo';

  @override
  String get reportPost => 'Poročilo';

  @override
  String get legalSection => 'Pravno';

  @override
  String get noTrending => 'Še ni v trendu';

  @override
  String get amount => 'Znesek';

  @override
  String get invalidFeaturedCleared =>
      'Neveljavni predstavljeni vnosi so počiščeni.';

  @override
  String get blockConfirmation =>
      'Ali ste prepričani, da želite blokirati tega uporabnika?';

  @override
  String get recommendationsForYou => 'Priporočila za vas';

  @override
  String get noRecommendations => 'Ni še priporočil.';

  @override
  String get noStoriesFound => 'Ni najdenih zgodb.';

  @override
  String get users => 'Uporabniki';

  @override
  String get searchForUsers => 'Vnesite za iskanje uporabnikov ...';

  @override
  String get noUsersFound => 'Ni najdenih uporabnikov.';

  @override
  String get requests => 'Zahteve';

  @override
  String get matches => 'Tekme';

  @override
  String get noMatchesYet => 'Ni še nobenega zadetka.';

  @override
  String get selected => 'Izbrano';

  @override
  String get mostLikedChapter => 'Najbolj všečno poglavje';

  @override
  String get cantMessage => 'Sporočila ni mogoče poslati';

  @override
  String get copy => 'Kopiraj';

  @override
  String get addSection => 'Dodaj razdelek';

  @override
  String get popularTags => 'Priljubljene oznake';

  @override
  String get writerStats => 'Statistika pisateljev';

  @override
  String get mustLogin => 'Prijaviti se morate';

  @override
  String get readyToExploreWorld =>
      'Ste pripravljeni raziskovati nove svetove?';

  @override
  String get viewWorld => 'Pogled Svet';

  @override
  String get resume => 'Nadaljevanje';

  @override
  String get finish => 'Končaj';

  @override
  String get tags => 'Oznake';

  @override
  String get adultContentWarning => 'Opozorilo glede vsebine za odrasle (18+)';

  @override
  String get freeChapters => 'Brezplačna poglavja';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Uporabnik';

  @override
  String get photoSent => '📸 Fotografija poslana';

  @override
  String get photoMessage2 => '📸 Fotografija';

  @override
  String get contentLoadError => 'Napaka pri nalaganju vsebine.';

  @override
  String get paymentError => 'Napaka pri plačilu';

  @override
  String get errorGeneric => 'Napaka';

  @override
  String get storyLanguage => 'Jezik zgodbe';

  @override
  String get contentLanguagePref => 'Preference jezika vsebine';

  @override
  String get contentLangDesc =>
      'Katero jezikovno vsebino bi radi videli na strani Razišči?';

  @override
  String get contentSection => 'VSEBINA';

  @override
  String get chinese => 'kitajski';

  @override
  String get hindi => 'Hindi';

  @override
  String get portuguese => 'portugalščina';

  @override
  String get japanese => 'japonska';

  @override
  String get arabic => 'arabščina';

  @override
  String get korean => 'korejščina';

  @override
  String get sendFeedback => 'Pošlji povratne informacije';

  @override
  String get feedbackPlaceholder => 'Napišite napako, predlog ali pritožbo...';

  @override
  String get feedbackSent => 'Sporočilo poslano!';

  @override
  String get noFeedback => 'Še ni sporočil.';

  @override
  String get writeReply => 'Napišite svoj odgovor ...';

  @override
  String get replySent => 'Odgovor poslan!';

  @override
  String get systemAndFeedback => 'Sistem';

  @override
  String get signature => 'Podpis';

  @override
  String get codexTeam => 'Ekipa CODEX';

  @override
  String get feedbackTitle => 'Povratne informacije';

  @override
  String get feedbackSubtitle => 'Radi bi slišali od vas!';

  @override
  String get feedbackHint => 'Tukaj napišite povratne informacije ...';

  @override
  String get feedbackError =>
      'Povratnih informacij ni bilo mogoče poslati. Poskusite znova pozneje.';

  @override
  String get feedbackTypeLabel => 'Vrsta povratne informacije';

  @override
  String get bugReport => 'Poročilo o napaki';

  @override
  String get featureRequest => 'Zahteva po funkciji';

  @override
  String get generalFeedback => 'Splošne povratne informacije';

  @override
  String get selectFeedbackType => 'Izberite vrsto povratne informacije';

  @override
  String get feedbackTypeRequired => 'Potrebna je vrsta povratne informacije.';

  @override
  String get yourMessage => 'Vaše sporočilo';

  @override
  String get adminReply => 'Odgovor skrbnika';

  @override
  String get waitingForReply => 'Čakam na odgovor ...';

  @override
  String get updateAvailableTitle => 'Na voljo nova posodobitev!';

  @override
  String get updateAvailableDesc =>
      'Prenesite posodobitev za boljšo izkušnjo in nove funkcije.';

  @override
  String get updateRequiredDesc =>
      'Če želite še naprej uporabljati aplikacijo, morate namestiti to posodobitev.';

  @override
  String get updateNowButton => 'Posodobi zdaj';

  @override
  String get updateLaterButton => 'Kasneje';

  @override
  String get updateRequiredWarning => 'Ta posodobitev je obvezna';

  @override
  String get tutorialHomeWalletTitle => 'Denarnica in trgovina';

  @override
  String get tutorialHomeWalletDesc =>
      'Oglejte si svoje stanje kovancev Codex in kupite nove kovance v trgovini.';

  @override
  String get tutorialHomeNotificationsTitle => 'Obvestila';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Prejmite takojšnja obvestila o svojih zgodbah in novih sledilcih.';

  @override
  String get tutorialHomeChatTitle => 'Sporočila';

  @override
  String get tutorialHomeChatDesc => 'Sporočilo z drugimi pisci in bralci.';

  @override
  String get tutorialHomeForumTitle => 'Forum in razprava';

  @override
  String get tutorialHomeForumDesc =>
      'Tukaj uporabite za interakcijo s skupnostjo in razpravo o temah.';

  @override
  String get tutorialHomeWriteTitle => 'Napiši zgodbo';

  @override
  String get tutorialHomeWriteDesc =>
      'Kliknite ta gumb, da ustvarite svojo zgodbo in jo objavite svetu.';

  @override
  String get tutorialHomeProfileTitle => 'Moj profil';

  @override
  String get tutorialHomeProfileDesc =>
      'Tukaj lahko upravljate svoje zgodbe in nastavitve profila.';

  @override
  String get tutorialHomeMatchTitle => 'Pisateljska tekma';

  @override
  String get tutorialHomeMatchDesc =>
      'Uporabite ta gumb, da odkrijete nove pisce in se povežete z njimi! Poskusimo.';

  @override
  String get tutorialChatNewMsgTitle => 'Novo sporočilo';

  @override
  String get tutorialChatNewMsgDesc => 'Začnite nov klepet od tukaj.';

  @override
  String get tutorialChatSearchTitle => 'Iskanje';

  @override
  String get tutorialChatSearchDesc => 'Iščite v obstoječih klepetih.';

  @override
  String get tutorialProfileEditTitle => 'Uredi profil';

  @override
  String get tutorialProfileEditDesc =>
      'Tukaj posodobite svoj življenjepis, uporabniško ime in fotografije profila.';

  @override
  String get tutorialProfileSettingsTitle => 'nastavitve';

  @override
  String get tutorialProfileSettingsDesc =>
      'Tukaj upravljajte nastavitve aplikacije, nastavitve zasebnosti in temo.';

  @override
  String get tutorialSearchTitle => 'Celovito iskanje';

  @override
  String get tutorialSearchDesc =>
      'Iščite po imenu zgodbe, avtorju ali ključnih besedah.';

  @override
  String get tutorialSearchCategoriesTitle => 'kategorije';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Filtrirajte zgodbe tako, da izberete žanre, ki vas zanimajo.';

  @override
  String get tutorialDiscussionTitle => 'Teme za razprave';

  @override
  String get tutorialDiscussionDesc =>
      'Oglejte si trenutne razprave, kjer lahko sodelujete s skupnostjo.';

  @override
  String get tutorialDiscussionAddTitle => 'Odpri novo temo';

  @override
  String get tutorialDiscussionAddDesc =>
      'Uporabite ta gumb, da začnete svojo temo razprave.';

  @override
  String get tutorialCoinPackagesTitle => 'Paketi kovancev Codex';

  @override
  String get tutorialCoinPackagesDesc =>
      'Pridobite kovance za dostop do izvirnih zgodb in podporo piscem.';

  @override
  String get tutorialCoinFreeTitle => 'Brezplačni kovanci';

  @override
  String get tutorialCoinFreeDesc =>
      'Zaslužite brezplačne kovance z gledanjem oglasov ali dnevnimi bonusi.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Rank Filtri';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Ogled tedenskih, mesečnih ali vseh časovnih najboljših.';

  @override
  String get tutorialLeaderboardListTitle => 'Stopničke';

  @override
  String get tutorialLeaderboardListDesc =>
      'Odkrijte najbolj priljubljene pisce in zgodbe aplikacije.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Naslovnica zgodbe';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Naložite osupljivo naslovno fotografijo, da naredite vtis na bralce.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Podrobnosti zgodbe';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Določite svojo zgodbo tako, da nastavite naslov, povzetek in žanre.';

  @override
  String get tutorialWriteStatsTitle => 'Statistika pisateljev';

  @override
  String get tutorialWriteStatsDesc =>
      'Tukaj spremljajte skupno število branj, všečkov in sledilcev vaših zgodb.';

  @override
  String get tutorialWriteCreateTitle => 'Ustvari novo zgodbo';

  @override
  String get tutorialWriteCreateDesc =>
      'Sprostite svojo domišljijo! Uporabite ta gumb, da začnete pisati novo zgodbo.';

  @override
  String get tutorialReadingSettingsTitle => 'Nastavitve videza';

  @override
  String get tutorialReadingSettingsDesc =>
      'Prilagodite velikost pisave, vrsto in barvo ozadja, kot želite.';

  @override
  String get tutorialReadingTtsTitle => 'Glasovno branje';

  @override
  String get tutorialReadingTtsDesc =>
      'Želite poslušati zgodbo? S tem gumbom začnite glasovno branje.';

  @override
  String get tutorialReadingLikeTitle => 'Všečkaj in komentiraj';

  @override
  String get tutorialReadingLikeDesc =>
      'Všečkajte zgodbo, da podprete avtorja in delite svoje misli v komentarjih.';

  @override
  String get tutorialMatchCardTitle => 'Pisateljske kartice';

  @override
  String get tutorialMatchCardDesc =>
      'Oglejte si profile pisateljev in priljubljene zgodbe tukaj.';

  @override
  String get tutorialMatchLikeTitle => 'Všeč mi je';

  @override
  String get tutorialMatchLikeDesc =>
      'Povlecite desno ali pritisnite ta gumb, da všečkate pisca.';

  @override
  String get tutorialMatchDislikeTitle => 'Pass';

  @override
  String get tutorialMatchDislikeDesc =>
      'Povlecite levo ali pritisnite ta gumb, če vas ne zanima.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Super Like';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Vam je bilo zelo všeč? Super všeč, da pritegneš pozornost!';

  @override
  String get tutorialSkip => 'PRESKOČI';

  @override
  String get tutorialContinueReadingTitle => 'Nadaljujte z branjem';

  @override
  String get tutorialContinueReadingDesc =>
      'Nadaljujte svoje zgodbe od tam, kjer ste končali.';

  @override
  String get tutorialStoryCardsTitle => 'Karte z zgodbami';

  @override
  String get tutorialStoryCardsDesc =>
      'Tapnite za začetek branja ali ogled podrobnosti.';

  @override
  String get tutorialLibraryTitle => 'Vaša knjižnica';

  @override
  String get tutorialLibraryDesc =>
      'Tukaj dostopajte do shranjenih zgodb, prenosov in seznamov za branje.';

  @override
  String get tutorialMenuSettingsTitle => 'Meni in nastavitve';

  @override
  String get tutorialMenuSettingsDesc =>
      'V tem meniju poiščite nastavitve, možnosti teme, lestvico najboljših in drugo.';

  @override
  String get tutorialWelcomeTitle => 'Dobrodošli v Codexu!';

  @override
  String get tutorialWelcomeDesc =>
      'Naj vam predstavimo aplikacijo. Tapnite kjer koli, da nadaljujete ali preskočite ogled.';

  @override
  String get totalLabel => 'skupaj';

  @override
  String get reactionsLabel => 'Reakcije';

  @override
  String get voiceNotesLabel => 'Glasovne opombe';

  @override
  String get recordLabel => 'Zapis';

  @override
  String get noVoiceNotes => 'Glasovnih zapiskov še ni';

  @override
  String get firstVoiceNotePrompt => 'Pusti prvi glasovni zapis!';

  @override
  String get microphonePermissionRequired =>
      'Potrebno je dovoljenje za mikrofon';

  @override
  String get saveVoiceNote => 'Shrani glasovno opombo';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Glasovni posnetek za odstavek $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Največ $time';
  }

  @override
  String get startRecordingPrompt => 'Tapnite gumb za začetek snemanja';

  @override
  String get voiceNoteUploadError => 'Nalaganje glasovnega zapiska ni uspelo';

  @override
  String get report => 'Poročilo';

  @override
  String get podcastStudio => 'Podcast Studio';

  @override
  String get soundEffects => 'Zvočni učinki';

  @override
  String get startNarrationPrompt =>
      'Tapnite gumb za snemanje, da začnete pripovedovati poglavje';

  @override
  String get narrationUploading => 'Nalaganje pripovedi ...';

  @override
  String get narrationUploadSuccess => 'Uspešno naloženo!';

  @override
  String get narrationUploadError => 'Nalaganje ni uspelo';

  @override
  String get selectNarration => 'Izberite Pripoved';

  @override
  String narratorLabel(String name) {
    return 'Pripovedovalec: $name';
  }

  @override
  String get noNarrations => 'Še ni pripovedi';

  @override
  String get firstNarrationPrompt => 'Posnemite prvo zvočno knjigo!';

  @override
  String get pendingNarrationsEmpty => 'Ni čakajočih pripovedi';

  @override
  String get approve => 'odobri';

  @override
  String get nowPlaying => 'ZDAJ SE IGRA';

  @override
  String get sleepTimer => 'Časovnik za izklop';

  @override
  String minutesLabel(int minutes) {
    return '$minutes minut';
  }

  @override
  String get endOfChapter => 'Konec poglavja';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Ustavi se po $minutes minutah';
  }

  @override
  String get newAudioChapter => 'Novo zvočno poglavje';

  @override
  String get editAudioChapter => 'Uredi poglavje';

  @override
  String get recordingStatusLabel => 'Snemanje ...';

  @override
  String get recordingCompleteLabel => 'Snemanje končano';

  @override
  String get rerecordLabel => 'Ponovno snemanje';

  @override
  String get readyToRecordLabel => 'Pripravljen za snemanje';

  @override
  String get startRecordingActionLabel => 'Tapnite gumb za začetek snemanja';

  @override
  String get storyFormat => 'Oblika zgodbe';

  @override
  String get writtenStory => 'Napisana zgodba';

  @override
  String get writeText => 'Napišite kot besedilo';

  @override
  String get audioStory => 'Zvočna zgodba';

  @override
  String get recordAudio => 'Posnemi kot zvok';

  @override
  String get audioStoryInfo =>
      'Svojo zgodbo boste posneli kot zvok. Vsako poglavje lahko preberete z mikrofonom.';

  @override
  String get effectRain => 'dež';

  @override
  String get effectThunder => 'grom';

  @override
  String get effectWind => 'Veter';

  @override
  String get effectFire => 'Ogenj';

  @override
  String get effectOcean => 'Oceanski valovi';

  @override
  String get effectBirds => 'Ptice';

  @override
  String get effectFootsteps => 'Stopinje';

  @override
  String get effectDoor => 'Odpiranje vrat';

  @override
  String get effectKnock => 'Door Knocking';

  @override
  String get effectGlass => 'Razbijanje stekla';

  @override
  String get effectSuspense => 'Napetost';

  @override
  String get effectRomantic => 'Romantično';

  @override
  String get effectHappy => 'srečno';

  @override
  String get effectSad => 'žalostno';

  @override
  String get effectHorror => 'Groza';

  @override
  String get effectCrowd => 'Množica';

  @override
  String get effectCity => 'Mesto';

  @override
  String get effectForest => 'Gozd';

  @override
  String get anonymousLabel => 'Anonimno';

  @override
  String get categoryNature => 'Narava';

  @override
  String get categoryAction => 'Akcija';

  @override
  String get categoryMusic => 'Glasba';

  @override
  String get categoryAmbience => 'Ambient';

  @override
  String get pleaseEnterChapterTitle => 'Vnesite naslov poglavja';

  @override
  String get pleaseRecordAudio => 'Posnemite zvok';

  @override
  String get paragraph => 'odstavek';

  @override
  String get noPendingNarrations => 'Ni čakajočih pripovedi';

  @override
  String effectsCount(int count) {
    return '$count učinki';
  }

  @override
  String get studioGain => 'Dobiček';

  @override
  String get studioReverb => 'Odmev';

  @override
  String get studioNoiseReduction => 'Zmanjšanje hrupa';

  @override
  String get micSettings => 'Nastavitve mikrofona';

  @override
  String get waveform => 'Valovna oblika';

  @override
  String get fromYourVoice => 'Iz tvojega glasu';

  @override
  String get listenNow => 'Poslušaj zdaj';

  @override
  String get minutes => 'minute';

  @override
  String get effectPiano => 'Klavir';

  @override
  String get speed => 'Hitrost';

  @override
  String get likeVerb => 'Všeč mi je';

  @override
  String get studioRecording => 'Snemanje';

  @override
  String get studioPaused => 'Zaustavljeno';

  @override
  String get studioResume => 'Nadaljevanje';

  @override
  String get studioStop => 'Stop';

  @override
  String get studioTrimStart => 'Trim Start';

  @override
  String get studioTrimEnd => 'Trim End';

  @override
  String get studioDeleteSegment => 'Izbriši segment';

  @override
  String get studioNoiseRemoval => 'Odstranjevanje hrupa';

  @override
  String get studioAudioCleaning => 'Čiščenje zvoka';

  @override
  String get studioEffectsLibrary => 'Knjižnica učinkov';

  @override
  String get authorNote => 'Opomba avtorja';

  @override
  String get listenAuthorNote => 'Poslušajte opombo avtorja';

  @override
  String get addToCollection => 'Dodaj v zbirko';

  @override
  String get createCollection => 'Ustvari zbirko';

  @override
  String get collectionName => 'Ime zbirke';

  @override
  String get myCollections => 'Moje zbirke';

  @override
  String get readyToRecord => 'Pripravljen za snemanje';

  @override
  String get script => 'Skripta';

  @override
  String get autoScroll => 'Samodejno drsenje';

  @override
  String get discardRecordingTitle => 'Zavrzi snemanje';

  @override
  String get discardRecordingDesc => 'Zavrzi opis snemanja';

  @override
  String get uploadSuccess => 'Nalaganje je uspelo';

  @override
  String uploadFailed(String error) {
    return 'Nalaganje ni uspelo';
  }

  @override
  String get narrationPublishedTitle => 'Pripoved je objavljena';

  @override
  String get narrationPublishedDesc => 'Pripoved Objavljeno Opis';

  @override
  String get micPermissionRequired => 'Potrebno je dovoljenje za mikrofon';

  @override
  String get giftLabel => 'Darilna etiketa';

  @override
  String get bookmark => 'Zaznamek';

  @override
  String get bookmarkAdded => 'Zaznamek dodan';

  @override
  String get bookmarkRemoved => 'Zaznamek odstranjen';

  @override
  String get selectGift => 'Izberite Darilo';

  @override
  String giftSent(String name) {
    return 'Darilo poslano na: $name';
  }

  @override
  String get premiumListening => 'Vrhunsko poslušanje';

  @override
  String get noCollectionsYet => 'Zbirk še ni.';

  @override
  String get createFirstCollection => 'Ustvari svojo prvo zbirko!';

  @override
  String storiesCount(int count) {
    return '$count zgodbe';
  }

  @override
  String get addedToCollection => 'Dodano v zbirko';

  @override
  String get removedFromCollection => 'Odstranjeno iz zbirke';

  @override
  String get reviewRecording => 'Pregled snemanja';

  @override
  String get rerecord => 'Ponovno posnemi';

  @override
  String get exitRecordingTitle => 'Izhod iz snemanja';

  @override
  String get exitRecordingMessage => 'Izhod iz snemanja sporočila';

  @override
  String get effectAdded => 'Dodan učinek';

  @override
  String get cutRegions => 'Izrezane regije';

  @override
  String get recording => 'Snemanje';

  @override
  String get ready => 'pripravljena';

  @override
  String get voiceNote => 'Glasovna opomba';

  @override
  String get ecoCancellation => 'Eko odpoved';

  @override
  String get audioCompression => 'Avdio stiskanje';

  @override
  String get scriptReading => 'Branje';

  @override
  String get scriptWriting => 'Pisanje';

  @override
  String get scriptWritingHint => 'Namig za pisanje scenarija';

  @override
  String get enterScriptHint => 'Vnesite namig za skript';

  @override
  String get audioEditor => 'Urejevalnik zvoka';

  @override
  String get trimAudio => 'Obrezovanje zvoka';

  @override
  String get audioEffects => 'Zvočni učinki';

  @override
  String get fadeEffects => 'Učinki bledenja';

  @override
  String get backgroundMusic => 'Glasba v ozadju';

  @override
  String get noiseReduction => 'Zmanjšanje hrupa';

  @override
  String get bassBoost => 'Ojačitev nizkih tonov';

  @override
  String get reverb => 'Odmev';

  @override
  String get duration => 'Trajanje';

  @override
  String get applyChanges => 'Uporabi spremembe';

  @override
  String get bgMusicRain => 'dež';

  @override
  String get bgMusicForest => 'Gozd';

  @override
  String get bgMusicPiano => 'klavir';

  @override
  String get bgMusicLofi => 'Lofi';

  @override
  String get bgMusicOcean => 'Ocean';

  @override
  String get bgMusicCafe => 'Kavarna';

  @override
  String get equalizer => 'Izenačevalnik';

  @override
  String get bass => 'Bas';

  @override
  String get treble => 'Visoki toni';

  @override
  String get reset => 'Ponastavi';

  @override
  String get addBookmark => 'Dodaj zaznamek';

  @override
  String get bookmarks => 'Zaznamki';

  @override
  String get noBookmarks => 'Zaznamkov še ni.';

  @override
  String get downloadForOffline => 'Prenos brez povezave';

  @override
  String get downloading => 'Prenašanje ...';

  @override
  String get deleteDownload => 'Izbriši prenos';

  @override
  String get deleteDownloadConfirm => 'Izbriši prenos Potrdi';

  @override
  String get shareAtTime => 'Delite ob času';

  @override
  String get searchWord => 'Beseda za iskanje';

  @override
  String get chapterTitle => 'Naslov poglavja';

  @override
  String get apply => 'Prijavite se';

  @override
  String get maxDistance => 'Največja razdalja';

  @override
  String get defaultUserName => 'Uporabnik';

  @override
  String get insufficientCoinsForSuperLike =>
      'Premalo kovancev za izbor urednika!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'Zgodbe ni mogoče najti';

  @override
  String get continueListening => 'Nadaljujte s poslušanjem';

  @override
  String get continueReadingPrefix => 'Kje ste odšli:';

  @override
  String get startListening => 'ZAČNITE POSLUŠATI';

  @override
  String get minutesAbbr => 'min';

  @override
  String get audioNote => 'Zvočna opomba';

  @override
  String get commentAction => 'Komentiraj';

  @override
  String get commentNotificationTitle => 'Nov komentar na vašo zgodbo! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username je komentiral citat: \"$username\"';
  }

  @override
  String get tokenError => 'Informacije o žetonu niso na voljo.';

  @override
  String get socialLikeNotifTitle => 'Nov všeček';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name je všeč tvoja objava: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'Nov odgovor';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name je odgovoril na vašo objavo: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Citirano';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name je citiral vašo objavo: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'Ponovno objavljeno';

  @override
  String socialRepostNotifBody(String name) {
    return '$name je ponovno objavil vašo objavo.';
  }

  @override
  String get codexCoinRateTR => '1 kovanec Codex = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 kovanec Codex = 0,20';

  @override
  String codexCoinLabel(int amount) {
    return 'znesek CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Upravljanje in nastavitve';

  @override
  String get loginRequired => 'prosim prijavite se';

  @override
  String get noDrafts => 'Ni osnutkov.';

  @override
  String get defaultShareText => 'Citat zgodb iz Codexa ...';

  @override
  String get requiredField => 'To polje je obvezno';

  @override
  String get passwordMismatch => 'Gesli se ne ujemata';

  @override
  String get other => 'drugo';

  @override
  String get postUpdated => 'Objava posodobljena!';

  @override
  String get commentDeleted => 'Komentar izbrisan!';

  @override
  String get editComment => 'Uredi komentar';

  @override
  String get commentUpdated => 'Komentar posodobljen!';

  @override
  String get userBlockedYou => 'Ta uporabnik vas je blokiral';

  @override
  String get unblock => 'Odblokiraj';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'AKTIVNO';

  @override
  String get premiumFeatureNoAds => 'Izkušnja brez oglasov';

  @override
  String get premiumFeatureMonthlyCoins => '45 kovancev Codex vsak mesec';

  @override
  String get premiumFeatureBadge => 'Ekskluzivna premium značka';

  @override
  String premiumExpiryDate(String date) {
    return 'Poteče: $date';
  }

  @override
  String get purchaseButton => 'Nakup';

  @override
  String get restorePurchases => 'Obnovi nakupe';

  @override
  String get coinPackageSubtitle => 'Paket kovancev Codex';

  @override
  String get premiumActivated => 'Premium članstvo aktivirano! 🎉';

  @override
  String get giftReceivedTitle => 'Darilo prejeto! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName vam je poslal $senderName kovancev za \'$senderName\'!';
  }

  @override
  String get giftSentTitle => 'Darilo poslano ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Avtorju $amount ste poslali $amount kovancev.';
  }

  @override
  String get premiumActiveTitle => 'Premium Active! 🌟';

  @override
  String get premiumActiveBody =>
      'Vaše članstvo v Codex Premium je uspešno aktivirano. hvala';

  @override
  String get coinsLoadedTitle => 'Naloženi kovanci 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Kovanci dodani v vaš račun. prijetno branje!';
  }

  @override
  String get editorsChoiceDesc => 'Obvezno branje, vsekakor preverite';

  @override
  String get channels => 'Kanali';

  @override
  String get createChannel => 'Ustvari kanal';

  @override
  String get channelDesc => 'Opis';

  @override
  String get channelNameHint => 'Primer: Knjižni klub';

  @override
  String get joinChannel => 'Pridružite se kanalu';

  @override
  String get channelMembers => 'člani';

  @override
  String get noChannels => 'Ni še kanalov. Ustvarite enega!';

  @override
  String get createChannelTitle => 'Ustvari kanal';

  @override
  String get noPinnedMessages => 'Ni pripetih sporočil.';

  @override
  String pinnedBy(String senderName) {
    return 'Pripel $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Počasni način je aktiven. Počakajte ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Nalaganje medijev ...';

  @override
  String get shareImage => 'Delite sliko';

  @override
  String get shareVideo => 'Delite video';

  @override
  String get camera => 'Kamera';

  @override
  String get moderationSettings => 'Nastavitve moderiranja';

  @override
  String get slowMode => 'Počasni način';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s čakalni čas med sporočili';
  }

  @override
  String get selectDuration => 'Izberite trajanje';

  @override
  String userMutedFor(String duration) {
    return 'Uporabnik je utišan za $duration';
  }

  @override
  String get myProfile => 'Moj profil';

  @override
  String get promoteToAdmin => 'Napredujte v skrbnika';

  @override
  String get demoteAdmin => 'Odstrani skrbnika';

  @override
  String get muteUser => 'Mute';

  @override
  String get kick => 'Brcaj';

  @override
  String get ban => 'prepoved';

  @override
  String get unpinMessage => 'Odpni sporočilo';

  @override
  String get pinMessage => 'Pripni sporočilo';

  @override
  String welcomeToRoom(String roomName) {
    return 'Dobrodošli v sobi # $roomName!';
  }

  @override
  String get startConversation => 'Začni pogovor.';

  @override
  String get typeToSearch => 'Vnesite za iskanje';

  @override
  String noResultsFor(String query) {
    return 'Ni rezultatov za \"$query\"';
  }

  @override
  String get changePassword => 'Spremeni geslo';

  @override
  String get oldPassword => 'Staro geslo';

  @override
  String get newPassword => 'Novo geslo';

  @override
  String get passwordRequired => 'Zahtevano je geslo';

  @override
  String get incorrectPassword => 'Nepravilno geslo';

  @override
  String get passwordUpdated => 'Geslo je bilo uspešno posodobljeno';

  @override
  String enterRoomPassword(String roomName) {
    return 'Vnesite geslo za #$roomName';
  }

  @override
  String get textChannels => 'TEKSTNI KANALI';

  @override
  String get createTextChannel => 'Ustvari besedilni kanal';

  @override
  String get textChannel => 'Besedilni kanal';

  @override
  String get lockedChannel => 'Zaklenjen kanal (šifrirano)';

  @override
  String get editChannel => 'Uredi kanal';

  @override
  String get channelDescription => 'Opis kanala';

  @override
  String get members => 'ČLANI';

  @override
  String get online => 'ONLINE';

  @override
  String get offline => 'Brez povezave';

  @override
  String get owner => 'Lastnik';

  @override
  String get admin => 'skrbnik';

  @override
  String slowModeDesc(int seconds) {
    return 'Člani lahko pošljejo sporočilo vsakih $seconds sekund.';
  }

  @override
  String get channelCreated => 'Kanal je uspešno ustvarjen';

  @override
  String get channelDeleted => 'Kanal izbrisan';

  @override
  String get deleteChannelConfirm =>
      'Ali ste prepričani, da želite izbrisati ta kanal? Ni mogoče razveljaviti.';

  @override
  String get leaveChannelConfirm =>
      'Ali ste prepričani, da želite zapustiti ta kanal?';

  @override
  String get messagePinned => 'Sporočilo pripeto';

  @override
  String get messageUnpinned => 'Sporočilo je odpeto';

  @override
  String get searchChannels => 'Iskanje kanalov';

  @override
  String get searchMembers => 'Iskanje članov';

  @override
  String get noMembers => 'Ni članov';

  @override
  String get gallery => 'Galerija';

  @override
  String get copyText => 'Kopiraj besedilo';

  @override
  String get readingListCreated => 'Seznam za branje ustvarjen';

  @override
  String get readingListDeleted => 'Bralni seznam izbrisan';

  @override
  String get addToReadingList => 'Dodaj na bralni seznam';

  @override
  String get createReadingList => 'Ustvari bralni seznam';

  @override
  String get publicList => 'Javno';

  @override
  String get privateList => 'Zasebni seznam';

  @override
  String get emptyReadingList => 'Ta bralni seznam je prazen';

  @override
  String get join => 'Pridruži se';

  @override
  String get required => 'Obvezno';

  @override
  String get closeSearch => 'Zapri iskanje';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Oglejte si bralni seznam \'$listName\', ki sem ga naredil na Codexu! Vsebuje $listName odličnih zgodb.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Moj seznam za branje Codexa: $listName';
  }

  @override
  String get noReadingListsCreated => 'Ustvarili niste še nobenega seznama.';

  @override
  String get noPublicReadingLists => 'Za tega uporabnika ni javnih seznamov.';

  @override
  String get untitledCollection => 'Zbirka brez naslova';

  @override
  String get shareList => 'Delite seznam';

  @override
  String get addMembers => 'Dodajte člane';

  @override
  String get broadcastChannel => 'Oddajni kanal';

  @override
  String get broadcastRoom => 'Soba za oddajanje';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Samo skrbniki lahko objavljajo v tej sobi.';

  @override
  String get roomCapacity => 'Kapaciteta sobe';

  @override
  String get unlimited => 'Neomejeno';

  @override
  String usersCount(int count) {
    return '$count Uporabniki';
  }

  @override
  String get roomFull => 'Soba polna';

  @override
  String get joinRoom => 'Pridružite se sobi';

  @override
  String chapterAge(String age) {
    return 'Poglavje $age';
  }

  @override
  String get synopsis => 'Sinopsis';

  @override
  String get nextBook => 'Naslednja knjiga';

  @override
  String get currentlyReading => 'Trenutno berem';

  @override
  String get editorsChoiceAction => 'Izbira urednika';

  @override
  String matchScore(int score) {
    return '%$score Ujemanje';
  }

  @override
  String get nearby => 'V bližini';

  @override
  String get editMatchProfile => 'Uredi profil tekme';

  @override
  String get photosMax5 => 'Fotografije (največ 6)';

  @override
  String get booksReadCount => 'Prebrane knjige';

  @override
  String get favoriteBook => 'Najljubša knjiga';

  @override
  String get top10Books => 'Priljubljene knjige';

  @override
  String get bookLabel => 'Knjiga';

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
  String get publishedANewStory => 'objavila novo zgodbo';

  @override
  String get publishedANewChapter => 'objavila novo poglavje';

  @override
  String get codexChatTitle => 'Klepetajte s Codexom';

  @override
  String get codexChatSubtitle => 'Klepetajte z liki';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Priprava Codexa ...';

  @override
  String get codexActivate => 'Aktivirajte Codex';

  @override
  String get codexLoadingInfo =>
      'Prenašanje motorja Codex (~2,5 GB). To je enkraten postopek za uporabo brez povezave.';

  @override
  String get codexFirstTimeInfo =>
      'Za klepet s tem likom moram prenesti program Codex v vaš telefon (~2,5 GB). Ko je prenesen, deluje 100 % brez povezave.';

  @override
  String get stopDownload => 'Ustavi prenos';

  @override
  String get codexOfflineSupport => 'Po prenosu ni potreben internet';

  @override
  String get poweredByCodex => 'Poganja Codex';

  @override
  String get aboutCodex => 'O Codexu';

  @override
  String get codexDescription =>
      'Codex je lastniški motor AI, razvit posebej za Codex Story. Vsa obdelava poteka neposredno v vaši napravi.';

  @override
  String get codexLabelEngine => '🚀 Motor';

  @override
  String get codexLabelPrivacy => '🔒 Zasebnost';

  @override
  String get codexLabelInternet => '🌐 Internet';

  @override
  String get codexLabelChat => '💬 Klepetajte';

  @override
  String get codexStatusUnlimitedChat => 'Neomejeno pošiljanje sporočil';

  @override
  String get codexStatusPrivacyInfo => 'Podatki nikoli ne zapustijo naprave';

  @override
  String get codexStatusNoInternet => 'Ni potrebno (popolnoma brez povezave)';

  @override
  String get codexStatusCheckingDevice => 'Preverjanje naprave ...';

  @override
  String get codexStatusCheckingModel => 'Preverjanje datoteke modela ...';

  @override
  String get codexStatusLoadingContext =>
      'Nalaganje poglavij in konteksta znakov ...';

  @override
  String get codexStatusStartingSession => 'Začetek seje znakov ...';

  @override
  String get codexToChatWith => 'klepetati z';

  @override
  String codexChatHint(String characterName) {
    return 'Pogovarjaj se z $characterName ...';
  }

  @override
  String get codexModelNotReady =>
      'Datoteke modela ni mogoče najti. Najprej prenesite.';

  @override
  String get storyWorldTitle => 'Svet zgodbe';

  @override
  String get charactersTab => 'Znaki';

  @override
  String get glossaryTab => 'Glosar';

  @override
  String get timelineTab => 'Časovnica';

  @override
  String get factionsTab => 'Frakcije';

  @override
  String get worldMapTab => 'Zemljevid sveta';

  @override
  String get relationMapTab => 'Zemljevid odnosov';

  @override
  String get factionName => 'Ime frakcije';

  @override
  String get factionMotto => 'Moto';

  @override
  String get factionMottoHint => 'Primer: Enotnost je moč ...';

  @override
  String get factionDescription => 'Opis';

  @override
  String get factionColor => 'barva';

  @override
  String get factionMembers => 'člani';

  @override
  String get addFaction => 'Dodaj frakcijo';

  @override
  String get editFaction => 'Uredi frakcijo';

  @override
  String get noFactionsYet => 'Dodana še ni nobena frakcija.';

  @override
  String get selectMembers => 'Izberite Člani';

  @override
  String memberCount(int count) {
    return '$count Člani';
  }

  @override
  String get addRelation => 'Dodaj relacijo';

  @override
  String get editRelation => 'Uredi relacijo';

  @override
  String get relationType => 'Vrsta';

  @override
  String get relationRomantic => '❤️ Romantično';

  @override
  String get relationEnemy => '⚔️ Sovražnik';

  @override
  String get relationFamily => '👨‍👩‍👧 Družina';

  @override
  String get relationAlly => '🤝 Ally';

  @override
  String get relationRival => '🔥 Tekmec';

  @override
  String get relationMentor => '🎓 Mentor';

  @override
  String get relationBetrayal => '💔 Izdaja';

  @override
  String get relationServant => '🛡️ Služabnik';

  @override
  String get relationPolitical => '🏛️ Politično';

  @override
  String get relationMysterious => '❓ Skrivnostno';

  @override
  String get relationDescription => 'Opis';

  @override
  String get relationStrength => 'Moč odnosa';

  @override
  String get relationDirection => 'Smer';

  @override
  String get oneWay => 'One Way';

  @override
  String get twoWay => 'Dvosmerni';

  @override
  String get showAll => 'Vse';

  @override
  String get connections => 'povezave';

  @override
  String get noRelationsYet => 'Nobena relacija znakov še ni dodana.';

  @override
  String get selectCharacter => 'Izberite Znak';

  @override
  String get fromCharacter => 'Od';

  @override
  String get toCharacter => 'Za';

  @override
  String get characterStatus => 'Stanje';

  @override
  String get statusAlive => 'živ';

  @override
  String get statusDead => 'Mrtev';

  @override
  String get statusMissing => 'manjka';

  @override
  String get statusUnknown => 'Neznano';

  @override
  String get firstAppearance => 'Prvi nastop';

  @override
  String get firstAppearanceHint => 'Primer: 3. poglavje';

  @override
  String get personalityTraits => 'Osebnostne lastnosti';

  @override
  String get addTrait => 'Dodaj lastnost';

  @override
  String get traitName => 'Ime lastnosti';

  @override
  String get traitNameHint => 'Primer: Pogum';

  @override
  String get traitValue => 'Vrednost (1-10)';

  @override
  String get characterGallery => 'Galerija znakov';

  @override
  String get addImage => 'Dodaj sliko';

  @override
  String get characterProfile => 'Profil lika';

  @override
  String get worldMap => 'Zemljevid sveta';

  @override
  String get uploadMap => 'Naloži zemljevid';

  @override
  String get addPin => 'Dodaj Pin';

  @override
  String get editPin => 'Uredi PIN';

  @override
  String get pinTitle => 'Ime lokacije';

  @override
  String get pinDescription => 'Opis lokacije';

  @override
  String get noPinsYet => 'Nobena žebljička še ni dodana.';

  @override
  String get noMapYet => 'Zemljevid sveta še ni naložen.';

  @override
  String get tapToAddPin => 'Dotaknite se zemljevida, da dodate žebljiček';

  @override
  String get authorControls => 'Avtorski nadzor';

  @override
  String get visibilitySettings => 'Nastavitve vidnosti';

  @override
  String get hideItem => 'Skrij se';

  @override
  String get showItem => 'Prikaži';

  @override
  String get spoilerProtection => 'Zaščita spojlerja';

  @override
  String get visibleAfterChapter => 'Vidno po poglavju';

  @override
  String get worldStats => 'Svetovna statistika';

  @override
  String get hiddenItems => 'Skriti predmeti';

  @override
  String get visibleItems => 'Vidni predmeti';

  @override
  String get exploreWorld => 'Raziščite svet';

  @override
  String get worldBuilding => 'Zgradba sveta';

  @override
  String get noContentYet => 'Dodana še ni nobena vsebina.';

  @override
  String get writeToCreateStory => 'Pišite, da ustvarite zgodbo';

  @override
  String get recordToCreateStory => 'Snemajte, da ustvarite zgodbo';

  @override
  String get voiceNoteManagementDesc =>
      'Vaši zgodbi je priložen glasovni zapis. Kaj bi rad počel?';

  @override
  String get draftAutoLoaded => 'Osnutek se samodejno naloži';

  @override
  String get draftFound => 'Osnutek najden';

  @override
  String get draftRestoreQuestion =>
      'Imate neshranjen osnutek. Ali ga želite naložiti?';

  @override
  String get noDelete => 'Ne, Izbriši';

  @override
  String get yesLoad => 'Da, naloži';

  @override
  String get selectHint => 'Izberite ...';

  @override
  String get currentMembers => 'Trenutni člani';

  @override
  String get charactersCount => 'štetje znakov';

  @override
  String get wordCountLabel => 'štetje besed';

  @override
  String get overview => 'Pregled';

  @override
  String get analytics => 'analitika';

  @override
  String get quickLook => 'Hitri pogled';

  @override
  String get likesNoun => 'Všeč mi je';

  @override
  String get commentsNoun => 'Komentarji';

  @override
  String get libraryNoun => 'Knjižnica';

  @override
  String get authorNoteTab => 'Opomba avtorja';

  @override
  String get storyTip => 'Nasvet za zgodbo';

  @override
  String get dashboardAuthorNoteDesc =>
      'Prepričajte se, da je vaša naslovna slika visoke kakovosti. Bralci 40 % več klikajo na privlačne naslovnice.';

  @override
  String get formatInteractive => 'Interaktivna zgodba';

  @override
  String get formatStandard => 'Standardno';

  @override
  String get interactiveStoryDesc =>
      'Ustvarite interaktivno leposlovje z razvejanimi potmi in različnimi konci glede na izbire bralca.';

  @override
  String get standardStoryDesc =>
      'Tradicionalna izkušnja linearnega branja, napisana poglavje za poglavjem.';

  @override
  String get nodes => 'Vozlišča';

  @override
  String get roadmap => 'Načrt poti';

  @override
  String get howToWriteInteractive => 'Kako napisati interaktivno zgodbo?';

  @override
  String get howToWriteStep1Title => 'Ustvari začetno vozlišče';

  @override
  String get howToWriteStep1Desc =>
      'Prvo vozlišče, ki ga dodate, postane vstopna točka zgodbe.';

  @override
  String get howToWriteStep2Title => 'Napišite besedilo zgodbe';

  @override
  String get howToWriteStep2Desc =>
      'Napišite odstavke, ki jih bo bralec videl znotraj vozlišča.';

  @override
  String get howToWriteStep3Title => 'Dodajanje možnosti odločitve';

  @override
  String get howToWriteStep3Desc =>
      'Dodajte gumbe, kot sta \'Pojdi levo\', \'Pojdi desno\' za bralnik.';

  @override
  String get howToWriteStep4Title => 'Povežite vozlišča skupaj';

  @override
  String get howToWriteStep4Desc =>
      'Izberite, do katerega vozlišča vodi posamezna odločitev.';

  @override
  String get howToWriteStep5Title => 'Nastavite končne točke';

  @override
  String get howToWriteStep5Desc =>
      'Vozlišča, kjer se zgodba konča, označite kot \'Končno točko\'.';

  @override
  String get gotItClose => 'Razumem, blizu';

  @override
  String get totalNodes => 'Skupna vozlišča';

  @override
  String get endPoints => 'Končne točke';

  @override
  String get noChoiceNodes => 'Brez izbire';

  @override
  String get unlinkedOptions => 'Brez povezave';

  @override
  String get fullyLinked => 'Popolnoma povezan';

  @override
  String get missingLink => 'Manjka povezava';

  @override
  String get noOptions => 'Brez možnosti';

  @override
  String get endNode => 'Končno vozlišče';

  @override
  String get unlinked => 'Brez povezave';

  @override
  String get notSet => 'Ni nastavljeno';

  @override
  String nodeOptions(int count) {
    return 'Možnosti: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Ali ste prepričani, da želite izbrisati to vozlišče in njegove povezane možnosti?';

  @override
  String get treeStartNode => 'Zaženi vozlišče';

  @override
  String get treeNormalNode => 'Redno vozlišče';

  @override
  String get treeEndNode => 'Končno vozlišče';

  @override
  String get treeWarning => 'Manjka/napaka';

  @override
  String routeTo(String target) {
    return 'Cilj: $target';
  }

  @override
  String get nodeEditor => 'Urejevalnik vozlišč';

  @override
  String get addNode => 'Dodaj novo vozlišče';

  @override
  String get editNode => 'Uredi vozlišče';

  @override
  String get nodeTitle => 'Naslov vozlišča';

  @override
  String get nodeContent => 'Vsebina zgodbe';

  @override
  String get nodeTitleHint => 'Primer: Temni gozd';

  @override
  String get nodeContentHint =>
      'Kaj se zgodi v tem delu zgodbe? Opišite prizor ...';

  @override
  String get nodeIsEnd => 'Je to KONČNA točka?';

  @override
  String get nodeIsEndDesc =>
      'Če je izbrana, ni na voljo nobena možnost in zgodba se tukaj konča.';

  @override
  String get options => 'Možnosti';

  @override
  String get addOption => 'Dodaj možnost';

  @override
  String get optionTextHint => 'Primer: Pojdite globlje v gozd';

  @override
  String get targetNodeNotSet => 'Ciljno vozlišče ni nastavljeno';

  @override
  String targetNodeSet(String target) {
    return 'Cilj: $target';
  }

  @override
  String get selectTargetNode => 'Izberite ciljno vozlišče';

  @override
  String get nodeStartStart => 'Začni znova';

  @override
  String nodeTransitions(int count) {
    return 'Korak $count';
  }

  @override
  String get decisionRequired => 'Zahtevana odločitev:';

  @override
  String get noOptionForReader => 'Tukaj ni dodanih možnosti za bralca.';

  @override
  String get optionNotLinked =>
      'Ta možnost še ni povezana z nobenim vozliščem!';

  @override
  String get storyEnd => 'KONEC';

  @override
  String storyEndSteps(int count) {
    return 'Ta konec ste dosegli v $count korakih!';
  }

  @override
  String get storyEndChoices =>
      'Vaše odločitve so vas pripeljale do tega konca.';

  @override
  String get playAgainDiff => 'Igrajte znova z različnimi izbirami';

  @override
  String get badgeInteractive => 'INTERAKTIVNO';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'ZVOČNA KNJIGA';

  @override
  String get likeLoginRequired => 'Za všečkanje se morate prijaviti.';

  @override
  String get giftLoginRequired => 'Za pošiljanje darila se morate prijaviti.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Kovanci poslani avtorju! Hvala 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Darila ni bilo mogoče poslati: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Prišlo je do napake: $error';
  }

  @override
  String get targetNodeNotFound => 'Ciljno vozlišče ni bilo najdeno.';

  @override
  String get noDataFound => 'Ni podatkov.';

  @override
  String get goBack => 'Pojdi nazaj';

  @override
  String welcomeUser(String name) {
    return 'Dobrodošli, $name';
  }

  @override
  String get writeJourneyReady =>
      'Kaj lahko storite danes na svoji avtorski poti?';

  @override
  String get coAuthors => 'Soavtorji';

  @override
  String get addCoAuthor => 'Dodaj';

  @override
  String get noCoAuthorsYet => 'Soavtorjev še ni.';

  @override
  String get searchUserHint => 'Išči z uporabniškim imenom ...';

  @override
  String get coAuthorInviteTitle => 'Vabilo soavtorju';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName vas je dodal kot soavtorja zgodbe \'$senderName\'!';
  }

  @override
  String get unnamedStory => 'Neimenovana zgodba';

  @override
  String get anonymousWriter => 'pisatelj';

  @override
  String currentlyEditing(String name) {
    return 'Trenutno urejam: $name';
  }

  @override
  String get unnamedCoAuthor => 'Soavtor';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Priporočamo, da pustite vsaj 3 prosta poglavja za Codex Originals. Če bodo bralci uživali v prvih poglavjih, bodo želeli kupiti preostanek zgodbe.';

  @override
  String get swipeUpForNextCody => 'Povlecite navzgor za naslednji Cody\'s';

  @override
  String get featuresSection => 'ZNAČILNOSTI';

  @override
  String get codexWrapped => 'Kodeks zavit';

  @override
  String get codexWrappedDesc => 'Vaš letni povzetek branja';

  @override
  String get readingChallenges => 'Bralni izzivi';

  @override
  String get readingChallengesDesc => 'Postavite si bralne cilje';

  @override
  String get writingStreak => 'Writing Streak';

  @override
  String get writingStreakDesc => 'Spremljajte svojo vsakodnevno pisno navado';

  @override
  String get bookClubs => 'Knjižni klubi';

  @override
  String get bookClubsDesc => 'Preberite in razpravljajte skupaj';

  @override
  String get writingMarathon => 'Maraton pisanja';

  @override
  String get writingMarathonDesc => 'Dogodki v slogu NaNoWriMo';

  @override
  String get wrappedLoading => 'Če povzamemo vaše leto ...';

  @override
  String get wrappedNoData => 'Ni še dovolj podatkov';

  @override
  String get wrappedNoDataDesc =>
      'Nadaljujte z branjem in pisanjem, da odklenete svoj Codex Wrapped!';

  @override
  String get wrappedSwipe => 'Povlecite';

  @override
  String wrappedYourYear(int year) {
    return '$year je bilo vaše leto!';
  }

  @override
  String get wrappedStoriesRead => 'prebrane zgodbe';

  @override
  String get wrappedTopGenre => 'Vrhunski žanr';

  @override
  String get wrappedTopGenreDesc => 'Žanr, ki ti je ukradel srce';

  @override
  String get wrappedReadingTime => 'Skupni čas branja';

  @override
  String get wrappedReadingTimeDesc => 'ure potapljanja v zgodbe';

  @override
  String get wrappedWordsRead => 'Besedni maraton';

  @override
  String get wrappedWordsReadDesc => 'prebrane besede';

  @override
  String get wrappedWriterSoul => 'Pisateljeva duša';

  @override
  String get wrappedWriterSoulDesc => 'napisane besede';

  @override
  String wrappedPercentile(int percentile) {
    return 'Ste med najboljšimi $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Med bralci Codexa';

  @override
  String get wrappedLongestStreak => 'Najdaljši niz';

  @override
  String get wrappedLongestStreakDesc => 'zaporednih dni pisanja — super!';

  @override
  String get quizTitle => 'Kateri lik si?';

  @override
  String get quizDesc => 'Rešite osebnostni kviz!';

  @override
  String get quizYouAre => 'ti si ...';

  @override
  String quizShareText(String name) {
    return 'Dobil sem $name! Kateri lik si? #Kodeks';
  }

  @override
  String get quizChatBtn => 'Klepetajte';

  @override
  String get quoteStudioTitle => 'Kartica s ponudbo';

  @override
  String get quoteStudioShareBtn => 'Delite';

  @override
  String get quoteCardTitle => 'Kartica s ponudbo';

  @override
  String get quoteShare => 'Delite';

  @override
  String get challengesTitle => 'Bralni izzivi';

  @override
  String get challengesEmpty => 'Ni še postavljenih ciljev';

  @override
  String get challengesEmptyDesc =>
      'Postavite si bralne cilje, da povečate svojo motivacijo!';

  @override
  String get challengesAddGoal => 'Dodaj cilj';

  @override
  String get challengesPickGoal => 'Izberite cilj';

  @override
  String get challengesSetTarget => 'Nastavite si cilj';

  @override
  String challengesGoalSet(int target) {
    return 'Zastavljen cilj: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Bralni cilj';
  }

  @override
  String get challengeGenreExplorer => 'Raziskovalec žanrov';

  @override
  String get challengeNewAuthors => 'Odkritje novega avtorja';

  @override
  String get challengeReadingMarathon => 'Bralni maraton';

  @override
  String get challengeChapterHunter => 'Chapter Hunter';

  @override
  String get streakTitle => 'Writing Streak';

  @override
  String get streakDaysInRow => 'dni zapored';

  @override
  String streakLongest(int days) {
    return 'Najdaljši: $days dni';
  }

  @override
  String get streakCalendar => 'Pisanje koledarja';

  @override
  String get streakDailyGoal => 'Dnevni cilj';

  @override
  String get streakRecordStreak => 'Rekordni niz';

  @override
  String get streakFreezing => 'Streak zmrzuje!';

  @override
  String get streakFreezingDesc =>
      'Danes še niste pisali. Rešite svoj niz za 10 kovancev!';

  @override
  String get streakRescue => 'Reševanje';

  @override
  String get streakRescued => 'Streak rešen! 🔥';

  @override
  String get streakNotEnoughCoins => 'Ni dovolj kovancev';

  @override
  String get streakLessLabel => 'Manj';

  @override
  String get streakMoreLabel => 'več';

  @override
  String get streakWords => 'Besede';

  @override
  String get bookClubTitle => 'Knjižni klubi';

  @override
  String get bookClubDiscover => 'Odkrij';

  @override
  String get bookClubMine => 'Moji klubi';

  @override
  String get bookClubCreate => 'Ustvari klub';

  @override
  String get bookClubJoin => 'Pridruži se';

  @override
  String get bookClubJoined => 'Pridružil se je klubu! 🎉';

  @override
  String get bookClubCreated => 'Klub ustvarjen! 🎉';

  @override
  String get bookClubNoClubs => 'Klubov še ni. Ustvari prvega!';

  @override
  String get bookClubNoJoined => 'Pridružil se nisi še nobenemu klubu';

  @override
  String get bookClubName => 'Ime kluba';

  @override
  String get bookClubDescription => 'Opis';

  @override
  String get bookClubStoryId => 'ID zgodbe (neobvezno)';

  @override
  String bookClubMembers(int count) {
    return '$count članov';
  }

  @override
  String get liveReadingTitle => 'Branje v živo';

  @override
  String get liveLabel => 'V ŽIVO';

  @override
  String get liveListeners => 'poslušalci';

  @override
  String get liveYouAreReading => 'Ti bereš';

  @override
  String get liveYouAreListening => 'Poslušanje';

  @override
  String get liveReading => 'Ti bereš';

  @override
  String get liveListening => 'Poslušanje';

  @override
  String get liveWriteMsg => 'Napišite sporočilo ...';

  @override
  String get liveChatHint => 'Vnesite sporočilo ...';

  @override
  String get liveSessionEnded => 'Seja je končana';

  @override
  String get betaReaderTitle => 'Izberite Beta Readers';

  @override
  String get betaReaderInfo =>
      'Izbrani bralci lahko preberejo in komentirajo poglavje, preden je objavljeno. Izberete lahko do 5 oseb.';

  @override
  String betaReaderSend(int count) {
    return 'Pošlji ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Poslano beta bralcem $count! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Ni sledilcev';

  @override
  String get betaInviteTitle => '📝 Vabilo k branju različice beta';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Vabljeni k branju »$storyTitle« — $storyTitle, preden bo objavljen!';
  }

  @override
  String get marathonTitle => 'Maraton pisanja';

  @override
  String get marathonStyle => 'Slog NaNoWriMo';

  @override
  String get marathonActiveEvents => 'Aktivni dogodki';

  @override
  String get marathonLeaderboard => '🏆 Lestvica najboljših';

  @override
  String get marathonNoEvents => 'Trenutno ni aktivnih dogodkov';

  @override
  String get marathonComingSoon => 'Veliki maraton se začne novembra!';

  @override
  String get marathonJoin => 'Pridruži se';

  @override
  String marathonTargetWords(int target) {
    return 'Cilj: $target besed';
  }

  @override
  String get marathonJoined => 'Pridružili ste se maratonu! ✍️';

  @override
  String get marathonWords => 'besede';

  @override
  String marathonTarget(int count) {
    return 'Cilj: $count besed';
  }

  @override
  String marathonWordCount(int count) {
    return '$count besed';
  }

  @override
  String get giftChapterTitle => '🎁 Darilo za epizodo!';

  @override
  String get giftChapterPrice => 'Za 5 kovancev';

  @override
  String get giftSearchUser => 'Išči uporabnika ...';

  @override
  String get giftSendBtn => 'Pošlji 🎁';

  @override
  String get giftNotEnoughCoins => 'Ni dovolj kovancev';

  @override
  String get giftAlreadyOwned => 'Ta uporabnik je že lastnik tega poglavja';

  @override
  String get giftNotifTitle => '🎁 Darilo za poglavje!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender vam je podaril poglavje \"$sender\"!';
  }

  @override
  String get audioComments => 'Zvočni komentarji';

  @override
  String get audioCommentsRecord => 'Zapis';

  @override
  String get audioCommentsStop => 'Stop';

  @override
  String get audioCommentsEmpty => 'Zvočnih komentarjev še ni. Bodi prvi! 🎙️';

  @override
  String get audioCommentAdded => 'Dodan zvočni komentar!';

  @override
  String get spoilerLabel => '⚠️ Spojler — tapnite za razkritje';

  @override
  String purchaseBuyAll(int price) {
    return 'Kupi vse ($price kovanci)';
  }

  @override
  String get purchaseBuyAllDesc => 'Odkleni vsa poglavja hkrati';

  @override
  String get purchaseBuyAllTitle => 'Kupite vsa poglavja';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Odkleniti vsa poglavja za kovance $price? (20% popust!)';
  }

  @override
  String get purchaseBuyBtn => 'KUPITE';

  @override
  String get purchaseSuccess => 'Vsa poglavja so odklenjena! 🎉';

  @override
  String get pdfExportTitle => 'Prenesi kot PDF';

  @override
  String get pdfExportDesc => 'Preberite zgodbo brez povezave';

  @override
  String get pdfGenerating => 'Ustvarjanje PDF ...';

  @override
  String get pdfGenerateError => 'PDF-ja ni bilo mogoče ustvariti';

  @override
  String get voiceMappingTitle => 'Glasovno preslikavo';

  @override
  String get voiceMappingSave => 'Shrani';

  @override
  String get voiceMappingInfo =>
      'Za vsak znak izberite drug glas. Med branjem TTS bodo dialogi prebrani s preslikanim glasom.';

  @override
  String get voiceMappingSaved => 'Glasovne preslikave so shranjene! 🎙️';

  @override
  String get voiceMappingNarrator => 'Pripovedovalec';

  @override
  String get fanficLabel => 'Fan Fiction';

  @override
  String get fanficOriginalStory => 'Izvirna zgodba';

  @override
  String get fanficBadge => 'FAN FICTION';

  @override
  String get fanficCreateLabel => 'Je to fantazija?';

  @override
  String get fanficSelectOriginal => 'Izberite izvirno zgodbo';

  @override
  String get storyViews => 'Pogledi';

  @override
  String get storyLikes => 'Všeč mi je';

  @override
  String get storyStatus => 'Stanje';

  @override
  String get storyCompleted => 'Dokončano';

  @override
  String get storyOngoing => 'V teku';

  @override
  String get storyCopyright => 'Avtorske pravice';

  @override
  String get storyAllRightsReserved => 'Vse pravice pridržane';

  @override
  String get storyTargetAudience => 'Ciljna publika';

  @override
  String get storyGeneral => 'Splošno';

  @override
  String storyChapter(int num) {
    return 'Poglavje $num';
  }

  @override
  String get settingsLibrary => 'Knjižnica';

  @override
  String get editorPicksManagement => 'Uredniški izbor Upravljanje';

  @override
  String get editorPicksAddList => 'Dodaj seznam';

  @override
  String get editorPicksCreateNew => 'Ustvari novo';

  @override
  String get editorPicksShowOnHome => 'Prikaži na domači strani';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Ko je ta funkcija izklopljena, izbori ne bodo prikazani na domači strani.';

  @override
  String get editorPicksNoneYet => 'Urednikovih izbir še ni';

  @override
  String get editorPicksGetStarted =>
      'Začnite z »Dodaj seznam« ali »Ustvari nov«';

  @override
  String get editorPicksUntitled => 'Brez naslova';

  @override
  String get editorPicksUnknown => 'Neznano';

  @override
  String editorPicksStoryCount(int count) {
    return '$count zgodbe';
  }

  @override
  String get editorPicksDeactivate => 'Deaktiviraj';

  @override
  String get editorPicksActivate => 'Aktiviraj';

  @override
  String get editorPicksChangePriority => 'Spremeni prednost';

  @override
  String get editorPicksEdit => 'Uredi';

  @override
  String get editorPicksDeleteLabel => 'Izbriši';

  @override
  String get editorPicksPriorityHint => 'Prednost (višja = najvišja)';

  @override
  String get editorPicksCancel => 'PREKLIC';

  @override
  String get editorPicksSave => 'SHRANI';

  @override
  String get editorPicksDeleteTitle => 'Izbriši izbor';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '»$title« bo izbrisan. Ste prepričani?';
  }

  @override
  String get editorPicksDeleteButton => 'IZBRIŠI';

  @override
  String get editorPicksImportPublicLists => 'Uvozi javne sezname';

  @override
  String get editorPicksNoPublicLists => 'Ni javnih bralnih seznamov';

  @override
  String get editorPicksUnnamed => 'Neimenovano';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator zgodb';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '»$title« dodan urednikovim izbiram!';
  }

  @override
  String get editorPicksDefaultCurator => 'Uredniki Codexa';

  @override
  String get editorPicksNewPickTitle => 'Novi urednikov izbor';

  @override
  String get editorPicksTitleLabel => 'Naslov';

  @override
  String get editorPicksTitleHint => 'Za deževne dni...';

  @override
  String get editorPicksCuratorLabel => 'Ime urednika';

  @override
  String get editorPicksCoverUrlLabel => 'Naslovni URL (izbirno)';

  @override
  String get editorPicksTagsLabel => 'Oznake (ločene z vejicami)';

  @override
  String get editorPicksTagsHint => 'romantično, pustolovsko';

  @override
  String get editorPicksCreateButton => 'USTVARJANJE';

  @override
  String get editorPicksCreatedSuccess => 'Ustvarjen nov izbor!';

  @override
  String get editorPicksEditTitle => 'Uredi izbor';

  @override
  String get editorPicksCoverUrlShort => 'Naslovni URL';

  @override
  String get editorPicksTagsShortLabel => 'Oznake (vejica)';

  @override
  String get editorPicksUpdateButton => 'POSODOBITEV';

  @override
  String get editorPicksSectionTitle => 'Urednikov izbor';

  @override
  String get storyDnaTitle => 'Vaša zgodba DNK';

  @override
  String get storyDnaSubtitle => 'Vaše bralne navade';

  @override
  String get writerStories => 'Zgodbe';

  @override
  String get writerReads => 'bere';

  @override
  String get writerFollowers => 'Sledilci';

  @override
  String get searchInStories => 'Išči v zgodbah ...';

  @override
  String get collaboratorsTab => 'Sodelavci';

  @override
  String get quickActions => 'Hitra dejanja';

  @override
  String get previewAction => 'Predogled';

  @override
  String get finishAction => 'Končaj';

  @override
  String get continueAction => 'Nadaljuj';

  @override
  String get mapTab => 'Zemljevid';

  @override
  String get relationsTab => 'Odnosi';

  @override
  String get detailedAnalysis => 'Podrobna analiza';

  @override
  String get analyticsSubtitle =>
      'Odkrijte uspešnost svoje zgodbe in občinstvo.';

  @override
  String get editMetadata => 'Uredi metapodatke';

  @override
  String get markAsCompleted => 'Označi kot dokončano';

  @override
  String get markAsOngoing => 'Označi kot poteka';

  @override
  String get dangerZone => 'Nevarno območje';

  @override
  String get deleteStoryPermanently => 'Trajno izbriši zgodbo';

  @override
  String get globalRanking => 'GLOBALNA RAZvrstitev';

  @override
  String get newAudioChapterTitle => 'Novo zvočno poglavje';

  @override
  String get untitledStory => 'Brez naslova';

  @override
  String get anAuthor => 'Avtor';

  @override
  String get tapToContinue => 'Tapnite za nadaljevanje';

  @override
  String get deleteDraft => 'Izbriši osnutek';

  @override
  String get deleteDraftConfirm =>
      'Ali ste prepričani, da želite trajno izbrisati ta osnutek?';

  @override
  String get deleteAction => 'Izbriši';

  @override
  String get analysisTab => 'Analiza';

  @override
  String get notEnoughChaptersForAnalysis => 'Premalo poglavij za analizo.';

  @override
  String get engagementScore => 'Ocena zavzetosti';

  @override
  String get readingConsistency => 'Doslednost branja';

  @override
  String get chapterTransitionRate => 'Stopnja prehodov poglavij (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Upravljanje naročnine';

  @override
  String get mySubscribers => 'Moji naročniki';

  @override
  String get mySubscribersDesc => 'Oglejte si svoje naročnike';

  @override
  String get appearance => 'Videz';

  @override
  String get mySubscriptionsTitle => 'Moje naročnine';

  @override
  String get webVersionBeta => 'SPLETNA RAZLIČICA (BETA)';

  @override
  String get webServer => 'spletni strežnik';

  @override
  String webServerRunning(String url) {
    return 'Teče: $url';
  }

  @override
  String get webServerDesc => 'Pišite svoje zgodbe iz namiznega brskalnika';

  @override
  String get addressCopied => 'Naslov kopiran v odložišče!';

  @override
  String get webVersionTitle => 'Spletna različica Codexa';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'Spletna različica Codexa je trenutno v beta fazi in se aktivno razvija. Ta funkcija je na voljo izključno avtorjem, ki uporabljajo aplikacijo.';

  @override
  String get whyWebVersion => 'Zakaj spletna različica?';

  @override
  String get webFeature1 =>
      'Udobno pišite na velikem zaslonu — uporabite širok zaslon namizja in polno tipkovnico, da svoje zgodbe pišete veliko bolj učinkovito.';

  @override
  String get webFeature2 =>
      'Takojšnja sinhronizacija — vse, kar napišete v telefonu ali spletu, se takoj prikaže na drugi platformi.';

  @override
  String get webFeature3 =>
      'Profesionalna pisateljska izkušnja — dvignite svojo avtorsko izkušnjo na višjo raven s širšim urejevalnikom, napredno orodno vrstico in namizju prilagojenim vmesnikom.';

  @override
  String get connectionInfo => 'Informacije o povezavi';

  @override
  String get connectionDesc =>
      'Odprite zgornji naslov v brskalniku vašega računalnika. Vaš telefon in računalnik morata biti v istem omrežju Wi-Fi.';

  @override
  String get betaWarning =>
      'Nekatere funkcije so lahko med različico beta omejene ali pa lahko pride do nepričakovanih napak. Podpira 13 različnih jezikov, vendar morda manjkajo prevodi. Vaše povratne informacije so za nas zelo dragocene.';

  @override
  String get okButton => 'OK';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeLight => 'Svetloba';

  @override
  String get themeDark => 'Temno';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get chooseTheme => 'Izberite temo';

  @override
  String get followDeviceSetting => 'Sledite nastavitvam naprave';

  @override
  String get brightTheme => 'Svetla tema';

  @override
  String get darkThemeDesc => 'Temna tema';

  @override
  String get wrappedTotalReadTime => 'Skupni čas branja';

  @override
  String get wrappedReadHoursDesc => 'ure potopila v zgodbe';

  @override
  String get wrappedWordMarathon => 'Besedni maraton';

  @override
  String get wrappedAuthorSoul => 'Avtorska duša';

  @override
  String get wrappedWordsWrittenDesc => 'napisane besede';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Vrh $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Med bralci Codexa';

  @override
  String wrappedStreakDays(int days) {
    return '$days dni';
  }

  @override
  String get wrappedStreakDesc => 'napisal zaporedno — neverjetno!';

  @override
  String get wrappedKeepExploring => 'Raziskujte naprej!';

  @override
  String get challengeYearlyBooksDesc => 'Koliko zgodb boste prebrali letos?';

  @override
  String get challengeMonthlyGenres => 'Raziskovalec žanrov';

  @override
  String get challengeMonthlyGenresDesc =>
      'Ta mesec preberite zgodbe v različnih žanrih';

  @override
  String get challengeNewAuthorsDesc => 'Letos odkrijte nove avtorje';

  @override
  String get challengeReadingHours => 'Bralni maraton';

  @override
  String get challengeReadingHoursDesc => 'Koliko ur boste brali letos?';

  @override
  String get challengeChaptersRead => 'Chapter Hunter';

  @override
  String get challengeChaptersReadDesc =>
      'Koliko poglavij boste dokončali letos?';

  @override
  String get challengeTypeTitle1 => 'Letni bralni cilj';

  @override
  String get challengeTypeTitle2 => 'Raziskovalec žanrov';

  @override
  String get challengeTypeTitle3 => 'Odkritje novega avtorja';

  @override
  String get challengeTypeTitle4 => 'Bralni maraton';

  @override
  String get challengeTypeTitle5 => 'Chapter Hunter';

  @override
  String get challengeTypeDesc1 => 'brati zgodbe';

  @override
  String get challengeTypeDesc2 => 'odkrijte različne žanre';

  @override
  String get challengeTypeDesc3 => 'odkrivati nove avtorje';

  @override
  String get challengeTypeDesc4 => 'branje ur';

  @override
  String get challengeTypeDesc5 => 'končati poglavja';

  @override
  String get bookClubNotStarted => 'Še ni začelo';

  @override
  String get bookClubDefaultName => 'Knjižni klub';

  @override
  String get bookClubWeek1 => '1. teden';

  @override
  String get challengeDefault => 'izziv';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Tipkanje ...';

  @override
  String get startChatConversation =>
      'Pošljite prvo sporočilo, da začnete pogovor.';

  @override
  String get chatBubblePost => 'Objavi';

  @override
  String get chatBubblePostNotFound => 'Objava ni bila najdena';

  @override
  String get chatBubbleAnonymous => 'Anonimno';

  @override
  String get chatBubbleStory => 'Zgodba';

  @override
  String get chatBubbleRead => 'Preberi';

  @override
  String get errorLoadingContent => 'Napaka pri nalaganju vsebine.';

  @override
  String get newLikeTitle => 'Novo všečkanje!';

  @override
  String chapterWithNumber(int number) {
    return 'Poglavje $number';
  }

  @override
  String get nextChapter => 'NASLEDNJE POGLAVJE';

  @override
  String get prevChapter => 'PREJŠNJE POGLAVJE';

  @override
  String get shareSelectedText => 'Skupna raba izbranega besedila';

  @override
  String get selectTextFirst => 'Najprej izberite besedilo';

  @override
  String get shareAsDiscussionDescription => 'Delite kot objavo v razpravah';

  @override
  String get shareStoryToFriendDescription => 'Pošlji zgodbo kot sporočilo';

  @override
  String get selectTextToShare => 'Izberite besedilo za skupno rabo';

  @override
  String get autoArrange => 'Samodejno razporedi';

  @override
  String get factionPowerInfluence => 'Vrednote moči in vpliva';

  @override
  String get factionPower => 'Moč';

  @override
  String get factionInfluence => 'Vpliv';

  @override
  String get factionLeader => 'Vodja frakcije';

  @override
  String get factionLeaderRole => 'Vodja';

  @override
  String get factionNoLeaderSelected => 'Noben vodja ni izbran';

  @override
  String get factionNoLeader => 'Brez vodje';

  @override
  String get factionNoMembers => 'V tej frakciji še ni članov.';

  @override
  String factionPowerPercent(String value) {
    return 'Moč frakcije: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Vpliv: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Vodja: $name';
  }

  @override
  String get factionPowerLabel => 'Moč';

  @override
  String get factionInfluenceLabel => 'Vpliv';

  @override
  String get timelineDateLabel => 'Datum/čas';

  @override
  String get mapLoadError =>
      'Zemljevida ni bilo mogoče naložiti (CORS / omrežje)';

  @override
  String get mapCartographyPanel => 'KARTOGRAFSKA PLOŠČA';

  @override
  String get mapAllLocations => 'Vse lokacije';

  @override
  String get mapNoLocationsFound => 'Ni najdenih lokacij.';

  @override
  String get mapPinLocationType => 'Vrsta lokacije';

  @override
  String get mapPinDefault => 'Standardna točka';

  @override
  String get mapPinCastle => 'Grad / Trdnjava';

  @override
  String get mapPinCity => 'Mesto / Naselje';

  @override
  String get mapPinForest => 'Gozd / regija';

  @override
  String get mapPinDungeon => 'Ječa / klet';

  @override
  String get mapPinTemple => 'Tempelj / sveto območje';

  @override
  String get relationTreeView => 'Družinsko drevo';

  @override
  String get relationNetworkView => 'Relacijska mreža';

  @override
  String generationLevel(int level) {
    return 'Generacija $level';
  }

  @override
  String get spouse => 'Zakonec';

  @override
  String get siblings => 'Bratje in sestre';

  @override
  String get descendants => 'Potomci';

  @override
  String get ancestors => 'Predniki';

  @override
  String get familyTreeTab => 'Družinsko drevo';

  @override
  String get moreFamilyTrees => 'več';

  @override
  String get createFamilyTree => 'Ustvari družinsko drevo';

  @override
  String get familyTreeName => 'Priimek';

  @override
  String get familyTreeNameHint => 'npr. Družina Crawley';

  @override
  String get addFamilyMember => 'Dodaj člana';

  @override
  String get editFamilyMember => 'Uredi člana';

  @override
  String get memberName => 'Ime';

  @override
  String get memberNameHint => 'Vnesite ime osebe';

  @override
  String get relatedTo => 'Povezano z';

  @override
  String get relationLabelTitle => 'Razmerje';

  @override
  String get relationLabelHint => 'npr. Sin, hči, zakonec, vnuk ...';

  @override
  String get familyFounder => 'Ustanovitelj družine';

  @override
  String get noFamilyTreesYet => 'Ni še izdelanega družinskega drevesa.';

  @override
  String get noMembersYet =>
      'V tem drevesu še ni članov.\nZačnite z dodajanjem ustanovitelja.';

  @override
  String get deleteFamilyTree => 'Izbriši družinsko drevo';

  @override
  String get deleteMember => 'Izbriši člana';

  @override
  String get familyTreeDeleteConfirm =>
      'Ali ste prepričani, da želite izbrisati to družinsko drevo in vse njegove člane?';

  @override
  String get memberDeleteConfirm =>
      'Ali ste prepričani, da želite izbrisati tega člana?';

  @override
  String get familyTreeCreated => 'Izdelano družinsko drevo.';

  @override
  String get selectNone => 'Brez (korenski prednik)';

  @override
  String get founderLabel => 'Ustanovitelj';

  @override
  String get swipeUpDiscover => 'Povlecite navzgor, da odkrijete';

  @override
  String get postSaved => 'Objava shranjena!';

  @override
  String get postUnsaved => 'Objava odstranjena iz shranjenih.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Dnevni potegi v levo: $count';
  }

  @override
  String get matchEveryone => 'Vsi';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Skupni interes: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Skupni fikcioni okus ✍️';

  @override
  String get authorCompatibility => 'Združljivost z avtorjem ✨';

  @override
  String get itsAMatch => 'TEKMA JE! 🎉';

  @override
  String get icebreakerPrompt =>
      'Ledolomilec: Vprašaj jih:\n\"Kaj vas pri pisanju najbolj navdihuje?\" ✍️';

  @override
  String get addBook => 'Dodaj knjigo';

  @override
  String get matchProfilePreviewReason => 'Predogled profila ✨';

  @override
  String get profileDefaultName => 'Ime';

  @override
  String get genrePsychology => 'Psihologija';

  @override
  String get genrePersonalGrowth => 'Osebna rast';

  @override
  String get focusModeTitle => 'Način ostrenja (Pomodoro)';

  @override
  String get focusModeTooltip => 'Način ostrenja (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Določite čas branja in ostanite osredotočeni. Ko se čas izteče, si boste prislužili 25 XP!';

  @override
  String get focusModeComplete =>
      'Uspešno ste zaključili način osredotočenosti! Zaslužili ste 25 XP.';

  @override
  String get focusModeCongrats => 'čestitke!';

  @override
  String get focusModeClose => 'Zapri';

  @override
  String get focusModePause => 'Premor';

  @override
  String get focusModeResume => 'Nadaljevanje';

  @override
  String get focusModeStop => 'Stop';

  @override
  String get focusModeTestLabel => '10 s (testni način)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Min';
  }

  @override
  String get messagesTab => 'Sporočila';

  @override
  String get newDiscussion => 'NOVA RAZPRAVA';

  @override
  String get filters => 'FILTRI';

  @override
  String get allPosts => 'Vse objave';

  @override
  String get popularTopics => 'Priljubljene teme';

  @override
  String get myPosts => 'Moje objave';

  @override
  String get communityFeed => 'Vir skupnosti';

  @override
  String get searchDiscussionsHint => 'Iskanje razprav ...';

  @override
  String get popupAnnouncements => 'Pojavna obvestila';

  @override
  String get popupAnnouncementsDesc =>
      'Upravljajte pojavna okna z obvestili po meri, prikazana uporabnikom ob zagonu aplikacije in spleta.';

  @override
  String get newPopupAnnouncement => 'Novo pojavno obvestilo';

  @override
  String get editPopupAnnouncement => 'Uredi obvestilo';

  @override
  String get popupTitle => 'Naslov obvestila';

  @override
  String get popupMessage => 'Napovedno sporočilo';

  @override
  String get popupImageUrl => 'URL slike pasice (izbirno)';

  @override
  String get popupButtonText => 'Besedilo gumba';

  @override
  String get popupActionUrl => 'Povezava do dejanja (URL – neobvezno)';

  @override
  String get popupActiveDays => 'Trajanje prikaza';

  @override
  String get popupPlatform => 'Ciljna platforma';

  @override
  String get popupAllPlatforms => 'Vse platforme';

  @override
  String get popupOnlyMobile => 'Samo mobilni';

  @override
  String get popupOnlyWeb => 'Samo splet';

  @override
  String get popupPublishNow => 'Objavi zdaj';

  @override
  String get popupAutoTranslateAll => 'Prevedi v vse jezike';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Uspešno samodejno prevedeno v 13 jezikov! Preverite zavihke za pregled.';

  @override
  String get popupPreview => 'Predogled';

  @override
  String get popupPreviewMode => 'Način predogleda (skrbniški preizkus)';

  @override
  String get popupStatistics => 'Statistika';

  @override
  String get popupViews => 'Pogledi';

  @override
  String get popupClicks => 'Kliki';

  @override
  String get popupCtr => 'Razmerje med prikazi in kliki (CTR)';

  @override
  String get popupRemainingDays => 'Preostalo trajanje';

  @override
  String get popupUnlimited => 'Neomejeno / Neomejeno';

  @override
  String get popupResetStats => 'Ponastavi statistiko';

  @override
  String get popupDeleteConfirm =>
      'Ali ste prepričani, da želite izbrisati to obvestilo?';

  @override
  String get popupResetStatsConfirm =>
      'Ali ste prepričani, da želite ponastaviti statistične števce?';

  @override
  String get popupNoAnnouncements => 'Dodana še niso nobena pojavna obvestila.';

  @override
  String get popupInspectNow => 'Preglejte zdaj';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Če se želite naročiti na avtorja in dostopati do premium vsebin, uporabite mobilno aplikacijo Codex.';

  @override
  String get subscriptionRequiredNotice =>
      'Prijava za naročnino ni odobrena ali aktivna.';

  @override
  String get directMessages => 'Neposredna sporočila';

  @override
  String get selectChatToStart =>
      'Izberite pogovor s seznama, da začnete klepetati.';

  @override
  String get searchChats => 'Iskanje klepetov ali uporabnikov ...';

  @override
  String get typeYourMessage => 'Vnesite sporočilo ...';

  @override
  String get onlineNow => 'Na spletu';

  @override
  String get adminPortal => 'Administratorski portal Codex';

  @override
  String get adminPortalSubtitle =>
      'Celoten center za upravljanje sistema, vsebine in uporabnikov';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Izbriši zgodbo';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Pošilja obvestila o rožicah emoji glede na jezik naprave uporabnikov.';

  @override
  String get profilBasariylaTamamlandi => 'Profil je uspešno zaključen!';

  @override
  String get yetkisizErisim => '⛔ NEPOOBLAŠČEN DOSTOP';

  @override
  String get yeniHikayeBaslat => 'Začni novo zgodbo';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Velika slika, ki se bo pojavila na vrhu vašega profila. Priporočeno: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Poslano obvestilo štetju uporabnikov!';

  @override
  String get buHikayeYetiskinIcerik => 'Ta zgodba vsebuje vsebino za odrasle.';

  @override
  String get gider => 'STROŠEK';

  @override
  String get dugumKaydedildi => 'Vozlišče je shranjeno.';

  @override
  String get str1Bolum => '1 epizoda';

  @override
  String get yeniBolumYaz => 'Napišite novo poglavje';

  @override
  String get hikayeYayinlansinMi => 'Objaviti zgodbo?';

  @override
  String get kanalBulunamadi => 'Kanala ni mogoče najti.';

  @override
  String get str7Gun1Hafta => '7 dni (1 teden)';

  @override
  String get hataNexterror => 'Napaka: next.error';

  @override
  String get paraKazanmaSatinAlma =>
      'Služenje denarja, nakupovanje in odgovornosti';

  @override
  String get istatistiklerSifirlandi => 'Statistika je bila ponastavljena.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Še ni komentarjev.\\nKomentirajte prvi!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Prostoročno pametno drsenje';

  @override
  String get bolumBasligiYazin => 'Napišite naslov razdelka ...';

  @override
  String get hikayeyiSil1 => 'IZBRIŠI ZGODBO';

  @override
  String get bosBolumEkle => 'Dodaj prazen razdelek';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Svoji zgodbi ne morete poslati daril!';

  @override
  String get ortalamaOkumaSuresi => 'POVPREČNI ČAS BRANJA';

  @override
  String get kapakFotografiGuncellendi => 'Posodobljena naslovna fotografija!';

  @override
  String get buHikayeIcinHediye =>
      'Funkcija pošiljanja daril ni aktivna za to zgodbo.';

  @override
  String get henuzTartismaBulunmuyor => 'Razprav še ni.';

  @override
  String get girisYapmalisiniz => 'Morate se prijaviti.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Čarovnik je pripravil vašo avanturo!';

  @override
  String get magazaUrunIdSku => 'ID izdelka trgovine (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'POŠLJI OBVESTILO VSEM UPORABNIKOM';

  @override
  String get bolumleriYonet => 'Upravljanje razdelkov';

  @override
  String get girisYapmanizGerekiyor => 'Morate se prijaviti';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Ko dodate vozlišča, bo zemljevid ustvarjen samodejno.';

  @override
  String get islemYapiliyor => 'Transakcija v teku ...';

  @override
  String get ulkeDagilimi => '🌍 DISTRIBUCIJA PO DRŽAVAH';

  @override
  String get tarihformatdatedata => 'DATUM: _formatDate(data[';

  @override
  String get metinKopyalandi => 'Besedilo je kopirano';

  @override
  String get secenekI1Orn => 'Možnost i + 1 (Primer: Premakni levo)';

  @override
  String get profilFotografi => 'Profilna fotografija';

  @override
  String get sonGuncellenen => 'Nazadnje posodobljeno';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'Zvočna datoteka je bila uspešno naložena.';

  @override
  String get buyut => 'povečati';

  @override
  String get hikayeBasariylaSilindi => 'Zgodba je bila uspešno izbrisana.';

  @override
  String get henuzKullaniciDilVerisi => 'Podatkov o jeziku uporabnika še ni.';

  @override
  String get codexYoneticiKonsolu => 'Administratorska konzola Codex';

  @override
  String get str30Gun1Ay => '30 dni (1 mesec)';

  @override
  String get sesEsleme => 'Glasovno ujemanje';

  @override
  String get pleaseSelectAChannel => 'Izberite sliko kanala';

  @override
  String get coinMiktari => 'ZNESEK KOVANCEV';

  @override
  String get siralamayiGuncelle => 'Posodobi uvrstitev';

  @override
  String get str2026CodexTumHaklari => '© 2026 Codex. Vse pravice pridržane.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Vaš glas je bil uspešno evidentiran! Usoda zgodbe se ugotavlja.';

  @override
  String get gelir => 'DOHODEK';

  @override
  String get birMesajYazinGondermek =>
      'Vnesite sporočilo ... (Enter za pošiljanje, Shift+Enter za novo vrstico)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Upravljajte varnost svojega računa in uporabniške nastavitve.';

  @override
  String get profilFotografiGuncellendi =>
      'Fotografija profila je posodobljena!';

  @override
  String get profiliGor => 'Glejte Profil';

  @override
  String get gelismisOzellikler => 'NAPREDNE ZNAČILNOSTI';

  @override
  String get sekmeBulunamadi => 'Zavihka ni mogoče najti';

  @override
  String get appleGirisHatasiE => 'Napaka pri prijavi v Apple: e';

  @override
  String get profiliGoruntule => 'Ogled profila';

  @override
  String get detayIcinTikla => 'Kliknite za podrobnosti';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Vklop/izklop funkcij AI za vse uporabnike.';

  @override
  String get str1BuradanBasla => '1. ZAČNITE TUKAJ';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Ali ste prepričani, da se želite odjaviti iz svojega računa?';

  @override
  String get ornekAlintiEkle => '🎲 Dodajte vzorčno ponudbo';

  @override
  String get str3Gun => '3 dni';

  @override
  String get hikayeDallanmaHaritasi => 'Zemljevid razvejanja zgodbe';

  @override
  String get enCokOkunan10 => '10 najbolj branih zgodb';

  @override
  String get yazarVeyaKullaniciAra => 'Iskanje avtorja ali uporabnika ...';

  @override
  String get buyuMaceraOkulVe =>
      'Čarovnija, pustolovščina, šola in poglobljena vesolja';

  @override
  String get ornCodex32Buyuk => 'Primer: večja posodobitev Codexa 3.2!';

  @override
  String get yeniBolumOlusturVe => 'Ustvarite in namestite novo particijo';

  @override
  String get otomatikTaslakOlusturur => 'Samodejno ustvari osnutke';

  @override
  String get yorumunuzuYazin => 'Napišite svoj komentar...';

  @override
  String get lutfenBirHikayeSecin => 'Prosim izberite zgodbo.';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'Objavite kot plačano zgodbo';

  @override
  String get degistir => 'spremeniti';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Poslano obvestilo za štetje uporabnikov v jezikih [izbrani jezik]!';

  @override
  String get oynatilacakDosyaBulunamadi => 'Ni datotek za predvajanje';

  @override
  String get yoneticiPaneliniAc => 'Odprite skrbniško ploščo';

  @override
  String get siralama => 'Ureditev';

  @override
  String get henuzMesajinizYok => 'Nimate še nobenega sporočila';

  @override
  String get str10801620Onerilir => 'Priporočena ločljivost 1080×1620';

  @override
  String get okumaHizi => 'Hitrost branja';

  @override
  String get lutfenEnAzBir =>
      'Izpolnite naslov in besedilo objave v vsaj enem jeziku.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Napotitvena povezava (URL – skupno za vse jezike)';

  @override
  String get str14Gun2Hafta => '14 dni (2 tedna)';

  @override
  String get str10Bolum => '10 epizod';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'Podatkov o spolu še ni.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Pravila platforme, pogoji uporabe in pravilniki o zasebnosti.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Okrogel avatar, ki se bo pojavil v vaših zgodbah in komentarjih.';

  @override
  String get sehirDagilimi => '🏙️ MESTNA DISTRIBUCIJA';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Pošlje obvestilo vsem uporabnikom.';

  @override
  String get tumHayaletVerileriSiler =>
      'Izbriše vse dvoumne podatke in sinhronizira števce z resničnimi podatki.';

  @override
  String get altin => 'zlato';

  @override
  String get enCokBegenilen => 'Najbolj všeč';

  @override
  String get magazaUrunId => 'ID IZDELKA STORE';

  @override
  String get enFazla2Secenek => 'Največ 2 možnosti';

  @override
  String get kisaBirAltNot => 'Dodate lahko kratko opombo ali kontekst.';

  @override
  String get kapakResmiSec => 'Izberite naslovno sliko';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Besedilo obvestila, ki bo prikazano uporabnikom ...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Ali ste prepričani, da želite izbrisati ta razdelek? Tega dejanja ni mogoče razveljaviti.';

  @override
  String get nasilYapilir => 'Kako?';

  @override
  String get dileOzelBildirim => 'POSEBNO OBVESTILO ZA JEZIK';

  @override
  String get fotografYuklenemediE => 'Nalaganje fotografije ni uspelo: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Ustvarjen in povezan nov razdelek: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Na kanal še ni bilo poslano nobeno sporočilo.';

  @override
  String get ozelBirArkaPlan =>
      'Naložite fotografijo ozadja po meri ali prilagodite barvne prelive.';

  @override
  String get yeniDuyuru => 'NOVA OBJAVA';

  @override
  String get str90Gun3Ay => '90 dni (3 meseci)';

  @override
  String get duyuruSilindi => 'Obvestilo je izbrisano.';

  @override
  String get hataSnapshoterror => 'Napaka: snapshot.error';

  @override
  String get yorumGonderilemedi => 'Komentarja ni bilo mogoče poslati.';

  @override
  String get duyuruyuSil => 'Izbriši obvestilo';

  @override
  String get buHikayeyeIlkYorumu => 'Bodite prvi, ki bo komentiral to zgodbo!';

  @override
  String get ilkBolumuYaz => 'Napišite prvo poglavje';

  @override
  String get gelismisDuzenleyici => 'Napredni urejevalnik';

  @override
  String get bildirimIcerigi => 'Vsebina obvestila';

  @override
  String get bolumBasligi => 'Naslov razdelka ...';

  @override
  String get buHikayeninTelifHaklari =>
      'Avtorske pravice te zgodbe pripadajo meni.';

  @override
  String get coinMiktari1 => 'Količina kovancev';

  @override
  String get sesEslemeleriKaydedildi => 'Posneta glasovna ujemanja!';

  @override
  String get str3YazarNotuAciklama => '3. Avtorjeva opomba / opis (neobvezno)';

  @override
  String get kirpBaslangic => 'Trim Start';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Zaslužite denar s svojimi deli, povečajte status avtorja in sodelujte na dogodkih.';

  @override
  String get enCokOkunan => 'Najbolj brano';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Večjezično pojavno obvestilo je uspešno objavljeno!';

  @override
  String get sesliOkumaTts => 'Branje na glas (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (currencySym)';

  @override
  String get onizleTest => 'Predogled (test)';

  @override
  String get ceviriHatasiE => 'Napaka pri prevodu: e';

  @override
  String get hataE => 'Napaka: e';

  @override
  String get sesDosyasiSecilirkenHata => 'Napaka pri izbiri zvočne datoteke: e';

  @override
  String get konumAlinamadiE => 'Lokacije ni bilo mogoče pridobiti: e';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'Popravila shranijo podatke o zaporedju.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Uspešno dostavljeno vsem uporabnikom.';

  @override
  String get anaSayfayaDon => 'Nazaj na domačo stran';

  @override
  String get yeniSohbetBaslat => 'Začni nov klepet';

  @override
  String get satis => 'PRODAJA';

  @override
  String get vazgec => 'Prekliči';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Napišite udaren stavek ali citat, ki bo pritegnil pozornost bralcev.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Nadgradite za izkušnjo brez oglasov, ekskluzivne epizode in več.';

  @override
  String get koleksiyonAdi => 'Ime zbirke ...';

  @override
  String get yeniYorum => 'Nov komentar';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Vaša zgodba bo postala vidna bralcem. Želite nadaljevati?';

  @override
  String get kucult => 'zmanjšati';

  @override
  String get sistemOnarildiResult => '✅ Sistem popravljen: rezultat [';

  @override
  String get topluSistemMesaji => 'Množično sistemsko sporočilo';

  @override
  String get str365Gun1Yil => '365 dni (1 leto)';

  @override
  String get burasiHenuzBaglanmadi => 'To mesto še ni povezano!';

  @override
  String get dileOzelTopluBildirim => 'Množično obvestilo za določen jezik';

  @override
  String get mesajIcerigi => 'Vsebina sporočila';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Epizode, ki jih lahko poslušate od mojstrskih glasovnih igralcev';

  @override
  String get ayarlarYakindaEklenecek => 'Nastavitve bodo dodane kmalu';

  @override
  String get simdiYukselt => 'NADGRADITE ZDAJ';

  @override
  String get yorumBegenisi => 'Všečki komentarjev';

  @override
  String get oynatmaHatasiE => 'Napaka pri predvajanju: e';

  @override
  String get gorselAfisUrlIstege => 'URL slike/pasice (izbirno – običajno)';

  @override
  String get hemenBaslayalim => 'Začnimo zdaj!';

  @override
  String get gecersizGorselUrl => '⚠️ Neveljaven URL slike';

  @override
  String get ileri => 'Naprej';

  @override
  String get gumus => 'Srebrna';

  @override
  String get yazarlar => 'Avtorji';

  @override
  String get siteyeDon => 'Nazaj na spletno mesto';

  @override
  String get destekYaniti => 'Odziv podpore';

  @override
  String get kesifAkisindaAlintiPaylasin => 'Delite citate v viru odkrivanja';

  @override
  String get str1HikayeBaglantisiIstege => '1. Povezava do zgodbe (neobvezno)';

  @override
  String get usernameStreakGunSeri =>
      '@uporabniško ime • 🔥 streak day serija • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Samodejno podaljšuje mesečno';

  @override
  String get ornIncele => 'Primer: pregled';

  @override
  String get yetiskinIcerik18 => 'Vsebina za odrasle (18+)';

  @override
  String get yorumunuzGonderildi => 'Vaš komentar je bil poslan!';

  @override
  String get baskaBirHikayedenIlham => 'Navdihnjena z drugo zgodbo';

  @override
  String get baslikVeIcerikBos => 'Naslov in vsebina ne smeta biti prazna!';

  @override
  String get lutfenOnceBirDilde =>
      'Najprej napišite naslov in sporočilo v enem jeziku, nato pa samodejno prevedite.';

  @override
  String get herkeseGonder => 'POŠLJI VSEM';

  @override
  String get kapakFotografi => 'Naslovna fotografija';

  @override
  String get cikar => 'OBRESTI';

  @override
  String get henuzYasVerisiBulunmuyor => 'Podatkov o starosti še ni.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Naslov (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'Prosimo, vnesite citat ali dražilno besedilo.';

  @override
  String get mesajiniz => 'Vaše sporočilo...';

  @override
  String get hataOlustuE => 'Prišlo je do napake: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Obvestila se pošiljajo...';

  @override
  String get yalnizcaCodex => 'Samo kodeks';

  @override
  String get toplulugunEnCokOkudugu =>
      'Zgodbe, ki jih skupnost največ bere in govori';

  @override
  String get ortakliktanCikar => 'Izstop iz partnerstva';

  @override
  String get bolumKaydedildi => 'Epizoda posneta';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Dostopajte do orodij za upravljanje sistema, moderiranje, finance in predstavitev.';

  @override
  String get alintilandi => 'Citirano';

  @override
  String get dahaFazlaGor => 'Poglej več';

  @override
  String get sihirbazlaBaslaGiris2 => 'Začni s čarovnikom (uvod + 2 konca)';

  @override
  String get str1Gun => '1 dan';

  @override
  String get gorselGonder => 'Pošlji sliko';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'NI NA ČAKANJU PRIJAV ZA NAROČNIŠTVO.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Zvočne zgodbe in pripovedi';

  @override
  String get bolumSilindi => 'Razdelek izbrisan';

  @override
  String get ornHarikaHaber => 'Primer: Odlične novice! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Opišite svojo zgodbo in jo delite s svetom';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Odkrijte, napišite in delite svoje zgodbe.';

  @override
  String get hikayeyiGoruntule => 'Ogled zgodbe';

  @override
  String get bildirimBasligi => 'Naslov obvestila';

  @override
  String get ornYeniBolumYayinlandi =>
      'Primer: Izšla je nova epizoda, preberite jo zdaj! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari => 'Novi sijajni pisci skupnosti';

  @override
  String get silinecek => 'Bo izbrisano';

  @override
  String get buPaneleErismekIcin =>
      'Za dostop do te plošče se morate prijaviti.';

  @override
  String get str2AlintiTeaserMetni => '2. Citat in zbadljivo besedilo';

  @override
  String get henuzAktifOkurVerisi => 'Podatkov o aktivnem bralcu še ni.';

  @override
  String get tirnakIcineAl => '❝ Podajte med narekovaje';

  @override
  String get ornBolum4 => 'Primer: 4. poglavje';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ Posodobljeno večjezično obvestilo!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ število uporabnikov posodobljenih, popravljen manjkajoči profil!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Skriti biseri z visokimi rezultati, ki čakajo, da jih odkrijete';

  @override
  String get fiyat => 'CENA (\\)';

  @override
  String get kirpBitisSil => 'Trim End (Delete)';

  @override
  String get kapsamliSistemOnarimi => 'Celovito popravilo sistema';

  @override
  String get romanVeyaOykuKurgusu => 'Ustvarite roman ali kratko zgodbo';

  @override
  String get str4GorselDegradeTasarimi =>
      '4. Vizualno in gradientno oblikovanje';

  @override
  String get henuzBolumEklenmemis => 'Nobeno poglavje še ni bilo dodano.';

  @override
  String get lutfenBirAlintiVeya1 => 'Prosimo, napišite citat ali razlago.';

  @override
  String get teaserPaylas => 'Delite zbadljivko';

  @override
  String get monetizationAndResponsibilities =>
      'Služenje denarja, nakupovanje in odgovornosti';

  @override
  String get voiceMappingsSaved => 'Posneta glasovna ujemanja!';

  @override
  String get storyLinkOptional => '1. Povezava do zgodbe (neobvezno)';

  @override
  String get quoteTeaserTextTitle => '2. Citat in zbadljivo besedilo';

  @override
  String get writeCatchySentenceOrQuote =>
      'Napišite udaren stavek ali citat, ki bo pritegnil pozornost bralcev.';

  @override
  String get authorNoteOptional => '3. Avtorjeva opomba / opis (neobvezno)';

  @override
  String get addShortNoteOrContext =>
      'Dodate lahko kratko opombo ali kontekst.';

  @override
  String get imageAndGradientDesign => '4. Vizualno in gradientno oblikovanje';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Naložite fotografijo ozadja po meri ali prilagodite barvne prelive.';

  @override
  String get copyrightBelongsToMe =>
      'Avtorske pravice te zgodbe pripadajo meni.';

  @override
  String get matureContent18 => 'Vsebina za odrasle (18+)';

  @override
  String get storyContainsMatureContent =>
      'Ta zgodba vsebuje vsebino za odrasle.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Ekskluzivna serija, ki jo lahko berete samo na Codexu';

  @override
  String get mostReadAndDiscussedStories =>
      'Zgodbe, ki jih skupnost največ bere in govori';

  @override
  String get top10ReadStories => '10 najbolj branih zgodb';

  @override
  String get audioStoriesAndNarrations => '🎙️ Zvočne zgodbe in pripovedi';

  @override
  String get episodesNarratedByMasters =>
      'Epizode, ki jih lahko poslušate od mojstrskih glasovnih igralcev';

  @override
  String get magicAdventureSchoolUniverses =>
      'Čarovnija, pustolovščina, šola in poglobljena vesolja';

  @override
  String get newShiningAuthorsOfCommunity => 'Novi sijajni pisci skupnosti';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Skriti biseri z visokimi rezultati, ki čakajo, da jih odkrijete';

  @override
  String get manageAccountSecurityPreferences =>
      'Upravljajte varnost svojega računa in uporabniške nastavitve.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Zaslužite denar s svojimi deli, povečajte status avtorja in sodelujte na dogodkih.';

  @override
  String get platformRulesTermsPrivacy =>
      'Pravila platforme, pogoji uporabe in pravilniki o zasebnosti.';

  @override
  String get accessAdminToolsAndFinance =>
      'Dostopajte do orodij za upravljanje sistema, moderiranje, finance in predstavitev.';

  @override
  String get startNewStory => 'Začni novo zgodbo';

  @override
  String get createNovelOrStoryPlot => 'Ustvarite roman ali kratko zgodbo';

  @override
  String get shareQuoteInExploreFeed => 'Delite citate v viru odkrivanja';

  @override
  String get supportReply => 'Odziv podpore';

  @override
  String get invalidImageUrlWarning => '⚠️ Neveljaven URL slike';

  @override
  String get incomeHeader => 'DOHODEK';

  @override
  String get expenseHeader => 'GRE';

  @override
  String get salesHeader => 'PRODAJA';

  @override
  String get bulkSystemMessage => 'Množično sistemsko sporočilo';

  @override
  String get sendsNotificationToAllUsers =>
      'Pošlje obvestilo vsem uporabnikom.';

  @override
  String get languageSpecificBulkNotification =>
      'Množično obvestilo za določen jezik';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Pošilja obvestila o rožicah emoji glede na jezik naprave uporabnikov.';

  @override
  String get updateRankings => 'Posodobi uvrstitev';

  @override
  String get repairsRecordOrderData =>
      'Popravila shranijo podatke o zaporedju.';

  @override
  String get comprehensiveSystemRepair => 'Celovito popravilo sistema';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Izbriše vse dvoumne podatke in sinhronizira števce z resničnimi podatki.';

  @override
  String get coverPhotoLabel => 'Naslovna fotografija';

  @override
  String get coverPhotoDesc =>
      'Velika slika, ki se bo pojavila na vrhu vašega profila. Priporočeno: 1500x500px';

  @override
  String get profilePhotoLabel => 'Profilna fotografija';

  @override
  String get profilePhotoDesc =>
      'Okrogel avatar, ki se bo pojavil v vaših zgodbah in komentarjih.';

  @override
  String get silverTier => 'srebro';

  @override
  String get goldTier => 'zlato';

  @override
  String get payAction => 'PLAČAJ';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Tega dejanja ni mogoče razveljaviti. Your story, its chapters and characters are completely deleted.';

  @override
  String get sendAction => 'POŠLJI';

  @override
  String get quotedLabel => 'Citirano';

  @override
  String get likesLabel => 'kot';

  @override
  String get commentLikesLabel => 'Všečki komentarjev';

  @override
  String get newReplyLabel => 'Nov odgovor';

  @override
  String get chaptersHeader => 'ODDELKI';

  @override
  String get appearanceHeader => 'OGLED';

  @override
  String get libraryNav => 'knjižnica';

  @override
  String get evetOkumaEkraninda => 'ja! Na zaslonu za branje';

  @override
  String get epikDunyalar => 'Epski svetovi';

  @override
  String get kaldiginYerdenDevamEt => 'Nadaljujte tam, kjer ste končali';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Čas je bil iluzija; Bila sva dve duši, izgubljeni v tej iluziji.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'To edit pricing settings, you must first have published a paid original work from the author portal.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Morda ga boste morali prenesti iz ali preprosto MainScreen';

  @override
  String get sifremiUnuttum => 'Ste pozabili geslo?';

  @override
  String get kalbimeDanisirim => 'Posvetujem se svojemu srcu';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World is a special section that allows you to detail the universe of a story. Ima tri zavihke:\\n\\n• Liki: Profili, značilnosti in odnosi med liki v zgodbi.\\n• Svet in slovar: Izrazi, kraji in koncepti, značilni za zgodbo.\\n• Časovnica: Kronološki vrstni red dogodkov v zgodbi.\\n\\nNa strani s podrobnostmi o zgodbi.';

  @override
  String get tartismaCodex => 'Razprava - Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount poglavje';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Napaka avtorske značke: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'METRIKE USPEŠNOSTI';

  @override
  String get hikayeDiliniSecin => 'Izberite jezik zgodbe';

  @override
  String get maceraVeKesif => 'Pustolovščina in raziskovanje';

  @override
  String get baglanmadi => 'Ni povezano!';

  @override
  String get islemIptalEdildi => 'Transakcija je preklicana.';

  @override
  String get googlePlayStoreGuvenli => 'Varno plačilo v trgovini Google Play';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Registriran uporabnik';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Končni čas mora biti pred začetkom!';

  @override
  String get kuslar => 'ptice';

  @override
  String get ispanya => 'Španija';

  @override
  String get ctrOrani => 'Stopnja CTR';

  @override
  String get premium => 'Premium\\';

  @override
  String get hizliGecildi => 'BILO JE HITRO';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Unlock with $coinCost Coins';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Added: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Background message handler error: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'Bulk Purchase Discount (Entire Book)';

  @override
  String get aytugCan => 'Aytug Can';

  @override
  String get empatiVeSefkat => 'Empatija in sočutje';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Ni dovolj sredstev ali pa je prišlo do napake.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Ta razdelek naj bo samo za vaše naročnike.';

  @override
  String get codexCoinPackage => 'Paket kovancev Codex';

  @override
  String get muzikZatenCaliyor => 'The music is already playing.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 Odpravljanje napak ProfileCheckWrapper: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Poročila o prodaji';

  @override
  String get subscriptionpricecoins => 'subscriptionPriceCoins';

  @override
  String get goToProfileSettings =>
      'Pojdite v Profil > Nastavitve > Jezik za preklop med turščino, angleščino in drugimi podprtimi jeziki.';

  @override
  String get hakkimizda => 'O nas';

  @override
  String get kategori => 'Kategorija';

  @override
  String get guvendigimInsanlaraSorarim => 'Sprašujem ljudi, ki jim zaupam';

  @override
  String get kalpCarpintisi => 'Srčne palpitacije';

  @override
  String get sistemTemaAyarlari => 'Nastavitve sistema in teme';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Hitrost';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Kovanci';
  }

  @override
  String get butonuylaErisebilirsiniz => 'You can access it with the button.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Če e-pošte ne vidite v mapi »Prejeto«, preverite mapo **Spam**.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.pred dnevig';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Which weapon would you choose in battle?';

  @override
  String get insanSesiniOnPlana => 'Brings the human voice to the fore';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'Da ustvarite svojo prvo zgodbo';

  @override
  String get aylikAbonelik => 'mesečna naročnina';

  @override
  String get gonderiniYenidenPaylasti =>
      '] je dal vašo objavo v nadaljnjo skupno rabo.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Popular Stream Error: $e';
  }

  @override
  String get istatistiklerPerformans => 'Statistika in uspešnost';

  @override
  String get butonunuKullanin => 'Uporabi gumb.';

  @override
  String get morRuya => 'Vijolične sanje';

  @override
  String get ruyalarindaNeGorursun => 'Kaj vidiš v svojih sanjah?';

  @override
  String get liderBenYonetirim => 'Vodja - vodim';

  @override
  String get studyoYankisi => 'Studio Echo';

  @override
  String get yazarinMelekYatirimcisiOl => 'Become the Author\'s Angel Investor';

  @override
  String get str45CodexCoinsCredited =>
      '45 kovancev Codex se vsak mesec samodejno pripiše vašemu računu.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Do svojih obvestil lahko dostopate prek ikone zvonca v zgornji vrstici. Prejeli boste obvestila o dogodkih, kot so novi sledilci, všečki epizod, komentarji in tekme.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Začnite pisati svoja poglavja tako, da izberete enega od formatov. Svoje besedilo lahko oblikujete z naprednim urejevalnikom obogatenega besedila.';

  @override
  String get baskalariniKorumayaCalisirim => 'Poskušam zaščititi druge';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Tega dela zgodbe še niste napisali ...';

  @override
  String get digerBelirtilmemis => 'Drugo / nedoločeno';

  @override
  String get hikayeTamamlandiMi => 'Je zgodba popolna?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Napaka pri pridobivanju profila: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Svoj račun lahko trajno izbrišete v Profil > Nastavitve > Upravljanje računa. Za brisanje je potrebna potrditev gesla. To dejanje ni mogoče razveljaviti in vse vaše zgodbe, komentarji in podatki bodo trajno izbrisani.';

  @override
  String get abonelikBasarili => 'Naročnina uspešna!';

  @override
  String get esi => 'žena';

  @override
  String get sirlar => 'skrivnosti';

  @override
  String get enKaliteliGorunumIcin =>
      'Za najboljšo kakovost pogleda priporočamo, da izberete sliko z razmerjem 1:1 (kvadrat) in velikostjo vsaj 1080x1080px.';

  @override
  String get rusca => '🇷🇺 ruščina (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'Kratek opis (sinopsis/pojasnilo)';

  @override
  String get kalkisaSonOnSaniye =>
      'Deset sekund do vzleta. Nisem se ozrl nazaj, dokler svet ni postal majhna modra pika spodaj. Bili smo zadnji živi ljudje.';

  @override
  String get ogle => 'opoldne';

  @override
  String get eserUcretlendirmesi => 'Cene dela';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays dni';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'NI POVEZAN Z NIKMER (tapnite za izbiro)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Angel Investors of the Story (Boss Wall)';

  @override
  String get yonetimPaneli => 'Administrativna plošča';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'Potrditveno e-poštno sporočilo je bilo ponovno poslano. Prosimo, preverite svoj nabiralnik.';

  @override
  String get yeniProfilCercevenAktif => 'Vaš novi okvir profila je aktiven!';

  @override
  String get karanlikOrmanaDogruKossun => 'Naj teče proti temnemu gozdu';

  @override
  String get yasSiniri => 'Starostna omejitev';

  @override
  String get kategori1 => 'KATEGORIJA *';

  @override
  String get seftali => '🍑 Breskev';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'uspešen';

  @override
  String get ispanyolcaEs => 'španščina (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Vsi oglasi so odstranjeni, neprekinjena izkušnja branja.';

  @override
  String get ortalamaOkunmaHikaye => 'POVPREČNO BRANJE / ZGODBE';

  @override
  String get derinSulardaGecenBir => 'Boj za preživetje v globokih vodah.';

  @override
  String get cevrimici => ') • Na spletu';

  @override
  String get gecmistenSil => 'Izbriši iz zgodovine';

  @override
  String get sosyalMedyaBaglantilar => 'Družbeni mediji in povezave';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle je v živo! Začni brati zdaj.';
  }

  @override
  String get userProfileSynced => '👤 Uporabniški profil sinhroniziran';

  @override
  String get kapakResmi => 'NASLOVNA SLIKA';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Profil - Codex';
  }

  @override
  String get yazili => 'napisano';

  @override
  String get tartismaKonusu => 'Tema razprave';

  @override
  String get googlePlayUzerinden => 'prek Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Poslušajte od $widget.storyTitle - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Kolikinski popust';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'odstavki.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Naslov zgodbe';

  @override
  String get hizSpeed => 'Hitrost';

  @override
  String get yeniMesajYaz => 'Napiši novo sporočilo';

  @override
  String get yildizTozuGunlukleri => 'Kronike zvezdnega prahu';

  @override
  String get affederimHerkesHataYapar => 'Žal mi je, vsi delajo napake';

  @override
  String get topluBildirimGonder => 'POŠLJI MNOŽIČNO OBVESTILO';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Skrivnostni otok: prvi korak';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Dovoljenje za obveščanje odobreno!';

  @override
  String get magarayaSaklan => 'skrij se v jamo';

  @override
  String get arabic1 => 'arabščina';

  @override
  String get kitapOkurArastirmaYaparim => 'Berem knjige in raziskujem.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Kovanci / poglavje';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(ogledi) Ogledi';
  }

  @override
  String get earnedcoins => 'zasluženi kovanci';

  @override
  String get birHikayeninDetaySayfasinda => 'Na strani s podrobnostmi zgodbe';

  @override
  String get arkadaslarimlaVakitGeciririm => 'Čas preživljam s prijatelji';

  @override
  String get geriBildirimlerIletisim => 'Povratne informacije in stik';

  @override
  String get aylikAbonelikUcretiCodex => 'Mesečna naročnina (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Napaka pri brisanju množičnega obvestila (nekatera so bila morda že izbrisana): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'S klikom na gumb lahko ustvarite novo zgodbo. Svoji zgodbi dodajte naslov, naslovno sliko, kategorijo, oznake in informacije o likih. Potem';

  @override
  String get satinAlmalarGeriYukleniyor => 'Obnavljanje nakupov ...';

  @override
  String get bolumlerHalinde => 'v odsekih';

  @override
  String get okumaEkranininAltKismindaki =>
      'Epizodo lahko komentirate s klikom na ikono za komentar na dnu zaslona za branje. Izberete lahko tudi odstavek v besedilu in pustite komentar v vrstici neposredno v tem razdelku.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Napaka pri sinhronizaciji uporabniškega profila: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Napaka statistike tihe sinhronizacije: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Tedenska lestvica najboljših';

  @override
  String get toplamBegeni => 'Skupno število všečkov';

  @override
  String get okuyucuSeviyeGruplariRpg => 'SKUPINE NIVOJA BRALCA (RPG)';

  @override
  String get ingilizceEn => 'angleščina (EN)';

  @override
  String get dunyayiDegistirenBirBulusla => 'Z izumom, ki je spremenil svet';

  @override
  String get mutluDonus => 'Srečno vrnitev';

  @override
  String get terkSayisi => 'Število osipnikov';

  @override
  String get karanlikSular => 'Temne vode';

  @override
  String get studyoMikseri => 'Studio Mixer';

  @override
  String get golgeSehir => 'Shadow City';

  @override
  String get hikayeBasariylaYayinlandi => 'Zgodba je uspešno objavljena!';

  @override
  String get zirveOdakClimax => 'ŽARIŠČE NA VRHU (VRHUNEC)';

  @override
  String get okumayaHazirMisin => 'Ste pripravljeni na branje?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Dodajte soavtorje, s katerimi lahko pišete ali urejate svojo zgodbo.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Spremembe uporabniškega imena so omejene. Po $days lahko izberete novo ime.';
  }

  @override
  String get oldumSenHangiKaraktersin => 'postal sem ]! Kateri lik si? #Kodeks';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Ko sem stal na zadnjem robu vesolja, ni bilo več ničesar, na kar bi se lahko ozrl nazaj.';

  @override
  String get kitaplar => 'KNJIGE';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Uporabniški profil predpomnjen: $cachedUser.uporabniško ime';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin je virtualna valuta v aplikaciji. Zaslužite lahko na naslednje načine:\\n\\n• dnevna prijava\\n• branje zgodb\\n• komentiranje\\n• pridobivanje značk za dosežke\\n• visoko uvrstitev na lestvici najboljših\\n\\ntudi Coin Store\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Avtorju lahko pošljete namig za kovanec s klikom na ikono. To je odličen način za podporo avtorju.';

  @override
  String get tumVerileriToplarim => 'Zbiram vse podatke';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Ujemanje je družabna funkcija, ki vam omogoča povezovanje z drugimi bralci s podobnim bralnim okusom. Z vmesnikom drsenja, ki je podoben Tinderju, lahko druge uporabnike všečkate ali prehitevate. Če pride do obojestranskega všečka, se bosta ujemala in lahko neposredno začnete klepet. Z nastavitvami filtra lahko določite želeni žanr in jezik.';

  @override
  String get populer => 'PRILJUBLJENO';

  @override
  String get dunya => 'svetu';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Niste še dodali odločitve bralca.\\nDodate lahko največ 2 različna načina.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Avdiopredvajalnika ni bilo mogoče ustvariti: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Naročnina se upravlja prek Google Play. Samodejno se bo podaljšal, razen če je preklican vsaj 24 ur pred datumom poteka.';

  @override
  String get buyu => 'magija';

  @override
  String get yuksekOnemliBildirimler => 'Visoko pomembna obvestila';

  @override
  String get isimsiz => 'Brez naslova';

  @override
  String get belcika => 'Belgija';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Cenik je bil uspešno posodobljen! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink an email gesendet. Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) und klicken Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Izberite barvo preliva';

  @override
  String get yazardanOzel => '📖 Posebno od avtorja';

  @override
  String get ozelLinkUrlHttps => 'URL povezave po meri (https://...)';

  @override
  String get etiketler => 'OZNAKE';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Sistem popravljen: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Takoj bom ukrepal';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Napaka pri iskanju zgodbe: $e';
  }

  @override
  String get bildirim => 'obvestilo';

  @override
  String get hayattaEnOnemliDegerin =>
      'Kaj je vaša najpomembnejša vrednota v življenju?';

  @override
  String get buBolumSadeceYazarin =>
      'Ta razdelek je ekskluziven samo za avtorjeve naročnike. Za branje se morate naročiti na avtorja.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] je odgovoril na komentar: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'ikono na zaslonu za branje, da avtorju pošljete namig za kovanec. to\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'E-pošta še ni bila preverjena. Kliknite povezavo v mapi »Prejeto«.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Seznam in upravljanje uporabnikov, ki ste jih blokirali.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Nisem mogla umakniti oči od njega. Bila sva samo midva v dežju in bilo je, kot da bi se čas ustavil.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio je profesionalno orodje, ki vam omogoča snemanje vaše zgodbe z zvokom. Lahko posnamete zvok, ga začasno ustavite, dodate oznake, prilagodite hitrost in uredite svoj posnetek. Posnete zvoke lahko dodate delom svoje zgodbe kot glasovno pripovedovanje.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'E-pošte za ponastavitev ni bilo mogoče poslati:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Napaka: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'Končano!';

  @override
  String get instagramKullaniciAdi => 'Uporabniško ime za Instagram';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar e-mail also verificação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Sporočilo, prejeto v ozadju: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Napaka pri ustvarjanju klepeta: Ni podatkov o uporabniku';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- rojstni datum=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Vtičnika Just Audio ni bilo mogoče najti: $e';
  }

  @override
  String get profildekiKanalAdi => 'Ime kanala v profilu';

  @override
  String get yonet => 'Upravljaj';

  @override
  String get yazarAdiVeyaKullanici => 'Vnesite ime avtorja ali uporabniško ime';

  @override
  String get hikayeAyarlariMetaVerileri => 'Nastavitve zgodbe in metapodatki';

  @override
  String get toplulukGundemi => 'Agenda skupnosti';

  @override
  String get userProfileSynced1 => '✅ Uporabniški profil je sinhroniziran';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Napaka pri iskanju argumentov: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Če je vaša zgodba dokončana, vklopite to možnost.';

  @override
  String countKullanici(int count, String pct) {
    return '$count uporabnikov (%$count)';
  }

  @override
  String get caylak => 'novinec';

  @override
  String get baslangicSecildiIlerletip => 'Začetek je izbran. vnaprej';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Ko potrdite, bo navedeni znesek odtegnjen iz vaše denarnice. Vaša podpora doseže neposredno avtorja!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Glasbena storitev ni na voljo – preskočeno.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Vhodne datoteke ni bilo mogoče najti: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Že imate kanal. Ustvarite lahko samo en kanal.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ NAJBOLJ AKTIVNI UPORABNIKI IN ČAS BRANJA';

  @override
  String get toplamBolum => 'SKUPAJ ODDELEK';

  @override
  String get emailAdresineBirDogrulama =>
      'Na e-pošto smo poslali povezavo za preverjanje. Preverite svoj nabiralnik (in vsiljeno pošto) in kliknite povezavo.';

  @override
  String get isiHaritasi => 'Toplotni zemljevid';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'V interaktivnih zgodbah bralci s svojimi odločitvami določajo potek zgodbe.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Avtorji lahko nekaj dohodka od kovancev iz svojih zaklenjenih razdelkov pretvorijo v pravi denar. Na zaslonu denarnice si lahko ogledate svoj bruto zaslužek, davčne olajšave in neto zaslužek. Zahtevo za dvig lahko ustvarite, ko dosežete minimalni znesek.';

  @override
  String get favoriRepligimOldu => 'Postala je moja najljubša linija';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Besedilo obvestila ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Kovanci';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Preberite na tisoče izvirnih zgodb, napišite svoj svet in komunicirajte z veliko skupnostjo bralcev.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutesmin pred';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Napaka uporabniškega profila: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Kakšna je vaša prva reakcija, ko naletite na nevarnost?';

  @override
  String get maincharacters => 'glavni liki';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ DISTRIBUCIJA PO MESTU IN PO DEŽELI';

  @override
  String get deniseFrancais => 'Denise (Français)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Dostopajte do vseh administrativnih orodij, vključno s statistiko, prodajo, zahtevami za dvige, potrditvami avtorjev, izložbo in sistemskimi nastavitvami.';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'Besede - diplomacija je najboljše orožje';

  @override
  String get barisGetirenBirLider => 'Kot vodja, ki prinaša mir';

  @override
  String get abonelikBasvurulari => 'Prijave za naročnino';

  @override
  String get icerikBos => 'Vsebina je prazna...';

  @override
  String get silver => 'SREBRNA';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'uporabniški_profil_$userId';
  }

  @override
  String get finansalGelirPipeline => 'TEK FINANČNIH DOHODKOV';

  @override
  String get emojiEkleHizliDokun => 'Dodajte emoji (hitri dotik):';

  @override
  String get ortalamaBegeniHikaye => 'POVPREČNO VŠEČKI / ZGODBE';

  @override
  String get murdum => '🌙 Sliva';

  @override
  String get epostamiDogruladim => 'Preveril sem svoj e-poštni naslov';

  @override
  String get buEserUcretsizdirGelir =>
      'To delo je brezplačno. Če si želite ogledati statistične podatke o prihodkih, morate na plošči z nastavitvami narediti premium / plačan izdelek.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Odkleniti vsa poglavja za kovance $price? (20% popust!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Ni bilo mogoče pridobiti števca uporabnikov v CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'V PREGLEDU';

  @override
  String get premiumUyeliginizAktif => 'Vaše premium članstvo je aktivno!';

  @override
  String get enPopuler => 'Najbolj priljubljena';

  @override
  String get ispremium => 'isPremium';

  @override
  String get bizeUlasin => 'Kontaktirajte nas';

  @override
  String get sesiTakipEt => 'sledi glasu';

  @override
  String get startingCharacterSession => '🤖 Začetek seje znakov ...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Napaka pri nalaganju profila: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Z drugimi uporabniki lahko klepetate ena na ena prek sporočil v aplikaciji. V skupinskih klepetih lahko sodelujete tudi tako, da se pridružite kanalom skupnosti. Kanali so organizirani okoli določenih tem.';

  @override
  String get yeniKesifler => '✨ Nova odkritja';

  @override
  String get okumaAlaniGenisligi => 'Širina bralne površine';

  @override
  String kesfetHatasiE(Object e) {
    return 'Odkrijte napako: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Lestvica najboljših razvršča avtorje glede na različne meritve:\\n\\n• Število besed\\n• Število del\\n• Število branj\\n• Število poglavij\\n• Ocena ocene\\n• Število komentarjev\\n• Število sledilcev\\n\\nFiltrirate lahko tako, da izberete različne meritve. Prvi 3 uporabniki so posebej predstavljeni na stopničkah.';

  @override
  String get bolumBasinaUcret => 'Cena na epizodo';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays pred dnevi';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Postanite podpornik s Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Komentarji v slogu Codexa';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Opozorilo: Pisanje razvejanih zgodb zahteva resno osredotočenost in načrtovanje. Je zelo težka vrsta. Priporočljivo samo za izkušene pisce.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Način branja na glas lahko vklopite tako, da kliknete ikono zvočnika v orodni vrstici na zaslonu za branje. Aplikacija vam razdelek prebere na glas. Prilagodite lahko hitrost in glasnost branja. Vaš napredek se samodejno shrani.';

  @override
  String get kategoriOlustur => 'Ustvari kategorijo';

  @override
  String get premiumexpirydate => 'premiumExpiryDate';

  @override
  String get premiumSubscriptionProductNot =>
      'Premium naročniškega izdelka ni bilo mogoče najti';

  @override
  String get buOzellikSuAn => 'To funkcijo je trenutno onemogočil skrbnik.';

  @override
  String get premiumBenefits => 'Premium ugodnosti';

  @override
  String get katiliSimdiAnladim => 'Zdaj razumem morilca';

  @override
  String get gemiSeniFarkEtti =>
      'Ladja te je opazila! Varno ste se združili s svojo družino in domom.';

  @override
  String get onceki => 'Prejšnja';

  @override
  String get satirAraligi => 'Razmik med vrsticami';

  @override
  String get str0Bolum => '] ?? 0 razdelek';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Svoje uporabniško ime, biografijo, profil in naslovno fotografijo lahko posodobite s klikom na gumb.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Napaka pri inicializaciji: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Nakupov ni bilo mogoče obnoviti: $e';
  }

  @override
  String get guncellendi => 'Posodobljeno';

  @override
  String get ozetBlurb => 'POVZETEK / BLURB';

  @override
  String get henuzAktifVeyaKayitli =>
      'Ni še nobene aktivne ali registrirane objave';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI vam omogoča klepet z liki zgodbe, ki ga poganja AI. Model AI deluje neposredno na vaši napravi (Codex AI 2B), ne potrebuje interneta in vaši podatki ne zapustijo vaše naprave. Do klepeta z liki lahko dostopate na strani s podrobnostmi zgodbe.';

  @override
  String get gencKizEdebiyati => 'Literatura mladih deklet';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Avdio razdelek: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'Poglej vse >';

  @override
  String get bilgiler => 'INFORMACIJE';

  @override
  String get aksam => 'zvečer';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Vnesite svoj e-poštni naslov, da prejmete povezavo za ponastavitev gesla.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Poglavja ($count.dolžina)';
  }

  @override
  String get bilinmiyor => 'NEZNANO';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Preglejte svoje bralstvo, interakcije in grafikon rasti svoje zgodbe.';

  @override
  String get kaydirarakHikayeKesfet => 'Odkrijte zgodbe s potegom';

  @override
  String get dil => 'JEZIK *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Napaka pri nastavitvi zvoka: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Teme estetskega branja';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] komentiral svojo objavo: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'Digitalni svet literature in domišljije';

  @override
  String get vitrinIcerik => 'PREDSTAVITEV IN VSEBINA';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Avdio epizoda: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'MENI UPRAVLJANJA';

  @override
  String get ozelKoleksiyonlar => 'Posebne zbirke';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Vnesite oznako in Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Napaka pri ponastavitvi značke: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Novo poglavje!';
  }

  @override
  String get characterThoughts => 'KARAKTERNE MISLI';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. POGLAVJE';
  }

  @override
  String hataOlustu(String error) {
    return 'Prišlo je do napake: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Razprava - Codex';
  }

  @override
  String get fiyatUsd => 'Cena (\$ USD)';

  @override
  String get gunBatimi => 'sončni zahod';

  @override
  String get netKazanc => 'Neto zaslužek';

  @override
  String get onceAnalizEderim => 'Najprej analiziram';

  @override
  String get kapiCalma => 'Door Knocking';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Ko so se vsa vrata zaprla, so skozi okna začele sijati zvezde.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Starost 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Sledite svojemu stanju in upravljajte svoje zahteve za plačilo.';

  @override
  String get kapagiDegistir => 'Zamenjajte pokrov';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Napaka pri prijavi v Apple: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Napaka pri shranjevanju celotnega profila: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTIKA] ProfileCheckWrapper -> Vračanje AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'Posebne ugodnosti za naročnike:';

  @override
  String get cinsiyetDagilimi => 'RAZDELITEV SPOLOV';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Posebna značka šefa, ki se sveti v komentarjih in profilu';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Napaka pri odstranjevanju igralca: $e';
  }

  @override
  String get youCanCreateReading =>
      'Bralne sezname lahko ustvarite iz svojega profila ali razdelka Razišči. Zgradite tematske zbirke za skupno rabo z drugimi uporabniki (npr.';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Napaka pri nalaganju urejevalnika: $e';
  }

  @override
  String get yazarStudyosu => 'Pisateljski studio';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Več o tem, kako se obdelujejo vaši podatki.';

  @override
  String get yoneticiPaneliCodex => 'Skrbniška plošča - Codex';

  @override
  String get aliciBulunamadi => 'Kupec ni bil najden';

  @override
  String get buHikayeyiVeDiger =>
      'Če želite prebrati to zgodbo in druga poglavja, se prijavite v svoj račun Codex.';

  @override
  String get hikayeSayfasindaki => '👑 Na strani zgodbe';

  @override
  String get epostaniziDogrulayin => 'Preverite svoj e-poštni naslov';

  @override
  String get yanitAlinamadi => 'Nobenega odgovora.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Napaka pri skupni rabi: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Upravljanje nastavitev naročnine';

  @override
  String bolumI1(Object i) {
    return 'Razdelek $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Klepetalni mehanizem se ni uspel zagnati. Poskusite znova tako, da zaprete in odprete aplikacijo.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 Odpravljanje napak ProfileCheckWrapper: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium z mesečno naročnino zagotavlja naslednje ugodnosti:\\n\\n• Izkušnja brez oglasov\\n• 45 kovancev Codex vsak mesec\\n• Posebna premium značka na vašem profilu in komentarjih\\n\\nNaročnina se upravlja prek Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'Verificação reenviado e-mail. Verifique sua caixa de entrada.';

  @override
  String get francais => 'francoski';

  @override
  String get yetersizCodexCoinBakiyesi => 'Nezadostno stanje kovancev Codex.';

  @override
  String get bolumdekiDigerOkurlar => 'Drugi bralci v rubriki';

  @override
  String get kategorisiz => 'Nekategorizirano';

  @override
  String get yasGruplari => 'STAROSTNE SKUPINE';

  @override
  String get monthlySubscriptionFeeCodex => 'Mesečna naročnina (Codex Coin):';

  @override
  String get isaret => 'znak';

  @override
  String get parazitFiltresi => 'Filter hrupa';

  @override
  String paragrafIndex1(int index) {
    return 'Odstavek #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Če e-pošta ni vidna v Ihrem Posteingang, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 Uravnotežen pretok';

  @override
  String get okumaEkranindaBirMetin =>
      'Na zaslonu za branje izberite del besedila z dolgim pritiskom in nato';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Zgodbo lahko shranite v svojo napravo tako, da kliknete gumb za prenos na strani s podrobnostmi o zgodbi. Prenesene zgodbe lahko berete brez internetne povezave. Do vseh zgodb, ki ste jih prenesli, lahko dostopate na zavihku Knjižnica > Prenosi.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Napaka spremljanja toka: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Analiziram situacijo in poskušam razumeti, zakaj';

  @override
  String get ilkYorumuSenYaz => 'Bodite prvi in komentirajte! ✨';

  @override
  String get erisimi => 'dostop';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Napaka pri preverjanju statusa pristnosti: $e';
  }

  @override
  String get eBasin => 'Pritisnite .';

  @override
  String get kaydetVeUygula => 'SHRANI IN UPORABI';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Komentar';
  }

  @override
  String get biyografiHakkimda => 'Biografija / O meni';

  @override
  String get kararlilikVeGuc => 'Odločnost in moč';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Podprite zgodbo v zgodnji fazi in pridobite posebne privilegije!';

  @override
  String get characteranalysis => 'analiza karakterja';

  @override
  String get edebiEstetikYaziTipleri => 'Literarne in estetske pisave';

  @override
  String paragraphsidxviews(Object idx) {
    return 'odstavki.$idx.pogledi';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) minute/uporabnik';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 španščina (Español)';

  @override
  String get pasif => 'PASIVNO';

  @override
  String get studyodanCik => 'Želite zapustiti studio?';

  @override
  String get hedefKitleyiSecin => 'Izberite ciljno občinstvo';

  @override
  String get yuzlesirimDogrudanKonusurum => 'I confront, I speak directly';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.rezultat dolžine)';
  }

  @override
  String get takipEdiliyor => 'SPREMLJANJE';

  @override
  String get premiumAvantajlari => 'Premium ugodnosti';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Z dotikom mest, ki smo jih označili, lahko začnete pisati takoj!';

  @override
  String get isminiSuAnGeri => 'You can get your name back right now.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(všeč mi je) Všeč mi je';
  }

  @override
  String get henuzYeniBirAktivite => 'Novih aktivnosti še ni.';

  @override
  String get str3544Yas => '35 - 44 let';

  @override
  String get francais1 => '🇫🇷Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Redno objavljanje vaših poglavij in odgovarjanje na komentarje vaših bralcev poveča stopnjo odkritja vaše zgodbe za 60 %.';

  @override
  String get gecersizDugum => 'Neveljavno vozlišče!';

  @override
  String get okuyucuSayfasi => 'Stran bralca';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Cache clearAll error: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Preimenuj kategorijo';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'Resend Verification Email';

  @override
  String get authorispremium => 'avtorJePremium';

  @override
  String get llBeDirectedTo => 'Napoten bo v trgovino s kovanci.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Skrbniška plošča je na voljo samo sistemskim skrbnikom. You do not have permission to access this page.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Error Fetching User Posts: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ pred 365 leti';
  }

  @override
  String get paragraphindex => 'odstavekIndex';

  @override
  String get yeniPaketEkle => 'Dodaj nov paket';

  @override
  String get coin => 'Kovanec';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Oglejte si in poslušajte najbolj osupljive citate in zvočne napovednike zgodb v obliki kolutov.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName published a new story: $authorName';
  }

  @override
  String get buycoins => 'buyCoins';

  @override
  String get henriFrancais => 'Henri (Français)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'System Management & Control Station';

  @override
  String get hikayeBulunamadi => 'Ni zgodbe.';

  @override
  String get italyancaIt => 'italijanščina (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Nasvet za prihodke: vaša stopnja konverzije je $conversionRate.toStringAsFixed(1) %! Razmislite o prilagoditvi cen poglavja s 5 na 8 kovancev, da povečate neto dohodek za skoraj 60 %.';
  }

  @override
  String get karakterAdiYazipEnter => 'Vnesite ime znaka in Enter';

  @override
  String get arapca => '🇸🇦 Arabic (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Ali želite odkleniti vsa poglavja z $price kovanci? (20% popust!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Writing Studio - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Could not create password: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Kovanec / poglavje';
  }

  @override
  String get bildirimlerCodex => 'Obvestila - Codex';

  @override
  String get okumaModuTercihi => 'NASTAVITEV NAČINA BRANJA';

  @override
  String get ilkBolumeTiklaVe =>
      'Kliknite na prvo poglavje in začnite pripovedovati svojo zgodbo.';

  @override
  String get istatistik => 'STATISTIKA';

  @override
  String get suresiDoldu => 'POTEKLO';

  @override
  String get epostaGonder => 'Pošlji e-pošto';

  @override
  String get newProfileFrameUnlocked => 'Nov okvir profila je odklenjen!';

  @override
  String get coinMagazasiCodex => 'Trgovina s kovanci - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length added to collection';
  }

  @override
  String get sistemDuyurusu => 'Sistemska objava';

  @override
  String get hikayeOzeti => 'POVZETEK ZGODBE';

  @override
  String get spirituel => 'duhovno';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Codex Coins are automatically added to your account every month.';

  @override
  String get henuzCody => 'Cody še';

  @override
  String get sagUstMenudekiCekmece =>
      'V meniju predala v zgornjem desnem meniju';

  @override
  String get oGeceSokakLambalari =>
      'Ulične luči tisto noč niso nikoli ugasnile. Toda tema je bila ostrejša kot kdaj koli prej. Nisem vedela kaj me čaka...';

  @override
  String get ingilizceEnglish => '🇬🇧 Angleščina';

  @override
  String get goToProfileSettings1 =>
      'Go to Profile > Settings > Account Management to permanently delete your account. Password verification is required. This action cannot be undone and will permanently remove all your stories, comments, and data.';

  @override
  String get birDildeYazinTek =>
      'Pišite v enem jeziku in z enim klikom bo samodejno prevedeno v vse jezike.';

  @override
  String get yourPremiumMembershipIs => 'Vaše premium članstvo je aktivno!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIC] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Profile picture selection error: $e';
  }

  @override
  String get editorunSeckileri => 'Urednikov izbor';

  @override
  String get begeniOrani => 'Všeč mi je';

  @override
  String get someChaptersInOriginal =>
      'Some chapters in Original series stories may be locked. Odklenete jih lahko tako, da porabite kovance. Ko se dotaknete zaklenjenega poglavja, se prikaže zahtevana količina kovancev. Če ne';

  @override
  String get kaderiniSec => 'IZBERI SVOJO USODO';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Notification save error: $e';
  }

  @override
  String get yazarBulunamadi => 'Avtor ni bil najden.';

  @override
  String get diplomatikBirSekildeCozum => 'Rešitev bom našel diplomatsko';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Napaka pri sinhronizaciji uporabniškega profila: $e';
  }

  @override
  String get hizliEmojiEkle => 'Dodajte hitri emoji:';

  @override
  String get latestversion => 'najnovejša različica';

  @override
  String get buKanalUygulamaIci => 'This channel is for in-app alerts.';

  @override
  String get kilicDogrudanVeGuclu => 'Sword — direct and powerful';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Error loading user profile: $e';
  }

  @override
  String get suresiz => 'Za nedoločen čas';

  @override
  String get duyurular => 'OBJAVE';

  @override
  String get bilinmeyenYazar => 'Neznani avtor';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'You can create reading lists from your profile page or the Explore section. You can prepare thematic lists and share them with other users (e.g.';

  @override
  String get gizliSehir => 'Skrivno mesto';

  @override
  String get toUpdateYourUsername =>
      'to update your username, bio, profile photo, and cover image.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Kovanec';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Strange sounds coming from the trees scare you. Kaj boš naredil?';

  @override
  String get kesfetCodex => 'Odkrijte - Codex';

  @override
  String get cevriliyor => 'Prevajanje ...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Kovanci';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Cena ($currencySym)';
  }

  @override
  String get grossCoins => 'bruto kovanci';

  @override
  String get linkDeRedefinicoEnviado =>
      'Link de redefinição enviado para email. Preveri neželeno pošto.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'A peaceful life with loved ones';

  @override
  String get immersifKaydirma => 'Poglobljeni premik';

  @override
  String get platformPayi30 => 'Delež platforme (30 %)';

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
  String get issizSahil => 'Zapuščena obala';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Papir';

  @override
  String get ozetHizliAksiyon => 'Povzetek in hitro ukrepanje';

  @override
  String get profilEkraninizda => 'Na zaslonu vašega profila';

  @override
  String get enCokBegeniAlan => 'NAJBOLJ VŠEČANI AVTORJI';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Množično sporočilo';

  @override
  String get ask => '#ljubezen';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Upravljanje - Codex';
  }

  @override
  String get silindi => ']!) (Izbrisano)';

  @override
  String get etkilesim => 'INTERAKCIJA';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Odkrijte - Codex';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Nimate objavljene zgodbe. Cody tudi samostojno';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Z gumbom lahko povabite poljubnega avtorja.';

  @override
  String get platformOzeti => 'POVZETEK PLATFORME';

  @override
  String get sessizOkumaOdasiSilent => 'Tiha čitalnica (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Pozdravljeni, jaz sem $characterName. To je moj glas.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Jezik aplikacije lahko spremenite med turščino, angleščino ali drugimi podprtimi jeziki v razdelku Profil > Nastavitve > Jezik.';

  @override
  String get kesifAkisi => 'Discovery Stream';

  @override
  String get str14GunlukOkumaGrafigi => '14-dnevna tabela branja';

  @override
  String get marsGunlukleri => 'Marsove kronike';

  @override
  String get ruscaRu => 'rusko (RU)';

  @override
  String get str2534Yas => '25 - 34 let';

  @override
  String get sikSorulanSorular => 'Pogosto zastavljena vprašanja';

  @override
  String get sicakKumlarVeUcsuz =>
      'Topel pesek in neskončno morje... Na obzorju je silhueta.';

  @override
  String get toplamOkunma => 'Skupno branje';

  @override
  String genderprofiledata(Object profileData) {
    return '- spol=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Če se želite naročiti na avtorja, se naročite preko mobilne aplikacije Codex.';

  @override
  String get tiktokKullaniciAdi => 'Uporabniško ime za TikTok';

  @override
  String get kapali => 'Zaprto';

  @override
  String get kapakResmiIcin169 =>
      'Za naslovno sliko priporočamo, da izberete sliko visoke ločljivosti z razmerjem 16:9 (širokozaslonska) (npr. 1920 x 1080 slikovnih pik).';

  @override
  String get emelKadin => 'Emel (ženska)';

  @override
  String get esyazar => 'Soavtor';

  @override
  String get profilepic => 'profilePic';

  @override
  String failedToUpdateUser(Object e) {
    return 'Ni bilo mogoče posodobiti števca uporabnikov v CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'Na zaslonu profila tapnite';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Priporočilo za pretakanje: %$completionRate bralcev prebere knjigo do konca. Stopnje cliffhangerja (elementa radovednosti) lahko okrepite v prvih poglavjih.';
  }

  @override
  String get yeniEklenenler => 'Na novo dodano';

  @override
  String get insiraSeuEmailPara =>
      'Insira seu e-mail para receber um link de redefinição.';

  @override
  String get authorsCanConvertA =>
      'Avtorji lahko pretvorijo delež prihodkov od kovancev iz svojih zaklenjenih poglavij v pravi denar. Na zaslonu Denarnice si lahko ogledate svoj bruto zaslužek, davčne olajšave in neto zaslužek. Ko dosežete najnižji prag, lahko oddate zahtevo za dvig.';

  @override
  String get enCokYorumAlan => 'AVTORJI Z NAJVEČ KOMENTARJI';

  @override
  String get abonelik => 'NAROČNIŠTVO';

  @override
  String get tekrarGonderSecondss => 'Ponovno pošlji (sekunde)';

  @override
  String get appleAppStoreGuvenli =>
      'Varno plačevanje Apple App Store (StoreKit)';

  @override
  String get cince => '🇨🇳 kitajščina (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'čestitke! Postali ste uradni angelski investitor $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'Prijavite se za branje';

  @override
  String get yayindanAl => 'Pridobi';

  @override
  String get oglu => 'sin';

  @override
  String get stratejikOyunlarOynarim => 'Igram strateške igre';

  @override
  String tokenHatasiE(Object e) {
    return 'Napaka žetona: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Za vsak lik izberite drug glas. Med branjem TTS bodo dialogi samodejno prebrani s seznanjenim glasom.';

  @override
  String get kizi => 'hči';

  @override
  String get hazirDegradeTemalari => 'Pripravljene gradientne teme';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.dolžina odstavka';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Napaka delovanja knjižnice: $e';
  }

  @override
  String get ayarlarCodex => 'Nastavitve – Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Povečajte svoj čisti dobiček za 60 % s povečanjem';

  @override
  String get telifSecin => 'Izberite avtorske pravice';

  @override
  String get anaKategori => 'Glavna kategorija';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Primer: 1 teden zgodnji dostop do novih epizod, pravica do poimenovanja lika ...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Napaka pri dvigu menjalnega tečaja: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Napaka platforme (glasba): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: časovna omejitev inicializacije je potekla po 15 s';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Uporabite možnost. Uporabnike, ki ste jih blokirali, lahko upravljate v Nastavitve > Blokirani uporabniki.';

  @override
  String get okunmaOrani => 'Preberi Oceni';

  @override
  String get brutKazanc => 'Bruto zaslužek';

  @override
  String get amerikaBirlesikDevletleri => 'Združene države Amerike';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Uporabniško ime lahko spremenite vsaka 2 tedna. Svoje staro ime lahko dobite nazaj v 2 tednih.';

  @override
  String get cormorantGaramond => 'Kormoran Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Napaka storitve obveščanja: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'E-pošta je bila uspešno preverjena!';

  @override
  String get kufur2 => 'preklinjanje2';

  @override
  String get telifHakki => 'AVTORSKE PRAVICE';

  @override
  String get konumSehir => 'Lokacija / mesto';

  @override
  String get gorselYuklenemedi => 'Nalaganje slike ni uspelo';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Ni izdanih ali posnetih še nobenih epizod';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: preverjanje zahtev ni uspelo ali je potekla časovna omejitev: $e';
  }

  @override
  String get tartismalarCodex => 'Razprave - Codex';

  @override
  String get yazarlikAraclari => 'PRIPOMOČKI ZA PISANJE';

  @override
  String get kapi => 'vrata';

  @override
  String get birArkadasinSeniHayal =>
      'Prijatelj vas je razočaral. Karkoli narediš?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Napišite 2 različna konca, odvisno od izbire bralca.';

  @override
  String get coinSales => 'Kovanci in prodaja';

  @override
  String get ucretsizEser => 'Brezplačno delo';

  @override
  String hataOlustuE1(Object e) {
    return 'Prišlo je do napake: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Se vidimo spet kasneje! 👋';

  @override
  String get iletisim => 'Kontakt';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Napaka pri nalaganju fotografije: $e';
  }

  @override
  String get telifHakkiLisansi => 'Licenca avtorskih pravic';

  @override
  String get muzikBittiVeDurdu => 'Glasba se je končala in ustavila.';

  @override
  String get altMenudeki => 'V podmeniju';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Link zum Zurücksetzen an email gesendet. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Neznani uporabnik';

  @override
  String get seninleEtkilesimeGecti => 'komuniciral z vami';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'DATUM: $formatDate(podatki[';
  }

  @override
  String get str1317Yas => '13 - 17 let';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Zgodbo lahko dodate v svojo knjižnico s klikom na gumb. Vaša knjižnica je sestavljena iz dveh delov: Seznam za branje (zgodbe, ki ste jih shranili) in Prenosi (zgodbe, ki ste jih prenesli za branje brez povezave).';

  @override
  String get paraCekmeTalepleri => 'Zahtevki za umik';

  @override
  String get silver1 => 'Srebrna';

  @override
  String get basliksiz => 'BREZ NAMENA';

  @override
  String get enCokBegenilenler => 'NAJBOLJ VŠEČ';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Napaka shranjevanja: $response.error';
  }

  @override
  String get tanitimlar => '🎬 Promocije';

  @override
  String get ortakYazarAraEkle => 'Poiščite in dodajte soavtorje';

  @override
  String get yazarlikStudyosu => 'Studio za pisanje';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Situacijo bom poskušal rešiti diplomatsko.';

  @override
  String get ozelLinkBasligi => 'Naslov povezave po meri';

  @override
  String get okuyucuReaksiyonlariDuygu => 'ODZIVI BRALCEV (ČUSTVA)';

  @override
  String profileInitErrorE(Object e) {
    return 'Napaka pri zagonu profila: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Postopka sponzoriranja ni bilo mogoče dokončati. Morda ni dovolj sredstev.';

  @override
  String get hikayeyiYayinla => 'Objavite zgodbo';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Stop napaka: $e';
  }

  @override
  String get yazarTavsiyesi => 'Priporočilo avtorja';

  @override
  String get henuzBirOrtakYazar => 'Dodan še ni noben soavtor.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Naročnina se upravlja prek App Store. Samodejno se bo podaljšal, razen če je preklican vsaj 24 ur pred datumom poteka.';

  @override
  String get maraton => 'maraton';

  @override
  String get characterdescription => 'opis znaka';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Naj lik vstopi v stari grad ali pobegne v gozd?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Začnite pogovor s pošiljanjem prvega sporočila!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Poglobljene skrivnostne in srhljivke pred spanjem';

  @override
  String get yayinlananHikayeler => 'Objavljene zgodbe';

  @override
  String get newprofileimage => 'nova slika profila';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Korak $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Uporabite možnost. Vaš citat bo ustvarjen kot elegantna vizualna slika z naslovnico zgodbe in jo lahko delite na družbenih medijih.';

  @override
  String get cokDilliDuyuruSistemi => 'Večjezični sistem obveščanja';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Dvignite svojo bralno izkušnjo na višjo raven';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Zgodba • $stories(sledilci) Sledilci';
  }

  @override
  String get hizliAtlanan => '⚡ Hitri preskok';

  @override
  String get profilCodex => 'Profil - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Teme estetskega branja in pastelni načini';

  @override
  String usernameprofiledata(Object profileData) {
    return '- uporabniško ime=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Nastavitve cen dela';

  @override
  String get askinBinbirTonu => 'Tisoč odtenkov ljubezni';

  @override
  String get fransizcaFr => 'francoščina (FR)';

  @override
  String get kaldir => 'Odstrani';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Predstavitev: $lang / 5';
  }

  @override
  String get premiumprovider => 'premiumProvider';

  @override
  String get secenekA => 'Možnost A';

  @override
  String get incele => 'Pregled';

  @override
  String get enviamosUmLinkDe =>
      'Enviamos um link de verificação para email. Verifique sua caixa de entrada (e pasta de spam) e clique no link.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Razprave so področje foruma, kjer lahko člani skupnosti objavljajo zgodbe ali splošne teme. Lahko ustvarjate objave, komentirate, všečkate in se pridružite objavam drugih.';

  @override
  String get haftaninEnIyileri => 'NAJBOLJŠE V TEDNU';

  @override
  String get acikTema => 'Odpri temo';

  @override
  String get turkiye => 'Turčija';

  @override
  String get sesli => 'GLASNO';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Mislili ste, da ste ujeti, vendar ste se znašli v naprednem podzemnem mestu ...';

  @override
  String get ispremiumonly => 'je samo Premium';

  @override
  String get enAktifAksam => 'Najbolj aktiven: zvečer';

  @override
  String get gezinmekIcinYonTuslari =>
      'Puščične tipke/preslednica za navigacijo';

  @override
  String get narrationBasariylaYuklendi => 'Pripoved je uspešno naložena!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Napaka pri izbiri slike: $e';
  }

  @override
  String get topluSistemMesaji1 => 'MNOŽIČNO SISTEMSKO SPOROČILO';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'odstavki.$lastActiveParagraph.odpadi';
  }

  @override
  String get zamanyolculugu => 'TimeTravel';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Napaka pri poslušanju konfiguracije: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Dodana oznaka: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTIKA] ProfileCheckWrapper -> Vračanje nakladalnega odra';

  @override
  String get kullaniciDilDagilimi => '🌐 DISTRIBUCIJA UPORABNIŠKIH JEZIKOV';

  @override
  String get hikayeninBirSonrakiBolumunde => 'Kaj se zgodi potem v zgodbi?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Lahko se pridružite sistemu naročanja avtorjev in oddate svojo prijavo, da dobite podporo svojih bralcev. Vašo prijavo bodo pregledali skrbniki.';

  @override
  String get bagimsizCody => 'Neodvisni Cody';

  @override
  String konumHatasiE(Object e) {
    return 'Napaka lokacije: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Za toplotni zemljevid še ni objavljen noben razdelek.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Povezava za ponastavitev gesla je bila poslana na e-pošto. Preverite mapo »Prejeto« in vsiljeno pošto.';

  @override
  String get yazmayaDevamEtmekIcin => 'Kliknite za nadaljevanje pisanja';

  @override
  String get yorumunuBegendi => 'je všeč tvoj komentar.';

  @override
  String get studyoAraclari => 'Studio Tools';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Prihaja tema, morate biti pripravljeni.';

  @override
  String get turkce => '🇹🇷 Turško';

  @override
  String get yeniKoleksiyonOlustur => 'Ustvari novo zbirko';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'čestitke! Globoko v gozdu ste našli izgubljeni zaklad in obogateli.';

  @override
  String get yazarAbonesi => 'AVTOR NAROČNIK';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Pojdite na stran profila uporabnika, ki ga želite blokirati, in iz menija';

  @override
  String get ozelLinkUrl => 'URL povezave po meri';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Napaka pri preverjanju knjižnice: $e';
  }

  @override
  String get str1Bolum1 => '1. del';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Firebase ni bilo mogoče inicializirati – preskočeno preverjanje avtorizacije';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] citiral tvojo objavo: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'Mediator — naj bodo vsi srečni';

  @override
  String get turkceAhmetemel => 'turščina (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Pogoji uporabe Codexa in smernice skupnosti.';

  @override
  String get coinGelir => 'Kovanec in dohodek';

  @override
  String get devamEtmekIcinRecord => 'Posnemi\\za nadaljevanje.';

  @override
  String get hazirlaniyor => 'Priprava ...';

  @override
  String get moderasyonBasvuru => 'MODERIRANJE IN UPORABA';

  @override
  String get codexAiLetsYou =>
      'Codex AI vam omogoča klepet z zgodbenimi junaki z uporabo umetne inteligence. Model AI ​​(Codex AI 2B) v celoti deluje na vaši napravi, ne potrebuje interneta in vaši podatki nikoli ne zapustijo vašega telefona. Do klepeta z liki dostopajte s strani s podrobnostmi zgodbe.';

  @override
  String get iniKesfet => 'Odkrij';

  @override
  String get platformIstatistikleri => 'Statistika platforme';

  @override
  String get charactername => 'Ime znaka';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Trajno izbrišite svoj račun. Tega dejanja ni mogoče razveljaviti.';

  @override
  String get sadeceAbonelerIcin => 'Samo za naročnike';

  @override
  String get buyuBilgiGuctur => 'Magija — znanje je moč';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Nekatera poglavja v zgodbah izvirne serije so morda zaklenjena. Te razdelke lahko odprete tako, da porabite kovance. Ko kliknete na zaklenjen del, se prikaže zahtevana količina kovancev. Če nimate dovolj sredstev, obiščite Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Zanimanja in žanri';

  @override
  String get ozelAbonelikSistemiIle =>
      'Začnite služiti s posebnim naročniškim sistemom.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Ustvarjeno s Codexom';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Skupaj $sortedEntries.length Različni jezik';
  }

  @override
  String get firstappearance => 'prvi videz';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Navdušuje množice';

  @override
  String get toplamOkunma1 => 'SKUPAJ BRANJA';

  @override
  String get secenekEklenmemisYolKesik => 'Ni dodanih možnosti (slepa ulica)';

  @override
  String get oGeceSokakLambalari1 =>
      'Ulične luči tisto noč niso nikoli ugasnile. Toda tema je bila ostrejša kot kdaj koli prej.';

  @override
  String get ask1 => 'ljubezen';

  @override
  String get hikayenizeCarpiciBirIsim => 'Dajte svoji zgodbi osupljivo ime';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'POSEBNO SPOROČILO ZA $userName';
  }

  @override
  String get henuzBirBolumYok => 'Ni še nobenega poglavja';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabščina';
  }

  @override
  String get mesajlarCodex => 'Sporočila - Codex';

  @override
  String get kullaniciAdiHandle => 'Uporabniško ime (@handle)';

  @override
  String get appStoreUzerinden => 'preko App Store';

  @override
  String get anaKarakterler => 'GLAVNI LIKI';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost Coin';
  }

  @override
  String get baslik => 'NASLOV *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Avtor bo napisal naslednje poglavje glede na možnost z največ glasovi! ($poll.totalVotes oddanih glasov)';
  }

  @override
  String get efektlerUygulaniyor => 'Učinki se uporabljajo ...';

  @override
  String get muzikManuelOlarakDurduruldu => 'Glasba je bila ustavljena ročno.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Napišite kratek opis, ki bo pritegnil bralce. To je predstavitveno besedilo za vašo zgodbo ...';

  @override
  String get hikayeTaslagaAlindi => 'Zgodba napisana';

  @override
  String hataEmessage(Object e) {
    return 'Napaka: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(Motorja ni bilo mogoče zagnati)';

  @override
  String get icgudumeGuvenirim => 'Zaupam svojemu instinktu';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Odkleni s kovancem $coinCost';
  }

  @override
  String get kahramaninZihninden => 'IZ MISLI JUNAKA';

  @override
  String get enCokOkunanlar => 'NAJBOLJ BRAN';

  @override
  String get birKullanici => 'uporabnik';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'ja! Kot avtor lahko svojim poglavjem dodajate glasovne opombe. Bralci lahko med branjem poglavja poslušajo avtorjev glasovni zapis. Ta funkcija krepi vez med bralcem in piscem.';

  @override
  String get fransizcaFrancais => '🇫🇷 francoščina (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Napaka pri nalaganju konfiguracije: $e';
  }

  @override
  String get populerYazarlar => 'Priljubljeni avtorji';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Pišite novo leposlovje, usmerjajte poglavja in povečajte svoje bralstvo.';

  @override
  String yorumHatasiE(Object e) {
    return 'Napaka pri komentarju: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Strastne ljubezni, nepozabna srečanja in intenzivna čustva';

  @override
  String get premiumOnly => 'Samo Premium';

  @override
  String get seniEnIyiTanimlayan => 'Katera lastnost vas najbolj opredeljuje?';

  @override
  String get uyeliginizAktif => 'Vaše članstvo je aktivno';

  @override
  String get cografiKonum => 'GEOGRAFSKA LEGACIJA';

  @override
  String get kararNoktasi => 'TOČKA ODLOČITVE';

  @override
  String get example1WeekEarly =>
      'Primer: 1 teden zgodnjega dostopa do poglavij, pravice do poimenovanja likov ...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Uporabite levo ploščo, da začnete pošiljati sporočila ali odprete nov pogovor.';

  @override
  String get editorunVitrini => 'UREDNIŠKA VITRINA';

  @override
  String get paylastiginBirSeyiBegendi =>
      'všečkal nekaj, kar ste dali v skupno rabo';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'S tem uporabnikom ne morete komunicirati.';

  @override
  String get str0Coin => '] ?? 0 KOVANCEV';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count uporabnikov (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'poklicati pomoč';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Čarobna kraljestva, zmaji in legendarna potovanja';

  @override
  String get bolumBitirmeOrani => 'Stopnja zaključevanja oddelka';

  @override
  String get yetersiz => 'NEZADOSTEN';

  @override
  String get alintiBegeni => 'Citat / Všeč mi je';

  @override
  String get sonAktiviteler => 'ZADNJE AKTIVNOSTI';

  @override
  String get codexOrijinal => 'CODEX ORIGINAL';

  @override
  String get ingiltere => 'Anglija';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Povečajte svojo verodostojnost s pridobitvijo značke preverjenega avtorja.';

  @override
  String get gunlukOkuma => 'Dnevno branje';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Pošljite privlačna obvestila z emojiji, da privabite uporabnike v aplikacijo.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Dodajte anketo na koncu razdelka, kjer lahko bralci glasujejo.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Napaka pri črpanju besedila: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Izhodna napaka: $e';
  }

  @override
  String get yasDagilimi => '🎂 STAROSTNA RAZREDITEV';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Nasvet za zaslužek: Vaša stopnja konverzije je $conversionRate.toStringAsFixed(1) %! Cena kovanca na epizodo: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Preverjanje statusa Premium ni uspelo: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 RAZDELITEV SPOLOV';

  @override
  String get birKullanici1 => 'Uporabnik';

  @override
  String get henuzBirMesajlasmaGecmisi => 'Zgodovine sporočil še ni.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'Napaka poslušalca FCM: $e';
  }

  @override
  String get normalBolumUcreti => 'Običajna pristojbina za oddelek';

  @override
  String get hikayeAciklamasiHenuzEklenmemis => 'Opis zgodbe še ni bil dodan.';

  @override
  String get sesNetlestirme => 'Glasovno razjasnitev';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Napaka pri izbiri naslovne slike: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Dodaj v zbirko';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Poslano!';
  }

  @override
  String get seviyeAtladin => 'Dvignil si se! 🎉';

  @override
  String get birGruptaHangiRolu => 'Kakšno vlogo imate v skupini?';

  @override
  String get finansMagaza => 'FINANCE IN TRGOVINA';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Med nočnim in dnevnim načinom lahko preklapljate s preklopnim stikalom za teme v meniju predala v zgornjem desnem meniju.';

  @override
  String get enCokTakipciliYazarlar => 'NAJBOLJ SPREMLJENI AVTORJI';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.(kontekst)!.odstavek $AppLocalizations! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Svoj del je podaril!';

  @override
  String get firtinaHerSeyiYok =>
      'Neurje je vse uničilo. Zdaj ste novi vladar tega otoka ...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Preberite to odlično interaktivno zgodbo v aplikaciji Codex: $storyTitle';
  }

  @override
  String get akisKayip => 'Pretok in izguba';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Napaka pri pridobivanju trenda: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'Nobena biografija še ni bila dodana.';

  @override
  String get coinprice => 'coinPrice';

  @override
  String get sonYildizGemisi => 'Zadnja zvezdna ladja';

  @override
  String get iyiBirBaslikVe =>
      'Dober naslov in povzetek pritegneta vašega bralca 60 % bolj. Pišite kratko in privlačno.';

  @override
  String get profileimg => 'profileImg';

  @override
  String get ozgurluk => 'svoboda';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Če odidete, bo vaša registracija izbrisana. Ste prepričani?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'V vašem profilu in komentarjih se prikaže posebna premium značka.';

  @override
  String get isvicre => 'Švica';

  @override
  String bolumDocid(Object doc) {
    return 'Razdelek $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'NAJVEČ KOMENTIRANO';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Prvi koraki življenja na rdečem planetu.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Napaka pri ustvarjanju klepeta: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Podrobnejše kronike ali razlage o tem območju še ni.';

  @override
  String get yukle => 'Naloži';

  @override
  String get efsaneOlarakHatirlananBir =>
      'Z junakom, ki se ga spominjamo kot legenda';

  @override
  String get hataOlustu1 => 'Prišlo je do napake:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Lahko začnete iz nič ali nastavite svojo zgodbo v nekaj sekundah z uporabo naše že pripravljene predloge.';

  @override
  String get girisYapKayitOl => 'Prijava / Prijava';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Sporočilo, prejeto v ospredju: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Preimenuj sobo';

  @override
  String get onemliBilgilendirme => '⚠️ POMEMBNE INFORMACIJE';

  @override
  String get isimsizDugum => 'Vozlišče brez naslova';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ pred 30 meseci';
  }

  @override
  String get hesapSifreniziGuvenliBir => 'Varno posodobite geslo računa.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Nimate še nobene zgodovine branja.\\nZačnite brati zgodbo!';

  @override
  String bolumI11(Object i) {
    return 'Oddelek $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'TVEGANA TOČKA ZAPUŠČITVE';

  @override
  String get gizliGucSessizceHallederim => 'Skrita moč - z njo ravnam tiho';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Ko ste odprli oči, ste se znašli na neznanem otoku. Pred teboj sta dve poti...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Dobrodošli, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Napaka pri prijavi v Google: $e';
  }

  @override
  String get cikVeSil => 'Zapri in izbriši';

  @override
  String get codexIkiAnaHikaye =>
      'Codex ponuja dva glavna formata zgodb:\\n\\n• Normal Story: Pisanje poglavij v tradicionalnem knjižnem slogu.\\n• Chat Story: Pripovedovanje zgodb v obliki sporočil (dialog v slogu WhatsApp).\\n\\nPoglavja lahko dodajate, urejate in objavljate v obeh oblikah.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Mesečna naročnina Codex Premium zagotavlja:\\n\\n• izkušnjo brez oglasov\\n• 45 kovancev Codex vsak mesec\\n• ekskluzivno premium značko na vašem profilu in komentarjih\\n\\nNaročnino upravljate prek Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X uporabniško ime';

  @override
  String get bolumSayisi => 'Število epizod';

  @override
  String get kitaplikta => 'v knjižnici';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Navedite 2 različni odločitvi, ki ju lahko sprejme bralec.';

  @override
  String get yazarOnaylariMaviTik => 'Odobritev avtorja (modra kljukica)';

  @override
  String get yayinlananHikaye => 'OBJAVLJENA ZGODBA';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Kliknite zgoraj, da prikažete posebno obvestilo uporabnikom, ki odprejo aplikacijo.';

  @override
  String get yayinlaniyor => 'Objava ...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price kovanec/mesec';
  }

  @override
  String get farkliHesaplaGirisYap => 'Prijava/odjava z drugim računom';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'To sporočilo bo poslano vsem uporabnikom platforme brez izjeme. Prosimo, uporabljajte previdno.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Čas se izteka. Ali bomo našli resnico?';

  @override
  String get yazarStudyosu1 => 'PISATELJSKI STUDIO';

  @override
  String get secki => 'IZBIRA';

  @override
  String get danismanPlanYaparim => 'Svetovalec - delam načrte';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Ko sem stal na zadnjem robu vesolja, ni bilo več ničesar, na kar bi se lahko ozrl nazaj. Samo šepet in sijoč spomin.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Napaka pri nalaganju glasovne beležke: $e';
  }

  @override
  String get herTurluSoruVe => 'Za vsa vprašanja in predloge';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Rahel dež in lofi ritem v sinhronizaciji z bralci v tihi sobi';

  @override
  String get profilCodex1 => '- Profil - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Napaka pri predvajanju glasbe: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Tapnite ikono komentarja na dnu zaslona za branje, da napišete komentar o poglavju. Izberete lahko tudi odstavek, da pustite komentar v vrstici neposredno v tem določenem razdelku.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Včeraj $DateFormat.Hm().format(datum)';
  }

  @override
  String get gozDinlendirmeMaviIsik =>
      '👁 Počitek za oči (filter modre svetlobe)';

  @override
  String get podcastTarzi => 'slog podcasta';

  @override
  String get tumHikayeler => 'Vse zgodbe';

  @override
  String get baslangic => 'Začetek';

  @override
  String get kararAnketiEkle => 'Dodaj anketo o odločitvi';

  @override
  String get buttonInTheBottom =>
      'gumb v spodnjem meniju, da ustvarite novo zgodbo. Dodajte naslov, naslovno sliko, kategorijo, oznake in podatke o liku. Nato izberite med';

  @override
  String get dileGoreBildirimGonder => 'POŠLJI OBVESTILO PO JEZIKU';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Kliknite zgodbo na domači strani ali v razdelku Razišči. Na strani s podrobnostmi zgodbe';

  @override
  String get oGeceSokakLambalari2 =>
      'Ulične luči tisto noč niso nikoli ugasnile. But the darkness was sharper than ever...';

  @override
  String get interaktif => 'interaktivni';

  @override
  String get codexYazari => 'Avtor kodeksa';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Napaka pri branju potegov (Preverite pravila): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Če se naročite na tega avtorja, dobite dostop do ekskluzivnih epizod, vsebine v zakulisju in privilegijev avtorske skupnosti.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.pred uro';
  }

  @override
  String get comez => 'novinec';

  @override
  String get introduceTuCorreoPara =>
      'Introduce tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'Obvestilo po jeziku';

  @override
  String get topluAlimdaBolumUcreti => 'Section Fee for Bulk Purchase';

  @override
  String get fotograf => 'fotografija';

  @override
  String get donusumOrani => 'Stopnja konverzije';

  @override
  String get kategoriSecin => 'Izberite kategorijo';

  @override
  String get netGelirYazaraKalan => 'Net Income (Remainder to Author)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'V poglavjih z zvočno pripovedjo se odpre vrhunski zvočni predvajalnik. Ponuja funkcije, kot so sledenje besedilu v slogu karaok, izenačevalnik, zaznamki, nadzor hitrosti, časovnik izklopa in prenosi.';

  @override
  String get geceOkumalari => 'Nočna branja';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'Na vašem profilu in komentarjih se prikaže ekskluzivna značka.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'Ta zgodba je brezplačna. Spremenite možnosti oblikovanja cen v nastavitvah, da začnete služiti kovance.';

  @override
  String get kullaniciDuzeltildi => '] popravljen uporabnik.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Tukaj je vse precej drugače, kot se zdi ...';

  @override
  String get genelBakis => 'PREGLED';

  @override
  String countKisi(int count) {
    return '$count ljudi';
  }

  @override
  String hataE1(Object e) {
    return 'Napaka: $e';
  }

  @override
  String get secenekB => 'Možnost B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:rekel|je vprašal|kričal|šepetal|rekel)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] KOVANC CODEX';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins are the in-app virtual currency. Prislužite si jih lahko tako, da:\\n\\n• vsakodnevno prijavo\\n• branje zgodb\\n• odhod\\n• pridobivanje značk za dosežke\\n• visoko uvrstitev na lestvici najboljših\\n\\nKovance lahko kupite tudi v trgovini s kovanci prek Google Play.';

  @override
  String get yonetDuzenle => 'Upravljanje in urejanje';

  @override
  String get sonSoruSeninHikyen => 'Last question: How should your story end?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'You can start reading by pressing the button. Na bralnem zaslonu lahko spremenite velikost besedila, pisavo, razmik med vrsticami in temo za branje (svetlo, temno, sepija, papir).';

  @override
  String get tamamlandi1 => 'dokončana';

  @override
  String get takipciler => 'sledilci';

  @override
  String get dugum => 'Vozlišče';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Pridružite se nam, da napišete svojo zgodbo, razpravljate s skupnostjo in več.';

  @override
  String get premiumEserinizBulunmuyor => 'Nimate Premium dela';

  @override
  String get huzun => '#žalost';

  @override
  String get buyukSavaslarVeZaferler => 'Velike bitke in zmage';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTIKA] ProfileCheckWrapper -> Vrnitev CompleteProfileScreen';

  @override
  String get takipEt => 'SLEDI';

  @override
  String get noPremiumStoriesYet => 'Premium zgodb še ni';

  @override
  String get turkceTr => 'turščina (TR)';

  @override
  String get islemler => 'Transakcije';

  @override
  String get dengeliOkuma => 'URAVNOTEŽENO BRANJE';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Sledijo nam sence preteklosti...';

  @override
  String get ortKalmaSuresi => 'Povpr. Dolžina bivanja';

  @override
  String get kufur1 => 'preklinjanje1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Razdelek: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Pomagajte temu avtorju ustvariti boljše zgodbe in ustvariti nove svetove tako, da ga podprete! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Povežite svojo z objavljeno zgodbo.';

  @override
  String get aktifKullanicilarGorecek => 'Aktivno (uporabniki bodo videli)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders bere v tem razdelku';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Odkrijte - Codex';
  }

  @override
  String get butonunaTiklayin => 'Kliknite gumb.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'Moram ti povedati veliko skrivnost... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount ljudi trenutno bere to zgodbo z vami';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Razprave - Codex';
  }

  @override
  String get channelNameOnProfile => 'Ime kanala v profilu';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Napaka začetnega sporočila: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'AKTIVNE BRALNE URE V DNEVU';

  @override
  String get profilimCodex => 'Moj profil - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'S klikom si lahko ogledate vse zgodbe, ki ste jih prebrali, zadnjo epizodo, ki ste jo prekinili, in čas branja.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTIKA] ProfileCheckWrapper -> Vrnitev glavnega zaslona!';

  @override
  String get bunuOkuyanlarSunuDa => 'Ljudje, ki berejo to, berejo tudi to';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Tukaj upravljajte obvestila, ki se prikažejo, ko uporabniki odprejo aplikacijo ali spletno stran, njihovo trajanje in razmerje ogledov/klikov.';

  @override
  String get banaGercektenGuveniyorMusun => 'Mi res zaupaš?';

  @override
  String get yazaski => 'SummerLove';

  @override
  String get kagit1 => 'papir';

  @override
  String get chaptersWithAudioNarration =>
      'Poglavja z zvočno pripovedjo odprejo vrhunski zvočni predvajalnik, ki vključuje sledenje besedilu v slogu karaok, izenačevalnik, zaznamke, nadzor hitrosti, časovnik za spanje in možnosti prenosa.';

  @override
  String get isimsizEser => 'Delo brez naslova';

  @override
  String get henuzHikayeBulunamadi => 'Ni še najdenih zgodb';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Raziščite - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Zvok, ki ga slišite, ko zaprete oči, je pravzaprav tihi krik preteklosti.';

  @override
  String get kullaniciYok => 'Brez uporabnikov!';

  @override
  String get str1824Yas => '18 - 24 let';

  @override
  String get yorumOrani => 'Stopnja komentarja';

  @override
  String get isimsizKitap => 'Knjiga brez naslova';

  @override
  String get muzikJustaudioIleBaslatildi => 'Glasba se je začela z just_audio.';

  @override
  String get terkNoktasi => '🔴 Točka zapustitve';

  @override
  String get italya => 'Italija';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Kovanci';
  }

  @override
  String get sistemYapilandirma => 'SISTEM IN KONFIGURACIJA';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinutes pred minutami';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'Kaj počneš v prostem času?';

  @override
  String get ara => 'Iskanje ...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours pred urami';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Kovanci';
  }

  @override
  String get acilisPopupDuyurulari => 'Odpiranje pojavnih obvestil';

  @override
  String get zorBirKararVermek =>
      'Sprejeti moraš težko odločitev. Karkoli narediš?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] je všečkal nekaj, kar ste dali v skupno rabo.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin => 'Naj odpre skrivna vrata v gradu';

  @override
  String get sistemMesaji => 'Sistemsko sporočilo';

  @override
  String get codex => 'Kodeks ✨';

  @override
  String get hedefDil => 'Ciljni jezik';

  @override
  String get ozet => 'POVZETEK';

  @override
  String get satislar => 'PRODAJA';

  @override
  String get odemeler => 'PLAČILA';

  @override
  String get magaza => 'TRGOVINA';

  @override
  String get belirtmekIstemiyorum => 'Raje ne povej';

  @override
  String get sohbetEt => 'Klepetajte';

  @override
  String get begeni => 'Všeč mi je';

  @override
  String get yeniYanit => 'Nov odgovor';

  @override
  String get konumIzniReddedildi => 'Dovoljenje za lokacijo zavrnjeno';

  @override
  String get harikaBirHikayeYaz => 'Napišite odlično zgodbo!';

  @override
  String get paylas => 'Delite';

  @override
  String get yolunSonuBelirsiz => 'Konec poti je negotov ...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Zaslužek, nakup in odgovornosti';

  @override
  String get codexWrapped1 => 'Kodeks zavit';

  @override
  String get memberAddedSuccessfully => 'Član je bil uspešno dodan!';

  @override
  String get addMember => 'Dodaj člana';

  @override
  String get searchByUsername => 'Iskanje po uporabniškem imenu ...';

  @override
  String get shareChannel => 'Delite kanal';

  @override
  String get addMembers1 => 'Dodajte člane';

  @override
  String get editChannel1 => 'Uredi kanal';

  @override
  String get deleteChannel => 'Izbriši kanal';

  @override
  String get thisActionCannotBeUndone => 'Tega dejanja ni mogoče razveljaviti';

  @override
  String get deleteChannel1 => 'Želite izbrisati kanal?';

  @override
  String get leaveChannel => 'Zapusti kanal';

  @override
  String get youWillNoLongerReceiveMessages =>
      'Ne boste več prejemali sporočil';

  @override
  String get leaveChannel1 => 'Želite zapustiti kanal?';

  @override
  String get inviteOthersToJoin => 'Povabite druge, da se pridružijo';

  @override
  String get channelId => 'ID kanala';

  @override
  String get channelIdCopiedToClipboard => 'ID kanala je kopiran v odložišče';

  @override
  String get channelOwner => 'LASTNIK KANALA';

  @override
  String get roomManagement => 'UPRAVLJANJE SOB';

  @override
  String get changePassword1 => 'Spremeni geslo';

  @override
  String get detayPaneli => 'Plošča s podrobnostmi';

  @override
  String get dilLanguage => 'Jezik';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Sistem za popravilo';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Napišite osupljiv stavek ali citat, da pritegnete bralce.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Dodate lahko kratek podnaslov ali kontekst.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Naložite fotografijo ozadja po meri ali prilagodite barvne prelive.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'Dajte svoji zgodbi osupljivo ime';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Imam avtorske pravice za to zgodbo.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Ta zgodba vsebuje vsebino za odrasle.';

  @override
  String get codexOriginals1 => 'Codex Originals';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Najbolj brane in obravnavane zgodbe v skupnosti';

  @override
  String get enCokOkunan10Hikaye => '10 najbolj branih zgodb';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Čarovnija, pustolovščina, šola in poglobljena vesolja';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Visoko ocenjeni skriti dragulji, ki čakajo, da jih odkrijete';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Upravljajte varnost svojega računa in uporabniške nastavitve.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Zaslužite s svojimi deli, nadgradite status avtorja in se pridružite dogodkom.';

  @override
  String get toplulukEtkinlikler => 'Skupnost in dogodki';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Pravila platforme, pogoji uporabe in pravilniki o zasebnosti.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Dostopajte do orodij za upravljanje sistema, moderiranje, finance in predstavitev.';

  @override
  String get kutuphane => 'Knjižnica';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'Ustvarite roman ali zgodbo';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Ta kanal je namenjen opozorilom v aplikaciji.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Pošilja obvestila emoji glede na jezik naprave.';

  @override
  String get addPeopleToRoom => 'Dodajte osebe v sobo';

  @override
  String get searchMembers1 => 'Iskanje članov';

  @override
  String get noAccessibleMembersFound => 'Ni dostopnih članov.';

  @override
  String get roomName => 'Ime sobe';

  @override
  String get categoryName => 'Ime kategorije';

  @override
  String get voiceRoomFree => 'Glasovna soba (brezplačno)';

  @override
  String get imageUrlOptional => 'URL slike (izbirno)';

  @override
  String get perdePitch => 'Pitch';

  @override
  String get syncStats => 'Sinhronizacija statistike';

  @override
  String get shareToChannel => 'Delite s kanalom';

  @override
  String commentCountYorum(int count) {
    return '$count Komentarji';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Zgodbe • $stories Sledilci';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Ustvarjeno s Codexom';
  }

  @override
  String priceCoinAy(String price) {
    return '$price kovanci/mesec';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes min';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Besede';
  }

  @override
  String durumStatus(String status) {
    return 'STANJE: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'VELIKOST LOGOTIPA: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'DATUM: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Vnesite oznako in pritisnite Enter';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Vnesite ime znaka in pritisnite Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Ekskluzivna serija, ki jo lahko berete samo na Codexu';

  @override
  String codexWrappedYear(String year) {
    return 'Codex zavito $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 Codex zavito $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'Oznaka $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'Jaz sem $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ Sistem popravljen: $result';
  }

  @override
  String get varsayilan => 'PRIVZETO';

  @override
  String get ornBolum4tenDiyalog => 'Npr. nepozaben dialog iz 4. poglavja ...';

  @override
  String get profilFotografiSubtitle =>
      'Okrogel avatar, ki se bo pojavil v vaših zgodbah in komentarjih.';

  @override
  String get kapakFotografiSubtitle =>
      'Širok vizualni prikaz na vrhu vašega profila. Priporočeno: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName vam je podaril poglavje \"$senderName\"!';
  }

  @override
  String get birOkur => 'Bralec';

  @override
  String get codysStudyo => 'CODY\'S STUDIO';

  @override
  String get yeniCodysTeaserOlustur => 'Ustvari nov Codyjev teaser';

  @override
  String get codysYayinla => 'Objavi Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Objavite Codyjevo dražljivko na Explore';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Story Connection (izbirno)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Povežite svojo Codyjevo zbadljivko z eno od vaših objavljenih zgodb.';

  @override
  String get alintiTeaserMetni => '2. Citat in zbadljivo besedilo';

  @override
  String get yazarNotuAciklama => '3. Opomba/opis avtorja (neobvezno)';

  @override
  String get gorselDegradeTasarimi => '4. Vizualno in gradientno oblikovanje';

  @override
  String get bagimsizCodys => 'Independent Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Nimate objavljenih zgodb. Codyja lahko objavite tudi neodvisno.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Za skupno rabo Codyja se morate prijaviti.';

  @override
  String get codysBasariylaYayinlandi => 'Cody je uspešno objavljen! 🎉';

  @override
  String get codysOlusturCodex => 'Ustvari Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Ali ste prepričani, da želite izbrisati vozlišče \"$title\"?';
  }

  @override
  String dugumSilindi(String title) {
    return '»$title« izbrisano.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Preberite to čudovito interaktivno zgodbo v aplikaciji Codex: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Napišite kratek opis, da pritegnete bralce. To je predstavitveno besedilo za vašo zgodbo ...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Gesla ni bilo mogoče ustvariti: $error';
  }

  @override
  String get buradanBaslaUst => '1. ZAČNITE TUKAJ';

  @override
  String get hikayeSonuUst => 'KONEC ZGODBE';

  @override
  String get kararNoktasiUst => 'TOČKA ODLOČITVE';

  @override
  String get son => 'Konec';

  @override
  String get eksik => 'manjka';

  @override
  String get baslikZorunlu => 'NASLOV *';

  @override
  String get kategoriZorunlu => 'KATEGORIJA *';

  @override
  String get dilZorunlu => 'JEZIK *';

  @override
  String get hedefKitle => 'CILJNO OBČINSTVO';

  @override
  String get kapakResmiUst => 'NASLOVNA SLIKA';

  @override
  String get orijinal => 'Original';

  @override
  String get isimsizHikaye => 'Zgodba brez naslova';

  @override
  String get azOnce => 'Pravkar';

  @override
  String get begen => 'Všeč mi je';

  @override
  String get yorum => 'Komentiraj';

  @override
  String get hediye => 'Darilo';

  @override
  String get geri => 'Nazaj';

  @override
  String get yetiskin => 'Zrelo';

  @override
  String get karakterler => 'Znaki';

  @override
  String get evet => 'ja';

  @override
  String get hayir => 'št';

  @override
  String get genel => 'Splošno';

  @override
  String get detaylar => 'Podrobnosti';

  @override
  String get ayarlar => 'nastavitve';

  @override
  String get yeniHikayeOlustur => 'Ustvari novo zgodbo';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Določite osnovne informacije svoje zgodbe';

  @override
  String get anonim => 'Anonimno';

  @override
  String get bolumlerUpper => 'POGLAVJA';

  @override
  String get yazarUpper => 'AVTOR';

  @override
  String get yorumlarUpper => 'KOMENTARJI';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'INTERAKTIVNO';

  @override
  String get goruntulenmeStat => 'Pogledi';

  @override
  String get begeniStat => 'Všeč mi je';

  @override
  String get yorumStat => 'Komentarji';

  @override
  String get kelimeStat => 'Besede';

  @override
  String get okumaStat => 'Čas branja';

  @override
  String get yayinTarihiLabel => 'Datum objave';

  @override
  String get durumLabel => 'Stanje';

  @override
  String get dilLabel => 'Jezik';

  @override
  String get telifLabel => 'Avtorske pravice';

  @override
  String get hedefKitleLabel => 'Ciljna publika';

  @override
  String get kelimeSuffix => 'besede';

  @override
  String get dakikaSuffix => 'min';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return 'Poglavje $number';
  }

  @override
  String get badgeOriginal => 'ORIGINAL';

  @override
  String get readsCountSuffix => 'bere';

  @override
  String get likesCountSuffix => 'Všeč mi je';

  @override
  String get collectionNightReadsTitle => 'Nočno branje';

  @override
  String get collectionNightReadsSubtitle =>
      'Poglobljene skrivnostne in srhljivke pred spanjem';

  @override
  String get collectionEpicWorldsTitle => 'Epski svetovi';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Čarobna kraljestva, zmaji in legendarna potovanja';

  @override
  String get collectionHeartbeatTitle => 'Srčni utrip';

  @override
  String get collectionHeartbeatSubtitle =>
      'Strastne romance, nepozabna srečanja in intenzivna čustva';

  @override
  String get tagTrailers => '🎬 Napovedniki';

  @override
  String get tagAudio => '🎙️ Avdio';

  @override
  String get tagNewDiscoveries => '✨ Nova odkritja';

  @override
  String get startCodysFeed => 'Zaženi Codyjev vir';

  @override
  String get firstChapter => '1. poglavje';

  @override
  String get untitledBook => 'Knjiga brez naslova';

  @override
  String get tagGlobal => 'Globalno';

  @override
  String get enYeni => 'Najnovejša';

  @override
  String get sonuc => 'Rezultati';

  @override
  String get aboutUs => 'O nas';

  @override
  String get rules => 'Pravila skupnosti';

  @override
  String get contact => 'Kontakt in podpora';

  @override
  String get legalNotice => 'Pravno obvestilo';

  @override
  String get aboutUsTitle => 'O Codexu';

  @override
  String get aboutUsContent =>
      'DOBRODOŠLI V CODEXU – PRIHODNOSTI DIGITALNEGA PRIPOVEDOVANJA\n\n1. KDO SMO\nCodex je interaktivna platforma za branje zgodb in kreativno pisanje naslednje generacije, namenjena bralcem in avtorjem po vsem svetu. Združujemo impresivno vizualno zasnovo, mehaniko izbire pripovedi, ki temelji na panogah, razprave skupnosti in monetizacijo ustvarjalcev v brezhibno izkušnjo na več platformah, ki je na voljo v spletu, iOS in Android.\n\n2. INTERAKTIVNA BRALNA IZKUŠNJA\n- Izbire bralca: oblikujte zgodbo na ključnih stičiščih in raziščite alternativne konce.\n- Cody Short Quotes: Odkrijte očarljive zgodbe, citate in zbadljivke, ustvarjene z gradientnimi karticami po meri.\n- Zvok in pripoved: poslušajte zgodbe z bogatim zvokom pripovedi in poglobljenim predvajanjem zvočnega zapisa.\n- Razprave v živo in komentarji v vrstici: povežite se s kolegi bralci neposredno znotraj odstavkov poglavja.\n\n3. ZA PISATELJE IN USTVARJALCE\n- Monetizacija ustvarjalca: zaslužite s svojimi zgodbami s prvovrstnimi zaklepi poglavij, napitninami bralcev in ekskluzivnimi avtorskimi naročninami.\n- Creator Studio: Osnutki zgodb, upravljanje listov z znaki, nastavitev vozlišč vej, spremljanje analitike in prilagajanje cen za odklepanje poglavij.\n- Značke preverjenega avtorja: ustvarite ugled, pridobite vidnost na priljubljenih panojih in dvignite zaslužek neposredno na svoj bančni račun.\n\n4. GLOBALNA DOSTOPNOST\nCodex je lokaliziran v 60 svetovnih jezikov s takojšnjim prevodom in odzivnim spletnim dizajnom, kar daje moč pripovedovalcem zgodb in bralcem na vseh celinah.\n\nPoslanstvo: Opolnomočiti vsak glas, da pove svojo zgodbo in bralcem ponuditi brezmejne poglobljene svetove.';

  @override
  String get communityRulesTitle => 'Smernice skupnosti in pravila o vsebini';

  @override
  String get communityRulesContent =>
      'SMERNICE SKUPNOSTI IN POLITIKE VSEBINE CODEX\nZadnja posodobitev: 2026\n\n1. SPOŠTOVANJE IN VARNOST\nCodex je prijetna skupnost za ustvarjalno izražanje. Ohranjamo ničelno toleranco do:\n- Nadlegovanje, ustrahovanje, grožnje ali sovražni govor, ki cilja na raso, etnično pripadnost, vero, invalidnost, spol ali spolno usmerjenost.\n- Doxxing, deljenje zasebnih osebnih podatkov ali lažno predstavljanje drugih posameznikov ali ustvarjalcev.\n\n2. INTELEKTUALNA LASTNINA IN IZVIRNO DELO\n- Za izvirne zgodbe, objavljene na Codexu, obdržite 100 % svojih pravic intelektualne lastnine.\n- Plagiatorstvo, kopiranje, prevajanje brez izrecnega dovoljenja ali nalaganje avtorsko zaščitenih del je strogo prepovedano.\n– Posledica ponavljajoče se kršitve avtorskih pravic je trajna ukinitev računa in odstranitev vsebine.\n\n3. ZRELA IN OBČUTLJIVA VSEBINA\n- Zgodbe, ki vsebujejo teme za odrasle (nasilje, eksplicitna romanca, psihološki trilerji), morajo biti ob objavi ustrezno označene z oznako 18+ za odrasle.\n- Neoznačena eksplicitna vsebina ali vsebina, ki škoduje mladoletnikom, bo takoj trajno izbrisana.\n\n4. POŠTENA UPORABA IN RAVNANJE SKUPNOSTI\n- Ne pošiljajte neželene pošte razdelkov za komentarje, razpravnih desk ali bralnih seznamov s promocijskimi povezavami ali nepomembno vsebino.\n- Manipulacija z meritvami branja, umetno spodbujanje glasovanja ali podrejanje računov je strogo prepovedano.';

  @override
  String get contactUsTitle => 'Center za stike in pomoč';

  @override
  String get contactUsContent =>
      'POTREBUJETE POMOČ ALI IMATE VPRAŠANJA? TU SMO ZA VAS\n\n1. URADNA E-POŠTA PODPORE\nZa tehnično pomoč, poizvedbe o računu, vprašanja o plačilu/denarnici ali splošne povratne informacije:\n- E-pošta: hello@codexstories.com\n- Običajni odzivni čas: v 24-48 delovnih urah.\n\n2. PODPORA AVTORJU IN PREVERJANJU\nČe ste pisec, ki se prijavlja za status preverjene značke, partnerstvo s prihodki od naročnin ali pogodbene poizvedbe:\n– Predpona vrstice z zadevo: [Podpora avtorju] ali [Zahteva za preverjanje]\n- Pošlji na: hello@codexstories.com\n\n3. OBVESTILA O ODSTRANITVI AVTORSKIH PRAVIC IN DMCA\nČe menite, da vsebina na Codexu krši vaše avtorske pravice, navedite:\n- Identifikacija avtorsko zaščitenega dela.\n– URL/povezava gradiva, ki krši avtorske pravice.\n- Dokazilo o lastništvu in kontaktne podatke.\n- Pošlji na: hello@codexstories.com z zadevo [Obvestilo DMCA].\n\n4. DRUŽBA IN SKUPNOST\nSpremljajte naše uradne kanale za posodobitve platforme, pisna tekmovanja in bralne izzive.';

  @override
  String get legalDisclosureFullContent =>
      'PRAVNE INFORMACIJE, POLITIKA MONETIZACIJE IN ODPOVED ODGOVORNOSTI\nZadnja posodobitev: 2026\n\n1. GOSPODARSTVO DIGITALNIH KOVANCEV\n- Kovanci, kupljeni v Codexu, so virtualni izdelki v aplikaciji, ki se uporabljajo izključno za odklepanje vrhunskih poglavij, avtorjem nasvetov in dostop do ekskluzivne vsebine.\n- Virtualni kovanci nimajo denarnega ekvivalenta in jih ni mogoče povrniti ali prenesti zunaj platforme.\n\n2. ZASLUŽKI IN DVIGI ZA PISATELJE\n- Preverjeni pisci, ki zaslužijo kovance prek zaklenjenih poglavij, naročniških vozovnic in nasvetov, lahko zahtevajo fiat izplačila prek denarnice Writer Wallet.\n- Za zahteve za izplačilo veljajo najnižji pragi dviga, preverjanje standardne obdelave in regionalni davčni predpisi.\n\n3. PRISTOJBINA ZA PLATFORMO IN OPERATIVNI STROŠKI\n- Codex obdrži standardno pristojbino za platformo za kritje strežniške infrastrukture, shranjevanja podatkov v oblaku, provizij plačilnega procesorja in stalnega vzdrževanja funkcij.\n\n4. ODPOVED ODGOVORNOSTI\n- Vse zgodbe, komentarji in razprave, ki jih ustvarijo uporabniki, predstavljajo izključno stališča njihovih avtorjev.\n- Codex ne jamči, da bo storitev neprekinjena ali brez napak, vendar si prizadeva za maksimalno zanesljivost in celovitost podatkov.';

  @override
  String get webGuestBannerText =>
      'Prijavite se, če želite brati zgodbe in poglavja o Codexu.';

  @override
  String get storyPricingSettings => 'Nastavitve cen zgodbe';

  @override
  String get manageStory => 'Upravljaj';

  @override
  String get notificationsSeoDesc =>
      'Center za obvestila in povratne informacije Codex.';

  @override
  String get notificationsSubtitle =>
      'Dejavnost vaših zgodb, bralne interakcije in obvestila skupnosti';

  @override
  String get markAllReadSuccess => 'Vsa obvestila označena kot prebrana.';

  @override
  String get supportAndFeedback => 'Podpora in povratne informacije';

  @override
  String get noNotificationsYet => 'Ni še obvestil.';

  @override
  String get contactCodexTeam => 'Kontaktirajte skupino Codex';

  @override
  String get contactCodexTeamDesc =>
      'Delite z nami svoje povratne informacije, ideje o funkcijah ali tehnične težave.';

  @override
  String get feedbackSentSuccess =>
      'Vaša povratna informacija je bila uspešno poslana. Hvala!';

  @override
  String get loginToViewNotifications => 'Za ogled obvestil se prijavite';

  @override
  String get leaderboardSeoDesc =>
      'Lestvica Codexa: najvišje uvrščeni pisci, priljubljena dela in najbolj aktivni bralci.';

  @override
  String get leaderboardSubtitle =>
      'Najbolj uvrščeni pisci, priljubljena dela in najbolj aktivni bralci na Codexu';

  @override
  String get metricReads => 'bere';

  @override
  String get liste => 'Seznam';

  @override
  String get alinti => 'Citat';

  @override
  String get kategorilerVeKanallar => 'Kategorije in kanali';

  @override
  String get tartismaBaslatAciklama =>
      'Delite svoje misli s skupnostjo, postavljajte vprašanja ali razpravljajte o teorijah.';

  @override
  String get reklamKoduHtmlScript =>
      'Oglasna koda (HTML / skript / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'za hitro objavo';

  @override
  String get gundemdekiKonular => 'Priljubljene teme';

  @override
  String get ilkTartismayiSenBaslat =>
      'Tukaj še ni odprta nobena tema. Bodite prvi, ki bo začel razpravo!';

  @override
  String get etiketEkleHint =>
      'Dodajte oznake (npr. #fantasy, #characters) ...';

  @override
  String get tartismaIcerigi => 'Vsebina razprave';

  @override
  String get hikayeBagla => 'Priloži zgodbo';

  @override
  String get reklamKoduHint =>
      'Tukaj prilepite kodo <script>...</script> ali <ins class=\'adsbygoogle\'>...</ins>';

  @override
  String get inceleDetay => 'Raziščite';

  @override
  String get sohbetlerdeAra => 'Išči v klepetih ...';

  @override
  String get bannerBaslik => 'Naslov pasice';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Omogoča izvorne in skriptne umestitve oglasov po spletnem mestu.';

  @override
  String get saatOnce => 'pred urami';

  @override
  String get lutfenBirBaslikGirin => 'Vnesite naslov';

  @override
  String get sponsorlu => 'Sponzorirano';

  @override
  String get sponsorluIcerik => 'Sponzorirana vsebina';

  @override
  String get gorsel => 'Slika';

  @override
  String get kanallardaAra => 'Iskanje v kanalih ...';

  @override
  String get sen => 'Ti';

  @override
  String get tartismaBasariylaOlusturuldu =>
      'Razprava je bila uspešno objavljena!';

  @override
  String get oku => 'Preberi';

  @override
  String get tartismaIcerikHint => 'Kaj misliš? Tukaj napišite podrobnosti ...';

  @override
  String get hikayeSec => 'Izberite zgodbo';

  @override
  String get tartismaBasligiHint =>
      'Napišite prepričljiv naslov, ki povzema glavno temo ...';

  @override
  String get sponsorluIcerikAciklama =>
      'Izbrana priporočila in objave založnikov za našo skupnost.';

  @override
  String get baglantiPanoyaKopyalandi => 'Povezava je kopirana v odložišče!';

  @override
  String get haftaninYazarlari => 'Pisatelji tedna';

  @override
  String get egik => 'Ležeče';

  @override
  String get birHataOlustu => 'Prišlo je do napake';

  @override
  String get teoriVeInceleme => 'Teorija in pregled';

  @override
  String get yenile => 'Osveži';

  @override
  String get gorselEkle => 'Dodaj sliko';

  @override
  String get ayarlarBasariylaKaydedildi => 'Nastavitve uspešno shranjene!';

  @override
  String get lutfenBirIcerikGirin => 'Vnesite vsebino razprave';

  @override
  String get yazarlarYukleniyor => 'Nalaganje avtorjev ...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Nastavitve sponzorske/promocijske pasice po meri';

  @override
  String get sonucBulunamadi => 'Ni rezultatov';

  @override
  String get ornekBannerAciklama =>
      'npr.: Odkrijte našo novo domišljijsko serijo zdaj!';

  @override
  String get yeniBirTartismaBaslat => 'Začni novo razpravo';

  @override
  String get iptal => 'Prekliči';

  @override
  String get dakikaOnce => 'pred minutami';

  @override
  String get mesajlar => 'Sporočila';

  @override
  String get toplulukKurallariKisa =>
      'Uporabljajte spoštljiv jezik, opozorite na spojlerje in spoštujte avtorske pravice.';

  @override
  String get ornekBannerBaslik => 'npr.: Predstavljena knjiga tedna';

  @override
  String get birKanalSecin => 'Izberite kanal';

  @override
  String get reklamAyarlariniKaydet => 'Shrani nastavitve oglasov';

  @override
  String get bannerHedefBaglanti => 'Ciljna povezava pasice (URL)';

  @override
  String get kanallar => 'Kanali';

  @override
  String get reklamlariEtkinlestir => 'Omogoči oglase';

  @override
  String get tartismaBasligi => 'Naslov razprave';

  @override
  String get kalin => 'Krepko';

  @override
  String get hikayeAraHint => 'Poiščite naslov zgodbe ali avtorja ...';

  @override
  String get bagliHikaye => 'Priložena zgodba';

  @override
  String get yeniBirSohbetBaslatin =>
      'Iščite ali uporabite gumb za novo sporočilo, da začnete klepetati z bralcem ali piscem.';

  @override
  String get tartismayiYayinla => 'Objavi razpravo';

  @override
  String get profil => 'Profil';

  @override
  String get yazarlikTavsiyesi => 'Nasveti za pisanje';

  @override
  String get kod => 'Koda';

  @override
  String get reklamYonetimi => 'Upravljanje oglasov';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Delite svoje misli, teorije ali vprašanja s skupnostjo ...';

  @override
  String get reklamYonetimiAciklama =>
      'Konfigurirajte oglasne in sponzorske prostore na spletnem mestu.';

  @override
  String get toplulukKurallari => 'Smernice skupnosti';

  @override
  String get hikayeHakkinda => 'O Storyju';

  @override
  String get bannerAciklama => 'Opis pasice';

  @override
  String get bannerGorselUrl => 'URL slike pasice';

  @override
  String get direktMesajlar => 'Neposredna sporočila';

  @override
  String get kesfet => 'Raziščite';

  @override
  String get birSohbetSecin => 'Izberite klepet';

  @override
  String get pulseSixtyLanguagesLiterature => 'Literatura v 60 jezikih';

  @override
  String get pulseAudioStoriesAndNarration => 'Zvočne zgodbe in pripovedovanje';

  @override
  String get pulseInteractiveAndCoAuthored => 'Interaktivno in večavtorsko';

  @override
  String get pulseWriterAndReaderClubs => 'Klubi pisateljev in bralcev';

  @override
  String get appleSignInAdminTitle => 'Prijava z Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Prikažite ali skrijte možnost Prijava z Apple za spletne in mobilne uporabnike.';

  @override
  String get secureAuthNote =>
      'Varna in šifrirana prijava • Vaša zasebnost je zaščitena';

  @override
  String get kitapKulubu => 'Knjižni klub';

  @override
  String get yazarlikTavsiyeleri => 'Nasveti za pisanje';

  @override
  String get karakterAnalizi => 'Analiza likov';

  @override
  String get evrenTasarimi => 'Gradnja sveta';

  @override
  String get sesliHikayeler => 'Zvočne zgodbe';

  @override
  String get codexUyesi => 'Član Codexa';

  @override
  String get tartisma => 'Razprava';

  @override
  String get tumAkis => 'Vsi viri';

  @override
  String get populerVeTrend => 'Priljubljeno in v trendu';

  @override
  String get benimBasliklarim => 'Moje teme';

  @override
  String get okur => 'Bralec';

  @override
  String get anladim => 'RAZUMEM';

  @override
  String get baglantiyiKopyala => 'Kopiraj povezavo';

  @override
  String get tartisBaglantiKopyalandi =>
      'Povezava do razprave je kopirana v odložišče!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Ali ste prepričani, da želite izbrisati ta komentar?';

  @override
  String get yorumuSil => 'Izbriši komentar';

  @override
  String get userProfileNotFoundDesc =>
      'Uporabniški profil, ki ga iščete, ne obstaja ali je bil izbrisan.';

  @override
  String get accountDeleted => 'Račun izbrisan';

  @override
  String get accountDeletedDesc =>
      'Ta uporabnik je izbrisal svoj račun ali pa račun ni več aktiven.';

  @override
  String get yazaraAboneOl => 'Naročite se na avtorja';

  @override
  String get jetonPaketleri => 'Paketi kovancev';

  @override
  String get codyBaglantisiKopyalandi =>
      'Povezava Cody\'s je kopirana v odložišče!';

  @override
  String get seckinIcerik => 'Vrhunska vsebina';

  @override
  String get yazarProfilineGit => 'POJDI NA PROFIL';

  @override
  String get kayitliKitaplar => 'Shranjene zgodbe';

  @override
  String get kutuphanemdeAraHint => 'Išči v knjižnici (naslov, avtor)...';

  @override
  String get sonEklenenler => 'Nedavno dodano';

  @override
  String get sonOkunanlar => 'Nedavno prebrano';

  @override
  String get dilVeBolge => 'Jezik in regija';

  @override
  String get gorselIipucu => 'Nasvet za sliko';

  @override
  String get galeriyiAc => 'Odpri galerijo';

  @override
  String get versiyon => 'Različica';

  @override
  String get bugunKatildin => 'Pridružil se danes';

  @override
  String get bugunKatildi => 'Pridružil se danes';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Niste še naročeni na nobenega avtorja.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Naročite se lahko na svoje najljubše avtorje in jih podprete.';

  @override
  String get toplamAbonelik => 'Skupaj naročnin';

  @override
  String get sizeOzelAvantajlar => 'Vaše ekskluzivne ugodnosti:';

  @override
  String get bolumOkundu => 'poglavij prebrano';

  @override
  String get kararSorusu => 'Vprašanje za odločitev';

  @override
  String get kararSorusuOrnek => 'npr. Ali naj Sarah odpre vrata?';

  @override
  String get henuzAbonenizBulunmuyor => 'Nimate še naročnikov.';

  @override
  String get satinAlAction => 'KUPI';

  @override
  String get tumunuSatinAl => 'Kupi vsa poglavja';

  @override
  String get tumBolumleriTekSeferdeAc => 'Odkleni vsa poglavja hkrati';

  @override
  String get tumBolumlerAcildi => 'Vsa poglavja so odklenjena! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'Cene so uspešno posodobljene! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Nastavite cene poglavij in skupinskega odklepanja';

  @override
  String get yetersizBakiyeHata =>
      'Nezadostno dobroimetje ali pa je prišlo do napake.';

  @override
  String get readAction => 'Beri';

  @override
  String get inceleAction => 'Ogled';

  @override
  String get yeniListeOlustur => 'Ustvari nov seznam';

  @override
  String get koleksiyonOlusturuldu => 'Zbirka ustvarjena!';

  @override
  String get listeyiSil => 'Izbriši seznam';

  @override
  String get listeSilindi => 'Seznam izbrisan.';

  @override
  String get inLibrary => 'V knjižnici';

  @override
  String get addToLibrary => 'Dodaj v knjižnico';

  @override
  String get harikaExclamation => 'Super!';

  @override
  String get abonelereSunulanAvantajlar => 'Ugodnosti za naročnike:';

  @override
  String get toplamAbone => 'Skupaj naročnikov';

  @override
  String get communityNewsHeadline => 'Utrip skupnosti';

  @override
  String get communityLiveBadge => 'V ŽIVO';

  @override
  String communityUserJoined(String name) {
    return '$name se je pridružil(a) Codexu! Dobrodošli! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name je objavil(a) svojo prvo knjigo: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name je delil(a) novo zgodbo: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» je zdaj med priljubljenimi! 🔥';
  }

  @override
  String get communityJustNow => 'Pravkar';

  @override
  String get communityViewAction => 'Poglej';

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
  String get exploreSubtitle => 'Odkrijte zgodbe, svetove in avtorje';

  @override
  String get popularGenres => 'Priljubljene zvrsti';

  @override
  String get genresCountSuffix => 'Zvrsti';

  @override
  String get curatedBadge => 'Izbrano';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'V TRENDU';

  @override
  String get storyCountUnit => 'del';

  @override
  String get codexOriginalBadge => 'CODEX ORIGINAL';

  @override
  String get newReleases => 'Nove izdaje';

  @override
  String get popularAuthors => 'Priljubljeni avtorji';

  @override
  String get anonymousUser => 'Anonimno';

  @override
  String get newBadge => 'NOVO';

  @override
  String get chapterDecisionPoll => 'ODLOČITVENA ANKETA NA KONCU POGLAVJA';

  @override
  String get pollClosed => 'Zaključeno';

  @override
  String pollSubtitleDesc(int count) {
    return 'Avtor lahko naslednje poglavje oblikuje glede na največ glasov • $count glasov';
  }

  @override
  String pollVoteCount(int count) {
    return '$count glasov';
  }

  @override
  String get endOfChapterPollTitle => 'Odločitvena anketa na koncu poglavja';

  @override
  String get addEndOfChapterPoll => 'Dodaj anketo na koncu poglavja';

  @override
  String get endOfChapterPollDesc =>
      'Bralci lahko na koncu poglavja glasujejo o odločitvah v zgodbi.';

  @override
  String get updateChapterAndPollDesc =>
      'Posodobi spremembe in nastavitve ankete.';

  @override
  String get pollBadge => 'Anketa';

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
