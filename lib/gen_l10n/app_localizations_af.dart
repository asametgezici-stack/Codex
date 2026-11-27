// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Afrikaans (`af`).
class AppLocalizationsAf extends AppLocalizations {
  AppLocalizationsAf([String locale = 'af']) : super(locale);

  @override
  String get appName => 'Kodeks';

  @override
  String get codyTitle => 'Die van Cody';

  @override
  String get codySubtitle => 'Vind nuwe stories deur te swiep';

  @override
  String get publish => 'Publiseer';

  @override
  String get selectStoryOptional => '1. Kies storie (opsioneel)';

  @override
  String get noStoryNeeded =>
      'Jy hoef nie jou plasing aan \'n storie te koppel nie.';

  @override
  String get independentPost => 'Onafhanklike Pos';

  @override
  String get selectColor => 'Kies Kleur';

  @override
  String get sendMessage => 'Stuur as boodskap';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nEk het hierdie wonderlike Cody op die Codex-toepassing ontdek! ✨\nLaai nou af: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Skep Cody';

  @override
  String get livePreview => 'REGSTREEKS VOORSIEN';

  @override
  String get quoteHint => 'Skryf \'n treffende aanhaling hier...';

  @override
  String get gradientPresets => 'Gradiëntvoorinstellings';

  @override
  String get codySuccess => 'Cody is suksesvol bygevoeg! 🎉';

  @override
  String get codyEmpty => 'Nog geen Codys nie.';

  @override
  String get saved => 'Gestoor';

  @override
  String get savedTeasersSubtitle => 'Jou gestoorde plasings';

  @override
  String get noSavedTeasers => 'Jy het nog geen plasings gestoor nie.';

  @override
  String get readingList => 'LEESLYS';

  @override
  String get premiumMembership => 'Premium lidmaatskap';

  @override
  String get premiumBenefit => 'Onbeperkte lees en skryf';

  @override
  String get readingHistory => 'Lees Geskiedenis';

  @override
  String get coinStore => 'Muntwinkel';

  @override
  String get dayMode => 'Dagmodus';

  @override
  String get nightMode => 'Nagmodus';

  @override
  String get helpSupport => 'Hulp en ondersteuning';

  @override
  String get shareApp => 'Deel App';

  @override
  String get viewProfile => 'Bekyk profiel';

  @override
  String get shareAppText =>
      'Codex - Storie Lees & Skryf Platform\n\nOntdek duisende stories, skryf jou eie!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Ontdek';

  @override
  String get noDiscoverContent => 'Nog geen inhoud om te ontdek nie.';

  @override
  String sharedTeaser(String title) {
    return 'Het \'n Cody gedeel: $title';
  }

  @override
  String sentTo(String name) {
    return 'Gestuur na $name';
  }

  @override
  String get sendToFriend => 'Stuur aan Vriend';

  @override
  String get searchFriend => 'Soek vir vriende...';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Kanselleer';

  @override
  String get delete => 'Vee uit';

  @override
  String error(String errorMessage) {
    return 'Fout: $errorMessage';
  }

  @override
  String get loading => 'Laai tans...';

  @override
  String get trendingStories => 'Trending stories 🔥';

  @override
  String get bestOfWeek => 'Beste van die week';

  @override
  String get bestOfWeekDesc => 'Die meeste gelees hierdie week';

  @override
  String get hiddenGems => 'Versteekte juwele';

  @override
  String get hiddenGemsDesc => 'Wag om ontdek te word';

  @override
  String get shortAndSweet => 'Kort & Soet';

  @override
  String get shortAndSweetDesc => 'Verhale wat jy in een sitting kan afhandel';

  @override
  String get featuredCollections => 'Uitstalversamelings';

  @override
  String get freshAuthors => 'VARS SKRYWERS 🌟';

  @override
  String get waitingToBeDiscovered => 'WAG OM ONTDEK TE WORD 💎';

  @override
  String get whatsYourMood => 'Wat is jou bui?';

  @override
  String get moodSad => 'Hartseer';

  @override
  String get moodExciting => 'Opwindend';

  @override
  String get moodRomantic => 'Romanties';

  @override
  String get moodScary => 'Skrikwekkend';

  @override
  String get moodRelaxing => 'Ontspannend';

  @override
  String get moodMysterious => 'Geheimsinnig';

  @override
  String get moodFunny => 'Snaaks';

  @override
  String get processing => 'Verwerk tans …';

  @override
  String get save => 'Stoor';

  @override
  String get update => 'Dateer op';

  @override
  String get add => 'Voeg by';

  @override
  String get close => 'Maak toe';

  @override
  String get send => 'Stuur';

  @override
  String get share => 'Deel';

  @override
  String get message => 'Boodskap';

  @override
  String get linkCopied => 'Skakel na knipbord gekopieer';

  @override
  String get edit => 'Wysig';

  @override
  String get remove => 'Verwyder';

  @override
  String get unknown => 'Onbekend';

  @override
  String get status => 'Status';

  @override
  String get reject => 'Verwerp';

  @override
  String get pay => 'Betaal';

  @override
  String get price => 'Prys';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nee';

  @override
  String get all => 'Almal';

  @override
  String loginFailed(String error) {
    return 'Aanmelding misluk: $error';
  }

  @override
  String generalError(String message) {
    return 'Algemene fout: $message';
  }

  @override
  String get googleUser => 'Google-gebruiker';

  @override
  String get defaultBioReader => 'Hallo, ek is \'n nuwe leser!';

  @override
  String get defaultBioWriter => 'Hallo, ek is \'n nuwe skrywer!';

  @override
  String get fillAllFields => 'Vul asseblief alle velde in.';

  @override
  String get ageRestrictionError =>
      'Jy moet ten minste 13 jaar oud wees om hierdie toepassing te gebruik.';

  @override
  String get unknownError => '\'n Fout het voorgekom, probeer asseblief weer.';

  @override
  String get login => 'Teken in';

  @override
  String get signup => 'Teken in';

  @override
  String get email => 'E-pos';

  @override
  String get invalidEmail => 'Jy het \'n ongeldige e-posadres ingevoer.';

  @override
  String get username => 'Gebruikersnaam';

  @override
  String get usernameHint => 'Bv: boekwurm';

  @override
  String get usernameLengthError => 'Ten minste 4 karakters.';

  @override
  String get usernameSpaceError => 'Kan nie spasies bevat nie.';

  @override
  String get password => 'Wagwoord';

  @override
  String get passwordLengthError => 'Ten minste 6 karakters.';

  @override
  String get gender => 'Geslag';

  @override
  String get female => 'Vroulik';

  @override
  String get male => 'Manlik';

  @override
  String get preferNotToSay => 'Verkies om nie te sê nie';

  @override
  String get birthDate => 'Geboortedatum';

  @override
  String get select => 'Kies';

  @override
  String get or => 'of';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Het jy nie \'n rekening nie? Teken in';

  @override
  String get haveAccountLogin => 'Het jy reeds \'n rekening? Teken in';

  @override
  String get oneLastStep => 'Nog \'n laaste stap! 🎉';

  @override
  String get completeInfoToContinue =>
      'Voltooi jou inligting om voort te gaan.';

  @override
  String get chooseUsername => 'Kies Gebruikersnaam';

  @override
  String get completeRegistration => 'Voltooi Registrasie';

  @override
  String get loginNeededTitle => 'Aanmelding vereis';

  @override
  String get loginNeededSubtitle =>
      'Jy moet aanmeld om hierdie aksie uit te voer.';

  @override
  String get signInWithGoogle => 'Meld aan met Google';

  @override
  String get signInWithApple => 'Meld aan met Apple';

  @override
  String get otherLoginOptions => 'Ander aanmeldopsies';

  @override
  String get writerPortal => 'SKRYWER PORTAAL';

  @override
  String get continuingStories => 'DEURLOOP';

  @override
  String get completedStories => 'VOLTOOI';

  @override
  String get saving => 'STAAR tans...';

  @override
  String get storyPublished => 'STORIE GEPUBLISEER!';

  @override
  String get draftCreated => 'KONSEP GESKEEP!';

  @override
  String get writeNewStory => 'SKRYF NUWE STORIE';

  @override
  String get noCompletedStories => 'Jy het nog geen voltooide stories nie.';

  @override
  String get noStoriesYet => 'Jy het nog geen stories nie.';

  @override
  String get untitled => 'NA TITEL';

  @override
  String get draft => 'KONSEP';

  @override
  String get createNewStory => 'SKEP NUWE STORIE';

  @override
  String get create => 'SKEP';

  @override
  String get selectCover => 'KIES VOORBLAD';

  @override
  String get storyTitleLabel => 'STORIE TITEL';

  @override
  String get categoriesLabel => 'KATEGORIEë (KIES SLEGS 1)';

  @override
  String get selectCategory => 'KIES KATEGORIE';

  @override
  String get selectCategorySingle => 'KIES KATEGORIE (SLEGS 1)';

  @override
  String get heroes => 'HELDE';

  @override
  String get addCharacterName => 'VOEG KARAKTER NAAM BY';

  @override
  String get targetAudience => 'TEikengehoor';

  @override
  String get adultLabel => 'VOLWASSENES (18+)';

  @override
  String get descriptionIntro => 'BESKRYWING / INTRO';

  @override
  String get writeIntroWithAI => 'Skryf inleiding met KI';

  @override
  String get summaryHint =>
      'Skryf \'n inleiding of opsomming wat lesers aangryp...';

  @override
  String get addTagHint => 'Voeg merker by (druk Enter)';

  @override
  String get copyrights => 'KOPIEREGTE';

  @override
  String get copyrightType => 'KOPIEREGTIPE';

  @override
  String get allRightsReserved => 'Alle regte voorbehou';

  @override
  String get allRightsReservedDesc =>
      'Die skrywer besit alle regte op hierdie werk. Geen deel daarvan mag sonder toestemming gereproduseer word nie.';

  @override
  String get publicDomain => 'Openbare domein';

  @override
  String get publicDomainDesc =>
      'Hierdie werk is vry van kopieregbeperkings. Enigeen kan dit gebruik, wysig en versprei.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (Erkenning)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Ander kan hierdie werk deel en aanpas solank hulle gepaste krediet aan die skrywer gee.';

  @override
  String get creativeCommonsNonCommercial =>
      'Creative Commons (nie-kommersieel)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Ander kan hierdie werk slegs vir nie-kommersiële doeleindes deel en aanpas, met krediet.';

  @override
  String get copyrightAccept =>
      'Ek het die kopieregreëls gelees en ek stem in dat my storie oorspronklik is.';

  @override
  String get aiRequirementWarning =>
      'Voer asseblief titel, kategorie en ten minste een karakter vir KI in.';

  @override
  String get aiGenerating => 'KI skryf die storie intro... 🤖';

  @override
  String get introCreated => 'Inleiding geskep! ✨';

  @override
  String get aiNoResponse => 'KI kon nie reageer nie.';

  @override
  String get draftManagement => 'KONSEP BESTUUR';

  @override
  String get published => 'GEPUBLISEER';

  @override
  String get completed => 'VOLTOOI';

  @override
  String get storyCompletedMsg =>
      'Storie sal as VOLTOOI gemerk word.\nDit wys die storie is klaar en geen nuwe hoofstukke sal kom nie.\n\nDie storie sal na \'Voltooid\'-oortjie beweeg.';

  @override
  String get storyContinuingMsg =>
      'Verhaal sal gemerk word as DEUROP en na \'Deurlopend\'-oortjie geskuif word.';

  @override
  String get completeStoryQuestion => 'Voltooi storie?';

  @override
  String get continueStoryQuestion => 'Gaan storie voort?';

  @override
  String get storyCompletedSuccess => 'Storie voltooi! 🎉';

  @override
  String get storyReactivated => 'Storie is heraktiveer.';

  @override
  String get editStoryDetails => 'Wysig storiebesonderhede';

  @override
  String get isStoryPaidQuestion => 'Sal hierdie storie betaal word?';

  @override
  String get publishing => 'Publiseer tans …';

  @override
  String get storyPublishedSuccess => 'Verhaal gepubliseer!';

  @override
  String get chapterUpdated => 'Hoofstuk opgedateer!';

  @override
  String get chapterAdded => 'Hoofstuk bygevoeg';

  @override
  String get wordCountBonus => '🌟 1000+ woorde! Punte verdien.';

  @override
  String get chapterDeleted => 'Hoofstuk geskrap.';

  @override
  String get deleteStoryQuestion => 'VEE STORIE uit?';

  @override
  String get deleteStoryWarning =>
      'Hierdie handeling kan nie ontdoen word nie.\n\n- Storie sal uit die databasis verwyder word.\n- Alle hoofstukke sal uitgevee word.\n- Dit sal uit lesers se biblioteke verwyder word.\n\nIs jy seker?';

  @override
  String get yesDelete => 'Ja, verwyder';

  @override
  String get generalStats => 'ALGEMENE STATISTIEKE';

  @override
  String get totalWords => 'TOTALE WOORDE';

  @override
  String get totalComments => 'TOTAAL KOMMENTAAR';

  @override
  String get totalLikes => 'TOTAAL LIKES';

  @override
  String get readDuration => 'LEES DUUR';

  @override
  String get chapterInteractionAnalysis => 'HOOFSTUK INTERAKSIE-ANALISE';

  @override
  String get mostRatedChapter => 'MEES GEGRADE HOOFSTUK';

  @override
  String get mostCommentedChapter => 'MEESTE KOMMENTAAR HOOFSTUK';

  @override
  String get scopeAnalysis => 'OMVANG ONTLEDING';

  @override
  String get longestChapter => 'LANGSTE HOOFSTUK';

  @override
  String get shortestChapter => 'KORTSTE HOOFSTUK';

  @override
  String get noData => 'Geen data';

  @override
  String get noChaptersAdded => 'NOG GEEN HOOFSTUKKE BYGEKEUR NIE.';

  @override
  String get scheduled => 'GESKEDULEERD';

  @override
  String get publishToAddChapters =>
      'PUBLISEER VERHAAL EERSTE OM HOOFSTUKKE TE VOEG.';

  @override
  String get writeNewChapter => 'SKRYF NUWE HOOFSTUK';

  @override
  String get untitledChapter => 'Titellose hoofstuk';

  @override
  String get editorLoadError => 'Redigeerderlaaifout';

  @override
  String get chapterUpper => 'HOOFSTUK';

  @override
  String get aiWriterAssistant => '✨ AI-skrywerassistent';

  @override
  String get continueStory => 'Gaan voort storie';

  @override
  String get aiContinueDesc => 'Ontleed vorige hoofstukke en gaan voort.';

  @override
  String get createDraftScene => 'Skep konsep / toneel';

  @override
  String get aiDraftDesc => 'Gee onderwerp en karakters, genereer toneel.';

  @override
  String get fixGrammar => 'Maak grammatika en vloei reg';

  @override
  String get aiFixDesc => 'Wysig die huidige teks.';

  @override
  String get sceneCreator => 'Toneelskepper';

  @override
  String get sceneTopic => 'Toneel Onderwerp / Gebeurtenis';

  @override
  String get sceneTopicHint => 'Voorbeeld: Ahmed vind \'n ou kis ...';

  @override
  String get sceneCharacters => 'Karakters in toneel';

  @override
  String get sceneCharactersHint => 'Voorbeeld: Ahmed, Ayse...';

  @override
  String get aiReadingHistory => 'Lees vorige hoofstukke en gaan voort... 📖';

  @override
  String get storyContinued => 'Storie gaan voort! ✨';

  @override
  String get turkish => 'Turks';

  @override
  String get english => 'Engels';

  @override
  String get russian => 'Russies';

  @override
  String get german => 'Duits';

  @override
  String get french => 'Frans';

  @override
  String get spanish => 'Spaans';

  @override
  String get italian => 'Italiaans';

  @override
  String get aiThinking => 'KI dink... 🤖';

  @override
  String get added => 'Bygevoeg';

  @override
  String get aiResults => 'KI resultate';

  @override
  String get publishingOptions => 'Publisering opsies';

  @override
  String get publishNow => 'Publiseer nou';

  @override
  String get publishNowDesc => 'Hoofstuk word onmiddellik sigbaar.';

  @override
  String get schedulePublish => 'Skedule Publiseer';

  @override
  String get schedulePublishDesc => 'Rollees om datum en tyd te kies.';

  @override
  String get selectDate => 'Kies Datum';

  @override
  String get deleteChapter => 'Verwyder hoofstuk';

  @override
  String get deleteChapterConfirm =>
      'Is jy seker jy wil hierdie hoofstuk uitvee?';

  @override
  String get draftSaved => 'Konsep is gestoor.';

  @override
  String get editChapter => 'Wysig hoofstuk';

  @override
  String get newChapter => 'Nuwe Hoofstuk';

  @override
  String get chapterTitleLabel => 'Hoofstuk Titel';

  @override
  String wordCount(int count) {
    return '$count Woorde';
  }

  @override
  String get attention => 'AANDAG!';

  @override
  String get seederWarning =>
      'Dit sal 50 gebruikers en honderde stories by die databasis voeg. Gaan voort?';

  @override
  String get seederSuccess => 'Toetsdata suksesvol geskep!';

  @override
  String get fixingData => 'Stel tans data reg... Wag asseblief.';

  @override
  String get dataFixed => 'Data suksesvol reggestel! Jy kan nou soek.';

  @override
  String get logoUpdated => 'LOGO OPGEDATEER!';

  @override
  String get logoReset => 'TERUGSTEL NA VERSTAND LOGO.';

  @override
  String get paymentSuccess => 'BETALING SUKSESVOL.';

  @override
  String get requestRejected => 'VERSOEK AFGEWERP';

  @override
  String get userVerified => 'GEBRUIKER GEVERIFIEER! BLOU BOsluis GEGEE.';

  @override
  String get featuredLimitError => 'JY KAN SLEGS 5 BOEKE BYVOEG OM TE WAS.';

  @override
  String get addedToFeatured => 'BOEK BYGEVOEG BY UITSTEK!';

  @override
  String get removedFromFeatured => 'BOEK IS VERWYDER VAN UITSTAAL!';

  @override
  String get addNewPackage => 'VOEG NUWE PAKKET BY';

  @override
  String get editPackage => 'EDIT PAKKET';

  @override
  String get coinAmountHint => 'MUNTBEDRAG (EX: 100)';

  @override
  String get priceHint => 'PRYS (TL) (EX: 39,99)';

  @override
  String get deleteConfirmation => 'Vee bevestiging uit';

  @override
  String get packageDeleteWarning =>
      'HIERDIE PAKKET SAL UIT DIE WINKEL VERWYDER WORD.';

  @override
  String get adminPanel => 'ADMIN PANEL';

  @override
  String get dashboard => 'DASHBOARD';

  @override
  String get sales => 'VERKOPE';

  @override
  String get payments => 'BETALINGS';

  @override
  String get approvals => 'GOEDKEURINGS';

  @override
  String get store => 'WINKEL';

  @override
  String get showcase => 'UITGEVAL';

  @override
  String get settings => 'INSTELLINGS';

  @override
  String get generalStatus => 'ALGEMENE STATUS';

  @override
  String get totalRevenue => 'TOTALE INKOMSTE';

  @override
  String get totalExpense => 'TOTALE UITGAWE';

  @override
  String get netProfit => 'NETTO WINS';

  @override
  String get totalSales => 'TOTALE VERKOPE';

  @override
  String get paidRequests => 'BETAALDE VERSOEKE';

  @override
  String get databaseTools => 'DATABASIS GEREEDSKAP';

  @override
  String get createTestData => 'SKEP TOETSDATA (50 GEBRUIKERS)';

  @override
  String get fixData => 'REGSTEL BESTAANDE DATA (Voeg sleutelwoorde by)';

  @override
  String get searchNameOrEmail => 'SOEK NAAM OF E-POS';

  @override
  String get noRecordFound => 'GEEN REKORD GEVIND NIE.';

  @override
  String get noRequests => 'GEEN APPELLE NIE.';

  @override
  String get noPendingRequests => 'GEEN HANGTENDE APPELLE NIE.';

  @override
  String get noEmail => 'GEEN E-POS NIE';

  @override
  String get noPackagesAdd => 'GEEN PAKKETTE NIE. VOEG TOE (+)';

  @override
  String get codexCoin => 'CODEX MUNT';

  @override
  String get searchBookTitle => 'SOEK BOEK TITEL...';

  @override
  String get bookNotFound => 'BOEK NIE GEVIND NIE.';

  @override
  String showcaseNumber(int number) {
    return 'Uitstalnommer: $number';
  }

  @override
  String get addToShowcase => 'VOEG BY UITGEVAL';

  @override
  String get full5of5 => 'VOL (5/5)';

  @override
  String get appearanceLogo => 'VOORKOMS EN LOGO';

  @override
  String get currentLogo => 'HUIDIGE LOGO';

  @override
  String get uploadLogo => 'LAAI LOGO OP';

  @override
  String get resetToDefault => 'TERUGSTEL NA VERSTAND';

  @override
  String logoSize(int size) {
    return 'LOGO GROOTTE: ${size}px';
  }

  @override
  String get themeColors => 'TEMA KLEURE';

  @override
  String get primaryColor => 'Primêre kleur';

  @override
  String get backgroundColor => 'AGTERGROND KLEUR';

  @override
  String get pickColor => 'Kies Kleur';

  @override
  String get editorsChoice => 'REDAKTEUR SE KEUSE';

  @override
  String get readNow => 'LEES NOU';

  @override
  String get storiesOfTheDay => 'STORIES VAN DIE DAG 📅';

  @override
  String get completedStoriesSection => 'VOLTOOIDE STORIES ✅';

  @override
  String get codexPicks => 'KODEKS KEUSE ✨';

  @override
  String get immersiveStories => 'IMMERSIVE STORIES 😲';

  @override
  String get codexOriginals => 'CODEX OORSPRONKLIKE';

  @override
  String get popularTrend => 'GEWILDE EN TRENDING';

  @override
  String get browseCategories => 'Blaai deur KATEGORIEë';

  @override
  String get homeTab => 'Tuis';

  @override
  String get exploreTab => 'VERKEN';

  @override
  String get writeTab => 'Skryf';

  @override
  String get libraryTab => 'BIBLIOTEEK';

  @override
  String get profileTab => 'PROFIEL';

  @override
  String get codexAiEnabled => 'CODEX AI GEAKTIVEER';

  @override
  String get aiRequirementTitle => '💡 Stelselvereistes';

  @override
  String get aiRequirementBody =>
      'Codex AI is \'n hoëprestasie-intelligensie wat intydse interaksie met storiekarakters moontlik maak. Vir die beste ervaring beveel ons die volgende spesifikasies aan:';

  @override
  String get aiWarningRisk =>
      '⚠️ Waarskuwing: Toestelle onder vereistes kan vertraging of onverwagte ineenstortings ervaar.';

  @override
  String get aiMinRam => '• Minimum 4GB RAM (6GB+ aanbeveel)';

  @override
  String get aiGpuRequired => '• GPU met OpenCL-ondersteuning';

  @override
  String get startAiChat => 'Begin AI Chat';

  @override
  String get writersOfWeek => 'SKRYWERS VAN DIE WEEK';

  @override
  String get mostActive => 'MEES AKTIEF';

  @override
  String get continueReading => 'VERDER LEES';

  @override
  String get whereYouLeftOff => 'Waar jy opgehou het';

  @override
  String get noStories => 'Nog geen stories nie.';

  @override
  String get writersFlow => 'Skrywersvloei';

  @override
  String get storyDownloading => 'Storie laai tans af...';

  @override
  String get downloadComplete => 'Aflaai voltooi!';

  @override
  String get deleteConfirmationTitle => 'Vee uit?';

  @override
  String get deleteConfirmationBody =>
      'Hierdie storie sal van jou toestel uitgevee word.';

  @override
  String get downloadsDeleted => 'Aflaaie uitgevee.';

  @override
  String get addedToLibrary => 'By biblioteek gevoeg!';

  @override
  String get removedFromLibrary => 'Uit biblioteek verwyder.';

  @override
  String get offlineWarning => 'Geen internet en storie nie afgelaai nie.';

  @override
  String get offlineSelectChapter =>
      'Vanlynmodus: Kies asseblief \'n hoofstuk.';

  @override
  String get noChapters => 'Nog geen hoofstukke nie.';

  @override
  String get chapter => 'Hoofstuk';

  @override
  String get chapters => 'Hoofstukke';

  @override
  String get chapterNotDownloaded => 'Hierdie hoofstuk is nie afgelaai nie!';

  @override
  String get lockedChapter => 'Geslote hoofstuk';

  @override
  String get lockedContentWarning =>
      'Dit is \'n Codex Original-inhoud. Jy moet ontsluit om te lees.';

  @override
  String get unlock => 'Ontsluit';

  @override
  String get unlockCost => 'Koste: 5 munte';

  @override
  String get chapterUnlockedEnjoy => 'Hoofstuk ontsluit! Geniet.';

  @override
  String get insufficientCoins => 'Onvoldoende munte';

  @override
  String get insufficientCoinsBody =>
      'Jy het nie genoeg balans nie. Winkel toe gaan?';

  @override
  String get goToStore => 'Gaan na Winkel';

  @override
  String get tipSent => 'Wenk gestuur!';

  @override
  String get supportAuthor => 'Ondersteuningsskrywer';

  @override
  String get supportAuthorBody =>
      'As jy van hierdie storie gehou het, kan jy munte stuur om die skrywer te ondersteun.';

  @override
  String get likes => 'Hou van';

  @override
  String get comments => 'Kommentaar';

  @override
  String get views => 'sienings';

  @override
  String get readingTime => 'min gelees';

  @override
  String get offlineMode => 'Vanlyn modus';

  @override
  String get storyDownloadedOfflineMsg =>
      'Hierdie storie is afgelaai. Jy kan begin lees.';

  @override
  String get deleteOfflineData => 'Vee storie uit (vanlyn data)';

  @override
  String get noInternetOrStoryNotFound =>
      'Geen internet of storie nie gevind nie.';

  @override
  String get author => 'Skrywer';

  @override
  String get noSummary => 'Geen opsomming nie.';

  @override
  String get summary => 'Opsomming';

  @override
  String get characters => 'Helde';

  @override
  String get adultWarning => 'VOLWASSENES (18+)';

  @override
  String get general => 'Algemeen';

  @override
  String get copyrightUnknown => 'Kopiereg onbekend';

  @override
  String get startReading => 'Begin Lees';

  @override
  String get youMayAlsoLike => 'Jy mag ook van hou';

  @override
  String get cost5Coins => 'Koste: 5 munte';

  @override
  String get chapterUnlockedMsg => 'Hoofstuk ontsluit! Geniet.';

  @override
  String get tipSentMsg => 'Wenk gestuur!';

  @override
  String get downloadCompleteMsg => 'Aflaai voltooi!';

  @override
  String get insufficientBalance => 'ONVOLDOENDE BALANS';

  @override
  String get tipSentSuccess => 'WENK GESTUUR! 🎉';

  @override
  String get chapterLockedTitle => 'Hoofstuk gesluit';

  @override
  String get chapterLockedDesc =>
      'Jy moet hierdie Codex Original-hoofstuk ontsluit om te lees.';

  @override
  String get unlockWith5Coins => 'Ontsluit met 5 munte';

  @override
  String get addInlineComment => 'Voeg inlyn kommentaar by';

  @override
  String get commentedText => 'Kommentaar teks:';

  @override
  String get yourComment => 'Jou opmerking:';

  @override
  String get writeYourOpinion => 'Skryf jou mening...';

  @override
  String get saveComment => 'Stoor opmerking';

  @override
  String get inlineCommentSaved => 'Inlyn opmerking gestoor!';

  @override
  String get chapterComments => 'Hoofstuk Kommentaar';

  @override
  String get inlineComments => 'Inlyn opmerkings';

  @override
  String get beFirstToComment => 'Wees die eerste om kommentaar te lewer!';

  @override
  String get noInlineComments =>
      'Nog geen inlyn-opmerkings nie. Kies teks om een ​​by te voeg!';

  @override
  String get writeChapterComment => 'Skryf jou kommentaar...';

  @override
  String get commentSent => 'Kommentaar gestuur!';

  @override
  String get appearanceSettings => 'Voorkomsinstellings';

  @override
  String get theme => 'Tema';

  @override
  String get dayTheme => 'Dag';

  @override
  String get sepiaTheme => 'Sepia';

  @override
  String get nightTheme => 'Nag';

  @override
  String get fontSize => 'Lettergrootte';

  @override
  String get fontType => 'Lettertipe tipe';

  @override
  String get defaultFont => 'Verstek';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Monoruimte';

  @override
  String get supportWriterTitle => 'ONDERSTEUN SKRYWER 🎁';

  @override
  String get supportWriterDesc => 'Stuur munte om die skrywer te bedank.';

  @override
  String get editProfile => 'WYSIG PROFIEL';

  @override
  String get setProfilePic => 'Stel profielfoto';

  @override
  String get setCoverPic => 'Stel voorbladprent';

  @override
  String get usernameError =>
      'Gebruikersnaam moet ten minste 4 karakters en geen spasies wees nie.';

  @override
  String get basicInfo => 'BASIESE INLIGTING';

  @override
  String get displayName => 'SKYS NAAM';

  @override
  String get usernameLabel => 'GEBRUIKERSNAAM';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'BESONDERHEDE';

  @override
  String get location => 'LIGGING';

  @override
  String get birthDateLabel => 'GEBOORTE DATUM (DD-MM-JJJJ)';

  @override
  String get writingStyle => 'Skryfstyl';

  @override
  String get website => 'WEBWERF';

  @override
  String get favGenre => 'Gunsteling Genre';

  @override
  String get updateFullStory => 'Dateer volledige storie op';

  @override
  String get updated => 'Opgedateer!';

  @override
  String get writerWallet => 'Skrywersbeursie 💰';

  @override
  String get pleaseLogin => 'Meld asseblief aan.';

  @override
  String get walletNotFound => 'Wallet-data nie gevind nie.';

  @override
  String get activateWallet => 'Aktiveer Wallet';

  @override
  String get totalEarnings => 'Totale verdienste';

  @override
  String get earned => 'Verdien';

  @override
  String get commission => 'Kommissie';

  @override
  String get net => 'net';

  @override
  String get withdrawMoney => 'Onttrek Geld';

  @override
  String get lastTransactions => 'Laaste transaksies';

  @override
  String get noTransactions => 'Nog geen transaksies nie.';

  @override
  String get boughtChapter => '\'n hoofstuk gekoop';

  @override
  String get withdrawalRequest => 'Onttrekkingsversoek';

  @override
  String withdrawableAmount(double amount) {
    return 'Onttrekbaar: $amount ₺';
  }

  @override
  String get fullName => 'Volle Naam';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Bedrag (TL)';

  @override
  String get submitRequest => 'Dien Versoek in';

  @override
  String get requestReceived => 'Onttrekkingsversoek ontvang!';

  @override
  String get newFollower => 'Nuwe volger 🎉';

  @override
  String get startedFollowingYou => 'het jou begin volg!';

  @override
  String get unfollow => 'ONVOLG';

  @override
  String get follow => 'Volg';

  @override
  String get weeklyRank => 'WEEKLIKSE RANK';

  @override
  String youAreRanked(int rank) {
    return 'JY IS GErangskik #$rank';
  }

  @override
  String get readingStats => 'LEES STATISTIK';

  @override
  String get words => 'WOORDE';

  @override
  String get books => 'BOEKE';

  @override
  String get points => 'PUNTE';

  @override
  String get streak => 'STREEP';

  @override
  String get badgeCollection => 'KENMERKVERSAMELING';

  @override
  String get favGenres => 'GUNSTELING GENRES';

  @override
  String get viewTable => 'KYK TABEL';

  @override
  String get stories => 'STORIES';

  @override
  String get boards => 'RAKE';

  @override
  String get achievements => 'PRESTASIES';

  @override
  String get about => 'OOR';

  @override
  String get addNewPhoto => 'VOEG NUWE FOTO BY';

  @override
  String get uploading => 'Laai tans op...';

  @override
  String get boardEmpty => 'BORD LEEG';

  @override
  String get sharePhoto => 'DEEL FOTO';

  @override
  String get writeDescription => 'Skryf beskrywing...';

  @override
  String get fastUploadStarted => 'Vinnige oplaai het begin...';

  @override
  String get success => 'SUKSES!';

  @override
  String get deletePhotoWarning =>
      'Hierdie foto sal permanent van jou bord uitgevee word.';

  @override
  String get photoDeleted => 'Foto is uitgevee.';

  @override
  String get wordHunter => 'WOORDEJAGTER';

  @override
  String get chapterBeast => 'HOOFSTUK DIER';

  @override
  String get masterWriter => 'MEESTER SKRYWER';

  @override
  String get wordWizard => 'WOORDWIZARD';

  @override
  String get commentator => 'KOMMENTAAR';

  @override
  String get critic => 'KRITIEK';

  @override
  String get phenomenon => 'FENOMENEN';

  @override
  String get explorer => 'VERKENNER';

  @override
  String get streakCatcher => 'STREEKVANGER';

  @override
  String get librarian => 'BIBLIOTEKER';

  @override
  String noStoriesInCat(String category) {
    return 'Geen stories in \'$category\' nie.';
  }

  @override
  String get messages => 'Boodskappe';

  @override
  String get noMessagesYet => 'Nog geen boodskappe nie.';

  @override
  String get searchUser => 'Soek gebruiker...';

  @override
  String get userNotFound => 'Gebruiker nie gevind nie';

  @override
  String get noChatHistory => 'Geen geskiedenis nie. Sê hallo! 👋';

  @override
  String get photoMessage => '📷 Foto';

  @override
  String get writeMessage => 'Skryf boodskap...';

  @override
  String get rooms => 'Kamers';

  @override
  String get pinnedMessages => 'Gespelde boodskappe';

  @override
  String slowModeHint(int count) {
    return 'Stadige modus aktief (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Boodskap in $roomName...';
  }

  @override
  String get searchMessagesHint => 'Soek in boodskappe...';

  @override
  String get channelType => 'Kanaal Tipe';

  @override
  String get generalChannel => 'Algemeen (Almal kan plaas)';

  @override
  String get announcementChannel => 'Aankondigingskanaal';

  @override
  String get onlyAdminsCanPost => 'Slegs admins kan plaas.';

  @override
  String get channelName => 'Kanaalnaam';

  @override
  String get readingBuddy => 'Lees Buddy';

  @override
  String get matchModeClosed => 'Wedstrydmodus gesluit';

  @override
  String get matchModeDesc =>
      'Aktiveer passtelsel om mense te ontmoet wat dieselfde boeke as jy lees.\n\nJou foto\'s en belangstellings sal as jou kaart optree.';

  @override
  String get startMatching => 'Begin ooreenstem';

  @override
  String get whoAreYouLookingFor => 'Wie soek jy?';

  @override
  String get everyone => 'Almal';

  @override
  String get matchFound => '🔥 WEDSTRYD GEVIND!';

  @override
  String matchedWith(String name) {
    return 'Jy het met $name gepas!';
  }

  @override
  String get startChattingDesc => 'Jy kan begin klets in die Boodskappe-skerm.';

  @override
  String get keepSwiping => 'Hou aan swiep';

  @override
  String get writeMessageBtn => 'Skryf Boodskap';

  @override
  String get noOneLeft => 'Geen wedstryde oor vir nou nie.';

  @override
  String noOneInCat(String category) {
    return 'Niemand gevind in $category nie.';
  }

  @override
  String get resetHistoryRetry => 'Stel geskiedenis terug en probeer weer';

  @override
  String get sameBookReason => 'Lees dieselfde boek 📖';

  @override
  String get commonInterestsReason => 'Algemene belangstellings 🎭';

  @override
  String get discoverNewReason => 'Ontdek Iemand Nuut 👋';

  @override
  String get myLibrary => 'MY BIBLIOTEEK';

  @override
  String get downloads => 'AFLAAI';

  @override
  String get libraryEmpty => 'Biblioteek is leeg.\nVoeg stories by Verken!';

  @override
  String get downloadsEmpty =>
      'Geen aflaaie nie.\nJy kan van storiebesonderhede aflaai.';

  @override
  String get deletingAllNotifications => 'Vee tans alle kennisgewings uit...';

  @override
  String get noNotificationsToDelete => 'Geen kennisgewings om uit te vee nie.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count kennisgewings uitgevee.';
  }

  @override
  String deleteError(String error) {
    return 'Fout met uitvee: $error';
  }

  @override
  String get notifications => 'Kennisgewings';

  @override
  String get deleteAllConfirm => 'Vee alles uit';

  @override
  String get deleteAllWarning =>
      'Alle kennisgewings sal uitgevee word. Is jy seker?';

  @override
  String get profileInfoMissing =>
      'Profielinligting ontbreek. Kennisgewingregistrasiefout.';

  @override
  String get noNotifications => 'Nog geen kennisgewings nie.';

  @override
  String get newChapterPrefix => 'Nuwe hoofstuk:';

  @override
  String get newInlineCommentTitle => 'Nuwe inlyn-kommentaar 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name het kommentaar gelewer op jou keuse.';
  }

  @override
  String get deleteAccountWarning =>
      'As jy binne 30 dae aanmeld, kan jy jou rekening herstel.\nNa 30 dae sal alle data PERMANENT GESKEE word.';

  @override
  String get continueBtn => 'VERDER';

  @override
  String get securityCheck => 'SEKURITEITSCONTROLE';

  @override
  String get enterPasswordConfirm =>
      'Voer asseblief wagwoord in om te bevestig.';

  @override
  String get verificationRequest => 'VERIFIKASIE VERSOEK';

  @override
  String get verificationRequestDesc =>
      'Bevestig jy jou rekening is oorspronklik en noemenswaardig?\n\n\'n Versoek sal in Admin Panel geskep word.';

  @override
  String get submitApplication => 'DIEN AANSOEK IN';

  @override
  String get applicationSent => 'Aansoek suksesvol gestuur!';

  @override
  String get verifiedAccount => 'GEVERIFIEERDE REKENING';

  @override
  String get applicationUnderReview => 'AANSOEK ONDER HERSIENING';

  @override
  String get requestVerification => 'VERSOEK VERIFIKASIE';

  @override
  String get account => 'REKENING';

  @override
  String get logout => 'TEKEN UIT';

  @override
  String get codexStore => 'Codex Winkel 💎';

  @override
  String get webPaymentNotSupported => 'Webbetaling word nie ondersteun nie';

  @override
  String get useMobileForCoins =>
      'Gebruik asseblief ons mobiele toepassing om munte te koop of advertensies te kyk.';

  @override
  String get paymentFailed => 'Betaling het misluk.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Sukses! $amount Munte gelaai.';
  }

  @override
  String get freeCoin => 'Gratis muntstuk';

  @override
  String get watchAdEarnCoin => 'Kyk na advertensie, verdien 1 muntstuk!';

  @override
  String get watch => 'KYK';

  @override
  String get googlePlayPackages => 'Google Play-pakkette';

  @override
  String get appStorePackages => 'App Store-pakkette';

  @override
  String get productNotFound => 'Produk nie gevind nie.';

  @override
  String get storeConnectionFailed => 'Kon nie winkelverbinding hê nie.';

  @override
  String get leaderboard => 'Ranglys 🏆';

  @override
  String get metricWord => 'Woord';

  @override
  String get metricRating => 'Gradering';

  @override
  String get metricFollower => 'Volger';

  @override
  String shareImageText(String url) {
    return 'Kyk hierna op Codex-toepassing: $url';
  }

  @override
  String get ended => 'GEËINDIG';

  @override
  String get continueReadingBtn => 'Lees verder';

  @override
  String get newMatchGreeting => 'Dit is \'n Wedstryd! Sê hallo 👋';

  @override
  String get ongoing => 'Deurlopend';

  @override
  String get newStory => 'Nuwe Storie';

  @override
  String get categorySelectLabel => 'Kategoriekeuse';

  @override
  String get youngAdult => 'Jong Volwasse';

  @override
  String get newAdult => 'Nuwe Volwasse';

  @override
  String get adult => 'Volwasse';

  @override
  String get createStoryTitle => 'Skep Storie';

  @override
  String get createButton => 'Skep';

  @override
  String get coverSelect => 'Kies Omslag';

  @override
  String get pickCategory => 'Kies kategorie';

  @override
  String get addCharacterLabel => 'Voeg karakter by';

  @override
  String get targetAudienceLabel => 'Teikengehoor';

  @override
  String get descriptionIntroLabel => 'Inleiding / Beskrywing';

  @override
  String get aiIntroButton => 'Skryf inleiding met KI';

  @override
  String get introHint => 'Stel jou storie kortliks bekend...';

  @override
  String get addTagLabel => 'Voeg Tag by';

  @override
  String get copyrightsLabel => 'Kopiereg';

  @override
  String get copyrightTypeLabel => 'Kopiereg Tipe';

  @override
  String get copyrightAcceptLabel => 'Ek aanvaar kopiereg en reëls.';

  @override
  String get searchHint => 'Soek boek, onderwerp of merker...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Soek in $categoryName...';
  }

  @override
  String get works => 'Werke';

  @override
  String get woman => 'Vrou';

  @override
  String get man => 'Man';

  @override
  String get startChatting => 'Begin gesels';

  @override
  String get matchScreenTitle => 'Pas skerm';

  @override
  String get filter => 'Filter';

  @override
  String get noMatchesLeft => 'Geen wedstryde oor nie';

  @override
  String noMatchesFilter(String gender) {
    return 'Geen passings in $gender nie';
  }

  @override
  String get resetHistory => 'Stel geskiedenis terug';

  @override
  String get notSpecified => 'Nie gespesifiseer nie';

  @override
  String get catAction => 'Aksie';

  @override
  String get catSciFi => 'Sci-Fi';

  @override
  String get catDystopia => 'Distopiese';

  @override
  String get catFantasy => 'Fantasie';

  @override
  String get catTeen => 'Tienerfiksie';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Riller';

  @override
  String get catMystery => 'Misterie';

  @override
  String get catHorror => 'Gruwel';

  @override
  String get catWerewolf => 'Weerwolf';

  @override
  String get catNonFiction => 'Nie-fiksie';

  @override
  String get catHumor => 'Humor';

  @override
  String get catParanormal => 'paranormaal';

  @override
  String get catRomance => 'Romanse';

  @override
  String get catSpiritual => 'Geestelik';

  @override
  String get catPoetry => 'Poësie';

  @override
  String get catHistorical => 'Historiese fiksie';

  @override
  String get catVampire => 'Vampier';

  @override
  String get catLiterary => 'Literêre fiksie';

  @override
  String get catFanfic => 'Fanfic';

  @override
  String get catDrama => 'Drama';

  @override
  String get catFuturistic => 'Futuristies';

  @override
  String get catClassics => 'Klassieke';

  @override
  String get catBiography => 'Biografie';

  @override
  String get catPhilosophy => 'Filosofie';

  @override
  String get catNovella => 'novelle';

  @override
  String get cantStopReading => 'Kan nie ophou lees nie';

  @override
  String get home => 'Tuis';

  @override
  String get explore => 'Verken';

  @override
  String get write => 'Skryf';

  @override
  String get library => 'Biblioteek';

  @override
  String get profile => 'Profiel';

  @override
  String get writersOfTheWeek => 'Skrywers van die Week';

  @override
  String get downloaded => 'Afgelaai';

  @override
  String get emptyLibrary =>
      'Biblioteek leeg. Voeg nuwe stories van Verken by.';

  @override
  String get emptyDownloads => 'Nog geen stories afgelaai nie.';

  @override
  String get sendTip => 'Stuur wenk';

  @override
  String get profileTitle => 'Profiel';

  @override
  String get followers => 'volgers';

  @override
  String get following => 'Volgende';

  @override
  String get readingLists => 'VERSAMELINGS';

  @override
  String get aboutMe => 'Oor My';

  @override
  String get joined => 'Aangesluit';

  @override
  String get logOut => 'TEKEN UIT';

  @override
  String get deleteAccount => 'Vee rekening uit';

  @override
  String get noWorksYet => 'Geen werke is nog gedeel nie.';

  @override
  String get noReadingLists => 'Geen leeslyste is nog geskep nie.';

  @override
  String get editProfileTitle => 'Wysig profiel';

  @override
  String get changeProfilePhoto => 'Verander profielfoto';

  @override
  String get changeCoverPhoto => 'Verander voorbladfoto';

  @override
  String get enterUsername => 'Voer gebruikersnaam in';

  @override
  String get bioHint => 'Beskryf jouself kortliks...';

  @override
  String get websiteHint => 'Webwerf of sosiale media skakel';

  @override
  String get locationHint => 'Stad, Land';

  @override
  String get saveChanges => 'Stoor veranderinge';

  @override
  String get profileUpdated => 'Profiel suksesvol opgedateer!';

  @override
  String get uploadingImage => 'Laai tans prent op...';

  @override
  String get imageUploadError => 'Kon nie prent oplaai nie.';

  @override
  String get enterValidUrl => 'Voer asseblief \'n geldige URL in.';

  @override
  String get createdBoards => 'Borde geskep';

  @override
  String get earnedBadges => 'Verdien Kentekens';

  @override
  String get totalPoints => 'Totale punte';

  @override
  String get userBio => 'Gebruiker Bio';

  @override
  String get noBadgesYet => 'Nog geen kentekens verdien nie.';

  @override
  String get supportButton => 'Ondersteuning';

  @override
  String get sendGift => 'Stuur geskenk';

  @override
  String get gift => 'Geskenk';

  @override
  String get supportConfirmTitle => 'Ondersteuning skrywer';

  @override
  String get supportConfirmMsg =>
      'Wil jy munte stuur om hierdie storie te ondersteun?';

  @override
  String get giftSentThanks => 'Dankie vir jou ondersteuning! 🎁';

  @override
  String get onlineStatus => 'Aanlyn';

  @override
  String get offlineStatus => 'Vanlyn';

  @override
  String get typingStatus => 'Tik tans …';

  @override
  String lastSeen(String time) {
    return 'Laas gesien: $time';
  }

  @override
  String get typeSomething => 'Tik iets...';

  @override
  String get deleteChatTitle => 'Vee Chat uit';

  @override
  String get deleteChatConfirm =>
      'Hierdie klets sal permanent uitgevee word. Is jy seker?';

  @override
  String get blockUserTitle => 'Blokkeer gebruiker';

  @override
  String get blockUserConfirm =>
      'Is jy seker jy wil hierdie gebruiker blokkeer?';

  @override
  String get muteNotifications => 'Demp kennisgewings';

  @override
  String get unmuteNotifications => 'Ontdemp kennisgewings';

  @override
  String get yesterday => 'Gister';

  @override
  String get audioMessage => 'Oudioboodskap';

  @override
  String get videoMessage => 'video';

  @override
  String get fileMessage => 'Lêer';

  @override
  String get markAllRead => 'Merk alles as gelees';

  @override
  String get clearAll => 'Vee alles uit';

  @override
  String get notificationSettings => 'Kennisgewinginstellings';

  @override
  String newFollowerNotif(String name) {
    return '$name het jou begin volg.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name hou van jou storie: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name het kommentaar gelewer op jou storie.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Nuwe Hoofstuk';
  }

  @override
  String get systemMessage => 'Stelselboodskap';

  @override
  String get earlier => 'Vroeër';

  @override
  String get newNotif => 'Nuut';

  @override
  String get monthlyRank => 'Maandelikse rangorde';

  @override
  String get allTimeRank => 'Alle tye';

  @override
  String get topWriters => 'Top Skrywers';

  @override
  String get topReaders => 'Top lesers';

  @override
  String get rankColumn => 'Rang';

  @override
  String get scoreColumn => 'Telling';

  @override
  String get userColumn => 'Gebruiker';

  @override
  String get retention => 'Retensie';

  @override
  String get audience => 'Gehoor';

  @override
  String get avgReadingTime => 'Gem. Leestyd';

  @override
  String get readerRetention => 'Leserbehoud';

  @override
  String get ageGroups => 'Ouderdomsgroepe';

  @override
  String get dailyReadsTitle => 'Daaglikse leesstukke (laaste 14 dae)';

  @override
  String get noDailyData => 'Nog geen daaglikse data nie.';

  @override
  String get dailyDataDesc =>
      'Jy sal datum-gebaseerde grafiek hier sien as lees begin.';

  @override
  String get noReadingData => 'Nog geen leesdata nie.';

  @override
  String get readingDataDesc =>
      'Grafiek sal verskyn terwyl lesers hoofstukke lees.';

  @override
  String get realReadingStats => 'Werklike leesstatistieke volgens hoofstuk';

  @override
  String get noAudienceData => 'Nie genoeg gehoordata nie.';

  @override
  String get audienceDataDesc => 'Data sal verskyn soos die gehoor groei.';

  @override
  String get writerSubscription => 'Skrywerintekening';

  @override
  String get subscribe => 'TEKEN IN';

  @override
  String get subscribed => 'Ingeteken';

  @override
  String subscriptionInfo(int amount) {
    return 'Inskrywing: $amount Munte / Maand';
  }

  @override
  String get subscribeConfirm => 'Wil jy inteken?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Ondersteun skrywer $name deur maandeliks in te teken.\n\nKoste: $name Munte';
  }

  @override
  String get insufficientCoinsSub => 'Onvoldoende balans. Winkel toe gaan?';

  @override
  String get subscriptionSuccess => 'Suksesvol ingeteken!';

  @override
  String get subscriptionRevenue => 'Om voordeel te trek uit inkomstevoordeel';

  @override
  String get shareQuote => 'Deel kwotasie';

  @override
  String get shareAsImage => 'Deel as prent';

  @override
  String get shareOnInstagram => 'Deel';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Aanhaling van $storyTitle...';
  }

  @override
  String get codexOriginal => 'CODEX OORSPRONKLIK';

  @override
  String get subscriptionApply => 'Intekenaar Skrywer Aansoek';

  @override
  String get subscriptionActive => 'Intekening aktief';

  @override
  String get subscriptionPending => 'Intekeningaansoek hangende';

  @override
  String get subscriptionDialogTitle => 'AANSOEK IN TEKENNING';

  @override
  String get subscriptionRequirementMsg =>
      'Om inkomste te verdien en oop intekeninge te verdien, moet jy aan:';

  @override
  String get subscriptionRequirement1 => 'Publiseer ten minste 1 boek';

  @override
  String get subscriptionRequirement2 => 'Totaal 10 000 lesings';

  @override
  String get verificationRequirement3 => '1 000 volgers';

  @override
  String get verificationRequirementMsg =>
      'Vir Verified Badge (Blue Tick), moet jy voldoen aan:';

  @override
  String get verificationApply => 'Rekeningverifikasie-aansoek';

  @override
  String get verificationPending => 'Verifikasie-aansoek hangende';

  @override
  String get verificationActive => 'Geverifieerde rekening';

  @override
  String get sendApplication => 'DIEN AANSOEK IN';

  @override
  String get cleanupFeatured => 'SKOONMAAK ONGELDIGE INSKRYWINGS';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Skoongemaak $count ongeldige inskrywings.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Teken in op $name!';
  }

  @override
  String get subscribeBenefit =>
      'Kry toegang tot eksklusiewe inhoud en ondersteun jou skrywer.';

  @override
  String get startSubscription => 'BEGIN INTEKENNING';

  @override
  String get searchPlaceholder => 'Soek boek of skrywer...';

  @override
  String get noResultsFound => 'Geen resultate gevind nie';

  @override
  String get offlineSyncError => 'Vanlyn datasinkronisering het misluk.';

  @override
  String get minWithdrawLimit => 'Minimum onttrekking limiet';

  @override
  String get minWithdrawLimitShort => 'Min. Onttrek';

  @override
  String get insufficientLimit => 'Onvoldoende limiet';

  @override
  String get giftAndSales => 'Geskenke & Hoofstukverkope';

  @override
  String get subscriptionEarnings => 'Subskripsie Verdienste';

  @override
  String get grossEarnings => 'Bruto Verdienste:';

  @override
  String get deductionRate => 'Aftrekkingskoers:';

  @override
  String get netEarnings => 'Netto verdienste:';

  @override
  String get subscriptionIncome => 'Subskripsie-inkomste';

  @override
  String get chapterSaleIncome => 'Hoofstuk Verkoopsinkomste';

  @override
  String get unknownReader => 'Onbekende leser';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / Wallet ID';

  @override
  String get sponsoredAd => 'Geborgde advertensie';

  @override
  String get adDescription => 'Verwyder advertensies deur Premium te kry!';

  @override
  String get lookNow => 'Gaan nou na';

  @override
  String crossedPathMsg(String roadName) {
    return 'Jy het paaie gekruis by $roadName';
  }

  @override
  String get reportUser => 'Rapporteer gebruiker';

  @override
  String get reportReasonDesc => 'Gee asseblief jou rede:';

  @override
  String get reason => 'Rede...';

  @override
  String get userUnblocked => 'Gebruiker gedeblokkeer.';

  @override
  String get youBlockedThisUser =>
      'Jy het hierdie gebruiker geblokkeer. Kan nie boodskap stuur nie.';

  @override
  String get editMessage => 'Wysig';

  @override
  String get deleteMessage => 'Vee Boodskap uit';

  @override
  String get replyMessage => 'Antwoord';

  @override
  String get messageDeleted => 'Hierdie boodskap is uitgevee';

  @override
  String get messageEdited => '(geredigeer)';

  @override
  String get you => 'Jy';

  @override
  String get privacyPolicyTitle => 'Privaatheidsbeleid';

  @override
  String get termsOfUseTitle => 'Gebruiksvoorwaardes';

  @override
  String get privacyPolicyContent =>
      'PRIVAATHEIDSBELEID EN DATABESKERMING\nLaas opgedateer: 27 Desember 2025\n\n1. INLEIDING\nCodex (\"Aansoek\", \"Ons\"), is daartoe verbind om die privaatheid van ons gebruikers (\"Gebruiker\", \"Jy\") te beskerm. Hierdie Privaatheidsbeleid verduidelik in detail hoe jou persoonlike data ingesamel, verwerk, gestoor en gedeel word wanneer jy ons mobiele toepassing gebruik.\n\n2. DATA VERSAMEL\nOm ons dienste te verskaf en te verbeter, samel ons die volgende tipes data in:\n\nA. Inligting wat jy verskaf:\n• Rekeninginligting: E-posadres, Gebruikersnaam, Wagwoord (geïnkripteer) en Profielfoto verskaf tydens registrasie.\n• Gebruikersinhoud (UGC): Stories geskryf, boeke, hoofstukinhoud, opmerkings, inlynopmerkings en leeslyste geskep.\n• Kommunikasie: Korrespondensie met ons ondersteuningspan.\n\nB. Outomaties versamelde inligting:\n• Toestelinligting: Toestelmodel, bedryfstelselweergawe, unieke toestelidentifiseerders (Toestel-ID), IP-adres.\n• Gebruiksdata: Leestydperk, bladsye wat bekyk is, klikke, interaksies en inprogram-navigasiegeskiedenis.\n• Liggingdata: Algemene liggingdata (land-/stadvlak) kan vir ontleding gebruik word (geen presiese GPS-opsporing nie).\n\n3. DOEL VAN DATAGEBRUIK\nOns gebruik die versamelde data vir die volgende doeleindes:\n• Diensvoorsiening: Om kernkenmerke te verskaf (lees/skryf stories).\n• Personalisering: Om boeke aan te beveel wat geskik is vir jou belangstellings en relevante advertensies te vertoon.\n• Sekuriteit: Om bedrog te voorkom, blokkeer strooiposinhoud en beveilig rekeningtoegang.\n• Ontleding: Om toepassingsprestasie te meet en foute reg te stel.\n• Regsverpligtinge: Om op regsversoeke te reageer.\n\n4. DERDEPARTY DIENSTE & DEEL\nJou data kan met die volgende betroubare derdeparty-diensverskaffers gedeel word vir toepassingswerking:\n\n• Google Firebase:\n  - Verifikasie: Vir veilige identiteitsverifikasie.\n  - Firestore & Berging: Om jou data en beelde in die wolk te stoor.\n  - Ontleding: Om gebruikstatistieke anoniem te ontleed.\n  - Crashlytics: Om toepassing-ongelukverslae te ondersoek.\n\n• Google AdMob:\n  - Gebruik toestelidentifiseerders (advertensie-ID) om gepersonaliseerde advertensies in die toepassing te bedien.\n\n5. DATA SEKURITEIT\nJou data word deur industriestandaard sekuriteitsprotokolle (SSL/TLS-enkripsie) beskerm en op veilige Firebase-bedieners gestoor. Geen oordrag oor die internet kan egter 100% veilig gewaarborg word nie.\n\n6. KINDERS SE PRIVAATHEID\nOns toepassing is nie bedoel vir kinders onder 13 nie. As ons ontdek dat ons bewustelik persoonlike data van \'n kind onder 13 ingesamel het, sal ons dit onmiddellik uitvee.\n\n7. DATA UITWYF (REKENING UITHYF)\nGebruikers kan te eniger tyd hul rekening en alle persoonlike data permanent uitvee deur die opsie \"Vee rekening uit\" in Instellings te gebruik. Die uitveeproses is onomkeerbaar, en alle inhoud (stories, opmerkings) word van die databasis verwyder of geanonimiseer.\n\n8. KONTAK ONS\nAs jy vrae het oor hierdie beleid, kontak ons asseblief:\nE-pos: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'GEBRUIKSVOORWAARDES (EULA)\nLaas opgedateer: 27 Desember 2025\n\n1. PARTYTJIES EN AANVAARDING\nHierdie Gebruiksvoorwaardes is \'n bindende kontrak tussen enigiemand wat die Codex-toepassing (\"Gebruiker\") en Codex (\"Maatskappy\") aflaai en gebruik. Deur die toepassing te gebruik, stem jy in tot hierdie bepalings.\n\n2. REKENING SEKURITEIT\n• Gebruikers is persoonlik verantwoordelik vir hul rekeningsekuriteit.\n• Wagwoorddeel is streng verbode.\n• Die skep van rekeninge namens ander of nabootsingsrekeninge word nie toegelaat nie.\n\n3. INHOUDSBELEID EN GEBRUIKERSGEDRAG (UGC)\nCodex laat gebruikers toe om inhoud te produseer. Die volgende aksies is STRENG VERBOD en sal lei tot permanente rekeningbeëindiging (verbod):\n\nA. Verbode inhoud:\n• Haatspraak: Diskriminasie en belediging gebaseer op ras, godsdiens, geslag, seksuele oriëntasie of etniese oorsprong.\n• Geweld en afknouery: Dreigemente, teistering, selfmoordaanmoediging, of tekste wat uiterste geweld bevat.\n• Pornografie: Eksplisiete seksuele materiaal en enige inhoud wat kindermishandeling behels.\n• Onwettige aktiwiteite: Dwelmhandel, wapenverkope of aanhitsing tot misdaad.\n\nB. Strooipos en manipulasie:\n• Herhalende opmerkings, vals leestellings of stelselmanipulasie.\n\n4. INTELLEKTUELE EIENDOM EN KOPIEREG\n• Outeursregte: Die kopiereg van stories en boeke wat op Codex geskryf is, BEHOORT 100% AAN JOU. Codex eis geen eienaarskap oor jou werk nie.\n• Lisensietoekenning: Deur inhoud na die toepassing op te laai, verleen u aan Codex \'n wêreldwye, tantièmevrye lisensie om hierdie inhoud binne die toepassing te vertoon, te publiseer, te bevorder en te stoor.\n• Kopieregskending: Die kopiëring van \'n ander persoon se werk sonder toestemming (plagiaat) is verbode. Skendende inhoud sal verwyder word, en herhaalde oortreders se rekeninge sal gesluit word.\n\n5. INSKRIPSIE EN VIRTUELE PRODUKTE (MUNT)\n• Muntstelsel: \"Muntstukke\" wat in die toepassing gekoop word, is virtuele produkte en nie regte geldeenheid nie.\n• Terugbetalingsbeleid: Weens die aard van digitale goedere is muntaankope nie terugbetaalbaar nie.\n• Verdienstemodel: Skrywers kan uitbetalings versoek wat deur die intekeningstelsel verdien word binne die reëls en drempels wat deur Codex gestel word.\n\n6. VRYWARING\nDie aansoek word \"AS IS\" verskaf. Codex waarborg nie ononderbroke of foutvrye werking of databeskerming teen alle verliese nie. Codex is nie aanspreeklik vir gebruiker-gedeelde inhoud nie.\n\n7. VERANDERINGE\nCodex behou die reg voor om hierdie bepalings te eniger tyd by te werk. Groot veranderinge sal binne die aansoek in kennis gestel word.';

  @override
  String get genreTraveler => 'Genre reisiger';

  @override
  String get marathonRunner => 'Marathon hardloper';

  @override
  String get speedReader => 'Spoedleser';

  @override
  String get libraryWorm => 'Biblioteekwurm';

  @override
  String get loyalReader => 'Lojale leser';

  @override
  String get consistencyKing => 'Konsekwentheid Koning';

  @override
  String get bestSeller => 'Beste verkoper';

  @override
  String get lordOfWords => 'Heer van Woorde';

  @override
  String get firstStep => 'Eerste Stap';

  @override
  String get sharer => 'Deelnemer';

  @override
  String get patron => 'Beskermheer';

  @override
  String get founder => 'Stigterslid';

  @override
  String get level => 'Vlak';

  @override
  String get locked => 'GESLUIT';

  @override
  String get writersOfTheDay => 'Skrywers van die Dag';

  @override
  String get noCommentsYet => 'Nog geen kommentaar nie.';

  @override
  String get storyWorld => 'Storiewêreld';

  @override
  String get exploreStoryWorld => 'Verken Storiewêreld';

  @override
  String get worldAndGlossary => 'Wêreld & Woordelys';

  @override
  String get timeline => 'Tydlyn';

  @override
  String get addCharacter => 'Voeg karakter by';

  @override
  String get editCharacter => 'Wysig karakter';

  @override
  String get charNameLabel => 'Naam';

  @override
  String get charRoleLabel => 'Rol (Bv: Protagonis)';

  @override
  String get charDescLabel => 'Eienskappe/Persoonlikheid';

  @override
  String get noCharactersYet => 'Geen karakters is nog bygevoeg nie.';

  @override
  String get unnamed => 'Naamloos';

  @override
  String get newEntry => 'Nuwe inskrywing';

  @override
  String get termNameLabel => 'Termyn Naam';

  @override
  String get descriptionLabel => 'Beskrywing';

  @override
  String get typeLocation => 'Ligging';

  @override
  String get typeTerm => 'Termyn';

  @override
  String get typeLocationLabel => 'Ligging';

  @override
  String get typeTermLabel => 'Termyn';

  @override
  String get typeItem => 'Item';

  @override
  String get typeMagic => 'Magie';

  @override
  String get noDescription => 'Geen beskrywing nie.';

  @override
  String get addEvent => 'Voeg gebeurtenis by';

  @override
  String get eventHint => 'Gebeurteniswenk';

  @override
  String get addToPlaylist => 'Voeg by lys';

  @override
  String get createPlaylist => 'Skep nuwe lys';

  @override
  String get playlistNameHint => 'Lysnaam (bv: Beste gruwelverhale)';

  @override
  String get noPlaylists => 'Jy het geen lyste nie.';

  @override
  String get noPublicPlaylists =>
      'Geen publieke lyste vir hierdie gebruiker nie.';

  @override
  String get addedToPlaylist => 'By lys gevoeg';

  @override
  String get removedFromPlaylist => 'Van lys verwyder';

  @override
  String get deletePlaylistQuestion => 'Is jy seker jy wil hierdie lys uitvee?';

  @override
  String get discussionTitle => 'Besprekings';

  @override
  String get discussionPlaceholder => 'Deel jou gedagtes...';

  @override
  String get globalFeed => 'Wêreldwyd';

  @override
  String get followingFeed => 'Volgende';

  @override
  String get repost => 'Herpos';

  @override
  String get reply => 'Antwoord';

  @override
  String get loadMore => 'Laai meer';

  @override
  String characterLimit(int count) {
    return 'Oorblywende: $count';
  }

  @override
  String get reposted => 'Herpos';

  @override
  String get discussionDetailTitle => 'Bespreking Detail';

  @override
  String get discussionDeleted => 'Hierdie bespreking word uitgevee.';

  @override
  String get commentsTitle => 'Kommentaar';

  @override
  String get noComments => 'Nog geen kommentaar nie.';

  @override
  String get writeComment => 'Skryf kommentaar...';

  @override
  String replyingTo(String userName) {
    return 'Antwoord tans op $userName';
  }

  @override
  String get hintReply => 'Skryf antwoord...';

  @override
  String get hintComment => 'Skryf kommentaar...';

  @override
  String get selectStory => 'Kies Storie';

  @override
  String get searchBook => 'Soek boek...';

  @override
  String get noResults => 'Geen resultate nie.';

  @override
  String get anonymous => 'Anoniem';

  @override
  String get emptyFollowing => 'Volgende voer is leeg.';

  @override
  String get quoteShared => 'Aanhaling gedeel!';

  @override
  String get quote => 'Haal aan';

  @override
  String get quoteSubtitle => 'Deel met kommentaar';

  @override
  String get reportReason => 'Gee rede aan...';

  @override
  String get writeSomething => 'Skryf iets...';

  @override
  String get authorLabel => 'Skrywer';

  @override
  String get readButton => 'LEES';

  @override
  String shareText(String content) {
    return '$content \n\nGedeel op Codex-toepassing.';
  }

  @override
  String get timeJustNow => 'Netnou';

  @override
  String timeMinutes(int count) {
    return '$count minute gelede';
  }

  @override
  String timeHours(int count) {
    return '$count ure gelede';
  }

  @override
  String timeDays(int count) {
    return '$count dae gelede';
  }

  @override
  String get popularSearches => 'Gewilde soektogte';

  @override
  String get discussionsTab => 'Besprekings';

  @override
  String get booksTab => 'Boeke';

  @override
  String get noDiscussionFound => 'Geen ooreenstemmende bespreking gevind nie.';

  @override
  String get incomeSection => 'Inkomste';

  @override
  String get blockUser => 'Geblokkeerde gebruikers';

  @override
  String get noBlockedUsers => 'Geen geblokkeerde gebruikers nie.';

  @override
  String get unblockSuccess => 'Gebruiker gedeblokkeer.';

  @override
  String get userBlocked => 'Gebruiker geblokkeer';

  @override
  String get reportSent => 'Verslag gestuur.';

  @override
  String get userBlockedDescription =>
      'Jy kan nie hierdie profiel sien nie, want jy het hierdie gebruiker geblokkeer.';

  @override
  String get unblockUserCapital => 'ONTSLUIT';

  @override
  String get addToList => 'Voeg by lys';

  @override
  String get createNewList => 'Skep nuwe lys';

  @override
  String get listNameHint => 'Lysnaam (bv. hartseer stories)';

  @override
  String get noListsYet => 'Jy het nog geen lyste nie.';

  @override
  String get untitledList => 'Titellose lys';

  @override
  String get seeAll => 'Sien Alles';

  @override
  String get noTrendingTags => 'Nog geen gewilde merkers nie';

  @override
  String get quickSearch => 'Vinnige soektog';

  @override
  String get trendingTitle => 'Trending vir jou';

  @override
  String get confirmPassword => 'Bevestig nuwe wagwoord';

  @override
  String get passwordsDoNotMatch => 'Wagwoorde stem nie ooreen nie.';

  @override
  String get usernameAlreadyExists =>
      'Gebruikersnaam reeds geneem, probeer asseblief \'n ander.';

  @override
  String get googleAccountRestored => 'Ou rekening is suksesvol herstel.';

  @override
  String get ageRequiredForGoogle =>
      'Kies asseblief geboortedatum om voort te gaan.';

  @override
  String get emailAlreadyInUse => 'E-pos reeds in gebruik.';

  @override
  String get weakPassword => 'Wagwoord te swak.';

  @override
  String get passwordWrong => 'Verkeerde wagwoord';

  @override
  String get logoutConfirmation => 'Is jy seker jy wil afmeld?';

  @override
  String get pioneerBadge => 'Pionier';

  @override
  String get pioneerBadgeDesc => 'Vroeë lid van Codex';

  @override
  String registrationRank(int rank) {
    return 'Registrasierang: $rank';
  }

  @override
  String get verifiedBadge => 'Geverifieer';

  @override
  String get verifiedBadgeDesc => 'Geverifieerde skrywer';

  @override
  String get wordHunterDesc => '10 000 woorde gevind';

  @override
  String get chapterBeastDesc => 'Lees 50 hoofstukke';

  @override
  String get genreTravelerDesc => 'Lees in 5 verskillende genres';

  @override
  String get marathonRunnerDesc => 'Lees vir 3 uur ononderbroke';

  @override
  String get speedReaderDesc => 'Het \'n boek in een dag klaargemaak';

  @override
  String get libraryWormDesc => 'Het 20 boeke by die biblioteek gevoeg';

  @override
  String get loyalReaderDesc => 'Aangeteken vir 7 dae in \'n ry';

  @override
  String get consistencyKingDesc => 'Het elke dag vir \'n maand geskryf';

  @override
  String get bestSellerDesc => 'Het 1 000 lesers bereik';

  @override
  String get lordOfWordsDesc => 'Het meer as 100 000 woorde geskryf';

  @override
  String get firstStepDesc => 'Gepubliseer eerste storie';

  @override
  String get sharerDesc => 'Het 10 stories met vriende gedeel';

  @override
  String get patronDesc => 'Ondersteun \'n skrywer met munte';

  @override
  String get founderDesc => 'Een van die eerste 100 lede';

  @override
  String get like => 'Soos';

  @override
  String get nope => 'Nee';

  @override
  String get superLike => 'Super Like';

  @override
  String get swipeLimitReached => 'Daaglikse swieplimiet bereik!';

  @override
  String get hour => 'uur';

  @override
  String get minute => 'min';

  @override
  String get second => 'sek';

  @override
  String get charImageLabel => 'Karakter Beeld';

  @override
  String get editEntry => 'Wysig inskrywing';

  @override
  String get type => 'Tik';

  @override
  String get noEntriesYet => 'Nog geen inskrywings nie.';

  @override
  String get editEvent => 'Wysig gebeurtenis';

  @override
  String get noEventsYet => 'Nog geen gebeure nie.';

  @override
  String get search => 'Soek';

  @override
  String get matureContentInfo =>
      'Bevat hierdie storie volwasse inhoud (geweld, sleng of seksualiteit)?';

  @override
  String get freeChaptersCount => 'Gratis hoofstukke tel';

  @override
  String get storyTitleHint => 'Gee jou storie \'n titel...';

  @override
  String get freeChaptersCountLabel => 'Gratis hoofstukke tel';

  @override
  String get storySummaryHint => 'Skryf \'n kort opsomming om lesers te lok.';

  @override
  String get trending => 'Trending';

  @override
  String get newLabel => 'NUUT';

  @override
  String get mostPopularWork => 'Gewildste werk';

  @override
  String get joinedAt => 'Aangesluit by';

  @override
  String get socialMedia => 'Sosiale media';

  @override
  String get months => 'maande';

  @override
  String get paymentMethodInfo => 'Betaalmetode inligting';

  @override
  String get paymentMethodHint => 'Kies of voeg betaalmetode by';

  @override
  String get systemDeduction => 'Stelsel aftrekking';

  @override
  String get popularFeed => 'Gewilde voer';

  @override
  String get discussionSearchHint => 'Soek boek, onderwerp of merker...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sien $count antwoorde',
      one: 'Sien 1 antwoord',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Stories',
      one: '1 Storie',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Kyk na \'$name\' lys! Bevat $name stories.';
  }

  @override
  String get sharePost => 'Deel';

  @override
  String get noDiscussions => 'Stil hier. Verbreek die stilte!';

  @override
  String get social => 'Sosiaal';

  @override
  String get system => 'Stelsel';

  @override
  String get notificationsTitle => 'Kennisgewings';

  @override
  String get unblockUser => 'Deblokkeer';

  @override
  String get charactersLabel => 'Karakters';

  @override
  String get today => 'Vandag';

  @override
  String get startDiscussion => 'Begin Bespreking';

  @override
  String get reportPost => 'Rapporteer';

  @override
  String get legalSection => 'Wettig';

  @override
  String get noTrending => 'Nog geen neiging nie';

  @override
  String get amount => 'Bedrag';

  @override
  String get invalidFeaturedCleared =>
      'Ongeldige uitstalinskrywings skoongemaak.';

  @override
  String get blockConfirmation =>
      'Is jy seker jy wil hierdie gebruiker blokkeer?';

  @override
  String get recommendationsForYou => 'Aanbevelings vir jou';

  @override
  String get noRecommendations => 'Nog geen aanbevelings nie.';

  @override
  String get noStoriesFound => 'Geen stories gevind nie.';

  @override
  String get users => 'Gebruikers';

  @override
  String get searchForUsers => 'Tik om gebruikers te soek...';

  @override
  String get noUsersFound => 'Geen gebruikers gevind nie.';

  @override
  String get requests => 'Versoeke';

  @override
  String get matches => 'Wedstryde';

  @override
  String get noMatchesYet => 'Nog geen wedstryde nie.';

  @override
  String get selected => 'Gekies';

  @override
  String get mostLikedChapter => 'Mees Gelaaide Hoofstuk';

  @override
  String get cantMessage => 'Kan nie boodskap stuur nie';

  @override
  String get copy => 'Kopieer';

  @override
  String get addSection => 'Voeg afdeling by';

  @override
  String get popularTags => 'Gewilde Tags';

  @override
  String get writerStats => 'Skrywer statistieke';

  @override
  String get mustLogin => 'Jy moet aanmeld';

  @override
  String get readyToExploreWorld => 'Gereed om nuwe wêrelde te verken?';

  @override
  String get viewWorld => 'Kyk Wêreld';

  @override
  String get resume => 'Hervat';

  @override
  String get finish => 'Voltooi';

  @override
  String get tags => 'Merkers';

  @override
  String get adultContentWarning => 'Waarskuwing vir volwasse inhoud (18+)';

  @override
  String get freeChapters => 'Gratis hoofstukke';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Gebruiker';

  @override
  String get photoSent => '📸 Foto gestuur';

  @override
  String get photoMessage2 => '📸 Foto';

  @override
  String get contentLoadError => 'Kon nie inhoud laai nie.';

  @override
  String get paymentError => 'Betalingsfout';

  @override
  String get errorGeneric => 'Fout';

  @override
  String get storyLanguage => 'Storietaal';

  @override
  String get contentLanguagePref => 'Inhoud Taalvoorkeur';

  @override
  String get contentLangDesc =>
      'Watter taalinhoud sal jy graag op die Verken-bladsy wil sien?';

  @override
  String get contentSection => 'INHOUD';

  @override
  String get chinese => 'Chinese';

  @override
  String get hindi => 'Hindi';

  @override
  String get portuguese => 'Portugees';

  @override
  String get japanese => 'Japannese';

  @override
  String get arabic => 'Arabies';

  @override
  String get korean => 'Koreaans';

  @override
  String get sendFeedback => 'Stuur terugvoer';

  @override
  String get feedbackPlaceholder => 'Skryf fout, voorstel of klagte...';

  @override
  String get feedbackSent => 'Boodskap gestuur!';

  @override
  String get noFeedback => 'Nog geen boodskappe nie.';

  @override
  String get writeReply => 'Skryf jou antwoord...';

  @override
  String get replySent => 'Antwoord gestuur!';

  @override
  String get systemAndFeedback => 'Stelsel';

  @override
  String get signature => 'Handtekening';

  @override
  String get codexTeam => 'CODEX-span';

  @override
  String get feedbackTitle => 'Terugvoer';

  @override
  String get feedbackSubtitle => 'Ons wil graag van jou hoor!';

  @override
  String get feedbackHint => 'Skryf jou terugvoer hier...';

  @override
  String get feedbackError =>
      'Terugvoer kon nie gestuur word nie. Probeer asseblief later weer.';

  @override
  String get feedbackTypeLabel => 'Terugvoer Tipe';

  @override
  String get bugReport => 'Foutverslag';

  @override
  String get featureRequest => 'Kenmerkversoek';

  @override
  String get generalFeedback => 'Algemene Terugvoer';

  @override
  String get selectFeedbackType => 'Kies terugvoertipe';

  @override
  String get feedbackTypeRequired => 'Terugvoertipe word vereis.';

  @override
  String get yourMessage => 'Jou Boodskap';

  @override
  String get adminReply => 'Admin Antwoord';

  @override
  String get waitingForReply => 'Wag tans vir antwoord...';

  @override
  String get updateAvailableTitle => 'Nuwe opdatering beskikbaar!';

  @override
  String get updateAvailableDesc =>
      'Laai die opdatering af vir beter ervaring en nuwe kenmerke.';

  @override
  String get updateRequiredDesc =>
      'Jy moet hierdie opdatering installeer om voort te gaan om die toepassing te gebruik.';

  @override
  String get updateNowButton => 'Dateer nou op';

  @override
  String get updateLaterButton => 'Later';

  @override
  String get updateRequiredWarning => 'Hierdie opdatering word vereis';

  @override
  String get tutorialHomeWalletTitle => 'Beursie & Winkel';

  @override
  String get tutorialHomeWalletDesc =>
      'Sien jou Codex Coin balans en koop nuwe munte uit die winkel.';

  @override
  String get tutorialHomeNotificationsTitle => 'Kennisgewings';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Kry onmiddellike kennisgewings oor jou stories en nuwe volgelinge.';

  @override
  String get tutorialHomeChatTitle => 'Boodskappe';

  @override
  String get tutorialHomeChatDesc => 'Boodskap met ander skrywers en lesers.';

  @override
  String get tutorialHomeForumTitle => 'Forum & Bespreking';

  @override
  String get tutorialHomeForumDesc =>
      'Gebruik hier om met die gemeenskap te kommunikeer en onderwerpe te bespreek.';

  @override
  String get tutorialHomeWriteTitle => 'Skryf Storie';

  @override
  String get tutorialHomeWriteDesc =>
      'Klik hierdie knoppie om jou eie storie te skep en dit aan die wêreld aan te kondig.';

  @override
  String get tutorialHomeProfileTitle => 'My profiel';

  @override
  String get tutorialHomeProfileDesc =>
      'Gaan hierheen om jou stories en profielinstellings te bestuur.';

  @override
  String get tutorialHomeMatchTitle => 'Skrywer Match';

  @override
  String get tutorialHomeMatchDesc =>
      'Gebruik hierdie knoppie om nuwe skrywers te ontdek en te pas! Kom ons probeer.';

  @override
  String get tutorialChatNewMsgTitle => 'Nuwe Boodskap';

  @override
  String get tutorialChatNewMsgDesc => 'Begin \'n nuwe klets van hier af.';

  @override
  String get tutorialChatSearchTitle => 'Soek';

  @override
  String get tutorialChatSearchDesc => 'Soek binne jou bestaande kletse.';

  @override
  String get tutorialProfileEditTitle => 'Wysig profiel';

  @override
  String get tutorialProfileEditDesc =>
      'Dateer jou bio, gebruikersnaam en profielfoto\'s hier op.';

  @override
  String get tutorialProfileSettingsTitle => 'Instellings';

  @override
  String get tutorialProfileSettingsDesc =>
      'Bestuur programvoorkeure, privaatheidinstellings en tema hier.';

  @override
  String get tutorialSearchTitle => 'Omvattende soektog';

  @override
  String get tutorialSearchDesc =>
      'Soek volgens storienaam, skrywer of sleutelwoorde.';

  @override
  String get tutorialSearchCategoriesTitle => 'Kategorieë';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Filtreer stories deur genres te kies waarin jy belangstel.';

  @override
  String get tutorialDiscussionTitle => 'Besprekingsonderwerpe';

  @override
  String get tutorialDiscussionDesc =>
      'Sien huidige besprekings waar jy met die gemeenskap kan kommunikeer.';

  @override
  String get tutorialDiscussionAddTitle => 'Maak nuwe onderwerp oop';

  @override
  String get tutorialDiscussionAddDesc =>
      'Gebruik hierdie knoppie om jou eie besprekingsonderwerp te begin.';

  @override
  String get tutorialCoinPackagesTitle => 'Codex Coin Pakkette';

  @override
  String get tutorialCoinPackagesDesc =>
      'Kry munte om toegang tot oorspronklike stories te kry en skrywers te ondersteun.';

  @override
  String get tutorialCoinFreeTitle => 'Gratis muntstuk';

  @override
  String get tutorialCoinFreeDesc =>
      'Verdien gratis munte deur advertensies of daaglikse bonusse te kyk.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Rangskik filters';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Bekyk weeklikse, maandelikse of alle tye bestes.';

  @override
  String get tutorialLeaderboardListTitle => 'Podium';

  @override
  String get tutorialLeaderboardListDesc =>
      'Ontdek die gewildste skrywers en verhale van die toepassing.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Storievoorblad';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Laai \'n treffende voorbladfoto op om lesers te beïndruk.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Storiebesonderhede';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Definieer jou storie deur titel, opsomming en genres op te stel.';

  @override
  String get tutorialWriteStatsTitle => 'Skrywer statistieke';

  @override
  String get tutorialWriteStatsDesc =>
      'Volg die totale lees, laaiks en volgers van jou stories hier.';

  @override
  String get tutorialWriteCreateTitle => 'Skep nuwe storie';

  @override
  String get tutorialWriteCreateDesc =>
      'Laat jou verbeelding los! Gebruik hierdie knoppie om \'n nuwe storie te begin skryf.';

  @override
  String get tutorialReadingSettingsTitle => 'Voorkomsinstellings';

  @override
  String get tutorialReadingSettingsDesc =>
      'Pas lettergrootte, tipe en agtergrondkleur aan soos jy wil.';

  @override
  String get tutorialReadingTtsTitle => 'Stemlees';

  @override
  String get tutorialReadingTtsDesc =>
      'Wil jy na die storie luister? Begin stemlees met hierdie knoppie.';

  @override
  String get tutorialReadingLikeTitle => 'Like en lewer kommentaar';

  @override
  String get tutorialReadingLikeDesc =>
      'Hou van die storie om skrywer te ondersteun en gedagtes in kommentaar te deel.';

  @override
  String get tutorialMatchCardTitle => 'Skrywerskaarte';

  @override
  String get tutorialMatchCardDesc =>
      'Sien skrywersprofiele en gewilde stories hier.';

  @override
  String get tutorialMatchLikeTitle => 'Soos';

  @override
  String get tutorialMatchLikeDesc =>
      'Swiep regs of druk hierdie knoppie om van die skrywer te hou.';

  @override
  String get tutorialMatchDislikeTitle => 'Slaag';

  @override
  String get tutorialMatchDislikeDesc =>
      'Swiep links of druk hierdie knoppie as jy nie belangstel nie.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Super Like';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Baie gehou? Super graag om aandag te kry!';

  @override
  String get tutorialSkip => 'SKAP OOR';

  @override
  String get tutorialContinueReadingTitle => 'Lees verder';

  @override
  String get tutorialContinueReadingDesc =>
      'Gaan voort met jou stories van waar jy opgehou het.';

  @override
  String get tutorialStoryCardsTitle => 'Storiekaarte';

  @override
  String get tutorialStoryCardsDesc =>
      'Tik om te begin lees of besonderhede te sien.';

  @override
  String get tutorialLibraryTitle => 'Jou Biblioteek';

  @override
  String get tutorialLibraryDesc =>
      'Kry hier toegang tot jou gestoorde stories, aflaaie en leeslyste.';

  @override
  String get tutorialMenuSettingsTitle => 'Kieslys en instellings';

  @override
  String get tutorialMenuSettingsDesc =>
      'Vind instellings, tema-opsies, ranglys en meer in hierdie kieslys.';

  @override
  String get tutorialWelcomeTitle => 'Welkom by Codex!';

  @override
  String get tutorialWelcomeDesc =>
      'Kom ons stel jou die toepassing bekend. Tik enige plek om voort te gaan of toer oor te slaan.';

  @override
  String get totalLabel => 'totaal';

  @override
  String get reactionsLabel => 'Reaksies';

  @override
  String get voiceNotesLabel => 'Stemnotas';

  @override
  String get recordLabel => 'Rekord';

  @override
  String get noVoiceNotes => 'Nog geen stemnotas nie';

  @override
  String get firstVoiceNotePrompt => 'Los die eerste stemnoot!';

  @override
  String get microphonePermissionRequired => 'Mikrofoontoestemming word vereis';

  @override
  String get saveVoiceNote => 'Stoor stemnota';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Stemopname vir paragraaf $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Maksimum $time';
  }

  @override
  String get startRecordingPrompt => 'Tik knoppie om op te neem';

  @override
  String get voiceNoteUploadError => 'Oplaai van stemnota het misluk';

  @override
  String get report => 'Rapporteer';

  @override
  String get podcastStudio => 'Podcast Studio';

  @override
  String get soundEffects => 'Klankeffekte';

  @override
  String get startNarrationPrompt =>
      'Tik op rekordknoppie om hoofstuk te begin vertel';

  @override
  String get narrationUploading => 'Vertelling laai tans op...';

  @override
  String get narrationUploadSuccess => 'Suksesvol opgelaai!';

  @override
  String get narrationUploadError => 'Oplaai het misluk';

  @override
  String get selectNarration => 'Kies Vertelling';

  @override
  String narratorLabel(String name) {
    return 'Verteller: $name';
  }

  @override
  String get noNarrations => 'Nog geen vertellings nie';

  @override
  String get firstNarrationPrompt => 'Neem die eerste oudioboek op!';

  @override
  String get pendingNarrationsEmpty => 'Geen hangende vertellings nie';

  @override
  String get approve => 'Keur goed';

  @override
  String get nowPlaying => 'SPEEL NOU';

  @override
  String get sleepTimer => 'Slaap Timer';

  @override
  String minutesLabel(int minutes) {
    return '$minutes minute';
  }

  @override
  String get endOfChapter => 'Einde van hoofstuk';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Stop na $minutes minute';
  }

  @override
  String get newAudioChapter => 'Nuwe oudiohoofstuk';

  @override
  String get editAudioChapter => 'Wysig hoofstuk';

  @override
  String get recordingStatusLabel => 'Neem tans op...';

  @override
  String get recordingCompleteLabel => 'Opname voltooi';

  @override
  String get rerecordLabel => 'Heropneem';

  @override
  String get readyToRecordLabel => 'Gereed om op te neem';

  @override
  String get startRecordingActionLabel => 'Tik knoppie om op te neem';

  @override
  String get storyFormat => 'Storie Formaat';

  @override
  String get writtenStory => 'Geskrewe Storie';

  @override
  String get writeText => 'Skryf as teks';

  @override
  String get audioStory => 'Oudio Storie';

  @override
  String get recordAudio => 'Neem op as oudio';

  @override
  String get audioStoryInfo =>
      'Jy sal jou storie as oudio opneem. Jy kan elke hoofstuk met mikrofoon lees.';

  @override
  String get effectRain => 'Reën';

  @override
  String get effectThunder => 'Donderweer';

  @override
  String get effectWind => 'Wind';

  @override
  String get effectFire => 'Vuur';

  @override
  String get effectOcean => 'Oseaan golwe';

  @override
  String get effectBirds => 'Voëls';

  @override
  String get effectFootsteps => 'Voetstappe';

  @override
  String get effectDoor => 'Deur Opening';

  @override
  String get effectKnock => 'Deur klop';

  @override
  String get effectGlass => 'Glas wat breek';

  @override
  String get effectSuspense => 'Spanning';

  @override
  String get effectRomantic => 'Romanties';

  @override
  String get effectHappy => 'Gelukkig';

  @override
  String get effectSad => 'Hartseer';

  @override
  String get effectHorror => 'Gruwel';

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
  String get categoryAction => 'Aksie';

  @override
  String get categoryMusic => 'Musiek';

  @override
  String get categoryAmbience => 'Atmosfeer';

  @override
  String get pleaseEnterChapterTitle => 'Voer asseblief hoofstuktitel in';

  @override
  String get pleaseRecordAudio => 'Neem asseblief oudio op';

  @override
  String get paragraph => 'Paragraaf';

  @override
  String get noPendingNarrations => 'Geen hangende vertellings nie';

  @override
  String effectsCount(int count) {
    return '$count effekte';
  }

  @override
  String get studioGain => 'Wins';

  @override
  String get studioReverb => 'Reverb';

  @override
  String get studioNoiseReduction => 'Geraasvermindering';

  @override
  String get micSettings => 'Mikrofooninstellings';

  @override
  String get waveform => 'Golfvorm';

  @override
  String get fromYourVoice => 'Van Jou Stem';

  @override
  String get listenNow => 'Luister nou';

  @override
  String get minutes => 'Minute';

  @override
  String get effectPiano => 'Klavier';

  @override
  String get speed => 'Spoed';

  @override
  String get likeVerb => 'Soos';

  @override
  String get studioRecording => 'Opname';

  @override
  String get studioPaused => 'Onderbreek';

  @override
  String get studioResume => 'Hervat';

  @override
  String get studioStop => 'Stop';

  @override
  String get studioTrimStart => 'Trim Begin';

  @override
  String get studioTrimEnd => 'Sny Einde';

  @override
  String get studioDeleteSegment => 'Vee segment uit';

  @override
  String get studioNoiseRemoval => 'Geraas verwydering';

  @override
  String get studioAudioCleaning => 'Oudio Skoonmaak';

  @override
  String get studioEffectsLibrary => 'Effekte Biblioteek';

  @override
  String get authorNote => 'Skrywer se nota';

  @override
  String get listenAuthorNote => 'Luister na Outeursnota';

  @override
  String get addToCollection => 'Voeg by versameling';

  @override
  String get createCollection => 'Skep versameling';

  @override
  String get collectionName => 'Versameling Naam';

  @override
  String get myCollections => 'My versamelings';

  @override
  String get readyToRecord => 'Gereed om op te neem';

  @override
  String get script => 'Skripsie';

  @override
  String get autoScroll => 'Auto Scroll';

  @override
  String get discardRecordingTitle => 'Gooi opname weg';

  @override
  String get discardRecordingDesc => 'Gooi opnamebeskrywing weg';

  @override
  String get uploadSuccess => 'Sukses oplaai';

  @override
  String uploadFailed(String error) {
    return 'Oplaai het misluk';
  }

  @override
  String get narrationPublishedTitle => 'Vertelling gepubliseer';

  @override
  String get narrationPublishedDesc => 'Vertelling Gepubliseerde Beskrywing';

  @override
  String get micPermissionRequired => 'Mikrofoontoestemming word vereis';

  @override
  String get giftLabel => 'Geskenk Etiket';

  @override
  String get bookmark => 'Boekmerk';

  @override
  String get bookmarkAdded => 'Boekmerk bygevoeg';

  @override
  String get bookmarkRemoved => 'Boekmerk verwyder';

  @override
  String get selectGift => 'Kies Geskenk';

  @override
  String giftSent(String name) {
    return 'Geskenk gestuur aan: $name';
  }

  @override
  String get premiumListening => 'Premium luister';

  @override
  String get noCollectionsYet => 'Nog geen versamelings nie.';

  @override
  String get createFirstCollection => 'Skep jou eerste versameling!';

  @override
  String storiesCount(int count) {
    return '$count stories';
  }

  @override
  String get addedToCollection => 'By versameling gevoeg';

  @override
  String get removedFromCollection => 'Uit versameling verwyder';

  @override
  String get reviewRecording => 'Hersien opname';

  @override
  String get rerecord => 'Teken weer op';

  @override
  String get exitRecordingTitle => 'Verlaat opname';

  @override
  String get exitRecordingMessage => 'Verlaat opnameboodskap';

  @override
  String get effectAdded => 'Effek bygevoeg';

  @override
  String get cutRegions => 'Sny streke';

  @override
  String get recording => 'Opname';

  @override
  String get ready => 'Gereed';

  @override
  String get voiceNote => 'Stemnota';

  @override
  String get ecoCancellation => 'Eko-kansellasie';

  @override
  String get audioCompression => 'Oudiokompressie';

  @override
  String get scriptReading => 'Lees';

  @override
  String get scriptWriting => 'Skryf';

  @override
  String get scriptWritingHint => 'Skripskryfwenk';

  @override
  String get enterScriptHint => 'Voer Skripwenk in';

  @override
  String get audioEditor => 'Oudio-redakteur';

  @override
  String get trimAudio => 'Sny oudio';

  @override
  String get audioEffects => 'Oudio-effekte';

  @override
  String get fadeEffects => 'Vervaag effekte';

  @override
  String get backgroundMusic => 'Agtergrond Musiek';

  @override
  String get noiseReduction => 'Geraasvermindering';

  @override
  String get bassBoost => 'Bas Boost';

  @override
  String get reverb => 'Reverb';

  @override
  String get duration => 'Duur';

  @override
  String get applyChanges => 'Pas veranderinge toe';

  @override
  String get bgMusicRain => 'Reën';

  @override
  String get bgMusicForest => 'Bos';

  @override
  String get bgMusicPiano => 'klavier';

  @override
  String get bgMusicLofi => 'Lofi';

  @override
  String get bgMusicOcean => 'Oseaan';

  @override
  String get bgMusicCafe => 'Kafee';

  @override
  String get equalizer => 'Gelykmaker';

  @override
  String get bass => 'Bas';

  @override
  String get treble => 'Treble';

  @override
  String get reset => 'Stel terug';

  @override
  String get addBookmark => 'Voeg boekmerk by';

  @override
  String get bookmarks => 'Boekmerke';

  @override
  String get noBookmarks => 'Nog geen boekmerke nie.';

  @override
  String get downloadForOffline => 'Laai vanlyn af';

  @override
  String get downloading => 'Laai tans af...';

  @override
  String get deleteDownload => 'Vee aflaai uit';

  @override
  String get deleteDownloadConfirm => 'Vee aflaai Bevestig';

  @override
  String get shareAtTime => 'Deel op tyd';

  @override
  String get searchWord => 'Soek Woord';

  @override
  String get chapterTitle => 'Hoofstuk Titel';

  @override
  String get apply => 'Doen aansoek';

  @override
  String get maxDistance => 'Maksimum afstand';

  @override
  String get defaultUserName => 'Gebruiker';

  @override
  String get insufficientCoinsForSuperLike =>
      'Onvoldoende munte vir Editor\'s Choice!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'Storie nie gevind nie';

  @override
  String get continueListening => 'Hou aan luister';

  @override
  String get continueReadingPrefix => 'Waar jy weg is:';

  @override
  String get startListening => 'BEGIN LUISTER';

  @override
  String get minutesAbbr => 'min';

  @override
  String get audioNote => 'Oudio Nota';

  @override
  String get commentAction => 'Lewer kommentaar';

  @override
  String get commentNotificationTitle => 'Nuwe kommentaar op jou storie! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username het kommentaar gelewer op \'n aanhaling: \"$username\"';
  }

  @override
  String get tokenError => 'Tokeninligting nie beskikbaar nie.';

  @override
  String get socialLikeNotifTitle => 'Nuwe Like';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name hou van jou plasing: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'Nuwe Antwoord';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name het op jou plasing geantwoord: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Aangehaal';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name het jou plasing aangehaal: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'Herpos';

  @override
  String socialRepostNotifBody(String name) {
    return '$name het jou plasing herpos.';
  }

  @override
  String get codexCoinRateTR => '1 Codex Coin = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 Kodeks Muntstuk = 0,20';

  @override
  String codexCoinLabel(int amount) {
    return 'bedrag CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Bestuur en instellings';

  @override
  String get loginRequired => 'Meld asseblief aan';

  @override
  String get noDrafts => 'Geen konsepte gevind nie.';

  @override
  String get defaultShareText => 'Aanhaling uit Codex stories...';

  @override
  String get requiredField => 'Hierdie veld word vereis';

  @override
  String get passwordMismatch => 'Wagwoorde stem nie ooreen nie';

  @override
  String get other => 'Ander';

  @override
  String get postUpdated => 'Pos opgedateer!';

  @override
  String get commentDeleted => 'Opmerking uitgevee!';

  @override
  String get editComment => 'Wysig kommentaar';

  @override
  String get commentUpdated => 'Opmerking opgedateer!';

  @override
  String get userBlockedYou => 'Hierdie gebruiker het jou geblokkeer';

  @override
  String get unblock => 'Deblokkeer';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'AKTIEF';

  @override
  String get premiumFeatureNoAds => 'Advertensievrye ervaring';

  @override
  String get premiumFeatureMonthlyCoins => '45 Codex-munte elke maand';

  @override
  String get premiumFeatureBadge => 'Eksklusiewe premium-kenteken';

  @override
  String premiumExpiryDate(String date) {
    return 'Verval: $date';
  }

  @override
  String get purchaseButton => 'Aankoop';

  @override
  String get restorePurchases => 'Herstel aankope';

  @override
  String get coinPackageSubtitle => 'Codex Coin Pakket';

  @override
  String get premiumActivated => 'Premium lidmaatskap geaktiveer! 🎉';

  @override
  String get giftReceivedTitle => 'Geskenk ontvang! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName het vir jou $senderName Muntstukke gestuur vir \'$senderName\'!';
  }

  @override
  String get giftSentTitle => 'Geskenk gestuur ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Jy het $amount Munte aan skrywer $amount gestuur.';
  }

  @override
  String get premiumActiveTitle => 'Premium aktief! 🌟';

  @override
  String get premiumActiveBody =>
      'Jou Codex Premium-lidmaatskap is suksesvol geaktiveer. Dankie!';

  @override
  String get coinsLoadedTitle => 'Munte gelaai 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Munte by jou rekening gevoeg. Lekker lees!';
  }

  @override
  String get editorsChoiceDesc => 'Moet-lees, kyk beslis';

  @override
  String get channels => 'Kanale';

  @override
  String get createChannel => 'Skep kanaal';

  @override
  String get channelDesc => 'Beskrywing';

  @override
  String get channelNameHint => 'Bv: Boekklub';

  @override
  String get joinChannel => 'Sluit aan by Channel';

  @override
  String get channelMembers => 'Lede';

  @override
  String get noChannels => 'Nog geen kanale nie. Skep een!';

  @override
  String get createChannelTitle => 'Skep kanaal';

  @override
  String get noPinnedMessages => 'Geen vasgespelde boodskappe nie.';

  @override
  String pinnedBy(String senderName) {
    return 'Gespeld deur $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Stadige modus aktief. Wag asseblief ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Laai tans media op...';

  @override
  String get shareImage => 'Deel prent';

  @override
  String get shareVideo => 'Deel video';

  @override
  String get camera => 'Kamera';

  @override
  String get moderationSettings => 'Modereringsinstellings';

  @override
  String get slowMode => 'Stadige modus';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '$seconds se wagtyd tussen boodskappe';
  }

  @override
  String get selectDuration => 'Kies duur';

  @override
  String userMutedFor(String duration) {
    return 'Gebruiker gedemp vir $duration';
  }

  @override
  String get myProfile => 'My profiel';

  @override
  String get promoteToAdmin => 'Bevorder na Admin';

  @override
  String get demoteAdmin => 'Verwyder Admin';

  @override
  String get muteUser => 'Demp';

  @override
  String get kick => 'Skop';

  @override
  String get ban => 'Verbied';

  @override
  String get unpinMessage => 'Ontspeld boodskap';

  @override
  String get pinMessage => 'Speld boodskap vas';

  @override
  String welcomeToRoom(String roomName) {
    return 'Welkom by # $roomName kamer!';
  }

  @override
  String get startConversation => 'Begin gesprek.';

  @override
  String get typeToSearch => 'Tik om te soek';

  @override
  String noResultsFor(String query) {
    return 'Geen resultate vir \"$query\" nie';
  }

  @override
  String get changePassword => 'Verander wagwoord';

  @override
  String get oldPassword => 'Ou wagwoord';

  @override
  String get newPassword => 'Nuwe wagwoord';

  @override
  String get passwordRequired => 'Wagwoord word vereis';

  @override
  String get incorrectPassword => 'Verkeerde wagwoord';

  @override
  String get passwordUpdated => 'Wagwoord is suksesvol opgedateer';

  @override
  String enterRoomPassword(String roomName) {
    return 'Voer wagwoord in vir #$roomName';
  }

  @override
  String get textChannels => 'TEKSKANALE';

  @override
  String get createTextChannel => 'Skep tekskanaal';

  @override
  String get textChannel => 'Tekskanaal';

  @override
  String get lockedChannel => 'Geslote kanaal (geïnkripteer)';

  @override
  String get editChannel => 'Wysig kanaal';

  @override
  String get channelDescription => 'Kanaalbeskrywing';

  @override
  String get members => 'LEDE';

  @override
  String get online => 'AANLYN';

  @override
  String get offline => 'Vanlyn';

  @override
  String get owner => 'Eienaar';

  @override
  String get admin => 'Admin';

  @override
  String slowModeDesc(int seconds) {
    return 'Lede kan elke $seconds sekondes boodskap stuur.';
  }

  @override
  String get channelCreated => 'Kanaal suksesvol geskep';

  @override
  String get channelDeleted => 'Kanaal is uitgevee';

  @override
  String get deleteChannelConfirm =>
      'Is jy seker jy wil hierdie kanaal uitvee? Kan nie ontdoen word nie.';

  @override
  String get leaveChannelConfirm =>
      'Is jy seker jy wil hierdie kanaal verlaat?';

  @override
  String get messagePinned => 'Boodskap vasgespeld';

  @override
  String get messageUnpinned => 'Boodskap ontspeld';

  @override
  String get searchChannels => 'Soek kanale';

  @override
  String get searchMembers => 'Soek lede';

  @override
  String get noMembers => 'Geen lede gevind nie';

  @override
  String get gallery => 'Galery';

  @override
  String get copyText => 'Kopieer teks';

  @override
  String get readingListCreated => 'Leeslys geskep';

  @override
  String get readingListDeleted => 'Leeslys uitgevee';

  @override
  String get addToReadingList => 'Voeg by leeslys';

  @override
  String get createReadingList => 'Skep leeslys';

  @override
  String get publicList => 'Publiek';

  @override
  String get privateList => 'Privaat lys';

  @override
  String get emptyReadingList => 'Hierdie leeslys is leeg';

  @override
  String get join => 'Sluit aan';

  @override
  String get required => 'Vereis';

  @override
  String get closeSearch => 'Maak Soek toe';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Kyk na leeslys \'$listName\' wat ek op Codex gemaak het! Bevat $listName wonderlike stories.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'My Codex Leeslys: $listName';
  }

  @override
  String get noReadingListsCreated => 'Jy het nog geen lyste geskep nie.';

  @override
  String get noPublicReadingLists =>
      'Geen publieke lyste vir hierdie gebruiker nie.';

  @override
  String get untitledCollection => 'Titellose versameling';

  @override
  String get shareList => 'Deel lys';

  @override
  String get addMembers => 'Voeg lede by';

  @override
  String get broadcastChannel => 'Uitsaaikanaal';

  @override
  String get broadcastRoom => 'Uitsaaikamer';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Slegs administrateurs kan in hierdie kamer plaas.';

  @override
  String get roomCapacity => 'Kamer kapasiteit';

  @override
  String get unlimited => 'Onbeperk';

  @override
  String usersCount(int count) {
    return '$count Gebruikers';
  }

  @override
  String get roomFull => 'Kamer vol';

  @override
  String get joinRoom => 'Sluit aan by kamer';

  @override
  String chapterAge(String age) {
    return 'Hoofstuk $age';
  }

  @override
  String get synopsis => 'Opsomming';

  @override
  String get nextBook => 'Volgende Boek';

  @override
  String get currentlyReading => 'Lees tans';

  @override
  String get editorsChoiceAction => 'Editor\'s Choice';

  @override
  String matchScore(int score) {
    return '%$score Pas';
  }

  @override
  String get nearby => 'Naby';

  @override
  String get editMatchProfile => 'Wysig Pasmaatprofiel';

  @override
  String get photosMax5 => 'Foto\'s (maksimum 6)';

  @override
  String get booksReadCount => 'Boeke Lees';

  @override
  String get favoriteBook => 'Gunsteling Boek';

  @override
  String get top10Books => 'Gunsteling Boeke';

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
  String get publishedANewStory => '\'n nuwe storie gepubliseer';

  @override
  String get publishedANewChapter => '\'n nuwe hoofstuk gepubliseer';

  @override
  String get codexChatTitle => 'Gesels met Codex';

  @override
  String get codexChatSubtitle => 'Gesels met karakters';

  @override
  String get codexChatBadge => 'KI';

  @override
  String get codexPreparing => 'Berei tans Codex voor...';

  @override
  String get codexActivate => 'Aktiveer Codex';

  @override
  String get codexLoadingInfo =>
      'Laai tans Codex-enjin af (~2.5 GB). Dit is \'n eenmalige proses vir ten volle vanlyn gebruik.';

  @override
  String get codexFirstTimeInfo =>
      'Om met hierdie karakter te gesels, moet ek die Codex-enjin na jou foon aflaai (~2,5 GB). Sodra dit afgelaai is, werk dit 100% vanlyn.';

  @override
  String get stopDownload => 'Stop aflaai';

  @override
  String get codexOfflineSupport => 'Geen internet benodig na aflaai nie';

  @override
  String get poweredByCodex => 'Aangedryf deur Codex';

  @override
  String get aboutCodex => 'Oor Codex';

  @override
  String get codexDescription =>
      'Codex is \'n eie KI-enjin wat spesifiek vir Codex Story ontwikkel is. Alle verwerking vind direk op jou toestel plaas.';

  @override
  String get codexLabelEngine => '🚀 Enjin';

  @override
  String get codexLabelPrivacy => '🔒 Privaatheid';

  @override
  String get codexLabelInternet => '🌐 Internet';

  @override
  String get codexLabelChat => '💬 Gesels';

  @override
  String get codexStatusUnlimitedChat => 'Onbeperkte boodskappe';

  @override
  String get codexStatusPrivacyInfo => 'Data verlaat nooit toestel nie';

  @override
  String get codexStatusNoInternet => 'Nie nodig nie (ten volle vanlyn)';

  @override
  String get codexStatusCheckingDevice => 'Gaan tans toestel na …';

  @override
  String get codexStatusCheckingModel => 'Gaan tans modellêer na …';

  @override
  String get codexStatusLoadingContext =>
      'Laai tans hoofstukke en karakterkonteks...';

  @override
  String get codexStatusStartingSession => 'Begin tans karaktersessie …';

  @override
  String get codexToChatWith => 'om mee te gesels';

  @override
  String codexChatHint(String characterName) {
    return 'Praat met $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'Modellêer nie gevind nie. Laai asseblief eers af.';

  @override
  String get storyWorldTitle => 'Storiewêreld';

  @override
  String get charactersTab => 'Karakters';

  @override
  String get glossaryTab => 'Woordelys';

  @override
  String get timelineTab => 'Tydlyn';

  @override
  String get factionsTab => 'Faksies';

  @override
  String get worldMapTab => 'Wêreldkaart';

  @override
  String get relationMapTab => 'Verhoudingskaart';

  @override
  String get factionName => 'Faksie Naam';

  @override
  String get factionMotto => 'Leuse';

  @override
  String get factionMottoHint => 'Voorbeeld: Eenheid is krag...';

  @override
  String get factionDescription => 'Beskrywing';

  @override
  String get factionColor => 'Kleur';

  @override
  String get factionMembers => 'Lede';

  @override
  String get addFaction => 'Voeg faksie by';

  @override
  String get editFaction => 'Wysig faksie';

  @override
  String get noFactionsYet => 'Nog geen faksies bygevoeg nie.';

  @override
  String get selectMembers => 'Kies Lede';

  @override
  String memberCount(int count) {
    return '$count Lede';
  }

  @override
  String get addRelation => 'Voeg verhouding by';

  @override
  String get editRelation => 'Wysig verhouding';

  @override
  String get relationType => 'Tik';

  @override
  String get relationRomantic => '❤️ Romanties';

  @override
  String get relationEnemy => '⚔️ Vyand';

  @override
  String get relationFamily => '👨‍👩‍👧 Familie';

  @override
  String get relationAlly => '🤝 Bondgenoot';

  @override
  String get relationRival => '🔥 Mededinger';

  @override
  String get relationMentor => '🎓 Mentor';

  @override
  String get relationBetrayal => '💔 Verraad';

  @override
  String get relationServant => '🛡️ Dienskneg';

  @override
  String get relationPolitical => '🏛️ Polities';

  @override
  String get relationMysterious => '❓ Geheimsinnig';

  @override
  String get relationDescription => 'Beskrywing';

  @override
  String get relationStrength => 'Verhoudingssterkte';

  @override
  String get relationDirection => 'Rigting';

  @override
  String get oneWay => 'Een manier';

  @override
  String get twoWay => 'Tweerigting';

  @override
  String get showAll => 'Almal';

  @override
  String get connections => 'verbindings';

  @override
  String get noRelationsYet => 'Geen karakterverhoudings is nog bygevoeg nie.';

  @override
  String get selectCharacter => 'Kies Karakter';

  @override
  String get fromCharacter => 'Van';

  @override
  String get toCharacter => 'Om';

  @override
  String get characterStatus => 'Status';

  @override
  String get statusAlive => 'Lewendig';

  @override
  String get statusDead => 'Dood';

  @override
  String get statusMissing => 'Vermis';

  @override
  String get statusUnknown => 'Onbekend';

  @override
  String get firstAppearance => 'Eerste verskyning';

  @override
  String get firstAppearanceHint => 'Bv: Hoofstuk 3';

  @override
  String get personalityTraits => 'Persoonlikheidseienskappe';

  @override
  String get addTrait => 'Voeg eienskap by';

  @override
  String get traitName => 'Eienskap Naam';

  @override
  String get traitNameHint => 'Bv: moed';

  @override
  String get traitValue => 'Waarde (1-10)';

  @override
  String get characterGallery => 'Karaktergalery';

  @override
  String get addImage => 'Voeg prent by';

  @override
  String get characterProfile => 'Karakterprofiel';

  @override
  String get worldMap => 'Wêreldkaart';

  @override
  String get uploadMap => 'Laai kaart op';

  @override
  String get addPin => 'Voeg speld by';

  @override
  String get editPin => 'Wysig speld';

  @override
  String get pinTitle => 'Ligging Naam';

  @override
  String get pinDescription => 'Liggingbeskrywing';

  @override
  String get noPinsYet => 'Nog geen penne bygevoeg nie.';

  @override
  String get noMapYet => 'Nog geen wêreldkaart opgelaai nie.';

  @override
  String get tapToAddPin => 'Tik op kaart om \'n speld by te voeg';

  @override
  String get authorControls => 'Skrywer kontroles';

  @override
  String get visibilitySettings => 'Sigbaarheidinstellings';

  @override
  String get hideItem => 'Versteek';

  @override
  String get showItem => 'Wys';

  @override
  String get spoilerProtection => 'Bederfbeskerming';

  @override
  String get visibleAfterChapter => 'Sigbaar na hoofstuk';

  @override
  String get worldStats => 'Wêreldstatistieke';

  @override
  String get hiddenItems => 'Versteekte items';

  @override
  String get visibleItems => 'Sigbare items';

  @override
  String get exploreWorld => 'Verken Wêreld';

  @override
  String get worldBuilding => 'Wêreldgebou';

  @override
  String get noContentYet => 'Nog geen inhoud bygevoeg nie.';

  @override
  String get writeToCreateStory => 'Skryf om \'n storie te skep';

  @override
  String get recordToCreateStory => 'Teken op om \'n storie te skep';

  @override
  String get voiceNoteManagementDesc =>
      'Daar is \'n stemnota aan jou storie gekoppel. Wat sou jy graag wou doen?';

  @override
  String get draftAutoLoaded => 'Konsep outomaties gelaai';

  @override
  String get draftFound => 'Konsep gevind';

  @override
  String get draftRestoreQuestion =>
      'Jy het \'n ongestoorde konsep. Wil jy dit laai?';

  @override
  String get noDelete => 'Nee, verwyder';

  @override
  String get yesLoad => 'Ja, laai';

  @override
  String get selectHint => 'Kies...';

  @override
  String get currentMembers => 'Huidige lede';

  @override
  String get charactersCount => 'karakters tel';

  @override
  String get wordCountLabel => 'tel Woorde';

  @override
  String get overview => 'Oorsig';

  @override
  String get analytics => 'Ontleding';

  @override
  String get quickLook => 'Vinnige kyk';

  @override
  String get likesNoun => 'Hou van';

  @override
  String get commentsNoun => 'Kommentaar';

  @override
  String get libraryNoun => 'Biblioteek';

  @override
  String get authorNoteTab => 'Skrywer se nota';

  @override
  String get storyTip => 'Storiewenk';

  @override
  String get dashboardAuthorNoteDesc =>
      'Maak seker dat jou omslagprent van hoë gehalte is. Lesers klik 40% meer op aantreklike voorblaaie.';

  @override
  String get formatInteractive => 'Interaktiewe storie';

  @override
  String get formatStandard => 'Standaard';

  @override
  String get interactiveStoryDesc =>
      'Skep \'n interaktiewe fiksie met vertakkende paaie en verskillende eindes gebaseer op leserskeuses.';

  @override
  String get standardStoryDesc =>
      'Tradisionele lineêre leeservaring geskryf hoofstuk vir hoofstuk.';

  @override
  String get nodes => 'Nodusse';

  @override
  String get roadmap => 'Padkaart';

  @override
  String get howToWriteInteractive =>
      'Hoe om \'n interaktiewe storie te skryf?';

  @override
  String get howToWriteStep1Title => 'Skep beginnode';

  @override
  String get howToWriteStep1Desc =>
      'Die eerste nodus wat jy byvoeg, word die storie se toegangspunt.';

  @override
  String get howToWriteStep2Title => 'Skryf storieteks';

  @override
  String get howToWriteStep2Desc =>
      'Skryf die paragrawe wat die leser binne die nodus sal sien.';

  @override
  String get howToWriteStep3Title => 'Voeg besluitopsies by';

  @override
  String get howToWriteStep3Desc =>
      'Voeg knoppies soos \'Gaan links\', \'Gaan regs\' by vir die leser.';

  @override
  String get howToWriteStep4Title => 'Skakel nodusse saam';

  @override
  String get howToWriteStep4Desc => 'Kies na watter nodus elke besluit lei.';

  @override
  String get howToWriteStep5Title => 'Stel eindpunte';

  @override
  String get howToWriteStep5Desc =>
      'Merk nodusse waar die storie eindig as \'Eindpunt\'.';

  @override
  String get gotItClose => 'Het dit, naby';

  @override
  String get totalNodes => 'Totale nodusse';

  @override
  String get endPoints => 'Eindpunte';

  @override
  String get noChoiceNodes => 'Geen keuses nie';

  @override
  String get unlinkedOptions => 'Ontkoppel';

  @override
  String get fullyLinked => 'Volledig gekoppel';

  @override
  String get missingLink => 'Ontbrekende skakel';

  @override
  String get noOptions => 'Geen Opsies';

  @override
  String get endNode => 'Einde Node';

  @override
  String get unlinked => 'Ontkoppel';

  @override
  String get notSet => 'Nie gestel nie';

  @override
  String nodeOptions(int count) {
    return 'Opsies: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Is jy seker jy wil hierdie nodus en sy gekoppelde opsies uitvee?';

  @override
  String get treeStartNode => 'Begin Node';

  @override
  String get treeNormalNode => 'Gereelde Node';

  @override
  String get treeEndNode => 'Einde Node';

  @override
  String get treeWarning => 'Ontbreek/Fout';

  @override
  String routeTo(String target) {
    return 'Teiken: $target';
  }

  @override
  String get nodeEditor => 'Node-redakteur';

  @override
  String get addNode => 'Voeg nuwe node by';

  @override
  String get editNode => 'Wysig Node';

  @override
  String get nodeTitle => 'Node titel';

  @override
  String get nodeContent => 'Storie-inhoud';

  @override
  String get nodeTitleHint => 'Bv: Die Donker Woud';

  @override
  String get nodeContentHint =>
      'Wat gebeur in hierdie deel van die verhaal? Beskryf die toneel...';

  @override
  String get nodeIsEnd => 'Is dit \'n EINDpunt?';

  @override
  String get nodeIsEndDesc =>
      'Indien gekies, word geen opsies gegee nie en die storie eindig hier.';

  @override
  String get options => 'Opsies';

  @override
  String get addOption => 'Voeg opsie by';

  @override
  String get optionTextHint => 'Bv: Gaan dieper die bos in';

  @override
  String get targetNodeNotSet => 'Teikennodus nie gestel nie';

  @override
  String targetNodeSet(String target) {
    return 'Teiken: $target';
  }

  @override
  String get selectTargetNode => 'Kies Teikenknoop';

  @override
  String get nodeStartStart => 'Begin oor';

  @override
  String nodeTransitions(int count) {
    return 'Stap $count';
  }

  @override
  String get decisionRequired => 'Besluit vereis:';

  @override
  String get noOptionForReader =>
      'Geen opsies bygevoeg vir die leser hier nie.';

  @override
  String get optionNotLinked =>
      'Hierdie opsie is nog nie aan enige nodus gekoppel nie!';

  @override
  String get storyEnd => 'DIE EINDE';

  @override
  String storyEndSteps(int count) {
    return 'Jy het hierdie einde bereik in $count stappe!';
  }

  @override
  String get storyEndChoices => 'Jou keuses het jou tot hierdie einde gelei.';

  @override
  String get playAgainDiff => 'Speel weer met verskillende keuses';

  @override
  String get badgeInteractive => 'INTERAKTIEF';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'LUISTERBOEK';

  @override
  String get likeLoginRequired => 'Jy moet aanmeld om te hou.';

  @override
  String get giftLoginRequired => 'Jy moet aanmeld om \'n geskenk te stuur.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Munte gestuur aan skrywer! Dankie 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Kon nie geskenk stuur nie: $error';
  }

  @override
  String errorOccurred(String error) {
    return '\'n Fout het voorgekom: $error';
  }

  @override
  String get targetNodeNotFound => 'Teikennodus nie gevind nie.';

  @override
  String get noDataFound => 'Geen data gevind nie.';

  @override
  String get goBack => 'Gaan Terug';

  @override
  String welcomeUser(String name) {
    return 'Welkom, $name';
  }

  @override
  String get writeJourneyReady =>
      'Wat kan jy vandag op jou skrywerskapreis doen?';

  @override
  String get coAuthors => 'Mede-outeurs';

  @override
  String get addCoAuthor => 'Voeg by';

  @override
  String get noCoAuthorsYet => 'Nog geen mede-outeurs nie.';

  @override
  String get searchUserHint => 'Soek met gebruikersnaam...';

  @override
  String get coAuthorInviteTitle => 'Mede-outeur uitnodiging';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName het jou as mede-outeur by die storie \'$senderName\' gevoeg!';
  }

  @override
  String get unnamedStory => 'Naamlose storie';

  @override
  String get anonymousWriter => '’n Skrywer';

  @override
  String currentlyEditing(String name) {
    return 'Redigeer tans: $name';
  }

  @override
  String get unnamedCoAuthor => 'Mede-outeur';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Ons beveel aan om ten minste 3 hoofstukke vry te laat vir Codex Originals. As lesers die eerste hoofstukke geniet, sal hulle die res van die storie wil koop.';

  @override
  String get swipeUpForNextCody => 'Swiep op vir volgende Cody\'s';

  @override
  String get featuresSection => 'KENMERKE';

  @override
  String get codexWrapped => 'Kodeks toegedraai';

  @override
  String get codexWrappedDesc => 'Jou jaarlikse leesopsomming';

  @override
  String get readingChallenges => 'Leesuitdagings';

  @override
  String get readingChallengesDesc => 'Stel jou leesdoelwitte';

  @override
  String get writingStreak => 'Skryfstreep';

  @override
  String get writingStreakDesc => 'Volg jou daaglikse skryfgewoonte';

  @override
  String get bookClubs => 'Boekklubs';

  @override
  String get bookClubsDesc => 'Lees en bespreek saam';

  @override
  String get writingMarathon => 'Skryfmarathon';

  @override
  String get writingMarathonDesc => 'NaNoWriMo-styl gebeure';

  @override
  String get wrappedLoading => 'Som jou jaar op...';

  @override
  String get wrappedNoData => 'Nog nie genoeg data nie';

  @override
  String get wrappedNoDataDesc =>
      'Hou aan lees en skryf om jou Codex Wrapped te ontsluit!';

  @override
  String get wrappedSwipe => 'Swiep';

  @override
  String wrappedYourYear(int year) {
    return '$year was jou jaar!';
  }

  @override
  String get wrappedStoriesRead => 'stories gelees';

  @override
  String get wrappedTopGenre => 'Top Genre';

  @override
  String get wrappedTopGenreDesc => 'Die genre wat jou hart gesteel het';

  @override
  String get wrappedReadingTime => 'Totale leestyd';

  @override
  String get wrappedReadingTimeDesc => 'ure spandeer om in stories te duik';

  @override
  String get wrappedWordsRead => 'Woordmarathon';

  @override
  String get wrappedWordsReadDesc => 'woorde gelees';

  @override
  String get wrappedWriterSoul => 'Skrywersiel';

  @override
  String get wrappedWriterSoulDesc => 'woorde geskryf';

  @override
  String wrappedPercentile(int percentile) {
    return 'Jy is in die top $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Onder Codex-lesers';

  @override
  String get wrappedLongestStreak => 'Langste streep';

  @override
  String get wrappedLongestStreakDesc => 'opeenvolgende skryfdae — wonderlik!';

  @override
  String get quizTitle => 'Watter karakter is jy?';

  @override
  String get quizDesc => 'Neem die persoonlikheidsvasvra!';

  @override
  String get quizYouAre => 'Jy is...';

  @override
  String quizShareText(String name) {
    return 'Ek het $name! Watter karakter is jy? #Kodeks';
  }

  @override
  String get quizChatBtn => 'Gesels';

  @override
  String get quoteStudioTitle => 'Kwotasie Kaart';

  @override
  String get quoteStudioShareBtn => 'Deel';

  @override
  String get quoteCardTitle => 'Kwotasie Kaart';

  @override
  String get quoteShare => 'Deel';

  @override
  String get challengesTitle => 'Leesuitdagings';

  @override
  String get challengesEmpty => 'Nog geen doelwitte gestel nie';

  @override
  String get challengesEmptyDesc =>
      'Stel leesdoelwitte om jou motivering ’n hupstoot te gee!';

  @override
  String get challengesAddGoal => 'Voeg doel by';

  @override
  String get challengesPickGoal => 'Kies \'n doelwit';

  @override
  String get challengesSetTarget => 'Stel jou teiken';

  @override
  String challengesGoalSet(int target) {
    return 'Doelwit gestel: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Leesdoelwit';
  }

  @override
  String get challengeGenreExplorer => 'Genre Explorer';

  @override
  String get challengeNewAuthors => 'Nuwe skrywer Ontdekking';

  @override
  String get challengeReadingMarathon => 'Leesmarathon';

  @override
  String get challengeChapterHunter => 'Hoofstuk Jagter';

  @override
  String get streakTitle => 'Skryfstreep';

  @override
  String get streakDaysInRow => 'dae in \'n ry';

  @override
  String streakLongest(int days) {
    return 'Langste: $days dae';
  }

  @override
  String get streakCalendar => 'Skryf kalender';

  @override
  String get streakDailyGoal => 'Daaglikse doelwit';

  @override
  String get streakRecordStreak => 'Rekord Streak';

  @override
  String get streakFreezing => 'Streek vries!';

  @override
  String get streakFreezingDesc =>
      'Jy het nie vandag geskryf nie. Red jou streep vir 10 munte!';

  @override
  String get streakRescue => 'Redding';

  @override
  String get streakRescued => 'Streek gered! 🔥';

  @override
  String get streakNotEnoughCoins => 'Nie genoeg munte nie';

  @override
  String get streakLessLabel => 'Minder';

  @override
  String get streakMoreLabel => 'Meer';

  @override
  String get streakWords => 'Woorde';

  @override
  String get bookClubTitle => 'Boekklubs';

  @override
  String get bookClubDiscover => 'Ontdek';

  @override
  String get bookClubMine => 'My klubs';

  @override
  String get bookClubCreate => 'Skep klub';

  @override
  String get bookClubJoin => 'Sluit aan';

  @override
  String get bookClubJoined => 'Aangesluit by die klub! 🎉';

  @override
  String get bookClubCreated => 'Klub geskep! 🎉';

  @override
  String get bookClubNoClubs => 'Nog geen klubs nie. Skep die eerste een!';

  @override
  String get bookClubNoJoined => 'Jy het nog nie by enige klubs aangesluit nie';

  @override
  String get bookClubName => 'Klub Naam';

  @override
  String get bookClubDescription => 'Beskrywing';

  @override
  String get bookClubStoryId => 'Storie-ID (opsioneel)';

  @override
  String bookClubMembers(int count) {
    return '$count lede';
  }

  @override
  String get liveReadingTitle => 'Lewendige lees';

  @override
  String get liveLabel => 'LEEF';

  @override
  String get liveListeners => 'luisteraars';

  @override
  String get liveYouAreReading => 'Jy lees';

  @override
  String get liveYouAreListening => 'Luister';

  @override
  String get liveReading => 'Jy lees';

  @override
  String get liveListening => 'Luister';

  @override
  String get liveWriteMsg => 'Skryf \'n boodskap...';

  @override
  String get liveChatHint => 'Tik \'n boodskap...';

  @override
  String get liveSessionEnded => 'Sessie geëindig';

  @override
  String get betaReaderTitle => 'Kies Beta-lesers';

  @override
  String get betaReaderInfo =>
      'Geselekteerde lesers kan die hoofstuk lees en daarop kommentaar lewer voordat dit gepubliseer word. Jy kan tot 5 mense kies.';

  @override
  String betaReaderSend(int count) {
    return 'Stuur ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Gestuur aan $count beta-lesers! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Geen volgers gevind nie';

  @override
  String get betaInviteTitle => '📝 Beta-leesuitnodiging';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Jy is genooi om \"$storyTitle\" te lees - $storyTitle voordat dit gepubliseer word!';
  }

  @override
  String get marathonTitle => 'Skryfmarathon';

  @override
  String get marathonStyle => 'NaNoWriMo-styl';

  @override
  String get marathonActiveEvents => 'Aktiewe gebeurtenisse';

  @override
  String get marathonLeaderboard => '🏆 Ranglys';

  @override
  String get marathonNoEvents =>
      'Geen aktiewe gebeurtenisse op die oomblik nie';

  @override
  String get marathonComingSoon => 'Groot marathon begin in November!';

  @override
  String get marathonJoin => 'Sluit aan';

  @override
  String marathonTargetWords(int target) {
    return 'Teiken: $target woorde';
  }

  @override
  String get marathonJoined => 'Jy het by die marathon aangesluit! ✍️';

  @override
  String get marathonWords => 'woorde';

  @override
  String marathonTarget(int count) {
    return 'Teiken: $count woorde';
  }

  @override
  String marathonWordCount(int count) {
    return '$count woorde';
  }

  @override
  String get giftChapterTitle => '🎁 Episode geskenk!';

  @override
  String get giftChapterPrice => 'Vir 5 munte';

  @override
  String get giftSearchUser => 'Soek gebruiker...';

  @override
  String get giftSendBtn => 'Stuur 🎁';

  @override
  String get giftNotEnoughCoins => 'Nie genoeg munte nie';

  @override
  String get giftAlreadyOwned =>
      'Hierdie gebruiker besit reeds hierdie hoofstuk';

  @override
  String get giftNotifTitle => '🎁 Hoofstukgeskenk!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender het vir jou die hoofstuk \"$sender\" geskenk!';
  }

  @override
  String get audioComments => 'Oudio-opmerkings';

  @override
  String get audioCommentsRecord => 'Rekord';

  @override
  String get audioCommentsStop => 'Stop';

  @override
  String get audioCommentsEmpty =>
      'Nog geen oudio-opmerkings nie. Wees die eerste! 🎙️';

  @override
  String get audioCommentAdded => 'Oudio-opmerking bygevoeg!';

  @override
  String get spoilerLabel => '⚠️ Bederf — Tik om te onthul';

  @override
  String purchaseBuyAll(int price) {
    return 'Koop alles ($price munte)';
  }

  @override
  String get purchaseBuyAllDesc => 'Ontsluit alle hoofstukke gelyktydig';

  @override
  String get purchaseBuyAllTitle => 'Koop alle hoofstukke';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Ontsluit alle hoofstukke vir $price-munte? (20% afslag!)';
  }

  @override
  String get purchaseBuyBtn => 'KOOP';

  @override
  String get purchaseSuccess => 'Alle hoofstukke ontsluit! 🎉';

  @override
  String get pdfExportTitle => 'Laai af as PDF';

  @override
  String get pdfExportDesc => 'Lees die storie vanlyn';

  @override
  String get pdfGenerating => 'Genereer tans PDF...';

  @override
  String get pdfGenerateError => 'Kon nie PDF genereer nie';

  @override
  String get voiceMappingTitle => 'Stemkartering';

  @override
  String get voiceMappingSave => 'Stoor';

  @override
  String get voiceMappingInfo =>
      'Kies \'n ander stem vir elke karakter. Tydens TTS-lees sal dialoë met die gekarteerde stem gelees word.';

  @override
  String get voiceMappingSaved => 'Stemkaarte gestoor! 🎙️';

  @override
  String get voiceMappingNarrator => 'Verteller';

  @override
  String get fanficLabel => 'Aanhangerfiksie';

  @override
  String get fanficOriginalStory => 'Oorspronklike storie';

  @override
  String get fanficBadge => 'FAN-FIKSIE';

  @override
  String get fanficCreateLabel => 'Is dit \'n aanhangerfiksie?';

  @override
  String get fanficSelectOriginal => 'Kies die oorspronklike storie';

  @override
  String get storyViews => 'Uitsigte';

  @override
  String get storyLikes => 'Hou van';

  @override
  String get storyStatus => 'Status';

  @override
  String get storyCompleted => 'Voltooi';

  @override
  String get storyOngoing => 'Deurlopend';

  @override
  String get storyCopyright => 'Kopiereg';

  @override
  String get storyAllRightsReserved => 'Alle regte voorbehou';

  @override
  String get storyTargetAudience => 'Teikengehoor';

  @override
  String get storyGeneral => 'Algemeen';

  @override
  String storyChapter(int num) {
    return 'Hoofstuk $num';
  }

  @override
  String get settingsLibrary => 'Biblioteek';

  @override
  String get editorPicksManagement => 'Editor\'s Picks Management';

  @override
  String get editorPicksAddList => 'Voeg lys by';

  @override
  String get editorPicksCreateNew => 'Skep nuwe';

  @override
  String get editorPicksShowOnHome => 'Wys op Tuis';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Wanneer hierdie kenmerk af is, sal keuses nie op die tuisblad verskyn nie.';

  @override
  String get editorPicksNoneYet => 'Nog geen redakteur se keuses nie';

  @override
  String get editorPicksGetStarted =>
      'Begin met \"Voeg lys by\" of \"Skep nuwe\"';

  @override
  String get editorPicksUntitled => 'Titelloos';

  @override
  String get editorPicksUnknown => 'Onbekend';

  @override
  String editorPicksStoryCount(int count) {
    return '$count stories';
  }

  @override
  String get editorPicksDeactivate => 'Deaktiveer';

  @override
  String get editorPicksActivate => 'Aktiveer';

  @override
  String get editorPicksChangePriority => 'Verander prioriteit';

  @override
  String get editorPicksEdit => 'Wysig';

  @override
  String get editorPicksDeleteLabel => 'Vee uit';

  @override
  String get editorPicksPriorityHint => 'Prioriteit (hoër = bo)';

  @override
  String get editorPicksCancel => 'KANSELLEER';

  @override
  String get editorPicksSave => 'SPAAR';

  @override
  String get editorPicksDeleteTitle => 'Vee Pick uit';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" sal uitgevee word. Is jy seker?';
  }

  @override
  String get editorPicksDeleteButton => 'SKEE';

  @override
  String get editorPicksImportPublicLists => 'Voer publieke lyste in';

  @override
  String get editorPicksNoPublicLists => 'Geen publieke leeslyste gevind nie';

  @override
  String get editorPicksUnnamed => 'Naamloos';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator stories';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" by redakteur se keuses gevoeg!';
  }

  @override
  String get editorPicksDefaultCurator => 'Codex-redakteurs';

  @override
  String get editorPicksNewPickTitle => 'Nuwe redakteur se keuse';

  @override
  String get editorPicksTitleLabel => 'Titel';

  @override
  String get editorPicksTitleHint => 'Vir reënerige dae...';

  @override
  String get editorPicksCuratorLabel => 'Redakteur Naam';

  @override
  String get editorPicksCoverUrlLabel => 'Dek-URL (opsioneel)';

  @override
  String get editorPicksTagsLabel => 'Merkers (komma-geskei)';

  @override
  String get editorPicksTagsHint => 'romanties, avontuur';

  @override
  String get editorPicksCreateButton => 'SKEP';

  @override
  String get editorPicksCreatedSuccess => 'Nuwe keuse geskep!';

  @override
  String get editorPicksEditTitle => 'Wysig Kies';

  @override
  String get editorPicksCoverUrlShort => 'Dek-URL';

  @override
  String get editorPicksTagsShortLabel => 'Merkers (komma)';

  @override
  String get editorPicksUpdateButton => 'OPDATERING';

  @override
  String get editorPicksSectionTitle => 'Redakteur se keuses';

  @override
  String get storyDnaTitle => 'Jou storie DNA';

  @override
  String get storyDnaSubtitle => 'Jou leesgewoontes';

  @override
  String get writerStories => 'Stories';

  @override
  String get writerReads => 'Lees';

  @override
  String get writerFollowers => 'Volgelinge';

  @override
  String get searchInStories => 'Soek in stories...';

  @override
  String get collaboratorsTab => 'Medewerkers';

  @override
  String get quickActions => 'Vinnige aksies';

  @override
  String get previewAction => 'Voorskou';

  @override
  String get finishAction => 'Voltooi';

  @override
  String get continueAction => 'Gaan voort';

  @override
  String get mapTab => 'Kaart';

  @override
  String get relationsTab => 'Verhoudings';

  @override
  String get detailedAnalysis => 'Gedetailleerde analise';

  @override
  String get analyticsSubtitle => 'Ontdek jou storieprestasie en gehoor.';

  @override
  String get editMetadata => 'Wysig metadata';

  @override
  String get markAsCompleted => 'Merk as voltooi';

  @override
  String get markAsOngoing => 'Merk as aan die gang';

  @override
  String get dangerZone => 'Gevaarsone';

  @override
  String get deleteStoryPermanently => 'Vee storie permanent uit';

  @override
  String get globalRanking => 'GLOBALE RANKING';

  @override
  String get newAudioChapterTitle => 'Nuwe oudiohoofstuk';

  @override
  String get untitledStory => 'Sonder titel';

  @override
  String get anAuthor => '\'n Skrywer';

  @override
  String get tapToContinue => 'Tik om voort te gaan';

  @override
  String get deleteDraft => 'Vee konsep uit';

  @override
  String get deleteDraftConfirm =>
      'Is jy seker jy wil hierdie konsep permanent uitvee?';

  @override
  String get deleteAction => 'Vee uit';

  @override
  String get analysisTab => 'Ontleding';

  @override
  String get notEnoughChaptersForAnalysis =>
      'Nie genoeg hoofstukke vir ontleding nie.';

  @override
  String get engagementScore => 'Betrokkenheidtelling';

  @override
  String get readingConsistency => 'Leeskonsekwentheid';

  @override
  String get chapterTransitionRate => 'Hoofstukoorgangskoers (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Bestuur intekening';

  @override
  String get mySubscribers => 'My intekenare';

  @override
  String get mySubscribersDesc => 'Bekyk jou intekenare';

  @override
  String get appearance => 'Voorkoms';

  @override
  String get mySubscriptionsTitle => 'My Subskripsies';

  @override
  String get webVersionBeta => 'WEBBEERGAWE (BETA)';

  @override
  String get webServer => 'Webbediener';

  @override
  String webServerRunning(String url) {
    return 'Loop: $url';
  }

  @override
  String get webServerDesc => 'Skryf jou stories vanaf jou rekenaarblaaier';

  @override
  String get addressCopied => 'Adres na knipbord gekopieer!';

  @override
  String get webVersionTitle => 'Codex Web weergawe';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'Codex-webweergawe is tans in beta en onder aktiewe ontwikkeling. Hierdie kenmerk is uitsluitlik beskikbaar vir skrywers wat die toepassing gebruik.';

  @override
  String get whyWebVersion => 'Waarom webweergawe?';

  @override
  String get webFeature1 =>
      'Skryf gemaklik op \'n groot skerm — gebruik jou rekenaar se wye skerm en volledige sleutelbord om jou stories baie doeltreffender te skryf.';

  @override
  String get webFeature2 =>
      'Kitsinchronisasie – alles wat jy op jou foon of web skryf, verskyn onmiddellik op die ander platform.';

  @override
  String get webFeature3 =>
      'Professionele skryfervaring - neem jou skrywerservaring na die volgende vlak met \'n wyer redigeerder, gevorderde nutsbalk en rekenaar-aangepaste koppelvlak.';

  @override
  String get connectionInfo => 'Verbinding inligting';

  @override
  String get connectionDesc =>
      'Maak die adres hierbo in jou rekenaar se blaaier oop. Jou foon en rekenaar moet op dieselfde Wi-Fi-netwerk wees.';

  @override
  String get betaWarning =>
      'Sommige kenmerke kan beperk word tydens beta, of onverwagte foute kan voorkom. Dit ondersteun 13 verskillende tale, maar daar kan vertalings ontbreek. Jou terugvoer is vir ons baie waardevol.';

  @override
  String get okButton => 'OK';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeLight => 'Lig';

  @override
  String get themeDark => 'Donker';

  @override
  String get themeSystem => 'Stelsel';

  @override
  String get chooseTheme => 'Kies tema';

  @override
  String get followDeviceSetting => 'Volg toestelinstelling';

  @override
  String get brightTheme => 'Helder tema';

  @override
  String get darkThemeDesc => 'Donker tema';

  @override
  String get wrappedTotalReadTime => 'Totale leestyd';

  @override
  String get wrappedReadHoursDesc => 'ure in stories geduik';

  @override
  String get wrappedWordMarathon => 'Woordmarathon';

  @override
  String get wrappedAuthorSoul => 'Skrywer Siel';

  @override
  String get wrappedWordsWrittenDesc => 'woorde geskryf';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Top $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Onder Codex-lesers';

  @override
  String wrappedStreakDays(int days) {
    return '$days dae';
  }

  @override
  String get wrappedStreakDesc => 'het agtereenvolgens geskryf - ongelooflik!';

  @override
  String get wrappedKeepExploring => 'Hou aan om te verken!';

  @override
  String get challengeYearlyBooksDesc =>
      'Hoeveel stories gaan jy vanjaar lees?';

  @override
  String get challengeMonthlyGenres => 'Genre Explorer';

  @override
  String get challengeMonthlyGenresDesc =>
      'Lees hierdie maand stories in verskillende genres';

  @override
  String get challengeNewAuthorsDesc => 'Ontdek vanjaar nuwe skrywers';

  @override
  String get challengeReadingHours => 'Leesmarathon';

  @override
  String get challengeReadingHoursDesc => 'Hoeveel uur gaan jy vanjaar lees?';

  @override
  String get challengeChaptersRead => 'Hoofstuk Jagter';

  @override
  String get challengeChaptersReadDesc =>
      'Hoeveel hoofstukke gaan jy vanjaar klaarmaak?';

  @override
  String get challengeTypeTitle1 => 'Jaarlikse Leesdoelwit';

  @override
  String get challengeTypeTitle2 => 'Genre Explorer';

  @override
  String get challengeTypeTitle3 => 'Nuwe skrywer Ontdekking';

  @override
  String get challengeTypeTitle4 => 'Leesmarathon';

  @override
  String get challengeTypeTitle5 => 'Hoofstuk Jagter';

  @override
  String get challengeTypeDesc1 => 'stories lees';

  @override
  String get challengeTypeDesc2 => 'verskillende genres ontdek';

  @override
  String get challengeTypeDesc3 => 'nuwe skrywers ontdek';

  @override
  String get challengeTypeDesc4 => 'ure lees';

  @override
  String get challengeTypeDesc5 => 'voltooi hoofstukke';

  @override
  String get bookClubNotStarted => 'Nog nie begin nie';

  @override
  String get bookClubDefaultName => 'Boekklub';

  @override
  String get bookClubWeek1 => 'Week 1';

  @override
  String get challengeDefault => 'uitdaging';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Tik tans …';

  @override
  String get startChatConversation =>
      'Stuur die eerste boodskap om die gesprek te begin.';

  @override
  String get chatBubblePost => 'Plaas';

  @override
  String get chatBubblePostNotFound => 'Pos nie gevind nie';

  @override
  String get chatBubbleAnonymous => 'Anoniem';

  @override
  String get chatBubbleStory => 'Storie';

  @override
  String get chatBubbleRead => 'Lees';

  @override
  String get errorLoadingContent => 'Kon nie inhoud laai nie.';

  @override
  String get newLikeTitle => 'Nuwe Like!';

  @override
  String chapterWithNumber(int number) {
    return 'Hoofstuk $number';
  }

  @override
  String get nextChapter => 'VOLGENDE HOOFSTUK';

  @override
  String get prevChapter => 'VORIGE HOOFSTUK';

  @override
  String get shareSelectedText => 'Deel geselekteerde teks';

  @override
  String get selectTextFirst => 'Kies eers teks';

  @override
  String get shareAsDiscussionDescription =>
      'Deel as \'n plasing in besprekings';

  @override
  String get shareStoryToFriendDescription =>
      'Stuur die storie as \'n boodskap';

  @override
  String get selectTextToShare => 'Kies teks om te deel';

  @override
  String get autoArrange => 'Outo-reël';

  @override
  String get factionPowerInfluence => 'Mag- en Invloedwaardes';

  @override
  String get factionPower => 'Krag';

  @override
  String get factionInfluence => 'Invloed';

  @override
  String get factionLeader => 'Faksieleier';

  @override
  String get factionLeaderRole => 'Leier';

  @override
  String get factionNoLeaderSelected => 'Geen leier gekies nie';

  @override
  String get factionNoLeader => 'Geen Leier nie';

  @override
  String get factionNoMembers => 'Daar is nog geen lede in hierdie faksie nie.';

  @override
  String factionPowerPercent(String value) {
    return 'Faksiekrag: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Invloed: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Leier: $name';
  }

  @override
  String get factionPowerLabel => 'Krag';

  @override
  String get factionInfluenceLabel => 'Invloed';

  @override
  String get timelineDateLabel => 'Datum / Tyd';

  @override
  String get mapLoadError => 'Kaart kon nie gelaai word nie (CORS / netwerk)';

  @override
  String get mapCartographyPanel => 'KARTOGRAFIE-PANEEL';

  @override
  String get mapAllLocations => 'Alle liggings';

  @override
  String get mapNoLocationsFound => 'Geen liggings gevind nie.';

  @override
  String get mapPinLocationType => 'Ligging Tipe';

  @override
  String get mapPinDefault => 'Standaardpunt';

  @override
  String get mapPinCastle => 'Kasteel / Vesting';

  @override
  String get mapPinCity => 'Stad / Nedersetting';

  @override
  String get mapPinForest => 'Bos / Streek';

  @override
  String get mapPinDungeon => 'Kerker / Kelder';

  @override
  String get mapPinTemple => 'Tempel / Heilige Gebied';

  @override
  String get relationTreeView => 'Stamboom';

  @override
  String get relationNetworkView => 'Verhoudingsnetwerk';

  @override
  String generationLevel(int level) {
    return 'Generasie $level';
  }

  @override
  String get spouse => 'Eggenoot';

  @override
  String get siblings => 'Broers en susters';

  @override
  String get descendants => 'Afstammelinge';

  @override
  String get ancestors => 'Voorvaders';

  @override
  String get familyTreeTab => 'Stamboom';

  @override
  String get moreFamilyTrees => 'Meer';

  @override
  String get createFamilyTree => 'Skep familieboom';

  @override
  String get familyTreeName => 'Familienaam';

  @override
  String get familyTreeNameHint => 'bv. Crawley Familie';

  @override
  String get addFamilyMember => 'Voeg lid by';

  @override
  String get editFamilyMember => 'Wysig lid';

  @override
  String get memberName => 'Naam';

  @override
  String get memberNameHint => 'Voer persoon se naam in';

  @override
  String get relatedTo => 'Verwant aan';

  @override
  String get relationLabelTitle => 'Verhouding';

  @override
  String get relationLabelHint => 'bv. Seun, Dogter, Eggenoot, Kleinkind...';

  @override
  String get familyFounder => 'Familie stigter';

  @override
  String get noFamilyTreesYet => 'Geen stambome is nog geskep nie.';

  @override
  String get noMembersYet =>
      'Nog geen lede in hierdie boom nie.\nBegin deur die stigter by te voeg.';

  @override
  String get deleteFamilyTree => 'Vee familieboom uit';

  @override
  String get deleteMember => 'Verwyder lid';

  @override
  String get familyTreeDeleteConfirm =>
      'Is jy seker jy wil hierdie stamboom en al sy lede uitvee?';

  @override
  String get memberDeleteConfirm => 'Is jy seker jy wil hierdie lid uitvee?';

  @override
  String get familyTreeCreated => 'Stamboom geskep.';

  @override
  String get selectNone => 'Geen (wortelvoorouer)';

  @override
  String get founderLabel => 'Stigter';

  @override
  String get swipeUpDiscover => 'Swiep op om te ontdek';

  @override
  String get postSaved => 'Plasing gestoor!';

  @override
  String get postUnsaved => 'Plasing verwyder uit gestoor.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Daaglikse swiep links: $count';
  }

  @override
  String get matchEveryone => 'Almal';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Gedeelde belangstelling: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Gedeelde fiksie-smaak ✍️';

  @override
  String get authorCompatibility => 'Skrywerversoenbaarheid ✨';

  @override
  String get itsAMatch => 'DIS \'N WEDSTRYD! 🎉';

  @override
  String get icebreakerPrompt =>
      'Ysbreker: Vra hulle:\n\"Wat inspireer jou die meeste wanneer jy skryf?\" ✍️';

  @override
  String get addBook => 'Voeg boek by';

  @override
  String get matchProfilePreviewReason => 'Profielvoorskou ✨';

  @override
  String get profileDefaultName => 'Naam';

  @override
  String get genrePsychology => 'Sielkunde';

  @override
  String get genrePersonalGrowth => 'Persoonlike Groei';

  @override
  String get focusModeTitle => 'Fokusmodus (Pomodoro)';

  @override
  String get focusModeTooltip => 'Fokusmodus (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Stel jou leestyd in en bly gefokus. Jy sal 25 XP verdien wanneer die tyd om is!';

  @override
  String get focusModeComplete =>
      'Jy het Fokusmodus suksesvol voltooi! Jy het 25 XP verdien.';

  @override
  String get focusModeCongrats => 'Baie geluk!';

  @override
  String get focusModeClose => 'Maak toe';

  @override
  String get focusModePause => 'Pouse';

  @override
  String get focusModeResume => 'Hervat';

  @override
  String get focusModeStop => 'Stop';

  @override
  String get focusModeTestLabel => '10 sek (toetsmodus)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Min';
  }

  @override
  String get messagesTab => 'Boodskappe';

  @override
  String get newDiscussion => 'NUWE BESPREKING';

  @override
  String get filters => 'FILTERS';

  @override
  String get allPosts => 'Alle plasings';

  @override
  String get popularTopics => 'Gewilde Onderwerpe';

  @override
  String get myPosts => 'My plasings';

  @override
  String get communityFeed => 'Gemeenskapsvoer';

  @override
  String get searchDiscussionsHint => 'Soek besprekings...';

  @override
  String get popupAnnouncements => 'Opspringaankondigings';

  @override
  String get popupAnnouncementsDesc =>
      'Bestuur gepasmaakte aankondiging-opspringers wat aan gebruikers vertoon word tydens program- en webbekendstelling.';

  @override
  String get newPopupAnnouncement => 'Nuwe opspringaankondiging';

  @override
  String get editPopupAnnouncement => 'Wysig aankondiging';

  @override
  String get popupTitle => 'Aankondiging Titel';

  @override
  String get popupMessage => 'Aankondiging Boodskap';

  @override
  String get popupImageUrl => 'Banierprent-URL (opsioneel)';

  @override
  String get popupButtonText => 'Knoppie teks';

  @override
  String get popupActionUrl => 'Aksieskakel (URL – opsioneel)';

  @override
  String get popupActiveDays => 'Vertoon Duur';

  @override
  String get popupPlatform => 'Teikenplatform';

  @override
  String get popupAllPlatforms => 'Alle platforms';

  @override
  String get popupOnlyMobile => 'Slegs selfoon';

  @override
  String get popupOnlyWeb => 'Slegs Web';

  @override
  String get popupPublishNow => 'Publiseer nou';

  @override
  String get popupAutoTranslateAll => 'Vertaal na alle tale';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Suksesvol outomaties vertaal in 13 tale! Gaan die oortjies na om te hersien.';

  @override
  String get popupPreview => 'Voorskou';

  @override
  String get popupPreviewMode => 'Voorskoumodus (Admin toets)';

  @override
  String get popupStatistics => 'Statistiek';

  @override
  String get popupViews => 'Uitsigte';

  @override
  String get popupClicks => 'Klik';

  @override
  String get popupCtr => 'Deurkliktempo (CTR)';

  @override
  String get popupRemainingDays => 'Oorblywende duur';

  @override
  String get popupUnlimited => 'Onbeperk / Onbepaald';

  @override
  String get popupResetStats => 'Stel statistieke terug';

  @override
  String get popupDeleteConfirm =>
      'Is jy seker jy wil hierdie aankondiging uitvee?';

  @override
  String get popupResetStatsConfirm =>
      'Is jy seker jy wil statistiese tellers terugstel?';

  @override
  String get popupNoAnnouncements =>
      'Geen opspring-aankondigings is nog bygevoeg nie.';

  @override
  String get popupInspectNow => 'Inspekteer nou';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Om op die skrywer in te teken en toegang tot premium-inhoud te kry, gebruik asseblief die Codex-selfoontoepassing.';

  @override
  String get subscriptionRequiredNotice =>
      'Intekenaansoek is nie goedgekeur of aktief nie.';

  @override
  String get directMessages => 'Direkte boodskappe';

  @override
  String get selectChatToStart =>
      'Kies \'n gesprek uit die lys om te begin klets.';

  @override
  String get searchChats => 'Soek kletse of gebruikers...';

  @override
  String get typeYourMessage => 'Tik \'n boodskap...';

  @override
  String get onlineNow => 'Aanlyn';

  @override
  String get adminPortal => 'Codex Admin Portaal';

  @override
  String get adminPortalSubtitle =>
      'Volledige stelsel-, inhoud- en gebruikersbestuursentrum';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Vee storie uit';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Dit stuur emoji-blommekennisgewings volgens die gebruikers se toesteltaal.';

  @override
  String get profilBasariylaTamamlandi => 'Profiel suksesvol voltooi!';

  @override
  String get yetkisizErisim => '⛔ ONGEMAGTIGDE TOEGANG';

  @override
  String get yeniHikayeBaslat => 'Begin nuwe storie';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Groot prent wat boaan jou profiel sal verskyn. Aanbeveel: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Kennisgewing gestuur om gebruiker te tel!';

  @override
  String get buHikayeYetiskinIcerik => 'Hierdie storie bevat volwasse inhoud.';

  @override
  String get gider => 'UITGAWE';

  @override
  String get dugumKaydedildi => 'Die nodus is gestoor.';

  @override
  String get str1Bolum => '1 episode';

  @override
  String get yeniBolumYaz => 'Skryf \'n nuwe hoofstuk';

  @override
  String get hikayeYayinlansinMi => 'Publiseer die storie?';

  @override
  String get kanalBulunamadi => 'Kanaal nie gevind nie.';

  @override
  String get str7Gun1Hafta => '7 dae (1 week)';

  @override
  String get hataNexterror => 'Fout: volgende.fout';

  @override
  String get paraKazanmaSatinAlma =>
      'Geld verdien, aankope en verantwoordelikhede';

  @override
  String get istatistiklerSifirlandi => 'Statistiek is teruggestel.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Nog geen opmerkings nie.\\nWees die eerste om kommentaar te lewer!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Handvry slim blaai';

  @override
  String get bolumBasligiYazin => 'Skryf \'n afdelingtitel...';

  @override
  String get hikayeyiSil1 => 'VEE STORIE uit';

  @override
  String get bosBolumEkle => 'Voeg leë afdeling by';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Jy kan nie geskenke aan jou eie storie stuur nie!';

  @override
  String get ortalamaOkumaSuresi => 'GEMIDDELDE LEESTYD';

  @override
  String get kapakFotografiGuncellendi => 'Voorbladfoto opgedateer!';

  @override
  String get buHikayeIcinHediye =>
      'Die geskenkstuurfunksie is nie aktief vir hierdie storie nie.';

  @override
  String get henuzTartismaBulunmuyor => 'Daar is nog geen besprekings nie.';

  @override
  String get girisYapmalisiniz => 'Jy moet aanmeld.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Die towenaar het jou avontuur voorberei!';

  @override
  String get magazaUrunIdSku => 'Winkelproduk-ID (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'STUUR KENNISGEWING AAN ALLE GEBRUIKERS';

  @override
  String get bolumleriYonet => 'Bestuur afdelings';

  @override
  String get girisYapmanizGerekiyor => 'Jy moet aanmeld';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Soos jy nodusse byvoeg, sal die padkaart outomaties geskep word.';

  @override
  String get islemYapiliyor => 'Transaksie aan die gang...';

  @override
  String get ulkeDagilimi => '🌍 LAND VERSPREIDING';

  @override
  String get tarihformatdatedata => 'DATUM: _formaatDatum(data[';

  @override
  String get metinKopyalandi => 'Teks gekopieer';

  @override
  String get secenekI1Orn => 'Opsie i + 1 (Bv: Skuif links)';

  @override
  String get profilFotografi => 'Profielfoto';

  @override
  String get sonGuncellenen => 'Laas opgedateer';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'Die oudiolêer is suksesvol opgelaai.';

  @override
  String get buyut => 'vergroot';

  @override
  String get hikayeBasariylaSilindi => 'Die storie is suksesvol uitgevee.';

  @override
  String get henuzKullaniciDilVerisi =>
      'Daar is nog geen gebruikerstaaldata nie.';

  @override
  String get codexYoneticiKonsolu => 'Codex Admin Console';

  @override
  String get str30Gun1Ay => '30 dae (1 maand)';

  @override
  String get sesEsleme => 'Stempassing';

  @override
  String get pleaseSelectAChannel => 'Kies asseblief \'n kanaalprent';

  @override
  String get coinMiktari => 'MUNTBEDRAG';

  @override
  String get siralamayiGuncelle => 'Dateer rangorde op';

  @override
  String get str2026CodexTumHaklari => '© 2026 Codex. Alle regte voorbehou.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Jou stem is suksesvol geregistreer! Die lot van die verhaal word bepaal.';

  @override
  String get gelir => 'INKOMSTE';

  @override
  String get birMesajYazinGondermek =>
      'Tik \'n boodskap... (Enter om te stuur, Shift+Enter vir nuwe reël)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Bestuur jou rekeningsekuriteit en gebruikervoorkeure.';

  @override
  String get profilFotografiGuncellendi => 'Profielfoto opgedateer!';

  @override
  String get profiliGor => 'Sien Profiel';

  @override
  String get gelismisOzellikler => 'GEVORDERDE KENMERKE';

  @override
  String get sekmeBulunamadi => 'Oortjie nie gevind nie';

  @override
  String get appleGirisHatasiE => 'Apple aanmeldfout: e';

  @override
  String get profiliGoruntule => 'Bekyk profiel';

  @override
  String get detayIcinTikla => 'Klik vir besonderhede';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Skakel KI-kenmerke aan/af vir alle gebruikers.';

  @override
  String get str1BuradanBasla => '1. BEGIN HIER';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Is jy seker jy wil by jou rekening afmeld?';

  @override
  String get ornekAlintiEkle => '🎲 Voeg voorbeeldkwotasie by';

  @override
  String get str3Gun => '3 Dae';

  @override
  String get hikayeDallanmaHaritasi => 'Storievertakkingskaart';

  @override
  String get enCokOkunan10 => 'Top 10 mees gelese stories';

  @override
  String get yazarVeyaKullaniciAra => 'Soek vir skrywer of gebruiker...';

  @override
  String get buyuMaceraOkulVe =>
      'Magie, avontuur, skool en meesleurende heelalle';

  @override
  String get ornCodex32Buyuk => 'Bv: Codex 3.2 Groot opdatering!';

  @override
  String get yeniBolumOlusturVe => 'Skep en monteer nuwe partisie';

  @override
  String get otomatikTaslakOlusturur => 'Skep outomaties konsepte';

  @override
  String get yorumunuzuYazin => 'Skryf jou kommentaar...';

  @override
  String get lutfenBirHikayeSecin => 'Kies asseblief \'n storie.';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'Publiseer as \'n betaalde storie';

  @override
  String get degistir => 'Verander';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Kennisgewing gestuur om gebruiker te tel in tale[geselekteerde taal]!';

  @override
  String get oynatilacakDosyaBulunamadi => 'Geen lêers gevind om te speel nie';

  @override
  String get yoneticiPaneliniAc => 'Maak Admin Panel oop';

  @override
  String get siralama => 'Reëling';

  @override
  String get henuzMesajinizYok => 'Jy het nog geen boodskappe nie';

  @override
  String get str10801620Onerilir => '1080×1620 aanbeveel';

  @override
  String get okumaHizi => 'Leesspoed';

  @override
  String get lutfenEnAzBir =>
      'Vul asseblief die titel en aankondigingsteks in ten minste een taal in.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Verwysingskakel (URL – algemeen vir alle tale)';

  @override
  String get str14Gun2Hafta => '14 dae (2 weke)';

  @override
  String get str10Bolum => '10 episodes';

  @override
  String get henuzCinsiyetVerisiBulunmuyor =>
      'Daar is nog geen geslagsdata nie.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Platformreëls, gebruiksvoorwaardes en privaatheidsbeleide.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Omsendbrief avatar wat in jou stories en opmerkings sal verskyn.';

  @override
  String get sehirDagilimi => '🏙️ STADSVERSPREIDING';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Stuur kennisgewing aan alle gebruikers.';

  @override
  String get tumHayaletVerileriSiler =>
      'Vee alle spookdata uit en sinkroniseer die tellers met regte data.';

  @override
  String get altin => 'Goud';

  @override
  String get enCokBegenilen => 'Die meeste gelaaik';

  @override
  String get magazaUrunId => 'WINKEL PRODUK ID';

  @override
  String get enFazla2Secenek => 'Maksimum 2 opsies';

  @override
  String get kisaBirAltNot => 'Jy kan \'n kort voetnoot of konteks byvoeg.';

  @override
  String get kapakResmiSec => 'Kies Omslagprent';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Aankondigingsteks wat aan gebruikers gewys moet word...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Is jy seker jy wil hierdie afdeling uitvee? Hierdie handeling kan nie ontdoen word nie.';

  @override
  String get nasilYapilir => 'Hoe om?';

  @override
  String get dileOzelBildirim => 'TAAL SPESIFIEKE KENNISGEWING';

  @override
  String get fotografYuklenemediE => 'Kon nie foto laai nie: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Nuwe afdeling geskep en gekoppel: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Geen boodskappe is nog na die kanaal gestuur nie.';

  @override
  String get ozelBirArkaPlan =>
      'Laai \'n pasgemaakte agtergrondfoto op of pas kleurgradiënte aan.';

  @override
  String get yeniDuyuru => 'NUWE AANKONDIGING';

  @override
  String get str90Gun3Ay => '90 dae (3 maande)';

  @override
  String get duyuruSilindi => 'Die aankondiging is uitgevee.';

  @override
  String get hataSnapshoterror => 'Fout: snapshot.error';

  @override
  String get yorumGonderilemedi => 'Opmerking kon nie gestuur word nie.';

  @override
  String get duyuruyuSil => 'Vee aankondiging uit';

  @override
  String get buHikayeyeIlkYorumu =>
      'Wees die eerste om kommentaar te lewer op hierdie storie!';

  @override
  String get ilkBolumuYaz => 'Skryf die eerste hoofstuk';

  @override
  String get gelismisDuzenleyici => 'Gevorderde redakteur';

  @override
  String get bildirimIcerigi => 'Kennisgewing inhoud';

  @override
  String get bolumBasligi => 'Afdeling titel...';

  @override
  String get buHikayeninTelifHaklari =>
      'Die kopiereg van hierdie storie behoort aan my.';

  @override
  String get coinMiktari1 => 'Hoeveelheid munte';

  @override
  String get sesEslemeleriKaydedildi => 'Stem wedstryde opgeneem!';

  @override
  String get str3YazarNotuAciklama =>
      '3. Skrywer se nota/beskrywing (opsioneel)';

  @override
  String get kirpBaslangic => 'Trim Begin';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Verdien geld uit jou werke, verhoog jou skrywerstatus en neem deel aan geleenthede.';

  @override
  String get enCokOkunan => 'Mees gelees';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Meertalige opwip-aankondiging suksesvol gepubliseer!';

  @override
  String get sesliOkumaTts => 'Hardop lees (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (currencySym)';

  @override
  String get onizleTest => 'Voorskou (toets)';

  @override
  String get ceviriHatasiE => 'Vertaalfout: e';

  @override
  String get hataE => 'Fout: e';

  @override
  String get sesDosyasiSecilirkenHata => 'Kon nie oudiolêer kies nie: e';

  @override
  String get konumAlinamadiE => 'Kon nie ligging kry nie: e';

  @override
  String get kayitSirasiVerileriniOnarir => 'Herstelwerk stoor volgordedata.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Suksesvol aan alle gebruikers afgelewer.';

  @override
  String get anaSayfayaDon => 'Keer terug na Tuisblad';

  @override
  String get yeniSohbetBaslat => 'Begin nuwe klets';

  @override
  String get satis => 'VERKOPE';

  @override
  String get vazgec => 'Kanselleer';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Skryf \'n pittige sin of aanhaling wat die lesers se aandag sal trek.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Gradeer op vir \'n advertensievrye ervaring, eksklusiewe episodes en meer.';

  @override
  String get koleksiyonAdi => 'Versamelingnaam...';

  @override
  String get yeniYorum => 'Nuwe opmerking';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Jou storie sal sigbaar word vir lesers. Wil jy voortgaan?';

  @override
  String get kucult => 'verminder';

  @override
  String get sistemOnarildiResult => '✅ Stelsel herstel: resultaat[';

  @override
  String get topluSistemMesaji => 'Grootmaatstelselboodskap';

  @override
  String get str365Gun1Yil => '365 dae (1 jaar)';

  @override
  String get burasiHenuzBaglanmadi => 'Hierdie plek is nog nie verbind nie!';

  @override
  String get dileOzelTopluBildirim => 'Taalspesifieke grootmaatkennisgewing';

  @override
  String get mesajIcerigi => 'Boodskap inhoud';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Episodes waarna jy van meesterstemakteurs kan luister';

  @override
  String get ayarlarYakindaEklenecek =>
      'Instellings sal binnekort bygevoeg word';

  @override
  String get simdiYukselt => 'GRAAD NOU OP';

  @override
  String get yorumBegenisi => 'Kommentaar Hou van';

  @override
  String get oynatmaHatasiE => 'Afspeelfout: e';

  @override
  String get gorselAfisUrlIstege => 'Prent-/banier-URL (opsioneel – algemeen)';

  @override
  String get hemenBaslayalim => 'Kom ons begin nou!';

  @override
  String get gecersizGorselUrl => '⚠️ Ongeldige prent-URL';

  @override
  String get ileri => 'Vorentoe';

  @override
  String get gumus => 'Silwer';

  @override
  String get yazarlar => 'Skrywers';

  @override
  String get siteyeDon => 'Keer terug na werf';

  @override
  String get destekYaniti => 'Ondersteuningsreaksie';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'Deel aanhalings in die ontdekkingsvoer';

  @override
  String get str1HikayeBaglantisiIstege => '1. Storieskakel (opsioneel)';

  @override
  String get usernameStreakGunSeri =>
      '@gebruikersnaam • 🔥 streepdagreeks • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Maandeliks outomaties hernu';

  @override
  String get ornIncele => 'Bv: Resensie';

  @override
  String get yetiskinIcerik18 => 'Volwasse inhoud (18+)';

  @override
  String get yorumunuzGonderildi => 'Jou kommentaar is gestuur!';

  @override
  String get baskaBirHikayedenIlham => 'Geïnspireer deur \'n ander storie';

  @override
  String get baslikVeIcerikBos => 'Titel en inhoud kan nie leeg wees nie!';

  @override
  String get lutfenOnceBirDilde =>
      'Skryf asseblief eers titel en boodskap in een taal, en vertaal dan outomaties.';

  @override
  String get herkeseGonder => 'STUUR AAN ALMAL';

  @override
  String get kapakFotografi => 'Voorbladfoto';

  @override
  String get cikar => 'BELANG';

  @override
  String get henuzYasVerisiBulunmuyor => 'Daar is nog geen ouderdomsdata nie.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Titel (kLanguageNames[geselekteerdeLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'Voer asseblief \'n kwotasie of teisterteks in.';

  @override
  String get mesajiniz => 'Jou boodskap...';

  @override
  String get hataOlustuE => 'Fout het voorgekom: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Kennisgewings word gestuur...';

  @override
  String get yalnizcaCodex => 'Slegs Kodeks';

  @override
  String get toplulugunEnCokOkudugu =>
      'Die stories waaroor die gemeenskap die meeste lees en praat';

  @override
  String get ortakliktanCikar => 'Verlaat Vennootskap';

  @override
  String get bolumKaydedildi => 'Episode opgeneem';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Toegang tot stelseladministrasie-, modererings-, finansies- en vertoonhulpmiddels.';

  @override
  String get alintilandi => 'Aangehaal';

  @override
  String get dahaFazlaGor => 'Sien Meer';

  @override
  String get sihirbazlaBaslaGiris2 => 'Begin met Wizard (inleiding + 2 eindes)';

  @override
  String get str1Gun => '1 Dag';

  @override
  String get gorselGonder => 'Stuur beeld';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'DAAR IS GEEN HANGTENDE AANSOEKE AANSOEKE NIE.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Oudiostories en vertellings';

  @override
  String get bolumSilindi => 'Afdeling uitgevee';

  @override
  String get ornHarikaHaber => 'Bv: Goeie nuus! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Gee detail jou storie en deel dit met die wêreld';

  @override
  String get hikayeleriniKesfetYazVe => 'Ontdek, skryf en deel jou stories.';

  @override
  String get hikayeyiGoruntule => 'Bekyk storie';

  @override
  String get bildirimBasligi => 'Kennisgewing titel';

  @override
  String get ornYeniBolumYayinlandi =>
      'Bv: Die nuwe episode is vrygestel, lees dit nou! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Nuwe skitterende skrywers van die gemeenskap';

  @override
  String get silinecek => 'Sal uitgevee word';

  @override
  String get buPaneleErismekIcin =>
      'Jy moet aanmeld om toegang tot hierdie paneel te kry.';

  @override
  String get str2AlintiTeaserMetni => '2. Kwotasie & Teaser teks';

  @override
  String get henuzAktifOkurVerisi => 'Daar is nog geen aktiewe leserdata nie.';

  @override
  String get tirnakIcineAl => '❝ Sluit dit tussen aanhalingstekens in';

  @override
  String get ornBolum4 => 'Bv: Hoofstuk 4';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ Meertalige aankondiging opgedateer!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ tel gebruiker opgedateer, herstel ontbrekende profiel!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Versteekte pêrels met hoë tellings wat wag om ontdek te word';

  @override
  String get fiyat => 'PRYS (\\)';

  @override
  String get kirpBitisSil => 'Sny einde (vee uit)';

  @override
  String get kapsamliSistemOnarimi => 'Omvattende stelselherstel';

  @override
  String get romanVeyaOykuKurgusu => 'Skep \'n roman of kortverhaal';

  @override
  String get str4GorselDegradeTasarimi => '4. Visuele & Gradiëntontwerp';

  @override
  String get henuzBolumEklenmemis => 'Geen hoofstukke is nog bygevoeg nie.';

  @override
  String get lutfenBirAlintiVeya1 => 'Skryf asseblief \'n kwotasie of blurb.';

  @override
  String get teaserPaylas => 'Deel Teaser';

  @override
  String get monetizationAndResponsibilities =>
      'Geld verdien, aankope en verantwoordelikhede';

  @override
  String get voiceMappingsSaved => 'Stem wedstryde opgeneem!';

  @override
  String get storyLinkOptional => '1. Storieskakel (opsioneel)';

  @override
  String get quoteTeaserTextTitle => '2. Kwotasie & Teaser teks';

  @override
  String get writeCatchySentenceOrQuote =>
      'Skryf \'n pittige sin of aanhaling wat die lesers se aandag sal trek.';

  @override
  String get authorNoteOptional => '3. Skrywer se nota/beskrywing (opsioneel)';

  @override
  String get addShortNoteOrContext =>
      'Jy kan \'n kort voetnoot of konteks byvoeg.';

  @override
  String get imageAndGradientDesign => '4. Visuele & Gradiëntontwerp';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Laai \'n pasgemaakte agtergrondfoto op of pas kleurgradiënte aan.';

  @override
  String get copyrightBelongsToMe =>
      'Die kopiereg van hierdie storie behoort aan my.';

  @override
  String get matureContent18 => 'Volwasse inhoud (18+)';

  @override
  String get storyContainsMatureContent =>
      'Hierdie storie bevat volwasse inhoud.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Eksklusiewe reeks wat jy net op Codex kan lees';

  @override
  String get mostReadAndDiscussedStories =>
      'Die stories waaroor die gemeenskap die meeste lees en praat';

  @override
  String get top10ReadStories => 'Top 10 mees gelese stories';

  @override
  String get audioStoriesAndNarrations => '🎙️ Oudiostories en vertellings';

  @override
  String get episodesNarratedByMasters =>
      'Episodes waarna jy van meesterstemakteurs kan luister';

  @override
  String get magicAdventureSchoolUniverses =>
      'Magie, avontuur, skool en meesleurende heelalle';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Nuwe skitterende skrywers van die gemeenskap';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Versteekte pêrels met hoë tellings wat wag om ontdek te word';

  @override
  String get manageAccountSecurityPreferences =>
      'Bestuur jou rekeningsekuriteit en gebruikervoorkeure.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Verdien geld uit jou werke, verhoog jou skrywerstatus en neem deel aan geleenthede.';

  @override
  String get platformRulesTermsPrivacy =>
      'Platformreëls, gebruiksvoorwaardes en privaatheidsbeleide.';

  @override
  String get accessAdminToolsAndFinance =>
      'Toegang tot stelseladministrasie-, modererings-, finansies- en vertoonhulpmiddels.';

  @override
  String get startNewStory => 'Begin nuwe storie';

  @override
  String get createNovelOrStoryPlot => 'Skep \'n roman of kortverhaal';

  @override
  String get shareQuoteInExploreFeed =>
      'Deel aanhalings in die ontdekkingsvoer';

  @override
  String get supportReply => 'Ondersteuningsreaksie';

  @override
  String get invalidImageUrlWarning => '⚠️ Ongeldige prent-URL';

  @override
  String get incomeHeader => 'INKOMSTE';

  @override
  String get expenseHeader => 'GAAN';

  @override
  String get salesHeader => 'VERKOOP';

  @override
  String get bulkSystemMessage => 'Grootmaatstelselboodskap';

  @override
  String get sendsNotificationToAllUsers =>
      'Stuur kennisgewing aan alle gebruikers.';

  @override
  String get languageSpecificBulkNotification =>
      'Taalspesifieke grootmaatkennisgewing';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Dit stuur emoji-blommekennisgewings volgens die gebruikers se toesteltaal.';

  @override
  String get updateRankings => 'Dateer rangorde op';

  @override
  String get repairsRecordOrderData => 'Herstelwerk stoor volgordedata.';

  @override
  String get comprehensiveSystemRepair => 'Omvattende stelselherstel';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Vee alle spookdata uit en sinkroniseer die tellers met regte data.';

  @override
  String get coverPhotoLabel => 'Voorbladfoto';

  @override
  String get coverPhotoDesc =>
      'Groot prent wat boaan jou profiel sal verskyn. Aanbeveel: 1500x500px';

  @override
  String get profilePhotoLabel => 'Profielfoto';

  @override
  String get profilePhotoDesc =>
      'Omsendbrief avatar wat in jou stories en opmerkings sal verskyn.';

  @override
  String get silverTier => 'silwer';

  @override
  String get goldTier => 'goud';

  @override
  String get payAction => 'BETAAL';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Hierdie handeling kan nie ontdoen word nie. Jou storie, sy hoofstukke en karakters word heeltemal uitgevee.';

  @override
  String get sendAction => 'STUUR';

  @override
  String get quotedLabel => 'Aangehaal';

  @override
  String get likesLabel => 'hou van';

  @override
  String get commentLikesLabel => 'Kommentaar Hou van';

  @override
  String get newReplyLabel => 'Nuwe Antwoord';

  @override
  String get chaptersHeader => 'AFDELINGS';

  @override
  String get appearanceHeader => 'BESIGTIG';

  @override
  String get libraryNav => 'biblioteek';

  @override
  String get evetOkumaEkraninda => 'Ja! Op die leesskerm';

  @override
  String get epikDunyalar => 'Epiese wêrelde';

  @override
  String get kaldiginYerdenDevamEt => 'Gaan voort waar jy opgehou het';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Tyd was \'n illusie; Ons was twee siele wat verlore was in daardie illusie.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Om prysinstellings te wysig, moet jy eers \'n betaalde oorspronklike werk vanaf die outeurportaal gepubliseer het.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Jy sal dit dalk van MainScreen of eenvoudig moet kry';

  @override
  String get sifremiUnuttum => 'My wagwoord vergeet?';

  @override
  String get kalbimeDanisirim => 'Ek raadpleeg my hart';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Storiewêreld is \'n spesiale afdeling wat jou toelaat om die heelal van \'n storie in detail te beskryf. Dit het drie oortjies:\\n\\n• Karakters: Profiele, kenmerke en verhoudings van die karakters in die storie.\\n• Wêreld en Woordeboek: Terme, plekke en konsepte spesifiek vir die storie.\\n• Tydlyn: Kronologiese volgorde van gebeure in die storie.\\n\\nOp die storiebesonderhedebladsy.';

  @override
  String get tartismaCodex => 'Bespreking - Kodeks';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Hoofstuk';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Outeurskapkentekenfout: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'PRESTASIE METRIEKE';

  @override
  String get hikayeDiliniSecin => 'Kies storietaal';

  @override
  String get maceraVeKesif => 'Avontuur en verkenning';

  @override
  String get baglanmadi => 'Nie gekoppel nie!';

  @override
  String get islemIptalEdildi => 'Die transaksie is gekanselleer.';

  @override
  String get googlePlayStoreGuvenli => 'Google Play Winkel Veilige betaling';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Geregistreerde gebruiker';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Die eindtyd moet voor die begin wees!';

  @override
  String get kuslar => 'voëls';

  @override
  String get ispanya => 'Spanje';

  @override
  String get ctrOrani => 'Deurkliektempo';

  @override
  String get premium => 'Premium\\';

  @override
  String get hizliGecildi => 'DIT WAS VINNIG';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Ontsluit met $coinCost munte';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Bygevoeg: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Agtergrond boodskap hanteerder fout: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'Grootmaataankoopafslag (hele boek)';

  @override
  String get aytugCan => 'Aytug Kan';

  @override
  String get empatiVeSefkat => 'Empatie en deernis';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Onvoldoende fondse of \'n fout het voorgekom.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Maak hierdie afdeling slegs vir jou intekenare.';

  @override
  String get codexCoinPackage => 'Codex Coin Pakket';

  @override
  String get muzikZatenCaliyor => 'Die musiek speel reeds.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Verkope verslae';

  @override
  String get subscriptionpricecoins => 'subskripsiePrysmunte';

  @override
  String get goToProfileSettings =>
      'Gaan na Profiel > Instellings > Taal om tussen Turks, Engels en ander ondersteunde tale te wissel.';

  @override
  String get hakkimizda => 'Oor ons';

  @override
  String get kategori => 'Kategorie';

  @override
  String get guvendigimInsanlaraSorarim => 'Ek vra mense wat ek vertrou';

  @override
  String get kalpCarpintisi => 'Hartkloppings';

  @override
  String get sistemTemaAyarlari => 'Stelsel- en tema-instellings';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Spoed';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Munte';
  }

  @override
  String get butonuylaErisebilirsiniz =>
      'Jy kan toegang daartoe kry met die knoppie.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'As jy nie die e-pos in jou inkassie sien nie, gaan asseblief jou **Strooipos**-lêergids na.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg gelede';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Watter wapen sal jy in die geveg kies?';

  @override
  String get insanSesiniOnPlana => 'Bring die menslike stem na vore';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'Om jou eerste storie te skep';

  @override
  String get aylikAbonelik => 'maandelikse intekening';

  @override
  String get gonderiniYenidenPaylasti => '] het jou plasing herdeel.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Gewilde stroomfout: $e';
  }

  @override
  String get istatistiklerPerformans => 'Statistiek & Prestasie';

  @override
  String get butonunuKullanin => 'Gebruik die knoppie.';

  @override
  String get morRuya => 'Pers Droom';

  @override
  String get ruyalarindaNeGorursun => 'Wat sien jy in jou drome?';

  @override
  String get liderBenYonetirim => 'Leier — ek lei';

  @override
  String get studyoYankisi => 'Studio Echo';

  @override
  String get yazarinMelekYatirimcisiOl => 'Word die skrywer se engelbelegger';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex-munte word elke maand outomaties op u rekening gekrediteer.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Jy kan toegang tot jou kennisgewings kry vanaf die klokkie-ikoon in die boonste balk. Jy sal kennisgewings van gebeure soos nuwe volgelinge, episode-laaiks, opmerkings en wedstryde ontvang.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Begin om jou hoofstukke te skryf deur een van die formate te kies. Jy kan jou teks formateer met die gevorderde rykteksredigeerder.';

  @override
  String get baskalariniKorumayaCalisirim => 'Ek probeer ander beskerm';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Jy het nog nie hierdie deel van die storie geskryf nie...';

  @override
  String get digerBelirtilmemis => 'Ander / Ongespesifiseer';

  @override
  String get hikayeTamamlandiMi => 'Is die storie voltooi?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Kon nie profiel haal nie: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Jy kan jou rekening permanent uitvee vanaf Profiel > Instellings > Rekeningbestuur. Wagwoordverifikasie word vereis vir uitvee. Hierdie aksie is onomkeerbaar en al jou stories, opmerkings en data sal permanent uitgevee word.';

  @override
  String get abonelikBasarili => 'Intekening suksesvol!';

  @override
  String get esi => 'vrou';

  @override
  String get sirlar => 'geheime';

  @override
  String get enKaliteliGorunumIcin =>
      'Vir die beste gehalte-aansig, beveel ons aan dat u \'n prent kies met \'n 1:1-verhouding (vierkantig) en ten minste 1080x1080px groot.';

  @override
  String get rusca => '🇷🇺 Russies (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'Kort beskrywing (Synopsis / Blurb)';

  @override
  String get kalkisaSonOnSaniye =>
      'Tien sekondes tot opstyg. Ek het nie teruggekyk totdat die wêreld \'n klein blou kolletjie daaronder geword het nie. Ons was die laaste mense wat lewe.';

  @override
  String get ogle => 'middag';

  @override
  String get eserUcretlendirmesi => 'Werk Pryse';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.oorblywendeDae dae';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'NIE AAN Nêrens GEKOPPEL NIE (Tik om te kies)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Angel Investors of the Story (Boss Wall)';

  @override
  String get yonetimPaneli => 'Administrasiepaneel';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'Die verifikasie-e-pos is weer gestuur. Gaan asseblief jou inkassie na.';

  @override
  String get yeniProfilCercevenAktif => 'Jou nuwe profielraam is aktief!';

  @override
  String get karanlikOrmanaDogruKossun =>
      'Laat hom na die donker woud hardloop';

  @override
  String get yasSiniri => 'Ouderdomsbeperking';

  @override
  String get kategori1 => 'KATEGORIE *';

  @override
  String get seftali => '🍑 Perske';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'suksesvol';

  @override
  String get ispanyolcaEs => 'Spaans (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Alle advertensies word verwyder, ononderbroke leeservaring.';

  @override
  String get ortalamaOkunmaHikaye => 'GEMIDDELDE LEES / STORIES';

  @override
  String get derinSulardaGecenBir => '’n Oorlewingstryd in diep waters.';

  @override
  String get cevrimici => ') • Aanlyn';

  @override
  String get gecmistenSil => 'Vee uit Geskiedenis';

  @override
  String get sosyalMedyaBaglantilar => 'Sosiale media en skakels';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle is regstreeks! Begin nou lees.';
  }

  @override
  String get userProfileSynced => '👤 Gebruikersprofiel gesinkroniseer';

  @override
  String get kapakResmi => 'VOORBLADBEELD';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Profiel - Kodeks';
  }

  @override
  String get yazili => 'geskryf';

  @override
  String get tartismaKonusu => 'Onderwerp van bespreking';

  @override
  String get googlePlayUzerinden => 'via Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Luister vanaf $widget.storyTitle - $widget.chapterTitle\\n$widget(_posisie):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Grootmaat afslag';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'paragrawe.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Verhaal titel';

  @override
  String get hizSpeed => 'Spoed';

  @override
  String get yeniMesajYaz => 'Skryf nuwe boodskap';

  @override
  String get yildizTozuGunlukleri => 'Stardust Chronicles';

  @override
  String get affederimHerkesHataYapar => 'Ek is jammer, almal maak foute';

  @override
  String get topluBildirimGonder => 'STUUR MASSAKENNISGEWING';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profiel_foto_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Geheimsinnige eiland: eerste stap';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Kennisgewing toestemming verleen!';

  @override
  String get magarayaSaklan => 'skuil in die grot';

  @override
  String get arabic1 => 'Arabies';

  @override
  String get kitapOkurArastirmaYaparim => 'Ek lees boeke en doen navorsing.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Munte / Hoofstuk';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(aansigte) Aansigte';
  }

  @override
  String get earnedcoins => 'verdiende munte';

  @override
  String get birHikayeninDetaySayfasinda =>
      'Op die detailbladsy van \'n storie';

  @override
  String get arkadaslarimlaVakitGeciririm =>
      'Ek spandeer tyd saam met my vriende';

  @override
  String get geriBildirimlerIletisim => 'Terugvoer & Kontak';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Maandelikse intekenfooi (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Grootmaat kennisgewing uitvee fout (sommige is dalk reeds uitgevee): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Jy kan \'n nuwe storie skep deur op die knoppie te klik. Voeg titel, omslagprent, kategorie, etikette en karakterinligting by jou storie. Toe';

  @override
  String get satinAlmalarGeriYukleniyor => 'Stel tans aankope terug …';

  @override
  String get bolumlerHalinde => 'in afdelings';

  @override
  String get okumaEkranininAltKismindaki =>
      'Jy kan kommentaar lewer op die episode deur op die kommentaar-ikoon onderaan die leesskerm te klik. Jy kan ook \'n paragraaf in die teks kies en \'n inlyn-opmerking direk by daardie afdeling laat.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Fout met sinkronisering van gebruikersprofiel: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Stille sinkroniseringstatistiekfout: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Weeklikse ranglys';

  @override
  String get toplamBegeni => 'Totale laaiks';

  @override
  String get okuyucuSeviyeGruplariRpg => 'LESERSVLAKGROEPE (RPG)';

  @override
  String get ingilizceEn => 'Engels (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'Met \'n uitvinding wat die wêreld verander het';

  @override
  String get mutluDonus => 'Gelukkige terugkeer';

  @override
  String get terkSayisi => 'Aantal uitvalle';

  @override
  String get karanlikSular => 'Donker Waters';

  @override
  String get studyoMikseri => 'Studio menger';

  @override
  String get golgeSehir => 'Shadow City';

  @override
  String get hikayeBasariylaYayinlandi => 'Storie suksesvol gepubliseer!';

  @override
  String get zirveOdakClimax => 'POPFOKUS (KLIMAX)';

  @override
  String get okumayaHazirMisin => 'Is jy gereed om te lees?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Voeg mede-outeurs by met wie jy jou storie kan skryf of redigeer.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Gebruikersnaamveranderings word beperk. Na $days kan jy \'n nuwe naam kies.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'Ek het geword]! Watter karakter is jy? #Kodeks';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Toe ek op die laaste rand van die heelal staan, was daar niks oor om na terug te kyk nie.';

  @override
  String get kitaplar => 'BOEKE';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Gebruikersprofiel gekas: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin is \'n virtuele geldeenheid in die toepassing. Jy kan op die volgende maniere verdien:\\n\\n• Daaglikse aanmelding\\n• Lees stories\\n• Lewer kommentaar\\n• Verdien prestasiekentekens\\n• Pos hoog op die puntelys\\n\\nOok Coin Store\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Jy kan \'n muntstuk aan die skrywer stuur deur op die ikoon te klik. Dit is \'n goeie manier om die skrywer te ondersteun.';

  @override
  String get tumVerileriToplarim => 'Ek samel alle data in';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match is \'n sosiale kenmerk waarmee jy by ander lesers met soortgelyke leessmaak kan pas. Jy kan van ander gebruikers hou of verbygaan met die Tinder-agtige swiep-koppelvlak. As daar \'n wedersydse like is, sal jy gepas word en jy kan direk \'n klets begin. U kan u voorkeurgenre en taalkriteria spesifiseer met filterinstellings.';

  @override
  String get populer => 'GEWILDE';

  @override
  String get dunya => 'wêreld';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Jy het nog nie \'n lesersbesluit bygevoeg nie.\\nJy kan \'n maksimum van 2 verskillende maniere byvoeg.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Kon nie oudiospeler skep nie: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Intekening word deur Google Play bestuur. Dit sal outomaties hernu word tensy dit ten minste 24 uur voor die vervaldatum gekanselleer word.';

  @override
  String get buyu => 'magie';

  @override
  String get yuksekOnemliBildirimler => 'Hoë belangrike kennisgewings';

  @override
  String get isimsiz => 'Titelloos';

  @override
  String get belcika => 'België';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Pryse is suksesvol opgedateer! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink \'n e-pos gestuur. Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) en klik Sie auf die Link.';

  @override
  String get degradeRengiSecin => 'Kies Gradiëntkleur';

  @override
  String get yazardanOzel => '📖 Spesiaal van die skrywer';

  @override
  String get ozelLinkUrlHttps => 'Gepasmaakte skakel-URL (https://...)';

  @override
  String get etiketler => 'TAGS';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Stelsel herstel: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Ek sal dadelik aksie neem';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Storiesoekfout: $e';
  }

  @override
  String get bildirim => 'kennisgewing';

  @override
  String get hayattaEnOnemliDegerin =>
      'Wat is jou belangrikste waarde in die lewe?';

  @override
  String get buBolumSadeceYazarin =>
      'Hierdie afdeling is eksklusief slegs vir die skrywer se intekenare. Jy moet inteken op die skrywer om dit te lees.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] het op die opmerking geantwoord: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'ikoon in die leesskerm om \'n muntstukwenk aan die skrywer te stuur. dit\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'Die e-pos is nog nie geverifieer nie. Klik asseblief op die skakel in jou inkassie.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Lys en bestuur gebruikers wat jy geblokkeer het.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Ek kon nie my oë van hom afhou nie. Dit was net ons twee in die reën en dit was asof die tyd gaan staan ​​het.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio is \'n professionele hulpmiddel waarmee jy jou storie met klank kan opneem. Jy kan oudio opneem, dit onderbreek, merkers byvoeg, die spoed aanpas en jou opname wysig. Opgeneemde klanke kan as stemvertelling by dele van jou storie gevoeg word.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Kon nie terugstel-e-pos stuur nie:';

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
  String get reenviarEmailDeVerificaco => 'Reenviar e-pos ook verificação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Boodskap ontvang in agtergrond: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Kletskeppingsfout: Geen gebruikerdata gevind nie';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- geboortedatum=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Net oudio-inprop nie gevind nie: $e';
  }

  @override
  String get profildekiKanalAdi => 'Kanaalnaam in profiel';

  @override
  String get yonet => 'Bestuur';

  @override
  String get yazarAdiVeyaKullanici => 'Voer outeurnaam of gebruikersnaam in';

  @override
  String get hikayeAyarlariMetaVerileri => 'Storie-instellings en metadata';

  @override
  String get toplulukGundemi => 'Gemeenskapsagenda';

  @override
  String get userProfileSynced1 => '✅ Gebruikersprofiel gesinkroniseer';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Argumentsoekfout: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'As jou storie voltooi is, skakel hierdie opsie aan.';

  @override
  String countKullanici(int count, String pct) {
    return '$count gebruikers (%$count)';
  }

  @override
  String get caylak => 'nuweling';

  @override
  String get baslangicSecildiIlerletip => 'Begin gekies. vooruit';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Sodra jy dit bevestig, sal die gespesifiseerde bedrag van jou beursie afgetrek word. Jou ondersteuning bereik die skrywer direk!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Musiekdiens nie beskikbaar nie – oorgeslaan.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Invoerlêer nie gevind nie: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Jy het reeds \'n kanaal. Jy kan net een kanaal skep.';

  @override
  String get enAktifKullanicilarOkuma => '⏱️ MEES AKTIEWE GEBRUIKERS & LEESTYD';

  @override
  String get toplamBolum => 'TOTAAL AFDELING';

  @override
  String get emailAdresineBirDogrulama =>
      'Ons het \'n verifikasieskakel na e-pos gestuur. Gaan asseblief jou inkassie (en strooipos) na en klik op die skakel.';

  @override
  String get isiHaritasi => 'Hittekaart';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'In interaktiewe stories bepaal lesers die verloop van die storie met die keuses wat hulle maak.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Skrywers kan van die muntinkomste uit hul geslote afdelings in regte geld omskakel. Jy kan jou bruto verdienste, belastingaftrekkings en netto verdienste op jou beursieskerm sien. Jy kan \'n onttrekkingsversoek skep wanneer jy die minimum bedrag bereik.';

  @override
  String get favoriRepligimOldu => 'Dit het my gunstelinglyn geword';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Aankondigingsteks ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Munte';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Lees duisende oorspronklike stories, skryf jou eie wêreld, en interaksie met \'n groot gemeenskap van lesers.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutesmin gelede';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Foutgebruikerprofiel: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Wat is jou eerste reaksie wanneer jy \'n gevaar teëkom?';

  @override
  String get maincharacters => 'hoofkarakters';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ STAD EN LAND VERSPREIDING';

  @override
  String get deniseFrancais => 'Denise (Français)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Toegang tot alle administratiewe gereedskap, insluitend statistieke, verkope, onttrekkingsversoeke, skrywerbevestigings, winkelvenster en stelselinstellings.';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'Woorde — diplomasie is die beste wapen';

  @override
  String get barisGetirenBirLider => 'As \'n leier wat vrede bring';

  @override
  String get abonelikBasvurulari => 'Intekening Aansoeke';

  @override
  String get icerikBos => 'Inhoud is leeg...';

  @override
  String get silver => 'SILWER';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'gebruiker_profiel_$userId';
  }

  @override
  String get finansalGelirPipeline => 'FINANSIËLE INKOMSTE PYSLYN';

  @override
  String get emojiEkleHizliDokun => 'Voeg emoji by (vinnig tik):';

  @override
  String get ortalamaBegeniHikaye => 'GEMIDDELDE LIKES / STORIES';

  @override
  String get murdum => '🌙 Pruim';

  @override
  String get epostamiDogruladim => 'Ek het my e-pos geverifieer';

  @override
  String get buEserUcretsizdirGelir =>
      'Hierdie werk is gratis. Om inkomstestatistieke te sien, moet u die produkpremie maak / betaal vanaf die instellingspaneel.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Ontsluit alle hoofstukke vir $price-munte? (20% afslag!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Kon nie gebruikersteller in CompleteProfileScreen haal nie: $e';
  }

  @override
  String get inceleniyor => 'ONDER OORSIG';

  @override
  String get premiumUyeliginizAktif => 'Jou premium lidmaatskap is aktief!';

  @override
  String get enPopuler => 'Gewildste';

  @override
  String get ispremium => 'isPremium';

  @override
  String get bizeUlasin => 'Kontak ons';

  @override
  String get sesiTakipEt => 'volg die stem';

  @override
  String get startingCharacterSession => '🤖 Begin karaktersessie...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Profiellaaifout: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Jy kan een-tot-een met ander gebruikers gesels via inprogram-boodskappe. Jy kan ook aan groepkletse deelneem deur by gemeenskapskanale aan te sluit. Kanale word rondom spesifieke onderwerpe georganiseer.';

  @override
  String get yeniKesifler => '✨ Nuwe ontdekkings';

  @override
  String get okumaAlaniGenisligi => 'Leesarea Breedte';

  @override
  String kesfetHatasiE(Object e) {
    return 'Ontdek fout: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Die ranglys rangskik skrywers volgens verskeie maatstawwe:\\n\\n• Woordtelling\\n• Aantal werke\\n• Aantal lesings\\n• Aantal hoofstukke\\n• Hersieningtelling\\n• Aantal opmerkings\\n• Aantal volgers\\n\\nJy kan filtreer deur verskillende maatstawwe te kies. Die top 3 gebruikers word spesiaal op die podium vertoon.';

  @override
  String get bolumBasinaUcret => 'Prys per episode';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays dae gelede';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Word \'n ondersteuner met Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Kodeksstyl-kommentaar';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Waarskuwing: Die skryf van vertakkingsverhale verg ernstige fokus en beplanning. Dit is \'n baie moeilike spesie. Slegs aanbeveel vir ervare skrywers.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Jy kan die Hardoplees-modus aanskakel deur op die luidsprekerikoon in die nutsbalk op die leesskerm te klik. Die toepassing lees die gedeelte hardop vir jou. Jy kan die leesspoed en volume aanpas. Jou vordering word outomaties gestoor.';

  @override
  String get kategoriOlustur => 'Skep kategorie';

  @override
  String get premiumexpirydate => 'premiumVervaldatum';

  @override
  String get premiumSubscriptionProductNot =>
      'Premium-intekeningproduk nie gevind nie';

  @override
  String get buOzellikSuAn =>
      'Hierdie kenmerk is tans deur die administrateur gedeaktiveer.';

  @override
  String get premiumBenefits => 'Premium voordele';

  @override
  String get katiliSimdiAnladim => 'Ek verstaan nou die moordenaar';

  @override
  String get gemiSeniFarkEtti =>
      'Die skip het jou opgemerk! Jy het veilig met jou gesin en huis herenig.';

  @override
  String get onceki => 'Vorige';

  @override
  String get satirAraligi => 'Lynspasiëring';

  @override
  String get str0Bolum => '] ?? 0 Afdeling';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Jy kan jou gebruikersnaam, biografie, profiel en voorbladfoto opdateer deur op die knoppie te klik.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Inisialiseringsfout: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Aankope kon nie herstel word nie: $e';
  }

  @override
  String get guncellendi => 'Opgedateer';

  @override
  String get ozetBlurb => 'OPSOMMING / BLURB';

  @override
  String get henuzAktifVeyaKayitli =>
      'Daar is nog geen aktiewe of geregistreerde aankondigings nie';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI laat jou toe om KI-aangedrewe klets met storiekarakters te hê. Die AI-model werk direk op jou toestel (Codex AI 2B), vereis nie internet nie en jou data verlaat nie jou toestel nie. Jy kan toegang tot die karakterklets kry vanaf die storiebesonderhedebladsy.';

  @override
  String get gencKizEdebiyati => 'Jong Meisies Literatuur';

  @override
  String get coinbalance => 'coinBalans';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Oudio-afdeling: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'Sien alles >';

  @override
  String get bilgiler => 'INLIGTING';

  @override
  String get aksam => 'aand';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Voer jou e-posadres in om \'n wagwoordterugstelskakel te ontvang.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Hoofstukke ($count.length)';
  }

  @override
  String get bilinmiyor => 'ONBEKEND';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Ondersoek jou leserspubliek, interaksies en jou storie se groeikaart.';

  @override
  String get kaydirarakHikayeKesfet => 'Ontdek stories deur te swiep';

  @override
  String get dil => 'TAAL *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Oudio-opstelling fout: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Estetiese leestemas';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] het kommentaar gelewer op sy plasing: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'Die digitale wêreld van letterkunde en verbeelding';

  @override
  String get vitrinIcerik => 'SHOWCASE & INHOUD';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Oudio-episode: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'BESTUURSPYSKAART';

  @override
  String get ozelKoleksiyonlar => 'Spesiale Versamelings';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Tik \'n merker en Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Kentekenterugstelfout: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Nuwe hoofstuk!';
  }

  @override
  String get characterThoughts => 'KARAKTER GEDAGTES';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. HOOFSTUK';
  }

  @override
  String hataOlustu(String error) {
    return '\'n Fout het voorgekom: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Bespreking - Kodeks';
  }

  @override
  String get fiyatUsd => 'Prys (\$ USD)';

  @override
  String get gunBatimi => 'sonsondergang';

  @override
  String get netKazanc => 'Netto Verdienste';

  @override
  String get onceAnalizEderim => 'Ek ontleed eers';

  @override
  String get kapiCalma => 'Deur klop';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Toe al die deure toe was, het sterre deur die vensters begin skyn.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Ouderdom 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Volg jou saldo en bestuur jou betalingsversoeke.';

  @override
  String get kapagiDegistir => 'Vervang deksel';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Apple-aanmeldfout: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Kon nie volledige profiel stoor nie: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTIEK] ProfileCheckWrapper -> Terugkeer AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'Spesiale voordele vir intekenare:';

  @override
  String get cinsiyetDagilimi => 'GESLAGVERSPREIDING';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Spesiale baaskenteken wat in opmerkings en profiel skyn';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Speler wegdoen fout: $e';
  }

  @override
  String get youCanCreateReading =>
      'Jy kan leeslyste vanaf jou profiel of die Verken-afdeling skep. Bou tema-versamelings om met ander gebruikers te deel (bv.';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Redigeerderlaaifout: $e';
  }

  @override
  String get yazarStudyosu => 'Skrywer Studio';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Kom meer te wete oor hoe jou data verwerk word.';

  @override
  String get yoneticiPaneliCodex => 'Admin Paneel - Codex';

  @override
  String get aliciBulunamadi => 'Koper nie gevind nie';

  @override
  String get buHikayeyiVeDiger =>
      'Om hierdie storie en ander hoofstukke te lees, meld asseblief aan by jou Codex-rekening.';

  @override
  String get hikayeSayfasindaki => '👑 Op die storiebladsy';

  @override
  String get epostaniziDogrulayin => 'Verifieer jou e-pos';

  @override
  String get yanitAlinamadi => 'Geen reaksie ontvang nie.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Deelfout: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Bestuur intekeninginstellings';

  @override
  String bolumI1(Object i) {
    return 'Afdeling $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Die kletsenjin kon nie begin nie. Probeer asseblief weer deur die toepassing toe te maak en oop te maak.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium bied die volgende voordele met \'n maandelikse intekening:\\n\\n• Advertensievrye ervaring\\n• 45 Codex Coins elke maand\\n• Spesiale premiekenteken op jou profiel en opmerkings\\n\\nIntekening word deur Google Play bestuur.';

  @override
  String get emailDeVerificacoReenviado =>
      'Verificação reenviado e-pos. Verifique sua caixa de entrada.';

  @override
  String get francais => 'frençais';

  @override
  String get yetersizCodexCoinBakiyesi => 'Onvoldoende Codex Coin-balans.';

  @override
  String get bolumdekiDigerOkurlar => 'Ander lesers in die afdeling';

  @override
  String get kategorisiz => 'Ongekategoriseer';

  @override
  String get yasGruplari => 'OUDERDOMSGROEPE';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Maandelikse intekenfooi (Codex Coin):';

  @override
  String get isaret => 'teken';

  @override
  String get parazitFiltresi => 'Geraas filter';

  @override
  String paragrafIndex1(int index) {
    return 'Paragraaf #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => 'Gebalanseerde vloei';

  @override
  String get okumaEkranindaBirMetin =>
      'Op die leesskerm, kies \'n stuk teks deur dit lank te druk, dan';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Jy kan die storie op jou toestel stoor deur die aflaai-knoppie op die storiebesonderhedebladsy te klik. Afgelaaide stories kan sonder \'n internetverbinding gelees word. Jy kan toegang tot al die stories wat jy afgelaai het vanaf die Biblioteek > Aflaai-oortjie.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Volg stroomfout: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Ek ontleed die situasie en probeer verstaan hoekom';

  @override
  String get ilkYorumuSenYaz => 'Wees die eerste om kommentaar te lewer! ✨';

  @override
  String get erisimi => 'toegang';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Magtigingstatuskontrolefout: $e';
  }

  @override
  String get eBasin => 'Druk .';

  @override
  String get kaydetVeUygula => 'STAAR EN DOEN TOEPASSING';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Kommentaar';
  }

  @override
  String get biyografiHakkimda => 'Biografie / Oor My';

  @override
  String get kararlilikVeGuc => 'Vasberadenheid en krag';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Ondersteun die storie op \'n vroeë stadium en kry spesiale voorregte!';

  @override
  String get characteranalysis => 'karakterontleding';

  @override
  String get edebiEstetikYaziTipleri => 'Literêre en estetiese lettertipes';

  @override
  String paragraphsidxviews(Object idx) {
    return 'paragrawe.$idx.beskouings';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) Minute / Gebruiker';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 Spaans (Spañol)';

  @override
  String get pasif => 'PASSIEF';

  @override
  String get studyodanCik => 'Verlaat die ateljee?';

  @override
  String get hedefKitleyiSecin => 'Kies teikengehoor';

  @override
  String get yuzlesirimDogrudanKonusurum => 'Ek konfronteer, ek praat direk';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.length Resultaat)';
  }

  @override
  String get takipEdiliyor => 'GEVOLG WORD';

  @override
  String get premiumAvantajlari => 'Premium voordele';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Jy kan dadelik begin skryf deur die plekke aan te raak wat ons gemerk het!';

  @override
  String get isminiSuAnGeri => 'Jy kan dadelik jou naam terugkry.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(hou van) Hou van';
  }

  @override
  String get henuzYeniBirAktivite => 'Daar is nog geen nuwe aktiwiteite nie.';

  @override
  String get str3544Yas => '35 - 44 Jaar';

  @override
  String get francais1 => '🇫🇷Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'As u u hoofstukke gereeld publiseer en op u lesers se opmerkings reageer, verhoog u storie se ontdekkingskoers met 60%.';

  @override
  String get gecersizDugum => 'Ongeldige nodus!';

  @override
  String get okuyucuSayfasi => 'Leser Bladsy';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Cache clearAll fout: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Hernoem kategorie';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'Stuur verifikasie-e-pos weer';

  @override
  String get authorispremium => 'skrywerIsPremium';

  @override
  String get llBeDirectedTo => 'sal na die Muntwinkel gerig word.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Die administrasiepaneel is slegs beskikbaar vir stelseladministrateurs. Jy het nie toestemming om toegang tot hierdie bladsy te kry nie.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Kon nie gebruikerplasings haal nie: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 jaar gelede';
  }

  @override
  String get paragraphindex => 'paragraafIndeks';

  @override
  String get yeniPaketEkle => 'Voeg nuwe pakket by';

  @override
  String get coin => 'Muntstuk';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Kyk en luister na die treffendste aanhalings en oudio-sleepprente van die stories in rolleformaat.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName het \'n nuwe storie gepubliseer: $authorName';
  }

  @override
  String get buycoins => 'koop munte';

  @override
  String get henriFrancais => 'Henri (Français)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Stelselbestuur en beheerstasie';

  @override
  String get hikayeBulunamadi => 'Geen storie gevind nie.';

  @override
  String get italyancaIt => 'Italiaans (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Inkomstewenk: Jou omskakelingskoers is $conversionRate.toStringAsFixed(1)%! Oorweeg dit om hoofstukpryse van 5 tot 8 munte aan te pas om netto inkomste met byna 60% te verhoog.';
  }

  @override
  String get karakterAdiYazipEnter => 'Tik karakternaam en Enter';

  @override
  String get arapca => '🇸🇦 Arabies (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Wil jy alle hoofstukke met $price-munte ontsluit? (20% afslag!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Skryfateljee - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Kon nie wagwoord skep nie: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Muntstuk / Hoofstuk';
  }

  @override
  String get bildirimlerCodex => 'Kennisgewings - Codex';

  @override
  String get okumaModuTercihi => 'LEES MODUS VOORKEUR';

  @override
  String get ilkBolumeTiklaVe =>
      'Klik op die eerste hoofstuk en begin jou storie vertel.';

  @override
  String get istatistik => 'STATISTIEKE';

  @override
  String get suresiDoldu => 'VERVAL';

  @override
  String get epostaGonder => 'Stuur e-pos';

  @override
  String get newProfileFrameUnlocked => 'Nuwe profielraam ontsluit!';

  @override
  String get coinMagazasiCodex => 'Muntwinkel - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length by versameling gevoeg';
  }

  @override
  String get sistemDuyurusu => 'Stelsel Aankondiging';

  @override
  String get hikayeOzeti => 'STORIEOPSOMMING';

  @override
  String get spirituel => 'geestelike';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Codex-munte word outomaties elke maand by jou rekening gevoeg.';

  @override
  String get henuzCody => 'Cody nog';

  @override
  String get sagUstMenudekiCekmece =>
      'Van die laai-kieslys in die spyskaart regs bo';

  @override
  String get oGeceSokakLambalari =>
      'Die straatligte het nooit daardie aand uitgegaan nie. Maar die duisternis was skerper as ooit. Ek het nie geweet wat vir my wag nie...';

  @override
  String get ingilizceEnglish => '🇬🇧 Engels';

  @override
  String get goToProfileSettings1 =>
      'Gaan na Profiel > Instellings > Rekeningbestuur om jou rekening permanent uit te vee. Wagwoordverifikasie word vereis. Hierdie handeling kan nie ontdoen word nie en sal al jou stories, opmerkings en data permanent verwyder.';

  @override
  String get birDildeYazinTek =>
      'Skryf in een taal en dit sal outomaties met een klik in alle tale vertaal word.';

  @override
  String get yourPremiumMembershipIs => 'Jou premium lidmaatskap is aktief!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIEK] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Profielfoto seleksie fout: $e';
  }

  @override
  String get editorunSeckileri => 'Redakteur se keuses';

  @override
  String get begeniOrani => 'Hou van Beoordeel';

  @override
  String get someChaptersInOriginal =>
      'Sommige hoofstukke in oorspronklike reeksverhale kan gesluit wees. Jy kan hulle ontsluit deur munte te spandeer. Wanneer jy \'n geslote hoofstuk tik, word die vereiste muntbedrag vertoon. As jy dit nie doen nie';

  @override
  String get kaderiniSec => 'KIES JOU LOT';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Kennisgewing stoor fout: $e';
  }

  @override
  String get yazarBulunamadi => 'Skrywer nie gevind nie.';

  @override
  String get diplomatikBirSekildeCozum =>
      'Ek sal diplomaties \'n oplossing vind';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Gebruikersprofielsinkroniseringsfout: $e';
  }

  @override
  String get hizliEmojiEkle => 'Voeg Vinnige Emoji by:';

  @override
  String get latestversion => 'nuutste weergawe';

  @override
  String get buKanalUygulamaIci =>
      'Hierdie kanaal is vir inprogram-waarskuwings.';

  @override
  String get kilicDogrudanVeGuclu => 'Swaard - direk en kragtig';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Kon nie gebruikerprofiel laai nie: $e';
  }

  @override
  String get suresiz => 'Onbepaald';

  @override
  String get duyurular => 'AANKONDIGINGS';

  @override
  String get bilinmeyenYazar => 'Onbekende skrywer';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Jy kan leeslyste vanaf jou profielbladsy of die Verken-afdeling skep. Jy kan tematiese lyste voorberei en dit met ander gebruikers deel (bv.';

  @override
  String get gizliSehir => 'Geheime Stad';

  @override
  String get toUpdateYourUsername =>
      'om jou gebruikersnaam, bio, profielfoto en omslagprent op te dateer.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Muntstuk';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Vreemde geluide wat uit die bome kom maak jou bang. Wat sal jy doen?';

  @override
  String get kesfetCodex => 'Ontdek - Codex';

  @override
  String get cevriliyor => 'Vertaal tans …';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Munte';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Prys ($currencySym)';
  }

  @override
  String get grossCoins => 'bruto munte';

  @override
  String get linkDeRedefinicoEnviado =>
      'Skakel vir herdefinisie vir e-pos. Verifieer of spam.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      '\'n Rustige lewe saam met geliefdes';

  @override
  String get immersifKaydirma => 'Immersive Shift';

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
    return '$l10n.eerste verskyning: $l10n';
  }

  @override
  String get issizSahil => 'Verlate kus';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profiel_foto_$currentUserId';
  }

  @override
  String get kagit => '📄 Papier';

  @override
  String get ozetHizliAksiyon => 'Opsomming & Vinnige Aksie';

  @override
  String get profilEkraninizda => 'Op jou profielskerm';

  @override
  String get enCokBegeniAlan => 'MEESTE GELIEFDE OUTEURS';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Grootmaat boodskap';

  @override
  String get ask => '#liefde';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Bestuur - Kodeks';
  }

  @override
  String get silindi => ']!) (Uitgevee)';

  @override
  String get etkilesim => 'INTERAKSIE';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Ontdek - Codex';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Jy het nie \'n gepubliseerde storie nie. Cody ook onafhanklik';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Jy kan enige skrywer nooi wat jy wil deur die knoppie te gebruik.';

  @override
  String get platformOzeti => 'PLATFORM OPSOMMING';

  @override
  String get sessizOkumaOdasiSilent => 'Silent Reading Room (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Hallo, ek is $characterName. Dit is my stem.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Jy kan die toepassingstaal tussen Turks, Engels of ander ondersteunde tale verander in die Profiel > Instellings > Taal-afdeling.';

  @override
  String get kesifAkisi => 'Discovery Stream';

  @override
  String get str14GunlukOkumaGrafigi => '14 Dae Leeskaart';

  @override
  String get marsGunlukleri => 'Mars Kronieke';

  @override
  String get ruscaRu => 'Russies (RU)';

  @override
  String get str2534Yas => '25 - 34 Jaar';

  @override
  String get sikSorulanSorular => 'Gereelde Vrae';

  @override
  String get sicakKumlarVeUcsuz =>
      'Warm sand en eindelose see... Daar is \'n silhoeët op die horison.';

  @override
  String get toplamOkunma => 'Totaal lees';

  @override
  String genderprofiledata(Object profileData) {
    return '- geslag=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Om op die skrywer in te teken, teken asseblief in via die Codex-mobiele toepassing.';

  @override
  String get tiktokKullaniciAdi => 'TikTok Gebruikersnaam';

  @override
  String get kapali => 'Gesluit';

  @override
  String get kapakResmiIcin169 =>
      'Vir die omslagprent word dit aanbeveel dat jy \'n hoë resolusie-prent kies met \'n 16:9-verhouding (wyeskerm) (bv.: 1920x1080px).';

  @override
  String get emelKadin => 'Emel (vroulik)';

  @override
  String get esyazar => 'Mede-outeur';

  @override
  String get profilepic => 'profielfoto';

  @override
  String failedToUpdateUser(Object e) {
    return 'Kon nie gebruikerteller in CompleteProfileScreen opdateer nie: $e';
  }

  @override
  String get onYourProfileScreen => 'Tik op jou profielskerm';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Stroomaanbeveling: %$completionRate van lesers lees die boek tot die einde. Jy kan die cliffhanger (nuuskierigheidselement)-koerse in die eerste hoofstukke versterk.';
  }

  @override
  String get yeniEklenenler => 'Nuut bygevoeg';

  @override
  String get insiraSeuEmailPara =>
      'Gee \'n e-pos vir die herdefiniëring van die skakel.';

  @override
  String get authorsCanConvertA =>
      'Skrywers kan \'n deel van muntinkomste uit hul geslote hoofstukke in regte geld omskakel. In jou Wallet-skerm kan jy jou bruto verdienste, belastingaftrekkings en netto verdienste sien. Sodra jy die minimum drempel bereik het, kan jy \'n onttrekkingsversoek indien.';

  @override
  String get enCokYorumAlan => 'SKRYWERS MET DIE MEESTE KOMMENTAAR';

  @override
  String get abonelik => 'INSKRIPSIE';

  @override
  String get tekrarGonderSecondss => 'Stuur weer (sekondes)';

  @override
  String get appleAppStoreGuvenli =>
      'Apple App Store Veilige betaling (StoreKit)';

  @override
  String get cince => '🇨🇳 Sjinees (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Baie geluk! Jy het die amptelike engelbelegger van $widget.storyTitle geword!';
  }

  @override
  String get okumakIcinGirisYapin => 'Teken in om te lees';

  @override
  String get yayindanAl => 'Haal terug';

  @override
  String get oglu => 'seun';

  @override
  String get stratejikOyunlarOynarim => 'Ek speel strategiese speletjies';

  @override
  String tokenHatasiE(Object e) {
    return 'Tekenfout: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Kies \'n ander stem vir elke karakter. Tydens TTS-lees sal dialoë outomaties met die gepaarde stem gelees word.';

  @override
  String get kizi => 'dogter';

  @override
  String get hazirDegradeTemalari => 'Gereed Gradient Temas';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.lengte paragraaf';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Biblioteekbewerkingsfout: $e';
  }

  @override
  String get ayarlarCodex => 'Instellings - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Verhoog jou netto inkomste met 60% deur te verhoog';

  @override
  String get telifSecin => 'Kies kopiereg';

  @override
  String get anaKategori => 'Hoofkategorie';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Voorbeeld: 1 week vroeë toegang tot nuwe episodes, die reg om die karakter te noem...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Wisselkoers-onttrekkingsfout: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Platformfout (musiek): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: inisialisering het uitgetel na 15s';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Gebruik die opsie. Die gebruikers wat jy geblokkeer het, kan bestuur word in Instellings > Geblokkeerde gebruikers.';

  @override
  String get okunmaOrani => 'Lees Tarief';

  @override
  String get brutKazanc => 'Bruto Verdienste';

  @override
  String get amerikaBirlesikDevletleri => 'Verenigde State';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Jy kan jou gebruikersnaam elke 2 weke verander. Jy kan jou ou naam binne 2 weke terugkry.';

  @override
  String get cormorantGaramond => 'Kormoran Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Kennisgewingdiensfout: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'E-pos is suksesvol geverifieer!';

  @override
  String get kufur2 => 'vloek 2';

  @override
  String get telifHakki => 'KOPIEREG';

  @override
  String get konumSehir => 'Ligging / Stad';

  @override
  String get gorselYuklenemedi => 'Kon nie prent laai nie';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Geen episodes is nog vrygestel of opgeneem nie';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: kontroleer vereistes het misluk of uitgetel: $e';
  }

  @override
  String get tartismalarCodex => 'Besprekings - Kodeks';

  @override
  String get yazarlikAraclari => 'SKRYF GEREEDSKAP';

  @override
  String get kapi => 'deur';

  @override
  String get birArkadasinSeniHayal =>
      '\'n Vriend het jou teleurgestel. Wat jy ook al doen?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Skryf 2 verskillende eindes na gelang van die leser se keuse.';

  @override
  String get coinSales => 'Muntstuk & Verkope';

  @override
  String get ucretsizEser => 'Gratis Werk';

  @override
  String hataOlustuE1(Object e) {
    return 'Fout het voorgekom: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Sien jou later weer! 👋';

  @override
  String get iletisim => 'Kontak';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Foto-oplaaifout: $e';
  }

  @override
  String get telifHakkiLisansi => 'Kopiereg lisensie';

  @override
  String get muzikBittiVeDurdu => 'Die musiek het geëindig en gestop.';

  @override
  String get altMenudeki => 'In die submenu';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Link zum Zurücksetzen an e-pos gestuur. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Onbekende gebruiker';

  @override
  String get seninleEtkilesimeGecti => 'interaksie met jou gehad';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'DATUM: $formatDate(data[';
  }

  @override
  String get str1317Yas => '13 - 17 Jaar';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Jy kan die storie by jou biblioteek voeg deur op die knoppie te klik. Jou biblioteek bestaan uit twee dele: Leeslys (stories wat jy gestoor het) en Aflaaie (stories wat jy afgelaai het vir vanlyn lees).';

  @override
  String get paraCekmeTalepleri => 'Onttrekkingsversoeke';

  @override
  String get silver1 => 'Silwer';

  @override
  String get basliksiz => 'NA TITEL';

  @override
  String get enCokBegenilenler => 'MEESTE GELIK';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Stoorfout: $response.fout';
  }

  @override
  String get tanitimlar => '🎬 Promosies';

  @override
  String get ortakYazarAraEkle => 'Soek en voeg mede-outeurs by';

  @override
  String get yazarlikStudyosu => 'Skryfstudio';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Ek sal probeer om die situasie diplomaties op te los.';

  @override
  String get ozelLinkBasligi => 'Gepasmaakte skakeltitel';

  @override
  String get okuyucuReaksiyonlariDuygu => 'LESERSREAKSIES (EMOSIE)';

  @override
  String profileInitErrorE(Object e) {
    return 'Profiel init fout: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Die borgskapproses kon nie voltooi word nie. Daar kan onvoldoende fondse wees.';

  @override
  String get hikayeyiYayinla => 'Publiseer die storie';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Stopfout: $e';
  }

  @override
  String get yazarTavsiyesi => 'Skrywer Aanbeveling';

  @override
  String get henuzBirOrtakYazar => 'Geen mede-outeurs is nog bygevoeg nie.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Intekening word deur die App Store bestuur. Dit sal outomaties hernu word tensy dit ten minste 24 uur voor die vervaldatum gekanselleer word.';

  @override
  String get maraton => 'marathon';

  @override
  String get characterdescription => 'karakterBeskrywing';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Moet die karakter die ou kasteel binnegaan of in die bos ontsnap?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Begin die gesprek deur die eerste boodskap te stuur!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Meeslepende raaisel- en rillerverhale voor slaaptyd';

  @override
  String get yayinlananHikayeler => 'Gepubliseerde Stories';

  @override
  String get newprofileimage => 'nuwe ProfielBeeld';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Stap $currentStep + 1/3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Gebruik die opsie. Jou aanhaling sal geskep word as \'n stylvolle beeld met die storievoorblad en jy kan dit op sosiale media deel.';

  @override
  String get cokDilliDuyuruSistemi => 'Veeltalige aankondigingstelsel';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Neem jou leeservaring na die volgende vlak';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Storie • $stories(volgers) Volgers';
  }

  @override
  String get hizliAtlanan => '⚡ Vinnige oorslaan';

  @override
  String get profilCodex => 'Profiel - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Estetiese leestemas en pastelmodusse';

  @override
  String usernameprofiledata(Object profileData) {
    return '- gebruikernaam=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Werkprysinstellings';

  @override
  String get askinBinbirTonu => 'Duisend skakerings van liefde';

  @override
  String get fransizcaFr => 'Frans (FR)';

  @override
  String get kaldir => 'Verwyder';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Uitstalvenster: $lang / 5';
  }

  @override
  String get premiumprovider => 'premiumverskaffer';

  @override
  String get secenekA => 'Opsie A';

  @override
  String get incele => 'Hersien';

  @override
  String get enviamosUmLinkDe =>
      'Enviamos die skakel vir verifikasie vir e-pos. Verifique sua caixa de entrada (e pasta van spam) en kliek geen skakel.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Besprekings is \'n forumarea waar gemeenskapslede oor stories of algemene onderwerpe kan plaas. Jy kan plasings skep, opmerkings maak, hou van en by ander se plasings aansluit.';

  @override
  String get haftaninEnIyileri => 'BESTE VAN DIE WEEK';

  @override
  String get acikTema => 'Maak tema oop';

  @override
  String get turkiye => 'Turkye';

  @override
  String get sesli => 'LUID';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Jy het gedink jy is vasgekeer, maar jy het jouself in \'n gevorderde ondergrondse stad bevind ...';

  @override
  String get ispremiumonly => 'is slegs Premium';

  @override
  String get enAktifAksam => 'Mees aktief: aand';

  @override
  String get gezinmekIcinYonTuslari =>
      'Pyltjie sleutels / spasiebalk om te navigeer';

  @override
  String get narrationBasariylaYuklendi => 'Vertelling suksesvol opgelaai!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Prentkeusefout: $e';
  }

  @override
  String get topluSistemMesaji1 => 'GROOT STELSELBOODSKAP';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'paragrawe.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'Tydreis';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Konfigureer luisterfout: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Merker bygevoeg: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTIEK] ProfileCheckWrapper -> Terugkeer laaisteier';

  @override
  String get kullaniciDilDagilimi => '🌐 GEBRUIKERSTAALVERSPREIDING';

  @override
  String get hikayeninBirSonrakiBolumunde =>
      'Wat gebeur volgende in die storie?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Jy kan by die skrywer-intekeningstelsel aansluit en jou aansoek indien om ondersteuning van jou lesers te kry. Jou aansoek sal deur administrateurs hersien word.';

  @override
  String get bagimsizCody => 'Onafhanklike Cody';

  @override
  String konumHatasiE(Object e) {
    return 'Liggingfout: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Daar is nog geen afdeling vir die hittekaart gepubliseer nie.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Die wagwoordterugstelskakel is na e-pos gestuur. Gaan jou inkassie en strooiposvouer na.';

  @override
  String get yazmayaDevamEtmekIcin => 'Klik om voort te gaan skryf';

  @override
  String get yorumunuBegendi => 'hou van jou opmerking.';

  @override
  String get studyoAraclari => 'Studio gereedskap';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Duisternis kom, jy moet voorbereid wees.';

  @override
  String get turkce => '🇹🇷 Turks';

  @override
  String get yeniKoleksiyonOlustur => 'Skep nuwe versameling';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Baie geluk! Jy het die verlore skat diep in die bos gevind en ryk geword.';

  @override
  String get yazarAbonesi => 'SKRYWER INTEKENAAR';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Gaan na die profielbladsy van die gebruiker wat jy wil blokkeer en vanaf die kieslys';

  @override
  String get ozelLinkUrl => 'Gepasmaakte skakel-URL';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Biblioteekkontrolefout: $e';
  }

  @override
  String get str1Bolum1 => 'Deel 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Kon nie Firebase inisialiseer nie – slaan magtiging oor';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] het jou plasing aangehaal: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'Middelaar — mag almal gelukkig wees';

  @override
  String get turkceAhmetemel => 'Turks (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Codex-gebruiksvoorwaardes en gemeenskapsriglyne.';

  @override
  String get coinGelir => 'Muntstuk & Inkomste';

  @override
  String get devamEtmekIcinRecord => 'Teken op\\ om voort te gaan.';

  @override
  String get hazirlaniyor => 'Maak gereed...';

  @override
  String get moderasyonBasvuru => 'MODERERING & TOEPASSING';

  @override
  String get codexAiLetsYou =>
      'Codex AI laat jou met kunsmatige intelligensie gesels met storiekarakters. Die KI-model (Codex AI 2B) werk heeltemal op jou toestel, vereis geen internet nie, en jou data verlaat nooit jou foon nie. Toegang tot karakterklets vanaf die storiebesonderhedebladsy.';

  @override
  String get iniKesfet => 'Ontdek';

  @override
  String get platformIstatistikleri => 'Platform Statistiek';

  @override
  String get charactername => 'karakternaam';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Vee jou rekening permanent uit. Hierdie handeling kan nie ontdoen word nie.';

  @override
  String get sadeceAbonelerIcin => 'Slegs vir intekenare';

  @override
  String get buyuBilgiGuctur => 'Magie - kennis is krag';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Sommige hoofstukke in die oorspronklike reeksverhale kan gesluit wees. Jy kan hierdie afdelings oopmaak deur munte te spandeer. Wanneer jy op \'n geslote afdeling klik, word die vereiste hoeveelheid munte gewys. As jy nie genoeg fondse het nie, besoek Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Belangstellings en genres';

  @override
  String get ozelAbonelikSistemiIle =>
      'Begin inkomste verdien met \'n spesiale intekeningstelsel.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Geskep met Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Totaal $sortedEntries.length Verskillende taal';
  }

  @override
  String get firstappearance => 'eerste verskyning';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Inspireer die skare';

  @override
  String get toplamOkunma1 => 'TOTAAL LEES';

  @override
  String get secenekEklenmemisYolKesik =>
      'Geen opsies bygevoeg nie (doodloopstraat)';

  @override
  String get oGeceSokakLambalari1 =>
      'Die straatligte het nooit daardie aand uitgegaan nie. Maar die duisternis was skerper as ooit.';

  @override
  String get ask1 => 'liefde';

  @override
  String get hikayenizeCarpiciBirIsim => 'Gee jou storie \'n treffende naam';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'SPESIALE BOODSKAP VIR $userName';
  }

  @override
  String get henuzBirBolumYok => 'Daar is nog geen hoofstukke nie';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabies';
  }

  @override
  String get mesajlarCodex => 'Boodskappe - Codex';

  @override
  String get kullaniciAdiHandle => 'Gebruikersnaam (@handle)';

  @override
  String get appStoreUzerinden => 'via App Store';

  @override
  String get anaKarakterler => 'HOOFKARAKTERS';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.kostemuntstuk';
  }

  @override
  String get baslik => 'TITEL *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Die skrywer sal die volgende hoofstuk skryf volgens die opsie met die meeste stemme! ($poll.totalVotes stemme uitgebring)';
  }

  @override
  String get efektlerUygulaniyor => 'Effekte word toegepas...';

  @override
  String get muzikManuelOlarakDurduruldu =>
      'Die musiek is met die hand gestop.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Skryf \'n kort beskrywing wat lesers sal lok. Hierdie is die uitstalteks vir jou storie...';

  @override
  String get hikayeTaslagaAlindi => 'Storie opgestel';

  @override
  String hataEmessage(Object e) {
    return 'Fout: $e.boodskap';
  }

  @override
  String get motorBaslatilamadi => '(Enjin kon nie begin nie)';

  @override
  String get icgudumeGuvenirim => 'Ek vertrou my instink';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Ontsluit met $coinCost muntstuk';
  }

  @override
  String get kahramaninZihninden => 'UIT DIE GEES VAN DIE HELD';

  @override
  String get enCokOkunanlar => 'MEESTE GELEES';

  @override
  String get birKullanici => '\'n gebruiker';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Ja! As skrywer kan jy stemnotas by jou hoofstukke voeg. Lesers kan na die skrywer se stemnoot luister terwyl hulle die hoofstuk lees. Hierdie kenmerk versterk die leser-skrywer-band.';

  @override
  String get fransizcaFrancais => '🇫🇷 Frans (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Konfigurasie laai fout: $e';
  }

  @override
  String get populerYazarlar => 'Gewilde skrywers';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Skryf nuwe fiksie, rig hoofstukke en laat jou lesers groei.';

  @override
  String yorumHatasiE(Object e) {
    return 'Opmerkingfout: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Passievolle liefdes, onvergeetlike ontmoetings en intense emosies';

  @override
  String get premiumOnly => 'Slegs Premium';

  @override
  String get seniEnIyiTanimlayan => 'Watter kenmerk definieer jou die beste?';

  @override
  String get uyeliginizAktif => 'Jou lidmaatskap is aktief';

  @override
  String get cografiKonum => 'GEOGRAFIESE LIGGING';

  @override
  String get kararNoktasi => 'BESLUITPUNT';

  @override
  String get example1WeekEarly =>
      'Voorbeeld: 1 week vroeë toegang tot hoofstukke, karakternaamregte...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Gebruik die linkerpaneel om boodskappe te begin stuur of \'n nuwe gesprek oop te maak.';

  @override
  String get editorunVitrini => 'REDAKTEUR SE STOON';

  @override
  String get paylastiginBirSeyiBegendi => 'hou van iets wat jy gedeel het';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Jy kan nie met hierdie gebruiker interaksie hê nie.';

  @override
  String get str0Coin => '] ?? 0 MUNTSTUK';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count gebruikers (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'roep om hulp';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Magiese koninkryke, drake en legendariese reise';

  @override
  String get bolumBitirmeOrani => 'Departement Voltooiingskoers';

  @override
  String get yetersiz => 'ONVOLDOENDE';

  @override
  String get alintiBegeni => 'Haal aan / hou van';

  @override
  String get sonAktiviteler => 'NUUTSTE AKTIWITEITE';

  @override
  String get codexOrijinal => 'CODEX OORSPRONKLIK';

  @override
  String get ingiltere => 'engeland';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Verhoog jou geloofwaardigheid deur \'n geverifieerde outeurkenteken te kry.';

  @override
  String get gunlukOkuma => 'Daaglikse lees';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Stuur boeiende kennisgewings met emoji\'s om gebruikers na die toepassing te lok.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Voeg \'n meningspeiling aan die einde van die afdeling by waar lesers kan stem.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Teks onttrekking fout: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Uitvoerfout: $e';
  }

  @override
  String get yasDagilimi => '🎂 OUDERDOMSVERSPREIDING';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Inkomstewenk: Jou omskakelingskoers is op $conversionRate.toStringAsFixed(1)%! Muntstukkoste per episode: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Premium statuskontrole het misluk: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 GESLAGVERSPREIDING';

  @override
  String get birKullanici1 => '\'n Gebruiker';

  @override
  String get henuzBirMesajlasmaGecmisi =>
      'Daar is nog geen boodskapgeskiedenis nie.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM luisteraar fout: $e';
  }

  @override
  String get normalBolumUcreti => 'Normale afdelingsfooi';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Storiebeskrywing is nog nie bygevoeg nie.';

  @override
  String get sesNetlestirme => 'Stemverheldering';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Omslagprent-keusefout: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Voeg by versameling';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Gestuur!';
  }

  @override
  String get seviyeAtladin => 'JY HET VLAK OP HET! 🎉';

  @override
  String get birGruptaHangiRolu => 'Watter rol speel jy in \'n groep?';

  @override
  String get finansMagaza => 'FINANSIES & WINKEL';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Jy kan wissel tussen Nagmodus en Dagmodus deur die temawisselskakelaar van die laaikieslys in die spyskaart regs bo te gebruik.';

  @override
  String get enCokTakipciliYazarlar => 'MEES GEVOLGDE OUTEURS';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.van(konteks)!.paragraaf $AppLocalizations! + 1 - $AppLocalizations.of(konteks)!.voiceNotesEtiket';
  }

  @override
  String get bolumunuHediyeEtti => 'Hy het sy deel geskenk!';

  @override
  String get firtinaHerSeyiYok =>
      'Die storm het alles vernietig. Jy is nou die nuwe heerser van hierdie eiland...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Lees hierdie wonderlike interaktiewe storie in die Codex-toepassing: $storyTitle';
  }

  @override
  String get akisKayip => 'Vloei en verlies';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Tendenshaalfout: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'Geen biografie is nog bygevoeg nie.';

  @override
  String get coinprice => 'muntprys';

  @override
  String get sonYildizGemisi => 'Die Laaste Sterrenskip';

  @override
  String get iyiBirBaslikVe =>
      '’n Goeie titel en opsomming lok jou leser 60% meer. Skryf kort en boeiend.';

  @override
  String get profileimg => 'profielImg';

  @override
  String get ozgurluk => 'vryheid';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'As jy vertrek, sal jou registrasie uitgevee word. Is jy seker?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Spesiale premium-kenteken verskyn op jou profiel en opmerkings.';

  @override
  String get isvicre => 'Switserland';

  @override
  String bolumDocid(Object doc) {
    return 'Afdeling $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'MEESTE KOMMENTAAR';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Die eerste stappe van lewe op die rooi planeet.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Kletsskeppingsfout: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Daar is nog geen gedetailleerde kroniek of verduideliking oor hierdie streek nie.';

  @override
  String get yukle => 'Laai op';

  @override
  String get efsaneOlarakHatirlananBir =>
      'Met \'n held wat as \'n legende onthou word';

  @override
  String get hataOlustu1 => 'Fout het voorgekom:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Jy kan van voor af begin of jou storie binne sekondes opstel deur ons klaargemaakte sjabloon te gebruik.';

  @override
  String get girisYapKayitOl => 'Teken in / Teken in';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Boodskap op die voorgrond ontvang: $message.kennisgewing?.titel';
  }

  @override
  String get odayiYenidenAdlandir => 'Hernoem kamer';

  @override
  String get onemliBilgilendirme => '⚠️ BELANGRIKE INLIGTING';

  @override
  String get isimsizDugum => 'Ongetitelde Node';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 maande gelede';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Dateer jou rekeningwagwoord veilig op.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Jy het nog geen leesgeskiedenis nie.\\nBegin \'n storie lees!';

  @override
  String bolumI11(Object i) {
    return 'Afdeling $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'RISIKANTE VERLAATINGSPUNT';

  @override
  String get gizliGucSessizceHallederim =>
      'Versteekte krag – ek hanteer dit rustig';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Toe jy jou oë oopmaak, het jy jouself op \'n onbekende eiland bevind. Daar is twee paaie voor jou...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Welkom, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google-aanmeldfout: $e';
  }

  @override
  String get cikVeSil => 'Sluit en verwyder';

  @override
  String get codexIkiAnaHikaye =>
      'Codex bied twee hoofstorieformate:\\n\\n• Normale storie: Skryf hoofstukke in tradisionele boekstyl.\\n• Kletsverhaal: Storievertelling in boodskapformaat (WhatsApp-styl dialoog).\\n\\nJy kan hoofstukke in beide formate byvoeg, redigeer en publiseer.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Codex Premium maandelikse intekening verskaf:\\n\\n• Advertensievrye ervaring\\n• 45 Codex Coins elke maand\\n• Eksklusiewe premium-kenteken op jou profiel en opmerkings\\n\\nIntekening word deur Google Play bestuur.';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X Gebruikersnaam';

  @override
  String get bolumSayisi => 'Aantal episodes';

  @override
  String get kitaplikta => 'in die biblioteek';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Lys 2 verskillende besluite wat die leser kan neem.';

  @override
  String get yazarOnaylariMaviTik => 'Skrywergoedkeuring (Blou regmerkie)';

  @override
  String get yayinlananHikaye => 'GEPUBLISEERDE STORIE';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Klik hierbo om \'n spesiale aankondiging te wys aan gebruikers wat die toepassing oopmaak.';

  @override
  String get yayinlaniyor => 'Publiseer tans …';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price Muntstuk/maand';
  }

  @override
  String get farkliHesaplaGirisYap =>
      'Meld aan/Teken uit met \'n ander rekening';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Hierdie boodskap sal sonder uitsondering aan alle gebruikers op die platform gestuur word. Gebruik asseblief versigtig.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Tyd raak min. Sal ons die waarheid vind?';

  @override
  String get yazarStudyosu1 => 'SKRYWER STUDIO';

  @override
  String get secki => 'KEURING';

  @override
  String get danismanPlanYaparim => 'Konsultant — Ek maak planne';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Toe ek op die laaste rand van die heelal staan, was daar niks oor om na terug te kyk nie. Net \'n fluistering en \'n blink herinnering.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Stemmemo-oplaaifout: $e';
  }

  @override
  String get herTurluSoruVe => 'Vir enige vrae en voorstelle';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Ligte reën en lofi-ritme in harmonie met lesers in stil kamer';

  @override
  String get profilCodex1 => '- Profiel - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Musiekspeelfout: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Tik die opmerking-ikoon onderaan die leesskerm om \'n opmerking oor die hoofstuk te skryf. Jy kan ook \'n paragraaf kies om \'n inlyn-opmerking direk op daardie spesifieke afdeling te laat.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Gister $DateFormat.Hm().format(datum)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 Oogrus (blouligfilter)';

  @override
  String get podcastTarzi => 'podcast styl';

  @override
  String get tumHikayeler => 'Alle stories';

  @override
  String get baslangic => 'Begin';

  @override
  String get kararAnketiEkle => 'Voeg Besluitopname by';

  @override
  String get buttonInTheBottom =>
      'knoppie in die onderste kieslys om \'n nuwe storie te skep. Voeg \'n titel, omslagprent, kategorie, etikette en karakterinligting by. Kies dan tussen';

  @override
  String get dileGoreBildirimGonder => 'STUUR KENNISGEWING PER TAAL';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Klik \'n storie op die tuisblad of in die Verken-afdeling. Op die storie detail bladsy';

  @override
  String get oGeceSokakLambalari2 =>
      'Die straatligte het nooit daardie aand uitgegaan nie. Maar die duisternis was skerper as ooit...';

  @override
  String get interaktif => 'interaktief';

  @override
  String get codexYazari => 'Kodeks Skrywer';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Kon nie Swipes lees nie (kontroleer reëls): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Deur op hierdie skrywer in te teken, kry jy toegang tot eksklusiewe episodes, inhoud agter die skerms en skrywersgemeenskapsvoorregte.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.in uur gelede';
  }

  @override
  String get comez => 'beginner';

  @override
  String get introduceTuCorreoPara =>
      'Stel jou correo para recibir un enlace de restablecimiento bekend.';

  @override
  String get dileGoreBildirim => 'Kennisgewing volgens taal';

  @override
  String get topluAlimdaBolumUcreti => 'Afdelingsfooi vir grootmaataankope';

  @override
  String get fotograf => 'foto';

  @override
  String get donusumOrani => 'Omskakelingkoers';

  @override
  String get kategoriSecin => 'Kies kategorie';

  @override
  String get netGelirYazaraKalan => 'Netto inkomste (Restant aan outeur)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'In hoofstukke met oudiovertelling word \'n premium oudiospeler oopgemaak. Dit bied kenmerke soos karaoke-styl teksopsporing, gelykmaker, boekmerke, spoedbeheer, slaaptydhouer en aflaaie.';

  @override
  String get geceOkumalari => 'Naglesings';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      '\'n Eksklusiewe kenteken verskyn op jou profiel en opmerkings.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'Hierdie storie is gratis. Verander prysopsies in instellings om munte te begin verdien.';

  @override
  String get kullaniciDuzeltildi => '] gebruiker reggestel.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Alles hier is baie anders as wat dit lyk...';

  @override
  String get genelBakis => 'OORSIG';

  @override
  String countKisi(int count) {
    return '$count mense';
  }

  @override
  String hataE1(Object e) {
    return 'Fout: $e';
  }

  @override
  String get secenekB => 'Opsie B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:sê|hy het gevra|geskreeu|gefluister|gesê)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODEX MUNT';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins is die virtuele geldeenheid in die toepassing. Jy kan dit verdien deur:\\n\\n• Daaglikse aanmelding\\n• Verhale te lees\\n• Verlaat\\n• Prestasiekentekens te verdien\\n• Hoog op die ranglys te rangskik\\n\\nJy kan ook munte by die Muntwinkel koop via Google Play.';

  @override
  String get yonetDuzenle => 'Bestuur en wysig';

  @override
  String get sonSoruSeninHikyen => 'Laaste vraag: Hoe moet jou storie eindig?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Jy kan begin lees deur die knoppie te druk. Jy kan die teksgrootte, lettertipe, reëlspasiëring en leestema (Lig, Donker, Sepia, Papier) op die leesskerm verander.';

  @override
  String get tamamlandi1 => 'voltooi';

  @override
  String get takipciler => 'volgelinge';

  @override
  String get dugum => 'Nodus';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Sluit by ons aan om jou eie storie te skryf, met die gemeenskap te bespreek en meer.';

  @override
  String get premiumEserinizBulunmuyor => 'Jy het nie \'n premium werk nie';

  @override
  String get huzun => '#hartseer';

  @override
  String get buyukSavaslarVeZaferler => 'Groot gevegte en oorwinnings';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTIEK] ProfileCheckWrapper -> Keer volledige profielskerm terug';

  @override
  String get takipEt => 'VOLG';

  @override
  String get noPremiumStoriesYet => 'Nog geen premium stories nie';

  @override
  String get turkceTr => 'Turks (TR)';

  @override
  String get islemler => 'Transaksies';

  @override
  String get dengeliOkuma => 'GEBALANSEERDE LEES';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Die skaduwees van die verlede volg ons...';

  @override
  String get ortKalmaSuresi => 'Gem. Lengte van verblyf';

  @override
  String get kufur1 => 'vloek 1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Afdeling: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Help hierdie skrywer om beter stories te produseer en nuwe wêrelde te skep deur hom te ondersteun! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Koppel joune aan \'n gepubliseerde storie van jou.';

  @override
  String get aktifKullanicilarGorecek => 'Aktief (Gebruikers sal sien)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders lees in hierdie afdeling';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Ontdek - Codex';
  }

  @override
  String get butonunaTiklayin => 'Klik op die knoppie.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'Ek het \'n groot geheim om jou te vertel... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount mense lees tans hierdie storie saam met jou';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Besprekings - Kodeks';
  }

  @override
  String get channelNameOnProfile => 'Kanaalnaam op profiel';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Aanvanklike boodskapfout: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'AKTIEWE LEES-URE VAN DIE DAG';

  @override
  String get profilimCodex => 'My profiel - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Deur te klik, kan jy al die stories sien wat jy gelees het, die laaste episode wat jy opgehou het en jou leestyd.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTIEK] ProfileCheckWrapper -> Keer hoofskerm terug!';

  @override
  String get bunuOkuyanlarSunuDa => 'Mense wat dit lees, lees dit ook';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Bestuur die aankondigings wat verskyn wanneer gebruikers die toepassing of webwerf oopmaak, hul tydsduur en kyk/klikkoerse hier.';

  @override
  String get banaGercektenGuveniyorMusun => 'Vertrou jy my regtig?';

  @override
  String get yazaski => 'Somerliefde';

  @override
  String get kagit1 => 'papier';

  @override
  String get chaptersWithAudioNarration =>
      'Hoofstukke met klankvertelling maak \'n premium klankspeler oop met karaoke-styl teksopsporing, \'n gelykmaker, boekmerke, spoedbeheer, slaaptydhouer en aflaaiopsies.';

  @override
  String get isimsizEser => 'Titellose werk';

  @override
  String get henuzHikayeBulunamadi => 'Nog geen stories gevind nie';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Verken - Kodeks';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Die geluid wat jy hoor as jy jou oë toemaak, is eintlik die stille gil van die verlede.';

  @override
  String get kullaniciYok => 'Geen gebruikers nie!';

  @override
  String get str1824Yas => '18 - 24 Jaar';

  @override
  String get yorumOrani => 'Kommentaarkoers';

  @override
  String get isimsizKitap => 'Boek sonder titel';

  @override
  String get muzikJustaudioIleBaslatildi => 'Musiek het begin met just_audio.';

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
    return '~$calculatedPricePerChapterWithDiscount Munte';
  }

  @override
  String get sistemYapilandirma => 'STELSEL & KONFIGURASIE';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinute minute gelede';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'Wat doen jy in jou vrye tyd?';

  @override
  String get ara => 'Soek...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours ure gelede';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Munte';
  }

  @override
  String get acilisPopupDuyurulari => 'Opening van opspringaankondigings';

  @override
  String get zorBirKararVermek =>
      'Jy moet \'n moeilike besluit neem. Wat jy ook al doen?';

  @override
  String get paylastiginBirSeyiBegendi1 => '] hou van iets wat jy gedeel het.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'Laat hom die geheime deur in die kasteel oopmaak';

  @override
  String get sistemMesaji => 'Stelselboodskap';

  @override
  String get codex => 'Kodeks ✨';

  @override
  String get hedefDil => 'Doeltaal';

  @override
  String get ozet => 'OPSOMMING';

  @override
  String get satislar => 'VERKOPE';

  @override
  String get odemeler => 'BETALINGS';

  @override
  String get magaza => 'WINKEL';

  @override
  String get belirtmekIstemiyorum => 'Verkies om nie te sê nie';

  @override
  String get sohbetEt => 'Gesels';

  @override
  String get begeni => 'Soos';

  @override
  String get yeniYanit => 'Nuwe Antwoord';

  @override
  String get konumIzniReddedildi => 'Liggingtoestemming geweier';

  @override
  String get harikaBirHikayeYaz => 'Skryf \'n wonderlike storie!';

  @override
  String get paylas => 'Deel';

  @override
  String get yolunSonuBelirsiz => 'Die einde van die pad is onseker...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Verdien, aankoop en verantwoordelikhede';

  @override
  String get codexWrapped1 => 'Kodeks toegedraai';

  @override
  String get memberAddedSuccessfully => 'Lid suksesvol bygevoeg!';

  @override
  String get addMember => 'Voeg lid by';

  @override
  String get searchByUsername => 'Soek volgens gebruikernaam...';

  @override
  String get shareChannel => 'Deel kanaal';

  @override
  String get addMembers1 => 'Voeg lede by';

  @override
  String get editChannel1 => 'Wysig kanaal';

  @override
  String get deleteChannel => 'Vee kanaal uit';

  @override
  String get thisActionCannotBeUndone =>
      'Hierdie handeling kan nie ontdoen word nie';

  @override
  String get deleteChannel1 => 'Vee kanaal uit?';

  @override
  String get leaveChannel => 'Verlaat kanaal';

  @override
  String get youWillNoLongerReceiveMessages =>
      'Jy sal nie meer boodskappe ontvang nie';

  @override
  String get leaveChannel1 => 'Verlaat kanaal?';

  @override
  String get inviteOthersToJoin => 'Nooi ander om aan te sluit';

  @override
  String get channelId => 'Kanaal-ID';

  @override
  String get channelIdCopiedToClipboard => 'Kanaal-ID is na knipbord gekopieer';

  @override
  String get channelOwner => 'KANAAL EIENAAR';

  @override
  String get roomManagement => 'KAMER BESTUUR';

  @override
  String get changePassword1 => 'Verander wagwoord';

  @override
  String get detayPaneli => 'Detail Paneel';

  @override
  String get dilLanguage => 'Taal';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Herstel stelsel';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Skryf \'n treffende sin of aanhaling om lesers te lok.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Jy kan \'n kort onderskrif of konteks byvoeg.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Laai \'n pasgemaakte agtergrondfoto op of pas kleurgradiënte aan.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'Gee jou storie \'n treffende naam';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Ek besit die kopiereg van hierdie storie.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Hierdie storie bevat volwasse inhoud.';

  @override
  String get codexOriginals1 => 'Codex Originals';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Mees gelees en bespreekte stories deur die gemeenskap';

  @override
  String get enCokOkunan10Hikaye => 'Top 10 mees gelese stories';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Magie, avontuur, skool en meesleurende heelalle';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Hoogaangeskrewe, versteekte juwele wat wag om ontdek te word';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Bestuur jou rekeningsekuriteit en gebruikervoorkeure.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Verdien uit jou werke, gradeer jou skrywerstatus op en sluit aan by geleenthede.';

  @override
  String get toplulukEtkinlikler => 'Gemeenskap en geleenthede';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Platformreëls, gebruiksvoorwaardes en privaatheidsbeleide.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Toegang tot stelselbestuur-, moderering-, finansies- en vertoonhulpmiddels.';

  @override
  String get kutuphane => 'Biblioteek';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'Skep \'n roman of storiefiksie';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Hierdie kanaal is vir inprogram-waarskuwings.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Stuur emoji-kennisgewings gebaseer op toesteltaal.';

  @override
  String get addPeopleToRoom => 'Voeg mense by kamer';

  @override
  String get searchMembers1 => 'Soek lede';

  @override
  String get noAccessibleMembersFound => 'Geen toeganklike lede gevind nie.';

  @override
  String get roomName => 'Kamer Naam';

  @override
  String get categoryName => 'Kategorie Naam';

  @override
  String get voiceRoomFree => 'Stemkamer (gratis)';

  @override
  String get imageUrlOptional => 'Prent-URL (opsioneel)';

  @override
  String get perdePitch => 'Toonhoogte';

  @override
  String get syncStats => 'Sinkroniseer statistieke';

  @override
  String get shareToChannel => 'Deel na kanaal';

  @override
  String commentCountYorum(int count) {
    return '$count Opmerkings';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Stories • $stories Volgers';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Geskep met Codex';
  }

  @override
  String priceCoinAy(String price) {
    return '$price Muntstukke/maand';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes min';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Woorde';
  }

  @override
  String durumStatus(String status) {
    return 'STATUS: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'LOGO GROOTTE: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'DATUM: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Tik \'n merker en druk Enter';

  @override
  String get karakterAdiYazipEnterBasin => 'Tik \'n karakternaam en druk Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Eksklusiewe reeks wat jy net op Codex kan lees';

  @override
  String codexWrappedYear(String year) {
    return 'Kodeks toegedraai $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 Kodeks toegedraai $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'Merker $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'Ek is $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ Stelsel herstel: $result';
  }

  @override
  String get varsayilan => 'VERSTAND';

  @override
  String get ornBolum4tenDiyalog =>
      'Bv. \'n Onvergeetlike dialoog uit Hoofstuk 4...';

  @override
  String get profilFotografiSubtitle =>
      'Omsendbrief avatar wat in jou stories en opmerkings sal verskyn.';

  @override
  String get kapakFotografiSubtitle =>
      'Wye visuele om bo-aan jou profiel te verskyn. Aanbeveel: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName het vir jou die hoofstuk \"$senderName\" geskenk!';
  }

  @override
  String get birOkur => '\'n Leser';

  @override
  String get codysStudyo => 'CODY SE STUDIO';

  @override
  String get yeniCodysTeaserOlustur => 'Skep nuwe Cody\'s Teaser';

  @override
  String get codysYayinla => 'Publiseer Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Publiseer Cody\'s Teaser op Explore';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Storieverbinding (opsioneel)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Koppel jou Cody se teaser aan een van jou gepubliseerde stories.';

  @override
  String get alintiTeaserMetni => '2. Kwotasie & Teaser teks';

  @override
  String get yazarNotuAciklama => '3. Skrywernota/beskrywing (opsioneel)';

  @override
  String get gorselDegradeTasarimi => '4. Visuele & Gradiëntontwerp';

  @override
  String get bagimsizCodys => 'Onafhanklike Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Jy het geen gepubliseerde stories nie. Jy kan ook Cody\'s onafhanklik publiseer.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Jy moet aanmeld om \'n Cody\'s te deel.';

  @override
  String get codysBasariylaYayinlandi => 'Cody is suksesvol gepubliseer! 🎉';

  @override
  String get codysOlusturCodex => 'Skep Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Is jy seker jy wil nodus \"$title\" uitvee?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" uitgevee.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Lees hierdie wonderlike interaktiewe storie op Codex-toepassing: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Skryf \'n kort beskrywing om lesers te boei. Hierdie is die uitstalteks vir jou storie...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Wagwoord kon nie geskep word nie: $error';
  }

  @override
  String get buradanBaslaUst => '1. BEGIN HIER';

  @override
  String get hikayeSonuUst => 'STORIE EINDE';

  @override
  String get kararNoktasiUst => 'BESLUITPUNT';

  @override
  String get son => 'Einde';

  @override
  String get eksik => 'Vermis';

  @override
  String get baslikZorunlu => 'TITEL *';

  @override
  String get kategoriZorunlu => 'KATEGORIE *';

  @override
  String get dilZorunlu => 'TAAL *';

  @override
  String get hedefKitle => 'TEikengehoor';

  @override
  String get kapakResmiUst => 'VOORBLADBEELD';

  @override
  String get orijinal => 'Oorspronklik';

  @override
  String get isimsizHikaye => 'Ongetitelde storie';

  @override
  String get azOnce => 'Netnou';

  @override
  String get begen => 'Soos';

  @override
  String get yorum => 'Lewer kommentaar';

  @override
  String get hediye => 'Geskenk';

  @override
  String get geri => 'Terug';

  @override
  String get yetiskin => 'Volwasse';

  @override
  String get karakterler => 'Karakters';

  @override
  String get evet => 'Ja';

  @override
  String get hayir => 'Nee';

  @override
  String get genel => 'Algemeen';

  @override
  String get detaylar => 'Besonderhede';

  @override
  String get ayarlar => 'Instellings';

  @override
  String get yeniHikayeOlustur => 'Skep nuwe storie';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Definieer die basiese inligting van jou storie';

  @override
  String get anonim => 'Anoniem';

  @override
  String get bolumlerUpper => 'HOOFSTUKKE';

  @override
  String get yazarUpper => 'OUTEUR';

  @override
  String get yorumlarUpper => 'KOMMENTAAR';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'INTERAKTIEF';

  @override
  String get goruntulenmeStat => 'Uitsigte';

  @override
  String get begeniStat => 'Hou van';

  @override
  String get yorumStat => 'Kommentaar';

  @override
  String get kelimeStat => 'Woorde';

  @override
  String get okumaStat => 'Lees Tyd';

  @override
  String get yayinTarihiLabel => 'Gepubliseer datum';

  @override
  String get durumLabel => 'Status';

  @override
  String get dilLabel => 'Taal';

  @override
  String get telifLabel => 'Kopiereg';

  @override
  String get hedefKitleLabel => 'Teikengehoor';

  @override
  String get kelimeSuffix => 'woorde';

  @override
  String get dakikaSuffix => 'min';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return 'Hoofstuk $number';
  }

  @override
  String get badgeOriginal => 'OORSPRONKLIK';

  @override
  String get readsCountSuffix => 'Lees';

  @override
  String get likesCountSuffix => 'Hou van';

  @override
  String get collectionNightReadsTitle => 'Nag Lees';

  @override
  String get collectionNightReadsSubtitle =>
      'Meeslepende raaisel- en rillerverhale voor slaaptyd';

  @override
  String get collectionEpicWorldsTitle => 'Epiese wêrelde';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Magiese koninkryke, drake en legendariese reise';

  @override
  String get collectionHeartbeatTitle => 'Hartklop';

  @override
  String get collectionHeartbeatSubtitle =>
      'Passievolle romanse, onvergeetlike ontmoetings en intense emosies';

  @override
  String get tagTrailers => '🎬 Sleepwaens';

  @override
  String get tagAudio => '🎙️ Oudio';

  @override
  String get tagNewDiscoveries => '✨ Nuwe ontdekkings';

  @override
  String get startCodysFeed => 'Begin Cody\'s Feed';

  @override
  String get firstChapter => 'Hoofstuk 1';

  @override
  String get untitledBook => 'Boek sonder titel';

  @override
  String get tagGlobal => 'Wêreldwyd';

  @override
  String get enYeni => 'Nuutste';

  @override
  String get sonuc => 'Resultate';

  @override
  String get aboutUs => 'Oor ons';

  @override
  String get rules => 'Gemeenskapsreëls';

  @override
  String get contact => 'Kontak & Ondersteuning';

  @override
  String get legalNotice => 'Regskennisgewing';

  @override
  String get aboutUsTitle => 'Oor Codex';

  @override
  String get aboutUsContent =>
      'WELKOM BY CODEX - DIE TOEKOMS VAN DIGITALE STORIEVERTELLING\n\n1. WIE IS ONS\nCodex is \'n volgende generasie interaktiewe storielees- en kreatiewe skryfplatform wat ontwerp is vir lesers en skrywers wêreldwyd. Ons meng meesleurende visuele ontwerp, takgebaseerde narratiewe keusemeganika, gemeenskapsbesprekings en skepper-monetisering in \'n naatlose kruisplatform-ervaring wat beskikbaar is op die web, iOS en Android.\n\n2. INTERAKTIEWE LEES ERVARING\n- Leserkeuses: Vorm die storielyn by belangrike aansluitingspunte en verken alternatiewe eindes.\n- Cody Short Quotes: Ontdek boeiende storie-oomblikke, aanhalings en teasers wat met pasgemaakte gradiëntkaarte gemaak is.\n- Oudio en vertelling: Luister na stories met \'n ryk vertellingklank en meeslepende klankbaanweergawe.\n- Regstreekse besprekings en inlyn-kommentaar: Maak kontak met mede-lesers direk binne hoofstukparagrawe.\n\n3. VIR SKRYWERS & SKEPPERS\n- Skepper-monetisering: Verdien inkomste uit u verhale deur premium hoofstukslotte, leserwenke en eksklusiewe skrywersintekeninge.\n- Skepperateljee: Stel stories op, bestuur karakterblaaie, stel taknodusse op, spoor ontledings na en pas hoofstukontsluitingpryse aan.\n- Geverifieerde outeurkentekens: bou reputasie, kry ontdekbaarheid op gewilde reklameborde, en onttrek verdienste direk na jou bankrekening.\n\n4. GLOBALE TOEGANKLIKHEID\nCodex is gelokaliseer in 60 wêreldtale met onmiddellike vertaling en responsiewe webontwerp, wat storievertellers en lesers oor elke kontinent bemagtig.\n\nMissie: Om elke stem te bemagtig om hul storie te vertel en lesers te voorsien van grenslose meeslepende wêrelde.';

  @override
  String get communityRulesTitle => 'Gemeenskapsriglyne en inhoudreëls';

  @override
  String get communityRulesContent =>
      'CODEX GEMEENSKAPSRIGLYNE EN INHOUDSBELEID\nLaas opgedateer: 2026\n\n1. RESPEK EN VEILIGHEID\nCodex is \'n verwelkomende gemeenskap vir kreatiewe uitdrukking. Ons handhaaf geen toleransie vir:\n- Teistering, afknouery, dreigemente of haatspraak wat ras, etnisiteit, godsdiens, gestremdheid, geslag of seksuele oriëntasie teiken.\n- Doxxing, deel van private persoonlike besonderhede, of verpersoonliking van ander individue of skeppers.\n\n2. INTELLEKTUELE EIENDOM & OORSPRONKLIKE WERK\n- Jy behou 100% van jou intellektuele eiendomsregte vir oorspronklike stories wat op Codex gepubliseer is.\n- Plagiaat, kopiëring, vertaling sonder uitdruklike toestemming of die oplaai van werke met kopiereg is streng verbode.\n- Herhaalde kopieregskending lei tot permanente rekeningopskorting en inhoudverwydering.\n\n3. VOLWASSE & SENSITIEWE INHOUD\n- Verhale wat volwasse temas bevat (geweld, eksplisiete romanse, sielkundige rillers) moet behoorlik gemerk word met die 18+ Volwasse etiket by publikasie.\n- Ongemerkte eksplisiete inhoud of inhoud wat skade aan minderjariges behels, sal onmiddellik permanent uitgevee word.\n\n4. BILLIGE GEBRUIK & GEMEENSKAPSGEDRAG\n- Moenie kommentaarafdelings, besprekingsborde of leeslyste met promosieskakels of irrelevante inhoud strooi nie.\n- Manipulasie van leesmaatstawwe, kunsmatige stemversterking of bottering van rekeninge is streng verbied.';

  @override
  String get contactUsTitle => 'Kontak en hulpsentrum';

  @override
  String get contactUsContent =>
      'HET HULP NODIG OF HET VRAE? ONS IS HIER VIR JOU\n\n1. AMPTELIKE ONDERSTEUNING E-POS\nVir tegniese bystand, rekeningnavrae, betalings-/beursievrae of algemene terugvoer:\n- E-pos: hello@codexstories.com\n- Tipiese reaksietyd: Binne 24-48 werksure.\n\n2. ONDERSTEUNING VAN OUTEUR & VERIFIKASIE\nAs jy \'n skrywer is wat aansoek doen vir geverifieerde kentekenstatus, intekening-inkomstevennootskap of kontraknavrae:\n- Onderwerpreëlvoorvoegsel: [Skrywerondersteuning] of [Verifikasieversoek]\n- Stuur na: hello@codexstories.com\n\n3. KENNISGEWINGS VAN KOPIEREG EN DMCA-AFNEEM\nAs jy glo dat inhoud op Codex jou kopiereg skend, verskaf asseblief:\n- Identifikasie van die kopieregbeskermde werk.\n- URL/skakel van die inbreukmakende materiaal.\n- Bewys van eienaarskap en kontakinligting.\n- Stuur na: hello@codexstories.com met onderwerp [DMCA Kennisgewing].\n\n4. SOSIALE & GEMEENSKAP\nVolg ons amptelike kanale vir platformopdaterings, skryfkompetisies en leesuitdagings.';

  @override
  String get legalDisclosureFullContent =>
      'REGSINLIGTING, MONETISERINGSBELEID EN VRYWARING\nLaas opgedateer: 2026\n\n1. DIGITALE MUNTEKONOMIE\n- Munte wat binne Codex gekoop word, is virtuele inprogram-goedere wat uitsluitlik gebruik word om premium hoofstukke te ontsluit, wenk-outeurs en toegang tot eksklusiewe inhoud te verkry.\n- Virtuele munte het geen kontantekwivalent nie en kan nie terugbetaal of oorgedra word buite die platform nie.\n\n2. SKRYWERVERDIENSTE & ONTTREKKINGS\n- Geverifieerde skrywers wat munte verdien deur geslote hoofstukke, intekenaarpasse en wenke kan fiat-uitbetalings via die Writer Wallet aanvra.\n- Uitbetalingsversoeke is onderhewig aan minimum onttrekkingsdrempels, standaardverwerkingsverifikasie en streekbelastingregulasies.\n\n3. PLATFORMFOOI & BEDRYFSKOSTE\n- Codex behou \'n standaard platformfooi om bedienerinfrastruktuur, wolkdataberging, betalingsverwerkerkommissies en deurlopende kenmerkinstandhouding te dek.\n\n4. VRYWARING VAN AANSPREEKLIKHEID\n- Alle gebruikersgegenereerde stories, opmerkings en besprekings verteenwoordig slegs die sienings van hul onderskeie outeurs.\n- Codex waarborg nie dat die diens ononderbroke of foutvry sal wees nie, maar streef na maksimum betroubaarheid en data-integriteit.';

  @override
  String get webGuestBannerText =>
      'Meld asseblief aan om stories en hoofstukke oor Codex te lees.';

  @override
  String get storyPricingSettings => 'Storieprysinstellings';

  @override
  String get manageStory => 'Bestuur';

  @override
  String get notificationsSeoDesc =>
      'Codex Kennisgewings en Terugvoer Sentrum.';

  @override
  String get notificationsSubtitle =>
      'Aktiwiteit oor jou stories, leesinteraksies en gemeenskapsaankondigings';

  @override
  String get markAllReadSuccess => 'Alle kennisgewings gemerk as gelees.';

  @override
  String get supportAndFeedback => 'Ondersteuning en terugvoer';

  @override
  String get noNotificationsYet => 'Nog geen kennisgewings nie.';

  @override
  String get contactCodexTeam => 'Kontak Codex-span';

  @override
  String get contactCodexTeamDesc =>
      'Deel jou terugvoer, kenmerk-idees of tegniese probleme met ons.';

  @override
  String get feedbackSentSuccess =>
      'Jou terugvoer is suksesvol gestuur. Dankie!';

  @override
  String get loginToViewNotifications =>
      'Meld aan om jou kennisgewings te sien';

  @override
  String get leaderboardSeoDesc =>
      'Codex Leaderboard: Top-posisie skrywers, trending werke, en mees aktiewe lesers.';

  @override
  String get leaderboardSubtitle =>
      'Top-posisie skrywers, trending werke, en mees aktiewe lesers op Codex';

  @override
  String get metricReads => 'Lees';

  @override
  String get liste => 'Lys';

  @override
  String get alinti => 'Haal aan';

  @override
  String get kategorilerVeKanallar => 'Kategorieë en kanale';

  @override
  String get tartismaBaslatAciklama =>
      'Deel jou gedagtes met die gemeenskap, vra vrae of bespreek teorieë.';

  @override
  String get reklamKoduHtmlScript =>
      'Advertensiekode (HTML / Skrip / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'om vinnig te publiseer';

  @override
  String get gundemdekiKonular => 'Trending Onderwerpe';

  @override
  String get ilkTartismayiSenBaslat =>
      'Geen onderwerpe is nog hier oopgemaak nie. Wees die eerste om \'n bespreking te begin!';

  @override
  String get etiketEkleHint => 'Voeg merkers by (bv. #fantasie, #karakters)...';

  @override
  String get tartismaIcerigi => 'Besprekingsinhoud';

  @override
  String get hikayeBagla => 'Heg storie aan';

  @override
  String get reklamKoduHint =>
      'Plak jou <script>...</script> of <ins class=\'adsbygoogle\'>...</ins> kode hier';

  @override
  String get inceleDetay => 'Verken';

  @override
  String get sohbetlerdeAra => 'Soek in kletse...';

  @override
  String get bannerBaslik => 'Banier titel';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Aktiveer inheemse en skrifadvertensieplasings regoor die webwerf.';

  @override
  String get saatOnce => 'ure gelede';

  @override
  String get lutfenBirBaslikGirin => 'Voer asseblief \'n titel in';

  @override
  String get sponsorlu => 'Geborg';

  @override
  String get sponsorluIcerik => 'Geborgde inhoud';

  @override
  String get gorsel => 'Beeld';

  @override
  String get kanallardaAra => 'Soek in kanale...';

  @override
  String get sen => 'Jy';

  @override
  String get tartismaBasariylaOlusturuldu =>
      'Bespreking suksesvol gepubliseer!';

  @override
  String get oku => 'Lees';

  @override
  String get tartismaIcerikHint =>
      'Wat is jou gedagtes? Skryf besonderhede hier...';

  @override
  String get hikayeSec => 'Kies \'n storie';

  @override
  String get tartismaBasligiHint =>
      'Skryf \'n boeiende titel wat die hoofonderwerp opsom...';

  @override
  String get sponsorluIcerikAciklama =>
      'Samegestelde aanbevelings en uitgewer-aankondigings vir ons gemeenskap.';

  @override
  String get baglantiPanoyaKopyalandi => 'Skakel na knipbord gekopieer!';

  @override
  String get haftaninYazarlari => 'Skrywers van die Week';

  @override
  String get egik => 'Kursief';

  @override
  String get birHataOlustu => '\'n Fout het voorgekom';

  @override
  String get teoriVeInceleme => 'Teorie & Oorsig';

  @override
  String get yenile => 'Verfris';

  @override
  String get gorselEkle => 'Voeg prent by';

  @override
  String get ayarlarBasariylaKaydedildi => 'Instellings suksesvol gestoor!';

  @override
  String get lutfenBirIcerikGirin => 'Voer asseblief besprekingsinhoud in';

  @override
  String get yazarlarYukleniyor => 'Laai tans skrywers...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Pasgemaakte borg- / promosiebanierinstellings';

  @override
  String get sonucBulunamadi => 'Geen resultate gevind nie';

  @override
  String get ornekBannerAciklama => 'bv.: Ontdek nou ons nuwe fantasiereeks!';

  @override
  String get yeniBirTartismaBaslat => 'Begin \'n nuwe bespreking';

  @override
  String get iptal => 'Kanselleer';

  @override
  String get dakikaOnce => 'minute gelede';

  @override
  String get mesajlar => 'Boodskappe';

  @override
  String get toplulukKurallariKisa =>
      'Gebruik respekvolle taal, waarsku oor bederfies en respekteer kopiereg.';

  @override
  String get ornekBannerBaslik => 'bv.: Uitgestalte Boek van die Week';

  @override
  String get birKanalSecin => 'Kies \'n kanaal';

  @override
  String get reklamAyarlariniKaydet => 'Stoor advertensie-instellings';

  @override
  String get bannerHedefBaglanti => 'Banierteikenskakel (URL)';

  @override
  String get kanallar => 'Kanale';

  @override
  String get reklamlariEtkinlestir => 'Aktiveer advertensies';

  @override
  String get tartismaBasligi => 'Bespreking Titel';

  @override
  String get kalin => 'Vet';

  @override
  String get hikayeAraHint => 'Soek storietitel of skrywer...';

  @override
  String get bagliHikaye => 'Aangehegte storie';

  @override
  String get yeniBirSohbetBaslatin =>
      'Soek of gebruik die nuwe boodskapknoppie om met \'n leser of skrywer te begin gesels.';

  @override
  String get tartismayiYayinla => 'Publiseer Bespreking';

  @override
  String get profil => 'Profiel';

  @override
  String get yazarlikTavsiyesi => 'Skryfadvies';

  @override
  String get kod => 'Kode';

  @override
  String get reklamYonetimi => 'Advertensiebestuur';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Deel jou gedagtes, teorieë of vrae met die gemeenskap...';

  @override
  String get reklamYonetimiAciklama =>
      'Stel advertensie- en borgspasies regoor die webwerf op.';

  @override
  String get toplulukKurallari => 'Gemeenskapsriglyne';

  @override
  String get hikayeHakkinda => 'Oor Storie';

  @override
  String get bannerAciklama => 'Banier beskrywing';

  @override
  String get bannerGorselUrl => 'Banierprent-URL';

  @override
  String get direktMesajlar => 'Direkte boodskappe';

  @override
  String get kesfet => 'Verken';

  @override
  String get birSohbetSecin => 'Kies \'n klets';

  @override
  String get pulseSixtyLanguagesLiterature => 'Letterkunde in 60 Tale';

  @override
  String get pulseAudioStoriesAndNarration => 'Oudiostories en Vertellings';

  @override
  String get pulseInteractiveAndCoAuthored =>
      'Interaktief en Veelvuldige Outeurs';

  @override
  String get pulseWriterAndReaderClubs => 'Skrywers- en Lesersklubs';

  @override
  String get appleSignInAdminTitle => 'Meld aan met Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Wys of versteek die Meld aan met Apple-opsie vir web- en mobiele gebruikers.';

  @override
  String get secureAuthNote =>
      'Veilige en geënkripteerde aanmelding • Jou privaatheid word beskerm';

  @override
  String get kitapKulubu => 'Boekklub';

  @override
  String get yazarlikTavsiyeleri => 'Skryfraad';

  @override
  String get karakterAnalizi => 'Karakterontleding';

  @override
  String get evrenTasarimi => 'Wêreldbou';

  @override
  String get sesliHikayeler => 'Oudiostories';

  @override
  String get codexUyesi => 'Codex-lid';

  @override
  String get tartisma => 'Bespreking';

  @override
  String get tumAkis => 'Alle strome';

  @override
  String get populerVeTrend => 'Gewild & Neigend';

  @override
  String get benimBasliklarim => 'My onderwerpe';

  @override
  String get okur => 'Leser';

  @override
  String get anladim => 'VERSTAAN';

  @override
  String get baglantiyiKopyala => 'Kopieer Skakel';

  @override
  String get tartisBaglantiKopyalandi =>
      'Besprekingskakel na knipbord gekopieer!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Is jy seker jy wil hierdie opmerking uitvee?';

  @override
  String get yorumuSil => 'Vee Opmerking Uit';

  @override
  String get userProfileNotFoundDesc =>
      'Die gebruikersprofiel waarna jy soek bestaan nie of is uitgevee.';

  @override
  String get accountDeleted => 'Rekening Uitgevee';

  @override
  String get accountDeletedDesc =>
      'Hierdie gebruiker het hul rekening uitgevee of die rekening is nie meer aktief nie.';

  @override
  String get yazaraAboneOl => 'Teken in op Outeur';

  @override
  String get jetonPaketleri => 'Muntpakkette';

  @override
  String get codyBaglantisiKopyalandi =>
      'Cody\'s skakel na knipbord gekopieer!';

  @override
  String get seckinIcerik => 'Premium-inhoud';

  @override
  String get yazarProfilineGit => 'GAAN NA PROFIEL';

  @override
  String get kayitliKitaplar => 'Gestoorde Verhale';

  @override
  String get kutuphanemdeAraHint => 'Soek in biblioteek (titel, outeur)...';

  @override
  String get sonEklenenler => 'Onlangs Bygevoeg';

  @override
  String get sonOkunanlar => 'Onlangs Gelees';

  @override
  String get dilVeBolge => 'Taal & Streek';

  @override
  String get gorselIipucu => 'Beeld Wenk';

  @override
  String get galeriyiAc => 'Maak Galery Oop';

  @override
  String get versiyon => 'Weergawe';

  @override
  String get bugunKatildin => 'Vandag aangesluit';

  @override
  String get bugunKatildi => 'Vandag aangesluit';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Jy het nog geen intekeninge nie.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Jy kan op jou gunsteling skrywers inteken om hulle te ondersteun.';

  @override
  String get toplamAbonelik => 'Totale Intekeninge';

  @override
  String get sizeOzelAvantajlar => 'Jou Eksklusiewe Voordele:';

  @override
  String get bolumOkundu => 'hfst. gelees';

  @override
  String get kararSorusu => 'Besluit Vraag';

  @override
  String get kararSorusuOrnek => 'bv. Moet Sarah die deur oopmaak?';

  @override
  String get henuzAbonenizBulunmuyor => 'Jy het nog geen intekenare nie.';

  @override
  String get satinAlAction => 'KOOP';

  @override
  String get tumunuSatinAl => 'Koop Alle Hoofstukke';

  @override
  String get tumBolumleriTekSeferdeAc => 'Ontsluit alle hoofstukke tegelyk';

  @override
  String get tumBolumlerAcildi => 'Alle hoofstukke ontsluit! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'Pryse suksesvol opgedateer! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Stel pasgemaakte hoofstuk- en grootmaat-ontsluitpryse in';

  @override
  String get yetersizBakiyeHata =>
      'Onvoldoende balans of \'n fout het voorgekom.';

  @override
  String get readAction => 'Lees';

  @override
  String get inceleAction => 'Bekyk';

  @override
  String get yeniListeOlustur => 'Skep Nuwe Lys';

  @override
  String get koleksiyonOlusturuldu => 'Versameling geskep!';

  @override
  String get listeyiSil => 'Vee Lys Uit';

  @override
  String get listeSilindi => 'Lys uitgevee.';

  @override
  String get inLibrary => 'In Biblioteek';

  @override
  String get addToLibrary => 'Voeg by Biblioteek';

  @override
  String get harikaExclamation => 'Awesome!';

  @override
  String get abonelereSunulanAvantajlar => 'Voordele vir Intekenare:';

  @override
  String get toplamAbone => 'Totale Intekenare';

  @override
  String get communityNewsHeadline => 'Gemeenskapspuls';

  @override
  String get communityLiveBadge => 'REGSTREEKS';

  @override
  String communityUserJoined(String name) {
    return '$name het by Codex aangesluit! Welkom! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name het hul eerste boek gepubliseer: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name het \'n nuwe storie gedeel: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» is nou gewild! 🔥';
  }

  @override
  String get communityJustNow => 'Netnou';

  @override
  String get communityViewAction => 'Bekyk';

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
  String get exploreSubtitle => 'Ontdek stories, heelalle en skrywers';

  @override
  String get popularGenres => 'Gewilde Genres';

  @override
  String get genresCountSuffix => 'Genres';

  @override
  String get curatedBadge => 'Gekeur';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'IN DIE KOL';

  @override
  String get storyCountUnit => 'werke';

  @override
  String get codexOriginalBadge => 'CODEX OORSPRONKLIK';

  @override
  String get newReleases => 'Nuwe Vrystellings';

  @override
  String get popularAuthors => 'Gewilde Skrywers';

  @override
  String get anonymousUser => 'Anoniem';

  @override
  String get newBadge => 'NUUT';

  @override
  String get chapterDecisionPoll => 'HOOFSTUK-BESLUITPEILING';

  @override
  String get pollClosed => 'Gesluit';

  @override
  String pollSubtitleDesc(int count) {
    return 'Die skrywer kan die volgende hoofstuk vorm volgens die meeste stemme • $count stemme';
  }

  @override
  String pollVoteCount(int count) {
    return '$count stemme';
  }

  @override
  String get endOfChapterPollTitle => 'Hoofstuk-besluit / voorspellingspeiling';

  @override
  String get addEndOfChapterPoll => 'Voeg peiling by hoofstukeinde';

  @override
  String get endOfChapterPollDesc =>
      'Lesers kan stem oor storiekeuses aan die einde van die hoofstuk.';

  @override
  String get updateChapterAndPollDesc =>
      'Dateer veranderinge en peilingsinstellings op.';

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
