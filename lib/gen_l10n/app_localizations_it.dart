// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'Codice';

  @override
  String get codyTitle => 'Quello di Cody';

  @override
  String get codySubtitle => 'Trova nuove storie scorrendo';

  @override
  String get publish => 'Pubblica';

  @override
  String get selectStoryOptional => '1. Seleziona Storia (facoltativo)';

  @override
  String get noStoryNeeded =>
      'Non è necessario collegare il tuo post a una storia.';

  @override
  String get independentPost => 'Posta indipendente';

  @override
  String get selectColor => 'Seleziona Colore';

  @override
  String get sendMessage => 'Invia come messaggio';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nHo scoperto questo fantastico Cody sull\'app Codex! ✨\nScarica ora: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Crea Cody';

  @override
  String get livePreview => 'ANTEPRIMA DAL VIVO';

  @override
  String get quoteHint => 'Scrivi una citazione sorprendente qui...';

  @override
  String get gradientPresets => 'Preimpostazioni di gradiente';

  @override
  String get codySuccess => 'Cody aggiunto con successo! 🎉';

  @override
  String get codyEmpty => 'Nessun Cody ancora.';

  @override
  String get saved => 'Salvato';

  @override
  String get savedTeasersSubtitle => 'I tuoi post salvati';

  @override
  String get noSavedTeasers => 'Non hai ancora salvato nessun post.';

  @override
  String get readingList => 'MIA LISTA LETTURA';

  @override
  String get premiumMembership => 'Abbonamento Premium';

  @override
  String get premiumBenefit => 'Lettura e scrittura illimitate';

  @override
  String get readingHistory => 'Leggere la storia';

  @override
  String get coinStore => 'Negozio di monete';

  @override
  String get dayMode => 'Modalità giorno';

  @override
  String get nightMode => 'Modalità notturna';

  @override
  String get helpSupport => 'Aiuto e supporto';

  @override
  String get shareApp => 'Condividi l\'app';

  @override
  String get viewProfile => 'Vai al Profilo';

  @override
  String get shareAppText =>
      'Codex - Piattaforma di lettura e scrittura di storie\n\nScopri migliaia di storie, scrivi la tua!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Scopri';

  @override
  String get noDiscoverContent => 'Nessun contenuto da scoprire ancora.';

  @override
  String sharedTeaser(String title) {
    return 'Condiviso un codice: $title';
  }

  @override
  String sentTo(String name) {
    return 'Inviato a $name';
  }

  @override
  String get sendToFriend => 'Invia ad un amico';

  @override
  String get searchFriend => 'Cerca amici...';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Annulla';

  @override
  String get delete => 'Elimina';

  @override
  String error(String errorMessage) {
    return 'Errore: $errorMessage';
  }

  @override
  String get loading => 'Caricamento...';

  @override
  String get trendingStories => 'Storie di Tendenza 🔥';

  @override
  String get bestOfWeek => 'Il meglio della settimana';

  @override
  String get bestOfWeekDesc => 'Le più lette di questa settimana';

  @override
  String get hiddenGems => 'Gemme Nascoste';

  @override
  String get hiddenGemsDesc => 'Capolavori che aspettano di essere scoperti';

  @override
  String get shortAndSweet => 'Brevi e Intense';

  @override
  String get shortAndSweetDesc => 'Storie che puoi finire in una sola sessione';

  @override
  String get featuredCollections => 'Collezioni in Primo Piano';

  @override
  String get freshAuthors => 'NUOVI AUTORI 🌟';

  @override
  String get waitingToBeDiscovered => 'IN ATTESA DI SCOPERTA 💎';

  @override
  String get whatsYourMood => 'Qual è il tuo umore?';

  @override
  String get moodSad => 'Triste';

  @override
  String get moodExciting => 'Emozionante';

  @override
  String get moodRomantic => 'Romantico';

  @override
  String get moodScary => 'Spaventoso';

  @override
  String get moodRelaxing => 'Rilassante';

  @override
  String get moodMysterious => 'Misterioso';

  @override
  String get moodFunny => 'Divertente';

  @override
  String get processing => 'Elaborazione...';

  @override
  String get save => 'Salva';

  @override
  String get update => 'Aggiorna';

  @override
  String get add => 'Aggiungi';

  @override
  String get close => 'Chiudi';

  @override
  String get send => 'Invia';

  @override
  String get share => 'Condividi';

  @override
  String get message => 'Messaggio';

  @override
  String get linkCopied => 'Link copiato negli appunti';

  @override
  String get edit => 'Modifica';

  @override
  String get remove => 'Rimuovi';

  @override
  String get unknown => 'Sconosciuto';

  @override
  String get status => 'Stato';

  @override
  String get reject => 'Rifiuta';

  @override
  String get pay => 'Paga';

  @override
  String get price => 'Prezzo';

  @override
  String get yes => 'Sì';

  @override
  String get no => 'NO';

  @override
  String get all => 'Tutti';

  @override
  String loginFailed(String error) {
    return 'Accesso fallito: $error';
  }

  @override
  String generalError(String message) {
    return 'Errore Generale: $message';
  }

  @override
  String get googleUser => 'Utente Google';

  @override
  String get defaultBioReader => 'Ciao, sono un nuovo lettore!';

  @override
  String get defaultBioWriter => 'Ciao, sono un nuovo scrittore!';

  @override
  String get fillAllFields => 'Per favore, compila tutti i campi.';

  @override
  String get ageRestrictionError =>
      'Devi avere almeno 13 anni per usare l\'app.';

  @override
  String get unknownError => 'Si è verificato un errore, riprova.';

  @override
  String get login => 'Accedi';

  @override
  String get signup => 'Registrati';

  @override
  String get email => 'E-mail';

  @override
  String get invalidEmail => 'Hai inserito un indirizzo e-mail non valido.';

  @override
  String get username => 'Nome utente';

  @override
  String get usernameHint => 'Es: topo_di_biblioteca';

  @override
  String get usernameLengthError => 'Almeno 4 caratteri.';

  @override
  String get usernameSpaceError => 'Non può contenere spazi.';

  @override
  String get password => 'Password';

  @override
  String get passwordLengthError => 'Almeno 6 caratteri.';

  @override
  String get gender => 'Genere';

  @override
  String get female => 'Donna';

  @override
  String get male => 'Uomo';

  @override
  String get preferNotToSay => 'Preferisco non dirlo';

  @override
  String get birthDate => 'Data di nascita';

  @override
  String get select => 'Seleziona';

  @override
  String get or => 'oppure';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Non hai un account? Registrati';

  @override
  String get haveAccountLogin => 'Hai già un account? Accedi';

  @override
  String get oneLastStep => 'Manca solo un ultimo passaggio! 🎉';

  @override
  String get completeInfoToContinue =>
      'Completa le tue informazioni per continuare.';

  @override
  String get chooseUsername => 'Scegli un nome utente';

  @override
  String get completeRegistration => 'Completa Registrazione';

  @override
  String get loginNeededTitle => 'Accesso richiesto';

  @override
  String get loginNeededSubtitle =>
      'È necessario effettuare l\'accesso per eseguire questa azione.';

  @override
  String get signInWithGoogle => 'Accedi con Google';

  @override
  String get signInWithApple => 'Accedi con Apple';

  @override
  String get otherLoginOptions => 'Altre opzioni di accesso';

  @override
  String get writerPortal => 'Portale Scrittori';

  @override
  String get continuingStories => 'IN CORSO';

  @override
  String get completedStories => 'COMPLETATE';

  @override
  String get saving => 'SALVATAGGIO...';

  @override
  String get storyPublished => 'STORIA PUBBLICATA!';

  @override
  String get draftCreated => 'BOZZA CREATA!';

  @override
  String get writeNewStory => 'SCRIVI UNA NUOVA STORIA';

  @override
  String get noCompletedStories => 'Nessuna storia completata trovata.';

  @override
  String get noStoriesYet => 'Ancora nessuna storia.';

  @override
  String get untitled => 'Senza titolo';

  @override
  String get draft => 'Bozza';

  @override
  String get createNewStory => 'Crea Nuova Storia';

  @override
  String get create => 'Crea';

  @override
  String get selectCover => 'SCEGLI COPERTINA';

  @override
  String get storyTitleLabel => 'TITOLO STORIA (ARGOMENTO)';

  @override
  String get categoriesLabel => 'CATEGORIE (SOLO 1 SCELTA)';

  @override
  String get selectCategory => 'SELEZIONA UNA CATEGORIA';

  @override
  String get selectCategorySingle => 'SCEGLI CATEGORIA (SOLO 1)';

  @override
  String get heroes => 'PROTAGONISTI';

  @override
  String get addCharacterName => 'AGGIUNGI NOME PERSONAGGIO';

  @override
  String get targetAudience => 'PUBBLICO TARGET';

  @override
  String get adultLabel => 'ADULTI (+18)';

  @override
  String get descriptionIntro => 'DESCRIZIONE / INTRO';

  @override
  String get writeIntroWithAI => 'Scrivi Intro con IA';

  @override
  String get summaryHint =>
      'Scrivi un\'intro o un riassunto che colpisca i lettori...';

  @override
  String get addTagHint => 'Aggiungi Tag (con Enter)';

  @override
  String get copyrights => 'COPYRIGHT';

  @override
  String get copyrightType => 'TIPO DI COPYRIGHT';

  @override
  String get allRightsReserved => 'Tutti i Diritti Riservati';

  @override
  String get allRightsReservedDesc =>
      'L\'autore possiede tutti i diritti su quest\'opera. Nessuna parte di esso può essere riprodotta senza autorizzazione.';

  @override
  String get publicDomain => 'Dominio pubblico';

  @override
  String get publicDomainDesc =>
      'Quest\'opera è esente da restrizioni sul copyright. Chiunque può usarlo, modificarlo e distribuirlo.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (attribuzione)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Altri possono condividere e adattare questo lavoro purché diano il giusto credito all\'autore.';

  @override
  String get creativeCommonsNonCommercial =>
      'Creative Commons (non commerciale)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Altri possono condividere e adattare quest\'opera solo per scopi non commerciali, previo credito.';

  @override
  String get copyrightAccept =>
      'Ho letto le regole del copyright e accetto che la mia storia sia originale.';

  @override
  String get aiRequirementWarning =>
      'Per l\'IA inserisci Titolo, Categoria e almeno un Personaggio.';

  @override
  String get aiGenerating => 'L\'IA sta scrivendo l\'introduzione... 🤖';

  @override
  String get introCreated => 'Introduzione creata! ✨';

  @override
  String get aiNoResponse => 'L\'IA non ha risposto.';

  @override
  String get draftManagement => 'GESTIONE BOZZE';

  @override
  String get published => 'PUBBLICATO';

  @override
  String get completed => 'COMPLETATO';

  @override
  String get storyCompletedMsg =>
      'La storia sarà contrassegnata come COMPLETATA.\nQuesto indica che la storia è finita e non ci saranno nuovi capitoli.\n\nLa storia verrà spostata nella scheda \'Completate\'.';

  @override
  String get storyContinuingMsg =>
      'La storia sarà contrassegnata di nuovo come IN CORSO e spostata nella scheda \'In Corso\'.';

  @override
  String get completeStoryQuestion => 'Completa Storia?';

  @override
  String get continueStoryQuestion => 'Continua?';

  @override
  String get storyCompletedSuccess => 'Storia completata! 🎉';

  @override
  String get storyReactivated => 'Storia riattivata.';

  @override
  String get editStoryDetails => 'MODIFICA DETTAGLI STORIA';

  @override
  String get isStoryPaidQuestion => 'Questa storia sarà a pagamento?';

  @override
  String get publishing => 'Pubblicazione in corso...';

  @override
  String get storyPublishedSuccess => 'Storia Pubblicata!';

  @override
  String get chapterUpdated => 'Capitolo aggiornato!';

  @override
  String get chapterAdded => 'Capitolo Aggiunto';

  @override
  String get wordCountBonus => '🌟 1000+ parole! Punti guadagnati.';

  @override
  String get chapterDeleted => 'Capitolo eliminato.';

  @override
  String get deleteStoryQuestion => 'ELIMINA STORIA?';

  @override
  String get deleteStoryWarning =>
      'Questa operazione non può essere annullata.\n\n- La storia verrà eliminata dal database.\n- Tutti i capitoli verranno eliminati.\n- Verrà rimossa dalla libreria dei lettori.\n\nSei sicuro?';

  @override
  String get yesDelete => 'SÌ, ELIMINA';

  @override
  String get generalStats => 'STATISTICHE GENERALI';

  @override
  String get totalWords => 'TOTALE PAROLE';

  @override
  String get totalComments => 'TOTALE COMMENTI';

  @override
  String get totalLikes => 'TOTALE LIKE';

  @override
  String get readDuration => 'TEMPO DI LETTURA';

  @override
  String get chapterInteractionAnalysis => 'ANALISI INTERAZIONE CAPITOLI';

  @override
  String get mostRatedChapter => 'CAPITOLO CON PIÙ VALUTAZIONI';

  @override
  String get mostCommentedChapter => 'CAPITOLO CON PIÙ COMMENTI';

  @override
  String get scopeAnalysis => 'ANALISI AMPIEZZA';

  @override
  String get longestChapter => 'CAPITOLO PIÙ LUNGO';

  @override
  String get shortestChapter => 'CAPITOLO PIÙ CORTO';

  @override
  String get noData => 'Nessun dato';

  @override
  String get noChaptersAdded => 'ANCORA NESSUN CAPITOLO AGGIUNTO.';

  @override
  String get scheduled => 'PROGRAMMATO';

  @override
  String get publishToAddChapters =>
      'PUBBLICA PRIMA LA STORIA PER AGGIUNGERE CAPITOLI.';

  @override
  String get writeNewChapter => 'SCRIVI NUOVO CAPITOLO';

  @override
  String get untitledChapter => 'Capitolo senza titolo';

  @override
  String get editorLoadError => 'Errore caricamento editor';

  @override
  String get chapterUpper => 'CAPITOLO';

  @override
  String get aiWriterAssistant => '✨ Assistente Scrittura IA';

  @override
  String get continueStory => 'Continua la Storia';

  @override
  String get aiContinueDesc =>
      'Scrive analizzando anche i capitoli precedenti.';

  @override
  String get createDraftScene => 'Crea Bozza / Scena';

  @override
  String get aiDraftDesc =>
      'Fai scrivere una scena fornendo argomento e personaggi.';

  @override
  String get fixGrammar => 'Correggi Grammatica ed Esposizione';

  @override
  String get aiFixDesc => 'Modifica il testo esistente.';

  @override
  String get sceneCreator => 'Creatore di Scene';

  @override
  String get sceneTopic => 'Argomento della Scena / Evento';

  @override
  String get sceneTopicHint => 'Es: Ahmet trova un vecchio baule...';

  @override
  String get sceneCharacters => 'Personaggi nella Scena';

  @override
  String get sceneCharactersHint => 'Es: Ahmet, Ayşe...';

  @override
  String get aiReadingHistory =>
      'Lettura capitoli precedenti e prosecuzione in corso... 📖';

  @override
  String get storyContinued => 'Storia continuata! ✨';

  @override
  String get turkish => 'Turco';

  @override
  String get english => 'Inglese';

  @override
  String get russian => 'Russo';

  @override
  String get german => 'Tedesco';

  @override
  String get french => 'Francese';

  @override
  String get spanish => 'Spagnolo';

  @override
  String get italian => 'Italiano';

  @override
  String get aiThinking => 'L\'IA sta pensando... 🤖';

  @override
  String get added => 'Aggiunto';

  @override
  String get aiResults => 'Risultati IA';

  @override
  String get publishingOptions => 'Opzioni di Pubblicazione';

  @override
  String get publishNow => 'Pubblica Ora';

  @override
  String get publishNowDesc =>
      'Il capitolo sarà immediatamente visibile ai lettori.';

  @override
  String get schedulePublish => 'Programma Pubblicazione';

  @override
  String get schedulePublishDesc => 'Seleziona data e ora scorrendo.';

  @override
  String get selectDate => 'Seleziona Data';

  @override
  String get deleteChapter => 'Elimina Capitolo';

  @override
  String get deleteChapterConfirm =>
      'Questo capitolo verrà eliminato definitivamente. Sei sicuro?';

  @override
  String get draftSaved => 'Bozza salvata.';

  @override
  String get editChapter => 'Modifica Capitolo';

  @override
  String get newChapter => 'Nuovo Capitolo';

  @override
  String get chapterTitleLabel => 'Titolo del Capitolo';

  @override
  String wordCount(int count) {
    return 'Conteggio parole: $count';
  }

  @override
  String get attention => 'ATTENZIONE!';

  @override
  String get seederWarning =>
      'Questa operazione aggiungerà 50 utenti e centinaia di storie al database. Continuare?';

  @override
  String get seederSuccess => 'Dati di test creati con successo!';

  @override
  String get fixingData => 'Riparazione dati... Attendere prego.';

  @override
  String get dataFixed =>
      'Dati riparati con successo! Ora puoi effettuare ricerche.';

  @override
  String get logoUpdated => 'LOGO AGGIORNATO!';

  @override
  String get logoReset => 'LOGO RIPRISTINATO AL PREDEFINITO.';

  @override
  String get paymentSuccess => 'PAGAMENTO EFFETTUATO CON SUCCESSO.';

  @override
  String get requestRejected => 'RICHIESTA RIFIUTATA';

  @override
  String get userVerified => 'UTENTE VERIFICATO! SPUNTA BLU ASSEGNATA.';

  @override
  String get featuredLimitError =>
      'PUOI METTERE AL MASSIMO 5 LIBRI IN VETRINA.';

  @override
  String get addedToFeatured => 'LIBRO AGGIUNTO IN VETRINA!';

  @override
  String get removedFromFeatured => 'LIBRO RIMOSSO DALLA VETRINA!';

  @override
  String get addNewPackage => 'AGGIUNGI NUOVO PACCHETTO';

  @override
  String get editPackage => 'MODIFICA PACCHETTO';

  @override
  String get coinAmountHint => 'QUANTITÀ COIN (ES: 100)';

  @override
  String get priceHint => 'PREZZO (TL) (ES: 39.99)';

  @override
  String get deleteConfirmation => 'Conferma Eliminazione';

  @override
  String get packageDeleteWarning =>
      'QUESTO PACCHETTO VERRÀ RIMOSSO DALLO STORE.';

  @override
  String get adminPanel => 'PANNELLO AMMINISTRATORE';

  @override
  String get dashboard => 'RIEPILOGO';

  @override
  String get sales => 'VENDITE';

  @override
  String get payments => 'PAGAMENTI';

  @override
  String get approvals => 'APPROVAZIONI';

  @override
  String get store => 'NEGOZIO';

  @override
  String get showcase => 'VETRINA';

  @override
  String get settings => 'IMPOSTAZIONI';

  @override
  String get generalStatus => 'STATO GENERALE';

  @override
  String get totalRevenue => 'ENTRATE TOTALI';

  @override
  String get totalExpense => 'USCITE TOTALI';

  @override
  String get netProfit => 'PROFITTO NETTO (CASSA)';

  @override
  String get totalSales => 'VENDITE TOTALI';

  @override
  String get paidRequests => 'RICHIESTE PAGATE';

  @override
  String get databaseTools => 'STRUMENTI DATABASE';

  @override
  String get createTestData => 'CREA DATI DI TEST (50 UTENTI)';

  @override
  String get fixData => 'RIPARA DATI ESISTENTI (Aggiungi Keywords)';

  @override
  String get searchNameOrEmail => 'CERCA NOME O E-MAIL';

  @override
  String get noRecordFound => 'NESSUN RECORD TROVATO.';

  @override
  String get noRequests => 'NESSUNA RICHIESTA.';

  @override
  String get noPendingRequests => 'NESSUNA RICHIESTA IN ATTESA.';

  @override
  String get noEmail => 'NESSUNA E-MAIL';

  @override
  String get noPackagesAdd => 'NESSUN PACCHETTO. AGGIUNGI (+)';

  @override
  String get codexCoin => 'MONETA DEL CODICE';

  @override
  String get searchBookTitle => 'CERCA TITOLO LIBRO...';

  @override
  String get bookNotFound => 'LIBRO NON TROVATO.';

  @override
  String showcaseNumber(int number) {
    return 'Numero Vetrina: $number';
  }

  @override
  String get addToShowcase => 'METTI IN VETRINA';

  @override
  String get full5of5 => 'PIENO (5/5)';

  @override
  String get appearanceLogo => 'ASPETTO & LOGO';

  @override
  String get currentLogo => 'LOGO ATTUALE';

  @override
  String get uploadLogo => 'CARICA LOGO';

  @override
  String get resetToDefault => 'RIPRISTINA PREDEFINITO';

  @override
  String logoSize(int size) {
    return 'DIMENSIONE LOGO: ${size}px';
  }

  @override
  String get themeColors => 'COLORI TEMA';

  @override
  String get primaryColor => 'COLORE PRINCIPALE';

  @override
  String get backgroundColor => 'COLORE SFONDO';

  @override
  String get pickColor => 'SCEGLI COLORE';

  @override
  String get editorsChoice => 'SCELTA DELL\'EDITOR';

  @override
  String get readNow => 'LEGGI ORA';

  @override
  String get storiesOfTheDay => 'STORIE DEL GIORNO 📅';

  @override
  String get completedStoriesSection => 'STORIE COMPLETATE ✅';

  @override
  String get codexPicks => 'CODEX HA SCELTO PER TE ✨';

  @override
  String get immersiveStories => 'NON RIUSCIRAI A SMETTERE DI LEGGERE 😲';

  @override
  String get codexOriginals => 'ORIGINALI DEL CODICE';

  @override
  String get popularTrend => 'POPOLARI & TREND';

  @override
  String get browseCategories => 'SFOGLIA CATEGORIE';

  @override
  String get homeTab => 'HOME';

  @override
  String get exploreTab => 'SCOPRI';

  @override
  String get writeTab => 'SCRIVI';

  @override
  String get libraryTab => 'LIBRERIA';

  @override
  String get profileTab => 'PROFILO';

  @override
  String get codexAiEnabled => 'CODEX AI ABILITATO';

  @override
  String get aiRequirementTitle => '💡 Requisiti di Sistema';

  @override
  String get aiRequirementBody =>
      'Codex AI è un\'intelligenza ad alte prestazioni che consente l\'interazione in tempo reale con i personaggi della storia. Per la migliore esperienza, consigliamo le seguenti specifiche:';

  @override
  String get aiWarningRisk =>
      '⚠️ Avvertenza: I dispositivi al di sotto dei requisiti possono subire rallentamenti o arresti anomali.';

  @override
  String get aiMinRam => '• Minimo 4GB RAM (6GB+ consigliati)';

  @override
  String get aiGpuRequired => '• GPU con supporto OpenCL';

  @override
  String get startAiChat => 'Avvia Chat AI';

  @override
  String get writersOfWeek => 'SCRITTORI DELLA SETTIMANA';

  @override
  String get mostActive => 'I PIÙ ATTIVI';

  @override
  String get continueReading => 'CONTINUA A LEGGERE';

  @override
  String get whereYouLeftOff => 'Dove avevi lasciato';

  @override
  String get noStories => 'Ancora nessuna storia.';

  @override
  String get writersFlow => 'Feed Scrittori della Settimana';

  @override
  String get storyDownloading => 'Scaricamento Storia...';

  @override
  String get downloadComplete => 'Download completato!';

  @override
  String get deleteConfirmationTitle => 'Eliminare?';

  @override
  String get deleteConfirmationBody =>
      'Questa storia verrà rimossa dal dispositivo e non potrà essere letta offline.';

  @override
  String get downloadsDeleted => 'Download eliminati.';

  @override
  String get addedToLibrary => 'Aggiunta alla Libreria!';

  @override
  String get removedFromLibrary => 'Rimossa dalla Libreria.';

  @override
  String get offlineWarning =>
      'Nessuna connessione internet e storia non scaricata.';

  @override
  String get offlineSelectChapter =>
      'Modalità Offline: Seleziona un capitolo dalla lista.';

  @override
  String get noChapters => 'Ancora nessun capitolo.';

  @override
  String get chapter => 'Capitolo';

  @override
  String get chapters => 'Capitoli';

  @override
  String get chapterNotDownloaded => 'Questo capitolo non è stato scaricato!';

  @override
  String get lockedChapter => 'Capitolo Bloccato';

  @override
  String get lockedContentWarning =>
      'Questo capitolo è un contenuto Codex Original. Devi sbloccarlo per leggerlo.';

  @override
  String get unlock => 'Sblocca';

  @override
  String get unlockCost => 'Costo: 5 Coin';

  @override
  String get chapterUnlockedEnjoy => 'Sbloccato! Buona lettura.';

  @override
  String get insufficientCoins => 'Coin Insufficienti';

  @override
  String get insufficientCoinsBody =>
      'Saldo insufficiente nel tuo portafoglio. Vuoi andare al negozio?';

  @override
  String get goToStore => 'Vai allo Store';

  @override
  String get tipSent => 'Mancia Inviata!';

  @override
  String get supportAuthor => 'Sostieni l\'Autore';

  @override
  String get supportAuthorBody =>
      'Se ti è piaciuta questa storia, puoi ringraziare l\'autore inviando dei Coin.';

  @override
  String get likes => 'Like';

  @override
  String get comments => 'Commenti';

  @override
  String get views => 'Visualizzazioni';

  @override
  String get readingTime => 'Tempo di lettura';

  @override
  String get offlineMode => 'Modalità Offline';

  @override
  String get storyDownloadedOfflineMsg =>
      'Questa storia è stata scaricata. Puoi iniziare a leggere.';

  @override
  String get deleteOfflineData => 'Elimina Storia (Dati Offline)';

  @override
  String get noInternetOrStoryNotFound =>
      'Nessuna connessione o storia non trovata.';

  @override
  String get author => 'Autore';

  @override
  String get noSummary => 'Nessun riassunto.';

  @override
  String get summary => 'Descrizione';

  @override
  String get characters => 'Protagonisti';

  @override
  String get adultWarning => 'ADULTI (+18)';

  @override
  String get general => 'Generale';

  @override
  String get copyrightUnknown => 'Copyright non specificato';

  @override
  String get startReading => 'Inizia a leggere';

  @override
  String get youMayAlsoLike => 'Potrebbero piacerti anche';

  @override
  String get cost5Coins => 'Costo: 5 Coin';

  @override
  String get chapterUnlockedMsg => 'Sbloccato! Buona lettura.';

  @override
  String get tipSentMsg => 'Mancia Inviata!';

  @override
  String get downloadCompleteMsg => 'Download Completato!';

  @override
  String get insufficientBalance => 'SALDO INSUFFICIENTE';

  @override
  String get tipSentSuccess => 'MANCIA INVIATA! 🎉';

  @override
  String get chapterLockedTitle => 'Questo Capitolo è Bloccato';

  @override
  String get chapterLockedDesc =>
      'Devi sbloccare questo capitolo della serie Codex Original per leggerlo.';

  @override
  String get unlockWith5Coins => 'Sblocca con 5 Coin';

  @override
  String get addInlineComment => 'Aggiungi Commento in Linea';

  @override
  String get commentedText => 'Testo Commentato:';

  @override
  String get yourComment => 'Il tuo commento:';

  @override
  String get writeYourOpinion => 'Scrivi la tua opinione...';

  @override
  String get saveComment => 'Salva Commento';

  @override
  String get inlineCommentSaved => 'Il tuo commento in linea è stato salvato!';

  @override
  String get chapterComments => 'Commenti del Capitolo';

  @override
  String get inlineComments => 'Commenti in Linea';

  @override
  String get beFirstToComment => 'Sii il primo a commentare!';

  @override
  String get noInlineComments =>
      'Ancora nessun commento in linea. Seleziona il testo e premi il pulsante commenta per aggiungerne uno!';

  @override
  String get writeChapterComment => 'Scrivi il tuo commento al capitolo...';

  @override
  String get commentSent => 'Commento inviato!';

  @override
  String get appearanceSettings => 'Impostazioni Aspetto';

  @override
  String get theme => 'tema';

  @override
  String get dayTheme => 'Giorno';

  @override
  String get sepiaTheme => 'Seppia';

  @override
  String get nightTheme => 'Notte';

  @override
  String get fontSize => 'Dimensione Carattere';

  @override
  String get fontType => 'Tipo Carattere';

  @override
  String get defaultFont => 'Predefinito';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Monospazio';

  @override
  String get supportWriterTitle => 'SOSTIENI LO SCRITTORE 🎁';

  @override
  String get supportWriterDesc =>
      'Puoi ringraziare l\'autore inviando dei coin.';

  @override
  String get editProfile => 'MODIFICA PROFILO';

  @override
  String get setProfilePic => 'Imposta Foto Profilo';

  @override
  String get setCoverPic => 'Imposta Foto Copertina';

  @override
  String get usernameError =>
      'Il nome utente deve avere almeno 4 caratteri e non contenere spazi.';

  @override
  String get basicInfo => 'Informazioni di Base';

  @override
  String get displayName => 'Nome Visualizzato';

  @override
  String get usernameLabel => 'Nome utente';

  @override
  String get bioLabel => 'Biografia';

  @override
  String get details => 'Dettagli';

  @override
  String get location => 'Luogo';

  @override
  String get birthDateLabel => 'Data di nascita';

  @override
  String get writingStyle => 'Stile di Scrittura';

  @override
  String get website => 'Sito Web';

  @override
  String get favGenre => 'Generi Preferiti';

  @override
  String get updateFullStory => 'AGGIORNA TUTTA LA STORIA';

  @override
  String get updated => 'Aggiornato!';

  @override
  String get writerWallet => 'Portafoglio Scrittore 💰';

  @override
  String get pleaseLogin => 'Per favore, accedi.';

  @override
  String get walletNotFound => 'Dati portafoglio non trovati.';

  @override
  String get activateWallet => 'Attiva Portafoglio';

  @override
  String get totalEarnings => 'Guadagni Totali';

  @override
  String get earned => 'Guadagnati';

  @override
  String get commission => 'Commissione';

  @override
  String get net => 'Netto';

  @override
  String get withdrawMoney => 'Preleva Denaro';

  @override
  String get lastTransactions => 'Ultime Transazioni';

  @override
  String get noTransactions => 'Ancora nessuna transazione.';

  @override
  String get boughtChapter => 'ha acquistato un capitolo';

  @override
  String get withdrawalRequest => 'Richiesta di Prelievo';

  @override
  String withdrawableAmount(double amount) {
    return 'Importo prelevabile: $amount ₺';
  }

  @override
  String get fullName => 'Nome e Cognome';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Importo (TL)';

  @override
  String get submitRequest => 'Invia Richiesta';

  @override
  String get requestReceived => 'Richiesta di prelievo ricevuta!';

  @override
  String get newFollower => 'Nuovo Follower 🎉';

  @override
  String get startedFollowingYou => 'ha iniziato a seguirti!';

  @override
  String get unfollow => 'NON SEGUIRE PIÙ';

  @override
  String get follow => 'SEGUI';

  @override
  String get weeklyRank => 'CLASSIFICA SETTIMANALE';

  @override
  String youAreRanked(int rank) {
    return 'SEI IN POSIZIONE #$rank';
  }

  @override
  String get readingStats => 'STATISTICHE DI LETTURA';

  @override
  String get words => 'PAROLE';

  @override
  String get books => 'LIBRI';

  @override
  String get points => 'PUNTI';

  @override
  String get streak => 'SERIE';

  @override
  String get badgeCollection => 'COLLEZIONE BADGE';

  @override
  String get favGenres => 'GENERI PREFERITI';

  @override
  String get viewTable => 'VEDI TABELLA';

  @override
  String get stories => 'STORIE';

  @override
  String get boards => 'BACHECHE';

  @override
  String get achievements => 'OBIETTIVI';

  @override
  String get about => 'INFO';

  @override
  String get addNewPhoto => 'AGGIUNGI NUOVA FOTO';

  @override
  String get uploading => 'Caricamento...';

  @override
  String get boardEmpty => 'BACHECA VUOTA';

  @override
  String get sharePhoto => 'CONDIVIDI FOTO';

  @override
  String get writeDescription => 'Scrivi una descrizione...';

  @override
  String get fastUploadStarted => 'Caricamento rapido avviato...';

  @override
  String get success => 'RIUSCITO!';

  @override
  String get deletePhotoWarning =>
      'Questa foto verrà eliminata definitivamente dalla tua bacheca.';

  @override
  String get photoDeleted => 'Foto eliminata.';

  @override
  String get wordHunter => 'CACCIATORE DI PAROLE';

  @override
  String get chapterBeast => 'BESTIA DEI CAPITOLI';

  @override
  String get masterWriter => 'MAESTRO SCRITTORE';

  @override
  String get wordWizard => 'MAGO DELLE PAROLE';

  @override
  String get commentator => 'COMMENTATORE';

  @override
  String get critic => 'CRITICO';

  @override
  String get phenomenon => 'FENOMENO';

  @override
  String get explorer => 'ESPLORATORE';

  @override
  String get streakCatcher => 'CACCIATORE DI SERIE';

  @override
  String get librarian => 'BIBLIOTECARIO';

  @override
  String noStoriesInCat(String category) {
    return 'Nessuna storia nella categoria \'$category\'.';
  }

  @override
  String get messages => 'Messaggi';

  @override
  String get noMessagesYet => 'Ancora nessun messaggio.';

  @override
  String get searchUser => 'Cerca utente...';

  @override
  String get userNotFound => 'Utente non trovato';

  @override
  String get noChatHistory => 'Ancora nessun messaggio. Di\' ciao! 👋';

  @override
  String get photoMessage => '📷 Foto';

  @override
  String get writeMessage => 'Scrivi messaggio...';

  @override
  String get rooms => 'Stanze';

  @override
  String get pinnedMessages => 'Messaggi Fissati';

  @override
  String slowModeHint(int count) {
    return 'Modalità lenta (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Invia messaggio nella stanza # $roomName';
  }

  @override
  String get searchMessagesHint => 'Cerca nei messaggi...';

  @override
  String get channelType => 'Tipo Canale';

  @override
  String get generalChannel => 'generale';

  @override
  String get announcementChannel => 'Annunci (Solo amministratori)';

  @override
  String get onlyAdminsCanPost =>
      'In questo canale possono postare solo gli amministratori.';

  @override
  String get channelName => 'Nome Canale';

  @override
  String get readingBuddy => 'Compagno di Lettura';

  @override
  String get matchModeClosed => 'Modalità Match Disattivata';

  @override
  String get matchModeDesc =>
      'Attivando il sistema di match, puoi conoscere persone che leggono i tuoi stessi libri.\n\nLe tue foto e i tuoi interessi appariranno sulla tua scheda.';

  @override
  String get startMatching => 'Inizia Match';

  @override
  String get whoAreYouLookingFor => 'Chi stai cercando?';

  @override
  String get everyone => 'Tutti';

  @override
  String get matchFound => '🔥 MATCH!';

  @override
  String matchedWith(String name) {
    return 'Hai fatto match con $name!';
  }

  @override
  String get startChattingDesc =>
      'Puoi iniziare a parlare nella schermata delle chat.';

  @override
  String get keepSwiping => 'Continua a Scorrere';

  @override
  String get writeMessageBtn => 'Scrivi Messaggio';

  @override
  String get noOneLeft =>
      'Nessun altro utente disponibile per il match al momento.';

  @override
  String noOneInCat(String category) {
    return 'Nessuno trovato nella categoria $category.';
  }

  @override
  String get resetHistoryRetry => 'Resetta Cronologia e Riprova';

  @override
  String get sameBookReason => 'Legge lo stesso libro 📖';

  @override
  String get commonInterestsReason => 'Interessi Comuni 🎭';

  @override
  String get discoverNewReason => 'Scopri qualcuno di nuovo 👋';

  @override
  String get myLibrary => 'MIA LIBRERIA';

  @override
  String get downloads => 'DOWNLOAD';

  @override
  String get libraryEmpty =>
      'La tua libreria è vuota.\nAggiungi nuove storie da \'Scopri\'!';

  @override
  String get downloadsEmpty =>
      'Nessuna storia scaricata.\nPuoi scaricarle dai dettagli della storia.';

  @override
  String get deletingAllNotifications =>
      'Eliminazione di tutte le notifiche...';

  @override
  String get noNotificationsToDelete => 'Nessuna notifica da eliminare.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count notifiche eliminate con successo.';
  }

  @override
  String deleteError(String error) {
    return 'Errore durante l\'eliminazione: $error';
  }

  @override
  String get notifications => 'Notifiche';

  @override
  String get deleteAllConfirm => 'Elimina Tutto';

  @override
  String get deleteAllWarning =>
      'Sei sicuro di voler eliminare tutte le notifiche?';

  @override
  String get profileInfoMissing =>
      'Informazioni profilo mancanti. Errore registrazione notifica.';

  @override
  String get noNotifications => 'Ancora nessuna notifica.';

  @override
  String get newChapterPrefix => 'Nuovo Capitolo: ';

  @override
  String get newInlineCommentTitle => 'Nuovo Commento in Linea 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name ha commentato la tua selezione.';
  }

  @override
  String get deleteAccountWarning =>
      'Puoi recuperare il tuo account se accedi di nuovo entro 30 giorni.\nDopo 30 giorni, tutti i tuoi dati saranno ELIMINATI PERMANENTEMENTE.';

  @override
  String get continueBtn => 'CONTINUA';

  @override
  String get securityCheck => 'CONTROLLO SICUREZZA';

  @override
  String get enterPasswordConfirm =>
      'Inserisci la password per confermare l\'operazione.';

  @override
  String get verificationRequest => 'RICHIESTA VERIFICA';

  @override
  String get verificationRequestDesc =>
      'Confermi che il tuo account è originale e di rilievo?\n\nInviando la richiesta, verrà creato un ticket nel Pannello Amministratore.';

  @override
  String get submitApplication => 'INVIA DOMANDA';

  @override
  String get applicationSent => 'Domanda inviata con successo!';

  @override
  String get verifiedAccount => 'ACCOUNT VERIFICATO';

  @override
  String get applicationUnderReview => 'DOMANDA IN ESAME';

  @override
  String get requestVerification => 'RICHIEDI VERIFICA';

  @override
  String get account => 'ACCOUNT';

  @override
  String get logout => 'ESCI';

  @override
  String get codexStore => 'Negozio del Codice 💎';

  @override
  String get webPaymentNotSupported =>
      'Pagamento non supportato nella versione Web';

  @override
  String get useMobileForCoins =>
      'Per acquistare Coin o guardare annunci, per favore\nusa la nostra app mobile.';

  @override
  String get paymentFailed => 'Pagamento fallito.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Successo! $amount Coin caricati.';
  }

  @override
  String get freeCoin => 'Coin Gratis';

  @override
  String get watchAdEarnCoin => 'Guarda un annuncio, guadagna 1 Coin!';

  @override
  String get watch => 'GUARDA';

  @override
  String get googlePlayPackages => 'Pacchetti Google Play';

  @override
  String get appStorePackages => 'Pacchetti App Store';

  @override
  String get productNotFound => 'Prodotto non trovato.';

  @override
  String get storeConnectionFailed => 'Connessione allo store fallita.';

  @override
  String get leaderboard => 'Classifica 🏆';

  @override
  String get metricWord => 'Parole';

  @override
  String get metricRating => 'Valutazione';

  @override
  String get metricFollower => 'Seguace';

  @override
  String shareImageText(String url) {
    return 'Guarda questa immagine sull\'app Codex: $url';
  }

  @override
  String get ended => 'FINITO';

  @override
  String get continueReadingBtn => 'Continua a Leggere';

  @override
  String get newMatchGreeting => 'Un nuovo match! Di\' ciao 👋';

  @override
  String get ongoing => 'In corso';

  @override
  String get newStory => 'Nuova Storia';

  @override
  String get categorySelectLabel => 'Scelta Categoria';

  @override
  String get youngAdult => 'Giovane adulto';

  @override
  String get newAdult => 'Nuovo adulto';

  @override
  String get adult => 'Adulto';

  @override
  String get createStoryTitle => 'Crea Storia';

  @override
  String get createButton => 'Crea';

  @override
  String get coverSelect => 'Scegli Copertina';

  @override
  String get pickCategory => 'Scegli Categoria';

  @override
  String get addCharacterLabel => 'Aggiungi Personaggio';

  @override
  String get targetAudienceLabel => 'Pubblico Target';

  @override
  String get descriptionIntroLabel => 'Testo di Presentazione';

  @override
  String get aiIntroButton => 'Crea Intro con IA';

  @override
  String get introHint => 'Presenta brevemente la tua storia ai lettori...';

  @override
  String get addTagLabel => 'Aggiungi Tag';

  @override
  String get copyrightsLabel => 'Diritti d\'Autore';

  @override
  String get copyrightTypeLabel => 'Tipo di Copyright';

  @override
  String get copyrightAcceptLabel => 'Accetto i diritti d\'autore e le regole.';

  @override
  String get searchHint => 'Cerca libro, argomento o tag...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Cerca nella categoria $categoryName...';
  }

  @override
  String get works => 'Opere';

  @override
  String get woman => 'Donna';

  @override
  String get man => 'Uomo';

  @override
  String get startChatting => 'Inizia Conversazione';

  @override
  String get matchScreenTitle => 'Schermata Match';

  @override
  String get filter => 'Filtra';

  @override
  String get noMatchesLeft => 'Nessun Match Rimanente';

  @override
  String noMatchesFilter(String gender) {
    return 'Nessun match nella categoria $gender';
  }

  @override
  String get resetHistory => 'Resetta Cronologia';

  @override
  String get notSpecified => 'Non specificato';

  @override
  String get catAction => 'Azione';

  @override
  String get catSciFi => 'Fantascienza';

  @override
  String get catDystopia => 'Distopia';

  @override
  String get catFantasy => 'Fantasia';

  @override
  String get catTeen => 'Narrativa per ragazzi';

  @override
  String get catChickLit => 'Chick-Lit';

  @override
  String get catThriller => 'Thriller';

  @override
  String get catMystery => 'Giallo';

  @override
  String get catHorror => 'Orrore';

  @override
  String get catWerewolf => 'Lupo mannaro';

  @override
  String get catNonFiction => 'Saggistica';

  @override
  String get catHumor => 'Umorismo';

  @override
  String get catParanormal => 'Paranormale';

  @override
  String get catRomance => 'Rosa';

  @override
  String get catSpiritual => 'Spirituale';

  @override
  String get catPoetry => 'Poesia';

  @override
  String get catHistorical => 'Storico';

  @override
  String get catVampire => 'Vampiri';

  @override
  String get catLiterary => 'Letterario';

  @override
  String get catFanfic => 'Fanfiction';

  @override
  String get catDrama => 'Drammatico';

  @override
  String get catFuturistic => 'Futuristico';

  @override
  String get catClassics => 'Classici Mondiali';

  @override
  String get catBiography => 'Biografia / Autobiografia';

  @override
  String get catPhilosophy => 'Filosofia';

  @override
  String get catNovella => 'novella';

  @override
  String get cantStopReading => 'Non riuscirai a smettere';

  @override
  String get home => 'Casa';

  @override
  String get explore => 'Scopri';

  @override
  String get write => 'Scrivi';

  @override
  String get library => 'Libreria';

  @override
  String get profile => 'Profilo';

  @override
  String get writersOfTheWeek => 'Scrittori della Settimana';

  @override
  String get downloaded => 'Scaricati';

  @override
  String get emptyLibrary =>
      'La tua libreria è attualmente vuota. Puoi aggiungere nuove storie dalla sezione Scopri.';

  @override
  String get emptyDownloads => 'Non ci sono ancora storie scaricate.';

  @override
  String get sendTip => 'Invia Mancia';

  @override
  String get profileTitle => 'Profilo';

  @override
  String get followers => 'follower';

  @override
  String get following => 'Seguiti';

  @override
  String get readingLists => 'COLLEZIONI';

  @override
  String get aboutMe => 'Su di me';

  @override
  String get joined => 'Iscritto';

  @override
  String get logOut => 'ESCI';

  @override
  String get deleteAccount => 'Elimina Account';

  @override
  String get noWorksYet => 'Nessuna opera condivisa ancora.';

  @override
  String get noReadingLists => 'Nessuna lista lettura creata ancora.';

  @override
  String get editProfileTitle => 'Modifica Profilo';

  @override
  String get changeProfilePhoto => 'Cambia Foto Profilo';

  @override
  String get changeCoverPhoto => 'Cambia Foto Copertina';

  @override
  String get enterUsername => 'Inserisci nome utente';

  @override
  String get bioHint => 'Racconta qualcosa di te...';

  @override
  String get websiteHint => 'Sito web o link social';

  @override
  String get locationHint => 'Città, Paese';

  @override
  String get saveChanges => 'Salva Modifiche';

  @override
  String get profileUpdated => 'Profilo aggiornato con successo!';

  @override
  String get uploadingImage => 'Caricamento foto...';

  @override
  String get imageUploadError => 'Errore durante il caricamento della foto.';

  @override
  String get enterValidUrl => 'Inserisci un indirizzo internet valido.';

  @override
  String get createdBoards => 'Bacheche Create';

  @override
  String get earnedBadges => 'Badge Guadagnati';

  @override
  String get totalPoints => 'Punti Totali';

  @override
  String get userBio => 'Biografia Utente';

  @override
  String get noBadgesYet => 'Nessun badge ancora guadagnato.';

  @override
  String get supportButton => 'Sostieni';

  @override
  String get sendGift => 'Invia Regalo';

  @override
  String get gift => 'Regalo';

  @override
  String get supportConfirmTitle => 'Sostieni l\'Autore';

  @override
  String get supportConfirmMsg =>
      'Vuoi inviare dei Coin per sostenere questa storia?';

  @override
  String get giftSentThanks => 'Grazie per il tuo sostegno! 🎁';

  @override
  String get onlineStatus => 'In linea';

  @override
  String get offlineStatus => 'Non in linea';

  @override
  String get typingStatus => 'Sta scrivendo...';

  @override
  String lastSeen(String time) {
    return 'Ultimo accesso: $time';
  }

  @override
  String get typeSomething => 'Scrivi qualcosa...';

  @override
  String get deleteChatTitle => 'Elimina Chat';

  @override
  String get deleteChatConfirm =>
      'Questa chat verrà eliminata definitivamente. Sei sicuro?';

  @override
  String get blockUserTitle => 'Blocca Utente';

  @override
  String get blockUserConfirm => 'Sei sicuro di voler bloccare questo utente?';

  @override
  String get muteNotifications => 'Disattiva Notifiche';

  @override
  String get unmuteNotifications => 'Attiva Notifiche';

  @override
  String get yesterday => 'Ieri';

  @override
  String get audioMessage => 'Messaggio Vocale';

  @override
  String get videoMessage => 'video';

  @override
  String get fileMessage => 'File';

  @override
  String get markAllRead => 'Segna tutti come letti';

  @override
  String get clearAll => 'Cancella Tutto';

  @override
  String get notificationSettings => 'Impostazioni Notifiche';

  @override
  String newFollowerNotif(String name) {
    return '$name ha iniziato a seguirti.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name ha messo like alla tua storia: $storyTitle';
  }

  @override
  String commentedNotif(String name) {
    return '$name ha commentato la tua storia.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'È stato pubblicato un nuovo capitolo in \"$storyTitle\"!';
  }

  @override
  String get systemMessage => 'Messaggio di Sistema';

  @override
  String get earlier => 'Precedenti';

  @override
  String get newNotif => 'Nuova';

  @override
  String get monthlyRank => 'Classifica Mensile';

  @override
  String get allTimeRank => 'Sempre';

  @override
  String get topWriters => 'Migliori Scrittori';

  @override
  String get topReaders => 'Migliori Lettori';

  @override
  String get rankColumn => 'Posizione';

  @override
  String get scoreColumn => 'Punti';

  @override
  String get userColumn => 'Utente';

  @override
  String get retention => 'Fedeltà';

  @override
  String get audience => 'Pubblico';

  @override
  String get avgReadingTime => 'Tempo medio di lettura';

  @override
  String get readerRetention => 'Fidelizzazione lettori';

  @override
  String get ageGroups => 'Fasce d\'Età';

  @override
  String get dailyReadsTitle => 'Letture Giornaliere (Ultimi 14 Giorni)';

  @override
  String get noDailyData => 'Dati giornalieri non ancora disponibili.';

  @override
  String get dailyDataDesc =>
      'Vedrai un grafico basato sulle date non appena inizieranno le letture.';

  @override
  String get noReadingData => 'Dati di lettura non ancora disponibili.';

  @override
  String get readingDataDesc =>
      'Il grafico si formerà man mano che i lettori leggeranno i capitoli.';

  @override
  String get realReadingStats => 'Numeri reali di lettura per capitolo';

  @override
  String get noAudienceData => 'Dati sul pubblico insufficienti.';

  @override
  String get audienceDataDesc =>
      'Questi dati si formeranno man mano che il tuo pubblico crescerà.';

  @override
  String get writerSubscription => 'Abbonamento Scrittore';

  @override
  String get subscribe => 'ABBONATI';

  @override
  String get subscribed => 'Abbonato';

  @override
  String subscriptionInfo(int amount) {
    return 'Abbonamento: $amount Coin / Mese';
  }

  @override
  String get subscribeConfirm => 'Vuoi Abbonarti?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Puoi sostenere lo scrittore $name con un abbonamento mensile.\n\nPrezzo: $amount Coin';
  }

  @override
  String get insufficientCoinsSub =>
      'Saldo Insufficiente. Vuoi andare allo store?';

  @override
  String get subscriptionSuccess => 'Abbonamento effettuato con successo!';

  @override
  String get subscriptionRevenue => 'Entrate Abbonamenti';

  @override
  String get shareQuote => 'Condividi Citazione';

  @override
  String get shareAsImage => 'Condividi come Immagine';

  @override
  String get shareOnInstagram => 'Condividi';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Una citazione dalla storia $storyTitle...';
  }

  @override
  String get codexOriginal => 'CODICE ORIGINALE';

  @override
  String get subscriptionApply => 'RICHIEDI ABBONAMENTO';

  @override
  String get subscriptionActive => 'ABBONAMENTO ATTIVO';

  @override
  String get subscriptionPending => 'ABBONAMENTO IN ESAME';

  @override
  String get subscriptionDialogTitle => 'DOMANDA DI ABBONAMENTO';

  @override
  String get subscriptionRequirementMsg =>
      'Per guadagnare e aprire gli abbonamenti devi soddisfare questi requisiti:';

  @override
  String get subscriptionRequirement1 => 'Pubblicare almeno 1 libro';

  @override
  String get subscriptionRequirement2 => '10.000 letture totali';

  @override
  String get verificationRequirement3 => '1.000 Follower';

  @override
  String get verificationRequirementMsg =>
      'Per il badge di verifica (Spunta Blu) devi soddisfare questi requisiti:';

  @override
  String get verificationApply => 'RICHIEDI VERIFICA';

  @override
  String get verificationPending => 'VERIFICA IN ESAME';

  @override
  String get verificationActive => 'ACCOUNT VERIFICATO';

  @override
  String get sendApplication => 'INVIA DOMANDA';

  @override
  String get cleanupFeatured => 'PULISCI RECORD NON VALIDI';

  @override
  String cleanupFeaturedSuccess(int count) {
    return '$count record non validi puliti dalla vetrina.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Abbonati a $name!';
  }

  @override
  String get subscribeBenefit =>
      'Accedi a contenuti esclusivi e sostieni il tuo scrittore.';

  @override
  String get startSubscription => 'INIZIA ABBONAMENTO';

  @override
  String get searchPlaceholder => 'Cerca libro o scrittore...';

  @override
  String get noResultsFound => 'Nessun risultato trovato.';

  @override
  String get offlineSyncError => 'Impossibile sincronizzare i dati offline.';

  @override
  String get minWithdrawLimit => 'Limite minimo prelievo';

  @override
  String get minWithdrawLimitShort => 'Prelievo Min.';

  @override
  String get insufficientLimit => 'Limite Insufficiente';

  @override
  String get giftAndSales => 'Regali & Vendite Capitoli';

  @override
  String get subscriptionEarnings => 'Entrate Abbonamenti';

  @override
  String get grossEarnings => 'Guadagno Lordo:';

  @override
  String get deductionRate => 'Tasso di Trattenuta:';

  @override
  String get netEarnings => 'Guadagno Netto:';

  @override
  String get subscriptionIncome => 'Entrate Abbonamento';

  @override
  String get chapterSaleIncome => 'Entrate Vendita Capitolo';

  @override
  String get unknownReader => 'Lettore Sconosciuto';

  @override
  String get globalPaymentInfo => 'ID Swift/Payoneer/Portafoglio';

  @override
  String get sponsoredAd => 'Annuncio Sponsorizzato';

  @override
  String get adDescription =>
      'Puoi rimuovere gli annunci acquistando la versione Premium!';

  @override
  String get lookNow => 'Dai un\'occhiata';

  @override
  String crossedPathMsg(String roadName) {
    return 'Le vostre strade si sono incrociate in via $roadName';
  }

  @override
  String get reportUser => 'Segnala Utente';

  @override
  String get reportReasonDesc =>
      'Per favore indica il motivo della segnalazione:';

  @override
  String get reason => 'Motivo...';

  @override
  String get userUnblocked => 'Blocco utente rimosso';

  @override
  String get youBlockedThisUser => 'Hai bloccato questo utente';

  @override
  String get editMessage => 'Modifica';

  @override
  String get deleteMessage => 'Elimina Messaggio';

  @override
  String get replyMessage => 'Rispondi';

  @override
  String get messageDeleted => 'Questo messaggio è stato eliminato';

  @override
  String get messageEdited => '(modificato)';

  @override
  String get you => 'Tu';

  @override
  String get privacyPolicyTitle => 'INFORMATIVA SULLA PRIVACY';

  @override
  String get termsOfUseTitle => 'CONDIZIONI D\'USO';

  @override
  String get privacyPolicyContent =>
      'INFORMATIVA SULLA PRIVACY\nUltimo aggiornamento: 27.12.2025\n\n1. INTRODUZIONE\nCodex (\"Applicazione\", \"Noi\"), si impegna a proteggere la privacy dei nostri utenti (\"Utente\", \"Tu\"). Questa Informativa sulla Privacy spiega dettagliatamente come i tuoi dati personali vengono raccolti, elaborati, conservati e condivisi quando utilizzi la nostra applicazione mobile.\n\n2. DATI RACCOLTI\nAl fine di offrire e migliorare i nostri servizi, raccogliamo i seguenti tipi di dati:\n\nA. Informazioni Fornite da Te:\n• Informazioni Account: Indirizzo E-mail, Nome Utente, Password (criptata) e Foto Profilo forniti in fase di registrazione.\n• Contenuto dell\'Utente (UGC): Storie scritte da te, libri, contenuti dei capitoli, commenti, commenti in linea e liste lettura create.\n• Comunicazione: Corrispondenza con il nostro team di supporto.\n\nB. Informazioni Raccolte Automaticamente:\n• Informazioni Dispositivo: Modello dispositivo, versione sistema operativo, identificativi unici del dispositivo (Device ID), indirizzo IP.\n• Dati di Utilizzo: Tempi di lettura, pagine visualizzate, clic, interazioni e movimenti nell\'app.\n• Dati Posizione: Dati generali sulla posizione (paese/città) possono essere usati a fini analitici (non viene tracciata la posizione esatta via GPS).\n\n3. FINALITÀ DELL\'USO DEI DATI\nUsiamo i dati raccolti per le seguenti finalità:\n• Erogazione del Servizio: Fornire le funzioni base dell\'app (leggere/scrivere storie).\n• Personalizzazione: Suggerire libri adatti ai tuoi interessi e mostrare annunci.\n• Sicurezza: Prevenire frodi, bloccare contenuti spam e garantire la sicurezza dell\'account.\n• Analisi: Misurare le prestazioni dell\'app e correggere errori.\n• Obblighi Legali: Rispondere a richieste legali.\n\n4. SERVIZI DI TERZE PARTI E CONDIVISIONE\nI tuoi dati possono essere condivisi con i seguenti fornitori di servizi terzi affidabili per il funzionamento dell\'app:\n\n• Google Firebase:\n  - Authentication: Per la sicurezza dell\'autenticazione.\n  - Firestore & Storage: Per conservare i tuoi dati e immagini nel cloud.\n  - Analytics: Per analizzare le statistiche d\'uso in modo anonimo.\n  - Crashlytics: Per esaminare i report sui crash dell\'app.\n\n• Google AdMob:\n  - Utilizza identificativi del dispositivo (Advertising ID) per fornire annunci personalizzati nell\'app.\n\n5. SICUREZZA DEI DATI\nI tuoi dati sono protetti da protocolli di sicurezza standard del settore (criptazione SSL/TLS). Sono conservati su server sicuri nell\'infrastruttura Firebase. Tuttavia, nessuna trasmissione di dati via internet può essere garantita come sicura al 100%.\n\n6. PRIVACY DEI MINORI\nLa nostra app non è rivolta a minori di 13 anni. Se dovessimo scoprire di aver raccolto dati personali di minori di 13 anni deliberatamente, li cancelleremo immediatamente.\n\n7. ELIMINAZIONE DEI DATI (CANCELLAZIONE ACCOUNT)\nGli utenti possono eliminare permanentemente i propri account e tutti i dati personali in qualsiasi momento usando l\'opzione \"Elimina Account\" nel menu Impostazioni. Il processo di eliminazione è irreversibile e tutti i contenuti (storie, commenti) vengono rimossi dal database o resi anonimi.\n\n8. CONTATTO\nSe hai domande su questa informativa, per favore contattaci:\nE-mail: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'CONDIZIONI D\'USO (EULA)\nUltimo aggiornamento: 27.12.2025\n\n1. PARTI E ACCETTAZIONE\nQueste Condizioni d\'Uso sono un contratto vincolante tra chiunque scarichi e utilizzi l\'applicazione Codex (\"Utente\") e Codex (\"Società\"). Utilizzando l\'app, accetti preventivamente queste condizioni.\n\n2. SICUREZZA ACCOUNT\n• L\'utente è personalmente responsabile della sicurezza del proprio account.\n• La condivisione della password è vietata.\n• Non è permesso aprire account a nome di terzi o creare account imitazione.\n\n3. POLITICA SUI CONTENUTI E COMPORTAMENTO UTENTE (UGC)\nCodex permette agli utenti di produrre contenuti. Le seguenti azioni sono RIGOROSAMENTE VIETATE e comporteranno la chiusura permanente (ban) dell\'account:\n\nA. Contenuti Vietati:\n• Incitamento all\'Odio: Discriminazione e insulti basati su razza, religione, genere, orientamento sessuale o origine etnica.\n• Violenza e Bullismo: Minacce, molestie, incitamento al suicidio o testi contenenti violenza estrema.\n• Pornografia: Materiale a contenuto sessuale e qualsiasi contenuto riguardante abusi sui minori.\n• Attività Illegali: Incitamento al traffico di droga, vendita di armi o commissione di reati.\n\nB. Spam e Manipolazione:\n• Commenti ripetitivi, numeri di lettura falsi o manipolazione del sistema.\n\n4. PROPRIETÀ INTELLETTUALE E DIRITTI D\'AUTORE\n• Diritti dell\'Autore: I diritti d\'autore delle storie e dei libri che scrivi su Codex APPARTENGONO AL 100% A TE. Codex non rivendica la proprietà delle tue opere.\n• Concessione di Licenza: Caricando i tuoi contenuti sull\'app, concedi a Codex una licenza mondiale e gratuita per visualizzare, pubblicare, promuovere e conservare tali contenuti all\'interno dell\'applicazione.\n• Violazione del Copyright: È vietato copiare l\'opera di terzi senza permesso (plagio). In caso di segnalazioni di violazione del copyright, il contenuto illecito verrà rimosso e, in caso di recidiva, l\'account utente verrà chiuso.\n\n5. ABBONAMENTI E PRODOTTI VIRTUALI (COIN)\n• Sistema Coin: I \"Coin\" acquistati nell\'app sono prodotti virtuali e non sono valuta reale.\n• Politica di Rimborso: Essendo prodotti digitali, gli acquisti di Coin non sono rimborsabili.\n• Modello di Guadagno: Gli scrittori possono richiedere i guadagni ottenuti tramite il sistema di abbonamento entro le soglie di pagamento e le regole definite da Codex.\n\n6. ESCLUSIONE DI RESPONSABILITÀ\nL\'app viene fornita \"COSÌ COM\'È\". Codex non garantisce che l\'app funzionerà senza interruzioni, senza errori o che non ci sarà perdita di dati. Codex non può essere ritenuta responsabile per i contenuti condivisi dagli utenti.\n\n7. MODIFICHE\nCodex si riserva il diritto di aggiornare queste condizioni in qualsiasi momento. Modifiche importanti verranno notificate all\'interno dell\'app.';

  @override
  String get genreTraveler => 'Viaggiatore di Generi';

  @override
  String get marathonRunner => 'Maratoneta';

  @override
  String get speedReader => 'Lettore Rapido';

  @override
  String get libraryWorm => 'Topo di Biblioteca';

  @override
  String get loyalReader => 'Lettore Fedele';

  @override
  String get consistencyKing => 'Esempio di Costanza';

  @override
  String get bestSeller => 'Best seller';

  @override
  String get lordOfWords => 'Signore delle Parole';

  @override
  String get firstStep => 'Primo Passo';

  @override
  String get sharer => 'Condivisore';

  @override
  String get patron => 'Patrono';

  @override
  String get founder => 'Membro Fondatore';

  @override
  String get level => 'Livello';

  @override
  String get locked => 'BLOCCATO';

  @override
  String get writersOfTheDay => 'Scrittori del Giorno';

  @override
  String get noCommentsYet => 'Ancora nessun commento.';

  @override
  String get storyWorld => 'Mondo della Storia';

  @override
  String get exploreStoryWorld => 'Esplora il Mondo della Storia';

  @override
  String get worldAndGlossary => 'Mondo & Glossario';

  @override
  String get timeline => 'Cronologia';

  @override
  String get addCharacter => 'Aggiungi Personaggio';

  @override
  String get editCharacter => 'Modifica Personaggio';

  @override
  String get charNameLabel => 'Nome';

  @override
  String get charRoleLabel => 'Ruolo (Es: Protagonista)';

  @override
  String get charDescLabel => 'Caratteristiche/Personalità';

  @override
  String get noCharactersYet => 'Ancora nessun personaggio aggiunto.';

  @override
  String get unnamed => 'Senza nome';

  @override
  String get newEntry => 'Nuova Voce';

  @override
  String get termNameLabel => 'Termine/Nome';

  @override
  String get descriptionLabel => 'Descrizione';

  @override
  String get typeLocation => 'Luogo';

  @override
  String get typeTerm => 'Termine';

  @override
  String get typeLocationLabel => 'Posto';

  @override
  String get typeTermLabel => 'Termine';

  @override
  String get typeItem => 'Oggetto';

  @override
  String get typeMagic => 'Magia/Potere';

  @override
  String get noDescription => 'Descrizione non trovata.';

  @override
  String get addEvent => 'Aggiungi Evento';

  @override
  String get eventHint => 'Qual è l\'evento?';

  @override
  String get addToPlaylist => 'Aggiungi alla Lista';

  @override
  String get createPlaylist => 'Crea Nuova Lista';

  @override
  String get playlistNameHint => 'Nome Lista (Es: Migliori Storie Horror)';

  @override
  String get noPlaylists => 'Non hai ancora una lista.';

  @override
  String get noPublicPlaylists => 'Questo utente non ha liste pubbliche.';

  @override
  String get addedToPlaylist => 'Aggiunto alla lista';

  @override
  String get removedFromPlaylist => 'Rimosso dalla lista';

  @override
  String get deletePlaylistQuestion =>
      'Sei sicuro di voler eliminare questa lista di lettura?';

  @override
  String get discussionTitle => 'Discussione';

  @override
  String get discussionPlaceholder => 'Condividi le tue idee...';

  @override
  String get globalFeed => 'Scopri';

  @override
  String get followingFeed => 'Seguiti';

  @override
  String get repost => 'Riposta';

  @override
  String get reply => 'Rispondi';

  @override
  String get loadMore => 'Vedi altri';

  @override
  String characterLimit(int count) {
    return 'Rimanenti: $count';
  }

  @override
  String get reposted => 'Ripostato';

  @override
  String get discussionDetailTitle => 'Dettagli Discussione';

  @override
  String get discussionDeleted => 'Questa discussione è stata eliminata.';

  @override
  String get commentsTitle => 'Commenti';

  @override
  String get noComments => 'Ancora nessun commento.';

  @override
  String get writeComment => 'Scrivi commento...';

  @override
  String replyingTo(String userName) {
    return 'Risposta a $userName';
  }

  @override
  String get hintReply => 'Scrivi la tua risposta...';

  @override
  String get hintComment => 'Lascia un commento...';

  @override
  String get selectStory => 'Seleziona Storia';

  @override
  String get searchBook => 'Cerca libro...';

  @override
  String get noResults => 'Nessun risultato trovato.';

  @override
  String get anonymous => 'Anonimo';

  @override
  String get emptyFollowing => 'Il feed dei seguiti è vuoto.';

  @override
  String get quoteShared => 'Citazione condivisa!';

  @override
  String get quote => 'Cita';

  @override
  String get quoteSubtitle => 'Condividi aggiungendo un commento';

  @override
  String get reportReason => 'Motivo segnalazione...';

  @override
  String get writeSomething => 'Scrivi qualcosa...';

  @override
  String get authorLabel => 'Autore';

  @override
  String get readButton => 'LEGGI';

  @override
  String shareText(String content) {
    return '$content \n\nCondiviso dall\'app Codex.';
  }

  @override
  String get timeJustNow => 'Proprio ora';

  @override
  String timeMinutes(int count) {
    return '$count minuti fa';
  }

  @override
  String timeHours(int count) {
    return '$count ore fa';
  }

  @override
  String timeDays(int count) {
    return '$count giorni fa';
  }

  @override
  String get popularSearches => 'Ricerche Popolari';

  @override
  String get discussionsTab => 'Discussioni';

  @override
  String get booksTab => 'Libri';

  @override
  String get noDiscussionFound => 'Nessuna discussione corrispondente trovata.';

  @override
  String get incomeSection => 'Guadagni e Domande';

  @override
  String get blockUser => 'Utenti Bloccati';

  @override
  String get noBlockedUsers => 'Nessun utente bloccato.';

  @override
  String get unblockSuccess => 'Blocco utente rimosso.';

  @override
  String get userBlocked => 'Utente Bloccato';

  @override
  String get reportSent => 'La tua segnalazione è stata inviata.';

  @override
  String get userBlockedDescription =>
      'Non puoi visualizzare il contenuto del profilo perché hai bloccato questo utente.';

  @override
  String get unblockUserCapital => 'SBLOCCA';

  @override
  String get addToList => 'Aggiungi alla Lista';

  @override
  String get createNewList => 'Crea Nuova Lista';

  @override
  String get listNameHint => 'Nome Lista (Es: Storie Tristi)';

  @override
  String get noListsYet => 'Non hai ancora una lista.';

  @override
  String get untitledList => 'Lista senza titolo';

  @override
  String get seeAll => 'Vedi Tutto';

  @override
  String get noTrendingTags => 'Nessuna tendenza ancora generata';

  @override
  String get quickSearch => 'Ricerca Rapida';

  @override
  String get trendingTitle => 'Tendenze per te';

  @override
  String get confirmPassword => 'Conferma Password';

  @override
  String get passwordsDoNotMatch => 'Le password non corrispondono.';

  @override
  String get usernameAlreadyExists =>
      'Questo nome utente è già occupato, provane un altro.';

  @override
  String get googleAccountRestored =>
      'Il tuo vecchio account è stato ripristinato con successo.';

  @override
  String get ageRequiredForGoogle =>
      'Per favore seleziona la tua data di nascita per continuare.';

  @override
  String get emailAlreadyInUse =>
      'Questo indirizzo e-mail è già utilizzato da un altro account.';

  @override
  String get weakPassword =>
      'Password troppo debole. Per favore scegli una password più robusta.';

  @override
  String get passwordWrong => 'La password inserita è errata.';

  @override
  String get logoutConfirmation => 'Sei sicuro di voler uscire?';

  @override
  String get pioneerBadge => 'Pioniere';

  @override
  String get pioneerBadgeDesc => 'Membro del periodo iniziale di Codex';

  @override
  String registrationRank(int rank) {
    return 'Posizione di registrazione: $rank';
  }

  @override
  String get verifiedBadge => 'Verificato';

  @override
  String get verifiedBadgeDesc => 'Scrittore Verificato';

  @override
  String get wordHunterDesc => 'Ha trovato 10.000 parole';

  @override
  String get chapterBeastDesc => 'Ha letto 50 capitoli';

  @override
  String get genreTravelerDesc => 'Ha letto in 5 generi diversi';

  @override
  String get marathonRunnerDesc => 'Ha letto per 3 ore senza sosta';

  @override
  String get speedReaderDesc => 'Ha finito un libro in un giorno';

  @override
  String get libraryWormDesc => 'Ha aggiunto 20 libri alla libreria';

  @override
  String get loyalReaderDesc => 'Ha effettuato l\'accesso per 7 giorni di fila';

  @override
  String get consistencyKingDesc => 'Ha scritto ogni giorno per un mese';

  @override
  String get bestSellerDesc => 'Ha raggiunto 1.000 lettori';

  @override
  String get lordOfWordsDesc => 'Ha scritto più di 100.000 parole';

  @override
  String get firstStepDesc => 'Ha pubblicato la sua prima storia';

  @override
  String get sharerDesc => 'Ha condiviso 10 storie con gli amici';

  @override
  String get patronDesc => 'Ha sostenuto un autore con dei gettoni';

  @override
  String get founderDesc => 'Uno dei primi 100 membri';

  @override
  String get like => 'Metti Like';

  @override
  String get nope => 'Passa';

  @override
  String get superLike => 'Super Mi piace';

  @override
  String get swipeLimitReached =>
      'Hai raggiunto il limite giornaliero di segnalibri!';

  @override
  String get hour => 'ora';

  @override
  String get minute => 'min';

  @override
  String get second => 'sez';

  @override
  String get charImageLabel => 'Immagine Personaggio';

  @override
  String get editEntry => 'Modifica Voce';

  @override
  String get type => 'Tipo';

  @override
  String get noEntriesYet => 'Ancora nessuna voce.';

  @override
  String get editEvent => 'Modifica Evento';

  @override
  String get noEventsYet => 'Ancora nessun evento.';

  @override
  String get search => 'Cerca';

  @override
  String get matureContentInfo =>
      'Questa storia contiene contenuti per adulti (violenza, linguaggio volgare o sessualità)?';

  @override
  String get freeChaptersCount => 'Numero di Capitoli Gratuiti';

  @override
  String get storyTitleHint => 'Dai un titolo alla tua storia...';

  @override
  String get freeChaptersCountLabel => 'Numero di Capitoli Gratuiti';

  @override
  String get storySummaryHint =>
      'Scrivi un breve riassunto che attiri i lettori sulla tua storia.';

  @override
  String get trending => 'Tendenze';

  @override
  String get newLabel => 'NUOVO';

  @override
  String get mostPopularWork => 'Sua opera più popolare';

  @override
  String get joinedAt => 'Data di iscrizione';

  @override
  String get socialMedia => 'Mezzi sociali';

  @override
  String get months => 'mesi';

  @override
  String get paymentMethodInfo => 'Informazioni Metodo di Pagamento';

  @override
  String get paymentMethodHint => 'Seleziona o aggiungi un metodo di pagamento';

  @override
  String get systemDeduction => 'Trattenuta di Sistema';

  @override
  String get popularFeed => 'Feed Popolare';

  @override
  String get discussionSearchHint => 'Cerca libro, argomento o tag...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vedi $count risposte',
      one: 'Vedi 1 risposta',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Storie',
      one: '1 Storia',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Dai un\'occhiata alla lista \'$name\'! Contiene $count storie.';
  }

  @override
  String get sharePost => 'Condividi';

  @override
  String get noDiscussions => 'Ancora nessun suono. Rompi tu il silenzio!';

  @override
  String get social => 'Sociale';

  @override
  String get system => 'Sistema';

  @override
  String get notificationsTitle => 'Notifiche';

  @override
  String get unblockUser => 'Sblocca Utente';

  @override
  String get charactersLabel => 'Personaggi';

  @override
  String get today => 'Oggi';

  @override
  String get startDiscussion => 'Inizia Discussione';

  @override
  String get reportPost => 'Segnala';

  @override
  String get legalSection => 'Legale';

  @override
  String get noTrending => 'Nessuna tendenza trovata';

  @override
  String get amount => 'Importo';

  @override
  String get invalidFeaturedCleared =>
      'I record della vetrina non validi sono stati puliti.';

  @override
  String get blockConfirmation => 'Sei sicuro di voler bloccare questo utente?';

  @override
  String get recommendationsForYou => 'Consigliati per te';

  @override
  String get noRecommendations => 'Non ci sono ancora consigli.';

  @override
  String get noStoriesFound => 'Nessuna storia trovata.';

  @override
  String get users => 'Utenti';

  @override
  String get searchForUsers => 'Scrivi per cercare utenti...';

  @override
  String get noUsersFound => 'Utente non trovato.';

  @override
  String get requests => 'Richieste';

  @override
  String get matches => 'Match';

  @override
  String get noMatchesYet => 'Ancora nessun match.';

  @override
  String get selected => 'Selezionato';

  @override
  String get mostLikedChapter => 'Capitolo con più Like';

  @override
  String get cantMessage => 'Non puoi inviare messaggi';

  @override
  String get copy => 'Copia';

  @override
  String get addSection => 'Aggiungi Capitolo';

  @override
  String get popularTags => 'Tag Popolari';

  @override
  String get writerStats => 'Statistiche Scrittore';

  @override
  String get mustLogin => 'Devi accedere';

  @override
  String get readyToExploreWorld => 'Pronto a esplorare nuovi mondi?';

  @override
  String get viewWorld => 'Vedi Mondo';

  @override
  String get resume => 'Riprendi';

  @override
  String get finish => 'Finisci';

  @override
  String get tags => 'Tag';

  @override
  String get adultContentWarning => 'Avviso Contenuto per Adulti (+18)';

  @override
  String get freeChapters => 'Capitoli Gratuiti';

  @override
  String get codexPremium => 'CODICE PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Utente';

  @override
  String get photoSent => '📸 ha inviato una foto';

  @override
  String get photoMessage2 => '📸 Foto';

  @override
  String get contentLoadError => 'Impossibile caricare il contenuto.';

  @override
  String get paymentError => 'Errore pagamento: error';

  @override
  String get errorGeneric => 'Errore';

  @override
  String get storyLanguage => 'Lingua Storia';

  @override
  String get contentLanguagePref => 'Preferenza Lingua Contenuti';

  @override
  String get contentLangDesc => 'In quale lingua vuoi vedere le storie?';

  @override
  String get contentSection => 'CONTENUTO';

  @override
  String get chinese => 'Cinese';

  @override
  String get hindi => 'hindi';

  @override
  String get portuguese => 'Portoghese';

  @override
  String get japanese => 'Giapponese';

  @override
  String get arabic => 'Arabo';

  @override
  String get korean => 'Coreano';

  @override
  String get sendFeedback => 'Invia Feedback';

  @override
  String get feedbackPlaceholder => 'Scrivi qui il tuo feedback...';

  @override
  String get feedbackSent => 'Feedback inviato!';

  @override
  String get noFeedback => 'Ancora nessun feedback.';

  @override
  String get writeReply => 'Scrivi la tua risposta...';

  @override
  String get replySent => 'Risposta inviata!';

  @override
  String get systemAndFeedback => 'Sistema & Feedback';

  @override
  String get signature => 'Firma';

  @override
  String get codexTeam => 'Team CODEX';

  @override
  String get feedbackTitle => 'Feedback';

  @override
  String get feedbackSubtitle => 'Ci piacerebbe sentire la tua opinione!';

  @override
  String get feedbackHint => 'Scrivi qui il tuo feedback...';

  @override
  String get feedbackError =>
      'Impossibile inviare il feedback. Per favore riprova più tardi.';

  @override
  String get feedbackTypeLabel => 'Tipo di Feedback';

  @override
  String get bugReport => 'Segnalazione Bug';

  @override
  String get featureRequest => 'Richiesta Funzionalità';

  @override
  String get generalFeedback => 'Feedback Generale';

  @override
  String get selectFeedbackType => 'Seleziona tipo di feedback';

  @override
  String get feedbackTypeRequired => 'Il tipo di feedback è obbligatorio.';

  @override
  String get yourMessage => 'Il tuo messaggio';

  @override
  String get adminReply => 'Risposta Admin';

  @override
  String get waitingForReply => 'In attesa di risposta...';

  @override
  String get updateAvailableTitle => 'Nuovo Aggiornamento Disponibile!';

  @override
  String get updateAvailableDesc =>
      'Scarica l\'aggiornamento per nuove funzionalità e miglioramenti per un\'esperienza migliore.';

  @override
  String get updateRequiredDesc =>
      'Devi installare questo aggiornamento per continuare a usare l\'app.';

  @override
  String get updateNowButton => 'Aggiorna Ora';

  @override
  String get updateLaterButton => 'Più tardi';

  @override
  String get updateRequiredWarning => 'Questo aggiornamento è obbligatorio';

  @override
  String get tutorialHomeWalletTitle => 'Portafoglio & Mercato';

  @override
  String get tutorialHomeWalletDesc =>
      'Qui puoi vedere il tuo saldo di Codex Coin e acquistarne di nuovi nello store.';

  @override
  String get tutorialHomeNotificationsTitle => 'Notifiche';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Rimani informato istantaneamente sulle novità delle tue storie e sui nuovi follower.';

  @override
  String get tutorialHomeChatTitle => 'Messaggi';

  @override
  String get tutorialHomeChatDesc =>
      'Puoi scambiare messaggi con altri scrittori e lettori qui.';

  @override
  String get tutorialHomeForumTitle => 'Forum & Discussione';

  @override
  String get tutorialHomeForumDesc =>
      'Usa questo spazio per interagire con la comunità e discutere di vari argomenti.';

  @override
  String get tutorialHomeWriteTitle => 'Scrivi Storia';

  @override
  String get tutorialHomeWriteDesc =>
      'Clicca questo pulsante per creare la tua storia e annunciarla al mondo.';

  @override
  String get tutorialHomeProfileTitle => 'Il mio Profilo';

  @override
  String get tutorialHomeProfileDesc =>
      'Vai qui per gestire le tue storie e configurare il tuo profilo.';

  @override
  String get tutorialHomeMatchTitle => 'Match tra Scrittori';

  @override
  String get tutorialHomeMatchDesc =>
      'Usa questo pulsante per scoprire e fare match con nuovi scrittori! Proviamo.';

  @override
  String get tutorialChatNewMsgTitle => 'Nuovo Messaggio';

  @override
  String get tutorialChatNewMsgDesc => 'Puoi iniziare una nuova chat da qui.';

  @override
  String get tutorialChatSearchTitle => 'Cerca';

  @override
  String get tutorialChatSearchDesc => 'Cerca nelle tue chat esistenti.';

  @override
  String get tutorialProfileEditTitle => 'Modifica Profilo';

  @override
  String get tutorialProfileEditDesc =>
      'Puoi aggiornare la tua biografia, il nome utente e le foto del profilo da qui.';

  @override
  String get tutorialProfileSettingsTitle => 'Impostazioni';

  @override
  String get tutorialProfileSettingsDesc =>
      'Configura le preferenze dell\'app, la privacy e la scelta del tema qui.';

  @override
  String get tutorialSearchTitle => 'Ricerca Approfondita';

  @override
  String get tutorialSearchDesc =>
      'Cerca per nome della storia, autore o parole chiave.';

  @override
  String get tutorialSearchCategoriesTitle => 'Categorie';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Filtra le storie selezionando i generi che ti interessano.';

  @override
  String get tutorialDiscussionTitle => 'Titoli di Discussione';

  @override
  String get tutorialDiscussionDesc =>
      'Qui puoi vedere le discussioni attuali per interagire con la comunità.';

  @override
  String get tutorialDiscussionAddTitle => 'Apri Nuovo Titolo';

  @override
  String get tutorialDiscussionAddDesc =>
      'Usa questo pulsante per iniziare il tuo argomento di discussione.';

  @override
  String get tutorialCoinPackagesTitle => 'Pacchetti Codex Coin';

  @override
  String get tutorialCoinPackagesDesc =>
      'Acquista Coin per accedere alle storie originali e sostenere gli scrittori.';

  @override
  String get tutorialCoinFreeTitle => 'Coin Gratis';

  @override
  String get tutorialCoinFreeDesc =>
      'Guadagna Coin gratis guardando annunci o con i bonus giornalieri.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Filtri Classifica';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Guarda i migliori della settimana, del mese o di sempre.';

  @override
  String get tutorialLeaderboardListTitle => 'Podio della Classifica';

  @override
  String get tutorialLeaderboardListDesc =>
      'Scopri gli scrittori e le storie più popolari dell\'app.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Copertina Storia';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Carica una foto di copertina d\'impatto per attirare i lettori.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Dettagli Storia';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Definisci la tua storia scegliendo titolo, riassunto e genere.';

  @override
  String get tutorialWriteStatsTitle => 'Statistiche Scrittore';

  @override
  String get tutorialWriteStatsDesc =>
      'Puoi seguire il numero totale di letture, like e follower delle tue storie qui.';

  @override
  String get tutorialWriteCreateTitle => 'Crea Nuova Storia';

  @override
  String get tutorialWriteCreateDesc =>
      'Libera la tua immaginazione! Usa questo pulsante per iniziare a scrivere una nuova storia.';

  @override
  String get tutorialReadingSettingsTitle => 'Impostazioni Aspetto';

  @override
  String get tutorialReadingSettingsDesc =>
      'Regola la dimensione del testo, il carattere e il colore dello sfondo come preferisci.';

  @override
  String get tutorialReadingTtsTitle => 'Lettura Vocale';

  @override
  String get tutorialReadingTtsDesc =>
      'Vuoi rilassarti e ascoltare la storia? Puoi avviare la lettura vocale con questo pulsante.';

  @override
  String get tutorialReadingLikeTitle => 'Metti Like e Commenta';

  @override
  String get tutorialReadingLikeDesc =>
      'Puoi mettere like alla storia per sostenere l\'autore e condividere i tuoi pensieri nei commenti.';

  @override
  String get tutorialMatchCardTitle => 'Schede Scrittore';

  @override
  String get tutorialMatchCardDesc =>
      'Qui puoi vedere i profili degli scrittori e le loro storie popolari.';

  @override
  String get tutorialMatchLikeTitle => 'Metti Like';

  @override
  String get tutorialMatchLikeDesc =>
      'Scorri a destra o premi questo pulsante per mettere like allo scrittore.';

  @override
  String get tutorialMatchDislikeTitle => 'Passa';

  @override
  String get tutorialMatchDislikeDesc =>
      'Se non ti interessa, scorri a sinistra o premi questo pulsante.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Super Mi piace';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Se ti piace molto, attira l\'attenzione inviando un Super Like!';

  @override
  String get tutorialSkip => 'SALTA';

  @override
  String get tutorialContinueReadingTitle => 'Continua a Leggere';

  @override
  String get tutorialContinueReadingDesc =>
      'Continua le tue storie da dove avevi interrotto.';

  @override
  String get tutorialStoryCardsTitle => 'Schede Storia';

  @override
  String get tutorialStoryCardsDesc =>
      'Tocca per iniziare a leggere o vedere i dettagli.';

  @override
  String get tutorialLibraryTitle => 'La tua Libreria';

  @override
  String get tutorialLibraryDesc =>
      'Accedi alle storie salvate, ai download e alle tue liste lettura da qui.';

  @override
  String get tutorialMenuSettingsTitle => 'Menu e Impostazioni';

  @override
  String get tutorialMenuSettingsDesc =>
      'Impostazioni, opzioni tema, classifica e altro si trovano in questo menu.';

  @override
  String get tutorialWelcomeTitle => 'Benvenuto su Codex!';

  @override
  String get tutorialWelcomeDesc =>
      'Lascia che ti presentiamo l\'app. Tocca ovunque per continuare o salta il tour.';

  @override
  String get totalLabel => 'totale';

  @override
  String get reactionsLabel => 'Reazioni';

  @override
  String get voiceNotesLabel => 'Note Vocali';

  @override
  String get recordLabel => 'Registra';

  @override
  String get noVoiceNotes => 'Ancora nessuna nota vocale';

  @override
  String get firstVoiceNotePrompt => 'Sii il primo a lasciare una nota vocale!';

  @override
  String get microphonePermissionRequired => 'Permesso microfono richiesto';

  @override
  String get saveVoiceNote => 'Salva Nota Vocale';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Registrazione audio per il paragrafo $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Max: 30:00';
  }

  @override
  String get startRecordingPrompt =>
      'Tocca il pulsante per iniziare la registrazione';

  @override
  String get voiceNoteUploadError => 'Impossibile caricare la nota vocale';

  @override
  String get report => 'Segnala';

  @override
  String get podcastStudio => 'Studio Podcast';

  @override
  String get soundEffects => 'Effetti Sonori';

  @override
  String get startNarrationPrompt =>
      'Tocca il pulsante di registrazione per iniziare a leggere il capitolo a voce alta';

  @override
  String get narrationUploading => 'Caricamento narrazione...';

  @override
  String get narrationUploadSuccess => 'Caricato con successo!';

  @override
  String get narrationUploadError => 'Caricamento fallito';

  @override
  String get selectNarration => 'Seleziona Narrazione';

  @override
  String narratorLabel(String name) {
    return 'Narrato da: $name';
  }

  @override
  String get noNarrations => 'Ancora nessuna narrazione';

  @override
  String get firstNarrationPrompt => 'Registra tu il primo audiolibro!';

  @override
  String get pendingNarrationsEmpty => 'Nessuna narrazione in attesa';

  @override
  String get approve => 'Approva';

  @override
  String get nowPlaying => 'IN RIPRODUZIONE';

  @override
  String get sleepTimer => 'Timer Sospensione';

  @override
  String minutesLabel(int minutes) {
    return '$minutes minuti';
  }

  @override
  String get endOfChapter => 'Fine capitolo';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Si fermerà dopo $minutes min.';
  }

  @override
  String get newAudioChapter => 'Nuovo Capitolo Audio';

  @override
  String get editAudioChapter => 'Modifica Capitolo';

  @override
  String get recordingStatusLabel => 'Registrazione in corso...';

  @override
  String get recordingCompleteLabel => 'Registrazione Completata';

  @override
  String get rerecordLabel => 'Registra di nuovo';

  @override
  String get readyToRecordLabel => 'Pronto per la Registrazione';

  @override
  String get startRecordingActionLabel =>
      'Tocca il pulsante per iniziare la registrazione';

  @override
  String get storyFormat => 'Formato Storia';

  @override
  String get writtenStory => 'Storia Scritta';

  @override
  String get writeText => 'Scrivi capitoli come testo';

  @override
  String get audioStory => 'Storia Audio';

  @override
  String get recordAudio => 'Registra narrazione vocale';

  @override
  String get audioStoryInfo =>
      'Nella modalità Storia Audio puoi registrare la tua voce per ogni capitolo.';

  @override
  String get effectRain => 'Pioggia';

  @override
  String get effectThunder => 'Tuono';

  @override
  String get effectWind => 'Vento';

  @override
  String get effectFire => 'Fuoco';

  @override
  String get effectOcean => 'Onde del Mare';

  @override
  String get effectBirds => 'Canto degli Uccelli';

  @override
  String get effectFootsteps => 'Passi';

  @override
  String get effectDoor => 'Apertura Porta';

  @override
  String get effectKnock => 'Bussata alla Porta';

  @override
  String get effectGlass => 'Vetro Infranto';

  @override
  String get effectSuspense => 'Suspense';

  @override
  String get effectRomantic => 'Romantico';

  @override
  String get effectHappy => 'Allegro';

  @override
  String get effectSad => 'Triste';

  @override
  String get effectHorror => 'Orrore';

  @override
  String get effectCrowd => 'Folla';

  @override
  String get effectCity => 'Città';

  @override
  String get effectForest => 'Foresta';

  @override
  String get anonymousLabel => 'Anonimo';

  @override
  String get categoryNature => 'Natura';

  @override
  String get categoryAction => 'Azione';

  @override
  String get categoryMusic => 'Musica';

  @override
  String get categoryAmbience => 'Ambiente';

  @override
  String get pleaseEnterChapterTitle =>
      'Per favore inserisci il titolo del capitolo';

  @override
  String get pleaseRecordAudio => 'Per favore effettua una registrazione audio';

  @override
  String get paragraph => 'Paragrafo';

  @override
  String get noPendingNarrations => 'Nessuna narrazione in attesa';

  @override
  String effectsCount(int count) {
    return '$count effetti';
  }

  @override
  String get studioGain => 'Guadagno';

  @override
  String get studioReverb => 'Riverbero';

  @override
  String get studioNoiseReduction => 'Riduzione Rumore';

  @override
  String get micSettings => 'Impostazioni Microfono';

  @override
  String get waveform => 'Forma d\'onda';

  @override
  String get fromYourVoice => 'Dalla Tua Voce';

  @override
  String get listenNow => 'Ascolta Ora';

  @override
  String get minutes => 'Minuto';

  @override
  String get effectPiano => 'Pianoforte';

  @override
  String get speed => 'Velocità';

  @override
  String get likeVerb => 'Metti Like';

  @override
  String get studioRecording => 'Registrazione in corso';

  @override
  String get studioPaused => 'In pausa';

  @override
  String get studioResume => 'Riprendi';

  @override
  String get studioStop => 'Ferma';

  @override
  String get studioTrimStart => 'Inizio Ritaglio';

  @override
  String get studioTrimEnd => 'Fine Ritaglio';

  @override
  String get studioDeleteSegment => 'Elimina Segmento';

  @override
  String get studioNoiseRemoval => 'Rimozione Rumore';

  @override
  String get studioAudioCleaning => 'Pulizia Audio';

  @override
  String get studioEffectsLibrary => 'Libreria Effetti';

  @override
  String get authorNote => 'Nota dell\'Autore';

  @override
  String get listenAuthorNote => 'Ascolta la nota vocale dell\'autore';

  @override
  String get addToCollection => 'Aggiungi alla Collezione';

  @override
  String get createCollection => 'Crea Collezione';

  @override
  String get collectionName => 'Nome Collezione';

  @override
  String get myCollections => 'Le mie Collezioni';

  @override
  String get readyToRecord => 'Pronto per registrare';

  @override
  String get script => 'Copione';

  @override
  String get autoScroll => 'Scorrimento automatico';

  @override
  String get discardRecordingTitle => 'Eliminare registrazione?';

  @override
  String get discardRecordingDesc => 'Questa registrazione verrà eliminata...';

  @override
  String get uploadSuccess => 'Narrazione Pubblicata!';

  @override
  String uploadFailed(String error) {
    return 'Caricamento fallito: $error';
  }

  @override
  String get narrationPublishedTitle => 'Narrazione Pubblicata!';

  @override
  String get narrationPublishedDesc =>
      'La tua narrazione è stata caricata con successo e i lettori possono ascoltarla.';

  @override
  String get micPermissionRequired => 'Permesso microfono richiesto';

  @override
  String get giftLabel => 'Regalo';

  @override
  String get bookmark => 'Aggiungi Segnalibro';

  @override
  String get bookmarkAdded => 'Segnalibro aggiunto';

  @override
  String get bookmarkRemoved => 'Segnalibro rimosso';

  @override
  String get selectGift => 'Scegli Regalo';

  @override
  String giftSent(String name) {
    return 'Regalo inviato!';
  }

  @override
  String get premiumListening => 'Ascolto Premium';

  @override
  String get noCollectionsYet => 'Ancora nessuna collezione';

  @override
  String get createFirstCollection => 'Crea la tua prima collezione!';

  @override
  String storiesCount(int count) {
    return '$count storie';
  }

  @override
  String get addedToCollection => 'Aggiunto alla collezione';

  @override
  String get removedFromCollection => 'Rimosso dalla collezione';

  @override
  String get reviewRecording => 'Rivedi Registrazione';

  @override
  String get rerecord => 'Registra di nuovo';

  @override
  String get exitRecordingTitle => 'Registrazione in Corso';

  @override
  String get exitRecordingMessage =>
      'Uscendo perderai la registrazione attuale. Sei sicuro di voler uscire?';

  @override
  String get effectAdded => 'Effetto aggiunto';

  @override
  String get cutRegions => 'Regioni Tagliate';

  @override
  String get recording => 'Registrazione';

  @override
  String get ready => 'Pronto';

  @override
  String get voiceNote => 'Nota Vocale';

  @override
  String get ecoCancellation => 'Cancellazione Eco';

  @override
  String get audioCompression => 'Compressione Audio';

  @override
  String get scriptReading => 'Lettura';

  @override
  String get scriptWriting => 'Scrittura';

  @override
  String get scriptWritingHint =>
      'Testo che gli ascoltatori seguiranno. Lascia righe vuote tra i paragrafi.';

  @override
  String get enterScriptHint => 'Scrivi il testo della storia qui...';

  @override
  String get audioEditor => 'Editor Audio';

  @override
  String get trimAudio => 'Ritaglio';

  @override
  String get audioEffects => 'Effetti Audio';

  @override
  String get fadeEffects => 'Effetti Fade';

  @override
  String get backgroundMusic => 'Sottofondo';

  @override
  String get noiseReduction => 'Riduzione Rumore';

  @override
  String get bassBoost => 'Potenziamento dei bassi';

  @override
  String get reverb => 'Riverbero';

  @override
  String get duration => 'Durata';

  @override
  String get applyChanges => 'Applica Modifiche';

  @override
  String get bgMusicRain => 'Pioggia';

  @override
  String get bgMusicForest => 'Foresta';

  @override
  String get bgMusicPiano => 'Pianoforte';

  @override
  String get bgMusicLofi => 'Lofi';

  @override
  String get bgMusicOcean => 'Oceano';

  @override
  String get bgMusicCafe => 'Caffè';

  @override
  String get equalizer => 'Equalizzatore';

  @override
  String get bass => 'Bassi';

  @override
  String get treble => 'Alti';

  @override
  String get reset => 'Resetta';

  @override
  String get addBookmark => 'Aggiungi Segnalibro';

  @override
  String get bookmarks => 'Segnalibri';

  @override
  String get noBookmarks => 'Ancora nessun segnalibro';

  @override
  String get downloadForOffline => 'Scarica Offline';

  @override
  String get downloading => 'Scaricamento...';

  @override
  String get deleteDownload => 'Elimina Download';

  @override
  String get deleteDownloadConfirm => 'Vuoi eliminare il file offline?';

  @override
  String get shareAtTime => 'Condividi questo minuto';

  @override
  String get searchWord => 'Cerca questa parola nel dizionario';

  @override
  String get chapterTitle => 'Titolo Capitolo';

  @override
  String get apply => 'Applica';

  @override
  String get maxDistance => 'Distanza Massima';

  @override
  String get defaultUserName => 'Utente';

  @override
  String get insufficientCoinsForSuperLike =>
      'Coin insufficienti per Scelta dell\'Editor!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'Storia non trovata';

  @override
  String get continueListening => 'Continua ad Ascoltare';

  @override
  String get continueReadingPrefix => 'Dove hai lasciato: ';

  @override
  String get startListening => 'INIZIA AD ASCOLTARE';

  @override
  String get minutesAbbr => 'min';

  @override
  String get audioNote => 'Nota Audio';

  @override
  String get commentAction => 'Commenta';

  @override
  String get commentNotificationTitle => 'Nuovo Commento sulla tua Storia! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username ha commentato una citazione: \"$comment\"';
  }

  @override
  String get tokenError => 'Impossibile ottenere informazioni sul token.';

  @override
  String get socialLikeNotifTitle => 'Nuovo Like';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name ha messo like a un tuo post: \"$postSnippet\"';
  }

  @override
  String get socialCommentNotifTitle => 'Nuova Risposta';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name ha risposto al tuo post: \"$commentText\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Citato';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name ha citato il tuo post: \"$quoteText\"';
  }

  @override
  String get socialRepostNotifTitle => 'Ripostato';

  @override
  String socialRepostNotifBody(String name) {
    return '$name ha ripostato il tuo post.';
  }

  @override
  String get codexCoinRateTR => '1 moneta del codice = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 moneta del codice = 0,20 ';

  @override
  String codexCoinLabel(int amount) {
    return '$amount CODICE MONETA';
  }

  @override
  String get adminPanelSubtitle => 'Gestione Sistema e Statistiche';

  @override
  String get loginRequired => 'Per favore accedi';

  @override
  String get noDrafts => 'Nessuna bozza trovata.';

  @override
  String get defaultShareText => 'Una citazione dalle storie di Codex...';

  @override
  String get requiredField => 'Questo campo è obbligatorio';

  @override
  String get passwordMismatch => 'Le password non corrispondono';

  @override
  String get other => 'Altro';

  @override
  String get postUpdated => 'Post aggiornato!';

  @override
  String get commentDeleted => 'Commento eliminato!';

  @override
  String get editComment => 'Modifica Commento';

  @override
  String get commentUpdated => 'Commento aggiornato!';

  @override
  String get userBlockedYou => 'Questo utente ti ha bloccato';

  @override
  String get unblock => 'Sblocca';

  @override
  String get premiumSubscription => 'Codice Premio';

  @override
  String get premiumActive => 'ATTIVO';

  @override
  String get premiumFeatureNoAds => 'Esperienza senza pubblicità';

  @override
  String get premiumFeatureMonthlyCoins => '45 Codex Coin ogni mese';

  @override
  String get premiumFeatureBadge => 'Badge premium esclusivo';

  @override
  String premiumExpiryDate(String date) {
    return 'Scadenza: $date';
  }

  @override
  String get purchaseButton => 'Acquista';

  @override
  String get restorePurchases => 'Ripristina acquisti';

  @override
  String get coinPackageSubtitle => 'Pacchetto Codex Coin';

  @override
  String get premiumActivated => 'Abbonamento Premium attivato! 🎉';

  @override
  String get giftReceivedTitle => 'Hai ricevuto un Regalo! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName ti ha inviato $amount Coin come regalo per \'$storyTitle\'!';
  }

  @override
  String get giftSentTitle => 'Regalo Inviato ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Hai regalato $amount Coin allo scrittore $authorName.';
  }

  @override
  String get premiumActiveTitle => 'Premium Attivo! 🌟';

  @override
  String get premiumActiveBody =>
      'Il tuo abbonamento Codex Premium è iniziato con successo. Grazie!';

  @override
  String get coinsLoadedTitle => 'Coin Caricati 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Coin sono stati aggiunti al tuo account. Buona lettura!';
  }

  @override
  String get editorsChoiceDesc => 'Cose che assolutamente non dovresti perdere';

  @override
  String get channels => 'Canali';

  @override
  String get createChannel => 'Crea Canale';

  @override
  String get channelDesc => 'Descrizione';

  @override
  String get channelNameHint => 'Es: Club del Libro';

  @override
  String get joinChannel => 'Entra nel Canale';

  @override
  String get channelMembers => 'Membri';

  @override
  String get noChannels => 'Nessun canale trovato';

  @override
  String get createChannelTitle => 'Crea Canale';

  @override
  String get noPinnedMessages => 'Nessun messaggio fissato';

  @override
  String pinnedBy(String senderName) {
    return 'Fissato da $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Modalità lenta attiva. Attendi ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Caricamento media...';

  @override
  String get shareImage => 'Condividi Immagine';

  @override
  String get shareVideo => 'Condividi Video';

  @override
  String get camera => 'Fotocamera';

  @override
  String get moderationSettings => 'Impostazioni Moderazione';

  @override
  String get slowMode => 'Modalità Lenta';

  @override
  String slowModeCooldownDesc(int seconds) {
    return 'Tempo di attesa di ${seconds}s tra i messaggi';
  }

  @override
  String get selectDuration => 'Seleziona Durata';

  @override
  String userMutedFor(String duration) {
    return 'L\'utente è stato silenziato per $duration';
  }

  @override
  String get myProfile => 'Il mio Profilo';

  @override
  String get promoteToAdmin => 'Rendi Amministratore';

  @override
  String get demoteAdmin => 'Rimuovi Amministratore';

  @override
  String get muteUser => 'Silenzia';

  @override
  String get kick => 'Espelli';

  @override
  String get ban => 'Banna';

  @override
  String get unpinMessage => 'Rimuovi Fissato';

  @override
  String get pinMessage => 'Fissa Messaggio';

  @override
  String welcomeToRoom(String roomName) {
    return 'Benvenuti nella stanza # $roomName!';
  }

  @override
  String get startConversation => 'Inizia una conversazione.';

  @override
  String get typeToSearch => 'Scrivi per cercare';

  @override
  String noResultsFor(String query) {
    return 'Nessun risultato per \"$query\"';
  }

  @override
  String get changePassword => 'Cambia Password';

  @override
  String get oldPassword => 'Vecchia Password';

  @override
  String get newPassword => 'Nuova Password';

  @override
  String get passwordRequired => 'Password richiesta';

  @override
  String get incorrectPassword => 'Password errata';

  @override
  String get passwordUpdated => 'Password aggiornata con successo';

  @override
  String enterRoomPassword(String roomName) {
    return 'Inserisci Password per #$roomName';
  }

  @override
  String get textChannels => 'CANALI TESTUALI';

  @override
  String get createTextChannel => 'Crea Canale Testuale';

  @override
  String get textChannel => 'Canale Testuale';

  @override
  String get lockedChannel => 'Canale Protetto (Con Password)';

  @override
  String get editChannel => 'Modifica Canale';

  @override
  String get channelDescription => 'Descrizione Canale';

  @override
  String get members => 'MEMBRI';

  @override
  String get online => 'IN LINEA';

  @override
  String get offline => 'OFFLINE';

  @override
  String get owner => 'Proprietario';

  @override
  String get admin => 'Ammin';

  @override
  String slowModeDesc(int seconds) {
    return 'I membri possono inviare un messaggio ogni $seconds secondi.';
  }

  @override
  String get channelCreated => 'Canale creato con successo';

  @override
  String get channelDeleted => 'Canale eliminato';

  @override
  String get deleteChannelConfirm =>
      'Sei sicuro di voler eliminare questo canale? L\'azione è irreversibile.';

  @override
  String get leaveChannelConfirm =>
      'Sei sicuro di voler lasciare questo canale?';

  @override
  String get messagePinned => 'Messaggio fissato';

  @override
  String get messageUnpinned => 'Messaggio rimosso dai fissati';

  @override
  String get searchChannels => 'Cerca Canale';

  @override
  String get searchMembers => 'Cerca Membro';

  @override
  String get noMembers => 'Nessun membro trovato';

  @override
  String get gallery => 'Galleria';

  @override
  String get copyText => 'Copia Testo';

  @override
  String get readingListCreated => 'Lista lettura creata';

  @override
  String get readingListDeleted => 'Lista lettura eliminata';

  @override
  String get addToReadingList => 'Aggiungi alla Lista Lettura';

  @override
  String get createReadingList => 'Crea Lista Lettura';

  @override
  String get publicList => 'Pubblica';

  @override
  String get privateList => 'Privata';

  @override
  String get emptyReadingList => 'Questa lista lettura è vuota';

  @override
  String get join => 'Entra';

  @override
  String get required => 'Obbligatorio';

  @override
  String get closeSearch => 'Chiudi Ricerca';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Dai un\'occhiata alla lista lettura \'$listName\' che ho creato su Codex! Contiene $count storie fantastiche.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'La mia Lista Lettura Codex: $listName';
  }

  @override
  String get noReadingListsCreated => 'Non hai ancora creato nessuna lista.';

  @override
  String get noPublicReadingLists =>
      'Questo utente non ha liste lettura pubbliche.';

  @override
  String get untitledCollection => 'Collezione senza titolo';

  @override
  String get shareList => 'Condividi Lista';

  @override
  String get addMembers => 'Aggiungi Membri';

  @override
  String get broadcastChannel => 'Annunci (Solo Admin)';

  @override
  String get broadcastRoom => 'Stanza Annunci';

  @override
  String get onlyAdminsCanPostInRoom =>
      'In questa stanza possono postare solo gli amministratori.';

  @override
  String get roomCapacity => 'Capacità Stanza';

  @override
  String get unlimited => 'Illimitata';

  @override
  String usersCount(int count) {
    return '$count Persone';
  }

  @override
  String get roomFull => 'Stanza Piena';

  @override
  String get joinRoom => 'Entra nella Stanza';

  @override
  String chapterAge(String age) {
    return '$age° Capitolo';
  }

  @override
  String get synopsis => 'Quarta di Copertina';

  @override
  String get nextBook => 'Prossimo Libro';

  @override
  String get currentlyReading => 'In Lettura';

  @override
  String get editorsChoiceAction => 'Scelta Editor';

  @override
  String matchScore(int score) {
    return '$score% Compatibilità';
  }

  @override
  String get nearby => 'Nelle vicinanze';

  @override
  String get editMatchProfile => 'Modifica Profilo Match';

  @override
  String get photosMax5 => 'Foto (Max 5)';

  @override
  String get booksReadCount => 'Libri Letti';

  @override
  String get favoriteBook => 'Il tuo libro preferito';

  @override
  String get top10Books => 'Top 10 Libri';

  @override
  String get bookLabel => 'Libro';

  @override
  String get favGenresMax5 => 'Generi Preferiti (Max 5)';

  @override
  String get max5GenresError => 'Puoi selezionare al massimo 5 generi';

  @override
  String get matchBio => 'Bio per Match';

  @override
  String get matchBioHint =>
      'Ciò che scrivi qui apparirà sulla tua scheda match...';

  @override
  String get uploadAtLeastOnePhoto => 'Devi caricare almeno 1 foto';

  @override
  String get profileSavedSuccess => 'Profilo salvato con successo';

  @override
  String get favoriteBooks => 'Libri Preferiti';

  @override
  String get removeAdsDescription =>
      'Rimuovi le pubblicità con la versione Premium!';

  @override
  String get premiumCTA => 'Dai un\'occhiata ora';

  @override
  String get reasonSameFavBook => 'Avete lo stesso libro preferito! 📖';

  @override
  String reasonCommonBooks(String books) {
    return 'Libri in comune: $books';
  }

  @override
  String reasonCommonGenres(String genres) {
    return 'Generi in comune: $genres';
  }

  @override
  String get reasonReadingSameBook => 'Legge lo stesso libro 📖';

  @override
  String get reasonNewDiscovery => 'Scopri qualcuno di nuovo 👋';

  @override
  String matchScoreCommon(String common) {
    return 'Comune: $common';
  }

  @override
  String get initialMatchMessage => 'È un match! Di\' ciao 👋';

  @override
  String get legalDisclosureTitle =>
      'Informazioni legali e clausola di esclusione della responsabilità';

  @override
  String get legalHeaderWarning =>
      'Si prega di leggere attentamente queste informazioni legali prima di utilizzare la piattaforma Codex. Assicurati di comprendere tutti i tuoi diritti e responsabilità prima di intraprendere attività di monetizzazione, regali, acquisti e abbonamenti sulla piattaforma.';

  @override
  String get legalTableOfContents => 'Sommario';

  @override
  String get legalEarningMechTitle => 'Meccanismo di guadagno';

  @override
  String get legalEarningMechContent =>
      '1. MODELLO DI GUADAGNO PER GLI AUTORI\n\nCome autore sulla piattaforma Codex, puoi guadagnare entrate attraverso i seguenti metodi:\n\n• Capitoli bloccati: puoi contrassegnare determinati capitoli della tua storia come contenuti premium. I lettori pagano monete per leggere questi capitoli.\n\n• Suggerimenti/regali: i lettori possono inviarti monete direttamente se apprezzano la tua storia.\n\n• Entrate dagli abbonamenti: gli autori abbonati al Codex godono di vantaggi speciali e ricevono una quota maggiore di entrate.\n\n2. AVVISI IMPORTANTI\n\n• I tuoi guadagni vengono calcolati al netto della commissione della piattaforma.\n• Esiste un importo minimo di prelievo (controlla la sezione delle impostazioni).\n• Le richieste di pagamento vengono elaborate entro 7-14 giorni lavorativi.\n• Potrebbe essere richiesta l\'approvazione della direzione della piattaforma.\n\n3. RESPONSABILITÀ LEGALE\n\n• Sei responsabile del tuo reddito da lavoro.\n• È necessario adempiere ai propri obblighi fiscali.\n• Codex funge solo da piattaforma intermedia.';

  @override
  String get legalGiftSystemTitle => 'Sistema di regali e mance';

  @override
  String get legalGiftSystemContent =>
      '1. COME FUNZIONA IL SISTEMA REGALI\n\nI lettori possono supportare i loro autori preferiti inviando monete:\n\n• È possibile inviare minimo 1 moneta.\n• Non esiste un limite massimo per i regali.\n• I regali inviati NON SONO RIMBORSABILI.\n\n2. PER GLI AUTORI\n\n• La commissione della piattaforma del 30% viene detratta dai regali che ricevi.\n• L\'importo residuo viene accreditato sul tuo portafoglio.\n• Puoi avviare un prelievo dal tuo portafoglio.\n\n3. PER I LETTORI\n\n• I rimborsi in monete NON POSSONO essere effettuati dopo l\'invio di un regalo.\n• Se invii un regalo alla persona sbagliata, la piattaforma non è responsabile.\n• Le transazioni relative ai regali vengono elaborate istantaneamente.\n\n4. RESPONSABILITÀ DELLA PIATTAFORMA\n\n• Codex agisce solo come intermediario nelle transazioni di regali tra gli utenti.\n• Contatta il team di supporto se si verifica un errore tecnico dopo l\'invio di un regalo.\n• La piattaforma non garantisce in nessun caso il rimborso dei regali.';

  @override
  String get legalLockedContentTitle =>
      'Contenuto bloccato e politica di acquisto';

  @override
  String get legalLockedContentContent =>
      '1. COS\'È IL CONTENUTO BLOCCATO?\n\nGli autori possono contrassegnare alcuni capitoli delle loro storie come \"Codex Original\". Questi capitoli:\n\n• Richiedi ai lettori di pagare monete per sbloccare.\n• In genere costa 5 monete per capitolo (l\'autore può apportare modifiche).\n• Sono permanentemente accessibili una volta sbloccati.\n\n2. REGOLE DI ACQUISTO\n\n• I capitoli bloccati NON POSSONO ESSERE RIMBORSATI dopo l\'acquisto.\n• Hai accesso illimitato al contenuto.\n• Contatta il team di supporto se riscontri problemi tecnici.\n\n3. UTILIZZO DELLE MONETE\n\n• La transazione di acquisto viene immediatamente detratta dal saldo delle tue monete.\n• La transazione non verrà completata se il saldo è insufficiente.\n• Puoi utilizzare la sezione Negozio per acquistare Monete.\n\n4. QUALITÀ E RESPONSABILITÀ DEI CONTENUTI\n\n• Codex NON È RESPONSABILE della qualità dei contenuti prodotti dagli autori.\n• È possibile segnalare reclami sui contenuti al team di supporto.\n• La piattaforma si riserva il diritto di rimuovere contenuti inappropriati.';

  @override
  String get legalSubscriptionTitle => 'Abbonamento e gettoniera';

  @override
  String get legalSubscriptionContent =>
      '1. SISTEMA DI MONETE DEL CODICE\n\nCoin è la valuta virtuale della piattaforma Codex:\n\n• Acquistato con soldi veri.\n• Utilizzato per sbloccare il contenuto bloccato.\n• Utilizzato per inviare suggerimenti agli autori.\n• Gli acquisti di monete NON SONO RIMBORSABILI.\n\n2. ACQUISTO DI MONETE\n\n• Acquistato tramite Google Play Store o App Store.\n• È possibile utilizzare il pagamento mobile, la carta di credito o altri metodi di pagamento.\n• Le monete acquistate vengono immediatamente caricate sul tuo conto.\n\n3. SISTEMA DI ABBONAMENTO (PER AUTORI)\n\nGli autori possono fare domanda per diventare un \'Autore abbonato al Codex\':\n\n• È richiesta l\'approvazione della direzione della piattaforma.\n• Gli autori abbonati beneficiano di tariffe di commissione più basse.\n• Offre badge speciali e vantaggi di visibilità.\n\n4. AVVERTENZE IMPORTANTI\n\n• Le monete NON POSSONO ESSERE CONVERTITE in denaro reale (è possibile prelevare solo i guadagni degli autori).\n• Se elimini il tuo account, le monete non utilizzate NON SARANNO RIMBORSATE.\n• Il saldo delle tue monete non ha data di scadenza.';

  @override
  String get legalCommissionTitle => 'Commissione piattaforma';

  @override
  String get legalCommissionContent =>
      '1. TASSI DI COMMISSIONE\n\nLa piattaforma Codex prende commissioni dalle seguenti transazioni:\n\n• Dalle vendite dei capitoli bloccati: 30%\n• Da mance/regali: 30%\n• Queste tariffe potrebbero cambiare (gli utenti verranno avvisati in anticipo).\n\n2. CALCOLO DELLA COMMISSIONE\n\nEsempio:\n• Un lettore invia 10 Monete come mancia.\n• Commissione della piattaforma: 3 monete (30%)\n• Accreditato sul portafoglio dell\'autore: 7 Monete\n\n3. PERCHÉ VIENE ADDEBITATA LA COMMISSIONE?\n\n• Costi del server\n• Sviluppo e manutenzione di applicazioni\n• Commissioni per l\'elaborazione dei pagamenti\n• Assistenza clienti e moderazione\n• Sicurezza e protezione dei dati\n\n4. VANTAGGI DELL\'ABBONAMENTO\n\nI tassi di commissione sono più bassi per gli autori abbonati al Codex:\n\n• Commissione standard: 30%\n• Commissione autore abbonato: 20% (può essere determinata dopo la richiesta)\n\n5. TRASPARENZA\n\n• Puoi visualizzare i dettagli della commissione dalla schermata del tuo portafoglio.\n• L\'importo dei guadagni netti viene mostrato per ogni transazione.';

  @override
  String get legalDisclaimerTitle => 'Disclaimer';

  @override
  String get legalDisclaimerContent =>
      '1. RESPONSABILITÀ DELLA PIATTAFORMA\n\nLa piattaforma del Codice:\n\n• Agisce solo come piattaforma INTERMEDIARIA tra gli utenti.\n• NON È RESPONSABILE dei contenuti prodotti dagli utenti.\n• Fornisce solo l\'infrastruttura tecnica per le transazioni finanziarie tra utenti.\n\n2. RESPONSABILITÀ SUI CONTENUTI\n\n• Gli autori dichiarano di possedere i diritti d\'autore sui contenuti che producono.\n• Codex NON È RESPONSABILE per i contenuti che violano il copyright.\n• I contenuti segnalati vengono esaminati e rimossi se necessario.\n\n3. PAGAMENTO E RESPONSABILITÀ FINANZIARIA\n\n• La piattaforma utilizza servizi di terze parti per le transazioni di pagamento (Google Play, App Store).\n• Si applicano i termini e le condizioni di questi servizi.\n• Codex non è responsabile per errori tecnici durante le transazioni di pagamento (ma fornisce supporto).\n\n4. INTERRUZIONI DEL SERVIZIO\n\n• La piattaforma potrebbe essere temporaneamente fuori servizio a causa di manutenzione o emergenze.\n• Gli utenti verranno avvisati in anticipo quando possibile.\n• La piattaforma non è responsabile per perdite dovute a interruzioni del servizio.\n\n5. RESPONSABILITÀ DELL\'UTENTE\n\n• TU sei responsabile della sicurezza del tuo account.\n• Non condividere la tua password con nessuno.\n• Contattare immediatamente il team di supporto in caso di accesso non autorizzato.\n\n6. AVVERTENZE LEGALI\n\n• L\'utilizzo della piattaforma è interamente a rischio e pericolo dell\'utente.\n• Codex non fornisce garanzie (garanzia di servizio, garanzia di guadagno, ecc.).\n• La piattaforma si riserva il diritto di apportare modifiche come richiesto dalle normative legali.';

  @override
  String get legalTaxTitle => 'Responsabilità fiscale';

  @override
  String get legalTaxContent =>
      '1. RESPONSABILITÀ FISCALE DELL\'UTENTE\n\n⚠️ IMPORTANTE: la responsabilità fiscale per TUTTI I REDDITI che guadagni attraverso la piattaforma Codex appartiene a TE.\n\n• La piattaforma NON presenta dichiarazioni dei redditi per tuo conto.\n• DEVI dichiarare i tuoi guadagni secondo la legislazione fiscale locale.\n• Codex NON fornisce servizi di consulenza fiscale.\n\n2. DOCUMENTI DI REDDITO\n\n• Puoi scaricare la cronologia delle transazioni dalla schermata del tuo portafoglio.\n• Questi documenti possono essere utilizzati per la dichiarazione dei redditi.\n• Contattare il team di supporto per richieste di documenti più dettagliate.\n\n3. UTENTI INTERNAZIONALI\n\n• Sei obbligato a rispettare le leggi fiscali del tuo Paese.\n• Codex NON È RESPONSABILE delle normative fiscali internazionali.\n• Potrebbe essere necessario pagare le tasse secondo le leggi del paese in cui percepisci il reddito.\n\n4. RESPONSABILITÀ FISCALE\n\n• Potrebbe essere necessario diventare un contribuente quando si supera una determinata soglia di reddito.\n• Ti consigliamo di consultare l\'ufficio delle imposte locale o un consulente finanziario in merito.\n\n5. REGISTRAZIONI DELLA PIATTAFORMA\n\n• Il Codex può condividere informazioni con le autorità fiscali quando richiesto dalla legge.\n• Tutte le transazioni vengono registrate.\n• Si consiglia vivamente di effettuare transazioni trasparenti e legali.\n\n6. RACCOMANDAZIONI\n\n• Tenere registri regolari delle entrate e delle uscite.\n• Tieni traccia dei tuoi guadagni in un account separato.\n• Ottieni supporto professionale in materia fiscale.\n• Adempiere puntualmente ai vostri obblighi legali.';

  @override
  String get legalRefundTitle => 'Politica di rimborso';

  @override
  String get legalRefundContent =>
      '1. POLITICA GENERALE DI RIMBORSO\n\n⚠️ MOLTO IMPORTANTE: I MONETE e i contenuti digitali acquistati sulla piattaforma Codex NON SONO RIMBORSABILI.\n\nMotivi:\n• Consegna immediata di contenuti digitali\n• Il contenuto consumato non può essere restituito\n• Sostenibilità operativa della piattaforma\n\n2. PRODOTTI NON RIMBORSABILI\n\n• Pacchetti di monete acquistati\n• Capitoli della storia sbloccati\n• Inviato suggerimenti/regali\n• Funzionalità premium utilizzate\n\n3. CASI ECCEZIONALI\n\nPuoi richiedere un rimborso solo nelle seguenti situazioni:\n\n• Se è stato effettuato un doppio pagamento a causa di un errore tecnico\n• Se la transazione di acquisto è stata completata ma il contenuto non è stato consegnato\n• Se una transazione non autorizzata è stata effettuata dal tuo conto a causa di un accesso non autorizzato\n\n4. PROCESSO DI RICHIESTA DI RIMBORSO\n\nSe ti trovi in una situazione eccezionale:\n\n• Contattare il team di supporto\n• Fornire i dettagli della transazione (data, importo, ID transazione)\n• Inviare screenshot e prove\n• Risposta entro 7-14 giorni lavorativi\n\n5. RIMBORSI APP STORE/GOOGLE PLAY\n\n• Le richieste di rimborso per gli acquisti di Coin devono essere effettuate allo store pertinente (App Store o Google Play).\n• Il Codex è soggetto alle politiche di rimborso di questi negozi.\n• Le politiche del negozio possono variare.\n\n6. IL NOSTRO AVVERTIMENTO\n\nPrima di effettuare un acquisto:\n• Controlla attentamente cosa stai acquistando\n• Verificare l\'importo e il prezzo delle monete\n• Ricorda che non è possibile effettuare rimborsi\n• Contatta prima il team di supporto se hai domande';

  @override
  String get legalUserRightsTitle => 'Diritti degli utenti e privacy dei dati';

  @override
  String get legalUserRightsContent =>
      '1. KVKK E PRIVACY DEI DATI\n\nCodex protegge i dati degli utenti ai sensi della KVKK (legge sulla protezione dei dati personali) e del GDPR (regolamento generale europeo sulla protezione dei dati).\n\n• I tuoi dati personali sono crittografati\n• Non condiviso con terzi senza autorizzazione\n• Memorizzati su server sicuri\n\n2. DIRITTI DELL\'UTENTE\n\nI tuoi diritti come utenti:\n\n• Diritto di accesso ai tuoi dati\n• Diritto di richiedere la rettifica dei dati\n• Diritto di richiedere la cancellazione dei dati (\"Diritto all\'oblio\")\n• Diritto alla portabilità dei dati\n• Diritto di opposizione ai processi decisionali automatizzati\n\n3. RACCOLTA E UTILIZZO DEI DATI\n\nIl Codex raccoglie i seguenti dati:\n\n• Informazioni sull\'account (e-mail, nome utente)\n• Informazioni sul profilo (biografia, foto)\n• Dati di utilizzo (abitudini di lettura, Mi piace)\n• Cronologia delle transazioni (acquisti, guadagni)\n\nQuesti dati vengono utilizzati per:\n• Fornitura e miglioramento del servizio\n• Sistema di raccomandazioni personalizzato\n• Sicurezza e prevenzione delle frodi\n• Adempiere agli obblighi di legge\n\n4. COOKIE\n\n• La piattaforma utilizza i cookie per migliorare l\'esperienza dell\'utente\n• Cookie essenziali: necessari per la funzionalità dell\'applicazione\n• Cookie analitici: utilizzati per statistiche di utilizzo\n• È possibile gestire le preferenze sui cookie dalle impostazioni\n\n5. CANCELLAZIONE DELL\'ACCOUNT\n\nPuoi eliminare il tuo account in qualsiasi momento:\n\n• Utilizzare Impostazioni > opzione Elimina account\n• Recupero possibile entro 30 giorni\n• TUTTI i tuoi dati verranno cancellati PERMANENTEMENTE dopo 30 giorni\n• Il saldo delle monete non utilizzate NON VIENE RIMBORSATO\n\n6. SICUREZZA DEI DATI\n\nCodex protegge i tuoi dati:\n\n• Utilizzando la crittografia SSL/TLS\n• Condurre controlli di sicurezza regolari\n• Monitoraggio e blocco degli accessi non autorizzati\n• Applicazione regolare degli aggiornamenti di sicurezza\n\n7. CONTATTACI PER SUPPORTO\n\nPer domande sulla privacy dei dati o sui tuoi diritti utente:\n• Sistema di supporto in-app\n• E-mail: support@codexapp.com\n• Per l\'Informativa sulla privacy: Impostazioni > Informativa sulla privacy\n\n8. CAMBIAMENTI POLITICI\n\n• Codex si riserva il diritto di aggiornare queste informazioni legali\n• Gli utenti verranno informati dei cambiamenti significativi\n• Si raccomanda una revisione regolare di questa pagina';

  @override
  String get legalFooterText =>
      'Queste informazioni legali spiegano i diritti e le responsabilità tuoi e della piattaforma durante l\'utilizzo della piattaforma Codex. In caso di domande o dubbi, contattare il nostro team di supporto.';

  @override
  String get legalLastUpdated => 'Ultimo aggiornamento: febbraio 2026';

  @override
  String get legalAndDisclaimer => 'Note legali e responsabilità';

  @override
  String get noBioYet => 'Nessuna biografia ancora aggiunta.';

  @override
  String get currentPassword => 'password attuale';

  @override
  String get wrongPassword => 'La password attuale è sbagliata.';

  @override
  String get likedYourPost => 'mi è piaciuto il tuo post';

  @override
  String get commentedOnYourPost => 'ha commentato il tuo post';

  @override
  String get repliedToYourLine => 'risposto alla tua linea';

  @override
  String get sentYouAGift => 'ti ha mandato un regalo';

  @override
  String get repostedYourPost => 'ripubblicato il tuo post';

  @override
  String get repliedToYourPost => 'risposto al tuo post';

  @override
  String get mentionedYou => 'ti ho menzionato';

  @override
  String get publishedANewStory => 'ha pubblicato una nuova storia';

  @override
  String get publishedANewChapter => 'pubblicato un nuovo capitolo';

  @override
  String get codexChatTitle => 'Parla con Codex';

  @override
  String get codexChatSubtitle => 'Chatta con i personaggi';

  @override
  String get codexChatBadge => 'IA';

  @override
  String get codexPreparing => 'Preparazione di Codex...';

  @override
  String get codexActivate => 'Attiva Codex';

  @override
  String get codexLoadingInfo =>
      'Caricamento del motore Codex. Succede solo una volta.';

  @override
  String get codexFirstTimeInfo =>
      'Devo scaricare il motore Codex sul tuo telefono (~2.5 GB) per chattare con i personaggi. Si scarica una volta e funziona completamente offline.';

  @override
  String get stopDownload => 'Ferma download';

  @override
  String get codexOfflineSupport => 'Internet non richiesto dopo il download';

  @override
  String get poweredByCodex => 'Propulso da Codex';

  @override
  String get aboutCodex => 'Informazioni su Codex';

  @override
  String get codexDescription =>
      'Codex è un motore di IA proprietario sviluppato specificamente per Codex Story. Tutta l\'elaborazione avviene direttamente sul tuo dispositivo.';

  @override
  String get codexLabelEngine => '🚀 Motore';

  @override
  String get codexLabelPrivacy => '🔒Privacy';

  @override
  String get codexLabelInternet => '🌐Internet';

  @override
  String get codexLabelChat => '💬 Chatta';

  @override
  String get codexStatusUnlimitedChat => 'Messaggistica illimitata';

  @override
  String get codexStatusPrivacyInfo => 'I dati non lasciano mai il dispositivo';

  @override
  String get codexStatusNoInternet => 'Non richiesto (Completamente offline)';

  @override
  String get codexStatusCheckingDevice => 'Verifica del dispositivo...';

  @override
  String get codexStatusCheckingModel => 'Verifica del file del modello...';

  @override
  String get codexStatusLoadingContext =>
      'Caricamento capitoli e contesto del personaggio...';

  @override
  String get codexStatusStartingSession => 'Avvio sessione personaggio...';

  @override
  String get codexToChatWith => 'per chattare con';

  @override
  String codexChatHint(String characterName) {
    return 'Parla con $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'File del modello non trovato. Scarica prima.';

  @override
  String get storyWorldTitle => 'Mondo della storia';

  @override
  String get charactersTab => 'Caratteri';

  @override
  String get glossaryTab => 'Glossario';

  @override
  String get timelineTab => 'Cronologia';

  @override
  String get factionsTab => 'Fazioni';

  @override
  String get worldMapTab => 'Mappa del mondo';

  @override
  String get relationMapTab => 'Mappa delle relazioni';

  @override
  String get factionName => 'Nome della fazione';

  @override
  String get factionMotto => 'Motto';

  @override
  String get factionMottoHint => 'Esempio: L\'unione fa la forza...';

  @override
  String get factionDescription => 'Descrizione';

  @override
  String get factionColor => 'Colore';

  @override
  String get factionMembers => 'Membri';

  @override
  String get addFaction => 'Aggiungi fazione';

  @override
  String get editFaction => 'Modifica fazione';

  @override
  String get noFactionsYet => 'Nessuna fazione ancora aggiunta.';

  @override
  String get selectMembers => 'Seleziona Membri';

  @override
  String memberCount(int count) {
    return '$count Membri';
  }

  @override
  String get addRelation => 'Aggiungi relazione';

  @override
  String get editRelation => 'Modifica relazione';

  @override
  String get relationType => 'Tipo';

  @override
  String get relationRomantic => '❤️Romantico';

  @override
  String get relationEnemy => '⚔️ Nemico';

  @override
  String get relationFamily => '👨‍👩‍👧 Famiglia';

  @override
  String get relationAlly => '🤝 Alleato';

  @override
  String get relationRival => '🔥Rivale';

  @override
  String get relationMentor => '🎓 Mentore';

  @override
  String get relationBetrayal => '💔 Tradimento';

  @override
  String get relationServant => '🛡️ Servo';

  @override
  String get relationPolitical => '🏛️ Politico';

  @override
  String get relationMysterious => '❓Misterioso';

  @override
  String get relationDescription => 'Descrizione';

  @override
  String get relationStrength => 'Forza relazionale';

  @override
  String get relationDirection => 'Direzione';

  @override
  String get oneWay => 'Senso Unico';

  @override
  String get twoWay => 'A due vie';

  @override
  String get showAll => 'Tutto';

  @override
  String get connections => 'connessioni';

  @override
  String get noRelationsYet =>
      'Nessuna relazione tra i personaggi è stata ancora aggiunta.';

  @override
  String get selectCharacter => 'Seleziona Carattere';

  @override
  String get fromCharacter => 'Da';

  @override
  String get toCharacter => 'A';

  @override
  String get characterStatus => 'Stato';

  @override
  String get statusAlive => 'Vivo';

  @override
  String get statusDead => 'Morto';

  @override
  String get statusMissing => 'Mancante';

  @override
  String get statusUnknown => 'Sconosciuto';

  @override
  String get firstAppearance => 'Prima apparizione';

  @override
  String get firstAppearanceHint => 'Esempio: capitolo 3';

  @override
  String get personalityTraits => 'Tratti della personalità';

  @override
  String get addTrait => 'Aggiungi tratto';

  @override
  String get traitName => 'Nome del tratto';

  @override
  String get traitNameHint => 'Es: coraggio';

  @override
  String get traitValue => 'Valore (1-10)';

  @override
  String get characterGallery => 'Galleria dei personaggi';

  @override
  String get addImage => 'Aggiungi immagine';

  @override
  String get characterProfile => 'Profilo del personaggio';

  @override
  String get worldMap => 'Mappa del mondo';

  @override
  String get uploadMap => 'Carica mappa';

  @override
  String get addPin => 'Aggiungi puntina';

  @override
  String get editPin => 'Modifica segnaposto';

  @override
  String get pinTitle => 'Nome della posizione';

  @override
  String get pinDescription => 'Descrizione della posizione';

  @override
  String get noPinsYet => 'Nessun segnaposto ancora aggiunto.';

  @override
  String get noMapYet => 'Nessuna mappa del mondo ancora caricata.';

  @override
  String get tapToAddPin => 'Tocca sulla mappa per aggiungere un segnaposto';

  @override
  String get authorControls => 'Controlli dell\'autore';

  @override
  String get visibilitySettings => 'Impostazioni di visibilità';

  @override
  String get hideItem => 'Nascondere';

  @override
  String get showItem => 'Spettacolo';

  @override
  String get spoilerProtection => 'Protezione spoiler';

  @override
  String get visibleAfterChapter => 'Visibile dopo il capitolo';

  @override
  String get worldStats => 'Statistiche mondiali';

  @override
  String get hiddenItems => 'Oggetti nascosti';

  @override
  String get visibleItems => 'Elementi visibili';

  @override
  String get exploreWorld => 'Esplora il mondo';

  @override
  String get worldBuilding => 'Costruzione del mondo';

  @override
  String get noContentYet => 'Nessun contenuto ancora aggiunto.';

  @override
  String get writeToCreateStory => 'Scrivi per creare una storia';

  @override
  String get recordToCreateStory => 'Registra per creare una storia';

  @override
  String get voiceNoteManagementDesc =>
      'C\'è una nota vocale allegata alla tua storia. Cosa ti piacerebbe fare?';

  @override
  String get draftAutoLoaded => 'Bozza caricata automaticamente';

  @override
  String get draftFound => 'Bozza trovata';

  @override
  String get draftRestoreQuestion =>
      'Hai una bozza non salvata. Vuoi caricarlo?';

  @override
  String get noDelete => 'No, elimina';

  @override
  String get yesLoad => 'Sì, carica';

  @override
  String get selectHint => 'Selezionare...';

  @override
  String get currentMembers => 'Membri attuali';

  @override
  String get charactersCount => 'count Caratteri';

  @override
  String get wordCountLabel => 'count Parole';

  @override
  String get overview => 'Panoramica';

  @override
  String get analytics => 'Analitica';

  @override
  String get quickLook => 'Sguardo veloce';

  @override
  String get likesNoun => 'Mi piace';

  @override
  String get commentsNoun => 'Commenti';

  @override
  String get libraryNoun => 'Biblioteca';

  @override
  String get authorNoteTab => 'Nota dell\'autore';

  @override
  String get storyTip => 'Suggerimento per la storia';

  @override
  String get dashboardAuthorNoteDesc =>
      'Assicurati che l\'immagine di copertina sia di alta qualità. I lettori cliccano su copertine attraenti il ​​40% in più.';

  @override
  String get formatInteractive => 'Storia interattiva';

  @override
  String get formatStandard => 'Standard';

  @override
  String get interactiveStoryDesc =>
      'Crea una narrativa interattiva con percorsi ramificati e finali diversi in base alle scelte del lettore.';

  @override
  String get standardStoryDesc =>
      'Esperienza di lettura lineare tradizionale scritta capitolo per capitolo.';

  @override
  String get nodes => 'Nodi';

  @override
  String get roadmap => 'Tabella di marcia';

  @override
  String get howToWriteInteractive => 'Come scrivere una storia interattiva?';

  @override
  String get howToWriteStep1Title => 'Crea nodo iniziale';

  @override
  String get howToWriteStep1Desc =>
      'Il primo nodo che aggiungi diventa il punto di ingresso della storia.';

  @override
  String get howToWriteStep2Title => 'Scrivi il testo della storia';

  @override
  String get howToWriteStep2Desc =>
      'Scrivi i paragrafi che il lettore vedrà all\'interno del nodo.';

  @override
  String get howToWriteStep3Title => 'Aggiungi opzioni decisionali';

  @override
  String get howToWriteStep3Desc =>
      'Aggiungi pulsanti come \"Vai a sinistra\", \"Vai a destra\" per il lettore.';

  @override
  String get howToWriteStep4Title => 'Collega i nodi insieme';

  @override
  String get howToWriteStep4Desc =>
      'Seleziona a quale nodo porta ogni decisione.';

  @override
  String get howToWriteStep5Title => 'Imposta punti finali';

  @override
  String get howToWriteStep5Desc =>
      'Contrassegna i nodi in cui termina la storia come \"Punto finale\".';

  @override
  String get gotItClose => 'Capito, vicino';

  @override
  String get totalNodes => 'Nodi totali';

  @override
  String get endPoints => 'Punti finali';

  @override
  String get noChoiceNodes => 'Nessuna scelta';

  @override
  String get unlinkedOptions => 'Scollegato';

  @override
  String get fullyLinked => 'Completamente collegato';

  @override
  String get missingLink => 'Collegamento mancante';

  @override
  String get noOptions => 'Nessuna opzione';

  @override
  String get endNode => 'Fine nodo';

  @override
  String get unlinked => 'Scollegato';

  @override
  String get notSet => 'Non impostato';

  @override
  String nodeOptions(int count) {
    return 'Opzioni: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Sei sicuro di voler eliminare questo nodo e le opzioni collegate?';

  @override
  String get treeStartNode => 'Avvia nodo';

  @override
  String get treeNormalNode => 'Nodo regolare';

  @override
  String get treeEndNode => 'Fine nodo';

  @override
  String get treeWarning => 'Mancante/Errore';

  @override
  String routeTo(String target) {
    return 'Obiettivo: $target';
  }

  @override
  String get nodeEditor => 'Editor dei nodi';

  @override
  String get addNode => 'Aggiungi nuovo nodo';

  @override
  String get editNode => 'Modifica nodo';

  @override
  String get nodeTitle => 'Titolo del nodo';

  @override
  String get nodeContent => 'Contenuto della storia';

  @override
  String get nodeTitleHint => 'Esempio: La Foresta Oscura';

  @override
  String get nodeContentHint =>
      'Cosa succede in questa parte della storia? Descrivi la scena...';

  @override
  String get nodeIsEnd => 'È questo un punto FINE?';

  @override
  String get nodeIsEndDesc =>
      'Se selezionato, non viene fornita alcuna opzione e la storia finisce qui.';

  @override
  String get options => 'Opzioni';

  @override
  String get addOption => 'Aggiungi opzione';

  @override
  String get optionTextHint =>
      'Esempio: addentrarsi più in profondità nella foresta';

  @override
  String get targetNodeNotSet => 'Nodo di destinazione non impostato';

  @override
  String targetNodeSet(String target) {
    return 'Obiettivo: $target';
  }

  @override
  String get selectTargetNode => 'Seleziona Nodo di destinazione';

  @override
  String get nodeStartStart => 'Ricominciare';

  @override
  String nodeTransitions(int count) {
    return 'Passaggio $count';
  }

  @override
  String get decisionRequired => 'Decisione richiesta:';

  @override
  String get noOptionForReader =>
      'Nessuna opzione aggiunta per il lettore qui.';

  @override
  String get optionNotLinked =>
      'Questa opzione non è ancora collegata a nessun nodo!';

  @override
  String get storyEnd => 'LA FINE';

  @override
  String storyEndSteps(int count) {
    return 'Hai raggiunto questo finale in $count passi!';
  }

  @override
  String get storyEndChoices =>
      'Le tue scelte ti hanno portato a questo finale.';

  @override
  String get playAgainDiff => 'Gioca di nuovo con scelte diverse';

  @override
  String get badgeInteractive => 'INTERATTIVO';

  @override
  String get badgeDuet => 'DUETTO';

  @override
  String get badgeAudioBook => 'AUDIOLIBRO';

  @override
  String get likeLoginRequired => 'Devi accedere per mettere mi piace.';

  @override
  String get giftLoginRequired =>
      'Devi effettuare il login per inviare un regalo.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Monete inviate all\'autore! Grazie 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Impossibile inviare il regalo: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Si è verificato un errore: $error';
  }

  @override
  String get targetNodeNotFound => 'Nodo di destinazione non trovato.';

  @override
  String get noDataFound => 'Nessun dato trovato.';

  @override
  String get goBack => 'Torna indietro';

  @override
  String welcomeUser(String name) {
    return 'Benvenuto, $name';
  }

  @override
  String get writeJourneyReady =>
      'Cosa puoi fare oggi nel tuo viaggio come autore?';

  @override
  String get coAuthors => 'Coautori';

  @override
  String get addCoAuthor => 'Aggiungere';

  @override
  String get noCoAuthorsYet => 'Nessun coautore ancora.';

  @override
  String get searchUserHint => 'Cerca con nome utente...';

  @override
  String get coAuthorInviteTitle => 'Invito del coautore';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName added you as a co-author to the story \'$storyTitle\'!';
  }

  @override
  String get unnamedStory => 'Storia senza nome';

  @override
  String get anonymousWriter => 'Uno scrittore';

  @override
  String currentlyEditing(String name) {
    return 'Attualmente in fase di modifica: $name';
  }

  @override
  String get unnamedCoAuthor => 'Coautore';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Ti consigliamo di lasciare almeno 3 capitoli liberi per Codex Originals. Se i lettori apprezzano i primi capitoli, vorranno acquistare il resto della storia.';

  @override
  String get swipeUpForNextCody => 'Scorri verso l\'alto per il prossimo Cody';

  @override
  String get featuresSection => 'CARATTERISTICHE';

  @override
  String get codexWrapped => 'Codice avvolto';

  @override
  String get codexWrappedDesc => 'Il riepilogo della tua lettura annuale';

  @override
  String get readingChallenges => 'Le sfide della lettura';

  @override
  String get readingChallengesDesc => 'Stabilisci i tuoi obiettivi di lettura';

  @override
  String get writingStreak => 'Striscia di scrittura';

  @override
  String get writingStreakDesc =>
      'Tieni traccia della tua abitudine quotidiana di scrittura';

  @override
  String get bookClubs => 'Club del libro';

  @override
  String get bookClubsDesc => 'Leggere e discutere insieme';

  @override
  String get writingMarathon => '';

  @override
  String get writingMarathonDesc => '';

  @override
  String get wrappedLoading => '';

  @override
  String get wrappedNoData => '';

  @override
  String get wrappedNoDataDesc =>
      'Continua a leggere e scrivere per sbloccare il tuo Codex Wrapped!';

  @override
  String get wrappedSwipe => '';

  @override
  String wrappedYourYear(int year) {
    return '$year Era il tuo anno!';
  }

  @override
  String get wrappedStoriesRead => 'storie lette';

  @override
  String get wrappedTopGenre => 'Genere migliore';

  @override
  String get wrappedTopGenreDesc => 'Il genere che ti ha rubato il cuore';

  @override
  String get wrappedReadingTime => 'Tempo di lettura totale';

  @override
  String get wrappedReadingTimeDesc => 'ore trascorse a tuffarsi nelle storie';

  @override
  String get wrappedWordsRead => 'Maratona delle parole';

  @override
  String get wrappedWordsReadDesc => 'parole lette';

  @override
  String get wrappedWriterSoul => 'L\'anima dello scrittore';

  @override
  String get wrappedWriterSoulDesc => 'parole scritte';

  @override
  String wrappedPercentile(int percentile) {
    return 'Sei nel top $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Tra i lettori del Codice';

  @override
  String get wrappedLongestStreak => 'Serie più lunga';

  @override
  String get wrappedLongestStreakDesc =>
      'giorni consecutivi di scrittura: fantastico!';

  @override
  String get quizTitle => 'Quale personaggio sei?';

  @override
  String get quizDesc => 'Rispondi al quiz sulla personalità!';

  @override
  String get quizYouAre => 'Sei...';

  @override
  String quizShareText(String name) {
    return 'Ho $name! Quale personaggio sei? #Codice';
  }

  @override
  String get quizChatBtn => 'Chiacchierata';

  @override
  String get quoteStudioTitle => 'Scheda preventivo';

  @override
  String get quoteStudioShareBtn => 'Condividere';

  @override
  String get quoteCardTitle => 'Scheda preventivo';

  @override
  String get quoteShare => 'Condividere';

  @override
  String get challengesTitle => 'Le sfide della lettura';

  @override
  String get challengesEmpty => 'Nessun obiettivo ancora fissato';

  @override
  String get challengesEmptyDesc =>
      'Stabilisci obiettivi di lettura per aumentare la tua motivazione!';

  @override
  String get challengesAddGoal => 'Aggiungi obiettivo';

  @override
  String get challengesPickGoal => 'Scegli un obiettivo';

  @override
  String get challengesSetTarget => 'Imposta il tuo obiettivo';

  @override
  String challengesGoalSet(int target) {
    return 'Obiettivo fissato: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Obiettivo di lettura';
  }

  @override
  String get challengeGenreExplorer => 'Esploratore di generi';

  @override
  String get challengeNewAuthors => 'Scoperta di nuovi autori';

  @override
  String get challengeReadingMarathon => 'Maratona di lettura';

  @override
  String get challengeChapterHunter => 'Cacciatore di capitoli';

  @override
  String get streakTitle => 'Striscia di scrittura';

  @override
  String get streakDaysInRow => 'giorni di fila';

  @override
  String streakLongest(int days) {
    return 'Più lungo: $days giorni';
  }

  @override
  String get streakCalendar => 'Scrivere il calendario';

  @override
  String get streakDailyGoal => 'Obiettivo quotidiano';

  @override
  String get streakRecordStreak => 'Serie di record';

  @override
  String get streakFreezing => 'La serie è congelata!';

  @override
  String get streakFreezingDesc =>
      'Non hai scritto oggi. Salva la tua serie per 10 monete!';

  @override
  String get streakRescue => 'Salvare';

  @override
  String get streakRescued => 'Striscia salvata! 🔥';

  @override
  String get streakNotEnoughCoins => 'Monete insufficienti';

  @override
  String get streakLessLabel => 'Meno';

  @override
  String get streakMoreLabel => 'Di più';

  @override
  String get streakWords => 'Parole';

  @override
  String get bookClubTitle => 'Club del libro';

  @override
  String get bookClubDiscover => 'Scoprire';

  @override
  String get bookClubMine => 'I miei club';

  @override
  String get bookClubCreate => 'Crea club';

  @override
  String get bookClubJoin => 'Giuntura';

  @override
  String get bookClubJoined => 'Iscritto al club! 🎉';

  @override
  String get bookClubCreated => 'Club creato! 🎉';

  @override
  String get bookClubNoClubs => 'Nessun club ancora. Crea il primo!';

  @override
  String get bookClubNoJoined => 'Non sei ancora iscritto a nessun club';

  @override
  String get bookClubName => 'Nome del club';

  @override
  String get bookClubDescription => 'Descrizione';

  @override
  String get bookClubStoryId => 'ID storia (facoltativo)';

  @override
  String bookClubMembers(int count) {
    return '$count membri';
  }

  @override
  String get liveReadingTitle => 'Lettura dal vivo';

  @override
  String get liveLabel => 'VIVERE';

  @override
  String get liveListeners => 'ascoltatori';

  @override
  String get liveYouAreReading => 'Stai leggendo';

  @override
  String get liveYouAreListening => 'Ascolto';

  @override
  String get liveReading => 'Stai leggendo';

  @override
  String get liveListening => 'Ascolto';

  @override
  String get liveWriteMsg => 'Scrivi un messaggio...';

  @override
  String get liveChatHint => 'Digita un messaggio...';

  @override
  String get liveSessionEnded => 'La sessione è terminata';

  @override
  String get betaReaderTitle => 'Seleziona Lettori beta';

  @override
  String get betaReaderInfo =>
      'I lettori selezionati possono leggere e commentare il capitolo prima che venga pubblicato. Puoi selezionare fino a 5 persone.';

  @override
  String betaReaderSend(int count) {
    return 'Invia ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Inviato ai $count lettori beta! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Nessun follower trovato';

  @override
  String get betaInviteTitle => '📝 Invito alla lettura beta';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'You\'ve been invited to read \"$storyTitle\" — $chapterTitle before it\'s published!';
  }

  @override
  String get marathonTitle => 'Maratona di scrittura';

  @override
  String get marathonStyle => 'Stile NaNoWriMo';

  @override
  String get marathonActiveEvents => 'Eventi attivi';

  @override
  String get marathonLeaderboard => '🏆 Classifica';

  @override
  String get marathonNoEvents => 'Nessun evento attivo in questo momento';

  @override
  String get marathonComingSoon => 'A novembre inizia la grande maratona!';

  @override
  String get marathonJoin => 'Giuntura';

  @override
  String marathonTargetWords(int target) {
    return 'Obiettivo: $target parole';
  }

  @override
  String get marathonJoined => 'Ti sei iscritto alla maratona! ✍️';

  @override
  String get marathonWords => 'parole';

  @override
  String marathonTarget(int count) {
    return 'Obiettivo: $count parole';
  }

  @override
  String marathonWordCount(int count) {
    return '$count parole';
  }

  @override
  String get giftChapterTitle => '🎁 Regalo episodio!';

  @override
  String get giftChapterPrice => 'Per 5 monete';

  @override
  String get giftSearchUser => 'Cerca utente...';

  @override
  String get giftSendBtn => 'Invia 🎁';

  @override
  String get giftNotEnoughCoins => 'Monete insufficienti';

  @override
  String get giftAlreadyOwned => 'Questo utente possiede già questo capitolo';

  @override
  String get giftNotifTitle => '🎁 Regalo del capitolo!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender gifted you the chapter \"$chapter\"!';
  }

  @override
  String get audioComments => 'Commenti audio';

  @override
  String get audioCommentsRecord => 'Documentazione';

  @override
  String get audioCommentsStop => 'Fermare';

  @override
  String get audioCommentsEmpty =>
      'Nessun commento audio ancora. Sii il primo! 🎙️';

  @override
  String get audioCommentAdded => 'Commento audio aggiunto!';

  @override
  String get spoilerLabel => '⚠️ Spoiler: tocca per rivelare';

  @override
  String purchaseBuyAll(int price) {
    return 'Acquista tutto ($price monete)';
  }

  @override
  String get purchaseBuyAllDesc =>
      'Sblocca tutti i capitoli contemporaneamente';

  @override
  String get purchaseBuyAllTitle => 'Acquista tutti i capitoli';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Sblocca tutti i capitoli per $price monete? (sconto del 20%!)';
  }

  @override
  String get purchaseBuyBtn => 'ACQUISTARE';

  @override
  String get purchaseSuccess => 'Tutti i capitoli sbloccati! 🎉';

  @override
  String get pdfExportTitle => 'Scarica come PDF';

  @override
  String get pdfExportDesc => 'Leggi la storia offline';

  @override
  String get pdfGenerating => 'Generazione PDF...';

  @override
  String get pdfGenerateError => 'Impossibile generare PDF';

  @override
  String get voiceMappingTitle => 'Mappatura vocale';

  @override
  String get voiceMappingSave => 'Salva';

  @override
  String get voiceMappingInfo =>
      'Seleziona una voce diversa per ogni personaggio. Durante la lettura del TTS i dialoghi verranno letti con la voce mappata.';

  @override
  String get voiceMappingSaved => 'Mappature vocali salvate! 🎙️';

  @override
  String get voiceMappingNarrator => 'Narratore';

  @override
  String get fanficLabel => 'Fantascienza';

  @override
  String get fanficOriginalStory => 'Storia originale';

  @override
  String get fanficBadge => 'FANTASIA';

  @override
  String get fanficCreateLabel => 'È una fan fiction?';

  @override
  String get fanficSelectOriginal => 'Seleziona la storia originale';

  @override
  String get storyViews => 'Viste';

  @override
  String get storyLikes => 'Mi piace';

  @override
  String get storyStatus => 'Stato';

  @override
  String get storyCompleted => 'Completato';

  @override
  String get storyOngoing => 'In corso';

  @override
  String get storyCopyright => 'Copyright';

  @override
  String get storyAllRightsReserved => 'Tutti i diritti riservati';

  @override
  String get storyTargetAudience => 'Pubblico target';

  @override
  String get storyGeneral => 'Generale';

  @override
  String storyChapter(int num) {
    return 'Capitolo $num';
  }

  @override
  String get settingsLibrary => 'Biblioteca';

  @override
  String get editorPicksManagement => 'Gestione delle scelte della redazione';

  @override
  String get editorPicksAddList => 'Aggiungi elenco';

  @override
  String get editorPicksCreateNew => 'Crea nuovo';

  @override
  String get editorPicksShowOnHome => 'Mostra su Home';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Quando questa funzione è disattivata, i pronostici non verranno visualizzati nella home page.';

  @override
  String get editorPicksNoneYet => 'Nessuna scelta dell\'editore ancora';

  @override
  String get editorPicksGetStarted =>
      'Inizia con \"Aggiungi elenco\" o \"Crea nuovo\"';

  @override
  String get editorPicksUntitled => 'Senza titolo';

  @override
  String get editorPicksUnknown => 'Sconosciuto';

  @override
  String editorPicksStoryCount(int count) {
    return '$count storie';
  }

  @override
  String get editorPicksDeactivate => 'Disattivare';

  @override
  String get editorPicksActivate => 'Attivare';

  @override
  String get editorPicksChangePriority => 'Cambia priorità';

  @override
  String get editorPicksEdit => 'Modificare';

  @override
  String get editorPicksDeleteLabel => 'Eliminare';

  @override
  String get editorPicksPriorityHint => 'Priorità (più alta = in alto)';

  @override
  String get editorPicksCancel => 'CANCELLARE';

  @override
  String get editorPicksSave => 'SALVA';

  @override
  String get editorPicksDeleteTitle => 'Elimina prelievo';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" verrà eliminato. Sei sicuro?';
  }

  @override
  String get editorPicksDeleteButton => 'ELIMINARE';

  @override
  String get editorPicksImportPublicLists => 'Importa elenchi pubblici';

  @override
  String get editorPicksNoPublicLists =>
      'Nessun elenco di letture pubbliche trovato';

  @override
  String get editorPicksUnnamed => 'Senza nome';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $count stories';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" aggiunto alle scelte dell\'editore!';
  }

  @override
  String get editorPicksDefaultCurator => 'Redattori del Codice';

  @override
  String get editorPicksNewPickTitle => 'La scelta del nuovo redattore';

  @override
  String get editorPicksTitleLabel => 'Titolo';

  @override
  String get editorPicksTitleHint => 'Per i giorni di pioggia...';

  @override
  String get editorPicksCuratorLabel => 'Nome dell\'editore';

  @override
  String get editorPicksCoverUrlLabel => 'URL di copertina (facoltativo)';

  @override
  String get editorPicksTagsLabel => 'Tag (separati da virgole)';

  @override
  String get editorPicksTagsHint => 'romantico, avventura';

  @override
  String get editorPicksCreateButton => 'CREARE';

  @override
  String get editorPicksCreatedSuccess => 'Nuova scelta creata!';

  @override
  String get editorPicksEditTitle => 'Modifica Scegli';

  @override
  String get editorPicksCoverUrlShort => 'URL della copertina';

  @override
  String get editorPicksTagsShortLabel => 'Tag (virgola)';

  @override
  String get editorPicksUpdateButton => 'AGGIORNAMENTO';

  @override
  String get editorPicksSectionTitle => 'Scelte dell\'editore';

  @override
  String get storyDnaTitle => 'Il DNA della tua storia';

  @override
  String get storyDnaSubtitle => 'Le tue abitudini di lettura';

  @override
  String get writerStories => 'Storie';

  @override
  String get writerReads => 'Legge';

  @override
  String get writerFollowers => 'Seguaci';

  @override
  String get searchInStories => 'Cerca nelle storie...';

  @override
  String get collaboratorsTab => 'Collaboratori';

  @override
  String get quickActions => 'Azioni rapide';

  @override
  String get previewAction => 'Anteprima';

  @override
  String get finishAction => 'Fine';

  @override
  String get continueAction => 'Continuare';

  @override
  String get mapTab => 'Mappa';

  @override
  String get relationsTab => 'Relazioni';

  @override
  String get detailedAnalysis => 'Analisi dettagliata';

  @override
  String get analyticsSubtitle =>
      'Scopri la performance e il pubblico della tua storia.';

  @override
  String get editMetadata => 'Modifica metadati';

  @override
  String get markAsCompleted => 'Contrassegna come completato';

  @override
  String get markAsOngoing => 'Segna come In corso';

  @override
  String get dangerZone => 'Zona pericolosa';

  @override
  String get deleteStoryPermanently => 'Elimina la storia in modo permanente';

  @override
  String get globalRanking => 'CLASSIFICA GLOBALE';

  @override
  String get newAudioChapterTitle => 'Nuovo capitolo audio';

  @override
  String get untitledStory => 'Senza titolo';

  @override
  String get anAuthor => 'Un autore';

  @override
  String get tapToContinue => 'Tocca per continuare';

  @override
  String get deleteDraft => 'Elimina bozza';

  @override
  String get deleteDraftConfirm =>
      'Sei sicuro di voler eliminare definitivamente questa bozza?';

  @override
  String get deleteAction => 'Eliminare';

  @override
  String get analysisTab => 'Analisi';

  @override
  String get notEnoughChaptersForAnalysis =>
      'Capitoli insufficienti per l\'analisi.';

  @override
  String get engagementScore => 'Punteggio di coinvolgimento';

  @override
  String get readingConsistency => 'Coerenza di lettura';

  @override
  String get chapterTransitionRate => 'Tasso di transizione del capitolo (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Gestisci abbonamento';

  @override
  String get mySubscribers => 'I miei abbonati';

  @override
  String get mySubscribersDesc => 'Visualizza i tuoi iscritti';

  @override
  String get appearance => 'Aspetto';

  @override
  String get mySubscriptionsTitle => 'I miei abbonamenti';

  @override
  String get webVersionBeta => 'VERSIONE WEB (BETA)';

  @override
  String get webServer => 'Server Web';

  @override
  String webServerRunning(String url) {
    return 'In esecuzione: $url';
  }

  @override
  String get webServerDesc => 'Scrivi le tue storie dal browser desktop';

  @override
  String get addressCopied => 'Indirizzo copiato negli appunti!';

  @override
  String get webVersionTitle => 'Versione Web del Codice';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'La versione web del Codex è attualmente in versione beta e in fase di sviluppo attivo. Questa funzionalità è disponibile esclusivamente per gli autori che utilizzano l\'app.';

  @override
  String get whyWebVersion => 'Perché la versione Web?';

  @override
  String get webFeature1 =>
      'Scrivi comodamente su un grande schermo: usa l\'ampio schermo del tuo desktop e la tastiera completa per scrivere le tue storie in modo molto più efficiente.';

  @override
  String get webFeature2 =>
      'Sincronizzazione istantanea: tutto ciò che scrivi sul tuo telefono o sul Web appare immediatamente sull\'altra piattaforma.';

  @override
  String get webFeature3 =>
      'Esperienza di scrittura professionale: porta la tua esperienza di autore a un livello superiore con un editor più ampio, una barra degli strumenti avanzata e un\'interfaccia personalizzata per il desktop.';

  @override
  String get connectionInfo => 'Informazioni sulla connessione';

  @override
  String get connectionDesc =>
      'Apri l\'indirizzo riportato sopra nel browser del tuo computer. Il telefono e il computer devono trovarsi sulla stessa rete Wi-Fi.';

  @override
  String get betaWarning =>
      'Alcune funzionalità potrebbero essere limitate durante la versione beta o potrebbero verificarsi errori imprevisti. Supporta 13 lingue diverse ma potrebbero mancare delle traduzioni. Il tuo feedback è molto prezioso per noi.';

  @override
  String get okButton => 'OK';

  @override
  String get themeTitle => 'tema';

  @override
  String get themeLight => 'Leggero';

  @override
  String get themeDark => 'Buio';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get chooseTheme => 'Scegli il tema';

  @override
  String get followDeviceSetting => 'Segui le impostazioni del dispositivo';

  @override
  String get brightTheme => 'Tema luminoso';

  @override
  String get darkThemeDesc => 'Tema oscuro';

  @override
  String get wrappedTotalReadTime => 'Tempo di lettura totale';

  @override
  String get wrappedReadHoursDesc => 'ore immerse nelle storie';

  @override
  String get wrappedWordMarathon => 'Maratona delle parole';

  @override
  String get wrappedAuthorSoul => 'Anima d\'autore';

  @override
  String get wrappedWordsWrittenDesc => 'parole scritte';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Superiore $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Tra i lettori del Codice';

  @override
  String wrappedStreakDays(int days) {
    return '$days giorni';
  }

  @override
  String get wrappedStreakDesc => 'ha scritto consecutivamente: fantastico!';

  @override
  String get wrappedKeepExploring => 'Continua a esplorare!';

  @override
  String get challengeYearlyBooksDesc => 'Quante storie leggerai quest\'anno?';

  @override
  String get challengeMonthlyGenres => 'Esploratore di generi';

  @override
  String get challengeMonthlyGenresDesc =>
      'Leggi storie di generi diversi questo mese';

  @override
  String get challengeNewAuthorsDesc => 'Scopri nuovi autori quest\'anno';

  @override
  String get challengeReadingHours => 'Maratona di lettura';

  @override
  String get challengeReadingHoursDesc => 'Quante ore leggerai quest\'anno?';

  @override
  String get challengeChaptersRead => 'Cacciatore di capitoli';

  @override
  String get challengeChaptersReadDesc =>
      'Quanti capitoli finirai quest\'anno?';

  @override
  String get challengeTypeTitle1 => 'Obiettivo di lettura annuale';

  @override
  String get challengeTypeTitle2 => 'Esploratore di generi';

  @override
  String get challengeTypeTitle3 => 'Scoperta di nuovi autori';

  @override
  String get challengeTypeTitle4 => 'Maratona di lettura';

  @override
  String get challengeTypeTitle5 => 'Cacciatore di capitoli';

  @override
  String get challengeTypeDesc1 => 'leggere storie';

  @override
  String get challengeTypeDesc2 => 'scoprire generi diversi';

  @override
  String get challengeTypeDesc3 => 'scoprire nuovi autori';

  @override
  String get challengeTypeDesc4 => 'ore di lettura';

  @override
  String get challengeTypeDesc5 => 'finire i capitoli';

  @override
  String get bookClubNotStarted => 'Non ancora iniziato';

  @override
  String get bookClubDefaultName => 'Circolo del libro';

  @override
  String get bookClubWeek1 => 'Settimana 1';

  @override
  String get challengeDefault => 'Sfida';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Digitando...';

  @override
  String get startChatConversation =>
      'Invia il primo messaggio per avviare la conversazione.';

  @override
  String get chatBubblePost => 'Inviare';

  @override
  String get chatBubblePostNotFound => 'Messaggio non trovato';

  @override
  String get chatBubbleAnonymous => 'Anonimo';

  @override
  String get chatBubbleStory => 'Storia';

  @override
  String get chatBubbleRead => 'Leggere';

  @override
  String get errorLoadingContent =>
      'Errore durante il caricamento del contenuto.';

  @override
  String get newLikeTitle => 'Nuovo Mi piace!';

  @override
  String chapterWithNumber(int number) {
    return 'Capitolo $number';
  }

  @override
  String get nextChapter => 'PROSSIMO CAPITOLO';

  @override
  String get prevChapter => 'CAPITOLO PRECEDENTE';

  @override
  String get shareSelectedText => 'Condividi il testo selezionato';

  @override
  String get selectTextFirst => 'Seleziona prima il testo';

  @override
  String get shareAsDiscussionDescription =>
      'Condividi come post nelle discussioni';

  @override
  String get shareStoryToFriendDescription => 'Invia la storia come messaggio';

  @override
  String get selectTextToShare => 'Seleziona il testo da condividere';

  @override
  String get autoArrange => 'Disposizione automatica';

  @override
  String get factionPowerInfluence => 'Valori di potere e influenza';

  @override
  String get factionPower => 'Energia';

  @override
  String get factionInfluence => 'Influenza';

  @override
  String get factionLeader => 'Leader della fazione';

  @override
  String get factionLeaderRole => 'Leader';

  @override
  String get factionNoLeaderSelected => 'Nessun leader selezionato';

  @override
  String get factionNoLeader => 'Nessun leader';

  @override
  String get factionNoMembers => 'Non ci sono ancora membri in questa fazione.';

  @override
  String factionPowerPercent(String value) {
    return 'Potere della fazione: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Influenza: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Capo: $name';
  }

  @override
  String get factionPowerLabel => 'Energia';

  @override
  String get factionInfluenceLabel => 'Influenza';

  @override
  String get timelineDateLabel => 'Data/Ora';

  @override
  String get mapLoadError => 'Impossibile caricare la mappa (CORS/Rete)';

  @override
  String get mapCartographyPanel => 'PANNELLO CARTOGRAFICO';

  @override
  String get mapAllLocations => 'Tutte le località';

  @override
  String get mapNoLocationsFound => 'Nessuna posizione trovata.';

  @override
  String get mapPinLocationType => 'Tipo di posizione';

  @override
  String get mapPinDefault => 'Punto standard';

  @override
  String get mapPinCastle => 'Castello/Roccaforte';

  @override
  String get mapPinCity => 'Città/Insediamento';

  @override
  String get mapPinForest => 'Foresta/Regione';

  @override
  String get mapPinDungeon => 'Prigione/Cantina';

  @override
  String get mapPinTemple => 'Tempio/Area Sacra';

  @override
  String get relationTreeView => 'Albero genealogico';

  @override
  String get relationNetworkView => 'Rete di relazioni';

  @override
  String generationLevel(int level) {
    return 'Generazione $level';
  }

  @override
  String get spouse => 'Coniuge';

  @override
  String get siblings => 'Fratelli';

  @override
  String get descendants => 'Discendenti';

  @override
  String get ancestors => 'Antenati';

  @override
  String get familyTreeTab => 'Albero genealogico';

  @override
  String get moreFamilyTrees => 'Di più';

  @override
  String get createFamilyTree => 'Crea albero genealogico';

  @override
  String get familyTreeName => 'Cognome';

  @override
  String get familyTreeNameHint => 'per esempio. Famiglia Crawley';

  @override
  String get addFamilyMember => 'Aggiungi membro';

  @override
  String get editFamilyMember => 'Modifica membro';

  @override
  String get memberName => 'Nome';

  @override
  String get memberNameHint => 'Inserisci il nome della persona';

  @override
  String get relatedTo => 'Relativo a';

  @override
  String get relationLabelTitle => 'Relazione';

  @override
  String get relationLabelHint =>
      'per esempio. Figlio, figlia, coniuge, nipote...';

  @override
  String get familyFounder => 'Fondatore della famiglia';

  @override
  String get noFamilyTreesYet => 'Nessun albero genealogico ancora creato.';

  @override
  String get noMembersYet =>
      'Nessun membro ancora in questo albero.\nInizia aggiungendo il fondatore.';

  @override
  String get deleteFamilyTree => 'Elimina l\'albero genealogico';

  @override
  String get deleteMember => 'Elimina membro';

  @override
  String get familyTreeDeleteConfirm =>
      'Sei sicuro di voler eliminare questo albero genealogico e tutti i suoi membri?';

  @override
  String get memberDeleteConfirm =>
      'Sei sicuro di voler eliminare questo membro?';

  @override
  String get familyTreeCreated => 'Creato l\'albero genealogico.';

  @override
  String get selectNone => 'Nessuno (antenato radice)';

  @override
  String get founderLabel => 'Fondatore';

  @override
  String get swipeUpDiscover => 'Scorri verso l\'alto per scoprire';

  @override
  String get postSaved => 'Messaggio salvato!';

  @override
  String get postUnsaved => 'Post rimosso da quello salvato.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Scorrimenti giornalieri verso sinistra: $count';
  }

  @override
  String get matchEveryone => 'Tutti';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Shared Interest: $genre $emoji';
  }

  @override
  String get sharedFictionTaste => 'Gusto di narrativa condivisa ✍️';

  @override
  String get authorCompatibility => 'Compatibilità autore ✨';

  @override
  String get itsAMatch => 'È UNA PARTITA! 🎉';

  @override
  String get icebreakerPrompt =>
      'Rompighiaccio: chiedi loro:\n\"Cosa ti ispira di più quando scrivi?\" ✍️';

  @override
  String get addBook => 'Aggiungi libro';

  @override
  String get matchProfilePreviewReason => 'Anteprima del profilo ✨';

  @override
  String get profileDefaultName => 'Nome';

  @override
  String get genrePsychology => 'Psicologia';

  @override
  String get genrePersonalGrowth => 'Crescita personale';

  @override
  String get focusModeTitle => 'Modalità Concentrazione (Pomodoro)';

  @override
  String get focusModeTooltip => 'Modalità Concentrazione (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Imposta il tuo tempo di lettura e resta concentrato. Guadagnerai 25 XP allo scadere del tempo!';

  @override
  String get focusModeComplete =>
      'Hai completato la Modalità Concentrazione con successo! Hai guadagnato 25 XP.';

  @override
  String get focusModeCongrats => 'Congratulazioni!';

  @override
  String get focusModeClose => 'Chiudi';

  @override
  String get focusModePause => 'Pausa';

  @override
  String get focusModeResume => 'Riprendi';

  @override
  String get focusModeStop => 'Termina';

  @override
  String get focusModeTestLabel => '10 Sec (Modalità Test)';

  @override
  String focusModeMinutes(int minutes) {
    return '${minutes}Min';
  }

  @override
  String get messagesTab => 'Messaggi';

  @override
  String get newDiscussion => 'NUOVA DISCUSSIONE';

  @override
  String get filters => 'FILTRI';

  @override
  String get allPosts => 'Tutti i post';

  @override
  String get popularTopics => 'Argomenti popolari';

  @override
  String get myPosts => 'I miei post';

  @override
  String get communityFeed => 'Feed della comunità';

  @override
  String get searchDiscussionsHint => 'Cerca discussioni...';

  @override
  String get popupAnnouncements => 'Annunci popup';

  @override
  String get popupAnnouncementsDesc =>
      'Gestisci i popup di annunci personalizzati visualizzati dagli utenti all\'avvio dell\'app e del Web.';

  @override
  String get newPopupAnnouncement => 'Nuovo annuncio popup';

  @override
  String get editPopupAnnouncement => 'Modifica annuncio';

  @override
  String get popupTitle => 'Titolo dell\'annuncio';

  @override
  String get popupMessage => 'Messaggio di annuncio';

  @override
  String get popupImageUrl => 'URL immagine banner (facoltativo)';

  @override
  String get popupButtonText => 'Testo del pulsante';

  @override
  String get popupActionUrl => 'Collegamento all\'azione (URL - facoltativo)';

  @override
  String get popupActiveDays => 'Durata della visualizzazione';

  @override
  String get popupPlatform => 'Piattaforma di destinazione';

  @override
  String get popupAllPlatforms => 'Tutte le piattaforme';

  @override
  String get popupOnlyMobile => 'Solo cellulari';

  @override
  String get popupOnlyWeb => 'Solo Web';

  @override
  String get popupPublishNow => 'Pubblica ora';

  @override
  String get popupAutoTranslateAll => 'Traduci in tutte le lingue';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Tradotto automaticamente con successo in 13 lingue! Controlla le schede da rivedere.';

  @override
  String get popupPreview => 'Anteprima';

  @override
  String get popupPreviewMode => 'Modalità di anteprima (test amministrativo)';

  @override
  String get popupStatistics => 'Statistiche';

  @override
  String get popupViews => 'Viste';

  @override
  String get popupClicks => 'Clic';

  @override
  String get popupCtr => 'Percentuale di clic (CTR)';

  @override
  String get popupRemainingDays => 'Durata rimanente';

  @override
  String get popupUnlimited => 'Illimitato/Indefinito';

  @override
  String get popupResetStats => 'Reimposta statistiche';

  @override
  String get popupDeleteConfirm =>
      'Sei sicuro di voler eliminare questo annuncio?';

  @override
  String get popupResetStatsConfirm =>
      'Sei sicuro di voler reimpostare i contatori statistici?';

  @override
  String get popupNoAnnouncements => 'Nessun annuncio popup ancora aggiunto.';

  @override
  String get popupInspectNow => 'Ispeziona ora';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Per abbonarsi all\'autore e accedere ai contenuti premium, utilizzare l\'app mobile Codex.';

  @override
  String get subscriptionRequiredNotice =>
      'La richiesta di abbonamento non è approvata o attiva.';

  @override
  String get directMessages => 'Messaggi diretti';

  @override
  String get selectChatToStart =>
      'Seleziona una conversazione dall\'elenco per iniziare a chattare.';

  @override
  String get searchChats => 'Cerca chat o utenti...';

  @override
  String get typeYourMessage => 'Digita un messaggio...';

  @override
  String get onlineNow => 'In linea';

  @override
  String get adminPortal => 'Portale di amministrazione del Codice';

  @override
  String get adminPortalSubtitle =>
      'Centro completo di gestione di sistemi, contenuti e utenti';

  @override
  String get creativeCommons => 'Creative Commons (Attribuzione)';

  @override
  String get hikayeyiSil => 'Elimina storia';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Invia notifiche di fiori emoji in base alla lingua del dispositivo degli utenti.';

  @override
  String get profilBasariylaTamamlandi => 'Profilo completato con successo!';

  @override
  String get yetkisizErisim => '⛔ ACCESSO NON AUTORIZZATO';

  @override
  String get yeniHikayeBaslat => 'Inizia una nuova storia';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Immagine grande che apparirà nella parte superiore del tuo profilo. Consigliato: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Notifica inviata al conteggio utente!';

  @override
  String get buHikayeYetiskinIcerik =>
      'Questa storia contiene contenuti per adulti.';

  @override
  String get gider => 'VA';

  @override
  String get dugumKaydedildi => 'Il nodo viene salvato.';

  @override
  String get str1Bolum => '1 episodio';

  @override
  String get yeniBolumYaz => 'Scrivi un nuovo capitolo';

  @override
  String get hikayeYayinlansinMi => 'Pubblicare la storia?';

  @override
  String get kanalBulunamadi => 'Canale non trovato.';

  @override
  String get str7Gun1Hafta => '7 giorni (1 settimana)';

  @override
  String get hataNexterror => 'Errore: next.error';

  @override
  String get paraKazanmaSatinAlma =>
      'Guadagnare soldi, acquisti e responsabilità';

  @override
  String get istatistiklerSifirlandi =>
      'Le statistiche sono state ripristinate.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Ancora nessun commento.\\nSii il primo a commentare!';

  @override
  String get ellerSerbestAkilliKaydirma =>
      'Scorrimento intelligente a mani libere';

  @override
  String get bolumBasligiYazin => 'Scrivi il titolo della sezione...';

  @override
  String get hikayeyiSil1 => 'ELIMINA STORIA';

  @override
  String get bosBolumEkle => 'Aggiungi sezione vuota';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Non puoi inviare regali alla tua storia!';

  @override
  String get ortalamaOkumaSuresi => 'TEMPO MEDIO DI LETTURA';

  @override
  String get kapakFotografiGuncellendi => 'Foto di copertina aggiornata!';

  @override
  String get buHikayeIcinHediye =>
      'La funzione di invio dei regali non è attiva per questa storia.';

  @override
  String get henuzTartismaBulunmuyor => 'Non ci sono ancora discussioni';

  @override
  String get girisYapmalisiniz => 'Devi effettuare il login.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Il mago ha preparato la tua avventura!';

  @override
  String get magazaUrunIdSku => 'ID prodotto del negozio (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'INVIA UNA NOTIFICA A TUTTI GLI UTENTI';

  @override
  String get bolumleriYonet => 'Gestisci sezioni';

  @override
  String get girisYapmanizGerekiyor => 'È necessario effettuare l\'accesso';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Man mano che aggiungi nodi, la mappa stradale verrà creata automaticamente.';

  @override
  String get islemYapiliyor => 'Transazione in corso...';

  @override
  String get ulkeDagilimi => '🌍DISTRIBUZIONE PER PAESE';

  @override
  String get tarihformatdatedata => 'DATA: _formatDate(dati[';

  @override
  String get metinKopyalandi => 'Testo copiato';

  @override
  String get secenekI1Orn => 'Opzione i + 1 (Es: sposta a sinistra)';

  @override
  String get profilFotografi => 'Foto del profilo';

  @override
  String get sonGuncellenen => 'Ultimo aggiornamento';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'Il file audio è stato caricato con successo.';

  @override
  String get buyut => 'ingrandire';

  @override
  String get hikayeBasariylaSilindi =>
      'La storia è stata eliminata con successo.';

  @override
  String get henuzKullaniciDilVerisi =>
      'Non ci sono ancora dati sulla lingua dell\'utente.';

  @override
  String get codexYoneticiKonsolu => 'Console di amministrazione del Codice';

  @override
  String get str30Gun1Ay => '30 giorni (1 mese)';

  @override
  String get sesEsleme => 'Corrispondenza vocale';

  @override
  String get pleaseSelectAChannel => 'Seleziona un\'immagine del canale';

  @override
  String get coinMiktari => 'IMPORTO DELLA MONETA';

  @override
  String get siralamayiGuncelle => 'Aggiorna classifica';

  @override
  String get str2026CodexTumHaklari =>
      '© 2026 Codice. Tutti i diritti riservati.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Il tuo voto è stato registrato con successo! Il destino della storia è in fase di definizione.';

  @override
  String get gelir => 'REDDITO';

  @override
  String get birMesajYazinGondermek =>
      'Digita un messaggio... (Invio per inviare, Maiusc+Invio per una nuova riga)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Gestisci la sicurezza del tuo account e le preferenze dell\'utente.';

  @override
  String get profilFotografiGuncellendi => 'Foto del profilo aggiornata!';

  @override
  String get profiliGor => 'Vedi Profilo';

  @override
  String get gelismisOzellikler => 'FUNZIONI AVANZATE';

  @override
  String get sekmeBulunamadi => 'Scheda non trovata';

  @override
  String get appleGirisHatasiE => 'Errore di accesso Apple: e';

  @override
  String get profiliGoruntule => 'Visualizza profilo';

  @override
  String get detayIcinTikla => 'Fare clic per i dettagli';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Attiva/disattiva le funzionalità AI per tutti gli utenti.';

  @override
  String get str1BuradanBasla => '1. INIZIA DA QUI';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Sei sicuro di voler uscire dal tuo account?';

  @override
  String get ornekAlintiEkle => '🎲 Aggiungi un preventivo di esempio';

  @override
  String get str3Gun => '3 giorni';

  @override
  String get hikayeDallanmaHaritasi => 'Mappa di ramificazione della storia';

  @override
  String get enCokOkunan10 => 'Le 10 storie più lette';

  @override
  String get yazarVeyaKullaniciAra => 'Cerca autore o utente...';

  @override
  String get buyuMaceraOkulVe =>
      'Universi magici, avventurosi, scolastici e immersivi';

  @override
  String get ornCodex32Buyuk =>
      'Esempio: aggiornamento principale del Codex 3.2!';

  @override
  String get yeniBolumOlusturVe => 'Crea e monta una nuova partizione';

  @override
  String get otomatikTaslakOlusturur => 'Crea automaticamente bozze';

  @override
  String get yorumunuzuYazin => 'Scrivi il tuo commento...';

  @override
  String get lutfenBirHikayeSecin => 'Per favore scegli una storia.';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'Pubblica come storia a pagamento';

  @override
  String get degistir => 'Cambiare';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Notifica inviata per contare l\'utente nelle lingue[selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi => 'Nessun file trovato da riprodurre';

  @override
  String get yoneticiPaneliniAc => 'Apri il Pannello di amministrazione';

  @override
  String get siralama => 'Ordina per';

  @override
  String get henuzMesajinizYok => 'Non hai ancora messaggi';

  @override
  String get str10801620Onerilir => 'Consigliato 1080×1620';

  @override
  String get okumaHizi => 'Velocità di lettura';

  @override
  String get lutfenEnAzBir =>
      'Si prega di compilare il titolo e il testo dell\'annuncio in almeno una lingua.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Link di riferimento (URL - comune per tutte le lingue)';

  @override
  String get str14Gun2Hafta => '14 giorni (2 settimane)';

  @override
  String get str10Bolum => '10 episodi';

  @override
  String get henuzCinsiyetVerisiBulunmuyor =>
      'Non ci sono ancora dati sul genere.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Regole della piattaforma, termini di utilizzo e politiche sulla privacy.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Avatar circolare che apparirà nelle tue storie e nei tuoi commenti.';

  @override
  String get sehirDagilimi => '🏙️DISTRIBUZIONE CITTADINA';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Invia notifica a tutti gli utenti.';

  @override
  String get tumHayaletVerileriSiler =>
      'Elimina tutti i dati fantasma e sincronizza i contatori con i dati reali.';

  @override
  String get altin => 'oro';

  @override
  String get enCokBegenilen => 'Più apprezzato';

  @override
  String get magazaUrunId => 'NEGOZIO ID PRODOTTO';

  @override
  String get enFazla2Secenek => 'Massimo 2 opzioni';

  @override
  String get kisaBirAltNot =>
      'Puoi aggiungere una breve nota a piè di pagina o un contesto.';

  @override
  String get kapakResmiSec => 'Seleziona Immagine di copertina';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Testo dell\'annuncio da mostrare agli utenti...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Sei sicuro di voler eliminare questa sezione? Questa azione non può essere annullata.';

  @override
  String get nasilYapilir => 'Come fare?';

  @override
  String get dileOzelBildirim => 'AVVISO SPECIFICO SULLA LINGUA';

  @override
  String get fotografYuklenemediE => 'Impossibile caricare la foto: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Nuova sezione creata e collegata: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Nessun messaggio è stato ancora inviato al canale.';

  @override
  String get ozelBirArkaPlan =>
      'Carica una foto di sfondo personalizzata o personalizza le sfumature di colore.';

  @override
  String get yeniDuyuru => 'NUOVO ANNUNCIO';

  @override
  String get str90Gun3Ay => '90 giorni (3 mesi)';

  @override
  String get duyuruSilindi => 'L\'annuncio è stato cancellato.';

  @override
  String get hataSnapshoterror => 'Errore: snapshot.errore';

  @override
  String get yorumGonderilemedi => 'Impossibile inviare il commento.';

  @override
  String get duyuruyuSil => 'Elimina annuncio';

  @override
  String get buHikayeyeIlkYorumu => 'Sii il primo a commentare questa storia!';

  @override
  String get ilkBolumuYaz => 'Scrivi il primo capitolo';

  @override
  String get gelismisDuzenleyici => 'Redattore avanzato';

  @override
  String get bildirimIcerigi => 'Contenuto della notifica';

  @override
  String get bolumBasligi => 'Titolo della sezione...';

  @override
  String get buHikayeninTelifHaklari =>
      'I diritti d\'autore di questa storia appartengono a me.';

  @override
  String get coinMiktari1 => 'Quantità di monete';

  @override
  String get sesEslemeleriKaydedildi => 'Partite vocali registrate!';

  @override
  String get str3YazarNotuAciklama =>
      '3. Nota/Descrizione dell\'autore (facoltativa)';

  @override
  String get kirpBaslangic => 'Inizio taglio';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Guadagna dai tuoi lavori, aumenta il tuo status di autore e partecipa agli eventi.';

  @override
  String get enCokOkunan => 'I più letti';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Annuncio pop-up multilingue pubblicato con successo!';

  @override
  String get sesliOkumaTts => 'Leggi ad alta voce (TTS)';

  @override
  String get fiyatCurrencysym => 'PREZZO (currencySym)';

  @override
  String get onizleTest => 'Anteprima (prova)';

  @override
  String get ceviriHatasiE => 'Errore di traduzione: e';

  @override
  String get hataE => 'Errore: es';

  @override
  String get sesDosyasiSecilirkenHata =>
      'Errore nella selezione del file audio: e';

  @override
  String get konumAlinamadiE => 'Impossibile ottenere la posizione: e';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'Le riparazioni salvano i dati della sequenza.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Consegnato con successo a tutti gli utenti.';

  @override
  String get anaSayfayaDon => 'Ritorna alla pagina iniziale';

  @override
  String get yeniSohbetBaslat => 'Avvia una nuova chat';

  @override
  String get satis => 'VENDITA';

  @override
  String get vazgec => 'Annulla';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Scrivi una frase o una citazione incisiva che attiri l\'attenzione dei lettori.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Esegui l\'upgrade per un\'esperienza senza pubblicità, episodi esclusivi e altro ancora.';

  @override
  String get koleksiyonAdi => 'Nome della raccolta...';

  @override
  String get yeniYorum => 'Nuovo commento';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'La tua storia diventerà visibile ai lettori. Vuoi continuare?';

  @override
  String get kucult => 'ridurre';

  @override
  String get sistemOnarildiResult => '✅ Sistema riparato: risultato[';

  @override
  String get topluSistemMesaji => 'Messaggio di sistema in blocco';

  @override
  String get str365Gun1Yil => '365 giorni (1 anno)';

  @override
  String get burasiHenuzBaglanmadi => 'Questo posto non è ancora connesso!';

  @override
  String get dileOzelTopluBildirim =>
      'Notifica collettiva specifica della lingua';

  @override
  String get mesajIcerigi => 'Contenuto del messaggio';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Episodi che puoi ascoltare da doppiatori esperti';

  @override
  String get ayarlarYakindaEklenecek =>
      'Le impostazioni verranno aggiunte presto';

  @override
  String get simdiYukselt => 'AGGIORNA ORA';

  @override
  String get yorumBegenisi => 'Commenta Mi piace';

  @override
  String get oynatmaHatasiE => 'Errore di riproduzione: e';

  @override
  String get gorselAfisUrlIstege =>
      'URL immagine/banner (facoltativo - comune)';

  @override
  String get hemenBaslayalim => 'Iniziamo ora!';

  @override
  String get gecersizGorselUrl => '⚠️ URL dell\'immagine non valido';

  @override
  String get ileri => 'Avanti';

  @override
  String get gumus => 'argento';

  @override
  String get yazarlar => 'Autori';

  @override
  String get siteyeDon => 'Ritorna al sito';

  @override
  String get destekYaniti => 'Risposta del supporto';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'Condividi le citazioni nel feed di scoperta';

  @override
  String get str1HikayeBaglantisiIstege =>
      '1. Collegamento alla storia (facoltativo)';

  @override
  String get usernameStreakGunSeri =>
      '@nomeutente • 🔥 serie del giorno della serie • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Rinnovato automaticamente mensilmente';

  @override
  String get ornIncele => 'Esempio: recensione';

  @override
  String get yetiskinIcerik18 => 'Contenuti per adulti (18+)';

  @override
  String get yorumunuzGonderildi => 'Il tuo commento è stato inviato!';

  @override
  String get baskaBirHikayedenIlham => 'Ispirato da un\'altra storia';

  @override
  String get baslikVeIcerikBos =>
      'Il titolo e il contenuto non possono essere vuoti!';

  @override
  String get lutfenOnceBirDilde =>
      'Per favore scrivi prima il titolo e il messaggio in una lingua, poi traduci automaticamente.';

  @override
  String get herkeseGonder => 'INVIA A TUTTI';

  @override
  String get kapakFotografi => 'Foto di copertina';

  @override
  String get cikar => 'RIMUOVERE';

  @override
  String get henuzYasVerisiBulunmuyor => 'Non ci sono ancora dati sull\'età.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Titolo (kLanguageNames[selectedLangTab] ?? selezionatoLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'Inserisci una citazione o un testo teaser.';

  @override
  String get mesajiniz => 'Il tuo messaggio...';

  @override
  String get hataOlustuE => 'Si è verificato un errore: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Le notifiche vengono inviate...';

  @override
  String get yalnizcaCodex => 'Solo Codice';

  @override
  String get toplulugunEnCokOkudugu =>
      'Le storie di cui la comunità legge e parla di più';

  @override
  String get ortakliktanCikar => 'Uscire dal partenariato';

  @override
  String get bolumKaydedildi => 'Episodio registrato';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Accedi agli strumenti di amministrazione, moderazione, finanza e vetrina del sistema.';

  @override
  String get alintilandi => 'Citato';

  @override
  String get dahaFazlaGor => 'Vedi di più';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'Inizia con la procedura guidata (introduzione + 2 finali)';

  @override
  String get str1Gun => '1 giorno';

  @override
  String get gorselGonder => 'Invia immagine';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'NON CI SONO DOMANDE DI ABBONAMENTO IN PENDENTE.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Storie e narrazioni audio';

  @override
  String get bolumSilindi => 'Sezione eliminata';

  @override
  String get ornHarikaHaber => 'Esempio: Ottima notizia! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Dettaglia la tua storia e condividila con il mondo';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Scopri, scrivi e condividi le tue storie.';

  @override
  String get hikayeyiGoruntule => 'Visualizza la storia';

  @override
  String get bildirimBasligi => 'Titolo della notifica';

  @override
  String get ornYeniBolumYayinlandi =>
      'Es: Il nuovo episodio è uscito, leggilo adesso! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Nuovi brillanti scrittori della comunità';

  @override
  String get silinecek => 'Verrà eliminato';

  @override
  String get buPaneleErismekIcin =>
      'È necessario effettuare il login per accedere a questo pannello.';

  @override
  String get str2AlintiTeaserMetni => '2. Citazione e testo teaser';

  @override
  String get henuzAktifOkurVerisi =>
      'Non ci sono ancora dati sui lettori attivi.';

  @override
  String get tirnakIcineAl => '❝ Racchiudilo tra virgolette';

  @override
  String get ornBolum4 => 'Esempio: capitolo 4';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ Annuncio multilingue aggiornato!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ conta gli utenti aggiornati, riparato il profilo mancante!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Perle nascoste con punteggi altissimi che aspettano di essere scoperte';

  @override
  String get fiyat => 'PREZZO (\\)';

  @override
  String get kirpBitisSil => 'Fine taglio (Elimina)';

  @override
  String get kapsamliSistemOnarimi => 'Riparazione completa del sistema';

  @override
  String get romanVeyaOykuKurgusu => 'Crea un romanzo o un racconto';

  @override
  String get str4GorselDegradeTasarimi => '4. Design visivo e sfumato';

  @override
  String get henuzBolumEklenmemis => 'Nessun capitolo è stato ancora aggiunto.';

  @override
  String get lutfenBirAlintiVeya1 =>
      'Si prega di scrivere una citazione o una descrizione.';

  @override
  String get teaserPaylas => 'Condividi l\'anteprima';

  @override
  String get monetizationAndResponsibilities =>
      'Guadagnare soldi, acquisti e responsabilità';

  @override
  String get voiceMappingsSaved => 'Partite vocali registrate!';

  @override
  String get storyLinkOptional => '1. Collegamento alla storia (facoltativo)';

  @override
  String get quoteTeaserTextTitle => '2. Citazione e testo teaser';

  @override
  String get writeCatchySentenceOrQuote =>
      'Scrivi una frase o una citazione incisiva che attiri l\'attenzione dei lettori.';

  @override
  String get authorNoteOptional =>
      '3. Nota/Descrizione dell\'autore (facoltativa)';

  @override
  String get addShortNoteOrContext =>
      'Puoi aggiungere una breve nota a piè di pagina o un contesto.';

  @override
  String get imageAndGradientDesign => '4. Design visivo e sfumato';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Carica una foto di sfondo personalizzata o personalizza le sfumature di colore.';

  @override
  String get copyrightBelongsToMe =>
      'I diritti d\'autore di questa storia appartengono a me.';

  @override
  String get matureContent18 => 'Contenuti per adulti (18+)';

  @override
  String get storyContainsMatureContent =>
      'Questa storia contiene contenuti per adulti.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Serie esclusive che potete leggere solo su Codex';

  @override
  String get mostReadAndDiscussedStories =>
      'Le storie di cui la comunità legge e parla di più';

  @override
  String get top10ReadStories => 'Le 10 storie più lette';

  @override
  String get audioStoriesAndNarrations => '🎙️ Storie e narrazioni audio';

  @override
  String get episodesNarratedByMasters =>
      'Episodi che puoi ascoltare da doppiatori esperti';

  @override
  String get magicAdventureSchoolUniverses =>
      'Universi magici, avventurosi, scolastici e immersivi';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Nuovi brillanti scrittori della comunità';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Perle nascoste con punteggi altissimi che aspettano di essere scoperte';

  @override
  String get manageAccountSecurityPreferences =>
      'Gestisci la sicurezza del tuo account e le preferenze dell\'utente.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Guadagna dai tuoi lavori, aumenta il tuo status di autore e partecipa agli eventi.';

  @override
  String get platformRulesTermsPrivacy =>
      'Regole della piattaforma, termini di utilizzo e politiche sulla privacy.';

  @override
  String get accessAdminToolsAndFinance =>
      'Accedi agli strumenti di amministrazione, moderazione, finanza e vetrina del sistema.';

  @override
  String get startNewStory => 'Inizia una nuova storia';

  @override
  String get createNovelOrStoryPlot => 'Crea un romanzo o un racconto';

  @override
  String get shareQuoteInExploreFeed =>
      'Condividi le citazioni nel feed di scoperta';

  @override
  String get supportReply => 'Risposta del supporto';

  @override
  String get invalidImageUrlWarning => '⚠️ URL dell\'immagine non valido';

  @override
  String get incomeHeader => 'REDDITO';

  @override
  String get expenseHeader => 'VA';

  @override
  String get salesHeader => 'VENDITA';

  @override
  String get bulkSystemMessage => 'Messaggio di sistema in blocco';

  @override
  String get sendsNotificationToAllUsers =>
      'Invia notifica a tutti gli utenti.';

  @override
  String get languageSpecificBulkNotification =>
      'Notifica collettiva specifica della lingua';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Invia notifiche di fiori emoji in base alla lingua del dispositivo degli utenti.';

  @override
  String get updateRankings => 'Aggiorna classifica';

  @override
  String get repairsRecordOrderData =>
      'Le riparazioni salvano i dati della sequenza.';

  @override
  String get comprehensiveSystemRepair => 'Riparazione completa del sistema';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Elimina tutti i dati fantasma e sincronizza i contatori con i dati reali.';

  @override
  String get coverPhotoLabel => 'Foto di copertina';

  @override
  String get coverPhotoDesc =>
      'Immagine grande che apparirà nella parte superiore del tuo profilo. Consigliato: 1500x500px';

  @override
  String get profilePhotoLabel => 'Foto del profilo';

  @override
  String get profilePhotoDesc =>
      'Avatar circolare che apparirà nelle tue storie e nei tuoi commenti.';

  @override
  String get silverTier => 'argento';

  @override
  String get goldTier => 'oro';

  @override
  String get payAction => 'PAGARE';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Questa azione non può essere annullata. La tua storia, i suoi capitoli e i suoi personaggi vengono completamente eliminati.';

  @override
  String get sendAction => 'INVIA';

  @override
  String get quotedLabel => 'Citato';

  @override
  String get likesLabel => 'piace';

  @override
  String get commentLikesLabel => 'Commenta Mi piace';

  @override
  String get newReplyLabel => 'Nuova risposta';

  @override
  String get chaptersHeader => 'SEZIONI';

  @override
  String get appearanceHeader => 'VISTA';

  @override
  String get libraryNav => 'biblioteca';

  @override
  String get evetOkumaEkraninda => 'SÌ! Nella schermata di lettura';

  @override
  String get epikDunyalar => 'Mondi epici';

  @override
  String get kaldiginYerdenDevamEt => 'Continua da dove avevi interrotto';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Il tempo era un\'illusione; Eravamo due anime perse in quell\'illusione.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Per modificare le impostazioni dei prezzi, devi prima aver pubblicato un\'opera originale a pagamento dal portale dell\'autore.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Potrebbe essere necessario ottenerlo da o semplicemente da MainScreen';

  @override
  String get sifremiUnuttum => 'Ho dimenticato la mia password?';

  @override
  String get kalbimeDanisirim => 'Consulto il mio cuore';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World è una sezione speciale che ti permette di dettagliare l\'universo di una storia. Contiene tre schede:\\n\\n• Personaggi: profili, caratteristiche e relazioni dei personaggi nella storia.\\n• Mondo e dizionario: termini, luoghi e concetti specifici della storia.\\n• Cronologia: ordine cronologico degli eventi nella storia.\\n\\nNella pagina dei dettagli della storia.';

  @override
  String get tartismaCodex => 'Discussione – Codice';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Capitolo';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Errore badge di paternità: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$widget.userId';
  }

  @override
  String get performansMetrikleri => 'METRICHE DELLE PRESTAZIONI';

  @override
  String get hikayeDiliniSecin => 'Scegli la lingua della storia';

  @override
  String get maceraVeKesif => 'Avventura ed esplorazione';

  @override
  String get baglanmadi => 'Non connesso!';

  @override
  String get islemIptalEdildi => 'La transazione è stata annullata.';

  @override
  String get googlePlayStoreGuvenli => 'Pagamento sicuro su Google Play Store';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Utente registrato';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'L\'ora di fine deve essere prima dell\'inizio!';

  @override
  String get kuslar => 'uccelli';

  @override
  String get ispanya => 'Spagna';

  @override
  String get ctrOrani => 'Tasso CTR';

  @override
  String get premium => 'Premio\\';

  @override
  String get hizliGecildi => 'È STATO VELOCE';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Sblocca con le monete $coinCost';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Aggiunto: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Errore del gestore dei messaggi in background: $e';
  }

  @override
  String get topluAlimIndirimiTum =>
      'Sconto per acquisti in blocco (intero libro)';

  @override
  String get aytugCan => 'Aytug Can';

  @override
  String get empatiVeSefkat => 'Empatia e compassione';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Fondi insufficienti o si è verificato un errore.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Rendi questa sezione solo per i tuoi iscritti.';

  @override
  String get codexCoinPackage => 'Pacchetto monete del Codice';

  @override
  String get muzikZatenCaliyor => 'La musica sta già suonando.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 Debug di ProfileCheckWrapper: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Rapporti sulle vendite';

  @override
  String get subscriptionpricecoins => 'abbonamentoPriceCoins';

  @override
  String get goToProfileSettings =>
      'Vai su Profilo > Impostazioni > Lingua per alternare tra turco, inglese e altre lingue supportate.';

  @override
  String get hakkimizda => 'Chi siamo';

  @override
  String get kategori => 'Categoria';

  @override
  String get guvendigimInsanlaraSorarim => 'Chiedo alle persone di cui mi fido';

  @override
  String get kalpCarpintisi => 'Palpitazioni cardiache';

  @override
  String get sistemTemaAyarlari => 'Impostazioni di sistema e tema';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x velocità';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '- Monete $platformFee';
  }

  @override
  String get butonuylaErisebilirsiniz => 'Puoi accedervi con il pulsante.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Se non vedi l\'e-mail nella tua casella di posta, controlla la cartella **Spam**.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inGiornig fa';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Quale arma sceglieresti in battaglia?';

  @override
  String get insanSesiniOnPlana => 'Porta in primo piano la voce umana';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'Per creare la tua prima storia';

  @override
  String get aylikAbonelik => 'abbonamento mensile';

  @override
  String get gonderiniYenidenPaylasti => '] ha ricondiviso il tuo post.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Errore di flusso popolare: \$ e';
  }

  @override
  String get istatistiklerPerformans => 'Statistiche e prestazioni';

  @override
  String get butonunuKullanin => 'Usa il pulsante.';

  @override
  String get morRuya => 'Sogno viola';

  @override
  String get ruyalarindaNeGorursun => 'Cosa vedi nei tuoi sogni?';

  @override
  String get liderBenYonetirim => 'Leader: io guido';

  @override
  String get studyoYankisi => 'Studio Eco';

  @override
  String get yazarinMelekYatirimcisiOl =>
      'Diventa l\'Angel Investor dell\'Autore';

  @override
  String get str45CodexCoinsCredited =>
      '45 monete Codex accreditate automaticamente sul tuo account ogni mese.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Puoi accedere alle notifiche dall\'icona della campana nella barra in alto. Riceverai notifiche di eventi come nuovi follower, Mi piace degli episodi, commenti e abbinamenti.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Inizia a scrivere i tuoi capitoli scegliendo uno dei formati. Puoi formattare il testo con l\'editor di testo avanzato avanzato.';

  @override
  String get baskalariniKorumayaCalisirim => 'Cerco di proteggere gli altri';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Non hai ancora scritto questa parte della storia...';

  @override
  String get digerBelirtilmemis => 'Altro/Non specificato';

  @override
  String get hikayeTamamlandiMi => 'La storia è completa?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Errore durante il recupero del profilo: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Puoi eliminare definitivamente il tuo account da Profilo > Impostazioni > Gestione account. Per l\'eliminazione è necessaria la verifica della password. Questa azione è irreversibile e tutte le tue storie, commenti e dati verranno eliminati definitivamente.';

  @override
  String get abonelikBasarili => 'Iscrizione riuscita!';

  @override
  String get esi => 'moglie';

  @override
  String get sirlar => 'segreti';

  @override
  String get enKaliteliGorunumIcin =>
      'Per una visualizzazione di qualità migliore, ti consigliamo di scegliere un\'immagine con proporzioni 1:1 (quadrata) e dimensioni di almeno 1080x1080 px.';

  @override
  String get rusca => '🇷🇺 Russo (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'Breve descrizione (Sinossi/Trama)';

  @override
  String get kalkisaSonOnSaniye =>
      'Dieci secondi al decollo. Non ho guardato indietro finché il mondo non è diventato un piccolo punto blu sotto. Eravamo le ultime persone in vita.';

  @override
  String get ogle => 'mezzogiorno';

  @override
  String get eserUcretlendirmesi => 'Prezzi del lavoro';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays giorni';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'NON CONNESSO A NESSUNA PARTE (tocca per selezionare)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Gli investitori angelici della storia (Boss Wall)';

  @override
  String get yonetimPaneli => 'Pannello di amministrazione';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'L\'e-mail di verifica è stata inviata nuovamente. Per favore controlla la tua casella di posta.';

  @override
  String get yeniProfilCercevenAktif =>
      'La tua nuova cornice del profilo è attiva!';

  @override
  String get karanlikOrmanaDogruKossun =>
      'Lascialo correre verso la foresta oscura';

  @override
  String get yasSiniri => 'Limite di età';

  @override
  String get kategori1 => 'CATEGORIA *';

  @override
  String get seftali => '🍑 Pesca';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$monete';
  }

  @override
  String get basarili => 'successo';

  @override
  String get ispanyolcaEs => 'spagnolo (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Tutti gli annunci vengono rimossi, esperienza di lettura ininterrotta.';

  @override
  String get ortalamaOkunmaHikaye => 'LETTURE / STORIE MEDIA';

  @override
  String get derinSulardaGecenBir =>
      'Una lotta per la sopravvivenza in acque profonde.';

  @override
  String get cevrimici => ') • In linea';

  @override
  String get gecmistenSil => 'Elimina dalla cronologia';

  @override
  String get sosyalMedyaBaglantilar => 'Social media e collegamenti';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle è online! Inizia a leggere ora.';
  }

  @override
  String get userProfileSynced => '👤 Profilo utente sincronizzato';

  @override
  String get kapakResmi => 'IMMAGINE DI COPERTINA';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$nome - Profilo - Codice';
  }

  @override
  String get yazili => 'scritto';

  @override
  String get tartismaKonusu => 'Argomento di discussione';

  @override
  String get googlePlayUzerinden => 'tramite Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Ascolta da $widget.storyTitle - $widget.chapterTitle\\n$formatDuration(_position):\\n$link';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$sconto Sconto all\'ingrosso';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'paragrafi.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Titolo della storia';

  @override
  String get hizSpeed => 'Velocità';

  @override
  String get yeniMesajYaz => 'Scrivi nuovo messaggio';

  @override
  String get yildizTozuGunlukleri => 'Cronache di polvere di stelle';

  @override
  String get affederimHerkesHataYapar => 'Mi dispiace, tutti commettono errori';

  @override
  String get topluBildirimGonder => 'INVIA NOTIFICA DI MASSA';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Isola Misteriosa: Primo Passo';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$fileName.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Autorizzazione di notifica concessa!';

  @override
  String get magarayaSaklan => 'nascondersi nella grotta';

  @override
  String get arabic1 => 'Arabo';

  @override
  String get kitapOkurArastirmaYaparim => 'Leggo libri e faccio ricerche.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrezzo Monete/Capitolo';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(views) Visualizzazioni';
  }

  @override
  String get earnedcoins => 'monete guadagnate';

  @override
  String get birHikayeninDetaySayfasinda =>
      'Nella pagina dei dettagli di una storia';

  @override
  String get arkadaslarimlaVakitGeciririm =>
      'Trascorro il tempo con i miei amici';

  @override
  String get geriBildirimlerIletisim => 'Feedback e contatti';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Quota di abbonamento mensile (moneta Codex):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Errore di eliminazione delle notifiche in blocco (alcune potrebbero essere già state eliminate): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'È possibile creare una nuova storia facendo clic sul pulsante. Aggiungi titolo, immagine di copertina, categoria, tag e informazioni sui personaggi alla tua storia. Poi';

  @override
  String get satinAlmalarGeriYukleniyor => 'Ripristino degli acquisti...';

  @override
  String get bolumlerHalinde => 'in sezioni';

  @override
  String get okumaEkranininAltKismindaki =>
      'Puoi commentare l\'episodio facendo clic sull\'icona del commento nella parte inferiore della schermata di lettura. Puoi anche selezionare un paragrafo nel testo e lasciare un commento in linea direttamente in quella sezione.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Errore durante la sincronizzazione del profilo utente: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Errore statistiche di sincronizzazione silenziosa: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Classifica settimanale';

  @override
  String get toplamBegeni => 'Mi piace totali';

  @override
  String get okuyucuSeviyeGruplariRpg => 'GRUPPI DI LIVELLO DI LETTORI (RPG)';

  @override
  String get ingilizceEn => 'Inglese (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'Con un\'invenzione che ha cambiato il mondo';

  @override
  String get mutluDonus => 'Buon ritorno';

  @override
  String get terkSayisi => 'Numero di abbandoni';

  @override
  String get karanlikSular => 'Acque Oscure';

  @override
  String get studyoMikseri => 'Miscelatore da studio';

  @override
  String get golgeSehir => 'Città dell\'Ombra';

  @override
  String get hikayeBasariylaYayinlandi => 'Storia pubblicata con successo!';

  @override
  String get zirveOdakClimax => 'FOCUS SUL VERTICE (CLIMAX)';

  @override
  String get okumayaHazirMisin => 'Sei pronto per leggere?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Aggiungi coautori con cui puoi scrivere o modificare la tua storia.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Le modifiche al nome utente sono limitate. Dopo $giorni potrai scegliere un nuovo nome.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'Sono diventato ]! Quale personaggio sei? #Codice';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Quando mi trovavo all\'ultimo confine dell\'universo, non c\'era più niente a cui guardare indietro.';

  @override
  String get kitaplar => 'LIBRI';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Profilo utente memorizzato nella cache: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin è una valuta virtuale in-app. Puoi guadagnare nei seguenti modi:\\n\\n• Accesso giornaliero\\n• Leggendo storie\\n• Commentando\\n• Guadagnando badge di conseguimento\\n• Posizionandosi in cima alla classifica\\n\\nAnche Coin Store\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Puoi inviare un suggerimento all\'autore facendo clic sull\'icona. È un ottimo modo per sostenere l\'autore.';

  @override
  String get tumVerileriToplarim => 'Raccolgo tutti i dati';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match è una funzionalità social che ti consente di abbinarti ad altri lettori con gusti di lettura simili. Puoi mettere mi piace o passare altri utenti con l\'interfaccia di scorrimento simile a Tinder. Se c\'è un like reciproco verrete abbinati e potrete avviare direttamente una chat. Puoi specificare il genere preferito e i criteri della lingua con le impostazioni del filtro.';

  @override
  String get populer => 'POPOLARE';

  @override
  String get dunya => 'mondo';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Non hai ancora aggiunto una decisione del lettore.\\nPuoi aggiungere un massimo di 2 modi diversi.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Impossibile creare AudioPlayer: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'L\'abbonamento è gestito tramite Google Play. Si rinnoverà automaticamente salvo disdetta almeno 24 ore prima della data di scadenza.';

  @override
  String get buyu => 'magia';

  @override
  String get yuksekOnemliBildirimler => 'Notifiche importanti';

  @override
  String get isimsiz => 'Senza Titolo';

  @override
  String get belcika => 'Belgio';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Prezzi aggiornati con successo! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink an email gesendet. Controlla il tuo messaggio di posta (e il relativo ordine di posta indesiderata) e fai clic sul collegamento.';

  @override
  String get degradeRengiSecin => 'Scegli Colore sfumato';

  @override
  String get yazardanOzel => '📖 Speciale dell\'autore';

  @override
  String get ozelLinkUrlHttps =>
      'URL del collegamento personalizzato (https://...)';

  @override
  String get etiketler => 'TAG';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Sistema riparato: $risultato[';
  }

  @override
  String get hemenHareketeGecerim => 'Interverrò immediatamente';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Errore di ricerca della storia: $e';
  }

  @override
  String get bildirim => 'notifica';

  @override
  String get hayattaEnOnemliDegerin =>
      'Qual è il tuo valore più importante nella vita?';

  @override
  String get buBolumSadeceYazarin =>
      'Questa sezione è riservata esclusivamente agli abbonati dell\'autore. Per leggerlo devi iscriverti all\'autore.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] ha risposto al commento: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$currentUserId';
  }

  @override
  String get iconInTheReading =>
      'icona nella schermata di lettura per inviare un suggerimento all\'autore. Esso\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'L\'e-mail non è stata ancora verificata. Fai clic sul collegamento nella tua casella di posta.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Elenca e gestisci gli utenti che hai bloccato.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Non riuscivo a staccare gli occhi da lui. Eravamo solo noi due sotto la pioggia ed era come se il tempo si fosse fermato.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio è uno strumento professionale che ti consente di registrare la tua storia con audio. Puoi registrare l\'audio, metterlo in pausa, aggiungere marcatori, regolare la velocità e modificare la registrazione. I suoni registrati possono essere aggiunti a parti della tua storia come narrazione vocale.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Impossibile inviare l\'e-mail di reimpostazione:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Errore: $logs\\n$failStackTrace';
  }

  @override
  String get tamamlandi => 'Fatto!';

  @override
  String get instagramKullaniciAdi => 'Nome utente di Instagram';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar e-mail anche verificação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Messaggio ricevuto in background: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Errore durante la creazione della chat: nessun dato utente trovato';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- data di nascita=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Plugin solo audio non trovato: $e';
  }

  @override
  String get profildekiKanalAdi => 'Nome del canale nel profilo';

  @override
  String get yonet => 'Gestisci';

  @override
  String get yazarAdiVeyaKullanici =>
      'Inserisci il nome dell\'autore o il nome utente';

  @override
  String get hikayeAyarlariMetaVerileri =>
      'Impostazioni e metadati della storia';

  @override
  String get toplulukGundemi => 'Agenda comunitaria';

  @override
  String get userProfileSynced1 => '✅ Profilo utente sincronizzato';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Errore di ricerca dell\'argomento: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Se la tua storia è completa, attiva questa opzione.';

  @override
  String countKullanici(int count, String pct) {
    return '$count users (%$pct)';
  }

  @override
  String get caylak => 'novellino';

  @override
  String get baslangicSecildiIlerletip => 'Inizia selezionato. anticipo';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Una volta confermato, l\'importo specificato verrà detratto dal tuo portafoglio. Il tuo sostegno raggiunge direttamente l\'autore!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Servizio musicale non disponibile: saltato.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'File di input non trovato: \$ inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Hai già un canale. Puoi creare un solo canale.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ UTENTI PIÙ ATTIVI E TEMPO DI LETTURA';

  @override
  String get toplamBolum => 'SEZIONE TOTALE';

  @override
  String get emailAdresineBirDogrulama =>
      'Abbiamo inviato un link di verifica a email. Controlla la tua casella di posta (e lo spam) e fai clic sul collegamento.';

  @override
  String get isiHaritasi => 'Mappa termica';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'Nelle storie interattive, i lettori determinano il corso della storia con le scelte che fanno.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Gli autori possono convertire parte delle entrate in monete dalle loro sezioni bloccate in denaro reale. Puoi vedere i tuoi guadagni lordi, le detrazioni fiscali e i guadagni netti sullo schermo del tuo portafoglio. Puoi creare una richiesta di prelievo quando raggiungi l\'importo minimo.';

  @override
  String get favoriRepligimOldu => 'È diventata la mia linea preferita';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Testo dell\'annuncio ($kLanguageNames[selectedLangTab] ??selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return 'Monete $localPrice';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Leggi migliaia di storie originali, scrivi il tuo mondo e interagisci con una vasta comunità di lettori.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutiminuti fa';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Errore nel profilo utente: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Qual è la tua prima reazione quando incontri un pericolo?';

  @override
  String get maincharacters => 'personaggi principali';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ DISTRIBUZIONE CITTÀ E PAESE';

  @override
  String get deniseFrancais => 'Denise (francese)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Accedi a tutti gli strumenti amministrativi tra cui statistiche, vendite, richieste di prelievo, conferme dell\'autore, vetrina e impostazioni di sistema.';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'Parole: la diplomazia è l’arma migliore';

  @override
  String get barisGetirenBirLider => 'Come un leader che porta la pace';

  @override
  String get abonelikBasvurulari => 'Domande di abbonamento';

  @override
  String get icerikBos => 'Il contenuto è vuoto...';

  @override
  String get silver => 'ARGENTO';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'profilo_utente_$IDutente';
  }

  @override
  String get finansalGelirPipeline => 'PIPELINE DI REDDITI FINANZIARI';

  @override
  String get emojiEkleHizliDokun => 'Aggiungi Emoji (tocco rapido):';

  @override
  String get ortalamaBegeniHikaye => 'MI PIACE/STORIE NELLA MEDIA';

  @override
  String get murdum => '🌙 Prugna';

  @override
  String get epostamiDogruladim => 'Ho verificato la mia email';

  @override
  String get buEserUcretsizdirGelir =>
      'Questo lavoro è gratuito. Per visualizzare le statistiche sulle entrate, è necessario impostare il prodotto premium/a pagamento dal pannello delle impostazioni.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Sblocca tutti i capitoli per monete $price? (sconto del 20%!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Impossibile recuperare il contatore utente in CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'IN CORSO DI REVISIONE';

  @override
  String get premiumUyeliginizAktif => 'Il tuo abbonamento premium è attivo!';

  @override
  String get enPopuler => 'Il più popolare';

  @override
  String get ispremium => 'èPremium';

  @override
  String get bizeUlasin => 'Contattaci';

  @override
  String get sesiTakipEt => 'seguire la voce';

  @override
  String get startingCharacterSession =>
      '🤖 Avvio della sessione del personaggio...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Errore di caricamento del profilo: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Puoi chattare individualmente con altri utenti tramite la messaggistica in-app. Puoi anche partecipare alle chat di gruppo unendoti ai canali della community. I canali sono organizzati attorno ad argomenti specifici.';

  @override
  String get yeniKesifler => '✨ Nuove scoperte';

  @override
  String get okumaAlaniGenisligi => 'Larghezza dell\'area di lettura';

  @override
  String kesfetHatasiE(Object e) {
    return 'Errore di rilevamento: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'La classifica classifica gli autori in base a vari parametri:\\n\\n• Conteggio parole\\n• Numero di opere\\n• Numero di letture\\n• Numero di capitoli\\n• Punteggio delle recensioni\\n• Numero di commenti\\n• Numero di follower\\n\\nPuoi filtrare selezionando diversi parametri. I primi 3 utenti vengono messi in evidenza sul podio.';

  @override
  String get bolumBasinaUcret => 'Prezzo per episodio';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays giorni fa';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Diventa un sostenitore con Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Commenti sullo stile del codice';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Avvertenza: scrivere storie ramificate richiede molta attenzione e pianificazione. È una specie molto difficile. Consigliato solo a scrittori esperti.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Puoi attivare la modalità Lettura ad alta voce facendo clic sull\'icona dell\'altoparlante nella barra degli strumenti nella schermata di lettura. L\'app ti legge la sezione ad alta voce. È possibile regolare la velocità di lettura e il volume. I tuoi progressi vengono salvati automaticamente.';

  @override
  String get kategoriOlustur => 'Crea categoria';

  @override
  String get premiumexpirydate => 'premiumExpiryDate';

  @override
  String get premiumSubscriptionProductNot =>
      'Prodotto in abbonamento Premium non trovato';

  @override
  String get buOzellikSuAn =>
      'Questa funzionalità è attualmente disabilitata dall\'amministratore.';

  @override
  String get premiumBenefits => 'Vantaggi premium';

  @override
  String get katiliSimdiAnladim => 'Adesso capisco l\'assassino';

  @override
  String get gemiSeniFarkEtti =>
      'La nave ti ha notato! Ti sei riunito con la tua famiglia e la tua casa in sicurezza.';

  @override
  String get onceki => 'Precedente';

  @override
  String get satirAraligi => 'Interlinea';

  @override
  String get str0Bolum => '] ?? 0 Sezione';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Puoi aggiornare il tuo nome utente, biografia, profilo e foto di copertina facendo clic sul pulsante.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Errore di inizializzazione: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Impossibile ripristinare gli acquisti: $e';
  }

  @override
  String get guncellendi => 'Aggiornato';

  @override
  String get ozetBlurb => 'RIASSUNTO / SINOSSI';

  @override
  String get henuzAktifVeyaKayitli =>
      'Non ci sono ancora annunci attivi o registrati';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI ti consente di chattare con l\'intelligenza artificiale con i personaggi della storia. Il modello AI funziona direttamente sul tuo dispositivo (Codex AI 2B), non richiede Internet e i tuoi dati non lasciano il tuo dispositivo. Puoi accedere alla chat del personaggio dalla pagina dei dettagli della storia.';

  @override
  String get gencKizEdebiyati => 'Letteratura per ragazze giovani';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Sezione audio: $titleController.text ($formattedTime)';
  }

  @override
  String get tumunuGor => 'Vedi tutto >';

  @override
  String get bilgiler => 'INFORMAZIONI';

  @override
  String get aksam => 'sera';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Inserisci il tuo indirizzo email per ricevere un collegamento per la reimpostazione della password.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Capitoli ($count.lunghezza)';
  }

  @override
  String get bilinmiyor => 'SCONOSCIUTO';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Esamina i tuoi lettori, le interazioni e il grafico di crescita della tua storia.';

  @override
  String get kaydirarakHikayeKesfet => 'Scopri le storie scorrendo';

  @override
  String get dil => 'LINGUA *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Errore di configurazione audio: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Temi di lettura estetica';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] ha commentato il suo post: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'Il mondo digitale della letteratura e dell\'immaginazione';

  @override
  String get vitrinIcerik => 'VETRINA E CONTENUTO';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Episodio audio: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'MENÙ DI GESTIONE';

  @override
  String get ozelKoleksiyonlar => 'Collezioni speciali';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Digita un tag e Invio';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Errore di reimpostazione del badge: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Nuovo capitolo!';
  }

  @override
  String get characterThoughts => 'PENSIERI DEL PERSONAGGIO';

  @override
  String get userprofilepic => 'utenteProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. CAPITOLO';
  }

  @override
  String hataOlustu(String error) {
    return 'An error occurred: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Discussione - Codice';
  }

  @override
  String get fiyatUsd => 'Prezzo (\$ USD)';

  @override
  String get gunBatimi => 'tramonto';

  @override
  String get netKazanc => 'Guadagno netto';

  @override
  String get onceAnalizEderim => 'Analizzo prima';

  @override
  String get kapiCalma => 'Bussare alla porta';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'When all the doors were closed, stars began to shine through the windows.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Età 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Track your balance and manage your payment requests.';

  @override
  String get kapagiDegistir => 'Sostituire la copertura';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Errore di accesso Apple: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Errore durante il salvataggio del profilo completo: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Returning AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'Vantaggi speciali per gli abbonati:';

  @override
  String get cinsiyetDagilimi => 'DISTRIBUZIONE DI GENERE';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Distintivo speciale del boss che brilla nei commenti e nel profilo';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Errore di smaltimento del giocatore: $e';
  }

  @override
  String get youCanCreateReading =>
      'Puoi creare elenchi di lettura dal tuo profilo o dalla sezione Esplora. Crea raccolte a tema da condividere con altri utenti (ad es.';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Errore di caricamento dell\'editor: $e';
  }

  @override
  String get yazarStudyosu => 'Studio dello scrittore';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Scopri come vengono trattati i tuoi dati.';

  @override
  String get yoneticiPaneliCodex => 'Pannello di amministrazione - Codice';

  @override
  String get aliciBulunamadi => 'Acquirente non trovato';

  @override
  String get buHikayeyiVeDiger =>
      'Per leggere questa storia e altri capitoli, accedi al tuo account Codex.';

  @override
  String get hikayeSayfasindaki => '👑 Nella pagina della storia';

  @override
  String get epostaniziDogrulayin => 'Verifica la tua e-mail';

  @override
  String get yanitAlinamadi => 'Nessuna risposta ricevuta.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Errore di condivisione: $e';
  }

  @override
  String get abonelikAyarlariniYonet =>
      'Gestisci le impostazioni di abbonamento';

  @override
  String bolumI1(Object i) {
    return 'Sezione $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Impossibile avviare il motore della chat. Riprova chiudendo e aprendo l\'applicazione.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 Debug di ProfileCheckWrapper: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium offre i seguenti vantaggi con un abbonamento mensile:\\n\\n• Esperienza senza pubblicità\\n• 45 monete Codex ogni mese\\n• Badge premium speciale sul tuo profilo e commenti\\n\\nL\'abbonamento è gestito tramite Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'Verifica e-mail reinviata. Verifique sua caixa de entrada.';

  @override
  String get francais => 'francese';

  @override
  String get yetersizCodexCoinBakiyesi =>
      'Saldo delle monete del Codex insufficiente.';

  @override
  String get bolumdekiDigerOkurlar => 'Altri lettori della sezione';

  @override
  String get kategorisiz => 'Senza categoria';

  @override
  String get yasGruplari => 'GRUPPI D\'ETÀ';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Quota di abbonamento mensile (moneta Codex):';

  @override
  String get isaret => 'segno';

  @override
  String get parazitFiltresi => 'Filtro antirumore';

  @override
  String paragrafIndex1(int index) {
    return 'Paragrafo #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Se non vedi l\'e-mail nel tuo messaggio, controlla i tuoi **Spam/spazzatura**.';

  @override
  String get dengeliAkis => '🟢 Flusso equilibrato';

  @override
  String get okumaEkranindaBirMetin =>
      'Nella schermata di lettura, seleziona una porzione di testo premendola a lungo, quindi';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Puoi salvare la storia sul tuo dispositivo facendo clic sul pulsante di download nella pagina dei dettagli della storia. Le storie scaricate possono essere lette senza una connessione Internet. Puoi accedere a tutte le storie che hai scaricato dalla scheda Libreria > Download.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Segui l\'errore del flusso: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Analizzo la situazione e cerco di capire il perché';

  @override
  String get ilkYorumuSenYaz => 'Sii il primo a commentare! ✨';

  @override
  String get erisimi => 'accesso';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Errore di controllo dello stato di autenticazione: $e';
  }

  @override
  String get eBasin => 'Premere .';

  @override
  String get kaydetVeUygula => 'SALVA E APPLICA';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Commento';
  }

  @override
  String get biyografiHakkimda => 'Biografia/Su di me';

  @override
  String get kararlilikVeGuc => 'Determinazione e forza';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Sostieni la storia fin dalle prime fasi e ottieni privilegi speciali!';

  @override
  String get characteranalysis => 'carattereAnalisi';

  @override
  String get edebiEstetikYaziTipleri => 'Caratteri letterari ed estetici';

  @override
  String paragraphsidxviews(Object idx) {
    return 'paragrafi.$idx.views';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) Minuti/Utente';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸Spagnolo (Español)';

  @override
  String get pasif => 'PASSIVO';

  @override
  String get studyodanCik => 'Lasciare lo Studio?';

  @override
  String get hedefKitleyiSecin => 'Scegli il pubblico di destinazione';

  @override
  String get yuzlesirimDogrudanKonusurum => 'Mi confronto, parlo direttamente';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory (risultato $stories.length)';
  }

  @override
  String get takipEdiliyor => 'ESSERE SEGUITO';

  @override
  String get premiumAvantajlari => 'Vantaggi premium';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Puoi iniziare a scrivere subito toccando i luoghi che abbiamo segnato!';

  @override
  String get isminiSuAnGeri => 'Puoi riavere il tuo nome adesso.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(mi piace) Mi piace';
  }

  @override
  String get henuzYeniBirAktivite => 'Non ci sono ancora nuove attività.';

  @override
  String get str3544Yas => '35 - 44 anni';

  @override
  String get francais1 => '🇫🇷Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Pubblicare regolarmente i tuoi capitoli e rispondere ai commenti dei tuoi lettori aumenta il tasso di scoperta della tua storia del 60%.';

  @override
  String get gecersizDugum => 'Nodo non valido!';

  @override
  String get okuyucuSayfasi => 'Pagina del lettore';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Errore cache clearAll: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Rinomina categoria';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'Invia nuovamente l\'e-mail di verifica';

  @override
  String get authorispremium => 'autoreIsPremium';

  @override
  String get llBeDirectedTo => 'Verrai indirizzato al Coin Store.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Il pannello di amministrazione è disponibile solo per gli amministratori di sistema. Non hai il permesso per accedere a questa pagina.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Errore durante il recupero dei post dell\'utente: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 anni fa';
  }

  @override
  String get paragraphindex => 'paragrafoIndice';

  @override
  String get yeniPaketEkle => 'Aggiungi nuovo pacchetto';

  @override
  String get coin => 'Moneta';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Guarda e ascolta le citazioni più sorprendenti e i trailer audio delle storie in formato reel.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName ha pubblicato una nuova storia: $storyTitle';
  }

  @override
  String get buycoins => 'acquistareCoins';

  @override
  String get henriFrancais => 'Henri (francese)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Stazione di gestione e controllo del sistema';

  @override
  String get hikayeBulunamadi => 'Nessuna storia trovata.';

  @override
  String get italyancaIt => 'Italiano (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Suggerimento per le entrate: il tuo tasso di conversione è $conversionRate.toStringAsFixed(1)%! Prendi in considerazione la possibilità di modificare il prezzo dei capitoli da 5 a 8 monete per aumentare l\'utile netto di quasi il 60%.';
  }

  @override
  String get karakterAdiYazipEnter =>
      'Digita il nome del personaggio e premi Invio';

  @override
  String get arapca => '🇸🇦 Arabo (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Vuoi sbloccare tutti i capitoli con monete $price? (20% di sconto!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Studio di scrittura - Codice';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Impossibile creare la password: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrezzo Moneta/Capitolo';
  }

  @override
  String get bildirimlerCodex => 'Notifiche - Codice';

  @override
  String get okumaModuTercihi => 'PREFERENZA MODALITÀ DI LETTURA';

  @override
  String get ilkBolumeTiklaVe =>
      'Clicca sul primo capitolo e inizia a raccontare la tua storia.';

  @override
  String get istatistik => 'STATISTICHE';

  @override
  String get suresiDoldu => 'SCADUTO';

  @override
  String get epostaGonder => 'Invia e-mail';

  @override
  String get newProfileFrameUnlocked => 'Nuova cornice del profilo sbloccata!';

  @override
  String get coinMagazasiCodex => 'Negozio di monete - Codice';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length aggiunto alla raccolta';
  }

  @override
  String get sistemDuyurusu => 'Annuncio di sistema';

  @override
  String get hikayeOzeti => 'SOMMARIO DELLA STORIA';

  @override
  String get spirituel => 'spirituale';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 monete Codex vengono aggiunte automaticamente al tuo account ogni mese.';

  @override
  String get henuzCody => 'Cody ancora';

  @override
  String get sagUstMenudekiCekmece =>
      'Dal menù drawer nel menù in alto a destra';

  @override
  String get oGeceSokakLambalari =>
      'Quella notte i lampioni non si spensero mai. Ma l’oscurità era più tagliente che mai. Non sapevo cosa mi aspettava...';

  @override
  String get ingilizceEnglish => '🇬🇧 Inglese';

  @override
  String get goToProfileSettings1 =>
      'Vai su Profilo > Impostazioni > Gestione account per eliminare definitivamente il tuo account. È richiesta la verifica della password. Questa azione non può essere annullata e rimuoverà definitivamente tutte le tue storie, commenti e dati.';

  @override
  String get birDildeYazinTek =>
      'Scrivi in una lingua e verrà automaticamente tradotto in tutte le lingue con un clic.';

  @override
  String get yourPremiumMembershipIs => 'Il tuo abbonamento premium è attivo!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTICA] ProfileCheckWrapper.build: utente=$utente?.uid, _isProfileLoaded=$isProfileLoaded';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Errore nella selezione dell\'immagine del profilo: $e';
  }

  @override
  String get editorunSeckileri => 'Scelte dell\'editore';

  @override
  String get begeniOrani => 'Mi piace';

  @override
  String get someChaptersInOriginal =>
      'Alcuni capitoli delle storie della serie originale potrebbero essere bloccati. Puoi sbloccarli spendendo monete. Quando tocchi un capitolo bloccato, viene visualizzato l\'importo delle monete richiesto. Se non lo fai';

  @override
  String get kaderiniSec => 'SCEGLI IL TUO DESTINO';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Errore di salvataggio della notifica: $e';
  }

  @override
  String get yazarBulunamadi => 'Autore non trovato.';

  @override
  String get diplomatikBirSekildeCozum =>
      'Troverò una soluzione diplomaticamente';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Errore di sincronizzazione del profilo utente: $e';
  }

  @override
  String get hizliEmojiEkle => 'Aggiungi Emoji veloce:';

  @override
  String get latestversion => 'latestVersion';

  @override
  String get buKanalUygulamaIci => 'Questo canale è per gli avvisi in-app.';

  @override
  String get kilicDogrudanVeGuclu => 'Spada: diretta e potente';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Errore durante il caricamento del profilo utente: $e';
  }

  @override
  String get suresiz => 'Indefinitamente';

  @override
  String get duyurular => 'ANNUNCI';

  @override
  String get bilinmeyenYazar => 'Autore sconosciuto';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Puoi creare elenchi di lettura dalla pagina del tuo profilo o dalla sezione Esplora. Puoi preparare liste tematiche e condividerle con altri utenti (es.';

  @override
  String get gizliSehir => 'Città segreta';

  @override
  String get toUpdateYourUsername =>
      'per aggiornare il nome utente, la biografia, la foto del profilo e l\'immagine di copertina.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$Prezzo calcolato per capitolo con moneta scontata';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Strani suoni provenienti dagli alberi ti spaventano. Cosa farai?';

  @override
  String get kesfetCodex => 'Scopri - Codice';

  @override
  String get cevriliyor => 'Traduzione...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoins Monete guadagnate';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Prezzo ($currencySym)';
  }

  @override
  String get grossCoins => 'monete lorde';

  @override
  String get linkDeRedefinicoEnviado =>
      'Link di ridefinizione inviato a email. Verifica lo spam.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'Una vita tranquilla con i propri cari';

  @override
  String get immersifKaydirma => 'Cambiamento immersivo';

  @override
  String get platformPayi30 => 'Condivisione della piattaforma (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$latestVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.firstAppearance: $firstAppearance';
  }

  @override
  String get issizSahil => 'Riva deserta';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Carta';

  @override
  String get ozetHizliAksiyon => 'Riepilogo e azione rapida';

  @override
  String get profilEkraninizda => 'Nella schermata del tuo profilo';

  @override
  String get enCokBegeniAlan => 'GLI AUTORI PIÙ PIACIUTI';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$currentUserId';
  }

  @override
  String get topluMesaj => 'Messaggio in blocco';

  @override
  String get ask => '#amore';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$titolo - Gestisci - Codice';
  }

  @override
  String get silindi => ']!) (Eliminato)';

  @override
  String get etkilesim => 'INTERAZIONE';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Scopri - Codice';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Non hai una storia pubblicata. Cody anche in modo indipendente';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Puoi invitare qualsiasi autore tu voglia utilizzando il pulsante.';

  @override
  String get platformOzeti => 'SOMMARIO DELLA PIATTAFORMA';

  @override
  String get sessizOkumaOdasiSilent =>
      'Sala lettura silenziosa (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Ciao, sono $characterName. Questa è la mia voce.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Puoi cambiare la lingua dell\'applicazione tra turco, inglese o altre lingue supportate nella sezione Profilo > Impostazioni > Lingua.';

  @override
  String get kesifAkisi => 'Flusso di scoperta';

  @override
  String get str14GunlukOkumaGrafigi => 'Grafico di lettura di 14 giorni';

  @override
  String get marsGunlukleri => 'Cronache di Marte';

  @override
  String get ruscaRu => 'Russo (RU)';

  @override
  String get str2534Yas => '25 - 34 anni';

  @override
  String get sikSorulanSorular => 'Domande frequenti';

  @override
  String get sicakKumlarVeUcsuz =>
      'Sabbia calda e mare infinito... C\'è una sagoma all\'orizzonte.';

  @override
  String get toplamOkunma => 'Letture totali';

  @override
  String genderprofiledata(Object profileData) {
    return '- sesso=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Per abbonarsi all\'autore, iscriversi tramite l\'applicazione mobile Codex.';

  @override
  String get tiktokKullaniciAdi => 'Nome utente TikTok';

  @override
  String get kapali => 'Chiuso';

  @override
  String get kapakResmiIcin169 =>
      'Per l\'immagine di copertina, si consiglia di scegliere un\'immagine ad alta risoluzione con rapporto 16:9 (Widescreen) (Es: 1920x1080px).';

  @override
  String get emelKadin => 'Emel (femmina)';

  @override
  String get esyazar => 'Coautore';

  @override
  String get profilepic => 'profiloImmagine';

  @override
  String failedToUpdateUser(Object e) {
    return 'Impossibile aggiornare il contatore utente in CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'Nella schermata del tuo profilo, tocca';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Raccomandazione per lo streaming: %$completionPercentuale di lettori che leggono il libro fino alla fine. Puoi rafforzare i tassi di cliffhanger (elemento di curiosità) nei primi capitoli.';
  }

  @override
  String get yeniEklenenler => 'Aggiunto di recente';

  @override
  String get insiraSeuEmailPara =>
      'Inserisci la tua e-mail per ricevere un collegamento di ridefinizione.';

  @override
  String get authorsCanConvertA =>
      'Gli autori possono convertire una quota delle entrate in monete dai loro capitoli bloccati in denaro reale. Nella schermata Portafoglio puoi visualizzare i guadagni lordi, le detrazioni fiscali e i guadagni netti. Una volta raggiunta la soglia minima, puoi inviare una richiesta di prelievo.';

  @override
  String get enCokYorumAlan => 'AUTORI CON PIÙ COMMENTI';

  @override
  String get abonelik => 'ABBONAMENTO';

  @override
  String get tekrarGonderSecondss => 'Reinvia (secondi s)';

  @override
  String get appleAppStoreGuvenli =>
      'Pagamento sicuro nell\'App Store di Apple (StoreKit)';

  @override
  String get cince => '🇨🇳 Cinese (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Congratulazioni! Sei diventato l\'Angel Investor ufficiale di $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'Accedi per leggere';

  @override
  String get yayindanAl => 'Recuperare';

  @override
  String get oglu => 'figlio';

  @override
  String get stratejikOyunlarOynarim => 'Gioco a giochi strategici';

  @override
  String tokenHatasiE(Object e) {
    return 'Errore token: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$monete';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Scegli una voce diversa per ogni personaggio. Durante la lettura del TTS, i dialoghi verranno letti automaticamente con la voce abbinata.';

  @override
  String get kizi => 'figlia';

  @override
  String get hazirDegradeTemalari => 'Temi sfumati pronti';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.length paragrafo';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Errore operativo della libreria: $e';
  }

  @override
  String get ayarlarCodex => 'Impostazioni - Codice';

  @override
  String get eYukselterekNetGelirinizi =>
      'Aumenta il tuo reddito netto del 60% aumentando';

  @override
  String get telifSecin => 'Seleziona diritto d\'autore';

  @override
  String get anaKategori => 'Categoria principale';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Esempio: 1 settimana di accesso anticipato ai nuovi episodi, il diritto di nominare il personaggio...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Errore di prelievo del tasso di cambio: \$ e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Errore piattaforma (musica): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: inizializzazione scaduta dopo 15 s';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Usa l\'opzione. Gli utenti che hai bloccato possono essere gestiti in Impostazioni > Utenti bloccati.';

  @override
  String get okunmaOrani => 'Leggi la tariffa';

  @override
  String get brutKazanc => 'Guadagno lordo';

  @override
  String get amerikaBirlesikDevletleri => 'Stati Uniti';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Puoi cambiare il tuo nome utente ogni 2 settimane. Puoi riavere il tuo vecchio nome entro 2 settimane.';

  @override
  String get cormorantGaramond => 'Cormorano Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Errore del servizio di notifica: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'Email verificata con successo!';

  @override
  String get kufur2 => 'giurare2';

  @override
  String get telifHakki => 'COPYRIGHT';

  @override
  String get konumSehir => 'Posizione/Città';

  @override
  String get gorselYuklenemedi => 'Impossibile caricare l\'immagine';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Nessun episodio pubblicato o registrato ancora';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: verifica dei requisiti non riuscita o scaduta: $e';
  }

  @override
  String get tartismalarCodex => 'Discussioni - Codice';

  @override
  String get yazarlikAraclari => 'STRUMENTI DI SCRITTURA';

  @override
  String get kapi => 'porta';

  @override
  String get birArkadasinSeniHayal =>
      'Un amico ti ha deluso. Qualunque cosa tu faccia?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Scrivi 2 finali diversi a seconda della scelta del lettore.';

  @override
  String get coinSales => 'Monete e vendite';

  @override
  String get ucretsizEser => 'Lavoro gratuito';

  @override
  String hataOlustuE1(Object e) {
    return 'Si è verificato un errore: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Ci vediamo più tardi! 👋';

  @override
  String get iletisim => 'Contatto';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Errore nel caricamento della foto: $e';
  }

  @override
  String get telifHakkiLisansi => 'Licenza d\'autore';

  @override
  String get muzikBittiVeDurdu => 'La musica finì e si fermò.';

  @override
  String get altMenudeki => 'Nel sottomenu';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$storia.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Link zum Zurücksetzen an email gesendet. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Utente sconosciuto';

  @override
  String get seninleEtkilesimeGecti => 'interagito con te';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'DATA: $formatDate(dati[';
  }

  @override
  String get str1317Yas => '13 - 17 anni';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Puoi aggiungere la storia alla tua libreria facendo clic sul pulsante. La tua libreria è composta da due parti: Elenco di lettura (storie che hai salvato) e Download (storie che hai scaricato per la lettura offline).';

  @override
  String get paraCekmeTalepleri => 'Richieste di prelievo';

  @override
  String get silver1 => 'Argento';

  @override
  String get basliksiz => 'SENZA TITOLO';

  @override
  String get enCokBegenilenler => 'PIÙ PIACIUTO';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Errore di archiviazione: $response.error';
  }

  @override
  String get tanitimlar => '🎬 Promozioni';

  @override
  String get ortakYazarAraEkle => 'Cerca e aggiungi coautori';

  @override
  String get yazarlikStudyosu => 'Studio di scrittura';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Cercherò di risolvere la situazione diplomaticamente.';

  @override
  String get ozelLinkBasligi => 'Titolo del collegamento personalizzato';

  @override
  String get okuyucuReaksiyonlariDuygu => 'REAZIONI DEL LETTORE (EMOZIONE)';

  @override
  String profileInitErrorE(Object e) {
    return 'Errore di inizializzazione del profilo: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Non è stato possibile completare il processo di sponsorizzazione. Potrebbero esserci fondi insufficienti.';

  @override
  String get hikayeyiYayinla => 'Pubblica la storia';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Errore di interruzione: $e';
  }

  @override
  String get yazarTavsiyesi => 'Raccomandazione dell\'autore';

  @override
  String get henuzBirOrtakYazar => 'Nessun coautore è stato ancora aggiunto.';

  @override
  String get abonelikAppStoreUzerinden =>
      'L\'abbonamento è gestito tramite l\'App Store. Si rinnoverà automaticamente salvo disdetta almeno 24 ore prima della data di scadenza.';

  @override
  String get maraton => 'maratona';

  @override
  String get characterdescription => 'carattereDescrizione';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Il personaggio dovrebbe entrare nel vecchio castello o scappare nella foresta?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Inizia la conversazione inviando il primo messaggio!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Storie di mistero e thriller coinvolgenti prima di dormire';

  @override
  String get yayinlananHikayeler => 'Storie pubblicate';

  @override
  String get newprofileimage => 'nuovaimmagineprofilo';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Passaggio $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Usa l\'opzione. La tua citazione verrà creata come un\'immagine elegante con la copertina della storia e potrai condividerla sui social media.';

  @override
  String get cokDilliDuyuruSistemi => 'Sistema di annunci multilingue';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Porta la tua esperienza di lettura a un livello superiore';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Storia • $fmt(followers) follower';
  }

  @override
  String get hizliAtlanan => '⚡ Salta veloce';

  @override
  String get profilCodex => 'Profilo - Codice';

  @override
  String get estetikOkumaTemalariPastel =>
      'Temi di lettura estetici e modalità pastello';

  @override
  String usernameprofiledata(Object profileData) {
    return '- nomeutente=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Impostazioni dei prezzi del lavoro';

  @override
  String get askinBinbirTonu => 'Mille sfumature d\'amore';

  @override
  String get fransizcaFr => 'francese (FR)';

  @override
  String get kaldir => 'Rimuovi';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Showcase: $count / 5';
  }

  @override
  String get premiumprovider => 'premiumProvider';

  @override
  String get secenekA => 'Opzione A';

  @override
  String get incele => 'Recensione';

  @override
  String get enviamosUmLinkDe =>
      'Ti inviamo un link di verifica per email. Verifica la sua casella di posta (e pasta di spam) e non fare clic su alcun collegamento.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Le discussioni sono un\'area del forum in cui i membri della comunità possono pubblicare post su storie o argomenti generali. Puoi creare post, commentare, mettere mi piace e unirti ai post di altri.';

  @override
  String get haftaninEnIyileri => 'IL MEGLIO DELLA SETTIMANA';

  @override
  String get acikTema => 'Apri tema';

  @override
  String get turkiye => 'Turchia';

  @override
  String get sesli => 'FORTE';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Pensavi di essere in trappola, ma ti sei ritrovato in una città sotterranea avanzata...';

  @override
  String get ispremiumonly => 'è solo Premium';

  @override
  String get enAktifAksam => 'Più attivo: sera';

  @override
  String get gezinmekIcinYonTuslari =>
      'Tasti freccia/barra spaziatrice per navigare';

  @override
  String get narrationBasariylaYuklendi => 'Narrazione caricata con successo!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$DateTime.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Errore di selezione dell\'immagine: $e';
  }

  @override
  String get topluSistemMesaji1 => 'MESSAGGIO DI SISTEMA IN BLOCCO';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'paragrafi.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'Viaggio nel tempo';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Errore di ascolto della configurazione: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Indicatore aggiunto: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTICA] ProfileCheckWrapper -> Restituzione dell\'impalcatura di caricamento';

  @override
  String get kullaniciDilDagilimi => '🌐 DISTRIBUZIONE DELLA LINGUA UTENTE';

  @override
  String get hikayeninBirSonrakiBolumunde => 'Cosa succede dopo nella storia?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Puoi unirti al sistema di abbonamento dell\'autore e inviare la tua domanda per ottenere supporto dai tuoi lettori. La tua richiesta verrà esaminata dagli amministratori.';

  @override
  String get bagimsizCody => 'Cody Indipendente';

  @override
  String konumHatasiE(Object e) {
    return 'Errore di posizione: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Non è ancora stata pubblicata alcuna sezione per la mappa termica.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Il collegamento per la reimpostazione della password è stato inviato a email. Controlla la tua casella di posta e la cartella spam.';

  @override
  String get yazmayaDevamEtmekIcin => 'Fare clic per continuare a scrivere';

  @override
  String get yorumunuBegendi => ' mi è piaciuto il tuo commento.';

  @override
  String get studyoAraclari => 'Strumenti dello studio';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'L\'oscurità sta arrivando, devi essere preparato.';

  @override
  String get turkce => '🇹🇷 Turco';

  @override
  String get yeniKoleksiyonOlustur => 'Crea nuova raccolta';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Congratulazioni! Hai trovato il tesoro perduto nel profondo della foresta e sei diventato ricco.';

  @override
  String get yazarAbonesi => 'ABBONATO AUTORE';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Vai alla pagina del profilo dell\'utente che desideri bloccare e dal menu';

  @override
  String get ozelLinkUrl => 'URL del collegamento personalizzato';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Errore di controllo della libreria: $e';
  }

  @override
  String get str1Bolum1 => 'Parte 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Impossibile inizializzare Firebase: autenticazione ignorata';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] ha citato il tuo post: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'Mediatore: siano tutti contenti';

  @override
  String get turkceAhmetemel => 'Turco (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Termini di utilizzo del Codex e linee guida della comunità.';

  @override
  String get coinGelir => 'Moneta e reddito';

  @override
  String get devamEtmekIcinRecord => 'Registra\\per continuare.';

  @override
  String get hazirlaniyor => 'Prepararsi...';

  @override
  String get moderasyonBasvuru => 'MODERAZIONE E APPLICAZIONE';

  @override
  String get codexAiLetsYou =>
      'Codex AI ti consente di chattare con i personaggi della storia utilizzando l\'intelligenza artificiale. Il modello AI (Codex AI 2B) funziona interamente sul tuo dispositivo, non richiede Internet e i tuoi dati non lasciano mai il tuo telefono. Accedi alla chat dei personaggi dalla pagina dei dettagli della storia.';

  @override
  String get iniKesfet => 'Scopri';

  @override
  String get platformIstatistikleri => 'Statistiche della piattaforma';

  @override
  String get charactername => 'nomecarattere';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Elimina definitivamente il tuo account. Questa azione non può essere annullata.';

  @override
  String get sadeceAbonelerIcin => 'Solo per gli abbonati';

  @override
  String get buyuBilgiGuctur => 'Magia: la conoscenza è potere';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Alcuni capitoli delle storie della serie originale potrebbero essere bloccati. Puoi aprire queste sezioni spendendo monete. Quando fai clic su una sezione bloccata, viene visualizzata la quantità di monete richiesta. Se non disponi di fondi sufficienti, visita Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Interessi e generi';

  @override
  String get ozelAbonelikSistemiIle =>
      'Inizia a guadagnare con uno speciale sistema di abbonamento.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Creato con Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Totale $sortedEntries.length Lingua diversa';
  }

  @override
  String get firstappearance => 'prima apparizione';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Ispirando la folla';

  @override
  String get toplamOkunma1 => 'LETTURE TOTALI';

  @override
  String get secenekEklenmemisYolKesik =>
      'Nessuna Opzione Aggiunta (Strada Interrotta)';

  @override
  String get oGeceSokakLambalari1 =>
      'Quella notte i lampioni non si spensero mai. Ma l’oscurità era più tagliente che mai.';

  @override
  String get ask1 => 'amore';

  @override
  String get hikayenizeCarpiciBirIsim =>
      'Dai alla tua storia un nome sorprendente';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'MESSAGGIO SPECIALE PER $userName';
  }

  @override
  String get henuzBirBolumYok => 'Non ci sono ancora capitoli';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabic';
  }

  @override
  String get mesajlarCodex => 'Messaggi - Codice';

  @override
  String get kullaniciAdiHandle => 'Nome utente (@handle)';

  @override
  String get appStoreUzerinden => 'tramite App Store';

  @override
  String get anaKarakterler => 'PERSONAGGI PRINCIPALI';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost Moneta';
  }

  @override
  String get baslik => 'TITOLO *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'L\'autore scriverà il capitolo successivo in base all\'opzione più votata! ($poll.totalVotes voti espressi)';
  }

  @override
  String get efektlerUygulaniyor => 'Gli effetti vengono applicati...';

  @override
  String get muzikManuelOlarakDurduruldu =>
      'La musica è stata interrotta manualmente.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Scrivi una breve descrizione che attirerà i lettori. Questo è il testo della vetrina per la tua storia...';

  @override
  String get hikayeTaslagaAlindi => 'Storia abbozzata';

  @override
  String hataEmessage(Object e) {
    return 'Errore: $e.messaggio';
  }

  @override
  String get motorBaslatilamadi => '(Il motore non è riuscito ad avviarsi)';

  @override
  String get icgudumeGuvenirim => 'Mi fido del mio istinto';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Sblocca con $coinCost Coin';
  }

  @override
  String get kahramaninZihninden => 'DALLA MENTE DELL\'EROE';

  @override
  String get enCokOkunanlar => 'I PIU\' LEGGI';

  @override
  String get birKullanici => 'un utente';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Sì! Come autore, puoi aggiungere note vocali ai tuoi capitoli. I lettori possono ascoltare la nota vocale dell\'autore durante la lettura del capitolo. Questa caratteristica rafforza il legame lettore-scrittore.';

  @override
  String get fransizcaFrancais => '🇫🇷 Francese (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Errore di caricamento della configurazione: $e';
  }

  @override
  String get populerYazarlar => 'Autori popolari';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Scrivi nuova narrativa, dirigi capitoli e fai crescere il tuo numero di lettori.';

  @override
  String yorumHatasiE(Object e) {
    return 'Errore nel commento: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Amori passionali, incontri indimenticabili ed emozioni intense';

  @override
  String get premiumOnly => 'Solo Premium';

  @override
  String get seniEnIyiTanimlayan => 'Quale caratteristica ti definisce meglio?';

  @override
  String get uyeliginizAktif => 'La tua iscrizione è attiva';

  @override
  String get cografiKonum => 'POSIZIONE GEOGRAFICA';

  @override
  String get kararNoktasi => 'PUNTO DECISIONE';

  @override
  String get example1WeekEarly =>
      'Esempio: 1 settimana di accesso anticipato ai capitoli, diritti sui nomi dei personaggi...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Utilizza il pannello di sinistra per iniziare a inviare messaggi o aprire una nuova conversazione.';

  @override
  String get editorunVitrini => 'VETRINA DELL\'EDITORE';

  @override
  String get paylastiginBirSeyiBegendi =>
      'mi è piaciuto qualcosa che hai condiviso';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Non puoi interagire con questo utente.';

  @override
  String get str0Coin => '] ?? 0 MONETA';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$conta utenti (%$percentage.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'chiedere aiuto';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Regni magici, draghi e viaggi leggendari';

  @override
  String get bolumBitirmeOrani => 'Tasso di completamento del dipartimento';

  @override
  String get yetersiz => 'INSUFFICIENTE';

  @override
  String get alintiBegeni => 'Cita/Mi piace';

  @override
  String get sonAktiviteler => 'ULTIME ATTIVITÀ';

  @override
  String get codexOrijinal => 'ORIGINALE CODEX';

  @override
  String get ingiltere => 'Inghilterra';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Aumenta la tua credibilità ottenendo un badge di autore verificato.';

  @override
  String get gunlukOkuma => 'Lettura quotidiana';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Invia notifiche coinvolgenti con emoji per attirare gli utenti verso l\'app.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Aggiungi un sondaggio alla fine della sezione in cui i lettori possono votare.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Errore di estrazione del testo: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Errore di output: $e';
  }

  @override
  String get yasDagilimi => '🎂DISTRIBUZIONE PER ETÀ';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Suggerimento per il reddito: il tuo tasso di conversione è pari a $conversionRate.toStringAsFixed(1)%! Costo in monete per episodio: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Controllo dello stato Premium non riuscito: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥DISTRIBUZIONE DI GENERE';

  @override
  String get birKullanici1 => 'Un utente';

  @override
  String get henuzBirMesajlasmaGecmisi =>
      'Non è ancora presente alcuna cronologia dei messaggi.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'Errore del listener FCM: $e';
  }

  @override
  String get normalBolumUcreti => 'Tariffa di sezione normale';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'La descrizione della storia non è stata ancora aggiunta.';

  @override
  String get sesNetlestirme => 'Chiarimento vocale';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Errore nella selezione dell\'immagine di copertina: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Aggiungi alla raccolta';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Inviato!';
  }

  @override
  String get seviyeAtladin => 'SEI SALUTO DI LIVELLO! 🎉';

  @override
  String get birGruptaHangiRolu => 'Che ruolo ricopri in un gruppo?';

  @override
  String get finansMagaza => 'FINANZA E NEGOZIO';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Puoi passare dalla modalità notturna alla modalità diurna utilizzando l\'interruttore di attivazione/disattivazione del tema dal menu a scomparsa nel menu in alto a destra.';

  @override
  String get enCokTakipciliYazarlar => 'GLI AUTORI PIÙ SEGUITI';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(contesto)!.paragraph $paragraphIndex! + 1 - $AppLocalizations.of(contesto)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Ha regalato la sua parte!';

  @override
  String get firtinaHerSeyiYok =>
      'La tempesta ha distrutto tutto. Ora sei il nuovo sovrano di quest\'isola...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Leggi questa fantastica storia interattiva nell\'app Codex: $storyTitle';
  }

  @override
  String get akisKayip => 'Flusso e perdita';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Errore di recupero tendenza: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'Nessuna biografia è stata ancora aggiunta.';

  @override
  String get coinprice => 'monetaPrezzo';

  @override
  String get sonYildizGemisi => 'L\'ultima astronave';

  @override
  String get iyiBirBaslikVe =>
      'Un buon titolo e un buon riassunto attirano il tuo lettore il 60% in più. Scrivi in ​​modo breve e coinvolgente.';

  @override
  String get profileimg => 'profiloImg';

  @override
  String get ozgurluk => 'libertà';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Se esci, la tua registrazione verrà cancellata. Sei sicuro?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Il badge premium speciale viene visualizzato sul tuo profilo e nei commenti.';

  @override
  String get isvicre => 'Svizzera';

  @override
  String bolumDocid(Object doc) {
    return 'Sezione $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'I PIÙ COMMENTATI';

  @override
  String get kizilGezegendeYasaminIlk =>
      'I primi passi della vita sul pianeta rosso.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Errore di creazione della chat: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Non esiste ancora una cronaca o una descrizione dettagliata di questa regione.';

  @override
  String get yukle => 'Carica';

  @override
  String get efsaneOlarakHatirlananBir =>
      'Con un eroe ricordato come una leggenda';

  @override
  String get hataOlustu1 => 'Si è verificato un errore:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Puoi iniziare da zero o impostare la tua storia in pochi secondi utilizzando il nostro modello già pronto.';

  @override
  String get girisYapKayitOl => 'Accedi/Registrati';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Messaggio ricevuto in primo piano: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Rinomina stanza';

  @override
  String get onemliBilgilendirme => '⚠️ INFORMAZIONI IMPORTANTI';

  @override
  String get isimsizDugum => 'Nodo Senza Titolo';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 mesi fa';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Aggiorna la password del tuo account in modo sicuro.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Non hai ancora alcuna cronologia di lettura.\\nInizia a leggere una storia!';

  @override
  String bolumI11(Object i) {
    return 'Sezione $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'PUNTO DI ABBANDONO RISCHIOSO';

  @override
  String get gizliGucSessizceHallederim =>
      'Potere nascosto: lo gestisco in silenzio';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Quando hai aperto gli occhi, ti sei ritrovato su un\'isola sconosciuta. Ci sono due strade davanti a te...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Benvenuto, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Errore di accesso a Google: $e';
  }

  @override
  String get cikVeSil => 'Esci ed elimina';

  @override
  String get codexIkiAnaHikaye =>
      'Codex offre due formati principali di storie:\\n\\n• Storia normale: scrittura di capitoli nello stile di un libro tradizionale.\\n• Storia tramite chat: narrazione in formato di messaggistica (dialogo in stile WhatsApp).\\n\\nPuoi aggiungere, modificare e pubblicare capitoli in entrambi i formati.';

  @override
  String get codexPremiumMonthlySubscription =>
      'L\'abbonamento mensile Codex Premium fornisce:\\n\\n• Esperienza senza pubblicità\\n• 45 monete Codex ogni mese\\n• Badge premium esclusivo sul tuo profilo e nei commenti\\n\\nL\'abbonamento è gestito tramite Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Nome utente Twitter/X';

  @override
  String get bolumSayisi => 'Numero di episodi';

  @override
  String get kitaplikta => 'nella biblioteca';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Elenca 2 diverse decisioni che il lettore può prendere.';

  @override
  String get yazarOnaylariMaviTik =>
      'Approvazione dell\'autore (segno di spunta blu)';

  @override
  String get yayinlananHikaye => 'STORIA PUBBLICATA';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Fare clic qui sopra per mostrare un annuncio speciale agli utenti che aprono l\'applicazione.';

  @override
  String get yayinlaniyor => 'Pubblicazione...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$prezzo Moneta/mese';
  }

  @override
  String get farkliHesaplaGirisYap => 'Accedi/Esci con un account diverso';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Questo messaggio verrà inviato a tutti gli utenti della piattaforma senza eccezioni. Si prega di utilizzare con attenzione.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Il tempo sta per scadere. Troveremo la verità?';

  @override
  String get yazarStudyosu1 => 'STUDIO DI SCRITTURA';

  @override
  String get secki => 'SELEZIONE';

  @override
  String get danismanPlanYaparim => 'Consulente: faccio progetti';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Quando mi trovavo all\'ultimo confine dell\'universo, non c\'era più niente a cui guardare indietro. Solo un sussurro e un ricordo splendente.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Errore caricamento memo vocale: $e';
  }

  @override
  String get herTurluSoruVe => 'Per qualsiasi domanda e suggerimento';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Pioggia leggera e ritmo lofi in sincronia con i lettori in una stanza tranquilla';

  @override
  String get profilCodex1 => ' - Profilo - Codice';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Errore di riproduzione musicale: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Tocca l\'icona del commento nella parte inferiore della schermata di lettura per scrivere un commento sul capitolo. Puoi anche selezionare un paragrafo per lasciare un commento in linea direttamente su quella sezione specifica.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Ieri $DateFormat.Hm().format(data)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 Riposo oculare (filtro luce blu)';

  @override
  String get podcastTarzi => 'stile podcast';

  @override
  String get tumHikayeler => 'Tutte le storie';

  @override
  String get baslangic => 'Inizio';

  @override
  String get kararAnketiEkle => 'Aggiungi sondaggio decisionale';

  @override
  String get buttonInTheBottom =>
      'nel menu in basso per creare una nuova storia. Aggiungi un titolo, un\'immagine di copertina, una categoria, dei tag e le informazioni sul personaggio. Quindi scegli tra';

  @override
  String get dileGoreBildirimGonder => 'INVIA NOTIFICA PER LINGUA';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Fai clic su una storia nella home page o nella sezione Esplora. Nella pagina dei dettagli della storia';

  @override
  String get oGeceSokakLambalari2 =>
      'Quella notte i lampioni non si spensero mai. Ma l\'oscurità era più tagliente che mai...';

  @override
  String get interaktif => 'interattivo';

  @override
  String get codexYazari => 'Autore del codice';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: errore durante la lettura degli swipe (controlla le regole): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Iscrivendoti a questo autore, avrai accesso a episodi esclusivi, contenuti dietro le quinte e privilegi della community degli autori.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inHours anni fa';
  }

  @override
  String get comez => 'novizio';

  @override
  String get introduceTuCorreoPara =>
      'Introduce tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'Notifica per lingua';

  @override
  String get topluAlimdaBolumUcreti =>
      'Commissione di sezione per acquisto in blocco';

  @override
  String get fotograf => 'foto';

  @override
  String get donusumOrani => 'Tasso di conversione';

  @override
  String get kategoriSecin => 'Seleziona categoria';

  @override
  String get netGelirYazaraKalan => 'Reddito netto (resto all\'autore)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'Nei capitoli con narrazione audio, si apre un lettore audio premium. Offre funzionalità come tracciamento del testo in stile karaoke, equalizzatore, segnalibri, controllo della velocità, timer di spegnimento e download.';

  @override
  String get geceOkumalari => 'Letture notturne';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'Un badge esclusivo appare sul tuo profilo e nei commenti.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'Questa storia è gratuita. Modifica le opzioni di prezzo nelle impostazioni per iniziare a guadagnare monete.';

  @override
  String get kullaniciDuzeltildi => '] utente corretto.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Qui tutto è molto diverso da come sembra...';

  @override
  String get genelBakis => 'PANORAMICA';

  @override
  String countKisi(int count) {
    return '$count people';
  }

  @override
  String hataE1(Object e) {
    return 'Errore: $e';
  }

  @override
  String get secenekB => 'Opzione B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:ha detto|ha chiesto|ha gridato|ha sussurrato|ha detto)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODICE MONETA';

  @override
  String get codexCoinsAreThe =>
      'Le monete Codex sono la valuta virtuale in-app. Puoi guadagnarli:\\n\\n• Accesso giornaliero\\n• Leggendo storie\\n• Abbandonando\\n• Guadagnando badge di obiettivi\\n• Posizionandosi in cima alla classifica\\n\\nPuoi anche acquistare monete dal Negozio di monete tramite Google Play.';

  @override
  String get yonetDuzenle => 'Gestisci e modifica';

  @override
  String get sonSoruSeninHikyen =>
      'Ultima domanda: come dovrebbe finire la tua storia?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Puoi iniziare a leggere premendo il pulsante. È possibile modificare la dimensione del testo, il carattere, l\'interlinea e il tema di lettura (Chiaro, Scuro, Seppia, Carta) nella schermata di lettura.';

  @override
  String get tamamlandi1 => 'completato';

  @override
  String get takipciler => 'seguaci';

  @override
  String get dugum => 'Nodo';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Unisciti a noi per scrivere la tua storia, discutere con la community e altro ancora.';

  @override
  String get premiumEserinizBulunmuyor => 'Non hai un lavoro premium';

  @override
  String get huzun => '#tristezza';

  @override
  String get buyukSavaslarVeZaferler => 'Grandi battaglie e vittorie';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTICA] ProfileCheckWrapper -> Restituzione di CompleteProfileScreen';

  @override
  String get takipEt => 'SEGUI';

  @override
  String get noPremiumStoriesYet => 'Nessuna storia premium ancora';

  @override
  String get turkceTr => 'Turco (TR)';

  @override
  String get islemler => 'Transazioni';

  @override
  String get dengeliOkuma => 'LETTURA EQUILIBRATA';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Le ombre del passato ci seguono...';

  @override
  String get ortKalmaSuresi => 'Media Durata del soggiorno';

  @override
  String get kufur1 => 'giurare1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Sezione: $opzioneTesto';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Aiuta questo autore a produrre storie migliori e a creare nuovi mondi supportandolo! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Collega il tuo a una tua storia pubblicata.';

  @override
  String get aktifKullanicilarGorecek => 'Attivo (gli utenti vedranno)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders legge in questa sezione';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Scopri - Codice';
  }

  @override
  String get butonunaTiklayin => 'Fare clic sul pulsante.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'Ho un grande segreto da raccontarti... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount persone stanno attualmente leggendo questa storia con te';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Discussioni - Codice';
  }

  @override
  String get channelNameOnProfile => 'Nome del canale sul profilo';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Errore del messaggio iniziale: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'ORE DI LETTURA ATTIVA DELLA GIORNATA';

  @override
  String get profilimCodex => 'Il mio profilo - Codice';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Cliccando puoi vedere tutte le storie che hai letto, l\'ultimo episodio che hai interrotto e il tempo di lettura.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTICA] ProfileCheckWrapper -> Ritorno alla schermata principale!';

  @override
  String get bunuOkuyanlarSunuDa =>
      'Le persone che hanno letto questo leggono anche questo';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Gestisci qui gli annunci che appaiono quando gli utenti aprono l\'applicazione o il sito web, la loro durata e le percentuali di visualizzazione/clic.';

  @override
  String get banaGercektenGuveniyorMusun => 'Ti fidi davvero di me?';

  @override
  String get yazaski => 'Amore estivo';

  @override
  String get kagit1 => 'carta';

  @override
  String get chaptersWithAudioNarration =>
      'I capitoli con narrazione audio aprono un lettore audio premium con tracciamento del testo in stile karaoke, equalizzatore, segnalibri, controllo della velocità, timer di spegnimento e opzioni di download.';

  @override
  String get isimsizEser => 'Opera senza titolo';

  @override
  String get henuzHikayeBulunamadi => 'Nessuna storia ancora trovata';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$categoria - Esplora - Codice';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Il suono che senti quando chiudi gli occhi è in realtà l\'urlo silenzioso del passato.';

  @override
  String get kullaniciYok => 'Nessun utente!';

  @override
  String get str1824Yas => '18 - 24 anni';

  @override
  String get yorumOrani => 'Tasso di commento';

  @override
  String get isimsizKitap => 'Libro senza titolo';

  @override
  String get muzikJustaudioIleBaslatildi =>
      'La musica è iniziata con just_audio.';

  @override
  String get terkNoktasi => '🔴 Punto di abbandono';

  @override
  String get italya => 'Italia';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$Prezzo calcolato per capitolo con monete scontate';
  }

  @override
  String get sistemYapilandirma => 'SISTEMA E CONFIGURAZIONE';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinuti minuti fa';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'Cosa fai nel tuo tempo libero?';

  @override
  String get ara => 'Cerca...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours ore fa';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return 'Monete guadagnate \$ nette';
  }

  @override
  String get acilisPopupDuyurulari => 'Apertura degli annunci pop-up';

  @override
  String get zorBirKararVermek =>
      'Devi prendere una decisione difficile. Qualunque cosa tu faccia?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] mi è piaciuto qualcosa che hai condiviso.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'Lascia che apra la porta segreta del castello';

  @override
  String get sistemMesaji => 'System Message';

  @override
  String get codex => 'Codex ✨';

  @override
  String get hedefDil => 'Target Language';

  @override
  String get ozet => 'SUMMARY';

  @override
  String get satislar => 'SALES';

  @override
  String get odemeler => 'PAYMENTS';

  @override
  String get magaza => 'STORE';

  @override
  String get belirtmekIstemiyorum => 'Prefer Not to Say';

  @override
  String get sohbetEt => 'Chat';

  @override
  String get begeni => 'Like';

  @override
  String get yeniYanit => 'New Reply';

  @override
  String get konumIzniReddedildi => 'Location permission denied';

  @override
  String get harikaBirHikayeYaz => 'Write a Great Story!';

  @override
  String get paylas => 'Share';

  @override
  String get yolunSonuBelirsiz => 'The end of the path is uncertain...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Earning, purchasing and responsibilities';

  @override
  String get codexWrapped1 => 'Codex Wrapped';

  @override
  String get memberAddedSuccessfully => 'Member added successfully!';

  @override
  String get addMember => 'Add Member';

  @override
  String get searchByUsername => 'Search by username...';

  @override
  String get shareChannel => 'Share Channel';

  @override
  String get addMembers1 => 'Add Members';

  @override
  String get editChannel1 => 'Edit Channel';

  @override
  String get deleteChannel => 'Delete Channel';

  @override
  String get thisActionCannotBeUndone => 'This action cannot be undone';

  @override
  String get deleteChannel1 => 'Delete Channel?';

  @override
  String get leaveChannel => 'Leave Channel';

  @override
  String get youWillNoLongerReceiveMessages =>
      'You will no longer receive messages';

  @override
  String get leaveChannel1 => 'Leave Channel?';

  @override
  String get inviteOthersToJoin => 'Invite others to join';

  @override
  String get channelId => 'Channel ID';

  @override
  String get channelIdCopiedToClipboard => 'Channel ID copied to clipboard';

  @override
  String get channelOwner => 'CHANNEL OWNER';

  @override
  String get roomManagement => 'ROOM MANAGEMENT';

  @override
  String get changePassword1 => 'Change Password';

  @override
  String get detayPaneli => 'Detail Panel';

  @override
  String get dilLanguage => 'Language';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Repair System';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Write a striking sentence or quote to attract readers.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'You can add a short subtitle or context.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Upload a custom background photo or customize color gradients.';

  @override
  String get hikayenizeCarpiciBirIsimVerin => 'Give your story a striking name';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'I own the copyright of this story.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'This story contains adult content.';

  @override
  String get codexOriginals1 => 'Codex Originals';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Most read and discussed stories by the community';

  @override
  String get enCokOkunan10Hikaye => 'Top 10 Most Read Stories';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Magic, adventure, school and immersive universes';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'High-rated, hidden gems waiting to be discovered';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Manage your account security and user preferences.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Earn from your works, upgrade your author status and join events.';

  @override
  String get toplulukEtkinlikler => 'Community & Events';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Platform rules, terms of use and privacy policies.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Access system management, moderation, finance and showcase tools.';

  @override
  String get kutuphane => 'Library';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'Create a novel or story fiction';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'This channel is for in-app alerts.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Sends emoji notifications based on device language.';

  @override
  String get addPeopleToRoom => 'Add People to Room';

  @override
  String get searchMembers1 => 'Search members';

  @override
  String get noAccessibleMembersFound => 'No accessible members found.';

  @override
  String get roomName => 'Room Name';

  @override
  String get categoryName => 'Category Name';

  @override
  String get voiceRoomFree => 'Voice Room (Free)';

  @override
  String get imageUrlOptional => 'Image URL (Optional)';

  @override
  String get perdePitch => 'Pitch';

  @override
  String get syncStats => 'Sync Stats';

  @override
  String get shareToChannel => 'Share to Channel';

  @override
  String commentCountYorum(int count) {
    return '$count Comments';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Stories • $followers Followers';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Created with Codex';
  }

  @override
  String priceCoinAy(String price) {
    return '$price Coins/month';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes min';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Words';
  }

  @override
  String durumStatus(String status) {
    return 'STATUS: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'LOGO SIZE: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'DATE: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Type a tag and press Enter';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Type a character name and press Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Exclusive series you can only read on Codex';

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
    return '📖 $storyTitle — $authorName';
  }

  @override
  String markerIndex(int index) {
    return 'Marker $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'I\'m $name! $description';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ System Repaired: $result';
  }

  @override
  String get varsayilan => 'DEFAULT';

  @override
  String get ornBolum4tenDiyalog =>
      'Es.: Un dialogo indimenticabile dal Capitolo 4...';

  @override
  String get profilFotografiSubtitle =>
      'Avatar circolare che apparirà nelle tue storie e nei tuoi commenti.';

  @override
  String get kapakFotografiSubtitle =>
      'Immagine ampia che apparirà nella parte superiore del tuo profilo. Consigliato: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName ti ha regalato il capitolo \"$chapterTitle\"!';
  }

  @override
  String get birOkur => 'Un Lettore';

  @override
  String get codysStudyo => 'STUDIO CODY\'S';

  @override
  String get yeniCodysTeaserOlustur => 'Crea Nuovo Teaser Cody\'s';

  @override
  String get codysYayinla => 'Pubblica Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Pubblica il Teaser Cody\'s su Esplora';

  @override
  String get hikayeBaglantisiIstegeBagli =>
      '1. Collegamento Storia (Opzionale)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Collega il tuo teaser Cody\'s a una delle tue storie pubblicate.';

  @override
  String get alintiTeaserMetni => '2. Citazione e Testo Teaser';

  @override
  String get yazarNotuAciklama =>
      '3. Nota dell\'Autore / Descrizione (Opzionale)';

  @override
  String get gorselDegradeTasarimi => '4. Design Grafico e Gradiente';

  @override
  String get bagimsizCodys => 'Cody\'s Indipendente';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Non hai storie pubblicate. Puoi anche pubblicare Cody\'s in modo indipendente.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Devi accedere per condividere un Cody\'s.';

  @override
  String get codysBasariylaYayinlandi => 'Cody\'s pubblicato con successo! 🎉';

  @override
  String get codysOlusturCodex => 'Crea Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Sei sicuro di voler eliminare il nodo \"$title\"?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" eliminato.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Leggi questa fantastica storia interattiva sull\'app Codex: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Scrivi una breve descrizione per affascinare i lettori. Questo è il testo in vetrina della tua storia...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Impossibile creare la password: $error';
  }

  @override
  String get buradanBaslaUst => '1. INIZIA QUI';

  @override
  String get hikayeSonuUst => 'FINE DELLA STORIA';

  @override
  String get kararNoktasiUst => 'PUNTO DI DECISIONE';

  @override
  String get son => 'Fine';

  @override
  String get eksik => 'Mancante';

  @override
  String get baslikZorunlu => 'TITOLO *';

  @override
  String get kategoriZorunlu => 'CATEGORIA *';

  @override
  String get dilZorunlu => 'LINGUA *';

  @override
  String get hedefKitle => 'PUBBLICO TARGET';

  @override
  String get kapakResmiUst => 'IMMAGINE DI COPERTINA';

  @override
  String get orijinal => 'Originale';

  @override
  String get isimsizHikaye => 'Storia Senza Titolo';

  @override
  String get azOnce => 'Poco fa';

  @override
  String get begen => 'Mi piace';

  @override
  String get yorum => 'Commento';

  @override
  String get hediye => 'Regalo';

  @override
  String get geri => 'Indietro';

  @override
  String get yetiskin => 'Per Adulti';

  @override
  String get karakterler => 'Personaggi';

  @override
  String get evet => 'Sì';

  @override
  String get hayir => 'No';

  @override
  String get genel => 'Generale';

  @override
  String get detaylar => 'Dettagli';

  @override
  String get ayarlar => 'Impostazioni';

  @override
  String get yeniHikayeOlustur => 'Crea una nuova storia';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Definisci le informazioni di base della tua storia';

  @override
  String get anonim => 'Anonimo';

  @override
  String get bolumlerUpper => 'CAPITOLI';

  @override
  String get yazarUpper => 'AUTORE';

  @override
  String get yorumlarUpper => 'COMMENTI';

  @override
  String get duetBadge => 'DUETTO';

  @override
  String get interaktifUpper => 'INTERATTIVO';

  @override
  String get goruntulenmeStat => 'Visualizzazioni';

  @override
  String get begeniStat => 'Mi piace';

  @override
  String get yorumStat => 'Commenti';

  @override
  String get kelimeStat => 'Parole';

  @override
  String get okumaStat => 'Tempo di lettura';

  @override
  String get yayinTarihiLabel => 'Data di pubblicazione';

  @override
  String get durumLabel => 'Stato';

  @override
  String get dilLabel => 'Lingua';

  @override
  String get telifLabel => 'Diritto d\'autore';

  @override
  String get hedefKitleLabel => 'Pubblico di riferimento';

  @override
  String get kelimeSuffix => 'parole';

  @override
  String get dakikaSuffix => 'min';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return 'Capitolo $number';
  }

  @override
  String get badgeOriginal => 'ORIGINALE';

  @override
  String get readsCountSuffix => 'Letture';

  @override
  String get likesCountSuffix => 'Mi piace';

  @override
  String get collectionNightReadsTitle => 'Letture Notturne';

  @override
  String get collectionNightReadsSubtitle =>
      'Storie avvincenti di mistero e thriller prima di dormire';

  @override
  String get collectionEpicWorldsTitle => 'Mondi Epici';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Regni magici, draghi e viaggi leggendari';

  @override
  String get collectionHeartbeatTitle => 'Batticuore';

  @override
  String get collectionHeartbeatSubtitle =>
      'Amori appassionati, incontri indimenticabili ed emozioni intense';

  @override
  String get tagTrailers => '🎬 Trailer';

  @override
  String get tagAudio => '🎙️ Audio';

  @override
  String get tagNewDiscoveries => '✨ Nuove Scoperte';

  @override
  String get startCodysFeed => 'Avvia feed di Cody\'s';

  @override
  String get firstChapter => 'Capitolo 1';

  @override
  String get untitledBook => 'Libro senza titolo';

  @override
  String get tagGlobal => 'Globale';

  @override
  String get enYeni => 'Più recenti';

  @override
  String get sonuc => 'Risultati';

  @override
  String get aboutUs => 'Chi siamo';

  @override
  String get rules => 'Regole della comunità';

  @override
  String get contact => 'Contatto e supporto';

  @override
  String get legalNotice => 'Avviso legale';

  @override
  String get aboutUsTitle => 'A proposito del Codice';

  @override
  String get aboutUsContent =>
      'BENVENUTO A CODEX - IL FUTURO DELLA NARRAZIONE DIGITALE\n\n1. CHI SIAMO\nCodex è una piattaforma interattiva di lettura di storie e scrittura creativa di nuova generazione progettata per lettori e autori di tutto il mondo. Uniamo design visivo coinvolgente, meccaniche di scelta narrativa basate su rami, discussioni della community e monetizzazione dei creatori in un\'esperienza multipiattaforma senza soluzione di continuità disponibile su Web, iOS e Android.\n\n2. ESPERIENZA DI LETTURA INTERATTIVA\n- Scelte del lettore: modella la trama nei punti di giunzione chiave ed esplora finali alternativi.\n- Citazioni brevi di Cody: scopri momenti, citazioni e teaser accattivanti della storia realizzati con carte sfumate personalizzate.\n- Audio e narrazione: ascolta storie con un ricco audio narrativo e una riproduzione della colonna sonora coinvolgente.\n- Discussioni dal vivo e commenti in linea: connettiti con gli altri lettori direttamente all\'interno dei paragrafi dei capitoli.\n\n3. PER SCRITTORI E CREATORI\n- Monetizzazione dei creatori: guadagna dalle tue storie attraverso blocchi di capitoli premium, mance ai lettori e abbonamenti esclusivi agli autori.\n- Creator Studio: crea storie, gestisci le schede dei personaggi, imposta i nodi dei rami, monitora le analisi e personalizza i prezzi di sblocco dei capitoli.\n- Badge di autore verificato: costruisci reputazione, acquisisci visibilità sui cartelloni pubblicitari di tendenza e preleva i guadagni direttamente sul tuo conto bancario.\n\n4. ACCESSIBILITÀ GLOBALE\nCodex è localizzato in 60 lingue globali con traduzione istantanea e web design reattivo, dando potere a narratori e lettori in ogni continente.\n\nMissione: consentire a ogni voce di raccontare la propria storia e offrire ai lettori mondi sconfinati e coinvolgenti.';

  @override
  String get communityRulesTitle =>
      'Linee guida della community e regole sui contenuti';

  @override
  String get communityRulesContent =>
      'LINEE GUIDA DELLA COMUNITÀ DEL CODEX E POLITICHE SUI CONTENUTI\nUltimo aggiornamento: 2026\n\n1. RISPETTO E SICUREZZA\nCodex è una comunità accogliente per l\'espressione creativa. Manteniamo tolleranza zero per:\n- Molestie, bullismo, minacce o incitamento all\'odio rivolti a razza, etnia, religione, disabilità, genere o orientamento sessuale.\n- Doxxing, condivisione di dati personali privati ​​o impersonificazione di altri individui o creatori.\n\n2. PROPRIETÀ INTELLETTUALE E OPERA ORIGINALE\n- Mantieni il 100% dei tuoi diritti di proprietà intellettuale per le storie originali pubblicate su Codex.\n- È severamente vietato il plagio, la copia, la traduzione senza esplicita autorizzazione o il caricamento di opere protette da copyright.\n- La ripetuta violazione del copyright comporta la sospensione permanente dell\'account e la rimozione dei contenuti.\n\n3. CONTENUTI MATURI E SENSIBILI\n- Le storie che contengono temi maturi (violenza, romanticismo esplicito, thriller psicologici) devono essere adeguatamente contrassegnate con l\'etichetta 18+ Mature al momento della pubblicazione.\n- I contenuti espliciti senza etichetta o che comportano danni ai minori verranno immediatamente eliminati in modo permanente.\n\n4. USO CORRETTO E CONDOTTA NELLA COMUNITÀ\n- Non inviare spam alle sezioni dei commenti, ai forum di discussione o agli elenchi di lettura con collegamenti promozionali o contenuti non pertinenti.\n- La manipolazione delle metriche di lettura, l\'aumento artificiale dei voti o il botting degli account sono severamente vietati.';

  @override
  String get contactUsTitle => 'Centro contatti e assistenza';

  @override
  String get contactUsContent =>
      'HAI BISOGNO DI AIUTO O HAI DOMANDE? SIAMO QUI PER TE\n\n1. E-MAIL DI SUPPORTO UFFICIALE\nPer assistenza tecnica, domande sull\'account, domande su pagamenti/portafogli o feedback generale:\n- E-mail: hello@codexstories.com\n- Tempo di risposta tipico: entro 24-48 ore lavorative.\n\n2. SUPPORTO ALL\'AUTORE E ALLA VERIFICA\nSe sei uno scrittore che richiede lo stato di badge verificato, una partnership sulle entrate degli abbonamenti o richieste di contratti:\n- Prefisso riga oggetto: [Supporto autore] o [Richiesta di verifica]\n- Invia a: hello@codexstories.com\n\n3. AVVISI DI RIMOZIONE DI COPYRIGHT E DMCA\nSe ritieni che i contenuti del Codex violino il tuo copyright, ti preghiamo di fornire:\n- Identificazione dell\'opera protetta da copyright.\n- URL/Link del materiale in violazione.\n- Prova di proprietà e informazioni di contatto.\n- Inviare a: hello@codexstories.com con oggetto [Avviso DMCA].\n\n4. SOCIALE E COMUNITÀ\nSegui i nostri canali ufficiali per aggiornamenti della piattaforma, concorsi di scrittura e sfide di lettura.';

  @override
  String get legalDisclosureFullContent =>
      'INFORMAZIONI LEGALI, POLITICA DI MONETIZZAZIONE E DISCLAIMER\nUltimo aggiornamento: 2026\n\n1. ECONOMIA DELLA MONETA DIGITALE\n- Le monete acquistate all\'interno del Codex sono beni virtuali in-app utilizzati esclusivamente per sbloccare capitoli premium, dare suggerimenti agli autori e accedere a contenuti esclusivi.\n- Le monete virtuali non contengono equivalente in contanti e non possono essere rimborsate o trasferite al di fuori della piattaforma.\n\n2. GUADAGNI E PRELIEVI DELLO SCRITTORE\n- Gli scrittori verificati che guadagnano monete tramite capitoli bloccati, pass di abbonamento e suggerimenti possono richiedere pagamenti fiat tramite il Portafoglio dello scrittore.\n- Le richieste di pagamento sono soggette a soglie minime di prelievo, verifica di elaborazione standard e normative fiscali regionali.\n\n3. TARIFFA DELLA PIATTAFORMA E COSTI OPERATIVI\n- Il Codex trattiene una tariffa standard per la piattaforma per coprire l\'infrastruttura del server, l\'archiviazione dei dati nel cloud, le commissioni per l\'elaborazione dei pagamenti e la manutenzione continua delle funzionalità.\n\n4. ESCLUSIONE DI RESPONSABILITÀ\n- Tutte le storie, i commenti e le discussioni generati dagli utenti rappresentano esclusivamente il punto di vista dei rispettivi autori.\n- Codex non garantisce che il servizio sarà ininterrotto o privo di errori, ma si impegna per la massima affidabilità e integrità dei dati.';

  @override
  String get webGuestBannerText =>
      'Effettua il login per leggere storie e capitoli sul Codex.';

  @override
  String get storyPricingSettings => 'Impostazioni dei prezzi delle storie';

  @override
  String get manageStory => 'Maneggio';

  @override
  String get notificationsSeoDesc => 'Centro notifiche e feedback del Codex.';

  @override
  String get notificationsSubtitle =>
      'Attività sulle tue storie, interazioni di lettura e annunci della community';

  @override
  String get markAllReadSuccess =>
      'Tutte le notifiche contrassegnate come lette.';

  @override
  String get supportAndFeedback => 'Supporto e feedback';

  @override
  String get noNotificationsYet => 'Nessuna notifica ancora.';

  @override
  String get contactCodexTeam => 'Contatta il team del Codice';

  @override
  String get contactCodexTeamDesc =>
      'Condividi con noi il tuo feedback, idee sulle funzionalità o problemi tecnici.';

  @override
  String get feedbackSentSuccess =>
      'Il tuo feedback è stato inviato con successo. Grazie!';

  @override
  String get loginToViewNotifications =>
      'Accedi per visualizzare le tue notifiche';

  @override
  String get leaderboardSeoDesc =>
      'Classifica del Codex: scrittori ai primi posti, opere di tendenza e lettori più attivi.';

  @override
  String get leaderboardSubtitle =>
      'Scrittori di alto livello, lavori di tendenza e lettori più attivi su Codex';

  @override
  String get metricReads => 'Legge';

  @override
  String get liste => 'Elenco';

  @override
  String get alinti => 'Citazione';

  @override
  String get kategorilerVeKanallar => 'Categorie e canali';

  @override
  String get tartismaBaslatAciklama =>
      'Condividi i tuoi pensieri con la community, fai domande o discuti teorie.';

  @override
  String get reklamKoduHtmlScript =>
      'Codice dell\'annuncio (HTML/Script/Google AdSense)';

  @override
  String get yayinlaKisaYol => 'per pubblicare rapidamente';

  @override
  String get gundemdekiKonular => 'Argomenti di tendenza';

  @override
  String get ilkTartismayiSenBaslat =>
      'Nessun argomento è stato ancora aperto qui. Sii il primo ad iniziare una discussione!';

  @override
  String get etiketEkleHint =>
      'Aggiungi tag (ad esempio #fantasy, #personaggi)...';

  @override
  String get tartismaIcerigi => 'Contenuto della discussione';

  @override
  String get hikayeBagla => 'Allega storia';

  @override
  String get reklamKoduHint =>
      'Incolla qui il tuo codice <script>...</script> o <ins class=\'adsbygoogle\'>...</ins>';

  @override
  String get inceleDetay => 'Esplora';

  @override
  String get sohbetlerdeAra => 'Cerca nelle chat...';

  @override
  String get bannerBaslik => 'Titolo dello striscione';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Abilita il posizionamento di annunci nativi e script nel sito web.';

  @override
  String get saatOnce => 'ore fa';

  @override
  String get lutfenBirBaslikGirin => 'Inserisci un titolo';

  @override
  String get sponsorlu => 'Sponsorizzato';

  @override
  String get sponsorluIcerik => 'Contenuti sponsorizzati';

  @override
  String get gorsel => 'Immagine';

  @override
  String get kanallardaAra => 'Cerca nei canali...';

  @override
  String get sen => 'Tu';

  @override
  String get tartismaBasariylaOlusturuldu =>
      'Discussione pubblicata con successo!';

  @override
  String get oku => 'Leggi';

  @override
  String get tartismaIcerikHint =>
      'Quali sono i tuoi pensieri? Scrivi i dettagli qui...';

  @override
  String get hikayeSec => 'Seleziona una storia';

  @override
  String get tartismaBasligiHint =>
      'Scrivi un titolo avvincente che riassuma l\'argomento principale...';

  @override
  String get sponsorluIcerikAciklama =>
      'Consigli curati e annunci degli editori per la nostra community.';

  @override
  String get baglantiPanoyaKopyalandi => 'Link copiato negli appunti!';

  @override
  String get haftaninYazarlari => 'Scrittori della settimana';

  @override
  String get egik => 'Corsivo';

  @override
  String get birHataOlustu => 'Si è verificato un errore';

  @override
  String get teoriVeInceleme => 'Teoria e revisione';

  @override
  String get yenile => 'Aggiorna';

  @override
  String get gorselEkle => 'Aggiungi immagine';

  @override
  String get ayarlarBasariylaKaydedildi => 'Impostazioni salvate con successo!';

  @override
  String get lutfenBirIcerikGirin => 'Inserisci il contenuto della discussione';

  @override
  String get yazarlarYukleniyor => 'Caricamento scrittori...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Impostazioni personalizzate dello sponsor/banner promozionale';

  @override
  String get sonucBulunamadi => 'Nessun risultato trovato';

  @override
  String get ornekBannerAciklama =>
      'ad esempio: Scopri subito la nostra nuova serie fantasy!';

  @override
  String get yeniBirTartismaBaslat => 'Inizia una nuova discussione';

  @override
  String get iptal => 'Annulla';

  @override
  String get dakikaOnce => 'minuti fa';

  @override
  String get mesajlar => 'Messaggi';

  @override
  String get toplulukKurallariKisa =>
      'Usa un linguaggio rispettoso, avvisa degli spoiler e rispetta il copyright.';

  @override
  String get ornekBannerBaslik =>
      'ad esempio: Libro in primo piano della settimana';

  @override
  String get birKanalSecin => 'Seleziona un canale';

  @override
  String get reklamAyarlariniKaydet => 'Salva le impostazioni degli annunci';

  @override
  String get bannerHedefBaglanti => 'Collegamento target banner (URL)';

  @override
  String get kanallar => 'Canali';

  @override
  String get reklamlariEtkinlestir => 'Abilita annunci';

  @override
  String get tartismaBasligi => 'Titolo della discussione';

  @override
  String get kalin => 'Grassetto';

  @override
  String get hikayeAraHint => 'Cerca il titolo o l\'autore della storia...';

  @override
  String get bagliHikaye => 'Storia allegata';

  @override
  String get yeniBirSohbetBaslatin =>
      'Cerca o utilizza il pulsante Nuovo messaggio per iniziare a chattare con un lettore o uno scrittore.';

  @override
  String get tartismayiYayinla => 'Pubblica discussione';

  @override
  String get profil => 'Profilo';

  @override
  String get yazarlikTavsiyesi => 'Consigli per la scrittura';

  @override
  String get kod => 'Codice';

  @override
  String get reklamYonetimi => 'Gestione degli annunci';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Condividi i tuoi pensieri, teorie o domande con la community...';

  @override
  String get reklamYonetimiAciklama =>
      'Configura gli spazi degli annunci e degli sponsor sul sito web.';

  @override
  String get toplulukKurallari => 'Linee guida della comunità';

  @override
  String get hikayeHakkinda => 'A proposito di storia';

  @override
  String get bannerAciklama => 'Descrizione della bandiera';

  @override
  String get bannerGorselUrl => 'URL dell\'immagine del banner';

  @override
  String get direktMesajlar => 'Messaggi diretti';

  @override
  String get kesfet => 'Esplora';

  @override
  String get birSohbetSecin => 'Seleziona una chat';

  @override
  String get pulseSixtyLanguagesLiterature => 'Letteratura in 60 lingue';

  @override
  String get pulseAudioStoriesAndNarration => 'Storie audio e narrazioni';

  @override
  String get pulseInteractiveAndCoAuthored => 'Interattivo e multiautore';

  @override
  String get pulseWriterAndReaderClubs => 'Club di scrittori e lettori';

  @override
  String get appleSignInAdminTitle => 'Accedi con Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Mostra o nascondi l\'opzione Accedi con Apple per utenti web e mobili.';

  @override
  String get secureAuthNote =>
      'Accesso sicuro e crittografato • La tua privacy è protetta';

  @override
  String get kitapKulubu => 'Club del libro';

  @override
  String get yazarlikTavsiyeleri => 'Consigli di scrittura';

  @override
  String get karakterAnalizi => 'Analisi dei personaggi';

  @override
  String get evrenTasarimi => 'Costruzione del mondo';

  @override
  String get sesliHikayeler => 'Storie audio';

  @override
  String get codexUyesi => 'Membro di Codex';

  @override
  String get tartisma => 'Discussione';

  @override
  String get tumAkis => 'Tutti i feed';

  @override
  String get populerVeTrend => 'Popolari & Tendenze';

  @override
  String get benimBasliklarim => 'I miei argomenti';

  @override
  String get okur => 'Lettore';

  @override
  String get anladim => 'CAPITO';

  @override
  String get baglantiyiKopyala => 'Copia link';

  @override
  String get tartisBaglantiKopyalandi =>
      'Link della discussione copiato negli appunti!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Sei sicuro di voler eliminare questo commento?';

  @override
  String get yorumuSil => 'Elimina commento';

  @override
  String get userProfileNotFoundDesc =>
      'Il profilo utente cercato non esiste o è stato eliminato.';

  @override
  String get accountDeleted => 'Account eliminato';

  @override
  String get accountDeletedDesc =>
      'Questo utente ha eliminato il proprio account o l\'account non è più attivo.';

  @override
  String get yazaraAboneOl => 'Abbonati all\'autore';

  @override
  String get jetonPaketleri => 'Pacchetti di monete';

  @override
  String get codyBaglantisiKopyalandi =>
      'Link di Cody\'s copiato negli appunti!';

  @override
  String get seckinIcerik => 'Contenuto premium';

  @override
  String get yazarProfilineGit => 'VAI AL PROFILO';

  @override
  String get kayitliKitaplar => 'Storie salvate';

  @override
  String get kutuphanemdeAraHint => 'Cerca nella libreria (titolo, autore)...';

  @override
  String get sonEklenenler => 'Aggiunti di recente';

  @override
  String get sonOkunanlar => 'Letti di recente';

  @override
  String get dilVeBolge => 'Lingua e regione';

  @override
  String get gorselIipucu => 'Suggerimento immagine';

  @override
  String get galeriyiAc => 'Apri galleria';

  @override
  String get versiyon => 'Versione';

  @override
  String get bugunKatildin => 'Iscritto oggi';

  @override
  String get bugunKatildi => 'Iscritto oggi';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Non hai ancora nessun abbonamento attivo.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Puoi abbonarti ai tuoi autori preferiti per sostenerli.';

  @override
  String get toplamAbonelik => 'Abbonamenti totali';

  @override
  String get sizeOzelAvantajlar => 'I tuoi vantaggi esclusivi:';

  @override
  String get bolumOkundu => 'cap. letti';

  @override
  String get kararSorusu => 'Domanda decisionale';

  @override
  String get kararSorusuOrnek => 'es. Sarah dovrebbe aprire la porta?';

  @override
  String get henuzAbonenizBulunmuyor => 'Non hai ancora nessun abbonato.';

  @override
  String get satinAlAction => 'ACQUISTA';

  @override
  String get tumunuSatinAl => 'Acquista tutti i capitoli';

  @override
  String get tumBolumleriTekSeferdeAc =>
      'Sblocca tutti i capitoli in una volta';

  @override
  String get tumBolumlerAcildi => 'Tutti i capitoli sbloccati! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'Prezzi aggiornati con successo! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Imposta prezzi dei capitoli e sblocco cumulativo';

  @override
  String get yetersizBakiyeHata =>
      'Saldo insufficiente o si è verificato un errore.';

  @override
  String get readAction => 'Leggi';

  @override
  String get inceleAction => 'Visualizza';

  @override
  String get yeniListeOlustur => 'Crea nuova lista';

  @override
  String get koleksiyonOlusturuldu => 'Collezione creata!';

  @override
  String get listeyiSil => 'Elimina lista';

  @override
  String get listeSilindi => 'Lista eliminata.';

  @override
  String get inLibrary => 'In libreria';

  @override
  String get addToLibrary => 'Aggiungi alla libreria';

  @override
  String get harikaExclamation => 'Fantastico!';

  @override
  String get abonelereSunulanAvantajlar => 'Vantaggi per gli abbonati:';

  @override
  String get toplamAbone => 'Totale abbonati';

  @override
  String get communityNewsHeadline => 'Battito della community';

  @override
  String get communityLiveBadge => 'IN DIRETTA';

  @override
  String communityUserJoined(String name) {
    return '$name si è unito a Codex! Benvenuto! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name ha pubblicato il suo primo libro: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name ha condiviso una nuova storia: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» è tra le tendenze! 🔥';
  }

  @override
  String get communityJustNow => 'Proprio ora';

  @override
  String get communityViewAction => 'Vedi';

  @override
  String get differentExperiences => 'Esperienze Uniche';

  @override
  String get interactiveStoriesTitle => 'Storie Interattive';

  @override
  String get interactiveStoriesSubtitle =>
      'Determina il finale con le tue scelte';

  @override
  String get interactiveStoriesBadge => 'La Tua Scelta';

  @override
  String get duetStoriesTitle => 'Storie a Due';

  @override
  String get duetStoriesSubtitle => 'Due autori, una leggenda';

  @override
  String get duetStoriesBadge => 'Scritto a quattro mani';

  @override
  String dailyReadingStreak(int count) {
    return 'Serie di lettura di $count giorni';
  }

  @override
  String dailyGoalProgress(int current, int target) {
    return 'Letti $current/$target min oggi • Ottimo lavoro!';
  }

  @override
  String get dailyQuoteTitle => 'CITAZIONE DEL GIORNO';

  @override
  String get quoteSampleText =>
      '“Le parole sono come le stelle nel cielo; da sole brillano, ma insieme creano un universo.”';

  @override
  String get quoteAuthor => 'Club Letterario Codex';

  @override
  String get quoteStory => 'Il Sussurro delle Stelle';

  @override
  String shareProfileMessage(String name, String username, String url) {
    return 'Guarda il profilo di $name (@$username) su Codex:\n$url';
  }

  @override
  String get channelTitle => 'Canale';

  @override
  String monthlySupportCoins(int price) {
    return 'Supporto mensile: $price monete Codex';
  }

  @override
  String get confirmUpper => 'CONFERMA';

  @override
  String get newReadingListTitle => 'Nuova lista di lettura';

  @override
  String get enterListNameHint => 'Inserisci il nome della lista...';

  @override
  String get addFirstBoardPhoto => 'Aggiungi la prima foto alla bacheca';

  @override
  String get codysTeasersTitle => 'TEASER CODYS';

  @override
  String get followingStatus => 'Seguito';

  @override
  String get followAction => 'Segui';

  @override
  String get ratingUpper => 'VALUTAZIONE';

  @override
  String get savedUpper => 'SALVATO';

  @override
  String get authorsNoteUpper => 'NOTA DELL\'AUTORE';

  @override
  String get showLess => 'Mostra meno';

  @override
  String get readMore => 'Leggi di più';

  @override
  String charactersCountNoun(int count) {
    return '$count personaggi';
  }

  @override
  String get vibeDarkAtmosphere => 'Atmosfera Cupa';

  @override
  String get vibeTimeTravel => 'Viaggio nel Tempo';

  @override
  String get vibeEmotionalDepth => 'Profondità Emotiva';

  @override
  String get vibeMysteryIntrigue => 'Mistero & Intrigo';

  @override
  String get vibeFastPaced => 'Ritmo Serrato';

  @override
  String get vibeEpicMagic => 'Magia Epica';

  @override
  String get vibeImmersiveStory => 'Storia Coinvolgente';

  @override
  String get vibeUniqueWorld => 'Mondo Unico';

  @override
  String get storyVibesUpper => 'VIBES DELLA STORIA';

  @override
  String get characterThoughtsUpper => 'I PENSIERI DEL PERSONAGGIO';

  @override
  String get tableOfContentsUpper => 'INDICE';

  @override
  String get searchChaptersTooltip => 'Cerca capitoli';

  @override
  String get sortNewestFirst => 'Più recenti prima';

  @override
  String get sortOldestFirst => 'Meno recenti prima';

  @override
  String get searchChapterHint => 'Cerca nome o numero del capitolo...';

  @override
  String get noMatchingChapters => 'Nessun capitolo corrispondente trovato';

  @override
  String get audioUpper => 'AUDIO';

  @override
  String get nextUpper => 'PROSSIMO';

  @override
  String readingTimeRemaining(int minutes) {
    return 'Ancora $minutes min di lettura';
  }

  @override
  String get bookCompletedMessage => 'Libro completato! 🎉';

  @override
  String get readingProgressUpper => 'PROGRESSO DI LETTURA';

  @override
  String reviewsCount(int count) {
    return '$count recensioni';
  }

  @override
  String get rateAndReview => 'Valuta & Recensisci';

  @override
  String get rateAndReviewUpper => 'VALUTA';

  @override
  String get rateAndReviewDesc =>
      'Condividi i tuoi pensieri sulla storia con i lettori.';

  @override
  String get writeReviewHint => 'Scrivi la tua recensione qui...';

  @override
  String get reviewSharedSuccess => 'Recensione condivisa con successo!';

  @override
  String get submitReviewUpper => 'INVIA RECENSIONE';

  @override
  String get reReadUpper => 'RILEGGI';

  @override
  String continueFromChapter(int chapter, int pct) {
    return 'CONTINUA DAL CAP. $chapter ($pct%)';
  }

  @override
  String get readersAlsoRead => 'I lettori hanno letto anche';

  @override
  String angelInvestorSuccess(String title) {
    return 'Congratulazioni! Sei diventato il Business Angel ufficiale di $title!';
  }

  @override
  String get angelInvestorFailed =>
      'La sponsorizzazione non è andata a buon fine. Il saldo potrebbe essere insufficiente.';

  @override
  String get tierGold => 'Oro';

  @override
  String get perkPatronWall =>
      'Nome permanente sul \'Muro dei Patron\' della pagina della storia';

  @override
  String get perkSecretEpilogue =>
      'Accesso all\'esclusivo \'Epilogo Segreto / Dietro le Quinte\' dell\'autore';

  @override
  String get perkPatronBadge =>
      'Badge Patron esclusivo che brilla nei commenti e nel profilo';

  @override
  String becomePatronWithCoins(int coins) {
    return 'Diventa un Patron con $coins monete Codex';
  }

  @override
  String get exploreSubtitle => 'Scopri storie, universi e autori';

  @override
  String get popularGenres => 'Generi Popolari';

  @override
  String get genresCountSuffix => 'Generi';

  @override
  String get curatedBadge => 'Curata';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'TENDENZA';

  @override
  String get storyCountUnit => 'opere';

  @override
  String get codexOriginalBadge => 'CODEX ORIGINAL';

  @override
  String get newReleases => 'Nuove Uscite';

  @override
  String get popularAuthors => 'Autori Popolari';

  @override
  String get anonymousUser => 'Anonimo';

  @override
  String get newBadge => 'NUOVO';

  @override
  String get chapterDecisionPoll => 'SONDAGGIO DECISIONALE DI FINE CAPITOLO';

  @override
  String get pollClosed => 'Concluso';

  @override
  String pollSubtitleDesc(int count) {
    return 'L\'autore può plasmare il prossimo capitolo in base all\'opzione più votata • $count voti';
  }

  @override
  String pollVoteCount(int count) {
    return '$count voti';
  }

  @override
  String get endOfChapterPollTitle => 'Sondaggio decisionale di fine capitolo';

  @override
  String get addEndOfChapterPoll => 'Aggiungi sondaggio a fine capitolo';

  @override
  String get endOfChapterPollDesc =>
      'I lettori possono votare sulle scelte della storia alla fine del capitolo.';

  @override
  String get updateChapterAndPollDesc =>
      'Aggiorna modifiche e impostazioni del sondaggio.';

  @override
  String get pollBadge => 'Sondaggio';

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
