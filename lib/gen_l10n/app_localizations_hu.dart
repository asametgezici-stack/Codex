// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get appName => 'Codex';

  @override
  String get codyTitle => 'Codyék';

  @override
  String get codySubtitle => 'Csúsztatással új történeteket találhat';

  @override
  String get publish => 'Közzététel';

  @override
  String get selectStoryOptional => '1. Válassza a Sztorit (opcionális)';

  @override
  String get noStoryNeeded =>
      'Nem kell a bejegyzést egy történethez kapcsolnod.';

  @override
  String get independentPost => 'Független Post';

  @override
  String get selectColor => 'Válassza a Szín lehetőséget';

  @override
  String get sendMessage => 'Küldés üzenetként';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nA Codex alkalmazásban fedeztem fel ezt a nagyszerű Cody-t! ✨\nLetöltés most: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Cody létrehozása';

  @override
  String get livePreview => 'ÉLŐ ELŐNÉZET';

  @override
  String get quoteHint => 'Írj ide egy frappáns idézetet...';

  @override
  String get gradientPresets => 'Gradiens Presets';

  @override
  String get codySuccess => 'Cody sikeresen hozzáadva! 🎉';

  @override
  String get codyEmpty => 'Még nincs Codys.';

  @override
  String get saved => 'Mentve';

  @override
  String get savedTeasersSubtitle => 'Az Ön mentett bejegyzései';

  @override
  String get noSavedTeasers => 'Még nem mentett el egyetlen bejegyzést sem.';

  @override
  String get readingList => 'OLVASÁSLISTA';

  @override
  String get premiumMembership => 'Prémium tagság';

  @override
  String get premiumBenefit => 'Korlátlan olvasás és írás';

  @override
  String get readingHistory => 'A történelem olvasása';

  @override
  String get coinStore => 'Érmebolt';

  @override
  String get dayMode => 'Nappali mód';

  @override
  String get nightMode => 'Éjszakai mód';

  @override
  String get helpSupport => 'Súgó és támogatás';

  @override
  String get shareApp => 'Share App';

  @override
  String get viewProfile => 'Profil megtekintése';

  @override
  String get shareAppText =>
      'Codex - Történetolvasó és -író platform\n\nFedezzen fel több ezer történetet, írja meg sajátját!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Fedezze fel';

  @override
  String get noDiscoverContent => 'Még nincs felfedezhető tartalom.';

  @override
  String sharedTeaser(String title) {
    return 'Megosztott egy Codyt: $title';
  }

  @override
  String sentTo(String name) {
    return 'Elküldve: $name';
  }

  @override
  String get sendToFriend => 'Küldje el a barátnak';

  @override
  String get searchFriend => 'Barátok keresése...';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Mégsem';

  @override
  String get delete => 'Törölje';

  @override
  String error(String errorMessage) {
    return 'Hiba: $errorMessage';
  }

  @override
  String get loading => 'Betöltés...';

  @override
  String get trendingStories => 'Felkapott történetek 🔥';

  @override
  String get bestOfWeek => 'A hét legjobbja';

  @override
  String get bestOfWeekDesc => 'A legtöbb olvasott ezen a héten';

  @override
  String get hiddenGems => 'Rejtett drágakövek';

  @override
  String get hiddenGemsDesc => 'Várja, hogy felfedezzék';

  @override
  String get shortAndSweet => 'Rövid és édes';

  @override
  String get shortAndSweetDesc =>
      'Történetek, amelyeket egy ülésben befejezhet';

  @override
  String get featuredCollections => 'Kiemelt gyűjtemények';

  @override
  String get freshAuthors => 'FRISS SZERZŐK 🌟';

  @override
  String get waitingToBeDiscovered => 'FELFEDEZÉSRE VÁR 💎';

  @override
  String get whatsYourMood => 'milyen a hangulatod?';

  @override
  String get moodSad => 'Szomorú';

  @override
  String get moodExciting => 'Izgalmas';

  @override
  String get moodRomantic => 'Romantikus';

  @override
  String get moodScary => 'Ijesztő';

  @override
  String get moodRelaxing => 'Pihentető';

  @override
  String get moodMysterious => 'Titokzatos';

  @override
  String get moodFunny => 'Vicces';

  @override
  String get processing => 'Feldolgozás...';

  @override
  String get save => 'Mentés';

  @override
  String get update => 'Frissítés';

  @override
  String get add => 'Hozzáadás';

  @override
  String get close => 'Bezárás';

  @override
  String get send => 'Küldés';

  @override
  String get share => 'Megosztás';

  @override
  String get message => 'Üzenet';

  @override
  String get linkCopied => 'Link a vágólapra másolva';

  @override
  String get edit => 'Szerkesztés';

  @override
  String get remove => 'Távolítsa el';

  @override
  String get unknown => 'Ismeretlen';

  @override
  String get status => 'Állapot';

  @override
  String get reject => 'Elutasítás';

  @override
  String get pay => 'Fizessen';

  @override
  String get price => 'Ár';

  @override
  String get yes => 'Igen';

  @override
  String get no => 'Nem';

  @override
  String get all => 'Mind';

  @override
  String loginFailed(String error) {
    return 'Sikertelen bejelentkezés: $error';
  }

  @override
  String generalError(String message) {
    return 'Általános hiba: $message';
  }

  @override
  String get googleUser => 'Google felhasználó';

  @override
  String get defaultBioReader => 'Sziasztok, új olvasó vagyok!';

  @override
  String get defaultBioWriter => 'Sziasztok, új író vagyok!';

  @override
  String get fillAllFields => 'Kérjük, töltse ki az összes mezőt.';

  @override
  String get ageRestrictionError =>
      'Az alkalmazás használatához legalább 13 évesnek kell lennie.';

  @override
  String get unknownError => 'Hiba történt. Kérjük, próbálja újra.';

  @override
  String get login => 'Bejelentkezés';

  @override
  String get signup => 'Regisztráljon';

  @override
  String get email => 'E-mail';

  @override
  String get invalidEmail => 'Érvénytelen e-mail címet adott meg.';

  @override
  String get username => 'Felhasználónév';

  @override
  String get usernameHint => 'Pl.: könyvmoly';

  @override
  String get usernameLengthError => 'Legalább 4 karakter.';

  @override
  String get usernameSpaceError => 'Nem tartalmazhat szóközt.';

  @override
  String get password => 'Jelszó';

  @override
  String get passwordLengthError => 'Legalább 6 karakter.';

  @override
  String get gender => 'Nem';

  @override
  String get female => 'Nő';

  @override
  String get male => 'Férfi';

  @override
  String get preferNotToSay => 'Inkább ne mondjam';

  @override
  String get birthDate => 'Születési dátum';

  @override
  String get select => 'Válassza ki';

  @override
  String get or => 'vagy';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Nincs fiókod? Regisztráljon';

  @override
  String get haveAccountLogin => 'Már van fiókja? Bejelentkezés';

  @override
  String get oneLastStep => 'Még egy utolsó lépés! 🎉';

  @override
  String get completeInfoToContinue => 'A folytatáshoz adja meg adatait.';

  @override
  String get chooseUsername => 'Válassza a Felhasználónév lehetőséget';

  @override
  String get completeRegistration => 'Teljes regisztráció';

  @override
  String get loginNeededTitle => 'Bejelentkezés szükséges';

  @override
  String get loginNeededSubtitle =>
      'A művelet végrehajtásához be kell jelentkeznie.';

  @override
  String get signInWithGoogle => 'Jelentkezzen be a Google-lal';

  @override
  String get signInWithApple => 'Jelentkezzen be az Apple-lel';

  @override
  String get otherLoginOptions => 'Egyéb bejelentkezési lehetőségek';

  @override
  String get writerPortal => 'ÍRÓ PORTÁL';

  @override
  String get continuingStories => 'FOLYAMATOS';

  @override
  String get completedStories => 'ELKÉSZÜLT';

  @override
  String get saving => 'MENTÉS...';

  @override
  String get storyPublished => 'TÖRTÉNET KÖZZÉTVE!';

  @override
  String get draftCreated => 'VÁZLAT LÉTREHOZOTT!';

  @override
  String get writeNewStory => 'ÍRJ ÚJ TÖRTÉNETET';

  @override
  String get noCompletedStories => 'Még nincsenek befejezett történetei.';

  @override
  String get noStoriesYet => 'Még nincsenek történeteid.';

  @override
  String get untitled => 'CÍMTELEN';

  @override
  String get draft => 'TERVEZET';

  @override
  String get createNewStory => 'ÚJ TÖRTÉNET KÉSZÍTÉSE';

  @override
  String get create => 'LÉTREHOZÁS';

  @override
  String get selectCover => 'BORÍTÓ KIVÁLASZTÁSA';

  @override
  String get storyTitleLabel => 'TÖRTÉNET CÍME';

  @override
  String get categoriesLabel => 'KATEGÓRIÁK (CSAK 1 KIVÁLASZTÁS)';

  @override
  String get selectCategory => 'KATEGÓRIA KIVÁLASZTÁSA';

  @override
  String get selectCategorySingle => 'KATEGÓRIA KIVÁLASZTÁSA (CSAK 1)';

  @override
  String get heroes => 'HŐSÖK';

  @override
  String get addCharacterName => 'HOZZÁADJA A KARAKTER NEVÉT';

  @override
  String get targetAudience => 'CÉLKÖZÖNSÉG';

  @override
  String get adultLabel => 'FELNŐTT (18+)';

  @override
  String get descriptionIntro => 'LEÍRÁS / BEVEZETŐ';

  @override
  String get writeIntroWithAI => 'Írjon bevezetőt az AI-val';

  @override
  String get summaryHint =>
      'Írj bevezetőt vagy összefoglalót, ami leköti az olvasókat...';

  @override
  String get addTagHint => 'Címke hozzáadása (nyomja meg az Enter billentyűt)';

  @override
  String get copyrights => 'SZERZŐI JOGOK';

  @override
  String get copyrightType => 'SZERZŐI JOG TÍPUS';

  @override
  String get allRightsReserved => 'Minden jog fenntartva';

  @override
  String get allRightsReservedDesc =>
      'A szerző minden jogot birtokol ehhez a műhöz. Ennek egyetlen része sem reprodukálható engedély nélkül.';

  @override
  String get publicDomain => 'Public Domain';

  @override
  String get publicDomainDesc =>
      'Ez a mű szerzői jogi korlátozásoktól mentes. Bárki használhatja, módosíthatja és terjesztheti.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (Nevezd meg!)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Mások megoszthatják és adaptálhatják ezt a művet, amennyiben megfelelő elismerést adnak a szerzőnek.';

  @override
  String get creativeCommonsNonCommercial =>
      'Creative Commons (nem kereskedelmi)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Mások csak nem kereskedelmi célokra oszthatják meg és adaptálhatják ezt a munkát, hitel nélkül.';

  @override
  String get copyrightAccept =>
      'Elolvastam a szerzői jogi szabályokat, és egyetértek azzal, hogy a történetem eredeti.';

  @override
  String get aiRequirementWarning =>
      'Adja meg a címet, a kategóriát és legalább egy karaktert az AI-hez.';

  @override
  String get aiGenerating =>
      'A mesterséges intelligencia írja a történet bevezetőjét... 🤖';

  @override
  String get introCreated => 'Bevezető létrehozva! ✨';

  @override
  String get aiNoResponse => 'Az AI nem tudott válaszolni.';

  @override
  String get draftManagement => 'KEZELÉSI TERVEZET';

  @override
  String get published => 'KIADVA';

  @override
  String get completed => 'ELKÉSZÜLT';

  @override
  String get storyCompletedMsg =>
      'A történet BEFEJEZETTként lesz megjelölve.\nEz azt mutatja, hogy a történet befejeződött, és nem jönnek új fejezetek.\n\nA történet a „Befejezve” lapra kerül.';

  @override
  String get storyContinuingMsg =>
      'A történet FOLYAMATOSként lesz megjelölve, és átkerül a „Folyamatban” lapra.';

  @override
  String get completeStoryQuestion => 'Teljes történet?';

  @override
  String get continueStoryQuestion => 'Folytatja a történetet?';

  @override
  String get storyCompletedSuccess => 'A történet elkészült! 🎉';

  @override
  String get storyReactivated => 'A történet újraaktiválva.';

  @override
  String get editStoryDetails => 'Szerkessze a történet részleteit';

  @override
  String get isStoryPaidQuestion => 'Fizetni fog ez a történet?';

  @override
  String get publishing => 'Közzététel...';

  @override
  String get storyPublishedSuccess => 'A történet megjelent!';

  @override
  String get chapterUpdated => 'fejezet frissítve!';

  @override
  String get chapterAdded => 'Fejezet hozzáadva';

  @override
  String get wordCountBonus => '🌟 1000+ szó! Megszerzett pontok.';

  @override
  String get chapterDeleted => 'Fejezet törölve.';

  @override
  String get deleteStoryQuestion => 'TÖRLÉS TÖRTÉNET?';

  @override
  String get deleteStoryWarning =>
      'Ez a művelet nem vonható vissza.\n\n- A történet törlődik az adatbázisból.\n- Az összes fejezet törlésre kerül.\n- Eltávolítják az olvasói könyvtárakból.\n\nBiztos vagy benne?';

  @override
  String get yesDelete => 'Igen, Törlés';

  @override
  String get generalStats => 'ÁLTALÁNOS STATISZTIKA';

  @override
  String get totalWords => 'SZÓ ÖSSZESEN';

  @override
  String get totalComments => 'MEGJEGYZÉSEK ÖSSZESEN';

  @override
  String get totalLikes => 'ÖSSZESEN LÁJKOLÁS';

  @override
  String get readDuration => 'OLVASÁS IDŐTARTAMA';

  @override
  String get chapterInteractionAnalysis => 'FEJEZET INTERAKCIÓ ELEMZÉS';

  @override
  String get mostRatedChapter => 'LEGJOBBRA ÉRTÉKELŐ FEJEZET';

  @override
  String get mostCommentedChapter => 'FEJEZET A LEGTÖBBET KOMMENTÉRELT';

  @override
  String get scopeAnalysis => 'ALKALMAZÁS';

  @override
  String get longestChapter => 'LEGHOSSZABB FEJEZET';

  @override
  String get shortestChapter => 'LEGrövidebb FEJEZET';

  @override
  String get noData => 'Nincs adat';

  @override
  String get noChaptersAdded => 'MÉG NINCS HOZZÁADVA FEJEZET.';

  @override
  String get scheduled => 'TERVEZETT';

  @override
  String get publishToAddChapters =>
      'A FEJEZETEK HOZZÁADÁSÁHOZ ELŐSZÖR KÖZZÉTETSE A TÖRTÉNETET.';

  @override
  String get writeNewChapter => 'ÍRJ ÚJ FEJEZETET';

  @override
  String get untitledChapter => 'Cím nélküli fejezet';

  @override
  String get editorLoadError => 'Szerkesztő betöltési hiba';

  @override
  String get chapterUpper => 'FEJEZET';

  @override
  String get aiWriterAssistant => '✨ AI íróasszisztens';

  @override
  String get continueStory => 'Történet folytatása';

  @override
  String get aiContinueDesc => 'Elemzi az előző fejezeteket és folytatja.';

  @override
  String get createDraftScene => 'Készítsen vázlatot / jelenetet';

  @override
  String get aiDraftDesc =>
      'Adjon témát és karaktereket, generáljon jelenetet.';

  @override
  String get fixGrammar => 'Nyelvtan és folyamat javítása';

  @override
  String get aiFixDesc => 'Szerkeszti az aktuális szöveget.';

  @override
  String get sceneCreator => 'Jelenet alkotója';

  @override
  String get sceneTopic => 'Jelenet Téma / Esemény';

  @override
  String get sceneTopicHint => 'Pl.: Ahmed talál egy régi ládát...';

  @override
  String get sceneCharacters => 'A jelenet szereplői';

  @override
  String get sceneCharactersHint => 'Pl.: Ahmed, Ayse...';

  @override
  String get aiReadingHistory =>
      'Elolvasva az elmúlt fejezeteket és folytatni... 📖';

  @override
  String get storyContinued => 'A történet folytatása! ✨';

  @override
  String get turkish => 'török';

  @override
  String get english => 'angolul';

  @override
  String get russian => 'orosz';

  @override
  String get german => 'német';

  @override
  String get french => 'francia';

  @override
  String get spanish => 'spanyol';

  @override
  String get italian => 'olasz';

  @override
  String get aiThinking => 'Az AI azon gondolkodik... 🤖';

  @override
  String get added => 'Hozzáadva';

  @override
  String get aiResults => 'AI eredmények';

  @override
  String get publishingOptions => 'Közzétételi lehetőségek';

  @override
  String get publishNow => 'Közzététel most';

  @override
  String get publishNowDesc => 'fejezet azonnal láthatóvá válik.';

  @override
  String get schedulePublish => 'Közzététel ütemezése';

  @override
  String get schedulePublishDesc => 'Görgessen a dátum és idő kiválasztásához.';

  @override
  String get selectDate => 'Válassza a Dátum lehetőséget';

  @override
  String get deleteChapter => 'fejezet törlése';

  @override
  String get deleteChapterConfirm => 'Biztosan törli ezt a fejezetet?';

  @override
  String get draftSaved => 'Piszkozat mentve.';

  @override
  String get editChapter => 'Fejezet szerkesztése';

  @override
  String get newChapter => 'Új fejezet';

  @override
  String get chapterTitleLabel => 'Fejezet címe';

  @override
  String wordCount(int count) {
    return '$count Szavak';
  }

  @override
  String get attention => 'FIGYELEM!';

  @override
  String get seederWarning =>
      'Ezzel 50 felhasználóval és több száz történettel bővül az adatbázis. Folytatja?';

  @override
  String get seederSuccess => 'A tesztadatok sikeresen létrehozva!';

  @override
  String get fixingData => 'Adatok javítása... Kérjük, várjon.';

  @override
  String get dataFixed => 'Az adatok sikeresen javítva! Most kereshet.';

  @override
  String get logoUpdated => 'LOGO FRISSÍTVE!';

  @override
  String get logoReset => 'ALAPÉRTELMEZETT LOGÓ VISSZAÁLLÍTÁSA.';

  @override
  String get paymentSuccess => 'SIKERES FIZETÉS.';

  @override
  String get requestRejected => 'A KÉRÉS ELUTASÍTVA';

  @override
  String get userVerified => 'FELHASZNÁLÓ ELLENŐRZETT! KÉK PIKK ADVA.';

  @override
  String get featuredLimitError =>
      'CSAK 5 KÖNYVET HASZNÁLHAT FEL A BEMUTATKOZÁSHOZ.';

  @override
  String get addedToFeatured => 'A KÖNYV HOZZÁADVA A KURTÁRHOZ!';

  @override
  String get removedFromFeatured => 'A KÖNYV KIVEZETT A VIRTÁRBÓL!';

  @override
  String get addNewPackage => 'ÚJ CSOMAG HOZZÁADÁSA';

  @override
  String get editPackage => 'CSOMAG SZERKESZTÉSE';

  @override
  String get coinAmountHint => 'ÉRME ÖSSZEGE (PL: 100)';

  @override
  String get priceHint => 'ÁR (TL) (EX: 39,99)';

  @override
  String get deleteConfirmation => 'Megerősítés törlése';

  @override
  String get packageDeleteWarning => 'EZT A CSOMAGOT ELTÁVOLÍTVA AZ ÁRUHÁZBÓL.';

  @override
  String get adminPanel => 'ADMIN PANEL';

  @override
  String get dashboard => 'IRÁNYÍTÓPULT';

  @override
  String get sales => 'ÉRTÉKESÍTÉS';

  @override
  String get payments => 'KIFIZETÉSEK';

  @override
  String get approvals => 'JÓVÁHAGYÁSOK';

  @override
  String get store => 'ÜZLET';

  @override
  String get showcase => 'KIRTINT';

  @override
  String get settings => 'BEÁLLÍTÁSOK';

  @override
  String get generalStatus => 'ÁLTALÁNOS ÁLLAPOT';

  @override
  String get totalRevenue => 'TELJES BEVÉTEL';

  @override
  String get totalExpense => 'TELJES KÖLTSÉG';

  @override
  String get netProfit => 'NETTÓ EREDMÉNY';

  @override
  String get totalSales => 'ÖSSZES ÉRTÉKESÍTÉS';

  @override
  String get paidRequests => 'FIZETETT KÉRÉSEK';

  @override
  String get databaseTools => 'ADATBÁZIS ESZKÖZÖK';

  @override
  String get createTestData => 'TESZTADATOK LÉTREHOZÁSA (50 FELHASZNÁLÓ)';

  @override
  String get fixData => 'MEGLÉVŐ ADATOK JAVÍTÁSA (Kulcsszavak hozzáadása)';

  @override
  String get searchNameOrEmail => 'KERESÉS NÉVBEN VAGY E-MAILBAN';

  @override
  String get noRecordFound => 'NINCS FELVÉTEL.';

  @override
  String get noRequests => 'NINCS FELLEBBEZÉS.';

  @override
  String get noPendingRequests => 'NINCS függőben lévő fellebbezés.';

  @override
  String get noEmail => 'NINCS EMAIL';

  @override
  String get noPackagesAdd => 'NINCS CSOMAG. HOZZÁADÁS (+)';

  @override
  String get codexCoin => 'KÓDEX ÉRME';

  @override
  String get searchBookTitle => 'KERESÉS KÖNYV CÍME...';

  @override
  String get bookNotFound => 'A KÖNYV NEM TALÁLHATÓ.';

  @override
  String showcaseNumber(int number) {
    return 'Kirakati szám: $number';
  }

  @override
  String get addToShowcase => 'HOZZÁADÁS A KURTÁRHOZ';

  @override
  String get full5of5 => 'MEGTELT (5/5)';

  @override
  String get appearanceLogo => 'MEGJELENÉS ÉS LOGO';

  @override
  String get currentLogo => 'JELENLEGI LOGO';

  @override
  String get uploadLogo => 'LOGO FELTÖLTÉSE';

  @override
  String get resetToDefault => 'ALAPÉRTELMEZETT BEÁLLÍTÁS';

  @override
  String logoSize(int size) {
    return 'LOGO MÉRETE: ${size}px';
  }

  @override
  String get themeColors => 'TÉMA SZÍNEK';

  @override
  String get primaryColor => 'Elsődleges szín';

  @override
  String get backgroundColor => 'HÁTTÉR SZÍN';

  @override
  String get pickColor => 'Válassz színt';

  @override
  String get editorsChoice => 'A SZERKESZTŐ VÁLASZTÁSA';

  @override
  String get readNow => 'OLVASSA MOST';

  @override
  String get storiesOfTheDay => 'A NAP TÖRTÉNETEI 📅';

  @override
  String get completedStoriesSection => 'ELKÉSZÜLT TÖRTÉNETEK ✅';

  @override
  String get codexPicks => 'CODEX PICKS ✨';

  @override
  String get immersiveStories => 'MEGELÉPÍTETT TÖRTÉNETEK 😲';

  @override
  String get codexOriginals => 'KÓDEX EREDETI';

  @override
  String get popularTrend => 'NÉPSZERŰ ÉS TRENDEZŐ';

  @override
  String get browseCategories => 'Böngészés a KATEGÓRIÁK között';

  @override
  String get homeTab => 'Otthon';

  @override
  String get exploreTab => 'FELFEDEZÉS';

  @override
  String get writeTab => 'Írj';

  @override
  String get libraryTab => 'KÖNYVTÁR';

  @override
  String get profileTab => 'PROFIL';

  @override
  String get codexAiEnabled => 'CODEX AI ENGEDÉLYEZVE';

  @override
  String get aiRequirementTitle => '💡 Rendszerkövetelmények';

  @override
  String get aiRequirementBody =>
      'A Codex AI egy nagy teljesítményű intelligencia, amely valós idejű interakciót tesz lehetővé a történet szereplőivel. A legjobb élmény érdekében a következő specifikációkat javasoljuk:';

  @override
  String get aiWarningRisk =>
      '⚠️ Figyelmeztetés: Az alábbi követelményeknek megfelelő eszközök késést vagy váratlan összeomlásokat tapasztalhatnak.';

  @override
  String get aiMinRam => '• Minimum 4 GB RAM (6 GB+ ajánlott)';

  @override
  String get aiGpuRequired => '• GPU OpenCL támogatással';

  @override
  String get startAiChat => 'Indítsa el az AI Chat-et';

  @override
  String get writersOfWeek => 'A HÉT ÍRÓI';

  @override
  String get mostActive => 'LEGAKTIVÁBB';

  @override
  String get continueReading => 'OLVASÁS FOLYTATÁSA';

  @override
  String get whereYouLeftOff => 'Ahol abbahagytad';

  @override
  String get noStories => 'Még nincsenek történetek.';

  @override
  String get writersFlow => 'Írók áramlása';

  @override
  String get storyDownloading => 'Történet letöltése...';

  @override
  String get downloadComplete => 'Letöltés kész!';

  @override
  String get deleteConfirmationTitle => 'Törölni?';

  @override
  String get deleteConfirmationBody => 'Ez a történet törlődik az eszközéről.';

  @override
  String get downloadsDeleted => 'Letöltések törölve.';

  @override
  String get addedToLibrary => 'Hozzáadva a könyvtárhoz!';

  @override
  String get removedFromLibrary => 'Eltávolítva a könyvtárból.';

  @override
  String get offlineWarning => 'Nincs internet, és a történet nincs letöltve.';

  @override
  String get offlineSelectChapter => 'Offline mód: Válasszon egy fejezetet.';

  @override
  String get noChapters => 'Még nincsenek fejezetek.';

  @override
  String get chapter => 'fejezet';

  @override
  String get chapters => 'Fejezetek';

  @override
  String get chapterNotDownloaded => 'Ez a fejezet nincs letöltve!';

  @override
  String get lockedChapter => 'Lezárt fejezet';

  @override
  String get lockedContentWarning =>
      'Ez egy Codex Original tartalom. Az olvasáshoz fel kell oldania.';

  @override
  String get unlock => 'Oldja fel';

  @override
  String get unlockCost => 'Költség: 5 érme';

  @override
  String get chapterUnlockedEnjoy => 'fejezet feloldva! Élvez.';

  @override
  String get insufficientCoins => 'Elégtelen érmék';

  @override
  String get insufficientCoinsBody => 'Nincs elég egyensúlyod. boltba menni?';

  @override
  String get goToStore => 'Menjen az Áruházba';

  @override
  String get tipSent => 'Tipp elküldve!';

  @override
  String get supportAuthor => 'Támogatás Szerző';

  @override
  String get supportAuthorBody =>
      'Ha tetszett ez a történet, küldhetsz érméket a szerző támogatására.';

  @override
  String get likes => 'Tetszik';

  @override
  String get comments => 'Megjegyzések';

  @override
  String get views => 'nézetek';

  @override
  String get readingTime => 'min olvasni';

  @override
  String get offlineMode => 'Offline mód';

  @override
  String get storyDownloadedOfflineMsg =>
      'Ez a történet letöltve. Elkezdheti olvasni.';

  @override
  String get deleteOfflineData => 'Történet törlése (Offline adatok)';

  @override
  String get noInternetOrStoryNotFound =>
      'Nem található internet vagy történet.';

  @override
  String get author => 'Szerző';

  @override
  String get noSummary => 'Nincs összefoglaló.';

  @override
  String get summary => 'Összegzés';

  @override
  String get characters => 'Hősök';

  @override
  String get adultWarning => 'FELNŐTT (18+)';

  @override
  String get general => 'tábornok';

  @override
  String get copyrightUnknown => 'Szerzői jog Ismeretlen';

  @override
  String get startReading => 'Kezdje el az olvasást';

  @override
  String get youMayAlsoLike => 'Ön is kedvelheti';

  @override
  String get cost5Coins => 'Költség: 5 érme';

  @override
  String get chapterUnlockedMsg => 'fejezet feloldva! Élvez.';

  @override
  String get tipSentMsg => 'Tipp elküldve!';

  @override
  String get downloadCompleteMsg => 'Letöltés kész!';

  @override
  String get insufficientBalance => 'ELÉGTELEN EGYENSÚLY';

  @override
  String get tipSentSuccess => 'TIPP ELKÜLDVE! 🎉';

  @override
  String get chapterLockedTitle => 'fejezet Lezárva';

  @override
  String get chapterLockedDesc =>
      'Az olvasáshoz fel kell oldania ezt a Codex Original fejezetet.';

  @override
  String get unlockWith5Coins => 'Oldja fel 5 érmével';

  @override
  String get addInlineComment => 'Soron belüli megjegyzés hozzáadása';

  @override
  String get commentedText => 'Kommentált szöveg:';

  @override
  String get yourComment => 'Hozzászólásod:';

  @override
  String get writeYourOpinion => 'Írd meg a véleményed...';

  @override
  String get saveComment => 'Megjegyzés mentése';

  @override
  String get inlineCommentSaved => 'Soron belüli megjegyzés mentve!';

  @override
  String get chapterComments => 'Fejezet Megjegyzések';

  @override
  String get inlineComments => 'Soron belüli megjegyzések';

  @override
  String get beFirstToComment => 'Legyen Ön az első, aki hozzászól!';

  @override
  String get noInlineComments =>
      'Még nincsenek belső megjegyzések. Válasszon szöveget a hozzáadáshoz!';

  @override
  String get writeChapterComment => 'Írd meg a véleményed...';

  @override
  String get commentSent => 'Hozzászólás elküldve!';

  @override
  String get appearanceSettings => 'Megjelenés beállításai';

  @override
  String get theme => 'téma';

  @override
  String get dayTheme => 'nap';

  @override
  String get sepiaTheme => 'szépia';

  @override
  String get nightTheme => 'Éjszaka';

  @override
  String get fontSize => 'Betűméret';

  @override
  String get fontType => 'Betűtípus';

  @override
  String get defaultFont => 'Alapértelmezett';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Monospace';

  @override
  String get supportWriterTitle => 'TÁMOGATÁSI ÍRÓ 🎁';

  @override
  String get supportWriterDesc =>
      'Küldj érméket, hogy köszönetet mondj a szerzőnek.';

  @override
  String get editProfile => 'PROFIL SZERKESZTÉSE';

  @override
  String get setProfilePic => 'Profilkép beállítása';

  @override
  String get setCoverPic => 'Állítsa be a borítóképet';

  @override
  String get usernameError =>
      'A felhasználónévnek legalább 4 karakterből kell állnia, szóközök nélkül.';

  @override
  String get basicInfo => 'ALAPVETŐ INFORMÁCIÓK';

  @override
  String get displayName => 'KIJELZŐ NÉV';

  @override
  String get usernameLabel => 'USERNAME';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'RÉSZLETEK';

  @override
  String get location => 'HELYSZÍN';

  @override
  String get birthDateLabel => 'SZÜLETÉSI DÁTUM (NN-HH-ÉÉÉÉ)';

  @override
  String get writingStyle => 'Írásstílus';

  @override
  String get website => 'WEBOLDAL';

  @override
  String get favGenre => 'Kedvenc műfaj';

  @override
  String get updateFullStory => 'Frissítse a teljes történetet';

  @override
  String get updated => 'Frissítve!';

  @override
  String get writerWallet => 'Írótárca 💰';

  @override
  String get pleaseLogin => 'Kérjük, jelentkezzen be.';

  @override
  String get walletNotFound => 'A Wallet-adatok nem találhatók.';

  @override
  String get activateWallet => 'Aktiválja a Walletot';

  @override
  String get totalEarnings => 'Összes bevétel';

  @override
  String get earned => 'Megszerzett';

  @override
  String get commission => 'Bizottság';

  @override
  String get net => 'net';

  @override
  String get withdrawMoney => 'Pénz kivonása';

  @override
  String get lastTransactions => 'Utolsó tranzakciók';

  @override
  String get noTransactions => 'Még nincsenek tranzakciók.';

  @override
  String get boughtChapter => 'fejezetet vásárolt';

  @override
  String get withdrawalRequest => 'Visszavonási kérelem';

  @override
  String withdrawableAmount(double amount) {
    return 'Kivehető: $amount ₺';
  }

  @override
  String get fullName => 'Teljes név';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Összeg (TL)';

  @override
  String get submitRequest => 'Kérés benyújtása';

  @override
  String get requestReceived => 'Elállási kérelem érkezett!';

  @override
  String get newFollower => 'Új követő 🎉';

  @override
  String get startedFollowingYou => 'elkezdett követni!';

  @override
  String get unfollow => 'KÖVETÉS MEGOLDÁSA';

  @override
  String get follow => 'Kövesd';

  @override
  String get weeklyRank => 'HETI RANCS';

  @override
  String youAreRanked(int rank) {
    return 'Ön #$rank.';
  }

  @override
  String get readingStats => 'STATISZTIKÁK OLVASÁSA';

  @override
  String get words => 'SZAVAK';

  @override
  String get books => 'KÖNYVEK';

  @override
  String get points => 'PONTOK';

  @override
  String get streak => 'SZÍNAK';

  @override
  String get badgeCollection => 'JELVÉNYGYŰJTEMÉNY';

  @override
  String get favGenres => 'KEDVENC MŰFAJOK';

  @override
  String get viewTable => 'TÁBLÁZAT MEGTEKINTÉSE';

  @override
  String get stories => 'TÖRTÉNETEK';

  @override
  String get boards => 'TÉRÁK';

  @override
  String get achievements => 'EREDMÉNYEK';

  @override
  String get about => 'RÓLUNK';

  @override
  String get addNewPhoto => 'ÚJ FOTÓ HOZZÁADÁSA';

  @override
  String get uploading => 'Feltöltés...';

  @override
  String get boardEmpty => 'DESZKA ÜRES';

  @override
  String get sharePhoto => 'FOTÓ OSZTÁSA';

  @override
  String get writeDescription => 'Írj leírást...';

  @override
  String get fastUploadStarted => 'Elindult a gyors feltöltés...';

  @override
  String get success => 'SIKER!';

  @override
  String get deletePhotoWarning =>
      'Ez a fotó véglegesen törlődik a táblájáról.';

  @override
  String get photoDeleted => 'Fotó törölve.';

  @override
  String get wordHunter => 'SZÓVADÁSZ';

  @override
  String get chapterBeast => 'FEJEZET FESZETET';

  @override
  String get masterWriter => 'ÍRÓ MESTER';

  @override
  String get wordWizard => 'SZÓVARÁZSLÓ';

  @override
  String get commentator => 'MEGJEGYZÉS';

  @override
  String get critic => 'KRITIKUS';

  @override
  String get phenomenon => 'JELENSÉG';

  @override
  String get explorer => 'FELFEDEZŐ';

  @override
  String get streakCatcher => 'SZÍKFOGÓ';

  @override
  String get librarian => 'KÖNYVTÁROS';

  @override
  String noStoriesInCat(String category) {
    return 'Nincsenek hírek a \'$category\'-ban.';
  }

  @override
  String get messages => 'Üzenetek';

  @override
  String get noMessagesYet => 'Még nincsenek üzenetek.';

  @override
  String get searchUser => 'Felhasználó keresése...';

  @override
  String get userNotFound => 'Felhasználó nem található';

  @override
  String get noChatHistory => 'Nincs előzmény. Köszönj! 👋';

  @override
  String get photoMessage => '📷 Fotó';

  @override
  String get writeMessage => 'Írj üzenetet...';

  @override
  String get rooms => 'Szobák';

  @override
  String get pinnedMessages => 'Rögzített üzenetek';

  @override
  String slowModeHint(int count) {
    return 'Lassú mód aktív (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Üzenet itt: $roomName...';
  }

  @override
  String get searchMessagesHint => 'Keresés az üzenetekben...';

  @override
  String get channelType => 'Csatorna típusa';

  @override
  String get generalChannel => 'Általános (mindenki küldhet bejegyzést)';

  @override
  String get announcementChannel => 'Bejelentési csatorna';

  @override
  String get onlyAdminsCanPost => 'Csak adminisztrátorok írhatnak.';

  @override
  String get channelName => 'Csatorna neve';

  @override
  String get readingBuddy => 'Olvasó haver';

  @override
  String get matchModeClosed => 'Match Mode zárva';

  @override
  String get matchModeDesc =>
      'Engedélyezze az egyezési rendszert, hogy olyan emberekkel találkozzon, akik ugyanazokat a könyveket olvassák, mint te.\n\nFényképei és érdeklődési körei az Ön kártyájaként fognak működni.';

  @override
  String get startMatching => 'Kezdje el a párosítást';

  @override
  String get whoAreYouLookingFor => 'kit keresel?';

  @override
  String get everyone => 'Mindenki';

  @override
  String get matchFound => '🔥 MÉRKŐZÉS TALÁLT!';

  @override
  String matchedWith(String name) {
    return 'Egyeztet a következővel: $name!';
  }

  @override
  String get startChattingDesc =>
      'A csevegést az Üzenetek képernyőn kezdheti meg.';

  @override
  String get keepSwiping => 'Csúsztassa tovább';

  @override
  String get writeMessageBtn => 'Üzenet írása';

  @override
  String get noOneLeft => 'Egyelőre nincs mérkőzés.';

  @override
  String noOneInCat(String category) {
    return 'Senki sem található itt: $category.';
  }

  @override
  String get resetHistoryRetry =>
      'Előzmények visszaállítása és újrapróbálkozás';

  @override
  String get sameBookReason => 'Ugyanazon könyv olvasása 📖';

  @override
  String get commonInterestsReason => 'Közös érdeklődési körök 🎭';

  @override
  String get discoverNewReason => 'Fedezz fel valaki újat 👋';

  @override
  String get myLibrary => 'A KÖNYVTÁRAM';

  @override
  String get downloads => 'LETÖLTÉSEK';

  @override
  String get libraryEmpty =>
      'A könyvtár üres.\nAdjon hozzá történeteket a Fedezze fel!';

  @override
  String get downloadsEmpty =>
      'Nincs letöltés.\nLetöltheti a történet részleteiről.';

  @override
  String get deletingAllNotifications => 'Az összes értesítés törlése...';

  @override
  String get noNotificationsToDelete => 'Nincsenek törölhető értesítések.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count értesítések törölve.';
  }

  @override
  String deleteError(String error) {
    return 'Hiba a törléskor: $error';
  }

  @override
  String get notifications => 'Értesítések';

  @override
  String get deleteAllConfirm => 'Összes törlése';

  @override
  String get deleteAllWarning =>
      'Az összes értesítés törlődik. Biztos vagy benne?';

  @override
  String get profileInfoMissing =>
      'Hiányoznak a profiladatok. Értesítés regisztrációs hiba.';

  @override
  String get noNotifications => 'Még nincsenek értesítések.';

  @override
  String get newChapterPrefix => 'Új fejezet:';

  @override
  String get newInlineCommentTitle => 'Új szövegközi megjegyzés 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name megjegyzést fűzött a választásához.';
  }

  @override
  String get deleteAccountWarning =>
      'Ha 30 napon belül bejelentkezik, visszaállíthatja fiókját.\n30 nap elteltével az összes adat VÉGLEGESEN TÖRLÉSRE fog kerülni.';

  @override
  String get continueBtn => 'FOLYTATÁS';

  @override
  String get securityCheck => 'BIZTONSÁGI ELLENŐRZÉS';

  @override
  String get enterPasswordConfirm =>
      'Kérjük, adja meg a jelszót a megerősítéshez.';

  @override
  String get verificationRequest => 'ELLENŐRZÉSI KÉRÉS';

  @override
  String get verificationRequestDesc =>
      'Megerősíti, hogy fiókja eredeti és figyelemre méltó?\n\nEgy kérés jön létre az Admin Panelben.';

  @override
  String get submitApplication => 'PÁLYÁZAT BENYÚJTÁSA';

  @override
  String get applicationSent => 'A jelentkezés sikeresen elküldve!';

  @override
  String get verifiedAccount => 'ELLENŐRZETT FIÓK';

  @override
  String get applicationUnderReview => 'A PÁLYÁZAT ELLENŐRZÉS ALATT';

  @override
  String get requestVerification => 'ELLENŐRZÉS KÉRÉSE';

  @override
  String get account => 'FIÓK';

  @override
  String get logout => 'KIJELENTKEZÉS';

  @override
  String get codexStore => 'Codex Store 💎';

  @override
  String get webPaymentNotSupported => 'Webes fizetés nem támogatott';

  @override
  String get useMobileForCoins =>
      'Kérjük, használja mobilalkalmazásunkat érmék vásárlásához vagy hirdetések megtekintéséhez.';

  @override
  String get paymentFailed => 'Sikertelen fizetés.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Sikert! $amount Érmék betöltve.';
  }

  @override
  String get freeCoin => 'Ingyenes érme';

  @override
  String get watchAdEarnCoin => 'Nézze meg a hirdetést, és szerezzen 1 érmét!';

  @override
  String get watch => 'NÉZD';

  @override
  String get googlePlayPackages => 'Google Play-csomagok';

  @override
  String get appStorePackages => 'App Store csomagok';

  @override
  String get productNotFound => 'A termék nem található.';

  @override
  String get storeConnectionFailed => 'Az áruház csatlakozása sikertelen.';

  @override
  String get leaderboard => 'Ranglista 🏆';

  @override
  String get metricWord => 'Szó';

  @override
  String get metricRating => 'Értékelés';

  @override
  String get metricFollower => 'Követő';

  @override
  String shareImageText(String url) {
    return 'Nézze meg ezt a Codex alkalmazásban: $url';
  }

  @override
  String get ended => 'VÉGEDETT';

  @override
  String get continueReadingBtn => 'Olvasás folytatása';

  @override
  String get newMatchGreeting => 'Ez egy meccs! Köszönj 👋';

  @override
  String get ongoing => 'Folyamatban';

  @override
  String get newStory => 'Új történet';

  @override
  String get categorySelectLabel => 'Kategória kiválasztása';

  @override
  String get youngAdult => 'Fiatal Felnőtt';

  @override
  String get newAdult => 'Új felnőtt';

  @override
  String get adult => 'Felnőtt';

  @override
  String get createStoryTitle => 'Készítsen történetet';

  @override
  String get createButton => 'Létrehozása';

  @override
  String get coverSelect => 'Válassza a Borító lehetőséget';

  @override
  String get pickCategory => 'Válassza ki a kategóriát';

  @override
  String get addCharacterLabel => 'Karakter hozzáadása';

  @override
  String get targetAudienceLabel => 'Célközönség';

  @override
  String get descriptionIntroLabel => 'Bevezetés / Leírás';

  @override
  String get aiIntroButton => 'Írjon bevezetőt az AI-val';

  @override
  String get introHint => 'Mutassa be röviden történetét...';

  @override
  String get addTagLabel => 'Címke hozzáadása';

  @override
  String get copyrightsLabel => 'Szerzői jogok';

  @override
  String get copyrightTypeLabel => 'Szerzői jog típusa';

  @override
  String get copyrightAcceptLabel =>
      'Elfogadom a szerzői jogokat és a szabályokat.';

  @override
  String get searchHint => 'Könyv, téma vagy címke keresése...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Keresés itt: $categoryName...';
  }

  @override
  String get works => 'Működik';

  @override
  String get woman => 'Nő';

  @override
  String get man => 'Ember';

  @override
  String get startChatting => 'Kezdjen el csevegni';

  @override
  String get matchScreenTitle => 'Match Screen';

  @override
  String get filter => 'Szűrés';

  @override
  String get noMatchesLeft => 'Nincsenek mérkőzések';

  @override
  String noMatchesFilter(String gender) {
    return 'Nincs találat a következőben: $gender';
  }

  @override
  String get resetHistory => 'Előzmények visszaállítása';

  @override
  String get notSpecified => 'Nincs megadva';

  @override
  String get catAction => 'Akció';

  @override
  String get catSciFi => 'Sci-fi';

  @override
  String get catDystopia => 'Disztópiás';

  @override
  String get catFantasy => 'Fantázia';

  @override
  String get catTeen => 'Tini fikció';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Thriller';

  @override
  String get catMystery => 'Rejtély';

  @override
  String get catHorror => 'Horror';

  @override
  String get catWerewolf => 'Vérfarkas';

  @override
  String get catNonFiction => 'Non-fiction';

  @override
  String get catHumor => 'Humor';

  @override
  String get catParanormal => 'paranormális';

  @override
  String get catRomance => 'Romantikus';

  @override
  String get catSpiritual => 'Spirituális';

  @override
  String get catPoetry => 'Költészet';

  @override
  String get catHistorical => 'Történelmi szépirodalom';

  @override
  String get catVampire => 'Vámpír';

  @override
  String get catLiterary => 'Irodalmi szépirodalom';

  @override
  String get catFanfic => 'Fanfic';

  @override
  String get catDrama => 'Dráma';

  @override
  String get catFuturistic => 'Futurisztikus';

  @override
  String get catClassics => 'Klasszikusok';

  @override
  String get catBiography => 'Életrajz';

  @override
  String get catPhilosophy => 'Filozófia';

  @override
  String get catNovella => 'novella';

  @override
  String get cantStopReading => 'Nem tudom abbahagyni az olvasást';

  @override
  String get home => 'Otthon';

  @override
  String get explore => 'Fedezze fel';

  @override
  String get write => 'Írj';

  @override
  String get library => 'Könyvtár';

  @override
  String get profile => 'Profil';

  @override
  String get writersOfTheWeek => 'A hét írói';

  @override
  String get downloaded => 'Letöltve';

  @override
  String get emptyLibrary =>
      'A könyvtár üres. Adjon hozzá új történeteket a Felfedezésből.';

  @override
  String get emptyDownloads => 'Még nincsenek letöltött történetek.';

  @override
  String get sendTip => 'Tipp küldése';

  @override
  String get profileTitle => 'Profil';

  @override
  String get followers => 'követő';

  @override
  String get following => 'Követve';

  @override
  String get readingLists => 'GYŰJTEMÉNYEK';

  @override
  String get aboutMe => 'Rólam';

  @override
  String get joined => 'Csatlakozott';

  @override
  String get logOut => 'KIJELENTKEZÉS';

  @override
  String get deleteAccount => 'Fiók törlése lehetőségre';

  @override
  String get noWorksYet => 'Még nincsenek megosztott művek.';

  @override
  String get noReadingLists => 'Még nincsenek olvasási listák.';

  @override
  String get editProfileTitle => 'Profil szerkesztése';

  @override
  String get changeProfilePhoto => 'Profilfotó módosítása';

  @override
  String get changeCoverPhoto => 'Borítókép módosítása';

  @override
  String get enterUsername => 'Adja meg a felhasználónevet';

  @override
  String get bioHint => 'Röviden jellemezd magad...';

  @override
  String get websiteHint => 'Weboldal vagy közösségi média hivatkozás';

  @override
  String get locationHint => 'Város, Ország';

  @override
  String get saveChanges => 'Módosítások mentése';

  @override
  String get profileUpdated => 'A profil sikeresen frissítve!';

  @override
  String get uploadingImage => 'Kép feltöltése...';

  @override
  String get imageUploadError => 'Hiba a kép feltöltésekor.';

  @override
  String get enterValidUrl => 'Adjon meg egy érvényes URL-t.';

  @override
  String get createdBoards => 'Létrehozott táblák';

  @override
  String get earnedBadges => 'Megszerzett jelvények';

  @override
  String get totalPoints => 'Összes pont';

  @override
  String get userBio => 'Felhasználó életrajza';

  @override
  String get noBadgesYet => 'Még nem szerzett jelvényt.';

  @override
  String get supportButton => 'Támogatás';

  @override
  String get sendGift => 'Küldj ajándékot';

  @override
  String get gift => 'Ajándék';

  @override
  String get supportConfirmTitle => 'Támogatás író';

  @override
  String get supportConfirmMsg =>
      'Szeretnél érméket küldeni a történet támogatására?';

  @override
  String get giftSentThanks => 'Köszönjük a támogatást! 🎁';

  @override
  String get onlineStatus => 'Online';

  @override
  String get offlineStatus => 'Offline';

  @override
  String get typingStatus => 'Gépelés...';

  @override
  String lastSeen(String time) {
    return 'Utoljára látott: $time';
  }

  @override
  String get typeSomething => 'Írj be valamit...';

  @override
  String get deleteChatTitle => 'Csevegés törlése';

  @override
  String get deleteChatConfirm =>
      'Ez a csevegés véglegesen törlődik. Biztos vagy benne?';

  @override
  String get blockUserTitle => 'Felhasználó letiltása';

  @override
  String get blockUserConfirm => 'Biztosan letiltja ezt a felhasználót?';

  @override
  String get muteNotifications => 'Értesítések némítása';

  @override
  String get unmuteNotifications => 'Az értesítések némításának feloldása';

  @override
  String get yesterday => 'tegnap';

  @override
  String get audioMessage => 'Hangüzenet';

  @override
  String get videoMessage => 'videót';

  @override
  String get fileMessage => 'Fájl';

  @override
  String get markAllRead => 'Az összes megjelölése olvasottként';

  @override
  String get clearAll => 'Összes törlése';

  @override
  String get notificationSettings => 'Értesítési beállítások';

  @override
  String newFollowerNotif(String name) {
    return '$name elkezdett követni téged.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name tetszett a történeted: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name megjegyzést fűzött a történetedhez.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Új fejezet';
  }

  @override
  String get systemMessage => 'Rendszerüzenet';

  @override
  String get earlier => 'Korábban';

  @override
  String get newNotif => 'Új';

  @override
  String get monthlyRank => 'Havi rang';

  @override
  String get allTimeRank => 'Minden idők';

  @override
  String get topWriters => 'Legjobb írók';

  @override
  String get topReaders => 'Legjobb olvasók';

  @override
  String get rankColumn => 'Rang';

  @override
  String get scoreColumn => 'Pontszám';

  @override
  String get userColumn => 'Felhasználó';

  @override
  String get retention => 'Megtartás';

  @override
  String get audience => 'Közönség';

  @override
  String get avgReadingTime => 'Átl. Olvasási idő';

  @override
  String get readerRetention => 'Olvasómegtartás';

  @override
  String get ageGroups => 'Korcsoportok';

  @override
  String get dailyReadsTitle => 'Napi olvasmányok (az elmúlt 14 napban)';

  @override
  String get noDailyData => 'Még nincsenek napi adatok.';

  @override
  String get dailyDataDesc =>
      'Itt dátum alapú grafikont fog látni, ahogy az olvasás kezdődik.';

  @override
  String get noReadingData => 'Még nincsenek olvasási adatok.';

  @override
  String get readingDataDesc =>
      'Grafikon jelenik meg, amikor az olvasók olvassák a fejezeteket.';

  @override
  String get realReadingStats => 'Valódi olvasási statisztikák fejezetenként';

  @override
  String get noAudienceData => 'Nincs elég közönségadat.';

  @override
  String get audienceDataDesc =>
      'Az adatok a közönség növekedésével jelennek meg.';

  @override
  String get writerSubscription => 'Írói előfizetés';

  @override
  String get subscribe => 'ELŐFIZETÉS';

  @override
  String get subscribed => 'Előfizetve';

  @override
  String subscriptionInfo(int amount) {
    return 'Előfizetés: $amount érme / hónap';
  }

  @override
  String get subscribeConfirm => 'Szeretnél előfizetni?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Támogassa a szerzőt $name havi előfizetéssel.\n\nKöltség: $name érme';
  }

  @override
  String get insufficientCoinsSub => 'Elégtelen egyensúly. boltba menni?';

  @override
  String get subscriptionSuccess => 'Sikeres előfizetés!';

  @override
  String get subscriptionRevenue => 'A bevételi előnyök kihasználása';

  @override
  String get shareQuote => 'Ossza meg az idézetet';

  @override
  String get shareAsImage => 'Megosztás képként';

  @override
  String get shareOnInstagram => 'Megosztás';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Idézet a következőtől: $storyTitle...';
  }

  @override
  String get codexOriginal => 'EREDETI KÓDEX';

  @override
  String get subscriptionApply => 'Előfizetői szerzői kérelem';

  @override
  String get subscriptionActive => 'Előfizetés aktív';

  @override
  String get subscriptionPending => 'Előfizetési jelentkezés függőben';

  @override
  String get subscriptionDialogTitle => 'ELŐFIZETÉSI JELENTKEZÉS';

  @override
  String get subscriptionRequirementMsg =>
      'A bevételszerzéshez és az előfizetések megnyitásához meg kell felelnie:';

  @override
  String get subscriptionRequirement1 => 'Tegyél közzé legalább 1 könyvet';

  @override
  String get subscriptionRequirement2 => 'Összesen 10 000 olvasmány';

  @override
  String get verificationRequirement3 => '1000 követő';

  @override
  String get verificationRequirementMsg =>
      'Az ellenőrzött jelvényhez (kék pipa) meg kell felelnie:';

  @override
  String get verificationApply => 'Számlaellenőrző alkalmazás';

  @override
  String get verificationPending => 'Ellenőrzési kérelem függőben';

  @override
  String get verificationActive => 'Ellenőrzött fiók';

  @override
  String get sendApplication => 'PÁLYÁZAT BENYÚJTÁSA';

  @override
  String get cleanupFeatured => 'ÉRVÉNYTELEN BEVÉTELEK TISZTÍTÁSA';

  @override
  String cleanupFeaturedSuccess(int count) {
    return '$count érvénytelen bejegyzés törölve.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Iratkozz fel a $name-ra!';
  }

  @override
  String get subscribeBenefit =>
      'Hozzáférés exkluzív tartalmakhoz, és támogassa szerzőjét.';

  @override
  String get startSubscription => 'ELŐFIZETÉS INDÍTÁSA';

  @override
  String get searchPlaceholder => 'Könyv vagy szerző keresése...';

  @override
  String get noResultsFound => 'Nincs találat';

  @override
  String get offlineSyncError => 'Az offline adatszinkronizálás nem sikerült.';

  @override
  String get minWithdrawLimit => 'Minimális visszavonási limit';

  @override
  String get minWithdrawLimitShort => 'Min. Visszavonás';

  @override
  String get insufficientLimit => 'Elégtelen limit';

  @override
  String get giftAndSales => 'Ajándékok és fejezetek értékesítése';

  @override
  String get subscriptionEarnings => 'Előfizetési bevételek';

  @override
  String get grossEarnings => 'Bruttó bevétel:';

  @override
  String get deductionRate => 'Levonás mértéke:';

  @override
  String get netEarnings => 'Nettó bevétel:';

  @override
  String get subscriptionIncome => 'Előfizetési bevétel';

  @override
  String get chapterSaleIncome => 'fejezet Eladási bevétel';

  @override
  String get unknownReader => 'Ismeretlen olvasó';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / Wallet ID';

  @override
  String get sponsoredAd => 'Szponzorált hirdetés';

  @override
  String get adDescription =>
      'Távolítsa el a hirdetéseket a Premium szolgáltatással!';

  @override
  String get lookNow => 'Ellenőrizze most';

  @override
  String crossedPathMsg(String roadName) {
    return 'Ön keresztezi útjait itt: $roadName';
  }

  @override
  String get reportUser => 'Felhasználó jelentése';

  @override
  String get reportReasonDesc => 'Kérjük, adja meg okát:';

  @override
  String get reason => 'Ok...';

  @override
  String get userUnblocked => 'Felhasználó letiltása feloldva.';

  @override
  String get youBlockedThisUser =>
      'Letiltotta ezt a felhasználót. Nem lehet üzenetet küldeni.';

  @override
  String get editMessage => 'Szerkesztés';

  @override
  String get deleteMessage => 'Üzenet törlése';

  @override
  String get replyMessage => 'Válaszolj';

  @override
  String get messageDeleted => 'Ezt az üzenetet törölték';

  @override
  String get messageEdited => '(szerkesztve)';

  @override
  String get you => 'Te';

  @override
  String get privacyPolicyTitle => 'Adatvédelmi szabályzat';

  @override
  String get termsOfUseTitle => 'Felhasználási feltételek';

  @override
  String get privacyPolicyContent =>
      'ADATVÉDELMI IRÁNYELVEK ÉS ADATVÉDELEM\nUtolsó frissítés: 2025. december 27\n\n1. BEVEZETÉS\nA Codex (\"Alkalmazás\", \"Mi\") elkötelezett a felhasználói (\"Felhasználó\", \"Ön\") magánéletének védelme mellett. Ez az adatvédelmi szabályzat részletesen elmagyarázza, hogyan gyűjtjük, dolgozzuk fel, tároljuk és osztjuk meg személyes adatait, amikor mobilalkalmazásunkat használja.\n\n2. GYŰJTETT ADATOK\nSzolgáltatásaink nyújtása és fejlesztése érdekében a következő típusú adatokat gyűjtjük:\n\nA. Ön által megadott információk:\n• Fiókinformációk: E-mail cím, felhasználónév, jelszó (titkosítva) és profilfotó, amelyet a regisztráció során adtak meg.\n• Felhasználói tartalom (UGC): Írott történetek, könyvek, fejezetek tartalma, megjegyzések, soron belüli megjegyzések és olvasási listák.\n• Kommunikáció: Levelezés a támogató csapatunkkal.\n\nB. Automatikusan gyűjtött információ:\n• Eszközinformáció: Eszköz modellje, operációs rendszer verziója, egyedi eszközazonosítók (Device ID), IP-cím.\n• Használati adatok: olvasási időtartam, megtekintett oldalak, kattintások, interakciók és alkalmazáson belüli navigációs előzmények.\n• Helyadatok: Általános helyadatok (ország/város szintje) felhasználhatók elemzésekhez (nincs pontos GPS-követés).\n\n3. AZ ADATFELHASZNÁLÁS CÉLJA\nAz összegyűjtött adatokat az alábbi célokra használjuk fel:\n• Szolgáltatásnyújtás: Alapvető szolgáltatások biztosítása (történetek olvasása/írása).\n• Személyre szabás: az érdeklődési körének megfelelő könyvek ajánlása és releváns hirdetések megjelenítése.\n• Biztonság: A csalások megelőzése érdekében blokkolja a spam tartalmat, és biztosítsa a fiókhoz való hozzáférést.\n• Analytics: Az alkalmazások teljesítményének mérése és a hibák javítása.\n• Jogi kötelezettségek: Jogi kérések megválaszolása.\n\n4. HARMADIK FÉL SZOLGÁLTATÁSAI ÉS MEGOSZTÁSA\nAz Ön adatait az alábbi megbízható harmadik fél szolgáltatókkal oszthatjuk meg az alkalmazások működéséhez:\n\n• Google Firebase:\n  - Hitelesítés: A biztonságos személyazonosság-azonosításhoz.\n  - Firestore & Storage: Az adatok és képek tárolása a felhőben.\n  - Analytics: A használati statisztikák anonim elemzése.\n  - Crashlytics: Alkalmazás-összeomlási jelentések vizsgálata.\n\n• Google AdMob:\n  - Eszközazonosítókat (hirdetésazonosítót) használ a személyre szabott hirdetések megjelenítéséhez az alkalmazásban.\n\n5. ADATBIZTONSÁG\nAdatait iparági szabványos biztonsági protokollok (SSL/TLS titkosítás) védik, és biztonságos Firebase-szervereken tárolják. Az interneten keresztüli átvitel azonban nem garantálható 100%-ban.\n\n6. GYERMEKEK ADATVÉDELME\nAlkalmazásunk nem 13 éven aluli gyermekek számára készült. Ha azt észleljük, hogy tudatosan gyűjtöttünk személyes adatokat egy 13 éven aluli gyermekről, azonnal töröljük.\n\n7. ADATOK TÖRLÉSE (FIÓK TÖRLÉSE)\nA felhasználók bármikor véglegesen törölhetik fiókjukat és az összes személyes adatot a Beállítások „Fiók törlése” opciójával. A törlési folyamat visszafordíthatatlan, és minden tartalom (sztorik, megjegyzések) törlődik az adatbázisból vagy anonimizálódik.\n\n8. LÉPJEN KAPCSOLATBA\nHa kérdése van ezzel a szabályzattal kapcsolatban, forduljon hozzánk:\nE-mail: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'FELHASZNÁLÁSI FELTÉTELEK (EULA)\nUtolsó frissítés: 2025. december 27\n\n1. PÁROK ÉS ELFOGADÁS\nA jelen Felhasználási Feltételek kötelező érvényű szerződést képeznek mindenki között, aki letölti és használja a Codex alkalmazást (\"Felhasználó\") és a Codexet (\"Vállalat\"). Az alkalmazás használatával Ön elfogadja ezeket a feltételeket.\n\n2. SZÁMLABIZTONSÁG\n• A felhasználók személyesen felelősek fiókjuk biztonságáért.\n• A jelszó megosztása szigorúan tilos.\n• Fiókok létrehozása mások nevében vagy megszemélyesítési fiókok nem megengedett.\n\n3. TARTALMI IRÁNYELV ÉS FELHASZNÁLÓI MAGATARTÁS (UGC)\nA Codex lehetővé teszi a felhasználók számára tartalom előállítását. A következő műveletek SZIGORÚAN TILOS, és a fiók végleges megszüntetését (tiltás) eredményezik:\n\nA. Tiltott tartalom:\n• Gyűlöletbeszéd: Fajon, valláson, nemen, szexuális irányultságon vagy etnikai származáson alapuló megkülönböztetés és sértés.\n• Erőszak és zaklatás: fenyegetés, zaklatás, öngyilkosságra való bátorítás vagy szélsőséges erőszakot tartalmazó szövegek.\n• Pornográfia: Nyíltan szexuális anyagok és minden olyan tartalom, amely gyermekbántalmazást tartalmaz.\n• Illegális tevékenységek: Kábítószer-kereskedelem, fegyverértékesítés vagy bűnözésre való felbujtás.\n\nB. Spam és manipuláció:\n• Ismétlődő megjegyzések, hamis olvasási számok vagy rendszermanipuláció.\n\n4. SZELLEMI TULAJDON ÉS SZERZŐI JOG\n• Szerzői jogok: A Codexen írt történetek és könyvek szerzői joga 100%-ban ÖNTÉRT AZ. A Codex nem követel tulajdonjogot a munkád felett.\n• Licenc megadása: Ha tartalmat tölt fel az alkalmazásba, világszerte jogdíjmentes licencet ad a Codexnek a tartalom alkalmazáson belüli megjelenítésére, közzétételére, népszerűsítésére és tárolására.\n• Szerzői jogok megsértése: Mások munkájának engedély nélküli másolása (plágium) tilos. A jogsértő tartalmat eltávolítjuk, a visszaeső elkövetők fiókjait pedig lezárjuk.\n\n5. ELŐFIZETÉS ÉS VIRTUÁLIS TERMÉKEK (ÉRME)\n• Érmerendszer: Az alkalmazásban vásárolt „érmék” virtuális termékek, és nem valódi pénznemek.\n• Visszatérítési szabályzat: A digitális áruk természetéből adódóan az érmevásárlások nem téríthetők vissza.\n• Bevételi modell: A szerzők az előfizetési rendszeren keresztül megszerzett kifizetéseket kérhetnek a Codex által meghatározott szabályokon és küszöbértékeken belül.\n\n6. NYILATKOZAT\nAz alkalmazás „AHOGY VAN”. A Codex nem garantálja a zavartalan és hibamentes működést, illetve az adatvédelmet minden veszteség ellen. A Codex nem vállal felelősséget a felhasználók által megosztott tartalmakért.\n\n7. VÁLTOZÁSOK\nA Codex fenntartja a jogot, hogy ezeket a feltételeket bármikor frissítse. A jelentősebb változásokról a pályázaton belül értesítünk.';

  @override
  String get genreTraveler => 'Műfaj utazó';

  @override
  String get marathonRunner => 'Maraton Futó';

  @override
  String get speedReader => 'Gyorsolvasó';

  @override
  String get libraryWorm => 'Könyvtári féreg';

  @override
  String get loyalReader => 'Hűséges Olvasó';

  @override
  String get consistencyKing => 'Következetesség királya';

  @override
  String get bestSeller => 'Legjobb eladó';

  @override
  String get lordOfWords => 'Szavak Ura';

  @override
  String get firstStep => 'Első lépés';

  @override
  String get sharer => 'Megosztó';

  @override
  String get patron => 'Mecénás';

  @override
  String get founder => 'Alapító tag';

  @override
  String get level => 'Szint';

  @override
  String get locked => 'ZÁRVA';

  @override
  String get writersOfTheDay => 'A nap írói';

  @override
  String get noCommentsYet => 'Még nincsenek megjegyzések.';

  @override
  String get storyWorld => 'Mesevilág';

  @override
  String get exploreStoryWorld => 'Fedezze fel a történetek világát';

  @override
  String get worldAndGlossary => 'Világ és szószedet';

  @override
  String get timeline => 'Idővonal';

  @override
  String get addCharacter => 'Karakter hozzáadása';

  @override
  String get editCharacter => 'Karakter szerkesztése';

  @override
  String get charNameLabel => 'Név';

  @override
  String get charRoleLabel => 'Szerep (pl.: főszereplő)';

  @override
  String get charDescLabel => 'Jellemvonások/Személyiség';

  @override
  String get noCharactersYet => 'Még nincsenek karakterek hozzáadva.';

  @override
  String get unnamed => 'Névtelen';

  @override
  String get newEntry => 'Új bejegyzés';

  @override
  String get termNameLabel => 'Kifejezés neve';

  @override
  String get descriptionLabel => 'Leírás';

  @override
  String get typeLocation => 'Helyszín';

  @override
  String get typeTerm => 'Term';

  @override
  String get typeLocationLabel => 'Helyszín';

  @override
  String get typeTermLabel => 'Term';

  @override
  String get typeItem => 'Tétel';

  @override
  String get typeMagic => 'Varázslat';

  @override
  String get noDescription => 'Nincs leírás.';

  @override
  String get addEvent => 'Esemény hozzáadása';

  @override
  String get eventHint => 'Esemény tipp';

  @override
  String get addToPlaylist => 'Hozzáadás a listához';

  @override
  String get createPlaylist => 'Új lista létrehozása';

  @override
  String get playlistNameHint => 'Lista neve (pl.: legjobb horrortörténetek)';

  @override
  String get noPlaylists => 'Nincsenek listái.';

  @override
  String get noPublicPlaylists =>
      'Nincs nyilvános lista ehhez a felhasználóhoz.';

  @override
  String get addedToPlaylist => 'Hozzáadva a listához';

  @override
  String get removedFromPlaylist => 'Eltávolítva a listáról';

  @override
  String get deletePlaylistQuestion => 'Biztosan törli ezt a listát?';

  @override
  String get discussionTitle => 'Megbeszélések';

  @override
  String get discussionPlaceholder => 'Ossza meg gondolatait...';

  @override
  String get globalFeed => 'Globális';

  @override
  String get followingFeed => 'Követve';

  @override
  String get repost => 'Újraküldés';

  @override
  String get reply => 'Válaszolj';

  @override
  String get loadMore => 'Load More';

  @override
  String characterLimit(int count) {
    return 'Fennmaradó: $count';
  }

  @override
  String get reposted => 'Újra közzétéve';

  @override
  String get discussionDetailTitle => 'A megbeszélés részletei';

  @override
  String get discussionDeleted => 'Ez a vita törölve.';

  @override
  String get commentsTitle => 'Megjegyzések';

  @override
  String get noComments => 'Még nincsenek megjegyzések.';

  @override
  String get writeComment => 'Írj megjegyzést...';

  @override
  String replyingTo(String userName) {
    return 'Válasz erre: $userName';
  }

  @override
  String get hintReply => 'Írj választ...';

  @override
  String get hintComment => 'Írj megjegyzést...';

  @override
  String get selectStory => 'Válassza a Történet lehetőséget';

  @override
  String get searchBook => 'Keresés a könyvben...';

  @override
  String get noResults => 'Nincs eredmény.';

  @override
  String get anonymous => 'Névtelen';

  @override
  String get emptyFollowing => 'A következő hírcsatorna üres.';

  @override
  String get quoteShared => 'Idézet megosztva!';

  @override
  String get quote => 'Idézet';

  @override
  String get quoteSubtitle => 'Oszd meg megjegyzéssel';

  @override
  String get reportReason => 'Indok bejelentése...';

  @override
  String get writeSomething => 'Írj valamit...';

  @override
  String get authorLabel => 'Szerző';

  @override
  String get readButton => 'OLVASSA EL';

  @override
  String shareText(String content) {
    return '$content \n\nMegosztva a Codex alkalmazásban.';
  }

  @override
  String get timeJustNow => 'Csak most';

  @override
  String timeMinutes(int count) {
    return '$count perce';
  }

  @override
  String timeHours(int count) {
    return '$count órája';
  }

  @override
  String timeDays(int count) {
    return '$count napja';
  }

  @override
  String get popularSearches => 'Népszerű keresések';

  @override
  String get discussionsTab => 'Megbeszélések';

  @override
  String get booksTab => 'Könyvek';

  @override
  String get noDiscussionFound => 'Nem található megfelelő vita.';

  @override
  String get incomeSection => 'Jövedelem';

  @override
  String get blockUser => 'Letiltott felhasználók';

  @override
  String get noBlockedUsers => 'Nincsenek letiltott felhasználók.';

  @override
  String get unblockSuccess => 'Felhasználó letiltása feloldva.';

  @override
  String get userBlocked => 'Felhasználó blokkolva';

  @override
  String get reportSent => 'Jelentés elküldve.';

  @override
  String get userBlockedDescription =>
      'Nem tekintheti meg ezt a profilt, mert letiltotta ezt a felhasználót.';

  @override
  String get unblockUserCapital => 'FELOLDÁS';

  @override
  String get addToList => 'Hozzáadás a listához';

  @override
  String get createNewList => 'Új lista létrehozása';

  @override
  String get listNameHint => 'Lista neve (pl.: Szomorú történetek)';

  @override
  String get noListsYet => 'Még nincsenek listái.';

  @override
  String get untitledList => 'Névtelen lista';

  @override
  String get seeAll => 'Összes megtekintése';

  @override
  String get noTrendingTags => 'Még nincsenek felkapott címkék';

  @override
  String get quickSearch => 'Gyors keresés';

  @override
  String get trendingTitle => 'Felkapott az Ön számára';

  @override
  String get confirmPassword => 'Erősítse meg az Új jelszót';

  @override
  String get passwordsDoNotMatch => 'A jelszavak nem egyeznek.';

  @override
  String get usernameAlreadyExists =>
      'A felhasználónév már foglalt, próbálkozzon másikkal.';

  @override
  String get googleAccountRestored => 'A régi fiók sikeresen visszaállítva.';

  @override
  String get ageRequiredForGoogle =>
      'A folytatáshoz válassza ki a születési dátumot.';

  @override
  String get emailAlreadyInUse => 'Az e-mail már használatban van.';

  @override
  String get weakPassword => 'A jelszó túl gyenge.';

  @override
  String get passwordWrong => 'Helytelen jelszó';

  @override
  String get logoutConfirmation => 'Biztos, hogy ki akar jelentkezni?';

  @override
  String get pioneerBadge => 'Úttörő';

  @override
  String get pioneerBadgeDesc => 'A Codex korai tagja';

  @override
  String registrationRank(int rank) {
    return 'Regisztrációs rang: $rank';
  }

  @override
  String get verifiedBadge => 'Ellenőrzött';

  @override
  String get verifiedBadgeDesc => 'Igazolt író';

  @override
  String get wordHunterDesc => '10 000 szót talált';

  @override
  String get chapterBeastDesc => 'Olvass el 50 fejezetet';

  @override
  String get genreTravelerDesc => 'Olvass 5 különböző műfajban';

  @override
  String get marathonRunnerDesc => 'Olvasson 3 órán át megállás nélkül';

  @override
  String get speedReaderDesc => 'Egy nap alatt elkészült egy könyv';

  @override
  String get libraryWormDesc => '20 könyv került a könyvtárba';

  @override
  String get loyalReaderDesc => '7 egymást követő napon bejelentkezve';

  @override
  String get consistencyKingDesc => 'Egy hónapig minden nap írok';

  @override
  String get bestSellerDesc => '1000 olvasót ért el';

  @override
  String get lordOfWordsDesc => 'Több mint 100 000 szót írt';

  @override
  String get firstStepDesc => 'Megjelent az első történet';

  @override
  String get sharerDesc => '10 történetet osztott meg barátaival';

  @override
  String get patronDesc => 'Érmékkel támogatott egy szerzőt';

  @override
  String get founderDesc => 'Az első 100 tag egyike';

  @override
  String get like => 'tetszik';

  @override
  String get nope => 'Nem';

  @override
  String get superLike => 'Szuper tetszik';

  @override
  String get swipeLimitReached => 'Elérte a napi csúsztatási korlátot!';

  @override
  String get hour => 'óra';

  @override
  String get minute => 'min';

  @override
  String get second => 'mp';

  @override
  String get charImageLabel => 'Karakter kép';

  @override
  String get editEntry => 'Bejegyzés szerkesztése';

  @override
  String get type => 'Írja be';

  @override
  String get noEntriesYet => 'Még nincsenek bejegyzések.';

  @override
  String get editEvent => 'Esemény szerkesztése';

  @override
  String get noEventsYet => 'Még nincsenek események.';

  @override
  String get search => 'Keresés';

  @override
  String get matureContentInfo =>
      'Tartalmaz ez a történet felnőtteknek szóló tartalmat (erőszak, szleng vagy szexualitás)?';

  @override
  String get freeChaptersCount => 'Ingyenes fejezetek száma';

  @override
  String get storyTitleHint => 'Adj címet a történetednek...';

  @override
  String get freeChaptersCountLabel => 'Ingyenes fejezetek száma';

  @override
  String get storySummaryHint => 'Írjon egy rövid összefoglalót az olvasóknak.';

  @override
  String get trending => 'Felkapott';

  @override
  String get newLabel => 'ÚJ';

  @override
  String get mostPopularWork => 'Legnépszerűbb Munka';

  @override
  String get joinedAt => 'Csatlakozott itt';

  @override
  String get socialMedia => 'Social Media';

  @override
  String get months => 'hónap';

  @override
  String get paymentMethodInfo => 'Fizetési mód információ';

  @override
  String get paymentMethodHint => 'Válasszon vagy adjon hozzá fizetési módot';

  @override
  String get systemDeduction => 'Rendszerlevonás';

  @override
  String get popularFeed => 'Népszerű hírcsatorna';

  @override
  String get discussionSearchHint => 'Könyv, téma vagy címke keresése...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count válasz megtekintése',
      one: '1 válasz megtekintése',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Történet',
      one: '1 Történet',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Tekintse meg a \'$name\' listát! $name történetet tartalmaz.';
  }

  @override
  String get sharePost => 'Megosztás';

  @override
  String get noDiscussions => 'Csend itt. Törd meg a csendet!';

  @override
  String get social => 'Társadalmi';

  @override
  String get system => 'Rendszer';

  @override
  String get notificationsTitle => 'Értesítések';

  @override
  String get unblockUser => 'Blokkolás feloldása';

  @override
  String get charactersLabel => 'Karakterek';

  @override
  String get today => 'Ma';

  @override
  String get startDiscussion => 'Beszélgetés indítása';

  @override
  String get reportPost => 'Jelentés';

  @override
  String get legalSection => 'Jogi';

  @override
  String get noTrending => 'Még nincs trend';

  @override
  String get amount => 'Összeg';

  @override
  String get invalidFeaturedCleared =>
      'Az érvénytelen kiemelt bejegyzések megtisztítva.';

  @override
  String get blockConfirmation => 'Biztosan letiltja ezt a felhasználót?';

  @override
  String get recommendationsForYou => 'Ajánlások Önnek';

  @override
  String get noRecommendations => 'Még nincsenek ajánlások.';

  @override
  String get noStoriesFound => 'Nem található történet.';

  @override
  String get users => 'Felhasználók';

  @override
  String get searchForUsers => 'Gépeljen a felhasználók kereséséhez...';

  @override
  String get noUsersFound => 'Nem található felhasználó.';

  @override
  String get requests => 'Kérések';

  @override
  String get matches => 'Gyufák';

  @override
  String get noMatchesYet => 'Még nincsenek mérkőzések.';

  @override
  String get selected => 'Kiválasztva';

  @override
  String get mostLikedChapter => 'Legkedveltebb fejezet';

  @override
  String get cantMessage => 'Nem lehet üzenetet küldeni';

  @override
  String get copy => 'Másolás';

  @override
  String get addSection => 'Szakasz hozzáadása';

  @override
  String get popularTags => 'Népszerű címkék';

  @override
  String get writerStats => 'Írói statisztika';

  @override
  String get mustLogin => 'Be kell jelentkeznie';

  @override
  String get readyToExploreWorld => 'Készen állsz új világok felfedezésére?';

  @override
  String get viewWorld => 'Nézze meg a világot';

  @override
  String get resume => 'Folytatás';

  @override
  String get finish => 'Befejezés';

  @override
  String get tags => 'Címkék';

  @override
  String get adultContentWarning =>
      'Figyelmeztetés felnőtteknek szóló tartalomra (18+)';

  @override
  String get freeChapters => 'Ingyenes fejezetek';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Felhasználó';

  @override
  String get photoSent => '📸 Fotó elküldve';

  @override
  String get photoMessage2 => '📸 Fotó';

  @override
  String get contentLoadError => 'Hiba a tartalom betöltésekor.';

  @override
  String get paymentError => 'Fizetési hiba';

  @override
  String get errorGeneric => 'Hiba';

  @override
  String get storyLanguage => 'Történet nyelve';

  @override
  String get contentLanguagePref => 'Tartalom nyelvi beállítása';

  @override
  String get contentLangDesc =>
      'Milyen nyelvű tartalmat szeretne látni a Felfedezés oldalon?';

  @override
  String get contentSection => 'TARTALOM';

  @override
  String get chinese => 'kínai';

  @override
  String get hindi => 'hindi';

  @override
  String get portuguese => 'portugál';

  @override
  String get japanese => 'japán';

  @override
  String get arabic => 'arab';

  @override
  String get korean => 'koreai';

  @override
  String get sendFeedback => 'Visszajelzés küldése';

  @override
  String get feedbackPlaceholder => 'Írjon hibát, javaslatot vagy panaszt...';

  @override
  String get feedbackSent => 'Üzenet elküldve!';

  @override
  String get noFeedback => 'Még nincsenek üzenetek.';

  @override
  String get writeReply => 'Írd meg a válaszod...';

  @override
  String get replySent => 'Válasz elküldve!';

  @override
  String get systemAndFeedback => 'Rendszer';

  @override
  String get signature => 'Aláírás';

  @override
  String get codexTeam => 'CODEX csapat';

  @override
  String get feedbackTitle => 'Visszajelzés';

  @override
  String get feedbackSubtitle => 'Szeretnénk hallani rólad!';

  @override
  String get feedbackHint => 'Írd ide visszajelzésedet...';

  @override
  String get feedbackError =>
      'Nem sikerült visszajelzést küldeni. Kérjük, próbálja újra később.';

  @override
  String get feedbackTypeLabel => 'Visszajelzés típusa';

  @override
  String get bugReport => 'Hibajelentés';

  @override
  String get featureRequest => 'Funkciókérés';

  @override
  String get generalFeedback => 'Általános visszajelzés';

  @override
  String get selectFeedbackType => 'Válassza ki a visszajelzés típusát';

  @override
  String get feedbackTypeRequired => 'A visszajelzés típusa kötelező.';

  @override
  String get yourMessage => 'Az Ön üzenete';

  @override
  String get adminReply => 'Admin válasz';

  @override
  String get waitingForReply => 'Válaszra várva...';

  @override
  String get updateAvailableTitle => 'Új frissítés elérhető!';

  @override
  String get updateAvailableDesc =>
      'Töltse le a frissítést a jobb élmény és az új funkciók érdekében.';

  @override
  String get updateRequiredDesc =>
      'Az alkalmazás használatának folytatásához telepítenie kell ezt a frissítést.';

  @override
  String get updateNowButton => 'Frissítés most';

  @override
  String get updateLaterButton => 'Később';

  @override
  String get updateRequiredWarning => 'Ez a frissítés szükséges';

  @override
  String get tutorialHomeWalletTitle => 'Pénztárca és Áruház';

  @override
  String get tutorialHomeWalletDesc =>
      'Tekintse meg Codex Coin egyenlegét, és vásároljon új érméket az üzletből.';

  @override
  String get tutorialHomeNotificationsTitle => 'Értesítések';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Azonnali értesítéseket kaphat történeteiről és új követőiről.';

  @override
  String get tutorialHomeChatTitle => 'Üzenetek';

  @override
  String get tutorialHomeChatDesc => 'Üzenet a többi íróval és olvasóval.';

  @override
  String get tutorialHomeForumTitle => 'Fórum és vita';

  @override
  String get tutorialHomeForumDesc =>
      'Használja ezt a közösséggel való interakcióhoz és témák megvitatásához.';

  @override
  String get tutorialHomeWriteTitle => 'Írj történetet';

  @override
  String get tutorialHomeWriteDesc =>
      'Kattintson erre a gombra, hogy létrehozza saját történetét, és bejelentse a világnak.';

  @override
  String get tutorialHomeProfileTitle => 'Saját profil';

  @override
  String get tutorialHomeProfileDesc =>
      'Itt kezelheti történeteit és profilbeállításait.';

  @override
  String get tutorialHomeMatchTitle => 'Írómeccs';

  @override
  String get tutorialHomeMatchDesc =>
      'Ezzel a gombbal fedezhet fel új írókat és találkozhat velük! Próbáljuk meg.';

  @override
  String get tutorialChatNewMsgTitle => 'Új üzenet';

  @override
  String get tutorialChatNewMsgDesc => 'Indítson el egy új csevegést innen.';

  @override
  String get tutorialChatSearchTitle => 'Keresés';

  @override
  String get tutorialChatSearchDesc => 'Keressen a meglévő csevegéseiben.';

  @override
  String get tutorialProfileEditTitle => 'Profil szerkesztése';

  @override
  String get tutorialProfileEditDesc =>
      'Frissítse életrajzát, felhasználónevét és profilfotóit itt.';

  @override
  String get tutorialProfileSettingsTitle => 'Beállítások elemre';

  @override
  String get tutorialProfileSettingsDesc =>
      'Itt kezelheti az alkalmazásbeállításokat, az adatvédelmi beállításokat és a témát.';

  @override
  String get tutorialSearchTitle => 'Átfogó keresés';

  @override
  String get tutorialSearchDesc =>
      'Keresés történet neve, szerzője vagy kulcsszavak alapján.';

  @override
  String get tutorialSearchCategoriesTitle => 'Kategóriák';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Szűrje ki a történeteket az Önt érdeklő műfajok kiválasztásával.';

  @override
  String get tutorialDiscussionTitle => 'Vita témák';

  @override
  String get tutorialDiscussionDesc =>
      'Tekintse meg az aktuális beszélgetéseket, ahol kapcsolatba léphet a közösséggel.';

  @override
  String get tutorialDiscussionAddTitle => 'Új téma megnyitása';

  @override
  String get tutorialDiscussionAddDesc =>
      'Ezzel a gombbal indíthatja el saját vitatémáját.';

  @override
  String get tutorialCoinPackagesTitle => 'Codex érmecsomagok';

  @override
  String get tutorialCoinPackagesDesc =>
      'Szerezzen érméket az eredeti történetek eléréséhez és az írók támogatásához.';

  @override
  String get tutorialCoinFreeTitle => 'Ingyenes érme';

  @override
  String get tutorialCoinFreeDesc =>
      'Keressen ingyenes érméket hirdetések vagy napi bónuszok megtekintésével.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Rangsorszűrők';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Tekintse meg a heti, havi vagy minden idők legjobbjait.';

  @override
  String get tutorialLeaderboardListTitle => 'Pódium';

  @override
  String get tutorialLeaderboardListDesc =>
      'Fedezze fel az alkalmazás legnépszerűbb íróit és történeteit.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Történet borítója';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Tölts fel egy lenyűgöző borítóképet, hogy lenyűgözd az olvasókat.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'A történet részletei';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Határozza meg történetét a cím, az összefoglaló és a műfajok beállításával.';

  @override
  String get tutorialWriteStatsTitle => 'Írói statisztika';

  @override
  String get tutorialWriteStatsDesc =>
      'Itt nyomon követheti történetei összes olvasottságát, kedvelését és követőit.';

  @override
  String get tutorialWriteCreateTitle => 'Új történet létrehozása';

  @override
  String get tutorialWriteCreateDesc =>
      'Engedd szabadjára a fantáziádat! Ezzel a gombbal új történetet írhat.';

  @override
  String get tutorialReadingSettingsTitle => 'Megjelenés beállításai';

  @override
  String get tutorialReadingSettingsDesc =>
      'Állítsa be tetszés szerint a betűméretet, a típust és a háttérszínt.';

  @override
  String get tutorialReadingTtsTitle => 'Hangolvasás';

  @override
  String get tutorialReadingTtsDesc =>
      'Meg akarod hallgatni a történetet? Ezzel a gombbal indítsa el a hangolvasást.';

  @override
  String get tutorialReadingLikeTitle => 'Lájkold és Kommentáld';

  @override
  String get tutorialReadingLikeDesc =>
      'Lájkold a történetet, hogy támogasd a szerzőt, és oszd meg gondolataidat megjegyzésekben.';

  @override
  String get tutorialMatchCardTitle => 'Írókártyák';

  @override
  String get tutorialMatchCardDesc =>
      'Itt tekintheti meg az írói profilokat és a népszerű történeteket.';

  @override
  String get tutorialMatchLikeTitle => 'tetszik';

  @override
  String get tutorialMatchLikeDesc =>
      'Húzza jobbra, vagy nyomja meg ezt a gombot, hogy kedvelje az írót.';

  @override
  String get tutorialMatchDislikeTitle => 'Pass';

  @override
  String get tutorialMatchDislikeDesc =>
      'Csúsztasson balra, vagy nyomja meg ezt a gombot, ha nem érdekli.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Szuper tetszik';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Nagyon tetszett? Szuper tetszik felhívni a figyelmet!';

  @override
  String get tutorialSkip => 'UGRÁS';

  @override
  String get tutorialContinueReadingTitle => 'Olvasás folytatása';

  @override
  String get tutorialContinueReadingDesc =>
      'Folytassa a történeteit onnan, ahol abbahagyta.';

  @override
  String get tutorialStoryCardsTitle => 'Történetkártyák';

  @override
  String get tutorialStoryCardsDesc =>
      'Érintse meg az olvasás megkezdéséhez vagy a részletek megtekintéséhez.';

  @override
  String get tutorialLibraryTitle => 'Az Ön könyvtára';

  @override
  String get tutorialLibraryDesc =>
      'Itt érheti el mentett történeteit, letöltéseit és olvasási listáit.';

  @override
  String get tutorialMenuSettingsTitle => 'Menü és Beállítások';

  @override
  String get tutorialMenuSettingsDesc =>
      'Ebben a menüben találhat beállításokat, témabeállításokat, ranglistát és egyebeket.';

  @override
  String get tutorialWelcomeTitle => 'Üdvözöljük a Codexben!';

  @override
  String get tutorialWelcomeDesc =>
      'Bemutatjuk az alkalmazást. Koppintson bárhova a körutazás folytatásához vagy kihagyásához.';

  @override
  String get totalLabel => 'összesen';

  @override
  String get reactionsLabel => 'Reakciók';

  @override
  String get voiceNotesLabel => 'Hangjegyzetek';

  @override
  String get recordLabel => 'Felvétel';

  @override
  String get noVoiceNotes => 'Még nincsenek hangjegyzetek';

  @override
  String get firstVoiceNotePrompt => 'Hagyja meg az első hangjegyzetet!';

  @override
  String get microphonePermissionRequired => 'Mikrofon engedély szükséges';

  @override
  String get saveVoiceNote => 'Hangjegyzet mentése';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Hangfelvétel a $index bekezdéshez';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Max $time';
  }

  @override
  String get startRecordingPrompt =>
      'Érintse meg a gombot a felvétel elindításához';

  @override
  String get voiceNoteUploadError => 'A hangjegyzet feltöltése sikertelen';

  @override
  String get report => 'Jelentés';

  @override
  String get podcastStudio => 'Podcast Stúdió';

  @override
  String get soundEffects => 'Hangeffektusok';

  @override
  String get startNarrationPrompt =>
      'Érintse meg a felvétel gombot a fejezet narrációjának elindításához';

  @override
  String get narrationUploading => 'Narráció feltöltése...';

  @override
  String get narrationUploadSuccess => 'Sikeresen feltöltve!';

  @override
  String get narrationUploadError => 'A feltöltés sikertelen';

  @override
  String get selectNarration => 'Válassza a Narráció lehetőséget';

  @override
  String narratorLabel(String name) {
    return 'Narrátor: $name';
  }

  @override
  String get noNarrations => 'Még nincsenek elbeszélések';

  @override
  String get firstNarrationPrompt => 'Rögzítse az első hangoskönyvet!';

  @override
  String get pendingNarrationsEmpty => 'Nincsenek függőben lévő elbeszélések';

  @override
  String get approve => 'Jóváhagyni';

  @override
  String get nowPlaying => 'MOST JÁTSZIK';

  @override
  String get sleepTimer => 'Elalvásidőzítő';

  @override
  String minutesLabel(int minutes) {
    return '$minutes perc';
  }

  @override
  String get endOfChapter => 'Fejezet vége';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Álljon meg $minutes perc múlva';
  }

  @override
  String get newAudioChapter => 'Új audio fejezet';

  @override
  String get editAudioChapter => 'Fejezet szerkesztése';

  @override
  String get recordingStatusLabel => 'Felvétel...';

  @override
  String get recordingCompleteLabel => 'Felvétel kész';

  @override
  String get rerecordLabel => 'Újra rögzíteni';

  @override
  String get readyToRecordLabel => 'Felvételre kész';

  @override
  String get startRecordingActionLabel =>
      'Érintse meg a gombot a felvétel elindításához';

  @override
  String get storyFormat => 'Sztori formátum';

  @override
  String get writtenStory => 'Írott történet';

  @override
  String get writeText => 'Írja szövegként';

  @override
  String get audioStory => 'Hangos történet';

  @override
  String get recordAudio => 'Felvétel hangként';

  @override
  String get audioStoryInfo =>
      'A történetet hangként rögzíti. Minden fejezetet mikrofonnal olvashat.';

  @override
  String get effectRain => 'Eső';

  @override
  String get effectThunder => 'Mennydörgés';

  @override
  String get effectWind => 'Szél';

  @override
  String get effectFire => 'Tűz';

  @override
  String get effectOcean => 'Óceán hullámai';

  @override
  String get effectBirds => 'Madarak';

  @override
  String get effectFootsteps => 'Lépések';

  @override
  String get effectDoor => 'Ajtó Nyitás';

  @override
  String get effectKnock => 'Ajtókopogtatás';

  @override
  String get effectGlass => 'Üvegtörés';

  @override
  String get effectSuspense => 'Suspense';

  @override
  String get effectRomantic => 'Romantikus';

  @override
  String get effectHappy => 'Boldog';

  @override
  String get effectSad => 'Szomorú';

  @override
  String get effectHorror => 'Horror';

  @override
  String get effectCrowd => 'Tömeg';

  @override
  String get effectCity => 'Város';

  @override
  String get effectForest => 'Erdő';

  @override
  String get anonymousLabel => 'Névtelen';

  @override
  String get categoryNature => 'Természet';

  @override
  String get categoryAction => 'Akció';

  @override
  String get categoryMusic => 'Zene';

  @override
  String get categoryAmbience => 'Ambience';

  @override
  String get pleaseEnterChapterTitle => 'Kérjük, adja meg a fejezet címét';

  @override
  String get pleaseRecordAudio => 'Kérjük, rögzítsen hangot';

  @override
  String get paragraph => 'bekezdés';

  @override
  String get noPendingNarrations => 'Nincsenek függőben lévő elbeszélések';

  @override
  String effectsCount(int count) {
    return '$count effektusok';
  }

  @override
  String get studioGain => 'Nyereség';

  @override
  String get studioReverb => 'Reverb';

  @override
  String get studioNoiseReduction => 'Zajcsökkentés';

  @override
  String get micSettings => 'Mikrofon beállítások';

  @override
  String get waveform => 'Hullámforma';

  @override
  String get fromYourVoice => 'Az Ön hangjából';

  @override
  String get listenNow => 'Figyelj most';

  @override
  String get minutes => 'Percek';

  @override
  String get effectPiano => 'Piano';

  @override
  String get speed => 'Sebesség';

  @override
  String get likeVerb => 'tetszik';

  @override
  String get studioRecording => 'Felvétel';

  @override
  String get studioPaused => 'Szüneteltetve';

  @override
  String get studioResume => 'Folytatás';

  @override
  String get studioStop => 'Állj';

  @override
  String get studioTrimStart => 'Trim Start';

  @override
  String get studioTrimEnd => 'Vágás vége';

  @override
  String get studioDeleteSegment => 'Szegmens törlése';

  @override
  String get studioNoiseRemoval => 'Zajeltávolítás';

  @override
  String get studioAudioCleaning => 'Audio tisztítás';

  @override
  String get studioEffectsLibrary => 'Effects Library';

  @override
  String get authorNote => 'Szerző megjegyzése';

  @override
  String get listenAuthorNote => 'Hallgassa meg a Szerző megjegyzését';

  @override
  String get addToCollection => 'Hozzáadás a gyűjteményhez';

  @override
  String get createCollection => 'Gyűjtemény létrehozása';

  @override
  String get collectionName => 'Gyűjtemény neve';

  @override
  String get myCollections => 'Saját gyűjteményeim';

  @override
  String get readyToRecord => 'Felvételre kész';

  @override
  String get script => 'Script';

  @override
  String get autoScroll => 'Automatikus görgetés';

  @override
  String get discardRecordingTitle => 'Felvétel elvetése';

  @override
  String get discardRecordingDesc => 'Felvétel leírásának elvetése';

  @override
  String get uploadSuccess => 'Sikeres feltöltés';

  @override
  String uploadFailed(String error) {
    return 'Feltöltés sikertelen';
  }

  @override
  String get narrationPublishedTitle => 'Elbeszélés Megjelent';

  @override
  String get narrationPublishedDesc => 'Elbeszélés Megjelent Leírás';

  @override
  String get micPermissionRequired => 'Mikrofon engedély szükséges';

  @override
  String get giftLabel => 'Ajándékcímke';

  @override
  String get bookmark => 'Könyvjelző';

  @override
  String get bookmarkAdded => 'Könyvjelző hozzáadva';

  @override
  String get bookmarkRemoved => 'Könyvjelző eltávolítva';

  @override
  String get selectGift => 'Válassza az Ajándék lehetőséget';

  @override
  String giftSent(String name) {
    return 'Ajándék elküldve: $name';
  }

  @override
  String get premiumListening => 'Prémium zenehallgatás';

  @override
  String get noCollectionsYet => 'Még nincsenek gyűjtemények.';

  @override
  String get createFirstCollection => 'Hozd létre első gyűjteményedet!';

  @override
  String storiesCount(int count) {
    return '$count történetek';
  }

  @override
  String get addedToCollection => 'Hozzáadva a gyűjteményhez';

  @override
  String get removedFromCollection => 'Eltávolítva a gyűjteményből';

  @override
  String get reviewRecording => 'Felvétel áttekintése';

  @override
  String get rerecord => 'Újrafelvétel';

  @override
  String get exitRecordingTitle => 'Lépjen ki a felvételből';

  @override
  String get exitRecordingMessage => 'Lépjen ki a rögzítési üzenetből';

  @override
  String get effectAdded => 'Hatás hozzáadva';

  @override
  String get cutRegions => 'Régiók kivágása';

  @override
  String get recording => 'Felvétel';

  @override
  String get ready => 'Kész';

  @override
  String get voiceNote => 'Hangjegyzet';

  @override
  String get ecoCancellation => 'Eco lemondás';

  @override
  String get audioCompression => 'Hangtömörítés';

  @override
  String get scriptReading => 'Olvasás';

  @override
  String get scriptWriting => 'Írás';

  @override
  String get scriptWritingHint => 'Szkriptírási tipp';

  @override
  String get enterScriptHint => 'Írja be a Script Hint';

  @override
  String get audioEditor => 'Hangszerkesztő';

  @override
  String get trimAudio => 'Hang levágása';

  @override
  String get audioEffects => 'Hangeffektusok';

  @override
  String get fadeEffects => 'Fade Effects';

  @override
  String get backgroundMusic => 'Háttérzene';

  @override
  String get noiseReduction => 'Zajcsökkentés';

  @override
  String get bassBoost => 'Bass Boost';

  @override
  String get reverb => 'Reverb';

  @override
  String get duration => 'Időtartam';

  @override
  String get applyChanges => 'Módosítások alkalmazása';

  @override
  String get bgMusicRain => 'Eső';

  @override
  String get bgMusicForest => 'Erdő';

  @override
  String get bgMusicPiano => 'zongora';

  @override
  String get bgMusicLofi => 'Lofi';

  @override
  String get bgMusicOcean => 'Óceán';

  @override
  String get bgMusicCafe => 'Kávézó';

  @override
  String get equalizer => 'Equalizer';

  @override
  String get bass => 'Basszus';

  @override
  String get treble => 'Treble';

  @override
  String get reset => 'Reset';

  @override
  String get addBookmark => 'Könyvjelző hozzáadása';

  @override
  String get bookmarks => 'Könyvjelzők';

  @override
  String get noBookmarks => 'Még nincsenek könyvjelzők.';

  @override
  String get downloadForOffline => 'Letöltés Offline';

  @override
  String get downloading => 'Letöltés...';

  @override
  String get deleteDownload => 'Letöltés törlése';

  @override
  String get deleteDownloadConfirm => 'Letöltés törlése Megerősítés';

  @override
  String get shareAtTime => 'Megosztás időben';

  @override
  String get searchWord => 'Keresés a Wordben';

  @override
  String get chapterTitle => 'Fejezet címe';

  @override
  String get apply => 'Alkalmazni';

  @override
  String get maxDistance => 'Max távolság';

  @override
  String get defaultUserName => 'Felhasználó';

  @override
  String get insufficientCoinsForSuperLike =>
      'Nincs elegendő érme a szerkesztő választásához!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'A történet nem található';

  @override
  String get continueListening => 'Hallgassa tovább';

  @override
  String get continueReadingPrefix => 'Ahol elmentél:';

  @override
  String get startListening => 'KEZDJEN EL HALLGATÁST';

  @override
  String get minutesAbbr => 'min';

  @override
  String get audioNote => 'Hangjegyzet';

  @override
  String get commentAction => 'Megjegyzés';

  @override
  String get commentNotificationTitle => 'Új hozzászólás a történetedhez! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username megjegyzést fűzött egy idézethez: \"$username\"';
  }

  @override
  String get tokenError => 'A token információ nem érhető el.';

  @override
  String get socialLikeNotifTitle => 'Új Like';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name tetszett a bejegyzésednek: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'Új válasz';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name válaszolt a bejegyzésedre: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'idézve';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name idézte a bejegyzésedet: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'Újra közzétéve';

  @override
  String socialRepostNotifBody(String name) {
    return '$name újra közzétette a bejegyzésedet.';
  }

  @override
  String get codexCoinRateTR => '1 Codex érme = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 kódexérme = 0,20';

  @override
  String codexCoinLabel(int amount) {
    return 'mennyiség CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Kezelés és beállítások';

  @override
  String get loginRequired => 'Kérjük, jelentkezzen be';

  @override
  String get noDrafts => 'Nem található piszkozat.';

  @override
  String get defaultShareText => 'Idézet a Codex történetekből...';

  @override
  String get requiredField => 'Ez a mező kötelező';

  @override
  String get passwordMismatch => 'A jelszavak nem egyeznek';

  @override
  String get other => 'Egyéb';

  @override
  String get postUpdated => 'A bejegyzés frissítve!';

  @override
  String get commentDeleted => 'Hozzászólás törölve!';

  @override
  String get editComment => 'Megjegyzés szerkesztése';

  @override
  String get commentUpdated => 'Megjegyzés frissítve!';

  @override
  String get userBlockedYou => 'Ez a felhasználó letiltotta Önt';

  @override
  String get unblock => 'Blokkolás feloldása';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'AKTÍV';

  @override
  String get premiumFeatureNoAds => 'Reklámmentes élmény';

  @override
  String get premiumFeatureMonthlyCoins => '45 Codex-érme minden hónapban';

  @override
  String get premiumFeatureBadge => 'Exkluzív prémium jelvény';

  @override
  String premiumExpiryDate(String date) {
    return 'Lejár: $date';
  }

  @override
  String get purchaseButton => 'Vásárlás';

  @override
  String get restorePurchases => 'Vásárlások visszaállítása';

  @override
  String get coinPackageSubtitle => 'Codex érmecsomag';

  @override
  String get premiumActivated => 'Prémium tagság aktiválva! 🎉';

  @override
  String get giftReceivedTitle => 'Ajándék érkezett! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName $senderName érméket küldött Önnek a következőhöz: \'$senderName\'!';
  }

  @override
  String get giftSentTitle => 'Ajándék elküldve ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return '$amount érmét küldött $amount szerzőnek.';
  }

  @override
  String get premiumActiveTitle => 'Prémium aktív! 🌟';

  @override
  String get premiumActiveBody =>
      'Codex Premium tagságod sikeresen aktiválva lett. Köszönöm!';

  @override
  String get coinsLoadedTitle => 'Érmék betöltve 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Érmék hozzáadva fiókjához. Jó olvasást!';
  }

  @override
  String get editorsChoiceDesc => 'Kötelező olvasmány, mindenképp nézd meg';

  @override
  String get channels => 'Csatornák';

  @override
  String get createChannel => 'Csatorna létrehozása';

  @override
  String get channelDesc => 'Leírás';

  @override
  String get channelNameHint => 'Pl.: Könyvklub';

  @override
  String get joinChannel => 'Csatlakozz a csatornához';

  @override
  String get channelMembers => 'tagok';

  @override
  String get noChannels => 'Még nincsenek csatornák. Hozz létre egyet!';

  @override
  String get createChannelTitle => 'Csatorna létrehozása';

  @override
  String get noPinnedMessages => 'Nincsenek rögzített üzenetek.';

  @override
  String pinnedBy(String senderName) {
    return 'Rögzítette: $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Lassú üzemmód aktív. Kérjük, várjon ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Média feltöltése...';

  @override
  String get shareImage => 'Kép megosztása';

  @override
  String get shareVideo => 'Videó megosztása';

  @override
  String get camera => 'Kamera';

  @override
  String get moderationSettings => 'Moderálási beállítások';

  @override
  String get slowMode => 'Lassú mód';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s várakozási idő az üzenetek között';
  }

  @override
  String get selectDuration => 'Válassza ki az időtartamot';

  @override
  String userMutedFor(String duration) {
    return 'Felhasználó elnémítva a következőhöz: $duration';
  }

  @override
  String get myProfile => 'Saját profil';

  @override
  String get promoteToAdmin => 'Előléptetés adminisztrátorrá';

  @override
  String get demoteAdmin => 'Admin eltávolítása';

  @override
  String get muteUser => 'Némítás';

  @override
  String get kick => 'Rúgd';

  @override
  String get ban => 'Ban';

  @override
  String get unpinMessage => 'Oldja fel az üzenet rögzítését';

  @override
  String get pinMessage => 'Üzenet rögzítése';

  @override
  String welcomeToRoom(String roomName) {
    return 'Üdvözöljük a # $roomName szobában!';
  }

  @override
  String get startConversation => 'Indítsa el a beszélgetést.';

  @override
  String get typeToSearch => 'Írja be a kereséshez';

  @override
  String noResultsFor(String query) {
    return 'Nincs találat a következőre: \"$query\"';
  }

  @override
  String get changePassword => 'Jelszó módosítása';

  @override
  String get oldPassword => 'Régi jelszó';

  @override
  String get newPassword => 'Új jelszó';

  @override
  String get passwordRequired => 'Jelszó szükséges';

  @override
  String get incorrectPassword => 'Helytelen jelszó';

  @override
  String get passwordUpdated => 'A jelszó sikeresen frissítve';

  @override
  String enterRoomPassword(String roomName) {
    return 'Írja be a jelszót a következőhöz: #$roomName';
  }

  @override
  String get textChannels => 'SZÖVEG CSATORNÁK';

  @override
  String get createTextChannel => 'Szöveges csatorna létrehozása';

  @override
  String get textChannel => 'Szöveges csatorna';

  @override
  String get lockedChannel => 'Zárolt csatorna (titkosított)';

  @override
  String get editChannel => 'Csatorna szerkesztése';

  @override
  String get channelDescription => 'Csatorna leírása';

  @override
  String get members => 'TAGOK';

  @override
  String get online => 'ONLINE';

  @override
  String get offline => 'Offline';

  @override
  String get owner => 'Tulajdonos';

  @override
  String get admin => 'Admin';

  @override
  String slowModeDesc(int seconds) {
    return 'A tagok $seconds másodpercenként küldhetnek üzenetet.';
  }

  @override
  String get channelCreated => 'A csatorna sikeresen létrehozva';

  @override
  String get channelDeleted => 'Csatorna törölve';

  @override
  String get deleteChannelConfirm =>
      'Biztosan törlöd ezt a csatornát? Nem vonható vissza.';

  @override
  String get leaveChannelConfirm =>
      'Biztos, hogy ki akarod hagyni ezt a csatornát?';

  @override
  String get messagePinned => 'Üzenet rögzítve';

  @override
  String get messageUnpinned => 'Az üzenet rögzítése feloldva';

  @override
  String get searchChannels => 'Csatornák keresése';

  @override
  String get searchMembers => 'Tagok keresése';

  @override
  String get noMembers => 'Nem találhatók tagok';

  @override
  String get gallery => 'Galéria';

  @override
  String get copyText => 'Szöveg másolása';

  @override
  String get readingListCreated => 'Olvasási lista létrehozva';

  @override
  String get readingListDeleted => 'Olvasólista törölve';

  @override
  String get addToReadingList => 'Hozzáadás az Olvasólistához';

  @override
  String get createReadingList => 'Olvasási lista létrehozása';

  @override
  String get publicList => 'Nyilvános';

  @override
  String get privateList => 'Privát lista';

  @override
  String get emptyReadingList => 'Ez az olvasmánylista üres';

  @override
  String get join => 'Csatlakozz';

  @override
  String get required => 'Kötelező';

  @override
  String get closeSearch => 'Keresés bezárása';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Tekintse meg a Codexen készített „$listName” olvasmánylistát! $listName nagyszerű történetet tartalmaz.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Saját kódex olvasási listám: $listName';
  }

  @override
  String get noReadingListsCreated => 'Még nem hozott létre listákat.';

  @override
  String get noPublicReadingLists =>
      'Nincs nyilvános lista ehhez a felhasználóhoz.';

  @override
  String get untitledCollection => 'Névtelen gyűjtemény';

  @override
  String get shareList => 'Megosztási lista';

  @override
  String get addMembers => 'Tagok hozzáadása';

  @override
  String get broadcastChannel => 'Adás csatorna';

  @override
  String get broadcastRoom => 'Adószoba';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Csak adminisztrátorok írhatnak bejegyzéseket ebben a szobában.';

  @override
  String get roomCapacity => 'Szobakapacitás';

  @override
  String get unlimited => 'Korlátlan';

  @override
  String usersCount(int count) {
    return '$count Felhasználók';
  }

  @override
  String get roomFull => 'Teli szoba';

  @override
  String get joinRoom => 'Csatlakozz a szobához';

  @override
  String chapterAge(String age) {
    return 'fejezet $age';
  }

  @override
  String get synopsis => 'Szinopszis';

  @override
  String get nextBook => 'Következő könyv';

  @override
  String get currentlyReading => 'Jelenleg Olvasás';

  @override
  String get editorsChoiceAction => 'A szerkesztő választása';

  @override
  String matchScore(int score) {
    return '%$score Egyezés';
  }

  @override
  String get nearby => 'a közelben';

  @override
  String get editMatchProfile => 'Egyezési profil szerkesztése';

  @override
  String get photosMax5 => 'Fotók (max. 6)';

  @override
  String get booksReadCount => 'Olvasott könyvek';

  @override
  String get favoriteBook => 'Kedvenc Könyv';

  @override
  String get top10Books => 'Kedvenc Könyvek';

  @override
  String get bookLabel => 'Könyv';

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
  String get publishedANewStory => 'új történetet adott ki';

  @override
  String get publishedANewChapter => 'új fejezetet adott ki';

  @override
  String get codexChatTitle => 'Csevegés a Codexszel';

  @override
  String get codexChatSubtitle => 'Csevegés karakterekkel';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Codex előkészítése...';

  @override
  String get codexActivate => 'Aktiválja a Codexet';

  @override
  String get codexLoadingInfo =>
      'Codex motor letöltése (~2,5 GB). Ez egy egyszeri folyamat teljesen offline használatra.';

  @override
  String get codexFirstTimeInfo =>
      'A karakterrel való csevegéshez le kell töltenem a Codex motort a telefonjára (~2,5 GB). Letöltés után 100%-ban offline módban működik.';

  @override
  String get stopDownload => 'Letöltés leállítása';

  @override
  String get codexOfflineSupport =>
      'Letöltés után nincs szükség internetkapcsolatra';

  @override
  String get poweredByCodex => 'Powered by Codex';

  @override
  String get aboutCodex => 'A Codexről';

  @override
  String get codexDescription =>
      'A Codex egy szabadalmaztatott mesterséges intelligencia motor, amelyet kifejezetten a Codex Story számára fejlesztettek ki. Minden feldolgozás közvetlenül az eszközén történik.';

  @override
  String get codexLabelEngine => '🚀 Motor';

  @override
  String get codexLabelPrivacy => '🔒 Adatvédelem';

  @override
  String get codexLabelInternet => '🌐 Internet';

  @override
  String get codexLabelChat => '💬 Csevegés';

  @override
  String get codexStatusUnlimitedChat => 'Korlátlan üzenetküldés';

  @override
  String get codexStatusPrivacyInfo =>
      'Az adatok soha nem hagyják el az eszközt';

  @override
  String get codexStatusNoInternet =>
      'Nem szükséges (teljesen offline állapotban)';

  @override
  String get codexStatusCheckingDevice => 'Eszköz ellenőrzése...';

  @override
  String get codexStatusCheckingModel => 'Modellfájl ellenőrzése...';

  @override
  String get codexStatusLoadingContext =>
      'Fejezetek és karakterkörnyezet betöltése...';

  @override
  String get codexStatusStartingSession => 'Karaktermunka indítása...';

  @override
  String get codexToChatWith => 'csevegni vele';

  @override
  String codexChatHint(String characterName) {
    return 'Beszélj vele: $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'A modellfájl nem található. Kérjük, először töltse le.';

  @override
  String get storyWorldTitle => 'Mesevilág';

  @override
  String get charactersTab => 'Karakterek';

  @override
  String get glossaryTab => 'Szószedet';

  @override
  String get timelineTab => 'Idővonal';

  @override
  String get factionsTab => 'Frakciók';

  @override
  String get worldMapTab => 'Világtérkép';

  @override
  String get relationMapTab => 'Kapcsolati térkép';

  @override
  String get factionName => 'Frakció neve';

  @override
  String get factionMotto => 'Mottó';

  @override
  String get factionMottoHint => 'Pl.: Az egység az erő...';

  @override
  String get factionDescription => 'Leírás';

  @override
  String get factionColor => 'Szín';

  @override
  String get factionMembers => 'tagok';

  @override
  String get addFaction => 'Frakció hozzáadása';

  @override
  String get editFaction => 'Frakció szerkesztése';

  @override
  String get noFactionsYet => 'Még nincsenek hozzáadva frakciók.';

  @override
  String get selectMembers => 'Válassza a Tagok lehetőséget';

  @override
  String memberCount(int count) {
    return '$count Tagok';
  }

  @override
  String get addRelation => 'Kapcsolat hozzáadása';

  @override
  String get editRelation => 'Kapcsolat szerkesztése';

  @override
  String get relationType => 'Írja be';

  @override
  String get relationRomantic => '❤️ Romantikus';

  @override
  String get relationEnemy => '⚔️ Ellenség';

  @override
  String get relationFamily => '👨‍👩‍👧 Család';

  @override
  String get relationAlly => '🤝 Szövetséges';

  @override
  String get relationRival => '🔥 Rivális';

  @override
  String get relationMentor => '🎓 Mentor';

  @override
  String get relationBetrayal => '💔 Árulás';

  @override
  String get relationServant => '🛡️ Szolga';

  @override
  String get relationPolitical => '🏛️ Politikai';

  @override
  String get relationMysterious => '❓ Titokzatos';

  @override
  String get relationDescription => 'Leírás';

  @override
  String get relationStrength => 'Kapcsolat erőssége';

  @override
  String get relationDirection => 'Irány';

  @override
  String get oneWay => 'Egy út';

  @override
  String get twoWay => 'Kétirányú';

  @override
  String get showAll => 'Mind';

  @override
  String get connections => 'kapcsolatokat';

  @override
  String get noRelationsYet => 'Még nincsenek karakterrelációk hozzáadva.';

  @override
  String get selectCharacter => 'Válassza a Karakter lehetőséget';

  @override
  String get fromCharacter => '-tól';

  @override
  String get toCharacter => 'To';

  @override
  String get characterStatus => 'Állapot';

  @override
  String get statusAlive => 'Élve';

  @override
  String get statusDead => 'Halott';

  @override
  String get statusMissing => 'Hiányzik';

  @override
  String get statusUnknown => 'Ismeretlen';

  @override
  String get firstAppearance => 'Első megjelenés';

  @override
  String get firstAppearanceHint => 'Pl.: 3. fejezet';

  @override
  String get personalityTraits => 'Személyiségvonások';

  @override
  String get addTrait => 'Adja hozzá a tulajdonságot';

  @override
  String get traitName => 'Tulajdonság neve';

  @override
  String get traitNameHint => 'Pl.: Bátorság';

  @override
  String get traitValue => 'Érték (1-10)';

  @override
  String get characterGallery => 'Karakter Galéria';

  @override
  String get addImage => 'Kép hozzáadása elemre';

  @override
  String get characterProfile => 'Karakter profil';

  @override
  String get worldMap => 'Világtérkép';

  @override
  String get uploadMap => 'Térkép feltöltése';

  @override
  String get addPin => 'Pin hozzáadása';

  @override
  String get editPin => 'Pin szerkesztése';

  @override
  String get pinTitle => 'Hely neve';

  @override
  String get pinDescription => 'Hely leírása';

  @override
  String get noPinsYet => 'Még nincsenek hozzáadva tűk.';

  @override
  String get noMapYet => 'Még nincs feltöltött világtérkép.';

  @override
  String get tapToAddPin => 'Érintse meg a térképet gombostű hozzáadásához';

  @override
  String get authorControls => 'Szerzői vezérlők';

  @override
  String get visibilitySettings => 'Láthatósági beállítások';

  @override
  String get hideItem => 'Elrejtés';

  @override
  String get showItem => 'Megjelenítés';

  @override
  String get spoilerProtection => 'Spoiler védelem';

  @override
  String get visibleAfterChapter => 'Fejezet után látható';

  @override
  String get worldStats => 'Világstatisztikák';

  @override
  String get hiddenItems => 'Rejtett elemek';

  @override
  String get visibleItems => 'Látható elemek';

  @override
  String get exploreWorld => 'Fedezze fel a világot';

  @override
  String get worldBuilding => 'Világépítés';

  @override
  String get noContentYet => 'Még nincs hozzáadott tartalom.';

  @override
  String get writeToCreateStory => 'Írj egy sztori létrehozásához';

  @override
  String get recordToCreateStory => 'Rögzítsen egy történetet';

  @override
  String get voiceNoteManagementDesc =>
      'A történetedhez hangjegyzet tartozik. mit szeretnél csinálni?';

  @override
  String get draftAutoLoaded => 'Vázlat automatikusan betöltve';

  @override
  String get draftFound => 'Piszkozat található';

  @override
  String get draftRestoreQuestion =>
      'Nem mentett piszkozata van. Szeretné betölteni?';

  @override
  String get noDelete => 'Nem, Törlés';

  @override
  String get yesLoad => 'Igen, Load';

  @override
  String get selectHint => 'Válassz...';

  @override
  String get currentMembers => 'Jelenlegi tagok';

  @override
  String get charactersCount => 'karakterek száma';

  @override
  String get wordCountLabel => 'számolni szavakat';

  @override
  String get overview => 'Áttekintés';

  @override
  String get analytics => 'Analytics';

  @override
  String get quickLook => 'Quick Look';

  @override
  String get likesNoun => 'Tetszik';

  @override
  String get commentsNoun => 'Megjegyzések';

  @override
  String get libraryNoun => 'Könyvtár';

  @override
  String get authorNoteTab => 'Szerző megjegyzése';

  @override
  String get storyTip => 'Történeti tipp';

  @override
  String get dashboardAuthorNoteDesc =>
      'Győződjön meg róla, hogy a borítókép jó minőségű. Az olvasók 40%-kal többet kattintanak a vonzó borítókra.';

  @override
  String get formatInteractive => 'Interaktív történet';

  @override
  String get formatStandard => 'Szabványos';

  @override
  String get interactiveStoryDesc =>
      'Hozzon létre interaktív fikciót elágazó utakkal és különböző végződésekkel az olvasó döntései alapján.';

  @override
  String get standardStoryDesc =>
      'Hagyományos lineáris olvasási élmény fejezetről fejezetre írva.';

  @override
  String get nodes => 'Csomópontok';

  @override
  String get roadmap => 'Útiterv';

  @override
  String get howToWriteInteractive => 'Hogyan írjunk interaktív történetet?';

  @override
  String get howToWriteStep1Title => 'Kezdő csomópont létrehozása';

  @override
  String get howToWriteStep1Desc =>
      'Az első hozzáadott csomópont lesz a történet belépési pontja.';

  @override
  String get howToWriteStep2Title => 'Írja meg a történet szövegét';

  @override
  String get howToWriteStep2Desc =>
      'Írja be azokat a bekezdéseket, amelyeket az olvasó látni fog a csomóponton belül.';

  @override
  String get howToWriteStep3Title => 'Döntési opciók hozzáadása';

  @override
  String get howToWriteStep3Desc =>
      'Adjon hozzá gombokat, például „Menj balra”, „Menj jobbra” az olvasó számára.';

  @override
  String get howToWriteStep4Title => 'Csomópontok összekapcsolása';

  @override
  String get howToWriteStep4Desc =>
      'Válassza ki, hogy az egyes döntések melyik csomóponthoz vezetnek.';

  @override
  String get howToWriteStep5Title => 'Állítsa be a végpontokat';

  @override
  String get howToWriteStep5Desc =>
      'Jelölje meg azokat a csomópontokat, ahol a történet véget ér, „Végpontként”.';

  @override
  String get gotItClose => 'Értem, közel';

  @override
  String get totalNodes => 'Összes csomópont';

  @override
  String get endPoints => 'Végpontok';

  @override
  String get noChoiceNodes => 'Nincs választási lehetőség';

  @override
  String get unlinkedOptions => 'Leválasztva';

  @override
  String get fullyLinked => 'Teljesen linkelve';

  @override
  String get missingLink => 'Hiányzó Link';

  @override
  String get noOptions => 'Nincs opció';

  @override
  String get endNode => 'Végcsomópont';

  @override
  String get unlinked => 'Leválasztva';

  @override
  String get notSet => 'Nincs beállítva';

  @override
  String nodeOptions(int count) {
    return 'Opciók: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Biztosan törli ezt a csomópontot és a hozzá kapcsolódó opciókat?';

  @override
  String get treeStartNode => 'Csomópont indítása';

  @override
  String get treeNormalNode => 'Rendszeres csomópont';

  @override
  String get treeEndNode => 'Végcsomópont';

  @override
  String get treeWarning => 'Hiányzik/Hiba';

  @override
  String routeTo(String target) {
    return 'Cél: $target';
  }

  @override
  String get nodeEditor => 'Csomópontszerkesztő';

  @override
  String get addNode => 'Új csomópont hozzáadása';

  @override
  String get editNode => 'Csomópont szerkesztése';

  @override
  String get nodeTitle => 'Csomópont címe';

  @override
  String get nodeContent => 'A történet tartalma';

  @override
  String get nodeTitleHint => 'Pl.: A sötét erdő';

  @override
  String get nodeContentHint =>
      'Mi történik a történetnek ebben a részében? Írd le a jelenetet...';

  @override
  String get nodeIsEnd => 'Ez egy VÉGpont?';

  @override
  String get nodeIsEndDesc =>
      'Ha kiválasztja, nem adunk lehetőséget, és a történet itt ér véget.';

  @override
  String get options => 'Opciók';

  @override
  String get addOption => 'Opció hozzáadása';

  @override
  String get optionTextHint => 'Pl.: Menj mélyebbre az erdőbe';

  @override
  String get targetNodeNotSet => 'A célcsomópont nincs beállítva';

  @override
  String targetNodeSet(String target) {
    return 'Cél: $target';
  }

  @override
  String get selectTargetNode => 'Válassza ki a Célcsomópontot';

  @override
  String get nodeStartStart => 'Kezdje újra';

  @override
  String nodeTransitions(int count) {
    return '$count lépés';
  }

  @override
  String get decisionRequired => 'Döntés szükséges:';

  @override
  String get noOptionForReader =>
      'Itt nincs hozzáadva az olvasó számára opciók.';

  @override
  String get optionNotLinked =>
      'Ez az opció még nem kapcsolódik egyetlen csomóponthoz sem!';

  @override
  String get storyEnd => 'A VÉGE';

  @override
  String storyEndSteps(int count) {
    return '$count lépéssel elérted ezt a végpontot!';
  }

  @override
  String get storyEndChoices => 'A döntéseid vezettek ehhez a véghez.';

  @override
  String get playAgainDiff => 'Játssz újra különböző választási lehetőségekkel';

  @override
  String get badgeInteractive => 'INTERAKTÍV';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'HANGOSKÖNYV';

  @override
  String get likeLoginRequired => 'A kedveléshez be kell jelentkezned.';

  @override
  String get giftLoginRequired => 'Az ajándék küldéséhez be kell jelentkeznie.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Érmék elküldve a szerzőnek! Köszönöm 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Nem sikerült elküldeni az ajándékot: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Hiba történt: $error';
  }

  @override
  String get targetNodeNotFound => 'A célcsomópont nem található.';

  @override
  String get noDataFound => 'Nem található adat.';

  @override
  String get goBack => 'Menj vissza';

  @override
  String welcomeUser(String name) {
    return 'Üdvözöljük, $name';
  }

  @override
  String get writeJourneyReady => 'Mit tehetsz ma szerzői utadon?';

  @override
  String get coAuthors => 'Társszerzők';

  @override
  String get addCoAuthor => 'Hozzáadás';

  @override
  String get noCoAuthorsYet => 'Még nincsenek társszerzők.';

  @override
  String get searchUserHint => 'Keresés felhasználónévvel...';

  @override
  String get coAuthorInviteTitle => 'Társszerzői meghívó';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName felvett téged társszerzőként a \'$senderName\' történethez!';
  }

  @override
  String get unnamedStory => 'Névtelen történet';

  @override
  String get anonymousWriter => 'Egy író';

  @override
  String currentlyEditing(String name) {
    return 'Jelenleg szerkesztés alatt: $name';
  }

  @override
  String get unnamedCoAuthor => 'Társszerző';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Javasoljuk, hogy legalább 3 fejezetet hagyjon szabadon a Codex Originals számára. Ha az olvasók élvezik az első fejezeteket, meg akarják vásárolni a történet többi részét is.';

  @override
  String get swipeUpForNextCody =>
      'Csúsztassa felfelé az ujját a következő Cody-hoz';

  @override
  String get featuresSection => 'JELLEMZŐK';

  @override
  String get codexWrapped => 'Kódex becsomagolva';

  @override
  String get codexWrappedDesc => 'Az Ön éves olvasási összefoglalója';

  @override
  String get readingChallenges => 'Olvasási kihívások';

  @override
  String get readingChallengesDesc => 'Állítsa be olvasási céljait';

  @override
  String get writingStreak => 'Íráscsík';

  @override
  String get writingStreakDesc => 'Kövesse nyomon napi írási szokásait';

  @override
  String get bookClubs => 'Könyvklubok';

  @override
  String get bookClubsDesc => 'Olvassátok és beszéljétek meg együtt';

  @override
  String get writingMarathon => 'Írómaraton';

  @override
  String get writingMarathonDesc => 'NaNoWriMo-stílusú események';

  @override
  String get wrappedLoading => 'Összefoglalva az évedet...';

  @override
  String get wrappedNoData => 'Még nincs elég adat';

  @override
  String get wrappedNoDataDesc =>
      'Olvasson és írjon, hogy feloldja a Codex Wrapped zárolását!';

  @override
  String get wrappedSwipe => 'Csúsztassa az ujját';

  @override
  String wrappedYourYear(int year) {
    return '$year az Ön éve volt!';
  }

  @override
  String get wrappedStoriesRead => 'olvasott történetek';

  @override
  String get wrappedTopGenre => 'Legjobb műfaj';

  @override
  String get wrappedTopGenreDesc => 'A műfaj, amely elrabolta a szívedet';

  @override
  String get wrappedReadingTime => 'Teljes olvasási idő';

  @override
  String get wrappedReadingTimeDesc => 'történetekbe merüléssel töltött órákat';

  @override
  String get wrappedWordsRead => 'Word Maraton';

  @override
  String get wrappedWordsReadDesc => 'olvasott szavak';

  @override
  String get wrappedWriterSoul => 'Írói lélek';

  @override
  String get wrappedWriterSoulDesc => 'írt szavak';

  @override
  String wrappedPercentile(int percentile) {
    return 'A legjobb $percentile%-ban vagy!';
  }

  @override
  String get wrappedPercentileDesc => 'A Codex olvasói között';

  @override
  String get wrappedLongestStreak => 'Leghosszabb sorozat';

  @override
  String get wrappedLongestStreakDesc =>
      'egymást követő írási napok – fantasztikus!';

  @override
  String get quizTitle => 'Melyik karakter vagy?';

  @override
  String get quizDesc => 'Töltsd ki a személyiségi kvízt!';

  @override
  String get quizYouAre => 'Te vagy...';

  @override
  String quizShareText(String name) {
    return 'Megvan a $name! Melyik karakter vagy? #Kódex';
  }

  @override
  String get quizChatBtn => 'Chat';

  @override
  String get quoteStudioTitle => 'Idézetkártya';

  @override
  String get quoteStudioShareBtn => 'Megosztás';

  @override
  String get quoteCardTitle => 'Idézetkártya';

  @override
  String get quoteShare => 'Megosztás';

  @override
  String get challengesTitle => 'Olvasási kihívások';

  @override
  String get challengesEmpty => 'Még nincsenek kitűzött célok';

  @override
  String get challengesEmptyDesc =>
      'Tűzz ki olvasási célokat, hogy fokozd a motivációd!';

  @override
  String get challengesAddGoal => 'Cél hozzáadása lehetőségre';

  @override
  String get challengesPickGoal => 'Válasszon egy célt';

  @override
  String get challengesSetTarget => 'Állítsa be a célt';

  @override
  String challengesGoalSet(int target) {
    return 'Beállított cél: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Olvasási cél';
  }

  @override
  String get challengeGenreExplorer => 'Műfaj felfedező';

  @override
  String get challengeNewAuthors => 'Új szerző felfedezése';

  @override
  String get challengeReadingMarathon => 'Olvasómaraton';

  @override
  String get challengeChapterHunter => 'Fejezet Vadász';

  @override
  String get streakTitle => 'Íráscsík';

  @override
  String get streakDaysInRow => 'napok egymás után';

  @override
  String streakLongest(int days) {
    return 'Leghosszabb: $days nap';
  }

  @override
  String get streakCalendar => 'Naptár írása';

  @override
  String get streakDailyGoal => 'Napi cél';

  @override
  String get streakRecordStreak => 'Record Streak';

  @override
  String get streakFreezing => 'A csík lefagy!';

  @override
  String get streakFreezingDesc =>
      'Ma még nem írtál. Mentsd meg a sorozatodat 10 érméért!';

  @override
  String get streakRescue => 'Mentés';

  @override
  String get streakRescued => 'Streak megmentve! 🔥';

  @override
  String get streakNotEnoughCoins => 'Nincs elég érme';

  @override
  String get streakLessLabel => 'Kevesebbet';

  @override
  String get streakMoreLabel => 'Többet';

  @override
  String get streakWords => 'Szavak';

  @override
  String get bookClubTitle => 'Könyvklubok';

  @override
  String get bookClubDiscover => 'Fedezze fel';

  @override
  String get bookClubMine => 'Saját klubok';

  @override
  String get bookClubCreate => 'Klub létrehozása';

  @override
  String get bookClubJoin => 'Csatlakozz';

  @override
  String get bookClubJoined => 'Csatlakozott a klubhoz! 🎉';

  @override
  String get bookClubCreated => 'Klub létrejött! 🎉';

  @override
  String get bookClubNoClubs => 'Még nincsenek klubok. Hozd létre az elsőt!';

  @override
  String get bookClubNoJoined => 'Még nem csatlakoztál egyetlen klubhoz sem';

  @override
  String get bookClubName => 'Klub neve';

  @override
  String get bookClubDescription => 'Leírás';

  @override
  String get bookClubStoryId => 'Történetazonosító (nem kötelező)';

  @override
  String bookClubMembers(int count) {
    return '$count tagok';
  }

  @override
  String get liveReadingTitle => 'Élő olvasás';

  @override
  String get liveLabel => 'ÉLŐ';

  @override
  String get liveListeners => 'hallgatók';

  @override
  String get liveYouAreReading => 'Ön olvas';

  @override
  String get liveYouAreListening => 'Hallgatás';

  @override
  String get liveReading => 'Ön olvas';

  @override
  String get liveListening => 'Hallgatás';

  @override
  String get liveWriteMsg => 'Írj üzenetet...';

  @override
  String get liveChatHint => 'Írjon be egy üzenetet...';

  @override
  String get liveSessionEnded => 'Az ülés véget ért';

  @override
  String get betaReaderTitle => 'Válassza a Béta olvasókat';

  @override
  String get betaReaderInfo =>
      'A kiválasztott olvasók elolvashatják és kommentálhatják a fejezetet a megjelenés előtt. Legfeljebb 5 személyt választhat ki.';

  @override
  String betaReaderSend(int count) {
    return 'Küldés ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Elküldve $count béta olvasóknak! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Nem találhatók követők';

  @override
  String get betaInviteTitle => '📝 Béta olvasási meghívó';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Meghívást kapott, hogy olvassa el a \"$storyTitle\" — $storyTitle című részt a közzététel előtt!';
  }

  @override
  String get marathonTitle => 'Írómaraton';

  @override
  String get marathonStyle => 'NaNoWriMo stílus';

  @override
  String get marathonActiveEvents => 'Aktív események';

  @override
  String get marathonLeaderboard => '🏆 ranglista';

  @override
  String get marathonNoEvents => 'Jelenleg nincsenek aktív események';

  @override
  String get marathonComingSoon => 'Novemberben indul a nagy maraton!';

  @override
  String get marathonJoin => 'Csatlakozz';

  @override
  String marathonTargetWords(int target) {
    return 'Cél: $target szó';
  }

  @override
  String get marathonJoined => 'Csatlakoztál a maratonhoz! ✍️';

  @override
  String get marathonWords => 'szavakat';

  @override
  String marathonTarget(int count) {
    return 'Cél: $count szó';
  }

  @override
  String marathonWordCount(int count) {
    return '$count szó';
  }

  @override
  String get giftChapterTitle => '🎁 Epizód ajándék!';

  @override
  String get giftChapterPrice => '5 érméért';

  @override
  String get giftSearchUser => 'Felhasználó keresése...';

  @override
  String get giftSendBtn => 'Küldd 🎁';

  @override
  String get giftNotEnoughCoins => 'Nincs elég érme';

  @override
  String get giftAlreadyOwned =>
      'Ez a felhasználó már birtokolja ezt a fejezetet';

  @override
  String get giftNotifTitle => '🎁 Fejezet ajándék!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender megajándékozta a \"$sender\" fejezetet!';
  }

  @override
  String get audioComments => 'Hangos megjegyzések';

  @override
  String get audioCommentsRecord => 'Felvétel';

  @override
  String get audioCommentsStop => 'Állj';

  @override
  String get audioCommentsEmpty =>
      'Még nincsenek hangos megjegyzések. Legyen Ön az első! 🎙️';

  @override
  String get audioCommentAdded => 'Hangos megjegyzés hozzáadva!';

  @override
  String get spoilerLabel => '⚠️ Spoiler – Koppintson a felfedéshez';

  @override
  String purchaseBuyAll(int price) {
    return 'Összes vásárlása ($price érme)';
  }

  @override
  String get purchaseBuyAllDesc => 'Nyissa fel az összes fejezetet egyszerre';

  @override
  String get purchaseBuyAllTitle => 'Vásárolja meg az összes fejezetet';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Feloldja az összes fejezetet $price érméért? (20% kedvezmény!)';
  }

  @override
  String get purchaseBuyBtn => 'VÁSÁRLÁS';

  @override
  String get purchaseSuccess => 'Minden fejezet feloldva! 🎉';

  @override
  String get pdfExportTitle => 'Letöltés PDF formátumban';

  @override
  String get pdfExportDesc => 'Olvassa el a történetet offline módban';

  @override
  String get pdfGenerating => 'PDF generálása...';

  @override
  String get pdfGenerateError => 'Nem sikerült PDF-et létrehozni';

  @override
  String get voiceMappingTitle => 'Hangtérképezés';

  @override
  String get voiceMappingSave => 'Mentés';

  @override
  String get voiceMappingInfo =>
      'Válasszon más hangot minden karakterhez. A TTS olvasása során a párbeszédek a feltérképezett hanggal kerülnek felolvasásra.';

  @override
  String get voiceMappingSaved => 'A hangleképezések mentve! 🎙️';

  @override
  String get voiceMappingNarrator => 'Narrátor';

  @override
  String get fanficLabel => 'Fan Fiction';

  @override
  String get fanficOriginalStory => 'Eredeti történet';

  @override
  String get fanficBadge => 'FAN FIKCIÓ';

  @override
  String get fanficCreateLabel => 'Ez egy rajongói fikció?';

  @override
  String get fanficSelectOriginal => 'Válassza ki az eredeti történetet';

  @override
  String get storyViews => 'Nézetek';

  @override
  String get storyLikes => 'Tetszik';

  @override
  String get storyStatus => 'Állapot';

  @override
  String get storyCompleted => 'Befejezve';

  @override
  String get storyOngoing => 'Folyamatban';

  @override
  String get storyCopyright => 'Szerzői jog';

  @override
  String get storyAllRightsReserved => 'Minden jog fenntartva';

  @override
  String get storyTargetAudience => 'Célközönség';

  @override
  String get storyGeneral => 'tábornok';

  @override
  String storyChapter(int num) {
    return 'fejezet $num';
  }

  @override
  String get settingsLibrary => 'Könyvtár';

  @override
  String get editorPicksManagement => 'Szerkesztői ajánlatok kezelése';

  @override
  String get editorPicksAddList => 'Lista hozzáadása';

  @override
  String get editorPicksCreateNew => 'Új létrehozása';

  @override
  String get editorPicksShowOnHome => 'Megjelenítés a kezdőlapon';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Ha ez a funkció ki van kapcsolva, a kiválasztás nem jelenik meg a kezdőlapon.';

  @override
  String get editorPicksNoneYet => 'A szerkesztő még nem választott';

  @override
  String get editorPicksGetStarted =>
      'Kezdje el a \"Lista hozzáadása\" vagy az \"Új létrehozása\" funkciót';

  @override
  String get editorPicksUntitled => 'Cím nélkül';

  @override
  String get editorPicksUnknown => 'Ismeretlen';

  @override
  String editorPicksStoryCount(int count) {
    return '$count történetek';
  }

  @override
  String get editorPicksDeactivate => 'Deaktiválás';

  @override
  String get editorPicksActivate => 'Aktiválja';

  @override
  String get editorPicksChangePriority => 'Prioritás módosítása';

  @override
  String get editorPicksEdit => 'Szerkesztés';

  @override
  String get editorPicksDeleteLabel => 'Törölje';

  @override
  String get editorPicksPriorityHint => 'Prioritás (magasabb = felső)';

  @override
  String get editorPicksCancel => 'MÉGSEM';

  @override
  String get editorPicksSave => 'MENTÉS';

  @override
  String get editorPicksDeleteTitle => 'Kiválasztás törlése';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" törlődik. Biztos vagy benne?';
  }

  @override
  String get editorPicksDeleteButton => 'TÖRLÉS';

  @override
  String get editorPicksImportPublicLists => 'Nyilvános listák importálása';

  @override
  String get editorPicksNoPublicLists =>
      'Nem található nyilvános olvasási lista';

  @override
  String get editorPicksUnnamed => 'Névtelen';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator történetek';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" hozzáadva a szerkesztő választásához!';
  }

  @override
  String get editorPicksDefaultCurator => 'Kódexszerkesztők';

  @override
  String get editorPicksNewPickTitle => 'Új szerkesztő választása';

  @override
  String get editorPicksTitleLabel => 'Cím';

  @override
  String get editorPicksTitleHint => 'Esős napokra...';

  @override
  String get editorPicksCuratorLabel => 'Szerkesztő neve';

  @override
  String get editorPicksCoverUrlLabel => 'Borító URL (nem kötelező)';

  @override
  String get editorPicksTagsLabel => 'Címkék (vesszővel elválasztva)';

  @override
  String get editorPicksTagsHint => 'romantikus, kalandos';

  @override
  String get editorPicksCreateButton => 'LÉTREHOZÁS';

  @override
  String get editorPicksCreatedSuccess => 'Új választás létrehozva!';

  @override
  String get editorPicksEditTitle => 'Kiválasztás szerkesztése';

  @override
  String get editorPicksCoverUrlShort => 'Borító URL';

  @override
  String get editorPicksTagsShortLabel => 'Címkék (vessző)';

  @override
  String get editorPicksUpdateButton => 'FRISSÍTÉS';

  @override
  String get editorPicksSectionTitle => 'A szerkesztő választása';

  @override
  String get storyDnaTitle => 'Az Ön történetének DNS-e';

  @override
  String get storyDnaSubtitle => 'Az olvasási szokásaid';

  @override
  String get writerStories => 'Történetek';

  @override
  String get writerReads => 'Olvas';

  @override
  String get writerFollowers => 'Követői';

  @override
  String get searchInStories => 'Keress a történetekben...';

  @override
  String get collaboratorsTab => 'Együttműködők';

  @override
  String get quickActions => 'Gyors műveletek';

  @override
  String get previewAction => 'Előnézet';

  @override
  String get finishAction => 'Befejezés';

  @override
  String get continueAction => 'Folytatás';

  @override
  String get mapTab => 'Térkép';

  @override
  String get relationsTab => 'Kapcsolatok';

  @override
  String get detailedAnalysis => 'Részletes elemzés';

  @override
  String get analyticsSubtitle =>
      'Fedezze fel történetének teljesítményét és közönségét.';

  @override
  String get editMetadata => 'Metaadatok szerkesztése';

  @override
  String get markAsCompleted => 'Megjelölés befejezettként';

  @override
  String get markAsOngoing => 'Megjelölés folyamatban lévőként';

  @override
  String get dangerZone => 'Veszélyzóna';

  @override
  String get deleteStoryPermanently => 'Történet végleges törlése';

  @override
  String get globalRanking => 'GLOBÁLIS RANCSOK';

  @override
  String get newAudioChapterTitle => 'Új audio fejezet';

  @override
  String get untitledStory => 'Névtelen';

  @override
  String get anAuthor => 'Egy Szerző';

  @override
  String get tapToContinue => 'Koppintson a folytatáshoz';

  @override
  String get deleteDraft => 'Piszkozat törlése';

  @override
  String get deleteDraftConfirm =>
      'Biztos benne, hogy véglegesen törli ezt a piszkozatot?';

  @override
  String get deleteAction => 'Törölje';

  @override
  String get analysisTab => 'Elemzés';

  @override
  String get notEnoughChaptersForAnalysis =>
      'Nincs elég fejezet az elemzéshez.';

  @override
  String get engagementScore => 'Elköteleződési pontszám';

  @override
  String get readingConsistency => 'Olvasás következetessége';

  @override
  String get chapterTransitionRate => 'Fejezet átállási aránya (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Előfizetés kezelése';

  @override
  String get mySubscribers => 'Előfizetőim';

  @override
  String get mySubscribersDesc => 'Tekintse meg előfizetőit';

  @override
  String get appearance => 'Megjelenés';

  @override
  String get mySubscriptionsTitle => 'Előfizetéseim';

  @override
  String get webVersionBeta => 'WEBVERZIÓ (BÉTA)';

  @override
  String get webServer => 'Webszerver';

  @override
  String webServerRunning(String url) {
    return 'Futás: $url';
  }

  @override
  String get webServerDesc => 'Írja meg történeteit az asztali böngészőből';

  @override
  String get addressCopied => 'A cím a vágólapra másolva!';

  @override
  String get webVersionTitle => 'Codex webes verziója';

  @override
  String get betaLabel => 'BÉTA';

  @override
  String get webVersionDesc =>
      'A Codex webes verziója jelenleg béta állapotban van, és aktív fejlesztés alatt áll. Ez a funkció kizárólag az alkalmazást használó szerzők számára érhető el.';

  @override
  String get whyWebVersion => 'Miért a webes verzió?';

  @override
  String get webFeature1 =>
      'Write comfortably on a large screen — use your desktop\'s wide screen and full keyboard to write your stories much more efficiently.';

  @override
  String get webFeature2 =>
      'Instant synchronization — everything you write on your phone or web instantly appears on the other platform.';

  @override
  String get webFeature3 =>
      'Professzionális írási tapasztalat – emelje magasabb szintre szerzői tapasztalatait egy szélesebb szerkesztővel, fejlett eszköztárral és asztali számítógépre szabott felülettel.';

  @override
  String get connectionInfo => 'Csatlakozási információ';

  @override
  String get connectionDesc =>
      'Open the address above in your computer\'s browser. Your phone and computer must be on the same Wi-Fi network.';

  @override
  String get betaWarning =>
      'Some features may be limited during beta, or unexpected errors may occur. It supports 13 different languages but there may be missing translations. Your feedback is very valuable to us.';

  @override
  String get okButton => 'OK';

  @override
  String get themeTitle => 'téma';

  @override
  String get themeLight => 'Fény';

  @override
  String get themeDark => 'Sötét';

  @override
  String get themeSystem => 'Rendszer';

  @override
  String get chooseTheme => 'Válassz témát';

  @override
  String get followDeviceSetting => 'Kövesse az eszköz beállítását';

  @override
  String get brightTheme => 'Világos téma';

  @override
  String get darkThemeDesc => 'Sötét téma';

  @override
  String get wrappedTotalReadTime => 'Teljes olvasási idő';

  @override
  String get wrappedReadHoursDesc => 'órákat merültek el történetekben';

  @override
  String get wrappedWordMarathon => 'Word Maraton';

  @override
  String get wrappedAuthorSoul => 'Szerző Soul';

  @override
  String get wrappedWordsWrittenDesc => 'írt szavak';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Felső $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'A Codex olvasói között';

  @override
  String wrappedStreakDays(int days) {
    return '$days nap';
  }

  @override
  String get wrappedStreakDesc => 'wrote consecutively — amazing!';

  @override
  String get wrappedKeepExploring => 'Folytassa a felfedezést!';

  @override
  String get challengeYearlyBooksDesc =>
      'How many stories will you read this year?';

  @override
  String get challengeMonthlyGenres => 'Műfaj felfedező';

  @override
  String get challengeMonthlyGenresDesc =>
      'Read stories in different genres this month';

  @override
  String get challengeNewAuthorsDesc => 'Discover new authors this year';

  @override
  String get challengeReadingHours => 'Olvasómaraton';

  @override
  String get challengeReadingHoursDesc =>
      'How many hours will you read this year?';

  @override
  String get challengeChaptersRead => 'Fejezet Vadász';

  @override
  String get challengeChaptersReadDesc =>
      'How many chapters will you finish this year?';

  @override
  String get challengeTypeTitle1 => 'Éves olvasási cél';

  @override
  String get challengeTypeTitle2 => 'Műfaj felfedező';

  @override
  String get challengeTypeTitle3 => 'Új szerző felfedezése';

  @override
  String get challengeTypeTitle4 => 'Olvasómaraton';

  @override
  String get challengeTypeTitle5 => 'Fejezet Vadász';

  @override
  String get challengeTypeDesc1 => 'történeteket olvasni';

  @override
  String get challengeTypeDesc2 => 'discover different genres';

  @override
  String get challengeTypeDesc3 => 'új szerzők felfedezése';

  @override
  String get challengeTypeDesc4 => 'órákat olvasni';

  @override
  String get challengeTypeDesc5 => 'fejezetek befejezése';

  @override
  String get bookClubNotStarted => 'Még nem kezdődött el';

  @override
  String get bookClubDefaultName => 'Könyvklub';

  @override
  String get bookClubWeek1 => '1. hét';

  @override
  String get challengeDefault => 'kihívás';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Gépelés...';

  @override
  String get startChatConversation =>
      'A beszélgetés elindításához küldje el az első üzenetet.';

  @override
  String get chatBubblePost => 'Hozzászólás';

  @override
  String get chatBubblePostNotFound => 'Post not found';

  @override
  String get chatBubbleAnonymous => 'Névtelen';

  @override
  String get chatBubbleStory => 'Történet';

  @override
  String get chatBubbleRead => 'Olvassa el';

  @override
  String get errorLoadingContent => 'Hiba a tartalom betöltésekor.';

  @override
  String get newLikeTitle => 'Új Like!';

  @override
  String chapterWithNumber(int number) {
    return 'fejezet $number';
  }

  @override
  String get nextChapter => 'KÖVETKEZŐ FEJEZET';

  @override
  String get prevChapter => 'PREVIOUS CHAPTER';

  @override
  String get shareSelectedText => 'Share selected text';

  @override
  String get selectTextFirst => 'Először válassza ki a szöveget';

  @override
  String get shareAsDiscussionDescription => 'Share as a post in discussions';

  @override
  String get shareStoryToFriendDescription =>
      'Küldd el a történetet üzenetként';

  @override
  String get selectTextToShare => 'Válassza ki a megosztani kívánt szöveget';

  @override
  String get autoArrange => 'Automatikus elrendezés';

  @override
  String get factionPowerInfluence => 'Erő- és befolyásértékek';

  @override
  String get factionPower => 'Erő';

  @override
  String get factionInfluence => 'Befolyásolás';

  @override
  String get factionLeader => 'Faction Leader';

  @override
  String get factionLeaderRole => 'Vezető';

  @override
  String get factionNoLeaderSelected => 'Nincs kiválasztva vezető';

  @override
  String get factionNoLeader => 'No Leader';

  @override
  String get factionNoMembers => 'Ebben a frakcióban még nincsenek tagok.';

  @override
  String factionPowerPercent(String value) {
    return 'Frakció teljesítmény: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Befolyás: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Vezető: $name';
  }

  @override
  String get factionPowerLabel => 'Erő';

  @override
  String get factionInfluenceLabel => 'Befolyásolás';

  @override
  String get timelineDateLabel => 'Dátum / Idő';

  @override
  String get mapLoadError =>
      'A térképet nem sikerült betölteni (CORS / hálózat)';

  @override
  String get mapCartographyPanel => 'KARTOGRÁFIAI PANEL';

  @override
  String get mapAllLocations => 'Minden hely';

  @override
  String get mapNoLocationsFound => 'Nem találhatók helyek.';

  @override
  String get mapPinLocationType => 'Hely típusa';

  @override
  String get mapPinDefault => 'Standard pont';

  @override
  String get mapPinCastle => 'Kastély / Erőd';

  @override
  String get mapPinCity => 'Város / Település';

  @override
  String get mapPinForest => 'Erdő / Régió';

  @override
  String get mapPinDungeon => 'Dungeon / Pince';

  @override
  String get mapPinTemple => 'Templom / Szent Terület';

  @override
  String get relationTreeView => 'Családfa';

  @override
  String get relationNetworkView => 'Kapcsolati Hálózat';

  @override
  String generationLevel(int level) {
    return '$level generáció';
  }

  @override
  String get spouse => 'Házastárs';

  @override
  String get siblings => 'Testvérek';

  @override
  String get descendants => 'Leszármazottak';

  @override
  String get ancestors => 'Ősök';

  @override
  String get familyTreeTab => 'Családfa';

  @override
  String get moreFamilyTrees => 'Többet';

  @override
  String get createFamilyTree => 'Hozzon létre családfát';

  @override
  String get familyTreeName => 'Családnév';

  @override
  String get familyTreeNameHint => 'pl. Crawley család';

  @override
  String get addFamilyMember => 'Tag hozzáadása lehetőségre';

  @override
  String get editFamilyMember => 'Tag szerkesztése';

  @override
  String get memberName => 'Név';

  @override
  String get memberNameHint => 'Írja be a személy nevét';

  @override
  String get relatedTo => 'Kapcsolódó';

  @override
  String get relationLabelTitle => 'Kapcsolat';

  @override
  String get relationLabelHint => 'pl. Fiú, lánya, házastársa, unokája...';

  @override
  String get familyFounder => 'Családalapító';

  @override
  String get noFamilyTreesYet => 'Még nem hoztak létre családfát.';

  @override
  String get noMembersYet =>
      'Ebben a fában még nincsenek tagok.\nKezdje az alapító hozzáadásával.';

  @override
  String get deleteFamilyTree => 'Családfa törlése';

  @override
  String get deleteMember => 'Tag törlése';

  @override
  String get familyTreeDeleteConfirm =>
      'Biztosan törli ezt a családfát és annak összes tagját?';

  @override
  String get memberDeleteConfirm => 'Biztosan törli ezt a tagot?';

  @override
  String get familyTreeCreated => 'Családfa létrehozva.';

  @override
  String get selectNone => 'Nincs (gyökér ős)';

  @override
  String get founderLabel => 'Alapító';

  @override
  String get swipeUpDiscover => 'Csúsztassa felfelé a felfedezéshez';

  @override
  String get postSaved => 'A bejegyzés mentve!';

  @override
  String get postUnsaved => 'A bejegyzés eltávolítva a mentésből.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Napi csúsztatás balra: $count';
  }

  @override
  String get matchEveryone => 'Mindenki';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Közös érdeklődési kör: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Megosztott szépirodalmi íz ✍️';

  @override
  String get authorCompatibility => 'Szerző kompatibilitás ✨';

  @override
  String get itsAMatch => 'EZ MÉRKŐZÉS! 🎉';

  @override
  String get icebreakerPrompt =>
      'Jégtörő: Kérdezd meg őket:\n– Mi inspirál a legjobban írás közben? ✍️';

  @override
  String get addBook => 'Könyv hozzáadása elemre';

  @override
  String get matchProfilePreviewReason => 'Profil előnézet ✨';

  @override
  String get profileDefaultName => 'Név';

  @override
  String get genrePsychology => 'Pszichológia';

  @override
  String get genrePersonalGrowth => 'Személyes növekedés';

  @override
  String get focusModeTitle => 'Fókusz mód (Pomodoro)';

  @override
  String get focusModeTooltip => 'Fókusz mód (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Állítsa be az olvasási időt, és koncentráljon. Ha lejár az idő, 25 XP-t kapsz!';

  @override
  String get focusModeComplete =>
      'Sikeresen befejezte a Fókusz módot! 25 XP-t kaptál.';

  @override
  String get focusModeCongrats => 'Gratulálunk!';

  @override
  String get focusModeClose => 'Bezárás';

  @override
  String get focusModePause => 'Szünet';

  @override
  String get focusModeResume => 'Folytatás';

  @override
  String get focusModeStop => 'Állj';

  @override
  String get focusModeTestLabel => '10 mp (teszt mód)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Min';
  }

  @override
  String get messagesTab => 'Üzenetek';

  @override
  String get newDiscussion => 'ÚJ VITA';

  @override
  String get filters => 'SZŰRŐK';

  @override
  String get allPosts => 'Minden bejegyzés';

  @override
  String get popularTopics => 'Népszerű témák';

  @override
  String get myPosts => 'Saját bejegyzéseim';

  @override
  String get communityFeed => 'Közösségi hírcsatorna';

  @override
  String get searchDiscussionsHint => 'Keresés a beszélgetésekben...';

  @override
  String get popupAnnouncements => 'Felbukkanó közlemények';

  @override
  String get popupAnnouncementsDesc =>
      'Kezelheti a felhasználók számára az alkalmazás és az internetes indításakor megjelenő egyéni bejelentéseket.';

  @override
  String get newPopupAnnouncement => 'Új előugró bejelentés';

  @override
  String get editPopupAnnouncement => 'Közlemény szerkesztése';

  @override
  String get popupTitle => 'Közlemény címe';

  @override
  String get popupMessage => 'Bejelentés Üzenet';

  @override
  String get popupImageUrl => 'Szalaghirdetés kép URL-je (opcionális)';

  @override
  String get popupButtonText => 'Gomb szövege';

  @override
  String get popupActionUrl => 'Művelet link (URL – opcionális)';

  @override
  String get popupActiveDays => 'Megjelenítés időtartama';

  @override
  String get popupPlatform => 'Célplatform';

  @override
  String get popupAllPlatforms => 'Minden platform';

  @override
  String get popupOnlyMobile => 'Csak mobil';

  @override
  String get popupOnlyWeb => 'Csak a web';

  @override
  String get popupPublishNow => 'Közzététel most';

  @override
  String get popupAutoTranslateAll => 'Fordítás minden nyelvre';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Sikeresen automatikusan lefordítva 13 nyelvre! Ellenőrizze az áttekintendő lapokat.';

  @override
  String get popupPreview => 'Előnézet';

  @override
  String get popupPreviewMode => 'Előnézeti mód (Rendszergazdai teszt)';

  @override
  String get popupStatistics => 'Statisztika';

  @override
  String get popupViews => 'Nézetek';

  @override
  String get popupClicks => 'Kattintások';

  @override
  String get popupCtr => 'Átkattintási arány (CTR)';

  @override
  String get popupRemainingDays => 'Hátralévő időtartam';

  @override
  String get popupUnlimited => 'Korlátlan / Határozatlan';

  @override
  String get popupResetStats => 'Statisztika visszaállítása';

  @override
  String get popupDeleteConfirm => 'Biztosan törli ezt a közleményt?';

  @override
  String get popupResetStatsConfirm =>
      'Biztos benne, hogy visszaállítja a statisztikai számlálókat?';

  @override
  String get popupNoAnnouncements =>
      'Még nincsenek felugró közlemények hozzáadva.';

  @override
  String get popupInspectNow => 'Vizsgálja meg most';

  @override
  String get subscriptionMobileOnlyNotice =>
      'A szerzőre való feliratkozáshoz és a prémium tartalmak eléréséhez használja a Codex mobilalkalmazást.';

  @override
  String get subscriptionRequiredNotice =>
      'Az előfizetési kérelem nincs jóváhagyva vagy aktív.';

  @override
  String get directMessages => 'Közvetlen üzenetek';

  @override
  String get selectChatToStart =>
      'A csevegés megkezdéséhez válasszon egy beszélgetést a listából.';

  @override
  String get searchChats => 'Keresés a csevegésekben vagy a felhasználókban...';

  @override
  String get typeYourMessage => 'Írjon be egy üzenetet...';

  @override
  String get onlineNow => 'Online';

  @override
  String get adminPortal => 'Codex Admin Portal';

  @override
  String get adminPortalSubtitle =>
      'Teljes rendszer-, tartalom- és felhasználókezelő központ';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Történet törlése';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Emoji virágértesítéseket küld a felhasználó eszközének nyelvének megfelelően.';

  @override
  String get profilBasariylaTamamlandi => 'A profil sikeresen befejeződött!';

  @override
  String get yetkisizErisim => '⛔ NÉLKÜLI HOZZÁFÉRÉS';

  @override
  String get yeniHikayeBaslat => 'Új történet indítása';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Nagy kép, amely a profilod tetején fog megjelenni. Javasolt: 1500x500 képpont';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Értesítés elküldve a számláló felhasználónak!';

  @override
  String get buHikayeYetiskinIcerik =>
      'Ez a történet felnőtteknek szóló tartalmat tartalmaz.';

  @override
  String get gider => 'KÖLTSÉG';

  @override
  String get dugumKaydedildi => 'A csomópont mentésre kerül.';

  @override
  String get str1Bolum => '1 epizód';

  @override
  String get yeniBolumYaz => 'Írj egy új fejezetet';

  @override
  String get hikayeYayinlansinMi => 'Kiadja a történetet?';

  @override
  String get kanalBulunamadi => 'A csatorna nem található.';

  @override
  String get str7Gun1Hafta => '7 nap (1 hét)';

  @override
  String get hataNexterror => 'Hiba: next.error';

  @override
  String get paraKazanmaSatinAlma => 'Pénzkeresés, vásárlás és felelősség';

  @override
  String get istatistiklerSifirlandi =>
      'A statisztikák visszaállításra kerültek.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Még nincsenek hozzászólások.\\nLegyél te az első, aki hozzászól!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Kihangosított intelligens görgetés';

  @override
  String get bolumBasligiYazin => 'Írjon szakaszcímet...';

  @override
  String get hikayeyiSil1 => 'TÖRTÉNET TÖRLÉSE';

  @override
  String get bosBolumEkle => 'Üres szakasz hozzáadása';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'A saját történetedhez nem küldhetsz ajándékot!';

  @override
  String get ortalamaOkumaSuresi => 'ÁTLAGOS OLVASÁSI IDŐ';

  @override
  String get kapakFotografiGuncellendi => 'A borítókép frissítve!';

  @override
  String get buHikayeIcinHediye =>
      'Az ajándékküldés funkció nem aktív ennél a történetnél.';

  @override
  String get henuzTartismaBulunmuyor => 'Még nincsenek megbeszélések.';

  @override
  String get girisYapmalisiniz => 'Be kell jelentkezned.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'A varázsló előkészítette a kalandot!';

  @override
  String get magazaUrunIdSku => 'Bolti termékazonosító (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'ÉRTESÍTÉS KÜLDÉSE MINDEN FELHASZNÁLÓNAK';

  @override
  String get bolumleriYonet => 'Szekciók kezelése';

  @override
  String get girisYapmanizGerekiyor => 'Be kell jelentkezned';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'A csomópontok hozzáadásakor az útiterv automatikusan létrejön.';

  @override
  String get islemYapiliyor => 'Tranzakció folyamatban...';

  @override
  String get ulkeDagilimi => '🌍 ORSZÁGOS FORGALMAZÁS';

  @override
  String get tarihformatdatedata => 'DÁTUM: _formatDate(data[';

  @override
  String get metinKopyalandi => 'Szöveg másolva';

  @override
  String get secenekI1Orn => 'Opció i + 1 (pl.: Mozgatás balra)';

  @override
  String get profilFotografi => 'Profil fotó';

  @override
  String get sonGuncellenen => 'Utoljára frissítve';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'A hangfájl feltöltése sikeres volt.';

  @override
  String get buyut => 'megnagyobbítani';

  @override
  String get hikayeBasariylaSilindi => 'A történetet sikeresen töröltük.';

  @override
  String get henuzKullaniciDilVerisi =>
      'Még nincsenek felhasználói nyelvi adatok.';

  @override
  String get codexYoneticiKonsolu => 'Codex felügyeleti konzol';

  @override
  String get str30Gun1Ay => '30 nap (1 hónap)';

  @override
  String get sesEsleme => 'Voice Matching';

  @override
  String get pleaseSelectAChannel => 'Kérjük, válasszon egy csatornaképet';

  @override
  String get coinMiktari => 'ÉRME ÖSSZEG';

  @override
  String get siralamayiGuncelle => 'Rangsor frissítése';

  @override
  String get str2026CodexTumHaklari => '© 2026 Codex. Minden jog fenntartva.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Szavazatát sikeresen regisztráltuk! A történet sorsát meghatározzák.';

  @override
  String get gelir => 'JÖVEDELEM';

  @override
  String get birMesajYazinGondermek =>
      'Írjon be egy üzenetet... (Enter az elküldéshez, Shift+Enter az új sorhoz)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Kezelje fiókja biztonságát és felhasználói beállításait.';

  @override
  String get profilFotografiGuncellendi => 'Profilfotó frissítve!';

  @override
  String get profiliGor => 'Lásd: Profil';

  @override
  String get gelismisOzellikler => 'SPECIÁLIS FUNKCIÓK';

  @override
  String get sekmeBulunamadi => 'A lap nem található';

  @override
  String get appleGirisHatasiE => 'Apple bejelentkezési hiba: e';

  @override
  String get profiliGoruntule => 'Profil megtekintése';

  @override
  String get detayIcinTikla => 'Kattintson a részletekért';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Kapcsolja be/ki az AI-funkciókat minden felhasználó számára.';

  @override
  String get str1BuradanBasla => '1. KEZDJE ITT';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Biztos benne, hogy ki szeretne jelentkezni a fiókjából?';

  @override
  String get ornekAlintiEkle => '🎲 Mintaárajánlat hozzáadása';

  @override
  String get str3Gun => '3 nap';

  @override
  String get hikayeDallanmaHaritasi => 'Történet elágazási térkép';

  @override
  String get enCokOkunan10 => 'A 10 legolvasottabb történet';

  @override
  String get yazarVeyaKullaniciAra => 'Szerző vagy felhasználó keresése...';

  @override
  String get buyuMaceraOkulVe =>
      'Varázslat, kaland, iskola és magával ragadó univerzumok';

  @override
  String get ornCodex32Buyuk => 'Pl.: Codex 3.2 jelentős frissítés!';

  @override
  String get yeniBolumOlusturVe => 'Új partíció létrehozása és csatlakoztatása';

  @override
  String get otomatikTaslakOlusturur =>
      'Automatikusan létrehozza a piszkozatokat';

  @override
  String get yorumunuzuYazin => 'Írd meg a véleményed...';

  @override
  String get lutfenBirHikayeSecin => 'Kérjük, válasszon egy történetet.';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'Közzététel fizetett történetként';

  @override
  String get degistir => 'Változás';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Értesítést küldtünk a felhasználók számbavételéhez a következő nyelveken: [selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi => 'Nem található lejátszható fájl';

  @override
  String get yoneticiPaneliniAc => 'Nyissa meg a Felügyeleti panelt';

  @override
  String get siralama => 'Elrendezés';

  @override
  String get henuzMesajinizYok => 'Még nincsenek üzenetei';

  @override
  String get str10801620Onerilir => '1080×1620 ajánlott';

  @override
  String get okumaHizi => 'Olvasási sebesség';

  @override
  String get lutfenEnAzBir =>
      'Kérjük, töltse ki a címet és a hirdetmény szövegét legalább egy nyelven.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Hivatkozási link (URL – minden nyelven közös)';

  @override
  String get str14Gun2Hafta => '14 nap (2 hét)';

  @override
  String get str10Bolum => '10 epizód';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'Még nincsenek nemi adatok.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Platformszabályok, használati feltételek és adatvédelmi szabályzatok.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Kör alakú avatar, amely megjelenik a történeteidben és megjegyzéseidben.';

  @override
  String get sehirDagilimi => '🏙️ VÁROSI FORGALMAZÁS';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Értesítést küld minden felhasználónak.';

  @override
  String get tumHayaletVerileriSiler =>
      'Törli az összes szellemadatot, és szinkronizálja a számlálókat valós adatokkal.';

  @override
  String get altin => 'Arany';

  @override
  String get enCokBegenilen => 'Leginkább tetszett';

  @override
  String get magazaUrunId => 'ÁRUHÁZ TERMÉKazonosító';

  @override
  String get enFazla2Secenek => 'Maximum 2 lehetőség';

  @override
  String get kisaBirAltNot =>
      'Hozzáadhat egy rövid lábjegyzetet vagy szövegkörnyezetet.';

  @override
  String get kapakResmiSec => 'Válassza a Borítókép lehetőséget';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'A felhasználók számára megjelenítendő közlemény szövege...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Biztosan törli ezt a részt? Ez a művelet nem vonható vissza.';

  @override
  String get nasilYapilir => 'Hogyan?';

  @override
  String get dileOzelBildirim => 'NYELV-SPECIFIKUS MEGJEGYZÉS';

  @override
  String get fotografYuklenemediE => 'Nem sikerült betölteni a fotót: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Új szakasz létrehozva és csatolva: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Még nem érkezett üzenet a csatornára.';

  @override
  String get ozelBirArkaPlan =>
      'Töltsön fel egyéni háttérképet, vagy szabja testre a színátmeneteket.';

  @override
  String get yeniDuyuru => 'ÚJ KÖZLEMÉNY';

  @override
  String get str90Gun3Ay => '90 nap (3 hónap)';

  @override
  String get duyuruSilindi => 'A hirdetményt törölték.';

  @override
  String get hataSnapshoterror => 'Hiba: snapshot.error';

  @override
  String get yorumGonderilemedi => 'A megjegyzést nem sikerült elküldeni.';

  @override
  String get duyuruyuSil => 'Közlemény törlése';

  @override
  String get buHikayeyeIlkYorumu =>
      'Legyen Ön az első, aki hozzászól ehhez a történethez!';

  @override
  String get ilkBolumuYaz => 'Írd meg az első fejezetet';

  @override
  String get gelismisDuzenleyici => 'Speciális szerkesztő';

  @override
  String get bildirimIcerigi => 'Értesítési tartalom';

  @override
  String get bolumBasligi => 'Szakasz címe...';

  @override
  String get buHikayeninTelifHaklari =>
      'Ennek a történetnek a szerzői jogai az enyémek.';

  @override
  String get coinMiktari1 => 'Érmék mennyisége';

  @override
  String get sesEslemeleriKaydedildi => 'Hangegyezések rögzítve!';

  @override
  String get str3YazarNotuAciklama =>
      '3. A szerző megjegyzése/leírása (opcionális)';

  @override
  String get kirpBaslangic => 'Trim Start';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Keressen pénzt műveivel, növelje szerzői státuszát és vegyen részt eseményeken.';

  @override
  String get enCokOkunan => 'Legolvasottabb';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Többnyelvű pop-up hirdetmény sikeresen megjelent!';

  @override
  String get sesliOkumaTts => 'Hangos olvasás (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (currencySym)';

  @override
  String get onizleTest => 'Előnézet (teszt)';

  @override
  String get ceviriHatasiE => 'Fordítási hiba: e';

  @override
  String get hataE => 'Hiba: e';

  @override
  String get sesDosyasiSecilirkenHata => 'Hiba a hangfájl kiválasztásakor: e';

  @override
  String get konumAlinamadiE => 'Nem sikerült lekérni a helyet: e';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'A javítások elmentik a sorozatadatokat.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Sikeresen kézbesítve minden felhasználó számára.';

  @override
  String get anaSayfayaDon => 'Vissza a kezdőlapra';

  @override
  String get yeniSohbetBaslat => 'Új csevegés indítása';

  @override
  String get satis => 'ÉRTÉKESÍTÉS';

  @override
  String get vazgec => 'Mégsem';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Írj egy ütős mondatot vagy idézetet, amely felkelti az olvasók figyelmét.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Frissítsen a hirdetésmentes élményért, az exkluzív epizódokért és sok másért.';

  @override
  String get koleksiyonAdi => 'Gyűjtemény neve...';

  @override
  String get yeniYorum => 'Új hozzászólás';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Története látható lesz az olvasók számára. Folytatja?';

  @override
  String get kucult => 'csökkenteni';

  @override
  String get sistemOnarildiResult => '✅ Rendszerjavítás: eredmény[';

  @override
  String get topluSistemMesaji => 'Tömeges rendszerüzenet';

  @override
  String get str365Gun1Yil => '365 nap (1 év)';

  @override
  String get burasiHenuzBaglanmadi => 'Ez a hely még nem kapcsolódik!';

  @override
  String get dileOzelTopluBildirim => 'Nyelvspecifikus tömeges értesítés';

  @override
  String get mesajIcerigi => 'Üzenet tartalma';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Epizódok, amelyeket mester szinkronszínészektől hallgathat meg';

  @override
  String get ayarlarYakindaEklenecek => 'A beállítások hamarosan hozzáadódnak';

  @override
  String get simdiYukselt => 'FRISSÍTS MOST';

  @override
  String get yorumBegenisi => 'Hozzászólás Tetszik';

  @override
  String get oynatmaHatasiE => 'Lejátszási hiba: e';

  @override
  String get gorselAfisUrlIstege =>
      'Kép / szalaghirdetés URL-je (opcionális – gyakori)';

  @override
  String get hemenBaslayalim => 'Kezdjük most!';

  @override
  String get gecersizGorselUrl => '⚠️ A kép URL-je érvénytelen';

  @override
  String get ileri => 'Előre';

  @override
  String get gumus => 'Ezüst';

  @override
  String get yazarlar => 'Szerzők';

  @override
  String get siteyeDon => 'Vissza a webhelyre';

  @override
  String get destekYaniti => 'Támogatási válasz';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'Oszd meg az idézeteket a felfedezési hírfolyamban';

  @override
  String get str1HikayeBaglantisiIstege => '1. Történet link (opcionális)';

  @override
  String get usernameStreakGunSeri =>
      '@felhasználónév • 🔥 sorozatnapi sorozat • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Havonta automatikusan megújul';

  @override
  String get ornIncele => 'Pl.: áttekintés';

  @override
  String get yetiskinIcerik18 => 'Felnőtt tartalom (18+)';

  @override
  String get yorumunuzGonderildi => 'Megjegyzését elküldtük!';

  @override
  String get baskaBirHikayedenIlham => 'Egy másik történet ihlette';

  @override
  String get baslikVeIcerikBos => 'A cím és a tartalom nem lehet üres!';

  @override
  String get lutfenOnceBirDilde =>
      'Kérjük, először írja be a címet és az üzenetet egy nyelven, majd fordítsa le automatikusan.';

  @override
  String get herkeseGonder => 'KÜLDJ MINDENKINEK';

  @override
  String get kapakFotografi => 'Borítókép';

  @override
  String get cikar => 'ÉRDEKLŐDÉS';

  @override
  String get henuzYasVerisiBulunmuyor => 'Koradat még nincs.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Cím (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'Kérjük, írjon be egy idézetet vagy kedvcsináló szöveget.';

  @override
  String get mesajiniz => 'Az üzeneted...';

  @override
  String get hataOlustuE => 'Hiba történt: e';

  @override
  String get bildirimlerGonderiliyor =>
      '🚀 Az értesítések küldése folyamatban van...';

  @override
  String get yalnizcaCodex => 'Csak Codex';

  @override
  String get toplulugunEnCokOkudugu =>
      'A történetek, amelyeket a közösség a legtöbbet olvas és beszél';

  @override
  String get ortakliktanCikar => 'Lépjen ki a partnerségből';

  @override
  String get bolumKaydedildi => 'Epizód rögzítve';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Hozzáférés a rendszeradminisztrációs, moderálási, pénzügyi és bemutatóeszközökhöz.';

  @override
  String get alintilandi => 'idézve';

  @override
  String get dahaFazlaGor => 'Lásd még';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'Kezdje a varázslóval (Intro + 2 Endings)';

  @override
  String get str1Gun => '1 nap';

  @override
  String get gorselGonder => 'Kép küldése';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'NINCS függőben lévő ELŐFIZETÉSI JELENTKEZÉS.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Hangos történetek és narratívák';

  @override
  String get bolumSilindi => 'Szakasz törölve';

  @override
  String get ornHarikaHaber => 'Pl.: Remek hír! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Részletezze történetét, és ossza meg a világgal';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Fedezze fel, írja meg és ossza meg történeteit.';

  @override
  String get hikayeyiGoruntule => 'Történet megtekintése';

  @override
  String get bildirimBasligi => 'Értesítés címe';

  @override
  String get ornYeniBolumYayinlandi =>
      'Pl.: Megjelent az új epizód, olvasd el most! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari => 'A közösség új ragyogó írói';

  @override
  String get silinecek => 'Törölve lesz';

  @override
  String get buPaneleErismekIcin => 'A panel eléréséhez be kell jelentkeznie.';

  @override
  String get str2AlintiTeaserMetni => '2. Idézet & Teaser szöveg';

  @override
  String get henuzAktifOkurVerisi => 'Még nincsenek aktív olvasói adatok.';

  @override
  String get tirnakIcineAl => '❝ Tegye idézőjelbe';

  @override
  String get ornBolum4 => 'Pl.: 4. fejezet';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ Többnyelvű közlemény frissítve!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ Számolja a frissített, javított hiányzó profilt!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Rejtett gyöngyök magas pontszámokkal, amelyek felfedezésre várnak';

  @override
  String get fiyat => 'ÁR (\\)';

  @override
  String get kirpBitisSil => 'Vágás vége (törlés)';

  @override
  String get kapsamliSistemOnarimi => 'Átfogó rendszerjavítás';

  @override
  String get romanVeyaOykuKurgusu => 'Készítsen regényt vagy novellát';

  @override
  String get str4GorselDegradeTasarimi =>
      '4. Vizuális és színátmenetes tervezés';

  @override
  String get henuzBolumEklenmemis => 'Még nem adtak hozzá fejezeteket.';

  @override
  String get lutfenBirAlintiVeya1 => 'Kérlek, írj egy idézetet vagy részletet.';

  @override
  String get teaserPaylas => 'Share Teaser';

  @override
  String get monetizationAndResponsibilities =>
      'Pénzkeresés, vásárlás és felelősség';

  @override
  String get voiceMappingsSaved => 'Hangegyezések rögzítve!';

  @override
  String get storyLinkOptional => '1. Történet link (opcionális)';

  @override
  String get quoteTeaserTextTitle => '2. Idézet & Teaser szöveg';

  @override
  String get writeCatchySentenceOrQuote =>
      'Írj egy ütős mondatot vagy idézetet, amely felkelti az olvasók figyelmét.';

  @override
  String get authorNoteOptional =>
      '3. A szerző megjegyzése/leírása (opcionális)';

  @override
  String get addShortNoteOrContext =>
      'Hozzáadhat egy rövid lábjegyzetet vagy szövegkörnyezetet.';

  @override
  String get imageAndGradientDesign => '4. Vizuális és színátmenetes tervezés';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Töltsön fel egyéni háttérképet, vagy szabja testre a színátmeneteket.';

  @override
  String get copyrightBelongsToMe =>
      'Ennek a történetnek a szerzői jogai az enyémek.';

  @override
  String get matureContent18 => 'Felnőtt tartalom (18+)';

  @override
  String get storyContainsMatureContent =>
      'Ez a történet felnőtteknek szóló tartalmat tartalmaz.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Exkluzív sorozat, amit csak a Codexen olvashatsz';

  @override
  String get mostReadAndDiscussedStories =>
      'A történetek, amelyeket a közösség a legtöbbet olvas és beszél';

  @override
  String get top10ReadStories => 'A 10 legolvasottabb történet';

  @override
  String get audioStoriesAndNarrations => '🎙️ Hangos történetek és narratívák';

  @override
  String get episodesNarratedByMasters =>
      'Epizódok, amelyeket mester szinkronszínészektől hallgathat meg';

  @override
  String get magicAdventureSchoolUniverses =>
      'Varázslat, kaland, iskola és magával ragadó univerzumok';

  @override
  String get newShiningAuthorsOfCommunity => 'A közösség új ragyogó írói';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Rejtett gyöngyök magas pontszámokkal, amelyek felfedezésre várnak';

  @override
  String get manageAccountSecurityPreferences =>
      'Kezelje fiókja biztonságát és felhasználói beállításait.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Keressen pénzt műveivel, növelje szerzői státuszát és vegyen részt eseményeken.';

  @override
  String get platformRulesTermsPrivacy =>
      'Platformszabályok, használati feltételek és adatvédelmi szabályzatok.';

  @override
  String get accessAdminToolsAndFinance =>
      'Hozzáférés a rendszeradminisztrációs, moderálási, pénzügyi és bemutatóeszközökhöz.';

  @override
  String get startNewStory => 'Új történet indítása';

  @override
  String get createNovelOrStoryPlot => 'Készítsen regényt vagy novellát';

  @override
  String get shareQuoteInExploreFeed =>
      'Oszd meg az idézeteket a felfedezési hírfolyamban';

  @override
  String get supportReply => 'Támogatási válasz';

  @override
  String get invalidImageUrlWarning => '⚠️ A kép URL-je érvénytelen';

  @override
  String get incomeHeader => 'JÖVEDELEM';

  @override
  String get expenseHeader => 'MEGY';

  @override
  String get salesHeader => 'KIÁRUSÍTÁS';

  @override
  String get bulkSystemMessage => 'Tömeges rendszerüzenet';

  @override
  String get sendsNotificationToAllUsers =>
      'Értesítést küld minden felhasználónak.';

  @override
  String get languageSpecificBulkNotification =>
      'Nyelvspecifikus tömeges értesítés';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Emoji virágértesítéseket küld a felhasználó eszközének nyelvének megfelelően.';

  @override
  String get updateRankings => 'Rangsor frissítése';

  @override
  String get repairsRecordOrderData =>
      'A javítások elmentik a sorozatadatokat.';

  @override
  String get comprehensiveSystemRepair => 'Átfogó rendszerjavítás';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Törli az összes szellemadatot, és szinkronizálja a számlálókat valós adatokkal.';

  @override
  String get coverPhotoLabel => 'Borítókép';

  @override
  String get coverPhotoDesc =>
      'Nagy kép, amely a profilod tetején fog megjelenni. Javasolt: 1500x500 képpont';

  @override
  String get profilePhotoLabel => 'Profil fotó';

  @override
  String get profilePhotoDesc =>
      'Kör alakú avatar, amely megjelenik a történeteidben és megjegyzéseidben.';

  @override
  String get silverTier => 'ezüst';

  @override
  String get goldTier => 'arany';

  @override
  String get payAction => 'FIZET';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Ez a művelet nem vonható vissza. Története, fejezetei és szereplői teljesen törlődnek.';

  @override
  String get sendAction => 'KÜLDÉS';

  @override
  String get quotedLabel => 'idézve';

  @override
  String get likesLabel => 'tetszik';

  @override
  String get commentLikesLabel => 'Hozzászólás Tetszik';

  @override
  String get newReplyLabel => 'Új válasz';

  @override
  String get chaptersHeader => 'SZEKCIÓK';

  @override
  String get appearanceHeader => 'NÉZET';

  @override
  String get libraryNav => 'könyvtár';

  @override
  String get evetOkumaEkraninda => 'Igen! Az olvasóképernyőn';

  @override
  String get epikDunyalar => 'Epikus világok';

  @override
  String get kaldiginYerdenDevamEt => 'Folytassa ott, ahol abbahagyta';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Az idő illúzió volt; Két lélek voltunk, akik elvesztek ebben az illúzióban.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Az árbeállítások szerkesztéséhez először közzé kell tennie egy fizetett eredeti művet a szerzői portálon.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Lehet, hogy be kell szereznie a MainScreen-ről vagy egyszerűen';

  @override
  String get sifremiUnuttum => 'Elfelejtettem a jelszavamat?';

  @override
  String get kalbimeDanisirim => 'tanácsot kérek a szívemtől';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'A Story World egy speciális rész, amely lehetővé teszi egy történet univerzumának részletezését. Három lapja van:\\n\\n• Karakterek: A történetben szereplő szereplők profilja, jellemzői és kapcsolatai.\\n• Világ és szótár: a történetre jellemző kifejezések, helyek és fogalmak.\\n• Idővonal: A történet eseményeinek kronológiai sorrendje.\\n\\nA történet részleteinek oldalán.';

  @override
  String get tartismaCodex => 'Vita - Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Fejezet';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Szerzőségi jelvény hiba: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'TELJESÍTMÉNYMUTATÓK';

  @override
  String get hikayeDiliniSecin => 'Válassza ki a történet nyelvét';

  @override
  String get maceraVeKesif => 'Kaland és felfedezés';

  @override
  String get baglanmadi => 'Nincs csatlakoztatva!';

  @override
  String get islemIptalEdildi => 'A tranzakciót törölték.';

  @override
  String get googlePlayStoreGuvenli => 'Google Play Áruház biztonságos fizetés';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Regisztrált felhasználó';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'A befejezési időpontnak megelőznie kell a kezdetet!';

  @override
  String get kuslar => 'madarak';

  @override
  String get ispanya => 'Spanyolország';

  @override
  String get ctrOrani => 'CTR ráta';

  @override
  String get premium => 'prémium\\';

  @override
  String get hizliGecildi => 'GYORS VOLT';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Oldja fel a $coinCost érmékkel';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Hozzáadva: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Háttérüzenetkezelő hiba: $e';
  }

  @override
  String get topluAlimIndirimiTum =>
      'Tömeges vásárlási kedvezmény (a teljes könyvre)';

  @override
  String get aytugCan => 'Aytug Can';

  @override
  String get empatiVeSefkat => 'Empátia és együttérzés';

  @override
  String get yetersizBakiyeVeyaBir => 'Nincs elég pénz, vagy hiba történt.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Legyen ez a rész csak az előfizetői számára.';

  @override
  String get codexCoinPackage => 'Codex érmecsomag';

  @override
  String get muzikZatenCaliyor => 'Már szól a zene.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper hibakeresés: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Értékesítési jelentések';

  @override
  String get subscriptionpricecoins => 'előfizetésPriceCoins';

  @override
  String get goToProfileSettings =>
      'Lépjen a Profil > Beállítások > Nyelv menüpontra a török, angol és más támogatott nyelvek közötti váltáshoz.';

  @override
  String get hakkimizda => 'Rólunk';

  @override
  String get kategori => 'Kategória';

  @override
  String get guvendigimInsanlaraSorarim =>
      'Olyan embereket kérdezek, akikben megbízok';

  @override
  String get kalpCarpintisi => 'Szívdobogás';

  @override
  String get sistemTemaAyarlari => 'Rendszer- és témabeállítások';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x sebesség';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Érmék';
  }

  @override
  String get butonuylaErisebilirsiniz => 'A gombbal érheti el.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Ha nem látja az e-mailt a beérkező levelek között, kérjük, ellenőrizze a **Spam** mappát.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg ezelőtt';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Melyik fegyvert választanád a csatában?';

  @override
  String get insanSesiniOnPlana => 'Előtérbe helyezi az emberi hangot';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'Az első történet létrehozásához';

  @override
  String get aylikAbonelik => 'havi előfizetés';

  @override
  String get gonderiniYenidenPaylasti => '] újra megosztotta a bejegyzésedet.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Népszerű adatfolyam hiba: $e';
  }

  @override
  String get istatistiklerPerformans => 'Statisztika és teljesítmény';

  @override
  String get butonunuKullanin => 'Használja a gombot.';

  @override
  String get morRuya => 'Lila álom';

  @override
  String get ruyalarindaNeGorursun => 'Mit látsz az álmaidban?';

  @override
  String get liderBenYonetirim => 'Vezető – én vezetek';

  @override
  String get studyoYankisi => 'Stúdió Echo';

  @override
  String get yazarinMelekYatirimcisiOl => 'Legyen a szerző angyala befektető';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex Coin-t írunk jóvá számláján havonta automatikusan.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Az értesítéseket a felső sávban található csengő ikonról érheti el. Értesítéseket fog kapni az eseményekről, például az új követőkről, az epizód kedvelésekről, a megjegyzésekről és a meccsekről.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Kezdje el írni a fejezeteket a formátumok egyikének kiválasztásával. A szöveget a fejlett rich text szerkesztővel formázhatja.';

  @override
  String get baskalariniKorumayaCalisirim => 'Próbálok megvédeni másokat';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Még nem írtad meg a történetnek ezt a részét...';

  @override
  String get digerBelirtilmemis => 'Egyéb / Meghatározatlan';

  @override
  String get hikayeTamamlandiMi => 'Befejeződött a történet?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Hiba a profil lekérésekor: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Fiókját véglegesen törölheti a Profil > Beállítások > Fiókkezelés menüpontban. A törléshez jelszó-ellenőrzés szükséges. Ez a művelet visszafordíthatatlan, és minden története, megjegyzése és adata véglegesen törlődik.';

  @override
  String get abonelikBasarili => 'Az előfizetés sikeres!';

  @override
  String get esi => 'felesége';

  @override
  String get sirlar => 'titkok';

  @override
  String get enKaliteliGorunumIcin =>
      'A legjobb minőségű nézet érdekében azt javasoljuk, hogy válasszon egy 1:1 arányú (négyzet) képet és legalább 1080x1080 képpont méretű.';

  @override
  String get rusca => '🇷🇺 orosz (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'Rövid leírás (Synopsis / Blurb)';

  @override
  String get kalkisaSonOnSaniye =>
      'Tíz másodperc a felszállásig. Nem néztem hátra, amíg a világ egy kis kék ponttá nem vált lent. Mi voltunk az utolsó emberek, akik éltek.';

  @override
  String get ogle => 'délben';

  @override
  String get eserUcretlendirmesi => 'Munkadíjak';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays nap';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'NINCS CSATLAKOZTATÁS SEHOL (koppintson a kiválasztáshoz)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'A történet angyali befektetői (Boss Wall)';

  @override
  String get yonetimPaneli => 'Adminisztrációs panel';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'Az ellenőrző e-mailt ismét elküldtük. Kérjük, ellenőrizze a postaládáját.';

  @override
  String get yeniProfilCercevenAktif => 'Új profilkerete aktív!';

  @override
  String get karanlikOrmanaDogruKossun => 'Hadd szaladjon a sötét erdő felé';

  @override
  String get yasSiniri => 'Korhatár';

  @override
  String get kategori1 => 'KATEGÓRIA *';

  @override
  String get seftali => '🍑 Őszibarack';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'sikeres';

  @override
  String get ispanyolcaEs => 'spanyol (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Minden hirdetés eltávolítva, megszakítás nélküli olvasási élmény.';

  @override
  String get ortalamaOkunmaHikaye => 'ÁTLAGOS OLVASÁSOK / TÖRTÉNETEK';

  @override
  String get derinSulardaGecenBir => 'Küzdelem a túlélésért a mély vizekben.';

  @override
  String get cevrimici => ') • Online';

  @override
  String get gecmistenSil => 'Törlés az előzményekből';

  @override
  String get sosyalMedyaBaglantilar => 'Közösségi média és linkek';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle élő adásban van! Kezdje el olvasni most.';
  }

  @override
  String get userProfileSynced => '👤 Felhasználói profil szinkronizálva';

  @override
  String get kapakResmi => 'BORÍTÓKÉP';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Profil - Codex';
  }

  @override
  String get yazili => 'írva';

  @override
  String get tartismaKonusu => 'A vita témája';

  @override
  String get googlePlayUzerinden => 'a Google Playen keresztül';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Hallgassa meg innen: $widget.storyTitle - $widget.chapterTitle\\n$widget(_pozíció):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Tömeges kedvezmény';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'bekezdések.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'A történet címe';

  @override
  String get hizSpeed => 'Sebesség';

  @override
  String get yeniMesajYaz => 'Új üzenet írása';

  @override
  String get yildizTozuGunlukleri => 'Stardust Chronicles';

  @override
  String get affederimHerkesHataYapar => 'Sajnálom, mindenki követ el hibákat';

  @override
  String get topluBildirimGonder => 'TÖMEGES ÉRTESÍTŐ KÜLDÉSE';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Titokzatos sziget: Első lépés';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Értesítési engedély megadva!';

  @override
  String get magarayaSaklan => 'bújj el a barlangban';

  @override
  String get arabic1 => 'arab';

  @override
  String get kitapOkurArastirmaYaparim => 'Könyveket olvasok és kutatok.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Érmék / Fejezet';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(megtekintések) Nézetek';
  }

  @override
  String get earnedcoins => 'szerzett érméket';

  @override
  String get birHikayeninDetaySayfasinda => 'Egy történet részletező oldalán';

  @override
  String get arkadaslarimlaVakitGeciririm => 'A barátaimmal töltöm az időt';

  @override
  String get geriBildirimlerIletisim => 'Visszajelzés és Kapcsolat';

  @override
  String get aylikAbonelikUcretiCodex => 'Havi előfizetési díj (Codex-érme):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Tömeges értesítés törlési hiba (lehet, hogy néhányat már töröltek): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'A gombra kattintva új történetet hozhat létre. Adjon hozzá címet, borítóképet, kategóriát, címkéket és karakterinformációkat a történetéhez. Akkor';

  @override
  String get satinAlmalarGeriYukleniyor => 'Vásárlások visszaállítása...';

  @override
  String get bolumlerHalinde => 'szakaszokban';

  @override
  String get okumaEkranininAltKismindaki =>
      'Az olvasási képernyő alján található megjegyzés ikonra kattintva kommentálhatja az epizódot. Kijelölhet egy bekezdést a szövegben, és közvetlenül az adott szakaszhoz írhat soron belüli megjegyzést.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Hiba a felhasználói profil szinkronizálása során: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Csendes szinkronizálási statisztika hiba: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Heti ranglista';

  @override
  String get toplamBegeni => 'Összes kedvelés';

  @override
  String get okuyucuSeviyeGruplariRpg => 'OLVASÓI SZINT CSOPORTOK (RPG)';

  @override
  String get ingilizceEn => 'angol (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'Egy találmánnyal, amely megváltoztatta a világot';

  @override
  String get mutluDonus => 'Boldog visszatérést';

  @override
  String get terkSayisi => 'Lemorzsolódások száma';

  @override
  String get karanlikSular => 'Sötét vizek';

  @override
  String get studyoMikseri => 'Stúdió mixer';

  @override
  String get golgeSehir => 'Árnyékváros';

  @override
  String get hikayeBasariylaYayinlandi => 'A történetet sikeresen közzétettük!';

  @override
  String get zirveOdakClimax => 'CSÚCSFÓKUSZ (CLIMAX)';

  @override
  String get okumayaHazirMisin => 'Készen állsz az olvasásra?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Adjon hozzá olyan társszerzőket, akikkel megírhatja vagy szerkesztheti történetét.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'A felhasználónév módosítása korlátozott. A $days után új nevet választhat.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      '] lettem! Melyik karakter vagy? #Kódex';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Amikor az univerzum utolsó szélén álltam, nem maradt semmi, amire visszanézhetnék.';

  @override
  String get kitaplar => 'KÖNYVEK';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Gyorsítótárazott felhasználói profil: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'A Codex Coin egy alkalmazáson belüli virtuális pénznem. A következő módokon kereshet:\\n\\n• Napi bejelentkezés\\n• Történetek olvasása\\n• Megjegyzések\\n• Eredményjelvények szerzése\\n• Előkelő helyezés a ranglistán\\n\\nÉrmebolt is\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Az ikonra kattintva érmehegyet küldhet a szerzőnek. Ez egy nagyszerű módja a szerző támogatásának.';

  @override
  String get tumVerileriToplarim => 'Minden adatot gyűjtök';

  @override
  String get matchBenzerOkumaZevklerine =>
      'A Match egy közösségi funkció, amellyel más, hasonló olvasási ízlésű olvasókkal találkozhatsz. A Tinder-szerű csúsztatási felülettel kedvelheti vagy átadhatja a többi felhasználót. Ha van egy kölcsönös lájk, akkor a rendszer párosít, és közvetlenül indíthat csevegést. A szűrőbeállításokkal megadhatja a kívánt műfajt és nyelvi feltételeket.';

  @override
  String get populer => 'NÉPSZERŰ';

  @override
  String get dunya => 'világ';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Még nem adott hozzá olvasói döntést.\\nLegfeljebb 2 különböző módon adhat hozzá.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Nem sikerült létrehozni az audiolejátszót: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Az előfizetés a Google Playen keresztül kezelhető. Ez automatikusan megújul, hacsak nem mondják le legalább 24 órával a lejárati dátum előtt.';

  @override
  String get buyu => 'varázslat';

  @override
  String get yuksekOnemliBildirimler => 'Magas fontos értesítések';

  @override
  String get isimsiz => 'Cím nélkül';

  @override
  String get belcika => 'Belgium';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Az árazás sikeresen frissítve! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink an email gesendet. Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) és kattintson a Sie auf den linkre.';

  @override
  String get degradeRengiSecin => 'Válassza a Gradiens színt';

  @override
  String get yazardanOzel => '📖 Különlegesség a szerzőtől';

  @override
  String get ozelLinkUrlHttps => 'Egyéni link URL-je (https://...)';

  @override
  String get etiketler => 'CÍMKÉK';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Rendszerjavítás: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'azonnal intézkedek';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Történetkeresési hiba: $e';
  }

  @override
  String get bildirim => 'értesítést';

  @override
  String get hayattaEnOnemliDegerin => 'Mi a legfontosabb érték az életben?';

  @override
  String get buBolumSadeceYazarin =>
      'Ez a rész kizárólag a szerző előfizetői számára elérhető. Az olvasáshoz elő kell iratkozni a szerzőre.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] válaszolt a megjegyzésre: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'ikont az olvasási képernyőn, hogy érmehegyet küldjön a szerzőnek. ez\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'Az e-mailt még nem ellenőrizték. Kérjük, kattintson a linkre a postaládájában.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Listázza és kezelje a letiltott felhasználókat.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Nem tudtam levenni róla a szemem. Csak ketten voltunk az esőben, és mintha megállt volna az idő.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'A Podcast Studio egy professzionális eszköz, amely lehetővé teszi történetének hanggal történő rögzítését. Felvehet hangot, szüneteltetheti, jelölőket adhat hozzá, beállíthatja a sebességet és szerkesztheti a felvételt. Rögzített hangok hozzáadhatók a történeted egyes részeihez hangos elbeszélésként.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Nem sikerült visszaállítani az e-mailt:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Hiba: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'Kész!';

  @override
  String get instagramKullaniciAdi => 'Instagram felhasználónév';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar e-mail is verifikação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Üzenet érkezett a háttérben: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Csevegés létrehozási hiba: Nem található felhasználói adat';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- születési dátum=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Csak audio beépülő modul nem található: $e';
  }

  @override
  String get profildekiKanalAdi => 'Csatorna neve a profilban';

  @override
  String get yonet => 'Kezelése';

  @override
  String get yazarAdiVeyaKullanici =>
      'Írja be a szerző nevét vagy felhasználónevét';

  @override
  String get hikayeAyarlariMetaVerileri => 'Sztori beállítások és metaadatok';

  @override
  String get toplulukGundemi => 'Közösségi Agenda';

  @override
  String get userProfileSynced1 => '✅ Felhasználói profil szinkronizálva';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Érvkeresési hiba: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Ha a története kész, kapcsolja be ezt a lehetőséget.';

  @override
  String countKullanici(int count, String pct) {
    return '$count felhasználó (%$count)';
  }

  @override
  String get caylak => 'újonc';

  @override
  String get baslangicSecildiIlerletip => 'Start kiválasztva. előre';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'A megerősítést követően a megadott összeg levonásra kerül a pénztárcájából. Támogatása közvetlenül a szerzőhöz érkezik!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'A zenei szolgáltatás nem érhető el – kihagyva.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'A bemeneti fájl nem található: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Már van csatornád. Csak egy csatornát hozhat létre.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ LEGAKTÍV FELHASZNÁLÓK ÉS OLVASÁSI IDŐ';

  @override
  String get toplamBolum => 'SZAKASZ ÖSSZESEN';

  @override
  String get emailAdresineBirDogrulama =>
      'Ellenőrző linket küldtünk e-mailre. Kérjük, ellenőrizze beérkező leveleit (és spamét), és kattintson a linkre.';

  @override
  String get isiHaritasi => 'Hőtérkép';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'Az interaktív történetekben az olvasók döntéseikkel határozzák meg a történet menetét.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'A szerzők a zárolt részeikből származó érmebevétel egy részét valódi pénzre válthatják. A pénztárca képernyőjén láthatja bruttó keresetét, adólevonásait és nettó bevételét. A minimális összeg elérésekor létrehozhat kifizetési kérelmet.';

  @override
  String get favoriRepligimOldu => 'Ez lett a kedvenc sorom';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Közlemény szövege ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Érmék';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Olvasson több ezer eredeti történetet, írja meg saját világát, és lépjen kapcsolatba az olvasók nagy közösségével.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutesmin ezelőtt';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Hiba felhasználói profil: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Mi az első reakciód, ha veszélybe kerülsz?';

  @override
  String get maincharacters => 'főkarakterek';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ VÁROS ÉS ORSZÁG FORGALMAZÁSA';

  @override
  String get deniseFrancais => 'Denise (francia)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Hozzáférés az összes adminisztrációs eszközhöz, beleértve a statisztikákat, az értékesítéseket, a visszavonási kérelmeket, a szerzői megerősítéseket, a kirakat és a rendszerbeállításokat.';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'Szavak – a diplomácia a legjobb fegyver';

  @override
  String get barisGetirenBirLider => 'Vezetőként, aki békét hoz';

  @override
  String get abonelikBasvurulari => 'Előfizetéses alkalmazások';

  @override
  String get icerikBos => 'A tartalom üres...';

  @override
  String get silver => 'EZÜST';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'felhasználói_profil_$userId';
  }

  @override
  String get finansalGelirPipeline => 'PÉNZÜGYI JÖVEDELEM';

  @override
  String get emojiEkleHizliDokun => 'Emoji hozzáadása (gyors koppintás):';

  @override
  String get ortalamaBegeniHikaye => 'ÁTLAGOS KEDVEZMÉNYEK / TÖRTÉNETEK';

  @override
  String get murdum => '🌙 Szilva';

  @override
  String get epostamiDogruladim => 'Megerősítettem az email címem';

  @override
  String get buEserUcretsizdirGelir =>
      'Ez a munka ingyenes. A bevételi statisztikák megtekintéséhez a terméket prémiumra / fizetettre kell állítania a beállítások panelen.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Feloldja az összes fejezetet $price érméért? (20% kedvezmény!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Nem sikerült lekérni a felhasználói számlálót a CompleteProfileScreen-ben: $e';
  }

  @override
  String get inceleniyor => 'FELÜLVIZSGÁLAT ALATT';

  @override
  String get premiumUyeliginizAktif => 'Prémium tagságod aktív!';

  @override
  String get enPopuler => 'Legnépszerűbb';

  @override
  String get ispremium => 'prémium';

  @override
  String get bizeUlasin => 'Lépjen kapcsolatba velünk';

  @override
  String get sesiTakipEt => 'kövesse a hangot';

  @override
  String get startingCharacterSession =>
      '🤖 A karakteres foglalkozás indítása...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Profilbetöltési hiba: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Alkalmazáson belüli üzenetküldéssel személyesen cseveghet más felhasználókkal. Csoportos csevegésben is részt vehet, ha csatlakozik a közösségi csatornákhoz. A csatornák meghatározott témák köré szerveződnek.';

  @override
  String get yeniKesifler => '✨ Új felfedezések';

  @override
  String get okumaAlaniGenisligi => 'Olvasóterület szélessége';

  @override
  String kesfetHatasiE(Object e) {
    return 'Felfedezési hiba: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'A ranglista a szerzőket különböző mérőszámok szerint rangsorolja:\\n\\n• Szószám\\n• Művek száma\\n• Olvasások száma\\n• Fejezetek száma\\n• Értékelési pontszám\\n• Megjegyzések száma\\n• Követők száma\\n\\nKülönböző mutatók kiválasztásával szűrhet. A legjobb 3 felhasználót külön kiemelték a dobogón.';

  @override
  String get bolumBasinaUcret => 'Epizódonkénti ár';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays nappal ezelőtt';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Legyen támogatója a Codex Coin segítségével';
  }

  @override
  String get codexTarziYorumlar => 'Codex stílus megjegyzések';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Figyelmeztetés: Az elágazó történetek írása komoly összpontosítást és tervezést igényel. Nagyon nehéz faj. Csak tapasztalt íróknak ajánljuk.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'A Hangos olvasás módot az olvasási képernyő eszköztárában található hangszóró ikonra kattintva kapcsolhatja be. Az alkalmazás hangosan felolvassa a részt. Beállíthatja az olvasási sebességet és a hangerőt. Az előrehaladás automatikusan mentésre kerül.';

  @override
  String get kategoriOlustur => 'Kategória létrehozása';

  @override
  String get premiumexpirydate => 'prémium lejárati dátum';

  @override
  String get premiumSubscriptionProductNot =>
      'Prémium előfizetéses termék nem található';

  @override
  String get buOzellikSuAn =>
      'Ezt a funkciót a rendszergazda jelenleg letiltotta.';

  @override
  String get premiumBenefits => 'Prémium előnyei';

  @override
  String get katiliSimdiAnladim => 'Most már értem a gyilkost';

  @override
  String get gemiSeniFarkEtti =>
      'A hajó észrevett téged! Biztonságban újra egyesült családjával és otthonával.';

  @override
  String get onceki => 'Előző';

  @override
  String get satirAraligi => 'Sorköz';

  @override
  String get str0Bolum => '] ?? 0 szakasz';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'A gombra kattintva frissítheti felhasználónevét, életrajzát, profilját és borítóképét.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Inicializálási hiba: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'A vásárlásokat nem sikerült visszaállítani: $e';
  }

  @override
  String get guncellendi => 'Frissítve';

  @override
  String get ozetBlurb => 'ÖSSZEFOGLALÁS / BLURB';

  @override
  String get henuzAktifVeyaKayitli =>
      'Még nincsenek aktív vagy regisztrált bejelentések';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'A Codex AI lehetővé teszi, hogy mesterséges intelligenciával csevegjen a történet szereplőivel. Az AI-modell közvetlenül az Ön készülékén működik (Codex AI 2B), nem igényel internetet, és az adatok nem hagyják el az eszközt. A karaktercsevegést a történet részletes oldaláról érheti el.';

  @override
  String get gencKizEdebiyati => 'Fiatal lányok irodalom';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Hangszakasz: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'Összes megtekintése >';

  @override
  String get bilgiler => 'INFORMÁCIÓK';

  @override
  String get aksam => 'este';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Adja meg e-mail címét, hogy megkapja a jelszó-visszaállítási linket.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Fejezetek ($count.length)';
  }

  @override
  String get bilinmiyor => 'ISMERETLEN';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Vizsgálja meg olvasóközönségét, interakcióit és története növekedési diagramját.';

  @override
  String get kaydirarakHikayeKesfet =>
      'Fedezze fel a történeteket csúsztatással';

  @override
  String get dil => 'NYELV *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Hangbeállítási hiba: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Esztétikai olvasási témák';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] megjegyzést fűzött a bejegyzéséhez: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'Az irodalom és a képzelet digitális világa';

  @override
  String get vitrinIcerik => 'KIRAT ÉS TARTALOM';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Audioepizód: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'KEZELÉSI MENÜ';

  @override
  String get ozelKoleksiyonlar => 'Különleges gyűjtemények';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Írjon be egy címkét, majd Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Jelvény-visszaállítási hiba: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Új fejezet!';
  }

  @override
  String get characterThoughts => 'KARAKTER GONDOLATOK';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. FEJEZET';
  }

  @override
  String hataOlustu(String error) {
    return 'Hiba történt: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Vita - Codex';
  }

  @override
  String get fiyatUsd => 'Ár (USD USD)';

  @override
  String get gunBatimi => 'naplemente';

  @override
  String get netKazanc => 'Nettó bevétel';

  @override
  String get onceAnalizEderim => 'Először elemzem';

  @override
  String get kapiCalma => 'Ajtókopogtatás';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Amikor az összes ajtó becsukódott, csillagok kezdtek ragyogni az ablakokon.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Életkor 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Kövesse nyomon egyenlegét és kezelje fizetési kérelmeit.';

  @override
  String get kapagiDegistir => 'Helyezze vissza a fedelet';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Apple bejelentkezési hiba: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Hiba a teljes profil mentésekor: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSZTIKAI] ProfileCheckWrapper -> AuthScreen visszatérése';

  @override
  String get abonelereOzelAvantajlar =>
      'Különleges előnyök az előfizetők számára:';

  @override
  String get cinsiyetDagilimi => 'NEMEK NEKI MEGOSZLÁSA';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Különleges Főnök-jelvény, amely a megjegyzésekben és a profilban tündököl';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Játékos selejtezési hiba: $e';
  }

  @override
  String get youCanCreateReading =>
      'Olvasólistákat hozhat létre a profiljából vagy a Felfedezés szakaszból. Hozzon létre tematikus gyűjteményeket, amelyeket megoszthat más felhasználókkal (pl.';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Szerkesztő betöltési hiba: $e';
  }

  @override
  String get yazarStudyosu => 'Íróstúdió';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Ismerje meg, hogyan dolgozzák fel adatait.';

  @override
  String get yoneticiPaneliCodex => 'Felügyeleti panel – Codex';

  @override
  String get aliciBulunamadi => 'A vevő nem található';

  @override
  String get buHikayeyiVeDiger =>
      'A történet és a többi fejezet elolvasásához jelentkezzen be Codex fiókjába.';

  @override
  String get hikayeSayfasindaki => '👑 A történet oldalon';

  @override
  String get epostaniziDogrulayin => 'Ellenőrizze e-mail-címét';

  @override
  String get yanitAlinamadi => 'Nem érkezett válasz.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Megosztási hiba: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Előfizetési beállítások kezelése';

  @override
  String bolumI1(Object i) {
    return '$i+1. szakasz';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'A chatmotor nem indult el. Kérjük, próbálja újra az alkalmazás bezárásával és megnyitásával.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper hibakeresés: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'A Codex Premium a következő előnyöket nyújtja havi előfizetéssel:\\n\\n• Hirdetésmentes élmény\\n• 45 Codex Coin havonta\\n• Különleges prémium jelvény a profilodban és a megjegyzésekben\\n\\nAz előfizetés a Google Playen keresztül kezelhető.';

  @override
  String get emailDeVerificacoReenviado =>
      'Verificação reenviado e-mail. Verifique sua caixa de entrada.';

  @override
  String get francais => 'frençais';

  @override
  String get yetersizCodexCoinBakiyesi => 'Nem megfelelő Codex-érmeegyenleg.';

  @override
  String get bolumdekiDigerOkurlar => 'További olvasók a rovatban';

  @override
  String get kategorisiz => 'Nincs kategorizálva';

  @override
  String get yasGruplari => 'KORCSOPORTOK';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Havi előfizetési díj (Codex-érme):';

  @override
  String get isaret => 'jele';

  @override
  String get parazitFiltresi => 'Zajszűrő';

  @override
  String paragrafIndex1(int index) {
    return '#$index. bekezdés';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 Kiegyensúlyozott áramlás';

  @override
  String get okumaEkranindaBirMetin =>
      'Az olvasási képernyőn válasszon ki egy szövegrészt úgy, hogy hosszan lenyomja, majd';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'A történetet a sztori részletes oldalán a letöltés gombra kattintva mentheti eszközére. A letöltött történetek internetkapcsolat nélkül is olvashatók. Az összes letöltött történetet a Könyvtár > Letöltések lapon érheti el.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Követési adatfolyam hiba: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Elemezem a helyzetet, és megpróbálom megérteni, miért';

  @override
  String get ilkYorumuSenYaz => 'Legyen Ön az első, aki hozzászól! ✨';

  @override
  String get erisimi => 'hozzáférést';

  @override
  String get codexcoins => 'kódexÉrmék';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Hitelesítési állapot ellenőrzési hiba: $e';
  }

  @override
  String get eBasin => 'Nyomja meg a gombot.';

  @override
  String get kaydetVeUygula => 'MENTÉS ÉS ALKALMAZÁS';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Megjegyzés';
  }

  @override
  String get biyografiHakkimda => 'Életrajz / Rólam';

  @override
  String get kararlilikVeGuc => 'Elszántság és erő';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Támogassa a történetet a korai szakaszban, és szerezzen különleges kiváltságokat!';

  @override
  String get characteranalysis => 'karakterelemzés';

  @override
  String get edebiEstetikYaziTipleri => 'Irodalmi és esztétikai betűtípusok';

  @override
  String paragraphsidxviews(Object idx) {
    return 'bekezdések.$idx.nézetek';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) perc / felhasználó';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 spanyol (español)';

  @override
  String get pasif => 'PASSZÍV';

  @override
  String get studyodanCik => 'Kilép a Stúdióból?';

  @override
  String get hedefKitleyiSecin => 'Válassza ki a célközönséget';

  @override
  String get yuzlesirimDogrudanKonusurum =>
      'Szembeszállok, közvetlenül beszélek';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.hosszú eredmény)';
  }

  @override
  String get takipEdiliyor => 'KÖVETÉSEK';

  @override
  String get premiumAvantajlari => 'Prémium előnyei';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Az általunk megjelölt helyek érintésével azonnal elkezdheti az írást!';

  @override
  String get isminiSuAnGeri => 'Azonnal visszakaphatja a nevét.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(tetszik) Tetszik';
  }

  @override
  String get henuzYeniBirAktivite => 'Még nincsenek új tevékenységek.';

  @override
  String get str3544Yas => '35-44 év';

  @override
  String get francais1 => '🇫🇷Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'A fejezetek rendszeres közzététele és az olvasói megjegyzésekre való reagálás 60%-kal növeli a történeted felfedezési arányát.';

  @override
  String get gecersizDugum => 'Érvénytelen csomópont!';

  @override
  String get okuyucuSayfasi => 'Olvasó oldal';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Gyorsítótár törléseMinden hiba: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Kategória átnevezése';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'Ellenőrző e-mail újraküldése';

  @override
  String get authorispremium => 'AuthorIsPremium';

  @override
  String get llBeDirectedTo => 'az érmeboltba lesz irányítva.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Az adminisztrációs panel csak a rendszergazdák számára érhető el. Nincs engedélye az oldal eléréséhez.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Hiba a felhasználói bejegyzések lekérésekor: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 évvel ezelőtt';
  }

  @override
  String get paragraphindex => 'bekezdésIndex';

  @override
  String get yeniPaketEkle => 'Új csomag hozzáadása';

  @override
  String get coin => 'Érme';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Nézze meg és hallgassa meg a történetek legszembetűnőbb idézeteit és audioelőzeteseit tekercses formátumban.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName új történetet tett közzé: $authorName';
  }

  @override
  String get buycoins => 'vásárolni érméket';

  @override
  String get henriFrancais => 'Henri (francia)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Rendszerfelügyeleti és vezérlőállomás';

  @override
  String get hikayeBulunamadi => 'Nem található történet.';

  @override
  String get italyancaIt => 'olasz (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Bevételi tipp: Az Ön konverziós aránya $conversionRate.toStringAsFixed(1)%! Fontolja meg a fejezet árának 5-ről 8 érmére történő módosítását a nettó bevétel közel 60%-os növelése érdekében.';
  }

  @override
  String get karakterAdiYazipEnter => 'Írja be a karakter nevét, majd Enter';

  @override
  String get arapca => '🇸🇦 arab (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Fel akarja nyitni az összes fejezetet $price érmével? (20% kedvezménnyel!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Íróstúdió - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Nem sikerült létrehozni a jelszót: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Érme / fejezet';
  }

  @override
  String get bildirimlerCodex => 'Értesítések - Codex';

  @override
  String get okumaModuTercihi => 'OLVASÁSI MÓD BEÁLLÍTÁSA';

  @override
  String get ilkBolumeTiklaVe =>
      'Kattintson az első fejezetre, és kezdje el mesélni a történetet.';

  @override
  String get istatistik => 'STATISZTIKA';

  @override
  String get suresiDoldu => 'LEJÁRT';

  @override
  String get epostaGonder => 'E-mail küldése';

  @override
  String get newProfileFrameUnlocked => 'Új profilkeret feloldva!';

  @override
  String get coinMagazasiCodex => 'Érmebolt - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length hozzáadva a gyűjteményhez';
  }

  @override
  String get sistemDuyurusu => 'Rendszer közlemény';

  @override
  String get hikayeOzeti => 'TÖRTÉNET ÖSSZEFOGLALÓ';

  @override
  String get spirituel => 'lelki';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Codex Coin-t automatikusan hozzáadunk a fiókjához minden hónapban.';

  @override
  String get henuzCody => 'Cody még';

  @override
  String get sagUstMenudekiCekmece => 'A fiók menüjéből a jobb felső menüben';

  @override
  String get oGeceSokakLambalari =>
      'Az utcai lámpák soha nem aludtak ki azon az éjszakán. De a sötétség élesebb volt, mint valaha. Nem tudtam, mi vár rám...';

  @override
  String get ingilizceEnglish => '🇬🇧 angolul';

  @override
  String get goToProfileSettings1 =>
      'A fiók végleges törléséhez lépjen a Profil > Beállítások > Fiókkezelés menüpontra. Jelszóellenőrzés szükséges. Ez a művelet nem vonható vissza, és véglegesen eltávolítja az összes történetet, megjegyzést és adatot.';

  @override
  String get birDildeYazinTek =>
      'Írjon egy nyelven, és a rendszer egy kattintással automatikusan lefordítja az összes nyelvre.';

  @override
  String get yourPremiumMembershipIs => 'Prémium tagságod aktív!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSZTIKA] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Profilkép-kiválasztási hiba: $e';
  }

  @override
  String get editorunSeckileri => 'A szerkesztő választása';

  @override
  String get begeniOrani => 'Mint Rate';

  @override
  String get someChaptersInOriginal =>
      'Előfordulhat, hogy az Eredeti sorozat történeteinek egyes fejezetei zárolva vannak. Feloldhatja őket, ha érméket költ. Ha megérint egy zárolt fejezetet, megjelenik a szükséges érmemennyiség. Ha nem';

  @override
  String get kaderiniSec => 'VÁLASZD VÁLASSZA A SORSZÁT';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Értesítés mentési hiba: $e';
  }

  @override
  String get yazarBulunamadi => 'A szerző nem található.';

  @override
  String get diplomatikBirSekildeCozum =>
      'Meg fogom találni a megoldást diplomáciai úton';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Felhasználói profil szinkronizálási hiba: $e';
  }

  @override
  String get hizliEmojiEkle => 'Gyors hangulatjel hozzáadása:';

  @override
  String get latestversion => 'legújabb verzió';

  @override
  String get buKanalUygulamaIci =>
      'Ez a csatorna az alkalmazáson belüli figyelmeztetésekre szolgál.';

  @override
  String get kilicDogrudanVeGuclu => 'Kard – közvetlen és erős';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Hiba a felhasználói profil betöltésekor: $e';
  }

  @override
  String get suresiz => 'Határozatlan ideig';

  @override
  String get duyurular => 'KÖZLEMÉNYEK';

  @override
  String get bilinmeyenYazar => 'Ismeretlen szerző';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Olvasólistákat hozhat létre a profiloldaláról vagy a Felfedezés szakaszból. Tematikus listákat készíthet és megoszthat más felhasználókkal (pl.';

  @override
  String get gizliSehir => 'Titkos város';

  @override
  String get toUpdateYourUsername =>
      'felhasználónevének, életrajzának, profilfotójának és borítóképének frissítéséhez.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Érme';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'A fák felől érkező furcsa hangok megijesztenek. mit fogsz csinálni?';

  @override
  String get kesfetCodex => 'Fedezze fel - Codex';

  @override
  String get cevriliyor => 'Fordítás...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Érmék';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Ár ($currencySym)';
  }

  @override
  String get grossCoins => 'bruttó érmék';

  @override
  String get linkDeRedefinicoEnviado =>
      'Link de redefinição enviado para email. Ellenőrzés vagy spam.';

  @override
  String get sevdikleriyleHuzurluBirYasamla => 'Békés élet szeretteivel';

  @override
  String get immersifKaydirma => 'Magával ragadó Shift';

  @override
  String get platformPayi30 => 'Platform részesedés (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.első megjelenés: $l10n';
  }

  @override
  String get issizSahil => 'Kihalt part';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Papír';

  @override
  String get ozetHizliAksiyon => 'Összegzés és gyors cselekvés';

  @override
  String get profilEkraninizda => 'A profil képernyőjén';

  @override
  String get enCokBegeniAlan => 'LEGKEDVEZŐBB SZERZŐK';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Tömeges üzenet';

  @override
  String get ask => '#szerelem';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Kezelés - Codex';
  }

  @override
  String get silindi => ']!) (Törölve)';

  @override
  String get etkilesim => 'INTERAKCIÓ';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Discover - Codex';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Nincs közzétett történeted. Cody önállóan is';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Bármelyik szerzőt meghívhatja a gomb segítségével.';

  @override
  String get platformOzeti => 'PLATFORM ÖSSZEFOGLALÓ';

  @override
  String get sessizOkumaOdasiSilent => 'Csendes olvasóterem (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Hello, $characterName vagyok. Ez az én hangom.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Az alkalmazás nyelvét török, angol vagy más támogatott nyelvek között módosíthatja a Profil > Beállítások > Nyelv részben.';

  @override
  String get kesifAkisi => 'Discovery Stream';

  @override
  String get str14GunlukOkumaGrafigi => '14 napos olvasási táblázat';

  @override
  String get marsGunlukleri => 'Mars Chronicles';

  @override
  String get ruscaRu => 'orosz (RU)';

  @override
  String get str2534Yas => '25-34 év';

  @override
  String get sikSorulanSorular => 'Gyakran Ismételt Kérdések';

  @override
  String get sicakKumlarVeUcsuz =>
      'Meleg homok és végtelen tenger... Egy sziluett van a láthatáron.';

  @override
  String get toplamOkunma => 'Összes olvasás';

  @override
  String genderprofiledata(Object profileData) {
    return '- gender=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'A szerző előfizetéséhez kérjük, iratkozzon fel a Codex mobilalkalmazáson keresztül.';

  @override
  String get tiktokKullaniciAdi => 'TikTok felhasználónév';

  @override
  String get kapali => 'Zárva';

  @override
  String get kapakResmiIcin169 =>
      'A borítóképhez ajánlatos nagy felbontású, 16:9-es (széles képernyős) képet választani (pl.: 1920x1080px).';

  @override
  String get emelKadin => 'Emel (nő)';

  @override
  String get esyazar => 'Társszerző';

  @override
  String get profilepic => 'profilkép';

  @override
  String failedToUpdateUser(Object e) {
    return 'Nem sikerült frissíteni a felhasználói számlálót a CompleteProfileScreen-ben: $e';
  }

  @override
  String get onYourProfileScreen =>
      'A profil képernyőjén érintse meg a lehetőséget';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Streamelési ajánlás: Az olvasók %$completionRate%-a olvassa el a könyvet a végéig. Az első fejezetekben erősítheted a cliffhanger (kíváncsi elem) rátákat.';
  }

  @override
  String get yeniEklenenler => 'Újonnan hozzáadva';

  @override
  String get insiraSeuEmailPara =>
      'Insira seu e-mail para receber um link de redefinição.';

  @override
  String get authorsCanConvertA =>
      'A szerzők a zárolt fejezeteikből származó érmebevétel egy részét valódi pénzre válthatják. A Wallet képernyőjén láthatja bruttó bevételét, adólevonásait és nettó bevételét. Ha eléri a minimális küszöböt, benyújthat visszavonási kérelmet.';

  @override
  String get enCokYorumAlan => 'A LEGTÖBB MEGJEGYZÉSsel rendelkező SZERZŐK';

  @override
  String get abonelik => 'ELŐFIZETÉS';

  @override
  String get tekrarGonderSecondss => 'Újraküldés (másodperc)';

  @override
  String get appleAppStoreGuvenli =>
      'Apple App Store biztonságos fizetés (StoreKit)';

  @override
  String get cince => '🇨🇳 kínai (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Gratulálunk! Ön lett a $widget.storyTitle hivatalos angyalbefektetője!';
  }

  @override
  String get okumakIcinGirisYapin => 'Jelentkezzen be az Olvasáshoz';

  @override
  String get yayindanAl => 'Letöltés';

  @override
  String get oglu => 'fia';

  @override
  String get stratejikOyunlarOynarim => 'Stratégiai játékokat játszok';

  @override
  String tokenHatasiE(Object e) {
    return 'Token hiba: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Válasszon minden karakterhez más hangot. A TTS olvasása során a párbeszédek automatikusan a párosított hanggal kerülnek felolvasásra.';

  @override
  String get kizi => 'lánya';

  @override
  String get hazirDegradeTemalari => 'Kész gradiens témák';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.hosszú bekezdés';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Könyvtár működési hiba: $e';
  }

  @override
  String get ayarlarCodex => 'Beállítások - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Növelje nettó bevételét 60%-kal a növekedéssel';

  @override
  String get telifSecin => 'Válassza ki a szerzői jogot';

  @override
  String get anaKategori => 'Fő kategória';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Példa: 1 héttel korai hozzáférés az új epizódokhoz, a karakter elnevezésének joga...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Árfolyamkivonási hiba: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Platformhiba (zene): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: az inicializálás időtúllépése 15 másodperc után';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Használja a lehetőséget. A letiltott felhasználók a Beállítások > Letiltott felhasználók menüpontban kezelhetők.';

  @override
  String get okunmaOrani => 'Értékelés olvasása';

  @override
  String get brutKazanc => 'Bruttó bevétel';

  @override
  String get amerikaBirlesikDevletleri => 'Egyesült Államok';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Felhasználónevét 2 hetente módosíthatja. 2 héten belül visszakaphatja régi nevét.';

  @override
  String get cormorantGaramond => 'Kormorán Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Értesítési szolgáltatás hibája: $e';
  }

  @override
  String get epostaBasariylaDogrulandi =>
      'Az e-mail-cím sikeresen ellenőrizve!';

  @override
  String get kufur2 => 'káromkodás2';

  @override
  String get telifHakki => 'SZERZŐI JOG';

  @override
  String get konumSehir => 'Hely / Város';

  @override
  String get gorselYuklenemedi => 'A képet nem sikerült betölteni';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Még nem adtak ki vagy rögzítettek epizódot';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: a követelmények ellenőrzése sikertelen vagy időtúllépés történt: $e';
  }

  @override
  String get tartismalarCodex => 'Beszélgetések - Codex';

  @override
  String get yazarlikAraclari => 'ÍRÓSZERSZÁMOK';

  @override
  String get kapi => 'ajtót';

  @override
  String get birArkadasinSeniHayal =>
      'Egy barát csalódott benned. Bármit csinálsz?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Írj 2 különböző befejezést az olvasó választásától függően.';

  @override
  String get coinSales => 'Érme és értékesítés';

  @override
  String get ucretsizEser => 'Ingyenes munka';

  @override
  String hataOlustuE1(Object e) {
    return 'Hiba történt: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Viszlát később! 👋';

  @override
  String get iletisim => 'Kapcsolatfelvétel';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Fotó feltöltési hiba: $e';
  }

  @override
  String get telifHakkiLisansi => 'Copyright License';

  @override
  String get muzikBittiVeDurdu => 'A zene véget ért és elhallgatott.';

  @override
  String get altMenudeki => 'Az almenüben';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Link zum Zurücksetzen an email gesendet. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Ismeretlen felhasználó';

  @override
  String get seninleEtkilesimeGecti => 'kapcsolatba léptek veled';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'DÁTUM: $formatDate(adat[';
  }

  @override
  String get str1317Yas => '13-17 év';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'A gombra kattintva hozzáadhatja a történetet a könyvtárához. Könyvtára két részből áll: Olvasólista (elmentett történetek) és Letöltések (Offline olvasáshoz letöltött történetek).';

  @override
  String get paraCekmeTalepleri => 'Kivonási kérelmek';

  @override
  String get silver1 => 'Ezüst';

  @override
  String get basliksiz => 'CÍMTELEN';

  @override
  String get enCokBegenilenler => 'LEGJOBBAN SZERETETT';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Tárolási hiba: $response.error';
  }

  @override
  String get tanitimlar => '🎬 Promóciók';

  @override
  String get ortakYazarAraEkle => 'Keresés és társszerzők hozzáadása';

  @override
  String get yazarlikStudyosu => 'Íróstúdió';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Megpróbálom diplomáciai úton megoldani a helyzetet.';

  @override
  String get ozelLinkBasligi => 'Egyéni hivatkozás címe';

  @override
  String get okuyucuReaksiyonlariDuygu => 'OLVASÓI REAKCIÓK (ÉRZELEM)';

  @override
  String profileInitErrorE(Object e) {
    return 'Profilindítási hiba: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'A szponzorálási folyamatot nem lehetett befejezni. Lehet, hogy nincs elegendő forrás.';

  @override
  String get hikayeyiYayinla => 'Tedd közzé a történetet';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Leállítási hiba: $e';
  }

  @override
  String get yazarTavsiyesi => 'Szerzői ajánlás';

  @override
  String get henuzBirOrtakYazar => 'Még nem adtak hozzá társszerzőket.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Az előfizetés az App Store-on keresztül kezelhető. Ez automatikusan megújul, hacsak nem mondják le legalább 24 órával a lejárati dátum előtt.';

  @override
  String get maraton => 'maraton';

  @override
  String get characterdescription => 'karakterLeírás';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'A karakternek be kell-e mennie a régi kastélyba vagy menekülnie az erdőbe?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Kezdje a beszélgetést az első üzenet elküldésével!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Magával ragadó rejtélyes és thrilleres történetek elalvás előtt';

  @override
  String get yayinlananHikayeler => 'Megjelent történetek';

  @override
  String get newprofileimage => 'newProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Lépés $currentStep + 1/3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Használja a lehetőséget. Idézetét stílusos látványelemként hozzuk létre a történet borítójával, és megoszthatja a közösségi médiában.';

  @override
  String get cokDilliDuyuruSistemi => 'Többnyelvű bejelentési rendszer';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Emelje olvasási élményét a következő szintre';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Történet • $stories(követők) Követők';
  }

  @override
  String get hizliAtlanan => '⚡ Gyors átugrás';

  @override
  String get profilCodex => 'Profil - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Esztétikus olvasási témák és pasztell módok';

  @override
  String usernameprofiledata(Object profileData) {
    return '- felhasználónév=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Munkadíj-beállítások';

  @override
  String get askinBinbirTonu => 'A szerelem ezer árnyalata';

  @override
  String get fransizcaFr => 'francia (FR)';

  @override
  String get kaldir => 'Távolítsa el';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Bemutató: $lang / 5';
  }

  @override
  String get premiumprovider => 'prémiumszolgáltató';

  @override
  String get secenekA => 'A lehetőség';

  @override
  String get incele => 'Tekintse át';

  @override
  String get enviamosUmLinkDe =>
      'Enviamos um link de verificação para email. Verifique sua caixa de entrada (e pasta de spam) és kattintson a linkre.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'A megbeszélések olyan fórumterület, ahol a közösség tagjai történetekről vagy általános témákról posztolhatnak. Létrehozhat bejegyzéseket, megjegyzéseket fűzhet hozzá, kedvelheti mások bejegyzéseit, és csatlakozhat hozzá.';

  @override
  String get haftaninEnIyileri => 'A HÉT LEGJOBBJA';

  @override
  String get acikTema => 'Nyissa meg a Témát';

  @override
  String get turkiye => 'Törökország';

  @override
  String get sesli => 'HANGOS';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Azt hitted, csapdába esett, de egy fejlett földalatti városban találta magát...';

  @override
  String get ispremiumonly => 'csak prémium';

  @override
  String get enAktifAksam => 'Legaktívabb: Este';

  @override
  String get gezinmekIcinYonTuslari => 'Nyílbillentyűk / szóköz a navigációhoz';

  @override
  String get narrationBasariylaYuklendi => 'A narráció sikeresen feltöltve!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Képkiválasztási hiba: $e';
  }

  @override
  String get topluSistemMesaji1 => 'TÖMEGES RENDSZER ÜZENET';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'bekezdések.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'Időutazás';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Konfigurációs figyelési hiba: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Marker hozzáadva: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSZTIKA] ProfileCheckWrapper -> Rakodóállvány visszatérése';

  @override
  String get kullaniciDilDagilimi => '🌐 FELHASZNÁLÓI NYELVI FORGALMAZÁS';

  @override
  String get hikayeninBirSonrakiBolumunde =>
      'Mi történik ezután a történetben?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Csatlakozhat a szerzői előfizetési rendszerhez, és benyújthatja kérelmét, hogy támogatást kapjon olvasóitól. Jelentkezését a rendszergazdák felülvizsgálják.';

  @override
  String get bagimsizCody => 'Független Cody';

  @override
  String konumHatasiE(Object e) {
    return 'Helyi hiba: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'A hőtérképhez még nincs közzétett szakasz.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'A jelszó-visszaállítási linket elküldtük az e-mail címre. Ellenőrizze a beérkező leveleket és a spam mappát.';

  @override
  String get yazmayaDevamEtmekIcin => 'Kattintson az írás folytatásához';

  @override
  String get yorumunuBegendi => 'tetszett a megjegyzésed.';

  @override
  String get studyoAraclari => 'Stúdióeszközök';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Jön a sötétség, fel kell készülnöd.';

  @override
  String get turkce => '🇹🇷 török';

  @override
  String get yeniKoleksiyonOlustur => 'Új gyűjtemény létrehozása';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Gratulálunk! Megtaláltad az elveszett kincset az erdő mélyén, és gazdag lettél.';

  @override
  String get yazarAbonesi => 'SZERZŐ ELŐFIZETÉS';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Lépjen a letiltani kívánt felhasználó profiloldalára, és lépjen a menüből';

  @override
  String get ozelLinkUrl => 'Egyéni link URL-je';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Könyvtár-ellenőrzési hiba: $e';
  }

  @override
  String get str1Bolum1 => '1. rész';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Nem sikerült inicializálni a Firebase-t – Hitelesítés kihagyása';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] idézte a bejegyzésedet: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'Közvetítő – legyen mindenki boldog';

  @override
  String get turkceAhmetemel => 'török (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'A Codex használati feltételei és közösségi irányelvei.';

  @override
  String get coinGelir => 'Érme és bevétel';

  @override
  String get devamEtmekIcinRecord => 'Felvétel\\ a folytatáshoz.';

  @override
  String get hazirlaniyor => 'Felkészülés...';

  @override
  String get moderasyonBasvuru => 'MODERÁLÁS ÉS ALKALMAZÁS';

  @override
  String get codexAiLetsYou =>
      'A Codex AI segítségével mesterséges intelligencia segítségével cseveghetsz történet szereplőivel. Az AI-modell (Codex AI 2B) teljes egészében az Ön eszközén fut, nincs szüksége internetre, és az adatok soha nem hagyják el a telefont. Hozzáférés a karaktercsevegéshez a történet részleteinek oldaláról.';

  @override
  String get iniKesfet => 'Fedezze fel';

  @override
  String get platformIstatistikleri => 'Platformstatisztika';

  @override
  String get charactername => 'karakterNév';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Fiókjának végleges törlése. Ez a művelet nem vonható vissza.';

  @override
  String get sadeceAbonelerIcin => 'Csak előfizetőknek';

  @override
  String get buyuBilgiGuctur => 'Varázslat – a tudás hatalom';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Előfordulhat, hogy az Eredeti sorozat történeteinek egyes fejezetei zárolva vannak. Ezeket a részeket érmék elköltésével nyithatja meg. Ha egy lezárt részre kattint, megjelenik a szükséges érmemennyiség. Ha nincs elég pénzed, látogass el az érmeboltba\\';

  @override
  String get ilgiAlanlariTurler => 'Érdeklődési körök és műfajok';

  @override
  String get ozelAbonelikSistemiIle =>
      'Kezdjen el bevételt keresni egy speciális előfizetési rendszerrel.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle – Codex segítségével készült';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Összesen $sortedEntries.length Különböző nyelv';
  }

  @override
  String get firstappearance => 'első megjelenés';

  @override
  String get kalabaliklaraIlhamVerdigini => 'A tömeg lelkesítése';

  @override
  String get toplamOkunma1 => 'ÖSSZESEN OLVASÁS';

  @override
  String get secenekEklenmemisYolKesik =>
      'Nincs lehetőség hozzáadva (zsákutca)';

  @override
  String get oGeceSokakLambalari1 =>
      'Az utcai lámpák soha nem aludtak ki azon az éjszakán. De a sötétség élesebb volt, mint valaha.';

  @override
  String get ask1 => 'szerelem';

  @override
  String get hikayenizeCarpiciBirIsim => 'Adj feltűnő nevet a történetednek';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'KÜLÖNLEGES ÜZENET A $userName számára';
  }

  @override
  String get henuzBirBolumYok => 'Még nincsenek fejezetek';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabic';
  }

  @override
  String get mesajlarCodex => 'Üzenetek - Codex';

  @override
  String get kullaniciAdiHandle => 'Felhasználónév (@handle)';

  @override
  String get appStoreUzerinden => 'az App Store-on keresztül';

  @override
  String get anaKarakterler => 'FŐ SZEREPLŐK';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.költség érme';
  }

  @override
  String get baslik => 'CÍM *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'A szerző a következő fejezetet a legtöbb szavazatot kapott lehetőség szerint írja meg! ($poll.totalVotes leadott szavazatok)';
  }

  @override
  String get efektlerUygulaniyor => 'Az effektusokat alkalmazzák...';

  @override
  String get muzikManuelOlarakDurduruldu => 'A zene manuálisan leállt.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Írj egy rövid leírást, amely vonzza az olvasókat. Ez a te történeted bemutatószövege...';

  @override
  String get hikayeTaslagaAlindi => 'Történet megfogalmazva';

  @override
  String hataEmessage(Object e) {
    return 'Hiba: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(A motor nem indult)';

  @override
  String get icgudumeGuvenirim => 'Bízom az ösztönömben';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Oldja fel a $coinCost Coin segítségével';
  }

  @override
  String get kahramaninZihninden => 'A HŐS ELMÉBŐL';

  @override
  String get enCokOkunanlar => 'LEGOLVASEBB';

  @override
  String get birKullanici => 'egy felhasználó';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Igen! Szerzőként hangjegyzeteket fűzhet a fejezeteihez. Az olvasók a fejezet olvasása közben meghallgathatják a szerző hangjegyzetét. Ez a funkció erősíti az író-olvasó köteléket.';

  @override
  String get fransizcaFrancais => '🇫🇷 francia (français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Konfigurációs betöltési hiba: $e';
  }

  @override
  String get populerYazarlar => 'Népszerű szerzők';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Írj új fikciókat, irányítsd a fejezeteket, és növeld olvasóidat.';

  @override
  String yorumHatasiE(Object e) {
    return 'Megjegyzés hiba: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Szenvedélyes szerelmek, felejthetetlen találkozások és heves érzelmek';

  @override
  String get premiumOnly => 'Csak prémium';

  @override
  String get seniEnIyiTanimlayan =>
      'Melyik tulajdonság határozza meg a legjobban?';

  @override
  String get uyeliginizAktif => 'A tagságod aktív';

  @override
  String get cografiKonum => 'FÖLDRAJZI HELYZET';

  @override
  String get kararNoktasi => 'DÖNTÉSI PONT';

  @override
  String get example1WeekEarly =>
      'Példa: 1 héttel korai hozzáférés a fejezetekhez, karakter elnevezési jogok...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Használja a bal oldali panelt üzenetküldéshez vagy új beszélgetés megnyitásához.';

  @override
  String get editorunVitrini => 'SZERKESZTŐ BIZTONSÁGA';

  @override
  String get paylastiginBirSeyiBegendi => 'tetszett valami, amit megosztottál';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Nem léphet kapcsolatba ezzel a felhasználóval.';

  @override
  String get str0Coin => '] ?? 0 ÉRME';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count felhasználók (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'segítséget hívni';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Varázslatos királyságok, sárkányok és legendás utazások';

  @override
  String get bolumBitirmeOrani => 'Osztály teljesítési aránya';

  @override
  String get yetersiz => 'ELÉGTELEN';

  @override
  String get alintiBegeni => 'Idézet / Like';

  @override
  String get sonAktiviteler => 'LEGÚJABB TEVÉKENYSÉGEK';

  @override
  String get codexOrijinal => 'EREDETI KÓDEX';

  @override
  String get ingiltere => 'Anglia';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Növelje hitelességét egy ellenőrzött szerzői jelvény megszerzésével.';

  @override
  String get gunlukOkuma => 'Napi olvasás';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Lebilincselő értesítéseket küldhet hangulatjelekkel, hogy vonzza a felhasználókat az alkalmazáshoz.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Adjon hozzá egy szavazást a rész végéhez, ahol az olvasók szavazhatnak.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Szövegkibontási hiba: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Kimeneti hiba: $e';
  }

  @override
  String get yasDagilimi => '🎂 KOR-ELOSZLÁS';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Bevételi tipp: A konverziós aránya $conversionRate.toStringAsFixed(1)%! Érme költsége epizódonként: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'A prémium állapotellenőrzés sikertelen: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 NEM MEGOSZLÁS';

  @override
  String get birKullanici1 => 'Egy Felhasználó';

  @override
  String get henuzBirMesajlasmaGecmisi => 'Üzenetelőzmények még nincsenek.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM figyelő hiba: $e';
  }

  @override
  String get normalBolumUcreti => 'Normál szakaszdíj';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'A történet leírása még nincs hozzáadva.';

  @override
  String get sesNetlestirme => 'Hangtisztítás';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Borítókép kiválasztási hiba: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Hozzáadás a gyűjteményhez';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.ajándék.név elküldve!';
  }

  @override
  String get seviyeAtladin => 'SZINTET FELJELTE! 🎉';

  @override
  String get birGruptaHangiRolu => 'Milyen szerepet tölt be egy csoportban?';

  @override
  String get finansMagaza => 'PÉNZÜGY ÉS ÜZLET';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Az Éjszakai mód és a nappali mód között a jobb felső menüben található fiókmenü témaváltó kapcsolójával válthat.';

  @override
  String get enCokTakipciliYazarlar => 'LEGJOBBAN KÖVETT SZERZŐK';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(context)!.bekezdés $AppLocalizations! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Megajándékozta a részét!';

  @override
  String get firtinaHerSeyiYok =>
      'A vihar mindent elpusztított. Mostantól te vagy ennek a szigetnek az új uralkodója...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Olvassa el ezt a nagyszerű interaktív történetet a Codex alkalmazásban: $storyTitle';
  }

  @override
  String get akisKayip => 'Flow & Loss';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Trendlekérési hiba: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'Életrajz még nem került hozzáadásra.';

  @override
  String get coinprice => 'érmeÁr';

  @override
  String get sonYildizGemisi => 'Az utolsó csillaghajó';

  @override
  String get iyiBirBaslikVe =>
      'Egy jó cím és összefoglaló 60%-kal jobban vonzza az olvasót. Írj röviden és lebilincselően.';

  @override
  String get profileimg => 'profilImg';

  @override
  String get ozgurluk => 'szabadság';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Ha kilép, regisztrációja törlődik. Biztos vagy benne?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Különleges prémium jelvény jelenik meg a profilodban és a megjegyzésekben.';

  @override
  String get isvicre => 'Svájc';

  @override
  String bolumDocid(Object doc) {
    return 'szakasz $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'LEGTÖBBET KOMMENTÉRELT';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Az élet első lépései a vörös bolygón.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Csevegés létrehozási hiba: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Erről a vidékről még nincs részletes krónika vagy magyarázat.';

  @override
  String get yukle => 'Feltöltés';

  @override
  String get efsaneOlarakHatirlananBir => 'Egy legendaként emlegetett hőssel';

  @override
  String get hataOlustu1 => 'Hiba történt:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Elölről kezdheti, vagy pillanatok alatt beállíthatja történetét kész sablonunk segítségével.';

  @override
  String get girisYapKayitOl => 'Bejelentkezés / Regisztráció';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Üzenet érkezett az előtérben: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Szoba átnevezése';

  @override
  String get onemliBilgilendirme => '⚠️ FONTOS INFORMÁCIÓK';

  @override
  String get isimsizDugum => 'Untitled Node';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 hónappal ezelőtt';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Biztonságosan frissítse fiókja jelszavát.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Még nem rendelkezik olvasási előzményekkel.\\nKezd el olvasni egy történetet!';

  @override
  String bolumI11(Object i) {
    return '$i + 1. szakasz';
  }

  @override
  String get riskliTerkNoktasi => 'KOCKÁZATOS ELADÁSI PONT';

  @override
  String get gizliGucSessizceHallederim =>
      'Rejtett hatalom – csendesen kezelem';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Amikor kinyitottad a szemed, egy ismeretlen szigeten találtad magad. Két út áll előtted...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Üdvözöljük, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google bejelentkezési hiba: $e';
  }

  @override
  String get cikVeSil => 'Kilépés és törlés';

  @override
  String get codexIkiAnaHikaye =>
      'A Codex két fő történetformátumot kínál:\\n\\n• Normál történet: fejezetek írása hagyományos könyvstílusban.\\n• Chat Story: Mesélés üzenetküldő formátumban (WhatsApp-stílusú párbeszéd).\\n\\nMindkét formátumban hozzáadhat, szerkeszthet és közzétehet fejezeteket.';

  @override
  String get codexPremiumMonthlySubscription =>
      'A Codex Premium havi előfizetés a következőket kínálja:\\n\\n• Reklámmentes élmény\\n• 45 Codex Coin havonta\\n• Exkluzív prémium jelvény a profilodban és a megjegyzésekben\\n\\nAz előfizetés a Google Playen keresztül kezelhető.';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X felhasználónév';

  @override
  String get bolumSayisi => 'Epizódok száma';

  @override
  String get kitaplikta => 'a könyvtárban';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Soroljon fel 2 különböző döntést, amit az olvasó meghozhat!';

  @override
  String get yazarOnaylariMaviTik => 'Szerző jóváhagyása (kék pipa)';

  @override
  String get yayinlananHikaye => 'KÖZZÉTETT TÖRTÉNET';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Kattintson a fenti gombra, hogy különleges közleményt jelenítsen meg az alkalmazást megnyitó felhasználók számára.';

  @override
  String get yayinlaniyor => 'Közzététel...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price Érme/hó';
  }

  @override
  String get farkliHesaplaGirisYap =>
      'Bejelentkezés/kijelentkezés másik fiókkal';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Ezt az üzenetet kivétel nélkül minden felhasználó megkapja a platformon. Kérjük, óvatosan használja.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Az idő fogy. Megtaláljuk az igazságot?';

  @override
  String get yazarStudyosu1 => 'ÍRÓ STÚDIÓ';

  @override
  String get secki => 'KIVÁLASZTÁS';

  @override
  String get danismanPlanYaparim => 'Tanácsadó – Tervezek';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Amikor az univerzum utolsó szélén álltam, nem maradt semmi, amire visszanézhetnék. Csak egy suttogás és egy ragyogó emlék.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Hangjegyzet feltöltési hiba: $e';
  }

  @override
  String get herTurluSoruVe => 'Bármilyen kérdésre, javaslatra';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Enyhe eső és lofi ritmus szinkronban az olvasókkal a csendes szobában';

  @override
  String get profilCodex1 => '- Profil - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Zenelejátszási hiba: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Érintse meg a megjegyzés ikont az olvasási képernyő alján, hogy megjegyzést írjon a fejezethez. Kiválaszthat egy bekezdést is, ha közvetlenül az adott szakaszhoz szeretne megjegyzést írni.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Tegnap $DateFormat.Hm().formátum(dátum)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 Szemtámasz (kék fényszűrő)';

  @override
  String get podcastTarzi => 'podcast stílus';

  @override
  String get tumHikayeler => 'Minden történet';

  @override
  String get baslangic => 'Indítsa el';

  @override
  String get kararAnketiEkle => 'Döntési felmérés hozzáadása';

  @override
  String get buttonInTheBottom =>
      'gombot az alsó menüben új történet létrehozásához. Adjon hozzá címet, borítóképet, kategóriát, címkéket és karakterinformációkat. Akkor válassz a közül';

  @override
  String get dileGoreBildirimGonder => 'ÉRTESÍTÉS KÜLDÉSE NYELV SZERINT';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Kattintson egy történetre a kezdőlapon vagy a Felfedezés részben. A történet részletes oldalán';

  @override
  String get oGeceSokakLambalari2 =>
      'Az utcai lámpák soha nem aludtak ki azon az éjszakán. De a sötétség élesebb volt, mint valaha...';

  @override
  String get interaktif => 'interaktív';

  @override
  String get codexYazari => 'Codex Szerző';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Hiba az elhúzások olvasásakor (ellenőrzési szabályok): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Ha feliratkozik erre a szerzőre, hozzáférést kap az exkluzív epizódokhoz, a színfalak mögötti tartalomhoz és a szerzői közösségi jogosultságokhoz.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inHourss ezelőtt';
  }

  @override
  String get comez => 'kezdő';

  @override
  String get introduceTuCorreoPara =>
      'Introduce tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'Értesítés nyelv szerint';

  @override
  String get topluAlimdaBolumUcreti => 'Tömeges vásárlás szakasz díja';

  @override
  String get fotograf => 'fényképet';

  @override
  String get donusumOrani => 'Átváltási arány';

  @override
  String get kategoriSecin => 'Válasszon kategóriát';

  @override
  String get netGelirYazaraKalan =>
      'Nettó bevétel (a fennmaradó rész a szerzőnek)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'A hangos narrációt tartalmazó fejezetekben egy prémium audiolejátszó nyílik meg. Olyan funkciókat kínál, mint a karaoke stílusú szövegkövetés, hangszínszabályzó, könyvjelzők, sebességszabályozás, elalváskapcsoló és letöltések.';

  @override
  String get geceOkumalari => 'Éjszakai felolvasások';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'Egy exkluzív jelvény jelenik meg a profilodban és a megjegyzésekben.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'Ez a történet ingyenes. Módosítsa az árbeállításokat a beállításokban az érmék kereséséhez.';

  @override
  String get kullaniciDuzeltildi => '] felhasználó javítva.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Itt minden más, mint amilyennek látszik...';

  @override
  String get genelBakis => 'ÁTTEKINTÉS';

  @override
  String countKisi(int count) {
    return '$count ember';
  }

  @override
  String hataE1(Object e) {
    return 'Hiba: $e';
  }

  @override
  String get secenekB => 'B lehetőség';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:mondta|kérdezett|kiáltott|suttogta|mondta)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] KÓDEX ÉRME';

  @override
  String get codexCoinsAreThe =>
      'A Codex Coins az alkalmazáson belüli virtuális pénznem. Megszerezheti őket:\\n\\n• Napi bejelentkezéssel\\n• Történetek olvasásával\\n• Kilépéssel\\n• Jutalomjelvények megszerzésével\\n• Előkelő helyezés a ranglistán\\n\\nÉrméket is vásárolhat az Érmeboltból a Google Playen keresztül.';

  @override
  String get yonetDuzenle => 'Kezelés és szerkesztés';

  @override
  String get sonSoruSeninHikyen =>
      'Utolsó kérdés: Hogyan végződjön a történeted?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Az olvasást a gomb megnyomásával kezdheti meg. Az olvasási képernyőn módosíthatja a szöveg méretét, a betűtípust, a sorközt és az olvasási témát (világos, sötét, szépia, papír).';

  @override
  String get tamamlandi1 => 'elkészült';

  @override
  String get takipciler => 'követői';

  @override
  String get dugum => 'Csomópont';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Csatlakozzon hozzánk, és írja meg saját történetét, vitassa meg a közösséggel és sok mást.';

  @override
  String get premiumEserinizBulunmuyor => 'Önnek nincs prémium munkája';

  @override
  String get huzun => '#szomorúság';

  @override
  String get buyukSavaslarVeZaferler => 'Nagy csaták és győzelmek';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSZTIKAI] ProfileCheckWrapper -> CompleteProfileScreen visszaküldése';

  @override
  String get takipEt => 'KÖVETÉS';

  @override
  String get noPremiumStoriesYet => 'Még nincsenek prémium sztorik';

  @override
  String get turkceTr => 'török (TR)';

  @override
  String get islemler => 'Tranzakciók';

  @override
  String get dengeliOkuma => 'EGYENSÚLYÚ OLVASÁS';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'A múlt árnyai követnek minket...';

  @override
  String get ortKalmaSuresi => 'Átl. Tartózkodási idő';

  @override
  String get kufur1 => 'káromkodás1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'szakasz: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Segíts a szerzőnek jobb történeteket készíteni és új világokat teremteni azáltal, hogy támogatod őt! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Kapcsolja össze a sajátját egy közzétett történetével.';

  @override
  String get aktifKullanicilarGorecek => 'Aktív (a felhasználók látni fogják)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders olvasható ebben a részben';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Discover - Codex';
  }

  @override
  String get butonunaTiklayin => 'Kattintson a gombra.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'El kell mondanom egy nagy titkot... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount ember jelenleg olvassa ezt a történetet veled';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Beszélgetések - Codex';
  }

  @override
  String get channelNameOnProfile => 'Csatorna neve a profilban';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Kezdeti üzenet hiba: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'A NAP AKTÍV OLVASÁSI ÓRÁJA';

  @override
  String get profilimCodex => 'Profilom - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Ha rákattint, megtekintheti az összes olvasott történetet, az utolsó epizódot, amelyet abbahagyott, és az olvasási időt.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSZTIKAI] ProfileCheckWrapper -> Visszatérés a főképernyőre!';

  @override
  String get bunuOkuyanlarSunuDa =>
      'Azok, akik ezt olvassák, szintén olvassák ezt';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Itt kezelheti az alkalmazás vagy webhely megnyitásakor megjelenő közleményeket, azok időtartamát és a megtekintési/kattintási arányt.';

  @override
  String get banaGercektenGuveniyorMusun => 'Tényleg megbízol bennem?';

  @override
  String get yazaski => 'SummerLove';

  @override
  String get kagit1 => 'papírt';

  @override
  String get chaptersWithAudioNarration =>
      'A hangos narrációval ellátott fejezetek prémium audiolejátszót nyitnak meg, amely karaoke stílusú szövegkövetéssel, hangszínszabályzóval, könyvjelzővel, sebességszabályozással, elalváskapcsolóval és letöltési lehetőségekkel rendelkezik.';

  @override
  String get isimsizEser => 'Névtelen mű';

  @override
  String get henuzHikayeBulunamadi => 'Még nem található történet';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Felfedezés - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'A hang, amit hall, amikor becsukja a szemét, valójában a múlt néma sikolya.';

  @override
  String get kullaniciYok => 'Nincsenek felhasználók!';

  @override
  String get str1824Yas => '18-24 év';

  @override
  String get yorumOrani => 'Megjegyzések aránya';

  @override
  String get isimsizKitap => 'Cím nélküli könyv';

  @override
  String get muzikJustaudioIleBaslatildi =>
      'A zene a just_audio-val kezdődött.';

  @override
  String get terkNoktasi => '🔴 Elhagyási pont';

  @override
  String get italya => 'Olaszország';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Érmék';
  }

  @override
  String get sistemYapilandirma => 'RENDSZER ÉS KONFIGURÁCIÓ';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinutes perccel ezelőtt';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'Mit csinálsz a szabadidődben?';

  @override
  String get ara => 'Keresés...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours órával ezelőtt';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Érmék';
  }

  @override
  String get acilisPopupDuyurulari => 'Pop-up közlemények megnyitása';

  @override
  String get zorBirKararVermek => 'Nehéz döntést kell hoznia. Bármit csinálsz?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] kedvelt valamit, amit megosztottál.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'Hadd nyissa ki a titkos ajtót a kastélyban';

  @override
  String get sistemMesaji => 'Rendszerüzenet';

  @override
  String get codex => 'Kódex ✨';

  @override
  String get hedefDil => 'Célnyelv';

  @override
  String get ozet => 'ÖSSZEFOGLALÁS';

  @override
  String get satislar => 'ÉRTÉKESÍTÉS';

  @override
  String get odemeler => 'KIFIZETÉSEK';

  @override
  String get magaza => 'ÜZLET';

  @override
  String get belirtmekIstemiyorum => 'Inkább ne mondjam';

  @override
  String get sohbetEt => 'Chat';

  @override
  String get begeni => 'tetszik';

  @override
  String get yeniYanit => 'Új válasz';

  @override
  String get konumIzniReddedildi => 'Helymeghatározási engedély megtagadva';

  @override
  String get harikaBirHikayeYaz => 'Írj egy nagyszerű történetet!';

  @override
  String get paylas => 'Megosztás';

  @override
  String get yolunSonuBelirsiz => 'Az út vége bizonytalan...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Kereset, vásárlás és felelősség';

  @override
  String get codexWrapped1 => 'Kódex becsomagolva';

  @override
  String get memberAddedSuccessfully => 'A tag sikeresen hozzáadva!';

  @override
  String get addMember => 'Tag hozzáadása lehetőségre';

  @override
  String get searchByUsername => 'Keresés felhasználónév alapján...';

  @override
  String get shareChannel => 'Csatorna megosztása';

  @override
  String get addMembers1 => 'Tagok hozzáadása';

  @override
  String get editChannel1 => 'Csatorna szerkesztése';

  @override
  String get deleteChannel => 'Csatorna törlése';

  @override
  String get thisActionCannotBeUndone => 'Ez a művelet nem vonható vissza';

  @override
  String get deleteChannel1 => 'Törli a csatornát?';

  @override
  String get leaveChannel => 'Hagyja el a csatornát';

  @override
  String get youWillNoLongerReceiveMessages => 'Többé nem kap üzeneteket';

  @override
  String get leaveChannel1 => 'Kilép a csatornából?';

  @override
  String get inviteOthersToJoin => 'Hívj meg másokat is, hogy csatlakozzanak';

  @override
  String get channelId => 'Csatornaazonosító';

  @override
  String get channelIdCopiedToClipboard =>
      'A csatornaazonosító a vágólapra másolva';

  @override
  String get channelOwner => 'CSATORNATULAJDONOS';

  @override
  String get roomManagement => 'SZOBAKEZELÉS';

  @override
  String get changePassword1 => 'Jelszó módosítása';

  @override
  String get detayPaneli => 'Részletes panel';

  @override
  String get dilLanguage => 'Nyelv';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Javító rendszer';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Írjon egy feltűnő mondatot vagy idézetet, hogy vonzza az olvasókat.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Hozzáadhat egy rövid feliratot vagy szövegkörnyezetet.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Töltsön fel egyéni háttérképet, vagy szabja testre a színátmeneteket.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'Adj feltűnő nevet a történetednek';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Ennek a történetnek a szerzői joga az enyém.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Ez a történet felnőtteknek szóló tartalmat tartalmaz.';

  @override
  String get codexOriginals1 => 'Codex Originals';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'A közösség legtöbbet olvasott és megvitatott történetei';

  @override
  String get enCokOkunan10Hikaye => 'A 10 legolvasottabb történet';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Varázslat, kaland, iskola és magával ragadó univerzumok';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Magasra értékelt, rejtett drágakövek, amelyek felfedezésre várnak';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Kezelje fiókja biztonságát és felhasználói beállításait.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Keressen műveiből, frissítse szerzői státuszát, és csatlakozzon eseményekhez.';

  @override
  String get toplulukEtkinlikler => 'Közösség és események';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Platformszabályok, használati feltételek és adatvédelmi szabályzatok.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Hozzáférés a rendszerkezelési, moderálási, pénzügyi és bemutatóeszközökhöz.';

  @override
  String get kutuphane => 'Könyvtár';

  @override
  String get romanVeyaOykuKurgusuOlusturun =>
      'Készítsen regényt vagy meseregényt';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Ez a csatorna az alkalmazáson belüli figyelmeztetésekre szolgál.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Emoji-értesítéseket küld az eszköz nyelve alapján.';

  @override
  String get addPeopleToRoom => 'Emberek hozzáadása a szobához';

  @override
  String get searchMembers1 => 'Tagok keresése';

  @override
  String get noAccessibleMembersFound => 'Nem található elérhető tag.';

  @override
  String get roomName => 'Szoba neve';

  @override
  String get categoryName => 'Kategória neve';

  @override
  String get voiceRoomFree => 'Hangszoba (ingyenes)';

  @override
  String get imageUrlOptional => 'Kép URL-je (opcionális)';

  @override
  String get perdePitch => 'Pitch';

  @override
  String get syncStats => 'Statisztika szinkronizálása';

  @override
  String get shareToChannel => 'Megosztás a csatornán';

  @override
  String commentCountYorum(int count) {
    return '$count Megjegyzések';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Történetek • $stories Követők';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle – Codex segítségével készült';
  }

  @override
  String priceCoinAy(String price) {
    return '$price Érmék/hó';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes min';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Szavak';
  }

  @override
  String durumStatus(String status) {
    return 'ÁLLAPOT: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'LOGO MÉRETE: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'DÁTUM: $date';
  }

  @override
  String get etiketYazipEnterBasin =>
      'Írjon be egy címkét, és nyomja meg az Enter billentyűt';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Írja be a karakter nevét, és nyomja meg az Enter billentyűt';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Exkluzív sorozatok, amelyeket csak a Codexen olvashattok';

  @override
  String codexWrappedYear(String year) {
    return 'kódex becsomagolva $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 kódexbe csomagolva $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle – $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'Marker $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return '$name vagyok! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ Rendszerjavítás: $result';
  }

  @override
  String get varsayilan => 'ALAPÉRTELMEZETT';

  @override
  String get ornBolum4tenDiyalog =>
      'Pl.: Egy felejthetetlen párbeszéd a 4. fejezetből...';

  @override
  String get profilFotografiSubtitle =>
      'Kör alakú avatar, amely megjelenik a történeteidben és megjegyzéseidben.';

  @override
  String get kapakFotografiSubtitle =>
      'A profil tetején megjelenő széles kép. Javasolt: 1500x500 képpont';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName megajándékozta a \"$senderName\" fejezetet!';
  }

  @override
  String get birOkur => 'Egy Olvasó';

  @override
  String get codysStudyo => 'CODY STÚDIÓJA';

  @override
  String get yeniCodysTeaserOlustur => 'Hozzon létre új Cody\'s Teasert';

  @override
  String get codysYayinla => 'Cody\'s közzététele';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Tedd közzé Cody kedvcsinálóját az Explore oldalon';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Story Connection (opcionális)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Kapcsold össze a Cody\'s kedvcsinálódat valamelyik közzétett történettel.';

  @override
  String get alintiTeaserMetni => '2. Idézet & Teaser szöveg';

  @override
  String get yazarNotuAciklama => '3. Szerző megjegyzése/leírása (opcionális)';

  @override
  String get gorselDegradeTasarimi => '4. Vizuális és színátmenetes tervezés';

  @override
  String get bagimsizCodys => 'Független Cody';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Nincsenek közzétett történetei. A Cody-t önállóan is közzéteheti.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'A Cody\'s megosztásához be kell jelentkeznie.';

  @override
  String get codysBasariylaYayinlandi => 'Cody sikeresen megjelent! 🎉';

  @override
  String get codysOlusturCodex => 'Cody\'s - Codex létrehozása';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Biztosan törli a \"$title\" csomópontot?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" törölve.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Olvassa el ezt a csodálatos interaktív történetet a Codex alkalmazásban: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Írj egy rövid leírást, hogy elbűvöld az olvasókat. Ez a te történeted bemutatószövege...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'A jelszót nem sikerült létrehozni: $error';
  }

  @override
  String get buradanBaslaUst => '1. KEZDJE ITT';

  @override
  String get hikayeSonuUst => 'TÖRTÉNET VÉGE';

  @override
  String get kararNoktasiUst => 'DÖNTÉSI PONT';

  @override
  String get son => 'Vége';

  @override
  String get eksik => 'Hiányzik';

  @override
  String get baslikZorunlu => 'CÍM *';

  @override
  String get kategoriZorunlu => 'KATEGÓRIA *';

  @override
  String get dilZorunlu => 'NYELV *';

  @override
  String get hedefKitle => 'CÉLKÖZÖNSÉG';

  @override
  String get kapakResmiUst => 'BORÍTÓKÉP';

  @override
  String get orijinal => 'Eredeti';

  @override
  String get isimsizHikaye => 'Névtelen történet';

  @override
  String get azOnce => 'Csak most';

  @override
  String get begen => 'tetszik';

  @override
  String get yorum => 'Megjegyzés';

  @override
  String get hediye => 'Ajándék';

  @override
  String get geri => 'Vissza';

  @override
  String get yetiskin => 'Érett';

  @override
  String get karakterler => 'Karakterek';

  @override
  String get evet => 'Igen';

  @override
  String get hayir => 'Nem';

  @override
  String get genel => 'tábornok';

  @override
  String get detaylar => 'Részletek';

  @override
  String get ayarlar => 'Beállítások elemre';

  @override
  String get yeniHikayeOlustur => 'Új történet létrehozása';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Határozza meg történetének alapvető információit';

  @override
  String get anonim => 'Névtelen';

  @override
  String get bolumlerUpper => 'FEJEZET';

  @override
  String get yazarUpper => 'SZERZŐ';

  @override
  String get yorumlarUpper => 'MEGJEGYZÉSEK';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'INTERAKTÍV';

  @override
  String get goruntulenmeStat => 'Nézetek';

  @override
  String get begeniStat => 'Tetszik';

  @override
  String get yorumStat => 'Megjegyzések';

  @override
  String get kelimeStat => 'Szavak';

  @override
  String get okumaStat => 'Olvasási idő';

  @override
  String get yayinTarihiLabel => 'Közzététel dátuma';

  @override
  String get durumLabel => 'Állapot';

  @override
  String get dilLabel => 'Nyelv';

  @override
  String get telifLabel => 'Szerzői jog';

  @override
  String get hedefKitleLabel => 'Célközönség';

  @override
  String get kelimeSuffix => 'szavakat';

  @override
  String get dakikaSuffix => 'min';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return 'fejezet $number';
  }

  @override
  String get badgeOriginal => 'EREDETI';

  @override
  String get readsCountSuffix => 'Olvas';

  @override
  String get likesCountSuffix => 'Tetszik';

  @override
  String get collectionNightReadsTitle => 'Éjszakai olvasmányok';

  @override
  String get collectionNightReadsSubtitle =>
      'Magával ragadó rejtélyes és thrilleres történetek elalvás előtt';

  @override
  String get collectionEpicWorldsTitle => 'Epikus világok';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Varázslatos királyságok, sárkányok és legendás utazások';

  @override
  String get collectionHeartbeatTitle => 'Szívverés';

  @override
  String get collectionHeartbeatSubtitle =>
      'Szenvedélyes románcok, felejthetetlen találkozások és heves érzelmek';

  @override
  String get tagTrailers => '🎬 Előzetesek';

  @override
  String get tagAudio => '🎙️ Hang';

  @override
  String get tagNewDiscoveries => '✨ Új felfedezések';

  @override
  String get startCodysFeed => 'Indítsa el a Cody hírfolyamát';

  @override
  String get firstChapter => '1. fejezet';

  @override
  String get untitledBook => 'Cím nélküli könyv';

  @override
  String get tagGlobal => 'Globális';

  @override
  String get enYeni => 'Legújabb';

  @override
  String get sonuc => 'Eredmények';

  @override
  String get aboutUs => 'Rólunk';

  @override
  String get rules => 'Közösségi szabályok';

  @override
  String get contact => 'Kapcsolatfelvétel és támogatás';

  @override
  String get legalNotice => 'Jogi közlemény';

  @override
  String get aboutUsTitle => 'A Codexről';

  @override
  String get aboutUsContent =>
      'ÜDVÖZÖLJÜK A CODEX – A DIGITÁLIS TÖRTÉNETESÉS JÖVŐJÉBEN\n\n1. KI VAGYUNK\nA Codex egy új generációs interaktív történetolvasási és kreatív írási platform, amelyet olvasók és szerzők számára terveztek világszerte. A magával ragadó látványtervezést, az ágazati alapú narratív választási mechanizmusokat, a közösségi megbeszéléseket és az alkotói bevételszerzést egy zökkenőmentes, platformok közötti élménnyé keverjük a weben, iOS-en és Androidon.\n\n2. INTERAKTÍV OLVASÁSI ÉLMÉNY\n- Olvasói választások: alakítsd ki a történetszálat a kulcsfontosságú csomópontokon, és fedezz fel alternatív befejezéseket.\n- Cody Short Quotes: Fedezze fel a történet lenyűgöző pillanatait, idézeteit és kedvcsinálóit egyéni színátmenetes kártyákkal.\n- Hang és narráció: Hallgassa meg történeteket gazdag narrációs hanggal és magával ragadó hangsávlejátszással.\n- Élő beszélgetések és soron belüli megjegyzések: Lépjen kapcsolatba olvasóival közvetlenül a fejezet bekezdéseiben.\n\n3. ÍRÓKNAK ÉS ALKOTÓKNAK\n- Alkotói bevételszerzés: Szerezzen bevételt történeteiből prémium fejezetzárak, olvasói borravalók és exkluzív szerzői előfizetések révén.\n- Alkotói Stúdió: Történeteket készíthet, karakterlapokat kezelhet, fiókcsomópontokat állíthat be, elemzéseket követhet nyomon, és testreszabhatja a fejezetek feloldásának árát.\n- Ellenőrzött szerzői jelvények: Szerezzen hírnevet, szerezzen felfedezhetőséget a felkapott hirdetőtáblákon, és vonja le bevételeit közvetlenül bankszámlájára.\n\n4. GLOBÁLIS ELÉRHETŐSÉG\nA Codex 60 globális nyelvre van lokalizálva azonnali fordítással és reszponzív webdizájnnal, amely minden kontinensen képessé teszi a történetmesélőket és az olvasókat.\n\nKüldetés: Lehetővé tenni minden hangot, hogy elmondja történetét, és határtalan magával ragadó világot biztosítson az olvasóknak.';

  @override
  String get communityRulesTitle =>
      'Közösségi irányelvek és tartalmi szabályok';

  @override
  String get communityRulesContent =>
      'A CODEX KÖZÖSSÉGI IRÁNYELVEK ÉS TARTALMI IRÁNYELVEK\nUtolsó frissítés: 2026\n\n1. TISZTELET ÉS BIZTONSÁG\nA Codex egy barátságos közösség a kreatív kifejezésre. Zéró toleranciát tartunk fenn:\n- Faji, etnikai hovatartozás, vallás, fogyatékosság, nem vagy szexuális irányultság céljára irányuló zaklatás, zaklatás, fenyegetés vagy gyűlöletbeszéd.\n- Doxxolás, személyes személyes adatok megosztása vagy más személyek vagy alkotók megszemélyesítése.\n\n2. SZELLEMI TULAJDON ÉS EREDETI MUNKA\n- A Codexen közzétett eredeti történetekre vonatkozó szellemi tulajdonjogainak 100%-a megmarad.\n- Szigorúan tilos a plágium, másolás, kifejezett engedély nélküli fordítás vagy szerzői joggal védett művek feltöltése.\n- A szerzői jogok ismételt megsértése a fiók végleges felfüggesztését és a tartalom eltávolítását eredményezi.\n\n3. ÉRETT ÉS ÉRZÉKENY TARTALOM\n- A felnőtteknek szóló témákat (erőszak, kifejezett romantika, pszichológiai thrillerek) tartalmazó történeteket közzétételkor megfelelően fel kell tüntetni a 18+ felnőtt címkével.\n- A címkézetlen nyílt vagy kiskorúakat károsító tartalmat azonnal véglegesen töröljük.\n\n4. MÉNYES HASZNÁLAT ÉS KÖZÖSSÉGI MAGATARTÁS\n- Ne küldjön spam üzenetet a promóciós linkeket vagy irreleváns tartalmat tartalmazó megjegyzésrészekre, vitalapokra vagy olvasólistára.\n- Szigorúan tilos az olvasási mutatók manipulálása, a szavazatok mesterséges növelése vagy a fiókok bottalása.';

  @override
  String get contactUsTitle => 'Kapcsolatfelvétel és Súgó';

  @override
  String get contactUsContent =>
      'SEGÍTSÉGRE SZÜKSÉGE VAGY KÉRDÉSE VAN? ITT VAGYUNK ÖNEK\n\n1. HIVATALOS TÁMOGATÁSI E-MAIL\nTechnikai segítség, fiókkal kapcsolatos kérdések, fizetéssel/pénztárcával kapcsolatos kérdések vagy általános visszajelzés:\n- E-mail: hello@codexstories.com\n- Tipikus válaszidő: 24-48 munkaórán belül.\n\n2. SZERZŐI ÉS ELLENŐRZÉSI TÁMOGATÁS\nHa Ön író, aki ellenőrzött jelvény státuszra, előfizetési bevételre vonatkozó partnerségre vagy szerződéssel kapcsolatos kérdésekre jelentkezik:\n- Tárgysor előtag: [Szerzői támogatás] vagy [Ellenőrzési kérelem]\n- Küldje el: hello@codexstories.com\n\n3. A SZERZŐI JOGI ÉS A DMCA ELTÁVOLÍTÁSÁRA\nHa úgy gondolja, hogy a Codexen található tartalom sérti az Ön szerzői jogait, kérjük, adja meg:\n- A szerzői joggal védett mű azonosítása.\n- A jogsértő anyag URL-je/linkje.\n- Tulajdonjog igazolása és elérhetőségei.\n- Küldje el a hello@codexstories.com tárggyal [DMCA közlemény].\n\n4. SZOCIÁLIS ÉS KÖZÖSSÉGI\nKövesse hivatalos csatornáinkat a platformfrissítésekért, az írási versenyekért és az olvasási kihívásokért.';

  @override
  String get legalDisclosureFullContent =>
      'JOGI INFORMÁCIÓK, PÉNZÉTELEZÉSI IRÁNYELV ÉS NYILATKOZAT\nUtolsó frissítés: 2026\n\n1. DIGITÁLIS ÉRMEGAZDASÁG\n- A Codexen belül vásárolt érmék virtuális alkalmazáson belüli áruk, amelyek kizárólag prémium fejezetek feloldására, tippek szerzőinek feloldására és exkluzív tartalmak elérésére szolgálnak.\n- A virtuális érmék nem tartalmaznak készpénz-egyenértéket, és nem téríthetők vissza vagy utalhatók át a platformon kívülre.\n\n2. ÍRÓK EREDMÉNYEI ÉS VISSZAVONÁSA\n- Azok az ellenőrzött írók, akik zárolt fejezetek, előfizetői bérletek és borravalók révén érméket keresnek, a Writer Walleton keresztül kérhetnek fiat kifizetéseket.\n- A kifizetési kérelmekre a minimális visszavonási küszöb, a normál feldolgozási ellenőrzés és a regionális adószabályok vonatkoznak.\n\n3. PLATFORMA DÍJ ÉS MŰKÖDÉSI KÖLTSÉGEK\n- A Codex fenntartja a szabványos platformdíjat, amely fedezi a szerverinfrastruktúrát, a felhőalapú adattárolást, a fizetésfeldolgozói jutalékokat és a szolgáltatások folyamatos karbantartását.\n\n4. A FELELŐSSÉG NYILATKOZATA\n- Minden felhasználó által generált történet, megjegyzés és megbeszélés kizárólag a megfelelő szerzők véleményét képviseli.\n- A Codex nem garantálja, hogy a szolgáltatás zavartalan vagy hibamentes lesz, de törekszik a maximális megbízhatóságra és adatintegritásra.';

  @override
  String get webGuestBannerText =>
      'Kérjük, jelentkezzen be, ha történeteket és fejezeteket szeretne olvasni a Codexről.';

  @override
  String get storyPricingSettings => 'Történetárak beállításai';

  @override
  String get manageStory => 'Kezelése';

  @override
  String get notificationsSeoDesc =>
      'Codex értesítési és visszajelzési központ.';

  @override
  String get notificationsSubtitle =>
      'A történeteihez kapcsolódó tevékenységek, olvasási interakciók és közösségi bejelentések';

  @override
  String get markAllReadSuccess => 'Minden értesítés olvasottként megjelölve.';

  @override
  String get supportAndFeedback => 'Támogatás és visszajelzés';

  @override
  String get noNotificationsYet => 'Még nincsenek értesítések.';

  @override
  String get contactCodexTeam => 'Lépjen kapcsolatba a Codex csapatával';

  @override
  String get contactCodexTeamDesc =>
      'Ossza meg velünk visszajelzését, funkcióötleteit vagy technikai problémáit.';

  @override
  String get feedbackSentSuccess =>
      'Visszajelzését sikeresen elküldtük. Köszönöm!';

  @override
  String get loginToViewNotifications =>
      'Jelentkezzen be az értesítések megtekintéséhez';

  @override
  String get leaderboardSeoDesc =>
      'Codex ranglista: Legjobb írók, felkapott művek és legaktívabb olvasók.';

  @override
  String get leaderboardSubtitle =>
      'Legjobb írók, felkapott művek és a Codex legaktívabb olvasói';

  @override
  String get metricReads => 'Olvas';

  @override
  String get liste => 'Lista';

  @override
  String get alinti => 'Idézet';

  @override
  String get kategorilerVeKanallar => 'Kategóriák és csatornák';

  @override
  String get tartismaBaslatAciklama =>
      'Ossza meg gondolatait a közösséggel, tegyen fel kérdéseket vagy vitassa meg elméleteit.';

  @override
  String get reklamKoduHtmlScript =>
      'Hirdetési kód (HTML / Script / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'gyorsan közzétenni';

  @override
  String get gundemdekiKonular => 'Felkapott témák';

  @override
  String get ilkTartismayiSenBaslat =>
      'Itt még nem nyitottak meg témákat. Legyen Ön az első, aki vitát indít!';

  @override
  String get etiketEkleHint =>
      'Adjon hozzá címkéket (pl. #fantasy, #characters)...';

  @override
  String get tartismaIcerigi => 'A vita tartalma';

  @override
  String get hikayeBagla => 'Csatolja a történetet';

  @override
  String get reklamKoduHint =>
      'Illessze be ide a <script>...</script> vagy az <ins class=\'adsbygoogle\'>...</ins> kódot';

  @override
  String get inceleDetay => 'Fedezze fel';

  @override
  String get sohbetlerdeAra => 'Keresés a chatekben...';

  @override
  String get bannerBaslik => 'Banner címe';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Lehetővé teszi a natív és szkripthirdetések elhelyezését a webhelyen.';

  @override
  String get saatOnce => 'órával ezelőtt';

  @override
  String get lutfenBirBaslikGirin => 'Kérjük, adjon meg egy címet';

  @override
  String get sponsorlu => 'Szponzorált';

  @override
  String get sponsorluIcerik => 'Szponzorált tartalom';

  @override
  String get gorsel => 'Kép';

  @override
  String get kanallardaAra => 'Keresés a csatornákban...';

  @override
  String get sen => 'Te';

  @override
  String get tartismaBasariylaOlusturuldu => 'A vita sikeresen megjelent!';

  @override
  String get oku => 'Olvassa el';

  @override
  String get tartismaIcerikHint => 'mik a gondolataid? Részleteket írj ide...';

  @override
  String get hikayeSec => 'Válasszon egy történetet';

  @override
  String get tartismaBasligiHint =>
      'Írj egy lenyűgöző címet, amely összefoglalja a fő témát...';

  @override
  String get sponsorluIcerikAciklama =>
      'Összegyűjtött ajánlások és kiadói közlemények közösségünk számára.';

  @override
  String get baglantiPanoyaKopyalandi => 'Link a vágólapra másolva!';

  @override
  String get haftaninYazarlari => 'A hét írói';

  @override
  String get egik => 'Dőlt';

  @override
  String get birHataOlustu => 'Hiba történt';

  @override
  String get teoriVeInceleme => 'Elmélet és áttekintés';

  @override
  String get yenile => 'Frissítés';

  @override
  String get gorselEkle => 'Kép hozzáadása elemre';

  @override
  String get ayarlarBasariylaKaydedildi => 'A beállítások sikeresen elmentve!';

  @override
  String get lutfenBirIcerikGirin => 'Kérjük, adja meg a beszélgetés tartalmát';

  @override
  String get yazarlarYukleniyor => 'Írók betöltése...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Egyéni szponzor/promóciós szalaghirdetés beállításai';

  @override
  String get sonucBulunamadi => 'Nincs találat';

  @override
  String get ornekBannerAciklama =>
      'pl.: Fedezze fel új fantasy sorozatunkat most!';

  @override
  String get yeniBirTartismaBaslat => 'Új beszélgetés indítása';

  @override
  String get iptal => 'Mégsem';

  @override
  String get dakikaOnce => 'percekkel ezelőtt';

  @override
  String get mesajlar => 'Üzenetek';

  @override
  String get toplulukKurallariKisa =>
      'Használjon tiszteletteljes nyelvezetet, figyelmeztessen a spoilerekre és tartsa tiszteletben a szerzői jogokat.';

  @override
  String get ornekBannerBaslik => 'pl.: A hét kiemelt könyve';

  @override
  String get birKanalSecin => 'Válasszon ki egy csatornát';

  @override
  String get reklamAyarlariniKaydet => 'Mentse el a hirdetésbeállításokat';

  @override
  String get bannerHedefBaglanti => 'Szalaghirdetés céllink (URL)';

  @override
  String get kanallar => 'Csatornák';

  @override
  String get reklamlariEtkinlestir => 'Engedélyezze a hirdetéseket';

  @override
  String get tartismaBasligi => 'A vita címe';

  @override
  String get kalin => 'Félkövér';

  @override
  String get hikayeAraHint => 'Keresés a történet címében vagy szerzőjében...';

  @override
  String get bagliHikaye => 'Mellékelt történet';

  @override
  String get yeniBirSohbetBaslatin =>
      'Keressen vagy használja az új üzenet gombot, hogy elkezdjen csevegni egy olvasóval vagy íróval.';

  @override
  String get tartismayiYayinla => 'Megbeszélés közzététele';

  @override
  String get profil => 'Profil';

  @override
  String get yazarlikTavsiyesi => 'Írási tanácsok';

  @override
  String get kod => 'kód';

  @override
  String get reklamYonetimi => 'Hirdetéskezelés';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Ossza meg gondolatait, elméleteit vagy kérdéseit a közösséggel...';

  @override
  String get reklamYonetimiAciklama =>
      'Konfigurálja a hirdetési és szponzori tereket a webhelyen.';

  @override
  String get toplulukKurallari => 'közösségi irányelvek';

  @override
  String get hikayeHakkinda => 'A Story-ról';

  @override
  String get bannerAciklama => 'Banner leírása';

  @override
  String get bannerGorselUrl => 'Szalaghirdetés kép URL-je';

  @override
  String get direktMesajlar => 'Közvetlen üzenetek';

  @override
  String get kesfet => 'Fedezze fel';

  @override
  String get birSohbetSecin => 'Válasszon egy csevegést';

  @override
  String get pulseSixtyLanguagesLiterature => 'Irodalom 60 nyelven';

  @override
  String get pulseAudioStoriesAndNarration => 'Hangos történetek és elbeszélés';

  @override
  String get pulseInteractiveAndCoAuthored => 'Interaktív és több szerzős';

  @override
  String get pulseWriterAndReaderClubs => 'Írói és olvasói klubok';

  @override
  String get appleSignInAdminTitle => 'Bejelentkezés Apple-lel';

  @override
  String get appleSignInAdminSubtitle =>
      'A Bejelentkezés Apple-lel lehetőség megjelenítése vagy elrejtése a webes és mobilos felhasználók számára.';

  @override
  String get secureAuthNote =>
      'Biztonságos és titkosított bejelentkezés • Az adatai védve vannak';

  @override
  String get kitapKulubu => 'Könyvklub';

  @override
  String get yazarlikTavsiyeleri => 'Írási tanácsok';

  @override
  String get karakterAnalizi => 'Karakterelemzés';

  @override
  String get evrenTasarimi => 'Világépítés';

  @override
  String get sesliHikayeler => 'Hangos történetek';

  @override
  String get codexUyesi => 'Codex tag';

  @override
  String get tartisma => 'Megbeszélés';

  @override
  String get tumAkis => 'Minden hírfolyam';

  @override
  String get populerVeTrend => 'Népszerű & Felkapott';

  @override
  String get benimBasliklarim => 'Saját témák';

  @override
  String get okur => 'Olvasó';

  @override
  String get anladim => 'ERTEM';

  @override
  String get baglantiyiKopyala => 'Hivatkozás másolása';

  @override
  String get tartisBaglantiKopyalandi =>
      'Beszélgetés hivatkozása vágólapra másolva!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Biztosan törölni szeretné ezt a hozzászólást?';

  @override
  String get yorumuSil => 'Hozzászólás törlése';

  @override
  String get userProfileNotFoundDesc =>
      'A keresett felhasználói profil nem létezik vagy törölve lett.';

  @override
  String get accountDeleted => 'Fiók törölve';

  @override
  String get accountDeletedDesc =>
      'Ez a felhasználó törölte fiókját, vagy a fiók már nem aktív.';

  @override
  String get yazaraAboneOl => 'Feliratkozás a szerzőre';

  @override
  String get jetonPaketleri => 'Érmecsomagok';

  @override
  String get codyBaglantisiKopyalandi =>
      'Cody\'s hivatkozás a vágólapra másolva!';

  @override
  String get seckinIcerik => 'Prémium tartalom';

  @override
  String get yazarProfilineGit => 'UGRÁS A PROFILRA';

  @override
  String get kayitliKitaplar => 'Mentett történetek';

  @override
  String get kutuphanemdeAraHint => 'Keresés a könyvtárban (cím, szerző)...';

  @override
  String get sonEklenenler => 'Nemrég hozzáadva';

  @override
  String get sonOkunanlar => 'Nemrég olvasott';

  @override
  String get dilVeBolge => 'Nyelv és régió';

  @override
  String get gorselIipucu => 'Képtipp';

  @override
  String get galeriyiAc => 'Galéria megnyitása';

  @override
  String get versiyon => 'Verzió';

  @override
  String get bugunKatildin => 'Ma csatlakozott';

  @override
  String get bugunKatildi => 'Ma csatlakozott';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Még nincs feliratkozása egyetlen szerzőre sem.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Feliratkozhat kedvenc szerzőire, hogy támogassa őket.';

  @override
  String get toplamAbonelik => 'Összes feliratkozás';

  @override
  String get sizeOzelAvantajlar => 'Az Ön exkluzív előnyei:';

  @override
  String get bolumOkundu => 'fejezet elolvasva';

  @override
  String get kararSorusu => 'Döntési kérdés';

  @override
  String get kararSorusuOrnek => 'pl. Sarah nyissa ki az ajtót?';

  @override
  String get henuzAbonenizBulunmuyor => 'Még nincsenek feliratkozói.';

  @override
  String get satinAlAction => 'VÁSÁRLÁS';

  @override
  String get tumunuSatinAl => 'Összes fejezet megvásárlása';

  @override
  String get tumBolumleriTekSeferdeAc =>
      'Az összes fejezet feloldása egyszerre';

  @override
  String get tumBolumlerAcildi => 'Minden fejezet feloldva! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'Az árak sikeresen frissítve! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Egyéni fejezet- és tömeges feloldási árak beállítása';

  @override
  String get yetersizBakiyeHata => 'Elégtelen egyenleg vagy hiba történt.';

  @override
  String get readAction => 'Olvasás';

  @override
  String get inceleAction => 'Megtekintés';

  @override
  String get yeniListeOlustur => 'Új lista létrehozása';

  @override
  String get koleksiyonOlusturuldu => 'Gyűjtemény létrehozva!';

  @override
  String get listeyiSil => 'Lista törlése';

  @override
  String get listeSilindi => 'Lista törölve.';

  @override
  String get inLibrary => 'Könyvtárban';

  @override
  String get addToLibrary => 'Hozzáadás a könyvtárhoz';

  @override
  String get harikaExclamation => 'Fantasztikus!';

  @override
  String get abonelereSunulanAvantajlar => 'Előnyök az előfizetőknek:';

  @override
  String get toplamAbone => 'Összes feliratkozó';

  @override
  String get communityNewsHeadline => 'Közösségi hírek';

  @override
  String get communityLiveBadge => 'ÉLŐ';

  @override
  String communityUserJoined(String name) {
    return '$name csatlakozott a Codexhez! Üdvözöljük! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name közzétette első könyvét: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name új történetet osztott meg: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return 'A(z) «$title» most a legnépszerűbbek között van! 🔥';
  }

  @override
  String get communityJustNow => 'Épp most';

  @override
  String get communityViewAction => 'Megtekintés';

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
  String get exploreSubtitle =>
      'Fedezz fel történeteket, világokat és szerzőket';

  @override
  String get popularGenres => 'Népszerű műfajok';

  @override
  String get genresCountSuffix => 'Műfajok';

  @override
  String get curatedBadge => 'Válogatott';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'TRENDING';

  @override
  String get storyCountUnit => 'mű';

  @override
  String get codexOriginalBadge => 'CODEX EREDETI';

  @override
  String get newReleases => 'Új megjelenések';

  @override
  String get popularAuthors => 'Népszerű szerzők';

  @override
  String get anonymousUser => 'Névtelen';

  @override
  String get newBadge => 'ÚJ';

  @override
  String get chapterDecisionPoll => 'FEJEZETVÉGI DÖNTÉSI SZAVAZÁS';

  @override
  String get pollClosed => 'Lezárult';

  @override
  String pollSubtitleDesc(int count) {
    return 'A szerző a legtöbb szavazatot kapott opció alapján írhatja a következő fejezetet • $count szavazat';
  }

  @override
  String pollVoteCount(int count) {
    return '$count szavazat';
  }

  @override
  String get endOfChapterPollTitle => 'Fejezetvégi döntési / jóslási szavazás';

  @override
  String get addEndOfChapterPoll => 'Fejezetvégi szavazás hozzáadása';

  @override
  String get endOfChapterPollDesc =>
      'Az olvasók a fejezet végén szavazhatnak a történet alakulására.';

  @override
  String get updateChapterAndPollDesc =>
      'Módosítások és szavazási beállítások frissítése.';

  @override
  String get pollBadge => 'Szavazás';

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
