// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bosnian (`bs`).
class AppLocalizationsBs extends AppLocalizations {
  AppLocalizationsBs([String locale = 'bs']) : super(locale);

  @override
  String get appName => 'Codex';

  @override
  String get codyTitle => 'Cody\'s';

  @override
  String get codySubtitle => 'Pronađite nove priče prevlačenjem';

  @override
  String get publish => 'Objavi';

  @override
  String get selectStoryOptional => '1. Odaberite priču (opcionalno)';

  @override
  String get noStoryNeeded => 'Ne morate da povezujete svoju objavu sa pričom.';

  @override
  String get independentPost => 'Independent Post';

  @override
  String get selectColor => 'Odaberite Boja';

  @override
  String get sendMessage => 'Pošalji kao poruku';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nOtkrio sam ovog sjajnog Codyja u aplikaciji Codex! ✨\nPreuzmite sada: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Create Cody';

  @override
  String get livePreview => 'PREGLED UŽIVO';

  @override
  String get quoteHint => 'Ovdje napišite upečatljiv citat...';

  @override
  String get gradientPresets => 'Gradient Presets';

  @override
  String get codySuccess => 'Cody je uspješno dodan! 🎉';

  @override
  String get codyEmpty => 'Još nema Kodisa.';

  @override
  String get saved => 'Sačuvano';

  @override
  String get savedTeasersSubtitle => 'Vaše sačuvane objave';

  @override
  String get noSavedTeasers => 'Još niste sačuvali nijednu objavu.';

  @override
  String get readingList => 'LISTA ZA ČITANJE';

  @override
  String get premiumMembership => 'Premium članstvo';

  @override
  String get premiumBenefit => 'Neograničeno čitanje i pisanje';

  @override
  String get readingHistory => 'Reading History';

  @override
  String get coinStore => 'Coin Store';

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
      'Codex - Platforma za čitanje i pisanje priča\n\nOtkrijte hiljade priča, napišite svoju!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Otkrijte';

  @override
  String get noDiscoverContent => 'Još nema sadržaja za otkrivanje.';

  @override
  String sharedTeaser(String title) {
    return 'Podijelio Cody: $title';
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
  String get cancel => 'Otkaži';

  @override
  String get delete => 'Izbriši';

  @override
  String error(String errorMessage) {
    return 'Greška: $errorMessage';
  }

  @override
  String get loading => 'Učitavanje...';

  @override
  String get trendingStories => 'Priče u trendu 🔥';

  @override
  String get bestOfWeek => 'Najbolje u sedmici';

  @override
  String get bestOfWeekDesc => 'Najčitanije ove sedmice';

  @override
  String get hiddenGems => 'Hidden Gems';

  @override
  String get hiddenGemsDesc => 'Čeka da bude otkriven';

  @override
  String get shortAndSweet => 'Kratko i slatko';

  @override
  String get shortAndSweetDesc => 'Priče koje možete završiti u jednom dahu';

  @override
  String get featuredCollections => 'Istaknute kolekcije';

  @override
  String get freshAuthors => 'SVJEŽI AUTORI 🌟';

  @override
  String get waitingToBeDiscovered => 'ČEKA DA BUDE OTKRIVE 💎';

  @override
  String get whatsYourMood => 'kakvo je tvoje raspoloženje?';

  @override
  String get moodSad => 'Sad';

  @override
  String get moodExciting => 'Uzbudljivo';

  @override
  String get moodRomantic => 'Romantično';

  @override
  String get moodScary => 'Strašno';

  @override
  String get moodRelaxing => 'Opuštajuće';

  @override
  String get moodMysterious => 'Tajanstveno';

  @override
  String get moodFunny => 'Smiješno';

  @override
  String get processing => 'Obrada...';

  @override
  String get save => 'Sačuvaj';

  @override
  String get update => 'Ažuriraj';

  @override
  String get add => 'Dodaj';

  @override
  String get close => 'Zatvori';

  @override
  String get send => 'Pošalji';

  @override
  String get share => 'Dijeli';

  @override
  String get message => 'Poruka';

  @override
  String get linkCopied => 'Link je kopiran u međuspremnik';

  @override
  String get edit => 'Uredi';

  @override
  String get remove => 'Ukloni';

  @override
  String get unknown => 'Nepoznato';

  @override
  String get status => 'Status';

  @override
  String get reject => 'Odbiti';

  @override
  String get pay => 'Plati';

  @override
  String get price => 'Cijena';

  @override
  String get yes => 'Da';

  @override
  String get no => 'br';

  @override
  String get all => 'Sve';

  @override
  String loginFailed(String error) {
    return 'Prijava nije uspjela: $error';
  }

  @override
  String generalError(String message) {
    return 'Opća greška: $message';
  }

  @override
  String get googleUser => 'Google korisnik';

  @override
  String get defaultBioReader => 'Zdravo, ja sam novi čitalac!';

  @override
  String get defaultBioWriter => 'Zdravo, ja sam novi pisac!';

  @override
  String get fillAllFields => 'Molimo popunite sva polja.';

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
  String get email => 'Email';

  @override
  String get invalidEmail => 'Unesite nevažeću adresu e-pošte.';

  @override
  String get username => 'Korisničko ime';

  @override
  String get usernameHint => 'Na primjer: knjiški moljac';

  @override
  String get usernameLengthError => 'Najmanje 4 znaka.';

  @override
  String get usernameSpaceError => 'Ne može sadržavati razmake.';

  @override
  String get password => 'Lozinka';

  @override
  String get passwordLengthError => 'Najmanje 6 znakova.';

  @override
  String get gender => 'Rod';

  @override
  String get female => 'Žensko';

  @override
  String get male => 'Muško';

  @override
  String get preferNotToSay => 'Radije ne reci';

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
  String get oneLastStep => 'Poslednji korak! 🎉';

  @override
  String get completeInfoToContinue => 'Popunite svoje podatke da nastavite.';

  @override
  String get chooseUsername => 'Odaberite Korisničko ime';

  @override
  String get completeRegistration => 'Kompletna registracija';

  @override
  String get loginNeededTitle => 'Prijava je obavezna';

  @override
  String get loginNeededSubtitle =>
      'Morate se prijaviti da izvršite ovu radnju.';

  @override
  String get signInWithGoogle => 'Prijavite se putem Googlea';

  @override
  String get signInWithApple => 'Prijavite se sa Apple-om';

  @override
  String get otherLoginOptions => 'Druge opcije prijave';

  @override
  String get writerPortal => 'WRITER PORTAL';

  @override
  String get continuingStories => 'ONGOING';

  @override
  String get completedStories => 'COMPLETED';

  @override
  String get saving => 'SPREMANJE...';

  @override
  String get storyPublished => 'PRIČA OBJAVLJENA!';

  @override
  String get draftCreated => 'DRAFT CREATE!';

  @override
  String get writeNewStory => 'NAPIŠITE NOVU PRIČU';

  @override
  String get noCompletedStories => 'Još uvijek nemate nijednu završenu priču.';

  @override
  String get noStoriesYet => 'Još nemate nijednu priču.';

  @override
  String get untitled => 'UNTITLED';

  @override
  String get draft => 'DRAFT';

  @override
  String get createNewStory => 'STVORI NOVU PRIČU';

  @override
  String get create => 'CREATE';

  @override
  String get selectCover => 'SELECT COVER';

  @override
  String get storyTitleLabel => 'NAZIV PRIČE';

  @override
  String get categoriesLabel => 'KATEGORIJE (ODABRAJTE SAMO 1)';

  @override
  String get selectCategory => 'ODABIR KATEGORIJA';

  @override
  String get selectCategorySingle => 'ODABIR KATEGORIJA (SAMO 1)';

  @override
  String get heroes => 'HEROES';

  @override
  String get addCharacterName => 'DODAJTE IME ZNAKA';

  @override
  String get targetAudience => 'CILJNA PUBLIKA';

  @override
  String get adultLabel => 'ODRASLI (18+)';

  @override
  String get descriptionIntro => 'OPIS / INTRO';

  @override
  String get writeIntroWithAI => 'Napišite uvod sa AI';

  @override
  String get summaryHint =>
      'Napišite uvod ili sažetak koji će privući čitaoce...';

  @override
  String get addTagHint => 'Dodajte oznaku (pritisnite Enter)';

  @override
  String get copyrights => 'AUTORSKA PRAVA';

  @override
  String get copyrightType => 'COPYRIGHT TYPE';

  @override
  String get allRightsReserved => 'Sva prava pridržana';

  @override
  String get allRightsReservedDesc =>
      'Autor je vlasnik svih prava na ovo djelo. Nijedan dio se ne smije reproducirati bez dozvole.';

  @override
  String get publicDomain => 'Public Domain';

  @override
  String get publicDomainDesc =>
      'Ovo djelo je bez ograničenja autorskih prava. Svako ga može koristiti, modificirati i distribuirati.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (Atribucija)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Drugi mogu dijeliti i prilagođavati ovo djelo sve dok pridaju odgovarajuće priznanje autoru.';

  @override
  String get creativeCommonsNonCommercial =>
      'Creative Commons (nekomercijalno)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Drugi mogu dijeliti i prilagođavati ovaj rad samo u nekomercijalne svrhe, uz kredit.';

  @override
  String get copyrightAccept =>
      'Pročitao sam pravila o autorskim pravima i slažem se da je moja priča originalna.';

  @override
  String get aiRequirementWarning =>
      'Unesite naslov, kategoriju i barem jedan znak za AI.';

  @override
  String get aiGenerating => 'AI piše uvod u priču... 🤖';

  @override
  String get introCreated => 'Uvod kreiran! ✨';

  @override
  String get aiNoResponse => 'AI nije mogao odgovoriti.';

  @override
  String get draftManagement => 'UPRAVLJANJE NACRTOM';

  @override
  String get published => 'OBJAVLJENO';

  @override
  String get completed => 'COMPLETED';

  @override
  String get storyCompletedMsg =>
      'Priča će biti označena kao ZAVRŠENA.\nOvo pokazuje da je priča završena i da neće doći do novih poglavlja.\n\nPriča će se premjestiti na karticu \'Završeno\'.';

  @override
  String get storyContinuingMsg =>
      'Priča će biti označena kao U TOKU i premještena na karticu \'U toku\'.';

  @override
  String get completeStoryQuestion => 'Kompletna priča?';

  @override
  String get continueStoryQuestion => 'Nastaviti priču?';

  @override
  String get storyCompletedSuccess => 'Priča završena! 🎉';

  @override
  String get storyReactivated => 'Priča ponovo aktivirana.';

  @override
  String get editStoryDetails => 'Uredi detalje priče';

  @override
  String get isStoryPaidQuestion => 'Hoće li ova priča biti plaćena?';

  @override
  String get publishing => 'Objavljivanje...';

  @override
  String get storyPublishedSuccess => 'Priča objavljena!';

  @override
  String get chapterUpdated => 'Poglavlje ažurirano!';

  @override
  String get chapterAdded => 'Poglavlje dodano';

  @override
  String get wordCountBonus => '🌟 1000+ riječi! Zarađeni poeni.';

  @override
  String get chapterDeleted => 'Poglavlje obrisano.';

  @override
  String get deleteStoryQuestion => 'IZBRISATI PRIČU?';

  @override
  String get deleteStoryWarning =>
      'Ova radnja se ne može poništiti.\n\n- Priča će biti izbrisana iz baze podataka.\n- Sva poglavlja će biti izbrisana.\n- Biće uklonjen iz čitalačkih biblioteka.\n\nJeste li sigurni?';

  @override
  String get yesDelete => 'Da, Izbriši';

  @override
  String get generalStats => 'GENERAL STATS';

  @override
  String get totalWords => 'TOTAL WORDS';

  @override
  String get totalComments => 'UKUPNO KOMENTARI';

  @override
  String get totalLikes => 'TOTAL LIKES';

  @override
  String get readDuration => 'TRAJANJE ČITANJA';

  @override
  String get chapterInteractionAnalysis => 'POGLAVLJE ANALIZA INTERAKCIJE';

  @override
  String get mostRatedChapter => 'NAJBOLJE OCJENJENO POGLAVLJE';

  @override
  String get mostCommentedChapter => 'NAJKOMENTAROVANIJE POGLAVLJE';

  @override
  String get scopeAnalysis => 'ANALIZA DELA';

  @override
  String get longestChapter => 'NAJDUŽE POGLAVLJE';

  @override
  String get shortestChapter => 'NAJKRAĆE POGLAVLJE';

  @override
  String get noData => 'Nema podataka';

  @override
  String get noChaptersAdded => 'JOŠ NEMA DODATA POGLAVLJA.';

  @override
  String get scheduled => 'ZAKAZANO';

  @override
  String get publishToAddChapters => 'PRVO OBJAVITE PRIČU DA DODATE POGLAVLJA.';

  @override
  String get writeNewChapter => 'NAPIŠITE NOVO POGLAVLJE';

  @override
  String get untitledChapter => 'Untitled Chapter';

  @override
  String get editorLoadError => 'Greška pri učitavanju uređivača';

  @override
  String get chapterUpper => 'POGLAVLJE';

  @override
  String get aiWriterAssistant => '✨ AI Writer Assistant';

  @override
  String get continueStory => 'Continue Story';

  @override
  String get aiContinueDesc => 'Analizira prethodna poglavlja i nastavlja.';

  @override
  String get createDraftScene => 'Kreirajte nacrt / scenu';

  @override
  String get aiDraftDesc => 'Dajte temu i likove, generirajte scenu.';

  @override
  String get fixGrammar => 'Popravite gramatiku i tok';

  @override
  String get aiFixDesc => 'Uređuje trenutni tekst.';

  @override
  String get sceneCreator => 'Scene Creator';

  @override
  String get sceneTopic => 'Tema/događaj scene';

  @override
  String get sceneTopicHint => 'Primer: Ahmed pronalazi stari sanduk...';

  @override
  String get sceneCharacters => 'Likovi u sceni';

  @override
  String get sceneCharactersHint => 'Primer: Ahmed, Ajse...';

  @override
  String get aiReadingHistory => 'Čitanje prošlih poglavlja i nastavak... 📖';

  @override
  String get storyContinued => 'Priča se nastavlja! ✨';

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
  String get aiThinking => 'AI razmišlja... 🤖';

  @override
  String get added => 'Dodato';

  @override
  String get aiResults => 'AI Results';

  @override
  String get publishingOptions => 'Opcije objavljivanja';

  @override
  String get publishNow => 'Objavi odmah';

  @override
  String get publishNowDesc => 'Poglavlje postaje vidljivo odmah.';

  @override
  String get schedulePublish => 'Zakažite objavljivanje';

  @override
  String get schedulePublishDesc => 'Skrolujte da odaberete datum i vrijeme.';

  @override
  String get selectDate => 'Odaberite Datum';

  @override
  String get deleteChapter => 'Izbriši poglavlje';

  @override
  String get deleteChapterConfirm =>
      'Jeste li sigurni da želite izbrisati ovo poglavlje?';

  @override
  String get draftSaved => 'Nacrt je sačuvan.';

  @override
  String get editChapter => 'Uredi poglavlje';

  @override
  String get newChapter => 'Novo poglavlje';

  @override
  String get chapterTitleLabel => 'Naslov poglavlja';

  @override
  String wordCount(int count) {
    return '$count Riječi';
  }

  @override
  String get attention => 'PAŽNJA!';

  @override
  String get seederWarning =>
      'Ovo će dodati 50 korisnika i stotine priča u bazu podataka. Nastaviti?';

  @override
  String get seederSuccess => 'Testni podaci su uspješno kreirani!';

  @override
  String get fixingData => 'Ispravljanje podataka... Molimo pričekajte.';

  @override
  String get dataFixed => 'Podaci uspješno popravljeni! Možete tražiti sada.';

  @override
  String get logoUpdated => 'LOGO AŽURIRAN!';

  @override
  String get logoReset => 'RESET NA ZADANI LOGO.';

  @override
  String get paymentSuccess => 'PLAĆANJE USPEŠNO.';

  @override
  String get requestRejected => 'ZAHTJEV ODBIJEN';

  @override
  String get userVerified => 'KORISNIK VERIFIKOVANO! PLAVI KRVEĆ DAN.';

  @override
  String get featuredLimitError => 'U IZLOG MOŽETE DODATI SAMO 5 KNJIGA.';

  @override
  String get addedToFeatured => 'KNJIGA DODANA U IZLOG!';

  @override
  String get removedFromFeatured => 'KNJIGA UKLAĐENA IZ vitrine!';

  @override
  String get addNewPackage => 'DODAJTE NOVI PAKET';

  @override
  String get editPackage => 'EDIT PACKAGE';

  @override
  String get coinAmountHint => 'IZNOS KOVANICA (EX: 100)';

  @override
  String get priceHint => 'CIJENA (TL) (EX: 39,99)';

  @override
  String get deleteConfirmation => 'Izbriši potvrdu';

  @override
  String get packageDeleteWarning => 'OVAJ PAKET ĆE BITI UKLONJEN IZ RADNJA.';

  @override
  String get adminPanel => 'ADMIN PANEL';

  @override
  String get dashboard => 'DASHBOARD';

  @override
  String get sales => 'PRODAJA';

  @override
  String get payments => 'PLAĆANJA';

  @override
  String get approvals => 'ODOBRENJA';

  @override
  String get store => 'STORE';

  @override
  String get showcase => 'SHOWCASE';

  @override
  String get settings => 'POSTAVKE';

  @override
  String get generalStatus => 'OPŠTI STATUS';

  @override
  String get totalRevenue => 'UKUPNI PRIHODI';

  @override
  String get totalExpense => 'TOTAL EXPENSE';

  @override
  String get netProfit => 'NETO DOBITAK';

  @override
  String get totalSales => 'UKUPNA PRODAJA';

  @override
  String get paidRequests => 'PLAĆENI ZAHTJEVI';

  @override
  String get databaseTools => 'ALATI BAZE PODATAKA';

  @override
  String get createTestData => 'KREIRAJTE TESTNE PODATKE (50 KORISNIKA)';

  @override
  String get fixData => 'POPRAVI POSTOJEĆE PODATKE (Dodaj ključne riječi)';

  @override
  String get searchNameOrEmail => 'PRETRAŽITE IME ILI EMAIL';

  @override
  String get noRecordFound => 'NIJE PRONAĐEN ZAPIS.';

  @override
  String get noRequests => 'BEZ ŽALBE.';

  @override
  String get noPendingRequests => 'NEMA ŽALBA NA ČEKANJU.';

  @override
  String get noEmail => 'NEMA EMAIL';

  @override
  String get noPackagesAdd => 'NO PACKAGES. DODAJ (+)';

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
  String get addToShowcase => 'DODAJTE U IZLOG';

  @override
  String get full5of5 => 'PUNO (5/5)';

  @override
  String get appearanceLogo => 'IZGLED I LOGO';

  @override
  String get currentLogo => 'CURRENT LOGO';

  @override
  String get uploadLogo => 'UPLOAD LOGO';

  @override
  String get resetToDefault => 'RESET NA ZADANO';

  @override
  String logoSize(int size) {
    return 'VELIČINA LOGO-a: ${size}px';
  }

  @override
  String get themeColors => 'BOJE TEME';

  @override
  String get primaryColor => 'Primary Color';

  @override
  String get backgroundColor => 'BACKGLOUN COLOR';

  @override
  String get pickColor => 'Izaberite boju';

  @override
  String get editorsChoice => 'IZBOR UREDNIKA';

  @override
  String get readNow => 'PROČITAJTE SADA';

  @override
  String get storiesOfTheDay => 'PRIČE DANA 📅';

  @override
  String get completedStoriesSection => 'ZAVRŠENE PRIČE ✅';

  @override
  String get codexPicks => 'CODEX PICKS ✨';

  @override
  String get immersiveStories => 'IMERSIVNE PRIČE 😲';

  @override
  String get codexOriginals => 'CODEX ORIGINALS';

  @override
  String get popularTrend => 'POPULARNO I TRENDOVI';

  @override
  String get browseCategories => 'PREGLEDAJTE KATEGORIJE';

  @override
  String get homeTab => 'Dom';

  @override
  String get exploreTab => 'ISTRAŽITE';

  @override
  String get writeTab => 'Pišite';

  @override
  String get libraryTab => 'BIBLIOTEKA';

  @override
  String get profileTab => 'PROFIL';

  @override
  String get codexAiEnabled => 'CODEX AI OMOGUĆEN';

  @override
  String get aiRequirementTitle => '💡 Sistemski zahtjevi';

  @override
  String get aiRequirementBody =>
      'Codex AI je inteligencija visokih performansi koja omogućava interakciju u realnom vremenu sa likovima priče. Za najbolje iskustvo preporučujemo sljedeće specifikacije:';

  @override
  String get aiWarningRisk =>
      '⚠️ Upozorenje: Uređaji ispod zahtjeva mogu imati kašnjenje ili neočekivane padove.';

  @override
  String get aiMinRam => '• Minimum 4GB RAM-a (6GB+ se preporučuje)';

  @override
  String get aiGpuRequired => '• GPU sa OpenCL podrškom';

  @override
  String get startAiChat => 'Pokrenite AI Chat';

  @override
  String get writersOfWeek => 'PISCI SEDME';

  @override
  String get mostActive => 'NAJAKTIVNIJI';

  @override
  String get continueReading => 'NASTAVITE ČITANJE';

  @override
  String get whereYouLeftOff => 'Gdje ste stali';

  @override
  String get noStories => 'Još nema priča.';

  @override
  String get writersFlow => 'Writers\' Flow';

  @override
  String get storyDownloading => 'Preuzimanje priče...';

  @override
  String get downloadComplete => 'Preuzimanje je završeno!';

  @override
  String get deleteConfirmationTitle => 'Izbrisati?';

  @override
  String get deleteConfirmationBody =>
      'Ova priča će biti izbrisana s vašeg uređaja.';

  @override
  String get downloadsDeleted => 'Preuzimanja izbrisana.';

  @override
  String get addedToLibrary => 'Dodano u biblioteku!';

  @override
  String get removedFromLibrary => 'Uklonjeno iz biblioteke.';

  @override
  String get offlineWarning => 'Nema interneta i priča nije preuzeta.';

  @override
  String get offlineSelectChapter =>
      'Offline način rada: Molimo odaberite poglavlje.';

  @override
  String get noChapters => 'Još nema poglavlja.';

  @override
  String get chapter => 'Poglavlje';

  @override
  String get chapters => 'Poglavlja';

  @override
  String get chapterNotDownloaded => 'Ovo poglavlje se ne preuzima!';

  @override
  String get lockedChapter => 'Zaključano poglavlje';

  @override
  String get lockedContentWarning =>
      'Ovo je originalni sadržaj Codexa. Morate otključati da biste čitali.';

  @override
  String get unlock => 'Otključaj';

  @override
  String get unlockCost => 'Cijena: 5 novčića';

  @override
  String get chapterUnlockedEnjoy => 'Poglavlje otključano! Uživajte.';

  @override
  String get insufficientCoins => 'Insufficient Coins';

  @override
  String get insufficientCoinsBody =>
      'Nemate dovoljno balansa. ići u prodavnicu?';

  @override
  String get goToStore => 'Idite u Prodavnicu';

  @override
  String get tipSent => 'Savjet je poslan!';

  @override
  String get supportAuthor => 'Autor podrške';

  @override
  String get supportAuthorBody =>
      'Ako vam se svidjela ova priča, možete poslati novčiće da podržite autora.';

  @override
  String get likes => 'Sviđa mi se';

  @override
  String get comments => 'Komentari';

  @override
  String get views => 'pogleda';

  @override
  String get readingTime => 'min čitanja';

  @override
  String get offlineMode => 'Offline Mode';

  @override
  String get storyDownloadedOfflineMsg =>
      'Ova priča je preuzeta. Možete početi čitati.';

  @override
  String get deleteOfflineData => 'Izbriši priču (vanmrežni podaci)';

  @override
  String get noInternetOrStoryNotFound =>
      'Nema interneta ili priče nije pronađeno.';

  @override
  String get author => 'Autor';

  @override
  String get noSummary => 'Nema rezimea.';

  @override
  String get summary => 'Rezime';

  @override
  String get characters => 'Heroji';

  @override
  String get adultWarning => 'ODRASLI (18+)';

  @override
  String get general => 'Generale';

  @override
  String get copyrightUnknown => 'Autorsko pravo nepoznato';

  @override
  String get startReading => 'Počni čitati';

  @override
  String get youMayAlsoLike => 'Također vam se može svidjeti';

  @override
  String get cost5Coins => 'Cijena: 5 novčića';

  @override
  String get chapterUnlockedMsg => 'Poglavlje otključano! Uživajte.';

  @override
  String get tipSentMsg => 'Savjet je poslan!';

  @override
  String get downloadCompleteMsg => 'Preuzimanje je završeno!';

  @override
  String get insufficientBalance => 'NEDOVOLJNA RAVNOTEŽA';

  @override
  String get tipSentSuccess => 'TIP SENT! 🎉';

  @override
  String get chapterLockedTitle => 'Poglavlje zaključano';

  @override
  String get chapterLockedDesc =>
      'Morate otključati ovo Codex Originalno poglavlje da biste pročitali.';

  @override
  String get unlockWith5Coins => 'Otključajte sa 5 novčića';

  @override
  String get addInlineComment => 'Dodaj umetnuti komentar';

  @override
  String get commentedText => 'Komentirani tekst:';

  @override
  String get yourComment => 'Vaš komentar:';

  @override
  String get writeYourOpinion => 'Napišite svoje mišljenje...';

  @override
  String get saveComment => 'Sačuvaj komentar';

  @override
  String get inlineCommentSaved => 'Inline komentar je sačuvan!';

  @override
  String get chapterComments => 'Komentari poglavlja';

  @override
  String get inlineComments => 'Inline Comments';

  @override
  String get beFirstToComment => 'Budite prvi koji će ostaviti komentar!';

  @override
  String get noInlineComments =>
      'Još nema komentara. Odaberite tekst da ga dodate!';

  @override
  String get writeChapterComment => 'Napišite svoj komentar...';

  @override
  String get commentSent => 'Komentar poslan!';

  @override
  String get appearanceSettings => 'Postavke izgleda';

  @override
  String get theme => 'Tema';

  @override
  String get dayTheme => 'Dan';

  @override
  String get sepiaTheme => 'Sepia';

  @override
  String get nightTheme => 'Noć';

  @override
  String get fontSize => 'Veličina fonta';

  @override
  String get fontType => 'Vrsta fonta';

  @override
  String get defaultFont => 'Default';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Monospace';

  @override
  String get supportWriterTitle => 'PISAC PODRŠKE 🎁';

  @override
  String get supportWriterDesc => 'Pošaljite novčiće da se zahvalite autoru.';

  @override
  String get editProfile => 'UREDI PROFIL';

  @override
  String get setProfilePic => 'Postavite sliku profila';

  @override
  String get setCoverPic => 'Postavite naslovnu sliku';

  @override
  String get usernameError =>
      'Korisničko ime mora imati najmanje 4 znaka i bez razmaka.';

  @override
  String get basicInfo => 'OSNOVNE INFORMACIJE';

  @override
  String get displayName => 'PRIKAZI IME';

  @override
  String get usernameLabel => 'USERNAME';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'DETALJI';

  @override
  String get location => 'LOKACIJA';

  @override
  String get birthDateLabel => 'DATUM ROĐENJA (DD-MM-GGGG)';

  @override
  String get writingStyle => 'Writing Style';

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
  String get walletNotFound => 'Podaci o novčaniku nisu pronađeni.';

  @override
  String get activateWallet => 'Aktivirajte Novčanik';

  @override
  String get totalEarnings => 'Ukupna zarada';

  @override
  String get earned => 'Zarađeno';

  @override
  String get commission => 'Komisija';

  @override
  String get net => 'net';

  @override
  String get withdrawMoney => 'Povuci novac';

  @override
  String get lastTransactions => 'Last Transactions';

  @override
  String get noTransactions => 'Još nema transakcija.';

  @override
  String get boughtChapter => 'kupio poglavlje';

  @override
  String get withdrawalRequest => 'Zahtjev za povlačenje';

  @override
  String withdrawableAmount(double amount) {
    return 'Izvlačenje: $amount ₺';
  }

  @override
  String get fullName => 'Puno ime';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Iznos (TL)';

  @override
  String get submitRequest => 'Pošaljite zahtjev';

  @override
  String get requestReceived => 'Zahtjev za povlačenje primljen!';

  @override
  String get newFollower => 'Novi pratilac 🎉';

  @override
  String get startedFollowingYou => 'počeo da te pratim!';

  @override
  String get unfollow => 'PREKAZATI';

  @override
  String get follow => 'Pratite';

  @override
  String get weeklyRank => 'WEEKLY RANK';

  @override
  String youAreRanked(int rank) {
    return 'RANGIRANI STE #$rank';
  }

  @override
  String get readingStats => 'READING STATS';

  @override
  String get words => 'RIJEČI';

  @override
  String get books => 'KNJIGE';

  @override
  String get points => 'POINTS';

  @override
  String get streak => 'STREAK';

  @override
  String get badgeCollection => 'BADŽ COLLECTION';

  @override
  String get favGenres => 'OMILJENI ŽANROVI';

  @override
  String get viewTable => 'VIEW TABLE';

  @override
  String get stories => 'PRIČE';

  @override
  String get boards => 'BOARDS';

  @override
  String get achievements => 'POSTIGNUĆA';

  @override
  String get about => 'O';

  @override
  String get addNewPhoto => 'DODAJTE NOVU FOTOGRAFIJU';

  @override
  String get uploading => 'Otpremanje...';

  @override
  String get boardEmpty => 'BOARD EMPTY';

  @override
  String get sharePhoto => 'PODIJELI FOTOGRAFIJU';

  @override
  String get writeDescription => 'Napišite opis...';

  @override
  String get fastUploadStarted => 'Brzo učitavanje je počelo...';

  @override
  String get success => 'USPJEH!';

  @override
  String get deletePhotoWarning =>
      'Ova fotografija će biti trajno izbrisana sa vaše ploče.';

  @override
  String get photoDeleted => 'Fotografija je obrisana.';

  @override
  String get wordHunter => 'WORD HUNTER';

  @override
  String get chapterBeast => 'POGLAVLJE ZVER';

  @override
  String get masterWriter => 'MASTER WRITER';

  @override
  String get wordWizard => 'WORD WIZARD';

  @override
  String get commentator => 'KOMENTATOR';

  @override
  String get critic => 'KRITIČAR';

  @override
  String get phenomenon => 'FENOMEN';

  @override
  String get explorer => 'EXPLORER';

  @override
  String get streakCatcher => 'STREAK CATCHER';

  @override
  String get librarian => 'BIBLIOTEKA';

  @override
  String noStoriesInCat(String category) {
    return 'Nema priča u \'$category\'.';
  }

  @override
  String get messages => 'Poruke';

  @override
  String get noMessagesYet => 'Još nema poruka.';

  @override
  String get searchUser => 'Pretraži korisnika...';

  @override
  String get userNotFound => 'Korisnik nije pronađen';

  @override
  String get noChatHistory => 'Nema istorije. Reci zdravo! 👋';

  @override
  String get photoMessage => '📷 Fotografija';

  @override
  String get writeMessage => 'Napišite poruku...';

  @override
  String get rooms => 'Sobe';

  @override
  String get pinnedMessages => 'Zakačene poruke';

  @override
  String slowModeHint(int count) {
    return 'Aktivan spori način rada (${count}s)';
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
  String get generalChannel => 'Općenito (svako može objavljivati)';

  @override
  String get announcementChannel => 'Announcement Channel';

  @override
  String get onlyAdminsCanPost => 'Samo administratori mogu objavljivati.';

  @override
  String get channelName => 'Naziv kanala';

  @override
  String get readingBuddy => 'Reading Buddy';

  @override
  String get matchModeClosed => 'Match Mode Closed';

  @override
  String get matchModeDesc =>
      'Omogućite sistem podudaranja da upoznate ljude koji čitaju iste knjige kao i vi.\n\nVaše fotografije i interesovanja će služiti kao vaša karta.';

  @override
  String get startMatching => 'Start Matching';

  @override
  String get whoAreYouLookingFor => 'koga tražite?';

  @override
  String get everyone => 'Svi';

  @override
  String get matchFound => '🔥 UTAKMICA PRONAĐENA!';

  @override
  String matchedWith(String name) {
    return 'Uparili ste se sa $name!';
  }

  @override
  String get startChattingDesc => 'Možete započeti ćaskanje na ekranu Poruke.';

  @override
  String get keepSwiping => 'Nastavite prevlačiti';

  @override
  String get writeMessageBtn => 'Napišite poruku';

  @override
  String get noOneLeft => 'Za sada nema preostalih utakmica.';

  @override
  String noOneInCat(String category) {
    return 'Niko nije pronađen u $category.';
  }

  @override
  String get resetHistoryRetry => 'Poništi historiju i pokušaj ponovo';

  @override
  String get sameBookReason => 'Čitanje iste knjige 📖';

  @override
  String get commonInterestsReason => 'Zajednička interesovanja 🎭';

  @override
  String get discoverNewReason => 'Otkrijte nekog novog 👋';

  @override
  String get myLibrary => 'MOJA BIBLIOTEKA';

  @override
  String get downloads => 'DOWNLOADS';

  @override
  String get libraryEmpty => 'Biblioteka je prazna.\nDodajte priče iz Explore!';

  @override
  String get downloadsEmpty =>
      'Nema preuzimanja.\nMožete preuzeti sa detalja priče.';

  @override
  String get deletingAllNotifications => 'Brisanje svih obavještenja...';

  @override
  String get noNotificationsToDelete => 'Nema obavještenja za brisanje.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count obavještenja su izbrisana.';
  }

  @override
  String deleteError(String error) {
    return 'Greška prilikom brisanja: $error';
  }

  @override
  String get notifications => 'Obavještenja';

  @override
  String get deleteAllConfirm => 'Izbriši sve';

  @override
  String get deleteAllWarning =>
      'Sva obavještenja će biti izbrisana. Jeste li sigurni?';

  @override
  String get profileInfoMissing =>
      'Nedostaju podaci o profilu. Greška pri registraciji obavještenja.';

  @override
  String get noNotifications => 'Još nema obavještenja.';

  @override
  String get newChapterPrefix => 'Novo poglavlje:';

  @override
  String get newInlineCommentTitle => 'Novi Inline komentar 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name je komentirao vaš odabir.';
  }

  @override
  String get deleteAccountWarning =>
      'Ako se prijavite u roku od 30 dana, možete vratiti svoj račun.\nNakon 30 dana svi podaci će biti TRAJNO IZBRISANI.';

  @override
  String get continueBtn => 'NASTAVI';

  @override
  String get securityCheck => 'SIGURNOSNA PROVJERA';

  @override
  String get enterPasswordConfirm => 'Unesite lozinku za potvrdu.';

  @override
  String get verificationRequest => 'ZAHTJEV ZA VERIFIKACIJU';

  @override
  String get verificationRequestDesc =>
      'Da li potvrđujete da je vaš račun originalan i značajan?\n\nZahtjev će biti kreiran u Admin panelu.';

  @override
  String get submitApplication => 'PODNESITE PRIJAVU';

  @override
  String get applicationSent => 'Prijava je uspješno poslana!';

  @override
  String get verifiedAccount => 'VERIFIKOVANI RAČUN';

  @override
  String get applicationUnderReview => 'PRIJAVA U RAZGLEDU';

  @override
  String get requestVerification => 'ZAHTJEVAJ VERIFIKACIJU';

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
      'Koristite našu mobilnu aplikaciju za kupovinu novčića ili gledanje reklama.';

  @override
  String get paymentFailed => 'Plaćanje nije uspjelo.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Uspjeh! $amount Novčići su učitani.';
  }

  @override
  String get freeCoin => 'Free Coin';

  @override
  String get watchAdEarnCoin => 'Gledajte oglas, zaradite 1 novčić!';

  @override
  String get watch => 'WATCH';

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
  String get metricFollower => 'Follower';

  @override
  String shareImageText(String url) {
    return 'Provjerite ovo u aplikaciji Codex: $url';
  }

  @override
  String get ended => 'ENDED';

  @override
  String get continueReadingBtn => 'Nastavite čitati';

  @override
  String get newMatchGreeting => 'To je utakmica! Reci zdravo 👋';

  @override
  String get ongoing => 'U toku';

  @override
  String get newStory => 'Nova priča';

  @override
  String get categorySelectLabel => 'Odabir kategorije';

  @override
  String get youngAdult => 'Young Adult';

  @override
  String get newAdult => 'New Adult';

  @override
  String get adult => 'Odrasli';

  @override
  String get createStoryTitle => 'Create Story';

  @override
  String get createButton => 'Kreiraj';

  @override
  String get coverSelect => 'Odaberite Cover';

  @override
  String get pickCategory => 'Odaberite kategoriju';

  @override
  String get addCharacterLabel => 'Dodaj karakter';

  @override
  String get targetAudienceLabel => 'Ciljna publika';

  @override
  String get descriptionIntroLabel => 'Uvod / Opis';

  @override
  String get aiIntroButton => 'Napišite uvod sa AI';

  @override
  String get introHint => 'Predstavi svoju priču ukratko...';

  @override
  String get addTagLabel => 'Dodaj oznaku';

  @override
  String get copyrightsLabel => 'Autorska prava';

  @override
  String get copyrightTypeLabel => 'Vrsta autorskog prava';

  @override
  String get copyrightAcceptLabel => 'Prihvatam autorska prava i pravila.';

  @override
  String get searchHint => 'Pretraži knjigu, temu ili tag...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Traži u $categoryName...';
  }

  @override
  String get works => 'Radi';

  @override
  String get woman => 'Žena';

  @override
  String get man => 'Čoveče';

  @override
  String get startChatting => 'Počni ćaskati';

  @override
  String get matchScreenTitle => 'Match Screen';

  @override
  String get filter => 'Filter';

  @override
  String get noMatchesLeft => 'Nema preostalih utakmica';

  @override
  String noMatchesFilter(String gender) {
    return 'Nema podudaranja u $gender';
  }

  @override
  String get resetHistory => 'Poništi historiju';

  @override
  String get notSpecified => 'Nije navedeno';

  @override
  String get catAction => 'Akcija';

  @override
  String get catSciFi => 'Sci-Fi';

  @override
  String get catDystopia => 'Distopijski';

  @override
  String get catFantasy => 'Fantazija';

  @override
  String get catTeen => 'Teen Fiction';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Triler';

  @override
  String get catMystery => 'Misterija';

  @override
  String get catHorror => 'Užas';

  @override
  String get catWerewolf => 'Vukodlak';

  @override
  String get catNonFiction => 'Non-fiction';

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
  String get catHistorical => 'Historical Fiction';

  @override
  String get catVampire => 'Vampire';

  @override
  String get catLiterary => 'Literary Fiction';

  @override
  String get catFanfic => 'Fanfic';

  @override
  String get catDrama => 'Drama';

  @override
  String get catFuturistic => 'Futuristički';

  @override
  String get catClassics => 'Classics';

  @override
  String get catBiography => 'Biografija';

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
  String get library => 'Biblioteka';

  @override
  String get profile => 'Profil';

  @override
  String get writersOfTheWeek => 'Pisci nedelje';

  @override
  String get downloaded => 'Preuzeto';

  @override
  String get emptyLibrary =>
      'Biblioteka prazna. Dodajte nove priče iz Explore.';

  @override
  String get emptyDownloads => 'Još uvijek nema preuzetih priča.';

  @override
  String get sendTip => 'Pošalji savjet';

  @override
  String get profileTitle => 'Profil';

  @override
  String get followers => 'pratilaca';

  @override
  String get following => 'Praćenje';

  @override
  String get readingLists => 'ZBIRKE';

  @override
  String get aboutMe => 'O meni';

  @override
  String get joined => 'Joined';

  @override
  String get logOut => 'ODJAVA';

  @override
  String get deleteAccount => 'Izbriši račun';

  @override
  String get noWorksYet => 'Još nema podijeljenih radova.';

  @override
  String get noReadingLists => 'Još nema kreiranih lista za čitanje.';

  @override
  String get editProfileTitle => 'Uredi profil';

  @override
  String get changeProfilePhoto => 'Promijeni profilnu sliku';

  @override
  String get changeCoverPhoto => 'Promijenite naslovnu fotografiju';

  @override
  String get enterUsername => 'Unesite korisničko ime';

  @override
  String get bioHint => 'Ukratko opišite sebe...';

  @override
  String get websiteHint => 'Link na web stranicu ili društvene mreže';

  @override
  String get locationHint => 'Grad, Država';

  @override
  String get saveChanges => 'Sačuvaj promjene';

  @override
  String get profileUpdated => 'Profil je uspješno ažuriran!';

  @override
  String get uploadingImage => 'Otpremanje slike...';

  @override
  String get imageUploadError => 'Greška pri otpremanju slike.';

  @override
  String get enterValidUrl => 'Unesite važeći URL.';

  @override
  String get createdBoards => 'Created Boards';

  @override
  String get earnedBadges => 'Zarađene značke';

  @override
  String get totalPoints => 'Total Points';

  @override
  String get userBio => 'Biografija korisnika';

  @override
  String get noBadgesYet => 'Još nema zarađenih bedževa.';

  @override
  String get supportButton => 'Podrška';

  @override
  String get sendGift => 'Pošalji poklon';

  @override
  String get gift => 'Poklon';

  @override
  String get supportConfirmTitle => 'Support Writer';

  @override
  String get supportConfirmMsg =>
      'Želite li poslati novčiće da podržite ovu priču?';

  @override
  String get giftSentThanks => 'Hvala na podršci! 🎁';

  @override
  String get onlineStatus => 'Online';

  @override
  String get offlineStatus => 'Offline';

  @override
  String get typingStatus => 'kucanje...';

  @override
  String lastSeen(String time) {
    return 'Posljednji put viđen: $time';
  }

  @override
  String get typeSomething => 'Ukucaj nešto...';

  @override
  String get deleteChatTitle => 'Izbriši ćaskanje';

  @override
  String get deleteChatConfirm =>
      'Ovaj chat će biti trajno izbrisan. Jeste li sigurni?';

  @override
  String get blockUserTitle => 'Blokiraj korisnika';

  @override
  String get blockUserConfirm =>
      'Jeste li sigurni da želite blokirati ovog korisnika?';

  @override
  String get muteNotifications => 'Isključi obavještenja';

  @override
  String get unmuteNotifications => 'Uključi zvuk obavještenja';

  @override
  String get yesterday => 'Jučer';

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
  String get notificationSettings => 'Postavke obavještenja';

  @override
  String newFollowerNotif(String name) {
    return '$name vas je počeo pratiti.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name se svidjela tvoja priča: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name je komentirao vašu priču.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Novo poglavlje';
  }

  @override
  String get systemMessage => 'Sistemska poruka';

  @override
  String get earlier => 'Ranije';

  @override
  String get newNotif => 'Novo';

  @override
  String get monthlyRank => 'Monthly Rank';

  @override
  String get allTimeRank => 'All Time';

  @override
  String get topWriters => 'Top Writers';

  @override
  String get topReaders => 'Top Readers';

  @override
  String get rankColumn => 'Rang';

  @override
  String get scoreColumn => 'Rezultat';

  @override
  String get userColumn => 'Korisnik';

  @override
  String get retention => 'Zadržavanje';

  @override
  String get audience => 'Publika';

  @override
  String get avgReadingTime => 'Avg. Vrijeme čitanja';

  @override
  String get readerRetention => 'Reader Retention';

  @override
  String get ageGroups => 'Dobne grupe';

  @override
  String get dailyReadsTitle => 'Dnevno čitanje (posljednjih 14 dana)';

  @override
  String get noDailyData => 'Još nema dnevnih podataka.';

  @override
  String get dailyDataDesc =>
      'Ovdje ćete vidjeti grafikon zasnovan na datumu kada počinje čitanje.';

  @override
  String get noReadingData => 'Još nema podataka o čitanju.';

  @override
  String get readingDataDesc =>
      'Grafikon će se pojaviti dok čitaoci čitaju poglavlja.';

  @override
  String get realReadingStats => 'Stvarna statistika čitanja po poglavljima';

  @override
  String get noAudienceData => 'Nema dovoljno podataka o publici.';

  @override
  String get audienceDataDesc => 'Podaci će se pojaviti kako publika raste.';

  @override
  String get writerSubscription => 'Pretplata na pisca';

  @override
  String get subscribe => 'SUBSCRIBE';

  @override
  String get subscribed => 'Pretplaćeni';

  @override
  String subscriptionInfo(int amount) {
    return 'Pretplata: $amount kovanice / mjesec';
  }

  @override
  String get subscribeConfirm => 'Želite li se pretplatiti?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Podržite autora $name mjesečnom pretplatom.\n\nCijena: $name novčića';
  }

  @override
  String get insufficientCoinsSub => 'Nedovoljna ravnoteža. ići u prodavnicu?';

  @override
  String get subscriptionSuccess => 'Uspješno se pretplatio!';

  @override
  String get subscriptionRevenue => 'Iskoristite prednost prihoda';

  @override
  String get shareQuote => 'Share Quote';

  @override
  String get shareAsImage => 'Podijeli kao sliku';

  @override
  String get shareOnInstagram => 'Dijeli';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Citat od $storyTitle...';
  }

  @override
  String get codexOriginal => 'CODEX ORIGINAL';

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
      'Da biste zaradili prihod i otvorili pretplate, morate ispuniti:';

  @override
  String get subscriptionRequirement1 => 'Objavite najmanje 1 knjigu';

  @override
  String get subscriptionRequirement2 => 'Ukupno 10.000 čitanja';

  @override
  String get verificationRequirement3 => '1,000 sljedbenika';

  @override
  String get verificationRequirementMsg =>
      'Za Verifikovanu značku (Plava kvačica), morate ispuniti:';

  @override
  String get verificationApply => 'Aplikacija za provjeru računa';

  @override
  String get verificationPending => 'Prijava za verifikaciju na čekanju';

  @override
  String get verificationActive => 'Verified Account';

  @override
  String get sendApplication => 'PODNESITE PRIJAVU';

  @override
  String get cleanupFeatured => 'ČIŠĆI NEVAŽEĆE UNOSE';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Očišćeno $count nevažećih unosa.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Pretplatite se na $name!';
  }

  @override
  String get subscribeBenefit =>
      'Pristupite ekskluzivnom sadržaju i podržite svog autora.';

  @override
  String get startSubscription => 'POČNITE PRETPLATU';

  @override
  String get searchPlaceholder => 'Traži knjigu ili autora...';

  @override
  String get noResultsFound => 'Nema pronađenih rezultata';

  @override
  String get offlineSyncError =>
      'Vanmrežna sinhronizacija podataka nije uspjela.';

  @override
  String get minWithdrawLimit => 'Minimalni limit povlačenja';

  @override
  String get minWithdrawLimitShort => 'Min. Povuci se';

  @override
  String get insufficientLimit => 'Insufficient Limit';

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
  String get subscriptionIncome => 'Prihodi od pretplate';

  @override
  String get chapterSaleIncome => 'Poglavlje Prihodi od prodaje';

  @override
  String get unknownReader => 'Unknown Reader';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / Wallet ID';

  @override
  String get sponsoredAd => 'Sponzorirani oglas';

  @override
  String get adDescription => 'Uklonite oglase tako što ćete dobiti Premium!';

  @override
  String get lookNow => 'Provjerite sada';

  @override
  String crossedPathMsg(String roadName) {
    return 'Ukrstili ste se u $roadName';
  }

  @override
  String get reportUser => 'Prijavi korisnika';

  @override
  String get reportReasonDesc => 'Molimo navedite razlog:';

  @override
  String get reason => 'razlog...';

  @override
  String get userUnblocked => 'Korisnik je deblokiran.';

  @override
  String get youBlockedThisUser =>
      'Blokirali ste ovog korisnika. Ne mogu poslati poruku.';

  @override
  String get editMessage => 'Uredi';

  @override
  String get deleteMessage => 'Izbriši poruku';

  @override
  String get replyMessage => 'Odgovori';

  @override
  String get messageDeleted => 'Ova poruka je izbrisana';

  @override
  String get messageEdited => '(uređeno)';

  @override
  String get you => 'Vi';

  @override
  String get privacyPolicyTitle => 'Politika privatnosti';

  @override
  String get termsOfUseTitle => 'Uslovi korišćenja';

  @override
  String get privacyPolicyContent =>
      'POLITIKA PRIVATNOSTI I ZAŠTITA PODATAKA\nPosljednje ažurirano: 27. decembra 2025\n\n1. UVOD\nCodex (\"Aplikacija\", \"Mi\"), posvećen je zaštiti privatnosti naših korisnika (\"Korisnik\", \"Vi\"). Ova Politika privatnosti detaljno objašnjava kako se vaši lični podaci prikupljaju, obrađuju, pohranjuju i dijele kada koristite našu mobilnu aplikaciju.\n\n2. PRIKUPLJENI PODACI\nZa pružanje i poboljšanje naših usluga prikupljamo sljedeće vrste podataka:\n\nA. Informacije koje dajete:\n• Informacije o nalogu: adresa e-pošte, korisničko ime, lozinka (šifrovana) i fotografija profila date prilikom registracije.\n• Korisnički sadržaj (UGC): Napisane priče, knjige, sadržaj poglavlja, komentari, umetnuti komentari i kreirane liste za čitanje.\n• Komunikacija: korespondencija sa našim timom za podršku.\n\nB. Automatski prikupljene informacije:\n• Informacije o uređaju: model uređaja, verzija operativnog sistema, jedinstveni identifikatori uređaja (ID uređaja), IP adresa.\n• Podaci o korišćenju: trajanje čitanja, pregledane stranice, klikovi, interakcije i istorija navigacije unutar aplikacije.\n• Podaci o lokaciji: Opšti podaci o lokaciji (na nivou države/grada) se mogu koristiti za analitiku (nema preciznog GPS praćenja).\n\n3. SVRHA KORIŠĆENJA PODATAKA\nPrikupljene podatke koristimo u sljedeće svrhe:\n• Pružanje usluga: Za pružanje osnovnih funkcija (čitanje/pisanje priča).\n• Personalizacija: Za preporuku knjiga koje odgovaraju vašim interesovanjima i prikazivanje relevantnih oglasa.\n• Sigurnost: Da biste spriječili prevaru, blokirajte neželjeni sadržaj i osigurajte pristup računu.\n• Analitika: Za mjerenje performansi aplikacije i ispravljanje grešaka.\n• Zakonske obaveze: Odgovoriti na pravne zahtjeve.\n\n4. USLUGE I DIJELJENJE TREĆIH STRANA\nVaši podaci se mogu dijeliti sa sljedećim pouzdanim pružateljima usluga trećih strana za rad aplikacije:\n\n• Google Firebase:\n  - Autentifikacija: Za sigurnu provjeru identiteta.\n  - Firestore & Storage: Za pohranjivanje vaših podataka i slika u oblaku.\n  - Analitika: Za anonimnu analizu statistike korištenja.\n  - Crashlytics: Za ispitivanje izvještaja o padu aplikacije.\n\n• Google AdMob:\n  - Koristi identifikatore uređaja (ID oglašavanja) za posluživanje personaliziranih oglasa u aplikaciji.\n\n5. SIGURNOST PODATAKA\nVaši podaci su zaštićeni industrijskim standardnim sigurnosnim protokolima (SSL/TLS enkripcija) i pohranjeni na sigurnim Firebase serverima. Međutim, nijedan prijenos putem interneta ne može biti zajamčen 100% siguran.\n\n6. PRIVATNOST DJECE\nNaša aplikacija nije namijenjena djeci mlađoj od 13 godina. Ako otkrijemo da smo svjesno prikupili lične podatke od djeteta mlađeg od 13 godina, odmah ćemo ih izbrisati.\n\n7. BRISANJE PODATAKA (BRISANJE NALOGA)\nKorisnici mogu trajno izbrisati svoj račun i sve lične podatke u bilo kojem trenutku koristeći opciju \"Izbriši račun\" u Postavkama. Proces brisanja je nepovratan, a sav sadržaj (priče, komentari) se uklanja iz baze podataka ili anonimizira.\n\n8. KONTAKTIRAJTE NAS\nAko imate pitanja o ovoj politici, kontaktirajte nas:\nE-pošta: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'USLOVI KORIŠĆENJA (EULA)\nPosljednje ažurirano: 27. decembra 2025\n\n1. STRANKE I PRIHVATANJE\nOvi Uvjeti korištenja su obavezujući ugovor između svakoga ko preuzme i koristi Codex aplikaciju (\"Korisnik\") i Codex (\"Kompanija\"). Korištenjem aplikacije pristajete na ove uslove.\n\n2. SIGURNOST RAČUNA\n• Korisnici su lično odgovorni za sigurnost svog naloga.\n• Deljenje lozinke je strogo zabranjeno.\n• Nije dozvoljeno kreiranje naloga u ime drugih ili lažno predstavljanje.\n\n3. POLITIKA SADRŽAJA I PONAŠANJE KORISNIKA (UGC)\nCodex omogućava korisnicima da proizvode sadržaj. Sljedeće radnje su STROGO ZABRANJENE i rezultirat će trajnim ukidanjem računa (zabranom):\n\nA. Zabranjeni sadržaj:\n• Govor mržnje: Diskriminacija i uvreda na osnovu rase, vjere, pola, seksualne orijentacije ili etničkog porijekla.\n• Nasilje i maltretiranje: prijetnje, uznemiravanje, podsticanje na samoubistvo ili tekstovi koji sadrže ekstremno nasilje.\n• Pornografija: Eksplicitni seksualni materijali i bilo koji sadržaj koji uključuje zlostavljanje djece.\n• Ilegalne aktivnosti: trgovina drogom, prodaja oružja ili poticanje na kriminal.\n\nB. Spam i manipulacija:\n• Ponavljajući komentari, lažni broj čitanja ili manipulacija sistemom.\n\n4. INTELEKTUALNO SVOJSTVO I AUTORSKA PRAVA\n• Autorska prava: Autorska prava na priče i knjige napisane na Codexu 100% PRIPADAJU VAM. Codex ne polaže pravo na vlasništvo nad vašim radom.\n• Dodjela licence: otpremanjem sadržaja u aplikaciju, Codex-u dodjeljujete svjetsku, besplatnu licencu za prikazivanje, objavljivanje, promoviranje i pohranjivanje ovog sadržaja unutar aplikacije.\n• Povreda autorskih prava: Kopiranje tuđeg dela bez dozvole (plagijat) je zabranjeno. Sadržaj koji krši autorska prava bit će uklonjen, a nalozi ponovljenih prekršitelja će biti zatvoreni.\n\n5. PRETPLATA I VIRTUALNI PROIZVODI (KOVANICE)\n• Sistem kovanica: \"Kovanice\" kupljene u aplikaciji su virtuelni proizvodi, a ne prava valuta.\n• Politika povrata novca: Zbog prirode digitalne robe, kupovina kovanica je nepovratna.\n• Model zarade: Autori mogu tražiti isplate zarađene putem sistema pretplate u okviru pravila i pragova postavljenih od strane Codexa.\n\n6. ODRICANJE ODGOVORNOSTI\nAplikacija se pruža \"KAKA JESTE\". Codex ne garantuje neprekidan rad ili rad bez grešaka ili zaštitu podataka od svih gubitaka. Codex nije odgovoran za sadržaj koji dijele korisnici.\n\n7. PROMJENE\nCodex zadržava pravo ažuriranja ovih uslova u bilo koje vrijeme. Veće promjene bit će obaviještene unutar aplikacije.';

  @override
  String get genreTraveler => 'Genre Traveler';

  @override
  String get marathonRunner => 'Marathon Runner';

  @override
  String get speedReader => 'Brzi čitač';

  @override
  String get libraryWorm => 'Library Worm';

  @override
  String get loyalReader => 'Loyal Reader';

  @override
  String get consistencyKing => 'Consistency King';

  @override
  String get bestSeller => 'Best Seller';

  @override
  String get lordOfWords => 'Gospodar riječi';

  @override
  String get firstStep => 'Prvi korak';

  @override
  String get sharer => 'Sharer';

  @override
  String get patron => 'Patron';

  @override
  String get founder => 'Član osnivača';

  @override
  String get level => 'Nivo';

  @override
  String get locked => 'LOCKED';

  @override
  String get writersOfTheDay => 'Pisci dana';

  @override
  String get noCommentsYet => 'Još nema komentara.';

  @override
  String get storyWorld => 'Story World';

  @override
  String get exploreStoryWorld => 'Istražite svijet priča';

  @override
  String get worldAndGlossary => 'Svijet i pojmovnik';

  @override
  String get timeline => 'Vremenska linija';

  @override
  String get addCharacter => 'Dodaj karakter';

  @override
  String get editCharacter => 'Uredi karakter';

  @override
  String get charNameLabel => 'Ime';

  @override
  String get charRoleLabel => 'Uloga (npr. protagonista)';

  @override
  String get charDescLabel => 'Osobine/ličnost';

  @override
  String get noCharactersYet => 'Još nema dodanih znakova.';

  @override
  String get unnamed => 'Unnamed';

  @override
  String get newEntry => 'New Entry';

  @override
  String get termNameLabel => 'Naziv termina';

  @override
  String get descriptionLabel => 'Opis';

  @override
  String get typeLocation => 'Lokacija';

  @override
  String get typeTerm => 'Termin';

  @override
  String get typeLocationLabel => 'Lokacija';

  @override
  String get typeTermLabel => 'Termin';

  @override
  String get typeItem => 'Stavka';

  @override
  String get typeMagic => 'Magic';

  @override
  String get noDescription => 'Nema opisa.';

  @override
  String get addEvent => 'Dodaj događaj';

  @override
  String get eventHint => 'Događaj Hint';

  @override
  String get addToPlaylist => 'Dodaj na listu';

  @override
  String get createPlaylist => 'Kreirajte novu listu';

  @override
  String get playlistNameHint => 'Ime liste (npr. Najbolje horor priče)';

  @override
  String get noPlaylists => 'Nemate liste.';

  @override
  String get noPublicPlaylists => 'Nema javnih lista za ovog korisnika.';

  @override
  String get addedToPlaylist => 'Dodano na listu';

  @override
  String get removedFromPlaylist => 'Uklonjeno sa liste';

  @override
  String get deletePlaylistQuestion =>
      'Jeste li sigurni da želite izbrisati ovu listu?';

  @override
  String get discussionTitle => 'Diskusije';

  @override
  String get discussionPlaceholder => 'Podijelite svoja razmišljanja...';

  @override
  String get globalFeed => 'Global';

  @override
  String get followingFeed => 'Praćenje';

  @override
  String get repost => 'Repost';

  @override
  String get reply => 'Odgovori';

  @override
  String get loadMore => 'Učitaj više';

  @override
  String characterLimit(int count) {
    return 'Preostalo: $count';
  }

  @override
  String get reposted => 'Ponovo objavljeno';

  @override
  String get discussionDetailTitle => 'Detalji diskusije';

  @override
  String get discussionDeleted => 'Ova diskusija je obrisana.';

  @override
  String get commentsTitle => 'Komentari';

  @override
  String get noComments => 'Još nema komentara.';

  @override
  String get writeComment => 'Napišite komentar...';

  @override
  String replyingTo(String userName) {
    return 'Odgovaranje na $userName';
  }

  @override
  String get hintReply => 'Napišite odgovor...';

  @override
  String get hintComment => 'Napišite komentar...';

  @override
  String get selectStory => 'Odaberite Priča';

  @override
  String get searchBook => 'Pretraži knjigu...';

  @override
  String get noResults => 'Nema rezultata.';

  @override
  String get anonymous => 'Anonymous';

  @override
  String get emptyFollowing => 'Sljedeći feed je prazan.';

  @override
  String get quoteShared => 'Citat podijeljen!';

  @override
  String get quote => 'Citat';

  @override
  String get quoteSubtitle => 'Podijelite s komentarom';

  @override
  String get reportReason => 'Prijavite razlog...';

  @override
  String get writeSomething => 'napiši nešto...';

  @override
  String get authorLabel => 'Autor';

  @override
  String get readButton => 'PROČITAJTE';

  @override
  String shareText(String content) {
    return '$content \n\nDijeljeno na Codex aplikaciji.';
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
  String get popularSearches => 'Popularna pretraživanja';

  @override
  String get discussionsTab => 'Diskusije';

  @override
  String get booksTab => 'Knjige';

  @override
  String get noDiscussionFound => 'Nije pronađena odgovarajuća diskusija.';

  @override
  String get incomeSection => 'Prihodi';

  @override
  String get blockUser => 'Blokirani korisnici';

  @override
  String get noBlockedUsers => 'Nema blokiranih korisnika.';

  @override
  String get unblockSuccess => 'Korisnik je deblokiran.';

  @override
  String get userBlocked => 'Korisnik je blokiran';

  @override
  String get reportSent => 'Izvještaj poslat.';

  @override
  String get userBlockedDescription =>
      'Ne možete vidjeti ovaj profil jer ste blokirali ovog korisnika.';

  @override
  String get unblockUserCapital => 'DEBLOKIRAJ';

  @override
  String get addToList => 'Dodaj na listu';

  @override
  String get createNewList => 'Kreirajte novu listu';

  @override
  String get listNameHint => 'Ime liste (npr. Tužne priče)';

  @override
  String get noListsYet => 'Još nemate liste.';

  @override
  String get untitledList => 'Untitled List';

  @override
  String get seeAll => 'Vidi sve';

  @override
  String get noTrendingTags => 'Još nema trendovskih oznaka';

  @override
  String get quickSearch => 'Quick Search';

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
  String get googleAccountRestored => 'Stari račun je uspješno vraćen.';

  @override
  String get ageRequiredForGoogle =>
      'Molimo odaberite datum rođenja da nastavite.';

  @override
  String get emailAlreadyInUse => 'E-pošta je već u upotrebi.';

  @override
  String get weakPassword => 'Lozinka preslaba.';

  @override
  String get passwordWrong => 'Neispravna lozinka';

  @override
  String get logoutConfirmation => 'Jeste li sigurni da se želite odjaviti?';

  @override
  String get pioneerBadge => 'Pioneer';

  @override
  String get pioneerBadgeDesc => 'Rani član Codexa';

  @override
  String registrationRank(int rank) {
    return 'Rang registracije: $rank';
  }

  @override
  String get verifiedBadge => 'Verified';

  @override
  String get verifiedBadgeDesc => 'Verified Writer';

  @override
  String get wordHunterDesc => 'Pronađeno 10.000 riječi';

  @override
  String get chapterBeastDesc => 'Pročitajte 50 poglavlja';

  @override
  String get genreTravelerDesc => 'Čitajte u 5 različitih žanrova';

  @override
  String get marathonRunnerDesc => 'Čitajte 3 sata bez prestanka';

  @override
  String get speedReaderDesc => 'Završio knjigu za jedan dan';

  @override
  String get libraryWormDesc => 'Biblioteci je dodano 20 knjiga';

  @override
  String get loyalReaderDesc => 'Prijavljen 7 dana za redom';

  @override
  String get consistencyKingDesc => 'Pisao svaki dan mesec dana';

  @override
  String get bestSellerDesc => 'Dosegnuo 1.000 čitalaca';

  @override
  String get lordOfWordsDesc => 'Napisao preko 100.000 riječi';

  @override
  String get firstStepDesc => 'Objavljena prva priča';

  @override
  String get sharerDesc => 'Podijelio 10 priča sa prijateljima';

  @override
  String get patronDesc => 'Podržao autora novčićima';

  @override
  String get founderDesc => 'Jedan od prvih 100 članova';

  @override
  String get like => 'Sviđa mi se';

  @override
  String get nope => 'Ne';

  @override
  String get superLike => 'Super Like';

  @override
  String get swipeLimitReached => 'Dosegnuto dnevno ograničenje prevlačenja!';

  @override
  String get hour => 'sat';

  @override
  String get minute => 'min';

  @override
  String get second => 'sec';

  @override
  String get charImageLabel => 'Character Image';

  @override
  String get editEntry => 'Uredi unos';

  @override
  String get type => 'Tip';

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
  String get storyTitleHint => 'Dajte svojoj priči naslov...';

  @override
  String get freeChaptersCountLabel => 'Broj besplatnih poglavlja';

  @override
  String get storySummaryHint =>
      'Napišite kratak sažetak kako biste privukli čitatelje.';

  @override
  String get trending => 'U trendu';

  @override
  String get newLabel => 'NOVO';

  @override
  String get mostPopularWork => 'Najpopularniji rad';

  @override
  String get joinedAt => 'Joined At';

  @override
  String get socialMedia => 'Društveni mediji';

  @override
  String get months => 'mjeseci';

  @override
  String get paymentMethodInfo => 'Informacije o načinu plaćanja';

  @override
  String get paymentMethodHint => 'Odaberite ili dodajte način plaćanja';

  @override
  String get systemDeduction => 'Sistemski odbitak';

  @override
  String get popularFeed => 'Popular Feed';

  @override
  String get discussionSearchHint => 'Pretraži knjigu, temu ili tag...';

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
    return 'Pogledajte listu \'$name\'! Sadrži $name priča.';
  }

  @override
  String get sharePost => 'Dijeli';

  @override
  String get noDiscussions => 'Tišina ovde. Prekini tišinu!';

  @override
  String get social => 'Društveni';

  @override
  String get system => 'Sistem';

  @override
  String get notificationsTitle => 'Obavještenja';

  @override
  String get unblockUser => 'Deblokiraj';

  @override
  String get charactersLabel => 'likovi';

  @override
  String get today => 'Danas';

  @override
  String get startDiscussion => 'Započnite diskusiju';

  @override
  String get reportPost => 'Izvještaj';

  @override
  String get legalSection => 'Pravni';

  @override
  String get noTrending => 'Još uvijek nema trendova';

  @override
  String get amount => 'Iznos';

  @override
  String get invalidFeaturedCleared => 'Nevažeći istaknuti unosi su očišćeni.';

  @override
  String get blockConfirmation =>
      'Jeste li sigurni da želite blokirati ovog korisnika?';

  @override
  String get recommendationsForYou => 'Preporuke za Vas';

  @override
  String get noRecommendations => 'Još nema preporuka.';

  @override
  String get noStoriesFound => 'Nije pronađena nijedna priča.';

  @override
  String get users => 'Korisnici';

  @override
  String get searchForUsers => 'Ukucajte za pretraživanje korisnika...';

  @override
  String get noUsersFound => 'Nije pronađen nijedan korisnik.';

  @override
  String get requests => 'Zahtjevi';

  @override
  String get matches => 'Utakmice';

  @override
  String get noMatchesYet => 'Još nema utakmica.';

  @override
  String get selected => 'Odabrano';

  @override
  String get mostLikedChapter => 'Najomiljenije poglavlje';

  @override
  String get cantMessage => 'Ne mogu poslati poruku';

  @override
  String get copy => 'Kopiraj';

  @override
  String get addSection => 'Dodaj odjeljak';

  @override
  String get popularTags => 'Popular Tags';

  @override
  String get writerStats => 'Writer Stats';

  @override
  String get mustLogin => 'Morate se prijaviti';

  @override
  String get readyToExploreWorld => 'Spremni za istraživanje novih svjetova?';

  @override
  String get viewWorld => 'View World';

  @override
  String get resume => 'Nastavi';

  @override
  String get finish => 'Završi';

  @override
  String get tags => 'Oznake';

  @override
  String get adultContentWarning => 'Upozorenje o sadržaju za odrasle (18+)';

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
  String get contentLoadError => 'Greška pri učitavanju sadržaja.';

  @override
  String get paymentError => 'Greška u plaćanju';

  @override
  String get errorGeneric => 'Greška';

  @override
  String get storyLanguage => 'Jezik priče';

  @override
  String get contentLanguagePref => 'Postavke jezika sadržaja';

  @override
  String get contentLangDesc =>
      'Sadržaj na kojem jeziku biste željeli vidjeti na stranici Istraži?';

  @override
  String get contentSection => 'SADRŽAJ';

  @override
  String get chinese => 'Kineski';

  @override
  String get hindi => 'Hindi';

  @override
  String get portuguese => 'portugalski';

  @override
  String get japanese => 'Japanski';

  @override
  String get arabic => 'arapski';

  @override
  String get korean => 'Korean';

  @override
  String get sendFeedback => 'Pošalji povratne informacije';

  @override
  String get feedbackPlaceholder => 'Napišite grešku, prijedlog ili žalbu...';

  @override
  String get feedbackSent => 'Poruka poslana!';

  @override
  String get noFeedback => 'Još nema poruka.';

  @override
  String get writeReply => 'Napišite svoj odgovor...';

  @override
  String get replySent => 'Odgovor je poslan!';

  @override
  String get systemAndFeedback => 'Sistem';

  @override
  String get signature => 'Potpis';

  @override
  String get codexTeam => 'CODEX Team';

  @override
  String get feedbackTitle => 'Povratne informacije';

  @override
  String get feedbackSubtitle => 'Željeli bismo čuti od vas!';

  @override
  String get feedbackHint => 'Napišite svoje povratne informacije ovdje...';

  @override
  String get feedbackError =>
      'Povratne informacije nisu mogle biti poslane. Molimo pokušajte ponovo kasnije.';

  @override
  String get feedbackTypeLabel => 'Vrsta povratne informacije';

  @override
  String get bugReport => 'Izvještaj o grešci';

  @override
  String get featureRequest => 'Zahtjev za funkciju';

  @override
  String get generalFeedback => 'General Feedback';

  @override
  String get selectFeedbackType => 'Odaberite vrstu povratne informacije';

  @override
  String get feedbackTypeRequired => 'Vrsta povratne informacije je obavezna.';

  @override
  String get yourMessage => 'Vaša poruka';

  @override
  String get adminReply => 'Odgovor administratora';

  @override
  String get waitingForReply => 'Čeka se odgovor...';

  @override
  String get updateAvailableTitle => 'Novo ažuriranje dostupno!';

  @override
  String get updateAvailableDesc =>
      'Preuzmite ažuriranje za bolje iskustvo i nove funkcije.';

  @override
  String get updateRequiredDesc =>
      'Morate instalirati ovo ažuriranje da nastavite koristiti aplikaciju.';

  @override
  String get updateNowButton => 'Ažurirajte odmah';

  @override
  String get updateLaterButton => 'Kasnije';

  @override
  String get updateRequiredWarning => 'Ovo ažuriranje je potrebno';

  @override
  String get tutorialHomeWalletTitle => 'Novčanik i prodavnica';

  @override
  String get tutorialHomeWalletDesc =>
      'Pogledajte stanje vašeg Codex Coin-a i kupite nove kovanice u trgovini.';

  @override
  String get tutorialHomeNotificationsTitle => 'Obavještenja';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Primajte trenutna obavještenja o svojim pričama i novim pratiocima.';

  @override
  String get tutorialHomeChatTitle => 'Poruke';

  @override
  String get tutorialHomeChatDesc => 'Poruka sa drugim piscima i čitaocima.';

  @override
  String get tutorialHomeForumTitle => 'Forum i diskusija';

  @override
  String get tutorialHomeForumDesc =>
      'Koristite ovdje da komunicirate sa zajednicom i razgovarate o temama.';

  @override
  String get tutorialHomeWriteTitle => 'Write Story';

  @override
  String get tutorialHomeWriteDesc =>
      'Kliknite na ovo dugme da kreirate svoju priču i objavite je svetu.';

  @override
  String get tutorialHomeProfileTitle => 'Moj profil';

  @override
  String get tutorialHomeProfileDesc =>
      'Idite ovdje da upravljate svojim pričama i postavkama profila.';

  @override
  String get tutorialHomeMatchTitle => 'Writer Match';

  @override
  String get tutorialHomeMatchDesc =>
      'Upotrijebite ovo dugme za otkrivanje novih pisaca i povezivanje s njima! Hajde da probamo.';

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
      'Ovdje ažurirajte svoju biografiju, korisničko ime i profilne fotografije.';

  @override
  String get tutorialProfileSettingsTitle => 'Postavke';

  @override
  String get tutorialProfileSettingsDesc =>
      'Ovdje upravljajte postavkama aplikacije, postavkama privatnosti i temom.';

  @override
  String get tutorialSearchTitle => 'Sveobuhvatna pretraga';

  @override
  String get tutorialSearchDesc =>
      'Pretražujte po nazivu priče, autoru ili ključnim riječima.';

  @override
  String get tutorialSearchCategoriesTitle => 'Kategorije';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Filtrirajte priče odabirom žanrova koji vas zanimaju.';

  @override
  String get tutorialDiscussionTitle => 'Teme za diskusiju';

  @override
  String get tutorialDiscussionDesc =>
      'Pogledajte trenutne diskusije u kojima možete komunicirati sa zajednicom.';

  @override
  String get tutorialDiscussionAddTitle => 'Otvorite novu temu';

  @override
  String get tutorialDiscussionAddDesc =>
      'Koristite ovo dugme da započnete sopstvenu temu za diskusiju.';

  @override
  String get tutorialCoinPackagesTitle => 'Codex Coin Paketi';

  @override
  String get tutorialCoinPackagesDesc =>
      'Nabavite novčiće za pristup originalnim pričama i podršku piscima.';

  @override
  String get tutorialCoinFreeTitle => 'Free Coin';

  @override
  String get tutorialCoinFreeDesc =>
      'Zaradite besplatne novčiće gledajući oglase ili dnevne bonuse.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Rang filteri';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Pogledajte najbolje sedmične, mjesečne ili za sva vremena.';

  @override
  String get tutorialLeaderboardListTitle => 'Podijum';

  @override
  String get tutorialLeaderboardListDesc =>
      'Otkrijte najpopularnije pisce i priče aplikacije.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Story Cover';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Otpremite upečatljivu naslovnu fotografiju da impresionirate čitaoce.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Story Details';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Definirajte svoju priču postavljanjem naslova, sažetka i žanrova.';

  @override
  String get tutorialWriteStatsTitle => 'Writer Stats';

  @override
  String get tutorialWriteStatsDesc =>
      'Ovdje pratite ukupno čitanje, lajkove i pratioce vaših priča.';

  @override
  String get tutorialWriteCreateTitle => 'Kreirajte novu priču';

  @override
  String get tutorialWriteCreateDesc =>
      'Oslobodite svoju maštu! Koristite ovo dugme za početak pisanja nove priče.';

  @override
  String get tutorialReadingSettingsTitle => 'Postavke izgleda';

  @override
  String get tutorialReadingSettingsDesc =>
      'Podesite veličinu fonta, vrstu i boju pozadine kako želite.';

  @override
  String get tutorialReadingTtsTitle => 'Glasovno čitanje';

  @override
  String get tutorialReadingTtsDesc =>
      'Želite da slušate priču? Počnite čitanje glasa pomoću ovog dugmeta.';

  @override
  String get tutorialReadingLikeTitle => 'Lajkujte i komentirajte';

  @override
  String get tutorialReadingLikeDesc =>
      'Lajkujte priču da podržite autora i podijelite misli u komentarima.';

  @override
  String get tutorialMatchCardTitle => 'Writer Cards';

  @override
  String get tutorialMatchCardDesc =>
      'Ovdje pogledajte profile pisaca i popularne priče.';

  @override
  String get tutorialMatchLikeTitle => 'Sviđa mi se';

  @override
  String get tutorialMatchLikeDesc =>
      'Prevucite udesno ili pritisnite ovo dugme da vam se sviđa pisac.';

  @override
  String get tutorialMatchDislikeTitle => 'Proći';

  @override
  String get tutorialMatchDislikeDesc =>
      'Prevucite lijevo ili pritisnite ovo dugme ako vas ne zanima.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Super Like';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Sviđa vam se puno? Super lajk za privlačenje pažnje!';

  @override
  String get tutorialSkip => 'SKIP';

  @override
  String get tutorialContinueReadingTitle => 'Nastavite čitati';

  @override
  String get tutorialContinueReadingDesc =>
      'Nastavite svoje priče odakle ste stali.';

  @override
  String get tutorialStoryCardsTitle => 'Story Cards';

  @override
  String get tutorialStoryCardsDesc =>
      'Dodirnite da počnete čitati ili vidjeti detalje.';

  @override
  String get tutorialLibraryTitle => 'Vaša biblioteka';

  @override
  String get tutorialLibraryDesc =>
      'Pristupite svojim sačuvanim pričama, preuzimanjima i listama za čitanje ovdje.';

  @override
  String get tutorialMenuSettingsTitle => 'Meni i Postavke';

  @override
  String get tutorialMenuSettingsDesc =>
      'Pronađite postavke, opcije teme, rang listu i još mnogo toga u ovom meniju.';

  @override
  String get tutorialWelcomeTitle => 'Dobrodošli u Codex!';

  @override
  String get tutorialWelcomeDesc =>
      'Hajde da vam predstavimo aplikaciju. Dodirnite bilo gdje da nastavite ili preskočite obilazak.';

  @override
  String get totalLabel => 'ukupno';

  @override
  String get reactionsLabel => 'Reakcije';

  @override
  String get voiceNotesLabel => 'Glasovne bilješke';

  @override
  String get recordLabel => 'Zapis';

  @override
  String get noVoiceNotes => 'Još nema govornih bilješki';

  @override
  String get firstVoiceNotePrompt => 'Ostavite prvu glasovnu notu!';

  @override
  String get microphonePermissionRequired => 'Potrebna je dozvola za mikrofon';

  @override
  String get saveVoiceNote => 'Sačuvaj glasovnu bilješku';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Snimak glasa za paragraf $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Max $time';
  }

  @override
  String get startRecordingPrompt => 'Dodirnite dugme da započnete snimanje';

  @override
  String get voiceNoteUploadError =>
      'Otpremanje glasovne bilješke nije uspjelo';

  @override
  String get report => 'Izvještaj';

  @override
  String get podcastStudio => 'Podcast Studio';

  @override
  String get soundEffects => 'Zvučni efekti';

  @override
  String get startNarrationPrompt =>
      'Dodirnite dugme za snimanje da započnete pripovedanje poglavlja';

  @override
  String get narrationUploading => 'Prijenos naracije...';

  @override
  String get narrationUploadSuccess => 'Uspješno otpremljeno!';

  @override
  String get narrationUploadError => 'Otpremanje nije uspjelo';

  @override
  String get selectNarration => 'Odaberite Naracija';

  @override
  String narratorLabel(String name) {
    return 'Narator: $name';
  }

  @override
  String get noNarrations => 'Još nema naracija';

  @override
  String get firstNarrationPrompt => 'Snimite prvu audio knjigu!';

  @override
  String get pendingNarrationsEmpty => 'Nema naracija na čekanju';

  @override
  String get approve => 'Odobre';

  @override
  String get nowPlaying => 'SADA SE IGRA';

  @override
  String get sleepTimer => 'Sleep Timer';

  @override
  String minutesLabel(int minutes) {
    return '$minutes minuta';
  }

  @override
  String get endOfChapter => 'Kraj poglavlja';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Zaustavite se nakon $minutes minuta';
  }

  @override
  String get newAudioChapter => 'Novo audio poglavlje';

  @override
  String get editAudioChapter => 'Uredi poglavlje';

  @override
  String get recordingStatusLabel => 'Snimanje...';

  @override
  String get recordingCompleteLabel => 'Snimanje je završeno';

  @override
  String get rerecordLabel => 'Ponovo snimite';

  @override
  String get readyToRecordLabel => 'Spreman za snimanje';

  @override
  String get startRecordingActionLabel =>
      'Dodirnite dugme da započnete snimanje';

  @override
  String get storyFormat => 'Story Format';

  @override
  String get writtenStory => 'Written Story';

  @override
  String get writeText => 'Napišite kao tekst';

  @override
  String get audioStory => 'Audio priča';

  @override
  String get recordAudio => 'Snimite kao audio';

  @override
  String get audioStoryInfo =>
      'Svoju priču ćete snimiti kao audio. Svako poglavlje možete čitati uz pomoć mikrofona.';

  @override
  String get effectRain => 'Kiša';

  @override
  String get effectThunder => 'Thunder';

  @override
  String get effectWind => 'Vjetar';

  @override
  String get effectFire => 'Vatra';

  @override
  String get effectOcean => 'Ocean Waves';

  @override
  String get effectBirds => 'Ptice';

  @override
  String get effectFootsteps => 'Stope';

  @override
  String get effectDoor => 'Otvaranje vrata';

  @override
  String get effectKnock => 'Door Knocking';

  @override
  String get effectGlass => 'Razbijanje stakla';

  @override
  String get effectSuspense => 'Napetost';

  @override
  String get effectRomantic => 'Romantično';

  @override
  String get effectHappy => 'Happy';

  @override
  String get effectSad => 'Sad';

  @override
  String get effectHorror => 'Užas';

  @override
  String get effectCrowd => 'Gužva';

  @override
  String get effectCity => 'Grad';

  @override
  String get effectForest => 'Šuma';

  @override
  String get anonymousLabel => 'Anonymous';

  @override
  String get categoryNature => 'Priroda';

  @override
  String get categoryAction => 'Akcija';

  @override
  String get categoryMusic => 'Muzika';

  @override
  String get categoryAmbience => 'Ambijent';

  @override
  String get pleaseEnterChapterTitle => 'Molimo unesite naslov poglavlja';

  @override
  String get pleaseRecordAudio => 'Molimo snimite audio';

  @override
  String get paragraph => 'Paragraf';

  @override
  String get noPendingNarrations => 'Nema naracija na čekanju';

  @override
  String effectsCount(int count) {
    return '$count efekti';
  }

  @override
  String get studioGain => 'Dobitak';

  @override
  String get studioReverb => 'Reverb';

  @override
  String get studioNoiseReduction => 'Smanjenje buke';

  @override
  String get micSettings => 'Postavke mikrofona';

  @override
  String get waveform => 'Waveform';

  @override
  String get fromYourVoice => 'Iz vašeg glasa';

  @override
  String get listenNow => 'Slušajte sada';

  @override
  String get minutes => 'Minute';

  @override
  String get effectPiano => 'Klavir';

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
  String get studioAudioCleaning => 'Audio Cleaning';

  @override
  String get studioEffectsLibrary => 'Biblioteka efekata';

  @override
  String get authorNote => 'Napomena autora';

  @override
  String get listenAuthorNote => 'Poslušajte bilješku autora';

  @override
  String get addToCollection => 'Dodaj u kolekciju';

  @override
  String get createCollection => 'Kreiraj kolekciju';

  @override
  String get collectionName => 'Naziv kolekcije';

  @override
  String get myCollections => 'Moje kolekcije';

  @override
  String get readyToRecord => 'Spreman za snimanje';

  @override
  String get script => 'Skripta';

  @override
  String get autoScroll => 'Auto Scroll';

  @override
  String get discardRecordingTitle => 'Odbaci snimanje';

  @override
  String get discardRecordingDesc => 'Odbaci opis snimanja';

  @override
  String get uploadSuccess => 'Upload uspješno';

  @override
  String uploadFailed(String error) {
    return 'Otpremanje nije uspjelo';
  }

  @override
  String get narrationPublishedTitle => 'Naration Published';

  @override
  String get narrationPublishedDesc => 'Naracija Objavljeno Opis';

  @override
  String get micPermissionRequired => 'Potrebna je dozvola za mikrofon';

  @override
  String get giftLabel => 'Gift Label';

  @override
  String get bookmark => 'Bookmark';

  @override
  String get bookmarkAdded => 'Oznaka je dodana';

  @override
  String get bookmarkRemoved => 'Oznaka je uklonjena';

  @override
  String get selectGift => 'Odaberite Poklon';

  @override
  String giftSent(String name) {
    return 'Poklon poslan na: $name';
  }

  @override
  String get premiumListening => 'Premium Listening';

  @override
  String get noCollectionsYet => 'Još nema kolekcija.';

  @override
  String get createFirstCollection => 'Kreirajte svoju prvu kolekciju!';

  @override
  String storiesCount(int count) {
    return '$count priče';
  }

  @override
  String get addedToCollection => 'Dodano u kolekciju';

  @override
  String get removedFromCollection => 'Uklonjeno iz kolekcije';

  @override
  String get reviewRecording => 'Pregledajte snimanje';

  @override
  String get rerecord => 'Record';

  @override
  String get exitRecordingTitle => 'Izađite iz snimanja';

  @override
  String get exitRecordingMessage => 'Izađite iz poruke snimanja';

  @override
  String get effectAdded => 'Efekat je dodat';

  @override
  String get cutRegions => 'Cut Regions';

  @override
  String get recording => 'Snimanje';

  @override
  String get ready => 'Spreman';

  @override
  String get voiceNote => 'Glasovna nota';

  @override
  String get ecoCancellation => 'Eco Cancellation';

  @override
  String get audioCompression => 'Audio kompresija';

  @override
  String get scriptReading => 'Čitanje';

  @override
  String get scriptWriting => 'Pisanje';

  @override
  String get scriptWritingHint => 'Savjet za pisanje skripte';

  @override
  String get enterScriptHint => 'Unesite savjet za skriptu';

  @override
  String get audioEditor => 'Audio Editor';

  @override
  String get trimAudio => 'Trim Audio';

  @override
  String get audioEffects => 'Audio efekti';

  @override
  String get fadeEffects => 'Fade Effects';

  @override
  String get backgroundMusic => 'Muzika u pozadini';

  @override
  String get noiseReduction => 'Smanjenje buke';

  @override
  String get bassBoost => 'Bass Boost';

  @override
  String get reverb => 'Reverb';

  @override
  String get duration => 'Trajanje';

  @override
  String get applyChanges => 'Primijeni promjene';

  @override
  String get bgMusicRain => 'Kiša';

  @override
  String get bgMusicForest => 'Šuma';

  @override
  String get bgMusicPiano => 'klavir';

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
  String get treble => 'Visoki tonovi';

  @override
  String get reset => 'Reset';

  @override
  String get addBookmark => 'Dodaj Bookmark';

  @override
  String get bookmarks => 'Bookmarks';

  @override
  String get noBookmarks => 'Još nema oznaka.';

  @override
  String get downloadForOffline => 'Preuzmite van mreže';

  @override
  String get downloading => 'Preuzimanje...';

  @override
  String get deleteDownload => 'Izbriši preuzimanje';

  @override
  String get deleteDownloadConfirm => 'Izbrišite preuzimanje Potvrdite';

  @override
  String get shareAtTime => 'Podijelite na vrijeme';

  @override
  String get searchWord => 'Search Word';

  @override
  String get chapterTitle => 'Naslov poglavlja';

  @override
  String get apply => 'Prijavite se';

  @override
  String get maxDistance => 'Max Distance';

  @override
  String get defaultUserName => 'Korisnik';

  @override
  String get insufficientCoinsForSuperLike =>
      'Nedovoljno novčića za izbor urednika!';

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
  String get audioNote => 'Audio Note';

  @override
  String get commentAction => 'Komentar';

  @override
  String get commentNotificationTitle => 'Novi komentar na Vašu priču! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username je komentirao citat: \"$username\"';
  }

  @override
  String get tokenError => 'Podaci o tokenu nisu dostupni.';

  @override
  String get socialLikeNotifTitle => 'New Like';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name se sviđa tvoj post: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'New Reply';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name je odgovorio na tvoj post: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Citirano';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name je citirao tvoj post: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'Ponovo objavljeno';

  @override
  String socialRepostNotifBody(String name) {
    return '$name je ponovo objavio vašu objavu.';
  }

  @override
  String get codexCoinRateTR => '1 Codex kovanica = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 Codex Coin = 0,20';

  @override
  String codexCoinLabel(int amount) {
    return 'iznos CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Upravljanje i postavke';

  @override
  String get loginRequired => 'Molimo prijavite se';

  @override
  String get noDrafts => 'Nema pronađenih nacrta.';

  @override
  String get defaultShareText => 'Citat iz Codex priča...';

  @override
  String get requiredField => 'Ovo polje je obavezno';

  @override
  String get passwordMismatch => 'Lozinke se ne podudaraju';

  @override
  String get other => 'Ostalo';

  @override
  String get postUpdated => 'Objava ažurirana!';

  @override
  String get commentDeleted => 'Komentar je obrisan!';

  @override
  String get editComment => 'Uredi komentar';

  @override
  String get commentUpdated => 'Komentar je ažuriran!';

  @override
  String get userBlockedYou => 'Ovaj korisnik vas je blokirao';

  @override
  String get unblock => 'Deblokiraj';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'AKTIVNO';

  @override
  String get premiumFeatureNoAds => 'Iskustvo bez oglasa';

  @override
  String get premiumFeatureMonthlyCoins => '45 Codex kovanica svakog mjeseca';

  @override
  String get premiumFeatureBadge => 'Ekskluzivna premium značka';

  @override
  String premiumExpiryDate(String date) {
    return 'Ističe: $date';
  }

  @override
  String get purchaseButton => 'Kupovina';

  @override
  String get restorePurchases => 'Vratite kupovine';

  @override
  String get coinPackageSubtitle => 'Codex Coin Package';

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
  String get premiumActiveTitle => 'Premium Active! 🌟';

  @override
  String get premiumActiveBody =>
      'Vaše Codex Premium članstvo je uspješno aktivirano. Hvala!';

  @override
  String get coinsLoadedTitle => 'Kovanice učitane 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Novčići dodani na vaš račun. Sretno čitanje!';
  }

  @override
  String get editorsChoiceDesc => 'Obavezno pročitati, svakako pogledajte';

  @override
  String get channels => 'Kanali';

  @override
  String get createChannel => 'Kreiraj kanal';

  @override
  String get channelDesc => 'Opis';

  @override
  String get channelNameHint => 'Na primjer: Book Club';

  @override
  String get joinChannel => 'Pridružite se kanalu';

  @override
  String get channelMembers => 'Članovi';

  @override
  String get noChannels => 'Još nema kanala. Kreirajte jedan!';

  @override
  String get createChannelTitle => 'Kreiraj kanal';

  @override
  String get noPinnedMessages => 'Nema zakačenih poruka.';

  @override
  String pinnedBy(String senderName) {
    return 'Zakačio $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Aktivan je spori način rada. Molimo pričekajte ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Učitavanje medija...';

  @override
  String get shareImage => 'Podijelite sliku';

  @override
  String get shareVideo => 'Podijelite video';

  @override
  String get camera => 'Kamera';

  @override
  String get moderationSettings => 'Postavke moderacije';

  @override
  String get slowMode => 'Slow Mode';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s vrijeme čekanja između poruka';
  }

  @override
  String get selectDuration => 'Odaberite trajanje';

  @override
  String userMutedFor(String duration) {
    return 'Korisnik je isključen za $duration';
  }

  @override
  String get myProfile => 'Moj profil';

  @override
  String get promoteToAdmin => 'Promovirajte u Admin';

  @override
  String get demoteAdmin => 'Ukloni administratora';

  @override
  String get muteUser => 'Mute';

  @override
  String get kick => 'Kick';

  @override
  String get ban => 'Ban';

  @override
  String get unpinMessage => 'Otkvači poruku';

  @override
  String get pinMessage => 'Pin Message';

  @override
  String welcomeToRoom(String roomName) {
    return 'Dobrodošli u sobu # $roomName!';
  }

  @override
  String get startConversation => 'Započni razgovor.';

  @override
  String get typeToSearch => 'Unesite za pretragu';

  @override
  String noResultsFor(String query) {
    return 'Nema rezultata za \"$query\"';
  }

  @override
  String get changePassword => 'Promijeni lozinku';

  @override
  String get oldPassword => 'Stara lozinka';

  @override
  String get newPassword => 'Nova lozinka';

  @override
  String get passwordRequired => 'Potrebna je lozinka';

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
  String get createTextChannel => 'Kreirajte tekstualni kanal';

  @override
  String get textChannel => 'Text Channel';

  @override
  String get lockedChannel => 'Zaključan kanal (šifrirano)';

  @override
  String get editChannel => 'Uredi kanal';

  @override
  String get channelDescription => 'Opis kanala';

  @override
  String get members => 'ČLANOVI';

  @override
  String get online => 'ONLINE';

  @override
  String get offline => 'Offline';

  @override
  String get owner => 'Vlasnik';

  @override
  String get admin => 'Admin';

  @override
  String slowModeDesc(int seconds) {
    return 'Članovi mogu slati poruku svakih $seconds sekundi.';
  }

  @override
  String get channelCreated => 'Kanal je uspješno kreiran';

  @override
  String get channelDeleted => 'Kanal je izbrisan';

  @override
  String get deleteChannelConfirm =>
      'Jeste li sigurni da želite izbrisati ovaj kanal? Ne može se poništiti.';

  @override
  String get leaveChannelConfirm =>
      'Jeste li sigurni da želite napustiti ovaj kanal?';

  @override
  String get messagePinned => 'Poruka je zakačena';

  @override
  String get messageUnpinned => 'Poruka je otkačena';

  @override
  String get searchChannels => 'Traži kanale';

  @override
  String get searchMembers => 'Traži članove';

  @override
  String get noMembers => 'Nije pronađen nijedan član';

  @override
  String get gallery => 'Galerija';

  @override
  String get copyText => 'Kopiraj tekst';

  @override
  String get readingListCreated => 'Lista za čitanje kreirana';

  @override
  String get readingListDeleted => 'Lista za čitanje je izbrisana';

  @override
  String get addToReadingList => 'Dodaj na listu za čitanje';

  @override
  String get createReadingList => 'Kreirajte listu za čitanje';

  @override
  String get publicList => 'Javno';

  @override
  String get privateList => 'Privatna lista';

  @override
  String get emptyReadingList => 'Ova lista za čitanje je prazna';

  @override
  String get join => 'Pridružite se';

  @override
  String get required => 'Obavezno';

  @override
  String get closeSearch => 'Zatvorite pretragu';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Pogledajte listu za čitanje \'$listName\' koju sam napravio na Codexu! Sadrži $listName sjajnih priča.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Moja lista za čitanje Codexa: $listName';
  }

  @override
  String get noReadingListsCreated => 'Još niste kreirali nijednu listu.';

  @override
  String get noPublicReadingLists => 'Nema javnih lista za ovog korisnika.';

  @override
  String get untitledCollection => 'Untitled Collection';

  @override
  String get shareList => 'Share List';

  @override
  String get addMembers => 'Dodaj članove';

  @override
  String get broadcastChannel => 'Broadcast Channel';

  @override
  String get broadcastRoom => 'Broadcast Room';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Samo administratori mogu objavljivati u ovoj prostoriji.';

  @override
  String get roomCapacity => 'Kapacitet sobe';

  @override
  String get unlimited => 'Neograničeno';

  @override
  String usersCount(int count) {
    return '$count Korisnici';
  }

  @override
  String get roomFull => 'Room Full';

  @override
  String get joinRoom => 'Pridružite se sobi';

  @override
  String chapterAge(String age) {
    return 'Poglavlje $age';
  }

  @override
  String get synopsis => 'Sinopsis';

  @override
  String get nextBook => 'Sledeća knjiga';

  @override
  String get currentlyReading => 'Trenutno čitam';

  @override
  String get editorsChoiceAction => 'Izbor urednika';

  @override
  String matchScore(int score) {
    return '%$score podudaranje';
  }

  @override
  String get nearby => 'U blizini';

  @override
  String get editMatchProfile => 'Uredi profil utakmice';

  @override
  String get photosMax5 => 'Fotografije (maks. 6)';

  @override
  String get booksReadCount => 'Books Read';

  @override
  String get favoriteBook => 'Omiljena knjiga';

  @override
  String get top10Books => 'Omiljene knjige';

  @override
  String get bookLabel => 'Book';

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
  String get codexChatTitle => 'Razgovarajte sa Codexom';

  @override
  String get codexChatSubtitle => 'Razgovarajte sa likovima';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Priprema Codexa...';

  @override
  String get codexActivate => 'Aktivirajte Codex';

  @override
  String get codexLoadingInfo =>
      'Preuzimanje Codex motora (~2,5 GB). Ovo je jednokratni proces za potpuno offline korištenje.';

  @override
  String get codexFirstTimeInfo =>
      'Da ćaskam sa ovim likom, moram da preuzmem Codex engine na vaš telefon (~2,5 GB). Kada se preuzme, radi 100% van mreže.';

  @override
  String get stopDownload => 'Zaustavi preuzimanje';

  @override
  String get codexOfflineSupport => 'Nije potreban internet nakon preuzimanja';

  @override
  String get poweredByCodex => 'Powered by Codex';

  @override
  String get aboutCodex => 'O Codexu';

  @override
  String get codexDescription =>
      'Codex je vlasnički AI motor razvijen posebno za Codex Story. Sva obrada se odvija direktno na vašem uređaju.';

  @override
  String get codexLabelEngine => '🚀 Motor';

  @override
  String get codexLabelPrivacy => '🔒 Privatnost';

  @override
  String get codexLabelInternet => '🌐 Internet';

  @override
  String get codexLabelChat => '💬 Ćaskanje';

  @override
  String get codexStatusUnlimitedChat => 'Neograničeno slanje poruka';

  @override
  String get codexStatusPrivacyInfo => 'Podaci nikada ne napuštaju uređaj';

  @override
  String get codexStatusNoInternet => 'Nije potrebno (Potpuno van mreže)';

  @override
  String get codexStatusCheckingDevice => 'Provjera uređaja...';

  @override
  String get codexStatusCheckingModel => 'Provjera fajla modela...';

  @override
  String get codexStatusLoadingContext =>
      'Učitavanje poglavlja i konteksta karaktera...';

  @override
  String get codexStatusStartingSession => 'Početak sesije karaktera...';

  @override
  String get codexToChatWith => 'razgovarati sa';

  @override
  String codexChatHint(String characterName) {
    return 'Razgovaraj sa $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'Datoteka modela nije pronađena. Prvo preuzmite.';

  @override
  String get storyWorldTitle => 'Story World';

  @override
  String get charactersTab => 'likovi';

  @override
  String get glossaryTab => 'Glossary';

  @override
  String get timelineTab => 'Vremenska linija';

  @override
  String get factionsTab => 'Frakcije';

  @override
  String get worldMapTab => 'Karta svijeta';

  @override
  String get relationMapTab => 'Mapa odnosa';

  @override
  String get factionName => 'Ime frakcije';

  @override
  String get factionMotto => 'Moto';

  @override
  String get factionMottoHint => 'Primer: Jedinstvo je snaga...';

  @override
  String get factionDescription => 'Opis';

  @override
  String get factionColor => 'Boja';

  @override
  String get factionMembers => 'Članovi';

  @override
  String get addFaction => 'Dodaj frakciju';

  @override
  String get editFaction => 'Uredi frakciju';

  @override
  String get noFactionsYet => 'Još nije dodana nijedna frakcija.';

  @override
  String get selectMembers => 'Odaberite Članovi';

  @override
  String memberCount(int count) {
    return '$count Članovi';
  }

  @override
  String get addRelation => 'Dodaj relaciju';

  @override
  String get editRelation => 'Uredi relaciju';

  @override
  String get relationType => 'Tip';

  @override
  String get relationRomantic => '❤️ Romantično';

  @override
  String get relationEnemy => '⚔️ Neprijatelj';

  @override
  String get relationFamily => '👨‍👩‍👧 Porodica';

  @override
  String get relationAlly => '🤝 Ally';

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
  String get relationMysterious => '❓ Misteriozno';

  @override
  String get relationDescription => 'Opis';

  @override
  String get relationStrength => 'Snaga odnosa';

  @override
  String get relationDirection => 'Smjer';

  @override
  String get oneWay => 'One Way';

  @override
  String get twoWay => 'Two Way';

  @override
  String get showAll => 'Sve';

  @override
  String get connections => 'veze';

  @override
  String get noRelationsYet => 'Još uvijek nisu dodani odnosi karaktera.';

  @override
  String get selectCharacter => 'Odaberite Znak';

  @override
  String get fromCharacter => 'Od';

  @override
  String get toCharacter => 'To';

  @override
  String get characterStatus => 'Status';

  @override
  String get statusAlive => 'Živ';

  @override
  String get statusDead => 'Mrtav';

  @override
  String get statusMissing => 'Nedostaje';

  @override
  String get statusUnknown => 'Nepoznato';

  @override
  String get firstAppearance => 'First Appearance';

  @override
  String get firstAppearanceHint => 'Primjer: Poglavlje 3';

  @override
  String get personalityTraits => 'Osobine ličnosti';

  @override
  String get addTrait => 'Dodaj osobinu';

  @override
  String get traitName => 'Ime osobine';

  @override
  String get traitNameHint => 'Primer: Hrabrost';

  @override
  String get traitValue => 'vrijednost (1-10)';

  @override
  String get characterGallery => 'Galerija likova';

  @override
  String get addImage => 'Dodaj sliku';

  @override
  String get characterProfile => 'Profil karaktera';

  @override
  String get worldMap => 'Karta svijeta';

  @override
  String get uploadMap => 'Upload Map';

  @override
  String get addPin => 'Dodaj pin';

  @override
  String get editPin => 'Uredi Pin';

  @override
  String get pinTitle => 'Naziv lokacije';

  @override
  String get pinDescription => 'Opis lokacije';

  @override
  String get noPinsYet => 'Još nema dodanih čioda.';

  @override
  String get noMapYet => 'Još nije učitana mapa svijeta.';

  @override
  String get tapToAddPin => 'Dodirnite mapu da dodate pin';

  @override
  String get authorControls => 'Autorske kontrole';

  @override
  String get visibilitySettings => 'Postavke vidljivosti';

  @override
  String get hideItem => 'Sakrij se';

  @override
  String get showItem => 'Pokaži';

  @override
  String get spoilerProtection => 'Zaštita spojlera';

  @override
  String get visibleAfterChapter => 'Vidljivo nakon poglavlja';

  @override
  String get worldStats => 'World Stats';

  @override
  String get hiddenItems => 'Hidden Items';

  @override
  String get visibleItems => 'Vidljive stavke';

  @override
  String get exploreWorld => 'Istražite svijet';

  @override
  String get worldBuilding => 'World Building';

  @override
  String get noContentYet => 'Još uvijek nije dodan sadržaj.';

  @override
  String get writeToCreateStory => 'Pišite da stvorite priču';

  @override
  String get recordToCreateStory => 'Snimite da kreirate priču';

  @override
  String get voiceNoteManagementDesc =>
      'Uz vašu priču je priložena glasovna bilješka. šta biste željeli raditi?';

  @override
  String get draftAutoLoaded => 'Nacrt automatski učitan';

  @override
  String get draftFound => 'Nacrt pronađen';

  @override
  String get draftRestoreQuestion =>
      'Imate nesačuvan nacrt. Želite li ga učitati?';

  @override
  String get noDelete => 'Ne, Izbriši';

  @override
  String get yesLoad => 'Da, učitaj';

  @override
  String get selectHint => 'Odaberite...';

  @override
  String get currentMembers => 'Trenutni članovi';

  @override
  String get charactersCount => 'count Characters';

  @override
  String get wordCountLabel => 'count Words';

  @override
  String get overview => 'Pregled';

  @override
  String get analytics => 'Analitika';

  @override
  String get quickLook => 'Quick Look';

  @override
  String get likesNoun => 'Sviđa mi se';

  @override
  String get commentsNoun => 'Komentari';

  @override
  String get libraryNoun => 'Biblioteka';

  @override
  String get authorNoteTab => 'Napomena autora';

  @override
  String get storyTip => 'Story Tip';

  @override
  String get dashboardAuthorNoteDesc =>
      'Provjerite je li vaša naslovna slika visokog kvaliteta. Čitaoci kliknu na atraktivne naslovnice 40% više.';

  @override
  String get formatInteractive => 'Interaktivna priča';

  @override
  String get formatStandard => 'Standard';

  @override
  String get interactiveStoryDesc =>
      'Create an interactive fiction with branching paths and different endings based on reader choices.';

  @override
  String get standardStoryDesc =>
      'Traditional linear reading experience written chapter by chapter.';

  @override
  String get nodes => 'Čvorovi';

  @override
  String get roadmap => 'Putokaz';

  @override
  String get howToWriteInteractive => 'Kako napisati interaktivnu priču?';

  @override
  String get howToWriteStep1Title => 'Kreirajte početni čvor';

  @override
  String get howToWriteStep1Desc =>
      'The first node you add becomes the story\'s entry point.';

  @override
  String get howToWriteStep2Title => 'Napišite tekst priče';

  @override
  String get howToWriteStep2Desc =>
      'Write the paragraphs the reader will see inside the node.';

  @override
  String get howToWriteStep3Title => 'Dodaj opcije odluke';

  @override
  String get howToWriteStep3Desc =>
      'Add buttons like \'Go left\', \'Go right\' for the reader.';

  @override
  String get howToWriteStep4Title => 'Povežite čvorove zajedno';

  @override
  String get howToWriteStep4Desc =>
      'Odaberite do kojeg čvora vodi svaka odluka.';

  @override
  String get howToWriteStep5Title => 'Postavite krajnje tačke';

  @override
  String get howToWriteStep5Desc =>
      'Označite čvorove na kojima priča završava kao \'Krajnju tačku\'.';

  @override
  String get gotItClose => 'Shvatio, blizu';

  @override
  String get totalNodes => 'Total Nodes';

  @override
  String get endPoints => 'Krajnje tačke';

  @override
  String get noChoiceNodes => 'Nema izbora';

  @override
  String get unlinkedOptions => 'Nepovezano';

  @override
  String get fullyLinked => 'Fully Linked';

  @override
  String get missingLink => 'Nedostaje veza';

  @override
  String get noOptions => 'Nema opcija';

  @override
  String get endNode => 'Kraj čvora';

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
  String get treeStartNode => 'Start Node';

  @override
  String get treeNormalNode => 'Regular Node';

  @override
  String get treeEndNode => 'Kraj čvora';

  @override
  String get treeWarning => 'Nedostaje/Greška';

  @override
  String routeTo(String target) {
    return 'Cilj: $target';
  }

  @override
  String get nodeEditor => 'Node Editor';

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
      'Šta se dešava u ovom dijelu priče? Opišite scenu...';

  @override
  String get nodeIsEnd => 'Je li ovo KRAJNA tačka?';

  @override
  String get nodeIsEndDesc =>
      'Ako je odabrano, nema opcija i priča se ovdje završava.';

  @override
  String get options => 'Opcije';

  @override
  String get addOption => 'Dodaj opciju';

  @override
  String get optionTextHint => 'Primer: Idi dublje u šumu';

  @override
  String get targetNodeNotSet => 'Ciljni čvor nije postavljen';

  @override
  String targetNodeSet(String target) {
    return 'Cilj: $target';
  }

  @override
  String get selectTargetNode => 'Odaberite Ciljni čvor';

  @override
  String get nodeStartStart => 'Počni ispočetka';

  @override
  String nodeTransitions(int count) {
    return 'Korak $count';
  }

  @override
  String get decisionRequired => 'Potrebna odluka:';

  @override
  String get noOptionForReader => 'Ovdje nema dodanih opcija za čitaoca.';

  @override
  String get optionNotLinked =>
      'Ova opcija još nije povezana ni sa jednim čvorom!';

  @override
  String get storyEnd => 'KRAJ';

  @override
  String storyEndSteps(int count) {
    return 'Došli ste do ovog kraja za $count koraka!';
  }

  @override
  String get storyEndChoices => 'Vaši izbori su vas doveli do ovog kraja.';

  @override
  String get playAgainDiff => 'Igrajte ponovo s različitim izborima';

  @override
  String get badgeInteractive => 'INTERAKTIVNO';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'AUDIOKNJIGA';

  @override
  String get likeLoginRequired => 'Morate se prijaviti da biste lajkovali.';

  @override
  String get giftLoginRequired => 'Morate se prijaviti da pošaljete poklon.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Novčići poslani autoru! Hvala 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Slanje poklona nije uspjelo: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Dogodila se greška: $error';
  }

  @override
  String get targetNodeNotFound => 'Ciljni čvor nije pronađen.';

  @override
  String get noDataFound => 'Podaci nisu pronađeni.';

  @override
  String get goBack => 'Idi nazad';

  @override
  String welcomeUser(String name) {
    return 'Dobrodošli, $name';
  }

  @override
  String get writeJourneyReady =>
      'Šta možete učiniti danas na svom autorskom putu?';

  @override
  String get coAuthors => 'Koautori';

  @override
  String get addCoAuthor => 'Dodaj';

  @override
  String get noCoAuthorsYet => 'Još nema koautora.';

  @override
  String get searchUserHint => 'Traži sa korisničkim imenom...';

  @override
  String get coAuthorInviteTitle => 'Poziv za koautora';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName vas je dodao kao koautora u priču \'$senderName\'!';
  }

  @override
  String get unnamedStory => 'Unnamed Story';

  @override
  String get anonymousWriter => 'Pisac';

  @override
  String currentlyEditing(String name) {
    return 'Trenutno uređuje: $name';
  }

  @override
  String get unnamedCoAuthor => 'Koautor';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Preporučujemo da ostavite najmanje 3 poglavlja slobodna za Codex Originals. Ako čitaoci uživaju u prvim poglavljima, poželeće da kupe ostatak priče.';

  @override
  String get swipeUpForNextCody => 'Prevucite prema gore za sljedeće Cody\'s';

  @override
  String get featuresSection => 'KARAKTERISTIKE';

  @override
  String get codexWrapped => 'Codex Wrapped';

  @override
  String get codexWrappedDesc => 'Vaš godišnji sažetak čitanja';

  @override
  String get readingChallenges => 'Izazovi čitanja';

  @override
  String get readingChallengesDesc => 'Postavite svoje ciljeve čitanja';

  @override
  String get writingStreak => 'Writing Streak';

  @override
  String get writingStreakDesc => 'Pratite svoju svakodnevnu naviku pisanja';

  @override
  String get bookClubs => 'Book Clubs';

  @override
  String get bookClubsDesc => 'Čitajte i razgovarajte zajedno';

  @override
  String get writingMarathon => 'Writing Marathon';

  @override
  String get writingMarathonDesc => 'Događaji u stilu NaNoWriMo';

  @override
  String get wrappedLoading => 'Sumiranje vaše godine...';

  @override
  String get wrappedNoData => 'Još nema dovoljno podataka';

  @override
  String get wrappedNoDataDesc =>
      'Nastavite čitati i pisati da otključate svoj Codex Wrapped!';

  @override
  String get wrappedSwipe => 'Prevucite prstom';

  @override
  String wrappedYourYear(int year) {
    return '$year Bila je tvoja godina!';
  }

  @override
  String get wrappedStoriesRead => 'pročitane priče';

  @override
  String get wrappedTopGenre => 'Najbolji žanr';

  @override
  String get wrappedTopGenreDesc => 'Žanr koji vam je ukrao srce';

  @override
  String get wrappedReadingTime => 'Ukupno vrijeme čitanja';

  @override
  String get wrappedReadingTimeDesc => 'sati provedenih uranjajući u priče';

  @override
  String get wrappedWordsRead => 'Word Marathon';

  @override
  String get wrappedWordsReadDesc => 'pročitane riječi';

  @override
  String get wrappedWriterSoul => 'Duša pisca';

  @override
  String get wrappedWriterSoulDesc => 'napisane riječi';

  @override
  String wrappedPercentile(int percentile) {
    return 'Vi ste u top $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Među čitaocima Codexa';

  @override
  String get wrappedLongestStreak => 'Najduži niz';

  @override
  String get wrappedLongestStreakDesc => 'uzastopni dani pisanja — sjajno!';

  @override
  String get quizTitle => 'Koji ste lik?';

  @override
  String get quizDesc => 'Riješite kviz ličnosti!';

  @override
  String get quizYouAre => 'ti si...';

  @override
  String quizShareText(String name) {
    return 'Imam $name! Koji si ti lik? #Codex';
  }

  @override
  String get quizChatBtn => 'Chat';

  @override
  String get quoteStudioTitle => 'Quote Card';

  @override
  String get quoteStudioShareBtn => 'Dijeli';

  @override
  String get quoteCardTitle => 'Quote Card';

  @override
  String get quoteShare => 'Dijeli';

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
  String get challengesSetTarget => 'Postavite svoju metu';

  @override
  String challengesGoalSet(int target) {
    return 'Cilj postavljen: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Cilj čitanja';
  }

  @override
  String get challengeGenreExplorer => 'Genre Explorer';

  @override
  String get challengeNewAuthors => 'Otkriće novog autora';

  @override
  String get challengeReadingMarathon => 'Reading Marathon';

  @override
  String get challengeChapterHunter => 'Chapter Hunter';

  @override
  String get streakTitle => 'Writing Streak';

  @override
  String get streakDaysInRow => 'days in a row';

  @override
  String streakLongest(int days) {
    return 'Longest: $days days';
  }

  @override
  String get streakCalendar => 'Writing Calendar';

  @override
  String get streakDailyGoal => 'Daily Goal';

  @override
  String get streakRecordStreak => 'Record Streak';

  @override
  String get streakFreezing => 'Streak is freezing!';

  @override
  String get streakFreezingDesc =>
      'Nisi pisao danas. Spasite svoj niz za 10 novčića!';

  @override
  String get streakRescue => 'Rescue';

  @override
  String get streakRescued => 'Streak rescued! 🔥';

  @override
  String get streakNotEnoughCoins => 'Not enough coins';

  @override
  String get streakLessLabel => 'Manje';

  @override
  String get streakMoreLabel => 'Više';

  @override
  String get streakWords => 'Words';

  @override
  String get bookClubTitle => 'Book Clubs';

  @override
  String get bookClubDiscover => 'Otkrijte';

  @override
  String get bookClubMine => 'My Clubs';

  @override
  String get bookClubCreate => 'Create Club';

  @override
  String get bookClubJoin => 'Pridružite se';

  @override
  String get bookClubJoined => 'Pridružio se klubu! 🎉';

  @override
  String get bookClubCreated => 'Klub stvoren! 🎉';

  @override
  String get bookClubNoClubs => 'No clubs yet. Kreirajte prvu!';

  @override
  String get bookClubNoJoined => 'Još se niste pridružili nijednom klubu';

  @override
  String get bookClubName => 'Ime kluba';

  @override
  String get bookClubDescription => 'Opis';

  @override
  String get bookClubStoryId => 'ID priče (opcionalno)';

  @override
  String bookClubMembers(int count) {
    return '$count članova';
  }

  @override
  String get liveReadingTitle => 'Live Reading';

  @override
  String get liveLabel => 'LIVE';

  @override
  String get liveListeners => 'slušaoci';

  @override
  String get liveYouAreReading => 'Vi čitate';

  @override
  String get liveYouAreListening => 'Slušam';

  @override
  String get liveReading => 'Vi čitate';

  @override
  String get liveListening => 'Slušam';

  @override
  String get liveWriteMsg => 'Napišite poruku...';

  @override
  String get liveChatHint => 'Type a message...';

  @override
  String get liveSessionEnded => 'Sjednica je završena';

  @override
  String get betaReaderTitle => 'Odaberite Beta Readers';

  @override
  String get betaReaderInfo =>
      'Odabrani čitaoci mogu pročitati i komentirati poglavlje prije nego što bude objavljeno. Možete odabrati do 5 osoba.';

  @override
  String betaReaderSend(int count) {
    return 'Pošalji ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Poslano $count beta čitaocima! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Nije pronađen nijedan pratilac';

  @override
  String get betaInviteTitle => '📝 Poziv za beta čitanje';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Pozvani ste da pročitate \"$storyTitle\" — $storyTitle prije nego što bude objavljen!';
  }

  @override
  String get marathonTitle => 'Writing Marathon';

  @override
  String get marathonStyle => 'NaNoWriMo Style';

  @override
  String get marathonActiveEvents => 'Aktivni događaji';

  @override
  String get marathonLeaderboard => '🏆 Leaderboard';

  @override
  String get marathonNoEvents => 'Trenutno nema aktivnih događaja';

  @override
  String get marathonComingSoon => 'Veliki maraton počinje u novembru!';

  @override
  String get marathonJoin => 'Pridružite se';

  @override
  String marathonTargetWords(int target) {
    return 'Cilj: $target riječi';
  }

  @override
  String get marathonJoined => 'Pridružio si se maratonu! ✍️';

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
  String get giftChapterTitle => '🎁 Poklon epizodi!';

  @override
  String get giftChapterPrice => 'Za 5 novčića';

  @override
  String get giftSearchUser => 'Pretraži korisnika...';

  @override
  String get giftSendBtn => 'Pošalji 🎁';

  @override
  String get giftNotEnoughCoins => 'Nema dovoljno novčića';

  @override
  String get giftAlreadyOwned => 'Ovaj korisnik već posjeduje ovo poglavlje';

  @override
  String get giftNotifTitle => '🎁 Poklon za poglavlje!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender ti je poklonio poglavlje \"$sender\"!';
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
  String get audioCommentAdded => 'Audio komentar je dodan!';

  @override
  String get spoilerLabel => '⚠️ Spoiler — Dodirnite za otkrivanje';

  @override
  String purchaseBuyAll(int price) {
    return 'Kupi sve ($price novčići)';
  }

  @override
  String get purchaseBuyAllDesc => 'Otključajte sva poglavlja odjednom';

  @override
  String get purchaseBuyAllTitle => 'Kupite sva poglavlja';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Otključati sva poglavlja za $price novčiće? (20% popusta!)';
  }

  @override
  String get purchaseBuyBtn => 'KUPI';

  @override
  String get purchaseSuccess => 'Sva poglavlja otključana! 🎉';

  @override
  String get pdfExportTitle => 'Preuzmite kao PDF';

  @override
  String get pdfExportDesc => 'Pročitajte priču van mreže';

  @override
  String get pdfGenerating => 'Generiranje PDF-a...';

  @override
  String get pdfGenerateError => 'Nije moguće generirati PDF';

  @override
  String get voiceMappingTitle => 'Mapiranje glasa';

  @override
  String get voiceMappingSave => 'Sačuvaj';

  @override
  String get voiceMappingInfo =>
      'Odaberite drugi glas za svaki znak. Tokom TTS čitanja, dijalozi će se čitati mapiranim glasom.';

  @override
  String get voiceMappingSaved => 'Glasovne mape su sačuvane! 🎙️';

  @override
  String get voiceMappingNarrator => 'Narator';

  @override
  String get fanficLabel => 'Fan Fiction';

  @override
  String get fanficOriginalStory => 'Original Story';

  @override
  String get fanficBadge => 'FAN FICTION';

  @override
  String get fanficCreateLabel => 'Je li ovo fan fikcija?';

  @override
  String get fanficSelectOriginal => 'Odaberite originalnu priču';

  @override
  String get storyViews => 'Pogledi';

  @override
  String get storyLikes => 'Sviđa mi se';

  @override
  String get storyStatus => 'Status';

  @override
  String get storyCompleted => 'Završeno';

  @override
  String get storyOngoing => 'U toku';

  @override
  String get storyCopyright => 'Copyright';

  @override
  String get storyAllRightsReserved => 'Sva prava pridržana';

  @override
  String get storyTargetAudience => 'Ciljna publika';

  @override
  String get storyGeneral => 'Generale';

  @override
  String storyChapter(int num) {
    return 'Poglavlje $num';
  }

  @override
  String get settingsLibrary => 'Biblioteka';

  @override
  String get editorPicksManagement => 'Upravljanje izborom urednika';

  @override
  String get editorPicksAddList => 'Dodaj listu';

  @override
  String get editorPicksCreateNew => 'Create New';

  @override
  String get editorPicksShowOnHome => 'Prikaži na početnoj stranici';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Kada je ova funkcija isključena, odabiri se neće pojaviti na početnoj stranici.';

  @override
  String get editorPicksNoneYet => 'Još nema izbora urednika';

  @override
  String get editorPicksGetStarted =>
      'Započnite s \"Dodaj listu\" ili \"Kreiraj novu\"';

  @override
  String get editorPicksUntitled => 'Untitled';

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
  String get editorPicksPriorityHint => 'Prioritet (viši = vrh)';

  @override
  String get editorPicksCancel => 'OTKAZI';

  @override
  String get editorPicksSave => 'SAVE';

  @override
  String get editorPicksDeleteTitle => 'Delete Pick';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" će biti obrisan. Jeste li sigurni?';
  }

  @override
  String get editorPicksDeleteButton => 'IZBRIŠI';

  @override
  String get editorPicksImportPublicLists => 'Uvezite javne liste';

  @override
  String get editorPicksNoPublicLists =>
      'Nisu pronađene javne liste za čitanje';

  @override
  String get editorPicksUnnamed => 'Unnamed';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator priče';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" dodano u izbor urednika!';
  }

  @override
  String get editorPicksDefaultCurator => 'Codex Editors';

  @override
  String get editorPicksNewPickTitle => 'Novi izbor urednika';

  @override
  String get editorPicksTitleLabel => 'Naslov';

  @override
  String get editorPicksTitleHint => 'Za kišne dane...';

  @override
  String get editorPicksCuratorLabel => 'Ime urednika';

  @override
  String get editorPicksCoverUrlLabel => 'Naslov naslovnice (opcionalno)';

  @override
  String get editorPicksTagsLabel => 'Oznake (odvojene zarezom)';

  @override
  String get editorPicksTagsHint => 'romantično, avanturističko';

  @override
  String get editorPicksCreateButton => 'CREATE';

  @override
  String get editorPicksCreatedSuccess => 'Kreiran novi izbor!';

  @override
  String get editorPicksEditTitle => 'Edit Pick';

  @override
  String get editorPicksCoverUrlShort => 'Naslov naslovnice';

  @override
  String get editorPicksTagsShortLabel => 'Oznake (zarez)';

  @override
  String get editorPicksUpdateButton => 'UPDATE';

  @override
  String get editorPicksSectionTitle => 'Izbor urednika';

  @override
  String get storyDnaTitle => 'DNK vaše priče';

  @override
  String get storyDnaSubtitle => 'Vaše navike čitanja';

  @override
  String get writerStories => 'Priče';

  @override
  String get writerReads => 'Čita';

  @override
  String get writerFollowers => 'Followers';

  @override
  String get searchInStories => 'Traži u pričama...';

  @override
  String get collaboratorsTab => 'Saradnici';

  @override
  String get quickActions => 'Brze akcije';

  @override
  String get previewAction => 'Pregled';

  @override
  String get finishAction => 'Završi';

  @override
  String get continueAction => 'Nastavi';

  @override
  String get mapTab => 'Mapa';

  @override
  String get relationsTab => 'Odnosi';

  @override
  String get detailedAnalysis => 'Detaljna analiza';

  @override
  String get analyticsSubtitle => 'Otkrijte performanse svoje priče i publiku.';

  @override
  String get editMetadata => 'Uredi metapodatke';

  @override
  String get markAsCompleted => 'Označi kao završeno';

  @override
  String get markAsOngoing => 'Označi kao U toku';

  @override
  String get dangerZone => 'Opasna zona';

  @override
  String get deleteStoryPermanently => 'Izbriši priču trajno';

  @override
  String get globalRanking => 'GLOBALNI RANKING';

  @override
  String get newAudioChapterTitle => 'Novo audio poglavlje';

  @override
  String get untitledStory => 'Bez naslova';

  @override
  String get anAuthor => 'Autor';

  @override
  String get tapToContinue => 'Dodirnite za nastavak';

  @override
  String get deleteDraft => 'Izbriši nacrt';

  @override
  String get deleteDraftConfirm =>
      'Jeste li sigurni da želite trajno izbrisati ovaj nacrt?';

  @override
  String get deleteAction => 'Izbriši';

  @override
  String get analysisTab => 'Analiza';

  @override
  String get notEnoughChaptersForAnalysis =>
      'Nema dovoljno poglavlja za analizu.';

  @override
  String get engagementScore => 'Ocena angažmana';

  @override
  String get readingConsistency => 'Dosljednost čitanja';

  @override
  String get chapterTransitionRate => 'Stopa prijelaza poglavlja (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Upravljajte pretplatom';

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
  String get webServer => 'Web server';

  @override
  String webServerRunning(String url) {
    return 'Trčanje: $url';
  }

  @override
  String get webServerDesc => 'Pišite svoje priče sa svog desktop pretraživača';

  @override
  String get addressCopied => 'Adresa je kopirana u međuspremnik!';

  @override
  String get webVersionTitle => 'Codex Web verzija';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'Web verzija Codexa je trenutno u beta fazi iu aktivnom razvoju. Ova funkcija je dostupna isključivo autorima koji koriste aplikaciju.';

  @override
  String get whyWebVersion => 'Zašto web verzija?';

  @override
  String get webFeature1 =>
      'Pišite udobno na velikom ekranu — koristite široki ekran radne površine i punu tastaturu da pišete svoje priče mnogo efikasnije.';

  @override
  String get webFeature2 =>
      'Trenutna sinhronizacija — sve što napišete na svom telefonu ili webu odmah se pojavljuje na drugoj platformi.';

  @override
  String get webFeature3 =>
      'Profesionalno iskustvo pisanja — podignite svoje autorsko iskustvo na viši nivo pomoću šireg uređivača, napredne trake sa alatkama i interfejsa prilagođenog desktopu.';

  @override
  String get connectionInfo => 'Connection Info';

  @override
  String get connectionDesc =>
      'Otvorite gornju adresu u pretraživaču vašeg računara. Vaš telefon i računar moraju biti na istoj Wi-Fi mreži.';

  @override
  String get betaWarning =>
      'Neke funkcije mogu biti ograničene tokom beta verzije ili se mogu pojaviti neočekivane greške. Podržava 13 različitih jezika, ali možda nedostaju prijevodi. Vaše povratne informacije su nam veoma vrijedne.';

  @override
  String get okButton => 'OK';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get chooseTheme => 'Odaberite temu';

  @override
  String get followDeviceSetting => 'Pratite podešavanja uređaja';

  @override
  String get brightTheme => 'Svijetla tema';

  @override
  String get darkThemeDesc => 'Tamna tema';

  @override
  String get wrappedTotalReadTime => 'Ukupno vrijeme čitanja';

  @override
  String get wrappedReadHoursDesc => 'sati zaronio u priče';

  @override
  String get wrappedWordMarathon => 'Word Marathon';

  @override
  String get wrappedAuthorSoul => 'Author Soul';

  @override
  String get wrappedWordsWrittenDesc => 'napisane riječi';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Vrh $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Među čitaocima Codexa';

  @override
  String wrappedStreakDays(int days) {
    return '$days dana';
  }

  @override
  String get wrappedStreakDesc => 'pisao uzastopno — neverovatno!';

  @override
  String get wrappedKeepExploring => 'Nastavite istraživati!';

  @override
  String get challengeYearlyBooksDesc =>
      'Koliko ćete priča pročitati ove godine?';

  @override
  String get challengeMonthlyGenres => 'Genre Explorer';

  @override
  String get challengeMonthlyGenresDesc =>
      'Čitajte priče u različitim žanrovima ovog mjeseca';

  @override
  String get challengeNewAuthorsDesc => 'Otkrijte nove autore ove godine';

  @override
  String get challengeReadingHours => 'Reading Marathon';

  @override
  String get challengeReadingHoursDesc => 'Koliko ćete sati čitati ove godine?';

  @override
  String get challengeChaptersRead => 'Chapter Hunter';

  @override
  String get challengeChaptersReadDesc =>
      'Koliko poglavlja ćete završiti ove godine?';

  @override
  String get challengeTypeTitle1 => 'Godišnji cilj čitanja';

  @override
  String get challengeTypeTitle2 => 'Genre Explorer';

  @override
  String get challengeTypeTitle3 => 'Otkriće novog autora';

  @override
  String get challengeTypeTitle4 => 'Reading Marathon';

  @override
  String get challengeTypeTitle5 => 'Chapter Hunter';

  @override
  String get challengeTypeDesc1 => 'čitati priče';

  @override
  String get challengeTypeDesc2 => 'otkriti različite žanrove';

  @override
  String get challengeTypeDesc3 => 'otkriti nove autore';

  @override
  String get challengeTypeDesc4 => 'čitanje sati';

  @override
  String get challengeTypeDesc5 => 'završiti poglavlja';

  @override
  String get bookClubNotStarted => 'Još nije počelo';

  @override
  String get bookClubDefaultName => 'Book Club';

  @override
  String get bookClubWeek1 => '1. sedmica';

  @override
  String get challengeDefault => 'izazov';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'kucanje...';

  @override
  String get startChatConversation =>
      'Pošaljite prvu poruku da započnete razgovor.';

  @override
  String get chatBubblePost => 'Post';

  @override
  String get chatBubblePostNotFound => 'Objava nije pronađena';

  @override
  String get chatBubbleAnonymous => 'Anonymous';

  @override
  String get chatBubbleStory => 'Priča';

  @override
  String get chatBubbleRead => 'Čitaj';

  @override
  String get errorLoadingContent => 'Greška pri učitavanju sadržaja.';

  @override
  String get newLikeTitle => 'Novo Like!';

  @override
  String chapterWithNumber(int number) {
    return 'Poglavlje $number';
  }

  @override
  String get nextChapter => 'SLJEDEĆE POGLAVLJE';

  @override
  String get prevChapter => 'PRETHODNO POGLAVLJE';

  @override
  String get shareSelectedText => 'Podijelite odabrani tekst';

  @override
  String get selectTextFirst => 'Prvo odaberite tekst';

  @override
  String get shareAsDiscussionDescription =>
      'Podijelite kao objavu u diskusijama';

  @override
  String get shareStoryToFriendDescription => 'Pošaljite priču kao poruku';

  @override
  String get selectTextToShare => 'Odaberite tekst za dijeljenje';

  @override
  String get autoArrange => 'Auto-Arrange';

  @override
  String get factionPowerInfluence => 'Vrijednosti moći i utjecaja';

  @override
  String get factionPower => 'Snaga';

  @override
  String get factionInfluence => 'Uticaj';

  @override
  String get factionLeader => 'Vođa frakcije';

  @override
  String get factionLeaderRole => 'Vođa';

  @override
  String get factionNoLeaderSelected => 'Nije odabran lider';

  @override
  String get factionNoLeader => 'No Leader';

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
  String get factionInfluenceLabel => 'Uticaj';

  @override
  String get timelineDateLabel => 'Datum / Vrijeme';

  @override
  String get mapLoadError => 'Mapa nije mogla biti učitana (CORS / mreža)';

  @override
  String get mapCartographyPanel => 'KARTOGRAFSKI PANEL';

  @override
  String get mapAllLocations => 'Sve lokacije';

  @override
  String get mapNoLocationsFound => 'Nije pronađena nijedna lokacija.';

  @override
  String get mapPinLocationType => 'Vrsta lokacije';

  @override
  String get mapPinDefault => 'Standard Point';

  @override
  String get mapPinCastle => 'Dvorac / Uporište';

  @override
  String get mapPinCity => 'Grad/Naselje';

  @override
  String get mapPinForest => 'Šuma / Regija';

  @override
  String get mapPinDungeon => 'Tamnica / Podrum';

  @override
  String get mapPinTemple => 'Hram / Sveto područje';

  @override
  String get relationTreeView => 'Porodično stablo';

  @override
  String get relationNetworkView => 'Relation Network';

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
  String get familyTreeTab => 'Porodično stablo';

  @override
  String get moreFamilyTrees => 'Više';

  @override
  String get createFamilyTree => 'Napravite porodično stablo';

  @override
  String get familyTreeName => 'Prezime';

  @override
  String get familyTreeNameHint => 'npr. Porodica Crawley';

  @override
  String get addFamilyMember => 'Dodaj člana';

  @override
  String get editFamilyMember => 'Uredi člana';

  @override
  String get memberName => 'Ime';

  @override
  String get memberNameHint => 'Unesite ime osobe';

  @override
  String get relatedTo => 'Related To';

  @override
  String get relationLabelTitle => 'Veza';

  @override
  String get relationLabelHint => 'npr. Sin, ćerka, supružnik, unuk...';

  @override
  String get familyFounder => 'Osnivač porodice';

  @override
  String get noFamilyTreesYet => 'Još nije napravljeno porodično stablo.';

  @override
  String get noMembersYet =>
      'Još nema članova u ovom stablu.\nPočnite dodavanjem osnivača.';

  @override
  String get deleteFamilyTree => 'Izbrišite porodično stablo';

  @override
  String get deleteMember => 'Izbriši člana';

  @override
  String get familyTreeDeleteConfirm =>
      'Jeste li sigurni da želite izbrisati ovo porodično stablo i sve njegove članove?';

  @override
  String get memberDeleteConfirm =>
      'Jeste li sigurni da želite izbrisati ovog člana?';

  @override
  String get familyTreeCreated => 'Stvoreno porodično stablo.';

  @override
  String get selectNone => 'Ništa (korijenski predak)';

  @override
  String get founderLabel => 'Osnivač';

  @override
  String get swipeUpDiscover => 'Prevucite prema gore da otkrijete';

  @override
  String get postSaved => 'Objava sačuvana!';

  @override
  String get postUnsaved => 'Objava je uklonjena iz sačuvanog.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Dnevni prelasci lijevo: $count';
  }

  @override
  String get matchEveryone => 'Svi';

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
      'Ledolomac: Pitajte ih:\n\"Šta te najviše inspiriše kada pišeš?\" ✍️';

  @override
  String get addBook => 'Dodaj knjigu';

  @override
  String get matchProfilePreviewReason => 'Pregled profila ✨';

  @override
  String get profileDefaultName => 'Ime';

  @override
  String get genrePsychology => 'Psihologija';

  @override
  String get genrePersonalGrowth => 'Personal Growth';

  @override
  String get focusModeTitle => 'Način fokusiranja (Pomodoro)';

  @override
  String get focusModeTooltip => 'Način fokusiranja (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Odredite vrijeme za čitanje i ostanite fokusirani. Zaradit ćete 25 XP kada vrijeme istekne!';

  @override
  String get focusModeComplete =>
      'Uspješno ste završili Focus Mode! Zaradili ste 25 XP.';

  @override
  String get focusModeCongrats => 'Čestitamo!';

  @override
  String get focusModeClose => 'Zatvori';

  @override
  String get focusModePause => 'Pauza';

  @override
  String get focusModeResume => 'Nastavi';

  @override
  String get focusModeStop => 'Stani';

  @override
  String get focusModeTestLabel => '10 sekundi (testni način rada)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Min';
  }

  @override
  String get messagesTab => 'Poruke';

  @override
  String get newDiscussion => 'NOVA DISKUSIJA';

  @override
  String get filters => 'FILTERI';

  @override
  String get allPosts => 'Svi postovi';

  @override
  String get popularTopics => 'Popular Topics';

  @override
  String get myPosts => 'Moje postove';

  @override
  String get communityFeed => 'Zajednica Feed';

  @override
  String get searchDiscussionsHint => 'Pretraži diskusije...';

  @override
  String get popupAnnouncements => 'Popup Announcements';

  @override
  String get popupAnnouncementsDesc =>
      'Upravljajte prilagođenim skočnim prozorima s najavama koji se prikazuju korisnicima prilikom pokretanja aplikacije i weba.';

  @override
  String get newPopupAnnouncement => 'Nova iskačuća najava';

  @override
  String get editPopupAnnouncement => 'Uredi najavu';

  @override
  String get popupTitle => 'Naslov objave';

  @override
  String get popupMessage => 'Poruka najave';

  @override
  String get popupImageUrl => 'URL slike banera (opcionalno)';

  @override
  String get popupButtonText => 'Tekst dugmeta';

  @override
  String get popupActionUrl => 'Veza za akciju (URL - opcionalno)';

  @override
  String get popupActiveDays => 'Trajanje prikaza';

  @override
  String get popupPlatform => 'Target Platform';

  @override
  String get popupAllPlatforms => 'Sve platforme';

  @override
  String get popupOnlyMobile => 'Samo mobilni';

  @override
  String get popupOnlyWeb => 'Samo web';

  @override
  String get popupPublishNow => 'Objavi odmah';

  @override
  String get popupAutoTranslateAll => 'Prevedi na sve jezike';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Uspješno automatski preveden na 13 jezika! Provjerite kartice za pregled.';

  @override
  String get popupPreview => 'Pregled';

  @override
  String get popupPreviewMode => 'Način pregleda (Admin Test)';

  @override
  String get popupStatistics => 'Statistika';

  @override
  String get popupViews => 'Pogledi';

  @override
  String get popupClicks => 'Klikovi';

  @override
  String get popupCtr => 'Stopa klikanja (CTR)';

  @override
  String get popupRemainingDays => 'Preostalo trajanje';

  @override
  String get popupUnlimited => 'Neograničeno / Neograničeno';

  @override
  String get popupResetStats => 'Resetuj statistiku';

  @override
  String get popupDeleteConfirm =>
      'Jeste li sigurni da želite izbrisati ovu objavu?';

  @override
  String get popupResetStatsConfirm =>
      'Jeste li sigurni da želite resetirati statističke brojače?';

  @override
  String get popupNoAnnouncements => 'Još uvijek nema dodanih popup najava.';

  @override
  String get popupInspectNow => 'Pregledajte odmah';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Da biste se pretplatili na autora i pristupili premium sadržaju, koristite Codex mobilnu aplikaciju.';

  @override
  String get subscriptionRequiredNotice =>
      'Prijava za pretplatu nije odobrena ili aktivna.';

  @override
  String get directMessages => 'Direktne poruke';

  @override
  String get selectChatToStart =>
      'Izaberite razgovor sa liste da započnete ćaskanje.';

  @override
  String get searchChats => 'Pretražite chatove ili korisnike...';

  @override
  String get typeYourMessage => 'Upišite poruku...';

  @override
  String get onlineNow => 'Online';

  @override
  String get adminPortal => 'Codex Admin Portal';

  @override
  String get adminPortalSubtitle =>
      'Kompletan sistem, sadržaj i centar za upravljanje korisnicima';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Izbriši priču';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Šalje obavijesti o cvijetu emotikona prema jeziku uređaja korisnika.';

  @override
  String get profilBasariylaTamamlandi => 'Profil je uspješno završen!';

  @override
  String get yetkisizErisim => '⛔ NEOVLAŠĆENI PRISTUP';

  @override
  String get yeniHikayeBaslat => 'Započni novu priču';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Velika slika koja će se pojaviti na vrhu vašeg profila. Preporučeno: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Obavijest poslana count korisniku!';

  @override
  String get buHikayeYetiskinIcerik => 'Ova priča sadrži sadržaj za odrasle.';

  @override
  String get gider => 'EXPENSE';

  @override
  String get dugumKaydedildi => 'Čvor je sačuvan.';

  @override
  String get str1Bolum => '1 epizoda';

  @override
  String get yeniBolumYaz => 'Napišite novo poglavlje';

  @override
  String get hikayeYayinlansinMi => 'Objaviti priču?';

  @override
  String get kanalBulunamadi => 'Kanal nije pronađen.';

  @override
  String get str7Gun1Hafta => '7 dana (1 sedmica)';

  @override
  String get hataNexterror => 'Greška: next.error';

  @override
  String get paraKazanmaSatinAlma => 'Zarada, kupovina i odgovornosti';

  @override
  String get istatistiklerSifirlandi => 'Statistika je resetirana.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Još nema komentara.\\nBudite prvi koji će ostaviti komentar!';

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
      'Ne možete slati poklone svojoj priči!';

  @override
  String get ortalamaOkumaSuresi => 'PROSJEČNO VRIJEME ČITANJA';

  @override
  String get kapakFotografiGuncellendi => 'Naslovna fotografija je ažurirana!';

  @override
  String get buHikayeIcinHediye =>
      'Funkcija slanja poklona nije aktivna za ovu priču.';

  @override
  String get henuzTartismaBulunmuyor => 'Još nema diskusija.';

  @override
  String get girisYapmalisiniz => 'Morate se prijaviti.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Čarobnjak je pripremio vašu avanturu!';

  @override
  String get magazaUrunIdSku => 'ID proizvoda trgovine (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'POŠALJITE OBAVJEŠTENJE SVIM KORISNICIMA';

  @override
  String get bolumleriYonet => 'Upravljajte sekcijama';

  @override
  String get girisYapmanizGerekiyor => 'Morate se prijaviti';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Kako dodate čvorove, mapa puta će se kreirati automatski.';

  @override
  String get islemYapiliyor => 'Transakcija u toku...';

  @override
  String get ulkeDagilimi => '🌍 DISTRIBUCIJA U ZEMLJI';

  @override
  String get tarihformatdatedata => 'DATE: _formatDate(podaci[';

  @override
  String get metinKopyalandi => 'Tekst je kopiran';

  @override
  String get secenekI1Orn => 'Opcija i + 1 (npr.: Pomakni lijevo)';

  @override
  String get profilFotografi => 'Profilna fotografija';

  @override
  String get sonGuncellenen => 'Posljednje ažurirano';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'Audio datoteka je uspješno otpremljena.';

  @override
  String get buyut => 'uvećati';

  @override
  String get hikayeBasariylaSilindi => 'Priča je uspješno obrisana.';

  @override
  String get henuzKullaniciDilVerisi =>
      'Još nema podataka o korisničkom jeziku.';

  @override
  String get codexYoneticiKonsolu => 'Codex Admin Console';

  @override
  String get str30Gun1Ay => '30 dana (1 mjesec)';

  @override
  String get sesEsleme => 'Voice Matching';

  @override
  String get pleaseSelectAChannel => 'Molimo odaberite sliku kanala';

  @override
  String get coinMiktari => 'IZNOS KOVANICA';

  @override
  String get siralamayiGuncelle => 'Update Ranking';

  @override
  String get str2026CodexTumHaklari => '© 2026 Codex. Sva prava pridržana.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Vaš glas je uspješno registrovan! Sudbina priče se utvrđuje.';

  @override
  String get gelir => 'PRIHOD';

  @override
  String get birMesajYazinGondermek =>
      'Upišite poruku... (Enter za slanje, Shift+Enter za novi red)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Upravljajte sigurnošću svog naloga i korisničkim postavkama.';

  @override
  String get profilFotografiGuncellendi => 'Fotografija profila je ažurirana!';

  @override
  String get profiliGor => 'Pogledajte Profil';

  @override
  String get gelismisOzellikler => 'NAPREDNE KARAKTERISTIKE';

  @override
  String get sekmeBulunamadi => 'Kartica nije pronađena';

  @override
  String get appleGirisHatasiE => 'Greška pri prijavi na Apple: e';

  @override
  String get profiliGoruntule => 'Pogledaj profil';

  @override
  String get detayIcinTikla => 'Kliknite za detalje';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Uključite/isključite AI funkcije za sve korisnike.';

  @override
  String get str1BuradanBasla => '1. POČNITE OVDJE';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Jeste li sigurni da se želite odjaviti sa svog naloga?';

  @override
  String get ornekAlintiEkle => '🎲 Dodajte uzorak ponude';

  @override
  String get str3Gun => '3 dana';

  @override
  String get hikayeDallanmaHaritasi => 'Mapa grananja priča';

  @override
  String get enCokOkunan10 => 'Top 10 najčitanijih priča';

  @override
  String get yazarVeyaKullaniciAra => 'Potražite autora ili korisnika...';

  @override
  String get buyuMaceraOkulVe => 'Magija, avantura, škola i impresivni svemiri';

  @override
  String get ornCodex32Buyuk => 'Primjer: Veliko ažuriranje Codexa 3.2!';

  @override
  String get yeniBolumOlusturVe => 'Kreirajte i montirajte novu particiju';

  @override
  String get otomatikTaslakOlusturur => 'Automatski kreira nacrte';

  @override
  String get yorumunuzuYazin => 'Napišite svoj komentar...';

  @override
  String get lutfenBirHikayeSecin => 'Molimo odaberite priču.';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'Objavite kao plaćenu priču';

  @override
  String get degistir => 'Promjena';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Poslano obavještenje za brojanje korisnika na jezicima [odabrani jezik]!';

  @override
  String get oynatilacakDosyaBulunamadi =>
      'Nije pronađen nijedan fajl za reprodukciju';

  @override
  String get yoneticiPaneliniAc => 'Otvorite Admin Panel';

  @override
  String get siralama => 'Aranzman';

  @override
  String get henuzMesajinizYok => 'Još nemate poruka';

  @override
  String get str10801620Onerilir => 'Preporučuje se 1080×1620';

  @override
  String get okumaHizi => 'Brzina čitanja';

  @override
  String get lutfenEnAzBir =>
      'Molimo popunite naslov i tekst najave na najmanje jednom jeziku.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Link preporuke (URL - zajednički za sve jezike)';

  @override
  String get str14Gun2Hafta => '14 dana (2 sedmice)';

  @override
  String get str10Bolum => '10 epizoda';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'Još nema podataka o spolu.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Pravila platforme, uslovi korišćenja i politike privatnosti.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Kružni avatar koji će se pojaviti u vašim pričama i komentarima.';

  @override
  String get sehirDagilimi => '🏙️ GRADSKA DISTRIBUCIJA';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Šalje obavještenje svim korisnicima.';

  @override
  String get tumHayaletVerileriSiler =>
      'Briše sve prividne podatke i sinhronizuje brojače sa stvarnim podacima.';

  @override
  String get altin => 'Zlato';

  @override
  String get enCokBegenilen => 'Most Liked';

  @override
  String get magazaUrunId => 'PRODAVAONI ID PROIZVODA';

  @override
  String get enFazla2Secenek => 'Maksimalno 2 opcije';

  @override
  String get kisaBirAltNot => 'Možete dodati kratku fusnotu ili kontekst.';

  @override
  String get kapakResmiSec => 'Odaberite Naslovna slika';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Tekst najave koji će biti prikazan korisnicima...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Jeste li sigurni da želite izbrisati ovaj odjeljak? Ova radnja se ne može poništiti.';

  @override
  String get nasilYapilir => 'Kako?';

  @override
  String get dileOzelBildirim => 'OBAVIJEST ZA JEZIK';

  @override
  String get fotografYuklenemediE => 'Nije uspjelo učitavanje fotografije: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Kreiran i povezan novi odjeljak: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Još uvijek nije poslana nijedna poruka na kanal.';

  @override
  String get ozelBirArkaPlan =>
      'Otpremite prilagođenu pozadinu ili prilagodite gradijente boja.';

  @override
  String get yeniDuyuru => 'NOVA OBJAVA';

  @override
  String get str90Gun3Ay => '90 dana (3 mjeseca)';

  @override
  String get duyuruSilindi => 'Objava je obrisana.';

  @override
  String get hataSnapshoterror => 'Greška: snapshot.error';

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
  String get bildirimIcerigi => 'Sadržaj obavještenja';

  @override
  String get bolumBasligi => 'Naslov odjeljka...';

  @override
  String get buHikayeninTelifHaklari =>
      'Autorska prava na ovu priču pripadaju meni.';

  @override
  String get coinMiktari1 => 'Količina kovanica';

  @override
  String get sesEslemeleriKaydedildi => 'Snimljene glasovne utakmice!';

  @override
  String get str3YazarNotuAciklama => '3. Napomena / opis autora (opciono)';

  @override
  String get kirpBaslangic => 'Trim Start';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Zaradite novac od svojih radova, povećajte svoj autorski status i sudjelujte u događajima.';

  @override
  String get enCokOkunan => 'Najčitanije';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Višejezična iskačuća objava uspješno objavljena!';

  @override
  String get sesliOkumaTts => 'Čitaj naglas (TTS)';

  @override
  String get fiyatCurrencysym => 'CIJENA (valuta Sym)';

  @override
  String get onizleTest => 'Pregled (test)';

  @override
  String get ceviriHatasiE => 'Greška u prijevodu: e';

  @override
  String get hataE => 'Greška: e';

  @override
  String get sesDosyasiSecilirkenHata => 'Greška pri odabiru audio datoteke: e';

  @override
  String get konumAlinamadiE => 'Nije uspjelo doći do lokacije: e';

  @override
  String get kayitSirasiVerileriniOnarir => 'Popravci čuvaju podatke sekvence.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅Uspješno dostavljeno svim korisnicima.';

  @override
  String get anaSayfayaDon => 'Povratak na početnu stranicu';

  @override
  String get yeniSohbetBaslat => 'Započnite novi chat';

  @override
  String get satis => 'PRODAJA';

  @override
  String get vazgec => 'Otkaži';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Napišite snažnu rečenicu ili citat koji će privući pažnju čitalaca.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Nadogradite za iskustvo bez oglasa, ekskluzivne epizode i još mnogo toga.';

  @override
  String get koleksiyonAdi => 'Naziv kolekcije...';

  @override
  String get yeniYorum => 'Novi komentar';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Vaša priča će postati vidljiva čitaocima. Želite li nastaviti?';

  @override
  String get kucult => 'smanjiti';

  @override
  String get sistemOnarildiResult => '✅ Sistem popravljen: rezultat[';

  @override
  String get topluSistemMesaji => 'Grupna sistemska poruka';

  @override
  String get str365Gun1Yil => '365 dana (1 godina)';

  @override
  String get burasiHenuzBaglanmadi => 'Ovo mjesto još nije povezano!';

  @override
  String get dileOzelTopluBildirim => 'Grupno obavještenje specifično za jezik';

  @override
  String get mesajIcerigi => 'Sadržaj poruke';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Epizode koje možete slušati od vrhunskih glasovnih glumaca';

  @override
  String get ayarlarYakindaEklenecek => 'Postavke će biti uskoro dodane';

  @override
  String get simdiYukselt => 'NADOGRADITE SADA';

  @override
  String get yorumBegenisi => 'Comment Likes';

  @override
  String get oynatmaHatasiE => 'Greška pri reprodukciji: e';

  @override
  String get gorselAfisUrlIstege =>
      'URL slike / banera (opcionalno - uobičajeno)';

  @override
  String get hemenBaslayalim => 'Počnimo odmah!';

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
  String get str1HikayeBaglantisiIstege => '1. Veza za priču (opcionalno)';

  @override
  String get usernameStreakGunSeri =>
      '@korisničko ime • 🔥 serijal dana niza • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Automatski se obnavlja mjesečno';

  @override
  String get ornIncele => 'Primjer: Pregled';

  @override
  String get yetiskinIcerik18 => 'Sadržaj za odrasle (18+)';

  @override
  String get yorumunuzGonderildi => 'Vaš komentar je poslan!';

  @override
  String get baskaBirHikayedenIlham => 'Inspirisan drugom pričom';

  @override
  String get baslikVeIcerikBos => 'Naslov i sadržaj ne mogu biti prazni!';

  @override
  String get lutfenOnceBirDilde =>
      'Molimo prvo napišite naslov i poruku na jednom jeziku, a zatim automatski prevedite.';

  @override
  String get herkeseGonder => 'POŠALJITE SVIMA';

  @override
  String get kapakFotografi => 'Naslovna fotografija';

  @override
  String get cikar => 'INTEREST';

  @override
  String get henuzYasVerisiBulunmuyor => 'Još nema podataka o dobi.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Naslov (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => 'Molimo unesite citat ili tekst teasera.';

  @override
  String get mesajiniz => 'Vaša poruka...';

  @override
  String get hataOlustuE => 'Došlo je do greške: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Obavještenja se šalju...';

  @override
  String get yalnizcaCodex => 'Samo kodeks';

  @override
  String get toplulugunEnCokOkudugu =>
      'Priče koje zajednica najviše čita i priča';

  @override
  String get ortakliktanCikar => 'Izlaz iz partnerstva';

  @override
  String get bolumKaydedildi => 'Epizoda snimljena';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Pristup sistemima za administraciju, moderiranje, finansije i alate za prikazivanje.';

  @override
  String get alintilandi => 'Citirano';

  @override
  String get dahaFazlaGor => 'Vidi više';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'Počnite s čarobnjakom (uvod + 2 završetka)';

  @override
  String get str1Gun => '1 dan';

  @override
  String get gorselGonder => 'Pošalji sliku';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'NEMA ZAHTJEVA ZA PRETPLATU NA ČEKANJU.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Audio priče i narativi';

  @override
  String get bolumSilindi => 'Odjeljak je izbrisan';

  @override
  String get ornHarikaHaber => 'Primjer: Sjajne vijesti! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Detaljno opišite svoju priču i podijelite je sa svijetom';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Otkrijte, pišite i podijelite svoje priče.';

  @override
  String get hikayeyiGoruntule => 'Pogledaj priču';

  @override
  String get bildirimBasligi => 'Naslov obavijesti';

  @override
  String get ornYeniBolumYayinlandi =>
      'Primjer: Nova epizoda je objavljena, pročitajte je odmah! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari => 'Novi sjajni pisci zajednice';

  @override
  String get silinecek => 'Bit će obrisan';

  @override
  String get buPaneleErismekIcin =>
      'Morate se prijaviti da biste pristupili ovom panelu.';

  @override
  String get str2AlintiTeaserMetni => '2. Citat & Teaser Text';

  @override
  String get henuzAktifOkurVerisi => 'Još nema aktivnih podataka čitača.';

  @override
  String get tirnakIcineAl => '❝ Stavite ga pod navodnike';

  @override
  String get ornBolum4 => 'Primjer: Poglavlje 4';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ Višejezična najava ažurirana!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ Broj ažuriranih korisnika, popravljen profil koji nedostaje!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Skriveni biseri s visokim ocjenama čekaju da budu otkriveni';

  @override
  String get fiyat => 'CIJENA (\\)';

  @override
  String get kirpBitisSil => 'Kraj obrezivanja (izbriši)';

  @override
  String get kapsamliSistemOnarimi => 'Sveobuhvatna popravka sistema';

  @override
  String get romanVeyaOykuKurgusu => 'Napravite roman ili kratku priču';

  @override
  String get str4GorselDegradeTasarimi => '4. Visual & Gradient Design';

  @override
  String get henuzBolumEklenmemis => 'Još nije dodano nijedno poglavlje.';

  @override
  String get lutfenBirAlintiVeya1 => 'Molimo napišite citat ili kraticu.';

  @override
  String get teaserPaylas => 'Podijelite Teaser';

  @override
  String get monetizationAndResponsibilities =>
      'Zarada, kupovina i odgovornosti';

  @override
  String get voiceMappingsSaved => 'Snimljene glasovne utakmice!';

  @override
  String get storyLinkOptional => '1. Veza za priču (opcionalno)';

  @override
  String get quoteTeaserTextTitle => '2. Citat & Teaser Text';

  @override
  String get writeCatchySentenceOrQuote =>
      'Napišite snažnu rečenicu ili citat koji će privući pažnju čitalaca.';

  @override
  String get authorNoteOptional => '3. Napomena / opis autora (opciono)';

  @override
  String get addShortNoteOrContext =>
      'Možete dodati kratku fusnotu ili kontekst.';

  @override
  String get imageAndGradientDesign => '4. Visual & Gradient Design';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Otpremite prilagođenu pozadinu ili prilagodite gradijente boja.';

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
      'Priče koje zajednica najviše čita i priča';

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
      'Skriveni biseri s visokim ocjenama čekaju da budu otkriveni';

  @override
  String get manageAccountSecurityPreferences =>
      'Upravljajte sigurnošću svog naloga i korisničkim postavkama.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Zaradite novac od svojih radova, povećajte svoj autorski status i sudjelujte u događajima.';

  @override
  String get platformRulesTermsPrivacy =>
      'Pravila platforme, uslovi korišćenja i politike privatnosti.';

  @override
  String get accessAdminToolsAndFinance =>
      'Pristup sistemima za administraciju, moderiranje, finansije i alate za prikazivanje.';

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
  String get incomeHeader => 'PRIHOD';

  @override
  String get expenseHeader => 'GOES';

  @override
  String get salesHeader => 'SALE';

  @override
  String get bulkSystemMessage => 'Grupna sistemska poruka';

  @override
  String get sendsNotificationToAllUsers =>
      'Šalje obavještenje svim korisnicima.';

  @override
  String get languageSpecificBulkNotification =>
      'Grupno obavještenje specifično za jezik';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Šalje obavijesti o cvijetu emotikona prema jeziku uređaja korisnika.';

  @override
  String get updateRankings => 'Update Ranking';

  @override
  String get repairsRecordOrderData => 'Popravci čuvaju podatke sekvence.';

  @override
  String get comprehensiveSystemRepair => 'Sveobuhvatna popravka sistema';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Briše sve prividne podatke i sinhronizuje brojače sa stvarnim podacima.';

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
      'Ova radnja se ne može poništiti. Vaša priča, njena poglavlja i likovi su potpuno izbrisani.';

  @override
  String get sendAction => 'POŠALJI';

  @override
  String get quotedLabel => 'Citirano';

  @override
  String get likesLabel => 'like';

  @override
  String get commentLikesLabel => 'Comment Likes';

  @override
  String get newReplyLabel => 'New Reply';

  @override
  String get chaptersHeader => 'SECTIONS';

  @override
  String get appearanceHeader => 'POGLED';

  @override
  String get libraryNav => 'biblioteka';

  @override
  String get evetOkumaEkraninda => 'Da! Na ekranu za čitanje';

  @override
  String get epikDunyalar => 'Epic Worlds';

  @override
  String get kaldiginYerdenDevamEt => 'Nastavite tamo gdje ste stali';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Vrijeme je bilo iluzija; Bili smo dvije duše izgubljene u toj iluziji.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Da biste uredili postavke cijena, prvo morate objaviti plaćeni originalni rad sa autorskog portala.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Možda ćete morati da ga preuzmete sa ili jednostavno sa glavnog ekrana';

  @override
  String get sifremiUnuttum => 'Zaboravili ste lozinku?';

  @override
  String get kalbimeDanisirim => 'Konsultujem svoje srce';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World je poseban odjeljak koji vam omogućava da detaljno opišete univerzum priče. Ima tri kartice:\\n\\n• Likovi: Profili, karakteristike i odnosi likova u priči.\\n• Svijet i rječnik: Termini, mjesta i koncepti specifični za priču.\\n• Vremenska linija: Hronološki redoslijed događaja u priči.\\n\\nNa stranici s detaljima priče.';

  @override
  String get tartismaCodex => 'Diskusija - Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Poglavlje';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Greška autorske značke: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'METRIKA PERFORMANSE';

  @override
  String get hikayeDiliniSecin => 'Odaberite jezik priče';

  @override
  String get maceraVeKesif => 'Avantura i istraživanje';

  @override
  String get baglanmadi => 'Nije povezano!';

  @override
  String get islemIptalEdildi => 'Transakcija je otkazana.';

  @override
  String get googlePlayStoreGuvenli =>
      'Sigurno plaćanje u Google Play prodavnici';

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
  String get ispanya => 'Spain';

  @override
  String get ctrOrani => 'CTR stopa';

  @override
  String get premium => 'Premium\\';

  @override
  String get hizliGecildi => 'BILO JE BRZO';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Otključajte sa $coinCost novčićima';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Dodato: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Greška rukovatelja porukama u pozadini: $e';
  }

  @override
  String get topluAlimIndirimiTum =>
      'Popust pri masovnoj kupovini (cijela knjiga)';

  @override
  String get aytugCan => 'Aytug Can';

  @override
  String get empatiVeSefkat => 'Empatija i saosećanje';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Nedovoljno sredstava ili je došlo do greške.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Napravite ovaj odjeljak samo za svoje pretplatnike.';

  @override
  String get codexCoinPackage => 'Codex Coin Package';

  @override
  String get muzikZatenCaliyor => 'Muzika već svira.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Sales Reports';

  @override
  String get subscriptionpricecoins => 'subscriptionPriceCoins';

  @override
  String get goToProfileSettings =>
      'Idite na Profil > Postavke > Jezik za prebacivanje između turskog, engleskog i drugih podržanih jezika.';

  @override
  String get hakkimizda => 'O nama';

  @override
  String get kategori => 'Kategorija';

  @override
  String get guvendigimInsanlaraSorarim => 'Pitam ljude kojima verujem';

  @override
  String get kalpCarpintisi => 'Heart Palpitations';

  @override
  String get sistemTemaAyarlari => 'Postavke sistema i teme';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Brzina';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Novčići';
  }

  @override
  String get butonuylaErisebilirsiniz => 'Možete mu pristupiti pomoću dugmeta.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Ako ne vidite e-poštu u svom prijemnom sandučetu, provjerite folder **Spam**.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg prije';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Koje oružje biste odabrali u borbi?';

  @override
  String get insanSesiniOnPlana => 'Dovodi ljudski glas u prvi plan';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'Da kreirate svoju prvu priču';

  @override
  String get aylikAbonelik => 'mjesečna pretplata';

  @override
  String get gonderiniYenidenPaylasti => '] je ponovo podijelio vašu objavu.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Greška popularnog prijenosa: $e';
  }

  @override
  String get istatistiklerPerformans => 'Statistika i performanse';

  @override
  String get butonunuKullanin => 'Koristite dugme.';

  @override
  String get morRuya => 'Purple Dream';

  @override
  String get ruyalarindaNeGorursun => 'Šta vidite u svojim snovima?';

  @override
  String get liderBenYonetirim => 'Vođa — ja vodim';

  @override
  String get studyoYankisi => 'Studio Echo';

  @override
  String get yazarinMelekYatirimcisiOl => 'Postanite autorov anđeo investitor';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex kovanica se automatski pripisuje na vaš račun svakog mjeseca.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Svojim obavještenjima možete pristupiti preko ikone zvona na gornjoj traci. Primat ćete obavještenja o događajima kao što su novi pratioci, lajkovi epizode, komentari i utakmice.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Počnite pisati svoja poglavlja odabirom jednog od formata. Možete formatirati svoj tekst pomoću naprednog uređivača obogaćenog teksta.';

  @override
  String get baskalariniKorumayaCalisirim => 'Trudim se da zaštitim druge';

  @override
  String get hikayeninBuKisminiHenuz => 'Još niste napisali ovaj dio priče...';

  @override
  String get digerBelirtilmemis => 'Ostalo / Nespecificirano';

  @override
  String get hikayeTamamlandiMi => 'Je li priča završena?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Greška pri preuzimanju profila: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Svoj račun možete trajno izbrisati iz Profil > Postavke > Upravljanje računom. Za brisanje je potrebna provjera lozinke. Ova radnja je nepovratna i sve vaše priče, komentari i podaci će biti trajno izbrisani.';

  @override
  String get abonelikBasarili => 'Pretplata je uspjela!';

  @override
  String get esi => 'supruga';

  @override
  String get sirlar => 'tajne';

  @override
  String get enKaliteliGorunumIcin =>
      'Za najbolji kvalitet prikaza, preporučujemo da odaberete sliku s omjerom 1:1 (kvadrat) i najmanje 1080x1080px.';

  @override
  String get rusca => '🇷🇺 ruski (ruski)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'Kratak opis (Sinopsis / Blurb)';

  @override
  String get kalkisaSonOnSaniye =>
      'Deset sekundi do polijetanja. Nisam se osvrnuo sve dok svijet nije postao mala plava tačka ispod. Bili smo posljednji živi ljudi.';

  @override
  String get ogle => 'podne';

  @override
  String get eserUcretlendirmesi => 'Work Pricing';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays dana';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'NIJE POVEZANO NI GDJE (Dodirnite za odabir)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Anđeoski investitori priče (Boss Wall)';

  @override
  String get yonetimPaneli => 'Administrativni panel';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'E-mail za potvrdu je ponovo poslan. Molimo provjerite inbox.';

  @override
  String get yeniProfilCercevenAktif => 'Vaš novi okvir profila je aktivan!';

  @override
  String get karanlikOrmanaDogruKossun => 'Neka trči prema mračnoj šumi';

  @override
  String get yasSiniri => 'Starosna granica';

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
  String get ispanyolcaEs => 'španski (ES)';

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
  String get gecmistenSil => 'Izbriši iz istorije';

  @override
  String get sosyalMedyaBaglantilar => 'Društveni mediji i linkovi';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle emitira uživo! Počnite čitati sada.';
  }

  @override
  String get userProfileSynced => '👤 Korisnički profil je sinhronizovan';

  @override
  String get kapakResmi => 'NASLOVNA SLIKA';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Profil - Codex';
  }

  @override
  String get yazili => 'napisano';

  @override
  String get tartismaKonusu => 'Tema diskusije';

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
    return '%$discount masovni popust';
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
  String get yeniMesajYaz => 'Napišite novu poruku';

  @override
  String get yildizTozuGunlukleri => 'Stardust Chronicles';

  @override
  String get affederimHerkesHataYapar => 'Žao mi je, svi prave greške';

  @override
  String get topluBildirimGonder => 'POŠALJI MASOVNO OBAVJEŠTENJE';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Misteriozno ostrvo: Prvi korak';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Dozvola za obavještavanje odobrena!';

  @override
  String get magarayaSaklan => 'sakriti u pećini';

  @override
  String get arabic1 => 'arapski';

  @override
  String get kitapOkurArastirmaYaparim => 'Čitam knjige i istražujem.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Novčići / Poglavlje';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(pregledi) Pregledi';
  }

  @override
  String get earnedcoins => 'earnedCoins';

  @override
  String get birHikayeninDetaySayfasinda => 'Na stranici sa detaljima priče';

  @override
  String get arkadaslarimlaVakitGeciririm => 'Provodim vrijeme sa prijateljima';

  @override
  String get geriBildirimlerIletisim => 'Povratne informacije i kontakt';

  @override
  String get aylikAbonelikUcretiCodex => 'Mjesečna pretplata (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Greška u grupnom brisanju obavještenja (neke su možda već izbrisane): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Možete kreirati novu priču klikom na dugme. Dodajte naslov, naslovnu sliku, kategoriju, oznake i informacije o liku svojoj priči. Onda';

  @override
  String get satinAlmalarGeriYukleniyor => 'Vraćanje kupovine...';

  @override
  String get bolumlerHalinde => 'u sekcijama';

  @override
  String get okumaEkranininAltKismindaki =>
      'Možete komentirati epizodu klikom na ikonu komentara na dnu ekrana za čitanje. Također možete odabrati pasus u tekstu i ostaviti umetnuti komentar direktno u taj odjeljak.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Greška pri sinhronizaciji korisničkog profila: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Greška statistike tihe sinhronizacije: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Weekly Leaderboard';

  @override
  String get toplamBegeni => 'Total Likes';

  @override
  String get okuyucuSeviyeGruplariRpg => 'GRUPE NIVOA ČITAČA (RPG)';

  @override
  String get ingilizceEn => 'engleski (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'Sa izumom koji je promijenio svijet';

  @override
  String get mutluDonus => 'Sretan povratak';

  @override
  String get terkSayisi => 'Broj odustajanja';

  @override
  String get karanlikSular => 'Dark Waters';

  @override
  String get studyoMikseri => 'Studio mikser';

  @override
  String get golgeSehir => 'Shadow City';

  @override
  String get hikayeBasariylaYayinlandi => 'Priča uspješno objavljena!';

  @override
  String get zirveOdakClimax => 'SUMMIT FOCUS (CLIMAX)';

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
  String get oldumSenHangiKaraktersin => 'postao sam ]! Koji si ti lik? #Codex';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Kada sam stajao na posljednjoj ivici svemira, više nije bilo na šta da se osvrnem.';

  @override
  String get kitaplar => 'KNJIGE';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Korisnički profil je keširan: $cachedUser.korisničko ime';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin je virtuelna valuta u aplikaciji. Možete zaraditi na sljedeće načine:\\n\\n• Svakodnevna prijava\\n• Čitanje priča\\n• Komentiranje\\n• Zarada znački za postignuća\\n• Visoko rangiranje na listi\\n\\nTakođer Prodavnica novčića\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Možete poslati savjet za novčić autoru klikom na ikonu. To je odličan način da podržite autora.';

  @override
  String get tumVerileriToplarim => 'Prikupljam sve podatke';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match je društvena funkcija koja vam omogućava da se povežete s drugim čitateljima sa sličnim čitalačkim ukusima. Možete lajkovati ili proslijediti druge korisnike pomoću sučelja za prevlačenje nalik Tinderu. Ako postoji obostrani lajk, bićete upareni i možete direktno započeti razgovor. Možete odrediti željeni žanr i kriterije jezika pomoću postavki filtera.';

  @override
  String get populer => 'POPULAR';

  @override
  String get dunya => 'svijet';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Još niste dodali odluku čitača.\\nMožete dodati najviše 2 različita načina.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Nije moguće kreirati AudioPlayer: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Pretplatom se upravlja putem Google Playa. Automatski će se obnoviti osim ako se ne otkaže najmanje 24 sata prije isteka roka.';

  @override
  String get buyu => 'magija';

  @override
  String get yuksekOnemliBildirimler => 'Vrlo važna obavještenja';

  @override
  String get isimsiz => 'Untitled';

  @override
  String get belcika => 'Belgija';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Cijene su uspješno ažurirane! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink an email gesendet. Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) i kliknite Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Odaberite Gradient Color';

  @override
  String get yazardanOzel => '📖 Specijalno od autora';

  @override
  String get ozelLinkUrlHttps => 'URL prilagođenog linka (https://...)';

  @override
  String get etiketler => 'TAGS';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Sistem popravljen: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Odmah ću preduzeti akciju';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Greška u pretraživanju priče: $e';
  }

  @override
  String get bildirim => 'obavještenje';

  @override
  String get hayattaEnOnemliDegerin =>
      'Koja je vaša najvažnija vrijednost u životu?';

  @override
  String get buBolumSadeceYazarin =>
      'Ovaj odjeljak je isključivo za pretplatnike autora. Morate se pretplatiti na autora da biste ga pročitali.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] je odgovorio na komentar: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'ikona na ekranu za čitanje da biste poslali savjet za novčić autoru. to\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'Adresa e-pošte još nije potvrđena. Molimo kliknite na link u svom inboxu.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Navedite i upravljajte korisnicima koje ste blokirali.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Nisam mogla odvojiti pogled od njega. Bili smo samo nas dvoje na kiši i kao da je vrijeme stalo.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio je profesionalni alat koji vam omogućava da snimite svoju priču sa zvukom. Možete snimati zvuk, pauzirati ga, dodavati markere, podešavati brzinu i uređivati ​​svoj snimak. Snimljeni zvukovi se mogu dodati dijelovima vaše priče kao glasovna naracija.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Slanje e-pošte za resetiranje nije uspjelo:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Greška: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'Gotovo!';

  @override
  String get instagramKullaniciAdi => 'Instagram korisničko ime';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar e-mail također verificação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Poruka primljena u pozadini: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Greška pri kreiranju chata: Nisu pronađeni korisnički podaci';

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
  String get toplulukGundemi => 'Community Agenda';

  @override
  String get userProfileSynced1 => '✅ Korisnički profil je sinhronizovan';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Greška u pretraživanju argumenta: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Ako je vaša priča završena, uključite ovu opciju.';

  @override
  String countKullanici(int count, String pct) {
    return '$count korisnika (%$count)';
  }

  @override
  String get caylak => 'novajlija';

  @override
  String get baslangicSecildiIlerletip => 'Odabrani početak. unaprijed';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Nakon što potvrdite, navedeni iznos će biti oduzet iz vašeg novčanika. Vaša podrška stiže direktno do autora!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Muzička usluga nije dostupna - preskočena.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Ulazni fajl nije pronađen: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Već imate kanal. Možete kreirati samo jedan kanal.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ NAJAKTIVNIJI KORISNICI I VRIJEME ČITANJA';

  @override
  String get toplamBolum => 'TOTAL SECTION';

  @override
  String get emailAdresineBirDogrulama =>
      'Poslali smo link za potvrdu na e-mail. Molimo provjerite inbox (i neželjenu poštu) i kliknite na link.';

  @override
  String get isiHaritasi => 'Heatmap';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'U interaktivnim pričama, čitaoci određuju tok priče svojim izborima.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Autori mogu pretvoriti dio prihoda od kovanica iz svojih zaključanih odjeljaka u pravi novac. Na ekranu novčanika možete vidjeti svoju bruto zaradu, porezne olakšice i neto zaradu. Možete kreirati zahtjev za povlačenje kada dostignete minimalni iznos.';

  @override
  String get favoriRepligimOldu => 'Postala je moja omiljena linija';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Tekst najave ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Novčići';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Pročitajte hiljade originalnih priča, napišite svoj svijet i komunicirajte s velikom zajednicom čitatelja.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.prije minuta';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Greška korisničkog profila: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Koja je vaša prva reakcija kada naiđete na opasnost?';

  @override
  String get maincharacters => 'mainCharacters';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ DISTRIBUCIJA GRADA I DRŽAVE';

  @override
  String get deniseFrancais => 'Denise (Français)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Pristupite svim administrativnim alatima, uključujući statistiku, prodaju, zahtjeve za povlačenje, potvrde autora, izlog i postavke sistema.';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'Riječi — diplomatija je najbolje oružje';

  @override
  String get barisGetirenBirLider => 'Kao vođa koji donosi mir';

  @override
  String get abonelikBasvurulari => 'Aplikacije za pretplatu';

  @override
  String get icerikBos => 'Sadržaj je prazan...';

  @override
  String get silver => 'SILVER';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'korisnički_profil_$userId';
  }

  @override
  String get finansalGelirPipeline => 'CJEVOVOD FINANSIJSKIH PRIHODA';

  @override
  String get emojiEkleHizliDokun => 'Dodajte emoji sličice (brzo dodirivanje):';

  @override
  String get ortalamaBegeniHikaye => 'PROSJEČNI LAJKOVI / PRIČE';

  @override
  String get murdum => '🌙 Šljiva';

  @override
  String get epostamiDogruladim => 'Potvrdio sam svoju e-poštu';

  @override
  String get buEserUcretsizdirGelir =>
      'Ovaj rad je besplatan. Da biste vidjeli statistiku prihoda, morate napraviti proizvod premium/plaćen iz panela postavki.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Otključati sva poglavlja za $price novčiće? (20% popusta!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Nije uspjelo dohvaćanje brojača korisnika na CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'POD PREGLEDOM';

  @override
  String get premiumUyeliginizAktif => 'Vaše premium članstvo je aktivno!';

  @override
  String get enPopuler => 'Najpopularniji';

  @override
  String get ispremium => 'isPremium';

  @override
  String get bizeUlasin => 'Kontaktirajte nas';

  @override
  String get sesiTakipEt => 'prati glas';

  @override
  String get startingCharacterSession => '🤖 Započinjanje sesije karaktera...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Greška pri učitavanju profila: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Možete razgovarati jedan na jedan s drugim korisnicima putem razmjene poruka u aplikaciji. Također možete učestvovati u grupnim razgovorima pridruživanjem kanalima zajednice. Kanali su organizirani oko određenih tema.';

  @override
  String get yeniKesifler => '✨ Nova otkrića';

  @override
  String get okumaAlaniGenisligi => 'Širina područja čitanja';

  @override
  String kesfetHatasiE(Object e) {
    return 'Otkrijte grešku: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Leaderboard rangira autore prema različitim metrikama:\\n\\n• Broj riječi\\n• Broj djela\\n• Broj čitanja\\n• Broj poglavlja\\n• Rezultat recenzije\\n• Broj komentara\\n• Broj pratilaca\\n\\nMožete filtrirati odabirom različitih metrika. Prva 3 korisnika su posebno istaknuta na podijumu.';

  @override
  String get bolumBasinaUcret => 'Cijena po epizodi';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays prije dana';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Postanite podrška uz Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Komentari u stilu Codexa';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Upozorenje: Pisanje razgranatih priča zahtijeva ozbiljan fokus i planiranje. To je veoma teška vrsta. Preporučuje se samo iskusnim piscima.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Možete uključiti način čitanja naglas klikom na ikonu zvučnika na traci sa alatkama na ekranu za čitanje. Aplikacija vam čita odjeljak naglas. Možete podesiti brzinu i jačinu čitanja. Vaš napredak se automatski pohranjuje.';

  @override
  String get kategoriOlustur => 'Kreiraj kategoriju';

  @override
  String get premiumexpirydate => 'premiumExpiryDate';

  @override
  String get premiumSubscriptionProductNot =>
      'Premium pretplatnički proizvod nije pronađen';

  @override
  String get buOzellikSuAn =>
      'Ovu funkciju je trenutno onemogućio administrator.';

  @override
  String get premiumBenefits => 'Premium pogodnosti';

  @override
  String get katiliSimdiAnladim => 'Sada razumem ubicu';

  @override
  String get gemiSeniFarkEtti =>
      'Brod te primijetio! Ujedinili ste se sa svojom porodicom i kućom bezbedno.';

  @override
  String get onceki => 'Prethodno';

  @override
  String get satirAraligi => 'Razmak između redova';

  @override
  String get str0Bolum => '] ?? 0 Sekcija';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Možete ažurirati svoje korisničko ime, biografiju, profil i naslovnu fotografiju klikom na dugme.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Greška pri inicijalizaciji: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Kupovine se nisu mogle vratiti: $e';
  }

  @override
  String get guncellendi => 'Ažurirano';

  @override
  String get ozetBlurb => 'SAŽETAK / BLURB';

  @override
  String get henuzAktifVeyaKayitli =>
      'Još uvijek nema aktivnih ili registriranih objava';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI vam omogućava da ćaskate sa likovima priča sa AI-om. AI model radi direktno na vašem uređaju (Codex AI 2B), ne zahtijeva internet i vaši podaci ne napuštaju vaš uređaj. Možete pristupiti razgovoru o licima sa stranice s detaljima priče.';

  @override
  String get gencKizEdebiyati => 'Književnost mladih djevojaka';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Audio dio: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'Vidi sve >';

  @override
  String get bilgiler => 'INFORMACIJE';

  @override
  String get aksam => 'veče';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Unesite svoju adresu e-pošte da dobijete link za poništavanje lozinke.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Poglavlja ($count.dužina)';
  }

  @override
  String get bilinmiyor => 'NEPOZNATO';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Ispitajte svoju čitalačku publiku, interakcije i grafikon rasta vaše priče.';

  @override
  String get kaydirarakHikayeKesfet => 'Otkrijte priče prevlačenjem';

  @override
  String get dil => 'JEZIK *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Greška u postavljanju zvuka: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Teme estetskog čitanja';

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
  String get yonetimMenusu => 'MENI ZA UPRAVLJANJE';

  @override
  String get ozelKoleksiyonlar => 'Posebne kolekcije';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Unesite oznaku i Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Greška resetiranja značke: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Novo poglavlje!';
  }

  @override
  String get characterThoughts => 'KARAKTER MISLI';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. POGLAVLJE';
  }

  @override
  String hataOlustu(String error) {
    return 'Dogodila se greška: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Diskusija - Codex';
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
  String get kapiCalma => 'Door Knocking';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Kada su se sva vrata zatvorila, kroz prozore su počele sijati zvijezde.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Starost 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Pratite svoje stanje i upravljajte svojim zahtjevima za plaćanje.';

  @override
  String get kapagiDegistir => 'Zamijenite poklopac';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Greška pri prijavi na Apple: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Greška pri spremanju cijelog profila: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIJAGNOSTIČKA] ProfileCheckWrapper -> Povratak AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'Posebne prednosti za pretplatnike:';

  @override
  String get cinsiyetDagilimi => 'RODNA DISTRIBUCIJA';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Specijalna šefova značka koja blista u komentarima i profilu';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Greška pri uklanjanju igrača: $e';
  }

  @override
  String get youCanCreateReading =>
      'Možete kreirati liste za čitanje iz svog profila ili iz odjeljka Istraži. Izgradite tematske kolekcije za dijeljenje s drugim korisnicima (npr.';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Greška pri učitavanju urednika: $e';
  }

  @override
  String get yazarStudyosu => 'Writer Studio';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Saznajte kako se vaši podaci obrađuju.';

  @override
  String get yoneticiPaneliCodex => 'Admin Panel - Codex';

  @override
  String get aliciBulunamadi => 'Kupac nije pronađen';

  @override
  String get buHikayeyiVeDiger =>
      'Da biste pročitali ovu priču i druga poglavlja, prijavite se na svoj Codex nalog.';

  @override
  String get hikayeSayfasindaki => '👑 Na stranici priče';

  @override
  String get epostaniziDogrulayin => 'Potvrdite svoju e-poštu';

  @override
  String get yanitAlinamadi => 'Nije primljen odgovor.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Greška dijeljenja: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Upravljajte postavkama pretplate';

  @override
  String bolumI1(Object i) {
    return 'Odjeljak $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Motor za ćaskanje nije uspio da se pokrene. Molimo pokušajte ponovo zatvaranjem i otvaranjem aplikacije.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium pruža sljedeće pogodnosti uz mjesečnu pretplatu:\\n\\n• Iskustvo bez oglasa\\n• 45 Codex kovanica svakog mjeseca\\n• Posebna premium značka na vašem profilu i komentarima\\n\\nPretplatom se upravlja putem Google Playa.';

  @override
  String get emailDeVerificacoReenviado =>
      'Verificação reenviado e-mail. Verifique sua caixa de entrada.';

  @override
  String get francais => 'frençais';

  @override
  String get yetersizCodexCoinBakiyesi => 'Nedovoljan saldo Codex Coin.';

  @override
  String get bolumdekiDigerOkurlar => 'Ostali čitaoci u sekciji';

  @override
  String get kategorisiz => 'Uncategorized';

  @override
  String get yasGruplari => 'DOBNE GRUPE';

  @override
  String get monthlySubscriptionFeeCodex => 'Mjesečna pretplata (Codex Coin):';

  @override
  String get isaret => 'sign';

  @override
  String get parazitFiltresi => 'Filter za buku';

  @override
  String paragrafIndex1(int index) {
    return 'Stav #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 Uravnotežen protok';

  @override
  String get okumaEkranindaBirMetin =>
      'Na ekranu za čitanje odaberite dio teksta dugim pritiskom na njega, a zatim';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Priču možete spremiti na svoj uređaj klikom na dugme za preuzimanje na stranici s detaljima priče. Preuzete priče mogu se čitati bez internetske veze. Svim pričama koje ste preuzeli možete pristupiti na kartici Biblioteka > Preuzimanja.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Greška u praćenju prijenosa: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Analiziram situaciju i pokušavam razumjeti zašto';

  @override
  String get ilkYorumuSenYaz => 'Budite prvi koji će ostaviti komentar! ✨';

  @override
  String get erisimi => 'pristup';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Greška u provjeri statusa autentifikacije: $e';
  }

  @override
  String get eBasin => 'Pritisnite .';

  @override
  String get kaydetVeUygula => 'SAČUVAJTE I PRIMJENITE';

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
    return 'paragrafi.$idx.pregledi';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) minuta / korisnik';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 španski (Español)';

  @override
  String get pasif => 'PASIVNO';

  @override
  String get studyodanCik => 'Napustiti studio?';

  @override
  String get hedefKitleyiSecin => 'Odaberite ciljnu publiku';

  @override
  String get yuzlesirimDogrudanKonusurum => 'Suočavam se, govorim direktno';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.length rezultat)';
  }

  @override
  String get takipEdiliyor => 'BE PRATEN';

  @override
  String get premiumAvantajlari => 'Premium pogodnosti';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Možete odmah početi pisati dodirom na mjesta koja smo označili!';

  @override
  String get isminiSuAnGeri => 'Možete dobiti natrag svoje ime odmah.';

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
      'Redovno objavljivanje poglavlja i odgovaranje na komentare čitalaca povećava stopu otkrivanja vaše priče za 60%.';

  @override
  String get gecersizDugum => 'Nevažeći čvor!';

  @override
  String get okuyucuSayfasi => 'Reader Page';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Greška brisanja svih predmemorija: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Preimenuj kategoriju';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'Ponovo pošalji e-poruku za potvrdu';

  @override
  String get authorispremium => 'authorIsPremium';

  @override
  String get llBeDirectedTo => 'će biti usmjerena na Coin Store.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Admin panel je dostupan samo administratorima sistema. Nemate dozvolu za pristup ovoj stranici.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Greška pri preuzimanju korisničkih postova: $e';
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
  String get coin => 'Novčić';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Gledajte i slušajte najupečatljivije citate i audio najave priča u kolut formatu.';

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
      'Stanica za upravljanje i kontrolu sistema';

  @override
  String get hikayeBulunamadi => 'Nije pronađena priča.';

  @override
  String get italyancaIt => 'italijanski (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Savjet za prihod: Vaša stopa konverzije je $conversionRate.toStringAsFixed(1)%! Razmislite o prilagođavanju cijena poglavlja sa 5 na 8 kovanica kako biste povećali neto prihod za gotovo 60%.';
  }

  @override
  String get karakterAdiYazipEnter => 'Unesite naziv znaka i Enter';

  @override
  String get arapca => '🇸🇦 arapski (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Želite li otključati sva poglavlja sa $price novčićima? (20% popusta!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Studio za pisanje - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Nije moguće kreirati lozinku: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Novčić / Poglavlje';
  }

  @override
  String get bildirimlerCodex => 'Obavještenja - Codex';

  @override
  String get okumaModuTercihi => 'PREFERENCIJA NAČINA ČITANJA';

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
  String get newProfileFrameUnlocked => 'Novi okvir profila otključan!';

  @override
  String get coinMagazasiCodex => 'Prodavnica kovanica - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.dužina dodana u kolekciju';
  }

  @override
  String get sistemDuyurusu => 'Najava sistema';

  @override
  String get hikayeOzeti => 'SAŽETAK PRIČE';

  @override
  String get spirituel => 'duhovni';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Codex kovanica se automatski dodaju na vaš račun svakog mjeseca.';

  @override
  String get henuzCody => 'Cody još';

  @override
  String get sagUstMenudekiCekmece => 'Iz menija fioke u gornjem desnom meniju';

  @override
  String get oGeceSokakLambalari =>
      'Ulična rasvjeta se te noći nikada nije ugasila. Ali tama je bila oštrija nego ikad. Nisam znala šta me čeka...';

  @override
  String get ingilizceEnglish => '🇬🇧 engleski';

  @override
  String get goToProfileSettings1 =>
      'Idite na Profil > Postavke > Upravljanje računom da trajno izbrišete svoj račun. Potrebna je provjera lozinke. Ova radnja se ne može poništiti i trajno će ukloniti sve vaše priče, komentare i podatke.';

  @override
  String get birDildeYazinTek =>
      'Pišite na jednom jeziku i automatski će se prevesti na sve jezike jednim klikom.';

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
    return 'Greška pri odabiru slike profila: $e';
  }

  @override
  String get editorunSeckileri => 'Izbor urednika';

  @override
  String get begeniOrani => 'Like Rate';

  @override
  String get someChaptersInOriginal =>
      'Neka poglavlja u originalnim pričama iz serije mogu biti zaključana. Možete ih otključati trošenjem novčića. Kada dodirnete zaključano poglavlje, prikazuje se potrebna količina novčića. Ako ne';

  @override
  String get kaderiniSec => 'IZABERITE SVOJU SUDBINU';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Greška pri čuvanju obavještenja: $e';
  }

  @override
  String get yazarBulunamadi => 'Autor nije pronađen.';

  @override
  String get diplomatikBirSekildeCozum => 'Naći ću rješenje diplomatskim putem';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Greška pri sinhronizaciji korisničkog profila: $e';
  }

  @override
  String get hizliEmojiEkle => 'Dodajte brze emoji sličice:';

  @override
  String get latestversion => 'najnovija verzija';

  @override
  String get buKanalUygulamaIci => 'Ovaj kanal je za upozorenja u aplikaciji.';

  @override
  String get kilicDogrudanVeGuclu => 'Mač — direktan i moćan';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Greška pri učitavanju korisničkog profila: $e';
  }

  @override
  String get suresiz => 'Neograničeno';

  @override
  String get duyurular => 'NAJAVE';

  @override
  String get bilinmeyenYazar => 'Nepoznati autor';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Možete kreirati liste za čitanje sa svoje stranice profila ili iz odjeljka Istraži. Možete pripremiti tematske liste i podijeliti ih s drugim korisnicima (npr.';

  @override
  String get gizliSehir => 'Tajni grad';

  @override
  String get toUpdateYourUsername =>
      'da ažurirate svoje korisničko ime, biografiju, fotografiju profila i naslovnu sliku.';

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
      'Plaše vas čudni zvuci koji dopiru sa drveća. šta ćeš uraditi?';

  @override
  String get kesfetCodex => 'Otkrijte - Codex';

  @override
  String get cevriliyor => 'Prevođenje...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Novčići';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Cijena ($currencySym)';
  }

  @override
  String get grossCoins => 'bruto kovanice';

  @override
  String get linkDeRedefinicoEnviado =>
      'Redefinicija linka za email. Potvrdite o spam.';

  @override
  String get sevdikleriyleHuzurluBirYasamla => 'Miran život sa voljenima';

  @override
  String get immersifKaydirma => 'Immersive Shift';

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
  String get issizSahil => 'Deserted Shore';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Papir';

  @override
  String get ozetHizliAksiyon => 'Sažetak i brza akcija';

  @override
  String get profilEkraninizda => 'Na ekranu vašeg profila';

  @override
  String get enCokBegeniAlan => 'NAJVOLJENIJI AUTORI';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfil$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Bulk Message';

  @override
  String get ask => '#love';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Upravljaj - Codex';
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
      'Pomoću dugmeta možete pozvati bilo kog autora.';

  @override
  String get platformOzeti => 'SAŽETAK PLATFORME';

  @override
  String get sessizOkumaOdasiSilent => 'Tiha čitaonica (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Zdravo, ja sam $characterName. Ovo je moj glas.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Možete promijeniti jezik aplikacije između turskog, engleskog ili drugih podržanih jezika u odjeljku Profil > Postavke > Jezik.';

  @override
  String get kesifAkisi => 'Discovery Stream';

  @override
  String get str14GunlukOkumaGrafigi => '14-dnevna tabela čitanja';

  @override
  String get marsGunlukleri => 'Mars Chronicles';

  @override
  String get ruscaRu => 'ruski (RU)';

  @override
  String get str2534Yas => '25 - 34 godine';

  @override
  String get sikSorulanSorular => 'Često postavljana pitanja';

  @override
  String get sicakKumlarVeUcsuz =>
      'Topli pijesak i beskrajno more... Na horizontu je silueta.';

  @override
  String get toplamOkunma => 'Total Reads';

  @override
  String genderprofiledata(Object profileData) {
    return '- spol=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Da biste se pretplatili na autora, pretplatite se putem Codex mobilne aplikacije.';

  @override
  String get tiktokKullaniciAdi => 'TikTok korisničko ime';

  @override
  String get kapali => 'Zatvoreno';

  @override
  String get kapakResmiIcin169 =>
      'Za naslovnu sliku preporučuje se da odaberete sliku visoke rezolucije sa omjerom 16:9 (široki ekran) (npr. 1920x1080px).';

  @override
  String get emelKadin => 'emel (ženka)';

  @override
  String get esyazar => 'Koautor';

  @override
  String get profilepic => 'profilePic';

  @override
  String failedToUpdateUser(Object e) {
    return 'Ažuriranje brojača korisnika na CompleteProfileScreen-u nije uspjelo: $e';
  }

  @override
  String get onYourProfileScreen => 'Na ekranu vašeg profila dodirnite';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Preporuka za streaming: %$completionRate čitalaca pročitalo je knjigu do kraja. U prvim poglavljima možete ojačati stope klizanja (element radoznalosti).';
  }

  @override
  String get yeniEklenenler => 'Novo dodano';

  @override
  String get insiraSeuEmailPara =>
      'Insira seu e-mail para receber um link de redefinição.';

  @override
  String get authorsCanConvertA =>
      'Autori mogu pretvoriti dio prihoda od kovanica iz svojih zaključanih poglavlja u pravi novac. Na ekranu Novčanika možete vidjeti svoju bruto zaradu, porezne olakšice i neto zaradu. Kada dostignete minimalni prag, možete podnijeti zahtjev za povlačenje.';

  @override
  String get enCokYorumAlan => 'AUTORI SA NAJVIŠE KOMENTARA';

  @override
  String get abonelik => 'PRETPLATA';

  @override
  String get tekrarGonderSecondss => 'Ponovo pošalji (sekunde)';

  @override
  String get appleAppStoreGuvenli =>
      'Apple App Store Sigurno plaćanje (StoreKit)';

  @override
  String get cince => '🇨🇳 kineski (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Čestitamo! Postali ste zvanični anđeo investitor $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'Prijavite se za čitanje';

  @override
  String get yayindanAl => 'Preuzmi';

  @override
  String get oglu => 'sin';

  @override
  String get stratejikOyunlarOynarim => 'Igram strateške igre';

  @override
  String tokenHatasiE(Object e) {
    return 'Greška tokena: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Odaberite drugačiji glas za svaki lik. Tokom TTS čitanja, dijalozi će se automatski čitati uparenim glasom.';

  @override
  String get kizi => 'kćer';

  @override
  String get hazirDegradeTemalari => 'Spremne Gradijentne teme';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.dužina pasusa';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Greška u radu biblioteke: $e';
  }

  @override
  String get ayarlarCodex => 'Postavke - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Povećajte svoj neto prihod za 60% povećanjem';

  @override
  String get telifSecin => 'Odaberite autorska prava';

  @override
  String get anaKategori => 'Glavna kategorija';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Primjer: 1 sedmicu ranog pristupa novim epizodama, pravo na imenovanje lika...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Greška povlačenja kursa: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Greška platforme (muzika): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: inicijalizacija je istekla nakon 15 sekundi';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Koristite opciju. Korisnicima koje ste blokirali možete upravljati u Postavke > Blokirani korisnici.';

  @override
  String get okunmaOrani => 'Read Rate';

  @override
  String get brutKazanc => 'Bruto zarada';

  @override
  String get amerikaBirlesikDevletleri => 'Sjedinjene Države';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Vaše korisničko ime možete promijeniti svake 2 sedmice. Svoje staro ime možete vratiti u roku od 2 sedmice.';

  @override
  String get cormorantGaramond => 'Kormoran Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Greška usluge obavještenja: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'Email je uspješno potvrđen!';

  @override
  String get kufur2 => 'psovanje2';

  @override
  String get telifHakki => 'COPYRIGHT';

  @override
  String get konumSehir => 'Lokacija / Grad';

  @override
  String get gorselYuklenemedi => 'Učitavanje slike nije uspjelo';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Još nema objavljenih ili snimljenih epizoda';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: provjera zahtjeva nije uspjela ili je isteklo: $e';
  }

  @override
  String get tartismalarCodex => 'Diskusije - Codex';

  @override
  String get yazarlikAraclari => 'ALATI ZA PISANJE';

  @override
  String get kapi => 'vrata';

  @override
  String get birArkadasinSeniHayal =>
      'Prijatelj te je razočarao. Šta god da radiš?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Napišite 2 različita završetka ovisno o izboru čitatelja.';

  @override
  String get coinSales => 'Kovanice i prodaja';

  @override
  String get ucretsizEser => 'Free Work';

  @override
  String hataOlustuE1(Object e) {
    return 'Došlo je do greške: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Vidimo se kasnije! 👋';

  @override
  String get iletisim => 'Kontakt';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Greška pri otpremanju fotografije: $e';
  }

  @override
  String get telifHakkiLisansi => 'Autorska licenca';

  @override
  String get muzikBittiVeDurdu => 'Muzika je završila i prestala.';

  @override
  String get altMenudeki => 'U podmeniju';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Povežite zum Zurücksetzen i email gesendet. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Nepoznati korisnik';

  @override
  String get seninleEtkilesimeGecti => 'komunicirao sa vama';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'DATUM: $formatDate(podaci[';
  }

  @override
  String get str1317Yas => '13 - 17 godina';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Možete dodati priču u svoju biblioteku klikom na dugme. Vaša biblioteka se sastoji od dva dela: Lista za čitanje (priče koje ste sačuvali) i Preuzimanja (priče koje ste preuzeli za čitanje van mreže).';

  @override
  String get paraCekmeTalepleri => 'Zahtjevi za povlačenje';

  @override
  String get silver1 => 'Srebro';

  @override
  String get basliksiz => 'UNTITLED';

  @override
  String get enCokBegenilenler => 'MOST LIKED';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Greška pohrane: $response.error';
  }

  @override
  String get tanitimlar => '🎬 Promocije';

  @override
  String get ortakYazarAraEkle => 'Traži i dodaj koautore';

  @override
  String get yazarlikStudyosu => 'Writing Studio';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Pokušaću diplomatski da rešim situaciju.';

  @override
  String get ozelLinkBasligi => 'Prilagođeni naslov veze';

  @override
  String get okuyucuReaksiyonlariDuygu => 'REAKCIJE ČITALACA (EMOCIJE)';

  @override
  String profileInitErrorE(Object e) {
    return 'Greška pri pokretanju profila: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Proces sponzorstva nije mogao biti završen. Možda nema dovoljno sredstava.';

  @override
  String get hikayeyiYayinla => 'Objavite priču';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Stop greška: $e';
  }

  @override
  String get yazarTavsiyesi => 'Preporuka autora';

  @override
  String get henuzBirOrtakYazar => 'Nijedan koautor još nije dodan.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Pretplatom se upravlja putem App Store-a. Automatski će se obnoviti osim ako se ne otkaže najmanje 24 sata prije isteka roka.';

  @override
  String get maraton => 'maraton';

  @override
  String get characterdescription => 'characterDescription';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Da li lik treba ući u stari dvorac ili pobjeći u šumu?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Započnite razgovor slanjem prve poruke!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Imerzivne priče o misterijama i trilerima prije spavanja';

  @override
  String get yayinlananHikayeler => 'Published Stories';

  @override
  String get newprofileimage => 'newProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Korak $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Koristite opciju. Vaš će citat biti kreiran kao elegantan vizual s naslovnicom priče i možete ga podijeliti na društvenim mrežama.';

  @override
  String get cokDilliDuyuruSistemi => 'Višejezični sistem najave';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Podignite svoje iskustvo čitanja na viši nivo';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Priča • $stories(pratioci) Pratioci';
  }

  @override
  String get hizliAtlanan => '⚡ Quick Skip';

  @override
  String get profilCodex => 'Profil - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Teme estetskog čitanja i pastelni modovi';

  @override
  String usernameprofiledata(Object profileData) {
    return '- korisničko ime=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Postavke cijena rada';

  @override
  String get askinBinbirTonu => 'Hiljadu nijansi ljubavi';

  @override
  String get fransizcaFr => 'francuski (FR)';

  @override
  String get kaldir => 'Ukloni';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Izlog: $lang / 5';
  }

  @override
  String get premiumprovider => 'premiumProvider';

  @override
  String get secenekA => 'Opcija A';

  @override
  String get incele => 'Pregled';

  @override
  String get enviamosUmLinkDe =>
      'Pošaljite nam vezu za provjeru e-pošte. Provjerite sua caixa de entrada (e pasta de spam) i kliknite na vezu.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Diskusije su područje foruma na kojem članovi zajednice mogu objavljivati o pričama ili općim temama. Možete kreirati objave, komentirati, lajkovati i pridružiti se tuđim objavama.';

  @override
  String get haftaninEnIyileri => 'NAJBOLJE SEDME';

  @override
  String get acikTema => 'Otvorite temu';

  @override
  String get turkiye => 'Turska';

  @override
  String get sesli => 'GLASNO';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Mislili ste da ste zarobljeni, ali ste se našli u naprednom podzemnom gradu...';

  @override
  String get ispremiumonly => 'isPremiumOnly';

  @override
  String get enAktifAksam => 'Najaktivniji: Večer';

  @override
  String get gezinmekIcinYonTuslari =>
      'Tipke sa strelicama / razmaknica za navigaciju';

  @override
  String get narrationBasariylaYuklendi => 'Naracija je uspješno otpremljena!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Greška pri odabiru slike: $e';
  }

  @override
  String get topluSistemMesaji1 => 'PORUKA O SISTEMU VEĆA';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'paragrafi.$lastActiveParagraph.odbacivanja';
  }

  @override
  String get zamanyolculugu => 'TimeTravel';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Greška pri slušanju konfiguracije: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Dodan marker: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIJAGNOSTIKA] ProfileCheckWrapper -> Povratna skela za utovar';

  @override
  String get kullaniciDilDagilimi => '🌐 DISTRIBUCIJA KORISNIČKOG JEZIKA';

  @override
  String get hikayeninBirSonrakiBolumunde => 'Šta se dalje dešava u priči?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Možete se pridružiti sistemu pretplate autora i poslati svoju prijavu kako biste dobili podršku od svojih čitalaca. Vašu prijavu će pregledati administratori.';

  @override
  String get bagimsizCody => 'Independent Cody';

  @override
  String konumHatasiE(Object e) {
    return 'Greška lokacije: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Još nije objavljen odjeljak za toplotnu kartu.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Link za ponovno postavljanje lozinke je poslan na e-mail. Provjerite inbox i spam folder.';

  @override
  String get yazmayaDevamEtmekIcin => 'Kliknite za nastavak pisanja';

  @override
  String get yorumunuBegendi => 'svidio mi se tvoj komentar.';

  @override
  String get studyoAraclari => 'Studio Tools';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Dolazi mrak, morate biti spremni.';

  @override
  String get turkce => '🇹🇷 turski';

  @override
  String get yeniKoleksiyonOlustur => 'Kreirajte novu kolekciju';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Čestitamo! Pronašao si izgubljeno blago duboko u šumi i obogatio se.';

  @override
  String get yazarAbonesi => 'AUTHOR SUBSCRIBER';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Idite na stranicu profila korisnika kojeg želite blokirati i iz menija';

  @override
  String get ozelLinkUrl => 'URL prilagođene veze';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Greška pri provjeri biblioteke: $e';
  }

  @override
  String get str1Bolum1 => 'Dio 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Inicijalizacija Firebasea nije uspjela - preskakanje autentifikacije';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] je citirao vašu objavu: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'Posrednik — neka svi budu srećni';

  @override
  String get turkceAhmetemel => 'turski (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Uslovi korištenja Codexa i smjernice zajednice.';

  @override
  String get coinGelir => 'Novčić i prihod';

  @override
  String get devamEtmekIcinRecord => 'Snimite\\za nastavak.';

  @override
  String get hazirlaniyor => 'Sprema se...';

  @override
  String get moderasyonBasvuru => 'MODERIRANJE I PRIMJENA';

  @override
  String get codexAiLetsYou =>
      'Codex AI vam omogućava da razgovarate s likovima iz priča koristeći umjetnu inteligenciju. AI model (Codex AI 2B) radi u potpunosti na vašem uređaju, ne zahtijeva internet, a vaši podaci nikada ne napuštaju vaš telefon. Pristupite razgovoru o licima sa stranice s detaljima priče.';

  @override
  String get iniKesfet => 'Otkrijte';

  @override
  String get platformIstatistikleri => 'Statistika platforme';

  @override
  String get charactername => 'characterName';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Trajno izbrišite svoj nalog. Ova radnja se ne može poništiti.';

  @override
  String get sadeceAbonelerIcin => 'Samo za pretplatnike';

  @override
  String get buyuBilgiGuctur => 'Magija — znanje je moć';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Neka poglavlja u pričama iz Originalne serije mogu biti zaključana. Ove sekcije možete otvoriti trošenjem novčića. Kada kliknete na zaključani dio, prikazuje se potrebna količina novčića. Ako nemate dovoljno sredstava, posjetite Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Interesi i žanrovi';

  @override
  String get ozelAbonelikSistemiIle =>
      'Počnite da zarađujete uz poseban sistem pretplate.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Kreirano uz Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Ukupno $sortedEntries.length Različiti jezik';
  }

  @override
  String get firstappearance => 'firstAppearance';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Inspirisati gomilu';

  @override
  String get toplamOkunma1 => 'TOTAL READS';

  @override
  String get secenekEklenmemisYolKesik => 'Nema dodanih opcija (slijepa ulica)';

  @override
  String get oGeceSokakLambalari1 =>
      'Ulična rasvjeta se te noći nikada nije ugasila. Ali tama je bila oštrija nego ikad.';

  @override
  String get ask1 => 'ljubav';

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
  String get appStoreUzerinden => 'putem App Store-a';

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
    return 'Autor će pisati sljedeće poglavlje prema opciji sa najviše glasova! ($poll.ukupno datih glasova)';
  }

  @override
  String get efektlerUygulaniyor => 'Primjenjuju se efekti...';

  @override
  String get muzikManuelOlarakDurduruldu => 'Muzika je ručno zaustavljena.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Napišite kratak opis koji će privući čitaoce. Ovo je prezentacijski tekst za vašu priču...';

  @override
  String get hikayeTaslagaAlindi => 'Priča napisana';

  @override
  String hataEmessage(Object e) {
    return 'Greška: $e.poruka';
  }

  @override
  String get motorBaslatilamadi => '(Motor nije uspio da se pokrene)';

  @override
  String get icgudumeGuvenirim => 'Verujem svom instinktu';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Otključajte sa $coinCost novčićem';
  }

  @override
  String get kahramaninZihninden => 'IZ UMA HEROJA';

  @override
  String get enCokOkunanlar => 'NAJČITANIJE';

  @override
  String get birKullanici => 'korisnik';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Da! Kao autor, možete dodati glasovne bilješke svojim poglavljima. Čitaoci mogu da slušaju glas autora dok čitaju poglavlje. Ova karakteristika jača vezu čitaoca i pisca.';

  @override
  String get fransizcaFrancais => '🇫🇷 francuski (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Greška učitavanja konfiguracije: $e';
  }

  @override
  String get populerYazarlar => 'Popularni autori';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Pišite novu fikciju, usmjeravajte poglavlja i povećajte svoju čitalačku publiku.';

  @override
  String yorumHatasiE(Object e) {
    return 'Greška u komentaru: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Strastvene ljubavi, nezaboravni susreti i intenzivne emocije';

  @override
  String get premiumOnly => 'Samo Premium';

  @override
  String get seniEnIyiTanimlayan =>
      'Koja karakteristika vas najbolje definira?';

  @override
  String get uyeliginizAktif => 'Vaše članstvo je aktivno';

  @override
  String get cografiKonum => 'GEOGRAFSKI POLOŽAJ';

  @override
  String get kararNoktasi => 'TAČKA ODLUKE';

  @override
  String get example1WeekEarly =>
      'Primjer: 1 sedmicu ranog pristupa poglavljima, prava na imenovanje likova...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Koristite lijevu tablu da započnete slanje poruka ili otvorite novi razgovor.';

  @override
  String get editorunVitrini => 'IZLOG UREDNIKA';

  @override
  String get paylastiginBirSeyiBegendi =>
      'svidjelo vam se nešto što ste podijelili';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Ne možete komunicirati s ovim korisnikom.';

  @override
  String get str0Coin => '] ?? 0 COIN';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count korisnika (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'pozvati upomoć';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Čarobna kraljevstva, zmajevi i legendarna putovanja';

  @override
  String get bolumBitirmeOrani => 'Stopa završetka odjeljenja';

  @override
  String get yetersiz => 'INSUFICIENT';

  @override
  String get alintiBegeni => 'Citat / Sviđa mi se';

  @override
  String get sonAktiviteler => 'NAJNOVIJE AKTIVNOSTI';

  @override
  String get codexOrijinal => 'CODEX ORIGINAL';

  @override
  String get ingiltere => 'england';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Povećajte svoj kredibilitet tako što ćete dobiti bedž verifikovanog autora.';

  @override
  String get gunlukOkuma => 'Daily Reading';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Šaljite zanimljiva obavještenja s emoji sličicama kako biste privukli korisnike u aplikaciju.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Dodajte anketu na kraju odjeljka gdje čitaoci mogu glasati.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Greška ekstrakcije teksta: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Greška izlaza: $e';
  }

  @override
  String get yasDagilimi => '🎂 DISTRIBUCIJA STAROSTI';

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
  String get henuzBirMesajlasmaGecmisi =>
      'Još uvijek nema historije slanja poruka.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'Greška FCM slušaoca: $e';
  }

  @override
  String get normalBolumUcreti => 'Normalna naknada za sekciju';

  @override
  String get hikayeAciklamasiHenuzEklenmemis => 'Opis priče još nije dodan.';

  @override
  String get sesNetlestirme => 'Pojašnjenje glasa';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Greška u odabiru naslovne slike: $e';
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
  String get seviyeAtladin => 'DOŠLI STE! 🎉';

  @override
  String get birGruptaHangiRolu => 'Kakvu ulogu igrate u grupi?';

  @override
  String get finansMagaza => 'FINANSIJE & PRODAVNICA';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Možete se prebacivati između noćnog i dnevnog režima pomoću prekidača za temu iz menija fioke u gornjem desnom meniju.';

  @override
  String get enCokTakipciliYazarlar => 'NAJPRAĆENIJI AUTORI';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.od(konteksta)!.paragraf $AppLocalizations! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Dao je svoj deo!';

  @override
  String get firtinaHerSeyiYok =>
      'Oluja je uništila sve. Vi ste sada novi vladar ovog ostrva...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Pročitajte ovu sjajnu interaktivnu priču u Codex aplikaciji: $storyTitle';
  }

  @override
  String get akisKayip => 'Protok i gubitak';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Greška pri preuzimanju trenda: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'Još nije dodana nijedna biografija.';

  @override
  String get coinprice => 'coinPrice';

  @override
  String get sonYildizGemisi => 'The Last Starship';

  @override
  String get iyiBirBaslikVe =>
      'Dobar naslov i sažetak privlače vašeg čitaoca 60% više. Pišite kratko i zanimljivo.';

  @override
  String get profileimg => 'profileImg';

  @override
  String get ozgurluk => 'sloboda';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Ako odete, vaša registracija će biti izbrisana. Jeste li sigurni?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Posebna premium značka se pojavljuje na vašem profilu i komentarima.';

  @override
  String get isvicre => 'Switzerland';

  @override
  String bolumDocid(Object doc) {
    return 'Odjeljak $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'NAJKOMENTAROVANIJE';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Prvi koraci života na crvenoj planeti.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Greška u kreiranju chata: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Još ne postoji detaljna hronika ili objašnjenje o ovom kraju.';

  @override
  String get yukle => 'Upload';

  @override
  String get efsaneOlarakHatirlananBir =>
      'Sa herojem koji se pamti kao legenda';

  @override
  String get hataOlustu1 => 'Došlo je do greške:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Možete početi od nule ili postaviti svoju priču u nekoliko sekundi koristeći naš gotov predložak.';

  @override
  String get girisYapKayitOl => 'Prijava / Registracija';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Poruka primljena u prvom planu: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Preimenuj sobu';

  @override
  String get onemliBilgilendirme => '⚠️ VAŽNE INFORMACIJE';

  @override
  String get isimsizDugum => 'Untitled Node';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ prije 30 mjeseci';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Sigurno ažurirajte lozinku svog računa.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Još uvijek nemate historiju čitanja.\\nPočnite čitati priču!';

  @override
  String bolumI11(Object i) {
    return 'Odjeljak $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'RIZIČNA TAČKA NAPUŠTANJA';

  @override
  String get gizliGucSessizceHallederim => 'Skrivena moć - radim tiho';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Kada ste otvorili oči, našli ste se na nepoznatom ostrvu. Pred vama su dva puta...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Dobrodošli, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Greška Google Login: $e';
  }

  @override
  String get cikVeSil => 'Zatvori i izbriši';

  @override
  String get codexIkiAnaHikaye =>
      'Codex nudi dva glavna formata priče:\\n\\n• Normalna priča: pisanje poglavlja u tradicionalnom stilu knjige.\\n• Priča u ćaskanju: pričanje priča u formatu za razmjenu poruka (dijalog u stilu WhatsApp).\\n\\nMožete dodavati, uređivati i objavljivati poglavlja u oba formata.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Codex Premium mjesečna pretplata pruža:\\n\\n• iskustvo bez oglasa\\n• 45 Codex novčića svakog mjeseca\\n• Ekskluzivnu premium značku na vašem profilu i komentarima\\n\\nPretplatom se upravlja putem Google Playa.';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X korisničko ime';

  @override
  String get bolumSayisi => 'Broj epizoda';

  @override
  String get kitaplikta => 'u biblioteci';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Navedite 2 različite odluke koje čitatelj može donijeti.';

  @override
  String get yazarOnaylariMaviTik => 'Odobrenje autora (plava kvačica)';

  @override
  String get yayinlananHikaye => 'OBJAVLJENA PRIČA';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Kliknite iznad da prikažete posebnu najavu korisnicima koji otvore aplikaciju.';

  @override
  String get yayinlaniyor => 'Objavljivanje...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price Novčić/mjesec';
  }

  @override
  String get farkliHesaplaGirisYap =>
      'Prijavite se/Odjavite se sa drugim nalogom';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Ova poruka će biti poslana svim korisnicima na platformi bez izuzetka. Koristite pažljivo.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Vrijeme ističe. Hoćemo li pronaći istinu?';

  @override
  String get yazarStudyosu1 => 'WRITER STUDIO';

  @override
  String get secki => 'IZBOR';

  @override
  String get danismanPlanYaparim => 'Konsultant — pravim planove';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Kada sam stajao na posljednjoj ivici svemira, više nije bilo na šta da se osvrnem. Samo šapat i blistavo sjećanje.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Greška pri otpremanju glasovne bilješke: $e';
  }

  @override
  String get herTurluSoruVe => 'Za sva pitanja i sugestije';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Lagana kiša i lofi ritam u sinhronizaciji sa čitačima u tihoj prostoriji';

  @override
  String get profilCodex1 => '- Profil - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Greška pri reprodukciji muzike: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Dodirnite ikonu komentara na dnu ekrana za čitanje da napišete komentar o poglavlju. Također možete odabrati pasus da ostavite umetnuti komentar direktno na taj određeni odjeljak.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Jučer $DateFormat.Hm().format(datum)';
  }

  @override
  String get gozDinlendirmeMaviIsik =>
      '👁 Naslon za oči (filter plavog svjetla)';

  @override
  String get podcastTarzi => 'podcast stil';

  @override
  String get tumHikayeler => 'Sve priče';

  @override
  String get baslangic => 'Počni';

  @override
  String get kararAnketiEkle => 'Dodaj anketu o odlukama';

  @override
  String get buttonInTheBottom =>
      'dugme u donjem meniju da kreirate novu priču. Dodajte naslov, naslovnu sliku, kategoriju, oznake i informacije o liku. Zatim birajte između';

  @override
  String get dileGoreBildirimGonder => 'POŠALJI OBAVJEŠTENJE PO JEZIKU';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Kliknite na priču na početnoj stranici ili u odjeljku Istraži. Na stranici sa detaljima priče';

  @override
  String get oGeceSokakLambalari2 =>
      'Ulična rasvjeta se te noći nikada nije ugasila. Ali mrak je bio oštriji nego ikad...';

  @override
  String get interaktif => 'interaktivno';

  @override
  String get codexYazari => 'Codex Author';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Greška pri čitanju prevlačenja (Provjerite pravila): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Pretplatom na ovog autora dobijate pristup ekskluzivnim epizodama, sadržajima iza scene i privilegijama autorske zajednice.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.prije sat vremena';
  }

  @override
  String get comez => 'početnik';

  @override
  String get introduceTuCorreoPara =>
      'Uvedite tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'Obavještenje po jeziku';

  @override
  String get topluAlimdaBolumUcreti =>
      'Naknada za odjeljak za masovnu kupovinu';

  @override
  String get fotograf => 'photo';

  @override
  String get donusumOrani => 'Stopa konverzije';

  @override
  String get kategoriSecin => 'Odaberite kategoriju';

  @override
  String get netGelirYazaraKalan => 'Neto prihod (ostatak do autora)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'U poglavljima sa audio naracijom otvara se vrhunski audio plejer. Nudi funkcije kao što su praćenje teksta u karaoke stilu, ekvilajzer, označavanje, kontrola brzine, tajmer za spavanje i preuzimanja.';

  @override
  String get geceOkumalari => 'Noćna čitanja';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'Ekskluzivna značka se pojavljuje na vašem profilu i komentarima.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'Ova priča je besplatna. Promijenite opcije cijena u postavkama da počnete zarađivati ​​novčiće.';

  @override
  String get kullaniciDuzeltildi => '] korisnik ispravio.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Ovde je sve mnogo drugačije nego što se čini...';

  @override
  String get genelBakis => 'PREGLED';

  @override
  String countKisi(int count) {
    return '$count ljudi';
  }

  @override
  String hataE1(Object e) {
    return 'Greška: $e';
  }

  @override
  String get secenekB => 'Opcija B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:rekao|pitao je|viknuo|šapnuo|rekao)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] KODEKSKI NOVAC';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins su virtuelna valuta u aplikaciji. Možete ih zaraditi:\\n\\n• Svakodnevnom prijavom\\n• Čitanjem priča\\n• Napuštanjem\\n• Zaradom značaka postignuća\\n• Visokim rangiranjem na Leaderboard\\n\\nTakođer možete kupiti novčiće iz Coin Store-a putem Google Playa.';

  @override
  String get yonetDuzenle => 'Upravljanje i uređivanje';

  @override
  String get sonSoruSeninHikyen =>
      'Posljednje pitanje: Kako bi vaša priča trebala završiti?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Možete započeti čitanje pritiskom na dugme. Možete promijeniti veličinu teksta, font, prored i temu čitanja (Svjetlo, Tamno, Sepia, Papir) na ekranu za čitanje.';

  @override
  String get tamamlandi1 => 'završeno';

  @override
  String get takipciler => 'sljedbenici';

  @override
  String get dugum => 'Čvor';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Pridružite nam se da napišete svoju priču, razgovarate sa zajednicom i još mnogo toga.';

  @override
  String get premiumEserinizBulunmuyor => 'Nemate premium posao';

  @override
  String get huzun => '#sadness';

  @override
  String get buyukSavaslarVeZaferler => 'Velike borbe i pobjede';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIJAGNOSTIČKA] ProfileCheckWrapper -> Vraćanje CompleteProfileScreen';

  @override
  String get takipEt => 'FOLLOW';

  @override
  String get noPremiumStoriesYet => 'Još nema premium priča';

  @override
  String get turkceTr => 'turski (TR)';

  @override
  String get islemler => 'Transakcije';

  @override
  String get dengeliOkuma => 'Uravnoteženo čitanje';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Sjene prošlosti nas prate...';

  @override
  String get ortKalmaSuresi => 'Avg. Dužina boravka';

  @override
  String get kufur1 => 'psovanje1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Odjeljak: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Pomozite ovom autoru da stvori bolje priče i stvori nove svjetove podržavajući ga! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Povežite svoju na objavljenu vašu priču.';

  @override
  String get aktifKullanicilarGorecek => 'Aktivan (Korisnici će vidjeti)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders čita u ovom odjeljku';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Otkrijte - Codex';
  }

  @override
  String get butonunaTiklayin => 'Kliknite na dugme.';

  @override
  String get sanaAnlatmamGerekenBuyuk => 'Imam veliku tajnu da vam kažem... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount ljudi trenutno čita ovu priču s vama';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Diskusije - Codex';
  }

  @override
  String get channelNameOnProfile => 'Naziv kanala na profilu';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Greška u početnoj poruci: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'SATI AKTIVNOG ČITANJA U DNEVU';

  @override
  String get profilimCodex => 'Moj profil - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Klikom na , možete vidjeti sve priče koje ste pročitali, posljednju epizodu koju ste stali i vrijeme čitanja.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIJAGNOSTIKA] ProfileCheckWrapper -> Vraćanje glavnog ekrana!';

  @override
  String get bunuOkuyanlarSunuDa => 'Ljudi koji ovo čitaju također čitaju ovo';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Ovdje upravljajte najavama koje se pojavljuju kada korisnici otvore aplikaciju ili web stranicu, njihovim trajanjem i stopom pregleda/klikova.';

  @override
  String get banaGercektenGuveniyorMusun => 'Da li mi stvarno veruješ?';

  @override
  String get yazaski => 'SummerLove';

  @override
  String get kagit1 => 'papir';

  @override
  String get chaptersWithAudioNarration =>
      'Poglavlja sa audio naracijom otvaraju vrhunski audio plejer koji sadrži praćenje teksta u stilu karaoka, ekvilajzer, obeležavanje, kontrolu brzine, tajmer za spavanje i opcije preuzimanja.';

  @override
  String get isimsizEser => 'Untitled Work';

  @override
  String get henuzHikayeBulunamadi => 'Još nisu pronađene priče';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Istraži - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Zvuk koji čujete kada zatvorite oči zapravo je tihi vrisak prošlosti.';

  @override
  String get kullaniciYok => 'Nema korisnika!';

  @override
  String get str1824Yas => '18 - 24 godine';

  @override
  String get yorumOrani => 'Comment Rate';

  @override
  String get isimsizKitap => 'Untitled Book';

  @override
  String get muzikJustaudioIleBaslatildi => 'Muzika je počela sa just_audio.';

  @override
  String get terkNoktasi => '🔴 Tačka napuštanja';

  @override
  String get italya => 'Italija';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Novčići';
  }

  @override
  String get sistemYapilandirma => 'SISTEM I KONFIGURACIJA';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.prije nekoliko minuta';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'Šta radiš u slobodno vrijeme?';

  @override
  String get ara => 'Traži...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.in sati prije sati';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Novčići';
  }

  @override
  String get acilisPopupDuyurulari => 'Otvaranje iskačućih najava';

  @override
  String get zorBirKararVermek =>
      'Morate donijeti tešku odluku. Šta god da radiš?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] se svidjelo nešto što ste podijelili.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin => 'Neka otvori tajna vrata u zamku';

  @override
  String get sistemMesaji => 'Sistemska poruka';

  @override
  String get codex => 'Codex ✨';

  @override
  String get hedefDil => 'Ciljni jezik';

  @override
  String get ozet => 'SAŽETAK';

  @override
  String get satislar => 'PRODAJA';

  @override
  String get odemeler => 'PLAĆANJA';

  @override
  String get magaza => 'STORE';

  @override
  String get belirtmekIstemiyorum => 'Radije ne reci';

  @override
  String get sohbetEt => 'Chat';

  @override
  String get begeni => 'Sviđa mi se';

  @override
  String get yeniYanit => 'New Reply';

  @override
  String get konumIzniReddedildi => 'Dozvola za lokaciju odbijena';

  @override
  String get harikaBirHikayeYaz => 'Napišite odličnu priču!';

  @override
  String get paylas => 'Dijeli';

  @override
  String get yolunSonuBelirsiz => 'Kraj puta je neizvestan...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Zarada, kupovina i odgovornosti';

  @override
  String get codexWrapped1 => 'Codex Wrapped';

  @override
  String get memberAddedSuccessfully => 'Član je uspješno dodan!';

  @override
  String get addMember => 'Dodaj člana';

  @override
  String get searchByUsername => 'Traži po korisničkom imenu...';

  @override
  String get shareChannel => 'Dijeli kanal';

  @override
  String get addMembers1 => 'Dodaj članove';

  @override
  String get editChannel1 => 'Uredi kanal';

  @override
  String get deleteChannel => 'Izbriši kanal';

  @override
  String get thisActionCannotBeUndone => 'Ova radnja se ne može poništiti';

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
  String get channelIdCopiedToClipboard =>
      'ID kanala je kopiran u međuspremnik';

  @override
  String get channelOwner => 'CHANNEL OWNER';

  @override
  String get roomManagement => 'ROOM MANAGEMENT';

  @override
  String get changePassword1 => 'Promijeni lozinku';

  @override
  String get detayPaneli => 'Detail Panel';

  @override
  String get dilLanguage => 'Jezik';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Sistem za popravke';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Napišite upečatljivu rečenicu ili citat kako biste privukli čitaoce.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Možete dodati kratki titl ili kontekst.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Otpremite prilagođenu pozadinu ili prilagodite gradijente boja.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'Dajte svojoj priči upečatljivo ime';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Vlasnik sam autorskih prava na ovu priču.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Ova priča sadrži sadržaj za odrasle.';

  @override
  String get codexOriginals1 => 'Codex Originals';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Najčitanije priče zajednice o kojima se raspravlja';

  @override
  String get enCokOkunan10Hikaye => 'Top 10 najčitanijih priča';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Magija, avantura, škola i impresivni svemiri';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Visoko ocijenjeni, skriveni dragulji koji čekaju da budu otkriveni';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Upravljajte sigurnošću svog naloga i korisničkim postavkama.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Zaradite od svojih radova, nadogradite svoj autorski status i pridružite se događajima.';

  @override
  String get toplulukEtkinlikler => 'Zajednica i događaji';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Pravila platforme, uslovi korišćenja i politike privatnosti.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Pristup sistemima za upravljanje, moderiranje, finansije i alate za prikazivanje.';

  @override
  String get kutuphane => 'Biblioteka';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'Napravite roman ili priču';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Ovaj kanal je za upozorenja u aplikaciji.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Šalje emoji obavještenja na osnovu jezika uređaja.';

  @override
  String get addPeopleToRoom => 'Dodajte osobe u sobu';

  @override
  String get searchMembers1 => 'Pretraži članove';

  @override
  String get noAccessibleMembersFound => 'Nisu pronađeni dostupni članovi.';

  @override
  String get roomName => 'Ime sobe';

  @override
  String get categoryName => 'Naziv kategorije';

  @override
  String get voiceRoomFree => 'Glasovna soba (besplatno)';

  @override
  String get imageUrlOptional => 'URL slike (opcionalno)';

  @override
  String get perdePitch => 'Pitch';

  @override
  String get syncStats => 'Sync Stats';

  @override
  String get shareToChannel => 'Podijelite na kanalu';

  @override
  String commentCountYorum(int count) {
    return '$count Komentari';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Priče • $stories Pratioci';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Kreirano uz Codex';
  }

  @override
  String priceCoinAy(String price) {
    return '$price Novčići/mjesec';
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
    return 'VELIČINA LOGO-a: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'DATUM: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Unesite oznaku i pritisnite Enter';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Unesite ime znaka i pritisnite Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Ekskluzivne serije koje možete čitati samo na Codexu';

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
    return 'Marker $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'Ja sam $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ Sistem popravljen: $result';
  }

  @override
  String get varsayilan => 'DEFAULT';

  @override
  String get ornBolum4tenDiyalog =>
      'Npr., nezaboravan dijalog iz 4. poglavlja...';

  @override
  String get profilFotografiSubtitle =>
      'Kružni avatar koji će se pojaviti u vašim pričama i komentarima.';

  @override
  String get kapakFotografiSubtitle =>
      'Široki vizuelni prikaz koji će se pojaviti na vrhu vašeg profila. Preporučeno: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName ti je poklonio poglavlje \"$senderName\"!';
  }

  @override
  String get birOkur => 'A Reader';

  @override
  String get codysStudyo => 'CODY\'S STUDIO';

  @override
  String get yeniCodysTeaserOlustur => 'Kreirajte novi Codyjev teaser';

  @override
  String get codysYayinla => 'Objavite Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Objavite Codyjev teaser na Explore';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Povezivanje priče (opcionalno)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Povežite svoj Codyjev teaser s jednom od svojih objavljenih priča.';

  @override
  String get alintiTeaserMetni => '2. Citat & Teaser Text';

  @override
  String get yazarNotuAciklama => '3. Napomena / opis autora (opciono)';

  @override
  String get gorselDegradeTasarimi => '4. Visual & Gradient Design';

  @override
  String get bagimsizCodys => 'Independent Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Nemate nijednu objavljenu priču. Cody\'s možete objaviti i nezavisno.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Morate se prijaviti da dijelite Cody\'s.';

  @override
  String get codysBasariylaYayinlandi => 'Cody je uspješno objavljen! 🎉';

  @override
  String get codysOlusturCodex => 'Napravite Cody\'s - Codex';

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
    return 'Pročitajte ovu nevjerovatnu interaktivnu priču u aplikaciji Codex: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Napišite kratak opis kako biste očarali čitaoce. Ovo je prezentacijski tekst za vašu priču...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Lozinka nije mogla biti kreirana: $error';
  }

  @override
  String get buradanBaslaUst => '1. POČNITE OVDJE';

  @override
  String get hikayeSonuUst => 'KRAJ PRIČE';

  @override
  String get kararNoktasiUst => 'TAČKA ODLUKE';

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
  String get orijinal => 'Original';

  @override
  String get isimsizHikaye => 'Untitled Story';

  @override
  String get azOnce => 'Upravo sada';

  @override
  String get begen => 'Sviđa mi se';

  @override
  String get yorum => 'Komentar';

  @override
  String get hediye => 'Poklon';

  @override
  String get geri => 'Nazad';

  @override
  String get yetiskin => 'Zreo';

  @override
  String get karakterler => 'likovi';

  @override
  String get evet => 'Da';

  @override
  String get hayir => 'br';

  @override
  String get genel => 'Generale';

  @override
  String get detaylar => 'Detalji';

  @override
  String get ayarlar => 'Postavke';

  @override
  String get yeniHikayeOlustur => 'Kreirajte novu priču';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Definirajte osnovne informacije svoje priče';

  @override
  String get anonim => 'Anonymous';

  @override
  String get bolumlerUpper => 'POGLAVLJE';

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
  String get begeniStat => 'Sviđa mi se';

  @override
  String get yorumStat => 'Komentari';

  @override
  String get kelimeStat => 'Riječi';

  @override
  String get okumaStat => 'Read Time';

  @override
  String get yayinTarihiLabel => 'Datum objave';

  @override
  String get durumLabel => 'Status';

  @override
  String get dilLabel => 'Jezik';

  @override
  String get telifLabel => 'Copyright';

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
  String get readsCountSuffix => 'Čita';

  @override
  String get likesCountSuffix => 'Sviđa mi se';

  @override
  String get collectionNightReadsTitle => 'Night Reads';

  @override
  String get collectionNightReadsSubtitle =>
      'Imerzivne priče o misterijama i trilerima prije spavanja';

  @override
  String get collectionEpicWorldsTitle => 'Epic Worlds';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Čarobna kraljevstva, zmajevi i legendarna putovanja';

  @override
  String get collectionHeartbeatTitle => 'Otkucaj srca';

  @override
  String get collectionHeartbeatSubtitle =>
      'Strastvene romanse, nezaboravni susreti i intenzivne emocije';

  @override
  String get tagTrailers => '🎬 Trailers';

  @override
  String get tagAudio => '🎙️ Audio';

  @override
  String get tagNewDiscoveries => '✨ Nova otkrića';

  @override
  String get startCodysFeed => 'Start Cody\'s Feed';

  @override
  String get firstChapter => 'Chapter 1';

  @override
  String get untitledBook => 'Untitled Book';

  @override
  String get tagGlobal => 'Global';

  @override
  String get enYeni => 'Najnovije';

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
      'DOBRO DOŠLI U CODEX - BUDUĆNOST DIGITALNOG PRIČANJA\n\n1. KO SMO\nCodex je interaktivna platforma za čitanje priča i kreativno pisanje nove generacije dizajnirana za čitatelje i autore širom svijeta. Kombiniramo impresivan vizualni dizajn, mehaniku izbora naracije zasnovanu na granama, diskusije u zajednici i monetizaciju kreatora u besprijekorno iskustvo na više platformi dostupno na webu, iOS-u i Androidu.\n\n2. INTERAKTIVNO ISKUSTVO ČITANJA\n- Odabir čitatelja: Oblikujte priču na ključnim mjestima spajanja i istražite alternativne završetke.\n- Cody Short Quotes: Otkrijte zadivljujuće trenutke priče, citate i teasere napravljene pomoću prilagođenih gradijent kartica.\n- Audio i naracija: Slušajte priče uz bogat zvuk naracije i impresivnu reprodukciju zvučnog zapisa.\n- Diskusije uživo i komentari na liniji: Povežite se s kolegama čitaocima direktno unutar paragrafa poglavlja.\n\n3. ZA PISCE I KREATORE\n- Unovčavanje kreatora: Zaradite prihod od svojih priča kroz premium zaključavanje poglavlja, napojnice čitaocima i ekskluzivne pretplate autora.\n- Creator Studio: Nacrtajte priče, upravljajte listovima likova, postavite čvorove grana, pratite analitiku i prilagodite cijene otključavanja poglavlja.\n- Bedž provjerenog autora: Izgradite reputaciju, steknite vidljivost na trendovskim bilbordima i povucite zaradu direktno na svoj bankovni račun.\n\n4. GLOBALNA DOSTUPNOST\nCodex je lokaliziran na 60 globalnih jezika s trenutnim prijevodom i responzivnim web dizajnom, osnažujući pripovjedače i čitatelje na svim kontinentima.\n\nMisija: Osnažiti svaki glas da ispriča svoju priču i pružiti čitateljima bezgranične impresivne svjetove.';

  @override
  String get communityRulesTitle => 'Smjernice zajednice i pravila o sadržaju';

  @override
  String get communityRulesContent =>
      'CODEX SMJERNICE ZAJEDNICE I POLITIKE SADRŽAJA\nPosljednje ažurirano: 2026\n\n1. POŠTOVANJE I SIGURNOST\nCodex je zajednica dobrodošlice za kreativno izražavanje. Održavamo nultu toleranciju za:\n- Uznemiravanje, maltretiranje, prijetnje ili govor mržnje usmjeren na rasu, etničku pripadnost, vjeru, invaliditet, spol ili seksualnu orijentaciju.\n- Doxxing, dijeljenje privatnih ličnih podataka ili lažno predstavljanje drugih pojedinaca ili kreatora.\n\n2. INTELEKTUALNO SVOJSTVO I ORIGINALNO DJELO\n- Zadržavate 100% svojih prava intelektualne svojine na originalne priče objavljene na Codexu.\n- Plagijat, kopiranje, prevođenje bez izričitog dopuštenja ili postavljanje djela zaštićenih autorskim pravima je strogo zabranjeno.\n- Ponovljeno kršenje autorskih prava rezultira trajnom suspenzijom naloga i uklanjanjem sadržaja.\n\n3. ZRELI I OSJETLJIV SADRŽAJ\n- Priče koje sadrže zrele teme (nasilje, eksplicitne romanse, psihološki trileri) moraju biti propisno označene oznakom 18+ Mature po objavljivanju.\n- Neoznačeni eksplicitan sadržaj ili sadržaj koji uključuje nanošenje štete maloljetnicima bit će odmah trajno izbrisan.\n\n4. POŠTENA KORIŠĆENJE I PONAŠANJE U ZAJEDNICI\n- Nemojte slati neželjene poruke u odjeljke komentara, forume za diskusiju ili liste za čitanje s promotivnim vezama ili nebitnim sadržajem.\n- Strogo je zabranjena manipulacija očitavanjem metrike, umjetno povećanje glasanja ili botiranje računa.';

  @override
  String get contactUsTitle => 'Kontakt i centar za pomoć';

  @override
  String get contactUsContent =>
      'TREBATE POMOĆ ILI IMATE PITANJA? MI SMO TU ZA VAS\n\n1. ZVANIČNA PODRŠKA\nZa tehničku pomoć, upite o računu, pitanja o plaćanju/novčaniku ili općenite povratne informacije:\n- Email: hello@codexstories.com\n- Uobičajeno vrijeme odgovora: u roku od 24-48 radnih sati.\n\n2. PODRŠKA AUTORU I VERIFIKACIJI\nAko ste pisac koji se prijavljuje za status verifikovane značke, partnerstvo za prihod od pretplate ili upite o ugovoru:\n- Prefiks za temu: [Podrška za autora] ili [Zahtjev za verifikaciju]\n- Pošaljite na: hello@codexstories.com\n\n3. OBAVEŠTENJE O UKIDANJU SA AUTORSKOM PRAVU I DMCA\nAko smatrate da sadržaj na Codexu krši vaša autorska prava, navedite:\n- Identifikacija djela zaštićenog autorskim pravima.\n- URL/link materijala koji krši autorska prava.\n- Dokaz o vlasništvu i kontakt informacije.\n- Pošaljite na: hello@codexstories.com sa predmetom [DMCA obavještenje].\n\n4. DRUŠTVENA I ZAJEDNICA\nPratite naše zvanične kanale za ažuriranja platforme, takmičenja u pisanju i izazove čitanja.';

  @override
  String get legalDisclosureFullContent =>
      'PRAVNE INFORMACIJE, POLITIKA MONETIZACIJE I ODRICANJE ODGOVORNOSTI\nPosljednje ažurirano: 2026\n\n1. EKONOMIJA DIGITALNIH KOVANICA\n- Kovanice kupljene u Codex-u su virtuelna roba u aplikaciji koja se koristi isključivo za otključavanje premium poglavlja, autore savjeta i pristup ekskluzivnom sadržaju.\n- Virtuelni novčići nemaju gotovinski ekvivalent i ne mogu se vratiti ili prenijeti izvan platforme.\n\n2. ZARADA I POVLAČENJA PISACA\n- Provjereni pisci koji zarađuju novčiće kroz zaključana poglavlja, pretplatničke propusnice i savjete mogu zatražiti fiat isplate putem Writer Wallet-a.\n- Zahtjevi za isplatu podliježu minimalnim pragovima povlačenja, standardnoj verifikaciji obrade i regionalnim poreskim propisima.\n\n3. NAKNADA ZA PLATFORMU I OPERATIVNI TROŠKOVI\n- Codex zadržava standardnu naknadu za platformu koja pokriva serversku infrastrukturu, skladištenje podataka u oblaku, provizije procesora plaćanja i kontinuirano održavanje funkcija.\n\n4. ODRICANJE ODGOVORNOSTI\n- Sve priče, komentari i diskusije koje kreiraju korisnici predstavljaju isključivo stavove njihovih autora.\n- Codex ne garantuje da će usluga biti neprekidna ili bez grešaka, ali teži maksimalnoj pouzdanosti i integritetu podataka.';

  @override
  String get webGuestBannerText =>
      'Molimo prijavite se da čitate priče i poglavlja na Codexu.';

  @override
  String get storyPricingSettings => 'Postavke cijena priče';

  @override
  String get manageStory => 'Upravljaj';

  @override
  String get notificationsSeoDesc =>
      'Codex centar za obavijesti i povratne informacije.';

  @override
  String get notificationsSubtitle =>
      'Aktivnost na vašim pričama, interakcijama čitanja i najavama zajednice';

  @override
  String get markAllReadSuccess =>
      'Sva obavještenja su označena kao pročitana.';

  @override
  String get supportAndFeedback => 'Podrška i povratne informacije';

  @override
  String get noNotificationsYet => 'Još nema obavještenja.';

  @override
  String get contactCodexTeam => 'Kontaktirajte Codex tim';

  @override
  String get contactCodexTeamDesc =>
      'Podijelite s nama svoje povratne informacije, ideje o funkcijama ili tehničke probleme.';

  @override
  String get feedbackSentSuccess =>
      'Vaše povratne informacije su uspješno poslane. Hvala vam!';

  @override
  String get loginToViewNotifications =>
      'Prijavite se da vidite svoja obavještenja';

  @override
  String get leaderboardSeoDesc =>
      'Codex Leaderboard: Najbolji pisci, radovi u trendu i najaktivniji čitaoci.';

  @override
  String get leaderboardSubtitle =>
      'Vrhunski pisci, radovi u trendu i najaktivniji čitaoci Codexa';

  @override
  String get metricReads => 'Čita';

  @override
  String get liste => 'Lista';

  @override
  String get alinti => 'Citat';

  @override
  String get kategorilerVeKanallar => 'Kategorije i kanali';

  @override
  String get tartismaBaslatAciklama =>
      'Podijelite svoja razmišljanja sa zajednicom, postavljajte pitanja ili raspravljajte o teorijama.';

  @override
  String get reklamKoduHtmlScript =>
      'Oglasni kod (HTML / Skripta / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'brzo objaviti';

  @override
  String get gundemdekiKonular => 'Trending Topics';

  @override
  String get ilkTartismayiSenBaslat =>
      'Ovdje još nije otvorena nijedna tema. Budite prvi koji će započeti raspravu!';

  @override
  String get etiketEkleHint => 'Dodajte oznake (npr. #fantazija, #likovi)...';

  @override
  String get tartismaIcerigi => 'Sadržaj diskusije';

  @override
  String get hikayeBagla => 'Priložite priču';

  @override
  String get reklamKoduHint =>
      'Zalijepite svoj <script>...</script> ili <ins class=\'adsbygoogle\'>...</ins> kod ovdje';

  @override
  String get inceleDetay => 'Istražite';

  @override
  String get sohbetlerdeAra => 'Traži u chatovima...';

  @override
  String get bannerBaslik => 'Banner Title';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Omogućuje postavljanje nativnih i skriptnih oglasa na cijeloj web stranici.';

  @override
  String get saatOnce => 'prije sati';

  @override
  String get lutfenBirBaslikGirin => 'Unesite naslov';

  @override
  String get sponsorlu => 'Sponzorisano';

  @override
  String get sponsorluIcerik => 'Sponzorisani sadržaj';

  @override
  String get gorsel => 'Slika';

  @override
  String get kanallardaAra => 'Traži po kanalima...';

  @override
  String get sen => 'Vi';

  @override
  String get tartismaBasariylaOlusturuldu => 'Diskusija uspješno objavljena!';

  @override
  String get oku => 'Čitaj';

  @override
  String get tartismaIcerikHint => 'Šta mislite? Detalje pišite ovdje...';

  @override
  String get hikayeSec => 'Odaberite priču';

  @override
  String get tartismaBasligiHint =>
      'Napišite uvjerljiv naslov koji rezimira glavnu temu...';

  @override
  String get sponsorluIcerikAciklama =>
      'Određene preporuke i najave izdavača za našu zajednicu.';

  @override
  String get baglantiPanoyaKopyalandi => 'Link je kopiran u međuspremnik!';

  @override
  String get haftaninYazarlari => 'Pisci nedelje';

  @override
  String get egik => 'Kurziv';

  @override
  String get birHataOlustu => 'Došlo je do greške';

  @override
  String get teoriVeInceleme => 'Theory & Review';

  @override
  String get yenile => 'Osvježi';

  @override
  String get gorselEkle => 'Dodaj sliku';

  @override
  String get ayarlarBasariylaKaydedildi => 'Postavke su uspješno sačuvane!';

  @override
  String get lutfenBirIcerikGirin => 'Molimo unesite sadržaj diskusije';

  @override
  String get yazarlarYukleniyor => 'Učitavanje pisaca...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Prilagođene postavke sponzora/promotivnog banera';

  @override
  String get sonucBulunamadi => 'Nema pronađenih rezultata';

  @override
  String get ornekBannerAciklama =>
      'npr.: Otkrijte našu novu fantastičnu seriju sada!';

  @override
  String get yeniBirTartismaBaslat => 'Započnite novu diskusiju';

  @override
  String get iptal => 'Otkaži';

  @override
  String get dakikaOnce => 'prije nekoliko minuta';

  @override
  String get mesajlar => 'Poruke';

  @override
  String get toplulukKurallariKisa =>
      'Koristite jezik poštovanja, upozoravajte na spoilere i poštujte autorska prava.';

  @override
  String get ornekBannerBaslik => 'npr.: Istaknuta knjiga sedmice';

  @override
  String get birKanalSecin => 'Odaberite kanal';

  @override
  String get reklamAyarlariniKaydet => 'Sačuvaj postavke oglasa';

  @override
  String get bannerHedefBaglanti => 'Ciljna veza banera (URL)';

  @override
  String get kanallar => 'Kanali';

  @override
  String get reklamlariEtkinlestir => 'Omogući oglase';

  @override
  String get tartismaBasligi => 'Naslov diskusije';

  @override
  String get kalin => 'Bold';

  @override
  String get hikayeAraHint => 'Pretraži naslov priče ili autora...';

  @override
  String get bagliHikaye => 'Priložena priča';

  @override
  String get yeniBirSohbetBaslatin =>
      'Pretražite ili koristite dugme za novu poruku da započnete ćaskanje sa čitaocem ili piscem.';

  @override
  String get tartismayiYayinla => 'Objavite diskusiju';

  @override
  String get profil => 'Profil';

  @override
  String get yazarlikTavsiyesi => 'Writing Advice';

  @override
  String get kod => 'Kod';

  @override
  String get reklamYonetimi => 'Upravljanje oglasima';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Podijelite svoja razmišljanja, teorije ili pitanja sa zajednicom...';

  @override
  String get reklamYonetimiAciklama =>
      'Konfigurirajte oglasne i sponzorske prostore na cijeloj web stranici.';

  @override
  String get toplulukKurallari => 'Smjernice zajednice';

  @override
  String get hikayeHakkinda => 'About Story';

  @override
  String get bannerAciklama => 'Opis banera';

  @override
  String get bannerGorselUrl => 'URL slike banera';

  @override
  String get direktMesajlar => 'Direktne poruke';

  @override
  String get kesfet => 'Istražite';

  @override
  String get birSohbetSecin => 'Odaberite chat';

  @override
  String get pulseSixtyLanguagesLiterature => 'Književnost na 60 jezika';

  @override
  String get pulseAudioStoriesAndNarration => 'Audio priče i naracija';

  @override
  String get pulseInteractiveAndCoAuthored => 'Interaktivno i višeautorsko';

  @override
  String get pulseWriterAndReaderClubs => 'Klubovi pisaca i čitalaca';

  @override
  String get appleSignInAdminTitle => 'Prijava s Appleom';

  @override
  String get appleSignInAdminSubtitle =>
      'Prikažite ili sakrijte opciju Prijavi se s Appleom za web i mobilne korisnike.';

  @override
  String get secureAuthNote =>
      'Sigurna i šifrovana prijava • Vaša privatnost je zaštićena';

  @override
  String get kitapKulubu => 'Klub knjige';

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
  String get tartisma => 'Diskusija';

  @override
  String get tumAkis => 'Svi feedovi';

  @override
  String get populerVeTrend => 'Popularno i u trendu';

  @override
  String get benimBasliklarim => 'Moje teme';

  @override
  String get okur => 'Čitalac';

  @override
  String get anladim => 'RAZUMIJEM';

  @override
  String get baglantiyiKopyala => 'Kopiraj link';

  @override
  String get tartisBaglantiKopyalandi =>
      'Link diskusije kopiran u međuspremnik!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Jeste li sigurni da želite obrisati ovaj komentar?';

  @override
  String get yorumuSil => 'Obriši komentar';

  @override
  String get userProfileNotFoundDesc =>
      'Korisnički profil koji tražite ne postoji ili je obrisan.';

  @override
  String get accountDeleted => 'Račun obrisan';

  @override
  String get accountDeletedDesc =>
      'Ovaj korisnik je obrisao svoj račun ili račun više nije aktivan.';

  @override
  String get yazaraAboneOl => 'Pretplatite se na autora';

  @override
  String get jetonPaketleri => 'Paketi novčića';

  @override
  String get codyBaglantisiKopyalandi => 'Cody\'s link kopiran u međuspremnik!';

  @override
  String get seckinIcerik => 'Premium sadržaj';

  @override
  String get yazarProfilineGit => 'IDI NA PROFIL';

  @override
  String get kayitliKitaplar => 'Sačuvane priče';

  @override
  String get kutuphanemdeAraHint => 'Pretraži u biblioteci (naslov, autor)...';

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
      'Postavite cijene za poglavlja i grupno otključavanje';

  @override
  String get yetersizBakiyeHata =>
      'Nedovoljno sredstava ili je došlo do greške.';

  @override
  String get readAction => 'Čitaj';

  @override
  String get inceleAction => 'Pregledaj';

  @override
  String get yeniListeOlustur => 'Kreiraj novu listu';

  @override
  String get koleksiyonOlusturuldu => 'Kolekcija je kreirana!';

  @override
  String get listeyiSil => 'Obriši listu';

  @override
  String get listeSilindi => 'Lista je obrisana.';

  @override
  String get inLibrary => 'U biblioteci';

  @override
  String get addToLibrary => 'Dodaj u biblioteku';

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
      'Čitaoci mogu glasati o izborima u priči na kraju poglavlja.';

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
