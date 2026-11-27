// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get appName => 'Codex';

  @override
  String get codyTitle => 'Codyho';

  @override
  String get codySubtitle => 'Nájdite nové príbehy prejdením prstom';

  @override
  String get publish => 'Publikovať';

  @override
  String get selectStoryOptional => '1. Vyberte položku Príbeh (voliteľné)';

  @override
  String get noStoryNeeded => 'Svoj príspevok nemusíte spájať s príbehom.';

  @override
  String get independentPost => 'Nezávislý príspevok';

  @override
  String get selectColor => 'Vyberte položku Farba';

  @override
  String get sendMessage => 'Odoslať ako správu';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nObjavil som tohto skvelého Codyho v aplikácii Codex! ✨\nStiahnuť teraz: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Vytvorte Codyho';

  @override
  String get livePreview => 'ŽIVÝ NÁHĽAD';

  @override
  String get quoteHint => 'Sem napíšte zaujímavý citát...';

  @override
  String get gradientPresets => 'Predvoľby prechodov';

  @override
  String get codySuccess => 'Cody bol úspešne pridaný! 🎉';

  @override
  String get codyEmpty => 'Zatiaľ žiadny Codys.';

  @override
  String get saved => 'Uložené';

  @override
  String get savedTeasersSubtitle => 'Vaše uložené príspevky';

  @override
  String get noSavedTeasers => 'Zatiaľ ste neuložili žiadne príspevky.';

  @override
  String get readingList => 'ZOZNAM NA ČÍTANIE';

  @override
  String get premiumMembership => 'Prémiové členstvo';

  @override
  String get premiumBenefit => 'Neobmedzené čítanie a písanie';

  @override
  String get readingHistory => 'Čítanie histórie';

  @override
  String get coinStore => 'Obchod s mincami';

  @override
  String get dayMode => 'Denný režim';

  @override
  String get nightMode => 'Nočný režim';

  @override
  String get helpSupport => 'Pomoc a podpora';

  @override
  String get shareApp => 'Zdieľať aplikáciu';

  @override
  String get viewProfile => 'Zobraziť profil';

  @override
  String get shareAppText =>
      'Codex – platforma na čítanie a písanie príbehov\n\nObjavte tisíce príbehov, napíšte svoj vlastný!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Objavte';

  @override
  String get noDiscoverContent => 'Zatiaľ žiadny obsah na objavovanie.';

  @override
  String sharedTeaser(String title) {
    return 'Zdieľal Cody: $title';
  }

  @override
  String sentTo(String name) {
    return 'Odoslané na $name';
  }

  @override
  String get sendToFriend => 'Odoslať priateľovi';

  @override
  String get searchFriend => 'Hľadať priateľov...';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Zrušiť';

  @override
  String get delete => 'Odstrániť';

  @override
  String error(String errorMessage) {
    return 'Chyba: $errorMessage';
  }

  @override
  String get loading => 'Načítava sa...';

  @override
  String get trendingStories => 'Populárne príbehy 🔥';

  @override
  String get bestOfWeek => 'To najlepšie z týždňa';

  @override
  String get bestOfWeekDesc => 'Najčítanejšie tento týždeň';

  @override
  String get hiddenGems => 'Skryté drahokamy';

  @override
  String get hiddenGemsDesc => 'Čaká na objavenie';

  @override
  String get shortAndSweet => 'Krátke a sladké';

  @override
  String get shortAndSweetDesc =>
      'Príbehy, ktoré zvládnete dokončiť na jedno posedenie';

  @override
  String get featuredCollections => 'Odporúčané zbierky';

  @override
  String get freshAuthors => 'ČERSTVÍ AUTORI 🌟';

  @override
  String get waitingToBeDiscovered => 'ČAKÁ NA OBJAVENIE 💎';

  @override
  String get whatsYourMood => 'akú máš náladu?';

  @override
  String get moodSad => 'Smutný';

  @override
  String get moodExciting => 'Vzrušujúce';

  @override
  String get moodRomantic => 'Romantické';

  @override
  String get moodScary => 'Desivé';

  @override
  String get moodRelaxing => 'Relaxačné';

  @override
  String get moodMysterious => 'Tajomný';

  @override
  String get moodFunny => 'Smiešne';

  @override
  String get processing => 'Spracováva sa...';

  @override
  String get save => 'Uložiť';

  @override
  String get update => 'Aktualizovať';

  @override
  String get add => 'Pridať';

  @override
  String get close => 'Zavrieť';

  @override
  String get send => 'Odoslať';

  @override
  String get share => 'zdieľať';

  @override
  String get message => 'Správa';

  @override
  String get linkCopied => 'Odkaz bol skopírovaný do schránky';

  @override
  String get edit => 'Upraviť';

  @override
  String get remove => 'Odstrániť';

  @override
  String get unknown => 'Neznámy';

  @override
  String get status => 'Stav';

  @override
  String get reject => 'Odmietnuť';

  @override
  String get pay => 'zaplatiť';

  @override
  String get price => 'Cena';

  @override
  String get yes => 'áno';

  @override
  String get no => 'Nie';

  @override
  String get all => 'Všetky';

  @override
  String loginFailed(String error) {
    return 'Prihlásenie zlyhalo: $error';
  }

  @override
  String generalError(String message) {
    return 'Všeobecná chyba: $message';
  }

  @override
  String get googleUser => 'Používateľ Google';

  @override
  String get defaultBioReader => 'Ahojte, som nový čitateľ!';

  @override
  String get defaultBioWriter => 'Dobrý deň, som nový spisovateľ!';

  @override
  String get fillAllFields => 'Vyplňte všetky polia.';

  @override
  String get ageRestrictionError =>
      'Ak chcete používať túto aplikáciu, musíte mať aspoň 13 rokov.';

  @override
  String get unknownError => 'Vyskytla sa chyba, skúste to znova.';

  @override
  String get login => 'Prihláste sa';

  @override
  String get signup => 'Zaregistrujte sa';

  @override
  String get email => 'Email';

  @override
  String get invalidEmail => 'Zadali ste neplatnú e-mailovú adresu.';

  @override
  String get username => 'Používateľské meno';

  @override
  String get usernameHint => 'Napr.: knihomoľ';

  @override
  String get usernameLengthError => 'Minimálne 4 znaky.';

  @override
  String get usernameSpaceError => 'Nesmie obsahovať medzery.';

  @override
  String get password => 'heslo';

  @override
  String get passwordLengthError => 'Minimálne 6 znakov.';

  @override
  String get gender => 'Pohlavie';

  @override
  String get female => 'Žena';

  @override
  String get male => 'Mužský';

  @override
  String get preferNotToSay => 'Radšej nehovor';

  @override
  String get birthDate => 'Dátum narodenia';

  @override
  String get select => 'Vyberte';

  @override
  String get or => 'alebo';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Nemáte účet? Zaregistrujte sa';

  @override
  String get haveAccountLogin => 'Už máte účet? Prihláste sa';

  @override
  String get oneLastStep => 'Posledný krok! 🎉';

  @override
  String get completeInfoToContinue =>
      'Ak chcete pokračovať, vyplňte informácie.';

  @override
  String get chooseUsername => 'Vyberte Používateľské meno';

  @override
  String get completeRegistration => 'Dokončite registráciu';

  @override
  String get loginNeededTitle => 'Vyžaduje sa prihlásenie';

  @override
  String get loginNeededSubtitle =>
      'Ak chcete vykonať túto akciu, musíte sa prihlásiť.';

  @override
  String get signInWithGoogle => 'Prihláste sa pomocou Google';

  @override
  String get signInWithApple => 'Prihláste sa pomocou Apple';

  @override
  String get otherLoginOptions => 'Ďalšie možnosti prihlásenia';

  @override
  String get writerPortal => 'PORTÁL SPISOVATEĽOV';

  @override
  String get continuingStories => 'PREBIEHA';

  @override
  String get completedStories => 'DOKONČENÉ';

  @override
  String get saving => 'ULOŽENIE...';

  @override
  String get storyPublished => 'PRÍBEH ZVEREJNENÝ!';

  @override
  String get draftCreated => 'NÁVRH VYTVORENÝ!';

  @override
  String get writeNewStory => 'NAPÍŠTE NOVÝ PRÍBEH';

  @override
  String get noCompletedStories => 'Zatiaľ nemáte žiadne dokončené príbehy.';

  @override
  String get noStoriesYet => 'Zatiaľ nemáte žiadne príbehy.';

  @override
  String get untitled => 'BEZ NÁZVU';

  @override
  String get draft => 'NÁVRH';

  @override
  String get createNewStory => 'VYTVORTE NOVÝ PRÍBEH';

  @override
  String get create => 'VYTVORIŤ';

  @override
  String get selectCover => 'VYBERTE KRYT';

  @override
  String get storyTitleLabel => 'NÁZOV PRÍBEHU';

  @override
  String get categoriesLabel => 'KATEGÓRIE (VYBERTE LEN 1)';

  @override
  String get selectCategory => 'VYBERTE KATEGÓRIU';

  @override
  String get selectCategorySingle => 'VYBERTE KATEGÓRIU (LEN 1)';

  @override
  String get heroes => 'HEROES';

  @override
  String get addCharacterName => 'PRIDAŤ NÁZOV POSTAVY';

  @override
  String get targetAudience => 'CIEĽOVÉ PUBLIKUM';

  @override
  String get adultLabel => 'DOSPELÝ (18+)';

  @override
  String get descriptionIntro => 'POPIS / ÚVOD';

  @override
  String get writeIntroWithAI => 'Napíšte úvod s AI';

  @override
  String get summaryHint =>
      'Napíšte úvod alebo zhrnutie, ktoré čitateľov zaujme...';

  @override
  String get addTagHint => 'Pridať značku (stlačte Enter)';

  @override
  String get copyrights => 'AUTORSKÉ PRÁVA';

  @override
  String get copyrightType => 'TYP AUTORSKÉHO PRÁVA';

  @override
  String get allRightsReserved => 'Všetky práva vyhradené';

  @override
  String get allRightsReservedDesc =>
      'Autor vlastní všetky práva na toto dielo. Žiadna jeho časť nesmie byť reprodukovaná bez povolenia.';

  @override
  String get publicDomain => 'Public Domain';

  @override
  String get publicDomainDesc =>
      'Toto dielo nepodlieha autorským právam. Ktokoľvek ho môže používať, upravovať a distribuovať.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (uvedenie zdroja)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Ostatní môžu zdieľať a upravovať toto dielo, pokiaľ uvedú primerané uznanie autorovi.';

  @override
  String get creativeCommonsNonCommercial => 'Creative Commons (nekomerčné)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Ostatní môžu zdieľať a upravovať toto dielo len na nekomerčné účely, s kreditom.';

  @override
  String get copyrightAccept =>
      'Prečítal som si pravidlá autorských práv a súhlasím s tým, že môj príbeh je originálny.';

  @override
  String get aiRequirementWarning =>
      'Zadajte názov, kategóriu a aspoň jeden znak pre AI.';

  @override
  String get aiGenerating => 'AI píše úvod príbehu... 🤖';

  @override
  String get introCreated => 'Úvod vytvorený! ✨';

  @override
  String get aiNoResponse => 'AI nedokázala odpovedať.';

  @override
  String get draftManagement => 'RIADENIE NÁVRHU';

  @override
  String get published => 'ZVEREJNENÉ';

  @override
  String get completed => 'DOKONČENÉ';

  @override
  String get storyCompletedMsg =>
      'Príbeh bude označený ako DOKONČENÝ.\nTo ukazuje, že príbeh je dokončený a neprichádzajú žiadne nové kapitoly.\n\nPríbeh sa presunie na kartu „Dokončené“.';

  @override
  String get storyContinuingMsg =>
      'Príbeh bude označený ako PREBIEHAJÚCI a presunutý na kartu „Prebiehajúci“.';

  @override
  String get completeStoryQuestion => 'Kompletný príbeh?';

  @override
  String get continueStoryQuestion => 'Pokračovať v príbehu?';

  @override
  String get storyCompletedSuccess => 'Príbeh dokončený! 🎉';

  @override
  String get storyReactivated => 'Príbeh bol znova aktivovaný.';

  @override
  String get editStoryDetails => 'Upraviť podrobnosti príbehu';

  @override
  String get isStoryPaidQuestion => 'Bude tento príbeh zaplatený?';

  @override
  String get publishing => 'Zverejňuje sa...';

  @override
  String get storyPublishedSuccess => 'Príbeh zverejnený!';

  @override
  String get chapterUpdated => 'Kapitola aktualizovaná!';

  @override
  String get chapterAdded => 'Kapitola pridaná';

  @override
  String get wordCountBonus => '🌟 1000+ slov! Získané body.';

  @override
  String get chapterDeleted => 'Kapitola vymazaná.';

  @override
  String get deleteStoryQuestion => 'VYMAZAŤ PRÍBEH?';

  @override
  String get deleteStoryWarning =>
      'Túto akciu nie je možné vrátiť späť.\n\n- Príbeh bude vymazaný z databázy.\n- Všetky kapitoly budú vymazané.\n- Bude odstránený z čitateľských knižníc.\n\nsi si istý?';

  @override
  String get yesDelete => 'Áno, Odstrániť';

  @override
  String get generalStats => 'VŠEOBECNÉ ŠTATISTIKY';

  @override
  String get totalWords => 'SPOLU SLOV';

  @override
  String get totalComments => 'CELKOM KOMENTÁROV';

  @override
  String get totalLikes => 'CELKOVÝ POČET PÁČI SA MI';

  @override
  String get readDuration => 'TRVANIE ČÍTANIA';

  @override
  String get chapterInteractionAnalysis => 'KAPITOLA ANALÝZA INTERAKCIÍ';

  @override
  String get mostRatedChapter => 'NAJVIAC HODNOTENÁ KAPITOLA';

  @override
  String get mostCommentedChapter => 'NAJKOMENTOVANEJŠIE KAPITOLA';

  @override
  String get scopeAnalysis => 'ROZSAH ANALÝZY';

  @override
  String get longestChapter => 'NAJDLHŠIA KAPITOLA';

  @override
  String get shortestChapter => 'NAJKRATŠIA KAPITOLA';

  @override
  String get noData => 'Žiadne údaje';

  @override
  String get noChaptersAdded => 'ZATIAĽ ŽIADNE PRIDANÉ KAPITOLY.';

  @override
  String get scheduled => 'PLÁNOVANÝ';

  @override
  String get publishToAddChapters =>
      'NAJPRV ZVEREJNIŤ PRÍBEH A PRIDAJTE KAPITOLY.';

  @override
  String get writeNewChapter => 'NAPÍŠTE NOVÚ KAPITOLU';

  @override
  String get untitledChapter => 'Kapitola bez názvu';

  @override
  String get editorLoadError => 'Chyba načítania editora';

  @override
  String get chapterUpper => 'KAPITOLA';

  @override
  String get aiWriterAssistant => '✨ Asistent AI Writer';

  @override
  String get continueStory => 'Pokračovať v príbehu';

  @override
  String get aiContinueDesc => 'Analyzuje predchádzajúce kapitoly a pokračuje.';

  @override
  String get createDraftScene => 'Vytvoriť koncept / scénu';

  @override
  String get aiDraftDesc => 'Zadajte tému a postavy, vytvorte scénu.';

  @override
  String get fixGrammar => 'Opravte gramatiku a tok';

  @override
  String get aiFixDesc => 'Upraví aktuálny text.';

  @override
  String get sceneCreator => 'Scene Creator';

  @override
  String get sceneTopic => 'Téma / Udalosť scény';

  @override
  String get sceneTopicHint => 'Príklad: Ahmed nájde starú truhlicu...';

  @override
  String get sceneCharacters => 'Postavy v scéne';

  @override
  String get sceneCharactersHint => 'Príklad: Ahmed, Ayse...';

  @override
  String get aiReadingHistory =>
      'Čítanie minulých kapitol a pokračovanie... 📖';

  @override
  String get storyContinued => 'Príbeh pokračoval! ✨';

  @override
  String get turkish => 'turecký';

  @override
  String get english => 'angličtina';

  @override
  String get russian => 'ruský';

  @override
  String get german => 'nemecký';

  @override
  String get french => 'francúzsky';

  @override
  String get spanish => 'španielčina';

  @override
  String get italian => 'taliansky';

  @override
  String get aiThinking => 'AI premýšľa... 🤖';

  @override
  String get added => 'Pridané';

  @override
  String get aiResults => 'Výsledky AI';

  @override
  String get publishingOptions => 'Možnosti publikovania';

  @override
  String get publishNow => 'Publikovať teraz';

  @override
  String get publishNowDesc => 'Kapitola bude okamžite viditeľná.';

  @override
  String get schedulePublish => 'Naplánovať zverejnenie';

  @override
  String get schedulePublishDesc => 'Posúvaním vyberte dátum a čas.';

  @override
  String get selectDate => 'Vyberte Dátum';

  @override
  String get deleteChapter => 'Odstrániť kapitolu';

  @override
  String get deleteChapterConfirm => 'Naozaj chcete odstrániť túto kapitolu?';

  @override
  String get draftSaved => 'Koncept bol uložený.';

  @override
  String get editChapter => 'Upraviť kapitolu';

  @override
  String get newChapter => 'Nová kapitola';

  @override
  String get chapterTitleLabel => 'Názov kapitoly';

  @override
  String wordCount(int count) {
    return '$count Slová';
  }

  @override
  String get attention => 'POZOR!';

  @override
  String get seederWarning =>
      'Do databázy sa tak pridá 50 používateľov a stovky príbehov. Pokračovať?';

  @override
  String get seederSuccess => 'Testovacie údaje boli úspešne vytvorené!';

  @override
  String get fixingData => 'Opravujú sa údaje... Čakajte prosím.';

  @override
  String get dataFixed => 'Údaje boli úspešne opravené! Teraz môžete hľadať.';

  @override
  String get logoUpdated => 'LOGO AKTUALIZOVANÉ!';

  @override
  String get logoReset => 'RESETOVAŤ NA PREDCHOZIE LOGO.';

  @override
  String get paymentSuccess => 'PLATBA ÚSPEŠNÁ.';

  @override
  String get requestRejected => 'ŽIADOSŤ ZAMIETNUTÁ';

  @override
  String get userVerified => 'UŽÍVATEĽOM OVERENÉ! DANÝ MODRÝ ŠTÍTOK.';

  @override
  String get featuredLimitError => 'DO VITRÍNY MÔŽETE PRIDAŤ LEN 5 KNÍH.';

  @override
  String get addedToFeatured => 'KNIHA PRIDANÁ DO VITRÍNY!';

  @override
  String get removedFromFeatured => 'KNIHA ODSTRÁNA Z VITRÍNY!';

  @override
  String get addNewPackage => 'PRIDAŤ NOVÝ BALÍK';

  @override
  String get editPackage => 'UPRAVIŤ BALÍČEK';

  @override
  String get coinAmountHint => 'SUMA MINCE (PR: 100)';

  @override
  String get priceHint => 'CENA (TL) (PR: 39,99)';

  @override
  String get deleteConfirmation => 'Vymazať potvrdenie';

  @override
  String get packageDeleteWarning =>
      'TENTO BALÍČEK BUDE ODSTRANENÝ Z PREDAJNE.';

  @override
  String get adminPanel => 'ADMIN PANEL';

  @override
  String get dashboard => 'DASHBOARD';

  @override
  String get sales => 'PREDAJ';

  @override
  String get payments => 'PLATBY';

  @override
  String get approvals => 'SCHVÁLENIA';

  @override
  String get store => 'PREDAJ';

  @override
  String get showcase => 'Vitrína';

  @override
  String get settings => 'NASTAVENIA';

  @override
  String get generalStatus => 'VŠEOBECNÝ STAV';

  @override
  String get totalRevenue => 'CELKOVÉ PRÍJMY';

  @override
  String get totalExpense => 'CELKOVÉ NÁKLADY';

  @override
  String get netProfit => 'ČISTÝ ZISK';

  @override
  String get totalSales => 'CELKOVÝ PREDAJ';

  @override
  String get paidRequests => 'PLATENÉ POŽIADAVKY';

  @override
  String get databaseTools => 'DATABÁZOVÉ NÁSTROJE';

  @override
  String get createTestData => 'VYTVORIŤ TESTOVACIE ÚDAJE (50 POUŽÍVATEĽOV)';

  @override
  String get fixData => 'OPRAVIŤ EXISTUJÚCE ÚDAJE (Pridať kľúčové slová)';

  @override
  String get searchNameOrEmail => 'VYHĽADAŤ MENO ALEBO E-MAIL';

  @override
  String get noRecordFound => 'ŽIADNY ZÁZNAM SA NENAŠIEL.';

  @override
  String get noRequests => 'ŽIADNE ODVOLANIA.';

  @override
  String get noPendingRequests => 'ŽIADNE ČEKAJÚCE ODVOLANIA.';

  @override
  String get noEmail => 'ŽIADNY EMAIL';

  @override
  String get noPackagesAdd => 'ŽIADNE BALÍČKY. PRIDAŤ (+)';

  @override
  String get codexCoin => 'KÓDEXOVÁ MINCA';

  @override
  String get searchBookTitle => 'VYHĽADAŤ NÁZOV KNIHY...';

  @override
  String get bookNotFound => 'KNIHA NENÁJDENÁ.';

  @override
  String showcaseNumber(int number) {
    return 'Číslo vitríny: $number';
  }

  @override
  String get addToShowcase => 'PRIDAŤ DO VITRÍNY';

  @override
  String get full5of5 => 'FULL (5/5)';

  @override
  String get appearanceLogo => 'VZHĽAD A LOGO';

  @override
  String get currentLogo => 'AKTUÁLNE LOGO';

  @override
  String get uploadLogo => 'NAHRAŤ LOGO';

  @override
  String get resetToDefault => 'RESET TO DEFAULT';

  @override
  String logoSize(int size) {
    return 'VEĽKOSŤ LOGA: ${size}px';
  }

  @override
  String get themeColors => 'FARBY TÉMY';

  @override
  String get primaryColor => 'Primárna farba';

  @override
  String get backgroundColor => 'FARBA POZADIA';

  @override
  String get pickColor => 'Vyberte farbu';

  @override
  String get editorsChoice => 'VOĽBA REDAKTORA';

  @override
  String get readNow => 'ČÍTAJTE TERAZ';

  @override
  String get storiesOfTheDay => 'ROZPRÁVKY DŇA 📅';

  @override
  String get completedStoriesSection => 'DOKONČENÉ PRÍBEHY ✅';

  @override
  String get codexPicks => 'VÝBER KÓDEXU ✨';

  @override
  String get immersiveStories => 'IMERZNÉ PRÍBEHY 😲';

  @override
  String get codexOriginals => 'ORIGINÁLY KÓDEXU';

  @override
  String get popularTrend => 'POPULÁRNE A TRENDOVÉ';

  @override
  String get browseCategories => 'PREHLIADAŤ KATEGÓRIE';

  @override
  String get homeTab => 'Domov';

  @override
  String get exploreTab => 'PRESKÚMAŤ';

  @override
  String get writeTab => 'Napíšte';

  @override
  String get libraryTab => 'KNIŽNICA';

  @override
  String get profileTab => 'PROFIL';

  @override
  String get codexAiEnabled => 'CODEX AI POVOLENÝ';

  @override
  String get aiRequirementTitle => '💡 Systémové požiadavky';

  @override
  String get aiRequirementBody =>
      'Codex AI je vysokovýkonná inteligencia, ktorá umožňuje interakciu s postavami v reálnom čase. Pre najlepší zážitok odporúčame nasledujúce špecifikácie:';

  @override
  String get aiWarningRisk =>
      '⚠️ Upozornenie: Zariadenia pod požiadavkami môžu zaznamenať oneskorenie alebo neočakávané zlyhania.';

  @override
  String get aiMinRam => '• Minimálne 4 GB RAM (odporúča sa 6 GB +)';

  @override
  String get aiGpuRequired => '• GPU s podporou OpenCL';

  @override
  String get startAiChat => 'Spustite chat AI';

  @override
  String get writersOfWeek => 'SPISOVATELIA TÝŽDŇA';

  @override
  String get mostActive => 'NAJAKTÍVNEJŠÍ';

  @override
  String get continueReading => 'POKRAČOVAŤ V ČÍTANÍ';

  @override
  String get whereYouLeftOff => 'Kde ste skončili';

  @override
  String get noStories => 'Zatiaľ žiadne príbehy.';

  @override
  String get writersFlow => 'Tok spisovateľov';

  @override
  String get storyDownloading => 'Príbeh sa sťahuje...';

  @override
  String get downloadComplete => 'Sťahovanie dokončené!';

  @override
  String get deleteConfirmationTitle => 'Odstrániť?';

  @override
  String get deleteConfirmationBody =>
      'Tento príbeh bude odstránený z vášho zariadenia.';

  @override
  String get downloadsDeleted => 'Stiahnuté súbory boli odstránené.';

  @override
  String get addedToLibrary => 'Pridané do knižnice!';

  @override
  String get removedFromLibrary => 'Odstránené z knižnice.';

  @override
  String get offlineWarning => 'Žiadny internet a nestiahnuté príbehy.';

  @override
  String get offlineSelectChapter => 'Režim offline: Vyberte kapitolu.';

  @override
  String get noChapters => 'Zatiaľ žiadne kapitoly.';

  @override
  String get chapter => 'kapitola';

  @override
  String get chapters => 'kapitoly';

  @override
  String get chapterNotDownloaded => 'Táto kapitola nie je stiahnutá!';

  @override
  String get lockedChapter => 'Uzamknutá kapitola';

  @override
  String get lockedContentWarning =>
      'Toto je pôvodný obsah Codexu. Ak chcete čítať, musíte ho odomknúť.';

  @override
  String get unlock => 'Odomknúť';

  @override
  String get unlockCost => 'Cena: 5 mincí';

  @override
  String get chapterUnlockedEnjoy => 'Kapitola odomknutá! Užite si to.';

  @override
  String get insufficientCoins => 'Nedostatočné mince';

  @override
  String get insufficientCoinsBody =>
      'Nemáte dostatok rovnováhy. Ísť do obchodu?';

  @override
  String get goToStore => 'Prejdite do Obchodu';

  @override
  String get tipSent => 'Tip odoslaný!';

  @override
  String get supportAuthor => 'Podporte autora';

  @override
  String get supportAuthorBody =>
      'Ak sa vám tento príbeh páčil, môžete poslať mince na podporu autora.';

  @override
  String get likes => 'Páči sa mi';

  @override
  String get comments => 'Komentáre';

  @override
  String get views => 'názory';

  @override
  String get readingTime => 'min prečítané';

  @override
  String get offlineMode => 'Režim offline';

  @override
  String get storyDownloadedOfflineMsg =>
      'Tento príbeh je stiahnutý. Môžete začať čítať.';

  @override
  String get deleteOfflineData => 'Odstrániť príbeh (údaje offline)';

  @override
  String get noInternetOrStoryNotFound =>
      'Nenašiel sa žiadny internet ani príbeh.';

  @override
  String get author => 'Autor';

  @override
  String get noSummary => 'Žiadne zhrnutie.';

  @override
  String get summary => 'Zhrnutie';

  @override
  String get characters => 'Hrdinovia';

  @override
  String get adultWarning => 'DOSPELÝ (18+)';

  @override
  String get general => 'generál';

  @override
  String get copyrightUnknown => 'Autorské práva neznáme';

  @override
  String get startReading => 'Začnite čítať';

  @override
  String get youMayAlsoLike => 'Môže sa vám tiež páčiť';

  @override
  String get cost5Coins => 'Cena: 5 mincí';

  @override
  String get chapterUnlockedMsg => 'Kapitola odomknutá! Užite si to.';

  @override
  String get tipSentMsg => 'Tip odoslaný!';

  @override
  String get downloadCompleteMsg => 'Sťahovanie dokončené!';

  @override
  String get insufficientBalance => 'NEDOSTATOČNÁ ROVNOVÁHA';

  @override
  String get tipSentSuccess => 'TIP ODOSLANÝ! 🎉';

  @override
  String get chapterLockedTitle => 'Kapitola zamknutá';

  @override
  String get chapterLockedDesc =>
      'Ak si chcete prečítať túto kapitolu Codex Original, musíte ju odomknúť.';

  @override
  String get unlockWith5Coins => 'Odomknite pomocou 5 mincí';

  @override
  String get addInlineComment => 'Pridať vložený komentár';

  @override
  String get commentedText => 'Komentovaný text:';

  @override
  String get yourComment => 'Váš komentár:';

  @override
  String get writeYourOpinion => 'Napíšte svoj názor...';

  @override
  String get saveComment => 'Uložiť komentár';

  @override
  String get inlineCommentSaved => 'Vložený komentár bol uložený!';

  @override
  String get chapterComments => 'Komentáre ku kapitole';

  @override
  String get inlineComments => 'Vložené komentáre';

  @override
  String get beFirstToComment => 'Pridajte komentár ako prvý!';

  @override
  String get noInlineComments =>
      'Zatiaľ žiadne vložené komentáre. Vyberte text a pridajte ho!';

  @override
  String get writeChapterComment => 'Napíšte svoj komentár...';

  @override
  String get commentSent => 'Komentár bol odoslaný!';

  @override
  String get appearanceSettings => 'Nastavenia vzhľadu';

  @override
  String get theme => 'Téma';

  @override
  String get dayTheme => 'deň';

  @override
  String get sepiaTheme => 'Sépia';

  @override
  String get nightTheme => 'Noc';

  @override
  String get fontSize => 'Veľkosť písma';

  @override
  String get fontType => 'Typ písma';

  @override
  String get defaultFont => 'Predvolené';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Monospace';

  @override
  String get supportWriterTitle => 'PODPOR SPISOVATEĽA 🎁';

  @override
  String get supportWriterDesc => 'Pošlite mince ako poďakovanie autorovi.';

  @override
  String get editProfile => 'UPRAVIŤ PROFIL';

  @override
  String get setProfilePic => 'Nastaviť obrázok profilu';

  @override
  String get setCoverPic => 'Nastaviť titulný obrázok';

  @override
  String get usernameError =>
      'Používateľské meno musí mať aspoň 4 znaky a bez medzier.';

  @override
  String get basicInfo => 'ZÁKLADNÉ INFO';

  @override
  String get displayName => 'ZOBRAZIŤ MENO';

  @override
  String get usernameLabel => 'USERNAME';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'PODROBNOSTI';

  @override
  String get location => 'POLOHA';

  @override
  String get birthDateLabel => 'DÁTUM NARODENIA (DD-MM-RRRR)';

  @override
  String get writingStyle => 'Štýl písania';

  @override
  String get website => 'WEBOVÁ STRÁNKA';

  @override
  String get favGenre => 'Obľúbený žáner';

  @override
  String get updateFullStory => 'Aktualizovať celý príbeh';

  @override
  String get updated => 'Aktualizované!';

  @override
  String get writerWallet => 'Spisovateľská peňaženka 💰';

  @override
  String get pleaseLogin => 'Prosím prihláste sa.';

  @override
  String get walletNotFound => 'Údaje o peňaženke sa nenašli.';

  @override
  String get activateWallet => 'Aktivovať Peňaženku';

  @override
  String get totalEarnings => 'Celkové zárobky';

  @override
  String get earned => 'Zarobené';

  @override
  String get commission => 'Komisia';

  @override
  String get net => 'net';

  @override
  String get withdrawMoney => 'Vybrať peniaze';

  @override
  String get lastTransactions => 'Posledné transakcie';

  @override
  String get noTransactions => 'Zatiaľ žiadne transakcie.';

  @override
  String get boughtChapter => 'kúpil kapitolu';

  @override
  String get withdrawalRequest => 'Žiadosť o výber';

  @override
  String withdrawableAmount(double amount) {
    return 'Možnosť výberu: $amount ₺';
  }

  @override
  String get fullName => 'Celé meno';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Suma (TL)';

  @override
  String get submitRequest => 'Odoslať žiadosť';

  @override
  String get requestReceived => 'Žiadosť o výber bola prijatá!';

  @override
  String get newFollower => 'Nový sledovateľ 🎉';

  @override
  String get startedFollowingYou => 'začal ťa sledovať!';

  @override
  String get unfollow => 'NESLEDOVAŤ';

  @override
  String get follow => 'Sledujte';

  @override
  String get weeklyRank => 'TÝŽDENNÝ RANK';

  @override
  String youAreRanked(int rank) {
    return 'STE NA Č. $rank';
  }

  @override
  String get readingStats => 'ČÍTANIE ŠTATISTIKY';

  @override
  String get words => 'SLOVÁ';

  @override
  String get books => 'KNIHY';

  @override
  String get points => 'BODY';

  @override
  String get streak => 'STREAK';

  @override
  String get badgeCollection => 'ZBER ODZNAKOV';

  @override
  String get favGenres => 'OBĽÚBENÉ ŽÁNRE';

  @override
  String get viewTable => 'ZOBRAZIŤ TABUĽKU';

  @override
  String get stories => 'PRÍBEHY';

  @override
  String get boards => 'DOSKY';

  @override
  String get achievements => 'ÚSPECHY';

  @override
  String get about => 'O';

  @override
  String get addNewPhoto => 'PRIDAŤ NOVÚ FOTKU';

  @override
  String get uploading => 'Nahráva sa...';

  @override
  String get boardEmpty => 'DOSKA PRÁZDNA';

  @override
  String get sharePhoto => 'ZDIEĽAŤ FOTO';

  @override
  String get writeDescription => 'Napíšte popis...';

  @override
  String get fastUploadStarted => 'Rýchle nahrávanie začalo...';

  @override
  String get success => 'ÚSPECH!';

  @override
  String get deletePhotoWarning =>
      'Táto fotografia bude natrvalo odstránená z vašej nástenky.';

  @override
  String get photoDeleted => 'Fotografia bola odstránená.';

  @override
  String get wordHunter => 'LOVEC SLOV';

  @override
  String get chapterBeast => 'KAPITOLA ZVER';

  @override
  String get masterWriter => 'MAJSTER SPISOVATEĽ';

  @override
  String get wordWizard => 'SLOVNÝ ČAROVNÍK';

  @override
  String get commentator => 'KOMENTÁTOR';

  @override
  String get critic => 'KRITICKÝ';

  @override
  String get phenomenon => 'FENOMÉN';

  @override
  String get explorer => 'EXPLORER';

  @override
  String get streakCatcher => 'LAPAČ STREAKOV';

  @override
  String get librarian => 'KNIHOVNÍK';

  @override
  String noStoriesInCat(String category) {
    return 'Žiadne správy v \'$category\'.';
  }

  @override
  String get messages => 'Správy';

  @override
  String get noMessagesYet => 'Zatiaľ žiadne správy.';

  @override
  String get searchUser => 'Hľadať používateľa...';

  @override
  String get userNotFound => 'Používateľ sa nenašiel';

  @override
  String get noChatHistory => 'Bez histórie. Povedz ahoj! 👋';

  @override
  String get photoMessage => '📷 Fotka';

  @override
  String get writeMessage => 'Napíšte správu...';

  @override
  String get rooms => 'Izby';

  @override
  String get pinnedMessages => 'Pripnuté správy';

  @override
  String slowModeHint(int count) {
    return 'Aktívny pomalý režim (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Správa v $roomName...';
  }

  @override
  String get searchMessagesHint => 'Hľadať v správach...';

  @override
  String get channelType => 'Typ kanála';

  @override
  String get generalChannel => 'Všeobecné (prispievať môže každý)';

  @override
  String get announcementChannel => 'Oznamovací kanál';

  @override
  String get onlyAdminsCanPost => 'Prispievať môžu iba správcovia.';

  @override
  String get channelName => 'Názov kanála';

  @override
  String get readingBuddy => 'Čítanie Buddy';

  @override
  String get matchModeClosed => 'Režim zápasu zatvorený';

  @override
  String get matchModeDesc =>
      'Povoľte systém zhôd, aby ste sa mohli stretnúť s ľuďmi, ktorí čítajú rovnaké knihy ako vy.\n\nVaše fotografie a záujmy budú slúžiť ako vaša vizitka.';

  @override
  String get startMatching => 'Spustite priraďovanie';

  @override
  String get whoAreYouLookingFor => 'koho hladas?';

  @override
  String get everyone => 'Všetci';

  @override
  String get matchFound => '🔥 ZHODA SA NAŠLA!';

  @override
  String matchedWith(String name) {
    return 'Zhodli ste sa s $name!';
  }

  @override
  String get startChattingDesc => 'Môžete začať chatovať na obrazovke Správy.';

  @override
  String get keepSwiping => 'Pokračujte v posúvaní';

  @override
  String get writeMessageBtn => 'Napíšte správu';

  @override
  String get noOneLeft => 'Zatiaľ nezostali žiadne zápasy.';

  @override
  String noOneInCat(String category) {
    return 'V $category sa nikto nenašiel.';
  }

  @override
  String get resetHistoryRetry => 'Obnoviť históriu a skúsiť znova';

  @override
  String get sameBookReason => 'Čítanie tej istej knihy 📖';

  @override
  String get commonInterestsReason => 'Spoločné záujmy 🎭';

  @override
  String get discoverNewReason => 'Objavte niekoho nového 👋';

  @override
  String get myLibrary => 'MOJA KNIŽNICA';

  @override
  String get downloads => 'NA STIAHNUTIE';

  @override
  String get libraryEmpty =>
      'Knižnica je prázdna.\nPridajte príbehy zo služby Preskúmať!';

  @override
  String get downloadsEmpty =>
      'Žiadne sťahovanie.\nMôžete si stiahnuť z podrobností príbehu.';

  @override
  String get deletingAllNotifications => 'Odstraňujú sa všetky upozornenia...';

  @override
  String get noNotificationsToDelete => 'Žiadne upozornenia na odstránenie.';

  @override
  String notificationsDeletedSuccess(int count) {
    return 'Upozornenia $count boli odstránené.';
  }

  @override
  String deleteError(String error) {
    return 'Chyba pri odstraňovaní: $error';
  }

  @override
  String get notifications => 'Upozornenia';

  @override
  String get deleteAllConfirm => 'Odstrániť všetko';

  @override
  String get deleteAllWarning =>
      'Všetky upozornenia budú vymazané. si si istý?';

  @override
  String get profileInfoMissing =>
      'Chýbajú informácie o profile. Chyba registrácie upozornenia.';

  @override
  String get noNotifications => 'Zatiaľ žiadne upozornenia.';

  @override
  String get newChapterPrefix => 'Nová kapitola:';

  @override
  String get newInlineCommentTitle => 'Nový riadkový komentár 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name komentoval váš výber.';
  }

  @override
  String get deleteAccountWarning =>
      'Ak sa prihlásite do 30 dní, môžete svoj účet obnoviť.\nPo 30 dňoch budú všetky údaje NATRVALO VYMAZANÉ.';

  @override
  String get continueBtn => 'POKRAČOVAŤ';

  @override
  String get securityCheck => 'BEZPEČNOSTNÁ KONTROLA';

  @override
  String get enterPasswordConfirm => 'Pre potvrdenie zadajte heslo.';

  @override
  String get verificationRequest => 'ŽIADOSŤ O OVERENIE';

  @override
  String get verificationRequestDesc =>
      'Potvrdzujete, že váš účet je originálny a pozoruhodný?\n\nV správcovskom paneli sa vytvorí žiadosť.';

  @override
  String get submitApplication => 'ODOSLAŤ PRIHLÁŠKU';

  @override
  String get applicationSent => 'Prihláška bola úspešne odoslaná!';

  @override
  String get verifiedAccount => 'OVERENÝ ÚČET';

  @override
  String get applicationUnderReview => 'PRIHLÁŠKA PREBIEHA KONTROLU';

  @override
  String get requestVerification => 'POŽIADAJTE O OVERENIE';

  @override
  String get account => 'ÚČET';

  @override
  String get logout => 'ODHLÁSIŤ SA';

  @override
  String get codexStore => 'Codex Store 💎';

  @override
  String get webPaymentNotSupported => 'Webová platba nie je podporovaná';

  @override
  String get useMobileForCoins =>
      'Na nákup mincí alebo sledovanie reklám použite našu mobilnú aplikáciu.';

  @override
  String get paymentFailed => 'Platba zlyhala.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Úspech! $amount Mince vložené.';
  }

  @override
  String get freeCoin => 'Mince zadarmo';

  @override
  String get watchAdEarnCoin => 'Sledujte reklamu a zarobte 1 mincu!';

  @override
  String get watch => 'SLEDOVAŤ';

  @override
  String get googlePlayPackages => 'Balíky Google Play';

  @override
  String get appStorePackages => 'Balíky App Store';

  @override
  String get productNotFound => 'Produkt sa nenašiel.';

  @override
  String get storeConnectionFailed => 'Pripojenie obchodu zlyhalo.';

  @override
  String get leaderboard => 'Rebríček 🏆';

  @override
  String get metricWord => 'Slovo';

  @override
  String get metricRating => 'Hodnotenie';

  @override
  String get metricFollower => 'Nasledovateľ';

  @override
  String shareImageText(String url) {
    return 'Pozrite si to v aplikácii Codex: $url';
  }

  @override
  String get ended => 'UKONČENÉ';

  @override
  String get continueReadingBtn => 'Pokračovať v čítaní';

  @override
  String get newMatchGreeting => 'Je to zápas! Povedz ahoj 👋';

  @override
  String get ongoing => 'Prebieha';

  @override
  String get newStory => 'Nový príbeh';

  @override
  String get categorySelectLabel => 'Výber kategórie';

  @override
  String get youngAdult => 'Mladý dospelý';

  @override
  String get newAdult => 'Nový dospelý';

  @override
  String get adult => 'Dospelý';

  @override
  String get createStoryTitle => 'Vytvorte príbeh';

  @override
  String get createButton => 'Vytvorte';

  @override
  String get coverSelect => 'Vyberte položku Obal';

  @override
  String get pickCategory => 'Vyberte kategóriu';

  @override
  String get addCharacterLabel => 'Pridať znak';

  @override
  String get targetAudienceLabel => 'Cieľové publikum';

  @override
  String get descriptionIntroLabel => 'Úvod / Popis';

  @override
  String get aiIntroButton => 'Napíšte úvod s AI';

  @override
  String get introHint => 'Stručne predstavte svoj príbeh...';

  @override
  String get addTagLabel => 'Pridať značku';

  @override
  String get copyrightsLabel => 'Autorské práva';

  @override
  String get copyrightTypeLabel => 'Typ autorských práv';

  @override
  String get copyrightAcceptLabel => 'Prijímam autorské práva a pravidlá.';

  @override
  String get searchHint => 'Vyhľadať knihu, tému alebo značku...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Hľadať v $categoryName...';
  }

  @override
  String get works => 'funguje';

  @override
  String get woman => 'Žena';

  @override
  String get man => 'Muž';

  @override
  String get startChatting => 'Začnite chatovať';

  @override
  String get matchScreenTitle => 'Obrazovka zápasu';

  @override
  String get filter => 'Filter';

  @override
  String get noMatchesLeft => 'Nezostali žiadne zápasy';

  @override
  String noMatchesFilter(String gender) {
    return 'Žiadne zhody v $gender';
  }

  @override
  String get resetHistory => 'Obnoviť históriu';

  @override
  String get notSpecified => 'Nešpecifikované';

  @override
  String get catAction => 'Akcia';

  @override
  String get catSciFi => 'sci-fi';

  @override
  String get catDystopia => 'Dystopický';

  @override
  String get catFantasy => 'Fantázia';

  @override
  String get catTeen => 'Teen Fiction';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Thriller';

  @override
  String get catMystery => 'Tajomstvo';

  @override
  String get catHorror => 'Hrôza';

  @override
  String get catWerewolf => 'Vlkolak';

  @override
  String get catNonFiction => 'Literatúra faktu';

  @override
  String get catHumor => 'Humor';

  @override
  String get catParanormal => 'paranormálne';

  @override
  String get catRomance => 'Romantika';

  @override
  String get catSpiritual => 'Duchovný';

  @override
  String get catPoetry => 'Poézia';

  @override
  String get catHistorical => 'Historická fikcia';

  @override
  String get catVampire => 'Upír';

  @override
  String get catLiterary => 'Literárna fikcia';

  @override
  String get catFanfic => 'Fanfic';

  @override
  String get catDrama => 'dráma';

  @override
  String get catFuturistic => 'Futuristický';

  @override
  String get catClassics => 'Klasika';

  @override
  String get catBiography => 'Životopis';

  @override
  String get catPhilosophy => 'filozofia';

  @override
  String get catNovella => 'novela';

  @override
  String get cantStopReading => 'Nedá sa prestať čítať';

  @override
  String get home => 'Domov';

  @override
  String get explore => 'Preskúmajte';

  @override
  String get write => 'Napíšte';

  @override
  String get library => 'Knižnica';

  @override
  String get profile => 'Profil';

  @override
  String get writersOfTheWeek => 'Spisovatelia týždňa';

  @override
  String get downloaded => 'Stiahnuté';

  @override
  String get emptyLibrary =>
      'Knižnica je prázdna. Pridajte nové príbehy zo služby Preskúmať.';

  @override
  String get emptyDownloads => 'Zatiaľ nie sú stiahnuté žiadne príbehy.';

  @override
  String get sendTip => 'Odoslať tip';

  @override
  String get profileTitle => 'Profil';

  @override
  String get followers => 'sledovateľov';

  @override
  String get following => 'Sledovanie';

  @override
  String get readingLists => 'ZBIERKY';

  @override
  String get aboutMe => 'O mne';

  @override
  String get joined => 'Pripojené';

  @override
  String get logOut => 'ODHLÁSIŤ SA';

  @override
  String get deleteAccount => 'Odstrániť účet';

  @override
  String get noWorksYet => 'Zatiaľ nie sú zdieľané žiadne diela.';

  @override
  String get noReadingLists =>
      'Zatiaľ neboli vytvorené žiadne zoznamy na čítanie.';

  @override
  String get editProfileTitle => 'Upraviť profil';

  @override
  String get changeProfilePhoto => 'Zmeniť profilovú fotku';

  @override
  String get changeCoverPhoto => 'Zmeniť titulnú fotografiu';

  @override
  String get enterUsername => 'Zadajte používateľské meno';

  @override
  String get bioHint => 'Stručne sa opíš...';

  @override
  String get websiteHint => 'Odkaz na web alebo sociálne médiá';

  @override
  String get locationHint => 'Mesto, Krajina';

  @override
  String get saveChanges => 'Uložiť zmeny';

  @override
  String get profileUpdated => 'Profil bol úspešne aktualizovaný!';

  @override
  String get uploadingImage => 'Nahráva sa obrázok...';

  @override
  String get imageUploadError => 'Chyba pri nahrávaní obrázka.';

  @override
  String get enterValidUrl => 'Zadajte platnú webovú adresu.';

  @override
  String get createdBoards => 'Vytvorené nástenky';

  @override
  String get earnedBadges => 'Získané odznaky';

  @override
  String get totalPoints => 'Celkový počet bodov';

  @override
  String get userBio => 'Životopis používateľa';

  @override
  String get noBadgesYet => 'Zatiaľ ste nezískali žiadne odznaky.';

  @override
  String get supportButton => 'Podpora';

  @override
  String get sendGift => 'Pošlite darček';

  @override
  String get gift => 'Darček';

  @override
  String get supportConfirmTitle => 'Podpora spisovateľa';

  @override
  String get supportConfirmMsg =>
      'Chceli by ste poslať mince na podporu tohto príbehu?';

  @override
  String get giftSentThanks => 'Ďakujeme za vašu podporu! 🎁';

  @override
  String get onlineStatus => 'Online';

  @override
  String get offlineStatus => 'Offline';

  @override
  String get typingStatus => 'Píšem...';

  @override
  String lastSeen(String time) {
    return 'Naposledy zobrazené: $time';
  }

  @override
  String get typeSomething => 'Napíšte niečo...';

  @override
  String get deleteChatTitle => 'Odstrániť chat';

  @override
  String get deleteChatConfirm =>
      'Tento čet bude natrvalo odstránený. si si istý?';

  @override
  String get blockUserTitle => 'Blokovať používateľa';

  @override
  String get blockUserConfirm => 'Naozaj chcete zablokovať tohto používateľa?';

  @override
  String get muteNotifications => 'Stlmiť upozornenia';

  @override
  String get unmuteNotifications => 'Zapnúť upozornenia';

  @override
  String get yesterday => 'včera';

  @override
  String get audioMessage => 'Zvuková správa';

  @override
  String get videoMessage => 'video';

  @override
  String get fileMessage => 'Súbor';

  @override
  String get markAllRead => 'Označiť všetko ako prečítané';

  @override
  String get clearAll => 'Vymazať všetko';

  @override
  String get notificationSettings => 'Nastavenia upozornení';

  @override
  String newFollowerNotif(String name) {
    return '$name vás začal sledovať.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name sa páči váš príbeh: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name komentoval váš príbeh.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Nová kapitola';
  }

  @override
  String get systemMessage => 'Systémová správa';

  @override
  String get earlier => 'Skôr';

  @override
  String get newNotif => 'Nové';

  @override
  String get monthlyRank => 'Mesačné poradie';

  @override
  String get allTimeRank => 'Všetky časy';

  @override
  String get topWriters => 'Najlepší spisovatelia';

  @override
  String get topReaders => 'Najlepší čitatelia';

  @override
  String get rankColumn => 'Poradie';

  @override
  String get scoreColumn => 'skóre';

  @override
  String get userColumn => 'Používateľ';

  @override
  String get retention => 'Udržanie';

  @override
  String get audience => 'publikum';

  @override
  String get avgReadingTime => 'Priem. Čas čítania';

  @override
  String get readerRetention => 'Udržanie čitateľa';

  @override
  String get ageGroups => 'Vekové skupiny';

  @override
  String get dailyReadsTitle => 'Denné čítanie (posledných 14 dní)';

  @override
  String get noDailyData => 'Zatiaľ žiadne denné údaje.';

  @override
  String get dailyDataDesc =>
      'Pri spustení čítania tu uvidíte graf založený na dátume.';

  @override
  String get noReadingData => 'Zatiaľ žiadne údaje o čítaní.';

  @override
  String get readingDataDesc =>
      'Keď čitatelia čítajú kapitoly, zobrazí sa graf.';

  @override
  String get realReadingStats => 'Skutočné štatistiky čítania podľa kapitol';

  @override
  String get noAudienceData => 'Nedostatok údajov o publiku.';

  @override
  String get audienceDataDesc =>
      'Údaje sa budú zobrazovať s rastúcim publikom.';

  @override
  String get writerSubscription => 'Spisovateľské predplatné';

  @override
  String get subscribe => 'PRIHLÁSIŤ SA';

  @override
  String get subscribed => 'Prihlásené na odber';

  @override
  String subscriptionInfo(int amount) {
    return 'Predplatné: $amount mince / mesiac';
  }

  @override
  String get subscribeConfirm => 'Chcete sa prihlásiť na odber?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Podporte autora $name mesačným predplatením.\n\nCena: $name mince';
  }

  @override
  String get insufficientCoinsSub => 'Nedostatočný zostatok. Ísť do obchodu?';

  @override
  String get subscriptionSuccess => 'Prihlásenie na odber bolo úspešné!';

  @override
  String get subscriptionRevenue => 'Využívanie výhod výnosov';

  @override
  String get shareQuote => 'Zdieľať cenovú ponuku';

  @override
  String get shareAsImage => 'Zdieľať ako obrázok';

  @override
  String get shareOnInstagram => 'zdieľať';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Citát z $storyTitle...';
  }

  @override
  String get codexOriginal => 'KÓDEX ORIGINÁL';

  @override
  String get subscriptionApply => 'Aplikácia autora predplatiteľa';

  @override
  String get subscriptionActive => 'Predplatné je aktívne';

  @override
  String get subscriptionPending => 'Žiadosť o predplatné čaká na spracovanie';

  @override
  String get subscriptionDialogTitle => 'PRIHLÁŠKA NA PREDPLATNÉ';

  @override
  String get subscriptionRequirementMsg =>
      'Ak chcete zarábať a otvárať odbery, musíte spĺňať:';

  @override
  String get subscriptionRequirement1 => 'Vydajte aspoň 1 knihu';

  @override
  String get subscriptionRequirement2 => 'Celkovo 10 000 prečítaní';

  @override
  String get verificationRequirement3 => '1 000 sledovateľov';

  @override
  String get verificationRequirementMsg =>
      'Na získanie overeného odznaku (modré začiarknutie) musíte spĺňať:';

  @override
  String get verificationApply => 'Aplikácia na overenie účtu';

  @override
  String get verificationPending => 'Čaká sa na overenie žiadosti';

  @override
  String get verificationActive => 'Overený účet';

  @override
  String get sendApplication => 'ODOSLAŤ PRIHLÁŠKU';

  @override
  String get cleanupFeatured => 'VYČISTENIE NEPLATNÝCH ZÁZNAMOV';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Vyčistené neplatné položky $count.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Prihláste sa na odber $name!';
  }

  @override
  String get subscribeBenefit =>
      'Získajte prístup k exkluzívnemu obsahu a podporte svojho autora.';

  @override
  String get startSubscription => 'ZAČAŤ ODBER';

  @override
  String get searchPlaceholder => 'Vyhľadať knihu alebo autora...';

  @override
  String get noResultsFound => 'Nenašli sa žiadne výsledky';

  @override
  String get offlineSyncError => 'Offline synchronizácia údajov zlyhala.';

  @override
  String get minWithdrawLimit => 'Minimálny limit výberu';

  @override
  String get minWithdrawLimitShort => 'Min. Odstúpiť';

  @override
  String get insufficientLimit => 'Nedostatočný limit';

  @override
  String get giftAndSales => 'Darčeky a predaj kapitol';

  @override
  String get subscriptionEarnings => 'Príjmy z predplatného';

  @override
  String get grossEarnings => 'Hrubý zárobok:';

  @override
  String get deductionRate => 'Sadzba odpočtu:';

  @override
  String get netEarnings => 'Čistý zisk:';

  @override
  String get subscriptionIncome => 'Príjem z predplatného';

  @override
  String get chapterSaleIncome => 'Kapitola Príjmy z predaja';

  @override
  String get unknownReader => 'Neznámy čitateľ';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / ID peňaženky';

  @override
  String get sponsoredAd => 'Sponzorovaná reklama';

  @override
  String get adDescription => 'Odstráňte reklamy získaním Premium!';

  @override
  String get lookNow => 'Skontrolujte teraz';

  @override
  String crossedPathMsg(String roadName) {
    return 'Skrížili ste cestu na $roadName';
  }

  @override
  String get reportUser => 'Nahlásiť používateľa';

  @override
  String get reportReasonDesc => 'Uveďte svoj dôvod:';

  @override
  String get reason => 'dôvod...';

  @override
  String get userUnblocked => 'Používateľ bol odblokovaný.';

  @override
  String get youBlockedThisUser =>
      'Tohto používateľa ste zablokovali. Nie je možné odoslať správu.';

  @override
  String get editMessage => 'Upraviť';

  @override
  String get deleteMessage => 'Odstrániť správu';

  @override
  String get replyMessage => 'Odpovedzte';

  @override
  String get messageDeleted => 'Táto správa bola odstránená';

  @override
  String get messageEdited => '(upravené)';

  @override
  String get you => 'vy';

  @override
  String get privacyPolicyTitle => 'Zásady ochrany osobných údajov';

  @override
  String get termsOfUseTitle => 'Podmienky používania';

  @override
  String get privacyPolicyContent =>
      'ZÁSADY SÚKROMIA A OCHRANA ÚDAJOV\nPosledná aktualizácia: 27. decembra 2025\n\n1. ÚVOD\nCodex (\"Aplikácia\", \"My\") sa zaväzuje chrániť súkromie našich používateľov (\"Používateľ\", \"Vy\"). Tieto zásady ochrany osobných údajov podrobne vysvetľujú, ako sa zhromažďujú, spracúvajú, ukladajú a zdieľajú vaše osobné údaje, keď používate našu mobilnú aplikáciu.\n\n2. ZHRANÉ ÚDAJE\nNa poskytovanie a zlepšovanie našich služieb zhromažďujeme nasledujúce typy údajov:\n\nA. Informácie, ktoré poskytnete:\n• Informácie o účte: E-mailová adresa, používateľské meno, heslo (zašifrované) a profilová fotografia poskytnuté počas registrácie.\n• Používateľský obsah (UGC): Napísané príbehy, knihy, obsah kapitol, komentáre, vložené komentáre a vytvorené zoznamy na čítanie.\n• Komunikácia: Korešpondencia s naším tímom podpory.\n\nB. Automaticky zhromažďované informácie:\n• Informácie o zariadení: Model zariadenia, verzia operačného systému, jedinečné identifikátory zariadenia (ID zariadenia), adresa IP.\n• Údaje o používaní: Trvanie čítania, zobrazené stránky, kliknutia, interakcie a história navigácie v aplikácii.\n• Údaje o polohe: Všeobecné údaje o polohe (úroveň krajiny/mesta) možno použiť na analýzu (žiadne presné sledovanie GPS).\n\n3. ÚČEL POUŽITIA ÚDAJOV\nZhromaždené údaje používame na nasledujúce účely:\n• Poskytovanie služieb: Poskytovanie základných funkcií (čítanie/písanie príbehov).\n• Personalizácia: Odporúčanie kníh vhodných pre vaše záujmy a zobrazovanie relevantných reklám.\n• Zabezpečenie: Ak chcete zabrániť podvodom, blokujte obsah nevyžiadanej pošty a zabezpečte prístup k účtu.\n• Analytika: Meranie výkonu aplikácie a oprava chýb.\n• Právne povinnosti: Reagovať na právne požiadavky.\n\n4. SLUŽBY TRETÍCH STRÁN A ZDIEĽANIE\nVaše údaje môžu byť zdieľané s nasledujúcimi dôveryhodnými poskytovateľmi služieb tretích strán na prevádzku aplikácií:\n\n• Google Firebase:\n  - Autentifikácia: Pre bezpečné overenie identity.\n  - Firestore & Storage: Na ukladanie údajov a obrázkov v cloude.\n  - Analytika: Na anonymnú analýzu štatistík používania.\n  - Crashlytics: Na preskúmanie správ o zlyhaní aplikácie.\n\n• Google AdMob:\n  - Používa identifikátory zariadenia (ID reklamy) na zobrazovanie prispôsobených reklám v aplikácii.\n\n5. BEZPEČNOSŤ ÚDAJOV\nVaše údaje sú chránené štandardnými bezpečnostnými protokolmi (šifrovanie SSL/TLS) a uložené na zabezpečených serveroch Firebase. Žiadny prenos cez internet však nemôže byť zaručený na 100 %.\n\n6. SÚKROMIE DETÍ\nNaša aplikácia nie je určená pre deti do 13 rokov. Ak zistíme, že sme vedome zhromaždili osobné údaje od dieťaťa mladšieho ako 13 rokov, okamžite ich vymažeme.\n\n7. VYMAZANIE ÚDAJOV (VYMAZANIE ÚČTU)\nPoužívatelia môžu svoj účet a všetky osobné údaje kedykoľvek natrvalo odstrániť pomocou možnosti „Odstrániť účet“ v Nastaveniach. Proces vymazania je nevratný a všetok obsah (príbehy, komentáre) je odstránený z databázy alebo anonymizovaný.\n\n8. KONTAKTUJTE NÁS\nAk máte otázky týkajúce sa týchto zásad, kontaktujte nás:\nE-mail: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'PODMIENKY POUŽITIA (EULA)\nPosledná aktualizácia: 27. decembra 2025\n\n1. STRANY A PRIJATIE\nTieto Podmienky používania sú záväznou zmluvou medzi kýmkoľvek, kto si stiahne a používa aplikáciu Codex („Používateľ“) a Codex („Spoločnosť“). Používaním aplikácie súhlasíte s týmito podmienkami.\n\n2. ZABEZPEČENIE ÚČTU\n• Používatelia sú osobne zodpovední za bezpečnosť svojich účtov.\n• Zdieľanie hesla je prísne zakázané.\n• Vytváranie účtov v mene iných alebo odcudzenie identity nie je povolené.\n\n3. POLITIKA OBSAHU A SPRÁVANIE POUŽÍVATEĽOV (UGC)\nKódex umožňuje používateľom vytvárať obsah. Nasledujúce činnosti sú PRÍSNE ZAKÁZANÉ a budú mať za následok trvalé zrušenie účtu (ban):\n\nA. Zakázaný obsah:\n• Nenávistné prejavy: Diskriminácia a urážanie na základe rasy, náboženstva, pohlavia, sexuálnej orientácie alebo etnického pôvodu.\n• Násilie a šikanovanie: vyhrážky, obťažovanie, nabádanie k samovražde alebo texty obsahujúce extrémne násilie.\n• Pornografia: Explicitné sexuálne materiály a akýkoľvek obsah zahŕňajúci zneužívanie detí.\n• Nelegálne aktivity: obchodovanie s drogami, predaj zbraní alebo podnecovanie k trestnej činnosti.\n\nB. Spam a manipulácia:\n• Opakované komentáre, falošné počty prečítaní alebo manipulácia so systémom.\n\n4. DUŠEVNÉ VLASTNÍCTVO A AUTORSKÉ PRÁVA\n• Autorské práva: Autorské práva na príbehy a knihy napísané v Kódexe 100% PATRÍ VÁM. Codex si nenárokuje žiadne vlastníctvo vašej práce.\n• Udelenie licencie: Nahraním obsahu do aplikácie udeľujete Codexu celosvetovú bezplatnú licenciu na zobrazovanie, publikovanie, propagáciu a ukladanie tohto obsahu v rámci aplikácie.\n• Porušenie autorských práv: Kopírovanie diela inej osoby bez povolenia (plagiátorstvo) je zakázané. Obsah porušujúci autorské práva bude odstránený a účty recidivistov budú zatvorené.\n\n5. PREDPLATNÉ A VIRTUÁLNE PRODUKTY (MINCE)\n• Systém mincí: „Coiny“ zakúpené v aplikácii sú virtuálne produkty a nie skutočná mena.\n• Zásady vrátenia peňazí: Vzhľadom na povahu digitálneho tovaru sú nákupy mincí nevratné.\n• Model zárobkov: Autori môžu požiadať o výplaty získané prostredníctvom systému predplatného v rámci pravidiel a limitov stanovených Kódexom.\n\n6. ZRIEKNUTIE SA ZODPOVEDNOSTI\nAplikácia sa poskytuje „TAK, AKO JE“. Codex nezaručuje neprerušovanú alebo bezchybnú prevádzku ani ochranu údajov pred všetkými stratami. Codex nezodpovedá za obsah zdieľaný používateľmi.\n\n7. ZMENY\nCodex si vyhradzuje právo tieto podmienky kedykoľvek aktualizovať. Zásadné zmeny budú oznámené v rámci aplikácie.';

  @override
  String get genreTraveler => 'Žáner Cestovateľ';

  @override
  String get marathonRunner => 'Maratónsky bežec';

  @override
  String get speedReader => 'Rýchla čítačka';

  @override
  String get libraryWorm => 'Library Worm';

  @override
  String get loyalReader => 'Verný čitateľ';

  @override
  String get consistencyKing => 'Konzistentný kráľ';

  @override
  String get bestSeller => 'Najpredávanejší';

  @override
  String get lordOfWords => 'Pán slov';

  @override
  String get firstStep => 'Prvý krok';

  @override
  String get sharer => 'Zdieľač';

  @override
  String get patron => 'Patrón';

  @override
  String get founder => 'Zakladajúci člen';

  @override
  String get level => 'úroveň';

  @override
  String get locked => 'ZAMKNUTÉ';

  @override
  String get writersOfTheDay => 'Spisovatelia dňa';

  @override
  String get noCommentsYet => 'Zatiaľ žiadne komentáre.';

  @override
  String get storyWorld => 'Svet príbehu';

  @override
  String get exploreStoryWorld => 'Preskúmajte svet príbehov';

  @override
  String get worldAndGlossary => 'Svet a glosár';

  @override
  String get timeline => 'Časová os';

  @override
  String get addCharacter => 'Pridať znak';

  @override
  String get editCharacter => 'Upraviť postavu';

  @override
  String get charNameLabel => 'Meno';

  @override
  String get charRoleLabel => 'Úloha (napr.: hlavný hrdina)';

  @override
  String get charDescLabel => 'Vlastnosti/Osobnosť';

  @override
  String get noCharactersYet => 'Zatiaľ neboli pridané žiadne postavy.';

  @override
  String get unnamed => 'Nemenovaný';

  @override
  String get newEntry => 'Nový záznam';

  @override
  String get termNameLabel => 'Názov termínu';

  @override
  String get descriptionLabel => 'Popis';

  @override
  String get typeLocation => 'Poloha';

  @override
  String get typeTerm => 'Termín';

  @override
  String get typeLocationLabel => 'Poloha';

  @override
  String get typeTermLabel => 'Termín';

  @override
  String get typeItem => 'Položka';

  @override
  String get typeMagic => 'Mágia';

  @override
  String get noDescription => 'Bez popisu.';

  @override
  String get addEvent => 'Pridať udalosť';

  @override
  String get eventHint => 'Tip na udalosť';

  @override
  String get addToPlaylist => 'Pridať do zoznamu';

  @override
  String get createPlaylist => 'Vytvoriť nový zoznam';

  @override
  String get playlistNameHint =>
      'Názov zoznamu (napr.: Najlepšie hororové príbehy)';

  @override
  String get noPlaylists => 'Nemáte žiadne zoznamy.';

  @override
  String get noPublicPlaylists =>
      'Žiadne verejné zoznamy pre tohto používateľa.';

  @override
  String get addedToPlaylist => 'Pridané do zoznamu';

  @override
  String get removedFromPlaylist => 'Odstránené zo zoznamu';

  @override
  String get deletePlaylistQuestion => 'Naozaj chcete odstrániť tento zoznam?';

  @override
  String get discussionTitle => 'Diskusie';

  @override
  String get discussionPlaceholder => 'Podeľte sa o svoje myšlienky...';

  @override
  String get globalFeed => 'globálne';

  @override
  String get followingFeed => 'Sledovanie';

  @override
  String get repost => 'Repost';

  @override
  String get reply => 'Odpovedzte';

  @override
  String get loadMore => 'Načítať viac';

  @override
  String characterLimit(int count) {
    return 'Zostávajúce: $count';
  }

  @override
  String get reposted => 'Znova uverejnené';

  @override
  String get discussionDetailTitle => 'Detail diskusie';

  @override
  String get discussionDeleted => 'Táto diskusia je vymazaná.';

  @override
  String get commentsTitle => 'Komentáre';

  @override
  String get noComments => 'Zatiaľ žiadne komentáre.';

  @override
  String get writeComment => 'Napíšte komentár...';

  @override
  String replyingTo(String userName) {
    return 'Odpovedanie na $userName';
  }

  @override
  String get hintReply => 'Napíšte odpoveď...';

  @override
  String get hintComment => 'Napíšte komentár...';

  @override
  String get selectStory => 'Vyberte položku Príbeh';

  @override
  String get searchBook => 'Vyhľadať knihu...';

  @override
  String get noResults => 'Žiadne výsledky.';

  @override
  String get anonymous => 'Anonymný';

  @override
  String get emptyFollowing => 'Nasledujúci informačný kanál je prázdny.';

  @override
  String get quoteShared => 'Citát zdieľaný!';

  @override
  String get quote => 'Citovať';

  @override
  String get quoteSubtitle => 'Zdieľajte s komentárom';

  @override
  String get reportReason => 'Dôvod nahlásiť...';

  @override
  String get writeSomething => 'Napíš niečo...';

  @override
  String get authorLabel => 'Autor';

  @override
  String get readButton => 'PREČÍTAJTE SI';

  @override
  String shareText(String content) {
    return '$content \n\nZdieľané v aplikácii Codex.';
  }

  @override
  String get timeJustNow => 'Práve teraz';

  @override
  String timeMinutes(int count) {
    return 'pred $count minútami';
  }

  @override
  String timeHours(int count) {
    return 'pred $count hodinami';
  }

  @override
  String timeDays(int count) {
    return 'Pred $count dňami';
  }

  @override
  String get popularSearches => 'Populárne vyhľadávania';

  @override
  String get discussionsTab => 'Diskusie';

  @override
  String get booksTab => 'knihy';

  @override
  String get noDiscussionFound => 'Nenašla sa žiadna zodpovedajúca diskusia.';

  @override
  String get incomeSection => 'príjem';

  @override
  String get blockUser => 'Blokovaní používatelia';

  @override
  String get noBlockedUsers => 'Žiadni blokovaní používatelia.';

  @override
  String get unblockSuccess => 'Používateľ bol odblokovaný.';

  @override
  String get userBlocked => 'Používateľ je zablokovaný';

  @override
  String get reportSent => 'Hlásenie bolo odoslané.';

  @override
  String get userBlockedDescription =>
      'Tento profil nemôžete zobraziť, pretože ste tohto používateľa zablokovali.';

  @override
  String get unblockUserCapital => 'ODBLOKOVAŤ';

  @override
  String get addToList => 'Pridať do zoznamu';

  @override
  String get createNewList => 'Vytvoriť nový zoznam';

  @override
  String get listNameHint => 'Názov zoznamu (napr.: Smutné príbehy)';

  @override
  String get noListsYet => 'Zatiaľ nemáte žiadne zoznamy.';

  @override
  String get untitledList => 'Zoznam bez názvu';

  @override
  String get seeAll => 'Zobraziť všetko';

  @override
  String get noTrendingTags => 'Zatiaľ žiadne populárne značky';

  @override
  String get quickSearch => 'Rýchle vyhľadávanie';

  @override
  String get trendingTitle => 'Trendy pre vás';

  @override
  String get confirmPassword => 'Potvrďte nové heslo';

  @override
  String get passwordsDoNotMatch => 'Heslá sa nezhodujú.';

  @override
  String get usernameAlreadyExists =>
      'Používateľské meno je už obsadené, skúste iné.';

  @override
  String get googleAccountRestored => 'Starý účet bol úspešne obnovený.';

  @override
  String get ageRequiredForGoogle =>
      'Ak chcete pokračovať, vyberte dátum narodenia.';

  @override
  String get emailAlreadyInUse => 'E-mail sa už používa.';

  @override
  String get weakPassword => 'Heslo je príliš slabé.';

  @override
  String get passwordWrong => 'Nesprávne heslo';

  @override
  String get logoutConfirmation => 'Naozaj sa chcete odhlásiť?';

  @override
  String get pioneerBadge => 'Pioneer';

  @override
  String get pioneerBadgeDesc => 'Prvý člen Kódexu';

  @override
  String registrationRank(int rank) {
    return 'Registračné poradie: $rank';
  }

  @override
  String get verifiedBadge => 'Overené';

  @override
  String get verifiedBadgeDesc => 'Overený spisovateľ';

  @override
  String get wordHunterDesc => 'Našlo sa 10 000 slov';

  @override
  String get chapterBeastDesc => 'Prečítajte si 50 kapitol';

  @override
  String get genreTravelerDesc => 'Čítajte v 5 rôznych žánroch';

  @override
  String get marathonRunnerDesc => 'Čítajte 3 hodiny bez prestávky';

  @override
  String get speedReaderDesc => 'Knihu som dokončil za jeden deň';

  @override
  String get libraryWormDesc => 'Do knižnice pribudlo 20 kníh';

  @override
  String get loyalReaderDesc => 'Prihlásený 7 dní v rade';

  @override
  String get consistencyKingDesc => 'Písal každý deň po dobu jedného mesiaca';

  @override
  String get bestSellerDesc => 'Oslovila 1000 čitateľov';

  @override
  String get lordOfWordsDesc => 'Napísal viac ako 100 000 slov';

  @override
  String get firstStepDesc => 'Publikovaný prvý príbeh';

  @override
  String get sharerDesc => 'Zdieľal 10 príbehov s priateľmi';

  @override
  String get patronDesc => 'Podporili autora mincami';

  @override
  String get founderDesc => 'Jeden z prvých 100 členov';

  @override
  String get like => 'Ako';

  @override
  String get nope => 'nie';

  @override
  String get superLike => 'Super Like';

  @override
  String get swipeLimitReached => 'Dosiahli ste denný limit potiahnutia!';

  @override
  String get hour => 'hodina';

  @override
  String get minute => 'min';

  @override
  String get second => 'sek';

  @override
  String get charImageLabel => 'Obrázok postavy';

  @override
  String get editEntry => 'Upraviť záznam';

  @override
  String get type => 'Typ';

  @override
  String get noEntriesYet => 'Zatiaľ žiadne záznamy.';

  @override
  String get editEvent => 'Upraviť udalosť';

  @override
  String get noEventsYet => 'Zatiaľ žiadne udalosti.';

  @override
  String get search => 'Hľadať';

  @override
  String get matureContentInfo =>
      'Obsahuje tento príbeh obsah pre dospelých (násilie, slang alebo sexualita)?';

  @override
  String get freeChaptersCount => 'Počet voľných kapitol';

  @override
  String get storyTitleHint => 'Dajte svojmu príbehu názov...';

  @override
  String get freeChaptersCountLabel => 'Počet voľných kapitol';

  @override
  String get storySummaryHint => 'Napíšte krátke zhrnutie pre čitateľov.';

  @override
  String get trending => 'Trendy';

  @override
  String get newLabel => 'NOVINKA';

  @override
  String get mostPopularWork => 'Najobľúbenejšie dielo';

  @override
  String get joinedAt => 'Pripojil sa v';

  @override
  String get socialMedia => 'sociálne médiá';

  @override
  String get months => 'mesiacov';

  @override
  String get paymentMethodInfo => 'Informácie o spôsobe platby';

  @override
  String get paymentMethodHint => 'Vyberte alebo pridajte spôsob platby';

  @override
  String get systemDeduction => 'Systémový odpočet';

  @override
  String get popularFeed => 'Populárny kanál';

  @override
  String get discussionSearchHint => 'Vyhľadať knihu, tému alebo značku...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zobraziť $count odpovedí',
      one: 'Zobraziť 1 odpoveď',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Príbehy',
      one: '1 Príbeh',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Pozrite si zoznam \'$name\'! Obsahuje $name príbehov.';
  }

  @override
  String get sharePost => 'zdieľať';

  @override
  String get noDiscussions => 'Ticho tu. Prelomte ticho!';

  @override
  String get social => 'Sociálne';

  @override
  String get system => 'Systém';

  @override
  String get notificationsTitle => 'Upozornenia';

  @override
  String get unblockUser => 'Odblokovať';

  @override
  String get charactersLabel => 'Postavy';

  @override
  String get today => 'Dnes';

  @override
  String get startDiscussion => 'Začať diskusiu';

  @override
  String get reportPost => 'Správa';

  @override
  String get legalSection => 'Právne';

  @override
  String get noTrending => 'Zatiaľ žiadne trendy';

  @override
  String get amount => 'Suma';

  @override
  String get invalidFeaturedCleared =>
      'Neplatné odporúčané položky boli vyčistené.';

  @override
  String get blockConfirmation => 'Naozaj chcete zablokovať tohto používateľa?';

  @override
  String get recommendationsForYou => 'Odporúčania pre vás';

  @override
  String get noRecommendations => 'Zatiaľ žiadne odporúčania.';

  @override
  String get noStoriesFound => 'Nenašli sa žiadne príbehy.';

  @override
  String get users => 'Používatelia';

  @override
  String get searchForUsers => 'Ak chcete hľadať používateľov, zadajte...';

  @override
  String get noUsersFound => 'Nenašli sa žiadni používatelia.';

  @override
  String get requests => 'Žiadosti';

  @override
  String get matches => 'Zápasy';

  @override
  String get noMatchesYet => 'Zatiaľ žiadne zápasy.';

  @override
  String get selected => 'Vybrané';

  @override
  String get mostLikedChapter => 'Najobľúbenejšia kapitola';

  @override
  String get cantMessage => 'Nie je možné odoslať správu';

  @override
  String get copy => 'Kopírovať';

  @override
  String get addSection => 'Pridať sekciu';

  @override
  String get popularTags => 'Populárne značky';

  @override
  String get writerStats => 'Štatistiky spisovateľa';

  @override
  String get mustLogin => 'Musíte sa prihlásiť';

  @override
  String get readyToExploreWorld => 'Ste pripravení objavovať nové svety?';

  @override
  String get viewWorld => 'Zobraziť svet';

  @override
  String get resume => 'Obnoviť';

  @override
  String get finish => 'Dokončiť';

  @override
  String get tags => 'Tagy';

  @override
  String get adultContentWarning => 'Upozornenie na obsah pre dospelých (18+)';

  @override
  String get freeChapters => 'Voľné kapitoly';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Používateľ';

  @override
  String get photoSent => '📸Fotka odoslaná';

  @override
  String get photoMessage2 => '📸 Fotografia';

  @override
  String get contentLoadError => 'Chyba pri načítavaní obsahu.';

  @override
  String get paymentError => 'Chyba platby';

  @override
  String get errorGeneric => 'Chyba';

  @override
  String get storyLanguage => 'Jazyk príbehu';

  @override
  String get contentLanguagePref => 'Predvoľba jazyka obsahu';

  @override
  String get contentLangDesc =>
      'Aký jazykový obsah by ste chceli vidieť na stránke Preskúmať?';

  @override
  String get contentSection => 'OBSAH';

  @override
  String get chinese => 'čínsky';

  @override
  String get hindi => 'hindčina';

  @override
  String get portuguese => 'portugalčina';

  @override
  String get japanese => 'japončina';

  @override
  String get arabic => 'arabčina';

  @override
  String get korean => 'kórejský';

  @override
  String get sendFeedback => 'Odoslať spätnú väzbu';

  @override
  String get feedbackPlaceholder => 'Napíšte chybu, návrh alebo sťažnosť...';

  @override
  String get feedbackSent => 'Správa odoslaná!';

  @override
  String get noFeedback => 'Zatiaľ žiadne správy.';

  @override
  String get writeReply => 'Napíšte svoju odpoveď...';

  @override
  String get replySent => 'Odpoveď bola odoslaná!';

  @override
  String get systemAndFeedback => 'Systém';

  @override
  String get signature => 'Podpis';

  @override
  String get codexTeam => 'Tím CODEX';

  @override
  String get feedbackTitle => 'Spätná väzba';

  @override
  String get feedbackSubtitle => 'Radi by sme od vás počuli!';

  @override
  String get feedbackHint => 'Napíšte sem svoj názor...';

  @override
  String get feedbackError =>
      'Spätnú väzbu nebolo možné odoslať. Skúste to znova neskôr.';

  @override
  String get feedbackTypeLabel => 'Typ spätnej väzby';

  @override
  String get bugReport => 'Hlásenie o chybe';

  @override
  String get featureRequest => 'Žiadosť o funkciu';

  @override
  String get generalFeedback => 'Všeobecná spätná väzba';

  @override
  String get selectFeedbackType => 'Vyberte typ spätnej väzby';

  @override
  String get feedbackTypeRequired => 'Vyžaduje sa typ spätnej väzby.';

  @override
  String get yourMessage => 'Vaša správa';

  @override
  String get adminReply => 'Odpoveď správcu';

  @override
  String get waitingForReply => 'Čaká sa na odpoveď...';

  @override
  String get updateAvailableTitle => 'K dispozícii nová aktualizácia!';

  @override
  String get updateAvailableDesc =>
      'Stiahnite si aktualizáciu pre lepší zážitok a nové funkcie.';

  @override
  String get updateRequiredDesc =>
      'Ak chcete pokračovať v používaní aplikácie, musíte nainštalovať túto aktualizáciu.';

  @override
  String get updateNowButton => 'Aktualizovať teraz';

  @override
  String get updateLaterButton => 'Neskôr';

  @override
  String get updateRequiredWarning => 'Táto aktualizácia je povinná';

  @override
  String get tutorialHomeWalletTitle => 'Peňaženka a obchod';

  @override
  String get tutorialHomeWalletDesc =>
      'Pozrite si svoj zostatok Codex Coin a kúpte si nové mince v obchode.';

  @override
  String get tutorialHomeNotificationsTitle => 'Upozornenia';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Získajte okamžité upozornenia o svojich príbehoch a nových sledovateľoch.';

  @override
  String get tutorialHomeChatTitle => 'Správy';

  @override
  String get tutorialHomeChatDesc =>
      'Správa s ostatnými spisovateľmi a čitateľmi.';

  @override
  String get tutorialHomeForumTitle => 'Fórum a diskusia';

  @override
  String get tutorialHomeForumDesc =>
      'Použite tu na interakciu s komunitou a diskusiu o témach.';

  @override
  String get tutorialHomeWriteTitle => 'Napíšte príbeh';

  @override
  String get tutorialHomeWriteDesc =>
      'Kliknutím na toto tlačidlo vytvoríte svoj vlastný príbeh a oznámite ho svetu.';

  @override
  String get tutorialHomeProfileTitle => 'Môj profil';

  @override
  String get tutorialHomeProfileDesc =>
      'Prejdite sem a spravujte svoje príbehy a nastavenia profilu.';

  @override
  String get tutorialHomeMatchTitle => 'Zápas spisovateľa';

  @override
  String get tutorialHomeMatchDesc =>
      'Pomocou tohto tlačidla môžete objavovať a spájať nových autorov! Skúsme.';

  @override
  String get tutorialChatNewMsgTitle => 'Nová správa';

  @override
  String get tutorialChatNewMsgDesc => 'Tu môžete začať nový čet.';

  @override
  String get tutorialChatSearchTitle => 'Hľadať';

  @override
  String get tutorialChatSearchDesc =>
      'Vyhľadávajte vo svojich existujúcich četoch.';

  @override
  String get tutorialProfileEditTitle => 'Upraviť profil';

  @override
  String get tutorialProfileEditDesc =>
      'Tu aktualizujte svoj životopis, používateľské meno a profilové fotografie.';

  @override
  String get tutorialProfileSettingsTitle => 'Nastavenia';

  @override
  String get tutorialProfileSettingsDesc =>
      'Tu môžete spravovať predvoľby aplikácií, nastavenia ochrany osobných údajov a motív.';

  @override
  String get tutorialSearchTitle => 'Komplexné vyhľadávanie';

  @override
  String get tutorialSearchDesc =>
      'Vyhľadávajte podľa názvu príbehu, autora alebo kľúčových slov.';

  @override
  String get tutorialSearchCategoriesTitle => 'kategórie';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Filtrujte príbehy výberom žánrov, ktoré vás zaujímajú.';

  @override
  String get tutorialDiscussionTitle => 'Diskusné témy';

  @override
  String get tutorialDiscussionDesc =>
      'Pozrite si aktuálne diskusie, kde môžete komunikovať s komunitou.';

  @override
  String get tutorialDiscussionAddTitle => 'Otvorte novú tému';

  @override
  String get tutorialDiscussionAddDesc =>
      'Toto tlačidlo použite na začatie vlastnej diskusnej témy.';

  @override
  String get tutorialCoinPackagesTitle => 'Balíky kódexových mincí';

  @override
  String get tutorialCoinPackagesDesc =>
      'Získajte mince na prístup k originálnym príbehom a podporujte autorov.';

  @override
  String get tutorialCoinFreeTitle => 'Mince zadarmo';

  @override
  String get tutorialCoinFreeDesc =>
      'Zarábajte mince zadarmo sledovaním reklám alebo denných bonusov.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Filtre hodnotenia';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Pozrite si týždenné, mesačné alebo všetky časy.';

  @override
  String get tutorialLeaderboardListTitle => 'pódium';

  @override
  String get tutorialLeaderboardListDesc =>
      'Objavte najobľúbenejších autorov a príbehy aplikácie.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Príbehová obálka';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Nahrajte pôsobivú titulnú fotografiu, aby ste zapôsobili na čitateľov.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Podrobnosti príbehu';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Definujte svoj príbeh nastavením názvu, zhrnutia a žánrov.';

  @override
  String get tutorialWriteStatsTitle => 'Štatistiky spisovateľa';

  @override
  String get tutorialWriteStatsDesc =>
      'Tu môžete sledovať celkový počet prečítaní, hodnotení Páči sa mi a sledovateľov vašich príbehov.';

  @override
  String get tutorialWriteCreateTitle => 'Vytvoriť nový príbeh';

  @override
  String get tutorialWriteCreateDesc =>
      'Popustite uzdu svojej fantázii! Pomocou tohto tlačidla môžete začať písať nový príbeh.';

  @override
  String get tutorialReadingSettingsTitle => 'Nastavenia vzhľadu';

  @override
  String get tutorialReadingSettingsDesc =>
      'Upravte veľkosť písma, typ a farbu pozadia, ako chcete.';

  @override
  String get tutorialReadingTtsTitle => 'Čítanie hlasu';

  @override
  String get tutorialReadingTtsDesc =>
      'Chcete si vypočuť príbeh? Týmto tlačidlom spustíte hlasové čítanie.';

  @override
  String get tutorialReadingLikeTitle => 'Lajkuj a komentuj';

  @override
  String get tutorialReadingLikeDesc =>
      'Páči sa mi príbeh, aby ste podporili autora a podeľte sa o svoje myšlienky v komentároch.';

  @override
  String get tutorialMatchCardTitle => 'Spisovateľské karty';

  @override
  String get tutorialMatchCardDesc =>
      'Pozrite si profily spisovateľov a populárne príbehy tu.';

  @override
  String get tutorialMatchLikeTitle => 'Ako';

  @override
  String get tutorialMatchLikeDesc =>
      'Potiahnutím prstom doprava alebo stlačením tohto tlačidla označte, že sa vám páči spisovateľ.';

  @override
  String get tutorialMatchDislikeTitle => 'Pass';

  @override
  String get tutorialMatchDislikeDesc =>
      'Ak nemáte záujem, potiahnite prstom doľava alebo stlačte toto tlačidlo.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Super Like';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Páčilo sa veľa? Super rád priťahuje pozornosť!';

  @override
  String get tutorialSkip => 'PRESKOČIŤ';

  @override
  String get tutorialContinueReadingTitle => 'Pokračovať v čítaní';

  @override
  String get tutorialContinueReadingDesc =>
      'Pokračujte v príbehoch tam, kde ste skončili.';

  @override
  String get tutorialStoryCardsTitle => 'Karty s príbehmi';

  @override
  String get tutorialStoryCardsDesc =>
      'Klepnutím začnete čítať alebo zobrazíte podrobnosti.';

  @override
  String get tutorialLibraryTitle => 'Vaša knižnica';

  @override
  String get tutorialLibraryDesc =>
      'Tu získate prístup k svojim uloženým príbehom, stiahnutým súborom a zoznamom na čítanie.';

  @override
  String get tutorialMenuSettingsTitle => 'Menu a Nastavenia';

  @override
  String get tutorialMenuSettingsDesc =>
      'V tejto ponuke nájdete nastavenia, možnosti motívu, výsledkovú tabuľku a ďalšie.';

  @override
  String get tutorialWelcomeTitle => 'Vitajte v Codexe!';

  @override
  String get tutorialWelcomeDesc =>
      'Predstavíme vám aplikáciu. Klepnutím kdekoľvek budete pokračovať alebo preskočiť prehliadku.';

  @override
  String get totalLabel => 'celkom';

  @override
  String get reactionsLabel => 'Reakcie';

  @override
  String get voiceNotesLabel => 'Hlasové poznámky';

  @override
  String get recordLabel => 'Záznam';

  @override
  String get noVoiceNotes => 'Zatiaľ žiadne hlasové poznámky';

  @override
  String get firstVoiceNotePrompt => 'Zanechajte prvú hlasovú poznámku!';

  @override
  String get microphonePermissionRequired =>
      'Vyžaduje sa povolenie pre mikrofón';

  @override
  String get saveVoiceNote => 'Uložiť hlasovú poznámku';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Hlasový záznam pre odsek $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Max $time';
  }

  @override
  String get startRecordingPrompt =>
      'Klepnutím na tlačidlo spustíte nahrávanie';

  @override
  String get voiceNoteUploadError => 'Odovzdanie hlasovej poznámky zlyhalo';

  @override
  String get report => 'Správa';

  @override
  String get podcastStudio => 'Podcast Studio';

  @override
  String get soundEffects => 'Zvukové efekty';

  @override
  String get startNarrationPrompt =>
      'Klepnutím na tlačidlo nahrávania spustíte rozprávanie kapitoly';

  @override
  String get narrationUploading => 'Nahráva sa rozprávanie...';

  @override
  String get narrationUploadSuccess => 'Odovzdané úspešne!';

  @override
  String get narrationUploadError => 'Nahrávanie zlyhalo';

  @override
  String get selectNarration => 'Vyberte položku Rozprávanie';

  @override
  String narratorLabel(String name) {
    return 'Rozprávač: $name';
  }

  @override
  String get noNarrations => 'Zatiaľ žiadne rozprávania';

  @override
  String get firstNarrationPrompt => 'Nahrajte prvú audioknihu!';

  @override
  String get pendingNarrationsEmpty => 'Žiadne čakajúce rozprávania';

  @override
  String get approve => 'schváliť';

  @override
  String get nowPlaying => 'TERAZ SA HRÁ';

  @override
  String get sleepTimer => 'Časovač spánku';

  @override
  String minutesLabel(int minutes) {
    return '$minutes minút';
  }

  @override
  String get endOfChapter => 'Koniec kapitoly';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Zastavte po $minutes minútach';
  }

  @override
  String get newAudioChapter => 'Nová kapitola o zvuku';

  @override
  String get editAudioChapter => 'Upraviť kapitolu';

  @override
  String get recordingStatusLabel => 'Nahráva sa...';

  @override
  String get recordingCompleteLabel => 'Nahrávanie je dokončené';

  @override
  String get rerecordLabel => 'Znovu nahrať';

  @override
  String get readyToRecordLabel => 'Pripravené na nahrávanie';

  @override
  String get startRecordingActionLabel =>
      'Klepnutím na tlačidlo spustíte nahrávanie';

  @override
  String get storyFormat => 'Formát príbehu';

  @override
  String get writtenStory => 'Napísaný príbeh';

  @override
  String get writeText => 'Napíšte ako text';

  @override
  String get audioStory => 'Zvukový príbeh';

  @override
  String get recordAudio => 'Nahrať ako zvuk';

  @override
  String get audioStoryInfo =>
      'Svoj príbeh nahráte ako audio. Každú kapitolu si môžete prečítať pomocou mikrofónu.';

  @override
  String get effectRain => 'Dážď';

  @override
  String get effectThunder => 'Hrom';

  @override
  String get effectWind => 'Vietor';

  @override
  String get effectFire => 'Oheň';

  @override
  String get effectOcean => 'Oceánske vlny';

  @override
  String get effectBirds => 'Vtáky';

  @override
  String get effectFootsteps => 'Stopy';

  @override
  String get effectDoor => 'Otváranie dverí';

  @override
  String get effectKnock => 'Klepanie na dvere';

  @override
  String get effectGlass => 'Rozbitie skla';

  @override
  String get effectSuspense => 'Napätie';

  @override
  String get effectRomantic => 'Romantické';

  @override
  String get effectHappy => 'Šťastný';

  @override
  String get effectSad => 'Smutný';

  @override
  String get effectHorror => 'Hrôza';

  @override
  String get effectCrowd => 'Dav';

  @override
  String get effectCity => 'Mesto';

  @override
  String get effectForest => 'les';

  @override
  String get anonymousLabel => 'Anonymný';

  @override
  String get categoryNature => 'Príroda';

  @override
  String get categoryAction => 'Akcia';

  @override
  String get categoryMusic => 'Hudba';

  @override
  String get categoryAmbience => 'Prostredie';

  @override
  String get pleaseEnterChapterTitle => 'Zadajte názov kapitoly';

  @override
  String get pleaseRecordAudio => 'Nahrajte zvuk';

  @override
  String get paragraph => 'Odsek';

  @override
  String get noPendingNarrations => 'Žiadne čakajúce rozprávania';

  @override
  String effectsCount(int count) {
    return '$count efekty';
  }

  @override
  String get studioGain => 'Získať';

  @override
  String get studioReverb => 'Reverb';

  @override
  String get studioNoiseReduction => 'Zníženie hluku';

  @override
  String get micSettings => 'Nastavenia mikrofónu';

  @override
  String get waveform => 'Tvar vlny';

  @override
  String get fromYourVoice => 'Z vášho hlasu';

  @override
  String get listenNow => 'Počúvajte';

  @override
  String get minutes => 'Minúty';

  @override
  String get effectPiano => 'Klavír';

  @override
  String get speed => 'Rýchlosť';

  @override
  String get likeVerb => 'Ako';

  @override
  String get studioRecording => 'Nahrávanie';

  @override
  String get studioPaused => 'Pozastavené';

  @override
  String get studioResume => 'Obnoviť';

  @override
  String get studioStop => 'Stop';

  @override
  String get studioTrimStart => 'Trim Start';

  @override
  String get studioTrimEnd => 'Orezať koniec';

  @override
  String get studioDeleteSegment => 'Odstrániť segment';

  @override
  String get studioNoiseRemoval => 'Odstránenie hluku';

  @override
  String get studioAudioCleaning => 'Čistenie zvuku';

  @override
  String get studioEffectsLibrary => 'Knižnica efektov';

  @override
  String get authorNote => 'Poznámka autora';

  @override
  String get listenAuthorNote => 'Vypočujte si poznámku autora';

  @override
  String get addToCollection => 'Pridať do zbierky';

  @override
  String get createCollection => 'Vytvoriť zbierku';

  @override
  String get collectionName => 'Názov zbierky';

  @override
  String get myCollections => 'Moje zbierky';

  @override
  String get readyToRecord => 'Pripravené na nahrávanie';

  @override
  String get script => 'Skript';

  @override
  String get autoScroll => 'Automatické posúvanie';

  @override
  String get discardRecordingTitle => 'Zahodiť záznam';

  @override
  String get discardRecordingDesc => 'Zahodiť popis záznamu';

  @override
  String get uploadSuccess => 'Nahrávanie bolo úspešné';

  @override
  String uploadFailed(String error) {
    return 'Nahrávanie zlyhalo';
  }

  @override
  String get narrationPublishedTitle => 'Rozprávanie Publikované';

  @override
  String get narrationPublishedDesc => 'Rozprávanie Zverejnený popis';

  @override
  String get micPermissionRequired => 'Vyžaduje sa povolenie pre mikrofón';

  @override
  String get giftLabel => 'Darčekový štítok';

  @override
  String get bookmark => 'Záložka';

  @override
  String get bookmarkAdded => 'Záložka bola pridaná';

  @override
  String get bookmarkRemoved => 'Záložka bola odstránená';

  @override
  String get selectGift => 'Vyberte Darček';

  @override
  String giftSent(String name) {
    return 'Darček odoslaný na adresu: $name';
  }

  @override
  String get premiumListening => 'Prémiové počúvanie';

  @override
  String get noCollectionsYet => 'Zatiaľ žiadne zbierky.';

  @override
  String get createFirstCollection => 'Vytvorte si svoju prvú kolekciu!';

  @override
  String storiesCount(int count) {
    return '$count príbehov';
  }

  @override
  String get addedToCollection => 'Pridané do zbierky';

  @override
  String get removedFromCollection => 'Odstránené zo zbierky';

  @override
  String get reviewRecording => 'Kontrola záznamu';

  @override
  String get rerecord => 'Znovu nahrať';

  @override
  String get exitRecordingTitle => 'Ukončiť nahrávanie';

  @override
  String get exitRecordingMessage => 'Ukončiť správu o nahrávaní';

  @override
  String get effectAdded => 'Efekt pridaný';

  @override
  String get cutRegions => 'Vystrihnuté oblasti';

  @override
  String get recording => 'Nahrávanie';

  @override
  String get ready => 'Pripravený';

  @override
  String get voiceNote => 'Hlasová poznámka';

  @override
  String get ecoCancellation => 'Ekologické zrušenie';

  @override
  String get audioCompression => 'Kompresia zvuku';

  @override
  String get scriptReading => 'Čítanie';

  @override
  String get scriptWriting => 'Písanie';

  @override
  String get scriptWritingHint => 'Tip na písanie skriptu';

  @override
  String get enterScriptHint => 'Zadajte nápovedu pre skript';

  @override
  String get audioEditor => 'Zvukový editor';

  @override
  String get trimAudio => 'Orezať zvuk';

  @override
  String get audioEffects => 'Zvukové efekty';

  @override
  String get fadeEffects => 'Efekty vyblednutia';

  @override
  String get backgroundMusic => 'Hudba na pozadí';

  @override
  String get noiseReduction => 'Zníženie hluku';

  @override
  String get bassBoost => 'Zosilnenie basov';

  @override
  String get reverb => 'Reverb';

  @override
  String get duration => 'Trvanie';

  @override
  String get applyChanges => 'Použiť zmeny';

  @override
  String get bgMusicRain => 'Dážď';

  @override
  String get bgMusicForest => 'les';

  @override
  String get bgMusicPiano => 'klavír';

  @override
  String get bgMusicLofi => 'Lofi';

  @override
  String get bgMusicOcean => 'oceán';

  @override
  String get bgMusicCafe => 'Kaviareň';

  @override
  String get equalizer => 'Ekvalizér';

  @override
  String get bass => 'Bass';

  @override
  String get treble => 'Výšky';

  @override
  String get reset => 'Resetovať';

  @override
  String get addBookmark => 'Pridať záložku';

  @override
  String get bookmarks => 'Záložky';

  @override
  String get noBookmarks => 'Zatiaľ žiadne záložky.';

  @override
  String get downloadForOffline => 'Stiahnite si offline';

  @override
  String get downloading => 'Sťahuje sa...';

  @override
  String get deleteDownload => 'Odstrániť stiahnutie';

  @override
  String get deleteDownloadConfirm => 'Vymazať stiahnutie Potvrdiť';

  @override
  String get shareAtTime => 'Zdieľajte v čase';

  @override
  String get searchWord => 'Hľadať slovo';

  @override
  String get chapterTitle => 'Názov kapitoly';

  @override
  String get apply => 'Použiť';

  @override
  String get maxDistance => 'Maximálna vzdialenosť';

  @override
  String get defaultUserName => 'Používateľ';

  @override
  String get insufficientCoinsForSuperLike =>
      'Nedostatok mincí pre výber editora!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'Príbeh sa nenašiel';

  @override
  String get continueListening => 'Pokračovať v počúvaní';

  @override
  String get continueReadingPrefix => 'Odkiaľ si odišiel:';

  @override
  String get startListening => 'ZAČNITE POČÚVAŤ';

  @override
  String get minutesAbbr => 'min';

  @override
  String get audioNote => 'Zvuková poznámka';

  @override
  String get commentAction => 'Komentujte';

  @override
  String get commentNotificationTitle => 'Nový komentár k vášmu príbehu! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username komentoval citát: \"$username\"';
  }

  @override
  String get tokenError => 'Informácie o tokenoch nie sú k dispozícii.';

  @override
  String get socialLikeNotifTitle => 'Nové Páči sa mi to';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name sa páči váš príspevok: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'Nová odpoveď';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name odpovedal na váš príspevok: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Citované';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name citoval váš príspevok: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'Znova uverejnené';

  @override
  String socialRepostNotifBody(String name) {
    return '$name znova uverejnil váš príspevok.';
  }

  @override
  String get codexCoinRateTR => '1 kódexová minca = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 kódexová minca = 0,20';

  @override
  String codexCoinLabel(int amount) {
    return 'množstvo CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Správa a nastavenia';

  @override
  String get loginRequired => 'Prosím prihláste sa';

  @override
  String get noDrafts => 'Nenašli sa žiadne koncepty.';

  @override
  String get defaultShareText => 'Citát z príbehov Kódexu...';

  @override
  String get requiredField => 'Toto pole je povinné';

  @override
  String get passwordMismatch => 'Heslá sa nezhodujú';

  @override
  String get other => 'Iné';

  @override
  String get postUpdated => 'Príspevok bol aktualizovaný!';

  @override
  String get commentDeleted => 'Komentár vymazaný!';

  @override
  String get editComment => 'Upraviť komentár';

  @override
  String get commentUpdated => 'Komentár bol aktualizovaný!';

  @override
  String get userBlockedYou => 'Tento používateľ vás zablokoval';

  @override
  String get unblock => 'Odblokovať';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'AKTÍVNY';

  @override
  String get premiumFeatureNoAds => 'Zážitok bez reklám';

  @override
  String get premiumFeatureMonthlyCoins => '45 Codex Coins každý mesiac';

  @override
  String get premiumFeatureBadge => 'Exkluzívny prémiový odznak';

  @override
  String premiumExpiryDate(String date) {
    return 'Platnosť vyprší: $date';
  }

  @override
  String get purchaseButton => 'Nákup';

  @override
  String get restorePurchases => 'Obnoviť nákupy';

  @override
  String get coinPackageSubtitle => 'Kódexový balíček mincí';

  @override
  String get premiumActivated => 'Prémiové členstvo aktivované! 🎉';

  @override
  String get giftReceivedTitle => 'Darček prijatý! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName vám poslal $senderName mince pre \'$senderName\'!';
  }

  @override
  String get giftSentTitle => 'Darček odoslaný ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Autorovi $amount ste poslali $amount mincí.';
  }

  @override
  String get premiumActiveTitle => 'Premium Active! 🌟';

  @override
  String get premiumActiveBody =>
      'Vaše členstvo Codex Premium je úspešne aktivované. Ďakujem!';

  @override
  String get coinsLoadedTitle => 'Mince nabité 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Mince pridané na váš účet. Príjemné čítanie!';
  }

  @override
  String get editorsChoiceDesc => 'Povinné čítanie, určite si pozrite';

  @override
  String get channels => 'Kanály';

  @override
  String get createChannel => 'Vytvoriť kanál';

  @override
  String get channelDesc => 'Popis';

  @override
  String get channelNameHint => 'Príklad: Knižný klub';

  @override
  String get joinChannel => 'Pripojte sa ku kanálu';

  @override
  String get channelMembers => 'členov';

  @override
  String get noChannels => 'Zatiaľ žiadne kanály. Vytvorte si ho!';

  @override
  String get createChannelTitle => 'Vytvoriť kanál';

  @override
  String get noPinnedMessages => 'Žiadne pripnuté správy.';

  @override
  String pinnedBy(String senderName) {
    return 'Pripnuté používateľom $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Pomalý režim je aktívny. Počkajte prosím ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Prebieha nahrávanie médií...';

  @override
  String get shareImage => 'Zdieľať obrázok';

  @override
  String get shareVideo => 'Zdieľať video';

  @override
  String get camera => 'Fotoaparát';

  @override
  String get moderationSettings => 'Nastavenia moderovania';

  @override
  String get slowMode => 'Pomalý režim';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s čakacia doba medzi správami';
  }

  @override
  String get selectDuration => 'Vyberte trvanie';

  @override
  String userMutedFor(String duration) {
    return 'Používateľ bol vypnutý pre $duration';
  }

  @override
  String get myProfile => 'Môj profil';

  @override
  String get promoteToAdmin => 'Povýšiť na správcu';

  @override
  String get demoteAdmin => 'Odstrániť správcu';

  @override
  String get muteUser => 'Stlmiť';

  @override
  String get kick => 'Kopať';

  @override
  String get ban => 'Zákaz';

  @override
  String get unpinMessage => 'Odopnúť správu';

  @override
  String get pinMessage => 'Pripnúť správu';

  @override
  String welcomeToRoom(String roomName) {
    return 'Vitajte v miestnosti # $roomName!';
  }

  @override
  String get startConversation => 'Začnite konverzáciu.';

  @override
  String get typeToSearch => 'Ak chcete hľadať, zadajte';

  @override
  String noResultsFor(String query) {
    return 'Žiadne výsledky pre „$query“';
  }

  @override
  String get changePassword => 'Zmeniť heslo';

  @override
  String get oldPassword => 'Staré heslo';

  @override
  String get newPassword => 'Nové heslo';

  @override
  String get passwordRequired => 'Vyžaduje sa heslo';

  @override
  String get incorrectPassword => 'Nesprávne heslo';

  @override
  String get passwordUpdated => 'Heslo bolo úspešne aktualizované';

  @override
  String enterRoomPassword(String roomName) {
    return 'Zadajte heslo pre #$roomName';
  }

  @override
  String get textChannels => 'TEXTOVÉ KANALY';

  @override
  String get createTextChannel => 'Vytvorte textový kanál';

  @override
  String get textChannel => 'Textový kanál';

  @override
  String get lockedChannel => 'Uzamknutý kanál (šifrovaný)';

  @override
  String get editChannel => 'Upraviť kanál';

  @override
  String get channelDescription => 'Popis kanála';

  @override
  String get members => 'ČLENOVIA';

  @override
  String get online => 'ONLINE';

  @override
  String get offline => 'Offline';

  @override
  String get owner => 'Vlastník';

  @override
  String get admin => 'Admin';

  @override
  String slowModeDesc(int seconds) {
    return 'Členovia môžu posielať správy každých $seconds sekúnd.';
  }

  @override
  String get channelCreated => 'Kanál bol úspešne vytvorený';

  @override
  String get channelDeleted => 'Kanál bol odstránený';

  @override
  String get deleteChannelConfirm =>
      'Naozaj chcete odstrániť tento kanál? Nedá sa vrátiť späť.';

  @override
  String get leaveChannelConfirm => 'Naozaj chcete opustiť tento kanál?';

  @override
  String get messagePinned => 'Správa pripnutá';

  @override
  String get messageUnpinned => 'Správa bola odopnutá';

  @override
  String get searchChannels => 'Hľadať kanály';

  @override
  String get searchMembers => 'Hľadať členov';

  @override
  String get noMembers => 'Nenašli sa žiadni členovia';

  @override
  String get gallery => 'Galéria';

  @override
  String get copyText => 'Kopírovať text';

  @override
  String get readingListCreated => 'Zoznam na čítanie bol vytvorený';

  @override
  String get readingListDeleted => 'Zoznam na čítanie bol odstránený';

  @override
  String get addToReadingList => 'Pridať do zoznamu na čítanie';

  @override
  String get createReadingList => 'Vytvorte zoznam na čítanie';

  @override
  String get publicList => 'Verejné';

  @override
  String get privateList => 'Súkromný zoznam';

  @override
  String get emptyReadingList => 'Tento zoznam na čítanie je prázdny';

  @override
  String get join => 'Pripojte sa';

  @override
  String get required => 'Povinné';

  @override
  String get closeSearch => 'Zatvoriť vyhľadávanie';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Pozrite si zoznam čítaní \'$listName\', ktorý som vytvoril na Codex! Obsahuje $listName skvelých príbehov.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Môj zoznam čítania kódexu: $listName';
  }

  @override
  String get noReadingListsCreated => 'Zatiaľ ste nevytvorili žiadne zoznamy.';

  @override
  String get noPublicReadingLists =>
      'Žiadne verejné zoznamy pre tohto používateľa.';

  @override
  String get untitledCollection => 'Zbierka bez názvu';

  @override
  String get shareList => 'Zdieľať zoznam';

  @override
  String get addMembers => 'Pridať členov';

  @override
  String get broadcastChannel => 'Vysielací kanál';

  @override
  String get broadcastRoom => 'Vysielacia miestnosť';

  @override
  String get onlyAdminsCanPostInRoom =>
      'V tejto miestnosti môžu uverejňovať príspevky iba správcovia.';

  @override
  String get roomCapacity => 'Kapacita miestnosti';

  @override
  String get unlimited => 'Neobmedzené';

  @override
  String usersCount(int count) {
    return '$count používateľov';
  }

  @override
  String get roomFull => 'Izba plná';

  @override
  String get joinRoom => 'Pripojte sa k miestnosti';

  @override
  String chapterAge(String age) {
    return 'Kapitola $age';
  }

  @override
  String get synopsis => 'Súhrn';

  @override
  String get nextBook => 'Ďalšia kniha';

  @override
  String get currentlyReading => 'Aktuálne čítanie';

  @override
  String get editorsChoiceAction => 'Voľba editora';

  @override
  String matchScore(int score) {
    return '%$score zhoda';
  }

  @override
  String get nearby => 'Neďaleko';

  @override
  String get editMatchProfile => 'Upraviť profil zápasu';

  @override
  String get photosMax5 => 'Fotografie (max. 6)';

  @override
  String get booksReadCount => 'Prečítané knihy';

  @override
  String get favoriteBook => 'Obľúbená kniha';

  @override
  String get top10Books => 'Obľúbené knihy';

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
  String get publishedANewStory => 'zverejnil nový príbeh';

  @override
  String get publishedANewChapter => 'zverejnila novú kapitolu';

  @override
  String get codexChatTitle => 'Chatujte s Codexom';

  @override
  String get codexChatSubtitle => 'Chatujte s postavami';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Pripravuje sa Codex...';

  @override
  String get codexActivate => 'Aktivujte Codex';

  @override
  String get codexLoadingInfo =>
      'Sťahovanie Codex Engine (~2,5 GB). Toto je jednorazový proces na použitie v režime offline.';

  @override
  String get codexFirstTimeInfo =>
      'Aby som mohol chatovať s touto postavou, potrebujem si stiahnuť kód Codex do vášho telefónu (~2,5 GB). Po stiahnutí funguje 100% offline.';

  @override
  String get stopDownload => 'Zastaviť sťahovanie';

  @override
  String get codexOfflineSupport => 'Po stiahnutí nie je potrebný internet';

  @override
  String get poweredByCodex => 'Poháňané kódexom';

  @override
  String get aboutCodex => 'O kódexe';

  @override
  String get codexDescription =>
      'Codex je proprietárny AI engine vyvinutý špeciálne pre Codex Story. Všetko spracovanie prebieha priamo na vašom zariadení.';

  @override
  String get codexLabelEngine => '🚀 Motor';

  @override
  String get codexLabelPrivacy => '🔒 Ochrana osobných údajov';

  @override
  String get codexLabelInternet => '🌐 Internet';

  @override
  String get codexLabelChat => '💬 Rozhovor';

  @override
  String get codexStatusUnlimitedChat => 'Neobmedzené posielanie správ';

  @override
  String get codexStatusPrivacyInfo => 'Dáta nikdy neopustia zariadenie';

  @override
  String get codexStatusNoInternet => 'Nevyžaduje sa (úplne offline)';

  @override
  String get codexStatusCheckingDevice => 'Kontroluje sa zariadenie...';

  @override
  String get codexStatusCheckingModel => 'Kontroluje sa súbor modelu...';

  @override
  String get codexStatusLoadingContext =>
      'Načítavajú sa kapitoly a kontext postavy...';

  @override
  String get codexStatusStartingSession => 'Spúšťa sa relácia postavy...';

  @override
  String get codexToChatWith => 'chatovať s';

  @override
  String codexChatHint(String characterName) {
    return 'Porozprávajte sa s $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'Súbor modelu sa nenašiel. Najprv si stiahnite.';

  @override
  String get storyWorldTitle => 'Svet príbehu';

  @override
  String get charactersTab => 'Postavy';

  @override
  String get glossaryTab => 'Slovník pojmov';

  @override
  String get timelineTab => 'Časová os';

  @override
  String get factionsTab => 'Frakcie';

  @override
  String get worldMapTab => 'Mapa sveta';

  @override
  String get relationMapTab => 'Mapa vzťahov';

  @override
  String get factionName => 'Názov frakcie';

  @override
  String get factionMotto => 'Motto';

  @override
  String get factionMottoHint => 'Príklad: V jednote je sila...';

  @override
  String get factionDescription => 'Popis';

  @override
  String get factionColor => 'Farba';

  @override
  String get factionMembers => 'členov';

  @override
  String get addFaction => 'Pridať frakciu';

  @override
  String get editFaction => 'Upraviť frakciu';

  @override
  String get noFactionsYet => 'Zatiaľ neboli pridané žiadne frakcie.';

  @override
  String get selectMembers => 'Vyberte položku Členovia';

  @override
  String memberCount(int count) {
    return '$count členov';
  }

  @override
  String get addRelation => 'Pridať vzťah';

  @override
  String get editRelation => 'Upraviť vzťah';

  @override
  String get relationType => 'Typ';

  @override
  String get relationRomantic => '❤️ Romantické';

  @override
  String get relationEnemy => '⚔️ Nepriateľ';

  @override
  String get relationFamily => '👨‍👩‍👧 Rodina';

  @override
  String get relationAlly => '🤝 Ally';

  @override
  String get relationRival => '🔥 Súper';

  @override
  String get relationMentor => '🎓 Mentor';

  @override
  String get relationBetrayal => '💔 Zrada';

  @override
  String get relationServant => '🛡️ Sluha';

  @override
  String get relationPolitical => '🏛️ Politické';

  @override
  String get relationMysterious => '❓ Tajomné';

  @override
  String get relationDescription => 'Popis';

  @override
  String get relationStrength => 'Sila vzťahu';

  @override
  String get relationDirection => 'Smer';

  @override
  String get oneWay => 'Jednosmerná';

  @override
  String get twoWay => 'Obojsmerný';

  @override
  String get showAll => 'Všetky';

  @override
  String get connections => 'spojenia';

  @override
  String get noRelationsYet =>
      'Zatiaľ neboli pridané žiadne vzťahy medzi postavami.';

  @override
  String get selectCharacter => 'Vyberte položku Znak';

  @override
  String get fromCharacter => 'Od';

  @override
  String get toCharacter => 'Komu';

  @override
  String get characterStatus => 'Stav';

  @override
  String get statusAlive => 'Nažive';

  @override
  String get statusDead => 'Mŕtvy';

  @override
  String get statusMissing => 'Chýba';

  @override
  String get statusUnknown => 'Neznámy';

  @override
  String get firstAppearance => 'Prvé vystúpenie';

  @override
  String get firstAppearanceHint => 'Príklad: Kapitola 3';

  @override
  String get personalityTraits => 'Osobnostné črty';

  @override
  String get addTrait => 'Pridajte vlastnosť';

  @override
  String get traitName => 'Názov vlastnosti';

  @override
  String get traitNameHint => 'Napríklad: Odvaha';

  @override
  String get traitValue => 'Hodnota (1-10)';

  @override
  String get characterGallery => 'Galéria postáv';

  @override
  String get addImage => 'Pridať obrázok';

  @override
  String get characterProfile => 'Profil postavy';

  @override
  String get worldMap => 'Mapa sveta';

  @override
  String get uploadMap => 'Nahrať mapu';

  @override
  String get addPin => 'Pridať špendlík';

  @override
  String get editPin => 'Upraviť pin';

  @override
  String get pinTitle => 'Názov miesta';

  @override
  String get pinDescription => 'Popis miesta';

  @override
  String get noPinsYet => 'Zatiaľ neboli pridané žiadne piny.';

  @override
  String get noMapYet => 'Zatiaľ nebola nahraná žiadna mapa sveta.';

  @override
  String get tapToAddPin => 'Klepnutím na mapu pridáte špendlík';

  @override
  String get authorControls => 'Autorské ovládacie prvky';

  @override
  String get visibilitySettings => 'Nastavenia viditeľnosti';

  @override
  String get hideItem => 'Skryť';

  @override
  String get showItem => 'Zobraziť';

  @override
  String get spoilerProtection => 'Ochrana spojlerov';

  @override
  String get visibleAfterChapter => 'Viditeľné po kapitole';

  @override
  String get worldStats => 'Svetové štatistiky';

  @override
  String get hiddenItems => 'Skryté položky';

  @override
  String get visibleItems => 'Viditeľné položky';

  @override
  String get exploreWorld => 'Preskúmajte svet';

  @override
  String get worldBuilding => 'Budovanie sveta';

  @override
  String get noContentYet => 'Zatiaľ nebol pridaný žiadny obsah.';

  @override
  String get writeToCreateStory => 'Napíšte, aby ste vytvorili príbeh';

  @override
  String get recordToCreateStory => 'Nahrávaním vytvorte príbeh';

  @override
  String get voiceNoteManagementDesc =>
      'K vášmu príbehu je pripojená hlasová poznámka. čo by ste chceli robiť?';

  @override
  String get draftAutoLoaded => 'Koncept sa automaticky načítal';

  @override
  String get draftFound => 'Koncept nájdený';

  @override
  String get draftRestoreQuestion =>
      'Máte neuložený koncept. Chcete ho načítať?';

  @override
  String get noDelete => 'Nie, Odstrániť';

  @override
  String get yesLoad => 'Áno, načítať';

  @override
  String get selectHint => 'Vybrať...';

  @override
  String get currentMembers => 'Súčasní členovia';

  @override
  String get charactersCount => 'počítať postavy';

  @override
  String get wordCountLabel => 'počítať slová';

  @override
  String get overview => 'Prehľad';

  @override
  String get analytics => 'Analytics';

  @override
  String get quickLook => 'Rýchly pohľad';

  @override
  String get likesNoun => 'Páči sa mi';

  @override
  String get commentsNoun => 'Komentáre';

  @override
  String get libraryNoun => 'Knižnica';

  @override
  String get authorNoteTab => 'Poznámka autora';

  @override
  String get storyTip => 'Tip na príbeh';

  @override
  String get dashboardAuthorNoteDesc =>
      'Uistite sa, že váš titulný obrázok má vysokú kvalitu. Čitatelia klikajú na atraktívne obálky o 40 % viac.';

  @override
  String get formatInteractive => 'Interaktívny príbeh';

  @override
  String get formatStandard => 'Štandardné';

  @override
  String get interactiveStoryDesc =>
      'Vytvorte interaktívnu fikciu s rozvetvenými cestami a rôznymi koncami na základe výberu čitateľa.';

  @override
  String get standardStoryDesc =>
      'Tradičný zážitok z lineárneho čítania písaný kapitolu po kapitole.';

  @override
  String get nodes => 'Uzly';

  @override
  String get roadmap => 'Cestovná mapa';

  @override
  String get howToWriteInteractive => 'Ako napísať interaktívny príbeh?';

  @override
  String get howToWriteStep1Title => 'Vytvorte štartovací uzol';

  @override
  String get howToWriteStep1Desc =>
      'Prvý uzol, ktorý pridáte, sa stane vstupným bodom príbehu.';

  @override
  String get howToWriteStep2Title => 'Napíšte text príbehu';

  @override
  String get howToWriteStep2Desc =>
      'Napíšte odseky, ktoré čitateľ uvidí vo vnútri uzla.';

  @override
  String get howToWriteStep3Title => 'Pridať možnosti rozhodnutia';

  @override
  String get howToWriteStep3Desc =>
      'Pridajte tlačidlá ako „Choď doľava“, „Choď doprava“ pre čítačku.';

  @override
  String get howToWriteStep4Title => 'Spojte uzly spolu';

  @override
  String get howToWriteStep4Desc =>
      'Vyberte, ku ktorému uzlu vedie každé rozhodnutie.';

  @override
  String get howToWriteStep5Title => 'Nastavte koncové body';

  @override
  String get howToWriteStep5Desc =>
      'Označte uzly, kde sa príbeh končí, ako „Koncový bod“.';

  @override
  String get gotItClose => 'Dobre, zatvorte';

  @override
  String get totalNodes => 'Celkový počet uzlov';

  @override
  String get endPoints => 'Koncové body';

  @override
  String get noChoiceNodes => 'Žiadne voľby';

  @override
  String get unlinkedOptions => 'Odpojené';

  @override
  String get fullyLinked => 'Úplne prepojené';

  @override
  String get missingLink => 'Chýbajúci odkaz';

  @override
  String get noOptions => 'Žiadne možnosti';

  @override
  String get endNode => 'Koncový uzol';

  @override
  String get unlinked => 'Odpojené';

  @override
  String get notSet => 'Nie je nastavené';

  @override
  String nodeOptions(int count) {
    return 'Možnosti: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Naozaj chcete odstrániť tento uzol a jeho prepojené možnosti?';

  @override
  String get treeStartNode => 'Spustiť uzol';

  @override
  String get treeNormalNode => 'Bežný uzol';

  @override
  String get treeEndNode => 'Koncový uzol';

  @override
  String get treeWarning => 'Chýba / chyba';

  @override
  String routeTo(String target) {
    return 'Cieľ: $target';
  }

  @override
  String get nodeEditor => 'Editor uzlov';

  @override
  String get addNode => 'Pridať nový uzol';

  @override
  String get editNode => 'Upraviť uzol';

  @override
  String get nodeTitle => 'Názov uzla';

  @override
  String get nodeContent => 'Obsah príbehu';

  @override
  String get nodeTitleHint => 'Príklad: Temný les';

  @override
  String get nodeContentHint =>
      'Čo sa stane v tejto časti príbehu? Opíš scénu...';

  @override
  String get nodeIsEnd => 'Je toto KONCOVÝ bod?';

  @override
  String get nodeIsEndDesc =>
      'Ak je vybratá, nie sú uvedené žiadne možnosti a príbeh sa tu končí.';

  @override
  String get options => 'Možnosti';

  @override
  String get addOption => 'Pridať možnosť';

  @override
  String get optionTextHint => 'Príklad: Choďte hlbšie do lesa';

  @override
  String get targetNodeNotSet => 'Cieľový uzol nie je nastavený';

  @override
  String targetNodeSet(String target) {
    return 'Cieľ: $target';
  }

  @override
  String get selectTargetNode => 'Vyberte Cieľový uzol';

  @override
  String get nodeStartStart => 'Začať odznova';

  @override
  String nodeTransitions(int count) {
    return 'Krok $count';
  }

  @override
  String get decisionRequired => 'Vyžaduje sa rozhodnutie:';

  @override
  String get noOptionForReader =>
      'Pre čitateľa tu nie sú pridané žiadne možnosti.';

  @override
  String get optionNotLinked =>
      'Táto možnosť zatiaľ nie je prepojená so žiadnym uzlom!';

  @override
  String get storyEnd => 'KONIEC';

  @override
  String storyEndSteps(int count) {
    return 'Tento koniec ste dosiahli v $count krokoch!';
  }

  @override
  String get storyEndChoices => 'Vaše voľby vás priviedli k tomuto koncu.';

  @override
  String get playAgainDiff => 'Hrajte znova s rôznymi možnosťami';

  @override
  String get badgeInteractive => 'INTERAKTÍVNY';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'AUDIOKNIHA';

  @override
  String get likeLoginRequired => 'Pre lajkovanie sa musíte prihlásiť.';

  @override
  String get giftLoginRequired => 'Pre odoslanie darčeka sa musíte prihlásiť.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Mince odoslané autorovi! Ďakujeme 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Darček sa nepodarilo odoslať: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Vyskytla sa chyba: $error';
  }

  @override
  String get targetNodeNotFound => 'Cieľový uzol sa nenašiel.';

  @override
  String get noDataFound => 'Nenašli sa žiadne údaje.';

  @override
  String get goBack => 'Choď späť';

  @override
  String welcomeUser(String name) {
    return 'Vitajte, $name';
  }

  @override
  String get writeJourneyReady =>
      'Čo môžete robiť dnes na svojej autorskej ceste?';

  @override
  String get coAuthors => 'Spoluautori';

  @override
  String get addCoAuthor => 'Pridať';

  @override
  String get noCoAuthorsYet => 'Zatiaľ žiadni spoluautori.';

  @override
  String get searchUserHint => 'Hľadať pomocou používateľského mena...';

  @override
  String get coAuthorInviteTitle => 'Pozvánka spoluautora';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName vás pridal ako spoluautora do príbehu \'$senderName\'!';
  }

  @override
  String get unnamedStory => 'Nemenovaný príbeh';

  @override
  String get anonymousWriter => 'Spisovateľ';

  @override
  String currentlyEditing(String name) {
    return 'Momentálne sa upravuje: $name';
  }

  @override
  String get unnamedCoAuthor => 'Spoluautor';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Odporúčame ponechať aspoň 3 kapitoly voľné pre Codex Originals. Ak sa čitateľom páčia prvé kapitoly, budú si chcieť kúpiť zvyšok príbehu.';

  @override
  String get swipeUpForNextCody => 'Potiahnutím nahor zobrazíte ďalší Cody\'s';

  @override
  String get featuresSection => 'VLASTNOSTI';

  @override
  String get codexWrapped => 'Kódex zabalený';

  @override
  String get codexWrappedDesc => 'Váš ročný súhrn čítania';

  @override
  String get readingChallenges => 'Výzvy na čítanie';

  @override
  String get readingChallengesDesc => 'Stanovte si ciele čítania';

  @override
  String get writingStreak => 'Písanie Streak';

  @override
  String get writingStreakDesc => 'Sledujte svoj každodenný zvyk písania';

  @override
  String get bookClubs => 'Knižné kluby';

  @override
  String get bookClubsDesc => 'Čítajte a diskutujte spolu';

  @override
  String get writingMarathon => 'Písanie maratónu';

  @override
  String get writingMarathonDesc => 'Podujatia v štýle NaNoWriMo';

  @override
  String get wrappedLoading => 'Zhrnutie vášho roka...';

  @override
  String get wrappedNoData => 'Zatiaľ nie je dostatok údajov';

  @override
  String get wrappedNoDataDesc =>
      'Pokračujte v čítaní a písaní, aby ste odomkli svoj Codex Wrapped!';

  @override
  String get wrappedSwipe => 'Prejdite prstom';

  @override
  String wrappedYourYear(int year) {
    return '$year bol váš rok!';
  }

  @override
  String get wrappedStoriesRead => 'prečítané príbehy';

  @override
  String get wrappedTopGenre => 'Top Žáner';

  @override
  String get wrappedTopGenreDesc => 'Žáner, ktorý vám ukradol srdce';

  @override
  String get wrappedReadingTime => 'Celkový čas čítania';

  @override
  String get wrappedReadingTimeDesc =>
      'hodiny strávené ponorením sa do príbehov';

  @override
  String get wrappedWordsRead => 'Slovný maratón';

  @override
  String get wrappedWordsReadDesc => 'prečítané slová';

  @override
  String get wrappedWriterSoul => 'Spisovateľova duša';

  @override
  String get wrappedWriterSoulDesc => 'slová napísané';

  @override
  String wrappedPercentile(int percentile) {
    return 'Ste v top $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Medzi čitateľmi Kódexu';

  @override
  String get wrappedLongestStreak => 'Najdlhšia séria';

  @override
  String get wrappedLongestStreakDesc => 'dni písania za sebou – úžasné!';

  @override
  String get quizTitle => 'Ktorá postava si?';

  @override
  String get quizDesc => 'Urobte si osobnostný kvíz!';

  @override
  String get quizYouAre => 'ty si...';

  @override
  String quizShareText(String name) {
    return 'Mám $name! Ktorá ste postava? #Codex';
  }

  @override
  String get quizChatBtn => 'Chat';

  @override
  String get quoteStudioTitle => 'Citátová karta';

  @override
  String get quoteStudioShareBtn => 'zdieľať';

  @override
  String get quoteCardTitle => 'Citátová karta';

  @override
  String get quoteShare => 'zdieľať';

  @override
  String get challengesTitle => 'Výzvy na čítanie';

  @override
  String get challengesEmpty => 'Zatiaľ nie sú stanovené žiadne ciele';

  @override
  String get challengesEmptyDesc =>
      'Stanovte si ciele v čítaní, aby ste zvýšili svoju motiváciu!';

  @override
  String get challengesAddGoal => 'Pridať cieľ';

  @override
  String get challengesPickGoal => 'Vyberte si cieľ';

  @override
  String get challengesSetTarget => 'Stanovte si svoj cieľ';

  @override
  String challengesGoalSet(int target) {
    return 'Stanovený cieľ: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Cieľ čítania';
  }

  @override
  String get challengeGenreExplorer => 'Prieskumník žánrov';

  @override
  String get challengeNewAuthors => 'Objav nového autora';

  @override
  String get challengeReadingMarathon => 'Maratón čítania';

  @override
  String get challengeChapterHunter => 'Kapitola Hunter';

  @override
  String get streakTitle => 'Písanie Streak';

  @override
  String get streakDaysInRow => 'dní v rade';

  @override
  String streakLongest(int days) {
    return 'Najdlhšie: $days dní';
  }

  @override
  String get streakCalendar => 'Písanie kalendára';

  @override
  String get streakDailyGoal => 'Denný cieľ';

  @override
  String get streakRecordStreak => 'Record Streak';

  @override
  String get streakFreezing => 'Streak mrzne!';

  @override
  String get streakFreezingDesc =>
      'Dnes si nepísal. Zachráňte svoju sériu za 10 mincí!';

  @override
  String get streakRescue => 'Záchrana';

  @override
  String get streakRescued => 'Streak zachránený! 🔥';

  @override
  String get streakNotEnoughCoins => 'Nie je dosť mincí';

  @override
  String get streakLessLabel => 'Menej';

  @override
  String get streakMoreLabel => 'Viac';

  @override
  String get streakWords => 'Slová';

  @override
  String get bookClubTitle => 'Knižné kluby';

  @override
  String get bookClubDiscover => 'Objavte';

  @override
  String get bookClubMine => 'Moje kluby';

  @override
  String get bookClubCreate => 'Vytvoriť klub';

  @override
  String get bookClubJoin => 'Pripojte sa';

  @override
  String get bookClubJoined => 'Vstúpil do klubu! 🎉';

  @override
  String get bookClubCreated => 'Klub vytvorený! 🎉';

  @override
  String get bookClubNoClubs => 'Zatiaľ žiadne kluby. Vytvorte prvý!';

  @override
  String get bookClubNoJoined => 'Zatiaľ ste sa nepridali do žiadneho klubu';

  @override
  String get bookClubName => 'Názov klubu';

  @override
  String get bookClubDescription => 'Popis';

  @override
  String get bookClubStoryId => 'ID príbehu (voliteľné)';

  @override
  String bookClubMembers(int count) {
    return '$count členov';
  }

  @override
  String get liveReadingTitle => 'Živé čítanie';

  @override
  String get liveLabel => 'NAŽIVO';

  @override
  String get liveListeners => 'poslucháčov';

  @override
  String get liveYouAreReading => 'čítaš';

  @override
  String get liveYouAreListening => 'Počúvanie';

  @override
  String get liveReading => 'čítaš';

  @override
  String get liveListening => 'Počúvanie';

  @override
  String get liveWriteMsg => 'Napíšte správu...';

  @override
  String get liveChatHint => 'Napíšte správu...';

  @override
  String get liveSessionEnded => 'Relácia sa skončila';

  @override
  String get betaReaderTitle => 'Vyberte možnosť Beta Readers';

  @override
  String get betaReaderInfo =>
      'Vybraní čitatelia si môžu prečítať a komentovať kapitolu pred jej zverejnením. Môžete vybrať až 5 osôb.';

  @override
  String betaReaderSend(int count) {
    return 'Odoslať ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Odoslané $count beta čitateľom! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Nenašli sa žiadni sledovatelia';

  @override
  String get betaInviteTitle => '📝 Pozvánka na čítanie beta verzie';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Boli ste pozvaní, aby ste si prečítali „$storyTitle“ — $storyTitle pred jeho zverejnením!';
  }

  @override
  String get marathonTitle => 'Písanie maratónu';

  @override
  String get marathonStyle => 'Štýl NaNoWriMo';

  @override
  String get marathonActiveEvents => 'Aktívne udalosti';

  @override
  String get marathonLeaderboard => '🏆 Rebríček';

  @override
  String get marathonNoEvents => 'Momentálne žiadne aktívne udalosti';

  @override
  String get marathonComingSoon => 'Veľký maratón štartuje v novembri!';

  @override
  String get marathonJoin => 'Pripojte sa';

  @override
  String marathonTargetWords(int target) {
    return 'Cieľ: $target slov';
  }

  @override
  String get marathonJoined => 'Pripojili ste sa k maratónu! ✍️';

  @override
  String get marathonWords => 'slová';

  @override
  String marathonTarget(int count) {
    return 'Cieľ: $count slov';
  }

  @override
  String marathonWordCount(int count) {
    return '$count slov';
  }

  @override
  String get giftChapterTitle => '🎁 Darček k epizóde!';

  @override
  String get giftChapterPrice => 'Za 5 mincí';

  @override
  String get giftSearchUser => 'Hľadať používateľa...';

  @override
  String get giftSendBtn => 'Pošlite 🎁';

  @override
  String get giftNotEnoughCoins => 'Nie je dosť mincí';

  @override
  String get giftAlreadyOwned => 'Tento používateľ už túto kapitolu vlastní';

  @override
  String get giftNotifTitle => '🎁 Darček pre kapitolu!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender vám daroval kapitolu „$sender“!';
  }

  @override
  String get audioComments => 'Zvukové komentáre';

  @override
  String get audioCommentsRecord => 'Záznam';

  @override
  String get audioCommentsStop => 'Stop';

  @override
  String get audioCommentsEmpty =>
      'Zatiaľ žiadne zvukové komentáre. Buďte prvý! 🎙️';

  @override
  String get audioCommentAdded => 'Pridaný zvukový komentár!';

  @override
  String get spoilerLabel => '⚠️ Spoiler – klepnutím zobrazíte';

  @override
  String purchaseBuyAll(int price) {
    return 'Kúpiť všetko ($price mincí)';
  }

  @override
  String get purchaseBuyAllDesc => 'Odomknite všetky kapitoly naraz';

  @override
  String get purchaseBuyAllTitle => 'Kúpiť všetky kapitoly';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Odomknúť všetky kapitoly za $price mince? (20% zľava!)';
  }

  @override
  String get purchaseBuyBtn => 'KÚPIŤ';

  @override
  String get purchaseSuccess => 'Všetky kapitoly sú odomknuté! 🎉';

  @override
  String get pdfExportTitle => 'Stiahnuť ako PDF';

  @override
  String get pdfExportDesc => 'Prečítajte si príbeh offline';

  @override
  String get pdfGenerating => 'Generuje sa PDF...';

  @override
  String get pdfGenerateError => 'Nepodarilo sa vygenerovať PDF';

  @override
  String get voiceMappingTitle => 'Hlasové mapovanie';

  @override
  String get voiceMappingSave => 'Uložiť';

  @override
  String get voiceMappingInfo =>
      'Pre každú postavu vyberte iný hlas. Počas čítania TTS sa dialógy budú čítať namapovaným hlasom.';

  @override
  String get voiceMappingSaved => 'Hlasové priradenia boli uložené! 🎙️';

  @override
  String get voiceMappingNarrator => 'Rozprávač';

  @override
  String get fanficLabel => 'Fan Fiction';

  @override
  String get fanficOriginalStory => 'Pôvodný príbeh';

  @override
  String get fanficBadge => 'FANFIKÁCIA';

  @override
  String get fanficCreateLabel => 'Je to fanfikcia?';

  @override
  String get fanficSelectOriginal => 'Vyberte pôvodný príbeh';

  @override
  String get storyViews => 'Zobrazenia';

  @override
  String get storyLikes => 'Páči sa mi';

  @override
  String get storyStatus => 'Stav';

  @override
  String get storyCompleted => 'Dokončené';

  @override
  String get storyOngoing => 'Prebieha';

  @override
  String get storyCopyright => 'Autorské práva';

  @override
  String get storyAllRightsReserved => 'Všetky práva vyhradené';

  @override
  String get storyTargetAudience => 'Cieľové publikum';

  @override
  String get storyGeneral => 'generál';

  @override
  String storyChapter(int num) {
    return 'Kapitola $num';
  }

  @override
  String get settingsLibrary => 'Knižnica';

  @override
  String get editorPicksManagement => 'Správa tipov redaktora';

  @override
  String get editorPicksAddList => 'Pridať zoznam';

  @override
  String get editorPicksCreateNew => 'Vytvoriť nový';

  @override
  String get editorPicksShowOnHome => 'Zobraziť na domovskej stránke';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Keď je táto funkcia vypnutá, výbery sa na domovskej stránke nezobrazia.';

  @override
  String get editorPicksNoneYet => 'Zatiaľ žiadny výber redaktorov';

  @override
  String get editorPicksGetStarted =>
      'Začnite s „Pridať zoznam“ alebo „Vytvoriť nový“';

  @override
  String get editorPicksUntitled => 'Bez názvu';

  @override
  String get editorPicksUnknown => 'Neznámy';

  @override
  String editorPicksStoryCount(int count) {
    return '$count príbehov';
  }

  @override
  String get editorPicksDeactivate => 'Deaktivovať';

  @override
  String get editorPicksActivate => 'Aktivovať';

  @override
  String get editorPicksChangePriority => 'Zmeniť prioritu';

  @override
  String get editorPicksEdit => 'Upraviť';

  @override
  String get editorPicksDeleteLabel => 'Odstrániť';

  @override
  String get editorPicksPriorityHint => 'Priorita (vyššia = horná)';

  @override
  String get editorPicksCancel => 'ZRUŠIŤ';

  @override
  String get editorPicksSave => 'ULOŽIŤ';

  @override
  String get editorPicksDeleteTitle => 'Odstrániť výber';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '„$title“ sa odstráni. si si istý?';
  }

  @override
  String get editorPicksDeleteButton => 'VYMAZAŤ';

  @override
  String get editorPicksImportPublicLists => 'Importovať verejné zoznamy';

  @override
  String get editorPicksNoPublicLists =>
      'Nenašli sa žiadne zoznamy verejných čítaní';

  @override
  String get editorPicksUnnamed => 'Nemenovaný';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator príbehy';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" pridané do tipov redaktorov!';
  }

  @override
  String get editorPicksDefaultCurator => 'Editori kódexu';

  @override
  String get editorPicksNewPickTitle => 'Nový výber redaktora';

  @override
  String get editorPicksTitleLabel => 'Názov';

  @override
  String get editorPicksTitleHint => 'Na daždivé dni...';

  @override
  String get editorPicksCuratorLabel => 'Meno editora';

  @override
  String get editorPicksCoverUrlLabel => 'Titulná webová adresa (voliteľné)';

  @override
  String get editorPicksTagsLabel => 'Značky (oddelené čiarkou)';

  @override
  String get editorPicksTagsHint => 'romantika, dobrodružstvo';

  @override
  String get editorPicksCreateButton => 'VYTVORIŤ';

  @override
  String get editorPicksCreatedSuccess => 'Nový výber vytvorený!';

  @override
  String get editorPicksEditTitle => 'Upraviť výber';

  @override
  String get editorPicksCoverUrlShort => 'Titulná adresa URL';

  @override
  String get editorPicksTagsShortLabel => 'Značky (čiarka)';

  @override
  String get editorPicksUpdateButton => 'AKTUALIZOVAŤ';

  @override
  String get editorPicksSectionTitle => 'Tipy redakcie';

  @override
  String get storyDnaTitle => 'DNA vášho príbehu';

  @override
  String get storyDnaSubtitle => 'Vaše čitateľské návyky';

  @override
  String get writerStories => 'Príbehy';

  @override
  String get writerReads => 'Číta';

  @override
  String get writerFollowers => 'Nasledovníci';

  @override
  String get searchInStories => 'Hľadaj v príbehoch...';

  @override
  String get collaboratorsTab => 'Spolupracovníci';

  @override
  String get quickActions => 'Rýchle akcie';

  @override
  String get previewAction => 'Ukážka';

  @override
  String get finishAction => 'Dokončiť';

  @override
  String get continueAction => 'Pokračovať';

  @override
  String get mapTab => 'Mapa';

  @override
  String get relationsTab => 'Vzťahy';

  @override
  String get detailedAnalysis => 'Podrobná analýza';

  @override
  String get analyticsSubtitle =>
      'Objavte výkonnosť svojho príbehu a publikum.';

  @override
  String get editMetadata => 'Upraviť metadáta';

  @override
  String get markAsCompleted => 'Označiť ako dokončené';

  @override
  String get markAsOngoing => 'Označiť ako Prebiehajúce';

  @override
  String get dangerZone => 'Nebezpečná zóna';

  @override
  String get deleteStoryPermanently => 'Odstrániť príbeh natrvalo';

  @override
  String get globalRanking => 'GLOBÁLNY REBRÍČEK';

  @override
  String get newAudioChapterTitle => 'Nová kapitola o zvuku';

  @override
  String get untitledStory => 'Bez názvu';

  @override
  String get anAuthor => 'Autor';

  @override
  String get tapToContinue => 'Pokračujte klepnutím';

  @override
  String get deleteDraft => 'Odstrániť koncept';

  @override
  String get deleteDraftConfirm =>
      'Naozaj chcete natrvalo odstrániť tento koncept?';

  @override
  String get deleteAction => 'Odstrániť';

  @override
  String get analysisTab => 'Analýza';

  @override
  String get notEnoughChaptersForAnalysis => 'Nedostatok kapitol na analýzu.';

  @override
  String get engagementScore => 'Skóre zapojenia';

  @override
  String get readingConsistency => 'Konzistentnosť čítania';

  @override
  String get chapterTransitionRate => 'Miera prechodu kapitoly (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Spravovať predplatné';

  @override
  String get mySubscribers => 'Moji odberatelia';

  @override
  String get mySubscribersDesc => 'Pozrite si svojich odberateľov';

  @override
  String get appearance => 'Vzhľad';

  @override
  String get mySubscriptionsTitle => 'Moje odbery';

  @override
  String get webVersionBeta => 'WEBOVÁ VERZIA (BETA)';

  @override
  String get webServer => 'webový server';

  @override
  String webServerRunning(String url) {
    return 'Beh: $url';
  }

  @override
  String get webServerDesc => 'Napíšte svoje príbehy z prehliadača na počítači';

  @override
  String get addressCopied => 'Adresa bola skopírovaná do schránky!';

  @override
  String get webVersionTitle => 'Webová verzia Codex';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'Webová verzia Codexu je momentálne v beta verzii a v aktívnom vývoji. Táto funkcia je k dispozícii výhradne autorom používajúcim aplikáciu.';

  @override
  String get whyWebVersion => 'Prečo webová verzia?';

  @override
  String get webFeature1 =>
      'Píšte pohodlne na veľkej obrazovke – použite širokouhlú obrazovku pracovnej plochy a úplnú klávesnicu na písanie príbehov oveľa efektívnejšie.';

  @override
  String get webFeature2 =>
      'Okamžitá synchronizácia – všetko, čo napíšete do telefónu alebo na web, sa okamžite zobrazí na inej platforme.';

  @override
  String get webFeature3 =>
      'Profesionálne skúsenosti s písaním — posuňte svoje skúsenosti s autorom na ďalšiu úroveň pomocou širšieho editora, pokročilého panela nástrojov a rozhrania prispôsobeného pracovnej ploche.';

  @override
  String get connectionInfo => 'Informácie o pripojení';

  @override
  String get connectionDesc =>
      'Otvorte vyššie uvedenú adresu v prehliadači vášho počítača. Váš telefón a počítač musia byť v rovnakej sieti Wi-Fi.';

  @override
  String get betaWarning =>
      'Niektoré funkcie môžu byť počas beta verzie obmedzené alebo sa môžu vyskytnúť neočakávané chyby. Podporuje 13 rôznych jazykov, ale môžu chýbať preklady. Vaša spätná väzba je pre nás veľmi cenná.';

  @override
  String get okButton => 'OK';

  @override
  String get themeTitle => 'Téma';

  @override
  String get themeLight => 'Svetlo';

  @override
  String get themeDark => 'Tmavý';

  @override
  String get themeSystem => 'Systém';

  @override
  String get chooseTheme => 'Vyberte tému';

  @override
  String get followDeviceSetting => 'Postupujte podľa nastavenia zariadenia';

  @override
  String get brightTheme => 'Svetlá téma';

  @override
  String get darkThemeDesc => 'Tmavá téma';

  @override
  String get wrappedTotalReadTime => 'Celkový čas čítania';

  @override
  String get wrappedReadHoursDesc => 'hodiny ponorené do príbehov';

  @override
  String get wrappedWordMarathon => 'Slovný maratón';

  @override
  String get wrappedAuthorSoul => 'Autor Soul';

  @override
  String get wrappedWordsWrittenDesc => 'slová napísané';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Najlepších $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Medzi čitateľmi Kódexu';

  @override
  String wrappedStreakDays(int days) {
    return '$days dní';
  }

  @override
  String get wrappedStreakDesc => 'písalo za sebou — úžasné!';

  @override
  String get wrappedKeepExploring => 'Pokračujte v skúmaní!';

  @override
  String get challengeYearlyBooksDesc => 'Koľko príbehov prečítate tento rok?';

  @override
  String get challengeMonthlyGenres => 'Prieskumník žánrov';

  @override
  String get challengeMonthlyGenresDesc =>
      'Prečítajte si tento mesiac príbehy rôznych žánrov';

  @override
  String get challengeNewAuthorsDesc => 'Objavte tento rok nových autorov';

  @override
  String get challengeReadingHours => 'Maratón čítania';

  @override
  String get challengeReadingHoursDesc => 'Koľko hodín budete čítať tento rok?';

  @override
  String get challengeChaptersRead => 'Kapitola Hunter';

  @override
  String get challengeChaptersReadDesc => 'Koľko kapitol dokončíte tento rok?';

  @override
  String get challengeTypeTitle1 => 'Ročný cieľ čítania';

  @override
  String get challengeTypeTitle2 => 'Prieskumník žánrov';

  @override
  String get challengeTypeTitle3 => 'Objav nového autora';

  @override
  String get challengeTypeTitle4 => 'Maratón čítania';

  @override
  String get challengeTypeTitle5 => 'Kapitola Hunter';

  @override
  String get challengeTypeDesc1 => 'čítať príbehy';

  @override
  String get challengeTypeDesc2 => 'objavovať rôzne žánre';

  @override
  String get challengeTypeDesc3 => 'objavovať nových autorov';

  @override
  String get challengeTypeDesc4 => 'hodiny čítania';

  @override
  String get challengeTypeDesc5 => 'dokončiť kapitoly';

  @override
  String get bookClubNotStarted => 'Ešte nezačaté';

  @override
  String get bookClubDefaultName => 'Knižný klub';

  @override
  String get bookClubWeek1 => '1. týždeň';

  @override
  String get challengeDefault => 'výzvou';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Píšem...';

  @override
  String get startChatConversation =>
      'Ak chcete začať konverzáciu, odošlite prvú správu.';

  @override
  String get chatBubblePost => 'Príspevok';

  @override
  String get chatBubblePostNotFound => 'Príspevok sa nenašiel';

  @override
  String get chatBubbleAnonymous => 'Anonymný';

  @override
  String get chatBubbleStory => 'Príbeh';

  @override
  String get chatBubbleRead => 'Prečítajte si';

  @override
  String get errorLoadingContent => 'Chyba pri načítavaní obsahu.';

  @override
  String get newLikeTitle => 'Nové Páči sa mi to!';

  @override
  String chapterWithNumber(int number) {
    return 'Kapitola $number';
  }

  @override
  String get nextChapter => 'ĎALŠIA KAPITOLA';

  @override
  String get prevChapter => 'PREDCHÁDZAJÚCA KAPITOLA';

  @override
  String get shareSelectedText => 'Zdieľať vybraný text';

  @override
  String get selectTextFirst => 'Najprv vyberte text';

  @override
  String get shareAsDiscussionDescription =>
      'Zdieľajte ako príspevok v diskusiách';

  @override
  String get shareStoryToFriendDescription => 'Pošlite príbeh ako správu';

  @override
  String get selectTextToShare => 'Vyberte text na zdieľanie';

  @override
  String get autoArrange => 'Automatické usporiadanie';

  @override
  String get factionPowerInfluence => 'Hodnoty moci a vplyvu';

  @override
  String get factionPower => 'Sila';

  @override
  String get factionInfluence => 'Vplyv';

  @override
  String get factionLeader => 'Vodca frakcie';

  @override
  String get factionLeaderRole => 'vedúci';

  @override
  String get factionNoLeaderSelected => 'Nie je vybratý žiadny vodca';

  @override
  String get factionNoLeader => 'Žiadny vodca';

  @override
  String get factionNoMembers =>
      'V tejto frakcii zatiaľ nie sú žiadni členovia.';

  @override
  String factionPowerPercent(String value) {
    return 'Sila frakcie: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Vplyv: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Vedúci: $name';
  }

  @override
  String get factionPowerLabel => 'Sila';

  @override
  String get factionInfluenceLabel => 'Vplyv';

  @override
  String get timelineDateLabel => 'Dátum/čas';

  @override
  String get mapLoadError => 'Mapu sa nepodarilo načítať (CORS / sieť)';

  @override
  String get mapCartographyPanel => 'KARTOGRAFICKÝ PANEL';

  @override
  String get mapAllLocations => 'Všetky miesta';

  @override
  String get mapNoLocationsFound => 'Nenašli sa žiadne miesta.';

  @override
  String get mapPinLocationType => 'Typ miesta';

  @override
  String get mapPinDefault => 'Štandardný bod';

  @override
  String get mapPinCastle => 'Hrad / Pevnosť';

  @override
  String get mapPinCity => 'Mesto / Osada';

  @override
  String get mapPinForest => 'Les / Región';

  @override
  String get mapPinDungeon => 'Dungeon / Pivnica';

  @override
  String get mapPinTemple => 'Chrám / Posvätná oblasť';

  @override
  String get relationTreeView => 'Rodokmeň';

  @override
  String get relationNetworkView => 'Vzťahová sieť';

  @override
  String generationLevel(int level) {
    return 'Generácia $level';
  }

  @override
  String get spouse => 'Manželka';

  @override
  String get siblings => 'Súrodenci';

  @override
  String get descendants => 'Potomkovia';

  @override
  String get ancestors => 'Predkovia';

  @override
  String get familyTreeTab => 'Rodokmeň';

  @override
  String get moreFamilyTrees => 'Viac';

  @override
  String get createFamilyTree => 'Vytvorte rodokmeň';

  @override
  String get familyTreeName => 'priezvisko';

  @override
  String get familyTreeNameHint => 'napr. Rodina Crawleyovcov';

  @override
  String get addFamilyMember => 'Pridať člena';

  @override
  String get editFamilyMember => 'Upraviť člena';

  @override
  String get memberName => 'Meno';

  @override
  String get memberNameHint => 'Zadajte meno osoby';

  @override
  String get relatedTo => 'Súvisiace s';

  @override
  String get relationLabelTitle => 'Vzťah';

  @override
  String get relationLabelHint => 'napr. Syn, dcéra, manželka, vnuk...';

  @override
  String get familyFounder => 'Zakladateľ rodiny';

  @override
  String get noFamilyTreesYet => 'Zatiaľ neboli vytvorené žiadne rodokmene.';

  @override
  String get noMembersYet =>
      'V tomto strome zatiaľ nie sú žiadni členovia.\nZačnite pridaním zakladateľa.';

  @override
  String get deleteFamilyTree => 'Odstrániť rodokmeň';

  @override
  String get deleteMember => 'Odstrániť člena';

  @override
  String get familyTreeDeleteConfirm =>
      'Naozaj chcete odstrániť tento rodokmeň a všetkých jeho členov?';

  @override
  String get memberDeleteConfirm => 'Naozaj chcete odstrániť tohto člena?';

  @override
  String get familyTreeCreated => 'Rodokmeň vytvorený.';

  @override
  String get selectNone => 'Žiadny (koreňový predok)';

  @override
  String get founderLabel => 'Zakladateľ';

  @override
  String get swipeUpDiscover => 'Objavte potiahnutím nahor';

  @override
  String get postSaved => 'Príspevok bol uložený!';

  @override
  String get postUnsaved => 'Príspevok bol odstránený z uloženého.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Denné prejdenie prstom doľava: $count';
  }

  @override
  String get matchEveryone => 'Všetci';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Zdieľaný záujem: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Chuť zdieľanej fikcie ✍️';

  @override
  String get authorCompatibility => 'Kompatibilita autorov ✨';

  @override
  String get itsAMatch => 'JE TO ZÁPAS! 🎉';

  @override
  String get icebreakerPrompt =>
      'Ľadoborec: Opýtajte sa ich:\n\"Čo ťa najviac inšpiruje pri písaní?\" ✍️';

  @override
  String get addBook => 'Pridať knihu';

  @override
  String get matchProfilePreviewReason => 'Náhľad profilu ✨';

  @override
  String get profileDefaultName => 'Meno';

  @override
  String get genrePsychology => 'psychológia';

  @override
  String get genrePersonalGrowth => 'Osobný rast';

  @override
  String get focusModeTitle => 'Režim zaostrenia (Pomodoro)';

  @override
  String get focusModeTooltip => 'Režim zaostrenia (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Nastavte si čas čítania a sústreďte sa. Keď vyprší čas, získate 25 XP!';

  @override
  String get focusModeComplete =>
      'Úspešne ste dokončili režim zaostrenia! Získali ste 25 XP.';

  @override
  String get focusModeCongrats => 'Gratulujem!';

  @override
  String get focusModeClose => 'Zavrieť';

  @override
  String get focusModePause => 'Pauza';

  @override
  String get focusModeResume => 'Obnoviť';

  @override
  String get focusModeStop => 'Stop';

  @override
  String get focusModeTestLabel => '10 sekúnd (testovací režim)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Min';
  }

  @override
  String get messagesTab => 'Správy';

  @override
  String get newDiscussion => 'NOVÁ DISKUSIA';

  @override
  String get filters => 'FILTRE';

  @override
  String get allPosts => 'Všetky príspevky';

  @override
  String get popularTopics => 'Populárne témy';

  @override
  String get myPosts => 'Moje príspevky';

  @override
  String get communityFeed => 'komunitný kanál';

  @override
  String get searchDiscussionsHint => 'Hľadať v diskusiách...';

  @override
  String get popupAnnouncements => 'Vyskakovacie oznámenia';

  @override
  String get popupAnnouncementsDesc =>
      'Spravujte vlastné kontextové okná s oznámením, ktoré sa používateľom zobrazujú pri spustení aplikácie a webu.';

  @override
  String get newPopupAnnouncement => 'Nové vyskakovacie oznámenie';

  @override
  String get editPopupAnnouncement => 'Upraviť oznámenie';

  @override
  String get popupTitle => 'Názov oznámenia';

  @override
  String get popupMessage => 'Oznamovacia správa';

  @override
  String get popupImageUrl => 'Banner Image URL (Optional)';

  @override
  String get popupButtonText => 'Text tlačidla';

  @override
  String get popupActionUrl => 'Odkaz na akciu (webová adresa – voliteľné)';

  @override
  String get popupActiveDays => 'Trvanie zobrazenia';

  @override
  String get popupPlatform => 'Cieľová platforma';

  @override
  String get popupAllPlatforms => 'Všetky platformy';

  @override
  String get popupOnlyMobile => 'Iba mobil';

  @override
  String get popupOnlyWeb => 'Iba Web';

  @override
  String get popupPublishNow => 'Publikovať teraz';

  @override
  String get popupAutoTranslateAll => 'Translate to All Languages';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Úspešne automaticky preložené do 13 jazykov! Check the tabs to review.';

  @override
  String get popupPreview => 'Ukážka';

  @override
  String get popupPreviewMode => 'Preview Mode (Admin Test)';

  @override
  String get popupStatistics => 'Štatistiky';

  @override
  String get popupViews => 'Zobrazenia';

  @override
  String get popupClicks => 'Kliknutia';

  @override
  String get popupCtr => 'miera prekliknutia (MP)';

  @override
  String get popupRemainingDays => 'Zostávajúce trvanie';

  @override
  String get popupUnlimited => 'Neobmedzené / neurčité';

  @override
  String get popupResetStats => 'Obnoviť štatistiku';

  @override
  String get popupDeleteConfirm => 'Naozaj chcete odstrániť tento oznam?';

  @override
  String get popupResetStatsConfirm =>
      'Naozaj chcete vynulovať štatistické počítadlá?';

  @override
  String get popupNoAnnouncements => 'No popup announcements added yet.';

  @override
  String get popupInspectNow => 'Skontrolujte teraz';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Ak sa chcete prihlásiť na odber autora a získať prístup k prémiovému obsahu, použite mobilnú aplikáciu Codex.';

  @override
  String get subscriptionRequiredNotice =>
      'Žiadosť o predplatné nie je schválená alebo aktívna.';

  @override
  String get directMessages => 'Priame správy';

  @override
  String get selectChatToStart =>
      'Ak chcete začať chatovať, vyberte konverzáciu zo zoznamu.';

  @override
  String get searchChats => 'Hľadať rozhovory alebo používateľov...';

  @override
  String get typeYourMessage => 'Napíšte správu...';

  @override
  String get onlineNow => 'Online';

  @override
  String get adminPortal => 'Správcovský portál Codex';

  @override
  String get adminPortalSubtitle =>
      'Kompletné centrum správy systému, obsahu a používateľov';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Odstrániť príbeh';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Posiela upozornenia na kvety emoji podľa jazyka zariadenia používateľov.';

  @override
  String get profilBasariylaTamamlandi => 'Profil úspešne dokončený!';

  @override
  String get yetkisizErisim => '⛔ NEOPRÁVNENÝ PRÍSTUP';

  @override
  String get yeniHikayeBaslat => 'Začať nový príbeh';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Veľký obrázok, ktorý sa zobrazí v hornej časti vášho profilu. Odporúčané: 1500 x 500 pixelov';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Oznámenie odoslané na počítanie používateľa!';

  @override
  String get buHikayeYetiskinIcerik =>
      'Tento príbeh obsahuje obsah pre dospelých.';

  @override
  String get gider => 'NÁKLAD';

  @override
  String get dugumKaydedildi => 'Uzol sa uloží.';

  @override
  String get str1Bolum => '1 epizóda';

  @override
  String get yeniBolumYaz => 'Napíšte novú kapitolu';

  @override
  String get hikayeYayinlansinMi => 'Zverejniť príbeh?';

  @override
  String get kanalBulunamadi => 'Kanál sa nenašiel.';

  @override
  String get str7Gun1Hafta => '7 dní (1 týždeň)';

  @override
  String get hataNexterror => 'Chyba: next.error';

  @override
  String get paraKazanmaSatinAlma =>
      'Zarábanie peňazí, nakupovanie a zodpovednosť';

  @override
  String get istatistiklerSifirlandi => 'Štatistiky boli resetované.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Zatiaľ žiadne komentáre.\\nPridajte komentár ako prvý!';

  @override
  String get ellerSerbestAkilliKaydirma =>
      'Inteligentné rolovanie bez použitia rúk';

  @override
  String get bolumBasligiYazin => 'Napíšte názov sekcie...';

  @override
  String get hikayeyiSil1 => 'VYMAZAŤ PRÍBEH';

  @override
  String get bosBolumEkle => 'Pridať prázdnu sekciu';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Nemôžete posielať darčeky svojmu vlastnému príbehu!';

  @override
  String get ortalamaOkumaSuresi => 'PRIEMERNÝ ČAS ČÍTANIA';

  @override
  String get kapakFotografiGuncellendi => 'Titulná fotka bola aktualizovaná!';

  @override
  String get buHikayeIcinHediye =>
      'Funkcia odosielania darčekov nie je pre tento príbeh aktívna.';

  @override
  String get henuzTartismaBulunmuyor => 'Zatiaľ tu nie sú žiadne diskusie.';

  @override
  String get girisYapmalisiniz => 'Musíte sa prihlásiť.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Čarodejník pripravil vaše dobrodružstvo!';

  @override
  String get magazaUrunIdSku => 'ID produktu obchodu (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'POSLAŤ OZNÁMENIE VŠETKÝM POUŽÍVATEĽOM';

  @override
  String get bolumleriYonet => 'Spravovať sekcie';

  @override
  String get girisYapmanizGerekiyor => 'Musíte sa prihlásiť';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Pri pridávaní uzlov sa automaticky vytvorí plán cesty.';

  @override
  String get islemYapiliyor => 'Prebieha transakcia...';

  @override
  String get ulkeDagilimi => '🌍 DISTRIBÚCIA PO KRAJINÁCH';

  @override
  String get tarihformatdatedata => 'DÁTUM: _formatDate(údaje[';

  @override
  String get metinKopyalandi => 'Text bol skopírovaný';

  @override
  String get secenekI1Orn => 'Možnosť i + 1 (napr.: Posunúť sa doľava)';

  @override
  String get profilFotografi => 'Profilová fotka';

  @override
  String get sonGuncellenen => 'Posledná aktualizácia';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'Zvukový súbor bol úspešne odovzdaný.';

  @override
  String get buyut => 'zväčšiť';

  @override
  String get hikayeBasariylaSilindi => 'Príbeh bol úspešne odstránený.';

  @override
  String get henuzKullaniciDilVerisi =>
      'Zatiaľ neexistujú žiadne údaje o jazyku používateľa.';

  @override
  String get codexYoneticiKonsolu => 'Správcovská konzola Codex';

  @override
  String get str30Gun1Ay => '30 dní (1 mesiac)';

  @override
  String get sesEsleme => 'Voice Matching';

  @override
  String get pleaseSelectAChannel => 'Vyberte obrázok kanála';

  @override
  String get coinMiktari => 'MNOŽSTVO MINCE';

  @override
  String get siralamayiGuncelle => 'Aktualizovať hodnotenie';

  @override
  String get str2026CodexTumHaklari => '© Kódex 2026. Všetky práva vyhradené.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Váš hlas bol úspešne zaregistrovaný! Osud príbehu sa určuje.';

  @override
  String get gelir => 'PRÍJEM';

  @override
  String get birMesajYazinGondermek =>
      'Napíšte správu... (Enter pre odoslanie, Shift+Enter pre nový riadok)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Spravujte zabezpečenie svojho účtu a používateľské preferencie.';

  @override
  String get profilFotografiGuncellendi =>
      'Profilová fotka bola aktualizovaná!';

  @override
  String get profiliGor => 'Pozrite si Profil';

  @override
  String get gelismisOzellikler => 'POKROČILÉ FUNKCIE';

  @override
  String get sekmeBulunamadi => 'Karta sa nenašla';

  @override
  String get appleGirisHatasiE => 'Chyba prihlásenia do Apple: e';

  @override
  String get profiliGoruntule => 'Zobraziť profil';

  @override
  String get detayIcinTikla => 'Kliknutím zobrazíte podrobnosti';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Zapnite/vypnite funkcie AI pre všetkých používateľov.';

  @override
  String get str1BuradanBasla => '1. ZAČNITE TU';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Naozaj sa chcete odhlásiť zo svojho účtu?';

  @override
  String get ornekAlintiEkle => '🎲 Pridajte vzorovú cenovú ponuku';

  @override
  String get str3Gun => '3 dni';

  @override
  String get hikayeDallanmaHaritasi => 'Mapa vetvenia príbehu';

  @override
  String get enCokOkunan10 => '10 najčítanejších príbehov';

  @override
  String get yazarVeyaKullaniciAra => 'Vyhľadať autora alebo používateľa...';

  @override
  String get buyuMaceraOkulVe =>
      'Mágia, dobrodružstvo, škola a pohlcujúce vesmíry';

  @override
  String get ornCodex32Buyuk => 'Príklad: Hlavná aktualizácia Codex 3.2!';

  @override
  String get yeniBolumOlusturVe => 'Vytvorte a pripojte nový oddiel';

  @override
  String get otomatikTaslakOlusturur => 'Automaticky vytvára koncepty';

  @override
  String get yorumunuzuYazin => 'Napíšte svoj komentár...';

  @override
  String get lutfenBirHikayeSecin => 'Vyberte príbeh.';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'Publikovať ako platený príbeh';

  @override
  String get degistir => 'Zmeniť';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Oznámenie odoslané na počítanie používateľov v jazykoch[selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi =>
      'Nenašli sa žiadne súbory na prehrávanie';

  @override
  String get yoneticiPaneliniAc => 'Otvorte panel správcu';

  @override
  String get siralama => 'Usporiadanie';

  @override
  String get henuzMesajinizYok => 'Zatiaľ nemáte žiadne správy';

  @override
  String get str10801620Onerilir => 'Odporúčané rozlíšenie 1080 × 1620';

  @override
  String get okumaHizi => 'Rýchlosť čítania';

  @override
  String get lutfenEnAzBir =>
      'Vyplňte názov a text oznámenia aspoň v jednom jazyku.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Odkaz na sprostredkovanie (webová adresa – spoločná pre všetky jazyky)';

  @override
  String get str14Gun2Hafta => '14 dní (2 týždne)';

  @override
  String get str10Bolum => '10 epizód';

  @override
  String get henuzCinsiyetVerisiBulunmuyor =>
      'Zatiaľ neexistujú žiadne údaje o pohlaví.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Pravidlá platformy, podmienky používania a zásady ochrany osobných údajov.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Kruhový avatar, ktorý sa zobrazí vo vašich príbehoch a komentároch.';

  @override
  String get sehirDagilimi => '🏙️ MESTSKÁ DISTRIBÚCIA';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Odošle upozornenie všetkým používateľom.';

  @override
  String get tumHayaletVerileriSiler =>
      'Vymaže všetky duchovné údaje a synchronizuje počítadlá so skutočnými údajmi.';

  @override
  String get altin => 'Zlato';

  @override
  String get enCokBegenilen => 'Najobľúbenejšie';

  @override
  String get magazaUrunId => 'ID PRODUKTU PRE OBCHODU';

  @override
  String get enFazla2Secenek => 'Maximálne 2 možnosti';

  @override
  String get kisaBirAltNot =>
      'Môžete pridať krátku poznámku pod čiarou alebo kontext.';

  @override
  String get kapakResmiSec => 'Vyberte možnosť Titulný obrázok';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Text oznámenia, ktorý sa zobrazí používateľom...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Naozaj chcete odstrániť túto sekciu? Túto akciu nie je možné vrátiť späť.';

  @override
  String get nasilYapilir => 'Ako na to?';

  @override
  String get dileOzelBildirim => 'OZNÁMENIE ŠPECIFICKÉ PRE JAZYK';

  @override
  String get fotografYuklenemediE => 'Nepodarilo sa načítať fotografiu: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Bola vytvorená a prepojená nová sekcia: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Na kanál zatiaľ neboli odoslané žiadne správy.';

  @override
  String get ozelBirArkaPlan =>
      'Nahrajte vlastnú fotografiu pozadia alebo prispôsobte farebné prechody.';

  @override
  String get yeniDuyuru => 'NOVÉ OZNÁMENIE';

  @override
  String get str90Gun3Ay => '90 dní (3 mesiace)';

  @override
  String get duyuruSilindi => 'Oznámenie bolo vymazané.';

  @override
  String get hataSnapshoterror => 'Chyba: snapshot.error';

  @override
  String get yorumGonderilemedi => 'Komentár sa nepodarilo odoslať.';

  @override
  String get duyuruyuSil => 'Odstrániť oznámenie';

  @override
  String get buHikayeyeIlkYorumu => 'Buďte prvý, kto okomentuje tento príbeh!';

  @override
  String get ilkBolumuYaz => 'Napíšte prvú kapitolu';

  @override
  String get gelismisDuzenleyici => 'Pokročilý editor';

  @override
  String get bildirimIcerigi => 'Obsah upozornenia';

  @override
  String get bolumBasligi => 'Názov sekcie...';

  @override
  String get buHikayeninTelifHaklari =>
      'Autorské práva na tento príbeh patria mne.';

  @override
  String get coinMiktari1 => 'Množstvo mincí';

  @override
  String get sesEslemeleriKaydedildi => 'Hlasové zhody zaznamenané!';

  @override
  String get str3YazarNotuAciklama => '3. Poznámka autora / popis (voliteľné)';

  @override
  String get kirpBaslangic => 'Trim Start';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Zarábajte peniaze zo svojich diel, zvýšte si status autora a zúčastňujte sa podujatí.';

  @override
  String get enCokOkunan => 'Najčítanejšie';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Viacjazyčné vyskakovacie oznámenie bolo úspešne zverejnené!';

  @override
  String get sesliOkumaTts => 'Čítať nahlas (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (currencySym)';

  @override
  String get onizleTest => 'Ukážka (test)';

  @override
  String get ceviriHatasiE => 'Chyba prekladu: e';

  @override
  String get hataE => 'Chyba: e';

  @override
  String get sesDosyasiSecilirkenHata => 'Chyba pri výbere zvukového súboru: e';

  @override
  String get konumAlinamadiE => 'Nepodarilo sa získať polohu: e';

  @override
  String get kayitSirasiVerileriniOnarir => 'Opravy ukladajú sekvenčné údaje.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Úspešne doručené všetkým používateľom.';

  @override
  String get anaSayfayaDon => 'Návrat na domovskú stránku';

  @override
  String get yeniSohbetBaslat => 'Začať nový rozhovor';

  @override
  String get satis => 'PREDAJ';

  @override
  String get vazgec => 'Zrušiť';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Napíšte pútavú vetu alebo citát, ktorý upúta pozornosť čitateľov.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Inovujte a získajte zážitok bez reklám, exkluzívne epizódy a ďalšie.';

  @override
  String get koleksiyonAdi => 'Názov zbierky...';

  @override
  String get yeniYorum => 'Nový komentár';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Váš príbeh bude viditeľný pre čitateľov. Chcete pokračovať?';

  @override
  String get kucult => 'znížiť';

  @override
  String get sistemOnarildiResult => '✅ Systém opravený: výsledok[';

  @override
  String get topluSistemMesaji => 'Hromadná systémová správa';

  @override
  String get str365Gun1Yil => '365 dní (1 rok)';

  @override
  String get burasiHenuzBaglanmadi => 'Toto miesto ešte nie je pripojené!';

  @override
  String get dileOzelTopluBildirim =>
      'Hromadné oznámenie špecifické pre daný jazyk';

  @override
  String get mesajIcerigi => 'Obsah správy';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Epizódy, ktoré si môžete vypočuť od majstrovských hlasových hercov';

  @override
  String get ayarlarYakindaEklenecek => 'Nastavenia budú pridané čoskoro';

  @override
  String get simdiYukselt => 'AKTUALIZOVAŤ TERAZ';

  @override
  String get yorumBegenisi => 'Komentovať Páči sa mi';

  @override
  String get oynatmaHatasiE => 'Chyba prehrávania: e';

  @override
  String get gorselAfisUrlIstege =>
      'Webová adresa obrázka / bannera (voliteľné – bežné)';

  @override
  String get hemenBaslayalim => 'Začnime hneď!';

  @override
  String get gecersizGorselUrl => '⚠️ Neplatná adresa URL obrázka';

  @override
  String get ileri => 'Vpred';

  @override
  String get gumus => 'Strieborná';

  @override
  String get yazarlar => 'Autori';

  @override
  String get siteyeDon => 'Návrat na stránku';

  @override
  String get destekYaniti => 'Odpoveď podpory';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'Zdieľajte citáty v informačnom kanáli objavov';

  @override
  String get str1HikayeBaglantisiIstege => '1. Odkaz na príbeh (voliteľné)';

  @override
  String get usernameStreakGunSeri => '@username • 🔥 streak day serial • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Automaticky sa obnovuje mesačne';

  @override
  String get ornIncele => 'Príklad: Recenzia';

  @override
  String get yetiskinIcerik18 => 'Obsah pre dospelých (18+)';

  @override
  String get yorumunuzGonderildi => 'Váš komentár bol odoslaný!';

  @override
  String get baskaBirHikayedenIlham => 'Inšpirované iným príbehom';

  @override
  String get baslikVeIcerikBos => 'Názov a obsah nemôžu byť prázdne!';

  @override
  String get lutfenOnceBirDilde =>
      'Najprv napíšte názov a správu v jednom jazyku a potom automaticky preložte.';

  @override
  String get herkeseGonder => 'POSLAŤ VŠETKÝM';

  @override
  String get kapakFotografi => 'Titulná fotografia';

  @override
  String get cikar => 'ZÁUJEM';

  @override
  String get henuzYasVerisiBulunmuyor =>
      'Zatiaľ neexistujú žiadne údaje o veku.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Názov (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => 'Zadajte citát alebo text upútavky.';

  @override
  String get mesajiniz => 'Vaša správa...';

  @override
  String get hataOlustuE => 'Vyskytla sa chyba: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Upozornenia sa odosielajú...';

  @override
  String get yalnizcaCodex => 'iba kódex';

  @override
  String get toplulugunEnCokOkudugu =>
      'Príbehy, ktoré komunita najviac číta a o ktorých sa rozpráva';

  @override
  String get ortakliktanCikar => 'Ukončite partnerstvo';

  @override
  String get bolumKaydedildi => 'Epizóda zaznamenaná';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Prístup k nástrojom na správu systému, moderovanie, financie a predvádzanie.';

  @override
  String get alintilandi => 'Citované';

  @override
  String get dahaFazlaGor => 'Zobraziť viac';

  @override
  String get sihirbazlaBaslaGiris2 => 'Začnite so sprievodcom (úvod + 2 konce)';

  @override
  String get str1Gun => '1 deň';

  @override
  String get gorselGonder => 'Odoslať obrázok';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'NEEXISTUJÚ ŽIADNE ŽIADNE APLIKÁCIE NA PREDPLATNÉ.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Audio príbehy a príbehy';

  @override
  String get bolumSilindi => 'Sekcia bola odstránená';

  @override
  String get ornHarikaHaber => 'Príklad: Skvelé správy! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Podrobne svoj príbeh a zdieľajte ho so svetom';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Objavujte, píšte a zdieľajte svoje príbehy.';

  @override
  String get hikayeyiGoruntule => 'Zobraziť príbeh';

  @override
  String get bildirimBasligi => 'Názov oznámenia';

  @override
  String get ornYeniBolumYayinlandi =>
      'Príklad: Nová epizóda bola vydaná, prečítajte si ju teraz! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Noví žiari spisovatelia komunity';

  @override
  String get silinecek => 'Bude vymazaný';

  @override
  String get buPaneleErismekIcin =>
      'Pre prístup k tomuto panelu sa musíte prihlásiť.';

  @override
  String get str2AlintiTeaserMetni => '2. Text citácie a upútavky';

  @override
  String get henuzAktifOkurVerisi =>
      'Zatiaľ nie sú k dispozícii žiadne aktívne údaje o čítačke.';

  @override
  String get tirnakIcineAl => '❝ Uveďte ho do úvodzoviek';

  @override
  String get ornBolum4 => 'Príklad: Kapitola 4';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ Viacjazyčné oznámenie aktualizované!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ Počet aktualizovaných používateľov, opravený chýbajúci profil!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Skryté perly s vysokým skóre, ktoré čakajú na objavenie';

  @override
  String get fiyat => 'CENA (\\)';

  @override
  String get kirpBitisSil => 'Orezať koniec (vymazať)';

  @override
  String get kapsamliSistemOnarimi => 'Komplexná oprava systému';

  @override
  String get romanVeyaOykuKurgusu => 'Vytvorte román alebo poviedku';

  @override
  String get str4GorselDegradeTasarimi => '4. Vizuálny a gradientný dizajn';

  @override
  String get henuzBolumEklenmemis => 'Zatiaľ neboli pridané žiadne kapitoly.';

  @override
  String get lutfenBirAlintiVeya1 =>
      'Prosím napíšte cenovú ponuku alebo inzerát.';

  @override
  String get teaserPaylas => 'Zdieľať upútavku';

  @override
  String get monetizationAndResponsibilities =>
      'Zarábanie peňazí, nakupovanie a zodpovednosť';

  @override
  String get voiceMappingsSaved => 'Hlasové zhody zaznamenané!';

  @override
  String get storyLinkOptional => '1. Odkaz na príbeh (voliteľné)';

  @override
  String get quoteTeaserTextTitle => '2. Text citácie a upútavky';

  @override
  String get writeCatchySentenceOrQuote =>
      'Napíšte pútavú vetu alebo citát, ktorý upúta pozornosť čitateľov.';

  @override
  String get authorNoteOptional => '3. Poznámka autora / popis (voliteľné)';

  @override
  String get addShortNoteOrContext =>
      'Môžete pridať krátku poznámku pod čiarou alebo kontext.';

  @override
  String get imageAndGradientDesign => '4. Vizuálny a gradientný dizajn';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Nahrajte vlastnú fotografiu pozadia alebo prispôsobte farebné prechody.';

  @override
  String get copyrightBelongsToMe =>
      'Autorské práva na tento príbeh patria mne.';

  @override
  String get matureContent18 => 'Obsah pre dospelých (18+)';

  @override
  String get storyContainsMatureContent =>
      'Tento príbeh obsahuje obsah pre dospelých.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Exkluzívna séria, ktorú si môžete prečítať iba na Codexe';

  @override
  String get mostReadAndDiscussedStories =>
      'Príbehy, ktoré komunita najviac číta a o ktorých sa rozpráva';

  @override
  String get top10ReadStories => '10 najčítanejších príbehov';

  @override
  String get audioStoriesAndNarrations => '🎙️ Audio príbehy a príbehy';

  @override
  String get episodesNarratedByMasters =>
      'Epizódy, ktoré si môžete vypočuť od majstrovských hlasových hercov';

  @override
  String get magicAdventureSchoolUniverses =>
      'Mágia, dobrodružstvo, škola a pohlcujúce vesmíry';

  @override
  String get newShiningAuthorsOfCommunity => 'Noví žiari spisovatelia komunity';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Skryté perly s vysokým skóre, ktoré čakajú na objavenie';

  @override
  String get manageAccountSecurityPreferences =>
      'Spravujte zabezpečenie svojho účtu a používateľské preferencie.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Zarábajte peniaze zo svojich diel, zvýšte si status autora a zúčastňujte sa podujatí.';

  @override
  String get platformRulesTermsPrivacy =>
      'Pravidlá platformy, podmienky používania a zásady ochrany osobných údajov.';

  @override
  String get accessAdminToolsAndFinance =>
      'Prístup k nástrojom na správu systému, moderovanie, financie a predvádzanie.';

  @override
  String get startNewStory => 'Začať nový príbeh';

  @override
  String get createNovelOrStoryPlot => 'Vytvorte román alebo poviedku';

  @override
  String get shareQuoteInExploreFeed =>
      'Zdieľajte citáty v informačnom kanáli objavov';

  @override
  String get supportReply => 'Odpoveď podpory';

  @override
  String get invalidImageUrlWarning => '⚠️ Neplatná adresa URL obrázka';

  @override
  String get incomeHeader => 'PRÍJEM';

  @override
  String get expenseHeader => 'IDE';

  @override
  String get salesHeader => 'PREDAJ';

  @override
  String get bulkSystemMessage => 'Hromadná systémová správa';

  @override
  String get sendsNotificationToAllUsers =>
      'Odošle upozornenie všetkým používateľom.';

  @override
  String get languageSpecificBulkNotification =>
      'Hromadné oznámenie špecifické pre daný jazyk';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Posiela upozornenia na kvety emoji podľa jazyka zariadenia používateľov.';

  @override
  String get updateRankings => 'Aktualizovať hodnotenie';

  @override
  String get repairsRecordOrderData => 'Opravy ukladajú sekvenčné údaje.';

  @override
  String get comprehensiveSystemRepair => 'Komplexná oprava systému';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Vymaže všetky duchovné údaje a synchronizuje počítadlá so skutočnými údajmi.';

  @override
  String get coverPhotoLabel => 'Titulná fotografia';

  @override
  String get coverPhotoDesc =>
      'Veľký obrázok, ktorý sa zobrazí v hornej časti vášho profilu. Odporúčané: 1500 x 500 pixelov';

  @override
  String get profilePhotoLabel => 'Profilová fotka';

  @override
  String get profilePhotoDesc =>
      'Kruhový avatar, ktorý sa zobrazí vo vašich príbehoch a komentároch.';

  @override
  String get silverTier => 'striebro';

  @override
  String get goldTier => 'zlato';

  @override
  String get payAction => 'ZAPLATIŤ';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Túto akciu nie je možné vrátiť späť. Váš príbeh, jeho kapitoly a postavy sú úplne vymazané.';

  @override
  String get sendAction => 'ODOSLAŤ';

  @override
  String get quotedLabel => 'Citované';

  @override
  String get likesLabel => 'ako';

  @override
  String get commentLikesLabel => 'Komentovať Páči sa mi';

  @override
  String get newReplyLabel => 'Nová odpoveď';

  @override
  String get chaptersHeader => 'SEKCIE';

  @override
  String get appearanceHeader => 'ZOBRAZIŤ';

  @override
  String get libraryNav => 'knižnica';

  @override
  String get evetOkumaEkraninda => 'Áno! Na obrazovke čítania';

  @override
  String get epikDunyalar => 'Epické svety';

  @override
  String get kaldiginYerdenDevamEt => 'Pokračujte tam, kde ste skončili';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Čas bol ilúzia; Boli sme dve duše stratené v tej ilúzii.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Ak chcete upraviť nastavenia cien, musíte najprv publikovať platené pôvodné dielo z autorského portálu.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Možno ho budete musieť získať z hlavnej obrazovky alebo jednoducho z hlavnej obrazovky';

  @override
  String get sifremiUnuttum => 'Zabudli ste heslo?';

  @override
  String get kalbimeDanisirim => 'konzultujem svoje srdce';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World je špeciálna sekcia, ktorá vám umožňuje podrobne popísať vesmír príbehu. Má tri karty:\\n\\n• Postavy: Profily, charakteristiky a vzťahy postáv v príbehu.\\n• Svet a slovník: Pojmy, miesta a koncepty špecifické pre príbeh.\\n• Časová os: Chronologické poradie udalostí v príbehu.\\n\\nNa stránke s podrobnosťami príbehu.';

  @override
  String get tartismaCodex => 'Diskusia - Kódex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount kapitola';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Chyba odznaku autorstva: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'METRIKY VÝKONU';

  @override
  String get hikayeDiliniSecin => 'Vyberte jazyk príbehu';

  @override
  String get maceraVeKesif => 'Dobrodružstvo a objavovanie';

  @override
  String get baglanmadi => 'Nepripojené!';

  @override
  String get islemIptalEdildi => 'Transakcia bola zrušená.';

  @override
  String get googlePlayStoreGuvenli => 'Bezpečná platba v obchode Google Play';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Registrovaný užívateľ';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Čas ukončenia musí byť pred začiatkom!';

  @override
  String get kuslar => 'vtákov';

  @override
  String get ispanya => 'Španielsko';

  @override
  String get ctrOrani => 'Miera prekliknutia';

  @override
  String get premium => 'Premium\\';

  @override
  String get hizliGecildi => 'BOLO RÝCHLE';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Odomknite pomocou $coinCost mincí';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Pridané: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Chyba obslužného programu správy na pozadí: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'Zľava na hromadný nákup (celá kniha)';

  @override
  String get aytugCan => 'Aytug Can';

  @override
  String get empatiVeSefkat => 'Empatia a súcit';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Nedostatok prostriedkov alebo sa vyskytla chyba.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Vytvorte túto sekciu iba pre svojich odberateľov.';

  @override
  String get codexCoinPackage => 'Kódexový balíček mincí';

  @override
  String get muzikZatenCaliyor => 'Hudba už hrá.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 Ladenie ProfileCheckWrapper: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Správy o predaji';

  @override
  String get subscriptionpricecoins => 'predplatnéPriceCoins';

  @override
  String get goToProfileSettings =>
      'Ak chcete prepínať medzi turečtinou, angličtinou a ďalšími podporovanými jazykmi, prejdite do časti Profil > Nastavenia > Jazyk.';

  @override
  String get hakkimizda => 'O nás';

  @override
  String get kategori => 'Kategória';

  @override
  String get guvendigimInsanlaraSorarim => 'Pýtam sa ľudí, ktorým dôverujem';

  @override
  String get kalpCarpintisi => 'Búšenie srdca';

  @override
  String get sistemTemaAyarlari => 'Nastavenia systému a motívu';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Rýchlosť';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee mince';
  }

  @override
  String get butonuylaErisebilirsiniz =>
      'Dostanete sa k nemu pomocou tlačidla.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Ak e-mail nevidíte vo svojej doručenej pošte, skontrolujte si priečinok **Spam**.';

  @override
  String diffindaysgOnce(Object diff) {
    return 'Pred $diff.inDaysg';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Akú zbraň by ste si vybrali v boji?';

  @override
  String get insanSesiniOnPlana => 'Dáva do popredia ľudský hlas';

  @override
  String get ilkHikayeniziOlusturmakIcin =>
      'Ak chcete vytvoriť svoj prvý príbeh';

  @override
  String get aylikAbonelik => 'mesačné predplatné';

  @override
  String get gonderiniYenidenPaylasti => '] opäť zdieľal váš príspevok.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Chyba populárneho streamu: $e';
  }

  @override
  String get istatistiklerPerformans => 'Štatistika a výkon';

  @override
  String get butonunuKullanin => 'Použite tlačidlo.';

  @override
  String get morRuya => 'Fialový sen';

  @override
  String get ruyalarindaNeGorursun => 'Čo vidíš vo svojich snoch?';

  @override
  String get liderBenYonetirim => 'Vodca — vediem';

  @override
  String get studyoYankisi => 'Štúdio Echo';

  @override
  String get yazarinMelekYatirimcisiOl =>
      'Staňte sa Autorovým anjelom Investorom';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex Coins pripísaných na váš účet automaticky každý mesiac.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'K svojim upozorneniam sa dostanete cez ikonu zvončeka v hornej lište. Budete dostávať upozornenia na udalosti, ako sú noví sledovatelia, označenia páči sa mi epizódy, komentáre a zápasy.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Začnite písať svoje kapitoly výberom jedného z formátov. Svoj text môžete formátovať pomocou pokročilého editora formátovaného textu.';

  @override
  String get baskalariniKorumayaCalisirim => 'Snažím sa chrániť ostatných';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Túto časť príbehu ste ešte nenapísali...';

  @override
  String get digerBelirtilmemis => 'Iné / Nešpecifikované';

  @override
  String get hikayeTamamlandiMi => 'Je príbeh dokončený?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Chyba pri načítavaní profilu: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Svoj účet môžete natrvalo odstrániť v časti Profil > Nastavenia > Správa účtu. Na vymazanie je potrebné overenie hesla. Táto akcia je nevratná a všetky vaše príbehy, komentáre a údaje budú natrvalo odstránené.';

  @override
  String get abonelikBasarili => 'Predplatné bolo úspešné!';

  @override
  String get esi => 'manželka';

  @override
  String get sirlar => 'tajomstvá';

  @override
  String get enKaliteliGorunumIcin =>
      'Pre najlepšiu kvalitu zobrazenia odporúčame zvoliť obrázok s pomerom strán 1:1 (štvorec) a veľkosťou aspoň 1080x1080px.';

  @override
  String get rusca => '🇷🇺 ruština (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'Stručný popis (zhrnutie / reklama)';

  @override
  String get kalkisaSonOnSaniye =>
      'Desať sekúnd do vzletu. Neobzrel som sa späť, kým sa svet nestal malou modrou bodkou pod ním. Boli sme poslední nažive.';

  @override
  String get ogle => 'poludnie';

  @override
  String get eserUcretlendirmesi => 'Cena práce';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.zostávajúce dni dní';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'NIE JE NIKDE PRIPOJENÉ (vyberte klepnutím)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Angel Investors of the Story (Boss Wall)';

  @override
  String get yonetimPaneli => 'Panel správy';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'Overovací e-mail bol odoslaný znova. Skontrolujte si doručenú poštu.';

  @override
  String get yeniProfilCercevenAktif => 'Váš nový profilový rám je aktívny!';

  @override
  String get karanlikOrmanaDogruKossun =>
      'Nechajte ho bežať smerom k tmavému lesu';

  @override
  String get yasSiniri => 'Veková hranica';

  @override
  String get kategori1 => 'KATEGÓRIA *';

  @override
  String get seftali => '🍑 Broskyňa';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'úspešný';

  @override
  String get ispanyolcaEs => 'španielčina (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Všetky reklamy sú odstránené, neprerušovaný zážitok z čítania.';

  @override
  String get ortalamaOkunmaHikaye => 'PRIEMERNÉ ČÍTANIE / ROZPRÁVKY';

  @override
  String get derinSulardaGecenBir => 'Boj o prežitie v hlbokých vodách.';

  @override
  String get cevrimici => ') • Online';

  @override
  String get gecmistenSil => 'Odstrániť z histórie';

  @override
  String get sosyalMedyaBaglantilar => 'Sociálne médiá a odkazy';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle vysiela naživo! Začnite čítať teraz.';
  }

  @override
  String get userProfileSynced => '👤 Používateľský profil bol synchronizovaný';

  @override
  String get kapakResmi => 'TITULNÝ OBRÁZOK';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Profil - Kódex';
  }

  @override
  String get yazili => 'napísané';

  @override
  String get tartismaKonusu => 'Téma diskusie';

  @override
  String get googlePlayUzerinden => 'cez Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Vypočujte si $widget.storyTitle - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount hromadná zľava';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'odseky.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Názov príbehu';

  @override
  String get hizSpeed => 'Rýchlosť';

  @override
  String get yeniMesajYaz => 'Napíšte novú správu';

  @override
  String get yildizTozuGunlukleri => 'Kroniky hviezdneho prachu';

  @override
  String get affederimHerkesHataYapar => 'Prepáčte, každý robí chyby';

  @override
  String get topluBildirimGonder => 'POSLAŤ HROMADNÉ OZNÁMENIE';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Tajomný ostrov: Prvý krok';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Udelené povolenie na oznamovanie!';

  @override
  String get magarayaSaklan => 'skryť sa v jaskyni';

  @override
  String get arabic1 => 'arabčina';

  @override
  String get kitapOkurArastirmaYaparim => 'Čítam knihy a robím výskum.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Mince / kapitola';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount (zobrazenia) Zobrazenia';
  }

  @override
  String get earnedcoins => 'zarobené mince';

  @override
  String get birHikayeninDetaySayfasinda => 'Na stránke podrobností príbehu';

  @override
  String get arkadaslarimlaVakitGeciririm => 'Trávim čas so svojimi priateľmi';

  @override
  String get geriBildirimlerIletisim => 'Spätná väzba a kontakt';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Mesačný poplatok za predplatné (minca kódu):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Chyba odstránenia hromadného upozornenia (niektoré už mohli byť odstránené): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Kliknutím na tlačidlo môžete vytvoriť nový príbeh. Pridajte do svojho príbehu názov, titulný obrázok, kategóriu, štítky a informácie o postave. Potom';

  @override
  String get satinAlmalarGeriYukleniyor => 'Obnovujú sa nákupy...';

  @override
  String get bolumlerHalinde => 'v sekciách';

  @override
  String get okumaEkranininAltKismindaki =>
      'Epizódu môžete komentovať kliknutím na ikonu komentára v spodnej časti obrazovky čítania. Môžete tiež vybrať odsek v texte a nechať vložený komentár priamo k tejto časti.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Chyba pri synchronizácii používateľského profilu: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Chyba štatistiky tichej synchronizácie: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Týždenný rebríček';

  @override
  String get toplamBegeni => 'Celkový počet hodnotení Páči sa mi';

  @override
  String get okuyucuSeviyeGruplariRpg => 'SKUPINY NA ÚROVNI ČITATEĽOV (RPG)';

  @override
  String get ingilizceEn => 'angličtina (EN)';

  @override
  String get dunyayiDegistirenBirBulusla => 'S vynálezom, ktorý zmenil svet';

  @override
  String get mutluDonus => 'Šťastný návrat';

  @override
  String get terkSayisi => 'Počet vypadnutí';

  @override
  String get karanlikSular => 'Temné vody';

  @override
  String get studyoMikseri => 'Štúdiový mixér';

  @override
  String get golgeSehir => 'Tieňové mesto';

  @override
  String get hikayeBasariylaYayinlandi => 'Príbeh bol úspešne zverejnený!';

  @override
  String get zirveOdakClimax => 'SUMMIT FOCUS (CLIMAX)';

  @override
  String get okumayaHazirMisin => 'Ste pripravení čítať?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Pridajte spoluautorov, s ktorými môžete napísať alebo upraviť svoj príbeh.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Zmeny používateľského mena sú obmedzené. Po $days si môžete vybrať nové meno.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'Stal som sa ]! Ktorá ste postava? #Codex';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Keď som stál na poslednom okraji vesmíru, nebolo už nič, na čo by som sa mohol obzerať.';

  @override
  String get kitaplar => 'KNIHY';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Používateľský profil uložený vo vyrovnávacej pamäti: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin je virtuálna mena v aplikácii. Môžete zarábať nasledujúcimi spôsobmi:\\n\\n• Denné prihlasovanie\\n• Čítanie príbehov\\n• Komentovanie\\n• Získavanie odznakov s úspechmi\\n• Vysoké umiestnenie vo výsledkovej tabuľke\\n\\nAj Obchod s mincami\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Kliknutím na ikonu môžete autorovi poslať tip na mince. Je to skvelý spôsob, ako podporiť autora.';

  @override
  String get tumVerileriToplarim => 'Zhromažďujem všetky údaje';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match je sociálna funkcia, ktorá vám umožňuje spojiť sa s ostatnými čitateľmi s podobným čitateľským vkusom. Pomocou poťahovacieho rozhrania podobného Tinderu môžete dať like alebo odovzdať ostatným používateľom. Ak dôjde k vzájomnému lajku, budete spárovaní a môžete začať chat priamo. Pomocou nastavení filtra môžete určiť preferovaný žáner a jazykové kritériá.';

  @override
  String get populer => 'POPULÁRNY';

  @override
  String get dunya => 'sveta';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Zatiaľ ste nepridali rozhodnutie čitateľa.\\nMôžete pridať maximálne 2 rôzne spôsoby.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Nepodarilo sa vytvoriť audioprehrávač: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Predplatné sa spravuje prostredníctvom služby Google Play. Automaticky sa obnoví, pokiaľ nezrušíte aspoň 24 hodín pred dátumom vypršania platnosti.';

  @override
  String get buyu => 'mágia';

  @override
  String get yuksekOnemliBildirimler => 'Veľmi dôležité upozornenia';

  @override
  String get isimsiz => 'Bez názvu';

  @override
  String get belcika => 'Belgicko';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Ceny boli úspešne aktualizované! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Odošlite odozvu e-mailom. Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) a kliknite Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Vyberte Farba prechodu';

  @override
  String get yazardanOzel => '📖 Špeciálne od autora';

  @override
  String get ozelLinkUrlHttps => 'Webová adresa vlastného odkazu (https://...)';

  @override
  String get etiketler => 'ZNAČKY';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Opravený systém: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Okamžite začnem konať';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Chyba vyhľadávania príbehu: $e';
  }

  @override
  String get bildirim => 'oznámenie';

  @override
  String get hayattaEnOnemliDegerin =>
      'Aká je tvoja najdôležitejšia hodnota v živote?';

  @override
  String get buBolumSadeceYazarin =>
      'Táto sekcia je exkluzívna len pre autorov autorov. Ak si ju chcete prečítať, musíte sa prihlásiť na odber autora.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] odpovedal na komentár: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'ikonu na obrazovke čítania, aby ste autorovi poslali tip na mince. to\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'E-mail ešte nebol overený. Kliknite na odkaz v doručenej pošte.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Uveďte a spravujte používateľov, ktorých ste zablokovali.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Nemohla som z neho spustiť oči. Boli sme len my dvaja v daždi a akoby sa zastavil čas.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio je profesionálny nástroj, ktorý vám umožní zaznamenať váš príbeh so zvukom. Môžete nahrávať zvuk, pozastaviť ho, pridávať značky, upravovať rýchlosť a upravovať záznam. Zaznamenané zvuky je možné pridať k častiam vášho príbehu ako hlasové rozprávanie.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Nepodarilo sa odoslať e-mail na obnovenie:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Chyba: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'Hotovo!';

  @override
  String get instagramKullaniciAdi => 'Používateľské meno na Instagrame';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar e-mail tiež overiť';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Správa prijatá na pozadí: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Chyba pri vytváraní četu: Nenašli sa žiadne údaje používateľa';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- dátum narodenia=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Len zvukový doplnok sa nenašiel: $e';
  }

  @override
  String get profildekiKanalAdi => 'Názov kanála v profile';

  @override
  String get yonet => 'Spravovať';

  @override
  String get yazarAdiVeyaKullanici =>
      'Zadajte meno autora alebo meno používateľa';

  @override
  String get hikayeAyarlariMetaVerileri => 'Nastavenia a metadáta príbehu';

  @override
  String get toplulukGundemi => 'agendy Spoločenstva';

  @override
  String get userProfileSynced1 => '✅ Používateľský profil bol synchronizovaný';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Chyba vyhľadávania argumentov: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Ak je váš príbeh dokončený, zapnite túto možnosť.';

  @override
  String countKullanici(int count, String pct) {
    return '$count používateľov (%$count)';
  }

  @override
  String get caylak => 'nováčik';

  @override
  String get baslangicSecildiIlerletip => 'Zvolený štart. vopred';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Po potvrdení sa vám z peňaženky odpočíta uvedená suma. Vaša podpora sa dostane priamo k autorovi!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Hudobná služba je nedostupná – preskočená.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Vstupný súbor sa nenašiel: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Už máte kanál. Môžete vytvoriť iba jeden kanál.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ NAJAKTÍVNEJŠÍ POUŽÍVATELIA A DOBA ČÍTANIA';

  @override
  String get toplamBolum => 'SEKCIA SPOLU';

  @override
  String get emailAdresineBirDogrulama =>
      'Na e-mail sme poslali overovací odkaz. Skontrolujte svoju doručenú poštu (a spam) a kliknite na odkaz.';

  @override
  String get isiHaritasi => 'teplotná mapa';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'V interaktívnych príbehoch čitatelia určujú priebeh príbehu svojimi rozhodnutiami.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Autori môžu previesť časť príjmov z mincí zo svojich uzamknutých sekcií na skutočné peniaze. Na obrazovke peňaženky môžete vidieť svoje hrubé zárobky, daňové odpočty a čisté zárobky. Po dosiahnutí minimálnej sumy môžete vytvoriť žiadosť o výber.';

  @override
  String get favoriRepligimOldu => 'Stala sa mojou obľúbenou líniou';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Text oznámenia ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice mince';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Prečítajte si tisíce originálnych príbehov, napíšte svoj vlastný svet a komunikujte s veľkou komunitou čitateľov.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return 'Pred $diff.inminútami';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Chybový používateľský profil: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Aká je vaša prvá reakcia, keď sa stretnete s nebezpečenstvom?';

  @override
  String get maincharacters => 'hlavné postavy';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ DISTRIBÚCIA V MESTÁCH A KRAJINÁCH';

  @override
  String get deniseFrancais => 'Denise (Francúzsko)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Získajte prístup ku všetkým administratívnym nástrojom vrátane štatistík, predajov, žiadostí o výber, potvrdení autorov, výkladu a systémových nastavení.';

  @override
  String get kelimelerDiplomasiEnIyi => 'Slová - diplomacia je najlepšia zbraň';

  @override
  String get barisGetirenBirLider => 'Ako vodca, ktorý prináša mier';

  @override
  String get abonelikBasvurulari => 'Aplikácie predplatného';

  @override
  String get icerikBos => 'Obsah je prázdny...';

  @override
  String get silver => 'SILVER';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'user_profile_$userId';
  }

  @override
  String get finansalGelirPipeline => 'POTRUBIE FINANČNÝCH PRÍJMOV';

  @override
  String get emojiEkleHizliDokun => 'Pridať emotikony (rýchle klepnutie):';

  @override
  String get ortalamaBegeniHikaye => 'PRIEMERNÉ LIKE / PRÍBEHY';

  @override
  String get murdum => '🌙 Slivka';

  @override
  String get epostamiDogruladim => 'Overil som svoj email';

  @override
  String get buEserUcretsizdirGelir =>
      'Táto práca je bezplatná. Ak chcete vidieť štatistiky výnosov, musíte produkt nastaviť ako prémiový / platený z panela nastavení.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Odomknúť všetky kapitoly za $price mince? (20% zľava!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Nepodarilo sa načítať počítadlo používateľov na obrazovke CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'PREDBEŽNÁ KONTROLA';

  @override
  String get premiumUyeliginizAktif => 'Vaše prémiové členstvo je aktívne!';

  @override
  String get enPopuler => 'Najobľúbenejšie';

  @override
  String get ispremium => 'isPremium';

  @override
  String get bizeUlasin => 'Kontaktujte nás';

  @override
  String get sesiTakipEt => 'nasledovať hlas';

  @override
  String get startingCharacterSession => '🤖 Spúšťa sa relácia postavy...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Chyba načítania profilu: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Môžete chatovať jeden na jedného s ostatnými používateľmi prostredníctvom správ v aplikácii. Môžete sa tiež zúčastniť skupinových rozhovorov pripojením sa ku komunitným kanálom. Kanály sú usporiadané podľa konkrétnych tém.';

  @override
  String get yeniKesifler => '✨ Nové objavy';

  @override
  String get okumaAlaniGenisligi => 'Šírka oblasti čítania';

  @override
  String kesfetHatasiE(Object e) {
    return 'Objaviť chybu: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Rebríček zoraďuje autorov podľa rôznych metrík:\\n\\n• Počet slov\\n• Počet diel\\n• Počet prečítaní\\n• Počet kapitol\\n• Skóre recenzie\\n• Počet komentárov\\n• Počet sledovateľov\\n\\nMôžete filtrovať výberom rôznych metrík. Najlepší 3 používatelia sú špeciálne prezentovaní na pódiu.';

  @override
  String get bolumBasinaUcret => 'Cena za Epizódu';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays pred dňami';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Staňte sa podporovateľom pomocou Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Komentáre k štýlu kódexu';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Upozornenie: Písanie rozvetvených príbehov si vyžaduje vážne sústredenie a plánovanie. Je to veľmi ťažký druh. Odporúča sa len pre skúsených spisovateľov.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Režim čítania nahlas môžete zapnúť kliknutím na ikonu reproduktora na paneli s nástrojmi na obrazovke čítania. Aplikácia vám prečíta sekciu nahlas. Môžete nastaviť rýchlosť a hlasitosť čítania. Váš postup sa automaticky uloží.';

  @override
  String get kategoriOlustur => 'Vytvoriť kategóriu';

  @override
  String get premiumexpirydate => 'premiumExpiryDate';

  @override
  String get premiumSubscriptionProductNot =>
      'Prémiový predplatený produkt sa nenašiel';

  @override
  String get buOzellikSuAn => 'Táto funkcia je momentálne zakázaná správcom.';

  @override
  String get premiumBenefits => 'Prémiové výhody';

  @override
  String get katiliSimdiAnladim => 'Už chápem vraha';

  @override
  String get gemiSeniFarkEtti =>
      'Loď si vás všimla! Bezpečne ste sa stretli so svojou rodinou a domovom.';

  @override
  String get onceki => 'Predchádzajúce';

  @override
  String get satirAraligi => 'Riadkovanie';

  @override
  String get str0Bolum => ']?? 0 sekcia';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Kliknutím na tlačidlo môžete aktualizovať svoje používateľské meno, životopis, profil a titulnú fotografiu.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Chyba inicializácie: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Nákupy nebolo možné obnoviť: $e';
  }

  @override
  String get guncellendi => 'Aktualizované';

  @override
  String get ozetBlurb => 'SÚHRN / BLUR';

  @override
  String get henuzAktifVeyaKayitli =>
      'Zatiaľ nie sú žiadne aktívne ani registrované oznámenia';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI vám umožňuje chatovať s príbehovými postavami pomocou AI. Model AI funguje priamo na vašom zariadení (Codex AI 2B), nevyžaduje internet a vaše dáta neopúšťajú vaše zariadenie. K chatu postavy sa dostanete zo stránky s podrobnosťami o príbehu.';

  @override
  String get gencKizEdebiyati => 'Literatúra pre mladé dievčatá';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Zvuková sekcia: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'Zobraziť všetko >';

  @override
  String get bilgiler => 'INFORMÁCIE';

  @override
  String get aksam => 'večer';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Zadajte svoju e-mailovú adresu, aby ste dostali odkaz na obnovenie hesla.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Kapitoly ($count.length)';
  }

  @override
  String get bilinmiyor => 'NEZNÁMY';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Preskúmajte svoju čitateľskú obec, interakcie a graf rastu vášho príbehu.';

  @override
  String get kaydirarakHikayeKesfet => 'Objavte príbehy prejdením prstom';

  @override
  String get dil => 'JAZYK *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Chyba nastavenia zvuku: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Témy estetického čítania';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] komentoval svoj príspevok: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'Digitálny svet literatúry a predstavivosti';

  @override
  String get vitrinIcerik => 'VÝSTAVA A OBSAH';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Zvuková epizóda: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'MENU RIADENIA';

  @override
  String get ozelKoleksiyonlar => 'Špeciálne zbierky';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Zadajte značku a stlačte kláves Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Chyba resetovania odznaku: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Nová kapitola!';
  }

  @override
  String get characterThoughts => 'MYŠLIENKY CHARAKTERU';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. KAPITOLA';
  }

  @override
  String hataOlustu(String error) {
    return 'Vyskytla sa chyba: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Diskusia - Kódex';
  }

  @override
  String get fiyatUsd => 'Cena (\$ USD)';

  @override
  String get gunBatimi => 'západ slnka';

  @override
  String get netKazanc => 'Čistý zisk';

  @override
  String get onceAnalizEderim => 'Najprv analyzujem';

  @override
  String get kapiCalma => 'Klepanie na dvere';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Keď boli všetky dvere zatvorené, cez okná začali svietiť hviezdy.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Vek 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Sledujte svoj zostatok a spravujte svoje žiadosti o platbu.';

  @override
  String get kapagiDegistir => 'Vymeňte kryt';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Chyba prihlásenia do Apple: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Chyba pri ukladaní celého profilu: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Vracia sa AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'Špeciálne výhody pre predplatiteľov:';

  @override
  String get cinsiyetDagilimi => 'ROZDELENIE RODOV';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Špeciálny odznak šéfa, ktorý svieti v komentároch a profile';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Chyba likvidácie prehrávača: $e';
  }

  @override
  String get youCanCreateReading =>
      'Zoznamy na čítanie si môžete vytvoriť vo svojom profile alebo v sekcii Preskúmať. Vytvárajte tematické zbierky na zdieľanie s ostatnými používateľmi (napr.';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Chyba načítania editora: $e';
  }

  @override
  String get yazarStudyosu => 'Spisovateľské štúdio';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Zistite, ako sa spracúvajú vaše údaje.';

  @override
  String get yoneticiPaneliCodex => 'Admin Panel - Codex';

  @override
  String get aliciBulunamadi => 'Kupujúci sa nenašiel';

  @override
  String get buHikayeyiVeDiger =>
      'Ak si chcete prečítať tento príbeh a ďalšie kapitoly, prihláste sa do svojho účtu Codex.';

  @override
  String get hikayeSayfasindaki => '👑 Na stránke príbehu';

  @override
  String get epostaniziDogrulayin => 'Overte svoj e-mail';

  @override
  String get yanitAlinamadi => 'Žiadna odpoveď.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Chyba zdieľania: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Spravovať nastavenia odberu';

  @override
  String bolumI1(Object i) {
    return 'Sekcia $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Chatovací nástroj sa nepodarilo spustiť. Skúste to znova zatvorením a otvorením aplikácie.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 Ladenie ProfileCheckWrapper: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium poskytuje s mesačným predplatným nasledujúce výhody:\\n\\n• Zážitok bez reklám\\n• 45 kódexových mincí každý mesiac\\n• Špeciálny prémiový odznak vo vašom profile a komentároch\\n\\nPredplatné sa spravuje prostredníctvom služby Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'Overenie nového e-mailu. Verifique sua caixa de entrada.';

  @override
  String get francais => 'frençais';

  @override
  String get yetersizCodexCoinBakiyesi => 'Nedostatočný zostatok Codex Coin.';

  @override
  String get bolumdekiDigerOkurlar => 'Ostatní čitatelia v sekcii';

  @override
  String get kategorisiz => 'Nezaradené do kategórie';

  @override
  String get yasGruplari => 'VEKOVÉ SKUPINY';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Mesačný poplatok za predplatné (minca kódu):';

  @override
  String get isaret => 'znamenie';

  @override
  String get parazitFiltresi => 'Filter hluku';

  @override
  String paragrafIndex1(int index) {
    return 'Odsek č. $index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie e-mail nie je v Ihrem Posteingang vid, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🢢 Vyvážený tok';

  @override
  String get okumaEkranindaBirMetin =>
      'Na obrazovke čítania vyberte časť textu dlhým stlačením a potom';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Príbeh si môžete uložiť do svojho zariadenia kliknutím na tlačidlo sťahovania na stránke podrobností príbehu. Stiahnuté príbehy je možné čítať bez internetového pripojenia. Ku všetkým príbehom, ktoré ste si stiahli, môžete pristupovať na karte Knižnica > Stiahnuté súbory.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Chyba sledovania streamu: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Analyzujem situáciu a snažím sa pochopiť prečo';

  @override
  String get ilkYorumuSenYaz => 'Pridajte komentár ako prvý! ✨';

  @override
  String get erisimi => 'prístup';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Chyba kontroly stavu overenia: $e';
  }

  @override
  String get eBasin => 'Stlačte .';

  @override
  String get kaydetVeUygula => 'ULOŽIŤ A POUŽIŤ';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Komentár';
  }

  @override
  String get biyografiHakkimda => 'Životopis / O mne';

  @override
  String get kararlilikVeGuc => 'Odhodlanie a sila';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Podporte príbeh v ranom štádiu a získajte špeciálne privilégiá!';

  @override
  String get characteranalysis => 'charakterAnalýza';

  @override
  String get edebiEstetikYaziTipleri => 'Literárne a estetické písma';

  @override
  String paragraphsidxviews(Object idx) {
    return 'odsekov.$idx.zobrazení';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) Minúty / Používateľ';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 španielčina (Español)';

  @override
  String get pasif => 'PASÍVNY';

  @override
  String get studyodanCik => 'Opustiť štúdio?';

  @override
  String get hedefKitleyiSecin => 'Vyberte cieľové publikum';

  @override
  String get yuzlesirimDogrudanKonusurum => 'Konfrontujem, hovorím priamo';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.dĺžka Výsledok)';
  }

  @override
  String get takipEdiliyor => 'BYŤ SLEDOVANÝ';

  @override
  String get premiumAvantajlari => 'Prémiové výhody';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Okamžite môžete začať písať dotykom na miesta, ktoré sme označili!';

  @override
  String get isminiSuAnGeri => 'Svoje meno môžete získať späť hneď teraz.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount (páči sa mi) Páči sa mi';
  }

  @override
  String get henuzYeniBirAktivite => 'Zatiaľ nie sú žiadne nové aktivity.';

  @override
  String get str3544Yas => '35 - 44 rokov';

  @override
  String get francais1 => '🇫🇷Francúzsko';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Pravidelné uverejňovanie kapitol a odpovedanie na komentáre čitateľov zvyšuje mieru objavenia vášho príbehu o 60 %.';

  @override
  String get gecersizDugum => 'Neplatný uzol!';

  @override
  String get okuyucuSayfasi => 'Stránka čitateľa';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Cache clearAll error: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Premenovať kategóriu';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'Znova odoslať overovací e-mail';

  @override
  String get authorispremium => 'autorIsPremium';

  @override
  String get llBeDirectedTo => 'bude presmerovaný do obchodu s mincami.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Správcovský panel je dostupný iba pre správcov systému. Nemáte povolenie na prístup k tejto stránke.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Chyba pri načítavaní príspevkov používateľa: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ pred 365 rokmi';
  }

  @override
  String get paragraphindex => 'odsekIndex';

  @override
  String get yeniPaketEkle => 'Pridať nový balík';

  @override
  String get coin => 'mince';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Sledujte a počúvajte najvýraznejšie citácie a zvukové upútavky príbehov vo formáte kotúčov.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName zverejnil nový príbeh: $authorName';
  }

  @override
  String get buycoins => 'buyCoins';

  @override
  String get henriFrancais => 'Henri (Francúzsko)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Riadiaca a kontrolná stanica systému';

  @override
  String get hikayeBulunamadi => 'Nenašiel sa žiadny príbeh.';

  @override
  String get italyancaIt => 'taliančina (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Tip k výnosom: Váš konverzný pomer je $conversionRate.toStringAsFixed(1)%! Zvážte úpravu cien kapitol z 5 na 8 mincí, aby ste zvýšili čistý príjem o takmer 60 %.';
  }

  @override
  String get karakterAdiYazipEnter => 'Zadajte názov znaku a Enter';

  @override
  String get arapca => '🇸🇦 arabčina (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Chcete odomknúť všetky kapitoly pomocou $price mincí? (20% zľava!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Štúdio písania - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Nepodarilo sa vytvoriť heslo: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice minca / kapitola';
  }

  @override
  String get bildirimlerCodex => 'Oznámenia - Kódex';

  @override
  String get okumaModuTercihi => 'PREFERENCIA REŽIMU ČÍTANIA';

  @override
  String get ilkBolumeTiklaVe =>
      'Kliknite na prvú kapitolu a začnite rozprávať svoj príbeh.';

  @override
  String get istatistik => 'ŠTATISTIKA';

  @override
  String get suresiDoldu => 'EXPIROVANÁ';

  @override
  String get epostaGonder => 'Odoslať e-mail';

  @override
  String get newProfileFrameUnlocked => 'Nový profilový rám je odomknutý!';

  @override
  String get coinMagazasiCodex => 'Obchod s mincami – Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length pridaná do zbierky';
  }

  @override
  String get sistemDuyurusu => 'Systémové oznámenie';

  @override
  String get hikayeOzeti => 'ZHRNUTIE PRÍBEHU';

  @override
  String get spirituel => 'duchovný';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Codex Coins sa automaticky pridá na váš účet každý mesiac.';

  @override
  String get henuzCody => 'Ešte Cody';

  @override
  String get sagUstMenudekiCekmece => 'Zo šuplíkového menu v menu vpravo hore';

  @override
  String get oGeceSokakLambalari =>
      'Pouličné osvetlenie tú noc nikdy nezhaslo. Ale tma bola ostrejšia ako kedykoľvek predtým. Nevedela som čo ma čaká...';

  @override
  String get ingilizceEnglish => '🇬🇧 anglicky';

  @override
  String get goToProfileSettings1 =>
      'Ak chcete svoj účet natrvalo odstrániť, prejdite do časti Profil > Nastavenia > Správa účtu. Vyžaduje sa overenie hesla. Táto akcia sa nedá vrátiť späť a natrvalo odstráni všetky vaše príbehy, komentáre a údaje.';

  @override
  String get birDildeYazinTek =>
      'Napíšte v jednom jazyku a jedným kliknutím sa automaticky preloží do všetkých jazykov.';

  @override
  String get yourPremiumMembershipIs => 'Vaše prémiové členstvo je aktívne!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTICKÁ] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Chyba výberu profilovej fotky: $e';
  }

  @override
  String get editorunSeckileri => 'Tipy redakcie';

  @override
  String get begeniOrani => 'Like Rate';

  @override
  String get someChaptersInOriginal =>
      'Niektoré kapitoly v príbehoch pôvodnej série môžu byť zamknuté. Môžete ich odomknúť míňaním mincí. Keď klepnete na uzamknutú kapitolu, zobrazí sa požadovaná suma mincí. Ak nie';

  @override
  String get kaderiniSec => 'VYBERTE SI SVOJ OSUD';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Chyba pri ukladaní upozornenia: $e';
  }

  @override
  String get yazarBulunamadi => 'Autor sa nenašiel.';

  @override
  String get diplomatikBirSekildeCozum => 'Diplomaticky nájdem riešenie';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Chyba synchronizácie používateľského profilu: $e';
  }

  @override
  String get hizliEmojiEkle => 'Pridať rýchle emotikony:';

  @override
  String get latestversion => 'najnovšia verzia';

  @override
  String get buKanalUygulamaIci =>
      'Tento kanál je určený pre upozornenia v aplikácii.';

  @override
  String get kilicDogrudanVeGuclu => 'Meč — priamy a mocný';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Chyba pri načítavaní profilu používateľa: $e';
  }

  @override
  String get suresiz => 'na dobu neurčitú';

  @override
  String get duyurular => 'OZNÁMENIA';

  @override
  String get bilinmeyenYazar => 'Neznámy autor';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Zoznamy na čítanie si môžete vytvoriť na stránke svojho profilu alebo v sekcii Preskúmať. Môžete pripraviť tematické zoznamy a zdieľať ich s ostatnými používateľmi (napr.';

  @override
  String get gizliSehir => 'Tajné mesto';

  @override
  String get toUpdateYourUsername =>
      'aktualizovať svoje používateľské meno, životopis, profilovú fotografiu a titulný obrázok.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount minca';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Desia vás zvláštne zvuky vychádzajúce zo stromov. čo budeš robiť?';

  @override
  String get kesfetCodex => 'Objavte - Kódex';

  @override
  String get cevriliyor => 'Prekladá sa...';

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
      'Odkaz na novú definíciu e-mailu. Overte si spam.';

  @override
  String get sevdikleriyleHuzurluBirYasamla => 'Pokojný život s blízkymi';

  @override
  String get immersifKaydirma => 'Imerzívny posun';

  @override
  String get platformPayi30 => 'Podiel platformy (30 %)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.prvýVzhľad: $l10n';
  }

  @override
  String get issizSahil => 'Opustené pobrežie';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Papier';

  @override
  String get ozetHizliAksiyon => 'Zhrnutie a rýchla akcia';

  @override
  String get profilEkraninizda => 'Na obrazovke vášho profilu';

  @override
  String get enCokBegeniAlan => 'NAJOBLÍBENEJŠÍ AUTORI';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Hromadná správa';

  @override
  String get ask => '#láska';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Správa - Kódex';
  }

  @override
  String get silindi => ']!) (vymazané)';

  @override
  String get etkilesim => 'INTERAKCIA';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Objavte - Kódex';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Nemáte publikovaný príbeh. Cody aj samostatne';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Pomocou tlačidla môžete pozvať ľubovoľného autora.';

  @override
  String get platformOzeti => 'ZHRNUTIE PLATFORMY';

  @override
  String get sessizOkumaOdasiSilent => 'Tichá čitáreň (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Dobrý deň, som $characterName. Toto je môj hlas.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Jazyk aplikácie môžete zmeniť medzi turečtinou, angličtinou alebo inými podporovanými jazykmi v časti Profil > Nastavenia > Jazyk.';

  @override
  String get kesifAkisi => 'Discovery Stream';

  @override
  String get str14GunlukOkumaGrafigi => 'Tabuľka 14 dní čítania';

  @override
  String get marsGunlukleri => 'Mars Chronicles';

  @override
  String get ruscaRu => 'ruština (RU)';

  @override
  String get str2534Yas => '25 - 34 rokov';

  @override
  String get sikSorulanSorular => 'Často kladené otázky';

  @override
  String get sicakKumlarVeUcsuz =>
      'Teplé piesky a nekonečné more... Na obzore je silueta.';

  @override
  String get toplamOkunma => 'Celkový počet prečítaní';

  @override
  String genderprofiledata(Object profileData) {
    return '- pohlavie=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Ak sa chcete prihlásiť na odber autora, prihláste sa prostredníctvom mobilnej aplikácie Codex.';

  @override
  String get tiktokKullaniciAdi => 'Používateľské meno TikTok';

  @override
  String get kapali => 'Zatvorené';

  @override
  String get kapakResmiIcin169 =>
      'Pre obrázok na obale sa odporúča vybrať obrázok s vysokým rozlíšením a pomerom strán 16:9 (širokouhlý) (napr.: 1920 x 1080 px).';

  @override
  String get emelKadin => 'Emel (žena)';

  @override
  String get esyazar => 'Spoluautor';

  @override
  String get profilepic => 'profilePic';

  @override
  String failedToUpdateUser(Object e) {
    return 'Nepodarilo sa aktualizovať počítadlo používateľov na obrazovke CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'Na obrazovke profilu klepnite na';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Odporúčanie pre streamovanie: %$completionRate čitateľov prečítalo knihu až do konca. V prvých kapitolách môžete posilniť cliffhanger (prvok zvedavosti).';
  }

  @override
  String get yeniEklenenler => 'Novo pridané';

  @override
  String get insiraSeuEmailPara =>
      'Insira sau e-mail para receber um link de redefinição.';

  @override
  String get authorsCanConvertA =>
      'Autori môžu premeniť podiel príjmov z mincí zo svojich zamknutých kapitol na skutočné peniaze. Na obrazovke Peňaženka môžete vidieť svoje hrubé zárobky, daňové odpočty a čisté zárobky. Keď dosiahnete minimálnu hranicu, môžete odoslať žiadosť o výber.';

  @override
  String get enCokYorumAlan => 'AUTORI S NAJVIAC KOMENTÁROV';

  @override
  String get abonelik => 'PREDPLATNÉ';

  @override
  String get tekrarGonderSecondss => 'Znova odoslať (v sekundách)';

  @override
  String get appleAppStoreGuvenli =>
      'Zabezpečená platba Apple App Store (StoreKit)';

  @override
  String get cince => '🇨🇳 čínština (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Gratulujem! Stali ste sa oficiálnym anjelským investorom $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'Prihláste sa na čítanie';

  @override
  String get yayindanAl => 'Načítať';

  @override
  String get oglu => 'syna';

  @override
  String get stratejikOyunlarOynarim => 'Hrám strategické hry';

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
      'Pre každú postavu vyberte iný hlas. Počas čítania TTS sa dialógy automaticky prečítajú spárovaným hlasom.';

  @override
  String get kizi => 'dcéra';

  @override
  String get hazirDegradeTemalari => 'Pripravené motívy prechodov';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.dĺžka odseku';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Chyba prevádzky knižnice: $e';
  }

  @override
  String get ayarlarCodex => 'Nastavenia - Kódex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Zvýšte svoj čistý príjem o 60 % zvýšením';

  @override
  String get telifSecin => 'Vyberte autorské práva';

  @override
  String get anaKategori => 'Hlavná kategória';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.maratónske slová';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Príklad: 1 týždeň skorý prístup k novým epizódam, právo pomenovať postavu...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Chyba výberu výmenného kurzu: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Chyba platformy (hudba): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: časový limit inicializácie vypršal po 15 sekundách';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Použite možnosť. Používateľov, ktorých ste zablokovali, môžete spravovať v časti Nastavenia > Blokovaní používatelia.';

  @override
  String get okunmaOrani => 'Čítať ohodnotiť';

  @override
  String get brutKazanc => 'Hrubý zisk';

  @override
  String get amerikaBirlesikDevletleri => 'Spojené štáty americké';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Používateľské meno si môžete zmeniť každé 2 týždne. Svoje staré meno môžete získať späť do 2 týždňov.';

  @override
  String get cormorantGaramond => 'Kormorán Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Chyba oznamovacej služby: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'E-mail bol úspešne overený!';

  @override
  String get kufur2 => 'nadávka2';

  @override
  String get telifHakki => 'AUTORSKÉ PRÁVA';

  @override
  String get konumSehir => 'Miesto / Mesto';

  @override
  String get gorselYuklenemedi => 'Obrázok sa nepodarilo načítať';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Zatiaľ neboli vydané ani zaznamenané žiadne epizódy';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: požiadavky na kontrolu zlyhali alebo vypršal časový limit: $e';
  }

  @override
  String get tartismalarCodex => 'Diskusie - Kódex';

  @override
  String get yazarlikAraclari => 'PÍSACIE NÁSTROJE';

  @override
  String get kapi => 'dvere';

  @override
  String get birArkadasinSeniHayal => 'Kamarát ťa sklamal. Čokoľvek robíš?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Napíšte 2 rôzne konce v závislosti od výberu čitateľa.';

  @override
  String get coinSales => 'Mince a predaj';

  @override
  String get ucretsizEser => 'Voľná práca';

  @override
  String hataOlustuE1(Object e) {
    return 'Vyskytla sa chyba: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Uvidíme sa znova neskôr! 👋';

  @override
  String get iletisim => 'Kontaktovať';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Chyba nahrávania fotografie: $e';
  }

  @override
  String get telifHakkiLisansi => 'Autorská licencia';

  @override
  String get muzikBittiVeDurdu => 'Hudba skončila a prestala.';

  @override
  String get altMenudeki => 'V podmenu';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Link zum Zurücksetzen e-mailom gesendet. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Neznámy používateľ';

  @override
  String get seninleEtkilesimeGecti => 'interagoval s vami';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'DÁTUM: $formatDate(údaje[';
  }

  @override
  String get str1317Yas => '13 - 17 rokov';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Príbeh môžete pridať do svojej knižnice kliknutím na tlačidlo. Vaša knižnica pozostáva z dvoch častí: Zoznam na čítanie (príbehy, ktoré ste si uložili) a Stiahnuté súbory (príbehy, ktoré ste si stiahli na čítanie offline).';

  @override
  String get paraCekmeTalepleri => 'Žiadosti o výber';

  @override
  String get silver1 => 'Strieborná';

  @override
  String get basliksiz => 'BEZ NÁZVU';

  @override
  String get enCokBegenilenler => 'NAJVIAC PÁČI';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Chyba obchodu: $response.chyba';
  }

  @override
  String get tanitimlar => '🎬 Akcie';

  @override
  String get ortakYazarAraEkle => 'Vyhľadajte a pridajte spoluautorov';

  @override
  String get yazarlikStudyosu => 'Štúdio písania';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Budem sa snažiť situáciu riešiť diplomaticky.';

  @override
  String get ozelLinkBasligi => 'Vlastný názov odkazu';

  @override
  String get okuyucuReaksiyonlariDuygu => 'REAKCIE ČITATEĽOV (EMÓCIE)';

  @override
  String profileInitErrorE(Object e) {
    return 'Chyba inicializácie profilu: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Proces sponzorstva nebolo možné dokončiť. Môže byť nedostatok finančných prostriedkov.';

  @override
  String get hikayeyiYayinla => 'Zverejnite príbeh';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Chyba zastavenia: $e';
  }

  @override
  String get yazarTavsiyesi => 'Odporúčanie autora';

  @override
  String get henuzBirOrtakYazar => 'Zatiaľ neboli pridaní žiadni spoluautori.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Predplatné je spravované cez App Store. Automaticky sa obnoví, pokiaľ nezrušíte aspoň 24 hodín pred dátumom vypršania platnosti.';

  @override
  String get maraton => 'maratón';

  @override
  String get characterdescription => 'charakterPopis';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Mala by postava vstúpiť do starého hradu alebo ujsť do lesa?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Začnite konverzáciu odoslaním prvej správy!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Pohlcujúce mysteriózne a thrillerové príbehy pred spaním';

  @override
  String get yayinlananHikayeler => 'Publikované príbehy';

  @override
  String get newprofileimage => 'newProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Krok $currentStep + 1/3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Použite možnosť. Vaša ponuka bude vytvorená ako štýlový vizuál s obálkou príbehu a môžete ju zdieľať na sociálnych sieťach.';

  @override
  String get cokDilliDuyuruSistemi => 'Viacjazyčný oznamovací systém';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Posuňte svoj zážitok z čítania na vyššiu úroveň';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Príbeh • $stories (nasledovatelia) Nasledovatelia';
  }

  @override
  String get hizliAtlanan => '⚡ Rýchle preskočenie';

  @override
  String get profilCodex => 'Profil - Kódex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Témy estetického čítania a pastelové režimy';

  @override
  String usernameprofiledata(Object profileData) {
    return '- používateľské meno=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Nastavenia cien práce';

  @override
  String get askinBinbirTonu => 'Tisíc odtieňov lásky';

  @override
  String get fransizcaFr => 'francúzština (FR)';

  @override
  String get kaldir => 'Odstrániť';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Ukážka: $lang / 5';
  }

  @override
  String get premiumprovider => 'premiumProvider';

  @override
  String get secenekA => 'Možnosť A';

  @override
  String get incele => 'recenzia';

  @override
  String get enviamosUmLinkDe =>
      'Odoslať odkaz na overenie e-mailu. Verifique sua caixa de entrada (e pasta de spam) e clique no link.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Diskusie sú oblasťou fóra, kde môžu členovia komunity uverejňovať príspevky o príbehoch alebo všeobecných témach. Môžete vytvárať príspevky, komentovať, páčiť sa mi a pripájať sa k príspevkom ostatných.';

  @override
  String get haftaninEnIyileri => 'NAJLEPŠIE TÝŽDŇA';

  @override
  String get acikTema => 'Otvorte tému';

  @override
  String get turkiye => 'Turecko';

  @override
  String get sesli => 'HLASNÝ';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Mysleli ste si, že ste v pasci, no ocitli ste sa vo vyspelom podzemnom meste...';

  @override
  String get ispremiumonly => 'isPremiumOnly';

  @override
  String get enAktifAksam => 'Najaktívnejšie: Večer';

  @override
  String get gezinmekIcinYonTuslari => 'Navigácia pomocou šípok / medzerníka';

  @override
  String get narrationBasariylaYuklendi => 'Rozprávanie bolo úspešne nahrané!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Chyba výberu obrázka: $e';
  }

  @override
  String get topluSistemMesaji1 => 'HROMADNÉ SYSTÉMOVÉ SPRÁVY';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'odseky.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'TimeTravel';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Chyba počúvania konfigurácie: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Pridaná značka: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTICKÁ] ProfileCheckWrapper -> Vrátenie nakladacieho lešenia';

  @override
  String get kullaniciDilDagilimi => '🌐 DISTRIBÚCIA JAZYKOV POUŽÍVATEĽOV';

  @override
  String get hikayeninBirSonrakiBolumunde => 'Čo sa stane ďalej v príbehu?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Môžete sa pripojiť k systému predplatného pre autorov a odoslať svoju žiadosť, aby ste získali podporu od svojich čitateľov. Vašu žiadosť posúdia správcovia.';

  @override
  String get bagimsizCody => 'Nezávislý Cody';

  @override
  String konumHatasiE(Object e) {
    return 'Chyba polohy: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Pre tepelnú mapu zatiaľ nie je zverejnená žiadna sekcia.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Odkaz na obnovenie hesla bol odoslaný na e-mail. Skontrolujte si doručenú poštu a priečinok so spamom.';

  @override
  String get yazmayaDevamEtmekIcin => 'Kliknite, ak chcete pokračovať v písaní';

  @override
  String get yorumunuBegendi => 'páči sa mi váš komentár.';

  @override
  String get studyoAraclari => 'Štúdiové nástroje';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Prichádza tma, musíte byť pripravení.';

  @override
  String get turkce => '🇹🇷 Turečtina';

  @override
  String get yeniKoleksiyonOlustur => 'Vytvoriť novú kolekciu';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Gratulujem! Hlboko v lese ste našli stratený poklad a zbohatli ste.';

  @override
  String get yazarAbonesi => 'AUTORSKÝ ODBERATEĽ';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Prejdite na stránku profilu používateľa, ktorého chcete zablokovať, a z ponuky';

  @override
  String get ozelLinkUrl => 'Adresa URL vlastného odkazu';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Chyba kontroly knižnice: $e';
  }

  @override
  String get str1Bolum1 => 'Časť 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Nepodarilo sa inicializovať Firebase – preskočenie overenia';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] citoval váš príspevok: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun =>
      'Prostredník — nech sú všetci šťastní';

  @override
  String get turkceAhmetemel => 'turečtina (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Podmienky používania kódexu a pokyny pre komunitu.';

  @override
  String get coinGelir => 'Mince a príjmy';

  @override
  String get devamEtmekIcinRecord => 'Nahrávajte\\pre pokračovanie.';

  @override
  String get hazirlaniyor => 'Pripravuje sa...';

  @override
  String get moderasyonBasvuru => 'MODERÁCIA A APLIKÁCIA';

  @override
  String get codexAiLetsYou =>
      'Codex AI vám umožňuje chatovať s príbehovými postavami pomocou umelej inteligencie. Model AI ​​(Codex AI 2B) beží výhradne na vašom zariadení, nevyžaduje internet a vaše dáta nikdy neopustia váš telefón. Získajte prístup k chatu postavy zo stránky s podrobnosťami o príbehu.';

  @override
  String get iniKesfet => 'Objavte';

  @override
  String get platformIstatistikleri => 'Štatistika platformy';

  @override
  String get charactername => 'CharacterName';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Natrvalo odstráňte svoj účet. Túto akciu nie je možné vrátiť späť.';

  @override
  String get sadeceAbonelerIcin => 'Len pre predplatiteľov';

  @override
  String get buyuBilgiGuctur => 'Mágia - poznanie je sila';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Niektoré kapitoly v príbehoch pôvodnej série môžu byť zamknuté. Tieto sekcie môžete otvoriť míňaním mincí. Keď kliknete na uzamknutú sekciu, zobrazí sa požadované množstvo mincí. Ak nemáte dostatok prostriedkov, navštívte obchod Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Záujmy a žánre';

  @override
  String get ozelAbonelikSistemiIle =>
      'Začnite zarábať pomocou špeciálneho systému predplatného.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle – vytvorené pomocou Codexu';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Celkom $sortedEntries.dĺžka Iný jazyk';
  }

  @override
  String get firstappearance => 'prvýVzhľad';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Inšpirujúce davy';

  @override
  String get toplamOkunma1 => 'CELKOM PREČÍTANÍ';

  @override
  String get secenekEklenmemisYolKesik =>
      'Žiadne pridané možnosti (slepá ulička)';

  @override
  String get oGeceSokakLambalari1 =>
      'Pouličné osvetlenie tú noc nikdy nezhaslo. Ale tma bola ostrejšia ako kedykoľvek predtým.';

  @override
  String get ask1 => 'láska';

  @override
  String get hikayenizeCarpiciBirIsim => 'Dajte svojmu príbehu výrazný názov';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'ŠPECIÁLNA SPRÁVA PRE $userName';
  }

  @override
  String get henuzBirBolumYok => 'Zatiaľ tu nie sú žiadne kapitoly';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabčina';
  }

  @override
  String get mesajlarCodex => 'Správy - Kódex';

  @override
  String get kullaniciAdiHandle => 'Používateľské meno (@handle)';

  @override
  String get appStoreUzerinden => 'cez App Store';

  @override
  String get anaKarakterler => 'HLAVNÉ POSTAVY';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.nákladová minca';
  }

  @override
  String get baslik => 'TITLE *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Autor napíše ďalšiu kapitolu podľa možnosti s najväčším počtom hlasov! ($poll.totalVotes odovzdaných hlasov)';
  }

  @override
  String get efektlerUygulaniyor => 'Účinky sa aplikujú...';

  @override
  String get muzikManuelOlarakDurduruldu => 'Hudba bola zastavená manuálne.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Napíšte krátky popis, ktorý čitateľov zaujme. Toto je ukážkový text pre váš príbeh...';

  @override
  String get hikayeTaslagaAlindi => 'Príbeh koncipovaný';

  @override
  String hataEmessage(Object e) {
    return 'Chyba: $e.správa';
  }

  @override
  String get motorBaslatilamadi => '(Motor sa nepodarilo naštartovať)';

  @override
  String get icgudumeGuvenirim => 'Verím svojmu inštinktu';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Odomknite pomocou mince $coinCost';
  }

  @override
  String get kahramaninZihninden => 'Z MYSLE HRDINU';

  @override
  String get enCokOkunanlar => 'NAJČÍTANEJŠIE';

  @override
  String get birKullanici => 'užívateľ';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Áno! Ako autor môžete do kapitol pridávať hlasové poznámky. Čitatelia si môžu počas čítania kapitoly vypočuť hlasovú poznámku autora. Táto vlastnosť posilňuje puto medzi čitateľom a spisovateľom.';

  @override
  String get fransizcaFrancais => '🇫🇷 Francúzština (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Chyba načítania konfigurácie: $e';
  }

  @override
  String get populerYazarlar => 'Populárni autori';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Píšte novú beletriu, nasmerujte kapitoly a rozšírte si počet čitateľov.';

  @override
  String yorumHatasiE(Object e) {
    return 'Chyba komentára: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Vášnivé lásky, nezabudnuteľné stretnutia a intenzívne emócie';

  @override
  String get premiumOnly => 'Iba prémiové';

  @override
  String get seniEnIyiTanimlayan => 'Ktorá vlastnosť vás najlepšie vystihuje?';

  @override
  String get uyeliginizAktif => 'Vaše členstvo je aktívne';

  @override
  String get cografiKonum => 'GEOGRAFICKÁ POLOHA';

  @override
  String get kararNoktasi => 'BOD ROZHODNUTIA';

  @override
  String get example1WeekEarly =>
      'Príklad: 1 týždeň skorý prístup ku kapitolám, práva na pomenovanie postáv...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Pomocou ľavého panela môžete začať odosielať správy alebo otvoriť novú konverzáciu.';

  @override
  String get editorunVitrini => 'REDAKČNÁ VITRÍNA';

  @override
  String get paylastiginBirSeyiBegendi => 'Páčilo sa mi niečo, čo ste zdieľali';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'S týmto používateľom nemôžete komunikovať.';

  @override
  String get str0Coin => ']?? 0 MINCE';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count používateľov (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'volať o pomoc';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Čarovné kráľovstvá, draci a legendárne cesty';

  @override
  String get bolumBitirmeOrani => 'Miera dokončenia oddelenia';

  @override
  String get yetersiz => 'NEDOSTATOČNÝ';

  @override
  String get alintiBegeni => 'Citát / Páči sa mi to';

  @override
  String get sonAktiviteler => 'NAJNOVŠIE AKTIVITY';

  @override
  String get codexOrijinal => 'KÓDEX ORIGINÁL';

  @override
  String get ingiltere => 'Anglicko';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Zvýšte svoju dôveryhodnosť získaním odznaku overeného autora.';

  @override
  String get gunlukOkuma => 'Denné čítanie';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Posielajte pútavé upozornenia pomocou emotikonov, aby ste prilákali používateľov do aplikácie.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Na koniec sekcie pridajte anketu, kde môžu čitatelia hlasovať.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Chyba extrakcie textu: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Chyba výstupu: $e';
  }

  @override
  String get yasDagilimi => '🎂 VEKOVÉ ROZDELENIE';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Tip na príjem: Váš konverzný pomer je $conversionRate.toStringAsFixed(1)%! Cena mince za epizódu: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Kontrola prémiového stavu zlyhala: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 ROZDELENIE RODOV';

  @override
  String get birKullanici1 => 'Používateľ';

  @override
  String get henuzBirMesajlasmaGecmisi =>
      'Zatiaľ neexistuje žiadna história správ.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'Chyba poslucháča FCM: $e';
  }

  @override
  String get normalBolumUcreti => 'Bežný poplatok za sekciu';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Popis príbehu zatiaľ nebol pridaný.';

  @override
  String get sesNetlestirme => 'Vyjasnenie hlasu';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Chyba výberu titulného obrázka: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Pridať do zbierky';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Odoslané!';
  }

  @override
  String get seviyeAtladin => 'ZVÝŠILI STE! 🎉';

  @override
  String get birGruptaHangiRolu => 'Akú úlohu hráš v skupine?';

  @override
  String get finansMagaza => 'FINANCIE A OBCHOD';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Medzi nočným režimom a denným režimom môžete prepínať pomocou prepínača témy v ponuke zásuviek v ponuke vpravo hore.';

  @override
  String get enCokTakipciliYazarlar => 'NAJSLEDNEJŠIE AUTORI';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(kontext)!.odsek $AppLocalizations! + 1 - $AppLocalizations.of(kontext)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Svoju časť daroval!';

  @override
  String get firtinaHerSeyiYok =>
      'Búrka všetko zničila. Teraz ste novým vládcom tohto ostrova...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Prečítajte si tento skvelý interaktívny príbeh v aplikácii Codex: $storyTitle';
  }

  @override
  String get akisKayip => 'Prietok a strata';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Chyba načítania trendu: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis => 'Zatiaľ nebola pridaná biografia.';

  @override
  String get coinprice => 'coinPrice';

  @override
  String get sonYildizGemisi => 'Posledná hviezdna loď';

  @override
  String get iyiBirBaslikVe =>
      'Dobrý názov a zhrnutie priláka vášho čitateľa o 60 % viac. Píšte krátko a pútavo.';

  @override
  String get profileimg => 'profilImg';

  @override
  String get ozgurluk => 'slobody';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Ak odídete, vaša registrácia bude vymazaná. si si istý?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Vo vašom profile a komentároch sa zobrazí špeciálny prémiový odznak.';

  @override
  String get isvicre => 'Švajčiarsko';

  @override
  String bolumDocid(Object doc) {
    return 'Sekcia $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'NAJKOMENTOVANEJŠIE';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Prvé kroky života na červenej planéte.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Chyba pri vytváraní četu: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'O tomto regióne zatiaľ neexistuje podrobná kronika ani vysvetlenie.';

  @override
  String get yukle => 'Nahrať';

  @override
  String get efsaneOlarakHatirlananBir => 'S hrdinom spomínaným ako legenda';

  @override
  String get hataOlustu1 => 'Vyskytla sa chyba:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Môžete začať od nuly alebo vytvoriť svoj príbeh v priebehu niekoľkých sekúnd pomocou našej pripravenej šablóny.';

  @override
  String get girisYapKayitOl => 'Prihláste sa / Zaregistrujte sa';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Správa prijatá v popredí: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Premenovať miestnosť';

  @override
  String get onemliBilgilendirme => '⚠️ DÔLEŽITÉ INFORMÁCIE';

  @override
  String get isimsizDugum => 'Uzol bez názvu';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ pred 30 mesiacmi';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Bezpečne aktualizujte heslo svojho účtu.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Zatiaľ nemáte žiadnu históriu čítania.\\nZačnite čítať príbeh!';

  @override
  String bolumI11(Object i) {
    return 'Sekcia $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'RIZIKOVÝ BOD OPUSTENIA';

  @override
  String get gizliGucSessizceHallederim => 'Skrytá sila – zvládam ju potichu';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Keď ste otvorili oči, ocitli ste sa na neznámom ostrove. Pred vami sú dve cesty...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Vitajte, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Chyba prihlásenia Google: $e';
  }

  @override
  String get cikVeSil => 'Ukončiť a vymazať';

  @override
  String get codexIkiAnaHikaye =>
      'Kódex ponúka dva hlavné formáty príbehov:\\n\\n• Normálny príbeh: Písanie kapitol v tradičnom knižnom štýle.\\n• Príbeh četu: Rozprávanie príbehov vo formáte správ (dialóg v štýle WhatsApp).\\n\\nKapitoly môžete pridávať, upravovať a publikovať v oboch formátoch.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Mesačné predplatné Codex Premium poskytuje:\\n\\n• Zážitok bez reklám\\n• 45 kódexových mincí každý mesiac\\n• Exkluzívny prémiový odznak vo vašom profile a komentároch\\n\\nPredplatné sa spravuje prostredníctvom služby Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Používateľské meno Twitter/X';

  @override
  String get bolumSayisi => 'Počet epizód';

  @override
  String get kitaplikta => 'v knižnici';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Uveďte 2 rôzne rozhodnutia, ktoré môže čitateľ urobiť.';

  @override
  String get yazarOnaylariMaviTik => 'Schválenie autora (modrá značka)';

  @override
  String get yayinlananHikaye => 'UVEREJNENÝ PRÍBEH';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Kliknutím vyššie zobrazíte špeciálne oznámenie pre používateľov, ktorí otvoria aplikáciu.';

  @override
  String get yayinlaniyor => 'Zverejňuje sa...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price minca/mesiac';
  }

  @override
  String get farkliHesaplaGirisYap => 'Prihláste sa/odhláste sa s iným účtom';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Táto správa bude odoslaná všetkým používateľom platformy bez výnimky. Prosím, používajte opatrne.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Čas sa kráti. Nájdeme pravdu?';

  @override
  String get yazarStudyosu1 => 'ŠTÚDIO SPISOVATEĽA';

  @override
  String get secki => 'VÝBER';

  @override
  String get danismanPlanYaparim => 'Konzultant – robím plány';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Keď som stál na poslednom okraji vesmíru, nebolo už nič, na čo by som sa mohol obzerať. Len šepot a žiarivá spomienka.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Chyba nahrávania hlasovej poznámky: $e';
  }

  @override
  String get herTurluSoruVe => 'Pre akékoľvek otázky a návrhy';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Ľahký dážď a rytmus lofi v synchronizácii s čítačkami v tichej miestnosti';

  @override
  String get profilCodex1 => '- Profil - Kódex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Chyba prehrávania hudby: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Klepnutím na ikonu komentára v spodnej časti obrazovky čítania napíšete komentár ku kapitole. Môžete tiež vybrať odsek a zanechať vložený komentár priamo v tejto konkrétnej časti.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Včera $DateFormat.Hm().format(dátum)';
  }

  @override
  String get gozDinlendirmeMaviIsik =>
      '👁 Očná opierka (filter modrého svetla)';

  @override
  String get podcastTarzi => 'štýl podcastu';

  @override
  String get tumHikayeler => 'Všetky príbehy';

  @override
  String get baslangic => 'Štart';

  @override
  String get kararAnketiEkle => 'Pridať prieskum rozhodnutí';

  @override
  String get buttonInTheBottom =>
      'v dolnom menu vytvoríte nový príbeh. Pridajte názov, titulný obrázok, kategóriu, značky a informácie o postave. Potom si vyberte medzi';

  @override
  String get dileGoreBildirimGonder => 'ODOSLAŤ OZNÁMENIE PODĽA JAZYKA';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Kliknite na príbeh na domovskej stránke alebo v sekcii Preskúmať. Na stránke s podrobnosťami o príbehu';

  @override
  String get oGeceSokakLambalari2 =>
      'Pouličné osvetlenie tú noc nikdy nezhaslo. Ale tma bola ostrejšia ako kedykoľvek predtým...';

  @override
  String get interaktif => 'interaktívne';

  @override
  String get codexYazari => 'Autor kódexu';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Chyba pri čítaní prejdení prstom (kontrola pravidiel): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Prihlásením sa na odber tohto autora získate prístup k exkluzívnym epizódam, obsahu zo zákulisia a privilégiám komunity autorov.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inHourss ago';
  }

  @override
  String get comez => 'nováčik';

  @override
  String get introduceTuCorreoPara =>
      'Introduce tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'Oznámenie podľa jazyka';

  @override
  String get topluAlimdaBolumUcreti => 'Sekčný poplatok za hromadný nákup';

  @override
  String get fotograf => 'fotografiu';

  @override
  String get donusumOrani => 'Konverzný pomer';

  @override
  String get kategoriSecin => 'Vyberte kategóriu';

  @override
  String get netGelirYazaraKalan => 'Čistý príjem (zvyšok autorovi)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'V kapitolách so zvukovým rozprávaním sa otvorí prémiový audio prehrávač. Ponúka funkcie ako sledovanie textu v štýle karaoke, ekvalizér, záložky, ovládanie rýchlosti, časovač vypnutia a sťahovanie.';

  @override
  String get geceOkumalari => 'Nočné čítania';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'Vo vašom profile a komentároch sa zobrazí exkluzívny odznak.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'Tento príbeh je zadarmo. Ak chcete začať zarábať mince, zmeňte možnosti tvorby cien v nastaveniach.';

  @override
  String get kullaniciDuzeltildi => '] opravené používateľom.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Všetko je tu úplne iné, ako sa zdá...';

  @override
  String get genelBakis => 'PREHĽAD';

  @override
  String countKisi(int count) {
    return '$count ľudí';
  }

  @override
  String hataE1(Object e) {
    return 'Chyba: $e';
  }

  @override
  String get secenekB => 'Možnosť B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:povedal|opýtal sa|kričal|zašepkal|povedal)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODEXOVÁ MINCA';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins sú virtuálnou menou v aplikácii. Môžete ich získať:\\n\\n• Denným prihlásením\\n• Čítaním príbehov\\n• Odchádzaním\\n• Získavaním odznakov s úspechmi\\n• Vysokou priečkou v rebríčku\\n\\nMôžete si tiež kúpiť mince z obchodu Coin Store cez Google Play.';

  @override
  String get yonetDuzenle => 'Spravovať a upravovať';

  @override
  String get sonSoruSeninHikyen =>
      'Posledná otázka: Ako by mal váš príbeh skončiť?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Môžete začať čítať stlačením tlačidla. Na obrazovke čítania môžete zmeniť veľkosť textu, písmo, riadkovanie a tému čítania (svetlá, tmavá, sépia, papier).';

  @override
  String get tamamlandi1 => 'dokončené';

  @override
  String get takipciler => 'nasledovníkov';

  @override
  String get dugum => 'Uzol';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Pridajte sa k nám a napíšte svoj vlastný príbeh, diskutujte s komunitou a podobne.';

  @override
  String get premiumEserinizBulunmuyor => 'Nemáte prémiovú prácu';

  @override
  String get huzun => '#smútok';

  @override
  String get buyukSavaslarVeZaferler => 'Veľké bitky a víťazstvá';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Vracia sa CompleteProfileScreen';

  @override
  String get takipEt => 'SLEDOVAŤ';

  @override
  String get noPremiumStoriesYet => 'Zatiaľ žiadne prémiové príbehy';

  @override
  String get turkceTr => 'turečtina (TR)';

  @override
  String get islemler => 'Transakcie';

  @override
  String get dengeliOkuma => 'VYVÁŽENÉ ČÍTANIE';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Prenasledujú nás tiene minulosti...';

  @override
  String get ortKalmaSuresi => 'Priem. Dĺžka pobytu';

  @override
  String get kufur1 => 'nadávka1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Sekcia: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Pomôžte tomuto autorovi vytvárať lepšie príbehy a vytvárať nové svety tým, že ho podporíte! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Prepojte svoj príbeh so zverejneným vašim príbehom.';

  @override
  String get aktifKullanicilarGorecek => 'Aktívne (používatelia uvidia)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders číta v tejto časti';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Objavte - Kódex';
  }

  @override
  String get butonunaTiklayin => 'Kliknite na tlačidlo.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'Musím vám povedať veľké tajomstvo... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerPočet ľudí práve číta tento príbeh s vami';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Diskusie - Kódex';
  }

  @override
  String get channelNameOnProfile => 'Názov kanála v profile';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Chyba úvodnej správy: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'AKTÍVNE HODINY ČÍTANIA DŇA';

  @override
  String get profilimCodex => 'Môj profil - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Kliknutím na , môžete vidieť všetky príbehy, ktoré ste čítali, poslednú epizódu, ktorú ste prerušili, a čas čítania.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTICKÁ] ProfileCheckWrapper -> Vraciam sa na hlavnú obrazovku!';

  @override
  String get bunuOkuyanlarSunuDa => 'Ľudia, ktorí toto čítajú, čítajú aj toto';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Tu môžete spravovať oznámenia, ktoré sa objavia, keď používatelia otvoria aplikáciu alebo webovú stránku, ich trvanie a mieru zobrazenia/kliknutia.';

  @override
  String get banaGercektenGuveniyorMusun => 'Naozaj mi veríš?';

  @override
  String get yazaski => 'SummerLove';

  @override
  String get kagit1 => 'papier';

  @override
  String get chaptersWithAudioNarration =>
      'Kapitoly so zvukovým rozprávaním otvárajú prémiový audio prehrávač so sledovaním textu v štýle karaoke, ekvalizérom, záložkami, ovládaním rýchlosti, časovačom spánku a možnosťami sťahovania.';

  @override
  String get isimsizEser => 'Dielo bez názvu';

  @override
  String get henuzHikayeBulunamadi => 'Zatiaľ sa nenašli žiadne príbehy';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Preskúmať - Kódex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Zvuk, ktorý počujete, keď zavriete oči, je v skutočnosti tichý výkrik minulosti.';

  @override
  String get kullaniciYok => 'Žiadni používatelia!';

  @override
  String get str1824Yas => '18 - 24 rokov';

  @override
  String get yorumOrani => 'Hodnotenie komentárov';

  @override
  String get isimsizKitap => 'Kniha bez názvu';

  @override
  String get muzikJustaudioIleBaslatildi => 'Hudba začala s just_audio.';

  @override
  String get terkNoktasi => '🔴 Bod opustenia';

  @override
  String get italya => 'Taliansko';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount mince';
  }

  @override
  String get sistemYapilandirma => 'SYSTÉM A KONFIGURÁCIA';

  @override
  String diffinminutesDkOnce(Object diff) {
    return 'Pred $diff.inminútami';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'Čo robíš vo voľnom čase?';

  @override
  String get ara => 'Hľadať...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return 'Pred $diff.v hodinách';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned mince';
  }

  @override
  String get acilisPopupDuyurulari => 'Otváranie kontextových oznámení';

  @override
  String get zorBirKararVermek =>
      'Musíte urobiť ťažké rozhodnutie. Čokoľvek robíš?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] páčilo sa mi niečo, čo ste zdieľali.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin => 'Nech otvorí tajné dvere na hrade';

  @override
  String get sistemMesaji => 'Systémová správa';

  @override
  String get codex => 'Kódex ✨';

  @override
  String get hedefDil => 'Cieľový jazyk';

  @override
  String get ozet => 'SÚHRN';

  @override
  String get satislar => 'PREDAJ';

  @override
  String get odemeler => 'PLATBY';

  @override
  String get magaza => 'PREDAJ';

  @override
  String get belirtmekIstemiyorum => 'Radšej Nehovor';

  @override
  String get sohbetEt => 'Chat';

  @override
  String get begeni => 'Ako';

  @override
  String get yeniYanit => 'Nová odpoveď';

  @override
  String get konumIzniReddedildi => 'Povolenie na umiestnenie bolo odmietnuté';

  @override
  String get harikaBirHikayeYaz => 'Napíšte skvelý príbeh!';

  @override
  String get paylas => 'zdieľať';

  @override
  String get yolunSonuBelirsiz => 'Koniec cesty je neistý...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Zárobok, nákup a zodpovednosť';

  @override
  String get codexWrapped1 => 'Kódex zabalený';

  @override
  String get memberAddedSuccessfully => 'Člen bol úspešne pridaný!';

  @override
  String get addMember => 'Pridať člena';

  @override
  String get searchByUsername => 'Hľadať podľa používateľského mena...';

  @override
  String get shareChannel => 'Zdieľať kanál';

  @override
  String get addMembers1 => 'Pridať členov';

  @override
  String get editChannel1 => 'Upraviť kanál';

  @override
  String get deleteChannel => 'Odstrániť kanál';

  @override
  String get thisActionCannotBeUndone => 'Túto akciu nie je možné vrátiť späť';

  @override
  String get deleteChannel1 => 'Odstrániť kanál?';

  @override
  String get leaveChannel => 'Opustiť kanál';

  @override
  String get youWillNoLongerReceiveMessages => 'Už nebudete dostávať správy';

  @override
  String get leaveChannel1 => 'Chcete opustiť kanál?';

  @override
  String get inviteOthersToJoin => 'Pozvite ostatných, aby sa pridali';

  @override
  String get channelId => 'ID kanála';

  @override
  String get channelIdCopiedToClipboard =>
      'ID kanála bolo skopírované do schránky';

  @override
  String get channelOwner => 'VLASTNÍK KANÁLA';

  @override
  String get roomManagement => 'RIADENIE MIEST';

  @override
  String get changePassword1 => 'Zmeniť heslo';

  @override
  String get detayPaneli => 'Panel podrobností';

  @override
  String get dilLanguage => 'Jazyk';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Systém opravy';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Napíšte údernú vetu alebo citát, aby ste prilákali čitateľov.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Môžete pridať krátky podnadpis alebo kontext.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Nahrajte vlastnú fotografiu pozadia alebo prispôsobte farebné prechody.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'Dajte svojmu príbehu výrazný názov';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Vlastním autorské práva na tento príbeh.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Tento príbeh obsahuje obsah pre dospelých.';

  @override
  String get codexOriginals1 => 'Codex Originals';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Najčítanejšie a najdiskutovanejšie príbehy v komunite';

  @override
  String get enCokOkunan10Hikaye => '10 najčítanejších príbehov';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Mágia, dobrodružstvo, škola a pohlcujúce vesmíry';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Vysoko hodnotené skryté drahokamy čakajúce na objavenie';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Spravujte zabezpečenie svojho účtu a používateľské preferencie.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Zarábajte na svojich dielach, aktualizujte svoj status autora a pripájajte sa k udalostiam.';

  @override
  String get toplulukEtkinlikler => 'Komunita a udalosti';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Pravidlá platformy, podmienky používania a zásady ochrany osobných údajov.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Prístup k nástrojom na správu systému, moderovanie, financie a predvádzanie.';

  @override
  String get kutuphane => 'Knižnica';

  @override
  String get romanVeyaOykuKurgusuOlusturun =>
      'Vytvorte román alebo fikciu príbehu';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Tento kanál je určený pre upozornenia v aplikácii.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Posiela upozornenia emodži na základe jazyka zariadenia.';

  @override
  String get addPeopleToRoom => 'Pridať ľudí do miestnosti';

  @override
  String get searchMembers1 => 'Vyhľadajte členov';

  @override
  String get noAccessibleMembersFound =>
      'Nenašli sa žiadni prístupní členovia.';

  @override
  String get roomName => 'Názov miestnosti';

  @override
  String get categoryName => 'Názov kategórie';

  @override
  String get voiceRoomFree => 'Hlasová miestnosť (zadarmo)';

  @override
  String get imageUrlOptional => 'Webová adresa obrázka (voliteľné)';

  @override
  String get perdePitch => 'Smola';

  @override
  String get syncStats => 'Synchronizovať štatistiky';

  @override
  String get shareToChannel => 'Zdieľať na kanáli';

  @override
  String commentCountYorum(int count) {
    return '$count Komentáre';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Príbehy • $stories Nasledovatelia';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle – vytvorené pomocou Codexu';
  }

  @override
  String priceCoinAy(String price) {
    return '$price Mince/mesiac';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes min';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Slová';
  }

  @override
  String durumStatus(String status) {
    return 'STAV: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'VEĽKOSŤ LOGA: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'DÁTUM: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Zadajte značku a stlačte kláves Enter';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Zadajte názov znaku a stlačte kláves Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Exkluzívnu sériu si môžete prečítať iba na Codexe';

  @override
  String codexWrappedYear(String year) {
    return 'Kódex zabalený $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 Zabalený kódex $year';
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
    return 'Som $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ Opravený systém: $result';
  }

  @override
  String get varsayilan => 'DEFAULT';

  @override
  String get ornBolum4tenDiyalog =>
      'Napríklad nezabudnuteľný dialóg zo štvrtej kapitoly...';

  @override
  String get profilFotografiSubtitle =>
      'Kruhový avatar, ktorý sa zobrazí vo vašich príbehoch a komentároch.';

  @override
  String get kapakFotografiSubtitle =>
      'Široký vizuál, ktorý sa zobrazí v hornej časti vášho profilu. Odporúčané: 1500 x 500 pixelov';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName vám daroval kapitolu „$senderName“!';
  }

  @override
  String get birOkur => 'Čitateľ';

  @override
  String get codysStudyo => 'CODYHO ŠTÚDIO';

  @override
  String get yeniCodysTeaserOlustur => 'Vytvorte nový Codyho upútavku';

  @override
  String get codysYayinla => 'Publikovať Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Zverejnite Codyho upútavku v službe Preskúmať';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Story Connection (voliteľné)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Prepojte svoju Codyho upútavku s jedným z vašich publikovaných príbehov.';

  @override
  String get alintiTeaserMetni => '2. Text citácie a upútavky';

  @override
  String get yazarNotuAciklama => '3. Poznámka autora / popis (voliteľné)';

  @override
  String get gorselDegradeTasarimi => '4. Vizuálny a gradientný dizajn';

  @override
  String get bagimsizCodys => 'Nezávislý Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Nemáte žiadne zverejnené príbehy. Cody\'s môžete publikovať aj nezávisle.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Ak chcete zdieľať Cody\'s, musíte sa prihlásiť.';

  @override
  String get codysBasariylaYayinlandi => 'Cody je úspešne zverejnený! 🎉';

  @override
  String get codysOlusturCodex => 'Vytvorte Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Naozaj chcete odstrániť uzol \"$title\"?';
  }

  @override
  String dugumSilindi(String title) {
    return '„$title“ bolo odstránené.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Prečítajte si tento úžasný interaktívny príbeh v aplikácii Codex: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Napíšte krátky popis, aby ste čitateľov zaujali. Toto je ukážkový text pre váš príbeh...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Heslo sa nepodarilo vytvoriť: $error';
  }

  @override
  String get buradanBaslaUst => '1. ZAČNITE TU';

  @override
  String get hikayeSonuUst => 'KONIEC PRÍBEHU';

  @override
  String get kararNoktasiUst => 'BOD ROZHODNUTIA';

  @override
  String get son => 'Koniec';

  @override
  String get eksik => 'Chýba';

  @override
  String get baslikZorunlu => 'TITLE *';

  @override
  String get kategoriZorunlu => 'KATEGÓRIA *';

  @override
  String get dilZorunlu => 'JAZYK *';

  @override
  String get hedefKitle => 'CIEĽOVÉ PUBLIKUM';

  @override
  String get kapakResmiUst => 'TITULNÝ OBRÁZOK';

  @override
  String get orijinal => 'Originál';

  @override
  String get isimsizHikaye => 'Príbeh bez názvu';

  @override
  String get azOnce => 'Práve teraz';

  @override
  String get begen => 'Ako';

  @override
  String get yorum => 'Komentujte';

  @override
  String get hediye => 'Darček';

  @override
  String get geri => 'Späť';

  @override
  String get yetiskin => 'Zrelý';

  @override
  String get karakterler => 'Postavy';

  @override
  String get evet => 'áno';

  @override
  String get hayir => 'Nie';

  @override
  String get genel => 'generál';

  @override
  String get detaylar => 'Podrobnosti';

  @override
  String get ayarlar => 'Nastavenia';

  @override
  String get yeniHikayeOlustur => 'Vytvoriť nový príbeh';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Definujte základné informácie o svojom príbehu';

  @override
  String get anonim => 'Anonymný';

  @override
  String get bolumlerUpper => 'KAPITOLY';

  @override
  String get yazarUpper => 'AUTOR';

  @override
  String get yorumlarUpper => 'KOMENTÁRE';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'INTERAKTÍVNY';

  @override
  String get goruntulenmeStat => 'Zobrazenia';

  @override
  String get begeniStat => 'Páči sa mi';

  @override
  String get yorumStat => 'Komentáre';

  @override
  String get kelimeStat => 'Slová';

  @override
  String get okumaStat => 'Čítať čas';

  @override
  String get yayinTarihiLabel => 'Dátum zverejnenia';

  @override
  String get durumLabel => 'Stav';

  @override
  String get dilLabel => 'Jazyk';

  @override
  String get telifLabel => 'Autorské práva';

  @override
  String get hedefKitleLabel => 'Cieľové publikum';

  @override
  String get kelimeSuffix => 'slová';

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
  String get readsCountSuffix => 'Číta';

  @override
  String get likesCountSuffix => 'Páči sa mi';

  @override
  String get collectionNightReadsTitle => 'Nočné čítanie';

  @override
  String get collectionNightReadsSubtitle =>
      'Pohlcujúce mysteriózne a thrillerové príbehy pred spaním';

  @override
  String get collectionEpicWorldsTitle => 'Epické svety';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Čarovné kráľovstvá, draci a legendárne cesty';

  @override
  String get collectionHeartbeatTitle => 'Tlkot srdca';

  @override
  String get collectionHeartbeatSubtitle =>
      'Vášnivé romániky, nezabudnuteľné stretnutia a intenzívne emócie';

  @override
  String get tagTrailers => '🎬 Upútavky';

  @override
  String get tagAudio => '🎙️ Zvuk';

  @override
  String get tagNewDiscoveries => '✨ Nové objavy';

  @override
  String get startCodysFeed => 'Spustite Cody\'s Feed';

  @override
  String get firstChapter => 'Kapitola 1';

  @override
  String get untitledBook => 'Kniha bez názvu';

  @override
  String get tagGlobal => 'globálne';

  @override
  String get enYeni => 'Najnovšie';

  @override
  String get sonuc => 'Výsledky';

  @override
  String get aboutUs => 'O nás';

  @override
  String get rules => 'Pravidlá komunity';

  @override
  String get contact => 'Kontakt a podpora';

  @override
  String get legalNotice => 'Právne upozornenie';

  @override
  String get aboutUsTitle => 'O kódexe';

  @override
  String get aboutUsContent =>
      'VÍTAJTE V CODEX – BUDÚCNOSŤ DIGITÁLNEHO ROZPRÁVANIA PRÍBEHOV\n\n1. KTO SME\nCodex je interaktívna platforma na čítanie príbehov a tvorivé písanie novej generácie určená pre čitateľov a autorov na celom svete. Spájame pohlcujúci vizuálny dizajn, naratívny výber založený na pobočkách, komunitné diskusie a speňaženie tvorcov do plynulého multiplatformového zážitku dostupného na webe, iOS a Androide.\n\n2. INTERAKTÍVNY ZÁŽITOK Z ČÍTANIA\n- Reader Choices: Tvarujte dej v kľúčových styčných bodoch a preskúmajte alternatívne konce.\n- Cody Short Quotes: Objavte podmanivé príbehové momenty, citáty a upútavky vytvorené pomocou vlastných kariet s prechodom.\n- Zvuk a rozprávanie: Počúvajte príbehy s bohatým zvukom rozprávania a pohlcujúcim prehrávaním zvukovej stopy.\n- Živé diskusie a priame komentáre: Spojte sa s ostatnými čitateľmi priamo v odsekoch kapitol.\n\n3. PRE SPISOVATEĽOV A TVORCOV\n- Speňaženie pre autorov: Zarábajte zo svojich príbehov prostredníctvom prémiových zámkov kapitol, tipov pre čitateľov a exkluzívnych odberov autorov.\n- Creator Studio: Vytvárajte príbehy, spravujte hárky postáv, nastavte uzly pobočiek, sledujte analýzy a prispôsobte ceny odomknutia kapitol.\n- Odznaky overených autorov: Budujte si reputáciu, získajte zviditeľnenie na trendových billboardoch a vyberajte si zárobky priamo na svoj bankový účet.\n\n4. GLOBÁLNA DOSTUPNOSŤ\nKódex je lokalizovaný do 60 globálnych jazykov s okamžitým prekladom a responzívnym webovým dizajnom, ktorý umožňuje rozprávačom a čitateľom na každom kontinente.\n\nMisia: Umožniť každému hlasu rozprávať svoj príbeh a poskytnúť čitateľom neobmedzené pohlcujúce svety.';

  @override
  String get communityRulesTitle => 'Pokyny pre komunitu a pravidlá pre obsah';

  @override
  String get communityRulesContent =>
      'POKYNY PRE KOMUNITU KÓDEXU A ZÁSADY OBSAHU\nPosledná aktualizácia: 2026\n\n1. RESPEKT A BEZPEČNOSŤ\nCodex je vítajúcou komunitou pre kreatívne vyjadrenie. Dodržiavame nulovú toleranciu pre:\n– obťažovanie, šikanovanie, vyhrážky alebo nenávistné prejavy zamerané na rasu, etnickú príslušnosť, náboženstvo, postihnutie, pohlavie alebo sexuálnu orientáciu.\n- Doxxing, zdieľanie súkromných osobných údajov alebo vydávanie sa za iných jednotlivcov alebo tvorcov.\n\n2. DUŠEVNÉ VLASTNÍCTVO & ORIGINÁLNE DIELO\n- Ponechávate si 100 % svojich práv duševného vlastníctva pre pôvodné príbehy zverejnené na Codexe.\n- Plagiátorstvo, kopírovanie, prekladanie bez výslovného povolenia alebo nahrávanie diel chránených autorskými právami je prísne zakázané.\n- Opakované porušovanie autorských práv má za následok trvalé pozastavenie účtu a odstránenie obsahu.\n\n3. VYZRELENÝ A CITLIVÝ OBSAH\n- Príbehy s tematikou pre dospelých (násilie, explicitná romantika, psychologické trilery) musia byť pri zverejnení riadne označené štítkom 18+.\n- Neoznačený explicitný obsah alebo obsah, ktorý ubližuje neplnoletým, bude okamžite natrvalo odstránený.\n\n4. FÉROVÉ VYUŽÍVANIE A SPRÁVANIE KOMUNITY\n- Nespamujte sekcie komentárov, diskusné fóra alebo zoznamy na čítanie s propagačnými odkazmi alebo irelevantným obsahom.\n- Manipulácia s čítacími metrikami, umelé zvyšovanie hlasov alebo prepady účtov sú prísne zakázané.';

  @override
  String get contactUsTitle => 'Kontaktné centrum a centrum pomoci';

  @override
  String get contactUsContent =>
      'POTREBUJETE POMOC ALEBO MÁTE OTÁZKY? SME TU PRE VÁS\n\n1. E-MAIL OFICIÁLNEJ PODPORY\nAk potrebujete technickú pomoc, otázky týkajúce sa účtu, otázky týkajúce sa platieb/peňaženky alebo všeobecnú spätnú väzbu:\n- E-mail: hello@codexstories.com\n- Typický čas odozvy: do 24-48 pracovných hodín.\n\n2. PODPORA PRE AUTORA A OVEROVANIE\nAk ste autorom, ktorý žiada o overený stav odznaku, partnerstvo s výnosmi z predplatného alebo otázky týkajúce sa zmluvy:\n– Predpona predmetu: [Podpora pre autora] alebo [Žiadosť o overenie]\n- Pošlite na adresu: hello@codexstories.com\n\n3. OZNÁMENIA O STIAHNUTÍ AUTORSKÝCH PRÁVA A DMCA\nAk sa domnievate, že obsah na Codexe porušuje vaše autorské práva, uveďte:\n- Identifikácia diela chráneného autorskými právami.\n- URL/odkaz na materiál porušujúci autorské práva.\n- Doklad o vlastníctve a kontaktné údaje.\n- Pošlite na adresu: hello@codexstories.com s predmetom [Oznámenie DMCA].\n\n4. SOCIÁLNE A KOMUNITNÉ\nSledujte naše oficiálne kanály pre aktualizácie platformy, súťaže v písaní a výzvy v čítaní.';

  @override
  String get legalDisclosureFullContent =>
      'PRÁVNE INFORMÁCIE, PRAVIDLÁ SPÄŤŇOVANIA A VYLÚČENIE ZODPOVEDNOSTI\nPosledná aktualizácia: 2026\n\n1. EKONOMIKA DIGITÁLNYCH MINCÍ\n- Mince zakúpené v rámci Codexu sú virtuálny tovar v aplikácii, ktorý sa používa výhradne na odomknutie prémiových kapitol, autorov tipov a prístup k exkluzívnemu obsahu.\n- Virtuálne mince neobsahujú žiadny peňažný ekvivalent a nemožno ich vrátiť ani previesť mimo platformy.\n\n2. ZÁROBKY A VÝBERY SPISOVATEĽOV\n- Overení autori, ktorí zarábajú mince prostredníctvom zamknutých kapitol, predplatiteľských preukazov a tipov, môžu požiadať o vyplatenie fiat prostredníctvom Peňaženky pre spisovateľov.\n- Žiadosti o výplatu podliehajú minimálnym limitom na výber, štandardnému overeniu spracovania a regionálnym daňovým predpisom.\n\n3. POPLATOK PLATFORMY A PREVÁDZKOVÉ NÁKLADY\n- Codex si ponecháva štandardný poplatok za platformu na pokrytie serverovej infraštruktúry, cloudového úložiska dát, provízií za spracovanie platieb a nepretržitej údržby funkcií.\n\n4. ZRIEKNUTIE SA ZODPOVEDNOSTI\n- Všetky príbehy, komentáre a diskusie vytvorené používateľmi predstavujú výlučne názory príslušných autorov.\n- Codex nezaručuje, že služba bude neprerušovaná alebo bezchybná, ale usiluje o maximálnu spoľahlivosť a integritu údajov.';

  @override
  String get webGuestBannerText =>
      'Ak si chcete prečítať príbehy a kapitoly o Kódexe, prihláste sa.';

  @override
  String get storyPricingSettings => 'Nastavenia cien príbehov';

  @override
  String get manageStory => 'Spravovať';

  @override
  String get notificationsSeoDesc => 'Codex Notifications and Feedback Center.';

  @override
  String get notificationsSubtitle =>
      'Aktivita na vašich príbehoch, interakcie s čítaním a oznámenia komunity';

  @override
  String get markAllReadSuccess =>
      'Všetky upozornenia boli označené ako prečítané.';

  @override
  String get supportAndFeedback => 'Podpora a spätná väzba';

  @override
  String get noNotificationsYet => 'Zatiaľ žiadne upozornenia.';

  @override
  String get contactCodexTeam => 'Kontaktujte Codex Team';

  @override
  String get contactCodexTeamDesc =>
      'Podeľte sa s nami o svoju spätnú väzbu, nápady na funkcie alebo technické problémy.';

  @override
  String get feedbackSentSuccess =>
      'Vaša spätná väzba bola úspešne odoslaná. dakujem!';

  @override
  String get loginToViewNotifications =>
      'Ak chcete zobraziť upozornenia, prihláste sa';

  @override
  String get leaderboardSeoDesc =>
      'Rebríček kódexu: Top hodnotení spisovatelia, trendové diela a najaktívnejší čitatelia.';

  @override
  String get leaderboardSubtitle =>
      'Špičkoví spisovatelia, trendy diela a najaktívnejší čitatelia v kódexe';

  @override
  String get metricReads => 'Číta';

  @override
  String get liste => 'Zoznam';

  @override
  String get alinti => 'Citovať';

  @override
  String get kategorilerVeKanallar => 'Kategórie a kanály';

  @override
  String get tartismaBaslatAciklama =>
      'Podeľte sa o svoje myšlienky s komunitou, pýtajte sa alebo diskutujte o teóriách.';

  @override
  String get reklamKoduHtmlScript =>
      'Kód reklamy (HTML / Script / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'rýchlo zverejniť';

  @override
  String get gundemdekiKonular => 'Populárne témy';

  @override
  String get ilkTartismayiSenBaslat =>
      'Zatiaľ tu nie sú otvorené žiadne témy. Buďte prvý, kto začne diskusiu!';

  @override
  String get etiketEkleHint => 'Pridať značky (napr. #fantasy, #characters)...';

  @override
  String get tartismaIcerigi => 'Obsah diskusie';

  @override
  String get hikayeBagla => 'Pripojte príbeh';

  @override
  String get reklamKoduHint =>
      'Sem prilepte svoj kód <script>...</script> alebo <ins class=\'adsbygoogle\'>...</ins>';

  @override
  String get inceleDetay => 'Preskúmajte';

  @override
  String get sohbetlerdeAra => 'Hľadať v chatoch...';

  @override
  String get bannerBaslik => 'Názov bannera';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Povolí natívne a skriptové umiestnenia reklamy na webe.';

  @override
  String get saatOnce => 'pred hodinami';

  @override
  String get lutfenBirBaslikGirin => 'Zadajte názov';

  @override
  String get sponsorlu => 'Sponzorované';

  @override
  String get sponsorluIcerik => 'Sponzorovaný obsah';

  @override
  String get gorsel => 'Obrázok';

  @override
  String get kanallardaAra => 'Hľadať v kanáloch...';

  @override
  String get sen => 'vy';

  @override
  String get tartismaBasariylaOlusturuldu =>
      'Diskusia bola úspešne zverejnená!';

  @override
  String get oku => 'Prečítajte si';

  @override
  String get tartismaIcerikHint =>
      'Aké sú vaše myšlienky? Sem napíš podrobnosti...';

  @override
  String get hikayeSec => 'Vyberte príbeh';

  @override
  String get tartismaBasligiHint =>
      'Napíšte pútavý názov zhrňujúci hlavnú tému...';

  @override
  String get sponsorluIcerikAciklama =>
      'Vybrané odporúčania a oznámenia vydavateľov pre našu komunitu.';

  @override
  String get baglantiPanoyaKopyalandi => 'Odkaz bol skopírovaný do schránky!';

  @override
  String get haftaninYazarlari => 'Spisovatelia týždňa';

  @override
  String get egik => 'kurzíva';

  @override
  String get birHataOlustu => 'Vyskytla sa chyba';

  @override
  String get teoriVeInceleme => 'Teória a prehľad';

  @override
  String get yenile => 'Obnoviť';

  @override
  String get gorselEkle => 'Pridať obrázok';

  @override
  String get ayarlarBasariylaKaydedildi => 'Nastavenia boli úspešne uložené!';

  @override
  String get lutfenBirIcerikGirin => 'Zadajte obsah diskusie';

  @override
  String get yazarlarYukleniyor => 'Načítavam autorov...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Vlastné nastavenia sponzora / propagačného bannera';

  @override
  String get sonucBulunamadi => 'Nenašli sa žiadne výsledky';

  @override
  String get ornekBannerAciklama =>
      'napr.: Objavte našu novú fantasy sériu už teraz!';

  @override
  String get yeniBirTartismaBaslat => 'Začať novú diskusiu';

  @override
  String get iptal => 'Zrušiť';

  @override
  String get dakikaOnce => 'pred minútami';

  @override
  String get mesajlar => 'Správy';

  @override
  String get toplulukKurallariKisa =>
      'Používajte úctivý jazyk, varujte pred spoilermi a rešpektujte autorské práva.';

  @override
  String get ornekBannerBaslik => 'napr.: Odporúčaná kniha týždňa';

  @override
  String get birKanalSecin => 'Vyberte kanál';

  @override
  String get reklamAyarlariniKaydet => 'Uložiť nastavenia reklamy';

  @override
  String get bannerHedefBaglanti => 'Cieľový odkaz bannera (URL)';

  @override
  String get kanallar => 'Kanály';

  @override
  String get reklamlariEtkinlestir => 'Povoliť reklamy';

  @override
  String get tartismaBasligi => 'Názov diskusie';

  @override
  String get kalin => 'Tučné';

  @override
  String get hikayeAraHint => 'Vyhľadať názov príbehu alebo autora...';

  @override
  String get bagliHikaye => 'Priložený príbeh';

  @override
  String get yeniBirSohbetBaslatin =>
      'Vyhľadajte alebo použite tlačidlo novej správy a začnite četovať s čitateľom alebo spisovateľom.';

  @override
  String get tartismayiYayinla => 'Publikovať diskusiu';

  @override
  String get profil => 'Profil';

  @override
  String get yazarlikTavsiyesi => 'Poradenstvo pri písaní';

  @override
  String get kod => 'kód';

  @override
  String get reklamYonetimi => 'Správa reklám';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Podeľte sa o svoje myšlienky, teórie alebo otázky s komunitou...';

  @override
  String get reklamYonetimiAciklama =>
      'Nakonfigurujte reklamné a sponzorské priestory na webe.';

  @override
  String get toplulukKurallari => 'Pokyny pre komunitu';

  @override
  String get hikayeHakkinda => 'O príbehu';

  @override
  String get bannerAciklama => 'Popis bannera';

  @override
  String get bannerGorselUrl => 'Adresa URL obrázka bannera';

  @override
  String get direktMesajlar => 'Priame správy';

  @override
  String get kesfet => 'Preskúmajte';

  @override
  String get birSohbetSecin => 'Vyberte Chat';

  @override
  String get pulseSixtyLanguagesLiterature => 'Literatúra v 60 jazykoch';

  @override
  String get pulseAudioStoriesAndNarration => 'Zvukové príbehy a rozprávanie';

  @override
  String get pulseInteractiveAndCoAuthored => 'Interaktívne a viacautorské';

  @override
  String get pulseWriterAndReaderClubs => 'Kluby spisovateľov a čitateľov';

  @override
  String get appleSignInAdminTitle => 'Prihlásiť sa cez Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Zobraziť alebo skryť možnosť Prihlásiť sa cez Apple pre používateľov webu a mobilných zariadení.';

  @override
  String get secureAuthNote =>
      'Bezpečné a šifrované prihlásenie • Vaše súkromie je chránené';

  @override
  String get kitapKulubu => 'Knižný klub';

  @override
  String get yazarlikTavsiyeleri => 'Rady pre písanie';

  @override
  String get karakterAnalizi => 'Analýza postáv';

  @override
  String get evrenTasarimi => 'Tvorba sveta';

  @override
  String get sesliHikayeler => 'Zvukové príbehy';

  @override
  String get codexUyesi => 'Člen Codexu';

  @override
  String get tartisma => 'Diskusia';

  @override
  String get tumAkis => 'Všetky kanály';

  @override
  String get populerVeTrend => 'Populárne & Trendy';

  @override
  String get benimBasliklarim => 'Moje témy';

  @override
  String get okur => 'Čitateľ';

  @override
  String get anladim => 'ROZUMIEM';

  @override
  String get baglantiyiKopyala => 'Kopírovať odkaz';

  @override
  String get tartisBaglantiKopyalandi =>
      'Odkaz na diskusiu bol skopírovaný do schránky!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Naozaj chcete odstrániť tento komentár?';

  @override
  String get yorumuSil => 'Zmazať komentár';

  @override
  String get userProfileNotFoundDesc =>
      'Hľadaný profil používateľa neexistuje alebo bol zmazaný.';

  @override
  String get accountDeleted => 'Účet zmazaný';

  @override
  String get accountDeletedDesc =>
      'Tento používateľ zmazal svoj účet alebo účet už nie je aktívny.';

  @override
  String get yazaraAboneOl => 'Odoberať autora';

  @override
  String get jetonPaketleri => 'Balíčky mincí';

  @override
  String get codyBaglantisiKopyalandi =>
      'Odkaz Cody\'s bol skopírovaný do schránky!';

  @override
  String get seckinIcerik => 'Prémiový obsah';

  @override
  String get yazarProfilineGit => 'PREJSŤ NA PROFIL';

  @override
  String get kayitliKitaplar => 'Uložené príbehy';

  @override
  String get kutuphanemdeAraHint => 'Hľadať v knižnici (názov, autor)...';

  @override
  String get sonEklenenler => 'Nedávno pridané';

  @override
  String get sonOkunanlar => 'Nedávno prečítané';

  @override
  String get dilVeBolge => 'Jazyk a oblasť';

  @override
  String get gorselIipucu => 'Tip k obrázku';

  @override
  String get galeriyiAc => 'Otvoriť galériu';

  @override
  String get versiyon => 'Verzia';

  @override
  String get bugunKatildin => 'Dnes pripojený';

  @override
  String get bugunKatildi => 'Dnes pripojený';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Zatiaľ neodoberáte žiadneho autora.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Môžete odoberať svojich obľúbených autorov a podporiť ich.';

  @override
  String get toplamAbonelik => 'Celkovo odberov';

  @override
  String get sizeOzelAvantajlar => 'Vaše exkluzívne výhody:';

  @override
  String get bolumOkundu => 'kap. prečítaných';

  @override
  String get kararSorusu => 'Otázka na rozhodnutie';

  @override
  String get kararSorusuOrnek => 'napr. Mala by Sarah otvoriť dvere?';

  @override
  String get henuzAbonenizBulunmuyor => 'Zatiaľ nemáte žiadnych odberateľov.';

  @override
  String get satinAlAction => 'KÚPIŤ';

  @override
  String get tumunuSatinAl => 'Kúpiť všetky kapitoly';

  @override
  String get tumBolumleriTekSeferdeAc => 'Odomknúť všetky kapitoly naraz';

  @override
  String get tumBolumlerAcildi => 'Všetky kapitoly odomknuté! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'Ceny boli úspešne aktualizované! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Nastavte ceny kapitol a hromadného odomykania';

  @override
  String get yetersizBakiyeHata => 'Nedostatočný zostatok alebo nastala chyba.';

  @override
  String get readAction => 'Čítať';

  @override
  String get inceleAction => 'Zobraziť';

  @override
  String get yeniListeOlustur => 'Vytvoriť nový zoznam';

  @override
  String get koleksiyonOlusturuldu => 'Zbierka vytvorená!';

  @override
  String get listeyiSil => 'Zmazať zoznam';

  @override
  String get listeSilindi => 'Zoznam zmazaný.';

  @override
  String get inLibrary => 'V knižnici';

  @override
  String get addToLibrary => 'Pridať do knižnice';

  @override
  String get harikaExclamation => 'Skvelé!';

  @override
  String get abonelereSunulanAvantajlar => 'Výhody pre odberateľov:';

  @override
  String get toplamAbone => 'Celkovo odberateľov';

  @override
  String get communityNewsHeadline => 'Pulz komunity';

  @override
  String get communityLiveBadge => 'NAŽIVO';

  @override
  String communityUserJoined(String name) {
    return '$name sa pripojil(a) k Codexu! Vitajte! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name vydal(a) svoju prvú knihu: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name zdieľal(a) nový príbeh: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» je teraz v trendoch! 🔥';
  }

  @override
  String get communityJustNow => 'Práve teraz';

  @override
  String get communityViewAction => 'Zobraziť';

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
  String get exploreSubtitle => 'Objavujte príbehy, svety a autorov';

  @override
  String get popularGenres => 'Populárne žánre';

  @override
  String get genresCountSuffix => 'Žánre';

  @override
  String get curatedBadge => 'Vybrané';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'TRENDY';

  @override
  String get storyCountUnit => 'diel';

  @override
  String get codexOriginalBadge => 'CODEX ORIGINÁL';

  @override
  String get newReleases => 'Novinky';

  @override
  String get popularAuthors => 'Populárni autori';

  @override
  String get anonymousUser => 'Anonym';

  @override
  String get newBadge => 'NOVÉ';

  @override
  String get chapterDecisionPoll => 'ROZHODOVACIA ANKETA NA KONCI KAPITOLY';

  @override
  String get pollClosed => 'Ukončená';

  @override
  String pollSubtitleDesc(int count) {
    return 'Autor môže ďalšiu kapitolu vytvoriť podľa víťaznej možnosti • $count hlasov';
  }

  @override
  String pollVoteCount(int count) {
    return '$count hlasov';
  }

  @override
  String get endOfChapterPollTitle =>
      'Rozhodovacia / tipovacia anketa na konci kapitoly';

  @override
  String get addEndOfChapterPoll => 'Pridať anketu na koniec kapitoly';

  @override
  String get endOfChapterPollDesc =>
      'Čitatelia môžu na konci kapitoly hlasovať o vývoji príbehu.';

  @override
  String get updateChapterAndPollDesc =>
      'Aktualizovať zmeny a nastavenia ankety.';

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
