// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get appName => 'Codex';

  @override
  String get codyTitle => 'Codyho';

  @override
  String get codySubtitle => 'Najděte nové příběhy přejetím prstem';

  @override
  String get publish => 'Publikovat';

  @override
  String get selectStoryOptional => '1. Vyberte Příběh (volitelné)';

  @override
  String get noStoryNeeded => 'Svůj příspěvek nemusíte spojovat s příběhem.';

  @override
  String get independentPost => 'Nezávislý příspěvek';

  @override
  String get selectColor => 'Vyberte Barva';

  @override
  String get sendMessage => 'Odeslat jako zprávu';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nObjevil jsem tohoto skvělého Codyho v aplikaci Codex! ✨\nStáhnout nyní: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Vytvořte Codyho';

  @override
  String get livePreview => 'ŽIVÝ NÁHLED';

  @override
  String get quoteHint => 'Sem napište zajímavý citát...';

  @override
  String get gradientPresets => 'Předvolby přechodu';

  @override
  String get codySuccess => 'Cody úspěšně přidán! 🎉';

  @override
  String get codyEmpty => 'Zatím žádný Codys.';

  @override
  String get saved => 'Uloženo';

  @override
  String get savedTeasersSubtitle => 'Vaše uložené příspěvky';

  @override
  String get noSavedTeasers => 'Zatím jste neuložili žádné příspěvky.';

  @override
  String get readingList => 'SEZNAM ČTENÍ';

  @override
  String get premiumMembership => 'Prémiové členství';

  @override
  String get premiumBenefit => 'Neomezené čtení a psaní';

  @override
  String get readingHistory => 'Čtení historie';

  @override
  String get coinStore => 'Obchod s mincemi';

  @override
  String get dayMode => 'Denní režim';

  @override
  String get nightMode => 'Noční režim';

  @override
  String get helpSupport => 'Nápověda a podpora';

  @override
  String get shareApp => 'Sdílet aplikaci';

  @override
  String get viewProfile => 'Zobrazit profil';

  @override
  String get shareAppText =>
      'Codex – platforma pro čtení a psaní příběhů\n\nObjevte tisíce příběhů, napište svůj vlastní!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Objevte';

  @override
  String get noDiscoverContent => 'Zatím žádný obsah k objevování.';

  @override
  String sharedTeaser(String title) {
    return 'Sdílel Cody: $title';
  }

  @override
  String sentTo(String name) {
    return 'Odesláno na $name';
  }

  @override
  String get sendToFriend => 'Odeslat příteli';

  @override
  String get searchFriend => 'Hledat přátele...';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Zrušit';

  @override
  String get delete => 'Smazat';

  @override
  String error(String errorMessage) {
    return 'Chyba: $errorMessage';
  }

  @override
  String get loading => 'Načítání...';

  @override
  String get trendingStories => 'Trendy příběhy 🔥';

  @override
  String get bestOfWeek => 'To nejlepší z týdne';

  @override
  String get bestOfWeekDesc => 'Nejčtenější tento týden';

  @override
  String get hiddenGems => 'Skryté drahokamy';

  @override
  String get hiddenGemsDesc => 'Čekání na objevení';

  @override
  String get shortAndSweet => 'Krátké a sladké';

  @override
  String get shortAndSweetDesc => 'Příběhy, které zvládnete na jedno posezení';

  @override
  String get featuredCollections => 'Vybrané sbírky';

  @override
  String get freshAuthors => 'ČERSTVÍ AUTOŘI 🌟';

  @override
  String get waitingToBeDiscovered => 'ČEKÁ NA OBJEVENÍ 💎';

  @override
  String get whatsYourMood => 'Jakou máš náladu?';

  @override
  String get moodSad => 'Smutný';

  @override
  String get moodExciting => 'Vzrušující';

  @override
  String get moodRomantic => 'Romantické';

  @override
  String get moodScary => 'Děsivé';

  @override
  String get moodRelaxing => 'Relaxační';

  @override
  String get moodMysterious => 'Tajemný';

  @override
  String get moodFunny => 'Legrační';

  @override
  String get processing => 'Zpracovává se...';

  @override
  String get save => 'Uložit';

  @override
  String get update => 'Aktualizovat';

  @override
  String get add => 'Přidat';

  @override
  String get close => 'Zavřít';

  @override
  String get send => 'Odeslat';

  @override
  String get share => 'Sdílejte';

  @override
  String get message => 'Zpráva';

  @override
  String get linkCopied => 'Odkaz zkopírován do schránky';

  @override
  String get edit => 'Upravit';

  @override
  String get remove => 'Odebrat';

  @override
  String get unknown => 'Neznámý';

  @override
  String get status => 'Stav';

  @override
  String get reject => 'Odmítnout';

  @override
  String get pay => 'Zaplať';

  @override
  String get price => 'Cena';

  @override
  String get yes => 'Ano';

  @override
  String get no => 'ne';

  @override
  String get all => 'všechny';

  @override
  String loginFailed(String error) {
    return 'Přihlášení se nezdařilo: $error';
  }

  @override
  String generalError(String message) {
    return 'Obecná chyba: $message';
  }

  @override
  String get googleUser => 'Uživatel Google';

  @override
  String get defaultBioReader => 'Ahoj, jsem nový čtenář!';

  @override
  String get defaultBioWriter => 'Ahoj, jsem nový spisovatel!';

  @override
  String get fillAllFields => 'Vyplňte prosím všechna pole.';

  @override
  String get ageRestrictionError =>
      'Abyste mohli používat tuto aplikaci, musíte být starší 13 let.';

  @override
  String get unknownError => 'Došlo k chybě, zkuste to prosím znovu.';

  @override
  String get login => 'Přihlášení';

  @override
  String get signup => 'Zaregistrujte se';

  @override
  String get email => 'Email';

  @override
  String get invalidEmail => 'Zadali jste neplatnou e-mailovou adresu.';

  @override
  String get username => 'Uživatelské jméno';

  @override
  String get usernameHint => 'Příklad: knihomol';

  @override
  String get usernameLengthError => 'Minimálně 4 znaky.';

  @override
  String get usernameSpaceError => 'Nesmí obsahovat mezery.';

  @override
  String get password => 'Heslo';

  @override
  String get passwordLengthError => 'Minimálně 6 znaků.';

  @override
  String get gender => 'Pohlaví';

  @override
  String get female => 'Žena';

  @override
  String get male => 'Mužské';

  @override
  String get preferNotToSay => 'Raději neříkat';

  @override
  String get birthDate => 'Datum narození';

  @override
  String get select => 'Vyberte';

  @override
  String get or => 'nebo';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Nemáte účet? Zaregistrujte se';

  @override
  String get haveAccountLogin => 'Už máte účet? Přihlášení';

  @override
  String get oneLastStep => 'Poslední krok! 🎉';

  @override
  String get completeInfoToContinue =>
      'Chcete-li pokračovat, vyplňte své údaje.';

  @override
  String get chooseUsername => 'Vyberte Uživatelské jméno';

  @override
  String get completeRegistration => 'Dokončete registraci';

  @override
  String get loginNeededTitle => 'Je vyžadováno přihlášení';

  @override
  String get loginNeededSubtitle =>
      'Pro provedení této akce se musíte přihlásit.';

  @override
  String get signInWithGoogle => 'Přihlaste se pomocí Google';

  @override
  String get signInWithApple => 'Přihlaste se pomocí Apple';

  @override
  String get otherLoginOptions => 'Další možnosti přihlášení';

  @override
  String get writerPortal => 'PORTÁL SPISOVATELŮ';

  @override
  String get continuingStories => 'PROBÍHÁ';

  @override
  String get completedStories => 'DOKONČENO';

  @override
  String get saving => 'ULOŽENÍ...';

  @override
  String get storyPublished => 'PŘÍBĚH ZVEŘEJNĚN!';

  @override
  String get draftCreated => 'NÁVRH VYTVOŘEN!';

  @override
  String get writeNewStory => 'NAPIŠTE NOVÝ PŘÍBĚH';

  @override
  String get noCompletedStories => 'Zatím nemáte žádné dokončené příběhy.';

  @override
  String get noStoriesYet => 'Zatím nemáte žádné příběhy.';

  @override
  String get untitled => 'BEZ NÁZVU';

  @override
  String get draft => 'NÁVRH';

  @override
  String get createNewStory => 'VYTVOŘTE NOVÝ PŘÍBĚH';

  @override
  String get create => 'VYTVOŘIT';

  @override
  String get selectCover => 'VYBERTE KRYT';

  @override
  String get storyTitleLabel => 'NÁZEV PŘÍBĚHU';

  @override
  String get categoriesLabel => 'KATEGORIE (VYBERTE POUZE 1)';

  @override
  String get selectCategory => 'VYBERTE KATEGORII';

  @override
  String get selectCategorySingle => 'VYBERTE KATEGORII (POUZE 1)';

  @override
  String get heroes => 'HRDINOVÉ';

  @override
  String get addCharacterName => 'PŘIDAT JMÉNO POSTAVY';

  @override
  String get targetAudience => 'CÍLOVÉ PUBLIKUM';

  @override
  String get adultLabel => 'DOSPĚLÍ (18+)';

  @override
  String get descriptionIntro => 'POPIS / ÚVOD';

  @override
  String get writeIntroWithAI => 'Napište úvod s AI';

  @override
  String get summaryHint =>
      'Napište úvod nebo shrnutí, které čtenáře zaujme...';

  @override
  String get addTagHint => 'Přidat značku (stiskněte Enter)';

  @override
  String get copyrights => 'AUTORSKÁ PRÁVA';

  @override
  String get copyrightType => 'TYP AUTORSKÉHO PRÁVA';

  @override
  String get allRightsReserved => 'Všechna práva vyhrazena';

  @override
  String get allRightsReservedDesc =>
      'Autor vlastní veškerá práva k tomuto dílu. Žádná jeho část nesmí být reprodukována bez povolení.';

  @override
  String get publicDomain => 'Public Domain';

  @override
  String get publicDomainDesc =>
      'Toto dílo nepodléhá omezením autorských práv. Kdokoli jej může používat, upravovat a distribuovat.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (uvedení zdroje)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Ostatní mohou toto dílo sdílet a upravovat, pokud uvedou autora.';

  @override
  String get creativeCommonsNonCommercial => 'Creative Commons (nekomerční)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Ostatní mohou sdílet a upravovat toto dílo pouze pro nekomerční účely, s kreditem.';

  @override
  String get copyrightAccept =>
      'Přečetl jsem si autorská práva a souhlasím s tím, že můj příběh je originální.';

  @override
  String get aiRequirementWarning =>
      'Zadejte název, kategorii a alespoň jednu postavu pro AI.';

  @override
  String get aiGenerating => 'AI píše úvod příběhu... 🤖';

  @override
  String get introCreated => 'Úvod vytvořen! ✨';

  @override
  String get aiNoResponse => 'AI nedokázala odpovědět.';

  @override
  String get draftManagement => 'ŘÍZENÍ NÁVRHU';

  @override
  String get published => 'ZVEŘEJNĚNO';

  @override
  String get completed => 'DOKONČENO';

  @override
  String get storyCompletedMsg =>
      'Příběh bude označen jako DOKONČENÝ.\nTo ukazuje, že příběh je dokončen a žádné nové kapitoly nepřijdou.\n\nPříběh se přesune na kartu \'Dokončeno\'.';

  @override
  String get storyContinuingMsg =>
      'Příběh bude označen jako PROBÍHAJÍCÍ a přesunut na kartu „Probíhající“.';

  @override
  String get completeStoryQuestion => 'Kompletní příběh?';

  @override
  String get continueStoryQuestion => 'Pokračovat v příběhu?';

  @override
  String get storyCompletedSuccess => 'Příběh dokončen! 🎉';

  @override
  String get storyReactivated => 'Příběh byl znovu aktivován.';

  @override
  String get editStoryDetails => 'Upravit podrobnosti příběhu';

  @override
  String get isStoryPaidQuestion => 'Bude tento příběh zaplacen?';

  @override
  String get publishing => 'Publikování...';

  @override
  String get storyPublishedSuccess => 'Příběh zveřejněn!';

  @override
  String get chapterUpdated => 'Kapitola aktualizována!';

  @override
  String get chapterAdded => 'Kapitola přidána';

  @override
  String get wordCountBonus => '🌟 Více než 1000 slov! Získané body.';

  @override
  String get chapterDeleted => 'Kapitola smazána.';

  @override
  String get deleteStoryQuestion => 'ODSTRANIT PŘÍBĚH?';

  @override
  String get deleteStoryWarning =>
      'Tuto akci nelze vrátit zpět.\n\n- Příběh bude smazán z databáze.\n- Všechny kapitoly budou smazány.\n- Bude odstraněn ze čtenářských knihoven.\n\njsi si jistý?';

  @override
  String get yesDelete => 'Ano, smazat';

  @override
  String get generalStats => 'VŠEOBECNÉ STATISTIKY';

  @override
  String get totalWords => 'CELKEM SLOV';

  @override
  String get totalComments => 'CELKOVÉ KOMENTÁŘE';

  @override
  String get totalLikes => 'CELKOVÝ POČET LÍBÍ SE';

  @override
  String get readDuration => 'DOBA ČTENÍ';

  @override
  String get chapterInteractionAnalysis => 'KAPITOLA INTERAKČNÍ ANALÝZA';

  @override
  String get mostRatedChapter => 'NEJLEPŠÍ HODNOCENÁ KAPITOLA';

  @override
  String get mostCommentedChapter => 'NEJKOMENTOVANĚJŠÍ KAPITOLA';

  @override
  String get scopeAnalysis => 'ANALÝZA ROZSAHU';

  @override
  String get longestChapter => 'NEJDELŠÍ KAPITOLA';

  @override
  String get shortestChapter => 'NEJKRATŠÍ KAPITOLA';

  @override
  String get noData => 'Žádná data';

  @override
  String get noChaptersAdded => 'JEŠTĚ NEPŘIDANÉ ŽÁDNÉ KAPITOLY.';

  @override
  String get scheduled => 'PLÁNOVANÉ';

  @override
  String get publishToAddChapters =>
      'NEJDŘÍVE ZVEŘEJNĚTE PŘÍBĚH A PŘIDEJTE KAPITOLY.';

  @override
  String get writeNewChapter => 'NAPIŠTE NOVOU KAPITOLU';

  @override
  String get untitledChapter => 'Kapitola bez názvu';

  @override
  String get editorLoadError => 'Chyba při načítání editoru';

  @override
  String get chapterUpper => 'KAPITOLA';

  @override
  String get aiWriterAssistant => '✨ Asistent AI Writer';

  @override
  String get continueStory => 'Pokračovat v příběhu';

  @override
  String get aiContinueDesc => 'Analyzuje předchozí kapitoly a pokračuje.';

  @override
  String get createDraftScene => 'Vytvořit koncept / scénu';

  @override
  String get aiDraftDesc => 'Zadejte téma a postavy, vygenerujte scénu.';

  @override
  String get fixGrammar => 'Opravit gramatiku a tok';

  @override
  String get aiFixDesc => 'Upraví aktuální text.';

  @override
  String get sceneCreator => 'Scene Creator';

  @override
  String get sceneTopic => 'Téma / Událost scény';

  @override
  String get sceneTopicHint => 'Příklad: Ahmed najde starou truhlu...';

  @override
  String get sceneCharacters => 'Postavy ve scéně';

  @override
  String get sceneCharactersHint => 'Příklad: Ahmed, Ayse...';

  @override
  String get aiReadingHistory => 'Čtení minulých kapitol a pokračování... 📖';

  @override
  String get storyContinued => 'Příběh pokračoval! ✨';

  @override
  String get turkish => 'turečtina';

  @override
  String get english => 'anglicky';

  @override
  String get russian => 'ruský';

  @override
  String get german => 'německy';

  @override
  String get french => 'francouzsky';

  @override
  String get spanish => 'španělština';

  @override
  String get italian => 'italsky';

  @override
  String get aiThinking => 'AI přemýšlí... 🤖';

  @override
  String get added => 'Přidáno';

  @override
  String get aiResults => 'Výsledky AI';

  @override
  String get publishingOptions => 'Možnosti publikování';

  @override
  String get publishNow => 'Publikovat nyní';

  @override
  String get publishNowDesc => 'Kapitola se okamžitě zviditelní.';

  @override
  String get schedulePublish => 'Naplánovat publikování';

  @override
  String get schedulePublishDesc => 'Posouváním vyberte datum a čas.';

  @override
  String get selectDate => 'Vyberte Datum';

  @override
  String get deleteChapter => 'Smazat kapitolu';

  @override
  String get deleteChapterConfirm => 'Opravdu chcete smazat tuto kapitolu?';

  @override
  String get draftSaved => 'Koncept byl uložen.';

  @override
  String get editChapter => 'Upravit kapitolu';

  @override
  String get newChapter => 'Nová kapitola';

  @override
  String get chapterTitleLabel => 'Název kapitoly';

  @override
  String wordCount(int count) {
    return '$count Slova';
  }

  @override
  String get attention => 'POZOR!';

  @override
  String get seederWarning =>
      'Do databáze tak přibude 50 uživatelů a stovky příběhů. Pokračovat?';

  @override
  String get seederSuccess => 'Testovací data byla úspěšně vytvořena!';

  @override
  String get fixingData => 'Opravuji data... Čekejte prosím.';

  @override
  String get dataFixed => 'Data byla úspěšně opravena! Nyní můžete hledat.';

  @override
  String get logoUpdated => 'LOGO AKTUALIZOVÁNO!';

  @override
  String get logoReset => 'RESETOVAT NA VÝCHOZÍ LOGO.';

  @override
  String get paymentSuccess => 'PLATBA ÚSPĚŠNÁ.';

  @override
  String get requestRejected => 'ŽÁDOST ZAMÍTNUTA';

  @override
  String get userVerified => 'UŽIVATELE OVĚŘENO! DANÉ MODRÉ KLÍČKO.';

  @override
  String get featuredLimitError => 'DO PŘEDVÍTKY MŮŽETE PŘIDAT POUZE 5 KNIH.';

  @override
  String get addedToFeatured => 'KNIHA PŘIDÁNA DO VITRÍNY!';

  @override
  String get removedFromFeatured => 'KNIHA ODSTRANĚNA Z VITRÍNY!';

  @override
  String get addNewPackage => 'PŘIDAT NOVÝ BALÍČEK';

  @override
  String get editPackage => 'UPRAVIT BALÍČEK';

  @override
  String get coinAmountHint => 'ČÁSTKA MINCE (EX: 100)';

  @override
  String get priceHint => 'CENA (TL) (EX: 39,99)';

  @override
  String get deleteConfirmation => 'Smazat potvrzení';

  @override
  String get packageDeleteWarning => 'TENTO BALÍČEK BUDE ODSTRANĚN Z PRODEJNY.';

  @override
  String get adminPanel => 'ADMIN PANEL';

  @override
  String get dashboard => 'PALUBNÍ DESKA';

  @override
  String get sales => 'PRODEJ';

  @override
  String get payments => 'PLATBY';

  @override
  String get approvals => 'SCHVÁLENÍ';

  @override
  String get store => 'OBCHOD';

  @override
  String get showcase => 'VITRÍNA';

  @override
  String get settings => 'NASTAVENÍ';

  @override
  String get generalStatus => 'OBECNÝ STAV';

  @override
  String get totalRevenue => 'CELKOVÉ PŘÍJMY';

  @override
  String get totalExpense => 'CELKOVÉ NÁKLADY';

  @override
  String get netProfit => 'ČISTÝ ZISK';

  @override
  String get totalSales => 'CELKOVÝ PRODEJ';

  @override
  String get paidRequests => 'PLACENÉ POŽADAVKY';

  @override
  String get databaseTools => 'DATABÁZOVÉ NÁSTROJE';

  @override
  String get createTestData => 'VYTVOŘIT TESTOVACÍ DATA (50 UŽIVATELŮ)';

  @override
  String get fixData => 'OPRAVIT STÁVAJÍCÍ DATA (přidat klíčová slova)';

  @override
  String get searchNameOrEmail => 'HLEDEJTE JMÉNO NEBO E-MAIL';

  @override
  String get noRecordFound => 'ŽÁDNÝ ZÁZNAM NALEZEN.';

  @override
  String get noRequests => 'ŽÁDNÉ ODVOLÁNÍ.';

  @override
  String get noPendingRequests => 'ŽÁDNÁ NEČEKEJÍCÍ ODVOLÁNÍ.';

  @override
  String get noEmail => 'ŽÁDNÝ EMAIL';

  @override
  String get noPackagesAdd => 'ŽÁDNÉ BALÍČKY. PŘIDAT (+)';

  @override
  String get codexCoin => 'CODEX MINCE';

  @override
  String get searchBookTitle => 'HLEDAT NÁZEV KNIHY...';

  @override
  String get bookNotFound => 'KNIHA NENALEZENA.';

  @override
  String showcaseNumber(int number) {
    return 'Číslo vitríny: $number';
  }

  @override
  String get addToShowcase => 'PŘIDAT DO VITRÍNY';

  @override
  String get full5of5 => 'FULL (5/5)';

  @override
  String get appearanceLogo => 'VZHLED A LOGO';

  @override
  String get currentLogo => 'AKTUÁLNÍ LOGO';

  @override
  String get uploadLogo => 'NAHRÁT LOGO';

  @override
  String get resetToDefault => 'RESETOVAT NA VÝCHOZÍ';

  @override
  String logoSize(int size) {
    return 'VELIKOST LOGA: ${size}px';
  }

  @override
  String get themeColors => 'BARVY TÉMU';

  @override
  String get primaryColor => 'Primární barva';

  @override
  String get backgroundColor => 'BARVA POZADÍ';

  @override
  String get pickColor => 'Vyberte barvu';

  @override
  String get editorsChoice => 'VOLBA REDAKCE';

  @override
  String get readNow => 'PŘEČTĚTE TEĎ';

  @override
  String get storiesOfTheDay => 'PŘÍBĚHY DNE 📅';

  @override
  String get completedStoriesSection => 'DOKONČENÉ PŘÍBĚHY ✅';

  @override
  String get codexPicks => 'VÝBĚR KODEXU ✨';

  @override
  String get immersiveStories => 'IMERZIVNÍ PŘÍBĚHY 😲';

  @override
  String get codexOriginals => 'ORIGINÁLY KODEXU';

  @override
  String get popularTrend => 'POPULÁRNÍ A TRENDOVÉ';

  @override
  String get browseCategories => 'PROCHÁZET KATEGORIE';

  @override
  String get homeTab => 'Domů';

  @override
  String get exploreTab => 'PROZKOUMEJTE';

  @override
  String get writeTab => 'Napište';

  @override
  String get libraryTab => 'KNIHOVNA';

  @override
  String get profileTab => 'PROFIL';

  @override
  String get codexAiEnabled => 'CODEX AI POVOLENO';

  @override
  String get aiRequirementTitle => '💡 Systémové požadavky';

  @override
  String get aiRequirementBody =>
      'Codex AI je vysoce výkonná inteligence, která umožňuje interakci s příběhovými postavami v reálném čase. Pro nejlepší zážitek doporučujeme následující specifikace:';

  @override
  String get aiWarningRisk =>
      '⚠️ Upozornění: Zařízení pod požadavky mohou zaznamenat zpoždění nebo neočekávané selhání.';

  @override
  String get aiMinRam => '• Minimálně 4 GB RAM (doporučeno 6 GB a více)';

  @override
  String get aiGpuRequired => '• GPU s podporou OpenCL';

  @override
  String get startAiChat => 'Spusťte chat AI';

  @override
  String get writersOfWeek => 'SPISOVATELÉ TÝDNE';

  @override
  String get mostActive => 'NEJAKTIVNĚJŠÍ';

  @override
  String get continueReading => 'POKRAČUJTE VE ČTENÍ';

  @override
  String get whereYouLeftOff => 'Kde jsi skončil';

  @override
  String get noStories => 'Zatím žádné příběhy.';

  @override
  String get writersFlow => 'Tok spisovatelů';

  @override
  String get storyDownloading => 'Příběh se stahuje...';

  @override
  String get downloadComplete => 'Stahování dokončeno!';

  @override
  String get deleteConfirmationTitle => 'Smazat?';

  @override
  String get deleteConfirmationBody =>
      'Tento příběh bude smazán z vašeho zařízení.';

  @override
  String get downloadsDeleted => 'Stažené soubory smazány.';

  @override
  String get addedToLibrary => 'Přidáno do knihovny!';

  @override
  String get removedFromLibrary => 'Odebráno z knihovny.';

  @override
  String get offlineWarning => 'Žádný internet a příběh není stažen.';

  @override
  String get offlineSelectChapter => 'Režim offline: Vyberte kapitolu.';

  @override
  String get noChapters => 'Zatím žádné kapitoly.';

  @override
  String get chapter => 'kapitola';

  @override
  String get chapters => 'Kapitoly';

  @override
  String get chapterNotDownloaded => 'Tato kapitola není stažena!';

  @override
  String get lockedChapter => 'Uzamčená kapitola';

  @override
  String get lockedContentWarning =>
      'Toto je původní obsah Codexu. Chcete-li číst, musíte je odemknout.';

  @override
  String get unlock => 'Odemknout';

  @override
  String get unlockCost => 'Cena: 5 mincí';

  @override
  String get chapterUnlockedEnjoy => 'Kapitola odemčena! Užijte si to.';

  @override
  String get insufficientCoins => 'Nedostatek mincí';

  @override
  String get insufficientCoinsBody =>
      'Nemáte dostatečnou rovnováhu. Jít do obchodu?';

  @override
  String get goToStore => 'Přejděte do Obchodu';

  @override
  String get tipSent => 'Tip odeslán!';

  @override
  String get supportAuthor => 'Podpora autora';

  @override
  String get supportAuthorBody =>
      'Pokud se vám tento příběh líbil, můžete poslat Coins na podporu autora.';

  @override
  String get likes => 'Líbí se';

  @override
  String get comments => 'Komentáře';

  @override
  String get views => 'pohledy';

  @override
  String get readingTime => 'min přečteno';

  @override
  String get offlineMode => 'Režim offline';

  @override
  String get storyDownloadedOfflineMsg =>
      'Tento příběh je stažen. Můžete začít číst.';

  @override
  String get deleteOfflineData => 'Smazat příběh (offline data)';

  @override
  String get noInternetOrStoryNotFound =>
      'Žádný internet ani příběh nebyl nalezen.';

  @override
  String get author => 'Autor';

  @override
  String get noSummary => 'Žádné shrnutí.';

  @override
  String get summary => 'Shrnutí';

  @override
  String get characters => 'Hrdinové';

  @override
  String get adultWarning => 'DOSPĚLÍ (18+)';

  @override
  String get general => 'Generál';

  @override
  String get copyrightUnknown => 'Autorská práva neznámá';

  @override
  String get startReading => 'Začněte číst';

  @override
  String get youMayAlsoLike => 'Také se vám může líbit';

  @override
  String get cost5Coins => 'Cena: 5 mincí';

  @override
  String get chapterUnlockedMsg => 'Kapitola odemčena! Užijte si to.';

  @override
  String get tipSentMsg => 'Tip odeslán!';

  @override
  String get downloadCompleteMsg => 'Stahování dokončeno!';

  @override
  String get insufficientBalance => 'NEDOSTATEČNÁ ROVNOVÁHA';

  @override
  String get tipSentSuccess => 'TIP ODESLÁN! 🎉';

  @override
  String get chapterLockedTitle => 'Kapitola uzamčena';

  @override
  String get chapterLockedDesc =>
      'Abyste si mohli přečíst tuto kapitolu Codex Original, musíte ji odemknout.';

  @override
  String get unlockWith5Coins => 'Odemkněte pomocí 5 mincí';

  @override
  String get addInlineComment => 'Přidat vložený komentář';

  @override
  String get commentedText => 'Komentovaný text:';

  @override
  String get yourComment => 'Váš komentář:';

  @override
  String get writeYourOpinion => 'Napište svůj názor...';

  @override
  String get saveComment => 'Uložit komentář';

  @override
  String get inlineCommentSaved => 'Vložený komentář uložen!';

  @override
  String get chapterComments => 'Komentáře ke kapitole';

  @override
  String get inlineComments => 'Vložené komentáře';

  @override
  String get beFirstToComment => 'Buďte první, kdo okomentuje!';

  @override
  String get noInlineComments =>
      'Zatím žádné vložené komentáře. Vyberte text a přidejte jej!';

  @override
  String get writeChapterComment => 'Napište svůj komentář...';

  @override
  String get commentSent => 'Komentář odeslán!';

  @override
  String get appearanceSettings => 'Nastavení vzhledu';

  @override
  String get theme => 'téma';

  @override
  String get dayTheme => 'den';

  @override
  String get sepiaTheme => 'Sépie';

  @override
  String get nightTheme => 'Noc';

  @override
  String get fontSize => 'Velikost písma';

  @override
  String get fontType => 'Typ písma';

  @override
  String get defaultFont => 'Výchozí';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Jednoprostorový';

  @override
  String get supportWriterTitle => 'PODPOŘTE SPISOVATELE 🎁';

  @override
  String get supportWriterDesc => 'Pošlete mince jako poděkování autorovi.';

  @override
  String get editProfile => 'UPRAVIT PROFIL';

  @override
  String get setProfilePic => 'Nastavte obrázek profilu';

  @override
  String get setCoverPic => 'Nastavit titulní obrázek';

  @override
  String get usernameError =>
      'Uživatelské jméno musí mít alespoň 4 znaky a bez mezer.';

  @override
  String get basicInfo => 'ZÁKLADNÍ INFORMACE';

  @override
  String get displayName => 'ZOBRAZIT JMÉNO';

  @override
  String get usernameLabel => 'USERNAME';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'PODROBNOSTI';

  @override
  String get location => 'POLOHA';

  @override
  String get birthDateLabel => 'DATUM NAROZENÍ (DD-MM-RRRR)';

  @override
  String get writingStyle => 'Styl psaní';

  @override
  String get website => 'WEBOVÉ STRÁNKY';

  @override
  String get favGenre => 'Oblíbený žánr';

  @override
  String get updateFullStory => 'Aktualizovat celý příběh';

  @override
  String get updated => 'Aktualizováno!';

  @override
  String get writerWallet => 'Spisovatelská peněženka 💰';

  @override
  String get pleaseLogin => 'Přihlaste se prosím.';

  @override
  String get walletNotFound => 'Data peněženky nebyla nalezena.';

  @override
  String get activateWallet => 'Aktivujte Peněženku';

  @override
  String get totalEarnings => 'Celkový výdělek';

  @override
  String get earned => 'Vydělané';

  @override
  String get commission => 'Komise';

  @override
  String get net => 'síť';

  @override
  String get withdrawMoney => 'Vybrat peníze';

  @override
  String get lastTransactions => 'Poslední transakce';

  @override
  String get noTransactions => 'Zatím žádné transakce.';

  @override
  String get boughtChapter => 'koupil kapitolu';

  @override
  String get withdrawalRequest => 'Žádost o výběr';

  @override
  String withdrawableAmount(double amount) {
    return 'Možnost výběru: $amount ₺';
  }

  @override
  String get fullName => 'Celé jméno';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Částka (TL)';

  @override
  String get submitRequest => 'Odeslat žádost';

  @override
  String get requestReceived => 'Žádost o výběr byla přijata!';

  @override
  String get newFollower => 'Nový sledující 🎉';

  @override
  String get startedFollowingYou => 'začal tě sledovat!';

  @override
  String get unfollow => 'NENÁSLEDOVAT';

  @override
  String get follow => 'Sledujte';

  @override
  String get weeklyRank => 'TÝDENNÍ POŘADÍ';

  @override
  String youAreRanked(int rank) {
    return 'JSTE NA Č. $rank';
  }

  @override
  String get readingStats => 'ČTENÍ STATISTIKY';

  @override
  String get words => 'SLOVA';

  @override
  String get books => 'KNIHY';

  @override
  String get points => 'BODY';

  @override
  String get streak => 'STREAK';

  @override
  String get badgeCollection => 'SBÍRKA ODZNAKŮ';

  @override
  String get favGenres => 'OBLÍBENÉ ŽÁNRY';

  @override
  String get viewTable => 'ZOBRAZIT TABULKU';

  @override
  String get stories => 'PŘÍBĚHY';

  @override
  String get boards => 'DESKY';

  @override
  String get achievements => 'ÚSPĚCHY';

  @override
  String get about => 'O';

  @override
  String get addNewPhoto => 'PŘIDEJTE NOVOU FOTKU';

  @override
  String get uploading => 'Nahrávání...';

  @override
  String get boardEmpty => 'DESKA PRÁZDNÁ';

  @override
  String get sharePhoto => 'SDÍLET FOTO';

  @override
  String get writeDescription => 'Napište popis...';

  @override
  String get fastUploadStarted => 'Rychlé nahrávání začalo...';

  @override
  String get success => 'ÚSPĚCH!';

  @override
  String get deletePhotoWarning =>
      'Tato fotografie bude trvale smazána z vaší nástěnky.';

  @override
  String get photoDeleted => 'Fotka smazána.';

  @override
  String get wordHunter => 'LOVEC SLOV';

  @override
  String get chapterBeast => 'KAPITOLA BEST';

  @override
  String get masterWriter => 'MISTR SPISOVATEL';

  @override
  String get wordWizard => 'SLOVNÍ ČARODĚJ';

  @override
  String get commentator => 'KOMENTÁTOR';

  @override
  String get critic => 'KRITIKA';

  @override
  String get phenomenon => 'FENOMÉN';

  @override
  String get explorer => 'PRŮZKUMNÍK';

  @override
  String get streakCatcher => 'LAPAČ STREAKŮ';

  @override
  String get librarian => 'KNIHOVNÍK';

  @override
  String noStoriesInCat(String category) {
    return 'Žádné články v \'$category\'.';
  }

  @override
  String get messages => 'Zprávy';

  @override
  String get noMessagesYet => 'Zatím žádné zprávy.';

  @override
  String get searchUser => 'Hledat uživatele...';

  @override
  String get userNotFound => 'Uživatel nenalezen';

  @override
  String get noChatHistory => 'Žádná historie. Pozdravit! 👋';

  @override
  String get photoMessage => '📷 Fotka';

  @override
  String get writeMessage => 'Napsat zprávu...';

  @override
  String get rooms => 'Pokoje';

  @override
  String get pinnedMessages => 'Připnuté zprávy';

  @override
  String slowModeHint(int count) {
    return 'Aktivní pomalý režim (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Zpráva v $roomName...';
  }

  @override
  String get searchMessagesHint => 'Hledat ve zprávách...';

  @override
  String get channelType => 'Typ kanálu';

  @override
  String get generalChannel => 'Obecné (přispívat může každý)';

  @override
  String get announcementChannel => 'Kanál oznámení';

  @override
  String get onlyAdminsCanPost => 'Přispívat mohou pouze administrátoři.';

  @override
  String get channelName => 'Název kanálu';

  @override
  String get readingBuddy => 'Čtení Buddy';

  @override
  String get matchModeClosed => 'Režim zápasu uzavřen';

  @override
  String get matchModeDesc =>
      'Povolte systém vyhledávání, abyste se setkali s lidmi, kteří čtou stejné knihy jako vy.\n\nVaše fotografie a zájmy budou sloužit jako vaše karta.';

  @override
  String get startMatching => 'Spusťte párování';

  @override
  String get whoAreYouLookingFor => 'koho hledáš?';

  @override
  String get everyone => 'Všichni';

  @override
  String get matchFound => '🔥 SHODA NALEZENA!';

  @override
  String matchedWith(String name) {
    return 'Shodovali jste se s $name!';
  }

  @override
  String get startChattingDesc => 'Můžete začít chatovat na obrazovce Zprávy.';

  @override
  String get keepSwiping => 'Pokračujte v přejíždění';

  @override
  String get writeMessageBtn => 'Napište zprávu';

  @override
  String get noOneLeft => 'Zatím nezbývají žádné zápasy.';

  @override
  String noOneInCat(String category) {
    return 'V $category nebyl nikdo nalezen.';
  }

  @override
  String get resetHistoryRetry => 'Obnovit historii a opakovat';

  @override
  String get sameBookReason => 'Čtení stejné knihy 📖';

  @override
  String get commonInterestsReason => 'Společné zájmy 🎭';

  @override
  String get discoverNewReason => 'Objevte někoho nového 👋';

  @override
  String get myLibrary => 'MOJE KNIHOVNA';

  @override
  String get downloads => 'KE STAŽENÍ';

  @override
  String get libraryEmpty =>
      'Knihovna je prázdná.\nPřidejte příběhy z Prozkoumat!';

  @override
  String get downloadsEmpty =>
      'Žádné stahování.\nMůžete si stáhnout z podrobností příběhu.';

  @override
  String get deletingAllNotifications => 'Mazání všech oznámení...';

  @override
  String get noNotificationsToDelete => 'Žádná oznámení ke smazání.';

  @override
  String notificationsDeletedSuccess(int count) {
    return 'Oznámení $count byla smazána.';
  }

  @override
  String deleteError(String error) {
    return 'Chyba při mazání: $error';
  }

  @override
  String get notifications => 'Oznámení';

  @override
  String get deleteAllConfirm => 'Smazat vše';

  @override
  String get deleteAllWarning =>
      'Všechna oznámení budou smazána. jsi si jistý?';

  @override
  String get profileInfoMissing =>
      'Chybí informace o profilu. Chyba registrace oznámení.';

  @override
  String get noNotifications => 'Zatím žádná upozornění.';

  @override
  String get newChapterPrefix => 'Nová kapitola:';

  @override
  String get newInlineCommentTitle => 'Nový vložený komentář 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name okomentoval váš výběr.';
  }

  @override
  String get deleteAccountWarning =>
      'Pokud se přihlásíte do 30 dnů, můžete svůj účet obnovit.\nPo 30 dnech budou všechna data TRVALE SMAŽENA.';

  @override
  String get continueBtn => 'POKRAČOVAT';

  @override
  String get securityCheck => 'BEZPEČNOSTNÍ KONTROLA';

  @override
  String get enterPasswordConfirm => 'Pro potvrzení zadejte heslo.';

  @override
  String get verificationRequest => 'ŽÁDOST O OVĚŘENÍ';

  @override
  String get verificationRequestDesc =>
      'Potvrzujete, že váš účet je originální a pozoruhodný?\n\nV panelu administrátora bude vytvořen požadavek.';

  @override
  String get submitApplication => 'ODESLAT PŘIHLÁŠKU';

  @override
  String get applicationSent => 'Přihláška byla úspěšně odeslána!';

  @override
  String get verifiedAccount => 'OVĚŘENÝ ÚČET';

  @override
  String get applicationUnderReview => 'PŘIHLÁŠKA PROHLÍŽENÁ';

  @override
  String get requestVerification => 'VYŽÁDEJTE OVĚŘENÍ';

  @override
  String get account => 'ÚČET';

  @override
  String get logout => 'ODHLÁSIT SE';

  @override
  String get codexStore => 'Codex Store 💎';

  @override
  String get webPaymentNotSupported => 'Webová platba není podporována';

  @override
  String get useMobileForCoins =>
      'K nákupu mincí nebo sledování reklam použijte naši mobilní aplikaci.';

  @override
  String get paymentFailed => 'Platba se nezdařila.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Úspěch! $amount Mince načteny.';
  }

  @override
  String get freeCoin => 'Zdarma mince';

  @override
  String get watchAdEarnCoin => 'Sledujte reklamu, vydělejte 1 minci!';

  @override
  String get watch => 'HLEDAT';

  @override
  String get googlePlayPackages => 'Balíčky Google Play';

  @override
  String get appStorePackages => 'Balíčky App Store';

  @override
  String get productNotFound => 'Produkt nenalezen.';

  @override
  String get storeConnectionFailed => 'Připojení obchodu se nezdařilo.';

  @override
  String get leaderboard => 'Žebříček 🏆';

  @override
  String get metricWord => 'Slovo';

  @override
  String get metricRating => 'Hodnocení';

  @override
  String get metricFollower => 'Následovník';

  @override
  String shareImageText(String url) {
    return 'Podívejte se na to v aplikaci Codex: $url';
  }

  @override
  String get ended => 'UKONČENO';

  @override
  String get continueReadingBtn => 'Pokračovat ve čtení';

  @override
  String get newMatchGreeting => 'Je to zápas! Pozdravuj 👋';

  @override
  String get ongoing => 'Probíhá';

  @override
  String get newStory => 'Nový příběh';

  @override
  String get categorySelectLabel => 'Výběr kategorie';

  @override
  String get youngAdult => 'Mladý dospělý';

  @override
  String get newAdult => 'Nový dospělý';

  @override
  String get adult => 'Dospělý';

  @override
  String get createStoryTitle => 'Vytvořte příběh';

  @override
  String get createButton => 'Vytvořit';

  @override
  String get coverSelect => 'Vyberte Cover';

  @override
  String get pickCategory => 'Vyberte kategorii';

  @override
  String get addCharacterLabel => 'Přidat znak';

  @override
  String get targetAudienceLabel => 'Cílové publikum';

  @override
  String get descriptionIntroLabel => 'Úvod / Popis';

  @override
  String get aiIntroButton => 'Napište úvod s AI';

  @override
  String get introHint => 'Představte krátce svůj příběh...';

  @override
  String get addTagLabel => 'Přidat značku';

  @override
  String get copyrightsLabel => 'Autorská práva';

  @override
  String get copyrightTypeLabel => 'Typ autorských práv';

  @override
  String get copyrightAcceptLabel => 'Přijímám autorská práva a pravidla.';

  @override
  String get searchHint => 'Vyhledat knihu, téma nebo značku...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Hledat v $categoryName...';
  }

  @override
  String get works => 'funguje';

  @override
  String get woman => 'Žena';

  @override
  String get man => 'Člověk';

  @override
  String get startChatting => 'Začněte chatovat';

  @override
  String get matchScreenTitle => 'Obrazovka zápasu';

  @override
  String get filter => 'Filtr';

  @override
  String get noMatchesLeft => 'Nezbývají žádné zápasy';

  @override
  String noMatchesFilter(String gender) {
    return 'Žádné shody v $gender';
  }

  @override
  String get resetHistory => 'Obnovit historii';

  @override
  String get notSpecified => 'Nespecifikováno';

  @override
  String get catAction => 'Akce';

  @override
  String get catSciFi => 'Sci-fi';

  @override
  String get catDystopia => 'Dystopický';

  @override
  String get catFantasy => 'Fantazie';

  @override
  String get catTeen => 'Teen fikce';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Thriller';

  @override
  String get catMystery => 'Záhada';

  @override
  String get catHorror => 'Hrůza';

  @override
  String get catWerewolf => 'Vlkodlak';

  @override
  String get catNonFiction => 'Literatura faktu';

  @override
  String get catHumor => 'humor';

  @override
  String get catParanormal => 'paranormální';

  @override
  String get catRomance => 'romance';

  @override
  String get catSpiritual => 'Duchovní';

  @override
  String get catPoetry => 'Poezie';

  @override
  String get catHistorical => 'Historická fikce';

  @override
  String get catVampire => 'Upír';

  @override
  String get catLiterary => 'Literární beletrie';

  @override
  String get catFanfic => 'Fanfic';

  @override
  String get catDrama => 'Drama';

  @override
  String get catFuturistic => 'Futuristický';

  @override
  String get catClassics => 'Klasika';

  @override
  String get catBiography => 'Životopis';

  @override
  String get catPhilosophy => 'Filosofie';

  @override
  String get catNovella => 'novela';

  @override
  String get cantStopReading => 'Nelze přestat číst';

  @override
  String get home => 'Domů';

  @override
  String get explore => 'Prozkoumat';

  @override
  String get write => 'Napište';

  @override
  String get library => 'Knihovna';

  @override
  String get profile => 'Profil';

  @override
  String get writersOfTheWeek => 'Spisovatelé týdne';

  @override
  String get downloaded => 'Staženo';

  @override
  String get emptyLibrary =>
      'Knihovna prázdná. Přidejte nové příběhy z Prozkoumat.';

  @override
  String get emptyDownloads => 'Zatím nebyly staženy žádné příběhy.';

  @override
  String get sendTip => 'Odeslat tip';

  @override
  String get profileTitle => 'Profil';

  @override
  String get followers => 'sledujících';

  @override
  String get following => 'Sledování';

  @override
  String get readingLists => 'SBÍRKY';

  @override
  String get aboutMe => 'O mně';

  @override
  String get joined => 'Připojeno';

  @override
  String get logOut => 'ODHLÁSIT SE';

  @override
  String get deleteAccount => 'Smazat účet';

  @override
  String get noWorksYet => 'Dosud nebyla sdílena žádná díla.';

  @override
  String get noReadingLists => 'Dosud nebyly vytvořeny žádné seznamy četby.';

  @override
  String get editProfileTitle => 'Upravit profil';

  @override
  String get changeProfilePhoto => 'Změnit profilovou fotku';

  @override
  String get changeCoverPhoto => 'Změnit titulní fotografii';

  @override
  String get enterUsername => 'Zadejte uživatelské jméno';

  @override
  String get bioHint => 'Krátce se popiš...';

  @override
  String get websiteHint => 'Odkaz na web nebo sociální média';

  @override
  String get locationHint => 'Město, Země';

  @override
  String get saveChanges => 'Uložit změny';

  @override
  String get profileUpdated => 'Profil byl úspěšně aktualizován!';

  @override
  String get uploadingImage => 'Nahrávání obrázku...';

  @override
  String get imageUploadError => 'Chyba při nahrávání obrázku.';

  @override
  String get enterValidUrl => 'Zadejte prosím platnou adresu URL.';

  @override
  String get createdBoards => 'Vytvořené nástěnky';

  @override
  String get earnedBadges => 'Získané odznaky';

  @override
  String get totalPoints => 'Celkový počet bodů';

  @override
  String get userBio => 'Životopis uživatele';

  @override
  String get noBadgesYet => 'Zatím nebyly získány žádné odznaky.';

  @override
  String get supportButton => 'Podpora';

  @override
  String get sendGift => 'Poslat dárek';

  @override
  String get gift => 'Dárek';

  @override
  String get supportConfirmTitle => 'Podpora spisovatele';

  @override
  String get supportConfirmMsg =>
      'Chcete poslat coiny na podporu tohoto příběhu?';

  @override
  String get giftSentThanks => 'Děkujeme za vaši podporu! 🎁';

  @override
  String get onlineStatus => 'Online';

  @override
  String get offlineStatus => 'Offline';

  @override
  String get typingStatus => 'Psaní...';

  @override
  String lastSeen(String time) {
    return 'Naposledy viděn: $time';
  }

  @override
  String get typeSomething => 'Napište něco...';

  @override
  String get deleteChatTitle => 'Smazat chat';

  @override
  String get deleteChatConfirm =>
      'Tento chat bude trvale smazán. jsi si jistý?';

  @override
  String get blockUserTitle => 'Blokovat uživatele';

  @override
  String get blockUserConfirm => 'Opravdu chcete tohoto uživatele zablokovat?';

  @override
  String get muteNotifications => 'Ztlumit oznámení';

  @override
  String get unmuteNotifications => 'Zapnout oznámení';

  @override
  String get yesterday => 'včera';

  @override
  String get audioMessage => 'Zvuková zpráva';

  @override
  String get videoMessage => 'video';

  @override
  String get fileMessage => 'Soubor';

  @override
  String get markAllRead => 'Označit vše jako přečtené';

  @override
  String get clearAll => 'Vymazat vše';

  @override
  String get notificationSettings => 'Nastavení oznámení';

  @override
  String newFollowerNotif(String name) {
    return '$name vás začal sledovat.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name se líbil váš příběh: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name okomentoval váš příběh.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Nová kapitola';
  }

  @override
  String get systemMessage => 'Systémová zpráva';

  @override
  String get earlier => 'Dříve';

  @override
  String get newNotif => 'Nové';

  @override
  String get monthlyRank => 'Měsíční pořadí';

  @override
  String get allTimeRank => 'Celou dobu';

  @override
  String get topWriters => 'Nejlepší spisovatelé';

  @override
  String get topReaders => 'Nejlepší čtenáři';

  @override
  String get rankColumn => 'Hodnost';

  @override
  String get scoreColumn => 'skóre';

  @override
  String get userColumn => 'Uživatel';

  @override
  String get retention => 'Udržení';

  @override
  String get audience => 'Publikum';

  @override
  String get avgReadingTime => 'Prům. Čas čtení';

  @override
  String get readerRetention => 'Udržení čtenáře';

  @override
  String get ageGroups => 'Věkové skupiny';

  @override
  String get dailyReadsTitle => 'Denní čtení (posledních 14 dní)';

  @override
  String get noDailyData => 'Zatím žádná denní data.';

  @override
  String get dailyDataDesc =>
      'Při zahájení čtení zde uvidíte graf založený na datech.';

  @override
  String get noReadingData => 'Zatím žádná data čtení.';

  @override
  String get readingDataDesc =>
      'Graf se zobrazí, když čtenáři budou číst kapitoly.';

  @override
  String get realReadingStats => 'Skutečné statistiky čtení podle kapitol';

  @override
  String get noAudienceData => 'Nedostatek údajů o publiku.';

  @override
  String get audienceDataDesc =>
      'Data se budou objevovat s rostoucím publikem.';

  @override
  String get writerSubscription => 'Spisovatel Předplatné';

  @override
  String get subscribe => 'PŘIHLÁSIT SE';

  @override
  String get subscribed => 'Předplaceno';

  @override
  String subscriptionInfo(int amount) {
    return 'Předplatné: $amount Mince / měsíc';
  }

  @override
  String get subscribeConfirm => 'Chcete se přihlásit k odběru?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Podpořte autora $name měsíčním předplatným.\n\nCena: $name Coins';
  }

  @override
  String get insufficientCoinsSub => 'Nedostatečný zůstatek. Jít do obchodu?';

  @override
  String get subscriptionSuccess => 'Úspěšně přihlášeni k odběru!';

  @override
  String get subscriptionRevenue => 'Profitujte z výnosové výhody';

  @override
  String get shareQuote => 'Sdílejte nabídku';

  @override
  String get shareAsImage => 'Sdílet jako obrázek';

  @override
  String get shareOnInstagram => 'Sdílejte';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Citace z $storyTitle...';
  }

  @override
  String get codexOriginal => 'ORIGINÁLNÍ KODEX';

  @override
  String get subscriptionApply => 'Předplatitelská aplikace autora';

  @override
  String get subscriptionActive => 'Předplatné je aktivní';

  @override
  String get subscriptionPending => 'Žádost o předplatné čeká na vyřízení';

  @override
  String get subscriptionDialogTitle => 'PŘIHLÁŠKA NA PŘEDPLATNÉ';

  @override
  String get subscriptionRequirementMsg =>
      'Chcete-li vydělávat a otevírat předplatná, musíte splňovat:';

  @override
  String get subscriptionRequirement1 => 'Vydejte alespoň 1 knihu';

  @override
  String get subscriptionRequirement2 => 'Celkem 10 000 přečtení';

  @override
  String get verificationRequirement3 => '1 000 sledujících';

  @override
  String get verificationRequirementMsg =>
      'Pro Ověřený odznak (modré zaškrtnutí) musíte splnit:';

  @override
  String get verificationApply => 'Aplikace pro ověření účtu';

  @override
  String get verificationPending => 'Žádost o ověření čeká na vyřízení';

  @override
  String get verificationActive => 'Ověřený účet';

  @override
  String get sendApplication => 'ODESLAT PŘIHLÁŠKU';

  @override
  String get cleanupFeatured => 'ČIŠTĚNÍ NEPLATNÝCH ZÁZNAMŮ';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Vyčištěno $count neplatných položek.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Přihlaste se k odběru $name!';
  }

  @override
  String get subscribeBenefit =>
      'Získejte přístup k exkluzivnímu obsahu a podpořte svého autora.';

  @override
  String get startSubscription => 'ZAHÁJIT PŘEDPLATNÉ';

  @override
  String get searchPlaceholder => 'Vyhledat knihu nebo autora...';

  @override
  String get noResultsFound => 'Nebyly nalezeny žádné výsledky';

  @override
  String get offlineSyncError => 'Offline synchronizace dat se nezdařila.';

  @override
  String get minWithdrawLimit => 'Minimální limit výběru';

  @override
  String get minWithdrawLimitShort => 'Min. Odebrat';

  @override
  String get insufficientLimit => 'Nedostatečný limit';

  @override
  String get giftAndSales => 'Prodej dárků a kapitol';

  @override
  String get subscriptionEarnings => 'Výdělky z předplatného';

  @override
  String get grossEarnings => 'Hrubý výdělek:';

  @override
  String get deductionRate => 'Míra odpočtu:';

  @override
  String get netEarnings => 'Čistý výdělek:';

  @override
  String get subscriptionIncome => 'Příjem z předplatného';

  @override
  String get chapterSaleIncome => 'Kapitola Příjmy z prodeje';

  @override
  String get unknownReader => 'Neznámý čtenář';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / ID peněženky';

  @override
  String get sponsoredAd => 'Sponzorovaná reklama';

  @override
  String get adDescription => 'Odstraňte reklamy získáním Premium!';

  @override
  String get lookNow => 'Zkontrolujte nyní';

  @override
  String crossedPathMsg(String roadName) {
    return 'Zkřížili jste cestu na $roadName';
  }

  @override
  String get reportUser => 'Nahlásit uživatele';

  @override
  String get reportReasonDesc => 'Uveďte prosím svůj důvod:';

  @override
  String get reason => 'důvod...';

  @override
  String get userUnblocked => 'Uživatel odblokován.';

  @override
  String get youBlockedThisUser =>
      'Tohoto uživatele jste zablokovali. Nelze odeslat zprávu.';

  @override
  String get editMessage => 'Upravit';

  @override
  String get deleteMessage => 'Smazat zprávu';

  @override
  String get replyMessage => 'Odpovědět';

  @override
  String get messageDeleted => 'Tato zpráva byla smazána';

  @override
  String get messageEdited => '(upraveno)';

  @override
  String get you => 'vy';

  @override
  String get privacyPolicyTitle => 'Zásady ochrany osobních údajů';

  @override
  String get termsOfUseTitle => 'Podmínky použití';

  @override
  String get privacyPolicyContent =>
      'ZÁSADY OCHRANY SOUKROMÍ A OCHRANA ÚDAJŮ\nPoslední aktualizace: 27. prosince 2025\n\n1. ÚVOD\nCodex (\"Aplikace\", \"My\") se zavazuje chránit soukromí našich uživatelů (\"Uživatel\", \"Vy\"). Tyto zásady ochrany osobních údajů podrobně vysvětlují, jak jsou vaše osobní údaje shromažďovány, zpracovávány, ukládány a sdíleny, když používáte naši mobilní aplikaci.\n\n2. SBÍRANÁ ÚDAJE\nAbychom mohli poskytovat a zlepšovat naše služby, shromažďujeme následující typy údajů:\n\nA. Informace, které poskytujete:\n• Informace o účtu: E-mailová adresa, uživatelské jméno, heslo (zašifrované) a profilová fotografie poskytnuté během registrace.\n• Uživatelský obsah (UGC): Napsané příběhy, knihy, obsah kapitol, komentáře, vložené komentáře a vytvořené seznamy četby.\n• Komunikace: Korespondence s naším týmem podpory.\n\nB. Automaticky shromažďované informace:\n• Informace o zařízení: Model zařízení, verze operačního systému, jedinečné identifikátory zařízení (ID zařízení), adresa IP.\n• Údaje o využití: Doba čtení, zobrazené stránky, kliknutí, interakce a historie navigace v aplikaci.\n• Údaje o poloze: Obecná data o poloze (úroveň země/města) lze použít pro analýzu (žádné přesné sledování GPS).\n\n3. ÚČEL POUŽITÍ DAT\nShromážděné údaje používáme pro následující účely:\n• Poskytování služeb: Poskytování základních funkcí (čtení/psaní příběhů).\n• Personalizace: Doporučení knih vhodných pro vaše zájmy a zobrazování relevantních reklam.\n• Zabezpečení: Chcete-li zabránit podvodům, blokujte obsah nevyžádané pošty a zabezpečte přístup k účtu.\n• Analytics: Měření výkonu aplikace a oprava chyb.\n• Právní povinnosti: Reagovat na právní požadavky.\n\n4. SLUŽBY A SDÍLENÍ TŘETÍCH STRAN\nVaše data mohou být pro provoz aplikací sdílena s následujícími důvěryhodnými poskytovateli služeb třetích stran:\n\n• Google Firebase:\n  - Authentication: Pro bezpečné ověření identity.\n  - Firestore & Storage: K ukládání dat a obrázků v cloudu.\n  - Analytics: Anonymně analyzovat statistiky využití.\n  - Crashlytics: Prozkoumání zpráv o selhání aplikace.\n\n• Google AdMob:\n  - Používá identifikátory zařízení (ID reklamy) k zobrazování personalizovaných reklam v aplikaci.\n\n5. ZABEZPEČENÍ DAT\nVaše data jsou chráněna standardními bezpečnostními protokoly (šifrování SSL/TLS) a uložena na zabezpečených serverech Firebase. Žádný přenos přes internet však nelze zaručit 100% bezpečný.\n\n6. SOUKROMÍ DĚTÍ\nNaše aplikace není určena pro děti do 13 let. Pokud zjistíme, že jsme vědomě shromáždili osobní údaje od dítěte mladšího 13 let, okamžitě je smažeme.\n\n7. ODSTRANĚNÍ DAT (VYMAZÁNÍ ÚČTU)\nUživatelé mohou svůj účet a všechna osobní data kdykoli trvale smazat pomocí možnosti „Smazat účet“ v Nastavení. Proces mazání je nevratný a veškerý obsah (příběhy, komentáře) je odstraněn z databáze nebo anonymizován.\n\n8. KONTAKTUJTE NÁS\nMáte-li dotazy k těmto zásadám, kontaktujte nás:\nE-mail: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'PODMÍNKY POUŽITÍ (EULA)\nPoslední aktualizace: 27. prosince 2025\n\n1. STRANY A PŘIJETÍ\nTyto Podmínky použití jsou závaznou smlouvou mezi kýmkoli, kdo si stáhne a používá aplikaci Codex („Uživatel“) a Codex („Společnost“). Používáním aplikace souhlasíte s těmito podmínkami.\n\n2. ZABEZPEČENÍ ÚČTU\n• Uživatelé jsou osobně odpovědní za zabezpečení svého účtu.\n• Sdílení hesel je přísně zakázáno.\n• Vytváření účtů jménem jiných nebo předstírání jiné identity není povoleno.\n\n3. OBSAHOVÉ ZÁSADY A CHOVÁNÍ UŽIVATELŮ (UGC)\nCodex umožňuje uživatelům vytvářet obsah. Následující akce jsou PŘÍSNĚ ZAKÁZÁNY a budou mít za následek trvalé ukončení účtu (ban):\n\nA. Zakázaný obsah:\n• Nenávistné projevy: Diskriminace a urážky na základě rasy, náboženství, pohlaví, sexuální orientace nebo etnického původu.\n• Násilí a šikana: Výhrůžky, obtěžování, nabádání k sebevraždě nebo texty obsahující extrémní násilí.\n• Pornografie: Explicitní sexuální materiály a jakýkoli obsah zahrnující zneužívání dětí.\n• Nelegální aktivity: Obchod s drogami, prodej zbraní nebo podněcování k trestné činnosti.\n\nB. Spam a manipulace:\n• Opakované komentáře, falešné počty přečtení nebo manipulace se systémem.\n\n4. DUŠEVNÍ VLASTNICTVÍ A AUTORSKÁ PRÁVA\n• Autorská práva: Autorská práva na příběhy a knihy napsané v Codexu PATŘÍ 100% VÁM. Codex si nenárokuje žádné vlastnictví vaší práce.\n• Udělení licence: Nahráním obsahu do aplikace udělujete Codexu celosvětovou bezplatnou licenci k zobrazování, publikování, propagaci a ukládání tohoto obsahu v rámci aplikace.\n• Porušení autorských práv: Kopírování díla jiné osoby bez povolení (plagiátorství) je zakázáno. Obsah porušující autorská práva bude odstraněn a účty recidivistů budou uzavřeny.\n\n5. PŘEDPLATNÉ A VIRTUÁLNÍ PRODUKTY (MINCE)\n• Systém mincí: „Mince“ zakoupené v aplikaci jsou virtuální produkty, nikoli skutečná měna.\n• Zásady vracení peněz: Vzhledem k povaze digitálního zboží jsou nákupy coinů nevratné.\n• Výdělkový model: Autoři mohou požadovat výplaty získané prostřednictvím systému předplatného v rámci pravidel a limitů stanovených Codexem.\n\n6. ODMÍTNUTÍ ODPOVĚDNOSTI\nAplikace je poskytována „TAK JAK JE“. Codex nezaručuje nepřetržitý nebo bezchybný provoz ani ochranu dat před všemi ztrátami. Codex nenese odpovědnost za obsah sdílený uživateli.\n\n7. ZMĚNY\nCodex si vyhrazuje právo tyto podmínky kdykoli aktualizovat. Zásadní změny budou oznámeny v rámci aplikace.';

  @override
  String get genreTraveler => 'Žánr Cestovatel';

  @override
  String get marathonRunner => 'Maratonský běžec';

  @override
  String get speedReader => 'Rychlá čtečka';

  @override
  String get libraryWorm => 'Knihovní červ';

  @override
  String get loyalReader => 'Věrný čtenář';

  @override
  String get consistencyKing => 'Konzistence král';

  @override
  String get bestSeller => 'Nejprodávanější';

  @override
  String get lordOfWords => 'Pán slov';

  @override
  String get firstStep => 'První krok';

  @override
  String get sharer => 'Sdílející';

  @override
  String get patron => 'Patron';

  @override
  String get founder => 'Zakládající člen';

  @override
  String get level => 'úroveň';

  @override
  String get locked => 'ZAMKNUTO';

  @override
  String get writersOfTheDay => 'Spisovatelé dne';

  @override
  String get noCommentsYet => 'Zatím žádné komentáře.';

  @override
  String get storyWorld => 'Svět příběhu';

  @override
  String get exploreStoryWorld => 'Prozkoumejte svět příběhů';

  @override
  String get worldAndGlossary => 'Svět a glosář';

  @override
  String get timeline => 'Časová osa';

  @override
  String get addCharacter => 'Přidat znak';

  @override
  String get editCharacter => 'Upravit postavu';

  @override
  String get charNameLabel => 'Jméno';

  @override
  String get charRoleLabel => 'Role (např.: hlavní hrdina)';

  @override
  String get charDescLabel => 'Vlastnosti/Osobnost';

  @override
  String get noCharactersYet => 'Zatím nebyly přidány žádné postavy.';

  @override
  String get unnamed => 'Nejmenovaný';

  @override
  String get newEntry => 'Nový záznam';

  @override
  String get termNameLabel => 'Název termínu';

  @override
  String get descriptionLabel => 'Popis';

  @override
  String get typeLocation => 'Umístění';

  @override
  String get typeTerm => 'Termín';

  @override
  String get typeLocationLabel => 'Umístění';

  @override
  String get typeTermLabel => 'Termín';

  @override
  String get typeItem => 'Položka';

  @override
  String get typeMagic => 'Magie';

  @override
  String get noDescription => 'Bez popisu.';

  @override
  String get addEvent => 'Přidat událost';

  @override
  String get eventHint => 'Nápověda k události';

  @override
  String get addToPlaylist => 'Přidat do seznamu';

  @override
  String get createPlaylist => 'Vytvořit nový seznam';

  @override
  String get playlistNameHint =>
      'Název seznamu (např.: Nejlepší hororové příběhy)';

  @override
  String get noPlaylists => 'Nemáte žádné seznamy.';

  @override
  String get noPublicPlaylists => 'Žádné veřejné seznamy pro tohoto uživatele.';

  @override
  String get addedToPlaylist => 'Přidáno do seznamu';

  @override
  String get removedFromPlaylist => 'Odebráno ze seznamu';

  @override
  String get deletePlaylistQuestion => 'Opravdu chcete tento seznam smazat?';

  @override
  String get discussionTitle => 'Diskuse';

  @override
  String get discussionPlaceholder => 'Podělte se o své myšlenky...';

  @override
  String get globalFeed => 'Globální';

  @override
  String get followingFeed => 'Sledování';

  @override
  String get repost => 'Repost';

  @override
  String get reply => 'Odpovědět';

  @override
  String get loadMore => 'Načíst více';

  @override
  String characterLimit(int count) {
    return 'Zbývající: $count';
  }

  @override
  String get reposted => 'Znovu zveřejněno';

  @override
  String get discussionDetailTitle => 'Detail diskuze';

  @override
  String get discussionDeleted => 'Tato diskuze je smazána.';

  @override
  String get commentsTitle => 'Komentáře';

  @override
  String get noComments => 'Zatím žádné komentáře.';

  @override
  String get writeComment => 'Napište komentář...';

  @override
  String replyingTo(String userName) {
    return 'Odpověď na $userName';
  }

  @override
  String get hintReply => 'Napsat odpověď...';

  @override
  String get hintComment => 'Napište komentář...';

  @override
  String get selectStory => 'Vyberte Příběh';

  @override
  String get searchBook => 'Hledat knihu...';

  @override
  String get noResults => 'Žádné výsledky.';

  @override
  String get anonymous => 'Anonymní';

  @override
  String get emptyFollowing => 'Následující zdroj je prázdný.';

  @override
  String get quoteShared => 'Citace sdílena!';

  @override
  String get quote => 'Citace';

  @override
  String get quoteSubtitle => 'Sdílejte s komentářem';

  @override
  String get reportReason => 'Důvod nahlášení...';

  @override
  String get writeSomething => 'Napiš něco...';

  @override
  String get authorLabel => 'Autor';

  @override
  String get readButton => 'PŘEČTĚTE SI';

  @override
  String shareText(String content) {
    return '$content \n\nSdíleno v aplikaci Codex.';
  }

  @override
  String get timeJustNow => 'Právě teď';

  @override
  String timeMinutes(int count) {
    return 'před $count minutami';
  }

  @override
  String timeHours(int count) {
    return 'před $count hodinami';
  }

  @override
  String timeDays(int count) {
    return 'před $count dny';
  }

  @override
  String get popularSearches => 'Populární vyhledávání';

  @override
  String get discussionsTab => 'Diskuse';

  @override
  String get booksTab => 'knihy';

  @override
  String get noDiscussionFound => 'Nebyla nalezena žádná odpovídající diskuze.';

  @override
  String get incomeSection => 'příjem';

  @override
  String get blockUser => 'Blokovaní uživatelé';

  @override
  String get noBlockedUsers => 'Žádní blokovaní uživatelé.';

  @override
  String get unblockSuccess => 'Uživatel odblokován.';

  @override
  String get userBlocked => 'Uživatel zablokován';

  @override
  String get reportSent => 'Zpráva odeslána.';

  @override
  String get userBlockedDescription =>
      'Tento profil nemůžete zobrazit, protože jste tohoto uživatele zablokovali.';

  @override
  String get unblockUserCapital => 'ODBLOKOVAT';

  @override
  String get addToList => 'Přidat do seznamu';

  @override
  String get createNewList => 'Vytvořit nový seznam';

  @override
  String get listNameHint => 'Název seznamu (např.: Smutné příběhy)';

  @override
  String get noListsYet => 'Zatím nemáte žádné seznamy.';

  @override
  String get untitledList => 'Seznam bez názvu';

  @override
  String get seeAll => 'Zobrazit vše';

  @override
  String get noTrendingTags => 'Zatím žádné populární značky';

  @override
  String get quickSearch => 'Rychlé vyhledávání';

  @override
  String get trendingTitle => 'Trendy pro vás';

  @override
  String get confirmPassword => 'Potvrďte nové heslo';

  @override
  String get passwordsDoNotMatch => 'Hesla se neshodují.';

  @override
  String get usernameAlreadyExists =>
      'Uživatelské jméno je již obsazeno, zkuste prosím jiné.';

  @override
  String get googleAccountRestored => 'Starý účet byl úspěšně obnoven.';

  @override
  String get ageRequiredForGoogle => 'Pokračujte výběrem data narození.';

  @override
  String get emailAlreadyInUse => 'E-mail se již používá.';

  @override
  String get weakPassword => 'Heslo je příliš slabé.';

  @override
  String get passwordWrong => 'Nesprávné heslo';

  @override
  String get logoutConfirmation => 'Opravdu se chcete odhlásit?';

  @override
  String get pioneerBadge => 'Průkopník';

  @override
  String get pioneerBadgeDesc => 'První člen Codexu';

  @override
  String registrationRank(int rank) {
    return 'Registrační pořadí: $rank';
  }

  @override
  String get verifiedBadge => 'Ověřeno';

  @override
  String get verifiedBadgeDesc => 'Ověřený spisovatel';

  @override
  String get wordHunterDesc => 'Nalezeno 10 000 slov';

  @override
  String get chapterBeastDesc => 'Přečtěte si 50 kapitol';

  @override
  String get genreTravelerDesc => 'Čtěte v 5 různých žánrech';

  @override
  String get marathonRunnerDesc => 'Čtěte 3 hodiny nepřetržitě';

  @override
  String get speedReaderDesc => 'Knihu jsem dokončil za jeden den';

  @override
  String get libraryWormDesc => 'Do knihovny přidáno 20 knih';

  @override
  String get loyalReaderDesc => 'Přihlášeno 7 dní v řadě';

  @override
  String get consistencyKingDesc => 'Psal každý den po dobu jednoho měsíce';

  @override
  String get bestSellerDesc => 'Oslovil 1000 čtenářů';

  @override
  String get lordOfWordsDesc => 'Napsal přes 100 000 slov';

  @override
  String get firstStepDesc => 'Zveřejněna první povídka';

  @override
  String get sharerDesc => 'Sdílel 10 příběhů s přáteli';

  @override
  String get patronDesc => 'Podpořil autora mincemi';

  @override
  String get founderDesc => 'Jeden z prvních 100 členů';

  @override
  String get like => 'Jako';

  @override
  String get nope => 'Ne';

  @override
  String get superLike => 'Super Like';

  @override
  String get swipeLimitReached => 'Dosáhli jste denního limitu přejetí!';

  @override
  String get hour => 'hodina';

  @override
  String get minute => 'min';

  @override
  String get second => 'sek';

  @override
  String get charImageLabel => 'Obrázek postavy';

  @override
  String get editEntry => 'Upravit záznam';

  @override
  String get type => 'Typ';

  @override
  String get noEntriesYet => 'Zatím žádné záznamy.';

  @override
  String get editEvent => 'Upravit událost';

  @override
  String get noEventsYet => 'Zatím žádné události.';

  @override
  String get search => 'Hledat';

  @override
  String get matureContentInfo =>
      'Obsahuje tento příběh obsah pro dospělé (násilí, slang nebo sexualita)?';

  @override
  String get freeChaptersCount => 'Počet volných kapitol';

  @override
  String get storyTitleHint => 'Dejte svému příběhu název...';

  @override
  String get freeChaptersCountLabel => 'Počet volných kapitol';

  @override
  String get storySummaryHint => 'Napište krátké shrnutí hákovým čtenářům.';

  @override
  String get trending => 'Trendy';

  @override
  String get newLabel => 'NOVÉ';

  @override
  String get mostPopularWork => 'Nejoblíbenější práce';

  @override
  String get joinedAt => 'Připojil se v';

  @override
  String get socialMedia => 'Sociální média';

  @override
  String get months => 'měsíce';

  @override
  String get paymentMethodInfo => 'Informace o způsobu platby';

  @override
  String get paymentMethodHint => 'Vyberte nebo přidejte platební metodu';

  @override
  String get systemDeduction => 'Systémový odpočet';

  @override
  String get popularFeed => 'Populární zdroj';

  @override
  String get discussionSearchHint => 'Vyhledat knihu, téma nebo značku...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zobrazit $count odpovědí',
      one: 'Zobrazit 1 odpověď',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Příběhy',
      one: '1 Příběh',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Podívejte se na seznam \'$name\'! Obsahuje $name příběhy.';
  }

  @override
  String get sharePost => 'Sdílejte';

  @override
  String get noDiscussions => 'Tady ticho. Prolomte ticho!';

  @override
  String get social => 'Sociální';

  @override
  String get system => 'Systém';

  @override
  String get notificationsTitle => 'Oznámení';

  @override
  String get unblockUser => 'Odblokovat';

  @override
  String get charactersLabel => 'Postavy';

  @override
  String get today => 'dnes';

  @override
  String get startDiscussion => 'Zahájit diskusi';

  @override
  String get reportPost => 'Zpráva';

  @override
  String get legalSection => 'Právní';

  @override
  String get noTrending => 'Zatím žádné trendy';

  @override
  String get amount => 'Částka';

  @override
  String get invalidFeaturedCleared =>
      'Neplatné vybrané položky byly odstraněny.';

  @override
  String get blockConfirmation => 'Opravdu chcete tohoto uživatele zablokovat?';

  @override
  String get recommendationsForYou => 'Doporučení pro vás';

  @override
  String get noRecommendations => 'Zatím žádná doporučení.';

  @override
  String get noStoriesFound => 'Nebyly nalezeny žádné příběhy.';

  @override
  String get users => 'Uživatelé';

  @override
  String get searchForUsers => 'Zadejte a vyhledejte uživatele...';

  @override
  String get noUsersFound => 'Nebyli nalezeni žádní uživatelé.';

  @override
  String get requests => 'Žádosti';

  @override
  String get matches => 'Zápasy';

  @override
  String get noMatchesYet => 'Zatím žádné zápasy.';

  @override
  String get selected => 'Vybráno';

  @override
  String get mostLikedChapter => 'Nejoblíbenější kapitola';

  @override
  String get cantMessage => 'Nelze odeslat zprávu';

  @override
  String get copy => 'Kopírovat';

  @override
  String get addSection => 'Přidat sekci';

  @override
  String get popularTags => 'Populární tagy';

  @override
  String get writerStats => 'Statistiky spisovatele';

  @override
  String get mustLogin => 'Musíte se přihlásit';

  @override
  String get readyToExploreWorld => 'Jste připraveni objevovat nové světy?';

  @override
  String get viewWorld => 'Zobrazit svět';

  @override
  String get resume => 'Pokračovat';

  @override
  String get finish => 'Dokončit';

  @override
  String get tags => 'Tagy';

  @override
  String get adultContentWarning => 'Upozornění na obsah pro dospělé (18+)';

  @override
  String get freeChapters => 'Volné kapitoly';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Uživatel';

  @override
  String get photoSent => '📸Fotka odeslána';

  @override
  String get photoMessage2 => '📸 Fotka';

  @override
  String get contentLoadError => 'Chyba při načítání obsahu.';

  @override
  String get paymentError => 'Chyba platby';

  @override
  String get errorGeneric => 'Chyba';

  @override
  String get storyLanguage => 'Jazyk příběhu';

  @override
  String get contentLanguagePref => 'Předvolba jazyka obsahu';

  @override
  String get contentLangDesc =>
      'Jaký jazykový obsah byste rádi viděli na stránce Prozkoumat?';

  @override
  String get contentSection => 'OBSAH';

  @override
  String get chinese => 'čínština';

  @override
  String get hindi => 'hindština';

  @override
  String get portuguese => 'portugalština';

  @override
  String get japanese => 'Japonci';

  @override
  String get arabic => 'arabština';

  @override
  String get korean => 'korejský';

  @override
  String get sendFeedback => 'Odeslat zpětnou vazbu';

  @override
  String get feedbackPlaceholder => 'Napište chybu, návrh nebo stížnost...';

  @override
  String get feedbackSent => 'Zpráva odeslána!';

  @override
  String get noFeedback => 'Zatím žádné zprávy.';

  @override
  String get writeReply => 'Napište svou odpověď...';

  @override
  String get replySent => 'Odpověď odeslána!';

  @override
  String get systemAndFeedback => 'Systém';

  @override
  String get signature => 'Podpis';

  @override
  String get codexTeam => 'Tým CODEX';

  @override
  String get feedbackTitle => 'Zpětná vazba';

  @override
  String get feedbackSubtitle => 'Rádi bychom od vás slyšeli!';

  @override
  String get feedbackHint => 'Sem napište svůj názor...';

  @override
  String get feedbackError =>
      'Zpětnou vazbu se nepodařilo odeslat. Zkuste to znovu později.';

  @override
  String get feedbackTypeLabel => 'Typ zpětné vazby';

  @override
  String get bugReport => 'Zpráva o chybě';

  @override
  String get featureRequest => 'Žádost o funkci';

  @override
  String get generalFeedback => 'Obecná zpětná vazba';

  @override
  String get selectFeedbackType => 'Vyberte typ zpětné vazby';

  @override
  String get feedbackTypeRequired => 'Typ zpětné vazby je povinný.';

  @override
  String get yourMessage => 'Vaše zpráva';

  @override
  String get adminReply => 'Odpověď správce';

  @override
  String get waitingForReply => 'Čekání na odpověď...';

  @override
  String get updateAvailableTitle => 'K dispozici nová aktualizace!';

  @override
  String get updateAvailableDesc =>
      'Stáhněte si aktualizaci pro lepší zážitek a nové funkce.';

  @override
  String get updateRequiredDesc =>
      'Chcete-li aplikaci nadále používat, musíte tuto aktualizaci nainstalovat.';

  @override
  String get updateNowButton => 'Aktualizovat nyní';

  @override
  String get updateLaterButton => 'Později';

  @override
  String get updateRequiredWarning => 'Tato aktualizace je povinná';

  @override
  String get tutorialHomeWalletTitle => 'Peněženka a obchod';

  @override
  String get tutorialHomeWalletDesc =>
      'Podívejte se na svůj zůstatek Codex Coin a nakupujte nové mince v obchodě.';

  @override
  String get tutorialHomeNotificationsTitle => 'Oznámení';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Získejte okamžitá oznámení o svých příbězích a nových sledujících.';

  @override
  String get tutorialHomeChatTitle => 'Zprávy';

  @override
  String get tutorialHomeChatDesc =>
      'Zpráva s ostatními spisovateli a čtenáři.';

  @override
  String get tutorialHomeForumTitle => 'Fórum a diskuse';

  @override
  String get tutorialHomeForumDesc =>
      'Zde můžete komunikovat s komunitou a diskutovat o tématech.';

  @override
  String get tutorialHomeWriteTitle => 'Napište příběh';

  @override
  String get tutorialHomeWriteDesc =>
      'Kliknutím na toto tlačítko vytvoříte svůj vlastní příběh a oznámíte jej světu.';

  @override
  String get tutorialHomeProfileTitle => 'Můj profil';

  @override
  String get tutorialHomeProfileDesc =>
      'Zde můžete spravovat své příběhy a nastavení profilu.';

  @override
  String get tutorialHomeMatchTitle => 'Zápas spisovatele';

  @override
  String get tutorialHomeMatchDesc =>
      'Pomocí tohoto tlačítka můžete objevit nové autory a spojit se s nimi! Zkusme to.';

  @override
  String get tutorialChatNewMsgTitle => 'Nová zpráva';

  @override
  String get tutorialChatNewMsgDesc => 'Zde začněte nový chat.';

  @override
  String get tutorialChatSearchTitle => 'Hledat';

  @override
  String get tutorialChatSearchDesc =>
      'Vyhledávejte ve svých stávajících chatech.';

  @override
  String get tutorialProfileEditTitle => 'Upravit profil';

  @override
  String get tutorialProfileEditDesc =>
      'Zde aktualizujte svůj životopis, uživatelské jméno a profilové fotografie.';

  @override
  String get tutorialProfileSettingsTitle => 'Nastavení';

  @override
  String get tutorialProfileSettingsDesc =>
      'Zde můžete spravovat předvolby aplikací, nastavení soukromí a motiv.';

  @override
  String get tutorialSearchTitle => 'Komplexní vyhledávání';

  @override
  String get tutorialSearchDesc =>
      'Vyhledávejte podle názvu příběhu, autora nebo klíčových slov.';

  @override
  String get tutorialSearchCategoriesTitle => 'Kategorie';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Filtrujte příběhy výběrem žánrů, které vás zajímají.';

  @override
  String get tutorialDiscussionTitle => 'Diskuzní témata';

  @override
  String get tutorialDiscussionDesc =>
      'Podívejte se na aktuální diskuse, kde můžete komunikovat s komunitou.';

  @override
  String get tutorialDiscussionAddTitle => 'Otevřít nové téma';

  @override
  String get tutorialDiscussionAddDesc =>
      'Toto tlačítko použijte k zahájení vlastního diskusního tématu.';

  @override
  String get tutorialCoinPackagesTitle => 'Balíčky mincí Codex';

  @override
  String get tutorialCoinPackagesDesc =>
      'Získejte mince pro přístup k originálním příběhům a podporu spisovatelů.';

  @override
  String get tutorialCoinFreeTitle => 'Zdarma mince';

  @override
  String get tutorialCoinFreeDesc =>
      'Vydělávejte coiny zdarma sledováním reklam nebo denních bonusů.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Filtry hodnocení';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Prohlédněte si týdenní, měsíční nebo všechna nejlepší data.';

  @override
  String get tutorialLeaderboardListTitle => 'pódium';

  @override
  String get tutorialLeaderboardListDesc =>
      'Objevte nejoblíbenější spisovatele a příběhy aplikace.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Obálka příběhu';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Nahrajte působivou titulní fotku, abyste na čtenáře udělali dojem.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Podrobnosti příběhu';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Definujte svůj příběh nastavením názvu, shrnutí a žánrů.';

  @override
  String get tutorialWriteStatsTitle => 'Statistiky spisovatele';

  @override
  String get tutorialWriteStatsDesc =>
      'Zde sledujte celkový počet přečtení, lajků a sledujících vašich příběhů.';

  @override
  String get tutorialWriteCreateTitle => 'Vytvořit nový příběh';

  @override
  String get tutorialWriteCreateDesc =>
      'Popusťte uzdu své fantazii! Pomocí tohoto tlačítka můžete začít psát nový příběh.';

  @override
  String get tutorialReadingSettingsTitle => 'Nastavení vzhledu';

  @override
  String get tutorialReadingSettingsDesc =>
      'Upravte velikost písma, typ a barvu pozadí, jak chcete.';

  @override
  String get tutorialReadingTtsTitle => 'Hlasové čtení';

  @override
  String get tutorialReadingTtsDesc =>
      'Chcete si poslechnout příběh? Spusťte hlasové čtení tímto tlačítkem.';

  @override
  String get tutorialReadingLikeTitle => 'Lajkujte a komentujte';

  @override
  String get tutorialReadingLikeDesc =>
      'Lajkujte příběh, abyste podpořili autora a podělte se o své myšlenky v komentářích.';

  @override
  String get tutorialMatchCardTitle => 'Spisovatelské karty';

  @override
  String get tutorialMatchCardDesc =>
      'Podívejte se na profily spisovatelů a populární příběhy zde.';

  @override
  String get tutorialMatchLikeTitle => 'Jako';

  @override
  String get tutorialMatchLikeDesc =>
      'Přejeďte prstem doprava nebo stiskněte toto tlačítko, abyste označili, že se spisovatel líbí.';

  @override
  String get tutorialMatchDislikeTitle => 'Pass';

  @override
  String get tutorialMatchDislikeDesc =>
      'Pokud nemáte zájem, přejeďte prstem doleva nebo stiskněte toto tlačítko.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Super Like';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Líbilo se hodně? Super rád upoutá pozornost!';

  @override
  String get tutorialSkip => 'PŘESKOČIT';

  @override
  String get tutorialContinueReadingTitle => 'Pokračovat ve čtení';

  @override
  String get tutorialContinueReadingDesc =>
      'Pokračujte ve svých příbězích tam, kde jste skončili.';

  @override
  String get tutorialStoryCardsTitle => 'Karty příběhů';

  @override
  String get tutorialStoryCardsDesc =>
      'Klepnutím zahájíte čtení nebo zobrazíte podrobnosti.';

  @override
  String get tutorialLibraryTitle => 'Vaše knihovna';

  @override
  String get tutorialLibraryDesc =>
      'Zde získáte přístup ke svým uloženým příběhům, staženým souborům a seznamům četby.';

  @override
  String get tutorialMenuSettingsTitle => 'Nabídka a Nastavení';

  @override
  String get tutorialMenuSettingsDesc =>
      'V této nabídce najdete nastavení, možnosti motivu, výsledkovou tabulku a další.';

  @override
  String get tutorialWelcomeTitle => 'Vítejte v Codexu!';

  @override
  String get tutorialWelcomeDesc =>
      'Pojďme vám aplikaci představit. Klepnutím kamkoli můžete pokračovat nebo přeskočit prohlídku.';

  @override
  String get totalLabel => 'celkem';

  @override
  String get reactionsLabel => 'Reakce';

  @override
  String get voiceNotesLabel => 'Hlasové poznámky';

  @override
  String get recordLabel => 'Záznam';

  @override
  String get noVoiceNotes => 'Zatím žádné hlasové poznámky';

  @override
  String get firstVoiceNotePrompt => 'Zanechte první hlasovou poznámku!';

  @override
  String get microphonePermissionRequired =>
      'Je vyžadováno povolení k mikrofonu';

  @override
  String get saveVoiceNote => 'Uložit hlasovou poznámku';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Hlasový záznam pro odstavec $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Max $time';
  }

  @override
  String get startRecordingPrompt => 'Klepnutím na tlačítko spustíte nahrávání';

  @override
  String get voiceNoteUploadError => 'Nahrání hlasové poznámky se nezdařilo';

  @override
  String get report => 'Zpráva';

  @override
  String get podcastStudio => 'Podcast Studio';

  @override
  String get soundEffects => 'Zvukové efekty';

  @override
  String get startNarrationPrompt =>
      'Klepnutím na tlačítko nahrávání zahájíte vyprávění kapitoly';

  @override
  String get narrationUploading => 'Nahrávání vyprávění...';

  @override
  String get narrationUploadSuccess => 'Úspěšně nahráno!';

  @override
  String get narrationUploadError => 'Nahrání se nezdařilo';

  @override
  String get selectNarration => 'Vyberte Vyprávění';

  @override
  String narratorLabel(String name) {
    return 'Vypravěč: $name';
  }

  @override
  String get noNarrations => 'Zatím žádné vyprávění';

  @override
  String get firstNarrationPrompt => 'Natočte první audioknihu!';

  @override
  String get pendingNarrationsEmpty => 'Žádné nevyřízené vyprávění';

  @override
  String get approve => 'Schválit';

  @override
  String get nowPlaying => 'NYNÍ HRANÍ';

  @override
  String get sleepTimer => 'Časovač spánku';

  @override
  String minutesLabel(int minutes) {
    return '$minutes minut';
  }

  @override
  String get endOfChapter => 'Konec kapitoly';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Zastavte po $minutes minutách';
  }

  @override
  String get newAudioChapter => 'Nová kapitola o zvuku';

  @override
  String get editAudioChapter => 'Upravit kapitolu';

  @override
  String get recordingStatusLabel => 'Nahrávání...';

  @override
  String get recordingCompleteLabel => 'Záznam dokončen';

  @override
  String get rerecordLabel => 'Znovu nahrát';

  @override
  String get readyToRecordLabel => 'Připraveno k záznamu';

  @override
  String get startRecordingActionLabel =>
      'Klepnutím na tlačítko spustíte nahrávání';

  @override
  String get storyFormat => 'Formát příběhu';

  @override
  String get writtenStory => 'Napsaný příběh';

  @override
  String get writeText => 'Napište jako text';

  @override
  String get audioStory => 'Audio příběh';

  @override
  String get recordAudio => 'Nahrajte jako zvuk';

  @override
  String get audioStoryInfo =>
      'Svůj příběh nahrajete jako audio. Každou kapitolu můžete číst pomocí mikrofonu.';

  @override
  String get effectRain => 'déšť';

  @override
  String get effectThunder => 'hrom';

  @override
  String get effectWind => 'Vítr';

  @override
  String get effectFire => 'Oheň';

  @override
  String get effectOcean => 'Oceánské vlny';

  @override
  String get effectBirds => 'Ptáci';

  @override
  String get effectFootsteps => 'Stopy';

  @override
  String get effectDoor => 'Otevírání dveří';

  @override
  String get effectKnock => 'Klepání na dveře';

  @override
  String get effectGlass => 'Rozbití skla';

  @override
  String get effectSuspense => 'Napětí';

  @override
  String get effectRomantic => 'Romantické';

  @override
  String get effectHappy => 'Šťastný';

  @override
  String get effectSad => 'Smutný';

  @override
  String get effectHorror => 'Hrůza';

  @override
  String get effectCrowd => 'Dav';

  @override
  String get effectCity => 'město';

  @override
  String get effectForest => 'Les';

  @override
  String get anonymousLabel => 'Anonymní';

  @override
  String get categoryNature => 'Příroda';

  @override
  String get categoryAction => 'Akce';

  @override
  String get categoryMusic => 'Hudba';

  @override
  String get categoryAmbience => 'Prostředí';

  @override
  String get pleaseEnterChapterTitle => 'Zadejte název kapitoly';

  @override
  String get pleaseRecordAudio => 'Nahrajte prosím zvuk';

  @override
  String get paragraph => 'Odstavec';

  @override
  String get noPendingNarrations => 'Žádné nevyřízené vyprávění';

  @override
  String effectsCount(int count) {
    return '$count efekty';
  }

  @override
  String get studioGain => 'zisk';

  @override
  String get studioReverb => 'Reverb';

  @override
  String get studioNoiseReduction => 'Redukce šumu';

  @override
  String get micSettings => 'Nastavení mikrofonu';

  @override
  String get waveform => 'Průběh';

  @override
  String get fromYourVoice => 'Z vašeho hlasu';

  @override
  String get listenNow => 'Poslouchejte hned';

  @override
  String get minutes => 'minut';

  @override
  String get effectPiano => 'klavír';

  @override
  String get speed => 'Rychlost';

  @override
  String get likeVerb => 'Jako';

  @override
  String get studioRecording => 'Nahrávání';

  @override
  String get studioPaused => 'Pozastaveno';

  @override
  String get studioResume => 'Pokračovat';

  @override
  String get studioStop => 'Přestaň';

  @override
  String get studioTrimStart => 'Trim Start';

  @override
  String get studioTrimEnd => 'Oříznout konec';

  @override
  String get studioDeleteSegment => 'Smazat segment';

  @override
  String get studioNoiseRemoval => 'Odstranění hluku';

  @override
  String get studioAudioCleaning => 'Čištění zvuku';

  @override
  String get studioEffectsLibrary => 'Knihovna efektů';

  @override
  String get authorNote => 'Poznámka autora';

  @override
  String get listenAuthorNote => 'Poslechněte si poznámku autora';

  @override
  String get addToCollection => 'Přidat do sbírky';

  @override
  String get createCollection => 'Vytvořit sbírku';

  @override
  String get collectionName => 'Název sbírky';

  @override
  String get myCollections => 'Moje sbírky';

  @override
  String get readyToRecord => 'Připraveno k záznamu';

  @override
  String get script => 'Skript';

  @override
  String get autoScroll => 'Auto Scroll';

  @override
  String get discardRecordingTitle => 'Zahodit záznam';

  @override
  String get discardRecordingDesc => 'Zahodit popis záznamu';

  @override
  String get uploadSuccess => 'Nahrání proběhlo úspěšně';

  @override
  String uploadFailed(String error) {
    return 'Nahrání se nezdařilo';
  }

  @override
  String get narrationPublishedTitle => 'Vyprávění Publikováno';

  @override
  String get narrationPublishedDesc => 'Vyprávění Zveřejněno Popis';

  @override
  String get micPermissionRequired => 'Je vyžadováno povolení k mikrofonu';

  @override
  String get giftLabel => 'Dárkový štítek';

  @override
  String get bookmark => 'Záložka';

  @override
  String get bookmarkAdded => 'Přidána záložka';

  @override
  String get bookmarkRemoved => 'Záložka byla odstraněna';

  @override
  String get selectGift => 'Vyberte Dárek';

  @override
  String giftSent(String name) {
    return 'Dárek odeslán na adresu: $name';
  }

  @override
  String get premiumListening => 'Prémiový poslech';

  @override
  String get noCollectionsYet => 'Zatím žádné sbírky.';

  @override
  String get createFirstCollection => 'Vytvořte svou první sbírku!';

  @override
  String storiesCount(int count) {
    return '$count příběhů';
  }

  @override
  String get addedToCollection => 'Přidáno do sbírky';

  @override
  String get removedFromCollection => 'Odebráno ze sbírky';

  @override
  String get reviewRecording => 'Kontrola záznamu';

  @override
  String get rerecord => 'Znovu nahrát';

  @override
  String get exitRecordingTitle => 'Ukončit nahrávání';

  @override
  String get exitRecordingMessage => 'Ukončit záznam zprávy';

  @override
  String get effectAdded => 'Efekt přidán';

  @override
  String get cutRegions => 'Řez regionů';

  @override
  String get recording => 'Nahrávání';

  @override
  String get ready => 'Připraveno';

  @override
  String get voiceNote => 'Hlasová poznámka';

  @override
  String get ecoCancellation => 'Ekologické zrušení';

  @override
  String get audioCompression => 'Komprese zvuku';

  @override
  String get scriptReading => 'Čtení';

  @override
  String get scriptWriting => 'Psaní';

  @override
  String get scriptWritingHint => 'Tip pro psaní skriptů';

  @override
  String get enterScriptHint => 'Zadejte nápovědu ke skriptu';

  @override
  String get audioEditor => 'Zvukový editor';

  @override
  String get trimAudio => 'Oříznout zvuk';

  @override
  String get audioEffects => 'Zvukové efekty';

  @override
  String get fadeEffects => 'Efekty slábnutí';

  @override
  String get backgroundMusic => 'Hudba na pozadí';

  @override
  String get noiseReduction => 'Redukce šumu';

  @override
  String get bassBoost => 'Zesílení basů';

  @override
  String get reverb => 'Reverb';

  @override
  String get duration => 'Doba trvání';

  @override
  String get applyChanges => 'Použít změny';

  @override
  String get bgMusicRain => 'déšť';

  @override
  String get bgMusicForest => 'Les';

  @override
  String get bgMusicPiano => 'klavír';

  @override
  String get bgMusicLofi => 'Lofi';

  @override
  String get bgMusicOcean => 'oceán';

  @override
  String get bgMusicCafe => 'Kavárna';

  @override
  String get equalizer => 'Ekvalizér';

  @override
  String get bass => 'Baskytara';

  @override
  String get treble => 'Výšky';

  @override
  String get reset => 'Resetovat';

  @override
  String get addBookmark => 'Přidat záložku';

  @override
  String get bookmarks => 'Záložky';

  @override
  String get noBookmarks => 'Zatím žádné záložky.';

  @override
  String get downloadForOffline => 'Stáhnout offline';

  @override
  String get downloading => 'Stahování...';

  @override
  String get deleteDownload => 'Smazat stahování';

  @override
  String get deleteDownloadConfirm => 'Smazat stahování Potvrdit';

  @override
  String get shareAtTime => 'Sdílejte v čase';

  @override
  String get searchWord => 'Hledat slovo';

  @override
  String get chapterTitle => 'Název kapitoly';

  @override
  String get apply => 'Použít';

  @override
  String get maxDistance => 'Maximální vzdálenost';

  @override
  String get defaultUserName => 'Uživatel';

  @override
  String get insufficientCoinsForSuperLike =>
      'Nedostatek coinů pro Editor\'s Choice!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'Příběh nenalezen';

  @override
  String get continueListening => 'Pokračovat v poslechu';

  @override
  String get continueReadingPrefix => 'Kde jsi odešel:';

  @override
  String get startListening => 'ZAČNĚTE POSLOUCHAT';

  @override
  String get minutesAbbr => 'min';

  @override
  String get audioNote => 'Zvuková poznámka';

  @override
  String get commentAction => 'Komentář';

  @override
  String get commentNotificationTitle => 'Nový komentář k vašemu příběhu! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username okomentoval citát: \"$username\"';
  }

  @override
  String get tokenError => 'Informace o tokenu nejsou k dispozici.';

  @override
  String get socialLikeNotifTitle => 'Nový Like';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name olajkoval váš příspěvek: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'Nová odpověď';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name odpověděl na váš příspěvek: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Citováno';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name citoval váš příspěvek: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'Znovu zveřejněno';

  @override
  String socialRepostNotifBody(String name) {
    return '$name znovu zveřejnil váš příspěvek.';
  }

  @override
  String get codexCoinRateTR => '1 Codex Coin = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 Codex Coin = 0,20';

  @override
  String codexCoinLabel(int amount) {
    return 'částka CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Správa a nastavení';

  @override
  String get loginRequired => 'Přihlaste se prosím';

  @override
  String get noDrafts => 'Nebyly nalezeny žádné koncepty.';

  @override
  String get defaultShareText => 'Citace z příběhů Codex...';

  @override
  String get requiredField => 'Toto pole je povinné';

  @override
  String get passwordMismatch => 'Hesla se neshodují';

  @override
  String get other => 'Jiné';

  @override
  String get postUpdated => 'Příspěvek aktualizován!';

  @override
  String get commentDeleted => 'Komentář smazán!';

  @override
  String get editComment => 'Upravit komentář';

  @override
  String get commentUpdated => 'Komentář aktualizován!';

  @override
  String get userBlockedYou => 'Tento uživatel vás zablokoval';

  @override
  String get unblock => 'Odblokovat';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'AKTIVNÍ';

  @override
  String get premiumFeatureNoAds => 'Zážitek bez reklam';

  @override
  String get premiumFeatureMonthlyCoins => '45 Codex Coins každý měsíc';

  @override
  String get premiumFeatureBadge => 'Exkluzivní prémiový odznak';

  @override
  String premiumExpiryDate(String date) {
    return 'Vyprší: $date';
  }

  @override
  String get purchaseButton => 'Nákup';

  @override
  String get restorePurchases => 'Obnovit nákupy';

  @override
  String get coinPackageSubtitle => 'Balíček Codex Coin';

  @override
  String get premiumActivated => 'Prémiové členství aktivováno! 🎉';

  @override
  String get giftReceivedTitle => 'Dárek přijat! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName vám poslal $senderName coiny za \'$senderName\'!';
  }

  @override
  String get giftSentTitle => 'Dárek odeslán ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Autorovi $amount jste poslali $amount coiny.';
  }

  @override
  String get premiumActiveTitle => 'Premium Active! 🌟';

  @override
  String get premiumActiveBody =>
      'Vaše členství Codex Premium je úspěšně aktivováno. Díky!';

  @override
  String get coinsLoadedTitle => 'Mince nabity 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Coins přidány na váš účet. Příjemné čtení!';
  }

  @override
  String get editorsChoiceDesc => 'Povinná četba, určitě se podívejte';

  @override
  String get channels => 'Kanály';

  @override
  String get createChannel => 'Vytvořit kanál';

  @override
  String get channelDesc => 'Popis';

  @override
  String get channelNameHint => 'Příklad: Knižní klub';

  @override
  String get joinChannel => 'Připojte se ke kanálu';

  @override
  String get channelMembers => 'členové';

  @override
  String get noChannels => 'Zatím žádné kanály. Vytvořte si jeden!';

  @override
  String get createChannelTitle => 'Vytvořit kanál';

  @override
  String get noPinnedMessages => 'Žádné připnuté zprávy.';

  @override
  String pinnedBy(String senderName) {
    return 'Připnuto uživatelem $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Aktivní pomalý režim. Čekejte prosím ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Nahrávání médií...';

  @override
  String get shareImage => 'Sdílet obrázek';

  @override
  String get shareVideo => 'Sdílejte video';

  @override
  String get camera => 'Fotoaparát';

  @override
  String get moderationSettings => 'Nastavení moderování';

  @override
  String get slowMode => 'Pomalý režim';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s čekací doba mezi zprávami';
  }

  @override
  String get selectDuration => 'Vyberte dobu trvání';

  @override
  String userMutedFor(String duration) {
    return 'Uživatel ztlumen pro $duration';
  }

  @override
  String get myProfile => 'Můj profil';

  @override
  String get promoteToAdmin => 'Povýšit na správce';

  @override
  String get demoteAdmin => 'Odebrat správce';

  @override
  String get muteUser => 'Ztlumit';

  @override
  String get kick => 'Kopni';

  @override
  String get ban => 'Zákaz';

  @override
  String get unpinMessage => 'Odepnout zprávu';

  @override
  String get pinMessage => 'Připnout zprávu';

  @override
  String welcomeToRoom(String roomName) {
    return 'Vítejte v pokoji # $roomName!';
  }

  @override
  String get startConversation => 'Zahajte konverzaci.';

  @override
  String get typeToSearch => 'Zadejte a vyhledejte';

  @override
  String noResultsFor(String query) {
    return 'Žádné výsledky pro „$query“';
  }

  @override
  String get changePassword => 'Změnit heslo';

  @override
  String get oldPassword => 'Staré heslo';

  @override
  String get newPassword => 'Nové heslo';

  @override
  String get passwordRequired => 'Je vyžadováno heslo';

  @override
  String get incorrectPassword => 'Nesprávné heslo';

  @override
  String get passwordUpdated => 'Heslo bylo úspěšně aktualizováno';

  @override
  String enterRoomPassword(String roomName) {
    return 'Zadejte heslo pro #$roomName';
  }

  @override
  String get textChannels => 'TEXTOVÉ KANÁLY';

  @override
  String get createTextChannel => 'Vytvořit textový kanál';

  @override
  String get textChannel => 'Textový kanál';

  @override
  String get lockedChannel => 'Uzamčený kanál (šifrovaný)';

  @override
  String get editChannel => 'Upravit kanál';

  @override
  String get channelDescription => 'Popis kanálu';

  @override
  String get members => 'ČLENOVÉ';

  @override
  String get online => 'ONLINE';

  @override
  String get offline => 'Offline';

  @override
  String get owner => 'vlastník';

  @override
  String get admin => 'Admin';

  @override
  String slowModeDesc(int seconds) {
    return 'Členové mohou posílat zprávy každých $seconds sekund.';
  }

  @override
  String get channelCreated => 'Kanál byl úspěšně vytvořen';

  @override
  String get channelDeleted => 'Kanál byl smazán';

  @override
  String get deleteChannelConfirm =>
      'Opravdu chcete tento kanál smazat? Nelze vrátit zpět.';

  @override
  String get leaveChannelConfirm => 'Opravdu chcete opustit tento kanál?';

  @override
  String get messagePinned => 'Zpráva připnuta';

  @override
  String get messageUnpinned => 'Zpráva odepnuta';

  @override
  String get searchChannels => 'Hledat kanály';

  @override
  String get searchMembers => 'Hledat členy';

  @override
  String get noMembers => 'Nebyli nalezeni žádní členové';

  @override
  String get gallery => 'Galerie';

  @override
  String get copyText => 'Kopírovat text';

  @override
  String get readingListCreated => 'Seznam četby byl vytvořen';

  @override
  String get readingListDeleted => 'Seznam četby byl smazán';

  @override
  String get addToReadingList => 'Přidat do seznamu četby';

  @override
  String get createReadingList => 'Vytvořte seznam četby';

  @override
  String get publicList => 'Veřejné';

  @override
  String get privateList => 'Soukromý seznam';

  @override
  String get emptyReadingList => 'Tento seznam čtení je prázdný';

  @override
  String get join => 'Připojte se';

  @override
  String get required => 'Povinné';

  @override
  String get closeSearch => 'Zavřít vyhledávání';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Podívejte se na seznam čtení \'$listName\', který jsem vytvořil na Codexu! Obsahuje $listName skvělé příběhy.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Můj seznam četby kodexu: $listName';
  }

  @override
  String get noReadingListsCreated => 'Zatím jste nevytvořili žádné seznamy.';

  @override
  String get noPublicReadingLists =>
      'Žádné veřejné seznamy pro tohoto uživatele.';

  @override
  String get untitledCollection => 'Kolekce bez názvu';

  @override
  String get shareList => 'Sdílet seznam';

  @override
  String get addMembers => 'Přidat členy';

  @override
  String get broadcastChannel => 'Vysílací kanál';

  @override
  String get broadcastRoom => 'Vysílací místnost';

  @override
  String get onlyAdminsCanPostInRoom =>
      'V této místnosti mohou přispívat pouze administrátoři.';

  @override
  String get roomCapacity => 'Kapacita místnosti';

  @override
  String get unlimited => 'Neomezené';

  @override
  String usersCount(int count) {
    return '$count Uživatelé';
  }

  @override
  String get roomFull => 'Pokoj plný';

  @override
  String get joinRoom => 'Připojte se k místnosti';

  @override
  String chapterAge(String age) {
    return 'Kapitola $age';
  }

  @override
  String get synopsis => 'Synopse';

  @override
  String get nextBook => 'Další kniha';

  @override
  String get currentlyReading => 'Aktuálně čtení';

  @override
  String get editorsChoiceAction => 'Volba editora';

  @override
  String matchScore(int score) {
    return '%$score Shoda';
  }

  @override
  String get nearby => 'Nedaleko';

  @override
  String get editMatchProfile => 'Upravit profil zápasu';

  @override
  String get photosMax5 => 'Fotografie (max. 6)';

  @override
  String get booksReadCount => 'Přečtené knihy';

  @override
  String get favoriteBook => 'Oblíbená kniha';

  @override
  String get top10Books => 'Oblíbené knihy';

  @override
  String get bookLabel => 'Kniha';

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
  String get publishedANewStory => 'zveřejnil nový příběh';

  @override
  String get publishedANewChapter => 'zveřejnila novou kapitolu';

  @override
  String get codexChatTitle => 'Chatujte s Codexem';

  @override
  String get codexChatSubtitle => 'Chatujte s postavami';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Příprava Codexu...';

  @override
  String get codexActivate => 'Aktivujte Codex';

  @override
  String get codexLoadingInfo =>
      'Stahování enginu Codex (~2,5 GB). Jedná se o jednorázový proces pro plně offline použití.';

  @override
  String get codexFirstTimeInfo =>
      'Abych mohl chatovat s touto postavou, musím si do vašeho telefonu stáhnout engine Codex (~2,5 GB). Po stažení funguje 100% offline.';

  @override
  String get stopDownload => 'Zastavit stahování';

  @override
  String get codexOfflineSupport => 'Po stažení není potřeba internet';

  @override
  String get poweredByCodex => 'Běží na Codex';

  @override
  String get aboutCodex => 'O Codexu';

  @override
  String get codexDescription =>
      'Codex je proprietární AI engine vyvinutý speciálně pro Codex Story. Veškeré zpracování probíhá přímo na vašem zařízení.';

  @override
  String get codexLabelEngine => '🚀 Motor';

  @override
  String get codexLabelPrivacy => '🔒 Ochrana osobních údajů';

  @override
  String get codexLabelInternet => '🌐 Internet';

  @override
  String get codexLabelChat => '💬 Chatujte';

  @override
  String get codexStatusUnlimitedChat => 'Neomezené zasílání zpráv';

  @override
  String get codexStatusPrivacyInfo => 'Data nikdy neopustí zařízení';

  @override
  String get codexStatusNoInternet => 'Není vyžadováno (zcela offline)';

  @override
  String get codexStatusCheckingDevice => 'Kontrola zařízení...';

  @override
  String get codexStatusCheckingModel => 'Kontrola souboru modelu...';

  @override
  String get codexStatusLoadingContext =>
      'Načítání kapitol a kontextu postavy...';

  @override
  String get codexStatusStartingSession => 'Spouštění relace postavy...';

  @override
  String get codexToChatWith => 'chatovat s';

  @override
  String codexChatHint(String characterName) {
    return 'Promluvte si s $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'Soubor modelu nebyl nalezen. Nejprve si prosím stáhněte.';

  @override
  String get storyWorldTitle => 'Svět příběhu';

  @override
  String get charactersTab => 'Postavy';

  @override
  String get glossaryTab => 'Glosář';

  @override
  String get timelineTab => 'Časová osa';

  @override
  String get factionsTab => 'Frakce';

  @override
  String get worldMapTab => 'Mapa světa';

  @override
  String get relationMapTab => 'Mapa vztahů';

  @override
  String get factionName => 'Jméno frakce';

  @override
  String get factionMotto => 'Motto';

  @override
  String get factionMottoHint => 'Příklad: V jednotě je síla...';

  @override
  String get factionDescription => 'Popis';

  @override
  String get factionColor => 'Barva';

  @override
  String get factionMembers => 'členové';

  @override
  String get addFaction => 'Přidat frakci';

  @override
  String get editFaction => 'Upravit frakci';

  @override
  String get noFactionsYet => 'Zatím nebyly přidány žádné frakce.';

  @override
  String get selectMembers => 'Vyberte možnost Členové';

  @override
  String memberCount(int count) {
    return '$count členů';
  }

  @override
  String get addRelation => 'Přidat vztah';

  @override
  String get editRelation => 'Upravit vztah';

  @override
  String get relationType => 'Typ';

  @override
  String get relationRomantic => '❤️ Romantické';

  @override
  String get relationEnemy => '⚔️ Nepřítel';

  @override
  String get relationFamily => '👨‍👩‍👧 Rodina';

  @override
  String get relationAlly => '🤝 Ally';

  @override
  String get relationRival => '🔥 Soupeř';

  @override
  String get relationMentor => '🎓 Mentor';

  @override
  String get relationBetrayal => '💔 Zrada';

  @override
  String get relationServant => '🛡️ Sluha';

  @override
  String get relationPolitical => '🏛️ Politické';

  @override
  String get relationMysterious => '❓ Tajemný';

  @override
  String get relationDescription => 'Popis';

  @override
  String get relationStrength => 'Síla vztahu';

  @override
  String get relationDirection => 'Směr';

  @override
  String get oneWay => 'Jednosměrná';

  @override
  String get twoWay => 'Dvě cesty';

  @override
  String get showAll => 'všechny';

  @override
  String get connections => 'spojení';

  @override
  String get noRelationsYet =>
      'Zatím nebyly přidány žádné vztahy mezi postavami.';

  @override
  String get selectCharacter => 'Vyberte Znak';

  @override
  String get fromCharacter => 'Od';

  @override
  String get toCharacter => 'Komu';

  @override
  String get characterStatus => 'Stav';

  @override
  String get statusAlive => 'naživu';

  @override
  String get statusDead => 'Mrtvý';

  @override
  String get statusMissing => 'Chybí';

  @override
  String get statusUnknown => 'Neznámý';

  @override
  String get firstAppearance => 'První vystoupení';

  @override
  String get firstAppearanceHint => 'Příklad: Kapitola 3';

  @override
  String get personalityTraits => 'Osobnostní rysy';

  @override
  String get addTrait => 'Přidejte vlastnost';

  @override
  String get traitName => 'Název vlastnosti';

  @override
  String get traitNameHint => 'Příklad: Odvaha';

  @override
  String get traitValue => 'Hodnota (1–10)';

  @override
  String get characterGallery => 'Galerie postav';

  @override
  String get addImage => 'Přidat obrázek';

  @override
  String get characterProfile => 'Profil postavy';

  @override
  String get worldMap => 'Mapa světa';

  @override
  String get uploadMap => 'Nahrát mapu';

  @override
  String get addPin => 'Přidat PIN';

  @override
  String get editPin => 'Upravit PIN';

  @override
  String get pinTitle => 'Název umístění';

  @override
  String get pinDescription => 'Popis umístění';

  @override
  String get noPinsYet => 'Zatím nebyly přidány žádné piny.';

  @override
  String get noMapYet => 'Dosud nebyla nahrána žádná mapa světa.';

  @override
  String get tapToAddPin => 'Klepnutím na mapu přidáte špendlík';

  @override
  String get authorControls => 'Ovládací prvky autora';

  @override
  String get visibilitySettings => 'Nastavení viditelnosti';

  @override
  String get hideItem => 'Skrýt';

  @override
  String get showItem => 'Zobrazit';

  @override
  String get spoilerProtection => 'Ochrana spoileru';

  @override
  String get visibleAfterChapter => 'Viditelné po kapitole';

  @override
  String get worldStats => 'Světové statistiky';

  @override
  String get hiddenItems => 'Skryté položky';

  @override
  String get visibleItems => 'Viditelné položky';

  @override
  String get exploreWorld => 'Prozkoumat svět';

  @override
  String get worldBuilding => 'Světová stavba';

  @override
  String get noContentYet => 'Zatím nebyl přidán žádný obsah.';

  @override
  String get writeToCreateStory => 'Napište, abyste vytvořili příběh';

  @override
  String get recordToCreateStory => 'Nahrávejte a vytvořte příběh';

  @override
  String get voiceNoteManagementDesc =>
      'K vašemu příběhu je připojena hlasová poznámka. co bys chtěl dělat?';

  @override
  String get draftAutoLoaded => 'Koncept automaticky načten';

  @override
  String get draftFound => 'Koncept nalezen';

  @override
  String get draftRestoreQuestion =>
      'Máte neuložený koncept. Chcete jej načíst?';

  @override
  String get noDelete => 'Ne, smazat';

  @override
  String get yesLoad => 'Ano, načíst';

  @override
  String get selectHint => 'Vyberte...';

  @override
  String get currentMembers => 'Současní členové';

  @override
  String get charactersCount => 'počítat postavy';

  @override
  String get wordCountLabel => 'počítat Slova';

  @override
  String get overview => 'Přehled';

  @override
  String get analytics => 'Analytics';

  @override
  String get quickLook => 'Rychlý pohled';

  @override
  String get likesNoun => 'Líbí se';

  @override
  String get commentsNoun => 'Komentáře';

  @override
  String get libraryNoun => 'Knihovna';

  @override
  String get authorNoteTab => 'Poznámka autora';

  @override
  String get storyTip => 'Tip na příběh';

  @override
  String get dashboardAuthorNoteDesc =>
      'Ujistěte se, že váš obrázek na obálku je vysoce kvalitní. Čtenáři klikají na atraktivní obálky o 40 % více.';

  @override
  String get formatInteractive => 'Interaktivní příběh';

  @override
  String get formatStandard => 'Standardní';

  @override
  String get interactiveStoryDesc =>
      'Vytvořte interaktivní fikci s rozvětvenými cestami a různými konci na základě voleb čtenáře.';

  @override
  String get standardStoryDesc =>
      'Tradiční lineární čtenářský zážitek psaný kapitolu po kapitole.';

  @override
  String get nodes => 'Uzly';

  @override
  String get roadmap => 'Cestovní mapa';

  @override
  String get howToWriteInteractive => 'Jak napsat interaktivní příběh?';

  @override
  String get howToWriteStep1Title => 'Vytvořit počáteční uzel';

  @override
  String get howToWriteStep1Desc =>
      'První uzel, který přidáte, se stane vstupním bodem příběhu.';

  @override
  String get howToWriteStep2Title => 'Napište text příběhu';

  @override
  String get howToWriteStep2Desc =>
      'Napište odstavce, které čtenář uvidí uvnitř uzlu.';

  @override
  String get howToWriteStep3Title => 'Přidat možnosti rozhodnutí';

  @override
  String get howToWriteStep3Desc =>
      'Přidejte tlačítka jako „Jít doleva“, „Jít doprava“ pro čtečku.';

  @override
  String get howToWriteStep4Title => 'Spojte uzly dohromady';

  @override
  String get howToWriteStep4Desc =>
      'Vyberte, ke kterému uzlu každé rozhodnutí vede.';

  @override
  String get howToWriteStep5Title => 'Nastavte koncové body';

  @override
  String get howToWriteStep5Desc =>
      'Označte uzly, kde příběh končí, jako „Koncový bod“.';

  @override
  String get gotItClose => 'Chápu, zavřít';

  @override
  String get totalNodes => 'Celkový počet uzlů';

  @override
  String get endPoints => 'Koncové body';

  @override
  String get noChoiceNodes => 'Žádné volby';

  @override
  String get unlinkedOptions => 'Odpojeno';

  @override
  String get fullyLinked => 'Plně propojeno';

  @override
  String get missingLink => 'Chybí odkaz';

  @override
  String get noOptions => 'Žádné možnosti';

  @override
  String get endNode => 'Koncový uzel';

  @override
  String get unlinked => 'Odpojeno';

  @override
  String get notSet => 'Nenastaveno';

  @override
  String nodeOptions(int count) {
    return 'Možnosti: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Opravdu chcete smazat tento uzel a jeho propojené možnosti?';

  @override
  String get treeStartNode => 'Start Node';

  @override
  String get treeNormalNode => 'Běžný uzel';

  @override
  String get treeEndNode => 'Koncový uzel';

  @override
  String get treeWarning => 'Chybí/Chyba';

  @override
  String routeTo(String target) {
    return 'Cíl: $target';
  }

  @override
  String get nodeEditor => 'Editor uzlů';

  @override
  String get addNode => 'Přidat nový uzel';

  @override
  String get editNode => 'Upravit uzel';

  @override
  String get nodeTitle => 'Název uzlu';

  @override
  String get nodeContent => 'Obsah příběhu';

  @override
  String get nodeTitleHint => 'Příklad: Temný les';

  @override
  String get nodeContentHint =>
      'Co se stane v této části příběhu? Popište scénu...';

  @override
  String get nodeIsEnd => 'Je to KONCOVÝ bod?';

  @override
  String get nodeIsEndDesc =>
      'Pokud je vybrána, nejsou zadány žádné možnosti a příběh zde končí.';

  @override
  String get options => 'Možnosti';

  @override
  String get addOption => 'Přidat možnost';

  @override
  String get optionTextHint => 'Příklad: Jděte hlouběji do lesa';

  @override
  String get targetNodeNotSet => 'Cílový uzel není nastaven';

  @override
  String targetNodeSet(String target) {
    return 'Cíl: $target';
  }

  @override
  String get selectTargetNode => 'Vyberte cílový uzel';

  @override
  String get nodeStartStart => 'Začít znovu';

  @override
  String nodeTransitions(int count) {
    return 'Krok $count';
  }

  @override
  String get decisionRequired => 'Vyžadováno rozhodnutí:';

  @override
  String get noOptionForReader =>
      'Zde nejsou pro čtenáře přidány žádné možnosti.';

  @override
  String get optionNotLinked =>
      'Tato možnost zatím není propojena s žádným uzlem!';

  @override
  String get storyEnd => 'KONEC';

  @override
  String storyEndSteps(int count) {
    return 'Dosáhli jste tohoto konce v $count krocích!';
  }

  @override
  String get storyEndChoices => 'Vaše volby vás dovedly k tomuto konci.';

  @override
  String get playAgainDiff => 'Hrajte znovu s různými možnostmi';

  @override
  String get badgeInteractive => 'INTERAKTIVNÍ';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'AUDIOKNIHA';

  @override
  String get likeLoginRequired => 'Pro like je potřeba se přihlásit.';

  @override
  String get giftLoginRequired => 'Pro odeslání dárku se musíte přihlásit.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Mince odeslány autorovi! Děkujeme 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Nepodařilo se odeslat dárek: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Došlo k chybě: $error';
  }

  @override
  String get targetNodeNotFound => 'Cílový uzel nebyl nalezen.';

  @override
  String get noDataFound => 'Nebyla nalezena žádná data.';

  @override
  String get goBack => 'Vraťte se zpět';

  @override
  String welcomeUser(String name) {
    return 'Vítejte, $name';
  }

  @override
  String get writeJourneyReady => 'Co můžete dnes na své autorské cestě dělat?';

  @override
  String get coAuthors => 'Spoluautoři';

  @override
  String get addCoAuthor => 'Přidat';

  @override
  String get noCoAuthorsYet => 'Zatím žádní spoluautoři.';

  @override
  String get searchUserHint => 'Hledat pomocí uživatelského jména...';

  @override
  String get coAuthorInviteTitle => 'Pozvánka spoluautora';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName vás přidal jako spoluautora do příběhu \'$senderName\'!';
  }

  @override
  String get unnamedStory => 'Nejmenovaný příběh';

  @override
  String get anonymousWriter => 'Spisovatel';

  @override
  String currentlyEditing(String name) {
    return 'Právě se upravuje: $name';
  }

  @override
  String get unnamedCoAuthor => 'Spoluautor';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Doporučujeme ponechat alespoň 3 kapitoly volné pro Codex Originals. Pokud se čtenářům budou líbit první kapitoly, budou si chtít koupit zbytek příběhu.';

  @override
  String get swipeUpForNextCody => 'Přejetím nahoru zobrazíte další Cody\'s';

  @override
  String get featuresSection => 'VLASTNOSTI';

  @override
  String get codexWrapped => 'Kodex zabalený';

  @override
  String get codexWrappedDesc => 'Vaše roční shrnutí četby';

  @override
  String get readingChallenges => 'Čtenářské výzvy';

  @override
  String get readingChallengesDesc => 'Stanovte si své čtenářské cíle';

  @override
  String get writingStreak => 'Zápis psaní';

  @override
  String get writingStreakDesc => 'Sledujte své každodenní psaní';

  @override
  String get bookClubs => 'Knižní kluby';

  @override
  String get bookClubsDesc => 'Čtěte a diskutujte společně';

  @override
  String get writingMarathon => 'Psaní maratonu';

  @override
  String get writingMarathonDesc => 'Akce ve stylu NaNoWriMo';

  @override
  String get wrappedLoading => 'Shrnutí vašeho roku...';

  @override
  String get wrappedNoData => 'Zatím není dostatek dat';

  @override
  String get wrappedNoDataDesc =>
      'Pokračujte ve čtení a psaní, abyste odemkli svůj Codex Wrapped!';

  @override
  String get wrappedSwipe => 'Přejeďte prstem';

  @override
  String wrappedYourYear(int year) {
    return '$year byl váš rok!';
  }

  @override
  String get wrappedStoriesRead => 'přečtené příběhy';

  @override
  String get wrappedTopGenre => 'Top Žánr';

  @override
  String get wrappedTopGenreDesc => 'Žánr, který vám ukradl srdce';

  @override
  String get wrappedReadingTime => 'Celková doba čtení';

  @override
  String get wrappedReadingTimeDesc =>
      'hodiny strávené ponořením se do příběhů';

  @override
  String get wrappedWordsRead => 'Slovní maraton';

  @override
  String get wrappedWordsReadDesc => 'přečtená slova';

  @override
  String get wrappedWriterSoul => 'Spisovatelova duše';

  @override
  String get wrappedWriterSoulDesc => 'slova napsaná';

  @override
  String wrappedPercentile(int percentile) {
    return 'Jste v top $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Mezi čtenáři Codexu';

  @override
  String get wrappedLongestStreak => 'Nejdelší série';

  @override
  String get wrappedLongestStreakDesc => 'po sobě jdoucí dny psaní – úžasné!';

  @override
  String get quizTitle => 'Která postava jsi?';

  @override
  String get quizDesc => 'Udělejte si osobnostní kvíz!';

  @override
  String get quizYouAre => 'ty jsi...';

  @override
  String quizShareText(String name) {
    return 'Mám $name! Jaká jsi postava? #Kodex';
  }

  @override
  String get quizChatBtn => 'Chat';

  @override
  String get quoteStudioTitle => 'Citace Card';

  @override
  String get quoteStudioShareBtn => 'Sdílejte';

  @override
  String get quoteCardTitle => 'Citace Card';

  @override
  String get quoteShare => 'Sdílejte';

  @override
  String get challengesTitle => 'Čtenářské výzvy';

  @override
  String get challengesEmpty => 'Zatím nejsou stanoveny žádné cíle';

  @override
  String get challengesEmptyDesc =>
      'Stanovte si cíle ve čtení, abyste zvýšili svou motivaci!';

  @override
  String get challengesAddGoal => 'Přidat cíl';

  @override
  String get challengesPickGoal => 'Vyberte si cíl';

  @override
  String get challengesSetTarget => 'Nastavte si svůj cíl';

  @override
  String challengesGoalSet(int target) {
    return 'Stanovený cíl: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Cíl čtení';
  }

  @override
  String get challengeGenreExplorer => 'Průzkumník žánrů';

  @override
  String get challengeNewAuthors => 'Objev nového autora';

  @override
  String get challengeReadingMarathon => 'Maraton čtení';

  @override
  String get challengeChapterHunter => 'Kapitola Hunter';

  @override
  String get streakTitle => 'Zápis psaní';

  @override
  String get streakDaysInRow => 'dny v řadě';

  @override
  String streakLongest(int days) {
    return 'Nejdelší: $days dní';
  }

  @override
  String get streakCalendar => 'Psaní kalendáře';

  @override
  String get streakDailyGoal => 'Denní cíl';

  @override
  String get streakRecordStreak => 'Záznamový pruh';

  @override
  String get streakFreezing => 'Pruh mrzne!';

  @override
  String get streakFreezingDesc =>
      'Dnes jsi nenapsal. Zachraňte svou sérii za 10 mincí!';

  @override
  String get streakRescue => 'Záchrana';

  @override
  String get streakRescued => 'Streak zachráněn! 🔥';

  @override
  String get streakNotEnoughCoins => 'Není dost mincí';

  @override
  String get streakLessLabel => 'Méně';

  @override
  String get streakMoreLabel => 'více';

  @override
  String get streakWords => 'Slova';

  @override
  String get bookClubTitle => 'Knižní kluby';

  @override
  String get bookClubDiscover => 'Objevte';

  @override
  String get bookClubMine => 'Moje kluby';

  @override
  String get bookClubCreate => 'Vytvořit klub';

  @override
  String get bookClubJoin => 'Připojte se';

  @override
  String get bookClubJoined => 'Vstoupil do klubu! 🎉';

  @override
  String get bookClubCreated => 'Klub vytvořen! 🎉';

  @override
  String get bookClubNoClubs => 'Zatím žádné kluby. Vytvořte první!';

  @override
  String get bookClubNoJoined => 'Ještě jste se nepřipojili k žádnému klubu';

  @override
  String get bookClubName => 'Název klubu';

  @override
  String get bookClubDescription => 'Popis';

  @override
  String get bookClubStoryId => 'ID příběhu (volitelné)';

  @override
  String bookClubMembers(int count) {
    return '$count členů';
  }

  @override
  String get liveReadingTitle => 'Živé čtení';

  @override
  String get liveLabel => 'ŽIVĚ';

  @override
  String get liveListeners => 'posluchači';

  @override
  String get liveYouAreReading => 'čtete';

  @override
  String get liveYouAreListening => 'Poslouchání';

  @override
  String get liveReading => 'čtete';

  @override
  String get liveListening => 'Poslouchání';

  @override
  String get liveWriteMsg => 'Napište zprávu...';

  @override
  String get liveChatHint => 'Napište zprávu...';

  @override
  String get liveSessionEnded => 'Relace skončila';

  @override
  String get betaReaderTitle => 'Vyberte možnost Čtenáři beta';

  @override
  String get betaReaderInfo =>
      'Vybraní čtenáři mohou číst a komentovat kapitolu před jejím zveřejněním. Můžete vybrat až 5 osob.';

  @override
  String betaReaderSend(int count) {
    return 'Odeslat ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Odesláno čtenářům beta verze $count! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Nebyli nalezeni žádní sledující';

  @override
  String get betaInviteTitle => '📝 Pozvánka na čtení beta';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Byli jste pozváni, abyste si přečetli „$storyTitle“ — $storyTitle, než bude zveřejněn!';
  }

  @override
  String get marathonTitle => 'Psaní maratonu';

  @override
  String get marathonStyle => 'Styl NaNoWriMo';

  @override
  String get marathonActiveEvents => 'Aktivní události';

  @override
  String get marathonLeaderboard => '🏆 Žebříček';

  @override
  String get marathonNoEvents => 'Momentálně žádné aktivní události';

  @override
  String get marathonComingSoon => 'Velký maraton začíná v listopadu!';

  @override
  String get marathonJoin => 'Připojte se';

  @override
  String marathonTargetWords(int target) {
    return 'Cíl: $target slov';
  }

  @override
  String get marathonJoined => 'Připojili jste se k maratonu! ✍️';

  @override
  String get marathonWords => 'slova';

  @override
  String marathonTarget(int count) {
    return 'Cíl: $count slov';
  }

  @override
  String marathonWordCount(int count) {
    return '$count slov';
  }

  @override
  String get giftChapterTitle => '🎁 Dárek k epizodě!';

  @override
  String get giftChapterPrice => 'Za 5 mincí';

  @override
  String get giftSearchUser => 'Hledat uživatele...';

  @override
  String get giftSendBtn => 'Pošlete 🎁';

  @override
  String get giftNotEnoughCoins => 'Není dost mincí';

  @override
  String get giftAlreadyOwned => 'Tento uživatel již tuto kapitolu vlastní';

  @override
  String get giftNotifTitle => '🎁 Dárek ke kapitole!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender vám daroval kapitolu \"$sender\"!';
  }

  @override
  String get audioComments => 'Zvukové komentáře';

  @override
  String get audioCommentsRecord => 'Záznam';

  @override
  String get audioCommentsStop => 'Přestaň';

  @override
  String get audioCommentsEmpty =>
      'Zatím žádné zvukové komentáře. Buďte první! 🎙️';

  @override
  String get audioCommentAdded => 'Přidán zvukový komentář!';

  @override
  String get spoilerLabel => '⚠️ Spoiler – klepnutím zobrazíte';

  @override
  String purchaseBuyAll(int price) {
    return 'Koupit vše ($price coinů)';
  }

  @override
  String get purchaseBuyAllDesc => 'Odemkněte všechny kapitoly najednou';

  @override
  String get purchaseBuyAllTitle => 'Koupit všechny kapitoly';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Odemknout všechny kapitoly za $price coiny? (20% sleva!)';
  }

  @override
  String get purchaseBuyBtn => 'KOUPIT';

  @override
  String get purchaseSuccess => 'Všechny kapitoly odemčeny! 🎉';

  @override
  String get pdfExportTitle => 'Stáhnout jako PDF';

  @override
  String get pdfExportDesc => 'Přečtěte si příběh offline';

  @override
  String get pdfGenerating => 'Generování PDF...';

  @override
  String get pdfGenerateError => 'Nelze vygenerovat PDF';

  @override
  String get voiceMappingTitle => 'Hlasové mapování';

  @override
  String get voiceMappingSave => 'Uložit';

  @override
  String get voiceMappingInfo =>
      'Vyberte pro každou postavu jiný hlas. Během čtení TTS budou dialogy čteny mapovaným hlasem.';

  @override
  String get voiceMappingSaved => 'Hlasová mapování byla uložena! 🎙️';

  @override
  String get voiceMappingNarrator => 'Vypravěč';

  @override
  String get fanficLabel => 'Fan Fiction';

  @override
  String get fanficOriginalStory => 'Původní příběh';

  @override
  String get fanficBadge => 'FANFICE';

  @override
  String get fanficCreateLabel => 'Je to fanfikce?';

  @override
  String get fanficSelectOriginal => 'Vyberte původní příběh';

  @override
  String get storyViews => 'Pohledy';

  @override
  String get storyLikes => 'Líbí se';

  @override
  String get storyStatus => 'Stav';

  @override
  String get storyCompleted => 'Dokončeno';

  @override
  String get storyOngoing => 'Probíhá';

  @override
  String get storyCopyright => 'autorská práva';

  @override
  String get storyAllRightsReserved => 'Všechna práva vyhrazena';

  @override
  String get storyTargetAudience => 'Cílové publikum';

  @override
  String get storyGeneral => 'Generál';

  @override
  String storyChapter(int num) {
    return 'Kapitola $num';
  }

  @override
  String get settingsLibrary => 'Knihovna';

  @override
  String get editorPicksManagement => 'Správa tipů redaktora';

  @override
  String get editorPicksAddList => 'Přidat seznam';

  @override
  String get editorPicksCreateNew => 'Vytvořit nový';

  @override
  String get editorPicksShowOnHome => 'Zobrazit na domovské stránce';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Když je tato funkce vypnutá, výběr se na domovské stránce nezobrazí.';

  @override
  String get editorPicksNoneYet => 'Zatím žádný výběr redaktora';

  @override
  String get editorPicksGetStarted =>
      'Začněte s \"Přidat seznam\" nebo \"Vytvořit nový\"';

  @override
  String get editorPicksUntitled => 'Bez názvu';

  @override
  String get editorPicksUnknown => 'Neznámý';

  @override
  String editorPicksStoryCount(int count) {
    return '$count příběhů';
  }

  @override
  String get editorPicksDeactivate => 'Deaktivovat';

  @override
  String get editorPicksActivate => 'Aktivovat';

  @override
  String get editorPicksChangePriority => 'Změnit prioritu';

  @override
  String get editorPicksEdit => 'Upravit';

  @override
  String get editorPicksDeleteLabel => 'Smazat';

  @override
  String get editorPicksPriorityHint => 'Priorita (vyšší = nejvyšší)';

  @override
  String get editorPicksCancel => 'ZRUŠIT';

  @override
  String get editorPicksSave => 'ULOŽIT';

  @override
  String get editorPicksDeleteTitle => 'Smazat výběr';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '„$title“ bude smazáno. jsi si jistý?';
  }

  @override
  String get editorPicksDeleteButton => 'ODSTRANIT';

  @override
  String get editorPicksImportPublicLists => 'Importovat veřejné seznamy';

  @override
  String get editorPicksNoPublicLists =>
      'Nebyly nalezeny žádné veřejné seznamy čtení';

  @override
  String get editorPicksUnnamed => 'Nejmenovaný';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator příběhy';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" přidáno do tipů editora!';
  }

  @override
  String get editorPicksDefaultCurator => 'Redakce Codexu';

  @override
  String get editorPicksNewPickTitle => 'Nový tip redaktora';

  @override
  String get editorPicksTitleLabel => 'Název';

  @override
  String get editorPicksTitleHint => 'Pro deštivé dny...';

  @override
  String get editorPicksCuratorLabel => 'Jméno editora';

  @override
  String get editorPicksCoverUrlLabel => 'Titulní adresa URL (volitelné)';

  @override
  String get editorPicksTagsLabel => 'Značky (oddělené čárkou)';

  @override
  String get editorPicksTagsHint => 'romantika, dobrodružství';

  @override
  String get editorPicksCreateButton => 'VYTVOŘIT';

  @override
  String get editorPicksCreatedSuccess => 'Nový výběr vytvořen!';

  @override
  String get editorPicksEditTitle => 'Upravit výběr';

  @override
  String get editorPicksCoverUrlShort => 'Titulní URL';

  @override
  String get editorPicksTagsShortLabel => 'štítky (čárka)';

  @override
  String get editorPicksUpdateButton => 'AKTUALIZOVAT';

  @override
  String get editorPicksSectionTitle => 'Tipy redaktora';

  @override
  String get storyDnaTitle => 'DNA vašeho příběhu';

  @override
  String get storyDnaSubtitle => 'Vaše čtenářské návyky';

  @override
  String get writerStories => 'Příběhy';

  @override
  String get writerReads => 'Čte';

  @override
  String get writerFollowers => 'Následovníci';

  @override
  String get searchInStories => 'Hledat v příbězích...';

  @override
  String get collaboratorsTab => 'Spolupracovníci';

  @override
  String get quickActions => 'Rychlé akce';

  @override
  String get previewAction => 'Náhled';

  @override
  String get finishAction => 'Dokončit';

  @override
  String get continueAction => 'Pokračujte';

  @override
  String get mapTab => 'Mapa';

  @override
  String get relationsTab => 'Vztahy';

  @override
  String get detailedAnalysis => 'Podrobná analýza';

  @override
  String get analyticsSubtitle => 'Objevte výkon svého příběhu a publikum.';

  @override
  String get editMetadata => 'Upravit metadata';

  @override
  String get markAsCompleted => 'Označit jako dokončené';

  @override
  String get markAsOngoing => 'Označit jako Probíhající';

  @override
  String get dangerZone => 'Nebezpečná zóna';

  @override
  String get deleteStoryPermanently => 'Smazat příběh trvale';

  @override
  String get globalRanking => 'GLOBÁLNÍ POŘADÍ';

  @override
  String get newAudioChapterTitle => 'Nová kapitola o zvuku';

  @override
  String get untitledStory => 'Bez názvu';

  @override
  String get anAuthor => 'Autor';

  @override
  String get tapToContinue => 'Pokračujte klepnutím';

  @override
  String get deleteDraft => 'Smazat koncept';

  @override
  String get deleteDraftConfirm =>
      'Opravdu chcete tento koncept trvale smazat?';

  @override
  String get deleteAction => 'Smazat';

  @override
  String get analysisTab => 'Analýza';

  @override
  String get notEnoughChaptersForAnalysis => 'Nedostatek kapitol pro analýzu.';

  @override
  String get engagementScore => 'Skóre zapojení';

  @override
  String get readingConsistency => 'Konzistence čtení';

  @override
  String get chapterTransitionRate => 'Míra přechodu kapitoly (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Spravovat předplatné';

  @override
  String get mySubscribers => 'Moji odběratelé';

  @override
  String get mySubscribersDesc => 'Zobrazit své odběratele';

  @override
  String get appearance => 'Vzhled';

  @override
  String get mySubscriptionsTitle => 'Moje odběry';

  @override
  String get webVersionBeta => 'WEBOVÁ VERZE (BETA)';

  @override
  String get webServer => 'webový server';

  @override
  String webServerRunning(String url) {
    return 'Běh: $url';
  }

  @override
  String get webServerDesc => 'Pište své příběhy z prohlížeče na počítači';

  @override
  String get addressCopied => 'Adresa zkopírována do schránky!';

  @override
  String get webVersionTitle => 'Webová verze Codex';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'Webová verze Codexu je v současné době ve fázi beta a probíhá aktivní vývoj. Tato funkce je k dispozici výhradně autorům používajícím aplikaci.';

  @override
  String get whyWebVersion => 'Proč webová verze?';

  @override
  String get webFeature1 =>
      'Pište pohodlně na velké obrazovce – použijte širokoúhlou obrazovku a plnohodnotnou klávesnici k psaní příběhů mnohem efektivněji.';

  @override
  String get webFeature2 =>
      'Okamžitá synchronizace – vše, co napíšete do telefonu nebo na web, se okamžitě objeví na jiné platformě.';

  @override
  String get webFeature3 =>
      'Zkušenosti s profesionálním psaním – posuňte své zkušenosti s autory na další úroveň pomocí širšího editoru, pokročilého panelu nástrojů a rozhraní přizpůsobeného desktopu.';

  @override
  String get connectionInfo => 'Informace o připojení';

  @override
  String get connectionDesc =>
      'Otevřete výše uvedenou adresu v prohlížeči vašeho počítače. Váš telefon a počítač musí být ve stejné síti Wi-Fi.';

  @override
  String get betaWarning =>
      'Některé funkce mohou být během beta verze omezeny nebo může dojít k neočekávaným chybám. Podporuje 13 různých jazyků, ale mohou chybět překlady. Vaše zpětná vazba je pro nás velmi cenná.';

  @override
  String get okButton => 'OK';

  @override
  String get themeTitle => 'téma';

  @override
  String get themeLight => 'Světlo';

  @override
  String get themeDark => 'Tmavý';

  @override
  String get themeSystem => 'Systém';

  @override
  String get chooseTheme => 'Vyberte téma';

  @override
  String get followDeviceSetting => 'Postupujte podle nastavení zařízení';

  @override
  String get brightTheme => 'Světlé téma';

  @override
  String get darkThemeDesc => 'Tmavé téma';

  @override
  String get wrappedTotalReadTime => 'Celková doba čtení';

  @override
  String get wrappedReadHoursDesc => 'hodiny ponořené do příběhů';

  @override
  String get wrappedWordMarathon => 'Slovní maraton';

  @override
  String get wrappedAuthorSoul => 'Autor duše';

  @override
  String get wrappedWordsWrittenDesc => 'slova napsaná';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Nejlepší $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Mezi čtenáři Codexu';

  @override
  String wrappedStreakDays(int days) {
    return '$days dnů';
  }

  @override
  String get wrappedStreakDesc => 'napsal po sobě — úžasné!';

  @override
  String get wrappedKeepExploring => 'Pokračujte ve zkoumání!';

  @override
  String get challengeYearlyBooksDesc => 'Kolik příběhů letos přečtete?';

  @override
  String get challengeMonthlyGenres => 'Průzkumník žánrů';

  @override
  String get challengeMonthlyGenresDesc =>
      'Přečtěte si tento měsíc příběhy různých žánrů';

  @override
  String get challengeNewAuthorsDesc => 'Objevte letos nové autory';

  @override
  String get challengeReadingHours => 'Maraton čtení';

  @override
  String get challengeReadingHoursDesc => 'Kolik hodin budete letos číst?';

  @override
  String get challengeChaptersRead => 'Kapitola Hunter';

  @override
  String get challengeChaptersReadDesc => 'Kolik kapitol letos dokončíte?';

  @override
  String get challengeTypeTitle1 => 'Roční cíl čtení';

  @override
  String get challengeTypeTitle2 => 'Průzkumník žánrů';

  @override
  String get challengeTypeTitle3 => 'Objev nového autora';

  @override
  String get challengeTypeTitle4 => 'Maraton čtení';

  @override
  String get challengeTypeTitle5 => 'Kapitola Hunter';

  @override
  String get challengeTypeDesc1 => 'číst příběhy';

  @override
  String get challengeTypeDesc2 => 'objevovat různé žánry';

  @override
  String get challengeTypeDesc3 => 'objevovat nové autory';

  @override
  String get challengeTypeDesc4 => 'hodiny čtení';

  @override
  String get challengeTypeDesc5 => 'dokončit kapitoly';

  @override
  String get bookClubNotStarted => 'Ještě nezahájeno';

  @override
  String get bookClubDefaultName => 'Knižní klub';

  @override
  String get bookClubWeek1 => '1. týden';

  @override
  String get challengeDefault => 'výzva';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Psaní...';

  @override
  String get startChatConversation =>
      'Odesláním první zprávy zahájíte konverzaci.';

  @override
  String get chatBubblePost => 'Příspěvek';

  @override
  String get chatBubblePostNotFound => 'Příspěvek nenalezen';

  @override
  String get chatBubbleAnonymous => 'Anonymní';

  @override
  String get chatBubbleStory => 'Příběh';

  @override
  String get chatBubbleRead => 'Přečtěte si';

  @override
  String get errorLoadingContent => 'Chyba při načítání obsahu.';

  @override
  String get newLikeTitle => 'Nový Like!';

  @override
  String chapterWithNumber(int number) {
    return 'Kapitola $number';
  }

  @override
  String get nextChapter => 'DALŠÍ KAPITOLA';

  @override
  String get prevChapter => 'PŘEDCHOZÍ KAPITOLA';

  @override
  String get shareSelectedText => 'Sdílejte vybraný text';

  @override
  String get selectTextFirst => 'Nejprve vyberte text';

  @override
  String get shareAsDiscussionDescription =>
      'Sdílejte jako příspěvek v diskuzi';

  @override
  String get shareStoryToFriendDescription => 'Pošlete příběh jako zprávu';

  @override
  String get selectTextToShare => 'Vyberte text, který chcete sdílet';

  @override
  String get autoArrange => 'Automatické uspořádání';

  @override
  String get factionPowerInfluence => 'Hodnoty moci a vlivu';

  @override
  String get factionPower => 'Moc';

  @override
  String get factionInfluence => 'Vliv';

  @override
  String get factionLeader => 'Vůdce frakce';

  @override
  String get factionLeaderRole => 'vůdce';

  @override
  String get factionNoLeaderSelected => 'Není vybrán žádný vůdce';

  @override
  String get factionNoLeader => 'Žádný vůdce';

  @override
  String get factionNoMembers => 'V této frakci zatím nejsou žádní členové.';

  @override
  String factionPowerPercent(String value) {
    return 'Síla frakce: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Vliv: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Vedoucí: $name';
  }

  @override
  String get factionPowerLabel => 'Moc';

  @override
  String get factionInfluenceLabel => 'Vliv';

  @override
  String get timelineDateLabel => 'Datum/čas';

  @override
  String get mapLoadError => 'Mapu nelze načíst (CORS / síť)';

  @override
  String get mapCartographyPanel => 'KARTOGRAFICKÝ PANEL';

  @override
  String get mapAllLocations => 'Všechny lokality';

  @override
  String get mapNoLocationsFound => 'Nebyla nalezena žádná místa.';

  @override
  String get mapPinLocationType => 'Typ umístění';

  @override
  String get mapPinDefault => 'Standardní bod';

  @override
  String get mapPinCastle => 'Hrad / Tvrz';

  @override
  String get mapPinCity => 'Město / Osada';

  @override
  String get mapPinForest => 'Les / Region';

  @override
  String get mapPinDungeon => 'Žalář / Sklep';

  @override
  String get mapPinTemple => 'Chrám / Posvátná oblast';

  @override
  String get relationTreeView => 'rodokmen';

  @override
  String get relationNetworkView => 'Vztahová síť';

  @override
  String generationLevel(int level) {
    return 'Generace $level';
  }

  @override
  String get spouse => 'Manžel';

  @override
  String get siblings => 'Sourozenci';

  @override
  String get descendants => 'Potomci';

  @override
  String get ancestors => 'Předkové';

  @override
  String get familyTreeTab => 'rodokmen';

  @override
  String get moreFamilyTrees => 'více';

  @override
  String get createFamilyTree => 'Vytvořte rodokmen';

  @override
  String get familyTreeName => 'Příjmení';

  @override
  String get familyTreeNameHint => 'např. Rodina Crawleyů';

  @override
  String get addFamilyMember => 'Přidat člena';

  @override
  String get editFamilyMember => 'Upravit člena';

  @override
  String get memberName => 'Jméno';

  @override
  String get memberNameHint => 'Zadejte jméno osoby';

  @override
  String get relatedTo => 'Související s';

  @override
  String get relationLabelTitle => 'Vztah';

  @override
  String get relationLabelHint => 'např. Syn, dcera, manželka, vnuk...';

  @override
  String get familyFounder => 'Zakladatel rodiny';

  @override
  String get noFamilyTreesYet => 'Zatím nebyly vytvořeny žádné rodokmeny.';

  @override
  String get noMembersYet =>
      'V tomto stromu zatím nejsou žádní členové.\nZačněte přidáním zakladatele.';

  @override
  String get deleteFamilyTree => 'Smazat rodokmen';

  @override
  String get deleteMember => 'Smazat člena';

  @override
  String get familyTreeDeleteConfirm =>
      'Opravdu chcete smazat tento rodokmen a všechny jeho členy?';

  @override
  String get memberDeleteConfirm => 'Opravdu chcete tohoto člena smazat?';

  @override
  String get familyTreeCreated => 'Rodokmen vytvořen.';

  @override
  String get selectNone => 'Žádný (kořenový předchůdce)';

  @override
  String get founderLabel => 'zakladatel';

  @override
  String get swipeUpDiscover => 'Objevte přejetím prstem nahoru';

  @override
  String get postSaved => 'Příspěvek uložen!';

  @override
  String get postUnsaved => 'Příspěvek byl odebrán z uložených.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Denní přejetí doleva: $count';
  }

  @override
  String get matchEveryone => 'Všichni';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Sdílený zájem: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Chuť sdílené fikce ✍️';

  @override
  String get authorCompatibility => 'Kompatibilita autorů ✨';

  @override
  String get itsAMatch => 'JE TO ZÁPAS! 🎉';

  @override
  String get icebreakerPrompt =>
      'Icebreaker: Zeptejte se jich:\n\"Co tě při psaní nejvíc inspiruje?\" ✍️';

  @override
  String get addBook => 'Přidat knihu';

  @override
  String get matchProfilePreviewReason => 'Náhled profilu ✨';

  @override
  String get profileDefaultName => 'Jméno';

  @override
  String get genrePsychology => 'Psychologie';

  @override
  String get genrePersonalGrowth => 'Osobní růst';

  @override
  String get focusModeTitle => 'Režim ostření (Pomodoro)';

  @override
  String get focusModeTooltip => 'Režim ostření (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Nastavte si čas čtení a soustřeďte se. Až vyprší čas, získáte 25 XP!';

  @override
  String get focusModeComplete =>
      'Úspěšně jste dokončili režim soustředění! Získali jste 25 XP.';

  @override
  String get focusModeCongrats => 'Gratulujeme!';

  @override
  String get focusModeClose => 'Zavřít';

  @override
  String get focusModePause => 'Pauza';

  @override
  String get focusModeResume => 'Pokračovat';

  @override
  String get focusModeStop => 'Přestaň';

  @override
  String get focusModeTestLabel => '10 sekund (testovací režim)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Min';
  }

  @override
  String get messagesTab => 'Zprávy';

  @override
  String get newDiscussion => 'NOVÁ DISKUZE';

  @override
  String get filters => 'FILTRY';

  @override
  String get allPosts => 'Všechny příspěvky';

  @override
  String get popularTopics => 'Populární témata';

  @override
  String get myPosts => 'Moje příspěvky';

  @override
  String get communityFeed => 'Komunitní zdroj';

  @override
  String get searchDiscussionsHint => 'Hledat v diskuzích...';

  @override
  String get popupAnnouncements => 'Vyskakovací oznámení';

  @override
  String get popupAnnouncementsDesc =>
      'Spravujte vlastní vyskakovací okna s oznámeními, která se uživatelům zobrazují při spuštění aplikace a webu.';

  @override
  String get newPopupAnnouncement => 'Nové vyskakovací oznámení';

  @override
  String get editPopupAnnouncement => 'Upravit oznámení';

  @override
  String get popupTitle => 'Název oznámení';

  @override
  String get popupMessage => 'Oznamovací zpráva';

  @override
  String get popupImageUrl => 'Adresa URL obrázku banneru (volitelné)';

  @override
  String get popupButtonText => 'Text tlačítka';

  @override
  String get popupActionUrl => 'Odkaz na akci (URL – volitelné)';

  @override
  String get popupActiveDays => 'Doba zobrazení';

  @override
  String get popupPlatform => 'Cílová platforma';

  @override
  String get popupAllPlatforms => 'Všechny platformy';

  @override
  String get popupOnlyMobile => 'Pouze mobilní';

  @override
  String get popupOnlyWeb => 'Pouze Web';

  @override
  String get popupPublishNow => 'Publikovat nyní';

  @override
  String get popupAutoTranslateAll => 'Přeložit do všech jazyků';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Úspěšně automaticky přeloženo do 13 jazyků! Zkontrolujte karty, které chcete zkontrolovat.';

  @override
  String get popupPreview => 'Náhled';

  @override
  String get popupPreviewMode => 'Režim náhledu (test správce)';

  @override
  String get popupStatistics => 'Statistiky';

  @override
  String get popupViews => 'Pohledy';

  @override
  String get popupClicks => 'kliknutí';

  @override
  String get popupCtr => 'míra prokliku (CTR)';

  @override
  String get popupRemainingDays => 'Zbývající doba trvání';

  @override
  String get popupUnlimited => 'Neomezené / neurčité';

  @override
  String get popupResetStats => 'Resetovat statistiky';

  @override
  String get popupDeleteConfirm => 'Opravdu chcete toto oznámení smazat?';

  @override
  String get popupResetStatsConfirm =>
      'Opravdu chcete vynulovat statistické čítače?';

  @override
  String get popupNoAnnouncements =>
      'Dosud nebyla přidána žádná vyskakovací oznámení.';

  @override
  String get popupInspectNow => 'Zkontrolujte nyní';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Chcete-li se přihlásit k odběru autora a získat přístup k prémiovému obsahu, použijte mobilní aplikaci Codex.';

  @override
  String get subscriptionRequiredNotice =>
      'Aplikace předplatného není schválena nebo aktivní.';

  @override
  String get directMessages => 'Přímé zprávy';

  @override
  String get selectChatToStart =>
      'Vyberte konverzaci ze seznamu a začněte chatovat.';

  @override
  String get searchChats => 'Hledat chaty nebo uživatele...';

  @override
  String get typeYourMessage => 'Napište zprávu...';

  @override
  String get onlineNow => 'Online';

  @override
  String get adminPortal => 'Codex Admin Portal';

  @override
  String get adminPortalSubtitle =>
      'Kompletní centrum správy systému, obsahu a uživatelů';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Smazat příběh';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Odesílá oznámení o květinách emoji podle jazyka zařízení uživatelů.';

  @override
  String get profilBasariylaTamamlandi => 'Profil úspěšně dokončen!';

  @override
  String get yetkisizErisim => '⛔ NEOPRÁVNĚNÝ PŘÍSTUP';

  @override
  String get yeniHikayeBaslat => 'Začít nový příběh';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Velký obrázek, který se zobrazí v horní části vašeho profilu. Doporučeno: 1500 x 500 pixelů';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Oznámení bylo odesláno k počítání uživatele!';

  @override
  String get buHikayeYetiskinIcerik =>
      'Tento příběh obsahuje obsah pro dospělé.';

  @override
  String get gider => 'NÁKLADY';

  @override
  String get dugumKaydedildi => 'Uzel je uložen.';

  @override
  String get str1Bolum => '1 epizoda';

  @override
  String get yeniBolumYaz => 'Napište novou kapitolu';

  @override
  String get hikayeYayinlansinMi => 'Zveřejnit příběh?';

  @override
  String get kanalBulunamadi => 'Kanál nenalezen.';

  @override
  String get str7Gun1Hafta => '7 dní (1 týden)';

  @override
  String get hataNexterror => 'Chyba: next.error';

  @override
  String get paraKazanmaSatinAlma => 'Vydělávání peněz, nákup a zodpovědnost';

  @override
  String get istatistiklerSifirlandi => 'Statistiky byly resetovány.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Zatím žádné komentáře.\\nBuďte první, kdo okomentuje!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Inteligentní posouvání hands-free';

  @override
  String get bolumBasligiYazin => 'Napište název sekce...';

  @override
  String get hikayeyiSil1 => 'ODSTRANIT PŘÍBĚH';

  @override
  String get bosBolumEkle => 'Přidat prázdnou sekci';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Nemůžete posílat dárky svému vlastnímu příběhu!';

  @override
  String get ortalamaOkumaSuresi => 'PRŮMĚRNÁ DOBA ČTENÍ';

  @override
  String get kapakFotografiGuncellendi => 'Titulní fotka aktualizována!';

  @override
  String get buHikayeIcinHediye =>
      'Funkce odesílání dárků není pro tento příběh aktivní.';

  @override
  String get henuzTartismaBulunmuyor => 'Zatím nejsou žádné diskuze.';

  @override
  String get girisYapmalisiniz => 'Musíte se přihlásit.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Čaroděj připravil vaše dobrodružství!';

  @override
  String get magazaUrunIdSku => 'ID produktu obchodu (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'ZASLAT OZNÁMENÍ VŠEM UŽIVATELŮM';

  @override
  String get bolumleriYonet => 'Spravovat sekce';

  @override
  String get girisYapmanizGerekiyor => 'Musíte se přihlásit';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Při přidávání uzlů se automaticky vytvoří silniční mapa.';

  @override
  String get islemYapiliyor => 'Probíhá transakce...';

  @override
  String get ulkeDagilimi => '🌍 ZEMĚ DISTRIBUCE';

  @override
  String get tarihformatdatedata => 'DATUM: _formatDate(data[';

  @override
  String get metinKopyalandi => 'Text zkopírován';

  @override
  String get secenekI1Orn => 'Možnost i + 1 (např.: přesun doleva)';

  @override
  String get profilFotografi => 'Profilová fotka';

  @override
  String get sonGuncellenen => 'Poslední aktualizace';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'Zvukový soubor byl úspěšně nahrán.';

  @override
  String get buyut => 'zvětšit';

  @override
  String get hikayeBasariylaSilindi => 'Příběh byl úspěšně smazán.';

  @override
  String get henuzKullaniciDilVerisi =>
      'Zatím nejsou k dispozici žádné údaje o jazyce uživatele.';

  @override
  String get codexYoneticiKonsolu => 'Administrátorská konzole Codex';

  @override
  String get str30Gun1Ay => '30 dní (1 měsíc)';

  @override
  String get sesEsleme => 'Voice Matching';

  @override
  String get pleaseSelectAChannel => 'Vyberte prosím obrázek kanálu';

  @override
  String get coinMiktari => 'ČÁSTKA MINCE';

  @override
  String get siralamayiGuncelle => 'Aktualizovat hodnocení';

  @override
  String get str2026CodexTumHaklari => '© 2026 Codex. Všechna práva vyhrazena.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Váš hlas byl úspěšně zaregistrován! Osud příběhu se určuje.';

  @override
  String get gelir => 'PŘÍJEM';

  @override
  String get birMesajYazinGondermek =>
      'Napište zprávu... (Enter pro odeslání, Shift+Enter pro nový řádek)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Spravujte zabezpečení svého účtu a uživatelské předvolby.';

  @override
  String get profilFotografiGuncellendi => 'Profilová fotka aktualizována!';

  @override
  String get profiliGor => 'Viz Profil';

  @override
  String get gelismisOzellikler => 'POKROČILÉ FUNKCE';

  @override
  String get sekmeBulunamadi => 'Karta nenalezena';

  @override
  String get appleGirisHatasiE => 'Chyba přihlášení Apple: e';

  @override
  String get profiliGoruntule => 'Zobrazit profil';

  @override
  String get detayIcinTikla => 'Kliknutím zobrazíte podrobnosti';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Zapněte/vypněte funkce AI pro všechny uživatele.';

  @override
  String get str1BuradanBasla => '1. ZAČNĚTE ZDE';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Opravdu se chcete odhlásit ze svého účtu?';

  @override
  String get ornekAlintiEkle => '🎲 Přidejte ukázkovou nabídku';

  @override
  String get str3Gun => '3 dny';

  @override
  String get hikayeDallanmaHaritasi => 'Mapa větvení příběhu';

  @override
  String get enCokOkunan10 => '10 nejčtenějších příběhů';

  @override
  String get yazarVeyaKullaniciAra => 'Hledat autora nebo uživatele...';

  @override
  String get buyuMaceraOkulVe =>
      'Magie, dobrodružství, škola a pohlcující vesmíry';

  @override
  String get ornCodex32Buyuk => 'Příklad: Hlavní aktualizace Codexu 3.2!';

  @override
  String get yeniBolumOlusturVe => 'Vytvořte a připojte nový oddíl';

  @override
  String get otomatikTaslakOlusturur => 'Automaticky vytváří koncepty';

  @override
  String get yorumunuzuYazin => 'Napište svůj komentář...';

  @override
  String get lutfenBirHikayeSecin => 'Vyberte prosím příběh.';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'Publikovat jako placený příběh';

  @override
  String get degistir => 'Změna';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Oznámení odeslané k počítání uživatelů v jazycích[selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi =>
      'Nebyly nalezeny žádné soubory k přehrání';

  @override
  String get yoneticiPaneliniAc => 'Otevřete panel správce';

  @override
  String get siralama => 'Uspořádání';

  @override
  String get henuzMesajinizYok => 'Zatím nemáte žádné zprávy';

  @override
  String get str10801620Onerilir => 'Doporučeno rozlišení 1080×1620';

  @override
  String get okumaHizi => 'Rychlost čtení';

  @override
  String get lutfenEnAzBir =>
      'Vyplňte prosím název a text oznámení alespoň v jednom jazyce.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Odkaz na doporučení (URL – společné pro všechny jazyky)';

  @override
  String get str14Gun2Hafta => '14 dní (2 týdny)';

  @override
  String get str10Bolum => '10 epizod';

  @override
  String get henuzCinsiyetVerisiBulunmuyor =>
      'Údaje o pohlaví zatím nejsou k dispozici.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Pravidla platformy, podmínky použití a zásady ochrany osobních údajů.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Kruhový avatar, který se objeví ve vašich příbězích a komentářích.';

  @override
  String get sehirDagilimi => '🏙️ MĚSTSKÁ DISTRIBUCE';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Odešle upozornění všem uživatelům.';

  @override
  String get tumHayaletVerileriSiler =>
      'Vymaže všechna data duchů a synchronizuje počítadla se skutečnými daty.';

  @override
  String get altin => 'Zlato';

  @override
  String get enCokBegenilen => 'Nejoblíbenější';

  @override
  String get magazaUrunId => 'ID PRODUKTU OBCHODU';

  @override
  String get enFazla2Secenek => 'Maximálně 2 možnosti';

  @override
  String get kisaBirAltNot =>
      'Můžete přidat krátkou poznámku pod čarou nebo kontext.';

  @override
  String get kapakResmiSec => 'Vyberte Titulní obrázek';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Text oznámení, který se zobrazí uživatelům...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Opravdu chcete smazat tuto sekci? Tuto akci nelze vrátit zpět.';

  @override
  String get nasilYapilir => 'Jak na to?';

  @override
  String get dileOzelBildirim => 'OZNÁMENÍ SPECIFICKÉ PRO JAZYK';

  @override
  String get fotografYuklenemediE => 'Nepodařilo se načíst fotografii: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Byla vytvořena a propojena nová sekce: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Na kanál dosud nebyly odeslány žádné zprávy.';

  @override
  String get ozelBirArkaPlan =>
      'Nahrajte vlastní fotografii na pozadí nebo přizpůsobte barevné přechody.';

  @override
  String get yeniDuyuru => 'NOVÉ OZNÁMENÍ';

  @override
  String get str90Gun3Ay => '90 dní (3 měsíce)';

  @override
  String get duyuruSilindi => 'Oznámení bylo smazáno.';

  @override
  String get hataSnapshoterror => 'Chyba: snapshot.error';

  @override
  String get yorumGonderilemedi => 'Komentář se nepodařilo odeslat.';

  @override
  String get duyuruyuSil => 'Smazat oznámení';

  @override
  String get buHikayeyeIlkYorumu => 'Buďte první, kdo okomentuje tento příběh!';

  @override
  String get ilkBolumuYaz => 'Napište první kapitolu';

  @override
  String get gelismisDuzenleyici => 'Pokročilý editor';

  @override
  String get bildirimIcerigi => 'Obsah oznámení';

  @override
  String get bolumBasligi => 'Název sekce...';

  @override
  String get buHikayeninTelifHaklari =>
      'Autorská práva k tomuto příběhu patří mně.';

  @override
  String get coinMiktari1 => 'Množství mincí';

  @override
  String get sesEslemeleriKaydedildi => 'Hlasové shody byly zaznamenány!';

  @override
  String get str3YazarNotuAciklama => '3. Poznámka autora / popis (volitelné)';

  @override
  String get kirpBaslangic => 'Trim Start';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Vydělávejte peníze svými díly, zvyšujte svůj status autora a účastněte se akcí.';

  @override
  String get enCokOkunan => 'Nejčtenější';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Vícejazyčné vyskakovací oznámení bylo úspěšně zveřejněno!';

  @override
  String get sesliOkumaTts => 'Číst nahlas (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (currencySym)';

  @override
  String get onizleTest => 'Náhled (test)';

  @override
  String get ceviriHatasiE => 'Chyba překladu: e';

  @override
  String get hataE => 'Chyba: e';

  @override
  String get sesDosyasiSecilirkenHata =>
      'Chyba při výběru zvukového souboru: e';

  @override
  String get konumAlinamadiE => 'Nepodařilo se zjistit polohu: e';

  @override
  String get kayitSirasiVerileriniOnarir => 'Opravy ukládají sekvenční data.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Úspěšně doručeno všem uživatelům.';

  @override
  String get anaSayfayaDon => 'Návrat na domovskou stránku';

  @override
  String get yeniSohbetBaslat => 'Zahájit nový chat';

  @override
  String get satis => 'PRODEJ';

  @override
  String get vazgec => 'Zrušit';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Napište poutavou větu nebo citát, který upoutá pozornost čtenářů.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Upgradujte pro zážitek bez reklam, exkluzivní epizody a další.';

  @override
  String get koleksiyonAdi => 'Název sbírky...';

  @override
  String get yeniYorum => 'Nový komentář';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Váš příběh bude viditelný pro čtenáře. Chcete pokračovat?';

  @override
  String get kucult => 'snížit';

  @override
  String get sistemOnarildiResult => '✅ Systém opraven: výsledek[';

  @override
  String get topluSistemMesaji => 'Hromadná systémová zpráva';

  @override
  String get str365Gun1Yil => '365 dní (1 rok)';

  @override
  String get burasiHenuzBaglanmadi => 'Toto místo ještě není připojeno!';

  @override
  String get dileOzelTopluBildirim =>
      'Hromadné oznámení specifické pro daný jazyk';

  @override
  String get mesajIcerigi => 'Obsah zprávy';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Epizody, které si můžete poslechnout od mistrných hlasových herců';

  @override
  String get ayarlarYakindaEklenecek => 'Nastavení bude brzy přidáno';

  @override
  String get simdiYukselt => 'AKTUALIZOVAT HNED';

  @override
  String get yorumBegenisi => 'Komentáře Líbí se mi';

  @override
  String get oynatmaHatasiE => 'Chyba přehrávání: e';

  @override
  String get gorselAfisUrlIstege =>
      'Adresa URL obrázku / banneru (volitelné – běžné)';

  @override
  String get hemenBaslayalim => 'Začněme hned!';

  @override
  String get gecersizGorselUrl => '⚠️ Neplatná adresa URL obrázku';

  @override
  String get ileri => 'Vpřed';

  @override
  String get gumus => 'Stříbro';

  @override
  String get yazarlar => 'Autoři';

  @override
  String get siteyeDon => 'Návrat na stránku';

  @override
  String get destekYaniti => 'Odpověď podpory';

  @override
  String get kesifAkisindaAlintiPaylasin => 'Sdílejte citáty ve zdroji objevů';

  @override
  String get str1HikayeBaglantisiIstege => '1. Odkaz na příběh (volitelné)';

  @override
  String get usernameStreakGunSeri => '@username • 🔥 streak day seriál • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Automaticky obnovováno měsíčně';

  @override
  String get ornIncele => 'Příklad: Recenze';

  @override
  String get yetiskinIcerik18 => 'Obsah pro dospělé (18+)';

  @override
  String get yorumunuzGonderildi => 'Váš komentář byl odeslán!';

  @override
  String get baskaBirHikayedenIlham => 'Inspirováno jiným příběhem';

  @override
  String get baslikVeIcerikBos => 'Název a obsah nemohou být prázdné!';

  @override
  String get lutfenOnceBirDilde =>
      'Nejprve prosím napište název a zprávu v jednom jazyce a poté automaticky přeložte.';

  @override
  String get herkeseGonder => 'ODESLAT VŠEM';

  @override
  String get kapakFotografi => 'Titulní fotka';

  @override
  String get cikar => 'ZÁJEM';

  @override
  String get henuzYasVerisiBulunmuyor =>
      'Údaje o věku zatím nejsou k dispozici.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Název (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => 'Zadejte citát nebo text upoutávky.';

  @override
  String get mesajiniz => 'Vaše zpráva...';

  @override
  String get hataOlustuE => 'Došlo k chybě: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Oznámení se zasílají...';

  @override
  String get yalnizcaCodex => 'Pouze kodex';

  @override
  String get toplulugunEnCokOkudugu =>
      'Příběhy, které komunita nejvíce čte a o kterých se mluví';

  @override
  String get ortakliktanCikar => 'Ukončete partnerství';

  @override
  String get bolumKaydedildi => 'Nahrána epizoda';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Přístup k nástrojům pro správu, moderování, finance a ukázky systému.';

  @override
  String get alintilandi => 'Citováno';

  @override
  String get dahaFazlaGor => 'Zobrazit více';

  @override
  String get sihirbazlaBaslaGiris2 => 'Začít s průvodcem (úvod + 2 konce)';

  @override
  String get str1Gun => '1 den';

  @override
  String get gorselGonder => 'Odeslat obrázek';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'NEJSOU ŽÁDNÉ ŽÁDNÉ PŘIHLÁŠKY K PŘEDPLATÍ.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Audio příběhy a příběhy';

  @override
  String get bolumSilindi => 'Sekce smazána';

  @override
  String get ornHarikaHaber => 'Příklad: Skvělá zpráva! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Upřesněte svůj příběh a sdílejte jej se světem';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Objevujte, pište a sdílejte své příběhy.';

  @override
  String get hikayeyiGoruntule => 'Zobrazit příběh';

  @override
  String get bildirimBasligi => 'Název oznámení';

  @override
  String get ornYeniBolumYayinlandi =>
      'Příklad: Nová epizoda byla vydána, přečtěte si ji hned teď! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Noví zářící spisovatelé komunity';

  @override
  String get silinecek => 'Bude smazáno';

  @override
  String get buPaneleErismekIcin =>
      'Pro přístup k tomuto panelu se musíte přihlásit.';

  @override
  String get str2AlintiTeaserMetni => '2. Citace a text upoutávky';

  @override
  String get henuzAktifOkurVerisi =>
      'Zatím nejsou žádná aktivní data o čtečce.';

  @override
  String get tirnakIcineAl => '❝ Uzavřete jej do uvozovek';

  @override
  String get ornBolum4 => 'Příklad: Kapitola 4';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ Vícejazyčné oznámení aktualizováno!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ Počet aktualizací uživatelů, opravený chybějící profil!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Skryté perly s vysokým skóre, které čekají na objevení';

  @override
  String get fiyat => 'CENA (\\)';

  @override
  String get kirpBitisSil => 'Oříznout konec (smazat)';

  @override
  String get kapsamliSistemOnarimi => 'Komplexní oprava systému';

  @override
  String get romanVeyaOykuKurgusu => 'Vytvořte román nebo povídku';

  @override
  String get str4GorselDegradeTasarimi => '4. Vizuální a gradientní design';

  @override
  String get henuzBolumEklenmemis => 'Zatím nebyly přidány žádné kapitoly.';

  @override
  String get lutfenBirAlintiVeya1 => 'Napište prosím citát nebo inzerát.';

  @override
  String get teaserPaylas => 'Sdílejte ukázku';

  @override
  String get monetizationAndResponsibilities =>
      'Vydělávání peněz, nákup a zodpovědnost';

  @override
  String get voiceMappingsSaved => 'Hlasové shody byly zaznamenány!';

  @override
  String get storyLinkOptional => '1. Odkaz na příběh (volitelné)';

  @override
  String get quoteTeaserTextTitle => '2. Citace a text upoutávky';

  @override
  String get writeCatchySentenceOrQuote =>
      'Napište poutavou větu nebo citát, který upoutá pozornost čtenářů.';

  @override
  String get authorNoteOptional => '3. Poznámka autora / popis (volitelné)';

  @override
  String get addShortNoteOrContext =>
      'Můžete přidat krátkou poznámku pod čarou nebo kontext.';

  @override
  String get imageAndGradientDesign => '4. Vizuální a gradientní design';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Nahrajte vlastní fotografii na pozadí nebo přizpůsobte barevné přechody.';

  @override
  String get copyrightBelongsToMe =>
      'Autorská práva k tomuto příběhu patří mně.';

  @override
  String get matureContent18 => 'Obsah pro dospělé (18+)';

  @override
  String get storyContainsMatureContent =>
      'Tento příběh obsahuje obsah pro dospělé.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Exkluzivní série, kterou si můžete přečíst pouze na Codexu';

  @override
  String get mostReadAndDiscussedStories =>
      'Příběhy, které komunita nejvíce čte a o kterých se mluví';

  @override
  String get top10ReadStories => '10 nejčtenějších příběhů';

  @override
  String get audioStoriesAndNarrations => '🎙️ Audio příběhy a příběhy';

  @override
  String get episodesNarratedByMasters =>
      'Epizody, které si můžete poslechnout od mistrných hlasových herců';

  @override
  String get magicAdventureSchoolUniverses =>
      'Magie, dobrodružství, škola a pohlcující vesmíry';

  @override
  String get newShiningAuthorsOfCommunity => 'Noví zářící spisovatelé komunity';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Skryté perly s vysokým skóre, které čekají na objevení';

  @override
  String get manageAccountSecurityPreferences =>
      'Spravujte zabezpečení svého účtu a uživatelské předvolby.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Vydělávejte peníze svými díly, zvyšujte svůj status autora a účastněte se akcí.';

  @override
  String get platformRulesTermsPrivacy =>
      'Pravidla platformy, podmínky použití a zásady ochrany osobních údajů.';

  @override
  String get accessAdminToolsAndFinance =>
      'Přístup k nástrojům pro správu, moderování, finance a ukázky systému.';

  @override
  String get startNewStory => 'Začít nový příběh';

  @override
  String get createNovelOrStoryPlot => 'Vytvořte román nebo povídku';

  @override
  String get shareQuoteInExploreFeed => 'Sdílejte citáty ve zdroji objevů';

  @override
  String get supportReply => 'Odpověď podpory';

  @override
  String get invalidImageUrlWarning => '⚠️ Neplatná adresa URL obrázku';

  @override
  String get incomeHeader => 'PŘÍJEM';

  @override
  String get expenseHeader => 'JDE';

  @override
  String get salesHeader => 'PRODEJ';

  @override
  String get bulkSystemMessage => 'Hromadná systémová zpráva';

  @override
  String get sendsNotificationToAllUsers =>
      'Odešle upozornění všem uživatelům.';

  @override
  String get languageSpecificBulkNotification =>
      'Hromadné oznámení specifické pro daný jazyk';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Odesílá oznámení o květinách emoji podle jazyka zařízení uživatelů.';

  @override
  String get updateRankings => 'Aktualizovat hodnocení';

  @override
  String get repairsRecordOrderData => 'Opravy ukládají sekvenční data.';

  @override
  String get comprehensiveSystemRepair => 'Komplexní oprava systému';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Vymaže všechna data duchů a synchronizuje počítadla se skutečnými daty.';

  @override
  String get coverPhotoLabel => 'Titulní fotka';

  @override
  String get coverPhotoDesc =>
      'Velký obrázek, který se zobrazí v horní části vašeho profilu. Doporučeno: 1500 x 500 pixelů';

  @override
  String get profilePhotoLabel => 'Profilová fotka';

  @override
  String get profilePhotoDesc =>
      'Kruhový avatar, který se objeví ve vašich příbězích a komentářích.';

  @override
  String get silverTier => 'stříbro';

  @override
  String get goldTier => 'zlato';

  @override
  String get payAction => 'ZAPLATIT';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Tuto akci nelze vrátit zpět. Váš příběh, jeho kapitoly a postavy jsou zcela vymazány.';

  @override
  String get sendAction => 'ODESLAT';

  @override
  String get quotedLabel => 'Citováno';

  @override
  String get likesLabel => 'jako';

  @override
  String get commentLikesLabel => 'Komentáře Líbí se mi';

  @override
  String get newReplyLabel => 'Nová odpověď';

  @override
  String get chaptersHeader => 'SEKCE';

  @override
  String get appearanceHeader => 'ZOBRAZIT';

  @override
  String get libraryNav => 'knihovna';

  @override
  String get evetOkumaEkraninda => 'Ano! Na čtecí obrazovce';

  @override
  String get epikDunyalar => 'Epické světy';

  @override
  String get kaldiginYerdenDevamEt => 'Pokračujte tam, kde jste skončili';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Čas byl iluzí; Byli jsme dvě duše ztracené v té iluzi.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Chcete-li upravit nastavení cen, musíte nejprve publikovat placené původní dílo z autorského portálu.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Možná budete muset získat z nebo jednoduše MainScreen';

  @override
  String get sifremiUnuttum => 'Zapomněli jste heslo?';

  @override
  String get kalbimeDanisirim => 'Radím se se svým srdcem';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Příběhový svět je speciální sekce, která vám umožňuje podrobně popsat vesmír příběhu. Má tři karty:\\n\\n• Postavy: Profily, vlastnosti a vztahy postav v příběhu.\\n• Svět a slovník: Termíny, místa a koncepty specifické pro příběh.\\n• Časová osa: Chronologické pořadí událostí v příběhu.\\n\\nNa stránce s podrobnostmi příběhu.';

  @override
  String get tartismaCodex => 'Diskuse - Kodex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Kapitola';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Chyba autorského odznaku: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'METRIKA VÝKONU';

  @override
  String get hikayeDiliniSecin => 'Vyberte jazyk příběhu';

  @override
  String get maceraVeKesif => 'Dobrodružství a průzkum';

  @override
  String get baglanmadi => 'Nepřipojeno!';

  @override
  String get islemIptalEdildi => 'Transakce byla zrušena.';

  @override
  String get googlePlayStoreGuvenli => 'Bezpečná platba Obchodem Google Play';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Registrovaný uživatel';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Čas ukončení musí být před začátkem!';

  @override
  String get kuslar => 'ptáci';

  @override
  String get ispanya => 'Španělsko';

  @override
  String get ctrOrani => 'Míra prokliku';

  @override
  String get premium => 'Premium\\';

  @override
  String get hizliGecildi => 'BYLO TO RYCHLE';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Odemkněte pomocí $coinCost coinů';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Přidáno: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Chyba obslužné rutiny zpráv na pozadí: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'Sleva na hromadný nákup (celá kniha)';

  @override
  String get aytugCan => 'Aytug Can';

  @override
  String get empatiVeSefkat => 'Empatie a soucit';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Nedostatek prostředků nebo došlo k chybě.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Vytvořte tuto sekci pouze pro vaše předplatitele.';

  @override
  String get codexCoinPackage => 'Balíček Codex Coin';

  @override
  String get muzikZatenCaliyor => 'Hudba již hraje.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 Ladění ProfileCheckWrapper: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Zprávy o prodeji';

  @override
  String get subscriptionpricecoins => 'předplatnéPriceCoins';

  @override
  String get goToProfileSettings =>
      'Přejděte na Profil > Nastavení > Jazyk a přepínejte mezi turečtinou, angličtinou a dalšími podporovanými jazyky.';

  @override
  String get hakkimizda => 'O nás';

  @override
  String get kategori => 'Kategorie';

  @override
  String get guvendigimInsanlaraSorarim => 'Ptám se lidí, kterým věřím';

  @override
  String get kalpCarpintisi => 'Bušení srdce';

  @override
  String get sistemTemaAyarlari => 'Nastavení systému a motivu';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Rychlost';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Mince';
  }

  @override
  String get butonuylaErisebilirsiniz => 'Dostanete se k němu pomocí tlačítka.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Pokud e-mail ve své doručené poště nevidíte, zkontrolujte prosím složku **Spam**.';

  @override
  String diffindaysgOnce(Object diff) {
    return 'Před $diff.inDaysg';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Jakou zbraň byste si v bitvě vybrali?';

  @override
  String get insanSesiniOnPlana => 'Přináší do popředí lidský hlas';

  @override
  String get ilkHikayeniziOlusturmakIcin =>
      'Chcete-li vytvořit svůj první příběh';

  @override
  String get aylikAbonelik => 'měsíční předplatné';

  @override
  String get gonderiniYenidenPaylasti => '] znovu sdílel váš příspěvek.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Chyba oblíbeného streamu: $e';
  }

  @override
  String get istatistiklerPerformans => 'Statistiky a výkon';

  @override
  String get butonunuKullanin => 'Použijte tlačítko.';

  @override
  String get morRuya => 'Fialový sen';

  @override
  String get ruyalarindaNeGorursun => 'Co vidíš ve svých snech?';

  @override
  String get liderBenYonetirim => 'Vedoucí — já vedu';

  @override
  String get studyoYankisi => 'Studio Echo';

  @override
  String get yazarinMelekYatirimcisiOl =>
      'Staňte se Autorovým andělem Investorem';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex Coinů připsaných na váš účet automaticky každý měsíc.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Ke svým upozorněním se dostanete přes ikonu zvonku v horní liště. Budete dostávat oznámení o událostech, jako jsou noví sledující, lajky k epizodám, komentáře a zápasy.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Začněte psát své kapitoly výběrem jednoho z formátů. Text můžete formátovat pomocí pokročilého editoru formátovaného textu.';

  @override
  String get baskalariniKorumayaCalisirim => 'Snažím se chránit ostatní';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Tuto část příběhu jste ještě nenapsali...';

  @override
  String get digerBelirtilmemis => 'Jiné / Nespecifikováno';

  @override
  String get hikayeTamamlandiMi => 'Je příběh kompletní?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Chyba při načítání profilu: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Svůj účet můžete trvale smazat v části Profil > Nastavení > Správa účtu. Pro smazání je vyžadováno ověření hesla. Tato akce je nevratná a všechny vaše příběhy, komentáře a data budou trvale smazány.';

  @override
  String get abonelikBasarili => 'Předplatné bylo úspěšné!';

  @override
  String get esi => 'manželka';

  @override
  String get sirlar => 'tajemství';

  @override
  String get enKaliteliGorunumIcin =>
      'Pro co nejkvalitnější zobrazení doporučujeme zvolit obrázek s poměrem stran 1:1 (čtverec) a velikostí alespoň 1080x1080px.';

  @override
  String get rusca => '🇷🇺 ruština (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'Stručný popis (souhrn / popis)';

  @override
  String get kalkisaSonOnSaniye =>
      'Deset sekund do vzletu. Neohlédl jsem se, dokud se svět nestal malou modrou tečkou pod ním. Byli jsme poslední naživu.';

  @override
  String get ogle => 'poledne';

  @override
  String get eserUcretlendirmesi => 'Cena práce';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays dnů';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'NENÍ K NIKDE PŘIPOJENO (Klepnutím vyberte)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Andělští investoři příběhu (Boss Wall)';

  @override
  String get yonetimPaneli => 'Panel administrace';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'Ověřovací e-mail byl znovu odeslán. Zkontrolujte prosím svou doručenou poštu.';

  @override
  String get yeniProfilCercevenAktif => 'Váš nový profilový rám je aktivní!';

  @override
  String get karanlikOrmanaDogruKossun =>
      'Nechte ho běžet směrem k temnému lesu';

  @override
  String get yasSiniri => 'Věkový limit';

  @override
  String get kategori1 => 'KATEGORIE *';

  @override
  String get seftali => '🍑 Broskev';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'úspěšný';

  @override
  String get ispanyolcaEs => 'španělština (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Všechny reklamy jsou odstraněny, nepřerušovaný zážitek ze čtení.';

  @override
  String get ortalamaOkunmaHikaye => 'PRŮMĚRNÁ ČTĚNÍ / PŘÍBĚHY';

  @override
  String get derinSulardaGecenBir => 'Boj o přežití v hlubokých vodách.';

  @override
  String get cevrimici => ') • Online';

  @override
  String get gecmistenSil => 'Smazat z historie';

  @override
  String get sosyalMedyaBaglantilar => 'Sociální média a odkazy';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle vysílá živě! Začněte číst hned teď.';
  }

  @override
  String get userProfileSynced => '👤 Uživatelský profil byl synchronizován';

  @override
  String get kapakResmi => 'TITULNÍ OBRÁZEK';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Profil - Codex';
  }

  @override
  String get yazili => 'napsáno';

  @override
  String get tartismaKonusu => 'Téma diskuse';

  @override
  String get googlePlayUzerinden => 'prostřednictvím Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Poslouchejte z $widget.storyTitle - $widget.chapterTitle\\n$widget (_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Hromadná sleva';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'odstavce.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Název příběhu';

  @override
  String get hizSpeed => 'Rychlost';

  @override
  String get yeniMesajYaz => 'Napište novou zprávu';

  @override
  String get yildizTozuGunlukleri => 'Kroniky hvězdného prachu';

  @override
  String get affederimHerkesHataYapar => 'Je mi líto, každý dělá chyby';

  @override
  String get topluBildirimGonder => 'ZASLAT HROMADNÉ OZNÁMENÍ';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Tajemný ostrov: První krok';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Povolení k oznámení uděleno!';

  @override
  String get magarayaSaklan => 'schovat se v jeskyni';

  @override
  String get arabic1 => 'arabština';

  @override
  String get kitapOkurArastirmaYaparim => 'Čtu knihy a dělám výzkum.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Mince / kapitola';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount (zobrazení) Zobrazení';
  }

  @override
  String get earnedcoins => 'vydělané coiny';

  @override
  String get birHikayeninDetaySayfasinda => 'Na stránce podrobností příběhu';

  @override
  String get arkadaslarimlaVakitGeciririm => 'Trávím čas se svými přáteli';

  @override
  String get geriBildirimlerIletisim => 'Zpětná vazba a kontakt';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Měsíční poplatek za předplatné (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Chyba hromadného smazání oznámení (některé již mohly být smazány): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Kliknutím na tlačítko můžete vytvořit nový příběh. Přidejte do svého příběhu název, titulní obrázek, kategorii, štítky a informace o postavě. Pak';

  @override
  String get satinAlmalarGeriYukleniyor => 'Obnovování nákupů...';

  @override
  String get bolumlerHalinde => 'v sekcích';

  @override
  String get okumaEkranininAltKismindaki =>
      'Epizodu můžete okomentovat kliknutím na ikonu komentáře ve spodní části obrazovky čtení. Můžete také vybrat odstavec v textu a zanechat vložený komentář přímo k této části.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Chyba při synchronizaci uživatelského profilu: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Chyba statistik tiché synchronizace: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Týdenní žebříček';

  @override
  String get toplamBegeni => 'Celkový počet lajků';

  @override
  String get okuyucuSeviyeGruplariRpg => 'SKUPINY ČTENÁŘSKÉ ÚROVNĚ (RPG)';

  @override
  String get ingilizceEn => 'angličtina (EN)';

  @override
  String get dunyayiDegistirenBirBulusla => 'S vynálezem, který změnil svět';

  @override
  String get mutluDonus => 'Šťastný návrat';

  @override
  String get terkSayisi => 'Počet vyřazení';

  @override
  String get karanlikSular => 'Temné vody';

  @override
  String get studyoMikseri => 'Studiový mixér';

  @override
  String get golgeSehir => 'Stínové město';

  @override
  String get hikayeBasariylaYayinlandi => 'Příběh byl úspěšně publikován!';

  @override
  String get zirveOdakClimax => 'ZAMĚŘENÍ NA SUMMIT (CLIMAX)';

  @override
  String get okumayaHazirMisin => 'Jste připraveni číst?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Přidejte spoluautory, se kterými můžete napsat nebo upravit svůj příběh.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Změny uživatelských jmen jsou omezeny. Po $days si můžete vybrat nové jméno.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'Stal jsem se]! Jaká jsi postava? #Kodex';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Když jsem stál na posledním okraji vesmíru, nebylo už nic, za čím bych se mohl ohlížet.';

  @override
  String get kitaplar => 'KNIHY';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Uživatelský profil uložený v mezipaměti: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin je virtuální měna v aplikaci. Vydělávat můžete následujícími způsoby:\\n\\n• Denní přihlašování\\n• Čtení příběhů\\n• Komentování\\n• Získávání odznaků s úspěchy\\n• Umístění na předních místech ve výsledkové tabulce\\n\\nTaké Obchod s mincemi\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Kliknutím na ikonu můžete autorovi poslat tip na mince. Je to skvělý způsob, jak podpořit autora.';

  @override
  String get tumVerileriToplarim => 'Sbírám všechna data';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match je sociální funkce, která vám umožní spojit se s ostatními čtenáři s podobným čtenářským vkusem. Ostatním uživatelům můžete lajkovat nebo je předávat pomocí swipe rozhraní podobného Tinderu. Pokud dojde k vzájemnému lajku, budete spárováni a můžete přímo zahájit chat. Pomocí nastavení filtru můžete určit preferovaný žánr a jazyková kritéria.';

  @override
  String get populer => 'POPULÁRNÍ';

  @override
  String get dunya => 'svět';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Ještě jste nepřidali rozhodnutí čtenáře.\\nMůžete přidat maximálně 2 různé způsoby.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Nelze vytvořit AudioPlayer: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Předplatné je spravováno prostřednictvím Google Play. Automaticky se obnoví, pokud nebude zrušeno alespoň 24 hodin před datem vypršení platnosti.';

  @override
  String get buyu => 'magie';

  @override
  String get yuksekOnemliBildirimler => 'Vysoce důležitá upozornění';

  @override
  String get isimsiz => 'Bez názvu';

  @override
  String get belcika => 'Belgie';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Ceny byly úspěšně aktualizovány! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink an email gesendet. Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) a klikněte Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Vyberte Barva přechodu';

  @override
  String get yazardanOzel => '📖 Speciál od autora';

  @override
  String get ozelLinkUrlHttps => 'Adresa URL vlastního odkazu (https://...)';

  @override
  String get etiketler => 'ZNAČKY';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Opravený systém: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Budu okamžitě jednat';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Chyba vyhledávání příběhu: $e';
  }

  @override
  String get bildirim => 'oznámení';

  @override
  String get hayattaEnOnemliDegerin =>
      'Jaká je tvoje nejdůležitější hodnota v životě?';

  @override
  String get buBolumSadeceYazarin =>
      'Tato sekce je vyhrazena pouze autorovým předplatitelům. Abyste si ji mohli přečíst, musíte se přihlásit k odběru autora.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] odpověděl na komentář: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'ikonu na obrazovce čtení pro odeslání tipu mince autorovi. to\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'E-mail zatím nebyl ověřen. Klikněte prosím na odkaz ve vaší doručené poště.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Seznam a správa uživatelů, které jste zablokovali.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Nemohl jsem z něj spustit oči. Byli jsme jen my dva v dešti a jako by se zastavil čas.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio je profesionální nástroj, který vám umožní nahrát váš příběh se zvukem. Můžete nahrávat zvuk, pozastavit jej, přidávat značky, upravovat rychlost a upravovat záznam. Nahrané zvuky lze přidat k částem vašeho příběhu jako hlasové vyprávění.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Nepodařilo se odeslat resetovací e-mail:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Chyba: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'Hotovo!';

  @override
  String get instagramKullaniciAdi => 'Uživatelské jméno Instagramu';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar e-mail také ověřit';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Zpráva přijatá na pozadí: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Chyba při vytváření chatu: Nebyla nalezena žádná uživatelská data';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- datum narození=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Jen audio plugin nebyl nalezen: $e';
  }

  @override
  String get profildekiKanalAdi => 'Název kanálu v profilu';

  @override
  String get yonet => 'Spravovat';

  @override
  String get yazarAdiVeyaKullanici =>
      'Zadejte jméno autora nebo uživatelské jméno';

  @override
  String get hikayeAyarlariMetaVerileri => 'Nastavení příběhu a metadata';

  @override
  String get toplulukGundemi => 'Komunitní agenda';

  @override
  String get userProfileSynced1 => '✅ Uživatelský profil byl synchronizován';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Chyba hledání argumentu: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Pokud je váš příběh kompletní, zapněte tuto možnost.';

  @override
  String countKullanici(int count, String pct) {
    return '$count uživatelé (%$count)';
  }

  @override
  String get caylak => 'nováček';

  @override
  String get baslangicSecildiIlerletip => 'Start vybrán. předem';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Po potvrzení bude z vaší peněženky odečtena zadaná částka. Vaše podpora se dostane přímo k autorovi!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Hudební služba není k dispozici – přeskočeno.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Vstupní soubor nenalezen: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Již máte kanál. Můžete vytvořit pouze jeden kanál.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ NEJAKTIVNĚJŠÍ UŽIVATELÉ A DOBA ČTENÍ';

  @override
  String get toplamBolum => 'CELKOVÝ SEKCE';

  @override
  String get emailAdresineBirDogrulama =>
      'Na e-mail jsme zaslali ověřovací odkaz. Zkontrolujte prosím svou doručenou poštu (a spam) a klikněte na odkaz.';

  @override
  String get isiHaritasi => 'Teplotní mapa';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'V interaktivních příbězích čtenáři určují průběh příběhu svými volbami.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Autoři mohou převést část příjmů z mincí ze svých uzamčených sekcí na skutečné peníze. Na obrazovce peněženky můžete vidět své hrubé příjmy, daňové odpočty a čisté příjmy. Když dosáhnete minimální částky, můžete vytvořit žádost o výběr.';

  @override
  String get favoriRepligimOldu => 'Stala se mou oblíbenou řadou';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Text oznámení ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice mince';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Přečtěte si tisíce originálních příběhů, napište svůj vlastní svět a komunikujte s velkou komunitou čtenářů.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return 'Před $diff.inMinutesmin';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Chybový uživatelský profil: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Jaká je vaše první reakce, když narazíte na nebezpečí?';

  @override
  String get maincharacters => 'hlavní postavy';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ DISTRIBUCE VE MĚSTĚ A ZEMĚ';

  @override
  String get deniseFrancais => 'Denise (Francie)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Získejte přístup ke všem administrativním nástrojům včetně statistik, prodejů, žádostí o výběr, potvrzení autorů, výkladu a nastavení systému.';

  @override
  String get kelimelerDiplomasiEnIyi => 'Slova — diplomacie je nejlepší zbraň';

  @override
  String get barisGetirenBirLider => 'Jako vůdce, který přináší mír';

  @override
  String get abonelikBasvurulari => 'Předplatné aplikace';

  @override
  String get icerikBos => 'Obsah je prázdný...';

  @override
  String get silver => 'STŘÍBRNÁ';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'uživatelský_profil_$userId';
  }

  @override
  String get finansalGelirPipeline => 'POTRUBÍ FINANČNÍCH PŘÍJMŮ';

  @override
  String get emojiEkleHizliDokun => 'Přidat emotikony (rychlé klepnutí):';

  @override
  String get ortalamaBegeniHikaye => 'PRŮMĚRNÉ LIKE / PŘÍBĚHY';

  @override
  String get murdum => '🌙 Švestka';

  @override
  String get epostamiDogruladim => 'Ověřil jsem svůj email';

  @override
  String get buEserUcretsizdirGelir =>
      'Tato práce je zdarma. Chcete-li zobrazit statistiky tržeb, musíte produkt nastavit jako prémiový / placený z panelu nastavení.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Odemknout všechny kapitoly za $price coiny? (20% sleva!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Nepodařilo se načíst počítadlo uživatelů v CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'PROHLÍŽENO';

  @override
  String get premiumUyeliginizAktif => 'Vaše prémiové členství je aktivní!';

  @override
  String get enPopuler => 'Nejoblíbenější';

  @override
  String get ispremium => 'isPremium';

  @override
  String get bizeUlasin => 'Kontaktujte nás';

  @override
  String get sesiTakipEt => 'následuj hlas';

  @override
  String get startingCharacterSession => '🤖 Zahájení relace postav...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Chyba načítání profilu: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Můžete chatovat jeden na jednoho s ostatními uživateli prostřednictvím zpráv v aplikaci. Můžete se také zúčastnit skupinových chatů tím, že se připojíte ke komunitním kanálům. Kanály jsou uspořádány podle konkrétních témat.';

  @override
  String get yeniKesifler => '✨Nové objevy';

  @override
  String get okumaAlaniGenisligi => 'Šířka oblasti čtení';

  @override
  String kesfetHatasiE(Object e) {
    return 'Chyba Discover: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Žebříček řadí autory podle různých metrik:\\n\\n• Počet slov\\n• Počet děl\\n• Počet přečtení\\n• Počet kapitol\\n• Skóre recenze\\n• Počet komentářů\\n• Počet sledujících\\n\\nMůžete filtrovat výběrem různých metrik. Nejlepší 3 uživatelé jsou speciálně uvedeni na pódiu.';

  @override
  String get bolumBasinaUcret => 'Cena za epizodu';

  @override
  String diffindaysGunOnce(Object diff) {
    return 'Před $diff.inDays dny';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Staňte se podporovatelem s Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Komentáře ke stylu Codex';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Upozornění: Psaní větvících příběhů vyžaduje vážné soustředění a plánování. Je to velmi obtížný druh. Doporučeno pouze pro zkušené spisovatele.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Režim čtení nahlas můžete zapnout kliknutím na ikonu reproduktoru na panelu nástrojů na obrazovce čtení. Aplikace vám přečte sekci nahlas. Můžete upravit rychlost čtení a hlasitost. Váš postup se automaticky uloží.';

  @override
  String get kategoriOlustur => 'Vytvořit kategorii';

  @override
  String get premiumexpirydate => 'premiumExpiryDate';

  @override
  String get premiumSubscriptionProductNot =>
      'Prémiový předplatitelský produkt nebyl nalezen';

  @override
  String get buOzellikSuAn =>
      'Tato funkce je momentálně zakázána administrátorem.';

  @override
  String get premiumBenefits => 'Prémiové výhody';

  @override
  String get katiliSimdiAnladim => 'Už chápu vraha';

  @override
  String get gemiSeniFarkEtti =>
      'Loď si vás všimla! Bezpečně jste se shledali se svou rodinou a domovem.';

  @override
  String get onceki => 'Předchozí';

  @override
  String get satirAraligi => 'Řádkování';

  @override
  String get str0Bolum => ']?? 0 sekce';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Kliknutím na tlačítko můžete aktualizovat své uživatelské jméno, životopis, profil a titulní fotku.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Chyba inicializace: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Nákupy nebylo možné obnovit: $e';
  }

  @override
  String get guncellendi => 'Aktualizováno';

  @override
  String get ozetBlurb => 'SHRNUTÍ / ROZPIS';

  @override
  String get henuzAktifVeyaKayitli =>
      'Zatím nejsou žádná aktivní ani registrovaná oznámení';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI vám umožňuje chatovat s příběhovými postavami pomocí AI. Model AI funguje přímo na vašem zařízení (Codex AI 2B), nevyžaduje internet a vaše data neopouštějí vaše zařízení. K chatu postavy se dostanete ze stránky s podrobnostmi příběhu.';

  @override
  String get gencKizEdebiyati => 'Literatura pro mladé dívky';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Zvuková sekce: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'Zobrazit vše >';

  @override
  String get bilgiler => 'INFORMACE';

  @override
  String get aksam => 'večer';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Zadejte svou e-mailovou adresu a obdržíte odkaz pro obnovení hesla.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Kapitoly ($count.length)';
  }

  @override
  String get bilinmiyor => 'NEZNÁMÝ';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Prozkoumejte svou čtenářskou obec, interakce a graf růstu vašeho příběhu.';

  @override
  String get kaydirarakHikayeKesfet => 'Objevujte příběhy přejetím prstem';

  @override
  String get dil => 'JAZYK *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Chyba nastavení zvuku: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Témata estetického čtení';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] okomentoval svůj příspěvek: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'Digitální svět literatury a imaginace';

  @override
  String get vitrinIcerik => 'VÝSTAVA A OBSAH';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Zvuková epizoda: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'MANAGEMENT MENU';

  @override
  String get ozelKoleksiyonlar => 'Speciální kolekce';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Zadejte značku a zadejte';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Chyba resetování odznaku: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Nová kapitola!';
  }

  @override
  String get characterThoughts => 'MYŠLENKY CHARAKTERU';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. KAPITOLA';
  }

  @override
  String hataOlustu(String error) {
    return 'Došlo k chybě: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Diskuse - Kodex';
  }

  @override
  String get fiyatUsd => 'Cena (\$ USD)';

  @override
  String get gunBatimi => 'západ slunce';

  @override
  String get netKazanc => 'Čistý výdělek';

  @override
  String get onceAnalizEderim => 'Nejprve analyzuji';

  @override
  String get kapiCalma => 'Klepání na dveře';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Když byly všechny dveře zavřené, začaly okny zářit hvězdy.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Věk 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Sledujte svůj zůstatek a spravujte své žádosti o platbu.';

  @override
  String get kapagiDegistir => 'Vyměňte kryt';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Chyba přihlášení Apple: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Chyba při ukládání celého profilu: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Vrácení AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'Speciální výhody pro předplatitele:';

  @override
  String get cinsiyetDagilimi => 'ROZDĚLENÍ POHLAVÍ';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Speciální odznak šéfa, který září v komentářích a profilu';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Chyba likvidace přehrávače: $e';
  }

  @override
  String get youCanCreateReading =>
      'Seznamy četby si můžete vytvořit ze svého profilu nebo ze sekce Prozkoumat. Vytvářejte tematické sbírky, které můžete sdílet s ostatními uživateli (např.';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Chyba při načítání editoru: $e';
  }

  @override
  String get yazarStudyosu => 'Spisovatelské studio';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Zjistěte, jak jsou vaše údaje zpracovávány.';

  @override
  String get yoneticiPaneliCodex => 'Admin Panel - Codex';

  @override
  String get aliciBulunamadi => 'Kupující nenalezen';

  @override
  String get buHikayeyiVeDiger =>
      'Chcete-li si přečíst tento příběh a další kapitoly, přihlaste se prosím ke svému účtu Codex.';

  @override
  String get hikayeSayfasindaki => '👑 Na stránce příběhu';

  @override
  String get epostaniziDogrulayin => 'Ověřte svůj e-mail';

  @override
  String get yanitAlinamadi => 'Žádná odpověď.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Chyba sdílení: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Spravovat nastavení předplatného';

  @override
  String bolumI1(Object i) {
    return 'Sekce $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Chatovací stroj se nepodařilo spustit. Zkuste to znovu zavřením a otevřením aplikace.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 Ladění ProfileCheckWrapper: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium poskytuje s měsíčním předplatným následující výhody:\\n\\n• Zážitek bez reklam\\n• 45 coinů Codex každý měsíc\\n• Speciální prémiový odznak na vašem profilu a komentářích\\n\\nPředplatné je spravováno prostřednictvím Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'Ověření reenviado e-mailu. Verifique sua caixa de entrada.';

  @override
  String get francais => 'frençais';

  @override
  String get yetersizCodexCoinBakiyesi => 'Nedostatečný zůstatek Codex Coin.';

  @override
  String get bolumdekiDigerOkurlar => 'Ostatní čtenáři v sekci';

  @override
  String get kategorisiz => 'Nezařazené';

  @override
  String get yasGruplari => 'VĚKOVÉ SKUPINY';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Měsíční poplatek za předplatné (Codex Coin):';

  @override
  String get isaret => 'znamení';

  @override
  String get parazitFiltresi => 'Filtr hluku';

  @override
  String paragrafIndex1(int index) {
    return 'Odstavec č. $index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie e-mail není v Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🢢 Vyvážený tok';

  @override
  String get okumaEkranindaBirMetin =>
      'Na obrazovce čtení vyberte část textu dlouhým stisknutím a poté';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Příběh můžete uložit do svého zařízení kliknutím na tlačítko stažení na stránce podrobností příběhu. Stažené příběhy lze číst bez připojení k internetu. Ke všem příběhům, které jste stáhli, se dostanete na kartě Knihovna > Stahování.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Chyba sledování streamu: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Analyzuji situaci a snažím se pochopit proč';

  @override
  String get ilkYorumuSenYaz => 'Buďte první, kdo okomentuje! ✨';

  @override
  String get erisimi => 'přístup';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Chyba kontroly stavu ověření: $e';
  }

  @override
  String get eBasin => 'Stiskněte .';

  @override
  String get kaydetVeUygula => 'ULOŽTE A POUŽIJTE';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Komentář';
  }

  @override
  String get biyografiHakkimda => 'Životopis / O mně';

  @override
  String get kararlilikVeGuc => 'Odhodlání a síla';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Podpořte příběh v rané fázi a získejte speciální privilegia!';

  @override
  String get characteranalysis => 'charakterAnalýza';

  @override
  String get edebiEstetikYaziTipleri => 'Literární a estetická písma';

  @override
  String paragraphsidxviews(Object idx) {
    return 'odstavců.$idx.zobrazení';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) Minuty / Uživatel';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 Španělština (Español)';

  @override
  String get pasif => 'PASIVNÍ';

  @override
  String get studyodanCik => 'Opustit studio?';

  @override
  String get hedefKitleyiSecin => 'Vyberte cílové publikum';

  @override
  String get yuzlesirimDogrudanKonusurum => 'Konfrontuji, mluvím přímo';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.length Výsledek)';
  }

  @override
  String get takipEdiliyor => 'BYT SLEDOVÁN';

  @override
  String get premiumAvantajlari => 'Prémiové výhody';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Okamžitě můžete začít psát dotykem na místa, která jsme označili!';

  @override
  String get isminiSuAnGeri => 'Své jméno můžete získat zpět hned teď.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount (líbí se) Líbí se';
  }

  @override
  String get henuzYeniBirAktivite => 'Zatím nejsou žádné nové aktivity.';

  @override
  String get str3544Yas => '35 - 44 let';

  @override
  String get francais1 => '🇫🇷Francie';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Pravidelné zveřejňování kapitol a odpovídání na komentáře čtenářů zvyšuje míru objevení vašeho příběhu o 60 %.';

  @override
  String get gecersizDugum => 'Neplatný uzel!';

  @override
  String get okuyucuSayfasi => 'Stránka čtenáře';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Cache clearAll error: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Přejmenovat kategorii';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'Znovu odeslat ověřovací e-mail';

  @override
  String get authorispremium => 'autorIsPremium';

  @override
  String get llBeDirectedTo => 'bude přesměrován do obchodu s mincemi.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Admin panel je dostupný pouze pro administrátory systému. Nemáte oprávnění pro přístup k této stránce.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Chyba při načítání uživatelských příspěvků: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ před 365 lety';
  }

  @override
  String get paragraphindex => 'odstavecIndex';

  @override
  String get yeniPaketEkle => 'Přidat nový balíček';

  @override
  String get coin => 'mince';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Sledujte a poslouchejte nejpůsobivější citace a zvukové upoutávky příběhů ve formátu kotoučů.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName zveřejnil nový příběh: $authorName';
  }

  @override
  String get buycoins => 'koupit coiny';

  @override
  String get henriFrancais => 'Henri (Francie)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'System Management & Control Station';

  @override
  String get hikayeBulunamadi => 'Nebyl nalezen žádný příběh.';

  @override
  String get italyancaIt => 'italština (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Tip k výnosům: Váš konverzní poměr je $conversionRate.toStringAsFixed(1)%! Zvažte úpravu ceny kapitol z 5 na 8 mincí, abyste zvýšili čistý příjem o téměř 60 %.';
  }

  @override
  String get karakterAdiYazipEnter => 'Zadejte název znaku a Enter';

  @override
  String get arapca => '🇸🇦 arabština (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Chcete odemknout všechny kapitoly pomocí $price mincí? (20% sleva!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Psací studio - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Nelze vytvořit heslo: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Mince / kapitola';
  }

  @override
  String get bildirimlerCodex => 'Oznámení - Codex';

  @override
  String get okumaModuTercihi => 'PŘEDVOLBA REŽIMU ČTENÍ';

  @override
  String get ilkBolumeTiklaVe =>
      'Klikněte na první kapitolu a začněte vyprávět svůj příběh.';

  @override
  String get istatistik => 'STATISTIKA';

  @override
  String get suresiDoldu => 'VYPRŠEL';

  @override
  String get epostaGonder => 'Odeslat e-mail';

  @override
  String get newProfileFrameUnlocked => 'Nový profilový rám odemčen!';

  @override
  String get coinMagazasiCodex => 'Obchod s mincemi - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length přidán do kolekce';
  }

  @override
  String get sistemDuyurusu => 'Systémové oznámení';

  @override
  String get hikayeOzeti => 'SHRNUTÍ PŘÍBĚHU';

  @override
  String get spirituel => 'duchovní';

  @override
  String get herAyHesabinizaOtomatik =>
      'Každý měsíc se na váš účet automaticky přidá 45 Codex Coinů.';

  @override
  String get henuzCody => 'Cody ještě';

  @override
  String get sagUstMenudekiCekmece =>
      'Z nabídky šuplíku v nabídce vpravo nahoře';

  @override
  String get oGeceSokakLambalari =>
      'Pouliční osvětlení té noci nikdy nezhaslo. Ale tma byla ostřejší než kdy jindy. Nevěděl jsem, co mě čeká...';

  @override
  String get ingilizceEnglish => '🇬🇧 anglicky';

  @override
  String get goToProfileSettings1 =>
      'Chcete-li trvale smazat svůj účet, přejděte do části Profil > Nastavení > Správa účtu. Je vyžadováno ověření hesla. Tuto akci nelze vrátit zpět a trvale odstraní všechny vaše příběhy, komentáře a data.';

  @override
  String get birDildeYazinTek =>
      'Napište v jednom jazyce a jedním kliknutím se automaticky přeloží do všech jazyků.';

  @override
  String get yourPremiumMembershipIs => 'Vaše prémiové členství je aktivní!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTICKÁ] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Chyba výběru profilového obrázku: $e';
  }

  @override
  String get editorunSeckileri => 'Tipy redaktora';

  @override
  String get begeniOrani => 'Jako Sazba';

  @override
  String get someChaptersInOriginal =>
      'Některé kapitoly v příbězích původní série mohou být uzamčeny. Můžete je odemknout utrácením coinů. Když klepnete na zamčenou kapitolu, zobrazí se požadovaná částka. Pokud ne';

  @override
  String get kaderiniSec => 'VYBERTE SI SVŮJ OSUD';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Chyba ukládání oznámení: $e';
  }

  @override
  String get yazarBulunamadi => 'Autor nenalezen.';

  @override
  String get diplomatikBirSekildeCozum => 'Najdu řešení diplomaticky';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Chyba synchronizace uživatelského profilu: $e';
  }

  @override
  String get hizliEmojiEkle => 'Přidat rychlé emotikony:';

  @override
  String get latestversion => 'nejnovějšíVerze';

  @override
  String get buKanalUygulamaIci =>
      'Tento kanál je určen pro upozornění v aplikaci.';

  @override
  String get kilicDogrudanVeGuclu => 'Meč — přímý a mocný';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Chyba při načítání uživatelského profilu: $e';
  }

  @override
  String get suresiz => 'na dobu neurčitou';

  @override
  String get duyurular => 'OZNÁMENÍ';

  @override
  String get bilinmeyenYazar => 'Neznámý autor';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Seznamy četby si můžete vytvořit na stránce svého profilu nebo v části Prozkoumat. Můžete připravit tematické seznamy a sdílet je s ostatními uživateli (např.';

  @override
  String get gizliSehir => 'Tajné město';

  @override
  String get toUpdateYourUsername =>
      'aktualizovat své uživatelské jméno, životopis, profilovou fotku a titulní obrázek.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Mince';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Podivné zvuky vycházející ze stromů vás vyděsí. co budeš dělat?';

  @override
  String get kesfetCodex => 'Objevte - Codex';

  @override
  String get cevriliyor => 'Překlad...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned mince';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Cena ($currencySym)';
  }

  @override
  String get grossCoins => 'hrubé mince';

  @override
  String get linkDeRedefinicoEnviado =>
      'Odkaz na novou definici e-mailu. Ověření nebo spam.';

  @override
  String get sevdikleriyleHuzurluBirYasamla => 'Klidný život s blízkými';

  @override
  String get immersifKaydirma => 'Pohlcující posun';

  @override
  String get platformPayi30 => 'Podíl platformy (30 %)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.prvníVzhled: $l10n';
  }

  @override
  String get issizSahil => 'Opuštěné pobřeží';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Papír';

  @override
  String get ozetHizliAksiyon => 'Shrnutí a rychlá akce';

  @override
  String get profilEkraninizda => 'Na obrazovce vašeho profilu';

  @override
  String get enCokBegeniAlan => 'NEJOBLÍBENĚJŠÍ AUTOŘI';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Hromadná zpráva';

  @override
  String get ask => '#láska';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Správa - Codex';
  }

  @override
  String get silindi => ']!) (Smazáno)';

  @override
  String get etkilesim => 'INTERAKCE';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Discover - Codex';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Nemáte publikovaný příběh. Cody také samostatně';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Pomocí tlačítka můžete pozvat libovolného autora.';

  @override
  String get platformOzeti => 'SHRNUTÍ PLATFORMY';

  @override
  String get sessizOkumaOdasiSilent => 'Tichá čítárna (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Ahoj, jsem $characterName. Tohle je můj hlas.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Jazyk aplikace můžete změnit z turečtiny, angličtiny nebo jiných podporovaných jazyků v části Profil > Nastavení > Jazyk.';

  @override
  String get kesifAkisi => 'Discovery Stream';

  @override
  String get str14GunlukOkumaGrafigi => '14denní čtecí tabulka';

  @override
  String get marsGunlukleri => 'Mars Chronicles';

  @override
  String get ruscaRu => 'ruština (RU)';

  @override
  String get str2534Yas => '25 - 34 let';

  @override
  String get sikSorulanSorular => 'Často kladené otázky';

  @override
  String get sicakKumlarVeUcsuz =>
      'Teplé písky a nekonečné moře... Na obzoru je silueta.';

  @override
  String get toplamOkunma => 'Celkový počet přečtení';

  @override
  String genderprofiledata(Object profileData) {
    return '- pohlaví=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Chcete-li se přihlásit k odběru autora, přihlaste se prosím prostřednictvím mobilní aplikace Codex.';

  @override
  String get tiktokKullaniciAdi => 'Uživatelské jméno TikTok';

  @override
  String get kapali => 'Zavřeno';

  @override
  String get kapakResmiIcin169 =>
      'Pro titulní obrázek se doporučuje zvolit obrázek s vysokým rozlišením a poměrem stran 16:9 (širokoúhlý) (např. 1920x1080px).';

  @override
  String get emelKadin => 'Emel (žena)';

  @override
  String get esyazar => 'Spoluautor';

  @override
  String get profilepic => 'profilePic';

  @override
  String failedToUpdateUser(Object e) {
    return 'Nepodařilo se aktualizovat počítadlo uživatelů v CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'Na obrazovce vašeho profilu klepněte na';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Doporučení pro streamování: %$completionRate čtenářů přečetlo knihu až do konce. V prvních kapitolách můžete posílit cliffhanger (prvek zvědavosti).';
  }

  @override
  String get yeniEklenenler => 'Nově přidáno';

  @override
  String get insiraSeuEmailPara =>
      'Insira seu e-mail para receber um link de redefinição.';

  @override
  String get authorsCanConvertA =>
      'Autoři mohou převést podíl z příjmů z mincí ze svých zamčených kapitol na skutečné peníze. Na obrazovce Peněženka můžete vidět své hrubé příjmy, daňové odpočty a čisté příjmy. Jakmile dosáhnete minimální hranice, můžete podat žádost o výběr.';

  @override
  String get enCokYorumAlan => 'AUTOŘI S NEJVÍCE KOMENTÁŘŮ';

  @override
  String get abonelik => 'PŘEDPLATNÉ';

  @override
  String get tekrarGonderSecondss => 'Znovu odeslat (v sekundách)';

  @override
  String get appleAppStoreGuvenli =>
      'Zabezpečená platba Apple App Store (StoreKit)';

  @override
  String get cince => '🇨🇳 čínština (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Gratulujeme! Stali jste se oficiálním andělským investorem $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'Přihlaste se ke čtení';

  @override
  String get yayindanAl => 'Načíst';

  @override
  String get oglu => 'syna';

  @override
  String get stratejikOyunlarOynarim => 'Hraju strategické hry';

  @override
  String tokenHatasiE(Object e) {
    return 'Chyba tokenu: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Vyberte si pro každou postavu jiný hlas. Během čtení TTS budou dialogy automaticky čteny spárovaným hlasem.';

  @override
  String get kizi => 'dcera';

  @override
  String get hazirDegradeTemalari => 'Připravená přechodová témata';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.délka odstavce';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Chyba provozu knihovny: $e';
  }

  @override
  String get ayarlarCodex => 'Nastavení - Kodex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Zvyšte svůj čistý příjem o 60 % zvýšením';

  @override
  String get telifSecin => 'Vyberte autorská práva';

  @override
  String get anaKategori => 'Hlavní kategorie';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Příklad: 1 týden předběžný přístup k novým epizodám, právo pojmenovat postavu...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Chyba výběru směnného kurzu: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Chyba platformy (hudba): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: časový limit inicializace vypršel po 15 sekundách';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Použijte možnost. Uživatele, které jste zablokovali, můžete spravovat v Nastavení > Blokovaní uživatelé.';

  @override
  String get okunmaOrani => 'Přečíst sazbu';

  @override
  String get brutKazanc => 'Hrubý výdělek';

  @override
  String get amerikaBirlesikDevletleri => 'Spojené státy americké';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Své uživatelské jméno můžete změnit každé 2 týdny. Své staré jméno můžete získat zpět do 2 týdnů.';

  @override
  String get cormorantGaramond => 'Kormorán Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Chyba oznamovací služby: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'E-mail byl úspěšně ověřen!';

  @override
  String get kufur2 => 'nadávka 2';

  @override
  String get telifHakki => 'AUTORSKÁ PRÁVA';

  @override
  String get konumSehir => 'Místo / Město';

  @override
  String get gorselYuklenemedi => 'Obrázek se nepodařilo načíst';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Dosud nebyly vydány ani zaznamenány žádné epizody';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: požadavky na kontrolu se nezdařily nebo vypršel časový limit: $e';
  }

  @override
  String get tartismalarCodex => 'Diskuse - Kodex';

  @override
  String get yazarlikAraclari => 'PSACÍ POMŮCKY';

  @override
  String get kapi => 'dveře';

  @override
  String get birArkadasinSeniHayal => 'Kamarád tě zklamal. Cokoliv děláš?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Napište 2 různé konce v závislosti na výběru čtenáře.';

  @override
  String get coinSales => 'Mince a prodej';

  @override
  String get ucretsizEser => 'Práce zdarma';

  @override
  String hataOlustuE1(Object e) {
    return 'Došlo k chybě: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Uvidíme se znovu později! 👋';

  @override
  String get iletisim => 'Kontakt';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Chyba při nahrávání fotografie: $e';
  }

  @override
  String get telifHakkiLisansi => 'Licence na autorská práva';

  @override
  String get muzikBittiVeDurdu => 'Hudba skončila a přestala.';

  @override
  String get altMenudeki => 'V podnabídce';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Link zum Zurücksetzen e-mailem gesendet. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Neznámý uživatel';

  @override
  String get seninleEtkilesimeGecti => 'interagoval s vámi';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'DATUM: $formatDate(data[';
  }

  @override
  String get str1317Yas => '13 - 17 let';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Příběh můžete přidat do své knihovny kliknutím na tlačítko. Vaše knihovna se skládá ze dvou částí: Reading List (příběhy, které jste si uložili) a Downloads (příběhy, které jste si stáhli pro offline čtení).';

  @override
  String get paraCekmeTalepleri => 'Žádosti o výběr';

  @override
  String get silver1 => 'Stříbro';

  @override
  String get basliksiz => 'BEZ NÁZVU';

  @override
  String get enCokBegenilenler => 'NEJLEPŠÍ';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Chyba obchodu: $response.chyba';
  }

  @override
  String get tanitimlar => '🎬 Propagační akce';

  @override
  String get ortakYazarAraEkle => 'Hledat a přidat spoluautory';

  @override
  String get yazarlikStudyosu => 'Psací studio';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Pokusím se situaci řešit diplomaticky.';

  @override
  String get ozelLinkBasligi => 'Vlastní název odkazu';

  @override
  String get okuyucuReaksiyonlariDuygu => 'REAKCE ČTENÁŘŮ (EMOCE)';

  @override
  String profileInitErrorE(Object e) {
    return 'Chyba inicializace profilu: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Proces sponzorství se nepodařilo dokončit. Může být nedostatek finančních prostředků.';

  @override
  String get hikayeyiYayinla => 'Publikovat příběh';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Chyba zastavení: $e';
  }

  @override
  String get yazarTavsiyesi => 'Doporučení autora';

  @override
  String get henuzBirOrtakYazar => 'Dosud nebyli přidáni žádní spoluautoři.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Předplatné je spravováno prostřednictvím App Store. Automaticky se obnoví, pokud nebude zrušeno alespoň 24 hodin před datem vypršení platnosti.';

  @override
  String get maraton => 'maraton';

  @override
  String get characterdescription => 'charakterPopis';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Měla by postava vstoupit do starého hradu nebo uniknout do lesa?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Začněte konverzaci odesláním první zprávy!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Pohlcující mysteriózní a thrillerové příběhy před spaním';

  @override
  String get yayinlananHikayeler => 'Publikované příběhy';

  @override
  String get newprofileimage => 'newProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Krok $currentStep + 1/3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Použijte možnost. Vaše nabídka bude vytvořena jako stylový vizuál s obálkou příběhu a můžete ji sdílet na sociálních sítích.';

  @override
  String get cokDilliDuyuruSistemi => 'Vícejazyčný oznamovací systém';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Posuňte svůj čtenářský zážitek na další úroveň';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Příběh • $stories (sledující) Stoupenci';
  }

  @override
  String get hizliAtlanan => '⚡ Rychlé přeskočení';

  @override
  String get profilCodex => 'Profil - Kodex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Témata estetického čtení a pastelové režimy';

  @override
  String usernameprofiledata(Object profileData) {
    return '- uživatelské jméno=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Nastavení cen práce';

  @override
  String get askinBinbirTonu => 'Tisíc odstínů lásky';

  @override
  String get fransizcaFr => 'francouzština (FR)';

  @override
  String get kaldir => 'Odebrat';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Ukázka: $lang / 5';
  }

  @override
  String get premiumprovider => 'premiumProvider';

  @override
  String get secenekA => 'Možnost A';

  @override
  String get incele => 'Recenze';

  @override
  String get enviamosUmLinkDe =>
      'Odeslat odkaz na ověření e-mailu. Verifique sua caixa de entrada (e pasta de spam) e clique no link.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Diskuze jsou oblastí fóra, kde mohou členové komunity přispívat o příbězích nebo obecných tématech. Můžete vytvářet příspěvky, komentovat, lajkovat a připojovat se k příspěvkům ostatních.';

  @override
  String get haftaninEnIyileri => 'NEJLEPŠÍ TÝDNE';

  @override
  String get acikTema => 'Otevřete téma';

  @override
  String get turkiye => 'Turecko';

  @override
  String get sesli => 'HLASITÝ';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Mysleli jste si, že jste v pasti, ale ocitli jste se ve vyspělém podzemním městě...';

  @override
  String get ispremiumonly => 'isPremiumOnly';

  @override
  String get enAktifAksam => 'Nejaktivnější: Večer';

  @override
  String get gezinmekIcinYonTuslari => 'Navigace pomocí šipek / mezerníku';

  @override
  String get narrationBasariylaYuklendi => 'Vyprávění bylo úspěšně nahráno!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().milisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Chyba výběru obrázku: $e';
  }

  @override
  String get topluSistemMesaji1 => 'HROMADNÁ SYSTÉMOVÁ ZPRÁVA';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'odstavce.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'TimeTravel';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Chyba naslouchání konfigurace: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Značka přidána: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTICKÁ] ProfileCheckWrapper -> Vrácení nakládacího lešení';

  @override
  String get kullaniciDilDagilimi => '🌐 DISTRIBUCE UŽIVATELSKÉHO JAZYKA';

  @override
  String get hikayeninBirSonrakiBolumunde => 'Co se v příběhu stane dál?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Můžete se připojit k systému autorského předplatného a odeslat svou žádost, abyste získali podporu od svých čtenářů. Vaši přihlášku zkontrolují administrátoři.';

  @override
  String get bagimsizCody => 'Nezávislý Cody';

  @override
  String konumHatasiE(Object e) {
    return 'Chyba umístění: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Pro tepelnou mapu zatím není zveřejněna žádná sekce.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Odkaz na obnovení hesla byl odeslán na e-mail. Zkontrolujte si doručenou poštu a složku se spamem.';

  @override
  String get yazmayaDevamEtmekIcin => 'Klikněte pro pokračování v psaní';

  @override
  String get yorumunuBegendi => 'olajkoval váš komentář.';

  @override
  String get studyoAraclari => 'Studiové nástroje';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Přichází tma, musíte být připraveni.';

  @override
  String get turkce => '🇹🇷 Turečtina';

  @override
  String get yeniKoleksiyonOlustur => 'Vytvořit novou kolekci';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Gratulujeme! Našli jste ztracený poklad hluboko v lese a zbohatli jste.';

  @override
  String get yazarAbonesi => 'AUTOR ODBĚRATEL';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Přejděte na stránku profilu uživatele, kterého chcete zablokovat, a z nabídky';

  @override
  String get ozelLinkUrl => 'Adresa URL vlastního odkazu';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Chyba kontroly knihovny: $e';
  }

  @override
  String get str1Bolum1 => 'Část 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Firebase se nepodařilo inicializovat – přeskakování ověření';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] citoval váš příspěvek: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun =>
      'Prostředník — ať jsou všichni šťastní';

  @override
  String get turkceAhmetemel => 'turečtina (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Podmínky použití Codexu a pokyny komunity.';

  @override
  String get coinGelir => 'Mince a příjem';

  @override
  String get devamEtmekIcinRecord => 'Záznam\\pro pokračování.';

  @override
  String get hazirlaniyor => 'Příprava...';

  @override
  String get moderasyonBasvuru => 'MODERACE A APLIKACE';

  @override
  String get codexAiLetsYou =>
      'Codex AI vám umožňuje chatovat s příběhovými postavami pomocí umělé inteligence. Model AI (Codex AI 2B) běží výhradně na vašem zařízení, nevyžaduje žádný internet a vaše data nikdy neopustí váš telefon. Přístup k chatu postavy ze stránky s podrobnostmi o příběhu.';

  @override
  String get iniKesfet => 'Objevte';

  @override
  String get platformIstatistikleri => 'Statistiky platformy';

  @override
  String get charactername => 'název postavy';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Trvale smažte svůj účet. Tuto akci nelze vrátit zpět.';

  @override
  String get sadeceAbonelerIcin => 'Pouze pro předplatitele';

  @override
  String get buyuBilgiGuctur => 'Magie – vědění je síla';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Některé kapitoly v příbězích původní série mohou být uzamčeny. Tyto sekce můžete otevřít utracením coinů. Když kliknete na zamčenou sekci, zobrazí se požadované množství mincí. Pokud nemáte dostatek prostředků, navštivte Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Zájmy a žánry';

  @override
  String get ozelAbonelikSistemiIle =>
      'Začněte vydělávat pomocí speciálního systému předplatného.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Vytvořeno pomocí Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Celkem $sortedEntries.length Jiný jazyk';
  }

  @override
  String get firstappearance => 'prvníVzhled';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Inspirující davy';

  @override
  String get toplamOkunma1 => 'CELKEM PŘEČTĚNÍ';

  @override
  String get secenekEklenmemisYolKesik =>
      'Nebyly přidány žádné možnosti (slepá ulička)';

  @override
  String get oGeceSokakLambalari1 =>
      'Pouliční osvětlení té noci nikdy nezhaslo. Ale tma byla ostřejší než kdy jindy.';

  @override
  String get ask1 => 'láska';

  @override
  String get hikayenizeCarpiciBirIsim => 'Dejte svému příběhu působivý název';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'ZVLÁŠTNÍ ZPRÁVA PRO $userName';
  }

  @override
  String get henuzBirBolumYok => 'Zatím nejsou žádné kapitoly';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabsky';
  }

  @override
  String get mesajlarCodex => 'Zprávy - Codex';

  @override
  String get kullaniciAdiHandle => 'Uživatelské jméno (@handle)';

  @override
  String get appStoreUzerinden => 'přes App Store';

  @override
  String get anaKarakterler => 'HLAVNÍ POSTAVY';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.nákladová mince';
  }

  @override
  String get baslik => 'TITLE *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Autor napíše další kapitolu podle možnosti s největším počtem hlasů! ($poll.totalVotes odevzdaných hlasů)';
  }

  @override
  String get efektlerUygulaniyor => 'Efekty jsou aplikovány...';

  @override
  String get muzikManuelOlarakDurduruldu => 'Hudba byla zastavena ručně.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Napište krátký popis, který čtenáře zaujme. Toto je ukázkový text pro váš příběh...';

  @override
  String get hikayeTaslagaAlindi => 'Příběh koncipován';

  @override
  String hataEmessage(Object e) {
    return 'Chyba: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(Motor se nepodařilo nastartovat)';

  @override
  String get icgudumeGuvenirim => 'Věřím svému instinktu';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Odemkněte pomocí $coinCost Coin';
  }

  @override
  String get kahramaninZihninden => 'Z MYSLE HRDINY';

  @override
  String get enCokOkunanlar => 'NEJČTĚNĚJŠÍ';

  @override
  String get birKullanici => 'uživatel';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Ano! Jako autor můžete ke svým kapitolám přidávat hlasové poznámky. Čtenáři si mohou při čtení kapitoly poslechnout hlasovou poznámku autora. Tato funkce posiluje pouto mezi čtenářem a spisovatelem.';

  @override
  String get fransizcaFrancais => '🇫🇷 francouzština (Francais)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Chyba načítání konfigurace: $e';
  }

  @override
  String get populerYazarlar => 'Populární autoři';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Pište novou beletrii, řiďte kapitoly a rozšiřte svou čtenářskou obec.';

  @override
  String yorumHatasiE(Object e) {
    return 'Chyba komentáře: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Vášnivé lásky, nezapomenutelná setkání a intenzivní emoce';

  @override
  String get premiumOnly => 'Pouze prémiové';

  @override
  String get seniEnIyiTanimlayan => 'Která vlastnost vás nejlépe definuje?';

  @override
  String get uyeliginizAktif => 'Vaše členství je aktivní';

  @override
  String get cografiKonum => 'GEOGRAFICKÁ POLOHA';

  @override
  String get kararNoktasi => 'BOD ROZHODNUTÍ';

  @override
  String get example1WeekEarly =>
      'Příklad: 1 týden předběžný přístup ke kapitolám, práva na pojmenování postav...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Pomocí levého panelu můžete začít posílat zprávy nebo otevřít novou konverzaci.';

  @override
  String get editorunVitrini => 'VITRÍNA REDAKCE';

  @override
  String get paylastiginBirSeyiBegendi => 'líbilo se něco, co jste sdíleli';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'S tímto uživatelem nemůžete komunikovat.';

  @override
  String get str0Coin => ']?? 0 MINCE';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count uživatelé (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'zavolat o pomoc';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Magická království, draci a legendární cesty';

  @override
  String get bolumBitirmeOrani => 'Míra dokončení oddělení';

  @override
  String get yetersiz => 'NEDOSTATEČNÉ';

  @override
  String get alintiBegeni => 'Citace / Like';

  @override
  String get sonAktiviteler => 'NEJNOVĚJŠÍ AKTIVITY';

  @override
  String get codexOrijinal => 'ORIGINÁLNÍ KODEX';

  @override
  String get ingiltere => 'anglie';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Zvyšte svou důvěryhodnost získáním odznaku ověřeného autora.';

  @override
  String get gunlukOkuma => 'Každodenní čtení';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Odesílejte poutavá oznámení pomocí emotikonů, abyste přilákali uživatele do aplikace.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Na konec sekce přidejte anketu, kde mohou čtenáři hlasovat.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Chyba extrakce textu: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Chyba výstupu: $e';
  }

  @override
  String get yasDagilimi => '🎂 VĚKOVÉ ROZDĚLENÍ';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Tip k příjmu: Váš konverzní poměr je $conversionRate.toStringAsFixed(1)%! Cena mince za epizodu: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Kontrola prémiového stavu selhala: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 ROZDĚLENÍ POHLAVÍ';

  @override
  String get birKullanici1 => 'Uživatel';

  @override
  String get henuzBirMesajlasmaGecmisi =>
      'Zatím neexistuje žádná historie zpráv.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'Chyba naslouchání FCM: $e';
  }

  @override
  String get normalBolumUcreti => 'Normální poplatek za sekci';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Popis příběhu zatím nebyl přidán.';

  @override
  String get sesNetlestirme => 'Vyjasnění hlasu';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Chyba výběru titulního obrázku: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Přidat do sbírky';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Odesláno!';
  }

  @override
  String get seviyeAtladin => 'VYLEPŠIL JSI! 🎉';

  @override
  String get birGruptaHangiRolu => 'Jakou roli hrajete ve skupině?';

  @override
  String get finansMagaza => 'FINANCE A OBCHOD';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Mezi nočním a denním režimem můžete přepínat pomocí přepínače motivu z nabídky šuplíku v nabídce vpravo nahoře.';

  @override
  String get enCokTakipciliYazarlar => 'NEJSLEDOVANĚJŠÍ AUTOŘI';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(kontextu)!.odstavec $AppLocalizations! + 1 - $AppLocalizations.of(kontext)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Svůj díl daroval!';

  @override
  String get firtinaHerSeyiYok =>
      'Vichřice vše zničila. Nyní jste novým vládcem tohoto ostrova...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Přečtěte si tento skvělý interaktivní příběh v aplikaci Codex: $storyTitle';
  }

  @override
  String get akisKayip => 'Flow & Loss';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Chyba načítání trendu: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'Zatím nebyl přidán žádný životopis.';

  @override
  String get coinprice => 'coinPrice';

  @override
  String get sonYildizGemisi => 'Poslední hvězdná loď';

  @override
  String get iyiBirBaslikVe =>
      'Dobrý název a shrnutí přitáhne vašeho čtenáře o 60 % více. Pište krátce a poutavě.';

  @override
  String get profileimg => 'profileImg';

  @override
  String get ozgurluk => 'svoboda';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Pokud odejdete, vaše registrace bude smazána. jsi si jistý?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Na vašem profilu a komentářích se objeví speciální prémiový odznak.';

  @override
  String get isvicre => 'Švýcarsko';

  @override
  String bolumDocid(Object doc) {
    return 'Sekce $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'NEJKOMENTOVANĚJŠÍ';

  @override
  String get kizilGezegendeYasaminIlk => 'První kroky života na rudé planetě.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Chyba vytváření chatu: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'O tomto kraji zatím neexistuje podrobná kronika ani výklad.';

  @override
  String get yukle => 'Nahrát';

  @override
  String get efsaneOlarakHatirlananBir =>
      'S hrdinou, na kterého se vzpomíná jako na legendu';

  @override
  String get hataOlustu1 => 'Došlo k chybě:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Můžete začít od nuly nebo vytvořit svůj příběh během několika sekund pomocí naší připravené šablony.';

  @override
  String get girisYapKayitOl => 'Přihlášení / Registrace';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Zpráva přijatá v popředí: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Přejmenovat místnost';

  @override
  String get onemliBilgilendirme => '⚠️ DŮLEŽITÉ INFORMACE';

  @override
  String get isimsizDugum => 'Uzel bez názvu';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ před 30 měsíci';
  }

  @override
  String get hesapSifreniziGuvenliBir => 'Bezpečně aktualizujte heslo k účtu.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Zatím nemáte žádnou historii čtení.\\nZačněte číst příběh!';

  @override
  String bolumI11(Object i) {
    return 'Sekce $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'RIZIKOVÝ BOD OPUŠTĚNÍ';

  @override
  String get gizliGucSessizceHallederim => 'Skrytá síla – zvládám ji tiše';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Když jste otevřeli oči, ocitli jste se na neznámém ostrově. Před vámi jsou dvě cesty...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Vítejte, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Chyba přihlášení Google: $e';
  }

  @override
  String get cikVeSil => 'Ukončit a smazat';

  @override
  String get codexIkiAnaHikaye =>
      'Codex nabízí dva hlavní formáty příběhu:\\n\\n• Normální příběh: Psaní kapitol v tradičním knižním stylu.\\n• Příběh z chatu: Vyprávění příběhu ve formátu zpráv (dialog ve stylu WhatsApp).\\n\\nKaitoly můžete přidávat, upravovat a publikovat v obou formátech.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Měsíční předplatné Codex Premium poskytuje:\\n\\n• Zážitek bez reklam\\n• 45 coinů Codex každý měsíc\\n• Exkluzivní prémiový odznak na vašem profilu a komentářích\\n\\nPředplatné je spravováno prostřednictvím Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Uživatelské jméno Twitter/X';

  @override
  String get bolumSayisi => 'Počet epizod';

  @override
  String get kitaplikta => 'v knihovně';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Uveďte 2 různá rozhodnutí, která může čtenář učinit.';

  @override
  String get yazarOnaylariMaviTik => 'Schválení autora (modré zaškrtnutí)';

  @override
  String get yayinlananHikaye => 'ZVEŘEJNĚNÝ PŘÍBĚH';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Kliknutím výše zobrazíte uživatelům, kteří aplikaci otevřou, speciální oznámení.';

  @override
  String get yayinlaniyor => 'Publikování...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price Mince/měsíc';
  }

  @override
  String get farkliHesaplaGirisYap => 'Přihlásit/Odhlásit se s jiným účtem';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Tato zpráva bude zaslána všem uživatelům na platformě bez výjimky. Používejte prosím opatrně.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Čas se krátí. Najdeme pravdu?';

  @override
  String get yazarStudyosu1 => 'SPISOVATELSKÉ STUDIO';

  @override
  String get secki => 'VÝBĚR';

  @override
  String get danismanPlanYaparim => 'Konzultant – dělám plány';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Když jsem stál na posledním okraji vesmíru, nebylo už nic, za čím bych se mohl ohlížet. Jen šepot a zářivá vzpomínka.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Chyba nahrávání hlasové poznámky: $e';
  }

  @override
  String get herTurluSoruVe => 'Pro případné dotazy a návrhy';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Lehký déšť a rytmus lofi v synchronizaci se čtečkami v tiché místnosti';

  @override
  String get profilCodex1 => '- Profil - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Chyba přehrávání hudby: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Klepnutím na ikonu komentáře v dolní části obrazovky čtení můžete napsat komentář ke kapitole. Můžete také vybrat odstavec a zanechat vložený komentář přímo v této konkrétní sekci.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Včera $DateFormat.Hm().format(datum)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 Opěrka očí (filtr modrého světla)';

  @override
  String get podcastTarzi => 'styl podcastu';

  @override
  String get tumHikayeler => 'Všechny příběhy';

  @override
  String get baslangic => 'Začněte';

  @override
  String get kararAnketiEkle => 'Přidat průzkum rozhodování';

  @override
  String get buttonInTheBottom =>
      'tlačítko ve spodním menu pro vytvoření nového příběhu. Přidejte název, titulní obrázek, kategorii, štítky a informace o postavě. Pak si vyberte mezi';

  @override
  String get dileGoreBildirimGonder => 'ZASLAT OZNÁMENÍ PODLE JAZYKA';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Klikněte na příběh na domovské stránce nebo v části Prozkoumat. Na stránce podrobností příběhu';

  @override
  String get oGeceSokakLambalari2 =>
      'Pouliční osvětlení té noci nikdy nezhaslo. Ale tma byla ostřejší než kdy jindy...';

  @override
  String get interaktif => 'interaktivní';

  @override
  String get codexYazari => 'Autor kodexu';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Chyba při čtení přejetí prstem (kontrola pravidel): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Přihlášením k odběru tohoto autora získáte přístup k exkluzivním epizodám, obsahu ze zákulisí a privilegiím komunity autorů.';

  @override
  String diffinhourssOnce(Object diff) {
    return 'Před $diff.inHourss';
  }

  @override
  String get comez => 'nováček';

  @override
  String get introduceTuCorreoPara =>
      'Introduce tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'Oznámení podle jazyka';

  @override
  String get topluAlimdaBolumUcreti => 'Oddílový poplatek za hromadný nákup';

  @override
  String get fotograf => 'fotografie';

  @override
  String get donusumOrani => 'Konverzní poměr';

  @override
  String get kategoriSecin => 'Vyberte kategorii';

  @override
  String get netGelirYazaraKalan => 'Čistý příjem (zbytek autorovi)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'V kapitolách se zvukovým vyprávěním se otevře prémiový audio přehrávač. Nabízí funkce, jako je sledování textu ve stylu karaoke, ekvalizér, záložky, ovládání rychlosti, časovač vypnutí a stahování.';

  @override
  String get geceOkumalari => 'Noční čtení';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'Na vašem profilu a komentářích se objeví exkluzivní odznak.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'Tento příběh je zdarma. Chcete-li začít vydělávat coiny, změňte možnosti stanovení cen v nastavení.';

  @override
  String get kullaniciDuzeltildi => '] uživatel opraven.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Všechno je tu úplně jinak, než se zdá...';

  @override
  String get genelBakis => 'PŘEHLED';

  @override
  String countKisi(int count) {
    return '$count lidí';
  }

  @override
  String hataE1(Object e) {
    return 'Chyba: $e';
  }

  @override
  String get secenekB => 'Možnost B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:řekl|zeptal se|křičel|zašeptal|řekl)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODEXOVÁ MINCE';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins jsou virtuální měnou v aplikaci. Můžete je získat:\\n\\n• každodenním přihlašováním\\n• čtením příběhů\\n• opouštěním\\n• získáváním odznaků s úspěchy\\n• umístěním na předních příčkách žebříčku\\n\\nMůžete také nakupovat mince z obchodu s mincemi prostřednictvím Google Play.';

  @override
  String get yonetDuzenle => 'Spravovat a upravovat';

  @override
  String get sonSoruSeninHikyen =>
      'Poslední otázka: Jak by měl váš příběh skončit?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Číst můžete začít stisknutím tlačítka. Na obrazovce čtení můžete změnit velikost textu, písmo, řádkování a motiv čtení (Světlý, Tmavý, Sépie, Papír).';

  @override
  String get tamamlandi1 => 'dokončeno';

  @override
  String get takipciler => 'následovníci';

  @override
  String get dugum => 'Uzel';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Přidejte se k nám a napište svůj vlastní příběh, diskutujte s komunitou a mnoho dalšího.';

  @override
  String get premiumEserinizBulunmuyor => 'Nemáte prémiovou práci';

  @override
  String get huzun => '#smutek';

  @override
  String get buyukSavaslarVeZaferler => 'Velké bitvy a vítězství';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Návrat CompleteProfileScreen';

  @override
  String get takipEt => 'SLEDUJTE';

  @override
  String get noPremiumStoriesYet => 'Zatím žádné prémiové příběhy';

  @override
  String get turkceTr => 'turečtina (TR)';

  @override
  String get islemler => 'Transakce';

  @override
  String get dengeliOkuma => 'VYVÁŽENÉ ČTENÍ';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Pronásledují nás stíny minulosti...';

  @override
  String get ortKalmaSuresi => 'Prům. Délka pobytu';

  @override
  String get kufur1 => 'nadávka 1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Sekce: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Pomozte tomuto autorovi vytvářet lepší příběhy a vytvářet nové světy tím, že ho podpoříte! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Propojte ten svůj se svým zveřejněným příběhem.';

  @override
  String get aktifKullanicilarGorecek => 'Aktivní (uživatelé uvidí)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders čte v této sekci';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Discover - Codex';
  }

  @override
  String get butonunaTiklayin => 'Klepněte na tlačítko.';

  @override
  String get sanaAnlatmamGerekenBuyuk => 'Musím vám říct velké tajemství... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return 'Tento příběh s vámi právě čtou $widget.readerCount lidí';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Diskuze - Kodex';
  }

  @override
  String get channelNameOnProfile => 'Název kanálu v profilu';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Chyba úvodní zprávy: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'AKTIVNÍ HODINY ČTENÍ DEN';

  @override
  String get profilimCodex => 'Můj profil - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Kliknutím na , můžete vidět všechny příběhy, které jste přečetli, poslední epizodu, kterou jste opustili, a dobu čtení.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTICKÁ] ProfileCheckWrapper -> Vrácení hlavní obrazovky!';

  @override
  String get bunuOkuyanlarSunuDa => 'Lidé, kteří toto čtou, čtou také toto';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Zde můžete spravovat oznámení, která se zobrazí, když uživatelé otevřou aplikaci nebo web, jejich trvání a míru zobrazení/kliknutí.';

  @override
  String get banaGercektenGuveniyorMusun => 'Opravdu mi věříš?';

  @override
  String get yazaski => 'Letní Láska';

  @override
  String get kagit1 => 'papír';

  @override
  String get chaptersWithAudioNarration =>
      'Kapitoly se zvukovým vyprávěním otevírají prémiový audio přehrávač se sledováním textu ve stylu karaoke, ekvalizérem, záložkami, ovládáním rychlosti, časovačem spánku a možnostmi stahování.';

  @override
  String get isimsizEser => 'Práce bez názvu';

  @override
  String get henuzHikayeBulunamadi => 'Zatím nebyly nalezeny žádné příběhy';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Prozkoumat - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Zvuk, který slyšíte, když zavřete oči, je ve skutečnosti tichý výkřik minulosti.';

  @override
  String get kullaniciYok => 'Žádní uživatelé!';

  @override
  String get str1824Yas => '18 - 24 let';

  @override
  String get yorumOrani => 'Hodnocení komentářů';

  @override
  String get isimsizKitap => 'Kniha bez názvu';

  @override
  String get muzikJustaudioIleBaslatildi => 'Hudba začala s just_audio.';

  @override
  String get terkNoktasi => '🔴 Bod opuštění';

  @override
  String get italya => 'Itálie';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Mince';
  }

  @override
  String get sistemYapilandirma => 'SYSTÉM A KONFIGURACE';

  @override
  String diffinminutesDkOnce(Object diff) {
    return 'Před $diff.inMinutes minut';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'Co děláš ve volném čase?';

  @override
  String get ara => 'Hledat...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours hours ago';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned mince';
  }

  @override
  String get acilisPopupDuyurulari => 'Otevírání vyskakovacích oznámení';

  @override
  String get zorBirKararVermek =>
      'Musíte udělat těžké rozhodnutí. Cokoliv děláš?';

  @override
  String get paylastiginBirSeyiBegendi1 => '] se líbilo něco, co jste sdíleli.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'Nechte ho otevřít tajné dveře na hradě';

  @override
  String get sistemMesaji => 'Systémová zpráva';

  @override
  String get codex => 'Kodex ✨';

  @override
  String get hedefDil => 'Cílový jazyk';

  @override
  String get ozet => 'SHRNUTÍ';

  @override
  String get satislar => 'PRODEJ';

  @override
  String get odemeler => 'PLATBY';

  @override
  String get magaza => 'OBCHOD';

  @override
  String get belirtmekIstemiyorum => 'Raději neříkat';

  @override
  String get sohbetEt => 'Chat';

  @override
  String get begeni => 'Jako';

  @override
  String get yeniYanit => 'Nová odpověď';

  @override
  String get konumIzniReddedildi => 'Povolení k poloze odepřeno';

  @override
  String get harikaBirHikayeYaz => 'Napište skvělý příběh!';

  @override
  String get paylas => 'Sdílejte';

  @override
  String get yolunSonuBelirsiz => 'Konec cesty je nejistý...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Výdělek, nákup a zodpovědnost';

  @override
  String get codexWrapped1 => 'Kodex zabalený';

  @override
  String get memberAddedSuccessfully => 'Člen úspěšně přidán!';

  @override
  String get addMember => 'Přidat člena';

  @override
  String get searchByUsername => 'Hledat podle uživatelského jména...';

  @override
  String get shareChannel => 'Sdílet kanál';

  @override
  String get addMembers1 => 'Přidat členy';

  @override
  String get editChannel1 => 'Upravit kanál';

  @override
  String get deleteChannel => 'Smazat kanál';

  @override
  String get thisActionCannotBeUndone => 'Tuto akci nelze vrátit zpět';

  @override
  String get deleteChannel1 => 'Smazat kanál?';

  @override
  String get leaveChannel => 'Opustit kanál';

  @override
  String get youWillNoLongerReceiveMessages => 'Již nebudete dostávat zprávy';

  @override
  String get leaveChannel1 => 'Opustit kanál?';

  @override
  String get inviteOthersToJoin => 'Pozvěte ostatní, aby se připojili';

  @override
  String get channelId => 'ID kanálu';

  @override
  String get channelIdCopiedToClipboard => 'ID kanálu zkopírováno do schránky';

  @override
  String get channelOwner => 'VLASTNÍK KANÁLU';

  @override
  String get roomManagement => 'ŘÍZENÍ MÍST';

  @override
  String get changePassword1 => 'Změnit heslo';

  @override
  String get detayPaneli => 'Panel detailů';

  @override
  String get dilLanguage => 'Jazyk';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Systém oprav';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Napište údernou větu nebo citát, abyste přilákali čtenáře.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Můžete přidat krátký podnadpis nebo kontext.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Nahrajte vlastní fotografii na pozadí nebo přizpůsobte barevné přechody.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'Dejte svému příběhu působivý název';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Vlastním autorská práva k tomuto příběhu.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Tento příběh obsahuje obsah pro dospělé.';

  @override
  String get codexOriginals1 => 'Codex Originals';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Nejčtenější a nejdiskutovanější příběhy v komunitě';

  @override
  String get enCokOkunan10Hikaye => '10 nejčtenějších příběhů';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Magie, dobrodružství, škola a pohlcující vesmíry';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Vysoce hodnocené skryté drahokamy čekající na objevení';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Spravujte zabezpečení svého účtu a uživatelské předvolby.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Vydělávejte na svých dílech, upgradujte svůj status autora a připojujte se k událostem.';

  @override
  String get toplulukEtkinlikler => 'Komunita a události';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Pravidla platformy, podmínky použití a zásady ochrany osobních údajů.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Přístup k nástrojům pro správu, moderování, finance a prezentaci systému.';

  @override
  String get kutuphane => 'Knihovna';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'Vytvořte román nebo pohádku';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Tento kanál je určen pro upozornění v aplikaci.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Odesílá oznámení emodži na základě jazyka zařízení.';

  @override
  String get addPeopleToRoom => 'Přidat lidi do místnosti';

  @override
  String get searchMembers1 => 'Hledat členy';

  @override
  String get noAccessibleMembersFound =>
      'Nebyli nalezeni žádní přístupní členové.';

  @override
  String get roomName => 'Název místnosti';

  @override
  String get categoryName => 'Název kategorie';

  @override
  String get voiceRoomFree => 'Hlasová místnost (zdarma)';

  @override
  String get imageUrlOptional => 'Adresa URL obrázku (volitelné)';

  @override
  String get perdePitch => 'Rozteč';

  @override
  String get syncStats => 'Synchronizovat statistiky';

  @override
  String get shareToChannel => 'Sdílet na kanálu';

  @override
  String commentCountYorum(int count) {
    return '$count Komentáře';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Příběhy • $stories Následovníci';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Vytvořeno pomocí Codex';
  }

  @override
  String priceCoinAy(String price) {
    return '$price Mince/měsíc';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes min';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Slova';
  }

  @override
  String durumStatus(String status) {
    return 'STAV: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'VELIKOST LOGA: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'DATUM: $date';
  }

  @override
  String get etiketYazipEnterBasin =>
      'Zadejte značku a stiskněte klávesu Enter';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Zadejte název znaku a stiskněte Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Exkluzivní série, kterou si můžete přečíst pouze na Codexu';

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
    return 'Značka $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'Jsem $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ Opravený systém: $result';
  }

  @override
  String get varsayilan => 'VÝCHOZÍ';

  @override
  String get ornBolum4tenDiyalog =>
      'Například nezapomenutelný dialog z kapitoly 4...';

  @override
  String get profilFotografiSubtitle =>
      'Kruhový avatar, který se objeví ve vašich příbězích a komentářích.';

  @override
  String get kapakFotografiSubtitle =>
      'Široký obraz, který se zobrazí v horní části vašeho profilu. Doporučeno: 1500 x 500 pixelů';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName vám daroval kapitolu \"$senderName\"!';
  }

  @override
  String get birOkur => 'Čtenář';

  @override
  String get codysStudyo => 'CODYHO STUDIO';

  @override
  String get yeniCodysTeaserOlustur => 'Vytvořte nový Codyho upoutávka';

  @override
  String get codysYayinla => 'Publikovat Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Publikovat Codyho upoutávku na Prozkoumat';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Story Connection (volitelné)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Propojte svou Codyho upoutávku s jedním z vašich publikovaných příběhů.';

  @override
  String get alintiTeaserMetni => '2. Citace a text upoutávky';

  @override
  String get yazarNotuAciklama => '3. Poznámka autora / popis (volitelné)';

  @override
  String get gorselDegradeTasarimi => '4. Vizuální a gradientní design';

  @override
  String get bagimsizCodys => 'Nezávislý Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Nemáte žádné publikované příběhy. Cody\'s můžete také publikovat nezávisle.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Pro sdílení Cody\'s se musíte přihlásit.';

  @override
  String get codysBasariylaYayinlandi => 'Cody je úspěšně publikován! 🎉';

  @override
  String get codysOlusturCodex => 'Vytvořte Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Opravdu chcete smazat uzel \"$title\"?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" smazáno.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Přečtěte si tento úžasný interaktivní příběh v aplikaci Codex: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Napište krátký popis, abyste čtenáře zaujali. Toto je ukázkový text pro váš příběh...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Heslo se nepodařilo vytvořit: $error';
  }

  @override
  String get buradanBaslaUst => '1. ZAČNĚTE ZDE';

  @override
  String get hikayeSonuUst => 'KONEC PŘÍBĚHU';

  @override
  String get kararNoktasiUst => 'BOD ROZHODNUTÍ';

  @override
  String get son => 'Konec';

  @override
  String get eksik => 'Chybí';

  @override
  String get baslikZorunlu => 'TITLE *';

  @override
  String get kategoriZorunlu => 'KATEGORIE *';

  @override
  String get dilZorunlu => 'JAZYK *';

  @override
  String get hedefKitle => 'CÍLOVÉ PUBLIKUM';

  @override
  String get kapakResmiUst => 'TITULNÍ OBRÁZEK';

  @override
  String get orijinal => 'Původní';

  @override
  String get isimsizHikaye => 'Příběh bez názvu';

  @override
  String get azOnce => 'Právě teď';

  @override
  String get begen => 'Jako';

  @override
  String get yorum => 'Komentář';

  @override
  String get hediye => 'Dárek';

  @override
  String get geri => 'Zpět';

  @override
  String get yetiskin => 'Zralý';

  @override
  String get karakterler => 'Postavy';

  @override
  String get evet => 'Ano';

  @override
  String get hayir => 'ne';

  @override
  String get genel => 'Generál';

  @override
  String get detaylar => 'Podrobnosti';

  @override
  String get ayarlar => 'Nastavení';

  @override
  String get yeniHikayeOlustur => 'Vytvořit nový příběh';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Definujte základní informace o svém příběhu';

  @override
  String get anonim => 'Anonymní';

  @override
  String get bolumlerUpper => 'KAPITOLY';

  @override
  String get yazarUpper => 'AUTOR';

  @override
  String get yorumlarUpper => 'KOMENTÁŘE';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'INTERAKTIVNÍ';

  @override
  String get goruntulenmeStat => 'Pohledy';

  @override
  String get begeniStat => 'Líbí se';

  @override
  String get yorumStat => 'Komentáře';

  @override
  String get kelimeStat => 'Slova';

  @override
  String get okumaStat => 'Čas čtení';

  @override
  String get yayinTarihiLabel => 'Datum zveřejnění';

  @override
  String get durumLabel => 'Stav';

  @override
  String get dilLabel => 'Jazyk';

  @override
  String get telifLabel => 'autorská práva';

  @override
  String get hedefKitleLabel => 'Cílové publikum';

  @override
  String get kelimeSuffix => 'slova';

  @override
  String get dakikaSuffix => 'min';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return 'Kapitola $number';
  }

  @override
  String get badgeOriginal => 'ORIGINÁL';

  @override
  String get readsCountSuffix => 'Čte';

  @override
  String get likesCountSuffix => 'Líbí se';

  @override
  String get collectionNightReadsTitle => 'Noční čtení';

  @override
  String get collectionNightReadsSubtitle =>
      'Pohlcující mysteriózní a thrillerové příběhy před spaním';

  @override
  String get collectionEpicWorldsTitle => 'Epické světy';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Magická království, draci a legendární cesty';

  @override
  String get collectionHeartbeatTitle => 'Tlukot srdce';

  @override
  String get collectionHeartbeatSubtitle =>
      'Vášnivé romance, nezapomenutelná setkání a intenzivní emoce';

  @override
  String get tagTrailers => '🎬 Upoutávky';

  @override
  String get tagAudio => '🎙️ Zvuk';

  @override
  String get tagNewDiscoveries => '✨Nové objevy';

  @override
  String get startCodysFeed => 'Spusťte Cody\'s Feed';

  @override
  String get firstChapter => 'Kapitola 1';

  @override
  String get untitledBook => 'Kniha bez názvu';

  @override
  String get tagGlobal => 'Globální';

  @override
  String get enYeni => 'Nejnovější';

  @override
  String get sonuc => 'Výsledky';

  @override
  String get aboutUs => 'O nás';

  @override
  String get rules => 'Pravidla komunity';

  @override
  String get contact => 'Kontakt a podpora';

  @override
  String get legalNotice => 'Právní upozornění';

  @override
  String get aboutUsTitle => 'O Codexu';

  @override
  String get aboutUsContent =>
      'VÍTEJTE V CODEXU – BUDOUCNOSTI DIGITÁLNÍHO VYPRÁVÁNÍ PŘÍBĚHŮ\n\n1. KDO JSME\nCodex je interaktivní platforma pro čtení a kreativní psaní nové generace určená pro čtenáře a autory po celém světě. Spojujeme pohlcující vizuální design, mechanismy výběru vyprávění založené na větvích, komunitní diskuze a zpeněžení tvůrců do bezproblémového multiplatformního prostředí dostupného na webu, iOS a Androidu.\n\n2. INTERAKTIVNÍ ZÁŽITEK ČTENÍ\n- Reader Choices: Utvářejte děj v klíčových bodech křižovatky a prozkoumejte alternativní konce.\n- Cody Short Quotes: Objevte strhující příběhové momenty, citáty a upoutávky vytvořené pomocí vlastních karet s přechodem.\n- Zvuk a vyprávění: Poslouchejte příběhy s bohatým zvukem vyprávění a pohlcujícím přehráváním zvukové stopy.\n- Živé diskuse a přímé komentáře: Spojte se s ostatními čtenáři přímo v odstavcích kapitol.\n\n3. PRO SPISOVATELE A TVŮRCE\n- Zpeněžení pro tvůrce: Získejte příjmy ze svých příběhů prostřednictvím prémiových zámků kapitol, spropitného pro čtenáře a exkluzivních autorských předplatných.\n- Creator Studio: Navrhujte příběhy, spravujte listy postav, nastavujte uzly větví, sledujte analýzy a přizpůsobujte ceny odemknutí kapitol.\n- Odznaky ověřených autorů: Vybudujte si reputaci, získejte zviditelnění na trendových billboardech a vybírejte výdělky přímo na svůj bankovní účet.\n\n4. GLOBÁLNÍ DOSTUPNOST\nCodex je lokalizován do 60 globálních jazyků s okamžitým překladem a citlivým webovým designem, což umožňuje vypravěčům a čtenářům na všech kontinentech.\n\nMise: Umožnit každému hlasu vyprávět svůj příběh a poskytnout čtenářům neomezené pohlcující světy.';

  @override
  String get communityRulesTitle => 'Pokyny pro komunitu a pravidla obsahu';

  @override
  String get communityRulesContent =>
      'POKYNY PRO KOMUNITU CODEX A ZÁSADY OBSAHU\nPoslední aktualizace: 2026\n\n1. RESPEKT A BEZPEČNOST\nCodex je vítaná komunita pro kreativní vyjádření. Udržujeme nulovou toleranci pro:\n– Obtěžování, šikana, vyhrožování nebo nenávistné projevy zaměřené na rasu, etnický původ, náboženství, postižení, pohlaví nebo sexuální orientaci.\n- Doxxing, sdílení soukromých osobních údajů nebo vydávání se za jiné osoby nebo tvůrce.\n\n2. DUŠEVNÍ VLASTNICTVÍ & ORIGINÁLNÍ DÍLO\n- Zachováváte si 100 % svých práv duševního vlastnictví pro původní příběhy publikované na Codexu.\n- Plagiátorství, kopírování, překládání bez výslovného povolení nebo nahrávání děl chráněných autorským právem je přísně zakázáno.\n- Opakované porušování autorských práv má za následek trvalé pozastavení účtu a odstranění obsahu.\n\n3. VYZRÁLÝ A CITLIVÝ OBSAH\n- Příběhy obsahující témata pro dospělé (násilí, explicitní romantika, psychologické thrillery) musí být při zveřejnění řádně označeny štítkem pro dospělé 18+.\n- Neoznačený explicitní obsah nebo obsah, který poškozuje nezletilé, bude okamžitě trvale smazán.\n\n4. FÉROVÉ VYUŽÍVÁNÍ A CHOVÁNÍ KOMUNITY\n- Nezasílejte spamem sekce komentářů, diskusní fóra nebo seznamy četby s propagačními odkazy nebo irelevantním obsahem.\n- Manipulace se čtením metrik, umělé navyšování hlasů nebo přehazování účtů je přísně zakázáno.';

  @override
  String get contactUsTitle => 'Kontaktní centrum a centrum nápovědy';

  @override
  String get contactUsContent =>
      'POTŘEBUJETE POMOC NEBO MÁTE DOTAZY? JSME TU PRO VÁS\n\n1. E-MAIL OFICIÁLNÍ PODPORY\nTechnickou pomoc, dotazy k účtu, otázky týkající se plateb/peněženek nebo obecnou zpětnou vazbu:\n- E-mail: hello@codexstories.com\n- Typická doba odezvy: Do 24-48 pracovních hodin.\n\n2. PODPORA PRO AUTOR A OVĚŘOVÁNÍ\nPokud jste spisovatel, který žádá o status ověřeného odznaku, partnerství s příjmy z předplatného nebo dotazy na smlouvu:\n– Předpona předmětu: [Podpora autora] nebo [Žádost o ověření]\n- Odeslat na adresu: hello@codexstories.com\n\n3. AUTORSKÁ PRÁVA A OZNÁMENÍ O ZAČNĚNÍ ŠÍŘENÍ podle zákona DMCA\nPokud se domníváte, že obsah na Codexu porušuje vaše autorská práva, uveďte:\n- Identifikace díla chráněného autorským právem.\n- URL/odkaz na materiál porušující autorská práva.\n- Doklad o vlastnictví a kontaktní informace.\n- Odeslat na adresu: hello@codexstories.com s předmětem [oznámení DMCA].\n\n4. SOCIÁLNÍ A KOMUNITNÍ\nSledujte naše oficiální kanály pro aktualizace platformy, soutěže v psaní a výzvy ve čtení.';

  @override
  String get legalDisclosureFullContent =>
      'PRÁVNÍ INFORMACE, ZÁSADY ZPENĚŽENÍ A ZŘEKNUTÍ SE ODPOVĚDNOSTI\nPoslední aktualizace: 2026\n\n1. EKONOMIKA DIGITÁLNÍCH MINCÍ\n- Coiny zakoupené v rámci Codexu jsou virtuální zboží v aplikaci používané výhradně k odemykání prémiových kapitol, autorům tipů a přístupu k exkluzivnímu obsahu.\n- Virtuální mince neobsahují žádný peněžní ekvivalent a nelze je vrátit ani převést mimo platformu.\n\n2. VÝDĚLKY A VÝBĚRY SPISOVATELŮ\n- Ověření autoři, kteří vydělávají coiny prostřednictvím zamčených kapitol, předplatitelských průkazů a tipů, mohou požádat o fiat výplaty prostřednictvím peněženky Writer.\n- Žádosti o výplatu podléhají minimálním limitům pro výběr, standardnímu ověření zpracování a regionálním daňovým předpisům.\n\n3. POPLATEK PLATFORMY A PROVOZNÍ NÁKLADY\n- Codex si ponechává standardní poplatek za platformu na pokrytí serverové infrastruktury, cloudového úložiště dat, provizí za zpracování plateb a nepřetržité údržby funkcí.\n\n4. ODMÍTNUTÍ ODPOVĚDNOSTI\n- Všechny příběhy, komentáře a diskuze vytvořené uživateli představují výhradně názory příslušných autorů.\n- Codex nezaručuje, že služba bude nepřerušovaná nebo bezchybná, ale usiluje o maximální spolehlivost a integritu dat.';

  @override
  String get webGuestBannerText =>
      'Chcete-li si přečíst příběhy a kapitoly o Codexu, přihlaste se.';

  @override
  String get storyPricingSettings => 'Nastavení cen příběhu';

  @override
  String get manageStory => 'Spravovat';

  @override
  String get notificationsSeoDesc => 'Codex Notifications and Feedback Center.';

  @override
  String get notificationsSubtitle =>
      'Aktivita na vašich příbězích, interakce se čtením a oznámení komunity';

  @override
  String get markAllReadSuccess => 'Všechna oznámení označena jako přečtená.';

  @override
  String get supportAndFeedback => 'Podpora a zpětná vazba';

  @override
  String get noNotificationsYet => 'Zatím žádná upozornění.';

  @override
  String get contactCodexTeam => 'Kontaktujte Codex Team';

  @override
  String get contactCodexTeamDesc =>
      'Podělte se s námi o své názory, nápady na funkce nebo technické problémy.';

  @override
  String get feedbackSentSuccess =>
      'Vaše zpětná vazba byla úspěšně odeslána. Děkuju!';

  @override
  String get loginToViewNotifications =>
      'Chcete-li zobrazit oznámení, přihlaste se';

  @override
  String get leaderboardSeoDesc =>
      'Žebříček Codexu: Nejlepší autoři, populární díla a nejaktivnější čtenáři.';

  @override
  String get leaderboardSubtitle =>
      'Nejlepší autoři, populární díla a nejaktivnější čtenáři na Codexu';

  @override
  String get metricReads => 'Čte';

  @override
  String get liste => 'Seznam';

  @override
  String get alinti => 'Citace';

  @override
  String get kategorilerVeKanallar => 'Kategorie a kanály';

  @override
  String get tartismaBaslatAciklama =>
      'Sdílejte své myšlenky s komunitou, ptejte se nebo diskutujte o teoriích.';

  @override
  String get reklamKoduHtmlScript =>
      'Kód reklamy (HTML / Script / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'rychle zveřejnit';

  @override
  String get gundemdekiKonular => 'Populární témata';

  @override
  String get ilkTartismayiSenBaslat =>
      'Zatím zde nebyla otevřena žádná témata. Buďte první, kdo zahájí diskuzi!';

  @override
  String get etiketEkleHint =>
      'Přidejte štítky (např. #fantasy, #characters)...';

  @override
  String get tartismaIcerigi => 'Obsah diskuse';

  @override
  String get hikayeBagla => 'Připojit příběh';

  @override
  String get reklamKoduHint =>
      'Sem vložte svůj kód <script>...</script> nebo <ins class=\'adsbygoogle\'>...</ins>';

  @override
  String get inceleDetay => 'Prozkoumat';

  @override
  String get sohbetlerdeAra => 'Hledat v chatech...';

  @override
  String get bannerBaslik => 'Název banneru';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Umožňuje umístění nativních a skriptových reklam na celém webu.';

  @override
  String get saatOnce => 'před hodinami';

  @override
  String get lutfenBirBaslikGirin => 'Zadejte název';

  @override
  String get sponsorlu => 'Sponzorováno';

  @override
  String get sponsorluIcerik => 'Sponzorovaný obsah';

  @override
  String get gorsel => 'Obrázek';

  @override
  String get kanallardaAra => 'Hledat v kanálech...';

  @override
  String get sen => 'vy';

  @override
  String get tartismaBasariylaOlusturuldu => 'Diskuze byla úspěšně zveřejněna!';

  @override
  String get oku => 'Přečtěte si';

  @override
  String get tartismaIcerikHint =>
      'jaké jsou vaše myšlenky? Zde pište podrobnosti...';

  @override
  String get hikayeSec => 'Vyberte příběh';

  @override
  String get tartismaBasligiHint =>
      'Napište poutavý název shrnující hlavní téma...';

  @override
  String get sponsorluIcerikAciklama =>
      'Vybraná doporučení a oznámení vydavatelů pro naši komunitu.';

  @override
  String get baglantiPanoyaKopyalandi => 'Odkaz zkopírován do schránky!';

  @override
  String get haftaninYazarlari => 'Spisovatelé týdne';

  @override
  String get egik => 'kurzíva';

  @override
  String get birHataOlustu => 'Došlo k chybě';

  @override
  String get teoriVeInceleme => 'Teorie a recenze';

  @override
  String get yenile => 'Obnovit';

  @override
  String get gorselEkle => 'Přidat obrázek';

  @override
  String get ayarlarBasariylaKaydedildi => 'Nastavení byla úspěšně uložena!';

  @override
  String get lutfenBirIcerikGirin => 'Zadejte prosím obsah diskuze';

  @override
  String get yazarlarYukleniyor => 'Načítání autorů...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Vlastní nastavení sponzora / propagačního banneru';

  @override
  String get sonucBulunamadi => 'Nebyly nalezeny žádné výsledky';

  @override
  String get ornekBannerAciklama =>
      'např.: Objevte naši novou fantasy sérii hned teď!';

  @override
  String get yeniBirTartismaBaslat => 'Zahájit novou diskuzi';

  @override
  String get iptal => 'Zrušit';

  @override
  String get dakikaOnce => 'před minutami';

  @override
  String get mesajlar => 'Zprávy';

  @override
  String get toplulukKurallariKisa =>
      'Používejte uctivou mluvu, varujte před spoilery a respektujte autorská práva.';

  @override
  String get ornekBannerBaslik => 'např.: Nejlepší kniha týdne';

  @override
  String get birKanalSecin => 'Vyberte kanál';

  @override
  String get reklamAyarlariniKaydet => 'Uložit nastavení reklamy';

  @override
  String get bannerHedefBaglanti => 'Cílový odkaz banneru (URL)';

  @override
  String get kanallar => 'Kanály';

  @override
  String get reklamlariEtkinlestir => 'Povolit reklamy';

  @override
  String get tartismaBasligi => 'Název diskuze';

  @override
  String get kalin => 'Tučné';

  @override
  String get hikayeAraHint => 'Vyhledat název příběhu nebo autora...';

  @override
  String get bagliHikaye => 'Připojený příběh';

  @override
  String get yeniBirSohbetBaslatin =>
      'Vyhledejte nebo použijte tlačítko nové zprávy a začněte chatovat se čtenářem nebo spisovatelem.';

  @override
  String get tartismayiYayinla => 'Publikovat diskusi';

  @override
  String get profil => 'Profil';

  @override
  String get yazarlikTavsiyesi => 'Poradenství při psaní';

  @override
  String get kod => 'kód';

  @override
  String get reklamYonetimi => 'Správa reklam';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Sdílejte své myšlenky, teorie nebo otázky s komunitou...';

  @override
  String get reklamYonetimiAciklama =>
      'Nakonfigurujte reklamní a sponzorské prostory na webu.';

  @override
  String get toplulukKurallari => 'Pokyny pro komunitu';

  @override
  String get hikayeHakkinda => 'O příběhu';

  @override
  String get bannerAciklama => 'Popis banneru';

  @override
  String get bannerGorselUrl => 'Adresa URL obrázku banneru';

  @override
  String get direktMesajlar => 'Přímé zprávy';

  @override
  String get kesfet => 'Prozkoumat';

  @override
  String get birSohbetSecin => 'Vyberte Chat';

  @override
  String get pulseSixtyLanguagesLiterature => 'Literatura v 60 jazycích';

  @override
  String get pulseAudioStoriesAndNarration => 'Audiopříběhy a vyprávění';

  @override
  String get pulseInteractiveAndCoAuthored => 'Interaktivní a spoluautorské';

  @override
  String get pulseWriterAndReaderClubs => 'Kluby spisovatelů a čtenářů';

  @override
  String get appleSignInAdminTitle => 'Přihlásit se přes Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Zobrazit nebo skrýt možnost Přihlásit se přes Apple pro uživatele webu a mobilních zařízení.';

  @override
  String get secureAuthNote =>
      'Bezpečné a šifrované přihlášení • Vaše soukromí je chráněno';

  @override
  String get kitapKulubu => 'Knižní klub';

  @override
  String get yazarlikTavsiyeleri => 'Tipy pro psaní';

  @override
  String get karakterAnalizi => 'Analýza postav';

  @override
  String get evrenTasarimi => 'Tvorba světa';

  @override
  String get sesliHikayeler => 'Audio příběhy';

  @override
  String get codexUyesi => 'Člen Codexu';

  @override
  String get tartisma => 'Diskuze';

  @override
  String get tumAkis => 'Všechny kanály';

  @override
  String get populerVeTrend => 'Populární & Trendy';

  @override
  String get benimBasliklarim => 'Moje témata';

  @override
  String get okur => 'Čtenář';

  @override
  String get anladim => 'ROZUMIM';

  @override
  String get baglantiyiKopyala => 'Kopírovat odkaz';

  @override
  String get tartisBaglantiKopyalandi =>
      'Odkaz na diskuzi byl zkopírován do schránky!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Opravdu chcete tento komentář smazat?';

  @override
  String get yorumuSil => 'Smazat komentář';

  @override
  String get userProfileNotFoundDesc =>
      'Hledaný profil uživatele neexistuje nebo byl smazán.';

  @override
  String get accountDeleted => 'Účet smazán';

  @override
  String get accountDeletedDesc =>
      'Tento uživatel smazal svůj účet nebo účet již není aktivní.';

  @override
  String get yazaraAboneOl => 'Odebírat autora';

  @override
  String get jetonPaketleri => 'Balíčky mincí';

  @override
  String get codyBaglantisiKopyalandi =>
      'Odkaz Cody\'s byl zkopírován do schránky!';

  @override
  String get seckinIcerik => 'Prémiový obsah';

  @override
  String get yazarProfilineGit => 'PŘEJÍT NA PROFIL';

  @override
  String get kayitliKitaplar => 'Uložené příběhy';

  @override
  String get kutuphanemdeAraHint => 'Hledat v knihovně (název, autor)...';

  @override
  String get sonEklenenler => 'Nedávno přidané';

  @override
  String get sonOkunanlar => 'Nedávno čtené';

  @override
  String get dilVeBolge => 'Jazyk a oblast';

  @override
  String get gorselIipucu => 'Tip k obrázku';

  @override
  String get galeriyiAc => 'Otevřít galerii';

  @override
  String get versiyon => 'Verze';

  @override
  String get bugunKatildin => 'Připojil se dnes';

  @override
  String get bugunKatildi => 'Připojil se dnes';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Zatím neodebíráte žádného autora.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Můžete odebírat své oblíbené autory a podpořit je.';

  @override
  String get toplamAbonelik => 'Celkem odběrů';

  @override
  String get sizeOzelAvantajlar => 'Vaše exkluzivní výhody:';

  @override
  String get bolumOkundu => 'kap. přečteno';

  @override
  String get kararSorusu => 'Otázka k rozhodnutí';

  @override
  String get kararSorusuOrnek => 'např. Měla by Sarah otevřít dveře?';

  @override
  String get henuzAbonenizBulunmuyor => 'Zatím nemáte žádné odběratele.';

  @override
  String get satinAlAction => 'KOUPIT';

  @override
  String get tumunuSatinAl => 'Koupit všechny kapitoly';

  @override
  String get tumBolumleriTekSeferdeAc => 'Odemknout všechny kapitoly najednou';

  @override
  String get tumBolumlerAcildi => 'Všechny kapitoly odemčeny! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'Ceny byly úspěšně aktualizovány! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Nastavte ceny kapitol a hromadného odemykání';

  @override
  String get yetersizBakiyeHata => 'Nedostatečný zůstatek nebo došlo k chybě.';

  @override
  String get readAction => 'Číst';

  @override
  String get inceleAction => 'Zobrazit';

  @override
  String get yeniListeOlustur => 'Vytvořit nový seznam';

  @override
  String get koleksiyonOlusturuldu => 'Sbírka vytvořena!';

  @override
  String get listeyiSil => 'Smazat seznam';

  @override
  String get listeSilindi => 'Seznam smazán.';

  @override
  String get inLibrary => 'V knihovně';

  @override
  String get addToLibrary => 'Přidat do knihovny';

  @override
  String get harikaExclamation => 'Skvělé!';

  @override
  String get abonelereSunulanAvantajlar => 'Výhody pro odběratele:';

  @override
  String get toplamAbone => 'Celkem odběratelů';

  @override
  String get communityNewsHeadline => 'Puls komunity';

  @override
  String get communityLiveBadge => 'ŽIVĚ';

  @override
  String communityUserJoined(String name) {
    return '$name se připojil(a) ke Codexu! Vítejte! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name vydal(a) svou první knihu: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name sdílel(a) nový příběh: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» je nyní v trendech! 🔥';
  }

  @override
  String get communityJustNow => 'Právě teď';

  @override
  String get communityViewAction => 'Zobrazit';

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
  String get exploreSubtitle => 'Objevujte příběhy, světy a autory';

  @override
  String get popularGenres => 'Populární žánry';

  @override
  String get genresCountSuffix => 'Žánry';

  @override
  String get curatedBadge => 'Vybrané';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'TRENDY';

  @override
  String get storyCountUnit => 'děl';

  @override
  String get codexOriginalBadge => 'CODEX ORIGINÁL';

  @override
  String get newReleases => 'Novinky';

  @override
  String get popularAuthors => 'Populární autoři';

  @override
  String get anonymousUser => 'Anonymní';

  @override
  String get newBadge => 'NOVÉ';

  @override
  String get chapterDecisionPoll => 'ROZHODOVACÍ ANKETA NA KONCI KAPITOLY';

  @override
  String get pollClosed => 'Ukončeno';

  @override
  String pollSubtitleDesc(int count) {
    return 'Autor může další kapitolu vytvořit podle vítězné možnosti • $count hlasů';
  }

  @override
  String pollVoteCount(int count) {
    return '$count hlasů';
  }

  @override
  String get endOfChapterPollTitle =>
      'Rozhodovací / tipovací anketa na konci kapitoly';

  @override
  String get addEndOfChapterPoll => 'Přidat anketu na konec kapitoly';

  @override
  String get endOfChapterPollDesc =>
      'Čtenáři mohou na konci kapitoly hlasovat o vývoji příběhu.';

  @override
  String get updateChapterAndPollDesc =>
      'Aktualizovat změny a nastavení ankety.';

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
