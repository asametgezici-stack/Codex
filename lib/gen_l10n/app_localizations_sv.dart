// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appName => 'Codex';

  @override
  String get codyTitle => 'Codys';

  @override
  String get codySubtitle => 'Hitta nya berättelser genom att svepa';

  @override
  String get publish => 'Publicera';

  @override
  String get selectStoryOptional => '1. Välj berättelse (valfritt)';

  @override
  String get noStoryNeeded =>
      'Du behöver inte länka ditt inlägg till en berättelse.';

  @override
  String get independentPost => 'Oberoende post';

  @override
  String get selectColor => 'Välj Färg';

  @override
  String get sendMessage => 'Skicka som meddelande';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nJag upptäckte denna fantastiska Cody i Codex-appen! ✨\nLadda ner nu: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Skapa Cody';

  @override
  String get livePreview => 'LIVE FÖRHÅNG';

  @override
  String get quoteHint => 'Skriv ett slående citat här...';

  @override
  String get gradientPresets => 'Förinställningar för gradient';

  @override
  String get codySuccess => 'Cody har lagts till! 🎉';

  @override
  String get codyEmpty => 'Ingen Codys än.';

  @override
  String get saved => 'Sparad';

  @override
  String get savedTeasersSubtitle => 'Dina sparade inlägg';

  @override
  String get noSavedTeasers => 'Du har inte sparat några inlägg än.';

  @override
  String get readingList => 'LÄSLISTA';

  @override
  String get premiumMembership => 'Premiummedlemskap';

  @override
  String get premiumBenefit => 'Obegränsad läsning och skrivning';

  @override
  String get readingHistory => 'Läsa historia';

  @override
  String get coinStore => 'Myntaffär';

  @override
  String get dayMode => 'Dagläge';

  @override
  String get nightMode => 'Nattläge';

  @override
  String get helpSupport => 'Hjälp & Support';

  @override
  String get shareApp => 'Dela appen';

  @override
  String get viewProfile => 'Visa profil';

  @override
  String get shareAppText =>
      'Codex - Berättelseläs- och skrivplattform\n\nUpptäck tusentals berättelser, skriv dina egna!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Upptäck';

  @override
  String get noDiscoverContent => 'Inget innehåll att upptäcka ännu.';

  @override
  String sharedTeaser(String title) {
    return 'Delade en Cody: $title';
  }

  @override
  String sentTo(String name) {
    return 'Skickat till $name';
  }

  @override
  String get sendToFriend => 'Skicka till vän';

  @override
  String get searchFriend => 'Sök efter vänner...';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Avbryt';

  @override
  String get delete => 'Ta bort';

  @override
  String error(String errorMessage) {
    return 'Fel: $errorMessage';
  }

  @override
  String get loading => 'Laddar...';

  @override
  String get trendingStories => 'Trendiga berättelser 🔥';

  @override
  String get bestOfWeek => 'Veckans bästa';

  @override
  String get bestOfWeekDesc => 'Mest läst den här veckan';

  @override
  String get hiddenGems => 'Dolda pärlor';

  @override
  String get hiddenGemsDesc => 'Väntar på att bli upptäckt';

  @override
  String get shortAndSweet => 'Kort & söt';

  @override
  String get shortAndSweetDesc => 'Berättelser du kan avsluta på en gång';

  @override
  String get featuredCollections => 'Utvalda samlingar';

  @override
  String get freshAuthors => 'FÄRSKA FÖRFATTARE 🌟';

  @override
  String get waitingToBeDiscovered => 'VÄNTAR PÅ ATT BLI UPPTÄCKT 💎';

  @override
  String get whatsYourMood => 'Vad är ditt humör?';

  @override
  String get moodSad => 'Sorgligt';

  @override
  String get moodExciting => 'Spännande';

  @override
  String get moodRomantic => 'Romantisk';

  @override
  String get moodScary => 'Skrämmande';

  @override
  String get moodRelaxing => 'Avkopplande';

  @override
  String get moodMysterious => 'Mystiskt';

  @override
  String get moodFunny => 'Roligt';

  @override
  String get processing => 'Bearbetar...';

  @override
  String get save => 'Spara';

  @override
  String get update => 'Uppdatering';

  @override
  String get add => 'Lägg till';

  @override
  String get close => 'Stäng';

  @override
  String get send => 'Skicka';

  @override
  String get share => 'Dela';

  @override
  String get message => 'Meddelande';

  @override
  String get linkCopied => 'Länken har kopierats till urklipp';

  @override
  String get edit => 'Redigera';

  @override
  String get remove => 'Ta bort';

  @override
  String get unknown => 'Okänd';

  @override
  String get status => 'Status';

  @override
  String get reject => 'Avvisa';

  @override
  String get pay => 'Betala';

  @override
  String get price => 'Pris';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nej';

  @override
  String get all => 'Alla';

  @override
  String loginFailed(String error) {
    return 'Inloggning misslyckades: $error';
  }

  @override
  String generalError(String message) {
    return 'Allmänt fel: $message';
  }

  @override
  String get googleUser => 'Google-användare';

  @override
  String get defaultBioReader => 'Hej, jag är en ny läsare!';

  @override
  String get defaultBioWriter => 'Hej, jag är en ny författare!';

  @override
  String get fillAllFields => 'Vänligen fyll i alla fält.';

  @override
  String get ageRestrictionError =>
      'Du måste vara minst 13 år för att använda den här appen.';

  @override
  String get unknownError => 'Ett fel uppstod, försök igen.';

  @override
  String get login => 'Logga in';

  @override
  String get signup => 'Registrera dig';

  @override
  String get email => 'E-post';

  @override
  String get invalidEmail => 'Du angav en ogiltig e-postadress.';

  @override
  String get username => 'Användarnamn';

  @override
  String get usernameHint => 'Ex: bokmask';

  @override
  String get usernameLengthError => 'Minst 4 tecken.';

  @override
  String get usernameSpaceError => 'Kan inte innehålla mellanslag.';

  @override
  String get password => 'Lösenord';

  @override
  String get passwordLengthError => 'Minst 6 tecken.';

  @override
  String get gender => 'Kön';

  @override
  String get female => 'Kvinna';

  @override
  String get male => 'Hane';

  @override
  String get preferNotToSay => 'Föredrar att inte säga';

  @override
  String get birthDate => 'Födelsedatum';

  @override
  String get select => 'Välj';

  @override
  String get or => 'eller';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Har du inget konto? Registrera dig';

  @override
  String get haveAccountLogin => 'Har du redan ett konto? Logga in';

  @override
  String get oneLastStep => 'Ett sista steg! 🎉';

  @override
  String get completeInfoToContinue =>
      'Fyll i din information för att fortsätta.';

  @override
  String get chooseUsername => 'Välj Användarnamn';

  @override
  String get completeRegistration => 'Fullständig registrering';

  @override
  String get loginNeededTitle => 'Inloggning krävs';

  @override
  String get loginNeededSubtitle =>
      'Du måste logga in för att utföra denna åtgärd.';

  @override
  String get signInWithGoogle => 'Logga in med Google';

  @override
  String get signInWithApple => 'Logga in med Apple';

  @override
  String get otherLoginOptions => 'Andra inloggningsalternativ';

  @override
  String get writerPortal => 'SKRIVARPORTAL';

  @override
  String get continuingStories => 'PÅGÅENDE';

  @override
  String get completedStories => 'AVSLUTAD';

  @override
  String get saving => 'SPARA...';

  @override
  String get storyPublished => 'BERÄTTELSE PUBLICERAD!';

  @override
  String get draftCreated => 'UTKAST SKAPATS!';

  @override
  String get writeNewStory => 'SKRIV NY BERÄTTELSE';

  @override
  String get noCompletedStories => 'Du har inga färdiga berättelser än.';

  @override
  String get noStoriesYet => 'Du har inga berättelser än.';

  @override
  String get untitled => 'UTAN TITEL';

  @override
  String get draft => 'UTKAST';

  @override
  String get createNewStory => 'SKAPA NY STORY';

  @override
  String get create => 'SKAPA';

  @override
  String get selectCover => 'VÄLJ OMSLAG';

  @override
  String get storyTitleLabel => 'HISTORIETITEL';

  @override
  String get categoriesLabel => 'KATEGORIER (VÄLJ ENDAST 1)';

  @override
  String get selectCategory => 'VÄLJ KATEGORI';

  @override
  String get selectCategorySingle => 'VÄLJ KATEGORI (ENDAST 1)';

  @override
  String get heroes => 'HJÄLTAR';

  @override
  String get addCharacterName => 'LÄGG TILL KARAKTERENS NAMN';

  @override
  String get targetAudience => 'MÅLPUNK';

  @override
  String get adultLabel => 'VUXEN (18+)';

  @override
  String get descriptionIntro => 'BESKRIVNING / INTRO';

  @override
  String get writeIntroWithAI => 'Skriv intro med AI';

  @override
  String get summaryHint =>
      'Skriv ett intro eller en sammanfattning som lockar läsarna...';

  @override
  String get addTagHint => 'Lägg till tagg (tryck på Enter)';

  @override
  String get copyrights => 'COPYRIGHT';

  @override
  String get copyrightType => 'COPYRIGHT TYPE';

  @override
  String get allRightsReserved => 'Alla rättigheter reserverade';

  @override
  String get allRightsReservedDesc =>
      'Författaren äger alla rättigheter till detta verk. Ingen del av den får reproduceras utan tillstånd.';

  @override
  String get publicDomain => 'Allmän egendom';

  @override
  String get publicDomainDesc =>
      'Detta verk är fritt från upphovsrättsliga begränsningar. Vem som helst kan använda, ändra och distribuera den.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (Attribution)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Andra kan dela och anpassa detta arbete så länge de ger lämplig kredit till författaren.';

  @override
  String get creativeCommonsNonCommercial =>
      'Creative Commons (icke-kommersiell)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Andra kan dela och anpassa detta arbete endast för icke-kommersiella ändamål, med kredit.';

  @override
  String get copyrightAccept =>
      'Jag har läst upphovsrättsreglerna och jag godkänner att min berättelse är original.';

  @override
  String get aiRequirementWarning =>
      'Ange titel, kategori och minst en karaktär för AI.';

  @override
  String get aiGenerating => 'AI skriver storyintrot... 🤖';

  @override
  String get introCreated => 'Intro skapat! ✨';

  @override
  String get aiNoResponse => 'AI kunde inte svara.';

  @override
  String get draftManagement => 'FÖRSLAG FÖR HANTERING';

  @override
  String get published => 'PUBLICERAD';

  @override
  String get completed => 'AVSLUTAD';

  @override
  String get storyCompletedMsg =>
      'Berättelsen kommer att markeras som AVSLUTAD.\nDetta visar att historien är färdig och inga nya kapitel kommer.\n\nBerättelsen flyttas till fliken \"Slutförd\".';

  @override
  String get storyContinuingMsg =>
      'Berättelsen kommer att markeras som PÅGÅENDE och flyttas till fliken \"Pågående\".';

  @override
  String get completeStoryQuestion => 'Komplett berättelse?';

  @override
  String get continueStoryQuestion => 'Fortsätta berättelsen?';

  @override
  String get storyCompletedSuccess => 'Berättelsen avklarad! 🎉';

  @override
  String get storyReactivated => 'Berättelsen återaktiverad.';

  @override
  String get editStoryDetails => 'Redigera berättelsedetaljer';

  @override
  String get isStoryPaidQuestion => 'Kommer den här historien att betalas?';

  @override
  String get publishing => 'Publicerar...';

  @override
  String get storyPublishedSuccess => 'Berättelse publicerad!';

  @override
  String get chapterUpdated => 'Kapitel uppdaterat!';

  @override
  String get chapterAdded => 'Kapitel tillagt';

  @override
  String get wordCountBonus => '🌟 1000+ ord! Intjänade poäng.';

  @override
  String get chapterDeleted => 'Kapitel raderat.';

  @override
  String get deleteStoryQuestion => 'DELETE STORY?';

  @override
  String get deleteStoryWarning =>
      'Denna åtgärd kan inte ångras.\n\n- Berättelsen kommer att raderas från databasen.\n- Alla kapitel kommer att raderas.\n– Den kommer att tas bort från läsarnas bibliotek.\n\nÄr du säker?';

  @override
  String get yesDelete => 'Ja, ta bort';

  @override
  String get generalStats => 'ALLMÄN STATISTIK';

  @override
  String get totalWords => 'TOTALA ORD';

  @override
  String get totalComments => 'TOTALT KOMMENTARER';

  @override
  String get totalLikes => 'TOTALT GILLAR';

  @override
  String get readDuration => 'LÄSVARIGHET';

  @override
  String get chapterInteractionAnalysis => 'KAPITEL INTERAKTIONSANALYS';

  @override
  String get mostRatedChapter => 'MEST RATERADE KAPITEL';

  @override
  String get mostCommentedChapter => 'MEST KOMMENTERADE KAPITEL';

  @override
  String get scopeAnalysis => 'OMFATTNINGSANALYS';

  @override
  String get longestChapter => 'LÄNGSTA KAPITEL';

  @override
  String get shortestChapter => 'KORTASTE KAPITEL';

  @override
  String get noData => 'Inga data';

  @override
  String get noChaptersAdded => 'INGA KAPITEL TILLÄGGDE ÄN.';

  @override
  String get scheduled => 'SCHEMALAD';

  @override
  String get publishToAddChapters =>
      'PUBLICERA HISTORIA FÖRST FÖR ATT LÄGA TILL KAPITEL.';

  @override
  String get writeNewChapter => 'SKRIV NYTT KAPITEL';

  @override
  String get untitledChapter => 'Namnlöst kapitel';

  @override
  String get editorLoadError => 'Redaktörsladdningsfel';

  @override
  String get chapterUpper => 'KAPITEL';

  @override
  String get aiWriterAssistant => '✨ AI Writer Assistant';

  @override
  String get continueStory => 'Fortsätt berättelse';

  @override
  String get aiContinueDesc => 'Analyserar tidigare kapitel och fortsätter.';

  @override
  String get createDraftScene => 'Skapa utkast/scen';

  @override
  String get aiDraftDesc => 'Ge ämne och karaktärer, generera scen.';

  @override
  String get fixGrammar => 'Fixa grammatik och flöde';

  @override
  String get aiFixDesc => 'Redigerar den aktuella texten.';

  @override
  String get sceneCreator => 'Scenskapare';

  @override
  String get sceneTopic => 'Scenämne/händelse';

  @override
  String get sceneTopicHint => 'Ex: Ahmed hittar en gammal kista...';

  @override
  String get sceneCharacters => 'Karaktärer i scenen';

  @override
  String get sceneCharactersHint => 'Ex: Ahmed, Ayse...';

  @override
  String get aiReadingHistory => 'Läser tidigare kapitel och fortsätter... 📖';

  @override
  String get storyContinued => 'Sagan fortsatte! ✨';

  @override
  String get turkish => 'turkiska';

  @override
  String get english => 'engelska';

  @override
  String get russian => 'ryska';

  @override
  String get german => 'tyska';

  @override
  String get french => 'franska';

  @override
  String get spanish => 'spanska';

  @override
  String get italian => 'italienska';

  @override
  String get aiThinking => 'AI tänker... 🤖';

  @override
  String get added => 'Tillagd';

  @override
  String get aiResults => 'AI-resultat';

  @override
  String get publishingOptions => 'Publiceringsalternativ';

  @override
  String get publishNow => 'Publicera nu';

  @override
  String get publishNowDesc => 'Kapitel blir synligt direkt.';

  @override
  String get schedulePublish => 'Schemalägg Publicera';

  @override
  String get schedulePublishDesc => 'Bläddra för att välja datum och tid.';

  @override
  String get selectDate => 'Välj Datum';

  @override
  String get deleteChapter => 'Ta bort kapitel';

  @override
  String get deleteChapterConfirm =>
      'Är du säker på att du vill ta bort det här kapitlet?';

  @override
  String get draftSaved => 'Utkastet har sparats.';

  @override
  String get editChapter => 'Redigera kapitel';

  @override
  String get newChapter => 'Nytt kapitel';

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
      'Detta kommer att lägga till 50 användare och hundratals berättelser till databasen. Fortsätta?';

  @override
  String get seederSuccess => 'Testdata har skapats framgångsrikt!';

  @override
  String get fixingData => 'Fixar data... Vänta.';

  @override
  String get dataFixed => 'Data fixade framgångsrikt! Du kan söka nu.';

  @override
  String get logoUpdated => 'LOGO UPPDATERAD!';

  @override
  String get logoReset => 'ÅTERSTÄLL TILL STANDARDLOGO.';

  @override
  String get paymentSuccess => 'BETALNING Lyckad.';

  @override
  String get requestRejected => 'BEGÄRAN AVVISAD';

  @override
  String get userVerified => 'ANVÄNDARE VERIFIERAD! BLÅ FÄSTING GIFT.';

  @override
  String get featuredLimitError =>
      'DU KAN ENDAST LÄGG TILL 5 BÖCKER ATT VISAS.';

  @override
  String get addedToFeatured => 'BOK LÄGG TILL I SHOWCASE!';

  @override
  String get removedFromFeatured => 'BOK BORTtagen FRÅN SHOWCASE!';

  @override
  String get addNewPackage => 'LÄGG TILL NYTT PAKET';

  @override
  String get editPackage => 'REDIGERA PAKET';

  @override
  String get coinAmountHint => 'MYNTBELÖP (EX: 100)';

  @override
  String get priceHint => 'PRIS (TL) (EX: 39,99)';

  @override
  String get deleteConfirmation => 'Ta bort bekräftelse';

  @override
  String get packageDeleteWarning =>
      'DETTA PAKET KOMMER ATT BORTTAGAS FRÅN BUTIK.';

  @override
  String get adminPanel => 'ADMIN PANEL';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get sales => 'FÖRSÄLJNING';

  @override
  String get payments => 'BETALNINGAR';

  @override
  String get approvals => 'GODKÄNNANDEN';

  @override
  String get store => 'BUTIK';

  @override
  String get showcase => 'SHOWCASE';

  @override
  String get settings => 'INSTÄLLNINGAR';

  @override
  String get generalStatus => 'ALLMÄN STATUS';

  @override
  String get totalRevenue => 'TOTALA INTÄKTER';

  @override
  String get totalExpense => 'TOTAL KOSTNAD';

  @override
  String get netProfit => 'NETTOVINST';

  @override
  String get totalSales => 'TOTAL FÖRSÄLJNING';

  @override
  String get paidRequests => 'BETALDA FÖRFRÅGAN';

  @override
  String get databaseTools => 'DATABASVERKTYG';

  @override
  String get createTestData => 'SKAPA TESTDATA (50 ANVÄNDARE)';

  @override
  String get fixData => 'FIXA EXISTERANDE DATA (Lägg till sökord)';

  @override
  String get searchNameOrEmail => 'SÖK NAMN ELLER E-POST';

  @override
  String get noRecordFound => 'INGET REKORD HITTAT.';

  @override
  String get noRequests => 'INGA ÖVERKLARINGAR.';

  @override
  String get noPendingRequests => 'INGA VÄGANDE ÖVERKLARINGAR.';

  @override
  String get noEmail => 'INGEN E-POST';

  @override
  String get noPackagesAdd => 'INGA PAKET. LÄGG TILL (+)';

  @override
  String get codexCoin => 'CODEX MYNT';

  @override
  String get searchBookTitle => 'SÖK BOKTITEL...';

  @override
  String get bookNotFound => 'BOK HITTEN INTE.';

  @override
  String showcaseNumber(int number) {
    return 'Presentationsnummer: $number';
  }

  @override
  String get addToShowcase => 'LÄGG TILL I SHOWCASE';

  @override
  String get full5of5 => 'FULL (5/5)';

  @override
  String get appearanceLogo => 'UTSEENDE & LOGO';

  @override
  String get currentLogo => 'AKTUELL LOGO';

  @override
  String get uploadLogo => 'LADDA UPP LOGO';

  @override
  String get resetToDefault => 'ÅTERSTÄLL TILL STANDARD';

  @override
  String logoSize(int size) {
    return 'LOGOSTORLEK: ${size}px';
  }

  @override
  String get themeColors => 'TEMA FÄRGER';

  @override
  String get primaryColor => 'Primär färg';

  @override
  String get backgroundColor => 'BAKGRUNDSFÄRG';

  @override
  String get pickColor => 'Välj färg';

  @override
  String get editorsChoice => 'REDAKTÖRENS VAL';

  @override
  String get readNow => 'LÄS NU';

  @override
  String get storiesOfTheDay => 'DAGENS BERÄTTELSER 📅';

  @override
  String get completedStoriesSection => 'FÄRDDA BERÄTTELSER ✅';

  @override
  String get codexPicks => 'CODEX PICKS ✨';

  @override
  String get immersiveStories => 'IMMERSIVA BERÄTTELSER 😲';

  @override
  String get codexOriginals => 'CODEX ORIGINAL';

  @override
  String get popularTrend => 'POPULÄRT & TRENDANDE';

  @override
  String get browseCategories => 'BLÄDDRA KATEGORIER';

  @override
  String get homeTab => 'Hem';

  @override
  String get exploreTab => 'UTFORSKA';

  @override
  String get writeTab => 'Skriv';

  @override
  String get libraryTab => 'BIBLIOTEK';

  @override
  String get profileTab => 'PROFIL';

  @override
  String get codexAiEnabled => 'CODEX AI AKTIVERAD';

  @override
  String get aiRequirementTitle => '💡 Systemkrav';

  @override
  String get aiRequirementBody =>
      'Codex AI är en högpresterande intelligens som tillåter interaktion i realtid med berättelsekaraktärer. För bästa upplevelse rekommenderar vi följande specifikationer:';

  @override
  String get aiWarningRisk =>
      '⚠️ Varning: Enheter under kraven kan uppleva fördröjning eller oväntade krascher.';

  @override
  String get aiMinRam => '• Minst 4 GB RAM (6 GB+ rekommenderas)';

  @override
  String get aiGpuRequired => '• GPU med OpenCL-stöd';

  @override
  String get startAiChat => 'Starta AI Chat';

  @override
  String get writersOfWeek => 'VECKONS SKRIFTARE';

  @override
  String get mostActive => 'MEST AKTIVA';

  @override
  String get continueReading => 'FORTSÄTT LÄSA';

  @override
  String get whereYouLeftOff => 'Där du slutade';

  @override
  String get noStories => 'Inga historier än.';

  @override
  String get writersFlow => 'Writers\' Flow';

  @override
  String get storyDownloading => 'Berättelsen laddas ner...';

  @override
  String get downloadComplete => 'Nedladdningen är klar!';

  @override
  String get deleteConfirmationTitle => 'Ta bort?';

  @override
  String get deleteConfirmationBody =>
      'Den här historien kommer att raderas från din enhet.';

  @override
  String get downloadsDeleted => 'Nedladdningar raderade.';

  @override
  String get addedToLibrary => 'Lagt till i biblioteket!';

  @override
  String get removedFromLibrary => 'Borttagen från biblioteket.';

  @override
  String get offlineWarning =>
      'Inget internet och historien har inte laddats ner.';

  @override
  String get offlineSelectChapter => 'Offlineläge: Välj ett kapitel.';

  @override
  String get noChapters => 'Inga kapitel ännu.';

  @override
  String get chapter => 'Kapitel';

  @override
  String get chapters => 'Kapitel';

  @override
  String get chapterNotDownloaded => 'Det här kapitlet är inte nedladdat!';

  @override
  String get lockedChapter => 'Låst kapitel';

  @override
  String get lockedContentWarning =>
      'Detta är ett Codex Original-innehåll. Du måste låsa upp för att kunna läsa.';

  @override
  String get unlock => 'Lås upp';

  @override
  String get unlockCost => 'Kostnad: 5 mynt';

  @override
  String get chapterUnlockedEnjoy => 'Kapitel upplåst! Njuta.';

  @override
  String get insufficientCoins => 'Otillräckligt med mynt';

  @override
  String get insufficientCoinsBody =>
      'Du har inte tillräckligt med balans. Gå till butiken?';

  @override
  String get goToStore => 'Gå till butik';

  @override
  String get tipSent => 'Tips skickat!';

  @override
  String get supportAuthor => 'Supportförfattare';

  @override
  String get supportAuthorBody =>
      'Om du gillade den här historien kan du skicka mynt för att stödja författaren.';

  @override
  String get likes => 'Gillar';

  @override
  String get comments => 'Kommentarer';

  @override
  String get views => 'vyer';

  @override
  String get readingTime => 'min läst';

  @override
  String get offlineMode => 'Offlineläge';

  @override
  String get storyDownloadedOfflineMsg =>
      'Den här historien är nedladdad. Du kan börja läsa.';

  @override
  String get deleteOfflineData => 'Ta bort berättelse (offlinedata)';

  @override
  String get noInternetOrStoryNotFound =>
      'Inget internet eller berättelse hittades inte.';

  @override
  String get author => 'Författare';

  @override
  String get noSummary => 'Ingen sammanfattning.';

  @override
  String get summary => 'Sammanfattning';

  @override
  String get characters => 'Hjältar';

  @override
  String get adultWarning => 'VUXEN (18+)';

  @override
  String get general => 'Allmänt';

  @override
  String get copyrightUnknown => 'Upphovsrätt okänd';

  @override
  String get startReading => 'Börja läsa';

  @override
  String get youMayAlsoLike => 'Du kanske också gillar';

  @override
  String get cost5Coins => 'Kostnad: 5 mynt';

  @override
  String get chapterUnlockedMsg => 'Kapitel upplåst! Njuta.';

  @override
  String get tipSentMsg => 'Tips skickat!';

  @override
  String get downloadCompleteMsg => 'Nedladdningen är klar!';

  @override
  String get insufficientBalance => 'Otillräcklig balans';

  @override
  String get tipSentSuccess => 'TIPS SKICKADE! 🎉';

  @override
  String get chapterLockedTitle => 'Kapitel låst';

  @override
  String get chapterLockedDesc =>
      'Du måste låsa upp detta Codex Original-kapitel för att kunna läsa.';

  @override
  String get unlockWith5Coins => 'Lås upp med 5 mynt';

  @override
  String get addInlineComment => 'Lägg till inbyggd kommentar';

  @override
  String get commentedText => 'Kommenterad text:';

  @override
  String get yourComment => 'Din kommentar:';

  @override
  String get writeYourOpinion => 'Skriv din åsikt...';

  @override
  String get saveComment => 'Spara kommentar';

  @override
  String get inlineCommentSaved => 'Inbäddad kommentar sparad!';

  @override
  String get chapterComments => 'Kapitelkommentarer';

  @override
  String get inlineComments => 'Inline-kommentarer';

  @override
  String get beFirstToComment => 'Bli först med att kommentera!';

  @override
  String get noInlineComments =>
      'Inga inbäddade kommentarer än. Välj text för att lägga till en!';

  @override
  String get writeChapterComment => 'Skriv din kommentar...';

  @override
  String get commentSent => 'Kommentar skickad!';

  @override
  String get appearanceSettings => 'Utseendeinställningar';

  @override
  String get theme => 'Tema';

  @override
  String get dayTheme => 'dag';

  @override
  String get sepiaTheme => 'Sepia';

  @override
  String get nightTheme => 'Natt';

  @override
  String get fontSize => 'Teckenstorlek';

  @override
  String get fontType => 'Typsnitt';

  @override
  String get defaultFont => 'Standard';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Monospace';

  @override
  String get supportWriterTitle => 'STÖD SKRIVARE 🎁';

  @override
  String get supportWriterDesc => 'Skicka mynt för att tacka författaren.';

  @override
  String get editProfile => 'REDIGERA PROFIL';

  @override
  String get setProfilePic => 'Ställ in profilbild';

  @override
  String get setCoverPic => 'Ställ in omslagsbild';

  @override
  String get usernameError =>
      'Användarnamn måste bestå av minst 4 tecken och inga mellanslag.';

  @override
  String get basicInfo => 'GRUNDLÄGGANDE INFO';

  @override
  String get displayName => 'VISNINGENS NAMN';

  @override
  String get usernameLabel => 'ANVÄNDARNAMN';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'DETALJER';

  @override
  String get location => 'PLATS';

  @override
  String get birthDateLabel => 'FÖDELSEDATUM (DD-MM-ÅÅÅÅ)';

  @override
  String get writingStyle => 'Skrivstil';

  @override
  String get website => 'WEBBPLATS';

  @override
  String get favGenre => 'Favoritgenre';

  @override
  String get updateFullStory => 'Uppdatera hela historien';

  @override
  String get updated => 'Uppdaterad!';

  @override
  String get writerWallet => 'Writer Wallet 💰';

  @override
  String get pleaseLogin => 'Vänligen logga in.';

  @override
  String get walletNotFound => 'Plånboksdata hittades inte.';

  @override
  String get activateWallet => 'Aktivera Wallet';

  @override
  String get totalEarnings => 'Totala intäkter';

  @override
  String get earned => 'Förtjänt';

  @override
  String get commission => 'kommissionen';

  @override
  String get net => 'netto';

  @override
  String get withdrawMoney => 'Ta ut pengar';

  @override
  String get lastTransactions => 'Senaste transaktioner';

  @override
  String get noTransactions => 'Inga transaktioner ännu.';

  @override
  String get boughtChapter => 'köpte ett kapitel';

  @override
  String get withdrawalRequest => 'Uttagsbegäran';

  @override
  String withdrawableAmount(double amount) {
    return 'Uttagbart: $amount ₺';
  }

  @override
  String get fullName => 'Fullständigt namn';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Belopp (TL)';

  @override
  String get submitRequest => 'Skicka in förfrågan';

  @override
  String get requestReceived => 'Begäran om uttag mottagen!';

  @override
  String get newFollower => 'Ny följare 🎉';

  @override
  String get startedFollowingYou => 'började följa dig!';

  @override
  String get unfollow => 'AVFÖLJ';

  @override
  String get follow => 'Följ';

  @override
  String get weeklyRank => 'VECKORANK';

  @override
  String youAreRanked(int rank) {
    return 'DU ÄR RANKAD #$rank';
  }

  @override
  String get readingStats => 'LÄS STATISTIK';

  @override
  String get words => 'ORD';

  @override
  String get books => 'BÖCKER';

  @override
  String get points => 'POÄNG';

  @override
  String get streak => 'STREAK';

  @override
  String get badgeCollection => 'MÄRKEINSAMLING';

  @override
  String get favGenres => 'FAVORITGENRE';

  @override
  String get viewTable => 'SE TABELL';

  @override
  String get stories => 'BERÄTTELSER';

  @override
  String get boards => 'BRÄDER';

  @override
  String get achievements => 'RESULTAT';

  @override
  String get about => 'OM';

  @override
  String get addNewPhoto => 'LÄGG TILL NYTT FOTO';

  @override
  String get uploading => 'Laddar upp...';

  @override
  String get boardEmpty => 'BORDEN TOM';

  @override
  String get sharePhoto => 'DELA FOTO';

  @override
  String get writeDescription => 'Skriv beskrivning...';

  @override
  String get fastUploadStarted => 'Snabb uppladdning igång...';

  @override
  String get success => 'FRAMGÅNG!';

  @override
  String get deletePhotoWarning =>
      'Detta foto kommer att raderas permanent från din tavla.';

  @override
  String get photoDeleted => 'Fotot raderat.';

  @override
  String get wordHunter => 'ORDJÄGARE';

  @override
  String get chapterBeast => 'KAPITEL BEAST';

  @override
  String get masterWriter => 'MÄSTERSKRIFTARE';

  @override
  String get wordWizard => 'WORD WIZARD';

  @override
  String get commentator => 'KOMMENTARER';

  @override
  String get critic => 'KRITIKER';

  @override
  String get phenomenon => 'FENOMEN';

  @override
  String get explorer => 'UPPTÄCKARE';

  @override
  String get streakCatcher => 'STREAK FÅNGARE';

  @override
  String get librarian => 'BIBLIOTEKARE';

  @override
  String noStoriesInCat(String category) {
    return 'Inga berättelser i \'$category\'.';
  }

  @override
  String get messages => 'Meddelanden';

  @override
  String get noMessagesYet => 'Inga meddelanden än.';

  @override
  String get searchUser => 'Sök användare...';

  @override
  String get userNotFound => 'Användaren hittades inte';

  @override
  String get noChatHistory => 'Ingen historia. Säg hej! 👋';

  @override
  String get photoMessage => '📷 Foto';

  @override
  String get writeMessage => 'Skriv meddelande...';

  @override
  String get rooms => 'Rum';

  @override
  String get pinnedMessages => 'Fästa meddelanden';

  @override
  String slowModeHint(int count) {
    return 'Långsamt läge aktivt (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Meddelande i $roomName...';
  }

  @override
  String get searchMessagesHint => 'Sök i meddelanden...';

  @override
  String get channelType => 'Kanaltyp';

  @override
  String get generalChannel => 'Allmänt (alla kan göra inlägg)';

  @override
  String get announcementChannel => 'Annonseringskanal';

  @override
  String get onlyAdminsCanPost => 'Endast administratörer kan göra inlägg.';

  @override
  String get channelName => 'Kanalnamn';

  @override
  String get readingBuddy => 'Läskompis';

  @override
  String get matchModeClosed => 'Matchläge stängt';

  @override
  String get matchModeDesc =>
      'Aktivera matchningssystem för att träffa människor som läser samma böcker som du.\n\nDina foton och intressen kommer att fungera som ditt kort.';

  @override
  String get startMatching => 'Börja matcha';

  @override
  String get whoAreYouLookingFor => 'Vem letar du efter?';

  @override
  String get everyone => 'Alla';

  @override
  String get matchFound => '🔥 MATCH HITTAD!';

  @override
  String matchedWith(String name) {
    return 'Du matchade med $name!';
  }

  @override
  String get startChattingDesc => 'Du kan börja chatta på skärmen Meddelanden.';

  @override
  String get keepSwiping => 'Fortsätt svepa';

  @override
  String get writeMessageBtn => 'Skriv meddelande';

  @override
  String get noOneLeft => 'Inga matcher kvar just nu.';

  @override
  String noOneInCat(String category) {
    return 'Ingen hittades i $category.';
  }

  @override
  String get resetHistoryRetry => 'Återställ historik och försök igen';

  @override
  String get sameBookReason => 'Läser samma bok 📖';

  @override
  String get commonInterestsReason => 'Gemensamma intressen 🎭';

  @override
  String get discoverNewReason => 'Upptäck någon ny 👋';

  @override
  String get myLibrary => 'MITT BIBLIOTEK';

  @override
  String get downloads => 'NEDLADDNINGAR';

  @override
  String get libraryEmpty =>
      'Biblioteket är tomt.\nLägg till berättelser från Utforska!';

  @override
  String get downloadsEmpty =>
      'Inga nedladdningar.\nDu kan ladda ner från berättelseinformation.';

  @override
  String get deletingAllNotifications => 'Tar bort alla aviseringar...';

  @override
  String get noNotificationsToDelete => 'Inga aviseringar att radera.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count aviseringar raderade.';
  }

  @override
  String deleteError(String error) {
    return 'Fel vid borttagning av: $error';
  }

  @override
  String get notifications => 'Aviseringar';

  @override
  String get deleteAllConfirm => 'Ta bort alla';

  @override
  String get deleteAllWarning =>
      'Alla aviseringar kommer att raderas. Är du säker?';

  @override
  String get profileInfoMissing =>
      'Profilinformation saknas. Aviseringsregistreringsfel.';

  @override
  String get noNotifications => 'Inga aviseringar än.';

  @override
  String get newChapterPrefix => 'Nytt kapitel:';

  @override
  String get newInlineCommentTitle => 'Ny inlinekommentar 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name kommenterade ditt val.';
  }

  @override
  String get deleteAccountWarning =>
      'Om du loggar in inom 30 dagar kan du återställa ditt konto.\nEfter 30 dagar kommer all data att raderas PERMANENT.';

  @override
  String get continueBtn => 'FORTSÄTT';

  @override
  String get securityCheck => 'SÄKERHETSKONTROLL';

  @override
  String get enterPasswordConfirm => 'Ange lösenord för att bekräfta.';

  @override
  String get verificationRequest => 'VERIFIKATIONSBEGÄRAN';

  @override
  String get verificationRequestDesc =>
      'Bekräftar du att ditt konto är original och anmärkningsvärt?\n\nEn begäran kommer att skapas i adminpanelen.';

  @override
  String get submitApplication => 'SKICKA ANSÖKAN';

  @override
  String get applicationSent => 'Ansökan har skickats!';

  @override
  String get verifiedAccount => 'VERIFIERAD KONTO';

  @override
  String get applicationUnderReview => 'ANSÖKAN UNDER GRANSKNING';

  @override
  String get requestVerification => 'BEGÄR VERIFIKATION';

  @override
  String get account => 'KONTO';

  @override
  String get logout => 'LOGGA UT';

  @override
  String get codexStore => 'Codex Store 💎';

  @override
  String get webPaymentNotSupported => 'Webbbetalning stöds inte';

  @override
  String get useMobileForCoins =>
      'Använd vår mobilapp för att köpa mynt eller titta på annonser.';

  @override
  String get paymentFailed => 'Betalningen misslyckades.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Framgång! $amount Mynt laddade.';
  }

  @override
  String get freeCoin => 'Gratis mynt';

  @override
  String get watchAdEarnCoin => 'Titta på annonsen, tjäna 1 mynt!';

  @override
  String get watch => 'SE';

  @override
  String get googlePlayPackages => 'Google Play-paket';

  @override
  String get appStorePackages => 'App Store-paket';

  @override
  String get productNotFound => 'Produkten hittades inte.';

  @override
  String get storeConnectionFailed => 'Butiksanslutningen misslyckades.';

  @override
  String get leaderboard => 'Leaderboard 🏆';

  @override
  String get metricWord => 'Ord';

  @override
  String get metricRating => 'Betyg';

  @override
  String get metricFollower => 'Följare';

  @override
  String shareImageText(String url) {
    return 'Kolla in det här på Codex-appen: $url';
  }

  @override
  String get ended => 'AVSLUTAD';

  @override
  String get continueReadingBtn => 'Fortsätt läsa';

  @override
  String get newMatchGreeting => 'Det är en match! Säg hej 👋';

  @override
  String get ongoing => 'Pågår';

  @override
  String get newStory => 'Ny berättelse';

  @override
  String get categorySelectLabel => 'Kategorival';

  @override
  String get youngAdult => 'Ung vuxen';

  @override
  String get newAdult => 'Ny vuxen';

  @override
  String get adult => 'Vuxen';

  @override
  String get createStoryTitle => 'Skapa berättelse';

  @override
  String get createButton => 'Skapa';

  @override
  String get coverSelect => 'Välj Omslag';

  @override
  String get pickCategory => 'Välj kategori';

  @override
  String get addCharacterLabel => 'Lägg till karaktär';

  @override
  String get targetAudienceLabel => 'Målgrupp';

  @override
  String get descriptionIntroLabel => 'Intro / Beskrivning';

  @override
  String get aiIntroButton => 'Skriv intro med AI';

  @override
  String get introHint => 'Presentera din berättelse kort...';

  @override
  String get addTagLabel => 'Lägg till tagg';

  @override
  String get copyrightsLabel => 'Upphovsrätt';

  @override
  String get copyrightTypeLabel => 'Upphovsrättstyp';

  @override
  String get copyrightAcceptLabel => 'Jag accepterar upphovsrätt och regler.';

  @override
  String get searchHint => 'Sök bok, ämne eller tagg...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Sök i $categoryName...';
  }

  @override
  String get works => 'Fungerar';

  @override
  String get woman => 'Kvinna';

  @override
  String get man => 'Man';

  @override
  String get startChatting => 'Börja chatta';

  @override
  String get matchScreenTitle => 'Matchskärm';

  @override
  String get filter => 'Filtrera';

  @override
  String get noMatchesLeft => 'Inga matchningar kvar';

  @override
  String noMatchesFilter(String gender) {
    return 'Inga matchningar i $gender';
  }

  @override
  String get resetHistory => 'Återställ historik';

  @override
  String get notSpecified => 'Ej specificerat';

  @override
  String get catAction => 'Åtgärd';

  @override
  String get catSciFi => 'Sci-Fi';

  @override
  String get catDystopia => 'Dystopisk';

  @override
  String get catFantasy => 'Fantasy';

  @override
  String get catTeen => 'Teen Fiction';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Thriller';

  @override
  String get catMystery => 'Mysterium';

  @override
  String get catHorror => 'Skräck';

  @override
  String get catWerewolf => 'Varulv';

  @override
  String get catNonFiction => 'Facklitteratur';

  @override
  String get catHumor => 'Humor';

  @override
  String get catParanormal => 'paranormala';

  @override
  String get catRomance => 'Romantik';

  @override
  String get catSpiritual => 'Andligt';

  @override
  String get catPoetry => 'Poesi';

  @override
  String get catHistorical => 'Historisk skönlitteratur';

  @override
  String get catVampire => 'Vampyr';

  @override
  String get catLiterary => 'Litterär skönlitteratur';

  @override
  String get catFanfic => 'Fanfic';

  @override
  String get catDrama => 'Drama';

  @override
  String get catFuturistic => 'Futuristisk';

  @override
  String get catClassics => 'Klassiker';

  @override
  String get catBiography => 'Biografi';

  @override
  String get catPhilosophy => 'Filosofi';

  @override
  String get catNovella => 'novell';

  @override
  String get cantStopReading => 'Kan inte sluta läsa';

  @override
  String get home => 'Hem';

  @override
  String get explore => 'Utforska';

  @override
  String get write => 'Skriv';

  @override
  String get library => 'Bibliotek';

  @override
  String get profile => 'Profil';

  @override
  String get writersOfTheWeek => 'Veckans författare';

  @override
  String get downloaded => 'Nedladdat';

  @override
  String get emptyLibrary =>
      'Biblioteket är tomt. Lägg till nya berättelser från Utforska.';

  @override
  String get emptyDownloads => 'Inga berättelser har laddats ner ännu.';

  @override
  String get sendTip => 'Skicka tips';

  @override
  String get profileTitle => 'Profil';

  @override
  String get followers => 'följare';

  @override
  String get following => 'Följer';

  @override
  String get readingLists => 'SAMLINGAR';

  @override
  String get aboutMe => 'Om mig';

  @override
  String get joined => 'Anslöt sig';

  @override
  String get logOut => 'LOGGA UT';

  @override
  String get deleteAccount => 'Ta bort konto';

  @override
  String get noWorksYet => 'Inga verk har delats ännu.';

  @override
  String get noReadingLists => 'Inga läslistor har skapats ännu.';

  @override
  String get editProfileTitle => 'Redigera profil';

  @override
  String get changeProfilePhoto => 'Ändra profilfoto';

  @override
  String get changeCoverPhoto => 'Byt omslagsfoto';

  @override
  String get enterUsername => 'Ange användarnamn';

  @override
  String get bioHint => 'Beskriv dig själv kort...';

  @override
  String get websiteHint => 'Webbplats eller länk till sociala medier';

  @override
  String get locationHint => 'Stad, land';

  @override
  String get saveChanges => 'Spara ändringar';

  @override
  String get profileUpdated => 'Profilen har uppdaterats!';

  @override
  String get uploadingImage => 'Laddar upp bild...';

  @override
  String get imageUploadError => 'Det gick inte att ladda upp bilden.';

  @override
  String get enterValidUrl => 'Ange en giltig URL.';

  @override
  String get createdBoards => 'Skapade anslagstavlor';

  @override
  String get earnedBadges => 'Förtjänade märken';

  @override
  String get totalPoints => 'Totalt antal poäng';

  @override
  String get userBio => 'Användarbio';

  @override
  String get noBadgesYet => 'Inga märken intjänade ännu.';

  @override
  String get supportButton => 'Support';

  @override
  String get sendGift => 'Skicka present';

  @override
  String get gift => 'Gåva';

  @override
  String get supportConfirmTitle => 'Supportförfattare';

  @override
  String get supportConfirmMsg =>
      'Vill du skicka mynt för att stödja den här historien?';

  @override
  String get giftSentThanks => 'Tack för ditt stöd! 🎁';

  @override
  String get onlineStatus => 'Online';

  @override
  String get offlineStatus => 'Offline';

  @override
  String get typingStatus => 'Skriver...';

  @override
  String lastSeen(String time) {
    return 'Senast sett: $time';
  }

  @override
  String get typeSomething => 'Skriv något...';

  @override
  String get deleteChatTitle => 'Ta bort chatt';

  @override
  String get deleteChatConfirm =>
      'Den här chatten kommer att raderas permanent. Är du säker?';

  @override
  String get blockUserTitle => 'Blockera användare';

  @override
  String get blockUserConfirm =>
      'Är du säker på att du vill blockera den här användaren?';

  @override
  String get muteNotifications => 'Stäng av aviseringar';

  @override
  String get unmuteNotifications => 'Slå på ljudet för aviseringar';

  @override
  String get yesterday => 'Igår';

  @override
  String get audioMessage => 'Ljudmeddelande';

  @override
  String get videoMessage => 'video';

  @override
  String get fileMessage => 'Arkiv';

  @override
  String get markAllRead => 'Markera alla som lästa';

  @override
  String get clearAll => 'Rensa alla';

  @override
  String get notificationSettings => 'Aviseringsinställningar';

  @override
  String newFollowerNotif(String name) {
    return '$name började följa dig.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name gillade din berättelse: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name kommenterade din berättelse.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Nytt kapitel';
  }

  @override
  String get systemMessage => 'Systemmeddelande';

  @override
  String get earlier => 'Tidigare';

  @override
  String get newNotif => 'Nytt';

  @override
  String get monthlyRank => 'Månadsrankning';

  @override
  String get allTimeRank => 'Hela tiden';

  @override
  String get topWriters => 'Toppförfattare';

  @override
  String get topReaders => 'Toppläsare';

  @override
  String get rankColumn => 'Rank';

  @override
  String get scoreColumn => 'Betyg';

  @override
  String get userColumn => 'Användare';

  @override
  String get retention => 'Retention';

  @override
  String get audience => 'Publik';

  @override
  String get avgReadingTime => 'Genomsnittlig Lästid';

  @override
  String get readerRetention => 'Retention av läsare';

  @override
  String get ageGroups => 'Åldersgrupper';

  @override
  String get dailyReadsTitle => 'Dagliga läsningar (senaste 14 dagarna)';

  @override
  String get noDailyData => 'Inga dagliga uppgifter ännu.';

  @override
  String get dailyDataDesc =>
      'Du kommer att se en datumbaserad graf här när läsningen börjar.';

  @override
  String get noReadingData => 'Inga läsdata ännu.';

  @override
  String get readingDataDesc => 'Grafen visas när läsarna läser kapitlen.';

  @override
  String get realReadingStats => 'Verklig lässtatistik per kapitel';

  @override
  String get noAudienceData => 'Inte tillräckligt med publikdata.';

  @override
  String get audienceDataDesc => 'Data kommer att visas när publiken växer.';

  @override
  String get writerSubscription => 'Författarprenumeration';

  @override
  String get subscribe => 'PRENUMERERA';

  @override
  String get subscribed => 'Prenumererade';

  @override
  String subscriptionInfo(int amount) {
    return 'Prenumeration: $amount Mynt / Månad';
  }

  @override
  String get subscribeConfirm => 'Vill du prenumerera?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Stöd författaren $name genom att prenumerera varje månad.\n\nKostnad: $name Mynt';
  }

  @override
  String get insufficientCoinsSub => 'Otillräcklig balans. Gå till butiken?';

  @override
  String get subscriptionSuccess => 'Prenumererade framgångsrikt!';

  @override
  String get subscriptionRevenue => 'Dra nytta av intäktsfördelar';

  @override
  String get shareQuote => 'Dela citat';

  @override
  String get shareAsImage => 'Dela som bild';

  @override
  String get shareOnInstagram => 'Dela';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Citat från $storyTitle...';
  }

  @override
  String get codexOriginal => 'CODEX ORIGINAL';

  @override
  String get subscriptionApply => 'Ansökan om abonnentförfattare';

  @override
  String get subscriptionActive => 'Prenumeration aktiv';

  @override
  String get subscriptionPending => 'Prenumerationsansökan väntar';

  @override
  String get subscriptionDialogTitle => 'ANSÖKAN FÖR PRENUMERATION';

  @override
  String get subscriptionRequirementMsg =>
      'För att tjäna intäkter och öppna prenumerationer måste du uppfylla:';

  @override
  String get subscriptionRequirement1 => 'Publicera minst 1 bok';

  @override
  String get subscriptionRequirement2 => 'Totalt 10 000 läsningar';

  @override
  String get verificationRequirement3 => '1 000 följare';

  @override
  String get verificationRequirementMsg =>
      'För Verified Badge (Blue Tick) måste du uppfylla:';

  @override
  String get verificationApply => 'Applikation för kontoverifiering';

  @override
  String get verificationPending => 'Verifieringsansökan väntar';

  @override
  String get verificationActive => 'Verifierat konto';

  @override
  String get sendApplication => 'SKICKA ANSÖKAN';

  @override
  String get cleanupFeatured => 'RENGÖRING OGILTIGA ANMÄRKNINGAR';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Rensade $count ogiltiga poster.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Prenumerera på $name!';
  }

  @override
  String get subscribeBenefit =>
      'Få tillgång till exklusivt innehåll och stöd din författare.';

  @override
  String get startSubscription => 'STARTA PRENUMERATION';

  @override
  String get searchPlaceholder => 'Sök bok eller författare...';

  @override
  String get noResultsFound => 'Inga resultat hittades';

  @override
  String get offlineSyncError => 'Synkronisering av offlinedata misslyckades.';

  @override
  String get minWithdrawLimit => 'Minsta uttagsgräns';

  @override
  String get minWithdrawLimitShort => 'Min. Dra tillbaka';

  @override
  String get insufficientLimit => 'Otillräcklig gräns';

  @override
  String get giftAndSales => 'Gåvor & Kapitelförsäljning';

  @override
  String get subscriptionEarnings => 'Prenumerationsintäkter';

  @override
  String get grossEarnings => 'Bruttointäkter:';

  @override
  String get deductionRate => 'Avdragssats:';

  @override
  String get netEarnings => 'Nettointäkter:';

  @override
  String get subscriptionIncome => 'Prenumerationsinkomst';

  @override
  String get chapterSaleIncome => 'Kapitel Försäljningsinkomst';

  @override
  String get unknownReader => 'Okänd läsare';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / Wallet ID';

  @override
  String get sponsoredAd => 'Sponsrad annons';

  @override
  String get adDescription => 'Ta bort annonser genom att skaffa Premium!';

  @override
  String get lookNow => 'Kontrollera nu';

  @override
  String crossedPathMsg(String roadName) {
    return 'Du korsade vägar vid $roadName';
  }

  @override
  String get reportUser => 'Rapportera användare';

  @override
  String get reportReasonDesc => 'Ange din anledning:';

  @override
  String get reason => 'Anledning...';

  @override
  String get userUnblocked => 'Användare avblockerad.';

  @override
  String get youBlockedThisUser =>
      'Du blockerade den här användaren. Kan inte skicka meddelande.';

  @override
  String get editMessage => 'Redigera';

  @override
  String get deleteMessage => 'Ta bort meddelande';

  @override
  String get replyMessage => 'Svara';

  @override
  String get messageDeleted => 'Detta meddelande raderades';

  @override
  String get messageEdited => '(redigerad)';

  @override
  String get you => 'Du';

  @override
  String get privacyPolicyTitle => 'Sekretesspolicy';

  @override
  String get termsOfUseTitle => 'Användarvillkor';

  @override
  String get privacyPolicyContent =>
      'SEKRETESSPOLICY OCH DATASKYDD\nSenast uppdaterad: 27 december 2025\n\n1. INTRODUKTION\nCodex (\"Ansökan\", \"Vi\"), har åtagit sig att skydda våra användares integritet (\"Användare\", \"Du\"). Denna integritetspolicy förklarar i detalj hur dina personuppgifter samlas in, behandlas, lagras och delas när du använder vår mobilapplikation.\n\n2. DATA INSAMLADE\nFör att tillhandahålla och förbättra våra tjänster samlar vi in följande typer av data:\n\nA. Information du tillhandahåller:\n• Kontoinformation: E-postadress, Användarnamn, Lösenord (krypterat) och profilbild som angavs under registreringen.\n• Användarinnehåll (UGC): Skrivna berättelser, böcker, kapitelinnehåll, kommentarer, infogade kommentarer och läslistor skapade.\n• Kommunikation: Korrespondens med vårt supportteam.\n\nB. Automatiskt insamlad information:\n• Enhetsinformation: Enhetsmodell, operativsystemversion, unika enhetsidentifierare (enhets-ID), IP-adress.\n• Användningsdata: Lästid, visade sidor, klick, interaktioner och navigeringshistorik i appen.\n• Platsdata: Allmän platsdata (lands-/stadsnivå) kan användas för analyser (ingen exakt GPS-spårning).\n\n3. SYFTE MED DATAANVÄNDNING\nVi använder den insamlade informationen för följande ändamål:\n• Tjänsteförsörjning: För att tillhandahålla kärnfunktioner (läsa/skriva berättelser).\n• Personalisering: För att rekommendera böcker som passar dina intressen och visa relevanta annonser.\n• Säkerhet: För att förhindra bedrägeri, blockera skräppostinnehåll och säker kontoåtkomst.\n• Analys: För att mäta applikationsprestanda och fixa buggar.\n• Juridiska skyldigheter: Att svara på juridiska förfrågningar.\n\n4. TREDJE PARTS TJÄNSTER OCH DELNING\nDina data kan delas med följande betrodda tredjepartstjänsteleverantörer för applikationsdrift:\n\n• Google Firebase:\n  - Autentisering: För säker identitetsautentisering.\n  - Firestore & Storage: För att lagra dina data och bilder i molnet.\n  - Analytics: För att anonymt analysera användningsstatistik.\n  - Crashlytics: För att undersöka programkraschrapporter.\n\n• Google AdMob:\n  - Använder enhetsidentifierare (reklam-ID) för att visa personliga annonser i appen.\n\n5. DATASÄKERHET\nDina data skyddas av branschstandardiserade säkerhetsprotokoll (SSL/TLS-kryptering) och lagras på säkra Firebase-servrar. Ingen överföring över internet kan dock garanteras 100 % säker.\n\n6. BARNENS INTEGRITET\nVår applikation är inte avsedd för barn under 13. Om vi upptäcker att vi medvetet har samlat in personuppgifter från ett barn under 13 år kommer vi att radera dem omedelbart.\n\n7. RADERING AV DATA (RADERA KONTO)\nAnvändare kan permanent radera sitt konto och alla personliga uppgifter när som helst genom att använda alternativet \"Ta bort konto\" i Inställningar. Raderingsprocessen är oåterkallelig och allt innehåll (berättelser, kommentarer) tas bort från databasen eller anonymiseras.\n\n8. KONTAKTA OSS\nOm du har frågor om denna policy, vänligen kontakta oss:\nE-post: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'ANVÄNDARVILLKOR (EULA)\nSenast uppdaterad: 27 december 2025\n\n1. PARTER OCH ACCEPT\nDessa användarvillkor är ett bindande avtal mellan alla som laddar ner och använder Codex-applikationen (\"Användare\") och Codex (\"Företaget\"). Genom att använda applikationen godkänner du dessa villkor.\n\n2. KONTOSÄKERHET\n• Användare är personligen ansvariga för deras kontosäkerhet.\n• Lösenordsdelning är strängt förbjudet.\n• Det är inte tillåtet att skapa konton för andras räkning eller identitetsstöld.\n\n3. INNEHÅLLSPOLICY OCH ANVÄNDARUPPFÖRANDE (UGC)\nCodex tillåter användare att producera innehåll. Följande åtgärder är STÄNGT FÖRBJUDNA och kommer att resultera i permanent uppsägning av kontot (förbud):\n\nA. Förbjudet innehåll:\n• Hatretorik: Diskriminering och förolämpning baserad på ras, religion, kön, sexuell läggning eller etniskt ursprung.\n• Våld och mobbning: Hot, trakasserier, uppmuntran till självmord eller texter som innehåller extremt våld.\n• Pornografi: Explicit sexuellt material och allt innehåll som involverar barnmisshandel.\n• Illegal verksamhet: narkotikahandel, vapenförsäljning eller uppvigling till brott.\n\nB. Spam och manipulation:\n• Upprepade kommentarer, falska läsräkningar eller systemmanipulation.\n\n4. IMMATERIELL EGENDOM OCH COPYRIGHT\n• Författarrättigheter: Upphovsrätten till berättelser och böcker skrivna på Codex TILLHÖR DIG 100 %. Codex hävdar inget ägande över ditt arbete.\n• Licensbeviljande: Genom att ladda upp innehåll till appen ger du Codex en världsomspännande, royaltyfri licens för att visa, publicera, marknadsföra och lagra detta innehåll i appen.\n• Upphovsrättsintrång: Det är förbjudet att kopiera en annan persons verk utan tillstånd (plagiat). Innehåll som gör intrång kommer att tas bort och återkommande brottslingars konton kommer att stängas.\n\n5. PRENUMERATION & VIRTUELLA PRODUKTER (MYNT)\n• Myntsystem: \"Mynt\" köpta i appen är virtuella produkter och inte riktig valuta.\n• Återbetalningspolicy: På grund av digitala varors natur är myntköp ej återbetalningsbara.\n• Intäktsmodell: Författare kan begära utbetalningar som tjänats in genom prenumerationssystemet inom de regler och trösklar som anges av Codex.\n\n6. DISCLAIMER\nAnsökan tillhandahålls \"I BEFINTLIGT SKICK\". Codex garanterar inte oavbruten eller felfri drift eller dataskydd mot alla förluster. Codex är inte ansvarigt för användardelat innehåll.\n\n7. ÄNDRINGAR\nCodex förbehåller sig rätten att uppdatera dessa villkor när som helst. Större ändringar kommer att meddelas i ansökan.';

  @override
  String get genreTraveler => 'Genreresenärer';

  @override
  String get marathonRunner => 'Maratonlöpare';

  @override
  String get speedReader => 'Speed Reader';

  @override
  String get libraryWorm => 'Biblioteksmask';

  @override
  String get loyalReader => 'Lojal läsare';

  @override
  String get consistencyKing => 'Konsistens Kungl';

  @override
  String get bestSeller => 'Bästsäljare';

  @override
  String get lordOfWords => 'Ordens Herre';

  @override
  String get firstStep => 'Första steget';

  @override
  String get sharer => 'Delare';

  @override
  String get patron => 'Beskyddare';

  @override
  String get founder => 'Grundare medlem';

  @override
  String get level => 'Nivå';

  @override
  String get locked => 'LÅST';

  @override
  String get writersOfTheDay => 'Dagens författare';

  @override
  String get noCommentsYet => 'Inga kommentarer än.';

  @override
  String get storyWorld => 'Story World';

  @override
  String get exploreStoryWorld => 'Utforska Story World';

  @override
  String get worldAndGlossary => 'Värld & Ordlista';

  @override
  String get timeline => 'Tidslinje';

  @override
  String get addCharacter => 'Lägg till karaktär';

  @override
  String get editCharacter => 'Redigera karaktär';

  @override
  String get charNameLabel => 'Namn';

  @override
  String get charRoleLabel => 'Roll (Ex: Protagonist)';

  @override
  String get charDescLabel => 'Egenskaper/personlighet';

  @override
  String get noCharactersYet => 'Inga tecken har lagts till ännu.';

  @override
  String get unnamed => 'Namnlösa';

  @override
  String get newEntry => 'Nytt inlägg';

  @override
  String get termNameLabel => 'Term Namn';

  @override
  String get descriptionLabel => 'Beskrivning';

  @override
  String get typeLocation => 'Plats';

  @override
  String get typeTerm => 'Termin';

  @override
  String get typeLocationLabel => 'Plats';

  @override
  String get typeTermLabel => 'Termin';

  @override
  String get typeItem => 'Objekt';

  @override
  String get typeMagic => 'Magi';

  @override
  String get noDescription => 'Ingen beskrivning.';

  @override
  String get addEvent => 'Lägg till händelse';

  @override
  String get eventHint => 'Händelsetips';

  @override
  String get addToPlaylist => 'Lägg till i listan';

  @override
  String get createPlaylist => 'Skapa ny lista';

  @override
  String get playlistNameHint => 'Listnamn (ex: Bästa skräckhistorier)';

  @override
  String get noPlaylists => 'Du har inga listor.';

  @override
  String get noPublicPlaylists => 'Inga offentliga listor för denna användare.';

  @override
  String get addedToPlaylist => 'Lades till i listan';

  @override
  String get removedFromPlaylist => 'Borttagen från listan';

  @override
  String get deletePlaylistQuestion =>
      'Är du säker på att du vill ta bort den här listan?';

  @override
  String get discussionTitle => 'Diskussioner';

  @override
  String get discussionPlaceholder => 'Dela dina tankar...';

  @override
  String get globalFeed => 'Global';

  @override
  String get followingFeed => 'Följer';

  @override
  String get repost => 'Posta om';

  @override
  String get reply => 'Svara';

  @override
  String get loadMore => 'Ladda mer';

  @override
  String characterLimit(int count) {
    return 'Återstående: $count';
  }

  @override
  String get reposted => 'Ompostat';

  @override
  String get discussionDetailTitle => 'Diskussionsdetalj';

  @override
  String get discussionDeleted => 'Denna diskussion är raderad.';

  @override
  String get commentsTitle => 'Kommentarer';

  @override
  String get noComments => 'Inga kommentarer än.';

  @override
  String get writeComment => 'Skriv kommentar...';

  @override
  String replyingTo(String userName) {
    return 'Svarar på $userName';
  }

  @override
  String get hintReply => 'Skriv svar...';

  @override
  String get hintComment => 'Skriv kommentar...';

  @override
  String get selectStory => 'Välj Berättelse';

  @override
  String get searchBook => 'Sök bok...';

  @override
  String get noResults => 'Inga resultat.';

  @override
  String get anonymous => 'Anonym';

  @override
  String get emptyFollowing => 'Följande flöde är tomt.';

  @override
  String get quoteShared => 'Citat delat!';

  @override
  String get quote => 'Citat';

  @override
  String get quoteSubtitle => 'Dela med kommentar';

  @override
  String get reportReason => 'Anmäl orsak...';

  @override
  String get writeSomething => 'Skriv något...';

  @override
  String get authorLabel => 'Författare';

  @override
  String get readButton => 'LÄS';

  @override
  String shareText(String content) {
    return '$content \n\nDelas på Codex-appen.';
  }

  @override
  String get timeJustNow => 'Just nu';

  @override
  String timeMinutes(int count) {
    return '$count minuter sedan';
  }

  @override
  String timeHours(int count) {
    return '$count timmar sedan';
  }

  @override
  String timeDays(int count) {
    return '$count dagar sedan';
  }

  @override
  String get popularSearches => 'Populära sökningar';

  @override
  String get discussionsTab => 'Diskussioner';

  @override
  String get booksTab => 'Böcker';

  @override
  String get noDiscussionFound => 'Ingen matchande diskussion hittades.';

  @override
  String get incomeSection => 'Inkomst';

  @override
  String get blockUser => 'Blockerade användare';

  @override
  String get noBlockedUsers => 'Inga blockerade användare.';

  @override
  String get unblockSuccess => 'Användare avblockerad.';

  @override
  String get userBlocked => 'Användare blockerad';

  @override
  String get reportSent => 'Rapport skickad.';

  @override
  String get userBlockedDescription =>
      'Du kan inte se den här profilen eftersom du blockerade den här användaren.';

  @override
  String get unblockUserCapital => 'LÅS UPP';

  @override
  String get addToList => 'Lägg till i listan';

  @override
  String get createNewList => 'Skapa ny lista';

  @override
  String get listNameHint => 'Listnamn (t.ex. sorgliga berättelser)';

  @override
  String get noListsYet => 'Du har inga listor än.';

  @override
  String get untitledList => 'Namnlös lista';

  @override
  String get seeAll => 'Se alla';

  @override
  String get noTrendingTags => 'Inga trendiga taggar ännu';

  @override
  String get quickSearch => 'Snabbsökning';

  @override
  String get trendingTitle => 'Trendigt för dig';

  @override
  String get confirmPassword => 'Bekräfta nytt lösenord';

  @override
  String get passwordsDoNotMatch => 'Lösenord stämmer inte överens.';

  @override
  String get usernameAlreadyExists =>
      'Användarnamnet har redan tagits, försök med ett annat.';

  @override
  String get googleAccountRestored => 'Det gamla kontot har återställts.';

  @override
  String get ageRequiredForGoogle =>
      'Vänligen välj födelsedatum för att fortsätta.';

  @override
  String get emailAlreadyInUse => 'E-post som redan används.';

  @override
  String get weakPassword => 'Lösenordet är för svagt.';

  @override
  String get passwordWrong => 'Felaktigt lösenord';

  @override
  String get logoutConfirmation => 'Är du säker på att du vill logga ut?';

  @override
  String get pioneerBadge => 'Pionjär';

  @override
  String get pioneerBadgeDesc => 'Tidig medlem av Codex';

  @override
  String registrationRank(int rank) {
    return 'Registreringsrankning: $rank';
  }

  @override
  String get verifiedBadge => 'Verifierad';

  @override
  String get verifiedBadgeDesc => 'Verifierad författare';

  @override
  String get wordHunterDesc => 'Hittade 10 000 ord';

  @override
  String get chapterBeastDesc => 'Läs 50 kapitel';

  @override
  String get genreTravelerDesc => 'Läs i 5 olika genrer';

  @override
  String get marathonRunnerDesc => 'Läs i 3 timmar oavbrutet';

  @override
  String get speedReaderDesc => 'Blev färdig med en bok på en dag';

  @override
  String get libraryWormDesc => 'Lade till 20 böcker till biblioteket';

  @override
  String get loyalReaderDesc => 'Inloggad 7 dagar i rad';

  @override
  String get consistencyKingDesc => 'Skrev varje dag i en månad';

  @override
  String get bestSellerDesc => 'Nått 1 000 läsare';

  @override
  String get lordOfWordsDesc => 'Skrev över 100 000 ord';

  @override
  String get firstStepDesc => 'Publicerad första berättelse';

  @override
  String get sharerDesc => 'Delade 10 berättelser med vänner';

  @override
  String get patronDesc => 'Stöttade en författare med mynt';

  @override
  String get founderDesc => 'En av de första 100 medlemmarna';

  @override
  String get like => 'Gillar';

  @override
  String get nope => 'Nej';

  @override
  String get superLike => 'Supergilla';

  @override
  String get swipeLimitReached => 'Daglig svepgräns har nåtts!';

  @override
  String get hour => 'timme';

  @override
  String get minute => 'min';

  @override
  String get second => 'sek';

  @override
  String get charImageLabel => 'Karaktärsbild';

  @override
  String get editEntry => 'Redigera post';

  @override
  String get type => 'Typ';

  @override
  String get noEntriesYet => 'Inga inlägg ännu.';

  @override
  String get editEvent => 'Redigera händelse';

  @override
  String get noEventsYet => 'Inga evenemang ännu.';

  @override
  String get search => 'Sök';

  @override
  String get matureContentInfo =>
      'Innehåller den här berättelsen vuxet innehåll (våld, slang eller sexualitet)?';

  @override
  String get freeChaptersCount => 'Gratis kapitel räknas';

  @override
  String get storyTitleHint => 'Ge din berättelse en titel...';

  @override
  String get freeChaptersCountLabel => 'Gratis kapitel räknas';

  @override
  String get storySummaryHint =>
      'Skriv en kort sammanfattning för att haka på läsarna.';

  @override
  String get trending => 'Trendigt';

  @override
  String get newLabel => 'NYTT';

  @override
  String get mostPopularWork => 'Mest populära arbete';

  @override
  String get joinedAt => 'Anslöt sig till';

  @override
  String get socialMedia => 'Sociala medier';

  @override
  String get months => 'månader';

  @override
  String get paymentMethodInfo => 'Betalningsmetod Info';

  @override
  String get paymentMethodHint => 'Välj eller lägg till betalningsmetod';

  @override
  String get systemDeduction => 'Systemavdrag';

  @override
  String get popularFeed => 'Populärt flöde';

  @override
  String get discussionSearchHint => 'Sök bok, ämne eller tagg...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Visa $count svar',
      one: 'Visa 1 svar',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Berättelser',
      one: '1 Berättelse',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Kolla in \'$name\'-listan! Innehåller $name berättelser.';
  }

  @override
  String get sharePost => 'Dela';

  @override
  String get noDiscussions => 'Tyst här. Bryt tystnaden!';

  @override
  String get social => 'Socialt';

  @override
  String get system => 'System';

  @override
  String get notificationsTitle => 'Aviseringar';

  @override
  String get unblockUser => 'Avblockera';

  @override
  String get charactersLabel => 'Karaktärer';

  @override
  String get today => 'Idag';

  @override
  String get startDiscussion => 'Starta diskussion';

  @override
  String get reportPost => 'Rapportera';

  @override
  String get legalSection => 'Lagligt';

  @override
  String get noTrending => 'Ingen trend än';

  @override
  String get amount => 'Belopp';

  @override
  String get invalidFeaturedCleared => 'Ogiltiga utvalda poster rensade.';

  @override
  String get blockConfirmation =>
      'Är du säker på att du vill blockera den här användaren?';

  @override
  String get recommendationsForYou => 'Rekommendationer till dig';

  @override
  String get noRecommendations => 'Inga rekommendationer än.';

  @override
  String get noStoriesFound => 'Inga berättelser hittades.';

  @override
  String get users => 'Användare';

  @override
  String get searchForUsers => 'Skriv för att söka efter användare...';

  @override
  String get noUsersFound => 'Inga användare hittades.';

  @override
  String get requests => 'Förfrågningar';

  @override
  String get matches => 'Matcher';

  @override
  String get noMatchesYet => 'Inga matchningar än.';

  @override
  String get selected => 'Vald';

  @override
  String get mostLikedChapter => 'Mest gillade kapitel';

  @override
  String get cantMessage => 'Kan inte skicka meddelande';

  @override
  String get copy => 'Kopiera';

  @override
  String get addSection => 'Lägg till avsnitt';

  @override
  String get popularTags => 'Populära taggar';

  @override
  String get writerStats => 'Författarstatistik';

  @override
  String get mustLogin => 'Du måste logga in';

  @override
  String get readyToExploreWorld => 'Redo att utforska nya världar?';

  @override
  String get viewWorld => 'Visa världen';

  @override
  String get resume => 'Återuppta';

  @override
  String get finish => 'Avsluta';

  @override
  String get tags => 'Taggar';

  @override
  String get adultContentWarning => 'Varning för vuxet innehåll (18+)';

  @override
  String get freeChapters => 'Gratis kapitel';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Användare';

  @override
  String get photoSent => '📸 Bild skickat';

  @override
  String get photoMessage2 => '📸 Foto';

  @override
  String get contentLoadError => 'Det gick inte att läsa in innehållet.';

  @override
  String get paymentError => 'Betalningsfel';

  @override
  String get errorGeneric => 'Fel';

  @override
  String get storyLanguage => 'Berättelsespråk';

  @override
  String get contentLanguagePref => 'Innehållsspråk';

  @override
  String get contentLangDesc =>
      'Vilket språkinnehåll skulle du vilja se på sidan Utforska?';

  @override
  String get contentSection => 'INNEHÅLL';

  @override
  String get chinese => 'kinesiska';

  @override
  String get hindi => 'hindi';

  @override
  String get portuguese => 'portugisiska';

  @override
  String get japanese => 'japanska';

  @override
  String get arabic => 'arabiska';

  @override
  String get korean => 'koreanska';

  @override
  String get sendFeedback => 'Skicka feedback';

  @override
  String get feedbackPlaceholder => 'Skriv fel, förslag eller klagomål...';

  @override
  String get feedbackSent => 'Meddelande skickat!';

  @override
  String get noFeedback => 'Inga meddelanden än.';

  @override
  String get writeReply => 'Skriv ditt svar...';

  @override
  String get replySent => 'Svar skickat!';

  @override
  String get systemAndFeedback => 'System';

  @override
  String get signature => 'Signatur';

  @override
  String get codexTeam => 'CODEX Team';

  @override
  String get feedbackTitle => 'Feedback';

  @override
  String get feedbackSubtitle => 'Vi vill gärna höra från dig!';

  @override
  String get feedbackHint => 'Skriv din feedback här...';

  @override
  String get feedbackError =>
      'Feedback kunde inte skickas. Försök igen senare.';

  @override
  String get feedbackTypeLabel => 'Typ av feedback';

  @override
  String get bugReport => 'Buggrapport';

  @override
  String get featureRequest => 'Funktionsbegäran';

  @override
  String get generalFeedback => 'Allmän feedback';

  @override
  String get selectFeedbackType => 'Välj typ av feedback';

  @override
  String get feedbackTypeRequired => 'Feedbacktyp krävs.';

  @override
  String get yourMessage => 'Ditt meddelande';

  @override
  String get adminReply => 'Admin svar';

  @override
  String get waitingForReply => 'Väntar på svar...';

  @override
  String get updateAvailableTitle => 'Ny uppdatering tillgänglig!';

  @override
  String get updateAvailableDesc =>
      'Ladda ner uppdateringen för bättre upplevelse och nya funktioner.';

  @override
  String get updateRequiredDesc =>
      'Du måste installera den här uppdateringen för att fortsätta använda appen.';

  @override
  String get updateNowButton => 'Uppdatera nu';

  @override
  String get updateLaterButton => 'Senare';

  @override
  String get updateRequiredWarning => 'Denna uppdatering krävs';

  @override
  String get tutorialHomeWalletTitle => 'Plånbok & Butik';

  @override
  String get tutorialHomeWalletDesc =>
      'Se ditt Codex Coin-saldo och köp nya mynt från butiken.';

  @override
  String get tutorialHomeNotificationsTitle => 'Aviseringar';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Få omedelbara aviseringar om dina berättelser och nya följare.';

  @override
  String get tutorialHomeChatTitle => 'Meddelanden';

  @override
  String get tutorialHomeChatDesc =>
      'Meddelande med andra skribenter och läsare.';

  @override
  String get tutorialHomeForumTitle => 'Forum & diskussion';

  @override
  String get tutorialHomeForumDesc =>
      'Använd här för att interagera med gemenskapen och diskutera ämnen.';

  @override
  String get tutorialHomeWriteTitle => 'Skriv berättelse';

  @override
  String get tutorialHomeWriteDesc =>
      'Klicka på den här knappen för att skapa din egen berättelse och tillkännage den för världen.';

  @override
  String get tutorialHomeProfileTitle => 'Min profil';

  @override
  String get tutorialHomeProfileDesc =>
      'Gå hit för att hantera dina berättelser och profilinställningar.';

  @override
  String get tutorialHomeMatchTitle => 'Författarmatch';

  @override
  String get tutorialHomeMatchDesc =>
      'Använd den här knappen för att upptäcka och matcha med nya författare! Låt oss försöka.';

  @override
  String get tutorialChatNewMsgTitle => 'Nytt meddelande';

  @override
  String get tutorialChatNewMsgDesc => 'Starta en ny chatt härifrån.';

  @override
  String get tutorialChatSearchTitle => 'Sök';

  @override
  String get tutorialChatSearchDesc => 'Sök i dina befintliga chattar.';

  @override
  String get tutorialProfileEditTitle => 'Redigera profil';

  @override
  String get tutorialProfileEditDesc =>
      'Uppdatera din bio, användarnamn och profilbilder här.';

  @override
  String get tutorialProfileSettingsTitle => 'Inställningar';

  @override
  String get tutorialProfileSettingsDesc =>
      'Hantera appinställningar, sekretessinställningar och tema här.';

  @override
  String get tutorialSearchTitle => 'Omfattande sökning';

  @override
  String get tutorialSearchDesc =>
      'Sök efter berättelsenamn, författare eller nyckelord.';

  @override
  String get tutorialSearchCategoriesTitle => 'Kategorier';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Filtrera berättelser genom att välja genrer du är intresserad av.';

  @override
  String get tutorialDiscussionTitle => 'Diskussionsämnen';

  @override
  String get tutorialDiscussionDesc =>
      'Se aktuella diskussioner där du kan interagera med gemenskapen.';

  @override
  String get tutorialDiscussionAddTitle => 'Öppna nytt ämne';

  @override
  String get tutorialDiscussionAddDesc =>
      'Använd den här knappen för att starta ditt eget diskussionsämne.';

  @override
  String get tutorialCoinPackagesTitle => 'Codex myntpaket';

  @override
  String get tutorialCoinPackagesDesc =>
      'Få mynt för att få tillgång till originalberättelser och stödförfattare.';

  @override
  String get tutorialCoinFreeTitle => 'Gratis mynt';

  @override
  String get tutorialCoinFreeDesc =>
      'Tjäna gratis mynt genom att titta på annonser eller dagliga bonusar.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Rangordna filter';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Se vecko-, månads- eller tidernas bästa.';

  @override
  String get tutorialLeaderboardListTitle => 'Podium';

  @override
  String get tutorialLeaderboardListDesc =>
      'Upptäck de mest populära författare och berättelser om appen.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Berättelseomslag';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Ladda upp ett slående omslagsfoto för att imponera på läsarna.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Berättelsedetaljer';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Definiera din berättelse genom att ange titel, sammanfattning och genrer.';

  @override
  String get tutorialWriteStatsTitle => 'Författarstatistik';

  @override
  String get tutorialWriteStatsDesc =>
      'Spåra det totala antalet läsningar, gilla-markeringar och följare av dina berättelser här.';

  @override
  String get tutorialWriteCreateTitle => 'Skapa ny berättelse';

  @override
  String get tutorialWriteCreateDesc =>
      'Släpp lös fantasin! Använd den här knappen för att börja skriva en ny berättelse.';

  @override
  String get tutorialReadingSettingsTitle => 'Utseendeinställningar';

  @override
  String get tutorialReadingSettingsDesc =>
      'Justera teckenstorlek, typ och bakgrundsfärg som du vill.';

  @override
  String get tutorialReadingTtsTitle => 'Röstläsning';

  @override
  String get tutorialReadingTtsDesc =>
      'Vill du lyssna på historien? Starta röstläsning med den här knappen.';

  @override
  String get tutorialReadingLikeTitle => 'Gilla och kommentera';

  @override
  String get tutorialReadingLikeDesc =>
      'Gilla berättelsen för att stödja författaren och dela tankar i kommentarer.';

  @override
  String get tutorialMatchCardTitle => 'Författarkort';

  @override
  String get tutorialMatchCardDesc =>
      'Se författarprofiler och populära berättelser här.';

  @override
  String get tutorialMatchLikeTitle => 'Gillar';

  @override
  String get tutorialMatchLikeDesc =>
      'Svep åt höger eller tryck på den här knappen för att gilla författaren.';

  @override
  String get tutorialMatchDislikeTitle => 'Pass';

  @override
  String get tutorialMatchDislikeDesc =>
      'Svep åt vänster eller tryck på den här knappen om du inte är intresserad.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Supergilla';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Gillat mycket? Super gillar att få uppmärksamhet!';

  @override
  String get tutorialSkip => 'HOPPA över';

  @override
  String get tutorialContinueReadingTitle => 'Fortsätt läsa';

  @override
  String get tutorialContinueReadingDesc =>
      'Fortsätt dina berättelser där du slutade.';

  @override
  String get tutorialStoryCardsTitle => 'Berättelsekort';

  @override
  String get tutorialStoryCardsDesc =>
      'Tryck för att börja läsa eller se detaljer.';

  @override
  String get tutorialLibraryTitle => 'Ditt bibliotek';

  @override
  String get tutorialLibraryDesc =>
      'Få tillgång till dina sparade berättelser, nedladdningar och läslistor här.';

  @override
  String get tutorialMenuSettingsTitle => 'Meny och inställningar';

  @override
  String get tutorialMenuSettingsDesc =>
      'Hitta inställningar, temaalternativ, topplistor och mer i den här menyn.';

  @override
  String get tutorialWelcomeTitle => 'Välkommen till Codex!';

  @override
  String get tutorialWelcomeDesc =>
      'Låt oss presentera appen för dig. Tryck var som helst för att fortsätta eller hoppa över rundturen.';

  @override
  String get totalLabel => 'totalt';

  @override
  String get reactionsLabel => 'Reaktioner';

  @override
  String get voiceNotesLabel => 'Röstanteckningar';

  @override
  String get recordLabel => 'Spela in';

  @override
  String get noVoiceNotes => 'Inga röstanteckningar ännu';

  @override
  String get firstVoiceNotePrompt => 'Lämna den första röstanteckningen!';

  @override
  String get microphonePermissionRequired => 'Mikrofontillstånd krävs';

  @override
  String get saveVoiceNote => 'Spara röstanteckning';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Röstinspelning för stycke $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Max $time';
  }

  @override
  String get startRecordingPrompt =>
      'Tryck på knappen för att starta inspelningen';

  @override
  String get voiceNoteUploadError =>
      'Uppladdningen av röstanteckningar misslyckades';

  @override
  String get report => 'Rapportera';

  @override
  String get podcastStudio => 'Podcast Studio';

  @override
  String get soundEffects => 'Ljudeffekter';

  @override
  String get startNarrationPrompt =>
      'Tryck på inspelningsknappen för att börja berätta kapitlet';

  @override
  String get narrationUploading => 'Berättelse laddar upp...';

  @override
  String get narrationUploadSuccess => 'Laddades upp!';

  @override
  String get narrationUploadError => 'Uppladdningen misslyckades';

  @override
  String get selectNarration => 'Välj Berättande';

  @override
  String narratorLabel(String name) {
    return 'Berättare: $name';
  }

  @override
  String get noNarrations => 'Inga berättelser än';

  @override
  String get firstNarrationPrompt => 'Spela in den första ljudboken!';

  @override
  String get pendingNarrationsEmpty => 'Inga väntande berättelser';

  @override
  String get approve => 'Godkänn';

  @override
  String get nowPlaying => 'SPELAR NU';

  @override
  String get sleepTimer => 'Insomningstimer';

  @override
  String minutesLabel(int minutes) {
    return '$minutes minuter';
  }

  @override
  String get endOfChapter => 'Slut på kapitel';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Stoppa efter $minutes minuter';
  }

  @override
  String get newAudioChapter => 'Nytt ljudkapitel';

  @override
  String get editAudioChapter => 'Redigera kapitel';

  @override
  String get recordingStatusLabel => 'Spelar in...';

  @override
  String get recordingCompleteLabel => 'Inspelningen är klar';

  @override
  String get rerecordLabel => 'Spela in igen';

  @override
  String get readyToRecordLabel => 'Klar att spela in';

  @override
  String get startRecordingActionLabel =>
      'Tryck på knappen för att starta inspelningen';

  @override
  String get storyFormat => 'Berättelseformat';

  @override
  String get writtenStory => 'Skriven berättelse';

  @override
  String get writeText => 'Skriv som text';

  @override
  String get audioStory => 'Ljudberättelse';

  @override
  String get recordAudio => 'Spela in som ljud';

  @override
  String get audioStoryInfo =>
      'Du kommer att spela in din berättelse som ljud. Du kan läsa varje kapitel med mikrofon.';

  @override
  String get effectRain => 'Regn';

  @override
  String get effectThunder => 'Åska';

  @override
  String get effectWind => 'Vind';

  @override
  String get effectFire => 'Eld';

  @override
  String get effectOcean => 'Havsvågor';

  @override
  String get effectBirds => 'Fåglar';

  @override
  String get effectFootsteps => 'Fotsteg';

  @override
  String get effectDoor => 'Dörröppning';

  @override
  String get effectKnock => 'Dörr knackar';

  @override
  String get effectGlass => 'Glas krossas';

  @override
  String get effectSuspense => 'Spänning';

  @override
  String get effectRomantic => 'Romantisk';

  @override
  String get effectHappy => 'Glad';

  @override
  String get effectSad => 'Sorgligt';

  @override
  String get effectHorror => 'Skräck';

  @override
  String get effectCrowd => 'Folkmassa';

  @override
  String get effectCity => 'Stad';

  @override
  String get effectForest => 'Skog';

  @override
  String get anonymousLabel => 'Anonym';

  @override
  String get categoryNature => 'Naturen';

  @override
  String get categoryAction => 'Åtgärd';

  @override
  String get categoryMusic => 'Musik';

  @override
  String get categoryAmbience => 'Atmosfär';

  @override
  String get pleaseEnterChapterTitle => 'Vänligen ange kapitelrubrik';

  @override
  String get pleaseRecordAudio => 'Vänligen spela in ljud';

  @override
  String get paragraph => 'Paragraf';

  @override
  String get noPendingNarrations => 'Inga väntande berättelser';

  @override
  String effectsCount(int count) {
    return '$count effekter';
  }

  @override
  String get studioGain => 'Vinst';

  @override
  String get studioReverb => 'Reverb';

  @override
  String get studioNoiseReduction => 'Brusreducering';

  @override
  String get micSettings => 'Mikrofoninställningar';

  @override
  String get waveform => 'Vågform';

  @override
  String get fromYourVoice => 'Från din röst';

  @override
  String get listenNow => 'Lyssna nu';

  @override
  String get minutes => 'Protokoll';

  @override
  String get effectPiano => 'Piano';

  @override
  String get speed => 'Hastighet';

  @override
  String get likeVerb => 'Gillar';

  @override
  String get studioRecording => 'Inspelning';

  @override
  String get studioPaused => 'Pausad';

  @override
  String get studioResume => 'Återuppta';

  @override
  String get studioStop => 'Sluta';

  @override
  String get studioTrimStart => 'Trimstart';

  @override
  String get studioTrimEnd => 'Trimma slutet';

  @override
  String get studioDeleteSegment => 'Ta bort segment';

  @override
  String get studioNoiseRemoval => 'Brusborttagning';

  @override
  String get studioAudioCleaning => 'Audio rengöring';

  @override
  String get studioEffectsLibrary => 'Effektbibliotek';

  @override
  String get authorNote => 'Författarens anteckning';

  @override
  String get listenAuthorNote => 'Lyssna på Author Note';

  @override
  String get addToCollection => 'Lägg till i samlingen';

  @override
  String get createCollection => 'Skapa samling';

  @override
  String get collectionName => 'Samlingens namn';

  @override
  String get myCollections => 'Mina samlingar';

  @override
  String get readyToRecord => 'Klar att spela in';

  @override
  String get script => 'Manus';

  @override
  String get autoScroll => 'Auto Scroll';

  @override
  String get discardRecordingTitle => 'Kasta inspelning';

  @override
  String get discardRecordingDesc => 'Kasta inspelningsbeskrivning';

  @override
  String get uploadSuccess => 'Uppladdningen lyckades';

  @override
  String uploadFailed(String error) {
    return 'Uppladdningen misslyckades';
  }

  @override
  String get narrationPublishedTitle => 'Berättelse publicerad';

  @override
  String get narrationPublishedDesc => 'Berättande Publicerad Beskrivning';

  @override
  String get micPermissionRequired => 'Mikrofontillstånd krävs';

  @override
  String get giftLabel => 'Presentetikett';

  @override
  String get bookmark => 'Bokmärke';

  @override
  String get bookmarkAdded => 'Bokmärke har lagts till';

  @override
  String get bookmarkRemoved => 'Bokmärket har tagits bort';

  @override
  String get selectGift => 'Välj Gåva';

  @override
  String giftSent(String name) {
    return 'Present skickad till: $name';
  }

  @override
  String get premiumListening => 'Premium lyssnande';

  @override
  String get noCollectionsYet => 'Inga samlingar ännu.';

  @override
  String get createFirstCollection => 'Skapa din första samling!';

  @override
  String storiesCount(int count) {
    return '$count berättelser';
  }

  @override
  String get addedToCollection => 'Lades till samlingen';

  @override
  String get removedFromCollection => 'Borttagen från samlingen';

  @override
  String get reviewRecording => 'Granska inspelning';

  @override
  String get rerecord => 'Spela in igen';

  @override
  String get exitRecordingTitle => 'Avsluta inspelning';

  @override
  String get exitRecordingMessage => 'Avsluta inspelningsmeddelande';

  @override
  String get effectAdded => 'Effekt tillagd';

  @override
  String get cutRegions => 'Klipp ut regioner';

  @override
  String get recording => 'Inspelning';

  @override
  String get ready => 'Klar';

  @override
  String get voiceNote => 'Röstanteckning';

  @override
  String get ecoCancellation => 'Eco Cancellation';

  @override
  String get audioCompression => 'Ljudkomprimering';

  @override
  String get scriptReading => 'Läsning';

  @override
  String get scriptWriting => 'Skrivande';

  @override
  String get scriptWritingHint => 'Tips för manusskrivning';

  @override
  String get enterScriptHint => 'Ange skripttips';

  @override
  String get audioEditor => 'Audio Editor';

  @override
  String get trimAudio => 'Trimma ljud';

  @override
  String get audioEffects => 'Ljudeffekter';

  @override
  String get fadeEffects => 'Tona effekter';

  @override
  String get backgroundMusic => 'Bakgrundsmusik';

  @override
  String get noiseReduction => 'Brusreducering';

  @override
  String get bassBoost => 'Basförstärkning';

  @override
  String get reverb => 'Reverb';

  @override
  String get duration => 'Varaktighet';

  @override
  String get applyChanges => 'Tillämpa ändringar';

  @override
  String get bgMusicRain => 'Regn';

  @override
  String get bgMusicForest => 'Skog';

  @override
  String get bgMusicPiano => 'piano';

  @override
  String get bgMusicLofi => 'Lofi';

  @override
  String get bgMusicOcean => 'Ocean';

  @override
  String get bgMusicCafe => 'Café';

  @override
  String get equalizer => 'Equalizer';

  @override
  String get bass => 'Bas';

  @override
  String get treble => 'Diskant';

  @override
  String get reset => 'Återställ';

  @override
  String get addBookmark => 'Lägg till bokmärke';

  @override
  String get bookmarks => 'Bokmärken';

  @override
  String get noBookmarks => 'Inga bokmärken än.';

  @override
  String get downloadForOffline => 'Ladda ner offline';

  @override
  String get downloading => 'Laddar ned...';

  @override
  String get deleteDownload => 'Ta bort nedladdning';

  @override
  String get deleteDownloadConfirm => 'Ta bort Nedladdning Bekräfta';

  @override
  String get shareAtTime => 'Dela vid tidpunkten';

  @override
  String get searchWord => 'Sök i Word';

  @override
  String get chapterTitle => 'Kapiteltitel';

  @override
  String get apply => 'Ansök';

  @override
  String get maxDistance => 'Max avstånd';

  @override
  String get defaultUserName => 'Användare';

  @override
  String get insufficientCoinsForSuperLike =>
      'Otillräckliga mynt för Editor\'s Choice!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'Berättelsen hittades inte';

  @override
  String get continueListening => 'Fortsätt lyssna';

  @override
  String get continueReadingPrefix => 'Där du lämnade:';

  @override
  String get startListening => 'BÖRJA LYSSNA';

  @override
  String get minutesAbbr => 'min';

  @override
  String get audioNote => 'Ljudnotering';

  @override
  String get commentAction => 'Kommentera';

  @override
  String get commentNotificationTitle => 'Ny kommentar på din berättelse! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username kommenterade ett citat: \"$username\"';
  }

  @override
  String get tokenError => 'Tokeninformation är inte tillgänglig.';

  @override
  String get socialLikeNotifTitle => 'Ny gilla';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name gillade ditt inlägg: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'Nytt svar';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name svarade på ditt inlägg: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Citerat';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name citerade ditt inlägg: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'Ompostat';

  @override
  String socialRepostNotifBody(String name) {
    return '$name lade om ditt inlägg.';
  }

  @override
  String get codexCoinRateTR => '1 Codex-mynt = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 Codex-mynt = 0,20';

  @override
  String codexCoinLabel(int amount) {
    return 'belopp CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Hantering och inställningar';

  @override
  String get loginRequired => 'Vänligen logga in';

  @override
  String get noDrafts => 'Inga utkast hittades.';

  @override
  String get defaultShareText => 'Citat från Codex-berättelser...';

  @override
  String get requiredField => 'Detta fält är obligatoriskt';

  @override
  String get passwordMismatch => 'Lösenord stämmer inte överens';

  @override
  String get other => 'Annat';

  @override
  String get postUpdated => 'Inlägget uppdaterat!';

  @override
  String get commentDeleted => 'Kommentar raderad!';

  @override
  String get editComment => 'Redigera kommentar';

  @override
  String get commentUpdated => 'Kommentar uppdaterad!';

  @override
  String get userBlockedYou => 'Den här användaren blockerade dig';

  @override
  String get unblock => 'Avblockera';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'AKTIV';

  @override
  String get premiumFeatureNoAds => 'Annonsfri upplevelse';

  @override
  String get premiumFeatureMonthlyCoins => '45 Codex-mynt varje månad';

  @override
  String get premiumFeatureBadge => 'Exklusivt premiummärke';

  @override
  String premiumExpiryDate(String date) {
    return 'Upphör att gälla: $date';
  }

  @override
  String get purchaseButton => 'Köp';

  @override
  String get restorePurchases => 'Återställ inköp';

  @override
  String get coinPackageSubtitle => 'Codex myntpaket';

  @override
  String get premiumActivated => 'Premiummedlemskap aktiverat! 🎉';

  @override
  String get giftReceivedTitle => 'Gåva mottagen! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName skickade dig $senderName mynt för \'$senderName\'!';
  }

  @override
  String get giftSentTitle => 'Present skickad ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Du skickade $amount-mynt till författaren $amount.';
  }

  @override
  String get premiumActiveTitle => 'Premium Active! 🌟';

  @override
  String get premiumActiveBody =>
      'Ditt Codex Premium-medlemskap har aktiverats. Tack!';

  @override
  String get coinsLoadedTitle => 'Mynt laddade 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Mynt har lagts till på ditt konto. Trevlig läsning!';
  }

  @override
  String get editorsChoiceDesc => 'Måste att läsa, kolla in definitivt';

  @override
  String get channels => 'Kanaler';

  @override
  String get createChannel => 'Skapa kanal';

  @override
  String get channelDesc => 'Beskrivning';

  @override
  String get channelNameHint => 'Ex: Bokklubben';

  @override
  String get joinChannel => 'Gå med i kanalen';

  @override
  String get channelMembers => 'Medlemmar';

  @override
  String get noChannels => 'Inga kanaler än. Skapa en!';

  @override
  String get createChannelTitle => 'Skapa kanal';

  @override
  String get noPinnedMessages => 'Inga fästa meddelanden.';

  @override
  String pinnedBy(String senderName) {
    return 'Fäst av $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Långsamt läge aktivt. Vänta ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Laddar upp media...';

  @override
  String get shareImage => 'Dela bild';

  @override
  String get shareVideo => 'Dela video';

  @override
  String get camera => 'Kamera';

  @override
  String get moderationSettings => 'Modereringsinställningar';

  @override
  String get slowMode => 'Långsamt läge';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s väntetid mellan meddelanden';
  }

  @override
  String get selectDuration => 'Välj varaktighet';

  @override
  String userMutedFor(String duration) {
    return 'Användaren avstängd för $duration';
  }

  @override
  String get myProfile => 'Min profil';

  @override
  String get promoteToAdmin => 'Befordra till admin';

  @override
  String get demoteAdmin => 'Ta bort admin';

  @override
  String get muteUser => 'Ljud av';

  @override
  String get kick => 'Sparka';

  @override
  String get ban => 'Förbud';

  @override
  String get unpinMessage => 'Lossa meddelande';

  @override
  String get pinMessage => 'Pin meddelande';

  @override
  String welcomeToRoom(String roomName) {
    return 'Välkommen till # $roomName rum!';
  }

  @override
  String get startConversation => 'Starta konversation.';

  @override
  String get typeToSearch => 'Skriv för att söka';

  @override
  String noResultsFor(String query) {
    return 'Inga resultat för \"$query\"';
  }

  @override
  String get changePassword => 'Ändra lösenord';

  @override
  String get oldPassword => 'Gammalt lösenord';

  @override
  String get newPassword => 'Nytt lösenord';

  @override
  String get passwordRequired => 'Lösenord krävs';

  @override
  String get incorrectPassword => 'Felaktigt lösenord';

  @override
  String get passwordUpdated => 'Lösenordet har uppdaterats';

  @override
  String enterRoomPassword(String roomName) {
    return 'Ange lösenord för #$roomName';
  }

  @override
  String get textChannels => 'TEXTKANALER';

  @override
  String get createTextChannel => 'Skapa textkanal';

  @override
  String get textChannel => 'Textkanal';

  @override
  String get lockedChannel => 'Låst kanal (krypterad)';

  @override
  String get editChannel => 'Redigera kanal';

  @override
  String get channelDescription => 'Kanalbeskrivning';

  @override
  String get members => 'MEDLEMMAR';

  @override
  String get online => 'ONLINE';

  @override
  String get offline => 'Offline';

  @override
  String get owner => 'Ägare';

  @override
  String get admin => 'Admin';

  @override
  String slowModeDesc(int seconds) {
    return 'Medlemmar kan skicka meddelanden var $seconds sekund.';
  }

  @override
  String get channelCreated => 'Kanalen har skapats';

  @override
  String get channelDeleted => 'Kanalen raderad';

  @override
  String get deleteChannelConfirm =>
      'Är du säker på att du vill ta bort den här kanalen? Kan inte ångras.';

  @override
  String get leaveChannelConfirm =>
      'Är du säker på att du vill lämna den här kanalen?';

  @override
  String get messagePinned => 'Meddelandet har fästs';

  @override
  String get messageUnpinned => 'Meddelandet har lossats';

  @override
  String get searchChannels => 'Sök kanaler';

  @override
  String get searchMembers => 'Sök medlemmar';

  @override
  String get noMembers => 'Inga medlemmar hittades';

  @override
  String get gallery => 'Galleri';

  @override
  String get copyText => 'Kopiera text';

  @override
  String get readingListCreated => 'Läslista skapad';

  @override
  String get readingListDeleted => 'Läslistan raderad';

  @override
  String get addToReadingList => 'Lägg till läslistan';

  @override
  String get createReadingList => 'Skapa läslista';

  @override
  String get publicList => 'Offentligt';

  @override
  String get privateList => 'Privat lista';

  @override
  String get emptyReadingList => 'Den här läslistan är tom';

  @override
  String get join => 'Gå med';

  @override
  String get required => 'Krävs';

  @override
  String get closeSearch => 'Stäng sökning';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Kolla in läslistan \'$listName\' jag gjorde på Codex! Innehåller $listName fantastiska berättelser.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Min Codex-läslista: $listName';
  }

  @override
  String get noReadingListsCreated => 'Du har inte skapat några listor än.';

  @override
  String get noPublicReadingLists =>
      'Inga offentliga listor för denna användare.';

  @override
  String get untitledCollection => 'Namnlös samling';

  @override
  String get shareList => 'Dela lista';

  @override
  String get addMembers => 'Lägg till medlemmar';

  @override
  String get broadcastChannel => 'Broadcast Channel';

  @override
  String get broadcastRoom => 'Sändningsrum';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Endast administratörer kan göra inlägg i det här rummet.';

  @override
  String get roomCapacity => 'Rumskapacitet';

  @override
  String get unlimited => 'Obegränsad';

  @override
  String usersCount(int count) {
    return '$count Användare';
  }

  @override
  String get roomFull => 'Rum fullt';

  @override
  String get joinRoom => 'Gå med i rummet';

  @override
  String chapterAge(String age) {
    return 'Kapitel $age';
  }

  @override
  String get synopsis => 'Synopsis';

  @override
  String get nextBook => 'Nästa bok';

  @override
  String get currentlyReading => 'Läser just nu';

  @override
  String get editorsChoiceAction => 'Redaktörens val';

  @override
  String matchScore(int score) {
    return '%$score Match';
  }

  @override
  String get nearby => 'I närheten';

  @override
  String get editMatchProfile => 'Redigera matchningsprofil';

  @override
  String get photosMax5 => 'Foton (max 6)';

  @override
  String get booksReadCount => 'Läsa böcker';

  @override
  String get favoriteBook => 'Favoritbok';

  @override
  String get top10Books => 'Favoritböcker';

  @override
  String get bookLabel => 'Boka';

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
  String get publishedANewStory => 'publicerade en ny berättelse';

  @override
  String get publishedANewChapter => 'publicerat ett nytt kapitel';

  @override
  String get codexChatTitle => 'Chatta med Codex';

  @override
  String get codexChatSubtitle => 'Chatta med karaktärer';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Förbereder Codex...';

  @override
  String get codexActivate => 'Aktivera Codex';

  @override
  String get codexLoadingInfo =>
      'Laddar ner Codex-motor (~2,5 GB). Detta är en engångsprocess för helt offlineanvändning.';

  @override
  String get codexFirstTimeInfo =>
      'För att chatta med den här karaktären måste jag ladda ner Codex-motorn till din telefon (~2,5 GB). När den väl har laddats ner fungerar den 100 % offline.';

  @override
  String get stopDownload => 'Stoppa nedladdning';

  @override
  String get codexOfflineSupport => 'Inget internet krävs efter nedladdning';

  @override
  String get poweredByCodex => 'Drivs av Codex';

  @override
  String get aboutCodex => 'Om Codex';

  @override
  String get codexDescription =>
      'Codex är en egenutvecklad AI-motor som utvecklats speciellt för Codex Story. All bearbetning sker direkt på din enhet.';

  @override
  String get codexLabelEngine => '🚀 Motor';

  @override
  String get codexLabelPrivacy => '🔒 Sekretess';

  @override
  String get codexLabelInternet => '🌐 Internet';

  @override
  String get codexLabelChat => '💬 Chatta';

  @override
  String get codexStatusUnlimitedChat => 'Obegränsad meddelandehantering';

  @override
  String get codexStatusPrivacyInfo => 'Data lämnar aldrig enheten';

  @override
  String get codexStatusNoInternet => 'Ej obligatoriskt (helt offline)';

  @override
  String get codexStatusCheckingDevice => 'Kontrollerar enhet...';

  @override
  String get codexStatusCheckingModel => 'Kontrollerar modellfilen...';

  @override
  String get codexStatusLoadingContext =>
      'Läser in kapitel och karaktärskontext...';

  @override
  String get codexStatusStartingSession => 'Startar karaktärssession...';

  @override
  String get codexToChatWith => 'att chatta med';

  @override
  String codexChatHint(String characterName) {
    return 'Prata med $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'Modellfilen hittades inte. Ladda ner först.';

  @override
  String get storyWorldTitle => 'Story World';

  @override
  String get charactersTab => 'Karaktärer';

  @override
  String get glossaryTab => 'Ordlista';

  @override
  String get timelineTab => 'Tidslinje';

  @override
  String get factionsTab => 'Fraktioner';

  @override
  String get worldMapTab => 'Världskarta';

  @override
  String get relationMapTab => 'Relationskarta';

  @override
  String get factionName => 'Fraktionens namn';

  @override
  String get factionMotto => 'Motto';

  @override
  String get factionMottoHint => 'Ex: Enhet är styrka...';

  @override
  String get factionDescription => 'Beskrivning';

  @override
  String get factionColor => 'Färg';

  @override
  String get factionMembers => 'Medlemmar';

  @override
  String get addFaction => 'Lägg till fraktion';

  @override
  String get editFaction => 'Redigera fraktion';

  @override
  String get noFactionsYet => 'Inga fraktioner har lagts till ännu.';

  @override
  String get selectMembers => 'Välj Medlemmar';

  @override
  String memberCount(int count) {
    return '$count Medlemmar';
  }

  @override
  String get addRelation => 'Lägg till relation';

  @override
  String get editRelation => 'Redigera relation';

  @override
  String get relationType => 'Typ';

  @override
  String get relationRomantic => '❤️ Romantisk';

  @override
  String get relationEnemy => '⚔️ Fiende';

  @override
  String get relationFamily => '👨‍👩‍👧 Familj';

  @override
  String get relationAlly => '🤝 Allierad';

  @override
  String get relationRival => '🔥 Rival';

  @override
  String get relationMentor => '🎓 Mentor';

  @override
  String get relationBetrayal => '💔 Svek';

  @override
  String get relationServant => '🛡️ Tjänare';

  @override
  String get relationPolitical => '🏛️ Politiskt';

  @override
  String get relationMysterious => '❓ Mystiskt';

  @override
  String get relationDescription => 'Beskrivning';

  @override
  String get relationStrength => 'Relationsstyrka';

  @override
  String get relationDirection => 'Riktning';

  @override
  String get oneWay => 'One Way';

  @override
  String get twoWay => 'Två sätt';

  @override
  String get showAll => 'Alla';

  @override
  String get connections => 'anslutningar';

  @override
  String get noRelationsYet => 'Inga teckenrelationer har lagts till ännu.';

  @override
  String get selectCharacter => 'Välj Tecken';

  @override
  String get fromCharacter => 'Från';

  @override
  String get toCharacter => 'Till';

  @override
  String get characterStatus => 'Status';

  @override
  String get statusAlive => 'Vid liv';

  @override
  String get statusDead => 'Död';

  @override
  String get statusMissing => 'Saknas';

  @override
  String get statusUnknown => 'Okänd';

  @override
  String get firstAppearance => 'Första framträdandet';

  @override
  String get firstAppearanceHint => 'Ex: Kapitel 3';

  @override
  String get personalityTraits => 'Personlighetsdrag';

  @override
  String get addTrait => 'Lägg till egenskap';

  @override
  String get traitName => 'Egenskapens namn';

  @override
  String get traitNameHint => 'Ex: Mod';

  @override
  String get traitValue => 'Värde (1-10)';

  @override
  String get characterGallery => 'Karaktärsgalleri';

  @override
  String get addImage => 'Lägg till bild';

  @override
  String get characterProfile => 'Karaktärsprofil';

  @override
  String get worldMap => 'Världskarta';

  @override
  String get uploadMap => 'Ladda upp karta';

  @override
  String get addPin => 'Lägg till pin';

  @override
  String get editPin => 'Redigera pin';

  @override
  String get pinTitle => 'Platsnamn';

  @override
  String get pinDescription => 'Platsbeskrivning';

  @override
  String get noPinsYet => 'Inga pins har lagts till ännu.';

  @override
  String get noMapYet => 'Ingen världskarta laddad upp ännu.';

  @override
  String get tapToAddPin => 'Tryck på kartan för att lägga till en nål';

  @override
  String get authorControls => 'Författarkontroller';

  @override
  String get visibilitySettings => 'Synlighetsinställningar';

  @override
  String get hideItem => 'Göm';

  @override
  String get showItem => 'Visa';

  @override
  String get spoilerProtection => 'Spoilerskydd';

  @override
  String get visibleAfterChapter => 'Synlig efter kapitel';

  @override
  String get worldStats => 'Världsstatistik';

  @override
  String get hiddenItems => 'Dolda föremål';

  @override
  String get visibleItems => 'Synliga föremål';

  @override
  String get exploreWorld => 'Utforska världen';

  @override
  String get worldBuilding => 'Världsbyggnad';

  @override
  String get noContentYet => 'Inget innehåll har lagts till ännu.';

  @override
  String get writeToCreateStory => 'Skriv för att skapa en berättelse';

  @override
  String get recordToCreateStory => 'Spela in för att skapa en berättelse';

  @override
  String get voiceNoteManagementDesc =>
      'Det finns en röstanteckning bifogad till din berättelse. Vad skulle du vilja göra?';

  @override
  String get draftAutoLoaded => 'Utkast laddas automatiskt';

  @override
  String get draftFound => 'Utkast hittat';

  @override
  String get draftRestoreQuestion =>
      'Du har ett osparat utkast. Vill du ladda den?';

  @override
  String get noDelete => 'Nej, ta bort';

  @override
  String get yesLoad => 'Ja, ladda';

  @override
  String get selectHint => 'Välj...';

  @override
  String get currentMembers => 'Nuvarande medlemmar';

  @override
  String get charactersCount => 'räkna tecken';

  @override
  String get wordCountLabel => 'räkna ord';

  @override
  String get overview => 'Översikt';

  @override
  String get analytics => 'Analytics';

  @override
  String get quickLook => 'Snabb titt';

  @override
  String get likesNoun => 'Gillar';

  @override
  String get commentsNoun => 'Kommentarer';

  @override
  String get libraryNoun => 'Bibliotek';

  @override
  String get authorNoteTab => 'Författarens anteckning';

  @override
  String get storyTip => 'Berättelsetips';

  @override
  String get dashboardAuthorNoteDesc =>
      'Se till att din omslagsbild är av hög kvalitet. Läsare klickar på attraktiva omslag 40 % mer.';

  @override
  String get formatInteractive => 'Interaktiv berättelse';

  @override
  String get formatStandard => 'Standard';

  @override
  String get interactiveStoryDesc =>
      'Skapa en interaktiv fiktion med förgrenade banor och olika slut baserat på läsarens val.';

  @override
  String get standardStoryDesc =>
      'Traditionell linjär läsupplevelse skriven kapitel för kapitel.';

  @override
  String get nodes => 'Noder';

  @override
  String get roadmap => 'Färdkarta';

  @override
  String get howToWriteInteractive =>
      'Hur man skriver en interaktiv berättelse?';

  @override
  String get howToWriteStep1Title => 'Skapa startnod';

  @override
  String get howToWriteStep1Desc =>
      'Den första noden du lägger till blir berättelsens startpunkt.';

  @override
  String get howToWriteStep2Title => 'Skriv berättelsetext';

  @override
  String get howToWriteStep2Desc =>
      'Skriv de stycken som läsaren kommer att se inuti noden.';

  @override
  String get howToWriteStep3Title => 'Lägg till beslutsalternativ';

  @override
  String get howToWriteStep3Desc =>
      'Lägg till knappar som \"Gå vänster\", \"Gå höger\" för läsaren.';

  @override
  String get howToWriteStep4Title => 'Länka noder tillsammans';

  @override
  String get howToWriteStep4Desc => 'Välj vilken nod varje beslut leder till.';

  @override
  String get howToWriteStep5Title => 'Ställ in slutpunkter';

  @override
  String get howToWriteStep5Desc =>
      'Markera noder där berättelsen slutar som \'Slutpunkt\'.';

  @override
  String get gotItClose => 'Jag förstår, nära';

  @override
  String get totalNodes => 'Totala noder';

  @override
  String get endPoints => 'Slutpunkter';

  @override
  String get noChoiceNodes => 'Inga val';

  @override
  String get unlinkedOptions => 'Olänkad';

  @override
  String get fullyLinked => 'Helt länkad';

  @override
  String get missingLink => 'Saknad länk';

  @override
  String get noOptions => 'Inga alternativ';

  @override
  String get endNode => 'Slutnod';

  @override
  String get unlinked => 'Olänkad';

  @override
  String get notSet => 'Ej inställd';

  @override
  String nodeOptions(int count) {
    return 'Alternativ: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Är du säker på att du vill ta bort den här noden och dess länkade alternativ?';

  @override
  String get treeStartNode => 'Starta nod';

  @override
  String get treeNormalNode => 'Vanlig nod';

  @override
  String get treeEndNode => 'Slutnod';

  @override
  String get treeWarning => 'Saknas/fel';

  @override
  String routeTo(String target) {
    return 'Mål: $target';
  }

  @override
  String get nodeEditor => 'Nodredigerare';

  @override
  String get addNode => 'Lägg till ny nod';

  @override
  String get editNode => 'Redigera nod';

  @override
  String get nodeTitle => 'Nodtitel';

  @override
  String get nodeContent => 'Berättelseinnehåll';

  @override
  String get nodeTitleHint => 'Ex: Den mörka skogen';

  @override
  String get nodeContentHint =>
      'Vad händer i den här delen av berättelsen? Beskriv scenen...';

  @override
  String get nodeIsEnd => 'Är detta en SLUTpunkt?';

  @override
  String get nodeIsEndDesc =>
      'Om det väljs ges inga alternativ och berättelsen slutar här.';

  @override
  String get options => 'Alternativ';

  @override
  String get addOption => 'Lägg till alternativ';

  @override
  String get optionTextHint => 'Ex: Gå djupare in i skogen';

  @override
  String get targetNodeNotSet => 'Målnod inte inställd';

  @override
  String targetNodeSet(String target) {
    return 'Mål: $target';
  }

  @override
  String get selectTargetNode => 'Välj Målnod';

  @override
  String get nodeStartStart => 'Börja om';

  @override
  String nodeTransitions(int count) {
    return 'Steg $count';
  }

  @override
  String get decisionRequired => 'Beslut som krävs:';

  @override
  String get noOptionForReader =>
      'Inga alternativ har lagts till för läsaren här.';

  @override
  String get optionNotLinked =>
      'Det här alternativet är inte länkat till någon nod än!';

  @override
  String get storyEnd => 'SLUTET';

  @override
  String storyEndSteps(int count) {
    return 'Du nådde detta mål i $count steg!';
  }

  @override
  String get storyEndChoices => 'Dina val ledde dig till detta slut.';

  @override
  String get playAgainDiff => 'Spela igen med olika val';

  @override
  String get badgeInteractive => 'INTERAKTIVT';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'LJUDBOK';

  @override
  String get likeLoginRequired => 'Du måste logga in för att gilla.';

  @override
  String get giftLoginRequired => 'Du måste logga in för att skicka en gåva.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Mynt skickade till författaren! Tack 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Det gick inte att skicka present: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Ett fel uppstod: $error';
  }

  @override
  String get targetNodeNotFound => 'Målnoden hittades inte.';

  @override
  String get noDataFound => 'Ingen data hittades.';

  @override
  String get goBack => 'Gå tillbaka';

  @override
  String welcomeUser(String name) {
    return 'Välkommen, $name';
  }

  @override
  String get writeJourneyReady => 'Vad kan du göra idag på din författarresa?';

  @override
  String get coAuthors => 'Medförfattare';

  @override
  String get addCoAuthor => 'Lägg till';

  @override
  String get noCoAuthorsYet => 'Inga medförfattare än.';

  @override
  String get searchUserHint => 'Sök med användarnamn...';

  @override
  String get coAuthorInviteTitle => 'Medförfattarinbjudan';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName lade till dig som medförfattare till berättelsen \'$senderName\'!';
  }

  @override
  String get unnamedStory => 'Namnlösa berättelse';

  @override
  String get anonymousWriter => 'En författare';

  @override
  String currentlyEditing(String name) {
    return 'Redigerar för närvarande: $name';
  }

  @override
  String get unnamedCoAuthor => 'Medförfattare';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Vi rekommenderar att du lämnar minst 3 kapitel lediga för Codex Originals. Om läsarna gillar de första kapitlen, kommer de att vilja köpa resten av historien.';

  @override
  String get swipeUpForNextCody => 'Svep uppåt för nästa Cody\'s';

  @override
  String get featuresSection => 'FUNKTIONER';

  @override
  String get codexWrapped => 'Codex insvept';

  @override
  String get codexWrappedDesc => 'Din årliga lässammanfattning';

  @override
  String get readingChallenges => 'Läsutmaningar';

  @override
  String get readingChallengesDesc => 'Sätt upp dina läsmål';

  @override
  String get writingStreak => 'Writing Streak';

  @override
  String get writingStreakDesc => 'Spåra din dagliga skrivvana';

  @override
  String get bookClubs => 'Bokklubbar';

  @override
  String get bookClubsDesc => 'Läs och diskutera tillsammans';

  @override
  String get writingMarathon => 'Skrivmaraton';

  @override
  String get writingMarathonDesc => 'Evenemang i NaNoWriMo-stil';

  @override
  String get wrappedLoading => 'Sammanfattar ditt år...';

  @override
  String get wrappedNoData => 'Inte tillräckligt med data ännu';

  @override
  String get wrappedNoDataDesc =>
      'Fortsätt läsa och skriva för att låsa upp din Codex Wrapped!';

  @override
  String get wrappedSwipe => 'Svep';

  @override
  String wrappedYourYear(int year) {
    return '$year var ditt år!';
  }

  @override
  String get wrappedStoriesRead => 'lästa berättelser';

  @override
  String get wrappedTopGenre => 'Toppgenre';

  @override
  String get wrappedTopGenreDesc => 'Genren som stal ditt hjärta';

  @override
  String get wrappedReadingTime => 'Total lästid';

  @override
  String get wrappedReadingTimeDesc =>
      'timmar tillbringade med att dyka ner i berättelser';

  @override
  String get wrappedWordsRead => 'Ordmaraton';

  @override
  String get wrappedWordsReadDesc => 'ord lästa';

  @override
  String get wrappedWriterSoul => 'Författarens själ';

  @override
  String get wrappedWriterSoulDesc => 'skrivna ord';

  @override
  String wrappedPercentile(int percentile) {
    return 'Du är i topp $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Bland Codex-läsare';

  @override
  String get wrappedLongestStreak => 'Längsta raden';

  @override
  String get wrappedLongestStreakDesc =>
      'på varandra följande skrivdagar - fantastiskt!';

  @override
  String get quizTitle => 'Vilken karaktär är du?';

  @override
  String get quizDesc => 'Gör personlighetsquizet!';

  @override
  String get quizYouAre => 'Du är...';

  @override
  String quizShareText(String name) {
    return 'Jag fick $name! Vilken karaktär är du? #Codex';
  }

  @override
  String get quizChatBtn => 'Chatta';

  @override
  String get quoteStudioTitle => 'Citatkort';

  @override
  String get quoteStudioShareBtn => 'Dela';

  @override
  String get quoteCardTitle => 'Citatkort';

  @override
  String get quoteShare => 'Dela';

  @override
  String get challengesTitle => 'Läsutmaningar';

  @override
  String get challengesEmpty => 'Inga mål satta ännu';

  @override
  String get challengesEmptyDesc =>
      'Sätt upp läsmål för att öka din motivation!';

  @override
  String get challengesAddGoal => 'Lägg till mål';

  @override
  String get challengesPickGoal => 'Välj ett mål';

  @override
  String get challengesSetTarget => 'Ställ in ditt mål';

  @override
  String challengesGoalSet(int target) {
    return 'Uppsatt mål: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Läsmål';
  }

  @override
  String get challengeGenreExplorer => 'Genre Explorer';

  @override
  String get challengeNewAuthors => 'Ny författare upptäckt';

  @override
  String get challengeReadingMarathon => 'Läsmaraton';

  @override
  String get challengeChapterHunter => 'Chapter Hunter';

  @override
  String get streakTitle => 'Writing Streak';

  @override
  String get streakDaysInRow => 'dagar i rad';

  @override
  String streakLongest(int days) {
    return 'Längst: $days dagar';
  }

  @override
  String get streakCalendar => 'Skriva kalender';

  @override
  String get streakDailyGoal => 'Dagligt mål';

  @override
  String get streakRecordStreak => 'Record Streak';

  @override
  String get streakFreezing => 'Streak fryser!';

  @override
  String get streakFreezingDesc =>
      'Du har inte skrivit idag. Rädda din strimma för 10 mynt!';

  @override
  String get streakRescue => 'Räddning';

  @override
  String get streakRescued => 'Ström räddad! 🔥';

  @override
  String get streakNotEnoughCoins => 'Inte tillräckligt med mynt';

  @override
  String get streakLessLabel => 'Mindre';

  @override
  String get streakMoreLabel => 'Mer';

  @override
  String get streakWords => 'Ord';

  @override
  String get bookClubTitle => 'Bokklubbar';

  @override
  String get bookClubDiscover => 'Upptäck';

  @override
  String get bookClubMine => 'Mina klubbar';

  @override
  String get bookClubCreate => 'Skapa klubb';

  @override
  String get bookClubJoin => 'Gå med';

  @override
  String get bookClubJoined => 'Gå med i klubben! 🎉';

  @override
  String get bookClubCreated => 'Klubb skapad! 🎉';

  @override
  String get bookClubNoClubs => 'Inga klubbar än. Skapa den första!';

  @override
  String get bookClubNoJoined => 'Du har inte gått med i någon klubb än';

  @override
  String get bookClubName => 'Klubbens namn';

  @override
  String get bookClubDescription => 'Beskrivning';

  @override
  String get bookClubStoryId => 'Artikel-ID (valfritt)';

  @override
  String bookClubMembers(int count) {
    return '$count medlemmar';
  }

  @override
  String get liveReadingTitle => 'Live läsning';

  @override
  String get liveLabel => 'LIVE';

  @override
  String get liveListeners => 'lyssnare';

  @override
  String get liveYouAreReading => 'Du läser';

  @override
  String get liveYouAreListening => 'Lyssnar';

  @override
  String get liveReading => 'Du läser';

  @override
  String get liveListening => 'Lyssnar';

  @override
  String get liveWriteMsg => 'Skriv ett meddelande...';

  @override
  String get liveChatHint => 'Skriv ett meddelande...';

  @override
  String get liveSessionEnded => 'Sessionen avslutad';

  @override
  String get betaReaderTitle => 'Välj Beta-läsare';

  @override
  String get betaReaderInfo =>
      'Utvalda läsare kan läsa och kommentera kapitlet innan det publiceras. Du kan välja upp till 5 personer.';

  @override
  String betaReaderSend(int count) {
    return 'Skicka ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Skickat till $count beta-läsare! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Inga följare hittades';

  @override
  String get betaInviteTitle => '📝 Inbjudan till betaläsning';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Du har blivit inbjuden att läsa \"$storyTitle\" — $storyTitle innan den publiceras!';
  }

  @override
  String get marathonTitle => 'Skrivmaraton';

  @override
  String get marathonStyle => 'NaNoWriMo-stil';

  @override
  String get marathonActiveEvents => 'Aktiva evenemang';

  @override
  String get marathonLeaderboard => '🏆 Leaderboard';

  @override
  String get marathonNoEvents => 'Inga aktiva händelser just nu';

  @override
  String get marathonComingSoon => 'Stora maraton startar i november!';

  @override
  String get marathonJoin => 'Gå med';

  @override
  String marathonTargetWords(int target) {
    return 'Mål: $target ord';
  }

  @override
  String get marathonJoined => 'Du var med på maraton! ✍️';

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
  String get giftChapterTitle => '🎁 Avsnittspresent!';

  @override
  String get giftChapterPrice => 'För 5 mynt';

  @override
  String get giftSearchUser => 'Sök användare...';

  @override
  String get giftSendBtn => 'Skicka 🎁';

  @override
  String get giftNotEnoughCoins => 'Inte tillräckligt med mynt';

  @override
  String get giftAlreadyOwned => 'Den här användaren äger redan detta kapitel';

  @override
  String get giftNotifTitle => '🎁 Kapitelgåva!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender gav dig kapitlet \"$sender\"!';
  }

  @override
  String get audioComments => 'Ljudkommentarer';

  @override
  String get audioCommentsRecord => 'Spela in';

  @override
  String get audioCommentsStop => 'Sluta';

  @override
  String get audioCommentsEmpty => 'Inga ljudkommentarer än. Bli först! 🎙️';

  @override
  String get audioCommentAdded => 'Ljudkommentar har lagts till!';

  @override
  String get spoilerLabel => '⚠️ Spoiler — Tryck för att avslöja';

  @override
  String purchaseBuyAll(int price) {
    return 'Köp alla ($price mynt)';
  }

  @override
  String get purchaseBuyAllDesc => 'Lås upp alla kapitel på en gång';

  @override
  String get purchaseBuyAllTitle => 'Köp alla kapitel';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Låsa upp alla kapitel för $price-mynt? (20% rabatt!)';
  }

  @override
  String get purchaseBuyBtn => 'KÖP';

  @override
  String get purchaseSuccess => 'Alla kapitel är upplåsta! 🎉';

  @override
  String get pdfExportTitle => 'Ladda ner som PDF';

  @override
  String get pdfExportDesc => 'Läs historien offline';

  @override
  String get pdfGenerating => 'Skapar PDF...';

  @override
  String get pdfGenerateError => 'Kunde inte generera PDF';

  @override
  String get voiceMappingTitle => 'Röstkartläggning';

  @override
  String get voiceMappingSave => 'Spara';

  @override
  String get voiceMappingInfo =>
      'Välj en annan röst för varje karaktär. Under TTS-läsning kommer dialoger att läsas med den mappade rösten.';

  @override
  String get voiceMappingSaved => 'Röstmappningar har sparats! 🎙️';

  @override
  String get voiceMappingNarrator => 'Berättare';

  @override
  String get fanficLabel => 'Fan Fiction';

  @override
  String get fanficOriginalStory => 'Originalberättelse';

  @override
  String get fanficBadge => 'FAN FICTION';

  @override
  String get fanficCreateLabel => 'Är detta en fan fiction?';

  @override
  String get fanficSelectOriginal => 'Välj den ursprungliga berättelsen';

  @override
  String get storyViews => 'Visningar';

  @override
  String get storyLikes => 'Gillar';

  @override
  String get storyStatus => 'Status';

  @override
  String get storyCompleted => 'Avslutad';

  @override
  String get storyOngoing => 'Pågår';

  @override
  String get storyCopyright => 'Upphovsrätt';

  @override
  String get storyAllRightsReserved => 'Alla rättigheter reserverade';

  @override
  String get storyTargetAudience => 'Målgrupp';

  @override
  String get storyGeneral => 'Allmänt';

  @override
  String storyChapter(int num) {
    return 'Kapitel $num';
  }

  @override
  String get settingsLibrary => 'Bibliotek';

  @override
  String get editorPicksManagement => 'Redaktörens valhantering';

  @override
  String get editorPicksAddList => 'Lägg till lista';

  @override
  String get editorPicksCreateNew => 'Skapa nytt';

  @override
  String get editorPicksShowOnHome => 'Visa på Hem';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'När den här funktionen är avstängd visas inte val på startsidan.';

  @override
  String get editorPicksNoneYet => 'Inga redaktörers val ännu';

  @override
  String get editorPicksGetStarted =>
      'Kom igång med \"Lägg till lista\" eller \"Skapa ny\"';

  @override
  String get editorPicksUntitled => 'Namnlös';

  @override
  String get editorPicksUnknown => 'Okänd';

  @override
  String editorPicksStoryCount(int count) {
    return '$count berättelser';
  }

  @override
  String get editorPicksDeactivate => 'Inaktivera';

  @override
  String get editorPicksActivate => 'Aktivera';

  @override
  String get editorPicksChangePriority => 'Ändra prioritet';

  @override
  String get editorPicksEdit => 'Redigera';

  @override
  String get editorPicksDeleteLabel => 'Ta bort';

  @override
  String get editorPicksPriorityHint => 'Prioritet (högre = topp)';

  @override
  String get editorPicksCancel => 'AVBRYT';

  @override
  String get editorPicksSave => 'SPARA';

  @override
  String get editorPicksDeleteTitle => 'Ta bort Pick';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" kommer att raderas. Är du säker?';
  }

  @override
  String get editorPicksDeleteButton => 'DELETE';

  @override
  String get editorPicksImportPublicLists => 'Importera offentliga listor';

  @override
  String get editorPicksNoPublicLists => 'Inga offentliga läslistor hittades';

  @override
  String get editorPicksUnnamed => 'Namnlösa';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator berättelser';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" har lagts till i redaktörens val!';
  }

  @override
  String get editorPicksDefaultCurator => 'Codex-redaktörer';

  @override
  String get editorPicksNewPickTitle => 'Nytt redaktörsval';

  @override
  String get editorPicksTitleLabel => 'Titel';

  @override
  String get editorPicksTitleHint => 'För regniga dagar...';

  @override
  String get editorPicksCuratorLabel => 'Redaktörens namn';

  @override
  String get editorPicksCoverUrlLabel => 'Omslagsadress (valfritt)';

  @override
  String get editorPicksTagsLabel => 'Taggar (kommaseparerade)';

  @override
  String get editorPicksTagsHint => 'romantisk, äventyr';

  @override
  String get editorPicksCreateButton => 'SKAPA';

  @override
  String get editorPicksCreatedSuccess => 'Nytt val skapat!';

  @override
  String get editorPicksEditTitle => 'Redigera Välj';

  @override
  String get editorPicksCoverUrlShort => 'Omslagsadress';

  @override
  String get editorPicksTagsShortLabel => 'Taggar (komma)';

  @override
  String get editorPicksUpdateButton => 'UPPDATERING';

  @override
  String get editorPicksSectionTitle => 'Redaktörens val';

  @override
  String get storyDnaTitle => 'Din berättelse DNA';

  @override
  String get storyDnaSubtitle => 'Dina läsvanor';

  @override
  String get writerStories => 'Berättelser';

  @override
  String get writerReads => 'Läser';

  @override
  String get writerFollowers => 'Följare';

  @override
  String get searchInStories => 'Sök i berättelser...';

  @override
  String get collaboratorsTab => 'Samarbetspartners';

  @override
  String get quickActions => 'Snabba åtgärder';

  @override
  String get previewAction => 'Förhandsgranska';

  @override
  String get finishAction => 'Avsluta';

  @override
  String get continueAction => 'Fortsätt';

  @override
  String get mapTab => 'Karta';

  @override
  String get relationsTab => 'Relationer';

  @override
  String get detailedAnalysis => 'Detaljerad analys';

  @override
  String get analyticsSubtitle => 'Upptäck din berättelseprestanda och publik.';

  @override
  String get editMetadata => 'Redigera metadata';

  @override
  String get markAsCompleted => 'Markera som slutfört';

  @override
  String get markAsOngoing => 'Markera som pågående';

  @override
  String get dangerZone => 'Farozon';

  @override
  String get deleteStoryPermanently => 'Ta bort berättelse permanent';

  @override
  String get globalRanking => 'GLOBAL RANKNING';

  @override
  String get newAudioChapterTitle => 'Nytt ljudkapitel';

  @override
  String get untitledStory => 'Utan titel';

  @override
  String get anAuthor => 'En författare';

  @override
  String get tapToContinue => 'Tryck för att fortsätta';

  @override
  String get deleteDraft => 'Ta bort utkast';

  @override
  String get deleteDraftConfirm =>
      'Är du säker på att du vill ta bort det här utkastet permanent?';

  @override
  String get deleteAction => 'Ta bort';

  @override
  String get analysisTab => 'Analys';

  @override
  String get notEnoughChaptersForAnalysis =>
      'Inte tillräckligt med kapitel för analys.';

  @override
  String get engagementScore => 'Engagemangsresultat';

  @override
  String get readingConsistency => 'Läskonsistens';

  @override
  String get chapterTransitionRate => 'Kapitelövergångshastighet (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Hantera prenumeration';

  @override
  String get mySubscribers => 'Mina prenumeranter';

  @override
  String get mySubscribersDesc => 'Se dina prenumeranter';

  @override
  String get appearance => 'Utseende';

  @override
  String get mySubscriptionsTitle => 'Mina prenumerationer';

  @override
  String get webVersionBeta => 'WEBBVERSION (BETA)';

  @override
  String get webServer => 'Webbserver';

  @override
  String webServerRunning(String url) {
    return 'Kör: $url';
  }

  @override
  String get webServerDesc =>
      'Skriv dina berättelser från din stationära webbläsare';

  @override
  String get addressCopied => 'Adress kopierad till urklipp!';

  @override
  String get webVersionTitle => 'Codex webbversion';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'Codex webbversion är för närvarande i beta och under aktiv utveckling. Den här funktionen är exklusivt tillgänglig för författare som använder appen.';

  @override
  String get whyWebVersion => 'Varför webbversion?';

  @override
  String get webFeature1 =>
      'Skriv bekvämt på en stor skärm — använd skrivbordets breda skärm och kompletta tangentbord för att skriva dina berättelser mycket mer effektivt.';

  @override
  String get webFeature2 =>
      'Omedelbar synkronisering — allt du skriver på din telefon eller webben visas direkt på den andra plattformen.';

  @override
  String get webFeature3 =>
      'Professionell skrivupplevelse – ta din författarupplevelse till nästa nivå med en bredare redigerare, ett avancerat verktygsfält och ett skrivbordsanpassat gränssnitt.';

  @override
  String get connectionInfo => 'Anslutningsinformation';

  @override
  String get connectionDesc =>
      'Öppna adressen ovan i din dators webbläsare. Din telefon och dator måste vara anslutna till samma Wi-Fi-nätverk.';

  @override
  String get betaWarning =>
      'Vissa funktioner kan vara begränsade under beta, eller så kan oväntade fel uppstå. Den stöder 13 olika språk men det kan saknas översättningar. Din feedback är mycket värdefull för oss.';

  @override
  String get okButton => 'OK';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeLight => 'Ljus';

  @override
  String get themeDark => 'Mörkt';

  @override
  String get themeSystem => 'System';

  @override
  String get chooseTheme => 'Välj tema';

  @override
  String get followDeviceSetting => 'Följ enhetens inställning';

  @override
  String get brightTheme => 'Ljust tema';

  @override
  String get darkThemeDesc => 'Mörkt tema';

  @override
  String get wrappedTotalReadTime => 'Total lästid';

  @override
  String get wrappedReadHoursDesc => 'timmar dök ner i berättelser';

  @override
  String get wrappedWordMarathon => 'Ordmaraton';

  @override
  String get wrappedAuthorSoul => 'Författare Soul';

  @override
  String get wrappedWordsWrittenDesc => 'skrivna ord';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Topp $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Bland Codex-läsare';

  @override
  String wrappedStreakDays(int days) {
    return '$days dagar';
  }

  @override
  String get wrappedStreakDesc => 'skrev i följd - fantastiskt!';

  @override
  String get wrappedKeepExploring => 'Fortsätt utforska!';

  @override
  String get challengeYearlyBooksDesc =>
      'Hur många berättelser kommer du att läsa i år?';

  @override
  String get challengeMonthlyGenres => 'Genre Explorer';

  @override
  String get challengeMonthlyGenresDesc =>
      'Läs berättelser i olika genrer den här månaden';

  @override
  String get challengeNewAuthorsDesc => 'Upptäck nya författare i år';

  @override
  String get challengeReadingHours => 'Läsmaraton';

  @override
  String get challengeReadingHoursDesc =>
      'Hur många timmar kommer du att läsa i år?';

  @override
  String get challengeChaptersRead => 'Chapter Hunter';

  @override
  String get challengeChaptersReadDesc =>
      'Hur många kapitel kommer du att avsluta i år?';

  @override
  String get challengeTypeTitle1 => 'Årligt läsmål';

  @override
  String get challengeTypeTitle2 => 'Genre Explorer';

  @override
  String get challengeTypeTitle3 => 'Ny författare upptäckt';

  @override
  String get challengeTypeTitle4 => 'Läsmaraton';

  @override
  String get challengeTypeTitle5 => 'Chapter Hunter';

  @override
  String get challengeTypeDesc1 => 'läsa berättelser';

  @override
  String get challengeTypeDesc2 => 'upptäcka olika genrer';

  @override
  String get challengeTypeDesc3 => 'upptäcka nya författare';

  @override
  String get challengeTypeDesc4 => 'läsa timmar';

  @override
  String get challengeTypeDesc5 => 'avsluta kapitel';

  @override
  String get bookClubNotStarted => 'Inte börjat än';

  @override
  String get bookClubDefaultName => 'Bokklubben';

  @override
  String get bookClubWeek1 => 'Vecka 1';

  @override
  String get challengeDefault => 'utmaning';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Skriver...';

  @override
  String get startChatConversation =>
      'Skicka det första meddelandet för att starta konversationen.';

  @override
  String get chatBubblePost => 'Posta';

  @override
  String get chatBubblePostNotFound => 'Inlägget hittades inte';

  @override
  String get chatBubbleAnonymous => 'Anonym';

  @override
  String get chatBubbleStory => 'Berättelse';

  @override
  String get chatBubbleRead => 'Läs';

  @override
  String get errorLoadingContent => 'Det gick inte att läsa in innehållet.';

  @override
  String get newLikeTitle => 'Ny gilla!';

  @override
  String chapterWithNumber(int number) {
    return 'Kapitel $number';
  }

  @override
  String get nextChapter => 'NÄSTA KAPITEL';

  @override
  String get prevChapter => 'FÖREGÅENDE KAPITEL';

  @override
  String get shareSelectedText => 'Dela vald text';

  @override
  String get selectTextFirst => 'Välj text först';

  @override
  String get shareAsDiscussionDescription =>
      'Dela som ett inlägg i diskussioner';

  @override
  String get shareStoryToFriendDescription =>
      'Skicka historien som ett meddelande';

  @override
  String get selectTextToShare => 'Välj text att dela';

  @override
  String get autoArrange => 'Auto-arrangera';

  @override
  String get factionPowerInfluence => 'Makt & inflytande värderingar';

  @override
  String get factionPower => 'Kraft';

  @override
  String get factionInfluence => 'Inflytande';

  @override
  String get factionLeader => 'Fraktionsledare';

  @override
  String get factionLeaderRole => 'Ledare';

  @override
  String get factionNoLeaderSelected => 'Ingen ledare vald';

  @override
  String get factionNoLeader => 'Ingen ledare';

  @override
  String get factionNoMembers =>
      'Det finns inga medlemmar i denna fraktion än.';

  @override
  String factionPowerPercent(String value) {
    return 'Fraktionskraft: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Inflytande: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Ledare: $name';
  }

  @override
  String get factionPowerLabel => 'Kraft';

  @override
  String get factionInfluenceLabel => 'Inflytande';

  @override
  String get timelineDateLabel => 'Datum/tid';

  @override
  String get mapLoadError => 'Kartan kunde inte laddas (CORS / nätverk)';

  @override
  String get mapCartographyPanel => 'KARTOGRAFI PANEL';

  @override
  String get mapAllLocations => 'Alla platser';

  @override
  String get mapNoLocationsFound => 'Inga platser hittades.';

  @override
  String get mapPinLocationType => 'Platstyp';

  @override
  String get mapPinDefault => 'Standardpunkt';

  @override
  String get mapPinCastle => 'Slott / fäste';

  @override
  String get mapPinCity => 'Stad / Bosättning';

  @override
  String get mapPinForest => 'Skog / Region';

  @override
  String get mapPinDungeon => 'Fängelsehåla/källare';

  @override
  String get mapPinTemple => 'Tempel/heligt område';

  @override
  String get relationTreeView => 'Släktträd';

  @override
  String get relationNetworkView => 'Relationsnätverk';

  @override
  String generationLevel(int level) {
    return 'Generation $level';
  }

  @override
  String get spouse => 'Maka';

  @override
  String get siblings => 'Syskon';

  @override
  String get descendants => 'Ättlingar';

  @override
  String get ancestors => 'Förfäder';

  @override
  String get familyTreeTab => 'Släktträd';

  @override
  String get moreFamilyTrees => 'Mer';

  @override
  String get createFamilyTree => 'Skapa släktträd';

  @override
  String get familyTreeName => 'Släktnamn';

  @override
  String get familyTreeNameHint => 't.ex. Familjen Crawley';

  @override
  String get addFamilyMember => 'Lägg till medlem';

  @override
  String get editFamilyMember => 'Redigera medlem';

  @override
  String get memberName => 'Namn';

  @override
  String get memberNameHint => 'Ange personens namn';

  @override
  String get relatedTo => 'Relaterad till';

  @override
  String get relationLabelTitle => 'Förhållande';

  @override
  String get relationLabelHint => 't.ex. Son, dotter, make, barnbarn...';

  @override
  String get familyFounder => 'Familjens grundare';

  @override
  String get noFamilyTreesYet => 'Inga släktträd skapade ännu.';

  @override
  String get noMembersYet =>
      'Inga medlemmar i detta träd ännu.\nBörja med att lägga till grundaren.';

  @override
  String get deleteFamilyTree => 'Ta bort släktträd';

  @override
  String get deleteMember => 'Ta bort medlem';

  @override
  String get familyTreeDeleteConfirm =>
      'Är du säker på att du vill ta bort detta släktträd och alla dess medlemmar?';

  @override
  String get memberDeleteConfirm =>
      'Är du säker på att du vill ta bort den här medlemmen?';

  @override
  String get familyTreeCreated => 'Släktträd skapat.';

  @override
  String get selectNone => 'Ingen (Root Ancestor)';

  @override
  String get founderLabel => 'Grundare';

  @override
  String get swipeUpDiscover => 'Svep uppåt för att upptäcka';

  @override
  String get postSaved => 'Inlägget har sparats!';

  @override
  String get postUnsaved => 'Inlägget har tagits bort från sparat.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Dagliga svep åt vänster: $count';
  }

  @override
  String get matchEveryone => 'Alla';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Delat intresse: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Delad fiktionssmak ✍️';

  @override
  String get authorCompatibility => 'Författarkompatibilitet ✨';

  @override
  String get itsAMatch => 'DET ÄR EN MATCH! 🎉';

  @override
  String get icebreakerPrompt =>
      'Icebreaker: Fråga dem:\n\"Vad inspirerar dig mest när du skriver?\" ✍️';

  @override
  String get addBook => 'Lägg till bok';

  @override
  String get matchProfilePreviewReason => 'Förhandsvisning av profil ✨';

  @override
  String get profileDefaultName => 'Namn';

  @override
  String get genrePsychology => 'Psykologi';

  @override
  String get genrePersonalGrowth => 'Personlig tillväxt';

  @override
  String get focusModeTitle => 'Fokusläge (Pomodoro)';

  @override
  String get focusModeTooltip => 'Fokusläge (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Ställ in din läsningstid och håll dig fokuserad. Du kommer att tjäna 25 XP när tiden är ute!';

  @override
  String get focusModeComplete =>
      'Du har slutfört fokusläge! Du tjänade 25 XP.';

  @override
  String get focusModeCongrats => 'Grattis!';

  @override
  String get focusModeClose => 'Stäng';

  @override
  String get focusModePause => 'Pausa';

  @override
  String get focusModeResume => 'Återuppta';

  @override
  String get focusModeStop => 'Sluta';

  @override
  String get focusModeTestLabel => '10 sek (testläge)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Min';
  }

  @override
  String get messagesTab => 'Meddelanden';

  @override
  String get newDiscussion => 'NY DISKUSSION';

  @override
  String get filters => 'FILTER';

  @override
  String get allPosts => 'Alla inlägg';

  @override
  String get popularTopics => 'Populära ämnen';

  @override
  String get myPosts => 'Mina inlägg';

  @override
  String get communityFeed => 'Gemenskapsflöde';

  @override
  String get searchDiscussionsHint => 'Sök efter diskussioner...';

  @override
  String get popupAnnouncements => 'Popup-meddelanden';

  @override
  String get popupAnnouncementsDesc =>
      'Hantera anpassade popup-fönster för meddelanden som visas för användare vid app- och webbstart.';

  @override
  String get newPopupAnnouncement => 'Nytt popup-meddelande';

  @override
  String get editPopupAnnouncement => 'Redigera meddelande';

  @override
  String get popupTitle => 'Annonsens titel';

  @override
  String get popupMessage => 'Meddelande';

  @override
  String get popupImageUrl => 'Webbadress till bannerbild (valfritt)';

  @override
  String get popupButtonText => 'Knapptext';

  @override
  String get popupActionUrl => 'Åtgärdslänk (URL – valfritt)';

  @override
  String get popupActiveDays => 'Visningslängd';

  @override
  String get popupPlatform => 'Målplattform';

  @override
  String get popupAllPlatforms => 'Alla plattformar';

  @override
  String get popupOnlyMobile => 'Endast mobil';

  @override
  String get popupOnlyWeb => 'Endast webben';

  @override
  String get popupPublishNow => 'Publicera nu';

  @override
  String get popupAutoTranslateAll => 'Översätt till alla språk';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Framgångsrikt autoöversatt till 13 språk! Kontrollera flikarna för att granska.';

  @override
  String get popupPreview => 'Förhandsgranska';

  @override
  String get popupPreviewMode => 'Förhandsgranskningsläge (admintest)';

  @override
  String get popupStatistics => 'Statistik';

  @override
  String get popupViews => 'Visningar';

  @override
  String get popupClicks => 'Klick';

  @override
  String get popupCtr => 'Klickfrekvens (CTR)';

  @override
  String get popupRemainingDays => 'Återstående varaktighet';

  @override
  String get popupUnlimited => 'Obegränsad / obestämd';

  @override
  String get popupResetStats => 'Återställ statistik';

  @override
  String get popupDeleteConfirm =>
      'Är du säker på att du vill ta bort det här meddelandet?';

  @override
  String get popupResetStatsConfirm =>
      'Är du säker på att du vill återställa statistiska räknare?';

  @override
  String get popupNoAnnouncements =>
      'Inga popup-meddelanden har lagts till ännu.';

  @override
  String get popupInspectNow => 'Inspektera nu';

  @override
  String get subscriptionMobileOnlyNotice =>
      'För att prenumerera på författaren och få tillgång till premiuminnehåll, använd Codex mobilapp.';

  @override
  String get subscriptionRequiredNotice =>
      'Prenumerationsansökan är inte godkänd eller aktiv.';

  @override
  String get directMessages => 'Direktmeddelanden';

  @override
  String get selectChatToStart =>
      'Välj en konversation från listan för att börja chatta.';

  @override
  String get searchChats => 'Sök chattar eller användare...';

  @override
  String get typeYourMessage => 'Skriv ett meddelande...';

  @override
  String get onlineNow => 'Online';

  @override
  String get adminPortal => 'Codex administratörsportal';

  @override
  String get adminPortalSubtitle =>
      'Komplett system, innehåll och användarhanteringscenter';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Ta bort berättelse';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Den skickar meddelanden om emojiblommor enligt användarens enhetsspråk.';

  @override
  String get profilBasariylaTamamlandi => 'Profilen har slutförts!';

  @override
  String get yetkisizErisim => '⛔ OBEHÖRIG ÅTKOMST';

  @override
  String get yeniHikayeBaslat => 'Starta ny berättelse';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Stor bild som visas högst upp i din profil. Rekommenderad: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Meddelande skickat för att räkna användare!';

  @override
  String get buHikayeYetiskinIcerik =>
      'Den här berättelsen innehåller vuxet innehåll.';

  @override
  String get gider => 'KOSTNAD';

  @override
  String get dugumKaydedildi => 'Noden sparas.';

  @override
  String get str1Bolum => '1 avsnitt';

  @override
  String get yeniBolumYaz => 'Skriv ett nytt kapitel';

  @override
  String get hikayeYayinlansinMi => 'Publicera berättelsen?';

  @override
  String get kanalBulunamadi => 'Kanalen hittades inte.';

  @override
  String get str7Gun1Hafta => '7 dagar (1 vecka)';

  @override
  String get hataNexterror => 'Fel: nästa.fel';

  @override
  String get paraKazanmaSatinAlma => 'Tjäna pengar, inköp och ansvar';

  @override
  String get istatistiklerSifirlandi => 'Statistiken har återställts.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Inga kommentarer än.\\nVar först med att kommentera!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Handsfree smart rullning';

  @override
  String get bolumBasligiYazin => 'Skriv en avsnittstitel...';

  @override
  String get hikayeyiSil1 => 'DELETE STORY';

  @override
  String get bosBolumEkle => 'Lägg till tom sektion';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Du kan inte skicka presenter till din egen berättelse!';

  @override
  String get ortalamaOkumaSuresi => 'MEDELLÄSTID';

  @override
  String get kapakFotografiGuncellendi => 'Omslagsbilden uppdaterad!';

  @override
  String get buHikayeIcinHediye =>
      'Funktionen för att skicka presenter är inte aktiv för den här berättelsen.';

  @override
  String get henuzTartismaBulunmuyor => 'Det finns inga diskussioner än.';

  @override
  String get girisYapmalisiniz => 'Du måste logga in.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Trollkarlen har förberett ditt äventyr!';

  @override
  String get magazaUrunIdSku => 'Butiksprodukt-ID (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'SKICKA MEDDELANDE TILL ALLA ANVÄNDARE';

  @override
  String get bolumleriYonet => 'Hantera sektioner';

  @override
  String get girisYapmanizGerekiyor => 'Du måste logga in';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'När du lägger till noder skapas färdplanen automatiskt.';

  @override
  String get islemYapiliyor => 'Transaktion pågår...';

  @override
  String get ulkeDagilimi => '🌍 LANDSDISTRIBUTION';

  @override
  String get tarihformatdatedata => 'DATUM: _formatDatum(data[';

  @override
  String get metinKopyalandi => 'Text kopierad';

  @override
  String get secenekI1Orn => 'Alternativ i + 1 (Ex: Flytta vänster)';

  @override
  String get profilFotografi => 'Profilfoto';

  @override
  String get sonGuncellenen => 'Senast uppdaterad';

  @override
  String get sesDosyasiBasariylaYuklendi => 'Ljudfilen har laddats upp.';

  @override
  String get buyut => 'förstora';

  @override
  String get hikayeBasariylaSilindi => 'Berättelsen har raderats.';

  @override
  String get henuzKullaniciDilVerisi =>
      'Det finns inga användarspråksdata ännu.';

  @override
  String get codexYoneticiKonsolu => 'Codex administratörskonsol';

  @override
  String get str30Gun1Ay => '30 dagar (1 månad)';

  @override
  String get sesEsleme => 'Röstmatchning';

  @override
  String get pleaseSelectAChannel => 'Välj en kanalbild';

  @override
  String get coinMiktari => 'MYNTBELOPP';

  @override
  String get siralamayiGuncelle => 'Uppdatera rankning';

  @override
  String get str2026CodexTumHaklari =>
      '© 2026 Codex. Alla rättigheter reserverade.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Din röst har registrerats! Berättelsens öde håller på att avgöras.';

  @override
  String get gelir => 'INKOMST';

  @override
  String get birMesajYazinGondermek =>
      'Skriv ett meddelande... (Enter för att skicka, Shift+Enter för ny rad)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Hantera din kontosäkerhet och användarinställningar.';

  @override
  String get profilFotografiGuncellendi => 'Profilbilden uppdaterad!';

  @override
  String get profiliGor => 'Se profil';

  @override
  String get gelismisOzellikler => 'AVANCERADE FUNKTIONER';

  @override
  String get sekmeBulunamadi => 'Fliken hittades inte';

  @override
  String get appleGirisHatasiE => 'Apple-inloggningsfel: e';

  @override
  String get profiliGoruntule => 'Visa profil';

  @override
  String get detayIcinTikla => 'Klicka för mer information';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Slå på/av AI-funktioner för alla användare.';

  @override
  String get str1BuradanBasla => '1. BÖRJA HÄR';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Är du säker på att du vill logga ut från ditt konto?';

  @override
  String get ornekAlintiEkle => '🎲 Lägg till exempel på offert';

  @override
  String get str3Gun => '3 dagar';

  @override
  String get hikayeDallanmaHaritasi => 'Karta över berättelsen';

  @override
  String get enCokOkunan10 => 'Topp 10 mest lästa berättelser';

  @override
  String get yazarVeyaKullaniciAra => 'Sök efter författare eller användare...';

  @override
  String get buyuMaceraOkulVe =>
      'Magi, äventyr, skola och uppslukande universum';

  @override
  String get ornCodex32Buyuk => 'Ex: Codex 3.2 Stor uppdatering!';

  @override
  String get yeniBolumOlusturVe => 'Skapa och montera ny partition';

  @override
  String get otomatikTaslakOlusturur => 'Skapar automatiskt utkast';

  @override
  String get yorumunuzuYazin => 'Skriv din kommentar...';

  @override
  String get lutfenBirHikayeSecin => 'Välj en berättelse.';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'Publicera som en betald berättelse';

  @override
  String get degistir => 'Ändra';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Meddelande skickas för att räkna användare på språk[selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi => 'Inga filer hittades att spela';

  @override
  String get yoneticiPaneliniAc => 'Öppna adminpanelen';

  @override
  String get siralama => 'Arrangemang';

  @override
  String get henuzMesajinizYok => 'Du har inga meddelanden än';

  @override
  String get str10801620Onerilir => '1080×1620 rekommenderas';

  @override
  String get okumaHizi => 'Läshastighet';

  @override
  String get lutfenEnAzBir =>
      'Vänligen fyll i titeln och meddelandetexten på minst ett språk.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Hänvisningslänk (URL – gemensam för alla språk)';

  @override
  String get str14Gun2Hafta => '14 dagar (2 veckor)';

  @override
  String get str10Bolum => '10 avsnitt';

  @override
  String get henuzCinsiyetVerisiBulunmuyor =>
      'Det finns inga könsuppgifter ännu.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Plattformsregler, användarvillkor och sekretesspolicyer.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Cirkulär avatar som visas i dina berättelser och kommentarer.';

  @override
  String get sehirDagilimi => '🏙️ STADSDISTRIBUTION';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Skickar meddelande till alla användare.';

  @override
  String get tumHayaletVerileriSiler =>
      'Tar bort all spökdata och synkroniserar räknarna till riktiga data.';

  @override
  String get altin => 'Guld';

  @override
  String get enCokBegenilen => 'Mest gillat';

  @override
  String get magazaUrunId => 'BUTIK PRODUKT-ID';

  @override
  String get enFazla2Secenek => 'Max 2 alternativ';

  @override
  String get kisaBirAltNot =>
      'Du kan lägga till en kort fotnot eller sammanhang.';

  @override
  String get kapakResmiSec => 'Välj Omslagsbild';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Meddelandetext som ska visas för användare...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Är du säker på att du vill ta bort det här avsnittet? Denna åtgärd kan inte ångras.';

  @override
  String get nasilYapilir => 'Hur gör man?';

  @override
  String get dileOzelBildirim => 'SPRÅKSPECIFIK MEDDELANDE';

  @override
  String get fotografYuklenemediE => 'Det gick inte att ladda foto: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Nytt avsnitt skapat och länkat: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Inga meddelanden har skickats till kanalen ännu.';

  @override
  String get ozelBirArkaPlan =>
      'Ladda upp ett anpassat bakgrundsfoto eller anpassa färggradienter.';

  @override
  String get yeniDuyuru => 'NYTT MEDDELANDE';

  @override
  String get str90Gun3Ay => '90 dagar (3 månader)';

  @override
  String get duyuruSilindi => 'Meddelandet har raderats.';

  @override
  String get hataSnapshoterror => 'Fel: snapshot.error';

  @override
  String get yorumGonderilemedi => 'Kommentar kunde inte skickas.';

  @override
  String get duyuruyuSil => 'Ta bort meddelande';

  @override
  String get buHikayeyeIlkYorumu =>
      'Var den första att kommentera denna berättelse!';

  @override
  String get ilkBolumuYaz => 'Skriv det första kapitlet';

  @override
  String get gelismisDuzenleyici => 'Advanced Editor';

  @override
  String get bildirimIcerigi => 'Meddelandeinnehåll';

  @override
  String get bolumBasligi => 'Avsnittsrubrik...';

  @override
  String get buHikayeninTelifHaklari =>
      'Upphovsrätten till denna berättelse tillhör mig.';

  @override
  String get coinMiktari1 => 'Antal mynt';

  @override
  String get sesEslemeleriKaydedildi => 'Röstmatchningar inspelade!';

  @override
  String get str3YazarNotuAciklama =>
      '3. Författarens anteckning/beskrivning (valfritt)';

  @override
  String get kirpBaslangic => 'Trimstart';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Tjäna pengar på dina verk, öka din författarstatus och delta i evenemang.';

  @override
  String get enCokOkunan => 'Mest lästa';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Flerspråkigt popup-meddelande publicerat framgångsrikt!';

  @override
  String get sesliOkumaTts => 'Läs högt (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (valutaSym)';

  @override
  String get onizleTest => 'Förhandsgranska (Test)';

  @override
  String get ceviriHatasiE => 'Översättningsfel: e';

  @override
  String get hataE => 'Fel: e';

  @override
  String get sesDosyasiSecilirkenHata => 'Fel vid val av ljudfil: e';

  @override
  String get konumAlinamadiE => 'Det gick inte att få plats: e';

  @override
  String get kayitSirasiVerileriniOnarir => 'Reparationer sparar sekvensdata.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Framgångsrikt levererat till alla användare.';

  @override
  String get anaSayfayaDon => 'Återgå till startsidan';

  @override
  String get yeniSohbetBaslat => 'Starta ny chatt';

  @override
  String get satis => 'FÖRSÄLJNING';

  @override
  String get vazgec => 'Avbryt';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Skriv en kraftfull mening eller citat som kommer att fånga läsarnas uppmärksamhet.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Uppgradera för en annonsfri upplevelse, exklusiva avsnitt och mer.';

  @override
  String get koleksiyonAdi => 'Samlingens namn...';

  @override
  String get yeniYorum => 'Ny kommentar';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Din berättelse kommer att bli synlig för läsarna. Vill du fortsätta?';

  @override
  String get kucult => 'minska';

  @override
  String get sistemOnarildiResult => '✅ System reparerat: resultat[';

  @override
  String get topluSistemMesaji => 'Bulk systemmeddelande';

  @override
  String get str365Gun1Yil => '365 dagar (1 år)';

  @override
  String get burasiHenuzBaglanmadi => 'Denna plats är inte ansluten än!';

  @override
  String get dileOzelTopluBildirim => 'Språkspecifik massavisering';

  @override
  String get mesajIcerigi => 'Meddelandeinnehåll';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Avsnitt du kan lyssna på från mästerröstskådespelare';

  @override
  String get ayarlarYakindaEklenecek => 'Inställningar läggs till snart';

  @override
  String get simdiYukselt => 'UPPGRADERA NU';

  @override
  String get yorumBegenisi => 'Kommentera gilla';

  @override
  String get oynatmaHatasiE => 'Uppspelningsfel: e';

  @override
  String get gorselAfisUrlIstege =>
      'Bild-/bannerwebbadress (valfritt – vanligt)';

  @override
  String get hemenBaslayalim => 'Låt oss komma igång nu!';

  @override
  String get gecersizGorselUrl => '⚠️ Ogiltig bildadress';

  @override
  String get ileri => 'Framåt';

  @override
  String get gumus => 'Silver';

  @override
  String get yazarlar => 'Författare';

  @override
  String get siteyeDon => 'Återgå till webbplatsen';

  @override
  String get destekYaniti => 'Supportsvar';

  @override
  String get kesifAkisindaAlintiPaylasin => 'Dela citat i upptäcktsflödet';

  @override
  String get str1HikayeBaglantisiIstege => '1. Artikellänk (valfritt)';

  @override
  String get usernameStreakGunSeri =>
      '@användarnamn • 🔥 streak day serie • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Förnyas automatiskt varje månad';

  @override
  String get ornIncele => 'Ex: Recension';

  @override
  String get yetiskinIcerik18 => 'Vuxet innehåll (18+)';

  @override
  String get yorumunuzGonderildi => 'Din kommentar har skickats!';

  @override
  String get baskaBirHikayedenIlham => 'Inspirerad av en annan historia';

  @override
  String get baslikVeIcerikBos => 'Titel och innehåll får inte vara tomma!';

  @override
  String get lutfenOnceBirDilde =>
      'Skriv rubrik och meddelande på ett språk först och översätt sedan automatiskt.';

  @override
  String get herkeseGonder => 'SKICKA TILL ALLA';

  @override
  String get kapakFotografi => 'Omslagsfoto';

  @override
  String get cikar => 'INTRESSE';

  @override
  String get henuzYasVerisiBulunmuyor => 'Det finns ingen åldersdata ännu.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Titel (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => 'Ange ett citat eller en teaser-text.';

  @override
  String get mesajiniz => 'Ditt meddelande...';

  @override
  String get hataOlustuE => 'Fel uppstod: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Aviseringar skickas...';

  @override
  String get yalnizcaCodex => 'Endast Codex';

  @override
  String get toplulugunEnCokOkudugu =>
      'De berättelser samhället läser och pratar mest om';

  @override
  String get ortakliktanCikar => 'Avsluta partnerskap';

  @override
  String get bolumKaydedildi => 'Avsnitt inspelat';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Få tillgång till systemadministration, moderering, ekonomi och visa upp verktyg.';

  @override
  String get alintilandi => 'Citerat';

  @override
  String get dahaFazlaGor => 'Se mer';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'Börja med Wizard (Intro + 2 avslutningar)';

  @override
  String get str1Gun => '1 dag';

  @override
  String get gorselGonder => 'Skicka bild';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'DET FINNS INGA PRENUMERATIONSANSÖKNINGAR.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Ljudberättelser och berättelser';

  @override
  String get bolumSilindi => 'Avsnitt raderat';

  @override
  String get ornHarikaHaber => 'Ex: Bra nyheter! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Detaljera din berättelse och dela den med världen';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Upptäck, skriv och dela dina berättelser.';

  @override
  String get hikayeyiGoruntule => 'Visa berättelse';

  @override
  String get bildirimBasligi => 'Aviseringens rubrik';

  @override
  String get ornYeniBolumYayinlandi =>
      'Ex: Det nya avsnittet har släppts, läs det nu! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Nya lysande författare av samhället';

  @override
  String get silinecek => 'Kommer att raderas';

  @override
  String get buPaneleErismekIcin =>
      'Du måste logga in för att komma åt denna panel.';

  @override
  String get str2AlintiTeaserMetni => '2. Citat & Teaser Text';

  @override
  String get henuzAktifOkurVerisi => 'Det finns ingen aktiv läsardata ännu.';

  @override
  String get tirnakIcineAl => '❝ Bifoga det inom citattecken';

  @override
  String get ornBolum4 => 'Ex: Kapitel 4';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ Flerspråkigt meddelande uppdaterat!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ räkna användaren uppdaterad, reparerad saknad profil!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Dolda pärlor med höga poäng som väntar på att bli upptäckta';

  @override
  String get fiyat => 'PRIS (\\)';

  @override
  String get kirpBitisSil => 'Trimma slut (ta bort)';

  @override
  String get kapsamliSistemOnarimi => 'Omfattande systemreparation';

  @override
  String get romanVeyaOykuKurgusu => 'Skapa en roman eller novell';

  @override
  String get str4GorselDegradeTasarimi => '4. Visual & Gradient Design';

  @override
  String get henuzBolumEklenmemis => 'Inga kapitel har lagts till ännu.';

  @override
  String get lutfenBirAlintiVeya1 => 'Skriv gärna en offert eller text.';

  @override
  String get teaserPaylas => 'Dela teaser';

  @override
  String get monetizationAndResponsibilities =>
      'Tjäna pengar, inköp och ansvar';

  @override
  String get voiceMappingsSaved => 'Röstmatchningar inspelade!';

  @override
  String get storyLinkOptional => '1. Artikellänk (valfritt)';

  @override
  String get quoteTeaserTextTitle => '2. Citat & Teaser Text';

  @override
  String get writeCatchySentenceOrQuote =>
      'Skriv en kraftfull mening eller citat som kommer att fånga läsarnas uppmärksamhet.';

  @override
  String get authorNoteOptional =>
      '3. Författarens anteckning/beskrivning (valfritt)';

  @override
  String get addShortNoteOrContext =>
      'Du kan lägga till en kort fotnot eller sammanhang.';

  @override
  String get imageAndGradientDesign => '4. Visual & Gradient Design';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Ladda upp ett anpassat bakgrundsfoto eller anpassa färggradienter.';

  @override
  String get copyrightBelongsToMe =>
      'Upphovsrätten till denna berättelse tillhör mig.';

  @override
  String get matureContent18 => 'Vuxet innehåll (18+)';

  @override
  String get storyContainsMatureContent =>
      'Den här berättelsen innehåller vuxet innehåll.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Exklusiv serie som du bara kan läsa på Codex';

  @override
  String get mostReadAndDiscussedStories =>
      'De berättelser samhället läser och pratar mest om';

  @override
  String get top10ReadStories => 'Topp 10 mest lästa berättelser';

  @override
  String get audioStoriesAndNarrations => '🎙️ Ljudberättelser och berättelser';

  @override
  String get episodesNarratedByMasters =>
      'Avsnitt du kan lyssna på från mästerröstskådespelare';

  @override
  String get magicAdventureSchoolUniverses =>
      'Magi, äventyr, skola och uppslukande universum';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Nya lysande författare av samhället';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Dolda pärlor med höga poäng som väntar på att bli upptäckta';

  @override
  String get manageAccountSecurityPreferences =>
      'Hantera din kontosäkerhet och användarinställningar.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Tjäna pengar på dina verk, öka din författarstatus och delta i evenemang.';

  @override
  String get platformRulesTermsPrivacy =>
      'Plattformsregler, användarvillkor och sekretesspolicyer.';

  @override
  String get accessAdminToolsAndFinance =>
      'Få tillgång till systemadministration, moderering, ekonomi och visa upp verktyg.';

  @override
  String get startNewStory => 'Starta ny berättelse';

  @override
  String get createNovelOrStoryPlot => 'Skapa en roman eller novell';

  @override
  String get shareQuoteInExploreFeed => 'Dela citat i upptäcktsflödet';

  @override
  String get supportReply => 'Supportsvar';

  @override
  String get invalidImageUrlWarning => '⚠️ Ogiltig bildadress';

  @override
  String get incomeHeader => 'INKOMST';

  @override
  String get expenseHeader => 'GÅR';

  @override
  String get salesHeader => 'REA';

  @override
  String get bulkSystemMessage => 'Bulk systemmeddelande';

  @override
  String get sendsNotificationToAllUsers =>
      'Skickar meddelande till alla användare.';

  @override
  String get languageSpecificBulkNotification => 'Språkspecifik massavisering';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Den skickar meddelanden om emojiblommor enligt användarens enhetsspråk.';

  @override
  String get updateRankings => 'Uppdatera rankning';

  @override
  String get repairsRecordOrderData => 'Reparationer sparar sekvensdata.';

  @override
  String get comprehensiveSystemRepair => 'Omfattande systemreparation';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Tar bort all spökdata och synkroniserar räknarna till riktiga data.';

  @override
  String get coverPhotoLabel => 'Omslagsfoto';

  @override
  String get coverPhotoDesc =>
      'Stor bild som visas högst upp i din profil. Rekommenderad: 1500x500px';

  @override
  String get profilePhotoLabel => 'Profilfoto';

  @override
  String get profilePhotoDesc =>
      'Cirkulär avatar som visas i dina berättelser och kommentarer.';

  @override
  String get silverTier => 'silver';

  @override
  String get goldTier => 'guld';

  @override
  String get payAction => 'BETALA';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Denna åtgärd kan inte ångras. Din berättelse, dess kapitel och karaktärer raderas helt.';

  @override
  String get sendAction => 'SKICKA';

  @override
  String get quotedLabel => 'Citerat';

  @override
  String get likesLabel => 'gillar';

  @override
  String get commentLikesLabel => 'Kommentera gilla';

  @override
  String get newReplyLabel => 'Nytt svar';

  @override
  String get chaptersHeader => 'AVSNITT';

  @override
  String get appearanceHeader => 'VISA';

  @override
  String get libraryNav => 'bibliotek';

  @override
  String get evetOkumaEkraninda => 'Ja! På lässkärmen';

  @override
  String get epikDunyalar => 'Episka världar';

  @override
  String get kaldiginYerdenDevamEt => 'Fortsätt där du slutade';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Tiden var en illusion; Vi var två själar förlorade i den illusionen.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'För att redigera prisinställningar måste du först ha publicerat ett betalt originalverk från författarportalen.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Du kan behöva hämta den från eller helt enkelt MainScreen';

  @override
  String get sifremiUnuttum => 'Glömt mitt lösenord?';

  @override
  String get kalbimeDanisirim => 'Jag rådfrågar mitt hjärta';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World är ett speciellt avsnitt som låter dig detaljera en berättelses universum. Den har tre flikar:\\n\\n• Karaktärer: Profiler, egenskaper och relationer för karaktärerna i berättelsen.\\n• Värld och ordbok: Termer, platser och begrepp som är specifika för berättelsen.\\n• Tidslinje: Kronologisk ordning på händelserna i berättelsen.\\n\\nPå berättelsens detaljsida.';

  @override
  String get tartismaCodex => 'Diskussion - Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Kapitel';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Fel för författarskapsmärket: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'PRESTANDAMÄTTER';

  @override
  String get hikayeDiliniSecin => 'Välj berättelsespråk';

  @override
  String get maceraVeKesif => 'Äventyr och utforskning';

  @override
  String get baglanmadi => 'Inte ansluten!';

  @override
  String get islemIptalEdildi => 'Transaktionen har avbrutits.';

  @override
  String get googlePlayStoreGuvenli => 'Google Play Butik Säker betalning';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Registrerad användare';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Sluttiden måste ligga före start!';

  @override
  String get kuslar => 'fåglar';

  @override
  String get ispanya => 'Spanien';

  @override
  String get ctrOrani => 'CTR-hastighet';

  @override
  String get premium => 'Premium\\';

  @override
  String get hizliGecildi => 'DET VAR SNABBT';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Lås upp med $coinCost mynt';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Tillagd: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Bakgrundsmeddelandehanterarfel: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'Massinköpsrabatt (hela boken)';

  @override
  String get aytugCan => 'Aytug Can';

  @override
  String get empatiVeSefkat => 'Empati och medkänsla';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Otillräckliga medel eller ett fel har inträffat.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Gör det här avsnittet endast för dina prenumeranter.';

  @override
  String get codexCoinPackage => 'Codex myntpaket';

  @override
  String get muzikZatenCaliyor => 'Musiken spelas redan.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Försäljningsrapporter';

  @override
  String get subscriptionpricecoins => 'prenumerationPrisCoins';

  @override
  String get goToProfileSettings =>
      'Gå till Profil > Inställningar > Språk för att växla mellan turkiska, engelska och andra språk som stöds.';

  @override
  String get hakkimizda => 'Om oss';

  @override
  String get kategori => 'Kategori';

  @override
  String get guvendigimInsanlaraSorarim => 'Jag frågar folk jag litar på';

  @override
  String get kalpCarpintisi => 'Hjärtklappning';

  @override
  String get sistemTemaAyarlari => 'System- och temainställningar';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x hastighet';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Mynt';
  }

  @override
  String get butonuylaErisebilirsiniz => 'Du kommer åt den med knappen.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Om du inte ser e-postmeddelandet i din inkorg, kontrollera din **Spam**-mapp.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg sedan';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Vilket vapen skulle du välja i strid?';

  @override
  String get insanSesiniOnPlana => 'Tar den mänskliga rösten i förgrunden';

  @override
  String get ilkHikayeniziOlusturmakIcin =>
      'För att skapa din första berättelse';

  @override
  String get aylikAbonelik => 'månadsabonnemang';

  @override
  String get gonderiniYenidenPaylasti => '] delade vidare ditt inlägg.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Populärt strömningsfel: $e';
  }

  @override
  String get istatistiklerPerformans => 'Statistik & prestanda';

  @override
  String get butonunuKullanin => 'Använd knappen.';

  @override
  String get morRuya => 'Lila dröm';

  @override
  String get ruyalarindaNeGorursun => 'Vad ser du i dina drömmar?';

  @override
  String get liderBenYonetirim => 'Ledare – jag leder';

  @override
  String get studyoYankisi => 'Studio Echo';

  @override
  String get yazarinMelekYatirimcisiOl => 'Bli författarens ängelinvesterare';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex-mynt krediteras ditt konto automatiskt varje månad.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Du kan komma åt dina aviseringar från klockikonen i det övre fältet. Du kommer att få meddelanden om händelser som nya följare, avsnitt som gillas, kommentarer och matcher.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Börja skriva dina kapitel genom att välja ett av formaten. Du kan formatera din text med den avancerade rich text-redigeraren.';

  @override
  String get baskalariniKorumayaCalisirim => 'Jag försöker skydda andra';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Du har inte skrivit den här delen av berättelsen än...';

  @override
  String get digerBelirtilmemis => 'Annat / Ospecificerat';

  @override
  String get hikayeTamamlandiMi => 'Är berättelsen komplett?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Fel vid hämtning av profil: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Du kan ta bort ditt konto permanent från Profil > Inställningar > Kontohantering. Lösenordsverifiering krävs för radering. Denna åtgärd är oåterkallelig och alla dina berättelser, kommentarer och data kommer att raderas permanent.';

  @override
  String get abonelikBasarili => 'Prenumerationen lyckades!';

  @override
  String get esi => 'fru';

  @override
  String get sirlar => 'hemligheter';

  @override
  String get enKaliteliGorunumIcin =>
      'För bästa bildkvalitet rekommenderar vi att du väljer en bild med förhållandet 1:1 (kvadrat) och minst 1080x1080px i storlek.';

  @override
  String get rusca => '🇷🇺 ryska (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'Kort beskrivning (Synopsis / Blurb)';

  @override
  String get kalkisaSonOnSaniye =>
      'Tio sekunder till start. Jag såg inte tillbaka förrän världen blev en liten blå prick nedanför. Vi var de sista människorna i livet.';

  @override
  String get ogle => 'middagstid';

  @override
  String get eserUcretlendirmesi => 'Prissättning för arbete';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.resterande dagar dagar';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'INTE ansluten till någonstans (tryck för att välja)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Angel Investors of the Story (Boss Wall)';

  @override
  String get yonetimPaneli => 'Administrationspanel';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'Verifieringsmailet har skickats igen. Kontrollera din inkorg.';

  @override
  String get yeniProfilCercevenAktif => 'Din nya profilram är aktiv!';

  @override
  String get karanlikOrmanaDogruKossun =>
      'Låt honom springa mot den mörka skogen';

  @override
  String get yasSiniri => 'Åldersgräns';

  @override
  String get kategori1 => 'KATEGORI *';

  @override
  String get seftali => '🍑 Persika';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'framgångsrikt';

  @override
  String get ispanyolcaEs => 'spanska (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Alla annonser tas bort, oavbruten läsupplevelse.';

  @override
  String get ortalamaOkunmaHikaye => 'MEDELLÄST / BERÄTTELSER';

  @override
  String get derinSulardaGecenBir => 'En kamp för överlevnad på djupa vatten.';

  @override
  String get cevrimici => ') • Online';

  @override
  String get gecmistenSil => 'Ta bort från historiken';

  @override
  String get sosyalMedyaBaglantilar => 'Sociala medier och länkar';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle är live! Börja läsa nu.';
  }

  @override
  String get userProfileSynced => '👤 Användarprofil synkroniserad';

  @override
  String get kapakResmi => 'OMSLAGSBILD';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Profil - Codex';
  }

  @override
  String get yazili => 'skriven';

  @override
  String get tartismaKonusu => 'Ämne för diskussion';

  @override
  String get googlePlayUzerinden => 'via Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Lyssna från $widget.storyTitle - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Massrabatt';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'paragrafer.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Berättelsens titel';

  @override
  String get hizSpeed => 'Hastighet';

  @override
  String get yeniMesajYaz => 'Skriv nytt meddelande';

  @override
  String get yildizTozuGunlukleri => 'Stardust Chronicles';

  @override
  String get affederimHerkesHataYapar => 'Jag är ledsen, alla gör misstag';

  @override
  String get topluBildirimGonder => 'SKICKA MASSANMÄLAN';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Mysterious Island: First Step';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Notifieringstillstånd beviljat!';

  @override
  String get magarayaSaklan => 'gömma sig i grottan';

  @override
  String get arabic1 => 'arabiska';

  @override
  String get kitapOkurArastirmaYaparim => 'Jag läser böcker och forskar.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Mynt / Kapitel';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(visningar) Visningar';
  }

  @override
  String get earnedcoins => 'tjänade Mynt';

  @override
  String get birHikayeninDetaySayfasinda => 'På detaljsidan i en berättelse';

  @override
  String get arkadaslarimlaVakitGeciririm => 'Jag umgås med mina vänner';

  @override
  String get geriBildirimlerIletisim => 'Feedback & kontakt';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Månatlig prenumerationsavgift (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Fel vid radering av massmeddelanden (en del kan redan ha tagits bort): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Du kan skapa en ny berättelse genom att klicka på knappen. Lägg till titel, omslagsbild, kategori, taggar och karaktärsinformation till din berättelse. Sedan';

  @override
  String get satinAlmalarGeriYukleniyor => 'Återställer köp...';

  @override
  String get bolumlerHalinde => 'i sektioner';

  @override
  String get okumaEkranininAltKismindaki =>
      'Du kan kommentera avsnittet genom att klicka på kommentarsikonen längst ner på lässkärmen. Du kan också välja ett stycke i texten och lämna en inlinekommentar direkt till det avsnittet.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Fel vid synkronisering av användarprofil: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Tyst synkroniseringsstatistikfel: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Veckolista';

  @override
  String get toplamBegeni => 'Totalt antal gilla-markeringar';

  @override
  String get okuyucuSeviyeGruplariRpg => 'LÄSARNIVÅGRUPPER (RPG)';

  @override
  String get ingilizceEn => 'engelska (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'Med en uppfinning som förändrade världen';

  @override
  String get mutluDonus => 'Happy Return';

  @override
  String get terkSayisi => 'Antal avhopp';

  @override
  String get karanlikSular => 'Mörka vatten';

  @override
  String get studyoMikseri => 'Studio Mixer';

  @override
  String get golgeSehir => 'Shadow City';

  @override
  String get hikayeBasariylaYayinlandi =>
      'Berättelsen har publicerats framgångsrikt!';

  @override
  String get zirveOdakClimax => 'TOPPFOKUS (KLIMAX)';

  @override
  String get okumayaHazirMisin => 'Är du redo att läsa?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Lägg till medförfattare som du kan skriva eller redigera din berättelse med.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Användarnamnsändringar är begränsade. Efter $days kan du välja ett nytt namn.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'Jag blev ]! Vilken karaktär är du? #Codex';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'När jag stod på universums sista kant fanns det inget kvar att se tillbaka på.';

  @override
  String get kitaplar => 'BÖCKER';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Användarprofil cachad: $cachedUser.användarnamn';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin är en virtuell valuta i appen. Du kan tjäna på följande sätt:\\n\\n• Daglig inloggning\\n• Läsa berättelser\\n• Kommentera\\n• Tjäna prestationsmärken\\n• Högt placerad på topplistan\\n\\nOckså Coin Store\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Du kan skicka ett mynttips till författaren genom att klicka på ikonen. Det är ett bra sätt att stödja författaren.';

  @override
  String get tumVerileriToplarim => 'Jag samlar in all data';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match är en social funktion som låter dig matcha med andra läsare med liknande lässmak. Du kan gilla eller passera andra användare med det Tinder-liknande svepgränssnittet. Om det finns en ömsesidig like kommer du att matchas och du kan starta en chatt direkt. Du kan ange önskad genre och språkkriterier med filterinställningar.';

  @override
  String get populer => 'POPULÄR';

  @override
  String get dunya => 'världen';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Du har inte lagt till ett läsarbeslut än.\\nDu kan lägga till maximalt 2 olika sätt.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Kunde inte skapa AudioPlayer: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Prenumerationen hanteras via Google Play. Den förnyas automatiskt om den inte avbryts minst 24 timmar före utgångsdatumet.';

  @override
  String get buyu => 'magi';

  @override
  String get yuksekOnemliBildirimler => 'Höga viktiga meddelanden';

  @override
  String get isimsiz => 'Namnlös';

  @override
  String get belcika => 'Belgien';

  @override
  String get ucretlendirmeBasariylaGuncellendi => 'Priset har uppdaterats! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink an email gesendet. Bitte überprüfen Sie Ihren Posteingang (och Spam-Ordner) och klicka Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Välj Gradient Color';

  @override
  String get yazardanOzel => '📖 Special från författaren';

  @override
  String get ozelLinkUrlHttps => 'Anpassad länkadress (https://...)';

  @override
  String get etiketler => 'TAGGAR';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ System reparerat: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Jag kommer att vidta åtgärder omedelbart';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Story Search-fel: $e';
  }

  @override
  String get bildirim => 'meddelande';

  @override
  String get hayattaEnOnemliDegerin =>
      'Vilket är ditt viktigaste värde i livet?';

  @override
  String get buBolumSadeceYazarin =>
      'Detta avsnitt är exklusivt för författarens prenumeranter. Du måste prenumerera på författaren för att läsa den.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] svarade på kommentaren: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'ikon på lässkärmen för att skicka ett mynttips till författaren. det\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'E-postmeddelandet har inte verifierats ännu. Klicka på länken i din inkorg.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Lista och hantera användare som du har blockerat.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Jag kunde inte ta blicken från honom. Det var bara vi två i regnet och det var som att tiden hade stannat.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio är ett professionellt verktyg som låter dig spela in din berättelse med ljud. Du kan spela in ljud, pausa det, lägga till markörer, justera hastigheten och redigera din inspelning. Inspelade ljud kan läggas till delar av din berättelse som röstberättelse.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Det gick inte att skicka återställningsmail:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Fel: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'Klart!';

  @override
  String get instagramKullaniciAdi => 'Instagram användarnamn';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar e-post också verificação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Meddelande mottaget i bakgrunden: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Fel vid skapande av chatt: Inga användardata hittades';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- födelsedatum=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Bara ljudplugin hittades inte: $e';
  }

  @override
  String get profildekiKanalAdi => 'Kanalnamn i profil';

  @override
  String get yonet => 'Hantera';

  @override
  String get yazarAdiVeyaKullanici =>
      'Ange författarens namn eller användarnamn';

  @override
  String get hikayeAyarlariMetaVerileri =>
      'Berättelseinställningar och metadata';

  @override
  String get toplulukGundemi => 'Samhällets agenda';

  @override
  String get userProfileSynced1 => '✅ Användarprofil synkroniserad';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Argumentsökningsfel: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Om din berättelse är komplett, aktivera det här alternativet.';

  @override
  String countKullanici(int count, String pct) {
    return '$count användare (%$count)';
  }

  @override
  String get caylak => 'rookie';

  @override
  String get baslangicSecildiIlerletip => 'Start vald. förskott';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'När du har bekräftat kommer det angivna beloppet att dras från din plånbok. Ditt stöd når författaren direkt!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Musiktjänst inte tillgänglig - hoppade över.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Indatafil hittades inte: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Du har redan en kanal. Du kan bara skapa en kanal.';

  @override
  String get enAktifKullanicilarOkuma => '⏱️ MEST AKTIVA ANVÄNDARE & LÄSTID';

  @override
  String get toplamBolum => 'TOTALA SEKTION';

  @override
  String get emailAdresineBirDogrulama =>
      'Vi har skickat en verifieringslänk till e-post. Kontrollera din inkorg (och spam) och klicka på länken.';

  @override
  String get isiHaritasi => 'Värmekarta';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'I interaktiva berättelser bestämmer läsarna historiens gång med de val de gör.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Författare kan omvandla en del av myntinkomsten från sina låsta sektioner till riktiga pengar. Du kan se dina bruttointäkter, skatteavdrag och nettoinkomster på din plånboksskärm. Du kan skapa en begäran om uttag när du når minimibeloppet.';

  @override
  String get favoriRepligimOldu => 'Det blev min favoritlinje';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Meddelandetext ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Mynt';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Läs tusentals originalberättelser, skriv din egen värld och interagera med en stor gemenskap av läsare.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutesmin sedan';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Felanvändarprofil: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Vad är din första reaktion när du stöter på en fara?';

  @override
  String get maincharacters => 'huvudkaraktärer';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ STAD OCH LAND DISTRIBUTION';

  @override
  String get deniseFrancais => 'Denise (Français)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Få tillgång till alla administrativa verktyg inklusive statistik, försäljning, begäranden om uttag, författarbekräftelser, skyltfönster och systeminställningar.';

  @override
  String get kelimelerDiplomasiEnIyi => 'Ord — diplomati är det bästa vapnet';

  @override
  String get barisGetirenBirLider => 'Som en ledare som ger fred';

  @override
  String get abonelikBasvurulari => 'Prenumerationsapplikationer';

  @override
  String get icerikBos => 'Innehållet är tomt...';

  @override
  String get silver => 'SILVER';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'user_profile$userId';
  }

  @override
  String get finansalGelirPipeline => 'FINANSIELL INKOMSTPIPELINE';

  @override
  String get emojiEkleHizliDokun => 'Lägg till emoji (snabbtryck):';

  @override
  String get ortalamaBegeniHikaye => 'MEDEL LIKES / STORIES';

  @override
  String get murdum => '🌙 Plommon';

  @override
  String get epostamiDogruladim => 'Jag har verifierat min e-post';

  @override
  String get buEserUcretsizdirGelir =>
      'Detta arbete är gratis. För att se intäktsstatistik måste du göra produkten premium/betald från inställningspanelen.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Låsa upp alla kapitel för $price-mynt? (20% rabatt!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Det gick inte att hämta användarräknare i CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'UNDER GRANSKNING';

  @override
  String get premiumUyeliginizAktif => 'Ditt premiummedlemskap är aktivt!';

  @override
  String get enPopuler => 'Mest populära';

  @override
  String get ispremium => 'är Premium';

  @override
  String get bizeUlasin => 'Kontakta oss';

  @override
  String get sesiTakipEt => 'följ rösten';

  @override
  String get startingCharacterSession => '🤖 Startar karaktärssession...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Profilladdningsfel: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Du kan chatta en-mot-en med andra användare via meddelanden i appen. Du kan också delta i gruppchattar genom att gå med i community-kanaler. Kanaler är organiserade kring specifika ämnen.';

  @override
  String get yeniKesifler => '✨ Nya upptäckter';

  @override
  String get okumaAlaniGenisligi => 'Läsområdets bredd';

  @override
  String kesfetHatasiE(Object e) {
    return 'Upptäcksfel: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Leaderboarden rankar författare enligt olika mätvärden:\\n\\n• Antal ord\\n• Antal verk\\n• Antal läsningar\\n• Antal kapitel\\n• Recensionspoäng\\n• Antal kommentarer\\n• Antal följare\\n\\nDu kan filtrera genom att välja olika mätvärden. De tre bästa användarna är speciellt presenterade på pallen.';

  @override
  String get bolumBasinaUcret => 'Pris per avsnitt';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays dagar sedan';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Bli en supporter med Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Codex Style Kommentarer';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Varning: Att skriva förgrenade berättelser kräver seriöst fokus och planering. Det är en mycket svår art. Rekommenderas endast för erfarna skribenter.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Du kan aktivera högläsningsläget genom att klicka på högtalarikonen i verktygsfältet på lässkärmen. Appen läser avsnittet högt för dig. Du kan justera läshastigheten och volymen. Dina framsteg sparas automatiskt.';

  @override
  String get kategoriOlustur => 'Skapa kategori';

  @override
  String get premiumexpirydate => 'premiumExpiryDate';

  @override
  String get premiumSubscriptionProductNot =>
      'Premiumprenumerationsprodukt hittades inte';

  @override
  String get buOzellikSuAn =>
      'Den här funktionen är för närvarande inaktiverad av administratören.';

  @override
  String get premiumBenefits => 'Premiumförmåner';

  @override
  String get katiliSimdiAnladim => 'Jag förstår mördaren nu';

  @override
  String get gemiSeniFarkEtti =>
      'Fartyget märkte dig! Du återförenades med din familj och ett säkert hem.';

  @override
  String get onceki => 'Föregående';

  @override
  String get satirAraligi => 'Linjeavstånd';

  @override
  String get str0Bolum => '] ?? 0 Sektion';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Du kan uppdatera ditt användarnamn, biografi, profil och omslagsfoto genom att klicka på knappen.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Initieringsfel: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Köp kunde inte återställas: $e';
  }

  @override
  String get guncellendi => 'Uppdaterad';

  @override
  String get ozetBlurb => 'SAMMANFATTNING / BLURB';

  @override
  String get henuzAktifVeyaKayitli =>
      'Det finns inga aktiva eller registrerade meddelanden ännu';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI låter dig ha AI-driven chatt med berättelsekaraktärer. AI-modellen fungerar direkt på din enhet (Codex AI 2B), kräver inget internet och din data lämnar inte din enhet. Du kan komma åt karaktärchatten från berättelsens detaljsida.';

  @override
  String get gencKizEdebiyati => 'Unga flickor Litteratur';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Ljudavsnitt: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'Se alla >';

  @override
  String get bilgiler => 'INFORMATION';

  @override
  String get aksam => 'kväll';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Ange din e-postadress för att få en länk för återställning av lösenord.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Kapitel ($count.length)';
  }

  @override
  String get bilinmiyor => 'OKÄNT';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Undersök din läsekrets, interaktioner och din berättelses tillväxtdiagram.';

  @override
  String get kaydirarakHikayeKesfet => 'Upptäck berättelser genom att svepa';

  @override
  String get dil => 'SPRÅK *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Ljudinstallationsfel: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Estetiska lästeman';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] kommenterade hans inlägg: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'Den digitala världen av litteratur och fantasi';

  @override
  String get vitrinIcerik => 'SHOWCASE & INNEHÅLL';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Ljudavsnitt: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'FÖRVALTNINGSMENY';

  @override
  String get ozelKoleksiyonlar => 'Särskilda samlingar';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Skriv en tagg och Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Fel vid återställning av märke: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Nytt kapitel!';
  }

  @override
  String get characterThoughts => 'KARAKTÄRTANKER';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. KAPITEL';
  }

  @override
  String hataOlustu(String error) {
    return 'Ett fel uppstod: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Diskussion - Codex';
  }

  @override
  String get fiyatUsd => 'Pris (\$ USD)';

  @override
  String get gunBatimi => 'solnedgång';

  @override
  String get netKazanc => 'Nettoresultat';

  @override
  String get onceAnalizEderim => 'Jag analyserar först';

  @override
  String get kapiCalma => 'Dörr knackar';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'När alla dörrar var stängda började stjärnor lysa genom fönstren.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Ålder 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Spåra ditt saldo och hantera dina betalningsförfrågningar.';

  @override
  String get kapagiDegistir => 'Byt kåpa';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Apple-inloggningsfel: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Det gick inte att spara hela profilen: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTISK] ProfileCheckWrapper -> Återvändande AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'Särskilda fördelar för prenumeranter:';

  @override
  String get cinsiyetDagilimi => 'KÖNSFÖRDELNING';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Special Boss Badge som lyser i kommentarer och profil';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Spelarens avyttringsfel: $e';
  }

  @override
  String get youCanCreateReading =>
      'Du kan skapa läslistor från din profil eller sektionen Utforska. Skapa temasamlingar att dela med andra användare (t.ex.';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Redaktörsladdningsfel: $e';
  }

  @override
  String get yazarStudyosu => 'Writer Studio';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Läs om hur din data behandlas.';

  @override
  String get yoneticiPaneliCodex => 'Adminpanel - Codex';

  @override
  String get aliciBulunamadi => 'Köparen hittades inte';

  @override
  String get buHikayeyiVeDiger =>
      'För att läsa den här historien och andra kapitel, vänligen logga in på ditt Codex-konto.';

  @override
  String get hikayeSayfasindaki => '👑 På berättelsesidan';

  @override
  String get epostaniziDogrulayin => 'Verifiera din e-post';

  @override
  String get yanitAlinamadi => 'Inget svar mottaget.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Delningsfel: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Hantera prenumerationsinställningar';

  @override
  String bolumI1(Object i) {
    return 'Avsnitt $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Chattmotorn kunde inte starta. Försök igen genom att stänga och öppna programmet.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium ger följande förmåner med en månadsprenumeration:\\n\\n• Annonsfri upplevelse\\n• 45 Codex Coins varje månad\\n• Speciellt premiummärke på din profil och kommentarer\\n\\nPrenumerationen hanteras via Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'Verificação reenviado e-post. Verifique sua caixa de entrada.';

  @override
  String get francais => 'frençais';

  @override
  String get yetersizCodexCoinBakiyesi => 'Otillräckligt Codex Coin-saldo.';

  @override
  String get bolumdekiDigerOkurlar => 'Andra läsare i sektionen';

  @override
  String get kategorisiz => 'Okategoriserad';

  @override
  String get yasGruplari => 'ÅLDERSGRUPPER';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Månatlig prenumerationsavgift (Codex Coin):';

  @override
  String get isaret => 'tecken';

  @override
  String get parazitFiltresi => 'Brusfilter';

  @override
  String paragrafIndex1(int index) {
    return 'Stycke #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => 'Balanserat flöde';

  @override
  String get okumaEkranindaBirMetin =>
      'Välj en textbit på lässkärmen genom att trycka länge på den';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Du kan spara berättelsen på din enhet genom att klicka på nedladdningsknappen på berättelsens detaljsida. Nedladdade berättelser kan läsas utan internetuppkoppling. Du kan komma åt alla berättelser du har laddat ner från fliken Bibliotek > Nedladdningar.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Följ strömningsfel: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Jag analyserar situationen och försöker förstå varför';

  @override
  String get ilkYorumuSenYaz => 'Bli först med att kommentera! ✨';

  @override
  String get erisimi => 'tillgång';

  @override
  String get codexcoins => 'codexmynt';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Kontrollfel för autentiseringsstatus: $e';
  }

  @override
  String get eBasin => 'Tryck på .';

  @override
  String get kaydetVeUygula => 'SPARA OCH ANSÖK';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Kommentar';
  }

  @override
  String get biyografiHakkimda => 'Biografi / Om mig';

  @override
  String get kararlilikVeGuc => 'Beslutsamhet och styrka';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Stöd berättelsen i ett tidigt skede och få speciella privilegier!';

  @override
  String get characteranalysis => 'karaktärsanalys';

  @override
  String get edebiEstetikYaziTipleri => 'Litterära och estetiska teckensnitt';

  @override
  String paragraphsidxviews(Object idx) {
    return 'paragrafer.$idx.visningar';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) Minuter / Användare';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 Spanska (Español)';

  @override
  String get pasif => 'PASSIV';

  @override
  String get studyodanCik => 'Lämna studion?';

  @override
  String get hedefKitleyiSecin => 'Välj målgrupp';

  @override
  String get yuzlesirimDogrudanKonusurum =>
      'Jag konfronterar, jag talar direkt';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.length Resultat)';
  }

  @override
  String get takipEdiliyor => 'FÖLJS';

  @override
  String get premiumAvantajlari => 'Premiumförmåner';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Du kan börja skriva direkt genom att trycka på de platser vi markerat!';

  @override
  String get isminiSuAnGeri => 'Du kan få tillbaka ditt namn nu.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(gillar) Gillar';
  }

  @override
  String get henuzYeniBirAktivite => 'Det finns inga nya aktiviteter ännu.';

  @override
  String get str3544Yas => '35 - 44 år';

  @override
  String get francais1 => '🇫🇷Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Genom att publicera dina kapitel regelbundet och svara på dina läsares kommentarer ökar din berättelses upptäcktsgrad med 60 %.';

  @override
  String get gecersizDugum => 'Ogiltig nod!';

  @override
  String get okuyucuSayfasi => 'Läsarsida';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Cache clearAll-fel: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Byt namn på kategori';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'Skicka verifieringse-post igen';

  @override
  String get authorispremium => 'authorIsPremium';

  @override
  String get llBeDirectedTo => 'kommer att skickas till Myntbutiken.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Administratörspanelen är endast tillgänglig för systemadministratörer. Du har inte behörighet att komma åt den här sidan.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Fel vid hämtning av användarinlägg: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 år sedan';
  }

  @override
  String get paragraphindex => 'paragrafindex';

  @override
  String get yeniPaketEkle => 'Lägg till nytt paket';

  @override
  String get coin => 'Mynt';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Se och lyssna på de mest slående citaten och ljudtrailers av berättelserna i rullformat.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName publicerade en ny berättelse: $authorName';
  }

  @override
  String get buycoins => 'köpa Mynt';

  @override
  String get henriFrancais => 'Henri (Français)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'System Management & Control Station';

  @override
  String get hikayeBulunamadi => 'Ingen berättelse hittades.';

  @override
  String get italyancaIt => 'italienska (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Intäktstips: Din omvandlingsfrekvens är $conversionRate.toStringAsFixed(1)%! Överväg att justera kapitelprissättningen från 5 till 8 mynt för att öka nettoinkomsten med nästan 60 %.';
  }

  @override
  String get karakterAdiYazipEnter => 'Skriv teckennamn och Enter';

  @override
  String get arapca => '🇸🇦 arabiska (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Vill du låsa upp alla kapitel med $price-mynt? (20% rabatt!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Skrivstudio - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Kunde inte skapa lösenord: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Mynt / Kapitel';
  }

  @override
  String get bildirimlerCodex => 'Meddelanden - Codex';

  @override
  String get okumaModuTercihi => 'LÄSSLÄGE PREFERENSER';

  @override
  String get ilkBolumeTiklaVe =>
      'Klicka på det första kapitlet och börja berätta din historia.';

  @override
  String get istatistik => 'STATISTIK';

  @override
  String get suresiDoldu => 'UTGÅTT';

  @override
  String get epostaGonder => 'Skicka e-post';

  @override
  String get newProfileFrameUnlocked => 'Ny profilram upplåst!';

  @override
  String get coinMagazasiCodex => 'Myntaffär - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length har lagts till i samlingen';
  }

  @override
  String get sistemDuyurusu => 'Systemmeddelande';

  @override
  String get hikayeOzeti => 'BERÄTTELSESAMMANFATTNING';

  @override
  String get spirituel => 'andlig';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Codex-mynt läggs automatiskt till ditt konto varje månad.';

  @override
  String get henuzCody => 'Cody ännu';

  @override
  String get sagUstMenudekiCekmece => 'Från lådans meny i den övre högra menyn';

  @override
  String get oGeceSokakLambalari =>
      'Gatubelysningen slocknade aldrig den natten. Men mörkret var skarpare än någonsin. Jag visste inte vad som väntade mig...';

  @override
  String get ingilizceEnglish => '🇬🇧 engelska';

  @override
  String get goToProfileSettings1 =>
      'Gå till Profil > Inställningar > Kontohantering för att permanent radera ditt konto. Lösenordsverifiering krävs. Den här åtgärden kan inte ångras och kommer att ta bort alla dina berättelser, kommentarer och data permanent.';

  @override
  String get birDildeYazinTek =>
      'Skriv på ett språk så översätts det automatiskt till alla språk med ett klick.';

  @override
  String get yourPremiumMembershipIs => 'Ditt premiummedlemskap är aktivt!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIC] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Val av profilbildsfel: $e';
  }

  @override
  String get editorunSeckileri => 'Redaktörens val';

  @override
  String get begeniOrani => 'Gilla Betygsätt';

  @override
  String get someChaptersInOriginal =>
      'Vissa kapitel i originalseriens berättelser kan vara låsta. Du kan låsa upp dem genom att spendera mynt. När du trycker på ett låst kapitel visas det önskade myntbeloppet. Om du inte gör det';

  @override
  String get kaderiniSec => 'VÄLJ DITT ÖDE';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Aviseringsfel: $e';
  }

  @override
  String get yazarBulunamadi => 'Författaren hittades inte.';

  @override
  String get diplomatikBirSekildeCozum =>
      'Jag kommer att hitta en lösning diplomatiskt';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Synkroniseringsfel för användarprofil: $e';
  }

  @override
  String get hizliEmojiEkle => 'Lägg till Quick Emoji:';

  @override
  String get latestversion => 'senaste versionen';

  @override
  String get buKanalUygulamaIci => 'Den här kanalen är för varningar i appen.';

  @override
  String get kilicDogrudanVeGuclu => 'Svärd - direkt och kraftfull';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Fel vid laddning av användarprofil: $e';
  }

  @override
  String get suresiz => 'På obestämd tid';

  @override
  String get duyurular => 'MEDDELANDEN';

  @override
  String get bilinmeyenYazar => 'Okänd författare';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Du kan skapa läslistor från din profilsida eller sektionen Utforska. Du kan förbereda tematiska listor och dela dem med andra användare (t.ex.';

  @override
  String get gizliSehir => 'Hemlig stad';

  @override
  String get toUpdateYourUsername =>
      'för att uppdatera ditt användarnamn, biografi, profilfoto och omslagsbild.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Mynt';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Konstiga ljud som kommer från träden skrämmer dig. Vad ska du göra?';

  @override
  String get kesfetCodex => 'Upptäck - Codex';

  @override
  String get cevriliyor => 'Översätter...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Mynt';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Pris ($currencySym)';
  }

  @override
  String get grossCoins => 'bruttomynt';

  @override
  String get linkDeRedefinicoEnviado =>
      'Omdefinieringslänk till e-post. Verifiering av spam.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'Ett lugnt liv med nära och kära';

  @override
  String get immersifKaydirma => 'Immersive Shift';

  @override
  String get platformPayi30 => 'Plattformsandel (30 %)';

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
  String get issizSahil => 'Öde strand';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic$currentUserId';
  }

  @override
  String get kagit => '📄 Papper';

  @override
  String get ozetHizliAksiyon => 'Sammanfattning & snabb åtgärd';

  @override
  String get profilEkraninizda => 'På din profilskärm';

  @override
  String get enCokBegeniAlan => 'MEST GILLADE FÖRFATTARE';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Bulkmeddelande';

  @override
  String get ask => '#kärlek';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Hantera - Codex';
  }

  @override
  String get silindi => ']!) (Raderad)';

  @override
  String get etkilesim => 'INTERAKTION';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Upptäck - Codex';
  }

  @override
  String get matchprofile => 'matchprofil';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Du har inte en publicerad berättelse. Cody också självständigt';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Du kan bjuda in vilken författare du vill genom att använda knappen.';

  @override
  String get platformOzeti => 'SAMMANFATTNING AV PLATTFORMEN';

  @override
  String get sessizOkumaOdasiSilent => 'Silent Reading Room (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Hej, jag heter $characterName. Det här är min röst.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Du kan ändra applikationsspråket mellan turkiska, engelska eller andra språk som stöds i avsnittet Profil > Inställningar > Språk.';

  @override
  String get kesifAkisi => 'Discovery Stream';

  @override
  String get str14GunlukOkumaGrafigi => '14 dagars läsdiagram';

  @override
  String get marsGunlukleri => 'Mars Chronicles';

  @override
  String get ruscaRu => 'ryska (RU)';

  @override
  String get str2534Yas => '25 - 34 år';

  @override
  String get sikSorulanSorular => 'Vanliga frågor';

  @override
  String get sicakKumlarVeUcsuz =>
      'Varm sand och oändligt hav... Det finns en siluett vid horisonten.';

  @override
  String get toplamOkunma => 'Totalt antal läsningar';

  @override
  String genderprofiledata(Object profileData) {
    return '- kön=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'För att prenumerera på författaren, vänligen prenumerera via Codex mobilapplikation.';

  @override
  String get tiktokKullaniciAdi => 'TikTok användarnamn';

  @override
  String get kapali => 'Stängt';

  @override
  String get kapakResmiIcin169 =>
      'För omslagsbilden rekommenderas att du väljer en högupplöst bild med ett 16:9-förhållande (Widescreen) (Ex: 1920x1080px).';

  @override
  String get emelKadin => 'Emel (kvinna)';

  @override
  String get esyazar => 'Medförfattare';

  @override
  String get profilepic => 'profilbild';

  @override
  String failedToUpdateUser(Object e) {
    return 'Det gick inte att uppdatera användarräknaren i CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'Tryck på på din profilskärm';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Strömningsrekommendation: %$completionRate av läsarna läser boken till slutet. Du kan stärka cliffhanger (nyfikenhetselement) priserna i de första kapitlen.';
  }

  @override
  String get yeniEklenenler => 'Nyligen tillagd';

  @override
  String get insiraSeuEmailPara =>
      'Insira seu e-mail para receber um link de redefinição.';

  @override
  String get authorsCanConvertA =>
      'Författare kan omvandla en del av myntintäkterna från sina låsta kapitel till riktiga pengar. På skärmen Wallet kan du se dina bruttointäkter, skatteavdrag och nettointäkter. När du når minimigränsen kan du skicka in en begäran om uttag.';

  @override
  String get enCokYorumAlan => 'FÖRFATTARE MED FLEST KOMMENTARER';

  @override
  String get abonelik => 'PRENUMERATION';

  @override
  String get tekrarGonderSecondss => 'Skicka igen (sekunder)';

  @override
  String get appleAppStoreGuvenli =>
      'Apple App Store Säker betalning (StoreKit)';

  @override
  String get cince => '🇨🇳 kinesiska (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Grattis! Du har blivit den officiella ängelinvesteraren för $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'Logga in för att läsa';

  @override
  String get yayindanAl => 'Hämta';

  @override
  String get oglu => 'son';

  @override
  String get stratejikOyunlarOynarim => 'Jag spelar strategiska spel';

  @override
  String tokenHatasiE(Object e) {
    return 'Tokenfel: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Välj en annan röst för varje karaktär. Under TTS-läsning läses dialoger automatiskt med den parade rösten.';

  @override
  String get kizi => 'dotter';

  @override
  String get hazirDegradeTemalari => 'Klara gradientteman';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.längd stycke';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Biblioteksåtgärdsfel: $e';
  }

  @override
  String get ayarlarCodex => 'Inställningar - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Öka din nettoinkomst med 60 % genom att öka';

  @override
  String get telifSecin => 'Välj upphovsrätt';

  @override
  String get anaKategori => 'Huvudkategori';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Exempel: 1 veckas tidig tillgång till nya avsnitt, rätten att namnge karaktären...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Valutakursuttagsfel: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Plattformsfel (musik): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: initieringen tog slut efter 15 sekunder';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Använd alternativet. Användarna du har blockerat kan hanteras i Inställningar > Blockerade användare.';

  @override
  String get okunmaOrani => 'Läs Betygsätt';

  @override
  String get brutKazanc => 'Bruttovinst';

  @override
  String get amerikaBirlesikDevletleri => 'USA';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Du kan ändra ditt användarnamn varannan vecka. Du kan få tillbaka ditt gamla namn inom 2 veckor.';

  @override
  String get cormorantGaramond => 'Skarv Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Aviseringstjänstfel: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'E-post har verifierats!';

  @override
  String get kufur2 => 'svordomar 2';

  @override
  String get telifHakki => 'COPYRIGHT';

  @override
  String get konumSehir => 'Plats / stad';

  @override
  String get gorselYuklenemedi => 'Bilden kunde inte laddas';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Inga avsnitt släppta eller inspelade ännu';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: kontrollkrav misslyckades eller tog timeout: $e';
  }

  @override
  String get tartismalarCodex => 'Diskussioner - Codex';

  @override
  String get yazarlikAraclari => 'SKRIVVERKTYG';

  @override
  String get kapi => 'dörr';

  @override
  String get birArkadasinSeniHayal =>
      'En vän gjorde dig besviken. Vad du än gör?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Skriv 2 olika slut beroende på läsarens val.';

  @override
  String get coinSales => 'Mynt & Försäljning';

  @override
  String get ucretsizEser => 'Gratis arbete';

  @override
  String hataOlustuE1(Object e) {
    return 'Fel uppstod: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Vi ses igen senare! 👋';

  @override
  String get iletisim => 'Kontakta';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Fotouppladdningsfel: $e';
  }

  @override
  String get telifHakkiLisansi => 'Upphovsrättslicens';

  @override
  String get muzikBittiVeDurdu => 'Musiken tog slut och stannade.';

  @override
  String get altMenudeki => 'I undermenyn';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Link zum Zurücksetzen ett e-postmeddelande. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Okänd användare';

  @override
  String get seninleEtkilesimeGecti => 'interagerat med dig';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'DATUM: $formatDate(data[';
  }

  @override
  String get str1317Yas => '13-17 år';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Du kan lägga till berättelsen i ditt bibliotek genom att klicka på knappen. Ditt bibliotek består av två delar: Läslista (berättelser du har sparat) och Nedladdningar (berättelser som du har laddat ner för offlineläsning).';

  @override
  String get paraCekmeTalepleri => 'Uttagsbegäranden';

  @override
  String get silver1 => 'Silver';

  @override
  String get basliksiz => 'UTAN TITEL';

  @override
  String get enCokBegenilenler => 'MEST GILLAD';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Lagringsfel: $response.error';
  }

  @override
  String get tanitimlar => '🎬 Kampanjer';

  @override
  String get ortakYazarAraEkle => 'Sök och lägg till medförfattare';

  @override
  String get yazarlikStudyosu => 'Skrivstudio';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Jag ska försöka lösa situationen diplomatiskt.';

  @override
  String get ozelLinkBasligi => 'Anpassad länktitel';

  @override
  String get okuyucuReaksiyonlariDuygu => 'LÄSARREAKTIONER (KÄNSLA)';

  @override
  String profileInitErrorE(Object e) {
    return 'Profilinitieringsfel: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Sponsringsprocessen kunde inte slutföras. Det kan finnas otillräckliga medel.';

  @override
  String get hikayeyiYayinla => 'Publicera berättelsen';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Stoppfel: $e';
  }

  @override
  String get yazarTavsiyesi => 'Författarrekommendation';

  @override
  String get henuzBirOrtakYazar => 'Inga medförfattare har lagts till ännu.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Prenumeration hanteras via App Store. Den förnyas automatiskt om den inte avbryts minst 24 timmar före utgångsdatumet.';

  @override
  String get maraton => 'maraton';

  @override
  String get characterdescription => 'teckenbeskrivning';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Ska karaktären gå in i det gamla slottet eller fly in i skogen?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Starta konversationen genom att skicka det första meddelandet!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Uppslukande mysterium och thrillerberättelser innan sömnen';

  @override
  String get yayinlananHikayeler => 'Publicerat Stories';

  @override
  String get newprofileimage => 'newProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Steg $currentStep + 1/3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Använd alternativet. Ditt citat kommer att skapas som en snygg bild med storyomslaget och du kan dela det på sociala medier.';

  @override
  String get cokDilliDuyuruSistemi => 'Flerspråkigt meddelandesystem';

  @override
  String get okumaDeneyiminiziBirUst => 'Ta din läsupplevelse till nästa nivå';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Berättelse • $stories(följare) Följare';
  }

  @override
  String get hizliAtlanan => '⚡ Snabbt hoppa över';

  @override
  String get profilCodex => 'Profil - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Estetiska lästeman och pastelllägen';

  @override
  String usernameprofiledata(Object profileData) {
    return '- användarnamn=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Prisinställningar för arbete';

  @override
  String get askinBinbirTonu => 'Tusen nyanser av kärlek';

  @override
  String get fransizcaFr => 'franska (FR)';

  @override
  String get kaldir => 'Ta bort';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Presentation: $lang / 5';
  }

  @override
  String get premiumprovider => 'premiumProvider';

  @override
  String get secenekA => 'Alternativ A';

  @override
  String get incele => 'Granska';

  @override
  String get enviamosUmLinkDe =>
      'Enviamos en länk för verificação för e-post. Verifique sua caixa de entrada (e pasta de spam) e klick ingen länk.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Diskussioner är ett forumområde där community-medlemmar kan göra inlägg om berättelser eller allmänna ämnen. Du kan skapa inlägg, kommentera, gilla och gå med i andras inlägg.';

  @override
  String get haftaninEnIyileri => 'VECKENS BÄSTA';

  @override
  String get acikTema => 'Öppna tema';

  @override
  String get turkiye => 'Turkiet';

  @override
  String get sesli => 'HÖGT';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Du trodde att du var instängd, men du befann dig i en avancerad underjordisk stad...';

  @override
  String get ispremiumonly => 'är endast Premium';

  @override
  String get enAktifAksam => 'Mest aktiv: Kväll';

  @override
  String get gezinmekIcinYonTuslari =>
      'Piltangenter / mellanslagstangenter för att navigera';

  @override
  String get narrationBasariylaYuklendi => 'Berättelsen har laddats upp!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Bildvalsfel: $e';
  }

  @override
  String get topluSistemMesaji1 => 'BULK SYSTEM MEDDELANDE';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'paragrafer.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'Tidsresor';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Konfigurationslyssningsfel: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Markör tillagd: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTISK] ProfileCheckWrapper -> Returnerande lastställning';

  @override
  String get kullaniciDilDagilimi => '🌐 DISTRIBUTION AV ANVÄNDARSPRÅK';

  @override
  String get hikayeninBirSonrakiBolumunde =>
      'Vad händer härnäst i berättelsen?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Du kan gå med i författarprenumerationssystemet och skicka in din ansökan för att få stöd från dina läsare. Din ansökan kommer att granskas av administratörer.';

  @override
  String get bagimsizCody => 'Oberoende Cody';

  @override
  String konumHatasiE(Object e) {
    return 'Platsfel: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Det finns ingen sektion publicerad för värmekartan ännu.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Länken för återställning av lösenord har skickats till e-post. Kontrollera din inkorg och skräppostmapp.';

  @override
  String get yazmayaDevamEtmekIcin => 'Klicka för att fortsätta skriva';

  @override
  String get yorumunuBegendi => 'gillade din kommentar.';

  @override
  String get studyoAraclari => 'Studioverktyg';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Mörkret kommer, du måste vara beredd.';

  @override
  String get turkce => '🇹🇷 turkiska';

  @override
  String get yeniKoleksiyonOlustur => 'Skapa ny samling';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Grattis! Du hittade den förlorade skatten djupt inne i skogen och blev rik.';

  @override
  String get yazarAbonesi => 'FÖRFATTARE PRENUMERANT';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Gå till profilsidan för användaren du vill blockera och från menyn';

  @override
  String get ozelLinkUrl => 'URL för anpassad länk';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Bibliotekskontrollfel: $e';
  }

  @override
  String get str1Bolum1 => 'Del 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Det gick inte att initiera Firebase - Hoppa över autentisering';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] citerade ditt inlägg: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'Medlare - må alla vara nöjda';

  @override
  String get turkceAhmetemel => 'turkiska (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Codex användarvillkor och riktlinjer för communityn.';

  @override
  String get coinGelir => 'Mynt & Inkomst';

  @override
  String get devamEtmekIcinRecord => 'Spela in\\för att fortsätta.';

  @override
  String get hazirlaniyor => 'Förbereder sig...';

  @override
  String get moderasyonBasvuru => 'MODERERING & ANVÄNDNING';

  @override
  String get codexAiLetsYou =>
      'Codex AI låter dig chatta med berättelsekaraktärer med hjälp av artificiell intelligens. AI-modellen (Codex AI 2B) körs helt på din enhet, kräver inget internet och din data lämnar aldrig din telefon. Få åtkomst till karaktärschatt från berättelsens detaljsida.';

  @override
  String get iniKesfet => 'Upptäck';

  @override
  String get platformIstatistikleri => 'Plattformsstatistik';

  @override
  String get charactername => 'teckennamn';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Ta bort ditt konto permanent. Denna åtgärd kan inte ångras.';

  @override
  String get sadeceAbonelerIcin => 'Endast för prenumeranter';

  @override
  String get buyuBilgiGuctur => 'Magi - kunskap är makt';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Vissa kapitel i originalseriens berättelser kan vara låsta. Du kan öppna dessa sektioner genom att spendera mynt. När du klickar på en låst sektion visas den nödvändiga mängden mynt. Om du inte har tillräckligt med pengar, besök Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Intressen och genrer';

  @override
  String get ozelAbonelikSistemiIle =>
      'Börja tjäna inkomst med ett speciellt abonnemangssystem.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Skapad med Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Totalt $sortedEntries.length Olika språk';
  }

  @override
  String get firstappearance => 'första framträdandet';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Inspirera folkmassorna';

  @override
  String get toplamOkunma1 => 'TOTALT LÄSNINGAR';

  @override
  String get secenekEklenmemisYolKesik =>
      'Inga alternativ tillagda (återvändsgränd)';

  @override
  String get oGeceSokakLambalari1 =>
      'Gatubelysningen slocknade aldrig den natten. Men mörkret var skarpare än någonsin.';

  @override
  String get ask1 => 'kärlek';

  @override
  String get hikayenizeCarpiciBirIsim => 'Ge din berättelse ett slående namn';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'SPECIELLT MEDDELANDE FÖR $userName';
  }

  @override
  String get henuzBirBolumYok => 'Det finns inga kapitel ännu';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabiska';
  }

  @override
  String get mesajlarCodex => 'Meddelanden - Codex';

  @override
  String get kullaniciAdiHandle => 'Användarnamn (@handle)';

  @override
  String get appStoreUzerinden => 'via App Store';

  @override
  String get anaKarakterler => 'HUVUDTECKNADER';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.kostnad Mynt';
  }

  @override
  String get baslik => 'TITEL *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Författaren kommer att skriva nästa kapitel enligt alternativet med flest röster! ($poll.totalVotes avgivna röster)';
  }

  @override
  String get efektlerUygulaniyor => 'Effekter tillämpas...';

  @override
  String get muzikManuelOlarakDurduruldu => 'Musiken stoppades manuellt.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Skriv en kort beskrivning som lockar läsare. Det här är presentationstexten för din berättelse...';

  @override
  String get hikayeTaslagaAlindi => 'Berättelse utarbetad';

  @override
  String hataEmessage(Object e) {
    return 'Fel: $e.meddelande';
  }

  @override
  String get motorBaslatilamadi => '(Motorn kunde inte starta)';

  @override
  String get icgudumeGuvenirim => 'Jag litar på min instinkt';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Lås upp med $coinCost mynt';
  }

  @override
  String get kahramaninZihninden => 'FRÅN HJÄLTENS SINNE';

  @override
  String get enCokOkunanlar => 'MEST LÄSTA';

  @override
  String get birKullanici => 'en användare';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Ja! Som författare kan du lägga till röstanteckningar i dina kapitel. Läsare kan lyssna på författarens röstanteckning medan de läser kapitlet. Denna funktion stärker bandet läsare-skribent.';

  @override
  String get fransizcaFrancais => '🇫🇷 franska (français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Konfigurationsladdningsfel: $e';
  }

  @override
  String get populerYazarlar => 'Populära författare';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Skriv ny skönlitteratur, regissera kapitel och utöka din läsekrets.';

  @override
  String yorumHatasiE(Object e) {
    return 'Kommentarsfel: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Passionerade kärlekar, oförglömliga möten och intensiva känslor';

  @override
  String get premiumOnly => 'Endast premium';

  @override
  String get seniEnIyiTanimlayan => 'Vilken funktion definierar dig bäst?';

  @override
  String get uyeliginizAktif => 'Ditt medlemskap är aktivt';

  @override
  String get cografiKonum => 'GEOGRAFISKT LÄGE';

  @override
  String get kararNoktasi => 'BESLUTSPUNKT';

  @override
  String get example1WeekEarly =>
      'Exempel: 1 veckas tidig åtkomst till kapitel, namnrättigheter för karaktärer...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Använd den vänstra panelen för att börja skicka meddelanden eller öppna en ny konversation.';

  @override
  String get editorunVitrini => 'REDAKTÖRENS SHOWCASE';

  @override
  String get paylastiginBirSeyiBegendi => 'gillade något du delade';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Du kan inte interagera med den här användaren.';

  @override
  String get str0Coin => '] ?? 0 MYNT';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count användare (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'ringa på hjälp';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Magiska kungariken, drakar och legendariska resor';

  @override
  String get bolumBitirmeOrani => 'Avdelningens slutförandegrad';

  @override
  String get yetersiz => 'Otillräcklig';

  @override
  String get alintiBegeni => 'Citat/Gilla';

  @override
  String get sonAktiviteler => 'SENASTE AKTIVITETER';

  @override
  String get codexOrijinal => 'CODEX ORIGINAL';

  @override
  String get ingiltere => 'england';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Öka din trovärdighet genom att få ett verifierat författarmärke.';

  @override
  String get gunlukOkuma => 'Daglig läsning';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Skicka engagerande aviseringar med emojis för att locka användare till appen.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Lägg till en omröstning i slutet av avsnittet där läsarna kan rösta.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Textextraktionsfel: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Utdatafel: $e';
  }

  @override
  String get yasDagilimi => '🎂 ÅLDERSFÖRDELNING';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Inkomsttips: Din omvandlingsfrekvens är $conversionRate.toStringAsFixed(1)%! Myntkostnad per avsnitt: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Premiumstatuskontroll misslyckades: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 KÖNSFÖRDELNING';

  @override
  String get birKullanici1 => 'En användare';

  @override
  String get henuzBirMesajlasmaGecmisi =>
      'Det finns ingen meddelandehistorik än.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM-lyssnarfel: $e';
  }

  @override
  String get normalBolumUcreti => 'Normal sektionsavgift';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Berättelsebeskrivning har inte lagts till ännu.';

  @override
  String get sesNetlestirme => 'Röstförtydligande';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Omslagsbildsvalsfel: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Lägg till samling';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Skickat!';
  }

  @override
  String get seviyeAtladin => 'DU KOMMER UPP! 🎉';

  @override
  String get birGruptaHangiRolu => 'Vilken roll spelar du i en grupp?';

  @override
  String get finansMagaza => 'EKONOMI & BUTIK';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Du kan växla mellan nattläge och dagläge med hjälp av temaväxlingsknappen från lådans meny högst upp till höger.';

  @override
  String get enCokTakipciliYazarlar => 'MEST FÖLJDA FÖRFATTARE';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(context)!.paragraf $AppLocalizations! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Han gav sin del!';

  @override
  String get firtinaHerSeyiYok =>
      'Stormen förstörde allt. Du är nu den nya härskaren över denna ö...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Läs denna fantastiska interaktiva berättelse i Codex-appen: $storyTitle';
  }

  @override
  String get akisKayip => 'Flöde & förlust';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Trendhämtningsfel: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'Ingen biografi har lagts till ännu.';

  @override
  String get coinprice => 'myntPris';

  @override
  String get sonYildizGemisi => 'Det sista rymdskeppet';

  @override
  String get iyiBirBaslikVe =>
      'En bra titel och sammanfattning lockar din läsare 60 % mer. Skriv kort och engagerande.';

  @override
  String get profileimg => 'profileImg';

  @override
  String get ozgurluk => 'frihet';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Om du lämnar kommer din registrering att raderas. Är du säker?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Särskilt premiummärke visas på din profil och dina kommentarer.';

  @override
  String get isvicre => 'Schweiz';

  @override
  String bolumDocid(Object doc) {
    return 'Avsnitt $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'MEST KOMMENTERADE';

  @override
  String get kizilGezegendeYasaminIlk =>
      'De första stegen i livet på den röda planeten.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Chattskapningsfel: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Det finns ingen detaljerad krönika eller förklaring om denna region ännu.';

  @override
  String get yukle => 'Ladda upp';

  @override
  String get efsaneOlarakHatirlananBir =>
      'Med en hjälte ihågkommen som en legend';

  @override
  String get hataOlustu1 => 'Fel uppstod:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Du kan börja från början eller skapa din berättelse på några sekunder med vår färdiga mall.';

  @override
  String get girisYapKayitOl => 'Logga in / Registrera dig';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Meddelande mottaget i förgrunden: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Byt namn på rummet';

  @override
  String get onemliBilgilendirme => '⚠️ VIKTIG INFORMATION';

  @override
  String get isimsizDugum => 'Namnlös nod';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 månader sedan';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Uppdatera ditt kontolösenord på ett säkert sätt.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Du har ingen läshistorik än.\\nBörja läsa en berättelse!';

  @override
  String bolumI11(Object i) {
    return 'Avsnitt $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'RISKER PUNKT FÖR ÖVERGÅNG';

  @override
  String get gizliGucSessizceHallederim => 'Dold kraft – jag hanterar det tyst';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'När du öppnade ögonen befann du dig på en obekant ö. Det finns två vägar framför dig...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Välkommen, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google-inloggningsfel: $e';
  }

  @override
  String get cikVeSil => 'Avsluta och ta bort';

  @override
  String get codexIkiAnaHikaye =>
      'Codex erbjuder två huvudsakliga berättelseformat:\\n\\n• Normal berättelse: Skriva kapitel i traditionell bokstil.\\n• Chattberättelse: Berättelse i meddelandeformat (dialog i WhatsApp-stil).\\n\\nDu kan lägga till, redigera och publicera kapitel i båda formaten.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Månadsprenumeration på Codex Premium ger:\\n\\n• Annonsfri upplevelse\\n• 45 Codex Coins varje månad\\n• Exklusivt premiummärke på din profil och kommentarer\\n\\nPrenumerationen hanteras via Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X Användarnamn';

  @override
  String get bolumSayisi => 'Antal avsnitt';

  @override
  String get kitaplikta => 'i biblioteket';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Lista 2 olika beslut som läsaren kan fatta.';

  @override
  String get yazarOnaylariMaviTik => 'Författargodkännande (Blue Tick)';

  @override
  String get yayinlananHikaye => 'PUBLICERAD BERÄTTELSE';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Klicka ovan för att visa ett speciellt meddelande till användare som öppnar applikationen.';

  @override
  String get yayinlaniyor => 'Publicerar...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price Mynt/månad';
  }

  @override
  String get farkliHesaplaGirisYap => 'Logga in/logga ut med ett annat konto';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Detta meddelande kommer att skickas till alla användare på plattformen utan undantag. Använd försiktigt.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Tiden rinner iväg. Kommer vi att hitta sanningen?';

  @override
  String get yazarStudyosu1 => 'SKRIFTSTUDIO';

  @override
  String get secki => 'URVAL';

  @override
  String get danismanPlanYaparim => 'Konsult — Jag planerar';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'När jag stod på universums sista kant fanns det inget kvar att se tillbaka på. Bara en viskning och ett lysande minne.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Uppladdningsfel för röstmemo: $e';
  }

  @override
  String get herTurluSoruVe => 'För eventuella frågor och förslag';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Lätt regn & lofi-rytm i synk med läsare i tysta rum';

  @override
  String get profilCodex1 => '- Profil - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Musikuppspelningsfel: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Tryck på kommentarsikonen längst ned på lässkärmen för att skriva en kommentar om kapitlet. Du kan också välja ett stycke för att lämna en inlinekommentar direkt på det specifika avsnittet.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Igår $DateFormat.Hm().format(datum)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 Ögonstöd (blåljusfilter)';

  @override
  String get podcastTarzi => 'podcast stil';

  @override
  String get tumHikayeler => 'Alla berättelser';

  @override
  String get baslangic => 'Starta';

  @override
  String get kararAnketiEkle => 'Lägg till beslutsundersökning';

  @override
  String get buttonInTheBottom =>
      'knappen i bottenmenyn för att skapa en ny berättelse. Lägg till en titel, omslagsbild, kategori, taggar och karaktärsinformation. Välj sedan mellan';

  @override
  String get dileGoreBildirimGonder => 'SKICKA MEDDELANDE PÅ SPRÅK';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Klicka på en berättelse på startsidan eller i avsnittet Utforska. På berättelsens detaljsida';

  @override
  String get oGeceSokakLambalari2 =>
      'Gatubelysningen slocknade aldrig den natten. Men mörkret var skarpare än någonsin...';

  @override
  String get interaktif => 'interaktiva';

  @override
  String get codexYazari => 'Codex författare';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Fel vid läsning av svepningar (kontrollera regler): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Genom att prenumerera på den här författaren får du tillgång till exklusiva avsnitt, bakom kulisserna innehåll och författargemenskapsprivilegier.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inHourss sedan';
  }

  @override
  String get comez => 'nybörjare';

  @override
  String get introduceTuCorreoPara =>
      'Introducera tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'Meddelande efter språk';

  @override
  String get topluAlimdaBolumUcreti => 'Sektionsavgift för bulkköp';

  @override
  String get fotograf => 'foto';

  @override
  String get donusumOrani => 'Omvandlingsfrekvens';

  @override
  String get kategoriSecin => 'Välj kategori';

  @override
  String get netGelirYazaraKalan =>
      'Nettoinkomst (återstoden till författaren)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'I kapitel med ljudberättelse öppnas en förstklassig ljudspelare. Den erbjuder funktioner som textspårning i karaokestil, equalizer, bokmärken, hastighetskontroll, insomningstimer och nedladdningar.';

  @override
  String get geceOkumalari => 'Nattläsningar';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'Ett exklusivt märke visas på din profil och dina kommentarer.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'Den här historien är gratis. Ändra prissättningsalternativ i inställningarna för att börja tjäna mynt.';

  @override
  String get kullaniciDuzeltildi => '] användaren korrigerad.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Allt här är mycket annorlunda än det verkar...';

  @override
  String get genelBakis => 'ÖVERSIKT';

  @override
  String countKisi(int count) {
    return '$count personer';
  }

  @override
  String hataE1(Object e) {
    return 'Fel: $e';
  }

  @override
  String get secenekB => 'Alternativ B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:sa|han frågade|ropade|viskade|sa)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODEX MYNT';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins är den virtuella valutan i appen. Du kan tjäna dem genom att:\\n\\n• Daglig inloggning\\n• Läsa berättelser\\n• Lämna\\n• Tjäna prestationsmärken\\n• Högt placerad på topplistan\\n\\nDu kan också köpa mynt från Coin Store via Google Play.';

  @override
  String get yonetDuzenle => 'Hantera och redigera';

  @override
  String get sonSoruSeninHikyen =>
      'Sista frågan: Hur ska din berättelse sluta?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Du kan börja läsa genom att trycka på knappen. Du kan ändra textstorlek, teckensnitt, radavstånd och lästema (Ljus, Mörk, Sepia, Papper) på lässkärmen.';

  @override
  String get tamamlandi1 => 'avslutad';

  @override
  String get takipciler => 'anhängare';

  @override
  String get dugum => 'Nod';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Gå med oss för att skriva din egen berättelse, diskutera med samhället och mer.';

  @override
  String get premiumEserinizBulunmuyor => 'Du har inget premiumarbete';

  @override
  String get huzun => '#sorg';

  @override
  String get buyukSavaslarVeZaferler => 'Stora strider och segrar';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTISK] ProfileCheckWrapper -> Returnerar komplett profilskärm';

  @override
  String get takipEt => 'FÖLJ';

  @override
  String get noPremiumStoriesYet => 'Inga premiumhistorier än';

  @override
  String get turkceTr => 'turkiska (TR)';

  @override
  String get islemler => 'Transaktioner';

  @override
  String get dengeliOkuma => 'BALANSERAD LÄSNING';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Det förflutnas skuggor följer oss...';

  @override
  String get ortKalmaSuresi => 'Genomsnittlig Vistelsens längd';

  @override
  String get kufur1 => 'svordomar 1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Avsnitt: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Hjälp den här författaren att producera bättre berättelser och skapa nya världar genom att stödja honom! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Länka din till en publicerad berättelse om dig.';

  @override
  String get aktifKullanicilarGorecek => 'Aktiv (användare kommer att se)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders står i detta avsnitt';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Upptäck - Codex';
  }

  @override
  String get butonunaTiklayin => 'Klicka på knappen.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'Jag har en stor hemlighet att berätta för dig... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount personer läser för närvarande den här berättelsen med dig';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Diskussioner - Codex';
  }

  @override
  String get channelNameOnProfile => 'Kanalnamn på profil';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Initialt meddelandefel: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'DAGENS AKTIVA LÄSTIDER';

  @override
  String get profilimCodex => 'Min profil - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Genom att klicka på kan du se alla berättelser du har läst, det senaste avsnittet du slutade och din lästid.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTISK] ProfileCheckWrapper -> Återvänder huvudskärm!';

  @override
  String get bunuOkuyanlarSunuDa =>
      'Människor som läser detta läser också detta';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Hantera meddelandena som visas när användare öppnar applikationen eller webbplatsen, deras varaktighet och visnings-/klickfrekvenser här.';

  @override
  String get banaGercektenGuveniyorMusun => 'Litar du verkligen på mig?';

  @override
  String get yazaski => 'Sommarkärlek';

  @override
  String get kagit1 => 'papper';

  @override
  String get chaptersWithAudioNarration =>
      'Kapitel med ljudberättelse öppnar en förstklassig ljudspelare med textspårning i karaokestil, en equalizer, bokmärken, hastighetskontroll, insomningstimer och nedladdningsalternativ.';

  @override
  String get isimsizEser => 'Arbete utan titel';

  @override
  String get henuzHikayeBulunamadi => 'Inga berättelser hittade ännu';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Utforska - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Ljudet du hör när du blundar är faktiskt det förflutnas tysta skrik.';

  @override
  String get kullaniciYok => 'Inga användare!';

  @override
  String get str1824Yas => '18-24 år';

  @override
  String get yorumOrani => 'Kommentar Rate';

  @override
  String get isimsizKitap => 'Bok utan titel';

  @override
  String get muzikJustaudioIleBaslatildi => 'Musik började med just_audio.';

  @override
  String get terkNoktasi => '🔴 Övergivningspunkt';

  @override
  String get italya => 'Italien';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Mynt';
  }

  @override
  String get sistemYapilandirma => 'SYSTEM & KONFIGURATION';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinutes minuter sedan';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'Vad gör du på din fritid?';

  @override
  String get ara => 'Sök...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours timmar sedan';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Mynt';
  }

  @override
  String get acilisPopupDuyurulari => 'Öppna popup-meddelanden';

  @override
  String get zorBirKararVermek =>
      'Du måste fatta ett svårt beslut. Vad du än gör?';

  @override
  String get paylastiginBirSeyiBegendi1 => '] gillade något du delade.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'Låt honom öppna den hemliga dörren i slottet';

  @override
  String get sistemMesaji => 'Systemmeddelande';

  @override
  String get codex => 'Codex ✨';

  @override
  String get hedefDil => 'Målspråk';

  @override
  String get ozet => 'SAMMANFATTNING';

  @override
  String get satislar => 'FÖRSÄLJNING';

  @override
  String get odemeler => 'BETALNINGAR';

  @override
  String get magaza => 'BUTIK';

  @override
  String get belirtmekIstemiyorum => 'Föredrar att inte säga';

  @override
  String get sohbetEt => 'Chatta';

  @override
  String get begeni => 'Gillar';

  @override
  String get yeniYanit => 'Nytt svar';

  @override
  String get konumIzniReddedildi => 'Platstillstånd nekad';

  @override
  String get harikaBirHikayeYaz => 'Skriv en fantastisk berättelse!';

  @override
  String get paylas => 'Dela';

  @override
  String get yolunSonuBelirsiz => 'Slutet på vägen är osäkert...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Intjäning, inköp och ansvar';

  @override
  String get codexWrapped1 => 'Codex insvept';

  @override
  String get memberAddedSuccessfully => 'Medlem har lagts till!';

  @override
  String get addMember => 'Lägg till medlem';

  @override
  String get searchByUsername => 'Sök efter användarnamn...';

  @override
  String get shareChannel => 'Dela kanal';

  @override
  String get addMembers1 => 'Lägg till medlemmar';

  @override
  String get editChannel1 => 'Redigera kanal';

  @override
  String get deleteChannel => 'Ta bort kanal';

  @override
  String get thisActionCannotBeUndone => 'Denna åtgärd kan inte ångras';

  @override
  String get deleteChannel1 => 'Ta bort kanal?';

  @override
  String get leaveChannel => 'Lämna kanalen';

  @override
  String get youWillNoLongerReceiveMessages =>
      'Du kommer inte längre att få meddelanden';

  @override
  String get leaveChannel1 => 'Lämna kanalen?';

  @override
  String get inviteOthersToJoin => 'Bjud in andra att gå med';

  @override
  String get channelId => 'Kanal-ID';

  @override
  String get channelIdCopiedToClipboard =>
      'Kanal-ID har kopierats till urklipp';

  @override
  String get channelOwner => 'KANALÄGARE';

  @override
  String get roomManagement => 'RUMSHANTERING';

  @override
  String get changePassword1 => 'Ändra lösenord';

  @override
  String get detayPaneli => 'Detaljpanel';

  @override
  String get dilLanguage => 'Språk';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Reparationssystem';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Skriv en slående mening eller citat för att locka läsare.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Du kan lägga till en kort undertext eller sammanhang.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Ladda upp ett anpassat bakgrundsfoto eller anpassa färggradienter.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'Ge din berättelse ett slående namn';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Jag äger upphovsrätten till denna berättelse.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Den här berättelsen innehåller vuxet innehåll.';

  @override
  String get codexOriginals1 => 'Codex original';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Mest lästa och diskuterade berättelser av samhället';

  @override
  String get enCokOkunan10Hikaye => 'Topp 10 mest lästa berättelser';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Magi, äventyr, skola och uppslukande universum';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Högt rankade, dolda pärlor som väntar på att bli upptäckta';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Hantera din kontosäkerhet och användarinställningar.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Tjäna på dina verk, uppgradera din författarstatus och gå med i evenemang.';

  @override
  String get toplulukEtkinlikler => 'Gemenskap och evenemang';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Plattformsregler, användarvillkor och sekretesspolicyer.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Få tillgång till systemhantering, moderering, ekonomi och visa upp verktyg.';

  @override
  String get kutuphane => 'Bibliotek';

  @override
  String get romanVeyaOykuKurgusuOlusturun =>
      'Skapa en roman eller berättelsefiktion';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Den här kanalen är för varningar i appen.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Skickar emoji-aviseringar baserat på enhetens språk.';

  @override
  String get addPeopleToRoom => 'Lägg till personer i rummet';

  @override
  String get searchMembers1 => 'Sök medlemmar';

  @override
  String get noAccessibleMembersFound =>
      'Inga tillgängliga medlemmar hittades.';

  @override
  String get roomName => 'Rumsnamn';

  @override
  String get categoryName => 'Kategorinamn';

  @override
  String get voiceRoomFree => 'Voice Room (gratis)';

  @override
  String get imageUrlOptional => 'Bildadress (valfritt)';

  @override
  String get perdePitch => 'Pitch';

  @override
  String get syncStats => 'Synkronisera statistik';

  @override
  String get shareToChannel => 'Dela till kanal';

  @override
  String commentCountYorum(int count) {
    return '$count Kommentarer';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Berättelser • $stories Följare';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Skapad med Codex';
  }

  @override
  String priceCoinAy(String price) {
    return '$price Mynt/månad';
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
    return 'LOGOSTORLEK: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'DATUM: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Skriv en tagg och tryck på Enter';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Skriv ett teckennamn och tryck på Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Exklusiv serie du bara kan läsa på Codex';

  @override
  String codexWrappedYear(String year) {
    return 'Codex emballerad $year';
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
    return 'Markör $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'Jag är $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ System reparerat: $result';
  }

  @override
  String get varsayilan => 'STANDARD';

  @override
  String get ornBolum4tenDiyalog =>
      'T.ex. En oförglömlig dialog från kapitel 4...';

  @override
  String get profilFotografiSubtitle =>
      'Cirkulär avatar som visas i dina berättelser och kommentarer.';

  @override
  String get kapakFotografiSubtitle =>
      'Bred bild som visas högst upp i din profil. Rekommenderad: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName gav dig kapitlet \"$senderName\"!';
  }

  @override
  String get birOkur => 'En läsare';

  @override
  String get codysStudyo => 'CODYS STUDIO';

  @override
  String get yeniCodysTeaserOlustur => 'Skapa ny Codys teaser';

  @override
  String get codysYayinla => 'Publicera Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Publicera Cody\'s Teaser på Explore';

  @override
  String get hikayeBaglantisiIstegeBagli =>
      '1. Berättelseanslutning (valfritt)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Länka din Codys teaser till en av dina publicerade berättelser.';

  @override
  String get alintiTeaserMetni => '2. Citat & Teaser Text';

  @override
  String get yazarNotuAciklama =>
      '3. Författaranteckning/beskrivning (valfritt)';

  @override
  String get gorselDegradeTasarimi => '4. Visual & Gradient Design';

  @override
  String get bagimsizCodys => 'Independent Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Du har inga publicerade berättelser. Du kan också publicera Cody\'s självständigt.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Du måste logga in för att dela en Cody\'s.';

  @override
  String get codysBasariylaYayinlandi =>
      'Cody har publicerats framgångsrikt! 🎉';

  @override
  String get codysOlusturCodex => 'Skapa Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Är du säker på att du vill ta bort noden \"$title\"?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" raderad.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Läs denna fantastiska interaktiva berättelse på Codex-appen: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Skriv en kort beskrivning för att fängsla läsarna. Det här är presentationstexten för din berättelse...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Lösenordet kunde inte skapas: $error';
  }

  @override
  String get buradanBaslaUst => '1. BÖRJA HÄR';

  @override
  String get hikayeSonuUst => 'SLUT';

  @override
  String get kararNoktasiUst => 'BESLUTSPUNKT';

  @override
  String get son => 'Slut';

  @override
  String get eksik => 'Saknas';

  @override
  String get baslikZorunlu => 'TITEL *';

  @override
  String get kategoriZorunlu => 'KATEGORI *';

  @override
  String get dilZorunlu => 'SPRÅK *';

  @override
  String get hedefKitle => 'MÅLPUNK';

  @override
  String get kapakResmiUst => 'OMSLAGSBILD';

  @override
  String get orijinal => 'Original';

  @override
  String get isimsizHikaye => 'Berättelse utan titel';

  @override
  String get azOnce => 'Just nu';

  @override
  String get begen => 'Gillar';

  @override
  String get yorum => 'Kommentera';

  @override
  String get hediye => 'Gåva';

  @override
  String get geri => 'Tillbaka';

  @override
  String get yetiskin => 'Mogen';

  @override
  String get karakterler => 'Karaktärer';

  @override
  String get evet => 'Ja';

  @override
  String get hayir => 'Nej';

  @override
  String get genel => 'Allmänt';

  @override
  String get detaylar => 'Detaljer';

  @override
  String get ayarlar => 'Inställningar';

  @override
  String get yeniHikayeOlustur => 'Skapa ny berättelse';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Definiera den grundläggande informationen i din berättelse';

  @override
  String get anonim => 'Anonym';

  @override
  String get bolumlerUpper => 'KAPITEL';

  @override
  String get yazarUpper => 'FÖRFATTARE';

  @override
  String get yorumlarUpper => 'KOMMENTARER';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'INTERAKTIVT';

  @override
  String get goruntulenmeStat => 'Visningar';

  @override
  String get begeniStat => 'Gillar';

  @override
  String get yorumStat => 'Kommentarer';

  @override
  String get kelimeStat => 'Ord';

  @override
  String get okumaStat => 'Lästid';

  @override
  String get yayinTarihiLabel => 'Publiceringsdatum';

  @override
  String get durumLabel => 'Status';

  @override
  String get dilLabel => 'Språk';

  @override
  String get telifLabel => 'Upphovsrätt';

  @override
  String get hedefKitleLabel => 'Målgrupp';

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
  String get readsCountSuffix => 'Läser';

  @override
  String get likesCountSuffix => 'Gillar';

  @override
  String get collectionNightReadsTitle => 'Night Reads';

  @override
  String get collectionNightReadsSubtitle =>
      'Uppslukande mysterium och thrillerberättelser innan sömnen';

  @override
  String get collectionEpicWorldsTitle => 'Episka världar';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Magiska kungariken, drakar och legendariska resor';

  @override
  String get collectionHeartbeatTitle => 'Hjärtslag';

  @override
  String get collectionHeartbeatSubtitle =>
      'Passionerade romanser, oförglömliga möten och intensiva känslor';

  @override
  String get tagTrailers => '🎬 Trailers';

  @override
  String get tagAudio => '🎙️ Ljud';

  @override
  String get tagNewDiscoveries => '✨ Nya upptäckter';

  @override
  String get startCodysFeed => 'Starta Cody\'s Feed';

  @override
  String get firstChapter => 'Kapitel 1';

  @override
  String get untitledBook => 'Bok utan titel';

  @override
  String get tagGlobal => 'Global';

  @override
  String get enYeni => 'Nyaste';

  @override
  String get sonuc => 'Resultat';

  @override
  String get aboutUs => 'Om oss';

  @override
  String get rules => 'Gemenskapens regler';

  @override
  String get contact => 'Kontakt & Support';

  @override
  String get legalNotice => 'Rättsligt meddelande';

  @override
  String get aboutUsTitle => 'Om Codex';

  @override
  String get aboutUsContent =>
      'VÄLKOMMEN TILL CODEX - FRAMTIDEN FÖR DIGITAL BERÄTTNING\n\n1. VEM ÄR VI\nCodex är en nästa generations interaktiv berättelseläsning och kreativt skrivande plattform designad för läsare och författare över hela världen. Vi blandar uppslukande visuell design, grenbaserad narrativ valmekanik, diskussioner i samhället och intäktsgenerering för skapare i en sömlös plattformsoberoende upplevelse tillgänglig på webben, iOS och Android.\n\n2. INTERAKTIV LÄSUPPLEVELSE\n- Läsarval: Forma handlingen vid viktiga knutpunkter och utforska alternativa slut.\n- Cody Short Quotes: Upptäck fängslande berättelseögonblick, citat och teasers skapade med anpassade gradientkort.\n- Ljud och berättarröst: Lyssna på berättelser med rikt berättarljud och uppslukande ljudspår.\n- Livediskussioner och in-line-kommentarer: Få kontakt med andra läsare direkt i kapitelstyckena.\n\n3. FÖR FÖRfattare & KREPARE\n- Intäktsgenerering för skapare: Tjäna inkomster från dina berättelser genom premiumkapitellås, läsartips och exklusiva författarprenumerationer.\n- Creator Studio: Skapa berättelser, hantera karaktärsblad, ställ in grennoder, spåra analyser och anpassa prissättningen för kapitelupplåsning.\n- Verifierade författarmärken: Bygg upp ett rykte, få synlighet på trendiga skyltar och ta ut intäkter direkt till ditt bankkonto.\n\n4. GLOBAL TILLGÄNGLIGHET\nCodex är lokaliserat till 60 globala språk med omedelbar översättning och responsiv webbdesign, vilket ger berättare och läsare möjligheter på alla kontinenter.\n\nUppdrag: Att ge varje röst möjlighet att berätta sin historia och ge läsarna gränslösa uppslukande världar.';

  @override
  String get communityRulesTitle => 'Community-riktlinjer och innehållsregler';

  @override
  String get communityRulesContent =>
      'CODEX GEMENSKAPENS RIKTLINJER OCH INNEHÅLLSPOLICIER\nSenast uppdaterad: 2026\n\n1. RESPEKT OCH SÄKERHET\nCodex är en välkomnande gemenskap för kreativa uttryck. Vi upprätthåller nolltolerans för:\n- Trakasserier, mobbning, hot eller hatretorik riktade mot ras, etnicitet, religion, funktionshinder, kön eller sexuell läggning.\n- Doxxing, dela privata personliga uppgifter eller utger sig för att vara andra individer eller skapare.\n\n2. IMMATERIELL EGENDOM OCH ORIGINALARBETE\n- Du behåller 100 % av dina immateriella rättigheter för originalberättelser publicerade på Codex.\n- Plagiat, kopiering, översättning utan uttryckligt tillstånd eller uppladdning av upphovsrättsskyddade verk är strängt förbjudet.\n- Upprepade upphovsrättsintrång leder till permanent avstängning av kontot och borttagning av innehåll.\n\n3. MOGET OCH KÄNSLIGT INNEHÅLL\n- Berättelser som innehåller mogna teman (våld, explicit romantik, psykologiska thrillers) måste vara korrekt taggade med etiketten 18+ Mature vid publicering.\n- Omärkt explicit innehåll eller innehåll som skadar minderåriga kommer att raderas permanent omedelbart.\n\n4. RÄTT ANVÄNDNING OCH UPPförande i samhället\n- Spamma inte kommentarsektioner, diskussionsforum eller läslistor med reklamlänkar eller irrelevant innehåll.\n- Manipulering av läsningsstatistik, konstgjord röstförstärkning eller bottingkonton är strängt förbjudet.';

  @override
  String get contactUsTitle => 'Kontakt & Hjälpcenter';

  @override
  String get contactUsContent =>
      'BEHÖVER HJÄLP ELLER HAR FRÅGOR? VI FINNS HÄR FÖR DIG\n\n1. OFFICIELL E-POST FÖR SUPPORT\nFör teknisk assistans, kontoförfrågningar, frågor om betalning/plånbok eller allmän feedback:\n- E-post: hello@codexstories.com\n- Typisk svarstid: Inom 24-48 arbetstimmar.\n\n2. STÖD FÖR FÖRFATTARE & VERIFIKATION\nOm du är en författare som ansöker om verifierad märkesstatus, partnerskap med prenumerationsintäkter eller avtalsförfrågningar:\n- Ämnesradsprefix: [Author Support] eller [Verification Request]\n- Skicka till: hello@codexstories.com\n\n3. MEDDELANDEN OM UPPHOVSRÄTT OCH DMCA TAKEDOWN\nOm du anser att innehåll på Codex gör intrång i din upphovsrätt, vänligen ange:\n- Identifiering av det upphovsrättsskyddade verket.\n- URL/länk till materialet som gör intrång.\n- Ägarbevis och kontaktuppgifter.\n- Skicka till: hello@codexstories.com med ämnet [DMCA-meddelande].\n\n4. SOCIALT & GEMENSKAP\nFölj våra officiella kanaler för plattformsuppdateringar, skrivtävlingar och läsutmaningar.';

  @override
  String get legalDisclosureFullContent =>
      'JURIDISK INFORMATION, POLITIK FÖR PENNINGAR OCH ANSVARSFRISKRIVNING\nSenast uppdaterad: 2026\n\n1. DIGITAL MYNTEKONOMI\n- Mynt köpta inom Codex är virtuella varor i appen som används uteslutande för att låsa upp premiumkapitel, tipsförfattare och komma åt exklusivt innehåll.\n- Virtuella mynt innehåller inga kontanter och kan inte återbetalas eller överföras utanför plattformen.\n\n2. FÖRFATTARES INKOMST OCH UTTAG\n- Verifierade skribenter som tjänar mynt genom låsta kapitel, prenumerationskort och tips kan begära fiat-utbetalningar via Writer Wallet.\n- Utbetalningsbegäranden är föremål för lägsta uttagströsklar, standardbearbetningsverifiering och regionala skatteregler.\n\n3. PLATTFORMAVGIFT OCH DRIFTSKOSTNADER\n- Codex behåller en standardplattformsavgift för att täcka serverinfrastruktur, molndatalagring, betalningsprocessorkommissioner och kontinuerligt funktionsunderhåll.\n\n4. FRISKRIVNING FRÅN ANSVAR\n- Alla användargenererade berättelser, kommentarer och diskussioner representerar endast åsikter från deras respektive författare.\n– Codex garanterar inte att tjänsten kommer att vara oavbruten eller felfri, utan strävar efter maximal tillförlitlighet och dataintegritet.';

  @override
  String get webGuestBannerText =>
      'Logga in för att läsa berättelser och kapitel om Codex.';

  @override
  String get storyPricingSettings => 'Prisinställningar för artikel';

  @override
  String get manageStory => 'Hantera';

  @override
  String get notificationsSeoDesc => 'Codex Notifications and Feedback Center.';

  @override
  String get notificationsSubtitle =>
      'Aktivitet på dina berättelser, läsinteraktioner och communitymeddelanden';

  @override
  String get markAllReadSuccess => 'Alla aviseringar markerade som lästa.';

  @override
  String get supportAndFeedback => 'Support & Feedback';

  @override
  String get noNotificationsYet => 'Inga aviseringar än.';

  @override
  String get contactCodexTeam => 'Kontakta Codex Team';

  @override
  String get contactCodexTeamDesc =>
      'Dela din feedback, funktionsidéer eller tekniska problem med oss.';

  @override
  String get feedbackSentSuccess => 'Din feedback har skickats. Tack!';

  @override
  String get loginToViewNotifications => 'Logga in för att se dina aviseringar';

  @override
  String get leaderboardSeoDesc =>
      'Codex Leaderboard: Topprankade skribenter, trendiga verk och mest aktiva läsare.';

  @override
  String get leaderboardSubtitle =>
      'Topprankade skribenter, trendiga verk och mest aktiva läsare på Codex';

  @override
  String get metricReads => 'Läser';

  @override
  String get liste => 'Lista';

  @override
  String get alinti => 'Citat';

  @override
  String get kategorilerVeKanallar => 'Kategorier och kanaler';

  @override
  String get tartismaBaslatAciklama =>
      'Dela dina tankar med samhället, ställ frågor eller diskutera teorier.';

  @override
  String get reklamKoduHtmlScript => 'Annonskod (HTML/Script/Google AdSense)';

  @override
  String get yayinlaKisaYol => 'att snabbt publicera';

  @override
  String get gundemdekiKonular => 'Populära ämnen';

  @override
  String get ilkTartismayiSenBaslat =>
      'Inga ämnen har öppnats här ännu. Var den första att starta en diskussion!';

  @override
  String get etiketEkleHint =>
      'Lägg till taggar (t.ex. #fantasy, #characters)...';

  @override
  String get tartismaIcerigi => 'Diskussionsinnehåll';

  @override
  String get hikayeBagla => 'Bifoga berättelse';

  @override
  String get reklamKoduHint =>
      'Klistra in din <script>...</script> eller <ins class=\'adsbygoogle\'>...</ins> kod här';

  @override
  String get inceleDetay => 'Utforska';

  @override
  String get sohbetlerdeAra => 'Sök i chattar...';

  @override
  String get bannerBaslik => 'Bannertitel';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Möjliggör integrerade annonser och skriptannonser på hela webbplatsen.';

  @override
  String get saatOnce => 'timmar sedan';

  @override
  String get lutfenBirBaslikGirin => 'Vänligen ange en titel';

  @override
  String get sponsorlu => 'Sponsrad';

  @override
  String get sponsorluIcerik => 'Sponsrat innehåll';

  @override
  String get gorsel => 'Bild';

  @override
  String get kanallardaAra => 'Sök i kanaler...';

  @override
  String get sen => 'Du';

  @override
  String get tartismaBasariylaOlusturuldu =>
      'Diskussionen har publicerats framgångsrikt!';

  @override
  String get oku => 'Läs';

  @override
  String get tartismaIcerikHint => 'Vad är dina tankar? Skriv detaljer här...';

  @override
  String get hikayeSec => 'Välj en berättelse';

  @override
  String get tartismaBasligiHint =>
      'Skriv en övertygande titel som sammanfattar huvudämnet...';

  @override
  String get sponsorluIcerikAciklama =>
      'Utvalda rekommendationer och utgivarmeddelanden för vår community.';

  @override
  String get baglantiPanoyaKopyalandi => 'Länken har kopierats till urklipp!';

  @override
  String get haftaninYazarlari => 'Veckans författare';

  @override
  String get egik => 'Kursiv';

  @override
  String get birHataOlustu => 'Ett fel uppstod';

  @override
  String get teoriVeInceleme => 'Teori & recension';

  @override
  String get yenile => 'Uppdatera';

  @override
  String get gorselEkle => 'Lägg till bild';

  @override
  String get ayarlarBasariylaKaydedildi => 'Inställningarna har sparats!';

  @override
  String get lutfenBirIcerikGirin => 'Vänligen ange diskussionsinnehåll';

  @override
  String get yazarlarYukleniyor => 'Laddar skribenter...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Anpassade inställningar för sponsor/kampanjbanner';

  @override
  String get sonucBulunamadi => 'Inga resultat hittades';

  @override
  String get ornekBannerAciklama => 't.ex.: Upptäck vår nya fantasyserie nu!';

  @override
  String get yeniBirTartismaBaslat => 'Starta en ny diskussion';

  @override
  String get iptal => 'Avbryt';

  @override
  String get dakikaOnce => 'minuter sedan';

  @override
  String get mesajlar => 'Meddelanden';

  @override
  String get toplulukKurallariKisa =>
      'Använd ett respektfullt språk, varna för spoilers och respektera upphovsrätten.';

  @override
  String get ornekBannerBaslik => 't.ex.: Veckans utvalda bok';

  @override
  String get birKanalSecin => 'Välj en kanal';

  @override
  String get reklamAyarlariniKaydet => 'Spara annonsinställningar';

  @override
  String get bannerHedefBaglanti => 'Bannermållänk (URL)';

  @override
  String get kanallar => 'Kanaler';

  @override
  String get reklamlariEtkinlestir => 'Aktivera annonser';

  @override
  String get tartismaBasligi => 'Diskussionstitel';

  @override
  String get kalin => 'Fet';

  @override
  String get hikayeAraHint => 'Sök artikeltitel eller författare...';

  @override
  String get bagliHikaye => 'Bifogad berättelse';

  @override
  String get yeniBirSohbetBaslatin =>
      'Sök eller använd knappen för nytt meddelande för att börja chatta med en läsare eller författare.';

  @override
  String get tartismayiYayinla => 'Publicera diskussion';

  @override
  String get profil => 'Profil';

  @override
  String get yazarlikTavsiyesi => 'Skrivråd';

  @override
  String get kod => 'Kod';

  @override
  String get reklamYonetimi => 'Annonshantering';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Dela dina tankar, teorier eller frågor med samhället...';

  @override
  String get reklamYonetimiAciklama =>
      'Konfigurera annons- och sponsorutrymmen på hela webbplatsen.';

  @override
  String get toplulukKurallari => 'Riktlinjer för communityn';

  @override
  String get hikayeHakkinda => 'Om Story';

  @override
  String get bannerAciklama => 'Bannerbeskrivning';

  @override
  String get bannerGorselUrl => 'URL för bannerbild';

  @override
  String get direktMesajlar => 'Direktmeddelanden';

  @override
  String get kesfet => 'Utforska';

  @override
  String get birSohbetSecin => 'Välj en chatt';

  @override
  String get pulseSixtyLanguagesLiterature => 'Litteratur på 60 språk';

  @override
  String get pulseAudioStoriesAndNarration => 'Ljudberättelser & Berättande';

  @override
  String get pulseInteractiveAndCoAuthored => 'Interaktivt & Flera författare';

  @override
  String get pulseWriterAndReaderClubs => 'Författar- & Läsklubbar';

  @override
  String get appleSignInAdminTitle => 'Logga in med Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Visa eller dölj alternativet Logga in med Apple för webb- och mobilanvändare.';

  @override
  String get secureAuthNote =>
      'Säker & krypterad inloggning • Din integritet är skyddad';

  @override
  String get kitapKulubu => 'Bokklubb';

  @override
  String get yazarlikTavsiyeleri => 'Skrivråd';

  @override
  String get karakterAnalizi => 'Karaktärsanalys';

  @override
  String get evrenTasarimi => 'Världsbygge';

  @override
  String get sesliHikayeler => 'Ljudberättelser';

  @override
  String get codexUyesi => 'Codex-medlem';

  @override
  String get tartisma => 'Diskussion';

  @override
  String get tumAkis => 'Alla flöden';

  @override
  String get populerVeTrend => 'Populärt & Trendigt';

  @override
  String get benimBasliklarim => 'Mina ämnen';

  @override
  String get okur => 'Läsare';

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
  String get communityNewsHeadline => 'Gemenskapspuls';

  @override
  String get communityLiveBadge => 'LIVE';

  @override
  String communityUserJoined(String name) {
    return '$name gick med i Codex! Välkommen! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name publicerade sin första bok: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name delade en ny berättelse: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» trendar just nu! 🔥';
  }

  @override
  String get communityJustNow => 'Nyss';

  @override
  String get communityViewAction => 'Visa';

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
  String get exploreSubtitle => 'Upptäck berättelser, universum och författare';

  @override
  String get popularGenres => 'Populära genrer';

  @override
  String get genresCountSuffix => 'Genrer';

  @override
  String get curatedBadge => 'Utvalda';

  @override
  String get topTenBadge => 'TOPP 10';

  @override
  String get trendingRankBadge => 'TRENDIGT';

  @override
  String get storyCountUnit => 'verk';

  @override
  String get codexOriginalBadge => 'CODEX ORIGINAL';

  @override
  String get newReleases => 'Nya utgåvor';

  @override
  String get popularAuthors => 'Populära författare';

  @override
  String get anonymousUser => 'Anonym';

  @override
  String get newBadge => 'NYTT';

  @override
  String get chapterDecisionPoll => 'BESLUTSOMRÖSTNING I KAPITELSLUT';

  @override
  String get pollClosed => 'Avslutad';

  @override
  String pollSubtitleDesc(int count) {
    return 'Författaren kan forma nästa kapitel utifrån flest röster • $count röster';
  }

  @override
  String pollVoteCount(int count) {
    return '$count röster';
  }

  @override
  String get endOfChapterPollTitle => 'Beslutsomröstning i kapitelslut';

  @override
  String get addEndOfChapterPoll => 'Lägg till omröstning i kapitelslut';

  @override
  String get endOfChapterPollDesc =>
      'Läsare kan rösta om berättelsens val i slutet av kapitlet.';

  @override
  String get updateChapterAndPollDesc =>
      'Uppdatera ändringar och omröstningsinställningar.';

  @override
  String get pollBadge => 'Omröstning';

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
