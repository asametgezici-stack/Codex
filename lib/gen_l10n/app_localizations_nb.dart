// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get appName => 'Codex';

  @override
  String get codyTitle => 'Codys';

  @override
  String get codySubtitle => 'Finn nye historier ved å sveipe';

  @override
  String get publish => 'Publiser';

  @override
  String get selectStoryOptional => '1. Velg historie (valgfritt)';

  @override
  String get noStoryNeeded =>
      'Du trenger ikke å koble innlegget ditt til en historie.';

  @override
  String get independentPost => 'Uavhengig post';

  @override
  String get selectColor => 'Velg Farge';

  @override
  String get sendMessage => 'Send som melding';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nJeg oppdaget denne flotte Cody på Codex-appen! ✨\nLast ned nå: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Lag Cody';

  @override
  String get livePreview => 'DIREKTE FORHÅNDSVISNING';

  @override
  String get quoteHint => 'Skriv et slående sitat her...';

  @override
  String get gradientPresets => 'Forhåndsinnstillinger for gradient';

  @override
  String get codySuccess => 'Cody ble lagt til! 🎉';

  @override
  String get codyEmpty => 'Ingen Codys ennå.';

  @override
  String get saved => 'Lagret';

  @override
  String get savedTeasersSubtitle => 'Dine lagrede innlegg';

  @override
  String get noSavedTeasers => 'Du har ikke lagret noen innlegg ennå.';

  @override
  String get readingList => 'LESELISTE';

  @override
  String get premiumMembership => 'Premium medlemskap';

  @override
  String get premiumBenefit => 'Ubegrenset lesing og skriving';

  @override
  String get readingHistory => 'Lese historie';

  @override
  String get coinStore => 'Myntbutikk';

  @override
  String get dayMode => 'Dagmodus';

  @override
  String get nightMode => 'Nattmodus';

  @override
  String get helpSupport => 'Hjelp og støtte';

  @override
  String get shareApp => 'Del appen';

  @override
  String get viewProfile => 'Se profil';

  @override
  String get shareAppText =>
      'Codex - Historielese- og skriveplattform\n\nOppdag tusenvis av historier, skriv dine egne!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Oppdag';

  @override
  String get noDiscoverContent => 'Ingen innhold å oppdage ennå.';

  @override
  String sharedTeaser(String title) {
    return 'Delte en Cody: $title';
  }

  @override
  String sentTo(String name) {
    return 'Sendt til $name';
  }

  @override
  String get sendToFriend => 'Send til venn';

  @override
  String get searchFriend => 'Søk etter venner...';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Avbryt';

  @override
  String get delete => 'Slett';

  @override
  String error(String errorMessage) {
    return 'Feil: $errorMessage';
  }

  @override
  String get loading => 'Laster inn...';

  @override
  String get trendingStories => 'Trendende historier 🔥';

  @override
  String get bestOfWeek => 'Ukens beste';

  @override
  String get bestOfWeekDesc => 'Mest lest denne uken';

  @override
  String get hiddenGems => 'Skjulte perler';

  @override
  String get hiddenGemsDesc => 'Venter på å bli oppdaget';

  @override
  String get shortAndSweet => 'Kort og søtt';

  @override
  String get shortAndSweetDesc => 'Historier du kan avslutte på én gang';

  @override
  String get featuredCollections => 'Utvalgte samlinger';

  @override
  String get freshAuthors => 'FRISKE FORFATTER 🌟';

  @override
  String get waitingToBeDiscovered => 'VENTER PÅ Å BLI OPPDAGET 💎';

  @override
  String get whatsYourMood => 'Hva er humøret ditt?';

  @override
  String get moodSad => 'Trist';

  @override
  String get moodExciting => 'Spennende';

  @override
  String get moodRomantic => 'Romantisk';

  @override
  String get moodScary => 'Skremmende';

  @override
  String get moodRelaxing => 'Avslappende';

  @override
  String get moodMysterious => 'Mystisk';

  @override
  String get moodFunny => 'Morsomt';

  @override
  String get processing => 'Behandler...';

  @override
  String get save => 'Lagre';

  @override
  String get update => 'Oppdater';

  @override
  String get add => 'Legg til';

  @override
  String get close => 'Lukk';

  @override
  String get send => 'Send';

  @override
  String get share => 'Del';

  @override
  String get message => 'Melding';

  @override
  String get linkCopied => 'Linken er kopiert til utklippstavlen';

  @override
  String get edit => 'Rediger';

  @override
  String get remove => 'Fjern';

  @override
  String get unknown => 'Ukjent';

  @override
  String get status => 'Status';

  @override
  String get reject => 'Avvis';

  @override
  String get pay => 'Betal';

  @override
  String get price => 'Pris';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nei';

  @override
  String get all => 'Alle';

  @override
  String loginFailed(String error) {
    return 'Pålogging mislyktes: $error';
  }

  @override
  String generalError(String message) {
    return 'Generell feil: $message';
  }

  @override
  String get googleUser => 'Google-bruker';

  @override
  String get defaultBioReader => 'Hei, jeg er en ny leser!';

  @override
  String get defaultBioWriter => 'Hei, jeg er ny forfatter!';

  @override
  String get fillAllFields => 'Vennligst fyll ut alle feltene.';

  @override
  String get ageRestrictionError =>
      'Du må være minst 13 år for å bruke denne appen.';

  @override
  String get unknownError => 'Det oppsto en feil, prøv igjen.';

  @override
  String get login => 'Logg inn';

  @override
  String get signup => 'Registrer deg';

  @override
  String get email => 'E-post';

  @override
  String get invalidEmail => 'Du skrev inn en ugyldig e-postadresse.';

  @override
  String get username => 'Brukernavn';

  @override
  String get usernameHint => 'Eks: bokorm';

  @override
  String get usernameLengthError => 'Minst 4 tegn.';

  @override
  String get usernameSpaceError => 'Kan ikke inneholde mellomrom.';

  @override
  String get password => 'Passord';

  @override
  String get passwordLengthError => 'Minst 6 tegn.';

  @override
  String get gender => 'Kjønn';

  @override
  String get female => 'Kvinne';

  @override
  String get male => 'Mann';

  @override
  String get preferNotToSay => 'Foretrekker å ikke si';

  @override
  String get birthDate => 'Fødselsdato';

  @override
  String get select => 'Velg';

  @override
  String get or => 'eller';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Har du ikke en konto? Registrer deg';

  @override
  String get haveAccountLogin => 'Har du allerede en konto? Logg inn';

  @override
  String get oneLastStep => 'Et siste skritt! 🎉';

  @override
  String get completeInfoToContinue =>
      'Fyll ut informasjonen din for å fortsette.';

  @override
  String get chooseUsername => 'Velg Brukernavn';

  @override
  String get completeRegistration => 'Fullfør registrering';

  @override
  String get loginNeededTitle => 'Innlogging kreves';

  @override
  String get loginNeededSubtitle =>
      'Du må logge på for å utføre denne handlingen.';

  @override
  String get signInWithGoogle => 'Logg på med Google';

  @override
  String get signInWithApple => 'Logg på med Apple';

  @override
  String get otherLoginOptions => 'Andre påloggingsalternativer';

  @override
  String get writerPortal => 'SKRIVERENS PORTAL';

  @override
  String get continuingStories => 'PÅGÅENDE';

  @override
  String get completedStories => 'FERDIG';

  @override
  String get saving => 'SPARER...';

  @override
  String get storyPublished => 'HISTORIE PUBLISERT!';

  @override
  String get draftCreated => 'UTKAST LAGET!';

  @override
  String get writeNewStory => 'SKRIV NY HISTORIE';

  @override
  String get noCompletedStories => 'Du har ingen ferdige historier ennå.';

  @override
  String get noStoriesYet => 'Du har ingen historier ennå.';

  @override
  String get untitled => 'UTEN TITTEL';

  @override
  String get draft => 'UTKAST';

  @override
  String get createNewStory => 'LAG NY HISTORIE';

  @override
  String get create => 'SKAP';

  @override
  String get selectCover => 'VELG DEKSEL';

  @override
  String get storyTitleLabel => 'HISTORIETITEL';

  @override
  String get categoriesLabel => 'KATEGORIER (VELG KUN 1)';

  @override
  String get selectCategory => 'VELG KATEGORI';

  @override
  String get selectCategorySingle => 'VELG KATEGORI (KUN 1)';

  @override
  String get heroes => 'HELTER';

  @override
  String get addCharacterName => 'LEGG TIL KARAKTERNAVN';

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
      'Skriv en intro eller et sammendrag som fenger leserne...';

  @override
  String get addTagHint => 'Legg til tag (trykk på Enter)';

  @override
  String get copyrights => 'OPPHAVSRETTIGHETER';

  @override
  String get copyrightType => 'COPYRIGHT TYPE';

  @override
  String get allRightsReserved => 'Alle rettigheter reservert';

  @override
  String get allRightsReservedDesc =>
      'Forfatteren eier alle rettigheter til dette verket. Ingen del av den kan reproduseres uten tillatelse.';

  @override
  String get publicDomain => 'Offentlig domene';

  @override
  String get publicDomainDesc =>
      'Dette verket er fritt for opphavsrettsbegrensninger. Alle kan bruke, endre og distribuere den.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (attribusjon)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Andre kan dele og tilpasse dette arbeidet så lenge de gir passende kreditt til forfatteren.';

  @override
  String get creativeCommonsNonCommercial =>
      'Creative Commons (ikke-kommersiell)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Andre kan dele og tilpasse dette arbeidet kun til ikke-kommersielle formål, med kreditt.';

  @override
  String get copyrightAccept =>
      'Jeg har lest opphavsrettsreglene og godtar at historien min er original.';

  @override
  String get aiRequirementWarning =>
      'Vennligst skriv inn tittel, kategori og minst ett tegn for AI.';

  @override
  String get aiGenerating => 'AI skriver historieintroen... 🤖';

  @override
  String get introCreated => 'Intro opprettet! ✨';

  @override
  String get aiNoResponse => 'AI kunne ikke svare.';

  @override
  String get draftManagement => 'UTKAST TIL STYRING';

  @override
  String get published => 'PUBLISERT';

  @override
  String get completed => 'FERDIG';

  @override
  String get storyCompletedMsg =>
      'Historien vil bli merket som FERDIG.\nDette viser at historien er ferdig og ingen nye kapitler vil komme.\n\nHistorien flyttes til \"Fullført\"-fanen.';

  @override
  String get storyContinuingMsg =>
      'Historien vil bli merket som PÅGÅENDE og flyttet til \'Pågående\'-fanen.';

  @override
  String get completeStoryQuestion => 'Komplett historie?';

  @override
  String get continueStoryQuestion => 'Vil du fortsette historien?';

  @override
  String get storyCompletedSuccess => 'Historien fullført! 🎉';

  @override
  String get storyReactivated => 'Historien reaktivert.';

  @override
  String get editStoryDetails => 'Rediger historiedetaljer';

  @override
  String get isStoryPaidQuestion => 'Vil denne historien bli betalt?';

  @override
  String get publishing => 'Publiserer...';

  @override
  String get storyPublishedSuccess => 'Historie publisert!';

  @override
  String get chapterUpdated => 'Kapittel oppdatert!';

  @override
  String get chapterAdded => 'Kapittel lagt til';

  @override
  String get wordCountBonus => '🌟 1000+ ord! Opptjente poeng.';

  @override
  String get chapterDeleted => 'Kapittel slettet.';

  @override
  String get deleteStoryQuestion => 'SLETTE HISTORIE?';

  @override
  String get deleteStoryWarning =>
      'Denne handlingen kan ikke angres.\n\n- Historien vil bli slettet fra databasen.\n- Alle kapitler vil bli slettet.\n– Den blir fjernet fra lesernes biblioteker.\n\nEr du sikker?';

  @override
  String get yesDelete => 'Ja, Slett';

  @override
  String get generalStats => 'GENERELL STATISTIKK';

  @override
  String get totalWords => 'TOTALT ORD';

  @override
  String get totalComments => 'TOTALT KOMMENTARER';

  @override
  String get totalLikes => 'TOTALT LIKES';

  @override
  String get readDuration => 'LES VARIGHET';

  @override
  String get chapterInteractionAnalysis => 'KAPITTEL INTERAKSJONSANALYSE';

  @override
  String get mostRatedChapter => 'MEST VURDERT KAPITTEL';

  @override
  String get mostCommentedChapter => 'MEST KOMMENTERT KAPITTEL';

  @override
  String get scopeAnalysis => 'OMFANGSANALYSE';

  @override
  String get longestChapter => 'LENGSTE KAPITTEL';

  @override
  String get shortestChapter => 'KORTESTE KAPITTEL';

  @override
  String get noData => 'Ingen data';

  @override
  String get noChaptersAdded => 'INGEN KAPITLER LEGGES ENNÅ.';

  @override
  String get scheduled => 'PLANLAGT';

  @override
  String get publishToAddChapters =>
      'PUBLISER HISTORIE FØRST FOR Å LEGGE TIL KAPITTEL.';

  @override
  String get writeNewChapter => 'SKRIV NYTT KAPITTEL';

  @override
  String get untitledChapter => 'Kapittel uten tittel';

  @override
  String get editorLoadError => 'Feil ved innlasting av editor';

  @override
  String get chapterUpper => 'KAPITTEL';

  @override
  String get aiWriterAssistant => '✨ AI Writer Assistant';

  @override
  String get continueStory => 'Fortsett historien';

  @override
  String get aiContinueDesc => 'Analyserer tidligere kapitler og fortsetter.';

  @override
  String get createDraftScene => 'Lag utkast / scene';

  @override
  String get aiDraftDesc => 'Gi emne og karakterer, generer scene.';

  @override
  String get fixGrammar => 'Fiks grammatikk og flyt';

  @override
  String get aiFixDesc => 'Redigerer gjeldende tekst.';

  @override
  String get sceneCreator => 'Sceneskaper';

  @override
  String get sceneTopic => 'Scene Emne / Event';

  @override
  String get sceneTopicHint => 'Eks: Ahmed finner en gammel kiste...';

  @override
  String get sceneCharacters => 'Karakterer i scene';

  @override
  String get sceneCharactersHint => 'Eks: Ahmed, Ayse...';

  @override
  String get aiReadingHistory => 'Leser tidligere kapitler og fortsetter... 📖';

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
  String get aiThinking => 'AI tenker... 🤖';

  @override
  String get added => 'Lagt til';

  @override
  String get aiResults => 'AI-resultater';

  @override
  String get publishingOptions => 'Publiseringsalternativer';

  @override
  String get publishNow => 'Publiser nå';

  @override
  String get publishNowDesc => 'Kapittelet blir synlig umiddelbart.';

  @override
  String get schedulePublish => 'Planlegg publisering';

  @override
  String get schedulePublishDesc => 'Rull for å velge dato og klokkeslett.';

  @override
  String get selectDate => 'Velg Dato';

  @override
  String get deleteChapter => 'Slett kapittel';

  @override
  String get deleteChapterConfirm =>
      'Er du sikker på at du vil slette dette kapittelet?';

  @override
  String get draftSaved => 'Utkast lagret.';

  @override
  String get editChapter => 'Rediger kapittel';

  @override
  String get newChapter => 'Nytt kapittel';

  @override
  String get chapterTitleLabel => 'Kapitteltittel';

  @override
  String wordCount(int count) {
    return '$count Ord';
  }

  @override
  String get attention => 'OBS!';

  @override
  String get seederWarning =>
      'Dette vil legge til 50 brukere og hundrevis av historier til databasen. Fortsette?';

  @override
  String get seederSuccess => 'Testdata ble opprettet!';

  @override
  String get fixingData => 'Retter data... Vennligst vent.';

  @override
  String get dataFixed => 'Data fikset vellykket! Du kan søke nå.';

  @override
  String get logoUpdated => 'LOGO OPPDATERT!';

  @override
  String get logoReset => 'RESET TIL STANDARD LOGO.';

  @override
  String get paymentSuccess => 'BETALING LYKKES.';

  @override
  String get requestRejected => 'FORESPØRSEL AVSATT';

  @override
  String get userVerified => 'BRUKERVERIFISERT! BLÅ FATS GITT.';

  @override
  String get featuredLimitError =>
      'DU KAN BARE LEGG TIL 5 BØKER TIL UTVISNING.';

  @override
  String get addedToFeatured => 'BOK LAGT TIL I UTSTILLING!';

  @override
  String get removedFromFeatured => 'BOK FJERNET FRA SHOWCASE!';

  @override
  String get addNewPackage => 'LEGG TIL NY PAKKE';

  @override
  String get editPackage => 'REDIGER PAKKE';

  @override
  String get coinAmountHint => 'MYNTBELØP (EX: 100)';

  @override
  String get priceHint => 'PRIS (TL) (EX: 39,99)';

  @override
  String get deleteConfirmation => 'Slett bekreftelse';

  @override
  String get packageDeleteWarning =>
      'DENNE PAKKEN VIL BLI FJERNET FRA BUTIKKEN.';

  @override
  String get adminPanel => 'ADMIN PANEL';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get sales => 'SALG';

  @override
  String get payments => 'BETALINGER';

  @override
  String get approvals => 'GODKJENNINGER';

  @override
  String get store => 'BUTIKK';

  @override
  String get showcase => 'UTSTILLING';

  @override
  String get settings => 'INNSTILLINGER';

  @override
  String get generalStatus => 'GENERELL STATUS';

  @override
  String get totalRevenue => 'TOTALINNTEKTER';

  @override
  String get totalExpense => 'SAMLE UTGIFTER';

  @override
  String get netProfit => 'NETTO RESULTAT';

  @override
  String get totalSales => 'TOTALT SALG';

  @override
  String get paidRequests => 'BETALTE FORESPØRSEL';

  @override
  String get databaseTools => 'DATABASEVERKTØY';

  @override
  String get createTestData => 'LAG TESTDATA (50 BRUKERE)';

  @override
  String get fixData => 'FIKSE EKSISTERENDE DATA (Legg til søkeord)';

  @override
  String get searchNameOrEmail => 'SØK NAVN ELLER E-POST';

  @override
  String get noRecordFound => 'INGEN REKORD FUNNET.';

  @override
  String get noRequests => 'INGEN APPELLER.';

  @override
  String get noPendingRequests => 'INGEN VENTENDE ANKER.';

  @override
  String get noEmail => 'INGEN E-POST';

  @override
  String get noPackagesAdd => 'INGEN PAKKER. LEGG TIL (+)';

  @override
  String get codexCoin => 'CODEX MYNT';

  @override
  String get searchBookTitle => 'SØK BOKTITEL...';

  @override
  String get bookNotFound => 'BOKKEN FINNER IKKE.';

  @override
  String showcaseNumber(int number) {
    return 'Utstillingsnummer: $number';
  }

  @override
  String get addToShowcase => 'LEGG TIL I UTVISNING';

  @override
  String get full5of5 => 'FULL (5/5)';

  @override
  String get appearanceLogo => 'UTSEENDE OG LOGO';

  @override
  String get currentLogo => 'GJELDENDE LOGO';

  @override
  String get uploadLogo => 'LAST OPP LOGO';

  @override
  String get resetToDefault => 'RESET TIL STANDARD';

  @override
  String logoSize(int size) {
    return 'LOGO STØRRELSE: ${size}px';
  }

  @override
  String get themeColors => 'TEMA FARGER';

  @override
  String get primaryColor => 'Primærfarge';

  @override
  String get backgroundColor => 'BAKGRUNNSFARGE';

  @override
  String get pickColor => 'Velg farge';

  @override
  String get editorsChoice => 'REDAKTØRENS VALG';

  @override
  String get readNow => 'LES NÅ';

  @override
  String get storiesOfTheDay => 'DAGENS HISTORIER 📅';

  @override
  String get completedStoriesSection => 'FULLFØRTE HISTORIER ✅';

  @override
  String get codexPicks => 'CODEX PICKS ✨';

  @override
  String get immersiveStories => 'OPPLYSENDE HISTORIER 😲';

  @override
  String get codexOriginals => 'CODEX ORIGINALER';

  @override
  String get popularTrend => 'POPULÆR OG TRENDENDE';

  @override
  String get browseCategories => 'Browse gjennom KATEGORIER';

  @override
  String get homeTab => 'Hjem';

  @override
  String get exploreTab => 'UTFORSK';

  @override
  String get writeTab => 'Skriv';

  @override
  String get libraryTab => 'BIBLIOTEK';

  @override
  String get profileTab => 'PROFIL';

  @override
  String get codexAiEnabled => 'CODEX AI AKTIVERT';

  @override
  String get aiRequirementTitle => '💡 Systemkrav';

  @override
  String get aiRequirementBody =>
      'Codex AI er en høyytelses intelligens som tillater sanntidsinteraksjon med historiekarakterer. For den beste opplevelsen anbefaler vi følgende spesifikasjoner:';

  @override
  String get aiWarningRisk =>
      '⚠️ Advarsel: Enheter under kravene kan oppleve etterslep eller uventede krasj.';

  @override
  String get aiMinRam => '• Minimum 4 GB RAM (6 GB+ anbefales)';

  @override
  String get aiGpuRequired => '• GPU med OpenCL-støtte';

  @override
  String get startAiChat => 'Start AI Chat';

  @override
  String get writersOfWeek => 'UKENS SKRIVER';

  @override
  String get mostActive => 'MEST AKTIVE';

  @override
  String get continueReading => 'FORTSETT LESING';

  @override
  String get whereYouLeftOff => 'Der du slapp';

  @override
  String get noStories => 'Ingen historier ennå.';

  @override
  String get writersFlow => 'Writers\' Flow';

  @override
  String get storyDownloading => 'Historien laster ned...';

  @override
  String get downloadComplete => 'Nedlasting fullført!';

  @override
  String get deleteConfirmationTitle => 'Vil du slette?';

  @override
  String get deleteConfirmationBody =>
      'Denne historien vil bli slettet fra enheten din.';

  @override
  String get downloadsDeleted => 'Nedlastinger slettet.';

  @override
  String get addedToLibrary => 'Lagt til biblioteket!';

  @override
  String get removedFromLibrary => 'Fjernet fra biblioteket.';

  @override
  String get offlineWarning => 'Ingen internett og historie ikke lastet ned.';

  @override
  String get offlineSelectChapter => 'Frakoblet modus: Velg et kapittel.';

  @override
  String get noChapters => 'Ingen kapitler ennå.';

  @override
  String get chapter => 'Kapittel';

  @override
  String get chapters => 'Kapitler';

  @override
  String get chapterNotDownloaded => 'Dette kapittelet er ikke lastet ned!';

  @override
  String get lockedChapter => 'Låst kapittel';

  @override
  String get lockedContentWarning =>
      'Dette er et Codex Original-innhold. Du må låse opp for å lese.';

  @override
  String get unlock => 'Lås opp';

  @override
  String get unlockCost => 'Pris: 5 mynter';

  @override
  String get chapterUnlockedEnjoy => 'Kapittel ulåst! Nyte.';

  @override
  String get insufficientCoins => 'Ikke nok mynter';

  @override
  String get insufficientCoinsBody =>
      'Du har ikke nok balanse. Gå til butikken?';

  @override
  String get goToStore => 'Gå til Store';

  @override
  String get tipSent => 'Tips sendt!';

  @override
  String get supportAuthor => 'Støtteforfatter';

  @override
  String get supportAuthorBody =>
      'Hvis du likte denne historien, kan du sende mynter for å støtte forfatteren.';

  @override
  String get likes => 'Liker';

  @override
  String get comments => 'Kommentarer';

  @override
  String get views => 'visninger';

  @override
  String get readingTime => 'min lest';

  @override
  String get offlineMode => 'Frakoblet modus';

  @override
  String get storyDownloadedOfflineMsg =>
      'Denne historien er lastet ned. Du kan begynne å lese.';

  @override
  String get deleteOfflineData => 'Slett historie (frakoblet data)';

  @override
  String get noInternetOrStoryNotFound =>
      'Ingen internett eller historie ble ikke funnet.';

  @override
  String get author => 'Forfatter';

  @override
  String get noSummary => 'Ingen oppsummering.';

  @override
  String get summary => 'Sammendrag';

  @override
  String get characters => 'Helter';

  @override
  String get adultWarning => 'VOKSEN (18+)';

  @override
  String get general => 'Generelt';

  @override
  String get copyrightUnknown => 'Copyright Ukjent';

  @override
  String get startReading => 'Begynn å lese';

  @override
  String get youMayAlsoLike => 'Du kan også like';

  @override
  String get cost5Coins => 'Pris: 5 mynter';

  @override
  String get chapterUnlockedMsg => 'Kapittel ulåst! Nyte.';

  @override
  String get tipSentMsg => 'Tips sendt!';

  @override
  String get downloadCompleteMsg => 'Nedlasting fullført!';

  @override
  String get insufficientBalance => 'UTILSTREKKELIG BALANSE';

  @override
  String get tipSentSuccess => 'TIPS SENDT! 🎉';

  @override
  String get chapterLockedTitle => 'Kapittel låst';

  @override
  String get chapterLockedDesc =>
      'Du må låse opp dette Codex Original-kapittelet for å lese.';

  @override
  String get unlockWith5Coins => 'Lås opp med 5 mynter';

  @override
  String get addInlineComment => 'Legg til innebygd kommentar';

  @override
  String get commentedText => 'Kommentert tekst:';

  @override
  String get yourComment => 'Din kommentar:';

  @override
  String get writeYourOpinion => 'Skriv din mening...';

  @override
  String get saveComment => 'Lagre kommentar';

  @override
  String get inlineCommentSaved => 'Innebygd kommentar lagret!';

  @override
  String get chapterComments => 'Kapittelkommentarer';

  @override
  String get inlineComments => 'Innebygde kommentarer';

  @override
  String get beFirstToComment => 'Vær den første til å kommentere!';

  @override
  String get noInlineComments =>
      'Ingen innebygde kommentarer ennå. Velg tekst for å legge til en!';

  @override
  String get writeChapterComment => 'Skriv din kommentar...';

  @override
  String get commentSent => 'Kommentar sendt!';

  @override
  String get appearanceSettings => 'Utseendeinnstillinger';

  @override
  String get theme => 'Tema';

  @override
  String get dayTheme => 'dag';

  @override
  String get sepiaTheme => 'Sepia';

  @override
  String get nightTheme => 'Natt';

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
  String get supportWriterTitle => 'STØTTE FORSKRIFTER 🎁';

  @override
  String get supportWriterDesc => 'Send mynter for å takke forfatteren.';

  @override
  String get editProfile => 'REDIGER PROFIL';

  @override
  String get setProfilePic => 'Angi profilbilde';

  @override
  String get setCoverPic => 'Sett forsidebilde';

  @override
  String get usernameError =>
      'Brukernavnet må bestå av minst 4 tegn og ingen mellomrom.';

  @override
  String get basicInfo => 'GRUNNLEGGENDE INFO';

  @override
  String get displayName => 'DISPLAY NAME';

  @override
  String get usernameLabel => 'BRUKERNAVN';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'DETALJER';

  @override
  String get location => 'BELIGGENHET';

  @override
  String get birthDateLabel => 'FØDSELSDATO (DD-MM-ÅÅÅÅ)';

  @override
  String get writingStyle => 'Skrivestil';

  @override
  String get website => 'NETTSTED';

  @override
  String get favGenre => 'Favoritt sjanger';

  @override
  String get updateFullStory => 'Oppdater hele historien';

  @override
  String get updated => 'Oppdatert!';

  @override
  String get writerWallet => 'Writer Wallet 💰';

  @override
  String get pleaseLogin => 'Vennligst logg inn.';

  @override
  String get walletNotFound => 'Lommebokdata ble ikke funnet.';

  @override
  String get activateWallet => 'Aktiver Wallet';

  @override
  String get totalEarnings => 'Samlet inntjening';

  @override
  String get earned => 'Opptjent';

  @override
  String get commission => 'kommisjon';

  @override
  String get net => 'netto';

  @override
  String get withdrawMoney => 'Ta ut penger';

  @override
  String get lastTransactions => 'Siste transaksjoner';

  @override
  String get noTransactions => 'Ingen transaksjoner ennå.';

  @override
  String get boughtChapter => 'kjøpte et kapittel';

  @override
  String get withdrawalRequest => 'Uttaksforespørsel';

  @override
  String withdrawableAmount(double amount) {
    return 'Uttakbart: $amount ₺';
  }

  @override
  String get fullName => 'Fullt navn';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Beløp (TL)';

  @override
  String get submitRequest => 'Send inn forespørsel';

  @override
  String get requestReceived => 'Uttaksforespørsel mottatt!';

  @override
  String get newFollower => 'Ny følger 🎉';

  @override
  String get startedFollowingYou => 'begynte å følge deg!';

  @override
  String get unfollow => 'AVFØLG';

  @override
  String get follow => 'Følg';

  @override
  String get weeklyRank => 'UKELIG RANK';

  @override
  String youAreRanked(int rank) {
    return 'DU ER RANKERT #$rank';
  }

  @override
  String get readingStats => 'LESE STATISTIKK';

  @override
  String get words => 'ORD';

  @override
  String get books => 'BØKER';

  @override
  String get points => 'POENG';

  @override
  String get streak => 'STREAK';

  @override
  String get badgeCollection => 'MERKESAMLING';

  @override
  String get favGenres => 'FAVORITT SJANGERE';

  @override
  String get viewTable => 'SE TABELL';

  @override
  String get stories => 'HISTORIER';

  @override
  String get boards => 'BRETT';

  @override
  String get achievements => 'PRESTASJONER';

  @override
  String get about => 'OM';

  @override
  String get addNewPhoto => 'LEGG TIL NYTT FOTO';

  @override
  String get uploading => 'Laster opp ...';

  @override
  String get boardEmpty => 'BRETT TOM';

  @override
  String get sharePhoto => 'DEL FOTO';

  @override
  String get writeDescription => 'Skriv beskrivelse...';

  @override
  String get fastUploadStarted => 'Rask opplasting startet...';

  @override
  String get success => 'SUKSESS!';

  @override
  String get deletePhotoWarning =>
      'Dette bildet vil bli permanent slettet fra tavlen.';

  @override
  String get photoDeleted => 'Bildet er slettet.';

  @override
  String get wordHunter => 'ORDJEGER';

  @override
  String get chapterBeast => 'KAPITTEL DYRET';

  @override
  String get masterWriter => 'MESTERSKRIFTVER';

  @override
  String get wordWizard => 'WORD WIZARD';

  @override
  String get commentator => 'KOMMENTATOR';

  @override
  String get critic => 'KRITIKKER';

  @override
  String get phenomenon => 'FENOMEN';

  @override
  String get explorer => 'UPPLORER';

  @override
  String get streakCatcher => 'STREAKFANGER';

  @override
  String get librarian => 'BIBLIOTEKAR';

  @override
  String noStoriesInCat(String category) {
    return 'Ingen historier i \'$category\'.';
  }

  @override
  String get messages => 'Meldinger';

  @override
  String get noMessagesYet => 'Ingen meldinger ennå.';

  @override
  String get searchUser => 'Søk etter bruker...';

  @override
  String get userNotFound => 'Bruker ikke funnet';

  @override
  String get noChatHistory => 'Ingen historie. Si hei! 👋';

  @override
  String get photoMessage => '📷 Bilde';

  @override
  String get writeMessage => 'Skriv melding...';

  @override
  String get rooms => 'Rom';

  @override
  String get pinnedMessages => 'Festede meldinger';

  @override
  String slowModeHint(int count) {
    return 'Sakte modus aktiv (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Melding i $roomName...';
  }

  @override
  String get searchMessagesHint => 'Søk i meldinger...';

  @override
  String get channelType => 'Kanaltype';

  @override
  String get generalChannel => 'Generelt (alle kan poste)';

  @override
  String get announcementChannel => 'Kunngjøringskanal';

  @override
  String get onlyAdminsCanPost => 'Bare administratorer kan legge ut innlegg.';

  @override
  String get channelName => 'Kanalnavn';

  @override
  String get readingBuddy => 'Lesekompis';

  @override
  String get matchModeClosed => 'Match-modus lukket';

  @override
  String get matchModeDesc =>
      'Aktiver matchsystem for å møte folk som leser de samme bøkene som deg.\n\nDine bilder og interesser vil fungere som kortet ditt.';

  @override
  String get startMatching => 'Start matching';

  @override
  String get whoAreYouLookingFor => 'Hvem leter du etter?';

  @override
  String get everyone => 'Alle sammen';

  @override
  String get matchFound => '🔥 KAMP FANT!';

  @override
  String matchedWith(String name) {
    return 'Du matchet med $name!';
  }

  @override
  String get startChattingDesc =>
      'Du kan begynne å chatte på meldingsskjermen.';

  @override
  String get keepSwiping => 'Fortsett å sveipe';

  @override
  String get writeMessageBtn => 'Skriv melding';

  @override
  String get noOneLeft => 'Ingen kamper igjen foreløpig.';

  @override
  String noOneInCat(String category) {
    return 'Ingen funnet i $category.';
  }

  @override
  String get resetHistoryRetry => 'Tilbakestill historikk og prøv på nytt';

  @override
  String get sameBookReason => 'Leser samme bok 📖';

  @override
  String get commonInterestsReason => 'Felles interesser 🎭';

  @override
  String get discoverNewReason => 'Oppdag noen nye 👋';

  @override
  String get myLibrary => 'MITT BIBLIOTEK';

  @override
  String get downloads => 'NEDLASTNINGER';

  @override
  String get libraryEmpty =>
      'Biblioteket er tomt.\nLegg til historier fra Utforsk!';

  @override
  String get downloadsEmpty =>
      'Ingen nedlastinger.\nDu kan laste ned fra historiedetaljer.';

  @override
  String get deletingAllNotifications => 'Sletter alle varsler ...';

  @override
  String get noNotificationsToDelete => 'Ingen varsler å slette.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count varsler slettet.';
  }

  @override
  String deleteError(String error) {
    return 'Feil ved sletting: $error';
  }

  @override
  String get notifications => 'Varsler';

  @override
  String get deleteAllConfirm => 'Slett alle';

  @override
  String get deleteAllWarning => 'Alle varsler vil bli slettet. Er du sikker?';

  @override
  String get profileInfoMissing =>
      'Profilinformasjon mangler. Meldingsregistreringsfeil.';

  @override
  String get noNotifications => 'Ingen varsler ennå.';

  @override
  String get newChapterPrefix => 'Nytt kapittel:';

  @override
  String get newInlineCommentTitle => 'Ny innebygd kommentar 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name kommenterte valget ditt.';
  }

  @override
  String get deleteAccountWarning =>
      'Hvis du logger på innen 30 dager, kan du gjenopprette kontoen din.\nEtter 30 dager vil alle data bli SLETTET PERMANENT.';

  @override
  String get continueBtn => 'FORTSETT';

  @override
  String get securityCheck => 'SIKKERHETSKONTROLL';

  @override
  String get enterPasswordConfirm =>
      'Vennligst skriv inn passord for å bekrefte.';

  @override
  String get verificationRequest => 'FORESPØRSEL FOR VERIFIKASJON';

  @override
  String get verificationRequestDesc =>
      'Bekrefter du at kontoen din er original og bemerkelsesverdig?\n\nEn forespørsel vil bli opprettet i administrasjonspanelet.';

  @override
  String get submitApplication => 'SEND SØKNAD';

  @override
  String get applicationSent => 'Søknad sendt!';

  @override
  String get verifiedAccount => 'VERIFISERT KONTO';

  @override
  String get applicationUnderReview => 'SØKNAD UNDER VURDERING';

  @override
  String get requestVerification => 'BE VERIFIKASJON';

  @override
  String get account => 'KONTO';

  @override
  String get logout => 'LOGG UT';

  @override
  String get codexStore => 'Codex Store 💎';

  @override
  String get webPaymentNotSupported => 'Nettbetaling støttes ikke';

  @override
  String get useMobileForCoins =>
      'Bruk mobilappen vår for å kjøpe mynter eller se annonser.';

  @override
  String get paymentFailed => 'Betaling mislyktes.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Suksess! $amount Mynter lastet.';
  }

  @override
  String get freeCoin => 'Gratis mynt';

  @override
  String get watchAdEarnCoin => 'Se annonse, tjen 1 mynt!';

  @override
  String get watch => 'SE';

  @override
  String get googlePlayPackages => 'Google Play-pakker';

  @override
  String get appStorePackages => 'App Store-pakker';

  @override
  String get productNotFound => 'Produktet ble ikke funnet.';

  @override
  String get storeConnectionFailed => 'Butikktilkobling mislyktes.';

  @override
  String get leaderboard => 'Leaderboard 🏆';

  @override
  String get metricWord => 'Word';

  @override
  String get metricRating => 'Vurdering';

  @override
  String get metricFollower => 'Følger';

  @override
  String shareImageText(String url) {
    return 'Sjekk dette ut på Codex-appen: $url';
  }

  @override
  String get ended => 'AVSLUTTET';

  @override
  String get continueReadingBtn => 'Fortsett å lese';

  @override
  String get newMatchGreeting => 'Det er en kamp! Si hei 👋';

  @override
  String get ongoing => 'Pågående';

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
  String get createStoryTitle => 'Lag historie';

  @override
  String get createButton => 'Opprett';

  @override
  String get coverSelect => 'Velg Cover';

  @override
  String get pickCategory => 'Velg kategori';

  @override
  String get addCharacterLabel => 'Legg til tegn';

  @override
  String get targetAudienceLabel => 'Målgruppe';

  @override
  String get descriptionIntroLabel => 'Intro / beskrivelse';

  @override
  String get aiIntroButton => 'Skriv intro med AI';

  @override
  String get introHint => 'Introduser historien din kort...';

  @override
  String get addTagLabel => 'Legg til tag';

  @override
  String get copyrightsLabel => 'Opphavsrett';

  @override
  String get copyrightTypeLabel => 'Copyright Type';

  @override
  String get copyrightAcceptLabel => 'Jeg aksepterer opphavsrett og regler.';

  @override
  String get searchHint => 'Søk i bok, emne eller tag...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Søk i $categoryName...';
  }

  @override
  String get works => 'Fungerer';

  @override
  String get woman => 'Kvinne';

  @override
  String get man => 'Mann';

  @override
  String get startChatting => 'Begynn å chatte';

  @override
  String get matchScreenTitle => 'Match skjerm';

  @override
  String get filter => 'Filter';

  @override
  String get noMatchesLeft => 'Ingen treff igjen';

  @override
  String noMatchesFilter(String gender) {
    return 'Ingen treff i $gender';
  }

  @override
  String get resetHistory => 'Tilbakestill historikk';

  @override
  String get notSpecified => 'Ikke spesifisert';

  @override
  String get catAction => 'Handling';

  @override
  String get catSciFi => 'Sci-Fi';

  @override
  String get catDystopia => 'Dystopisk';

  @override
  String get catFantasy => 'Fantasy';

  @override
  String get catTeen => 'Tenåringsfiksjon';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Thriller';

  @override
  String get catMystery => 'Mysterium';

  @override
  String get catHorror => 'Skrekk';

  @override
  String get catWerewolf => 'Varulv';

  @override
  String get catNonFiction => 'Sakprosa';

  @override
  String get catHumor => 'Humor';

  @override
  String get catParanormal => 'paranormale';

  @override
  String get catRomance => 'Romantikk';

  @override
  String get catSpiritual => 'Åndelig';

  @override
  String get catPoetry => 'Poesi';

  @override
  String get catHistorical => 'Historisk skjønnlitteratur';

  @override
  String get catVampire => 'Vampyr';

  @override
  String get catLiterary => 'Litterær skjønnlitteratur';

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
  String get cantStopReading => 'Kan ikke slutte å lese';

  @override
  String get home => 'Hjem';

  @override
  String get explore => 'Utforsk';

  @override
  String get write => 'Skriv';

  @override
  String get library => 'Bibliotek';

  @override
  String get profile => 'Profil';

  @override
  String get writersOfTheWeek => 'Ukens forfattere';

  @override
  String get downloaded => 'Lastet ned';

  @override
  String get emptyLibrary =>
      'Biblioteket er tomt. Legg til nye historier fra Utforsk.';

  @override
  String get emptyDownloads => 'Ingen historier er lastet ned ennå.';

  @override
  String get sendTip => 'Send tips';

  @override
  String get profileTitle => 'Profil';

  @override
  String get followers => 'følgere';

  @override
  String get following => 'Følger';

  @override
  String get readingLists => 'SAMLINGER';

  @override
  String get aboutMe => 'Om meg';

  @override
  String get joined => 'Ble med';

  @override
  String get logOut => 'LOGG UT';

  @override
  String get deleteAccount => 'Slett konto';

  @override
  String get noWorksYet => 'Ingen verk er delt ennå.';

  @override
  String get noReadingLists => 'Ingen leselister opprettet ennå.';

  @override
  String get editProfileTitle => 'Rediger profil';

  @override
  String get changeProfilePhoto => 'Endre profilbilde';

  @override
  String get changeCoverPhoto => 'Bytt forsidebilde';

  @override
  String get enterUsername => 'Skriv inn brukernavn';

  @override
  String get bioHint => 'Beskriv deg selv kort...';

  @override
  String get websiteHint => 'Link til nettside eller sosiale medier';

  @override
  String get locationHint => 'By, land';

  @override
  String get saveChanges => 'Lagre endringer';

  @override
  String get profileUpdated => 'Profilen er oppdatert!';

  @override
  String get uploadingImage => 'Laster opp bilde...';

  @override
  String get imageUploadError => 'Feil ved opplasting av bilde.';

  @override
  String get enterValidUrl => 'Vennligst skriv inn en gyldig URL.';

  @override
  String get createdBoards => 'Laget brett';

  @override
  String get earnedBadges => 'Opptjente merker';

  @override
  String get totalPoints => 'Totalt antall poeng';

  @override
  String get userBio => 'Brukerbiografi';

  @override
  String get noBadgesYet => 'Ingen merker tjent ennå.';

  @override
  String get supportButton => 'Support';

  @override
  String get sendGift => 'Send gave';

  @override
  String get gift => 'Gave';

  @override
  String get supportConfirmTitle => 'Støtteskribent';

  @override
  String get supportConfirmMsg =>
      'Vil du sende mynter for å støtte denne historien?';

  @override
  String get giftSentThanks => 'Takk for støtten! 🎁';

  @override
  String get onlineStatus => 'Online';

  @override
  String get offlineStatus => 'Frakoblet';

  @override
  String get typingStatus => 'Skriver...';

  @override
  String lastSeen(String time) {
    return 'Sist sett: $time';
  }

  @override
  String get typeSomething => 'Skriv noe...';

  @override
  String get deleteChatTitle => 'Slett Chat';

  @override
  String get deleteChatConfirm =>
      'Denne chatten vil bli slettet permanent. Er du sikker?';

  @override
  String get blockUserTitle => 'Blokker bruker';

  @override
  String get blockUserConfirm =>
      'Er du sikker på at du vil blokkere denne brukeren?';

  @override
  String get muteNotifications => 'Demp varsler';

  @override
  String get unmuteNotifications => 'Slå på lyden for varsler';

  @override
  String get yesterday => 'I går';

  @override
  String get audioMessage => 'Lydmelding';

  @override
  String get videoMessage => 'video';

  @override
  String get fileMessage => 'Fil';

  @override
  String get markAllRead => 'Merk alle som lest';

  @override
  String get clearAll => 'Fjern alle';

  @override
  String get notificationSettings => 'Varslingsinnstillinger';

  @override
  String newFollowerNotif(String name) {
    return '$name begynte å følge deg.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name likte historien din: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name kommenterte historien din.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Nytt kapittel';
  }

  @override
  String get systemMessage => 'Systemmelding';

  @override
  String get earlier => 'tidligere';

  @override
  String get newNotif => 'Nytt';

  @override
  String get monthlyRank => 'Månedlig rangering';

  @override
  String get allTimeRank => 'Hele tiden';

  @override
  String get topWriters => 'Topp forfattere';

  @override
  String get topReaders => 'Topplesere';

  @override
  String get rankColumn => 'Rangering';

  @override
  String get scoreColumn => 'Score';

  @override
  String get userColumn => 'Bruker';

  @override
  String get retention => 'Oppbevaring';

  @override
  String get audience => 'Publikum';

  @override
  String get avgReadingTime => 'Gj.sn. Lesetid';

  @override
  String get readerRetention => 'Oppbevaring av lesere';

  @override
  String get ageGroups => 'Aldersgrupper';

  @override
  String get dailyReadsTitle => 'Daglige avlesninger (siste 14 dager)';

  @override
  String get noDailyData => 'Ingen daglige data ennå.';

  @override
  String get dailyDataDesc =>
      'Du vil se datobasert graf her når lesingen starter.';

  @override
  String get noReadingData => 'Ingen lesedata ennå.';

  @override
  String get readingDataDesc => 'Grafen vil vises når leserne leser kapitlene.';

  @override
  String get realReadingStats => 'Ekte lesestatistikk etter kapittel';

  @override
  String get noAudienceData => 'Ikke nok publikumsdata.';

  @override
  String get audienceDataDesc =>
      'Data vil vises etter hvert som publikum vokser.';

  @override
  String get writerSubscription => 'Forfatterabonnement';

  @override
  String get subscribe => 'ABONNER';

  @override
  String get subscribed => 'Abonner';

  @override
  String subscriptionInfo(int amount) {
    return 'Abonnement: $amount Mynter / Måned';
  }

  @override
  String get subscribeConfirm => 'Vil du abonnere?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Støtt forfatter $name ved å abonnere månedlig.\n\nPris: $name mynter';
  }

  @override
  String get insufficientCoinsSub => 'Utilstrekkelig balanse. Gå til butikken?';

  @override
  String get subscriptionSuccess => 'Abonnert vellykket!';

  @override
  String get subscriptionRevenue => 'Dra nytte av inntektsfordelen';

  @override
  String get shareQuote => 'Del sitat';

  @override
  String get shareAsImage => 'Del som bilde';

  @override
  String get shareOnInstagram => 'Del';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Sitat fra $storyTitle...';
  }

  @override
  String get codexOriginal => 'CODEX ORIGINAL';

  @override
  String get subscriptionApply => 'Forfattersøknad for abonnent';

  @override
  String get subscriptionActive => 'Abonnement aktivt';

  @override
  String get subscriptionPending => 'Avventer abonnementssøknad';

  @override
  String get subscriptionDialogTitle => 'SØKNAD ABONNEMENT';

  @override
  String get subscriptionRequirementMsg =>
      'For å tjene penger og åpne abonnementer må du oppfylle:';

  @override
  String get subscriptionRequirement1 => 'Publiser minst 1 bok';

  @override
  String get subscriptionRequirement2 => '10 000 lesninger totalt';

  @override
  String get verificationRequirement3 => '1000 følgere';

  @override
  String get verificationRequirementMsg =>
      'For Verified Badge (Blue Tick) må du oppfylle:';

  @override
  String get verificationApply => 'Søknad om kontoverifisering';

  @override
  String get verificationPending => 'Bekreftelsessøknad venter';

  @override
  String get verificationActive => 'Verifisert konto';

  @override
  String get sendApplication => 'SEND SØKNAD';

  @override
  String get cleanupFeatured => 'UGYLDIGE OPPLYSNINGER FOR RYDDING';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Renset $count ugyldige oppføringer.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Abonner på $name!';
  }

  @override
  String get subscribeBenefit =>
      'Få tilgang til eksklusivt innhold og støtt forfatteren din.';

  @override
  String get startSubscription => 'START ABONNEMENT';

  @override
  String get searchPlaceholder => 'Søk etter bok eller forfatter...';

  @override
  String get noResultsFound => 'Ingen resultater funnet';

  @override
  String get offlineSyncError => 'Synkronisering av data uten nett mislyktes.';

  @override
  String get minWithdrawLimit => 'Minimum uttaksgrense';

  @override
  String get minWithdrawLimitShort => 'Min. Trekk tilbake';

  @override
  String get insufficientLimit => 'Utilstrekkelig grense';

  @override
  String get giftAndSales => 'Gaver og kapittelsalg';

  @override
  String get subscriptionEarnings => 'Abonnementsinntekter';

  @override
  String get grossEarnings => 'Bruttoinntekt:';

  @override
  String get deductionRate => 'Fradragssats:';

  @override
  String get netEarnings => 'Netto inntekt:';

  @override
  String get subscriptionIncome => 'Abonnementsinntekter';

  @override
  String get chapterSaleIncome => 'Kapittel Salgsinntekter';

  @override
  String get unknownReader => 'Ukjent leser';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / Wallet ID';

  @override
  String get sponsoredAd => 'Sponset annonse';

  @override
  String get adDescription => 'Fjern annonser ved å få Premium!';

  @override
  String get lookNow => 'Sjekk nå';

  @override
  String crossedPathMsg(String roadName) {
    return 'Du krysset stier ved $roadName';
  }

  @override
  String get reportUser => 'Rapporter bruker';

  @override
  String get reportReasonDesc => 'Vennligst oppgi din grunn:';

  @override
  String get reason => 'Grunn...';

  @override
  String get userUnblocked => 'Bruker opphevet blokkeringen.';

  @override
  String get youBlockedThisUser =>
      'Du blokkerte denne brukeren. Kan ikke sende melding.';

  @override
  String get editMessage => 'Rediger';

  @override
  String get deleteMessage => 'Slett melding';

  @override
  String get replyMessage => 'Svar';

  @override
  String get messageDeleted => 'Denne meldingen ble slettet';

  @override
  String get messageEdited => '(redigert)';

  @override
  String get you => 'Du';

  @override
  String get privacyPolicyTitle => 'Personvernerklæring';

  @override
  String get termsOfUseTitle => 'Vilkår for bruk';

  @override
  String get privacyPolicyContent =>
      'PERSONVERN OG DATABESKYTTELSE\nSist oppdatert: 27. desember 2025\n\n1. INNLEDNING\nCodex (\"Applikasjon\", \"Vi\"), er forpliktet til å beskytte personvernet til våre brukere (\"Bruker\", \"Du\"). Denne personvernerklæringen forklarer i detalj hvordan dine personlige data samles inn, behandles, lagres og deles når du bruker mobilapplikasjonen vår.\n\n2. DATA SAMLET inn\nFor å tilby og forbedre tjenestene våre samler vi inn følgende typer data:\n\nA. Informasjon du oppgir:\n• Kontoinformasjon: E-postadresse, brukernavn, passord (kryptert) og profilbilde oppgitt under registreringen.\n• Brukerinnhold (UGC): Historier skrevet, bøker, kapittelinnhold, kommentarer, innebygde kommentarer og leselister opprettet.\n• Kommunikasjon: Korrespondanse med vårt supportteam.\n\nB. Automatisk innsamlet informasjon:\n• Enhetsinformasjon: Enhetsmodell, operativsystemversjon, unike enhetsidentifikatorer (enhets-ID), IP-adresse.\n• Bruksdata: Lesevarighet, viste sider, klikk, interaksjoner og navigasjonshistorikk i appen.\n• Posisjonsdata: Generelle plasseringsdata (lands-/bynivå) kan brukes til analyser (ingen presis GPS-sporing).\n\n3. FORMÅL MED DATABRUK\nVi bruker de innsamlede dataene til følgende formål:\n• Tjenestetilførsel: For å tilby kjernefunksjoner (lese/skrive historier).\n• Personalisering: For å anbefale bøker som passer til dine interesser og vise relevante annonser.\n• Sikkerhet: For å forhindre svindel, blokker søppelpostinnhold og sikre kontotilgang.\n• Analytics: For å måle applikasjonsytelse og fikse feil.\n• Juridiske forpliktelser: Å svare på juridiske forespørsler.\n\n4. TREDJEPARTSTJENESTER OG DELING\nDataene dine kan bli delt med følgende pålitelige tredjeparts tjenesteleverandører for applikasjonsdrift:\n\n• Google Firebase:\n  - Autentisering: For sikker identitetsautentisering.\n  - Firestore & Storage: For å lagre data og bilder i skyen.\n  - Analytics: For å anonymt analysere bruksstatistikk.\n  - Crashlytics: For å undersøke programkrasjrapporter.\n\n• Google AdMob:\n  - Bruker enhetsidentifikatorer (annonserings-ID) for å vise personlig tilpassede annonser i appen.\n\n5. DATASIKKERHET\nDataene dine er beskyttet av industristandard sikkerhetsprotokoller (SSL/TLS-kryptering) og lagret på sikre Firebase-servere. Imidlertid kan ingen overføring over internett garanteres 100 % sikker.\n\n6. BARNENS PERSONVERN\nVår applikasjon er ikke beregnet på barn under 13. Hvis vi oppdager at vi bevisst har samlet inn personopplysninger fra et barn under 13 år, vil vi slette dem umiddelbart.\n\n7. DATASLETTING (KONTOSLETTING)\nBrukere kan permanent slette kontoen sin og alle personlige data når som helst ved å bruke alternativet \"Slett konto\" i Innstillinger. Slettingsprosessen er irreversibel, og alt innhold (historier, kommentarer) fjernes fra databasen eller anonymiseres.\n\n8. KONTAKT OSS\nHvis du har spørsmål om denne policyen, vennligst kontakt oss:\nE-post: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'VILKÅR FOR BRUK (EULA)\nSist oppdatert: 27. desember 2025\n\n1. PARTER OG AKSEPT\nDisse bruksvilkårene er en bindende kontrakt mellom alle som laster ned og bruker Codex-applikasjonen (\"Bruker\") og Codex (\"Selskapet\"). Ved å bruke applikasjonen godtar du disse vilkårene.\n\n2. KONTOSIKKERHET\n• Brukere er personlig ansvarlige for kontosikkerheten.\n• Passorddeling er strengt forbudt.\n• Det er ikke tillatt å opprette kontoer på vegne av andre eller etterligne kontoer.\n\n3. INNHOLDSREGLER OG BRUKERADFØRING (UGC)\nCodex lar brukere produsere innhold. Følgende handlinger er STRENGT FORBUDT og vil resultere i permanent kontooppsigelse (forbud):\n\nA. Forbudt innhold:\n• Hatytringer: Diskriminering og fornærmelse basert på rase, religion, kjønn, seksuell legning eller etnisk opprinnelse.\n• Vold og mobbing: Trusler, trakassering, oppmuntring til selvmord eller tekster som inneholder ekstrem vold.\n• Pornografi: Eksplisitt seksuelt materiale og alt innhold som involverer overgrep mot barn.\n• Ulovlige aktiviteter: Narkotikasmugling, våpensalg eller oppfordring til kriminalitet.\n\nB. Spam og manipulasjon:\n• Gjentatte kommentarer, falske lesetellinger eller systemmanipulasjon.\n\n4. IMMATERIELL EIENDOM OG COPYRIGHT\n• Forfatterrettigheter: Opphavsretten til historier og bøker skrevet på Codex TILHØRER DEG 100 %. Codex krever ikke eierskap over arbeidet ditt.\n• Lisensbevilgning: Ved å laste opp innhold til appen gir du Codex en verdensomspennende, royaltyfri lisens til å vise, publisere, promotere og lagre dette innholdet i appen.\n• Brudd på opphavsrett: Kopiering av andres verk uten tillatelse (plagiering) er forbudt. Krenkende innhold vil bli fjernet, og kontoer til gjentatte lovbrytere vil bli stengt.\n\n5. ABONNEMENT OG VIRTUELLE PRODUKTER (MYNT)\n• Myntsystem: \"Mynter\" kjøpt i appen er virtuelle produkter og ikke ekte valuta.\n• Refusjonspolicy: På grunn av naturen til digitale varer, kan myntkjøp ikke refunderes.\n• Inntjeningsmodell: Forfattere kan be om utbetalinger opptjent gjennom abonnementssystemet innenfor reglene og terskelverdiene satt av Codex.\n\n6. ANSVARSFRASKRIVELSE\nSøknaden leveres \"SOM DEN ER\". Codex garanterer ikke uavbrutt eller feilfri drift eller databeskyttelse mot alle tap. Codex er ikke ansvarlig for brukerdelt innhold.\n\n7. ENDRINGER\nCodex forbeholder seg retten til å oppdatere disse vilkårene når som helst. Større endringer vil bli varslet i søknaden.';

  @override
  String get genreTraveler => 'Sjangerreisende';

  @override
  String get marathonRunner => 'Maratonløper';

  @override
  String get speedReader => 'Speed Reader';

  @override
  String get libraryWorm => 'Biblioteksorm';

  @override
  String get loyalReader => 'Lojal leser';

  @override
  String get consistencyKing => 'Konsistens konge';

  @override
  String get bestSeller => 'Bestselger';

  @override
  String get lordOfWords => 'Ordenes Herre';

  @override
  String get firstStep => 'Første trinn';

  @override
  String get sharer => 'Deler';

  @override
  String get patron => 'Patron';

  @override
  String get founder => 'Grunnleggermedlem';

  @override
  String get level => 'Nivå';

  @override
  String get locked => 'LÅST';

  @override
  String get writersOfTheDay => 'Dagens forfattere';

  @override
  String get noCommentsYet => 'Ingen kommentarer ennå.';

  @override
  String get storyWorld => 'Historieverden';

  @override
  String get exploreStoryWorld => 'Utforsk Story World';

  @override
  String get worldAndGlossary => 'Verden og ordliste';

  @override
  String get timeline => 'Tidslinje';

  @override
  String get addCharacter => 'Legg til tegn';

  @override
  String get editCharacter => 'Rediger karakter';

  @override
  String get charNameLabel => 'Navn';

  @override
  String get charRoleLabel => 'Rolle (eks: hovedperson)';

  @override
  String get charDescLabel => 'Egenskaper/personlighet';

  @override
  String get noCharactersYet => 'Ingen tegn lagt til ennå.';

  @override
  String get unnamed => 'uten navn';

  @override
  String get newEntry => 'Ny oppføring';

  @override
  String get termNameLabel => 'Term navn';

  @override
  String get descriptionLabel => 'Beskrivelse';

  @override
  String get typeLocation => 'Beliggenhet';

  @override
  String get typeTerm => 'Termin';

  @override
  String get typeLocationLabel => 'Beliggenhet';

  @override
  String get typeTermLabel => 'Termin';

  @override
  String get typeItem => 'Vare';

  @override
  String get typeMagic => 'Magi';

  @override
  String get noDescription => 'Ingen beskrivelse.';

  @override
  String get addEvent => 'Legg til hendelse';

  @override
  String get eventHint => 'Hendelse hint';

  @override
  String get addToPlaylist => 'Legg til i listen';

  @override
  String get createPlaylist => 'Opprett ny liste';

  @override
  String get playlistNameHint => 'Listenavn (eks.: Beste skrekkhistorier)';

  @override
  String get noPlaylists => 'Du har ingen lister.';

  @override
  String get noPublicPlaylists => 'Ingen offentlige lister for denne brukeren.';

  @override
  String get addedToPlaylist => 'Lagt til listen';

  @override
  String get removedFromPlaylist => 'Fjernet fra listen';

  @override
  String get deletePlaylistQuestion =>
      'Er du sikker på at du vil slette denne listen?';

  @override
  String get discussionTitle => 'Diskusjoner';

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
  String get loadMore => 'Last inn mer';

  @override
  String characterLimit(int count) {
    return 'Gjenstående: $count';
  }

  @override
  String get reposted => 'Postet på nytt';

  @override
  String get discussionDetailTitle => 'Diskusjonsdetaljer';

  @override
  String get discussionDeleted => 'Denne diskusjonen er slettet.';

  @override
  String get commentsTitle => 'Kommentarer';

  @override
  String get noComments => 'Ingen kommentarer ennå.';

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
  String get selectStory => 'Velg Historie';

  @override
  String get searchBook => 'Søk i bok...';

  @override
  String get noResults => 'Ingen resultater.';

  @override
  String get anonymous => 'Anonym';

  @override
  String get emptyFollowing => 'Følgende feed er tom.';

  @override
  String get quoteShared => 'Sitat delt!';

  @override
  String get quote => 'Sitat';

  @override
  String get quoteSubtitle => 'Del med kommentar';

  @override
  String get reportReason => 'Rapporter årsak...';

  @override
  String get writeSomething => 'Skriv noe...';

  @override
  String get authorLabel => 'Forfatter';

  @override
  String get readButton => 'LES';

  @override
  String shareText(String content) {
    return '$content \n\nDelt på Codex-appen.';
  }

  @override
  String get timeJustNow => 'Akkurat nå';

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
    return '$count dager siden';
  }

  @override
  String get popularSearches => 'Populære søk';

  @override
  String get discussionsTab => 'Diskusjoner';

  @override
  String get booksTab => 'Bøker';

  @override
  String get noDiscussionFound => 'Fant ingen samsvarende diskusjon.';

  @override
  String get incomeSection => 'Inntekt';

  @override
  String get blockUser => 'Blokkerte brukere';

  @override
  String get noBlockedUsers => 'Ingen blokkerte brukere.';

  @override
  String get unblockSuccess => 'Bruker opphevet blokkeringen.';

  @override
  String get userBlocked => 'Bruker blokkert';

  @override
  String get reportSent => 'Rapport sendt.';

  @override
  String get userBlockedDescription =>
      'Du kan ikke se denne profilen fordi du blokkerte denne brukeren.';

  @override
  String get unblockUserCapital => 'LØS OPP';

  @override
  String get addToList => 'Legg til i listen';

  @override
  String get createNewList => 'Opprett ny liste';

  @override
  String get listNameHint => 'Listenavn (eks.: triste historier)';

  @override
  String get noListsYet => 'Du har ingen lister ennå.';

  @override
  String get untitledList => 'Liste uten navn';

  @override
  String get seeAll => 'Se alle';

  @override
  String get noTrendingTags => 'Ingen trendende tagger ennå';

  @override
  String get quickSearch => 'Hurtigsøk';

  @override
  String get trendingTitle => 'Trending for deg';

  @override
  String get confirmPassword => 'Bekreft nytt passord';

  @override
  String get passwordsDoNotMatch => 'Passord stemmer ikke.';

  @override
  String get usernameAlreadyExists =>
      'Brukernavnet er allerede tatt, prøv et annet.';

  @override
  String get googleAccountRestored => 'Gammel konto er gjenopprettet.';

  @override
  String get ageRequiredForGoogle => 'Velg fødselsdato for å fortsette.';

  @override
  String get emailAlreadyInUse => 'E-post er allerede i bruk.';

  @override
  String get weakPassword => 'Passordet er for svakt.';

  @override
  String get passwordWrong => 'Feil passord';

  @override
  String get logoutConfirmation => 'Er du sikker på at du vil logge ut?';

  @override
  String get pioneerBadge => 'Pioner';

  @override
  String get pioneerBadgeDesc => 'Tidlig medlem av Codex';

  @override
  String registrationRank(int rank) {
    return 'Registreringsrangering: $rank';
  }

  @override
  String get verifiedBadge => 'Verifisert';

  @override
  String get verifiedBadgeDesc => 'Verifisert forfatter';

  @override
  String get wordHunterDesc => 'Fant 10 000 ord';

  @override
  String get chapterBeastDesc => 'Les 50 kapitler';

  @override
  String get genreTravelerDesc => 'Les i 5 forskjellige sjangere';

  @override
  String get marathonRunnerDesc => 'Les i 3 timer uten stopp';

  @override
  String get speedReaderDesc => 'Ble ferdig med en bok på en dag';

  @override
  String get libraryWormDesc => 'Lagt til 20 bøker til biblioteket';

  @override
  String get loyalReaderDesc => 'Logget inn i 7 dager på rad';

  @override
  String get consistencyKingDesc => 'Skrev hver dag i en måned';

  @override
  String get bestSellerDesc => 'Nådde 1000 lesere';

  @override
  String get lordOfWordsDesc => 'Skrev over 100 000 ord';

  @override
  String get firstStepDesc => 'Publisert første historie';

  @override
  String get sharerDesc => 'Delte 10 historier med venner';

  @override
  String get patronDesc => 'Støttet en forfatter med mynter';

  @override
  String get founderDesc => 'En av de første 100 medlemmene';

  @override
  String get like => 'Liker';

  @override
  String get nope => 'Nei';

  @override
  String get superLike => 'Super liker';

  @override
  String get swipeLimitReached => 'Nådd daglig sveipegrense!';

  @override
  String get hour => 'time';

  @override
  String get minute => 'min';

  @override
  String get second => 'sek';

  @override
  String get charImageLabel => 'Karakterbilde';

  @override
  String get editEntry => 'Rediger oppføring';

  @override
  String get type => 'Type';

  @override
  String get noEntriesYet => 'Ingen oppføringer ennå.';

  @override
  String get editEvent => 'Rediger hendelse';

  @override
  String get noEventsYet => 'Ingen arrangementer ennå.';

  @override
  String get search => 'Søk';

  @override
  String get matureContentInfo =>
      'Inneholder denne historien voksent innhold (vold, slang eller seksualitet)?';

  @override
  String get freeChaptersCount => 'Gratis kapitler teller';

  @override
  String get storyTitleHint => 'Gi historien din en tittel...';

  @override
  String get freeChaptersCountLabel => 'Gratis kapitler teller';

  @override
  String get storySummaryHint =>
      'Skriv en kort oppsummering for å hekte lesere.';

  @override
  String get trending => 'På vei opp';

  @override
  String get newLabel => 'NYTT';

  @override
  String get mostPopularWork => 'Mest populære arbeid';

  @override
  String get joinedAt => 'Ble med på';

  @override
  String get socialMedia => 'Sosiale medier';

  @override
  String get months => 'måneder';

  @override
  String get paymentMethodInfo => 'Informasjon om betalingsmåte';

  @override
  String get paymentMethodHint => 'Velg eller legg til betalingsmåte';

  @override
  String get systemDeduction => 'Systemfradrag';

  @override
  String get popularFeed => 'Populær feed';

  @override
  String get discussionSearchHint => 'Søk i bok, emne eller tag...';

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
    return 'Sjekk ut \'$name\'-listen! Inneholder $name historier.';
  }

  @override
  String get sharePost => 'Del';

  @override
  String get noDiscussions => 'Stille her. Bryt stillheten!';

  @override
  String get social => 'Sosialt';

  @override
  String get system => 'System';

  @override
  String get notificationsTitle => 'Varsler';

  @override
  String get unblockUser => 'Fjern blokkering';

  @override
  String get charactersLabel => 'Karakterer';

  @override
  String get today => 'I dag';

  @override
  String get startDiscussion => 'Start diskusjon';

  @override
  String get reportPost => 'Rapporter';

  @override
  String get legalSection => 'Lovlig';

  @override
  String get noTrending => 'Ingen trend ennå';

  @override
  String get amount => 'Beløp';

  @override
  String get invalidFeaturedCleared =>
      'Ugyldige fremhevede oppføringer er renset.';

  @override
  String get blockConfirmation =>
      'Er du sikker på at du vil blokkere denne brukeren?';

  @override
  String get recommendationsForYou => 'Anbefalinger til deg';

  @override
  String get noRecommendations => 'Ingen anbefalinger ennå.';

  @override
  String get noStoriesFound => 'Ingen historier funnet.';

  @override
  String get users => 'Brukere';

  @override
  String get searchForUsers => 'Skriv for å søke etter brukere...';

  @override
  String get noUsersFound => 'Ingen brukere funnet.';

  @override
  String get requests => 'Forespørsler';

  @override
  String get matches => 'Matcher';

  @override
  String get noMatchesYet => 'Ingen treff ennå.';

  @override
  String get selected => 'Valgt';

  @override
  String get mostLikedChapter => 'Mest likte kapittel';

  @override
  String get cantMessage => 'Kan ikke sende melding';

  @override
  String get copy => 'Kopier';

  @override
  String get addSection => 'Legg til seksjon';

  @override
  String get popularTags => 'Populære etiketter';

  @override
  String get writerStats => 'Forfatterstatistikk';

  @override
  String get mustLogin => 'Du må logge inn';

  @override
  String get readyToExploreWorld => 'Klar til å utforske nye verdener?';

  @override
  String get viewWorld => 'Se verden';

  @override
  String get resume => 'Fortsett';

  @override
  String get finish => 'Fullfør';

  @override
  String get tags => 'Tagger';

  @override
  String get adultContentWarning => 'Advarsel for voksent innhold (18+)';

  @override
  String get freeChapters => 'Gratis kapitler';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Bruker';

  @override
  String get photoSent => '📸 Bilde sendt';

  @override
  String get photoMessage2 => '📸 Bilde';

  @override
  String get contentLoadError => 'Feil ved innlasting av innhold.';

  @override
  String get paymentError => 'Betalingsfeil';

  @override
  String get errorGeneric => 'Feil';

  @override
  String get storyLanguage => 'Historiespråk';

  @override
  String get contentLanguagePref => 'Innholdsspråk';

  @override
  String get contentLangDesc =>
      'Hvilket språkinnhold vil du se på Utforsk-siden?';

  @override
  String get contentSection => 'INNHOLD';

  @override
  String get chinese => 'kinesisk';

  @override
  String get hindi => 'Hindi';

  @override
  String get portuguese => 'portugisisk';

  @override
  String get japanese => 'japansk';

  @override
  String get arabic => 'arabisk';

  @override
  String get korean => 'koreansk';

  @override
  String get sendFeedback => 'Send tilbakemelding';

  @override
  String get feedbackPlaceholder => 'Skriv feil, forslag eller klage...';

  @override
  String get feedbackSent => 'Melding sendt!';

  @override
  String get noFeedback => 'Ingen meldinger ennå.';

  @override
  String get writeReply => 'Skriv svaret ditt...';

  @override
  String get replySent => 'Svar sendt!';

  @override
  String get systemAndFeedback => 'System';

  @override
  String get signature => 'Signatur';

  @override
  String get codexTeam => 'CODEX-teamet';

  @override
  String get feedbackTitle => 'Tilbakemelding';

  @override
  String get feedbackSubtitle => 'Vi vil gjerne høre fra deg!';

  @override
  String get feedbackHint => 'Skriv din tilbakemelding her...';

  @override
  String get feedbackError =>
      'Tilbakemelding kunne ikke sendes. Prøv igjen senere.';

  @override
  String get feedbackTypeLabel => 'Tilbakemeldingstype';

  @override
  String get bugReport => 'Feilrapport';

  @override
  String get featureRequest => 'Funksjonsforespørsel';

  @override
  String get generalFeedback => 'Generell tilbakemelding';

  @override
  String get selectFeedbackType => 'Velg tilbakemeldingstype';

  @override
  String get feedbackTypeRequired => 'Tilbakemeldingstype er påkrevd.';

  @override
  String get yourMessage => 'Din melding';

  @override
  String get adminReply => 'Admin svar';

  @override
  String get waitingForReply => 'Venter på svar...';

  @override
  String get updateAvailableTitle => 'Ny oppdatering tilgjengelig!';

  @override
  String get updateAvailableDesc =>
      'Last ned oppdateringen for bedre opplevelse og nye funksjoner.';

  @override
  String get updateRequiredDesc =>
      'Du må installere denne oppdateringen for å fortsette å bruke appen.';

  @override
  String get updateNowButton => 'Oppdater nå';

  @override
  String get updateLaterButton => 'Senere';

  @override
  String get updateRequiredWarning => 'Denne oppdateringen er nødvendig';

  @override
  String get tutorialHomeWalletTitle => 'Lommebok og butikk';

  @override
  String get tutorialHomeWalletDesc =>
      'Se din Codex Coin-saldo og kjøp nye mynter fra butikken.';

  @override
  String get tutorialHomeNotificationsTitle => 'Varsler';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Få umiddelbare varsler om historiene dine og nye følgere.';

  @override
  String get tutorialHomeChatTitle => 'Meldinger';

  @override
  String get tutorialHomeChatDesc => 'Melding med andre forfattere og lesere.';

  @override
  String get tutorialHomeForumTitle => 'Forum og diskusjon';

  @override
  String get tutorialHomeForumDesc =>
      'Bruk her for å samhandle med fellesskapet og diskutere emner.';

  @override
  String get tutorialHomeWriteTitle => 'Skriv historie';

  @override
  String get tutorialHomeWriteDesc =>
      'Klikk på denne knappen for å lage din egen historie og kunngjøre den til verden.';

  @override
  String get tutorialHomeProfileTitle => 'Min profil';

  @override
  String get tutorialHomeProfileDesc =>
      'Gå hit for å administrere historiene og profilinnstillingene dine.';

  @override
  String get tutorialHomeMatchTitle => 'Writer Match';

  @override
  String get tutorialHomeMatchDesc =>
      'Bruk denne knappen for å oppdage og matche med nye forfattere! La oss prøve.';

  @override
  String get tutorialChatNewMsgTitle => 'Ny melding';

  @override
  String get tutorialChatNewMsgDesc => 'Start en ny chat herfra.';

  @override
  String get tutorialChatSearchTitle => 'Søk';

  @override
  String get tutorialChatSearchDesc => 'Søk i dine eksisterende chatter.';

  @override
  String get tutorialProfileEditTitle => 'Rediger profil';

  @override
  String get tutorialProfileEditDesc =>
      'Oppdater bio, brukernavn og profilbilder her.';

  @override
  String get tutorialProfileSettingsTitle => 'Innstillinger';

  @override
  String get tutorialProfileSettingsDesc =>
      'Administrer apppreferanser, personverninnstillinger og tema her.';

  @override
  String get tutorialSearchTitle => 'Omfattende søk';

  @override
  String get tutorialSearchDesc =>
      'Søk etter historienavn, forfatter eller nøkkelord.';

  @override
  String get tutorialSearchCategoriesTitle => 'Kategorier';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Filtrer historier ved å velge sjangere du er interessert i.';

  @override
  String get tutorialDiscussionTitle => 'Diskusjonsemner';

  @override
  String get tutorialDiscussionDesc =>
      'Se aktuelle diskusjoner der du kan samhandle med fellesskapet.';

  @override
  String get tutorialDiscussionAddTitle => 'Åpne nytt emne';

  @override
  String get tutorialDiscussionAddDesc =>
      'Bruk denne knappen for å starte ditt eget diskusjonsemne.';

  @override
  String get tutorialCoinPackagesTitle => 'Codex-myntpakker';

  @override
  String get tutorialCoinPackagesDesc =>
      'Få mynter for å få tilgang til originale historier og støtte forfattere.';

  @override
  String get tutorialCoinFreeTitle => 'Gratis mynt';

  @override
  String get tutorialCoinFreeDesc =>
      'Tjen gratis mynter ved å se annonser eller daglige bonuser.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Ranger filtre';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Se ukentlige, månedlige eller alle tiders beste.';

  @override
  String get tutorialLeaderboardListTitle => 'Podium';

  @override
  String get tutorialLeaderboardListDesc =>
      'Oppdag de mest populære forfatterne og historiene til appen.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Historieomslag';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Last opp et slående forsidebilde for å imponere leserne.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Historiedetaljer';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Definer historien din ved å angi tittel, sammendrag og sjangere.';

  @override
  String get tutorialWriteStatsTitle => 'Forfatterstatistikk';

  @override
  String get tutorialWriteStatsDesc =>
      'Spor totalt antall lesere, liker og følgere av historiene dine her.';

  @override
  String get tutorialWriteCreateTitle => 'Lag ny historie';

  @override
  String get tutorialWriteCreateDesc =>
      'Slipp fantasien løs! Bruk denne knappen for å begynne å skrive en ny historie.';

  @override
  String get tutorialReadingSettingsTitle => 'Utseendeinnstillinger';

  @override
  String get tutorialReadingSettingsDesc =>
      'Juster skriftstørrelse, type og bakgrunnsfarge som du vil.';

  @override
  String get tutorialReadingTtsTitle => 'Stemmelesing';

  @override
  String get tutorialReadingTtsDesc =>
      'Vil du høre på historien? Start stemmelesing med denne knappen.';

  @override
  String get tutorialReadingLikeTitle => 'Lik og kommenter';

  @override
  String get tutorialReadingLikeDesc =>
      'Lik historien for å støtte forfatteren og dele tanker i kommentarer.';

  @override
  String get tutorialMatchCardTitle => 'Forfatterkort';

  @override
  String get tutorialMatchCardDesc =>
      'Se forfatterprofiler og populære historier her.';

  @override
  String get tutorialMatchLikeTitle => 'Liker';

  @override
  String get tutorialMatchLikeDesc =>
      'Sveip til høyre eller trykk på denne knappen for å like forfatteren.';

  @override
  String get tutorialMatchDislikeTitle => 'Pass';

  @override
  String get tutorialMatchDislikeDesc =>
      'Sveip til venstre eller trykk på denne knappen hvis du ikke er interessert.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Super liker';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Likte mye? Super liker å få oppmerksomhet!';

  @override
  String get tutorialSkip => 'HOPPE OVER';

  @override
  String get tutorialContinueReadingTitle => 'Fortsett å lese';

  @override
  String get tutorialContinueReadingDesc =>
      'Fortsett historiene dine der du slapp.';

  @override
  String get tutorialStoryCardsTitle => 'Historiekort';

  @override
  String get tutorialStoryCardsDesc =>
      'Trykk for å begynne å lese eller se detaljer.';

  @override
  String get tutorialLibraryTitle => 'Ditt bibliotek';

  @override
  String get tutorialLibraryDesc =>
      'Få tilgang til lagrede historier, nedlastinger og leselister her.';

  @override
  String get tutorialMenuSettingsTitle => 'Meny og innstillinger';

  @override
  String get tutorialMenuSettingsDesc =>
      'Finn innstillinger, temaalternativer, poengoversikt og mer i denne menyen.';

  @override
  String get tutorialWelcomeTitle => 'Velkommen til Codex!';

  @override
  String get tutorialWelcomeDesc =>
      'La oss introdusere deg appen. Trykk hvor som helst for å fortsette eller hoppe over turen.';

  @override
  String get totalLabel => 'totalt';

  @override
  String get reactionsLabel => 'Reaksjoner';

  @override
  String get voiceNotesLabel => 'Talenotater';

  @override
  String get recordLabel => 'Ta opp';

  @override
  String get noVoiceNotes => 'Ingen talenotater ennå';

  @override
  String get firstVoiceNotePrompt => 'Legg igjen det første stemmenotatet!';

  @override
  String get microphonePermissionRequired => 'Mikrofontillatelse kreves';

  @override
  String get saveVoiceNote => 'Lagre talenotat';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Stemmeopptak for avsnitt $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Maks $time';
  }

  @override
  String get startRecordingPrompt => 'Trykk på knappen for å starte opptaket';

  @override
  String get voiceNoteUploadError => 'Opplasting av talenotat mislyktes';

  @override
  String get report => 'Rapporter';

  @override
  String get podcastStudio => 'Podcast Studio';

  @override
  String get soundEffects => 'Lydeffekter';

  @override
  String get startNarrationPrompt =>
      'Trykk på opptaksknappen for å begynne å fortelle kapittel';

  @override
  String get narrationUploading => 'Fortelling laster opp ...';

  @override
  String get narrationUploadSuccess => 'Lastet opp!';

  @override
  String get narrationUploadError => 'Opplasting mislyktes';

  @override
  String get selectNarration => 'Velg Fortelling';

  @override
  String narratorLabel(String name) {
    return 'Forteller: $name';
  }

  @override
  String get noNarrations => 'Ingen fortellinger ennå';

  @override
  String get firstNarrationPrompt => 'Ta opp den første lydboken!';

  @override
  String get pendingNarrationsEmpty => 'Ingen ventende fortellinger';

  @override
  String get approve => 'Godkjenne';

  @override
  String get nowPlaying => 'SPILLER NÅ';

  @override
  String get sleepTimer => 'Sleep Timer';

  @override
  String minutesLabel(int minutes) {
    return '$minutes minutter';
  }

  @override
  String get endOfChapter => 'Slutt på kapittel';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Stopp etter $minutes minutter';
  }

  @override
  String get newAudioChapter => 'Nytt lydkapittel';

  @override
  String get editAudioChapter => 'Rediger kapittel';

  @override
  String get recordingStatusLabel => 'Tar opp...';

  @override
  String get recordingCompleteLabel => 'Opptaket er fullført';

  @override
  String get rerecordLabel => 'Ta opp på nytt';

  @override
  String get readyToRecordLabel => 'Klar til å ta opp';

  @override
  String get startRecordingActionLabel =>
      'Trykk på knappen for å starte opptaket';

  @override
  String get storyFormat => 'Historieformat';

  @override
  String get writtenStory => 'Skrevet historie';

  @override
  String get writeText => 'Skriv som tekst';

  @override
  String get audioStory => 'Lydhistorie';

  @override
  String get recordAudio => 'Ta opp som lyd';

  @override
  String get audioStoryInfo =>
      'Du vil ta opp historien din som lyd. Du kan lese hvert kapittel med mikrofon.';

  @override
  String get effectRain => 'Regn';

  @override
  String get effectThunder => 'Torden';

  @override
  String get effectWind => 'Vind';

  @override
  String get effectFire => 'Brann';

  @override
  String get effectOcean => 'Havbølger';

  @override
  String get effectBirds => 'Fugler';

  @override
  String get effectFootsteps => 'Fotspor';

  @override
  String get effectDoor => 'Døråpning';

  @override
  String get effectKnock => 'Banking på døren';

  @override
  String get effectGlass => 'Glass som knuses';

  @override
  String get effectSuspense => 'Spenning';

  @override
  String get effectRomantic => 'Romantisk';

  @override
  String get effectHappy => 'Glad';

  @override
  String get effectSad => 'Trist';

  @override
  String get effectHorror => 'Skrekk';

  @override
  String get effectCrowd => 'Folkemengde';

  @override
  String get effectCity => 'By';

  @override
  String get effectForest => 'Skog';

  @override
  String get anonymousLabel => 'Anonym';

  @override
  String get categoryNature => 'Naturen';

  @override
  String get categoryAction => 'Handling';

  @override
  String get categoryMusic => 'Musikk';

  @override
  String get categoryAmbience => 'Atmosfære';

  @override
  String get pleaseEnterChapterTitle => 'Vennligst skriv inn kapitteltittel';

  @override
  String get pleaseRecordAudio => 'Ta opp lyd';

  @override
  String get paragraph => 'Avsnitt';

  @override
  String get noPendingNarrations => 'Ingen ventende fortellinger';

  @override
  String effectsCount(int count) {
    return '$count effekter';
  }

  @override
  String get studioGain => 'Gevinst';

  @override
  String get studioReverb => 'Reverb';

  @override
  String get studioNoiseReduction => 'Støyreduksjon';

  @override
  String get micSettings => 'Mikrofoninnstillinger';

  @override
  String get waveform => 'Bølgeform';

  @override
  String get fromYourVoice => 'Fra din stemme';

  @override
  String get listenNow => 'Hør nå';

  @override
  String get minutes => 'Minutter';

  @override
  String get effectPiano => 'Piano';

  @override
  String get speed => 'Hastighet';

  @override
  String get likeVerb => 'Liker';

  @override
  String get studioRecording => 'Opptak';

  @override
  String get studioPaused => 'Pause';

  @override
  String get studioResume => 'Fortsett';

  @override
  String get studioStop => 'Stopp';

  @override
  String get studioTrimStart => 'Trim Start';

  @override
  String get studioTrimEnd => 'Trim ende';

  @override
  String get studioDeleteSegment => 'Slett segment';

  @override
  String get studioNoiseRemoval => 'Fjerning av støy';

  @override
  String get studioAudioCleaning => 'Rengjøring av lyd';

  @override
  String get studioEffectsLibrary => 'Effektbibliotek';

  @override
  String get authorNote => 'Forfatterens notat';

  @override
  String get listenAuthorNote => 'Lytt til forfatternotat';

  @override
  String get addToCollection => 'Legg til samling';

  @override
  String get createCollection => 'Opprett samling';

  @override
  String get collectionName => 'Samlingens navn';

  @override
  String get myCollections => 'Mine samlinger';

  @override
  String get readyToRecord => 'Klar til å ta opp';

  @override
  String get script => 'Manus';

  @override
  String get autoScroll => 'Automatisk rulling';

  @override
  String get discardRecordingTitle => 'Forkast opptak';

  @override
  String get discardRecordingDesc => 'Forkast opptaksbeskrivelse';

  @override
  String get uploadSuccess => 'Opplasting vellykket';

  @override
  String uploadFailed(String error) {
    return 'Opplasting mislyktes';
  }

  @override
  String get narrationPublishedTitle => 'Fortelling publisert';

  @override
  String get narrationPublishedDesc => 'Fortelling Publisert Beskrivelse';

  @override
  String get micPermissionRequired => 'Mikrofontillatelse kreves';

  @override
  String get giftLabel => 'Gaveetikett';

  @override
  String get bookmark => 'Bokmerke';

  @override
  String get bookmarkAdded => 'Bokmerke lagt til';

  @override
  String get bookmarkRemoved => 'Bokmerket er fjernet';

  @override
  String get selectGift => 'Velg Gave';

  @override
  String giftSent(String name) {
    return 'Gave sendt til: $name';
  }

  @override
  String get premiumListening => 'Premium lytting';

  @override
  String get noCollectionsYet => 'Ingen samlinger ennå.';

  @override
  String get createFirstCollection => 'Lag din første samling!';

  @override
  String storiesCount(int count) {
    return '$count historier';
  }

  @override
  String get addedToCollection => 'Lagt til samlingen';

  @override
  String get removedFromCollection => 'Fjernet fra samlingen';

  @override
  String get reviewRecording => 'Gjennomgå opptak';

  @override
  String get rerecord => 'Ta opp på nytt';

  @override
  String get exitRecordingTitle => 'Avslutt opptak';

  @override
  String get exitRecordingMessage => 'Avslutt opptaksmelding';

  @override
  String get effectAdded => 'Effekt lagt til';

  @override
  String get cutRegions => 'Klipp ut regioner';

  @override
  String get recording => 'Opptak';

  @override
  String get ready => 'Klar';

  @override
  String get voiceNote => 'Stemmenotat';

  @override
  String get ecoCancellation => 'Øko kansellering';

  @override
  String get audioCompression => 'Lydkomprimering';

  @override
  String get scriptReading => 'Lesing';

  @override
  String get scriptWriting => 'Skriving';

  @override
  String get scriptWritingHint => 'Tips for manusskriving';

  @override
  String get enterScriptHint => 'Skriv inn skripthint';

  @override
  String get audioEditor => 'Audio Editor';

  @override
  String get trimAudio => 'Trim lyd';

  @override
  String get audioEffects => 'Lydeffekter';

  @override
  String get fadeEffects => 'Fade-effekter';

  @override
  String get backgroundMusic => 'Bakgrunnsmusikk';

  @override
  String get noiseReduction => 'Støyreduksjon';

  @override
  String get bassBoost => 'Bass Boost';

  @override
  String get reverb => 'Reverb';

  @override
  String get duration => 'Varighet';

  @override
  String get applyChanges => 'Bruk endringer';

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
  String get bgMusicCafe => 'Kafé';

  @override
  String get equalizer => 'Equalizer';

  @override
  String get bass => 'Bass';

  @override
  String get treble => 'Diskant';

  @override
  String get reset => 'Tilbakestill';

  @override
  String get addBookmark => 'Legg til bokmerke';

  @override
  String get bookmarks => 'Bokmerker';

  @override
  String get noBookmarks => 'Ingen bokmerker ennå.';

  @override
  String get downloadForOffline => 'Last ned offline';

  @override
  String get downloading => 'Laster ned...';

  @override
  String get deleteDownload => 'Slett nedlasting';

  @override
  String get deleteDownloadConfirm => 'Slett nedlasting Bekreft';

  @override
  String get shareAtTime => 'Del på tidspunktet';

  @override
  String get searchWord => 'Søk i Word';

  @override
  String get chapterTitle => 'Kapitteltittel';

  @override
  String get apply => 'Søk';

  @override
  String get maxDistance => 'Maks avstand';

  @override
  String get defaultUserName => 'Bruker';

  @override
  String get insufficientCoinsForSuperLike =>
      'Ikke nok mynter for Editor\'s Choice!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'Historien ble ikke funnet';

  @override
  String get continueListening => 'Fortsett å lytte';

  @override
  String get continueReadingPrefix => 'Hvor du dro:';

  @override
  String get startListening => 'START Å LYTTE';

  @override
  String get minutesAbbr => 'min';

  @override
  String get audioNote => 'Lydnotat';

  @override
  String get commentAction => 'Kommentar';

  @override
  String get commentNotificationTitle => 'Ny kommentar til historien din! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username kommenterte et sitat: \"$username\"';
  }

  @override
  String get tokenError => 'Tokeninformasjon er utilgjengelig.';

  @override
  String get socialLikeNotifTitle => 'Ny Like';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name likte innlegget ditt: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'Nytt svar';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name svarte på innlegget ditt: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Sitert';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name siterte innlegget ditt: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'Postet på nytt';

  @override
  String socialRepostNotifBody(String name) {
    return '$name postet innlegget ditt på nytt.';
  }

  @override
  String get codexCoinRateTR => '1 Codex-mynt = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 Codex Coin = 0,20';

  @override
  String codexCoinLabel(int amount) {
    return 'beløp CODEX MYNT';
  }

  @override
  String get adminPanelSubtitle => 'Administrasjon og innstillinger';

  @override
  String get loginRequired => 'Vennligst logg inn';

  @override
  String get noDrafts => 'Fant ingen utkast.';

  @override
  String get defaultShareText => 'Sitat fra Codex-historier...';

  @override
  String get requiredField => 'Dette feltet er obligatorisk';

  @override
  String get passwordMismatch => 'Passord stemmer ikke';

  @override
  String get other => 'Annet';

  @override
  String get postUpdated => 'Innlegget er oppdatert!';

  @override
  String get commentDeleted => 'Kommentar slettet!';

  @override
  String get editComment => 'Rediger kommentar';

  @override
  String get commentUpdated => 'Kommentar oppdatert!';

  @override
  String get userBlockedYou => 'Denne brukeren blokkerte deg';

  @override
  String get unblock => 'Fjern blokkering';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'AKTIV';

  @override
  String get premiumFeatureNoAds => 'Annonsefri opplevelse';

  @override
  String get premiumFeatureMonthlyCoins => '45 Codex-mynter hver måned';

  @override
  String get premiumFeatureBadge => 'Eksklusivt premium-merke';

  @override
  String premiumExpiryDate(String date) {
    return 'Utløper: $date';
  }

  @override
  String get purchaseButton => 'Kjøp';

  @override
  String get restorePurchases => 'Gjenopprett kjøp';

  @override
  String get coinPackageSubtitle => 'Codex Myntpakke';

  @override
  String get premiumActivated => 'Premium-medlemskap aktivert! 🎉';

  @override
  String get giftReceivedTitle => 'Gave mottatt! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName sendte deg $senderName mynter for \'$senderName\'!';
  }

  @override
  String get giftSentTitle => 'Gave sendt ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Du sendte $amount-mynter til forfatteren $amount.';
  }

  @override
  String get premiumActiveTitle => 'Premium Active! 🌟';

  @override
  String get premiumActiveBody =>
      'Ditt Codex Premium-medlemskap er aktivert. Takk!';

  @override
  String get coinsLoadedTitle => 'Mynter lastet 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Mynter lagt til kontoen din. God lesning!';
  }

  @override
  String get editorsChoiceDesc => 'Må leses, sjekk definitivt ut';

  @override
  String get channels => 'Kanaler';

  @override
  String get createChannel => 'Opprett kanal';

  @override
  String get channelDesc => 'Beskrivelse';

  @override
  String get channelNameHint => 'Eks: Bokklubben';

  @override
  String get joinChannel => 'Bli med på kanalen';

  @override
  String get channelMembers => 'Medlemmer';

  @override
  String get noChannels => 'Ingen kanaler ennå. Lag en!';

  @override
  String get createChannelTitle => 'Opprett kanal';

  @override
  String get noPinnedMessages => 'Ingen festede meldinger.';

  @override
  String pinnedBy(String senderName) {
    return 'Festet av $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Sakte modus aktiv. Vennligst vent ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Laster opp media ...';

  @override
  String get shareImage => 'Del bilde';

  @override
  String get shareVideo => 'Del video';

  @override
  String get camera => 'Kamera';

  @override
  String get moderationSettings => 'Moderasjonsinnstillinger';

  @override
  String get slowMode => 'Sakte modus';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s ventetid mellom meldinger';
  }

  @override
  String get selectDuration => 'Velg varighet';

  @override
  String userMutedFor(String duration) {
    return 'Bruker dempet for $duration';
  }

  @override
  String get myProfile => 'Min profil';

  @override
  String get promoteToAdmin => 'Opprykk til Admin';

  @override
  String get demoteAdmin => 'Fjern Admin';

  @override
  String get muteUser => 'Demp';

  @override
  String get kick => 'Kick';

  @override
  String get ban => 'Forbud';

  @override
  String get unpinMessage => 'Løsne melding';

  @override
  String get pinMessage => 'Fest melding';

  @override
  String welcomeToRoom(String roomName) {
    return 'Velkommen til # $roomName rom!';
  }

  @override
  String get startConversation => 'Start samtale.';

  @override
  String get typeToSearch => 'Skriv for å søke';

  @override
  String noResultsFor(String query) {
    return 'Ingen resultater for \"$query\"';
  }

  @override
  String get changePassword => 'Endre passord';

  @override
  String get oldPassword => 'Gammelt passord';

  @override
  String get newPassword => 'Nytt passord';

  @override
  String get passwordRequired => 'Passord kreves';

  @override
  String get incorrectPassword => 'Feil passord';

  @override
  String get passwordUpdated => 'Passordet ble oppdatert';

  @override
  String enterRoomPassword(String roomName) {
    return 'Skriv inn passord for #$roomName';
  }

  @override
  String get textChannels => 'TEKSTKANALER';

  @override
  String get createTextChannel => 'Lag tekstkanal';

  @override
  String get textChannel => 'Tekstkanal';

  @override
  String get lockedChannel => 'Låst kanal (kryptert)';

  @override
  String get editChannel => 'Rediger kanal';

  @override
  String get channelDescription => 'Kanalbeskrivelse';

  @override
  String get members => 'MEDLEMMER';

  @override
  String get online => 'PÅ NETT';

  @override
  String get offline => 'Frakoblet';

  @override
  String get owner => 'Eier';

  @override
  String get admin => 'Admin';

  @override
  String slowModeDesc(int seconds) {
    return 'Medlemmer kan sende melding hvert $seconds sekund.';
  }

  @override
  String get channelCreated => 'Kanal opprettet';

  @override
  String get channelDeleted => 'Kanal slettet';

  @override
  String get deleteChannelConfirm =>
      'Er du sikker på at du vil slette denne kanalen? Kan ikke angres.';

  @override
  String get leaveChannelConfirm =>
      'Er du sikker på at du vil forlate denne kanalen?';

  @override
  String get messagePinned => 'Meldingen er festet';

  @override
  String get messageUnpinned => 'Meldingen er løsnet';

  @override
  String get searchChannels => 'Søk etter kanaler';

  @override
  String get searchMembers => 'Søk etter medlemmer';

  @override
  String get noMembers => 'Ingen medlemmer funnet';

  @override
  String get gallery => 'Galleri';

  @override
  String get copyText => 'Kopier tekst';

  @override
  String get readingListCreated => 'Leseliste opprettet';

  @override
  String get readingListDeleted => 'Leseliste slettet';

  @override
  String get addToReadingList => 'Legg til leseliste';

  @override
  String get createReadingList => 'Lag leseliste';

  @override
  String get publicList => 'Offentlig';

  @override
  String get privateList => 'Privat liste';

  @override
  String get emptyReadingList => 'Denne leselisten er tom';

  @override
  String get join => 'Bli med';

  @override
  String get required => 'Obligatorisk';

  @override
  String get closeSearch => 'Lukk søk';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Sjekk leselisten \'$listName\' jeg laget på Codex! Inneholder $listName flotte historier.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Min Codex-leseliste: $listName';
  }

  @override
  String get noReadingListsCreated => 'Du har ikke opprettet noen lister ennå.';

  @override
  String get noPublicReadingLists =>
      'Ingen offentlige lister for denne brukeren.';

  @override
  String get untitledCollection => 'Samling uten navn';

  @override
  String get shareList => 'Delliste';

  @override
  String get addMembers => 'Legg til medlemmer';

  @override
  String get broadcastChannel => 'Kringkastingskanal';

  @override
  String get broadcastRoom => 'Kringkastingsrom';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Bare administratorer kan legge ut innlegg i dette rommet.';

  @override
  String get roomCapacity => 'Romkapasitet';

  @override
  String get unlimited => 'Ubegrenset';

  @override
  String usersCount(int count) {
    return '$count Brukere';
  }

  @override
  String get roomFull => 'Rom fullt';

  @override
  String get joinRoom => 'Bli med i rommet';

  @override
  String chapterAge(String age) {
    return 'Kapittel $age';
  }

  @override
  String get synopsis => 'Synopsis';

  @override
  String get nextBook => 'Neste bok';

  @override
  String get currentlyReading => 'Leser for tiden';

  @override
  String get editorsChoiceAction => 'Redaktørens valg';

  @override
  String matchScore(int score) {
    return '%$score Match';
  }

  @override
  String get nearby => 'I nærheten';

  @override
  String get editMatchProfile => 'Rediger matchprofil';

  @override
  String get photosMax5 => 'Bilder (maks 6)';

  @override
  String get booksReadCount => 'Lese bøker';

  @override
  String get favoriteBook => 'Favorittbok';

  @override
  String get top10Books => 'Favorittbøker';

  @override
  String get bookLabel => 'Bok';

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
  String get publishedANewStory => 'publiserte en ny historie';

  @override
  String get publishedANewChapter => 'publiserte et nytt kapittel';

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
      'Laster ned Codex-motor (~2,5 GB). Dette er en engangsprosess for fullstendig offline bruk.';

  @override
  String get codexFirstTimeInfo =>
      'For å chatte med denne karakteren må jeg laste ned Codex-motoren til telefonen din (~2,5 GB). Når den er lastet ned, fungerer den 100 % offline.';

  @override
  String get stopDownload => 'Stopp nedlasting';

  @override
  String get codexOfflineSupport =>
      'Ingen internett nødvendig etter nedlasting';

  @override
  String get poweredByCodex => 'Drevet av Codex';

  @override
  String get aboutCodex => 'Om Codex';

  @override
  String get codexDescription =>
      'Codex er en proprietær AI-motor utviklet spesielt for Codex Story. All behandling skjer direkte på enheten din.';

  @override
  String get codexLabelEngine => '🚀 Motor';

  @override
  String get codexLabelPrivacy => '🔒 Personvern';

  @override
  String get codexLabelInternet => '🌐 Internett';

  @override
  String get codexLabelChat => '💬 Chat';

  @override
  String get codexStatusUnlimitedChat => 'Ubegrenset meldinger';

  @override
  String get codexStatusPrivacyInfo => 'Data forlater aldri enheten';

  @override
  String get codexStatusNoInternet => 'Ikke nødvendig (Helt offline)';

  @override
  String get codexStatusCheckingDevice => 'Sjekker enheten ...';

  @override
  String get codexStatusCheckingModel => 'Sjekker modellfilen...';

  @override
  String get codexStatusLoadingContext =>
      'Laster inn kapitler og karakterkontekst...';

  @override
  String get codexStatusStartingSession => 'Starter karakterøkt...';

  @override
  String get codexToChatWith => 'å chatte med';

  @override
  String codexChatHint(String characterName) {
    return 'Snakk med $characterName...';
  }

  @override
  String get codexModelNotReady => 'Finner ikke modellfilen. Last ned først.';

  @override
  String get storyWorldTitle => 'Historieverden';

  @override
  String get charactersTab => 'Karakterer';

  @override
  String get glossaryTab => 'Ordliste';

  @override
  String get timelineTab => 'Tidslinje';

  @override
  String get factionsTab => 'Fraksjoner';

  @override
  String get worldMapTab => 'Verdenskart';

  @override
  String get relationMapTab => 'Relasjonskart';

  @override
  String get factionName => 'Fraksjonsnavn';

  @override
  String get factionMotto => 'Motto';

  @override
  String get factionMottoHint => 'Eks: Samhold er styrke...';

  @override
  String get factionDescription => 'Beskrivelse';

  @override
  String get factionColor => 'Farge';

  @override
  String get factionMembers => 'Medlemmer';

  @override
  String get addFaction => 'Legg til fraksjon';

  @override
  String get editFaction => 'Rediger fraksjon';

  @override
  String get noFactionsYet => 'Ingen fraksjoner lagt til ennå.';

  @override
  String get selectMembers => 'Velg medlemmer';

  @override
  String memberCount(int count) {
    return '$count Medlemmer';
  }

  @override
  String get addRelation => 'Legg til relasjon';

  @override
  String get editRelation => 'Rediger relasjon';

  @override
  String get relationType => 'Type';

  @override
  String get relationRomantic => '❤️ Romantisk';

  @override
  String get relationEnemy => '⚔️ Fiende';

  @override
  String get relationFamily => '👨‍👩‍👧 Familie';

  @override
  String get relationAlly => '🤝 Alliert';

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
  String get relationStrength => 'Relasjonsstyrke';

  @override
  String get relationDirection => 'Retning';

  @override
  String get oneWay => 'En vei';

  @override
  String get twoWay => 'Toveis';

  @override
  String get showAll => 'Alle';

  @override
  String get connections => 'forbindelser';

  @override
  String get noRelationsYet => 'Ingen karakterrelasjoner lagt til ennå.';

  @override
  String get selectCharacter => 'Velg Tegn';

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
  String get statusUnknown => 'Ukjent';

  @override
  String get firstAppearance => 'Første opptreden';

  @override
  String get firstAppearanceHint => 'Eks: kapittel 3';

  @override
  String get personalityTraits => 'Personlighetstrekk';

  @override
  String get addTrait => 'Legg til egenskap';

  @override
  String get traitName => 'Egenskapsnavn';

  @override
  String get traitNameHint => 'Eks: Mot';

  @override
  String get traitValue => 'Verdi (1-10)';

  @override
  String get characterGallery => 'Karaktergalleri';

  @override
  String get addImage => 'Legg til bilde';

  @override
  String get characterProfile => 'Karakterprofil';

  @override
  String get worldMap => 'Verdenskart';

  @override
  String get uploadMap => 'Last opp kart';

  @override
  String get addPin => 'Legg til pin';

  @override
  String get editPin => 'Rediger pin';

  @override
  String get pinTitle => 'Stedsnavn';

  @override
  String get pinDescription => 'Stedsbeskrivelse';

  @override
  String get noPinsYet => 'Ingen pins lagt til ennå.';

  @override
  String get noMapYet => 'Ingen verdenskart lastet opp ennå.';

  @override
  String get tapToAddPin => 'Trykk på kartet for å legge til en nål';

  @override
  String get authorControls => 'Forfatterkontroller';

  @override
  String get visibilitySettings => 'Synlighetsinnstillinger';

  @override
  String get hideItem => 'Skjul';

  @override
  String get showItem => 'Vis';

  @override
  String get spoilerProtection => 'Spoiler beskyttelse';

  @override
  String get visibleAfterChapter => 'Synlig etter kapittel';

  @override
  String get worldStats => 'Verdensstatistikk';

  @override
  String get hiddenItems => 'Skjulte elementer';

  @override
  String get visibleItems => 'Synlige gjenstander';

  @override
  String get exploreWorld => 'Utforsk verden';

  @override
  String get worldBuilding => 'World Building';

  @override
  String get noContentYet => 'Ingen innhold lagt til ennå.';

  @override
  String get writeToCreateStory => 'Skriv for å lage en historie';

  @override
  String get recordToCreateStory => 'Ta opp for å lage en historie';

  @override
  String get voiceNoteManagementDesc =>
      'Det er knyttet et stemmenotat til historien din. Hva vil du gjøre?';

  @override
  String get draftAutoLoaded => 'Utkast lastet automatisk';

  @override
  String get draftFound => 'Utkast funnet';

  @override
  String get draftRestoreQuestion =>
      'Du har et ulagret utkast. Vil du laste den?';

  @override
  String get noDelete => 'Nei, slett';

  @override
  String get yesLoad => 'Ja, Last';

  @override
  String get selectHint => 'Velg...';

  @override
  String get currentMembers => 'Nåværende medlemmer';

  @override
  String get charactersCount => 'telle tegn';

  @override
  String get wordCountLabel => 'telle ord';

  @override
  String get overview => 'Oversikt';

  @override
  String get analytics => 'Analytics';

  @override
  String get quickLook => 'Rask titt';

  @override
  String get likesNoun => 'Liker';

  @override
  String get commentsNoun => 'Kommentarer';

  @override
  String get libraryNoun => 'Bibliotek';

  @override
  String get authorNoteTab => 'Forfatterens notat';

  @override
  String get storyTip => 'Historietips';

  @override
  String get dashboardAuthorNoteDesc =>
      'Sørg for at forsidebildet ditt er av høy kvalitet. Lesere klikker på attraktive omslag 40 % mer.';

  @override
  String get formatInteractive => 'Interaktiv historie';

  @override
  String get formatStandard => 'Standard';

  @override
  String get interactiveStoryDesc =>
      'Lag en interaktiv fiksjon med forgrenede stier og forskjellige avslutninger basert på leserens valg.';

  @override
  String get standardStoryDesc =>
      'Tradisjonell lineær leseopplevelse skrevet kapittel for kapittel.';

  @override
  String get nodes => 'Noder';

  @override
  String get roadmap => 'Veikart';

  @override
  String get howToWriteInteractive => 'Hvordan skrive en interaktiv historie?';

  @override
  String get howToWriteStep1Title => 'Opprett startnode';

  @override
  String get howToWriteStep1Desc =>
      'Den første noden du legger til blir historiens inngangspunkt.';

  @override
  String get howToWriteStep2Title => 'Skriv historietekst';

  @override
  String get howToWriteStep2Desc =>
      'Skriv avsnittene leseren vil se inne i noden.';

  @override
  String get howToWriteStep3Title => 'Legg til beslutningsalternativer';

  @override
  String get howToWriteStep3Desc =>
      'Legg til knapper som \"Gå til venstre\", \"Gå til høyre\" for leseren.';

  @override
  String get howToWriteStep4Title => 'Koble noder sammen';

  @override
  String get howToWriteStep4Desc =>
      'Velg hvilken node hver beslutning fører til.';

  @override
  String get howToWriteStep5Title => 'Angi sluttpunkter';

  @override
  String get howToWriteStep5Desc =>
      'Merk noder der historien slutter som \'End Point\'.';

  @override
  String get gotItClose => 'Skjønner, nærme seg';

  @override
  String get totalNodes => 'Totale noder';

  @override
  String get endPoints => 'Sluttpunkter';

  @override
  String get noChoiceNodes => 'Ingen valg';

  @override
  String get unlinkedOptions => 'Koblet fra';

  @override
  String get fullyLinked => 'Fullt koblet';

  @override
  String get missingLink => 'Manglende lenke';

  @override
  String get noOptions => 'Ingen alternativer';

  @override
  String get endNode => 'Slutt node';

  @override
  String get unlinked => 'Koblet fra';

  @override
  String get notSet => 'Ikke satt';

  @override
  String nodeOptions(int count) {
    return 'Alternativer: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Er du sikker på at du vil slette denne noden og dens tilknyttede alternativer?';

  @override
  String get treeStartNode => 'Start node';

  @override
  String get treeNormalNode => 'Vanlig node';

  @override
  String get treeEndNode => 'Slutt node';

  @override
  String get treeWarning => 'Mangler/feil';

  @override
  String routeTo(String target) {
    return 'Mål: $target';
  }

  @override
  String get nodeEditor => 'Node Editor';

  @override
  String get addNode => 'Legg til ny node';

  @override
  String get editNode => 'Rediger node';

  @override
  String get nodeTitle => 'Nodetittel';

  @override
  String get nodeContent => 'Historieinnhold';

  @override
  String get nodeTitleHint => 'Eks: Den mørke skogen';

  @override
  String get nodeContentHint =>
      'Hva skjer i denne delen av historien? Beskriv scenen...';

  @override
  String get nodeIsEnd => 'Er dette et sluttpunkt?';

  @override
  String get nodeIsEndDesc =>
      'Hvis valgt, gis ingen alternativer, og historien slutter her.';

  @override
  String get options => 'Alternativer';

  @override
  String get addOption => 'Legg til alternativ';

  @override
  String get optionTextHint => 'Eks: Gå dypere inn i skogen';

  @override
  String get targetNodeNotSet => 'Målnoden er ikke angitt';

  @override
  String targetNodeSet(String target) {
    return 'Mål: $target';
  }

  @override
  String get selectTargetNode => 'Velg Målnode';

  @override
  String get nodeStartStart => 'Start på nytt';

  @override
  String nodeTransitions(int count) {
    return 'Trinn $count';
  }

  @override
  String get decisionRequired => 'Nødvendig vedtak:';

  @override
  String get noOptionForReader =>
      'Ingen alternativer lagt til for leseren her.';

  @override
  String get optionNotLinked =>
      'Dette alternativet er ikke knyttet til noen node ennå!';

  @override
  String get storyEnd => 'SLUTEN';

  @override
  String storyEndSteps(int count) {
    return 'Du nådde denne enden i $count trinn!';
  }

  @override
  String get storyEndChoices => 'Valgene dine førte deg til denne slutten.';

  @override
  String get playAgainDiff => 'Spill igjen med forskjellige valg';

  @override
  String get badgeInteractive => 'INTERAKTIV';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'LYDBOK';

  @override
  String get likeLoginRequired => 'Du må logge inn for å like.';

  @override
  String get giftLoginRequired => 'Du må logge inn for å sende en gave.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Mynter sendt til forfatter! Takk 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Kunne ikke sende gave: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Det oppstod en feil: $error';
  }

  @override
  String get targetNodeNotFound => 'Finner ikke målnoden.';

  @override
  String get noDataFound => 'Ingen data funnet.';

  @override
  String get goBack => 'Gå tilbake';

  @override
  String welcomeUser(String name) {
    return 'Velkommen, $name';
  }

  @override
  String get writeJourneyReady =>
      'Hva kan du gjøre i dag på din forfatterreise?';

  @override
  String get coAuthors => 'Medforfattere';

  @override
  String get addCoAuthor => 'Legg til';

  @override
  String get noCoAuthorsYet => 'Ingen medforfattere ennå.';

  @override
  String get searchUserHint => 'Søk med brukernavn...';

  @override
  String get coAuthorInviteTitle => 'Invitasjon med medforfatter';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName la deg til som medforfatter til historien \'$senderName\'!';
  }

  @override
  String get unnamedStory => 'Unavngitt historie';

  @override
  String get anonymousWriter => 'En forfatter';

  @override
  String currentlyEditing(String name) {
    return 'Redigerer nå: $name';
  }

  @override
  String get unnamedCoAuthor => 'Medforfatter';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Vi anbefaler å la minst 3 kapitler være ledige for Codex Originals. Hvis leserne liker de første kapitlene, vil de kjøpe resten av historien.';

  @override
  String get swipeUpForNextCody => 'Sveip opp for neste Cody\'s';

  @override
  String get featuresSection => 'FUNKSJONER';

  @override
  String get codexWrapped => 'Codex innpakket';

  @override
  String get codexWrappedDesc => 'Ditt årlige lesesammendrag';

  @override
  String get readingChallenges => 'Leseutfordringer';

  @override
  String get readingChallengesDesc => 'Sett dine lesemål';

  @override
  String get writingStreak => 'Skrivestrek';

  @override
  String get writingStreakDesc => 'Spor din daglige skrivevane';

  @override
  String get bookClubs => 'Bokklubber';

  @override
  String get bookClubsDesc => 'Les og diskuter sammen';

  @override
  String get writingMarathon => 'Skrivemaraton';

  @override
  String get writingMarathonDesc => 'Arrangementer i NaNoWriMo-stil';

  @override
  String get wrappedLoading => 'Oppsummerer året ditt...';

  @override
  String get wrappedNoData => 'Ikke nok data ennå';

  @override
  String get wrappedNoDataDesc =>
      'Fortsett å lese og skrive for å låse opp din Codex Wrapped!';

  @override
  String get wrappedSwipe => 'Sveip';

  @override
  String wrappedYourYear(int year) {
    return '$year var året ditt!';
  }

  @override
  String get wrappedStoriesRead => 'historier lest';

  @override
  String get wrappedTopGenre => 'Topp sjanger';

  @override
  String get wrappedTopGenreDesc => 'Sjangeren som stjal hjertet ditt';

  @override
  String get wrappedReadingTime => 'Total lesetid';

  @override
  String get wrappedReadingTimeDesc => 'timer brukt på å dykke ned i historier';

  @override
  String get wrappedWordsRead => 'Ordmaraton';

  @override
  String get wrappedWordsReadDesc => 'ord lest';

  @override
  String get wrappedWriterSoul => 'Forfatterens sjel';

  @override
  String get wrappedWriterSoulDesc => 'ord skrevet';

  @override
  String wrappedPercentile(int percentile) {
    return 'Du er i topp $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Blant Codex-lesere';

  @override
  String get wrappedLongestStreak => 'Lengste strek';

  @override
  String get wrappedLongestStreakDesc => 'påfølgende skrivedager - kjempebra!';

  @override
  String get quizTitle => 'Hvilken karakter er du?';

  @override
  String get quizDesc => 'Ta personlighetsquizen!';

  @override
  String get quizYouAre => 'Du er...';

  @override
  String quizShareText(String name) {
    return 'Jeg fikk $name! Hvilken karakter er du? #Kodeks';
  }

  @override
  String get quizChatBtn => 'Chat';

  @override
  String get quoteStudioTitle => 'Sitatkort';

  @override
  String get quoteStudioShareBtn => 'Del';

  @override
  String get quoteCardTitle => 'Sitatkort';

  @override
  String get quoteShare => 'Del';

  @override
  String get challengesTitle => 'Leseutfordringer';

  @override
  String get challengesEmpty => 'Ingen mål satt ennå';

  @override
  String get challengesEmptyDesc => 'Sett lesemål for å øke motivasjonen!';

  @override
  String get challengesAddGoal => 'Legg til mål';

  @override
  String get challengesPickGoal => 'Velg et mål';

  @override
  String get challengesSetTarget => 'Sett ditt mål';

  @override
  String challengesGoalSet(int target) {
    return 'Mål satt: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Lesemål';
  }

  @override
  String get challengeGenreExplorer => 'Sjangerutforsker';

  @override
  String get challengeNewAuthors => 'Ny forfatteroppdagelse';

  @override
  String get challengeReadingMarathon => 'Lesemaraton';

  @override
  String get challengeChapterHunter => 'Kapittel Hunter';

  @override
  String get streakTitle => 'Skrivestrek';

  @override
  String get streakDaysInRow => 'dager på rad';

  @override
  String streakLongest(int days) {
    return 'Lengste: $days dager';
  }

  @override
  String get streakCalendar => 'Skrive kalender';

  @override
  String get streakDailyGoal => 'Daglig mål';

  @override
  String get streakRecordStreak => 'Record Streak';

  @override
  String get streakFreezing => 'Streak fryser!';

  @override
  String get streakFreezingDesc =>
      'Du har ikke skrevet i dag. Redd streken din for 10 mynter!';

  @override
  String get streakRescue => 'Redning';

  @override
  String get streakRescued => 'Streak reddet! 🔥';

  @override
  String get streakNotEnoughCoins => 'Ikke nok mynter';

  @override
  String get streakLessLabel => 'Mindre';

  @override
  String get streakMoreLabel => 'Mer';

  @override
  String get streakWords => 'Ord';

  @override
  String get bookClubTitle => 'Bokklubber';

  @override
  String get bookClubDiscover => 'Oppdag';

  @override
  String get bookClubMine => 'Mine klubber';

  @override
  String get bookClubCreate => 'Opprett klubb';

  @override
  String get bookClubJoin => 'Bli med';

  @override
  String get bookClubJoined => 'Ble med i klubben! 🎉';

  @override
  String get bookClubCreated => 'Klubb opprettet! 🎉';

  @override
  String get bookClubNoClubs => 'Ingen klubber ennå. Lag den første!';

  @override
  String get bookClubNoJoined =>
      'Du har ikke meldt deg inn i noen klubber ennå';

  @override
  String get bookClubName => 'Klubbens navn';

  @override
  String get bookClubDescription => 'Beskrivelse';

  @override
  String get bookClubStoryId => 'Historie-ID (valgfritt)';

  @override
  String bookClubMembers(int count) {
    return '$count medlemmer';
  }

  @override
  String get liveReadingTitle => 'Live lesing';

  @override
  String get liveLabel => 'LIVE';

  @override
  String get liveListeners => 'lyttere';

  @override
  String get liveYouAreReading => 'Du leser';

  @override
  String get liveYouAreListening => 'Lytter';

  @override
  String get liveReading => 'Du leser';

  @override
  String get liveListening => 'Lytter';

  @override
  String get liveWriteMsg => 'Skriv en melding...';

  @override
  String get liveChatHint => 'Skriv inn en melding...';

  @override
  String get liveSessionEnded => 'Økten avsluttet';

  @override
  String get betaReaderTitle => 'Velg Beta-lesere';

  @override
  String get betaReaderInfo =>
      'Utvalgte lesere kan lese og kommentere kapitlet før det publiseres. Du kan velge opptil 5 personer.';

  @override
  String betaReaderSend(int count) {
    return 'Send ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Sendt til $count beta-lesere! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Ingen følgere funnet';

  @override
  String get betaInviteTitle => '📝 Beta-leseinvitasjon';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Du har blitt invitert til å lese \"$storyTitle\" — $storyTitle før den publiseres!';
  }

  @override
  String get marathonTitle => 'Skrivemaraton';

  @override
  String get marathonStyle => 'NaNoWriMo-stil';

  @override
  String get marathonActiveEvents => 'Aktive hendelser';

  @override
  String get marathonLeaderboard => '🏆 Leaderboard';

  @override
  String get marathonNoEvents => 'Ingen aktive arrangementer akkurat nå';

  @override
  String get marathonComingSoon => 'Stort maraton starter i november!';

  @override
  String get marathonJoin => 'Bli med';

  @override
  String marathonTargetWords(int target) {
    return 'Mål: $target ord';
  }

  @override
  String get marathonJoined => 'Du ble med på maraton! ✍️';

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
  String get giftChapterPrice => 'For 5 mynter';

  @override
  String get giftSearchUser => 'Søk etter bruker...';

  @override
  String get giftSendBtn => 'Send 🎁';

  @override
  String get giftNotEnoughCoins => 'Ikke nok mynter';

  @override
  String get giftAlreadyOwned =>
      'Denne brukeren eier allerede dette kapittelet';

  @override
  String get giftNotifTitle => '🎁 Kapittelgave!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender ga deg kapittelet \"$sender\"!';
  }

  @override
  String get audioComments => 'Lydkommentarer';

  @override
  String get audioCommentsRecord => 'Ta opp';

  @override
  String get audioCommentsStop => 'Stopp';

  @override
  String get audioCommentsEmpty =>
      'Ingen lydkommentarer ennå. Vær den første! 🎙️';

  @override
  String get audioCommentAdded => 'Lydkommentar lagt til!';

  @override
  String get spoilerLabel => '⚠️ Spoiler — Trykk for å avsløre';

  @override
  String purchaseBuyAll(int price) {
    return 'Kjøp alle ($price mynter)';
  }

  @override
  String get purchaseBuyAllDesc => 'Lås opp alle kapitler samtidig';

  @override
  String get purchaseBuyAllTitle => 'Kjøp alle kapitler';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Låse opp alle kapitler for $price-mynter? (20% rabatt!)';
  }

  @override
  String get purchaseBuyBtn => 'KJØP';

  @override
  String get purchaseSuccess => 'Alle kapitler er låst opp! 🎉';

  @override
  String get pdfExportTitle => 'Last ned som PDF';

  @override
  String get pdfExportDesc => 'Les historien offline';

  @override
  String get pdfGenerating => 'Genererer PDF...';

  @override
  String get pdfGenerateError => 'Kunne ikke generere PDF';

  @override
  String get voiceMappingTitle => 'Stemmekartlegging';

  @override
  String get voiceMappingSave => 'Lagre';

  @override
  String get voiceMappingInfo =>
      'Velg en annen stemme for hver karakter. Under TTS-lesing vil dialoger bli lest med den kartlagte stemmen.';

  @override
  String get voiceMappingSaved => 'Stemmekartlegginger lagret! 🎙️';

  @override
  String get voiceMappingNarrator => 'Forteller';

  @override
  String get fanficLabel => 'Fan Fiction';

  @override
  String get fanficOriginalStory => 'Originalhistorie';

  @override
  String get fanficBadge => 'FAN FICTION';

  @override
  String get fanficCreateLabel => 'Er dette en fan fiction?';

  @override
  String get fanficSelectOriginal => 'Velg den originale historien';

  @override
  String get storyViews => 'Visninger';

  @override
  String get storyLikes => 'Liker';

  @override
  String get storyStatus => 'Status';

  @override
  String get storyCompleted => 'Fullført';

  @override
  String get storyOngoing => 'Pågående';

  @override
  String get storyCopyright => 'Opphavsrett';

  @override
  String get storyAllRightsReserved => 'Alle rettigheter reservert';

  @override
  String get storyTargetAudience => 'Målgruppe';

  @override
  String get storyGeneral => 'Generelt';

  @override
  String storyChapter(int num) {
    return 'Kapittel $num';
  }

  @override
  String get settingsLibrary => 'Bibliotek';

  @override
  String get editorPicksManagement => 'Editor\'s Picks Management';

  @override
  String get editorPicksAddList => 'Legg til liste';

  @override
  String get editorPicksCreateNew => 'Opprett ny';

  @override
  String get editorPicksShowOnHome => 'Vis på Hjem';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Når denne funksjonen er av, vises ikke valg på hjemmesiden.';

  @override
  String get editorPicksNoneYet => 'Ingen redaktørens valg ennå';

  @override
  String get editorPicksGetStarted =>
      'Kom i gang med \"Legg til liste\" eller \"Opprett ny\"';

  @override
  String get editorPicksUntitled => 'Uten tittel';

  @override
  String get editorPicksUnknown => 'Ukjent';

  @override
  String editorPicksStoryCount(int count) {
    return '$count historier';
  }

  @override
  String get editorPicksDeactivate => 'Deaktiver';

  @override
  String get editorPicksActivate => 'Aktiver';

  @override
  String get editorPicksChangePriority => 'Endre prioritet';

  @override
  String get editorPicksEdit => 'Rediger';

  @override
  String get editorPicksDeleteLabel => 'Slett';

  @override
  String get editorPicksPriorityHint => 'Prioritet (høyere = topp)';

  @override
  String get editorPicksCancel => 'AVBRYT';

  @override
  String get editorPicksSave => 'SPAR';

  @override
  String get editorPicksDeleteTitle => 'Slett Pick';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" vil bli slettet. Er du sikker?';
  }

  @override
  String get editorPicksDeleteButton => 'SLETT';

  @override
  String get editorPicksImportPublicLists => 'Importer offentlige lister';

  @override
  String get editorPicksNoPublicLists => 'Fant ingen offentlige leselister';

  @override
  String get editorPicksUnnamed => 'uten navn';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator historier';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" lagt til redaktørens valg!';
  }

  @override
  String get editorPicksDefaultCurator => 'Codex-redaktører';

  @override
  String get editorPicksNewPickTitle => 'Nytt redaktørvalg';

  @override
  String get editorPicksTitleLabel => 'Tittel';

  @override
  String get editorPicksTitleHint => 'For regnværsdager...';

  @override
  String get editorPicksCuratorLabel => 'Redaktørens navn';

  @override
  String get editorPicksCoverUrlLabel => 'Forside-URL (valgfritt)';

  @override
  String get editorPicksTagsLabel => 'Tagger (kommaseparert)';

  @override
  String get editorPicksTagsHint => 'romantisk, eventyr';

  @override
  String get editorPicksCreateButton => 'SKAP';

  @override
  String get editorPicksCreatedSuccess => 'Nytt valg opprettet!';

  @override
  String get editorPicksEditTitle => 'Rediger valg';

  @override
  String get editorPicksCoverUrlShort => 'Forside-URL';

  @override
  String get editorPicksTagsShortLabel => 'Tagger (komma)';

  @override
  String get editorPicksUpdateButton => 'OPPDATERING';

  @override
  String get editorPicksSectionTitle => 'Redaktørens valg';

  @override
  String get storyDnaTitle => 'Din historie-DNA';

  @override
  String get storyDnaSubtitle => 'Dine lesevaner';

  @override
  String get writerStories => 'Historier';

  @override
  String get writerReads => 'Leser';

  @override
  String get writerFollowers => 'Følgere';

  @override
  String get searchInStories => 'Søk i historier...';

  @override
  String get collaboratorsTab => 'Samarbeidspartnere';

  @override
  String get quickActions => 'Raske handlinger';

  @override
  String get previewAction => 'Forhåndsvisning';

  @override
  String get finishAction => 'Fullfør';

  @override
  String get continueAction => 'Fortsett';

  @override
  String get mapTab => 'Kart';

  @override
  String get relationsTab => 'Relasjoner';

  @override
  String get detailedAnalysis => 'Detaljert analyse';

  @override
  String get analyticsSubtitle => 'Oppdag historien din og publikum.';

  @override
  String get editMetadata => 'Rediger metadata';

  @override
  String get markAsCompleted => 'Merk som fullført';

  @override
  String get markAsOngoing => 'Merk som pågående';

  @override
  String get dangerZone => 'Faresone';

  @override
  String get deleteStoryPermanently => 'Slett historien permanent';

  @override
  String get globalRanking => 'GLOBAL RANKING';

  @override
  String get newAudioChapterTitle => 'Nytt lydkapittel';

  @override
  String get untitledStory => 'Uten tittel';

  @override
  String get anAuthor => 'En forfatter';

  @override
  String get tapToContinue => 'Trykk for å fortsette';

  @override
  String get deleteDraft => 'Slett utkast';

  @override
  String get deleteDraftConfirm =>
      'Er du sikker på at du vil slette dette utkastet permanent?';

  @override
  String get deleteAction => 'Slett';

  @override
  String get analysisTab => 'Analyse';

  @override
  String get notEnoughChaptersForAnalysis => 'Ikke nok kapitler for analyse.';

  @override
  String get engagementScore => 'Engasjementspoeng';

  @override
  String get readingConsistency => 'Lesekonsistens';

  @override
  String get chapterTransitionRate => 'Kapittelovergangshastighet (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Administrer abonnement';

  @override
  String get mySubscribers => 'Mine abonnenter';

  @override
  String get mySubscribersDesc => 'Se abonnentene dine';

  @override
  String get appearance => 'Utseende';

  @override
  String get mySubscriptionsTitle => 'Mine abonnementer';

  @override
  String get webVersionBeta => 'NETTVERSJON (BETA)';

  @override
  String get webServer => 'Webserver';

  @override
  String webServerRunning(String url) {
    return 'Kjører: $url';
  }

  @override
  String get webServerDesc =>
      'Skriv historiene dine fra nettleseren på datamaskinen';

  @override
  String get addressCopied => 'Adressen er kopiert til utklippstavlen!';

  @override
  String get webVersionTitle => 'Codex webversjon';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'Codex webversjon er for tiden i beta og under aktiv utvikling. Denne funksjonen er eksklusivt tilgjengelig for forfattere som bruker appen.';

  @override
  String get whyWebVersion => 'Hvorfor nettversjon?';

  @override
  String get webFeature1 =>
      'Skriv komfortabelt på en stor skjerm – bruk skrivebordets brede skjerm og komplette tastatur for å skrive historiene dine mye mer effektivt.';

  @override
  String get webFeature2 =>
      'Øyeblikkelig synkronisering – alt du skriver på telefonen eller nettet vises umiddelbart på den andre plattformen.';

  @override
  String get webFeature3 =>
      'Profesjonell skriveerfaring – ta forfatteropplevelsen din til neste nivå med en bredere editor, avansert verktøylinje og skrivebordstilpasset grensesnitt.';

  @override
  String get connectionInfo => 'Tilkoblingsinfo';

  @override
  String get connectionDesc =>
      'Åpne adressen ovenfor i datamaskinens nettleser. Telefonen og datamaskinen må være på samme Wi-Fi-nettverk.';

  @override
  String get betaWarning =>
      'Noen funksjoner kan være begrenset under beta, eller det kan oppstå uventede feil. Den støtter 13 forskjellige språk, men det kan mangle oversettelser. Tilbakemeldingen din er veldig verdifull for oss.';

  @override
  String get okButton => 'OK';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeLight => 'Lys';

  @override
  String get themeDark => 'Mørkt';

  @override
  String get themeSystem => 'System';

  @override
  String get chooseTheme => 'Velg tema';

  @override
  String get followDeviceSetting => 'Følg enhetsinnstillingen';

  @override
  String get brightTheme => 'Lyst tema';

  @override
  String get darkThemeDesc => 'Mørkt tema';

  @override
  String get wrappedTotalReadTime => 'Total lesetid';

  @override
  String get wrappedReadHoursDesc => 'timer dykket ned i historier';

  @override
  String get wrappedWordMarathon => 'Ordmaraton';

  @override
  String get wrappedAuthorSoul => 'Forfatter Soul';

  @override
  String get wrappedWordsWrittenDesc => 'ord skrevet';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Topp $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Blant Codex-lesere';

  @override
  String wrappedStreakDays(int days) {
    return '$days dager';
  }

  @override
  String get wrappedStreakDesc => 'skrev fortløpende - fantastisk!';

  @override
  String get wrappedKeepExploring => 'Fortsett å utforske!';

  @override
  String get challengeYearlyBooksDesc =>
      'Hvor mange historier vil du lese i år?';

  @override
  String get challengeMonthlyGenres => 'Sjangerutforsker';

  @override
  String get challengeMonthlyGenresDesc =>
      'Les historier i forskjellige sjangre denne måneden';

  @override
  String get challengeNewAuthorsDesc => 'Oppdag nye forfattere i år';

  @override
  String get challengeReadingHours => 'Lesemaraton';

  @override
  String get challengeReadingHoursDesc => 'Hvor mange timer vil du lese i år?';

  @override
  String get challengeChaptersRead => 'Kapittel Hunter';

  @override
  String get challengeChaptersReadDesc =>
      'Hvor mange kapitler vil du fullføre i år?';

  @override
  String get challengeTypeTitle1 => 'Årlig lesemål';

  @override
  String get challengeTypeTitle2 => 'Sjangerutforsker';

  @override
  String get challengeTypeTitle3 => 'Ny forfatteroppdagelse';

  @override
  String get challengeTypeTitle4 => 'Lesemaraton';

  @override
  String get challengeTypeTitle5 => 'Kapittel Hunter';

  @override
  String get challengeTypeDesc1 => 'lese historier';

  @override
  String get challengeTypeDesc2 => 'oppdage forskjellige sjangre';

  @override
  String get challengeTypeDesc3 => 'oppdage nye forfattere';

  @override
  String get challengeTypeDesc4 => 'lese timer';

  @override
  String get challengeTypeDesc5 => 'fullfør kapitler';

  @override
  String get bookClubNotStarted => 'Ikke begynt ennå';

  @override
  String get bookClubDefaultName => 'Bokklubben';

  @override
  String get bookClubWeek1 => 'Uke 1';

  @override
  String get challengeDefault => 'utfordring';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Skriver...';

  @override
  String get startChatConversation =>
      'Send den første meldingen for å starte samtalen.';

  @override
  String get chatBubblePost => 'Post';

  @override
  String get chatBubblePostNotFound => 'Finner ikke innlegget';

  @override
  String get chatBubbleAnonymous => 'Anonym';

  @override
  String get chatBubbleStory => 'Historie';

  @override
  String get chatBubbleRead => 'Les';

  @override
  String get errorLoadingContent => 'Feil ved innlasting av innhold.';

  @override
  String get newLikeTitle => 'Ny Like!';

  @override
  String chapterWithNumber(int number) {
    return 'Kapittel $number';
  }

  @override
  String get nextChapter => 'NESTE KAPITTEL';

  @override
  String get prevChapter => 'FORRIGE KAPITTEL';

  @override
  String get shareSelectedText => 'Del valgt tekst';

  @override
  String get selectTextFirst => 'Velg tekst først';

  @override
  String get shareAsDiscussionDescription => 'Del som et innlegg i diskusjoner';

  @override
  String get shareStoryToFriendDescription => 'Send historien som en melding';

  @override
  String get selectTextToShare => 'Velg tekst å dele';

  @override
  String get autoArrange => 'Auto-arranger';

  @override
  String get factionPowerInfluence => 'Makt- og påvirkningsverdier';

  @override
  String get factionPower => 'Kraft';

  @override
  String get factionInfluence => 'Påvirkning';

  @override
  String get factionLeader => 'Fraksjonsleder';

  @override
  String get factionLeaderRole => 'Leder';

  @override
  String get factionNoLeaderSelected => 'Ingen leder valgt';

  @override
  String get factionNoLeader => 'Ingen leder';

  @override
  String get factionNoMembers =>
      'Det er ingen medlemmer i denne fraksjonen ennå.';

  @override
  String factionPowerPercent(String value) {
    return 'Fraksjonsstyrke: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Påvirkning: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Leder: $name';
  }

  @override
  String get factionPowerLabel => 'Kraft';

  @override
  String get factionInfluenceLabel => 'Påvirkning';

  @override
  String get timelineDateLabel => 'Dato/klokkeslett';

  @override
  String get mapLoadError => 'Kartet kunne ikke lastes (CORS / Network)';

  @override
  String get mapCartographyPanel => 'KARTOGRAFI PANEL';

  @override
  String get mapAllLocations => 'Alle steder';

  @override
  String get mapNoLocationsFound => 'Ingen steder funnet.';

  @override
  String get mapPinLocationType => 'Plasseringstype';

  @override
  String get mapPinDefault => 'Standard punkt';

  @override
  String get mapPinCastle => 'Slott / høyborg';

  @override
  String get mapPinCity => 'By / bygd';

  @override
  String get mapPinForest => 'Skog / Region';

  @override
  String get mapPinDungeon => 'Fangehull / kjeller';

  @override
  String get mapPinTemple => 'Tempel / hellig område';

  @override
  String get relationTreeView => 'Familietre';

  @override
  String get relationNetworkView => 'Relasjonsnettverk';

  @override
  String generationLevel(int level) {
    return 'Generasjon $level';
  }

  @override
  String get spouse => 'Ektefelle';

  @override
  String get siblings => 'Søsken';

  @override
  String get descendants => 'Etterkommere';

  @override
  String get ancestors => 'Forfedre';

  @override
  String get familyTreeTab => 'Familietre';

  @override
  String get moreFamilyTrees => 'Mer';

  @override
  String get createFamilyTree => 'Lag slektstre';

  @override
  String get familyTreeName => 'Familienavn';

  @override
  String get familyTreeNameHint => 'f.eks. Crawley-familien';

  @override
  String get addFamilyMember => 'Legg til medlem';

  @override
  String get editFamilyMember => 'Rediger medlem';

  @override
  String get memberName => 'Navn';

  @override
  String get memberNameHint => 'Skriv inn personens navn';

  @override
  String get relatedTo => 'Relatert til';

  @override
  String get relationLabelTitle => 'Forhold';

  @override
  String get relationLabelHint =>
      'f.eks. Sønn, datter, ektefelle, barnebarn...';

  @override
  String get familyFounder => 'Familiegrunnlegger';

  @override
  String get noFamilyTreesYet => 'Ingen slektstrær opprettet ennå.';

  @override
  String get noMembersYet =>
      'Ingen medlemmer i dette treet ennå.\nStart med å legge til grunnleggeren.';

  @override
  String get deleteFamilyTree => 'Slett slektstreet';

  @override
  String get deleteMember => 'Slett medlem';

  @override
  String get familyTreeDeleteConfirm =>
      'Er du sikker på at du vil slette dette slektstreet og alle dets medlemmer?';

  @override
  String get memberDeleteConfirm =>
      'Er du sikker på at du vil slette dette medlemmet?';

  @override
  String get familyTreeCreated => 'Slektstre opprettet.';

  @override
  String get selectNone => 'Ingen (Root Ancestor)';

  @override
  String get founderLabel => 'Grunnlegger';

  @override
  String get swipeUpDiscover => 'Sveip opp for å oppdage';

  @override
  String get postSaved => 'Innlegget er lagret!';

  @override
  String get postUnsaved => 'Innlegg fjernet fra lagret.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Daglige sveip til venstre: $count';
  }

  @override
  String get matchEveryone => 'Alle sammen';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Delt interesse: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Delt fiksjonssmak ✍️';

  @override
  String get authorCompatibility => 'Forfatterkompatibilitet ✨';

  @override
  String get itsAMatch => 'DET ER EN KAMP! 🎉';

  @override
  String get icebreakerPrompt =>
      'Icebreaker: Spør dem:\n\"Hva inspirerer deg mest når du skriver?\" ✍️';

  @override
  String get addBook => 'Legg til bok';

  @override
  String get matchProfilePreviewReason => 'Forhåndsvisning av profil ✨';

  @override
  String get profileDefaultName => 'Navn';

  @override
  String get genrePsychology => 'Psykologi';

  @override
  String get genrePersonalGrowth => 'Personlig vekst';

  @override
  String get focusModeTitle => 'Fokusmodus (Pomodoro)';

  @override
  String get focusModeTooltip => 'Fokusmodus (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Still inn lesetiden og hold fokus. Du vil tjene 25 XP når tiden er ute!';

  @override
  String get focusModeComplete =>
      'Du har fullført fokusmodus! Du har tjent 25 XP.';

  @override
  String get focusModeCongrats => 'Gratulerer!';

  @override
  String get focusModeClose => 'Lukk';

  @override
  String get focusModePause => 'Pause';

  @override
  String get focusModeResume => 'Fortsett';

  @override
  String get focusModeStop => 'Stopp';

  @override
  String get focusModeTestLabel => '10 sek (testmodus)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Min';
  }

  @override
  String get messagesTab => 'Meldinger';

  @override
  String get newDiscussion => 'NY DISKUSJON';

  @override
  String get filters => 'FILTRE';

  @override
  String get allPosts => 'Alle innlegg';

  @override
  String get popularTopics => 'Populære emner';

  @override
  String get myPosts => 'Mine innlegg';

  @override
  String get communityFeed => 'Fellesskapsfeed';

  @override
  String get searchDiscussionsHint => 'Søk i diskusjoner...';

  @override
  String get popupAnnouncements => 'Popup-kunngjøringer';

  @override
  String get popupAnnouncementsDesc =>
      'Administrer egendefinerte popup-vinduer for kunngjøringer som vises til brukere ved app- og nettstart.';

  @override
  String get newPopupAnnouncement => 'Ny popup-kunngjøring';

  @override
  String get editPopupAnnouncement => 'Rediger kunngjøring';

  @override
  String get popupTitle => 'Kunngjøringstittel';

  @override
  String get popupMessage => 'Kunngjøringsmelding';

  @override
  String get popupImageUrl => 'Bannerbilde-URL (valgfritt)';

  @override
  String get popupButtonText => 'Knappetekst';

  @override
  String get popupActionUrl => 'Handlingslenke (URL – valgfritt)';

  @override
  String get popupActiveDays => 'Visningsvarighet';

  @override
  String get popupPlatform => 'Målplattform';

  @override
  String get popupAllPlatforms => 'Alle plattformer';

  @override
  String get popupOnlyMobile => 'Kun mobil';

  @override
  String get popupOnlyWeb => 'Bare web';

  @override
  String get popupPublishNow => 'Publiser nå';

  @override
  String get popupAutoTranslateAll => 'Oversett til alle språk';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Vellykket automatisk oversatt til 13 språk! Sjekk fanene for å se gjennom.';

  @override
  String get popupPreview => 'Forhåndsvisning';

  @override
  String get popupPreviewMode => 'Forhåndsvisningsmodus (administratortest)';

  @override
  String get popupStatistics => 'Statistikk';

  @override
  String get popupViews => 'Visninger';

  @override
  String get popupClicks => 'Klikk';

  @override
  String get popupCtr => 'Klikkfrekvens (CTR)';

  @override
  String get popupRemainingDays => 'Gjenværende varighet';

  @override
  String get popupUnlimited => 'Ubegrenset / Ubestemt';

  @override
  String get popupResetStats => 'Tilbakestill statistikk';

  @override
  String get popupDeleteConfirm =>
      'Er du sikker på at du vil slette denne kunngjøringen?';

  @override
  String get popupResetStatsConfirm =>
      'Er du sikker på at du vil tilbakestille statistiske tellere?';

  @override
  String get popupNoAnnouncements => 'Ingen popup-kunngjøringer lagt til ennå.';

  @override
  String get popupInspectNow => 'Inspiser nå';

  @override
  String get subscriptionMobileOnlyNotice =>
      'For å abonnere på forfatteren og få tilgang til premiuminnhold, vennligst bruk Codex-mobilappen.';

  @override
  String get subscriptionRequiredNotice =>
      'Abonnementssøknaden er ikke godkjent eller aktiv.';

  @override
  String get directMessages => 'Direkte meldinger';

  @override
  String get selectChatToStart =>
      'Velg en samtale fra listen for å begynne å chatte.';

  @override
  String get searchChats => 'Søk etter chatter eller brukere...';

  @override
  String get typeYourMessage => 'Skriv inn en melding...';

  @override
  String get onlineNow => 'Online';

  @override
  String get adminPortal => 'Codex Admin Portal';

  @override
  String get adminPortalSubtitle =>
      'Komplett system-, innholds- og brukeradministrasjonssenter';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Slett historie';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Den sender emoji-blomstvarsler i henhold til brukernes enhetsspråk.';

  @override
  String get profilBasariylaTamamlandi => 'Profilen er fullført!';

  @override
  String get yetkisizErisim => '⛔ UAUTORISERT TILGANG';

  @override
  String get yeniHikayeBaslat => 'Start ny historie';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Stort bilde som vises øverst på profilen din. Anbefalt: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Varsling sendt for å telle bruker!';

  @override
  String get buHikayeYetiskinIcerik =>
      'Denne historien inneholder vokseninnhold.';

  @override
  String get gider => 'KOSTNAD';

  @override
  String get dugumKaydedildi => 'Noden er lagret.';

  @override
  String get str1Bolum => '1 episode';

  @override
  String get yeniBolumYaz => 'Skriv et nytt kapittel';

  @override
  String get hikayeYayinlansinMi => 'Publisere historien?';

  @override
  String get kanalBulunamadi => 'Finner ikke kanalen.';

  @override
  String get str7Gun1Hafta => '7 dager (1 uke)';

  @override
  String get hataNexterror => 'Feil: neste.feil';

  @override
  String get paraKazanmaSatinAlma => 'Tjene penger, innkjøp og ansvar';

  @override
  String get istatistiklerSifirlandi => 'Statistikken er tilbakestilt.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Ingen kommentarer ennå.\\nVær den første til å kommentere!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Håndfri smart rulling';

  @override
  String get bolumBasligiYazin => 'Skriv en seksjonstittel...';

  @override
  String get hikayeyiSil1 => 'SLETT HISTORIE';

  @override
  String get bosBolumEkle => 'Legg til tom seksjon';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Du kan ikke sende gaver til din egen historie!';

  @override
  String get ortalamaOkumaSuresi => 'GJENNOMSNITTLIG LESETID';

  @override
  String get kapakFotografiGuncellendi => 'Forsidebildet er oppdatert!';

  @override
  String get buHikayeIcinHediye =>
      'Gavesendingsfunksjonen er ikke aktiv for denne historien.';

  @override
  String get henuzTartismaBulunmuyor => 'Det er ingen diskusjoner ennå.';

  @override
  String get girisYapmalisiniz => 'Du må logge inn.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Veiviseren har forberedt eventyret ditt!';

  @override
  String get magazaUrunIdSku => 'Butikkprodukt-ID (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder => 'SEND VARSEL TIL ALLE BRUKERE';

  @override
  String get bolumleriYonet => 'Administrer seksjoner';

  @override
  String get girisYapmanizGerekiyor => 'Du må logge inn';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Når du legger til noder, vil veikartet bli opprettet automatisk.';

  @override
  String get islemYapiliyor => 'Transaksjon pågår...';

  @override
  String get ulkeDagilimi => '🌍 LANDSDISTRIBUSJON';

  @override
  String get tarihformatdatedata => 'DATO: _formatDato(data[';

  @override
  String get metinKopyalandi => 'Tekst kopiert';

  @override
  String get secenekI1Orn => 'Alternativ i + 1 (eks.: Flytt til venstre)';

  @override
  String get profilFotografi => 'Profilbilde';

  @override
  String get sonGuncellenen => 'Sist oppdatert';

  @override
  String get sesDosyasiBasariylaYuklendi => 'Lydfilen er lastet opp.';

  @override
  String get buyut => 'forstørre';

  @override
  String get hikayeBasariylaSilindi => 'Historien er slettet.';

  @override
  String get henuzKullaniciDilVerisi => 'Det er ingen brukerspråkdata ennå.';

  @override
  String get codexYoneticiKonsolu => 'Codex administrasjonskonsoll';

  @override
  String get str30Gun1Ay => '30 dager (1 måned)';

  @override
  String get sesEsleme => 'Stemmematching';

  @override
  String get pleaseSelectAChannel => 'Velg et kanalbilde';

  @override
  String get coinMiktari => 'MYNTBELØP';

  @override
  String get siralamayiGuncelle => 'Oppdater rangering';

  @override
  String get str2026CodexTumHaklari =>
      '© 2026 Codex. Alle rettigheter forbeholdt.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Stemmen din er registrert! Historiens skjebne blir bestemt.';

  @override
  String get gelir => 'INNTEKT';

  @override
  String get birMesajYazinGondermek =>
      'Skriv inn en melding... (Enter for å sende, Shift+Enter for ny linje)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Administrer kontosikkerhet og brukerpreferanser.';

  @override
  String get profilFotografiGuncellendi => 'Profilbildet er oppdatert!';

  @override
  String get profiliGor => 'Se profil';

  @override
  String get gelismisOzellikler => 'AVANSERTE FUNKSJONER';

  @override
  String get sekmeBulunamadi => 'Fanen ble ikke funnet';

  @override
  String get appleGirisHatasiE => 'Apple-påloggingsfeil: e';

  @override
  String get profiliGoruntule => 'Se profil';

  @override
  String get detayIcinTikla => 'Klikk for detaljer';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Slå AI-funksjoner på/av for alle brukere.';

  @override
  String get str1BuradanBasla => '1. START HER';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Er du sikker på at du vil logge ut av kontoen din?';

  @override
  String get ornekAlintiEkle => '🎲 Legg til et eksempeltilbud';

  @override
  String get str3Gun => '3 dager';

  @override
  String get hikayeDallanmaHaritasi => 'Historieforgreningskart';

  @override
  String get enCokOkunan10 => 'Topp 10 mest leste historier';

  @override
  String get yazarVeyaKullaniciAra => 'Søk etter forfatter eller bruker...';

  @override
  String get buyuMaceraOkulVe =>
      'Magi, eventyr, skole og oppslukende universer';

  @override
  String get ornCodex32Buyuk => 'Eks: Codex 3.2 stor oppdatering!';

  @override
  String get yeniBolumOlusturVe => 'Opprett og monter ny partisjon';

  @override
  String get otomatikTaslakOlusturur => 'Oppretter automatisk utkast';

  @override
  String get yorumunuzuYazin => 'Skriv din kommentar...';

  @override
  String get lutfenBirHikayeSecin => 'Velg en historie.';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'Publiser som en betalt historie';

  @override
  String get degistir => 'Endre';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Varsling sendt for å telle bruker på språk[selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi => 'Finner ingen filer å spille av';

  @override
  String get yoneticiPaneliniAc => 'Åpne Admin Panel';

  @override
  String get siralama => 'Arrangement';

  @override
  String get henuzMesajinizYok => 'Du har ingen meldinger ennå';

  @override
  String get str10801620Onerilir => '1080×1620 anbefales';

  @override
  String get okumaHizi => 'Lesehastighet';

  @override
  String get lutfenEnAzBir =>
      'Fyll ut tittelen og kunngjøringsteksten på minst ett språk.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Henvisningslenke (URL – felles for alle språk)';

  @override
  String get str14Gun2Hafta => '14 dager (2 uker)';

  @override
  String get str10Bolum => '10 episoder';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'Det er ingen kjønnsdata ennå.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Plattformregler, bruksvilkår og personvernregler.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Sirkulær avatar som vises i historiene og kommentarene dine.';

  @override
  String get sehirDagilimi => '🏙️ BYDISTRIBUSJON';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Sender varsel til alle brukere.';

  @override
  String get tumHayaletVerileriSiler =>
      'Sletter alle spøkelsesdata og synkroniserer tellerne til ekte data.';

  @override
  String get altin => 'Gull';

  @override
  String get enCokBegenilen => 'Mest likt';

  @override
  String get magazaUrunId => 'BUTIKKPRODUKT-ID';

  @override
  String get enFazla2Secenek => 'Maks 2 alternativer';

  @override
  String get kisaBirAltNot =>
      'Du kan legge til en kort fotnote eller kontekst.';

  @override
  String get kapakResmiSec => 'Velg Forsidebilde';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Kunngjøringstekst som skal vises til brukere...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Er du sikker på at du vil slette denne delen? Denne handlingen kan ikke angres.';

  @override
  String get nasilYapilir => 'Hvordan?';

  @override
  String get dileOzelBildirim => 'SPRÅKSPESIFIK MERKNAD';

  @override
  String get fotografYuklenemediE => 'Kunne ikke laste inn bildet: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Ny seksjon opprettet og koblet til: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Ingen meldinger er sendt til kanalen ennå.';

  @override
  String get ozelBirArkaPlan =>
      'Last opp et tilpasset bakgrunnsbilde eller tilpass fargeoverganger.';

  @override
  String get yeniDuyuru => 'NY KUNNGJØRING';

  @override
  String get str90Gun3Ay => '90 dager (3 måneder)';

  @override
  String get duyuruSilindi => 'Kunngjøringen er slettet.';

  @override
  String get hataSnapshoterror => 'Feil: snapshot.error';

  @override
  String get yorumGonderilemedi => 'Kommentar kunne ikke sendes.';

  @override
  String get duyuruyuSil => 'Slett kunngjøring';

  @override
  String get buHikayeyeIlkYorumu =>
      'Vær den første til å kommentere denne historien!';

  @override
  String get ilkBolumuYaz => 'Skriv det første kapittelet';

  @override
  String get gelismisDuzenleyici => 'Avansert redaktør';

  @override
  String get bildirimIcerigi => 'Varslingsinnhold';

  @override
  String get bolumBasligi => 'Deltittel...';

  @override
  String get buHikayeninTelifHaklari =>
      'Opphavsretten til denne historien tilhører meg.';

  @override
  String get coinMiktari1 => 'Mengde mynter';

  @override
  String get sesEslemeleriKaydedildi => 'Stemmetreff tatt opp!';

  @override
  String get str3YazarNotuAciklama =>
      '3. Forfatterens notat/beskrivelse (valgfritt)';

  @override
  String get kirpBaslangic => 'Trim Start';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Tjen penger på verkene dine, øk forfatterstatusen din og delta i arrangementer.';

  @override
  String get enCokOkunan => 'Mest leste';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Flerspråklig popup-kunngjøring publisert vellykket!';

  @override
  String get sesliOkumaTts => 'Les høyt (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (valutaSym)';

  @override
  String get onizleTest => 'Forhåndsvisning (test)';

  @override
  String get ceviriHatasiE => 'Oversettelsesfeil: e';

  @override
  String get hataE => 'Feil: e';

  @override
  String get sesDosyasiSecilirkenHata => 'Feil ved valg av lydfil: e';

  @override
  String get konumAlinamadiE => 'Kunne ikke hente plassering: e';

  @override
  String get kayitSirasiVerileriniOnarir => 'Reparasjoner lagrer sekvensdata.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Vellykket levert til alle brukere.';

  @override
  String get anaSayfayaDon => 'Gå tilbake til hjemmesiden';

  @override
  String get yeniSohbetBaslat => 'Start ny chat';

  @override
  String get satis => 'SALG';

  @override
  String get vazgec => 'Avbryt';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Skriv en kraftfull setning eller sitat som vil fange lesernes oppmerksomhet.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Oppgrader for en annonsefri opplevelse, eksklusive episoder og mer.';

  @override
  String get koleksiyonAdi => 'Samlingens navn...';

  @override
  String get yeniYorum => 'Ny kommentar';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Historien din vil bli synlig for leserne. Vil du fortsette?';

  @override
  String get kucult => 'redusere';

  @override
  String get sistemOnarildiResult => '✅ System reparert: resultat[';

  @override
  String get topluSistemMesaji => 'Bulk systemmelding';

  @override
  String get str365Gun1Yil => '365 dager (1 år)';

  @override
  String get burasiHenuzBaglanmadi => 'Dette stedet er ikke tilkoblet ennå!';

  @override
  String get dileOzelTopluBildirim => 'Språkspesifikk massevarsling';

  @override
  String get mesajIcerigi => 'Meldingsinnhold';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Episoder du kan lytte til fra mesterstemmeskuespillere';

  @override
  String get ayarlarYakindaEklenecek => 'Innstillinger vil bli lagt til snart';

  @override
  String get simdiYukselt => 'OPPGRADER NÅ';

  @override
  String get yorumBegenisi => 'Kommenter liker';

  @override
  String get oynatmaHatasiE => 'Avspillingsfeil: e';

  @override
  String get gorselAfisUrlIstege =>
      'Bilde-/bannernettadresse (valgfritt – vanlig)';

  @override
  String get hemenBaslayalim => 'La oss komme i gang nå!';

  @override
  String get gecersizGorselUrl => '⚠️ Ugyldig bilde-URL';

  @override
  String get ileri => 'Fremover';

  @override
  String get gumus => 'Sølv';

  @override
  String get yazarlar => 'Forfattere';

  @override
  String get siteyeDon => 'Gå tilbake til nettstedet';

  @override
  String get destekYaniti => 'Support Response';

  @override
  String get kesifAkisindaAlintiPaylasin => 'Del sitater i oppdagelsesfeeden';

  @override
  String get str1HikayeBaglantisiIstege => '1. Historiekobling (valgfritt)';

  @override
  String get usernameStreakGunSeri => '@brukernavn • 🔥 seriedagserie • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Fornyes automatisk månedlig';

  @override
  String get ornIncele => 'Eks: anmeldelse';

  @override
  String get yetiskinIcerik18 => 'Vokseninnhold (18+)';

  @override
  String get yorumunuzGonderildi => 'Din kommentar er sendt!';

  @override
  String get baskaBirHikayedenIlham => 'Inspirert av en annen historie';

  @override
  String get baslikVeIcerikBos => 'Tittel og innhold kan ikke være tomme!';

  @override
  String get lutfenOnceBirDilde =>
      'Skriv tittel og melding på ett språk først, og oversett deretter automatisk.';

  @override
  String get herkeseGonder => 'SEND TIL ALLE';

  @override
  String get kapakFotografi => 'Forsidebilde';

  @override
  String get cikar => 'INTERESSE';

  @override
  String get henuzYasVerisiBulunmuyor => 'Det er ingen aldersdata ennå.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Tittel (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => 'Skriv inn et sitat eller teaser-tekst.';

  @override
  String get mesajiniz => 'Din melding...';

  @override
  String get hataOlustuE => 'Feil oppstod: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Varsler blir sendt...';

  @override
  String get yalnizcaCodex => 'Bare Codex';

  @override
  String get toplulugunEnCokOkudugu =>
      'Historiene samfunnet leser og snakker mest om';

  @override
  String get ortakliktanCikar => 'Avslutt partnerskap';

  @override
  String get bolumKaydedildi => 'Episode tatt opp';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Få tilgang til systemadministrasjon, moderering, økonomi og utstillingsverktøy.';

  @override
  String get alintilandi => 'Sitert';

  @override
  String get dahaFazlaGor => 'Se mer';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'Start med veiviseren (intro + 2 avslutninger)';

  @override
  String get str1Gun => '1 dag';

  @override
  String get gorselGonder => 'Send bilde';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'DET ER INGEN VENTENDE ABONNEMENTSSØKNADER.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Lydhistorier og fortellinger';

  @override
  String get bolumSilindi => 'Seksjon slettet';

  @override
  String get ornHarikaHaber => 'Eks: Gode nyheter! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Detaljer historien din og del den med verden';

  @override
  String get hikayeleriniKesfetYazVe => 'Oppdag, skriv og del historiene dine.';

  @override
  String get hikayeyiGoruntule => 'Se historien';

  @override
  String get bildirimBasligi => 'Meldingstittel';

  @override
  String get ornYeniBolumYayinlandi =>
      'Eks: Den nye episoden er sluppet, les den nå! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Nye skinnende forfattere av samfunnet';

  @override
  String get silinecek => 'Vil bli slettet';

  @override
  String get buPaneleErismekIcin =>
      'Du må logge inn for å få tilgang til dette panelet.';

  @override
  String get str2AlintiTeaserMetni => '2. Sitat & Teaser-tekst';

  @override
  String get henuzAktifOkurVerisi => 'Det er ingen aktive leserdata ennå.';

  @override
  String get tirnakIcineAl => '❝ Sett den i anførselstegn';

  @override
  String get ornBolum4 => 'Eks: kapittel 4';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ Flerspråklig kunngjøring oppdatert!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ tell bruker oppdatert, reparert manglende profil!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Skjulte perler med høy score som venter på å bli oppdaget';

  @override
  String get fiyat => 'PRIS (\\)';

  @override
  String get kirpBitisSil => 'Trim slutt (slett)';

  @override
  String get kapsamliSistemOnarimi => 'Omfattende systemreparasjon';

  @override
  String get romanVeyaOykuKurgusu => 'Lag en roman eller novelle';

  @override
  String get str4GorselDegradeTasarimi => '4. Visual & Gradient Design';

  @override
  String get henuzBolumEklenmemis => 'Ingen kapitler er lagt til ennå.';

  @override
  String get lutfenBirAlintiVeya1 => 'Skriv et sitat eller tekstutdrag.';

  @override
  String get teaserPaylas => 'Del teaser';

  @override
  String get monetizationAndResponsibilities =>
      'Tjene penger, innkjøp og ansvar';

  @override
  String get voiceMappingsSaved => 'Stemmetreff tatt opp!';

  @override
  String get storyLinkOptional => '1. Historiekobling (valgfritt)';

  @override
  String get quoteTeaserTextTitle => '2. Sitat & Teaser-tekst';

  @override
  String get writeCatchySentenceOrQuote =>
      'Skriv en kraftfull setning eller sitat som vil fange lesernes oppmerksomhet.';

  @override
  String get authorNoteOptional =>
      '3. Forfatterens notat/beskrivelse (valgfritt)';

  @override
  String get addShortNoteOrContext =>
      'Du kan legge til en kort fotnote eller kontekst.';

  @override
  String get imageAndGradientDesign => '4. Visual & Gradient Design';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Last opp et tilpasset bakgrunnsbilde eller tilpass fargeoverganger.';

  @override
  String get copyrightBelongsToMe =>
      'Opphavsretten til denne historien tilhører meg.';

  @override
  String get matureContent18 => 'Vokseninnhold (18+)';

  @override
  String get storyContainsMatureContent =>
      'Denne historien inneholder vokseninnhold.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Eksklusiv serie som du kun kan lese på Codex';

  @override
  String get mostReadAndDiscussedStories =>
      'Historiene samfunnet leser og snakker mest om';

  @override
  String get top10ReadStories => 'Topp 10 mest leste historier';

  @override
  String get audioStoriesAndNarrations => '🎙️ Lydhistorier og fortellinger';

  @override
  String get episodesNarratedByMasters =>
      'Episoder du kan lytte til fra mesterstemmeskuespillere';

  @override
  String get magicAdventureSchoolUniverses =>
      'Magi, eventyr, skole og oppslukende universer';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Nye skinnende forfattere av samfunnet';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Skjulte perler med høy score som venter på å bli oppdaget';

  @override
  String get manageAccountSecurityPreferences =>
      'Administrer kontosikkerhet og brukerpreferanser.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Tjen penger på verkene dine, øk forfatterstatusen din og delta i arrangementer.';

  @override
  String get platformRulesTermsPrivacy =>
      'Plattformregler, bruksvilkår og personvernregler.';

  @override
  String get accessAdminToolsAndFinance =>
      'Få tilgang til systemadministrasjon, moderering, økonomi og utstillingsverktøy.';

  @override
  String get startNewStory => 'Start ny historie';

  @override
  String get createNovelOrStoryPlot => 'Lag en roman eller novelle';

  @override
  String get shareQuoteInExploreFeed => 'Del sitater i oppdagelsesfeeden';

  @override
  String get supportReply => 'Support Response';

  @override
  String get invalidImageUrlWarning => '⚠️ Ugyldig bilde-URL';

  @override
  String get incomeHeader => 'INNTEKT';

  @override
  String get expenseHeader => 'GÅR';

  @override
  String get salesHeader => 'SALG';

  @override
  String get bulkSystemMessage => 'Bulk systemmelding';

  @override
  String get sendsNotificationToAllUsers => 'Sender varsel til alle brukere.';

  @override
  String get languageSpecificBulkNotification => 'Språkspesifikk massevarsling';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Den sender emoji-blomstvarsler i henhold til brukernes enhetsspråk.';

  @override
  String get updateRankings => 'Oppdater rangering';

  @override
  String get repairsRecordOrderData => 'Reparasjoner lagrer sekvensdata.';

  @override
  String get comprehensiveSystemRepair => 'Omfattende systemreparasjon';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Sletter alle spøkelsesdata og synkroniserer tellerne til ekte data.';

  @override
  String get coverPhotoLabel => 'Forsidebilde';

  @override
  String get coverPhotoDesc =>
      'Stort bilde som vises øverst på profilen din. Anbefalt: 1500x500px';

  @override
  String get profilePhotoLabel => 'Profilbilde';

  @override
  String get profilePhotoDesc =>
      'Sirkulær avatar som vises i historiene og kommentarene dine.';

  @override
  String get silverTier => 'sølv';

  @override
  String get goldTier => 'gull';

  @override
  String get payAction => 'BETAL';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Denne handlingen kan ikke angres. Historien din, dens kapitler og karakterer blir fullstendig slettet.';

  @override
  String get sendAction => 'SEND';

  @override
  String get quotedLabel => 'Sitert';

  @override
  String get likesLabel => 'liker';

  @override
  String get commentLikesLabel => 'Kommenter liker';

  @override
  String get newReplyLabel => 'Nytt svar';

  @override
  String get chaptersHeader => 'SEKSJONER';

  @override
  String get appearanceHeader => 'VISNING';

  @override
  String get libraryNav => 'bibliotek';

  @override
  String get evetOkumaEkraninda => 'Ja! På leseskjermen';

  @override
  String get epikDunyalar => 'Episke verdener';

  @override
  String get kaldiginYerdenDevamEt => 'Fortsett der du slapp';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Tiden var en illusjon; Vi var to sjeler tapt i den illusjonen.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'For å redigere prisinnstillinger må du først ha publisert et betalt originalverk fra forfatterportalen.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Du må kanskje få den fra eller bare MainScreen';

  @override
  String get sifremiUnuttum => 'Glemt passordet mitt?';

  @override
  String get kalbimeDanisirim => 'Jeg rådfører meg med hjertet mitt';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World er en spesiell seksjon som lar deg detaljere universet til en historie. Den har tre faner:\\n\\n• Karakterer: Profiler, egenskaper og relasjoner til karakterene i historien.\\n• Verden og ordbok: Termer, steder og konsepter som er spesifikke for historien.\\n• Tidslinje: Kronologisk rekkefølge av hendelsene i historien.\\n\\nPå historiens detaljside.';

  @override
  String get tartismaCodex => 'Diskusjon - Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Kapittel';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Forfattermerkefeil: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'YTELSESMETRIKK';

  @override
  String get hikayeDiliniSecin => 'Velg historiespråk';

  @override
  String get maceraVeKesif => 'Eventyr og utforskning';

  @override
  String get baglanmadi => 'Ikke tilkoblet!';

  @override
  String get islemIptalEdildi => 'Transaksjonen er kansellert.';

  @override
  String get googlePlayStoreGuvenli => 'Google Play Store Sikker betaling';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Registrert bruker';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Slutttiden må ligge foran starten!';

  @override
  String get kuslar => 'fugler';

  @override
  String get ispanya => 'Spania';

  @override
  String get ctrOrani => 'CTR rate';

  @override
  String get premium => 'Premium\\';

  @override
  String get hizliGecildi => 'DET VAR RASK';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Lås opp med $coinCost mynter';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Lagt til: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Bakgrunnsmeldingsbehandlerfeil: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'Massekjøpsrabatt (hele boken)';

  @override
  String get aytugCan => 'Aytug kan';

  @override
  String get empatiVeSefkat => 'Empati og medfølelse';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Utilstrekkelige midler eller en feil har oppstått.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Lag denne delen kun for abonnentene dine.';

  @override
  String get codexCoinPackage => 'Codex Myntpakke';

  @override
  String get muzikZatenCaliyor => 'Musikken spiller allerede.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Salgsrapporter';

  @override
  String get subscriptionpricecoins => 'abonnementPriceCoins';

  @override
  String get goToProfileSettings =>
      'Gå til Profil > Innstillinger > Språk for å bytte mellom tyrkisk, engelsk og andre støttede språk.';

  @override
  String get hakkimizda => 'Om oss';

  @override
  String get kategori => 'Kategori';

  @override
  String get guvendigimInsanlaraSorarim => 'Jeg spør folk jeg stoler på';

  @override
  String get kalpCarpintisi => 'Hjertebank';

  @override
  String get sistemTemaAyarlari => 'System- og temainnstillinger';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x hastighet';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Mynter';
  }

  @override
  String get butonuylaErisebilirsiniz => 'Du får tilgang til den med knappen.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Hvis du ikke ser e-posten i innboksen din, sjekk **Spam**-mappen.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg siden';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Hvilket våpen ville du valgt i kamp?';

  @override
  String get insanSesiniOnPlana =>
      'Setter den menneskelige stemmen i forgrunnen';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'For å lage din første historie';

  @override
  String get aylikAbonelik => 'månedlig abonnement';

  @override
  String get gonderiniYenidenPaylasti => '] delte innlegget ditt videre.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Populær strømmefeil: $e';
  }

  @override
  String get istatistiklerPerformans => 'Statistikk og ytelse';

  @override
  String get butonunuKullanin => 'Bruk knappen.';

  @override
  String get morRuya => 'Lilla drøm';

  @override
  String get ruyalarindaNeGorursun => 'Hva ser du i drømmene dine?';

  @override
  String get liderBenYonetirim => 'Leder - jeg leder';

  @override
  String get studyoYankisi => 'Studio Echo';

  @override
  String get yazarinMelekYatirimcisiOl => 'Bli forfatterens engelinvestor';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex-mynter krediteres kontoen din automatisk hver måned.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Du kan få tilgang til varslene dine fra bjelleikonet i topplinjen. Du vil motta varsler om hendelser som nye følgere, episodelikes, kommentarer og kamper.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Begynn å skrive kapitlene dine ved å velge ett av formatene. Du kan formatere teksten din med det avanserte redigeringsprogrammet for rik tekst.';

  @override
  String get baskalariniKorumayaCalisirim => 'Jeg prøver å beskytte andre';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Du har ikke skrevet denne delen av historien ennå...';

  @override
  String get digerBelirtilmemis => 'Annet / Uspesifisert';

  @override
  String get hikayeTamamlandiMi => 'Er historien komplett?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Feil ved henting av profil: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Du kan slette kontoen din permanent fra Profil > Innstillinger > Kontobehandling. Passordbekreftelse kreves for sletting. Denne handlingen er irreversibel, og alle historiene, kommentarene og dataene dine blir slettet permanent.';

  @override
  String get abonelikBasarili => 'Abonnementet er vellykket!';

  @override
  String get esi => 'kone';

  @override
  String get sirlar => 'hemmeligheter';

  @override
  String get enKaliteliGorunumIcin =>
      'For best kvalitetsvisning anbefaler vi å velge et bilde med et 1:1-forhold (kvadrat) og minst 1080x1080px i størrelse.';

  @override
  String get rusca => '🇷🇺 russisk (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'Kort beskrivelse (Synopsis / Blurb)';

  @override
  String get kalkisaSonOnSaniye =>
      'Ti sekunder til start. Jeg så meg ikke tilbake før verden ble en liten blå prikk under. Vi var de siste menneskene i live.';

  @override
  String get ogle => 'middag';

  @override
  String get eserUcretlendirmesi => 'Arbeidsprising';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.resterende dager dager';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'IKKE KOBLET TIL NOEN STEDER (Trykk for å velge)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Angel Investors of the Story (Boss Wall)';

  @override
  String get yonetimPaneli => 'Administrasjonspanel';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'Bekreftelses-e-posten er sendt på nytt. Vennligst sjekk innboksen din.';

  @override
  String get yeniProfilCercevenAktif => 'Din nye profilramme er aktiv!';

  @override
  String get karanlikOrmanaDogruKossun => 'La ham løpe mot den mørke skogen';

  @override
  String get yasSiniri => 'Aldersgrense';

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
      'Alle annonser fjernes, uavbrutt leseopplevelse.';

  @override
  String get ortalamaOkunmaHikaye => 'GJENNOMSNITTLIG LESNING / HISTORIER';

  @override
  String get derinSulardaGecenBir => 'En kamp for å overleve på dypt vann.';

  @override
  String get cevrimici => ') • Online';

  @override
  String get gecmistenSil => 'Slett fra loggen';

  @override
  String get sosyalMedyaBaglantilar => 'Sosiale medier og lenker';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle sender direkte! Begynn å lese nå.';
  }

  @override
  String get userProfileSynced => '👤 Brukerprofil synkronisert';

  @override
  String get kapakResmi => 'FORSIDEBILDE';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Profil - Codex';
  }

  @override
  String get yazili => 'skrevet';

  @override
  String get tartismaKonusu => 'Diskusjonsemne';

  @override
  String get googlePlayUzerinden => 'via Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Lytt fra $widget.storyTitle - $widget.chapterTitle\\n$widget(_posisjon):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount masserabatt';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'avsnitt.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Historietittel';

  @override
  String get hizSpeed => 'Hastighet';

  @override
  String get yeniMesajYaz => 'Skriv ny melding';

  @override
  String get yildizTozuGunlukleri => 'Stardust Chronicles';

  @override
  String get affederimHerkesHataYapar => 'Jeg beklager, alle gjør feil';

  @override
  String get topluBildirimGonder => 'SEND MASSEVARSEL';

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
  String get bildirimIzniVerildi => 'Varslingstillatelse gitt!';

  @override
  String get magarayaSaklan => 'gjemme seg i hulen';

  @override
  String get arabic1 => 'arabisk';

  @override
  String get kitapOkurArastirmaYaparim => 'Jeg leser bøker og forsker.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Mynter / Kapittel';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(visninger) Visninger';
  }

  @override
  String get earnedcoins => 'opptjente mynter';

  @override
  String get birHikayeninDetaySayfasinda => 'På detaljsiden til en historie';

  @override
  String get arkadaslarimlaVakitGeciririm =>
      'Jeg tilbringer tid med vennene mine';

  @override
  String get geriBildirimlerIletisim => 'Tilbakemelding og kontakt';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Månedlig abonnementsavgift (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Slettingsfeil for massevarsling (noen kan allerede ha blitt slettet): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Du kan lage en ny historie ved å klikke på knappen. Legg til tittel, forsidebilde, kategori, tagger og karakterinformasjon til historien din. Så';

  @override
  String get satinAlmalarGeriYukleniyor => 'Gjenoppretter kjøp ...';

  @override
  String get bolumlerHalinde => 'i seksjoner';

  @override
  String get okumaEkranininAltKismindaki =>
      'Du kan kommentere episoden ved å klikke på kommentarikonet nederst på leseskjermen. Du kan også velge et avsnitt i teksten og legge igjen en innebygd kommentar direkte til den delen.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Feil ved synkronisering av brukerprofil: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Stille synkroniseringsstatistikkfeil: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Ukentlig ledertavle';

  @override
  String get toplamBegeni => 'Totalt likes';

  @override
  String get okuyucuSeviyeGruplariRpg => 'LESERNIVÅGRUPPER (RPG)';

  @override
  String get ingilizceEn => 'engelsk (NO)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'Med en oppfinnelse som forandret verden';

  @override
  String get mutluDonus => 'God retur';

  @override
  String get terkSayisi => 'Antall frafall';

  @override
  String get karanlikSular => 'Mørkt vann';

  @override
  String get studyoMikseri => 'Studiomikser';

  @override
  String get golgeSehir => 'Skyggebyen';

  @override
  String get hikayeBasariylaYayinlandi => 'Historien ble publisert!';

  @override
  String get zirveOdakClimax => 'TOPPFOKUS (KLIMAKS)';

  @override
  String get okumayaHazirMisin => 'Er du klar til å lese?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Legg til medforfattere som du kan skrive eller redigere historien din med.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Endringer i brukernavn er begrenset. Etter $days kan du velge et nytt navn.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'Jeg ble ]! Hvilken karakter er du? #Kodeks';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Da jeg sto på den siste kanten av universet, var det ingenting igjen å se tilbake på.';

  @override
  String get kitaplar => 'BØKER';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Brukerprofil bufret: $cachedUser.brukernavn';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin er en virtuell valuta i appen. Du kan tjene på følgende måter:\\n\\n• Daglig pålogging\\n• Lese historier\\n• Kommentere\\n• Tjene prestasjonsmerker\\n• Høyt rangert på ledertavlen\\n\\nOgså Coin Store\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Du kan sende et mynttips til forfatteren ved å klikke på ikonet. Det er en fin måte å støtte forfatteren på.';

  @override
  String get tumVerileriToplarim => 'Jeg samler inn all data';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match er en sosial funksjon som lar deg matche med andre lesere med lignende lesesmak. Du kan like eller passere andre brukere med det Tinder-lignende sveipegrensesnittet. Hvis det er en gjensidig like, vil du bli matchet og du kan starte en chat direkte. Du kan spesifisere dine foretrukne sjanger- og språkkriterier med filterinnstillinger.';

  @override
  String get populer => 'POPULÆR';

  @override
  String get dunya => 'verden';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Du har ikke lagt til en leseravgjørelse ennå.\\nDu kan legge til maksimalt 2 forskjellige måter.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Kunne ikke opprette AudioPlayer: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Abonnementet administreres gjennom Google Play. Den fornyes automatisk med mindre den avbestilles minst 24 timer før utløpsdatoen.';

  @override
  String get buyu => 'magi';

  @override
  String get yuksekOnemliBildirimler => 'Høye viktige varsler';

  @override
  String get isimsiz => 'Uten tittel';

  @override
  String get belcika => 'Belgia';

  @override
  String get ucretlendirmeBasariylaGuncellendi => 'Prisene er oppdatert! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink an email gesendet. Bitte überprüfen Sie Ihren Posteingang (og Spam-Ordner) og klikk på Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Velg Gradient Color';

  @override
  String get yazardanOzel => '📖 Spesial fra forfatteren';

  @override
  String get ozelLinkUrlHttps =>
      'Nettadresse for egendefinert kobling (https://...)';

  @override
  String get etiketler => 'TAGGER';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ System reparert: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Jeg vil iverksette tiltak umiddelbart';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Story Search Feil: $e';
  }

  @override
  String get bildirim => 'varsling';

  @override
  String get hayattaEnOnemliDegerin => 'Hva er din viktigste verdi i livet?';

  @override
  String get buBolumSadeceYazarin =>
      'Denne delen er eksklusiv for forfatterens abonnenter. Du må abonnere på forfatteren for å lese den.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] svarte på kommentaren: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'ikon i leseskjermen for å sende et mynttips til forfatteren. det\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'E-posten er ikke bekreftet ennå. Vennligst klikk på lenken i innboksen din.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'List opp og administrer brukere du har blokkert.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Jeg klarte ikke ta øynene fra ham. Det var bare oss to i regnet, og det var som om tiden hadde stoppet.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio er et profesjonelt verktøy som lar deg spille inn historien din med lyd. Du kan ta opp lyd, sette den på pause, legge til markører, justere hastigheten og redigere opptaket. Innspilte lyder kan legges til deler av historien din som stemmefortelling.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Kunne ikke sende tilbakestilt e-post:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Feil: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'Ferdig!';

  @override
  String get instagramKullaniciAdi => 'Instagram brukernavn';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar e-post også verificação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Melding mottatt i bakgrunnen: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Chatopprettingsfeil: Ingen brukerdata funnet';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- fødselsdato=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Bare lydplugin ikke funnet: $e';
  }

  @override
  String get profildekiKanalAdi => 'Kanalnavn i profil';

  @override
  String get yonet => 'Administrer';

  @override
  String get yazarAdiVeyaKullanici =>
      'Skriv inn forfatternavn eller brukernavn';

  @override
  String get hikayeAyarlariMetaVerileri => 'Historieinnstillinger og metadata';

  @override
  String get toplulukGundemi => 'Samfunnsagenda';

  @override
  String get userProfileSynced1 => '✅ Brukerprofil synkronisert';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Argumentsøkefeil: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Hvis historien din er komplett, slå på dette alternativet.';

  @override
  String countKullanici(int count, String pct) {
    return '$count brukere (%$count)';
  }

  @override
  String get caylak => 'rookie';

  @override
  String get baslangicSecildiIlerletip => 'Start valgt. forhånd';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Når du bekrefter, vil det angitte beløpet bli trukket fra lommeboken din. Din støtte når forfatteren direkte!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Musikktjeneste utilgjengelig – hoppet over.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Finner ikke inndatafil: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Du har allerede en kanal. Du kan bare opprette én kanal.';

  @override
  String get enAktifKullanicilarOkuma => '⏱️ MEST AKTIVE BRUKERE OG LESETID';

  @override
  String get toplamBolum => 'TOTAL SEKSJON';

  @override
  String get emailAdresineBirDogrulama =>
      'Vi har sendt en bekreftelseslenke til e-post. Vennligst sjekk innboksen din (og spam) og klikk på lenken.';

  @override
  String get isiHaritasi => 'Varmekart';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'I interaktive historier bestemmer leserne historiens gang med valgene de tar.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Forfattere kan konvertere noen av myntinntektene fra deres låste seksjoner til ekte penger. Du kan se din bruttoinntekt, skattefradrag og nettoinntekt på lommebokskjermen. Du kan opprette en uttaksforespørsel når du når minimumsbeløpet.';

  @override
  String get favoriRepligimOldu => 'Det ble min favorittlinje';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Kunngjøringstekst ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Mynter';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Les tusenvis av originale historier, skriv din egen verden og samhandle med et stort fellesskap av lesere.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutesmin siden';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Feil brukerprofil: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Hva er din første reaksjon når du møter en fare?';

  @override
  String get maincharacters => 'hovedkarakterer';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ BY OG LAND DISTRIBUSJON';

  @override
  String get deniseFrancais => 'Denise (Français)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Få tilgang til alle administrative verktøy inkludert statistikk, salg, uttaksforespørsler, forfatterbekreftelser, butikkfront og systeminnstillinger.';

  @override
  String get kelimelerDiplomasiEnIyi => 'Ord - diplomati er det beste våpenet';

  @override
  String get barisGetirenBirLider => 'Som en leder som bringer fred';

  @override
  String get abonelikBasvurulari => 'Abonnementsapplikasjoner';

  @override
  String get icerikBos => 'Innholdet er tomt...';

  @override
  String get silver => 'SØLV';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'user_profile$userId';
  }

  @override
  String get finansalGelirPipeline => 'FINANSIELL INNTEKTSPIPELINE';

  @override
  String get emojiEkleHizliDokun => 'Legg til emoji (hurtigtrykk):';

  @override
  String get ortalamaBegeniHikaye => 'GJENNOMSNITTLIG LIKES / HISTORIER';

  @override
  String get murdum => '🌙 Plomme';

  @override
  String get epostamiDogruladim => 'Jeg bekreftet e-posten min';

  @override
  String get buEserUcretsizdirGelir =>
      'Dette arbeidet er gratis. For å se inntektsstatistikk må du gjøre produktet premium / betalt fra innstillingspanelet.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Låse opp alle kapitler for $price-mynter? (20% rabatt!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Kunne ikke hente brukerteller i CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'UNDER VURDERING';

  @override
  String get premiumUyeliginizAktif => 'Premium-medlemskapet ditt er aktivt!';

  @override
  String get enPopuler => 'Mest populær';

  @override
  String get ispremium => 'er Premium';

  @override
  String get bizeUlasin => 'Kontakt oss';

  @override
  String get sesiTakipEt => 'følge stemmen';

  @override
  String get startingCharacterSession => '🤖 Starter karakterøkt...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Profilinnlastingsfeil: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Du kan chatte en-til-en med andre brukere via meldinger i appen. Du kan også delta i gruppechatter ved å bli med i fellesskapskanaler. Kanaler er organisert rundt spesifikke emner.';

  @override
  String get yeniKesifler => '✨ Nye oppdagelser';

  @override
  String get okumaAlaniGenisligi => 'Leseområdets bredde';

  @override
  String kesfetHatasiE(Object e) {
    return 'Oppdag feil: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Leaderboardet rangerer forfattere i henhold til ulike beregninger:\\n\\n• Ordantall\\n• Antall verk\\n• Antall lesninger\\n• Antall kapitler\\n• Gjennomgangspoeng\\n• Antall kommentarer\\n• Antall følgere\\n\\nDu kan filtrere ved å velge forskjellige beregninger. De 3 beste brukerne er spesielt omtalt på pallen.';

  @override
  String get bolumBasinaUcret => 'Pris per episode';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays dager siden';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Bli en støttespiller med Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Codex Style Kommentarer';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Advarsel: Å skrive forgreningshistorier krever seriøst fokus og planlegging. Det er en veldig vanskelig art. Anbefales kun for erfarne forfattere.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Du kan slå på høytlesingsmodus ved å klikke på høyttalerikonet i verktøylinjen på leseskjermen. Appen leser avsnittet høyt for deg. Du kan justere lesehastigheten og volumet. Fremdriften din lagres automatisk.';

  @override
  String get kategoriOlustur => 'Opprett kategori';

  @override
  String get premiumexpirydate => 'premiumUtløpsdato';

  @override
  String get premiumSubscriptionProductNot =>
      'Finner ikke premium abonnementsprodukt';

  @override
  String get buOzellikSuAn =>
      'Denne funksjonen er for øyeblikket deaktivert av administratoren.';

  @override
  String get premiumBenefits => 'Premium-fordeler';

  @override
  String get katiliSimdiAnladim => 'Jeg forstår morderen nå';

  @override
  String get gemiSeniFarkEtti =>
      'Skipet la merke til deg! Du ble gjenforent med familien din og trygt hjem.';

  @override
  String get onceki => 'Forrige';

  @override
  String get satirAraligi => 'Linjeavstand';

  @override
  String get str0Bolum => '] ?? 0 Seksjon';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Du kan oppdatere brukernavn, biografi, profil og forsidebilde ved å klikke på knappen.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Initialiseringsfeil: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Kjøp kunne ikke gjenopprettes: $e';
  }

  @override
  String get guncellendi => 'Oppdatert';

  @override
  String get ozetBlurb => 'SAMMENDRAG / BLURB';

  @override
  String get henuzAktifVeyaKayitli =>
      'Det er ingen aktive eller registrerte kunngjøringer ennå';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI lar deg ha AI-drevet chat med historiekarakterer. AI-modellen fungerer direkte på enheten din (Codex AI 2B), krever ikke internett og dataene dine forlater ikke enheten. Du kan få tilgang til karakterchatten fra historiens detaljside.';

  @override
  String get gencKizEdebiyati => 'Unge jenter litteratur';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Lyddel: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'Se alle >';

  @override
  String get bilgiler => 'INFORMASJON';

  @override
  String get aksam => 'kveld';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Skriv inn e-postadressen din for å motta en lenke for tilbakestilling av passord.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Kapitler ($count.length)';
  }

  @override
  String get bilinmiyor => 'UKJENT';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Undersøk lesertall, interaksjoner og historiens vekstdiagram.';

  @override
  String get kaydirarakHikayeKesfet => 'Oppdag historier ved å sveipe';

  @override
  String get dil => 'SPRÅK *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Lydoppsettfeil: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Estetiske lesetemaer';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] kommenterte innlegget sitt: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'Den digitale verden av litteratur og fantasi';

  @override
  String get vitrinIcerik => 'UTVISNING OG INNHOLD';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Lydepisode: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'LEDELSESMENY';

  @override
  String get ozelKoleksiyonlar => 'Spesialsamlinger';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Skriv inn en tag og Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Feil ved tilbakestilling av merke: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Nytt kapittel!';
  }

  @override
  String get characterThoughts => 'KARAKTER Tanker';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. KAPITTEL';
  }

  @override
  String hataOlustu(String error) {
    return 'Det oppstod en feil: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Diskusjon - Codex';
  }

  @override
  String get fiyatUsd => 'Pris (\$ USD)';

  @override
  String get gunBatimi => 'solnedgang';

  @override
  String get netKazanc => 'Netto inntekt';

  @override
  String get onceAnalizEderim => 'Jeg analyserer først';

  @override
  String get kapiCalma => 'Banking på døren';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Da alle dørene var lukket, begynte stjerner å skinne gjennom vinduene.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Alder 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Spor saldoen din og administrer betalingsforespørslene dine.';

  @override
  String get kapagiDegistir => 'Sett på plass dekselet';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Apple-påloggingsfeil: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Feil ved lagring av fullstendig profil: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTISK] ProfileCheckWrapper -> Returnerer AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'Spesielle fordeler for abonnenter:';

  @override
  String get cinsiyetDagilimi => 'KJØNNSFORDELING';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Spesielt sjefsmerke som skinner i kommentarer og profil';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Avhendingsfeil for spiller: $e';
  }

  @override
  String get youCanCreateReading =>
      'Du kan lage leselister fra profilen din eller Utforsk-delen. Bygg temasamlinger for å dele med andre brukere (f.eks.';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Feil ved innlasting av editor: $e';
  }

  @override
  String get yazarStudyosu => 'Writer Studio';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Finn ut hvordan dataene dine behandles.';

  @override
  String get yoneticiPaneliCodex => 'Administrasjonspanel - Codex';

  @override
  String get aliciBulunamadi => 'Kjøper ikke funnet';

  @override
  String get buHikayeyiVeDiger =>
      'For å lese denne historien og andre kapitler, vennligst logg inn på din Codex-konto.';

  @override
  String get hikayeSayfasindaki => '👑 På historiesiden';

  @override
  String get epostaniziDogrulayin => 'Bekreft e-posten din';

  @override
  String get yanitAlinamadi => 'Ingen respons mottatt.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Delingsfeil: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Administrer abonnementsinnstillinger';

  @override
  String bolumI1(Object i) {
    return 'Seksjon $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Chat-motoren kunne ikke starte. Vennligst prøv igjen ved å lukke og åpne applikasjonen.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium gir følgende fordeler med et månedlig abonnement:\\n\\n• Annonsefri opplevelse\\n• 45 Codex Coins hver måned\\n• Spesielt premium-merke på profilen din og kommentarer\\n\\nAbonnementet administreres gjennom Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'Bekreft reenviado e-post. Verifique sua caixa de entrada.';

  @override
  String get francais => 'fransk';

  @override
  String get yetersizCodexCoinBakiyesi => 'Utilstrekkelig Codex Coin-balanse.';

  @override
  String get bolumdekiDigerOkurlar => 'Andre lesere i seksjonen';

  @override
  String get kategorisiz => 'Ukategorisert';

  @override
  String get yasGruplari => 'ALDERSGRUPPER';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Månedlig abonnementsavgift (Codex Coin):';

  @override
  String get isaret => 'tegn';

  @override
  String get parazitFiltresi => 'Støyfilter';

  @override
  String paragrafIndex1(int index) {
    return 'Avsnitt #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => 'Balansert flyt';

  @override
  String get okumaEkranindaBirMetin =>
      'På leseskjermen velger du et tekststykke ved å trykke lenge på det';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Du kan lagre historien på enheten din ved å klikke på nedlastingsknappen på historiens detaljside. Nedlastede historier kan leses uten internettforbindelse. Du kan få tilgang til alle historiene du har lastet ned fra kategorien Bibliotek > Nedlastinger.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Følg strømningsfeil: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Jeg analyserer situasjonen og prøver å forstå hvorfor';

  @override
  String get ilkYorumuSenYaz => 'Vær den første til å kommentere! ✨';

  @override
  String get erisimi => 'tilgang';

  @override
  String get codexcoins => 'kodex-mynter';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Autentiseringsstatuskontrollfeil: $e';
  }

  @override
  String get eBasin => 'Trykk på .';

  @override
  String get kaydetVeUygula => 'LAGRE OG SØK';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Kommentar';
  }

  @override
  String get biyografiHakkimda => 'Biografi / Om meg';

  @override
  String get kararlilikVeGuc => 'besluttsomhet og styrke';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Støtt historien på et tidlig stadium og få spesielle privilegier!';

  @override
  String get characteranalysis => 'karakteranalyse';

  @override
  String get edebiEstetikYaziTipleri => 'Litterære og estetiske skrifter';

  @override
  String paragraphsidxviews(Object idx) {
    return 'avsnitt.$idx.visninger';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) minutter / bruker';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 Spansk (Español)';

  @override
  String get pasif => 'PASSIV';

  @override
  String get studyodanCik => 'Forlate studioet?';

  @override
  String get hedefKitleyiSecin => 'Velg målgruppe';

  @override
  String get yuzlesirimDogrudanKonusurum =>
      'Jeg konfronterer, jeg snakker direkte';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.length Resultat)';
  }

  @override
  String get takipEdiliyor => 'FØLGES';

  @override
  String get premiumAvantajlari => 'Premium-fordeler';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Du kan begynne å skrive umiddelbart ved å trykke på stedene vi merket!';

  @override
  String get isminiSuAnGeri => 'Du kan få navnet ditt tilbake akkurat nå.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(liker) Liker';
  }

  @override
  String get henuzYeniBirAktivite => 'Det er ingen nye aktiviteter ennå.';

  @override
  String get str3544Yas => '35 - 44 år';

  @override
  String get francais1 => '🇫🇷Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Å publisere kapitlene dine regelmessig og svare på lesernes kommentarer øker historiens oppdagelsesrate med 60 %.';

  @override
  String get gecersizDugum => 'Ugyldig node!';

  @override
  String get okuyucuSayfasi => 'Leserside';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Cache clearAll-feil: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Gi nytt navn til kategori';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'Send bekreftelses-e-post på nytt';

  @override
  String get authorispremium => 'authorIsPremium';

  @override
  String get llBeDirectedTo => 'vil bli sendt til Myntbutikken.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Administrasjonspanelet er kun tilgjengelig for systemadministratorer. Du har ikke tillatelse til å få tilgang til denne siden.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Feil ved henting av brukerinnlegg: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 år siden';
  }

  @override
  String get paragraphindex => 'paragrafindeks';

  @override
  String get yeniPaketEkle => 'Legg til ny pakke';

  @override
  String get coin => 'Mynt';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Se og lytt til de mest slående sitatene og lydtrailerne av historiene i hjulformat.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName publiserte en ny historie: $authorName';
  }

  @override
  String get buycoins => 'kjøpe mynter';

  @override
  String get henriFrancais => 'Henri (Français)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Systemadministrasjon og kontrollstasjon';

  @override
  String get hikayeBulunamadi => 'Ingen historie funnet.';

  @override
  String get italyancaIt => 'italiensk (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Inntektstips: Konverteringsfrekvensen din er $conversionRate.toStringAsFixed(1)%! Vurder å justere kapittelprisingen fra 5 til 8 mynter for å øke nettoinntekten med nesten 60 %.';
  }

  @override
  String get karakterAdiYazipEnter => 'Skriv inn tegnnavn og Enter';

  @override
  String get arapca => '🇸🇦 Arabisk (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Vil du låse opp alle kapitler med $price-mynter? (20% rabatt!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Skrivestudio - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Kunne ikke opprette passord: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Mynt / Kapittel';
  }

  @override
  String get bildirimlerCodex => 'Varsler - Codex';

  @override
  String get okumaModuTercihi => 'Preferanse for LESEMODUS';

  @override
  String get ilkBolumeTiklaVe =>
      'Klikk på det første kapittelet og begynn å fortelle historien din.';

  @override
  String get istatistik => 'STATISTIKK';

  @override
  String get suresiDoldu => 'UTLØPT';

  @override
  String get epostaGonder => 'Send e-post';

  @override
  String get newProfileFrameUnlocked => 'Ny profilramme låst opp!';

  @override
  String get coinMagazasiCodex => 'Myntbutikk - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length lagt til samlingen';
  }

  @override
  String get sistemDuyurusu => 'Systemkunngjøring';

  @override
  String get hikayeOzeti => 'SAMMENDRAG';

  @override
  String get spirituel => 'åndelig';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Codex-mynter legges automatisk til kontoen din hver måned.';

  @override
  String get henuzCody => 'Cody ennå';

  @override
  String get sagUstMenudekiCekmece => 'Fra skuffmenyen øverst til høyre';

  @override
  String get oGeceSokakLambalari =>
      'Gatelysene ble aldri slukket den kvelden. Men mørket var skarpere enn noen gang. Jeg visste ikke hva som ventet meg...';

  @override
  String get ingilizceEnglish => '🇬🇧 Engelsk';

  @override
  String get goToProfileSettings1 =>
      'Gå til Profil > Innstillinger > Kontoadministrasjon for å slette kontoen din permanent. Passordbekreftelse er nødvendig. Denne handlingen kan ikke angres og vil fjerne alle historiene, kommentarene og dataene dine permanent.';

  @override
  String get birDildeYazinTek =>
      'Skriv på ett språk, og det blir automatisk oversatt til alle språk med ett klikk.';

  @override
  String get yourPremiumMembershipIs => 'Premium-medlemskapet ditt er aktivt!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIC] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Feil ved valg av profilbilde: $e';
  }

  @override
  String get editorunSeckileri => 'Redaktørens valg';

  @override
  String get begeniOrani => 'Liker Rate';

  @override
  String get someChaptersInOriginal =>
      'Noen kapitler i historiene i originalserien kan være låst. Du kan låse dem opp ved å bruke mynter. Når du trykker på et låst kapittel, vises det nødvendige myntbeløpet. Hvis du ikke gjør det';

  @override
  String get kaderiniSec => 'VELG DIN SKJEBNE';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Meldingslagringsfeil: $e';
  }

  @override
  String get yazarBulunamadi => 'Forfatteren ble ikke funnet.';

  @override
  String get diplomatikBirSekildeCozum =>
      'Jeg vil finne en løsning diplomatisk';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Synkroniseringsfeil for brukerprofil: $e';
  }

  @override
  String get hizliEmojiEkle => 'Legg til Quick Emoji:';

  @override
  String get latestversion => 'siste versjon';

  @override
  String get buKanalUygulamaIci => 'Denne kanalen er for varsler i appen.';

  @override
  String get kilicDogrudanVeGuclu => 'Sverd - direkte og kraftig';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Feil ved innlasting av brukerprofil: $e';
  }

  @override
  String get suresiz => 'På ubestemt tid';

  @override
  String get duyurular => 'KUNNGJØRINGER';

  @override
  String get bilinmeyenYazar => 'Ukjent forfatter';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Du kan lage leselister fra profilsiden din eller Utforsk-delen. Du kan utarbeide tematiske lister og dele dem med andre brukere (f.';

  @override
  String get gizliSehir => 'Hemmelig by';

  @override
  String get toUpdateYourUsername =>
      'for å oppdatere brukernavn, biografi, profilbilde og forsidebilde.';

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
      'Rare lyder som kommer fra trærne skremmer deg. Hva vil du gjøre?';

  @override
  String get kesfetCodex => 'Oppdag - Codex';

  @override
  String get cevriliyor => 'Oversetter...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Mynter';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Pris ($currencySym)';
  }

  @override
  String get grossCoins => 'brutto mynter';

  @override
  String get linkDeRedefinicoEnviado =>
      'Redefinert lenke til e-post. Verifiser eller spam.';

  @override
  String get sevdikleriyleHuzurluBirYasamla => 'Et fredelig liv med sine kjære';

  @override
  String get immersifKaydirma => 'Immersive Shift';

  @override
  String get platformPayi30 => 'Plattformandel (30 %)';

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
  String get issizSahil => 'Øde kyst';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic$currentUserId';
  }

  @override
  String get kagit => '📄 Papir';

  @override
  String get ozetHizliAksiyon => 'Oppsummering og rask handling';

  @override
  String get profilEkraninizda => 'På profilskjermen din';

  @override
  String get enCokBegeniAlan => 'MEST LIKTE FORFATTER';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Massemelding';

  @override
  String get ask => '#kjærlighet';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Administrer - Codex';
  }

  @override
  String get silindi => ']!) (Slettet)';

  @override
  String get etkilesim => 'INTERAKSJON';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Discover - Codex';
  }

  @override
  String get matchprofile => 'matchProfil';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Du har ikke en publisert historie. Cody også selvstendig';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Du kan invitere hvilken som helst forfatter du vil ved å bruke knappen.';

  @override
  String get platformOzeti => 'OPPSUMMERING AV PLATTFORMEN';

  @override
  String get sessizOkumaOdasiSilent => 'Silent Reading Room (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Hei, jeg heter $characterName. Dette er stemmen min.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Du kan endre applikasjonsspråket mellom tyrkisk, engelsk eller andre støttede språk i delen Profil > Innstillinger > Språk.';

  @override
  String get kesifAkisi => 'Discovery Stream';

  @override
  String get str14GunlukOkumaGrafigi => '14 dagers lesediagram';

  @override
  String get marsGunlukleri => 'Mars Chronicles';

  @override
  String get ruscaRu => 'russisk (RU)';

  @override
  String get str2534Yas => '25 - 34 år';

  @override
  String get sikSorulanSorular => 'Ofte stilte spørsmål';

  @override
  String get sicakKumlarVeUcsuz =>
      'Varm sand og endeløst hav... Det er en silhuett i horisonten.';

  @override
  String get toplamOkunma => 'Totalt avlesninger';

  @override
  String genderprofiledata(Object profileData) {
    return '- kjønn=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'For å abonnere på forfatteren, vennligst abonner via Codex-mobilapplikasjonen.';

  @override
  String get tiktokKullaniciAdi => 'TikTok brukernavn';

  @override
  String get kapali => 'Stengt';

  @override
  String get kapakResmiIcin169 =>
      'For forsidebildet anbefales det at du velger et høyoppløselig bilde med et 16:9-forhold (Widescreen) (eks.: 1920x1080px).';

  @override
  String get emelKadin => 'Emel (kvinne)';

  @override
  String get esyazar => 'Medforfatter';

  @override
  String get profilepic => 'profilbilde';

  @override
  String failedToUpdateUser(Object e) {
    return 'Kunne ikke oppdatere brukerteller i CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'Trykk på på profilskjermen';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Streaminganbefaling: %$completionRate av leserne leser boken til slutten. Du kan styrke cliffhanger-ratene (nysgjerrighetselementet) i de første kapitlene.';
  }

  @override
  String get yeniEklenenler => 'Nylig lagt til';

  @override
  String get insiraSeuEmailPara =>
      'Finn e-post for å motta en redefinert lenke.';

  @override
  String get authorsCanConvertA =>
      'Forfattere kan konvertere en andel av myntinntektene fra sine låste kapitler til ekte penger. På Wallet-skjermen kan du se bruttoinntekten din, skattefradrag og nettoinntekt. Når du når minimumsgrensen, kan du sende inn en uttaksforespørsel.';

  @override
  String get enCokYorumAlan => 'FORFATTER MED FLESTE KOMMENTARER';

  @override
  String get abonelik => 'ABONNEMENT';

  @override
  String get tekrarGonderSecondss => 'Send på nytt (sekunder)';

  @override
  String get appleAppStoreGuvenli =>
      'Apple App Store sikker betaling (StoreKit)';

  @override
  String get cince => '🇨🇳 kinesisk (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Gratulerer! Du har blitt den offisielle engelinvestoren til $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'Logg inn for å lese';

  @override
  String get yayindanAl => 'Hent';

  @override
  String get oglu => 'sønn';

  @override
  String get stratejikOyunlarOynarim => 'Jeg spiller strategiske spill';

  @override
  String tokenHatasiE(Object e) {
    return 'Tokenfeil: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Velg en annen stemme for hver karakter. Under TTS-lesing vil dialoger automatisk leses med den sammenkoblede stemmen.';

  @override
  String get kizi => 'datter';

  @override
  String get hazirDegradeTemalari => 'Klare gradienttemaer';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.lengde avsnitt';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Bibliotekoperasjonsfeil: $e';
  }

  @override
  String get ayarlarCodex => 'Innstillinger - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Øk nettoinntekten din med 60 % ved å øke';

  @override
  String get telifSecin => 'Velg opphavsrett';

  @override
  String get anaKategori => 'Hovedkategori';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Eksempel: 1 uke for tidlig tilgang til nye episoder, rett til å navngi karakteren...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Valutakursuttaksfeil: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Plattformfeil (musikk): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: initialisering ble tidsavbrutt etter 15 sekunder';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Bruk alternativet. Brukerne du har blokkert kan administreres i Innstillinger > Blokkerte brukere.';

  @override
  String get okunmaOrani => 'Les rate';

  @override
  String get brutKazanc => 'Brutto inntekt';

  @override
  String get amerikaBirlesikDevletleri => 'USA';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Du kan endre brukernavnet hver 2. uke. Du kan få tilbake ditt gamle navn innen 2 uker.';

  @override
  String get cormorantGaramond => 'Skarv Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Varslingstjenestefeil: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'E-post ble bekreftet!';

  @override
  String get kufur2 => 'banning 2';

  @override
  String get telifHakki => 'COPYRIGHT';

  @override
  String get konumSehir => 'Sted / by';

  @override
  String get gorselYuklenemedi => 'Bildet kunne ikke lastes inn';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Ingen episoder utgitt eller spilt inn ennå';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: sjekkkrav mislyktes eller tidsavbrutt: $e';
  }

  @override
  String get tartismalarCodex => 'Diskusjoner - Codex';

  @override
  String get yazarlikAraclari => 'SKRIVEVERKTØY';

  @override
  String get kapi => 'dør';

  @override
  String get birArkadasinSeniHayal => 'En venn skuffet deg. Hva enn du gjør?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Skriv 2 forskjellige avslutninger avhengig av leserens valg.';

  @override
  String get coinSales => 'Mynt og salg';

  @override
  String get ucretsizEser => 'Gratis arbeid';

  @override
  String hataOlustuE1(Object e) {
    return 'Feil oppsto: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Vi sees igjen senere! 👋';

  @override
  String get iletisim => 'Kontakt';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Bildeopplastingsfeil: $e';
  }

  @override
  String get telifHakkiLisansi => 'Opphavsrettslisens';

  @override
  String get muzikBittiVeDurdu => 'Musikken tok slutt og stoppet.';

  @override
  String get altMenudeki => 'I undermenyen';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Link zum Zurücksetzen en e-postmelding. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Ukjent bruker';

  @override
  String get seninleEtkilesimeGecti => 'interaksjon med deg';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'DATO: $formatDate(data[';
  }

  @override
  String get str1317Yas => '13 - 17 år';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Du kan legge til historien i biblioteket ditt ved å klikke på knappen. Biblioteket ditt består av to deler: Leseliste (historier du har lagret) og Nedlastinger (historier du har lastet ned for lesing uten nett).';

  @override
  String get paraCekmeTalepleri => 'Uttaksforespørsler';

  @override
  String get silver1 => 'Sølv';

  @override
  String get basliksiz => 'UTEN TITTEL';

  @override
  String get enCokBegenilenler => 'MEST LIKET';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Lagringsfeil: $response.error';
  }

  @override
  String get tanitimlar => '🎬 Kampanjer';

  @override
  String get ortakYazarAraEkle => 'Søk og legg til medforfattere';

  @override
  String get yazarlikStudyosu => 'Skrivestudio';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Jeg vil prøve å løse situasjonen diplomatisk.';

  @override
  String get ozelLinkBasligi => 'Egendefinert koblingstittel';

  @override
  String get okuyucuReaksiyonlariDuygu => 'LESERREAKSJONER (EMOSJON)';

  @override
  String profileInitErrorE(Object e) {
    return 'Profilinitieringsfeil: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Sponsorprosessen kunne ikke fullføres. Det kan være utilstrekkelige midler.';

  @override
  String get hikayeyiYayinla => 'Publiser historien';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Stoppfeil: $e';
  }

  @override
  String get yazarTavsiyesi => 'Forfatteranbefaling';

  @override
  String get henuzBirOrtakYazar => 'Ingen medforfattere er lagt til ennå.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Abonnementet administreres gjennom App Store. Den fornyes automatisk med mindre den avbestilles minst 24 timer før utløpsdatoen.';

  @override
  String get maraton => 'maraton';

  @override
  String get characterdescription => 'karakterbeskrivelse';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Skal karakteren gå inn i det gamle slottet eller rømme inn i skogen?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Start samtalen ved å sende den første meldingen!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Oppslukende mystikk- og thrillerhistorier før søvn';

  @override
  String get yayinlananHikayeler => 'Publiserte historier';

  @override
  String get newprofileimage => 'newProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Trinn $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Bruk alternativet. Sitatet ditt vil bli laget som et stilig bilde med historieomslaget, og du kan dele det på sosiale medier.';

  @override
  String get cokDilliDuyuruSistemi => 'Flerspråklig kunngjøringssystem';

  @override
  String get okumaDeneyiminiziBirUst => 'Ta leseopplevelsen til neste nivå';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Historie • $stories(følgere) Følgere';
  }

  @override
  String get hizliAtlanan => '⚡ Rask hopp';

  @override
  String get profilCodex => 'Profil - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Estetiske lesetemaer og pastellmoduser';

  @override
  String usernameprofiledata(Object profileData) {
    return '- brukernavn=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Arbeidsprisinnstillinger';

  @override
  String get askinBinbirTonu => 'Tusen nyanser av kjærlighet';

  @override
  String get fransizcaFr => 'fransk (FR)';

  @override
  String get kaldir => 'Fjern';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Utstilling: $lang / 5';
  }

  @override
  String get premiumprovider => 'premiumProvider';

  @override
  String get secenekA => 'Alternativ A';

  @override
  String get incele => 'Gjennomgå';

  @override
  String get enviamosUmLinkDe =>
      'Send en lenke til bekreftelse på e-post. Verifique sua caixa de entrada (e pasta de spam) e clique no link.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Diskusjoner er et forumområde der fellesskapsmedlemmer kan legge ut om historier eller generelle emner. Du kan lage innlegg, kommentere, like og bli med i andres innlegg.';

  @override
  String get haftaninEnIyileri => 'UKENS BESTE';

  @override
  String get acikTema => 'Åpne tema';

  @override
  String get turkiye => 'Tyrkia';

  @override
  String get sesli => 'HØYT';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Du trodde du var fanget, men du befant deg i en avansert underjordisk by...';

  @override
  String get ispremiumonly => 'er kun Premium';

  @override
  String get enAktifAksam => 'Mest aktive: Kveld';

  @override
  String get gezinmekIcinYonTuslari =>
      'Piltaster / mellomromstasten for å navigere';

  @override
  String get narrationBasariylaYuklendi => 'Fortellingen er lastet opp!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Bildevalgsfeil: $e';
  }

  @override
  String get topluSistemMesaji1 => 'BULK SYSTEM MELDING';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'avsnitt.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'Tidsreise';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Konfigurasjonslyttefeil: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Markør lagt til: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTISK] ProfileCheckWrapper -> Returnerende lastestillas';

  @override
  String get kullaniciDilDagilimi => '🌐 DISTRIBUSJON AV BRUKERSPRÅK';

  @override
  String get hikayeninBirSonrakiBolumunde => 'Hva skjer videre i historien?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Du kan bli med i forfatterabonnementssystemet og sende inn søknaden din for å få støtte fra leserne dine. Søknaden din vil bli vurdert av administratorer.';

  @override
  String get bagimsizCody => 'Uavhengig Cody';

  @override
  String konumHatasiE(Object e) {
    return 'Plasseringsfeil: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Det er ingen seksjon publisert for varmekartet ennå.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Koblingen for tilbakestilling av passord er sendt til e-post. Sjekk innboksen og søppelpostmappen.';

  @override
  String get yazmayaDevamEtmekIcin => 'Klikk for å fortsette å skrive';

  @override
  String get yorumunuBegendi => 'likte kommentaren din.';

  @override
  String get studyoAraclari => 'Studioverktøy';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Mørket kommer, du må være forberedt.';

  @override
  String get turkce => '🇹🇷 Tyrkisk';

  @override
  String get yeniKoleksiyonOlustur => 'Opprett ny samling';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Gratulerer! Du fant den tapte skatten langt inne i skogen og ble rik.';

  @override
  String get yazarAbonesi => 'FORFATTARABONENT';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Gå til profilsiden til brukeren du vil blokkere og fra menyen';

  @override
  String get ozelLinkUrl => 'Nettadresse for egendefinert kobling';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Biblioteksjekkfeil: $e';
  }

  @override
  String get str1Bolum1 => 'Del 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Kunne ikke initialisere Firebase – hopper over godkjenning';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] siterte innlegget ditt: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'Mekler - må alle være fornøyde';

  @override
  String get turkceAhmetemel => 'Tyrkisk (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Codex brukervilkår og retningslinjer for fellesskapet.';

  @override
  String get coinGelir => 'Mynt og inntekt';

  @override
  String get devamEtmekIcinRecord => 'Ta opp\\for å fortsette.';

  @override
  String get hazirlaniyor => 'Klargjør...';

  @override
  String get moderasyonBasvuru => 'MODERASJON OG ANVENDELSE';

  @override
  String get codexAiLetsYou =>
      'Codex AI lar deg chatte med historiekarakterer ved hjelp av kunstig intelligens. AI-modellen (Codex AI 2B) kjører utelukkende på enheten din, krever ikke internett, og dataene dine forlater aldri telefonen. Få tilgang til karakterchat fra historiens detaljside.';

  @override
  String get iniKesfet => 'Oppdag';

  @override
  String get platformIstatistikleri => 'Plattformstatistikk';

  @override
  String get charactername => 'karakternavn';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Slett kontoen din permanent. Denne handlingen kan ikke angres.';

  @override
  String get sadeceAbonelerIcin => 'Kun for abonnenter';

  @override
  String get buyuBilgiGuctur => 'Magi - kunnskap er makt';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Noen kapitler i historiene i Original-serien kan være låst. Du kan åpne disse seksjonene ved å bruke mynter. Når du klikker på en låst seksjon, vises den nødvendige mengden mynter. Hvis du ikke har nok midler, besøk Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Interesser og sjangere';

  @override
  String get ozelAbonelikSistemiIle =>
      'Begynn å tjene penger med et spesielt abonnementssystem.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Laget med Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Totalt $sortedEntries.length Annen språk';
  }

  @override
  String get firstappearance => 'første opptreden';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Inspirerer folkemengdene';

  @override
  String get toplamOkunma1 => 'TOTALT LESTER';

  @override
  String get secenekEklenmemisYolKesik =>
      'Ingen alternativer lagt til (blindvei)';

  @override
  String get oGeceSokakLambalari1 =>
      'Gatelysene ble aldri slukket den kvelden. Men mørket var skarpere enn noen gang.';

  @override
  String get ask1 => 'kjærlighet';

  @override
  String get hikayenizeCarpiciBirIsim => 'Gi historien din et slående navn';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'SPESIELL MELDING FOR $userName';
  }

  @override
  String get henuzBirBolumYok => 'Det er ingen kapitler ennå';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabisk';
  }

  @override
  String get mesajlarCodex => 'Meldinger - Codex';

  @override
  String get kullaniciAdiHandle => 'Brukernavn (@handle)';

  @override
  String get appStoreUzerinden => 'via App Store';

  @override
  String get anaKarakterler => 'HOVEDKARAKTER';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost Mynt';
  }

  @override
  String get baslik => 'TITTEL *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Forfatteren vil skrive neste kapittel i henhold til alternativet med flest stemmer! ($poll.totalVotes avgitte stemmer)';
  }

  @override
  String get efektlerUygulaniyor => 'Effekter brukes...';

  @override
  String get muzikManuelOlarakDurduruldu => 'Musikken ble stoppet manuelt.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Skriv en kort beskrivelse som vil tiltrekke lesere. Dette er utstillingsteksten til historien din...';

  @override
  String get hikayeTaslagaAlindi => 'Historien er utarbeidet';

  @override
  String hataEmessage(Object e) {
    return 'Feil: $e.melding';
  }

  @override
  String get motorBaslatilamadi => '(Motoren kunne ikke starte)';

  @override
  String get icgudumeGuvenirim => 'Jeg stoler på instinktet mitt';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Lås opp med $coinCost mynt';
  }

  @override
  String get kahramaninZihninden => 'FRA HELTENS SINN';

  @override
  String get enCokOkunanlar => 'MEST LESTE';

  @override
  String get birKullanici => 'en bruker';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Ja! Som forfatter kan du legge til talenotater til kapitlene dine. Lesere kan lytte til forfatterens stemmenotat mens de leser kapittelet. Denne funksjonen styrker båndet mellom leser og forfatter.';

  @override
  String get fransizcaFrancais => '🇫🇷 Fransk (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Konfigurasjonslastfeil: $e';
  }

  @override
  String get populerYazarlar => 'Populære forfattere';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Skriv ny skjønnlitteratur, regisser kapitler og øk lesertall.';

  @override
  String yorumHatasiE(Object e) {
    return 'Kommentarfeil: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Lidenskapelige kjærligheter, uforglemmelige møter og intense følelser';

  @override
  String get premiumOnly => 'Kun premium';

  @override
  String get seniEnIyiTanimlayan => 'Hvilken funksjon definerer deg best?';

  @override
  String get uyeliginizAktif => 'Medlemskapet ditt er aktivt';

  @override
  String get cografiKonum => 'GEOGRAFISK PLASSERING';

  @override
  String get kararNoktasi => 'BESLUTNINGSPUNKT';

  @override
  String get example1WeekEarly =>
      'Eksempel: 1 uke for tidlig tilgang til kapitler, navnerettigheter for karakterer...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Bruk det venstre panelet for å starte meldinger eller åpne en ny samtale.';

  @override
  String get editorunVitrini => 'REDAKTØRENS UTSTILLING';

  @override
  String get paylastiginBirSeyiBegendi => 'likte noe du delte';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Du kan ikke samhandle med denne brukeren.';

  @override
  String get str0Coin => '] ?? 0 MYNT';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count brukere (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'ringe etter hjelp';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Magiske riker, drager og legendariske reiser';

  @override
  String get bolumBitirmeOrani => 'Avdelingsfullføringsgrad';

  @override
  String get yetersiz => 'UTIKKELIGE';

  @override
  String get alintiBegeni => 'Sitat/liker';

  @override
  String get sonAktiviteler => 'SISTE AKTIVITETER';

  @override
  String get codexOrijinal => 'CODEX ORIGINAL';

  @override
  String get ingiltere => 'england';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Øk troverdigheten din ved å få et bekreftet forfattermerke.';

  @override
  String get gunlukOkuma => 'Daglig lesing';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Send engasjerende varsler med emojier for å tiltrekke brukere til appen.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Legg til en meningsmåling på slutten av delen der leserne kan stemme.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Tekstuttrekksfeil: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Utdatafeil: $e';
  }

  @override
  String get yasDagilimi => '🎂 ALDERSFORDELING';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Inntektstips: Konverteringsfrekvensen din er på $conversionRate.toStringAsFixed(1)%! Myntkostnad per episode: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Premium statussjekk mislyktes: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 KJØNNSFORDELING';

  @override
  String get birKullanici1 => 'En bruker';

  @override
  String get henuzBirMesajlasmaGecmisi =>
      'Det er ingen meldingshistorikk ennå.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM-lytterfeil: $e';
  }

  @override
  String get normalBolumUcreti => 'Normal seksjonsavgift';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Historiebeskrivelsen er ikke lagt til ennå.';

  @override
  String get sesNetlestirme => 'Stemmeavklaring';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Feil ved valg av forsidebilde: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Legg til samling';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Sendt!';
  }

  @override
  String get seviyeAtladin => 'DU KOMMER OPP! 🎉';

  @override
  String get birGruptaHangiRolu => 'Hvilken rolle spiller du i en gruppe?';

  @override
  String get finansMagaza => 'FINANS & BUTIKK';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Du kan veksle mellom nattmodus og dagmodus ved å bruke temavippebryteren fra skuffmenyen øverst til høyre.';

  @override
  String get enCokTakipciliYazarlar => 'MEST FØLGTE FORFATTER';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.av(kontekst)!.avsnitt $AppLocalizations! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Han ga sin del!';

  @override
  String get firtinaHerSeyiYok =>
      'Stormen ødela alt. Du er nå den nye herskeren over denne øya...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Les denne flotte interaktive historien i Codex-appen: $storyTitle';
  }

  @override
  String get akisKayip => 'Flyt og tap';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Trendhentingsfeil: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis => 'Ingen biografi er lagt til ennå.';

  @override
  String get coinprice => 'myntPris';

  @override
  String get sonYildizGemisi => 'Det siste stjerneskipet';

  @override
  String get iyiBirBaslikVe =>
      'En god tittel og oppsummering tiltrekker leseren din 60 % mer. Skriv kort og engasjerende.';

  @override
  String get profileimg => 'profileImg';

  @override
  String get ozgurluk => 'frihet';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Hvis du slutter, vil registreringen din bli slettet. Er du sikker?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Spesielt premium-merke vises på profilen din og kommentarer.';

  @override
  String get isvicre => 'Sveits';

  @override
  String bolumDocid(Object doc) {
    return 'Seksjon $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'MEST KOMMENTERT';

  @override
  String get kizilGezegendeYasaminIlk =>
      'De første trinnene i livet på den røde planeten.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Chatopprettingsfeil: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Det er ingen detaljert kronikk eller forklaring om denne regionen ennå.';

  @override
  String get yukle => 'Last opp';

  @override
  String get efsaneOlarakHatirlananBir => 'Med en helt husket som en legende';

  @override
  String get hataOlustu1 => 'Feil oppstod:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Du kan starte fra bunnen av eller sette opp historien din på sekunder ved å bruke vår ferdiglagde mal.';

  @override
  String get girisYapKayitOl => 'Logg inn / Registrer deg';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Melding mottatt i forgrunnen: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Gi rommet nytt navn';

  @override
  String get onemliBilgilendirme => '⚠️ VIKTIG INFORMASJON';

  @override
  String get isimsizDugum => 'Node uten tittel';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 måneder siden';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Oppdater kontopassordet ditt sikkert.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Du har ingen lesehistorikk ennå.\\nBegynn å lese en historie!';

  @override
  String bolumI11(Object i) {
    return 'Seksjon $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'RISIKO FORLØTTSPUNKT';

  @override
  String get gizliGucSessizceHallederim =>
      'Skjult kraft - jeg håndterer det stille';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Når du åpnet øynene, befant du deg på en ukjent øy. Det er to veier før deg...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Velkommen, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google-påloggingsfeil: $e';
  }

  @override
  String get cikVeSil => 'Avslutt og slett';

  @override
  String get codexIkiAnaHikaye =>
      'Codex tilbyr to hovedhistorieformater:\\n\\n• Normal historie: Skrive kapitler i tradisjonell bokstil.\\n• Chat Story: Storytelling i meldingsformat (dialog i WhatsApp-stil).\\n\\nDu kan legge til, redigere og publisere kapitler i begge formatene.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Codex Premium månedlig abonnement gir:\\n\\n• Annonsefri opplevelse\\n• 45 Codex Coins hver måned\\n• Eksklusivt premium-merke på profilen din og kommentarer\\n\\nAbonnementet administreres gjennom Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X-brukernavn';

  @override
  String get bolumSayisi => 'Antall episoder';

  @override
  String get kitaplikta => 'i biblioteket';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Nevn 2 forskjellige avgjørelser leseren kan ta.';

  @override
  String get yazarOnaylariMaviTik => 'Forfattergodkjenning (blå hake)';

  @override
  String get yayinlananHikaye => 'PUBLISERT HISTORIE';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Klikk ovenfor for å vise en spesiell kunngjøring til brukere som åpner applikasjonen.';

  @override
  String get yayinlaniyor => 'Publiserer...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price Mynt/måned';
  }

  @override
  String get farkliHesaplaGirisYap => 'Logg inn/logg ut med annen konto';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Denne meldingen vil bli sendt til alle brukere på plattformen uten unntak. Vennligst bruk forsiktig.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Tiden renner ut. Vil vi finne sannheten?';

  @override
  String get yazarStudyosu1 => 'SKRIFTSTUDIO';

  @override
  String get secki => 'UTVALG';

  @override
  String get danismanPlanYaparim => 'Konsulent — Jeg legger planer';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Da jeg sto på den siste kanten av universet, var det ingenting igjen å se tilbake på. Bare en hvisking og et skinnende minne.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Opplastingsfeil for talememo: $e';
  }

  @override
  String get herTurluSoruVe => 'For spørsmål og forslag';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Lett regn og lofi-rytme synkronisert med lesere i stille rom';

  @override
  String get profilCodex1 => '- Profil - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Musikkavspillingsfeil: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Trykk på kommentarikonet nederst på leseskjermen for å skrive en kommentar om kapitlet. Du kan også velge et avsnitt for å legge igjen en innebygd kommentar direkte på den spesifikke delen.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'I går $DateFormat.Hm().format(dato)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 Øyestøtte (blått lysfilter)';

  @override
  String get podcastTarzi => 'podcast stil';

  @override
  String get tumHikayeler => 'Alle historier';

  @override
  String get baslangic => 'Start';

  @override
  String get kararAnketiEkle => 'Legg til Beslutningsundersøkelse';

  @override
  String get buttonInTheBottom =>
      'knappen i bunnmenyen for å lage en ny historie. Legg til en tittel, forsidebilde, kategori, tagger og karakterinformasjon. Velg deretter mellom';

  @override
  String get dileGoreBildirimGonder => 'SEND VARSEL PÅ SPRÅK';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Klikk på en historie på hjemmesiden eller i Utforsk-delen. På historiens detaljside';

  @override
  String get oGeceSokakLambalari2 =>
      'Gatelysene ble aldri slukket den kvelden. Men mørket var skarpere enn noen gang...';

  @override
  String get interaktif => 'interaktive';

  @override
  String get codexYazari => 'Codex forfatter';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Feil ved lesing av sveiper (sjekk regler): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Ved å abonnere på denne forfatteren får du tilgang til eksklusive episoder, innhold bak kulissene og privilegier for forfatterfellesskapet.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.i timer siden';
  }

  @override
  String get comez => 'nybegynner';

  @override
  String get introduceTuCorreoPara =>
      'Introduser tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'Varsling etter språk';

  @override
  String get topluAlimdaBolumUcreti => 'Seksjonsgebyr for bulkkjøp';

  @override
  String get fotograf => 'bilde';

  @override
  String get donusumOrani => 'Konverteringsfrekvens';

  @override
  String get kategoriSecin => 'Velg kategori';

  @override
  String get netGelirYazaraKalan => 'Nettoinntekt (resten til forfatter)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'I kapitler med lydfortelling åpnes en førsteklasses lydspiller. Den tilbyr funksjoner som tekstsporing i karaoke-stil, equalizer, bokmerke, hastighetskontroll, søvntimer og nedlastinger.';

  @override
  String get geceOkumalari => 'Nattlesninger';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'Et eksklusivt merke vises på profilen din og kommentarer.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'Denne historien er gratis. Endre prisalternativer i innstillingene for å begynne å tjene mynter.';

  @override
  String get kullaniciDuzeltildi => '] bruker korrigert.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Alt her er mye annerledes enn det ser ut til...';

  @override
  String get genelBakis => 'OVERSIKT';

  @override
  String countKisi(int count) {
    return '$count personer';
  }

  @override
  String hataE1(Object e) {
    return 'Feil: $e';
  }

  @override
  String get secenekB => 'Alternativ B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:sa|han spurte|ropte|hvisket|sa)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODEX MYNT';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins er den virtuelle valutaen i appen. Du kan tjene dem ved å:\\n\\n• Daglig pålogging\\n• Lese historier\\n• Å forlate\\n• Å tjene prestasjonsmerker\\n• Rangere høyt på poengtavlen\\n\\nDu kan også kjøpe mynter fra Myntbutikken via Google Play.';

  @override
  String get yonetDuzenle => 'Administrer og rediger';

  @override
  String get sonSoruSeninHikyen =>
      'Siste spørsmål: Hvordan skal historien din ende?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Du kan begynne å lese ved å trykke på knappen. Du kan endre tekststørrelse, skrifttype, linjeavstand og lesetema (Lys, Mørk, Sepia, Papir) på leseskjermen.';

  @override
  String get tamamlandi1 => 'fullført';

  @override
  String get takipciler => 'følgere';

  @override
  String get dugum => 'Node';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Bli med oss for å skrive din egen historie, diskutere med fellesskapet og mer.';

  @override
  String get premiumEserinizBulunmuyor => 'Du har ikke premium arbeid';

  @override
  String get huzun => '#tristhet';

  @override
  String get buyukSavaslarVeZaferler => 'Store kamper og seire';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTISK] ProfileCheckWrapper -> Returnerer CompleteProfileScreen';

  @override
  String get takipEt => 'FØLG';

  @override
  String get noPremiumStoriesYet => 'Ingen premiumhistorier ennå';

  @override
  String get turkceTr => 'tyrkisk (TR)';

  @override
  String get islemler => 'Transaksjoner';

  @override
  String get dengeliOkuma => 'BALANSERT LESING';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Fortidens skygger følger oss...';

  @override
  String get ortKalmaSuresi => 'Gj.sn. Oppholdets lengde';

  @override
  String get kufur1 => 'banning 1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Seksjon: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Hjelp denne forfatteren å produsere bedre historier og skape nye verdener ved å støtte ham! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Koble din til en publisert historie av deg.';

  @override
  String get aktifKullanicilarGorecek => 'Aktiv (brukere vil se)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders leser i denne delen';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Oppdag - Codex';
  }

  @override
  String get butonunaTiklayin => 'Klikk på knappen.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'Jeg har en stor hemmelighet å fortelle deg... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount folk leser denne historien sammen med deg for øyeblikket';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Diskusjoner - Codex';
  }

  @override
  String get channelNameOnProfile => 'Kanalnavn på profil';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Opprinnelig meldingsfeil: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'DAGENS AKTIVE LESETIDER';

  @override
  String get profilimCodex => 'Min profil - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Ved å klikke kan du se alle historiene du har lest, den siste episoden du slapp og lesetiden din.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTISK] ProfileCheckWrapper -> Returnerer hovedskjerm!';

  @override
  String get bunuOkuyanlarSunuDa => 'Folk som leser dette, leser også dette';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Administrer kunngjøringene som vises når brukere åpner applikasjonen eller nettstedet, deres varighet og se/klikkfrekvenser her.';

  @override
  String get banaGercektenGuveniyorMusun => 'Stoler du virkelig på meg?';

  @override
  String get yazaski => 'Sommerkjærlighet';

  @override
  String get kagit1 => 'papir';

  @override
  String get chaptersWithAudioNarration =>
      'Kapitler med lydfortelling åpner en førsteklasses lydspiller med tekstsporing i karaoke-stil, en equalizer, bokmerke, hastighetskontroll, sleep-timer og nedlastingsalternativer.';

  @override
  String get isimsizEser => 'Arbeid uten tittel';

  @override
  String get henuzHikayeBulunamadi => 'Ingen historier funnet ennå';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Utforsk - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Lyden du hører når du lukker øynene er faktisk fortidens stille skrik.';

  @override
  String get kullaniciYok => 'Ingen brukere!';

  @override
  String get str1824Yas => '18 - 24 år';

  @override
  String get yorumOrani => 'Kommentarrate';

  @override
  String get isimsizKitap => 'Uten tittel bok';

  @override
  String get muzikJustaudioIleBaslatildi => 'Musikken startet med just_audio.';

  @override
  String get terkNoktasi => '🔴 Abandonment Point';

  @override
  String get italya => 'Italia';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Mynter';
  }

  @override
  String get sistemYapilandirma => 'SYSTEM OG KONFIGURASJON';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinutes minutter siden';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'Hva gjør du på fritiden?';

  @override
  String get ara => 'Søk...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours timer siden';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Mynter';
  }

  @override
  String get acilisPopupDuyurulari => 'Åpning av popup-kunngjøringer';

  @override
  String get zorBirKararVermek =>
      'Du må ta en vanskelig avgjørelse. Hva enn du gjør?';

  @override
  String get paylastiginBirSeyiBegendi1 => '] likte noe du delte.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'La ham åpne den hemmelige døren i slottet';

  @override
  String get sistemMesaji => 'Systemmelding';

  @override
  String get codex => 'Codex ✨';

  @override
  String get hedefDil => 'Målspråk';

  @override
  String get ozet => 'SAMMENDRAG';

  @override
  String get satislar => 'SALG';

  @override
  String get odemeler => 'BETALINGER';

  @override
  String get magaza => 'BUTIKK';

  @override
  String get belirtmekIstemiyorum => 'Foretrekker å ikke si';

  @override
  String get sohbetEt => 'Chat';

  @override
  String get begeni => 'Liker';

  @override
  String get yeniYanit => 'Nytt svar';

  @override
  String get konumIzniReddedildi => 'Plasseringstillatelse nektet';

  @override
  String get harikaBirHikayeYaz => 'Skriv en flott historie!';

  @override
  String get paylas => 'Del';

  @override
  String get yolunSonuBelirsiz => 'Enden på veien er usikker...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Opptjening, innkjøp og ansvar';

  @override
  String get codexWrapped1 => 'Codex innpakket';

  @override
  String get memberAddedSuccessfully => 'Medlem lagt til!';

  @override
  String get addMember => 'Legg til medlem';

  @override
  String get searchByUsername => 'Søk etter brukernavn...';

  @override
  String get shareChannel => 'Del kanal';

  @override
  String get addMembers1 => 'Legg til medlemmer';

  @override
  String get editChannel1 => 'Rediger kanal';

  @override
  String get deleteChannel => 'Slett kanal';

  @override
  String get thisActionCannotBeUndone => 'Denne handlingen kan ikke angres';

  @override
  String get deleteChannel1 => 'Vil du slette kanalen?';

  @override
  String get leaveChannel => 'Forlat kanalen';

  @override
  String get youWillNoLongerReceiveMessages =>
      'Du vil ikke lenger motta meldinger';

  @override
  String get leaveChannel1 => 'Vil du forlate kanalen?';

  @override
  String get inviteOthersToJoin => 'Inviter andre til å bli med';

  @override
  String get channelId => 'Kanal-ID';

  @override
  String get channelIdCopiedToClipboard =>
      'Kanal-ID kopiert til utklippstavlen';

  @override
  String get channelOwner => 'KANALEIER';

  @override
  String get roomManagement => 'ROMSTYRING';

  @override
  String get changePassword1 => 'Endre passord';

  @override
  String get detayPaneli => 'Detaljpanel';

  @override
  String get dilLanguage => 'Språk';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Reparasjonssystem';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Skriv en slående setning eller sitat for å tiltrekke lesere.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Du kan legge til en kort undertekst eller kontekst.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Last opp et tilpasset bakgrunnsbilde eller tilpass fargeoverganger.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'Gi historien din et slående navn';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Jeg eier opphavsretten til denne historien.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Denne historien inneholder vokseninnhold.';

  @override
  String get codexOriginals1 => 'Codex originaler';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Mest leste og diskuterte historier av samfunnet';

  @override
  String get enCokOkunan10Hikaye => 'Topp 10 mest leste historier';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Magi, eventyr, skole og oppslukende universer';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Høyt rangerte, skjulte perler som venter på å bli oppdaget';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Administrer kontosikkerhet og brukerpreferanser.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Tjen på verkene dine, oppgrader forfatterstatusen din og bli med på arrangementer.';

  @override
  String get toplulukEtkinlikler => 'Fellesskap og arrangementer';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Plattformregler, bruksvilkår og personvernregler.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Få tilgang til systemadministrasjon, moderering, økonomi og utstillingsverktøy.';

  @override
  String get kutuphane => 'Bibliotek';

  @override
  String get romanVeyaOykuKurgusuOlusturun =>
      'Lag en roman eller historiefiksjon';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Denne kanalen er for varsler i appen.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Sender emoji-varsler basert på enhetsspråk.';

  @override
  String get addPeopleToRoom => 'Legg til personer i rommet';

  @override
  String get searchMembers1 => 'Søk medlemmer';

  @override
  String get noAccessibleMembersFound =>
      'Ingen tilgjengelige medlemmer funnet.';

  @override
  String get roomName => 'Romnavn';

  @override
  String get categoryName => 'Kategorinavn';

  @override
  String get voiceRoomFree => 'Voice Room (gratis)';

  @override
  String get imageUrlOptional => 'Bilde-URL (valgfritt)';

  @override
  String get perdePitch => 'Pitch';

  @override
  String get syncStats => 'Synkroniser statistikk';

  @override
  String get shareToChannel => 'Del til kanalen';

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
    return '📖 $storyTitle — Laget med Codex';
  }

  @override
  String priceCoinAy(String price) {
    return '$price Mynter/måned';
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
  String get etiketYazipEnterBasin => 'Skriv inn en kode og trykk Enter';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Skriv inn et tegnnavn og trykk Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Eksklusive serier du kun kan lese på Codex';

  @override
  String codexWrappedYear(String year) {
    return 'Kodeks pakket $year';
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
    return 'Markør $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'Jeg er $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ System reparert: $result';
  }

  @override
  String get varsayilan => 'STANDARD';

  @override
  String get ornBolum4tenDiyalog =>
      'For eksempel en uforglemmelig dialog fra kapittel 4...';

  @override
  String get profilFotografiSubtitle =>
      'Sirkulær avatar som vises i historiene og kommentarene dine.';

  @override
  String get kapakFotografiSubtitle =>
      'Bredt bilde som vises øverst på profilen din. Anbefalt: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName ga deg kapittelet \"$senderName\"!';
  }

  @override
  String get birOkur => 'En leser';

  @override
  String get codysStudyo => 'CODYS STUDIO';

  @override
  String get yeniCodysTeaserOlustur => 'Lag ny Codys teaser';

  @override
  String get codysYayinla => 'Publiser Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Publiser Cody\'s Teaser på Utforsk';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Historietilkobling (valgfritt)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Koble Codys teaser til en av de publiserte historiene dine.';

  @override
  String get alintiTeaserMetni => '2. Sitat & Teaser-tekst';

  @override
  String get yazarNotuAciklama => '3. Forfatternotat/beskrivelse (valgfritt)';

  @override
  String get gorselDegradeTasarimi => '4. Visual & Gradient Design';

  @override
  String get bagimsizCodys => 'Independent Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Du har ingen publiserte historier. Du kan også publisere Cody\'s uavhengig.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Du må logge inn for å dele en Cody\'s.';

  @override
  String get codysBasariylaYayinlandi => 'Cody har publisert vellykket! 🎉';

  @override
  String get codysOlusturCodex => 'Lag Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Er du sikker på at du vil slette noden \"$title\"?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" slettet.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Les denne fantastiske interaktive historien på Codex-appen: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Skriv en kort beskrivelse for å fengsle leserne. Dette er utstillingsteksten til historien din...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Passord kunne ikke opprettes: $error';
  }

  @override
  String get buradanBaslaUst => '1. START HER';

  @override
  String get hikayeSonuUst => 'HISTORIE SLUTT';

  @override
  String get kararNoktasiUst => 'BESLUTNINGSPUNKT';

  @override
  String get son => 'Slutt';

  @override
  String get eksik => 'Mangler';

  @override
  String get baslikZorunlu => 'TITTEL *';

  @override
  String get kategoriZorunlu => 'KATEGORI *';

  @override
  String get dilZorunlu => 'SPRÅK *';

  @override
  String get hedefKitle => 'MÅL PUBLIKUM';

  @override
  String get kapakResmiUst => 'FORSIDEBILDE';

  @override
  String get orijinal => 'Original';

  @override
  String get isimsizHikaye => 'Historie uten tittel';

  @override
  String get azOnce => 'Akkurat nå';

  @override
  String get begen => 'Liker';

  @override
  String get yorum => 'Kommentar';

  @override
  String get hediye => 'Gave';

  @override
  String get geri => 'Tilbake';

  @override
  String get yetiskin => 'Moden';

  @override
  String get karakterler => 'Karakterer';

  @override
  String get evet => 'Ja';

  @override
  String get hayir => 'Nei';

  @override
  String get genel => 'Generelt';

  @override
  String get detaylar => 'Detaljer';

  @override
  String get ayarlar => 'Innstillinger';

  @override
  String get yeniHikayeOlustur => 'Lag ny historie';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Definer den grunnleggende informasjonen i historien din';

  @override
  String get anonim => 'Anonym';

  @override
  String get bolumlerUpper => 'KAPITTEL';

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
  String get begeniStat => 'Liker';

  @override
  String get yorumStat => 'Kommentarer';

  @override
  String get kelimeStat => 'Ord';

  @override
  String get okumaStat => 'Lesetid';

  @override
  String get yayinTarihiLabel => 'Publiseringsdato';

  @override
  String get durumLabel => 'Status';

  @override
  String get dilLabel => 'Språk';

  @override
  String get telifLabel => 'Opphavsrett';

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
    return 'Kapittel $number';
  }

  @override
  String get badgeOriginal => 'ORIGINAL';

  @override
  String get readsCountSuffix => 'Leser';

  @override
  String get likesCountSuffix => 'Liker';

  @override
  String get collectionNightReadsTitle => 'Nattlesninger';

  @override
  String get collectionNightReadsSubtitle =>
      'Oppslukende mystikk- og thrillerhistorier før søvn';

  @override
  String get collectionEpicWorldsTitle => 'Episke verdener';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Magiske riker, drager og legendariske reiser';

  @override
  String get collectionHeartbeatTitle => 'Hjerteslag';

  @override
  String get collectionHeartbeatSubtitle =>
      'Lidenskapelige romanser, uforglemmelige møter og intense følelser';

  @override
  String get tagTrailers => '🎬 Trailere';

  @override
  String get tagAudio => '🎙️ Lyd';

  @override
  String get tagNewDiscoveries => '✨ Nye oppdagelser';

  @override
  String get startCodysFeed => 'Start Codys feed';

  @override
  String get firstChapter => 'Kapittel 1';

  @override
  String get untitledBook => 'Uten tittel bok';

  @override
  String get tagGlobal => 'Globalt';

  @override
  String get enYeni => 'Nyeste';

  @override
  String get sonuc => 'Resultater';

  @override
  String get aboutUs => 'Om oss';

  @override
  String get rules => 'Fellesskapsregler';

  @override
  String get contact => 'Kontakt og støtte';

  @override
  String get legalNotice => 'Juridisk varsel';

  @override
  String get aboutUsTitle => 'Om Codex';

  @override
  String get aboutUsContent =>
      'VELKOMMEN TIL CODEX - FREMTIDEN FOR DIGITAL FORTELLING\n\n1. HVEM ER VI\nCodex er en neste generasjons interaktiv historielesing og kreativ skrivingsplattform designet for lesere og forfattere over hele verden. Vi blander oppslukende visuell design, grenbasert narrativ valgmekanikk, fellesskapsdiskusjoner og inntektsgenerering for skapere til en sømløs opplevelse på tvers av plattformer tilgjengelig på web, iOS og Android.\n\n2. INTERAKTIV LESEOPPLEVELSE\n- Leservalg: Form historien ved viktige knutepunkter og utforsk alternative avslutninger.\n- Cody Short Quotes: Oppdag fengslende historieøyeblikk, sitater og teasere laget med tilpassede gradientkort.\n- Lyd og fortelling: Lytt til historier med rik fortellerlyd og oppslukende lydsporavspilling.\n- Direkte diskusjoner og in-line kommentarer: Ta kontakt med andre lesere rett innenfor kapittelavsnitt.\n\n3. FOR SKRIVERE OG SKAPERE\n- Skaperinntektsgenerering: Tjen inntekter fra historiene dine gjennom premium kapittellåser, lesertips og eksklusive forfatterabonnementer.\n- Skaperstudio: Lag historier, administrer karakterark, sett grennoder, spor analyser og tilpass priser for kapittelopplåsing.\n- Verifiserte forfatteremblemer: Bygg opp omdømme, få synlighet på populære reklametavler, og trekk inntekter direkte til bankkontoen din.\n\n4. GLOBAL TILGJENGELIGHET\nCodex er lokalisert til 60 globale språk med umiddelbar oversettelse og responsiv webdesign, som styrker historiefortellere og lesere på alle kontinenter.\n\nOppdrag: Å gi enhver stemme i stand til å fortelle sin historie og gi leserne grenseløse oppslukende verdener.';

  @override
  String get communityRulesTitle =>
      'Retningslinjer for fellesskapet og innholdsregler';

  @override
  String get communityRulesContent =>
      'CODEX FELLESSKAPENS RETNINGSLINJER OG RETNINGSLINJER FOR INNHOLD\nSist oppdatert: 2026\n\n1. RESPEKT OG SIKKERHET\nCodex er et innbydende fellesskap for kreative uttrykk. Vi opprettholder nulltoleranse for:\n- Trakassering, mobbing, trusler eller hatytringer rettet mot rase, etnisitet, religion, funksjonshemming, kjønn eller seksuell legning.\n- Doxxing, deling av private personopplysninger eller etterligning av andre individer eller skapere.\n\n2. IMMATERIELL EIENDOM OG ORIGINAL ARBEID\n- Du beholder 100 % av dine immaterielle rettigheter for originale historier publisert på Codex.\n- Plagiat, kopiering, oversettelse uten eksplisitt tillatelse eller opplasting av opphavsrettsbeskyttede verk er strengt forbudt.\n- Gjentatte brudd på opphavsrett resulterer i permanent kontosuspensjon og fjerning av innhold.\n\n3. MODENT OG SENSITIVT INNHOLD\n- Historier som inneholder modne temaer (vold, eksplisitt romantikk, psykologiske thrillere) må merkes på riktig måte med etiketten 18+ Mature ved publisering.\n- Umerket eksplisitt innhold eller innhold som involverer skade på mindreårige vil bli slettet permanent umiddelbart.\n\n4. RETTIG BRUK OG FELLESSKAPATFERD\n- Ikke spam kommentarseksjoner, diskusjonstavler eller leselister med reklamelenker eller irrelevant innhold.\n- Manipulering av lesemålinger, kunstig stemmeøkning eller botting-kontoer er strengt forbudt.';

  @override
  String get contactUsTitle => 'Kontakt og hjelpesenter';

  @override
  String get contactUsContent =>
      'TRENGER HJELP ELLER HAR SPØRSMÅL? VI ER HER FOR DEG\n\n1. OFFISIELL E-POST FOR STØTTE\nFor teknisk assistanse, kontoforespørsler, spørsmål om betaling/lommebok eller generell tilbakemelding:\n- E-post: hello@codexstories.com\n- Typisk responstid: Innen 24-48 arbeidstimer.\n\n2. STØTTE FOR FORFATTER OG VERIFIKASJON\nHvis du er en forfatter som søker om bekreftet merkestatus, abonnementsinntektspartnerskap eller kontraktsforespørsler:\n– Subject line prefix: [Author Support] eller [Verification Request]\n- Send til: hello@codexstories.com\n\n3. MERKNADER FOR OPPHAVSRETT OG DMCA-fjernelse\nHvis du mener innhold på Codex krenker opphavsretten din, vennligst oppgi:\n- Identifikasjon av det opphavsrettsbeskyttede verket.\n- URL/link til det krenkende materialet.\n- Bevis på eierskap og kontaktinformasjon.\n- Send til: hello@codexstories.com med emnet [DMCA Notice].\n\n4. SOSIALT OG SAMFUNN\nFølg våre offisielle kanaler for plattformoppdateringer, skrivekonkurranser og leseutfordringer.';

  @override
  String get legalDisclosureFullContent =>
      'JURIDISK INFORMASJON, RETNINGSLINJER FOR MONETISERING OG ANSVARSFRASKRIVELSE\nSist oppdatert: 2026\n\n1. DIGITAL MYNTØKONOMI\n- Mynter kjøpt i Codex er virtuelle varer i appen som utelukkende brukes til å låse opp premiumkapitler, tipsforfattere og få tilgang til eksklusivt innhold.\n- Virtuelle mynter har ingen kontantekvivalenter og kan ikke refunderes eller overføres utenfor plattformen.\n\n2. FORSKRIFTENS OPPTETNINGER OG UTTREKK\n- Verifiserte forfattere som tjener mynter gjennom låste kapitler, abonnentkort og tips kan be om fiat-utbetalinger via Writer Wallet.\n– Utbetalingsforespørsler er underlagt minimumsuttaksterskler, standard behandlingsverifisering og regionale skatteregler.\n\n3. PLATTFORMGEBYR OG DRIFTSKOSTNADER\n- Codex beholder en standard plattformavgift for å dekke serverinfrastruktur, skydatalagring, betalingsbehandlerprovisjoner og kontinuerlig funksjonsvedlikehold.\n\n4. ANSVARSFRASKRIVELSE\n- Alle brukergenererte historier, kommentarer og diskusjoner representerer utelukkende synspunktene til deres respektive forfattere.\n- Codex garanterer ikke at tjenesten vil være uavbrutt eller feilfri, men streber etter maksimal pålitelighet og dataintegritet.';

  @override
  String get webGuestBannerText =>
      'Logg inn for å lese historier og kapitler om Codex.';

  @override
  String get storyPricingSettings => 'Innstillinger for historiepris';

  @override
  String get manageStory => 'Administrer';

  @override
  String get notificationsSeoDesc =>
      'Codex-varslings- og tilbakemeldingssenter.';

  @override
  String get notificationsSubtitle =>
      'Aktivitet på historiene dine, lesing av interaksjoner og fellesskapskunngjøringer';

  @override
  String get markAllReadSuccess => 'Alle varsler er merket som lest.';

  @override
  String get supportAndFeedback => 'Support og tilbakemelding';

  @override
  String get noNotificationsYet => 'Ingen varsler ennå.';

  @override
  String get contactCodexTeam => 'Kontakt Codex-teamet';

  @override
  String get contactCodexTeamDesc =>
      'Del tilbakemeldinger, funksjonsideer eller tekniske problemer med oss.';

  @override
  String get feedbackSentSuccess => 'Tilbakemeldingen din er sendt. Takk!';

  @override
  String get loginToViewNotifications => 'Logg på for å se varslene dine';

  @override
  String get leaderboardSeoDesc =>
      'Codex Leaderboard: Topprangerte forfattere, trender og mest aktive lesere.';

  @override
  String get leaderboardSubtitle =>
      'Topprangerte forfattere, trendende verk og mest aktive lesere på Codex';

  @override
  String get metricReads => 'Leser';

  @override
  String get liste => 'Liste';

  @override
  String get alinti => 'Sitat';

  @override
  String get kategorilerVeKanallar => 'Kategorier og kanaler';

  @override
  String get tartismaBaslatAciklama =>
      'Del tankene dine med samfunnet, still spørsmål eller diskuter teorier.';

  @override
  String get reklamKoduHtmlScript =>
      'Annonsekode (HTML / Script / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'å publisere raskt';

  @override
  String get gundemdekiKonular => 'Populære emner';

  @override
  String get ilkTartismayiSenBaslat =>
      'Ingen emner er åpnet her ennå. Vær den første til å starte en diskusjon!';

  @override
  String get etiketEkleHint =>
      'Legg til tagger (f.eks. #fantasy, #characters)...';

  @override
  String get tartismaIcerigi => 'Diskusjonsinnhold';

  @override
  String get hikayeBagla => 'Legg ved historie';

  @override
  String get reklamKoduHint =>
      'Lim inn <script>...</script>- eller <ins class=\'adsbygoogle\'>...</ins>-koden her';

  @override
  String get inceleDetay => 'Utforsk';

  @override
  String get sohbetlerdeAra => 'Søk i chatter...';

  @override
  String get bannerBaslik => 'Bannertittel';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Aktiverer integrerte annonseplasseringer og skriptannonser på tvers av nettstedet.';

  @override
  String get saatOnce => 'timer siden';

  @override
  String get lutfenBirBaslikGirin => 'Vennligst skriv inn en tittel';

  @override
  String get sponsorlu => 'Sponset';

  @override
  String get sponsorluIcerik => 'Sponset innhold';

  @override
  String get gorsel => 'Bilde';

  @override
  String get kanallardaAra => 'Søk i kanaler...';

  @override
  String get sen => 'Du';

  @override
  String get tartismaBasariylaOlusturuldu => 'Diskusjon publisert vellykket!';

  @override
  String get oku => 'Les';

  @override
  String get tartismaIcerikHint => 'Hva er dine tanker? Skriv detaljer her...';

  @override
  String get hikayeSec => 'Velg en historie';

  @override
  String get tartismaBasligiHint =>
      'Skriv en overbevisende tittel som oppsummerer hovedemnet...';

  @override
  String get sponsorluIcerikAciklama =>
      'Kurserte anbefalinger og utgiverkunngjøringer for fellesskapet vårt.';

  @override
  String get baglantiPanoyaKopyalandi =>
      'Linken er kopiert til utklippstavlen!';

  @override
  String get haftaninYazarlari => 'Ukens forfattere';

  @override
  String get egik => 'Kursiv';

  @override
  String get birHataOlustu => 'Det oppsto en feil';

  @override
  String get teoriVeInceleme => 'Teori og gjennomgang';

  @override
  String get yenile => 'Oppdater';

  @override
  String get gorselEkle => 'Legg til bilde';

  @override
  String get ayarlarBasariylaKaydedildi => 'Innstillingene er lagret!';

  @override
  String get lutfenBirIcerikGirin => 'Vennligst skriv inn diskusjonsinnhold';

  @override
  String get yazarlarYukleniyor => 'Laster inn forfattere...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Egendefinerte sponsor-/kampanjebannerinnstillinger';

  @override
  String get sonucBulunamadi => 'Ingen resultater funnet';

  @override
  String get ornekBannerAciklama => 'f.eks.: Oppdag vår nye fantasy-serie nå!';

  @override
  String get yeniBirTartismaBaslat => 'Start en ny diskusjon';

  @override
  String get iptal => 'Avbryt';

  @override
  String get dakikaOnce => 'minutter siden';

  @override
  String get mesajlar => 'Meldinger';

  @override
  String get toplulukKurallariKisa =>
      'Bruk et respektfullt språk, advar om spoilere og respekter opphavsretten.';

  @override
  String get ornekBannerBaslik => 'f.eks.: Ukens fremhevede bok';

  @override
  String get birKanalSecin => 'Velg en kanal';

  @override
  String get reklamAyarlariniKaydet => 'Lagre annonseinnstillinger';

  @override
  String get bannerHedefBaglanti => 'Bannermållink (URL)';

  @override
  String get kanallar => 'Kanaler';

  @override
  String get reklamlariEtkinlestir => 'Aktiver annonser';

  @override
  String get tartismaBasligi => 'Diskusjonstittel';

  @override
  String get kalin => 'Fet';

  @override
  String get hikayeAraHint => 'Søk etter historietittel eller forfatter...';

  @override
  String get bagliHikaye => 'Vedlagt historie';

  @override
  String get yeniBirSohbetBaslatin =>
      'Søk eller bruk den nye meldingsknappen for å begynne å chatte med en leser eller skribent.';

  @override
  String get tartismayiYayinla => 'Publiser diskusjon';

  @override
  String get profil => 'Profil';

  @override
  String get yazarlikTavsiyesi => 'Skriveråd';

  @override
  String get kod => 'Kode';

  @override
  String get reklamYonetimi => 'Annonseadministrasjon';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Del dine tanker, teorier eller spørsmål med fellesskapet...';

  @override
  String get reklamYonetimiAciklama =>
      'Konfigurer annonse- og sponsorplasser på tvers av nettstedet.';

  @override
  String get toplulukKurallari => 'Retningslinjer for fellesskapet';

  @override
  String get hikayeHakkinda => 'Om historien';

  @override
  String get bannerAciklama => 'Bannerbeskrivelse';

  @override
  String get bannerGorselUrl => 'URL til bannerbilde';

  @override
  String get direktMesajlar => 'Direkte meldinger';

  @override
  String get kesfet => 'Utforsk';

  @override
  String get birSohbetSecin => 'Velg en chat';

  @override
  String get pulseSixtyLanguagesLiterature => 'Litteratur på 60 språk';

  @override
  String get pulseAudioStoriesAndNarration => 'Lydhistorier og fortellinger';

  @override
  String get pulseInteractiveAndCoAuthored => 'Interaktivt og flere forfattere';

  @override
  String get pulseWriterAndReaderClubs => 'Forfatter- og leseklubber';

  @override
  String get appleSignInAdminTitle => 'Logg på med Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Vis eller skjul alternativet Logg på med Apple for nett- og mobilbrukere.';

  @override
  String get secureAuthNote =>
      'Sikker og kryptert pålogging • Personvernet ditt er beskyttet';

  @override
  String get kitapKulubu => 'Bokklubb';

  @override
  String get yazarlikTavsiyeleri => 'Skriveråd';

  @override
  String get karakterAnalizi => 'Karakteranalyse';

  @override
  String get evrenTasarimi => 'Verdensbygging';

  @override
  String get sesliHikayeler => 'Lydhistorier';

  @override
  String get codexUyesi => 'Codex-medlem';

  @override
  String get tartisma => 'Diskusjon';

  @override
  String get tumAkis => 'Alle strømmer';

  @override
  String get populerVeTrend => 'Populært & Trender';

  @override
  String get benimBasliklarim => 'Mine emner';

  @override
  String get okur => 'Leser';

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
  String get communityNewsHeadline => 'Fellesskapspuls';

  @override
  String get communityLiveBadge => 'DIREKTE';

  @override
  String communityUserJoined(String name) {
    return '$name ble med i Codex! Velkommen! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name har publisert sin første bok: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name har delt en ny historie: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» trender nå! 🔥';
  }

  @override
  String get communityJustNow => 'Akkurat nå';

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
  String get exploreSubtitle => 'Oppdag historier, univers og forfattere';

  @override
  String get popularGenres => 'Populære sjangre';

  @override
  String get genresCountSuffix => 'Sjangre';

  @override
  String get curatedBadge => 'Utvalgt';

  @override
  String get topTenBadge => 'TOPP 10';

  @override
  String get trendingRankBadge => 'TRENDER';

  @override
  String get storyCountUnit => 'verk';

  @override
  String get codexOriginalBadge => 'CODEX ORIGINAL';

  @override
  String get newReleases => 'Nye utgivelser';

  @override
  String get popularAuthors => 'Populære forfattere';

  @override
  String get anonymousUser => 'Anonym';

  @override
  String get newBadge => 'NY';

  @override
  String get chapterDecisionPoll => 'AVSLUTTENDE BESLUTNINGSAVSTEMNING';

  @override
  String get pollClosed => 'Avsluttet';

  @override
  String pollSubtitleDesc(int count) {
    return 'Forfatteren kan forme neste kapittel basert på flest stemmer • $count stemmer';
  }

  @override
  String pollVoteCount(int count) {
    return '$count stemmer';
  }

  @override
  String get endOfChapterPollTitle =>
      'Beslutnings- / spådomsavstemning ved kapittelslutt';

  @override
  String get addEndOfChapterPoll => 'Legg til avstemning ved kapittelslutt';

  @override
  String get endOfChapterPollDesc =>
      'Leserne kan stemme over historiens valg på slutten av kapittelet.';

  @override
  String get updateChapterAndPollDesc =>
      'Oppdater endringer og avstemningsinnstillinger.';

  @override
  String get pollBadge => 'Avstemning';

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
