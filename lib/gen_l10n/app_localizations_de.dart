// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'Kodex';

  @override
  String get codyTitle => 'Codys';

  @override
  String get codySubtitle => 'Finden Sie neue Geschichten durch Wischen';

  @override
  String get publish => 'Veröffentlichen';

  @override
  String get selectStoryOptional => '1. Story auswählen (optional)';

  @override
  String get noStoryNeeded =>
      'Sie müssen Ihren Beitrag nicht mit einer Story verknüpfen.';

  @override
  String get independentPost => 'Unabhängiger Beitrag';

  @override
  String get selectColor => 'Wählen Sie Farbe';

  @override
  String get sendMessage => 'Als Nachricht senden';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nIch habe diesen tollen Cody in der Codex-App entdeckt! ✨\nJetzt herunterladen: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Erstelle Cody';

  @override
  String get livePreview => 'LIVE-VORSCHAU';

  @override
  String get quoteHint => 'Schreiben Sie hier ein markantes Zitat...';

  @override
  String get gradientPresets => 'Verlaufsvoreinstellungen';

  @override
  String get codySuccess => 'Cody erfolgreich hinzugefügt! 🎉';

  @override
  String get codyEmpty => 'Noch keine Codys.';

  @override
  String get saved => 'Gespeichert';

  @override
  String get savedTeasersSubtitle => 'Ihre gespeicherten Beiträge';

  @override
  String get noSavedTeasers => 'Sie haben noch keine Beiträge gespeichert.';

  @override
  String get readingList => 'MEINE LESELISTE';

  @override
  String get premiumMembership => 'Premium-Mitgliedschaft';

  @override
  String get premiumBenefit => 'Unbegrenztes Lesen und Schreiben';

  @override
  String get readingHistory => 'Geschichte lesen';

  @override
  String get coinStore => 'Münzladen';

  @override
  String get dayMode => 'Tagesmodus';

  @override
  String get nightMode => 'Nachtmodus';

  @override
  String get helpSupport => 'Hilfe und Support';

  @override
  String get shareApp => 'App teilen';

  @override
  String get viewProfile => 'Zum Profil';

  @override
  String get shareAppText =>
      'Codex – Plattform zum Lesen und Schreiben von Geschichten\n\nEntdecken Sie Tausende von Geschichten, schreiben Sie Ihre eigene!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Entdecken';

  @override
  String get noDiscoverContent => 'Es gibt noch keine Inhalte zu entdecken.';

  @override
  String sharedTeaser(String title) {
    return 'Habe einen Cody geteilt: $title';
  }

  @override
  String sentTo(String name) {
    return 'Gesendet an $name';
  }

  @override
  String get sendToFriend => 'An einen Freund senden';

  @override
  String get searchFriend => 'Suche nach Freunden...';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get delete => 'Löschen';

  @override
  String error(String errorMessage) {
    return 'Fehler: $errorMessage';
  }

  @override
  String get loading => 'Wird geladen...';

  @override
  String get trendingStories => 'Angesagte Geschichten 🔥';

  @override
  String get bestOfWeek => 'Besten der Woche';

  @override
  String get bestOfWeekDesc => 'Diese Woche am meisten gelesen';

  @override
  String get hiddenGems => 'Verborgene Schätze';

  @override
  String get hiddenGemsDesc =>
      'Meisterwerke, die darauf warten, entdeckt zu werden';

  @override
  String get shortAndSweet => 'Kurz & Knackig';

  @override
  String get shortAndSweetDesc =>
      'Geschichten, die man in einem Zug lesen kann';

  @override
  String get featuredCollections => 'Hervorgehobene Kollektionen';

  @override
  String get freshAuthors => 'NEUE AUTOREN 🌟';

  @override
  String get waitingToBeDiscovered => 'WARTEN DARAUF, ENTDECKT ZU WERDEN 💎';

  @override
  String get whatsYourMood => 'Wie ist deine Stimmung?';

  @override
  String get moodSad => 'Traurig';

  @override
  String get moodExciting => 'Aufregend';

  @override
  String get moodRomantic => 'Romantisch';

  @override
  String get moodScary => 'Gruselig';

  @override
  String get moodRelaxing => 'Entspannend';

  @override
  String get moodMysterious => 'Geheimnisvoll';

  @override
  String get moodFunny => 'Lustig';

  @override
  String get processing => 'Wird verarbeitet...';

  @override
  String get save => 'Speichern';

  @override
  String get update => 'Aktualisieren';

  @override
  String get add => 'Hinzufügen';

  @override
  String get close => 'Schließen';

  @override
  String get send => 'Senden';

  @override
  String get share => 'Teilen';

  @override
  String get message => 'Nachricht';

  @override
  String get linkCopied => 'Link in die Zwischenablage kopiert';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get remove => 'Entfernen';

  @override
  String get unknown => 'Unbekannt';

  @override
  String get status => 'Status';

  @override
  String get reject => 'Ablehnen';

  @override
  String get pay => 'Bezahlen';

  @override
  String get price => 'Preis';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nein';

  @override
  String get all => 'Alle';

  @override
  String loginFailed(String error) {
    return 'Anmeldung fehlgeschlagen: $error';
  }

  @override
  String generalError(String message) {
    return 'Allgemeiner Fehler: $message';
  }

  @override
  String get googleUser => 'Google-Nutzer';

  @override
  String get defaultBioReader => 'Hallo, ich bin ein neuer Leser!';

  @override
  String get defaultBioWriter => 'Hallo, ich bin ein neuer Autor!';

  @override
  String get fillAllFields => 'Bitte füllen Sie alle Felder aus.';

  @override
  String get ageRestrictionError =>
      'Sie müssen mindestens 13 Jahre alt sein, um die App zu nutzen.';

  @override
  String get unknownError =>
      'Ein Fehler ist aufgetreten, bitte versuchen Sie es erneut.';

  @override
  String get login => 'Anmelden';

  @override
  String get signup => 'Registrieren';

  @override
  String get email => 'E-Mail';

  @override
  String get invalidEmail => 'Ungültige E-Mail-Adresse eingegeben.';

  @override
  String get username => 'Benutzername';

  @override
  String get usernameHint => 'Z.B.: bücherwurm';

  @override
  String get usernameLengthError => 'Mindestens 4 Zeichen.';

  @override
  String get usernameSpaceError => 'Darf keine Leerzeichen enthalten.';

  @override
  String get password => 'Passwort';

  @override
  String get passwordLengthError => 'Mindestens 6 Zeichen.';

  @override
  String get gender => 'Geschlecht';

  @override
  String get female => 'Weiblich';

  @override
  String get male => 'Männlich';

  @override
  String get preferNotToSay => 'Keine Angabe';

  @override
  String get birthDate => 'Geburtsdatum';

  @override
  String get select => 'Wählen';

  @override
  String get or => 'oder';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Kein Konto? Registrieren';

  @override
  String get haveAccountLogin => 'Bereits ein Konto? Anmelden';

  @override
  String get oneLastStep => 'Nur noch ein letzter Schritt! 🎉';

  @override
  String get completeInfoToContinue =>
      'Vervollständige deine Informationen, um fortzufahren.';

  @override
  String get chooseUsername => 'Benutzernamen wählen';

  @override
  String get completeRegistration => 'Registrierung abschließen';

  @override
  String get loginNeededTitle => 'Anmeldung erforderlich';

  @override
  String get loginNeededSubtitle =>
      'Sie müssen sich anmelden, um diese Aktion auszuführen.';

  @override
  String get signInWithGoogle => 'Melden Sie sich mit Google an';

  @override
  String get signInWithApple => 'Melden Sie sich bei Apple an';

  @override
  String get otherLoginOptions => 'Andere Anmeldeoptionen';

  @override
  String get writerPortal => 'Autorenportal';

  @override
  String get continuingStories => 'LAUFENDE';

  @override
  String get completedStories => 'ABGESCHLOSSENE';

  @override
  String get saving => 'SPEICHERN...';

  @override
  String get storyPublished => 'GESCHICHTE VERÖFFENTLICHT!';

  @override
  String get draftCreated => 'ENTWURF ERSTELLT!';

  @override
  String get writeNewStory => 'NEUE GESCHICHTE SCHREIBEN';

  @override
  String get noCompletedStories =>
      'Keine abgeschlossenen Geschichten gefunden.';

  @override
  String get noStoriesYet => 'Noch keine Geschichten vorhanden.';

  @override
  String get untitled => 'Unbenannt';

  @override
  String get draft => 'Entwurf';

  @override
  String get createNewStory => 'Neue Geschichte erstellen';

  @override
  String get create => 'Erstellen';

  @override
  String get selectCover => 'COVER WÄHLEN';

  @override
  String get storyTitleLabel => 'TITEL DER GESCHICHTE (THEMA)';

  @override
  String get categoriesLabel => 'KATEGORIEN (NUR 1 WAHL)';

  @override
  String get selectCategory => 'BITTE KATEGORIE WÄHLEN';

  @override
  String get selectCategorySingle => 'KATEGORIE WÄHLEN (NUR 1)';

  @override
  String get heroes => 'HELDEN';

  @override
  String get addCharacterName => 'CHARAKTERNAMEN HINZUFÜGEN';

  @override
  String get targetAudience => 'ZIELGRUPPE';

  @override
  String get adultLabel => 'ERWACHSENE (+18)';

  @override
  String get descriptionIntro => 'BESCHREIBUNG / EINLEITUNG';

  @override
  String get writeIntroWithAI => 'Einleitung mit KI schreiben';

  @override
  String get summaryHint =>
      'Schreibe eine Einleitung oder Zusammenfassung, die Leser fesselt...';

  @override
  String get addTagHint => 'Tag hinzufügen (mit Enter)';

  @override
  String get copyrights => 'URHEBERRECHTE';

  @override
  String get copyrightType => 'LIZENZTYP';

  @override
  String get allRightsReserved => 'Alle Rechte vorbehalten';

  @override
  String get allRightsReservedDesc =>
      'Alle Rechte an diesem Werk liegen beim Autor. Kein Teil davon darf ohne Genehmigung reproduziert werden.';

  @override
  String get publicDomain => 'Public Domain';

  @override
  String get publicDomainDesc =>
      'Dieses Werk unterliegt keinen urheberrechtlichen Beschränkungen. Jeder kann es verwenden, ändern und verbreiten.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (Namensnennung)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Andere können dieses Werk teilen und anpassen, sofern sie den Autor angemessen würdigen.';

  @override
  String get creativeCommonsNonCommercial =>
      'Creative Commons (nicht kommerziell)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Andere dürfen dieses Werk nur für nichtkommerzielle Zwecke mit Quellenangabe teilen und bearbeiten.';

  @override
  String get copyrightAccept =>
      'Ich habe die Urheberrechtsregeln gelesen und akzeptiere, dass meine Geschichte ein Original ist.';

  @override
  String get aiRequirementWarning =>
      'Geben Sie für die KI Titel, Kategorie und mindestens einen Charakter ein.';

  @override
  String get aiGenerating => 'KI schreibt die Einleitung... 🤖';

  @override
  String get introCreated => 'Einleitung erstellt! ✨';

  @override
  String get aiNoResponse => 'KI konnte nicht antworten.';

  @override
  String get draftManagement => 'ENTWURFSVERWALTUNG';

  @override
  String get published => 'VERÖFFENTLICHT';

  @override
  String get completed => 'ABGESCHLOSSEN';

  @override
  String get storyCompletedMsg =>
      'Die Geschichte wird als ABGESCHLOSSEN markiert.\nDies zeigt an, dass die Geschichte zu Ende ist und keine neuen Kapitel mehr erscheinen.\n\nDie Geschichte wird in den Tab \'Abgeschlossen\' verschoben.';

  @override
  String get storyContinuingMsg =>
      'Die Geschichte wird wieder als LAUFEND markiert und in den Tab \'Laufend\' verschoben.';

  @override
  String get completeStoryQuestion => 'Geschichte abschließen?';

  @override
  String get continueStoryQuestion => 'Fortsetzen?';

  @override
  String get storyCompletedSuccess => 'Geschichte abgeschlossen! 🎉';

  @override
  String get storyReactivated => 'Geschichte wurde wieder aktiviert.';

  @override
  String get editStoryDetails => 'DETAILS DER GESCHICHTE BEARBEITEN';

  @override
  String get isStoryPaidQuestion =>
      'Wird diese Geschichte kostenpflichtig sein?';

  @override
  String get publishing => 'Wird veröffentlicht...';

  @override
  String get storyPublishedSuccess => 'Geschichte veröffentlicht!';

  @override
  String get chapterUpdated => 'Kapitel aktualisiert!';

  @override
  String get chapterAdded => 'Kapitel hinzugefügt';

  @override
  String get wordCountBonus => '🌟 1000+ Wörter! Punkte verdient.';

  @override
  String get chapterDeleted => 'Kapitel gelöscht.';

  @override
  String get deleteStoryQuestion => 'GESCHICHTE LÖSCHEN?';

  @override
  String get deleteStoryWarning =>
      'Dieser Vorgang kann nicht rückgängig gemacht werden.\n\n- Geschichte wird aus der Datenbank gelöscht.\n- Alle Kapitel werden gelöscht.\n- Wird aus den Bibliotheken der Leser entfernt.\n\nBist du sicher?';

  @override
  String get yesDelete => 'JA, LÖSCHEN';

  @override
  String get generalStats => 'ALLGEMEINE STATISTIKEN';

  @override
  String get totalWords => 'WÖRTER GESAMT';

  @override
  String get totalComments => 'KOMMENTARE GESAMT';

  @override
  String get totalLikes => 'LIKES GESAMT';

  @override
  String get readDuration => 'LESEZEIT';

  @override
  String get chapterInteractionAnalysis => 'KAPITEL-INTERAKTIONS-ANALYSE';

  @override
  String get mostRatedChapter => 'AM BESTEN BEWERTETES KAPITEL';

  @override
  String get mostCommentedChapter => 'AM MEISTEN KOMMENTIERTES KAPITEL';

  @override
  String get scopeAnalysis => 'UMFANG-ANALYSE';

  @override
  String get longestChapter => 'LÄNGSTES KAPITEL';

  @override
  String get shortestChapter => 'KÜRZESTES KAPITEL';

  @override
  String get noData => 'Keine Daten';

  @override
  String get noChaptersAdded => 'NOCH KEINE KAPITEL HINZUGEFÜGT.';

  @override
  String get scheduled => 'GEPLANT';

  @override
  String get publishToAddChapters =>
      'VERÖFFENTLICHE ZUERST DIE GESCHICHTE, UM KAPITEL HINZUZUFÜGEN.';

  @override
  String get writeNewChapter => 'NEUES KAPITEL SCHREIBEN';

  @override
  String get untitledChapter => 'Unbenanntes Kapitel';

  @override
  String get editorLoadError => 'Fehler beim Laden des Editors';

  @override
  String get chapterUpper => 'KAPITEL';

  @override
  String get aiWriterAssistant => '✨ KI-Schreibassistent';

  @override
  String get continueStory => 'Geschichte fortsetzen';

  @override
  String get aiContinueDesc =>
      'Schreibt unter Analyse der vorherigen Kapitel weiter.';

  @override
  String get createDraftScene => 'Entwurf / Szene erstellen';

  @override
  String get aiDraftDesc =>
      'Lasse eine Szene schreiben, indem du Thema und Charaktere angibst.';

  @override
  String get fixGrammar => 'Grammatik & Ausdruck korrigieren';

  @override
  String get aiFixDesc => 'Bearbeitet den vorhandenen Text.';

  @override
  String get sceneCreator => 'Szenen-Ersteller';

  @override
  String get sceneTopic => 'Szenen-Thema / Ereignis';

  @override
  String get sceneTopicHint => 'Z.B.: Ahmet findet eine alte Truhe...';

  @override
  String get sceneCharacters => 'Charaktere in der Szene';

  @override
  String get sceneCharactersHint => 'Z.B.: Ahmet, Ayşe...';

  @override
  String get aiReadingHistory =>
      'Vorherige Kapitel werden gelesen und fortgesetzt... 📖';

  @override
  String get storyContinued => 'Geschichte fortgesetzt! ✨';

  @override
  String get turkish => 'Türkisch';

  @override
  String get english => 'Englisch';

  @override
  String get russian => 'Russisch';

  @override
  String get german => 'Deutsch';

  @override
  String get french => 'Französisch';

  @override
  String get spanish => 'Spanisch';

  @override
  String get italian => 'Italienisch';

  @override
  String get aiThinking => 'KI denkt nach... 🤖';

  @override
  String get added => 'Hinzugefügt';

  @override
  String get aiResults => 'KI-Ergebnisse';

  @override
  String get publishingOptions => 'Veröffentlichungsoptionen';

  @override
  String get publishNow => 'Jetzt veröffentlichen';

  @override
  String get publishNowDesc => 'Kapitel ist sofort für Leser sichtbar.';

  @override
  String get schedulePublish => 'Später veröffentlichen';

  @override
  String get schedulePublishDesc => 'Wähle Datum und Uhrzeit durch Scrollen.';

  @override
  String get selectDate => 'Datum wählen';

  @override
  String get deleteChapter => 'Kapitel löschen';

  @override
  String get deleteChapterConfirm =>
      'Dieses Kapitel wird dauerhaft gelöscht. Bist du sicher?';

  @override
  String get draftSaved => 'Entwurf gespeichert.';

  @override
  String get editChapter => 'Kapitel bearbeiten';

  @override
  String get newChapter => 'Neues Kapitel';

  @override
  String get chapterTitleLabel => 'Kapiteltitel';

  @override
  String wordCount(int count) {
    return 'Wortanzahl: $count';
  }

  @override
  String get attention => 'ACHTUNG!';

  @override
  String get seederWarning =>
      'Dieser Vorgang wird 50 Benutzer und hunderte Geschichten zur Datenbank hinzufügen. Fortfahren?';

  @override
  String get seederSuccess => 'Testdaten erfolgreich erstellt!';

  @override
  String get fixingData => 'Daten werden repariert... Bitte warten.';

  @override
  String get dataFixed =>
      'Daten erfolgreich repariert! Sie können jetzt suchen.';

  @override
  String get logoUpdated => 'LOGO AKTUALISIERT!';

  @override
  String get logoReset => 'ZUM STANDARD-LOGO ZURÜCKGEKEHRT.';

  @override
  String get paymentSuccess => 'ZAHLUNG ERFOLGREICH DURCHGEFÜHRT.';

  @override
  String get requestRejected => 'ANFRAGE ABGELEHNT';

  @override
  String get userVerified => 'BENUTZER VERIFIZIERT! BLAUER HAKEN VERGEBEN.';

  @override
  String get featuredLimitError =>
      'DU KANNST MAXIMAL 5 BÜCHER INS SCHAUFENSTER STELLEN.';

  @override
  String get addedToFeatured => 'BUCH ZUM SCHAUFENSTER HINZUGEFÜGT!';

  @override
  String get removedFromFeatured => 'BUCH AUS DEM SCHAUFENSTER ENTFERNT!';

  @override
  String get addNewPackage => 'NEUES PAKET HINZUFÜGEN';

  @override
  String get editPackage => 'PAKET BEARBEITEN';

  @override
  String get coinAmountHint => 'COIN-MENGE (Z.B.: 100)';

  @override
  String get priceHint => 'PREIS (TL) (Z.B.: 39.99)';

  @override
  String get deleteConfirmation => 'Löschbestätigung';

  @override
  String get packageDeleteWarning => 'DIESES PAKET WIRD AUS DEM SHOP ENTFERNT.';

  @override
  String get adminPanel => 'ADMIN-PANEL';

  @override
  String get dashboard => 'ÜBERSICHT';

  @override
  String get sales => 'VERKÄUFE';

  @override
  String get payments => 'ZAHLUNGEN';

  @override
  String get approvals => 'GENEHMIGUNGEN';

  @override
  String get store => 'SHOP';

  @override
  String get showcase => 'SCHAUFENSTER';

  @override
  String get settings => 'EINSTELLUNGEN';

  @override
  String get generalStatus => 'ALLGEMEINER STATUS';

  @override
  String get totalRevenue => 'GESAMTUMSATZ';

  @override
  String get totalExpense => 'GESAMTAUSGABEN';

  @override
  String get netProfit => 'NETTOGEWINN (KASSE)';

  @override
  String get totalSales => 'GESAMTVERKÄUFE';

  @override
  String get paidRequests => 'BEZAHLTE ANFRAGE';

  @override
  String get databaseTools => 'DATENBANK-WERKZEUGE';

  @override
  String get createTestData => 'TESTDATEN ERSTELLEN (50 NUTZER)';

  @override
  String get fixData => 'AKTUELLE DATEN REPARIEREN (Keywords hinzufügen)';

  @override
  String get searchNameOrEmail => 'NAME ODER E-MAIL SUCHEN';

  @override
  String get noRecordFound => 'KEIN EINTRAG GEFUNDEN.';

  @override
  String get noRequests => 'KEINE ANFRAGEN.';

  @override
  String get noPendingRequests => 'KEINE AUSSTEHENDEN ANTRÄGE.';

  @override
  String get noEmail => 'KEINE E-MAIL';

  @override
  String get noPackagesAdd => 'KEINE PAKETE. HINZUFÜGEN (+)';

  @override
  String get codexCoin => 'CODEX-MÜNZE';

  @override
  String get searchBookTitle => 'BUCHTITEL SUCHEN...';

  @override
  String get bookNotFound => 'BUCH NICHT GEFUNDEN.';

  @override
  String showcaseNumber(int number) {
    return 'Schaufenster-Nummer: $number';
  }

  @override
  String get addToShowcase => 'INS SCHAUFENSTER STELLEN';

  @override
  String get full5of5 => 'VOLL (5/5)';

  @override
  String get appearanceLogo => 'OPTIK & LOGO';

  @override
  String get currentLogo => 'AKTUELLES LOGO';

  @override
  String get uploadLogo => 'LOGO HOCHLADEN';

  @override
  String get resetToDefault => 'AUF STANDARD ZURÜCKSETZEN';

  @override
  String logoSize(int size) {
    return 'LOGO-GRÖSSE: ${size}px';
  }

  @override
  String get themeColors => 'THEMEN-FARBEN';

  @override
  String get primaryColor => 'HAUPTFARBE';

  @override
  String get backgroundColor => 'HINTERGRUNDFARBE';

  @override
  String get pickColor => 'FARBE WÄHLEN';

  @override
  String get editorsChoice => 'EMPFEHLUNG DER REDAKTION';

  @override
  String get readNow => 'JETZT LESEN';

  @override
  String get storiesOfTheDay => 'GESCHICHTEN DES TAGES 📅';

  @override
  String get completedStoriesSection => 'ABGESCHLOSSENE GESCHICHTEN ✅';

  @override
  String get codexPicks => 'VON CODEX FÜR DICH GEWÄHLT ✨';

  @override
  String get immersiveStories => 'DU WIRST NICHT AUFHÖREN KÖNNEN ZU LESEN 😲';

  @override
  String get codexOriginals => 'CODEX-ORIGINALE';

  @override
  String get popularTrend => 'BELIEBT & TRENDING';

  @override
  String get browseCategories => 'KATEGORIEN DURCHSUCHEN';

  @override
  String get homeTab => 'START';

  @override
  String get exploreTab => 'ENTDECKEN';

  @override
  String get writeTab => 'SCHREIBEN';

  @override
  String get libraryTab => 'BIBLIOTHEK';

  @override
  String get profileTab => 'PROFIL';

  @override
  String get codexAiEnabled => 'CODEX AI AKTIVİERT';

  @override
  String get aiRequirementTitle => '💡 Systemvoraussetzungen';

  @override
  String get aiRequirementBody =>
      'Codex AI ist eine Hochleistungs-KI, die eine Interaktion mit Story-Charakteren in Echtzeit ermöglicht. Für das beste Erlebnis empfehlen wir folgende Spezifikationen:';

  @override
  String get aiWarningRisk =>
      '⚠️ Warnung: Bei Geräten, die die Anforderungen nicht erfüllen, kann es zu Verzögerungen oder unerwarteten Abstürzen kommen.';

  @override
  String get aiMinRam => '• Minimum 4GB RAM (6GB+ empfohlen)';

  @override
  String get aiGpuRequired =>
      '• Grafikprozessor (GPU) mit OpenCL-Unterstützung';

  @override
  String get startAiChat => 'KI-Chat starten';

  @override
  String get writersOfWeek => 'AUTOREN DER WOCHE';

  @override
  String get mostActive => 'AM AKTIVSTEN';

  @override
  String get continueReading => 'WEITERLESEN';

  @override
  String get whereYouLeftOff => 'Wo du aufgehört hast';

  @override
  String get noStories => 'Noch keine Geschichten.';

  @override
  String get writersFlow => 'Autoren-der-Woche-Feed';

  @override
  String get storyDownloading => 'Geschichte wird heruntergeladen...';

  @override
  String get downloadComplete => 'Download abgeschlossen!';

  @override
  String get deleteConfirmationTitle => 'Löschen?';

  @override
  String get deleteConfirmationBody =>
      'Diese Geschichte wird von deinem Gerät gelöscht und kann nicht mehr offline gelesen werden.';

  @override
  String get downloadsDeleted => 'Downloads gelöscht.';

  @override
  String get addedToLibrary => 'Zur Bibliothek hinzugefügt!';

  @override
  String get removedFromLibrary => 'Aus der Bibliothek entfernt.';

  @override
  String get offlineWarning =>
      'Kein Internet und Geschichte nicht heruntergeladen.';

  @override
  String get offlineSelectChapter =>
      'Offline-Modus: Bitte wählen Sie ein Kapitel aus der Liste.';

  @override
  String get noChapters => 'Noch keine Kapitel.';

  @override
  String get chapter => 'Kapitel';

  @override
  String get chapters => 'Kapitel';

  @override
  String get chapterNotDownloaded =>
      'Dieses Kapitel ist nicht heruntergeladen!';

  @override
  String get lockedChapter => 'Gesperrtes Kapitel';

  @override
  String get lockedContentWarning =>
      'Dieses Kapitel ist ein Codex Original Inhalt. Zum Lesen freischalten.';

  @override
  String get unlock => 'Freischalten';

  @override
  String get unlockCost => 'Kosten: 5 Coins';

  @override
  String get chapterUnlockedEnjoy => 'Freigeschaltet! Viel Spaß beim Lesen.';

  @override
  String get insufficientCoins => 'Nicht genügend Coins';

  @override
  String get insufficientCoinsBody =>
      'Nicht genügend Guthaben in deiner Brieftasche. Zum Shop gehen?';

  @override
  String get goToStore => 'Zum Shop';

  @override
  String get tipSent => 'Trinkgeld gesendet!';

  @override
  String get supportAuthor => 'Autor unterstützen';

  @override
  String get supportAuthorBody =>
      'Wenn dir diese Geschichte gefällt, kannst du dem Autor mit Coins danken.';

  @override
  String get likes => 'Gefällt mir';

  @override
  String get comments => 'Kommentare';

  @override
  String get views => 'Aufrufe';

  @override
  String get readingTime => 'Lesezeit';

  @override
  String get offlineMode => 'Offline-Modus';

  @override
  String get storyDownloadedOfflineMsg =>
      'Diese Geschichte wurde heruntergeladen. Du kannst mit dem Lesen beginnen.';

  @override
  String get deleteOfflineData => 'Geschichte löschen (Offline-Daten)';

  @override
  String get noInternetOrStoryNotFound =>
      'Kein Internet oder Geschichte nicht gefunden.';

  @override
  String get author => 'Autor';

  @override
  String get noSummary => 'Keine Zusammenfassung.';

  @override
  String get summary => 'Beschreibung';

  @override
  String get characters => 'Helden';

  @override
  String get adultWarning => 'ERWACHSENE (+18)';

  @override
  String get general => 'Allgemein';

  @override
  String get copyrightUnknown => 'Urheberrecht nicht angegeben';

  @override
  String get startReading => 'Lesen beginnen';

  @override
  String get youMayAlsoLike => 'Das könnte dir auch gefallen';

  @override
  String get cost5Coins => 'Kosten: 5 Coins';

  @override
  String get chapterUnlockedMsg => 'Freigeschaltet! Viel Spaß beim Lesen.';

  @override
  String get tipSentMsg => 'Trinkgeld gesendet!';

  @override
  String get downloadCompleteMsg => 'Download abgeschlossen!';

  @override
  String get insufficientBalance => 'UNZUREICHENDES GUTHABEN';

  @override
  String get tipSentSuccess => 'TRINKGELD GESENDET! 🎉';

  @override
  String get chapterLockedTitle => 'Dieses Kapitel ist gesperrt';

  @override
  String get chapterLockedDesc =>
      'Du musst dieses Kapitel der Codex Original Serie freischalten, um es zu lesen.';

  @override
  String get unlockWith5Coins => 'Mit 5 Coins freischalten';

  @override
  String get addInlineComment => 'Inline-Kommentar hinzufügen';

  @override
  String get commentedText => 'Kommentierter Text:';

  @override
  String get yourComment => 'Dein Kommentar:';

  @override
  String get writeYourOpinion => 'Schreibe deine Meinung...';

  @override
  String get saveComment => 'Kommentar speichern';

  @override
  String get inlineCommentSaved => 'Dein Inline-Kommentar wurde gespeichert!';

  @override
  String get chapterComments => 'Kapitel-Kommentare';

  @override
  String get inlineComments => 'Inline-Kommentare';

  @override
  String get beFirstToComment => 'Sei der Erste, der kommentiert!';

  @override
  String get noInlineComments =>
      'Noch keine Inline-Kommentare. Markiere Text und drücke den Kommentar-Button!';

  @override
  String get writeChapterComment => 'Schreibe deinen Kapitel-Kommentar...';

  @override
  String get commentSent => 'Kommentar gesendet!';

  @override
  String get appearanceSettings => 'Darstellungseinstellungen';

  @override
  String get theme => 'Design';

  @override
  String get dayTheme => 'Tag';

  @override
  String get sepiaTheme => 'Sepia';

  @override
  String get nightTheme => 'Nacht';

  @override
  String get fontSize => 'Schriftgröße';

  @override
  String get fontType => 'Schriftart';

  @override
  String get defaultFont => 'Standard';

  @override
  String get serifFont => 'Serifen';

  @override
  String get monospaceFont => 'Schreibmaschine';

  @override
  String get supportWriterTitle => 'AUTOR UNTERSTÜTZEN 🎁';

  @override
  String get supportWriterDesc => 'Du kannst dem Autor mit Coins danken.';

  @override
  String get editProfile => 'PROFIL BEARBEITEN';

  @override
  String get setProfilePic => 'Profilbild festlegen';

  @override
  String get setCoverPic => 'Titelbild festlegen';

  @override
  String get usernameError =>
      'Benutzername muss mindestens 4 Zeichen lang sein und darf keine Leerzeichen enthalten.';

  @override
  String get basicInfo => 'Basis-Infos';

  @override
  String get displayName => 'Anzeigename';

  @override
  String get usernameLabel => 'Benutzername';

  @override
  String get bioLabel => 'Biografie';

  @override
  String get details => 'Details';

  @override
  String get location => 'Standort';

  @override
  String get birthDateLabel => 'Geburtsdatum';

  @override
  String get writingStyle => 'Schreibstil';

  @override
  String get website => 'Webseite';

  @override
  String get favGenre => 'Lieblingsgenres';

  @override
  String get updateFullStory => 'GESAMTE GESCHICHTE AKTUALISIEREN';

  @override
  String get updated => 'Aktualisiert!';

  @override
  String get writerWallet => 'Autoren-Brieftasche 💰';

  @override
  String get pleaseLogin => 'Bitte loggen Sie sich ein.';

  @override
  String get walletNotFound => 'Brieftaschendaten nicht gefunden.';

  @override
  String get activateWallet => 'Brieftasche aktivieren';

  @override
  String get totalEarnings => 'Gesamtverdienst';

  @override
  String get earned => 'Verdient';

  @override
  String get commission => 'Abzug';

  @override
  String get net => 'Netto';

  @override
  String get withdrawMoney => 'Geld abheben';

  @override
  String get lastTransactions => 'Letzte Transaktionen';

  @override
  String get noTransactions => 'Noch keine Transaktionen.';

  @override
  String get boughtChapter => 'hat ein Kapitel gekauft';

  @override
  String get withdrawalRequest => 'Auszahlungsantrag';

  @override
  String withdrawableAmount(double amount) {
    return 'Auszahlbarer Betrag: $amount ₺';
  }

  @override
  String get fullName => 'Vor- und Nachname';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Betrag (TL)';

  @override
  String get submitRequest => 'Antrag senden';

  @override
  String get requestReceived => 'Ihr Auszahlungsantrag ist eingegangen!';

  @override
  String get newFollower => 'Neuer Follower 🎉';

  @override
  String get startedFollowingYou => 'folgt dir jetzt!';

  @override
  String get unfollow => 'ENTFOLGEN';

  @override
  String get follow => 'FOLGEN';

  @override
  String get weeklyRank => 'WÖCHENTLICHE RANGLISTE';

  @override
  String youAreRanked(int rank) {
    return 'DU BIST AUF PLATZ #$rank';
  }

  @override
  String get readingStats => 'LESESTATISTIKEN';

  @override
  String get words => 'WÖRTER';

  @override
  String get books => 'BÜCHER';

  @override
  String get points => 'PUNKTE';

  @override
  String get streak => 'SERIE';

  @override
  String get badgeCollection => 'ABZEICHEN-KOLLEKTION';

  @override
  String get favGenres => 'MAG DIESE GENRES';

  @override
  String get viewTable => 'TABELLE ANSEHEN';

  @override
  String get stories => 'GESCHICHTEN';

  @override
  String get boards => 'PINNWÄNDE';

  @override
  String get achievements => 'ERFOLGE';

  @override
  String get about => 'ÜBER';

  @override
  String get addNewPhoto => 'NEUES FOTO HINZUFÜGEN';

  @override
  String get uploading => 'Wird hochgeladen...';

  @override
  String get boardEmpty => 'PINNWAND LEER';

  @override
  String get sharePhoto => 'FOTO TEILEN';

  @override
  String get writeDescription => 'Beschreibung schreiben...';

  @override
  String get fastUploadStarted => 'Schnell-Upload gestartet...';

  @override
  String get success => 'ERFOLGREICH!';

  @override
  String get deletePhotoWarning =>
      'Dieses Foto wird dauerhaft von deiner Pinnwand gelöscht.';

  @override
  String get photoDeleted => 'Foto gelöscht.';

  @override
  String get wordHunter => 'WORTSUCHER';

  @override
  String get chapterBeast => 'KAPITEL-BIEST';

  @override
  String get masterWriter => 'MEISTER-AUTOR';

  @override
  String get wordWizard => 'WORTZAUBERER';

  @override
  String get commentator => 'KOMMENTATOR';

  @override
  String get critic => 'KRITIKER';

  @override
  String get phenomenon => 'PHÄNOMEN';

  @override
  String get explorer => 'ENTDECKER';

  @override
  String get streakCatcher => 'SERIENJÄGER';

  @override
  String get librarian => 'BIBLIOTHEKAR';

  @override
  String noStoriesInCat(String category) {
    return 'Keine Geschichten in der Kategorie \'$category\'.';
  }

  @override
  String get messages => 'Nachrichten';

  @override
  String get noMessagesYet => 'Du hast noch keine Nachrichten.';

  @override
  String get searchUser => 'Nutzer suchen...';

  @override
  String get userNotFound => 'Nutzer nicht gefunden';

  @override
  String get noChatHistory => 'Noch keine Nachrichten. Sag Hallo! 👋';

  @override
  String get photoMessage => '📷 Foto';

  @override
  String get writeMessage => 'Nachricht schreiben...';

  @override
  String get rooms => 'Räume';

  @override
  String get pinnedMessages => 'Angepinnte Nachrichten';

  @override
  String slowModeHint(int count) {
    return 'Slow-Modus (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Nachricht an Raum # $roomName senden';
  }

  @override
  String get searchMessagesHint => 'In Nachrichten suchen...';

  @override
  String get channelType => 'Kanaltyp';

  @override
  String get generalChannel => 'allgemein';

  @override
  String get announcementChannel => 'Ankündigung (Nur Admins können posten)';

  @override
  String get onlyAdminsCanPost =>
      'In diesem Kanal können nur Administratoren posten.';

  @override
  String get channelName => 'Kanalname';

  @override
  String get readingBuddy => 'Lesepartner';

  @override
  String get matchModeClosed => 'Match-Modus Aus';

  @override
  String get matchModeDesc =>
      'Aktiviere das Match-System, um Leute kennenzulernen, die dieselben Bücher lesen wie du.\n\nDeine Fotos und interessanten Inhalte werden auf deiner Karte angezeigt.';

  @override
  String get startMatching => 'Matching starten';

  @override
  String get whoAreYouLookingFor => 'Wen suchst du?';

  @override
  String get everyone => 'Alle';

  @override
  String get matchFound => '🔥 MATCH!';

  @override
  String matchedWith(String name) {
    return 'Du hast ein Match mit $name!';
  }

  @override
  String get startChattingDesc =>
      'Du kannst jetzt im Chat-Bildschirm mit dem Gespräch beginnen.';

  @override
  String get keepSwiping => 'Weiter swipen';

  @override
  String get writeMessageBtn => 'Nachricht schreiben';

  @override
  String get noOneLeft => 'Aktuell niemand mehr zum Matchen übrig.';

  @override
  String noOneInCat(String category) {
    return 'Niemand in der Kategorie $category gefunden.';
  }

  @override
  String get resetHistoryRetry => 'Verlauf zurücksetzen und erneut versuchen';

  @override
  String get sameBookReason => 'Liest dasselbe Buch 📖';

  @override
  String get commonInterestsReason => 'Gemeinsame Interessen 🎭';

  @override
  String get discoverNewReason => 'Jemand Neuen entdecken 👋';

  @override
  String get myLibrary => 'MEINE BIBLIOTHEK';

  @override
  String get downloads => 'DOWNLOADS';

  @override
  String get libraryEmpty =>
      'Deine Bibliothek ist leer.\nFüge neue Geschichten unter \'Entdecken\' hinzu!';

  @override
  String get downloadsEmpty =>
      'Keine heruntergeladenen Geschichten.\nDu kannst sie in den Story-Details herunterladen.';

  @override
  String get deletingAllNotifications =>
      'Alle deine Benachrichtigungen werden gelöscht...';

  @override
  String get noNotificationsToDelete =>
      'Es gibt keine Benachrichtigungen zum Löschen.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count Benachrichtigungen erfolgreich gelöscht.';
  }

  @override
  String deleteError(String error) {
    return 'Fehler beim Löschen: $error';
  }

  @override
  String get notifications => 'Benachrichtigungen';

  @override
  String get deleteAllConfirm => 'Alle löschen';

  @override
  String get deleteAllWarning =>
      'Sind Sie sicher, dass Sie alle Benachrichtigungen löschen möchten?';

  @override
  String get profileInfoMissing => 'Profilinfo fehlt. Benachrichtigungsfehler.';

  @override
  String get noNotifications => 'Noch keine Benachrichtigungen.';

  @override
  String get newChapterPrefix => 'Neues Kapitel: ';

  @override
  String get newInlineCommentTitle => 'Neuer Inline-Kommentar 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name hat deine Auswahl kommentiert.';
  }

  @override
  String get deleteAccountWarning =>
      'Wenn du dich innerhalb von 30 Tagen erneut anmeldest, kannst du dein Konto wiederherstellen.\nNach 30 Tagen werden alle deine Daten DAUERHAFT GELÖSCHT.';

  @override
  String get continueBtn => 'WEITER';

  @override
  String get securityCheck => 'SICHERHEITSCHECK';

  @override
  String get enterPasswordConfirm =>
      'Bitte gib dein Passwort ein, um den Vorgang zu bestätigen.';

  @override
  String get verificationRequest => 'VERIFIZIERUNGSANTRAG';

  @override
  String get verificationRequestDesc =>
      'Bestätigst du, dass dein Konto original und bedeutsam ist?\n\nWenn du den Antrag sendest, wird eine Anfrage im Admin-Panel erstellt.';

  @override
  String get submitApplication => 'ANTRAG SENDEN';

  @override
  String get applicationSent => 'Dein Antrag wurde erfolgreich gesendet!';

  @override
  String get verifiedAccount => 'VERIFIZIERTES KONTO';

  @override
  String get applicationUnderReview => 'ANTRAG WIRD GEPRÜFT';

  @override
  String get requestVerification => 'VERIFIZIERUNG ANFORDERN';

  @override
  String get account => 'KONTO';

  @override
  String get logout => 'ABMELDEN';

  @override
  String get codexStore => 'Codex Shop 💎';

  @override
  String get webPaymentNotSupported =>
      'Zahlung in der Web-Version nicht unterstützt';

  @override
  String get useMobileForCoins =>
      'Um Coins zu kaufen oder Werbung zu sehen, nutze bitte\nunsere mobile App.';

  @override
  String get paymentFailed => 'Zahlung fehlgeschlagen.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Erfolgreich! $amount Coins aufgeladen.';
  }

  @override
  String get freeCoin => 'Gratis Coin';

  @override
  String get watchAdEarnCoin => 'Werbung ansehen, 1 Coin verdienen!';

  @override
  String get watch => 'ANSEHEN';

  @override
  String get googlePlayPackages => 'Google Play Pakete';

  @override
  String get appStorePackages => 'App Store Pakete';

  @override
  String get productNotFound => 'Produkt nicht gefunden.';

  @override
  String get storeConnectionFailed => 'Shop-Verbindung fehlgeschlagen.';

  @override
  String get leaderboard => 'Bestenliste 🏆';

  @override
  String get metricWord => 'Wörter';

  @override
  String get metricRating => 'Bewertung';

  @override
  String get metricFollower => 'Anhänger';

  @override
  String shareImageText(String url) {
    return 'Sieh dir dieses Bild in der Codex-App an: $url';
  }

  @override
  String get ended => 'BEENDET';

  @override
  String get continueReadingBtn => 'Weiterlesen';

  @override
  String get newMatchGreeting => 'Ein neues Match! Sag Hallo 👋';

  @override
  String get ongoing => 'Laufend';

  @override
  String get newStory => 'Neue Geschichte';

  @override
  String get categorySelectLabel => 'Kategorie-Wahl';

  @override
  String get youngAdult => 'Junger Erwachsener';

  @override
  String get newAdult => 'Neuer Erwachsener';

  @override
  String get adult => 'Erwachsene';

  @override
  String get createStoryTitle => 'Geschichte erstellen';

  @override
  String get createButton => 'Erstellen';

  @override
  String get coverSelect => 'Cover wählen';

  @override
  String get pickCategory => 'Kategorie wählen';

  @override
  String get addCharacterLabel => 'Charakter hinzufügen';

  @override
  String get targetAudienceLabel => 'Zielgruppe';

  @override
  String get descriptionIntroLabel => 'Vorstellungstext';

  @override
  String get aiIntroButton => 'Vorstellung mit KI schreiben';

  @override
  String get introHint => 'Stelle deine Geschichte den Lesern kurz vor...';

  @override
  String get addTagLabel => 'Tag hinzufügen';

  @override
  String get copyrightsLabel => 'Urheberrechte';

  @override
  String get copyrightTypeLabel => 'Urheberrechtstyp';

  @override
  String get copyrightAcceptLabel => 'Ich akzeptiere Urheberrechte und Regeln.';

  @override
  String get searchHint => 'Buch, Thema oder Tag suchen...';

  @override
  String categorySearchHint(String categoryName) {
    return 'In Kategorie $categoryName suchen...';
  }

  @override
  String get works => 'Werke';

  @override
  String get woman => 'Frau';

  @override
  String get man => 'Mann';

  @override
  String get startChatting => 'Chat starten';

  @override
  String get matchScreenTitle => 'Match-Bildschirm';

  @override
  String get filter => 'Filter';

  @override
  String get noMatchesLeft => 'Keine Matches mehr';

  @override
  String noMatchesFilter(String gender) {
    return 'Keine Matches in Kategorie $gender';
  }

  @override
  String get resetHistory => 'Verlauf zurücksetzen';

  @override
  String get notSpecified => 'Nicht angegeben';

  @override
  String get catAction => 'Aktion';

  @override
  String get catSciFi => 'Science-Fiction';

  @override
  String get catDystopia => 'Dystopie';

  @override
  String get catFantasy => 'Fantasie';

  @override
  String get catTeen => 'Jugendliteratur';

  @override
  String get catChickLit => 'Frauenliteratur';

  @override
  String get catThriller => 'Thriller';

  @override
  String get catMystery => 'Geheimnis';

  @override
  String get catHorror => 'Horror';

  @override
  String get catWerewolf => 'Werwolf';

  @override
  String get catNonFiction => 'Sachbuch';

  @override
  String get catHumor => 'Humor';

  @override
  String get catParanormal => 'paranormal';

  @override
  String get catRomance => 'Romanze';

  @override
  String get catSpiritual => 'Spirituell';

  @override
  String get catPoetry => 'Poesie';

  @override
  String get catHistorical => 'Historisch';

  @override
  String get catVampire => 'Vampir';

  @override
  String get catLiterary => 'Literarisch';

  @override
  String get catFanfic => 'Fanfiction';

  @override
  String get catDrama => 'Drama';

  @override
  String get catFuturistic => 'Futuristisch';

  @override
  String get catClassics => 'Weltklassiker';

  @override
  String get catBiography => 'Biografie / Autobiografie';

  @override
  String get catPhilosophy => 'Philosophie';

  @override
  String get catNovella => 'Novelle';

  @override
  String get cantStopReading => 'Du wirst nicht aufhören können';

  @override
  String get home => 'Start';

  @override
  String get explore => 'Entdecken';

  @override
  String get write => 'Schreiben';

  @override
  String get library => 'Bibliothek';

  @override
  String get profile => 'Profil';

  @override
  String get writersOfTheWeek => 'Autoren der Woche';

  @override
  String get downloaded => 'Heruntergeladen';

  @override
  String get emptyLibrary =>
      'Deine Bibliothek ist momentan leer. Du kannst neue Geschichten unter Entdecken hinzufügen.';

  @override
  String get emptyDownloads =>
      'Noch keine heruntergeladene Geschichte vorhanden.';

  @override
  String get sendTip => 'Trinkgeld senden';

  @override
  String get profileTitle => 'Profil';

  @override
  String get followers => 'Follower';

  @override
  String get following => 'Gefolgt';

  @override
  String get readingLists => 'KOLLEKTIONEN';

  @override
  String get aboutMe => 'Über mich';

  @override
  String get joined => 'Mitglied seit';

  @override
  String get logOut => 'ABMELDEN';

  @override
  String get deleteAccount => 'Konto löschen';

  @override
  String get noWorksYet => 'Noch kein Werk geteilt.';

  @override
  String get noReadingLists => 'Noch keine Leseliste erstellt.';

  @override
  String get editProfileTitle => 'Profil bearbeiten';

  @override
  String get changeProfilePhoto => 'Profilfoto ändern';

  @override
  String get changeCoverPhoto => 'Titelbild ändern';

  @override
  String get enterUsername => 'Benutzernamen eingeben';

  @override
  String get bioHint => 'Erzähle kurz etwas über dich...';

  @override
  String get websiteHint => 'Webseite oder Social-Media-Link';

  @override
  String get locationHint => 'Stadt, Land';

  @override
  String get saveChanges => 'Änderungen speichern';

  @override
  String get profileUpdated => 'Profil erfolgreich aktualisiert!';

  @override
  String get uploadingImage => 'Foto wird hochgeladen...';

  @override
  String get imageUploadError => 'Fehler beim Hochladen des Fotos.';

  @override
  String get enterValidUrl =>
      'Bitte geben Sie eine gültige Internetadresse ein.';

  @override
  String get createdBoards => 'Erstellte Pinnwände';

  @override
  String get earnedBadges => 'Verdiente Abzeichen';

  @override
  String get totalPoints => 'Gesamtpunkte';

  @override
  String get userBio => 'Nutzer-Biografie';

  @override
  String get noBadgesYet => 'Noch keine Abzeichen verdient.';

  @override
  String get supportButton => 'Unterstützen';

  @override
  String get sendGift => 'Geschenk senden';

  @override
  String get gift => 'Geschenk';

  @override
  String get supportConfirmTitle => 'Autor unterstützen';

  @override
  String get supportConfirmMsg =>
      'Möchtest du Coins senden, um diese Geschichte zu unterstützen?';

  @override
  String get giftSentThanks => 'Danke für deine Unterstützung! 🎁';

  @override
  String get onlineStatus => 'Online';

  @override
  String get offlineStatus => 'Offline';

  @override
  String get typingStatus => 'Schreibt...';

  @override
  String lastSeen(String time) {
    return 'Zuletzt gesehen: $time';
  }

  @override
  String get typeSomething => 'Schreibe etwas...';

  @override
  String get deleteChatTitle => 'Chat löschen';

  @override
  String get deleteChatConfirm =>
      'Dieser Chat wird dauerhaft gelöscht. Bist du sicher?';

  @override
  String get blockUserTitle => 'Nutzer blockieren';

  @override
  String get blockUserConfirm =>
      'Bist du sicher, dass du diesen Nutzer blockieren möchtest?';

  @override
  String get muteNotifications => 'Benachrichtigungen stummstellen';

  @override
  String get unmuteNotifications => 'Benachrichtigungen einschalten';

  @override
  String get yesterday => 'Gestern';

  @override
  String get audioMessage => 'Sprachnachricht';

  @override
  String get videoMessage => 'Video';

  @override
  String get fileMessage => 'Datei';

  @override
  String get markAllRead => 'Alle als gelesen markieren';

  @override
  String get clearAll => 'Alle löschen';

  @override
  String get notificationSettings => 'Benachrichtigungseinstellungen';

  @override
  String newFollowerNotif(String name) {
    return '$name folgt dir jetzt.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name gefällt deine Geschichte: $storyTitle';
  }

  @override
  String commentedNotif(String name) {
    return '$name hat deine Geschichte kommentiert.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Ein neues Kapitel in \"$storyTitle\" wurde veröffentlicht!';
  }

  @override
  String get systemMessage => 'Systemnachricht';

  @override
  String get earlier => 'Früher';

  @override
  String get newNotif => 'Neu';

  @override
  String get monthlyRank => 'Monatsranking';

  @override
  String get allTimeRank => 'Gesamtranking';

  @override
  String get topWriters => 'Beste Autoren';

  @override
  String get topReaders => 'Fleißigste Leser';

  @override
  String get rankColumn => 'Platz';

  @override
  String get scoreColumn => 'Punkte';

  @override
  String get userColumn => 'Nutzer';

  @override
  String get retention => 'Bindung';

  @override
  String get audience => 'Zielgruppe';

  @override
  String get avgReadingTime => 'Durchschn. Lesezeit';

  @override
  String get readerRetention => 'Leser-Bindung';

  @override
  String get ageGroups => 'Altersgruppen';

  @override
  String get dailyReadsTitle => 'Tägliche Lesungen (Letzte 14 Tage)';

  @override
  String get noDailyData => 'Noch keine täglichen Daten vorhanden.';

  @override
  String get dailyDataDesc =>
      'Hier wird eine datumsbasierte Grafik angezeigt, sobald die Lesungen beginnen.';

  @override
  String get noReadingData => 'Noch keine Lesedaten vorhanden.';

  @override
  String get readingDataDesc =>
      'Die Grafik wird erstellt, wenn Leser die Kapitel lesen.';

  @override
  String get realReadingStats => 'Echte Lesezahlen pro Kapitel';

  @override
  String get noAudienceData => 'Nicht genügend Zielgruppendaten.';

  @override
  String get audienceDataDesc =>
      'Diese Daten werden erstellt, wenn deine Leserschaft wächst.';

  @override
  String get writerSubscription => 'Autoren-Abo';

  @override
  String get subscribe => 'ABONNIEREN';

  @override
  String get subscribed => 'Abonniert';

  @override
  String subscriptionInfo(int amount) {
    return 'Abo: $amount Coins / Monat';
  }

  @override
  String get subscribeConfirm => 'Möchtest du abonnieren?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Du kannst den Autor $name mit einem monatlichen Abo unterstützen.\n\nKosten: $amount Coins';
  }

  @override
  String get insufficientCoinsSub => 'Zu wenig Guthaben. Möchtest du zum Shop?';

  @override
  String get subscriptionSuccess => 'Erfolgreich abonniert!';

  @override
  String get subscriptionRevenue => 'Profitiert von Umsatzvorteil';

  @override
  String get shareQuote => 'Zitat teilen';

  @override
  String get shareAsImage => 'Als Bild teilen';

  @override
  String get shareOnInstagram => 'Teilen';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Ein Zitat aus der Geschichte $storyTitle...';
  }

  @override
  String get codexOriginal => 'CODEX ORIGINAL';

  @override
  String get subscriptionApply => 'Abonnenten-Autoren-Antrag';

  @override
  String get subscriptionActive => 'Abonnement aktiv';

  @override
  String get subscriptionPending => 'Abonnementantrag ausstehend';

  @override
  String get subscriptionDialogTitle => 'ABO-ANTRAG';

  @override
  String get subscriptionRequirementMsg =>
      'Um Einnahmen zu erzielen und Abos zu eröffnen, müssen folgende Bedingungen erfüllt sein:';

  @override
  String get subscriptionRequirement1 => 'Mindestens 1 Buch veröffentlicht';

  @override
  String get subscriptionRequirement2 => '10.000 Lesungen insgesamt';

  @override
  String get verificationRequirement3 => '1.000 Follower';

  @override
  String get verificationRequirementMsg =>
      'Für das Verifizierungs-Badge (Blauer Haken) gelten folgende Bedingungen:';

  @override
  String get verificationApply => 'Kontoverifizierungsantrag';

  @override
  String get verificationPending => 'Verifizierungsantrag ausstehend';

  @override
  String get verificationActive => 'Verifiziertes Konto';

  @override
  String get sendApplication => 'ANTRAG SENDEN';

  @override
  String get cleanupFeatured => 'UNGÜLTIGE EINTRÄGE BEREINIGEN';

  @override
  String cleanupFeaturedSuccess(int count) {
    return '$count ungültige Einträge aus dem Schaufenster entfernt.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Abonniere $name!';
  }

  @override
  String get subscribeBenefit =>
      'Greife auf exklusive Inhalte zu und unterstütze deinen Autor.';

  @override
  String get startSubscription => 'ABO STARTEN';

  @override
  String get searchPlaceholder => 'Buch oder Autor suchen...';

  @override
  String get noResultsFound => 'Keine Ergebnisse gefunden.';

  @override
  String get offlineSyncError =>
      'Offline-Daten konnten nicht synchronisiert werden.';

  @override
  String get minWithdrawLimit => 'Mindestauszahlung';

  @override
  String get minWithdrawLimitShort => 'Min. Ausz.';

  @override
  String get insufficientLimit => 'Limit nicht erreicht';

  @override
  String get giftAndSales => 'Geschenke & Kapitelverkäufe';

  @override
  String get subscriptionEarnings => 'Abo-Einnahmen';

  @override
  String get grossEarnings => 'Brutto-Verdienst:';

  @override
  String get deductionRate => 'Abzugsrate:';

  @override
  String get netEarnings => 'Netto-Verdienst:';

  @override
  String get subscriptionIncome => 'Abo-Einkommen';

  @override
  String get chapterSaleIncome => 'Kapitel-Verkaufseinkommen';

  @override
  String get unknownReader => 'Unbekannter Leser';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / Wallet-ID';

  @override
  String get sponsoredAd => 'Gesponserte Anzeige';

  @override
  String get adDescription =>
      'Hole dir die Premium-Version, um Werbung zu entfernen!';

  @override
  String get lookNow => 'Jetzt ansehen';

  @override
  String crossedPathMsg(String roadName) {
    return 'Eure Wege haben sich in der $roadName gekreuzt';
  }

  @override
  String get reportUser => 'Nutzer melden';

  @override
  String get reportReasonDesc =>
      'Bitte geben Sie den Grund für die Meldung an:';

  @override
  String get reason => 'Grund...';

  @override
  String get userUnblocked => 'Nutzer-Blockierung aufgehoben';

  @override
  String get youBlockedThisUser => 'Du hast diesen Nutzer blockiert';

  @override
  String get editMessage => 'Bearbeiten';

  @override
  String get deleteMessage => 'Nachricht löschen';

  @override
  String get replyMessage => 'Antworten';

  @override
  String get messageDeleted => 'Diese Nachricht wurde gelöscht';

  @override
  String get messageEdited => '(bearbeitet)';

  @override
  String get you => 'Du';

  @override
  String get privacyPolicyTitle => 'Datenschutzrichtlinie';

  @override
  String get termsOfUseTitle => 'Nutzungsbedingungen';

  @override
  String get privacyPolicyContent =>
      'Codex legt Wert auf Datenschutz. Ihre persönlichen Daten sind gemäß KVKK und DSGVO geschützt. Besuchen Sie die Seite mit rechtlichen Informationen für detaillierte Informationen.';

  @override
  String get termsOfUseContent =>
      'Durch die Nutzung der Codex-Plattform akzeptieren Sie die Nutzungsbedingungen. Besuchen Sie die Seite mit rechtlichen Informationen für detaillierte Informationen.';

  @override
  String get genreTraveler => 'Genre-Reisender';

  @override
  String get marathonRunner => 'Marathonläufer';

  @override
  String get speedReader => 'Schnell-Konsument';

  @override
  String get libraryWorm => 'Bibliotheks-Wurm';

  @override
  String get loyalReader => 'Treuer Leser';

  @override
  String get consistencyKing => 'Beständigkeit-Vorbild';

  @override
  String get bestSeller => 'Bestseller';

  @override
  String get lordOfWords => 'Herr der Worte';

  @override
  String get firstStep => 'Erster Schritt';

  @override
  String get sharer => 'Teiler';

  @override
  String get patron => 'Gönner';

  @override
  String get founder => 'Gründungsmitglied';

  @override
  String get level => 'Ebene';

  @override
  String get locked => 'GESPERRT';

  @override
  String get writersOfTheDay => 'Autoren des Tages';

  @override
  String get noCommentsYet => 'Noch keine Kommentare.';

  @override
  String get storyWorld => 'Welt der Geschichte';

  @override
  String get exploreStoryWorld => 'Die Welt der Geschichte erkunden';

  @override
  String get worldAndGlossary => 'Welt & Glossar';

  @override
  String get timeline => 'Zeitstrahl';

  @override
  String get addCharacter => 'Charakter hinzufügen';

  @override
  String get editCharacter => 'Charakter bearbeiten';

  @override
  String get charNameLabel => 'Name';

  @override
  String get charRoleLabel => 'Rolle (Z.B.: Hauptcharakter)';

  @override
  String get charDescLabel => 'Eigenschaften/Persönlichkeit';

  @override
  String get noCharactersYet => 'Noch keine Charaktere hinzugefügt.';

  @override
  String get unnamed => 'Namenlos';

  @override
  String get newEntry => 'Neuer Eintrag';

  @override
  String get termNameLabel => 'Begriff/Name';

  @override
  String get descriptionLabel => 'Beschreibung';

  @override
  String get typeLocation => 'Standort';

  @override
  String get typeTerm => 'Begriff';

  @override
  String get typeLocationLabel => 'Ort';

  @override
  String get typeTermLabel => 'Begriff';

  @override
  String get typeItem => 'Gegenstand';

  @override
  String get typeMagic => 'Magie/Kraft';

  @override
  String get noDescription => 'Keine Beschreibung vorhanden.';

  @override
  String get addEvent => 'Ereignis hinzufügen';

  @override
  String get eventHint => 'Was ist das Ereignis?';

  @override
  String get addToPlaylist => 'Zur Liste hinzufügen';

  @override
  String get createPlaylist => 'Neue Liste erstellen';

  @override
  String get playlistNameHint => 'Listenname (Z.B.: Beste Horrorgeschichten)';

  @override
  String get noPlaylists => 'Du hast noch keine Liste.';

  @override
  String get noPublicPlaylists =>
      'Dieser Nutzer hat keine öffentlichen Listen.';

  @override
  String get addedToPlaylist => 'Zur Liste hinzugefügt';

  @override
  String get removedFromPlaylist => 'Aus Liste entfernt';

  @override
  String get deletePlaylistQuestion =>
      'Möchtest du diese Leseliste wirklich löschen?';

  @override
  String get discussionTitle => 'Diskussion';

  @override
  String get discussionPlaceholder => 'Teile deine Ideen...';

  @override
  String get globalFeed => 'Entdecken';

  @override
  String get followingFeed => 'Deine Abos';

  @override
  String get repost => 'Reposten';

  @override
  String get reply => 'Antworten';

  @override
  String get loadMore => 'Mehr laden';

  @override
  String characterLimit(int count) {
    return 'Verbleibend: $count';
  }

  @override
  String get reposted => 'Repostet';

  @override
  String get discussionDetailTitle => 'Diskussions-Details';

  @override
  String get discussionDeleted => 'Diese Diskussion wurde gelöscht.';

  @override
  String get commentsTitle => 'Kommentare';

  @override
  String get noComments => 'Noch keine Kommentare.';

  @override
  String get writeComment => 'Kommentar schreiben...';

  @override
  String replyingTo(String userName) {
    return 'Antwort an $userName';
  }

  @override
  String get hintReply => 'Deine Antwort...';

  @override
  String get hintComment => 'Kommentieren...';

  @override
  String get selectStory => 'Geschichte wählen';

  @override
  String get searchBook => 'Buch suchen...';

  @override
  String get noResults => 'Keine Ergebnisse.';

  @override
  String get anonymous => 'Anonym';

  @override
  String get emptyFollowing => 'Abo-Feed ist leer.';

  @override
  String get quoteShared => 'Zitat geteilt!';

  @override
  String get quote => 'Zitieren';

  @override
  String get quoteSubtitle => 'Mit Kommentar teilen';

  @override
  String get reportReason => 'Meldegrund...';

  @override
  String get writeSomething => 'Schreibe etwas...';

  @override
  String get authorLabel => 'Autor';

  @override
  String get readButton => 'LESEN';

  @override
  String shareText(String content) {
    return '$content \n\nGeteilt über die Codex-App.';
  }

  @override
  String get timeJustNow => 'Gerade eben';

  @override
  String timeMinutes(int count) {
    return 'vor $count Minuten';
  }

  @override
  String timeHours(int count) {
    return 'vor $count Stunden';
  }

  @override
  String timeDays(int count) {
    return 'vor $count Tagen';
  }

  @override
  String get popularSearches => 'Beliebte Suchen';

  @override
  String get discussionsTab => 'Diskussionen';

  @override
  String get booksTab => 'Bücher';

  @override
  String get noDiscussionFound => 'Keine passende Diskussion gefunden.';

  @override
  String get incomeSection => 'Einkommen';

  @override
  String get blockUser => 'Blockierte Nutzer';

  @override
  String get noBlockedUsers => 'Niemand blockiert.';

  @override
  String get unblockSuccess => 'Nutzer-Blockierung aufgehoben.';

  @override
  String get userBlocked => 'Nutzer blockiert';

  @override
  String get reportSent => 'Deine Meldung wurde gesendet.';

  @override
  String get userBlockedDescription =>
      'Du kannst den Profilinhalt nicht sehen, da du diesen Nutzer blockiert hast.';

  @override
  String get unblockUserCapital => 'BLOCKIERUNG AUFHEBEN';

  @override
  String get addToList => 'Zur Liste hinzufügen';

  @override
  String get createNewList => 'Neue Liste erstellen';

  @override
  String get listNameHint => 'Listenname (Z.B.: Traurige Geschichten)';

  @override
  String get noListsYet => 'Du hast noch keine Liste.';

  @override
  String get untitledList => 'Unbenannte Liste';

  @override
  String get seeAll => 'Alle sehen';

  @override
  String get noTrendingTags => 'Noch keine Trends';

  @override
  String get quickSearch => 'Schnellsuche';

  @override
  String get trendingTitle => 'Trends für dich';

  @override
  String get confirmPassword => 'Passwort bestätigen';

  @override
  String get passwordsDoNotMatch => 'Passwörter stimmen nicht überein.';

  @override
  String get usernameAlreadyExists =>
      'Dieser Benutzername ist bereits vergeben, bitte versuche einen anderen.';

  @override
  String get googleAccountRestored =>
      'Dein altes Konto wurde erfolgreich wiederhergestellt.';

  @override
  String get ageRequiredForGoogle =>
      'Bitte wähle dein Geburtsdatum, um fortzufahren.';

  @override
  String get emailAlreadyInUse =>
      'Diese E-Mail-Adresse wird bereits von einem anderen Konto verwendet.';

  @override
  String get weakPassword =>
      'Passwort zu schwach. Bitte wähle ein stärkeres Passwort.';

  @override
  String get passwordWrong => 'Falsches Passwort';

  @override
  String get logoutConfirmation => 'Möchtest du dich wirklich abmelden?';

  @override
  String get pioneerBadge => 'Pionier';

  @override
  String get pioneerBadgeDesc => 'Mitglied aus der Anfangszeit von Codex';

  @override
  String registrationRank(int rank) {
    return 'Registrierungs-Rang: $rank';
  }

  @override
  String get verifiedBadge => 'Verifiziert';

  @override
  String get verifiedBadgeDesc => 'Verifizierter Autor';

  @override
  String get wordHunterDesc => 'Hat 10.000 Wörter gefunden';

  @override
  String get chapterBeastDesc => 'Hat 50 Kapitel gelesen';

  @override
  String get genreTravelerDesc => 'Hat in 5 verschiedenen Genres gelesen';

  @override
  String get marathonRunnerDesc => 'Hat 3 Stunden am Stück gelesen';

  @override
  String get speedReaderDesc => 'Hat ein Buch an einem Tag beendet';

  @override
  String get libraryWormDesc => 'Hat 20 Bücher zur Bibliothek hinzugefügt';

  @override
  String get loyalReaderDesc => 'Hat sich 7 Tage hintereinander angemeldet';

  @override
  String get consistencyKingDesc =>
      'Hat einen Monat lang jeden Tag geschrieben';

  @override
  String get bestSellerDesc => 'Hat 1.000 Leser erreicht';

  @override
  String get lordOfWordsDesc => 'Hat mehr als 100.000 Wörter geschrieben';

  @override
  String get firstStepDesc => 'Hat seine erste Geschichte veröffentlicht';

  @override
  String get sharerDesc => 'Hat 10 Geschichten mit Freunden geteilt';

  @override
  String get patronDesc => 'Hat einen Autor mit Tokens unterstützt';

  @override
  String get founderDesc => 'Einer der ersten 100 Mitglieder';

  @override
  String get like => 'Gefällt mir';

  @override
  String get nope => 'Passen';

  @override
  String get superLike => 'Super-Like';

  @override
  String get swipeLimitReached => 'Tageslimit für Lesezeichen erreicht!';

  @override
  String get hour => 'Stunde';

  @override
  String get minute => 'Min';

  @override
  String get second => 'Sek';

  @override
  String get charImageLabel => 'Charakter-Bild';

  @override
  String get editEntry => 'Eintrag bearbeiten';

  @override
  String get type => 'Typ';

  @override
  String get noEntriesYet => 'Noch keine Einträge.';

  @override
  String get editEvent => 'Ereignis bearbeiten';

  @override
  String get noEventsYet => 'Noch keine Ereignisse.';

  @override
  String get search => 'Suche';

  @override
  String get matureContentInfo =>
      'Enthält diese Geschichte Inhalte für Erwachsene (Gewalt, Kraftausdrücke oder Sexualität)?';

  @override
  String get freeChaptersCount => 'Anzahl kostenloser Kapitel';

  @override
  String get storyTitleHint => 'Gib deiner Geschichte einen Titel...';

  @override
  String get freeChaptersCountLabel => 'Kostenlose Kapitel';

  @override
  String get storySummaryHint =>
      'Schreibe eine kurze Zusammenfassung, um Leser anzulocken.';

  @override
  String get trending => 'Trends';

  @override
  String get newLabel => 'NEU';

  @override
  String get mostPopularWork => 'Beliebtestes Werk';

  @override
  String get joinedAt => 'Beitrittsdatum';

  @override
  String get socialMedia => 'Soziale Medien';

  @override
  String get months => 'Monate';

  @override
  String get paymentMethodInfo => 'Zahlungsmethode-Info';

  @override
  String get paymentMethodHint => 'Zahlungsmethode wählen oder hinzufügen';

  @override
  String get systemDeduction => 'System-Abzug';

  @override
  String get popularFeed => 'Beliebter Feed';

  @override
  String get discussionSearchHint => 'Buch, Thema oder Tag suchen...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Antworten anzeigen',
      one: '1 Antwort anzeigen',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Geschichten',
      one: '1 Geschichte',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Schau dir die Liste \'$name\' an! Sie enthält $count Geschichten.';
  }

  @override
  String get sharePost => 'Teilen';

  @override
  String get noDiscussions => 'Noch ganz still hier. Brich das Schweigen!';

  @override
  String get social => 'Soziales';

  @override
  String get system => 'System';

  @override
  String get notificationsTitle => 'Benachrichtigungen';

  @override
  String get unblockUser => 'Blockierung aufheben';

  @override
  String get charactersLabel => 'Charaktere';

  @override
  String get today => 'Heute';

  @override
  String get startDiscussion => 'Diskussion starten';

  @override
  String get reportPost => 'Melden';

  @override
  String get legalSection => 'Rechtliches';

  @override
  String get noTrending => 'Noch keine Trends vorhanden';

  @override
  String get amount => 'Betrag';

  @override
  String get invalidFeaturedCleared =>
      'Ungültige Schaufenster-Einträge bereinigt.';

  @override
  String get blockConfirmation =>
      'Möchtest du diesen Nutzer wirklich blockieren?';

  @override
  String get recommendationsForYou => 'Empfehlungen für dich';

  @override
  String get noRecommendations => 'Noch keine Empfehlungen vorhanden.';

  @override
  String get noStoriesFound => 'Keine Geschichten gefunden.';

  @override
  String get users => 'Nutzer';

  @override
  String get searchForUsers => 'Tippen, um Nutzer zu suchen...';

  @override
  String get noUsersFound => 'Nutzer nicht gefunden.';

  @override
  String get requests => 'Anfragen';

  @override
  String get matches => 'Streichhölzer';

  @override
  String get noMatchesYet => 'Noch keine Matches vorhanden.';

  @override
  String get selected => 'Ausgewählt';

  @override
  String get mostLikedChapter => 'Beliebtestes Kapitel';

  @override
  String get cantMessage => 'Nachricht senden nicht möglich';

  @override
  String get copy => 'Kopieren';

  @override
  String get addSection => 'Abschnitt hinzufügen';

  @override
  String get popularTags => 'Beliebte Tags';

  @override
  String get writerStats => 'Autoren-Statistiken';

  @override
  String get mustLogin => 'Anmeldung erforderlich';

  @override
  String get readyToExploreWorld => 'Bereit, neue Welten zu entdecken?';

  @override
  String get viewWorld => 'Welt ansehen';

  @override
  String get resume => 'Fortsetzen';

  @override
  String get finish => 'Beenden';

  @override
  String get tags => 'Schlagworte';

  @override
  String get adultContentWarning => 'Inhaltswarnung für Erwachsene (+18)';

  @override
  String get freeChapters => 'Kostenlose Kapitel';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Nutzer';

  @override
  String get photoSent => '📸 hat ein Foto gesendet';

  @override
  String get photoMessage2 => '📸 Foto';

  @override
  String get contentLoadError => 'Inhalt konnte nicht geladen werden.';

  @override
  String get paymentError => 'Zahlungsfehler: error';

  @override
  String get errorGeneric => 'Fehler';

  @override
  String get storyLanguage => 'Sprache der Geschichte';

  @override
  String get contentLanguagePref => 'Inhaltssprachen-Einstellung';

  @override
  String get contentLangDesc =>
      'In welchen Sprachen möchten Sie Geschichten sehen?';

  @override
  String get contentSection => 'INHALT';

  @override
  String get chinese => 'Chinesisch';

  @override
  String get hindi => 'Hindi';

  @override
  String get portuguese => 'Portugiesisch';

  @override
  String get japanese => 'Japanisch';

  @override
  String get arabic => 'Arabisch';

  @override
  String get korean => 'Koreanisch';

  @override
  String get sendFeedback => 'Feedback senden';

  @override
  String get feedbackPlaceholder => 'Schreiben Sie hier Ihr Feedback...';

  @override
  String get feedbackSent => 'Feedback gesendet!';

  @override
  String get noFeedback => 'Noch kein Feedback vorhanden.';

  @override
  String get writeReply => 'Schreiben Sie Ihre Antwort...';

  @override
  String get replySent => 'Antwort gesendet!';

  @override
  String get systemAndFeedback => 'System & Feedback';

  @override
  String get signature => 'Signatur';

  @override
  String get codexTeam => 'CODEX-Team';

  @override
  String get feedbackTitle => 'Rückmeldung';

  @override
  String get feedbackSubtitle => 'Wir würden gerne Ihre Meinung hören!';

  @override
  String get feedbackHint => 'Schreiben Sie hier Ihr Feedback...';

  @override
  String get feedbackError =>
      'Feedback konnte nicht gesendet werden. Bitte versuchen Sie es später erneut.';

  @override
  String get feedbackTypeLabel => 'Feedback-Typ';

  @override
  String get bugReport => 'Fehlerbericht';

  @override
  String get featureRequest => 'Funktionswunsch';

  @override
  String get generalFeedback => 'Allgemeines Feedback';

  @override
  String get selectFeedbackType => 'Feedback-Typ wählen';

  @override
  String get feedbackTypeRequired => 'Feedback-Typ ist erforderlich.';

  @override
  String get yourMessage => 'Ihre Nachricht';

  @override
  String get adminReply => 'Admin-Antwort';

  @override
  String get waitingForReply => 'Warten auf Antwort...';

  @override
  String get updateAvailableTitle => 'Neues Update verfügbar!';

  @override
  String get updateAvailableDesc =>
      'Laden Sie das Update herunter, das neue Funktionen und Verbesserungen enthält.';

  @override
  String get updateRequiredDesc =>
      'Sie müssen dieses Update installieren, um die App weiterhin nutzen zu können.';

  @override
  String get updateNowButton => 'Jetzt aktualisieren';

  @override
  String get updateLaterButton => 'Später';

  @override
  String get updateRequiredWarning => 'Dieses Update ist zwingend erforderlich';

  @override
  String get tutorialHomeWalletTitle => 'Brieftasche & Markt';

  @override
  String get tutorialHomeWalletDesc =>
      'Hier kannst du dein Codex Coin-Guthaben sehen und neue Coins im Markt kaufen.';

  @override
  String get tutorialHomeNotificationsTitle => 'Benachrichtigungen';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Erfahre sofort von Neuigkeiten zu deinen Geschichten und neuen Followern.';

  @override
  String get tutorialHomeChatTitle => 'Nachrichten';

  @override
  String get tutorialHomeChatDesc =>
      'Hier kannst du mit anderen Autoren und Lesern chatten.';

  @override
  String get tutorialHomeForumTitle => 'Forum & Diskussion';

  @override
  String get tutorialHomeForumDesc =>
      'Nutze diesen Bereich, um mit der Community zu interagieren und Themen zu diskutieren.';

  @override
  String get tutorialHomeWriteTitle => 'Geschichte schreiben';

  @override
  String get tutorialHomeWriteDesc =>
      'Klicke auf diesen Button, um deine eigene Geschichte zu erstellen und sie der Welt zu zeigen.';

  @override
  String get tutorialHomeProfileTitle => 'Mein Profil';

  @override
  String get tutorialHomeProfileDesc =>
      'Gehe hierhin, um deine Geschichten zu verwalten und Profileinstellungen vorzunehmen.';

  @override
  String get tutorialHomeMatchTitle => 'Autoren-Matching';

  @override
  String get tutorialHomeMatchDesc =>
      'Nutze diesen Button, um neue Autoren zu entdecken und zu matchen! Probieren wir es aus.';

  @override
  String get tutorialChatNewMsgTitle => 'Neue Nachricht';

  @override
  String get tutorialChatNewMsgDesc =>
      'Hier kannst du einen neuen Chat starten.';

  @override
  String get tutorialChatSearchTitle => 'Suche';

  @override
  String get tutorialChatSearchDesc => 'Suche in deinen bestehenden Chats.';

  @override
  String get tutorialProfileEditTitle => 'Profil bearbeiten';

  @override
  String get tutorialProfileEditDesc =>
      'Hier kannst du deine Biografie, deinen Benutzernamen und deine Profilfotos aktualisieren.';

  @override
  String get tutorialProfileSettingsTitle => 'Einstellungen';

  @override
  String get tutorialProfileSettingsDesc =>
      'Lege hier deine App-Präferenzen, Datenschutzeinstellungen und Themenwahl fest.';

  @override
  String get tutorialSearchTitle => 'Umfassende Suche';

  @override
  String get tutorialSearchDesc =>
      'Suche nach Geschichtennamen, Autoren oder Schlagworten.';

  @override
  String get tutorialSearchCategoriesTitle => 'Kategorien';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Filtere Geschichten, indem du Genres wählst, die dich interessieren.';

  @override
  String get tutorialDiscussionTitle => 'Diskussions-Themen';

  @override
  String get tutorialDiscussionDesc =>
      'Hier findest du aktuelle Diskussionen, an denen du teilnehmen kannst.';

  @override
  String get tutorialDiscussionAddTitle => 'Neues Thema eröffnen';

  @override
  String get tutorialDiscussionAddDesc =>
      'Nutze diesen Button, um dein eigenes Diskussionsthema zu starten.';

  @override
  String get tutorialCoinPackagesTitle => 'Codex Coin Pakete';

  @override
  String get tutorialCoinPackagesDesc =>
      'Erwirb Coins, um auf Original-Geschichten zuzugreifen und Autoren zu unterstützen.';

  @override
  String get tutorialCoinFreeTitle => 'Gratis Coins';

  @override
  String get tutorialCoinFreeDesc =>
      'Verdiene Gratis-Coins durch das Ansehen von Werbung oder tägliche Boni.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Ranglisten-Filter';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Sieh dir die Besten der Woche, des Monats oder aller Zeiten an.';

  @override
  String get tutorialLeaderboardListTitle => 'Podium';

  @override
  String get tutorialLeaderboardListDesc =>
      'Entdecke die beliebtesten Autoren und Geschichten der App.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Cover der Geschichte';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Lade ein beeindruckendes Coverfoto hoch, um Leser anzuziehen.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Story-Details';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Definiere deine Geschichte, indem du Titel, Zusammenfassung und Genre wählst.';

  @override
  String get tutorialWriteStatsTitle => 'Autoren-Statistiken';

  @override
  String get tutorialWriteStatsDesc =>
      'Hier kannst du die Gesamtzahl der Lesungen, Likes und Follower deiner Geschichten verfolgen.';

  @override
  String get tutorialWriteCreateTitle => 'Neue Geschichte erstellen';

  @override
  String get tutorialWriteCreateDesc =>
      'Lasse deiner Fantasie freien Lauf! Nutze diesen Button, um eine neue Geschichte zu schreiben.';

  @override
  String get tutorialReadingSettingsTitle => 'Darstellungseinstellungen';

  @override
  String get tutorialReadingSettingsDesc =>
      'Passe Schriftgröße, Schriftart und Hintergrundfarbe so an, wie es dir am besten passt.';

  @override
  String get tutorialReadingTtsTitle => 'Sprachausgabe';

  @override
  String get tutorialReadingTtsDesc =>
      'Möchtest du dich zurücklehnen und zuhören? Mit diesem Button startest du das Vorlesen.';

  @override
  String get tutorialReadingLikeTitle => 'Liken und Kommentieren';

  @override
  String get tutorialReadingLikeDesc =>
      'Du kannst die Geschichte liken, um den Autor zu unterstützen, und deine Meinung in den Kommentaren teilen.';

  @override
  String get tutorialMatchCardTitle => 'Autoren-Karten';

  @override
  String get tutorialMatchCardDesc =>
      'Hier kannst du die Profile und beliebten Geschichten der Autoren sehen.';

  @override
  String get tutorialMatchLikeTitle => 'Liken';

  @override
  String get tutorialMatchLikeDesc =>
      'Swipe nach rechts oder drücke diesen Button, um den Autor zu liken.';

  @override
  String get tutorialMatchDislikeTitle => 'Passen';

  @override
  String get tutorialMatchDislikeDesc =>
      'Wenn es dich nicht interessiert, swipe nach links oder drücke diesen Button.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Super-Like';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Wenn es dir sehr gefällt, ziehe mit einem Super-Like Aufmerksamkeit auf dich!';

  @override
  String get tutorialSkip => 'ÜBERSPRINGEN';

  @override
  String get tutorialContinueReadingTitle => 'Weiterlesen';

  @override
  String get tutorialContinueReadingDesc =>
      'Lies deine Geschichten dort weiter, wo du aufgehört hast.';

  @override
  String get tutorialStoryCardsTitle => 'Story-Karten';

  @override
  String get tutorialStoryCardsDesc =>
      'Tippe, um mit dem Lesen zu beginnen oder Details zu sehen.';

  @override
  String get tutorialLibraryTitle => 'Deine Bibliothek';

  @override
  String get tutorialLibraryDesc =>
      'Greife hier auf deine gespeicherten Geschichten, Downloads und Leselisten zu.';

  @override
  String get tutorialMenuSettingsTitle => 'Menü und Einstellungen';

  @override
  String get tutorialMenuSettingsDesc =>
      'Einstellungen, Themenoptionen, Bestenliste und mehr findest du in diesem Menü.';

  @override
  String get tutorialWelcomeTitle => 'Willkommen bei Codex!';

  @override
  String get tutorialWelcomeDesc =>
      'Lass uns dir die App vorstellen. Tippe irgendwohin, um fortzufahren, oder überspringe die Tour.';

  @override
  String get totalLabel => 'gesamt';

  @override
  String get reactionsLabel => 'Reaktionen';

  @override
  String get voiceNotesLabel => 'Sprachnotizen';

  @override
  String get recordLabel => 'Aufnahme';

  @override
  String get noVoiceNotes => 'Noch keine Sprachnotizen';

  @override
  String get firstVoiceNotePrompt => 'Hinterlasse als Erster eine Sprachnotiz!';

  @override
  String get microphonePermissionRequired =>
      'Mikrofonberechtigung erforderlich';

  @override
  String get saveVoiceNote => 'Sprachnotiz speichern';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Audioaufnahme für Absatz $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Max: 30:00';
  }

  @override
  String get startRecordingPrompt =>
      'Tippe auf den Button, um die Aufnahme zu starten';

  @override
  String get voiceNoteUploadError =>
      'Sprachnotiz konnte nicht hochgeladen werden';

  @override
  String get report => 'Melden';

  @override
  String get podcastStudio => 'Podcast-Studio';

  @override
  String get soundEffects => 'Soundeffekte';

  @override
  String get startNarrationPrompt =>
      'Tippe auf den Aufnahme-Button, um das Kapitel vorzulesen';

  @override
  String get narrationUploading => 'Vertonung wird hochgeladen...';

  @override
  String get narrationUploadSuccess => 'Erfolgreich hochgeladen!';

  @override
  String get narrationUploadError => 'Upload fehlgeschlagen';

  @override
  String get selectNarration => 'Vertonung wählen';

  @override
  String narratorLabel(String name) {
    return 'Gelesen von: $name';
  }

  @override
  String get noNarrations => 'Noch keine Vertonungen';

  @override
  String get firstNarrationPrompt => 'Nimm du das erste Hörbuch auf!';

  @override
  String get pendingNarrationsEmpty => 'Keine ausstehenden Vertonungen';

  @override
  String get approve => 'Genehmigen';

  @override
  String get nowPlaying => 'WIRD JETZT GESPIELT';

  @override
  String get sleepTimer => 'Sleep-Timer';

  @override
  String minutesLabel(int minutes) {
    return '$minutes Minuten';
  }

  @override
  String get endOfChapter => 'Am Kapitelende';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Stoppt nach $minutes Min.';
  }

  @override
  String get newAudioChapter => 'Neues Audio-Kapitel';

  @override
  String get editAudioChapter => 'Kapitel bearbeiten';

  @override
  String get recordingStatusLabel => 'Aufnahme läuft...';

  @override
  String get recordingCompleteLabel => 'Aufnahme abgeschlossen';

  @override
  String get rerecordLabel => 'Neu aufnehmen';

  @override
  String get readyToRecordLabel => 'Bereit zur Aufnahme';

  @override
  String get startRecordingActionLabel => 'Aufnahme mit Button starten';

  @override
  String get storyFormat => 'Story-Format';

  @override
  String get writtenStory => 'Geschriebene Geschichte';

  @override
  String get writeText => 'Kapitel als Text schreiben';

  @override
  String get audioStory => 'Audio-Geschichte';

  @override
  String get recordAudio => 'Sprachvertonung aufnehmen';

  @override
  String get audioStoryInfo =>
      'Im Audio-Story-Modus kannst du für jedes Kapitel deine eigene Stimme aufnehmen.';

  @override
  String get effectRain => 'Regen';

  @override
  String get effectThunder => 'Donner';

  @override
  String get effectWind => 'Wind';

  @override
  String get effectFire => 'Feuer';

  @override
  String get effectOcean => 'Meereswellen';

  @override
  String get effectBirds => 'Vogelgezwitscher';

  @override
  String get effectFootsteps => 'Schritte';

  @override
  String get effectDoor => 'Tür öffnen';

  @override
  String get effectKnock => 'Klopfen';

  @override
  String get effectGlass => 'Glasbruch';

  @override
  String get effectSuspense => 'Spannung';

  @override
  String get effectRomantic => 'Romantisch';

  @override
  String get effectHappy => 'Fröhlich';

  @override
  String get effectSad => 'Traurig';

  @override
  String get effectHorror => 'Horror';

  @override
  String get effectCrowd => 'Menschenmenge';

  @override
  String get effectCity => 'Stadt';

  @override
  String get effectForest => 'Wald';

  @override
  String get anonymousLabel => 'Anonym';

  @override
  String get categoryNature => 'Natur';

  @override
  String get categoryAction => 'Aktion';

  @override
  String get categoryMusic => 'Musik';

  @override
  String get categoryAmbience => 'Ambiente';

  @override
  String get pleaseEnterChapterTitle => 'Bitte Kapiteltitel eingeben';

  @override
  String get pleaseRecordAudio => 'Bitte machen Sie eine Audioaufnahme';

  @override
  String get paragraph => 'Absatz';

  @override
  String get noPendingNarrations => 'Keine ausstehenden Vertonungen';

  @override
  String effectsCount(int count) {
    return '$count Effekte';
  }

  @override
  String get studioGain => 'Verstärkung';

  @override
  String get studioReverb => 'Hall';

  @override
  String get studioNoiseReduction => 'Rauschunterdrückung';

  @override
  String get micSettings => 'Mikrofon-Einstellungen';

  @override
  String get waveform => 'Wellenform';

  @override
  String get fromYourVoice => 'Von deiner Stimme';

  @override
  String get listenNow => 'Jetzt anhören';

  @override
  String get minutes => 'Minute';

  @override
  String get effectPiano => 'Klavier';

  @override
  String get speed => 'Geschwindigkeit';

  @override
  String get likeVerb => 'Liken';

  @override
  String get studioRecording => 'Aufnahme läuft';

  @override
  String get studioPaused => 'Pausiert';

  @override
  String get studioResume => 'Fortsetzen';

  @override
  String get studioStop => 'Stopp';

  @override
  String get studioTrimStart => 'Trimm-Anfang';

  @override
  String get studioTrimEnd => 'Trimm-Ende';

  @override
  String get studioDeleteSegment => 'Segment löschen';

  @override
  String get studioNoiseRemoval => 'Rauschentfernung';

  @override
  String get studioAudioCleaning => 'Audio-Reinigung';

  @override
  String get studioEffectsLibrary => 'Effekt-Bibliothek';

  @override
  String get authorNote => 'Autorennotiz';

  @override
  String get listenAuthorNote => 'Sprachnotiz des Autors anhören';

  @override
  String get addToCollection => 'Zur Kollektion hinzufügen';

  @override
  String get createCollection => 'Kollektion erstellen';

  @override
  String get collectionName => 'Kollektionsname';

  @override
  String get myCollections => 'Meine Kollektionen';

  @override
  String get readyToRecord => 'Bereit zur Aufnahme';

  @override
  String get script => 'Skript';

  @override
  String get autoScroll => 'Auto-Scroll';

  @override
  String get discardRecordingTitle => 'Aufnahme löschen?';

  @override
  String get discardRecordingDesc => 'Diese Aufnahme wird gelöscht...';

  @override
  String get uploadSuccess => 'Vertonung veröffentlicht!';

  @override
  String uploadFailed(String error) {
    return 'Upload fehlgeschlagen: $error';
  }

  @override
  String get narrationPublishedTitle => 'Vertonung veröffentlicht!';

  @override
  String get narrationPublishedDesc =>
      'Deine Vertonung wurde erfolgreich hochgeladen und ist nun für Leser hörbar.';

  @override
  String get micPermissionRequired => 'Mikrofonberechtigung erforderlich';

  @override
  String get giftLabel => 'Geschenk';

  @override
  String get bookmark => 'Lesezeichen setzen';

  @override
  String get bookmarkAdded => 'Lesezeichen hinzugefügt';

  @override
  String get bookmarkRemoved => 'Lesezeichen entfernt';

  @override
  String get selectGift => 'Geschenk wählen';

  @override
  String giftSent(String name) {
    return 'Geschenk gesendet!';
  }

  @override
  String get premiumListening => 'Premium-Hören';

  @override
  String get noCollectionsYet => 'Noch keine Kollektionen';

  @override
  String get createFirstCollection => 'Erstelle deine erste Kollektion!';

  @override
  String storiesCount(int count) {
    return '$count Geschichten';
  }

  @override
  String get addedToCollection => 'Zur Kollektion hinzugefügt';

  @override
  String get removedFromCollection => 'Aus Kollektion entfernt';

  @override
  String get reviewRecording => 'Aufnahme prüfen';

  @override
  String get rerecord => 'Neu aufnehmen';

  @override
  String get exitRecordingTitle => 'Aufnahme läuft';

  @override
  String get exitRecordingMessage =>
      'Wenn du gehst, geht die aktuelle Aufnahme verloren. Beenden?';

  @override
  String get effectAdded => 'Effekt hinzugefügt';

  @override
  String get cutRegions => 'Ausgeschnittene Bereiche';

  @override
  String get recording => 'Aufnahme';

  @override
  String get ready => 'Bereit';

  @override
  String get voiceNote => 'Sprachnotiz';

  @override
  String get ecoCancellation => 'Echounterdrückung';

  @override
  String get audioCompression => 'Audiokompression';

  @override
  String get scriptReading => 'Lesen';

  @override
  String get scriptWriting => 'Schreiben';

  @override
  String get scriptWritingHint =>
      'Text, dem die Hörer folgen. Leerzeile zwischen Absätzen lassen.';

  @override
  String get enterScriptHint => 'Geschichtstext hier schreiben...';

  @override
  String get audioEditor => 'Audio-Editor';

  @override
  String get trimAudio => 'Trimmen';

  @override
  String get audioEffects => 'Audio-Effekte';

  @override
  String get fadeEffects => 'Fade-Effekte';

  @override
  String get backgroundMusic => 'Hintergrundton';

  @override
  String get noiseReduction => 'Rauschunterdrückung';

  @override
  String get bassBoost => 'Bass-Boost';

  @override
  String get reverb => 'Hall';

  @override
  String get duration => 'Dauer';

  @override
  String get applyChanges => 'Änderungen anwenden';

  @override
  String get bgMusicRain => 'Regen';

  @override
  String get bgMusicForest => 'Wald';

  @override
  String get bgMusicPiano => 'Klavier';

  @override
  String get bgMusicLofi => 'Lofi';

  @override
  String get bgMusicOcean => 'Ozean';

  @override
  String get bgMusicCafe => 'Café';

  @override
  String get equalizer => 'Equalizer';

  @override
  String get bass => 'Bass';

  @override
  String get treble => 'Höhen';

  @override
  String get reset => 'Zurücksetzen';

  @override
  String get addBookmark => 'Lesezeichen hinzufügen';

  @override
  String get bookmarks => 'Lesezeichen';

  @override
  String get noBookmarks => 'Noch keine Lesezeichen';

  @override
  String get downloadForOffline => 'Offline herunterladen';

  @override
  String get downloading => 'Wird heruntergeladen...';

  @override
  String get deleteDownload => 'Download löschen';

  @override
  String get deleteDownloadConfirm => 'Möchten Sie die Offline-Datei löschen?';

  @override
  String get shareAtTime => 'Diese Minute teilen';

  @override
  String get searchWord => 'Dieses Wort im Wörterbuch suchen';

  @override
  String get chapterTitle => 'Kapiteltitel';

  @override
  String get apply => 'Anwenden';

  @override
  String get maxDistance => 'Maximale Distanz';

  @override
  String get defaultUserName => 'Nutzer';

  @override
  String get insufficientCoinsForSuperLike =>
      'Coins für Editor\'s Choice reichen nicht!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'Geschichte nicht gefunden';

  @override
  String get continueListening => 'Weiterhören';

  @override
  String get continueReadingPrefix => 'Wo du warst: ';

  @override
  String get startListening => 'HÖREN STARTEN';

  @override
  String get minutesAbbr => 'Min';

  @override
  String get audioNote => 'Audio-Notiz';

  @override
  String get commentAction => 'Kommentieren';

  @override
  String get commentNotificationTitle =>
      'Neuer Kommentar zu deiner Geschichte! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username hat ein Zitat kommentiert: \"$comment\"';
  }

  @override
  String get tokenError => 'Token konnte nicht abgerufen werden.';

  @override
  String get socialLikeNotifTitle => 'Neuer Like';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name gefällt ein Beitrag von dir: \"$postSnippet\"';
  }

  @override
  String get socialCommentNotifTitle => 'Neue Antwort';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name hat auf deinen Beitrag geantwortet: \"$commentText\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Zitiert';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name hat deinen Beitrag zitiert: \"$quoteText\"';
  }

  @override
  String get socialRepostNotifTitle => 'Repostet';

  @override
  String socialRepostNotifBody(String name) {
    return '$name hat deinen Beitrag repostet.';
  }

  @override
  String get codexCoinRateTR => '1 Codex-Münze = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 Codex-Münze = 0,20 ';

  @override
  String codexCoinLabel(int amount) {
    return '$amount CODEX COINS';
  }

  @override
  String get adminPanelSubtitle => 'Verwaltung und Einstellungen';

  @override
  String get loginRequired => 'Bitte anmelden';

  @override
  String get noDrafts => 'Kein Entwurf gefunden.';

  @override
  String get defaultShareText => 'Ein Zitat aus den Codex-Geschichten...';

  @override
  String get requiredField => 'Dieses Feld ist erforderlich';

  @override
  String get passwordMismatch => 'Passwörter stimmen nicht überein';

  @override
  String get other => 'Sonstiges';

  @override
  String get postUpdated => 'Beitrag aktualisiert!';

  @override
  String get commentDeleted => 'Kommentar gelöscht!';

  @override
  String get editComment => 'Kommentar bearbeiten';

  @override
  String get commentUpdated => 'Kommentar aktualisiert!';

  @override
  String get userBlockedYou => 'Dieser Nutzer hat dich blockiert';

  @override
  String get unblock => 'Blockierung aufheben';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'AKTIV';

  @override
  String get premiumFeatureNoAds => 'Werbefreies Erlebnis';

  @override
  String get premiumFeatureMonthlyCoins => 'Jeden Monat 45 Codex Coins';

  @override
  String get premiumFeatureBadge => 'Exklusives Premium-Abzeichen';

  @override
  String premiumExpiryDate(String date) {
    return 'Ende: $date';
  }

  @override
  String get purchaseButton => 'Kaufen';

  @override
  String get restorePurchases => 'Käufe wiederherstellen';

  @override
  String get coinPackageSubtitle => 'Codex Coin Paket';

  @override
  String get premiumActivated => 'Premium-Mitgliedschaft aktiviert! 🎉';

  @override
  String get giftReceivedTitle => 'Du hast ein Geschenk erhalten! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName hat dir $amount Coins als Geschenk für \'$storyTitle\' gesendet!';
  }

  @override
  String get giftSentTitle => 'Geschenk gesendet ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Du hast dem Autor $authorName $amount Coins geschenkt.';
  }

  @override
  String get premiumActiveTitle => 'Premium Aktiv! 🌟';

  @override
  String get premiumActiveBody =>
      'Deine Codex Premium Mitgliedschaft wurde erfolgreich gestartet. Danke!';

  @override
  String get coinsLoadedTitle => 'Coins aufgeladen 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Coins wurden deinem Konto hinzugefügt. Viel Spaß beim Lesen!';
  }

  @override
  String get editorsChoiceDesc => 'Was du definitiv nicht verpassen solltest';

  @override
  String get channels => 'Kanäle';

  @override
  String get createChannel => 'Kanal erstellen';

  @override
  String get channelDesc => 'Beschreibung';

  @override
  String get channelNameHint => 'Z.B.: Buchclub';

  @override
  String get joinChannel => 'Kanal beitreten';

  @override
  String get channelMembers => 'Mitglieder';

  @override
  String get noChannels => 'Kein Kanal gefunden';

  @override
  String get createChannelTitle => 'Kanal erstellen';

  @override
  String get noPinnedMessages => 'Keine angepinnten Nachrichten';

  @override
  String pinnedBy(String senderName) {
    return 'Angepinnt von $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Slow-Modus aktiv. Warte ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Medien werden hochgeladen...';

  @override
  String get shareImage => 'Bild teilen';

  @override
  String get shareVideo => 'Video teilen';

  @override
  String get camera => 'Kamera';

  @override
  String get moderationSettings => 'Moderationseinstellungen';

  @override
  String get slowMode => 'Slow-Modus';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s Wartezeit zwischen Nachrichten';
  }

  @override
  String get selectDuration => 'Dauer wählen';

  @override
  String userMutedFor(String duration) {
    return 'Nutzer wurde für $duration stummgeschaltet';
  }

  @override
  String get myProfile => 'Mein Profil';

  @override
  String get promoteToAdmin => 'Zum Admin machen';

  @override
  String get demoteAdmin => 'Admin-Rechte entziehen';

  @override
  String get muteUser => 'Stummschalten';

  @override
  String get kick => 'Rauswerfen';

  @override
  String get ban => 'Bannen';

  @override
  String get unpinMessage => 'Anpinnung aufheben';

  @override
  String get pinMessage => 'Nachricht anpinnen';

  @override
  String welcomeToRoom(String roomName) {
    return 'Willkommen im Raum # $roomName!';
  }

  @override
  String get startConversation => 'Beginne das Gespräch.';

  @override
  String get typeToSearch => 'Tippen zum Suchen';

  @override
  String noResultsFor(String query) {
    return 'Keine Ergebnisse für \"$query\"';
  }

  @override
  String get changePassword => 'Passwort ändern';

  @override
  String get oldPassword => 'Altes Passwort';

  @override
  String get newPassword => 'Neues Passwort';

  @override
  String get passwordRequired => 'Passwort erforderlich';

  @override
  String get incorrectPassword => 'Falsches Passwort';

  @override
  String get passwordUpdated => 'Passwort erfolgreich aktualisiert';

  @override
  String enterRoomPassword(String roomName) {
    return 'Passwort für #$roomName eingeben';
  }

  @override
  String get textChannels => 'TEXTKANÄLE';

  @override
  String get createTextChannel => 'Textkanal erstellen';

  @override
  String get textChannel => 'Textkanal';

  @override
  String get lockedChannel => 'Gesperrter Kanal (Passwortgeschützt)';

  @override
  String get editChannel => 'Kanal bearbeiten';

  @override
  String get channelDescription => 'Kanalbeschreibung';

  @override
  String get members => 'MITGLIEDER';

  @override
  String get online => 'ONLINE';

  @override
  String get offline => 'OFFLINE';

  @override
  String get owner => 'Besitzer';

  @override
  String get admin => 'Admin';

  @override
  String slowModeDesc(int seconds) {
    return 'Mitglieder können alle $seconds Sekunden eine Nachricht senden.';
  }

  @override
  String get channelCreated => 'Kanal erfolgreich erstellt';

  @override
  String get channelDeleted => 'Kanal gelöscht';

  @override
  String get deleteChannelConfirm =>
      'Bist du sicher, dass du diesen Kanal löschen möchtest? Das kann nicht rückgängig gemacht werden.';

  @override
  String get leaveChannelConfirm =>
      'Bist du sicher, dass du diesen Kanal verlassen möchtest?';

  @override
  String get messagePinned => 'Nachricht angepinnt';

  @override
  String get messageUnpinned => 'Anpinnung aufgehoben';

  @override
  String get searchChannels => 'Kanal suchen';

  @override
  String get searchMembers => 'Mitglied suchen';

  @override
  String get noMembers => 'Kein Mitglied gefunden';

  @override
  String get gallery => 'Galerie';

  @override
  String get copyText => 'Text kopieren';

  @override
  String get readingListCreated => 'Leseliste erstellt';

  @override
  String get readingListDeleted => 'Leseliste gelöscht';

  @override
  String get addToReadingList => 'Zur Leseliste hinzufügen';

  @override
  String get createReadingList => 'Leseliste erstellen';

  @override
  String get publicList => 'Öffentlich';

  @override
  String get privateList => 'Private Liste';

  @override
  String get emptyReadingList => 'Diese Leseliste ist leer';

  @override
  String get join => 'Beitreten';

  @override
  String get required => 'Erforderlich';

  @override
  String get closeSearch => 'Suche schließen';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Schau dir meine Leseliste \'$listName\' in der Codex-App an! Sie enthält $count tolle Geschichten.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Meine Codex Leseliste: $listName';
  }

  @override
  String get noReadingListsCreated => 'Du hast noch keine Liste erstellt.';

  @override
  String get noPublicReadingLists =>
      'Dieser Nutzer hat keine öffentlichen Leselisten.';

  @override
  String get untitledCollection => 'Unbenannte Kollektion';

  @override
  String get shareList => 'Liste teilen';

  @override
  String get addMembers => 'Mitglieder hinzufügen';

  @override
  String get broadcastChannel => 'Ankündigung (Nur Admins)';

  @override
  String get broadcastRoom => 'Ankündigungsraum';

  @override
  String get onlyAdminsCanPostInRoom =>
      'In diesem Raum können nur Administratoren posten.';

  @override
  String get roomCapacity => 'Raumkapazität';

  @override
  String get unlimited => 'Unbegrenzt';

  @override
  String usersCount(int count) {
    return '$count Personen';
  }

  @override
  String get roomFull => 'Raum voll';

  @override
  String get joinRoom => 'Raum beitreten';

  @override
  String chapterAge(String age) {
    return '$age. Kapitel';
  }

  @override
  String get synopsis => 'Klappentext';

  @override
  String get nextBook => 'Nächstes Buch';

  @override
  String get currentlyReading => 'Liest gerade';

  @override
  String get editorsChoiceAction => 'Empfehlung der Redaktion';

  @override
  String matchScore(int score) {
    return '$score% Übereinstimmung';
  }

  @override
  String get nearby => 'In der Nähe';

  @override
  String get editMatchProfile => 'Matching-Profil bearbeiten';

  @override
  String get photosMax5 => 'Fotos (Max 5)';

  @override
  String get booksReadCount => 'Anzahl gelesener Bücher';

  @override
  String get favoriteBook => 'Dein Lieblingsbuch';

  @override
  String get top10Books => 'Top 10 Bücherliste';

  @override
  String get bookLabel => 'Buch';

  @override
  String get favGenresMax5 => 'Lieblingsgenres (Max 5)';

  @override
  String get max5GenresError => 'Du kannst maximal 5 Genres wählen';

  @override
  String get matchBio => 'Matching-Biografie';

  @override
  String get matchBioHint =>
      'Was du hier schreibst, wird auf deiner Matching-Karte angezeigt...';

  @override
  String get uploadAtLeastOnePhoto => 'Du musst mindestens 1 Foto hochladen';

  @override
  String get profileSavedSuccess => 'Profil erfolgreich gespeichert';

  @override
  String get favoriteBooks => 'Lieblingsbücher';

  @override
  String get removeAdsDescription =>
      'Hole dir die Premium-Version, um Werbung zu entfernen!';

  @override
  String get premiumCTA => 'Jetzt ansehen';

  @override
  String get reasonSameFavBook => 'Ihr habt dasselbe Lieblingsbuch! 📖';

  @override
  String reasonCommonBooks(String books) {
    return 'Gemeinsame Bücher: $books';
  }

  @override
  String reasonCommonGenres(String genres) {
    return 'Gemeinsame Genres: $genres';
  }

  @override
  String get reasonReadingSameBook => 'Liest dasselbe Buch 📖';

  @override
  String get reasonNewDiscovery => 'Jemand Neuen entdecken 👋';

  @override
  String matchScoreCommon(String common) {
    return 'Gemeinsam: $common';
  }

  @override
  String get initialMatchMessage => 'Ein neues Match! Sag Hallo 👋';

  @override
  String get legalDisclosureTitle =>
      'Rechtliche Informationen und Haftungsausschluss';

  @override
  String get legalHeaderWarning =>
      'Bitte lesen Sie diese rechtlichen Informationen sorgfältig, bevor Sie die Codex-Plattform nutzen. Stellen Sie sicher, dass Sie alle Ihre Rechte und Pflichten verstehen, bevor Sie Monetarisierungs-, Geschenk-, Kauf- und Abonnement-Aktivitäten auf der Plattform durchführen.';

  @override
  String get legalTableOfContents => 'Inhaltsverzeichnis';

  @override
  String get legalEarningMechTitle => 'Verdienstmechanismus';

  @override
  String get legalEarningMechContent =>
      '1. VERDIENSTMODELL FÜR AUTOREN\n\nAls Autor auf der Codex-Plattform können Sie auf folgende Weise Einnahmen erzielen:\n\n• Gesperrte Kapitel: Sie können bestimmte Kapitel Ihrer Geschichte als Premium-Inhalte markieren. Leser zahlen Coins, um diese Kapitel zu lesen.\n\n• Trinkgelder/Geschenke: Leser können Ihnen direkt Coins senden, wenn ihnen Ihre Geschichte gefällt.\n\n• Abonnement-Einnahmen: Codex-Abonnenten-Autoren genießen besondere Vorteile und erhalten einen höheren Anteil an den Einnahmen.\n\n2. WICHTIGE HINWEISE\n\n• Ihre Einnahmen werden nach Abzug der Plattform-Provision berechnet.\n• Es gibt einen Mindestabhebungsbetrag (siehe Einstellungen).\n• Auszahlungsanfragen werden innerhalb von 7-14 Werktagen bearbeitet.\n• Die Genehmigung der Plattformverwaltung kann erforderlich sein.\n\n3. RECHTLICHE VERANTWORTUNG\n\n• Sie sind für Ihre erzielten Einnahmen selbst verantwortlich.\n• Sie müssen Ihre steuerlichen Pflichten erfüllen.\n• Codex dient nur als Vermittlungsplattform.';

  @override
  String get legalGiftSystemTitle => 'Geschenk- und Trinkgeldsystem';

  @override
  String get legalGiftSystemContent =>
      '1. WIE DAS GESCHENKSYSTEM FUNKTIONIERT\n\nLeser können ihre Lieblingsautoren durch das Senden von Coins unterstützen:\n\n• Mindestens 1 Coin kann gesendet werden.\n• Es gibt keine maximale Geschenkmenge.\n• Gesendete Geschenke sind NICHT ERSTATTUNGSFÄHIG.\n\n2. FÜR AUTOREN\n\n• 30% Plattform-Provision wird von Geschenken abgezogen.\n• Der verbleibende Betrag wird Ihrer Brieftasche gutgeschrieben.\n• Sie können eine Auszahlung von Ihrer Brieftasche veranlassen.\n\n3. FÜR LESER\n\n• Coin-Rückerstattungen KÖNNEN NICHT nach dem Senden eines Geschenks erfolgen.\n• Wenn Sie ein Geschenk an die falsche Person senden, ist die Plattform nicht verantwortlich.\n• Geschenktransaktionen werden sofort verarbeitet.\n\n4. PLATTFORM-VERANTWORTUNG\n\n• Codex fungiert nur als Vermittler bei Geschenktransaktionen zwischen Nutzern.\n• Wenden Sie sich an das Support-Team, wenn nach dem Senden eines Geschenks ein technischer Fehler auftritt.\n• Die Plattform garantiert unter keinen Umständen Geschenk-Rückerstattungen.';

  @override
  String get legalLockedContentTitle => 'Gesperrte Inhalte und Kaufrichtlinie';

  @override
  String get legalLockedContentContent =>
      '1. WAS SIND GESPERRTE INHALTE?\n\nAutoren können bestimmte Kapitel ihrer Geschichten als \'Codex Original\' markieren. Diese Kapitel:\n\n• Erfordern, dass Leser Coins zahlen, um sie freizuschalten.\n• Kosten in der Regel 5 Coins pro Kapitel (Autor kann anpassen).\n• Sind nach der Freischaltung dauerhaft zugänglich.\n\n2. KAUFREGELN\n\n• Gesperrte Kapitel KÖNNEN NACH DEM KAUF NICHT ERSTATTET WERDEN.\n• Sie haben unbegrenzten Zugriff auf den Inhalt.\n• Wenden Sie sich an das Support-Team, wenn technische Probleme auftreten.\n\n3. COIN-VERWENDUNG\n\n• Die Kauftransaktion wird sofort von Ihrem Coin-Guthaben abgezogen.\n• Die Transaktion wird nicht abgeschlossen, wenn das Guthaben nicht ausreicht.\n• Sie können den Store-Bereich nutzen, um Coins zu kaufen.\n\n4. INHALTSQUALITÄT UND VERANTWORTUNG\n\n• Codex ist NICHT VERANTWORTLICH für die Qualität von Autoren erstellter Inhalte.\n• Sie können Inhaltsbeschwerden beim Support-Team melden.\n• Die Plattform behält sich das Recht vor, unangemessene Inhalte zu entfernen.';

  @override
  String get legalSubscriptionTitle => 'Abonnement- und Coin-System';

  @override
  String get legalSubscriptionContent =>
      '1. CODEX COIN-SYSTEM\n\nCoin ist die virtuelle Währung der Codex-Plattform:\n\n• Wird mit echtem Geld gekauft.\n• Wird verwendet, um gesperrte Inhalte freizuschalten.\n• Wird verwendet, um Trinkgelder an Autoren zu senden.\n• Coin-Käufe sind NICHT ERSTATTUNGSFÄHIG.\n\n2. COINS KAUFEN\n\n• Wird über Google Play Store oder App Store gekauft.\n• Mobilzahlung, Kreditkarte oder andere Zahlungsmethoden können verwendet werden.\n• Gekaufte Coins werden sofort auf Ihr Konto geladen.\n\n3. ABONNEMENTSYSTEM (FÜR AUTOREN)\n\nAutoren können sich als \'Codex-Abonnenten-Autor\' bewerben:\n\n• Die Genehmigung der Plattformverwaltung ist erforderlich.\n• Abonnenten-Autoren profitieren von niedrigeren Provisionssätzen.\n• Bietet spezielle Abzeichen und Sichtbarkeitsvorteile.\n\n4. WICHTIGE WARNUNGEN\n\n• Coins KÖNNEN NICHT in echtes Geld UMGEWANDELT werden (nur Autoreneinnahmen können ausgezahlt werden).\n• Wenn Sie Ihr Konto löschen, wird ungenutztes Coin-Guthaben NICHT ERSTATTET.\n• Ihr Coin-Guthaben hat kein Ablaufdatum.';

  @override
  String get legalCommissionTitle => 'Plattform-Provision';

  @override
  String get legalCommissionContent =>
      '1. PROVISIONSSÄTZE\n\nDie Codex-Plattform erhebt Provisionen von folgenden Transaktionen:\n\n• Von gesperrten Kapitelverkäufen: 30%\n• Von Trinkgeld-/Geschenkeinnahmen: 30%\n• Diese Sätze können sich ändern (Nutzer werden im Voraus benachrichtigt).\n\n2. PROVISIONSBERECHNUNG\n\nBeispiel:\n• Ein Leser sendet 10 Coins als Trinkgeld.\n• Plattform-Provision: 3 Coins (30%)\n• Gutgeschrieben auf Autoren-Brieftasche: 7 Coins\n\n3. WARUM WIRD PROVISION BERECHNET?\n\n• Serverkosten\n• Anwendungsentwicklung und -wartung\n• Zahlungsabwicklungsgebühren\n• Kundensupport und Moderation\n• Sicherheit und Datenschutz\n\n4. ABONNEMENT-VORTEILE\n\nProvisionssätze sind für Codex-Abonnenten-Autoren niedriger:\n\n• Standard-Provision: 30%\n• Abonnenten-Autoren-Provision: 20% (kann nach Bewerbung festgelegt werden)\n\n5. TRANSPARENZ\n\n• Sie können Provisionsdetails von Ihrem Brieftaschen-Bildschirm aus einsehen.\n• Der Nettoverdienst wird für jede Transaktion angezeigt.';

  @override
  String get legalDisclaimerTitle => 'Haftungsausschluss';

  @override
  String get legalDisclaimerContent =>
      '1. PLATTFORM-VERANTWORTUNG\n\nDie Codex-Plattform:\n\n• Fungiert nur als VERMITTLUNGSPLATTFORM zwischen Nutzern.\n• Ist NICHT VERANTWORTLICH für von Nutzern produzierte Inhalte.\n• Stellt nur technische Infrastruktur für finanzielle Transaktionen zwischen Nutzern bereit.\n\n2. INHALTSVERANTWORTUNG\n\n• Autoren erklären, dass sie die Urheberrechte an den von ihnen produzierten Inhalten besitzen.\n• Codex ist NICHT VERANTWORTLICH für urheberrechtsverletzende Inhalte.\n• Gemeldete Inhalte werden überprüft und bei Bedarf entfernt.\n\n3. ZAHLUNGS- UND FINANZIELLE VERANTWORTUNG\n\n• Die Plattform nutzt Drittanbieterdienste für Zahlungstransaktionen (Google Play, App Store).\n• Die Geschäftsbedingungen dieser Dienste gelten.\n• Codex ist nicht verantwortlich für technische Fehler während Zahlungstransaktionen (bietet aber Support).\n\n4. DIENSTUNTERBRECHUNGEN\n\n• Die Plattform kann aufgrund von Wartungsarbeiten oder Notfällen vorübergehend außer Betrieb sein.\n• Nutzer werden wenn möglich im Voraus benachrichtigt.\n• Die Plattform ist nicht verantwortlich für Verluste aufgrund von Dienstunterbrechungen.\n\n5. NUTZERVERANTWORTUNG\n\n• SIE sind für Ihre Kontosicherheit verantwortlich.\n• Teilen Sie Ihr Passwort mit niemandem.\n• Wenden Sie sich sofort an das Support-Team bei unbefugtem Zugriff.\n\n6. RECHTLICHE WARNUNGEN\n\n• Die Nutzung der Plattform erfolgt vollständig auf eigenes Risiko.\n• Codex gibt keine Garantien (Servicegarantie, Verdienstgarantie usw.).\n• Die Plattform behält sich das Recht vor, gesetzlich erforderliche Änderungen vorzunehmen.';

  @override
  String get legalTaxTitle => 'Steuerverantwortung';

  @override
  String get legalTaxContent =>
      '1. NUTZER-STEUERVERANTWORTUNG\n\n⚠️ WICHTIG: Die Steuerverantwortung für ALLE EINKÜNFTE, die Sie über die Codex-Plattform erzielen, liegt bei IHNEN.\n\n• Die Plattform reicht KEINE Steuererklärungen in Ihrem Namen ein.\n• Sie MÜSSEN Ihre Einkünfte gemäß Ihrer lokalen Steuergesetzgebung erklären.\n• Codex bietet KEINE Steuerberatungsdienste an.\n\n2. EINKOMMENSDOKUMENTE\n\n• Sie können Ihren Transaktionsverlauf von Ihrem Brieftaschen-Bildschirm herunterladen.\n• Diese Dokumente können für Ihre Steuererklärung verwendet werden.\n• Wenden Sie sich an das Support-Team für detailliertere Dokumentenanfragen.\n\n3. INTERNATIONALE NUTZER\n\n• Sie sind verpflichtet, die Steuergesetze Ihres Landes einzuhalten.\n• Codex ist NICHT VERANTWORTLICH für internationale Steuervorschriften.\n• Möglicherweise müssen Sie Steuern gemäß den Gesetzen des Landes zahlen, in dem Sie Einkünfte erzielen.\n\n4. STEUERPFLICHT\n\n• Möglicherweise müssen Sie steuerpflichtig werden, wenn Sie eine bestimmte Einkommensschwelle überschreiten.\n• Wir empfehlen, Ihr örtliches Finanzamt oder einen Steuerberater zu diesem Thema zu konsultieren.\n\n5. PLATTFORMAUFZEICHNUNGEN\n\n• Codex kann bei gesetzlicher Verpflichtung Informationen mit Steuerbehörden teilen.\n• Alle Ihre Transaktionen werden aufgezeichnet.\n• Transparente und rechtmäßige Transaktionen werden dringend empfohlen.\n\n6. EMPFEHLUNGEN\n\n• Führen Sie regelmäßig Einnahmen-Ausgaben-Aufzeichnungen.\n• Verfolgen Sie Ihre Einnahmen auf einem separaten Konto.\n• Holen Sie sich professionelle Unterstützung in Steuerfragen.\n• Erfüllen Sie Ihre gesetzlichen Verpflichtungen rechtzeitig.';

  @override
  String get legalRefundTitle => 'Rückerstattungsrichtlinie';

  @override
  String get legalRefundContent =>
      '1. ALLGEMEINE RÜCKERSTATTUNGSRICHTLINIE\n\n⚠️ SEHR WICHTIG: COINS und digitale Inhalte, die auf der Codex-Plattform gekauft wurden, sind NICHT ERSTATTUNGSFÄHIG.\n\nGründe:\n• Sofortige Lieferung digitaler Inhalte\n• Konsumierte Inhalte können nicht zurückgegeben werden\n• Betriebliche Nachhaltigkeit der Plattform\n\n2. NICHT ERSTATTUNGSFÄHIGE PRODUKTE\n\n• Gekaufte Coin-Pakete\n• Freigeschaltete Story-Kapitel\n• Gesendete Trinkgelder/Geschenke\n• Genutzte Premium-Funktionen\n\n3. AUSNAHMEFÄLLE\n\nSie können nur in folgenden Situationen eine Rückerstattung beantragen:\n\n• Bei doppelter Zahlung aufgrund eines technischen Fehlers\n• Wenn die Kauftransaktion abgeschlossen, aber der Inhalt nicht geliefert wurde\n• Bei unbefugter Transaktion von Ihrem Konto aufgrund unbefugten Zugriffs\n\n4. RÜCKERSTATTUNGSANFRAGE-PROZESS\n\nWenn Sie eine außergewöhnliche Situation haben:\n\n• Wenden Sie sich an das Support-Team\n• Geben Sie Transaktionsdetails an (Datum, Betrag, Transaktions-ID)\n• Senden Sie Screenshots und Nachweise\n• Antwort innerhalb von 7-14 Werktagen\n\n5. APP STORE / GOOGLE PLAY RÜCKERSTATTUNGEN\n\n• Rückerstattungsanfragen für Coin-Käufe müssen an den jeweiligen Store (App Store oder Google Play) gerichtet werden.\n• Codex unterliegt den Rückerstattungsrichtlinien dieser Stores.\n• Store-Richtlinien können variieren.\n\n6. UNSERE WARNUNG\n\nVor dem Kauf:\n• Überprüfen Sie sorgfältig, was Sie kaufen\n• Bestätigen Sie Coin-Menge und Preis\n• Denken Sie daran, dass keine Rückerstattungen möglich sind\n• Wenden Sie sich zuerst an das Support-Team, wenn Sie Fragen haben';

  @override
  String get legalUserRightsTitle => 'Nutzerrechte und Datenschutz';

  @override
  String get legalUserRightsContent =>
      '1. KVKK UND DATENSCHUTZ\n\nCodex schützt Nutzerdaten gemäß KVKK (Gesetz zum Schutz personenbezogener Daten) und DSGVO (Europäische Datenschutz-Grundverordnung).\n\n• Ihre persönlichen Daten sind verschlüsselt\n• Werden nicht ohne Erlaubnis an Dritte weitergegeben\n• Auf sicheren Servern gespeichert\n\n2. NUTZERRECHTE\n\nIhre Rechte als Nutzer:\n\n• Recht auf Zugriff auf Ihre Daten\n• Recht auf Berichtigung von Daten\n• Recht auf Löschung von Daten (\\\"Recht auf Vergessenwerden\\\")\n• Recht auf Datenübertragbarkeit\n• Recht auf Widerspruch gegen automatisierte Entscheidungsprozesse\n\n3. DATENERFASSUNG UND -NUTZUNG\n\nCodex erfasst folgende Daten:\n\n• Kontoinformationen (E-Mail, Benutzername)\n• Profilinformationen (Biografie, Foto)\n• Nutzungsdaten (Lesegewohnheiten, Likes)\n• Transaktionsverlauf (Käufe, Einnahmen)\n\nDiese Daten werden verwendet für:\n• Servicebereitstellung und -verbesserung\n• Personalisiertes Empfehlungssystem\n• Sicherheit und Betrugsprävention\n• Erfüllung gesetzlicher Verpflichtungen\n\n4. COOKIES\n\n• Die Plattform verwendet Cookies zur Verbesserung der Nutzererfahrung\n• Wesentliche Cookies: Erforderlich für Anwendungsfunktionalität\n• Analyse-Cookies: Verwendet für Nutzungsstatistiken\n• Sie können Cookie-Präferenzen in den Einstellungen verwalten\n\n5. KONTOLÖSCHUNG\n\nSie können Ihr Konto jederzeit löschen:\n\n• Verwenden Sie Einstellungen > Konto löschen\n• Wiederherstellung innerhalb von 30 Tagen möglich\n• ALLE Ihre Daten werden nach 30 Tagen DAUERHAFT gelöscht\n• Ungenutztes Coin-Guthaben wird NICHT ERSTATTET\n\n6. DATENSICHERHEIT\n\nCodex schützt Ihre Daten durch:\n\n• Verwendung von SSL/TLS-Verschlüsselung\n• Durchführung regelmäßiger Sicherheitsaudits\n• Überwachung und Blockierung unbefugten Zugriffs\n• Regelmäßige Anwendung von Sicherheitsupdates\n\n7. KONTAKTIEREN SIE UNS FÜR SUPPORT\n\nFür Fragen zum Datenschutz oder Ihren Nutzerrechten:\n• In-App-Support-System\n• E-Mail: support@codexapp.com\n• Für Datenschutzrichtlinie: Einstellungen > Datenschutzrichtlinie\n\n8. RICHTLINIENÄNDERUNGEN\n\n• Codex behält sich das Recht vor, diese rechtlichen Informationen zu aktualisieren\n• Nutzer werden über wesentliche Änderungen benachrichtigt\n• Regelmäßige Überprüfung dieser Seite wird empfohlen';

  @override
  String get legalFooterText =>
      'Diese rechtlichen Informationen erläutern Ihre und die Rechte und Pflichten der Plattform bei der Nutzung der Codex-Plattform. Wenn Sie Fragen oder Bedenken haben, wenden Sie sich bitte an unser Support-Team.';

  @override
  String get legalLastUpdated => 'Letzte Aktualisierung: Februar 2026';

  @override
  String get legalAndDisclaimer => 'Rechtliches und Haftungsausschluss';

  @override
  String get noBioYet => 'Noch keine Biografie hinzugefügt.';

  @override
  String get currentPassword => 'Aktuelles Passwort';

  @override
  String get wrongPassword => 'Das aktuelle Passwort ist falsch.';

  @override
  String get likedYourPost => 'Dein Beitrag hat mir gefallen';

  @override
  String get commentedOnYourPost => 'habe deinen Beitrag kommentiert';

  @override
  String get repliedToYourLine => 'habe auf deine Zeile geantwortet';

  @override
  String get sentYouAGift => 'habe dir ein Geschenk geschickt';

  @override
  String get repostedYourPost => 'habe deinen Beitrag erneut gepostet';

  @override
  String get repliedToYourPost => 'habe auf deinen Beitrag geantwortet';

  @override
  String get mentionedYou => 'habe dich erwähnt';

  @override
  String get publishedANewStory => 'hat eine neue Geschichte veröffentlicht';

  @override
  String get publishedANewChapter => 'ein neues Kapitel veröffentlicht';

  @override
  String get codexChatTitle => 'Mit Codex sprechen';

  @override
  String get codexChatSubtitle => 'Chatte mit Charakteren';

  @override
  String get codexChatBadge => 'KI';

  @override
  String get codexPreparing => 'Codex wird vorbereitet...';

  @override
  String get codexActivate => 'Codex aktivieren';

  @override
  String get codexLoadingInfo =>
      'Codex-Engine wird geladen. Dies geschieht nur einmal.';

  @override
  String get codexFirstTimeInfo =>
      'Ich muss die Codex-Engine auf dein Handy herunterladen (~2,5 GB), um mit Charakteren zu chatten. Sie wird einmal geladen und funktioniert dann komplett offline.';

  @override
  String get stopDownload => 'Download stoppen';

  @override
  String get codexOfflineSupport =>
      'Kein Internet nach dem Download erforderlich';

  @override
  String get poweredByCodex => 'Unterstützt von Codex';

  @override
  String get aboutCodex => 'Über Codex';

  @override
  String get codexDescription =>
      'Codex ist eine proprietäre KI-Engine, die speziell für Codex Story entwickelt wurde. Alle Prozesse finden direkt auf deinem Gerät statt.';

  @override
  String get codexLabelEngine => '🚀 Motor';

  @override
  String get codexLabelPrivacy => '🔒 Datenschutz';

  @override
  String get codexLabelInternet => '🌐 Internet';

  @override
  String get codexLabelChat => '💬 Chatten';

  @override
  String get codexStatusUnlimitedChat => 'Unbegrenzte Nachrichten';

  @override
  String get codexStatusPrivacyInfo => 'Daten verlassen das Gerät nie';

  @override
  String get codexStatusNoInternet =>
      'Nicht erforderlich (Vollständig offline)';

  @override
  String get codexStatusCheckingDevice => 'Gerät wird überprüft...';

  @override
  String get codexStatusCheckingModel => 'Modelldatei wird überprüft...';

  @override
  String get codexStatusLoadingContext =>
      'Kapitel und Charakterkontext werden geladen...';

  @override
  String get codexStatusStartingSession =>
      'Charakter-Sitzung wird gestartet...';

  @override
  String get codexToChatWith => 'um mit zu chatten';

  @override
  String codexChatHint(String characterName) {
    return 'Sprich mit $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'Modelldatei nicht gefunden. Bitte zuerst herunterladen.';

  @override
  String get storyWorldTitle => 'Story-Welt';

  @override
  String get charactersTab => 'Charaktere';

  @override
  String get glossaryTab => 'Glossar';

  @override
  String get timelineTab => 'Zeitleiste';

  @override
  String get factionsTab => 'Fraktionen';

  @override
  String get worldMapTab => 'Weltkarte';

  @override
  String get relationMapTab => 'Beziehungskarte';

  @override
  String get factionName => 'Fraktionsname';

  @override
  String get factionMotto => 'Motto';

  @override
  String get factionMottoHint => 'Bsp.: Einheit ist Stärke...';

  @override
  String get factionDescription => 'Beschreibung';

  @override
  String get factionColor => 'Farbe';

  @override
  String get factionMembers => 'Mitglieder';

  @override
  String get addFaction => 'Fraktion hinzufügen';

  @override
  String get editFaction => 'Fraktion bearbeiten';

  @override
  String get noFactionsYet => 'Noch keine Fraktionen hinzugefügt.';

  @override
  String get selectMembers => 'Wählen Sie Mitglieder aus';

  @override
  String memberCount(int count) {
    return '$count-Mitglieder';
  }

  @override
  String get addRelation => 'Beziehung hinzufügen';

  @override
  String get editRelation => 'Beziehung bearbeiten';

  @override
  String get relationType => 'Typ';

  @override
  String get relationRomantic => '❤️ Romantisch';

  @override
  String get relationEnemy => '⚔️ Feind';

  @override
  String get relationFamily => '👨‍👩‍👧 Familie';

  @override
  String get relationAlly => '🤝 Verbündeter';

  @override
  String get relationRival => '🔥 Rivale';

  @override
  String get relationMentor => '🎓 Mentor';

  @override
  String get relationBetrayal => '💔 Verrat';

  @override
  String get relationServant => '🛡️ Diener';

  @override
  String get relationPolitical => '🏛️ Politisch';

  @override
  String get relationMysterious => '❓ Geheimnisvoll';

  @override
  String get relationDescription => 'Beschreibung';

  @override
  String get relationStrength => 'Beziehungsstärke';

  @override
  String get relationDirection => 'Richtung';

  @override
  String get oneWay => 'Ein Weg';

  @override
  String get twoWay => 'Zwei Wege';

  @override
  String get showAll => 'Alle';

  @override
  String get connections => 'Verbindungen';

  @override
  String get noRelationsYet =>
      'Es wurden noch keine Charakterbeziehungen hinzugefügt.';

  @override
  String get selectCharacter => 'Wählen Sie Charakter aus';

  @override
  String get fromCharacter => 'Aus';

  @override
  String get toCharacter => 'Zu';

  @override
  String get characterStatus => 'Status';

  @override
  String get statusAlive => 'Lebendig';

  @override
  String get statusDead => 'Tot';

  @override
  String get statusMissing => 'Fehlen';

  @override
  String get statusUnknown => 'Unbekannt';

  @override
  String get firstAppearance => 'Erster Auftritt';

  @override
  String get firstAppearanceHint => 'Beispiel: Kapitel 3';

  @override
  String get personalityTraits => 'Persönlichkeitsmerkmale';

  @override
  String get addTrait => 'Eigenschaft hinzufügen';

  @override
  String get traitName => 'Merkmalsname';

  @override
  String get traitNameHint => 'Beispiel: Mut';

  @override
  String get traitValue => 'Wert (1-10)';

  @override
  String get characterGallery => 'Charaktergalerie';

  @override
  String get addImage => 'Bild hinzufügen';

  @override
  String get characterProfile => 'Charakterprofil';

  @override
  String get worldMap => 'Weltkarte';

  @override
  String get uploadMap => 'Karte hochladen';

  @override
  String get addPin => 'Pin hinzufügen';

  @override
  String get editPin => 'Pin bearbeiten';

  @override
  String get pinTitle => 'Standortname';

  @override
  String get pinDescription => 'Standortbeschreibung';

  @override
  String get noPinsYet => 'Es wurden noch keine Pins hinzugefügt.';

  @override
  String get noMapYet => 'Noch keine Weltkarte hochgeladen.';

  @override
  String get tapToAddPin =>
      'Tippen Sie auf die Karte, um eine Stecknadel hinzuzufügen';

  @override
  String get authorControls => 'Autorenkontrollen';

  @override
  String get visibilitySettings => 'Sichtbarkeitseinstellungen';

  @override
  String get hideItem => 'Verstecken';

  @override
  String get showItem => 'Zeigen';

  @override
  String get spoilerProtection => 'Spoilerschutz';

  @override
  String get visibleAfterChapter => 'Sichtbar nach Kapitel';

  @override
  String get worldStats => 'Weltstatistiken';

  @override
  String get hiddenItems => 'Versteckte Gegenstände';

  @override
  String get visibleItems => 'Sichtbare Elemente';

  @override
  String get exploreWorld => 'Entdecken Sie die Welt';

  @override
  String get worldBuilding => 'Weltaufbau';

  @override
  String get noContentYet => 'Es wurden noch keine Inhalte hinzugefügt.';

  @override
  String get writeToCreateStory =>
      'Schreiben Sie, um eine Geschichte zu erschaffen';

  @override
  String get recordToCreateStory =>
      'Nehmen Sie auf, um eine Geschichte zu erstellen';

  @override
  String get voiceNoteManagementDesc =>
      'Ihrer Geschichte ist eine Sprachnotiz beigefügt. Was möchten Sie tun?';

  @override
  String get draftAutoLoaded => 'Entwurf wird automatisch geladen';

  @override
  String get draftFound => 'Entwurf gefunden';

  @override
  String get draftRestoreQuestion =>
      'Sie haben einen nicht gespeicherten Entwurf. Möchten Sie es laden?';

  @override
  String get noDelete => 'Nein, löschen';

  @override
  String get yesLoad => 'Ja, laden';

  @override
  String get selectHint => 'Wählen...';

  @override
  String get currentMembers => 'Aktuelle Mitglieder';

  @override
  String get charactersCount => 'count Zeichen';

  @override
  String get wordCountLabel => 'count Wörter';

  @override
  String get overview => 'Überblick';

  @override
  String get analytics => 'Analytik';

  @override
  String get quickLook => 'Kurzer Blick';

  @override
  String get likesNoun => 'Gefällt mir';

  @override
  String get commentsNoun => 'Kommentare';

  @override
  String get libraryNoun => 'Bibliothek';

  @override
  String get authorNoteTab => 'Anmerkung des Autors';

  @override
  String get storyTip => 'Story-Tipp';

  @override
  String get dashboardAuthorNoteDesc =>
      'Stellen Sie sicher, dass Ihr Titelbild von hoher Qualität ist. Leser klicken 40 % häufiger auf attraktive Cover.';

  @override
  String get formatInteractive => 'Interaktive Geschichte';

  @override
  String get formatStandard => 'Standard';

  @override
  String get interactiveStoryDesc =>
      'Erstellen Sie eine interaktive Fiktion mit verzweigten Pfaden und unterschiedlichen Enden, basierend auf den Entscheidungen des Lesers.';

  @override
  String get standardStoryDesc =>
      'Traditionelles lineares Leseerlebnis, Kapitel für Kapitel geschrieben.';

  @override
  String get nodes => 'Knoten';

  @override
  String get roadmap => 'Roadmap';

  @override
  String get howToWriteInteractive =>
      'Wie schreibe ich eine interaktive Geschichte?';

  @override
  String get howToWriteStep1Title => 'Startknoten erstellen';

  @override
  String get howToWriteStep1Desc =>
      'Der erste Knoten, den Sie hinzufügen, wird zum Einstiegspunkt der Story.';

  @override
  String get howToWriteStep2Title => 'Schreiben Sie einen Story-Text';

  @override
  String get howToWriteStep2Desc =>
      'Schreiben Sie die Absätze, die der Leser innerhalb des Knotens sehen wird.';

  @override
  String get howToWriteStep3Title => 'Entscheidungsoptionen hinzufügen';

  @override
  String get howToWriteStep3Desc =>
      'Fügen Sie für den Leser Schaltflächen wie „Nach links“ oder „Nach rechts“ hinzu.';

  @override
  String get howToWriteStep4Title => 'Verknüpfen Sie Knoten miteinander';

  @override
  String get howToWriteStep4Desc =>
      'Wählen Sie aus, zu welchem ​​Knoten jede Entscheidung führt.';

  @override
  String get howToWriteStep5Title => 'Endpunkte festlegen';

  @override
  String get howToWriteStep5Desc =>
      'Markieren Sie Knoten, an denen die Geschichte endet, als „Endpunkt“.';

  @override
  String get gotItClose => 'Verstanden, nah dran';

  @override
  String get totalNodes => 'Gesamtzahl der Knoten';

  @override
  String get endPoints => 'Endpunkte';

  @override
  String get noChoiceNodes => 'Keine Wahlmöglichkeiten';

  @override
  String get unlinkedOptions => 'Nicht verknüpft';

  @override
  String get fullyLinked => 'Vollständig verlinkt';

  @override
  String get missingLink => 'Fehlender Link';

  @override
  String get noOptions => 'Keine Optionen';

  @override
  String get endNode => 'Endknoten';

  @override
  String get unlinked => 'Nicht verknüpft';

  @override
  String get notSet => 'Nicht festgelegt';

  @override
  String nodeOptions(int count) {
    return 'Optionen: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Sind Sie sicher, dass Sie diesen Knoten und seine verknüpften Optionen löschen möchten?';

  @override
  String get treeStartNode => 'Knoten starten';

  @override
  String get treeNormalNode => 'Regulärer Knoten';

  @override
  String get treeEndNode => 'Endknoten';

  @override
  String get treeWarning => 'Fehlt/Fehler';

  @override
  String routeTo(String target) {
    return 'Ziel: $target';
  }

  @override
  String get nodeEditor => 'Knoteneditor';

  @override
  String get addNode => 'Neuen Knoten hinzufügen';

  @override
  String get editNode => 'Knoten bearbeiten';

  @override
  String get nodeTitle => 'Knotentitel';

  @override
  String get nodeContent => 'Story-Inhalt';

  @override
  String get nodeTitleHint => 'Beispiel: Der dunkle Wald';

  @override
  String get nodeContentHint =>
      'Was passiert in diesem Teil der Geschichte? Beschreiben Sie die Szene...';

  @override
  String get nodeIsEnd => 'Ist das ein END-Punkt?';

  @override
  String get nodeIsEndDesc =>
      'Wenn diese Option ausgewählt ist, werden keine Optionen angegeben und die Geschichte endet hier.';

  @override
  String get options => 'Optionen';

  @override
  String get addOption => 'Option hinzufügen';

  @override
  String get optionTextHint => 'Beispiel: Gehen Sie tiefer in den Wald';

  @override
  String get targetNodeNotSet => 'Zielknoten nicht festgelegt';

  @override
  String targetNodeSet(String target) {
    return 'Ziel: $target';
  }

  @override
  String get selectTargetNode => 'Wählen Sie Zielknoten aus';

  @override
  String get nodeStartStart => 'Beginnen Sie von vorne';

  @override
  String nodeTransitions(int count) {
    return 'Schritt $count';
  }

  @override
  String get decisionRequired => 'Entscheidung erforderlich:';

  @override
  String get noOptionForReader =>
      'Für den Leser wurden hier keine Optionen hinzugefügt.';

  @override
  String get optionNotLinked =>
      'Diese Option ist noch mit keinem Knoten verknüpft!';

  @override
  String get storyEnd => 'DAS ENDE';

  @override
  String storyEndSteps(int count) {
    return 'Sie haben dieses Ende in $count-Schritten erreicht!';
  }

  @override
  String get storyEndChoices =>
      'Deine Entscheidungen haben dich zu diesem Ende geführt.';

  @override
  String get playAgainDiff =>
      'Spielen Sie noch einmal mit verschiedenen Optionen';

  @override
  String get badgeInteractive => 'INTERAKTIV';

  @override
  String get badgeDuet => 'DUETT';

  @override
  String get badgeAudioBook => 'HÖRBUCH';

  @override
  String get likeLoginRequired => 'Sie müssen sich anmelden, um zu liken.';

  @override
  String get giftLoginRequired =>
      'Sie müssen sich anmelden, um ein Geschenk zu senden.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Münzen an Autor gesendet! Danke 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Geschenk konnte nicht gesendet werden: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Ein Fehler ist aufgetreten: $error';
  }

  @override
  String get targetNodeNotFound => 'Zielknoten nicht gefunden.';

  @override
  String get noDataFound => 'Keine Daten gefunden.';

  @override
  String get goBack => 'Geh zurück';

  @override
  String welcomeUser(String name) {
    return 'Willkommen, $name';
  }

  @override
  String get writeJourneyReady =>
      'Was können Sie heute auf Ihrer Reise als Autor tun?';

  @override
  String get coAuthors => 'Co-Autoren';

  @override
  String get addCoAuthor => 'Hinzufügen';

  @override
  String get noCoAuthorsYet => 'Noch keine Co-Autoren.';

  @override
  String get searchUserHint => 'Suche mit Benutzername...';

  @override
  String get coAuthorInviteTitle => 'Einladung zum Co-Autor';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName hat Sie als Co-Autor zur Geschichte „$storyTitle“ hinzugefügt!';
  }

  @override
  String get unnamedStory => 'Unbenannte Geschichte';

  @override
  String get anonymousWriter => 'Ein Schriftsteller';

  @override
  String currentlyEditing(String name) {
    return 'Derzeit bearbeitet: $name';
  }

  @override
  String get unnamedCoAuthor => 'Mitverfasser';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Wir empfehlen, für Codex Originals mindestens 3 Kapitel frei zu lassen. Wenn den Lesern die ersten Kapitel gefallen, werden sie den Rest der Geschichte kaufen wollen.';

  @override
  String get swipeUpForNextCody =>
      'Wischen Sie nach oben für das nächste Cody\'s';

  @override
  String get featuresSection => 'MERKMALE';

  @override
  String get codexWrapped => 'Kodex verpackt';

  @override
  String get codexWrappedDesc => 'Ihre jährliche Lesezusammenfassung';

  @override
  String get readingChallenges => 'Leseherausforderungen';

  @override
  String get readingChallengesDesc => 'Legen Sie Ihre Leseziele fest';

  @override
  String get writingStreak => 'Schreibsträhne';

  @override
  String get writingStreakDesc =>
      'Verfolgen Sie Ihre täglichen Schreibgewohnheiten';

  @override
  String get bookClubs => 'Buchclubs';

  @override
  String get bookClubsDesc => 'Gemeinsam lesen und diskutieren';

  @override
  String get writingMarathon => 'Schreibmarathon';

  @override
  String get writingMarathonDesc => 'Veranstaltungen im NaNoWriMo-Stil';

  @override
  String get wrappedLoading => 'Fassen Sie Ihr Jahr zusammen...';

  @override
  String get wrappedNoData => 'Noch nicht genügend Daten';

  @override
  String get wrappedNoDataDesc =>
      'Lesen und schreiben Sie weiter, um Ihren Codex Wrapped freizuschalten!';

  @override
  String get wrappedSwipe => 'Wischen';

  @override
  String wrappedYourYear(int year) {
    return '$year war dein Jahr!';
  }

  @override
  String get wrappedStoriesRead => 'Geschichten gelesen';

  @override
  String get wrappedTopGenre => 'Top-Genre';

  @override
  String get wrappedTopGenreDesc => 'Das Genre, das dein Herz gestohlen hat';

  @override
  String get wrappedReadingTime => 'Gesamtlesezeit';

  @override
  String get wrappedReadingTimeDesc =>
      'Stunden damit verbracht, in Geschichten einzutauchen';

  @override
  String get wrappedWordsRead => 'Wortmarathon';

  @override
  String get wrappedWordsReadDesc => 'Wörter gelesen';

  @override
  String get wrappedWriterSoul => 'Die Seele des Schriftstellers';

  @override
  String get wrappedWriterSoulDesc => 'Worte geschrieben';

  @override
  String wrappedPercentile(int percentile) {
    return 'Du bist in der Spitze $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Unter Codex-Lesern';

  @override
  String get wrappedLongestStreak => 'Längster Streak';

  @override
  String get wrappedLongestStreakDesc =>
      'Aufeinanderfolgende Schreibtage – großartig!';

  @override
  String get quizTitle => 'Welcher Charakter bist du?';

  @override
  String get quizDesc => 'Machen Sie den Persönlichkeitstest!';

  @override
  String get quizYouAre => 'Du bist...';

  @override
  String quizShareText(String name) {
    return 'Ich habe $name! Welcher Charakter bist du? #Kodex';
  }

  @override
  String get quizChatBtn => 'Chatten';

  @override
  String get quoteStudioTitle => 'Zitatkarte';

  @override
  String get quoteStudioShareBtn => 'Aktie';

  @override
  String get quoteCardTitle => 'Zitatkarte';

  @override
  String get quoteShare => 'Aktie';

  @override
  String get challengesTitle => 'Leseherausforderungen';

  @override
  String get challengesEmpty => 'Noch keine Ziele gesetzt';

  @override
  String get challengesEmptyDesc =>
      'Setzen Sie sich Leseziele, um Ihre Motivation zu steigern!';

  @override
  String get challengesAddGoal => 'Ziel hinzufügen';

  @override
  String get challengesPickGoal => 'Wählen Sie ein Ziel';

  @override
  String get challengesSetTarget => 'Legen Sie Ihr Ziel fest';

  @override
  String challengesGoalSet(int target) {
    return 'Ziel gesetzt: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Leseziel';
  }

  @override
  String get challengeGenreExplorer => 'Genre-Explorer';

  @override
  String get challengeNewAuthors => 'Entdeckung neuer Autoren';

  @override
  String get challengeReadingMarathon => 'Lesemarathon';

  @override
  String get challengeChapterHunter => 'Kapiteljäger';

  @override
  String get streakTitle => 'Schreibsträhne';

  @override
  String get streakDaysInRow => 'Tage hintereinander';

  @override
  String streakLongest(int days) {
    return 'Längste: $days Tage';
  }

  @override
  String get streakCalendar => 'Schreibkalender';

  @override
  String get streakDailyGoal => 'Tagesziel';

  @override
  String get streakRecordStreak => 'Rekordserie';

  @override
  String get streakFreezing => 'Streak ist eiskalt!';

  @override
  String get streakFreezingDesc =>
      'Du hast heute nicht geschrieben. Retten Sie Ihren Streak für 10 Münzen!';

  @override
  String get streakRescue => 'Rettung';

  @override
  String get streakRescued => 'Streak gerettet! 🔥';

  @override
  String get streakNotEnoughCoins => 'Nicht genügend Münzen';

  @override
  String get streakLessLabel => 'Weniger';

  @override
  String get streakMoreLabel => 'Mehr';

  @override
  String get streakWords => 'Worte';

  @override
  String get bookClubTitle => 'Buchclubs';

  @override
  String get bookClubDiscover => 'Entdecken';

  @override
  String get bookClubMine => 'Meine Clubs';

  @override
  String get bookClubCreate => 'Verein gründen';

  @override
  String get bookClubJoin => 'Verbinden';

  @override
  String get bookClubJoined => 'Dem Club beigetreten! 🎉';

  @override
  String get bookClubCreated => 'Club gegründet! 🎉';

  @override
  String get bookClubNoClubs => 'Noch keine Vereine. Erstelle das erste!';

  @override
  String get bookClubNoJoined => 'Sie sind noch keinem Club beigetreten';

  @override
  String get bookClubName => 'Clubname';

  @override
  String get bookClubDescription => 'Beschreibung';

  @override
  String get bookClubStoryId => 'Story-ID (optional)';

  @override
  String bookClubMembers(int count) {
    return '$count-Mitglieder';
  }

  @override
  String get liveReadingTitle => 'Live-Lesung';

  @override
  String get liveLabel => 'LIVE';

  @override
  String get liveListeners => 'Zuhörer';

  @override
  String get liveYouAreReading => 'Sie lesen gerade';

  @override
  String get liveYouAreListening => 'Hören';

  @override
  String get liveReading => 'Sie lesen gerade';

  @override
  String get liveListening => 'Hören';

  @override
  String get liveWriteMsg => 'Nachricht schreiben...';

  @override
  String get liveChatHint => 'Geben Sie eine Nachricht ein...';

  @override
  String get liveSessionEnded => 'Sitzung beendet';

  @override
  String get betaReaderTitle => 'Wählen Sie Beta-Leser aus';

  @override
  String get betaReaderInfo =>
      'Ausgewählte Leser können das Kapitel vor der Veröffentlichung lesen und kommentieren. Sie können bis zu 5 Personen auswählen.';

  @override
  String betaReaderSend(int count) {
    return 'Senden ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'An $count-Beta-Leser gesendet! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Keine Follower gefunden';

  @override
  String get betaInviteTitle => '📝 Beta-Leseeinladung';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Sie wurden eingeladen, „$storyTitle“ – $chapterTitle vor der Veröffentlichung zu lesen!';
  }

  @override
  String get marathonTitle => 'Schreibmarathon';

  @override
  String get marathonStyle => 'NaNoWriMo-Stil';

  @override
  String get marathonActiveEvents => 'Aktive Ereignisse';

  @override
  String get marathonLeaderboard => '🏆 Bestenliste';

  @override
  String get marathonNoEvents => 'Zur Zeit keine aktiven Veranstaltungen';

  @override
  String get marathonComingSoon => 'Der große Marathon startet im November!';

  @override
  String get marathonJoin => 'Verbinden';

  @override
  String marathonTargetWords(int target) {
    return 'Ziel: $target Wörter';
  }

  @override
  String get marathonJoined => 'Du bist beim Marathon dabei! ✍️';

  @override
  String get marathonWords => 'Worte';

  @override
  String marathonTarget(int count) {
    return 'Ziel: $count Wörter';
  }

  @override
  String marathonWordCount(int count) {
    return '$count Wörter';
  }

  @override
  String get giftChapterTitle => '🎁 Episodengeschenk!';

  @override
  String get giftChapterPrice => 'Für 5 Münzen';

  @override
  String get giftSearchUser => 'Benutzer suchen...';

  @override
  String get giftSendBtn => 'Senden 🎁';

  @override
  String get giftNotEnoughCoins => 'Nicht genügend Münzen';

  @override
  String get giftAlreadyOwned =>
      'Dieser Benutzer besitzt dieses Kapitel bereits';

  @override
  String get giftNotifTitle => '🎁 Kapitelgeschenk!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender hat dir das Kapitel „$chapter“ geschenkt!';
  }

  @override
  String get audioComments => 'Audiokommentare';

  @override
  String get audioCommentsRecord => 'Aufzeichnen';

  @override
  String get audioCommentsStop => 'Stoppen';

  @override
  String get audioCommentsEmpty =>
      'Noch keine Audiokommentare. Seien Sie der Erste! 🎙️';

  @override
  String get audioCommentAdded => 'Audiokommentar hinzugefügt!';

  @override
  String get spoilerLabel => '⚠️ Spoiler – Zum Enthüllen antippen';

  @override
  String purchaseBuyAll(int price) {
    return 'Alles kaufen ($price-Münzen)';
  }

  @override
  String get purchaseBuyAllDesc => 'Schalte alle Kapitel auf einmal frei';

  @override
  String get purchaseBuyAllTitle => 'Kaufen Sie alle Kapitel';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Alle Kapitel für $price-Münzen freischalten? (20 % Rabatt!)';
  }

  @override
  String get purchaseBuyBtn => 'KAUFEN';

  @override
  String get purchaseSuccess => 'Alle Kapitel freigeschaltet! 🎉';

  @override
  String get pdfExportTitle => 'Als PDF herunterladen';

  @override
  String get pdfExportDesc => 'Lesen Sie die Geschichte offline';

  @override
  String get pdfGenerating => 'PDF wird erstellt...';

  @override
  String get pdfGenerateError => 'PDF konnte nicht generiert werden';

  @override
  String get voiceMappingTitle => 'Sprachzuordnung';

  @override
  String get voiceMappingSave => 'Speichern';

  @override
  String get voiceMappingInfo =>
      'Wählen Sie für jeden Charakter eine andere Stimme. Beim TTS-Vorlesen werden Dialoge mit der zugeordneten Stimme vorgelesen.';

  @override
  String get voiceMappingSaved => 'Sprachzuordnungen gespeichert! 🎙️';

  @override
  String get voiceMappingNarrator => 'Erzähler';

  @override
  String get fanficLabel => 'Fanfiction';

  @override
  String get fanficOriginalStory => 'Ursprüngliche Geschichte';

  @override
  String get fanficBadge => 'FAN-FICTION';

  @override
  String get fanficCreateLabel => 'Ist das eine Fanfiction?';

  @override
  String get fanficSelectOriginal => 'Wählen Sie die Originalgeschichte aus';

  @override
  String get storyViews => 'Ansichten';

  @override
  String get storyLikes => 'Gefällt mir';

  @override
  String get storyStatus => 'Status';

  @override
  String get storyCompleted => 'Vollendet';

  @override
  String get storyOngoing => 'Laufend';

  @override
  String get storyCopyright => 'Copyright';

  @override
  String get storyAllRightsReserved => 'Alle Rechte vorbehalten';

  @override
  String get storyTargetAudience => 'Zielgruppe';

  @override
  String get storyGeneral => 'Allgemein';

  @override
  String storyChapter(int num) {
    return 'Kapitel $num';
  }

  @override
  String get settingsLibrary => 'Bibliothek';

  @override
  String get editorPicksManagement => 'Auswahlverwaltung des Herausgebers';

  @override
  String get editorPicksAddList => 'Liste hinzufügen';

  @override
  String get editorPicksCreateNew => 'Neu erstellen';

  @override
  String get editorPicksShowOnHome => 'Auf Startseite anzeigen';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Wenn diese Funktion deaktiviert ist, werden die Tipps nicht auf der Startseite angezeigt.';

  @override
  String get editorPicksNoneYet => 'Noch keine Empfehlungen der Redaktion';

  @override
  String get editorPicksGetStarted =>
      'Beginnen Sie mit „Liste hinzufügen“ oder „Neu erstellen“.';

  @override
  String get editorPicksUntitled => 'Ohne Titel';

  @override
  String get editorPicksUnknown => 'Unbekannt';

  @override
  String editorPicksStoryCount(int count) {
    return '$count-Geschichten';
  }

  @override
  String get editorPicksDeactivate => 'Deaktivieren';

  @override
  String get editorPicksActivate => 'Aktivieren';

  @override
  String get editorPicksChangePriority => 'Priorität ändern';

  @override
  String get editorPicksEdit => 'Bearbeiten';

  @override
  String get editorPicksDeleteLabel => 'Löschen';

  @override
  String get editorPicksPriorityHint => 'Priorität (höher = oben)';

  @override
  String get editorPicksCancel => 'STORNIEREN';

  @override
  String get editorPicksSave => 'SPEICHERN';

  @override
  String get editorPicksDeleteTitle => 'Auswahl löschen';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '„$title“ wird gelöscht. Bist du sicher?';
  }

  @override
  String get editorPicksDeleteButton => 'LÖSCHEN';

  @override
  String get editorPicksImportPublicLists => 'Öffentliche Listen importieren';

  @override
  String get editorPicksNoPublicLists =>
      'Keine öffentlichen Leselisten gefunden';

  @override
  String get editorPicksUnnamed => 'Unbenannt';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $count-Geschichten';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '„$title“ zu den Empfehlungen der Redaktion hinzugefügt!';
  }

  @override
  String get editorPicksDefaultCurator => 'Codex-Herausgeber';

  @override
  String get editorPicksNewPickTitle => 'Neue Wahl des Herausgebers';

  @override
  String get editorPicksTitleLabel => 'Titel';

  @override
  String get editorPicksTitleHint => 'Für regnerische Tage...';

  @override
  String get editorPicksCuratorLabel => 'Name des Herausgebers';

  @override
  String get editorPicksCoverUrlLabel => 'Cover-URL (optional)';

  @override
  String get editorPicksTagsLabel => 'Tags (durch Kommas getrennt)';

  @override
  String get editorPicksTagsHint => 'romantisch, Abenteuer';

  @override
  String get editorPicksCreateButton => 'ERSTELLEN';

  @override
  String get editorPicksCreatedSuccess => 'Neue Auswahl erstellt!';

  @override
  String get editorPicksEditTitle => 'Auswahl bearbeiten';

  @override
  String get editorPicksCoverUrlShort => 'Cover-URL';

  @override
  String get editorPicksTagsShortLabel => 'Tags (Komma)';

  @override
  String get editorPicksUpdateButton => 'AKTUALISIEREN';

  @override
  String get editorPicksSectionTitle => 'Tipps des Herausgebers';

  @override
  String get storyDnaTitle => 'Ihre Story-DNA';

  @override
  String get storyDnaSubtitle => 'Ihre Lesegewohnheiten';

  @override
  String get writerStories => 'Geschichten';

  @override
  String get writerReads => 'Liest';

  @override
  String get writerFollowers => 'Anhänger';

  @override
  String get searchInStories => 'In Geschichten suchen...';

  @override
  String get collaboratorsTab => 'Mitarbeiter';

  @override
  String get quickActions => 'Schnelle Aktionen';

  @override
  String get previewAction => 'Vorschau';

  @override
  String get finishAction => 'Beenden';

  @override
  String get continueAction => 'Weitermachen';

  @override
  String get mapTab => 'Karte';

  @override
  String get relationsTab => 'Beziehungen';

  @override
  String get detailedAnalysis => 'Detaillierte Analyse';

  @override
  String get analyticsSubtitle =>
      'Entdecken Sie Ihre Story-Performance und Ihr Publikum.';

  @override
  String get editMetadata => 'Metadaten bearbeiten';

  @override
  String get markAsCompleted => 'Als abgeschlossen markieren';

  @override
  String get markAsOngoing => 'Als fortlaufend markieren';

  @override
  String get dangerZone => 'Gefahrenzone';

  @override
  String get deleteStoryPermanently => 'Story dauerhaft löschen';

  @override
  String get globalRanking => 'GLOBALE RANGLISTE';

  @override
  String get newAudioChapterTitle => 'Neues Audiokapitel';

  @override
  String get untitledStory => 'Ohne Titel';

  @override
  String get anAuthor => 'Ein Autor';

  @override
  String get tapToContinue => 'Tippen Sie, um fortzufahren';

  @override
  String get deleteDraft => 'Entwurf löschen';

  @override
  String get deleteDraftConfirm =>
      'Sind Sie sicher, dass Sie diesen Entwurf endgültig löschen möchten?';

  @override
  String get deleteAction => 'Löschen';

  @override
  String get analysisTab => 'Analyse';

  @override
  String get notEnoughChaptersForAnalysis =>
      'Nicht genügend Kapitel für die Analyse.';

  @override
  String get engagementScore => 'Engagement-Score';

  @override
  String get readingConsistency => 'Lesekonsistenz';

  @override
  String get chapterTransitionRate => 'Kapitelübergangsrate (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Abonnement verwalten';

  @override
  String get mySubscribers => 'Meine Abonnenten';

  @override
  String get mySubscribersDesc => 'Sehen Sie sich Ihre Abonnenten an';

  @override
  String get appearance => 'Aussehen';

  @override
  String get mySubscriptionsTitle => 'Meine Abonnements';

  @override
  String get webVersionBeta => 'WEBVERSION (BETA)';

  @override
  String get webServer => 'Webserver';

  @override
  String webServerRunning(String url) {
    return 'Läuft: $url';
  }

  @override
  String get webServerDesc =>
      'Schreiben Sie Ihre Geschichten über Ihren Desktop-Browser';

  @override
  String get addressCopied => 'Adresse in Zwischenablage kopiert!';

  @override
  String get webVersionTitle => 'Codex-Webversion';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'Die Codex-Webversion befindet sich derzeit in der Betaphase und befindet sich in aktiver Entwicklung. Diese Funktion steht ausschließlich Autoren zur Verfügung, die die App nutzen.';

  @override
  String get whyWebVersion => 'Warum Webversion?';

  @override
  String get webFeature1 =>
      'Schreiben Sie bequem auf einem großen Bildschirm – nutzen Sie den breiten Bildschirm und die vollständige Tastatur Ihres Desktops, um Ihre Geschichten viel effizienter zu schreiben.';

  @override
  String get webFeature2 =>
      'Sofortige Synchronisierung – alles, was Sie auf Ihrem Telefon oder im Internet schreiben, erscheint sofort auf der anderen Plattform.';

  @override
  String get webFeature3 =>
      'Professionelles Schreiberlebnis – bringen Sie Ihr Autorenerlebnis auf die nächste Ebene mit einem breiteren Editor, einer erweiterten Symbolleiste und einer auf den Desktop zugeschnittenen Benutzeroberfläche.';

  @override
  String get connectionInfo => 'Verbindungsinformationen';

  @override
  String get connectionDesc =>
      'Öffnen Sie die obige Adresse im Browser Ihres Computers. Ihr Telefon und Ihr Computer müssen sich im selben WLAN-Netzwerk befinden.';

  @override
  String get betaWarning =>
      'Einige Funktionen sind während der Betaphase möglicherweise eingeschränkt oder es können unerwartete Fehler auftreten. Es unterstützt 13 verschiedene Sprachen, es können jedoch Übersetzungen fehlen. Ihr Feedback ist für uns sehr wertvoll.';

  @override
  String get okButton => 'OK';

  @override
  String get themeTitle => 'Thema';

  @override
  String get themeLight => 'Licht';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeSystem => 'System';

  @override
  String get chooseTheme => 'Wählen Sie ein Thema';

  @override
  String get followDeviceSetting => 'Befolgen Sie die Geräteeinstellungen';

  @override
  String get brightTheme => 'Helles Thema';

  @override
  String get darkThemeDesc => 'Dunkles Thema';

  @override
  String get wrappedTotalReadTime => 'Gesamtlesezeit';

  @override
  String get wrappedReadHoursDesc => 'Stunden in Geschichten eingetaucht';

  @override
  String get wrappedWordMarathon => 'Wortmarathon';

  @override
  String get wrappedAuthorSoul => 'Autor Seele';

  @override
  String get wrappedWordsWrittenDesc => 'Worte geschrieben';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Top $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Unter Codex-Lesern';

  @override
  String wrappedStreakDays(int days) {
    return '$days Tage';
  }

  @override
  String get wrappedStreakDesc => 'nacheinander geschrieben – großartig!';

  @override
  String get wrappedKeepExploring => 'Entdecken Sie weiter!';

  @override
  String get challengeYearlyBooksDesc =>
      'Wie viele Geschichten werden Sie dieses Jahr lesen?';

  @override
  String get challengeMonthlyGenres => 'Genre-Explorer';

  @override
  String get challengeMonthlyGenresDesc =>
      'Lesen Sie diesen Monat Geschichten in verschiedenen Genres';

  @override
  String get challengeNewAuthorsDesc =>
      'Entdecken Sie dieses Jahr neue Autoren';

  @override
  String get challengeReadingHours => 'Lesemarathon';

  @override
  String get challengeReadingHoursDesc =>
      'Wie viele Stunden werden Sie dieses Jahr lesen?';

  @override
  String get challengeChaptersRead => 'Kapiteljäger';

  @override
  String get challengeChaptersReadDesc =>
      'Wie viele Kapitel werden Sie dieses Jahr fertigstellen?';

  @override
  String get challengeTypeTitle1 => 'Jährliches Leseziel';

  @override
  String get challengeTypeTitle2 => 'Genre-Explorer';

  @override
  String get challengeTypeTitle3 => 'Entdeckung neuer Autoren';

  @override
  String get challengeTypeTitle4 => 'Lesemarathon';

  @override
  String get challengeTypeTitle5 => 'Kapiteljäger';

  @override
  String get challengeTypeDesc1 => 'Geschichten lesen';

  @override
  String get challengeTypeDesc2 => 'Entdecken Sie verschiedene Genres';

  @override
  String get challengeTypeDesc3 => 'Entdecken Sie neue Autoren';

  @override
  String get challengeTypeDesc4 => 'Stunden lesen';

  @override
  String get challengeTypeDesc5 => 'Kapitel beenden';

  @override
  String get bookClubNotStarted => 'Noch nicht begonnen';

  @override
  String get bookClubDefaultName => 'Buchclub';

  @override
  String get bookClubWeek1 => 'Woche 1';

  @override
  String get challengeDefault => 'Herausforderung';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Tippen...';

  @override
  String get startChatConversation =>
      'Senden Sie die erste Nachricht, um das Gespräch zu beginnen.';

  @override
  String get chatBubblePost => 'Post';

  @override
  String get chatBubblePostNotFound => 'Beitrag nicht gefunden';

  @override
  String get chatBubbleAnonymous => 'Anonym';

  @override
  String get chatBubbleStory => 'Geschichte';

  @override
  String get chatBubbleRead => 'Lesen';

  @override
  String get errorLoadingContent => 'Fehler beim Laden des Inhalts.';

  @override
  String get newLikeTitle => 'Neues Like!';

  @override
  String chapterWithNumber(int number) {
    return 'Kapitel $number';
  }

  @override
  String get nextChapter => 'NÄCHSTES KAPITEL';

  @override
  String get prevChapter => 'VORHERIGES KAPITEL';

  @override
  String get shareSelectedText => 'Ausgewählten Text teilen';

  @override
  String get selectTextFirst => 'Wählen Sie zuerst Text aus';

  @override
  String get shareAsDiscussionDescription =>
      'Als Beitrag in Diskussionen teilen';

  @override
  String get shareStoryToFriendDescription =>
      'Senden Sie die Geschichte als Nachricht';

  @override
  String get selectTextToShare => 'Wählen Sie Text zum Teilen aus';

  @override
  String get autoArrange => 'Automatisch anordnen';

  @override
  String get factionPowerInfluence => 'Macht- und Einflusswerte';

  @override
  String get factionPower => 'Leistung';

  @override
  String get factionInfluence => 'Beeinflussen';

  @override
  String get factionLeader => 'Fraktionsführer';

  @override
  String get factionLeaderRole => 'Führer';

  @override
  String get factionNoLeaderSelected => 'Kein Anführer ausgewählt';

  @override
  String get factionNoLeader => 'Kein Anführer';

  @override
  String get factionNoMembers =>
      'Es gibt noch keine Mitglieder in dieser Fraktion.';

  @override
  String factionPowerPercent(String value) {
    return 'Fraktionsstärke: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Einfluss: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Anführer: $name';
  }

  @override
  String get factionPowerLabel => 'Leistung';

  @override
  String get factionInfluenceLabel => 'Beeinflussen';

  @override
  String get timelineDateLabel => 'Datum/Uhrzeit';

  @override
  String get mapLoadError =>
      'Karte konnte nicht geladen werden (CORS / Netzwerk)';

  @override
  String get mapCartographyPanel => 'KARTOGRAPHIE-PANEL';

  @override
  String get mapAllLocations => 'Alle Standorte';

  @override
  String get mapNoLocationsFound => 'Keine Standorte gefunden.';

  @override
  String get mapPinLocationType => 'Standorttyp';

  @override
  String get mapPinDefault => 'Standardpunkt';

  @override
  String get mapPinCastle => 'Burg / Festung';

  @override
  String get mapPinCity => 'Stadt / Siedlung';

  @override
  String get mapPinForest => 'Wald / Region';

  @override
  String get mapPinDungeon => 'Kerker / Keller';

  @override
  String get mapPinTemple => 'Tempel/heiliger Bereich';

  @override
  String get relationTreeView => 'Stammbaum';

  @override
  String get relationNetworkView => 'Beziehungsnetzwerk';

  @override
  String generationLevel(int level) {
    return 'Generierung $level';
  }

  @override
  String get spouse => 'Ehepartner';

  @override
  String get siblings => 'Geschwister';

  @override
  String get descendants => 'Nachkommen';

  @override
  String get ancestors => 'Vorfahren';

  @override
  String get familyTreeTab => 'Stammbaum';

  @override
  String get moreFamilyTrees => 'Mehr';

  @override
  String get createFamilyTree => 'Stammbaum erstellen';

  @override
  String get familyTreeName => 'Nachname';

  @override
  String get familyTreeNameHint => 'z.B. Crawley-Familie';

  @override
  String get addFamilyMember => 'Mitglied hinzufügen';

  @override
  String get editFamilyMember => 'Mitglied bearbeiten';

  @override
  String get memberName => 'Name';

  @override
  String get memberNameHint => 'Geben Sie den Namen der Person ein';

  @override
  String get relatedTo => 'Verwandt mit';

  @override
  String get relationLabelTitle => 'Beziehung';

  @override
  String get relationLabelHint =>
      'z.B. Sohn, Tochter, Ehepartner, Enkelkind...';

  @override
  String get familyFounder => 'Familiengründer';

  @override
  String get noFamilyTreesYet => 'Es wurden noch keine Stammbäume erstellt.';

  @override
  String get noMembersYet =>
      'Es gibt noch keine Mitglieder in diesem Stammbaum.\nBeginnen Sie mit dem Hinzufügen des Gründers.';

  @override
  String get deleteFamilyTree => 'Stammbaum löschen';

  @override
  String get deleteMember => 'Mitglied löschen';

  @override
  String get familyTreeDeleteConfirm =>
      'Sind Sie sicher, dass Sie diesen Stammbaum und alle seine Mitglieder löschen möchten?';

  @override
  String get memberDeleteConfirm =>
      'Sind Sie sicher, dass Sie dieses Mitglied löschen möchten?';

  @override
  String get familyTreeCreated => 'Stammbaum erstellt.';

  @override
  String get selectNone => 'Keine (Root-Vorfahre)';

  @override
  String get founderLabel => 'Gründer';

  @override
  String get swipeUpDiscover => 'Wischen Sie nach oben, um es zu entdecken';

  @override
  String get postSaved => 'Beitrag gespeichert!';

  @override
  String get postUnsaved => 'Beitrag aus gespeichert entfernt.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Tägliche Swipes nach links: $count';
  }

  @override
  String get matchEveryone => 'Alle';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Gemeinsames Interesse: $genre $emoji';
  }

  @override
  String get sharedFictionTaste => 'Geteilter Fiction-Geschmack ✍️';

  @override
  String get authorCompatibility => 'Autorenkompatibilität ✨';

  @override
  String get itsAMatch => 'ES PASST! 🎉';

  @override
  String get icebreakerPrompt =>
      'Eisbrecher: Fragen Sie sie:\n„Was inspiriert dich beim Schreiben am meisten?“ ✍️';

  @override
  String get addBook => 'Buch hinzufügen';

  @override
  String get matchProfilePreviewReason => 'Profilvorschau ✨';

  @override
  String get profileDefaultName => 'Name';

  @override
  String get genrePsychology => 'Psychologie';

  @override
  String get genrePersonalGrowth => 'Persönliches Wachstum';

  @override
  String get focusModeTitle => 'Fokus-Modus (Pomodoro)';

  @override
  String get focusModeTooltip => 'Fokus-Modus (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Lege deine Lesezeit fest und bleibe fokussiert. Du erhältst 25 XP, wenn die Zeit abgelaufen ist!';

  @override
  String get focusModeComplete =>
      'Du hast den Fokus-Modus erfolgreich abgeschlossen! Du hast 25 XP verdient.';

  @override
  String get focusModeCongrats => 'Herzlichen Glückwunsch!';

  @override
  String get focusModeClose => 'Schließen';

  @override
  String get focusModePause => 'Pausieren';

  @override
  String get focusModeResume => 'Fortsetzen';

  @override
  String get focusModeStop => 'Beenden';

  @override
  String get focusModeTestLabel => '10 Sek (Testmodus)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Min';
  }

  @override
  String get messagesTab => 'Nachrichten';

  @override
  String get newDiscussion => 'NEUE DISKUSSION';

  @override
  String get filters => 'FILTER';

  @override
  String get allPosts => 'Alle Beiträge';

  @override
  String get popularTopics => 'Beliebte Themen';

  @override
  String get myPosts => 'Meine Beiträge';

  @override
  String get communityFeed => 'Community-Feed';

  @override
  String get searchDiscussionsHint => 'Diskussionen durchsuchen...';

  @override
  String get popupAnnouncements => 'Popup-Ankündigungen';

  @override
  String get popupAnnouncementsDesc =>
      'Verwalten Sie benutzerdefinierte Ankündigungs-Popups, die Benutzern beim App- und Webstart angezeigt werden.';

  @override
  String get newPopupAnnouncement => 'Neue Popup-Ankündigung';

  @override
  String get editPopupAnnouncement => 'Ankündigung bearbeiten';

  @override
  String get popupTitle => 'Titel der Ankündigung';

  @override
  String get popupMessage => 'Ankündigungsnachricht';

  @override
  String get popupImageUrl => 'Bannerbild-URL (optional)';

  @override
  String get popupButtonText => 'Schaltflächentext';

  @override
  String get popupActionUrl => 'Aktionslink (URL – optional)';

  @override
  String get popupActiveDays => 'Anzeigedauer';

  @override
  String get popupPlatform => 'Zielplattform';

  @override
  String get popupAllPlatforms => 'Alle Plattformen';

  @override
  String get popupOnlyMobile => 'Nur mobil';

  @override
  String get popupOnlyWeb => 'Nur Web';

  @override
  String get popupPublishNow => 'Jetzt veröffentlichen';

  @override
  String get popupAutoTranslateAll => 'In alle Sprachen übersetzen';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Erfolgreich automatisch in 13 Sprachen übersetzt! Überprüfen Sie die Registerkarten zur Überprüfung.';

  @override
  String get popupPreview => 'Vorschau';

  @override
  String get popupPreviewMode => 'Vorschaumodus (Admin-Test)';

  @override
  String get popupStatistics => 'Statistiken';

  @override
  String get popupViews => 'Ansichten';

  @override
  String get popupClicks => 'Klicks';

  @override
  String get popupCtr => 'Click-Through-Rate (CTR)';

  @override
  String get popupRemainingDays => 'Verbleibende Dauer';

  @override
  String get popupUnlimited => 'Unbegrenzt / Unbegrenzt';

  @override
  String get popupResetStats => 'Statistiken zurücksetzen';

  @override
  String get popupDeleteConfirm =>
      'Sind Sie sicher, dass Sie diese Ankündigung löschen möchten?';

  @override
  String get popupResetStatsConfirm =>
      'Sind Sie sicher, dass Sie die Statistikzähler zurücksetzen möchten?';

  @override
  String get popupNoAnnouncements =>
      'Es wurden noch keine Popup-Ankündigungen hinzugefügt.';

  @override
  String get popupInspectNow => 'Jetzt prüfen';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Um den Autor zu abonnieren und auf Premium-Inhalte zuzugreifen, verwenden Sie bitte die mobile Codex-App.';

  @override
  String get subscriptionRequiredNotice =>
      'Der Abonnementantrag ist nicht genehmigt oder aktiv.';

  @override
  String get directMessages => 'Direktnachrichten';

  @override
  String get selectChatToStart =>
      'Wählen Sie eine Konversation aus der Liste aus, um mit dem Chatten zu beginnen.';

  @override
  String get searchChats => 'Chats oder Benutzer durchsuchen...';

  @override
  String get typeYourMessage => 'Geben Sie eine Nachricht ein...';

  @override
  String get onlineNow => 'Online';

  @override
  String get adminPortal => 'Codex-Admin-Portal';

  @override
  String get adminPortalSubtitle =>
      'Komplettes System-, Inhalts- und Benutzerverwaltungscenter';

  @override
  String get creativeCommons => 'Creative Commons (Namensnennung)';

  @override
  String get hikayeyiSil => 'Story löschen';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Es sendet Emoji-Blumenbenachrichtigungen entsprechend der Gerätesprache des Benutzers.';

  @override
  String get profilBasariylaTamamlandi => 'Profil erfolgreich abgeschlossen!';

  @override
  String get yetkisizErisim => '⛔ UNBERECHTIGTER ZUGRIFF';

  @override
  String get yeniHikayeBaslat => 'Neue Geschichte beginnen';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Großes Bild, das oben in Ihrem Profil angezeigt wird. Empfohlen: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Benachrichtigung an Zählbenutzer gesendet!';

  @override
  String get buHikayeYetiskinIcerik =>
      'Diese Geschichte enthält Inhalte für Erwachsene.';

  @override
  String get gider => 'KOSTEN';

  @override
  String get dugumKaydedildi => 'Der Knoten wird gespeichert.';

  @override
  String get str1Bolum => '1 Folge';

  @override
  String get yeniBolumYaz => 'Schreiben Sie ein neues Kapitel';

  @override
  String get hikayeYayinlansinMi => 'Die Geschichte veröffentlichen?';

  @override
  String get kanalBulunamadi => 'Kanal nicht gefunden.';

  @override
  String get str7Gun1Hafta => '7 Tage (1 Woche)';

  @override
  String get hataNexterror => 'Fehler: next.error';

  @override
  String get paraKazanmaSatinAlma =>
      'Geld verdienen, einkaufen und Verantwortung übernehmen';

  @override
  String get istatistiklerSifirlandi => 'Statistiken wurden zurückgesetzt.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Noch keine Kommentare.\\nSeien Sie der Erste, der einen Kommentar abgibt!';

  @override
  String get ellerSerbestAkilliKaydirma =>
      'Freihändiges intelligentes Scrollen';

  @override
  String get bolumBasligiYazin => 'Schreiben Sie einen Abschnittstitel ...';

  @override
  String get hikayeyiSil1 => 'GESCHICHTE LÖSCHEN';

  @override
  String get bosBolumEkle => 'Leeren Abschnitt hinzufügen';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Du kannst deiner eigenen Geschichte keine Geschenke schicken!';

  @override
  String get ortalamaOkumaSuresi => 'DURCHSCHNITTLICHE LESEZEIT';

  @override
  String get kapakFotografiGuncellendi => 'Titelbild aktualisiert!';

  @override
  String get buHikayeIcinHediye =>
      'Die Funktion zum Senden von Geschenken ist für diese Geschichte nicht aktiv.';

  @override
  String get henuzTartismaBulunmuyor => 'Es gibt noch keine Diskussionen.';

  @override
  String get girisYapmalisiniz => 'Sie müssen sich anmelden.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Der Zauberer hat Ihr Abenteuer vorbereitet!';

  @override
  String get magazaUrunIdSku => 'Shop-Produkt-ID (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'SENDEN SIE EINE BENACHRICHTIGUNG AN ALLE BENUTZER';

  @override
  String get bolumleriYonet => 'Abschnitte verwalten';

  @override
  String get girisYapmanizGerekiyor => 'Sie müssen sich anmelden';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Wenn Sie Knoten hinzufügen, wird die Straßenkarte automatisch erstellt.';

  @override
  String get islemYapiliyor => 'Transaktion läuft...';

  @override
  String get ulkeDagilimi => '🌍 LÄNDERVERTEILUNG';

  @override
  String get tarihformatdatedata => 'DATUM: _formatDate(data[';

  @override
  String get metinKopyalandi => 'Text kopiert';

  @override
  String get secenekI1Orn => 'Option i + 1 (Beispiel: Nach links bewegen)';

  @override
  String get profilFotografi => 'Profilfoto';

  @override
  String get sonGuncellenen => 'Zuletzt aktualisiert';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'Die Audiodatei wurde erfolgreich hochgeladen.';

  @override
  String get buyut => 'vergrößern';

  @override
  String get hikayeBasariylaSilindi =>
      'Die Geschichte wurde erfolgreich gelöscht.';

  @override
  String get henuzKullaniciDilVerisi =>
      'Es liegen noch keine Daten zur Benutzersprache vor.';

  @override
  String get codexYoneticiKonsolu => 'Codex-Administratorkonsole';

  @override
  String get str30Gun1Ay => '30 Tage (1 Monat)';

  @override
  String get sesEsleme => 'Stimmanpassung';

  @override
  String get pleaseSelectAChannel => 'Bitte wählen Sie ein Kanalbild aus';

  @override
  String get coinMiktari => 'MÜNZBETRAG';

  @override
  String get siralamayiGuncelle => 'Ranking aktualisieren';

  @override
  String get str2026CodexTumHaklari => '© 2026 Codex. Alle Rechte vorbehalten.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Ihre Stimme wurde erfolgreich registriert! Das Schicksal der Geschichte wird bestimmt.';

  @override
  String get gelir => 'EINKOMMEN';

  @override
  String get birMesajYazinGondermek =>
      'Geben Sie eine Nachricht ein... (Eingabetaste zum Senden, Umschalt+Eingabetaste für neue Zeile)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Verwalten Sie die Sicherheit Ihres Kontos und Ihre Benutzereinstellungen.';

  @override
  String get profilFotografiGuncellendi => 'Profilfoto aktualisiert!';

  @override
  String get profiliGor => 'Siehe Profil';

  @override
  String get gelismisOzellikler => 'ERWEITERTE FUNKTIONEN';

  @override
  String get sekmeBulunamadi => 'Tab nicht gefunden';

  @override
  String get appleGirisHatasiE => 'Apple-Anmeldefehler: z';

  @override
  String get profiliGoruntule => 'Profil anzeigen';

  @override
  String get detayIcinTikla => 'Klicken Sie für Details';

  @override
  String get yapayZekaOzellikleriniTum =>
      'KI-Funktionen für alle Benutzer ein-/ausschalten.';

  @override
  String get str1BuradanBasla => '1. STARTEN SIE HIER';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Möchten Sie sich wirklich von Ihrem Konto abmelden?';

  @override
  String get ornekAlintiEkle => '🎲 Beispielangebot hinzufügen';

  @override
  String get str3Gun => '3 Tage';

  @override
  String get hikayeDallanmaHaritasi => 'Story-Verzweigungskarte';

  @override
  String get enCokOkunan10 => 'Top 10 der meistgelesenen Geschichten';

  @override
  String get yazarVeyaKullaniciAra => 'Nach Autor oder Benutzer suchen...';

  @override
  String get buyuMaceraOkulVe =>
      'Magie, Abenteuer, Schule und immersive Universen';

  @override
  String get ornCodex32Buyuk => 'Bsp.: Codex 3.2 Major Update!';

  @override
  String get yeniBolumOlusturVe =>
      'Erstellen und mounten Sie eine neue Partition';

  @override
  String get otomatikTaslakOlusturur => 'Erstellt automatisch Entwürfe';

  @override
  String get yorumunuzuYazin => 'Schreiben Sie Ihren Kommentar...';

  @override
  String get lutfenBirHikayeSecin => 'Bitte wählen Sie eine Geschichte aus.';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'Als bezahlte Geschichte veröffentlichen';

  @override
  String get degistir => 'Ändern';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Benachrichtigung gesendet, um Benutzer in Sprachen zu zählen[selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi =>
      'Keine Dateien zum Abspielen gefunden';

  @override
  String get yoneticiPaneliniAc => 'Öffnen Sie das Admin-Panel';

  @override
  String get siralama => 'Anordnung';

  @override
  String get henuzMesajinizYok => 'Sie haben noch keine Nachrichten';

  @override
  String get str10801620Onerilir => '1080×1620 empfohlen';

  @override
  String get okumaHizi => 'Lesegeschwindigkeit';

  @override
  String get lutfenEnAzBir =>
      'Bitte geben Sie den Titel und den Ankündigungstext in mindestens einer Sprache ein.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Empfehlungslink (URL – gemeinsam für alle Sprachen)';

  @override
  String get str14Gun2Hafta => '14 Tage (2 Wochen)';

  @override
  String get str10Bolum => '10 Episoden';

  @override
  String get henuzCinsiyetVerisiBulunmuyor =>
      'Es liegen noch keine Geschlechtsdaten vor.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Plattformregeln, Nutzungsbedingungen und Datenschutzrichtlinien.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Kreisförmiger Avatar, der in Ihren Geschichten und Kommentaren erscheint.';

  @override
  String get sehirDagilimi => '🏙️ STADTVERTEILUNG';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Sendet eine Benachrichtigung an alle Benutzer.';

  @override
  String get tumHayaletVerileriSiler =>
      'Löscht alle Geisterdaten und synchronisiert die Zähler mit echten Daten.';

  @override
  String get altin => 'Gold';

  @override
  String get enCokBegenilen => 'Am meisten gefallen';

  @override
  String get magazaUrunId => 'PRODUKT-ID SPEICHERN';

  @override
  String get enFazla2Secenek => 'Maximal 2 Optionen';

  @override
  String get kisaBirAltNot =>
      'Sie können eine kurze Fußnote oder einen Kontext hinzufügen.';

  @override
  String get kapakResmiSec => 'Wählen Sie Titelbild';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Ankündigungstext, der den Benutzern angezeigt wird...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Möchten Sie diesen Abschnitt wirklich löschen? Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get nasilYapilir => 'Wie geht\'s?';

  @override
  String get dileOzelBildirim => 'SPRACHENSPEZIFISCHER HINWEIS';

  @override
  String get fotografYuklenemediE => 'Foto konnte nicht geladen werden: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Neuer Abschnitt erstellt und verlinkt: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Es wurden noch keine Nachrichten an den Kanal gesendet.';

  @override
  String get ozelBirArkaPlan =>
      'Laden Sie ein benutzerdefiniertes Hintergrundfoto hoch oder passen Sie Farbverläufe an.';

  @override
  String get yeniDuyuru => 'NEUE ANKÜNDIGUNG';

  @override
  String get str90Gun3Ay => '90 Tage (3 Monate)';

  @override
  String get duyuruSilindi => 'Die Ankündigung wurde gelöscht.';

  @override
  String get hataSnapshoterror => 'Fehler: snapshot.error';

  @override
  String get yorumGonderilemedi =>
      'Der Kommentar konnte nicht gesendet werden.';

  @override
  String get duyuruyuSil => 'Ankündigung löschen';

  @override
  String get buHikayeyeIlkYorumu =>
      'Seien Sie der Erste, der diese Geschichte kommentiert!';

  @override
  String get ilkBolumuYaz => 'Schreiben Sie das erste Kapitel';

  @override
  String get gelismisDuzenleyici => 'Erweiterter Editor';

  @override
  String get bildirimIcerigi => 'Benachrichtigungsinhalt';

  @override
  String get bolumBasligi => 'Abschnittstitel...';

  @override
  String get buHikayeninTelifHaklari =>
      'Die Urheberrechte dieser Geschichte liegen bei mir.';

  @override
  String get coinMiktari1 => 'Menge an Münzen';

  @override
  String get sesEslemeleriKaydedildi => 'Stimmübereinstimmungen aufgezeichnet!';

  @override
  String get str3YazarNotuAciklama =>
      '3. Anmerkung/Beschreibung des Autors (optional)';

  @override
  String get kirpBaslangic => 'Trimmen beginnen';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Verdienen Sie Geld mit Ihren Werken, steigern Sie Ihren Autorenstatus und nehmen Sie an Veranstaltungen teil.';

  @override
  String get enCokOkunan => 'Am meisten gelesen';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Mehrsprachige Pop-up-Ankündigung erfolgreich veröffentlicht!';

  @override
  String get sesliOkumaTts => 'Vorlesen (TTS)';

  @override
  String get fiyatCurrencysym => 'PREIS (currencySym)';

  @override
  String get onizleTest => 'Vorschau (Test)';

  @override
  String get ceviriHatasiE => 'Übersetzungsfehler: e';

  @override
  String get hataE => 'Fehler: e';

  @override
  String get sesDosyasiSecilirkenHata =>
      'Fehler beim Auswählen der Audiodatei: e';

  @override
  String get konumAlinamadiE => 'Standort konnte nicht ermittelt werden: e';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'Reparaturen speichern Sequenzdaten.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Erfolgreich an alle Benutzer geliefert.';

  @override
  String get anaSayfayaDon => 'Zurück zur Startseite';

  @override
  String get yeniSohbetBaslat => 'Neuen Chat starten';

  @override
  String get satis => 'VERKÄUFE';

  @override
  String get vazgec => 'Stornieren';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Schreiben Sie einen ausdrucksstarken Satz oder ein Zitat, das die Aufmerksamkeit der Leser auf sich zieht.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Upgraden Sie für ein werbefreies Erlebnis, exklusive Episoden und mehr.';

  @override
  String get koleksiyonAdi => 'Sammlungsname...';

  @override
  String get yeniYorum => 'Neuer Kommentar';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Ihre Geschichte wird für die Leser sichtbar. Möchten Sie fortfahren?';

  @override
  String get kucult => 'reduzieren';

  @override
  String get sistemOnarildiResult => '✅ System repariert: Ergebnis[';

  @override
  String get topluSistemMesaji => 'Massensystemmeldung';

  @override
  String get str365Gun1Yil => '365 Tage (1 Jahr)';

  @override
  String get burasiHenuzBaglanmadi => 'Dieser Ort ist noch nicht verbunden!';

  @override
  String get dileOzelTopluBildirim =>
      'Sprachspezifische Massenbenachrichtigung';

  @override
  String get mesajIcerigi => 'Nachrichteninhalt';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Episoden, die Sie sich von erfahrenen Synchronsprechern anhören können';

  @override
  String get ayarlarYakindaEklenecek =>
      'Einstellungen werden in Kürze hinzugefügt';

  @override
  String get simdiYukselt => 'JETZT UPGRADEN';

  @override
  String get yorumBegenisi => 'Kommentieren Sie Likes';

  @override
  String get oynatmaHatasiE => 'Wiedergabefehler: z.B';

  @override
  String get gorselAfisUrlIstege => 'Bild-/Banner-URL (optional – häufig)';

  @override
  String get hemenBaslayalim => 'Fangen wir jetzt an!';

  @override
  String get gecersizGorselUrl => '⚠️ Ungültige Bild-URL';

  @override
  String get ileri => 'Nach vorne';

  @override
  String get gumus => 'Silber';

  @override
  String get yazarlar => 'Autoren';

  @override
  String get siteyeDon => 'Zurück zur Website';

  @override
  String get destekYaniti => 'Support-Antwort';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'Teilen Sie Zitate im Discovery-Feed';

  @override
  String get str1HikayeBaglantisiIstege => '1. Story-Link (optional)';

  @override
  String get usernameStreakGunSeri =>
      '@Benutzername • 🔥 Streak Day Serial • ⭐ XP';

  @override
  String get aylikOtomatikYenilenir => 'Automatisch monatlich erneuert';

  @override
  String get ornIncele => 'Beispiel: Rezension';

  @override
  String get yetiskinIcerik18 => 'Inhalte für Erwachsene (18+)';

  @override
  String get yorumunuzGonderildi => 'Ihr Kommentar wurde gesendet!';

  @override
  String get baskaBirHikayedenIlham =>
      'Inspiriert von einer anderen Geschichte';

  @override
  String get baslikVeIcerikBos => 'Titel und Inhalt dürfen nicht leer sein!';

  @override
  String get lutfenOnceBirDilde =>
      'Bitte schreiben Sie den Titel und die Nachricht zuerst in einer Sprache und führen Sie dann eine automatische Übersetzung durch.';

  @override
  String get herkeseGonder => 'AN ALLE SENDEN';

  @override
  String get kapakFotografi => 'Titelbild';

  @override
  String get cikar => 'INTERESSE';

  @override
  String get henuzYasVerisiBulunmuyor =>
      'Es liegen noch keine Altersangaben vor.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Titel (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'Bitte geben Sie einen Zitat- oder Teasertext ein.';

  @override
  String get mesajiniz => 'Ihre Nachricht...';

  @override
  String get hataOlustuE => 'Fehler aufgetreten: e';

  @override
  String get bildirimlerGonderiliyor =>
      '🚀 Benachrichtigungen werden gesendet...';

  @override
  String get yalnizcaCodex => 'Nur Codex';

  @override
  String get toplulugunEnCokOkudugu =>
      'Die Geschichten, die die Community am häufigsten liest und über die sie spricht';

  @override
  String get ortakliktanCikar => 'Partnerschaft beenden';

  @override
  String get bolumKaydedildi => 'Episode aufgezeichnet';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Greifen Sie auf Systemverwaltungs-, Moderations-, Finanz- und Präsentationstools zu.';

  @override
  String get alintilandi => 'Zitiert';

  @override
  String get dahaFazlaGor => 'Mehr anzeigen';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'Beginnen Sie mit dem Assistenten (Intro + 2 Endings)';

  @override
  String get str1Gun => '1 Tag';

  @override
  String get gorselGonder => 'Bild senden';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'Es liegen keine ausstehenden Abonnementanträge vor.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Audiogeschichten und Erzählungen';

  @override
  String get bolumSilindi => 'Abschnitt gelöscht';

  @override
  String get ornHarikaHaber => 'Beispiel: Tolle Neuigkeiten! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Erläutern Sie Ihre Geschichte und teilen Sie sie mit der Welt';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Entdecken, schreiben und teilen Sie Ihre Geschichten.';

  @override
  String get hikayeyiGoruntule => 'Geschichte ansehen';

  @override
  String get bildirimBasligi => 'Titel der Benachrichtigung';

  @override
  String get ornYeniBolumYayinlandi =>
      'Bsp.: Die neue Folge wurde veröffentlicht, lesen Sie sie jetzt! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Neue glänzende Autoren der Community';

  @override
  String get silinecek => 'Wird gelöscht';

  @override
  String get buPaneleErismekIcin =>
      'Sie müssen sich anmelden, um auf dieses Panel zugreifen zu können.';

  @override
  String get str2AlintiTeaserMetni => '2. Zitat- und Teasertext';

  @override
  String get henuzAktifOkurVerisi =>
      'Es liegen noch keine aktiven Leserdaten vor.';

  @override
  String get tirnakIcineAl => '❝ Setzen Sie es in Anführungszeichen';

  @override
  String get ornBolum4 => 'Beispiel: Kapitel 4';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ Mehrsprachige Ankündigung aktualisiert!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ Zählung der Benutzer aktualisiert, fehlendes Profil repariert!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Versteckte Perlen mit Highscores warten darauf, entdeckt zu werden';

  @override
  String get fiyat => 'PREIS (\\)';

  @override
  String get kirpBitisSil => 'Ende zuschneiden (Löschen)';

  @override
  String get kapsamliSistemOnarimi => 'Umfassende Systemreparatur';

  @override
  String get romanVeyaOykuKurgusu =>
      'Erstellen Sie einen Roman oder eine Kurzgeschichte';

  @override
  String get str4GorselDegradeTasarimi => '4. Visuelles und Verlaufsdesign';

  @override
  String get henuzBolumEklenmemis =>
      'Es wurden noch keine Kapitel hinzugefügt.';

  @override
  String get lutfenBirAlintiVeya1 =>
      'Bitte schreiben Sie ein Zitat oder einen Klappentext.';

  @override
  String get teaserPaylas => 'Teaser teilen';

  @override
  String get monetizationAndResponsibilities =>
      'Geld verdienen, einkaufen und Verantwortung übernehmen';

  @override
  String get voiceMappingsSaved => 'Stimmübereinstimmungen aufgezeichnet!';

  @override
  String get storyLinkOptional => '1. Story-Link (optional)';

  @override
  String get quoteTeaserTextTitle => '2. Zitat- und Teasertext';

  @override
  String get writeCatchySentenceOrQuote =>
      'Schreiben Sie einen ausdrucksstarken Satz oder ein Zitat, das die Aufmerksamkeit der Leser auf sich zieht.';

  @override
  String get authorNoteOptional =>
      '3. Anmerkung/Beschreibung des Autors (optional)';

  @override
  String get addShortNoteOrContext =>
      'Sie können eine kurze Fußnote oder einen Kontext hinzufügen.';

  @override
  String get imageAndGradientDesign => '4. Visuelles und Verlaufsdesign';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Laden Sie ein benutzerdefiniertes Hintergrundfoto hoch oder passen Sie Farbverläufe an.';

  @override
  String get copyrightBelongsToMe =>
      'Die Urheberrechte dieser Geschichte liegen bei mir.';

  @override
  String get matureContent18 => 'Inhalte für Erwachsene (18+)';

  @override
  String get storyContainsMatureContent =>
      'Diese Geschichte enthält Inhalte für Erwachsene.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Exklusive Serie, die Sie nur auf Codex lesen können';

  @override
  String get mostReadAndDiscussedStories =>
      'Die Geschichten, die die Community am häufigsten liest und über die sie spricht';

  @override
  String get top10ReadStories => 'Top 10 der meistgelesenen Geschichten';

  @override
  String get audioStoriesAndNarrations =>
      '🎙️ Audiogeschichten und Erzählungen';

  @override
  String get episodesNarratedByMasters =>
      'Episoden, die Sie sich von erfahrenen Synchronsprechern anhören können';

  @override
  String get magicAdventureSchoolUniverses =>
      'Magie, Abenteuer, Schule und immersive Universen';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Neue glänzende Autoren der Community';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Versteckte Perlen mit Highscores warten darauf, entdeckt zu werden';

  @override
  String get manageAccountSecurityPreferences =>
      'Verwalten Sie die Sicherheit Ihres Kontos und Ihre Benutzereinstellungen.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Verdienen Sie Geld mit Ihren Werken, steigern Sie Ihren Autorenstatus und nehmen Sie an Veranstaltungen teil.';

  @override
  String get platformRulesTermsPrivacy =>
      'Plattformregeln, Nutzungsbedingungen und Datenschutzrichtlinien.';

  @override
  String get accessAdminToolsAndFinance =>
      'Greifen Sie auf Systemverwaltungs-, Moderations-, Finanz- und Präsentationstools zu.';

  @override
  String get startNewStory => 'Neue Geschichte beginnen';

  @override
  String get createNovelOrStoryPlot =>
      'Erstellen Sie einen Roman oder eine Kurzgeschichte';

  @override
  String get shareQuoteInExploreFeed => 'Teilen Sie Zitate im Discovery-Feed';

  @override
  String get supportReply => 'Support-Antwort';

  @override
  String get invalidImageUrlWarning => '⚠️ Ungültige Bild-URL';

  @override
  String get incomeHeader => 'EINKOMMEN';

  @override
  String get expenseHeader => 'GEHT';

  @override
  String get salesHeader => 'AUSVERKAUF';

  @override
  String get bulkSystemMessage => 'Massensystemmeldung';

  @override
  String get sendsNotificationToAllUsers =>
      'Sendet eine Benachrichtigung an alle Benutzer.';

  @override
  String get languageSpecificBulkNotification =>
      'Sprachspezifische Massenbenachrichtigung';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Es sendet Emoji-Blumenbenachrichtigungen entsprechend der Gerätesprache des Benutzers.';

  @override
  String get updateRankings => 'Ranking aktualisieren';

  @override
  String get repairsRecordOrderData => 'Reparaturen speichern Sequenzdaten.';

  @override
  String get comprehensiveSystemRepair => 'Umfassende Systemreparatur';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Löscht alle Geisterdaten und synchronisiert die Zähler mit echten Daten.';

  @override
  String get coverPhotoLabel => 'Titelbild';

  @override
  String get coverPhotoDesc =>
      'Großes Bild, das oben in Ihrem Profil angezeigt wird. Empfohlen: 1500x500px';

  @override
  String get profilePhotoLabel => 'Profilfoto';

  @override
  String get profilePhotoDesc =>
      'Kreisförmiger Avatar, der in Ihren Geschichten und Kommentaren erscheint.';

  @override
  String get silverTier => 'Silber';

  @override
  String get goldTier => 'Gold';

  @override
  String get payAction => 'ZAHLEN';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Diese Aktion kann nicht rückgängig gemacht werden. Ihre Geschichte, ihre Kapitel und Charaktere werden vollständig gelöscht.';

  @override
  String get sendAction => 'SENDEN';

  @override
  String get quotedLabel => 'Zitiert';

  @override
  String get likesLabel => 'wie';

  @override
  String get commentLikesLabel => 'Kommentieren Sie Likes';

  @override
  String get newReplyLabel => 'Neue Antwort';

  @override
  String get chaptersHeader => 'ABSCHNITTE';

  @override
  String get appearanceHeader => 'ANSICHT';

  @override
  String get libraryNav => 'Bibliothek';

  @override
  String get evetOkumaEkraninda => 'Ja! Auf dem Lesebildschirm';

  @override
  String get epikDunyalar => 'Epische Welten';

  @override
  String get kaldiginYerdenDevamEt =>
      'Machen Sie dort weiter, wo Sie aufgehört haben';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Die Zeit war eine Illusion; Wir waren zwei Seelen, verloren in dieser Illusion.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Um Preiseinstellungen bearbeiten zu können, müssen Sie zunächst ein kostenpflichtiges Originalwerk im Autorenportal veröffentlicht haben.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Möglicherweise müssen Sie es von oder einfach von MainScreen herunterladen';

  @override
  String get sifremiUnuttum => 'Passwort vergessen?';

  @override
  String get kalbimeDanisirim => 'Ich konsultiere mein Herz';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World ist ein spezieller Abschnitt, der es Ihnen ermöglicht, das Universum einer Geschichte detailliert darzustellen. Es verfügt über drei Registerkarten:\\n\\n• Charaktere: Profile, Eigenschaften und Beziehungen der Charaktere in der Geschichte.\\n• Welt & Wörterbuch: Begriffe, Orte und Konzepte, die für die Geschichte spezifisch sind.\\n• Zeitleiste: Chronologische Reihenfolge der Ereignisse in der Geschichte.\\n\\nAuf der Detailseite der Geschichte.';

  @override
  String get tartismaCodex => 'Diskussion – Kodex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Kapitel';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Fehler beim Urheberausweis: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$widget.userId';
  }

  @override
  String get performansMetrikleri => 'LEISTUNGSKENNZAHLEN';

  @override
  String get hikayeDiliniSecin => 'Wählen Sie die Sprache der Geschichte';

  @override
  String get maceraVeKesif => 'Abenteuer und Erkundung';

  @override
  String get baglanmadi => 'Nicht verbunden!';

  @override
  String get islemIptalEdildi => 'Die Transaktion wurde abgebrochen.';

  @override
  String get googlePlayStoreGuvenli => 'Sichere Zahlung im Google Play Store';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Registrierter Benutzer';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Die Endzeit muss vor dem Start liegen!';

  @override
  String get kuslar => 'Vögel';

  @override
  String get ispanya => 'Spanien';

  @override
  String get ctrOrani => 'CTR-Rate';

  @override
  String get premium => 'Premium\\';

  @override
  String get hizliGecildi => 'ES WAR SCHNELL';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Mit $coinCost-Münzen freischalten';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Hinzugefügt: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Fehler im Hintergrundnachrichten-Handler: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'Mengenrabatt (gesamtes Buch)';

  @override
  String get aytugCan => 'Aytug Can';

  @override
  String get empatiVeSefkat => 'Empathie und Mitgefühl';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Das Guthaben reicht nicht aus oder es ist ein Fehler aufgetreten.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Machen Sie diesen Abschnitt nur für Ihre Abonnenten.';

  @override
  String get codexCoinPackage => 'Codex-Münzpaket';

  @override
  String get muzikZatenCaliyor => 'Die Musik läuft bereits.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper-Debug: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Verkaufsberichte';

  @override
  String get subscriptionpricecoins => 'AboPriceCoins';

  @override
  String get goToProfileSettings =>
      'Gehen Sie zu Profil > Einstellungen > Sprache, um zwischen Türkisch, Englisch und anderen unterstützten Sprachen zu wechseln.';

  @override
  String get hakkimizda => 'Über uns';

  @override
  String get kategori => 'Kategorie';

  @override
  String get guvendigimInsanlaraSorarim =>
      'Ich frage Menschen, denen ich vertraue';

  @override
  String get kalpCarpintisi => 'Herzklopfen';

  @override
  String get sistemTemaAyarlari => 'System- und Designeinstellungen';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Geschwindigkeit';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee-Münzen';
  }

  @override
  String get butonuylaErisebilirsiniz =>
      'Sie können mit der Schaltfläche darauf zugreifen.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam**-Ordner.';

  @override
  String diffindaysgOnce(Object diff) {
    return 'Vor $diff.inDaysg';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Welche Waffe würdest du im Kampf wählen?';

  @override
  String get insanSesiniOnPlana =>
      'Bringt die menschliche Stimme in den Vordergrund';

  @override
  String get ilkHikayeniziOlusturmakIcin =>
      'Um Ihre erste Geschichte zu erstellen';

  @override
  String get aylikAbonelik => 'monatliches Abonnement';

  @override
  String get gonderiniYenidenPaylasti => '] hat deinen Beitrag erneut geteilt.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Beliebter Stream-Fehler: $e';
  }

  @override
  String get istatistiklerPerformans => 'Statistiken und Leistung';

  @override
  String get butonunuKullanin => 'Benutzen Sie die Schaltfläche.';

  @override
  String get morRuya => 'Lila Traum';

  @override
  String get ruyalarindaNeGorursun => 'Was siehst du in deinen Träumen?';

  @override
  String get liderBenYonetirim => 'Anführer – ich führe';

  @override
  String get studyoYankisi => 'Studio-Echo';

  @override
  String get yazarinMelekYatirimcisiOl =>
      'Werden Sie der Angel Investor des Autors';

  @override
  String get str45CodexCoinsCredited =>
      'Jeden Monat werden Ihrem Konto automatisch 45 Codex-Münzen gutgeschrieben.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Sie können über das Glockensymbol in der oberen Leiste auf Ihre Benachrichtigungen zugreifen. Sie erhalten Benachrichtigungen über Ereignisse wie neue Follower, Episoden-Likes, Kommentare und Übereinstimmungen.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Beginnen Sie mit dem Schreiben Ihrer Kapitel, indem Sie eines der Formate auswählen. Sie können Ihren Text mit dem erweiterten Rich-Text-Editor formatieren.';

  @override
  String get baskalariniKorumayaCalisirim => 'Ich versuche, andere zu schützen';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Du hast diesen Teil der Geschichte noch nicht geschrieben ...';

  @override
  String get digerBelirtilmemis => 'Sonstiges / Nicht spezifiziert';

  @override
  String get hikayeTamamlandiMi => 'Ist die Geschichte vollständig?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Fehler beim Abrufen des Profils: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Sie können Ihr Konto dauerhaft löschen unter Profil > Einstellungen > Kontoverwaltung. Zum Löschen ist eine Passwortverifizierung erforderlich. Diese Aktion ist unwiderruflich und alle Ihre Geschichten, Kommentare und Daten werden dauerhaft gelöscht.';

  @override
  String get abonelikBasarili => 'Abonnement erfolgreich!';

  @override
  String get esi => 'Frau';

  @override
  String get sirlar => 'Geheimnisse';

  @override
  String get enKaliteliGorunumIcin =>
      'Für die beste Ansichtsqualität empfehlen wir die Auswahl eines Bildes mit einem Seitenverhältnis von 1:1 (Quadrat) und einer Größe von mindestens 1080 x 1080 Pixeln.';

  @override
  String get rusca => '🇷🇺 Russisch (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb =>
      'Kurzbeschreibung (Zusammenfassung / Klappentext)';

  @override
  String get kalkisaSonOnSaniye =>
      'Zehn Sekunden bis zum Abflug. Ich schaute nicht zurück, bis die Welt unten zu einem kleinen blauen Punkt wurde. Wir waren die letzten lebenden Menschen.';

  @override
  String get ogle => 'Mittag';

  @override
  String get eserUcretlendirmesi => 'Arbeitspreise';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays Tage';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'NICHT MIT NIRGENDWO VERBUNDEN (Zum Auswählen antippen)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Angel-Investoren der Geschichte (Boss Wall)';

  @override
  String get yonetimPaneli => 'Administrationsbereich';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'Die Bestätigungs-E-Mail wurde erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get yeniProfilCercevenAktif => 'Ihr neuer Profilrahmen ist aktiv!';

  @override
  String get karanlikOrmanaDogruKossun => 'Lass ihn in den dunklen Wald rennen';

  @override
  String get yasSiniri => 'Altersgrenze';

  @override
  String get kategori1 => 'KATEGORIE *';

  @override
  String get seftali => '🍑 Pfirsich';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '\$-Münzen';
  }

  @override
  String get basarili => 'erfolgreich';

  @override
  String get ispanyolcaEs => 'Spanisch (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Alle Anzeigen werden entfernt, ununterbrochenes Leseerlebnis.';

  @override
  String get ortalamaOkunmaHikaye => 'DURCHSCHNITTLICHE LESEN/GESCHICHTEN';

  @override
  String get derinSulardaGecenBir =>
      'Ein Kampf ums Überleben in tiefen Gewässern.';

  @override
  String get cevrimici => ') • Online';

  @override
  String get gecmistenSil => 'Aus Verlauf löschen';

  @override
  String get sosyalMedyaBaglantilar => 'Soziale Medien und Links';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle ist live! Beginnen Sie jetzt mit dem Lesen.';
  }

  @override
  String get userProfileSynced => '👤 Benutzerprofil synchronisiert';

  @override
  String get kapakResmi => 'TITELBILD';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name – Profil – Codex';
  }

  @override
  String get yazili => 'geschrieben';

  @override
  String get tartismaKonusu => 'Diskussionsthema';

  @override
  String get googlePlayUzerinden => 'über Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Hören Sie von $widget.storyTitle - $widget.chapterTitle\\n$formatDuration(_position):\\n$link';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$Rabatt Mengenrabatt';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'Absätze.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Titel der Geschichte';

  @override
  String get hizSpeed => 'Geschwindigkeit';

  @override
  String get yeniMesajYaz => 'Neue Nachricht schreiben';

  @override
  String get yildizTozuGunlukleri => 'Sternenstaub-Chroniken';

  @override
  String get affederimHerkesHataYapar => 'Es tut mir leid, jeder macht Fehler';

  @override
  String get topluBildirimGonder => 'MASSENBENACHRICHTIGUNG SENDEN';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'Profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Mysteriöse Insel: Erster Schritt';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$fileName.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Benachrichtigungserlaubnis erteilt!';

  @override
  String get magarayaSaklan => 'versteck dich in der Höhle';

  @override
  String get arabic1 => 'Arabisch';

  @override
  String get kitapOkurArastirmaYaparim => 'Ich lese Bücher und recherchiere.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Münzen / Kapitel';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(views) Aufrufe';
  }

  @override
  String get earnedcoins => 'verdienteCoins';

  @override
  String get birHikayeninDetaySayfasinda => 'Auf der Detailseite einer Story';

  @override
  String get arkadaslarimlaVakitGeciririm =>
      'Ich verbringe Zeit mit meinen Freunden';

  @override
  String get geriBildirimlerIletisim => 'Feedback & Kontakt';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Monatliche Abonnementgebühr (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Fehler beim Löschen der Massenbenachrichtigung (einige wurden möglicherweise bereits gelöscht): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Sie können eine neue Story erstellen, indem Sie auf die Schaltfläche klicken. Fügen Sie Ihrer Geschichte Titel, Titelbild, Kategorie, Tags und Charakterinformationen hinzu. Dann';

  @override
  String get satinAlmalarGeriYukleniyor =>
      'Einkäufe werden wiederhergestellt...';

  @override
  String get bolumlerHalinde => 'in Abschnitten';

  @override
  String get okumaEkranininAltKismindaki =>
      'Sie können die Episode kommentieren, indem Sie auf das Kommentarsymbol am unteren Rand des Lesebildschirms klicken. Sie können auch einen Absatz im Text auswählen und direkt zu diesem Abschnitt einen Inline-Kommentar hinterlassen.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Fehler beim Synchronisieren des Benutzerprofils: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Fehler bei den Statistiken zur stillen Synchronisierung: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Wöchentliche Bestenliste';

  @override
  String get toplamBegeni => 'Gesamtzahl der Likes';

  @override
  String get okuyucuSeviyeGruplariRpg => 'LESER-LEVEL-GRUPPEN (RPG)';

  @override
  String get ingilizceEn => 'Englisch (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'Mit einer Erfindung, die die Welt veränderte';

  @override
  String get mutluDonus => 'Frohe Rückkehr';

  @override
  String get terkSayisi => 'Anzahl der Aussteiger';

  @override
  String get karanlikSular => 'Dunkles Wasser';

  @override
  String get studyoMikseri => 'Studiomixer';

  @override
  String get golgeSehir => 'Schattenstadt';

  @override
  String get hikayeBasariylaYayinlandi => 'Story erfolgreich veröffentlicht!';

  @override
  String get zirveOdakClimax => 'GIPFEL-FOKUS (HÖHEPUNKT)';

  @override
  String get okumayaHazirMisin => 'Sind Sie bereit zum Lesen?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Fügen Sie Co-Autoren hinzu, mit denen Sie Ihre Geschichte schreiben oder bearbeiten können.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Änderungen des Benutzernamens sind eingeschränkt. Nach $days können Sie einen neuen Namen wählen.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'Ich wurde ]! Welcher Charakter bist du? #Kodex';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Als ich am letzten Rand des Universums stand, gab es nichts mehr, worauf ich zurückblicken konnte.';

  @override
  String get kitaplar => 'BÜCHER';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Zwischengespeichertes Benutzerprofil: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin ist eine virtuelle In-App-Währung. Sie können auf folgende Weise verdienen:\\n\\n• Tägliches Anmelden\\n• Geschichten lesen\\n• Kommentieren\\n• Leistungsabzeichen verdienen\\n• Ganz oben auf der Bestenliste landen\\n\\nAuch im Münzladen\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Sie können dem Autor einen Münztipp senden, indem Sie auf das Symbol klicken. Es ist eine großartige Möglichkeit, den Autor zu unterstützen.';

  @override
  String get tumVerileriToplarim => 'Ich sammle alle Daten';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match ist eine soziale Funktion, mit der Sie sich mit anderen Lesern mit ähnlichen Lesevorlieben austauschen können. Mit der Tinder-ähnlichen Swipe-Oberfläche können Sie andere Benutzer liken oder überholen. Bei einem gegenseitigen Like wird man gematcht und kann direkt einen Chat starten. Mit Filtereinstellungen können Sie Ihre bevorzugten Genre- und Sprachkriterien festlegen.';

  @override
  String get populer => 'BELIEBT';

  @override
  String get dunya => 'Welt';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Sie haben noch keine Leserentscheidung hinzugefügt.\\nSie können maximal zwei verschiedene Möglichkeiten hinzufügen.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'AudioPlayer: $e konnte nicht erstellt werden';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Das Abonnement wird über Google Play verwaltet. Es verlängert sich automatisch, sofern es nicht mindestens 24 Stunden vor Ablaufdatum gekündigt wird.';

  @override
  String get buyu => 'Magie';

  @override
  String get yuksekOnemliBildirimler => 'Sehr wichtige Benachrichtigungen';

  @override
  String get isimsiz => 'Unbenannt';

  @override
  String get belcika => 'Belgien';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Preisaktualisierung erfolgreich! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink an email gesendet. Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) und klicken Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Wählen Sie Verlaufsfarbe';

  @override
  String get yazardanOzel => '📖 Special vom Autor';

  @override
  String get ozelLinkUrlHttps => 'Benutzerdefinierte Link-URL (https://...)';

  @override
  String get etiketler => 'TAGS';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ System repariert: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Ich werde sofort Maßnahmen ergreifen';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Fehler bei der Story-Suche: $e';
  }

  @override
  String get bildirim => 'Benachrichtigung';

  @override
  String get hayattaEnOnemliDegerin => 'Was ist Ihr wichtigster Wert im Leben?';

  @override
  String get buBolumSadeceYazarin =>
      'Dieser Abschnitt ist ausschließlich den Abonnenten des Autors vorbehalten. Sie müssen den Autor abonnieren, um ihn lesen zu können.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] antwortete auf den Kommentar: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$currentUserId';
  }

  @override
  String get iconInTheReading =>
      'Symbol im Lesebildschirm, um dem Autor einen Münztipp zu senden. Es\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'Die E-Mail wurde noch nicht verifiziert. Bitte klicken Sie auf den Link in Ihrem Posteingang.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Listen und verwalten Sie die von Ihnen blockierten Benutzer.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Ich konnte meine Augen nicht von ihm lassen. Wir waren nur zu zweit im Regen und es war, als wäre die Zeit stehen geblieben.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio ist ein professionelles Tool, mit dem Sie Ihre Geschichte mit Audio aufzeichnen können. Sie können Audio aufnehmen, anhalten, Markierungen hinzufügen, die Geschwindigkeit anpassen und Ihre Aufnahme bearbeiten. Aufgezeichnete Töne können als Sprachkommentar zu Teilen Ihrer Geschichte hinzugefügt werden.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'E-Mail zum Zurücksetzen konnte nicht gesendet werden:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Fehler: $logs\\n$failStackTrace';
  }

  @override
  String get tamamlandi => 'Fertig!';

  @override
  String get instagramKullaniciAdi => 'Instagram-Benutzername';

  @override
  String get reenviarEmailDeVerificaco =>
      'Senden Sie uns auch eine Bestätigung per E-Mail';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Im Hintergrund empfangene Nachricht: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Fehler bei der Chat-Erstellung: Keine Benutzerdaten gefunden';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- Geburtsdatum=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Nur Audio-Plugin nicht gefunden: $e';
  }

  @override
  String get profildekiKanalAdi => 'Kanalname im Profil';

  @override
  String get yonet => 'Verwalten';

  @override
  String get yazarAdiVeyaKullanici =>
      'Geben Sie den Autorennamen oder Benutzernamen ein';

  @override
  String get hikayeAyarlariMetaVerileri => 'Story-Einstellungen und Metadaten';

  @override
  String get toplulukGundemi => 'Community-Agenda';

  @override
  String get userProfileSynced1 => '✅ Benutzerprofil synchronisiert';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Fehler bei der Argumentsuche: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Wenn Ihre Geschichte vollständig ist, aktivieren Sie diese Option.';

  @override
  String countKullanici(int count, String pct) {
    return '$count users (%$pct)';
  }

  @override
  String get caylak => 'Neuling';

  @override
  String get baslangicSecildiIlerletip => 'Start ausgewählt. voraus';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Sobald Sie bestätigen, wird der angegebene Betrag von Ihrem Guthaben abgebucht. Ihre Unterstützung erreicht den Autor direkt!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Musikdienst nicht verfügbar – übersprungen.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Eingabedatei nicht gefunden: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Du hast bereits einen Kanal. Sie können nur einen Kanal erstellen.';

  @override
  String get enAktifKullanicilarOkuma => '⏱️ AKTIVSTE NUTZER & LESEZEIT';

  @override
  String get toplamBolum => 'GESAMTTEIL';

  @override
  String get emailAdresineBirDogrulama =>
      'Wir haben einen Bestätigungslink an email gesendet. Bitte überprüfen Sie Ihren Posteingang (und Spam) und klicken Sie auf den Link.';

  @override
  String get isiHaritasi => 'Heatmap';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'In interaktiven Geschichten bestimmen die Leser mit ihren Entscheidungen den Verlauf der Geschichte.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Autoren können einen Teil der Münzeinnahmen aus ihren gesperrten Bereichen in echtes Geld umwandeln. Sie können Ihre Bruttoeinnahmen, Steuerabzüge und Nettoeinnahmen auf Ihrem Wallet-Bildschirm sehen. Sie können eine Auszahlungsanforderung erstellen, wenn Sie den Mindestbetrag erreicht haben.';

  @override
  String get favoriRepligimOldu => 'Es wurde meine Lieblingszeile';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Ankündigungstext ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice-Münzen';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Lesen Sie Tausende origineller Geschichten, schreiben Sie Ihre eigene Welt und interagieren Sie mit einer großen Lesergemeinschaft.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return 'Vor $diff.inMinutesmin';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Fehler im Benutzerprofil: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Was ist Ihre erste Reaktion, wenn Sie auf eine Gefahr stoßen?';

  @override
  String get maincharacters => 'Hauptcharaktere';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ STADT- UND LANDVERTEILUNG';

  @override
  String get deniseFrancais => 'Denise (Französisch)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Greifen Sie auf alle Verwaltungstools zu, einschließlich Statistiken, Verkäufe, Auszahlungsanfragen, Autorenbestätigungen, Storefront und Systemeinstellungen.';

  @override
  String get kelimelerDiplomasiEnIyi => 'Worte: Diplomatie ist die beste Waffe';

  @override
  String get barisGetirenBirLider => 'Als Anführer, der Frieden bringt';

  @override
  String get abonelikBasvurulari => 'Abonnementanträge';

  @override
  String get icerikBos => 'Inhalt ist leer...';

  @override
  String get silver => 'SILBER';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'user_profile_$userId';
  }

  @override
  String get finansalGelirPipeline => 'FINANZIELLE EINKOMMEN-PIPELINE';

  @override
  String get emojiEkleHizliDokun => 'Emoji hinzufügen (Schnelltippen):';

  @override
  String get ortalamaBegeniHikaye => 'DURCHSCHNITTLICHE LIKEN/STORIES';

  @override
  String get murdum => '🌙 Pflaume';

  @override
  String get epostamiDogruladim => 'Ich habe meine E-Mail bestätigt';

  @override
  String get buEserUcretsizdirGelir =>
      'Diese Arbeit ist kostenlos. Um Umsatzstatistiken anzuzeigen, müssen Sie das Produkt im Einstellungsfeld als Premium-/Bezahlprodukt festlegen.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Alle Kapitel für $price-Münzen freischalten? (20 % Rabatt!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Fehler beim Abrufen des Benutzerzählers in CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'IN ÜBERPRÜFUNG';

  @override
  String get premiumUyeliginizAktif => 'Ihre Premium-Mitgliedschaft ist aktiv!';

  @override
  String get enPopuler => 'Am beliebtesten';

  @override
  String get ispremium => 'isPremium';

  @override
  String get bizeUlasin => 'Kontaktieren Sie uns';

  @override
  String get sesiTakipEt => 'Folge der Stimme';

  @override
  String get startingCharacterSession => '🤖 Charaktersitzung beginnt...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Fehler beim Laden des Profils: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Über In-App-Messaging können Sie direkt mit anderen Benutzern chatten. Sie können auch an Gruppenchats teilnehmen, indem Sie Community-Kanälen beitreten. Die Kanäle sind nach bestimmten Themen organisiert.';

  @override
  String get yeniKesifler => '✨ Neue Entdeckungen';

  @override
  String get okumaAlaniGenisligi => 'Breite des Lesebereichs';

  @override
  String kesfetHatasiE(Object e) {
    return 'Erkennungsfehler: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Das Leaderboard ordnet Autoren nach verschiedenen Maßstäben:\\n\\n• Anzahl der Wörter\\n• Anzahl der Werke\\n• Anzahl der Lesungen\\n• Anzahl der Kapitel\\n• Bewertungspunktzahl\\n• Anzahl der Kommentare\\n• Anzahl der Follower\\n\\nSie können filtern, indem Sie verschiedene Messwerte auswählen. Die Top-3-Nutzer werden auf dem Podium besonders hervorgehoben.';

  @override
  String get bolumBasinaUcret => 'Preis pro Episode';

  @override
  String diffindaysGunOnce(Object diff) {
    return 'vor $diff.inDays Tagen';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Werden Sie Unterstützer mit Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Kommentare im Codex-Stil';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Warnung: Das Schreiben verzweigter Geschichten erfordert ernsthafte Konzentration und Planung. Es handelt sich um eine sehr schwierige Art. Nur für erfahrene Autoren empfohlen.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Sie können den Vorlesemodus aktivieren, indem Sie auf dem Lesebildschirm in der Symbolleiste auf das Lautsprechersymbol klicken. Die App liest Ihnen den Abschnitt laut vor. Sie können die Lesegeschwindigkeit und Lautstärke anpassen. Ihr Fortschritt wird automatisch gespeichert.';

  @override
  String get kategoriOlustur => 'Kategorie erstellen';

  @override
  String get premiumexpirydate => 'premiumExpiryDate';

  @override
  String get premiumSubscriptionProductNot =>
      'Premium-Abonnementprodukt nicht gefunden';

  @override
  String get buOzellikSuAn =>
      'Diese Funktion ist derzeit vom Administrator deaktiviert.';

  @override
  String get premiumBenefits => 'Premium-Vorteile';

  @override
  String get katiliSimdiAnladim => 'Jetzt verstehe ich den Mörder';

  @override
  String get gemiSeniFarkEtti =>
      'Das Schiff hat dich bemerkt! Sie sind sicher mit Ihrer Familie und Ihrem Zuhause wieder vereint.';

  @override
  String get onceki => 'Zurück';

  @override
  String get satirAraligi => 'Zeilenabstand';

  @override
  String get str0Bolum => '] ?? 0 Abschnitt';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Sie können Ihren Benutzernamen, Ihre Biografie, Ihr Profil und Ihr Titelbild aktualisieren, indem Sie auf die Schaltfläche klicken.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Initialisierungsfehler: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Käufe konnten nicht wiederhergestellt werden: $e';
  }

  @override
  String get guncellendi => 'Aktualisiert';

  @override
  String get ozetBlurb => 'ZUSAMMENFASSUNG / KLAPPENTEXT';

  @override
  String get henuzAktifVeyaKayitli =>
      'Es gibt noch keine aktiven oder registrierten Ankündigungen';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Mit Codex AI können Sie KI-gestützte Chats mit Story-Charakteren führen. Das KI-Modell funktioniert direkt auf Ihrem Gerät (Codex AI 2B), benötigt kein Internet und Ihre Daten verlassen Ihr Gerät nicht. Sie können über die Story-Detailseite auf den Charakter-Chat zugreifen.';

  @override
  String get gencKizEdebiyati => 'Literatur für junge Mädchen';

  @override
  String get coinbalance => 'CoinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Audioabschnitt: $titleController.text ($formattedTime)';
  }

  @override
  String get tumunuGor => 'Alle anzeigen >';

  @override
  String get bilgiler => 'INFORMATIONEN';

  @override
  String get aksam => 'Abend';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Geben Sie Ihre E-Mail-Adresse ein, um einen Link zum Zurücksetzen des Passworts zu erhalten.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Kapitel ($count.length)';
  }

  @override
  String get bilinmiyor => 'UNBEKANNT';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Untersuchen Sie Ihre Leserschaft, Interaktionen und das Wachstumsdiagramm Ihrer Geschichte.';

  @override
  String get kaydirarakHikayeKesfet =>
      'Entdecken Sie Geschichten durch Wischen';

  @override
  String get dil => 'SPRACHE *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Audio-Setup-Fehler: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Ästhetische Lesethemen';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] hat seinen Beitrag kommentiert: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'Die digitale Welt der Literatur und Fantasie';

  @override
  String get vitrinIcerik => 'SHOWCASE & INHALT';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Audiofolge: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'MANAGEMENT-MENÜ';

  @override
  String get ozelKoleksiyonlar => 'Spezialsammlungen';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter =>
      'Geben Sie ein Tag ein und drücken Sie die Eingabetaste';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Fehler beim Zurücksetzen des Badges: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle – Neues Kapitel!';
  }

  @override
  String get characterThoughts => 'Charaktergedanken';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. KAPITEL';
  }

  @override
  String hataOlustu(String error) {
    return 'An error occurred: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName-Diskussion – Codex';
  }

  @override
  String get fiyatUsd => 'Preis (\$ USD)';

  @override
  String get gunBatimi => 'Sonnenuntergang';

  @override
  String get netKazanc => 'Nettogewinn';

  @override
  String get onceAnalizEderim => 'Ich analysiere zuerst';

  @override
  String get kapiCalma => 'Türklopfen';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Als alle Türen geschlossen waren, begannen Sterne durch die Fenster zu leuchten.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Alter 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Verfolgen Sie Ihren Kontostand und verwalten Sie Ihre Zahlungsanfragen.';

  @override
  String get kapagiDegistir => 'Abdeckung ersetzen';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Apple-Anmeldefehler: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Fehler beim Speichern des vollständigen Profils: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSE] ProfileCheckWrapper -> AuthScreen wird zurückgegeben';

  @override
  String get abonelereOzelAvantajlar => 'Besondere Vorteile für Abonnenten:';

  @override
  String get cinsiyetDagilimi => 'GESCHLECHTERVERTEILUNG';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Spezielles Boss-Abzeichen, das in Kommentaren und im Profil glänzt';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Spieler-Entsorgungsfehler: $e';
  }

  @override
  String get youCanCreateReading =>
      'Sie können Leselisten über Ihr Profil oder den Abschnitt „Erkunden“ erstellen. Erstellen Sie thematische Sammlungen, um sie mit anderen Benutzern zu teilen (z. B.';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Fehler beim Laden des Editors: $e';
  }

  @override
  String get yazarStudyosu => 'Autorenstudio';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Erfahren Sie, wie Ihre Daten verarbeitet werden.';

  @override
  String get yoneticiPaneliCodex => 'Admin-Panel – Codex';

  @override
  String get aliciBulunamadi => 'Käufer nicht gefunden';

  @override
  String get buHikayeyiVeDiger =>
      'Um diese Geschichte und andere Kapitel zu lesen, melden Sie sich bitte bei Ihrem Codex-Konto an.';

  @override
  String get hikayeSayfasindaki => '👑 Auf der Story-Seite';

  @override
  String get epostaniziDogrulayin => 'Bestätigen Sie Ihre E-Mail';

  @override
  String get yanitAlinamadi => 'Keine Antwort erhalten.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Fehler beim Teilen: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Abonnementeinstellungen verwalten';

  @override
  String bolumI1(Object i) {
    return 'Abschnitt $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Die Chat-Engine konnte nicht gestartet werden. Bitte versuchen Sie es erneut, indem Sie die Anwendung schließen und wieder öffnen.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug:ProviderData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium bietet mit einem monatlichen Abonnement die folgenden Vorteile:\\n\\n• Werbefreies Erlebnis\\n• 45 Codex-Münzen jeden Monat\\n• Spezielles Premium-Badge für Ihr Profil und Ihre Kommentare\\n\\nDas Abonnement wird über Google Play verwaltet.';

  @override
  String get emailDeVerificacoReenviado =>
      'Bestätigung per E-Mail. Überprüfen Sie Ihre Eingangstür.';

  @override
  String get francais => 'frençais';

  @override
  String get yetersizCodexCoinBakiyesi => 'Unzureichendes Codex-Münzguthaben.';

  @override
  String get bolumdekiDigerOkurlar => 'Andere Leser in der Rubrik';

  @override
  String get kategorisiz => 'Nicht kategorisiert';

  @override
  String get yasGruplari => 'ALTERSGRUPPEN';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Monatliche Abonnementgebühr (Codex Coin):';

  @override
  String get isaret => 'Zeichen';

  @override
  String get parazitFiltresi => 'Rauschfilter';

  @override
  String paragrafIndex1(int index) {
    return 'Absatz #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 Ausgewogener Fluss';

  @override
  String get okumaEkranindaBirMetin =>
      'Wählen Sie auf dem Lesebildschirm einen Text aus, indem Sie ihn dann lange drücken';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Sie können die Story auf Ihrem Gerät speichern, indem Sie auf der Story-Detailseite auf die Schaltfläche „Herunterladen“ klicken. Heruntergeladene Geschichten können ohne Internetverbindung gelesen werden. Sie können auf alle Geschichten zugreifen, die Sie über die Registerkarte „Bibliothek“ > ​​„Downloads“ heruntergeladen haben.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Stream folgen Fehler: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Ich analysiere die Situation und versuche zu verstehen, warum';

  @override
  String get ilkYorumuSenYaz =>
      'Seien Sie der Erste, der einen Kommentar abgibt! ✨';

  @override
  String get erisimi => 'Zugang';

  @override
  String get codexcoins => 'CodexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Fehler bei der Authentifizierungsstatusprüfung: $e';
  }

  @override
  String get eBasin => 'Drücken Sie .';

  @override
  String get kaydetVeUygula => 'SPEICHERN UND ANWENDEN';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Kommentar';
  }

  @override
  String get biyografiHakkimda => 'Biografie / Über mich';

  @override
  String get kararlilikVeGuc => 'Entschlossenheit und Stärke';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Unterstützen Sie die Geschichte frühzeitig und sichern Sie sich besondere Privilegien!';

  @override
  String get characteranalysis => 'Charakteranalyse';

  @override
  String get edebiEstetikYaziTipleri =>
      'Literarische und ästhetische Schriftarten';

  @override
  String paragraphsidxviews(Object idx) {
    return 'Absätze.$idx.views';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) Minuten/Benutzer';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 Spanisch (Español)';

  @override
  String get pasif => 'PASSIV';

  @override
  String get studyodanCik => 'Das Studio verlassen?';

  @override
  String get hedefKitleyiSecin => 'Wählen Sie Ihre Zielgruppe';

  @override
  String get yuzlesirimDogrudanKonusurum =>
      'Ich konfrontiere, ich spreche direkt';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($stories.length Ergebnis)';
  }

  @override
  String get takipEdiliyor => 'GEFOLGT WERDEN';

  @override
  String get premiumAvantajlari => 'Premium-Vorteile';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Sie können sofort mit dem Schreiben beginnen, indem Sie die von uns markierten Stellen berühren!';

  @override
  String get isminiSuAnGeri => 'Sie können Ihren Namen sofort zurückbekommen.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(likes) Gefällt mir';
  }

  @override
  String get henuzYeniBirAktivite => 'Es gibt noch keine neuen Aktivitäten.';

  @override
  String get str3544Yas => '35 - 44 Jahre';

  @override
  String get francais1 => '🇫🇷Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Wenn Sie Ihre Kapitel regelmäßig veröffentlichen und auf die Kommentare Ihrer Leser reagieren, erhöht sich die Entdeckungsrate Ihrer Geschichte um 60 %.';

  @override
  String get gecersizDugum => 'Ungültiger Knoten!';

  @override
  String get okuyucuSayfasi => 'Leserseite';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Cache-ClearAll-Fehler: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Kategorie umbenennen';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'Bestätigungs-E-Mail erneut senden';

  @override
  String get authorispremium => 'AutorIstPremium';

  @override
  String get llBeDirectedTo => 'Sie werden zum Coin Store weitergeleitet.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Das Admin-Panel steht nur Systemadministratoren zur Verfügung. Sie haben keine Berechtigung, auf diese Seite zuzugreifen.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Fehler beim Abrufen von Benutzerbeiträgen: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return 'vor $diff.inDays ~/ 365 Jahren';
  }

  @override
  String get paragraphindex => 'AbsatzIndex';

  @override
  String get yeniPaketEkle => 'Neues Paket hinzufügen';

  @override
  String get coin => 'Münze';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Sehen und hören Sie sich die eindrucksvollsten Zitate und Audiotrailer der Geschichten im Rollenformat an.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName hat eine neue Geschichte veröffentlicht: $storyTitle';
  }

  @override
  String get buycoins => 'buyCoins';

  @override
  String get henriFrancais => 'Henri (Français)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Systemverwaltungs- und Kontrollstation';

  @override
  String get hikayeBulunamadi => 'Keine Geschichte gefunden.';

  @override
  String get italyancaIt => 'Italienisch (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Umsatztipp: Ihre Conversion-Rate beträgt $conversionRate.toStringAsFixed(1) %! Erwägen Sie eine Anpassung der Kapitelpreise von 5 auf 8 Münzen, um den Nettogewinn um fast 60 % zu steigern.';
  }

  @override
  String get karakterAdiYazipEnter =>
      'Geben Sie den Namen des Charakters ein und geben Sie die Eingabetaste ein';

  @override
  String get arapca => '🇸🇦 Arabisch (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Möchten Sie alle Kapitel mit $price-Münzen freischalten? (20 % Rabatt!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Schreibstudio - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Passwort konnte nicht erstellt werden: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Münze / Kapitel';
  }

  @override
  String get bildirimlerCodex => 'Benachrichtigungen – Codex';

  @override
  String get okumaModuTercihi => 'LESEMODUS-PRÄFERENZ';

  @override
  String get ilkBolumeTiklaVe =>
      'Klicken Sie auf das erste Kapitel und beginnen Sie, Ihre Geschichte zu erzählen.';

  @override
  String get istatistik => 'STATISTIK';

  @override
  String get suresiDoldu => 'ABGELAUFEN';

  @override
  String get epostaGonder => 'E-Mail senden';

  @override
  String get newProfileFrameUnlocked => 'Neuer Profilrahmen freigeschaltet!';

  @override
  String get coinMagazasiCodex => 'Münzladen – Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length zur Sammlung hinzugefügt';
  }

  @override
  String get sistemDuyurusu => 'Systemankündigung';

  @override
  String get hikayeOzeti => 'ZUSAMMENFASSUNG DER GESCHICHTE';

  @override
  String get spirituel => 'spirituell';

  @override
  String get herAyHesabinizaOtomatik =>
      'Jeden Monat werden Ihrem Konto automatisch 45 Codex-Münzen gutgeschrieben.';

  @override
  String get henuzCody => 'Cody schon';

  @override
  String get sagUstMenudekiCekmece =>
      'Aus dem Schubladenmenü im Menü oben rechts';

  @override
  String get oGeceSokakLambalari =>
      'Die Straßenlaternen gingen in dieser Nacht nie aus. Aber die Dunkelheit war schärfer als je zuvor. Ich wusste nicht, was mich erwartete ...';

  @override
  String get ingilizceEnglish => '🇬🇧 Englisch';

  @override
  String get goToProfileSettings1 =>
      'Gehen Sie zu Profil > Einstellungen > Kontoverwaltung, um Ihr Konto dauerhaft zu löschen. Eine Passwortverifizierung ist erforderlich. Diese Aktion kann nicht rückgängig gemacht werden und alle Ihre Geschichten, Kommentare und Daten werden dauerhaft entfernt.';

  @override
  String get birDildeYazinTek =>
      'Schreiben Sie in einer Sprache und es wird mit einem Klick automatisch in alle Sprachen übersetzt.';

  @override
  String get yourPremiumMembershipIs =>
      'Ihre Premium-Mitgliedschaft ist aktiv!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSE] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$isProfileLoaded';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Fehler bei der Profilbildauswahl: $e';
  }

  @override
  String get editorunSeckileri => 'Tipps des Herausgebers';

  @override
  String get begeniOrani => 'Like-Rate';

  @override
  String get someChaptersInOriginal =>
      'Einige Kapitel in den Geschichten der Originalserie sind möglicherweise gesperrt. Sie können sie freischalten, indem Sie Münzen ausgeben. Wenn Sie auf ein gesperrtes Kapitel tippen, wird der erforderliche Münzbetrag angezeigt. Wenn nicht';

  @override
  String get kaderiniSec => 'WÄHLE DEIN SCHICKSAL';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Fehler beim Speichern der Benachrichtigung: $e';
  }

  @override
  String get yazarBulunamadi => 'Autor nicht gefunden.';

  @override
  String get diplomatikBirSekildeCozum =>
      'Ich werde diplomatisch eine Lösung finden';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Benutzerprofil-Synchronisierungsfehler: $e';
  }

  @override
  String get hizliEmojiEkle => 'Schnell-Emoji hinzufügen:';

  @override
  String get latestversion => 'neuesteVersion';

  @override
  String get buKanalUygulamaIci =>
      'Dieser Kanal ist für In-App-Benachrichtigungen vorgesehen.';

  @override
  String get kilicDogrudanVeGuclu => 'Schwert – direkt und kraftvoll';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Fehler beim Laden des Benutzerprofils: $e';
  }

  @override
  String get suresiz => 'Auf unbestimmte Zeit';

  @override
  String get duyurular => 'ANKÜNDIGUNGEN';

  @override
  String get bilinmeyenYazar => 'Unbekannter Autor';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Sie können Leselisten auf Ihrer Profilseite oder im Abschnitt „Erkunden“ erstellen. Sie können thematische Listen erstellen und diese mit anderen Benutzern teilen (z. B.';

  @override
  String get gizliSehir => 'Geheime Stadt';

  @override
  String get toUpdateYourUsername =>
      'um Ihren Benutzernamen, Ihre Biografie, Ihr Profilfoto und Ihr Titelbild zu aktualisieren.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Coin';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Seltsame Geräusche, die von den Bäumen kommen, machen einem Angst. Was wirst du tun?';

  @override
  String get kesfetCodex => 'Entdecken – Codex';

  @override
  String get cevriliyor => 'Übersetzen...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsVerdiente Münzen';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Preis ($currencySym)';
  }

  @override
  String get grossCoins => 'Bruttomünzen';

  @override
  String get linkDeRedefinicoEnviado =>
      'Link zur Neudefinition wurde für email gesendet. Überprüfen Sie, ob es sich um Spam handelt.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'Ein friedliches Leben mit geliebten Menschen';

  @override
  String get immersifKaydirma => 'Immersiver Wandel';

  @override
  String get platformPayi30 => 'Plattformanteil (30 %)';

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
  String get issizSahil => 'Einsame Küste';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'Profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Papier';

  @override
  String get ozetHizliAksiyon => 'Zusammenfassung und schnelles Handeln';

  @override
  String get profilEkraninizda => 'Auf Ihrem Profilbildschirm';

  @override
  String get enCokBegeniAlan => 'Die beliebtesten Autoren';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$currentUserId';
  }

  @override
  String get topluMesaj => 'Massennachricht';

  @override
  String get ask => '#Liebe';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title – Verwalten – Codex';
  }

  @override
  String get silindi => ']!) (Gelöscht)';

  @override
  String get etkilesim => 'INTERAKTION';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() – Entdecken – Codex';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Sie haben keine veröffentlichte Geschichte. Cody auch unabhängig';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Über den Button können Sie jeden gewünschten Autor einladen.';

  @override
  String get platformOzeti => 'ZUSAMMENFASSUNG DER PLATTFORM';

  @override
  String get sessizOkumaOdasiSilent => 'Stiller Lesesaal (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Hallo, ich bin $characterName. Das ist meine Stimme.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Sie können die Anwendungssprache im Abschnitt Profil > Einstellungen > Sprache zwischen Türkisch, Englisch oder anderen unterstützten Sprachen ändern.';

  @override
  String get kesifAkisi => 'Discovery-Stream';

  @override
  String get str14GunlukOkumaGrafigi => '14-Tage-Lesetabelle';

  @override
  String get marsGunlukleri => 'Mars-Chroniken';

  @override
  String get ruscaRu => 'Russisch (RU)';

  @override
  String get str2534Yas => '25 - 34 Jahre';

  @override
  String get sikSorulanSorular => 'Häufig gestellte Fragen';

  @override
  String get sicakKumlarVeUcsuz =>
      'Warmer Sand und endloses Meer ... Am Horizont ist eine Silhouette zu sehen.';

  @override
  String get toplamOkunma => 'Gesamtzahl der Lesevorgänge';

  @override
  String genderprofiledata(Object profileData) {
    return '- Geschlecht=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Um den Autor zu abonnieren, abonnieren Sie ihn bitte über die Codex-Mobilanwendung.';

  @override
  String get tiktokKullaniciAdi => 'TikTok-Benutzername';

  @override
  String get kapali => 'Geschlossen';

  @override
  String get kapakResmiIcin169 =>
      'Für das Titelbild wird empfohlen, ein hochauflösendes Bild mit einem Seitenverhältnis von 16:9 (Breitbild) zu wählen (Beispiel: 1920 x 1080 Pixel).';

  @override
  String get emelKadin => 'Emel (weiblich)';

  @override
  String get esyazar => 'Co-Autor';

  @override
  String get profilepic => 'Profilbild';

  @override
  String failedToUpdateUser(Object e) {
    return 'Benutzerzähler in CompleteProfileScreen konnte nicht aktualisiert werden: $e';
  }

  @override
  String get onYourProfileScreen => 'Tippen Sie auf Ihrem Profilbildschirm auf';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Streaming-Empfehlung: %$completionRate der Leser, die das Buch bis zum Ende gelesen haben. Sie können die Cliffhanger-Raten (Neugierelement) in den ersten Kapiteln verstärken.';
  }

  @override
  String get yeniEklenenler => 'Neu hinzugefügt';

  @override
  String get insiraSeuEmailPara =>
      'Bitte senden Sie mir eine E-Mail, um einen Link zur Neudefinition zu erhalten.';

  @override
  String get authorsCanConvertA =>
      'Autoren können einen Teil der Münzeinnahmen aus ihren gesperrten Kapiteln in echtes Geld umwandeln. Auf Ihrem Wallet-Bildschirm können Sie Ihre Bruttoeinnahmen, Steuerabzüge und Nettoeinnahmen sehen. Sobald Sie den Mindestbetrag erreicht haben, können Sie einen Auszahlungsantrag stellen.';

  @override
  String get enCokYorumAlan => 'AUTOREN MIT DEN MEISTEN KOMMENTAREN';

  @override
  String get abonelik => 'ABONNEMENT';

  @override
  String get tekrarGonderSecondss => 'Erneut senden (secondss)';

  @override
  String get appleAppStoreGuvenli =>
      'Sicheres Bezahlen im Apple App Store (StoreKit)';

  @override
  String get cince => '🇨🇳 Chinesisch (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Herzlichen Glückwunsch! Sie sind der offizielle Angel Investor von $widget.storyTitle geworden!';
  }

  @override
  String get okumakIcinGirisYapin => 'Zum Lesen anmelden';

  @override
  String get yayindanAl => 'Abrufen';

  @override
  String get oglu => 'Sohn';

  @override
  String get stratejikOyunlarOynarim => 'Ich spiele strategische Spiele';

  @override
  String tokenHatasiE(Object e) {
    return 'Token-Fehler: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '\$-Münzen';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Wählen Sie für jeden Charakter eine andere Stimme. Beim TTS-Vorlesen werden Dialoge automatisch mit der gekoppelten Stimme vorgelesen.';

  @override
  String get kizi => 'Tochter';

  @override
  String get hazirDegradeTemalari => 'Fertige Verlaufsthemen';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.length Absatz';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Fehler beim Bibliotheksvorgang: $e';
  }

  @override
  String get ayarlarCodex => 'Einstellungen – Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Erhöhen Sie Ihr Nettoeinkommen um 60 % durch Erhöhung';

  @override
  String get telifSecin => 'Wählen Sie Urheberrecht aus';

  @override
  String get anaKategori => 'Hauptkategorie';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Beispiel: 1 Woche früher Zugang zu neuen Episoden, das Recht, den Charakter zu benennen ...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Fehler bei der Wechselkursabhebung: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Plattformfehler (Musik): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: Zeitüberschreitung bei der Initialisierung nach 15 Sekunden';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Nutzen Sie die Option. Die von Ihnen blockierten Benutzer können unter Einstellungen > Blockierte Benutzer verwaltet werden.';

  @override
  String get okunmaOrani => 'Leserate';

  @override
  String get brutKazanc => 'Bruttoeinkommen';

  @override
  String get amerikaBirlesikDevletleri => 'Vereinigte Staaten';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Sie können Ihren Benutzernamen alle 2 Wochen ändern. Innerhalb von 2 Wochen können Sie Ihren alten Namen zurückbekommen.';

  @override
  String get cormorantGaramond => 'Kormoran Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Fehler im Benachrichtigungsdienst: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'E-Mail erfolgreich bestätigt!';

  @override
  String get kufur2 => 'fluchen2';

  @override
  String get telifHakki => 'URHEBERRECHT';

  @override
  String get konumSehir => 'Standort/Stadt';

  @override
  String get gorselYuklenemedi => 'Das Bild konnte nicht geladen werden';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Es wurden noch keine Episoden veröffentlicht oder aufgenommen';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: Überprüfung der Anforderungen fehlgeschlagen oder Zeitüberschreitung: $e';
  }

  @override
  String get tartismalarCodex => 'Diskussionen – Codex';

  @override
  String get yazarlikAraclari => 'SCHREIBWERKZEUGE';

  @override
  String get kapi => 'Tür';

  @override
  String get birArkadasinSeniHayal =>
      'Ein Freund hat dich enttäuscht. Was auch immer du tust?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Schreiben Sie je nach Wahl des Lesers zwei verschiedene Enden.';

  @override
  String get coinSales => 'Münzen & Verkauf';

  @override
  String get ucretsizEser => 'Freie Arbeit';

  @override
  String hataOlustuE1(Object e) {
    return 'Fehler aufgetreten: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Bis später! 👋';

  @override
  String get iletisim => 'Kontakt';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Fehler beim Hochladen des Fotos: $e';
  }

  @override
  String get telifHakkiLisansi => 'Urheberrechtslizenz';

  @override
  String get muzikBittiVeDurdu => 'Die Musik endete und verstummte.';

  @override
  String get altMenudeki => 'Im Untermenü';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Link zum Zurücksetzen an email gesendet. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Unbekannter Benutzer';

  @override
  String get seninleEtkilesimeGecti => 'mit Ihnen interagiert';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'DATUM: $formatDate(data[';
  }

  @override
  String get str1317Yas => '13 - 17 Jahre';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Sie können die Geschichte zu Ihrer Bibliothek hinzufügen, indem Sie auf die Schaltfläche klicken. Ihre Bibliothek besteht aus zwei Teilen: Leseliste (von Ihnen gespeicherte Geschichten) und Downloads (Geschichten, die Sie zum Offline-Lesen heruntergeladen haben).';

  @override
  String get paraCekmeTalepleri => 'Auszahlungsanfragen';

  @override
  String get silver1 => 'Silber';

  @override
  String get basliksiz => 'OHNE TITEL';

  @override
  String get enCokBegenilenler => 'AM MEISTEN GEFÄLLT';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Speicherfehler: $response.error';
  }

  @override
  String get tanitimlar => '🎬 Aktionen';

  @override
  String get ortakYazarAraEkle => 'Co-Autoren suchen und hinzufügen';

  @override
  String get yazarlikStudyosu => 'Schreibstudio';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Ich werde versuchen, die Situation diplomatisch zu lösen.';

  @override
  String get ozelLinkBasligi => 'Benutzerdefinierter Linktitel';

  @override
  String get okuyucuReaksiyonlariDuygu => 'LESERREAKTIONEN (EMOTION)';

  @override
  String profileInitErrorE(Object e) {
    return 'Profil-Init-Fehler: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Der Sponsoringprozess konnte nicht abgeschlossen werden. Möglicherweise sind nicht genügend Mittel vorhanden.';

  @override
  String get hikayeyiYayinla => 'Veröffentlichen Sie die Geschichte';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Stoppfehler: $e';
  }

  @override
  String get yazarTavsiyesi => 'Empfehlung des Autors';

  @override
  String get henuzBirOrtakYazar =>
      'Es wurden noch keine Co-Autoren hinzugefügt.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Das Abonnement wird über den App Store verwaltet. Es verlängert sich automatisch, sofern es nicht mindestens 24 Stunden vor Ablaufdatum gekündigt wird.';

  @override
  String get maraton => 'Marathon';

  @override
  String get characterdescription => 'Charakterbeschreibung';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Soll die Figur das alte Schloss betreten oder in den Wald fliehen?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Beginnen Sie das Gespräch, indem Sie die erste Nachricht senden!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Fesselnde Mystery- und Thrillergeschichten vor dem Schlafengehen';

  @override
  String get yayinlananHikayeler => 'Veröffentlichte Geschichten';

  @override
  String get newprofileimage => 'newProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Schritt $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Nutzen Sie die Option. Ihr Zitat wird als stilvolles Bild mit dem Story-Cover erstellt und Sie können es in den sozialen Medien teilen.';

  @override
  String get cokDilliDuyuruSistemi => 'Mehrsprachiges Ankündigungssystem';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Bringen Sie Ihr Leseerlebnis auf die nächste Stufe';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Story • $fmt(followers) Follower';
  }

  @override
  String get hizliAtlanan => '⚡ Schnell überspringen';

  @override
  String get profilCodex => 'Profil – Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Ästhetische Lesethemen und Pastellmodi';

  @override
  String usernameprofiledata(Object profileData) {
    return '- Benutzername=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Arbeitspreiseinstellungen';

  @override
  String get askinBinbirTonu => 'Tausend Schattierungen der Liebe';

  @override
  String get fransizcaFr => 'Französisch (FR)';

  @override
  String get kaldir => 'Entfernen';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Showcase: $count / 5';
  }

  @override
  String get premiumprovider => 'premiumProvider';

  @override
  String get secenekA => 'Option A';

  @override
  String get incele => 'Rezension';

  @override
  String get enviamosUmLinkDe =>
      'Senden Sie uns einen Link zur Überprüfung an email. Überprüfen Sie, ob Ihr Spam-Eingang erfolgt ist und klicken Sie auf keinen Link.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Diskussionen sind ein Forumsbereich, in dem Community-Mitglieder über Geschichten oder allgemeine Themen posten können. Sie können Beiträge erstellen, kommentieren, Beiträge anderer liken und ihnen beitreten.';

  @override
  String get haftaninEnIyileri => 'DAS BESTE DER WOCHE';

  @override
  String get acikTema => 'Öffnen Sie das Thema';

  @override
  String get turkiye => 'Türkei';

  @override
  String get sesli => 'Laut';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Du dachtest, du wärst gefangen, aber du befindest dich in einer fortschrittlichen Untergrundstadt ...';

  @override
  String get ispremiumonly => 'isPremiumOnly';

  @override
  String get enAktifAksam => 'Am aktivsten: Abends';

  @override
  String get gezinmekIcinYonTuslari => 'Pfeiltasten/Leertaste zum Navigieren';

  @override
  String get narrationBasariylaYuklendi => 'Erzählung erfolgreich hochgeladen!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$DateTime.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Fehler bei der Bildauswahl: $e';
  }

  @override
  String get topluSistemMesaji1 => 'BULK-SYSTEMMELDUNG';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'Absätze.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'Zeitreise';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Konfigurations-Abhörfehler: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Markierung hinzugefügt: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSE] ProfileCheckWrapper -> Zurückkehrendes Ladegerüst';

  @override
  String get kullaniciDilDagilimi => '🌐 VERTEILUNG DER BENUTZERSPRACHE';

  @override
  String get hikayeninBirSonrakiBolumunde =>
      'Was passiert als nächstes in der Geschichte?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Sie können dem Autorenabonnementsystem beitreten und Ihre Bewerbung einreichen, um Unterstützung von Ihren Lesern zu erhalten. Ihre Bewerbung wird von Administratoren geprüft.';

  @override
  String get bagimsizCody => 'Unabhängiger Cody';

  @override
  String konumHatasiE(Object e) {
    return 'Standortfehler: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Für die Heatmap ist noch kein Abschnitt veröffentlicht.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Der Link zum Zurücksetzen des Passworts wurde an email gesendet. Überprüfen Sie Ihren Posteingang und Spam-Ordner.';

  @override
  String get yazmayaDevamEtmekIcin =>
      'Klicken Sie hier, um mit dem Schreiben fortzufahren';

  @override
  String get yorumunuBegendi => ' mochte deinen Kommentar.';

  @override
  String get studyoAraclari => 'Studio-Tools';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Die Dunkelheit naht, Sie müssen vorbereitet sein.';

  @override
  String get turkce => '🇹🇷 Türkisch';

  @override
  String get yeniKoleksiyonOlustur => 'Neue Sammlung erstellen';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Herzlichen Glückwunsch! Du hast den verlorenen Schatz tief im Wald gefunden und bist reich geworden.';

  @override
  String get yazarAbonesi => 'AUTOR-ABonnent';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Gehen Sie zur Profilseite des Benutzers, den Sie blockieren möchten, und über das Menü';

  @override
  String get ozelLinkUrl => 'Benutzerdefinierte Link-URL';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Fehler bei der Bibliotheksüberprüfung: $e';
  }

  @override
  String get str1Bolum1 => 'Teil 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Firebase konnte nicht initialisiert werden – Authentifizierung wird übersprungen';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] hat Ihren Beitrag zitiert: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun =>
      'Vermittler – mögen alle glücklich sein';

  @override
  String get turkceAhmetemel => 'Türkisch (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Codex-Nutzungsbedingungen und Community-Richtlinien.';

  @override
  String get coinGelir => 'Münze & Einkommen';

  @override
  String get devamEtmekIcinRecord => 'Aufzeichnen\\um fortzufahren.';

  @override
  String get hazirlaniyor => 'Wir machen uns bereit...';

  @override
  String get moderasyonBasvuru => 'MODERATION & ANWENDUNG';

  @override
  String get codexAiLetsYou =>
      'Mit Codex AI können Sie mithilfe künstlicher Intelligenz mit Story-Charakteren chatten. Das KI-Modell (Codex AI 2B) läuft vollständig auf Ihrem Gerät, erfordert keine Internetverbindung und Ihre Daten verlassen niemals Ihr Telefon. Greifen Sie über die Story-Detailseite auf den Charakter-Chat zu.';

  @override
  String get iniKesfet => 'Entdecken';

  @override
  String get platformIstatistikleri => 'Plattformstatistiken';

  @override
  String get charactername => 'Charaktername';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Löschen Sie Ihr Konto dauerhaft. Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get sadeceAbonelerIcin => 'Nur für Abonnenten';

  @override
  String get buyuBilgiGuctur => 'Magie – Wissen ist Macht';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Einige Kapitel in den Geschichten der Originalserie sind möglicherweise gesperrt. Sie können diese Abschnitte öffnen, indem Sie Münzen ausgeben. Wenn Sie auf einen gesperrten Bereich klicken, wird die erforderliche Menge an Münzen angezeigt. Wenn Sie nicht über genügend Guthaben verfügen, besuchen Sie den Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Interessen und Genres';

  @override
  String get ozelAbonelikSistemiIle =>
      'Generieren Sie Einnahmen mit einem speziellen Abonnementsystem.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle – Erstellt mit Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Insgesamt $sortedEntries.length Andere Sprache';
  }

  @override
  String get firstappearance => 'erster Auftritt';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Das Publikum begeistern';

  @override
  String get toplamOkunma1 => 'GESAMTLESUNGEN';

  @override
  String get secenekEklenmemisYolKesik =>
      'Keine Optionen hinzugefügt (Sackgasse)';

  @override
  String get oGeceSokakLambalari1 =>
      'Die Straßenlaternen gingen in dieser Nacht nie aus. Aber die Dunkelheit war schärfer als je zuvor.';

  @override
  String get ask1 => 'Liebe';

  @override
  String get hikayenizeCarpiciBirIsim =>
      'Geben Sie Ihrer Geschichte einen aussagekräftigen Namen';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'SPEZIELLE NACHRICHT FÜR $userName';
  }

  @override
  String get henuzBirBolumYok => 'Es sind noch keine Kapitel vorhanden';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabic';
  }

  @override
  String get mesajlarCodex => 'Nachrichten – Kodex';

  @override
  String get kullaniciAdiHandle => 'Benutzername (@handle)';

  @override
  String get appStoreUzerinden => 'über den App Store';

  @override
  String get anaKarakterler => 'Hauptcharaktere';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost Münze';
  }

  @override
  String get baslik => 'TITEL *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Der Autor wird das nächste Kapitel entsprechend der Option mit den meisten Stimmen schreiben! ($poll.totalVotes abgegebene Stimmen)';
  }

  @override
  String get efektlerUygulaniyor => 'Effekte werden angewendet...';

  @override
  String get muzikManuelOlarakDurduruldu => 'Die Musik wurde manuell gestoppt.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Schreiben Sie eine kurze Beschreibung, die die Leser anzieht. Dies ist der Präsentationstext für Ihre Geschichte ...';

  @override
  String get hikayeTaslagaAlindi => 'Geschichte entworfen';

  @override
  String hataEmessage(Object e) {
    return 'Fehler: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(Motor konnte nicht gestartet werden)';

  @override
  String get icgudumeGuvenirim => 'Ich vertraue meinem Instinkt';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Mit $coinCost Coin freischalten';
  }

  @override
  String get kahramaninZihninden => 'AUS DEM GEIST DES HELDEN';

  @override
  String get enCokOkunanlar => 'AM MEISTEN GELESEN';

  @override
  String get birKullanici => 'ein Benutzer';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Ja! Als Autor können Sie Ihren Kapiteln Sprachnotizen hinzufügen. Leser können sich beim Lesen des Kapitels die Sprachnotiz des Autors anhören. Diese Funktion stärkt die Bindung zwischen Leser und Autor.';

  @override
  String get fransizcaFrancais => '🇫🇷 Französisch (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Fehler beim Laden der Konfiguration: $e';
  }

  @override
  String get populerYazarlar => 'Beliebte Autoren';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Schreiben Sie neue Belletristik, leiten Sie Kapitel und vergrößern Sie Ihre Leserschaft.';

  @override
  String yorumHatasiE(Object e) {
    return 'Kommentarfehler: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Leidenschaftliche Lieben, unvergessliche Begegnungen und intensive Emotionen';

  @override
  String get premiumOnly => 'Nur Premium';

  @override
  String get seniEnIyiTanimlayan => 'Welches Merkmal definiert Sie am besten?';

  @override
  String get uyeliginizAktif => 'Ihre Mitgliedschaft ist aktiv';

  @override
  String get cografiKonum => 'GEOGRAPHISCHE LAGE';

  @override
  String get kararNoktasi => 'ENTSCHEIDUNGSPUNKT';

  @override
  String get example1WeekEarly =>
      'Beispiel: 1 Woche früher Zugriff auf Kapitel, Rechte zur Benennung von Charakteren ...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Verwenden Sie den linken Bereich, um Nachrichten zu senden oder eine neue Konversation zu eröffnen.';

  @override
  String get editorunVitrini => 'SCHAUFENSTER DER REDAKTION';

  @override
  String get paylastiginBirSeyiBegendi =>
      'Mir hat etwas gefallen, das Sie geteilt haben';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Sie können nicht mit diesem Benutzer interagieren.';

  @override
  String get str0Coin => '] ?? 0 MÜNZE';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count Benutzer (%$percentage.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'um Hilfe rufen';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Magische Königreiche, Drachen und legendäre Reisen';

  @override
  String get bolumBitirmeOrani => 'Abschlussrate der Abteilung';

  @override
  String get yetersiz => 'UNGENÜGEND';

  @override
  String get alintiBegeni => 'Zitieren / Liken';

  @override
  String get sonAktiviteler => 'NEUESTE AKTIVITÄTEN';

  @override
  String get codexOrijinal => 'CODEX ORIGINAL';

  @override
  String get ingiltere => 'England';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Erhöhen Sie Ihre Glaubwürdigkeit, indem Sie ein Abzeichen für verifizierte Autoren erhalten.';

  @override
  String get gunlukOkuma => 'Tägliche Lektüre';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Senden Sie ansprechende Benachrichtigungen mit Emojis, um Benutzer für die App zu gewinnen.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Fügen Sie am Ende des Abschnitts eine Umfrage hinzu, in der die Leser abstimmen können.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Textextraktionsfehler: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Ausgabefehler: $e';
  }

  @override
  String get yasDagilimi => '🎂 ALTERSVERTEILUNG';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Einkommenstipp: Ihre Conversion-Rate liegt bei $conversionRate.toStringAsFixed(1) %! Münzkosten pro Episode: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Premium-Statusprüfung fehlgeschlagen: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 GESCHLECHTERVERTEILUNG';

  @override
  String get birKullanici1 => 'Ein Benutzer';

  @override
  String get henuzBirMesajlasmaGecmisi =>
      'Es gibt noch keinen Nachrichtenverlauf.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM-Listener-Fehler: $e';
  }

  @override
  String get normalBolumUcreti => 'Normale Abschnittsgebühr';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Die Beschreibung der Geschichte wurde noch nicht hinzugefügt.';

  @override
  String get sesNetlestirme => 'Stimmklärung';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Fehler bei der Titelbildauswahl: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Zur Sammlung hinzufügen';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Gesendet!';
  }

  @override
  String get seviyeAtladin => 'Du bist aufgestiegen! 🎉';

  @override
  String get birGruptaHangiRolu => 'Welche Rolle spielen Sie in einer Gruppe?';

  @override
  String get finansMagaza => 'FINANZEN & LADEN';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Sie können zwischen Nachtmodus und Tagmodus wechseln, indem Sie den Themen-Kippschalter im Schubladenmenü im Menü oben rechts verwenden.';

  @override
  String get enCokTakipciliYazarlar => 'DIE MEISTEN GEFOLGTEN AUTOREN';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(context)!.paragraph $paragraphIndex! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Er hat seinen Teil geschenkt!';

  @override
  String get firtinaHerSeyiYok =>
      'Der Sturm hat alles zerstört. Du bist jetzt der neue Herrscher dieser Insel ...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Lesen Sie diese großartige interaktive Geschichte in der Codex-App: $storyTitle';
  }

  @override
  String get akisKayip => 'Fluss & Verlust';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Fehler beim Trendabruf: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'Es wurde noch keine Biografie hinzugefügt.';

  @override
  String get coinprice => 'Münzpreis';

  @override
  String get sonYildizGemisi => 'Das letzte Raumschiff';

  @override
  String get iyiBirBaslikVe =>
      'Ein guter Titel und eine gute Zusammenfassung ziehen Ihren Leser um 60 % mehr an. Schreiben Sie kurz und ansprechend.';

  @override
  String get profileimg => 'ProfileImg';

  @override
  String get ozgurluk => 'Freiheit';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Wenn Sie die Seite verlassen, wird Ihre Registrierung gelöscht. Bist du sicher?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Auf Ihrem Profil und in Ihren Kommentaren erscheint ein spezielles Premium-Abzeichen.';

  @override
  String get isvicre => 'Schweiz';

  @override
  String bolumDocid(Object doc) {
    return 'Abschnitt $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'AM MEISTEN KOMMENTIERT';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Die ersten Schritte des Lebens auf dem Roten Planeten.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Fehler bei der Chat-Erstellung: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Es gibt noch keine detaillierte Chronik oder Beschreibung zu dieser Region.';

  @override
  String get yukle => 'Hochladen';

  @override
  String get efsaneOlarakHatirlananBir =>
      'Mit einem Helden, der als Legende in Erinnerung bleibt';

  @override
  String get hataOlustu1 => 'Fehler aufgetreten:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Sie können ganz von vorne beginnen oder Ihre Story mithilfe unserer vorgefertigten Vorlage in Sekundenschnelle erstellen.';

  @override
  String get girisYapKayitOl => 'Anmelden / Registrieren';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Im Vordergrund empfangene Nachricht: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Raum umbenennen';

  @override
  String get onemliBilgilendirme => '⚠️ WICHTIGE INFORMATIONEN';

  @override
  String get isimsizDugum => 'Unbenannter Knoten';

  @override
  String diffindays30AyOnce(Object diff) {
    return 'Vor $diff.inDays ~/ 30 Monaten';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Aktualisieren Sie Ihr Kontopasswort sicher.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Sie haben noch keinen Leseverlauf.\\nBeginnen Sie mit dem Lesen einer Geschichte!';

  @override
  String bolumI11(Object i) {
    return 'Abschnitt $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'Riskanter Punkt der Aufgabe';

  @override
  String get gizliGucSessizceHallederim =>
      'Verborgene Macht – ich gehe ruhig damit um';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Als Sie Ihre Augen öffneten, befanden Sie sich auf einer unbekannten Insel. Es liegen zwei Wege vor Ihnen...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Willkommen, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google-Anmeldefehler: $e';
  }

  @override
  String get cikVeSil => 'Beenden und löschen';

  @override
  String get codexIkiAnaHikaye =>
      'Codex bietet zwei Hauptgeschichtenformate:\\n\\n• Normale Geschichte: Kapitel im traditionellen Buchstil schreiben.\\n• Chat-Geschichte: Geschichtenerzählen im Nachrichtenformat (Dialog im WhatsApp-Stil).\\n\\nSie können Kapitel in beiden Formaten hinzufügen, bearbeiten und veröffentlichen.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Das monatliche Codex Premium-Abonnement bietet:\\n\\n• Werbefreies Erlebnis\\n• 45 Codex-Münzen jeden Monat\\n• Exklusives Premium-Badge für Ihr Profil und Ihre Kommentare\\n\\nDas Abonnement wird über Google Play verwaltet.';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X-Benutzername';

  @override
  String get bolumSayisi => 'Anzahl der Episoden';

  @override
  String get kitaplikta => 'in der Bibliothek';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Listen Sie zwei verschiedene Entscheidungen auf, die der Leser treffen kann.';

  @override
  String get yazarOnaylariMaviTik => 'Genehmigung des Autors (blaues Häkchen)';

  @override
  String get yayinlananHikaye => 'VERÖFFENTLICHTE GESCHICHTE';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Klicken Sie oben, um Benutzern, die die Anwendung öffnen, eine besondere Ankündigung anzuzeigen.';

  @override
  String get yayinlaniyor => 'Veröffentlichung...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$preis Münze/Monat';
  }

  @override
  String get farkliHesaplaGirisYap =>
      'Mit einem anderen Konto anmelden/abmelden';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Diese Nachricht wird ausnahmslos an alle Benutzer der Plattform gesendet. Bitte vorsichtig verwenden.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Die Zeit wird knapp. Werden wir die Wahrheit finden?';

  @override
  String get yazarStudyosu1 => 'SCHREIBERSTUDIO';

  @override
  String get secki => 'AUSWAHL';

  @override
  String get danismanPlanYaparim => 'Berater – Ich mache Pläne';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Als ich am letzten Rand des Universums stand, gab es nichts mehr, worauf ich zurückblicken konnte. Nur ein Flüstern und eine leuchtende Erinnerung.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Fehler beim Hochladen der Sprachnotiz: $e';
  }

  @override
  String get herTurluSoruVe => 'Für Fragen und Anregungen';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Leichter Regen und Lofi-Rhythmus im Einklang mit den Lesern im Ruheraum';

  @override
  String get profilCodex1 => ' – Profil – Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Fehler bei der Musikwiedergabe: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Tippen Sie auf das Kommentarsymbol unten auf dem Lesebildschirm, um einen Kommentar zum Kapitel zu schreiben. Sie können auch einen Absatz auswählen, um direkt zu diesem bestimmten Abschnitt einen Inline-Kommentar zu hinterlassen.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Gestern $DateFormat.Hm().format(date)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 Augenauflage (Blaulichtfilter)';

  @override
  String get podcastTarzi => 'Podcast-Stil';

  @override
  String get tumHikayeler => 'Alle Geschichten';

  @override
  String get baslangic => 'Start';

  @override
  String get kararAnketiEkle => 'Entscheidungsumfrage hinzufügen';

  @override
  String get buttonInTheBottom =>
      'Klicken Sie im unteren Menü auf die Schaltfläche, um eine neue Story zu erstellen. Fügen Sie einen Titel, ein Titelbild, eine Kategorie, Tags und Charakterinformationen hinzu. Dann wählen Sie zwischen';

  @override
  String get dileGoreBildirimGonder => 'BENACHRICHTIGUNG NACH SPRACHE SENDEN';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Klicken Sie auf der Startseite oder im Abschnitt „Erkunden“ auf eine Story. Auf der Story-Detailseite';

  @override
  String get oGeceSokakLambalari2 =>
      'Die Straßenlaternen gingen in dieser Nacht nie aus. Aber die Dunkelheit war schärfer als je zuvor ...';

  @override
  String get interaktif => 'interaktiv';

  @override
  String get codexYazari => 'Codex-Autor';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Fehler beim Lesen von Swipes (Regeln prüfen): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Wenn Sie diesen Autor abonnieren, erhalten Sie Zugriff auf exklusive Episoden, Inhalte hinter den Kulissen und Privilegien der Autorengemeinschaft.';

  @override
  String diffinhourssOnce(Object diff) {
    return 'Vor $diff.inHourss';
  }

  @override
  String get comez => 'Anfänger';

  @override
  String get introduceTuCorreoPara =>
      'Geben Sie Ihren Bericht ein, um einen Link zur Wiederherstellung zu erhalten.';

  @override
  String get dileGoreBildirim => 'Benachrichtigung nach Sprache';

  @override
  String get topluAlimdaBolumUcreti => 'Abschnittsgebühr für den Großeinkauf';

  @override
  String get fotograf => 'Foto';

  @override
  String get donusumOrani => 'Conversion-Rate';

  @override
  String get kategoriSecin => 'Kategorie auswählen';

  @override
  String get netGelirYazaraKalan => 'Nettoeinkommen (Rest an den Autor)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'In Kapiteln mit Audiokommentar wird ein Premium-Audioplayer geöffnet. Es bietet Funktionen wie Textverfolgung im Karaoke-Stil, Equalizer, Lesezeichen, Geschwindigkeitskontrolle, Sleep-Timer und Downloads.';

  @override
  String get geceOkumalari => 'Nachtlesungen';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'Auf Ihrem Profil und in Ihren Kommentaren erscheint ein exklusives Abzeichen.';

  @override
  String get profileimageurl => 'ProfileImageUrl';

  @override
  String get thisStoryIsFree =>
      'Diese Geschichte ist kostenlos. Ändern Sie die Preisoptionen in den Einstellungen, um Münzen zu verdienen.';

  @override
  String get kullaniciDuzeltildi => '] Benutzer korrigiert.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Hier ist alles ganz anders, als es scheint...';

  @override
  String get genelBakis => 'ÜBERSICHT';

  @override
  String countKisi(int count) {
    return '$count people';
  }

  @override
  String hataE1(Object e) {
    return 'Fehler: $e';
  }

  @override
  String get secenekB => 'Option B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:sagte|er fragte|schrie|flüsterte|sagte)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODEX-MÜNZE';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins sind die virtuelle In-App-Währung. Sie können sie verdienen, indem Sie:\\n\\n• Täglich anmelden\\n• Geschichten lesen\\n• Verlassen\\n• Leistungsabzeichen verdienen\\n• Ganz oben auf der Bestenliste landen\\n\\nSie können Münzen auch über Google Play im Coin Store kaufen.';

  @override
  String get yonetDuzenle => 'Verwalten und bearbeiten';

  @override
  String get sonSoruSeninHikyen =>
      'Letzte Frage: Wie soll Ihre Geschichte enden?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Sie können mit dem Lesen beginnen, indem Sie die Taste drücken. Sie können die Textgröße, die Schriftart, den Zeilenabstand und das Lesethema (Hell, Dunkel, Sepia, Papier) auf dem Lesebildschirm ändern.';

  @override
  String get tamamlandi1 => 'abgeschlossen';

  @override
  String get takipciler => 'Anhänger';

  @override
  String get dugum => 'Knoten';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Schreiben Sie mit uns Ihre eigene Geschichte, diskutieren Sie mit der Community und vieles mehr.';

  @override
  String get premiumEserinizBulunmuyor => 'Sie haben kein Premium-Werk';

  @override
  String get huzun => '#Traurigkeit';

  @override
  String get buyukSavaslarVeZaferler => 'Große Schlachten und Siege';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSE] ProfileCheckWrapper -> Gibt CompleteProfileScreen zurück';

  @override
  String get takipEt => 'FOLGEN';

  @override
  String get noPremiumStoriesYet => 'Noch keine Premium-Stories';

  @override
  String get turkceTr => 'Türkisch (TR)';

  @override
  String get islemler => 'Transaktionen';

  @override
  String get dengeliOkuma => 'AUSGEWOGENE LESUNG';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Die Schatten der Vergangenheit folgen uns...';

  @override
  String get ortKalmaSuresi => 'Durchschn. Aufenthaltsdauer';

  @override
  String get kufur1 => 'fluchen1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Abschnitt: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Helfen Sie diesem Autor, bessere Geschichten zu produzieren und neue Welten zu erschaffen, indem Sie ihn unterstützen! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Verknüpfen Sie Ihre mit einer veröffentlichten Geschichte von Ihnen.';

  @override
  String get aktifKullanicilarGorecek => 'Aktiv (Benutzer werden es sehen)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders liest in diesem Abschnitt';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query – Entdecken – Codex';
  }

  @override
  String get butonunaTiklayin => 'Klicken Sie auf die Schaltfläche.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'Ich habe dir ein großes Geheimnis zu verraten... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount Personen lesen diese Geschichte derzeit mit Ihnen';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title – Diskussionen – Codex';
  }

  @override
  String get channelNameOnProfile => 'Kanalname im Profil';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Fehler bei der ersten Meldung: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'Aktive Lesestunden des Tages';

  @override
  String get profilimCodex => 'Mein Profil – Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Wenn Sie auf klicken, können Sie alle Geschichten sehen, die Sie gelesen haben, die letzte Folge, die Sie aufgehört haben, und Ihre Lesezeit.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSE] ProfileCheckWrapper -> Rückkehr zum Hauptbildschirm!';

  @override
  String get bunuOkuyanlarSunuDa => 'Leute, die dies lesen, lesen dies auch';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Verwalten Sie hier die Ankündigungen, die angezeigt werden, wenn Benutzer die Anwendung oder Website öffnen, deren Dauer und Ansichts-/Klickraten.';

  @override
  String get banaGercektenGuveniyorMusun => 'Vertraust du mir wirklich?';

  @override
  String get yazaski => 'SommerLiebe';

  @override
  String get kagit1 => 'Papier';

  @override
  String get chaptersWithAudioNarration =>
      'Kapitel mit Audiokommentar öffnen einen Premium-Audioplayer mit Textverfolgung im Karaoke-Stil, Equalizer, Lesezeichen, Geschwindigkeitsregelung, Sleep-Timer und Download-Optionen.';

  @override
  String get isimsizEser => 'Werk ohne Titel';

  @override
  String get henuzHikayeBulunamadi => 'Noch keine Geschichten gefunden';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category – Entdecken – Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Das Geräusch, das Sie hören, wenn Sie die Augen schließen, ist in Wirklichkeit der stille Schrei der Vergangenheit.';

  @override
  String get kullaniciYok => 'Keine Benutzer!';

  @override
  String get str1824Yas => '18 - 24 Jahre';

  @override
  String get yorumOrani => 'Kommentarrate';

  @override
  String get isimsizKitap => 'Buch ohne Titel';

  @override
  String get muzikJustaudioIleBaslatildi => 'Musik begann mit just_audio.';

  @override
  String get terkNoktasi => '🔴 Abbruchpunkt';

  @override
  String get italya => 'Italien';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Coins';
  }

  @override
  String get sistemYapilandirma => 'SYSTEM & KONFIGURATION';

  @override
  String diffinminutesDkOnce(Object diff) {
    return 'Vor $diff.inMinutes Minuten';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'Was machst du in deiner Freizeit?';

  @override
  String get ara => 'Suchen...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return 'Vor $diff.inHours Stunden';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Coins';
  }

  @override
  String get acilisPopupDuyurulari => 'Öffnen von Popup-Ankündigungen';

  @override
  String get zorBirKararVermek =>
      'Sie müssen eine schwierige Entscheidung treffen. Was auch immer du tust?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] hat etwas gefallen, das Sie geteilt haben.';

  @override
  String get profilepicurl => 'ProfilPicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'Lass ihn die Geheimtür im Schloss öffnen';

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
      'Z.B. Ein unvergesslicher Dialog aus Kapitel 4...';

  @override
  String get profilFotografiSubtitle =>
      'Kreisförmiger Avatar, der in Ihren Geschichten und Kommentaren angezeigt wird.';

  @override
  String get kapakFotografiSubtitle =>
      'Breites Bild, das oben in Ihrem Profil angezeigt wird. Empfohlen: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName hat dir das Kapitel \"$chapterTitle\" geschenkt!';
  }

  @override
  String get birOkur => 'Ein Leser';

  @override
  String get codysStudyo => 'CODY\'S STUDIO';

  @override
  String get yeniCodysTeaserOlustur => 'Neuen Cody\'s Teaser erstellen';

  @override
  String get codysYayinla => 'Cody\'s veröffentlichen';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Cody\'s Teaser auf Entdecken veröffentlichen';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Story-Verbindung (Optional)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Verknüpfen Sie Ihren Cody\'s Teaser mit einer Ihrer veröffentlichten Geschichten.';

  @override
  String get alintiTeaserMetni => '2. Zitat & Teaser-Text';

  @override
  String get yazarNotuAciklama => '3. Autorennotiz / Beschreibung (Optional)';

  @override
  String get gorselDegradeTasarimi => '4. Bild- & Farbverlauf-Design';

  @override
  String get bagimsizCodys => 'Unabhängiger Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Sie haben keine veröffentlichten Geschichten. Sie können Cody\'s auch unabhängig veröffentlichen.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Sie müssen sich anmelden, um einen Cody\'s zu teilen.';

  @override
  String get codysBasariylaYayinlandi =>
      'Cody\'s erfolgreich veröffentlicht! 🎉';

  @override
  String get codysOlusturCodex => 'Cody\'s erstellen - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Möchten Sie den Knoten \"$title\" wirklich löschen?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" gelöscht.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Lies diese fantastische interaktive Geschichte in der Codex-App: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Schreiben Sie eine kurze Beschreibung, um Leser zu fesseln. Dies ist der Schaufenstertext Ihrer Geschichte...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Passwort konnte nicht erstellt werden: $error';
  }

  @override
  String get buradanBaslaUst => '1. HIER STARTEN';

  @override
  String get hikayeSonuUst => 'ENDE DER GESCHICHTE';

  @override
  String get kararNoktasiUst => 'ENTSCHEIDUNGSPUNKT';

  @override
  String get son => 'Ende';

  @override
  String get eksik => 'Fehlend';

  @override
  String get baslikZorunlu => 'TITEL *';

  @override
  String get kategoriZorunlu => 'KATEGORIE *';

  @override
  String get dilZorunlu => 'SPRACHE *';

  @override
  String get hedefKitle => 'ZIELGRUPPE';

  @override
  String get kapakResmiUst => 'TITELBILD';

  @override
  String get orijinal => 'Original';

  @override
  String get isimsizHikaye => 'Unbenannte Geschichte';

  @override
  String get azOnce => 'Gerade eben';

  @override
  String get begen => 'Gefällt mir';

  @override
  String get yorum => 'Kommentar';

  @override
  String get hediye => 'Geschenk';

  @override
  String get geri => 'Zurück';

  @override
  String get yetiskin => 'Erwachsene';

  @override
  String get karakterler => 'Charaktere';

  @override
  String get evet => 'Ja';

  @override
  String get hayir => 'Nein';

  @override
  String get genel => 'Allgemein';

  @override
  String get detaylar => 'Details';

  @override
  String get ayarlar => 'Einstellungen';

  @override
  String get yeniHikayeOlustur => 'Neue Geschichte erstellen';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Legen Sie die grundlegenden Informationen Ihrer Geschichte fest';

  @override
  String get anonim => 'Anonym';

  @override
  String get bolumlerUpper => 'KAPITEL';

  @override
  String get yazarUpper => 'AUTOR';

  @override
  String get yorumlarUpper => 'KOMMENTARE';

  @override
  String get duetBadge => 'DUETT';

  @override
  String get interaktifUpper => 'INTERAKTIV';

  @override
  String get goruntulenmeStat => 'Aufrufe';

  @override
  String get begeniStat => 'Gefällt mir';

  @override
  String get yorumStat => 'Kommentare';

  @override
  String get kelimeStat => 'Wörter';

  @override
  String get okumaStat => 'Lesezeit';

  @override
  String get yayinTarihiLabel => 'Veröffentlichungsdatum';

  @override
  String get durumLabel => 'Status';

  @override
  String get dilLabel => 'Sprache';

  @override
  String get telifLabel => 'Urheberrecht';

  @override
  String get hedefKitleLabel => 'Zielgruppe';

  @override
  String get kelimeSuffix => 'Wörter';

  @override
  String get dakikaSuffix => 'Min.';

  @override
  String get saatSuffix => 'Std.';

  @override
  String bolumParam(Object number) {
    return 'Kapitel $number';
  }

  @override
  String get badgeOriginal => 'ORIGINAL';

  @override
  String get readsCountSuffix => 'Aufrufe';

  @override
  String get likesCountSuffix => 'Gefällt mir';

  @override
  String get collectionNightReadsTitle => 'Nachtlektüre';

  @override
  String get collectionNightReadsSubtitle =>
      'Fesselnde Mystery- & Thriller-Geschichten vor dem Schlafengehen';

  @override
  String get collectionEpicWorldsTitle => 'Epische Welten';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Magische Königreiche, Drachen und legendäre Reisen';

  @override
  String get collectionHeartbeatTitle => 'Herzklopfen';

  @override
  String get collectionHeartbeatSubtitle =>
      'Leidenschaftliche Liebesgeschichten, unvergessliche Begegnungen und intensive Gefühle';

  @override
  String get tagTrailers => '🎬 Trailer';

  @override
  String get tagAudio => '🎙️ Audio';

  @override
  String get tagNewDiscoveries => '✨ Neue Entdeckungen';

  @override
  String get startCodysFeed => 'Cody\'s Feed starten';

  @override
  String get firstChapter => 'Kapitel 1';

  @override
  String get untitledBook => 'Buch ohne Titel';

  @override
  String get tagGlobal => 'Global';

  @override
  String get enYeni => 'Neueste';

  @override
  String get sonuc => 'Ergebnisse';

  @override
  String get aboutUs => 'Über uns';

  @override
  String get rules => 'Gemeinschaftsregeln';

  @override
  String get contact => 'Kontakt & Support';

  @override
  String get legalNotice => 'Rechtlicher Hinweis';

  @override
  String get aboutUsTitle => 'Über Codex';

  @override
  String get aboutUsContent =>
      'WILLKOMMEN BEI CODEX – DER ZUKUNFT DES DIGITALEN Storytellings\n\n1. WER WIR SIND\nCodex ist eine interaktive Plattform zum Lesen und kreativen Schreiben von Geschichten der nächsten Generation, die für Leser und Autoren weltweit entwickelt wurde. Wir kombinieren immersives visuelles Design, branchenbasierte narrative Auswahlmechanismen, Community-Diskussionen und die Monetarisierung von Erstellern zu einem nahtlosen plattformübergreifenden Erlebnis, das im Web, iOS und Android verfügbar ist.\n\n2. INTERAKTIVES LESERLEBNIS\n- Auswahlmöglichkeiten des Lesers: Gestalten Sie die Handlung an wichtigen Knotenpunkten und erkunden Sie alternative Enden.\n- Cody Short Quotes: Entdecken Sie fesselnde Story-Momente, Zitate und Teaser, die mit benutzerdefinierten Verlaufskarten erstellt wurden.\n- Audio und Erzählung: Hören Sie sich Geschichten mit reichhaltigem Erzählton und beeindruckender Soundtrack-Wiedergabe an.\n- Live-Diskussionen und Inline-Kommentare: Treten Sie direkt in den Kapitelabsätzen mit anderen Lesern in Kontakt.\n\n3. FÜR SCHREIBER UND SCHÖPFER\n- Monetarisierung des Erstellers: Verdienen Sie Einnahmen aus Ihren Geschichten durch Premium-Kapitelsperren, Lesertipps und exklusive Autorenabonnements.\n- Creator Studio: Entwerfen Sie Geschichten, verwalten Sie Charakterblätter, legen Sie Zweigknoten fest, verfolgen Sie Analysen und passen Sie die Preise für die Kapitelfreischaltung an.\n- Abzeichen für verifizierte Autoren: Bauen Sie Ihren Ruf auf, werden Sie auf angesagten Werbetafeln sichtbar und lassen Sie sich Einnahmen direkt auf Ihr Bankkonto auszahlen.\n\n4. GLOBALE ZUGÄNGLICHKEIT\nCodex ist in 60 globale Sprachen mit sofortiger Übersetzung und ansprechendem Webdesign lokalisiert und unterstützt Geschichtenerzähler und Leser auf allen Kontinenten.\n\nMission: Jede Stimme dazu befähigen, ihre Geschichte zu erzählen und den Lesern grenzenlose immersive Welten zu bieten.';

  @override
  String get communityRulesTitle => 'Community-Richtlinien und Inhaltsregeln';

  @override
  String get communityRulesContent =>
      'CODEX-COMMUNITY-RICHTLINIEN UND INHALTSRICHTLINIEN\nLetzte Aktualisierung: 2026\n\n1. RESPEKT UND SICHERHEIT\nCodex ist eine einladende Community für kreativen Ausdruck. Wir wahren Nulltoleranz für:\n- Belästigung, Mobbing, Drohungen oder Hassreden, die auf Rasse, ethnische Zugehörigkeit, Religion, Behinderung, Geschlecht oder sexuelle Orientierung abzielen.\n- Doxxing, die Weitergabe privater persönlicher Daten oder die Nachahmung anderer Personen oder Urheber.\n\n2. GEISTIGES EIGENTUM UND ORIGINALWERK\n- Sie behalten 100 % Ihrer geistigen Eigentumsrechte für Originalgeschichten, die auf Codex veröffentlicht werden.\n- Plagiate, Kopieren, Übersetzen ohne ausdrückliche Genehmigung oder das Hochladen urheberrechtlich geschützter Werke ist strengstens untersagt.\n- Wiederholte Urheberrechtsverletzungen führen zur dauerhaften Sperrung des Kontos und zur Entfernung von Inhalten.\n\n3. REIFE UND SENSIBLE INHALTE\n- Geschichten mit nicht jugendfreien Themen (Gewalt, explizite Liebesromane, Psychothriller) müssen bei der Veröffentlichung ordnungsgemäß mit der Kennzeichnung „18+ Adult“ gekennzeichnet werden.\n- Nicht gekennzeichnete explizite oder jugendgefährdende Inhalte werden umgehend endgültig gelöscht.\n\n4. Faire Nutzung und Community-Verhalten\n- Spammen Sie keine Kommentarbereiche, Diskussionsforen oder Leselisten mit Werbelinks oder irrelevanten Inhalten.\n- Die Manipulation von Messwerten, die künstliche Stimmerhöhung oder das Botten von Konten ist strengstens untersagt.';

  @override
  String get contactUsTitle => 'Kontakt- und Hilfecenter';

  @override
  String get contactUsContent =>
      'BRAUCHEN SIE HILFE ODER HABEN SIE FRAGEN? WIR SIND FÜR SIE DA\n\n1. OFFIZIELLE SUPPORT-E-MAIL\nFür technische Unterstützung, Kontoanfragen, Zahlungs-/Wallet-Fragen oder allgemeines Feedback:\n- E-Mail: hello@codexstories.com\n- Typische Reaktionszeit: Innerhalb von 24–48 Geschäftsstunden.\n\n2. AUTOR- UND VERIFIZIERUNGSUNTERSTÜTZUNG\nWenn Sie als Autor einen verifizierten Badge-Status, eine Abonnement-Umsatzpartnerschaft oder Vertragsanfragen beantragen:\n- Präfix der Betreffzeile: [Autorenunterstützung] oder [Verifizierungsanfrage]\n- Senden Sie an: hello@codexstories.com\n\n3. COPYRIGHT- UND DMCA-TAKEDOWN-HINWEISE\nWenn Sie glauben, dass Inhalte auf Codex Ihr Urheberrecht verletzen, geben Sie bitte Folgendes an:\n- Identifizierung des urheberrechtlich geschützten Werks.\n- URL/Link des verletzenden Materials.\n- Eigentumsnachweis und Kontaktinformationen.\n- Senden Sie an: hello@codexstories.com mit dem Betreff [DMCA-Hinweis].\n\n4. SOZIALE UND GEMEINSCHAFT\nFolgen Sie unseren offiziellen Kanälen für Plattform-Updates, Schreibwettbewerbe und Leseherausforderungen.';

  @override
  String get legalDisclosureFullContent =>
      'RECHTLICHE INFORMATIONEN, MONETALISIERUNGSRICHTLINIEN UND HAFTUNGSAUSSCHLUSS\nLetzte Aktualisierung: 2026\n\n1. DIGITALE MÜNZENWIRTSCHAFT\n- Innerhalb von Codex gekaufte Münzen sind virtuelle In-App-Güter, die ausschließlich dazu verwendet werden, Premium-Kapitel freizuschalten, Autoren Tipps zu geben und auf exklusive Inhalte zuzugreifen.\n- Virtuelle Münzen haben keinen Bargeldäquivalent und können nicht außerhalb der Plattform erstattet oder übertragen werden.\n\n2. EINKÜNFTE UND AUSZÜGE DES SCHRIFTSTELLERS\n- Verifizierte Autoren, die durch gesperrte Kapitel, Abonnentenkarten und Tipps Münzen verdienen, können über das Writer Wallet Fiat-Auszahlungen beantragen.\n- Auszahlungsanfragen unterliegen Mindestauszahlungsschwellen, Standardverarbeitungsüberprüfungen und regionalen Steuervorschriften.\n\n3. PLATTFORMGEBÜHR & BETRIEBSKOSTEN\n- Codex erhebt eine Standardplattformgebühr zur Deckung der Serverinfrastruktur, der Cloud-Datenspeicherung, der Provisionen des Zahlungsabwicklers und der kontinuierlichen Funktionswartung.\n\n4. HAFTUNGSAUSSCHLUSS\n- Alle von Benutzern erstellten Geschichten, Kommentare und Diskussionen geben ausschließlich die Ansichten ihrer jeweiligen Autoren wieder.\n- Codex gewährleistet nicht, dass der Dienst ununterbrochen oder fehlerfrei ist, sondern strebt nach maximaler Zuverlässigkeit und Datenintegrität.';

  @override
  String get webGuestBannerText =>
      'Bitte melden Sie sich an, um Geschichten und Kapitel zum Codex zu lesen.';

  @override
  String get storyPricingSettings => 'Story-Preiseinstellungen';

  @override
  String get manageStory => 'Verwalten';

  @override
  String get notificationsSeoDesc =>
      'Codex-Benachrichtigungs- und Feedback-Center.';

  @override
  String get notificationsSubtitle =>
      'Aktivitäten zu Ihren Geschichten, Leseinteraktionen und Community-Ankündigungen';

  @override
  String get markAllReadSuccess =>
      'Alle Benachrichtigungen als gelesen markiert.';

  @override
  String get supportAndFeedback => 'Unterstützung und Feedback';

  @override
  String get noNotificationsYet => 'Noch keine Benachrichtigungen.';

  @override
  String get contactCodexTeam => 'Kontaktieren Sie das Codex-Team';

  @override
  String get contactCodexTeamDesc =>
      'Teilen Sie uns Ihr Feedback, Feature-Ideen oder technische Probleme mit.';

  @override
  String get feedbackSentSuccess =>
      'Ihr Feedback wurde erfolgreich gesendet. Danke schön!';

  @override
  String get loginToViewNotifications =>
      'Melden Sie sich an, um Ihre Benachrichtigungen anzuzeigen';

  @override
  String get leaderboardSeoDesc =>
      'Codex-Bestenliste: Top-Autoren, angesagte Werke und aktivste Leser.';

  @override
  String get leaderboardSubtitle =>
      'Top-Autoren, angesagte Werke und aktivste Leser auf Codex';

  @override
  String get metricReads => 'Liest';

  @override
  String get liste => 'Liste';

  @override
  String get alinti => 'Zitat';

  @override
  String get kategorilerVeKanallar => 'Kategorien und Kanäle';

  @override
  String get tartismaBaslatAciklama =>
      'Teilen Sie Ihre Gedanken mit der Community, stellen Sie Fragen oder diskutieren Sie Theorien.';

  @override
  String get reklamKoduHtmlScript =>
      'Anzeigencode (HTML / Skript / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'schnell veröffentlichen';

  @override
  String get gundemdekiKonular => 'Trendthemen';

  @override
  String get ilkTartismayiSenBaslat =>
      'Hier wurden noch keine Themen eröffnet. Seien Sie der Erste, der eine Diskussion startet!';

  @override
  String get etiketEkleHint =>
      'Fügen Sie Tags hinzu (z. B. #fantasy, #characters) ...';

  @override
  String get tartismaIcerigi => 'Diskussionsinhalt';

  @override
  String get hikayeBagla => 'Geschichte anhängen';

  @override
  String get reklamKoduHint =>
      'Fügen Sie hier Ihren <script>...</script>- oder <ins class=\'adsbygoogle\'>...</ins>-Code ein';

  @override
  String get inceleDetay => 'Entdecken';

  @override
  String get sohbetlerdeAra => 'In Chats suchen...';

  @override
  String get bannerBaslik => 'Bannertitel';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Ermöglicht die Platzierung nativer und skriptbasierter Anzeigen auf der gesamten Website.';

  @override
  String get saatOnce => 'Vor Stunden';

  @override
  String get lutfenBirBaslikGirin => 'Bitte geben Sie einen Titel ein';

  @override
  String get sponsorlu => 'Gesponsert';

  @override
  String get sponsorluIcerik => 'Gesponserte Inhalte';

  @override
  String get gorsel => 'Bild';

  @override
  String get kanallardaAra => 'In Kanälen suchen...';

  @override
  String get sen => 'Du';

  @override
  String get tartismaBasariylaOlusturuldu =>
      'Diskussion erfolgreich veröffentlicht!';

  @override
  String get oku => 'Lesen';

  @override
  String get tartismaIcerikHint => 'Was denken Sie? Details hier schreiben...';

  @override
  String get hikayeSec => 'Wählen Sie eine Geschichte aus';

  @override
  String get tartismaBasligiHint =>
      'Schreiben Sie einen überzeugenden Titel, der das Hauptthema zusammenfasst ...';

  @override
  String get sponsorluIcerikAciklama =>
      'Kuratierte Empfehlungen und Publisher-Ankündigungen für unsere Community.';

  @override
  String get baglantiPanoyaKopyalandi => 'Link in die Zwischenablage kopiert!';

  @override
  String get haftaninYazarlari => 'Autoren der Woche';

  @override
  String get egik => 'Kursiv';

  @override
  String get birHataOlustu => 'Es ist ein Fehler aufgetreten';

  @override
  String get teoriVeInceleme => 'Theorie & Rückblick';

  @override
  String get yenile => 'Aktualisieren';

  @override
  String get gorselEkle => 'Bild hinzufügen';

  @override
  String get ayarlarBasariylaKaydedildi =>
      'Einstellungen erfolgreich gespeichert!';

  @override
  String get lutfenBirIcerikGirin => 'Bitte geben Sie Diskussionsinhalte ein';

  @override
  String get yazarlarYukleniyor => 'Autoren werden geladen...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Benutzerdefinierte Einstellungen für Sponsoren-/Werbebanner';

  @override
  String get sonucBulunamadi => 'Keine Ergebnisse gefunden';

  @override
  String get ornekBannerAciklama =>
      'Bsp.: Entdecken Sie jetzt unsere neue Fantasy-Serie!';

  @override
  String get yeniBirTartismaBaslat => 'Starten Sie eine neue Diskussion';

  @override
  String get iptal => 'Abbrechen';

  @override
  String get dakikaOnce => 'vor Minuten';

  @override
  String get mesajlar => 'Nachrichten';

  @override
  String get toplulukKurallariKisa =>
      'Verwenden Sie eine respektvolle Sprache, warnen Sie vor Spoilern und respektieren Sie das Urheberrecht.';

  @override
  String get ornekBannerBaslik => 'z.B.: Empfohlenes Buch der Woche';

  @override
  String get birKanalSecin => 'Wählen Sie einen Kanal aus';

  @override
  String get reklamAyarlariniKaydet => 'Anzeigeneinstellungen speichern';

  @override
  String get bannerHedefBaglanti => 'Banner-Ziel-Link (URL)';

  @override
  String get kanallar => 'Kanäle';

  @override
  String get reklamlariEtkinlestir => 'Anzeigen aktivieren';

  @override
  String get tartismaBasligi => 'Diskussionstitel';

  @override
  String get kalin => 'Fett';

  @override
  String get hikayeAraHint => 'Titel oder Autor der Geschichte suchen...';

  @override
  String get bagliHikaye => 'Angehängte Geschichte';

  @override
  String get yeniBirSohbetBaslatin =>
      'Suchen Sie oder verwenden Sie die Schaltfläche „Neue Nachricht“, um mit einem Leser oder Autor zu chatten.';

  @override
  String get tartismayiYayinla => 'Diskussion veröffentlichen';

  @override
  String get profil => 'Profil';

  @override
  String get yazarlikTavsiyesi => 'Schreibtipps';

  @override
  String get kod => 'Code';

  @override
  String get reklamYonetimi => 'Anzeigenverwaltung';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Teilen Sie Ihre Gedanken, Theorien oder Fragen mit der Community ...';

  @override
  String get reklamYonetimiAciklama =>
      'Konfigurieren Sie Werbe- und Sponsorenflächen auf der gesamten Website.';

  @override
  String get toplulukKurallari => 'Community-Richtlinien';

  @override
  String get hikayeHakkinda => 'Über Story';

  @override
  String get bannerAciklama => 'Bannerbeschreibung';

  @override
  String get bannerGorselUrl => 'Bannerbild-URL';

  @override
  String get direktMesajlar => 'Direktnachrichten';

  @override
  String get kesfet => 'Entdecken';

  @override
  String get birSohbetSecin => 'Wählen Sie einen Chat aus';

  @override
  String get pulseSixtyLanguagesLiterature => 'Literatur in 60 Sprachen';

  @override
  String get pulseAudioStoriesAndNarration => 'Hörgeschichten & Erzählungen';

  @override
  String get pulseInteractiveAndCoAuthored => 'Interaktiv & Mehrere Autoren';

  @override
  String get pulseWriterAndReaderClubs => 'Autoren- & Leserclubs';

  @override
  String get appleSignInAdminTitle => 'Mit Apple anmelden';

  @override
  String get appleSignInAdminSubtitle =>
      'Option \'Mit Apple anmelden\' für Web- und Mobilnutzer ein- oder ausblenden.';

  @override
  String get secureAuthNote =>
      'Sichere & verschlüsselte Anmeldung • Ihre Privatsphäre ist geschützt';

  @override
  String get kitapKulubu => 'Buchclub';

  @override
  String get yazarlikTavsiyeleri => 'Schreibtipps';

  @override
  String get karakterAnalizi => 'Charakteranalyse';

  @override
  String get evrenTasarimi => 'Weltenbau';

  @override
  String get sesliHikayeler => 'Hörgeschichten';

  @override
  String get codexUyesi => 'Codex-Mitglied';

  @override
  String get tartisma => 'Diskussion';

  @override
  String get tumAkis => 'Alle Feeds';

  @override
  String get populerVeTrend => 'Beliebt & Trends';

  @override
  String get benimBasliklarim => 'Meine Themen';

  @override
  String get okur => 'Leser';

  @override
  String get anladim => 'VERSTANDEN';

  @override
  String get baglantiyiKopyala => 'Link kopieren';

  @override
  String get tartisBaglantiKopyalandi =>
      'Diskussionslink in die Zwischenablage kopiert!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Möchten Sie diesen Kommentar wirklich löschen?';

  @override
  String get yorumuSil => 'Kommentar löschen';

  @override
  String get userProfileNotFoundDesc =>
      'Das gesuchte Benutzerprofil existiert nicht oder wurde gelöscht.';

  @override
  String get accountDeleted => 'Konto gelöscht';

  @override
  String get accountDeletedDesc =>
      'Dieser Benutzer hat sein Konto gelöscht oder das Konto ist nicht mehr aktiv.';

  @override
  String get yazaraAboneOl => 'Autor abonnieren';

  @override
  String get jetonPaketleri => 'Münzpakete';

  @override
  String get codyBaglantisiKopyalandi =>
      'Cody\'s-Link in die Zwischenablage kopiert!';

  @override
  String get seckinIcerik => 'Premium-Inhalte';

  @override
  String get yazarProfilineGit => 'ZUM PROFIL';

  @override
  String get kayitliKitaplar => 'Gespeicherte Geschichten';

  @override
  String get kutuphanemdeAraHint => 'In Bibliothek suchen (Titel, Autor)...';

  @override
  String get sonEklenenler => 'Kürzlich hinzugefügt';

  @override
  String get sonOkunanlar => 'Kürzlich gelesen';

  @override
  String get dilVeBolge => 'Sprache & Region';

  @override
  String get gorselIipucu => 'Bildtipp';

  @override
  String get galeriyiAc => 'Galerie öffnen';

  @override
  String get versiyon => 'Version';

  @override
  String get bugunKatildin => 'Heute beigetreten';

  @override
  String get bugunKatildi => 'Heute beigetreten';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Sie haben noch keine Autoren abonniert.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Sie können Ihre Lieblingsautoren abonnieren, um sie zu unterstützen.';

  @override
  String get toplamAbonelik => 'Gesamte Abonnements';

  @override
  String get sizeOzelAvantajlar => 'Ihre exklusiven Vorteile:';

  @override
  String get bolumOkundu => 'Kapitel gelesen';

  @override
  String get kararSorusu => 'Entscheidungsfrage';

  @override
  String get kararSorusuOrnek => 'z. B. Sollte Sarah die Tür öffnen?';

  @override
  String get henuzAbonenizBulunmuyor => 'Sie haben noch keine Abonnenten.';

  @override
  String get satinAlAction => 'KAUFEN';

  @override
  String get tumunuSatinAl => 'Alle Kapitel kaufen';

  @override
  String get tumBolumleriTekSeferdeAc => 'Alle Kapitel auf einmal freischalten';

  @override
  String get tumBolumlerAcildi => 'Alle Kapitel freigeschaltet! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'Preise erfolgreich aktualisiert! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Benutzerdefinierte Kapitel- und Freischaltpreise festlegen';

  @override
  String get yetersizBakiyeHata =>
      'Unzureichendes Guthaben oder ein Fehler ist aufgetreten.';

  @override
  String get readAction => 'Lesen';

  @override
  String get inceleAction => 'Ansehen';

  @override
  String get yeniListeOlustur => 'Neue Liste erstellen';

  @override
  String get koleksiyonOlusturuldu => 'Sammlung erstellt!';

  @override
  String get listeyiSil => 'Liste löschen';

  @override
  String get listeSilindi => 'Liste gelöscht.';

  @override
  String get inLibrary => 'In Bibliothek';

  @override
  String get addToLibrary => 'Zur Bibliothek hinzufügen';

  @override
  String get harikaExclamation => 'Großartig!';

  @override
  String get abonelereSunulanAvantajlar => 'Vorteile für Abonnenten:';

  @override
  String get toplamAbone => 'Gesamte Abonnenten';

  @override
  String get communityNewsHeadline => 'Community-Puls';

  @override
  String get communityLiveBadge => 'LIVE';

  @override
  String communityUserJoined(String name) {
    return '$name ist Codex beigetreten! Willkommen! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name hat das erste Buch veröffentlicht: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name hat eine neue Geschichte geteilt: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» liegt voll im Trend! 🔥';
  }

  @override
  String get communityJustNow => 'Gerade eben';

  @override
  String get communityViewAction => 'Ansehen';

  @override
  String get differentExperiences => 'Besondere Erlebnisse';

  @override
  String get interactiveStoriesTitle => 'Interaktive Geschichten';

  @override
  String get interactiveStoriesSubtitle =>
      'Bestimme das Ende mit deinen Entscheidungen';

  @override
  String get interactiveStoriesBadge => 'Deine Wahl';

  @override
  String get duetStoriesTitle => 'Duett-Geschichten';

  @override
  String get duetStoriesSubtitle => 'Zwei Autoren, eine Legende';

  @override
  String get duetStoriesBadge => 'Gemeinschaftswerk';

  @override
  String dailyReadingStreak(int count) {
    return '$count Tage Lese-Serie';
  }

  @override
  String dailyGoalProgress(int current, int target) {
    return 'Heute $current/$target Min gelesen • Großartig!';
  }

  @override
  String get dailyQuoteTitle => 'ZITAT DES TAGES';

  @override
  String get quoteSampleText =>
      '„Worte sind wie Sterne am Himmel; allein leuchten sie, doch zusammen erschaffen sie ein Universum.“';

  @override
  String get quoteAuthor => 'Codex Literaturclub';

  @override
  String get quoteStory => 'Flüstern der Sterne';

  @override
  String shareProfileMessage(String name, String username, String url) {
    return 'Sieh dir das Profil von $name (@$username) auf Codex an:\n$url';
  }

  @override
  String get channelTitle => 'Kanal';

  @override
  String monthlySupportCoins(int price) {
    return 'Monatliche Unterstützung: $price Codex-Münzen';
  }

  @override
  String get confirmUpper => 'BESTÄTIGEN';

  @override
  String get newReadingListTitle => 'Neue Leseliste';

  @override
  String get enterListNameHint => 'Listennamen eingeben...';

  @override
  String get addFirstBoardPhoto => 'Füge dein erstes Board-Foto hinzu';

  @override
  String get codysTeasersTitle => 'CODYS TEASER';

  @override
  String get followingStatus => 'Folge ich';

  @override
  String get followAction => 'Folgen';

  @override
  String get ratingUpper => 'BEWERTUNG';

  @override
  String get savedUpper => 'GESPEICHERT';

  @override
  String get authorsNoteUpper => 'AUTORENHINWEIS';

  @override
  String get showLess => 'Weniger anzeigen';

  @override
  String get readMore => 'Weiterlesen';

  @override
  String charactersCountNoun(int count) {
    return '$count Charaktere';
  }

  @override
  String get vibeDarkAtmosphere => 'Düstere Atmosphäre';

  @override
  String get vibeTimeTravel => 'Zeitreise';

  @override
  String get vibeEmotionalDepth => 'Emotionale Tiefe';

  @override
  String get vibeMysteryIntrigue => 'Geheimnis & Spannung';

  @override
  String get vibeFastPaced => 'Rasantes Tempo';

  @override
  String get vibeEpicMagic => 'Epische Magie';

  @override
  String get vibeImmersiveStory => 'Fesselnde Geschichte';

  @override
  String get vibeUniqueWorld => 'Einzigartige Welt';

  @override
  String get storyVibesUpper => 'GESCHICHTEN-VIBES';

  @override
  String get characterThoughtsUpper => 'GEDANKEN DER FIGUREN';

  @override
  String get tableOfContentsUpper => 'INHALTSVERZEICHNIS';

  @override
  String get searchChaptersTooltip => 'Kapitel durchsuchen';

  @override
  String get sortNewestFirst => 'Neueste zuerst';

  @override
  String get sortOldestFirst => 'Älteste zuerst';

  @override
  String get searchChapterHint => 'Kapitelname oder Nummer suchen...';

  @override
  String get noMatchingChapters => 'Keine passenden Kapitel gefunden';

  @override
  String get audioUpper => 'AUDIO';

  @override
  String get nextUpper => 'NÄCHSTES';

  @override
  String readingTimeRemaining(int minutes) {
    return 'Noch $minutes Min. Lesezeit';
  }

  @override
  String get bookCompletedMessage => 'Buch beendet! 🎉';

  @override
  String get readingProgressUpper => 'LESEFORTSCHRITT';

  @override
  String reviewsCount(int count) {
    return '$count Bewertungen';
  }

  @override
  String get rateAndReview => 'Bewerten & Rezensieren';

  @override
  String get rateAndReviewUpper => 'BEWERTEN';

  @override
  String get rateAndReviewDesc =>
      'Teile deine Gedanken zur Geschichte mit anderen Lesern.';

  @override
  String get writeReviewHint => 'Schreibe deine Bewertung hier...';

  @override
  String get reviewSharedSuccess => 'Bewertung erfolgreich geteilt!';

  @override
  String get submitReviewUpper => 'BEWERTUNG ABSENDEN';

  @override
  String get reReadUpper => 'ERNEUT LESEN';

  @override
  String continueFromChapter(int chapter, int pct) {
    return 'WEITERLESEN AB KAP. $chapter ($pct%)';
  }

  @override
  String get readersAlsoRead => 'Leser lasen auch';

  @override
  String angelInvestorSuccess(String title) {
    return 'Glückwunsch! Du bist der offizielle Angel-Investor von $title geworden!';
  }

  @override
  String get angelInvestorFailed =>
      'Das Sponsoring konnte nicht abgeschlossen werden. Eventuell ist dein Guthaben nicht ausreichend.';

  @override
  String get tierGold => 'Gold';

  @override
  String get perkPatronWall =>
      'Dauerhafter Name auf der \'Patron-Wand\' der Geschichtsseite';

  @override
  String get perkSecretEpilogue =>
      'Zugang zum exklusiven \'Geheimen Epilog / Hinter den Kulissen\' des Autors';

  @override
  String get perkPatronBadge =>
      'Exklusives Patron-Abzeichen, das in Kommentaren und im Profil leuchtet';

  @override
  String becomePatronWithCoins(int coins) {
    return 'Werde Patron mit $coins Codex-Münzen';
  }

  @override
  String get exploreSubtitle => 'Entdecke Geschichten, Welten & Autoren';

  @override
  String get popularGenres => 'Beliebte Genres';

  @override
  String get genresCountSuffix => 'Genres';

  @override
  String get curatedBadge => 'Kuriert';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'TREND';

  @override
  String get storyCountUnit => 'Werke';

  @override
  String get codexOriginalBadge => 'CODEX ORIGINAL';

  @override
  String get newReleases => 'Neuerscheinungen';

  @override
  String get popularAuthors => 'Beliebte Autoren';

  @override
  String get anonymousUser => 'Anonym';

  @override
  String get newBadge => 'NEU';

  @override
  String get chapterDecisionPoll => 'KAPITEL-ENTSCHEIDUNGSUMFRAGE';

  @override
  String get pollClosed => 'Beendet';

  @override
  String pollSubtitleDesc(int count) {
    return 'Der Autor kann das nächste Kapitel basierend auf den meisten Stimmen gestalten • $count Stimmen';
  }

  @override
  String pollVoteCount(int count) {
    return '$count Stimmen';
  }

  @override
  String get endOfChapterPollTitle => 'Kapitel-Entscheidungsumfrage';

  @override
  String get addEndOfChapterPoll => 'Kapitelumfrage hinzufügen';

  @override
  String get endOfChapterPollDesc =>
      'Leser können am Ende des Kapitels über Entscheidungen oder Vorhersagen abstimmen.';

  @override
  String get updateChapterAndPollDesc =>
      'Änderungen und Umfrageeinstellungen aktualisieren.';

  @override
  String get pollBadge => 'Umfrage';

  @override
  String get versionHistory => 'Versionsverlauf';

  @override
  String get versionPreview => 'Versionsvorschau';

  @override
  String get restoreThisVersion => 'Diese Version wiederherstellen';

  @override
  String get restoreVersionDialogTitle => 'Diese Version wiederherstellen?';

  @override
  String get restoreVersionDialogDesc =>
      'The editor text will be replaced with this version. It is not published; save when you are ready. The change is kept as a new version so it can be undone.';

  @override
  String get versionSourceInitial => 'Original';

  @override
  String get versionSourceRestore => 'Wiederhergestellt';

  @override
  String get versionSourceSave => 'Gespeichert';

  @override
  String get versionLatest => 'Neueste';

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
  String get wordsUnit => 'Wörter';

  @override
  String get vsCurrentText => 'vs. current text';

  @override
  String differingParagraphs(int count) {
    return '$count differing paragraphs';
  }

  @override
  String get whatHappenedPreviously => 'Was bisher geschah?';

  @override
  String get onDeviceAiSummary => '🤖 Lokale KI-Zusammenfassung';

  @override
  String get smartRecapReminder => '📖 Zusammenfassung';

  @override
  String get recapUnderstood => 'Verstanden, ich erinnere mich';

  @override
  String get summarizingChapter => 'Kapitel wird zusammengefasst...';

  @override
  String get localAiAnalyzing => 'On-device AI model is analyzing...';

  @override
  String get chapterSummaryAiTitle => 'Kapitelzusammenfassung (Codex AI)';

  @override
  String get chapterSummaryTitle => 'Kapitelzusammenfassung';

  @override
  String get copySummary => 'Zusammenfassung kopieren';

  @override
  String get summaryCopied => 'Zusammenfassung kopiert!';

  @override
  String get summarizeAction => 'Zusammenfassen';

  @override
  String get summaryFailed => 'Could not generate summary.';
}
