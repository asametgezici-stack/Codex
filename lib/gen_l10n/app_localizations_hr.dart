// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get appName => 'Codex';

  @override
  String get codyTitle => 'kod Codyja';

  @override
  String get codySubtitle => 'Pronađite nove priče prelaskom prsta';

  @override
  String get publish => 'Objavi';

  @override
  String get selectStoryOptional => '1. Odaberite priču (nije obavezno)';

  @override
  String get noStoryNeeded => 'Ne morate povezati svoju objavu s pričom.';

  @override
  String get independentPost => 'Nezavisna pošta';

  @override
  String get selectColor => 'Odaberite Boja';

  @override
  String get sendMessage => 'Pošalji kao poruku';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nOtkrio sam ovog sjajnog Codyja u aplikaciji Codex! ✨\nPreuzmite sada: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Stvori Codyja';

  @override
  String get livePreview => 'PREGLED UŽIVO';

  @override
  String get quoteHint => 'Ovdje napišite upečatljiv citat...';

  @override
  String get gradientPresets => 'Unaprijed postavljene postavke gradijenta';

  @override
  String get codySuccess => 'Cody je uspješno dodan! 🎉';

  @override
  String get codyEmpty => 'Još nema Codyja.';

  @override
  String get saved => 'Spremljeno';

  @override
  String get savedTeasersSubtitle => 'Vaše spremljene objave';

  @override
  String get noSavedTeasers => 'Još niste spremili nijedan post.';

  @override
  String get readingList => 'POPIS LEKTIRE';

  @override
  String get premiumMembership => 'Premium članstvo';

  @override
  String get premiumBenefit => 'Neograničeno čitanje i pisanje';

  @override
  String get readingHistory => 'Povijest čitanja';

  @override
  String get coinStore => 'Prodavaonica novčića';

  @override
  String get dayMode => 'Dnevni način rada';

  @override
  String get nightMode => 'Noćni način rada';

  @override
  String get helpSupport => 'Pomoć i podrška';

  @override
  String get shareApp => 'Dijeli aplikaciju';

  @override
  String get viewProfile => 'Pogledaj profil';

  @override
  String get shareAppText =>
      'Codex - platforma za čitanje i pisanje priča\n\nOtkrijte tisuće priča, napišite vlastitu!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Otkrij';

  @override
  String get noDiscoverContent => 'Još nema sadržaja za otkrivanje.';

  @override
  String sharedTeaser(String title) {
    return 'Podijelio Codyja: $title';
  }

  @override
  String sentTo(String name) {
    return 'Poslano na $name';
  }

  @override
  String get sendToFriend => 'Pošalji prijatelju';

  @override
  String get searchFriend => 'Traži prijatelje...';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Odustani';

  @override
  String get delete => 'Izbriši';

  @override
  String error(String errorMessage) {
    return 'Pogreška: $errorMessage';
  }

  @override
  String get loading => 'Učitavanje...';

  @override
  String get trendingStories => 'Priče u trendu 🔥';

  @override
  String get bestOfWeek => 'Najbolje u tjednu';

  @override
  String get bestOfWeekDesc => 'Najčitaniji ovaj tjedan';

  @override
  String get hiddenGems => 'Skriveni dragulji';

  @override
  String get hiddenGemsDesc => 'Čeka da bude otkriven';

  @override
  String get shortAndSweet => 'Kratko i slatko';

  @override
  String get shortAndSweetDesc => 'Priče koje možete završiti u jednom dahu';

  @override
  String get featuredCollections => 'Istaknute zbirke';

  @override
  String get freshAuthors => 'SVJEŽI AUTORI 🌟';

  @override
  String get waitingToBeDiscovered => 'ČEKA DA BUDE OTKRIJENO 💎';

  @override
  String get whatsYourMood => 'Kakvo je tvoje raspoloženje?';

  @override
  String get moodSad => 'tužno';

  @override
  String get moodExciting => 'Uzbudljivo';

  @override
  String get moodRomantic => 'romantično';

  @override
  String get moodScary => 'Zastrašujuće';

  @override
  String get moodRelaxing => 'Opuštajuće';

  @override
  String get moodMysterious => 'Tajanstveno';

  @override
  String get moodFunny => 'smiješno';

  @override
  String get processing => 'Obrada...';

  @override
  String get save => 'spremiti';

  @override
  String get update => 'Ažuriranje';

  @override
  String get add => 'Dodaj';

  @override
  String get close => 'Zatvori';

  @override
  String get send => 'poslati';

  @override
  String get share => 'Podijelite';

  @override
  String get message => 'Poruka';

  @override
  String get linkCopied => 'Veza je kopirana u međuspremnik';

  @override
  String get edit => 'Uredi';

  @override
  String get remove => 'Ukloniti';

  @override
  String get unknown => 'Nepoznato';

  @override
  String get status => 'Status';

  @override
  String get reject => 'Odbiti';

  @override
  String get pay => 'Platiti';

  @override
  String get price => 'Cijena';

  @override
  String get yes => 'da';

  @override
  String get no => 'br';

  @override
  String get all => 'sve';

  @override
  String loginFailed(String error) {
    return 'Prijava nije uspjela: $error';
  }

  @override
  String generalError(String message) {
    return 'Opća pogreška: $message';
  }

  @override
  String get googleUser => 'Googleov korisnik';

  @override
  String get defaultBioReader => 'Pozdrav, ja sam novi čitatelj!';

  @override
  String get defaultBioWriter => 'Bok, ja sam novi pisac!';

  @override
  String get fillAllFields => 'Molimo ispunite sva polja.';

  @override
  String get ageRestrictionError =>
      'Morate imati najmanje 13 godina da biste koristili ovu aplikaciju.';

  @override
  String get unknownError => 'Došlo je do greške, pokušajte ponovo.';

  @override
  String get login => 'Prijava';

  @override
  String get signup => 'Prijavite se';

  @override
  String get email => 'E-mail';

  @override
  String get invalidEmail => 'Unijeli ste nevažeću adresu e-pošte.';

  @override
  String get username => 'Korisničko ime';

  @override
  String get usernameHint => 'Primjer: knjiški moljac';

  @override
  String get usernameLengthError => 'Najmanje 4 znaka.';

  @override
  String get usernameSpaceError => 'Ne može sadržavati razmake.';

  @override
  String get password => 'Lozinka';

  @override
  String get passwordLengthError => 'Najmanje 6 znakova.';

  @override
  String get gender => 'Spol';

  @override
  String get female => 'žensko';

  @override
  String get male => 'muško';

  @override
  String get preferNotToSay => 'Radije ne reći';

  @override
  String get birthDate => 'Datum rođenja';

  @override
  String get select => 'Odaberite';

  @override
  String get or => 'ili';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Nemate račun? Prijavite se';

  @override
  String get haveAccountLogin => 'Već imate račun? Prijava';

  @override
  String get oneLastStep => 'Još jedan posljednji korak! 🎉';

  @override
  String get completeInfoToContinue => 'Ispunite svoje podatke za nastavak.';

  @override
  String get chooseUsername => 'Odaberite korisničko ime';

  @override
  String get completeRegistration => 'Dovršite registraciju';

  @override
  String get loginNeededTitle => 'Potrebna prijava';

  @override
  String get loginNeededSubtitle =>
      'Morate se prijaviti da biste izvršili ovu radnju.';

  @override
  String get signInWithGoogle => 'Prijavite se s Googleom';

  @override
  String get signInWithApple => 'Prijavite se s Appleom';

  @override
  String get otherLoginOptions => 'Ostale opcije prijave';

  @override
  String get writerPortal => 'PORTAL ZA KNJIŽEVNIKE';

  @override
  String get continuingStories => 'U TOKU';

  @override
  String get completedStories => 'DOVRŠENO';

  @override
  String get saving => 'SPREMA...';

  @override
  String get storyPublished => 'PRIČA OBJAVLJENA!';

  @override
  String get draftCreated => 'NACRT KREIRAN!';

  @override
  String get writeNewStory => 'NAPIŠI NOVU PRIČU';

  @override
  String get noCompletedStories => 'Još nemate nijednu dovršenu priču.';

  @override
  String get noStoriesYet => 'Još nemate nijednu priču.';

  @override
  String get untitled => 'BEZ NAZIVA';

  @override
  String get draft => 'NACRT';

  @override
  String get createNewStory => 'STVORI NOVU PRIČU';

  @override
  String get create => 'STVARATI';

  @override
  String get selectCover => 'ODABIR NASLOVNICA';

  @override
  String get storyTitleLabel => 'NASLOV PRIČE';

  @override
  String get categoriesLabel => 'KATEGORIJE (ODABERITE SAMO 1)';

  @override
  String get selectCategory => 'ODABERITE KATEGORIJU';

  @override
  String get selectCategorySingle => 'ODABERITE KATEGORIJU (SAMO 1)';

  @override
  String get heroes => 'JUNACI';

  @override
  String get addCharacterName => 'DODAJTE IME LIKA';

  @override
  String get targetAudience => 'CILJNA PUBLIKA';

  @override
  String get adultLabel => 'ODRASLI (18+)';

  @override
  String get descriptionIntro => 'OPIS / INTRO';

  @override
  String get writeIntroWithAI => 'Napišite uvod s AI';

  @override
  String get summaryHint =>
      'Napišite uvod ili sažetak koji će zaokupiti čitatelje...';

  @override
  String get addTagHint => 'Dodaj oznaku (pritisnite Enter)';

  @override
  String get copyrights => 'AUTORSKA PRAVA';

  @override
  String get copyrightType => 'VRSTA AUTORSKOG PRAVA';

  @override
  String get allRightsReserved => 'Sva prava pridržana';

  @override
  String get allRightsReservedDesc =>
      'Autor posjeduje sva prava na ovo djelo. Nijedan dio ne smije se reproducirati bez dopuštenja.';

  @override
  String get publicDomain => 'Javna domena';

  @override
  String get publicDomainDesc =>
      'Ovo djelo je slobodno od ograničenja autorskih prava. Svatko ga može koristiti, mijenjati i distribuirati.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (atribucija)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Drugi mogu dijeliti i prilagođavati ovo djelo sve dok autoru daju odgovarajuće priznanje.';

  @override
  String get creativeCommonsNonCommercial =>
      'Creative Commons (nekomercijalno)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Drugi mogu podijeliti i prilagoditi ovo djelo samo u nekomercijalne svrhe, uz kredit.';

  @override
  String get copyrightAccept =>
      'Pročitao sam pravila o autorskim pravima i slažem se da je moja priča originalna.';

  @override
  String get aiRequirementWarning =>
      'Unesite naslov, kategoriju i barem jedan lik za AI.';

  @override
  String get aiGenerating => 'AI piše uvod u priču... 🤖';

  @override
  String get introCreated => 'Uvod kreiran! ✨';

  @override
  String get aiNoResponse => 'AI nije mogao odgovoriti.';

  @override
  String get draftManagement => 'UPRAVLJANJE PROCETOM';

  @override
  String get published => 'OBJAVLJENO';

  @override
  String get completed => 'DOVRŠENO';

  @override
  String get storyCompletedMsg =>
      'Priča će biti označena kao DOVRŠENA.\nOvo pokazuje da je priča gotova i da neće doći do novih poglavlja.\n\nPriča će se premjestiti na karticu \"Dovršeno\".';

  @override
  String get storyContinuingMsg =>
      'Priča će biti označena kao U tijeku i premještena na karticu \'U tijeku\'.';

  @override
  String get completeStoryQuestion => 'Cijela priča?';

  @override
  String get continueStoryQuestion => 'Continue Story?';

  @override
  String get storyCompletedSuccess => 'Priča dovršena! 🎉';

  @override
  String get storyReactivated => 'Priča ponovno aktivirana.';

  @override
  String get editStoryDetails => 'Uredi pojedinosti priče';

  @override
  String get isStoryPaidQuestion => 'Will this story be paid?';

  @override
  String get publishing => 'Objavljivanje...';

  @override
  String get storyPublishedSuccess => 'Priča objavljena!';

  @override
  String get chapterUpdated => 'Chapter updated!';

  @override
  String get chapterAdded => 'Dodano poglavlje';

  @override
  String get wordCountBonus => '🌟 1000+ riječi! Points earned.';

  @override
  String get chapterDeleted => 'Poglavlje izbrisano.';

  @override
  String get deleteStoryQuestion => 'IZBRISATI PRIČU?';

  @override
  String get deleteStoryWarning =>
      'Ova se radnja ne može poništiti.\n\n- Priča će biti izbrisana iz baze podataka.\n- Sva će poglavlja biti izbrisana.\n- Bit će uklonjeno iz knjižnica čitatelja.\n\nJeste li sigurni?';

  @override
  String get yesDelete => 'Yes, Delete';

  @override
  String get generalStats => 'OPĆA STATISTIKA';

  @override
  String get totalWords => 'TOTAL WORDS';

  @override
  String get totalComments => 'UKUPNO KOMENTARA';

  @override
  String get totalLikes => 'TOTAL LIKES';

  @override
  String get readDuration => 'READ DURATION';

  @override
  String get chapterInteractionAnalysis => 'POGLAVLJE ANALIZA INTERAKCIJE';

  @override
  String get mostRatedChapter => 'NAJBOLJE OCJENJIVANO POGLAVLJE';

  @override
  String get mostCommentedChapter => 'NAJKOMENTIRANIJE POGLAVLJE';

  @override
  String get scopeAnalysis => 'ANALIZA OPSEGA';

  @override
  String get longestChapter => 'LONGEST CHAPTER';

  @override
  String get shortestChapter => 'NAJKRAĆE POGLAVLJE';

  @override
  String get noData => 'Nema podataka';

  @override
  String get noChaptersAdded => 'NO CHAPTERS ADDED YET.';

  @override
  String get scheduled => 'SCHEDULED';

  @override
  String get publishToAddChapters =>
      'PRVI OBJAVITE PRIČU KAKO BISTE DODALI POGLAVLJA.';

  @override
  String get writeNewChapter => 'NAPIŠI NOVO POGLAVLJE';

  @override
  String get untitledChapter => 'Untitled Chapter';

  @override
  String get editorLoadError => 'Editor load error';

  @override
  String get chapterUpper => 'POGLAVLJE';

  @override
  String get aiWriterAssistant => '✨ AI Writer Assistant';

  @override
  String get continueStory => 'Continue Story';

  @override
  String get aiContinueDesc => 'Analizira prethodna poglavlja i nastavlja.';

  @override
  String get createDraftScene => 'Stvorite nacrt/scenu';

  @override
  String get aiDraftDesc => 'Dajte temu i likove, generirajte scenu.';

  @override
  String get fixGrammar => 'Fix Grammar & Flow';

  @override
  String get aiFixDesc => 'Edits the current text.';

  @override
  String get sceneCreator => 'Scene Creator';

  @override
  String get sceneTopic => 'Scene Topic / Event';

  @override
  String get sceneTopicHint => 'Primjer: Ahmed pronalazi staru škrinju...';

  @override
  String get sceneCharacters => 'Characters in Scene';

  @override
  String get sceneCharactersHint => 'Primjer: Ahmed, Ayse...';

  @override
  String get aiReadingHistory => 'Čitanje prošlih poglavlja i nastavak... 📖';

  @override
  String get storyContinued => 'Story continued! ✨';

  @override
  String get turkish => 'turski';

  @override
  String get english => 'engleski';

  @override
  String get russian => 'ruski';

  @override
  String get german => 'njemački';

  @override
  String get french => 'francuski';

  @override
  String get spanish => 'španjolski';

  @override
  String get italian => 'talijanski';

  @override
  String get aiThinking => 'AI is thinking... 🤖';

  @override
  String get added => 'Dodano';

  @override
  String get aiResults => 'AI Results';

  @override
  String get publishingOptions => 'Publishing Options';

  @override
  String get publishNow => 'Publish Now';

  @override
  String get publishNowDesc => 'Poglavlje odmah postaje vidljivo.';

  @override
  String get schedulePublish => 'Schedule Publish';

  @override
  String get schedulePublishDesc => 'Pomaknite se za odabir datuma i vremena.';

  @override
  String get selectDate => 'Odaberite Datum';

  @override
  String get deleteChapter => 'Izbriši poglavlje';

  @override
  String get deleteChapterConfirm =>
      'Jeste li sigurni da želite izbrisati ovo poglavlje?';

  @override
  String get draftSaved => 'Draft saved.';

  @override
  String get editChapter => 'Edit Chapter';

  @override
  String get newChapter => 'New Chapter';

  @override
  String get chapterTitleLabel => 'Chapter Title';

  @override
  String wordCount(int count) {
    return '$count Riječi';
  }

  @override
  String get attention => 'PAŽNJA!';

  @override
  String get seederWarning =>
      'This will add 50 users and hundreds of stories to the database. Nastaviti?';

  @override
  String get seederSuccess => 'Test data created successfully!';

  @override
  String get fixingData => 'Fixing data... Please wait.';

  @override
  String get dataFixed =>
      'Podaci uspješno popravljeni! Sada možete pretraživati.';

  @override
  String get logoUpdated => 'LOGO AŽURIRAN!';

  @override
  String get logoReset => 'VRAĆAJ NA ZADANE LOGO.';

  @override
  String get paymentSuccess => 'PLAĆANJE USPJEŠNO.';

  @override
  String get requestRejected => 'ZAHTJEV ODBIJEN';

  @override
  String get userVerified => 'KORISNIK PROVJEREN! PLAVA KVAICA DANA.';

  @override
  String get featuredLimitError => 'YOU CAN ONLY ADD 5 BOOKS TO SHOWCASE.';

  @override
  String get addedToFeatured => 'KNJIGA DODANA U IZLOG!';

  @override
  String get removedFromFeatured => 'BOOK REMOVED FROM SHOWCASE!';

  @override
  String get addNewPackage => 'DODAJ NOVI PAKET';

  @override
  String get editPackage => 'UREDI PAKET';

  @override
  String get coinAmountHint => 'IZNOS KOVANICA (PR.: 100)';

  @override
  String get priceHint => 'CIJENA (TL) (EX: 39,99)';

  @override
  String get deleteConfirmation => 'Potvrda brisanja';

  @override
  String get packageDeleteWarning => 'OVAJ PAKET ĆE BITI UKLONEN IZ TRGOVINE.';

  @override
  String get adminPanel => 'ADMINISTRACIJSKA PLOČA';

  @override
  String get dashboard => 'UPRAVLJAČKA PLOČA';

  @override
  String get sales => 'PRODAJA';

  @override
  String get payments => 'PLAĆANJA';

  @override
  String get approvals => 'ODOBRENJA';

  @override
  String get store => 'TRGOVINA';

  @override
  String get showcase => 'IZLOG';

  @override
  String get settings => 'POSTAVKE';

  @override
  String get generalStatus => 'OPĆI STATUS';

  @override
  String get totalRevenue => 'UKUPNI PRIHODI';

  @override
  String get totalExpense => 'UKUPNI TROŠAK';

  @override
  String get netProfit => 'NETO DOBIT';

  @override
  String get totalSales => 'UKUPNA PRODAJA';

  @override
  String get paidRequests => 'PLAĆENI ZAHTJEVI';

  @override
  String get databaseTools => 'ALATI ZA BAZE PODATAKA';

  @override
  String get createTestData => 'STVARANJE TESTNIH PODATAKA (50 KORISNIKA)';

  @override
  String get fixData => 'POPRAVAK POSTOJEĆIH PODATAKA (Dodajte ključne riječi)';

  @override
  String get searchNameOrEmail => 'PRETRAŽITE IME ILI E-POŠTU';

  @override
  String get noRecordFound => 'NIJE PRONAĐEN ZAPIS.';

  @override
  String get noRequests => 'BEZ ŽALBI.';

  @override
  String get noPendingRequests => 'NEMA ŽALBI NA ČEKANJU.';

  @override
  String get noEmail => 'BEZ E-POŠTE';

  @override
  String get noPackagesAdd => 'NEMA PAKETA. DODAJ (+)';

  @override
  String get codexCoin => 'CODEX COIN';

  @override
  String get searchBookTitle => 'PRETRAŽI NASLOV KNJIGE...';

  @override
  String get bookNotFound => 'KNJIGA NIJE PRONAĐENA.';

  @override
  String showcaseNumber(int number) {
    return 'Broj vitrine: $number';
  }

  @override
  String get addToShowcase => 'DODAJ U IZLOG';

  @override
  String get full5of5 => 'PUNO (5/5)';

  @override
  String get appearanceLogo => 'IZGLED & LOGO';

  @override
  String get currentLogo => 'TRENUTNI LOGO';

  @override
  String get uploadLogo => 'UČITAJ LOGO';

  @override
  String get resetToDefault => 'VRAĆAJ NA ZADANE POSTAVKE';

  @override
  String logoSize(int size) {
    return 'VELIČINA LOGOTIPA: ${size}px';
  }

  @override
  String get themeColors => 'TEMATSKE BOJE';

  @override
  String get primaryColor => 'Primarna boja';

  @override
  String get backgroundColor => 'BOJA POZADINE';

  @override
  String get pickColor => 'Odaberite boju';

  @override
  String get editorsChoice => 'IZBOR UREDNIKA';

  @override
  String get readNow => 'PROČITAJTE SADA';

  @override
  String get storiesOfTheDay => 'PRIČE DANA 📅';

  @override
  String get completedStoriesSection => 'DOVRŠENE PRIČE ✅';

  @override
  String get codexPicks => 'CODEX IZBOR ✨';

  @override
  String get immersiveStories => 'IMERZIVNE PRIČE 😲';

  @override
  String get codexOriginals => 'IZVORNICI KODEKSA';

  @override
  String get popularTrend => 'POPULARNO I U TRENDU';

  @override
  String get browseCategories => 'PREGLEDAJTE KATEGORIJE';

  @override
  String get homeTab => 'Dom';

  @override
  String get exploreTab => 'ISTRAŽITE';

  @override
  String get writeTab => 'Pišite';

  @override
  String get libraryTab => 'KNJIŽNICA';

  @override
  String get profileTab => 'PROFIL';

  @override
  String get codexAiEnabled => 'CODEX AI OMOGUĆEN';

  @override
  String get aiRequirementTitle => '💡 Zahtjevi sustava';

  @override
  String get aiRequirementBody =>
      'Codex AI je inteligencija visokih performansi koja omogućuje interakciju s likovima iz priče u stvarnom vremenu. Za najbolje iskustvo preporučujemo sljedeće specifikacije:';

  @override
  String get aiWarningRisk =>
      '⚠️ Upozorenje: uređaji ispod zahtjeva mogu doživjeti kašnjenje ili neočekivana rušenja.';

  @override
  String get aiMinRam => '• Minimalno 4 GB RAM-a (preporučeno 6 GB+)';

  @override
  String get aiGpuRequired => '• GPU s OpenCL podrškom';

  @override
  String get startAiChat => 'Pokrenite AI Chat';

  @override
  String get writersOfWeek => 'PISCI TJEDNA';

  @override
  String get mostActive => 'NAJAKTIVNIJI';

  @override
  String get continueReading => 'NASTAVI ČITATI';

  @override
  String get whereYouLeftOff => 'Gdje ste stali';

  @override
  String get noStories => 'Još nema priča.';

  @override
  String get writersFlow => 'Tok pisaca';

  @override
  String get storyDownloading => 'Preuzimanje priče...';

  @override
  String get downloadComplete => 'Preuzimanje završeno!';

  @override
  String get deleteConfirmationTitle => 'izbrisati?';

  @override
  String get deleteConfirmationBody =>
      'Ova će priča biti izbrisana s vašeg uređaja.';

  @override
  String get downloadsDeleted => 'Preuzimanja izbrisana.';

  @override
  String get addedToLibrary => 'Dodano u knjižnicu!';

  @override
  String get removedFromLibrary => 'Uklonjeno iz knjižnice.';

  @override
  String get offlineWarning => 'Nema interneta i priča nije preuzeta.';

  @override
  String get offlineSelectChapter =>
      'Izvanmrežni način rada: Odaberite poglavlje.';

  @override
  String get noChapters => 'Još nema poglavlja.';

  @override
  String get chapter => 'poglavlje';

  @override
  String get chapters => 'poglavlja';

  @override
  String get chapterNotDownloaded => 'Ovo poglavlje nije preuzeto!';

  @override
  String get lockedChapter => 'Zaključano poglavlje';

  @override
  String get lockedContentWarning =>
      'Ovo je izvorni sadržaj Codexa. Morate otključati da biste čitali.';

  @override
  String get unlock => 'Otključaj';

  @override
  String get unlockCost => 'Trošak: 5 novčića';

  @override
  String get chapterUnlockedEnjoy => 'Poglavlje otključano! Uživati.';

  @override
  String get insufficientCoins => 'Nedovoljno novčića';

  @override
  String get insufficientCoinsBody =>
      'Nemate dovoljno ravnoteže. Ići u trgovinu?';

  @override
  String get goToStore => 'Idite u Store';

  @override
  String get tipSent => 'Savjet je poslan!';

  @override
  String get supportAuthor => 'Autor podrške';

  @override
  String get supportAuthorBody =>
      'Ako vam se svidjela ova priča, možete poslati novčiće kao podršku autoru.';

  @override
  String get likes => 'sviđanja';

  @override
  String get comments => 'Komentari';

  @override
  String get views => 'pogleda';

  @override
  String get readingTime => 'min pročitati';

  @override
  String get offlineMode => 'Izvanmrežni način rada';

  @override
  String get storyDownloadedOfflineMsg =>
      'Ova priča je preuzeta. Možete početi čitati.';

  @override
  String get deleteOfflineData => 'Brisanje priče (izvanmrežni podaci)';

  @override
  String get noInternetOrStoryNotFound => 'Nije pronađen internet ili priča.';

  @override
  String get author => 'Autor';

  @override
  String get noSummary => 'Nema sažetka.';

  @override
  String get summary => 'Sažetak';

  @override
  String get characters => 'Heroji';

  @override
  String get adultWarning => 'ODRASLI (18+)';

  @override
  String get general => 'generalno';

  @override
  String get copyrightUnknown => 'Autorska prava nepoznata';

  @override
  String get startReading => 'Počnite čitati';

  @override
  String get youMayAlsoLike => 'Možda će vam se i svidjeti';

  @override
  String get cost5Coins => 'Trošak: 5 novčića';

  @override
  String get chapterUnlockedMsg => 'Poglavlje otključano! Uživati.';

  @override
  String get tipSentMsg => 'Savjet je poslan!';

  @override
  String get downloadCompleteMsg => 'Preuzimanje završeno!';

  @override
  String get insufficientBalance => 'NEDOVOLJAN BALANS';

  @override
  String get tipSentSuccess => 'NAPOJNICA POSLANA! 🎉';

  @override
  String get chapterLockedTitle => 'Poglavlje zaključano';

  @override
  String get chapterLockedDesc =>
      'Za čitanje morate otključati ovo poglavlje Codexa Original.';

  @override
  String get unlockWith5Coins => 'Otključaj s 5 novčića';

  @override
  String get addInlineComment => 'Dodaj umetnuti komentar';

  @override
  String get commentedText => 'Komentirani tekst:';

  @override
  String get yourComment => 'Vaš komentar:';

  @override
  String get writeYourOpinion => 'Napišite svoje mišljenje...';

  @override
  String get saveComment => 'Spremi komentar';

  @override
  String get inlineCommentSaved => 'Inline komentar spremljen!';

  @override
  String get chapterComments => 'Komentari poglavlja';

  @override
  String get inlineComments => 'Umetnuti komentari';

  @override
  String get beFirstToComment => 'Budite prvi koji će komentirati!';

  @override
  String get noInlineComments =>
      'Još nema ugrađenih komentara. Odaberite tekst da biste ga dodali!';

  @override
  String get writeChapterComment => 'Napišite svoj komentar...';

  @override
  String get commentSent => 'Komentar poslan!';

  @override
  String get appearanceSettings => 'Postavke izgleda';

  @override
  String get theme => 'Tema';

  @override
  String get dayTheme => 'dan';

  @override
  String get sepiaTheme => 'Sepija';

  @override
  String get nightTheme => 'Noć';

  @override
  String get fontSize => 'Veličina fonta';

  @override
  String get fontType => 'Vrsta fonta';

  @override
  String get defaultFont => 'Zadano';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Monospace';

  @override
  String get supportWriterTitle => 'PISAC PODRŠKE 🎁';

  @override
  String get supportWriterDesc => 'Pošaljite novčiće da zahvalite autoru.';

  @override
  String get editProfile => 'UREDI PROFIL';

  @override
  String get setProfilePic => 'Postavi profilnu sliku';

  @override
  String get setCoverPic => 'Postavite naslovnu sliku';

  @override
  String get usernameError =>
      'Korisničko ime mora imati najmanje 4 znaka i bez razmaka.';

  @override
  String get basicInfo => 'OSNOVNE INFORMACIJE';

  @override
  String get displayName => 'PRIKAZNO IME';

  @override
  String get usernameLabel => 'KORISNIČKO IME';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'DETALJI';

  @override
  String get location => 'LOKACIJA';

  @override
  String get birthDateLabel => 'DATUM ROĐENJA (DD-MM-GGGG)';

  @override
  String get writingStyle => 'Stil pisanja';

  @override
  String get website => 'WEB STRANICA';

  @override
  String get favGenre => 'Omiljeni žanr';

  @override
  String get updateFullStory => 'Ažurirajte cijelu priču';

  @override
  String get updated => 'Ažurirano!';

  @override
  String get writerWallet => 'Writer Wallet 💰';

  @override
  String get pleaseLogin => 'Molimo prijavite se.';

  @override
  String get walletNotFound => 'Podaci novčanika nisu pronađeni.';

  @override
  String get activateWallet => 'Aktivirajte novčanik';

  @override
  String get totalEarnings => 'Ukupna zarada';

  @override
  String get earned => 'Zarađeno';

  @override
  String get commission => 'Komisija';

  @override
  String get net => 'neto';

  @override
  String get withdrawMoney => 'Podignite novac';

  @override
  String get lastTransactions => 'Posljednje transakcije';

  @override
  String get noTransactions => 'Još nema transakcija.';

  @override
  String get boughtChapter => 'kupio poglavlje';

  @override
  String get withdrawalRequest => 'Zahtjev za povlačenje';

  @override
  String withdrawableAmount(double amount) {
    return 'Mogućnost povlačenja: $amount ₺';
  }

  @override
  String get fullName => 'Puno ime';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Iznos (TL)';

  @override
  String get submitRequest => 'Pošalji zahtjev';

  @override
  String get requestReceived => 'Primljen zahtjev za isplatu!';

  @override
  String get newFollower => 'Novi pratitelj 🎉';

  @override
  String get startedFollowingYou => 'počeo te pratiti!';

  @override
  String get unfollow => 'PRESTANI PRATITI';

  @override
  String get follow => 'Slijedite';

  @override
  String get weeklyRank => 'TJEDNI RANG';

  @override
  String youAreRanked(int rank) {
    return 'RANGIRANI STE NA #$rank';
  }

  @override
  String get readingStats => 'STATISTIKA ČITANJA';

  @override
  String get words => 'RIJEČI';

  @override
  String get books => 'KNJIGE';

  @override
  String get points => 'BODOVI';

  @override
  String get streak => 'NIZA';

  @override
  String get badgeCollection => 'ZBIRKA ZNAČKI';

  @override
  String get favGenres => 'OMILJENI ŽANROVI';

  @override
  String get viewTable => 'POGLED TABLICE';

  @override
  String get stories => 'PRIČE';

  @override
  String get boards => 'DASKE';

  @override
  String get achievements => 'POSTIGNUĆA';

  @override
  String get about => 'O TOME';

  @override
  String get addNewPhoto => 'DODAJ NOVU FOTOGRAFIJU';

  @override
  String get uploading => 'Prijenos...';

  @override
  String get boardEmpty => 'TABLA PRAZNA';

  @override
  String get sharePhoto => 'PODIJELI FOTOGRAFIJU';

  @override
  String get writeDescription => 'Napiši opis...';

  @override
  String get fastUploadStarted => 'Pokrenuto brzo učitavanje...';

  @override
  String get success => 'USPJEH!';

  @override
  String get deletePhotoWarning =>
      'Ova će fotografija biti trajno izbrisana s vaše ploče.';

  @override
  String get photoDeleted => 'Fotografija izbrisana.';

  @override
  String get wordHunter => 'LOVAC NA RIJEČI';

  @override
  String get chapterBeast => 'POGLAVLJE ZVIJER';

  @override
  String get masterWriter => 'MAJSTOR PISAC';

  @override
  String get wordWizard => 'ČAROBNJAK ZA RIJEČI';

  @override
  String get commentator => 'KOMENTATOR';

  @override
  String get critic => 'KRITIČAR';

  @override
  String get phenomenon => 'FENOMEN';

  @override
  String get explorer => 'ISTRAŽIVAČ';

  @override
  String get streakCatcher => 'HVATAČ PRUGA';

  @override
  String get librarian => 'KNJIŽNIČARKA';

  @override
  String noStoriesInCat(String category) {
    return 'Nema priča u \'$category\'.';
  }

  @override
  String get messages => 'Poruke';

  @override
  String get noMessagesYet => 'Još nema poruka.';

  @override
  String get searchUser => 'Traži korisnika...';

  @override
  String get userNotFound => 'Korisnik nije pronađen';

  @override
  String get noChatHistory => 'Nema povijesti. reci zdravo! 👋';

  @override
  String get photoMessage => '📷 Fotografija';

  @override
  String get writeMessage => 'Napiši poruku...';

  @override
  String get rooms => 'Sobe';

  @override
  String get pinnedMessages => 'Prikvačene poruke';

  @override
  String slowModeHint(int count) {
    return 'Spori način rada aktivan (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Poruka u $roomName...';
  }

  @override
  String get searchMessagesHint => 'Traži u porukama...';

  @override
  String get channelType => 'Vrsta kanala';

  @override
  String get generalChannel => 'Općenito (svatko može objavljivati)';

  @override
  String get announcementChannel => 'Kanal za najave';

  @override
  String get onlyAdminsCanPost => 'Samo administratori mogu objavljivati.';

  @override
  String get channelName => 'Naziv kanala';

  @override
  String get readingBuddy => 'Čitajući prijatelj';

  @override
  String get matchModeClosed => 'Način podudaranja zatvoren';

  @override
  String get matchModeDesc =>
      'Omogućite sustav podudaranja kako biste upoznali ljude koji čitaju iste knjige kao i vi.\n\nVaše fotografije i interesi djelovat će kao vaša kartica.';

  @override
  String get startMatching => 'Započni sparivanje';

  @override
  String get whoAreYouLookingFor => 'koga trazis';

  @override
  String get everyone => 'svi';

  @override
  String get matchFound => '🔥 PODudarnost PRONAĐENA!';

  @override
  String matchedWith(String name) {
    return 'Uparili ste se s $name!';
  }

  @override
  String get startChattingDesc => 'Možete započeti chat na zaslonu Poruke.';

  @override
  String get keepSwiping => 'Nastavite prevlačiti';

  @override
  String get writeMessageBtn => 'Napiši poruku';

  @override
  String get noOneLeft => 'Za sada nema preostalih utakmica.';

  @override
  String noOneInCat(String category) {
    return 'Nitko nije pronađen u $category.';
  }

  @override
  String get resetHistoryRetry => 'Resetiraj povijest i pokušaj ponovno';

  @override
  String get sameBookReason => 'Čitanje iste knjige 📖';

  @override
  String get commonInterestsReason => 'Zajednički interesi 🎭';

  @override
  String get discoverNewReason => 'Otkrijte nekog novog 👋';

  @override
  String get myLibrary => 'MOJA KNJIŽNICA';

  @override
  String get downloads => 'PREUZIMANJA';

  @override
  String get libraryEmpty => 'Knjižnica je prazna.\nDodajte priče iz Explore!';

  @override
  String get downloadsEmpty =>
      'Nema preuzimanja.\nMožete preuzeti iz detalja priče.';

  @override
  String get deletingAllNotifications => 'Brisanje svih obavijesti...';

  @override
  String get noNotificationsToDelete => 'Nema obavijesti za brisanje.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count obavijesti izbrisane.';
  }

  @override
  String deleteError(String error) {
    return 'Pogreška pri brisanju: $error';
  }

  @override
  String get notifications => 'Obavijesti';

  @override
  String get deleteAllConfirm => 'Izbriši sve';

  @override
  String get deleteAllWarning =>
      'Sve obavijesti bit će izbrisane. Jeste li sigurni?';

  @override
  String get profileInfoMissing =>
      'Nedostaju podaci o profilu. Pogreška registracije obavijesti.';

  @override
  String get noNotifications => 'Još nema obavijesti.';

  @override
  String get newChapterPrefix => 'Novo poglavlje:';

  @override
  String get newInlineCommentTitle => 'Novi ugrađeni komentar 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name komentirao je vaš odabir.';
  }

  @override
  String get deleteAccountWarning =>
      'Ako se prijavite unutar 30 dana, možete vratiti svoj račun.\nNakon 30 dana svi podaci će biti TRAJNO BRISANI.';

  @override
  String get continueBtn => 'NASTAVI';

  @override
  String get securityCheck => 'SIGURNOSNA PROVJERA';

  @override
  String get enterPasswordConfirm => 'Unesite lozinku za potvrdu.';

  @override
  String get verificationRequest => 'ZAHTJEV ZA PROVJERU';

  @override
  String get verificationRequestDesc =>
      'Potvrđujete li da je vaš račun originalan i značajan?\n\nZahtjev će biti kreiran u Admin panelu.';

  @override
  String get submitApplication => 'PODNESI PRIJAVU';

  @override
  String get applicationSent => 'Prijava je uspješno poslana!';

  @override
  String get verifiedAccount => 'VERIFICIRAN RAČUN';

  @override
  String get applicationUnderReview => 'PRIJAVA U PREGLEDU';

  @override
  String get requestVerification => 'ZATRAŽITE PROVJERU';

  @override
  String get account => 'RAČUN';

  @override
  String get logout => 'ODJAVA';

  @override
  String get codexStore => 'Codex Store 💎';

  @override
  String get webPaymentNotSupported => 'Web plaćanje nije podržano';

  @override
  String get useMobileForCoins =>
      'Koristite našu mobilnu aplikaciju za kupnju novčića ili gledanje oglasa.';

  @override
  String get paymentFailed => 'Plaćanje nije uspjelo.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Uspjeh! $amount Novčići su učitani.';
  }

  @override
  String get freeCoin => 'Besplatni novčić';

  @override
  String get watchAdEarnCoin => 'Pogledajte oglas, zaradite 1 novčić!';

  @override
  String get watch => 'GLEDAJTE';

  @override
  String get googlePlayPackages => 'Google Play paketi';

  @override
  String get appStorePackages => 'App Store paketi';

  @override
  String get productNotFound => 'Proizvod nije pronađen.';

  @override
  String get storeConnectionFailed => 'Povezivanje trgovine nije uspjelo.';

  @override
  String get leaderboard => 'Leaderboard 🏆';

  @override
  String get metricWord => 'Riječ';

  @override
  String get metricRating => 'Ocjena';

  @override
  String get metricFollower => 'Sljedbenik';

  @override
  String shareImageText(String url) {
    return 'Provjerite ovo u aplikaciji Codex: $url';
  }

  @override
  String get ended => 'ZAVRŠENO';

  @override
  String get continueReadingBtn => 'Nastavite čitati';

  @override
  String get newMatchGreeting => 'Podudaranje je! Pozdravi 👋';

  @override
  String get ongoing => 'U tijeku';

  @override
  String get newStory => 'Nova priča';

  @override
  String get categorySelectLabel => 'Odabir kategorije';

  @override
  String get youngAdult => 'Mlada odrasla osoba';

  @override
  String get newAdult => 'Nova odrasla osoba';

  @override
  String get adult => 'Odrasla osoba';

  @override
  String get createStoryTitle => 'Stvorite priču';

  @override
  String get createButton => 'Stvorite';

  @override
  String get coverSelect => 'Odaberite naslovnicu';

  @override
  String get pickCategory => 'Odaberite kategoriju';

  @override
  String get addCharacterLabel => 'Dodaj lik';

  @override
  String get targetAudienceLabel => 'Ciljna publika';

  @override
  String get descriptionIntroLabel => 'Uvod / opis';

  @override
  String get aiIntroButton => 'Napišite uvod s AI';

  @override
  String get introHint => 'Ukratko predstavite svoju priču...';

  @override
  String get addTagLabel => 'Dodaj oznaku';

  @override
  String get copyrightsLabel => 'Autorska prava';

  @override
  String get copyrightTypeLabel => 'Vrsta autorskog prava';

  @override
  String get copyrightAcceptLabel => 'Prihvaćam autorska prava i pravila.';

  @override
  String get searchHint => 'Pretraži knjigu, temu ili oznaku...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Traži u $categoryName...';
  }

  @override
  String get works => 'radi';

  @override
  String get woman => 'žena';

  @override
  String get man => 'čovjek';

  @override
  String get startChatting => 'Počnite razgovarati';

  @override
  String get matchScreenTitle => 'Zaslon podudaranja';

  @override
  String get filter => 'Filter';

  @override
  String get noMatchesLeft => 'Nema preostalih podudaranja';

  @override
  String noMatchesFilter(String gender) {
    return 'Nema podudaranja u $gender';
  }

  @override
  String get resetHistory => 'Poništi povijest';

  @override
  String get notSpecified => 'Nije navedeno';

  @override
  String get catAction => 'Akcija';

  @override
  String get catSciFi => 'Znanstvena fantastika';

  @override
  String get catDystopia => 'Distopijski';

  @override
  String get catFantasy => 'Fantazija';

  @override
  String get catTeen => 'Beletristika za tinejdžere';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'triler';

  @override
  String get catMystery => 'Tajanstvenost';

  @override
  String get catHorror => 'Horor';

  @override
  String get catWerewolf => 'Vukodlak';

  @override
  String get catNonFiction => 'Non-Fiction';

  @override
  String get catHumor => 'Humor';

  @override
  String get catParanormal => 'paranormalno';

  @override
  String get catRomance => 'Romansa';

  @override
  String get catSpiritual => 'Duhovni';

  @override
  String get catPoetry => 'Poezija';

  @override
  String get catHistorical => 'Povijesna fikcija';

  @override
  String get catVampire => 'Vampir';

  @override
  String get catLiterary => 'Književna fikcija';

  @override
  String get catFanfic => 'Fanfic';

  @override
  String get catDrama => 'Drama';

  @override
  String get catFuturistic => 'Futuristički';

  @override
  String get catClassics => 'Klasici';

  @override
  String get catBiography => 'Životopis';

  @override
  String get catPhilosophy => 'Filozofija';

  @override
  String get catNovella => 'novela';

  @override
  String get cantStopReading => 'Ne mogu prestati čitati';

  @override
  String get home => 'Dom';

  @override
  String get explore => 'Istražite';

  @override
  String get write => 'Pišite';

  @override
  String get library => 'Knjižnica';

  @override
  String get profile => 'Profil';

  @override
  String get writersOfTheWeek => 'Pisci tjedna';

  @override
  String get downloaded => 'Preuzeto';

  @override
  String get emptyLibrary =>
      'Knjižnica prazna. Dodajte nove priče iz Istraživanja.';

  @override
  String get emptyDownloads => 'Još nema preuzetih priča.';

  @override
  String get sendTip => 'Pošalji savjet';

  @override
  String get profileTitle => 'Profil';

  @override
  String get followers => 'pratitelja';

  @override
  String get following => 'Praćenje';

  @override
  String get readingLists => 'ZBIRKE';

  @override
  String get aboutMe => 'O meni';

  @override
  String get joined => 'Pridružio se';

  @override
  String get logOut => 'ODJAVA';

  @override
  String get deleteAccount => 'Izbriši račun';

  @override
  String get noWorksYet => 'Još nema podijeljenih radova.';

  @override
  String get noReadingLists => 'Još nema izrađenih popisa za čitanje.';

  @override
  String get editProfileTitle => 'Uredi profil';

  @override
  String get changeProfilePhoto => 'Promjena fotografije profila';

  @override
  String get changeCoverPhoto => 'Promjena naslovne fotografije';

  @override
  String get enterUsername => 'Unesite korisničko ime';

  @override
  String get bioHint => 'Ukratko se opišite...';

  @override
  String get websiteHint => 'Poveznica na web stranicu ili društvene medije';

  @override
  String get locationHint => 'Grad, Država';

  @override
  String get saveChanges => 'Spremi promjene';

  @override
  String get profileUpdated => 'Profil je uspješno ažuriran!';

  @override
  String get uploadingImage => 'Prijenos slike...';

  @override
  String get imageUploadError => 'Pogreška pri učitavanju slike.';

  @override
  String get enterValidUrl => 'Unesite važeći URL.';

  @override
  String get createdBoards => 'Stvorene ploče';

  @override
  String get earnedBadges => 'Zarađene značke';

  @override
  String get totalPoints => 'Ukupno bodova';

  @override
  String get userBio => 'Biografija korisnika';

  @override
  String get noBadgesYet => 'Još nema zarađenih bedževa.';

  @override
  String get supportButton => 'podrška';

  @override
  String get sendGift => 'Pošalji dar';

  @override
  String get gift => 'Poklon';

  @override
  String get supportConfirmTitle => 'Pisac podrške';

  @override
  String get supportConfirmMsg =>
      'Želite li poslati novčiće da podržite ovu priču?';

  @override
  String get giftSentThanks => 'Hvala na podršci! 🎁';

  @override
  String get onlineStatus => 'Online';

  @override
  String get offlineStatus => 'Izvan mreže';

  @override
  String get typingStatus => 'Upisivanje...';

  @override
  String lastSeen(String time) {
    return 'Zadnji put viđen: $time';
  }

  @override
  String get typeSomething => 'Upišite nešto...';

  @override
  String get deleteChatTitle => 'Izbriši chat';

  @override
  String get deleteChatConfirm =>
      'Ovaj će chat biti trajno izbrisan. Jeste li sigurni?';

  @override
  String get blockUserTitle => 'Blokiraj korisnika';

  @override
  String get blockUserConfirm =>
      'Jeste li sigurni da želite blokirati ovog korisnika?';

  @override
  String get muteNotifications => 'Isključi zvuk obavijesti';

  @override
  String get unmuteNotifications => 'Uključi zvuk obavijesti';

  @override
  String get yesterday => 'jučer';

  @override
  String get audioMessage => 'Audio poruka';

  @override
  String get videoMessage => 'video';

  @override
  String get fileMessage => 'File';

  @override
  String get markAllRead => 'Označi sve kao pročitano';

  @override
  String get clearAll => 'Obriši sve';

  @override
  String get notificationSettings => 'Postavke obavijesti';

  @override
  String newFollowerNotif(String name) {
    return '$name te počeo pratiti.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name svidjela se tvoja priča: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name komentirao je vašu priču.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Novo poglavlje';
  }

  @override
  String get systemMessage => 'Poruka sustava';

  @override
  String get earlier => 'Ranije';

  @override
  String get newNotif => 'novo';

  @override
  String get monthlyRank => 'Mjesečni rang';

  @override
  String get allTimeRank => 'Sva vremena';

  @override
  String get topWriters => 'Vrhunski pisci';

  @override
  String get topReaders => 'Najbolji čitatelji';

  @override
  String get rankColumn => 'rang';

  @override
  String get scoreColumn => 'rezultat';

  @override
  String get userColumn => 'Korisnik';

  @override
  String get retention => 'Zadržavanje';

  @override
  String get audience => 'publika';

  @override
  String get avgReadingTime => 'Prosj. Vrijeme čitanja';

  @override
  String get readerRetention => 'Zadržavanje čitatelja';

  @override
  String get ageGroups => 'Dobne skupine';

  @override
  String get dailyReadsTitle => 'Dnevna čitanja (posljednjih 14 dana)';

  @override
  String get noDailyData => 'Još nema dnevnih podataka.';

  @override
  String get dailyDataDesc =>
      'Ovdje ćete vidjeti grafikon temeljen na datumu kada čitanje počne.';

  @override
  String get noReadingData => 'Još nema podataka o čitanju.';

  @override
  String get readingDataDesc =>
      'Grafikon će se pojaviti dok čitatelji budu čitali poglavlja.';

  @override
  String get realReadingStats => 'Stvarna statistika čitanja po poglavljima';

  @override
  String get noAudienceData => 'Nema dovoljno podataka o publici.';

  @override
  String get audienceDataDesc =>
      'Podaci će se pojavljivati kako publika raste.';

  @override
  String get writerSubscription => 'Writer pretplata';

  @override
  String get subscribe => 'PRETPLATITE SE';

  @override
  String get subscribed => 'Pretplaćen';

  @override
  String subscriptionInfo(int amount) {
    return 'Pretplata: $amount kovanica / mjesec';
  }

  @override
  String get subscribeConfirm => 'Želite li se pretplatiti?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Podržite autora $name mjesečnom pretplatom.\n\nTrošak: $name novčića';
  }

  @override
  String get insufficientCoinsSub => 'Nedovoljno stanje. Ići u trgovinu?';

  @override
  String get subscriptionSuccess => 'Uspješno ste se pretplatili!';

  @override
  String get subscriptionRevenue => 'Iskorištavanje prednosti prihoda';

  @override
  String get shareQuote => 'Podijeli citat';

  @override
  String get shareAsImage => 'Dijeli kao sliku';

  @override
  String get shareOnInstagram => 'Podijelite';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Citat od $storyTitle...';
  }

  @override
  String get codexOriginal => 'KODEKS ORIGINAL';

  @override
  String get subscriptionApply => 'Prijava autora pretplatnika';

  @override
  String get subscriptionActive => 'Pretplata aktivna';

  @override
  String get subscriptionPending => 'Prijava za pretplatu na čekanju';

  @override
  String get subscriptionDialogTitle => 'PRIJAVA ZA PRETPLATU';

  @override
  String get subscriptionRequirementMsg =>
      'Da biste zaradili prihod i otvorili pretplate, morate zadovoljiti:';

  @override
  String get subscriptionRequirement1 => 'Objaviti barem 1 knjigu';

  @override
  String get subscriptionRequirement2 => 'Ukupno 10 000 čitanja';

  @override
  String get verificationRequirement3 => '1000 sljedbenika';

  @override
  String get verificationRequirementMsg =>
      'Za Verified Bedge (plava kvačica) morate zadovoljiti:';

  @override
  String get verificationApply => 'Zahtjev za provjeru računa';

  @override
  String get verificationPending => 'Prijava za potvrdu na čekanju';

  @override
  String get verificationActive => 'Potvrđeni račun';

  @override
  String get sendApplication => 'PODNESI PRIJAVU';

  @override
  String get cleanupFeatured => 'ČIŠĆENJE NEVAŽEĆIH UNOSA';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Očišćeni $count nevažećih unosa.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Pretplatite se na $name!';
  }

  @override
  String get subscribeBenefit =>
      'Pristupite ekskluzivnom sadržaju i podržite svog autora.';

  @override
  String get startSubscription => 'POKRENI PRETPLATU';

  @override
  String get searchPlaceholder => 'Traži knjigu ili autora...';

  @override
  String get noResultsFound => 'Nema rezultata';

  @override
  String get offlineSyncError =>
      'Izvanmrežna sinkronizacija podataka nije uspjela.';

  @override
  String get minWithdrawLimit => 'Minimalni limit povlačenja';

  @override
  String get minWithdrawLimitShort => 'Min. povući se';

  @override
  String get insufficientLimit => 'Nedovoljno ograničenje';

  @override
  String get giftAndSales => 'Pokloni i prodaja poglavlja';

  @override
  String get subscriptionEarnings => 'Zarada od pretplate';

  @override
  String get grossEarnings => 'Bruto zarada:';

  @override
  String get deductionRate => 'Stopa odbitka:';

  @override
  String get netEarnings => 'Neto zarada:';

  @override
  String get subscriptionIncome => 'Prihod od pretplate';

  @override
  String get chapterSaleIncome => 'Poglavlje Prihodi od prodaje';

  @override
  String get unknownReader => 'Nepoznati čitatelj';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / ID novčanika';

  @override
  String get sponsoredAd => 'Sponzorirani oglas';

  @override
  String get adDescription => 'Uklonite oglase kupnjom Premiuma!';

  @override
  String get lookNow => 'Provjerite sada';

  @override
  String crossedPathMsg(String roadName) {
    return 'Putevi su vam se ukrstili na $roadName';
  }

  @override
  String get reportUser => 'Prijavi korisnika';

  @override
  String get reportReasonDesc => 'Navedite svoj razlog:';

  @override
  String get reason => 'razlog...';

  @override
  String get userUnblocked => 'Korisnik deblokiran.';

  @override
  String get youBlockedThisUser =>
      'Blokirali ste ovog korisnika. Ne mogu poslati poruku.';

  @override
  String get editMessage => 'Uredi';

  @override
  String get deleteMessage => 'Izbriši poruku';

  @override
  String get replyMessage => 'odgovori';

  @override
  String get messageDeleted => 'Ova poruka je izbrisana';

  @override
  String get messageEdited => '(uređeno)';

  @override
  String get you => 'ti';

  @override
  String get privacyPolicyTitle => 'Politika privatnosti';

  @override
  String get termsOfUseTitle => 'Uvjeti korištenja';

  @override
  String get privacyPolicyContent =>
      'POLITIKA PRIVATNOSTI I ZAŠTITE PODATAKA\nZadnje ažuriranje: 27. prosinca 2025\n\n1. UVOD\nCodex (\"Aplikacija\", \"Mi\"), posvećen je zaštiti privatnosti naših korisnika (\"Korisnik\", \"Vi\"). Ova Pravila o privatnosti detaljno objašnjavaju kako se vaši osobni podaci prikupljaju, obrađuju, pohranjuju i dijele kada koristite našu mobilnu aplikaciju.\n\n2. PRIKUPLJENI PODACI\nZa pružanje i poboljšanje naših usluga prikupljamo sljedeće vrste podataka:\n\nA. Informacije koje pružate:\n• Podaci o računu: adresa e-pošte, korisničko ime, lozinka (kriptirana) i fotografija profila navedeni tijekom registracije.\n• Korisnički sadržaj (UGC): napisane priče, knjige, sadržaj poglavlja, komentari, ugrađeni komentari i stvoreni popisi za čitanje.\n• Komunikacija: Dopisivanje s našim timom za podršku.\n\nB. Automatski prikupljeni podaci:\n• Informacije o uređaju: model uređaja, verzija operativnog sustava, jedinstveni identifikatori uređaja (ID uređaja), IP adresa.\n• Podaci o korištenju: trajanje čitanja, pregledane stranice, klikovi, interakcije i povijest navigacije unutar aplikacije.\n• Podaci o lokaciji: Opći podaci o lokaciji (razina zemlje/grada) mogu se koristiti za analitiku (nema preciznog GPS praćenja).\n\n3. SVRHA KORIŠTENJA PODATAKA\nPrikupljene podatke koristimo u sljedeće svrhe:\n• Pružanje usluga: Za pružanje osnovnih značajki (čitanje/pisanje priča).\n• Personalizacija: za preporučivanje knjiga koje odgovaraju vašim interesima i prikaz relevantnih oglasa.\n• Sigurnost: Za sprječavanje prijevare, blokiranje spam sadržaja i siguran pristup računu.\n• Analitika: Za mjerenje performansi aplikacije i ispravljanje grešaka.\n• Pravne obveze: odgovoriti na pravne zahtjeve.\n\n4. USLUGE I DIJELJENJE TREĆIH STRANA\nVaši se podaci mogu dijeliti sa sljedećim pouzdanim pružateljima usluga trećih strana za rad aplikacije:\n\n• Google Firebase:\n  - Autentikacija: Za sigurnu autentifikaciju identiteta.\n  - Firestore & Storage: Za pohranu vaših podataka i slika u oblak.\n  - Analitika: Za anonimnu analizu statistike korištenja.\n  - Crashlytics: Za pregled izvješća o padu aplikacije.\n\n• Google AdMob:\n  - Koristi identifikatore uređaja (ID za oglašavanje) za posluživanje prilagođenih oglasa u aplikaciji.\n\n5. SIGURNOST PODATAKA\nVaši su podaci zaštićeni industrijskim standardnim sigurnosnim protokolima (SSL/TLS enkripcija) i pohranjeni na sigurnim Firebase poslužiteljima. Međutim, niti jedan prijenos putem interneta ne može biti 100% siguran.\n\n6. PRIVATNOST DJECE\nNaša aplikacija nije namijenjena djeci mlađoj od 13 godina. Ako otkrijemo da smo svjesno prikupili osobne podatke od djeteta mlađeg od 13 godina, odmah ćemo ih izbrisati.\n\n7. BRISANJE PODATAKA (BRISANJE RAČUNA)\nKorisnici mogu trajno izbrisati svoj račun i sve osobne podatke u bilo kojem trenutku pomoću opcije \"Izbriši račun\" u postavkama. Proces brisanja je nepovratan, a sav sadržaj (priče, komentari) uklanja se iz baze podataka ili se anonimizira.\n\n8. KONTAKTIRAJTE NAS\nAko imate pitanja o ovoj politici, kontaktirajte nas:\nE-pošta: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'UVJETI KORIŠTENJA (EULA)\nZadnje ažuriranje: 27. prosinca 2025\n\n1. STRANE I PRIHVAT\nOvi Uvjeti korištenja obvezujući su ugovor između svakog tko preuzme i koristi aplikaciju Codex (\"Korisnik\") i Codex (\"Tvrtka\"). Korištenjem aplikacije pristajete na ove uvjete.\n\n2. SIGURNOST RAČUNA\n• Korisnici su osobno odgovorni za sigurnost svog računa.\n• Dijeljenje lozinki je strogo zabranjeno.\n• Stvaranje računa u ime drugih ili lažno predstavljanje nije dopušteno.\n\n3. POLITIKA SADRŽAJA I PONAŠANJE KORISNIKA (UGC)\nCodex omogućuje korisnicima izradu sadržaja. Sljedeće radnje su STROGO ZABRANJENE i rezultirat će trajnim ukidanjem računa (ban):\n\nA. Zabranjeni sadržaj:\n• Govor mržnje: diskriminacija i uvreda na temelju rase, vjere, spola, seksualne orijentacije ili etničkog podrijetla.\n• Nasilje i maltretiranje: prijetnje, uznemiravanje, poticanje na samoubojstvo ili tekstovi koji sadrže ekstremno nasilje.\n• Pornografija: Eksplicitni seksualni materijali i bilo koji sadržaj koji uključuje zlostavljanje djece.\n• Ilegalne aktivnosti: Trgovina drogom, prodaja oružja ili poticanje na kriminal.\n\nB. Spam i manipulacija:\n• Komentari koji se ponavljaju, lažni brojevi čitanja ili manipulacija sustavom.\n\n4. INTELEKTUALNO VLASNIŠTVO I AUTORSKA PRAVA\n• Autorska prava: Autorska prava priča i knjiga napisanih na Codexu PRIPADAJU 100% VAMA. Codex ne polaže pravo vlasništva nad vašim radom.\n• Dodjela licence: prijenosom sadržaja u aplikaciju dajete Codexu svjetsku besplatnu licencu za prikazivanje, objavljivanje, promoviranje i pohranu ovog sadržaja unutar aplikacije.\n• Kršenje autorskih prava: Kopiranje tuđeg rada bez dopuštenja (plagijat) je zabranjeno. Sadržaj koji krši autorska prava bit će uklonjen, a računi ponovljenih prekršitelja bit će zatvoreni.\n\n5. PRETPLATA & VIRTUALNI PROIZVODI (KOVANICE)\n• Sustav kovanica: \"Kovanice\" kupljene u aplikaciji virtualni su proizvodi, a ne stvarna valuta.\n• Pravila povrata novca: Zbog prirode digitalne robe, kupnje novčića su nepovratne.\n• Model zarade: Autori mogu zahtijevati isplate zarađene putem sustava pretplate unutar pravila i pragova koje je postavio Codex.\n\n6. ODRICANJE OD ODGOVORNOSTI\nAplikacija je dostupna \"KAKVA JEST\". Codex ne jamči neprekinut ili rad bez grešaka ili zaštitu podataka od svih gubitaka. Codex nije odgovoran za sadržaj koji dijele korisnici.\n\n7. PROMJENE\nCodex zadržava pravo ažuriranja ovih uvjeta u bilo kojem trenutku. O velikim promjenama bit će obaviješteni unutar aplikacije.';

  @override
  String get genreTraveler => 'Žanr Putnik';

  @override
  String get marathonRunner => 'Maratonac';

  @override
  String get speedReader => 'Brzi čitač';

  @override
  String get libraryWorm => 'Knjižnični crv';

  @override
  String get loyalReader => 'Vjerni čitatelj';

  @override
  String get consistencyKing => 'Kralj dosljednosti';

  @override
  String get bestSeller => 'Najbolji prodavač';

  @override
  String get lordOfWords => 'Gospodar riječi';

  @override
  String get firstStep => 'Prvi korak';

  @override
  String get sharer => 'Dijelilac';

  @override
  String get patron => 'pokrovitelj';

  @override
  String get founder => 'Član osnivač';

  @override
  String get level => 'Razina';

  @override
  String get locked => 'ZAKLJUČANO';

  @override
  String get writersOfTheDay => 'Pisci dana';

  @override
  String get noCommentsYet => 'Još nema komentara.';

  @override
  String get storyWorld => 'Svijet priča';

  @override
  String get exploreStoryWorld => 'Istražite Story World';

  @override
  String get worldAndGlossary => 'Svijet & Glosar';

  @override
  String get timeline => 'Vremenska crta';

  @override
  String get addCharacter => 'Dodaj lik';

  @override
  String get editCharacter => 'Uredi lik';

  @override
  String get charNameLabel => 'Ime';

  @override
  String get charRoleLabel => 'Uloga (npr. protagonist)';

  @override
  String get charDescLabel => 'Osobine/osobnost';

  @override
  String get noCharactersYet => 'Još nema dodanih znakova.';

  @override
  String get unnamed => 'Neimenovano';

  @override
  String get newEntry => 'Novi unos';

  @override
  String get termNameLabel => 'Naziv pojma';

  @override
  String get descriptionLabel => 'Opis';

  @override
  String get typeLocation => 'Lokacija';

  @override
  String get typeTerm => 'Pojam';

  @override
  String get typeLocationLabel => 'Lokacija';

  @override
  String get typeTermLabel => 'Pojam';

  @override
  String get typeItem => 'Stavka';

  @override
  String get typeMagic => 'magija';

  @override
  String get noDescription => 'Nema opisa.';

  @override
  String get addEvent => 'Dodaj događaj';

  @override
  String get eventHint => 'Savjet za događaj';

  @override
  String get addToPlaylist => 'Dodaj na popis';

  @override
  String get createPlaylist => 'Stvori novi popis';

  @override
  String get playlistNameHint => 'Naziv popisa (npr.: najbolje horor priče)';

  @override
  String get noPlaylists => 'Nemate liste.';

  @override
  String get noPublicPlaylists => 'Nema javnih popisa za ovog korisnika.';

  @override
  String get addedToPlaylist => 'Dodano na popis';

  @override
  String get removedFromPlaylist => 'Uklonjeno s popisa';

  @override
  String get deletePlaylistQuestion =>
      'Jeste li sigurni da želite izbrisati ovaj popis?';

  @override
  String get discussionTitle => 'Rasprave';

  @override
  String get discussionPlaceholder => 'Podijelite svoje misli...';

  @override
  String get globalFeed => 'Globalno';

  @override
  String get followingFeed => 'Praćenje';

  @override
  String get repost => 'Ponovno objavite';

  @override
  String get reply => 'odgovori';

  @override
  String get loadMore => 'Učitaj više';

  @override
  String characterLimit(int count) {
    return 'Preostalo: $count';
  }

  @override
  String get reposted => 'Ponovno objavljeno';

  @override
  String get discussionDetailTitle => 'Detalj rasprave';

  @override
  String get discussionDeleted => 'Ova rasprava je izbrisana.';

  @override
  String get commentsTitle => 'Komentari';

  @override
  String get noComments => 'Još nema komentara.';

  @override
  String get writeComment => 'Napiši komentar...';

  @override
  String replyingTo(String userName) {
    return 'Odgovaranje na $userName';
  }

  @override
  String get hintReply => 'Napiši odgovor...';

  @override
  String get hintComment => 'Napiši komentar...';

  @override
  String get selectStory => 'Odaberite Priča';

  @override
  String get searchBook => 'Pretraži knjigu...';

  @override
  String get noResults => 'Nema rezultata.';

  @override
  String get anonymous => 'Anonimno';

  @override
  String get emptyFollowing => 'Sljedeći feed je prazan.';

  @override
  String get quoteShared => 'Citat podijeljen!';

  @override
  String get quote => 'Citat';

  @override
  String get quoteSubtitle => 'Podijelite uz komentar';

  @override
  String get reportReason => 'Prijavite razlog...';

  @override
  String get writeSomething => 'Napiši nešto...';

  @override
  String get authorLabel => 'Autor';

  @override
  String get readButton => 'ČITAJ';

  @override
  String shareText(String content) {
    return '$content \n\nPodijeljeno u aplikaciji Codex.';
  }

  @override
  String get timeJustNow => 'Upravo sada';

  @override
  String timeMinutes(int count) {
    return 'prije $count minuta';
  }

  @override
  String timeHours(int count) {
    return 'prije $count sati';
  }

  @override
  String timeDays(int count) {
    return 'prije $count dana';
  }

  @override
  String get popularSearches => 'Popularne pretrage';

  @override
  String get discussionsTab => 'Rasprave';

  @override
  String get booksTab => 'knjige';

  @override
  String get noDiscussionFound => 'Nije pronađena odgovarajuća rasprava.';

  @override
  String get incomeSection => 'Prihodi';

  @override
  String get blockUser => 'Blokirani korisnici';

  @override
  String get noBlockedUsers => 'Nema blokiranih korisnika.';

  @override
  String get unblockSuccess => 'Korisnik deblokiran.';

  @override
  String get userBlocked => 'Korisnik blokiran';

  @override
  String get reportSent => 'Izvješće poslano.';

  @override
  String get userBlockedDescription =>
      'Ne možete vidjeti ovaj profil jer ste blokirali ovog korisnika.';

  @override
  String get unblockUserCapital => 'DEBLOKIRAJ';

  @override
  String get addToList => 'Dodaj na popis';

  @override
  String get createNewList => 'Stvori novi popis';

  @override
  String get listNameHint => 'Naziv popisa (npr. Tužne priče)';

  @override
  String get noListsYet => 'Još nemate popisa.';

  @override
  String get untitledList => 'Popis bez naslova';

  @override
  String get seeAll => 'Vidi sve';

  @override
  String get noTrendingTags => 'Još nema popularnih oznaka';

  @override
  String get quickSearch => 'Brza pretraga';

  @override
  String get trendingTitle => 'U trendu za vas';

  @override
  String get confirmPassword => 'Potvrdite novu lozinku';

  @override
  String get passwordsDoNotMatch => 'Lozinke se ne podudaraju.';

  @override
  String get usernameAlreadyExists =>
      'Korisničko ime je već zauzeto, pokušajte s drugim.';

  @override
  String get googleAccountRestored => 'Stari račun uspješno vraćen.';

  @override
  String get ageRequiredForGoogle => 'Odaberite datum rođenja za nastavak.';

  @override
  String get emailAlreadyInUse => 'E-pošta se već koristi.';

  @override
  String get weakPassword => 'Lozinka preslaba.';

  @override
  String get passwordWrong => 'Netočna lozinka';

  @override
  String get logoutConfirmation => 'Jeste li sigurni da se želite odjaviti?';

  @override
  String get pioneerBadge => 'pionir';

  @override
  String get pioneerBadgeDesc => 'Prvi član Codexa';

  @override
  String registrationRank(int rank) {
    return 'Rang registracije: $rank';
  }

  @override
  String get verifiedBadge => 'Provjereno';

  @override
  String get verifiedBadgeDesc => 'Provjereni pisac';

  @override
  String get wordHunterDesc => 'Pronađeno 10 000 riječi';

  @override
  String get chapterBeastDesc => 'Pročitajte 50 poglavlja';

  @override
  String get genreTravelerDesc => 'Čitajte u 5 različitih žanrova';

  @override
  String get marathonRunnerDesc => 'Čitajte 3 sata bez prestanka';

  @override
  String get speedReaderDesc => 'Završio knjigu u jednom danu';

  @override
  String get libraryWormDesc => 'U knjižnicu je dodano 20 knjiga';

  @override
  String get loyalReaderDesc => 'Prijavljen 7 dana zaredom';

  @override
  String get consistencyKingDesc => 'Pisao svaki dan mjesec dana';

  @override
  String get bestSellerDesc => 'Došao do 1000 čitatelja';

  @override
  String get lordOfWordsDesc => 'Napisao preko 100.000 riječi';

  @override
  String get firstStepDesc => 'Objavljena prva priča';

  @override
  String get sharerDesc => 'Podijelio 10 priča s prijateljima';

  @override
  String get patronDesc => 'Podržao autora novčićima';

  @override
  String get founderDesc => 'Jedan od prvih 100 članova';

  @override
  String get like => 'Sviđa mi se';

  @override
  String get nope => 'ne';

  @override
  String get superLike => 'Super lajk';

  @override
  String get swipeLimitReached => 'Dosegnuto je dnevno ograničenje prelaska!';

  @override
  String get hour => 'sat';

  @override
  String get minute => 'min';

  @override
  String get second => 'sek';

  @override
  String get charImageLabel => 'Slika lika';

  @override
  String get editEntry => 'Uredi unos';

  @override
  String get type => 'Vrsta';

  @override
  String get noEntriesYet => 'Još nema unosa.';

  @override
  String get editEvent => 'Uredi događaj';

  @override
  String get noEventsYet => 'Još nema događaja.';

  @override
  String get search => 'Traži';

  @override
  String get matureContentInfo =>
      'Sadrži li ova priča sadržaj za odrasle (nasilje, sleng ili seksualnost)?';

  @override
  String get freeChaptersCount => 'Broj besplatnih poglavlja';

  @override
  String get storyTitleHint => 'Dajte naslov svojoj priči...';

  @override
  String get freeChaptersCountLabel => 'Broj besplatnih poglavlja';

  @override
  String get storySummaryHint => 'Napišite kratki sažetak za čitatelje.';

  @override
  String get trending => 'U trendu';

  @override
  String get newLabel => 'NOVO';

  @override
  String get mostPopularWork => 'Najpopularnije djelo';

  @override
  String get joinedAt => 'Pridružio se At';

  @override
  String get socialMedia => 'Društveni mediji';

  @override
  String get months => 'mjeseca';

  @override
  String get paymentMethodInfo => 'Podaci o načinu plaćanja';

  @override
  String get paymentMethodHint => 'Odaberite ili dodajte način plaćanja';

  @override
  String get systemDeduction => 'Sustav odbitka';

  @override
  String get popularFeed => 'Popularni feed';

  @override
  String get discussionSearchHint => 'Pretraži knjigu, temu ili oznaku...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pogledajte $count odgovora',
      one: 'Pogledajte 1 odgovor',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Priče',
      one: '1 Priča',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Pogledajte popis \'$name\'! Sadrži $name priča.';
  }

  @override
  String get sharePost => 'Podijelite';

  @override
  String get noDiscussions => 'Tišina ovdje. Prekini šutnju!';

  @override
  String get social => 'Društveni';

  @override
  String get system => 'sustav';

  @override
  String get notificationsTitle => 'Obavijesti';

  @override
  String get unblockUser => 'Odblokiraj';

  @override
  String get charactersLabel => 'Likovi';

  @override
  String get today => 'Danas';

  @override
  String get startDiscussion => 'Započnite raspravu';

  @override
  String get reportPost => 'izvješće';

  @override
  String get legalSection => 'Pravno';

  @override
  String get noTrending => 'Još nema trendova';

  @override
  String get amount => 'Iznos';

  @override
  String get invalidFeaturedCleared => 'Očišćeni su nevažeći istaknuti unosi.';

  @override
  String get blockConfirmation =>
      'Jeste li sigurni da želite blokirati ovog korisnika?';

  @override
  String get recommendationsForYou => 'Preporuke za vas';

  @override
  String get noRecommendations => 'Još nema preporuka.';

  @override
  String get noStoriesFound => 'Nema pronađenih priča.';

  @override
  String get users => 'Korisnici';

  @override
  String get searchForUsers => 'Upišite za pretraživanje korisnika...';

  @override
  String get noUsersFound => 'Nema pronađenih korisnika.';

  @override
  String get requests => 'Zahtjevi';

  @override
  String get matches => 'Šibice';

  @override
  String get noMatchesYet => 'Još nema podudaranja.';

  @override
  String get selected => 'Odabrano';

  @override
  String get mostLikedChapter => 'Najdraže poglavlje';

  @override
  String get cantMessage => 'Ne mogu poslati poruku';

  @override
  String get copy => 'Kopiraj';

  @override
  String get addSection => 'Dodaj odjeljak';

  @override
  String get popularTags => 'Popularne oznake';

  @override
  String get writerStats => 'Statistika pisca';

  @override
  String get mustLogin => 'Morate se prijaviti';

  @override
  String get readyToExploreWorld => 'Jeste li spremni istražiti nove svjetove?';

  @override
  String get viewWorld => 'Pogledaj svijet';

  @override
  String get resume => 'Nastavi';

  @override
  String get finish => 'završiti';

  @override
  String get tags => 'oznake';

  @override
  String get adultContentWarning => 'Upozorenje na sadržaj za odrasle (18+)';

  @override
  String get freeChapters => 'Besplatna poglavlja';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Korisnik';

  @override
  String get photoSent => '📸 Fotografija poslana';

  @override
  String get photoMessage2 => '📸 Fotografija';

  @override
  String get contentLoadError => 'Pogreška pri učitavanju sadržaja.';

  @override
  String get paymentError => 'Greška pri plaćanju';

  @override
  String get errorGeneric => 'Greška';

  @override
  String get storyLanguage => 'Jezik priče';

  @override
  String get contentLanguagePref => 'Postavke jezika sadržaja';

  @override
  String get contentLangDesc =>
      'Sadržaj na kojem jeziku želite vidjeti na stranici Istražite?';

  @override
  String get contentSection => 'SADRŽAJ';

  @override
  String get chinese => 'kineski';

  @override
  String get hindi => 'hindski';

  @override
  String get portuguese => 'portugalski';

  @override
  String get japanese => 'japanski';

  @override
  String get arabic => 'arapski';

  @override
  String get korean => 'korejski';

  @override
  String get sendFeedback => 'Pošaljite povratne informacije';

  @override
  String get feedbackPlaceholder => 'Napišite grešku, sugestiju ili žalbu...';

  @override
  String get feedbackSent => 'Poruka poslana!';

  @override
  String get noFeedback => 'Još nema poruka.';

  @override
  String get writeReply => 'Napišite svoj odgovor...';

  @override
  String get replySent => 'Odgovor poslan!';

  @override
  String get systemAndFeedback => 'sustav';

  @override
  String get signature => 'Potpis';

  @override
  String get codexTeam => 'CODEX tim';

  @override
  String get feedbackTitle => 'Povratne informacije';

  @override
  String get feedbackSubtitle => 'Željeli bismo čuti vaše mišljenje!';

  @override
  String get feedbackHint => 'Ovdje napišite povratne informacije...';

  @override
  String get feedbackError =>
      'Nije moguće poslati povratne informacije. Pokušajte ponovno kasnije.';

  @override
  String get feedbackTypeLabel => 'Vrsta povratne informacije';

  @override
  String get bugReport => 'Izvješće o pogrešci';

  @override
  String get featureRequest => 'Zahtjev za značajku';

  @override
  String get generalFeedback => 'Općenite povratne informacije';

  @override
  String get selectFeedbackType => 'Odaberite vrstu povratne informacije';

  @override
  String get feedbackTypeRequired => 'Potrebna je vrsta povratne informacije.';

  @override
  String get yourMessage => 'Vaša poruka';

  @override
  String get adminReply => 'Odgovor administratora';

  @override
  String get waitingForReply => 'Čekam odgovor...';

  @override
  String get updateAvailableTitle => 'Novo ažuriranje dostupno!';

  @override
  String get updateAvailableDesc =>
      'Preuzmite ažuriranje za bolje iskustvo i nove značajke.';

  @override
  String get updateRequiredDesc =>
      'Morate instalirati ovo ažuriranje da biste nastavili koristiti aplikaciju.';

  @override
  String get updateNowButton => 'Ažurirajte sada';

  @override
  String get updateLaterButton => 'kasnije';

  @override
  String get updateRequiredWarning => 'Ovo ažuriranje je potrebno';

  @override
  String get tutorialHomeWalletTitle => 'Novčanik i trgovina';

  @override
  String get tutorialHomeWalletDesc =>
      'Pogledajte stanje svog Codex Coina i kupite nove kovanice iz trgovine.';

  @override
  String get tutorialHomeNotificationsTitle => 'Obavijesti';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Primajte trenutne obavijesti o svojim pričama i novim pratiteljima.';

  @override
  String get tutorialHomeChatTitle => 'Poruke';

  @override
  String get tutorialHomeChatDesc =>
      'Razgovarajte s drugim piscima i čitateljima.';

  @override
  String get tutorialHomeForumTitle => 'Forum i rasprava';

  @override
  String get tutorialHomeForumDesc =>
      'Koristite ovdje za interakciju sa zajednicom i raspravu o temama.';

  @override
  String get tutorialHomeWriteTitle => 'Napiši priču';

  @override
  String get tutorialHomeWriteDesc =>
      'Pritisnite ovaj gumb kako biste stvorili vlastitu priču i objavili je svijetu.';

  @override
  String get tutorialHomeProfileTitle => 'Moj profil';

  @override
  String get tutorialHomeProfileDesc =>
      'Ovdje možete upravljati svojim pričama i postavkama profila.';

  @override
  String get tutorialHomeMatchTitle => 'Writer Match';

  @override
  String get tutorialHomeMatchDesc =>
      'Upotrijebite ovaj gumb da otkrijete nove pisce i spojite se s njima! Pokušajmo.';

  @override
  String get tutorialChatNewMsgTitle => 'Nova poruka';

  @override
  String get tutorialChatNewMsgDesc => 'Započnite novi chat odavde.';

  @override
  String get tutorialChatSearchTitle => 'Traži';

  @override
  String get tutorialChatSearchDesc =>
      'Pretražujte unutar svojih postojećih chatova.';

  @override
  String get tutorialProfileEditTitle => 'Uredi profil';

  @override
  String get tutorialProfileEditDesc =>
      'Ovdje ažurirajte svoju biografiju, korisničko ime i fotografije profila.';

  @override
  String get tutorialProfileSettingsTitle => 'postavke';

  @override
  String get tutorialProfileSettingsDesc =>
      'Ovdje upravljajte postavkama aplikacije, postavkama privatnosti i temom.';

  @override
  String get tutorialSearchTitle => 'Sveobuhvatna pretraga';

  @override
  String get tutorialSearchDesc =>
      'Pretražujte po nazivu priče, autoru ili ključnim riječima.';

  @override
  String get tutorialSearchCategoriesTitle => 'kategorije';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Filtrirajte priče odabirom žanrova koji vas zanimaju.';

  @override
  String get tutorialDiscussionTitle => 'Teme za raspravu';

  @override
  String get tutorialDiscussionDesc =>
      'Pogledajte trenutne rasprave u kojima možete komunicirati sa zajednicom.';

  @override
  String get tutorialDiscussionAddTitle => 'Otvori novu temu';

  @override
  String get tutorialDiscussionAddDesc =>
      'Koristite ovaj gumb da započnete svoju temu za raspravu.';

  @override
  String get tutorialCoinPackagesTitle => 'Codex paketi novčića';

  @override
  String get tutorialCoinPackagesDesc =>
      'Dobijte novčiće za pristup izvornim pričama i podršku piscima.';

  @override
  String get tutorialCoinFreeTitle => 'Besplatni novčić';

  @override
  String get tutorialCoinFreeDesc =>
      'Zaradite besplatne novčiće gledajući oglase ili dnevne bonuse.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Filtri rangiranja';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Pogledajte tjedne, mjesečne ili sve najbolje rezultate.';

  @override
  String get tutorialLeaderboardListTitle => 'Podij';

  @override
  String get tutorialLeaderboardListDesc =>
      'Otkrijte najpopularnije pisce i priče u aplikaciji.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Naslovnica priče';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Učitajte upečatljivu naslovnu fotografiju kako biste impresionirali čitatelje.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Pojedinosti priče';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Definirajte svoju priču postavljanjem naslova, sažetka i žanrova.';

  @override
  String get tutorialWriteStatsTitle => 'Statistika pisca';

  @override
  String get tutorialWriteStatsDesc =>
      'Ovdje pratite ukupna čitanja, sviđanja i sljedbenike vaših priča.';

  @override
  String get tutorialWriteCreateTitle => 'Stvorite novu priču';

  @override
  String get tutorialWriteCreateDesc =>
      'Oslobodite svoju maštu! Koristite ovaj gumb da počnete pisati novu priču.';

  @override
  String get tutorialReadingSettingsTitle => 'Postavke izgleda';

  @override
  String get tutorialReadingSettingsDesc =>
      'Prilagodite veličinu fonta, vrstu i boju pozadine kako želite.';

  @override
  String get tutorialReadingTtsTitle => 'Glasovno čitanje';

  @override
  String get tutorialReadingTtsDesc =>
      'Želite li poslušati priču? Pokrenite glasovno čitanje ovim gumbom.';

  @override
  String get tutorialReadingLikeTitle => 'Lajkajte i komentirajte';

  @override
  String get tutorialReadingLikeDesc =>
      'Lajkajte priču kako biste podržali autora i podijelili svoja razmišljanja u komentarima.';

  @override
  String get tutorialMatchCardTitle => 'Kartice pisca';

  @override
  String get tutorialMatchCardDesc =>
      'Ovdje pogledajte profile pisaca i popularne priče.';

  @override
  String get tutorialMatchLikeTitle => 'Sviđa mi se';

  @override
  String get tutorialMatchLikeDesc =>
      'Prijeđite prstom udesno ili pritisnite ovaj gumb da biste piscu lajkali.';

  @override
  String get tutorialMatchDislikeTitle => 'prolaz';

  @override
  String get tutorialMatchDislikeDesc =>
      'Prijeđite prstom ulijevo ili pritisnite ovaj gumb ako vas ne zanima.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Super lajk';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Jako vam se svidjelo? Super lajk za privlačenje pažnje!';

  @override
  String get tutorialSkip => 'PRESKOČI';

  @override
  String get tutorialContinueReadingTitle => 'Nastavite čitati';

  @override
  String get tutorialContinueReadingDesc =>
      'Nastavite svoje priče tamo gdje ste stali.';

  @override
  String get tutorialStoryCardsTitle => 'Kartice s pričama';

  @override
  String get tutorialStoryCardsDesc =>
      'Dodirnite za početak čitanja ili pogledajte detalje.';

  @override
  String get tutorialLibraryTitle => 'Vaša knjižnica';

  @override
  String get tutorialLibraryDesc =>
      'Ovdje pristupite svojim spremljenim pričama, preuzimanjima i popisima za čitanje.';

  @override
  String get tutorialMenuSettingsTitle => 'Izbornik i postavke';

  @override
  String get tutorialMenuSettingsDesc =>
      'U ovom izborniku pronađite postavke, opcije teme, ploču s najboljim rezultatima i više.';

  @override
  String get tutorialWelcomeTitle => 'Dobrodošli u Codex!';

  @override
  String get tutorialWelcomeDesc =>
      'Predstavimo vam aplikaciju. Dodirnite bilo gdje za nastavak ili preskakanje obilaska.';

  @override
  String get totalLabel => 'ukupno';

  @override
  String get reactionsLabel => 'Reakcije';

  @override
  String get voiceNotesLabel => 'Glasovne bilješke';

  @override
  String get recordLabel => 'Zapis';

  @override
  String get noVoiceNotes => 'Još nema glasovnih bilješki';

  @override
  String get firstVoiceNotePrompt => 'Ostavite prvu glasovnu poruku!';

  @override
  String get microphonePermissionRequired =>
      'Potrebno je dopuštenje za mikrofon';

  @override
  String get saveVoiceNote => 'Spremi glasovnu bilješku';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Snimka glasa za paragraf $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Maks. $time';
  }

  @override
  String get startRecordingPrompt => 'Dodirnite gumb za početak snimanja';

  @override
  String get voiceNoteUploadError => 'Prijenos glasovne bilješke nije uspio';

  @override
  String get report => 'izvješće';

  @override
  String get podcastStudio => 'Podcast Studio';

  @override
  String get soundEffects => 'Zvučni efekti';

  @override
  String get startNarrationPrompt =>
      'Dodirnite gumb za snimanje za početak pripovijedanja poglavlja';

  @override
  String get narrationUploading => 'Prijenos naracije...';

  @override
  String get narrationUploadSuccess => 'Uspješno učitano!';

  @override
  String get narrationUploadError => 'Prijenos nije uspio';

  @override
  String get selectNarration => 'Odaberite Pripovijedanje';

  @override
  String narratorLabel(String name) {
    return 'Pripovjedač: $name';
  }

  @override
  String get noNarrations => 'Još nema pripovijedanja';

  @override
  String get firstNarrationPrompt => 'Snimite prvu audio knjigu!';

  @override
  String get pendingNarrationsEmpty => 'Nema pripovijedanja na čekanju';

  @override
  String get approve => 'odobriti';

  @override
  String get nowPlaying => 'SADA SE IGRA';

  @override
  String get sleepTimer => 'Mjerač vremena za isključivanje';

  @override
  String minutesLabel(int minutes) {
    return '$minutes minuta';
  }

  @override
  String get endOfChapter => 'Kraj poglavlja';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Zaustavite nakon $minutes minuta';
  }

  @override
  String get newAudioChapter => 'Novo audio poglavlje';

  @override
  String get editAudioChapter => 'Uredi poglavlje';

  @override
  String get recordingStatusLabel => 'Snimanje...';

  @override
  String get recordingCompleteLabel => 'Snimanje dovršeno';

  @override
  String get rerecordLabel => 'Ponovno snimanje';

  @override
  String get readyToRecordLabel => 'Spremno za snimanje';

  @override
  String get startRecordingActionLabel => 'Dodirnite gumb za početak snimanja';

  @override
  String get storyFormat => 'Format priče';

  @override
  String get writtenStory => 'Pisana priča';

  @override
  String get writeText => 'Pišite kao tekst';

  @override
  String get audioStory => 'Audio priča';

  @override
  String get recordAudio => 'Snimi kao zvuk';

  @override
  String get audioStoryInfo =>
      'Svoju ćete priču snimiti kao audio zapis. Možete čitati svako poglavlje s mikrofonom.';

  @override
  String get effectRain => 'kiša';

  @override
  String get effectThunder => 'grmljavina';

  @override
  String get effectWind => 'Vjetar';

  @override
  String get effectFire => 'Vatra';

  @override
  String get effectOcean => 'Oceanski valovi';

  @override
  String get effectBirds => 'Ptice';

  @override
  String get effectFootsteps => 'Koraci';

  @override
  String get effectDoor => 'Otvaranje vrata';

  @override
  String get effectKnock => 'Kucanje na vrata';

  @override
  String get effectGlass => 'Razbijanje stakla';

  @override
  String get effectSuspense => 'neizvjesnost';

  @override
  String get effectRomantic => 'romantično';

  @override
  String get effectHappy => 'Sretan';

  @override
  String get effectSad => 'tužno';

  @override
  String get effectHorror => 'Horor';

  @override
  String get effectCrowd => 'Gužva';

  @override
  String get effectCity => 'Grad';

  @override
  String get effectForest => 'šuma';

  @override
  String get anonymousLabel => 'Anonimno';

  @override
  String get categoryNature => 'Priroda';

  @override
  String get categoryAction => 'Akcija';

  @override
  String get categoryMusic => 'Glazba';

  @override
  String get categoryAmbience => 'Ambijent';

  @override
  String get pleaseEnterChapterTitle => 'Unesite naslov poglavlja';

  @override
  String get pleaseRecordAudio => 'Molimo snimite zvuk';

  @override
  String get paragraph => 'stavak';

  @override
  String get noPendingNarrations => 'Nema pripovijedanja na čekanju';

  @override
  String effectsCount(int count) {
    return '$count učinci';
  }

  @override
  String get studioGain => 'dobitak';

  @override
  String get studioReverb => 'Reverb';

  @override
  String get studioNoiseReduction => 'Smanjenje buke';

  @override
  String get micSettings => 'Postavke mikrofona';

  @override
  String get waveform => 'Valni oblik';

  @override
  String get fromYourVoice => 'Iz tvog glasa';

  @override
  String get listenNow => 'Slušajte sada';

  @override
  String get minutes => 'minuta';

  @override
  String get effectPiano => 'glasovir';

  @override
  String get speed => 'Brzina';

  @override
  String get likeVerb => 'Sviđa mi se';

  @override
  String get studioRecording => 'Snimanje';

  @override
  String get studioPaused => 'Pauzirano';

  @override
  String get studioResume => 'Nastavi';

  @override
  String get studioStop => 'Stani';

  @override
  String get studioTrimStart => 'Trim Start';

  @override
  String get studioTrimEnd => 'Trim End';

  @override
  String get studioDeleteSegment => 'Izbriši segment';

  @override
  String get studioNoiseRemoval => 'Uklanjanje buke';

  @override
  String get studioAudioCleaning => 'Čišćenje zvuka';

  @override
  String get studioEffectsLibrary => 'Knjižnica efekata';

  @override
  String get authorNote => 'Bilješka autora';

  @override
  String get listenAuthorNote => 'Poslušajte bilješku autora';

  @override
  String get addToCollection => 'Dodaj u kolekciju';

  @override
  String get createCollection => 'Stvori zbirku';

  @override
  String get collectionName => 'Naziv zbirke';

  @override
  String get myCollections => 'Moje zbirke';

  @override
  String get readyToRecord => 'Spremno za snimanje';

  @override
  String get script => 'Skripta';

  @override
  String get autoScroll => 'Automatsko pomicanje';

  @override
  String get discardRecordingTitle => 'Odbaci snimanje';

  @override
  String get discardRecordingDesc => 'Odbaci opis snimanja';

  @override
  String get uploadSuccess => 'Prijenos je uspio';

  @override
  String uploadFailed(String error) {
    return 'Prijenos nije uspio';
  }

  @override
  String get narrationPublishedTitle => 'Pripovijedanje Objavljeno';

  @override
  String get narrationPublishedDesc => 'Pripovijedanje Objavljeno Opis';

  @override
  String get micPermissionRequired => 'Potrebno je dopuštenje za mikrofon';

  @override
  String get giftLabel => 'Poklon naljepnica';

  @override
  String get bookmark => 'Knjižna oznaka';

  @override
  String get bookmarkAdded => 'Knjižna oznaka dodana';

  @override
  String get bookmarkRemoved => 'Knjižna oznaka uklonjena';

  @override
  String get selectGift => 'Odaberite Poklon';

  @override
  String giftSent(String name) {
    return 'Poklon poslan na: $name';
  }

  @override
  String get premiumListening => 'Vrhunsko slušanje';

  @override
  String get noCollectionsYet => 'Još nema zbirki.';

  @override
  String get createFirstCollection => 'Napravite svoju prvu kolekciju!';

  @override
  String storiesCount(int count) {
    return '$count priče';
  }

  @override
  String get addedToCollection => 'Dodano u zbirku';

  @override
  String get removedFromCollection => 'Uklonjeno iz zbirke';

  @override
  String get reviewRecording => 'Pregledajte snimanje';

  @override
  String get rerecord => 'Ponovno snimanje';

  @override
  String get exitRecordingTitle => 'Izlaz iz snimanja';

  @override
  String get exitRecordingMessage => 'Izlaz iz snimanja poruke';

  @override
  String get effectAdded => 'Efekt dodan';

  @override
  String get cutRegions => 'Izrezane regije';

  @override
  String get recording => 'Snimanje';

  @override
  String get ready => 'spreman';

  @override
  String get voiceNote => 'Glasovna bilješka';

  @override
  String get ecoCancellation => 'Eko Otkazivanje';

  @override
  String get audioCompression => 'Audio kompresija';

  @override
  String get scriptReading => 'čitanje';

  @override
  String get scriptWriting => 'Pisanje';

  @override
  String get scriptWritingHint => 'Savjet za pisanje scenarija';

  @override
  String get enterScriptHint => 'Unesite savjet za skriptu';

  @override
  String get audioEditor => 'Audio Editor';

  @override
  String get trimAudio => 'Trim Audio';

  @override
  String get audioEffects => 'Audio efekti';

  @override
  String get fadeEffects => 'Efekti blijeđenja';

  @override
  String get backgroundMusic => 'Pozadinska glazba';

  @override
  String get noiseReduction => 'Smanjenje buke';

  @override
  String get bassBoost => 'Pojačanje basa';

  @override
  String get reverb => 'Reverb';

  @override
  String get duration => 'Trajanje';

  @override
  String get applyChanges => 'Primijeni promjene';

  @override
  String get bgMusicRain => 'kiša';

  @override
  String get bgMusicForest => 'šuma';

  @override
  String get bgMusicPiano => 'glasovir';

  @override
  String get bgMusicLofi => 'Lofi';

  @override
  String get bgMusicOcean => 'Ocean';

  @override
  String get bgMusicCafe => 'kafić';

  @override
  String get equalizer => 'Ekvilajzer';

  @override
  String get bass => 'Bas';

  @override
  String get treble => 'Visoki tonovi';

  @override
  String get reset => 'Resetiraj';

  @override
  String get addBookmark => 'Dodaj oznaku';

  @override
  String get bookmarks => 'Knjižne oznake';

  @override
  String get noBookmarks => 'Još nema oznaka.';

  @override
  String get downloadForOffline => 'Preuzmite izvan mreže';

  @override
  String get downloading => 'Preuzimanje...';

  @override
  String get deleteDownload => 'Izbriši preuzimanje';

  @override
  String get deleteDownloadConfirm => 'Brisanje preuzimanja Potvrda';

  @override
  String get shareAtTime => 'Dijeli na vrijeme';

  @override
  String get searchWord => 'Riječ za pretraživanje';

  @override
  String get chapterTitle => 'Naslov poglavlja';

  @override
  String get apply => 'primijeniti';

  @override
  String get maxDistance => 'Maksimalna udaljenost';

  @override
  String get defaultUserName => 'Korisnik';

  @override
  String get insufficientCoinsForSuperLike =>
      'Nedovoljno novčića za Urednikov izbor!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'Priča nije pronađena';

  @override
  String get continueListening => 'Nastavite sa slušanjem';

  @override
  String get continueReadingPrefix => 'Gdje ste otišli:';

  @override
  String get startListening => 'POČNI SLUŠATI';

  @override
  String get minutesAbbr => 'min';

  @override
  String get audioNote => 'Audio bilješka';

  @override
  String get commentAction => 'Komentirajte';

  @override
  String get commentNotificationTitle => 'Novi komentar na vašu priču! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username komentirao je citat: \"$username\"';
  }

  @override
  String get tokenError => 'Informacije o tokenu nisu dostupne.';

  @override
  String get socialLikeNotifTitle => 'Novi lajk';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name sviđa se tvoja objava: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'Novi odgovor';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name je odgovorio na vaš post: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Citirano';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name citirao je tvoj post: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'Ponovno objavljeno';

  @override
  String socialRepostNotifBody(String name) {
    return '$name ponovno je objavio vašu objavu.';
  }

  @override
  String get codexCoinRateTR => '1 Codex kovanica = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 Codexov novčić = 0,20';

  @override
  String codexCoinLabel(int amount) {
    return 'iznos CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Upravljanje i postavke';

  @override
  String get loginRequired => 'Molimo prijavite se';

  @override
  String get noDrafts => 'Nije pronađena nijedna skica.';

  @override
  String get defaultShareText => 'Citat iz Codexovih priča...';

  @override
  String get requiredField => 'Ovo polje je obavezno';

  @override
  String get passwordMismatch => 'Lozinke se ne podudaraju';

  @override
  String get other => 'ostalo';

  @override
  String get postUpdated => 'Post ažuriran!';

  @override
  String get commentDeleted => 'Komentar izbrisan!';

  @override
  String get editComment => 'Uredi komentar';

  @override
  String get commentUpdated => 'Komentar ažuriran!';

  @override
  String get userBlockedYou => 'Ovaj vas je korisnik blokirao';

  @override
  String get unblock => 'Odblokiraj';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'AKTIVAN';

  @override
  String get premiumFeatureNoAds => 'Iskustvo bez oglasa';

  @override
  String get premiumFeatureMonthlyCoins => '45 Codexovih novčića svaki mjesec';

  @override
  String get premiumFeatureBadge => 'Ekskluzivna premium značka';

  @override
  String premiumExpiryDate(String date) {
    return 'Ističe: $date';
  }

  @override
  String get purchaseButton => 'Kupnja';

  @override
  String get restorePurchases => 'Obnovi kupnje';

  @override
  String get coinPackageSubtitle => 'Codexov paket novčića';

  @override
  String get premiumActivated => 'Premium članstvo aktivirano! 🎉';

  @override
  String get giftReceivedTitle => 'Poklon primljen! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName vam je poslao $senderName novčića za \'$senderName\'!';
  }

  @override
  String get giftSentTitle => 'Poklon poslan ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Poslali ste $amount novčića autoru $amount.';
  }

  @override
  String get premiumActiveTitle => 'Premium aktivan! 🌟';

  @override
  String get premiumActiveBody =>
      'Vaše Codex Premium članstvo je uspješno aktivirano. Hvala!';

  @override
  String get coinsLoadedTitle => 'Učitani novčići 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Novčići dodani na vaš račun. Sretno čitanje!';
  }

  @override
  String get editorsChoiceDesc => 'Obavezna literatura, svakako pogledajte';

  @override
  String get channels => 'Kanali';

  @override
  String get createChannel => 'Stvori kanal';

  @override
  String get channelDesc => 'Opis';

  @override
  String get channelNameHint => 'Primjer: Književni klub';

  @override
  String get joinChannel => 'Pridružite se kanalu';

  @override
  String get channelMembers => 'članovi';

  @override
  String get noChannels => 'Još nema kanala. Stvorite jedan!';

  @override
  String get createChannelTitle => 'Stvori kanal';

  @override
  String get noPinnedMessages => 'Nema prikvačenih poruka.';

  @override
  String pinnedBy(String senderName) {
    return 'Prikvačio $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Usporeni način rada aktivan. Molimo pričekajte ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Prijenos medija...';

  @override
  String get shareImage => 'Dijeli sliku';

  @override
  String get shareVideo => 'Podijelite video';

  @override
  String get camera => 'Kamera';

  @override
  String get moderationSettings => 'Postavke moderiranja';

  @override
  String get slowMode => 'Spori način rada';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s vrijeme čekanja između poruka';
  }

  @override
  String get selectDuration => 'Odaberite trajanje';

  @override
  String userMutedFor(String duration) {
    return 'Korisnik isključen za $duration';
  }

  @override
  String get myProfile => 'Moj profil';

  @override
  String get promoteToAdmin => 'Promakni u administratora';

  @override
  String get demoteAdmin => 'Ukloni administratora';

  @override
  String get muteUser => 'Isključi zvuk';

  @override
  String get kick => 'Udarac';

  @override
  String get ban => 'zabrana';

  @override
  String get unpinMessage => 'Otkvači poruku';

  @override
  String get pinMessage => 'Pin Poruka';

  @override
  String welcomeToRoom(String roomName) {
    return 'Dobrodošli u # $roomName sobu!';
  }

  @override
  String get startConversation => 'Započni razgovor.';

  @override
  String get typeToSearch => 'Upišite za pretraživanje';

  @override
  String noResultsFor(String query) {
    return 'Nema rezultata za \"$query\"';
  }

  @override
  String get changePassword => 'Promjena lozinke';

  @override
  String get oldPassword => 'Stara lozinka';

  @override
  String get newPassword => 'Nova lozinka';

  @override
  String get passwordRequired => 'Potrebna lozinka';

  @override
  String get incorrectPassword => 'Netočna lozinka';

  @override
  String get passwordUpdated => 'Lozinka je uspješno ažurirana';

  @override
  String enterRoomPassword(String roomName) {
    return 'Unesite lozinku za #$roomName';
  }

  @override
  String get textChannels => 'TEKST KANALI';

  @override
  String get createTextChannel => 'Stvorite tekstualni kanal';

  @override
  String get textChannel => 'Tekstualni kanal';

  @override
  String get lockedChannel => 'Zaključani kanal (šifrirano)';

  @override
  String get editChannel => 'Uredi kanal';

  @override
  String get channelDescription => 'Opis kanala';

  @override
  String get members => 'ČLANOVI';

  @override
  String get online => 'ONLINE';

  @override
  String get offline => 'Izvan mreže';

  @override
  String get owner => 'Vlasnik';

  @override
  String get admin => 'Administrator';

  @override
  String slowModeDesc(int seconds) {
    return 'Članovi mogu poslati poruku svakih $seconds sekundi.';
  }

  @override
  String get channelCreated => 'Kanal je uspješno kreiran';

  @override
  String get channelDeleted => 'Kanal izbrisan';

  @override
  String get deleteChannelConfirm =>
      'Jeste li sigurni da želite izbrisati ovaj kanal? Ne može se poništiti.';

  @override
  String get leaveChannelConfirm =>
      'Jeste li sigurni da želite napustiti ovaj kanal?';

  @override
  String get messagePinned => 'Poruka prikvačena';

  @override
  String get messageUnpinned => 'Poruka je otkvačena';

  @override
  String get searchChannels => 'Pretraživanje kanala';

  @override
  String get searchMembers => 'Traži članove';

  @override
  String get noMembers => 'Nema pronađenih članova';

  @override
  String get gallery => 'Galerija';

  @override
  String get copyText => 'Kopiraj tekst';

  @override
  String get readingListCreated => 'Popis za čitanje izrađen';

  @override
  String get readingListDeleted => 'Popis za čitanje izbrisan';

  @override
  String get addToReadingList => 'Dodaj na popis za čitanje';

  @override
  String get createReadingList => 'Napravite popis za čitanje';

  @override
  String get publicList => 'Javno';

  @override
  String get privateList => 'Privatni popis';

  @override
  String get emptyReadingList => 'Ovaj popis za čitanje je prazan';

  @override
  String get join => 'Pridruži se';

  @override
  String get required => 'Obavezno';

  @override
  String get closeSearch => 'Zatvori pretragu';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Pogledajte popis za čitanje \'$listName\' koji sam napravio na Codexu! Sadrži $listName sjajnih priča.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Moj Codexov popis za čitanje: $listName';
  }

  @override
  String get noReadingListsCreated => 'Još niste izradili nijedan popis.';

  @override
  String get noPublicReadingLists => 'Nema javnih popisa za ovog korisnika.';

  @override
  String get untitledCollection => 'Zbirka bez naslova';

  @override
  String get shareList => 'Dijeli popis';

  @override
  String get addMembers => 'Dodajte članove';

  @override
  String get broadcastChannel => 'Kanal emitiranja';

  @override
  String get broadcastRoom => 'Soba za emitiranje';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Samo administratori mogu objavljivati u ovoj sobi.';

  @override
  String get roomCapacity => 'Kapacitet sobe';

  @override
  String get unlimited => 'Neograničeno';

  @override
  String usersCount(int count) {
    return '$count Korisnici';
  }

  @override
  String get roomFull => 'Soba puna';

  @override
  String get joinRoom => 'Pridružite se sobi';

  @override
  String chapterAge(String age) {
    return 'Poglavlje $age';
  }

  @override
  String get synopsis => 'Sinopsis';

  @override
  String get nextBook => 'Sljedeća knjiga';

  @override
  String get currentlyReading => 'Trenutno čitam';

  @override
  String get editorsChoiceAction => 'Izbor urednika';

  @override
  String matchScore(int score) {
    return '%$score Podudaranje';
  }

  @override
  String get nearby => 'U blizini';

  @override
  String get editMatchProfile => 'Uredi profil utakmice';

  @override
  String get photosMax5 => 'Fotografije (maks. 6)';

  @override
  String get booksReadCount => 'Pročitane knjige';

  @override
  String get favoriteBook => 'Omiljena knjiga';

  @override
  String get top10Books => 'Omiljene knjige';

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
  String get publishedANewStory => 'objavio novu priču';

  @override
  String get publishedANewChapter => 'objavio novo poglavlje';

  @override
  String get codexChatTitle => 'Razgovarajte s Codexom';

  @override
  String get codexChatSubtitle => 'Razgovarajte s likovima';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Priprema Codexa...';

  @override
  String get codexActivate => 'Aktivirajte Codex';

  @override
  String get codexLoadingInfo =>
      'Preuzimanje Codex motora (~2,5 GB). Ovo je jednokratni postupak za potpuno izvanmrežno korištenje.';

  @override
  String get codexFirstTimeInfo =>
      'Da bih razgovarao s ovim likom, moram preuzeti Codexov mehanizam na tvoj telefon (~2,5 GB). Nakon preuzimanja radi 100% izvan mreže.';

  @override
  String get stopDownload => 'Zaustavi preuzimanje';

  @override
  String get codexOfflineSupport => 'Nije potreban internet nakon preuzimanja';

  @override
  String get poweredByCodex => 'Pokreće Codex';

  @override
  String get aboutCodex => 'O Codexu';

  @override
  String get codexDescription =>
      'Codex je vlasnička AI mašina razvijena posebno za Codex Story. Sva se obrada odvija izravno na vašem uređaju.';

  @override
  String get codexLabelEngine => '🚀 Motor';

  @override
  String get codexLabelPrivacy => '🔒 Privatnost';

  @override
  String get codexLabelInternet => '🌐 Internet';

  @override
  String get codexLabelChat => '💬 Razgovarajte';

  @override
  String get codexStatusUnlimitedChat => 'Neograničeno slanje poruka';

  @override
  String get codexStatusPrivacyInfo => 'Podaci nikada ne napuštaju uređaj';

  @override
  String get codexStatusNoInternet => 'Nije potrebno (potpuno izvan mreže)';

  @override
  String get codexStatusCheckingDevice => 'Provjera uređaja...';

  @override
  String get codexStatusCheckingModel => 'Provjera datoteke modela...';

  @override
  String get codexStatusLoadingContext =>
      'Učitavanje poglavlja i konteksta likova...';

  @override
  String get codexStatusStartingSession => 'Pokretanje sesije karaktera...';

  @override
  String get codexToChatWith => 'razgovarati s';

  @override
  String codexChatHint(String characterName) {
    return 'Razgovarajte s $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'Datoteka modela nije pronađena. Prvo preuzmite.';

  @override
  String get storyWorldTitle => 'Svijet priča';

  @override
  String get charactersTab => 'Likovi';

  @override
  String get glossaryTab => 'Pojmovnik';

  @override
  String get timelineTab => 'Vremenska crta';

  @override
  String get factionsTab => 'Frakcije';

  @override
  String get worldMapTab => 'Karta svijeta';

  @override
  String get relationMapTab => 'Karta odnosa';

  @override
  String get factionName => 'Naziv frakcije';

  @override
  String get factionMotto => 'Moto';

  @override
  String get factionMottoHint => 'Primjer: Jedinstvo je snaga...';

  @override
  String get factionDescription => 'Opis';

  @override
  String get factionColor => 'Boja';

  @override
  String get factionMembers => 'članovi';

  @override
  String get addFaction => 'Dodaj frakciju';

  @override
  String get editFaction => 'Uredi frakciju';

  @override
  String get noFactionsYet => 'Još nisu dodane frakcije.';

  @override
  String get selectMembers => 'Odaberite Članovi';

  @override
  String memberCount(int count) {
    return '$count Članovi';
  }

  @override
  String get addRelation => 'Dodajte relaciju';

  @override
  String get editRelation => 'Uredi relaciju';

  @override
  String get relationType => 'Vrsta';

  @override
  String get relationRomantic => '❤️ Romantično';

  @override
  String get relationEnemy => '⚔️ Neprijatelj';

  @override
  String get relationFamily => '👨‍👩‍👧 Obitelj';

  @override
  String get relationAlly => '🤝 Saveznik';

  @override
  String get relationRival => '🔥 Rival';

  @override
  String get relationMentor => '🎓 Mentor';

  @override
  String get relationBetrayal => '💔 Izdaja';

  @override
  String get relationServant => '🛡️ Sluga';

  @override
  String get relationPolitical => '🏛️ Politički';

  @override
  String get relationMysterious => '❓ Tajanstveno';

  @override
  String get relationDescription => 'Opis';

  @override
  String get relationStrength => 'Snaga odnosa';

  @override
  String get relationDirection => 'Smjer';

  @override
  String get oneWay => 'Jedan način';

  @override
  String get twoWay => 'Dva smjera';

  @override
  String get showAll => 'sve';

  @override
  String get connections => 'veze';

  @override
  String get noRelationsYet => 'Još nisu dodani odnosi znakova.';

  @override
  String get selectCharacter => 'Odaberite lik';

  @override
  String get fromCharacter => 'Od';

  @override
  String get toCharacter => 'Za';

  @override
  String get characterStatus => 'Status';

  @override
  String get statusAlive => 'živa';

  @override
  String get statusDead => 'mrtav';

  @override
  String get statusMissing => 'Nedostaje';

  @override
  String get statusUnknown => 'Nepoznato';

  @override
  String get firstAppearance => 'Prvo pojavljivanje';

  @override
  String get firstAppearanceHint => 'Primjer: Poglavlje 3';

  @override
  String get personalityTraits => 'Crte osobnosti';

  @override
  String get addTrait => 'Dodaj osobinu';

  @override
  String get traitName => 'Ime osobine';

  @override
  String get traitNameHint => 'Primjer: Hrabrost';

  @override
  String get traitValue => 'Vrijednost (1-10)';

  @override
  String get characterGallery => 'Galerija likova';

  @override
  String get addImage => 'Dodaj sliku';

  @override
  String get characterProfile => 'Profil karaktera';

  @override
  String get worldMap => 'Karta svijeta';

  @override
  String get uploadMap => 'Prenesi kartu';

  @override
  String get addPin => 'Dodaj Pin';

  @override
  String get editPin => 'Uredi PIN';

  @override
  String get pinTitle => 'Naziv lokacije';

  @override
  String get pinDescription => 'Opis lokacije';

  @override
  String get noPinsYet => 'Još nema dodanih pribadača.';

  @override
  String get noMapYet => 'Još nije učitana karta svijeta.';

  @override
  String get tapToAddPin => 'Dodirnite kartu za dodavanje pribadače';

  @override
  String get authorControls => 'Autorske kontrole';

  @override
  String get visibilitySettings => 'Postavke vidljivosti';

  @override
  String get hideItem => 'Sakrij se';

  @override
  String get showItem => 'pokazati';

  @override
  String get spoilerProtection => 'Zaštita spojlera';

  @override
  String get visibleAfterChapter => 'Vidljivo nakon poglavlja';

  @override
  String get worldStats => 'Svjetska statistika';

  @override
  String get hiddenItems => 'Skriveni predmeti';

  @override
  String get visibleItems => 'Vidljive stavke';

  @override
  String get exploreWorld => 'Istražite svijet';

  @override
  String get worldBuilding => 'Izgradnja svijeta';

  @override
  String get noContentYet => 'Još nema dodanog sadržaja.';

  @override
  String get writeToCreateStory => 'Pišite da biste stvorili priču';

  @override
  String get recordToCreateStory => 'Snimite za stvaranje priče';

  @override
  String get voiceNoteManagementDesc =>
      'Uz vašu je priču priložena glasovna bilješka. Što biste htjeli raditi?';

  @override
  String get draftAutoLoaded => 'Skica se automatski učitava';

  @override
  String get draftFound => 'Skica pronađena';

  @override
  String get draftRestoreQuestion =>
      'Imate nespremljenu skicu. Želite li ga učitati?';

  @override
  String get noDelete => 'Ne, Izbriši';

  @override
  String get yesLoad => 'Da, Load';

  @override
  String get selectHint => 'Odaberite...';

  @override
  String get currentMembers => 'Trenutačni članovi';

  @override
  String get charactersCount => 'brojanje znakova';

  @override
  String get wordCountLabel => 'brojati Riječi';

  @override
  String get overview => 'Pregled';

  @override
  String get analytics => 'Analitika';

  @override
  String get quickLook => 'Brzi pogled';

  @override
  String get likesNoun => 'sviđanja';

  @override
  String get commentsNoun => 'Komentari';

  @override
  String get libraryNoun => 'Knjižnica';

  @override
  String get authorNoteTab => 'Bilješka autora';

  @override
  String get storyTip => 'Savjet za priču';

  @override
  String get dashboardAuthorNoteDesc =>
      'Provjerite je li vaša naslovna slika visoke kvalitete. Čitatelji klikaju na atraktivne naslovnice 40% više.';

  @override
  String get formatInteractive => 'Interaktivna priča';

  @override
  String get formatStandard => 'Standardno';

  @override
  String get interactiveStoryDesc =>
      'Stvorite interaktivnu fikciju s razgranatim stazama i različitim završecima na temelju izbora čitatelja.';

  @override
  String get standardStoryDesc =>
      'Tradicionalno linearno iskustvo čitanja napisano poglavlje po poglavlje.';

  @override
  String get nodes => 'Čvorovi';

  @override
  String get roadmap => 'Putokaz';

  @override
  String get howToWriteInteractive => 'Kako napisati interaktivnu priču?';

  @override
  String get howToWriteStep1Title => 'Stvorite početni čvor';

  @override
  String get howToWriteStep1Desc =>
      'Prvi čvor koji dodate postaje ulazna točka priče.';

  @override
  String get howToWriteStep2Title => 'Napišite tekst priče';

  @override
  String get howToWriteStep2Desc =>
      'Napišite odlomke koje će čitatelj vidjeti unutar čvora.';

  @override
  String get howToWriteStep3Title => 'Dodaj opcije odluke';

  @override
  String get howToWriteStep3Desc =>
      'Dodajte gumbe poput \'Idi lijevo\', \'Idi desno\' za čitač.';

  @override
  String get howToWriteStep4Title => 'Povežite čvorove zajedno';

  @override
  String get howToWriteStep4Desc =>
      'Odaberite do kojeg čvora svaka odluka vodi.';

  @override
  String get howToWriteStep5Title => 'Postavite krajnje točke';

  @override
  String get howToWriteStep5Desc =>
      'Označite čvorove na kojima priča završava kao \'Krajnju točku\'.';

  @override
  String get gotItClose => 'Shvaćam, zatvori';

  @override
  String get totalNodes => 'Ukupni čvorovi';

  @override
  String get endPoints => 'Krajnje točke';

  @override
  String get noChoiceNodes => 'Bez izbora';

  @override
  String get unlinkedOptions => 'Nepovezano';

  @override
  String get fullyLinked => 'Potpuno povezan';

  @override
  String get missingLink => 'Veza koja nedostaje';

  @override
  String get noOptions => 'Nema opcija';

  @override
  String get endNode => 'Krajnji čvor';

  @override
  String get unlinked => 'Nepovezano';

  @override
  String get notSet => 'Nije postavljeno';

  @override
  String nodeOptions(int count) {
    return 'Opcije: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Jeste li sigurni da želite izbrisati ovaj čvor i njegove povezane opcije?';

  @override
  String get treeStartNode => 'Pokreni čvor';

  @override
  String get treeNormalNode => 'Redoviti čvor';

  @override
  String get treeEndNode => 'Krajnji čvor';

  @override
  String get treeWarning => 'Nedostaje/pogreška';

  @override
  String routeTo(String target) {
    return 'Cilj: $target';
  }

  @override
  String get nodeEditor => 'Uređivač čvorova';

  @override
  String get addNode => 'Dodaj novi čvor';

  @override
  String get editNode => 'Uredi čvor';

  @override
  String get nodeTitle => 'Naslov čvora';

  @override
  String get nodeContent => 'Sadržaj priče';

  @override
  String get nodeTitleHint => 'Primjer: Mračna šuma';

  @override
  String get nodeContentHint =>
      'Što se događa u ovom dijelu priče? Opišite scenu...';

  @override
  String get nodeIsEnd => 'Je li ovo KRAJNJA točka?';

  @override
  String get nodeIsEndDesc =>
      'Ako je odabrano, nema mogućnosti i priča završava ovdje.';

  @override
  String get options => 'Mogućnosti';

  @override
  String get addOption => 'Dodaj opciju';

  @override
  String get optionTextHint => 'Primjer: Idi dublje u šumu';

  @override
  String get targetNodeNotSet => 'Ciljni čvor nije postavljen';

  @override
  String targetNodeSet(String target) {
    return 'Cilj: $target';
  }

  @override
  String get selectTargetNode => 'Odaberite ciljni čvor';

  @override
  String get nodeStartStart => 'Počni ispočetka';

  @override
  String nodeTransitions(int count) {
    return 'Korak $count';
  }

  @override
  String get decisionRequired => 'Potrebna odluka:';

  @override
  String get noOptionForReader => 'Ovdje nema dodanih opcija za čitatelja.';

  @override
  String get optionNotLinked =>
      'Ova opcija još nije povezana ni s jednim čvorom!';

  @override
  String get storyEnd => 'KRAJ';

  @override
  String storyEndSteps(int count) {
    return 'Došli ste do ovog kraja u $count koraka!';
  }

  @override
  String get storyEndChoices => 'Vaši izbori su vas doveli do ovog kraja.';

  @override
  String get playAgainDiff => 'Igrajte ponovno s različitim izborima';

  @override
  String get badgeInteractive => 'INTERAKTIVNO';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'ZVUČNA KNJIGA';

  @override
  String get likeLoginRequired => 'Morate se prijaviti da biste lajkali.';

  @override
  String get giftLoginRequired => 'Morate se prijaviti da biste poslali dar.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Kovanice poslane autoru! Hvala 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Slanje dara nije uspjelo: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Došlo je do pogreške: $error';
  }

  @override
  String get targetNodeNotFound => 'Ciljni čvor nije pronađen.';

  @override
  String get noDataFound => 'Nema pronađenih podataka.';

  @override
  String get goBack => 'Idi natrag';

  @override
  String welcomeUser(String name) {
    return 'Dobro došli, $name';
  }

  @override
  String get writeJourneyReady =>
      'Što danas možete učiniti na svom autorskom putu?';

  @override
  String get coAuthors => 'Koautori';

  @override
  String get addCoAuthor => 'Dodaj';

  @override
  String get noCoAuthorsYet => 'Još nema koautora.';

  @override
  String get searchUserHint => 'Traži s korisničkim imenom...';

  @override
  String get coAuthorInviteTitle => 'Poziv za koautora';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName vas je dodao kao koautora priče \'$senderName\'!';
  }

  @override
  String get unnamedStory => 'Neimenovana priča';

  @override
  String get anonymousWriter => 'spisateljica';

  @override
  String currentlyEditing(String name) {
    return 'Trenutno se uređuje: $name';
  }

  @override
  String get unnamedCoAuthor => 'Koautor';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Preporučujemo da ostavite barem 3 slobodna poglavlja za Codex Originals. Ako čitatelji uživaju u prvim poglavljima, poželjet će kupiti ostatak priče.';

  @override
  String get swipeUpForNextCody =>
      'Prijeđite prstom prema gore za sljedeći Cody\'s';

  @override
  String get featuresSection => 'OSOBINE';

  @override
  String get codexWrapped => 'Kodeks zamotan';

  @override
  String get codexWrappedDesc => 'Vaš godišnji sažetak čitanja';

  @override
  String get readingChallenges => 'Izazovi čitanja';

  @override
  String get readingChallengesDesc => 'Postavite svoje ciljeve čitanja';

  @override
  String get writingStreak => 'Writing Streak';

  @override
  String get writingStreakDesc => 'Pratite svoju dnevnu naviku pisanja';

  @override
  String get bookClubs => 'Književni klubovi';

  @override
  String get bookClubsDesc => 'Čitajte i razgovarajte zajedno';

  @override
  String get writingMarathon => 'Maraton pisanja';

  @override
  String get writingMarathonDesc => 'Događaji u stilu NaNoWriMo';

  @override
  String get wrappedLoading => 'Rezimiranje vaše godine...';

  @override
  String get wrappedNoData => 'Još nema dovoljno podataka';

  @override
  String get wrappedNoDataDesc =>
      'Nastavite čitati i pisati kako biste otključali svoj Codex Wrapped!';

  @override
  String get wrappedSwipe => 'Prijeđite prstom';

  @override
  String wrappedYourYear(int year) {
    return '$year je bila vaša godina!';
  }

  @override
  String get wrappedStoriesRead => 'priče pročitane';

  @override
  String get wrappedTopGenre => 'Najbolji žanr';

  @override
  String get wrappedTopGenreDesc => 'Žanr koji vam je ukrao srce';

  @override
  String get wrappedReadingTime => 'Ukupno vrijeme čitanja';

  @override
  String get wrappedReadingTimeDesc => 'sati provedeni roneći u priče';

  @override
  String get wrappedWordsRead => 'Maraton riječi';

  @override
  String get wrappedWordsReadDesc => 'pročitane riječi';

  @override
  String get wrappedWriterSoul => 'Duša spisateljice';

  @override
  String get wrappedWriterSoulDesc => 'riječi napisane';

  @override
  String wrappedPercentile(int percentile) {
    return 'Nalazite se u prvih $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Među čitateljima Codexa';

  @override
  String get wrappedLongestStreak => 'Najduži niz';

  @override
  String get wrappedLongestStreakDesc => 'uzastopnih dana pisanja — sjajno!';

  @override
  String get quizTitle => 'Koji ste lik?';

  @override
  String get quizDesc => 'Riješi kviz osobnosti!';

  @override
  String get quizYouAre => 'ti si...';

  @override
  String quizShareText(String name) {
    return 'Imam $name! koji si ti lik #Kodeks';
  }

  @override
  String get quizChatBtn => 'Razgovarajte';

  @override
  String get quoteStudioTitle => 'Kartica s citatom';

  @override
  String get quoteStudioShareBtn => 'Podijelite';

  @override
  String get quoteCardTitle => 'Kartica s citatom';

  @override
  String get quoteShare => 'Podijelite';

  @override
  String get challengesTitle => 'Izazovi čitanja';

  @override
  String get challengesEmpty => 'Još nema postavljenih ciljeva';

  @override
  String get challengesEmptyDesc =>
      'Postavite ciljeve čitanja kako biste povećali svoju motivaciju!';

  @override
  String get challengesAddGoal => 'Dodaj cilj';

  @override
  String get challengesPickGoal => 'Odaberite cilj';

  @override
  String get challengesSetTarget => 'Postavite svoj cilj';

  @override
  String challengesGoalSet(int target) {
    return 'Postavljeni cilj: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Cilj čitanja';
  }

  @override
  String get challengeGenreExplorer => 'Istraživač žanra';

  @override
  String get challengeNewAuthors => 'Novo otkriće autora';

  @override
  String get challengeReadingMarathon => 'Maraton čitanja';

  @override
  String get challengeChapterHunter => 'Poglavlje Hunter';

  @override
  String get streakTitle => 'Writing Streak';

  @override
  String get streakDaysInRow => 'dana zaredom';

  @override
  String streakLongest(int days) {
    return 'Najdulje: $days dana';
  }

  @override
  String get streakCalendar => 'Kalendar za pisanje';

  @override
  String get streakDailyGoal => 'Dnevni cilj';

  @override
  String get streakRecordStreak => 'Rekordni niz';

  @override
  String get streakFreezing => 'Streak se smrzava!';

  @override
  String get streakFreezingDesc =>
      'Nisi pisao danas. Spasite svoj niz za 10 novčića!';

  @override
  String get streakRescue => 'spašavanje';

  @override
  String get streakRescued => 'Streak spašen! 🔥';

  @override
  String get streakNotEnoughCoins => 'Nema dovoljno novčića';

  @override
  String get streakLessLabel => 'Manje';

  @override
  String get streakMoreLabel => 'Više';

  @override
  String get streakWords => 'Riječi';

  @override
  String get bookClubTitle => 'Književni klubovi';

  @override
  String get bookClubDiscover => 'Otkrij';

  @override
  String get bookClubMine => 'Moji klubovi';

  @override
  String get bookClubCreate => 'Stvorite klub';

  @override
  String get bookClubJoin => 'Pridruži se';

  @override
  String get bookClubJoined => 'Pridružio se klubu! 🎉';

  @override
  String get bookClubCreated => 'Klub stvoren! 🎉';

  @override
  String get bookClubNoClubs => 'Još nema klubova. Stvorite prvi!';

  @override
  String get bookClubNoJoined => 'Još se nisi pridružio nijednom klubu';

  @override
  String get bookClubName => 'Naziv kluba';

  @override
  String get bookClubDescription => 'Opis';

  @override
  String get bookClubStoryId => 'ID priče (nije obavezno)';

  @override
  String bookClubMembers(int count) {
    return '$count članova';
  }

  @override
  String get liveReadingTitle => 'Čitanje uživo';

  @override
  String get liveLabel => 'UŽIVO';

  @override
  String get liveListeners => 'slušatelja';

  @override
  String get liveYouAreReading => 'Vi čitate';

  @override
  String get liveYouAreListening => 'Slušanje';

  @override
  String get liveReading => 'Vi čitate';

  @override
  String get liveListening => 'Slušanje';

  @override
  String get liveWriteMsg => 'Napiši poruku...';

  @override
  String get liveChatHint => 'Upišite poruku...';

  @override
  String get liveSessionEnded => 'Sesija je završila';

  @override
  String get betaReaderTitle => 'Odaberite beta čitače';

  @override
  String get betaReaderInfo =>
      'Odabrani čitatelji mogu čitati i komentirati poglavlje prije nego što bude objavljeno. Možete odabrati do 5 osoba.';

  @override
  String betaReaderSend(int count) {
    return 'Pošalji ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Poslano beta čitateljima $count! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Nije pronađen nijedan sljedbenik';

  @override
  String get betaInviteTitle => '📝 Poziv za beta čitanje';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Pozvani ste da pročitate \"$storyTitle\" — $storyTitle prije nego što bude objavljen!';
  }

  @override
  String get marathonTitle => 'Maraton pisanja';

  @override
  String get marathonStyle => 'NaNoWriMo stil';

  @override
  String get marathonActiveEvents => 'Aktivni događaji';

  @override
  String get marathonLeaderboard => '🏆 Leaderboard';

  @override
  String get marathonNoEvents => 'Trenutačno nema aktivnih događaja';

  @override
  String get marathonComingSoon => 'Veliki maraton počinje u studenom!';

  @override
  String get marathonJoin => 'Pridruži se';

  @override
  String marathonTargetWords(int target) {
    return 'Cilj: $target riječi';
  }

  @override
  String get marathonJoined => 'Pridružili ste se maratonu! ✍️';

  @override
  String get marathonWords => 'riječi';

  @override
  String marathonTarget(int count) {
    return 'Cilj: $count riječi';
  }

  @override
  String marathonWordCount(int count) {
    return '$count riječi';
  }

  @override
  String get giftChapterTitle => '🎁 Poklon epizode!';

  @override
  String get giftChapterPrice => 'Za 5 novčića';

  @override
  String get giftSearchUser => 'Traži korisnika...';

  @override
  String get giftSendBtn => 'Pošalji 🎁';

  @override
  String get giftNotEnoughCoins => 'Nema dovoljno novčića';

  @override
  String get giftAlreadyOwned => 'Ovaj korisnik već posjeduje ovo poglavlje';

  @override
  String get giftNotifTitle => '🎁 Poklon poglavlja!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender vam je poklonio poglavlje \"$sender\"!';
  }

  @override
  String get audioComments => 'Audio komentari';

  @override
  String get audioCommentsRecord => 'Zapis';

  @override
  String get audioCommentsStop => 'Stani';

  @override
  String get audioCommentsEmpty => 'Još nema audio komentara. Budite prvi! 🎙️';

  @override
  String get audioCommentAdded => 'Audio komentar dodan!';

  @override
  String get spoilerLabel => '⚠️ Spoiler — dodirnite za otkrivanje';

  @override
  String purchaseBuyAll(int price) {
    return 'Kupi sve ($price novčića)';
  }

  @override
  String get purchaseBuyAllDesc => 'Otključaj sva poglavlja odjednom';

  @override
  String get purchaseBuyAllTitle => 'Kupite sva poglavlja';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Otključati sva poglavlja za $price novčiće? (20% popusta!)';
  }

  @override
  String get purchaseBuyBtn => 'KUPITE';

  @override
  String get purchaseSuccess => 'Sva su poglavlja otključana! 🎉';

  @override
  String get pdfExportTitle => 'Preuzmite kao PDF';

  @override
  String get pdfExportDesc => 'Pročitajte priču izvan mreže';

  @override
  String get pdfGenerating => 'Generiranje PDF-a...';

  @override
  String get pdfGenerateError => 'Nije moguće generirati PDF';

  @override
  String get voiceMappingTitle => 'Glasovno mapiranje';

  @override
  String get voiceMappingSave => 'spremiti';

  @override
  String get voiceMappingInfo =>
      'Odaberite drugačiji glas za svaki znak. Tijekom TTS čitanja, dijalozi će se čitati mapiranim glasom.';

  @override
  String get voiceMappingSaved => 'Glasovne mape su spremljene! 🎙️';

  @override
  String get voiceMappingNarrator => 'Pripovjedač';

  @override
  String get fanficLabel => 'Fan Fiction';

  @override
  String get fanficOriginalStory => 'Izvorna priča';

  @override
  String get fanficBadge => 'FAN FICTION';

  @override
  String get fanficCreateLabel => 'Je li ovo fantazija?';

  @override
  String get fanficSelectOriginal => 'Odaberite izvornu priču';

  @override
  String get storyViews => 'Pogledi';

  @override
  String get storyLikes => 'sviđanja';

  @override
  String get storyStatus => 'Status';

  @override
  String get storyCompleted => 'Završeno';

  @override
  String get storyOngoing => 'U tijeku';

  @override
  String get storyCopyright => 'Autorska prava';

  @override
  String get storyAllRightsReserved => 'Sva prava pridržana';

  @override
  String get storyTargetAudience => 'Ciljna publika';

  @override
  String get storyGeneral => 'generalno';

  @override
  String storyChapter(int num) {
    return 'Poglavlje $num';
  }

  @override
  String get settingsLibrary => 'Knjižnica';

  @override
  String get editorPicksManagement => 'Upravljanje izborom urednika';

  @override
  String get editorPicksAddList => 'Dodaj popis';

  @override
  String get editorPicksCreateNew => 'Stvori novo';

  @override
  String get editorPicksShowOnHome => 'Prikaži na početnoj stranici';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Kad je ova značajka isključena, odabiri se neće pojaviti na početnoj stranici.';

  @override
  String get editorPicksNoneYet => 'Još nema odabira urednika';

  @override
  String get editorPicksGetStarted =>
      'Započnite s \"Dodaj popis\" ili \"Izradi novi\"';

  @override
  String get editorPicksUntitled => 'Bez naslova';

  @override
  String get editorPicksUnknown => 'Nepoznato';

  @override
  String editorPicksStoryCount(int count) {
    return '$count priče';
  }

  @override
  String get editorPicksDeactivate => 'Deaktiviraj';

  @override
  String get editorPicksActivate => 'Aktiviraj';

  @override
  String get editorPicksChangePriority => 'Promjena prioriteta';

  @override
  String get editorPicksEdit => 'Uredi';

  @override
  String get editorPicksDeleteLabel => 'Izbriši';

  @override
  String get editorPicksPriorityHint => 'Prioritet (viši = najviši)';

  @override
  String get editorPicksCancel => 'OTKAZI';

  @override
  String get editorPicksSave => 'SAVE';

  @override
  String get editorPicksDeleteTitle => 'Izbriši odabir';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" bit će izbrisan. Jeste li sigurni?';
  }

  @override
  String get editorPicksDeleteButton => 'IZBRIŠI';

  @override
  String get editorPicksImportPublicLists => 'Uvezi javne popise';

  @override
  String get editorPicksNoPublicLists =>
      'Nisu pronađeni javni popisi za čitanje';

  @override
  String get editorPicksUnnamed => 'Neimenovano';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator priče';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" dodan u odabir urednika!';
  }

  @override
  String get editorPicksDefaultCurator => 'Urednici Codexa';

  @override
  String get editorPicksNewPickTitle => 'Novi izbor urednika';

  @override
  String get editorPicksTitleLabel => 'Naslov';

  @override
  String get editorPicksTitleHint => 'Za kišne dane...';

  @override
  String get editorPicksCuratorLabel => 'Ime urednika';

  @override
  String get editorPicksCoverUrlLabel => 'naslovni URL (neobavezno)';

  @override
  String get editorPicksTagsLabel => 'Oznake (odvojene zarezom)';

  @override
  String get editorPicksTagsHint => 'romantika, avantura';

  @override
  String get editorPicksCreateButton => 'STVARATI';

  @override
  String get editorPicksCreatedSuccess => 'Stvoren novi izbor!';

  @override
  String get editorPicksEditTitle => 'Uredi odabir';

  @override
  String get editorPicksCoverUrlShort => 'URL naslovnice';

  @override
  String get editorPicksTagsShortLabel => 'Oznake (zarez)';

  @override
  String get editorPicksUpdateButton => 'AŽURIRAJ';

  @override
  String get editorPicksSectionTitle => 'Odabir urednika';

  @override
  String get storyDnaTitle => 'Vaš DNK priče';

  @override
  String get storyDnaSubtitle => 'Vaše navike čitanja';

  @override
  String get writerStories => 'Priče';

  @override
  String get writerReads => 'čita';

  @override
  String get writerFollowers => 'Sljedbenici';

  @override
  String get searchInStories => 'Traži u pričama...';

  @override
  String get collaboratorsTab => 'Suradnici';

  @override
  String get quickActions => 'Brze radnje';

  @override
  String get previewAction => 'Pregled';

  @override
  String get finishAction => 'završiti';

  @override
  String get continueAction => 'nastavi';

  @override
  String get mapTab => 'Karta';

  @override
  String get relationsTab => 'Odnosi';

  @override
  String get detailedAnalysis => 'Detaljna analiza';

  @override
  String get analyticsSubtitle => 'Otkrijte izvedbu svoje priče i publiku.';

  @override
  String get editMetadata => 'Uredi metapodatke';

  @override
  String get markAsCompleted => 'Označi kao dovršeno';

  @override
  String get markAsOngoing => 'Označi kao U tijeku';

  @override
  String get dangerZone => 'Opasna zona';

  @override
  String get deleteStoryPermanently => 'Trajno izbriši priču';

  @override
  String get globalRanking => 'GLOBALNI POREDAK';

  @override
  String get newAudioChapterTitle => 'Novo audio poglavlje';

  @override
  String get untitledStory => 'Bez naslova';

  @override
  String get anAuthor => 'Autor';

  @override
  String get tapToContinue => 'Dodirnite za nastavak';

  @override
  String get deleteDraft => 'Izbriši skicu';

  @override
  String get deleteDraftConfirm =>
      'Jeste li sigurni da želite trajno izbrisati ovu skicu?';

  @override
  String get deleteAction => 'Izbriši';

  @override
  String get analysisTab => 'Analiza';

  @override
  String get notEnoughChaptersForAnalysis =>
      'Nema dovoljno poglavlja za analizu.';

  @override
  String get engagementScore => 'Ocjena angažmana';

  @override
  String get readingConsistency => 'Dosljednost čitanja';

  @override
  String get chapterTransitionRate => 'Stopa prijelaza poglavlja (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Upravljanje pretplatom';

  @override
  String get mySubscribers => 'Moji pretplatnici';

  @override
  String get mySubscribersDesc => 'Pogledajte svoje pretplatnike';

  @override
  String get appearance => 'Izgled';

  @override
  String get mySubscriptionsTitle => 'Moje pretplate';

  @override
  String get webVersionBeta => 'WEB VERZIJA (BETA)';

  @override
  String get webServer => 'Web poslužitelj';

  @override
  String webServerRunning(String url) {
    return 'Izvodi se: $url';
  }

  @override
  String get webServerDesc =>
      'Pišite svoje priče iz preglednika na radnoj površini';

  @override
  String get addressCopied => 'Adresa kopirana u međuspremnik!';

  @override
  String get webVersionTitle => 'Web verzija Codexa';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'Web verzija Codexa trenutno je u beta fazi i aktivno se razvija. Ova je značajka dostupna isključivo autorima koji koriste aplikaciju.';

  @override
  String get whyWebVersion => 'Zašto web verzija?';

  @override
  String get webFeature1 =>
      'Udobno pišite na velikom zaslonu — koristite široki zaslon svoje radne površine i punu tipkovnicu za pisanje svojih priča mnogo učinkovitije.';

  @override
  String get webFeature2 =>
      'Trenutna sinkronizacija — sve što napišete na svom telefonu ili webu odmah se pojavljuje na drugoj platformi.';

  @override
  String get webFeature3 =>
      'Profesionalno iskustvo pisanja — podignite svoje autorsko iskustvo na višu razinu sa širim uređivačem, naprednom alatnom trakom i sučeljem prilagođenim radnoj površini.';

  @override
  String get connectionInfo => 'Podaci o vezi';

  @override
  String get connectionDesc =>
      'Otvorite gornju adresu u pregledniku svog računala. Vaš telefon i računalo moraju biti na istoj Wi-Fi mreži.';

  @override
  String get betaWarning =>
      'Neke značajke mogu biti ograničene tijekom beta verzije ili se mogu pojaviti neočekivane pogreške. Podržava 13 različitih jezika, ali možda nedostaju prijevodi. Vaše povratne informacije su nam vrlo vrijedne.';

  @override
  String get okButton => 'OK';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeLight => 'svjetlo';

  @override
  String get themeDark => 'tamno';

  @override
  String get themeSystem => 'sustav';

  @override
  String get chooseTheme => 'Odaberite temu';

  @override
  String get followDeviceSetting => 'Slijedite postavke uređaja';

  @override
  String get brightTheme => 'Svijetla tema';

  @override
  String get darkThemeDesc => 'Tamna tema';

  @override
  String get wrappedTotalReadTime => 'Ukupno vrijeme čitanja';

  @override
  String get wrappedReadHoursDesc => 'sati zaronili u priče';

  @override
  String get wrappedWordMarathon => 'Maraton riječi';

  @override
  String get wrappedAuthorSoul => 'Duša autora';

  @override
  String get wrappedWordsWrittenDesc => 'riječi napisane';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Vrh $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Među čitateljima Codexa';

  @override
  String wrappedStreakDays(int days) {
    return '$days dana';
  }

  @override
  String get wrappedStreakDesc => 'napisao uzastopno — nevjerojatno!';

  @override
  String get wrappedKeepExploring => 'Nastavite istraživati!';

  @override
  String get challengeYearlyBooksDesc =>
      'Koliko ćete priča pročitati ove godine?';

  @override
  String get challengeMonthlyGenres => 'Istraživač žanra';

  @override
  String get challengeMonthlyGenresDesc =>
      'Ovaj mjesec čitajte priče u različitim žanrovima';

  @override
  String get challengeNewAuthorsDesc => 'Otkrijte nove autore ove godine';

  @override
  String get challengeReadingHours => 'Maraton čitanja';

  @override
  String get challengeReadingHoursDesc => 'Koliko ćete sati čitati ove godine?';

  @override
  String get challengeChaptersRead => 'Poglavlje Hunter';

  @override
  String get challengeChaptersReadDesc =>
      'Koliko ćete poglavlja završiti ove godine?';

  @override
  String get challengeTypeTitle1 => 'Godišnji cilj čitanja';

  @override
  String get challengeTypeTitle2 => 'Istraživač žanra';

  @override
  String get challengeTypeTitle3 => 'Novo otkriće autora';

  @override
  String get challengeTypeTitle4 => 'Maraton čitanja';

  @override
  String get challengeTypeTitle5 => 'Poglavlje Hunter';

  @override
  String get challengeTypeDesc1 => 'čitati priče';

  @override
  String get challengeTypeDesc2 => 'otkrijte različite žanrove';

  @override
  String get challengeTypeDesc3 => 'otkrivati nove autore';

  @override
  String get challengeTypeDesc4 => 'sati čitanja';

  @override
  String get challengeTypeDesc5 => 'završiti poglavlja';

  @override
  String get bookClubNotStarted => 'Još nije počelo';

  @override
  String get bookClubDefaultName => 'Književni klub';

  @override
  String get bookClubWeek1 => '1. tjedan';

  @override
  String get challengeDefault => 'izazov';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Upisivanje...';

  @override
  String get startChatConversation =>
      'Pošaljite prvu poruku da započnete razgovor.';

  @override
  String get chatBubblePost => 'Post';

  @override
  String get chatBubblePostNotFound => 'Post nije pronađen';

  @override
  String get chatBubbleAnonymous => 'Anonimno';

  @override
  String get chatBubbleStory => 'priča';

  @override
  String get chatBubbleRead => 'čitati';

  @override
  String get errorLoadingContent => 'Pogreška pri učitavanju sadržaja.';

  @override
  String get newLikeTitle => 'Novi lajk!';

  @override
  String chapterWithNumber(int number) {
    return 'Poglavlje $number';
  }

  @override
  String get nextChapter => 'SLJEDEĆE POGLAVLJE';

  @override
  String get prevChapter => 'PRETHODNO POGLAVLJE';

  @override
  String get shareSelectedText => 'Podijeli odabrani tekst';

  @override
  String get selectTextFirst => 'Prvo odaberite tekst';

  @override
  String get shareAsDiscussionDescription => 'Podijelite kao post u raspravama';

  @override
  String get shareStoryToFriendDescription => 'Pošaljite priču kao poruku';

  @override
  String get selectTextToShare => 'Odaberite tekst za dijeljenje';

  @override
  String get autoArrange => 'Automatski raspored';

  @override
  String get factionPowerInfluence => 'Vrijednosti moći i utjecaja';

  @override
  String get factionPower => 'Snaga';

  @override
  String get factionInfluence => 'Utjecaj';

  @override
  String get factionLeader => 'Vođa frakcije';

  @override
  String get factionLeaderRole => 'Vođa';

  @override
  String get factionNoLeaderSelected => 'Nijedan vođa nije odabran';

  @override
  String get factionNoLeader => 'Nema vođe';

  @override
  String get factionNoMembers => 'U ovoj frakciji još nema članova.';

  @override
  String factionPowerPercent(String value) {
    return 'Snaga frakcije: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Utjecaj: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Voditelj: $name';
  }

  @override
  String get factionPowerLabel => 'Snaga';

  @override
  String get factionInfluenceLabel => 'Utjecaj';

  @override
  String get timelineDateLabel => 'Datum/vrijeme';

  @override
  String get mapLoadError => 'Karta se ne može učitati (CORS / mreža)';

  @override
  String get mapCartographyPanel => 'KARTOGRAFSKI PANO';

  @override
  String get mapAllLocations => 'Sve lokacije';

  @override
  String get mapNoLocationsFound => 'Nema pronađenih lokacija.';

  @override
  String get mapPinLocationType => 'Vrsta lokacije';

  @override
  String get mapPinDefault => 'Standardna točka';

  @override
  String get mapPinCastle => 'Dvorac / utvrda';

  @override
  String get mapPinCity => 'Grad / Naselje';

  @override
  String get mapPinForest => 'Šuma / Regija';

  @override
  String get mapPinDungeon => 'Tamnica / Podrum';

  @override
  String get mapPinTemple => 'Hram / sveto područje';

  @override
  String get relationTreeView => 'Obiteljsko stablo';

  @override
  String get relationNetworkView => 'Relacijska mreža';

  @override
  String generationLevel(int level) {
    return 'Generacija $level';
  }

  @override
  String get spouse => 'Supružnik';

  @override
  String get siblings => 'Braća i sestre';

  @override
  String get descendants => 'Potomci';

  @override
  String get ancestors => 'Preci';

  @override
  String get familyTreeTab => 'Obiteljsko stablo';

  @override
  String get moreFamilyTrees => 'Više';

  @override
  String get createFamilyTree => 'Stvorite obiteljsko stablo';

  @override
  String get familyTreeName => 'Prezime';

  @override
  String get familyTreeNameHint => 'npr. Obitelj Crawley';

  @override
  String get addFamilyMember => 'Dodaj člana';

  @override
  String get editFamilyMember => 'Uredi člana';

  @override
  String get memberName => 'Ime';

  @override
  String get memberNameHint => 'Unesite ime osobe';

  @override
  String get relatedTo => 'Povezano s';

  @override
  String get relationLabelTitle => 'Odnos';

  @override
  String get relationLabelHint => 'npr. Sin, kćerka, supruga, unuka...';

  @override
  String get familyFounder => 'Osnivač obitelji';

  @override
  String get noFamilyTreesYet => 'Još nema izrađenih obiteljskih stabala.';

  @override
  String get noMembersYet =>
      'Još nema članova u ovom stablu.\nZapočnite dodavanjem osnivača.';

  @override
  String get deleteFamilyTree => 'Izbriši obiteljsko stablo';

  @override
  String get deleteMember => 'Izbriši člana';

  @override
  String get familyTreeDeleteConfirm =>
      'Jeste li sigurni da želite izbrisati ovo obiteljsko stablo i sve njegove članove?';

  @override
  String get memberDeleteConfirm =>
      'Jeste li sigurni da želite izbrisati ovog člana?';

  @override
  String get familyTreeCreated => 'Izrađeno obiteljsko stablo.';

  @override
  String get selectNone => 'Ništa (korijenski predak)';

  @override
  String get founderLabel => 'Osnivač';

  @override
  String get swipeUpDiscover => 'Prijeđite prstom prema gore da biste otkrili';

  @override
  String get postSaved => 'Post spremljen!';

  @override
  String get postUnsaved => 'Post uklonjen iz spremljenog.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Dnevni prelasci ulijevo: $count';
  }

  @override
  String get matchEveryone => 'svi';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Zajednički interes: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Zajednički ukus fikcije ✍️';

  @override
  String get authorCompatibility => 'Kompatibilnost autora ✨';

  @override
  String get itsAMatch => 'TO JE UTAKMICA! 🎉';

  @override
  String get icebreakerPrompt =>
      'Ledolomac: Pitaj ih:\n\"Što vas najviše inspirira kada pišete?\" ✍️';

  @override
  String get addBook => 'Dodaj knjigu';

  @override
  String get matchProfilePreviewReason => 'Pregled profila ✨';

  @override
  String get profileDefaultName => 'Ime';

  @override
  String get genrePsychology => 'Psihologija';

  @override
  String get genrePersonalGrowth => 'Osobni rast';

  @override
  String get focusModeTitle => 'Način fokusiranja (Pomodoro)';

  @override
  String get focusModeTooltip => 'Način fokusiranja (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Odredite vrijeme za čitanje i ostanite usredotočeni. Zaradit ćete 25 XP kada vrijeme istekne!';

  @override
  String get focusModeComplete =>
      'Uspješno ste dovršili Focus Mode! Zaradio si 25 XP.';

  @override
  String get focusModeCongrats => 'čestitamo!';

  @override
  String get focusModeClose => 'Zatvori';

  @override
  String get focusModePause => 'Pauza';

  @override
  String get focusModeResume => 'Nastavi';

  @override
  String get focusModeStop => 'Stani';

  @override
  String get focusModeTestLabel => '10 sekundi (testni način)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get messagesTab => 'Poruke';

  @override
  String get newDiscussion => 'NOVA RASPRAVA';

  @override
  String get filters => 'FILTERI';

  @override
  String get allPosts => 'Sve objave';

  @override
  String get popularTopics => 'Popularne teme';

  @override
  String get myPosts => 'Moje objave';

  @override
  String get communityFeed => 'Feed zajednice';

  @override
  String get searchDiscussionsHint => 'Pretraži rasprave...';

  @override
  String get popupAnnouncements => 'Skočne najave';

  @override
  String get popupAnnouncementsDesc =>
      'Upravljajte prilagođenim skočnim prozorima s najavama koji se prikazuju korisnicima prilikom pokretanja aplikacije i weba.';

  @override
  String get newPopupAnnouncement => 'Nova skočna najava';

  @override
  String get editPopupAnnouncement => 'Uredi najavu';

  @override
  String get popupTitle => 'Naslov najave';

  @override
  String get popupMessage => 'Najavna poruka';

  @override
  String get popupImageUrl => 'URL slike natpisa (nije obavezno)';

  @override
  String get popupButtonText => 'Tekst gumba';

  @override
  String get popupActionUrl => 'Link radnje (URL - izborno)';

  @override
  String get popupActiveDays => 'Trajanje prikaza';

  @override
  String get popupPlatform => 'Ciljna platforma';

  @override
  String get popupAllPlatforms => 'Sve platforme';

  @override
  String get popupOnlyMobile => 'Samo mobilni';

  @override
  String get popupOnlyWeb => 'Samo Web';

  @override
  String get popupPublishNow => 'Objavi sada';

  @override
  String get popupAutoTranslateAll => 'Prevedite na sve jezike';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Uspješno automatski prevedeno na 13 jezika! Provjerite kartice za pregled.';

  @override
  String get popupPreview => 'Pregled';

  @override
  String get popupPreviewMode => 'Način pregleda (Administratorski test)';

  @override
  String get popupStatistics => 'Statistika';

  @override
  String get popupViews => 'Pogledi';

  @override
  String get popupClicks => 'Klikovi';

  @override
  String get popupCtr => 'Klikovni postotak (CTR)';

  @override
  String get popupRemainingDays => 'Preostalo trajanje';

  @override
  String get popupUnlimited => 'Neograničeno / Neodređeno';

  @override
  String get popupResetStats => 'Poništi statistiku';

  @override
  String get popupDeleteConfirm =>
      'Jeste li sigurni da želite izbrisati ovu objavu?';

  @override
  String get popupResetStatsConfirm =>
      'Jeste li sigurni da želite poništiti statističke brojače?';

  @override
  String get popupNoAnnouncements => 'Još nisu dodane skočne najave.';

  @override
  String get popupInspectNow => 'Provjerite sada';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Da biste se pretplatili na autora i pristupili vrhunskom sadržaju, koristite mobilnu aplikaciju Codex.';

  @override
  String get subscriptionRequiredNotice =>
      'Zahtjev za pretplatu nije odobren ili aktivan.';

  @override
  String get directMessages => 'Izravne poruke';

  @override
  String get selectChatToStart =>
      'Odaberite razgovor s popisa da biste započeli razgovor.';

  @override
  String get searchChats => 'Pretraži chatove ili korisnike...';

  @override
  String get typeYourMessage => 'Upišite poruku...';

  @override
  String get onlineNow => 'Online';

  @override
  String get adminPortal => 'Administratorski portal Codexa';

  @override
  String get adminPortalSubtitle =>
      'Kompletan centar za upravljanje sustavom, sadržajem i korisnicima';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Izbriši priču';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Šalje obavijesti o emotikonima u skladu s jezikom uređaja korisnika.';

  @override
  String get profilBasariylaTamamlandi => 'Profil je uspješno završen!';

  @override
  String get yetkisizErisim => '⛔ NEOVLAŠTENI PRISTUP';

  @override
  String get yeniHikayeBaslat => 'Započni novu priču';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Velika slika koja će se pojaviti na vrhu vašeg profila. Preporučeno: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Obavijest poslana brojnim korisnicima!';

  @override
  String get buHikayeYetiskinIcerik => 'Ova priča sadrži sadržaj za odrasle.';

  @override
  String get gider => 'TROŠAK';

  @override
  String get dugumKaydedildi => 'Čvor je spremljen.';

  @override
  String get str1Bolum => '1 epizoda';

  @override
  String get yeniBolumYaz => 'Napišite novo poglavlje';

  @override
  String get hikayeYayinlansinMi => 'Objaviti priču?';

  @override
  String get kanalBulunamadi => 'Kanal nije pronađen.';

  @override
  String get str7Gun1Hafta => '7 dana (1 tjedan)';

  @override
  String get hataNexterror => 'Pogreška: next.error';

  @override
  String get paraKazanmaSatinAlma => 'Zarađivanje novca, kupnja i odgovornosti';

  @override
  String get istatistiklerSifirlandi => 'Statistika je poništena.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Još nema komentara.\\nBudite prvi koji će komentirati!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Pametno pomicanje bez ruku';

  @override
  String get bolumBasligiYazin => 'Napišite naslov odjeljka...';

  @override
  String get hikayeyiSil1 => 'IZBRIŠI PRIČU';

  @override
  String get bosBolumEkle => 'Dodaj prazan odjeljak';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Ne možete slati darove vlastitoj priči!';

  @override
  String get ortalamaOkumaSuresi => 'PROSJEČNO VRIJEME ČITANJA';

  @override
  String get kapakFotografiGuncellendi => 'Naslovna fotografija ažurirana!';

  @override
  String get buHikayeIcinHediye =>
      'Značajka slanja poklona nije aktivna za ovu priču.';

  @override
  String get henuzTartismaBulunmuyor => 'Još nema rasprava.';

  @override
  String get girisYapmalisiniz => 'Morate se prijaviti.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Čarobnjak je pripremio vašu avanturu!';

  @override
  String get magazaUrunIdSku => 'ID proizvoda trgovine (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'POŠALJI OBAVIJEST SVIM KORISNICIMA';

  @override
  String get bolumleriYonet => 'Upravljanje odjeljcima';

  @override
  String get girisYapmanizGerekiyor => 'Morate se prijaviti';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Kako budete dodavali čvorove, karta puta će se kreirati automatski.';

  @override
  String get islemYapiliyor => 'Transakcija u tijeku...';

  @override
  String get ulkeDagilimi => '🌍 DISTRIBUCIJA U DRŽAVAMA';

  @override
  String get tarihformatdatedata => 'DATUM: _formatDate(data[';

  @override
  String get metinKopyalandi => 'Tekst je kopiran';

  @override
  String get secenekI1Orn => 'Opcija i + 1 (Primjer: Pomakni lijevo)';

  @override
  String get profilFotografi => 'Profilna fotografija';

  @override
  String get sonGuncellenen => 'Zadnje ažurirano';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'Audio datoteka je uspješno učitana.';

  @override
  String get buyut => 'povećati';

  @override
  String get hikayeBasariylaSilindi => 'Priča je uspješno izbrisana.';

  @override
  String get henuzKullaniciDilVerisi => 'Još nema podataka o jeziku korisnika.';

  @override
  String get codexYoneticiKonsolu => 'Administratorska konzola Codexa';

  @override
  String get str30Gun1Ay => '30 dana (1 mjesec)';

  @override
  String get sesEsleme => 'Voice Matching';

  @override
  String get pleaseSelectAChannel => 'Odaberite sliku kanala';

  @override
  String get coinMiktari => 'IZNOS KOVANICA';

  @override
  String get siralamayiGuncelle => 'Ažuriraj poredak';

  @override
  String get str2026CodexTumHaklari => '© 2026 Codex. Sva prava pridržana.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Vaš glas je uspješno registriran! Sudbina priče se utvrđuje.';

  @override
  String get gelir => 'PRIHODI';

  @override
  String get birMesajYazinGondermek =>
      'Upišite poruku... (Enter za slanje, Shift+Enter za novi red)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Upravljajte sigurnošću svog računa i korisničkim postavkama.';

  @override
  String get profilFotografiGuncellendi => 'Profilna fotografija ažurirana!';

  @override
  String get profiliGor => 'Pogledajte Profil';

  @override
  String get gelismisOzellikler => 'NAPREDNE ZNAČAJKE';

  @override
  String get sekmeBulunamadi => 'Kartica nije pronađena';

  @override
  String get appleGirisHatasiE => 'Pogreška pri prijavi na Apple: e';

  @override
  String get profiliGoruntule => 'Pogledaj profil';

  @override
  String get detayIcinTikla => 'Kliknite za detalje';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Uključivanje/isključivanje AI značajki za sve korisnike.';

  @override
  String get str1BuradanBasla => '1. POČNITE OVDJE';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Jeste li sigurni da se želite odjaviti sa svog računa?';

  @override
  String get ornekAlintiEkle => '🎲 Dodajte ogledni citat';

  @override
  String get str3Gun => '3 dana';

  @override
  String get hikayeDallanmaHaritasi => 'Karta grananja priče';

  @override
  String get enCokOkunan10 => 'Top 10 najčitanijih priča';

  @override
  String get yazarVeyaKullaniciAra => 'Traži autora ili korisnika...';

  @override
  String get buyuMaceraOkulVe => 'Magija, avantura, škola i impresivni svemiri';

  @override
  String get ornCodex32Buyuk => 'Primjer: Veliko ažuriranje Codexa 3.2!';

  @override
  String get yeniBolumOlusturVe => 'Stvorite i montirajte novu particiju';

  @override
  String get otomatikTaslakOlusturur => 'Automatski stvara nacrte';

  @override
  String get yorumunuzuYazin => 'Napišite svoj komentar...';

  @override
  String get lutfenBirHikayeSecin => 'Odaberite priču.';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'Objavite kao plaćenu priču';

  @override
  String get degistir => 'Promjena';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Poslana obavijest za brojanje korisnika na jezicima [selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi =>
      'Nije pronađena nijedna datoteka za reprodukciju';

  @override
  String get yoneticiPaneliniAc => 'Otvorite Administratorsku ploču';

  @override
  String get siralama => 'Aranžman';

  @override
  String get henuzMesajinizYok => 'Još nemate nijednu poruku';

  @override
  String get str10801620Onerilir => 'Preporučuje se 1080×1620';

  @override
  String get okumaHizi => 'Brzina čitanja';

  @override
  String get lutfenEnAzBir =>
      'Molimo ispunite naslov i tekst najave na barem jednom jeziku.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Link preporuke (URL - zajednički za sve jezike)';

  @override
  String get str14Gun2Hafta => '14 dana (2 tjedna)';

  @override
  String get str10Bolum => '10 epizoda';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'Još nema podataka o spolu.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Pravila platforme, uvjeti korištenja i pravila privatnosti.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Kružni avatar koji će se pojaviti u vašim pričama i komentarima.';

  @override
  String get sehirDagilimi => '🏙️ GRADSKA DISTRIBUCIJA';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Šalje obavijest svim korisnicima.';

  @override
  String get tumHayaletVerileriSiler =>
      'Briše sve lažne podatke i sinkronizira brojače sa stvarnim podacima.';

  @override
  String get altin => 'zlato';

  @override
  String get enCokBegenilen => 'Najviše mi se sviđalo';

  @override
  String get magazaUrunId => 'ID PROIZVODA TRGOVINE';

  @override
  String get enFazla2Secenek => 'Maksimalno 2 opcije';

  @override
  String get kisaBirAltNot => 'Možete dodati kratku fusnotu ili kontekst.';

  @override
  String get kapakResmiSec => 'Odaberite naslovnu sliku';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Tekst najave koji će biti prikazan korisnicima...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Jeste li sigurni da želite izbrisati ovaj odjeljak? Ova se radnja ne može poništiti.';

  @override
  String get nasilYapilir => 'Kako?';

  @override
  String get dileOzelBildirim => 'OBAVIJEST ZA POSEBAN JEZIK';

  @override
  String get fotografYuklenemediE => 'Nije uspjelo učitavanje fotografije: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Stvoren je i povezan novi odjeljak: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Na kanal još nije poslana nijedna poruka.';

  @override
  String get ozelBirArkaPlan =>
      'Prenesite prilagođenu pozadinsku fotografiju ili prilagodite gradijente boja.';

  @override
  String get yeniDuyuru => 'NOVA OBJAVA';

  @override
  String get str90Gun3Ay => '90 dana (3 mjeseca)';

  @override
  String get duyuruSilindi => 'Obavijest je izbrisana.';

  @override
  String get hataSnapshoterror => 'Pogreška: snimka.pogreška';

  @override
  String get yorumGonderilemedi => 'Nije moguće poslati komentar.';

  @override
  String get duyuruyuSil => 'Izbriši najavu';

  @override
  String get buHikayeyeIlkYorumu =>
      'Budite prvi koji će komentirati ovu priču!';

  @override
  String get ilkBolumuYaz => 'Napišite prvo poglavlje';

  @override
  String get gelismisDuzenleyici => 'Napredni uređivač';

  @override
  String get bildirimIcerigi => 'Sadržaj obavijesti';

  @override
  String get bolumBasligi => 'Naslov odjeljka...';

  @override
  String get buHikayeninTelifHaklari =>
      'Autorska prava na ovu priču pripadaju meni.';

  @override
  String get coinMiktari1 => 'Količina kovanica';

  @override
  String get sesEslemeleriKaydedildi => 'Glasovni mečevi snimljeni!';

  @override
  String get str3YazarNotuAciklama =>
      '3. Autorova bilješka / opis (nije obavezno)';

  @override
  String get kirpBaslangic => 'Trim Start';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Zaradite novac od svojih radova, povećajte status autora i sudjelujte u događajima.';

  @override
  String get enCokOkunan => 'Najčitaniji';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Višejezična skočna najava uspješno objavljena!';

  @override
  String get sesliOkumaTts => 'Čitaj naglas (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (currencySym)';

  @override
  String get onizleTest => 'Pregled (test)';

  @override
  String get ceviriHatasiE => 'Greška u prijevodu: e';

  @override
  String get hataE => 'Pogreška: e';

  @override
  String get sesDosyasiSecilirkenHata =>
      'Pogreška pri odabiru audio datoteke: e';

  @override
  String get konumAlinamadiE => 'Neuspješno dobivanje lokacije: e';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'Popravci spremaju podatke sekvence.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Uspješno isporučeno svim korisnicima.';

  @override
  String get anaSayfayaDon => 'Povratak na početnu stranicu';

  @override
  String get yeniSohbetBaslat => 'Započni novi razgovor';

  @override
  String get satis => 'PRODAJA';

  @override
  String get vazgec => 'Odustani';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Napišite oštroumnu rečenicu ili citat koji će privući pozornost čitatelja.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Nadogradite za iskustvo bez oglasa, ekskluzivne epizode i više.';

  @override
  String get koleksiyonAdi => 'Naziv zbirke...';

  @override
  String get yeniYorum => 'Novi komentar';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Vaša će priča postati vidljiva čitateljima. Želite li nastaviti?';

  @override
  String get kucult => 'smanjiti';

  @override
  String get sistemOnarildiResult => '✅ Sustav popravljen: rezultat[';

  @override
  String get topluSistemMesaji => 'Skupna poruka sustava';

  @override
  String get str365Gun1Yil => '365 dana (1 godina)';

  @override
  String get burasiHenuzBaglanmadi => 'Ovo mjesto još nije povezano!';

  @override
  String get dileOzelTopluBildirim => 'Skupna obavijest za određeni jezik';

  @override
  String get mesajIcerigi => 'Sadržaj poruke';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Epizode koje možete slušati od vrhunskih glasovnih glumaca';

  @override
  String get ayarlarYakindaEklenecek => 'Postavke će se dodati uskoro';

  @override
  String get simdiYukselt => 'NADOGRADITE SADA';

  @override
  String get yorumBegenisi => 'Sviđa mi se komentar';

  @override
  String get oynatmaHatasiE => 'Pogreška reprodukcije: e';

  @override
  String get gorselAfisUrlIstege =>
      'URL slike/bannera (neobavezno - uobičajeno)';

  @override
  String get hemenBaslayalim => 'Započnimo odmah!';

  @override
  String get gecersizGorselUrl => '⚠️ Nevažeći URL slike';

  @override
  String get ileri => 'Naprijed';

  @override
  String get gumus => 'Srebro';

  @override
  String get yazarlar => 'Autori';

  @override
  String get siteyeDon => 'Povratak na stranicu';

  @override
  String get destekYaniti => 'Odgovor podrške';

  @override
  String get kesifAkisindaAlintiPaylasin => 'Dijelite citate u feedu otkrića';

  @override
  String get str1HikayeBaglantisiIstege => '1. Veza na priču (nije obavezno)';

  @override
  String get usernameStreakGunSeri =>
      '@korisničko ime • 🔥 streak day serial • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Automatski se obnavlja mjesečno';

  @override
  String get ornIncele => 'Primjer: Pregled';

  @override
  String get yetiskinIcerik18 => 'Sadržaj za odrasle (18+)';

  @override
  String get yorumunuzGonderildi => 'Vaš komentar je poslan!';

  @override
  String get baskaBirHikayedenIlham => 'Inspiriran drugom pričom';

  @override
  String get baslikVeIcerikBos => 'Naslov i sadržaj ne mogu biti prazni!';

  @override
  String get lutfenOnceBirDilde =>
      'Prvo napišite naslov i poruku na jednom jeziku, a zatim prevedite automatski.';

  @override
  String get herkeseGonder => 'POŠALJI SVIMA';

  @override
  String get kapakFotografi => 'Naslovna fotografija';

  @override
  String get cikar => 'KAMATE';

  @override
  String get henuzYasVerisiBulunmuyor => 'Još nema podataka o dobi.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Naslov (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => 'Unesite citat ili tekst zadirkivanja.';

  @override
  String get mesajiniz => 'Vaša poruka...';

  @override
  String get hataOlustuE => 'Došlo je do pogreške: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Obavijesti se šalju...';

  @override
  String get yalnizcaCodex => 'Samo Codex';

  @override
  String get toplulugunEnCokOkudugu =>
      'Priče koje zajednica najviše čita i o kojima najviše priča';

  @override
  String get ortakliktanCikar => 'Izlaz iz partnerstva';

  @override
  String get bolumKaydedildi => 'Epizoda snimljena';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Pristupite alatima za administraciju sustava, moderiranje, financije i izlaganje.';

  @override
  String get alintilandi => 'Citirano';

  @override
  String get dahaFazlaGor => 'Vidi više';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'Započni s čarobnjakom (uvod + 2 završetka)';

  @override
  String get str1Gun => '1 dan';

  @override
  String get gorselGonder => 'Pošalji sliku';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'NEMA PRIJAVA ZA PRETPLATU NA ČEKANJU.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Audio priče i narativi';

  @override
  String get bolumSilindi => 'Odjeljak izbrisan';

  @override
  String get ornHarikaHaber => 'Primjer: Sjajne vijesti! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Opišite svoju priču u detalje i podijelite je sa svijetom';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Otkrijte, napišite i podijelite svoje priče.';

  @override
  String get hikayeyiGoruntule => 'Pogledaj priču';

  @override
  String get bildirimBasligi => 'Naslov obavijesti';

  @override
  String get ornYeniBolumYayinlandi =>
      'Primjer: Objavljena je nova epizoda, pročitajte je odmah! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari => 'Novi sjajni pisci zajednice';

  @override
  String get silinecek => 'Bit će izbrisano';

  @override
  String get buPaneleErismekIcin =>
      'Morate se prijaviti da biste pristupili ovoj ploči.';

  @override
  String get str2AlintiTeaserMetni => '2. Citat i tekst zadirkivanja';

  @override
  String get henuzAktifOkurVerisi =>
      'Još nema aktivnih podataka o čitateljima.';

  @override
  String get tirnakIcineAl => '❝ Stavi ga pod navodnike';

  @override
  String get ornBolum4 => 'Primjer: Poglavlje 4';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ Ažurirana višejezična najava!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ broj ažuriranih korisnika, popravljenih nedostajućih profila!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Skriveni biseri s visokim rezultatima koji čekaju da budu otkriveni';

  @override
  String get fiyat => 'CIJENA (\\)';

  @override
  String get kirpBitisSil => 'Kraj skraćivanja (brisanje)';

  @override
  String get kapsamliSistemOnarimi => 'Sveobuhvatni popravak sustava';

  @override
  String get romanVeyaOykuKurgusu => 'Napravite roman ili kratku priču';

  @override
  String get str4GorselDegradeTasarimi => '4. Vizualni i gradijentni dizajn';

  @override
  String get henuzBolumEklenmemis => 'Još nije dodano nijedno poglavlje.';

  @override
  String get lutfenBirAlintiVeya1 => 'Molimo napišite citat ili komentar.';

  @override
  String get teaserPaylas => 'Podijeli teaser';

  @override
  String get monetizationAndResponsibilities =>
      'Zarađivanje novca, kupnja i odgovornosti';

  @override
  String get voiceMappingsSaved => 'Glasovni mečevi snimljeni!';

  @override
  String get storyLinkOptional => '1. Veza na priču (nije obavezno)';

  @override
  String get quoteTeaserTextTitle => '2. Citat i tekst zadirkivanja';

  @override
  String get writeCatchySentenceOrQuote =>
      'Napišite oštroumnu rečenicu ili citat koji će privući pozornost čitatelja.';

  @override
  String get authorNoteOptional =>
      '3. Autorova bilješka / opis (nije obavezno)';

  @override
  String get addShortNoteOrContext =>
      'Možete dodati kratku fusnotu ili kontekst.';

  @override
  String get imageAndGradientDesign => '4. Vizualni i gradijentni dizajn';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Prenesite prilagođenu pozadinsku fotografiju ili prilagodite gradijente boja.';

  @override
  String get copyrightBelongsToMe =>
      'Autorska prava na ovu priču pripadaju meni.';

  @override
  String get matureContent18 => 'Sadržaj za odrasle (18+)';

  @override
  String get storyContainsMatureContent =>
      'Ova priča sadrži sadržaj za odrasle.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Ekskluzivna serija koju možete čitati samo na Codexu';

  @override
  String get mostReadAndDiscussedStories =>
      'Priče koje zajednica najviše čita i o kojima najviše priča';

  @override
  String get top10ReadStories => 'Top 10 najčitanijih priča';

  @override
  String get audioStoriesAndNarrations => '🎙️ Audio priče i narativi';

  @override
  String get episodesNarratedByMasters =>
      'Epizode koje možete slušati od vrhunskih glasovnih glumaca';

  @override
  String get magicAdventureSchoolUniverses =>
      'Magija, avantura, škola i impresivni svemiri';

  @override
  String get newShiningAuthorsOfCommunity => 'Novi sjajni pisci zajednice';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Skriveni biseri s visokim rezultatima koji čekaju da budu otkriveni';

  @override
  String get manageAccountSecurityPreferences =>
      'Upravljajte sigurnošću svog računa i korisničkim postavkama.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Zaradite novac od svojih radova, povećajte status autora i sudjelujte u događajima.';

  @override
  String get platformRulesTermsPrivacy =>
      'Pravila platforme, uvjeti korištenja i pravila privatnosti.';

  @override
  String get accessAdminToolsAndFinance =>
      'Pristupite alatima za administraciju sustava, moderiranje, financije i izlaganje.';

  @override
  String get startNewStory => 'Započni novu priču';

  @override
  String get createNovelOrStoryPlot => 'Napravite roman ili kratku priču';

  @override
  String get shareQuoteInExploreFeed => 'Dijelite citate u feedu otkrića';

  @override
  String get supportReply => 'Odgovor podrške';

  @override
  String get invalidImageUrlWarning => '⚠️ Nevažeći URL slike';

  @override
  String get incomeHeader => 'PRIHODI';

  @override
  String get expenseHeader => 'IDE';

  @override
  String get salesHeader => 'PRODAJA';

  @override
  String get bulkSystemMessage => 'Skupna poruka sustava';

  @override
  String get sendsNotificationToAllUsers => 'Šalje obavijest svim korisnicima.';

  @override
  String get languageSpecificBulkNotification =>
      'Skupna obavijest za određeni jezik';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Šalje obavijesti o emotikonima u skladu s jezikom uređaja korisnika.';

  @override
  String get updateRankings => 'Ažuriraj poredak';

  @override
  String get repairsRecordOrderData => 'Popravci spremaju podatke sekvence.';

  @override
  String get comprehensiveSystemRepair => 'Sveobuhvatni popravak sustava';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Briše sve lažne podatke i sinkronizira brojače sa stvarnim podacima.';

  @override
  String get coverPhotoLabel => 'Naslovna fotografija';

  @override
  String get coverPhotoDesc =>
      'Velika slika koja će se pojaviti na vrhu vašeg profila. Preporučeno: 1500x500px';

  @override
  String get profilePhotoLabel => 'Profilna fotografija';

  @override
  String get profilePhotoDesc =>
      'Kružni avatar koji će se pojaviti u vašim pričama i komentarima.';

  @override
  String get silverTier => 'srebro';

  @override
  String get goldTier => 'zlato';

  @override
  String get payAction => 'PLATI';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Ova se radnja ne može poništiti. Vaša priča, njezina poglavlja i likovi potpuno su izbrisani.';

  @override
  String get sendAction => 'POŠALJI';

  @override
  String get quotedLabel => 'Citirano';

  @override
  String get likesLabel => 'poput';

  @override
  String get commentLikesLabel => 'Sviđa mi se komentar';

  @override
  String get newReplyLabel => 'Novi odgovor';

  @override
  String get chaptersHeader => 'ODSJECI';

  @override
  String get appearanceHeader => 'POGLED';

  @override
  String get libraryNav => 'knjižnica';

  @override
  String get evetOkumaEkraninda => 'Da! Na zaslonu za čitanje';

  @override
  String get epikDunyalar => 'Epski svjetovi';

  @override
  String get kaldiginYerdenDevamEt => 'Nastavite gdje ste stali';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Vrijeme je bilo iluzija; Bili smo dvije duše izgubljene u toj iluziji.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Za uređivanje postavki cijena prvo morate objaviti plaćeni izvorni rad s autorskog portala.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Možda ćete ga morati preuzeti s ili jednostavno s glavnog zaslona';

  @override
  String get sifremiUnuttum => 'Zaboravili ste lozinku?';

  @override
  String get kalbimeDanisirim => 'Savjetujem svoje srce';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Svijet priče poseban je odjeljak koji vam omogućuje da detaljno prikažete svemir priče. Ima tri kartice:\\n\\n• Likovi: Profili, karakteristike i odnosi likova u priči.\\n• Svijet i rječnik: Pojmovi, mjesta i pojmovi specifični za priču.\\n• Vremenska traka: Kronološki redoslijed događaja u priči.\\n\\nNa stranici s detaljima priče.';

  @override
  String get tartismaCodex => 'Rasprava - Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Poglavlje';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Pogreška značke autorstva: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'MJERILA UČINKA';

  @override
  String get hikayeDiliniSecin => 'Odaberite jezik priče';

  @override
  String get maceraVeKesif => 'Avantura i istraživanje';

  @override
  String get baglanmadi => 'Nije povezano!';

  @override
  String get islemIptalEdildi => 'Transakcija je otkazana.';

  @override
  String get googlePlayStoreGuvenli => 'Google Play Store Sigurno plaćanje';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Registrirani korisnik';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Vrijeme završetka mora biti ispred početka!';

  @override
  String get kuslar => 'ptice';

  @override
  String get ispanya => 'Španjolska';

  @override
  String get ctrOrani => 'Stopa CTR-a';

  @override
  String get premium => 'Premium\\';

  @override
  String get hizliGecildi => 'BILO JE BRZO';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Otključaj s $coinCost kovanicama';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Dodano: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Pogreška rukovatelja porukama u pozadini: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'Popust za skupnu kupnju (cijela knjiga)';

  @override
  String get aytugCan => 'Aytug Can';

  @override
  String get empatiVeSefkat => 'Empatija i suosjećanje';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Nema dovoljno sredstava ili je došlo do greške.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Neka ovaj odjeljak bude samo za vaše pretplatnike.';

  @override
  String get codexCoinPackage => 'Codexov paket novčića';

  @override
  String get muzikZatenCaliyor => 'Glazba već svira.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Izvješća o prodaji';

  @override
  String get subscriptionpricecoins => 'pretplataPriceCoins';

  @override
  String get goToProfileSettings =>
      'Idite na Profil > Postavke > Jezik za prebacivanje između turskog, engleskog i drugih podržanih jezika.';

  @override
  String get hakkimizda => 'O nama';

  @override
  String get kategori => 'Kategorija';

  @override
  String get guvendigimInsanlaraSorarim => 'Pitam ljude kojima vjerujem';

  @override
  String get kalpCarpintisi => 'Lupanje srca';

  @override
  String get sistemTemaAyarlari => 'Postavke sustava i teme';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Brzina';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Kovanice';
  }

  @override
  String get butonuylaErisebilirsiniz => 'Možete mu pristupiti pomoću gumba.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Ako ne vidite e-poštu u svojoj pristigloj pošti, provjerite mapu **Spam**.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.prije danag';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Koje biste oružje odabrali u borbi?';

  @override
  String get insanSesiniOnPlana => 'Stavlja ljudski glas u prvi plan';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'Da stvorite svoju prvu priču';

  @override
  String get aylikAbonelik => 'mjesečna pretplata';

  @override
  String get gonderiniYenidenPaylasti => '] ponovno je podijelio vašu objavu.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Pogreška popularnog streama: $e';
  }

  @override
  String get istatistiklerPerformans => 'Statistika i izvedba';

  @override
  String get butonunuKullanin => 'Koristite gumb.';

  @override
  String get morRuya => 'Ljubičasti san';

  @override
  String get ruyalarindaNeGorursun => 'Što vidite u svojim snovima?';

  @override
  String get liderBenYonetirim => 'Vođa — ja vodim';

  @override
  String get studyoYankisi => 'Studio Echo';

  @override
  String get yazarinMelekYatirimcisiOl => 'Postanite autorov anđeo investitor';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex kovanica automatski se pripisuje vašem računu svaki mjesec.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Svojim obavijestima možete pristupiti putem ikone zvona na gornjoj traci. Primit ćete obavijesti o događajima kao što su novi pratitelji, sviđanja epizoda, komentari i podudaranja.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Počnite pisati svoja poglavlja odabirom jednog od formata. Svoj tekst možete oblikovati pomoću naprednog uređivača obogaćenog teksta.';

  @override
  String get baskalariniKorumayaCalisirim => 'Pokušavam zaštititi druge';

  @override
  String get hikayeninBuKisminiHenuz => 'Ovaj dio priče još niste napisali...';

  @override
  String get digerBelirtilmemis => 'Ostalo / neodređeno';

  @override
  String get hikayeTamamlandiMi => 'Je li priča potpuna?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Pogreška pri dohvaćanju profila: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Svoj račun možete trajno izbrisati iz Profil > Postavke > Upravljanje računom. Za brisanje je potrebna provjera lozinke. Ova se radnja ne može poništiti i sve vaše priče, komentari i podaci bit će trajno izbrisani.';

  @override
  String get abonelikBasarili => 'Pretplata je uspjela!';

  @override
  String get esi => 'žena';

  @override
  String get sirlar => 'tajne';

  @override
  String get enKaliteliGorunumIcin =>
      'Za najbolju kvalitetu prikaza preporučujemo odabir slike omjera 1:1 (kvadrat) i veličine najmanje 1080x1080 px.';

  @override
  String get rusca => '🇷🇺 ruski (Russkij)';

  @override
  String get kisaAciklamaSinopsisBlurb =>
      'Kratak opis (sinopsis / tekstualni tekst)';

  @override
  String get kalkisaSonOnSaniye =>
      'Deset sekundi do polijetanja. Nisam se osvrnuo sve dok svijet nije postao mala plava točka ispod. Bili smo posljednji živi ljudi.';

  @override
  String get ogle => 'podne';

  @override
  String get eserUcretlendirmesi => 'Cijene rada';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays dana';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'NIJE POVEZAN NI S KIM (Dodirnite za odabir)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Anđeoski investitori priče (Boss Wall)';

  @override
  String get yonetimPaneli => 'Administrativna ploča';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'E-pošta za potvrdu ponovno je poslana. Provjerite svoju pristiglu poštu.';

  @override
  String get yeniProfilCercevenAktif => 'Vaš novi okvir profila je aktivan!';

  @override
  String get karanlikOrmanaDogruKossun => 'Neka trči prema mračnoj šumi';

  @override
  String get yasSiniri => 'Dobna granica';

  @override
  String get kategori1 => 'KATEGORIJA *';

  @override
  String get seftali => '🍑 Breskva';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'uspješan';

  @override
  String get ispanyolcaEs => 'španjolski (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Svi oglasi su uklonjeni, iskustvo čitanja bez prekida.';

  @override
  String get ortalamaOkunmaHikaye => 'PROSJEČNO ČITANJE / PRIČE';

  @override
  String get derinSulardaGecenBir => 'Borba za opstanak u dubokim vodama.';

  @override
  String get cevrimici => ') • Online';

  @override
  String get gecmistenSil => 'Izbriši iz povijesti';

  @override
  String get sosyalMedyaBaglantilar => 'Društveni mediji i veze';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle je uživo! Počnite čitati sada.';
  }

  @override
  String get userProfileSynced => '👤 Korisnički profil sinkroniziran';

  @override
  String get kapakResmi => 'NASLOVNA SLIKA';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Profil - Codex';
  }

  @override
  String get yazili => 'napisano';

  @override
  String get tartismaKonusu => 'Tema rasprave';

  @override
  String get googlePlayUzerinden => 'putem Google Playa';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Slušajte iz $widget.storyTitle - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Skupni popust';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'paragrafi.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Naslov priče';

  @override
  String get hizSpeed => 'Brzina';

  @override
  String get yeniMesajYaz => 'Napiši novu poruku';

  @override
  String get yildizTozuGunlukleri => 'Kronike zvjezdane prašine';

  @override
  String get affederimHerkesHataYapar => 'Žao mi je, svi griješe';

  @override
  String get topluBildirimGonder => 'POŠALJI MASOVNU OBAVIJEST';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Tajanstveni otok: Prvi korak';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Dozvola za obavijest odobrena!';

  @override
  String get magarayaSaklan => 'sakriti se u špilji';

  @override
  String get arabic1 => 'arapski';

  @override
  String get kitapOkurArastirmaYaparim => 'Čitam knjige i istražujem.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Kovanice / Pogl';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(pregledi) Pogledi';
  }

  @override
  String get earnedcoins => 'zarađene kovanice';

  @override
  String get birHikayeninDetaySayfasinda => 'Na stranici s detaljima priče';

  @override
  String get arkadaslarimlaVakitGeciririm =>
      'Provodim vrijeme sa svojim prijateljima';

  @override
  String get geriBildirimlerIletisim => 'Povratne informacije i kontakt';

  @override
  String get aylikAbonelikUcretiCodex => 'Mjesečna pretplata (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Pogreška skupnog brisanja obavijesti (neke su možda već izbrisane): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Možete kreirati novu priču klikom na gumb. Dodajte naslov, naslovnu sliku, kategoriju, oznake i podatke o liku svojoj priči. Zatim';

  @override
  String get satinAlmalarGeriYukleniyor => 'Vraćanje kupnji...';

  @override
  String get bolumlerHalinde => 'u odjeljcima';

  @override
  String get okumaEkranininAltKismindaki =>
      'Epizodu možete komentirati klikom na ikonu komentara na dnu zaslona za čitanje. Također možete odabrati odlomak u tekstu i ostaviti ugrađeni komentar izravno na taj odjeljak.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Pogreška sinkronizacije korisničkog profila: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Pogreška statistike tihe sinkronizacije: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Tjedni Leaderboard';

  @override
  String get toplamBegeni => 'Ukupno lajkova';

  @override
  String get okuyucuSeviyeGruplariRpg => 'GRUPE RAZINE ČITAČA (RPG)';

  @override
  String get ingilizceEn => 'engleski (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'S izumom koji je promijenio svijet';

  @override
  String get mutluDonus => 'Sretan povratak';

  @override
  String get terkSayisi => 'Broj odustajanja';

  @override
  String get karanlikSular => 'Tamne vode';

  @override
  String get studyoMikseri => 'Studio mikser';

  @override
  String get golgeSehir => 'Grad sjena';

  @override
  String get hikayeBasariylaYayinlandi => 'Priča je uspješno objavljena!';

  @override
  String get zirveOdakClimax => 'FOKUS NA VRHU (KLIMAKS)';

  @override
  String get okumayaHazirMisin => 'Jeste li spremni za čitanje?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Dodajte koautore s kojima možete pisati ili uređivati svoju priču.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Promjene korisničkog imena su ograničene. Nakon $days možete odabrati novo ime.';
  }

  @override
  String get oldumSenHangiKaraktersin => 'postao sam ]! koji si ti lik #Kodeks';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Kad sam stajao na posljednjem rubu svemira, više nije bilo ničega na što bih se mogao osvrnuti.';

  @override
  String get kitaplar => 'KNJIGE';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Korisnički profil spremljen u predmemoriju: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin je virtualna valuta unutar aplikacije. Možete zaraditi na sljedeće načine:\\n\\n• Dnevna prijava\\n• Čitanje priča\\n• Komentiranje\\n• Zarađivanje znački za postignuća\\n• Visoko rangiranje na ploči s najboljim rezultatima\\n\\nTakođer Coin Store\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Autoru možete poslati napojnicu klikom na ikonu. To je sjajan način podrške autoru.';

  @override
  String get tumVerileriToplarim => 'Prikupljam sve podatke';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Podudaranje je društvena značajka koja vam omogućuje da se uparite s drugim čitateljima sa sličnim čitateljskim ukusom. Možete lajkati ili preskočiti druge korisnike pomoću sučelja prevlačenja poput Tindera. Ako postoji obostrano lajkanje, bit ćete spojeni i možete izravno započeti chat. Možete odrediti željeni žanr i jezične kriterije pomoću postavki filtra.';

  @override
  String get populer => 'POPULARNO';

  @override
  String get dunya => 'svijetu';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Još niste dodali odluku čitatelja.\\nMožete dodati najviše 2 različita načina.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Nije moguće stvoriti AudioPlayer: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Pretplatom se upravlja putem Google Playa. Automatski će se obnoviti osim ako se ne otkaže najmanje 24 sata prije datuma isteka.';

  @override
  String get buyu => 'magija';

  @override
  String get yuksekOnemliBildirimler => 'Visoko Važne obavijesti';

  @override
  String get isimsiz => 'Bez naslova';

  @override
  String get belcika => 'Belgija';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Cijene su uspješno ažurirane! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink an email gesendet. Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) und klicken Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Odaberite boju gradijenta';

  @override
  String get yazardanOzel => '📖 Specijal od autora';

  @override
  String get ozelLinkUrlHttps => 'URL prilagođene veze (https://...)';

  @override
  String get etiketler => 'OZNAKE';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Sustav popravljen: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Odmah ću nešto poduzeti';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Pogreška pretraživanja priče: $e';
  }

  @override
  String get bildirim => 'obavijest';

  @override
  String get hayattaEnOnemliDegerin =>
      'Koja je vaša najvažnija vrijednost u životu?';

  @override
  String get buBolumSadeceYazarin =>
      'Ovaj je odjeljak ekskluzivan samo za autorove pretplatnike. Morate se pretplatiti na autora da biste je čitali.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] odgovorio na komentar: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'ikonu na zaslonu za čitanje za slanje napojnice autoru. to\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'E-pošta još nije potvrđena. Kliknite na poveznicu u pristigloj pošti.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Navedite i upravljajte korisnicima koje ste blokirali.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Nisam mogla skinuti pogled s njega. Bili smo samo nas dvoje na kiši i kao da je vrijeme stalo.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio je profesionalni alat koji vam omogućuje snimanje vaše priče sa zvukom. Možete snimati zvuk, pauzirati ga, dodavati oznake, podešavati brzinu i uređivati ​​snimku. Snimljeni zvukovi mogu se dodati dijelovima vaše priče kao glasovna naracija.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Slanje e-pošte za poništavanje nije uspjelo:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Pogreška: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'Gotovo!';

  @override
  String get instagramKullaniciAdi => 'Korisničko ime za Instagram';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar e-mail također verificação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Poruka primljena u pozadini: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Pogreška pri stvaranju chata: Nisu pronađeni korisnički podaci';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- Datum rođenja=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Samo audio dodatak nije pronađen: $e';
  }

  @override
  String get profildekiKanalAdi => 'Naziv kanala u profilu';

  @override
  String get yonet => 'Upravljaj';

  @override
  String get yazarAdiVeyaKullanici => 'Unesite ime autora ili korisničko ime';

  @override
  String get hikayeAyarlariMetaVerileri => 'Postavke priče i metapodaci';

  @override
  String get toplulukGundemi => 'Plan zajednice';

  @override
  String get userProfileSynced1 => '✅ Korisnički profil sinkroniziran';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Pogreška pretraživanja argumenata: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Ako je vaša priča dovršena, uključite ovu opciju.';

  @override
  String countKullanici(int count, String pct) {
    return '$count korisnika (%$count)';
  }

  @override
  String get caylak => 'novak';

  @override
  String get baslangicSecildiIlerletip => 'Početak odabran. unaprijed';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Nakon što potvrdite, navedeni iznos bit će oduzet iz vašeg novčanika. Vaša podrška stiže izravno do autora!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Glazbena usluga nedostupna - preskočeno.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Ulazna datoteka nije pronađena: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Već imate kanal. Možete stvoriti samo jedan kanal.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ NAJAKTIVNIJI KORISNICI & VRIJEME ZA ČITANJE';

  @override
  String get toplamBolum => 'UKUPNI ODJELJAK';

  @override
  String get emailAdresineBirDogrulama =>
      'Poslali smo poveznicu za potvrdu na e-mail. Provjerite svoju pristiglu poštu (i spam) i kliknite na poveznicu.';

  @override
  String get isiHaritasi => 'Toplinska karta';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'U interaktivnim pričama čitatelji određuju tijek priče svojim izborima.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Autori mogu dio prihoda od novčića iz svojih zaključanih odjeljaka pretvoriti u pravi novac. Možete vidjeti svoju bruto zaradu, porezne odbitke i neto zaradu na zaslonu novčanika. Možete kreirati zahtjev za isplatu kada dosegnete minimalni iznos.';

  @override
  String get favoriRepligimOldu => 'Postala je moja omiljena linija';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Tekst najave ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Kovanice';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Pročitajte tisuće originalnih priča, napišite svoj vlastiti svijet i komunicirajte s velikom zajednicom čitatelja.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutesmin prije';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Pogreška korisničkog profila: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Koja je vaša prva reakcija kada naiđete na opasnost?';

  @override
  String get maincharacters => 'glavni likovi';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ DISTRIBUCIJA GRADOVIMA I DRŽAVAMA';

  @override
  String get deniseFrancais => 'Denise (Français)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Pristup svim administrativnim alatima uključujući statistiku, prodaju, zahtjeve za povlačenje, potvrde autora, izlog i postavke sustava.';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'Riječi — diplomacija je najbolje oružje';

  @override
  String get barisGetirenBirLider => 'Kao vođa koji donosi mir';

  @override
  String get abonelikBasvurulari => 'Prijave za pretplatu';

  @override
  String get icerikBos => 'Sadržaj je prazan...';

  @override
  String get silver => 'SREBRO';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'korisnički_profil_$userId';
  }

  @override
  String get finansalGelirPipeline => 'CJEVOVOD FINANCIJSKIH PRIHODA';

  @override
  String get emojiEkleHizliDokun => 'Dodajte emoji (brzi dodir):';

  @override
  String get ortalamaBegeniHikaye => 'PROSJEČNI BROJ LAJKOVA / PRIČA';

  @override
  String get murdum => '🌙 Šljiva';

  @override
  String get epostamiDogruladim => 'Potvrdio sam svoju e-poštu';

  @override
  String get buEserUcretsizdirGelir =>
      'Ovaj rad je besplatan. Kako biste vidjeli statistiku prihoda, morate napraviti premium/plaćeni proizvod na ploči postavki.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Otključati sva poglavlja za $price novčiće? (20% popusta!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Nije uspjelo dohvaćanje brojača korisnika u CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'U PREGLEDU';

  @override
  String get premiumUyeliginizAktif => 'Vaše premium članstvo je aktivno!';

  @override
  String get enPopuler => 'Najpopularnije';

  @override
  String get ispremium => 'isPremium';

  @override
  String get bizeUlasin => 'Kontaktirajte nas';

  @override
  String get sesiTakipEt => 'slijedite glas';

  @override
  String get startingCharacterSession => '🤖 Početak karakterne sesije...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Pogreška pri učitavanju profila: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Možete razgovarati jedan na jedan s drugim korisnicima putem poruka unutar aplikacije. Također možete sudjelovati u grupnim razgovorima pridruživanjem kanalima zajednice. Kanali su organizirani oko određenih tema.';

  @override
  String get yeniKesifler => '✨ Nova otkrića';

  @override
  String get okumaAlaniGenisligi => 'Širina područja čitanja';

  @override
  String kesfetHatasiE(Object e) {
    return 'Otkrijte pogrešku: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Leaderboard rangira autore prema različitim metrikama:\\n\\n• Broj riječi\\n• Broj radova\\n• Broj čitanja\\n• Broj poglavlja\\n• Ocjena recenzije\\n• Broj komentara\\n• Broj pratitelja\\n\\nMožete filtrirati odabirom različitih metrika. Prva 3 korisnika su posebno istaknuta na postolju.';

  @override
  String get bolumBasinaUcret => 'Cijena po epizodi';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays prije dana';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Postanite podržavatelj uz Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Codexovi stilski komentari';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Upozorenje: Pisanje razgranatih priča zahtijeva ozbiljan fokus i planiranje. To je vrlo teška vrsta. Preporuča se samo iskusnim piscima.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Način čitanja naglas možete uključiti klikom na ikonu zvučnika na alatnoj traci na zaslonu za čitanje. Aplikacija vam čita odjeljak naglas. Možete prilagoditi brzinu i glasnoću čitanja. Vaš napredak se automatski sprema.';

  @override
  String get kategoriOlustur => 'Stvori kategoriju';

  @override
  String get premiumexpirydate => 'premiumExpiryDate';

  @override
  String get premiumSubscriptionProductNot =>
      'Premium pretplatnički proizvod nije pronađen';

  @override
  String get buOzellikSuAn =>
      'Ovu značajku trenutno je onemogućio administrator.';

  @override
  String get premiumBenefits => 'Premium pogodnosti';

  @override
  String get katiliSimdiAnladim => 'Sada razumijem ubojicu';

  @override
  String get gemiSeniFarkEtti =>
      'Brod te primijetio! Ponovno ste se ujedinili sa svojom obitelji i sigurnim domom.';

  @override
  String get onceki => 'Prethodno';

  @override
  String get satirAraligi => 'Prored';

  @override
  String get str0Bolum => '] ?? 0 odjeljak';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Svoje korisničko ime, biografiju, profil i naslovnu fotografiju možete ažurirati klikom na gumb.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Pogreška inicijalizacije: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Kupnje se ne mogu vratiti: $e';
  }

  @override
  String get guncellendi => 'Ažurirano';

  @override
  String get ozetBlurb => 'SAŽETAK / BLURB';

  @override
  String get henuzAktifVeyaKayitli =>
      'Još nema aktivnih ni registriranih objava';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI vam omogućuje da razgovarate s likovima iz priče uz pomoć umjetne inteligencije. AI ​​model radi izravno na vašem uređaju (Codex AI 2B), ne zahtijeva internet i vaši podaci ne napuštaju vaš uređaj. Chatu likova možete pristupiti sa stranice s detaljima priče.';

  @override
  String get gencKizEdebiyati => 'Književnost za mlade djevojke';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Audio odjeljak: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'Vidi sve >';

  @override
  String get bilgiler => 'INFORMACIJE';

  @override
  String get aksam => 'večer';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Unesite svoju adresu e-pošte kako biste primili vezu za ponovno postavljanje lozinke.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Poglavlja ($count.duljina)';
  }

  @override
  String get bilinmiyor => 'NEPOZNATO';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Ispitajte svoje čitateljstvo, interakcije i grafikon rasta svoje priče.';

  @override
  String get kaydirarakHikayeKesfet => 'Otkrijte priče prevlačenjem';

  @override
  String get dil => 'JEZIK *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Pogreška pri postavljanju zvuka: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Teme za estetsko čitanje';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] je komentirao svoju objavu: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'Digitalni svijet književnosti i mašte';

  @override
  String get vitrinIcerik => 'IZLOG & SADRŽAJ';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Audio epizoda: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'IZBORNIK UPRAVLJANJA';

  @override
  String get ozelKoleksiyonlar => 'Posebne kolekcije';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Upišite oznaku i pritisnite Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Pogreška resetiranja značke: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Novo poglavlje!';
  }

  @override
  String get characterThoughts => 'KARAKTERNE MISLI';

  @override
  String get userprofilepic => 'slika korisničkog profila';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. POGLAVLJE';
  }

  @override
  String hataOlustu(String error) {
    return 'Došlo je do pogreške: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Rasprava - Codex';
  }

  @override
  String get fiyatUsd => 'Cijena (\$ USD)';

  @override
  String get gunBatimi => 'zalazak sunca';

  @override
  String get netKazanc => 'Neto zarada';

  @override
  String get onceAnalizEderim => 'Prvo analiziram';

  @override
  String get kapiCalma => 'Kucanje na vrata';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Kad su se sva vrata zatvorila, zvijezde su počele sjati kroz prozore.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Dob 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Pratite svoje stanje i upravljajte svojim zahtjevima za plaćanje.';

  @override
  String get kapagiDegistir => 'Zamijenite poklopac';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Pogreška pri prijavi na Apple: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Pogreška spremanja kompletnog profila: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIJAGNOSTIKA] ProfileCheckWrapper -> Vraćanje AuthScreen-a';

  @override
  String get abonelereOzelAvantajlar => 'Posebne pogodnosti za pretplatnike:';

  @override
  String get cinsiyetDagilimi => 'RASPODJELA SPOLOVA';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Posebna značka šefa koja svijetli u komentarima i na profilu';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Pogreška uklanjanja igrača: $e';
  }

  @override
  String get youCanCreateReading =>
      'Popise za čitanje možete izraditi iz svog profila ili odjeljka Istraži. Izgradite tematske zbirke za dijeljenje s drugim korisnicima (npr.';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Pogreška pri učitavanju uređivača: $e';
  }

  @override
  String get yazarStudyosu => 'Studio za pisce';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Saznajte kako se vaši podaci obrađuju.';

  @override
  String get yoneticiPaneliCodex => 'Administratorska ploča - Codex';

  @override
  String get aliciBulunamadi => 'Kupac nije pronađen';

  @override
  String get buHikayeyiVeDiger =>
      'Da biste pročitali ovu priču i druga poglavlja, prijavite se na svoj Codex račun.';

  @override
  String get hikayeSayfasindaki => '👑 Na stranici priče';

  @override
  String get epostaniziDogrulayin => 'Potvrdite svoju e-poštu';

  @override
  String get yanitAlinamadi => 'Nije primljen odgovor.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Pogreška dijeljenja: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Upravljanje postavkama pretplate';

  @override
  String bolumI1(Object i) {
    return 'Odjeljak $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Motor za chat nije se uspio pokrenuti. Pokušajte ponovno zatvaranjem i otvaranjem aplikacije.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium pruža sljedeće pogodnosti uz mjesečnu pretplatu:\\n\\n• Iskustvo bez reklama\\n• 45 Codex kovanica svaki mjesec\\n• Posebna premium značka na vašem profilu i komentarima\\n\\nPretplatom se upravlja putem Google Playa.';

  @override
  String get emailDeVerificacoReenviado =>
      'Verificação reenviado e-mail. Verifique sua caixa de entrada.';

  @override
  String get francais => 'francuski';

  @override
  String get yetersizCodexCoinBakiyesi => 'Nedostatak Codex Coin stanja.';

  @override
  String get bolumdekiDigerOkurlar => 'Ostali čitatelji u odjeljku';

  @override
  String get kategorisiz => 'Nekategorizirano';

  @override
  String get yasGruplari => 'DOBNE SKUPINE';

  @override
  String get monthlySubscriptionFeeCodex => 'Mjesečna pretplata (Codex Coin):';

  @override
  String get isaret => 'znak';

  @override
  String get parazitFiltresi => 'Filter buke';

  @override
  String paragrafIndex1(int index) {
    return 'Paragraf #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Ako e-pošta nije prikazana u Ihrem Posteingang, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 Uravnotežen protok';

  @override
  String get okumaEkranindaBirMetin =>
      'Na zaslonu za čitanje odaberite dio teksta tako da ga dugo pritisnete';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Priču možete spremiti na svoj uređaj klikom na gumb za preuzimanje na stranici s detaljima priče. Preuzete priče mogu se čitati bez internetske veze. Svim pričama koje ste preuzeli možete pristupiti na kartici Knjižnica > Preuzimanja.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Pogreška praćenja streama: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Analiziram situaciju i pokušavam shvatiti zašto';

  @override
  String get ilkYorumuSenYaz => 'Budite prvi koji će komentirati! ✨';

  @override
  String get erisimi => 'pristup';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Pogreška provjere statusa autentifikacije: $e';
  }

  @override
  String get eBasin => 'pritisnite .';

  @override
  String get kaydetVeUygula => 'SPREMI I PRIMIJENI';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Komentar';
  }

  @override
  String get biyografiHakkimda => 'Biografija / O meni';

  @override
  String get kararlilikVeGuc => 'Odlučnost i snaga';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Podržite priču u ranoj fazi i ostvarite posebne privilegije!';

  @override
  String get characteranalysis => 'analiza karaktera';

  @override
  String get edebiEstetikYaziTipleri => 'Književni i estetski fontovi';

  @override
  String paragraphsidxviews(Object idx) {
    return 'odlomci.$idx.prikazi';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) minute / korisnik';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 španjolski (Español)';

  @override
  String get pasif => 'PASIVNO';

  @override
  String get studyodanCik => 'Napustiti Studio?';

  @override
  String get hedefKitleyiSecin => 'Odaberite ciljanu publiku';

  @override
  String get yuzlesirimDogrudanKonusurum => 'Konfrontiram se, govorim izravno';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.rezultat duljine)';
  }

  @override
  String get takipEdiliyor => 'PRATI SE';

  @override
  String get premiumAvantajlari => 'Premium pogodnosti';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Možete odmah početi pisati dodirivanjem mjesta koja smo označili!';

  @override
  String get isminiSuAnGeri => 'Možete odmah vratiti svoje ime.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(sviđa mi se) Sviđa mi se';
  }

  @override
  String get henuzYeniBirAktivite => 'Još nema novih aktivnosti.';

  @override
  String get str3544Yas => '35 - 44 godine';

  @override
  String get francais1 => '🇫🇷Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Redovito objavljivanje poglavlja i odgovaranje na komentare čitatelja povećava stopu otkrivanja vaše priče za 60%.';

  @override
  String get gecersizDugum => 'Nevažeći čvor!';

  @override
  String get okuyucuSayfasi => 'Stranica čitatelja';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Pogreška Cache clearAll: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Preimenuj kategoriju';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'Ponovno pošalji e-poruku za potvrdu';

  @override
  String get authorispremium => 'authorIsPremium';

  @override
  String get llBeDirectedTo => 'Bit ćemo usmjereni na Coin Store.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Administratorska ploča dostupna je samo administratorima sustava. Nemate dopuštenje za pristup ovoj stranici.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Pogreška pri dohvaćanju korisničkih postova: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ prije 365 godina';
  }

  @override
  String get paragraphindex => 'paragrafIndex';

  @override
  String get yeniPaketEkle => 'Dodaj novi paket';

  @override
  String get coin => 'novčić';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Gledajte i slušajte najupečatljivije citate i audio najave priča u formatu kolutova.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName je objavio novu priču: $authorName';
  }

  @override
  String get buycoins => 'buyCoins';

  @override
  String get henriFrancais => 'Henri (Français)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Stanica za upravljanje i kontrolu sustava';

  @override
  String get hikayeBulunamadi => 'Nije pronađena nijedna priča.';

  @override
  String get italyancaIt => 'talijanski (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Savjet za prihod: Vaša stopa konverzije je $conversionRate.toStringAsFixed(1)%! Razmislite o prilagodbi cijene poglavlja s 5 na 8 novčića kako biste povećali neto prihod za gotovo 60%.';
  }

  @override
  String get karakterAdiYazipEnter => 'Upišite naziv znaka i pritisnite Enter';

  @override
  String get arapca => '🇸🇦 arapski (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Želite li otključati sva poglavlja s $price novčićima? (20% popusta!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Studio za pisanje - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Nije moguće stvoriti lozinku: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Novčić / Poglavlje';
  }

  @override
  String get bildirimlerCodex => 'Obavijesti - Codex';

  @override
  String get okumaModuTercihi => 'PREFERENCE NAČINA ČITANJA';

  @override
  String get ilkBolumeTiklaVe =>
      'Kliknite na prvo poglavlje i počnite pričati svoju priču.';

  @override
  String get istatistik => 'STATISTIKA';

  @override
  String get suresiDoldu => 'ISTEKLO';

  @override
  String get epostaGonder => 'Pošalji e-poštu';

  @override
  String get newProfileFrameUnlocked => 'Novi okvir profila je otključan!';

  @override
  String get coinMagazasiCodex => 'Prodavaonica novčića - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.duljina dodana u zbirku';
  }

  @override
  String get sistemDuyurusu => 'Obavijest sustava';

  @override
  String get hikayeOzeti => 'SAŽETAK PRIČE';

  @override
  String get spirituel => 'duhovnog';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Codex kovanica automatski se dodaje na vaš račun svakog mjeseca.';

  @override
  String get henuzCody => 'Cody još';

  @override
  String get sagUstMenudekiCekmece =>
      'Iz izbornika ladice u gornjem desnom izborniku';

  @override
  String get oGeceSokakLambalari =>
      'Ulična svjetla se te noći nisu gasila. Ali tama je bila oštrija nego ikada. Nisam znala što me čeka...';

  @override
  String get ingilizceEnglish => '🇬🇧 engleski';

  @override
  String get goToProfileSettings1 =>
      'Idite na Profil > Postavke > Upravljanje računom kako biste trajno izbrisali svoj račun. Potrebna je provjera lozinke. Ova se radnja ne može poništiti i trajno će ukloniti sve vaše priče, komentare i podatke.';

  @override
  String get birDildeYazinTek =>
      'Pišite na jednom jeziku i bit će automatski prevedeno na sve jezike jednim klikom.';

  @override
  String get yourPremiumMembershipIs => 'Vaše premium članstvo je aktivno!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIJAGNOSTIKA] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Pogreška odabira profilne slike: $e';
  }

  @override
  String get editorunSeckileri => 'Odabir urednika';

  @override
  String get begeniOrani => 'Sviđa mi se';

  @override
  String get someChaptersInOriginal =>
      'Neka poglavlja u pričama iz originalne serije mogu biti zaključana. Možete ih otključati trošenjem novčića. Kada dodirnete zaključano poglavlje, prikazuje se potreban iznos novčića. Ako ne učiniš';

  @override
  String get kaderiniSec => 'BIRAJ SVOJU SUDBINU';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Pogreška spremanja obavijesti: $e';
  }

  @override
  String get yazarBulunamadi => 'Autor nije pronađen.';

  @override
  String get diplomatikBirSekildeCozum => 'Naći ću rješenje diplomatskim putem';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Pogreška sinkronizacije korisničkog profila: $e';
  }

  @override
  String get hizliEmojiEkle => 'Dodajte brzi emoji:';

  @override
  String get latestversion => 'najnovija verzija';

  @override
  String get buKanalUygulamaIci =>
      'Ovaj kanal je za upozorenja unutar aplikacije.';

  @override
  String get kilicDogrudanVeGuclu => 'Mač — izravan i snažan';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Pogreška pri učitavanju korisničkog profila: $e';
  }

  @override
  String get suresiz => 'Na neodređeno vrijeme';

  @override
  String get duyurular => 'OBJAVE';

  @override
  String get bilinmeyenYazar => 'Nepoznati autor';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Možete izraditi popise za čitanje sa svoje stranice profila ili odjeljka Istraži. Možete pripremiti tematske popise i podijeliti ih s drugim korisnicima (npr.';

  @override
  String get gizliSehir => 'Tajni grad';

  @override
  String get toUpdateYourUsername =>
      'da biste ažurirali svoje korisničko ime, biografiju, sliku profila i naslovnu sliku.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Novčić';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Straše vas čudni zvukovi koji dolaze s drveća. Što ćeš učiniti?';

  @override
  String get kesfetCodex => 'Otkrijte - Codex';

  @override
  String get cevriliyor => 'Prevođenje...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Kovanice';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Cijena ($currencySym)';
  }

  @override
  String get grossCoins => 'bruto kovanice';

  @override
  String get linkDeRedefinicoEnviado =>
      'Link de redefinição enviado para email. Provjerite neželjenu poštu.';

  @override
  String get sevdikleriyleHuzurluBirYasamla => 'Miran život s voljenima';

  @override
  String get immersifKaydirma => 'Imerzivni Shift';

  @override
  String get platformPayi30 => 'Udio platforme (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.prvo pojavljivanje: $l10n';
  }

  @override
  String get issizSahil => 'Pusta obala';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Papir';

  @override
  String get ozetHizliAksiyon => 'Sažetak i brza akcija';

  @override
  String get profilEkraninizda => 'Na zaslonu vašeg profila';

  @override
  String get enCokBegeniAlan => 'NAJVOLJENIJI AUTORI';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Skupna poruka';

  @override
  String get ask => '#ljubav';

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
    return '$val.trim() - Otkrijte - Codex';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Nemate objavljenu priču. Cody također samostalno';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Pomoću gumba možete pozvati bilo kojeg autora.';

  @override
  String get platformOzeti => 'SAŽETAK PLATFORME';

  @override
  String get sessizOkumaOdasiSilent => 'Tiha čitaonica (Tihi salon)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Bok, ja sam $characterName. Ovo je moj glas.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Jezik aplikacije možete promijeniti između turskog, engleskog ili drugih podržanih jezika u odjeljku Profil > Postavke > Jezik.';

  @override
  String get kesifAkisi => 'Discovery Stream';

  @override
  String get str14GunlukOkumaGrafigi => 'Tablica čitanja za 14 dana';

  @override
  String get marsGunlukleri => 'Marsovske kronike';

  @override
  String get ruscaRu => 'ruski (RU)';

  @override
  String get str2534Yas => '25 - 34 godine';

  @override
  String get sikSorulanSorular => 'Često postavljana pitanja';

  @override
  String get sicakKumlarVeUcsuz =>
      'Topli pijesak i beskrajno more... Na horizontu se vidi silueta.';

  @override
  String get toplamOkunma => 'Ukupno čitanja';

  @override
  String genderprofiledata(Object profileData) {
    return '- spol=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Da biste se pretplatili na autora, pretplatite se putem mobilne aplikacije Codex.';

  @override
  String get tiktokKullaniciAdi => 'Korisničko ime za TikTok';

  @override
  String get kapali => 'Zatvoreno';

  @override
  String get kapakResmiIcin169 =>
      'Za naslovnu sliku preporučuje se da odaberete sliku visoke rezolucije s omjerom 16:9 (široki zaslon) (npr. 1920x1080px).';

  @override
  String get emelKadin => 'Emel (žena)';

  @override
  String get esyazar => 'Koautor';

  @override
  String get profilepic => 'slika profila';

  @override
  String failedToUpdateUser(Object e) {
    return 'Neuspješno ažuriranje brojača korisnika u CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'Na zaslonu profila dodirnite';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Preporuka za strujanje: %$completionRate čitatelja pročitalo je knjigu do kraja. Možete ojačati stope cliffhangera (elementa znatiželje) u prvim poglavljima.';
  }

  @override
  String get yeniEklenenler => 'Novo dodano';

  @override
  String get insiraSeuEmailPara =>
      'Insira seu e-mail para receber um link de redefinição.';

  @override
  String get authorsCanConvertA =>
      'Autori mogu pretvoriti dio prihoda od novčića iz svojih zaključanih poglavlja u pravi novac. Na zaslonu Novčanika možete vidjeti svoju bruto zaradu, porezne odbitke i neto zaradu. Nakon što dosegnete minimalni prag, možete podnijeti zahtjev za isplatu.';

  @override
  String get enCokYorumAlan => 'AUTORI S NAJVIŠE KOMENTARA';

  @override
  String get abonelik => 'PRETPLATA';

  @override
  String get tekrarGonderSecondss => 'Ponovno pošalji (sekunde)';

  @override
  String get appleAppStoreGuvenli =>
      'Apple App Store sigurno plaćanje (StoreKit)';

  @override
  String get cince => '🇨🇳 kineski (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'čestitamo! Postali ste službeni anđeo investitor $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'Prijavite se za čitanje';

  @override
  String get yayindanAl => 'dohvatiti';

  @override
  String get oglu => 'sine';

  @override
  String get stratejikOyunlarOynarim => 'Igram strateške igre';

  @override
  String tokenHatasiE(Object e) {
    return 'Pogreška tokena: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Odaberite drugačiji glas za svaki lik. Tijekom TTS čitanja, dijalozi će se automatski čitati s uparenim glasom.';

  @override
  String get kizi => 'kći';

  @override
  String get hazirDegradeTemalari => 'Spremne gradijentne teme';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.duljina odlomka';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Pogreška rada knjižnice: $e';
  }

  @override
  String get ayarlarCodex => 'Postavke - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Povećajte svoj neto prihod za 60% povećanjem';

  @override
  String get telifSecin => 'Odaberite autorsko pravo';

  @override
  String get anaKategori => 'Glavna kategorija';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.maratonRiječi';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Primjer: 1 tjedan ranog pristupa novim epizodama, pravo na imenovanje lika...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Pogreška pri podizanju tečaja: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Pogreška platforme (glazba): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: inicijalizacija je istekla nakon 15 s';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Koristite opciju. Korisnicima koje ste blokirali možete upravljati u Postavke > Blokirani korisnici.';

  @override
  String get okunmaOrani => 'Ocijeni čitanje';

  @override
  String get brutKazanc => 'Bruto zarada';

  @override
  String get amerikaBirlesikDevletleri => 'Sjedinjene Države';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Svoje korisničko ime možete promijeniti svaka 2 tjedna. Svoje staro ime možete vratiti u roku od 2 tjedna.';

  @override
  String get cormorantGaramond => 'Kormoran Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Pogreška usluge obavijesti: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'Email je uspješno potvrđen!';

  @override
  String get kufur2 => 'psovanje2';

  @override
  String get telifHakki => 'AUTORSKO PRAVO';

  @override
  String get konumSehir => 'Mjesto / grad';

  @override
  String get gorselYuklenemedi => 'Učitavanje slike nije uspjelo';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Još nije izdana niti snimljena nijedna epizoda';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: provjera zahtjeva nije uspjela ili je isteklo vrijeme: $e';
  }

  @override
  String get tartismalarCodex => 'Rasprave – Codex';

  @override
  String get yazarlikAraclari => 'PRIBOR ZA PISANJE';

  @override
  String get kapi => 'vrata';

  @override
  String get birArkadasinSeniHayal =>
      'Prijatelj vas je razočarao. Što god radiš?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Napišite 2 različita završetka ovisno o izboru čitatelja.';

  @override
  String get coinSales => 'Novčići i prodaja';

  @override
  String get ucretsizEser => 'Besplatan rad';

  @override
  String hataOlustuE1(Object e) {
    return 'Došlo je do pogreške: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Vidimo se kasnije! 👋';

  @override
  String get iletisim => 'kontakt';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Pogreška pri prijenosu fotografije: $e';
  }

  @override
  String get telifHakkiLisansi => 'Licenca autorskih prava';

  @override
  String get muzikBittiVeDurdu => 'Glazba je završila i prestala.';

  @override
  String get altMenudeki => 'U podizborniku';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Link zum Zurücksetzen an email gesendet. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Nepoznati korisnik';

  @override
  String get seninleEtkilesimeGecti => 'komunicirao s vama';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'DATUM: $formatDate(podaci[';
  }

  @override
  String get str1317Yas => '13 - 17 godina';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Možete dodati priču u svoju biblioteku klikom na gumb. Vaša knjižnica sastoji se od dva dijela: popisa za čitanje (priče koje ste spremili) i preuzimanja (priče koje ste preuzeli za izvanmrežno čitanje).';

  @override
  String get paraCekmeTalepleri => 'Zahtjevi za isplatu';

  @override
  String get silver1 => 'Srebro';

  @override
  String get basliksiz => 'BEZ NAZIVA';

  @override
  String get enCokBegenilenler => 'NAJVIŠE LIKE-a';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Pogreška trgovine: $response.greška';
  }

  @override
  String get tanitimlar => '🎬 Promocije';

  @override
  String get ortakYazarAraEkle => 'Pretraživanje i dodavanje koautora';

  @override
  String get yazarlikStudyosu => 'Studio za pisanje';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Pokušat ću diplomatski riješiti situaciju.';

  @override
  String get ozelLinkBasligi => 'Naslov prilagođene veze';

  @override
  String get okuyucuReaksiyonlariDuygu => 'REAKCIJE ČITATELJA (EMOCIJE)';

  @override
  String profileInitErrorE(Object e) {
    return 'Pogreška pokretanja profila: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Proces sponzoriranja nije mogao biti dovršen. Možda nema dovoljno sredstava.';

  @override
  String get hikayeyiYayinla => 'Objavite priču';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Zaustavna pogreška: $e';
  }

  @override
  String get yazarTavsiyesi => 'Preporuka autora';

  @override
  String get henuzBirOrtakYazar => 'Još nisu dodani koautori.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Pretplatom se upravlja putem App Storea. Automatski će se obnoviti osim ako se ne otkaže najmanje 24 sata prije datuma isteka.';

  @override
  String get maraton => 'maraton';

  @override
  String get characterdescription => 'opis karaktera';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Treba li lik ući u stari dvorac ili pobjeći u šumu?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Započnite razgovor slanjem prve poruke!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Imerzivne misterije i trileri prije spavanja';

  @override
  String get yayinlananHikayeler => 'Objavljene priče';

  @override
  String get newprofileimage => 'nova slika profila';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Korak $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Koristite opciju. Vaš će citat biti kreiran kao elegantan vizual s naslovnicom priče i možete ga podijeliti na društvenim mrežama.';

  @override
  String get cokDilliDuyuruSistemi => 'Višejezični sustav najava';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Podignite svoje iskustvo čitanja na višu razinu';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Priča • $stories(sljedbenici) Sljedbenici';
  }

  @override
  String get hizliAtlanan => '⚡ Brzo preskakanje';

  @override
  String get profilCodex => 'Profil - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Estetske teme za čitanje i pastelni načini';

  @override
  String usernameprofiledata(Object profileData) {
    return '- korisničko ime=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Postavke cijena rada';

  @override
  String get askinBinbirTonu => 'Tisuću nijansi ljubavi';

  @override
  String get fransizcaFr => 'francuski (FR)';

  @override
  String get kaldir => 'Ukloniti';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Prikaz: $lang / 5';
  }

  @override
  String get premiumprovider => 'premiumProvider';

  @override
  String get secenekA => 'Opcija A';

  @override
  String get incele => 'pregled';

  @override
  String get enviamosUmLinkDe =>
      'Enviamos um link de verificação para email. Verifique sua caixa de entrada (e pasta de spam) e clique no link.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Rasprave su područje foruma gdje članovi zajednice mogu objavljivati priče ili općenite teme. Možete stvarati objave, komentirati, lajkati i pridružiti se objavama drugih.';

  @override
  String get haftaninEnIyileri => 'NAJBOLJE TJEDNA';

  @override
  String get acikTema => 'Otvorite temu';

  @override
  String get turkiye => 'Turska';

  @override
  String get sesli => 'GLASNO';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Mislili ste da ste zarobljeni, ali našli ste se u naprednom podzemnom gradu...';

  @override
  String get ispremiumonly => 'isPremiumOnly';

  @override
  String get enAktifAksam => 'Najaktivniji: Večer';

  @override
  String get gezinmekIcinYonTuslari =>
      'Tipke sa strelicama / razmaknica za navigaciju';

  @override
  String get narrationBasariylaYuklendi => 'Naracija je uspješno učitana!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'korisnički_profili/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Pogreška odabira slike: $e';
  }

  @override
  String get topluSistemMesaji1 => 'GRUPA SUSTAVNA PORUKA';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'odlomci.$lastActiveParagraph.ispadanja';
  }

  @override
  String get zamanyolculugu => 'Putovanje kroz vrijeme';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Pogreška slušanja konfiguracije: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Oznaka dodana: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIJAGNOSTIKA] ProfileCheckWrapper -> Vraćanje skele za utovar';

  @override
  String get kullaniciDilDagilimi => '🌐 DISTRIBUCIJA NA KORISNIČKOM JEZIKU';

  @override
  String get hikayeninBirSonrakiBolumunde => 'Što se dalje događa u priči?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Možete se pridružiti sustavu pretplate autora i poslati svoju prijavu kako biste dobili podršku svojih čitatelja. Vašu će prijavu pregledati administratori.';

  @override
  String get bagimsizCody => 'Neovisni Cody';

  @override
  String konumHatasiE(Object e) {
    return 'Pogreška lokacije: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Još nema objavljenih odjeljaka za toplinsku kartu.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Veza za ponovno postavljanje lozinke poslana je na e-mail. Provjerite pristiglu poštu i mapu neželjene pošte.';

  @override
  String get yazmayaDevamEtmekIcin => 'Kliknite za nastavak pisanja';

  @override
  String get yorumunuBegendi => 'sviđa mi se tvoj komentar.';

  @override
  String get studyoAraclari => 'Studio alati';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Mrak dolazi, morate biti spremni.';

  @override
  String get turkce => '🇹🇷 Turski';

  @override
  String get yeniKoleksiyonOlustur => 'Stvori novu kolekciju';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'čestitamo! Pronašli ste izgubljeno blago duboko u šumi i postali bogati.';

  @override
  String get yazarAbonesi => 'AUTORSKI PRETPLATNIK';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Idite na stranicu profila korisnika kojeg želite blokirati i iz izbornika';

  @override
  String get ozelLinkUrl => 'URL prilagođene veze';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Pogreška provjere biblioteke: $e';
  }

  @override
  String get str1Bolum1 => 'dio 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Inicijalizacija Firebasea nije uspjela - preskakanje autentifikacije';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] citirao tvoj post: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'Posrednik — neka su svi sretni';

  @override
  String get turkceAhmetemel => 'turski (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Kodeksovi uvjeti korištenja i smjernice zajednice.';

  @override
  String get coinGelir => 'Novac i prihod';

  @override
  String get devamEtmekIcinRecord => 'Snimi\\za nastavak.';

  @override
  String get hazirlaniyor => 'Priprema se...';

  @override
  String get moderasyonBasvuru => 'UMJERENOST I PRIMJENA';

  @override
  String get codexAiLetsYou =>
      'Codex AI vam omogućuje razgovor s likovima iz priče pomoću umjetne inteligencije. AI (Codex AI 2B) model radi u potpunosti na vašem uređaju, ne zahtijeva internet, a vaši podaci nikada ne napuštaju vaš telefon. Pristupite chatu likova sa stranice s detaljima priče.';

  @override
  String get iniKesfet => 'Otkrij';

  @override
  String get platformIstatistikleri => 'Statistika platforme';

  @override
  String get charactername => 'Ime znaka';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Trajno izbrišite svoj račun. Ova se radnja ne može poništiti.';

  @override
  String get sadeceAbonelerIcin => 'Samo za pretplatnike';

  @override
  String get buyuBilgiGuctur => 'Magija — znanje je moć';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Neka poglavlja u pričama iz originalne serije mogu biti zaključana. Ove odjeljke možete otvoriti trošenjem novčića. Kada kliknete na zaključani odjeljak, prikazuje se potrebna količina novčića. Ako nemate dovoljno sredstava, posjetite Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Interesi i žanrovi';

  @override
  String get ozelAbonelikSistemiIle =>
      'Počnite zarađivati s posebnim sustavom pretplate.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Izrađeno pomoću Codexa';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Ukupno $sortedEntries.length Različiti jezik';
  }

  @override
  String get firstappearance => 'prvi izgled';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Nadahnjujući mnoštvo';

  @override
  String get toplamOkunma1 => 'UKUPNO ČITA';

  @override
  String get secenekEklenmemisYolKesik => 'Nema dodanih opcija (ćorsokak)';

  @override
  String get oGeceSokakLambalari1 =>
      'Ulična svjetla se te noći nisu gasila. Ali tama je bila oštrija nego ikada.';

  @override
  String get ask1 => 'ljubavi';

  @override
  String get hikayenizeCarpiciBirIsim => 'Dajte svojoj priči upečatljivo ime';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'POSEBNA PORUKA ZA $userName';
  }

  @override
  String get henuzBirBolumYok => 'Još nema poglavlja';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arapski';
  }

  @override
  String get mesajlarCodex => 'Poruke - Codex';

  @override
  String get kullaniciAdiHandle => 'Korisničko ime (@handle)';

  @override
  String get appStoreUzerinden => 'putem App Storea';

  @override
  String get anaKarakterler => 'GLAVNI LIKOVI';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost Novčić';
  }

  @override
  String get baslik => 'NASLOV *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Autor će sljedeće poglavlje napisati prema opciji s najviše glasova! ($poll.totalVotes glasova)';
  }

  @override
  String get efektlerUygulaniyor => 'Efekti se primjenjuju...';

  @override
  String get muzikManuelOlarakDurduruldu => 'Glazba je zaustavljena ručno.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Napišite kratak opis koji će privući čitatelje. Ovo je ogledni tekst za vašu priču...';

  @override
  String get hikayeTaslagaAlindi => 'Priča izrađena';

  @override
  String hataEmessage(Object e) {
    return 'Pogreška: $e.poruka';
  }

  @override
  String get motorBaslatilamadi => '(Motor se nije uspio pokrenuti)';

  @override
  String get icgudumeGuvenirim => 'Vjerujem svom instinktu';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Otključajte novčićem $coinCost';
  }

  @override
  String get kahramaninZihninden => 'IZ PAMETI JUNAČKE';

  @override
  String get enCokOkunanlar => 'NAJČITANIJI';

  @override
  String get birKullanici => 'korisnik';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Da! Kao autor, svojim poglavljima možete dodati glasovne bilješke. Čitatelji mogu slušati autorovu glasovnu bilješku dok čitaju poglavlje. Ova značajka jača vezu između čitatelja i pisca.';

  @override
  String get fransizcaFrancais => '🇫🇷 francuski (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Pogreška pri učitavanju konfiguracije: $e';
  }

  @override
  String get populerYazarlar => 'Popularni autori';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Pišite nove fikcije, režirajte poglavlja i povećajte svoje čitateljstvo.';

  @override
  String yorumHatasiE(Object e) {
    return 'Pogreška komentara: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Strastvene ljubavi, nezaboravni susreti i intenzivne emocije';

  @override
  String get premiumOnly => 'Samo Premium';

  @override
  String get seniEnIyiTanimlayan => 'Koja vas značajka najbolje definira?';

  @override
  String get uyeliginizAktif => 'Vaše članstvo je aktivno';

  @override
  String get cografiKonum => 'GEOGRAFSKI POLOŽAJ';

  @override
  String get kararNoktasi => 'TOČKA ODLUKE';

  @override
  String get example1WeekEarly =>
      'Primjer: 1 tjedan ranog pristupa poglavljima, prava na imenovanje likova...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Koristite lijevu ploču za početak slanja poruka ili otvaranje novog razgovora.';

  @override
  String get editorunVitrini => 'UREDNIČKI IZLOG';

  @override
  String get paylastiginBirSeyiBegendi =>
      'Sviđa mi se nešto što ste podijelili';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Ne možete komunicirati s ovim korisnikom.';

  @override
  String get str0Coin => '] ?? 0 KOVANICA';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count korisnika (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'zvati u pomoć';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Čarobna kraljevstva, zmajevi i legendarna putovanja';

  @override
  String get bolumBitirmeOrani => 'Stopa završetka odjela';

  @override
  String get yetersiz => 'NEDOVOLJNO';

  @override
  String get alintiBegeni => 'Citat/lajk';

  @override
  String get sonAktiviteler => 'NAJNOVIJE AKTIVNOSTI';

  @override
  String get codexOrijinal => 'KODEKS ORIGINAL';

  @override
  String get ingiltere => 'Engleska';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Povećajte svoju vjerodostojnost dobivanjem značke provjerenog autora.';

  @override
  String get gunlukOkuma => 'Dnevno čitanje';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Šaljite zanimljive obavijesti s emotikonima kako biste privukli korisnike u aplikaciju.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Dodajte anketu na kraj odjeljka gdje čitatelji mogu glasovati.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Pogreška izdvajanja teksta: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Izlazna pogreška: $e';
  }

  @override
  String get yasDagilimi => '🎂 DOBNA DISTRIBUCIJA';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Savjet za prihod: Vaša stopa konverzije je $conversionRate.toStringAsFixed(1)%! Cijena novčića po epizodi: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Provjera Premium statusa nije uspjela: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 RODNA DISTRIBUCIJA';

  @override
  String get birKullanici1 => 'Korisnik';

  @override
  String get henuzBirMesajlasmaGecmisi => 'Još nema povijesti slanja poruka.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'Pogreška slušatelja FCM-a: $e';
  }

  @override
  String get normalBolumUcreti => 'Normalna naknada za odjeljak';

  @override
  String get hikayeAciklamasiHenuzEklenmemis => 'Opis priče još nije dodan.';

  @override
  String get sesNetlestirme => 'Pojašnjenje glasa';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Pogreška odabira naslovne slike: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Dodaj u kolekciju';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Poslano!';
  }

  @override
  String get seviyeAtladin => 'PREŠLI STE NA VIŠI! 🎉';

  @override
  String get birGruptaHangiRolu => 'Koju ulogu imate u grupi?';

  @override
  String get finansMagaza => 'FINANCIJE I TRGOVINA';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Možete se prebacivati između noćnog i dnevnog načina rada pomoću preklopnog prekidača teme u izborniku ladice u gornjem desnom izborniku.';

  @override
  String get enCokTakipciliYazarlar => 'NAJPRAĆENIJI AUTORI';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.od(konteksta)!.stavak $AppLocalizations! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Poklonio je svoju ulogu!';

  @override
  String get firtinaHerSeyiYok =>
      'Oluja je uništila sve. Vi ste sada novi vladar ovog otoka...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Pročitajte ovu sjajnu interaktivnu priču u aplikaciji Codex: $storyTitle';
  }

  @override
  String get akisKayip => 'Protok i gubitak';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Pogreška dohvaćanja trenda: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'Još nije dodana nijedna biografija.';

  @override
  String get coinprice => 'coinPrice';

  @override
  String get sonYildizGemisi => 'Posljednji zvjezdani brod';

  @override
  String get iyiBirBaslikVe =>
      'Dobar naslov i sažetak privlače vašeg čitatelja 60% više. Pišite kratko i privlačno.';

  @override
  String get profileimg => 'ProfilImg';

  @override
  String get ozgurluk => 'sloboda';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Ako odete, vaša će registracija biti izbrisana. Jeste li sigurni?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Posebna premium značka pojavljuje se na vašem profilu i komentarima.';

  @override
  String get isvicre => 'Švicarska';

  @override
  String bolumDocid(Object doc) {
    return 'Odjeljak $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'NAJKOMENTIRANIJI';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Prvi koraci života na crvenom planetu.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Pogreška pri stvaranju chata: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Detaljnije kronike ili objašnjenja o ovom kraju još nema.';

  @override
  String get yukle => 'Upload';

  @override
  String get efsaneOlarakHatirlananBir => 'S herojem zapamćenim kao legenda';

  @override
  String get hataOlustu1 => 'Došlo je do pogreške:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Možete početi od nule ili postaviti svoju priču u nekoliko sekundi koristeći naš gotov predložak.';

  @override
  String get girisYapKayitOl => 'Prijava / Prijava';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Poruka primljena u prvom planu: $message.obavijest?.naslov';
  }

  @override
  String get odayiYenidenAdlandir => 'Preimenuj sobu';

  @override
  String get onemliBilgilendirme => '⚠️ VAŽNA INFORMACIJA';

  @override
  String get isimsizDugum => 'Čvor bez naziva';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ prije 30 mjeseci';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Sigurno ažurirajte zaporku svog računa.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Još nemate nikakvu povijest čitanja.\\nPočnite čitati priču!';

  @override
  String bolumI11(Object i) {
    return 'Odjeljak $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'RIZIČNA TOČKA NAPUŠTANJA';

  @override
  String get gizliGucSessizceHallederim =>
      'Skrivena moć - tiho se nosim s njom';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Kad ste otvorili oči, našli ste se na nepoznatom otoku. Pred tobom su dva puta...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Dobro došli, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Pogreška pri prijavi na Google: $e';
  }

  @override
  String get cikVeSil => 'Zatvori i izbriši';

  @override
  String get codexIkiAnaHikaye =>
      'Codex nudi dva glavna formata priče:\\n\\n• Normal Story: Pisanje poglavlja tradicionalnim stilom knjige.\\n• Chat Story: Priča u formatu poruka (dijalog u stilu WhatsApp-a).\\n\\nMožete dodavati, uređivati i objavljivati poglavlja u oba formata.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Mjesečna pretplata na Codex Premium pruža:\\n\\n• iskustvo bez oglasa\\n• 45 Codex kovanica svaki mjesec\\n• ekskluzivnu premium značku na vašem profilu i komentarima\\n\\nPretplatom se upravlja putem Google Playa.';

  @override
  String get twitterXKullaniciAdi => 'Korisničko ime za Twitter/X';

  @override
  String get bolumSayisi => 'Broj epizoda';

  @override
  String get kitaplikta => 'u knjižnici';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Navedite 2 različite odluke koje čitatelj može donijeti.';

  @override
  String get yazarOnaylariMaviTik => 'Odobrenje autora (plava kvačica)';

  @override
  String get yayinlananHikaye => 'OBJAVLJENA PRIČA';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Kliknite iznad da biste korisnicima koji otvore aplikaciju prikazali posebnu obavijest.';

  @override
  String get yayinlaniyor => 'Objavljivanje...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price Novčić/mjesec';
  }

  @override
  String get farkliHesaplaGirisYap => 'Prijavite se/odjavite s drugim računom';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Ova će poruka biti poslana svim korisnicima na platformi bez iznimke. Koristite pažljivo.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Vrijeme ističe. Hoćemo li pronaći istinu?';

  @override
  String get yazarStudyosu1 => 'WRITER STUDIO';

  @override
  String get secki => 'ODABIR';

  @override
  String get danismanPlanYaparim => 'Konzultant — pravim planove';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Kad sam stajao na posljednjem rubu svemira, više nije bilo ničega na što bih se mogao osvrnuti. Samo šapat i blistava uspomena.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Pogreška prijenosa glasovnog zapisa: $e';
  }

  @override
  String get herTurluSoruVe => 'Za sva pitanja i prijedloge';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Lagana kiša i lofi ritam sinkronizirani s čitačima u tihoj sobi';

  @override
  String get profilCodex1 => '- Profil - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Pogreška reprodukcije glazbe: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Dodirnite ikonu komentara na dnu zaslona za čitanje da biste napisali komentar o poglavlju. Također možete odabrati odlomak da biste ostavili ugrađeni komentar izravno na taj određeni odjeljak.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Jučer $DateFormat.Hm().format(datum)';
  }

  @override
  String get gozDinlendirmeMaviIsik =>
      '👁 Odmor za oči (filtar plave svjetlosti)';

  @override
  String get podcastTarzi => 'stil podcasta';

  @override
  String get tumHikayeler => 'Sve priče';

  @override
  String get baslangic => 'Start';

  @override
  String get kararAnketiEkle => 'Dodaj anketu o odluci';

  @override
  String get buttonInTheBottom =>
      'gumb u donjem izborniku za stvaranje nove priče. Dodajte naslov, naslovnu sliku, kategoriju, oznake i informacije o liku. Zatim odaberite između';

  @override
  String get dileGoreBildirimGonder => 'POŠALJI OBAVIJEST PO JEZIKU';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Kliknite priču na početnoj stranici ili u odjeljku Istraži. Na stranici s detaljima priče';

  @override
  String get oGeceSokakLambalari2 =>
      'Ulična svjetla se te noći nisu gasila. Ali tama je bila oštrija nego ikad...';

  @override
  String get interaktif => 'interaktivni';

  @override
  String get codexYazari => 'Autor kodeksa';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Pogreška pri čitanju Swipes (Provjerite pravila): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Pretplatom na ovog autora dobivate pristup ekskluzivnim epizodama, sadržaju iza scene i privilegijama zajednice autora.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.prije sat vremena';
  }

  @override
  String get comez => 'početnik';

  @override
  String get introduceTuCorreoPara =>
      'Introduce tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'Obavijest prema jeziku';

  @override
  String get topluAlimdaBolumUcreti => 'Naknada za odjeljak za skupnu kupnju';

  @override
  String get fotograf => 'fotografija';

  @override
  String get donusumOrani => 'Stopa pretvorbe';

  @override
  String get kategoriSecin => 'Odaberite kategoriju';

  @override
  String get netGelirYazaraKalan => 'Neto prihod (ostatak autoru)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'U poglavljima sa audio naracijom otvara se premium audio player. Nudi značajke kao što su praćenje teksta u stilu karaoka, ekvilajzer, označavanje, kontrola brzine, mjerač vremena za spavanje i preuzimanja.';

  @override
  String get geceOkumalari => 'Noćna čitanja';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'Na vašem profilu i komentarima pojavljuje se ekskluzivna značka.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'Ova priča je besplatna. Promijenite opcije cijena u postavkama da biste počeli zarađivati ​​novčiće.';

  @override
  String get kullaniciDuzeltildi => '] korisnik ispravio.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Ovdje je sve puno drugačije nego što se čini...';

  @override
  String get genelBakis => 'PREGLED';

  @override
  String countKisi(int count) {
    return '$count ljudi';
  }

  @override
  String hataE1(Object e) {
    return 'Pogreška: $e';
  }

  @override
  String get secenekB => 'Opcija B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:rekao|pitao je|vikao|šaputao|rekao)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODEX COIN';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins su virtualna valuta unutar aplikacije. Možete ih zaraditi:\\n\\n• Svakodnevnom prijavom\\n• Čitanjem priča\\n• Odlaskom\\n• Zarađivanjem znački za postignuća\\n• Visokim rangiranjem na ploči s najboljim rezultatima\\n\\nTakođer možete kupiti novčiće u Coin Storeu putem Google Playa.';

  @override
  String get yonetDuzenle => 'Upravljanje i uređivanje';

  @override
  String get sonSoruSeninHikyen =>
      'Posljednje pitanje: Kako bi vaša priča trebala završiti?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Možete započeti čitanje pritiskom na gumb. Možete promijeniti veličinu teksta, font, prored i temu za čitanje (svijetlo, tamno, sepija, papir) na zaslonu za čitanje.';

  @override
  String get tamamlandi1 => 'dovršeno';

  @override
  String get takipciler => 'sljedbenici';

  @override
  String get dugum => 'čvor';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Pridružite nam se da napišete svoju priču, razgovarate sa zajednicom i više.';

  @override
  String get premiumEserinizBulunmuyor => 'Nemate Premium rad';

  @override
  String get huzun => '#tuga';

  @override
  String get buyukSavaslarVeZaferler => 'Velike bitke i pobjede';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIJAGNOSTIKA] ProfileCheckWrapper -> Vraćanje CompleteProfileScreen';

  @override
  String get takipEt => 'PRATI';

  @override
  String get noPremiumStoriesYet => 'Još nema premium priča';

  @override
  String get turkceTr => 'turski (TR)';

  @override
  String get islemler => 'Transakcije';

  @override
  String get dengeliOkuma => 'URAVNOTEŽENO ČITANJE';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Prate nas sjene prošlosti...';

  @override
  String get ortKalmaSuresi => 'Prosj. Duljina boravka';

  @override
  String get kufur1 => 'psovanje1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Odjeljak: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Podržite ovog autora da stvori bolje priče i stvori nove svjetove! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Povežite svoju s objavljenom svojom pričom.';

  @override
  String get aktifKullanicilarGorecek => 'Aktivno (korisnici će vidjeti)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders čita u ovom odjeljku';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Otkrijte - Codex';
  }

  @override
  String get butonunaTiklayin => 'Pritisnite gumb.';

  @override
  String get sanaAnlatmamGerekenBuyuk => 'Imam veliku tajnu da ti kažem... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount osoba trenutno čita ovu priču s vama';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Rasprave - Kodeks';
  }

  @override
  String get channelNameOnProfile => 'Naziv kanala na profilu';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Pogreška početne poruke: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'AKTIVNI SATI ZA ČITANJE U DANU';

  @override
  String get profilimCodex => 'Moj profil - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Klikom na , možete vidjeti sve priče koje ste pročitali, posljednju epizodu koju ste prekinuli i svoje vrijeme čitanja.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIJAGNOSTIKA] ProfileCheckWrapper -> Vraćanje glavnog zaslona!';

  @override
  String get bunuOkuyanlarSunuDa => 'Ljudi koji ovo čitaju također čitaju ovo';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Ovdje upravljajte objavama koje se pojavljuju kada korisnici otvore aplikaciju ili web stranicu, njihovim trajanjem i stopama pregleda/klikova.';

  @override
  String get banaGercektenGuveniyorMusun => 'Vjeruješ li mi stvarno?';

  @override
  String get yazaski => 'SummerLove';

  @override
  String get kagit1 => 'papir';

  @override
  String get chaptersWithAudioNarration =>
      'Poglavlja s audio naracijom otvaraju vrhunski audio player koji sadrži praćenje teksta u stilu karaoka, ekvilizator, označavanje, kontrolu brzine, mjerač vremena za spavanje i opcije preuzimanja.';

  @override
  String get isimsizEser => 'Djelo bez naziva';

  @override
  String get henuzHikayeBulunamadi => 'Još nije pronađena nijedna priča';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Istražite - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Zvuk koji čujete kada zatvorite oči zapravo je tihi vrisak prošlosti.';

  @override
  String get kullaniciYok => 'Nema korisnika!';

  @override
  String get str1824Yas => '18 - 24 godine';

  @override
  String get yorumOrani => 'Stopa komentara';

  @override
  String get isimsizKitap => 'Knjiga bez naslova';

  @override
  String get muzikJustaudioIleBaslatildi => 'Glazba je započela s just_audio.';

  @override
  String get terkNoktasi => '🔴 Točka napuštanja';

  @override
  String get italya => 'Italija';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Kovanice';
  }

  @override
  String get sistemYapilandirma => 'SUSTAV & KONFIGURACIJA';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinutes prije nekoliko minuta';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'Što radiš u slobodno vrijeme?';

  @override
  String get ara => 'Traži...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours prije sati';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Kovanice';
  }

  @override
  String get acilisPopupDuyurulari => 'Otvaranje skočnih najava';

  @override
  String get zorBirKararVermek =>
      'Morate donijeti tešku odluku. Što god radiš?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] svidjelo se nešto što ste podijelili.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin => 'Neka otvori tajna vrata u dvorcu';

  @override
  String get sistemMesaji => 'Poruka sustava';

  @override
  String get codex => 'Kodeks ✨';

  @override
  String get hedefDil => 'Ciljni jezik';

  @override
  String get ozet => 'SAŽETAK';

  @override
  String get satislar => 'PRODAJA';

  @override
  String get odemeler => 'PLAĆANJA';

  @override
  String get magaza => 'TRGOVINA';

  @override
  String get belirtmekIstemiyorum => 'Radije neću reći';

  @override
  String get sohbetEt => 'Razgovarajte';

  @override
  String get begeni => 'Sviđa mi se';

  @override
  String get yeniYanit => 'Novi odgovor';

  @override
  String get konumIzniReddedildi => 'Dopuštenje za lokaciju odbijeno';

  @override
  String get harikaBirHikayeYaz => 'Napišite sjajnu priču!';

  @override
  String get paylas => 'Podijelite';

  @override
  String get yolunSonuBelirsiz => 'Neizvjestan je kraj puta...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar => 'Zarada, kupnja i obaveze';

  @override
  String get codexWrapped1 => 'Kodeks zamotan';

  @override
  String get memberAddedSuccessfully => 'Član je uspješno dodan!';

  @override
  String get addMember => 'Dodaj člana';

  @override
  String get searchByUsername => 'Traži po korisničkom imenu...';

  @override
  String get shareChannel => 'Podijeli kanal';

  @override
  String get addMembers1 => 'Dodajte članove';

  @override
  String get editChannel1 => 'Uredi kanal';

  @override
  String get deleteChannel => 'Izbriši kanal';

  @override
  String get thisActionCannotBeUndone => 'Ova se radnja ne može poništiti';

  @override
  String get deleteChannel1 => 'Izbrisati kanal?';

  @override
  String get leaveChannel => 'Napusti kanal';

  @override
  String get youWillNoLongerReceiveMessages => 'Više nećete primati poruke';

  @override
  String get leaveChannel1 => 'Napustiti kanal?';

  @override
  String get inviteOthersToJoin => 'Pozovite druge da se pridruže';

  @override
  String get channelId => 'ID kanala';

  @override
  String get channelIdCopiedToClipboard => 'ID kanala kopiran u međuspremnik';

  @override
  String get channelOwner => 'VLASNIK KANALA';

  @override
  String get roomManagement => 'UPRAVLJANJE SOBAMA';

  @override
  String get changePassword1 => 'Promjena lozinke';

  @override
  String get detayPaneli => 'Ploča s detaljima';

  @override
  String get dilLanguage => 'Jezik';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Sustav popravka';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Napišite upečatljivu rečenicu ili citat kako biste privukli čitatelje.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Možete dodati kratki podnaslov ili kontekst.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Prenesite prilagođenu pozadinsku fotografiju ili prilagodite gradijente boja.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'Dajte svojoj priči upečatljivo ime';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Posjedujem autorska prava na ovu priču.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Ova priča sadrži sadržaj za odrasle.';

  @override
  String get codexOriginals1 => 'Izvornici Codexa';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Najčitanije priče i priče o kojima se raspravlja u zajednici';

  @override
  String get enCokOkunan10Hikaye => 'Top 10 najčitanijih priča';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Magija, avantura, škola i impresivni svemiri';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Skriveni dragulji visoke ocjene koji čekaju da budu otkriveni';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Upravljajte sigurnošću svog računa i korisničkim postavkama.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Zaradite na svojim djelima, nadogradite status autora i pridružite se događajima.';

  @override
  String get toplulukEtkinlikler => 'Zajednica i događaji';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Pravila platforme, uvjeti korištenja i pravila privatnosti.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Pristupite alatima za upravljanje sustavom, moderiranje, financije i izlaganje.';

  @override
  String get kutuphane => 'Knjižnica';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'Napravite roman ili priču';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Ovaj kanal je za upozorenja unutar aplikacije.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Šalje obavijesti o emojijima na temelju jezika uređaja.';

  @override
  String get addPeopleToRoom => 'Dodajte osobe u sobu';

  @override
  String get searchMembers1 => 'Traži članove';

  @override
  String get noAccessibleMembersFound => 'Nema dostupnih članova.';

  @override
  String get roomName => 'Naziv sobe';

  @override
  String get categoryName => 'Naziv kategorije';

  @override
  String get voiceRoomFree => 'Glasovna soba (besplatno)';

  @override
  String get imageUrlOptional => 'URL slike (nije obavezno)';

  @override
  String get perdePitch => 'Pitch';

  @override
  String get syncStats => 'Sinkronizacija statistike';

  @override
  String get shareToChannel => 'Dijeli na kanalu';

  @override
  String commentCountYorum(int count) {
    return '$count Komentari';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Priče • $stories Sljedbenici';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Izrađeno pomoću Codexa';
  }

  @override
  String priceCoinAy(String price) {
    return '$price Kovanice mjesečno';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes min';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Riječi';
  }

  @override
  String durumStatus(String status) {
    return 'STATUS: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'VELIČINA LOGOTIPA: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'DATUM: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Upišite oznaku i pritisnite Enter';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Upišite naziv znaka i pritisnite Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Ekskluzivna serija koju možete čitati samo na Codexu';

  @override
  String codexWrappedYear(String year) {
    return 'Kodeks omotan $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 Kodeks omotan $year';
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
    return 'Ja sam $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ Sustav popravljen: $result';
  }

  @override
  String get varsayilan => 'ZADANO';

  @override
  String get ornBolum4tenDiyalog =>
      'Npr., nezaboravan dijalog iz 4. poglavlja...';

  @override
  String get profilFotografiSubtitle =>
      'Kružni avatar koji će se pojaviti u vašim pričama i komentarima.';

  @override
  String get kapakFotografiSubtitle =>
      'Široki vizualni prikaz na vrhu vašeg profila. Preporučeno: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName vam je poklonio poglavlje \"$senderName\"!';
  }

  @override
  String get birOkur => 'Čitatelj';

  @override
  String get codysStudyo => 'CODY\'S STUDIO';

  @override
  String get yeniCodysTeaserOlustur => 'Napravite novi Codyjev teaser';

  @override
  String get codysYayinla => 'Objavi Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Objavite Codyjev teaser na Exploreu';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Veza priče (nije obavezno)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Povežite svoj Codyjev teaser s jednom od svojih objavljenih priča.';

  @override
  String get alintiTeaserMetni => '2. Citat i tekst zadirkivanja';

  @override
  String get yazarNotuAciklama => '3. Bilješka o autoru / opis (nije obavezno)';

  @override
  String get gorselDegradeTasarimi => '4. Vizualni i gradijentni dizajn';

  @override
  String get bagimsizCodys => 'Neovisni Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Nemate nijednu objavljenu priču. Codyjeve možete objaviti i samostalno.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Morate se prijaviti da biste podijelili Cody\'s.';

  @override
  String get codysBasariylaYayinlandi => 'Cody je uspješno objavljen! 🎉';

  @override
  String get codysOlusturCodex => 'Stvorite Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Jeste li sigurni da želite izbrisati čvor \"$title\"?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" izbrisano.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Pročitajte ovu nevjerojatnu interaktivnu priču u aplikaciji Codex: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Napišite kratak opis kako biste privukli čitatelje. Ovo je ogledni tekst za vašu priču...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Lozinka se ne može stvoriti: $error';
  }

  @override
  String get buradanBaslaUst => '1. POČNITE OVDJE';

  @override
  String get hikayeSonuUst => 'KRAJ PRIČE';

  @override
  String get kararNoktasiUst => 'TOČKA ODLUKE';

  @override
  String get son => 'Kraj';

  @override
  String get eksik => 'Nedostaje';

  @override
  String get baslikZorunlu => 'NASLOV *';

  @override
  String get kategoriZorunlu => 'KATEGORIJA *';

  @override
  String get dilZorunlu => 'JEZIK *';

  @override
  String get hedefKitle => 'CILJNA PUBLIKA';

  @override
  String get kapakResmiUst => 'NASLOVNA SLIKA';

  @override
  String get orijinal => 'Izvornik';

  @override
  String get isimsizHikaye => 'Priča bez naslova';

  @override
  String get azOnce => 'Upravo sada';

  @override
  String get begen => 'Sviđa mi se';

  @override
  String get yorum => 'Komentirajte';

  @override
  String get hediye => 'Poklon';

  @override
  String get geri => 'natrag';

  @override
  String get yetiskin => 'zrelo';

  @override
  String get karakterler => 'Likovi';

  @override
  String get evet => 'da';

  @override
  String get hayir => 'br';

  @override
  String get genel => 'generalno';

  @override
  String get detaylar => 'pojedinosti';

  @override
  String get ayarlar => 'postavke';

  @override
  String get yeniHikayeOlustur => 'Stvorite novu priču';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Definirajte osnovne informacije svoje priče';

  @override
  String get anonim => 'Anonimno';

  @override
  String get bolumlerUpper => 'POGLAVLJA';

  @override
  String get yazarUpper => 'AUTOR';

  @override
  String get yorumlarUpper => 'KOMENTARI';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'INTERAKTIVNO';

  @override
  String get goruntulenmeStat => 'Pogledi';

  @override
  String get begeniStat => 'sviđanja';

  @override
  String get yorumStat => 'Komentari';

  @override
  String get kelimeStat => 'Riječi';

  @override
  String get okumaStat => 'Čitaj vrijeme';

  @override
  String get yayinTarihiLabel => 'Datum objave';

  @override
  String get durumLabel => 'Status';

  @override
  String get dilLabel => 'Jezik';

  @override
  String get telifLabel => 'Autorska prava';

  @override
  String get hedefKitleLabel => 'Ciljna publika';

  @override
  String get kelimeSuffix => 'riječi';

  @override
  String get dakikaSuffix => 'min';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return 'Poglavlje $number';
  }

  @override
  String get badgeOriginal => 'ORIGINAL';

  @override
  String get readsCountSuffix => 'čita';

  @override
  String get likesCountSuffix => 'sviđanja';

  @override
  String get collectionNightReadsTitle => 'Noćna čitanja';

  @override
  String get collectionNightReadsSubtitle =>
      'Imerzivne misterije i trileri prije spavanja';

  @override
  String get collectionEpicWorldsTitle => 'Epski svjetovi';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Čarobna kraljevstva, zmajevi i legendarna putovanja';

  @override
  String get collectionHeartbeatTitle => 'Otkucaji srca';

  @override
  String get collectionHeartbeatSubtitle =>
      'Strastvene romanse, nezaboravni susreti i intenzivne emocije';

  @override
  String get tagTrailers => '🎬 Traileri';

  @override
  String get tagAudio => '🎙️ Audio';

  @override
  String get tagNewDiscoveries => '✨ Nova otkrića';

  @override
  String get startCodysFeed => 'Pokrenite Codyjev feed';

  @override
  String get firstChapter => 'Poglavlje 1';

  @override
  String get untitledBook => 'Knjiga bez naslova';

  @override
  String get tagGlobal => 'Globalno';

  @override
  String get enYeni => 'Najnoviji';

  @override
  String get sonuc => 'Rezultati';

  @override
  String get aboutUs => 'O nama';

  @override
  String get rules => 'Pravila zajednice';

  @override
  String get contact => 'Kontakt i podrška';

  @override
  String get legalNotice => 'Pravna obavijest';

  @override
  String get aboutUsTitle => 'O Codexu';

  @override
  String get aboutUsContent =>
      'DOBRO DOŠLI U CODEX - BUDUĆNOST DIGITALNOG PRIPOVIJEĐANJA\n\n1. TKO SMO MI\nCodex je interaktivna platforma za čitanje priča i kreativno pisanje nove generacije namijenjena čitateljima i autorima diljem svijeta. Spajamo impresivan vizualni dizajn, mehaniku odabira naracije temeljenu na granama, rasprave zajednice i monetizaciju kreatora u besprijekorno iskustvo na više platformi dostupno na webu, iOS-u i Androidu.\n\n2. INTERAKTIVNO ISKUSTVO ČITANJA\n- Izbori čitatelja: oblikujte priču na ključnim točkama spajanja i istražite alternativne završetke.\n- Cody Short Quotes: Otkrijte zadivljujuće trenutke priče, citate i zadirkivanja izrađene s prilagođenim karticama gradijenta.\n- Audio i naracija: slušajte priče s bogatim zvukom naracije i impresivnom reprodukcijom zvučnog zapisa.\n- Rasprave uživo i komentari u liniji: Povežite se s kolegama čitateljima odmah unutar odlomaka poglavlja.\n\n3. ZA PISCE I KREATORE\n- Monetizacija kreatora: zaradite prihod od svojih priča putem premium zaključavanja poglavlja, napojnica čitatelja i ekskluzivnih autorskih pretplata.\n- Creator Studio: Nacrtajte priče, upravljajte tablicama znakova, postavite čvorove grana, pratite analitiku i prilagodite cijene otključavanja poglavlja.\n- Značke provjerenog autora: izgradite ugled, steknite vidljivost na popularnim reklamnim pločama i povucite zaradu izravno na svoj bankovni račun.\n\n4. GLOBALNA DOSTUPNOST\nCodex je lokaliziran na 60 globalnih jezika s trenutnim prijevodom i responzivnim web dizajnom, osnažujući pripovjedače i čitatelje na svim kontinentima.\n\nMisija: Osnažiti svaki glas da ispriča svoju priču i pružiti čitateljima bezgranične svjetove koji uranjaju u svijet.';

  @override
  String get communityRulesTitle => 'Smjernice zajednice i pravila o sadržaju';

  @override
  String get communityRulesContent =>
      'CODEX SMJERNICE ZAJEDNICE I POLITIKA SADRŽAJA\nZadnje ažuriranje: 2026\n\n1. POŠTOVANJE I SIGURNOST\nCodex je gostoljubiva zajednica za kreativno izražavanje. Zadržavamo nultu toleranciju za:\n- Uznemiravanje, maltretiranje, prijetnje ili govor mržnje usmjeren na rasu, etničku pripadnost, vjeru, invaliditet, spol ili seksualnu orijentaciju.\n- Doxxing, dijeljenje privatnih osobnih podataka ili lažno predstavljanje drugih pojedinaca ili kreatora.\n\n2. INTELEKTUALNO VLASNIŠTVO I IZVORNO DJELO\n- Zadržavate 100% svojih prava intelektualnog vlasništva za originalne priče objavljene na Codexu.\n- Plagijat, kopiranje, prevođenje bez izričitog dopuštenja ili učitavanje djela zaštićenih autorskim pravom strogo je zabranjeno.\n- Ponovljeno kršenje autorskih prava rezultira trajnom obustavom računa i uklanjanjem sadržaja.\n\n3. SADRŽAJ ZA ZRELE I OSJETLJIVE\n- Priče koje sadrže teme za odrasle (nasilje, eksplicitna ljubav, psihološki trileri) moraju biti pravilno označene oznakom 18+ za odrasle nakon objavljivanja.\n- Neoznačeni eksplicitni sadržaj ili sadržaj koji šteti maloljetnicima bit će odmah trajno izbrisan.\n\n4. POŠTENO KORIŠTENJE I PONAŠANJE U ZAJEDNICI\n- Ne šaljite neželjenu poštu odjeljcima komentara, pločama za raspravu ili popisima za čitanje promotivnim vezama ili nerelevantnim sadržajem.\n- Manipulacija metrikom čitanja, umjetno povećanje glasova ili botiranje računa strogo je zabranjeno.';

  @override
  String get contactUsTitle => 'Centar za kontakt i pomoć';

  @override
  String get contactUsContent =>
      'TREBATE POMOĆ ILI IMATE PITANJA? MI SMO TU ZA VAS\n\n1. SLUŽBENA E-PORUKA ZA PODRŠKU\nZa tehničku pomoć, upite o računu, pitanja o plaćanju/novčaniku ili općenite povratne informacije:\n- E-pošta: hello@codexstories.com\n- Tipično vrijeme odgovora: unutar 24-48 radnih sati.\n\n2. PODRŠKA AUTORU I PROVJERI\nAko ste pisac koji se prijavljuje za status provjerene značke, partnerstvo s prihodima od pretplate ili upite o ugovoru:\n- Prefiks retka predmeta: [Podrška autoru] ili [Zahtjev za potvrdu]\n- Pošaljite na: hello@codexstories.com\n\n3. OBAVIJESTI O AUTORSKIM PRAVIMA I DMCA UKLANJANJU\nAko smatrate da sadržaj na Codexu krši vaša autorska prava, navedite:\n- Identifikacija djela zaštićenog autorskim pravom.\n- URL/link materijala koji krši autorska prava.\n- Dokaz o vlasništvu i kontakt podaci.\n- Pošaljite na: hello@codexstories.com s predmetom [DMCA obavijest].\n\n4. DRUŠTVENO I ZAJEDNICA\nPratite naše službene kanale za ažuriranja platforme, natjecanja u pisanju i izazove u čitanju.';

  @override
  String get legalDisclosureFullContent =>
      'PRAVNE INFORMACIJE, POLITIKA MONETIZACIJE I ODRICANJE OD ODGOVORNOSTI\nZadnje ažuriranje: 2026\n\n1. EKONOMIJA DIGITALNIH KOVANICA\n- Novčići kupljeni unutar Codexa virtualna su roba unutar aplikacije koja se koristi isključivo za otključavanje premium poglavlja, savjete autorima i pristup ekskluzivnom sadržaju.\n- Virtualni novčići nemaju gotovinski ekvivalent i ne mogu se vratiti niti prenijeti izvan platforme.\n\n2. ZARADA I ISPLATA KNJIGAŠA\n- Provjereni pisci koji zarađuju novčiće putem zaključanih poglavlja, pretplatničkih propusnica i napojnica mogu zatražiti fiat isplate putem Writer Walleta.\n- Zahtjevi za isplatu podliježu minimalnim pragovima za isplatu, standardnoj provjeri obrade i regionalnim poreznim propisima.\n\n3. NAKNADA ZA PLATFORMU I OPERATIVNI TROŠKOVI\n- Codex zadržava standardnu naknadu za platformu koja pokriva infrastrukturu poslužitelja, pohranu podataka u oblaku, provizije procesora plaćanja i kontinuirano održavanje značajki.\n\n4. ODRICANJE OD ODGOVORNOSTI\n- Sve priče, komentari i rasprave koje su generirali korisnici predstavljaju isključivo stavove svojih autora.\n- Codex ne jamči da će usluga biti neprekinuta ili bez grešaka, ali teži maksimalnoj pouzdanosti i cjelovitosti podataka.';

  @override
  String get webGuestBannerText =>
      'Molimo prijavite se kako biste čitali priče i poglavlja o Codexu.';

  @override
  String get storyPricingSettings => 'Postavke cijene priče';

  @override
  String get manageStory => 'Upravljati';

  @override
  String get notificationsSeoDesc =>
      'Centar za obavijesti i povratne informacije Codexa.';

  @override
  String get notificationsSubtitle =>
      'Aktivnost na vašim pričama, interakcije čitanja i objave zajednice';

  @override
  String get markAllReadSuccess => 'Sve obavijesti označene kao pročitane.';

  @override
  String get supportAndFeedback => 'Podrška i povratne informacije';

  @override
  String get noNotificationsYet => 'Još nema obavijesti.';

  @override
  String get contactCodexTeam => 'Kontaktirajte Codexov tim';

  @override
  String get contactCodexTeamDesc =>
      'Podijelite s nama svoje povratne informacije, ideje o značajkama ili tehničke probleme.';

  @override
  String get feedbackSentSuccess =>
      'Vaša povratna informacija je uspješno poslana. Hvala!';

  @override
  String get loginToViewNotifications =>
      'Prijavite se kako biste vidjeli svoje obavijesti';

  @override
  String get leaderboardSeoDesc =>
      'Codex Leaderboard: Pisci na vrhu ljestvice, popularna djela i najaktivniji čitatelji.';

  @override
  String get leaderboardSubtitle =>
      'Vrhunski pisci, djela u trendu i najaktivniji čitatelji na Codexu';

  @override
  String get metricReads => 'čita';

  @override
  String get liste => 'Popis';

  @override
  String get alinti => 'Citat';

  @override
  String get kategorilerVeKanallar => 'Kategorije i kanali';

  @override
  String get tartismaBaslatAciklama =>
      'Podijelite svoje misli sa zajednicom, postavljajte pitanja ili raspravljajte o teorijama.';

  @override
  String get reklamKoduHtmlScript =>
      'Oglasni kôd (HTML / skripta / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'brzo objaviti';

  @override
  String get gundemdekiKonular => 'Teme u trendu';

  @override
  String get ilkTartismayiSenBaslat =>
      'Ovdje još nije otvorena nijedna tema. Budite prvi koji će započeti raspravu!';

  @override
  String get etiketEkleHint => 'Dodajte oznake (npr. #fantasy, #characters)...';

  @override
  String get tartismaIcerigi => 'Sadržaj rasprave';

  @override
  String get hikayeBagla => 'Priloži priču';

  @override
  String get reklamKoduHint =>
      'Ovdje zalijepite svoj <script>...</script> ili <ins class=\'adsbygoogle\'>...</ins> kod';

  @override
  String get inceleDetay => 'Istražite';

  @override
  String get sohbetlerdeAra => 'Traži u chatovima...';

  @override
  String get bannerBaslik => 'Naslov natpisa';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Omogućuje položaje nativnih i skriptiranih oglasa na web-mjestu.';

  @override
  String get saatOnce => 'prije nekoliko sati';

  @override
  String get lutfenBirBaslikGirin => 'Unesite naslov';

  @override
  String get sponsorlu => 'Sponzorirano';

  @override
  String get sponsorluIcerik => 'Sponzorirani sadržaj';

  @override
  String get gorsel => 'Slika';

  @override
  String get kanallardaAra => 'Traži u kanalima...';

  @override
  String get sen => 'ti';

  @override
  String get tartismaBasariylaOlusturuldu => 'Rasprava je uspješno objavljena!';

  @override
  String get oku => 'čitati';

  @override
  String get tartismaIcerikHint => 'Što mislite? Ovdje napišite detalje...';

  @override
  String get hikayeSec => 'Odaberite priču';

  @override
  String get tartismaBasligiHint =>
      'Napišite upečatljiv naslov koji sažima glavnu temu...';

  @override
  String get sponsorluIcerikAciklama =>
      'Odabrane preporuke i najave izdavača za našu zajednicu.';

  @override
  String get baglantiPanoyaKopyalandi => 'Veza je kopirana u međuspremnik!';

  @override
  String get haftaninYazarlari => 'Pisci tjedna';

  @override
  String get egik => 'kurziv';

  @override
  String get birHataOlustu => 'Došlo je do pogreške';

  @override
  String get teoriVeInceleme => 'Teorija i pregled';

  @override
  String get yenile => 'Osvježi';

  @override
  String get gorselEkle => 'Dodaj sliku';

  @override
  String get ayarlarBasariylaKaydedildi => 'Postavke su uspješno spremljene!';

  @override
  String get lutfenBirIcerikGirin => 'Unesite sadržaj rasprave';

  @override
  String get yazarlarYukleniyor => 'Učitavanje pisaca...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Prilagođene postavke bannera sponzora/promocije';

  @override
  String get sonucBulunamadi => 'Nema rezultata';

  @override
  String get ornekBannerAciklama =>
      'npr.: Otkrijte našu novu fantasy seriju odmah!';

  @override
  String get yeniBirTartismaBaslat => 'Započnite novu raspravu';

  @override
  String get iptal => 'Odustani';

  @override
  String get dakikaOnce => 'prije nekoliko minuta';

  @override
  String get mesajlar => 'Poruke';

  @override
  String get toplulukKurallariKisa =>
      'Koristite jezik poštovanja, upozoravajte na spojlere i poštujte autorska prava.';

  @override
  String get ornekBannerBaslik => 'npr.: Istaknuta knjiga tjedna';

  @override
  String get birKanalSecin => 'Odaberite kanal';

  @override
  String get reklamAyarlariniKaydet => 'Spremi postavke oglasa';

  @override
  String get bannerHedefBaglanti => 'Ciljna veza bannera (URL)';

  @override
  String get kanallar => 'Kanali';

  @override
  String get reklamlariEtkinlestir => 'Omogući oglase';

  @override
  String get tartismaBasligi => 'Naslov rasprave';

  @override
  String get kalin => 'Podebljano';

  @override
  String get hikayeAraHint => 'Pretraži naslov priče ili autora...';

  @override
  String get bagliHikaye => 'Priložena priča';

  @override
  String get yeniBirSohbetBaslatin =>
      'Pretražite ili upotrijebite gumb za novu poruku da započnete razgovor s čitateljem ili piscem.';

  @override
  String get tartismayiYayinla => 'Objavi raspravu';

  @override
  String get profil => 'Profil';

  @override
  String get yazarlikTavsiyesi => 'Savjeti za pisanje';

  @override
  String get kod => 'Šifra';

  @override
  String get reklamYonetimi => 'Upravljanje oglasima';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Podijelite svoje misli, teorije ili pitanja sa zajednicom...';

  @override
  String get reklamYonetimiAciklama =>
      'Konfigurirajte oglasne i sponzorske prostore na web stranici.';

  @override
  String get toplulukKurallari => 'Smjernice zajednice';

  @override
  String get hikayeHakkinda => 'O Priči';

  @override
  String get bannerAciklama => 'Opis natpisa';

  @override
  String get bannerGorselUrl => 'URL slike natpisa';

  @override
  String get direktMesajlar => 'Izravne poruke';

  @override
  String get kesfet => 'Istražite';

  @override
  String get birSohbetSecin => 'Odaberite Chat';

  @override
  String get pulseSixtyLanguagesLiterature => 'Književnost na 60 jezika';

  @override
  String get pulseAudioStoriesAndNarration => 'Audio priče i naracija';

  @override
  String get pulseInteractiveAndCoAuthored => 'Interaktivno i višeautorsko';

  @override
  String get pulseWriterAndReaderClubs => 'Klubovi pisaca i čitatelja';

  @override
  String get appleSignInAdminTitle => 'Prijava s Appleom';

  @override
  String get appleSignInAdminSubtitle =>
      'Prikažite ili sakrijte opciju Prijavi se s Appleom za web i mobilne korisnike.';

  @override
  String get secureAuthNote =>
      'Sigurna i šifrirana prijava • Vaša privatnost je zaštićena';

  @override
  String get kitapKulubu => 'Klub knjiga';

  @override
  String get yazarlikTavsiyeleri => 'Savjeti za pisanje';

  @override
  String get karakterAnalizi => 'Analiza likova';

  @override
  String get evrenTasarimi => 'Izgradnja svijeta';

  @override
  String get sesliHikayeler => 'Audio priče';

  @override
  String get codexUyesi => 'Član Codexa';

  @override
  String get tartisma => 'Rasprava';

  @override
  String get tumAkis => 'Svi feedovi';

  @override
  String get populerVeTrend => 'Popularno i u trendu';

  @override
  String get benimBasliklarim => 'Moje teme';

  @override
  String get okur => 'Čitatelj';

  @override
  String get anladim => 'RAZUMIJEM';

  @override
  String get baglantiyiKopyala => 'Kopiraj poveznicu';

  @override
  String get tartisBaglantiKopyalandi =>
      'Veza na raspravu kopirana je u međuspremnik!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Jeste li sigurni da želite obrisati ovaj komentar?';

  @override
  String get yorumuSil => 'Obriši komentar';

  @override
  String get userProfileNotFoundDesc =>
      'Korisnički profil koji tražite ne postoji ili je izbrisan.';

  @override
  String get accountDeleted => 'Račun je izbrisan';

  @override
  String get accountDeletedDesc =>
      'Ovaj korisnik je izbrisao svoj račun ili račun više nije aktivan.';

  @override
  String get yazaraAboneOl => 'Pretplatite se na autora';

  @override
  String get jetonPaketleri => 'Paketi novčića';

  @override
  String get codyBaglantisiKopyalandi =>
      'Cody\'s poveznica kopirana je u međuspremnik!';

  @override
  String get seckinIcerik => 'Premium sadržaj';

  @override
  String get yazarProfilineGit => 'IDI NA PROFIL';

  @override
  String get kayitliKitaplar => 'Spremljene priče';

  @override
  String get kutuphanemdeAraHint => 'Pretraži u knjižnici (naslov, autor)...';

  @override
  String get sonEklenenler => 'Nedavno dodano';

  @override
  String get sonOkunanlar => 'Nedavno pročitano';

  @override
  String get dilVeBolge => 'Jezik i regija';

  @override
  String get gorselIipucu => 'Savjet za sliku';

  @override
  String get galeriyiAc => 'Otvori galeriju';

  @override
  String get versiyon => 'Verzija';

  @override
  String get bugunKatildin => 'Pridružio se danas';

  @override
  String get bugunKatildi => 'Pridružio se danas';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Još niste pretplaćeni ni na jednog autora.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Možete se pretplatiti na svoje omiljene autore kako biste ih podržali.';

  @override
  String get toplamAbonelik => 'Ukupno pretplata';

  @override
  String get sizeOzelAvantajlar => 'Vaše ekskluzivne pogodnosti:';

  @override
  String get bolumOkundu => 'poglavlja pročitano';

  @override
  String get kararSorusu => 'Pitanje za odluku';

  @override
  String get kararSorusuOrnek => 'npr. Treba li Sarah otvoriti vrata?';

  @override
  String get henuzAbonenizBulunmuyor => 'Još nemate pretplatnika.';

  @override
  String get satinAlAction => 'KUPI';

  @override
  String get tumunuSatinAl => 'Kupi sva poglavlja';

  @override
  String get tumBolumleriTekSeferdeAc => 'Otključaj sva poglavlja odjednom';

  @override
  String get tumBolumlerAcildi => 'Sva poglavlja su otključana! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'Cijene su uspješno ažurirane! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Postavite cijene za poglavlja i skupno otključavanje';

  @override
  String get yetersizBakiyeHata =>
      'Nedovoljno sredstava ili je došlo do pogreške.';

  @override
  String get readAction => 'Čitaj';

  @override
  String get inceleAction => 'Pregledaj';

  @override
  String get yeniListeOlustur => 'Stvori novi popis';

  @override
  String get koleksiyonOlusturuldu => 'Kolekcija je stvorena!';

  @override
  String get listeyiSil => 'Obriši popis';

  @override
  String get listeSilindi => 'Popis je izbrisan.';

  @override
  String get inLibrary => 'U knjižnici';

  @override
  String get addToLibrary => 'Dodaj u knjižnicu';

  @override
  String get harikaExclamation => 'Sjajno!';

  @override
  String get abonelereSunulanAvantajlar => 'Pogodnosti za pretplatnike:';

  @override
  String get toplamAbone => 'Ukupno pretplatnika';

  @override
  String get communityNewsHeadline => 'Puls zajednice';

  @override
  String get communityLiveBadge => 'UŽIVO';

  @override
  String communityUserJoined(String name) {
    return '$name se pridružio/la Codexu! Dobrodošli! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name je objavio/la svoju prvu knjigu: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name je podijelio/la novu priču: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» je sada u trendu! 🔥';
  }

  @override
  String get communityJustNow => 'Upravo sada';

  @override
  String get communityViewAction => 'Pogledaj';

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
  String get exploreSubtitle => 'Otkrijte priče, svjetove i autore';

  @override
  String get popularGenres => 'Popularni žanrovi';

  @override
  String get genresCountSuffix => 'Žanrovi';

  @override
  String get curatedBadge => 'Odabrano';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'U TRENDU';

  @override
  String get storyCountUnit => 'djela';

  @override
  String get codexOriginalBadge => 'CODEX ORIGINAL';

  @override
  String get newReleases => 'Nova izdanja';

  @override
  String get popularAuthors => 'Popularni autori';

  @override
  String get anonymousUser => 'Anonimno';

  @override
  String get newBadge => 'NOVO';

  @override
  String get chapterDecisionPoll => 'ANKETA ODLUKE NA KRAJU POGLAVLJA';

  @override
  String get pollClosed => 'Završeno';

  @override
  String pollSubtitleDesc(int count) {
    return 'Autor može oblikovati sljedeće poglavlje prema najviše glasova • $count glasova';
  }

  @override
  String pollVoteCount(int count) {
    return '$count glasova';
  }

  @override
  String get endOfChapterPollTitle =>
      'Anketa odluke / predviđanja na kraju poglavlja';

  @override
  String get addEndOfChapterPoll => 'Dodaj anketu na kraju poglavlja';

  @override
  String get endOfChapterPollDesc =>
      'Čitatelji mogu glasati o izborima u priči na kraju poglavlja.';

  @override
  String get updateChapterAndPollDesc => 'Ažuriraj promjene i postavke ankete.';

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
