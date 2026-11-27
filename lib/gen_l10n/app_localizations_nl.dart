// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appName => 'Codex';

  @override
  String get codyTitle => 'Cody\'s';

  @override
  String get codySubtitle => 'Vind nieuwe verhalen door te vegen';

  @override
  String get publish => 'Publiceren';

  @override
  String get selectStoryOptional => '1. Selecteer Verhaal (optioneel)';

  @override
  String get noStoryNeeded =>
      'Je hoeft je bericht niet aan een verhaal te koppelen.';

  @override
  String get independentPost => 'Onafhankelijk bericht';

  @override
  String get selectColor => 'Selecteer Kleur';

  @override
  String get sendMessage => 'Verzenden als bericht';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nIk ontdekte deze geweldige Cody in de Codex-app! ✨\nNu downloaden: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Creëer Cody';

  @override
  String get livePreview => 'LIVE-VOORBEELD';

  @override
  String get quoteHint => 'Schrijf hier een treffende quote...';

  @override
  String get gradientPresets => 'Verloopvoorinstellingen';

  @override
  String get codySuccess => 'Cody is succesvol toegevoegd! 🎉';

  @override
  String get codyEmpty => 'Nog geen Cody\'s.';

  @override
  String get saved => 'Opgeslagen';

  @override
  String get savedTeasersSubtitle => 'Je opgeslagen berichten';

  @override
  String get noSavedTeasers => 'Je hebt nog geen berichten opgeslagen.';

  @override
  String get readingList => 'LEESLIJST';

  @override
  String get premiumMembership => 'Premium-lidmaatschap';

  @override
  String get premiumBenefit => 'Onbeperkt lezen en schrijven';

  @override
  String get readingHistory => 'Geschiedenis lezen';

  @override
  String get coinStore => 'Muntwinkel';

  @override
  String get dayMode => 'Dagmodus';

  @override
  String get nightMode => 'Nachtmodus';

  @override
  String get helpSupport => 'Hulp en ondersteuning';

  @override
  String get shareApp => 'Deel app';

  @override
  String get viewProfile => 'Bekijk profiel';

  @override
  String get shareAppText =>
      'Codex - Platform voor het lezen en schrijven van verhalen\n\nOntdek duizenden verhalen, schrijf je eigen verhalen!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Ontdek';

  @override
  String get noDiscoverContent => 'Er is nog geen inhoud te ontdekken.';

  @override
  String sharedTeaser(String title) {
    return 'Heeft een Cody gedeeld: $title';
  }

  @override
  String sentTo(String name) {
    return 'Verzonden naar $name';
  }

  @override
  String get sendToFriend => 'Verzenden naar vriend';

  @override
  String get searchFriend => 'Vrienden zoeken...';

  @override
  String get ok => 'Oké';

  @override
  String get cancel => 'Annuleer';

  @override
  String get delete => 'Verwijderen';

  @override
  String error(String errorMessage) {
    return 'Fout: $errorMessage';
  }

  @override
  String get loading => 'Laden...';

  @override
  String get trendingStories => 'Populaire verhalen 🔥';

  @override
  String get bestOfWeek => 'Het beste van de week';

  @override
  String get bestOfWeekDesc => 'Meest gelezen deze week';

  @override
  String get hiddenGems => 'Verborgen juweeltjes';

  @override
  String get hiddenGemsDesc => 'Wachten om ontdekt te worden';

  @override
  String get shortAndSweet => 'Kort en zoet';

  @override
  String get shortAndSweetDesc => 'Verhalen die je in één keer uit hebt';

  @override
  String get featuredCollections => 'Uitgelichte collecties';

  @override
  String get freshAuthors => 'VERSE AUTEURS 🌟';

  @override
  String get waitingToBeDiscovered => 'WACHTEN OM ONTDEKT TE WORDEN 💎';

  @override
  String get whatsYourMood => 'Wat is je humeur?';

  @override
  String get moodSad => 'Triest';

  @override
  String get moodExciting => 'Spannend';

  @override
  String get moodRomantic => 'Romantisch';

  @override
  String get moodScary => 'Eng';

  @override
  String get moodRelaxing => 'Ontspannend';

  @override
  String get moodMysterious => 'Mysterieus';

  @override
  String get moodFunny => 'Grappig';

  @override
  String get processing => 'Verwerken...';

  @override
  String get save => 'Opslaan';

  @override
  String get update => 'Bijwerken';

  @override
  String get add => 'Toevoegen';

  @override
  String get close => 'Sluiten';

  @override
  String get send => 'Verzenden';

  @override
  String get share => 'Deel';

  @override
  String get message => 'Bericht';

  @override
  String get linkCopied => 'Link gekopieerd naar klembord';

  @override
  String get edit => 'Bewerken';

  @override
  String get remove => 'Verwijderen';

  @override
  String get unknown => 'Onbekend';

  @override
  String get status => 'Status';

  @override
  String get reject => 'Afwijzen';

  @override
  String get pay => 'Betaal';

  @override
  String get price => 'Prijs';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nee';

  @override
  String get all => 'Allemaal';

  @override
  String loginFailed(String error) {
    return 'Inloggen mislukt: $error';
  }

  @override
  String generalError(String message) {
    return 'Algemene fout: $message';
  }

  @override
  String get googleUser => 'Google-gebruiker';

  @override
  String get defaultBioReader => 'Hallo, ik ben een nieuwe lezer!';

  @override
  String get defaultBioWriter => 'Hallo, ik ben een nieuwe schrijver!';

  @override
  String get fillAllFields => 'Vul alle velden in.';

  @override
  String get ageRestrictionError =>
      'Om deze app te gebruiken moet je minimaal 13 jaar oud zijn.';

  @override
  String get unknownError => 'Er is een fout opgetreden. Probeer het opnieuw.';

  @override
  String get login => 'Inloggen';

  @override
  String get signup => 'Aanmelden';

  @override
  String get email => 'E-mail';

  @override
  String get invalidEmail => 'U heeft een ongeldig e-mailadres ingevoerd.';

  @override
  String get username => 'Gebruikersnaam';

  @override
  String get usernameHint => 'Bijvoorbeeld: boekenwurm';

  @override
  String get usernameLengthError => 'Minimaal 4 tekens.';

  @override
  String get usernameSpaceError => 'Mag geen spaties bevatten.';

  @override
  String get password => 'Wachtwoord';

  @override
  String get passwordLengthError => 'Minimaal 6 tekens.';

  @override
  String get gender => 'Geslacht';

  @override
  String get female => 'Vrouw';

  @override
  String get male => 'Mannetje';

  @override
  String get preferNotToSay => 'Zeg het liever niet';

  @override
  String get birthDate => 'Geboortedatum';

  @override
  String get select => 'Selecteer';

  @override
  String get or => 'of';

  @override
  String get google => 'Googlen';

  @override
  String get noAccountSignup => 'Heeft u geen account? Aanmelden';

  @override
  String get haveAccountLogin => 'Heeft u al een account? Inloggen';

  @override
  String get oneLastStep => 'Nog een laatste stap! 🎉';

  @override
  String get completeInfoToContinue => 'Vul uw gegevens in om door te gaan.';

  @override
  String get chooseUsername => 'Kies Gebruikersnaam';

  @override
  String get completeRegistration => 'Volledige registratie';

  @override
  String get loginNeededTitle => 'Inloggen vereist';

  @override
  String get loginNeededSubtitle =>
      'Om deze actie uit te voeren, moet u inloggen.';

  @override
  String get signInWithGoogle => 'Log in met Google';

  @override
  String get signInWithApple => 'Log in met Apple';

  @override
  String get otherLoginOptions => 'Andere aanmeldingsopties';

  @override
  String get writerPortal => 'SCHRIJVERSPORTAAL';

  @override
  String get continuingStories => 'LOPEND';

  @override
  String get completedStories => 'VOLTOOID';

  @override
  String get saving => 'BESPAREN...';

  @override
  String get storyPublished => 'VERHAAL GEPUBLICEERD!';

  @override
  String get draftCreated => 'ONTWERP GEMAAKT!';

  @override
  String get writeNewStory => 'SCHRIJF NIEUW VERHAAL';

  @override
  String get noCompletedStories => 'Je hebt nog geen voltooide verhalen.';

  @override
  String get noStoriesYet => 'Je hebt nog geen verhalen.';

  @override
  String get untitled => 'ZONDER TITEL';

  @override
  String get draft => 'ONTWERP';

  @override
  String get createNewStory => 'CREËER EEN NIEUW VERHAAL';

  @override
  String get create => 'CREËER';

  @override
  String get selectCover => 'SELECTEER DEKSEL';

  @override
  String get storyTitleLabel => 'VERHAAL TITEL';

  @override
  String get categoriesLabel => 'CATEGORIEËN (SELECTEER SLECHTS 1)';

  @override
  String get selectCategory => 'SELECTEER CATEGORIE';

  @override
  String get selectCategorySingle => 'KIES CATEGORIE (SLECHTS 1)';

  @override
  String get heroes => 'HELDEN';

  @override
  String get addCharacterName => 'VOEG TEKENNAAM TOE';

  @override
  String get targetAudience => 'DOELGROEP';

  @override
  String get adultLabel => 'VOLWASSEN (18+)';

  @override
  String get descriptionIntro => 'BESCHRIJVING / INTRO';

  @override
  String get writeIntroWithAI => 'Schrijf een intro met AI';

  @override
  String get summaryHint =>
      'Schrijf een intro of samenvatting die lezers boeit...';

  @override
  String get addTagHint => 'Tag toevoegen (druk op Enter)';

  @override
  String get copyrights => 'AUTEURSRECHTEN';

  @override
  String get copyrightType => 'AUTEURSRECHTTYPE';

  @override
  String get allRightsReserved => 'Alle rechten voorbehouden';

  @override
  String get allRightsReservedDesc =>
      'De auteur bezit alle rechten op dit werk. Niets ervan mag zonder toestemming worden gereproduceerd.';

  @override
  String get publicDomain => 'Publiek domein';

  @override
  String get publicDomainDesc =>
      'Dit werk is vrij van auteursrechtelijke beperkingen. Iedereen kan het gebruiken, wijzigen en distribueren.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (toeschrijving)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Anderen kunnen dit werk delen en aanpassen, zolang ze de auteur op passende wijze vermelden.';

  @override
  String get creativeCommonsNonCommercial =>
      'Creative Commons (niet-commercieel)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Anderen kunnen dit werk uitsluitend voor niet-commerciële doeleinden delen en aanpassen, met vermelding van de bronvermelding.';

  @override
  String get copyrightAccept =>
      'Ik heb de copyrightregels gelezen en ga ermee akkoord dat mijn verhaal origineel is.';

  @override
  String get aiRequirementWarning =>
      'Voer een titel, categorie en ten minste één teken in voor AI.';

  @override
  String get aiGenerating => 'AI schrijft de intro van het verhaal... 🤖';

  @override
  String get introCreated => 'Intro gemaakt! ✨';

  @override
  String get aiNoResponse => 'AI kon niet reageren.';

  @override
  String get draftManagement => 'ONTWERPBEHEER';

  @override
  String get published => 'GEPUBLICEERD';

  @override
  String get completed => 'VOLTOOID';

  @override
  String get storyCompletedMsg =>
      'Het verhaal wordt gemarkeerd als VOLTOOID.\nDit geeft aan dat het verhaal is afgelopen en dat er geen nieuwe hoofdstukken zullen komen.\n\nHet verhaal wordt verplaatst naar het tabblad \'Voltooid\'.';

  @override
  String get storyContinuingMsg =>
      'Het verhaal wordt gemarkeerd als LOPEND en verplaatst naar het tabblad \'Lopend\'.';

  @override
  String get completeStoryQuestion => 'Compleet verhaal?';

  @override
  String get continueStoryQuestion => 'Vervolg verhaal?';

  @override
  String get storyCompletedSuccess => 'Verhaal voltooid! 🎉';

  @override
  String get storyReactivated => 'Verhaal opnieuw geactiveerd.';

  @override
  String get editStoryDetails => 'Verhaaldetails bewerken';

  @override
  String get isStoryPaidQuestion => 'Wordt dit verhaal betaald?';

  @override
  String get publishing => 'Publiceren...';

  @override
  String get storyPublishedSuccess => 'Verhaal gepubliceerd!';

  @override
  String get chapterUpdated => 'Hoofdstuk bijgewerkt!';

  @override
  String get chapterAdded => 'Hoofdstuk toegevoegd';

  @override
  String get wordCountBonus => '🌟 1000+ woorden! Punten verdiend.';

  @override
  String get chapterDeleted => 'Hoofdstuk verwijderd.';

  @override
  String get deleteStoryQuestion => 'VERHAAL VERWIJDEREN?';

  @override
  String get deleteStoryWarning =>
      'Deze actie kan niet ongedaan worden gemaakt.\n\n- Het verhaal wordt uit de database verwijderd.\n- Alle hoofdstukken worden verwijderd.\n- Het wordt verwijderd uit de lezersbibliotheken.\n\nWeet je het zeker?';

  @override
  String get yesDelete => 'Ja, verwijderen';

  @override
  String get generalStats => 'ALGEMENE STATISTIEKEN';

  @override
  String get totalWords => 'TOTAAL WOORDEN';

  @override
  String get totalComments => 'TOTAAL OPMERKINGEN';

  @override
  String get totalLikes => 'TOTAAL LIKES';

  @override
  String get readDuration => 'LEES DUUR';

  @override
  String get chapterInteractionAnalysis => 'HOOFDSTUK INTERACTIEANALYSE';

  @override
  String get mostRatedChapter => 'MEEST BEOORDEELD HOOFDSTUK';

  @override
  String get mostCommentedChapter => 'HOOFDSTUK MET MEEST COMMENTAAR';

  @override
  String get scopeAnalysis => 'SCOPE-ANALYSE';

  @override
  String get longestChapter => 'LANGSTE HOOFDSTUK';

  @override
  String get shortestChapter => 'KORTSTE HOOFDSTUK';

  @override
  String get noData => 'Geen gegevens';

  @override
  String get noChaptersAdded => 'NOG GEEN HOOFDSTUKKEN TOEGEVOEGD.';

  @override
  String get scheduled => 'GEPLAND';

  @override
  String get publishToAddChapters =>
      'PUBLICEER EERST HET VERHAAL OM HOOFDSTUKKEN TOE TE VOEGEN.';

  @override
  String get writeNewChapter => 'SCHRIJF NIEUW HOOFDSTUK';

  @override
  String get untitledChapter => 'Hoofdstuk zonder titel';

  @override
  String get editorLoadError => 'Fout bij het laden van de editor';

  @override
  String get chapterUpper => 'HOOFDSTUK';

  @override
  String get aiWriterAssistant => '✨ AI Schrijver-assistent';

  @override
  String get continueStory => 'Vervolg verhaal';

  @override
  String get aiContinueDesc =>
      'Analyseert voorgaande hoofdstukken en gaat verder.';

  @override
  String get createDraftScene => 'Creëer een concept/scène';

  @override
  String get aiDraftDesc => 'Geef onderwerp en karakters, genereer scène.';

  @override
  String get fixGrammar => 'Grammatica en stroom repareren';

  @override
  String get aiFixDesc => 'Bewerkt de huidige tekst.';

  @override
  String get sceneCreator => 'Scènemaker';

  @override
  String get sceneTopic => 'Scèneonderwerp/gebeurtenis';

  @override
  String get sceneTopicHint => 'Bijvoorbeeld: Ahmed vindt een oude kist...';

  @override
  String get sceneCharacters => 'Personages in scène';

  @override
  String get sceneCharactersHint => 'Bijvoorbeeld: Ahmed, Ayse...';

  @override
  String get aiReadingHistory =>
      'Afgelopen hoofdstukken lezen en verder gaan... 📖';

  @override
  String get storyContinued => 'Verhaal vervolg! ✨';

  @override
  String get turkish => 'Turks';

  @override
  String get english => 'Engels';

  @override
  String get russian => 'Russisch';

  @override
  String get german => 'Duits';

  @override
  String get french => 'Frans';

  @override
  String get spanish => 'Spaans';

  @override
  String get italian => 'Italiaans';

  @override
  String get aiThinking => 'AI denkt na... 🤖';

  @override
  String get added => 'Toegevoegd';

  @override
  String get aiResults => 'AI-resultaten';

  @override
  String get publishingOptions => 'Publicatieopties';

  @override
  String get publishNow => 'Publiceer nu';

  @override
  String get publishNowDesc => 'Hoofdstuk wordt onmiddellijk zichtbaar.';

  @override
  String get schedulePublish => 'Publicatie plannen';

  @override
  String get schedulePublishDesc => 'Scroll om de datum en tijd te selecteren.';

  @override
  String get selectDate => 'Selecteer Datum';

  @override
  String get deleteChapter => 'Hoofdstuk verwijderen';

  @override
  String get deleteChapterConfirm =>
      'Weet je zeker dat je dit hoofdstuk wilt verwijderen?';

  @override
  String get draftSaved => 'Concept opgeslagen.';

  @override
  String get editChapter => 'Hoofdstuk bewerken';

  @override
  String get newChapter => 'Nieuw hoofdstuk';

  @override
  String get chapterTitleLabel => 'Hoofdstuktitel';

  @override
  String wordCount(int count) {
    return '$count Woorden';
  }

  @override
  String get attention => 'LET OP!';

  @override
  String get seederWarning =>
      'Hiermee worden 50 gebruikers en honderden verhalen aan de database toegevoegd. Doorgaan?';

  @override
  String get seederSuccess => 'Testgegevens zijn succesvol aangemaakt!';

  @override
  String get fixingData =>
      'Gegevens worden gecorrigeerd... Een ogenblik geduld.';

  @override
  String get dataFixed => 'Gegevens succesvol opgelost! Je kunt nu zoeken.';

  @override
  String get logoUpdated => 'LOGO BIJGEWERKT!';

  @override
  String get logoReset => 'RESET NAAR STANDAARDLOGO.';

  @override
  String get paymentSuccess => 'BETALING SUCCESVOL.';

  @override
  String get requestRejected => 'VERZOEK AFGEWEZEN';

  @override
  String get userVerified => 'GEBRUIKER GEVERIFIEERD! BLAUW vinkje gegeven.';

  @override
  String get featuredLimitError =>
      'U KUNT SLECHTS 5 BOEKEN AAN DE SHOWCASE TOEVOEGEN.';

  @override
  String get addedToFeatured => 'BOEK TOEGEVOEGD AAN SHOWCASE!';

  @override
  String get removedFromFeatured => 'BOEK VERWIJDERD UIT SHOWCASE!';

  @override
  String get addNewPackage => 'NIEUW PAKKET TOEVOEGEN';

  @override
  String get editPackage => 'PAKKET BEWERKEN';

  @override
  String get coinAmountHint => 'MUNTBEDRAG (EX: 100)';

  @override
  String get priceHint => 'PRIJS (TL) (EX: 39,99)';

  @override
  String get deleteConfirmation => 'Bevestiging verwijderen';

  @override
  String get packageDeleteWarning =>
      'DIT PAKKET WORDT UIT DE WINKEL VERWIJDERD.';

  @override
  String get adminPanel => 'ADMINISTRATIEPANEEL';

  @override
  String get dashboard => 'DASHBOARD';

  @override
  String get sales => 'VERKOOP';

  @override
  String get payments => 'BETALINGEN';

  @override
  String get approvals => 'GOEDKEURINGEN';

  @override
  String get store => 'OPSLAAN';

  @override
  String get showcase => 'SHOWCASE';

  @override
  String get settings => 'INSTELLINGEN';

  @override
  String get generalStatus => 'ALGEMENE STATUS';

  @override
  String get totalRevenue => 'TOTALE INKOMSTEN';

  @override
  String get totalExpense => 'TOTALE KOSTEN';

  @override
  String get netProfit => 'NETTO WINST';

  @override
  String get totalSales => 'TOTALE VERKOOP';

  @override
  String get paidRequests => 'BETAALDE VERZOEKEN';

  @override
  String get databaseTools => 'DATABASE-HULPMIDDELEN';

  @override
  String get createTestData => 'TESTGEGEVENS MAKEN (50 GEBRUIKERS)';

  @override
  String get fixData => 'REPAREER BESTAANDE GEGEVENS (Voeg trefwoorden toe)';

  @override
  String get searchNameOrEmail => 'ZOEK NAAM OF E-MAIL';

  @override
  String get noRecordFound => 'GEEN RECORD GEVONDEN.';

  @override
  String get noRequests => 'GEEN BEROEP.';

  @override
  String get noPendingRequests => 'GEEN HANGENDE BEROEP.';

  @override
  String get noEmail => 'GEEN E-MAIL';

  @override
  String get noPackagesAdd => 'GEEN PAKKETTEN. TOEVOEGEN (+)';

  @override
  String get codexCoin => 'CODEX-MUNT';

  @override
  String get searchBookTitle => 'ZOEK BOEKTITEL...';

  @override
  String get bookNotFound => 'BOEK NIET GEVONDEN.';

  @override
  String showcaseNumber(int number) {
    return 'Showcasenummer: $number';
  }

  @override
  String get addToShowcase => 'TOEVOEGEN AAN SHOWCASE';

  @override
  String get full5of5 => 'VOL (5/5)';

  @override
  String get appearanceLogo => 'UITERLIJK & LOGO';

  @override
  String get currentLogo => 'HUIDIG LOGO';

  @override
  String get uploadLogo => 'LOGO UPLOADEN';

  @override
  String get resetToDefault => 'RESET NAAR STANDAARD';

  @override
  String logoSize(int size) {
    return 'LOGO-FORMAAT: ${size}px';
  }

  @override
  String get themeColors => 'THEMA KLEUREN';

  @override
  String get primaryColor => 'Primaire kleur';

  @override
  String get backgroundColor => 'ACHTERGRONDKLEUR';

  @override
  String get pickColor => 'Kies kleur';

  @override
  String get editorsChoice => 'REDACTIE KEUZE';

  @override
  String get readNow => 'LEES NU';

  @override
  String get storiesOfTheDay => 'VERHALEN VAN DE DAG 📅';

  @override
  String get completedStoriesSection => 'VOLTOOIDE VERHALEN ✅';

  @override
  String get codexPicks => 'CODEX-KEUZES ✨';

  @override
  String get immersiveStories => 'MEESLEPENDE VERHALEN 😲';

  @override
  String get codexOriginals => 'CODEX-ORIGINELEN';

  @override
  String get popularTrend => 'POPULAIR EN TRENDING';

  @override
  String get browseCategories => 'BLADEREN CATEGORIEËN';

  @override
  String get homeTab => 'Thuis';

  @override
  String get exploreTab => 'ONTDEK';

  @override
  String get writeTab => 'Schrijf';

  @override
  String get libraryTab => 'BIBLIOTHEEK';

  @override
  String get profileTab => 'PROFIEL';

  @override
  String get codexAiEnabled => 'CODEX AI INGESCHAKELD';

  @override
  String get aiRequirementTitle => '💡 Systeemvereisten';

  @override
  String get aiRequirementBody =>
      'Codex AI is een hoogwaardige intelligentie die realtime interactie met verhaalpersonages mogelijk maakt. Voor de beste ervaring raden wij de volgende specificaties aan:';

  @override
  String get aiWarningRisk =>
      '⚠️ Waarschuwing: Apparaten die niet aan de vereisten voldoen, kunnen vertraging of onverwachte crashes ervaren.';

  @override
  String get aiMinRam => '• Minimaal 4 GB RAM (6 GB+ aanbevolen)';

  @override
  String get aiGpuRequired => '• GPU met OpenCL-ondersteuning';

  @override
  String get startAiChat => 'Start AI-chat';

  @override
  String get writersOfWeek => 'SCHRIJVERS VAN DE WEEK';

  @override
  String get mostActive => 'MEEST ACTIEF';

  @override
  String get continueReading => 'VERDER LEZEN';

  @override
  String get whereYouLeftOff => 'Waar je was gebleven';

  @override
  String get noStories => 'Nog geen verhalen.';

  @override
  String get writersFlow => 'Schrijversstroom';

  @override
  String get storyDownloading => 'Verhaal downloaden...';

  @override
  String get downloadComplete => 'Downloaden voltooid!';

  @override
  String get deleteConfirmationTitle => 'Verwijderen?';

  @override
  String get deleteConfirmationBody =>
      'Dit verhaal wordt van uw apparaat verwijderd.';

  @override
  String get downloadsDeleted => 'Downloads verwijderd.';

  @override
  String get addedToLibrary => 'Toegevoegd aan bibliotheek!';

  @override
  String get removedFromLibrary => 'Verwijderd uit bibliotheek.';

  @override
  String get offlineWarning => 'Geen internet en verhaal niet gedownload.';

  @override
  String get offlineSelectChapter => 'Offlinemodus: Selecteer een hoofdstuk.';

  @override
  String get noChapters => 'Nog geen hoofdstukken.';

  @override
  String get chapter => 'Hoofdstuk';

  @override
  String get chapters => 'Hoofdstukken';

  @override
  String get chapterNotDownloaded => 'Dit hoofdstuk is niet gedownload!';

  @override
  String get lockedChapter => 'Vergrendeld hoofdstuk';

  @override
  String get lockedContentWarning =>
      'Dit is een Codex Original-inhoud. Je moet ontgrendelen om te kunnen lezen.';

  @override
  String get unlock => 'Ontgrendelen';

  @override
  String get unlockCost => 'Kosten: 5 munten';

  @override
  String get chapterUnlockedEnjoy => 'Hoofdstuk ontgrendeld! Genieten.';

  @override
  String get insufficientCoins => 'Onvoldoende munten';

  @override
  String get insufficientCoinsBody =>
      'Je hebt niet genoeg saldo. Naar de winkel?';

  @override
  String get goToStore => 'Ga naar Winkel';

  @override
  String get tipSent => 'Tip verzonden!';

  @override
  String get supportAuthor => 'Ondersteuning auteur';

  @override
  String get supportAuthorBody =>
      'Als je dit verhaal leuk vond, kun je munten sturen om de auteur te steunen.';

  @override
  String get likes => 'Vind ik leuk';

  @override
  String get comments => 'Opmerkingen';

  @override
  String get views => 'bekeken';

  @override
  String get readingTime => 'min gelezen';

  @override
  String get offlineMode => 'Offline-modus';

  @override
  String get storyDownloadedOfflineMsg =>
      'Dit verhaal is gedownload. Je kunt beginnen met lezen.';

  @override
  String get deleteOfflineData => 'Verhaal verwijderen (offline gegevens)';

  @override
  String get noInternetOrStoryNotFound =>
      'Geen internet of verhaal niet gevonden.';

  @override
  String get author => 'Auteur';

  @override
  String get noSummary => 'Geen samenvatting.';

  @override
  String get summary => 'Samenvatting';

  @override
  String get characters => 'Helden';

  @override
  String get adultWarning => 'VOLWASSEN (18+)';

  @override
  String get general => 'Algemeen';

  @override
  String get copyrightUnknown => 'Auteursrecht onbekend';

  @override
  String get startReading => 'Begin met lezen';

  @override
  String get youMayAlsoLike => 'Misschien vind je het ook leuk';

  @override
  String get cost5Coins => 'Kosten: 5 munten';

  @override
  String get chapterUnlockedMsg => 'Hoofdstuk ontgrendeld! Genieten.';

  @override
  String get tipSentMsg => 'Tip verzonden!';

  @override
  String get downloadCompleteMsg => 'Downloaden voltooid!';

  @override
  String get insufficientBalance => 'ONVOLDOENDE BALANS';

  @override
  String get tipSentSuccess => 'TIP VERZONDEN! 🎉';

  @override
  String get chapterLockedTitle => 'Hoofdstuk vergrendeld';

  @override
  String get chapterLockedDesc =>
      'Je moet dit Codex Original-hoofdstuk ontgrendelen om te kunnen lezen.';

  @override
  String get unlockWith5Coins => 'Ontgrendel met 5 munten';

  @override
  String get addInlineComment => 'Inline-opmerking toevoegen';

  @override
  String get commentedText => 'Becommentarieerde tekst:';

  @override
  String get yourComment => 'Jouw commentaar:';

  @override
  String get writeYourOpinion => 'Schrijf uw mening...';

  @override
  String get saveComment => 'Opmerking opslaan';

  @override
  String get inlineCommentSaved => 'Inline commentaar opgeslagen!';

  @override
  String get chapterComments => 'Hoofdstukcommentaar';

  @override
  String get inlineComments => 'Inline-opmerkingen';

  @override
  String get beFirstToComment => 'Wees de eerste die reageert!';

  @override
  String get noInlineComments =>
      'Nog geen inline-reacties. Selecteer tekst om er een toe te voegen!';

  @override
  String get writeChapterComment => 'Schrijf uw reactie...';

  @override
  String get commentSent => 'Reactie verzonden!';

  @override
  String get appearanceSettings => 'Weergave-instellingen';

  @override
  String get theme => 'Thema';

  @override
  String get dayTheme => 'Dag';

  @override
  String get sepiaTheme => 'Sepia';

  @override
  String get nightTheme => 'Nacht';

  @override
  String get fontSize => 'Lettergrootte';

  @override
  String get fontType => 'Lettertype';

  @override
  String get defaultFont => 'Standaard';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Monoruimte';

  @override
  String get supportWriterTitle => 'STEUN SCHRIJVER 🎁';

  @override
  String get supportWriterDesc => 'Stuur munten om de auteur te bedanken.';

  @override
  String get editProfile => 'PROFIEL BEWERKEN';

  @override
  String get setProfilePic => 'Profielfoto instellen';

  @override
  String get setCoverPic => 'Omslagafbeelding instellen';

  @override
  String get usernameError =>
      'De gebruikersnaam moet minimaal 4 tekens lang zijn en mag geen spaties bevatten.';

  @override
  String get basicInfo => 'BASISINFORMATIE';

  @override
  String get displayName => 'WEERGAVENAAM';

  @override
  String get usernameLabel => 'GEBRUIKERSNAAM';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'DETAILS';

  @override
  String get location => 'LOCATIE';

  @override
  String get birthDateLabel => 'GEBOORTEDATUM (DD-MM-JJJJ)';

  @override
  String get writingStyle => 'Schrijfstijl';

  @override
  String get website => 'WEBSITE';

  @override
  String get favGenre => 'Favoriete genre';

  @override
  String get updateFullStory => 'Update het volledige verhaal';

  @override
  String get updated => 'Bijgewerkt!';

  @override
  String get writerWallet => 'Schrijverportemonnee 💰';

  @override
  String get pleaseLogin => 'Gelieve in te loggen.';

  @override
  String get walletNotFound => 'Wallet-gegevens niet gevonden.';

  @override
  String get activateWallet => 'Activeer Portemonnee';

  @override
  String get totalEarnings => 'Totale inkomsten';

  @override
  String get earned => 'Verdiend';

  @override
  String get commission => 'Commissie';

  @override
  String get net => 'netto';

  @override
  String get withdrawMoney => 'Geld opnemen';

  @override
  String get lastTransactions => 'Laatste transacties';

  @override
  String get noTransactions => 'Nog geen transacties.';

  @override
  String get boughtChapter => 'een hoofdstuk gekocht';

  @override
  String get withdrawalRequest => 'Intrekkingsverzoek';

  @override
  String withdrawableAmount(double amount) {
    return 'Opneembaar: $amount ₺';
  }

  @override
  String get fullName => 'Volledige naam';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Bedrag (TL)';

  @override
  String get submitRequest => 'Verzoek indienen';

  @override
  String get requestReceived => 'Opnameverzoek ontvangen!';

  @override
  String get newFollower => 'Nieuwe volger 🎉';

  @override
  String get startedFollowingYou => 'ben je gaan volgen!';

  @override
  String get unfollow => 'ONTVOLG';

  @override
  String get follow => 'Volg';

  @override
  String get weeklyRank => 'WEKELIJKSE RANG';

  @override
  String youAreRanked(int rank) {
    return 'U BENT GERANKEERD #$rank';
  }

  @override
  String get readingStats => 'STATISTIEKEN LEZEN';

  @override
  String get words => 'WOORDEN';

  @override
  String get books => 'BOEKEN';

  @override
  String get points => 'PUNTEN';

  @override
  String get streak => 'STREK';

  @override
  String get badgeCollection => 'BADGE-VERZAMELING';

  @override
  String get favGenres => 'FAVORIETE GENRES';

  @override
  String get viewTable => 'BEKIJK TABEL';

  @override
  String get stories => 'VERHALEN';

  @override
  String get boards => 'BORDEN';

  @override
  String get achievements => 'PRESTATIES';

  @override
  String get about => 'OVER';

  @override
  String get addNewPhoto => 'NIEUWE FOTO TOEVOEGEN';

  @override
  String get uploading => 'Uploaden...';

  @override
  String get boardEmpty => 'BORD LEEG';

  @override
  String get sharePhoto => 'DEEL FOTO';

  @override
  String get writeDescription => 'Beschrijving schrijven...';

  @override
  String get fastUploadStarted => 'Snel uploaden gestart...';

  @override
  String get success => 'SUCCES!';

  @override
  String get deletePhotoWarning =>
      'Deze foto wordt definitief van je bord verwijderd.';

  @override
  String get photoDeleted => 'Foto verwijderd.';

  @override
  String get wordHunter => 'WOORD JAGER';

  @override
  String get chapterBeast => 'HOOFDSTUK BEEST';

  @override
  String get masterWriter => 'MEESTERSCHRIJVER';

  @override
  String get wordWizard => 'WOORDTOVENAAR';

  @override
  String get commentator => 'COMMENTATEUR';

  @override
  String get critic => 'CRITICUS';

  @override
  String get phenomenon => 'FENOMEEN';

  @override
  String get explorer => 'ONTDEKKER';

  @override
  String get streakCatcher => 'STREEKVANGER';

  @override
  String get librarian => 'BIBLIOTHEEK';

  @override
  String noStoriesInCat(String category) {
    return 'Geen verhalen in \'$category\'.';
  }

  @override
  String get messages => 'Berichten';

  @override
  String get noMessagesYet => 'Nog geen berichten.';

  @override
  String get searchUser => 'Gebruiker zoeken...';

  @override
  String get userNotFound => 'Gebruiker niet gevonden';

  @override
  String get noChatHistory => 'Geen geschiedenis. Zeg hallo! 👋';

  @override
  String get photoMessage => '📷 Foto';

  @override
  String get writeMessage => 'Bericht schrijven...';

  @override
  String get rooms => 'Kamers';

  @override
  String get pinnedMessages => 'Vastgezette berichten';

  @override
  String slowModeHint(int count) {
    return 'Langzame modus actief (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Bericht in $roomName...';
  }

  @override
  String get searchMessagesHint => 'Zoeken in berichten...';

  @override
  String get channelType => 'Kanaaltype';

  @override
  String get generalChannel => 'Algemeen (iedereen kan posten)';

  @override
  String get announcementChannel => 'Aankondigingskanaal';

  @override
  String get onlyAdminsCanPost =>
      'Alleen beheerders kunnen berichten plaatsen.';

  @override
  String get channelName => 'Kanaalnaam';

  @override
  String get readingBuddy => 'Lezen vriend';

  @override
  String get matchModeClosed => 'Matchmodus gesloten';

  @override
  String get matchModeDesc =>
      'Schakel het matchsysteem in om mensen te ontmoeten die dezelfde boeken lezen als jij.\n\nUw foto\'s en interesses fungeren als uw kaart.';

  @override
  String get startMatching => 'Begin met matchen';

  @override
  String get whoAreYouLookingFor => 'Wie zoek je?';

  @override
  String get everyone => 'Iedereen';

  @override
  String get matchFound => '🔥 MATCH GEVONDEN!';

  @override
  String matchedWith(String name) {
    return 'Je matchte met $name!';
  }

  @override
  String get startChattingDesc =>
      'U kunt beginnen met chatten in het Berichtenscherm.';

  @override
  String get keepSwiping => 'Blijf vegen';

  @override
  String get writeMessageBtn => 'Bericht schrijven';

  @override
  String get noOneLeft => 'Er zijn voorlopig geen wedstrijden meer.';

  @override
  String noOneInCat(String category) {
    return 'Niemand gevonden in $category.';
  }

  @override
  String get resetHistoryRetry => 'Geschiedenis resetten en opnieuw proberen';

  @override
  String get sameBookReason => 'Hetzelfde boek lezen 📖';

  @override
  String get commonInterestsReason => 'Gemeenschappelijke interesses 🎭';

  @override
  String get discoverNewReason => 'Ontdek iemand nieuw 👋';

  @override
  String get myLibrary => 'MIJN BIBLIOTHEEK';

  @override
  String get downloads => 'DOWNLOADS';

  @override
  String get libraryEmpty =>
      'Bibliotheek is leeg.\nVoeg verhalen uit Explore toe!';

  @override
  String get downloadsEmpty =>
      'Geen downloads.\nU kunt downloaden van verhaaldetails.';

  @override
  String get deletingAllNotifications => 'Alle meldingen verwijderen...';

  @override
  String get noNotificationsToDelete => 'Geen meldingen om te verwijderen.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count meldingen verwijderd.';
  }

  @override
  String deleteError(String error) {
    return 'Fout bij verwijderen: $error';
  }

  @override
  String get notifications => 'Meldingen';

  @override
  String get deleteAllConfirm => 'Alles verwijderen';

  @override
  String get deleteAllWarning =>
      'Alle meldingen worden verwijderd. Weet je het zeker?';

  @override
  String get profileInfoMissing =>
      'Profielinformatie ontbreekt. Melding registratiefout.';

  @override
  String get noNotifications => 'Nog geen meldingen.';

  @override
  String get newChapterPrefix => 'Nieuw hoofdstuk:';

  @override
  String get newInlineCommentTitle => 'Nieuwe inline-reactie 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name heeft gereageerd op uw selectie.';
  }

  @override
  String get deleteAccountWarning =>
      'Als u binnen 30 dagen inlogt, kunt u uw account herstellen.\nNa 30 dagen worden alle gegevens PERMANENT VERWIJDERD.';

  @override
  String get continueBtn => 'DOORGAAN';

  @override
  String get securityCheck => 'VEILIGHEIDSCONTROLE';

  @override
  String get enterPasswordConfirm => 'Voer het wachtwoord in om te bevestigen.';

  @override
  String get verificationRequest => 'VERIFICATIEVERZOEK';

  @override
  String get verificationRequestDesc =>
      'Bevestigt u dat uw account origineel en opmerkelijk is?\n\nEr wordt een verzoek aangemaakt in het beheerdersdashboard.';

  @override
  String get submitApplication => 'AANVRAAG INDIENEN';

  @override
  String get applicationSent => 'Sollicitatie succesvol verzonden!';

  @override
  String get verifiedAccount => 'GEVERIFIEERDE ACCOUNT';

  @override
  String get applicationUnderReview => 'AANVRAAG WORDT BEOORDEELD';

  @override
  String get requestVerification => 'VERIFICATIE AANVRAGEN';

  @override
  String get account => 'REKENING';

  @override
  String get logout => 'UITLOGGEN';

  @override
  String get codexStore => 'Codex Winkel 💎';

  @override
  String get webPaymentNotSupported => 'Webbetaling wordt niet ondersteund';

  @override
  String get useMobileForCoins =>
      'Gebruik onze mobiele app om munten te kopen of advertenties te bekijken.';

  @override
  String get paymentFailed => 'Betaling mislukt.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Succes! $amount Munten geladen.';
  }

  @override
  String get freeCoin => 'Gratis munt';

  @override
  String get watchAdEarnCoin => 'Bekijk advertentie, verdien 1 munt!';

  @override
  String get watch => 'KIJK';

  @override
  String get googlePlayPackages => 'Google Play-pakketten';

  @override
  String get appStorePackages => 'App Store-pakketten';

  @override
  String get productNotFound => 'Product niet gevonden.';

  @override
  String get storeConnectionFailed => 'Winkelverbinding mislukt.';

  @override
  String get leaderboard => 'Leiderbord 🏆';

  @override
  String get metricWord => 'Woord';

  @override
  String get metricRating => 'Beoordeling';

  @override
  String get metricFollower => 'Volger';

  @override
  String shareImageText(String url) {
    return 'Bekijk dit in de Codex-app: $url';
  }

  @override
  String get ended => 'BEËINDIGD';

  @override
  String get continueReadingBtn => 'Ga door met lezen';

  @override
  String get newMatchGreeting => 'Het is een wedstrijd! Zeg hallo 👋';

  @override
  String get ongoing => 'Lopend';

  @override
  String get newStory => 'Nieuw verhaal';

  @override
  String get categorySelectLabel => 'Categorieselectie';

  @override
  String get youngAdult => 'Jong volwassene';

  @override
  String get newAdult => 'Nieuwe volwassene';

  @override
  String get adult => 'Volwassene';

  @override
  String get createStoryTitle => 'Creëer een verhaal';

  @override
  String get createButton => 'Creëer';

  @override
  String get coverSelect => 'Selecteer Omslag';

  @override
  String get pickCategory => 'Kies Categorie';

  @override
  String get addCharacterLabel => 'Karakter toevoegen';

  @override
  String get targetAudienceLabel => 'Doelgroep';

  @override
  String get descriptionIntroLabel => 'Intro / Beschrijving';

  @override
  String get aiIntroButton => 'Schrijf een intro met AI';

  @override
  String get introHint => 'Vertel kort je verhaal...';

  @override
  String get addTagLabel => 'Label toevoegen';

  @override
  String get copyrightsLabel => 'Auteursrechten';

  @override
  String get copyrightTypeLabel => 'Auteursrechttype';

  @override
  String get copyrightAcceptLabel => 'Ik accepteer auteursrechten en regels.';

  @override
  String get searchHint => 'Zoek boek, onderwerp of tag...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Zoeken in $categoryName...';
  }

  @override
  String get works => 'Werkt';

  @override
  String get woman => 'Vrouw';

  @override
  String get man => 'Mens';

  @override
  String get startChatting => 'Begin met chatten';

  @override
  String get matchScreenTitle => 'Wedstrijdscherm';

  @override
  String get filter => 'Filteren';

  @override
  String get noMatchesLeft => 'Geen wedstrijden meer';

  @override
  String noMatchesFilter(String gender) {
    return 'Geen overeenkomsten in $gender';
  }

  @override
  String get resetHistory => 'Geschiedenis opnieuw instellen';

  @override
  String get notSpecified => 'Niet gespecificeerd';

  @override
  String get catAction => 'Actie';

  @override
  String get catSciFi => 'Sciencefiction';

  @override
  String get catDystopia => 'Dystopisch';

  @override
  String get catFantasy => 'Fantasie';

  @override
  String get catTeen => 'Tienerfictie';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Thriller';

  @override
  String get catMystery => 'Mysterie';

  @override
  String get catHorror => 'Verschrikking';

  @override
  String get catWerewolf => 'Weerwolf';

  @override
  String get catNonFiction => 'Non-fictie';

  @override
  String get catHumor => 'Humor';

  @override
  String get catParanormal => 'paranormaal';

  @override
  String get catRomance => 'Romantiek';

  @override
  String get catSpiritual => 'Spiritueel';

  @override
  String get catPoetry => 'Poëzie';

  @override
  String get catHistorical => 'Historische fictie';

  @override
  String get catVampire => 'Vampier';

  @override
  String get catLiterary => 'Literaire fictie';

  @override
  String get catFanfic => 'Fanfic';

  @override
  String get catDrama => 'Drama';

  @override
  String get catFuturistic => 'Futuristisch';

  @override
  String get catClassics => 'Klassiekers';

  @override
  String get catBiography => 'Biografie';

  @override
  String get catPhilosophy => 'Filosofie';

  @override
  String get catNovella => 'novelle';

  @override
  String get cantStopReading => 'Kan niet stoppen met lezen';

  @override
  String get home => 'Thuis';

  @override
  String get explore => 'Ontdek';

  @override
  String get write => 'Schrijf';

  @override
  String get library => 'Bibliotheek';

  @override
  String get profile => 'Profiel';

  @override
  String get writersOfTheWeek => 'Schrijvers van de week';

  @override
  String get downloaded => 'Gedownload';

  @override
  String get emptyLibrary =>
      'Bibliotheek leeg. Voeg nieuwe verhalen uit Explore toe.';

  @override
  String get emptyDownloads => 'Nog geen verhalen gedownload.';

  @override
  String get sendTip => 'Tip verzenden';

  @override
  String get profileTitle => 'Profiel';

  @override
  String get followers => 'volgers';

  @override
  String get following => 'Volgende';

  @override
  String get readingLists => 'COLLECTIES';

  @override
  String get aboutMe => 'Over mij';

  @override
  String get joined => 'Aangesloten';

  @override
  String get logOut => 'UITLOGGEN';

  @override
  String get deleteAccount => 'Account verwijderen';

  @override
  String get noWorksYet => 'Er zijn nog geen werken gedeeld.';

  @override
  String get noReadingLists => 'Er zijn nog geen leeslijsten aangemaakt.';

  @override
  String get editProfileTitle => 'Profiel bewerken';

  @override
  String get changeProfilePhoto => 'Profielfoto wijzigen';

  @override
  String get changeCoverPhoto => 'Wijzig de omslagfoto';

  @override
  String get enterUsername => 'Voer gebruikersnaam in';

  @override
  String get bioHint => 'Beschrijf jezelf kort...';

  @override
  String get websiteHint => 'Website of sociale medialink';

  @override
  String get locationHint => 'Stad, land';

  @override
  String get saveChanges => 'Wijzigingen opslaan';

  @override
  String get profileUpdated => 'Profiel succesvol bijgewerkt!';

  @override
  String get uploadingImage => 'Afbeelding uploaden...';

  @override
  String get imageUploadError => 'Fout bij het uploaden van afbeelding.';

  @override
  String get enterValidUrl => 'Voer een geldige URL in.';

  @override
  String get createdBoards => 'Borden gemaakt';

  @override
  String get earnedBadges => 'Verdiende badges';

  @override
  String get totalPoints => 'Totaal aantal punten';

  @override
  String get userBio => 'Gebruikersbiografie';

  @override
  String get noBadgesYet => 'Nog geen badges verdiend.';

  @override
  String get supportButton => 'Ondersteuning';

  @override
  String get sendGift => 'Cadeau sturen';

  @override
  String get gift => 'Cadeau';

  @override
  String get supportConfirmTitle => 'Ondersteuning Schrijver';

  @override
  String get supportConfirmMsg =>
      'Wil je Coins sturen om dit verhaal te ondersteunen?';

  @override
  String get giftSentThanks => 'Bedankt voor uw steun! 🎁';

  @override
  String get onlineStatus => 'Online';

  @override
  String get offlineStatus => 'Offline';

  @override
  String get typingStatus => 'Typen...';

  @override
  String lastSeen(String time) {
    return 'Laatst gezien: $time';
  }

  @override
  String get typeSomething => 'Typ iets...';

  @override
  String get deleteChatTitle => 'Chat verwijderen';

  @override
  String get deleteChatConfirm =>
      'Deze chat wordt definitief verwijderd. Weet je het zeker?';

  @override
  String get blockUserTitle => 'Gebruiker blokkeren';

  @override
  String get blockUserConfirm =>
      'Weet u zeker dat u deze gebruiker wilt blokkeren?';

  @override
  String get muteNotifications => 'Meldingen dempen';

  @override
  String get unmuteNotifications => 'Schakel meldingen uit';

  @override
  String get yesterday => 'Gisteren';

  @override
  String get audioMessage => 'Audiobericht';

  @override
  String get videoMessage => 'filmpje';

  @override
  String get fileMessage => 'Bestand';

  @override
  String get markAllRead => 'Markeer alles als gelezen';

  @override
  String get clearAll => 'Alles wissen';

  @override
  String get notificationSettings => 'Meldingsinstellingen';

  @override
  String newFollowerNotif(String name) {
    return '$name begon je te volgen.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name vond je verhaal leuk: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name heeft gereageerd op je verhaal.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Nieuw hoofdstuk';
  }

  @override
  String get systemMessage => 'Systeembericht';

  @override
  String get earlier => 'Eerder';

  @override
  String get newNotif => 'Nieuw';

  @override
  String get monthlyRank => 'Maandelijkse rang';

  @override
  String get allTimeRank => 'Altijd';

  @override
  String get topWriters => 'Topschrijvers';

  @override
  String get topReaders => 'Toplezers';

  @override
  String get rankColumn => 'Rang';

  @override
  String get scoreColumn => 'Scoren';

  @override
  String get userColumn => 'Gebruiker';

  @override
  String get retention => 'Retentie';

  @override
  String get audience => 'Publiek';

  @override
  String get avgReadingTime => 'Gem. Leestijd';

  @override
  String get readerRetention => 'Lezersbehoud';

  @override
  String get ageGroups => 'Leeftijdsgroepen';

  @override
  String get dailyReadsTitle => 'Dagelijkse lezingen (laatste 14 dagen)';

  @override
  String get noDailyData => 'Nog geen dagelijkse gegevens.';

  @override
  String get dailyDataDesc =>
      'U ziet hier een op datum gebaseerde grafiek terwijl het lezen begint.';

  @override
  String get noReadingData => 'Nog geen leesgegevens.';

  @override
  String get readingDataDesc =>
      'De grafiek verschijnt terwijl lezers hoofdstukken lezen.';

  @override
  String get realReadingStats => 'Echte leesstatistieken per hoofdstuk';

  @override
  String get noAudienceData => 'Niet genoeg doelgroepgegevens.';

  @override
  String get audienceDataDesc =>
      'Gegevens verschijnen naarmate het publiek groeit.';

  @override
  String get writerSubscription => 'Schrijver abonnement';

  @override
  String get subscribe => 'INSCHRIJVEN';

  @override
  String get subscribed => 'Geabonneerd';

  @override
  String subscriptionInfo(int amount) {
    return 'Abonnement: $amount Munten / Maand';
  }

  @override
  String get subscribeConfirm => 'Wilt u zich abonneren?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Steun auteur $name door maandelijks te abonneren.\n\nKosten: $name munten';
  }

  @override
  String get insufficientCoinsSub => 'Onvoldoende saldo. Naar de winkel?';

  @override
  String get subscriptionSuccess => 'Succesvol ingeschreven!';

  @override
  String get subscriptionRevenue => 'Profiteren van omzetvoordeel';

  @override
  String get shareQuote => 'Citaat delen';

  @override
  String get shareAsImage => 'Deel als afbeelding';

  @override
  String get shareOnInstagram => 'Deel';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Citaat van $storyTitle...';
  }

  @override
  String get codexOriginal => 'CODEX ORIGINEEL';

  @override
  String get subscriptionApply => 'Abonnee-auteur-aanvraag';

  @override
  String get subscriptionActive => 'Abonnement actief';

  @override
  String get subscriptionPending => 'Abonnementsaanvraag in behandeling';

  @override
  String get subscriptionDialogTitle => 'AANVRAAG ABONNEMENT';

  @override
  String get subscriptionRequirementMsg =>
      'Om inkomsten te genereren en abonnementen te openen, moet u aan het volgende voldoen:';

  @override
  String get subscriptionRequirement1 => 'Publiceer minimaal 1 boek';

  @override
  String get subscriptionRequirement2 => 'In totaal 10.000 keer gelezen';

  @override
  String get verificationRequirement3 => '1.000 volgers';

  @override
  String get verificationRequirementMsg =>
      'Voor een geverifieerde badge (blauw vinkje) moet u voldoen aan:';

  @override
  String get verificationApply => 'Accountverificatie-applicatie';

  @override
  String get verificationPending => 'Verificatieaanvraag in behandeling';

  @override
  String get verificationActive => 'Geverifieerd account';

  @override
  String get sendApplication => 'AANVRAAG INDIENEN';

  @override
  String get cleanupFeatured => 'OPRUIMING ONGELDIGE INSCHRIJVINGEN';

  @override
  String cleanupFeaturedSuccess(int count) {
    return '$count ongeldige vermeldingen opgeschoond.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Abonneer u op $name!';
  }

  @override
  String get subscribeBenefit =>
      'Krijg toegang tot exclusieve inhoud en steun uw auteur.';

  @override
  String get startSubscription => 'START ABONNEMENT';

  @override
  String get searchPlaceholder => 'Zoek boek of auteur...';

  @override
  String get noResultsFound => 'Geen resultaten gevonden';

  @override
  String get offlineSyncError => 'Offline gegevenssynchronisatie mislukt.';

  @override
  String get minWithdrawLimit => 'Minimale opnamelimiet';

  @override
  String get minWithdrawLimitShort => 'Min. Intrekken';

  @override
  String get insufficientLimit => 'Onvoldoende limiet';

  @override
  String get giftAndSales => 'Geschenken en hoofdstukverkoop';

  @override
  String get subscriptionEarnings => 'Inkomsten uit abonnementen';

  @override
  String get grossEarnings => 'Bruto-inkomsten:';

  @override
  String get deductionRate => 'Aftrektarief:';

  @override
  String get netEarnings => 'Nettowinst:';

  @override
  String get subscriptionIncome => 'Inkomsten uit abonnementen';

  @override
  String get chapterSaleIncome => 'Hoofdstuk Verkoopinkomsten';

  @override
  String get unknownReader => 'Onbekende lezer';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / Wallet-ID';

  @override
  String get sponsoredAd => 'Gesponsorde advertentie';

  @override
  String get adDescription => 'Verwijder advertenties door Premium te krijgen!';

  @override
  String get lookNow => 'Controleer nu';

  @override
  String crossedPathMsg(String roadName) {
    return 'Jullie kruisten elkaar bij $roadName';
  }

  @override
  String get reportUser => 'Rapporteer gebruiker';

  @override
  String get reportReasonDesc => 'Geef uw reden op:';

  @override
  String get reason => 'Reden...';

  @override
  String get userUnblocked => 'Gebruiker gedeblokkeerd.';

  @override
  String get youBlockedThisUser =>
      'Je hebt deze gebruiker geblokkeerd. Kan bericht niet verzenden.';

  @override
  String get editMessage => 'Bewerken';

  @override
  String get deleteMessage => 'Bericht verwijderen';

  @override
  String get replyMessage => 'Antwoord';

  @override
  String get messageDeleted => 'Dit bericht is verwijderd';

  @override
  String get messageEdited => '(bewerkt)';

  @override
  String get you => 'Jij';

  @override
  String get privacyPolicyTitle => 'Privacybeleid';

  @override
  String get termsOfUseTitle => 'Gebruiksvoorwaarden';

  @override
  String get privacyPolicyContent =>
      'PRIVACYBELEID & GEGEVENSBESCHERMING\nLaatst bijgewerkt: 27 december 2025\n\n1. INLEIDING\nCodex (\"Applicatie\", \"Wij\"), doet er alles aan om de privacy van onze gebruikers (\"Gebruiker\", \"U\") te beschermen. In dit privacybeleid wordt gedetailleerd uitgelegd hoe uw persoonlijke gegevens worden verzameld, verwerkt, opgeslagen en gedeeld wanneer u onze mobiele applicatie gebruikt.\n\n2. VERZAMELDE GEGEVENS\nOm onze diensten te kunnen leveren en verbeteren, verzamelen wij de volgende soorten gegevens:\n\nA. Informatie die u verstrekt:\n• Accountinformatie: e-mailadres, gebruikersnaam, wachtwoord (gecodeerd) en profielfoto verstrekt tijdens registratie.\n• Gebruikersinhoud (UGC): geschreven verhalen, boeken, hoofdstukinhoud, opmerkingen, inline opmerkingen en leeslijsten gemaakt.\n• Communicatie: Correspondentie met ons ondersteuningsteam.\n\nB. Automatisch verzamelde informatie:\n• Apparaatinformatie: apparaatmodel, versie van het besturingssysteem, unieke apparaat-ID\'s (apparaat-ID), IP-adres.\n• Gebruiksgegevens: leesduur, bekeken pagina\'s, klikken, interacties en in-app-navigatiegeschiedenis.\n• Locatiegegevens: algemene locatiegegevens (land-/stadsniveau) kunnen worden gebruikt voor analyses (geen nauwkeurige GPS-tracking).\n\n3. DOEL VAN GEGEVENSGEBRUIK\nWij gebruiken de verzamelde gegevens voor de volgende doeleinden:\n• Dienstverlening: het leveren van kernfuncties (verhalen lezen/schrijven).\n• Personalisatie: om boeken aan te bevelen die aansluiten bij uw interesses en om relevante advertenties weer te geven.\n• Beveiliging: Om fraude te voorkomen, spaminhoud blokkeren en accounttoegang beveiligen.\n• Analytics: om de prestaties van applicaties te meten en bugs op te lossen.\n• Wettelijke verplichtingen: om te reageren op juridische verzoeken.\n\n4. DIENSTEN EN DELEN VAN DERDEN\nUw gegevens kunnen worden gedeeld met de volgende vertrouwde externe serviceproviders voor de werking van de applicatie:\n\n• Google Firebase:\n  - Authenticatie: voor veilige identiteitsauthenticatie.\n  - Firestore & Storage: om uw gegevens en afbeeldingen in de cloud op te slaan.\n  - Analytics: om anoniem gebruiksstatistieken te analyseren.\n  - Crashlytics: om crashrapporten van applicaties te onderzoeken.\n\n• Google AdMob:\n  - Gebruikt apparaat-ID\'s (advertentie-ID) om gepersonaliseerde advertenties in de app weer te geven.\n\n5. GEGEVENSBEVEILIGING\nUw gegevens worden beschermd door industriestandaard beveiligingsprotocollen (SSL/TLS-codering) en opgeslagen op beveiligde Firebase-servers. Geen enkele transmissie via internet kan echter 100% veilig worden gegarandeerd.\n\n6. PRIVACY VAN KINDEREN\nOnze applicatie is niet bedoeld voor kinderen jonger dan 13 jaar. Als wij ontdekken dat wij willens en wetens persoonsgegevens hebben verzameld van een kind jonger dan 13 jaar, zullen wij deze onmiddellijk verwijderen.\n\n7. GEGEVENSVERWIJDERING (ACCOUNTVERWIJDERING)\nGebruikers kunnen hun account en alle persoonlijke gegevens op elk moment permanent verwijderen via de optie \"Account verwijderen\" in Instellingen. Het verwijderingsproces is onomkeerbaar en alle inhoud (verhalen, opmerkingen) wordt uit de database verwijderd of geanonimiseerd.\n\n8. NEEM CONTACT MET ONS OP\nAls u vragen heeft over dit beleid, kunt u contact met ons opnemen:\nE-mail: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'GEBRUIKSVOORWAARDEN (EULA)\nLaatst bijgewerkt: 27 december 2025\n\n1. PARTIJEN EN ACCEPTATIE\nDeze Gebruiksvoorwaarden vormen een bindend contract tussen iedereen die de Codex-applicatie (\"Gebruiker\") en Codex (\"Bedrijf\") downloadt en gebruikt. Door de applicatie te gebruiken, gaat u akkoord met deze voorwaarden.\n\n2. ACCOUNTBEVEILIGING\n• Gebruikers zijn persoonlijk verantwoordelijk voor de veiligheid van hun account.\n• Het delen van wachtwoorden is ten strengste verboden.\n• Het aanmaken van accounts namens anderen of het nabootsen van accounts is niet toegestaan.\n\n3. INHOUDSBELEID EN GEBRUIKERSGEDRAG (UGC)\nMet Codex kunnen gebruikers inhoud produceren. De volgende acties zijn STRIKT VERBODEN en zullen resulteren in permanente accountbeëindiging (ban):\n\nA. Verboden inhoud:\n• Aanzetten tot haat: discriminatie en belediging op basis van ras, religie, geslacht, seksuele geaardheid of etnische afkomst.\n• Geweld en pesten: bedreigingen, intimidatie, aanmoediging tot zelfmoord of sms\'jes die extreem geweld bevatten.\n• Pornografie: expliciet seksueel materiaal en alle inhoud waarbij sprake is van kindermisbruik.\n• Illegale activiteiten: drugshandel, wapenverkoop of het aanzetten tot misdaad.\n\nB. Spam en manipulatie:\n• Herhaalde opmerkingen, valse leestellingen of systeemmanipulatie.\n\n4. INTELLECTUEEL EIGENDOM EN AUTEURSRECHT\n• Auteursrechten: het copyright van verhalen en boeken geschreven op Codex IS 100% VAN U. Codex claimt geen eigendom over uw werk.\n• Licentieverlening: door inhoud naar de app te uploaden, verleent u Codex een wereldwijde, royaltyvrije licentie om deze inhoud in de app weer te geven, te publiceren, te promoten en op te slaan.\n• Inbreuk op het auteursrecht: het kopiëren van andermans werk zonder toestemming (plagiaat) is verboden. Inbreukmakende inhoud wordt verwijderd en de accounts van recidivisten worden gesloten.\n\n5. ABONNEMENT & VIRTUELE PRODUCTEN (MUNT)\n• Muntsysteem: \"Munten\" gekocht in de app zijn virtuele producten en geen echte valuta.\n• Terugbetalingsbeleid: vanwege de aard van digitale goederen kunnen muntenaankopen niet worden gerestitueerd.\n• Verdienmodel: Auteurs kunnen uitbetalingen aanvragen die via het abonnementssysteem zijn verdiend, binnen de regels en drempels die door Codex zijn vastgesteld.\n\n6. DISCLAIMER\nDe applicatie wordt geleverd \"AS IS\". Codex garandeert geen ononderbroken of foutloze werking of gegevensbescherming tegen alle verliezen. Codex is niet aansprakelijk voor door gebruikers gedeelde inhoud.\n\n7. WIJZIGINGEN\nCodex behoudt zich het recht voor om deze voorwaarden op elk moment bij te werken. Grote wijzigingen worden binnen de applicatie gemeld.';

  @override
  String get genreTraveler => 'Genre reiziger';

  @override
  String get marathonRunner => 'Marathonloper';

  @override
  String get speedReader => 'Snelheidslezer';

  @override
  String get libraryWorm => 'Bibliotheek Worm';

  @override
  String get loyalReader => 'Trouwe lezer';

  @override
  String get consistencyKing => 'Consistentie koning';

  @override
  String get bestSeller => 'Bestseller';

  @override
  String get lordOfWords => 'Heer van Woorden';

  @override
  String get firstStep => 'Eerste stap';

  @override
  String get sharer => 'Deler';

  @override
  String get patron => 'Beschermheer';

  @override
  String get founder => 'Oprichter lid';

  @override
  String get level => 'Niveau';

  @override
  String get locked => 'GESLOTEN';

  @override
  String get writersOfTheDay => 'Schrijvers van de dag';

  @override
  String get noCommentsYet => 'Nog geen opmerkingen.';

  @override
  String get storyWorld => 'Verhaalwereld';

  @override
  String get exploreStoryWorld => 'Verken de verhalenwereld';

  @override
  String get worldAndGlossary => 'Wereld & Woordenlijst';

  @override
  String get timeline => 'Tijdlijn';

  @override
  String get addCharacter => 'Karakter toevoegen';

  @override
  String get editCharacter => 'Karakter bewerken';

  @override
  String get charNameLabel => 'Naam';

  @override
  String get charRoleLabel => 'Rol (bijvoorbeeld: hoofdrolspeler)';

  @override
  String get charDescLabel => 'Karaktertrekken/persoonlijkheid';

  @override
  String get noCharactersYet => 'Er zijn nog geen tekens toegevoegd.';

  @override
  String get unnamed => 'Naamloos';

  @override
  String get newEntry => 'Nieuwe invoer';

  @override
  String get termNameLabel => 'Termijnnaam';

  @override
  String get descriptionLabel => 'Beschrijving';

  @override
  String get typeLocation => 'Locatie';

  @override
  String get typeTerm => 'Termijn';

  @override
  String get typeLocationLabel => 'Locatie';

  @override
  String get typeTermLabel => 'Termijn';

  @override
  String get typeItem => 'Artikel';

  @override
  String get typeMagic => 'Magie';

  @override
  String get noDescription => 'Geen beschrijving.';

  @override
  String get addEvent => 'Evenement toevoegen';

  @override
  String get eventHint => 'Evenementtip';

  @override
  String get addToPlaylist => 'Toevoegen aan lijst';

  @override
  String get createPlaylist => 'Nieuwe lijst maken';

  @override
  String get playlistNameHint =>
      'Lijstnaam (bijvoorbeeld: beste horrorverhalen)';

  @override
  String get noPlaylists => 'Je hebt geen lijsten.';

  @override
  String get noPublicPlaylists => 'Geen openbare lijsten voor deze gebruiker.';

  @override
  String get addedToPlaylist => 'Toegevoegd aan lijst';

  @override
  String get removedFromPlaylist => 'Verwijderd uit de lijst';

  @override
  String get deletePlaylistQuestion =>
      'Weet u zeker dat u deze lijst wilt verwijderen?';

  @override
  String get discussionTitle => 'Discussies';

  @override
  String get discussionPlaceholder => 'Deel uw mening...';

  @override
  String get globalFeed => 'Globaal';

  @override
  String get followingFeed => 'Volgende';

  @override
  String get repost => 'Opnieuw posten';

  @override
  String get reply => 'Antwoord';

  @override
  String get loadMore => 'Laad meer';

  @override
  String characterLimit(int count) {
    return 'Resterend: $count';
  }

  @override
  String get reposted => 'Opnieuw gepost';

  @override
  String get discussionDetailTitle => 'Discussiedetails';

  @override
  String get discussionDeleted => 'Deze discussie is verwijderd.';

  @override
  String get commentsTitle => 'Opmerkingen';

  @override
  String get noComments => 'Nog geen opmerkingen.';

  @override
  String get writeComment => 'Schrijf commentaar...';

  @override
  String replyingTo(String userName) {
    return 'Reageren op $userName';
  }

  @override
  String get hintReply => 'Schrijf antwoord...';

  @override
  String get hintComment => 'Schrijf commentaar...';

  @override
  String get selectStory => 'Selecteer Verhaal';

  @override
  String get searchBook => 'Zoek boek...';

  @override
  String get noResults => 'Geen resultaten.';

  @override
  String get anonymous => 'Anoniem';

  @override
  String get emptyFollowing => 'De volgende feed is leeg.';

  @override
  String get quoteShared => 'Citaat gedeeld!';

  @override
  String get quote => 'Citaat';

  @override
  String get quoteSubtitle => 'Deel met commentaar';

  @override
  String get reportReason => 'Reden melden...';

  @override
  String get writeSomething => 'Schrijf iets...';

  @override
  String get authorLabel => 'Auteur';

  @override
  String get readButton => 'LEES';

  @override
  String shareText(String content) {
    return '$content \n\nGedeeld op de Codex-app.';
  }

  @override
  String get timeJustNow => 'Zojuist';

  @override
  String timeMinutes(int count) {
    return '$count minuten geleden';
  }

  @override
  String timeHours(int count) {
    return '$count uur geleden';
  }

  @override
  String timeDays(int count) {
    return '$count dagen geleden';
  }

  @override
  String get popularSearches => 'Populaire zoekopdrachten';

  @override
  String get discussionsTab => 'Discussies';

  @override
  String get booksTab => 'Boeken';

  @override
  String get noDiscussionFound => 'Geen overeenkomende discussie gevonden.';

  @override
  String get incomeSection => 'Inkomen';

  @override
  String get blockUser => 'Geblokkeerde gebruikers';

  @override
  String get noBlockedUsers => 'Geen geblokkeerde gebruikers.';

  @override
  String get unblockSuccess => 'Gebruiker gedeblokkeerd.';

  @override
  String get userBlocked => 'Gebruiker geblokkeerd';

  @override
  String get reportSent => 'Rapport verzonden.';

  @override
  String get userBlockedDescription =>
      'U kunt dit profiel niet bekijken omdat u deze gebruiker heeft geblokkeerd.';

  @override
  String get unblockUserCapital => 'DEBLOKKEREN';

  @override
  String get addToList => 'Toevoegen aan lijst';

  @override
  String get createNewList => 'Nieuwe lijst maken';

  @override
  String get listNameHint => 'Lijstnaam (bijvoorbeeld: trieste verhalen)';

  @override
  String get noListsYet => 'Je hebt nog geen lijsten.';

  @override
  String get untitledList => 'Naamloze lijst';

  @override
  String get seeAll => 'Bekijk alles';

  @override
  String get noTrendingTags => 'Nog geen trending-tags';

  @override
  String get quickSearch => 'Snel zoeken';

  @override
  String get trendingTitle => 'Trending voor jou';

  @override
  String get confirmPassword => 'Bevestig nieuw wachtwoord';

  @override
  String get passwordsDoNotMatch => 'Wachtwoorden komen niet overeen.';

  @override
  String get usernameAlreadyExists =>
      'De gebruikersnaam is al in gebruik. Probeer een andere.';

  @override
  String get googleAccountRestored => 'Oude account succesvol hersteld.';

  @override
  String get ageRequiredForGoogle => 'Selecteer geboortedatum om door te gaan.';

  @override
  String get emailAlreadyInUse => 'E-mail is al in gebruik.';

  @override
  String get weakPassword => 'Wachtwoord te zwak.';

  @override
  String get passwordWrong => 'Onjuist wachtwoord';

  @override
  String get logoutConfirmation => 'Weet u zeker dat u wilt uitloggen?';

  @override
  String get pioneerBadge => 'Pionier';

  @override
  String get pioneerBadgeDesc => 'Vroeg lid van de Codex';

  @override
  String registrationRank(int rank) {
    return 'Registratierang: $rank';
  }

  @override
  String get verifiedBadge => 'Geverifieerd';

  @override
  String get verifiedBadgeDesc => 'Geverifieerde schrijver';

  @override
  String get wordHunterDesc => '10.000 woorden gevonden';

  @override
  String get chapterBeastDesc => 'Lees 50 hoofdstukken';

  @override
  String get genreTravelerDesc => 'Lees in 5 verschillende genres';

  @override
  String get marathonRunnerDesc => '3 uur non-stop lezen';

  @override
  String get speedReaderDesc => 'Een boek in één dag uitgelezen';

  @override
  String get libraryWormDesc => '20 boeken toegevoegd aan de bibliotheek';

  @override
  String get loyalReaderDesc => '7 dagen achter elkaar ingelogd';

  @override
  String get consistencyKingDesc => 'Een maand lang elke dag geschreven';

  @override
  String get bestSellerDesc => '1.000 lezers bereikt';

  @override
  String get lordOfWordsDesc => 'Schreef meer dan 100.000 woorden';

  @override
  String get firstStepDesc => 'Eerste verhaal gepubliceerd';

  @override
  String get sharerDesc => '10 verhalen gedeeld met vrienden';

  @override
  String get patronDesc => 'Een auteur gesteund met munten';

  @override
  String get founderDesc => 'Eén van de eerste 100 leden';

  @override
  String get like => 'Zoals';

  @override
  String get nope => 'Nee';

  @override
  String get superLike => 'Super leuk';

  @override
  String get swipeLimitReached => 'Dagelijkse veeglimiet bereikt!';

  @override
  String get hour => 'uur';

  @override
  String get minute => 'min';

  @override
  String get second => 'sec';

  @override
  String get charImageLabel => 'Karakter afbeelding';

  @override
  String get editEntry => 'Invoer bewerken';

  @override
  String get type => 'Typ';

  @override
  String get noEntriesYet => 'Nog geen vermeldingen.';

  @override
  String get editEvent => 'Evenement bewerken';

  @override
  String get noEventsYet => 'Nog geen evenementen.';

  @override
  String get search => 'Zoeken';

  @override
  String get matureContentInfo =>
      'Bevat dit verhaal inhoud voor volwassenen (geweld, straattaal of seksualiteit)?';

  @override
  String get freeChaptersCount => 'Gratis hoofdstukken tellen';

  @override
  String get storyTitleHint => 'Geef je verhaal een titel...';

  @override
  String get freeChaptersCountLabel => 'Gratis hoofdstukken tellen';

  @override
  String get storySummaryHint =>
      'Schrijf een korte samenvatting om lezers te boeien.';

  @override
  String get trending => 'Populair';

  @override
  String get newLabel => 'NIEUW';

  @override
  String get mostPopularWork => 'Meest populaire werk';

  @override
  String get joinedAt => 'Aangesloten bij';

  @override
  String get socialMedia => 'Sociale media';

  @override
  String get months => 'maanden';

  @override
  String get paymentMethodInfo => 'Betaalmethode-informatie';

  @override
  String get paymentMethodHint => 'Selecteer of voeg een betaalmethode toe';

  @override
  String get systemDeduction => 'Systeemaftrek';

  @override
  String get popularFeed => 'Populaire feed';

  @override
  String get discussionSearchHint => 'Zoek boek, onderwerp of tag...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bekijk $count reacties',
      one: 'Bekijk 1 reactie',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Verhalen',
      one: '1 Verhaal',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Bekijk de \'$name\' lijst! Bevat $name verhalen.';
  }

  @override
  String get sharePost => 'Deel';

  @override
  String get noDiscussions => 'Rustig hier. Doorbreek de stilte!';

  @override
  String get social => 'Sociaal';

  @override
  String get system => 'Systeem';

  @override
  String get notificationsTitle => 'Meldingen';

  @override
  String get unblockUser => 'Deblokkeren';

  @override
  String get charactersLabel => 'Karakters';

  @override
  String get today => 'Vandaag';

  @override
  String get startDiscussion => 'Discussie starten';

  @override
  String get reportPost => 'Rapporteer';

  @override
  String get legalSection => 'Legaal';

  @override
  String get noTrending => 'Nog geen trends';

  @override
  String get amount => 'Bedrag';

  @override
  String get invalidFeaturedCleared =>
      'Ongeldige aanbevolen vermeldingen opgeschoond.';

  @override
  String get blockConfirmation =>
      'Weet u zeker dat u deze gebruiker wilt blokkeren?';

  @override
  String get recommendationsForYou => 'Aanbevelingen voor jou';

  @override
  String get noRecommendations => 'Nog geen aanbevelingen.';

  @override
  String get noStoriesFound => 'Geen verhalen gevonden.';

  @override
  String get users => 'Gebruikers';

  @override
  String get searchForUsers => 'Typ om gebruikers te zoeken...';

  @override
  String get noUsersFound => 'Geen gebruikers gevonden.';

  @override
  String get requests => 'Verzoeken';

  @override
  String get matches => 'Wedstrijden';

  @override
  String get noMatchesYet => 'Nog geen wedstrijden.';

  @override
  String get selected => 'Geselecteerd';

  @override
  String get mostLikedChapter => 'Meest geliefde hoofdstuk';

  @override
  String get cantMessage => 'Kan bericht niet verzenden';

  @override
  String get copy => 'Kopieer';

  @override
  String get addSection => 'Sectie toevoegen';

  @override
  String get popularTags => 'Populaire labels';

  @override
  String get writerStats => 'Schrijverstatistieken';

  @override
  String get mustLogin => 'U moet inloggen';

  @override
  String get readyToExploreWorld => 'Klaar om nieuwe werelden te verkennen?';

  @override
  String get viewWorld => 'Bekijk de wereld';

  @override
  String get resume => 'Hervatten';

  @override
  String get finish => 'Afwerking';

  @override
  String get tags => 'Labels';

  @override
  String get adultContentWarning =>
      'Waarschuwing voor inhoud voor volwassenen (18+)';

  @override
  String get freeChapters => 'Gratis hoofdstukken';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Gebruiker';

  @override
  String get photoSent => '📸 Foto verzonden';

  @override
  String get photoMessage2 => '📸 Foto';

  @override
  String get contentLoadError => 'Fout bij het laden van inhoud.';

  @override
  String get paymentError => 'Betalingsfout';

  @override
  String get errorGeneric => 'Fout';

  @override
  String get storyLanguage => 'Verhaal Taal';

  @override
  String get contentLanguagePref => 'Taalvoorkeur voor inhoud';

  @override
  String get contentLangDesc =>
      'Welke taalinhoud zou u graag op de Ontdek-pagina willen zien?';

  @override
  String get contentSection => 'INHOUD';

  @override
  String get chinese => 'Chinees';

  @override
  String get hindi => 'Hindi';

  @override
  String get portuguese => 'Portugees';

  @override
  String get japanese => 'Japans';

  @override
  String get arabic => 'Arabisch';

  @override
  String get korean => 'Koreaans';

  @override
  String get sendFeedback => 'Feedback verzenden';

  @override
  String get feedbackPlaceholder => 'Schrijffout, suggestie of klacht...';

  @override
  String get feedbackSent => 'Bericht verzonden!';

  @override
  String get noFeedback => 'Nog geen berichten.';

  @override
  String get writeReply => 'Schrijf uw antwoord...';

  @override
  String get replySent => 'Antwoord verzonden!';

  @override
  String get systemAndFeedback => 'Systeem';

  @override
  String get signature => 'Handtekening';

  @override
  String get codexTeam => 'CODEX-team';

  @override
  String get feedbackTitle => 'Feedback';

  @override
  String get feedbackSubtitle => 'Wij horen graag van u!';

  @override
  String get feedbackHint => 'Schrijf hier uw feedback...';

  @override
  String get feedbackError =>
      'Feedback kon niet worden verzonden. Probeer het later opnieuw.';

  @override
  String get feedbackTypeLabel => 'Feedbacktype';

  @override
  String get bugReport => 'Bugrapport';

  @override
  String get featureRequest => 'Functieverzoek';

  @override
  String get generalFeedback => 'Algemene feedback';

  @override
  String get selectFeedbackType => 'Selecteer feedbacktype';

  @override
  String get feedbackTypeRequired => 'Feedbacktype is vereist.';

  @override
  String get yourMessage => 'Jouw bericht';

  @override
  String get adminReply => 'Beheerder antwoord';

  @override
  String get waitingForReply => 'Wachten op antwoord...';

  @override
  String get updateAvailableTitle => 'Nieuwe update beschikbaar!';

  @override
  String get updateAvailableDesc =>
      'Download de update voor een betere ervaring en nieuwe functies.';

  @override
  String get updateRequiredDesc =>
      'U moet deze update installeren om de app te kunnen blijven gebruiken.';

  @override
  String get updateNowButton => 'Nu bijwerken';

  @override
  String get updateLaterButton => 'Later';

  @override
  String get updateRequiredWarning => 'Deze update is vereist';

  @override
  String get tutorialHomeWalletTitle => 'Portemonnee en winkel';

  @override
  String get tutorialHomeWalletDesc =>
      'Bekijk uw Codex Coin-saldo en koop nieuwe munten in de winkel.';

  @override
  String get tutorialHomeNotificationsTitle => 'Meldingen';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Ontvang direct meldingen over je verhalen en nieuwe volgers.';

  @override
  String get tutorialHomeChatTitle => 'Berichten';

  @override
  String get tutorialHomeChatDesc => 'Bericht met andere schrijvers en lezers.';

  @override
  String get tutorialHomeForumTitle => 'Forum en discussie';

  @override
  String get tutorialHomeForumDesc =>
      'Gebruik hier om te communiceren met de community en onderwerpen te bespreken.';

  @override
  String get tutorialHomeWriteTitle => 'Schrijf verhaal';

  @override
  String get tutorialHomeWriteDesc =>
      'Klik op deze knop om uw eigen verhaal te creëren en dit aan de wereld bekend te maken.';

  @override
  String get tutorialHomeProfileTitle => 'Mijn profiel';

  @override
  String get tutorialHomeProfileDesc =>
      'Ga hierheen om uw verhalen en profielinstellingen te beheren.';

  @override
  String get tutorialHomeMatchTitle => 'Schrijver wedstrijd';

  @override
  String get tutorialHomeMatchDesc =>
      'Gebruik deze knop om nieuwe schrijvers te ontdekken en ermee te matchen! Laten we het proberen.';

  @override
  String get tutorialChatNewMsgTitle => 'Nieuw bericht';

  @override
  String get tutorialChatNewMsgDesc => 'Start vanaf hier een nieuwe chat.';

  @override
  String get tutorialChatSearchTitle => 'Zoeken';

  @override
  String get tutorialChatSearchDesc => 'Zoek binnen uw bestaande chats.';

  @override
  String get tutorialProfileEditTitle => 'Profiel bewerken';

  @override
  String get tutorialProfileEditDesc =>
      'Update hier uw biografie, gebruikersnaam en profielfoto\'s.';

  @override
  String get tutorialProfileSettingsTitle => 'Instellingen';

  @override
  String get tutorialProfileSettingsDesc =>
      'Beheer hier app-voorkeuren, privacy-instellingen en thema.';

  @override
  String get tutorialSearchTitle => 'Uitgebreid zoeken';

  @override
  String get tutorialSearchDesc =>
      'Zoek op verhaalnaam, auteur of trefwoorden.';

  @override
  String get tutorialSearchCategoriesTitle => 'Categorieën';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Filter verhalen door genres te selecteren waarin u geïnteresseerd bent.';

  @override
  String get tutorialDiscussionTitle => 'Discussieonderwerpen';

  @override
  String get tutorialDiscussionDesc =>
      'Bekijk huidige discussies waar u kunt communiceren met de community.';

  @override
  String get tutorialDiscussionAddTitle => 'Nieuw onderwerp openen';

  @override
  String get tutorialDiscussionAddDesc =>
      'Gebruik deze knop om uw eigen discussieonderwerp te starten.';

  @override
  String get tutorialCoinPackagesTitle => 'Codex-muntpakketten';

  @override
  String get tutorialCoinPackagesDesc =>
      'Ontvang munten om toegang te krijgen tot originele verhalen en om schrijvers te ondersteunen.';

  @override
  String get tutorialCoinFreeTitle => 'Gratis munt';

  @override
  String get tutorialCoinFreeDesc =>
      'Verdien gratis munten door advertenties of dagelijkse bonussen te bekijken.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Rangschikkingsfilters';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Bekijk wekelijkse, maandelijkse of all time beste resultaten.';

  @override
  String get tutorialLeaderboardListTitle => 'Podium';

  @override
  String get tutorialLeaderboardListDesc =>
      'Ontdek de populairste schrijvers en verhalen van de app.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Verhaalomslag';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Upload een opvallende omslagfoto om indruk te maken op lezers.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Verhaaldetails';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Definieer uw verhaal door de titel, samenvatting en genres in te stellen.';

  @override
  String get tutorialWriteStatsTitle => 'Schrijverstatistieken';

  @override
  String get tutorialWriteStatsDesc =>
      'Houd hier het totale aantal gelezen, likes en volgers van je verhalen bij.';

  @override
  String get tutorialWriteCreateTitle => 'Creëer een nieuw verhaal';

  @override
  String get tutorialWriteCreateDesc =>
      'Laat je fantasie de vrije loop! Gebruik deze knop om een ​​nieuw verhaal te schrijven.';

  @override
  String get tutorialReadingSettingsTitle => 'Weergave-instellingen';

  @override
  String get tutorialReadingSettingsDesc =>
      'Pas de lettergrootte, het type en de achtergrondkleur naar wens aan.';

  @override
  String get tutorialReadingTtsTitle => 'Stem lezen';

  @override
  String get tutorialReadingTtsDesc =>
      'Wil je naar het verhaal luisteren? Start gesproken voorlezen met deze knop.';

  @override
  String get tutorialReadingLikeTitle => 'Vind ik leuk en reageer';

  @override
  String get tutorialReadingLikeDesc =>
      'Vind het verhaal leuk om de auteur te steunen en deel gedachten in reacties.';

  @override
  String get tutorialMatchCardTitle => 'Schrijverkaarten';

  @override
  String get tutorialMatchCardDesc =>
      'Bekijk hier schrijversprofielen en populaire verhalen.';

  @override
  String get tutorialMatchLikeTitle => 'Zoals';

  @override
  String get tutorialMatchLikeDesc =>
      'Veeg naar rechts of druk op deze knop om de schrijver leuk te vinden.';

  @override
  String get tutorialMatchDislikeTitle => 'Pass';

  @override
  String get tutorialMatchDislikeDesc =>
      'Veeg naar links of druk op deze knop als je niet geïnteresseerd bent.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Super leuk';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Erg leuk gevonden? Super leuk om aandacht te krijgen!';

  @override
  String get tutorialSkip => 'OVERSLAAN';

  @override
  String get tutorialContinueReadingTitle => 'Ga door met lezen';

  @override
  String get tutorialContinueReadingDesc =>
      'Ga verder met je verhalen vanaf waar je was gebleven.';

  @override
  String get tutorialStoryCardsTitle => 'Verhaalkaarten';

  @override
  String get tutorialStoryCardsDesc =>
      'Tik om te beginnen met lezen of details te bekijken.';

  @override
  String get tutorialLibraryTitle => 'Jouw bibliotheek';

  @override
  String get tutorialLibraryDesc =>
      'Bekijk hier uw opgeslagen verhalen, downloads en leeslijsten.';

  @override
  String get tutorialMenuSettingsTitle => 'Menu en instellingen';

  @override
  String get tutorialMenuSettingsDesc =>
      'Vind instellingen, thema-opties, scorebord en meer in dit menu.';

  @override
  String get tutorialWelcomeTitle => 'Welkom bij Codex!';

  @override
  String get tutorialWelcomeDesc =>
      'Laten we u de app voorstellen. Tik ergens om door te gaan of de rondleiding over te slaan.';

  @override
  String get totalLabel => 'totaal';

  @override
  String get reactionsLabel => 'Reacties';

  @override
  String get voiceNotesLabel => 'Spraaknotities';

  @override
  String get recordLabel => 'Opnemen';

  @override
  String get noVoiceNotes => 'Nog geen gesproken notities';

  @override
  String get firstVoiceNotePrompt => 'Laat de eerste stemnoot achter!';

  @override
  String get microphonePermissionRequired => 'Microfoontoestemming vereist';

  @override
  String get saveVoiceNote => 'Spraaknotitie opslaan';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Spraakopname voor paragraaf $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Maximaal $time';
  }

  @override
  String get startRecordingPrompt => 'Tik op de knop om de opname te starten';

  @override
  String get voiceNoteUploadError => 'Uploaden van spraaknotities is mislukt';

  @override
  String get report => 'Rapporteer';

  @override
  String get podcastStudio => 'Podcaststudio';

  @override
  String get soundEffects => 'Geluidseffecten';

  @override
  String get startNarrationPrompt =>
      'Tik op de opnameknop om het vertellen van het hoofdstuk te starten';

  @override
  String get narrationUploading => 'Vertelling wordt geüpload...';

  @override
  String get narrationUploadSuccess => 'Succesvol geüpload!';

  @override
  String get narrationUploadError => 'Uploaden mislukt';

  @override
  String get selectNarration => 'Selecteer Vertelling';

  @override
  String narratorLabel(String name) {
    return 'Verteller: $name';
  }

  @override
  String get noNarrations => 'Nog geen vertellingen';

  @override
  String get firstNarrationPrompt => 'Neem het eerste audioboek op!';

  @override
  String get pendingNarrationsEmpty => 'Geen lopende verhalen';

  @override
  String get approve => 'Goedkeuren';

  @override
  String get nowPlaying => 'NU SPEELT';

  @override
  String get sleepTimer => 'Slaaptimer';

  @override
  String minutesLabel(int minutes) {
    return '$minutes minuten';
  }

  @override
  String get endOfChapter => 'Einde van hoofdstuk';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Stop na $minutes minuten';
  }

  @override
  String get newAudioChapter => 'Nieuw audiohoofdstuk';

  @override
  String get editAudioChapter => 'Hoofdstuk bewerken';

  @override
  String get recordingStatusLabel => 'Opnemen...';

  @override
  String get recordingCompleteLabel => 'Opname voltooid';

  @override
  String get rerecordLabel => 'Opnieuw opnemen';

  @override
  String get readyToRecordLabel => 'Klaar om op te nemen';

  @override
  String get startRecordingActionLabel =>
      'Tik op de knop om de opname te starten';

  @override
  String get storyFormat => 'Verhaalformaat';

  @override
  String get writtenStory => 'Geschreven verhaal';

  @override
  String get writeText => 'Schrijf als tekst';

  @override
  String get audioStory => 'Audioverhaal';

  @override
  String get recordAudio => 'Opnemen als audio';

  @override
  String get audioStoryInfo =>
      'U neemt uw verhaal op als audio. Je kunt elk hoofdstuk met microfoon lezen.';

  @override
  String get effectRain => 'Regen';

  @override
  String get effectThunder => 'Donder';

  @override
  String get effectWind => 'Wind';

  @override
  String get effectFire => 'Vuur';

  @override
  String get effectOcean => 'Oceaan golven';

  @override
  String get effectBirds => 'Vogels';

  @override
  String get effectFootsteps => 'Voetstappen';

  @override
  String get effectDoor => 'Deur openen';

  @override
  String get effectKnock => 'Deur kloppen';

  @override
  String get effectGlass => 'Glas breken';

  @override
  String get effectSuspense => 'Spanning';

  @override
  String get effectRomantic => 'Romantisch';

  @override
  String get effectHappy => 'Gelukkig';

  @override
  String get effectSad => 'Triest';

  @override
  String get effectHorror => 'Verschrikking';

  @override
  String get effectCrowd => 'Menigte';

  @override
  String get effectCity => 'Stad';

  @override
  String get effectForest => 'Bos';

  @override
  String get anonymousLabel => 'Anoniem';

  @override
  String get categoryNature => 'Natuur';

  @override
  String get categoryAction => 'Actie';

  @override
  String get categoryMusic => 'Muziek';

  @override
  String get categoryAmbience => 'Sfeer';

  @override
  String get pleaseEnterChapterTitle => 'Voer de hoofdstuktitel in';

  @override
  String get pleaseRecordAudio => 'Neem alstublieft audio op';

  @override
  String get paragraph => 'Paragraaf';

  @override
  String get noPendingNarrations => 'Geen lopende verhalen';

  @override
  String effectsCount(int count) {
    return '$count effecten';
  }

  @override
  String get studioGain => 'Winst';

  @override
  String get studioReverb => 'Galm';

  @override
  String get studioNoiseReduction => 'Ruisonderdrukking';

  @override
  String get micSettings => 'Microfooninstellingen';

  @override
  String get waveform => 'Golfvorm';

  @override
  String get fromYourVoice => 'Van jouw stem';

  @override
  String get listenNow => 'Luister nu';

  @override
  String get minutes => 'Minuten';

  @override
  String get effectPiano => 'Piano';

  @override
  String get speed => 'Snelheid';

  @override
  String get likeVerb => 'Zoals';

  @override
  String get studioRecording => 'Opname';

  @override
  String get studioPaused => 'Gepauzeerd';

  @override
  String get studioResume => 'Hervatten';

  @override
  String get studioStop => 'Stop';

  @override
  String get studioTrimStart => 'Trimbegin';

  @override
  String get studioTrimEnd => 'Trim-einde';

  @override
  String get studioDeleteSegment => 'Segment verwijderen';

  @override
  String get studioNoiseRemoval => 'Ruisverwijdering';

  @override
  String get studioAudioCleaning => 'Audio-reiniging';

  @override
  String get studioEffectsLibrary => 'Effectenbibliotheek';

  @override
  String get authorNote => 'Opmerking van de auteur';

  @override
  String get listenAuthorNote => 'Luister naar de notitie van de auteur';

  @override
  String get addToCollection => 'Toevoegen aan collectie';

  @override
  String get createCollection => 'Verzameling maken';

  @override
  String get collectionName => 'Collectienaam';

  @override
  String get myCollections => 'Mijn collecties';

  @override
  String get readyToRecord => 'Klaar om op te nemen';

  @override
  String get script => 'Script';

  @override
  String get autoScroll => 'Automatisch scrollen';

  @override
  String get discardRecordingTitle => 'Gooi de opname weg';

  @override
  String get discardRecordingDesc => 'Opnamebeschrijving weggooien';

  @override
  String get uploadSuccess => 'Uploaden succes';

  @override
  String uploadFailed(String error) {
    return 'Uploaden mislukt';
  }

  @override
  String get narrationPublishedTitle => 'Vertelling gepubliceerd';

  @override
  String get narrationPublishedDesc => 'Vertelling Gepubliceerde beschrijving';

  @override
  String get micPermissionRequired => 'Microfoontoestemming vereist';

  @override
  String get giftLabel => 'Cadeaulabel';

  @override
  String get bookmark => 'Bladwijzer';

  @override
  String get bookmarkAdded => 'Bladwijzer toegevoegd';

  @override
  String get bookmarkRemoved => 'Bladwijzer verwijderd';

  @override
  String get selectGift => 'Selecteer Cadeau';

  @override
  String giftSent(String name) {
    return 'Cadeau verzonden naar: $name';
  }

  @override
  String get premiumListening => 'Premium luisteren';

  @override
  String get noCollectionsYet => 'Nog geen collecties.';

  @override
  String get createFirstCollection => 'Creëer je eerste collectie!';

  @override
  String storiesCount(int count) {
    return '$count verhalen';
  }

  @override
  String get addedToCollection => 'Toegevoegd aan collectie';

  @override
  String get removedFromCollection => 'Uit collectie verwijderd';

  @override
  String get reviewRecording => 'Bekijk de opname';

  @override
  String get rerecord => 'Opnieuw opnemen';

  @override
  String get exitRecordingTitle => 'Sluit de opname af';

  @override
  String get exitRecordingMessage => 'Sluit het opnamebericht af';

  @override
  String get effectAdded => 'Effect toegevoegd';

  @override
  String get cutRegions => 'Regio\'s knippen';

  @override
  String get recording => 'Opname';

  @override
  String get ready => 'Klaar';

  @override
  String get voiceNote => 'Spraaknotitie';

  @override
  String get ecoCancellation => 'Eco-annulering';

  @override
  String get audioCompression => 'Audiocompressie';

  @override
  String get scriptReading => 'Lezen';

  @override
  String get scriptWriting => 'Schrijven';

  @override
  String get scriptWritingHint => 'Tip voor het schrijven van scripts';

  @override
  String get enterScriptHint => 'Voer Scripthint in';

  @override
  String get audioEditor => 'Audio-editor';

  @override
  String get trimAudio => 'Audio inkorten';

  @override
  String get audioEffects => 'Audio-effecten';

  @override
  String get fadeEffects => 'Fade-effecten';

  @override
  String get backgroundMusic => 'Achtergrondmuziek';

  @override
  String get noiseReduction => 'Ruisonderdrukking';

  @override
  String get bassBoost => 'Basversterking';

  @override
  String get reverb => 'Galm';

  @override
  String get duration => 'Duur';

  @override
  String get applyChanges => 'Wijzigingen toepassen';

  @override
  String get bgMusicRain => 'Regen';

  @override
  String get bgMusicForest => 'Bos';

  @override
  String get bgMusicPiano => 'piano';

  @override
  String get bgMusicLofi => 'Lofi';

  @override
  String get bgMusicOcean => 'Oceaan';

  @override
  String get bgMusicCafe => 'Café';

  @override
  String get equalizer => 'Equalizer';

  @override
  String get bass => 'Bas';

  @override
  String get treble => 'Drievoudig';

  @override
  String get reset => 'Opnieuw instellen';

  @override
  String get addBookmark => 'Voeg bladwijzer toe';

  @override
  String get bookmarks => 'Bladwijzers';

  @override
  String get noBookmarks => 'Nog geen bladwijzers.';

  @override
  String get downloadForOffline => 'Offline downloaden';

  @override
  String get downloading => 'Downloaden...';

  @override
  String get deleteDownload => 'Downloaden verwijderen';

  @override
  String get deleteDownloadConfirm => 'Verwijderen Downloaden Bevestigen';

  @override
  String get shareAtTime => 'Deel op tijd';

  @override
  String get searchWord => 'Zoek woord';

  @override
  String get chapterTitle => 'Hoofdstuktitel';

  @override
  String get apply => 'Toepassen';

  @override
  String get maxDistance => 'Maximale afstand';

  @override
  String get defaultUserName => 'Gebruiker';

  @override
  String get insufficientCoinsForSuperLike =>
      'Onvoldoende munten voor Editor\'s Choice!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'Verhaal niet gevonden';

  @override
  String get continueListening => 'Ga door met luisteren';

  @override
  String get continueReadingPrefix => 'Waar je gebleven bent:';

  @override
  String get startListening => 'BEGIN MET LUISTEREN';

  @override
  String get minutesAbbr => 'min';

  @override
  String get audioNote => 'Audionoot';

  @override
  String get commentAction => 'Commentaar';

  @override
  String get commentNotificationTitle => 'Nieuwe reactie op je verhaal! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username heeft gereageerd op een citaat: \"$username\"';
  }

  @override
  String get tokenError => 'Tokeninformatie niet beschikbaar.';

  @override
  String get socialLikeNotifTitle => 'Nieuw Vind ik leuk';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name vond je bericht leuk: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'Nieuw antwoord';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name heeft op je bericht gereageerd: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Geciteerd';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name heeft jouw bericht geciteerd: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'Opnieuw gepost';

  @override
  String socialRepostNotifBody(String name) {
    return '$name heeft je bericht opnieuw gepost.';
  }

  @override
  String get codexCoinRateTR => '1 Codex-munt = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 Codexmunt = 0,20';

  @override
  String codexCoinLabel(int amount) {
    return 'bedrag CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Beheer en instellingen';

  @override
  String get loginRequired => 'Gelieve in te loggen';

  @override
  String get noDrafts => 'Geen concepten gevonden.';

  @override
  String get defaultShareText => 'Citaat uit Codex-verhalen...';

  @override
  String get requiredField => 'Dit veld is verplicht';

  @override
  String get passwordMismatch => 'Wachtwoorden komen niet overeen';

  @override
  String get other => 'Anders';

  @override
  String get postUpdated => 'Bericht bijgewerkt!';

  @override
  String get commentDeleted => 'Reactie verwijderd!';

  @override
  String get editComment => 'Reactie bewerken';

  @override
  String get commentUpdated => 'Reactie bijgewerkt!';

  @override
  String get userBlockedYou => 'Deze gebruiker heeft je geblokkeerd';

  @override
  String get unblock => 'Deblokkeren';

  @override
  String get premiumSubscription => 'Codex Premie';

  @override
  String get premiumActive => 'ACTIEF';

  @override
  String get premiumFeatureNoAds => 'Advertentievrije ervaring';

  @override
  String get premiumFeatureMonthlyCoins => 'Elke maand 45 Codex-munten';

  @override
  String get premiumFeatureBadge => 'Exclusieve premium-badge';

  @override
  String premiumExpiryDate(String date) {
    return 'Verloopt: $date';
  }

  @override
  String get purchaseButton => 'Aankoop';

  @override
  String get restorePurchases => 'Aankopen herstellen';

  @override
  String get coinPackageSubtitle => 'Codex-muntenpakket';

  @override
  String get premiumActivated => 'Premiumlidmaatschap geactiveerd! 🎉';

  @override
  String get giftReceivedTitle => 'Cadeau ontvangen! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName heeft je $senderName munten gestuurd voor \'$senderName\'!';
  }

  @override
  String get giftSentTitle => 'Cadeau verzonden ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Je hebt $amount munten naar auteur $amount gestuurd.';
  }

  @override
  String get premiumActiveTitle => 'Premium Actief! 🌟';

  @override
  String get premiumActiveBody =>
      'Uw Codex Premium-lidmaatschap is succesvol geactiveerd. Bedankt!';

  @override
  String get coinsLoadedTitle => 'Munten geladen 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Munten toegevoegd aan uw account. Veel leesplezier!';
  }

  @override
  String get editorsChoiceDesc => 'Must-reads, zeker eens lezen';

  @override
  String get channels => 'Kanalen';

  @override
  String get createChannel => 'Kanaal maken';

  @override
  String get channelDesc => 'Beschrijving';

  @override
  String get channelNameHint => 'Bijvoorbeeld: boekenclub';

  @override
  String get joinChannel => 'Sluit je aan bij Kanaal';

  @override
  String get channelMembers => 'Leden';

  @override
  String get noChannels => 'Nog geen kanalen. Maak er een!';

  @override
  String get createChannelTitle => 'Kanaal maken';

  @override
  String get noPinnedMessages => 'Geen vastgezette berichten.';

  @override
  String pinnedBy(String senderName) {
    return 'Gepind door $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Langzame modus actief. Even geduld a.u.b. ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Media uploaden...';

  @override
  String get shareImage => 'Deel afbeelding';

  @override
  String get shareVideo => 'Deel video';

  @override
  String get camera => 'Camera';

  @override
  String get moderationSettings => 'Moderatie-instellingen';

  @override
  String get slowMode => 'Langzame modus';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s wachttijd tussen berichten';
  }

  @override
  String get selectDuration => 'Selecteer duur';

  @override
  String userMutedFor(String duration) {
    return 'Gebruiker gedempt voor $duration';
  }

  @override
  String get myProfile => 'Mijn profiel';

  @override
  String get promoteToAdmin => 'Promoten tot beheerder';

  @override
  String get demoteAdmin => 'Beheerder verwijderen';

  @override
  String get muteUser => 'Dempen';

  @override
  String get kick => 'Schop';

  @override
  String get ban => 'Verbod';

  @override
  String get unpinMessage => 'Bericht losmaken';

  @override
  String get pinMessage => 'Bericht vastzetten';

  @override
  String welcomeToRoom(String roomName) {
    return 'Welkom in # $roomName kamer!';
  }

  @override
  String get startConversation => 'Begin een gesprek.';

  @override
  String get typeToSearch => 'Typ om te zoeken';

  @override
  String noResultsFor(String query) {
    return 'Geen resultaat voor \"$query\"';
  }

  @override
  String get changePassword => 'Wachtwoord wijzigen';

  @override
  String get oldPassword => 'Oud wachtwoord';

  @override
  String get newPassword => 'Nieuw wachtwoord';

  @override
  String get passwordRequired => 'Wachtwoord vereist';

  @override
  String get incorrectPassword => 'Onjuist wachtwoord';

  @override
  String get passwordUpdated => 'Wachtwoord succesvol bijgewerkt';

  @override
  String enterRoomPassword(String roomName) {
    return 'Voer wachtwoord in voor #$roomName';
  }

  @override
  String get textChannels => 'TEKSTKANALEN';

  @override
  String get createTextChannel => 'Maak een tekstkanaal';

  @override
  String get textChannel => 'Tekstkanaal';

  @override
  String get lockedChannel => 'Vergrendeld kanaal (gecodeerd)';

  @override
  String get editChannel => 'Kanaal bewerken';

  @override
  String get channelDescription => 'Kanaalbeschrijving';

  @override
  String get members => 'LEDEN';

  @override
  String get online => 'ONLINE';

  @override
  String get offline => 'Offline';

  @override
  String get owner => 'Eigenaar';

  @override
  String get admin => 'Beheerder';

  @override
  String slowModeDesc(int seconds) {
    return 'Leden kunnen elke $seconds seconden een bericht sturen.';
  }

  @override
  String get channelCreated => 'Kanaal is succesvol aangemaakt';

  @override
  String get channelDeleted => 'Kanaal verwijderd';

  @override
  String get deleteChannelConfirm =>
      'Weet je zeker dat je dit kanaal wilt verwijderen? Kan niet ongedaan worden gemaakt.';

  @override
  String get leaveChannelConfirm =>
      'Weet je zeker dat je dit kanaal wilt verlaten?';

  @override
  String get messagePinned => 'Bericht vastgezet';

  @override
  String get messageUnpinned => 'Bericht losgemaakt';

  @override
  String get searchChannels => 'Zoek kanalen';

  @override
  String get searchMembers => 'Zoek leden';

  @override
  String get noMembers => 'Geen leden gevonden';

  @override
  String get gallery => 'Galerij';

  @override
  String get copyText => 'Kopieer tekst';

  @override
  String get readingListCreated => 'Leeslijst gemaakt';

  @override
  String get readingListDeleted => 'Leeslijst verwijderd';

  @override
  String get addToReadingList => 'Toevoegen aan leeslijst';

  @override
  String get createReadingList => 'Leeslijst maken';

  @override
  String get publicList => 'Openbaar';

  @override
  String get privateList => 'Privé lijst';

  @override
  String get emptyReadingList => 'Deze leeslijst is leeg';

  @override
  String get join => 'Doe mee';

  @override
  String get required => 'Vereist';

  @override
  String get closeSearch => 'Zoekopdracht sluiten';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Bekijk de leeslijst \'$listName\' die ik op Codex heb gemaakt! Bevat $listName geweldige verhalen.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Mijn Codex-leeslijst: $listName';
  }

  @override
  String get noReadingListsCreated => 'U heeft nog geen lijsten gemaakt.';

  @override
  String get noPublicReadingLists =>
      'Geen openbare lijsten voor deze gebruiker.';

  @override
  String get untitledCollection => 'Titelloze collectie';

  @override
  String get shareList => 'Lijst delen';

  @override
  String get addMembers => 'Leden toevoegen';

  @override
  String get broadcastChannel => 'Omroepkanaal';

  @override
  String get broadcastRoom => 'Uitzendkamer';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Alleen beheerders kunnen berichten plaatsen in deze ruimte.';

  @override
  String get roomCapacity => 'Capaciteit van de kamer';

  @override
  String get unlimited => 'Onbeperkt';

  @override
  String usersCount(int count) {
    return '$count Gebruikers';
  }

  @override
  String get roomFull => 'Kamer vol';

  @override
  String get joinRoom => 'Sluit je aan bij de kamer';

  @override
  String chapterAge(String age) {
    return 'Hoofdstuk $age';
  }

  @override
  String get synopsis => 'Synopsis';

  @override
  String get nextBook => 'Volgende boek';

  @override
  String get currentlyReading => 'Momenteel aan het lezen';

  @override
  String get editorsChoiceAction => 'Keuze van de redactie';

  @override
  String matchScore(int score) {
    return '%$score Overeenkomst';
  }

  @override
  String get nearby => 'In de buurt';

  @override
  String get editMatchProfile => 'Matchprofiel bewerken';

  @override
  String get photosMax5 => 'Foto\'s (max. 6)';

  @override
  String get booksReadCount => 'Boeken lezen';

  @override
  String get favoriteBook => 'Favoriete boek';

  @override
  String get top10Books => 'Favoriete boeken';

  @override
  String get bookLabel => 'Boek';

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
  String get publishedANewStory => 'een nieuw verhaal gepubliceerd';

  @override
  String get publishedANewChapter => 'een nieuw hoofdstuk gepubliceerd';

  @override
  String get codexChatTitle => 'Chat met Codex';

  @override
  String get codexChatSubtitle => 'Chat met karakters';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Codex voorbereiden...';

  @override
  String get codexActivate => 'Codex activeren';

  @override
  String get codexLoadingInfo =>
      'Codex-engine downloaden (~2,5 GB). Dit is een eenmalig proces voor volledig offline gebruik.';

  @override
  String get codexFirstTimeInfo =>
      'Om met dit personage te kunnen chatten, moet ik de Codex-engine naar je telefoon downloaden (~2,5 GB). Eenmaal gedownload, werkt het 100% offline.';

  @override
  String get stopDownload => 'Stop met downloaden';

  @override
  String get codexOfflineSupport => 'Geen internet vereist na het downloaden';

  @override
  String get poweredByCodex => 'Mogelijk gemaakt door Codex';

  @override
  String get aboutCodex => 'Over Codex';

  @override
  String get codexDescription =>
      'Codex is een eigen AI-engine die speciaal voor Codex Story is ontwikkeld. Alle verwerking gebeurt rechtstreeks op uw apparaat.';

  @override
  String get codexLabelEngine => '🚀 Motor';

  @override
  String get codexLabelPrivacy => '🔒Privacy';

  @override
  String get codexLabelInternet => '🌐Internet';

  @override
  String get codexLabelChat => '💬 Chatten';

  @override
  String get codexStatusUnlimitedChat => 'Onbeperkt berichtenverkeer';

  @override
  String get codexStatusPrivacyInfo => 'Gegevens verlaten het apparaat nooit';

  @override
  String get codexStatusNoInternet => 'Niet vereist (volledig offline)';

  @override
  String get codexStatusCheckingDevice => 'Apparaat controleren...';

  @override
  String get codexStatusCheckingModel => 'Modelbestand controleren...';

  @override
  String get codexStatusLoadingContext =>
      'Hoofdstukken en karaktercontext laden...';

  @override
  String get codexStatusStartingSession => 'Karaktersessie starten...';

  @override
  String get codexToChatWith => 'om mee te chatten';

  @override
  String codexChatHint(String characterName) {
    return 'Praat met $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'Modelbestand niet gevonden. Download eerst.';

  @override
  String get storyWorldTitle => 'Verhaalwereld';

  @override
  String get charactersTab => 'Karakters';

  @override
  String get glossaryTab => 'Woordenlijst';

  @override
  String get timelineTab => 'Tijdlijn';

  @override
  String get factionsTab => 'Facties';

  @override
  String get worldMapTab => 'Wereldkaart';

  @override
  String get relationMapTab => 'Relatiekaart';

  @override
  String get factionName => 'Fractienaam';

  @override
  String get factionMotto => 'Motto';

  @override
  String get factionMottoHint => 'Bijvoorbeeld: Eenheid is kracht...';

  @override
  String get factionDescription => 'Beschrijving';

  @override
  String get factionColor => 'Kleur';

  @override
  String get factionMembers => 'Leden';

  @override
  String get addFaction => 'Factie toevoegen';

  @override
  String get editFaction => 'Fractie bewerken';

  @override
  String get noFactionsYet => 'Er zijn nog geen facties toegevoegd.';

  @override
  String get selectMembers => 'Selecteer Leden';

  @override
  String memberCount(int count) {
    return '$count Leden';
  }

  @override
  String get addRelation => 'Relatie toevoegen';

  @override
  String get editRelation => 'Relatie bewerken';

  @override
  String get relationType => 'Typ';

  @override
  String get relationRomantic => '❤️ Romantisch';

  @override
  String get relationEnemy => '⚔️ Vijand';

  @override
  String get relationFamily => '👨‍👩‍👧Familie';

  @override
  String get relationAlly => '🤝 Allie';

  @override
  String get relationRival => '🔥 Rivaliteit';

  @override
  String get relationMentor => '🎓 Mentor';

  @override
  String get relationBetrayal => '💔Verraad';

  @override
  String get relationServant => '🛡️ Bediende';

  @override
  String get relationPolitical => '🏛️ Politiek';

  @override
  String get relationMysterious => '❓ Mysterieus';

  @override
  String get relationDescription => 'Beschrijving';

  @override
  String get relationStrength => 'Relatiesterkte';

  @override
  String get relationDirection => 'Richting';

  @override
  String get oneWay => 'Eén manier';

  @override
  String get twoWay => 'Tweerichtingsverkeer';

  @override
  String get showAll => 'Allemaal';

  @override
  String get connections => 'verbindingen';

  @override
  String get noRelationsYet => 'Er zijn nog geen karakterrelaties toegevoegd.';

  @override
  String get selectCharacter => 'Selecteer Karakter';

  @override
  String get fromCharacter => 'Van';

  @override
  String get toCharacter => 'Aan';

  @override
  String get characterStatus => 'Status';

  @override
  String get statusAlive => 'Levend';

  @override
  String get statusDead => 'Dood';

  @override
  String get statusMissing => 'Ontbreekt';

  @override
  String get statusUnknown => 'Onbekend';

  @override
  String get firstAppearance => 'Eerste verschijning';

  @override
  String get firstAppearanceHint => 'Bijv.: Hoofdstuk 3';

  @override
  String get personalityTraits => 'Persoonlijkheidskenmerken';

  @override
  String get addTrait => 'Eigenschap toevoegen';

  @override
  String get traitName => 'Naam van eigenschap';

  @override
  String get traitNameHint => 'Bijvoorbeeld: moed';

  @override
  String get traitValue => 'Waarde (1-10)';

  @override
  String get characterGallery => 'Karaktergalerij';

  @override
  String get addImage => 'Afbeelding toevoegen';

  @override
  String get characterProfile => 'Karakterprofiel';

  @override
  String get worldMap => 'Wereldkaart';

  @override
  String get uploadMap => 'Kaart uploaden';

  @override
  String get addPin => 'Pin toevoegen';

  @override
  String get editPin => 'Pin bewerken';

  @override
  String get pinTitle => 'Locatienaam';

  @override
  String get pinDescription => 'Locatiebeschrijving';

  @override
  String get noPinsYet => 'Er zijn nog geen pinnen toegevoegd.';

  @override
  String get noMapYet => 'Er is nog geen wereldkaart geüpload.';

  @override
  String get tapToAddPin => 'Tik op de kaart om een speld toe te voegen';

  @override
  String get authorControls => 'Auteurscontroles';

  @override
  String get visibilitySettings => 'Zichtbaarheidsinstellingen';

  @override
  String get hideItem => 'Verbergen';

  @override
  String get showItem => 'Toon';

  @override
  String get spoilerProtection => 'Spoilerbescherming';

  @override
  String get visibleAfterChapter => 'Zichtbaar na hoofdstuk';

  @override
  String get worldStats => 'Wereldstatistieken';

  @override
  String get hiddenItems => 'Verborgen voorwerpen';

  @override
  String get visibleItems => 'Zichtbare items';

  @override
  String get exploreWorld => 'Verken de wereld';

  @override
  String get worldBuilding => 'Wereld gebouw';

  @override
  String get noContentYet => 'Nog geen inhoud toegevoegd.';

  @override
  String get writeToCreateStory => 'Schrijf om een verhaal te creëren';

  @override
  String get recordToCreateStory => 'Neem op om een verhaal te creëren';

  @override
  String get voiceNoteManagementDesc =>
      'Er is een spraaknotitie bij uw verhaal gevoegd. Wat zou je graag willen doen?';

  @override
  String get draftAutoLoaded => 'Concept automatisch geladen';

  @override
  String get draftFound => 'Concept gevonden';

  @override
  String get draftRestoreQuestion =>
      'U heeft een niet-opgeslagen concept. Wilt u deze laden?';

  @override
  String get noDelete => 'Nee, verwijderen';

  @override
  String get yesLoad => 'Ja, laden';

  @override
  String get selectHint => 'Selecteer...';

  @override
  String get currentMembers => 'Huidige leden';

  @override
  String get charactersCount => 'tel tekens';

  @override
  String get wordCountLabel => 'tel woorden';

  @override
  String get overview => 'Overzicht';

  @override
  String get analytics => 'Analyses';

  @override
  String get quickLook => 'Snel kijken';

  @override
  String get likesNoun => 'Vind ik leuk';

  @override
  String get commentsNoun => 'Opmerkingen';

  @override
  String get libraryNoun => 'Bibliotheek';

  @override
  String get authorNoteTab => 'Opmerking van de auteur';

  @override
  String get storyTip => 'Verhaaltip';

  @override
  String get dashboardAuthorNoteDesc =>
      'Zorg ervoor dat uw omslagfoto van hoge kwaliteit is. Lezers klikken 40% meer op aantrekkelijke covers.';

  @override
  String get formatInteractive => 'Interactief verhaal';

  @override
  String get formatStandard => 'Standaard';

  @override
  String get interactiveStoryDesc =>
      'Creëer een interactieve fictie met vertakkende paden en verschillende eindes op basis van de keuzes van de lezer.';

  @override
  String get standardStoryDesc =>
      'Traditionele lineaire leeservaring, hoofdstuk voor hoofdstuk geschreven.';

  @override
  String get nodes => 'Knooppunten';

  @override
  String get roadmap => 'Routekaart';

  @override
  String get howToWriteInteractive => 'Hoe schrijf je een interactief verhaal?';

  @override
  String get howToWriteStep1Title => 'Startknooppunt maken';

  @override
  String get howToWriteStep1Desc =>
      'Het eerste knooppunt dat u toevoegt, wordt het beginpunt van het verhaal.';

  @override
  String get howToWriteStep2Title => 'Verhaaltekst schrijven';

  @override
  String get howToWriteStep2Desc =>
      'Schrijf de paragrafen die de lezer binnen het knooppunt ziet.';

  @override
  String get howToWriteStep3Title => 'Voeg beslissingsopties toe';

  @override
  String get howToWriteStep3Desc =>
      'Voeg knoppen toe zoals \'Ga links\', \'Ga rechts\' voor de lezer.';

  @override
  String get howToWriteStep4Title => 'Knooppunten aan elkaar koppelen';

  @override
  String get howToWriteStep4Desc =>
      'Selecteer naar welk knooppunt elke beslissing leidt.';

  @override
  String get howToWriteStep5Title => 'Eindpunten instellen';

  @override
  String get howToWriteStep5Desc =>
      'Markeer knooppunten waar het verhaal eindigt als \'Eindpunt\'.';

  @override
  String get gotItClose => 'Ik snap het, dichtbij';

  @override
  String get totalNodes => 'Totaal knooppunten';

  @override
  String get endPoints => 'Eindpunten';

  @override
  String get noChoiceNodes => 'Geen keuzes';

  @override
  String get unlinkedOptions => 'Ontkoppeld';

  @override
  String get fullyLinked => 'Volledig gekoppeld';

  @override
  String get missingLink => 'Ontbrekende schakel';

  @override
  String get noOptions => 'Geen opties';

  @override
  String get endNode => 'Eindknooppunt';

  @override
  String get unlinked => 'Ontkoppeld';

  @override
  String get notSet => 'Niet ingesteld';

  @override
  String nodeOptions(int count) {
    return 'Opties: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Weet u zeker dat u dit knooppunt en de daaraan gekoppelde opties wilt verwijderen?';

  @override
  String get treeStartNode => 'Begin knooppunt';

  @override
  String get treeNormalNode => 'Regulier knooppunt';

  @override
  String get treeEndNode => 'Eindknooppunt';

  @override
  String get treeWarning => 'Ontbreekt/Fout';

  @override
  String routeTo(String target) {
    return 'Doel: $target';
  }

  @override
  String get nodeEditor => 'Knooppunt-editor';

  @override
  String get addNode => 'Nieuw knooppunt toevoegen';

  @override
  String get editNode => 'Knooppunt bewerken';

  @override
  String get nodeTitle => 'Knooppunttitel';

  @override
  String get nodeContent => 'Verhaalinhoud';

  @override
  String get nodeTitleHint => 'Bijvoorbeeld: het donkere bos';

  @override
  String get nodeContentHint =>
      'Wat gebeurt er in dit deel van het verhaal? Beschrijf de scène...';

  @override
  String get nodeIsEnd => 'Is dit een EINDpunt?';

  @override
  String get nodeIsEndDesc =>
      'Indien geselecteerd, worden er geen opties gegeven en eindigt het verhaal hier.';

  @override
  String get options => 'Opties';

  @override
  String get addOption => 'Optie toevoegen';

  @override
  String get optionTextHint => 'Bijvoorbeeld: Ga dieper het bos in';

  @override
  String get targetNodeNotSet => 'Doelknooppunt niet ingesteld';

  @override
  String targetNodeSet(String target) {
    return 'Doel: $target';
  }

  @override
  String get selectTargetNode => 'Selecteer Doelknooppunt';

  @override
  String get nodeStartStart => 'Begin opnieuw';

  @override
  String nodeTransitions(int count) {
    return 'Stap $count';
  }

  @override
  String get decisionRequired => 'Beslissing vereist:';

  @override
  String get noOptionForReader =>
      'Er zijn hier geen opties toegevoegd voor de lezer.';

  @override
  String get optionNotLinked =>
      'Deze optie is nog aan geen enkel knooppunt gekoppeld!';

  @override
  String get storyEnd => 'HET EINDE';

  @override
  String storyEndSteps(int count) {
    return 'Je hebt dit einde bereikt in $count stappen!';
  }

  @override
  String get storyEndChoices => 'Jouw keuzes hebben je naar dit einde geleid.';

  @override
  String get playAgainDiff => 'Speel opnieuw met verschillende keuzes';

  @override
  String get badgeInteractive => 'INTERACTIEF';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'AUDIOBOEK';

  @override
  String get likeLoginRequired => 'Je moet inloggen om het leuk te vinden.';

  @override
  String get giftLoginRequired =>
      'Om een cadeau te kunnen versturen, moet u inloggen.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Munten verzonden naar auteur! Bedankt 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Kan het cadeau niet verzenden: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Er is een fout opgetreden: $error';
  }

  @override
  String get targetNodeNotFound => 'Doelknooppunt niet gevonden.';

  @override
  String get noDataFound => 'Geen gegevens gevonden.';

  @override
  String get goBack => 'Ga terug';

  @override
  String welcomeUser(String name) {
    return 'Welkom, $name';
  }

  @override
  String get writeJourneyReady =>
      'Wat kun je vandaag doen op je auteurschapsreis?';

  @override
  String get coAuthors => 'Co-auteurs';

  @override
  String get addCoAuthor => 'Toevoegen';

  @override
  String get noCoAuthorsYet => 'Nog geen co-auteurs.';

  @override
  String get searchUserHint => 'Zoeken met gebruikersnaam...';

  @override
  String get coAuthorInviteTitle => 'Uitnodiging voor co-auteur';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName heeft jou als co-auteur toegevoegd aan het verhaal \'$senderName\'!';
  }

  @override
  String get unnamedStory => 'Naamloos verhaal';

  @override
  String get anonymousWriter => 'Een schrijver';

  @override
  String currentlyEditing(String name) {
    return 'Momenteel aan het bewerken: $name';
  }

  @override
  String get unnamedCoAuthor => 'Co-auteur';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'We raden aan om minimaal 3 hoofdstukken vrij te laten voor Codex Originals. Als lezers de eerste hoofdstukken leuk vinden, zullen ze de rest van het verhaal willen kopen.';

  @override
  String get swipeUpForNextCody => 'Veeg omhoog voor de volgende Cody\'s';

  @override
  String get featuresSection => 'EIGENSCHAPPEN';

  @override
  String get codexWrapped => 'Codex ingepakt';

  @override
  String get codexWrappedDesc => 'Uw jaarlijkse leesoverzicht';

  @override
  String get readingChallenges => 'Uitdagingen lezen';

  @override
  String get readingChallengesDesc => 'Stel uw leesdoelen in';

  @override
  String get writingStreak => 'Schrijfstrook';

  @override
  String get writingStreakDesc => 'Houd uw dagelijkse schrijfgewoonte bij';

  @override
  String get bookClubs => 'Boekenclubs';

  @override
  String get bookClubsDesc => 'Samen lezen en bespreken';

  @override
  String get writingMarathon => 'Marathon schrijven';

  @override
  String get writingMarathonDesc => 'Evenementen in NaNoWriMo-stijl';

  @override
  String get wrappedLoading => 'Een samenvatting van jouw jaar...';

  @override
  String get wrappedNoData => 'Nog niet genoeg gegevens';

  @override
  String get wrappedNoDataDesc =>
      'Blijf lezen en schrijven om uw Codex Wrapped te ontgrendelen!';

  @override
  String get wrappedSwipe => 'Veeg';

  @override
  String wrappedYourYear(int year) {
    return '$year was jouw jaar!';
  }

  @override
  String get wrappedStoriesRead => 'verhalen gelezen';

  @override
  String get wrappedTopGenre => 'Topgenre';

  @override
  String get wrappedTopGenreDesc => 'Het genre dat je hart heeft gestolen';

  @override
  String get wrappedReadingTime => 'Totale leestijd';

  @override
  String get wrappedReadingTimeDesc =>
      'uren besteed aan het duiken in verhalen';

  @override
  String get wrappedWordsRead => 'Woordmarathon';

  @override
  String get wrappedWordsReadDesc => 'woorden gelezen';

  @override
  String get wrappedWriterSoul => 'De ziel van de schrijver';

  @override
  String get wrappedWriterSoulDesc => 'woorden geschreven';

  @override
  String wrappedPercentile(int percentile) {
    return 'Je staat in de top $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Onder Codex-lezers';

  @override
  String get wrappedLongestStreak => 'Langste reeks';

  @override
  String get wrappedLongestStreakDesc =>
      'opeenvolgende schrijfdagen — geweldig!';

  @override
  String get quizTitle => 'Welk personage ben jij?';

  @override
  String get quizDesc => 'Doe de persoonlijkheidsquiz!';

  @override
  String get quizYouAre => 'Jij bent...';

  @override
  String quizShareText(String name) {
    return 'Ik heb $name! Welk karakter ben jij? #Codex';
  }

  @override
  String get quizChatBtn => 'Chatten';

  @override
  String get quoteStudioTitle => 'Citaat kaart';

  @override
  String get quoteStudioShareBtn => 'Deel';

  @override
  String get quoteCardTitle => 'Citaat kaart';

  @override
  String get quoteShare => 'Deel';

  @override
  String get challengesTitle => 'Uitdagingen lezen';

  @override
  String get challengesEmpty => 'Er zijn nog geen doelen gesteld';

  @override
  String get challengesEmptyDesc =>
      'Stel leesdoelen om uw motivatie te vergroten!';

  @override
  String get challengesAddGoal => 'Doel toevoegen';

  @override
  String get challengesPickGoal => 'Kies een doel';

  @override
  String get challengesSetTarget => 'Stel uw doel in';

  @override
  String challengesGoalSet(int target) {
    return 'Doel gesteld: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Leesdoel';
  }

  @override
  String get challengeGenreExplorer => 'Genreverkenner';

  @override
  String get challengeNewAuthors => 'Ontdekking van nieuwe auteurs';

  @override
  String get challengeReadingMarathon => 'Leesmarathon';

  @override
  String get challengeChapterHunter => 'Hoofdstuk Jager';

  @override
  String get streakTitle => 'Schrijfstrook';

  @override
  String get streakDaysInRow => 'dagen op rij';

  @override
  String streakLongest(int days) {
    return 'Langste: $days dagen';
  }

  @override
  String get streakCalendar => 'Kalender schrijven';

  @override
  String get streakDailyGoal => 'Dagelijks doel';

  @override
  String get streakRecordStreak => 'Recordreeks';

  @override
  String get streakFreezing => 'De streep bevriest!';

  @override
  String get streakFreezingDesc =>
      'Je hebt vandaag niet geschreven. Red je streak voor 10 munten!';

  @override
  String get streakRescue => 'Redding';

  @override
  String get streakRescued => 'Streep gered! 🔥';

  @override
  String get streakNotEnoughCoins => 'Niet genoeg munten';

  @override
  String get streakLessLabel => 'Minder';

  @override
  String get streakMoreLabel => 'Meer';

  @override
  String get streakWords => 'Woorden';

  @override
  String get bookClubTitle => 'Boekenclubs';

  @override
  String get bookClubDiscover => 'Ontdek';

  @override
  String get bookClubMine => 'Mijn clubs';

  @override
  String get bookClubCreate => 'Club maken';

  @override
  String get bookClubJoin => 'Doe mee';

  @override
  String get bookClubJoined => 'Lid geworden van de club! 🎉';

  @override
  String get bookClubCreated => 'Club gemaakt! 🎉';

  @override
  String get bookClubNoClubs => 'Nog geen clubs. Maak de eerste!';

  @override
  String get bookClubNoJoined => 'Je bent nog niet lid van een club';

  @override
  String get bookClubName => 'Clubnaam';

  @override
  String get bookClubDescription => 'Beschrijving';

  @override
  String get bookClubStoryId => 'Verhaal-ID (optioneel)';

  @override
  String bookClubMembers(int count) {
    return '$count leden';
  }

  @override
  String get liveReadingTitle => 'Live lezen';

  @override
  String get liveLabel => 'LEEF';

  @override
  String get liveListeners => 'luisteraars';

  @override
  String get liveYouAreReading => 'Je bent aan het lezen';

  @override
  String get liveYouAreListening => 'Luisteren';

  @override
  String get liveReading => 'Je bent aan het lezen';

  @override
  String get liveListening => 'Luisteren';

  @override
  String get liveWriteMsg => 'Schrijf een bericht...';

  @override
  String get liveChatHint => 'Typ een bericht...';

  @override
  String get liveSessionEnded => 'Sessie beëindigd';

  @override
  String get betaReaderTitle => 'Selecteer Bètalezers';

  @override
  String get betaReaderInfo =>
      'Geselecteerde lezers kunnen het hoofdstuk lezen en erop reageren voordat het wordt gepubliceerd. U kunt maximaal 5 personen selecteren.';

  @override
  String betaReaderSend(int count) {
    return 'Verzenden ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Verzonden naar $count bètalezers! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Geen volgers gevonden';

  @override
  String get betaInviteTitle => '📝 Bèta-leesuitnodiging';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Je bent uitgenodigd om \"$storyTitle\" — $storyTitle te lezen voordat het wordt gepubliceerd!';
  }

  @override
  String get marathonTitle => 'Marathon schrijven';

  @override
  String get marathonStyle => 'NaNoWriMo-stijl';

  @override
  String get marathonActiveEvents => 'Actieve evenementen';

  @override
  String get marathonLeaderboard => '🏆 Leiderbord';

  @override
  String get marathonNoEvents => 'Er zijn momenteel geen actieve evenementen';

  @override
  String get marathonComingSoon => 'In november begint de grote marathon!';

  @override
  String get marathonJoin => 'Doe mee';

  @override
  String marathonTargetWords(int target) {
    return 'Doel: $target woorden';
  }

  @override
  String get marathonJoined => 'Je hebt meegedaan aan de marathon! ✍️';

  @override
  String get marathonWords => 'woorden';

  @override
  String marathonTarget(int count) {
    return 'Doel: $count woorden';
  }

  @override
  String marathonWordCount(int count) {
    return '$count woorden';
  }

  @override
  String get giftChapterTitle => '🎁 Aflevering cadeau!';

  @override
  String get giftChapterPrice => 'Voor 5 munten';

  @override
  String get giftSearchUser => 'Gebruiker zoeken...';

  @override
  String get giftSendBtn => 'Stuur 🎁';

  @override
  String get giftNotEnoughCoins => 'Niet genoeg munten';

  @override
  String get giftAlreadyOwned =>
      'Deze gebruiker is al eigenaar van dit hoofdstuk';

  @override
  String get giftNotifTitle => '🎁 Hoofdstukcadeau!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender heeft je het hoofdstuk \"$sender\" cadeau gedaan!';
  }

  @override
  String get audioComments => 'Audio-opmerkingen';

  @override
  String get audioCommentsRecord => 'Opnemen';

  @override
  String get audioCommentsStop => 'Stop';

  @override
  String get audioCommentsEmpty =>
      'Nog geen audiocommentaar. Wees de eerste! 🎙️';

  @override
  String get audioCommentAdded => 'Audiocommentaar toegevoegd!';

  @override
  String get spoilerLabel => '⚠️ Spoiler — Tik om te onthullen';

  @override
  String purchaseBuyAll(int price) {
    return 'Koop alles ($price munten)';
  }

  @override
  String get purchaseBuyAllDesc => 'Ontgrendel alle hoofdstukken in één keer';

  @override
  String get purchaseBuyAllTitle => 'Koop alle hoofdstukken';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Alle hoofdstukken ontgrendelen voor $price munten? (20% korting!)';
  }

  @override
  String get purchaseBuyBtn => 'KOOP';

  @override
  String get purchaseSuccess => 'Alle hoofdstukken ontgrendeld! 🎉';

  @override
  String get pdfExportTitle => 'Downloaden als PDF';

  @override
  String get pdfExportDesc => 'Lees het verhaal offline';

  @override
  String get pdfGenerating => 'PDF genereren...';

  @override
  String get pdfGenerateError => 'Kon geen PDF genereren';

  @override
  String get voiceMappingTitle => 'Spraakmapping';

  @override
  String get voiceMappingSave => 'Opslaan';

  @override
  String get voiceMappingInfo =>
      'Selecteer voor elk personage een andere stem. Tijdens het TTS-lezen worden dialogen voorgelezen met de in kaart gebrachte stem.';

  @override
  String get voiceMappingSaved => 'Spraaktoewijzingen opgeslagen! 🎙️';

  @override
  String get voiceMappingNarrator => 'Verteller';

  @override
  String get fanficLabel => 'Fanfictie';

  @override
  String get fanficOriginalStory => 'Origineel verhaal';

  @override
  String get fanficBadge => 'FAN-FICTIES';

  @override
  String get fanficCreateLabel => 'Is dit een fanfictie?';

  @override
  String get fanficSelectOriginal => 'Selecteer het originele verhaal';

  @override
  String get storyViews => 'Bekeken';

  @override
  String get storyLikes => 'Vind ik leuk';

  @override
  String get storyStatus => 'Status';

  @override
  String get storyCompleted => 'Voltooid';

  @override
  String get storyOngoing => 'Lopend';

  @override
  String get storyCopyright => 'Auteursrecht';

  @override
  String get storyAllRightsReserved => 'Alle rechten voorbehouden';

  @override
  String get storyTargetAudience => 'Doelgroep';

  @override
  String get storyGeneral => 'Algemeen';

  @override
  String storyChapter(int num) {
    return 'Hoofdstuk $num';
  }

  @override
  String get settingsLibrary => 'Bibliotheek';

  @override
  String get editorPicksManagement => 'Beheer van keuze van de redactie';

  @override
  String get editorPicksAddList => 'Lijst toevoegen';

  @override
  String get editorPicksCreateNew => 'Nieuw maken';

  @override
  String get editorPicksShowOnHome => 'Weergeven op Thuis';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Als deze functie is uitgeschakeld, verschijnen keuzes niet op de startpagina.';

  @override
  String get editorPicksNoneYet => 'Nog geen keuze van de redactie';

  @override
  String get editorPicksGetStarted =>
      'Ga aan de slag met \'Lijst toevoegen\' of \'Nieuwe maken\'';

  @override
  String get editorPicksUntitled => 'Zonder titel';

  @override
  String get editorPicksUnknown => 'Onbekend';

  @override
  String editorPicksStoryCount(int count) {
    return '$count verhalen';
  }

  @override
  String get editorPicksDeactivate => 'Deactiveren';

  @override
  String get editorPicksActivate => 'Activeer';

  @override
  String get editorPicksChangePriority => 'Wijzig prioriteit';

  @override
  String get editorPicksEdit => 'Bewerken';

  @override
  String get editorPicksDeleteLabel => 'Verwijderen';

  @override
  String get editorPicksPriorityHint => 'Prioriteit (hoger = bovenaan)';

  @override
  String get editorPicksCancel => 'ANNULEREN';

  @override
  String get editorPicksSave => 'OPSLAAN';

  @override
  String get editorPicksDeleteTitle => 'Keuze verwijderen';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" wordt verwijderd. Weet je het zeker?';
  }

  @override
  String get editorPicksDeleteButton => 'VERWIJDEREN';

  @override
  String get editorPicksImportPublicLists => 'Openbare lijsten importeren';

  @override
  String get editorPicksNoPublicLists => 'Geen openbare leeslijsten gevonden';

  @override
  String get editorPicksUnnamed => 'Naamloos';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator verhalen';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" toegevoegd aan de keuzes van de redactie!';
  }

  @override
  String get editorPicksDefaultCurator => 'Codex-editors';

  @override
  String get editorPicksNewPickTitle => 'Nieuwe keuze van de redactie';

  @override
  String get editorPicksTitleLabel => 'Titel';

  @override
  String get editorPicksTitleHint => 'Voor regenachtige dagen...';

  @override
  String get editorPicksCuratorLabel => 'Naam van de redacteur';

  @override
  String get editorPicksCoverUrlLabel => 'Omslag-URL (optioneel)';

  @override
  String get editorPicksTagsLabel => 'Tags (door komma\'s gescheiden)';

  @override
  String get editorPicksTagsHint => 'romantisch, avontuur';

  @override
  String get editorPicksCreateButton => 'CREËER';

  @override
  String get editorPicksCreatedSuccess => 'Nieuwe keuze gemaakt!';

  @override
  String get editorPicksEditTitle => 'Keuze bewerken';

  @override
  String get editorPicksCoverUrlShort => 'Omslag-URL';

  @override
  String get editorPicksTagsShortLabel => 'Tags (komma)';

  @override
  String get editorPicksUpdateButton => 'UPDATE';

  @override
  String get editorPicksSectionTitle => 'Keuzes van de redactie';

  @override
  String get storyDnaTitle => 'Jouw verhaal-DNA';

  @override
  String get storyDnaSubtitle => 'Jouw leesgedrag';

  @override
  String get writerStories => 'Verhalen';

  @override
  String get writerReads => 'Leest';

  @override
  String get writerFollowers => 'Volgers';

  @override
  String get searchInStories => 'Zoek in verhalen...';

  @override
  String get collaboratorsTab => 'Medewerkers';

  @override
  String get quickActions => 'Snelle acties';

  @override
  String get previewAction => 'Voorbeeld';

  @override
  String get finishAction => 'Afwerking';

  @override
  String get continueAction => 'Ga door';

  @override
  String get mapTab => 'Kaart';

  @override
  String get relationsTab => 'Relaties';

  @override
  String get detailedAnalysis => 'Gedetailleerde analyse';

  @override
  String get analyticsSubtitle =>
      'Ontdek de prestaties en het publiek van uw verhaal.';

  @override
  String get editMetadata => 'Metagegevens bewerken';

  @override
  String get markAsCompleted => 'Markeer als voltooid';

  @override
  String get markAsOngoing => 'Markeer als doorlopend';

  @override
  String get dangerZone => 'Gevarenzone';

  @override
  String get deleteStoryPermanently => 'Verhaal definitief verwijderen';

  @override
  String get globalRanking => 'WERELDWIJDE RANGSTELLING';

  @override
  String get newAudioChapterTitle => 'Nieuw audiohoofdstuk';

  @override
  String get untitledStory => 'Zonder titel';

  @override
  String get anAuthor => 'Een auteur';

  @override
  String get tapToContinue => 'Tik om door te gaan';

  @override
  String get deleteDraft => 'Concept verwijderen';

  @override
  String get deleteDraftConfirm =>
      'Weet u zeker dat u dit concept definitief wilt verwijderen?';

  @override
  String get deleteAction => 'Verwijderen';

  @override
  String get analysisTab => 'Analyse';

  @override
  String get notEnoughChaptersForAnalysis =>
      'Niet genoeg hoofdstukken voor analyse.';

  @override
  String get engagementScore => 'Betrokkenheidsscore';

  @override
  String get readingConsistency => 'Consistentie bij het lezen';

  @override
  String get chapterTransitionRate => 'Hoofdstukovergangspercentage (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Beheer abonnement';

  @override
  String get mySubscribers => 'Mijn abonnees';

  @override
  String get mySubscribersDesc => 'Bekijk uw abonnees';

  @override
  String get appearance => 'Uiterlijk';

  @override
  String get mySubscriptionsTitle => 'Mijn abonnementen';

  @override
  String get webVersionBeta => 'WEBVERSIE (BÈTA)';

  @override
  String get webServer => 'Webserver';

  @override
  String webServerRunning(String url) {
    return 'Actief: $url';
  }

  @override
  String get webServerDesc => 'Schrijf uw verhalen vanuit uw desktopbrowser';

  @override
  String get addressCopied => 'Adres gekopieerd naar klembord!';

  @override
  String get webVersionTitle => 'Codex-webversie';

  @override
  String get betaLabel => 'BÈTA';

  @override
  String get webVersionDesc =>
      'De Codex-webversie bevindt zich momenteel in de bètafase en wordt actief ontwikkeld. Deze functie is exclusief beschikbaar voor auteurs die de app gebruiken.';

  @override
  String get whyWebVersion => 'Waarom webversie?';

  @override
  String get webFeature1 =>
      'Schrijf comfortabel op een groot scherm: gebruik het brede scherm en het volledige toetsenbord van uw desktop om uw verhalen veel efficiënter te schrijven.';

  @override
  String get webFeature2 =>
      'Directe synchronisatie: alles wat u op uw telefoon of internet schrijft, verschijnt onmiddellijk op het andere platform.';

  @override
  String get webFeature3 =>
      'Professionele schrijfervaring: breng uw auteurservaring naar een hoger niveau met een bredere editor, een geavanceerde werkbalk en een op de desktop afgestemde interface.';

  @override
  String get connectionInfo => 'Verbindingsinformatie';

  @override
  String get connectionDesc =>
      'Open het bovenstaande adres in de browser van uw computer. Uw telefoon en computer moeten zich op hetzelfde Wi-Fi-netwerk bevinden.';

  @override
  String get betaWarning =>
      'Sommige functies kunnen tijdens de bèta beperkt zijn of er kunnen onverwachte fouten optreden. Het ondersteunt 13 verschillende talen, maar er kunnen vertalingen ontbreken. Uw feedback is zeer waardevol voor ons.';

  @override
  String get okButton => 'Oké';

  @override
  String get themeTitle => 'Thema';

  @override
  String get themeLight => 'Licht';

  @override
  String get themeDark => 'Donker';

  @override
  String get themeSystem => 'Systeem';

  @override
  String get chooseTheme => 'Kies thema';

  @override
  String get followDeviceSetting => 'Volg de apparaatinstelling';

  @override
  String get brightTheme => 'Helder thema';

  @override
  String get darkThemeDesc => 'Donker thema';

  @override
  String get wrappedTotalReadTime => 'Totale leestijd';

  @override
  String get wrappedReadHoursDesc => 'uren in verhalen gedoken';

  @override
  String get wrappedWordMarathon => 'Woordmarathon';

  @override
  String get wrappedAuthorSoul => 'Auteur Ziel';

  @override
  String get wrappedWordsWrittenDesc => 'woorden geschreven';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Top $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Onder Codex-lezers';

  @override
  String wrappedStreakDays(int days) {
    return '$days dagen';
  }

  @override
  String get wrappedStreakDesc => 'schreef achtereenvolgens - geweldig!';

  @override
  String get wrappedKeepExploring => 'Blijf ontdekken!';

  @override
  String get challengeYearlyBooksDesc =>
      'Hoeveel verhalen ga jij dit jaar lezen?';

  @override
  String get challengeMonthlyGenres => 'Genreverkenner';

  @override
  String get challengeMonthlyGenresDesc =>
      'Lees deze maand verhalen in verschillende genres';

  @override
  String get challengeNewAuthorsDesc => 'Ontdek dit jaar nieuwe auteurs';

  @override
  String get challengeReadingHours => 'Leesmarathon';

  @override
  String get challengeReadingHoursDesc => 'Hoeveel uur ga jij dit jaar lezen?';

  @override
  String get challengeChaptersRead => 'Hoofdstuk Jager';

  @override
  String get challengeChaptersReadDesc =>
      'Hoeveel hoofdstukken ga jij dit jaar afmaken?';

  @override
  String get challengeTypeTitle1 => 'Jaarlijks leesdoel';

  @override
  String get challengeTypeTitle2 => 'Genreverkenner';

  @override
  String get challengeTypeTitle3 => 'Ontdekking van nieuwe auteurs';

  @override
  String get challengeTypeTitle4 => 'Leesmarathon';

  @override
  String get challengeTypeTitle5 => 'Hoofdstuk Jager';

  @override
  String get challengeTypeDesc1 => 'verhalen lezen';

  @override
  String get challengeTypeDesc2 => 'ontdek verschillende genres';

  @override
  String get challengeTypeDesc3 => 'ontdek nieuwe auteurs';

  @override
  String get challengeTypeDesc4 => 'uren lezen';

  @override
  String get challengeTypeDesc5 => 'hoofdstukken afmaken';

  @override
  String get bookClubNotStarted => 'Nog niet begonnen';

  @override
  String get bookClubDefaultName => 'Boekenclub';

  @override
  String get bookClubWeek1 => 'Week 1';

  @override
  String get challengeDefault => 'uitdaging';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Typen...';

  @override
  String get startChatConversation =>
      'Verzend het eerste bericht om het gesprek te starten.';

  @override
  String get chatBubblePost => 'Post';

  @override
  String get chatBubblePostNotFound => 'Bericht niet gevonden';

  @override
  String get chatBubbleAnonymous => 'Anoniem';

  @override
  String get chatBubbleStory => 'Verhaal';

  @override
  String get chatBubbleRead => 'Lees';

  @override
  String get errorLoadingContent => 'Fout bij het laden van inhoud.';

  @override
  String get newLikeTitle => 'Nieuw Vind ik leuk!';

  @override
  String chapterWithNumber(int number) {
    return 'Hoofdstuk $number';
  }

  @override
  String get nextChapter => 'VOLGENDE HOOFDSTUK';

  @override
  String get prevChapter => 'VORIGE HOOFDSTUK';

  @override
  String get shareSelectedText => 'Deel geselecteerde tekst';

  @override
  String get selectTextFirst => 'Selecteer eerst tekst';

  @override
  String get shareAsDiscussionDescription => 'Deel als bericht in discussies';

  @override
  String get shareStoryToFriendDescription => 'Stuur het verhaal als bericht';

  @override
  String get selectTextToShare => 'Selecteer tekst om te delen';

  @override
  String get autoArrange => 'Automatisch rangschikken';

  @override
  String get factionPowerInfluence => 'Machts- en invloedswaarden';

  @override
  String get factionPower => 'Macht';

  @override
  String get factionInfluence => 'Invloed';

  @override
  String get factionLeader => 'Fractieleider';

  @override
  String get factionLeaderRole => 'Leider';

  @override
  String get factionNoLeaderSelected => 'Geen leider geselecteerd';

  @override
  String get factionNoLeader => 'Geen leider';

  @override
  String get factionNoMembers => 'Er zijn nog geen leden in deze fractie.';

  @override
  String factionPowerPercent(String value) {
    return 'Factiemacht: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Invloed: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Leider: $name';
  }

  @override
  String get factionPowerLabel => 'Macht';

  @override
  String get factionInfluenceLabel => 'Invloed';

  @override
  String get timelineDateLabel => 'Datum / tijd';

  @override
  String get mapLoadError => 'Kaart kon niet worden geladen (CORS / Netwerk)';

  @override
  String get mapCartographyPanel => 'CARTOGRAFIE PANEEL';

  @override
  String get mapAllLocations => 'Alle locaties';

  @override
  String get mapNoLocationsFound => 'Geen locaties gevonden.';

  @override
  String get mapPinLocationType => 'Locatietype';

  @override
  String get mapPinDefault => 'Standaard punt';

  @override
  String get mapPinCastle => 'Kasteel / Bolwerk';

  @override
  String get mapPinCity => 'Stad / nederzetting';

  @override
  String get mapPinForest => 'Bos / Regio';

  @override
  String get mapPinDungeon => 'Kerker / Kelder';

  @override
  String get mapPinTemple => 'Tempel / Heilig Gebied';

  @override
  String get relationTreeView => 'Stamboom';

  @override
  String get relationNetworkView => 'Relatie Netwerk';

  @override
  String generationLevel(int level) {
    return 'Generatie $level';
  }

  @override
  String get spouse => 'Echtgenoot';

  @override
  String get siblings => 'Broers en zussen';

  @override
  String get descendants => 'Afstammelingen';

  @override
  String get ancestors => 'Voorouders';

  @override
  String get familyTreeTab => 'Stamboom';

  @override
  String get moreFamilyTrees => 'Meer';

  @override
  String get createFamilyTree => 'Stamboom maken';

  @override
  String get familyTreeName => 'Familienaam';

  @override
  String get familyTreeNameHint => 'bijv. Familie Crawley';

  @override
  String get addFamilyMember => 'Lid toevoegen';

  @override
  String get editFamilyMember => 'Lid bewerken';

  @override
  String get memberName => 'Naam';

  @override
  String get memberNameHint => 'Voer de naam van de persoon in';

  @override
  String get relatedTo => 'Gerelateerd aan';

  @override
  String get relationLabelTitle => 'Relatie';

  @override
  String get relationLabelHint =>
      'bijv. Zoon, dochter, echtgenoot, kleinkind...';

  @override
  String get familyFounder => 'Familie oprichter';

  @override
  String get noFamilyTreesYet => 'Er zijn nog geen stambomen aangemaakt.';

  @override
  String get noMembersYet =>
      'Er zijn nog geen leden in deze stamboom.\nBegin met het toevoegen van de oprichter.';

  @override
  String get deleteFamilyTree => 'Stamboom verwijderen';

  @override
  String get deleteMember => 'Lid verwijderen';

  @override
  String get familyTreeDeleteConfirm =>
      'Weet u zeker dat u deze stamboom en al zijn leden wilt verwijderen?';

  @override
  String get memberDeleteConfirm =>
      'Weet je zeker dat je dit lid wilt verwijderen?';

  @override
  String get familyTreeCreated => 'Stamboom gemaakt.';

  @override
  String get selectNone => 'Geen (wortelvoorouder)';

  @override
  String get founderLabel => 'Oprichter';

  @override
  String get swipeUpDiscover => 'Veeg omhoog om te ontdekken';

  @override
  String get postSaved => 'Bericht opgeslagen!';

  @override
  String get postUnsaved => 'Bericht verwijderd uit opgeslagen.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Dagelijkse swipes naar links: $count';
  }

  @override
  String get matchEveryone => 'Iedereen';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Gedeeld belang: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Gedeelde fictie-smaak ✍️';

  @override
  String get authorCompatibility => 'Compatibiliteit met auteurs ✨';

  @override
  String get itsAMatch => 'HET IS EEN WEDSTRIJD! 🎉';

  @override
  String get icebreakerPrompt =>
      'IJsbreker: Vraag hen:\n\"Wat inspireert jou het meest tijdens het schrijven?\" ✍️';

  @override
  String get addBook => 'Boek toevoegen';

  @override
  String get matchProfilePreviewReason => 'Profielvoorbeeld ✨';

  @override
  String get profileDefaultName => 'Naam';

  @override
  String get genrePsychology => 'Psychologie';

  @override
  String get genrePersonalGrowth => 'Persoonlijke groei';

  @override
  String get focusModeTitle => 'Focusmodus (Pomodoro)';

  @override
  String get focusModeTooltip => 'Focusmodus (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Stel uw leestijd in en blijf gefocust. Je verdient 25 XP als de tijd om is!';

  @override
  String get focusModeComplete =>
      'Je hebt de Focusmodus met succes voltooid! Je hebt 25 XP verdiend.';

  @override
  String get focusModeCongrats => 'Gefeliciteerd!';

  @override
  String get focusModeClose => 'Sluiten';

  @override
  String get focusModePause => 'Pauze';

  @override
  String get focusModeResume => 'Hervatten';

  @override
  String get focusModeStop => 'Stop';

  @override
  String get focusModeTestLabel => '10 sec (testmodus)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Min';
  }

  @override
  String get messagesTab => 'Berichten';

  @override
  String get newDiscussion => 'NIEUWE DISCUSSIE';

  @override
  String get filters => 'FILTERS';

  @override
  String get allPosts => 'Alle berichten';

  @override
  String get popularTopics => 'Populaire onderwerpen';

  @override
  String get myPosts => 'Mijn berichten';

  @override
  String get communityFeed => 'Communityfeed';

  @override
  String get searchDiscussionsHint => 'Discussies zoeken...';

  @override
  String get popupAnnouncements => 'Pop-upaankondigingen';

  @override
  String get popupAnnouncementsDesc =>
      'Beheer aangepaste aankondigingspop-ups die aan gebruikers worden weergegeven bij het starten van apps en internet.';

  @override
  String get newPopupAnnouncement => 'Nieuwe pop-upaankondiging';

  @override
  String get editPopupAnnouncement => 'Aankondiging bewerken';

  @override
  String get popupTitle => 'Titel van aankondiging';

  @override
  String get popupMessage => 'Aankondiging bericht';

  @override
  String get popupImageUrl => 'URL van bannerafbeelding (optioneel)';

  @override
  String get popupButtonText => 'Knoptekst';

  @override
  String get popupActionUrl => 'Actielink (URL - optioneel)';

  @override
  String get popupActiveDays => 'Weergaveduur';

  @override
  String get popupPlatform => 'Doelplatform';

  @override
  String get popupAllPlatforms => 'Alle platforms';

  @override
  String get popupOnlyMobile => 'Alleen mobiel';

  @override
  String get popupOnlyWeb => 'Alleen Web';

  @override
  String get popupPublishNow => 'Publiceer nu';

  @override
  String get popupAutoTranslateAll => 'Vertalen naar alle talen';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Succesvol automatisch vertaald in 13 talen! Controleer de tabbladen om te beoordelen.';

  @override
  String get popupPreview => 'Voorbeeld';

  @override
  String get popupPreviewMode => 'Voorbeeldmodus (beheerderstest)';

  @override
  String get popupStatistics => 'Statistieken';

  @override
  String get popupViews => 'Bekeken';

  @override
  String get popupClicks => 'Klikken';

  @override
  String get popupCtr => 'Klikfrequentie (CTR)';

  @override
  String get popupRemainingDays => 'Resterende duur';

  @override
  String get popupUnlimited => 'Onbeperkt / Onbepaald';

  @override
  String get popupResetStats => 'Statistieken opnieuw instellen';

  @override
  String get popupDeleteConfirm =>
      'Weet u zeker dat u deze aankondiging wilt verwijderen?';

  @override
  String get popupResetStatsConfirm =>
      'Weet u zeker dat u de statistische tellers wilt resetten?';

  @override
  String get popupNoAnnouncements =>
      'Er zijn nog geen pop-upaankondigingen toegevoegd.';

  @override
  String get popupInspectNow => 'Inspecteer nu';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Gebruik de mobiele Codex-app om u op de auteur te abonneren en toegang te krijgen tot premiuminhoud.';

  @override
  String get subscriptionRequiredNotice =>
      'Abonnementsaanvraag is niet goedgekeurd of actief.';

  @override
  String get directMessages => 'Directe berichten';

  @override
  String get selectChatToStart =>
      'Selecteer een gesprek uit de lijst om te beginnen met chatten.';

  @override
  String get searchChats => 'Chats of gebruikers zoeken...';

  @override
  String get typeYourMessage => 'Typ een bericht...';

  @override
  String get onlineNow => 'Online';

  @override
  String get adminPortal => 'Codex-beheerportaal';

  @override
  String get adminPortalSubtitle =>
      'Compleet systeem-, inhoud- en gebruikersbeheercentrum';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Verhaal verwijderen';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Het verzendt emoji-bloemmeldingen volgens de apparaattaal van de gebruiker.';

  @override
  String get profilBasariylaTamamlandi => 'Profiel succesvol voltooid!';

  @override
  String get yetkisizErisim => '⛔ ONGEAUTORISEERDE TOEGANG';

  @override
  String get yeniHikayeBaslat => 'Begin nieuw verhaal';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Grote afbeelding die bovenaan je profiel verschijnt. Aanbevolen: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Melding verzonden om gebruiker te tellen!';

  @override
  String get buHikayeYetiskinIcerik =>
      'Dit verhaal bevat inhoud voor volwassenen.';

  @override
  String get gider => 'KOSTEN';

  @override
  String get dugumKaydedildi => 'Het knooppunt wordt opgeslagen.';

  @override
  String get str1Bolum => '1 aflevering';

  @override
  String get yeniBolumYaz => 'Schrijf een nieuw hoofdstuk';

  @override
  String get hikayeYayinlansinMi => 'Het verhaal publiceren?';

  @override
  String get kanalBulunamadi => 'Kanaal niet gevonden.';

  @override
  String get str7Gun1Hafta => '7 dagen (1 week)';

  @override
  String get hataNexterror => 'Fout: volgende.fout';

  @override
  String get paraKazanmaSatinAlma =>
      'Geld verdienen, inkoop en verantwoordelijkheden';

  @override
  String get istatistiklerSifirlandi => 'Statistieken zijn gereset.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Nog geen reacties.\\nWees de eerste die reageert!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Handsfree slim scrollen';

  @override
  String get bolumBasligiYazin => 'Schrijf een sectietitel...';

  @override
  String get hikayeyiSil1 => 'VERWIJDER VERHAAL';

  @override
  String get bosBolumEkle => 'Lege sectie toevoegen';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Je kunt geen cadeaus naar je eigen verhaal sturen!';

  @override
  String get ortalamaOkumaSuresi => 'GEMIDDELDE LEESTIJD';

  @override
  String get kapakFotografiGuncellendi => 'Omslagfoto bijgewerkt!';

  @override
  String get buHikayeIcinHediye =>
      'De functie voor het verzenden van geschenken is niet actief voor dit verhaal.';

  @override
  String get henuzTartismaBulunmuyor => 'Er zijn nog geen discussies.';

  @override
  String get girisYapmalisiniz => 'U moet inloggen.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'De tovenaar heeft je avontuur voorbereid!';

  @override
  String get magazaUrunIdSku => 'Winkelproduct-ID (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'STUUR MELDING NAAR ALLE GEBRUIKERS';

  @override
  String get bolumleriYonet => 'Beheer secties';

  @override
  String get girisYapmanizGerekiyor => 'U moet inloggen';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Terwijl u knooppunten toevoegt, wordt de wegenkaart automatisch gemaakt.';

  @override
  String get islemYapiliyor => 'Transactie in uitvoering...';

  @override
  String get ulkeDagilimi => '🌍 LANDENDISTRIBUTIE';

  @override
  String get tarihformatdatedata => 'DATUM: _formatDate(gegevens[';

  @override
  String get metinKopyalandi => 'Tekst gekopieerd';

  @override
  String get secenekI1Orn =>
      'Optie i + 1 (bijvoorbeeld: naar links verplaatsen)';

  @override
  String get profilFotografi => 'Profielfoto';

  @override
  String get sonGuncellenen => 'Laatst bijgewerkt';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'Het audiobestand is succesvol geüpload.';

  @override
  String get buyut => 'vergroten';

  @override
  String get hikayeBasariylaSilindi => 'Het verhaal is succesvol verwijderd.';

  @override
  String get henuzKullaniciDilVerisi =>
      'Er zijn nog geen gegevens over de gebruikerstaal.';

  @override
  String get codexYoneticiKonsolu => 'Codex-beheerdersconsole';

  @override
  String get str30Gun1Ay => '30 dagen (1 maand)';

  @override
  String get sesEsleme => 'Stemmatching';

  @override
  String get pleaseSelectAChannel => 'Selecteer een kanaalafbeelding';

  @override
  String get coinMiktari => 'MUNTBEDRAG';

  @override
  String get siralamayiGuncelle => 'Ranglijst bijwerken';

  @override
  String get str2026CodexTumHaklari =>
      '© 2026 Codex. Alle rechten voorbehouden.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Uw stem is succesvol geregistreerd! Het lot van het verhaal wordt bepaald.';

  @override
  String get gelir => 'INKOMEN';

  @override
  String get birMesajYazinGondermek =>
      'Typ een bericht... (Enter om te verzenden, Shift+Enter voor nieuwe regel)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Beheer uw accountbeveiliging en gebruikersvoorkeuren.';

  @override
  String get profilFotografiGuncellendi => 'Profielfoto bijgewerkt!';

  @override
  String get profiliGor => 'Zie Profiel';

  @override
  String get gelismisOzellikler => 'GEAVANCEERDE FUNCTIES';

  @override
  String get sekmeBulunamadi => 'Tabblad niet gevonden';

  @override
  String get appleGirisHatasiE => 'Apple-inlogfout: e';

  @override
  String get profiliGoruntule => 'Bekijk profiel';

  @override
  String get detayIcinTikla => 'Klik voor details';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Schakel AI-functies in/uit voor alle gebruikers.';

  @override
  String get str1BuradanBasla => '1. BEGIN HIER';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Weet u zeker dat u zich wilt afmelden bij uw account?';

  @override
  String get ornekAlintiEkle => '🎲 Voorbeeldofferte toevoegen';

  @override
  String get str3Gun => '3 dagen';

  @override
  String get hikayeDallanmaHaritasi => 'Vertakkingskaart voor verhalen';

  @override
  String get enCokOkunan10 => 'Top 10 meest gelezen verhalen';

  @override
  String get yazarVeyaKullaniciAra => 'Zoek naar auteur of gebruiker...';

  @override
  String get buyuMaceraOkulVe =>
      'Magie, avontuur, school en meeslepende universums';

  @override
  String get ornCodex32Buyuk => 'Bijv.: Codex 3.2 Grote update!';

  @override
  String get yeniBolumOlusturVe => 'Nieuwe partitie maken en koppelen';

  @override
  String get otomatikTaslakOlusturur => 'Creëert automatisch concepten';

  @override
  String get yorumunuzuYazin => 'Schrijf uw reactie...';

  @override
  String get lutfenBirHikayeSecin => 'Kies een verhaal.';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'Publiceer als betaald verhaal';

  @override
  String get degistir => 'Verandering';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Melding verzonden om gebruikers in talen te tellen [geselecteerde taal]!';

  @override
  String get oynatilacakDosyaBulunamadi =>
      'Geen bestanden gevonden om af te spelen';

  @override
  String get yoneticiPaneliniAc => 'Open het beheerdersdashboard';

  @override
  String get siralama => 'Regeling';

  @override
  String get henuzMesajinizYok => 'Je hebt nog geen berichten';

  @override
  String get str10801620Onerilir => '1080×1620 aanbevolen';

  @override
  String get okumaHizi => 'Leessnelheid';

  @override
  String get lutfenEnAzBir =>
      'Vul de titel en aankondigingstekst in minimaal één taal in.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Verwijzingslink (URL - gemeenschappelijk voor alle talen)';

  @override
  String get str14Gun2Hafta => '14 dagen (2 weken)';

  @override
  String get str10Bolum => '10 afleveringen';

  @override
  String get henuzCinsiyetVerisiBulunmuyor =>
      'Er zijn nog geen geslachtsgegevens.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Platformregels, gebruiksvoorwaarden en privacybeleid.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Ronde avatar die in je verhalen en reacties verschijnt.';

  @override
  String get sehirDagilimi => '🏙️ STADSDISTRIBUTIE';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Stuurt een melding naar alle gebruikers.';

  @override
  String get tumHayaletVerileriSiler =>
      'Verwijdert alle spookgegevens en synchroniseert de tellers met echte gegevens.';

  @override
  String get altin => 'Goud';

  @override
  String get enCokBegenilen => 'Meest geliefd';

  @override
  String get magazaUrunId => 'PRODUCT-ID OPSLAAN';

  @override
  String get enFazla2Secenek => 'Maximaal 2 opties';

  @override
  String get kisaBirAltNot => 'U kunt een korte voetnoot of context toevoegen.';

  @override
  String get kapakResmiSec => 'Selecteer Omslagafbeelding';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Aankondigingstekst die aan gebruikers moet worden getoond...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Weet u zeker dat u deze sectie wilt verwijderen? Deze actie kan niet ongedaan worden gemaakt.';

  @override
  String get nasilYapilir => 'Hoe?';

  @override
  String get dileOzelBildirim => 'TAALSPECIFIEKE OPMERKING';

  @override
  String get fotografYuklenemediE => 'Kan de foto niet laden: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Nieuwe sectie gemaakt en gekoppeld: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Er zijn nog geen berichten naar het kanaal verzonden.';

  @override
  String get ozelBirArkaPlan =>
      'Upload een aangepaste achtergrondfoto of pas kleurverlopen aan.';

  @override
  String get yeniDuyuru => 'NIEUWE AANKONDIGING';

  @override
  String get str90Gun3Ay => '90 dagen (3 maanden)';

  @override
  String get duyuruSilindi => 'De aankondiging is verwijderd.';

  @override
  String get hataSnapshoterror => 'Fout: snapshot.error';

  @override
  String get yorumGonderilemedi => 'Reactie kon niet worden verzonden.';

  @override
  String get duyuruyuSil => 'Aankondiging verwijderen';

  @override
  String get buHikayeyeIlkYorumu =>
      'Wees de eerste die op dit verhaal reageert!';

  @override
  String get ilkBolumuYaz => 'Schrijf het eerste hoofdstuk';

  @override
  String get gelismisDuzenleyici => 'Geavanceerde editor';

  @override
  String get bildirimIcerigi => 'Notificatie-inhoud';

  @override
  String get bolumBasligi => 'Sectietitel...';

  @override
  String get buHikayeninTelifHaklari =>
      'De auteursrechten van dit verhaal behoren mij toe.';

  @override
  String get coinMiktari1 => 'Aantal munten';

  @override
  String get sesEslemeleriKaydedildi => 'Stemwedstrijden opgenomen!';

  @override
  String get str3YazarNotuAciklama =>
      '3. Notitie/beschrijving van de auteur (optioneel)';

  @override
  String get kirpBaslangic => 'Trimbegin';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Verdien geld met uw werken, verhoog uw auteursstatus en neem deel aan evenementen.';

  @override
  String get enCokOkunan => 'Meest gelezen';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Meertalige pop-upaankondiging succesvol gepubliceerd!';

  @override
  String get sesliOkumaTts => 'Voorlezen (TTS)';

  @override
  String get fiyatCurrencysym => 'PRIJS (valutaSym)';

  @override
  String get onizleTest => 'Voorbeeld (test)';

  @override
  String get ceviriHatasiE => 'Vertaalfout: e';

  @override
  String get hataE => 'Fout: e';

  @override
  String get sesDosyasiSecilirkenHata =>
      'Fout bij selecteren van audiobestand: e';

  @override
  String get konumAlinamadiE => 'Kan locatie niet ophalen: e';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'Bij reparaties worden sequentiegegevens opgeslagen.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Succesvol afgeleverd bij alle gebruikers.';

  @override
  String get anaSayfayaDon => 'Keer terug naar de startpagina';

  @override
  String get yeniSohbetBaslat => 'Nieuwe chat starten';

  @override
  String get satis => 'VERKOOP';

  @override
  String get vazgec => 'Annuleer';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Schrijf een pittige zin of citaat dat de aandacht van de lezer trekt.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Upgrade voor een advertentievrije ervaring, exclusieve afleveringen en meer.';

  @override
  String get koleksiyonAdi => 'Naam collectie...';

  @override
  String get yeniYorum => 'Nieuwe reactie';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Jouw verhaal wordt zichtbaar voor lezers. Wil je doorgaan?';

  @override
  String get kucult => 'verminderen';

  @override
  String get sistemOnarildiResult => '✅ Systeem gerepareerd: resultaat[';

  @override
  String get topluSistemMesaji => 'Bulksysteembericht';

  @override
  String get str365Gun1Yil => '365 dagen (1 jaar)';

  @override
  String get burasiHenuzBaglanmadi => 'Deze plaats is nog niet verbonden!';

  @override
  String get dileOzelTopluBildirim => 'Taalspecifieke bulkmelding';

  @override
  String get mesajIcerigi => 'Berichtinhoud';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Afleveringen die je kunt beluisteren van meesterstemacteurs';

  @override
  String get ayarlarYakindaEklenecek =>
      'Instellingen worden binnenkort toegevoegd';

  @override
  String get simdiYukselt => 'UPGRADE NU';

  @override
  String get yorumBegenisi => 'Reageer op Vind-ik-leuks';

  @override
  String get oynatmaHatasiE => 'Afspeelfout: e';

  @override
  String get gorselAfisUrlIstege =>
      'Afbeelding/banner-URL (optioneel - algemeen)';

  @override
  String get hemenBaslayalim => 'Laten we nu beginnen!';

  @override
  String get gecersizGorselUrl => '⚠️ Ongeldige afbeeldings-URL';

  @override
  String get ileri => 'Vooruit';

  @override
  String get gumus => 'Zilver';

  @override
  String get yazarlar => 'Auteurs';

  @override
  String get siteyeDon => 'Keer terug naar de site';

  @override
  String get destekYaniti => 'Ondersteuning reactie';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'Deel citaten in de ontdekkingsfeed';

  @override
  String get str1HikayeBaglantisiIstege => '1. Verhaallink (optioneel)';

  @override
  String get usernameStreakGunSeri =>
      '@gebruikersnaam • 🔥 streak-dagserie • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Automatisch maandelijks verlengd';

  @override
  String get ornIncele => 'Bijvoorbeeld: recensie';

  @override
  String get yetiskinIcerik18 => 'Inhoud voor volwassenen (18+)';

  @override
  String get yorumunuzGonderildi => 'Je reactie is verzonden!';

  @override
  String get baskaBirHikayedenIlham => 'Geïnspireerd door een ander verhaal';

  @override
  String get baslikVeIcerikBos => 'Titel en inhoud mogen niet leeg zijn!';

  @override
  String get lutfenOnceBirDilde =>
      'Schrijf de titel en het bericht eerst in één taal en vertaal ze vervolgens automatisch.';

  @override
  String get herkeseGonder => 'STUUR NAAR IEDEREEN';

  @override
  String get kapakFotografi => 'Omslagfoto';

  @override
  String get cikar => 'BELANG';

  @override
  String get henuzYasVerisiBulunmuyor => 'Er zijn nog geen leeftijdsgegevens.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Titel (kLanguageNames[selectedLangTab] ??selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => 'Voer een offerte of teasertekst in.';

  @override
  String get mesajiniz => 'Jouw bericht...';

  @override
  String get hataOlustuE => 'Er is een fout opgetreden: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Er worden meldingen verzonden...';

  @override
  String get yalnizcaCodex => 'Alleen codex';

  @override
  String get toplulugunEnCokOkudugu =>
      'De verhalen die de gemeenschap het meest leest en waarover de gemeenschap praat';

  @override
  String get ortakliktanCikar => 'Verlaat partnerschap';

  @override
  String get bolumKaydedildi => 'Aflevering opgenomen';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Toegang tot systeembeheer, moderatie, financiën en showcasetools.';

  @override
  String get alintilandi => 'Geciteerd';

  @override
  String get dahaFazlaGor => 'Zie meer';

  @override
  String get sihirbazlaBaslaGiris2 => 'Begin met wizard (intro + 2 eindes)';

  @override
  String get str1Gun => '1 dag';

  @override
  String get gorselGonder => 'Afbeelding verzenden';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'ER ZIJN GEEN ABONNEMENTSAANVRAGEN IN AFWACHTING.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Audioverhalen en verhalen';

  @override
  String get bolumSilindi => 'Sectie verwijderd';

  @override
  String get ornHarikaHaber => 'Bijvoorbeeld: Geweldig nieuws! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Detailleer uw verhaal en deel het met de wereld';

  @override
  String get hikayeleriniKesfetYazVe => 'Ontdek, schrijf en deel uw verhalen.';

  @override
  String get hikayeyiGoruntule => 'Bekijk verhaal';

  @override
  String get bildirimBasligi => 'Titel van melding';

  @override
  String get ornYeniBolumYayinlandi =>
      'Bijv.: De nieuwe aflevering is uitgebracht, lees hem nu! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Nieuwe stralende schrijvers van de gemeenschap';

  @override
  String get silinecek => 'Wordt verwijderd';

  @override
  String get buPaneleErismekIcin =>
      'Om toegang te krijgen tot dit paneel moet u inloggen.';

  @override
  String get str2AlintiTeaserMetni => '2. Citaat en teasertekst';

  @override
  String get henuzAktifOkurVerisi => 'Er zijn nog geen actieve lezergegevens.';

  @override
  String get tirnakIcineAl => '❝ Plaats het tussen aanhalingstekens';

  @override
  String get ornBolum4 => 'Bijv.: Hoofdstuk 4';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ Meertalige aankondiging bijgewerkt!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ Tel gebruiker bijgewerkt, gerepareerd ontbrekend profiel!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Verborgen parels met hoge scores die wachten om ontdekt te worden';

  @override
  String get fiyat => 'PRIJS (\\)';

  @override
  String get kirpBitisSil => 'Trimeinde (verwijderen)';

  @override
  String get kapsamliSistemOnarimi => 'Uitgebreide systeemreparatie';

  @override
  String get romanVeyaOykuKurgusu => 'Maak een roman of kort verhaal';

  @override
  String get str4GorselDegradeTasarimi => '4. Visueel en verloopontwerp';

  @override
  String get henuzBolumEklenmemis =>
      'Er zijn nog geen hoofdstukken toegevoegd.';

  @override
  String get lutfenBirAlintiVeya1 =>
      'Schrijf een citaat of een korte samenvatting.';

  @override
  String get teaserPaylas => 'Deel teaser';

  @override
  String get monetizationAndResponsibilities =>
      'Geld verdienen, inkoop en verantwoordelijkheden';

  @override
  String get voiceMappingsSaved => 'Stemwedstrijden opgenomen!';

  @override
  String get storyLinkOptional => '1. Verhaallink (optioneel)';

  @override
  String get quoteTeaserTextTitle => '2. Citaat en teasertekst';

  @override
  String get writeCatchySentenceOrQuote =>
      'Schrijf een pittige zin of citaat dat de aandacht van de lezer trekt.';

  @override
  String get authorNoteOptional =>
      '3. Notitie/beschrijving van de auteur (optioneel)';

  @override
  String get addShortNoteOrContext =>
      'U kunt een korte voetnoot of context toevoegen.';

  @override
  String get imageAndGradientDesign => '4. Visueel en verloopontwerp';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Upload een aangepaste achtergrondfoto of pas kleurverlopen aan.';

  @override
  String get copyrightBelongsToMe =>
      'De auteursrechten van dit verhaal behoren mij toe.';

  @override
  String get matureContent18 => 'Inhoud voor volwassenen (18+)';

  @override
  String get storyContainsMatureContent =>
      'Dit verhaal bevat inhoud voor volwassenen.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Exclusieve series die je alleen op Codex kunt lezen';

  @override
  String get mostReadAndDiscussedStories =>
      'De verhalen die de gemeenschap het meest leest en waarover de gemeenschap praat';

  @override
  String get top10ReadStories => 'Top 10 meest gelezen verhalen';

  @override
  String get audioStoriesAndNarrations => '🎙️ Audioverhalen en verhalen';

  @override
  String get episodesNarratedByMasters =>
      'Afleveringen die je kunt beluisteren van meesterstemacteurs';

  @override
  String get magicAdventureSchoolUniverses =>
      'Magie, avontuur, school en meeslepende universums';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Nieuwe stralende schrijvers van de gemeenschap';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Verborgen parels met hoge scores die wachten om ontdekt te worden';

  @override
  String get manageAccountSecurityPreferences =>
      'Beheer uw accountbeveiliging en gebruikersvoorkeuren.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Verdien geld met uw werken, verhoog uw auteursstatus en neem deel aan evenementen.';

  @override
  String get platformRulesTermsPrivacy =>
      'Platformregels, gebruiksvoorwaarden en privacybeleid.';

  @override
  String get accessAdminToolsAndFinance =>
      'Toegang tot systeembeheer, moderatie, financiën en showcasetools.';

  @override
  String get startNewStory => 'Begin nieuw verhaal';

  @override
  String get createNovelOrStoryPlot => 'Maak een roman of kort verhaal';

  @override
  String get shareQuoteInExploreFeed => 'Deel citaten in de ontdekkingsfeed';

  @override
  String get supportReply => 'Ondersteuning reactie';

  @override
  String get invalidImageUrlWarning => '⚠️ Ongeldige afbeeldings-URL';

  @override
  String get incomeHeader => 'INKOMEN';

  @override
  String get expenseHeader => 'GAAT';

  @override
  String get salesHeader => 'VERKOOP';

  @override
  String get bulkSystemMessage => 'Bulksysteembericht';

  @override
  String get sendsNotificationToAllUsers =>
      'Stuurt een melding naar alle gebruikers.';

  @override
  String get languageSpecificBulkNotification => 'Taalspecifieke bulkmelding';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Het verzendt emoji-bloemmeldingen volgens de apparaattaal van de gebruiker.';

  @override
  String get updateRankings => 'Ranglijst bijwerken';

  @override
  String get repairsRecordOrderData =>
      'Bij reparaties worden sequentiegegevens opgeslagen.';

  @override
  String get comprehensiveSystemRepair => 'Uitgebreide systeemreparatie';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Verwijdert alle spookgegevens en synchroniseert de tellers met echte gegevens.';

  @override
  String get coverPhotoLabel => 'Omslagfoto';

  @override
  String get coverPhotoDesc =>
      'Grote afbeelding die bovenaan je profiel verschijnt. Aanbevolen: 1500x500px';

  @override
  String get profilePhotoLabel => 'Profielfoto';

  @override
  String get profilePhotoDesc =>
      'Ronde avatar die in je verhalen en reacties verschijnt.';

  @override
  String get silverTier => 'zilver';

  @override
  String get goldTier => 'goud';

  @override
  String get payAction => 'BETALEN';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Deze actie kan niet ongedaan worden gemaakt. Je verhaal, de hoofdstukken en personages worden volledig verwijderd.';

  @override
  String get sendAction => 'VERZENDEN';

  @override
  String get quotedLabel => 'Geciteerd';

  @override
  String get likesLabel => 'zoals';

  @override
  String get commentLikesLabel => 'Reageer op Vind-ik-leuks';

  @override
  String get newReplyLabel => 'Nieuw antwoord';

  @override
  String get chaptersHeader => 'SECTIES';

  @override
  String get appearanceHeader => 'BEKIJK';

  @override
  String get libraryNav => 'bibliotheek';

  @override
  String get evetOkumaEkraninda => 'Ja! Op het leesscherm';

  @override
  String get epikDunyalar => 'Epische werelden';

  @override
  String get kaldiginYerdenDevamEt => 'Ga verder waar u was gebleven';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Tijd was een illusie; We waren twee zielen die verdwaald waren in die illusie.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Als u de prijsinstellingen wilt bewerken, moet u eerst een betaald origineel werk via het auteurportaal hebben gepubliceerd.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Mogelijk moet u het downloaden van of gewoon MainScreen';

  @override
  String get sifremiUnuttum => 'Wachtwoord vergeten?';

  @override
  String get kalbimeDanisirim => 'Ik raadpleeg mijn hart';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World is een speciale sectie waarmee je het universum van een verhaal in detail kunt beschrijven. Het heeft drie tabbladen:\\n\\n• Karakters: profielen, kenmerken en relaties van de personages in het verhaal.\\n• Wereld en woordenboek: termen, plaatsen en concepten die specifiek zijn voor het verhaal.\\n• Tijdlijn: chronologische volgorde van gebeurtenissen in het verhaal.\\n\\nOp de verhaaldetailpagina.';

  @override
  String get tartismaCodex => 'Discussie - Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Hoofdstuk';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Auteurschapsbadgefout: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'PRESTATIEMETRIEKEN';

  @override
  String get hikayeDiliniSecin => 'Kies verhaaltaal';

  @override
  String get maceraVeKesif => 'Avontuur en verkenning';

  @override
  String get baglanmadi => 'Niet verbonden!';

  @override
  String get islemIptalEdildi => 'De transactie is geannuleerd.';

  @override
  String get googlePlayStoreGuvenli => 'Google Play Store Veilige betaling';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Geregistreerde gebruiker';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'De eindtijd moet vóór de start liggen!';

  @override
  String get kuslar => 'vogels';

  @override
  String get ispanya => 'Spanje';

  @override
  String get ctrOrani => 'CTR-percentage';

  @override
  String get premium => 'Premie\\';

  @override
  String get hizliGecildi => 'HET WAS SNEL';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Ontgrendel met $coinCost munten';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Toegevoegd: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Fout in afhandeling van achtergrondbericht: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'Korting bij bulkaankoop (gehele boek)';

  @override
  String get aytugCan => 'Aytug Kan';

  @override
  String get empatiVeSefkat => 'Empathie en compassie';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Er is onvoldoende saldo of er heeft zich een fout voorgedaan.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Maak deze sectie alleen voor uw abonnees.';

  @override
  String get codexCoinPackage => 'Codex-muntenpakket';

  @override
  String get muzikZatenCaliyor => 'De muziek speelt al.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper-foutopsporing: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Verkooprapporten';

  @override
  String get subscriptionpricecoins => 'abonnementPrijsCoins';

  @override
  String get goToProfileSettings =>
      'Ga naar Profiel > Instellingen > Taal om te schakelen tussen Turks, Engels en andere ondersteunde talen.';

  @override
  String get hakkimizda => 'Over ons';

  @override
  String get kategori => 'Categorie';

  @override
  String get guvendigimInsanlaraSorarim =>
      'Ik vraag het aan mensen die ik vertrouw';

  @override
  String get kalpCarpintisi => 'Hartkloppingen';

  @override
  String get sistemTemaAyarlari => 'Systeem- en thema-instellingen';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Snelheid';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Munten';
  }

  @override
  String get butonuylaErisebilirsiniz =>
      'Je kunt er toegang toe krijgen met de knop.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Als u de e-mail niet in uw inbox ziet, controleer dan uw map **Spam**.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDagen geleden';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Welk wapen zou jij kiezen in de strijd?';

  @override
  String get insanSesiniOnPlana => 'Brengt de menselijke stem naar voren';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'Om je eerste verhaal te maken';

  @override
  String get aylikAbonelik => 'maandelijks abonnement';

  @override
  String get gonderiniYenidenPaylasti => '] heeft je bericht opnieuw gedeeld.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Populaire streamfout: $e';
  }

  @override
  String get istatistiklerPerformans => 'Statistieken en prestaties';

  @override
  String get butonunuKullanin => 'Gebruik de knop.';

  @override
  String get morRuya => 'Paarse droom';

  @override
  String get ruyalarindaNeGorursun => 'Wat zie je in je dromen?';

  @override
  String get liderBenYonetirim => 'Leider – Ik leid';

  @override
  String get studyoYankisi => 'Studio Echo';

  @override
  String get yazarinMelekYatirimcisiOl =>
      'Word de engelinvesteerder van de auteur';

  @override
  String get str45CodexCoinsCredited =>
      'Elke maand worden er automatisch 45 Codex Coins op uw account bijgeschreven.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Je hebt toegang tot je meldingen via het belpictogram in de bovenste balk. Je ontvangt meldingen van evenementen zoals nieuwe volgers, likes van afleveringen, reacties en wedstrijden.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Begin met het schrijven van uw hoofdstukken door een van de formaten te kiezen. U kunt uw tekst opmaken met de geavanceerde RTF-editor.';

  @override
  String get baskalariniKorumayaCalisirim => 'Ik probeer anderen te beschermen';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Je hebt dit deel van het verhaal nog niet geschreven...';

  @override
  String get digerBelirtilmemis => 'Anders / niet gespecificeerd';

  @override
  String get hikayeTamamlandiMi => 'Is het verhaal compleet?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Fout bij ophalen van profiel: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'U kunt uw account permanent verwijderen via Profiel > Instellingen > Accountbeheer. Wachtwoordverificatie is vereist voor verwijdering. Deze actie is onomkeerbaar en al uw verhalen, opmerkingen en gegevens worden permanent verwijderd.';

  @override
  String get abonelikBasarili => 'Abonnement succesvol!';

  @override
  String get esi => 'vrouw';

  @override
  String get sirlar => 'geheimen';

  @override
  String get enKaliteliGorunumIcin =>
      'Voor de beste weergavekwaliteit raden we aan een afbeelding te kiezen met een verhouding van 1:1 (vierkant) en een formaat van minimaal 1080x1080px.';

  @override
  String get rusca => '🇷🇺 Russisch (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb =>
      'Korte beschrijving (Synopsis / Blurb)';

  @override
  String get kalkisaSonOnSaniye =>
      'Tien seconden tot het opstijgen. Ik keek niet achterom totdat de wereld een klein blauw stipje eronder werd. Wij waren de laatste mensen die nog leefden.';

  @override
  String get ogle => 'middag';

  @override
  String get eserUcretlendirmesi => 'Werkprijzen';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.resterendeDagen dagen';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'NIET VERBONDEN MET NERGENS (Tik om te selecteren)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Engelinvesteerders van het verhaal (Boss Wall)';

  @override
  String get yonetimPaneli => 'Beheerpaneel';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'De verificatie-e-mail is opnieuw verzonden. Controleer uw inbox.';

  @override
  String get yeniProfilCercevenAktif => 'Je nieuwe profielframe is actief!';

  @override
  String get karanlikOrmanaDogruKossun =>
      'Laat hem naar het donkere bos rennen';

  @override
  String get yasSiniri => 'Leeftijdsgrens';

  @override
  String get kategori1 => 'CATEGORIE *';

  @override
  String get seftali => '🍑 Perzik';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'succesvol';

  @override
  String get ispanyolcaEs => 'Spaans (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Alle advertenties worden verwijderd, ononderbroken leeservaring.';

  @override
  String get ortalamaOkunmaHikaye => 'GEMIDDELDE LEZINGEN/VERHALEN';

  @override
  String get derinSulardaGecenBir =>
      'Een strijd om te overleven in diepe wateren.';

  @override
  String get cevrimici => ') • Online';

  @override
  String get gecmistenSil => 'Verwijderen uit geschiedenis';

  @override
  String get sosyalMedyaBaglantilar => 'Sociale media en koppelingen';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle is live! Begin nu met lezen.';
  }

  @override
  String get userProfileSynced => '👤 Gebruikersprofiel gesynchroniseerd';

  @override
  String get kapakResmi => 'OMSLAGAFBEELDING';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Profiel - Codex';
  }

  @override
  String get yazili => 'geschreven';

  @override
  String get tartismaKonusu => 'Onderwerp van discussie';

  @override
  String get googlePlayUzerinden => 'via Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Luister vanaf $widget.storyTitle - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Bulkkorting';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'paragrafen.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Titel van het verhaal';

  @override
  String get hizSpeed => 'Snelheid';

  @override
  String get yeniMesajYaz => 'Schrijf een nieuw bericht';

  @override
  String get yildizTozuGunlukleri => 'Sterrenstofkronieken';

  @override
  String get affederimHerkesHataYapar => 'Het spijt me, iedereen maakt fouten';

  @override
  String get topluBildirimGonder => 'VERZENDEN MASSA-MELDING';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profiel_foto_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Mysterieus eiland: eerste stap';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Toestemming voor melding verleend!';

  @override
  String get magarayaSaklan => 'verstop je in de grot';

  @override
  String get arabic1 => 'Arabisch';

  @override
  String get kitapOkurArastirmaYaparim => 'Ik lees boeken en doe onderzoek.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Munten / Hoofdstuk';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(weergaven) Weergaven';
  }

  @override
  String get earnedcoins => 'verdiende munten';

  @override
  String get birHikayeninDetaySayfasinda =>
      'Op de detailpagina van een verhaal';

  @override
  String get arkadaslarimlaVakitGeciririm =>
      'Ik breng tijd door met mijn vrienden';

  @override
  String get geriBildirimlerIletisim => 'Feedback & Contact';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Maandelijkse abonnementskosten (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Fout bij verwijderen bulkmelding (sommige zijn mogelijk al verwijderd): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'U kunt een nieuw verhaal maken door op de knop te klikken. Voeg titel, omslagafbeelding, categorie, tags en karakterinformatie toe aan uw verhaal. Dan';

  @override
  String get satinAlmalarGeriYukleniyor => 'Aankopen herstellen...';

  @override
  String get bolumlerHalinde => 'in secties';

  @override
  String get okumaEkranininAltKismindaki =>
      'Je kunt reageren op de aflevering door op het commentaarpictogram onder aan het leesscherm te klikken. U kunt ook een alinea in de tekst selecteren en rechtstreeks in die sectie commentaar achterlaten.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Fout bij synchroniseren gebruikersprofiel: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Fout bij stille synchronisatiestatistieken: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Wekelijks klassement';

  @override
  String get toplamBegeni => 'Totaal aantal likes';

  @override
  String get okuyucuSeviyeGruplariRpg => 'LEZERNIVEAUGROEPEN (RPG)';

  @override
  String get ingilizceEn => 'Engels (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'Met een uitvinding die de wereld heeft veranderd';

  @override
  String get mutluDonus => 'Gelukkige terugkeer';

  @override
  String get terkSayisi => 'Aantal uitvallers';

  @override
  String get karanlikSular => 'Donkere wateren';

  @override
  String get studyoMikseri => 'Studiomixer';

  @override
  String get golgeSehir => 'Schaduw stad';

  @override
  String get hikayeBasariylaYayinlandi => 'Verhaal succesvol gepubliceerd!';

  @override
  String get zirveOdakClimax => 'TOPFOCUS (CLIMAX)';

  @override
  String get okumayaHazirMisin => 'Ben je klaar om te lezen?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Voeg co-auteurs toe met wie u uw verhaal kunt schrijven of redigeren.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Het wijzigen van de gebruikersnaam is beperkt. Na $days kunt u een nieuwe naam kiezen.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'Ik werd ]! Welk karakter ben jij? #Codex';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Toen ik aan de laatste rand van het universum stond, was er niets meer om op terug te kijken.';

  @override
  String get kitaplar => 'BOEKEN';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Gebruikersprofiel in cache: $cachedUser.gebruikersnaam';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin is een virtuele in-app-valuta. Je kunt op de volgende manieren verdienen:\\n\\n• Dagelijks inloggen\\n• Verhalen lezen\\n• Reageren\\n• Prestatiebadges verdienen\\n• Hoog scoren op het klassement\\n\\nOok Coin Store\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'U kunt een muntfooi naar de auteur sturen door op het pictogram te klikken. Het is een geweldige manier om de auteur te steunen.';

  @override
  String get tumVerileriToplarim => 'Ik verzamel alle gegevens';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match is een sociale functie waarmee je kunt matchen met andere lezers met een vergelijkbare leessmaak. Je kunt andere gebruikers leuk vinden of doorgeven met de Tinder-achtige veeginterface. Als er sprake is van een wederzijdse like, worden jullie gematcht en kun je direct een chat starten. U kunt uw favoriete genre- en taalcriteria opgeven met filterinstellingen.';

  @override
  String get populer => 'POPULAIR';

  @override
  String get dunya => 'wereld';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'U heeft nog geen lezersbeslissing toegevoegd.\\nU kunt maximaal op 2 verschillende manieren toevoegen.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Kan AudioPlayer niet maken: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Het abonnement wordt beheerd via Google Play. Het wordt automatisch verlengd, tenzij het ten minste 24 uur vóór de vervaldatum wordt geannuleerd.';

  @override
  String get buyu => 'magie';

  @override
  String get yuksekOnemliBildirimler => 'Hoge belangrijke meldingen';

  @override
  String get isimsiz => 'Zonder titel';

  @override
  String get belcika => 'België';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Prijzen zijn succesvol bijgewerkt! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Er is een beste manier om een e-mail te versturen. Voer de post-invoer (en spam-order) uit en klik op de link.';

  @override
  String get degradeRengiSecin => 'Kies Verloopkleur';

  @override
  String get yazardanOzel => '📖 Speciaal van de auteur';

  @override
  String get ozelLinkUrlHttps => 'Aangepaste link-URL (https://...)';

  @override
  String get etiketler => 'TAGS';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Systeem gerepareerd: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Ik zal onmiddellijk actie ondernemen';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Fout bij zoeken naar verhaal: $e';
  }

  @override
  String get bildirim => 'kennisgeving';

  @override
  String get hayattaEnOnemliDegerin =>
      'Wat is jouw belangrijkste waarde in het leven?';

  @override
  String get buBolumSadeceYazarin =>
      'Deze sectie is exclusief voor abonnees van de auteur. Om het te kunnen lezen, moet u zich abonneren op de auteur.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] heeft gereageerd op de opmerking: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      '-pictogram in het leesscherm om een muntfooi naar de auteur te sturen. Het\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'De e-mail is nog niet geverifieerd. Klik op de link in uw inbox.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Lijst en beheer gebruikers die u hebt geblokkeerd.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Ik kon mijn ogen niet van hem afhouden. We zaten met zijn tweetjes in de regen en het was alsof de tijd had stilgestaan.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio is een professionele tool waarmee u uw verhaal met audio kunt opnemen. Je kunt audio opnemen, pauzeren, markeringen toevoegen, de snelheid aanpassen en je opname bewerken. Opgenomen geluiden kunnen als gesproken commentaar aan delen van uw verhaal worden toegevoegd.';

  @override
  String get sifirlamaMailiGonderilemedi => 'Kan geen reset-e-mail verzenden:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Fout: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'Klaar!';

  @override
  String get instagramKullaniciAdi => 'Instagram-gebruikersnaam';

  @override
  String get reenviarEmailDeVerificaco => 'Controleer ook de e-mail opnieuw';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Bericht ontvangen op de achtergrond: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Fout bij het maken van een chat: geen gebruikersgegevens gevonden';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- geboortedatum=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Just Audio-plug-in niet gevonden: $e';
  }

  @override
  String get profildekiKanalAdi => 'Kanaalnaam in profiel';

  @override
  String get yonet => 'Beheer';

  @override
  String get yazarAdiVeyaKullanici =>
      'Voer de naam van de auteur of gebruikersnaam in';

  @override
  String get hikayeAyarlariMetaVerileri => 'Verhaalinstellingen en metadata';

  @override
  String get toplulukGundemi => 'Gemeenschapsagenda';

  @override
  String get userProfileSynced1 => '✅ Gebruikersprofiel gesynchroniseerd';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Argumentzoekfout: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Als je verhaal compleet is, schakel je deze optie in.';

  @override
  String countKullanici(int count, String pct) {
    return '$count gebruikers (%$count)';
  }

  @override
  String get caylak => 'nieuwkomer';

  @override
  String get baslangicSecildiIlerletip => 'Begin geselecteerd. voorschot';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Zodra u bevestigt, wordt het opgegeven bedrag van uw portemonnee afgetrokken. Jouw steun bereikt rechtstreeks de auteur!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Muziekservice niet beschikbaar - overgeslagen.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Invoerbestand niet gevonden: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Je hebt al een kanaal. Je kunt slechts één kanaal maken.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ MEEST ACTIEVE GEBRUIKERS & LEESTIJD';

  @override
  String get toplamBolum => 'TOTAAL SECTIE';

  @override
  String get emailAdresineBirDogrulama =>
      'We hebben een verificatielink naar e-mail gestuurd. Controleer uw inbox (en spam) en klik op de link.';

  @override
  String get isiHaritasi => 'Warmtekaart';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'Bij interactieve verhalen bepalen lezers met de keuzes die ze maken het verloop van het verhaal.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Auteurs kunnen een deel van de muntinkomsten uit hun vergrendelde secties omzetten in echt geld. U kunt uw bruto-inkomsten, belastingaftrek en netto-inkomsten bekijken op uw portemonneescherm. Wanneer u het minimumbedrag bereikt, kunt u een opnameverzoek indienen.';

  @override
  String get favoriRepligimOldu => 'Het werd mijn favoriete lijn';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Aankondigingstekst ($kLanguageNames[selectedLangTab] ??selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Munten';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Lees duizenden originele verhalen, schrijf je eigen wereld en communiceer met een grote gemeenschap van lezers.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutenmin geleden';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Fout gebruikersprofiel: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Wat is je eerste reactie als je gevaar tegenkomt?';

  @override
  String get maincharacters => 'hoofdpersonages';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ STAD- EN LANDVERDELING';

  @override
  String get deniseFrancais => 'Denise (Frans)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Krijg toegang tot alle administratieve hulpmiddelen, waaronder statistieken, verkopen, opnameverzoeken, auteursbevestigingen, storefront en systeeminstellingen.';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'Woorden – diplomatie is het beste wapen';

  @override
  String get barisGetirenBirLider => 'Als een leider die vrede brengt';

  @override
  String get abonelikBasvurulari => 'Abonnementsaanvragen';

  @override
  String get icerikBos => 'Inhoud is leeg...';

  @override
  String get silver => 'ZILVER';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'gebruikersprofiel_$userId';
  }

  @override
  String get finansalGelirPipeline => 'FINANCIËLE INKOMSTENPIPELINE';

  @override
  String get emojiEkleHizliDokun => 'Emoji toevoegen (snel tikken):';

  @override
  String get ortalamaBegeniHikaye => 'GEMIDDELDE LIKES/VERHALEN';

  @override
  String get murdum => '🌙 Pruim';

  @override
  String get epostamiDogruladim => 'Ik heb mijn e-mailadres geverifieerd';

  @override
  String get buEserUcretsizdirGelir =>
      'Dit werk is gratis. Om omzetstatistieken te zien, moet u het product premium/betaald maken via het instellingenpaneel.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Alle hoofdstukken ontgrendelen voor $price munten? (20% korting!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Kan gebruikersteller niet ophalen in CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'ONDER BEOORDELING';

  @override
  String get premiumUyeliginizAktif => 'Je premiumlidmaatschap is actief!';

  @override
  String get enPopuler => 'Meest populair';

  @override
  String get ispremium => 'isPremium';

  @override
  String get bizeUlasin => 'Neem contact met ons op';

  @override
  String get sesiTakipEt => 'volg de stem';

  @override
  String get startingCharacterSession => '🤖 Karaktersessie starten...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Fout bij laden van profiel: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'U kunt één-op-één met andere gebruikers chatten via in-app-berichten. Je kunt ook deelnemen aan groepschats door lid te worden van communitykanalen. Kanalen zijn georganiseerd rond specifieke onderwerpen.';

  @override
  String get yeniKesifler => '✨ Nieuwe ontdekkingen';

  @override
  String get okumaAlaniGenisligi => 'Breedte leesgebied';

  @override
  String kesfetHatasiE(Object e) {
    return 'Ontdek fout: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Het Leaderboard rangschikt auteurs op basis van verschillende statistieken:\\n\\n• Aantal woorden\\n• Aantal werken\\n• Aantal lezingen\\n• Aantal hoofdstukken\\n• Recensiescore\\n• Aantal reacties\\n• Aantal volgers\\n\\nJe kunt filteren door verschillende statistieken te selecteren. De top 3 gebruikers zijn speciaal op het podium te zien.';

  @override
  String get bolumBasinaUcret => 'Prijs per aflevering';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDagen dagen geleden';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Word supporter met Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Codex-stijlcommentaar';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Waarschuwing: het schrijven van vertakkende verhalen vergt serieuze focus en planning. Het is een zeer moeilijke soort. Alleen aanbevolen voor ervaren schrijvers.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'U kunt de modus Voorlezen inschakelen door op het luidsprekerpictogram in de werkbalk van het voorleesscherm te klikken. De app leest het gedeelte hardop voor. Je kunt de leessnelheid en het volume aanpassen. Je voortgang wordt automatisch opgeslagen.';

  @override
  String get kategoriOlustur => 'Categorie maken';

  @override
  String get premiumexpirydate => 'premiumVervaldatum';

  @override
  String get premiumSubscriptionProductNot =>
      'Premium-abonnementsproduct niet gevonden';

  @override
  String get buOzellikSuAn =>
      'Deze functie is momenteel uitgeschakeld door de beheerder.';

  @override
  String get premiumBenefits => 'Premium-voordelen';

  @override
  String get katiliSimdiAnladim => 'Ik begrijp de moordenaar nu';

  @override
  String get gemiSeniFarkEtti =>
      'Het schip heeft je opgemerkt! Je bent veilig herenigd met je familie en thuis.';

  @override
  String get onceki => 'Vorige';

  @override
  String get satirAraligi => 'Lijnafstand';

  @override
  String get str0Bolum => '] ?? 0 Sectie';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'U kunt uw gebruikersnaam, biografie, profiel en omslagfoto bijwerken door op de knop te klikken.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Initialisatiefout: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Aankopen konden niet worden hersteld: $e';
  }

  @override
  String get guncellendi => 'Bijgewerkt';

  @override
  String get ozetBlurb => 'SAMENVATTING / BLURB';

  @override
  String get henuzAktifVeyaKayitli =>
      'Er zijn nog geen actieve of geregistreerde aankondigingen';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Met Codex AI kun je op AI gebaseerde chat voeren met verhaalpersonages. Het AI-model werkt rechtstreeks op uw apparaat (Codex AI 2B), vereist geen internet en uw gegevens verlaten uw apparaat niet. Je hebt toegang tot de karakterchat via de verhaaldetailpagina.';

  @override
  String get gencKizEdebiyati => 'Literatuur voor jonge meisjes';

  @override
  String get coinbalance => 'muntBalans';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Audiosectie: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'Zie alles >';

  @override
  String get bilgiler => 'INFORMATIE';

  @override
  String get aksam => 'avond';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Voer uw e-mailadres in om een link voor het opnieuw instellen van uw wachtwoord te ontvangen.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Hoofdstukken ($count.lengte)';
  }

  @override
  String get bilinmiyor => 'ONBEKEND';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Onderzoek uw lezerspubliek, interacties en de groeigrafiek van uw verhaal.';

  @override
  String get kaydirarakHikayeKesfet => 'Ontdek verhalen door te vegen';

  @override
  String get dil => 'TAAL *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Fout bij audio-installatie: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Esthetische leesthema\'s';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] heeft gereageerd op zijn bericht: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'De digitale wereld van literatuur en verbeelding';

  @override
  String get vitrinIcerik => 'SHOWCASE & INHOUD';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Audio-aflevering: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'BEHEERMENU';

  @override
  String get ozelKoleksiyonlar => 'Bijzondere Collecties';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Typ een tag en Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Fout bij het opnieuw instellen van de badge: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Nieuw hoofdstuk!';
  }

  @override
  String get characterThoughts => 'KARAKTER GEDACHTEN';

  @override
  String get userprofilepic => 'gebruikerProfielPic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. HOOFDSTUK';
  }

  @override
  String hataOlustu(String error) {
    return 'Er is een fout opgetreden: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Discussie - Codex';
  }

  @override
  String get fiyatUsd => 'Prijs (\$ USD)';

  @override
  String get gunBatimi => 'zonsondergang';

  @override
  String get netKazanc => 'Netto winst';

  @override
  String get onceAnalizEderim => 'Ik analyseer eerst';

  @override
  String get kapiCalma => 'Deur kloppen';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Toen alle deuren gesloten waren, begonnen sterren door de ramen te schijnen.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'De beste e-mail is verzonden. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Leeftijd 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Volg uw saldo en beheer uw betalingsverzoeken.';

  @override
  String get kapagiDegistir => 'Vervang de kap';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Apple-inlogfout: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Fout bij opslaan van volledig profiel: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Terugkerend AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'Speciale voordelen voor abonnees:';

  @override
  String get cinsiyetDagilimi => 'GESLACHTSVERDELING';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Speciale baasbadge die schittert in reacties en profiel';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Fout bij het weggooien van de speler: $e';
  }

  @override
  String get youCanCreateReading =>
      'U kunt leeslijsten maken vanuit uw profiel of vanuit de sectie Ontdekken. Bouw themacollecties om te delen met andere gebruikers (bijv.';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Fout bij het laden van de editor: $e';
  }

  @override
  String get yazarStudyosu => 'Schrijver Studio';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Lees meer over hoe uw gegevens worden verwerkt.';

  @override
  String get yoneticiPaneliCodex => 'Beheerderspaneel - Codex';

  @override
  String get aliciBulunamadi => 'Koper niet gevonden';

  @override
  String get buHikayeyiVeDiger =>
      'Om dit verhaal en andere hoofdstukken te lezen, logt u in op uw Codex-account.';

  @override
  String get hikayeSayfasindaki => '👑 Op de verhaalpagina';

  @override
  String get epostaniziDogrulayin => 'Controleer uw e-mailadres';

  @override
  String get yanitAlinamadi => 'Geen reactie ontvangen.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Deelfout: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Beheer abonnementsinstellingen';

  @override
  String bolumI1(Object i) {
    return 'Sectie $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'De chat-engine startte niet. Probeer het opnieuw door de applicatie te sluiten en te openen.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper-foutopsporing: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium biedt de volgende voordelen bij een maandelijks abonnement:\\n\\n• Advertentievrije ervaring\\n• 45 Codex Coins elke maand\\n• Speciale premiumbadge op je profiel en reacties\\n\\nHet abonnement wordt beheerd via Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'Verificatie van de e-mail. Controleer uw binnenkomst.';

  @override
  String get francais => 'Frans';

  @override
  String get yetersizCodexCoinBakiyesi => 'Onvoldoende Codex Coin-saldo.';

  @override
  String get bolumdekiDigerOkurlar => 'Andere lezers in de sectie';

  @override
  String get kategorisiz => 'Niet gecategoriseerd';

  @override
  String get yasGruplari => 'LEEFTIJDSGROEPEN';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Maandelijkse abonnementskosten (Codex Coin):';

  @override
  String get isaret => 'teken';

  @override
  String get parazitFiltresi => 'Ruisfilter';

  @override
  String paragrafIndex1(int index) {
    return 'Paragraaf #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Als u geen e-mail meer ontvangt, kunt u de **Spam/Junk-order** verwijderen.';

  @override
  String get dengeliAkis => '🟢 Evenwichtige stroom';

  @override
  String get okumaEkranindaBirMetin =>
      'Selecteer op het leesscherm een stuk tekst door er lang op te drukken';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'U kunt het verhaal op uw apparaat opslaan door op de downloadknop op de verhaaldetailpagina te klikken. Gedownloade verhalen kunnen zonder internetverbinding worden gelezen. Je hebt toegang tot alle verhalen die je hebt gedownload via het tabblad Bibliotheek > Downloads.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Volg streamfout: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Ik analyseer de situatie en probeer te begrijpen waarom';

  @override
  String get ilkYorumuSenYaz => 'Wees de eerste die reageert! ✨';

  @override
  String get erisimi => 'toegang';

  @override
  String get codexcoins => 'codexMunten';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Fout bij verificatiestatuscontrole: $e';
  }

  @override
  String get eBasin => 'Druk op .';

  @override
  String get kaydetVeUygula => 'OPSLAAN EN AANVRAGEN';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Opmerking';
  }

  @override
  String get biyografiHakkimda => 'Biografie / Over mij';

  @override
  String get kararlilikVeGuc => 'Vastberadenheid en kracht';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Steun het verhaal in een vroeg stadium en ontvang speciale privileges!';

  @override
  String get characteranalysis => 'karakteranalyse';

  @override
  String get edebiEstetikYaziTipleri => 'Literaire en esthetische lettertypen';

  @override
  String paragraphsidxviews(Object idx) {
    return 'paragrafen.$idx.weergaven';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) Minuten / Gebruiker';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 Spaans (Español)';

  @override
  String get pasif => 'PASSIEF';

  @override
  String get studyodanCik => 'De studio verlaten?';

  @override
  String get hedefKitleyiSecin => 'Kies doelgroep';

  @override
  String get yuzlesirimDogrudanKonusurum => 'Ik confronteer, ik spreek direct';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.lengte resultaat)';
  }

  @override
  String get takipEdiliyor => 'WORDEN GEVOLGD';

  @override
  String get premiumAvantajlari => 'Premium-voordelen';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'U kunt onmiddellijk beginnen met schrijven door de plaatsen aan te raken die we hebben gemarkeerd!';

  @override
  String get isminiSuAnGeri => 'Je kunt je naam nu terugkrijgen.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(vind ik leuk) Vind ik leuk';
  }

  @override
  String get henuzYeniBirAktivite => 'Er zijn nog geen nieuwe activiteiten.';

  @override
  String get str3544Yas => '35 - 44 jaar';

  @override
  String get francais1 => '🇫🇷Frans';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Door uw hoofdstukken regelmatig te publiceren en te reageren op de opmerkingen van uw lezers, wordt het ontdekkingspercentage van uw verhaal met 60% verhoogd.';

  @override
  String get gecersizDugum => 'Ongeldig knooppunt!';

  @override
  String get okuyucuSayfasi => 'Lezerspagina';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Cache clearAll-fout: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfielInstellenGereed';

  @override
  String get kategoriyiYenidenAdlandir => 'Categorie hernoemen';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'Verificatie-e-mail opnieuw verzenden';

  @override
  String get authorispremium => 'auteurIsPremium';

  @override
  String get llBeDirectedTo => 'Je wordt doorverwezen naar de Coin Store.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Het beheerderspaneel is alleen beschikbaar voor systeembeheerders. U heeft geen toestemming om deze pagina te bezoeken.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Fout bij ophalen van gebruikersberichten: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDagen ~/ 365 jaar geleden';
  }

  @override
  String get paragraphindex => 'paragraafIndex';

  @override
  String get yeniPaketEkle => 'Nieuw pakket toevoegen';

  @override
  String get coin => 'Munt';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Bekijk en luister naar de meest opvallende citaten en audiotrailers van de verhalen op rollen.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName heeft een nieuw verhaal gepubliceerd: $authorName';
  }

  @override
  String get buycoins => 'Munten kopen';

  @override
  String get henriFrancais => 'Henri (Frans)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Systeembeheer- en controlestation';

  @override
  String get hikayeBulunamadi => 'Geen verhaal gevonden.';

  @override
  String get italyancaIt => 'Italiaans (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Inkomstentip: uw conversiepercentage is $conversionRate.toStringAsFixed(1)%! Overweeg om de hoofdstukprijzen aan te passen van 5 naar 8 munten om de netto-inkomsten met bijna 60% te verhogen.';
  }

  @override
  String get karakterAdiYazipEnter => 'Typ de tekennaam en Enter';

  @override
  String get arapca => '🇸🇦 Arabisch (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Wil je alle hoofdstukken ontgrendelen met $price munten? (20% korting!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Schrijfatelier - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Kan wachtwoord niet aanmaken: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Munt / Hoofdstuk';
  }

  @override
  String get bildirimlerCodex => 'Meldingen - Codex';

  @override
  String get okumaModuTercihi => 'LEESMODUS VOORKEUR';

  @override
  String get ilkBolumeTiklaVe =>
      'Klik op het eerste hoofdstuk en begin met het vertellen van je verhaal.';

  @override
  String get istatistik => 'STATISTIEKEN';

  @override
  String get suresiDoldu => 'VERLOPEN';

  @override
  String get epostaGonder => 'E-mail verzenden';

  @override
  String get newProfileFrameUnlocked => 'Nieuw profielframe ontgrendeld!';

  @override
  String get coinMagazasiCodex => 'Muntwinkel - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.lengte toegevoegd aan verzameling';
  }

  @override
  String get sistemDuyurusu => 'Systeemaankondiging';

  @override
  String get hikayeOzeti => 'VERHAAL SAMENVATTING';

  @override
  String get spirituel => 'spiritueel';

  @override
  String get herAyHesabinizaOtomatik =>
      'Elke maand worden er automatisch 45 Codex Coins aan uw account toegevoegd.';

  @override
  String get henuzCody => 'Cody nog';

  @override
  String get sagUstMenudekiCekmece =>
      'Vanuit het lademenu in het menu rechtsboven';

  @override
  String get oGeceSokakLambalari =>
      'De straatverlichting ging die nacht nooit uit. Maar de duisternis was scherper dan ooit. Ik wist niet wat mij te wachten stond...';

  @override
  String get ingilizceEnglish => '🇬🇧 Engels';

  @override
  String get goToProfileSettings1 =>
      'Ga naar Profiel > Instellingen > Accountbeheer om uw account definitief te verwijderen. Wachtwoordverificatie is vereist. Deze actie kan niet ongedaan worden gemaakt en verwijdert permanent al uw verhalen, opmerkingen en gegevens.';

  @override
  String get birDildeYazinTek =>
      'Schrijf in één taal en het wordt met één klik automatisch in alle talen vertaald.';

  @override
  String get yourPremiumMembershipIs => 'Je premiumlidmaatschap is actief!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIC] ProfileCheckWrapper.build: gebruiker=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Fout bij selectie profielfoto: $e';
  }

  @override
  String get editorunSeckileri => 'Keuzes van de redactie';

  @override
  String get begeniOrani => 'Zoals Tarief';

  @override
  String get someChaptersInOriginal =>
      'Sommige hoofdstukken in verhalen uit de originele serie zijn mogelijk vergrendeld. Je kunt ze ontgrendelen door munten uit te geven. Wanneer u op een vergrendeld hoofdstuk tikt, wordt het vereiste muntbedrag weergegeven. Als je dat niet doet';

  @override
  String get kaderiniSec => 'KIES UW BESTEMMING';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Melding bij opslaan: $e';
  }

  @override
  String get yazarBulunamadi => 'Auteur niet gevonden.';

  @override
  String get diplomatikBirSekildeCozum =>
      'Ik zal diplomatiek een oplossing vinden';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Synchronisatiefout gebruikersprofiel: $e';
  }

  @override
  String get hizliEmojiEkle => 'Snelle emoji toevoegen:';

  @override
  String get latestversion => 'nieuwste versie';

  @override
  String get buKanalUygulamaIci => 'Dit kanaal is voor in-app-meldingen.';

  @override
  String get kilicDogrudanVeGuclu => 'Zwaard – direct en krachtig';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Fout bij laden van gebruikersprofiel: $e';
  }

  @override
  String get suresiz => 'Voor onbepaalde tijd';

  @override
  String get duyurular => 'AANKONDIGINGEN';

  @override
  String get bilinmeyenYazar => 'Onbekende auteur';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'U kunt leeslijsten maken vanaf uw profielpagina of de sectie Ontdekken. U kunt thematische lijsten voorbereiden en deze delen met andere gebruikers (bijv.';

  @override
  String get gizliSehir => 'Geheime stad';

  @override
  String get toUpdateYourUsername =>
      'om uw gebruikersnaam, biografie, profielfoto en omslagfoto bij te werken.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Munt';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Vreemde geluiden uit de bomen maken je bang. Wat ga je doen?';

  @override
  String get kesfetCodex => 'Ontdek - Codex';

  @override
  String get cevriliyor => 'Vertalen...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Munten';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Prijs ($currencySym)';
  }

  @override
  String get grossCoins => 'bruto munten';

  @override
  String get linkDeRedefinicoEnviado =>
      'De herdefinitielink wordt via e-mail verzonden. Controleer of er sprake is van spam.';

  @override
  String get sevdikleriyleHuzurluBirYasamla => 'Een vredig leven met dierbaren';

  @override
  String get immersifKaydirma => 'Meeslepende verschuiving';

  @override
  String get platformPayi30 => 'Platformaandeel (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.eersteUiterlijk: $l10n';
  }

  @override
  String get issizSahil => 'Verlaten kust';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profiel_foto_$currentUserId';
  }

  @override
  String get kagit => '📄Papier';

  @override
  String get ozetHizliAksiyon => 'Samenvatting en snelle actie';

  @override
  String get profilEkraninizda => 'Op je profielscherm';

  @override
  String get enCokBegeniAlan => 'MEEST GELIEFDE AUTEURS';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Bulkbericht';

  @override
  String get ask => '#liefde';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Beheer - Codex';
  }

  @override
  String get silindi => ']!) (Verwijderd)';

  @override
  String get etkilesim => 'INTERACTIE';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Ontdekken - Codex';
  }

  @override
  String get matchprofile => 'matchProfiel';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Je hebt geen gepubliceerd verhaal. Cody ook zelfstandig';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Via de knop kunt u elke gewenste auteur uitnodigen.';

  @override
  String get platformOzeti => 'PLATFORMSAMENVATTING';

  @override
  String get sessizOkumaOdasiSilent => 'Stille Leeszaal (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Hallo, ik ben $characterName. Dit is mijn stem.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'U kunt de applicatietaal wijzigen tussen Turks, Engels of andere ondersteunde talen in het gedeelte Profiel > Instellingen > Taal.';

  @override
  String get kesifAkisi => 'Ontdekkingsstroom';

  @override
  String get str14GunlukOkumaGrafigi => '14-daagse leesgrafiek';

  @override
  String get marsGunlukleri => 'Marskronieken';

  @override
  String get ruscaRu => 'Russisch (RU)';

  @override
  String get str2534Yas => '25 - 34 jaar';

  @override
  String get sikSorulanSorular => 'Veelgestelde vragen';

  @override
  String get sicakKumlarVeUcsuz =>
      'Warm zand en eindeloze zee... Er is een silhouet aan de horizon.';

  @override
  String get toplamOkunma => 'Totaal aantal gelezen';

  @override
  String genderprofiledata(Object profileData) {
    return '- geslacht=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Om u op de auteur te abonneren, kunt u zich abonneren via de mobiele Codex-applicatie.';

  @override
  String get tiktokKullaniciAdi => 'TikTok-gebruikersnaam';

  @override
  String get kapali => 'Gesloten';

  @override
  String get kapakResmiIcin169 =>
      'Voor de omslagafbeelding wordt aanbevolen dat u een afbeelding met een hoge resolutie kiest met een verhouding van 16:9 (breedbeeld) (bijvoorbeeld: 1920x1080px).';

  @override
  String get emelKadin => 'Emel (vrouwelijk)';

  @override
  String get esyazar => 'Co-auteur';

  @override
  String get profilepic => 'profielAfb';

  @override
  String failedToUpdateUser(Object e) {
    return 'Kan de gebruikersteller in CompleteProfileScreen niet bijwerken: $e';
  }

  @override
  String get onYourProfileScreen => 'Tik op uw profielscherm op';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Streamingaanbeveling: %$completionRate van de lezers leest het boek tot het einde. Je kunt de cliffhanger (nieuwsgierigheidselement) in de eerste hoofdstukken versterken.';
  }

  @override
  String get yeniEklenenler => 'Nieuw toegevoegd';

  @override
  String get insiraSeuEmailPara =>
      'Stuur een e-mail om een nieuwe link te ontvangen.';

  @override
  String get authorsCanConvertA =>
      'Auteurs kunnen een deel van de muntinkomsten uit hun vergrendelde hoofdstukken omzetten in echt geld. In uw Wallet-scherm kunt u uw bruto-inkomsten, belastingaftrek en netto-inkomsten bekijken. Zodra u de minimumdrempel bereikt, kunt u een opnameverzoek indienen.';

  @override
  String get enCokYorumAlan => 'AUTEURS MET DE MEESTE OPMERKINGEN';

  @override
  String get abonelik => 'ABONNEMENT';

  @override
  String get tekrarGonderSecondss => 'Opnieuw verzenden (seconden)';

  @override
  String get appleAppStoreGuvenli =>
      'Apple App Store Veilig betalen (StoreKit)';

  @override
  String get cince => '🇨🇳 Chinees (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Gefeliciteerd! Je bent de officiële engelinvesteerder van $widget.storyTitle geworden!';
  }

  @override
  String get okumakIcinGirisYapin => 'Log in om te lezen';

  @override
  String get yayindanAl => 'Ophalen';

  @override
  String get oglu => 'zoon';

  @override
  String get stratejikOyunlarOynarim => 'Ik speel strategische spellen';

  @override
  String tokenHatasiE(Object e) {
    return 'Tokenfout: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Kies voor elk personage een andere stem. Tijdens TTS-lezen worden dialogen automatisch voorgelezen met de gekoppelde stem.';

  @override
  String get kizi => 'dochter';

  @override
  String get hazirDegradeTemalari => 'Klaar verloopthema\'s';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.lengte paragraaf';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Fout bij bibliotheekbewerking: $e';
  }

  @override
  String get ayarlarCodex => 'Instellingen - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Verhoog uw netto inkomen met 60% door te verhogen';

  @override
  String get telifSecin => 'Selecteer auteursrecht';

  @override
  String get anaKategori => 'Hoofdcategorie';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonwoorden';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Voorbeeld: 1 week eerder toegang tot nieuwe afleveringen, het recht om het personage een naam te geven...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Fout bij opname van wisselkoers: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Platformfout (muziek): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: initialisatie is na 15s verlopen';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Gebruik de optie. De gebruikers die u hebt geblokkeerd, kunt u beheren via Instellingen > Geblokkeerde gebruikers.';

  @override
  String get okunmaOrani => 'Lees tarief';

  @override
  String get brutKazanc => 'Bruto-inkomsten';

  @override
  String get amerikaBirlesikDevletleri => 'Verenigde Staten';

  @override
  String get kullaniciAdinizi2Haftada =>
      'U kunt uw gebruikersnaam elke 2 weken wijzigen. Binnen 2 weken kunt u uw oude naam terugkrijgen.';

  @override
  String get cormorantGaramond => 'Aalscholver Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Meldingsservicefout: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'E-mail succesvol geverifieerd!';

  @override
  String get kufur2 => 'vloeken2';

  @override
  String get telifHakki => 'AUTEURSRECHT';

  @override
  String get konumSehir => 'Locatie / Stad';

  @override
  String get gorselYuklenemedi => 'Afbeelding kan niet worden geladen';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Er zijn nog geen afleveringen uitgebracht of opgenomen';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: controlevereisten mislukt of time-out: $e';
  }

  @override
  String get tartismalarCodex => 'Discussies - Codex';

  @override
  String get yazarlikAraclari => 'SCHRIJFHULPMIDDELEN';

  @override
  String get kapi => 'deur';

  @override
  String get birArkadasinSeniHayal =>
      'Een vriend heeft je teleurgesteld. Wat je ook doet?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Schrijf 2 verschillende eindes, afhankelijk van de keuze van de lezer.';

  @override
  String get coinSales => 'Munt & Verkoop';

  @override
  String get ucretsizEser => 'Vrij werk';

  @override
  String hataOlustuE1(Object e) {
    return 'Er is een fout opgetreden: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Tot straks weer! 👋';

  @override
  String get iletisim => 'Contacteer';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Fout bij het uploaden van foto\'s: $e';
  }

  @override
  String get telifHakkiLisansi => 'Copyright-licentie';

  @override
  String get muzikBittiVeDurdu => 'De muziek eindigde en stopte.';

  @override
  String get altMenudeki => 'In het submenu';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Link naar Zurücksetzen en stuur een e-mail. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Onbekende gebruiker';

  @override
  String get seninleEtkilesimeGecti => 'met jou gecommuniceerd';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'DATUM: $formatDate(gegevens[';
  }

  @override
  String get str1317Yas => '13 - 17 jaar';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'U kunt het verhaal aan uw bibliotheek toevoegen door op de knop te klikken. Je bibliotheek bestaat uit twee delen: Leeslijst (verhalen die je hebt opgeslagen) en Downloads (verhalen die je hebt gedownload om offline te lezen).';

  @override
  String get paraCekmeTalepleri => 'Intrekkingsverzoeken';

  @override
  String get silver1 => 'Zilver';

  @override
  String get basliksiz => 'ZONDER TITEL';

  @override
  String get enCokBegenilenler => 'MEEST GELIEFD';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Winkelfout: $response.error';
  }

  @override
  String get tanitimlar => '🎬 Promoties';

  @override
  String get ortakYazarAraEkle => 'Zoek en voeg co-auteurs toe';

  @override
  String get yazarlikStudyosu => 'Schrijfstudio';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Ik zal proberen de situatie diplomatiek op te lossen.';

  @override
  String get ozelLinkBasligi => 'Aangepaste linktitel';

  @override
  String get okuyucuReaksiyonlariDuygu => 'REACTIES VAN LEZERS (EMOTIE)';

  @override
  String profileInitErrorE(Object e) {
    return 'Profielinitfout: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Het sponsorproces kon niet worden voltooid. Mogelijk zijn er onvoldoende middelen.';

  @override
  String get hikayeyiYayinla => 'Publiceer het verhaal';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Stopfout: $e';
  }

  @override
  String get yazarTavsiyesi => 'Aanbeveling van de auteur';

  @override
  String get henuzBirOrtakYazar => 'Er zijn nog geen co-auteurs toegevoegd.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Het abonnement wordt beheerd via de App Store. Het wordt automatisch verlengd, tenzij het ten minste 24 uur vóór de vervaldatum wordt geannuleerd.';

  @override
  String get maraton => 'marathon';

  @override
  String get characterdescription => 'karakterBeschrijving';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Moet het personage het oude kasteel binnengaan of het bos in vluchten?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Begin het gesprek door het eerste bericht te sturen!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Meeslepende mysterie- en thrillerverhalen voor het slapen gaan';

  @override
  String get yayinlananHikayeler => 'Gepubliceerde verhalen';

  @override
  String get newprofileimage => 'nieuwProfielAfbeelding';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Stap $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Gebruik de optie. Je quote wordt als stijlvol visueel beeld bij de verhaalomslag gemaakt en je kunt deze delen op sociale media.';

  @override
  String get cokDilliDuyuruSistemi => 'Meertalig aankondigingssysteem';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Breng uw leeservaring naar een hoger niveau';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Verhaal • $stories(volgers) Volgers';
  }

  @override
  String get hizliAtlanan => '⚡ Snel overslaan';

  @override
  String get profilCodex => 'Profiel - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Esthetische leesthema\'s en pastelmodi';

  @override
  String usernameprofiledata(Object profileData) {
    return '- gebruikersnaam=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Instellingen voor werkprijzen';

  @override
  String get askinBinbirTonu => 'Duizend tinten liefde';

  @override
  String get fransizcaFr => 'Frans (FR)';

  @override
  String get kaldir => 'Verwijderen';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Showcase: $lang / 5';
  }

  @override
  String get premiumprovider => 'premiumAanbieder';

  @override
  String get secenekA => 'Optie A';

  @override
  String get incele => 'Beoordeling';

  @override
  String get enviamosUmLinkDe =>
      'Stuur een verificatielink naar e-mail. Controleer uw binnenkomst (en spampasta) en kliek geen link.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Discussies zijn een forumgedeelte waar communityleden berichten kunnen plaatsen over verhalen of algemene onderwerpen. Je kunt berichten maken, reageren, liken en meedoen aan de berichten van anderen.';

  @override
  String get haftaninEnIyileri => 'BESTE VAN DE WEEK';

  @override
  String get acikTema => 'Thema openen';

  @override
  String get turkiye => 'Turkije';

  @override
  String get sesli => 'LUID';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Je dacht dat je in de val zat, maar je bevond je in een geavanceerde ondergrondse stad...';

  @override
  String get ispremiumonly => 'is alleen Premium';

  @override
  String get enAktifAksam => 'Meest actief: Avond';

  @override
  String get gezinmekIcinYonTuslari =>
      'Pijltjestoetsen / spatiebalk om te navigeren';

  @override
  String get narrationBasariylaYuklendi => 'Verhaal succesvol geüpload!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Fout bij beeldselectie: $e';
  }

  @override
  String get topluSistemMesaji1 => 'BULK SYSTEEMBERICHT';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'paragrafen.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'Tijdreizen';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Configuratie luisterfout: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Markering toegevoegd: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Laadsteiger terugbrengen';

  @override
  String get kullaniciDilDagilimi => '🌐 GEBRUIKERSTAAL DISTRIBUTIE';

  @override
  String get hikayeninBirSonrakiBolumunde =>
      'Wat gebeurt er vervolgens in het verhaal?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'U kunt lid worden van het auteurabonnementssysteem en uw aanvraag indienen om steun van uw lezers te krijgen. Uw aanvraag wordt beoordeeld door beheerders.';

  @override
  String get bagimsizCody => 'Onafhankelijk Cody';

  @override
  String konumHatasiE(Object e) {
    return 'Locatiefout: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Er is nog geen sectie gepubliceerd voor de hittekaart.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'De link voor het opnieuw instellen van het wachtwoord is naar e-mail verzonden. Controleer uw inbox en spammap.';

  @override
  String get yazmayaDevamEtmekIcin => 'Klik om door te gaan met schrijven';

  @override
  String get yorumunuBegendi => 'vond je reactie leuk.';

  @override
  String get studyoAraclari => 'Studio-tools';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'De duisternis komt eraan, je moet voorbereid zijn.';

  @override
  String get turkce => '🇹🇷 Turks';

  @override
  String get yeniKoleksiyonOlustur => 'Nieuwe collectie maken';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Gefeliciteerd! Je vond de verloren schat diep in het bos en werd rijk.';

  @override
  String get yazarAbonesi => 'AUTEUR ABONNEE';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Ga naar de profielpagina van de gebruiker die u wilt blokkeren en vanuit het menu';

  @override
  String get ozelLinkUrl => 'Aangepaste link-URL';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Fout bij bibliotheekcontrole: $e';
  }

  @override
  String get str1Bolum1 => 'Deel 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Initialiseren van Firebase is mislukt: verificatie wordt overgeslagen';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] heeft jouw bericht geciteerd: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun =>
      'Bemiddelaar – moge iedereen gelukkig zijn';

  @override
  String get turkceAhmetemel => 'Turks (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Gebruiksvoorwaarden van de Codex en gemeenschapsrichtlijnen.';

  @override
  String get coinGelir => 'Munt & Inkomen';

  @override
  String get devamEtmekIcinRecord => 'Opnemen\\om door te gaan.';

  @override
  String get hazirlaniyor => 'Klaarmaken...';

  @override
  String get moderasyonBasvuru => 'MATIGING & TOEPASSING';

  @override
  String get codexAiLetsYou =>
      'Met Codex AI kun je chatten met verhaalpersonages met behulp van kunstmatige intelligentie. Het AI-model (Codex AI 2B) draait volledig op je toestel, vereist geen internet en je gegevens verlaten nooit je telefoon. Krijg toegang tot de karakterchat vanaf de verhaaldetailpagina.';

  @override
  String get iniKesfet => 'Ontdek';

  @override
  String get platformIstatistikleri => 'Platformstatistieken';

  @override
  String get charactername => 'karakterNaam';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Verwijder uw account definitief. Deze actie kan niet ongedaan worden gemaakt.';

  @override
  String get sadeceAbonelerIcin => 'Alleen voor abonnees';

  @override
  String get buyuBilgiGuctur => 'Magie – kennis is macht';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Sommige hoofdstukken in de verhalen uit de Original-serie zijn mogelijk vergrendeld. Je kunt deze secties openen door munten uit te geven. Wanneer u op een vergrendeld gedeelte klikt, wordt het benodigde aantal munten weergegeven. Als je niet genoeg geld hebt, ga dan naar Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Interesses en genres';

  @override
  String get ozelAbonelikSistemiIle =>
      'Begin met het verdienen van inkomsten met een speciaal abonnementssysteem.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Gemaakt met Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Totaal $sortedEntries.length Verschillende taal';
  }

  @override
  String get firstappearance => 'eersteVerschijning';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Het inspireren van de menigte';

  @override
  String get toplamOkunma1 => 'TOTAAL LEES';

  @override
  String get secenekEklenmemisYolKesik =>
      'Geen opties toegevoegd (doodlopende weg)';

  @override
  String get oGeceSokakLambalari1 =>
      'De straatverlichting ging die nacht nooit uit. Maar de duisternis was scherper dan ooit.';

  @override
  String get ask1 => 'liefde';

  @override
  String get hikayenizeCarpiciBirIsim => 'Geef je verhaal een opvallende naam';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'SPECIAAL BERICHT VOOR $userName';
  }

  @override
  String get henuzBirBolumYok => 'Er zijn nog geen hoofdstukken';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabisch';
  }

  @override
  String get mesajlarCodex => 'Berichten - Codex';

  @override
  String get kullaniciAdiHandle => 'Gebruikersnaam (@handle)';

  @override
  String get appStoreUzerinden => 'via App Store';

  @override
  String get anaKarakterler => 'BELANGRIJKSTE PERSONAGES';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.kosten Munt';
  }

  @override
  String get baslik => 'TITEL *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'De auteur schrijft het volgende hoofdstuk volgens de optie met de meeste stemmen! ($poll.totaal aantal uitgebrachte stemmen)';
  }

  @override
  String get efektlerUygulaniyor => 'Er worden effecten toegepast...';

  @override
  String get muzikManuelOlarakDurduruldu => 'De muziek werd handmatig gestopt.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Schrijf een korte beschrijving die lezers zal aantrekken. Dit is de showcasetekst voor uw verhaal...';

  @override
  String get hikayeTaslagaAlindi => 'Verhaal opgesteld';

  @override
  String hataEmessage(Object e) {
    return 'Fout: $e.bericht';
  }

  @override
  String get motorBaslatilamadi => '(Motor start niet)';

  @override
  String get icgudumeGuvenirim => 'Ik vertrouw op mijn instinct';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Ontgrendel met $coinCost Munt';
  }

  @override
  String get kahramaninZihninden => 'UIT DE GEEST VAN DE HELD';

  @override
  String get enCokOkunanlar => 'MEEST GELEZEN';

  @override
  String get birKullanici => 'een gebruiker';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Ja! Als auteur kunt u gesproken notities aan uw hoofdstukken toevoegen. Lezers kunnen tijdens het lezen van het hoofdstuk naar de stemnotitie van de auteur luisteren. Deze functie versterkt de band tussen lezer en schrijver.';

  @override
  String get fransizcaFrancais => '🇫🇷 Frans (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Fout bij het laden van configuratie: $e';
  }

  @override
  String get populerYazarlar => 'Populaire auteurs';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Schrijf nieuwe fictie, regisseer hoofdstukken en vergroot uw lezerspubliek.';

  @override
  String yorumHatasiE(Object e) {
    return 'Reactiefout: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Gepassioneerde liefdes, onvergetelijke ontmoetingen en intense emoties';

  @override
  String get premiumOnly => 'Alleen premie';

  @override
  String get seniEnIyiTanimlayan => 'Welke eigenschap typeert jou het beste?';

  @override
  String get uyeliginizAktif => 'Uw lidmaatschap is actief';

  @override
  String get cografiKonum => 'GEOGRAFISCHE LOCATIE';

  @override
  String get kararNoktasi => 'BESLISSINGSPUNT';

  @override
  String get example1WeekEarly =>
      'Voorbeeld: 1 week eerder toegang tot hoofdstukken, naamgevingsrechten voor personages...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Gebruik het linkerpaneel om berichten te sturen of een nieuw gesprek te openen.';

  @override
  String get editorunVitrini => 'SHOWCASE VAN DE REDACTIE';

  @override
  String get paylastiginBirSeyiBegendi => 'vond iets leuk dat je deelde';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'U kunt geen interactie aangaan met deze gebruiker.';

  @override
  String get str0Coin => '] ?? 0 MUNT';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count gebruikers (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'hulp roepen';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Magische koninkrijken, draken en legendarische reizen';

  @override
  String get bolumBitirmeOrani => 'Voltooiingspercentage van de afdeling';

  @override
  String get yetersiz => 'ONVOLDOENDE';

  @override
  String get alintiBegeni => 'Citeren / Vind ik leuk';

  @override
  String get sonAktiviteler => 'LAATSTE ACTIVITEITEN';

  @override
  String get codexOrijinal => 'CODEX ORIGINEEL';

  @override
  String get ingiltere => 'Engeland';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Vergroot uw geloofwaardigheid door een geverifieerde auteursbadge te verkrijgen.';

  @override
  String get gunlukOkuma => 'Dagelijks lezen';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Stuur boeiende meldingen met emoji\'s om gebruikers naar de app te lokken.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Voeg aan het einde van het gedeelte een opiniepeiling toe waar lezers kunnen stemmen.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Fout bij tekstextractie: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Uitvoerfout: $e';
  }

  @override
  String get yasDagilimi => '🎂 LEEFTIJDSVERDELING';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Inkomenstip: uw conversiepercentage bedraagt $conversionRate.toStringAsFixed(1)%! Muntkosten per aflevering: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Premiumstatuscontrole mislukt: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥GENDERVERDELING';

  @override
  String get birKullanici1 => 'Een gebruiker';

  @override
  String get henuzBirMesajlasmaGecmisi =>
      'Er is nog geen berichtengeschiedenis.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM-luisteraarfout: $e';
  }

  @override
  String get normalBolumUcreti => 'Normaal sectietarief';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Verhaalbeschrijving is nog niet toegevoegd.';

  @override
  String get sesNetlestirme => 'Stemverduidelijking';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Selectiefout omslagafbeelding: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Toevoegen aan collectie';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Verzonden!';
  }

  @override
  String get seviyeAtladin => 'JIJ HEBT EEN NIVEAU GEMAAKT! 🎉';

  @override
  String get birGruptaHangiRolu => 'Welke rol speel jij in een groep?';

  @override
  String get finansMagaza => 'FINANCIËN & WINKEL';

  @override
  String get sagUstMenudekiCekmece1 =>
      'U kunt schakelen tussen de nachtmodus en de dagmodus met behulp van de themaschakelaar in het lademenu in het menu rechtsboven.';

  @override
  String get enCokTakipciliYazarlar => 'MEEST GEVOLGDE AUTEURS';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.van(context)!.paragraaf $AppLocalizations! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Hij heeft zijn deel gegeven!';

  @override
  String get firtinaHerSeyiYok =>
      'De storm heeft alles vernietigd. Jij bent nu de nieuwe heerser van dit eiland...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Lees dit geweldige interactieve verhaal in de Codex-app: $storyTitle';
  }

  @override
  String get akisKayip => 'Stroom & Verlies';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Trendophaalfout: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'Er is nog geen biografie toegevoegd.';

  @override
  String get coinprice => 'muntPrijs';

  @override
  String get sonYildizGemisi => 'Het laatste ruimteschip';

  @override
  String get iyiBirBaslikVe =>
      'Een goede titel en samenvatting trekt je lezer 60% meer. Schrijf kort en boeiend.';

  @override
  String get profileimg => 'profielAfb';

  @override
  String get ozgurluk => 'vrijheid';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Als u weggaat, wordt uw inschrijving verwijderd. Weet je het zeker?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Er verschijnt een speciale premium-badge op uw profiel en opmerkingen.';

  @override
  String get isvicre => 'Zwitserland';

  @override
  String bolumDocid(Object doc) {
    return 'Sectie $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'MEEST COMMENTAAR';

  @override
  String get kizilGezegendeYasaminIlk =>
      'De eerste stappen van het leven op de rode planeet.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Fout bij het maken van een chat: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Er is nog geen gedetailleerde kroniek of uitleg over deze regio.';

  @override
  String get yukle => 'Uploaden';

  @override
  String get efsaneOlarakHatirlananBir =>
      'Met een held die herinnerd wordt als een legende';

  @override
  String get hataOlustu1 => 'Er is een fout opgetreden:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'U kunt helemaal opnieuw beginnen of uw verhaal binnen enkele seconden opzetten met behulp van onze kant-en-klare sjabloon.';

  @override
  String get girisYapKayitOl => 'Inloggen / Aanmelden';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Bericht ontvangen op de voorgrond: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Naam van kamer wijzigen';

  @override
  String get onemliBilgilendirme => '⚠️BELANGRIJKE INFORMATIE';

  @override
  String get isimsizDugum => 'Naamloos knooppunt';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDagen ~/ 30 maanden geleden';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Werk uw accountwachtwoord veilig bij.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Je hebt nog geen leesgeschiedenis.\\nBegin een verhaal te lezen!';

  @override
  String bolumI11(Object i) {
    return 'Sectie $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'RISICO VERLATEN PUNT';

  @override
  String get gizliGucSessizceHallederim =>
      'Verborgen kracht - ik ga er rustig mee om';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Toen je je ogen opende, bevond je je op een onbekend eiland. Er liggen twee wegen voor je...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Welkom, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google-inlogfout: $e';
  }

  @override
  String get cikVeSil => 'Afsluiten en verwijderen';

  @override
  String get codexIkiAnaHikaye =>
      'Codex biedt twee hoofdverhaalformaten:\\n\\n• Normaal verhaal: hoofdstukken schrijven in traditionele boekstijl.\\n• Chatverhaal: verhalen vertellen in berichtenformaat (dialoog in WhatsApp-stijl).\\n\\nJe kunt hoofdstukken in beide formaten toevoegen, bewerken en publiceren.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Maandelijks abonnement op Codex Premium biedt:\\n\\n• Ervaring zonder advertenties\\n• Elke maand 45 Codex-munten\\n• Exclusieve premium-badge op je profiel en reacties\\n\\nHet abonnement wordt beheerd via Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X-gebruikersnaam';

  @override
  String get bolumSayisi => 'Aantal afleveringen';

  @override
  String get kitaplikta => 'in de bibliotheek';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Noem twee verschillende beslissingen die de lezer kan nemen.';

  @override
  String get yazarOnaylariMaviTik => 'Goedkeuring auteur (blauw vinkje)';

  @override
  String get yayinlananHikaye => 'GEPUBLICEERD VERHAAL';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Klik hierboven om een speciale aankondiging weer te geven aan gebruikers die de applicatie openen.';

  @override
  String get yayinlaniyor => 'Publiceren...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price Munt/maand';
  }

  @override
  String get farkliHesaplaGirisYap =>
      'Inloggen/uitloggen met een ander account';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Dit bericht wordt zonder uitzondering naar alle gebruikers op het platform verzonden. Gebruik het zorgvuldig.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'De tijd dringt. Zullen we de waarheid vinden?';

  @override
  String get yazarStudyosu1 => 'SCHRIJVERSTUDIO';

  @override
  String get secki => 'SELECTIE';

  @override
  String get danismanPlanYaparim => 'Consultant – Ik maak plannen';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Toen ik aan de laatste rand van het universum stond, was er niets meer om op terug te kijken. Slechts een gefluister en een stralende herinnering.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Fout bij uploaden van spraakmemo: $e';
  }

  @override
  String get herTurluSoruVe => 'Voor eventuele vragen en suggesties';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Lichte regen en lofi-ritme synchroon met lezers in een stille kamer';

  @override
  String get profilCodex1 => '- Profiel - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Fout bij het afspelen van muziek: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Tik op het commentaarpictogram onder aan het leesscherm om een commentaar over het hoofdstuk te schrijven. U kunt ook een alinea selecteren om rechtstreeks een inline-opmerking over die specifieke sectie achter te laten.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Gisteren $DateFormat.Hm().format(datum)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 Oogsteun (blauwlichtfilter)';

  @override
  String get podcastTarzi => 'podcast-stijl';

  @override
  String get tumHikayeler => 'Alle verhalen';

  @override
  String get baslangic => 'Begin';

  @override
  String get kararAnketiEkle => 'Beslissingsenquête toevoegen';

  @override
  String get buttonInTheBottom =>
      'knop in het onderste menu om een nieuw verhaal te maken. Voeg een titel, omslagafbeelding, categorie, tags en karakterinformatie toe. Kies dan tussen';

  @override
  String get dileGoreBildirimGonder => 'MELDING VERZENDEN PER TAAL';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Klik op een verhaal op de startpagina of in de sectie Ontdekken. Op de verhaaldetailpagina';

  @override
  String get oGeceSokakLambalari2 =>
      'De straatverlichting ging die nacht nooit uit. Maar de duisternis was scherper dan ooit...';

  @override
  String get interaktif => 'interactief';

  @override
  String get codexYazari => 'Codex-auteur';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Fout bij het lezen van swipes (controleer regels): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Door je op deze auteur te abonneren, krijg je toegang tot exclusieve afleveringen, inhoud achter de schermen en privileges voor de auteurscommunity.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inUren geleden';
  }

  @override
  String get comez => 'beginneling';

  @override
  String get introduceTuCorreoPara =>
      'Introduceer uw correo om een restablecimiento te recibireren.';

  @override
  String get dileGoreBildirim => 'Melding per taal';

  @override
  String get topluAlimdaBolumUcreti => 'Sectiekosten voor bulkaankoop';

  @override
  String get fotograf => 'foto';

  @override
  String get donusumOrani => 'Conversiepercentage';

  @override
  String get kategoriSecin => 'Selecteer categorie';

  @override
  String get netGelirYazaraKalan => 'Netto inkomen (rest aan auteur)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'In hoofdstukken met gesproken tekst wordt een premium audiospeler geopend. Het biedt functies zoals teksttracking in karaoke-stijl, equalizer, bladwijzers, snelheidsregeling, slaaptimer en downloads.';

  @override
  String get geceOkumalari => 'Nachtelijke lezingen';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'Er verschijnt een exclusieve badge op uw profiel en opmerkingen.';

  @override
  String get profileimageurl => 'profielImageUrl';

  @override
  String get thisStoryIsFree =>
      'Dit verhaal is gratis. Wijzig de prijsopties in de instellingen om munten te verdienen.';

  @override
  String get kullaniciDuzeltildi => '] gebruiker gecorrigeerd.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Alles is hier heel anders dan het lijkt...';

  @override
  String get genelBakis => 'OVERZICHT';

  @override
  String countKisi(int count) {
    return '$count mensen';
  }

  @override
  String hataE1(Object e) {
    return 'Fout: $e';
  }

  @override
  String get secenekB => 'Optie B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:zei|hij vroeg|schreeuwde|fluisterde|zei)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODEX-MUNT';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins zijn de virtuele valuta in de app. Je kunt ze verdienen door:\\n\\n• Dagelijks inloggen\\n• Verhalen lezen\\n• Weggaan\\n• Prestatiebadges verdienen\\n• Hoog scoren op het klassement\\n\\nJe kunt ook munten kopen in de Coin Store via Google Play.';

  @override
  String get yonetDuzenle => 'Beheren en bewerken';

  @override
  String get sonSoruSeninHikyen =>
      'Laatste vraag: Hoe moet je verhaal eindigen?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'U kunt beginnen met lezen door op de knop te drukken. U kunt de tekstgrootte, het lettertype, de regelafstand en het leesthema (Licht, Donker, Sepia, Papier) op het leesscherm wijzigen.';

  @override
  String get tamamlandi1 => 'voltooid';

  @override
  String get takipciler => 'volgers';

  @override
  String get dugum => 'Knooppunt';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Sluit je bij ons aan om je eigen verhaal te schrijven, te discussiëren met de gemeenschap en meer.';

  @override
  String get premiumEserinizBulunmuyor => 'Je hebt geen premiumwerk';

  @override
  String get huzun => '#verdriet';

  @override
  String get buyukSavaslarVeZaferler => 'Grote veldslagen en overwinningen';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Terugkerend CompleteProfileScreen';

  @override
  String get takipEt => 'VOLG';

  @override
  String get noPremiumStoriesYet => 'Nog geen premiumverhalen';

  @override
  String get turkceTr => 'Turks (TR)';

  @override
  String get islemler => 'Transacties';

  @override
  String get dengeliOkuma => 'EVENWICHTIGE LEZING';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'De schaduwen van het verleden volgen ons...';

  @override
  String get ortKalmaSuresi => 'Gem. Duur van verblijf';

  @override
  String get kufur1 => 'vloeken1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Sectie: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Help deze auteur betere verhalen te produceren en nieuwe werelden te creëren door hem te steunen! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Koppel de jouwe aan een gepubliceerd verhaal van jou.';

  @override
  String get aktifKullanicilarGorecek => 'Actief (gebruikers zullen het zien)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders leest in deze sectie';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Ontdek - Codex';
  }

  @override
  String get butonunaTiklayin => 'Klik op de knop.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'Ik heb je een groot geheim te vertellen... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount mensen lezen dit verhaal momenteel samen met jou';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Discussies - Codex';
  }

  @override
  String get channelNameOnProfile => 'Kanaalnaam op profiel';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Initiële berichtfout: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'ACTIEVE LEESUREN VAN DE DAG';

  @override
  String get profilimCodex => 'Mijn profiel - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Door op te klikken kun je alle verhalen zien die je hebt gelezen, de laatste aflevering waar je mee bent gestopt en je leestijd.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Terugkerend hoofdscherm!';

  @override
  String get bunuOkuyanlarSunuDa => 'Mensen die dit lezen, lezen dit ook';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Beheer hier de aankondigingen die verschijnen wanneer gebruikers de applicatie of website openen, de duur ervan en de kijk-/klikpercentages.';

  @override
  String get banaGercektenGuveniyorMusun => 'Vertrouw je mij echt?';

  @override
  String get yazaski => 'ZomerLiefde';

  @override
  String get kagit1 => 'papier';

  @override
  String get chaptersWithAudioNarration =>
      'Hoofdstukken met gesproken tekst openen een premium audiospeler met teksttracking in karaoke-stijl, een equalizer, bladwijzers, snelheidsregeling, slaaptimer en downloadopties.';

  @override
  String get isimsizEser => 'Naamloos werk';

  @override
  String get henuzHikayeBulunamadi => 'Nog geen verhalen gevonden';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Ontdek - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Het geluid dat je hoort als je je ogen sluit, is eigenlijk de stille schreeuw van vroeger.';

  @override
  String get kullaniciYok => 'Geen gebruikers!';

  @override
  String get str1824Yas => '18 - 24 jaar';

  @override
  String get yorumOrani => 'Reactietarief';

  @override
  String get isimsizKitap => 'Naamloos boek';

  @override
  String get muzikJustaudioIleBaslatildi => 'Muziek begon met just_audio.';

  @override
  String get terkNoktasi => '🔴 Verlatingspunt';

  @override
  String get italya => 'Italië';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Munten';
  }

  @override
  String get sistemYapilandirma => 'SYSTEEM & CONFIGURATIE';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinuten minuten geleden';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'Wat doe je in je vrije tijd?';

  @override
  String get ara => 'Zoeken...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inUren uur geleden';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Munten';
  }

  @override
  String get acilisPopupDuyurulari => 'Pop-upaankondigingen openen';

  @override
  String get zorBirKararVermek =>
      'Je moet een moeilijke beslissing nemen. Wat je ook doet?';

  @override
  String get paylastiginBirSeyiBegendi1 => '] vond iets leuk dat je deelde.';

  @override
  String get profilepicurl => 'profielPicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'Laat hem de geheime deur in het kasteel openen';

  @override
  String get sistemMesaji => 'Systeembericht';

  @override
  String get codex => 'Codex✨';

  @override
  String get hedefDil => 'Doeltaal';

  @override
  String get ozet => 'SAMENVATTING';

  @override
  String get satislar => 'VERKOOP';

  @override
  String get odemeler => 'BETALINGEN';

  @override
  String get magaza => 'OPSLAAN';

  @override
  String get belirtmekIstemiyorum => 'Zeg het liever niet';

  @override
  String get sohbetEt => 'Chatten';

  @override
  String get begeni => 'Zoals';

  @override
  String get yeniYanit => 'Nieuw antwoord';

  @override
  String get konumIzniReddedildi => 'Locatietoestemming geweigerd';

  @override
  String get harikaBirHikayeYaz => 'Schrijf een geweldig verhaal!';

  @override
  String get paylas => 'Deel';

  @override
  String get yolunSonuBelirsiz => 'Het einde van het pad is onzeker...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Verdienen, inkoop en verantwoordelijkheden';

  @override
  String get codexWrapped1 => 'Codex ingepakt';

  @override
  String get memberAddedSuccessfully => 'Lid succesvol toegevoegd!';

  @override
  String get addMember => 'Lid toevoegen';

  @override
  String get searchByUsername => 'Zoeken op gebruikersnaam...';

  @override
  String get shareChannel => 'Kanaal delen';

  @override
  String get addMembers1 => 'Leden toevoegen';

  @override
  String get editChannel1 => 'Kanaal bewerken';

  @override
  String get deleteChannel => 'Kanaal verwijderen';

  @override
  String get thisActionCannotBeUndone =>
      'Deze actie kan niet ongedaan worden gemaakt';

  @override
  String get deleteChannel1 => 'Kanaal verwijderen?';

  @override
  String get leaveChannel => 'Verlaat Kanaal';

  @override
  String get youWillNoLongerReceiveMessages =>
      'Je ontvangt geen berichten meer';

  @override
  String get leaveChannel1 => 'Kanaal verlaten?';

  @override
  String get inviteOthersToJoin => 'Nodig anderen uit om mee te doen';

  @override
  String get channelId => 'Kanaal-ID';

  @override
  String get channelIdCopiedToClipboard => 'Kanaal-ID gekopieerd naar klembord';

  @override
  String get channelOwner => 'KANAALEIGENAAR';

  @override
  String get roomManagement => 'KAMERBEHEER';

  @override
  String get changePassword1 => 'Wachtwoord wijzigen';

  @override
  String get detayPaneli => 'Detailpaneel';

  @override
  String get dilLanguage => 'Taal';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Reparatiesysteem';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Schrijf een opvallende zin of citaat om lezers te trekken.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Je kunt een korte ondertitel of context toevoegen.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Upload een aangepaste achtergrondfoto of pas kleurverlopen aan.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'Geef je verhaal een opvallende naam';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Ik bezit het copyright van dit verhaal.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Dit verhaal bevat inhoud voor volwassenen.';

  @override
  String get codexOriginals1 => 'Codex-originelen';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'De meeste gelezen en besproken verhalen door de gemeenschap';

  @override
  String get enCokOkunan10Hikaye => 'Top 10 meest gelezen verhalen';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Magie, avontuur, school en meeslepende universums';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Hoog gewaardeerde, verborgen juweeltjes die wachten om ontdekt te worden';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Beheer uw accountbeveiliging en gebruikersvoorkeuren.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Verdien met uw werken, upgrade uw auteursstatus en neem deel aan evenementen.';

  @override
  String get toplulukEtkinlikler => 'Gemeenschap en evenementen';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Platformregels, gebruiksvoorwaarden en privacybeleid.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Krijg toegang tot tools voor systeembeheer, moderatie, financiën en showcase.';

  @override
  String get kutuphane => 'Bibliotheek';

  @override
  String get romanVeyaOykuKurgusuOlusturun =>
      'Creëer een roman of verhaalfictie';

  @override
  String get bolumHediyesi => '🎁Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Dit kanaal is voor in-app-meldingen.';

  @override
  String get codexPremium1 => 'Codex Premie';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Verzendt emoji-meldingen op basis van de apparaattaal.';

  @override
  String get addPeopleToRoom => 'Voeg mensen toe aan de ruimte';

  @override
  String get searchMembers1 => 'Zoek leden';

  @override
  String get noAccessibleMembersFound => 'Geen toegankelijke leden gevonden.';

  @override
  String get roomName => 'Kamernaam';

  @override
  String get categoryName => 'Categorienaam';

  @override
  String get voiceRoomFree => 'Stemkamer (gratis)';

  @override
  String get imageUrlOptional => 'Afbeeldings-URL (optioneel)';

  @override
  String get perdePitch => 'Standplaats';

  @override
  String get syncStats => 'Synchroniseer statistieken';

  @override
  String get shareToChannel => 'Deel op kanaal';

  @override
  String commentCountYorum(int count) {
    return '$count Opmerkingen';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Verhalen • $stories Volgers';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Gemaakt met Codex';
  }

  @override
  String priceCoinAy(String price) {
    return '$price Munten/maand';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes min';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Woorden';
  }

  @override
  String durumStatus(String status) {
    return 'STATUS: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'LOGO-FORMAAT: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'DATUM: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Typ een tag en druk op Enter';

  @override
  String get karakterAdiYazipEnterBasin => 'Typ een tekennaam en druk op Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Exclusieve series die je alleen op Codex kunt lezen';

  @override
  String codexWrappedYear(String year) {
    return 'Codex verpakt $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 Codex verpakt $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'Markering $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'Ik ben $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ Systeem gerepareerd: $result';
  }

  @override
  String get varsayilan => 'STANDAARD';

  @override
  String get ornBolum4tenDiyalog =>
      'Bijvoorbeeld: een onvergetelijke dialoog uit hoofdstuk 4...';

  @override
  String get profilFotografiSubtitle =>
      'Ronde avatar die in je verhalen en reacties verschijnt.';

  @override
  String get kapakFotografiSubtitle =>
      'Brede visuele weergave bovenaan uw profiel. Aanbevolen: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName heeft je het hoofdstuk \"$senderName\" cadeau gedaan!';
  }

  @override
  String get birOkur => 'Een lezer';

  @override
  String get codysStudyo => 'CODY\'S STUDIO';

  @override
  String get yeniCodysTeaserOlustur => 'Maak een nieuwe Cody\'s teaser';

  @override
  String get codysYayinla => 'Publiceer Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Publiceer Cody\'s teaser op Explore';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Verhaalverbinding (optioneel)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Koppel je Cody\'s teaser aan een van je gepubliceerde verhalen.';

  @override
  String get alintiTeaserMetni => '2. Citaat en teasertekst';

  @override
  String get yazarNotuAciklama =>
      '3. Opmerking/beschrijving van de auteur (optioneel)';

  @override
  String get gorselDegradeTasarimi => '4. Visueel en verloopontwerp';

  @override
  String get bagimsizCodys => 'Onafhankelijke Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Je hebt geen gepubliceerde verhalen. Je kunt Cody\'s ook zelfstandig publiceren.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Om een ​​Cody\'s te delen moet je inloggen.';

  @override
  String get codysBasariylaYayinlandi => 'Cody is succesvol gepubliceerd! 🎉';

  @override
  String get codysOlusturCodex => 'Maak Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Weet u zeker dat u knooppunt \"$title\" wilt verwijderen?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" verwijderd.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Lees dit geweldige interactieve verhaal in de Codex-app: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Schrijf een korte beschrijving om lezers te boeien. Dit is de showcasetekst voor uw verhaal...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Wachtwoord kon niet worden aangemaakt: $error';
  }

  @override
  String get buradanBaslaUst => '1. BEGIN HIER';

  @override
  String get hikayeSonuUst => 'VERHAAL EINDE';

  @override
  String get kararNoktasiUst => 'BESLISSINGSPUNT';

  @override
  String get son => 'Einde';

  @override
  String get eksik => 'Ontbreekt';

  @override
  String get baslikZorunlu => 'TITEL *';

  @override
  String get kategoriZorunlu => 'CATEGORIE *';

  @override
  String get dilZorunlu => 'TAAL *';

  @override
  String get hedefKitle => 'DOELGROEP';

  @override
  String get kapakResmiUst => 'OMSLAGAFBEELDING';

  @override
  String get orijinal => 'Origineel';

  @override
  String get isimsizHikaye => 'Naamloos verhaal';

  @override
  String get azOnce => 'Zojuist';

  @override
  String get begen => 'Zoals';

  @override
  String get yorum => 'Commentaar';

  @override
  String get hediye => 'Cadeau';

  @override
  String get geri => 'Terug';

  @override
  String get yetiskin => 'Volwassen';

  @override
  String get karakterler => 'Karakters';

  @override
  String get evet => 'Ja';

  @override
  String get hayir => 'Nee';

  @override
  String get genel => 'Algemeen';

  @override
  String get detaylar => 'Details';

  @override
  String get ayarlar => 'Instellingen';

  @override
  String get yeniHikayeOlustur => 'Creëer een nieuw verhaal';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Definieer de basisinformatie van uw verhaal';

  @override
  String get anonim => 'Anoniem';

  @override
  String get bolumlerUpper => 'HOOFDSTUKKEN';

  @override
  String get yazarUpper => 'AUTEUR';

  @override
  String get yorumlarUpper => 'OPMERKINGEN';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'INTERACTIEF';

  @override
  String get goruntulenmeStat => 'Bekeken';

  @override
  String get begeniStat => 'Vind ik leuk';

  @override
  String get yorumStat => 'Opmerkingen';

  @override
  String get kelimeStat => 'Woorden';

  @override
  String get okumaStat => 'Lees tijd';

  @override
  String get yayinTarihiLabel => 'Datum van publicatie';

  @override
  String get durumLabel => 'Status';

  @override
  String get dilLabel => 'Taal';

  @override
  String get telifLabel => 'Auteursrecht';

  @override
  String get hedefKitleLabel => 'Doelgroep';

  @override
  String get kelimeSuffix => 'woorden';

  @override
  String get dakikaSuffix => 'min';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return 'Hoofdstuk $number';
  }

  @override
  String get badgeOriginal => 'ORIGINEEL';

  @override
  String get readsCountSuffix => 'Leest';

  @override
  String get likesCountSuffix => 'Vind ik leuk';

  @override
  String get collectionNightReadsTitle => 'Nachtlezingen';

  @override
  String get collectionNightReadsSubtitle =>
      'Meeslepende mysterie- en thrillerverhalen voor het slapen gaan';

  @override
  String get collectionEpicWorldsTitle => 'Epische werelden';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Magische koninkrijken, draken en legendarische reizen';

  @override
  String get collectionHeartbeatTitle => 'Hartslag';

  @override
  String get collectionHeartbeatSubtitle =>
      'Gepassioneerde romances, onvergetelijke ontmoetingen en intense emoties';

  @override
  String get tagTrailers => '🎬 Aanhangwagens';

  @override
  String get tagAudio => '🎙️Audio';

  @override
  String get tagNewDiscoveries => '✨ Nieuwe ontdekkingen';

  @override
  String get startCodysFeed => 'Start Cody\'s feed';

  @override
  String get firstChapter => 'Hoofdstuk 1';

  @override
  String get untitledBook => 'Naamloos boek';

  @override
  String get tagGlobal => 'Globaal';

  @override
  String get enYeni => 'Nieuwste';

  @override
  String get sonuc => 'Resultaten';

  @override
  String get aboutUs => 'Over ons';

  @override
  String get rules => 'Gemeenschapsregels';

  @override
  String get contact => 'Contact en ondersteuning';

  @override
  String get legalNotice => 'Juridische kennisgeving';

  @override
  String get aboutUsTitle => 'Over Codex';

  @override
  String get aboutUsContent =>
      'WELKOM BIJ CODEX - DE TOEKOMST VAN DIGITALE VERHAALVERTELLING\n\n1. WIE WIJ ZIJN\nCodex is een interactief platform voor het lezen van verhalen en creatief schrijven van de volgende generatie, ontworpen voor lezers en auteurs over de hele wereld. We combineren meeslepend visueel ontwerp, op branches gebaseerde narratieve keuzemechanismen, communitydiscussies en het genereren van inkomsten door makers tot een naadloze platformonafhankelijke ervaring die beschikbaar is op internet, iOS en Android.\n\n2. INTERACTIEVE LEESERVARING\n- Keuzes van de lezer: geef vorm aan de verhaallijn op belangrijke kruispunten en verken alternatieve eindes.\n- Cody Short Quotes: Ontdek boeiende verhaalmomenten, citaten en teasers gemaakt met aangepaste verloopkaarten.\n- Audio en gesproken tekst: luister naar verhalen met rijke gesproken audio en meeslepende soundtrackweergave.\n- Live discussies en inline-opmerkingen: maak contact met andere lezers in de hoofdstukparagrafen.\n\n3. VOOR SCHRIJVERS EN CREATORS\n- Inkomsten genereren met makers: verdien inkomsten uit uw verhalen via premium hoofdstukvergrendelingen, fooien van lezers en exclusieve auteursabonnementen.\n- Creator Studio: Ontwerp verhalen, beheer karakterbladen, stel vertakkingsknooppunten in, houd analyses bij en pas de prijzen voor hoofdstukontgrendeling aan.\n- Geverifieerde auteursbadges: bouw reputatie op, zorg voor vindbaarheid op populaire reclameborden en ontvang inkomsten rechtstreeks op uw bankrekening.\n\n4. WERELDWIJDE TOEGANKELIJKHEID\nCodex is gelokaliseerd in 60 mondiale talen met onmiddellijke vertaling en responsief webontwerp, waardoor verhalenvertellers en lezers op elk continent in staat worden gesteld.\n\nMissie: Elke stem in staat stellen hun verhaal te vertellen en lezers grenzeloze meeslepende werelden te bieden.';

  @override
  String get communityRulesTitle => 'Communityrichtlijnen en inhoudsregels';

  @override
  String get communityRulesContent =>
      'CODEX GEMEENSCHAPSRICHTLIJNEN & INHOUDSBELEID\nLaatst bijgewerkt: 2026\n\n1. RESPECT EN VEILIGHEID\nCodex is een gastvrije gemeenschap voor creatieve expressie. Wij hanteren een nultolerantie voor:\n- Intimidatie, pesten, bedreigingen of haatzaaiende uitlatingen gericht op ras, etniciteit, religie, handicap, geslacht of seksuele geaardheid.\n- Doxxing, het delen van persoonlijke gegevens of het nabootsen van andere personen of makers.\n\n2. INTELLECTUEEL EIGENDOM EN ORIGINEEL WERK\n- U behoudt 100% van uw intellectuele eigendomsrechten voor originele verhalen gepubliceerd op Codex.\n- Plagiaat, kopiëren, vertalen zonder expliciete toestemming of het uploaden van auteursrechtelijk beschermde werken is ten strengste verboden.\n- Herhaalde inbreuk op het auteursrecht resulteert in permanente accountopschorting en verwijdering van inhoud.\n\n3. VOLWASSEN EN GEVOELIGE INHOUD\n- Verhalen met volwassen thema\'s (geweld, expliciete romantiek, psychologische thrillers) moeten bij publicatie correct worden getagd met het label 18+ Mature.\n- Ongelabelde expliciete inhoud of inhoud die schade toebrengt aan minderjarigen wordt onmiddellijk permanent verwijderd.\n\n4. EERLIJK GEBRUIK EN GEMEENSCHAPSGEDRAG\n- Spam geen commentaarsecties, discussieborden of leeslijsten met promotionele links of irrelevante inhoud.\n- Manipulatie van het lezen van statistieken, het kunstmatig verhogen van stemmen of het bottelen van accounts is ten strengste verboden.';

  @override
  String get contactUsTitle => 'Contact- en Helpcentrum';

  @override
  String get contactUsContent =>
      'HULP NODIG OF VRAGEN? WIJ ZIJN ER VOOR U\n\n1. OFFICIËLE ONDERSTEUNINGS-E-MAIL\nVoor technische assistentie, accountvragen, vragen over betalingen/portemonnee of algemene feedback:\n- E-mail: hello@codexstories.com\n- Typische responstijd: binnen 24-48 kantooruren.\n\n2. AUTEUR & VERIFICATIE-ONDERSTEUNING\nAls u een schrijver bent en een geverifieerde badgestatus, een partnerschap voor abonnementsinkomsten of contractvragen aanvraagt:\n- Onderwerpregelvoorvoegsel: [Auteurondersteuning] of [Verificatieverzoek]\n- Stuur naar: hello@codexstories.com\n\n3. AUTEURSRECHTEN EN DMCA-TAKEDOWN-MELDINGEN\nAls u van mening bent dat inhoud op Codex inbreuk maakt op uw auteursrecht, geef dan het volgende op:\n- Identificatie van het auteursrechtelijk beschermde werk.\n- URL/link van het inbreukmakende materiaal.\n- Bewijs van eigendom en contactgegevens.\n- Verzenden naar: hello@codexstories.com met onderwerp [DMCA-kennisgeving].\n\n4. SOCIAAL & GEMEENSCHAP\nVolg onze officiële kanalen voor platformupdates, schrijfwedstrijden en leesuitdagingen.';

  @override
  String get legalDisclosureFullContent =>
      'JURIDISCHE INFORMATIE, MONETISERINGSBELEID & DISCLAIMER\nLaatst bijgewerkt: 2026\n\n1. DIGITALE MUNTECONOMIE\n- Munten die in Codex zijn gekocht, zijn virtuele in-app-goederen die uitsluitend worden gebruikt om premiumhoofdstukken te ontgrendelen, auteurs fooi te geven en toegang te krijgen tot exclusieve inhoud.\n- Virtuele munten bevatten geen contant geld en kunnen niet worden terugbetaald of overgedragen buiten het platform.\n\n2. INKOMSTEN EN OPNAMES VAN SCHRIJVERS\n- Geverifieerde schrijvers die munten verdienen via vergrendelde hoofdstukken, abonneepassen en fooien kunnen fiat-uitbetalingen aanvragen via de Writer Wallet.\n- Uitbetalingsverzoeken zijn onderworpen aan minimale opnamedrempels, standaardverwerkingsverificatie en regionale belastingregels.\n\n3. PLATFORMVERGOEDING EN BEDRIJFSKOSTEN\n- Codex hanteert een standaardplatformvergoeding voor de serverinfrastructuur, opslag van cloudgegevens, commissies voor betalingsverwerkers en doorlopend onderhoud van functies.\n\n4. AFWIJZING VAN AANSPRAKELIJKHEID\n- Alle door gebruikers gegenereerde verhalen, opmerkingen en discussies vertegenwoordigen uitsluitend de mening van hun respectieve auteurs.\n- Codex garandeert niet dat de dienst ononderbroken of foutloos zal zijn, maar streeft naar maximale betrouwbaarheid en data-integriteit.';

  @override
  String get webGuestBannerText =>
      'Log in om verhalen en hoofdstukken over Codex te lezen.';

  @override
  String get storyPricingSettings => 'Instellingen voor verhaalprijzen';

  @override
  String get manageStory => 'Beheren';

  @override
  String get notificationsSeoDesc => 'Codex-meldingen en feedbackcentrum.';

  @override
  String get notificationsSubtitle =>
      'Activiteit in uw verhalen, leesinteracties en communityaankondigingen';

  @override
  String get markAllReadSuccess => 'Alle meldingen gemarkeerd als gelezen.';

  @override
  String get supportAndFeedback => 'Ondersteuning en feedback';

  @override
  String get noNotificationsYet => 'Nog geen meldingen.';

  @override
  String get contactCodexTeam => 'Neem contact op met het Codex-team';

  @override
  String get contactCodexTeamDesc =>
      'Deel uw feedback, functie-ideeën of technische problemen met ons.';

  @override
  String get feedbackSentSuccess =>
      'Uw feedback is succesvol verzonden. Bedankt!';

  @override
  String get loginToViewNotifications => 'Log in om uw meldingen te bekijken';

  @override
  String get leaderboardSeoDesc =>
      'Codex Leaderboard: topschrijvers, populaire werken en meest actieve lezers.';

  @override
  String get leaderboardSubtitle =>
      'Hoogste schrijvers, populaire werken en meest actieve lezers op Codex';

  @override
  String get metricReads => 'Leest';

  @override
  String get liste => 'Lijst';

  @override
  String get alinti => 'Citaat';

  @override
  String get kategorilerVeKanallar => 'Categorieën en kanalen';

  @override
  String get tartismaBaslatAciklama =>
      'Deel uw mening met de community, stel vragen of bespreek theorieën.';

  @override
  String get reklamKoduHtmlScript =>
      'Advertentiecode (HTML / Script / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'om snel te publiceren';

  @override
  String get gundemdekiKonular => 'Populaire onderwerpen';

  @override
  String get ilkTartismayiSenBaslat =>
      'Er zijn hier nog geen onderwerpen geopend. Wees de eerste die een discussie start!';

  @override
  String get etiketEkleHint =>
      'Voeg tags toe (bijvoorbeeld #fantasy, #characters)...';

  @override
  String get tartismaIcerigi => 'Discussie Inhoud';

  @override
  String get hikayeBagla => 'Verhaal bijvoegen';

  @override
  String get reklamKoduHint =>
      'Plak hier uw <script>...</script>- of <ins class=\'adsbygoogle\'>...</ins>-code';

  @override
  String get inceleDetay => 'Ontdek';

  @override
  String get sohbetlerdeAra => 'Zoeken in chats...';

  @override
  String get bannerBaslik => 'Bannertitel';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Maakt native- en scriptadvertentieplaatsingen op de website mogelijk.';

  @override
  String get saatOnce => 'uur geleden';

  @override
  String get lutfenBirBaslikGirin => 'Voer een titel in';

  @override
  String get sponsorlu => 'Gesponsord';

  @override
  String get sponsorluIcerik => 'Gesponsorde inhoud';

  @override
  String get gorsel => 'Afbeelding';

  @override
  String get kanallardaAra => 'Zoeken in kanalen...';

  @override
  String get sen => 'Jij';

  @override
  String get tartismaBasariylaOlusturuldu =>
      'Discussie succesvol gepubliceerd!';

  @override
  String get oku => 'Lees';

  @override
  String get tartismaIcerikHint =>
      'Wat zijn jouw gedachten? Schrijf hier details...';

  @override
  String get hikayeSec => 'Selecteer een verhaal';

  @override
  String get tartismaBasligiHint =>
      'Schrijf een boeiende titel die het hoofdonderwerp samenvat...';

  @override
  String get sponsorluIcerikAciklama =>
      'Samengestelde aanbevelingen en aankondigingen van uitgevers voor onze community.';

  @override
  String get baglantiPanoyaKopyalandi => 'Link gekopieerd naar klembord!';

  @override
  String get haftaninYazarlari => 'Schrijvers van de week';

  @override
  String get egik => 'Cursief';

  @override
  String get birHataOlustu => 'Er is een fout opgetreden';

  @override
  String get teoriVeInceleme => 'Theorie & recensie';

  @override
  String get yenile => 'Vernieuwen';

  @override
  String get gorselEkle => 'Afbeelding toevoegen';

  @override
  String get ayarlarBasariylaKaydedildi => 'Instellingen succesvol opgeslagen!';

  @override
  String get lutfenBirIcerikGirin => 'Voer de inhoud van de discussie in';

  @override
  String get yazarlarYukleniyor => 'Schrijvers laden...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Aangepaste sponsor-/promotiebannerinstellingen';

  @override
  String get sonucBulunamadi => 'Geen resultaten gevonden';

  @override
  String get ornekBannerAciklama =>
      'bijv.: Ontdek nu onze nieuwe fantasy-serie!';

  @override
  String get yeniBirTartismaBaslat => 'Start een nieuwe discussie';

  @override
  String get iptal => 'Annuleer';

  @override
  String get dakikaOnce => 'minuten geleden';

  @override
  String get mesajlar => 'Berichten';

  @override
  String get toplulukKurallariKisa =>
      'Gebruik respectvolle taal, waarschuw voor spoilers en respecteer het auteursrecht.';

  @override
  String get ornekBannerBaslik => 'bijvoorbeeld: Uitgelicht boek van de week';

  @override
  String get birKanalSecin => 'Selecteer een kanaal';

  @override
  String get reklamAyarlariniKaydet => 'Bewaar advertentie-instellingen';

  @override
  String get bannerHedefBaglanti => 'Bannerdoellink (URL)';

  @override
  String get kanallar => 'Kanalen';

  @override
  String get reklamlariEtkinlestir => 'Schakel advertenties in';

  @override
  String get tartismaBasligi => 'Discussietitel';

  @override
  String get kalin => 'Vet';

  @override
  String get hikayeAraHint => 'Titel van verhaal of auteur zoeken...';

  @override
  String get bagliHikaye => 'Bijgevoegd verhaal';

  @override
  String get yeniBirSohbetBaslatin =>
      'Zoek of gebruik de knop Nieuw bericht om te beginnen met chatten met een lezer of schrijver.';

  @override
  String get tartismayiYayinla => 'Discussie publiceren';

  @override
  String get profil => 'Profiel';

  @override
  String get yazarlikTavsiyesi => 'Advies schrijven';

  @override
  String get kod => 'Codeer';

  @override
  String get reklamYonetimi => 'Advertentiebeheer';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Deel uw gedachten, theorieën of vragen met de community...';

  @override
  String get reklamYonetimiAciklama =>
      'Configureer advertentie- en sponsorruimtes op de website.';

  @override
  String get toplulukKurallari => 'Gemeenschapsrichtlijnen';

  @override
  String get hikayeHakkinda => 'Over verhaal';

  @override
  String get bannerAciklama => 'Bannerbeschrijving';

  @override
  String get bannerGorselUrl => 'URL van bannerafbeelding';

  @override
  String get direktMesajlar => 'Directe berichten';

  @override
  String get kesfet => 'Ontdek';

  @override
  String get birSohbetSecin => 'Selecteer een chat';

  @override
  String get pulseSixtyLanguagesLiterature => 'Literatuur in 60 talen';

  @override
  String get pulseAudioStoriesAndNarration => 'Audioverhalen & Vertelling';

  @override
  String get pulseInteractiveAndCoAuthored => 'Interactief & Meerdere auteurs';

  @override
  String get pulseWriterAndReaderClubs => 'Schrijvers- & Lezersclubs';

  @override
  String get appleSignInAdminTitle => 'Inloggen met Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Optie \'Inloggen met Apple\' tonen of verbergen voor web- en mobiele gebruikers.';

  @override
  String get secureAuthNote =>
      'Veilig & versleuteld inloggen • Uw privacy is beschermd';

  @override
  String get kitapKulubu => 'Boekenclub';

  @override
  String get yazarlikTavsiyeleri => 'Schrijftips';

  @override
  String get karakterAnalizi => 'Karakteranalyse';

  @override
  String get evrenTasarimi => 'Wereldbouw';

  @override
  String get sesliHikayeler => 'Audioverhalen';

  @override
  String get codexUyesi => 'Codex-lid';

  @override
  String get tartisma => 'Discussie';

  @override
  String get tumAkis => 'Alle feeds';

  @override
  String get populerVeTrend => 'Populair & Trending';

  @override
  String get benimBasliklarim => 'Mijn onderwerpen';

  @override
  String get okur => 'Lezer';

  @override
  String get anladim => 'BEGREPEN';

  @override
  String get baglantiyiKopyala => 'Link kopiëren';

  @override
  String get tartisBaglantiKopyalandi =>
      'Discussielink gekopieerd naar klembord!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Weet je zeker dat je deze reactie wilt verwijderen?';

  @override
  String get yorumuSil => 'Reactie verwijderen';

  @override
  String get userProfileNotFoundDesc =>
      'Het gebruikersprofiel dat je zoekt bestaat niet of is verwijderd.';

  @override
  String get accountDeleted => 'Account verwijderd';

  @override
  String get accountDeletedDesc =>
      'Deze gebruiker heeft zijn account verwijderd of het account is niet meer actief.';

  @override
  String get yazaraAboneOl => 'Abonneren op auteur';

  @override
  String get jetonPaketleri => 'Muntenpakketten';

  @override
  String get codyBaglantisiKopyalandi =>
      'Cody\'s link gekopieerd naar klembord!';

  @override
  String get seckinIcerik => 'Premium inhoud';

  @override
  String get yazarProfilineGit => 'GA NAAR PROFIEL';

  @override
  String get kayitliKitaplar => 'Opgeslagen verhalen';

  @override
  String get kutuphanemdeAraHint => 'Zoeken in bibliotheek (titel, auteur)...';

  @override
  String get sonEklenenler => 'Onlangs toegevoegd';

  @override
  String get sonOkunanlar => 'Onlangs gelezen';

  @override
  String get dilVeBolge => 'Taal en regio';

  @override
  String get gorselIipucu => 'Afbeeldingstip';

  @override
  String get galeriyiAc => 'Galerij openen';

  @override
  String get versiyon => 'Versie';

  @override
  String get bugunKatildin => 'Vandaag lid geworden';

  @override
  String get bugunKatildi => 'Vandaag lid geworden';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Je bent nog op geen enkele auteur geabonneerd.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Je kunt je abonneren op je favoriete auteurs om hen te steunen.';

  @override
  String get toplamAbonelik => 'Totaal aantal abonnementen';

  @override
  String get sizeOzelAvantajlar => 'Jouw exclusieve voordelen:';

  @override
  String get bolumOkundu => 'hfdst. gelezen';

  @override
  String get kararSorusu => 'Beslissingsvraag';

  @override
  String get kararSorusuOrnek => 'bijv. Moet Sarah de deur opendoen?';

  @override
  String get henuzAbonenizBulunmuyor => 'Je hebt nog geen abonnees.';

  @override
  String get satinAlAction => 'KOPEN';

  @override
  String get tumunuSatinAl => 'Koop alle hoofdstukken';

  @override
  String get tumBolumleriTekSeferdeAc =>
      'Ontgrendel alle hoofdstukken tegelijk';

  @override
  String get tumBolumlerAcildi => 'Alle hoofdstukken ontgrendeld! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'Prijzen succesvol bijgewerkt! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Stel aangepaste hoofdstuk- en buldontgrendelingsprijzen in';

  @override
  String get yetersizBakiyeHata =>
      'Onvoldoende saldo of er is een fout opgetreden.';

  @override
  String get readAction => 'Lezen';

  @override
  String get inceleAction => 'Bekijken';

  @override
  String get yeniListeOlustur => 'Nieuwe lijst maken';

  @override
  String get koleksiyonOlusturuldu => 'Collectie gemaakt!';

  @override
  String get listeyiSil => 'Lijst verwijderen';

  @override
  String get listeSilindi => 'Lijst verwijderd.';

  @override
  String get inLibrary => 'In bibliotheek';

  @override
  String get addToLibrary => 'Toevoegen aan bibliotheek';

  @override
  String get harikaExclamation => 'Geweldig!';

  @override
  String get abonelereSunulanAvantajlar => 'Voordelen voor abonnees:';

  @override
  String get toplamAbone => 'Totaal aantal abonnees';

  @override
  String get communityNewsHeadline => 'Gemeenschapspuls';

  @override
  String get communityLiveBadge => 'LIVE';

  @override
  String communityUserJoined(String name) {
    return '$name is lid geworden van Codex! Welkom! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name heeft zijn/haar eerste boek gepubliceerd: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name heeft een nieuw verhaal gedeeld: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» is nu trending! 🔥';
  }

  @override
  String get communityJustNow => 'Zojuist';

  @override
  String get communityViewAction => 'Bekijk';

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
  String get exploreSubtitle => 'Ontdek verhalen, werelden en auteurs';

  @override
  String get popularGenres => 'Populaire genres';

  @override
  String get genresCountSuffix => 'Genres';

  @override
  String get curatedBadge => 'Geselecteerd';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'TREND';

  @override
  String get storyCountUnit => 'werken';

  @override
  String get codexOriginalBadge => 'CODEX ORIGINAL';

  @override
  String get newReleases => 'Nieuwe releases';

  @override
  String get popularAuthors => 'Populaire auteurs';

  @override
  String get anonymousUser => 'Anoniem';

  @override
  String get newBadge => 'NIEUW';

  @override
  String get chapterDecisionPoll => 'HOOFDSTUK-BESLISSINGSPEILING';

  @override
  String get pollClosed => 'Gesloten';

  @override
  String pollSubtitleDesc(int count) {
    return 'De auteur kan het volgende hoofdstuk baseren op de meeste stemmen • $count stemmen';
  }

  @override
  String pollVoteCount(int count) {
    return '$count stemmen';
  }

  @override
  String get endOfChapterPollTitle => 'Hoofdstuk-beslissingspeiling';

  @override
  String get addEndOfChapterPoll => 'Peiling aan hoofdstukeinde toevoegen';

  @override
  String get endOfChapterPollDesc =>
      'Lezers kunnen aan het einde van het hoofdstuk stemmen op verhaalkeuzes.';

  @override
  String get updateChapterAndPollDesc =>
      'Wijzigingen en peilingsinstellingen bijwerken.';

  @override
  String get pollBadge => 'Peiling';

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
