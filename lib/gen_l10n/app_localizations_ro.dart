// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get appName => 'Codex';

  @override
  String get codyTitle => 'a lui Cody';

  @override
  String get codySubtitle => 'Găsiți povești noi glisând';

  @override
  String get publish => 'Publicați';

  @override
  String get selectStoryOptional => '1. Selectați Povestea (Opțional)';

  @override
  String get noStoryNeeded =>
      'Nu trebuie să vă conectați postarea la o poveste.';

  @override
  String get independentPost => 'Posta independentă';

  @override
  String get selectColor => 'Selectați Culoare';

  @override
  String get sendMessage => 'Trimite ca mesaj';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nAm descoperit acest Cody grozav în aplicația Codex! ✨\nDescărcați acum: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Creați Cody';

  @override
  String get livePreview => 'PREVIEW LIVE';

  @override
  String get quoteHint => 'Scrie un citat izbitor aici...';

  @override
  String get gradientPresets => 'Presetări de gradient';

  @override
  String get codySuccess => 'Cody a adăugat cu succes! 🎉';

  @override
  String get codyEmpty => 'Nu există încă Codys.';

  @override
  String get saved => 'Salvat';

  @override
  String get savedTeasersSubtitle => 'Postările dvs. salvate';

  @override
  String get noSavedTeasers => 'Nu ai salvat încă nicio postare.';

  @override
  String get readingList => 'LISTA DE CITURI';

  @override
  String get premiumMembership => 'Abonament Premium';

  @override
  String get premiumBenefit => 'Citire și scriere nelimitate';

  @override
  String get readingHistory => 'Citirea Istoriei';

  @override
  String get coinStore => 'Magazin de monede';

  @override
  String get dayMode => 'Modul de zi';

  @override
  String get nightMode => 'Modul noapte';

  @override
  String get helpSupport => 'Ajutor și asistență';

  @override
  String get shareApp => 'Partajați aplicația';

  @override
  String get viewProfile => 'Vizualizați profilul';

  @override
  String get shareAppText =>
      'Codex - Platformă de citire și scriere a poveștilor\n\nDescoperă mii de povești, scrie-ți pe ale tale!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Descoperă';

  @override
  String get noDiscoverContent => 'Nu există încă conținut de descoperit.';

  @override
  String sharedTeaser(String title) {
    return 'A distribuit un Cody: $title';
  }

  @override
  String sentTo(String name) {
    return 'Trimis la $name';
  }

  @override
  String get sendToFriend => 'Trimite unui prieten';

  @override
  String get searchFriend => 'Cauta prieteni...';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Anulează';

  @override
  String get delete => 'Ștergeți';

  @override
  String error(String errorMessage) {
    return 'Eroare: $errorMessage';
  }

  @override
  String get loading => 'Se încarcă...';

  @override
  String get trendingStories => 'Povești în tendințe 🔥';

  @override
  String get bestOfWeek => 'Cel mai bun al săptămânii';

  @override
  String get bestOfWeekDesc => 'Cele mai citite saptamana aceasta';

  @override
  String get hiddenGems => 'Pietre prețioase ascunse';

  @override
  String get hiddenGemsDesc => 'Așteaptă să fie descoperit';

  @override
  String get shortAndSweet => 'Scurt & Dulce';

  @override
  String get shortAndSweetDesc =>
      'Povești pe care le poți termina într-o singură ședință';

  @override
  String get featuredCollections => 'Colecții prezentate';

  @override
  String get freshAuthors => 'PROAȘI AUTORI 🌟';

  @override
  String get waitingToBeDiscovered => 'AȘTEPTĂ PENTRU A FI DESCOPERIT 💎';

  @override
  String get whatsYourMood => 'Care este starea ta?';

  @override
  String get moodSad => 'Trist';

  @override
  String get moodExciting => 'Emotionant';

  @override
  String get moodRomantic => 'Romantic';

  @override
  String get moodScary => 'Înfricoșător';

  @override
  String get moodRelaxing => 'Relaxare';

  @override
  String get moodMysterious => 'Misterios';

  @override
  String get moodFunny => 'Amuzant';

  @override
  String get processing => 'Se procesează...';

  @override
  String get save => 'Salvați';

  @override
  String get update => 'Actualizare';

  @override
  String get add => 'Adăugați';

  @override
  String get close => 'Închide';

  @override
  String get send => 'Trimite';

  @override
  String get share => 'Distribuie';

  @override
  String get message => 'Mesaj';

  @override
  String get linkCopied => 'Link copiat în clipboard';

  @override
  String get edit => 'Editați';

  @override
  String get remove => 'Eliminați';

  @override
  String get unknown => 'Necunoscut';

  @override
  String get status => 'Stare';

  @override
  String get reject => 'Respinge';

  @override
  String get pay => 'Plătiți';

  @override
  String get price => 'Preț';

  @override
  String get yes => 'Da';

  @override
  String get no => 'Nu';

  @override
  String get all => 'Toate';

  @override
  String loginFailed(String error) {
    return 'Conectarea a eșuat: $error';
  }

  @override
  String generalError(String message) {
    return 'Eroare generală: $message';
  }

  @override
  String get googleUser => 'Utilizator Google';

  @override
  String get defaultBioReader => 'Salut, sunt un nou cititor!';

  @override
  String get defaultBioWriter => 'Salut, sunt un nou scriitor!';

  @override
  String get fillAllFields => 'Vă rugăm să completați toate câmpurile.';

  @override
  String get ageRestrictionError =>
      'Trebuie să aveți cel puțin 13 ani pentru a utiliza această aplicație.';

  @override
  String get unknownError =>
      'A apărut o eroare, vă rugăm să încercați din nou.';

  @override
  String get login => 'Autentificare';

  @override
  String get signup => 'Înscrieți-vă';

  @override
  String get email => 'E-mail';

  @override
  String get invalidEmail => 'Ați introdus o adresă de e-mail nevalidă.';

  @override
  String get username => 'Nume de utilizator';

  @override
  String get usernameHint => 'Ex: râme de carte';

  @override
  String get usernameLengthError => 'Cel puțin 4 caractere.';

  @override
  String get usernameSpaceError => 'Nu poate conține spații.';

  @override
  String get password => 'Parolă';

  @override
  String get passwordLengthError => 'Cel puțin 6 caractere.';

  @override
  String get gender => 'Gen';

  @override
  String get female => 'Femeie';

  @override
  String get male => 'Bărbat';

  @override
  String get preferNotToSay => 'Prefer să nu spun';

  @override
  String get birthDate => 'Data nașterii';

  @override
  String get select => 'Selectați';

  @override
  String get or => 'sau';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Nu ai un cont? Înscrieți-vă';

  @override
  String get haveAccountLogin => 'Aveți deja un cont? Autentificare';

  @override
  String get oneLastStep => 'Un ultim pas! 🎉';

  @override
  String get completeInfoToContinue =>
      'Completează-ți informațiile pentru a continua.';

  @override
  String get chooseUsername => 'Alegeți Nume de utilizator';

  @override
  String get completeRegistration => 'Înregistrare completă';

  @override
  String get loginNeededTitle => 'Conectare obligatorie';

  @override
  String get loginNeededSubtitle =>
      'Trebuie să vă autentificați pentru a efectua această acțiune.';

  @override
  String get signInWithGoogle => 'Conectați-vă cu Google';

  @override
  String get signInWithApple => 'Conectați-vă cu Apple';

  @override
  String get otherLoginOptions => 'Alte opțiuni de conectare';

  @override
  String get writerPortal => 'PORTALUL SCRIITORULUI';

  @override
  String get continuingStories => 'ÎN CARE';

  @override
  String get completedStories => 'COMPLETAT';

  @override
  String get saving => 'Se salvează...';

  @override
  String get storyPublished => 'POVESTE PUBLICATĂ!';

  @override
  String get draftCreated => 'S-A CREAȚI CIRCULĂ!';

  @override
  String get writeNewStory => 'SCRIEȚI O POVESTE NOUĂ';

  @override
  String get noCompletedStories => 'Încă nu aveți povești finalizate.';

  @override
  String get noStoriesYet => 'Încă nu aveți povești.';

  @override
  String get untitled => 'FĂRĂ TITLUL';

  @override
  String get draft => 'PROIECTA';

  @override
  String get createNewStory => 'CREAȚI O POVESTE NOUĂ';

  @override
  String get create => 'CREAȚI';

  @override
  String get selectCover => 'SELECTARE COPERTĂ';

  @override
  String get storyTitleLabel => 'TITLUL POVESTEI';

  @override
  String get categoriesLabel => 'CATEGORII (SELECTAȚI NUMAI 1)';

  @override
  String get selectCategory => 'SELECTARE CATEGORIA';

  @override
  String get selectCategorySingle => 'SELECTAȚI CATEGORIA (NUMAI 1)';

  @override
  String get heroes => 'EROI';

  @override
  String get addCharacterName => 'ADAUGĂ NUMELE PERSONALULUI';

  @override
  String get targetAudience => 'PUBLIC ȚINTĂ';

  @override
  String get adultLabel => 'ADULT (18+)';

  @override
  String get descriptionIntro => 'DESCRIERE / INTRO';

  @override
  String get writeIntroWithAI => 'Scrie intro cu AI';

  @override
  String get summaryHint =>
      'Scrieți o introducere sau un rezumat care să atragă cititorii...';

  @override
  String get addTagHint => 'Adăugați etichetă (apăsați Enter)';

  @override
  String get copyrights => 'DREPTURI DE AUTOR';

  @override
  String get copyrightType => 'TIP DE DREPT DE AUTOR';

  @override
  String get allRightsReserved => 'Toate drepturile rezervate';

  @override
  String get allRightsReservedDesc =>
      'Autorul deține toate drepturile asupra acestei lucrări. Nicio parte a acestuia nu poate fi reprodusă fără permisiune.';

  @override
  String get publicDomain => 'Domeniul Public';

  @override
  String get publicDomainDesc =>
      'Această lucrare nu are restricții de drepturi de autor. Oricine îl poate folosi, modifica și distribui.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (Atribuire)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Alții pot împărtăși și adapta această lucrare atâta timp cât acordă un credit adecvat autorului.';

  @override
  String get creativeCommonsNonCommercial => 'Creative Commons (Necomercial)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Alții pot împărtăși și adapta această lucrare numai în scopuri necomerciale, cu credit.';

  @override
  String get copyrightAccept =>
      'Am citit regulile privind drepturile de autor și sunt de acord că povestea mea este originală.';

  @override
  String get aiRequirementWarning =>
      'Vă rugăm să introduceți titlul, categoria și cel puțin un caracter pentru AI.';

  @override
  String get aiGenerating => 'AI scrie intro-ul poveștii... 🤖';

  @override
  String get introCreated => 'Intro creată! ✨';

  @override
  String get aiNoResponse => 'AI nu a putut răspunde.';

  @override
  String get draftManagement => 'MANAGEMENTUL PROIECTULUI';

  @override
  String get published => 'PUBLICAT';

  @override
  String get completed => 'COMPLETAT';

  @override
  String get storyCompletedMsg =>
      'Povestea va fi marcată ca TERMINATĂ.\nAceasta arată că povestea s-a terminat și nu vor mai veni capitole noi.\n\nPovestea se va muta în fila „Finalizat”.';

  @override
  String get storyContinuingMsg =>
      'Povestea va fi marcată ca ÎN CARE și mutată în fila „În curs”.';

  @override
  String get completeStoryQuestion => 'Povestea completă?';

  @override
  String get continueStoryQuestion => 'Continuați povestea?';

  @override
  String get storyCompletedSuccess => 'Povestea terminată! 🎉';

  @override
  String get storyReactivated => 'Povestea reactivată.';

  @override
  String get editStoryDetails => 'Editați detaliile poveștii';

  @override
  String get isStoryPaidQuestion => 'Va fi plătită această poveste?';

  @override
  String get publishing => 'Se publică...';

  @override
  String get storyPublishedSuccess => 'Povestea publicată!';

  @override
  String get chapterUpdated => 'Capitolul actualizat!';

  @override
  String get chapterAdded => 'Capitolul adăugat';

  @override
  String get wordCountBonus => '🌟 Peste 1000 de cuvinte! Puncte câștigate.';

  @override
  String get chapterDeleted => 'Capitolul șters.';

  @override
  String get deleteStoryQuestion => 'ȘTERGEȚI POVESTEA?';

  @override
  String get deleteStoryWarning =>
      'Această acțiune nu poate fi anulată.\n\n- Povestea va fi ștearsă din baza de date.\n- Toate capitolele vor fi șterse.\n- Va fi eliminat din bibliotecile cititorilor.\n\nesti sigur?';

  @override
  String get yesDelete => 'Da, Șterge';

  @override
  String get generalStats => 'STATISTICI GENERALE';

  @override
  String get totalWords => 'TOTAL CUVINTE';

  @override
  String get totalComments => 'TOTAL COMENTARII';

  @override
  String get totalLikes => 'TOTAL DE LIKE-uri';

  @override
  String get readDuration => 'DURATA DE CITIRE';

  @override
  String get chapterInteractionAnalysis => 'CAPITOLUL ANALIZA INTERACȚIUNII';

  @override
  String get mostRatedChapter => 'CEL MAI COTAT CAPITOLUL';

  @override
  String get mostCommentedChapter => 'CEL MAI COMENTAT CAPITOLUL';

  @override
  String get scopeAnalysis => 'ANALIZA SCOPULUI';

  @override
  String get longestChapter => 'CEL MAI LUNG CAPITOLUL';

  @override
  String get shortestChapter => 'CEL MAI SCURT CAPITOLUL';

  @override
  String get noData => 'Fără date';

  @override
  String get noChaptersAdded => 'NU S-A ADĂUGAT ÎNCĂ CAPITOLUL.';

  @override
  String get scheduled => 'PROGRAMATĂ';

  @override
  String get publishToAddChapters =>
      'PUBLICĂ POVESTE ÎNTÂI PENTRU A ADĂUGA CAPITOLULE.';

  @override
  String get writeNewChapter => 'SCRIE UN NOU CAPITOLUL';

  @override
  String get untitledChapter => 'Capitol fără titlu';

  @override
  String get editorLoadError => 'Eroare de încărcare a editorului';

  @override
  String get chapterUpper => 'CAPITOLUL';

  @override
  String get aiWriterAssistant => '✨ AI Writer Assistant';

  @override
  String get continueStory => 'Continuați povestea';

  @override
  String get aiContinueDesc => 'Analizează capitolele anterioare și continuă.';

  @override
  String get createDraftScene => 'Creați schiță / scenă';

  @override
  String get aiDraftDesc => 'Oferă subiect și personaje, generează scena.';

  @override
  String get fixGrammar => 'Remediați gramatica și fluxul';

  @override
  String get aiFixDesc => 'Editează textul curent.';

  @override
  String get sceneCreator => 'Creator de scenă';

  @override
  String get sceneTopic => 'Scenă Subiect/Eveniment';

  @override
  String get sceneTopicHint => 'Ex: Ahmed găsește un cufăr vechi...';

  @override
  String get sceneCharacters => 'Personaje în scenă';

  @override
  String get sceneCharactersHint => 'Ex: Ahmed, Ayse...';

  @override
  String get aiReadingHistory =>
      'Citind capitolele trecute și continuând... 📖';

  @override
  String get storyContinued => 'Povestea a continuat! ✨';

  @override
  String get turkish => 'turcesc';

  @override
  String get english => 'engleză';

  @override
  String get russian => 'rusă';

  @override
  String get german => 'germană';

  @override
  String get french => 'francez';

  @override
  String get spanish => 'spaniolă';

  @override
  String get italian => 'italiană';

  @override
  String get aiThinking => 'AI se gândește... 🤖';

  @override
  String get added => 'Adăugat';

  @override
  String get aiResults => 'Rezultate AI';

  @override
  String get publishingOptions => 'Opțiuni de publicare';

  @override
  String get publishNow => 'Publicați acum';

  @override
  String get publishNowDesc => 'Capitolul devine vizibil imediat.';

  @override
  String get schedulePublish => 'Programează publicarea';

  @override
  String get schedulePublishDesc => 'Derulați pentru a selecta data și ora.';

  @override
  String get selectDate => 'Selectați Data';

  @override
  String get deleteChapter => 'Șterge capitolul';

  @override
  String get deleteChapterConfirm => 'Sigur doriți să ștergeți acest capitol?';

  @override
  String get draftSaved => 'Schiță salvată.';

  @override
  String get editChapter => 'Editați capitolul';

  @override
  String get newChapter => 'Capitol nou';

  @override
  String get chapterTitleLabel => 'Titlul capitolului';

  @override
  String wordCount(int count) {
    return '$count Cuvinte';
  }

  @override
  String get attention => 'ATENTIE!';

  @override
  String get seederWarning =>
      'Acest lucru va adăuga 50 de utilizatori și sute de povești la baza de date. Continua?';

  @override
  String get seederSuccess => 'Datele de testare au fost create cu succes!';

  @override
  String get fixingData => 'Se remediază datele... Vă rugăm să așteptați.';

  @override
  String get dataFixed => 'Date remediate cu succes! Puteți căuta acum.';

  @override
  String get logoUpdated => 'LOGO ACTUALIZAT!';

  @override
  String get logoReset => 'RESETARE LA LOGA IMPLICITĂ.';

  @override
  String get paymentSuccess => 'PLATA REUSITA.';

  @override
  String get requestRejected => 'CERERE RESPINSĂ';

  @override
  String get userVerified => 'UTILIZATOR VERIFICAT! CAPUPĂ ALBASTRĂ DATĂ.';

  @override
  String get featuredLimitError => 'PUTEȚI ADĂUGA NUMAI 5 CĂRȚI LA VITRINA.';

  @override
  String get addedToFeatured => 'CARTE ADAUGATA IN VITRINA!';

  @override
  String get removedFromFeatured => 'CARTEA S-A SCOAT DIN VITRINA!';

  @override
  String get addNewPackage => 'ADĂUGAȚI NOUL PACHET';

  @override
  String get editPackage => 'EDITARE PACHETUL';

  @override
  String get coinAmountHint => 'SUMA MONEDE (EX: 100)';

  @override
  String get priceHint => 'PREȚ (TL) (EX: 39,99)';

  @override
  String get deleteConfirmation => 'Ștergeți confirmarea';

  @override
  String get packageDeleteWarning => 'ACEST PACHET VA FI SCHIPAR DIN MAGAZIN.';

  @override
  String get adminPanel => 'PANOUL DE ADMINISTRAT';

  @override
  String get dashboard => 'TABLA DE BORD';

  @override
  String get sales => 'VÂNZĂRI';

  @override
  String get payments => 'PLĂȚI';

  @override
  String get approvals => 'APROBĂRI';

  @override
  String get store => 'MAGAZIN';

  @override
  String get showcase => 'VITRINA';

  @override
  String get settings => 'SETĂRI';

  @override
  String get generalStatus => 'STARE GENERALĂ';

  @override
  String get totalRevenue => 'VENITURI TOTALE';

  @override
  String get totalExpense => 'CHELTUIELI TOTALE';

  @override
  String get netProfit => 'PROFIT NET';

  @override
  String get totalSales => 'VÂNZĂRI TOTALE';

  @override
  String get paidRequests => 'CERERI PLATITE';

  @override
  String get databaseTools => 'INSTRUMENTE BAZĂ DE DATE';

  @override
  String get createTestData => 'CREAȚI DATE DE TEST (50 UTILIZATORI)';

  @override
  String get fixData => 'REPARAȚI DATELE EXISTENTE (Adăugați cuvinte cheie)';

  @override
  String get searchNameOrEmail => 'CAUTĂ NUME SAU EMAIL';

  @override
  String get noRecordFound => 'NU S-A GĂSIT ÎNREGISTRARE.';

  @override
  String get noRequests => 'FĂRĂ CONTESTAȚII.';

  @override
  String get noPendingRequests => 'FĂRĂ CONTESTAȚII ÎN STARE.';

  @override
  String get noEmail => 'FĂRĂ EMAIL';

  @override
  String get noPackagesAdd => 'FĂRĂ PACHETE. ADAUGĂ (+)';

  @override
  String get codexCoin => 'MONEDĂ CODEX';

  @override
  String get searchBookTitle => 'CAUTA TITLUL CARTEI...';

  @override
  String get bookNotFound => 'CARTE NU A GĂSIT.';

  @override
  String showcaseNumber(int number) {
    return 'Număr de prezentare: $number';
  }

  @override
  String get addToShowcase => 'ADAUGĂ ÎN VITRINA';

  @override
  String get full5of5 => 'COMPLET (5/5)';

  @override
  String get appearanceLogo => 'APARIȚIE ȘI LOGO';

  @override
  String get currentLogo => 'LOGO ACTUAL';

  @override
  String get uploadLogo => 'ÎNCĂRCĂ LOGO';

  @override
  String get resetToDefault => 'RESETARE LA IMPACT';

  @override
  String logoSize(int size) {
    return 'DIMENSIUNEA LOGO: ${size}px';
  }

  @override
  String get themeColors => 'CULORI TEMATICĂ';

  @override
  String get primaryColor => 'Culoare primară';

  @override
  String get backgroundColor => 'CULOARE DE FUNDAL';

  @override
  String get pickColor => 'Alegeți culoarea';

  @override
  String get editorsChoice => 'ALEGEREA EDITORULUI';

  @override
  String get readNow => 'CITEȘTE ACUM';

  @override
  String get storiesOfTheDay => 'POVESTIILE ZILEI 📅';

  @override
  String get completedStoriesSection => 'POVEȘTI COMPLETATE ✅';

  @override
  String get codexPicks => 'CODEX PICKS ✨';

  @override
  String get immersiveStories => 'POVEȘTI IMMERSIVI 😲';

  @override
  String get codexOriginals => 'CODEX ORIGINALE';

  @override
  String get popularTrend => 'POPULAR & LA TENDINȚE';

  @override
  String get browseCategories => 'RAUȚIȚI CATEGORII';

  @override
  String get homeTab => 'Acasă';

  @override
  String get exploreTab => 'EXPLORA';

  @override
  String get writeTab => 'Scrie';

  @override
  String get libraryTab => 'BIBLIOTECA';

  @override
  String get profileTab => 'PROFIL';

  @override
  String get codexAiEnabled => 'CODEX AI ACTIVAT';

  @override
  String get aiRequirementTitle => '💡 Cerințe de sistem';

  @override
  String get aiRequirementBody =>
      'Codex AI este o inteligență de înaltă performanță care permite interacțiunea în timp real cu personajele poveștii. Pentru cea mai bună experiență, vă recomandăm următoarele specificații:';

  @override
  String get aiWarningRisk =>
      '⚠️ Avertisment: Dispozitivele sub cerințele pot avea întârzieri sau blocări neașteptate.';

  @override
  String get aiMinRam => '• Minim 4 GB RAM (6 GB+ recomandat)';

  @override
  String get aiGpuRequired => '• GPU cu suport OpenCL';

  @override
  String get startAiChat => 'Porniți AI Chat';

  @override
  String get writersOfWeek => 'SCRIITORII SĂPTĂMÂNII';

  @override
  String get mostActive => 'CEL MAI ACTIV';

  @override
  String get continueReading => 'CONTINUAȚI CITEREA';

  @override
  String get whereYouLeftOff => 'De unde ai plecat';

  @override
  String get noStories => 'Încă nu există povești.';

  @override
  String get writersFlow => 'Fluxul scriitorilor';

  @override
  String get storyDownloading => 'Se descarcă povestea...';

  @override
  String get downloadComplete => 'Descărcare finalizată!';

  @override
  String get deleteConfirmationTitle => 'Ștergeți?';

  @override
  String get deleteConfirmationBody =>
      'Această poveste va fi ștearsă de pe dispozitivul dvs.';

  @override
  String get downloadsDeleted => 'Descărcări șterse.';

  @override
  String get addedToLibrary => 'Adăugat la Bibliotecă!';

  @override
  String get removedFromLibrary => 'Eliminat din Bibliotecă.';

  @override
  String get offlineWarning =>
      'Fără internet și povestea nu a fost descărcată.';

  @override
  String get offlineSelectChapter =>
      'Modul offline: Vă rugăm să selectați un capitol.';

  @override
  String get noChapters => 'Încă nu există capitole.';

  @override
  String get chapter => 'Capitolul';

  @override
  String get chapters => 'Capitole';

  @override
  String get chapterNotDownloaded => 'Acest capitol nu este descărcat!';

  @override
  String get lockedChapter => 'Capitolul blocat';

  @override
  String get lockedContentWarning =>
      'Acesta este un conținut Codex Original. Trebuie să deblocați pentru a citi.';

  @override
  String get unlock => 'Deblocați';

  @override
  String get unlockCost => 'Cost: 5 monede';

  @override
  String get chapterUnlockedEnjoy => 'Capitolul deblocat! Bucurați-vă.';

  @override
  String get insufficientCoins => 'Monede insuficiente';

  @override
  String get insufficientCoinsBody =>
      'Nu ai suficient echilibru. Mergi la magazin?';

  @override
  String get goToStore => 'Accesați Magazin';

  @override
  String get tipSent => 'Sfat trimis!';

  @override
  String get supportAuthor => 'Autor de suport';

  @override
  String get supportAuthorBody =>
      'Dacă ți-a plăcut această poveste, poți trimite monede pentru a-l susține pe autor.';

  @override
  String get likes => 'Like';

  @override
  String get comments => 'Comentarii';

  @override
  String get views => 'vederi';

  @override
  String get readingTime => 'min citire';

  @override
  String get offlineMode => 'Modul offline';

  @override
  String get storyDownloadedOfflineMsg =>
      'Această poveste este descărcată. Puteți începe să citiți.';

  @override
  String get deleteOfflineData => 'Ștergeți povestea (date offline)';

  @override
  String get noInternetOrStoryNotFound =>
      'Niciun internet sau poveste nu a fost găsită.';

  @override
  String get author => 'autor';

  @override
  String get noSummary => 'Nici un rezumat.';

  @override
  String get summary => 'Rezumat';

  @override
  String get characters => 'Eroi';

  @override
  String get adultWarning => 'ADULT (18+)';

  @override
  String get general => 'general';

  @override
  String get copyrightUnknown => 'Drepturi de autor necunoscute';

  @override
  String get startReading => 'Începeți să citiți';

  @override
  String get youMayAlsoLike => 'S-ar putea să vă placă';

  @override
  String get cost5Coins => 'Cost: 5 monede';

  @override
  String get chapterUnlockedMsg => 'Capitolul deblocat! Bucurați-vă.';

  @override
  String get tipSentMsg => 'Sfat trimis!';

  @override
  String get downloadCompleteMsg => 'Descărcare finalizată!';

  @override
  String get insufficientBalance => 'ECHANT INSUFICIENT';

  @override
  String get tipSentSuccess => 'SFAT TRIMIS! 🎉';

  @override
  String get chapterLockedTitle => 'Capitolul blocat';

  @override
  String get chapterLockedDesc =>
      'Trebuie să deblocați acest capitol Original Codex pentru a citi.';

  @override
  String get unlockWith5Coins => 'Deblocați cu 5 monede';

  @override
  String get addInlineComment => 'Adăugați un comentariu în linie';

  @override
  String get commentedText => 'Text comentat:';

  @override
  String get yourComment => 'Comentariul tau:';

  @override
  String get writeYourOpinion => 'Scrie-ti parerea...';

  @override
  String get saveComment => 'Salvează comentariul';

  @override
  String get inlineCommentSaved => 'Comentariul inline a fost salvat!';

  @override
  String get chapterComments => 'Comentarii la capitol';

  @override
  String get inlineComments => 'Comentarii în linie';

  @override
  String get beFirstToComment => 'Fii primul care comentează!';

  @override
  String get noInlineComments =>
      'Nu există încă comentarii inline. Selectați text pentru a adăuga unul!';

  @override
  String get writeChapterComment => 'Scrie comentariul tau...';

  @override
  String get commentSent => 'Comentariu trimis!';

  @override
  String get appearanceSettings => 'Setări de aspect';

  @override
  String get theme => 'Temă';

  @override
  String get dayTheme => 'Ziua';

  @override
  String get sepiaTheme => 'Sepia';

  @override
  String get nightTheme => 'noaptea';

  @override
  String get fontSize => 'Dimensiunea fontului';

  @override
  String get fontType => 'Tip de font';

  @override
  String get defaultFont => 'Implicit';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Monospațiu';

  @override
  String get supportWriterTitle => 'SPRIJIN SCRIATOR 🎁';

  @override
  String get supportWriterDesc =>
      'Trimite monede pentru a-i mulțumi autorului.';

  @override
  String get editProfile => 'EDITARE PROFIL';

  @override
  String get setProfilePic => 'Setați poza de profil';

  @override
  String get setCoverPic => 'Setează poza de copertă';

  @override
  String get usernameError =>
      'Numele de utilizator trebuie să aibă cel puțin 4 caractere și fără spații.';

  @override
  String get basicInfo => 'INFORMAȚII DE BAZĂ';

  @override
  String get displayName => 'NUME AFIȘAT';

  @override
  String get usernameLabel => 'NUME DE UTILIZATOR';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'DETALII';

  @override
  String get location => 'LOCALIZARE';

  @override
  String get birthDateLabel => 'DATA NAȘTERI (ZZ-LL-AAAA)';

  @override
  String get writingStyle => 'Stilul de scriere';

  @override
  String get website => 'SITE WEB';

  @override
  String get favGenre => 'Genul preferat';

  @override
  String get updateFullStory => 'Actualizați povestea completă';

  @override
  String get updated => 'Actualizat!';

  @override
  String get writerWallet => 'Portofel scriitor 💰';

  @override
  String get pleaseLogin => 'Vă rugăm să vă autentificați.';

  @override
  String get walletNotFound => 'Datele portofel nu au fost găsite.';

  @override
  String get activateWallet => 'Activați portofelul';

  @override
  String get totalEarnings => 'Câștigurile totale';

  @override
  String get earned => 'Câștigat';

  @override
  String get commission => 'comision';

  @override
  String get net => 'net';

  @override
  String get withdrawMoney => 'Retrage Bani';

  @override
  String get lastTransactions => 'Ultimele Tranzacții';

  @override
  String get noTransactions => 'Nicio tranzacție încă.';

  @override
  String get boughtChapter => 'a cumparat un capitol';

  @override
  String get withdrawalRequest => 'Cerere de retragere';

  @override
  String withdrawableAmount(double amount) {
    return 'Retras: $amount ₺';
  }

  @override
  String get fullName => 'Nume complet';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Sumă (TL)';

  @override
  String get submitRequest => 'Trimiteți cererea';

  @override
  String get requestReceived => 'Solicitare de retragere primită!';

  @override
  String get newFollower => 'Follower nou 🎉';

  @override
  String get startedFollowingYou => 'a inceput sa te urmaresc!';

  @override
  String get unfollow => 'ANULUI';

  @override
  String get follow => 'Urmăriți';

  @override
  String get weeklyRank => 'RANGUL SĂPTĂMÂNAL';

  @override
  String youAreRanked(int rank) {
    return 'ESTI CLASAT #$rank';
  }

  @override
  String get readingStats => 'STATISTICI DE CITIRE';

  @override
  String get words => 'CUVINTE';

  @override
  String get books => 'CĂRȚI';

  @override
  String get points => 'PUNCTE';

  @override
  String get streak => 'STREAK';

  @override
  String get badgeCollection => 'COLECȚIE DE insigne';

  @override
  String get favGenres => 'GENURI PREFERATE';

  @override
  String get viewTable => 'VEZI TABEL';

  @override
  String get stories => 'POVEȘTI';

  @override
  String get boards => 'SANDURI';

  @override
  String get achievements => 'REALIZĂRI';

  @override
  String get about => 'DESPRE';

  @override
  String get addNewPhoto => 'ADAUGĂ O FOTOGRAFIE NOUĂ';

  @override
  String get uploading => 'Se încarcă...';

  @override
  String get boardEmpty => 'BORDA GOL';

  @override
  String get sharePhoto => 'DISTRIBUIE FOTO';

  @override
  String get writeDescription => 'Scrie descrierea...';

  @override
  String get fastUploadStarted => 'Încărcarea rapidă a început...';

  @override
  String get success => 'SUCCES!';

  @override
  String get deletePhotoWarning =>
      'Această fotografie va fi ștearsă definitiv de pe panoul tău.';

  @override
  String get photoDeleted => 'Fotografia a fost ștearsă.';

  @override
  String get wordHunter => 'VÂNĂTOR DE CUVINTE';

  @override
  String get chapterBeast => 'CAPITOLUL BASTĂ';

  @override
  String get masterWriter => 'MAESTRU SCRIITOR';

  @override
  String get wordWizard => 'Vrăjitor de cuvinte';

  @override
  String get commentator => 'COMENTATOR';

  @override
  String get critic => 'CRITICĂ';

  @override
  String get phenomenon => 'FENOMEN';

  @override
  String get explorer => 'EXPLORATOR';

  @override
  String get streakCatcher => 'STREAK CATCHER';

  @override
  String get librarian => 'BIBLIOTECARĂ';

  @override
  String noStoriesInCat(String category) {
    return 'Nu există povești în „$category”.';
  }

  @override
  String get messages => 'Mesaje';

  @override
  String get noMessagesYet => 'Încă nu există mesaje.';

  @override
  String get searchUser => 'Caută utilizator...';

  @override
  String get userNotFound => 'Utilizatorul nu a fost găsit';

  @override
  String get noChatHistory => 'Fără istorie. Salută! 👋';

  @override
  String get photoMessage => '📷 Fotografie';

  @override
  String get writeMessage => 'Scrie mesaj...';

  @override
  String get rooms => 'Camerele';

  @override
  String get pinnedMessages => 'Mesaje fixate';

  @override
  String slowModeHint(int count) {
    return 'Modul lent activ (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Mesaj în $roomName...';
  }

  @override
  String get searchMessagesHint => 'Căutați în mesaje...';

  @override
  String get channelType => 'Tip de canal';

  @override
  String get generalChannel => 'General (toată lumea poate posta)';

  @override
  String get announcementChannel => 'Canalul de anunț';

  @override
  String get onlyAdminsCanPost => 'Numai administratorii pot posta.';

  @override
  String get channelName => 'Numele canalului';

  @override
  String get readingBuddy => 'Amice de lectură';

  @override
  String get matchModeClosed => 'Mod meci închis';

  @override
  String get matchModeDesc =>
      'Activați sistemul de potrivire pentru a întâlni oameni care citesc aceleași cărți ca și dvs.\n\nFotografiile și interesele tale vor acționa drept card.';

  @override
  String get startMatching => 'Începeți potrivirea';

  @override
  String get whoAreYouLookingFor => 'pe cine cauți?';

  @override
  String get everyone => 'Toată lumea';

  @override
  String get matchFound => '🔥 MECI GĂSIT!';

  @override
  String matchedWith(String name) {
    return 'Te-ai potrivit cu $name!';
  }

  @override
  String get startChattingDesc =>
      'Puteți începe să conversați în ecranul Mesaje.';

  @override
  String get keepSwiping => 'Continuați să glisați';

  @override
  String get writeMessageBtn => 'Scrie mesaj';

  @override
  String get noOneLeft => 'Nu au mai rămas meciuri deocamdată.';

  @override
  String noOneInCat(String category) {
    return 'Nimeni nu a fost găsit în $category.';
  }

  @override
  String get resetHistoryRetry => 'Resetați istoricul și reîncercați';

  @override
  String get sameBookReason => 'Citind aceeași carte 📖';

  @override
  String get commonInterestsReason => 'Interese comune 🎭';

  @override
  String get discoverNewReason => 'Descoperă pe cineva nou 👋';

  @override
  String get myLibrary => 'BIBLIOTECA MEA';

  @override
  String get downloads => 'DESCĂRCĂRI';

  @override
  String get libraryEmpty =>
      'Biblioteca este goală.\nAdăugați povești din Explore!';

  @override
  String get downloadsEmpty =>
      'Fără descărcări.\nPuteți descărca detaliile poveștii.';

  @override
  String get deletingAllNotifications => 'Se șterg toate notificările...';

  @override
  String get noNotificationsToDelete => 'Nu există notificări de șters.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count notificări șterse.';
  }

  @override
  String deleteError(String error) {
    return 'Eroare la ștergere: $error';
  }

  @override
  String get notifications => 'Notificări';

  @override
  String get deleteAllConfirm => 'Ștergeți toate';

  @override
  String get deleteAllWarning =>
      'Toate notificările vor fi șterse. esti sigur?';

  @override
  String get profileInfoMissing =>
      'Lipsesc informații de profil. Eroare de înregistrare a notificării.';

  @override
  String get noNotifications => 'Nicio notificare încă.';

  @override
  String get newChapterPrefix => 'Capitol nou:';

  @override
  String get newInlineCommentTitle => 'Comentariu nou în linie 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name a comentat selecția dvs.';
  }

  @override
  String get deleteAccountWarning =>
      'Dacă vă autentificați în 30 de zile, vă puteți restabili contul.\nDupă 30 de zile, toate datele vor fi ȘTERSE PERMANENT.';

  @override
  String get continueBtn => 'CONTINUA';

  @override
  String get securityCheck => 'VERIFICARE DE SECURITATE';

  @override
  String get enterPasswordConfirm =>
      'Vă rugăm să introduceți parola pentru a confirma.';

  @override
  String get verificationRequest => 'CERERE DE VERIFICARE';

  @override
  String get verificationRequestDesc =>
      'Confirmați că contul dvs. este original și notabil?\n\nO solicitare va fi creată în panoul de administrare.';

  @override
  String get submitApplication => 'TRIMITE CEREREA';

  @override
  String get applicationSent => 'Aplicația trimisă cu succes!';

  @override
  String get verifiedAccount => 'CONT VERIFICAT';

  @override
  String get applicationUnderReview => 'APLICAȚIE ÎN REEXAMINARE';

  @override
  String get requestVerification => 'CERERE VERIFICARE';

  @override
  String get account => 'CONT';

  @override
  String get logout => 'LOGOUT';

  @override
  String get codexStore => 'Magazin Codex 💎';

  @override
  String get webPaymentNotSupported => 'Plata web nu este acceptată';

  @override
  String get useMobileForCoins =>
      'Vă rugăm să utilizați aplicația noastră mobilă pentru a cumpăra monede sau pentru a viziona reclame.';

  @override
  String get paymentFailed => 'Plata nu a reușit.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Succes! $amount Monede încărcate.';
  }

  @override
  String get freeCoin => 'Monedă gratuită';

  @override
  String get watchAdEarnCoin => 'Urmăriți anunțul, câștigați 1 monedă!';

  @override
  String get watch => 'CEEAZA';

  @override
  String get googlePlayPackages => 'Pachete Google Play';

  @override
  String get appStorePackages => 'Pachete App Store';

  @override
  String get productNotFound => 'Produsul nu a fost găsit.';

  @override
  String get storeConnectionFailed => 'Conexiunea la magazin a eșuat.';

  @override
  String get leaderboard => 'Clasament 🏆';

  @override
  String get metricWord => 'Cuvânt';

  @override
  String get metricRating => 'Evaluare';

  @override
  String get metricFollower => 'Adept';

  @override
  String shareImageText(String url) {
    return 'Verificați acest lucru în aplicația Codex: $url';
  }

  @override
  String get ended => 'TERMINAT';

  @override
  String get continueReadingBtn => 'Continuă să citești';

  @override
  String get newMatchGreeting => 'Este un meci! Salutați 👋';

  @override
  String get ongoing => 'În curs de desfășurare';

  @override
  String get newStory => 'Povestea nouă';

  @override
  String get categorySelectLabel => 'Selectarea categoriei';

  @override
  String get youngAdult => 'Tânăr Adult';

  @override
  String get newAdult => 'Adult nou';

  @override
  String get adult => 'Adult';

  @override
  String get createStoryTitle => 'Creați o poveste';

  @override
  String get createButton => 'Creați';

  @override
  String get coverSelect => 'Selectați Coperta';

  @override
  String get pickCategory => 'Alegeți Categoria';

  @override
  String get addCharacterLabel => 'Adăugați un caracter';

  @override
  String get targetAudienceLabel => 'Publicul țintă';

  @override
  String get descriptionIntroLabel => 'Introducere / Descriere';

  @override
  String get aiIntroButton => 'Scrie intro cu AI';

  @override
  String get introHint => 'Prezintă-ți pe scurt povestea...';

  @override
  String get addTagLabel => 'Adăugați etichetă';

  @override
  String get copyrightsLabel => 'Drepturi de autor';

  @override
  String get copyrightTypeLabel => 'Tipul dreptului de autor';

  @override
  String get copyrightAcceptLabel => 'Accept drepturile de autor și regulile.';

  @override
  String get searchHint => 'Căutați în carte, subiect sau etichetă...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Căutați în $categoryName...';
  }

  @override
  String get works => 'Lucrări';

  @override
  String get woman => 'Femeie';

  @override
  String get man => 'Omule';

  @override
  String get startChatting => 'Începeți să discutați';

  @override
  String get matchScreenTitle => 'Ecran de potrivire';

  @override
  String get filter => 'Filtru';

  @override
  String get noMatchesLeft => 'Nu au mai rămas meciuri';

  @override
  String noMatchesFilter(String gender) {
    return 'Nu există potriviri în $gender';
  }

  @override
  String get resetHistory => 'Resetați istoricul';

  @override
  String get notSpecified => 'Nespecificat';

  @override
  String get catAction => 'Acțiune';

  @override
  String get catSciFi => 'Sci-Fi';

  @override
  String get catDystopia => 'Distopic';

  @override
  String get catFantasy => 'Fantezie';

  @override
  String get catTeen => 'Ficțiune pentru adolescenți';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Thriller';

  @override
  String get catMystery => 'Mister';

  @override
  String get catHorror => 'groază';

  @override
  String get catWerewolf => 'vârcolac';

  @override
  String get catNonFiction => 'Non-ficțiune';

  @override
  String get catHumor => 'Umor';

  @override
  String get catParanormal => 'paranormal';

  @override
  String get catRomance => 'Romantism';

  @override
  String get catSpiritual => 'spirituală';

  @override
  String get catPoetry => 'Poezie';

  @override
  String get catHistorical => 'Ficțiune istorică';

  @override
  String get catVampire => 'Vampir';

  @override
  String get catLiterary => 'Ficțiune literară';

  @override
  String get catFanfic => 'Fanfic';

  @override
  String get catDrama => 'Dramă';

  @override
  String get catFuturistic => 'futurist';

  @override
  String get catClassics => 'Clasici';

  @override
  String get catBiography => 'Biografie';

  @override
  String get catPhilosophy => 'Filosofie';

  @override
  String get catNovella => 'novelă';

  @override
  String get cantStopReading => 'Nu mă pot opri din citit';

  @override
  String get home => 'Acasă';

  @override
  String get explore => 'Explorează';

  @override
  String get write => 'Scrie';

  @override
  String get library => 'Biblioteca';

  @override
  String get profile => 'Profil';

  @override
  String get writersOfTheWeek => 'Scriitorii săptămânii';

  @override
  String get downloaded => 'Descărcat';

  @override
  String get emptyLibrary =>
      'Biblioteca goală. Adăugați povești noi din Explore.';

  @override
  String get emptyDownloads => 'Nu au fost încă descărcate povești.';

  @override
  String get sendTip => 'Trimiteți pont';

  @override
  String get profileTitle => 'Profil';

  @override
  String get followers => 'urmăritori';

  @override
  String get following => 'Urmând';

  @override
  String get readingLists => 'COLECȚII';

  @override
  String get aboutMe => 'Despre Mine';

  @override
  String get joined => 'S-a alăturat';

  @override
  String get logOut => 'LOGOUT';

  @override
  String get deleteAccount => 'Șterge contul';

  @override
  String get noWorksYet => 'Nicio lucrare nu a fost distribuită încă.';

  @override
  String get noReadingLists => 'Încă nu au fost create liste de lectură.';

  @override
  String get editProfileTitle => 'Editați profilul';

  @override
  String get changeProfilePhoto => 'Schimbați fotografia de profil';

  @override
  String get changeCoverPhoto => 'Schimbați fotografia de copertă';

  @override
  String get enterUsername => 'Introduceți numele de utilizator';

  @override
  String get bioHint => 'Descrie-te pe scurt...';

  @override
  String get websiteHint => 'Site sau link de rețea socială';

  @override
  String get locationHint => 'Oraș, Țară';

  @override
  String get saveChanges => 'Salvați modificările';

  @override
  String get profileUpdated => 'Profil actualizat cu succes!';

  @override
  String get uploadingImage => 'Se încarcă imaginea...';

  @override
  String get imageUploadError => 'Eroare la încărcarea imaginii.';

  @override
  String get enterValidUrl => 'Vă rugăm să introduceți o adresă URL validă.';

  @override
  String get createdBoards => 'Tablete create';

  @override
  String get earnedBadges => 'Insigne câștigate';

  @override
  String get totalPoints => 'Total de puncte';

  @override
  String get userBio => 'Biografia utilizatorului';

  @override
  String get noBadgesYet => 'Nu s-a câștigat încă insigne.';

  @override
  String get supportButton => 'Sprijin';

  @override
  String get sendGift => 'Trimite cadou';

  @override
  String get gift => 'Cadou';

  @override
  String get supportConfirmTitle => 'Suport scriitor';

  @override
  String get supportConfirmMsg =>
      'Doriți să trimiteți monede pentru a susține această poveste?';

  @override
  String get giftSentThanks => 'Vă mulțumim pentru sprijin! 🎁';

  @override
  String get onlineStatus => 'Online';

  @override
  String get offlineStatus => 'Offline';

  @override
  String get typingStatus => 'Tastând...';

  @override
  String lastSeen(String time) {
    return 'Văzut ultima dată: $time';
  }

  @override
  String get typeSomething => 'Scrie ceva...';

  @override
  String get deleteChatTitle => 'Șterge chat';

  @override
  String get deleteChatConfirm =>
      'Acest chat va fi șters definitiv. esti sigur?';

  @override
  String get blockUserTitle => 'Blocați utilizatorul';

  @override
  String get blockUserConfirm => 'Sigur doriți să blocați acest utilizator?';

  @override
  String get muteNotifications => 'Dezactivați notificările';

  @override
  String get unmuteNotifications => 'Activați notificările';

  @override
  String get yesterday => 'Ieri';

  @override
  String get audioMessage => 'Mesaj audio';

  @override
  String get videoMessage => 'video';

  @override
  String get fileMessage => 'Fișier';

  @override
  String get markAllRead => 'Marcați totul ca citit';

  @override
  String get clearAll => 'Ștergeți tot';

  @override
  String get notificationSettings => 'Setări de notificare';

  @override
  String newFollowerNotif(String name) {
    return '$name a început să te urmărească.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name i-a plăcut povestea ta: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name a comentat povestea ta.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Capitol nou';
  }

  @override
  String get systemMessage => 'Mesaj de sistem';

  @override
  String get earlier => 'Mai devreme';

  @override
  String get newNotif => 'Nou';

  @override
  String get monthlyRank => 'Clasament lunar';

  @override
  String get allTimeRank => 'Tot timpul';

  @override
  String get topWriters => 'Scriitori de top';

  @override
  String get topReaders => 'Cititori de top';

  @override
  String get rankColumn => 'Rang';

  @override
  String get scoreColumn => 'Scor';

  @override
  String get userColumn => 'Utilizator';

  @override
  String get retention => 'Retentie';

  @override
  String get audience => 'Publicul';

  @override
  String get avgReadingTime => 'Mediu Timp de lectură';

  @override
  String get readerRetention => 'Reținerea cititorului';

  @override
  String get ageGroups => 'Grupe de vârstă';

  @override
  String get dailyReadsTitle => 'Citiri zilnice (ultimele 14 zile)';

  @override
  String get noDailyData => 'Nu există date zilnice încă.';

  @override
  String get dailyDataDesc =>
      'Veți vedea aici un grafic bazat pe dată pe măsură ce încep citirile.';

  @override
  String get noReadingData => 'Nu există date de citire încă.';

  @override
  String get readingDataDesc =>
      'Graficul va apărea pe măsură ce cititorii citesc capitolele.';

  @override
  String get realReadingStats => 'Statistici reale de citire pe capitol';

  @override
  String get noAudienceData => 'Nu sunt suficiente date despre audiență.';

  @override
  String get audienceDataDesc =>
      'Datele vor apărea pe măsură ce publicul crește.';

  @override
  String get writerSubscription => 'Abonament scriitor';

  @override
  String get subscribe => 'ABONAȚI-VĂ';

  @override
  String get subscribed => 'Abonat';

  @override
  String subscriptionInfo(int amount) {
    return 'Abonament: $amount Monede / Lună';
  }

  @override
  String get subscribeConfirm => 'Vrei să te abonezi?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Susține autorul $name abonându-te lunar.\n\nCost: $name Monede';
  }

  @override
  String get insufficientCoinsSub =>
      'Echilibrul insuficient. Mergi la magazin?';

  @override
  String get subscriptionSuccess => 'Abonat cu succes!';

  @override
  String get subscriptionRevenue => 'Beneficiind de avantajul veniturilor';

  @override
  String get shareQuote => 'Distribuie citat';

  @override
  String get shareAsImage => 'Distribuie ca imagine';

  @override
  String get shareOnInstagram => 'Distribuie';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Citat din $storyTitle...';
  }

  @override
  String get codexOriginal => 'CODEX ORIGINAL';

  @override
  String get subscriptionApply => 'Aplicație pentru autor abonat';

  @override
  String get subscriptionActive => 'Abonament activ';

  @override
  String get subscriptionPending => 'Cerere de abonament în așteptare';

  @override
  String get subscriptionDialogTitle => 'APLICAȚIE DE ABONARE';

  @override
  String get subscriptionRequirementMsg =>
      'Pentru a obține venituri și a deschide abonamente, trebuie să îndepliniți:';

  @override
  String get subscriptionRequirement1 => 'Publicați cel puțin o carte';

  @override
  String get subscriptionRequirement2 => '10.000 de citiri în total';

  @override
  String get verificationRequirement3 => '1.000 de urmăritori';

  @override
  String get verificationRequirementMsg =>
      'Pentru insigna verificată (bifa albastră), trebuie să îndeplinești:';

  @override
  String get verificationApply => 'Aplicație de verificare a contului';

  @override
  String get verificationPending => 'Cerere de verificare în așteptare';

  @override
  String get verificationActive => 'Cont verificat';

  @override
  String get sendApplication => 'TRIMITE CEREREA';

  @override
  String get cleanupFeatured => 'CURATARE INTRARI INVALIDE';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'S-au curățat $count intrări nevalide.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Abonați-vă la $name!';
  }

  @override
  String get subscribeBenefit =>
      'Accesați conținut exclusiv și sprijiniți-vă autorul.';

  @override
  String get startSubscription => 'ÎNCEPE ABONAREA';

  @override
  String get searchPlaceholder => 'Căutați în carte sau autor...';

  @override
  String get noResultsFound => 'Nu s-au găsit rezultate';

  @override
  String get offlineSyncError => 'Sincronizarea datelor offline a eșuat.';

  @override
  String get minWithdrawLimit => 'Limită minimă de retragere';

  @override
  String get minWithdrawLimitShort => 'Min. Retrageți';

  @override
  String get insufficientLimit => 'Limită insuficientă';

  @override
  String get giftAndSales => 'Cadouri și vânzări de capitole';

  @override
  String get subscriptionEarnings => 'Câștigurile din abonament';

  @override
  String get grossEarnings => 'Câștiguri brute:';

  @override
  String get deductionRate => 'Rata deducerii:';

  @override
  String get netEarnings => 'Câștigul net:';

  @override
  String get subscriptionIncome => 'Venituri din abonament';

  @override
  String get chapterSaleIncome => 'Venituri din vânzări capitol';

  @override
  String get unknownReader => 'Cititor necunoscut';

  @override
  String get globalPaymentInfo => 'ID Swift / Payoneer / Wallet';

  @override
  String get sponsoredAd => 'Anunț sponsorizat';

  @override
  String get adDescription => 'Eliminați reclamele primind Premium!';

  @override
  String get lookNow => 'Verificați acum';

  @override
  String crossedPathMsg(String roadName) {
    return 'Te-ai intersectat la $roadName';
  }

  @override
  String get reportUser => 'Raportați utilizatorul';

  @override
  String get reportReasonDesc => 'Vă rugăm să precizați motivul:';

  @override
  String get reason => 'Motivul...';

  @override
  String get userUnblocked => 'Utilizator deblocat.';

  @override
  String get youBlockedThisUser =>
      'Ați blocat acest utilizator. Nu se poate trimite mesajul.';

  @override
  String get editMessage => 'Editați';

  @override
  String get deleteMessage => 'Ștergeți mesajul';

  @override
  String get replyMessage => 'Răspunde';

  @override
  String get messageDeleted => 'Acest mesaj a fost șters';

  @override
  String get messageEdited => '(editat)';

  @override
  String get you => 'tu';

  @override
  String get privacyPolicyTitle => 'Politica de confidențialitate';

  @override
  String get termsOfUseTitle => 'Termeni de utilizare';

  @override
  String get privacyPolicyContent =>
      'POLITICA DE CONFIDENTIALITATE SI PROTECTIA DATELOR\nUltima actualizare: 27 decembrie 2025\n\n1. INTRODUCERE\nCodex (\"Aplicație\", \"Noi\"), se angajează să protejeze confidențialitatea utilizatorilor noștri (\"Utilizator\", \"Tu\"). Această Politică de confidențialitate explică în detaliu modul în care datele dumneavoastră cu caracter personal sunt colectate, procesate, stocate și partajate atunci când utilizați aplicația noastră mobilă.\n\n2. DATE COLECTATE\nPentru a furniza și îmbunătăți serviciile noastre, colectăm următoarele tipuri de date:\n\nA. Informații pe care le furnizați:\n• Informații despre cont: adresă de e-mail, nume de utilizator, parolă (criptată) și fotografie de profil furnizate în timpul înregistrării.\n• Conținut utilizator (UGC): Povestiri scrise, cărți, conținut de capitol, comentarii, comentarii inline și liste de citire create.\n• Comunicare: corespondență cu echipa noastră de asistență.\n\nB. Informații colectate automat:\n• Informații despre dispozitiv: modelul dispozitivului, versiunea sistemului de operare, identificatorii unici de dispozitiv (ID dispozitiv), adresa IP.\n• Date de utilizare: durata citirii, paginile vizualizate, clicurile, interacțiunile și istoricul de navigare în aplicație.\n• Date despre locație: Datele generale despre locație (la nivel de țară/oraș) pot fi utilizate pentru analize (fără urmărire GPS precisă).\n\n3. SCOPUL UTILIZĂRII DATELOR\nFolosim datele colectate în următoarele scopuri:\n• Furnizare de servicii: pentru a oferi caracteristici de bază (citirea/scrierea poveștilor).\n• Personalizare: pentru a recomanda cărți potrivite intereselor dvs. și pentru a afișa anunțuri relevante.\n• Securitate: Pentru a preveni frauda, ​​blocați conținutul spam și accesul securizat la cont.\n• Analytics: pentru a măsura performanța aplicației și pentru a remedia erori.\n• Obligații legale: Pentru a răspunde solicitărilor legale.\n\n4. SERVICII DE LA TERȚI PĂRȚI ȘI DISTRIBUIRE\nDatele dvs. pot fi partajate cu următorii furnizori de servicii terți de încredere pentru operarea aplicației:\n\n• Google Firebase:\n  - Autentificare: pentru autentificarea securizată a identității.\n  - Firestore & Storage: Pentru a vă stoca datele și imaginile în cloud.\n  - Analytics: pentru a analiza anonim statisticile de utilizare.\n  - Crashlytics: pentru a examina rapoartele de blocare a aplicației.\n\n• Google AdMob:\n  - Folosește identificatori de dispozitiv (ID de publicitate) pentru a difuza anunțuri personalizate în aplicație.\n\n5. SECURITATEA DATELOR\nDatele dvs. sunt protejate de protocoale de securitate standard din industrie (criptare SSL/TLS) și stocate pe servere Firebase securizate. Cu toate acestea, nicio transmisie prin internet nu poate fi garantată 100% sigură.\n\n6. CONFIDENTIALITATEA COPIILOR\nAplicația noastră nu este destinată copiilor sub 13 ani. Dacă descoperim că am colectat cu bună știință date personale de la un copil sub 13 ani, o vom șterge imediat.\n\n7. ȘTERGEREA DATELOR (ȘTERGEREA CONTULUI)\nUtilizatorii își pot șterge definitiv contul și toate datele personale în orice moment, folosind opțiunea „Șterge contul” din Setări. Procesul de ștergere este ireversibil, iar tot conținutul (povestiri, comentarii) este eliminat din baza de date sau anonimizat.\n\n8. CONTACTATI-NE\nDacă aveți întrebări despre această politică, vă rugăm să ne contactați:\nE-mail: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'TERMENI DE UTILIZARE (EULA)\nUltima actualizare: 27 decembrie 2025\n\n1. PĂRȚI ȘI ACCEPTARE\nAcești Termeni de utilizare sunt un contract obligatoriu între oricine descarcă și utilizează aplicația Codex („Utilizator”) și Codex („Companie”). Prin utilizarea aplicației, sunteți de acord cu acești termeni.\n\n2. SECURITATEA CONTULUI\n• Utilizatorii sunt personal responsabili pentru securitatea contului lor.\n• Partajarea parolei este strict interzisă.\n• Nu este permisă crearea de conturi în numele altora sau conturi de uzurpare a identității.\n\n3. POLITICA DE CONȚINUT ȘI COMPORTAMENTUL UTILIZATORULUI (UGC)\nCodex permite utilizatorilor să producă conținut. Următoarele acțiuni sunt STRICT INTERZISE și vor duce la desființarea permanentă a contului (interdicție):\n\nA. Conținut interzis:\n• Discurs instigator la ură: discriminare și insultă bazate pe rasă, religie, sex, orientare sexuală sau origine etnică.\n• Violență și intimidare: amenințări, hărțuire, încurajare la sinucidere sau texte care conțin violență extremă.\n• Pornografie: materiale sexuale explicite și orice conținut care implică abuzuri asupra copiilor.\n• Activități ilegale: trafic de droguri, vânzări de arme sau incitare la criminalitate.\n\nB. Spam și manipulare:\n• Comentarii repetitive, numărări false de citire sau manipulare a sistemului.\n\n4. PROPRIETATE INTELECTUALĂ ȘI DREPT DE AUTOR\n• Drepturi de autor: Drepturile de autor ale poveștilor și cărților scrise pe Codex Îți aparțin 100%. Codex nu pretinde nicio proprietate asupra lucrării dvs.\n• Acordarea licenței: prin încărcarea conținutului în aplicație, acordați Codex o licență mondială, fără drepturi de autor, pentru a afișa, publica, promova și stoca acest conținut în aplicație.\n• Încălcarea drepturilor de autor: Copierea lucrării altei persoane fără permisiune (plagiat) este interzisă. Conținutul care încalcă drepturile va fi eliminat, iar conturile recidivelor vor fi închise.\n\n5. ABONAMENTUL ȘI PRODUSE VIRTUALE (MONEDĂ)\n• Sistem de monede: „Monedele” achiziționate în aplicație sunt produse virtuale și nu monedă reală.\n• Politica de rambursare: Din cauza naturii bunurilor digitale, achizițiile de monede nu sunt rambursabile.\n• Modelul câștigurilor: Autorii pot solicita plăți câștigate prin sistemul de abonament în cadrul regulilor și pragurilor stabilite de Codex.\n\n6. DISCLAIMER\nAplicația este furnizată „CA ESTE”. Codex nu garantează funcționarea neîntreruptă sau fără erori sau protecția datelor împotriva tuturor pierderilor. Codex nu este responsabil pentru conținutul partajat de utilizatori.\n\n7. MODIFICĂRI\nCodex își rezervă dreptul de a actualiza acești termeni în orice moment. Modificările majore vor fi notificate în cadrul aplicației.';

  @override
  String get genreTraveler => 'Gen Călător';

  @override
  String get marathonRunner => 'Maratonist';

  @override
  String get speedReader => 'Cititor de viteză';

  @override
  String get libraryWorm => 'Vierme de bibliotecă';

  @override
  String get loyalReader => 'Cititor loial';

  @override
  String get consistencyKing => 'Regele consistenței';

  @override
  String get bestSeller => 'Cel mai bine vândut';

  @override
  String get lordOfWords => 'Domnul cuvintelor';

  @override
  String get firstStep => 'Primul Pas';

  @override
  String get sharer => 'Distribuitor';

  @override
  String get patron => 'Patron';

  @override
  String get founder => 'Membru fondator';

  @override
  String get level => 'Nivel';

  @override
  String get locked => 'BLOCAT';

  @override
  String get writersOfTheDay => 'Scriitorii zilei';

  @override
  String get noCommentsYet => 'Niciun comentariu încă.';

  @override
  String get storyWorld => 'Lumea poveștilor';

  @override
  String get exploreStoryWorld => 'Explorați Story World';

  @override
  String get worldAndGlossary => 'Lume și glosar';

  @override
  String get timeline => 'Cronologie';

  @override
  String get addCharacter => 'Adăugați un caracter';

  @override
  String get editCharacter => 'Editați caracterul';

  @override
  String get charNameLabel => 'Nume';

  @override
  String get charRoleLabel => 'Rol (Ex: Protagonist)';

  @override
  String get charDescLabel => 'Trăsături/Personalitate';

  @override
  String get noCharactersYet => 'Niciun caracter adăugat încă.';

  @override
  String get unnamed => 'Nenumit';

  @override
  String get newEntry => 'Intrare nouă';

  @override
  String get termNameLabel => 'Nume termen';

  @override
  String get descriptionLabel => 'Descriere';

  @override
  String get typeLocation => 'Locație';

  @override
  String get typeTerm => 'Termen';

  @override
  String get typeLocationLabel => 'Locație';

  @override
  String get typeTermLabel => 'Termen';

  @override
  String get typeItem => 'Articol';

  @override
  String get typeMagic => 'Magie';

  @override
  String get noDescription => 'Fără descriere.';

  @override
  String get addEvent => 'Adăugați un eveniment';

  @override
  String get eventHint => 'Sugestie de eveniment';

  @override
  String get addToPlaylist => 'Adaugă la listă';

  @override
  String get createPlaylist => 'Creați o listă nouă';

  @override
  String get playlistNameHint =>
      'Numele listei (de ex.: cele mai bune povești de groază)';

  @override
  String get noPlaylists => 'Nu ai liste.';

  @override
  String get noPublicPlaylists =>
      'Nu există liste publice pentru acest utilizator.';

  @override
  String get addedToPlaylist => 'Adăugat la listă';

  @override
  String get removedFromPlaylist => 'Eliminat din listă';

  @override
  String get deletePlaylistQuestion =>
      'Sigur doriți să ștergeți această listă?';

  @override
  String get discussionTitle => 'Discuții';

  @override
  String get discussionPlaceholder => 'Împărtășește-ți gândurile...';

  @override
  String get globalFeed => 'Global';

  @override
  String get followingFeed => 'Urmând';

  @override
  String get repost => 'Repostează';

  @override
  String get reply => 'Răspunde';

  @override
  String get loadMore => 'Încărcați mai multe';

  @override
  String characterLimit(int count) {
    return 'Rămâne: $count';
  }

  @override
  String get reposted => 'Repostat';

  @override
  String get discussionDetailTitle => 'Detaliu de discuție';

  @override
  String get discussionDeleted => 'Această discuție este ștearsă.';

  @override
  String get commentsTitle => 'Comentarii';

  @override
  String get noComments => 'Niciun comentariu încă.';

  @override
  String get writeComment => 'Scrie comentariu...';

  @override
  String replyingTo(String userName) {
    return 'Răspuns la $userName';
  }

  @override
  String get hintReply => 'Scrie răspunsul...';

  @override
  String get hintComment => 'Scrie comentariu...';

  @override
  String get selectStory => 'Selectați Povestea';

  @override
  String get searchBook => 'Căutați cartea...';

  @override
  String get noResults => 'Niciun rezultat.';

  @override
  String get anonymous => 'Anonim';

  @override
  String get emptyFollowing => 'Următorul feed este gol.';

  @override
  String get quoteShared => 'Citat distribuit!';

  @override
  String get quote => 'citat';

  @override
  String get quoteSubtitle => 'Distribuie cu comentariu';

  @override
  String get reportReason => 'Raportați motivul...';

  @override
  String get writeSomething => 'Scrie ceva...';

  @override
  String get authorLabel => 'autor';

  @override
  String get readButton => 'CITEȘTE';

  @override
  String shareText(String content) {
    return '$content \n\nPartajat în aplicația Codex.';
  }

  @override
  String get timeJustNow => 'Chiar acum';

  @override
  String timeMinutes(int count) {
    return '$count minute în urmă';
  }

  @override
  String timeHours(int count) {
    return '$count ore în urmă';
  }

  @override
  String timeDays(int count) {
    return '$count zile în urmă';
  }

  @override
  String get popularSearches => 'Căutări populare';

  @override
  String get discussionsTab => 'Discuții';

  @override
  String get booksTab => 'Cărți';

  @override
  String get noDiscussionFound => 'Nu a fost găsită nicio discuție potrivită.';

  @override
  String get incomeSection => 'Venituri';

  @override
  String get blockUser => 'Utilizatori blocați';

  @override
  String get noBlockedUsers => 'Niciun utilizator blocat.';

  @override
  String get unblockSuccess => 'Utilizator deblocat.';

  @override
  String get userBlocked => 'Utilizator blocat';

  @override
  String get reportSent => 'Raport trimis.';

  @override
  String get userBlockedDescription =>
      'Nu puteți vizualiza acest profil deoarece ați blocat acest utilizator.';

  @override
  String get unblockUserCapital => 'DEBLOCARE';

  @override
  String get addToList => 'Adaugă la listă';

  @override
  String get createNewList => 'Creați o listă nouă';

  @override
  String get listNameHint => 'Numele listei (de ex.: povești triste)';

  @override
  String get noListsYet => 'Nu aveți liste încă.';

  @override
  String get untitledList => 'Lista fără titlu';

  @override
  String get seeAll => 'Vezi toate';

  @override
  String get noTrendingTags => 'Încă nu există etichete populare';

  @override
  String get quickSearch => 'Căutare rapidă';

  @override
  String get trendingTitle => 'Trending pentru tine';

  @override
  String get confirmPassword => 'Confirmați parola nouă';

  @override
  String get passwordsDoNotMatch => 'Parolele nu se potrivesc.';

  @override
  String get usernameAlreadyExists =>
      'Nume de utilizator a fost deja luat, vă rugăm să încercați altul.';

  @override
  String get googleAccountRestored =>
      'Vechiul cont a fost restaurat cu succes.';

  @override
  String get ageRequiredForGoogle =>
      'Vă rugăm să selectați data nașterii pentru a continua.';

  @override
  String get emailAlreadyInUse => 'E-mail deja folosit.';

  @override
  String get weakPassword => 'Parola prea slabă.';

  @override
  String get passwordWrong => 'Parolă incorectă';

  @override
  String get logoutConfirmation => 'Sigur doriți să vă deconectați?';

  @override
  String get pioneerBadge => 'Pionier';

  @override
  String get pioneerBadgeDesc => 'Primul membru al Codexului';

  @override
  String registrationRank(int rank) {
    return 'Clasament de înregistrare: $rank';
  }

  @override
  String get verifiedBadge => 'Verificat';

  @override
  String get verifiedBadgeDesc => 'Scriitor verificat';

  @override
  String get wordHunterDesc => 'S-au găsit 10.000 de cuvinte';

  @override
  String get chapterBeastDesc => 'Citiți 50 de capitole';

  @override
  String get genreTravelerDesc => 'Citiți în 5 genuri diferite';

  @override
  String get marathonRunnerDesc => 'Citiți timp de 3 ore non-stop';

  @override
  String get speedReaderDesc => 'Am terminat o carte într-o zi';

  @override
  String get libraryWormDesc => 'S-au adăugat 20 de cărți la bibliotecă';

  @override
  String get loyalReaderDesc => 'Conectat timp de 7 zile la rând';

  @override
  String get consistencyKingDesc => 'A scris în fiecare zi timp de o lună';

  @override
  String get bestSellerDesc => 'A ajuns la 1.000 de cititori';

  @override
  String get lordOfWordsDesc => 'A scris peste 100.000 de cuvinte';

  @override
  String get firstStepDesc => 'Prima poveste publicată';

  @override
  String get sharerDesc => 'Am împărtășit 10 povești cu prietenii';

  @override
  String get patronDesc => 'Sprijinit un autor cu monede';

  @override
  String get founderDesc => 'Unul dintre primii 100 de membri';

  @override
  String get like => 'Ca';

  @override
  String get nope => 'Nu';

  @override
  String get superLike => 'Super Like';

  @override
  String get swipeLimitReached => 'S-a atins limita zilnică de glisare!';

  @override
  String get hour => 'oră';

  @override
  String get minute => 'min';

  @override
  String get second => 'sec';

  @override
  String get charImageLabel => 'Imaginea Personajului';

  @override
  String get editEntry => 'Editați intrarea';

  @override
  String get type => 'Tip';

  @override
  String get noEntriesYet => 'Nicio intrare încă.';

  @override
  String get editEvent => 'Editați evenimentul';

  @override
  String get noEventsYet => 'Încă nu există evenimente.';

  @override
  String get search => 'Caută';

  @override
  String get matureContentInfo =>
      'Această poveste conține conținut pentru adulți (violență, argo sau sexualitate)?';

  @override
  String get freeChaptersCount => 'Numără capitole gratuite';

  @override
  String get storyTitleHint => 'Da-ti un titlu povestirii tale...';

  @override
  String get freeChaptersCountLabel => 'Numără capitole gratuite';

  @override
  String get storySummaryHint =>
      'Scrieți un scurt rezumat pentru a capta cititorii.';

  @override
  String get trending => 'Trending';

  @override
  String get newLabel => 'NOU';

  @override
  String get mostPopularWork => 'Cea mai populară lucrare';

  @override
  String get joinedAt => 'S-a alăturat la';

  @override
  String get socialMedia => 'Social Media';

  @override
  String get months => 'luni';

  @override
  String get paymentMethodInfo => 'Informații despre metoda de plată';

  @override
  String get paymentMethodHint => 'Selectați sau adăugați o metodă de plată';

  @override
  String get systemDeduction => 'Deducerea sistemului';

  @override
  String get popularFeed => 'Feed popular';

  @override
  String get discussionSearchHint =>
      'Căutați în carte, subiect sau etichetă...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vezi $count răspunsuri',
      one: 'Vezi 1 răspuns',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Povești',
      one: '1 Poveste',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Consultați lista „$name”! Conține $name povești.';
  }

  @override
  String get sharePost => 'Distribuie';

  @override
  String get noDiscussions => 'Liniște aici. Rupe tăcerea!';

  @override
  String get social => 'Social';

  @override
  String get system => 'Sistem';

  @override
  String get notificationsTitle => 'Notificări';

  @override
  String get unblockUser => 'Deblocați';

  @override
  String get charactersLabel => 'Personaje';

  @override
  String get today => 'Astăzi';

  @override
  String get startDiscussion => 'Începeți discuția';

  @override
  String get reportPost => 'Raportați';

  @override
  String get legalSection => 'Legal';

  @override
  String get noTrending => 'Încă nu există tendințe';

  @override
  String get amount => 'Suma';

  @override
  String get invalidFeaturedCleared =>
      'Intrările recomandate nevalide au fost curățate.';

  @override
  String get blockConfirmation => 'Sigur doriți să blocați acest utilizator?';

  @override
  String get recommendationsForYou => 'Recomandări pentru tine';

  @override
  String get noRecommendations => 'Nicio recomandare încă.';

  @override
  String get noStoriesFound => 'Nu s-au găsit povești.';

  @override
  String get users => 'Utilizatori';

  @override
  String get searchForUsers => 'Tastați pentru a căuta utilizatori...';

  @override
  String get noUsersFound => 'Nu s-au găsit utilizatori.';

  @override
  String get requests => 'Cereri';

  @override
  String get matches => 'Chibrituri';

  @override
  String get noMatchesYet => 'Nicio potrivire inca.';

  @override
  String get selected => 'Selectat';

  @override
  String get mostLikedChapter => 'Cel mai apreciat capitol';

  @override
  String get cantMessage => 'Nu se poate trimite mesajul';

  @override
  String get copy => 'Copiere';

  @override
  String get addSection => 'Adăugați secțiune';

  @override
  String get popularTags => 'Etichete populare';

  @override
  String get writerStats => 'Statistici scriitor';

  @override
  String get mustLogin => 'Trebuie să vă autentificați';

  @override
  String get readyToExploreWorld => 'Ești gata să explorezi lumi noi?';

  @override
  String get viewWorld => 'Vedeți lumea';

  @override
  String get resume => 'Reluați';

  @override
  String get finish => 'Termină';

  @override
  String get tags => 'Etichete';

  @override
  String get adultContentWarning =>
      'Avertisment privind conținutul pentru adulți (18+)';

  @override
  String get freeChapters => 'Capitole gratuite';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Utilizator';

  @override
  String get photoSent => '📸 Fotografie trimisă';

  @override
  String get photoMessage2 => '📸 Fotografie';

  @override
  String get contentLoadError => 'Eroare la încărcarea conținutului.';

  @override
  String get paymentError => 'Eroare de plată';

  @override
  String get errorGeneric => 'Eroare';

  @override
  String get storyLanguage => 'Limbajul poveștii';

  @override
  String get contentLanguagePref => 'Preferința de limbă a conținutului';

  @override
  String get contentLangDesc =>
      'În ce limbă ați dori să vedeți pe pagina Explorați?';

  @override
  String get contentSection => 'CONȚINUT';

  @override
  String get chinese => 'chineză';

  @override
  String get hindi => 'Hindi';

  @override
  String get portuguese => 'portugheză';

  @override
  String get japanese => 'japoneză';

  @override
  String get arabic => 'arabă';

  @override
  String get korean => 'coreeană';

  @override
  String get sendFeedback => 'Trimiteți feedback';

  @override
  String get feedbackPlaceholder =>
      'Scrieți eroare, sugestie sau reclamație...';

  @override
  String get feedbackSent => 'Mesaj trimis!';

  @override
  String get noFeedback => 'Încă nu există mesaje.';

  @override
  String get writeReply => 'Scrie răspunsul tău...';

  @override
  String get replySent => 'Răspuns trimis!';

  @override
  String get systemAndFeedback => 'Sistem';

  @override
  String get signature => 'Semnătura';

  @override
  String get codexTeam => 'Echipa CODEX';

  @override
  String get feedbackTitle => 'Feedback';

  @override
  String get feedbackSubtitle => 'Am dori să auzim de la tine!';

  @override
  String get feedbackHint => 'Scrie feedback-ul tău aici...';

  @override
  String get feedbackError =>
      'Feedback-ul nu a putut fi trimis. Vă rugăm să încercați din nou mai târziu.';

  @override
  String get feedbackTypeLabel => 'Tip de feedback';

  @override
  String get bugReport => 'Raport de eroare';

  @override
  String get featureRequest => 'Cerere de caracteristici';

  @override
  String get generalFeedback => 'Feedback general';

  @override
  String get selectFeedbackType => 'Selectați tipul de feedback';

  @override
  String get feedbackTypeRequired => 'Este necesar tipul de feedback.';

  @override
  String get yourMessage => 'Mesajul dvs';

  @override
  String get adminReply => 'Răspuns admin';

  @override
  String get waitingForReply => 'Astept raspuns...';

  @override
  String get updateAvailableTitle => 'Noua actualizare disponibila!';

  @override
  String get updateAvailableDesc =>
      'Descărcați actualizarea pentru o experiență mai bună și funcții noi.';

  @override
  String get updateRequiredDesc =>
      'Trebuie să instalați această actualizare pentru a continua să utilizați aplicația.';

  @override
  String get updateNowButton => 'Actualizați acum';

  @override
  String get updateLaterButton => 'mai târziu';

  @override
  String get updateRequiredWarning => 'Această actualizare este necesară';

  @override
  String get tutorialHomeWalletTitle => 'Portofel și magazin';

  @override
  String get tutorialHomeWalletDesc =>
      'Vedeți soldul dvs. Codex Coin și cumpărați monede noi din magazin.';

  @override
  String get tutorialHomeNotificationsTitle => 'Notificări';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Primiți notificări instantanee despre poveștile dvs. și despre noii urmăritori.';

  @override
  String get tutorialHomeChatTitle => 'Mesaje';

  @override
  String get tutorialHomeChatDesc => 'Mesaj cu alți scriitori și cititori.';

  @override
  String get tutorialHomeForumTitle => 'Forum și discuții';

  @override
  String get tutorialHomeForumDesc =>
      'Utilizați aici pentru a interacționa cu comunitatea și a discuta subiecte.';

  @override
  String get tutorialHomeWriteTitle => 'Scrie Povestea';

  @override
  String get tutorialHomeWriteDesc =>
      'Faceți clic pe acest buton pentru a vă crea propria poveste și pentru a o anunța lumii.';

  @override
  String get tutorialHomeProfileTitle => 'Profilul meu';

  @override
  String get tutorialHomeProfileDesc =>
      'Accesați aici pentru a vă gestiona poveștile și setările profilului.';

  @override
  String get tutorialHomeMatchTitle => 'Meciul scriitorului';

  @override
  String get tutorialHomeMatchDesc =>
      'Folosește acest buton pentru a descoperi și potrivi cu noi scriitori! Să încercăm.';

  @override
  String get tutorialChatNewMsgTitle => 'Mesaj nou';

  @override
  String get tutorialChatNewMsgDesc => 'Începeți un nou chat de aici.';

  @override
  String get tutorialChatSearchTitle => 'Caută';

  @override
  String get tutorialChatSearchDesc => 'Căutați în chaturile dvs. existente.';

  @override
  String get tutorialProfileEditTitle => 'Editați profilul';

  @override
  String get tutorialProfileEditDesc =>
      'Actualizați-vă biografia, numele de utilizator și fotografiile de profil aici.';

  @override
  String get tutorialProfileSettingsTitle => 'Setări';

  @override
  String get tutorialProfileSettingsDesc =>
      'Gestionați preferințele aplicației, setările de confidențialitate și tema aici.';

  @override
  String get tutorialSearchTitle => 'Căutare cuprinzătoare';

  @override
  String get tutorialSearchDesc =>
      'Căutați după numele poveștii, autor sau cuvinte cheie.';

  @override
  String get tutorialSearchCategoriesTitle => 'Categorii';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Filtrați poveștile selectând genurile care vă interesează.';

  @override
  String get tutorialDiscussionTitle => 'Subiecte de discuție';

  @override
  String get tutorialDiscussionDesc =>
      'Vedeți discuțiile curente în care puteți interacționa cu comunitatea.';

  @override
  String get tutorialDiscussionAddTitle => 'Deschide un subiect nou';

  @override
  String get tutorialDiscussionAddDesc =>
      'Utilizați acest buton pentru a începe propriul subiect de discuție.';

  @override
  String get tutorialCoinPackagesTitle => 'Pachete de monede Codex';

  @override
  String get tutorialCoinPackagesDesc =>
      'Obțineți monede pentru a accesa povești originale și pentru a sprijini scriitorii.';

  @override
  String get tutorialCoinFreeTitle => 'Monedă gratuită';

  @override
  String get tutorialCoinFreeDesc =>
      'Câștigați monede gratuite urmărind reclame sau bonusuri zilnice.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Filtre de rang';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Vedeți cele mai bune săptămânale, lunare sau toate timpurile.';

  @override
  String get tutorialLeaderboardListTitle => 'Podium';

  @override
  String get tutorialLeaderboardListDesc =>
      'Descoperiți cei mai populari scriitori și povești ale aplicației.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Coperta de poveste';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Încărcați o fotografie de copertă uimitoare pentru a impresiona cititorii.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Detalii de poveste';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Definiți-vă povestea setând titlul, rezumatul și genurile.';

  @override
  String get tutorialWriteStatsTitle => 'Statistici scriitor';

  @override
  String get tutorialWriteStatsDesc =>
      'Urmăriți numărul total de citiri, aprecieri și urmăritori ai poveștilor dvs. aici.';

  @override
  String get tutorialWriteCreateTitle => 'Creați o poveste nouă';

  @override
  String get tutorialWriteCreateDesc =>
      'Dezlănțuiți-vă imaginația! Folosiți acest buton pentru a începe să scrieți o nouă poveste.';

  @override
  String get tutorialReadingSettingsTitle => 'Setări de aspect';

  @override
  String get tutorialReadingSettingsDesc =>
      'Ajustați dimensiunea fontului, tipul și culoarea de fundal după cum doriți.';

  @override
  String get tutorialReadingTtsTitle => 'Citirea vocii';

  @override
  String get tutorialReadingTtsDesc =>
      'Vrei să asculți povestea? Începeți citirea vocală cu acest buton.';

  @override
  String get tutorialReadingLikeTitle => 'Like și Comentează';

  @override
  String get tutorialReadingLikeDesc =>
      'Apreciați povestea pentru a sprijini autorul și împărtăși gânduri în comentarii.';

  @override
  String get tutorialMatchCardTitle => 'Carduri de scriitor';

  @override
  String get tutorialMatchCardDesc =>
      'Vezi aici profilurile scriitorilor și poveștile populare.';

  @override
  String get tutorialMatchLikeTitle => 'Ca';

  @override
  String get tutorialMatchLikeDesc =>
      'Glisați spre dreapta sau apăsați acest buton pentru a-i aprecia scriitorului.';

  @override
  String get tutorialMatchDislikeTitle => 'Treci';

  @override
  String get tutorialMatchDislikeDesc =>
      'Glisați spre stânga sau apăsați acest buton dacă nu sunteți interesat.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Super Like';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Ti-a placut mult? Super Îmi place să atrag atenția!';

  @override
  String get tutorialSkip => 'SARE';

  @override
  String get tutorialContinueReadingTitle => 'Continuă să citești';

  @override
  String get tutorialContinueReadingDesc =>
      'Continuați-vă poveștile de unde ați rămas.';

  @override
  String get tutorialStoryCardsTitle => 'Cărți de poveste';

  @override
  String get tutorialStoryCardsDesc =>
      'Atingeți pentru a începe să citiți sau pentru a vedea detalii.';

  @override
  String get tutorialLibraryTitle => 'Biblioteca ta';

  @override
  String get tutorialLibraryDesc =>
      'Accesați poveștile salvate, descărcările și listele de lectură aici.';

  @override
  String get tutorialMenuSettingsTitle => 'Meniu și Setări';

  @override
  String get tutorialMenuSettingsDesc =>
      'Găsiți setări, opțiuni de temă, clasament și multe altele în acest meniu.';

  @override
  String get tutorialWelcomeTitle => 'Bun venit la Codex!';

  @override
  String get tutorialWelcomeDesc =>
      'Să vă prezentăm aplicația. Atingeți oriunde pentru a continua sau a omite turul.';

  @override
  String get totalLabel => 'total';

  @override
  String get reactionsLabel => 'Reacții';

  @override
  String get voiceNotesLabel => 'Note vocale';

  @override
  String get recordLabel => 'Înregistrează';

  @override
  String get noVoiceNotes => 'Nicio notă vocală încă';

  @override
  String get firstVoiceNotePrompt => 'Lăsați prima notă vocală!';

  @override
  String get microphonePermissionRequired =>
      'Este necesară permisiunea microfonului';

  @override
  String get saveVoiceNote => 'Salvați nota vocală';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Înregistrare vocală pentru paragraful $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Max $time';
  }

  @override
  String get startRecordingPrompt =>
      'Atingeți butonul pentru a începe înregistrarea';

  @override
  String get voiceNoteUploadError => 'Încărcarea notei vocale a eșuat';

  @override
  String get report => 'Raportați';

  @override
  String get podcastStudio => 'Podcast Studio';

  @override
  String get soundEffects => 'Efecte de sunet';

  @override
  String get startNarrationPrompt =>
      'Atingeți butonul de înregistrare pentru a începe narrarea capitolului';

  @override
  String get narrationUploading => 'Se încarcă narațiunea...';

  @override
  String get narrationUploadSuccess => 'Încărcat cu succes!';

  @override
  String get narrationUploadError => 'Încărcarea nu a reușit';

  @override
  String get selectNarration => 'Selectați Narațiune';

  @override
  String narratorLabel(String name) {
    return 'Narator: $name';
  }

  @override
  String get noNarrations => 'Nu există încă narațiuni';

  @override
  String get firstNarrationPrompt => 'Înregistrați primul audiobook!';

  @override
  String get pendingNarrationsEmpty => 'Fără narațiuni în așteptare';

  @override
  String get approve => 'Aprobați';

  @override
  String get nowPlaying => 'ACUM SE JOACĂ';

  @override
  String get sleepTimer => 'Sleep Timer';

  @override
  String minutesLabel(int minutes) {
    return '$minutes minute';
  }

  @override
  String get endOfChapter => 'Sfârșitul capitolului';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Opriți după $minutes minute';
  }

  @override
  String get newAudioChapter => 'Nou capitol audio';

  @override
  String get editAudioChapter => 'Editați capitolul';

  @override
  String get recordingStatusLabel => 'Înregistrare...';

  @override
  String get recordingCompleteLabel => 'Înregistrare finalizată';

  @override
  String get rerecordLabel => 'Reînregistrați';

  @override
  String get readyToRecordLabel => 'Gata de înregistrare';

  @override
  String get startRecordingActionLabel =>
      'Atingeți butonul pentru a începe înregistrarea';

  @override
  String get storyFormat => 'Format de poveste';

  @override
  String get writtenStory => 'Povestea Scrisă';

  @override
  String get writeText => 'Scrieți ca text';

  @override
  String get audioStory => 'Povestea audio';

  @override
  String get recordAudio => 'Înregistrați ca audio';

  @override
  String get audioStoryInfo =>
      'Îți vei înregistra povestea ca audio. Puteți citi fiecare capitol cu ​​microfon.';

  @override
  String get effectRain => 'ploaie';

  @override
  String get effectThunder => 'Tunete';

  @override
  String get effectWind => 'Vânt';

  @override
  String get effectFire => 'Foc';

  @override
  String get effectOcean => 'Valurile Oceanului';

  @override
  String get effectBirds => 'Păsări';

  @override
  String get effectFootsteps => 'Pași';

  @override
  String get effectDoor => 'Deschiderea ușii';

  @override
  String get effectKnock => 'Bate la usa';

  @override
  String get effectGlass => 'Spărgerea sticlei';

  @override
  String get effectSuspense => 'Suspans';

  @override
  String get effectRomantic => 'Romantic';

  @override
  String get effectHappy => 'Fericit';

  @override
  String get effectSad => 'Trist';

  @override
  String get effectHorror => 'groază';

  @override
  String get effectCrowd => 'mulţime';

  @override
  String get effectCity => 'Orașul';

  @override
  String get effectForest => 'pădure';

  @override
  String get anonymousLabel => 'Anonim';

  @override
  String get categoryNature => 'Natura';

  @override
  String get categoryAction => 'Acțiune';

  @override
  String get categoryMusic => 'Muzica';

  @override
  String get categoryAmbience => 'Ambianță';

  @override
  String get pleaseEnterChapterTitle =>
      'Vă rugăm să introduceți titlul capitolului';

  @override
  String get pleaseRecordAudio => 'Vă rugăm să înregistrați audio';

  @override
  String get paragraph => 'Paragraf';

  @override
  String get noPendingNarrations => 'Fără narațiuni în așteptare';

  @override
  String effectsCount(int count) {
    return '$count efecte';
  }

  @override
  String get studioGain => 'Câștigă';

  @override
  String get studioReverb => 'Reverb';

  @override
  String get studioNoiseReduction => 'Reducerea zgomotului';

  @override
  String get micSettings => 'Setări microfon';

  @override
  String get waveform => 'Formă de undă';

  @override
  String get fromYourVoice => 'Din Vocea Ta';

  @override
  String get listenNow => 'Ascultă acum';

  @override
  String get minutes => 'Minute';

  @override
  String get effectPiano => 'pian';

  @override
  String get speed => 'Viteza';

  @override
  String get likeVerb => 'Ca';

  @override
  String get studioRecording => 'Înregistrare';

  @override
  String get studioPaused => 'Întrerupt';

  @override
  String get studioResume => 'Reluați';

  @override
  String get studioStop => 'Oprește-te';

  @override
  String get studioTrimStart => 'Începeți tăierea';

  @override
  String get studioTrimEnd => 'Trim End';

  @override
  String get studioDeleteSegment => 'Ștergeți segmentul';

  @override
  String get studioNoiseRemoval => 'Eliminarea zgomotului';

  @override
  String get studioAudioCleaning => 'Curățare audio';

  @override
  String get studioEffectsLibrary => 'Biblioteca de efecte';

  @override
  String get authorNote => 'Nota autorului';

  @override
  String get listenAuthorNote => 'Ascultă nota autorului';

  @override
  String get addToCollection => 'Adăugați la colecție';

  @override
  String get createCollection => 'Creați o colecție';

  @override
  String get collectionName => 'Numele colecției';

  @override
  String get myCollections => 'Colecțiile mele';

  @override
  String get readyToRecord => 'Gata de înregistrare';

  @override
  String get script => 'Scenariul';

  @override
  String get autoScroll => 'Defilare automată';

  @override
  String get discardRecordingTitle => 'Renunțați la înregistrare';

  @override
  String get discardRecordingDesc => 'Eliminați descrierea înregistrării';

  @override
  String get uploadSuccess => 'Încărcare succes';

  @override
  String uploadFailed(String error) {
    return 'Încărcarea a eșuat';
  }

  @override
  String get narrationPublishedTitle => 'Narațiune publicată';

  @override
  String get narrationPublishedDesc => 'Narațiune publicată Descriere';

  @override
  String get micPermissionRequired => 'Este necesară permisiunea microfonului';

  @override
  String get giftLabel => 'Eticheta cadou';

  @override
  String get bookmark => 'Marcaj';

  @override
  String get bookmarkAdded => 'Semn de carte adăugat';

  @override
  String get bookmarkRemoved => 'Marcaj eliminat';

  @override
  String get selectGift => 'Selectați Cadou';

  @override
  String giftSent(String name) {
    return 'Cadou trimis la: $name';
  }

  @override
  String get premiumListening => 'Ascultare premium';

  @override
  String get noCollectionsYet => 'Nicio colecție încă.';

  @override
  String get createFirstCollection => 'Creează-ți prima colecție!';

  @override
  String storiesCount(int count) {
    return '$count povești';
  }

  @override
  String get addedToCollection => 'Adăugat la colecție';

  @override
  String get removedFromCollection => 'Eliminat din colecție';

  @override
  String get reviewRecording => 'Revizuiți înregistrarea';

  @override
  String get rerecord => 'Reînregistrați';

  @override
  String get exitRecordingTitle => 'Ieșiți din înregistrare';

  @override
  String get exitRecordingMessage => 'Ieșiți mesajul de înregistrare';

  @override
  String get effectAdded => 'Efect adăugat';

  @override
  String get cutRegions => 'Regiunile tăiate';

  @override
  String get recording => 'Înregistrare';

  @override
  String get ready => 'Gata';

  @override
  String get voiceNote => 'Notă vocală';

  @override
  String get ecoCancellation => 'Anulare Eco';

  @override
  String get audioCompression => 'Compresie audio';

  @override
  String get scriptReading => 'Citirea';

  @override
  String get scriptWriting => 'Scrierea';

  @override
  String get scriptWritingHint => 'Sugestie de scriere a scenariului';

  @override
  String get enterScriptHint => 'Introduceți indiciu pentru script';

  @override
  String get audioEditor => 'Editor audio';

  @override
  String get trimAudio => 'Trim Audio';

  @override
  String get audioEffects => 'Efecte audio';

  @override
  String get fadeEffects => 'Efecte de estompare';

  @override
  String get backgroundMusic => 'Muzica de fundal';

  @override
  String get noiseReduction => 'Reducerea zgomotului';

  @override
  String get bassBoost => 'Bass Boost';

  @override
  String get reverb => 'Reverb';

  @override
  String get duration => 'Durata';

  @override
  String get applyChanges => 'Aplicați modificări';

  @override
  String get bgMusicRain => 'ploaie';

  @override
  String get bgMusicForest => 'pădure';

  @override
  String get bgMusicPiano => 'pian';

  @override
  String get bgMusicLofi => 'Lofi';

  @override
  String get bgMusicOcean => 'Ocean';

  @override
  String get bgMusicCafe => 'cafenea';

  @override
  String get equalizer => 'Egalizator';

  @override
  String get bass => 'Bas';

  @override
  String get treble => 'Înalte';

  @override
  String get reset => 'Resetați';

  @override
  String get addBookmark => 'Adăugați marcaj';

  @override
  String get bookmarks => 'Marcaje';

  @override
  String get noBookmarks => 'Încă nu există marcaje.';

  @override
  String get downloadForOffline => 'Descărcați offline';

  @override
  String get downloading => 'Se descarcă...';

  @override
  String get deleteDownload => 'Șterge descărcarea';

  @override
  String get deleteDownloadConfirm => 'Șterge Descărcare Confirmă';

  @override
  String get shareAtTime => 'Distribuie la timp';

  @override
  String get searchWord => 'Caută Word';

  @override
  String get chapterTitle => 'Titlul capitolului';

  @override
  String get apply => 'Aplicați';

  @override
  String get maxDistance => 'Distanța maximă';

  @override
  String get defaultUserName => 'Utilizator';

  @override
  String get insufficientCoinsForSuperLike =>
      'Monede insuficiente pentru alegerea editorului!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'Povestea nu a fost găsită';

  @override
  String get continueListening => 'Ascultați în continuare';

  @override
  String get continueReadingPrefix => 'Unde ai plecat:';

  @override
  String get startListening => 'ÎNCEPE SĂ ASCULȚI';

  @override
  String get minutesAbbr => 'min';

  @override
  String get audioNote => 'Notă audio';

  @override
  String get commentAction => 'Comentariu';

  @override
  String get commentNotificationTitle => 'Comentariu nou la povestea ta! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username a comentat un citat: „$username”';
  }

  @override
  String get tokenError => 'Informațiile despre simbol indisponibile.';

  @override
  String get socialLikeNotifTitle => 'Like nou';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name i-a plăcut postarea ta: „$name”';
  }

  @override
  String get socialCommentNotifTitle => 'Răspuns nou';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name a răspuns la postarea ta: „$name”';
  }

  @override
  String get socialQuoteNotifTitle => 'Citat';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name a citat postarea ta: „$name”';
  }

  @override
  String get socialRepostNotifTitle => 'Repostat';

  @override
  String socialRepostNotifBody(String name) {
    return '$name a postat postarea.';
  }

  @override
  String get codexCoinRateTR => '1 monedă Codex = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 monedă Codex = 0,20';

  @override
  String codexCoinLabel(int amount) {
    return 'suma CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Management și setări';

  @override
  String get loginRequired => 'Vă rugăm să vă autentificați';

  @override
  String get noDrafts => 'Nu s-au găsit schițe.';

  @override
  String get defaultShareText => 'Citat din poveștile Codex...';

  @override
  String get requiredField => 'Acest câmp este obligatoriu';

  @override
  String get passwordMismatch => 'Parolele nu se potrivesc';

  @override
  String get other => 'Altele';

  @override
  String get postUpdated => 'Postare actualizată!';

  @override
  String get commentDeleted => 'Comentariul a fost șters!';

  @override
  String get editComment => 'Editați comentariul';

  @override
  String get commentUpdated => 'Comentariu actualizat!';

  @override
  String get userBlockedYou => 'Acest utilizator te-a blocat';

  @override
  String get unblock => 'Deblocați';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'ACTIV';

  @override
  String get premiumFeatureNoAds => 'Experiență fără reclame';

  @override
  String get premiumFeatureMonthlyCoins => '45 de monede Codex în fiecare lună';

  @override
  String get premiumFeatureBadge => 'Insigna premium exclusivă';

  @override
  String premiumExpiryDate(String date) {
    return 'Expiră: $date';
  }

  @override
  String get purchaseButton => 'Cumpără';

  @override
  String get restorePurchases => 'Restabiliți achizițiile';

  @override
  String get coinPackageSubtitle => 'Pachet de monede Codex';

  @override
  String get premiumActivated => 'Abonament Premium activat! 🎉';

  @override
  String get giftReceivedTitle => 'Cadou primit! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName ți-a trimis $senderName Monede pentru „$senderName”!';
  }

  @override
  String get giftSentTitle => 'Cadou trimis ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Ai trimis monede $amount autorului $amount.';
  }

  @override
  String get premiumActiveTitle => 'Premium Active! 🌟';

  @override
  String get premiumActiveBody =>
      'Abonamentul dvs. Codex Premium este activat cu succes. Mulţumesc!';

  @override
  String get coinsLoadedTitle => 'Monede încărcate 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Monede adăugate în contul dvs. Lectură fericită!';
  }

  @override
  String get editorsChoiceDesc =>
      'Lecturi obligatorii, cu siguranță verificați';

  @override
  String get channels => 'Canale';

  @override
  String get createChannel => 'Creați canal';

  @override
  String get channelDesc => 'Descriere';

  @override
  String get channelNameHint => 'Ex: Clubul de carte';

  @override
  String get joinChannel => 'Alăturați-vă canalului';

  @override
  String get channelMembers => 'Membrii';

  @override
  String get noChannels => 'Încă nu există canale. Creează unul!';

  @override
  String get createChannelTitle => 'Creați canal';

  @override
  String get noPinnedMessages => 'Niciun mesaj fixat.';

  @override
  String pinnedBy(String senderName) {
    return 'Fixat de $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Modul lent activ. Vă rugăm să așteptați ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Se încarcă media...';

  @override
  String get shareImage => 'Partajați imaginea';

  @override
  String get shareVideo => 'Partajați videoclipul';

  @override
  String get camera => 'Camera foto';

  @override
  String get moderationSettings => 'Setări de moderare';

  @override
  String get slowMode => 'Modul lent';

  @override
  String slowModeCooldownDesc(int seconds) {
    return 'Timpul de așteptare al $seconds între mesaje';
  }

  @override
  String get selectDuration => 'Selectați durata';

  @override
  String userMutedFor(String duration) {
    return 'Utilizator a dezactivat sunetul pentru $duration';
  }

  @override
  String get myProfile => 'Profilul meu';

  @override
  String get promoteToAdmin => 'Promovați la Admin';

  @override
  String get demoteAdmin => 'Eliminați administratorul';

  @override
  String get muteUser => 'Mut';

  @override
  String get kick => 'Lovi cu piciorul';

  @override
  String get ban => 'Ban';

  @override
  String get unpinMessage => 'Anulați fixarea mesajului';

  @override
  String get pinMessage => 'Fixați mesajul';

  @override
  String welcomeToRoom(String roomName) {
    return 'Bun venit în camera # $roomName!';
  }

  @override
  String get startConversation => 'Începe conversația.';

  @override
  String get typeToSearch => 'Tastați pentru a căuta';

  @override
  String noResultsFor(String query) {
    return 'Niciun rezultat pentru „$query”';
  }

  @override
  String get changePassword => 'Schimbați parola';

  @override
  String get oldPassword => 'Parolă veche';

  @override
  String get newPassword => 'Parolă nouă';

  @override
  String get passwordRequired => 'Este necesară parola';

  @override
  String get incorrectPassword => 'Parolă incorectă';

  @override
  String get passwordUpdated => 'Parola a fost actualizată cu succes';

  @override
  String enterRoomPassword(String roomName) {
    return 'Introduceți parola pentru #$roomName';
  }

  @override
  String get textChannels => 'CANALE DE TEXT';

  @override
  String get createTextChannel => 'Creați un canal de text';

  @override
  String get textChannel => 'Canal text';

  @override
  String get lockedChannel => 'Canal blocat (criptat)';

  @override
  String get editChannel => 'Editați canalul';

  @override
  String get channelDescription => 'Descrierea canalului';

  @override
  String get members => 'MEMBRII';

  @override
  String get online => 'ONLINE';

  @override
  String get offline => 'Offline';

  @override
  String get owner => 'Proprietar';

  @override
  String get admin => 'Admin';

  @override
  String slowModeDesc(int seconds) {
    return 'Membrii pot trimite mesaje la fiecare $seconds secunde.';
  }

  @override
  String get channelCreated => 'Canal creat cu succes';

  @override
  String get channelDeleted => 'Canalul a fost șters';

  @override
  String get deleteChannelConfirm =>
      'Sigur doriți să ștergeți acest canal? Nu poate fi anulat.';

  @override
  String get leaveChannelConfirm => 'Sigur vrei să părăsești acest canal?';

  @override
  String get messagePinned => 'Mesaj fixat';

  @override
  String get messageUnpinned => 'Mesaj anulat fixarea';

  @override
  String get searchChannels => 'Căutați canale';

  @override
  String get searchMembers => 'Căutați membri';

  @override
  String get noMembers => 'Nu s-au găsit membri';

  @override
  String get gallery => 'Galerie';

  @override
  String get copyText => 'Copiați textul';

  @override
  String get readingListCreated => 'Lista de lectură creată';

  @override
  String get readingListDeleted => 'Lista de lectură a fost ștearsă';

  @override
  String get addToReadingList => 'Adăugați la Lista de lectură';

  @override
  String get createReadingList => 'Creați o listă de lectură';

  @override
  String get publicList => 'Public';

  @override
  String get privateList => 'Lista privată';

  @override
  String get emptyReadingList => 'Această listă de lectură este goală';

  @override
  String get join => 'Alăturați-vă';

  @override
  String get required => 'Obligatoriu';

  @override
  String get closeSearch => 'Închideți Căutare';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Consultați lista de lectură „$listName” pe care am făcut-o pe Codex! Conține $listName povești grozave.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Lista mea de citire Codex: $listName';
  }

  @override
  String get noReadingListsCreated => 'Nu ați creat încă nicio listă.';

  @override
  String get noPublicReadingLists =>
      'Nu există liste publice pentru acest utilizator.';

  @override
  String get untitledCollection => 'Colecție fără titlu';

  @override
  String get shareList => 'Listă de partajare';

  @override
  String get addMembers => 'Adăugați membri';

  @override
  String get broadcastChannel => 'Canalul de difuzare';

  @override
  String get broadcastRoom => 'Sala de difuzare';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Doar administratorii pot posta în această sală.';

  @override
  String get roomCapacity => 'Capacitatea camerei';

  @override
  String get unlimited => 'Nelimitat';

  @override
  String usersCount(int count) {
    return '$count Utilizatori';
  }

  @override
  String get roomFull => 'Camera plină';

  @override
  String get joinRoom => 'Alăturați-vă camerei';

  @override
  String chapterAge(String age) {
    return 'Capitolul $age';
  }

  @override
  String get synopsis => 'Sinopsis';

  @override
  String get nextBook => 'Următoarea carte';

  @override
  String get currentlyReading => 'Momentan Reading';

  @override
  String get editorsChoiceAction => 'Alegerea editorului';

  @override
  String matchScore(int score) {
    return '%$score Potrivire';
  }

  @override
  String get nearby => 'În apropiere';

  @override
  String get editMatchProfile => 'Editați profilul potrivirii';

  @override
  String get photosMax5 => 'Fotografii (Max 6)';

  @override
  String get booksReadCount => 'Cărți Citite';

  @override
  String get favoriteBook => 'Cartea preferată';

  @override
  String get top10Books => 'Cărțile preferate';

  @override
  String get bookLabel => 'carte';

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
  String get publishedANewStory => 'a publicat o nouă poveste';

  @override
  String get publishedANewChapter => 'a publicat un nou capitol';

  @override
  String get codexChatTitle => 'Chat cu Codex';

  @override
  String get codexChatSubtitle => 'Discutați cu personajele';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Se pregătește Codexul...';

  @override
  String get codexActivate => 'Activați Codex';

  @override
  String get codexLoadingInfo =>
      'Se descarcă motorul Codex (~2,5 GB). Acesta este un proces unic pentru utilizare complet offline.';

  @override
  String get codexFirstTimeInfo =>
      'Pentru a discuta cu acest personaj, trebuie să descarc motorul Codex pe telefonul tău (~2,5 GB). Odată descărcat, funcționează 100% offline.';

  @override
  String get stopDownload => 'Opriți descărcarea';

  @override
  String get codexOfflineSupport =>
      'Nu este nevoie de internet după descărcare';

  @override
  String get poweredByCodex => 'Produs de Codex';

  @override
  String get aboutCodex => 'Despre Codex';

  @override
  String get codexDescription =>
      'Codex este un motor AI proprietar dezvoltat special pentru Codex Story. Toată procesarea are loc direct pe dispozitivul dvs.';

  @override
  String get codexLabelEngine => '🚀 Motor';

  @override
  String get codexLabelPrivacy => '🔒 Confidențialitate';

  @override
  String get codexLabelInternet => '🌐 Internet';

  @override
  String get codexLabelChat => '💬 Chat';

  @override
  String get codexStatusUnlimitedChat => 'Mesaje nelimitate';

  @override
  String get codexStatusPrivacyInfo =>
      'Datele nu părăsesc niciodată dispozitivul';

  @override
  String get codexStatusNoInternet => 'Nu este necesar (complet offline)';

  @override
  String get codexStatusCheckingDevice => 'Se verifică dispozitivul...';

  @override
  String get codexStatusCheckingModel => 'Se verifică fișierul model...';

  @override
  String get codexStatusLoadingContext =>
      'Se încarcă capitolele și contextul personajului...';

  @override
  String get codexStatusStartingSession => 'Se începe sesiunea de caractere...';

  @override
  String get codexToChatWith => 'cu care să discutăm';

  @override
  String codexChatHint(String characterName) {
    return 'Vorbește cu $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'Fișierul model nu a fost găsit. Vă rugăm să descărcați mai întâi.';

  @override
  String get storyWorldTitle => 'Lumea poveștilor';

  @override
  String get charactersTab => 'Personaje';

  @override
  String get glossaryTab => 'Glosar';

  @override
  String get timelineTab => 'Cronologie';

  @override
  String get factionsTab => 'Fracțiunile';

  @override
  String get worldMapTab => 'Harta lumii';

  @override
  String get relationMapTab => 'Harta relațiilor';

  @override
  String get factionName => 'Numele facțiunii';

  @override
  String get factionMotto => 'Motto';

  @override
  String get factionMottoHint => 'Ex: Unitatea este puterea...';

  @override
  String get factionDescription => 'Descriere';

  @override
  String get factionColor => 'Culoare';

  @override
  String get factionMembers => 'Membrii';

  @override
  String get addFaction => 'Adăugați facțiune';

  @override
  String get editFaction => 'Editați facțiunea';

  @override
  String get noFactionsYet => 'Încă nu au fost adăugate facțiuni.';

  @override
  String get selectMembers => 'Selectați Membrii';

  @override
  String memberCount(int count) {
    return '$count Membri';
  }

  @override
  String get addRelation => 'Adăugați o relație';

  @override
  String get editRelation => 'Editați relația';

  @override
  String get relationType => 'Tip';

  @override
  String get relationRomantic => '❤️ Romantic';

  @override
  String get relationEnemy => '⚔️ Inamicul';

  @override
  String get relationFamily => '👨‍👩‍👧 Familie';

  @override
  String get relationAlly => '🤝 Ally';

  @override
  String get relationRival => '🔥 Rival';

  @override
  String get relationMentor => '🎓 Mentor';

  @override
  String get relationBetrayal => '💔 Trădare';

  @override
  String get relationServant => '🛡️ Servitor';

  @override
  String get relationPolitical => '🏛️ Politic';

  @override
  String get relationMysterious => '❓ Misterios';

  @override
  String get relationDescription => 'Descriere';

  @override
  String get relationStrength => 'Puterea relației';

  @override
  String get relationDirection => 'Direcția';

  @override
  String get oneWay => 'Un singur sens';

  @override
  String get twoWay => 'Two Way';

  @override
  String get showAll => 'Toate';

  @override
  String get connections => 'conexiuni';

  @override
  String get noRelationsYet => 'Nu au adăugat relații de caractere încă.';

  @override
  String get selectCharacter => 'Selectați Personaj';

  @override
  String get fromCharacter => 'De la';

  @override
  String get toCharacter => 'Pentru a';

  @override
  String get characterStatus => 'Stare';

  @override
  String get statusAlive => 'În viață';

  @override
  String get statusDead => 'Moartă';

  @override
  String get statusMissing => 'Lipsă';

  @override
  String get statusUnknown => 'Necunoscut';

  @override
  String get firstAppearance => 'Prima Apariție';

  @override
  String get firstAppearanceHint => 'Ex: capitolul 3';

  @override
  String get personalityTraits => 'Trăsături de personalitate';

  @override
  String get addTrait => 'Adăugați o trăsătură';

  @override
  String get traitName => 'Numele trăsăturii';

  @override
  String get traitNameHint => 'Ex: curaj';

  @override
  String get traitValue => 'Valoare (1-10)';

  @override
  String get characterGallery => 'Galeria de personaje';

  @override
  String get addImage => 'Adăugați o imagine';

  @override
  String get characterProfile => 'Profilul personajului';

  @override
  String get worldMap => 'Harta lumii';

  @override
  String get uploadMap => 'Încărcați Harta';

  @override
  String get addPin => 'Adăugați PIN';

  @override
  String get editPin => 'Editați PIN';

  @override
  String get pinTitle => 'Nume locație';

  @override
  String get pinDescription => 'Descrierea locației';

  @override
  String get noPinsYet => 'Nu s-au adăugat încă pini.';

  @override
  String get noMapYet => 'Nu s-a încărcat încă o hartă a lumii.';

  @override
  String get tapToAddPin => 'Atingeți pe hartă pentru a adăuga un indicator';

  @override
  String get authorControls => 'Controale de autor';

  @override
  String get visibilitySettings => 'Setări de vizibilitate';

  @override
  String get hideItem => 'Ascunde';

  @override
  String get showItem => 'Arată';

  @override
  String get spoilerProtection => 'Protectie Spoiler';

  @override
  String get visibleAfterChapter => 'Vizibil după capitol';

  @override
  String get worldStats => 'Statistici mondiale';

  @override
  String get hiddenItems => 'Articole ascunse';

  @override
  String get visibleItems => 'Articole vizibile';

  @override
  String get exploreWorld => 'Explorează lumea';

  @override
  String get worldBuilding => 'Clădirea Lumii';

  @override
  String get noContentYet => 'Niciun conținut adăugat încă.';

  @override
  String get writeToCreateStory => 'Scrie pentru a crea o poveste';

  @override
  String get recordToCreateStory => 'Înregistrați pentru a crea o poveste';

  @override
  String get voiceNoteManagementDesc =>
      'Există o notă vocală atașată poveștii tale. Ce ai vrea sa faci?';

  @override
  String get draftAutoLoaded => 'Ciornă încărcată automat';

  @override
  String get draftFound => 'Ciornă găsită';

  @override
  String get draftRestoreQuestion =>
      'Aveți o schiță nesalvată. Doriți să-l încărcați?';

  @override
  String get noDelete => 'Nu, șterge';

  @override
  String get yesLoad => 'Da, Încărcați';

  @override
  String get selectHint => 'Selectați...';

  @override
  String get currentMembers => 'Membrii actuali';

  @override
  String get charactersCount => 'numără Caracterele';

  @override
  String get wordCountLabel => 'numără Cuvintele';

  @override
  String get overview => 'Prezentare generală';

  @override
  String get analytics => 'Analytics';

  @override
  String get quickLook => 'Privire rapidă';

  @override
  String get likesNoun => 'Like';

  @override
  String get commentsNoun => 'Comentarii';

  @override
  String get libraryNoun => 'Biblioteca';

  @override
  String get authorNoteTab => 'Nota autorului';

  @override
  String get storyTip => 'Sfat de poveste';

  @override
  String get dashboardAuthorNoteDesc =>
      'Asigurați-vă că imaginea de copertă este de înaltă calitate. Cititorii dau clic pe coperți atractive cu 40% mai mult.';

  @override
  String get formatInteractive => 'Povestea interactivă';

  @override
  String get formatStandard => 'Standard';

  @override
  String get interactiveStoryDesc =>
      'Creați o ficțiune interactivă cu căi ramificate și diferite terminații bazate pe alegerile cititorului.';

  @override
  String get standardStoryDesc =>
      'Experiență tradițională de lectură liniară scrisă capitol cu capitol.';

  @override
  String get nodes => 'Noduri';

  @override
  String get roadmap => 'Foaia de parcurs';

  @override
  String get howToWriteInteractive => 'Cum se scrie o poveste interactivă?';

  @override
  String get howToWriteStep1Title => 'Creați nodul de pornire';

  @override
  String get howToWriteStep1Desc =>
      'Primul nod pe care îl adăugați devine punctul de intrare al poveștii.';

  @override
  String get howToWriteStep2Title => 'Scrieți textul poveștii';

  @override
  String get howToWriteStep2Desc =>
      'Scrieți paragrafele pe care cititorul le va vedea în interiorul nodului.';

  @override
  String get howToWriteStep3Title => 'Adăugați opțiuni de decizie';

  @override
  String get howToWriteStep3Desc =>
      'Adaugă butoane precum „Mergi la stânga”, „Mergi la dreapta” pentru cititor.';

  @override
  String get howToWriteStep4Title => 'Conectați nodurile împreună';

  @override
  String get howToWriteStep4Desc => 'Selectați la ce nod duce fiecare decizie.';

  @override
  String get howToWriteStep5Title => 'Setați puncte finale';

  @override
  String get howToWriteStep5Desc =>
      'Marcați nodurile unde se termină povestea ca „Punctul final”.';

  @override
  String get gotItClose => 'Am înțeles, aproape';

  @override
  String get totalNodes => 'Total Noduri';

  @override
  String get endPoints => 'Puncte finale';

  @override
  String get noChoiceNodes => 'Fără alegeri';

  @override
  String get unlinkedOptions => 'Deconectat';

  @override
  String get fullyLinked => 'Complet conectat';

  @override
  String get missingLink => 'Link lipsă';

  @override
  String get noOptions => 'Fără opțiuni';

  @override
  String get endNode => 'Nodul final';

  @override
  String get unlinked => 'Deconectat';

  @override
  String get notSet => 'Nu setat';

  @override
  String nodeOptions(int count) {
    return 'Opțiuni: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Sigur doriți să ștergeți acest nod și opțiunile asociate acestuia?';

  @override
  String get treeStartNode => 'Start Node';

  @override
  String get treeNormalNode => 'Nod obișnuit';

  @override
  String get treeEndNode => 'Nodul final';

  @override
  String get treeWarning => 'Lipsă/Eroare';

  @override
  String routeTo(String target) {
    return 'Țintă: $target';
  }

  @override
  String get nodeEditor => 'Editor de noduri';

  @override
  String get addNode => 'Adăugați un nou nod';

  @override
  String get editNode => 'Editare nod';

  @override
  String get nodeTitle => 'Titlul nodului';

  @override
  String get nodeContent => 'Conținutul poveștii';

  @override
  String get nodeTitleHint => 'Ex: Pădurea Întunecată';

  @override
  String get nodeContentHint =>
      'Ce se întâmplă în această parte a poveștii? Descrie scena...';

  @override
  String get nodeIsEnd => 'Este acesta un punct de sfârșit?';

  @override
  String get nodeIsEndDesc =>
      'Dacă este selectat, nu sunt oferite opțiuni și povestea se termină aici.';

  @override
  String get options => 'Opțiuni';

  @override
  String get addOption => 'Adăugați opțiunea';

  @override
  String get optionTextHint => 'Ex: Mergeți mai adânc în pădure';

  @override
  String get targetNodeNotSet => 'Nodul țintă nu este setat';

  @override
  String targetNodeSet(String target) {
    return 'Țintă: $target';
  }

  @override
  String get selectTargetNode => 'Selectați Nodul țintă';

  @override
  String get nodeStartStart => 'Începe de la capăt';

  @override
  String nodeTransitions(int count) {
    return 'Pasul $count';
  }

  @override
  String get decisionRequired => 'Decizia necesară:';

  @override
  String get noOptionForReader => 'Nu au adăugat opțiuni pentru cititor aici.';

  @override
  String get optionNotLinked =>
      'Această opțiune nu este încă legată de niciun nod!';

  @override
  String get storyEnd => 'SFÂRȘITUL';

  @override
  String storyEndSteps(int count) {
    return 'Ați ajuns la acest final în $count pași!';
  }

  @override
  String get storyEndChoices => 'Alegerile tale te-au condus la acest final.';

  @override
  String get playAgainDiff => 'Joacă din nou cu opțiuni diferite';

  @override
  String get badgeInteractive => 'INTERACTIV';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'AUDIOBOOK';

  @override
  String get likeLoginRequired =>
      'Trebuie să vă autentificați pentru a aprecia.';

  @override
  String get giftLoginRequired =>
      'Trebuie să vă autentificați pentru a trimite un cadou.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Monede trimise autorului! Mulțumesc 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Nu s-a putut trimite cadoul: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'A apărut o eroare: $error';
  }

  @override
  String get targetNodeNotFound => 'Nodul țintă nu a fost găsit.';

  @override
  String get noDataFound => 'Nu s-au găsit date.';

  @override
  String get goBack => 'Du-te înapoi';

  @override
  String welcomeUser(String name) {
    return 'Bun venit, $name';
  }

  @override
  String get writeJourneyReady =>
      'Ce poți face astăzi în călătoria ta ca autor?';

  @override
  String get coAuthors => 'Co-autori';

  @override
  String get addCoAuthor => 'Adăugați';

  @override
  String get noCoAuthorsYet => 'Încă nu există co-autori.';

  @override
  String get searchUserHint => 'Caută cu numele de utilizator...';

  @override
  String get coAuthorInviteTitle => 'Invitație de co-autor';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName te-a adăugat ca co-autor la povestea „$senderName”!';
  }

  @override
  String get unnamedStory => 'Povestea fără nume';

  @override
  String get anonymousWriter => 'Un scriitor';

  @override
  String currentlyEditing(String name) {
    return 'Editare în prezent: $name';
  }

  @override
  String get unnamedCoAuthor => 'Coautor';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Vă recomandăm să lăsați cel puțin 3 capitole libere pentru Codex Originals. Dacă cititorii le plac primele capitole, vor dori să cumpere restul poveștii.';

  @override
  String get swipeUpForNextCody => 'Glisați în sus pentru următorul Cody\'s';

  @override
  String get featuresSection => 'CARACTERISTICI';

  @override
  String get codexWrapped => 'Codex Wrapped';

  @override
  String get codexWrappedDesc => 'Rezumatul dvs. anual de lectură';

  @override
  String get readingChallenges => 'Provocări de lectură';

  @override
  String get readingChallengesDesc => 'Stabilește-ți obiectivele de lectură';

  @override
  String get writingStreak => 'Writing Streak';

  @override
  String get writingStreakDesc => 'Urmăriți-vă obiceiul zilnic de a scrie';

  @override
  String get bookClubs => 'Cluburi de carte';

  @override
  String get bookClubsDesc => 'Citiți și discutați împreună';

  @override
  String get writingMarathon => 'Maraton de scris';

  @override
  String get writingMarathonDesc => 'Evenimente în stil NaNoWriMo';

  @override
  String get wrappedLoading => 'Rezumând anul tău...';

  @override
  String get wrappedNoData => 'Nu sunt suficiente date încă';

  @override
  String get wrappedNoDataDesc =>
      'Continuați să citiți și să scrieți pentru a vă debloca Codex Wrapped!';

  @override
  String get wrappedSwipe => 'Glisați';

  @override
  String wrappedYourYear(int year) {
    return '$year a fost anul tău!';
  }

  @override
  String get wrappedStoriesRead => 'povestiri citite';

  @override
  String get wrappedTopGenre => 'Genul de top';

  @override
  String get wrappedTopGenreDesc => 'Genul care ți-a furat inima';

  @override
  String get wrappedReadingTime => 'Timp total de citire';

  @override
  String get wrappedReadingTimeDesc =>
      'ore petrecute scufundându-se în povești';

  @override
  String get wrappedWordsRead => 'Maraton de cuvinte';

  @override
  String get wrappedWordsReadDesc => 'cuvintele citite';

  @override
  String get wrappedWriterSoul => 'Sufletul scriitorului';

  @override
  String get wrappedWriterSoulDesc => 'cuvintele scrise';

  @override
  String wrappedPercentile(int percentile) {
    return 'Sunteți în topul $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Printre cititorii de Codex';

  @override
  String get wrappedLongestStreak => 'Cea mai lungă serie';

  @override
  String get wrappedLongestStreakDesc =>
      'zile consecutive de scriere - minunat!';

  @override
  String get quizTitle => 'Ce personaj esti?';

  @override
  String get quizDesc => 'Faceți testul de personalitate!';

  @override
  String get quizYouAre => 'esti...';

  @override
  String quizShareText(String name) {
    return 'Am primit $name! Ce personaj esti? #Codex';
  }

  @override
  String get quizChatBtn => 'Chat';

  @override
  String get quoteStudioTitle => 'Card de cotație';

  @override
  String get quoteStudioShareBtn => 'Distribuie';

  @override
  String get quoteCardTitle => 'Card de cotație';

  @override
  String get quoteShare => 'Distribuie';

  @override
  String get challengesTitle => 'Provocări de lectură';

  @override
  String get challengesEmpty => 'Niciun obiectiv încă stabilit';

  @override
  String get challengesEmptyDesc =>
      'Stabilește-ți obiective de lectură pentru a-ți stimula motivația!';

  @override
  String get challengesAddGoal => 'Adăugați un obiectiv';

  @override
  String get challengesPickGoal => 'Alegeți un obiectiv';

  @override
  String get challengesSetTarget => 'Stabilește-ți ținta';

  @override
  String challengesGoalSet(int target) {
    return 'Obiective stabilite: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Obiectiv de citire';
  }

  @override
  String get challengeGenreExplorer => 'Explorator de gen';

  @override
  String get challengeNewAuthors => 'Descoperirea unui nou autor';

  @override
  String get challengeReadingMarathon => 'Maraton de lectură';

  @override
  String get challengeChapterHunter => 'Chapter Hunter';

  @override
  String get streakTitle => 'Writing Streak';

  @override
  String get streakDaysInRow => 'zile la rând';

  @override
  String streakLongest(int days) {
    return 'Cel mai lung: $days zile';
  }

  @override
  String get streakCalendar => 'Scrierea calendarului';

  @override
  String get streakDailyGoal => 'Obiectivul zilnic';

  @override
  String get streakRecordStreak => 'Record Record';

  @override
  String get streakFreezing => 'Streak este înghețat!';

  @override
  String get streakFreezingDesc =>
      'Nu ai scris azi. Salvați-vă șirul pentru 10 monede!';

  @override
  String get streakRescue => 'Salvare';

  @override
  String get streakRescued => 'Streak salvat! 🔥';

  @override
  String get streakNotEnoughCoins => 'Nu sunt suficiente monede';

  @override
  String get streakLessLabel => 'Mai puțin';

  @override
  String get streakMoreLabel => 'Mai mult';

  @override
  String get streakWords => 'Cuvinte';

  @override
  String get bookClubTitle => 'Cluburi de carte';

  @override
  String get bookClubDiscover => 'Descoperă';

  @override
  String get bookClubMine => 'Cluburile mele';

  @override
  String get bookClubCreate => 'Creați un club';

  @override
  String get bookClubJoin => 'Alăturați-vă';

  @override
  String get bookClubJoined => 'Te-ai alăturat clubului! 🎉';

  @override
  String get bookClubCreated => 'Club creat! 🎉';

  @override
  String get bookClubNoClubs => 'Nu există cluburi încă. Creați-l pe primul!';

  @override
  String get bookClubNoJoined => 'Încă nu te-ai alăturat niciunui club';

  @override
  String get bookClubName => 'Numele clubului';

  @override
  String get bookClubDescription => 'Descriere';

  @override
  String get bookClubStoryId => 'ID poveștii (opțional)';

  @override
  String bookClubMembers(int count) {
    return '$count membri';
  }

  @override
  String get liveReadingTitle => 'Lectură în direct';

  @override
  String get liveLabel => 'LIVE';

  @override
  String get liveListeners => 'ascultători';

  @override
  String get liveYouAreReading => 'Tu citești';

  @override
  String get liveYouAreListening => 'Ascultând';

  @override
  String get liveReading => 'Tu citești';

  @override
  String get liveListening => 'Ascultând';

  @override
  String get liveWriteMsg => 'Scrie un mesaj...';

  @override
  String get liveChatHint => 'Tastați un mesaj...';

  @override
  String get liveSessionEnded => 'Sesiune s-a încheiat';

  @override
  String get betaReaderTitle => 'Selectați Cititoare Beta';

  @override
  String get betaReaderInfo =>
      'Cititorii selectați pot citi și comenta capitolul înainte de a fi publicat. Puteți selecta până la 5 persoane.';

  @override
  String betaReaderSend(int count) {
    return 'Trimite ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Trimis către cititorii beta $count! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Nu s-au găsit urmăritori';

  @override
  String get betaInviteTitle => '📝 Invitație de lectură beta';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Ați fost invitat să citiți „$storyTitle” — $storyTitle înainte de a fi publicat!';
  }

  @override
  String get marathonTitle => 'Maraton de scris';

  @override
  String get marathonStyle => 'Stilul NaNoWriMo';

  @override
  String get marathonActiveEvents => 'Evenimente active';

  @override
  String get marathonLeaderboard => '🏆 Clasament';

  @override
  String get marathonNoEvents => 'Niciun eveniment activ momentan';

  @override
  String get marathonComingSoon => 'Marele maraton începe în noiembrie!';

  @override
  String get marathonJoin => 'Alăturați-vă';

  @override
  String marathonTargetWords(int target) {
    return 'Țintă: $target cuvinte';
  }

  @override
  String get marathonJoined => 'Te-ai înscris la maraton! ✍️';

  @override
  String get marathonWords => 'cuvinte';

  @override
  String marathonTarget(int count) {
    return 'Țintă: $count cuvinte';
  }

  @override
  String marathonWordCount(int count) {
    return '$count cuvinte';
  }

  @override
  String get giftChapterTitle => '🎁 Cadou episod!';

  @override
  String get giftChapterPrice => 'Pentru 5 monede';

  @override
  String get giftSearchUser => 'Caută utilizator...';

  @override
  String get giftSendBtn => 'Trimite 🎁';

  @override
  String get giftNotEnoughCoins => 'Nu sunt suficiente monede';

  @override
  String get giftAlreadyOwned => 'Acest utilizator deține deja acest capitol';

  @override
  String get giftNotifTitle => '🎁 Cadou de capitol!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender ți-a făcut cadou capitolul „$sender”!';
  }

  @override
  String get audioComments => 'Comentarii audio';

  @override
  String get audioCommentsRecord => 'Înregistrează';

  @override
  String get audioCommentsStop => 'Oprește-te';

  @override
  String get audioCommentsEmpty =>
      'Niciun comentariu audio încă. Fii primul! 🎙️';

  @override
  String get audioCommentAdded => 'Comentariu audio adăugat!';

  @override
  String get spoilerLabel => '⚠️ Spoiler — Atingeți pentru a dezvălui';

  @override
  String purchaseBuyAll(int price) {
    return 'Cumpărați toate ($price monede)';
  }

  @override
  String get purchaseBuyAllDesc => 'Deblocați toate capitolele simultan';

  @override
  String get purchaseBuyAllTitle => 'Cumpărați toate capitolele';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Deblocați toate capitolele pentru monede $price? (20% reducere!)';
  }

  @override
  String get purchaseBuyBtn => 'CUMPĂRĂ';

  @override
  String get purchaseSuccess => 'Toate capitolele deblocate! 🎉';

  @override
  String get pdfExportTitle => 'Descărcați ca PDF';

  @override
  String get pdfExportDesc => 'Citiți povestea offline';

  @override
  String get pdfGenerating => 'Se generează PDF...';

  @override
  String get pdfGenerateError => 'Nu s-a putut genera PDF';

  @override
  String get voiceMappingTitle => 'Cartografie vocală';

  @override
  String get voiceMappingSave => 'Salvați';

  @override
  String get voiceMappingInfo =>
      'Selectați o voce diferită pentru fiecare personaj. În timpul citirii TTS, dialogurile vor fi citite cu vocea mapată.';

  @override
  String get voiceMappingSaved => 'Mapările vocale au fost salvate! 🎙️';

  @override
  String get voiceMappingNarrator => 'Narator';

  @override
  String get fanficLabel => 'Fan Fiction';

  @override
  String get fanficOriginalStory => 'Povestea originală';

  @override
  String get fanficBadge => 'FAN FICTION';

  @override
  String get fanficCreateLabel => 'Este asta o fan fiction?';

  @override
  String get fanficSelectOriginal => 'Selectați povestea originală';

  @override
  String get storyViews => 'Vizualizări';

  @override
  String get storyLikes => 'Like';

  @override
  String get storyStatus => 'Stare';

  @override
  String get storyCompleted => 'Terminat';

  @override
  String get storyOngoing => 'În curs de desfășurare';

  @override
  String get storyCopyright => 'Drepturi de autor';

  @override
  String get storyAllRightsReserved => 'Toate drepturile rezervate';

  @override
  String get storyTargetAudience => 'Publicul țintă';

  @override
  String get storyGeneral => 'general';

  @override
  String storyChapter(int num) {
    return 'Capitolul $num';
  }

  @override
  String get settingsLibrary => 'Biblioteca';

  @override
  String get editorPicksManagement => 'Managementul alegerilor editorului';

  @override
  String get editorPicksAddList => 'Adăugați o listă';

  @override
  String get editorPicksCreateNew => 'Creați nou';

  @override
  String get editorPicksShowOnHome => 'Afișează pe Acasă';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Când această funcție este dezactivată, alegerile nu vor apărea pe pagina de pornire.';

  @override
  String get editorPicksNoneYet => 'Nicio alegere a editorului încă';

  @override
  String get editorPicksGetStarted =>
      'Începeți cu „Adăugați o listă” sau „Creați o nouă listă”';

  @override
  String get editorPicksUntitled => 'Fără titlu';

  @override
  String get editorPicksUnknown => 'Necunoscut';

  @override
  String editorPicksStoryCount(int count) {
    return '$count povești';
  }

  @override
  String get editorPicksDeactivate => 'Dezactivați';

  @override
  String get editorPicksActivate => 'Activați';

  @override
  String get editorPicksChangePriority => 'Schimbați prioritatea';

  @override
  String get editorPicksEdit => 'Editați';

  @override
  String get editorPicksDeleteLabel => 'Ștergeți';

  @override
  String get editorPicksPriorityHint => 'Prioritate (mai mare = sus)';

  @override
  String get editorPicksCancel => 'ANULAREA';

  @override
  String get editorPicksSave => 'SALVAȚI';

  @override
  String get editorPicksDeleteTitle => 'Ștergeți alegerea';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '„$title” va fi șters. esti sigur?';
  }

  @override
  String get editorPicksDeleteButton => 'ȘTERGE';

  @override
  String get editorPicksImportPublicLists => 'Importă liste publice';

  @override
  String get editorPicksNoPublicLists =>
      'Nu s-au găsit liste publice de lectură';

  @override
  String get editorPicksUnnamed => 'Nenumit';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator povești';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '„$title” a fost adăugat la alegerile editorului!';
  }

  @override
  String get editorPicksDefaultCurator => 'Editori Codex';

  @override
  String get editorPicksNewPickTitle => 'Noua alegere a editorului';

  @override
  String get editorPicksTitleLabel => 'Titlu';

  @override
  String get editorPicksTitleHint => 'Pentru zilele ploioase...';

  @override
  String get editorPicksCuratorLabel => 'Numele editorului';

  @override
  String get editorPicksCoverUrlLabel => 'Adresa URL de copertă (opțional)';

  @override
  String get editorPicksTagsLabel => 'Etichete (separate prin virgulă)';

  @override
  String get editorPicksTagsHint => 'romantic, aventură';

  @override
  String get editorPicksCreateButton => 'CREAȚI';

  @override
  String get editorPicksCreatedSuccess => 'S-a creat o nouă alegere!';

  @override
  String get editorPicksEditTitle => 'Editați alegerea';

  @override
  String get editorPicksCoverUrlShort => 'Adresa URL a copertei';

  @override
  String get editorPicksTagsShortLabel => 'Etichete (virgulă)';

  @override
  String get editorPicksUpdateButton => 'UPDATE';

  @override
  String get editorPicksSectionTitle => 'Alegerile editorului';

  @override
  String get storyDnaTitle => 'ADN-ul povestirii tale';

  @override
  String get storyDnaSubtitle => 'Obiceiurile tale de citit';

  @override
  String get writerStories => 'Povești';

  @override
  String get writerReads => 'Citeste';

  @override
  String get writerFollowers => 'Urmaritori';

  @override
  String get searchInStories => 'Caută în povești...';

  @override
  String get collaboratorsTab => 'Colaboratori';

  @override
  String get quickActions => 'Acțiuni rapide';

  @override
  String get previewAction => 'Previzualizare';

  @override
  String get finishAction => 'Termină';

  @override
  String get continueAction => 'Continuă';

  @override
  String get mapTab => 'Harta';

  @override
  String get relationsTab => 'Relații';

  @override
  String get detailedAnalysis => 'Analiza detaliata';

  @override
  String get analyticsSubtitle =>
      'Descoperiți performanța poveștii și publicul dvs.';

  @override
  String get editMetadata => 'Editați metadatele';

  @override
  String get markAsCompleted => 'Marcați ca finalizat';

  @override
  String get markAsOngoing => 'Marcați ca în curs';

  @override
  String get dangerZone => 'Zona de pericol';

  @override
  String get deleteStoryPermanently => 'Ștergeți permanent povestea';

  @override
  String get globalRanking => 'CLASAMENT GLOBAL';

  @override
  String get newAudioChapterTitle => 'Nou capitol audio';

  @override
  String get untitledStory => 'Fără titlu';

  @override
  String get anAuthor => 'Un Autor';

  @override
  String get tapToContinue => 'Atingeți pentru a continua';

  @override
  String get deleteDraft => 'Ștergeți schița';

  @override
  String get deleteDraftConfirm =>
      'Sigur doriți să ștergeți definitiv această schiță?';

  @override
  String get deleteAction => 'Ștergeți';

  @override
  String get analysisTab => 'Analiza';

  @override
  String get notEnoughChaptersForAnalysis =>
      'Nu sunt suficiente capitole pentru analiză.';

  @override
  String get engagementScore => 'Scor de implicare';

  @override
  String get readingConsistency => 'Consecvența citirii';

  @override
  String get chapterTransitionRate => 'Rata de tranziție a capitolului (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Gestionați abonamentul';

  @override
  String get mySubscribers => 'Abonații mei';

  @override
  String get mySubscribersDesc => 'Vizualizați abonații dvs';

  @override
  String get appearance => 'Aspectul';

  @override
  String get mySubscriptionsTitle => 'Abonamentele mele';

  @override
  String get webVersionBeta => 'VERSIUNEA WEB (BETA)';

  @override
  String get webServer => 'Server Web';

  @override
  String webServerRunning(String url) {
    return 'Rulare: $url';
  }

  @override
  String get webServerDesc => 'Scrieți-vă poveștile din browserul desktop';

  @override
  String get addressCopied => 'Adresa a fost copiată în clipboard!';

  @override
  String get webVersionTitle => 'Versiunea Web Codex';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'Versiunea web Codex este în prezent în versiune beta și în curs de dezvoltare activă. Această funcție este disponibilă exclusiv pentru autorii care folosesc aplicația.';

  @override
  String get whyWebVersion => 'De ce versiunea web?';

  @override
  String get webFeature1 =>
      'Scrieți confortabil pe un ecran mare — utilizați ecranul lat al desktopului și tastatura completă pentru a vă scrie poveștile mult mai eficient.';

  @override
  String get webFeature2 =>
      'Sincronizare instantanee — tot ce scrieți pe telefon sau pe web apare instantaneu pe cealaltă platformă.';

  @override
  String get webFeature3 =>
      'Experiență profesională de scriere — duceți-vă experiența de autor la nivelul următor cu un editor mai larg, o bară de instrumente avansată și o interfață personalizată pentru desktop.';

  @override
  String get connectionInfo => 'Informații de conectare';

  @override
  String get connectionDesc =>
      'Deschideți adresa de mai sus în browserul computerului dvs. Telefonul și computerul dvs. trebuie să fie în aceeași rețea Wi-Fi.';

  @override
  String get betaWarning =>
      'Unele funcții pot fi limitate în timpul beta sau pot apărea erori neașteptate. Acceptă 13 limbi diferite, dar este posibil să lipsească traduceri. Feedback-ul dumneavoastră este foarte valoros pentru noi.';

  @override
  String get okButton => 'OK';

  @override
  String get themeTitle => 'Temă';

  @override
  String get themeLight => 'Lumină';

  @override
  String get themeDark => 'Întuneric';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get chooseTheme => 'Alege tema';

  @override
  String get followDeviceSetting => 'Urmați setarea dispozitivului';

  @override
  String get brightTheme => 'Tema strălucitoare';

  @override
  String get darkThemeDesc => 'Tema întunecată';

  @override
  String get wrappedTotalReadTime => 'Timp total de citire';

  @override
  String get wrappedReadHoursDesc => 'ore scufundate în povești';

  @override
  String get wrappedWordMarathon => 'Maraton de cuvinte';

  @override
  String get wrappedAuthorSoul => 'Suflet de autor';

  @override
  String get wrappedWordsWrittenDesc => 'cuvintele scrise';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Top $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Printre cititorii de Codex';

  @override
  String wrappedStreakDays(int days) {
    return '$days zile';
  }

  @override
  String get wrappedStreakDesc => 'a scris consecutiv - uimitor!';

  @override
  String get wrappedKeepExploring => 'Continuați să explorați!';

  @override
  String get challengeYearlyBooksDesc => 'Câte povești vei citi anul acesta?';

  @override
  String get challengeMonthlyGenres => 'Explorator de gen';

  @override
  String get challengeMonthlyGenresDesc =>
      'Citiți povești în diferite genuri luna aceasta';

  @override
  String get challengeNewAuthorsDesc => 'Descoperiți noi autori anul acesta';

  @override
  String get challengeReadingHours => 'Maraton de lectură';

  @override
  String get challengeReadingHoursDesc => 'Câte ore vei citi anul acesta?';

  @override
  String get challengeChaptersRead => 'Chapter Hunter';

  @override
  String get challengeChaptersReadDesc =>
      'Câte capitole vei termina anul acesta?';

  @override
  String get challengeTypeTitle1 => 'Obiectivul anual de lectură';

  @override
  String get challengeTypeTitle2 => 'Explorator de gen';

  @override
  String get challengeTypeTitle3 => 'Descoperirea unui nou autor';

  @override
  String get challengeTypeTitle4 => 'Maraton de lectură';

  @override
  String get challengeTypeTitle5 => 'Chapter Hunter';

  @override
  String get challengeTypeDesc1 => 'citeste povesti';

  @override
  String get challengeTypeDesc2 => 'descoperi diferite genuri';

  @override
  String get challengeTypeDesc3 => 'descoperi noi autori';

  @override
  String get challengeTypeDesc4 => 'citește orele';

  @override
  String get challengeTypeDesc5 => 'termina capitolele';

  @override
  String get bookClubNotStarted => 'Nu a început încă';

  @override
  String get bookClubDefaultName => 'Clubul de carte';

  @override
  String get bookClubWeek1 => 'Săptămâna 1';

  @override
  String get challengeDefault => 'provocare';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Tastând...';

  @override
  String get startChatConversation =>
      'Trimite primul mesaj pentru a începe conversația.';

  @override
  String get chatBubblePost => 'Postează';

  @override
  String get chatBubblePostNotFound => 'Postarea nu a fost găsită';

  @override
  String get chatBubbleAnonymous => 'Anonim';

  @override
  String get chatBubbleStory => 'Povestea';

  @override
  String get chatBubbleRead => 'Citiți';

  @override
  String get errorLoadingContent => 'Eroare la încărcarea conținutului.';

  @override
  String get newLikeTitle => 'Like nou!';

  @override
  String chapterWithNumber(int number) {
    return 'Capitolul $number';
  }

  @override
  String get nextChapter => 'URMĂTORUL CAPITOLUL';

  @override
  String get prevChapter => 'CAPITOLUL ANTERIOR';

  @override
  String get shareSelectedText => 'Partajați textul selectat';

  @override
  String get selectTextFirst => 'Selectați mai întâi textul';

  @override
  String get shareAsDiscussionDescription =>
      'Distribuie ca postare în discuții';

  @override
  String get shareStoryToFriendDescription => 'Trimite povestea ca mesaj';

  @override
  String get selectTextToShare => 'Selectați textul de partajat';

  @override
  String get autoArrange => 'Aranjare automată';

  @override
  String get factionPowerInfluence => 'Valori de putere și influență';

  @override
  String get factionPower => 'Putere';

  @override
  String get factionInfluence => 'Influență';

  @override
  String get factionLeader => 'Lider de fracțiune';

  @override
  String get factionLeaderRole => 'Lider';

  @override
  String get factionNoLeaderSelected => 'Niciun lider selectat';

  @override
  String get factionNoLeader => 'Nici un lider';

  @override
  String get factionNoMembers => 'Nu există încă membri în această facțiune.';

  @override
  String factionPowerPercent(String value) {
    return 'Puterea facțiunii: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Influență: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Lider: $name';
  }

  @override
  String get factionPowerLabel => 'Putere';

  @override
  String get factionInfluenceLabel => 'Influență';

  @override
  String get timelineDateLabel => 'Data/Ora';

  @override
  String get mapLoadError => 'Harta nu a putut fi încărcată (CORS/Rețea)';

  @override
  String get mapCartographyPanel => 'PANOU CARTOGRAFIE';

  @override
  String get mapAllLocations => 'Toate locațiile';

  @override
  String get mapNoLocationsFound => 'Nu au fost găsite locații.';

  @override
  String get mapPinLocationType => 'Tip locație';

  @override
  String get mapPinDefault => 'Punct standard';

  @override
  String get mapPinCastle => 'Castelul / Cetatea';

  @override
  String get mapPinCity => 'Oraș / Așezare';

  @override
  String get mapPinForest => 'Pădure / Regiunea';

  @override
  String get mapPinDungeon => 'Temnita / Beci';

  @override
  String get mapPinTemple => 'Templu/Zona Sacră';

  @override
  String get relationTreeView => 'Arborele genealogic';

  @override
  String get relationNetworkView => 'Rețeaua de relații';

  @override
  String generationLevel(int level) {
    return 'Generația $level';
  }

  @override
  String get spouse => 'Soțul';

  @override
  String get siblings => 'Frați';

  @override
  String get descendants => 'Descendenții';

  @override
  String get ancestors => 'Strămoșii';

  @override
  String get familyTreeTab => 'Arborele genealogic';

  @override
  String get moreFamilyTrees => 'Mai mult';

  @override
  String get createFamilyTree => 'Creați un arbore genealogic';

  @override
  String get familyTreeName => 'Nume de familie';

  @override
  String get familyTreeNameHint => 'de ex. Familia Crawley';

  @override
  String get addFamilyMember => 'Adăugați membru';

  @override
  String get editFamilyMember => 'Editează membru';

  @override
  String get memberName => 'Nume';

  @override
  String get memberNameHint => 'Introduceți numele persoanei';

  @override
  String get relatedTo => 'Legat de';

  @override
  String get relationLabelTitle => 'Relație';

  @override
  String get relationLabelHint => 'de ex. Fiu, fiică, soție, nepot...';

  @override
  String get familyFounder => 'Fondatorul familiei';

  @override
  String get noFamilyTreesYet => 'Nu s-a creat încă arbore genealogic.';

  @override
  String get noMembersYet =>
      'Niciun membru încă în acest arbore.\nÎncepeți prin adăugarea fondatorului.';

  @override
  String get deleteFamilyTree => 'Ștergeți arborele genealogic';

  @override
  String get deleteMember => 'Șterge membru';

  @override
  String get familyTreeDeleteConfirm =>
      'Sigur doriți să ștergeți acest arbore genealogic și toți membrii acestuia?';

  @override
  String get memberDeleteConfirm => 'Sigur doriți să ștergeți acest membru?';

  @override
  String get familyTreeCreated => 'Arborele genealogic creat.';

  @override
  String get selectNone => 'Niciunul (Strămoșul rădăcină)';

  @override
  String get founderLabel => 'Fondator';

  @override
  String get swipeUpDiscover => 'Glisați în sus pentru a descoperi';

  @override
  String get postSaved => 'Postare salvată!';

  @override
  String get postUnsaved => 'Postarea a fost eliminată din salvat.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Glisări zilnice spre stânga: $count';
  }

  @override
  String get matchEveryone => 'Toată lumea';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Interes comun: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Gustul de ficțiune comun ✍️';

  @override
  String get authorCompatibility => 'Compatibilitate autor ✨';

  @override
  String get itsAMatch => 'ESTE UN MECI! 🎉';

  @override
  String get icebreakerPrompt =>
      'Spărgătorul de gheață: Întrebați-i:\n„Ce te inspiră cel mai mult când scrii?” ✍️';

  @override
  String get addBook => 'Adaugă carte';

  @override
  String get matchProfilePreviewReason => 'Previzualizare profil ✨';

  @override
  String get profileDefaultName => 'Nume';

  @override
  String get genrePsychology => 'psihologie';

  @override
  String get genrePersonalGrowth => 'Creșterea personală';

  @override
  String get focusModeTitle => 'Modul de focalizare (Pomodoro)';

  @override
  String get focusModeTooltip => 'Modul de focalizare (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Setează-ți timpul de lectură și rămâi concentrat. Vei câștiga 25 XP când se termină timpul!';

  @override
  String get focusModeComplete =>
      'Ați finalizat cu succes Modul Focus! Ai câștigat 25 XP.';

  @override
  String get focusModeCongrats => 'Felicitări!';

  @override
  String get focusModeClose => 'Închide';

  @override
  String get focusModePause => 'Pauză';

  @override
  String get focusModeResume => 'Reluați';

  @override
  String get focusModeStop => 'Oprește-te';

  @override
  String get focusModeTestLabel => '10 secunde (mod test)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Min';
  }

  @override
  String get messagesTab => 'Mesaje';

  @override
  String get newDiscussion => 'DISCUȚIE NOUĂ';

  @override
  String get filters => 'FILTRE';

  @override
  String get allPosts => 'Toate Postările';

  @override
  String get popularTopics => 'Subiecte populare';

  @override
  String get myPosts => 'Postările mele';

  @override
  String get communityFeed => 'Feed comunitar';

  @override
  String get searchDiscussionsHint => 'Caută discuții...';

  @override
  String get popupAnnouncements => 'Anunțuri pop-up';

  @override
  String get popupAnnouncementsDesc =>
      'Gestionați ferestrele pop-up de anunțuri personalizate afișate utilizatorilor la lansarea aplicației și pe web.';

  @override
  String get newPopupAnnouncement => 'Anunț pop-up nou';

  @override
  String get editPopupAnnouncement => 'Editați anunțul';

  @override
  String get popupTitle => 'Titlul anunțului';

  @override
  String get popupMessage => 'Mesaj de anunț';

  @override
  String get popupImageUrl => 'Adresa URL a imaginii banner (opțional)';

  @override
  String get popupButtonText => 'Buton Text';

  @override
  String get popupActionUrl => 'Link de acțiune (URL - Opțional)';

  @override
  String get popupActiveDays => 'Durata de afișare';

  @override
  String get popupPlatform => 'Platformă țintă';

  @override
  String get popupAllPlatforms => 'Toate platformele';

  @override
  String get popupOnlyMobile => 'Doar Mobil';

  @override
  String get popupOnlyWeb => 'Doar Web';

  @override
  String get popupPublishNow => 'Publicați acum';

  @override
  String get popupAutoTranslateAll => 'Traduceți în toate limbile';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Tradus automat cu succes în 13 limbi! Verificați filele pentru a le revizui.';

  @override
  String get popupPreview => 'Previzualizare';

  @override
  String get popupPreviewMode =>
      'Modul de previzualizare (test de administrator)';

  @override
  String get popupStatistics => 'Statistici';

  @override
  String get popupViews => 'Vizualizări';

  @override
  String get popupClicks => 'Clicuri';

  @override
  String get popupCtr => 'Rata de clic (CTR)';

  @override
  String get popupRemainingDays => 'Durata rămasă';

  @override
  String get popupUnlimited => 'Nelimitat/Nedefinit';

  @override
  String get popupResetStats => 'Resetează statisticile';

  @override
  String get popupDeleteConfirm => 'Sigur doriți să ștergeți acest anunț?';

  @override
  String get popupResetStatsConfirm =>
      'Sigur doriți să resetați contoarele statistice?';

  @override
  String get popupNoAnnouncements => 'Nu s-au adăugat încă anunțuri pop-up.';

  @override
  String get popupInspectNow => 'Inspectați acum';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Pentru a vă abona la autor și pentru a accesa conținut premium, vă rugăm să utilizați aplicația mobilă Codex.';

  @override
  String get subscriptionRequiredNotice =>
      'Aplicația de abonament nu este aprobată sau activă.';

  @override
  String get directMessages => 'Mesaje directe';

  @override
  String get selectChatToStart =>
      'Selectați o conversație din listă pentru a începe conversația.';

  @override
  String get searchChats => 'Căutați chat-uri sau utilizatori...';

  @override
  String get typeYourMessage => 'Tastați un mesaj...';

  @override
  String get onlineNow => 'Online';

  @override
  String get adminPortal => 'Portalul de administrare Codex';

  @override
  String get adminPortalSubtitle =>
      'Centru complet de gestionare a sistemului, a conținutului și a utilizatorilor';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Șterge povestea';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Trimite notificări de flori emoji în funcție de limba dispozitivului utilizatorilor.';

  @override
  String get profilBasariylaTamamlandi => 'Profil completat cu succes!';

  @override
  String get yetkisizErisim => '⛔ ACCES NEAUTORIZAT';

  @override
  String get yeniHikayeBaslat => 'Începe o poveste nouă';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Imagine mare care va apărea în partea de sus a profilului dvs. Recomandat: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Notificare trimisă utilizatorului count!';

  @override
  String get buHikayeYetiskinIcerik =>
      'Această poveste conține conținut pentru adulți.';

  @override
  String get gider => 'CHELTUIELI';

  @override
  String get dugumKaydedildi => 'Nodul este salvat.';

  @override
  String get str1Bolum => '1 episod';

  @override
  String get yeniBolumYaz => 'Scrieți un nou capitol';

  @override
  String get hikayeYayinlansinMi => 'Publicați povestea?';

  @override
  String get kanalBulunamadi => 'Canalul nu a fost găsit.';

  @override
  String get str7Gun1Hafta => '7 zile (1 săptămână)';

  @override
  String get hataNexterror => 'Eroare: next.error';

  @override
  String get paraKazanmaSatinAlma =>
      'Câștig de bani, achiziții și responsabilități';

  @override
  String get istatistiklerSifirlandi => 'Statisticile au fost resetate.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Niciun comentariu încă.\\nFii primul care comentează!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Derulare inteligentă fără mâini';

  @override
  String get bolumBasligiYazin => 'Scrieți un titlu de secțiune...';

  @override
  String get hikayeyiSil1 => 'ȘTERGEȚI POVESTEA';

  @override
  String get bosBolumEkle => 'Adăugați o secțiune goală';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Nu poți trimite cadouri la propria ta poveste!';

  @override
  String get ortalamaOkumaSuresi => 'TIMP MEDIU DE CITIRE';

  @override
  String get kapakFotografiGuncellendi =>
      'Fotografia de copertă a fost actualizată!';

  @override
  String get buHikayeIcinHediye =>
      'Funcția de trimitere a cadourilor nu este activă pentru această poveste.';

  @override
  String get henuzTartismaBulunmuyor => 'Nu există încă discuții.';

  @override
  String get girisYapmalisiniz => 'Trebuie să vă conectați.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Vrăjitorul ți-a pregătit aventura!';

  @override
  String get magazaUrunIdSku => 'ID produs magazin (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'TRIMITEȚI NOTIFICARE TUTUROR UTILIZATORILOR';

  @override
  String get bolumleriYonet => 'Gestionați secțiuni';

  @override
  String get girisYapmanizGerekiyor => 'Trebuie să vă autentificați';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Pe măsură ce adăugați noduri, harta rutieră va fi creată automat.';

  @override
  String get islemYapiliyor => 'Tranzacție în curs...';

  @override
  String get ulkeDagilimi => '🌍 DISTRIBUȚIE LA TĂRĂ';

  @override
  String get tarihformatdatedata => 'DATA: _formatDate(data[';

  @override
  String get metinKopyalandi => 'Text copiat';

  @override
  String get secenekI1Orn => 'Opțiunea i + 1 (Ex: Mutare la stânga)';

  @override
  String get profilFotografi => 'Fotografie de profil';

  @override
  String get sonGuncellenen => 'Ultima actualizare';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'Fișierul audio a fost încărcat cu succes.';

  @override
  String get buyut => 'mări';

  @override
  String get hikayeBasariylaSilindi => 'Povestea a fost ștearsă cu succes.';

  @override
  String get henuzKullaniciDilVerisi =>
      'Nu există încă date despre limba utilizatorului.';

  @override
  String get codexYoneticiKonsolu => 'Consola de administrare Codex';

  @override
  String get str30Gun1Ay => '30 de zile (1 lună)';

  @override
  String get sesEsleme => 'Potrivirea vocii';

  @override
  String get pleaseSelectAChannel => 'Vă rugăm să selectați o imagine de canal';

  @override
  String get coinMiktari => 'SUMA MONEDA';

  @override
  String get siralamayiGuncelle => 'Actualizați clasamentul';

  @override
  String get str2026CodexTumHaklari =>
      '© 2026 Codex. Toate drepturile rezervate.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Votul tău a fost înregistrat cu succes! Soarta poveștii este în curs de stabilire.';

  @override
  String get gelir => 'VENITURI';

  @override
  String get birMesajYazinGondermek =>
      'Tastați un mesaj... (Enter pentru a trimite, Shift+Enter pentru linia nouă)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Gestionați securitatea contului și preferințele utilizatorului.';

  @override
  String get profilFotografiGuncellendi =>
      'Fotografia de profil a fost actualizată!';

  @override
  String get profiliGor => 'Vezi Profil';

  @override
  String get gelismisOzellikler => 'CARACTERISTICI AVANSATE';

  @override
  String get sekmeBulunamadi => 'Fila nu a fost găsită';

  @override
  String get appleGirisHatasiE => 'Eroare de conectare Apple: e';

  @override
  String get profiliGoruntule => 'Vizualizați profilul';

  @override
  String get detayIcinTikla => 'Click pentru detalii';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Activați/dezactivați funcțiile AI pentru toți utilizatorii.';

  @override
  String get str1BuradanBasla => '1. ÎNCEPE AICI';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Sigur doriți să vă deconectați de la contul dvs.?';

  @override
  String get ornekAlintiEkle => '🎲 Adăugați un exemplu de cotație';

  @override
  String get str3Gun => '3 zile';

  @override
  String get hikayeDallanmaHaritasi => 'Harta de ramificare a poveștii';

  @override
  String get enCokOkunan10 => 'Top 10 cele mai citite povești';

  @override
  String get yazarVeyaKullaniciAra => 'Căutați autor sau utilizator...';

  @override
  String get buyuMaceraOkulVe =>
      'Magie, aventură, școală și universuri captivante';

  @override
  String get ornCodex32Buyuk => 'Ex: Actualizare majoră Codex 3.2!';

  @override
  String get yeniBolumOlusturVe => 'Creați și montați o partiție nouă';

  @override
  String get otomatikTaslakOlusturur => 'Creează automat schițe';

  @override
  String get yorumunuzuYazin => 'Scrie comentariul tau...';

  @override
  String get lutfenBirHikayeSecin => 'Vă rugăm să alegeți o poveste.';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'Publicați ca o poveste plătită';

  @override
  String get degistir => 'Schimbare';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Notificare trimisă pentru numărarea utilizatorilor în limbi [selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi => 'Nu s-au găsit fișiere de redat';

  @override
  String get yoneticiPaneliniAc => 'Deschideți panoul de administrare';

  @override
  String get siralama => 'Aranjament';

  @override
  String get henuzMesajinizYok => 'Nu aveți încă mesaje';

  @override
  String get str10801620Onerilir => 'Se recomandă 1080×1620';

  @override
  String get okumaHizi => 'Viteza de citire';

  @override
  String get lutfenEnAzBir =>
      'Vă rugăm să completați titlul și textul anunțului în cel puțin o limbă.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Link de recomandare (URL - comun pentru toate limbile)';

  @override
  String get str14Gun2Hafta => '14 zile (2 săptămâni)';

  @override
  String get str10Bolum => '10 episoade';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'Nu există încă date despre gen.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Regulile platformei, termenii de utilizare și politicile de confidențialitate.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Avatar circular care va apărea în poveștile și comentariile tale.';

  @override
  String get sehirDagilimi => '🏙️ DISTRIBUȚIE ORĂȘALĂ';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Trimite notificare tuturor utilizatorilor.';

  @override
  String get tumHayaletVerileriSiler =>
      'Șterge toate datele fantomă și sincronizează contoarele cu datele reale.';

  @override
  String get altin => 'Aur';

  @override
  String get enCokBegenilen => 'Cele mai apreciate';

  @override
  String get magazaUrunId => 'ID PRODUS MAGAZIN';

  @override
  String get enFazla2Secenek => 'Maxim 2 variante';

  @override
  String get kisaBirAltNot =>
      'Puteți adăuga o scurtă notă de subsol sau context.';

  @override
  String get kapakResmiSec => 'Selectați Imagine de copertă';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Textul anunțului care urmează să fie afișat utilizatorilor...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Sigur doriți să ștergeți această secțiune? Această acțiune nu poate fi anulată.';

  @override
  String get nasilYapilir => 'Cum să?';

  @override
  String get dileOzelBildirim => 'NOTIFICARE SPECIFICA LIMBĂ';

  @override
  String get fotografYuklenemediE => 'Nu s-a încărcat fotografia: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Secțiune nouă creată și legată: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Încă nu a fost trimis niciun mesaj către canal.';

  @override
  String get ozelBirArkaPlan =>
      'Încărcați o fotografie de fundal personalizată sau personalizați degradeurile de culoare.';

  @override
  String get yeniDuyuru => 'ANUNȚ NOU';

  @override
  String get str90Gun3Ay => '90 de zile (3 luni)';

  @override
  String get duyuruSilindi => 'Anunțul a fost șters.';

  @override
  String get hataSnapshoterror => 'Eroare: snapshot.error';

  @override
  String get yorumGonderilemedi => 'Comentariul nu a putut fi trimis.';

  @override
  String get duyuruyuSil => 'Ștergeți anunțul';

  @override
  String get buHikayeyeIlkYorumu =>
      'Fii primul care comentează această poveste!';

  @override
  String get ilkBolumuYaz => 'Scrie primul capitol';

  @override
  String get gelismisDuzenleyici => 'Editor avansat';

  @override
  String get bildirimIcerigi => 'Conținut de notificare';

  @override
  String get bolumBasligi => 'Titlul secțiunii...';

  @override
  String get buHikayeninTelifHaklari =>
      'Drepturile de autor ale acestei povești îmi aparțin.';

  @override
  String get coinMiktari1 => 'Cantitatea de monede';

  @override
  String get sesEslemeleriKaydedildi => 'Meciuri vocale înregistrate!';

  @override
  String get str3YazarNotuAciklama =>
      '3. Nota autorului / Descrierea (Opțional)';

  @override
  String get kirpBaslangic => 'Începeți tăierea';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Câștigați bani din lucrările dvs., creșteți-vă statutul de autor și participați la evenimente.';

  @override
  String get enCokOkunan => 'Cele mai citite';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Anunț pop-up multilingv publicat cu succes!';

  @override
  String get sesliOkumaTts => 'Citiți cu voce tare (TTS)';

  @override
  String get fiyatCurrencysym => 'PREȚ (currencySym)';

  @override
  String get onizleTest => 'Previzualizare (Test)';

  @override
  String get ceviriHatasiE => 'Eroare de traducere: e';

  @override
  String get hataE => 'Eroare: e';

  @override
  String get sesDosyasiSecilirkenHata =>
      'Eroare la selectarea fișierului audio: e';

  @override
  String get konumAlinamadiE => 'Nu s-a putut obține locația: e';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'Reparațiile salvează datele secvenței.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Livrat cu succes tuturor utilizatorilor.';

  @override
  String get anaSayfayaDon => 'Reveniți la pagina de pornire';

  @override
  String get yeniSohbetBaslat => 'Începeți un nou chat';

  @override
  String get satis => 'VÂNZĂRI';

  @override
  String get vazgec => 'Anulează';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Scrieți o propoziție sau un citat puternic care va atrage atenția cititorilor.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Faceți upgrade pentru o experiență fără reclame, episoade exclusive și multe altele.';

  @override
  String get koleksiyonAdi => 'Numele colecției...';

  @override
  String get yeniYorum => 'Comentariu nou';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Povestea ta va deveni vizibilă pentru cititori. Vrei să continui?';

  @override
  String get kucult => 'reduce';

  @override
  String get sistemOnarildiResult => '✅ Sistem reparat: rezultat[';

  @override
  String get topluSistemMesaji => 'Mesaj de sistem în bloc';

  @override
  String get str365Gun1Yil => '365 de zile (1 an)';

  @override
  String get burasiHenuzBaglanmadi => 'Acest loc nu este încă conectat!';

  @override
  String get dileOzelTopluBildirim => 'Notificare în bloc specifică limbii';

  @override
  String get mesajIcerigi => 'Conținutul mesajului';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Episoade pe care le puteți asculta de la maeștri actori vocali';

  @override
  String get ayarlarYakindaEklenecek => 'Setările vor fi adăugate în curând';

  @override
  String get simdiYukselt => 'UPGRADE ACUM';

  @override
  String get yorumBegenisi => 'Like-uri de comentariu';

  @override
  String get oynatmaHatasiE => 'Eroare de redare: e';

  @override
  String get gorselAfisUrlIstege =>
      'Adresa URL a imaginii/bannerului (opțional - comun)';

  @override
  String get hemenBaslayalim => 'Să începem acum!';

  @override
  String get gecersizGorselUrl => '⚠️ Adresa URL a imaginii nevalidă';

  @override
  String get ileri => 'Înainte';

  @override
  String get gumus => 'Argint';

  @override
  String get yazarlar => 'Autorii';

  @override
  String get siteyeDon => 'Reveniți la site';

  @override
  String get destekYaniti => 'Răspuns de sprijin';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'Distribuiți citate în fluxul de descoperire';

  @override
  String get str1HikayeBaglantisiIstege => '1. Link pentru poveste (Opțional)';

  @override
  String get usernameStreakGunSeri =>
      '@nume utilizator • 🔥 serialul zilei streak • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Reînnoit automat lunar';

  @override
  String get ornIncele => 'Ex: Recenzie';

  @override
  String get yetiskinIcerik18 => 'Conținut pentru adulți (18+)';

  @override
  String get yorumunuzGonderildi => 'Comentariul tau a fost trimis!';

  @override
  String get baskaBirHikayedenIlham => 'Inspirat de o altă poveste';

  @override
  String get baslikVeIcerikBos => 'Titlul și conținutul nu pot fi goale!';

  @override
  String get lutfenOnceBirDilde =>
      'Vă rugăm să scrieți mai întâi titlul și mesajul într-o singură limbă, apoi traduceți automat.';

  @override
  String get herkeseGonder => 'TRIMITE LA TUTUROR';

  @override
  String get kapakFotografi => 'Fotografie de copertă';

  @override
  String get cikar => 'DOBÂNDĂ';

  @override
  String get henuzYasVerisiBulunmuyor => 'Nu există încă date despre vârstă.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Titlu (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'Vă rugăm să introduceți o citație sau un text teaser.';

  @override
  String get mesajiniz => 'Mesajul tau...';

  @override
  String get hataOlustuE => 'A apărut o eroare: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Se trimit notificări...';

  @override
  String get yalnizcaCodex => 'Numai Codex';

  @override
  String get toplulugunEnCokOkudugu =>
      'Poveștile despre care comunitatea le citește și vorbește cel mai mult';

  @override
  String get ortakliktanCikar => 'Ieșiți din parteneriat';

  @override
  String get bolumKaydedildi => 'Episodul înregistrat';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Accesați instrumentele de administrare, moderare, finanțare și prezentare a sistemului.';

  @override
  String get alintilandi => 'Citat';

  @override
  String get dahaFazlaGor => 'Vezi mai multe';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'Începeți cu Wizard (Introducere + 2 sfârșituri)';

  @override
  String get str1Gun => '1 zi';

  @override
  String get gorselGonder => 'Trimite imaginea';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'NU EXISTĂ APLICAȚII DE ABONARE ÎN AȘTEPTARE.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Povești și narațiuni audio';

  @override
  String get bolumSilindi => 'Secțiunea a fost ștearsă';

  @override
  String get ornHarikaHaber => 'Ex: Veste grozavă! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Detaliază-ți povestea și împărtășește-o lumii';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Descoperă, scrie și împărtășește poveștile tale.';

  @override
  String get hikayeyiGoruntule => 'Vezi povestea';

  @override
  String get bildirimBasligi => 'Titlul notificării';

  @override
  String get ornYeniBolumYayinlandi =>
      'Ex: Noul episod a fost lansat, citește-l acum! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Noi scriitori strălucitori ai comunității';

  @override
  String get silinecek => 'Va fi șters';

  @override
  String get buPaneleErismekIcin =>
      'Trebuie să vă conectați pentru a accesa acest panou.';

  @override
  String get str2AlintiTeaserMetni => '2. Citat și text teaser';

  @override
  String get henuzAktifOkurVerisi => 'Nu există încă date active de citire.';

  @override
  String get tirnakIcineAl => '❝ Introduceți-l între ghilimele';

  @override
  String get ornBolum4 => 'Ex: capitolul 4';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ Anunț multilingv actualizat!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ număr utilizator actualizat, reparat lipsă profil!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Perle ascunse cu scoruri mari care așteaptă să fie descoperite';

  @override
  String get fiyat => 'PREȚ (\\)';

  @override
  String get kirpBitisSil => 'Trim End (Șterge)';

  @override
  String get kapsamliSistemOnarimi => 'Reparație completă a sistemului';

  @override
  String get romanVeyaOykuKurgusu => 'Creați un roman sau o nuvelă';

  @override
  String get str4GorselDegradeTasarimi => '4. Design vizual și gradient';

  @override
  String get henuzBolumEklenmemis => 'Nu a fost adăugat încă niciun capitol.';

  @override
  String get lutfenBirAlintiVeya1 =>
      'Vă rugăm să scrieți un citat sau o informație.';

  @override
  String get teaserPaylas => 'Distribuie teaser';

  @override
  String get monetizationAndResponsibilities =>
      'Câștig de bani, achiziții și responsabilități';

  @override
  String get voiceMappingsSaved => 'Meciuri vocale înregistrate!';

  @override
  String get storyLinkOptional => '1. Link pentru poveste (Opțional)';

  @override
  String get quoteTeaserTextTitle => '2. Citat și text teaser';

  @override
  String get writeCatchySentenceOrQuote =>
      'Scrieți o propoziție sau un citat puternic care va atrage atenția cititorilor.';

  @override
  String get authorNoteOptional => '3. Nota autorului / Descrierea (Opțional)';

  @override
  String get addShortNoteOrContext =>
      'Puteți adăuga o scurtă notă de subsol sau context.';

  @override
  String get imageAndGradientDesign => '4. Design vizual și gradient';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Încărcați o fotografie de fundal personalizată sau personalizați degradeurile de culoare.';

  @override
  String get copyrightBelongsToMe =>
      'Drepturile de autor ale acestei povești îmi aparțin.';

  @override
  String get matureContent18 => 'Conținut pentru adulți (18+)';

  @override
  String get storyContainsMatureContent =>
      'Această poveste conține conținut pentru adulți.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Serii exclusive pe care le poți citi doar pe Codex';

  @override
  String get mostReadAndDiscussedStories =>
      'Poveștile despre care comunitatea le citește și vorbește cel mai mult';

  @override
  String get top10ReadStories => 'Top 10 cele mai citite povești';

  @override
  String get audioStoriesAndNarrations => '🎙️ Povești și narațiuni audio';

  @override
  String get episodesNarratedByMasters =>
      'Episoade pe care le puteți asculta de la maeștri actori vocali';

  @override
  String get magicAdventureSchoolUniverses =>
      'Magie, aventură, școală și universuri captivante';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Noi scriitori strălucitori ai comunității';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Perle ascunse cu scoruri mari care așteaptă să fie descoperite';

  @override
  String get manageAccountSecurityPreferences =>
      'Gestionați securitatea contului și preferințele utilizatorului.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Câștigați bani din lucrările dvs., creșteți-vă statutul de autor și participați la evenimente.';

  @override
  String get platformRulesTermsPrivacy =>
      'Regulile platformei, termenii de utilizare și politicile de confidențialitate.';

  @override
  String get accessAdminToolsAndFinance =>
      'Accesați instrumentele de administrare, moderare, finanțare și prezentare a sistemului.';

  @override
  String get startNewStory => 'Începe o poveste nouă';

  @override
  String get createNovelOrStoryPlot => 'Creați un roman sau o nuvelă';

  @override
  String get shareQuoteInExploreFeed =>
      'Distribuiți citate în fluxul de descoperire';

  @override
  String get supportReply => 'Răspuns de sprijin';

  @override
  String get invalidImageUrlWarning => '⚠️ Adresa URL a imaginii nevalidă';

  @override
  String get incomeHeader => 'VENITURI';

  @override
  String get expenseHeader => 'MERGE';

  @override
  String get salesHeader => 'VÂNZARE';

  @override
  String get bulkSystemMessage => 'Mesaj de sistem în bloc';

  @override
  String get sendsNotificationToAllUsers =>
      'Trimite notificare tuturor utilizatorilor.';

  @override
  String get languageSpecificBulkNotification =>
      'Notificare în bloc specifică limbii';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Trimite notificări de flori emoji în funcție de limba dispozitivului utilizatorilor.';

  @override
  String get updateRankings => 'Actualizați clasamentul';

  @override
  String get repairsRecordOrderData => 'Reparațiile salvează datele secvenței.';

  @override
  String get comprehensiveSystemRepair => 'Reparație completă a sistemului';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Șterge toate datele fantomă și sincronizează contoarele cu datele reale.';

  @override
  String get coverPhotoLabel => 'Fotografie de copertă';

  @override
  String get coverPhotoDesc =>
      'Imagine mare care va apărea în partea de sus a profilului dvs. Recomandat: 1500x500px';

  @override
  String get profilePhotoLabel => 'Fotografie de profil';

  @override
  String get profilePhotoDesc =>
      'Avatar circular care va apărea în poveștile și comentariile tale.';

  @override
  String get silverTier => 'argint';

  @override
  String get goldTier => 'aur';

  @override
  String get payAction => 'PLATĂ';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Această acțiune nu poate fi anulată. Povestea ta, capitolele și personajele sale sunt complet șterse.';

  @override
  String get sendAction => 'TRIMITE';

  @override
  String get quotedLabel => 'Citat';

  @override
  String get likesLabel => 'ca';

  @override
  String get commentLikesLabel => 'Like-uri de comentariu';

  @override
  String get newReplyLabel => 'Răspuns nou';

  @override
  String get chaptersHeader => 'SECȚIUNI';

  @override
  String get appearanceHeader => 'VEZI';

  @override
  String get libraryNav => 'bibliotecă';

  @override
  String get evetOkumaEkraninda => 'Da! Pe ecranul de citire';

  @override
  String get epikDunyalar => 'Lumi epice';

  @override
  String get kaldiginYerdenDevamEt => 'Continuați de unde ați rămas';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Timpul era o iluzie; Eram două suflete pierdute în acea iluzie.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Pentru a edita setările de preț, trebuie să fi publicat mai întâi o lucrare originală plătită de pe portalul autorului.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Poate fi necesar să-l obțineți de la sau pur și simplu MainScreen';

  @override
  String get sifremiUnuttum => 'Mi-ai uitat parola?';

  @override
  String get kalbimeDanisirim => 'îmi consult inima';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World este o secțiune specială care vă permite să detaliați universul unei povești. Are trei file:\\n\\n• Personaje: profiluri, caracteristici și relații ale personajelor din poveste.\\n• Lume și dicționar: termeni, locuri și concepte specifice poveștii.\\n• Cronologie: ordinea cronologică a evenimentelor din poveste.\\n\\nPe pagina cu detaliile poveștii.';

  @override
  String get tartismaCodex => 'Discuție - Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Capitolul';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Eroare insigna de autor: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'METRICA PERFORMANȚEI';

  @override
  String get hikayeDiliniSecin => 'Alegeți limbajul poveștii';

  @override
  String get maceraVeKesif => 'Aventură și explorare';

  @override
  String get baglanmadi => 'Nu este conectat!';

  @override
  String get islemIptalEdildi => 'Tranzacția a fost anulată.';

  @override
  String get googlePlayStoreGuvenli =>
      'Plată securizată în Magazin Google Play';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Utilizator înregistrat';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Ora de sfârșit trebuie să fie înaintea începutului!';

  @override
  String get kuslar => 'păsări';

  @override
  String get ispanya => 'Spania';

  @override
  String get ctrOrani => 'Rata CTR';

  @override
  String get premium => 'Premium\\';

  @override
  String get hizliGecildi => 'A FOST RAPID';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Deblocați cu $coinCost Monede';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Adăugat: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Eroare de gestionare a mesajelor de fundal: $e';
  }

  @override
  String get topluAlimIndirimiTum =>
      'Reducere pentru achiziții în bloc (întreaga carte)';

  @override
  String get aytugCan => 'Aytug Can';

  @override
  String get empatiVeSefkat => 'Empatie și compasiune';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Fonduri insuficiente sau a apărut o eroare.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Faceți această secțiune numai pentru abonații dvs.';

  @override
  String get codexCoinPackage => 'Pachet de monede Codex';

  @override
  String get muzikZatenCaliyor => 'Se aude deja muzica.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Rapoarte de vânzări';

  @override
  String get subscriptionpricecoins => 'abonamentPriceCoins';

  @override
  String get goToProfileSettings =>
      'Accesați Profil > Setări > Limbă pentru a comuta între turcă, engleză și alte limbi acceptate.';

  @override
  String get hakkimizda => 'Despre noi';

  @override
  String get kategori => 'categorie';

  @override
  String get guvendigimInsanlaraSorarim => 'Întreb oameni în care am încredere';

  @override
  String get kalpCarpintisi => 'Palpitații cardiace';

  @override
  String get sistemTemaAyarlari => 'Setări de sistem și temă';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Speed';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Monede';
  }

  @override
  String get butonuylaErisebilirsiniz => 'Îl poți accesa cu butonul.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Dacă nu vedeți e-mailul în căsuța dvs. de e-mail, vă rugăm să verificați folderul **Spam**.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.in Zile în urmă';
  }

  @override
  String get savastaHangiSilahiSecersin => 'Ce armă ai alege în luptă?';

  @override
  String get insanSesiniOnPlana => 'Aduce vocea umană în prim-plan';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'Pentru a crea prima ta poveste';

  @override
  String get aylikAbonelik => 'abonament lunar';

  @override
  String get gonderiniYenidenPaylasti => '] ți-a redistribuit postarea.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Eroare populară în flux: $e';
  }

  @override
  String get istatistiklerPerformans => 'Statistici și performanță';

  @override
  String get butonunuKullanin => 'Folosiți butonul.';

  @override
  String get morRuya => 'Vis violet';

  @override
  String get ruyalarindaNeGorursun => 'Ce vezi în visele tale?';

  @override
  String get liderBenYonetirim => 'Lider — eu conduc';

  @override
  String get studyoYankisi => 'Studio Echo';

  @override
  String get yazarinMelekYatirimcisiOl =>
      'Deveniți investitorul înger al autorului';

  @override
  String get str45CodexCoinsCredited =>
      '45 de monede Codex creditate în contul tău automat în fiecare lună.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Vă puteți accesa notificările din pictograma clopoțel din bara de sus. Veți primi notificări despre evenimente precum urmăritori noi, aprecieri ale episoadelor, comentarii și potriviri.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Începeți să vă scrieți capitolele alegând unul dintre formate. Vă puteți formata textul cu editorul avansat de text îmbogățit.';

  @override
  String get baskalariniKorumayaCalisirim => 'Încerc să-i protejez pe alții';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Încă nu ai scris această parte a poveștii...';

  @override
  String get digerBelirtilmemis => 'Altele / Nespecificat';

  @override
  String get hikayeTamamlandiMi => 'Povestea este completă?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Eroare la preluarea profilului: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Îți poți șterge definitiv contul din Profil > Setări > Gestionare cont. Pentru ștergere este necesară verificarea parolei. Această acțiune este ireversibilă și toate poveștile, comentariile și datele tale vor fi șterse definitiv.';

  @override
  String get abonelikBasarili => 'Abonament reușit!';

  @override
  String get esi => 'sotie';

  @override
  String get sirlar => 'secrete';

  @override
  String get enKaliteliGorunumIcin =>
      'Pentru o vizualizare de cea mai bună calitate, vă recomandăm să alegeți o imagine cu un raport 1:1 (Pătrat) și o dimensiune de cel puțin 1080x1080px.';

  @override
  String get rusca => '🇷🇺 Rusă (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'Scurtă descriere (rezumat / Blurb)';

  @override
  String get kalkisaSonOnSaniye =>
      'Zece secunde până la decolare. Nu m-am uitat înapoi până când lumea a devenit un punct albastru dedesubt. Am fost ultimii oameni în viață.';

  @override
  String get ogle => 'amiază';

  @override
  String get eserUcretlendirmesi => 'Prețuri de lucru';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.zile rămase';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'NU ESTE CONECTAT NICUNDE (Atingeți pentru a selecta)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Îngerii investitori ai poveștii (Boss Wall)';

  @override
  String get yonetimPaneli => 'Panoul de administrare';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'E-mailul de verificare a fost trimis din nou. Vă rugăm să vă verificați căsuța de e-mail.';

  @override
  String get yeniProfilCercevenAktif => 'Noul cadru de profil este activ!';

  @override
  String get karanlikOrmanaDogruKossun =>
      'Lasă-l să alerge spre pădurea întunecată';

  @override
  String get yasSiniri => 'Limită de vârstă';

  @override
  String get kategori1 => 'CATEGORIE *';

  @override
  String get seftali => '🍑 Piersică';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'de succes';

  @override
  String get ispanyolcaEs => 'spaniolă (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Toate reclamele sunt eliminate, experiență de lectură neîntreruptă.';

  @override
  String get ortalamaOkunmaHikaye => 'CITURI/POVESTIRI MEDIE';

  @override
  String get derinSulardaGecenBir =>
      'O luptă pentru supraviețuire în apele adânci.';

  @override
  String get cevrimici => ') • Online';

  @override
  String get gecmistenSil => 'Ștergeți din Istoric';

  @override
  String get sosyalMedyaBaglantilar => 'Social Media și Linkuri';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle este live! Începe să citești acum.';
  }

  @override
  String get userProfileSynced => '👤 Profil de utilizator sincronizat';

  @override
  String get kapakResmi => 'IMAGINEA COPERȚEI';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Profil - Codex';
  }

  @override
  String get yazili => 'scris';

  @override
  String get tartismaKonusu => 'Tema de discuție';

  @override
  String get googlePlayUzerinden => 'prin Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Ascultă de la $widget.storyTitle - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Reducere în vrac';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'paragrafe.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Titlul poveștii';

  @override
  String get hizSpeed => 'Viteza';

  @override
  String get yeniMesajYaz => 'Scrie un mesaj nou';

  @override
  String get yildizTozuGunlukleri => 'Cronici Stardust';

  @override
  String get affederimHerkesHataYapar =>
      'Îmi pare rău, toată lumea face greșeli';

  @override
  String get topluBildirimGonder => 'TRIMITEȚI NOTIFICARE ÎN MASĂ';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profil_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Insula misterioasă: primul pas';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Permisiune de notificare acordată!';

  @override
  String get magarayaSaklan => 'ascunde în peșteră';

  @override
  String get arabic1 => 'arabă';

  @override
  String get kitapOkurArastirmaYaparim => 'Citesc cărți și fac cercetări.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Monede / Capitol';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(vizualizări) Vizualizări';
  }

  @override
  String get earnedcoins => 'monede câștigate';

  @override
  String get birHikayeninDetaySayfasinda =>
      'Pe pagina de detalii a unei povești';

  @override
  String get arkadaslarimlaVakitGeciririm => 'Petrec timp cu prietenii mei';

  @override
  String get geriBildirimlerIletisim => 'Feedback și contact';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Taxă lunară de abonament (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Eroare de ștergere a notificărilor în bloc (unele pot fi deja șterse): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Puteți crea o poveste nouă făcând clic pe butonul. Adăugați titlul, imaginea de copertă, categoria, etichetele și informațiile despre personaje în povestea dvs. Apoi';

  @override
  String get satinAlmalarGeriYukleniyor => 'Se restabilește achizițiile...';

  @override
  String get bolumlerHalinde => 'în secțiuni';

  @override
  String get okumaEkranininAltKismindaki =>
      'Puteți comenta episodul făcând clic pe pictograma de comentariu din partea de jos a ecranului de citire. Puteți, de asemenea, să selectați un paragraf din text și să lăsați un comentariu direct în secțiunea respectivă.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Eroare la sincronizarea profilului de utilizator: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Eroare de statistici de sincronizare silențioasă: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Clasament săptămânal';

  @override
  String get toplamBegeni => 'Total de aprecieri';

  @override
  String get okuyucuSeviyeGruplariRpg => 'GRUPURI LA NIVEL CITITOR (RPG)';

  @override
  String get ingilizceEn => 'engleză (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'Cu o invenție care a schimbat lumea';

  @override
  String get mutluDonus => 'Întoarcere fericită';

  @override
  String get terkSayisi => 'Numărul de abandonuri';

  @override
  String get karanlikSular => 'Ape Întunecate';

  @override
  String get studyoMikseri => 'Studio Mixer';

  @override
  String get golgeSehir => 'Orașul din umbră';

  @override
  String get hikayeBasariylaYayinlandi => 'Povestea publicată cu succes!';

  @override
  String get zirveOdakClimax => 'SUMMIT FOCUS (CLIMAX)';

  @override
  String get okumayaHazirMisin => 'Ești gata să citești?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Adăugați co-autori cu care vă puteți scrie sau edita povestea.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Modificările numelor de utilizator sunt restricționate. După $days puteți alege un nume nou.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'Am devenit ]! Ce personaj esti? #Codex';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Când am stat la ultima margine a universului, nu mai era nimic la care să mă uit înapoi.';

  @override
  String get kitaplar => 'CĂRȚI';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Profil de utilizator stocat în cache: $cachedUser.nume utilizator';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin este o monedă virtuală în aplicație. Puteți câștiga în următoarele moduri:\\n\\n• Conectare zilnică\\n• Citind povești\\n• Comentând\\n• Câștigând insigne de realizare\\n• Ocupând locul înalt în clasament\\n\\nDe asemenea, Coin Store\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Puteți trimite un bacșiș de monedă autorului făcând clic pe pictogramă. Este o modalitate grozavă de a sprijini autorul.';

  @override
  String get tumVerileriToplarim => 'Colectez toate datele';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Potrivire este o caracteristică socială care vă permite să vă potriviți cu alți cititori cu gusturi de lectură similare. Poți aprecia sau trece alți utilizatori cu interfața de glisare asemănătoare Tinder. Dacă există un like reciproc, veți fi potrivit și puteți începe o conversație directă. Puteți specifica criteriile de gen și limbă preferate cu setările de filtru.';

  @override
  String get populer => 'POPULARĂ';

  @override
  String get dunya => 'lume';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Nu ați adăugat încă o decizie a cititorului.\\nPuteți adăuga maximum 2 moduri diferite.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Nu s-a putut crea AudioPlayer: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Abonamentul este gestionat prin Google Play. Se va reînnoi automat dacă nu este anulat cu cel puțin 24 de ore înainte de data expirării.';

  @override
  String get buyu => 'magie';

  @override
  String get yuksekOnemliBildirimler => 'Notificări importante';

  @override
  String get isimsiz => 'Fără titlu';

  @override
  String get belcika => 'Belgia';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Prețul a fost actualizat cu succes! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink an email gesendet. Bitte überprüfen Sie Ihren Postingang (und Spam-Ordner) und click Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Alegeți culoarea degradată';

  @override
  String get yazardanOzel => '📖 Special de la autor';

  @override
  String get ozelLinkUrlHttps =>
      'Adresa URL a linkului personalizat (https://...)';

  @override
  String get etiketler => 'Etichete';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Sistem reparat: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Voi lua măsuri imediat';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Eroare de căutare a poveștii: $e';
  }

  @override
  String get bildirim => 'notificare';

  @override
  String get hayattaEnOnemliDegerin =>
      'Care este cea mai importantă valoare a ta în viață?';

  @override
  String get buBolumSadeceYazarin =>
      'Această secțiune este exclusivă numai pentru abonații autorului. Trebuie să vă abonați la autor pentru a-l citi.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] a răspuns la comentariu: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'pictogramă din ecranul de citire pentru a trimite un bacșiș de monedă autorului. Este\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'E-mailul nu a fost încă verificat. Dați clic pe linkul din căsuța dvs. de e-mail.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Enumerați și gestionați utilizatorii pe care i-ați blocat.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Nu mi-am putut lua ochii de la el. Eram doar noi doi în ploaie și parcă timpul s-ar fi oprit.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio este un instrument profesional care vă permite să vă înregistrați povestea cu audio. Puteți înregistra sunet, îl puteți întrerupe, adăuga marcatori, regla viteza și edita înregistrarea. Sunetele înregistrate pot fi adăugate părți ale poveștii dvs. ca narațiune vocală.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Trimiterea e-mailului de resetare a eșuat:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Eroare: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'Gata!';

  @override
  String get instagramKullaniciAdi => 'Nume de utilizator Instagram';

  @override
  String get reenviarEmailDeVerificaco =>
      'Reenviar e-mail, de asemenea, verificação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Mesaj primit în fundal: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Eroare la crearea chatului: nu au fost găsite date despre utilizator';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- birthDate=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Pluginul Just Audio nu a fost găsit: $e';
  }

  @override
  String get profildekiKanalAdi => 'Numele canalului în profil';

  @override
  String get yonet => 'Gestionează';

  @override
  String get yazarAdiVeyaKullanici =>
      'Introduceți numele autorului sau numele de utilizator';

  @override
  String get hikayeAyarlariMetaVerileri => 'Setări de poveste și metadate';

  @override
  String get toplulukGundemi => 'Agenda comunitară';

  @override
  String get userProfileSynced1 => '✅ Profil de utilizator sincronizat';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Eroare de căutare a argumentului: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Dacă povestea ta este completă, activează această opțiune.';

  @override
  String countKullanici(int count, String pct) {
    return '$count utilizatori (%$count)';
  }

  @override
  String get caylak => 'începător';

  @override
  String get baslangicSecildiIlerletip => 'Start selectat. avans';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Odată ce confirmați, suma specificată va fi dedusă din portofel. Sprijinul tău ajunge direct la autor!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Serviciu muzical indisponibil - omis.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Fișierul de intrare nu a fost găsit: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Ai deja un canal. Puteți crea doar un canal.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ CEL MAI ACTIVI UTILIZATORI ȘI TIMP DE CITIRE';

  @override
  String get toplamBolum => 'SECȚIUNEA TOTALĂ';

  @override
  String get emailAdresineBirDogrulama =>
      'Am trimis un link de verificare la e-mail. Vă rugăm să vă verificați căsuța de e-mail (și spam-ul) și să faceți clic pe link.';

  @override
  String get isiHaritasi => 'Hartă termică';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'În poveștile interactive, cititorii determină cursul poveștii cu alegerile pe care le fac.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Autorii pot converti o parte din veniturile din monede din secțiunile lor blocate în bani reali. Puteți vedea câștigurile dvs. brute, deducerile fiscale și câștigurile nete pe ecranul portofelului. Puteți crea o cerere de retragere când atingeți suma minimă.';

  @override
  String get favoriRepligimOldu => 'A devenit linia mea preferată';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Textul anunțului ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Monede';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Citește mii de povești originale, scrie-ți propria lume și interacționează cu o comunitate mare de cititori.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.in minute în urmă';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Eroare profil utilizator: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Care este prima ta reacție când întâlnești un pericol?';

  @override
  String get maincharacters => 'personaje principale';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ DISTRIBUȚIA ORĂȘI ȘI ȚARA';

  @override
  String get deniseFrancais => 'Denise (Franța)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Accesați toate instrumentele administrative, inclusiv statistici, vânzări, solicitări de retragere, confirmări ale autorului, vitrină și setări de sistem.';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'Cuvinte — diplomația este cea mai bună armă';

  @override
  String get barisGetirenBirLider => 'Ca un lider care aduce pace';

  @override
  String get abonelikBasvurulari => 'Aplicații de abonament';

  @override
  String get icerikBos => 'Conținutul este gol...';

  @override
  String get silver => 'ARGINT';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'user_profile_$userId';
  }

  @override
  String get finansalGelirPipeline => 'CONDUCTA DE VENIT FINANCIAR';

  @override
  String get emojiEkleHizliDokun => 'Adăugați Emoji (Atingeți rapid):';

  @override
  String get ortalamaBegeniHikaye => 'MEDIE DE LIKE-uri / POVEȘTI';

  @override
  String get murdum => '🌙 Prune';

  @override
  String get epostamiDogruladim => 'Mi-am verificat e-mailul';

  @override
  String get buEserUcretsizdirGelir =>
      'Această lucrare este gratuită. Pentru a vedea statisticile veniturilor, trebuie să faceți produsul premium/plătit din panoul de setări.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Deblocați toate capitolele pentru monede $price? (20% reducere!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Nu s-a putut prelua contorul de utilizator în CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'ÎN REVIZUIRE';

  @override
  String get premiumUyeliginizAktif => 'Abonamentul dvs. premium este activ!';

  @override
  String get enPopuler => 'Cele mai populare';

  @override
  String get ispremium => 'isPremium';

  @override
  String get bizeUlasin => 'Contactați-ne';

  @override
  String get sesiTakipEt => 'urmați vocea';

  @override
  String get startingCharacterSession => '🤖 Începe sesiunea de caractere...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Eroare la încărcarea profilului: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Puteți discuta unul la unu cu alți utilizatori prin intermediul mesageriei în aplicație. De asemenea, puteți participa la chat-urile de grup alăturându-vă canalelor comunității. Canalele sunt organizate în jurul unor subiecte specifice.';

  @override
  String get yeniKesifler => '✨ Noi descoperiri';

  @override
  String get okumaAlaniGenisligi => 'Lățimea zonei de citire';

  @override
  String kesfetHatasiE(Object e) {
    return 'Eroare de descoperire: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Clasamentul clasifică autorii în funcție de diverse valori:\\n\\n• Numărul de cuvinte\\n• Numărul de lucrări\\n• Numărul de lecturi\\n• Numărul de capitole\\n• Scorul recenziei\\n• Numărul de comentarii\\n• Numărul de urmăritori\\n\\nPuteți filtra prin selectarea diferitelor valori. Primii 3 utilizatori sunt special prezentați pe podium.';

  @override
  String get bolumBasinaUcret => 'Preț pe episod';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.in Zile zile în urmă';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Deveniți un susținător cu Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Comentarii de stil Codex';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Avertisment: Scrierea poveștilor care se ramifică necesită o concentrare și o planificare serioasă. Este o specie foarte dificilă. Recomandat doar scriitorilor cu experiență.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Puteți activa modul Citire cu voce tare făcând clic pe pictograma difuzor din bara de instrumente de pe ecranul de citire. Aplicația vă citește secțiunea cu voce tare. Puteți regla viteza de citire și volumul. Progresul dvs. este salvat automat.';

  @override
  String get kategoriOlustur => 'Creați o categorie';

  @override
  String get premiumexpirydate => 'premiumExpiryDate';

  @override
  String get premiumSubscriptionProductNot =>
      'Produsul cu abonament premium nu a fost găsit';

  @override
  String get buOzellikSuAn =>
      'Această funcție este în prezent dezactivată de administrator.';

  @override
  String get premiumBenefits => 'Beneficii Premium';

  @override
  String get katiliSimdiAnladim => 'Îl înțeleg pe ucigaș acum';

  @override
  String get gemiSeniFarkEtti =>
      'Nava te-a observat! Te-ai reunit cu familia și acasă în siguranță.';

  @override
  String get onceki => 'Anterior';

  @override
  String get satirAraligi => 'Spațiere între linii';

  @override
  String get str0Bolum => '] ?? 0 Sectiunea';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Vă puteți actualiza numele de utilizator, biografia, profilul și fotografia de copertă făcând clic pe butonul.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Eroare de inițializare: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Achizițiile nu au putut fi restabilite: $e';
  }

  @override
  String get guncellendi => 'Actualizat';

  @override
  String get ozetBlurb => 'REZUMAT / BLURB';

  @override
  String get henuzAktifVeyaKayitli =>
      'Nu există încă anunțuri active sau înregistrate';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI vă permite să discutați cu AI cu personaje din poveste. Modelul AI funcționează direct pe dispozitivul tău (Codex AI 2B), nu necesită internet și datele tale nu părăsesc dispozitivul tău. Puteți accesa chatul cu personaje din pagina cu detaliile poveștii.';

  @override
  String get gencKizEdebiyati => 'Literatura pentru fete tinere';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Secțiunea audio: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'Vezi toate >';

  @override
  String get bilgiler => 'INFORMAȚII';

  @override
  String get aksam => 'seara';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Introdu adresa ta de e-mail pentru a primi un link de resetare a parolei.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Capitole ($count.lungime)';
  }

  @override
  String get bilinmiyor => 'NECUNOSCUT';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Examinați-vă cititorii, interacțiunile și diagrama de creștere a poveștii.';

  @override
  String get kaydirarakHikayeKesfet => 'Descoperiți povești glisând';

  @override
  String get dil => 'LIMBA *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Eroare de configurare audio: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Teme de lectură estetică';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] a comentat la postarea sa: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'Lumea digitală a literaturii și a imaginației';

  @override
  String get vitrinIcerik => 'VITRINA & CONTINUT';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Episodul audio: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'MENIU DE MANAGEMENT';

  @override
  String get ozelKoleksiyonlar => 'Colecții speciale';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Introduceți o etichetă și Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Eroare de resetare a insignei: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Capitol nou!';
  }

  @override
  String get characterThoughts => 'GÂNDURI DE CARACTER';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. CAPITOLUL';
  }

  @override
  String hataOlustu(String error) {
    return 'A apărut o eroare: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Discuție - Codex';
  }

  @override
  String get fiyatUsd => 'Preț (\$ USD)';

  @override
  String get gunBatimi => 'apus de soare';

  @override
  String get netKazanc => 'Câștigul net';

  @override
  String get onceAnalizEderim => 'analizez mai intai';

  @override
  String get kapiCalma => 'Bate la usa';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Când toate ușile au fost închise, stelele au început să strălucească prin ferestre.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Vârsta 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Urmăriți-vă soldul și gestionați-vă cererile de plată.';

  @override
  String get kapagiDegistir => 'Înlocuiți capacul';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Eroare de conectare Apple: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Eroare la salvarea profilului complet: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Ecran de autentificare care revine';

  @override
  String get abonelereOzelAvantajlar => 'Avantaje speciale pentru abonați:';

  @override
  String get cinsiyetDagilimi => 'DISTRIBUȚIA DE GEN';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Insigna specială de șef care strălucește în comentarii și profil';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Eroare de eliminare a jucătorului: $e';
  }

  @override
  String get youCanCreateReading =>
      'Puteți crea liste de lectură din profilul dvs. sau din secțiunea Explorare. Creați colecții tematice pentru a le partaja altor utilizatori (de ex.,';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Eroare la încărcarea editorului: $e';
  }

  @override
  String get yazarStudyosu => 'Writer Studio';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Aflați despre cum sunt prelucrate datele dvs.';

  @override
  String get yoneticiPaneliCodex => 'Panoul de administrare - Codex';

  @override
  String get aliciBulunamadi => 'Cumpărătorul nu a fost găsit';

  @override
  String get buHikayeyiVeDiger =>
      'Pentru a citi această poveste și alte capitole, vă rugăm să vă conectați la contul Codex.';

  @override
  String get hikayeSayfasindaki => '👑 Pe pagina de poveste';

  @override
  String get epostaniziDogrulayin => 'Verificați-vă adresa de e-mail';

  @override
  String get yanitAlinamadi => 'Nu s-a primit niciun răspuns.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Eroare de partajare: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Gestionați setările abonamentului';

  @override
  String bolumI1(Object i) {
    return 'Secțiunea $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Motorul de chat nu a pornit. Vă rugăm să încercați din nou închizând și deschizând aplicația.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium oferă următoarele beneficii cu un abonament lunar:\\n\\n• Experiență fără anunțuri\\n• 45 de monede Codex în fiecare lună\\n• Insigna premium specială pe profilul și comentariile dvs.\\n\\nAbonamentul este gestionat prin Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'Verificare reînviată e-mail. Verifique sua caixa de intrare.';

  @override
  String get francais => 'francez';

  @override
  String get yetersizCodexCoinBakiyesi => 'Sold insuficient de monede Codex.';

  @override
  String get bolumdekiDigerOkurlar => 'Alți cititori din secțiune';

  @override
  String get kategorisiz => 'Necategorizat';

  @override
  String get yasGruplari => 'GRUPE DE VÂRSTE';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Taxă lunară de abonament (Codex Coin):';

  @override
  String get isaret => 'semn';

  @override
  String get parazitFiltresi => 'Filtru de zgomot';

  @override
  String paragrafIndex1(int index) {
    return 'Paragraful #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die e-mail nicht in Ihrem Postingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 Flux echilibrat';

  @override
  String get okumaEkranindaBirMetin =>
      'Pe ecranul de citire, selectați o bucată de text apăsând-o lung, apoi';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Puteți salva povestea pe dispozitiv făcând clic pe butonul de descărcare de pe pagina cu detaliile poveștii. Poveștile descărcate pot fi citite fără conexiune la internet. Puteți accesa toate poveștile pe care le-ați descărcat din fila Bibliotecă > Descărcări.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Eroare de urmărire a fluxului: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Analizez situația și încerc să înțeleg de ce';

  @override
  String get ilkYorumuSenYaz => 'Fii primul care comentează! ✨';

  @override
  String get erisimi => 'acces';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Eroare de verificare a stării de autentificare: $e';
  }

  @override
  String get eBasin => 'Apăsați .';

  @override
  String get kaydetVeUygula => 'SALVAȚI ȘI APLICĂ';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Comentariu';
  }

  @override
  String get biyografiHakkimda => 'Biografie / Despre mine';

  @override
  String get kararlilikVeGuc => 'Determinare și forță';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Susține povestea într-un stadiu incipient și obține privilegii speciale!';

  @override
  String get characteranalysis => 'Analiza caracterului';

  @override
  String get edebiEstetikYaziTipleri => 'Fonturi literare și estetice';

  @override
  String paragraphsidxviews(Object idx) {
    return 'paragrafe.$idx.vizualizări';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) Minute / Utilizator';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 Spaniolă (Española)';

  @override
  String get pasif => 'PASIVĂ';

  @override
  String get studyodanCik => 'Să părăsești Studioul?';

  @override
  String get hedefKitleyiSecin => 'Alegeți publicul țintă';

  @override
  String get yuzlesirimDogrudanKonusurum => 'Mă confrunt, vorbesc direct';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.lungime rezultat)';
  }

  @override
  String get takipEdiliyor => 'FIE URMATĂ';

  @override
  String get premiumAvantajlari => 'Beneficii Premium';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Puteți începe imediat să scrieți atingând locurile pe care le-am marcat!';

  @override
  String get isminiSuAnGeri => 'Îți poți recupera numele chiar acum.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(apreciere) Like-uri';
  }

  @override
  String get henuzYeniBirAktivite => 'Nu există încă activități noi.';

  @override
  String get str3544Yas => '35 - 44 de ani';

  @override
  String get francais1 => '🇫🇷Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Publicarea periodică a capitolelor și răspunsul la comentariile cititorilor crește rata de descoperire a poveștii tale cu 60%.';

  @override
  String get gecersizDugum => 'Nod nevalid!';

  @override
  String get okuyucuSayfasi => 'Pagina cititorului';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Eroare cache clearAll: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Redenumiți categoria';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'Retrimiteți e-mailul de verificare';

  @override
  String get authorispremium => 'autorIsPremium';

  @override
  String get llBeDirectedTo => 'Va fi direcționat către Magazinul de monede.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Panoul de administrare este disponibil numai pentru administratorii de sistem. Nu aveți permisiunea de a accesa această pagină.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Eroare la preluarea postărilor utilizatorului: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ acum 365 de ani';
  }

  @override
  String get paragraphindex => 'paragrafIndex';

  @override
  String get yeniPaketEkle => 'Adăugați un pachet nou';

  @override
  String get coin => 'monedă';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Urmăriți și ascultați cele mai uimitoare citate și trailere audio ale poveștilor în format role.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName a publicat o nouă poveste: $authorName';
  }

  @override
  String get buycoins => 'cumpără monede';

  @override
  String get henriFrancais => 'Henri (Franța)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Stația de management și control al sistemului';

  @override
  String get hikayeBulunamadi => 'Nu a fost găsită nicio poveste.';

  @override
  String get italyancaIt => 'italiană (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Sfat pentru venituri: rata dvs. de conversie este $conversionRate.toStringAsFixed(1)%! Luați în considerare ajustarea prețurilor la capitole de la 5 la 8 monede pentru a crește venitul net cu aproape 60%.';
  }

  @override
  String get karakterAdiYazipEnter => 'Tastați numele caracterului și Enter';

  @override
  String get arapca => '🇸🇦 Arabă (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Doriți să deblocați toate capitolele cu monede $price? (20% reducere!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Studio de scriere - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Nu s-a putut crea parola: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Moneda / Capitolul';
  }

  @override
  String get bildirimlerCodex => 'Notificări - Codex';

  @override
  String get okumaModuTercihi => 'PREFERINȚĂ MOD DE CITIRE';

  @override
  String get ilkBolumeTiklaVe =>
      'Faceți clic pe primul capitol și începeți să vă spuneți povestea.';

  @override
  String get istatistik => 'STATISTICA';

  @override
  String get suresiDoldu => 'EXPIRAT';

  @override
  String get epostaGonder => 'Trimite e-mail';

  @override
  String get newProfileFrameUnlocked => 'Noul cadru de profil deblocat!';

  @override
  String get coinMagazasiCodex => 'Magazin de monede - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.lungime adăugată la colecție';
  }

  @override
  String get sistemDuyurusu => 'Anunț de sistem';

  @override
  String get hikayeOzeti => 'REZUMAT POVESTE';

  @override
  String get spirituel => 'spirituală';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 de monede Codex sunt adăugate automat în contul dvs. în fiecare lună.';

  @override
  String get henuzCody => 'Cody încă';

  @override
  String get sagUstMenudekiCekmece =>
      'Din meniul sertarului din meniul din dreapta sus';

  @override
  String get oGeceSokakLambalari =>
      'Luminile stradale nu s-au stins niciodată în noaptea aceea. Dar întunericul era mai ascuțit ca niciodată. nu stiam ce ma asteapta...';

  @override
  String get ingilizceEnglish => '🇬🇧 engleză';

  @override
  String get goToProfileSettings1 =>
      'Accesați Profil > Setări > Gestionare cont pentru a vă șterge definitiv contul. Este necesară verificarea parolei. Această acțiune nu poate fi anulată și va elimina definitiv toate poveștile, comentariile și datele dvs.';

  @override
  String get birDildeYazinTek =>
      'Scrieți într-o singură limbă și va fi tradus automat în toate limbile cu un singur clic.';

  @override
  String get yourPremiumMembershipIs => 'Abonamentul dvs. premium este activ!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIC] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Eroare de selecție a imaginii de profil: $e';
  }

  @override
  String get editorunSeckileri => 'Alegerile editorului';

  @override
  String get begeniOrani => 'Like Rate';

  @override
  String get someChaptersInOriginal =>
      'Unele capitole din poveștile din seria originală pot fi blocate. Le puteți debloca cheltuind monede. Când atingeți un capitol blocat, este afișată suma necesară de monedă. Dacă nu';

  @override
  String get kaderiniSec => 'ALEGE-ȚI DESTINUL';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Eroare de salvare a notificării: $e';
  }

  @override
  String get yazarBulunamadi => 'Autorul nu a fost găsit.';

  @override
  String get diplomatikBirSekildeCozum => 'Voi găsi o soluție diplomatic';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Eroare de sincronizare a profilului utilizatorului: $e';
  }

  @override
  String get hizliEmojiEkle => 'Adăugați Emoji rapid:';

  @override
  String get latestversion => 'ultima versiune';

  @override
  String get buKanalUygulamaIci =>
      'Acest canal este pentru alerte în aplicație.';

  @override
  String get kilicDogrudanVeGuclu => 'Sabie - directă și puternică';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Eroare la încărcarea profilului de utilizator: $e';
  }

  @override
  String get suresiz => 'La infinit';

  @override
  String get duyurular => 'ANUNTURI';

  @override
  String get bilinmeyenYazar => 'Autor necunoscut';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Puteți crea liste de lectură din pagina de profil sau din secțiunea Explorare. Puteți pregăti liste tematice și le puteți partaja altor utilizatori (de ex.';

  @override
  String get gizliSehir => 'Orașul Secret';

  @override
  String get toUpdateYourUsername =>
      'pentru a vă actualiza numele de utilizator, biografia, fotografia de profil și imaginea de copertă.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Monedă';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Sunetele ciudate care vin din copaci te sperie. Ce vei face?';

  @override
  String get kesfetCodex => 'Descoperiți - Codex';

  @override
  String get cevriliyor => 'Se traduce...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Monede';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Preț ($currencySym)';
  }

  @override
  String get grossCoins => 'monede brute';

  @override
  String get linkDeRedefinicoEnviado =>
      'Link de redefinire trimis pentru e-mail. Verificați spam-ul.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'O viață liniștită alături de cei dragi';

  @override
  String get immersifKaydirma => 'Schimbă imersivă';

  @override
  String get platformPayi30 => 'Cota platformă (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.prima apariție: $l10n';
  }

  @override
  String get issizSahil => 'Mal pustiu';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profil_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Hârtie';

  @override
  String get ozetHizliAksiyon => 'Rezumat și acțiune rapidă';

  @override
  String get profilEkraninizda => 'Pe ecranul de profil';

  @override
  String get enCokBegeniAlan => 'CEI CEL MAI PLĂCUT AUTORI';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Mesaj în vrac';

  @override
  String get ask => '#dragoste';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Gestionează - Codex';
  }

  @override
  String get silindi => ']!) (Șters)';

  @override
  String get etkilesim => 'INTERACȚIUNEA';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Discover - Codex';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Nu aveți o poveste publicată. Cody, de asemenea, independent';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Puteți invita orice autor doriți folosind butonul.';

  @override
  String get platformOzeti => 'REZUMAT PLATFORMĂ';

  @override
  String get sessizOkumaOdasiSilent => 'Sală de lectură tăcută (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Bună, sunt $characterName. Aceasta este vocea mea.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Puteți schimba limba aplicației între turcă, engleză sau alte limbi acceptate în secțiunea Profil > Setări > Limbă.';

  @override
  String get kesifAkisi => 'Flux de descoperire';

  @override
  String get str14GunlukOkumaGrafigi => 'Tabel de citire pentru 14 zile';

  @override
  String get marsGunlukleri => 'Cronicile lui Marte';

  @override
  String get ruscaRu => 'rusă (RU)';

  @override
  String get str2534Yas => '25 - 34 de ani';

  @override
  String get sikSorulanSorular => 'Întrebări frecvente';

  @override
  String get sicakKumlarVeUcsuz =>
      'Nisipuri calde și mare nesfârșită... La orizont se vede o siluetă.';

  @override
  String get toplamOkunma => 'Citiri totale';

  @override
  String genderprofiledata(Object profileData) {
    return '- gen=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Pentru a vă abona la autor, vă rugăm să vă abonați prin aplicația mobilă Codex.';

  @override
  String get tiktokKullaniciAdi => 'Nume de utilizator TikTok';

  @override
  String get kapali => 'Închis';

  @override
  String get kapakResmiIcin169 =>
      'Pentru imaginea de copertă, se recomandă să alegeți o imagine de înaltă rezoluție cu un raport de 16:9 (Ecran lat) (Ex: 1920x1080px).';

  @override
  String get emelKadin => 'Emel (femeie)';

  @override
  String get esyazar => 'Coautor';

  @override
  String get profilepic => 'profilePic';

  @override
  String failedToUpdateUser(Object e) {
    return 'Nu s-a putut actualiza contorul de utilizatori în CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'Pe ecranul profilului, atingeți';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Recomandare de streaming: %$completionRate dintre cititori au citit cartea până la sfârșit. Puteți întări ratele de cliffhanger (element de curiozitate) în primele capitole.';
  }

  @override
  String get yeniEklenenler => 'Nou adăugat';

  @override
  String get insiraSeuEmailPara =>
      'Introduceți e-mailul pentru a primi link-ul de redefinire.';

  @override
  String get authorsCanConvertA =>
      'Autorii pot converti o parte din veniturile din monede din capitolele lor blocate în bani reali. În ecranul Portofel, puteți vedea câștigurile dvs. brute, deducerile fiscale și câștigurile nete. Odată ce atingeți pragul minim, puteți trimite o cerere de retragere.';

  @override
  String get enCokYorumAlan => 'AUTORI CU CELE MAI MULTE COMENTARII';

  @override
  String get abonelik => 'ABONAREA';

  @override
  String get tekrarGonderSecondss => 'Retrimiteți (secunde)';

  @override
  String get appleAppStoreGuvenli =>
      'Apple App Store Plată securizată (StoreKit)';

  @override
  String get cince => '🇨🇳 Chineză (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Felicitări! Ai devenit Investitorul Angel oficial al $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'Conectați-vă pentru a citi';

  @override
  String get yayindanAl => 'Recuperează';

  @override
  String get oglu => 'fiul';

  @override
  String get stratejikOyunlarOynarim => 'Fac jocuri strategice';

  @override
  String tokenHatasiE(Object e) {
    return 'Eroare de indicativ: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Alegeți o voce diferită pentru fiecare personaj. În timpul citirii TTS, dialogurile vor fi citite automat cu vocea asociată.';

  @override
  String get kizi => 'fiica';

  @override
  String get hazirDegradeTemalari => 'Teme gradient gata';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.lungime paragraf';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Eroare de funcționare a bibliotecii: $e';
  }

  @override
  String get ayarlarCodex => 'Setări - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Crește-ți venitul net cu 60% prin creștere';

  @override
  String get telifSecin => 'Selectați drepturi de autor';

  @override
  String get anaKategori => 'Categoria principală';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.maratonCuvinte';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Exemplu: acces anticipat de 1 săptămână la episoade noi, dreptul de a numi personajul...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Eroare la retragerea cursului de schimb: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Eroare platformă (muzică): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: inițializarea a expirat după 15s';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Utilizați opțiunea. Utilizatorii pe care i-ați blocat pot fi gestionați în Setări > Utilizatori blocați.';

  @override
  String get okunmaOrani => 'Rata de citire';

  @override
  String get brutKazanc => 'Câștiguri brute';

  @override
  String get amerikaBirlesikDevletleri => 'Statele Unite ale Americii';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Vă puteți schimba numele de utilizator la fiecare 2 săptămâni. Îți poți recupera vechiul nume în decurs de 2 săptămâni.';

  @override
  String get cormorantGaramond => 'Cormoranul Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Eroare de serviciu de notificare: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'E-mail verificat cu succes!';

  @override
  String get kufur2 => 'înjurături2';

  @override
  String get telifHakki => 'COPYRIGHT';

  @override
  String get konumSehir => 'Locație / Oraș';

  @override
  String get gorselYuklenemedi => 'Imaginea nu s-a încărcat';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Niciun episod lansat sau înregistrat încă';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: verificarea cerințelor nu a reușit sau a expirat: $e';
  }

  @override
  String get tartismalarCodex => 'Discuții - Codex';

  @override
  String get yazarlikAraclari => 'INSTRUMENTE DE SCRIERE';

  @override
  String get kapi => 'usa';

  @override
  String get birArkadasinSeniHayal => 'Un prieten te-a dezamăgit. Orice faci?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Scrieți 2 terminații diferite în funcție de alegerea cititorului.';

  @override
  String get coinSales => 'Monede și vânzări';

  @override
  String get ucretsizEser => 'Muncă gratuită';

  @override
  String hataOlustuE1(Object e) {
    return 'A apărut o eroare: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Ne vedem din nou mai târziu! 👋';

  @override
  String get iletisim => 'Contact';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Eroare de încărcare a fotografiilor: $e';
  }

  @override
  String get telifHakkiLisansi => 'Licență pentru drepturi de autor';

  @override
  String get muzikBittiVeDurdu => 'Muzica s-a terminat și s-a oprit.';

  @override
  String get altMenudeki => 'În submeniu';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'erou_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Link zum Zurücksetzen un e-mail gesendet. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Utilizator necunoscut';

  @override
  String get seninleEtkilesimeGecti => 'a interacționat cu tine';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'DATA: $formatDate(date[';
  }

  @override
  String get str1317Yas => '13 - 17 ani';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Puteți adăuga povestea în biblioteca dvs. făcând clic pe butonul. Biblioteca dvs. este formată din două părți: Lista de lectură (povestiri pe care le-ați salvat) și Descărcări (povestiri pe care le-ați descărcat pentru a le citi offline).';

  @override
  String get paraCekmeTalepleri => 'Cereri de retragere';

  @override
  String get silver1 => 'Argint';

  @override
  String get basliksiz => 'FĂRĂ TITLUL';

  @override
  String get enCokBegenilenler => 'CEL MAI PLACUT';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Eroare de stocare: $response.error';
  }

  @override
  String get tanitimlar => '🎬 Promoții';

  @override
  String get ortakYazarAraEkle => 'Căutați și adăugați co-autori';

  @override
  String get yazarlikStudyosu => 'Studio de scriere';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Voi încerca să rezolv situația pe cale diplomatică.';

  @override
  String get ozelLinkBasligi => 'Titlu link personalizat';

  @override
  String get okuyucuReaksiyonlariDuygu => 'REACȚII CITITORILOR (EMOȚIE)';

  @override
  String profileInitErrorE(Object e) {
    return 'Eroare de inițiere a profilului: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Procesul de sponsorizare nu a putut fi finalizat. Pot fi fonduri insuficiente.';

  @override
  String get hikayeyiYayinla => 'Publicați Povestea';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Eroare de oprire: $e';
  }

  @override
  String get yazarTavsiyesi => 'Recomandarea autorului';

  @override
  String get henuzBirOrtakYazar => 'Încă nu au fost adăugați co-autori.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Abonamentul este gestionat prin App Store. Se va reînnoi automat dacă nu este anulat cu cel puțin 24 de ore înainte de data expirării.';

  @override
  String get maraton => 'maraton';

  @override
  String get characterdescription => 'caracterDescriere';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Ar trebui personajul să intre în vechiul castel sau să evadeze în pădure?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Începe conversația trimițând primul mesaj!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Povești captivante cu mister și thriller înainte de culcare';

  @override
  String get yayinlananHikayeler => 'Povești publicate';

  @override
  String get newprofileimage => 'newProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Pasul $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Utilizați opțiunea. Citatul dvs. va fi creat ca o imagine elegantă cu coperta povestirii și îl puteți distribui pe rețelele sociale.';

  @override
  String get cokDilliDuyuruSistemi => 'Sistem de anunt multilingv';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Du-ți experiența de lectură la următorul nivel';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Povestea • $stories(adepți) Următori';
  }

  @override
  String get hizliAtlanan => '⚡ Omitere rapidă';

  @override
  String get profilCodex => 'Profil - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Teme de lectură estetică și moduri pastel';

  @override
  String usernameprofiledata(Object profileData) {
    return '- nume de utilizator=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Setări de prețuri de lucru';

  @override
  String get askinBinbirTonu => 'O mie de nuanțe de dragoste';

  @override
  String get fransizcaFr => 'franceza (FR)';

  @override
  String get kaldir => 'Eliminați';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Prezentare: $lang / 5';
  }

  @override
  String get premiumprovider => 'premiumProvider';

  @override
  String get secenekA => 'Opțiunea A';

  @override
  String get incele => 'Revizuire';

  @override
  String get enviamosUmLinkDe =>
      'Trimitem un link de verificare pentru e-mail. Verifique sua caixa de intrare (e pasta de spam) e clique no link.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Discuțiile sunt o zonă de forum în care membrii comunității pot posta despre povești sau subiecte generale. Puteți crea postări, comenta, aprecia și vă puteți alătura postărilor altora.';

  @override
  String get haftaninEnIyileri => 'CEL MAI BUN AL SĂPTĂMÂNII';

  @override
  String get acikTema => 'Deschide tema';

  @override
  String get turkiye => 'Turcia';

  @override
  String get sesli => 'TARU';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Credeai că ești prins în capcană, dar te-ai trezit într-un oraș subteran avansat...';

  @override
  String get ispremiumonly => 'estePremiumOnly';

  @override
  String get enAktifAksam => 'Cel mai activ: seara';

  @override
  String get gezinmekIcinYonTuslari =>
      'Tastele săgeți / bara de spațiu pentru a naviga';

  @override
  String get narrationBasariylaYuklendi =>
      'Narațiunea a fost încărcată cu succes!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Eroare de selectare a imaginii: $e';
  }

  @override
  String get topluSistemMesaji1 => 'MESAJUL SISTEMULUI VRAC';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'paragrafe.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'TimeTravel';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Eroare de ascultare de configurare: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Marker adăugat: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Schela de încărcare de întoarcere';

  @override
  String get kullaniciDilDagilimi => '🌐 DISTRIBUȚIA LIMBA UTILIZATORULUI';

  @override
  String get hikayeninBirSonrakiBolumunde =>
      'Ce se întâmplă în continuare în poveste?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Vă puteți alătura sistemului de abonament pentru autori și vă puteți trimite cererea pentru a obține asistență de la cititorii dvs. Aplicația dvs. va fi examinată de administratori.';

  @override
  String get bagimsizCody => 'Independent Cody';

  @override
  String konumHatasiE(Object e) {
    return 'Eroare de locație: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Nu există încă nicio secțiune publicată pentru harta termică.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Linkul de resetare a parolei a fost trimis pe e-mail. Verificați-vă căsuța de e-mail și dosarul de spam.';

  @override
  String get yazmayaDevamEtmekIcin =>
      'Faceți clic pentru a continua să scrieți';

  @override
  String get yorumunuBegendi => 'mi-a placut comentariul tau.';

  @override
  String get studyoAraclari => 'Instrumente Studio';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Vine întunericul, trebuie să fii pregătit.';

  @override
  String get turkce => '🇹🇷 Turcă';

  @override
  String get yeniKoleksiyonOlustur => 'Creați o nouă colecție';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Felicitări! Ai găsit comoara pierdută adânc în pădure și te-ai îmbogățit.';

  @override
  String get yazarAbonesi => 'Abonat AUTOR';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Accesați pagina de profil a utilizatorului pe care doriți să-l blocați și din meniu';

  @override
  String get ozelLinkUrl => 'Adresa URL a linkului personalizat';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Eroare de verificare a bibliotecii: $e';
  }

  @override
  String get str1Bolum1 => 'Partea 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Nu s-a inițializat Firebase - Omitere autentificare';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] a citat postarea ta: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun =>
      'Mediator - fie ca toată lumea să fie fericită';

  @override
  String get turkceAhmetemel => 'turcă (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Termenii de utilizare Codex și ghidurile comunității.';

  @override
  String get coinGelir => 'Monede și venituri';

  @override
  String get devamEtmekIcinRecord => 'Înregistrați\\pentru a continua.';

  @override
  String get hazirlaniyor => 'Pregătesc...';

  @override
  String get moderasyonBasvuru => 'MODERAREA & APLICARE';

  @override
  String get codexAiLetsYou =>
      'Codex AI vă permite să discutați cu personaje din poveste folosind inteligența artificială. Modelul AI (Codex AI 2B) rulează în întregime pe dispozitivul tău, nu necesită internet, iar datele tale nu părăsesc telefonul tău. Accesați chatul cu personaje din pagina cu detaliile poveștii.';

  @override
  String get iniKesfet => 'Descoperă';

  @override
  String get platformIstatistikleri => 'Statistica platformei';

  @override
  String get charactername => 'characterName';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Ștergeți-vă definitiv contul. Această acțiune nu poate fi anulată.';

  @override
  String get sadeceAbonelerIcin => 'Numai pentru abonați';

  @override
  String get buyuBilgiGuctur => 'Magie - cunoașterea este putere';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Unele capitole din poveștile seriei Originale pot fi blocate. Puteți deschide aceste secțiuni cheltuind monede. Când faceți clic pe o secțiune blocată, este afișată cantitatea necesară de monede. Dacă nu aveți suficiente fonduri, accesați Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Interese și genuri';

  @override
  String get ozelAbonelikSistemiIle =>
      'Începeți să obțineți venituri cu un sistem special de abonament.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Creat cu Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Total $sortedEntries.lungime Limbă diferită';
  }

  @override
  String get firstappearance => 'prima Apariție';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Inspirând mulțimile';

  @override
  String get toplamOkunma1 => 'TOTAL CITURI';

  @override
  String get secenekEklenmemisYolKesik => 'Nicio opțiune adăugată (dead fund)';

  @override
  String get oGeceSokakLambalari1 =>
      'Luminile stradale nu s-au stins niciodată în noaptea aceea. Dar întunericul era mai ascuțit ca niciodată.';

  @override
  String get ask1 => 'dragoste';

  @override
  String get hikayenizeCarpiciBirIsim => 'Dă-ți poveștii un nume izbitor';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'MESAJ SPECIAL PENTRU $userName';
  }

  @override
  String get henuzBirBolumYok => 'Nu există încă capitole';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabic';
  }

  @override
  String get mesajlarCodex => 'Mesaje - Codex';

  @override
  String get kullaniciAdiHandle => 'Nume de utilizator (@handle)';

  @override
  String get appStoreUzerinden => 'prin App Store';

  @override
  String get anaKarakterler => 'PERSONAJELE PRINCIPALE';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost Coin';
  }

  @override
  String get baslik => 'TITLUL *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Autorul va scrie următorul capitol în funcție de opțiunea cu cele mai multe voturi! ($poll.total de voturi exprimate)';
  }

  @override
  String get efektlerUygulaniyor => 'Se aplică efecte...';

  @override
  String get muzikManuelOlarakDurduruldu => 'Muzica a fost oprită manual.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Scrieți o scurtă descriere care va atrage cititorii. Acesta este textul de prezentare pentru povestea ta...';

  @override
  String get hikayeTaslagaAlindi => 'Povestea redactată';

  @override
  String hataEmessage(Object e) {
    return 'Eroare: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(Motorul nu a pornit)';

  @override
  String get icgudumeGuvenirim => 'Am încredere în instinctul meu';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Deblocați cu $coinCost Coin';
  }

  @override
  String get kahramaninZihninden => 'DIN MINTEA EROULUI';

  @override
  String get enCokOkunanlar => 'CEL MAI CITIT';

  @override
  String get birKullanici => 'un utilizator';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Da! În calitate de autor, puteți adăuga note vocale la capitolele dvs. Cititorii pot asculta nota vocală a autorului în timp ce citesc capitolul. Această caracteristică întărește legătura cititor-scriitor.';

  @override
  String get fransizcaFrancais => '🇫🇷 Franceză (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Eroare de încărcare a configurației: $e';
  }

  @override
  String get populerYazarlar => 'Autorii populari';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Scrie ficțiune nouă, direcționează capitole și crește numărul de cititori.';

  @override
  String yorumHatasiE(Object e) {
    return 'Eroare de comentariu: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Iubiri pasionale, întâlniri de neuitat și emoții intense';

  @override
  String get premiumOnly => 'Numai Premium';

  @override
  String get seniEnIyiTanimlayan =>
      'Care caracteristică te definește cel mai bine?';

  @override
  String get uyeliginizAktif => 'Calitatea ta de membru este activă';

  @override
  String get cografiKonum => 'LOCALIZARE GEOGRAFICA';

  @override
  String get kararNoktasi => 'PUNCTUL DE DECIZIE';

  @override
  String get example1WeekEarly =>
      'Exemplu: acces anticipat de 1 săptămână la capitole, drepturi de denumire a personajelor...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Utilizați panoul din stânga pentru a începe mesajele sau pentru a deschide o nouă conversație.';

  @override
  String get editorunVitrini => 'VITRINA EDITORULUI';

  @override
  String get paylastiginBirSeyiBegendi => 'ți-a plăcut ceva ce ai distribuit';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Nu puteți interacționa cu acest utilizator.';

  @override
  String get str0Coin => '] ?? 0 monedă';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count utilizatori (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'chemați ajutor';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Regate magice, dragoni și călătorii legendare';

  @override
  String get bolumBitirmeOrani => 'Rata de finalizare a departamentului';

  @override
  String get yetersiz => 'INSUFICIENT';

  @override
  String get alintiBegeni => 'Citat / Like';

  @override
  String get sonAktiviteler => 'ULTIMELE ACTIVITĂȚI';

  @override
  String get codexOrijinal => 'CODEX ORIGINAL';

  @override
  String get ingiltere => 'Anglia';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Crește-ți credibilitatea obținând o insignă de autor verificată.';

  @override
  String get gunlukOkuma => 'Lectură zilnică';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Trimiteți notificări captivante cu emoji-uri pentru a atrage utilizatorii către aplicație.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Adăugați un sondaj la sfârșitul secțiunii unde cititorii pot vota.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Eroare de extragere a textului: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Eroare de ieșire: $e';
  }

  @override
  String get yasDagilimi => '🎂 DISTRIBUȚIA Vârstei';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Sfat pentru venituri: rata dvs. de conversie este la $conversionRate.toStringAsFixed(1)%! Costul monedei pe episod: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Verificarea stării premium a eșuat: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 DISTRIBUȚIA DE GEN';

  @override
  String get birKullanici1 => 'Un utilizator';

  @override
  String get henuzBirMesajlasmaGecmisi =>
      'Nu există încă un istoric al mesajelor.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'Eroare de ascultare FCM: $e';
  }

  @override
  String get normalBolumUcreti => 'Taxa normala de sectiune';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Descrierea poveștii nu a fost adăugată încă.';

  @override
  String get sesNetlestirme => 'Clarificarea vocii';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Eroare de selecție a imaginii de copertă: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Adaugă la colecție';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Trimis!';
  }

  @override
  String get seviyeAtladin => 'AȚI SUSIT DE NIVEL! 🎉';

  @override
  String get birGruptaHangiRolu => 'Ce rol jucați într-un grup?';

  @override
  String get finansMagaza => 'FINANȚE ȘI MAGAZIN';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Puteți comuta între modul Noapte și Modul Zi folosind comutatorul de comutare a temei din meniul sertar din meniul din dreapta sus.';

  @override
  String get enCokTakipciliYazarlar => 'CEI MAI URMARITI AUTORI';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.de(context)!.paragraf $AppLocalizations! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Și-a dat rolul!';

  @override
  String get firtinaHerSeyiYok =>
      'Furtuna a distrus totul. Acum ești noul conducător al acestei insule...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Citiți această poveste interactivă grozavă în aplicația Codex: $storyTitle';
  }

  @override
  String get akisKayip => 'Flux și pierdere';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Eroare de preluare a tendințelor: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'Nicio biografie nu a fost adăugată încă.';

  @override
  String get coinprice => 'coinPreț';

  @override
  String get sonYildizGemisi => 'Ultima navă';

  @override
  String get iyiBirBaslikVe =>
      'Un titlu și un rezumat bun atrage cititorul cu 60% mai mult. Scrie scurt și captivant.';

  @override
  String get profileimg => 'profilImg';

  @override
  String get ozgurluk => 'libertate';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Dacă pleci, înregistrarea ta va fi ștearsă. esti sigur?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Insigna premium specială apare pe profilul și comentariile dvs.';

  @override
  String get isvicre => 'Elveția';

  @override
  String bolumDocid(Object doc) {
    return 'Secțiunea $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'CEL MAI COMENTAT';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Primii pași ai vieții pe planeta roșie.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Eroare la crearea chatului: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Nu există încă o cronică sau o explicație detaliată despre această regiune.';

  @override
  String get yukle => 'Încărcați';

  @override
  String get efsaneOlarakHatirlananBir => 'Cu un erou amintit ca o legendă';

  @override
  String get hataOlustu1 => 'A apărut o eroare:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Puteți începe de la zero sau vă puteți configura povestea în câteva secunde folosind șablonul nostru gata făcut.';

  @override
  String get girisYapKayitOl => 'Autentificare / Înregistrare';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Mesaj primit în prim-plan: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Redenumiți camera';

  @override
  String get onemliBilgilendirme => '⚠️ INFORMAȚII IMPORTANTE';

  @override
  String get isimsizDugum => 'Nod fără titlu';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ acum 30 de luni';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Actualizați-vă parola contului în siguranță.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Nu aveți încă niciun istoric de lectură.\\nÎncepeți să citiți o poveste!';

  @override
  String bolumI11(Object i) {
    return 'Secțiunea $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'PUNCT DE ABANDONARE RISCANT';

  @override
  String get gizliGucSessizceHallederim =>
      'Putere ascunsă - mă descurc în liniște';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Când ai deschis ochii, te-ai trezit pe o insulă necunoscută. Există două căi înaintea ta...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Bun venit, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Eroare de conectare Google: $e';
  }

  @override
  String get cikVeSil => 'Ieșiți și ștergeți';

  @override
  String get codexIkiAnaHikaye =>
      'Codex oferă două formate principale de poveste:\\n\\n• Povestea normală: scrierea capitolelor în stil tradițional de carte.\\n• Povestea prin chat: povestire în format de mesagerie (dialog în stil WhatsApp).\\n\\nPuteți adăuga, edita și publica capitole în ambele formate.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Abonamentul lunar Codex Premium oferă:\\n\\n• Experiență fără anunțuri\\n• 45 de monede Codex în fiecare lună\\n• Insigna premium exclusivă pe profilul și comentariile dvs.\\n\\nAbonamentul este gestionat prin Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Nume de utilizator Twitter/X';

  @override
  String get bolumSayisi => 'Numărul de episoade';

  @override
  String get kitaplikta => 'în bibliotecă';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Enumerați 2 decizii diferite pe care cititorul le poate lua.';

  @override
  String get yazarOnaylariMaviTik => 'Aprobare autor (bifă albastră)';

  @override
  String get yayinlananHikaye => 'POVESTE PUBLICATĂ';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Faceți clic mai sus pentru a afișa un anunț special pentru utilizatorii care deschid aplicația.';

  @override
  String get yayinlaniyor => 'Se publică...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price Monedă/lună';
  }

  @override
  String get farkliHesaplaGirisYap =>
      'Conectați-vă/Deconectați-vă cu un cont diferit';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Acest mesaj va fi trimis tuturor utilizatorilor de pe platformă fără excepție. Vă rugăm să utilizați cu atenție.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Timpul se scurge. Vom găsi adevărul?';

  @override
  String get yazarStudyosu1 => 'STUDIUL SCRIITOR';

  @override
  String get secki => 'SELECȚIE';

  @override
  String get danismanPlanYaparim => 'Consultant — îmi fac planuri';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Când am stat la ultima margine a universului, nu mai era nimic la care să mă uit înapoi. Doar o șoaptă și o amintire strălucitoare.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Eroare de încărcare a notelor vocale: $e';
  }

  @override
  String get herTurluSoruVe => 'Pentru orice întrebări și sugestii';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Ploaie ușoară și ritm lofi sincronizate cu cititorii într-o cameră liniștită';

  @override
  String get profilCodex1 => '- Profil - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Eroare la redarea muzicii: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Atingeți pictograma comentariu din partea de jos a ecranului de citire pentru a scrie un comentariu despre capitol. De asemenea, puteți selecta un paragraf pentru a lăsa un comentariu direct în secțiunea respectivă.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Ieri $DateFormat.Hm().format(data)';
  }

  @override
  String get gozDinlendirmeMaviIsik =>
      '👁 Repaus pentru ochi (filtru de lumină albastră)';

  @override
  String get podcastTarzi => 'stil podcast';

  @override
  String get tumHikayeler => 'Toate Poveștile';

  @override
  String get baslangic => 'Începeți';

  @override
  String get kararAnketiEkle => 'Adăugați sondaj de decizie';

  @override
  String get buttonInTheBottom =>
      'butonul din meniul de jos pentru a crea o poveste nouă. Adăugați un titlu, o imagine de copertă, o categorie, etichete și informații despre caracter. Apoi alege între';

  @override
  String get dileGoreBildirimGonder => 'TRIMITEȚI NOTIFICARE PE LIMBĂ';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Faceți clic pe o poveste de pe pagina de pornire sau în secțiunea Explorare. Pe pagina cu detaliile poveștii';

  @override
  String get oGeceSokakLambalari2 =>
      'Luminile stradale nu s-au stins niciodată în noaptea aceea. Dar întunericul era mai ascuțit ca niciodată...';

  @override
  String get interaktif => 'interactiv';

  @override
  String get codexYazari => 'Autorul Codexului';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Eroare la citirea glisărilor (verificați regulile): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Abonându-vă la acest autor, aveți acces la episoade exclusive, conținut din culise și privilegii ale comunității de autor.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inOre în urmă';
  }

  @override
  String get comez => 'novice';

  @override
  String get introduceTuCorreoPara =>
      'Introduce tu correo pentru a primi un link de restabilire.';

  @override
  String get dileGoreBildirim => 'Notificare prin limbă';

  @override
  String get topluAlimdaBolumUcreti =>
      'Taxa de secțiune pentru achiziție în bloc';

  @override
  String get fotograf => 'fotografie';

  @override
  String get donusumOrani => 'Rata de conversie';

  @override
  String get kategoriSecin => 'Selectați categoria';

  @override
  String get netGelirYazaraKalan => 'Venitul net (restul către autor)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'În capitolele cu narațiune audio, se deschide un player audio premium. Oferă funcții precum urmărirea textului în stil karaoke, egalizator, marcare, controlul vitezei, cronometrul de repaus și descărcări.';

  @override
  String get geceOkumalari => 'Lecturi de noapte';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'O insignă exclusivă apare pe profilul și comentariile dvs.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'Această poveste este gratuită. Schimbați opțiunile de preț în setări pentru a începe să câștigați monede.';

  @override
  String get kullaniciDuzeltildi => '] corectat de utilizator.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Totul aici este mult diferit decat pare...';

  @override
  String get genelBakis => 'PREZENTARE GENERALĂ';

  @override
  String countKisi(int count) {
    return '$count oameni';
  }

  @override
  String hataE1(Object e) {
    return 'Eroare: $e';
  }

  @override
  String get secenekB => 'Opțiunea B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:a spus|el a întrebat|a strigat|a șoptit|a spus)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] MONEDĂ CODEX';

  @override
  String get codexCoinsAreThe =>
      'Monedele Codex sunt moneda virtuală în aplicație. Le puteți câștiga prin:\\n\\n• Conectarea zilnică\\n• Citirea poveștilor\\n• Plecarea\\n• Câștigând insigne de realizare\\n• Ocupând locul înalt în clasament\\n\\nDe asemenea, puteți achiziționa monede din Magazinul de monede prin Google Play.';

  @override
  String get yonetDuzenle => 'Gestionați și editați';

  @override
  String get sonSoruSeninHikyen =>
      'Ultima întrebare: Cum ar trebui să se termine povestea ta?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Puteți începe să citiți apăsând butonul. Puteți modifica dimensiunea textului, fontul, spațierea dintre linii și tema de citire (Light, Dark, Sepia, Paper) pe ecranul de citire.';

  @override
  String get tamamlandi1 => 'completat';

  @override
  String get takipciler => 'urmași';

  @override
  String get dugum => 'Nod';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Alăturați-vă nouă pentru a vă scrie propria poveste, a discuta cu comunitatea și multe altele.';

  @override
  String get premiumEserinizBulunmuyor => 'Nu aveți o lucrare premium';

  @override
  String get huzun => '#tristețe';

  @override
  String get buyukSavaslarVeZaferler => 'Mari bătălii și victorii';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Returnare CompleteProfileScreen';

  @override
  String get takipEt => 'URMEAZĂ';

  @override
  String get noPremiumStoriesYet => 'Încă nu există povești premium';

  @override
  String get turkceTr => 'turcă (TR)';

  @override
  String get islemler => 'Tranzacții';

  @override
  String get dengeliOkuma => 'CITURI ECHILIBRATE';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Umbrele trecutului ne urmăresc...';

  @override
  String get ortKalmaSuresi => 'Mediu Durata șederii';

  @override
  String get kufur1 => 'înjurături1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Secțiunea: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Ajutați acest autor să producă povești mai bune și să creeze lumi noi sprijinindu-l! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Legă-l pe a ta la o poveste publicată de-a ta.';

  @override
  String get aktifKullanicilarGorecek => 'Activ (Utilizatorii vor vedea)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders citește în această secțiune';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Descoperire - Codex';
  }

  @override
  String get butonunaTiklayin => 'Faceți clic pe butonul.';

  @override
  String get sanaAnlatmamGerekenBuyuk => 'Am un mare secret să vă spun... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount persoane citesc în prezent această poveste cu tine';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Discuții - Codex';
  }

  @override
  String get channelNameOnProfile => 'Numele canalului pe profil';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Eroare de mesaj inițial: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'ORELE ACTIVE DE CITIRE ALE ZILEI';

  @override
  String get profilimCodex => 'Profilul meu - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Făcând clic pe , poți vedea toate poveștile pe care le-ai citit, ultimul episod pe care l-ai lăsat și timpul tău de lectură.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Ecran principal care revine!';

  @override
  String get bunuOkuyanlarSunuDa => 'Oamenii care au citit asta citesc și asta';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Gestionați anunțurile care apar atunci când utilizatorii deschid aplicația sau site-ul web, durata acestora și tarifele de vizualizare/clic aici.';

  @override
  String get banaGercektenGuveniyorMusun => 'Chiar ai încredere în mine?';

  @override
  String get yazaski => 'Summer Love';

  @override
  String get kagit1 => 'hârtie';

  @override
  String get chaptersWithAudioNarration =>
      'Capitolele cu narațiune audio deschid un player audio premium cu urmărire a textului în stil karaoke, un egalizator, marcare, control al vitezei, temporizator de oprire și opțiuni de descărcare.';

  @override
  String get isimsizEser => 'Lucrare fără titlu';

  @override
  String get henuzHikayeBulunamadi => 'Nu s-au găsit povești încă';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Explorare - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Sunetul pe care îl auzi când închizi ochii este de fapt țipătul tăcut al trecutului.';

  @override
  String get kullaniciYok => 'Fără utilizatori!';

  @override
  String get str1824Yas => '18 - 24 ani';

  @override
  String get yorumOrani => 'Evaluarea comentariilor';

  @override
  String get isimsizKitap => 'Carte fără titlu';

  @override
  String get muzikJustaudioIleBaslatildi => 'Muzica a început cu just_audio.';

  @override
  String get terkNoktasi => '🔴 Punct de abandon';

  @override
  String get italya => 'Italia';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Monede';
  }

  @override
  String get sistemYapilandirma => 'SISTEM & CONFIGURARE';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.in Cu câteva minute în urmă';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'Ce faci în timpul liber?';

  @override
  String get ara => 'Cauta...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inOre ore în urmă';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Monede';
  }

  @override
  String get acilisPopupDuyurulari => 'Deschiderea anunțurilor pop-up';

  @override
  String get zorBirKararVermek =>
      'Trebuie să iei o decizie dificilă. Orice faci?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] i-a plăcut ceva pe care l-ați distribuit.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'Lasă-l să deschidă ușa secretă din castel';

  @override
  String get sistemMesaji => 'Mesaj de sistem';

  @override
  String get codex => 'Codex ✨';

  @override
  String get hedefDil => 'Limba țintă';

  @override
  String get ozet => 'REZUMAT';

  @override
  String get satislar => 'VÂNZĂRI';

  @override
  String get odemeler => 'PLĂȚI';

  @override
  String get magaza => 'MAGAZIN';

  @override
  String get belirtmekIstemiyorum => 'Prefer să nu spun';

  @override
  String get sohbetEt => 'Chat';

  @override
  String get begeni => 'Ca';

  @override
  String get yeniYanit => 'Răspuns nou';

  @override
  String get konumIzniReddedildi =>
      'Permisiunea pentru locație a fost refuzată';

  @override
  String get harikaBirHikayeYaz => 'Scrie o poveste grozavă!';

  @override
  String get paylas => 'Distribuie';

  @override
  String get yolunSonuBelirsiz => 'Sfârșitul drumului este incert...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Câștiguri, achiziții și responsabilități';

  @override
  String get codexWrapped1 => 'Codex Wrapped';

  @override
  String get memberAddedSuccessfully => 'Membru adăugat cu succes!';

  @override
  String get addMember => 'Adăugați membru';

  @override
  String get searchByUsername => 'Cauta dupa nume de utilizator...';

  @override
  String get shareChannel => 'Distribuie canalul';

  @override
  String get addMembers1 => 'Adăugați membri';

  @override
  String get editChannel1 => 'Editați canalul';

  @override
  String get deleteChannel => 'Șterge canalul';

  @override
  String get thisActionCannotBeUndone => 'Această acțiune nu poate fi anulată';

  @override
  String get deleteChannel1 => 'Ștergeți canalul?';

  @override
  String get leaveChannel => 'Părăsiți canalul';

  @override
  String get youWillNoLongerReceiveMessages => 'Nu vei mai primi mesaje';

  @override
  String get leaveChannel1 => 'Părăsiți canalul?';

  @override
  String get inviteOthersToJoin => 'Invitați-i pe alții să se alăture';

  @override
  String get channelId => 'ID canal';

  @override
  String get channelIdCopiedToClipboard =>
      'ID-ul canalului a fost copiat în clipboard';

  @override
  String get channelOwner => 'PROPRIETAR CANALUL';

  @override
  String get roomManagement => 'GESTIUNEA CAMERE';

  @override
  String get changePassword1 => 'Schimbați parola';

  @override
  String get detayPaneli => 'Panoul de detalii';

  @override
  String get dilLanguage => 'Limba';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Sistem de reparații';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Scrieți o propoziție sau un citat uimitor pentru a atrage cititorii.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Puteți adăuga un scurt subtitrare sau context.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Încărcați o fotografie de fundal personalizată sau personalizați degradeurile de culoare.';

  @override
  String get hikayenizeCarpiciBirIsimVerin => 'Dă-ți poveștii un nume izbitor';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Dețin drepturile de autor ale acestei povești.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Această poveste conține conținut pentru adulți.';

  @override
  String get codexOriginals1 => 'Codex Originals';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Cele mai multe povești citite și discutate de către comunitate';

  @override
  String get enCokOkunan10Hikaye => 'Top 10 cele mai citite povești';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Magie, aventură, școală și universuri captivante';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Bijuterii ascunse cu cote înalte care așteaptă să fie descoperite';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Gestionați securitatea contului și preferințele utilizatorului.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Câștigați din lucrările dvs., îmbunătățiți-vă statutul de autor și alăturați-vă la evenimente.';

  @override
  String get toplulukEtkinlikler => 'Comunitate și evenimente';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Regulile platformei, termenii de utilizare și politicile de confidențialitate.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Accesați instrumentele de management, moderare, finanțare și prezentare a sistemului.';

  @override
  String get kutuphane => 'Biblioteca';

  @override
  String get romanVeyaOykuKurgusuOlusturun =>
      'Creați un roman sau o poveste de ficțiune';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Acest canal este pentru alerte în aplicație.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Trimite notificări emoji în funcție de limba dispozitivului.';

  @override
  String get addPeopleToRoom => 'Adăugați persoane în cameră';

  @override
  String get searchMembers1 => 'Căutați membri';

  @override
  String get noAccessibleMembersFound => 'Nu s-au găsit membri accesibili.';

  @override
  String get roomName => 'Numele camerei';

  @override
  String get categoryName => 'Nume categorie';

  @override
  String get voiceRoomFree => 'Cameră vocală (gratuit)';

  @override
  String get imageUrlOptional => 'Adresa URL a imaginii (Opțional)';

  @override
  String get perdePitch => 'Pitch';

  @override
  String get syncStats => 'Statistici de sincronizare';

  @override
  String get shareToChannel => 'Distribuie pe canal';

  @override
  String commentCountYorum(int count) {
    return '$count Comentarii';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Povești • $stories Adepți';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Creat cu Codex';
  }

  @override
  String priceCoinAy(String price) {
    return '$price Monede/lună';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes min';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Cuvinte';
  }

  @override
  String durumStatus(String status) {
    return 'STARE: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'DIMENSIUNEA LOGO: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'DATA: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Introduceți o etichetă și apăsați Enter';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Introduceți un nume de caracter și apăsați Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Serii exclusive pe care le poți citi doar pe Codex';

  @override
  String codexWrappedYear(String year) {
    return 'Învelit în Codex $year';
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
    return 'Marcator $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'Eu sunt $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ Sistem reparat: $result';
  }

  @override
  String get varsayilan => 'IMPLICIT';

  @override
  String get ornBolum4tenDiyalog =>
      'De exemplu, un dialog de neuitat din capitolul 4...';

  @override
  String get profilFotografiSubtitle =>
      'Avatar circular care va apărea în poveștile și comentariile tale.';

  @override
  String get kapakFotografiSubtitle =>
      'Vizual larg care va apărea în partea de sus a profilului dvs. Recomandat: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName ți-a făcut cadou capitolul „$senderName”!';
  }

  @override
  String get birOkur => 'Un Cititor';

  @override
  String get codysStudyo => 'STUDIUL lui CODY';

  @override
  String get yeniCodysTeaserOlustur => 'Creați un nou teaser pentru Cody';

  @override
  String get codysYayinla => 'Publicați Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Publicați teaserul lui Cody pe Explore';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Conexiune Story (Opțional)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Leagă teaserul tău Cody la una dintre poveștile tale publicate.';

  @override
  String get alintiTeaserMetni => '2. Citat și text teaser';

  @override
  String get yazarNotuAciklama => '3. Nota autorului / Descrierea (Opțional)';

  @override
  String get gorselDegradeTasarimi => '4. Design vizual și gradient';

  @override
  String get bagimsizCodys => 'Independent Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Nu ai povestiri publicate. De asemenea, puteți publica Cody\'s independent.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Trebuie să vă conectați pentru a partaja un Cody\'s.';

  @override
  String get codysBasariylaYayinlandi => 'Cody a fost publicat cu succes! 🎉';

  @override
  String get codysOlusturCodex => 'Creați Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Sigur doriți să ștergeți nodul „$title”?';
  }

  @override
  String dugumSilindi(String title) {
    return '„$title” a fost șters.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Citiți această poveste interactivă uimitoare în aplicația Codex: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Scrieți o scurtă descriere pentru a captiva cititorii. Acesta este textul de prezentare pentru povestea ta...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Parola nu a putut fi creată: $error';
  }

  @override
  String get buradanBaslaUst => '1. ÎNCEPE AICI';

  @override
  String get hikayeSonuUst => 'SFÂRȘIT POVESTE';

  @override
  String get kararNoktasiUst => 'PUNCTUL DE DECIZIE';

  @override
  String get son => 'Sfârșit';

  @override
  String get eksik => 'Lipsă';

  @override
  String get baslikZorunlu => 'TITLUL *';

  @override
  String get kategoriZorunlu => 'CATEGORIE *';

  @override
  String get dilZorunlu => 'LIMBA *';

  @override
  String get hedefKitle => 'PUBLIC ȚINTĂ';

  @override
  String get kapakResmiUst => 'IMAGINEA COPERȚEI';

  @override
  String get orijinal => 'Original';

  @override
  String get isimsizHikaye => 'Povestea fără titlu';

  @override
  String get azOnce => 'Chiar acum';

  @override
  String get begen => 'Ca';

  @override
  String get yorum => 'Comentariu';

  @override
  String get hediye => 'Cadou';

  @override
  String get geri => 'Înapoi';

  @override
  String get yetiskin => 'Matură';

  @override
  String get karakterler => 'Personaje';

  @override
  String get evet => 'Da';

  @override
  String get hayir => 'Nu';

  @override
  String get genel => 'general';

  @override
  String get detaylar => 'Detalii';

  @override
  String get ayarlar => 'Setări';

  @override
  String get yeniHikayeOlustur => 'Creați o poveste nouă';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Definiți informațiile de bază ale poveștii dvs';

  @override
  String get anonim => 'Anonim';

  @override
  String get bolumlerUpper => 'CAPITOLULE';

  @override
  String get yazarUpper => 'AUTOR';

  @override
  String get yorumlarUpper => 'COMENTARII';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'INTERACTIV';

  @override
  String get goruntulenmeStat => 'Vizualizări';

  @override
  String get begeniStat => 'Like';

  @override
  String get yorumStat => 'Comentarii';

  @override
  String get kelimeStat => 'Cuvinte';

  @override
  String get okumaStat => 'Ora de citire';

  @override
  String get yayinTarihiLabel => 'Data Publicării';

  @override
  String get durumLabel => 'Stare';

  @override
  String get dilLabel => 'Limba';

  @override
  String get telifLabel => 'Drepturi de autor';

  @override
  String get hedefKitleLabel => 'Publicul țintă';

  @override
  String get kelimeSuffix => 'cuvinte';

  @override
  String get dakikaSuffix => 'min';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return 'Capitolul $number';
  }

  @override
  String get badgeOriginal => 'ORIGINAL';

  @override
  String get readsCountSuffix => 'Citeste';

  @override
  String get likesCountSuffix => 'Like';

  @override
  String get collectionNightReadsTitle => 'Citirile de noapte';

  @override
  String get collectionNightReadsSubtitle =>
      'Povești captivante cu mister și thriller înainte de culcare';

  @override
  String get collectionEpicWorldsTitle => 'Lumi epice';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Regate magice, dragoni și călătorii legendare';

  @override
  String get collectionHeartbeatTitle => 'Bătăile inimii';

  @override
  String get collectionHeartbeatSubtitle =>
      'Romance pasionale, întâlniri de neuitat și emoții intense';

  @override
  String get tagTrailers => '🎬 Trailere';

  @override
  String get tagAudio => '🎙️ Audio';

  @override
  String get tagNewDiscoveries => '✨ Noi descoperiri';

  @override
  String get startCodysFeed => 'Porniți Feed-ul lui Cody';

  @override
  String get firstChapter => 'Capitolul 1';

  @override
  String get untitledBook => 'Carte fără titlu';

  @override
  String get tagGlobal => 'Global';

  @override
  String get enYeni => 'Cel mai nou';

  @override
  String get sonuc => 'Rezultate';

  @override
  String get aboutUs => 'Despre noi';

  @override
  String get rules => 'Regulile comunității';

  @override
  String get contact => 'Contact și asistență';

  @override
  String get legalNotice => 'Aviz legal';

  @override
  String get aboutUsTitle => 'Despre Codex';

  @override
  String get aboutUsContent =>
      'BINE AȚI VENIT LA CODEX - VIITORUL POVESTILOR DIGITALE\n\n1. CINE SUNTEM\nCodex este o platformă interactivă de citire și scriere creativă de ultimă generație, concepută pentru cititori și autori din întreaga lume. Îmbinăm designul vizual captivant, mecanismele de alegere narativă bazate pe ramuri, discuțiile comunității și monetizarea creatorilor într-o experiență multiplatformă perfectă, disponibilă pe Web, iOS și Android.\n\n2. EXPERIENȚA INTERACTIVĂ DE CITIRE\n- Alegerile cititorului: modelați povestea în punctele cheie de intersecție și explorați finaluri alternative.\n- Citate scurte Cody: Descoperiți momente captivante de poveste, citate și teasere create cu carduri cu gradient personalizate.\n- Audio și Narațiune: Ascultați povești cu un sunet bogat narativ și redare captivantă a coloanei sonore.\n- Discuții live și comentarii în linie: conectați-vă cu colegii cititori chiar în paragrafele capitolului.\n\n3. PENTRU SCRIITORI & CREATORI\n- Monetizarea creatorilor: câștigați venituri din poveștile dvs. prin blocarea de capitole premium, sfaturi pentru cititori și abonamente exclusive pentru autori.\n- Creator Studio: Creați povestiri, gestionați foile de personaje, setați nodurile de ramuri, urmăriți analizele și personalizați prețurile pentru deblocarea capitolelor.\n- Insigne de autor verificate: construiți-vă reputația, obțineți vizibilitate pe panouri de tendințe și retrageți câștigurile direct în contul dvs. bancar.\n\n4. ACCESIBILITATE GLOBALĂ\nCodex este localizat în 60 de limbi globale, cu traducere instantanee și design web receptiv, dând putere povestitorilor și cititorilor de pe fiecare continent.\n\nMisiune: Să împuternicească fiecare voce să-și spună povestea și să ofere cititorilor lumi imersive fără margini.';

  @override
  String get communityRulesTitle =>
      'Regulile comunității și regulile de conținut';

  @override
  String get communityRulesContent =>
      'GHIDUL COMUNITĂȚII CODEX și POLITICI DE CONȚINUT\nUltima actualizare: 2026\n\n1. RESPECT ȘI SIGURANȚĂ\nCodex este o comunitate primitoare pentru exprimarea creativă. Menținem toleranță zero pentru:\n- Hărțuire, hărțuire, amenințări sau discurs instigator la ură care vizează rasă, etnie, religie, dizabilități, gen sau orientare sexuală.\n- Doxxing, partajarea datelor personale private sau uzurparea identității altor persoane sau creatori.\n\n2. PROPRIETATE INTELECTUALĂ & LUCRĂ ORIGINALĂ\n- Vă păstrați 100% din drepturile de proprietate intelectuală pentru poveștile originale publicate pe Codex.\n- Plagiatul, copierea, traducerea fără permisiune explicită sau încărcarea lucrărilor protejate prin drepturi de autor sunt strict interzise.\n- Încălcarea repetată a drepturilor de autor are ca rezultat suspendarea permanentă a contului și eliminarea conținutului.\n\n3. CONȚINUT MATUR ȘI SENSIBIL\n- Poveștile care conțin teme mature (violență, romantism explicit, thrillere psihologice) trebuie să fie etichetate corespunzător cu eticheta 18+ Mature la publicare.\n- Conținutul explicit neetichetat sau conținutul care implică prejudicii minorilor va fi șters definitiv imediat.\n\n4. UTILIZARE CORECTĂ ȘI CONDUITĂ COMUNITĂȚIE\n- Nu trimiteți spam la secțiuni de comentarii, forumuri de discuții sau liste de lectură cu link-uri promoționale sau conținut irelevant.\n- Manipularea valorilor de citire, creșterea artificială a votului sau conturile de bot este strict interzisă.';

  @override
  String get contactUsTitle => 'Centru de contact și ajutor';

  @override
  String get contactUsContent =>
      'AI NEVOIE DE AJUTOR SAU AVEȚI ÎNTREBĂRI? SUNTEM AICI PENTRU VOI\n\n1. EMAIL OFICIAL DE SUPORT\nPentru asistență tehnică, întrebări despre cont, întrebări privind plata/portofel sau feedback general:\n- E-mail: hello@codexstories.com\n- Timp obișnuit de răspuns: în 24-48 de ore lucrătoare.\n\n2. SUPORT AUTOR & VERIFICARE\nDacă sunteți un scriitor și aplicați pentru starea insigna verificată, parteneriat cu venituri din abonament sau întrebări privind contractul:\n- Prefix de linie de subiect: [Suport autor] sau [Solicitare de verificare]\n- Trimiteți la: hello@codexstories.com\n\n3. COPYRIGHT ȘI DMCA OBSERVAȚII DE RETRACTARE\nDacă credeți că conținutul din Codex vă încalcă drepturile de autor, vă rugăm să furnizați:\n- Identificarea lucrării protejate prin drepturi de autor.\n- URL/Link-ul materialului care încalcă drepturile.\n- Dovada proprietății și informații de contact.\n- Trimiteți la: hello@codexstories.com cu subiectul [Notificare DMCA].\n\n4. SOCIAL & COMUNITATE\nUrmărește canalele noastre oficiale pentru actualizări ale platformei, concursuri de scris și provocări de lectură.';

  @override
  String get legalDisclosureFullContent =>
      'INFORMAȚII LEGALE, POLITICA DE MONETIZARE ȘI RENUNȚIA RESPONSABILITĂȚII\nUltima actualizare: 2026\n\n1. ECONOMIA MONEDELOR DIGITALE\n- Monedele achiziționate în Codex sunt bunuri virtuale în aplicație utilizate exclusiv pentru a debloca capitole premium, autori de bacșișuri și pentru a accesa conținut exclusiv.\n- Monedele virtuale nu au echivalent în numerar și nu pot fi rambursate sau transferate în afara platformei.\n\n2. CÂŞTIGURI ŞI RETRAGERE DE LA SCRIITOR\n- Scriitorii verificați care câștigă monede prin capitole blocate, permise de abonat și bacșișuri pot solicita plăți fiat prin Writer Wallet.\n- Solicitările de plată sunt supuse unor praguri minime de retragere, verificării standard de procesare și reglementărilor fiscale regionale.\n\n3. TAXĂ DE PLATFORMĂ ȘI COSTURI DE OPERARE\n- Codex păstrează o taxă standard de platformă pentru a acoperi infrastructura serverului, stocarea datelor în cloud, comisioanele procesatorului de plăți și întreținerea continuă a funcțiilor.\n\n4. DECLARE DE RESPONSABILITATE\n- Toate poveștile, comentariile și discuțiile generate de utilizatori reprezintă numai opiniile autorilor respectivi.\n- Codex nu garantează că serviciul va fi neîntrerupt sau fără erori, dar se străduiește pentru fiabilitate maximă și integritate a datelor.';

  @override
  String get webGuestBannerText =>
      'Vă rugăm să vă conectați pentru a citi povești și capitole despre Codex.';

  @override
  String get storyPricingSettings => 'Setări de prețuri pentru poveste';

  @override
  String get manageStory => 'Gestionează';

  @override
  String get notificationsSeoDesc => 'Centrul de notificări și feedback Codex.';

  @override
  String get notificationsSubtitle =>
      'Activitate despre poveștile tale, interacțiunile de citire și anunțurile comunității';

  @override
  String get markAllReadSuccess =>
      'Toate notificările au fost marcate ca citite.';

  @override
  String get supportAndFeedback => 'Suport și feedback';

  @override
  String get noNotificationsYet => 'Nicio notificare încă.';

  @override
  String get contactCodexTeam => 'Contactați echipa Codex';

  @override
  String get contactCodexTeamDesc =>
      'Împărtășiți-ne feedbackul, ideile de caracteristici sau problemele tehnice.';

  @override
  String get feedbackSentSuccess =>
      'Feedback-ul dvs. a fost trimis cu succes. Multumesc!';

  @override
  String get loginToViewNotifications =>
      'Conectați-vă pentru a vă vedea notificările';

  @override
  String get leaderboardSeoDesc =>
      'Clasament Codex: scriitori de top, lucrări în tendințe și cei mai activi cititori.';

  @override
  String get leaderboardSubtitle =>
      'Scriitori de top, lucrări în tendințe și cei mai activi cititori pe Codex';

  @override
  String get metricReads => 'Citeste';

  @override
  String get liste => 'Lista';

  @override
  String get alinti => 'citat';

  @override
  String get kategorilerVeKanallar => 'Categorii și canale';

  @override
  String get tartismaBaslatAciklama =>
      'Împărtășiți-vă gândurile cu comunitatea, puneți întrebări sau discutați teorii.';

  @override
  String get reklamKoduHtmlScript =>
      'Cod de anunț (HTML/Script/Google AdSense)';

  @override
  String get yayinlaKisaYol => 'pentru a publica rapid';

  @override
  String get gundemdekiKonular => 'Subiecte în tendințe';

  @override
  String get ilkTartismayiSenBaslat =>
      'Niciun subiect nu a fost deschis încă aici. Fii primul care începe o discuție!';

  @override
  String get etiketEkleHint =>
      'Adăugați etichete (de exemplu, #fantezie, #personaje)...';

  @override
  String get tartismaIcerigi => 'Conținutul discuției';

  @override
  String get hikayeBagla => 'Atașați povestea';

  @override
  String get reklamKoduHint =>
      'Inserați aici codul <script>...</script> sau <ins class=\'adsbygoogle\'>...</ins>';

  @override
  String get inceleDetay => 'Explorează';

  @override
  String get sohbetlerdeAra => 'Caută în chat-uri...';

  @override
  String get bannerBaslik => 'Titlul bannerului';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Permite plasări de anunțuri native și script pe site.';

  @override
  String get saatOnce => 'cu ore în urmă';

  @override
  String get lutfenBirBaslikGirin => 'Vă rugăm să introduceți un titlu';

  @override
  String get sponsorlu => 'Sponsorizat';

  @override
  String get sponsorluIcerik => 'Conținut sponsorizat';

  @override
  String get gorsel => 'Imagine';

  @override
  String get kanallardaAra => 'Cauta in canale...';

  @override
  String get sen => 'tu';

  @override
  String get tartismaBasariylaOlusturuldu => 'Discuția publicată cu succes!';

  @override
  String get oku => 'Citiți';

  @override
  String get tartismaIcerikHint =>
      'Care sunt gândurile tale? Scrie detalii aici...';

  @override
  String get hikayeSec => 'Selectați o poveste';

  @override
  String get tartismaBasligiHint =>
      'Scrieți un titlu convingător care rezumă subiectul principal...';

  @override
  String get sponsorluIcerikAciklama =>
      'Recomandări organizate și anunțuri ale editorilor pentru comunitatea noastră.';

  @override
  String get baglantiPanoyaKopyalandi => 'Link copiat în clipboard!';

  @override
  String get haftaninYazarlari => 'Scriitorii săptămânii';

  @override
  String get egik => 'cursiv';

  @override
  String get birHataOlustu => 'A apărut o eroare';

  @override
  String get teoriVeInceleme => 'Teorie și revizuire';

  @override
  String get yenile => 'Reîmprospătați';

  @override
  String get gorselEkle => 'Adăugați o imagine';

  @override
  String get ayarlarBasariylaKaydedildi =>
      'Setările au fost salvate cu succes!';

  @override
  String get lutfenBirIcerikGirin =>
      'Vă rugăm să introduceți conținutul discuției';

  @override
  String get yazarlarYukleniyor => 'Se încarcă scriitori...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Setări personalizate pentru sponsorizare/banner de promovare';

  @override
  String get sonucBulunamadi => 'Nu s-au găsit rezultate';

  @override
  String get ornekBannerAciklama =>
      'de ex.: Descoperă acum noua noastră serie fantasy!';

  @override
  String get yeniBirTartismaBaslat => 'Începeți o nouă discuție';

  @override
  String get iptal => 'Anulează';

  @override
  String get dakikaOnce => 'minute în urmă';

  @override
  String get mesajlar => 'Mesaje';

  @override
  String get toplulukKurallariKisa =>
      'Folosiți un limbaj respectuos, avertizați despre spoilere și respectați drepturile de autor.';

  @override
  String get ornekBannerBaslik => 'de ex.: Cartea recomandată a săptămânii';

  @override
  String get birKanalSecin => 'Selectați un canal';

  @override
  String get reklamAyarlariniKaydet => 'Salvați setările pentru anunțuri';

  @override
  String get bannerHedefBaglanti => 'Link țintă banner (URL)';

  @override
  String get kanallar => 'Canale';

  @override
  String get reklamlariEtkinlestir => 'Activați anunțurile';

  @override
  String get tartismaBasligi => 'Titlul discuției';

  @override
  String get kalin => 'Îndrăzneț';

  @override
  String get hikayeAraHint => 'Căutați titlul povestirii sau autorul...';

  @override
  String get bagliHikaye => 'Povestea atașată';

  @override
  String get yeniBirSohbetBaslatin =>
      'Căutați sau utilizați butonul de mesaj nou pentru a începe să discutați cu un cititor sau un scriitor.';

  @override
  String get tartismayiYayinla => 'Publicați discuția';

  @override
  String get profil => 'Profil';

  @override
  String get yazarlikTavsiyesi => 'Sfaturi de scriere';

  @override
  String get kod => 'Cod';

  @override
  String get reklamYonetimi => 'Gestionarea anunțurilor';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Împărtășiți-vă gândurile, teoriile sau întrebările comunității...';

  @override
  String get reklamYonetimiAciklama =>
      'Configurați spații publicitare și sponsorizate pe site.';

  @override
  String get toplulukKurallari => 'Regulile comunității';

  @override
  String get hikayeHakkinda => 'Despre Povestea';

  @override
  String get bannerAciklama => 'Descriere banner';

  @override
  String get bannerGorselUrl => 'Adresa URL a imaginii banner';

  @override
  String get direktMesajlar => 'Mesaje directe';

  @override
  String get kesfet => 'Explorează';

  @override
  String get birSohbetSecin => 'Selectați un chat';

  @override
  String get pulseSixtyLanguagesLiterature => 'Literatură în 60 de limbi';

  @override
  String get pulseAudioStoriesAndNarration => 'Povești audio și narațiuni';

  @override
  String get pulseInteractiveAndCoAuthored => 'Interactiv și multiautor';

  @override
  String get pulseWriterAndReaderClubs => 'Cluburi de scriitori și cititori';

  @override
  String get appleSignInAdminTitle => 'Conectare cu Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Afișați sau ascundeți opțiunea Conectare cu Apple pentru utilizatorii web și mobili.';

  @override
  String get secureAuthNote =>
      'Autentificare sigură și criptată • Confidențialitatea dvs. este protejată';

  @override
  String get kitapKulubu => 'Club de carte';

  @override
  String get yazarlikTavsiyeleri => 'Sfaturi pentru scriere';

  @override
  String get karakterAnalizi => 'Analiza personajelor';

  @override
  String get evrenTasarimi => 'Construcția lumii';

  @override
  String get sesliHikayeler => 'Povești audio';

  @override
  String get codexUyesi => 'Membru Codex';

  @override
  String get tartisma => 'Discuție';

  @override
  String get tumAkis => 'Toate fluxurile';

  @override
  String get populerVeTrend => 'Populare și în tendințe';

  @override
  String get benimBasliklarim => 'Subiectele mele';

  @override
  String get okur => 'Cititor';

  @override
  String get anladim => 'AM INTELES';

  @override
  String get baglantiyiKopyala => 'Copiază linkul';

  @override
  String get tartisBaglantiKopyalandi =>
      'Linkul discuției a fost copiat în clipboard!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Sigur doriți să ștergeți acest comentariu?';

  @override
  String get yorumuSil => 'Șterge comentariul';

  @override
  String get userProfileNotFoundDesc =>
      'Profilul de utilizator căutat nu există sau a fost șters.';

  @override
  String get accountDeleted => 'Cont șters';

  @override
  String get accountDeletedDesc =>
      'Acest utilizator și-a șters contul sau contul nu mai este activ.';

  @override
  String get yazaraAboneOl => 'Abonează-te la autor';

  @override
  String get jetonPaketleri => 'Pachete de monede';

  @override
  String get codyBaglantisiKopyalandi =>
      'Linkul Cody\'s a fost copiat în clipboard!';

  @override
  String get seckinIcerik => 'Conținut premium';

  @override
  String get yazarProfilineGit => 'MERGI LA PROFIL';

  @override
  String get kayitliKitaplar => 'Povești salvate';

  @override
  String get kutuphanemdeAraHint => 'Caută în bibliotecă (titlu, autor)...';

  @override
  String get sonEklenenler => 'Adăugate recent';

  @override
  String get sonOkunanlar => 'Citite recent';

  @override
  String get dilVeBolge => 'Limbă și regiune';

  @override
  String get gorselIipucu => 'Sfat imagine';

  @override
  String get galeriyiAc => 'Deschide galeria';

  @override
  String get versiyon => 'Versiune';

  @override
  String get bugunKatildin => 'Te-ai alăturat azi';

  @override
  String get bugunKatildi => 'S-a alăturat azi';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Nu aveți încă niciun abonament la autori.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Vă puteți abona la autorii preferați pentru a-i susține.';

  @override
  String get toplamAbonelik => 'Total abonamente';

  @override
  String get sizeOzelAvantajlar => 'Beneficiile tale exclusive:';

  @override
  String get bolumOkundu => 'cap. citite';

  @override
  String get kararSorusu => 'Întrebare de decizie';

  @override
  String get kararSorusuOrnek => 'de ex. Ar trebui Sarah să deschidă ușa?';

  @override
  String get henuzAbonenizBulunmuyor => 'Nu aveți încă abonați.';

  @override
  String get satinAlAction => 'CUMPĂRĂ';

  @override
  String get tumunuSatinAl => 'Cumpără toate capitolele';

  @override
  String get tumBolumleriTekSeferdeAc =>
      'Deblochează toate capitolele dintr-o dată';

  @override
  String get tumBolumlerAcildi => 'Toate capitolele au fost deblocate! 🎉';

  @override
  String get fiyatlandirmaGuncellendi =>
      'Prețurile au fost actualizate cu succes! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Setați prețurile pentru capitole și deblocare în bloc';

  @override
  String get yetersizBakiyeHata => 'Sold insuficient sau a apărut o eroare.';

  @override
  String get readAction => 'Citește';

  @override
  String get inceleAction => 'Vezi';

  @override
  String get yeniListeOlustur => 'Creează o listă nouă';

  @override
  String get koleksiyonOlusturuldu => 'Colecție creată!';

  @override
  String get listeyiSil => 'Șterge lista';

  @override
  String get listeSilindi => 'Lista a fost ștearsă.';

  @override
  String get inLibrary => 'În bibliotecă';

  @override
  String get addToLibrary => 'Adaugă în bibliotecă';

  @override
  String get harikaExclamation => 'Grozav!';

  @override
  String get abonelereSunulanAvantajlar => 'Beneficii pentru abonați:';

  @override
  String get toplamAbone => 'Total abonați';

  @override
  String get communityNewsHeadline => 'Pulsul comunității';

  @override
  String get communityLiveBadge => 'LIVE';

  @override
  String communityUserJoined(String name) {
    return '$name s-a alăturat Codex! Bun venit! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name și-a publicat prima carte: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name a distribuit o poveste nouă: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» este în tendințe acum! 🔥';
  }

  @override
  String get communityJustNow => 'Chiar acum';

  @override
  String get communityViewAction => 'Vezi';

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
  String get exploreSubtitle => 'Descoperă povești, universuri și autori';

  @override
  String get popularGenres => 'Genuri Populare';

  @override
  String get genresCountSuffix => 'Genuri';

  @override
  String get curatedBadge => 'Selecție';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'TENDINȚE';

  @override
  String get storyCountUnit => 'lucrări';

  @override
  String get codexOriginalBadge => 'CODEX ORIGINAL';

  @override
  String get newReleases => 'Noutăți';

  @override
  String get popularAuthors => 'Autori Populari';

  @override
  String get anonymousUser => 'Anonim';

  @override
  String get newBadge => 'NOU';

  @override
  String get chapterDecisionPoll =>
      'SONDAJ DE DECIZIE LA SFÂRȘITUL CAPITOLULUI';

  @override
  String get pollClosed => 'Încheiat';

  @override
  String pollSubtitleDesc(int count) {
    return 'Autorul poate modela următorul capitol pe baza voturilor • $count voturi';
  }

  @override
  String pollVoteCount(int count) {
    return '$count voturi';
  }

  @override
  String get endOfChapterPollTitle =>
      'Sondaj de decizie / predicție la sfârșitul capitolului';

  @override
  String get addEndOfChapterPoll => 'Adaugă sondaj la sfârșitul capitolului';

  @override
  String get endOfChapterPollDesc =>
      'Cititorii pot vota opțiunile poveștii la sfârșitul capitolului.';

  @override
  String get updateChapterAndPollDesc =>
      'Actualizează modificările și setările sondajului.';

  @override
  String get pollBadge => 'Sondaj';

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
