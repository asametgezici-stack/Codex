// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appName => 'Kodeks';

  @override
  String get codyTitle => 'Cody\'ego';

  @override
  String get codySubtitle => 'Znajdź nowe historie, przesuwając';

  @override
  String get publish => 'Publikuj';

  @override
  String get selectStoryOptional => '1. Wybierz historię (opcjonalnie)';

  @override
  String get noStoryNeeded => 'Nie musisz łączyć swojego posta z historią.';

  @override
  String get independentPost => 'Niezależna poczta';

  @override
  String get selectColor => 'Wybierz Kolor';

  @override
  String get sendMessage => 'Wyślij jako wiadomość';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nOdkryłem tego wspaniałego Cody’ego w aplikacji Codex! ✨\nPobierz teraz: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Stwórz Cody\'ego';

  @override
  String get livePreview => 'PODGLĄD NA ŻYWO';

  @override
  String get quoteHint => 'Napisz tutaj uderzający cytat...';

  @override
  String get gradientPresets => 'Ustawienia gradientowe';

  @override
  String get codySuccess => 'Cody dodał pomyślnie! 🎉';

  @override
  String get codyEmpty => 'Nie ma jeszcze Cody\'ego.';

  @override
  String get saved => 'Zapisano';

  @override
  String get savedTeasersSubtitle => 'Twoje zapisane posty';

  @override
  String get noSavedTeasers => 'Nie zapisałeś jeszcze żadnych postów.';

  @override
  String get readingList => 'LISTA CZYTANIA';

  @override
  String get premiumMembership => 'Członkostwo premium';

  @override
  String get premiumBenefit => 'Nieograniczone czytanie i pisanie';

  @override
  String get readingHistory => 'Czytanie historii';

  @override
  String get coinStore => 'Sklep z monetami';

  @override
  String get dayMode => 'Tryb dzienny';

  @override
  String get nightMode => 'Tryb nocny';

  @override
  String get helpSupport => 'Pomoc i wsparcie';

  @override
  String get shareApp => 'Udostępnij aplikację';

  @override
  String get viewProfile => 'Zobacz profil';

  @override
  String get shareAppText =>
      'Codex – platforma do czytania i pisania historii\n\nOdkryj tysiące historii, napisz własną!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Odkryj';

  @override
  String get noDiscoverContent => 'Nie ma jeszcze treści do odkrycia.';

  @override
  String sharedTeaser(String title) {
    return 'Udostępniono kod: $title';
  }

  @override
  String sentTo(String name) {
    return 'Wysłano do $name';
  }

  @override
  String get sendToFriend => 'Wyślij do znajomego';

  @override
  String get searchFriend => 'Szukaj znajomych...';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Anuluj';

  @override
  String get delete => 'Usuń';

  @override
  String error(String errorMessage) {
    return 'Błąd: $errorMessage';
  }

  @override
  String get loading => 'Ładowanie...';

  @override
  String get trendingStories => 'Popularne historie 🔥';

  @override
  String get bestOfWeek => 'Najlepsze w tygodniu';

  @override
  String get bestOfWeekDesc => 'Najczęściej czytane w tym tygodniu';

  @override
  String get hiddenGems => 'Ukryte klejnoty';

  @override
  String get hiddenGemsDesc => 'Czeka na odkrycie';

  @override
  String get shortAndSweet => 'Krótkie i słodkie';

  @override
  String get shortAndSweetDesc =>
      'Historie, które możesz ukończyć za jednym posiedzeniem';

  @override
  String get featuredCollections => 'Polecane kolekcje';

  @override
  String get freshAuthors => 'ŚWIEŻY AUTORZY 🌟';

  @override
  String get waitingToBeDiscovered => 'CZEKAM NA ODKRYCIE 💎';

  @override
  String get whatsYourMood => 'Jaki jest twój nastrój?';

  @override
  String get moodSad => 'Smutny';

  @override
  String get moodExciting => 'Ekscytujące';

  @override
  String get moodRomantic => 'Romantyczny';

  @override
  String get moodScary => 'Straszny';

  @override
  String get moodRelaxing => 'Relaksujący';

  @override
  String get moodMysterious => 'Tajemniczy';

  @override
  String get moodFunny => 'Śmieszne';

  @override
  String get processing => 'Przetwarzanie...';

  @override
  String get save => 'Zapisz';

  @override
  String get update => 'Aktualizacja';

  @override
  String get add => 'Dodaj';

  @override
  String get close => 'Zamknij';

  @override
  String get send => 'Wyślij';

  @override
  String get share => 'Udostępnij';

  @override
  String get message => 'Wiadomość';

  @override
  String get linkCopied => 'Link skopiowany do schowka';

  @override
  String get edit => 'Edytuj';

  @override
  String get remove => 'Usuń';

  @override
  String get unknown => 'Nieznany';

  @override
  String get status => 'Stan';

  @override
  String get reject => 'Odrzuć';

  @override
  String get pay => 'Zapłać';

  @override
  String get price => 'Cena';

  @override
  String get yes => 'Tak';

  @override
  String get no => 'Nie';

  @override
  String get all => 'Wszystko';

  @override
  String loginFailed(String error) {
    return 'Logowanie nie powiodło się: $error';
  }

  @override
  String generalError(String message) {
    return 'Błąd ogólny: $message';
  }

  @override
  String get googleUser => 'Użytkownik Google\'a';

  @override
  String get defaultBioReader => 'Witam, jestem nowym czytelnikiem!';

  @override
  String get defaultBioWriter => 'Witam, jestem nowym pisarzem!';

  @override
  String get fillAllFields => 'Proszę wypełnić wszystkie pola.';

  @override
  String get ageRestrictionError =>
      'Aby korzystać z tej aplikacji, musisz mieć ukończone 13 lat.';

  @override
  String get unknownError => 'Wystąpił błąd. Spróbuj ponownie.';

  @override
  String get login => 'Zaloguj się';

  @override
  String get signup => 'Zarejestruj się';

  @override
  String get email => 'E-mail';

  @override
  String get invalidEmail => 'Wpisałeś nieprawidłowy adres e-mail.';

  @override
  String get username => 'Nazwa użytkownika';

  @override
  String get usernameHint => 'Np.: mól książkowy';

  @override
  String get usernameLengthError => 'Co najmniej 4 znaki.';

  @override
  String get usernameSpaceError => 'Nie może zawierać spacji.';

  @override
  String get password => 'Hasło';

  @override
  String get passwordLengthError => 'Co najmniej 6 znaków.';

  @override
  String get gender => 'Płeć';

  @override
  String get female => 'Kobieta';

  @override
  String get male => 'Mężczyzna';

  @override
  String get preferNotToSay => 'Wolę nie mówić';

  @override
  String get birthDate => 'Data urodzenia';

  @override
  String get select => 'Wybierz';

  @override
  String get or => 'lub';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Nie masz konta? Zarejestruj się';

  @override
  String get haveAccountLogin => 'Masz już konto? Zaloguj się';

  @override
  String get oneLastStep => 'Ostatni krok! 🎉';

  @override
  String get completeInfoToContinue => 'Uzupełnij swoje dane, aby kontynuować.';

  @override
  String get chooseUsername => 'Wybierz nazwę użytkownika';

  @override
  String get completeRegistration => 'Dokończ rejestrację';

  @override
  String get loginNeededTitle => 'Wymagane logowanie';

  @override
  String get loginNeededSubtitle =>
      'Aby wykonać tę czynność, musisz się zalogować.';

  @override
  String get signInWithGoogle => 'Zaloguj się za pomocą Google';

  @override
  String get signInWithApple => 'Zaloguj się za pomocą Apple';

  @override
  String get otherLoginOptions => 'Inne opcje logowania';

  @override
  String get writerPortal => 'PORTALU PISARZA';

  @override
  String get continuingStories => 'TRWAJĄCE';

  @override
  String get completedStories => 'UKOŃCZONE';

  @override
  String get saving => 'OSZCZĘDZANIE...';

  @override
  String get storyPublished => 'HISTORIA OPUBLIKOWANA!';

  @override
  String get draftCreated => 'Utworzono wersję roboczą!';

  @override
  String get writeNewStory => 'NAPISZ NOWĄ HISTORIĘ';

  @override
  String get noCompletedStories =>
      'Nie masz jeszcze żadnych ukończonych historii.';

  @override
  String get noStoriesYet => 'Nie masz jeszcze żadnych historii.';

  @override
  String get untitled => 'BEZ TYTUŁU';

  @override
  String get draft => 'PROJEKT';

  @override
  String get createNewStory => 'STWÓRZ NOWĄ HISTORIĘ';

  @override
  String get create => 'UTWÓRZ';

  @override
  String get selectCover => 'WYBIERZ OKŁADKĘ';

  @override
  String get storyTitleLabel => 'TYTUŁ HISTORII';

  @override
  String get categoriesLabel => 'KATEGORIE (WYBIERZ TYLKO 1)';

  @override
  String get selectCategory => 'WYBIERZ KATEGORIĘ';

  @override
  String get selectCategorySingle => 'WYBIERZ KATEGORIĘ (TYLKO 1)';

  @override
  String get heroes => 'BOHATEROWIE';

  @override
  String get addCharacterName => 'DODAJ IMIĘ POSTACI';

  @override
  String get targetAudience => 'ODBIORCY DOCELOWE';

  @override
  String get adultLabel => 'DOROSLI (18+)';

  @override
  String get descriptionIntro => 'OPIS / WSTĘP';

  @override
  String get writeIntroWithAI => 'Napisz wprowadzenie za pomocą AI';

  @override
  String get summaryHint =>
      'Napisz wstęp lub podsumowanie, które przyciągnie czytelników...';

  @override
  String get addTagHint => 'Dodaj tag (naciśnij Enter)';

  @override
  String get copyrights => 'PRAWA AUTORSKIE';

  @override
  String get copyrightType => 'TYP PRAW AUTORSKICH';

  @override
  String get allRightsReserved => 'Wszelkie prawa zastrzeżone';

  @override
  String get allRightsReservedDesc =>
      'Autor posiada wszelkie prawa do tego dzieła. Żadna jego część nie może być powielana bez pozwolenia.';

  @override
  String get publicDomain => 'Domena publiczna';

  @override
  String get publicDomainDesc =>
      'Praca ta jest wolna od ograniczeń praw autorskich. Każdy może go używać, modyfikować i rozpowszechniać.';

  @override
  String get creativeCommonsAttribution =>
      'Creative Commons (uznanie autorstwa)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Inni mogą udostępniać i dostosowywać tę pracę, pod warunkiem odpowiedniego uznania autora.';

  @override
  String get creativeCommonsNonCommercial => 'Creative Commons (niekomercyjne)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Inni mogą udostępniać i dostosowywać tę pracę wyłącznie do celów niekomercyjnych, za opłatą.';

  @override
  String get copyrightAccept =>
      'Zapoznałem się z zasadami praw autorskich i zgadzam się, że moja historia jest oryginalna.';

  @override
  String get aiRequirementWarning =>
      'Wprowadź tytuł, kategorię i co najmniej jedną postać dla AI.';

  @override
  String get aiGenerating => 'AI pisze wstęp do historii... 🤖';

  @override
  String get introCreated => 'Wprowadzenie stworzone! ✨';

  @override
  String get aiNoResponse => 'AI nie mogła odpowiedzieć.';

  @override
  String get draftManagement => 'ZARZĄDZANIE PROJEKTAMI';

  @override
  String get published => 'OPUBLIKOWANE';

  @override
  String get completed => 'UKOŃCZONE';

  @override
  String get storyCompletedMsg =>
      'Historia zostanie oznaczona jako ZAKOŃCZONA.\nTo oznacza, że ​​historia się zakończyła i nie będzie nowych rozdziałów.\n\nHistoria zostanie przeniesiona do zakładki „Zakończone”.';

  @override
  String get storyContinuingMsg =>
      'Historia zostanie oznaczona jako TRWAŁA i przeniesiona do zakładki „W toku”.';

  @override
  String get completeStoryQuestion => 'Kompletna historia?';

  @override
  String get continueStoryQuestion => 'Kontynuuj historię?';

  @override
  String get storyCompletedSuccess => 'Historia zakończona! 🎉';

  @override
  String get storyReactivated => 'Historia reaktywowana.';

  @override
  String get editStoryDetails => 'Edytuj szczegóły historii';

  @override
  String get isStoryPaidQuestion => 'Czy ta historia będzie płatna?';

  @override
  String get publishing => 'Publikowanie...';

  @override
  String get storyPublishedSuccess => 'Historia opublikowana!';

  @override
  String get chapterUpdated => 'Rozdział zaktualizowany!';

  @override
  String get chapterAdded => 'Rozdział dodany';

  @override
  String get wordCountBonus => '🌟 Ponad 1000 słów! Zdobyte punkty.';

  @override
  String get chapterDeleted => 'Rozdział usunięty.';

  @override
  String get deleteStoryQuestion => 'USUNĄĆ HISTORIĘ?';

  @override
  String get deleteStoryWarning =>
      'Tej akcji nie można cofnąć.\n\n- Historia zostanie usunięta z bazy danych.\n- Wszystkie rozdziały zostaną usunięte.\n- Zostanie usunięta z bibliotek czytelników.\n\nCzy jesteś pewien?';

  @override
  String get yesDelete => 'Tak, usuń';

  @override
  String get generalStats => 'STATYSTYKI OGÓLNE';

  @override
  String get totalWords => 'WSZYSTKIE SŁOWA';

  @override
  String get totalComments => 'CAŁOŚĆ KOMENTARZY';

  @override
  String get totalLikes => 'WSZYSTKIE POLUBIENIA';

  @override
  String get readDuration => 'CZYTAJ CZAS TRWANIA';

  @override
  String get chapterInteractionAnalysis => 'ROZDZIAŁ ANALIZA INTERAKCJI';

  @override
  String get mostRatedChapter => 'NAJBARDZIEJ OCENIONY ROZDZIAŁ';

  @override
  String get mostCommentedChapter => 'NAJCZĘŚCIEJ KOMENTOWANY ROZDZIAŁ';

  @override
  String get scopeAnalysis => 'ANALIZA ZAKRESU';

  @override
  String get longestChapter => 'NAJDŁUŻSZY ROZDZIAŁ';

  @override
  String get shortestChapter => 'NAJKRÓTSZY ROZDZIAŁ';

  @override
  String get noData => 'Brak danych';

  @override
  String get noChaptersAdded => 'Nie dodano jeszcze żadnych rozdziałów.';

  @override
  String get scheduled => 'ZAPLANOWANE';

  @override
  String get publishToAddChapters =>
      'NAJPIERW PUBLIKUJ HISTORIĘ, ABY DODAĆ ROZDZIAŁY.';

  @override
  String get writeNewChapter => 'NAPISZ NOWY ROZDZIAŁ';

  @override
  String get untitledChapter => 'Rozdział bez tytułu';

  @override
  String get editorLoadError => 'Błąd ładowania edytora';

  @override
  String get chapterUpper => 'ROZDZIAŁ';

  @override
  String get aiWriterAssistant => '✨ Asystent pisarza AI';

  @override
  String get continueStory => 'Kontynuuj historię';

  @override
  String get aiContinueDesc => 'Analizuje poprzednie rozdziały i kontynuuje.';

  @override
  String get createDraftScene => 'Utwórz wersję roboczą/scenę';

  @override
  String get aiDraftDesc => 'Podaj temat i postacie, wygeneruj scenę.';

  @override
  String get fixGrammar => 'Napraw gramatykę i przepływ';

  @override
  String get aiFixDesc => 'Edytuje bieżący tekst.';

  @override
  String get sceneCreator => 'Twórca sceny';

  @override
  String get sceneTopic => 'Temat sceny / wydarzenie';

  @override
  String get sceneTopicHint => 'Przykład: Ahmed znajduje starą skrzynię...';

  @override
  String get sceneCharacters => 'Postacie w scenie';

  @override
  String get sceneCharactersHint => 'Np.: Ahmed, Ayse...';

  @override
  String get aiReadingHistory =>
      'Czytanie poprzednich rozdziałów i kontynuacja... 📖';

  @override
  String get storyContinued => 'Historia ciąg dalszy! ✨';

  @override
  String get turkish => 'turecki';

  @override
  String get english => 'Angielski';

  @override
  String get russian => 'Rosyjski';

  @override
  String get german => 'niemiecki';

  @override
  String get french => 'Francuski';

  @override
  String get spanish => 'Hiszpański';

  @override
  String get italian => 'włoski';

  @override
  String get aiThinking => 'AI myśli... 🤖';

  @override
  String get added => 'Dodano';

  @override
  String get aiResults => 'Wyniki sztucznej inteligencji';

  @override
  String get publishingOptions => 'Opcje publikowania';

  @override
  String get publishNow => 'Opublikuj teraz';

  @override
  String get publishNowDesc => 'Rozdział staje się widoczny natychmiast.';

  @override
  String get schedulePublish => 'Zaplanuj publikację';

  @override
  String get schedulePublishDesc => 'Przewiń, aby wybrać datę i godzinę.';

  @override
  String get selectDate => 'Wybierz opcję Data';

  @override
  String get deleteChapter => 'Usuń rozdział';

  @override
  String get deleteChapterConfirm => 'Czy na pewno chcesz usunąć ten rozdział?';

  @override
  String get draftSaved => 'Wersja robocza zapisana.';

  @override
  String get editChapter => 'Edytuj rozdział';

  @override
  String get newChapter => 'Nowy rozdział';

  @override
  String get chapterTitleLabel => 'Tytuł rozdziału';

  @override
  String wordCount(int count) {
    return '$count Słowa';
  }

  @override
  String get attention => 'UWAGA!';

  @override
  String get seederWarning =>
      'Spowoduje to dodanie 50 użytkowników i setek historii do bazy danych. Kontynuować?';

  @override
  String get seederSuccess => 'Dane testowe zostały utworzone pomyślnie!';

  @override
  String get fixingData => 'Naprawianie danych... Proszę czekać.';

  @override
  String get dataFixed =>
      'Dane zostały naprawione pomyślnie! Możesz teraz szukać.';

  @override
  String get logoUpdated => 'AKTUALIZACJA LOGO!';

  @override
  String get logoReset => 'ZRESETUJ DO DOMYŚLNEGO LOGO.';

  @override
  String get paymentSuccess => 'PŁATNOŚĆ UDOSTĘPNIONA.';

  @override
  String get requestRejected => 'WNIOSEK ODRZUCONY';

  @override
  String get userVerified =>
      'UŻYTKOWNIK ZWERYFIKOWANY! POZNANO NIEBIESKI KLASEK.';

  @override
  String get featuredLimitError =>
      'DO PREZENTACJI MOŻESZ DODAĆ TYLKO 5 KSIĄŻEK.';

  @override
  String get addedToFeatured => 'KSIĄŻKA DODANA DO WYSTAWY!';

  @override
  String get removedFromFeatured => 'KSIĄŻKA USUNIĘTA Z WYSTAWY!';

  @override
  String get addNewPackage => 'DODAJ NOWY PAKIET';

  @override
  String get editPackage => 'EDYTUJ PAKIET';

  @override
  String get coinAmountHint => 'ILOŚĆ MONET (np.: 100)';

  @override
  String get priceHint => 'CENA (TL) (EX: 39,99)';

  @override
  String get deleteConfirmation => 'Usuń potwierdzenie';

  @override
  String get packageDeleteWarning => 'PACZKA ZOSTANIE USUNIĘTA ZE SKLEPU.';

  @override
  String get adminPanel => 'PANEL ADMINISTRACYJNY';

  @override
  String get dashboard => 'PANEL ROZDZIELCZY';

  @override
  String get sales => 'SPRZEDAŻ';

  @override
  String get payments => 'PŁATNOŚCI';

  @override
  String get approvals => 'APROBATY';

  @override
  String get store => 'SKLEP';

  @override
  String get showcase => 'POKAZ';

  @override
  String get settings => 'USTAWIENIA';

  @override
  String get generalStatus => 'STAN OGÓLNY';

  @override
  String get totalRevenue => 'CAŁKOWITE PRZYCHODY';

  @override
  String get totalExpense => 'CAŁKOWITY KOSZT';

  @override
  String get netProfit => 'ZYSK NETTO';

  @override
  String get totalSales => 'CAŁKOWITA SPRZEDAŻ';

  @override
  String get paidRequests => 'PŁATNE WNIOSKI';

  @override
  String get databaseTools => 'NARZĘDZIA BAZY DANYCH';

  @override
  String get createTestData => 'UTWÓRZ DANE TESTOWE (50 UŻYTKOWNIKÓW)';

  @override
  String get fixData => 'NAPRAW ISTNIEJĄCE DANYCH (Dodaj słowa kluczowe)';

  @override
  String get searchNameOrEmail => 'SZUKAJ NAZWY LUB E-MAILA';

  @override
  String get noRecordFound => 'NIE ZNALEZIONO REJESTRU.';

  @override
  String get noRequests => 'BEZ Apelacji.';

  @override
  String get noPendingRequests => 'BRAK OCZEKUJĄCYCH ODWOŁAŃ.';

  @override
  String get noEmail => 'BEZ E-MAILA';

  @override
  String get noPackagesAdd => 'BEZ PAKIETÓW. DODAJ (+)';

  @override
  String get codexCoin => 'MONETA KODEKSU';

  @override
  String get searchBookTitle => 'SZUKAJ TYTUŁU KSIĄŻKI...';

  @override
  String get bookNotFound => 'NIE ZNALEZIONO KSIĄŻKI.';

  @override
  String showcaseNumber(int number) {
    return 'Numer prezentacji: $number';
  }

  @override
  String get addToShowcase => 'DODAJ DO PREZENTACJI';

  @override
  String get full5of5 => 'PEŁNY (5/5)';

  @override
  String get appearanceLogo => 'WYGLĄD I LOGO';

  @override
  String get currentLogo => 'AKTUALNE LOGO';

  @override
  String get uploadLogo => 'PRZEŚLIJ LOGO';

  @override
  String get resetToDefault => 'ZRESETUJ DO USTAWIEŃ DOMYŚLNYCH';

  @override
  String logoSize(int size) {
    return 'ROZMIAR LOGO: ${size}px';
  }

  @override
  String get themeColors => 'KOLORY TEMATU';

  @override
  String get primaryColor => 'Kolor podstawowy';

  @override
  String get backgroundColor => 'KOLOR TŁA';

  @override
  String get pickColor => 'Wybierz kolor';

  @override
  String get editorsChoice => 'WYBÓR REDAKCJI';

  @override
  String get readNow => 'PRZECZYTAJ TERAZ';

  @override
  String get storiesOfTheDay => 'HISTORIE DNIA 📅';

  @override
  String get completedStoriesSection => 'UKOŃCZONE HISTORIE ✅';

  @override
  String get codexPicks => 'WYBORY KODEKSÓW ✨';

  @override
  String get immersiveStories => 'WCIĄGAJĄCE HISTORIE 😲';

  @override
  String get codexOriginals => 'ORYGINALNE KODEKSÓW';

  @override
  String get popularTrend => 'POPULARNE I TRENDOWE';

  @override
  String get browseCategories => 'PRZEGLĄDAJ KATEGORIE';

  @override
  String get homeTab => 'Dom';

  @override
  String get exploreTab => 'ODKRYJ';

  @override
  String get writeTab => 'Napisz';

  @override
  String get libraryTab => 'BIBLIOTEKA';

  @override
  String get profileTab => 'PROFIL';

  @override
  String get codexAiEnabled => 'KODEKS AI WŁĄCZONY';

  @override
  String get aiRequirementTitle => '💡 Wymagania systemowe';

  @override
  String get aiRequirementBody =>
      'Codex AI to wysokowydajna inteligencja, która umożliwia interakcję z postaciami w czasie rzeczywistym. Aby uzyskać najlepszą jakość, zalecamy następujące specyfikacje:';

  @override
  String get aiWarningRisk =>
      '⚠️ Ostrzeżenie: na urządzeniach poniżej wymagań mogą wystąpić opóźnienia lub nieoczekiwane awarie.';

  @override
  String get aiMinRam =>
      '• Minimum 4 GB pamięci RAM (zalecane 6 GB lub więcej)';

  @override
  String get aiGpuRequired => '• Karta graficzna z obsługą OpenCL';

  @override
  String get startAiChat => 'Rozpocznij czat AI';

  @override
  String get writersOfWeek => 'PISARZY TYGODNIA';

  @override
  String get mostActive => 'NAJBARDZIEJ AKTYWNIE';

  @override
  String get continueReading => 'KONTYNUUJ CZYTANIE';

  @override
  String get whereYouLeftOff => 'Gdzie skończyłeś';

  @override
  String get noStories => 'Nie ma jeszcze żadnych historii.';

  @override
  String get writersFlow => 'Przepływ pisarzy';

  @override
  String get storyDownloading => 'Pobieranie historii...';

  @override
  String get downloadComplete => 'Pobierz ukończone!';

  @override
  String get deleteConfirmationTitle => 'Usunąć?';

  @override
  String get deleteConfirmationBody =>
      'Ta historia zostanie usunięta z Twojego urządzenia.';

  @override
  String get downloadsDeleted => 'Pliki do pobrania usunięte.';

  @override
  String get addedToLibrary => 'Dodano do biblioteki!';

  @override
  String get removedFromLibrary => 'Usunięto z biblioteki.';

  @override
  String get offlineWarning => 'Brak internetu i historia nie została pobrana.';

  @override
  String get offlineSelectChapter => 'Tryb offline: Wybierz rozdział.';

  @override
  String get noChapters => 'Nie ma jeszcze rozdziałów.';

  @override
  String get chapter => 'Rozdział';

  @override
  String get chapters => 'Rozdziały';

  @override
  String get chapterNotDownloaded => 'Ten rozdział nie został pobrany!';

  @override
  String get lockedChapter => 'Zamknięty rozdział';

  @override
  String get lockedContentWarning =>
      'To jest oryginalna zawartość Kodeksu. Aby czytać, musisz odblokować.';

  @override
  String get unlock => 'Odblokuj';

  @override
  String get unlockCost => 'Koszt: 5 monet';

  @override
  String get chapterUnlockedEnjoy => 'Rozdział odblokowany! Cieszyć się.';

  @override
  String get insufficientCoins => 'Za mało monet';

  @override
  String get insufficientCoinsBody =>
      'Nie masz wystarczającej równowagi. Iść do sklepu?';

  @override
  String get goToStore => 'Przejdź do sklepu';

  @override
  String get tipSent => 'Wskazówka wysłana!';

  @override
  String get supportAuthor => 'Autor wsparcia';

  @override
  String get supportAuthorBody =>
      'Jeśli spodobała Ci się ta historia, możesz wysłać Monety, aby wesprzeć autora.';

  @override
  String get likes => 'Lubi';

  @override
  String get comments => 'Komentarze';

  @override
  String get views => 'widoki';

  @override
  String get readingTime => 'min. przeczytaj';

  @override
  String get offlineMode => 'Tryb offline';

  @override
  String get storyDownloadedOfflineMsg =>
      'Ta historia została pobrana. Możesz zacząć czytać.';

  @override
  String get deleteOfflineData => 'Usuń historię (dane offline)';

  @override
  String get noInternetOrStoryNotFound =>
      'Nie znaleziono internetu ani historii.';

  @override
  String get author => 'Autor';

  @override
  String get noSummary => 'Brak podsumowania.';

  @override
  String get summary => 'Podsumowanie';

  @override
  String get characters => 'Bohaterowie';

  @override
  String get adultWarning => 'DOROSLI (18+)';

  @override
  String get general => 'Generał';

  @override
  String get copyrightUnknown => 'Prawa autorskie nieznane';

  @override
  String get startReading => 'Zacznij czytać';

  @override
  String get youMayAlsoLike => 'Może Ci się również spodobać';

  @override
  String get cost5Coins => 'Koszt: 5 monet';

  @override
  String get chapterUnlockedMsg => 'Rozdział odblokowany! Cieszyć się.';

  @override
  String get tipSentMsg => 'Wskazówka wysłana!';

  @override
  String get downloadCompleteMsg => 'Pobierz ukończone!';

  @override
  String get insufficientBalance => 'NIEWYSTARCZAJĄCA RÓWNOWAGA';

  @override
  String get tipSentSuccess => 'WSKAZÓWKA WYSŁANA! 🎉';

  @override
  String get chapterLockedTitle => 'Rozdział zamknięty';

  @override
  String get chapterLockedDesc =>
      'Aby przeczytać, musisz odblokować ten rozdział Oryginału Kodeksu.';

  @override
  String get unlockWith5Coins => 'Odblokuj za pomocą 5 monet';

  @override
  String get addInlineComment => 'Dodaj komentarz wbudowany';

  @override
  String get commentedText => 'Skomentowany tekst:';

  @override
  String get yourComment => 'Twój komentarz:';

  @override
  String get writeYourOpinion => 'Napisz swoją opinię...';

  @override
  String get saveComment => 'Zapisz komentarz';

  @override
  String get inlineCommentSaved => 'Wbudowany komentarz został zapisany!';

  @override
  String get chapterComments => 'Komentarze do rozdziału';

  @override
  String get inlineComments => 'Komentarze wbudowane';

  @override
  String get beFirstToComment => 'Bądź pierwszą osobą, która skomentuje!';

  @override
  String get noInlineComments =>
      'Nie ma jeszcze komentarzy wbudowanych. Wybierz tekst, aby go dodać!';

  @override
  String get writeChapterComment => 'Napisz swój komentarz...';

  @override
  String get commentSent => 'Komentarz wysłany!';

  @override
  String get appearanceSettings => 'Ustawienia wyglądu';

  @override
  String get theme => 'Motyw';

  @override
  String get dayTheme => 'Dzień';

  @override
  String get sepiaTheme => 'Sepia';

  @override
  String get nightTheme => 'Noc';

  @override
  String get fontSize => 'Rozmiar czcionki';

  @override
  String get fontType => 'Typ czcionki';

  @override
  String get defaultFont => 'Domyślne';

  @override
  String get serifFont => 'Szeryf';

  @override
  String get monospaceFont => 'Monoprzestrzeń';

  @override
  String get supportWriterTitle => 'WSPARCIE AUTORA 🎁';

  @override
  String get supportWriterDesc => 'Wyślij monety, aby podziękować autorowi.';

  @override
  String get editProfile => 'EDYTUJ PROFIL';

  @override
  String get setProfilePic => 'Ustaw zdjęcie profilowe';

  @override
  String get setCoverPic => 'Ustaw zdjęcie na okładce';

  @override
  String get usernameError =>
      'Nazwa użytkownika musi składać się z co najmniej 4 znaków i nie zawierać spacji.';

  @override
  String get basicInfo => 'PODSTAWOWE INFORMACJE';

  @override
  String get displayName => 'NAZWA WYŚWIETLANA';

  @override
  String get usernameLabel => 'NAZWA UŻYTKOWNIKA';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'SZCZEGÓŁY';

  @override
  String get location => 'LOKALIZACJA';

  @override
  String get birthDateLabel => 'DATA URODZENIA (DD-MM-RRRR)';

  @override
  String get writingStyle => 'Styl pisania';

  @override
  String get website => 'STRONA WWW';

  @override
  String get favGenre => 'Ulubiony gatunek';

  @override
  String get updateFullStory => 'Zaktualizuj pełną historię';

  @override
  String get updated => 'Zaktualizowano!';

  @override
  String get writerWallet => 'Portfel pisarza 💰';

  @override
  String get pleaseLogin => 'Proszę się zalogować.';

  @override
  String get walletNotFound => 'Nie znaleziono danych portfela.';

  @override
  String get activateWallet => 'Aktywuj Portfel';

  @override
  String get totalEarnings => 'Całkowite zarobki';

  @override
  String get earned => 'Zdobyte';

  @override
  String get commission => 'Komisja';

  @override
  String get net => 'netto';

  @override
  String get withdrawMoney => 'Wypłacić pieniądze';

  @override
  String get lastTransactions => 'Ostatnie transakcje';

  @override
  String get noTransactions => 'Nie ma jeszcze żadnych transakcji.';

  @override
  String get boughtChapter => 'kupiłem rozdział';

  @override
  String get withdrawalRequest => 'Żądanie wypłaty';

  @override
  String withdrawableAmount(double amount) {
    return 'Wypłacalne: $amount ₺';
  }

  @override
  String get fullName => 'Pełne imię i nazwisko';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Kwota (TL)';

  @override
  String get submitRequest => 'Prześlij żądanie';

  @override
  String get requestReceived => 'Otrzymano prośbę o wypłatę!';

  @override
  String get newFollower => 'Nowy obserwujący 🎉';

  @override
  String get startedFollowingYou => 'zacząłem Cię śledzić!';

  @override
  String get unfollow => 'PRZESTAŃ OBSERWOWAĆ';

  @override
  String get follow => 'Śledź';

  @override
  String get weeklyRank => 'RANKING TYGODNIOWY';

  @override
  String youAreRanked(int rank) {
    return 'JESTEŚ W RANKINGU #$rank';
  }

  @override
  String get readingStats => 'CZYTANIE STATYSTYK';

  @override
  String get words => 'SŁOWA';

  @override
  String get books => 'KSIĄŻKI';

  @override
  String get points => 'PUNKTY';

  @override
  String get streak => 'Smuga';

  @override
  String get badgeCollection => 'KOLEKCJA ODZNAK';

  @override
  String get favGenres => 'ULUBIONE GATUNKI';

  @override
  String get viewTable => 'ZOBACZ TABELĘ';

  @override
  String get stories => 'HISTORIE';

  @override
  String get boards => 'DESKI';

  @override
  String get achievements => 'OSIĄGNIĘCIA';

  @override
  String get about => 'O';

  @override
  String get addNewPhoto => 'DODAJ NOWE ZDJĘCIE';

  @override
  String get uploading => 'Przesyłanie...';

  @override
  String get boardEmpty => 'PANEL PUSTY';

  @override
  String get sharePhoto => 'UDOSTĘPNIJ ZDJĘCIE';

  @override
  String get writeDescription => 'Napisz opis...';

  @override
  String get fastUploadStarted => 'Rozpoczęło się szybkie przesyłanie...';

  @override
  String get success => 'SUKCES!';

  @override
  String get deletePhotoWarning =>
      'To zdjęcie zostanie trwale usunięte z Twojej tablicy.';

  @override
  String get photoDeleted => 'Zdjęcie usunięte.';

  @override
  String get wordHunter => 'ŁOWCA SŁÓW';

  @override
  String get chapterBeast => 'ROZDZIAŁ BESTIA';

  @override
  String get masterWriter => 'MISTRZ PISARZA';

  @override
  String get wordWizard => 'KREATOR SŁÓW';

  @override
  String get commentator => 'KOMENTATOR';

  @override
  String get critic => 'KRYTYK';

  @override
  String get phenomenon => 'ZJAWISKO';

  @override
  String get explorer => 'ODKRYWCA';

  @override
  String get streakCatcher => 'Łapacz smug';

  @override
  String get librarian => 'BIBLIOTEKARZ';

  @override
  String noStoriesInCat(String category) {
    return 'Brak artykułów w „$category”.';
  }

  @override
  String get messages => 'Wiadomości';

  @override
  String get noMessagesYet => 'Nie ma jeszcze żadnych wiadomości.';

  @override
  String get searchUser => 'Wyszukaj użytkownika...';

  @override
  String get userNotFound => 'Nie znaleziono użytkownika';

  @override
  String get noChatHistory => 'Żadnej historii. Przywitaj się! 👋';

  @override
  String get photoMessage => '📷 Fot';

  @override
  String get writeMessage => 'Napisz wiadomość...';

  @override
  String get rooms => 'Pokoje';

  @override
  String get pinnedMessages => 'Przypięte wiadomości';

  @override
  String slowModeHint(int count) {
    return 'Aktywny tryb wolny (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Wiadomość w $roomName...';
  }

  @override
  String get searchMessagesHint => 'Szukaj w wiadomościach...';

  @override
  String get channelType => 'Typ kanału';

  @override
  String get generalChannel => 'Ogólne (każdy może publikować)';

  @override
  String get announcementChannel => 'Kanał ogłoszeń';

  @override
  String get onlyAdminsCanPost => 'Tylko administratorzy mogą publikować.';

  @override
  String get channelName => 'Nazwa kanału';

  @override
  String get readingBuddy => 'Czytający kolego';

  @override
  String get matchModeClosed => 'Tryb meczu zamknięty';

  @override
  String get matchModeDesc =>
      'Włącz system dopasowywania, aby spotykać ludzi czytających te same książki co Ty.\n\nTwoje zdjęcia i zainteresowania będą działać jako Twoja wizytówka.';

  @override
  String get startMatching => 'Rozpocznij dopasowywanie';

  @override
  String get whoAreYouLookingFor => 'Kogo szukasz?';

  @override
  String get everyone => 'Wszyscy';

  @override
  String get matchFound => '🔥 ZNALEZIONO DOPASOWANIE!';

  @override
  String matchedWith(String name) {
    return 'Dopasowałeś się do $name!';
  }

  @override
  String get startChattingDesc =>
      'Możesz rozpocząć rozmowę na ekranie Wiadomości.';

  @override
  String get keepSwiping => 'Przesuwaj dalej';

  @override
  String get writeMessageBtn => 'Napisz wiadomość';

  @override
  String get noOneLeft => 'Na razie nie ma już żadnych meczów.';

  @override
  String noOneInCat(String category) {
    return 'Nie znaleziono nikogo w $category.';
  }

  @override
  String get resetHistoryRetry => 'Zresetuj historię i spróbuj ponownie';

  @override
  String get sameBookReason => 'Czytanie tej samej książki 📖';

  @override
  String get commonInterestsReason => 'Wspólne zainteresowania 🎭';

  @override
  String get discoverNewReason => 'Odkryj kogoś nowego 👋';

  @override
  String get myLibrary => 'MOJA BIBLIOTEKA';

  @override
  String get downloads => 'DO POBRANIA';

  @override
  String get libraryEmpty =>
      'Biblioteka jest pusta.\nDodaj historie z Eksploruj!';

  @override
  String get downloadsEmpty =>
      'Brak plików do pobrania.\nMożesz pobrać ze szczegółów historii.';

  @override
  String get deletingAllNotifications => 'Usuwanie wszystkich powiadomień...';

  @override
  String get noNotificationsToDelete => 'Brak powiadomień do usunięcia.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count powiadomienia usunięte.';
  }

  @override
  String deleteError(String error) {
    return 'Błąd podczas usuwania: $error';
  }

  @override
  String get notifications => 'Powiadomienia';

  @override
  String get deleteAllConfirm => 'Usuń wszystko';

  @override
  String get deleteAllWarning =>
      'Wszystkie powiadomienia zostaną usunięte. Czy jesteś pewien?';

  @override
  String get profileInfoMissing =>
      'Brak informacji o profilu. Błąd rejestracji powiadomienia.';

  @override
  String get noNotifications => 'Nie ma jeszcze żadnych powiadomień.';

  @override
  String get newChapterPrefix => 'Nowy rozdział:';

  @override
  String get newInlineCommentTitle => 'Nowy komentarz wbudowany 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name skomentował Twój wybór.';
  }

  @override
  String get deleteAccountWarning =>
      'Jeśli zalogujesz się w ciągu 30 dni, będziesz mógł przywrócić swoje konto.\nPo 30 dniach wszystkie dane zostaną TRWAŁE USUNIĘTE.';

  @override
  String get continueBtn => 'KONTYNUUJ';

  @override
  String get securityCheck => 'KONTROLA BEZPIECZEŃSTWA';

  @override
  String get enterPasswordConfirm => 'Wprowadź hasło w celu potwierdzenia.';

  @override
  String get verificationRequest => 'PROŚBA O WERYFIKACJĘ';

  @override
  String get verificationRequestDesc =>
      'Czy potwierdzasz, że Twoje konto jest oryginalne i godne uwagi?\n\nZgłoszenie zostanie utworzone w Panelu Administracyjnym.';

  @override
  String get submitApplication => 'ZŁOŻ WNIOSEK';

  @override
  String get applicationSent => 'Aplikacja wysłana pomyślnie!';

  @override
  String get verifiedAccount => 'KONTO ZWERYFIKOWANE';

  @override
  String get applicationUnderReview => 'WNIOSEK W OCENIE';

  @override
  String get requestVerification => 'POPROŚ o WERYFIKACJĘ';

  @override
  String get account => 'KONTO';

  @override
  String get logout => 'WYLOGUJ SIĘ';

  @override
  String get codexStore => 'Sklep Codex 💎';

  @override
  String get webPaymentNotSupported =>
      'Płatności internetowe nie są obsługiwane';

  @override
  String get useMobileForCoins =>
      'Skorzystaj z naszej aplikacji mobilnej, aby kupić monety lub obejrzeć reklamy.';

  @override
  String get paymentFailed => 'Płatność nie powiodła się.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Sukces! $amount Załadowano monety.';
  }

  @override
  String get freeCoin => 'Darmowa moneta';

  @override
  String get watchAdEarnCoin => 'Obejrzyj reklamę, zdobądź 1 monetę!';

  @override
  String get watch => 'OBEJRZYJ';

  @override
  String get googlePlayPackages => 'Pakiety Google Play';

  @override
  String get appStorePackages => 'Pakiety App Store';

  @override
  String get productNotFound => 'Nie znaleziono produktu.';

  @override
  String get storeConnectionFailed => 'Połączenie ze sklepem nie powiodło się.';

  @override
  String get leaderboard => 'Tablica liderów 🏆';

  @override
  String get metricWord => 'Słowo';

  @override
  String get metricRating => 'Ocena';

  @override
  String get metricFollower => 'Obserwujący';

  @override
  String shareImageText(String url) {
    return 'Sprawdź to w aplikacji Codex: $url';
  }

  @override
  String get ended => 'ZAKOŃCZONE';

  @override
  String get continueReadingBtn => 'Kontynuuj czytanie';

  @override
  String get newMatchGreeting => 'To mecz! Przywitaj się 👋';

  @override
  String get ongoing => 'Trwa';

  @override
  String get newStory => 'Nowa historia';

  @override
  String get categorySelectLabel => 'Wybór kategorii';

  @override
  String get youngAdult => 'Młody dorosły';

  @override
  String get newAdult => 'Nowy dorosły';

  @override
  String get adult => 'Dorosły';

  @override
  String get createStoryTitle => 'Utwórz historię';

  @override
  String get createButton => 'Utwórz';

  @override
  String get coverSelect => 'Wybierz Okładka';

  @override
  String get pickCategory => 'Wybierz kategorię';

  @override
  String get addCharacterLabel => 'Dodaj postać';

  @override
  String get targetAudienceLabel => 'Grupa docelowa';

  @override
  String get descriptionIntroLabel => 'Wprowadzenie/Opis';

  @override
  String get aiIntroButton => 'Napisz wprowadzenie za pomocą AI';

  @override
  String get introHint => 'Przedstaw krótko swoją historię...';

  @override
  String get addTagLabel => 'Dodaj znacznik';

  @override
  String get copyrightsLabel => 'Prawa autorskie';

  @override
  String get copyrightTypeLabel => 'Typ praw autorskich';

  @override
  String get copyrightAcceptLabel => 'Akceptuję prawa autorskie i regulamin.';

  @override
  String get searchHint => 'Wyszukaj książkę, temat lub tag...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Szukaj w $categoryName...';
  }

  @override
  String get works => 'Działa';

  @override
  String get woman => 'Kobieta';

  @override
  String get man => 'Człowieku';

  @override
  String get startChatting => 'Zacznij rozmawiać';

  @override
  String get matchScreenTitle => 'Ekran dopasowania';

  @override
  String get filter => 'Filtruj';

  @override
  String get noMatchesLeft => 'Brak meczów';

  @override
  String noMatchesFilter(String gender) {
    return 'Brak dopasowań w $gender';
  }

  @override
  String get resetHistory => 'Zresetuj historię';

  @override
  String get notSpecified => 'Nie określono';

  @override
  String get catAction => 'Akcja';

  @override
  String get catSciFi => 'Sci-Fi';

  @override
  String get catDystopia => 'Dystopia';

  @override
  String get catFantasy => 'Fantazja';

  @override
  String get catTeen => 'Literatura młodzieżowa';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Thriller';

  @override
  String get catMystery => 'Tajemnica';

  @override
  String get catHorror => 'Przerażenie';

  @override
  String get catWerewolf => 'Wilkołak';

  @override
  String get catNonFiction => 'Literatura faktu';

  @override
  String get catHumor => 'Humor';

  @override
  String get catParanormal => 'zjawiska paranormalne';

  @override
  String get catRomance => 'Romans';

  @override
  String get catSpiritual => 'Duchowy';

  @override
  String get catPoetry => 'Poezja';

  @override
  String get catHistorical => 'Fikcja historyczna';

  @override
  String get catVampire => 'Wampir';

  @override
  String get catLiterary => 'Fikcja literacka';

  @override
  String get catFanfic => 'Fanfik';

  @override
  String get catDrama => 'Dramat';

  @override
  String get catFuturistic => 'Futurystyczny';

  @override
  String get catClassics => 'Klasyka';

  @override
  String get catBiography => 'Biografia';

  @override
  String get catPhilosophy => 'Filozofia';

  @override
  String get catNovella => 'nowela';

  @override
  String get cantStopReading => 'Nie mogę przestać czytać';

  @override
  String get home => 'Dom';

  @override
  String get explore => 'Eksploruj';

  @override
  String get write => 'Napisz';

  @override
  String get library => 'Biblioteka';

  @override
  String get profile => 'Profil';

  @override
  String get writersOfTheWeek => 'Pisarze tygodnia';

  @override
  String get downloaded => 'Pobrano';

  @override
  String get emptyLibrary =>
      'Biblioteka pusta. Dodaj nowe historie z Eksploruj.';

  @override
  String get emptyDownloads => 'Nie pobrano jeszcze żadnych historii.';

  @override
  String get sendTip => 'Wyślij wskazówkę';

  @override
  String get profileTitle => 'Profil';

  @override
  String get followers => 'obserwujących';

  @override
  String get following => 'Śledzenie';

  @override
  String get readingLists => 'KOLEKCJE';

  @override
  String get aboutMe => 'O mnie';

  @override
  String get joined => 'Dołączył';

  @override
  String get logOut => 'WYLOGUJ SIĘ';

  @override
  String get deleteAccount => 'Usuń konto';

  @override
  String get noWorksYet => 'Nie udostępniono jeszcze żadnych prac.';

  @override
  String get noReadingLists =>
      'Nie utworzono jeszcze żadnych list czytelniczych.';

  @override
  String get editProfileTitle => 'Edytuj profil';

  @override
  String get changeProfilePhoto => 'Zmień zdjęcie profilowe';

  @override
  String get changeCoverPhoto => 'Zmień zdjęcie na okładce';

  @override
  String get enterUsername => 'Wpisz nazwę użytkownika';

  @override
  String get bioHint => 'Krótko opisz siebie...';

  @override
  String get websiteHint =>
      'Link do strony internetowej lub mediów społecznościowych';

  @override
  String get locationHint => 'Miasto, kraj';

  @override
  String get saveChanges => 'Zapisz zmiany';

  @override
  String get profileUpdated => 'Profil został pomyślnie zaktualizowany!';

  @override
  String get uploadingImage => 'Przesyłanie obrazu...';

  @override
  String get imageUploadError => 'Błąd przesyłania obrazu.';

  @override
  String get enterValidUrl => 'Proszę wprowadzić prawidłowy adres URL.';

  @override
  String get createdBoards => 'Utworzone tablice';

  @override
  String get earnedBadges => 'Zdobyte odznaki';

  @override
  String get totalPoints => 'Suma punktów';

  @override
  String get userBio => 'Biografia użytkownika';

  @override
  String get noBadgesYet => 'Nie zdobyto jeszcze żadnych odznak.';

  @override
  String get supportButton => 'Wsparcie';

  @override
  String get sendGift => 'Wyślij prezent';

  @override
  String get gift => 'Prezent';

  @override
  String get supportConfirmTitle => 'Wsparcie dla pisarza';

  @override
  String get supportConfirmMsg =>
      'Czy chcesz wysłać monety, aby wesprzeć tę historię?';

  @override
  String get giftSentThanks => 'Dziękujemy za wsparcie! 🎁';

  @override
  String get onlineStatus => 'W Internecie';

  @override
  String get offlineStatus => 'Nieaktywny';

  @override
  String get typingStatus => 'Wpisywanie...';

  @override
  String lastSeen(String time) {
    return 'Ostatnio widziany: $time';
  }

  @override
  String get typeSomething => 'Wpisz coś...';

  @override
  String get deleteChatTitle => 'Usuń czat';

  @override
  String get deleteChatConfirm =>
      'Ten czat zostanie trwale usunięty. Czy jesteś pewien?';

  @override
  String get blockUserTitle => 'Zablokuj użytkownika';

  @override
  String get blockUserConfirm =>
      'Czy na pewno chcesz zablokować tego użytkownika?';

  @override
  String get muteNotifications => 'Wycisz powiadomienia';

  @override
  String get unmuteNotifications => 'Wyłącz wyciszenie powiadomień';

  @override
  String get yesterday => 'Wczoraj';

  @override
  String get audioMessage => 'Wiadomość dźwiękowa';

  @override
  String get videoMessage => 'wideo';

  @override
  String get fileMessage => 'Plik';

  @override
  String get markAllRead => 'Oznacz wszystkie jako przeczytane';

  @override
  String get clearAll => 'Wyczyść wszystko';

  @override
  String get notificationSettings => 'Ustawienia powiadomień';

  @override
  String newFollowerNotif(String name) {
    return '$name zaczął Cię obserwować.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name podobała Ci się Twoja historia: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name skomentował Twoją historię.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Nowy rozdział';
  }

  @override
  String get systemMessage => 'Komunikat systemowy';

  @override
  String get earlier => 'Wcześniej';

  @override
  String get newNotif => 'Nowy';

  @override
  String get monthlyRank => 'Ranking miesięczny';

  @override
  String get allTimeRank => 'Cały czas';

  @override
  String get topWriters => 'Najlepsi pisarze';

  @override
  String get topReaders => 'Najlepsi czytelnicy';

  @override
  String get rankColumn => 'Ranga';

  @override
  String get scoreColumn => 'Wynik';

  @override
  String get userColumn => 'Użytkownik';

  @override
  String get retention => 'Zatrzymanie';

  @override
  String get audience => 'Publiczność';

  @override
  String get avgReadingTime => 'Śr. Czas czytania';

  @override
  String get readerRetention => 'Zatrzymanie czytelnika';

  @override
  String get ageGroups => 'Grupy wiekowe';

  @override
  String get dailyReadsTitle => 'Dzienne odczyty (ostatnie 14 dni)';

  @override
  String get noDailyData => 'Brak jeszcze danych dziennych.';

  @override
  String get dailyDataDesc =>
      'Po rozpoczęciu odczytów zobaczysz tutaj wykres oparty na dacie.';

  @override
  String get noReadingData => 'Nie ma jeszcze danych odczytu.';

  @override
  String get readingDataDesc =>
      'Wykres będzie się pojawiał, gdy czytelnicy będą czytać rozdziały.';

  @override
  String get realReadingStats =>
      'Prawdziwe statystyki czytania według rozdziałów';

  @override
  String get noAudienceData => 'Za mało danych o odbiorcach.';

  @override
  String get audienceDataDesc =>
      'Dane będą się pojawiać w miarę zwiększania się liczby odbiorców.';

  @override
  String get writerSubscription => 'Subskrypcja pisarza';

  @override
  String get subscribe => 'SUBSKRYBUJ';

  @override
  String get subscribed => 'Zasubskrybowano';

  @override
  String subscriptionInfo(int amount) {
    return 'Subskrypcja: $amount Monety / Miesiąc';
  }

  @override
  String get subscribeConfirm => 'Czy chcesz subskrybować?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Wesprzyj autora $name, subskrybując co miesiąc.\n\nKoszt: $name monet';
  }

  @override
  String get insufficientCoinsSub =>
      'Niewystarczająca równowaga. Iść do sklepu?';

  @override
  String get subscriptionSuccess => 'Subskrybowano pomyślnie!';

  @override
  String get subscriptionRevenue => 'Korzyści z przewagi w zakresie przychodów';

  @override
  String get shareQuote => 'Udostępnij cytat';

  @override
  String get shareAsImage => 'Udostępnij jako obraz';

  @override
  String get shareOnInstagram => 'Udostępnij';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Cytat z $storyTitle...';
  }

  @override
  String get codexOriginal => 'KODEKS ORYGINALNY';

  @override
  String get subscriptionApply => 'Aplikacja autora subskrypcji';

  @override
  String get subscriptionActive => 'Subskrypcja aktywna';

  @override
  String get subscriptionPending => 'Oczekujący wniosek o subskrypcję';

  @override
  String get subscriptionDialogTitle => 'WNIOSEK O SUBSKRYPCJĘ';

  @override
  String get subscriptionRequirementMsg =>
      'Aby zarabiać i otwierać subskrypcje, musisz spełniać:';

  @override
  String get subscriptionRequirement1 => 'Opublikuj co najmniej 1 książkę';

  @override
  String get subscriptionRequirement2 => 'Łącznie 10 000 odczytów';

  @override
  String get verificationRequirement3 => '1000 obserwujących';

  @override
  String get verificationRequirementMsg =>
      'Aby uzyskać Odznakę Weryfikowaną (niebieski haczyk), musisz spełnić:';

  @override
  String get verificationApply => 'Wniosek o weryfikację konta';

  @override
  String get verificationPending => 'Oczekujący wniosek o weryfikację';

  @override
  String get verificationActive => 'Zweryfikowane konto';

  @override
  String get sendApplication => 'ZŁOŻ WNIOSEK';

  @override
  String get cleanupFeatured => 'WYCZYŚĆ NIEPRAWIDŁOWE WPISY';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Wyczyszczono $count nieprawidłowe wpisy.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Subskrybuj $name!';
  }

  @override
  String get subscribeBenefit =>
      'Uzyskaj dostęp do ekskluzywnych treści i wspieraj swojego autora.';

  @override
  String get startSubscription => 'ROZPOCZNIJ SUBSKRYPCJĘ';

  @override
  String get searchPlaceholder => 'Wyszukaj książkę lub autora...';

  @override
  String get noResultsFound => 'Nie znaleziono żadnych wyników';

  @override
  String get offlineSyncError =>
      'Synchronizacja danych offline nie powiodła się.';

  @override
  String get minWithdrawLimit => 'Minimalny limit wypłat';

  @override
  String get minWithdrawLimitShort => 'Min. Wycofaj';

  @override
  String get insufficientLimit => 'Niewystarczający limit';

  @override
  String get giftAndSales => 'Prezenty i sprzedaż rozdziałów';

  @override
  String get subscriptionEarnings => 'Zarobki z subskrypcji';

  @override
  String get grossEarnings => 'Zarobki brutto:';

  @override
  String get deductionRate => 'Stawka odliczenia:';

  @override
  String get netEarnings => 'Zarobki netto:';

  @override
  String get subscriptionIncome => 'Dochód z subskrypcji';

  @override
  String get chapterSaleIncome => 'Rozdział Dochody ze sprzedaży';

  @override
  String get unknownReader => 'Nieznany Czytelnik';

  @override
  String get globalPaymentInfo => 'Identyfikator Swift / Payoneer / portfela';

  @override
  String get sponsoredAd => 'Reklama sponsorowana';

  @override
  String get adDescription => 'Usuń reklamy, uzyskując Premium!';

  @override
  String get lookNow => 'Sprawdź teraz';

  @override
  String crossedPathMsg(String roadName) {
    return 'Skrzyżowaliście ścieżki w $roadName';
  }

  @override
  String get reportUser => 'Zgłoś użytkownika';

  @override
  String get reportReasonDesc => 'Podaj powód:';

  @override
  String get reason => 'Powód...';

  @override
  String get userUnblocked => 'Użytkownik odblokowany.';

  @override
  String get youBlockedThisUser =>
      'Zablokowałeś tego użytkownika. Nie można wysłać wiadomości.';

  @override
  String get editMessage => 'Edytuj';

  @override
  String get deleteMessage => 'Usuń wiadomość';

  @override
  String get replyMessage => 'Odpowiedz';

  @override
  String get messageDeleted => 'Ta wiadomość została usunięta';

  @override
  String get messageEdited => '(edytowane)';

  @override
  String get you => 'Ty';

  @override
  String get privacyPolicyTitle => 'Polityka prywatności';

  @override
  String get termsOfUseTitle => 'Warunki użytkowania';

  @override
  String get privacyPolicyContent =>
      'POLITYKA PRYWATNOŚCI I OCHRONA DANYCH\nOstatnia aktualizacja: 27 grudnia 2025 r\n\n1. WSTĘP\nCodex („Aplikacja”, „My”) zobowiązuje się do ochrony prywatności naszych użytkowników („Użytkownik”, „Ty”). Niniejsza Polityka prywatności szczegółowo wyjaśnia, w jaki sposób Twoje dane osobowe są gromadzone, przetwarzane, przechowywane i udostępniane podczas korzystania z naszej aplikacji mobilnej.\n\n2. ZBIERANE DANE\nAby świadczyć i ulepszać nasze usługi, zbieramy następujące rodzaje danych:\n\nA. Informacje, które podajesz:\n• Informacje o koncie: Adres e-mail, nazwa użytkownika, hasło (szyfrowane) i zdjęcie profilowe podane podczas rejestracji.\n• Treści użytkownika (UGC): napisane historie, książki, treść rozdziałów, komentarze, komentarze wbudowane i utworzone listy lektur.\n• Komunikacja: Korespondencja z naszym zespołem wsparcia.\n\nB. Informacje zbierane automatycznie:\n• Informacje o urządzeniu: model urządzenia, wersja systemu operacyjnego, unikalne identyfikatory urządzenia (ID urządzenia), adres IP.\n• Dane dotyczące użytkowania: czas czytania, przeglądane strony, kliknięcia, interakcje i historia nawigacji w aplikacji.\n• Dane lokalizacji: Ogólne dane o lokalizacji (na poziomie kraju/miasta) mogą być wykorzystywane do celów analitycznych (bez precyzyjnego śledzenia GPS).\n\n3. CEL WYKORZYSTANIA DANYCH\nZebrane dane wykorzystujemy w następujących celach:\n• Świadczenie usług: zapewnienie podstawowych funkcji (czytanie/pisanie historii).\n• Personalizacja: aby polecać książki odpowiadające Twoim zainteresowaniom i wyświetlać odpowiednie reklamy.\n• Bezpieczeństwo: zapobieganie oszustwom, blokowanie spamu i zabezpieczanie dostępu do konta.\n• Analityka: do pomiaru wydajności aplikacji i naprawiania błędów.\n• Obowiązki prawne: Odpowiadanie na wnioski prawne.\n\n4. USŁUGI I UDOSTĘPNIANIE OSÓB TRZECICH\nTwoje dane mogą być udostępniane następującym zaufanym zewnętrznym usługodawcom w celu obsługi aplikacji:\n\n• Baza Firebase Google:\n  - Uwierzytelnianie: Do bezpiecznego uwierzytelniania tożsamości.\n  - Firestore i pamięć masowa: do przechowywania danych i obrazów w chmurze.\n  - Analityka: Aby anonimowo analizować statystyki użytkowania.\n  - Crashlytics: Aby sprawdzić raporty o awariach aplikacji.\n\n• Google AdMob:\n  - Wykorzystuje identyfikatory urządzeń (identyfikator reklamowy) do wyświetlania spersonalizowanych reklam w aplikacji.\n\n5. BEZPIECZEŃSTWO DANYCH\nTwoje dane są chronione przez standardowe protokoły bezpieczeństwa (szyfrowanie SSL/TLS) i przechowywane na bezpiecznych serwerach Firebase. Jednak żadna transmisja przez Internet nie może być gwarantowana w 100% bezpieczna.\n\n6. PRYWATNOŚĆ DZIECI\nNasza aplikacja nie jest przeznaczona dla dzieci poniżej 13 roku życia. Jeśli odkryjemy, że świadomie zebraliśmy dane osobowe dziecka poniżej 13 roku życia, natychmiast je usuniemy.\n\n7. USUWANIE DANYCH (USUWANIE KONTA)\nUżytkownicy mogą w każdej chwili trwale usunąć swoje konto i wszystkie dane osobowe korzystając z opcji „Usuń konto” w Ustawieniach. Proces usuwania jest nieodwracalny, a cała treść (historie, komentarze) jest usuwana z bazy danych lub anonimizowana.\n\n8. SKONTAKTUJ SIĘ Z NAMI\nJeśli masz pytania dotyczące tej polityki, skontaktuj się z nami:\nE-mail: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'WARUNKI KORZYSTANIA (EULA)\nOstatnia aktualizacja: 27 grudnia 2025 r\n\n1. STRONY I AKCEPTACJA\nNiniejsze Warunki użytkowania stanowią wiążącą umowę pomiędzy każdym, kto pobiera i korzysta z aplikacji Codex („Użytkownik”) i Codex („Firma”). Korzystając z aplikacji, wyrażasz zgodę na niniejsze warunki.\n\n2. BEZPIECZEŃSTWO KONTA\n• Użytkownicy są osobiście odpowiedzialni za bezpieczeństwo swojego konta.\n• Dzielenie się hasłami jest surowo zabronione.\n• Tworzenie kont w imieniu innych osób lub podszywanie się pod inne osoby jest niedozwolone.\n\n3. POLITYKA TREŚCI I ZACHOWANIE UŻYTKOWNIKA (UGC)\nCodex pozwala użytkownikom tworzyć treści. Poniższe działania są BARDZO ZABRONIONE i skutkują trwałym zamknięciem konta (banem):\n\nA. Zabronione treści:\n• Mowa nienawiści: dyskryminacja i zniewaga ze względu na rasę, religię, płeć, orientację seksualną lub pochodzenie etniczne.\n• Przemoc i znęcanie się: groźby, molestowanie, zachęty do samobójstwa lub teksty zawierające skrajną przemoc.\n• Pornografia: materiały o charakterze jednoznacznie seksualnym i wszelkie treści związane z wykorzystywaniem dzieci.\n• Nielegalna działalność: handel narkotykami, sprzedaż broni lub podżeganie do przestępstwa.\n\nB. Spam i manipulacja:\n• Powtarzające się komentarze, fałszywe liczniki odczytów lub manipulacje systemem.\n\n4. WŁASNOŚĆ INTELEKTUALNA I PRAWA AUTORSKIE\n• Prawa autora: Prawa autorskie do opowiadań i książek napisanych w Kodeksie NALEŻĄ W 100% DO CIEBIE. Codex nie rości sobie prawa własności do Twojej pracy.\n• Udzielenie licencji: Przesyłając zawartość do aplikacji, udzielasz firmie Codex ogólnoświatowej, bezpłatnej licencji na wyświetlanie, publikowanie, promowanie i przechowywanie tej zawartości w aplikacji.\n• Naruszenie praw autorskich: Kopiowanie cudzej pracy bez zgody (plagiat) jest zabronione. Treści naruszające prawa zostaną usunięte, a konta recydywistów zostaną zamknięte.\n\n5. SUBSKRYPCJA I PRODUKTY WIRTUALNE (MONETY)\n• System monet: „Monety” zakupione w aplikacji to produkty wirtualne, a nie prawdziwa waluta.\n• Polityka zwrotów: Ze względu na charakter towarów cyfrowych zakupy za monety nie podlegają zwrotowi.\n• Model zarobkowy: Autorzy mogą żądać wypłat zarobionych w systemie subskrypcji w ramach zasad i progów określonych przez Codex.\n\n6. WYŁĄCZENIE ODPOWIEDZIALNOŚCI\nAplikacja jest dostarczana „TAK JAK JEST”. Codex nie gwarantuje nieprzerwanego i wolnego od błędów działania ani ochrony danych przed wszelkimi stratami. Codex nie ponosi odpowiedzialności za treści udostępniane przez użytkowników.\n\n7. ZMIANY\nCodex zastrzega sobie prawo do aktualizacji niniejszych warunków w dowolnym momencie. O ważniejszych zmianach poinformujemy w aplikacji.';

  @override
  String get genreTraveler => 'Podróżnik gatunkowy';

  @override
  String get marathonRunner => 'Maratończyk';

  @override
  String get speedReader => 'Szybki czytnik';

  @override
  String get libraryWorm => 'Robak biblioteczny';

  @override
  String get loyalReader => 'Lojalny czytelnik';

  @override
  String get consistencyKing => 'Król spójności';

  @override
  String get bestSeller => 'Najlepszy sprzedawca';

  @override
  String get lordOfWords => 'Pan słów';

  @override
  String get firstStep => 'Pierwszy krok';

  @override
  String get sharer => 'Udostępniacz';

  @override
  String get patron => 'Patron';

  @override
  String get founder => 'Członek założyciel';

  @override
  String get level => 'Poziom';

  @override
  String get locked => 'ZABLOKOWANE';

  @override
  String get writersOfTheDay => 'Pisarze Dnia';

  @override
  String get noCommentsYet => 'Nie ma jeszcze żadnych komentarzy.';

  @override
  String get storyWorld => 'Świat opowieści';

  @override
  String get exploreStoryWorld => 'Poznaj świat opowieści';

  @override
  String get worldAndGlossary => 'Świat i słownik';

  @override
  String get timeline => 'Oś czasu';

  @override
  String get addCharacter => 'Dodaj postać';

  @override
  String get editCharacter => 'Edytuj postać';

  @override
  String get charNameLabel => 'Imię';

  @override
  String get charRoleLabel => 'Rola (np. bohater)';

  @override
  String get charDescLabel => 'Cechy/Osobowość';

  @override
  String get noCharactersYet => 'Nie dodano jeszcze żadnych znaków.';

  @override
  String get unnamed => 'Bezimienny';

  @override
  String get newEntry => 'Nowy wpis';

  @override
  String get termNameLabel => 'Nazwa terminu';

  @override
  String get descriptionLabel => 'Opis';

  @override
  String get typeLocation => 'Lokalizacja';

  @override
  String get typeTerm => 'Termin';

  @override
  String get typeLocationLabel => 'Lokalizacja';

  @override
  String get typeTermLabel => 'Termin';

  @override
  String get typeItem => 'Przedmiot';

  @override
  String get typeMagic => 'Magia';

  @override
  String get noDescription => 'Brak opisu.';

  @override
  String get addEvent => 'Dodaj wydarzenie';

  @override
  String get eventHint => 'Wskazówka dotycząca wydarzenia';

  @override
  String get addToPlaylist => 'Dodaj do listy';

  @override
  String get createPlaylist => 'Utwórz nową listę';

  @override
  String get playlistNameHint => 'Nazwa listy (np. najlepsze horrory)';

  @override
  String get noPlaylists => 'Nie masz żadnych list.';

  @override
  String get noPublicPlaylists => 'Brak list publicznych dla tego użytkownika.';

  @override
  String get addedToPlaylist => 'Dodano do listy';

  @override
  String get removedFromPlaylist => 'Usunięto z listy';

  @override
  String get deletePlaylistQuestion => 'Czy na pewno chcesz usunąć tę listę?';

  @override
  String get discussionTitle => 'Dyskusje';

  @override
  String get discussionPlaceholder => 'Podziel się swoimi przemyśleniami...';

  @override
  String get globalFeed => 'Globalny';

  @override
  String get followingFeed => 'Śledzenie';

  @override
  String get repost => 'Opublikuj ponownie';

  @override
  String get reply => 'Odpowiedz';

  @override
  String get loadMore => 'Załaduj więcej';

  @override
  String characterLimit(int count) {
    return 'Pozostałe: $count';
  }

  @override
  String get reposted => 'Opublikowano ponownie';

  @override
  String get discussionDetailTitle => 'Szczegóły dyskusji';

  @override
  String get discussionDeleted => 'Ta dyskusja została usunięta.';

  @override
  String get commentsTitle => 'Komentarze';

  @override
  String get noComments => 'Nie ma jeszcze żadnych komentarzy.';

  @override
  String get writeComment => 'Napisz komentarz...';

  @override
  String replyingTo(String userName) {
    return 'Odpowiadanie na $userName';
  }

  @override
  String get hintReply => 'Napisz odpowiedź...';

  @override
  String get hintComment => 'Napisz komentarz...';

  @override
  String get selectStory => 'Wybierz opcję Historia';

  @override
  String get searchBook => 'Wyszukaj książkę...';

  @override
  String get noResults => 'Brak wyników.';

  @override
  String get anonymous => 'Anonimowy';

  @override
  String get emptyFollowing => 'Następny kanał jest pusty.';

  @override
  String get quoteShared => 'Cytat udostępniony!';

  @override
  String get quote => 'Cytat';

  @override
  String get quoteSubtitle => 'Podziel się komentarzem';

  @override
  String get reportReason => 'Zgłoś powód...';

  @override
  String get writeSomething => 'Napisz coś...';

  @override
  String get authorLabel => 'Autor';

  @override
  String get readButton => 'CZYTAJ';

  @override
  String shareText(String content) {
    return '$content \n\nUdostępnione w aplikacji Codex.';
  }

  @override
  String get timeJustNow => 'Właśnie teraz';

  @override
  String timeMinutes(int count) {
    return '$count minut temu';
  }

  @override
  String timeHours(int count) {
    return '$count godzin temu';
  }

  @override
  String timeDays(int count) {
    return '$count dni temu';
  }

  @override
  String get popularSearches => 'Popularne wyszukiwania';

  @override
  String get discussionsTab => 'Dyskusje';

  @override
  String get booksTab => 'Książki';

  @override
  String get noDiscussionFound => 'Nie znaleziono pasującej dyskusji.';

  @override
  String get incomeSection => 'Dochód';

  @override
  String get blockUser => 'Zablokowani użytkownicy';

  @override
  String get noBlockedUsers => 'Brak zablokowanych użytkowników.';

  @override
  String get unblockSuccess => 'Użytkownik odblokowany.';

  @override
  String get userBlocked => 'Użytkownik zablokowany';

  @override
  String get reportSent => 'Raport wysłany.';

  @override
  String get userBlockedDescription =>
      'Nie możesz wyświetlić tego profilu, ponieważ zablokowałeś tego użytkownika.';

  @override
  String get unblockUserCapital => 'ODBLOKUJ';

  @override
  String get addToList => 'Dodaj do listy';

  @override
  String get createNewList => 'Utwórz nową listę';

  @override
  String get listNameHint => 'Nazwa listy (np.: smutne historie)';

  @override
  String get noListsYet => 'Nie masz jeszcze żadnych list.';

  @override
  String get untitledList => 'Lista bez tytułu';

  @override
  String get seeAll => 'Zobacz wszystko';

  @override
  String get noTrendingTags => 'Nie ma jeszcze popularnych tagów';

  @override
  String get quickSearch => 'Szybkie wyszukiwanie';

  @override
  String get trendingTitle => 'Trendy dla Ciebie';

  @override
  String get confirmPassword => 'Potwierdź nowe hasło';

  @override
  String get passwordsDoNotMatch => 'Hasła nie pasują.';

  @override
  String get usernameAlreadyExists =>
      'Nazwa użytkownika jest już zajęta, spróbuj użyć innej.';

  @override
  String get googleAccountRestored => 'Pomyślnie przywrócono stare konto.';

  @override
  String get ageRequiredForGoogle => 'Aby kontynuować, wybierz datę urodzenia.';

  @override
  String get emailAlreadyInUse => 'Adres e-mail jest już używany.';

  @override
  String get weakPassword => 'Hasło jest za słabe.';

  @override
  String get passwordWrong => 'Nieprawidłowe hasło';

  @override
  String get logoutConfirmation => 'Czy na pewno chcesz się wylogować?';

  @override
  String get pioneerBadge => 'Pionier';

  @override
  String get pioneerBadgeDesc => 'Wczesny członek Codexu';

  @override
  String registrationRank(int rank) {
    return 'Stopień rejestracji: $rank';
  }

  @override
  String get verifiedBadge => 'Zweryfikowano';

  @override
  String get verifiedBadgeDesc => 'Sprawdzony pisarz';

  @override
  String get wordHunterDesc => 'Znaleziono 10 000 słów';

  @override
  String get chapterBeastDesc => 'Przeczytaj 50 rozdziałów';

  @override
  String get genreTravelerDesc => 'Czytaj w 5 różnych gatunkach';

  @override
  String get marathonRunnerDesc => 'Czytaj bez przerwy przez 3 godziny';

  @override
  String get speedReaderDesc => 'Skończyłem książkę w jeden dzień';

  @override
  String get libraryWormDesc => 'Dodano 20 książek do biblioteki';

  @override
  String get loyalReaderDesc => 'Zalogowałem się 7 dni z rzędu';

  @override
  String get consistencyKingDesc => 'Pisałem codziennie przez miesiąc';

  @override
  String get bestSellerDesc => 'Dotarł do 1000 czytelników';

  @override
  String get lordOfWordsDesc => 'Napisał ponad 100 000 słów';

  @override
  String get firstStepDesc => 'Opublikowano pierwszą historię';

  @override
  String get sharerDesc => 'Udostępniłeś znajomym 10 historii';

  @override
  String get patronDesc => 'Wspomógł autora monetami';

  @override
  String get founderDesc => 'Jeden z pierwszych 100 członków';

  @override
  String get like => 'Jak';

  @override
  String get nope => 'Nie';

  @override
  String get superLike => 'Bardzo lubię';

  @override
  String get swipeLimitReached => 'Osiągnięto dzienny limit przesunięć!';

  @override
  String get hour => 'godzina';

  @override
  String get minute => 'min';

  @override
  String get second => 'sek';

  @override
  String get charImageLabel => 'Obraz postaci';

  @override
  String get editEntry => 'Edytuj wpis';

  @override
  String get type => 'Wpisz';

  @override
  String get noEntriesYet => 'Nie ma jeszcze żadnych wpisów.';

  @override
  String get editEvent => 'Edytuj wydarzenie';

  @override
  String get noEventsYet => 'Nie ma jeszcze żadnych wydarzeń.';

  @override
  String get search => 'Szukaj';

  @override
  String get matureContentInfo =>
      'Czy ta historia zawiera treści dla dorosłych (przemoc, slang lub seksualność)?';

  @override
  String get freeChaptersCount => 'Liczba bezpłatnych rozdziałów';

  @override
  String get storyTitleHint => 'Nadaj tytuł swojej historii...';

  @override
  String get freeChaptersCountLabel => 'Liczba bezpłatnych rozdziałów';

  @override
  String get storySummaryHint =>
      'Napisz krótkie podsumowanie, które przyciągnie czytelników.';

  @override
  String get trending => 'Trendy';

  @override
  String get newLabel => 'NOWOŚĆ';

  @override
  String get mostPopularWork => 'Najpopularniejsze dzieło';

  @override
  String get joinedAt => 'Dołączył o godz';

  @override
  String get socialMedia => 'Media społecznościowe';

  @override
  String get months => 'miesiące';

  @override
  String get paymentMethodInfo => 'Informacje o metodzie płatności';

  @override
  String get paymentMethodHint => 'Wybierz lub dodaj metodę płatności';

  @override
  String get systemDeduction => 'Odliczenie systemowe';

  @override
  String get popularFeed => 'Popularny kanał';

  @override
  String get discussionSearchHint => 'Wyszukaj książkę, temat lub tag...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zobacz $count odpowiedzi',
      one: 'Zobacz 1 odpowiedź',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Historie',
      one: '1 Historia',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Sprawdź listę „$name”! Zawiera historie $name.';
  }

  @override
  String get sharePost => 'Udostępnij';

  @override
  String get noDiscussions => 'Cicho tutaj. Przerwij ciszę!';

  @override
  String get social => 'Społeczny';

  @override
  String get system => 'Systemu';

  @override
  String get notificationsTitle => 'Powiadomienia';

  @override
  String get unblockUser => 'Odblokuj';

  @override
  String get charactersLabel => 'Postacie';

  @override
  String get today => 'Dzisiaj';

  @override
  String get startDiscussion => 'Rozpocznij dyskusję';

  @override
  String get reportPost => 'Raport';

  @override
  String get legalSection => 'Legalne';

  @override
  String get noTrending => 'Nie ma jeszcze żadnych trendów';

  @override
  String get amount => 'Kwota';

  @override
  String get invalidFeaturedCleared =>
      'Usunięto nieprawidłowe wyróżnione wpisy.';

  @override
  String get blockConfirmation =>
      'Czy na pewno chcesz zablokować tego użytkownika?';

  @override
  String get recommendationsForYou => 'Rekomendacje dla Ciebie';

  @override
  String get noRecommendations => 'Nie ma jeszcze rekomendacji.';

  @override
  String get noStoriesFound => 'Nie znaleziono żadnych historii.';

  @override
  String get users => 'Użytkownicy';

  @override
  String get searchForUsers => 'Wpisz, aby wyszukać użytkowników...';

  @override
  String get noUsersFound => 'Nie znaleziono żadnych użytkowników.';

  @override
  String get requests => 'Żądania';

  @override
  String get matches => 'Mecze';

  @override
  String get noMatchesYet => 'Nie ma jeszcze żadnych meczów.';

  @override
  String get selected => 'Wybrane';

  @override
  String get mostLikedChapter => 'Najbardziej lubiany rozdział';

  @override
  String get cantMessage => 'Nie można wysłać wiadomości';

  @override
  String get copy => 'Kopiuj';

  @override
  String get addSection => 'Dodaj sekcję';

  @override
  String get popularTags => 'Popularne tagi';

  @override
  String get writerStats => 'Statystyki pisarza';

  @override
  String get mustLogin => 'Musisz się zalogować';

  @override
  String get readyToExploreWorld => 'Gotowy na odkrywanie nowych światów?';

  @override
  String get viewWorld => 'Zobacz świat';

  @override
  String get resume => 'Wznów';

  @override
  String get finish => 'Zakończ';

  @override
  String get tags => 'Tagi';

  @override
  String get adultContentWarning =>
      'Ostrzeżenie o treściach dla dorosłych (18+)';

  @override
  String get freeChapters => 'Darmowe rozdziały';

  @override
  String get codexPremium => 'KODEKS PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Użytkownik';

  @override
  String get photoSent => '📸 Zdjęcie wysłane';

  @override
  String get photoMessage2 => '📸 Fot';

  @override
  String get contentLoadError => 'Błąd ładowania treści.';

  @override
  String get paymentError => 'Błąd płatności';

  @override
  String get errorGeneric => 'Błąd';

  @override
  String get storyLanguage => 'Język opowieści';

  @override
  String get contentLanguagePref => 'Preferencje językowe treści';

  @override
  String get contentLangDesc =>
      'Treści w jakim języku chcesz zobaczyć na stronie Eksploruj?';

  @override
  String get contentSection => 'TREŚĆ';

  @override
  String get chinese => 'chiński';

  @override
  String get hindi => 'hindi';

  @override
  String get portuguese => 'portugalski';

  @override
  String get japanese => 'Japoński';

  @override
  String get arabic => 'Arabski';

  @override
  String get korean => 'koreański';

  @override
  String get sendFeedback => 'Wyślij opinię';

  @override
  String get feedbackPlaceholder => 'Napisz błąd, sugestię lub skargę...';

  @override
  String get feedbackSent => 'Wiadomość wysłana!';

  @override
  String get noFeedback => 'Nie ma jeszcze żadnych wiadomości.';

  @override
  String get writeReply => 'Napisz swoją odpowiedź...';

  @override
  String get replySent => 'Odpowiedź wysłana!';

  @override
  String get systemAndFeedback => 'Systemu';

  @override
  String get signature => 'Podpis';

  @override
  String get codexTeam => 'Zespół KODEKS';

  @override
  String get feedbackTitle => 'Informacje zwrotne';

  @override
  String get feedbackSubtitle => 'Chcielibyśmy usłyszeć od Ciebie!';

  @override
  String get feedbackHint => 'Napisz tutaj swoją opinię...';

  @override
  String get feedbackError =>
      'Nie można wysłać opinii. Spróbuj ponownie później.';

  @override
  String get feedbackTypeLabel => 'Typ opinii';

  @override
  String get bugReport => 'Raport o błędzie';

  @override
  String get featureRequest => 'Prośba o funkcję';

  @override
  String get generalFeedback => 'Ogólne opinie';

  @override
  String get selectFeedbackType => 'Wybierz typ opinii';

  @override
  String get feedbackTypeRequired => 'Typ opinii jest wymagany.';

  @override
  String get yourMessage => 'Twoja wiadomość';

  @override
  String get adminReply => 'Odpowiedź administratora';

  @override
  String get waitingForReply => 'Oczekiwanie na odpowiedź...';

  @override
  String get updateAvailableTitle => 'Dostępna nowa aktualizacja!';

  @override
  String get updateAvailableDesc =>
      'Pobierz aktualizację, aby uzyskać lepsze wrażenia i nowe funkcje.';

  @override
  String get updateRequiredDesc =>
      'Aby kontynuować korzystanie z aplikacji, musisz zainstalować tę aktualizację.';

  @override
  String get updateNowButton => 'Zaktualizuj teraz';

  @override
  String get updateLaterButton => 'Później';

  @override
  String get updateRequiredWarning => 'Ta aktualizacja jest wymagana';

  @override
  String get tutorialHomeWalletTitle => 'Portfel i sklep';

  @override
  String get tutorialHomeWalletDesc =>
      'Sprawdź swoje saldo Codex Coin i kupuj nowe monety w sklepie.';

  @override
  String get tutorialHomeNotificationsTitle => 'Powiadomienia';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Otrzymuj natychmiastowe powiadomienia o swoich historiach i nowych obserwatorach.';

  @override
  String get tutorialHomeChatTitle => 'Wiadomości';

  @override
  String get tutorialHomeChatDesc =>
      'Wiadomość do innych pisarzy i czytelników.';

  @override
  String get tutorialHomeForumTitle => 'Forum i dyskusja';

  @override
  String get tutorialHomeForumDesc =>
      'Użyj tego miejsca, aby kontaktować się ze społecznością i omawiać tematy.';

  @override
  String get tutorialHomeWriteTitle => 'Napisz historię';

  @override
  String get tutorialHomeWriteDesc =>
      'Kliknij ten przycisk, aby stworzyć własną historię i ogłosić ją światu.';

  @override
  String get tutorialHomeProfileTitle => 'Mój profil';

  @override
  String get tutorialHomeProfileDesc =>
      'Przejdź tutaj, aby zarządzać swoimi historiami i ustawieniami profilu.';

  @override
  String get tutorialHomeMatchTitle => 'Mecz pisarza';

  @override
  String get tutorialHomeMatchDesc =>
      'Użyj tego przycisku, aby odkryć i dopasować się do nowych pisarzy! Spróbujmy.';

  @override
  String get tutorialChatNewMsgTitle => 'Nowa wiadomość';

  @override
  String get tutorialChatNewMsgDesc => 'Rozpocznij tutaj nowy czat.';

  @override
  String get tutorialChatSearchTitle => 'Szukaj';

  @override
  String get tutorialChatSearchDesc => 'Szukaj w istniejących czatach.';

  @override
  String get tutorialProfileEditTitle => 'Edytuj profil';

  @override
  String get tutorialProfileEditDesc =>
      'Zaktualizuj tutaj swoją biografię, nazwę użytkownika i zdjęcia profilowe.';

  @override
  String get tutorialProfileSettingsTitle => 'Ustawienia';

  @override
  String get tutorialProfileSettingsDesc =>
      'Zarządzaj tutaj preferencjami aplikacji, ustawieniami prywatności i motywem.';

  @override
  String get tutorialSearchTitle => 'Kompleksowe wyszukiwanie';

  @override
  String get tutorialSearchDesc =>
      'Szukaj według nazwy historii, autora lub słów kluczowych.';

  @override
  String get tutorialSearchCategoriesTitle => 'Kategorie';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Filtruj historie, wybierając gatunki, które Cię interesują.';

  @override
  String get tutorialDiscussionTitle => 'Tematy dyskusji';

  @override
  String get tutorialDiscussionDesc =>
      'Zobacz bieżące dyskusje, w których możesz wchodzić w interakcję ze społecznością.';

  @override
  String get tutorialDiscussionAddTitle => 'Otwórz nowy temat';

  @override
  String get tutorialDiscussionAddDesc =>
      'Użyj tego przycisku, aby rozpocząć własny temat dyskusji.';

  @override
  String get tutorialCoinPackagesTitle => 'Pakiety monet Kodeksu';

  @override
  String get tutorialCoinPackagesDesc =>
      'Zdobądź monety, aby uzyskać dostęp do oryginalnych historii i wspierać pisarzy.';

  @override
  String get tutorialCoinFreeTitle => 'Darmowa moneta';

  @override
  String get tutorialCoinFreeDesc =>
      'Zarabiaj darmowe monety, oglądając reklamy lub codzienne bonusy.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Filtry rankingowe';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Przeglądaj najlepsze wyniki tygodniowe, miesięczne lub wszech czasów.';

  @override
  String get tutorialLeaderboardListTitle => 'Podium';

  @override
  String get tutorialLeaderboardListDesc =>
      'Odkryj najpopularniejszych pisarzy i historie związane z aplikacją.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Okładka opowieści';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Prześlij efektowne zdjęcie na okładkę, aby zaimponować czytelnikom.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Szczegóły historii';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Zdefiniuj swoją historię, ustawiając tytuł, streszczenie i gatunki.';

  @override
  String get tutorialWriteStatsTitle => 'Statystyki pisarza';

  @override
  String get tutorialWriteStatsDesc =>
      'Śledź tutaj całkowitą liczbę odczytów, polubień i obserwujących swoje historie.';

  @override
  String get tutorialWriteCreateTitle => 'Utwórz nową historię';

  @override
  String get tutorialWriteCreateDesc =>
      'Uwolnij swoją wyobraźnię! Użyj tego przycisku, aby rozpocząć pisanie nowej historii.';

  @override
  String get tutorialReadingSettingsTitle => 'Ustawienia wyglądu';

  @override
  String get tutorialReadingSettingsDesc =>
      'Dostosuj rozmiar czcionki, typ i kolor tła, jak chcesz.';

  @override
  String get tutorialReadingTtsTitle => 'Czytanie głosowe';

  @override
  String get tutorialReadingTtsDesc =>
      'Chcesz posłuchać historii? Rozpocznij czytanie głosowe za pomocą tego przycisku.';

  @override
  String get tutorialReadingLikeTitle => 'Polub i skomentuj';

  @override
  String get tutorialReadingLikeDesc =>
      'Polub historię, aby wesprzeć autora i podzielić się przemyśleniami w komentarzach.';

  @override
  String get tutorialMatchCardTitle => 'Karty Pisarza';

  @override
  String get tutorialMatchCardDesc =>
      'Zobacz profile pisarzy i popularne historie tutaj.';

  @override
  String get tutorialMatchLikeTitle => 'Jak';

  @override
  String get tutorialMatchLikeDesc =>
      'Przesuń palcem w prawo lub naciśnij ten przycisk, aby polubić autora.';

  @override
  String get tutorialMatchDislikeTitle => 'Przełęcz';

  @override
  String get tutorialMatchDislikeDesc =>
      'Jeśli nie jesteś zainteresowany, przesuń w lewo lub naciśnij ten przycisk.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Bardzo lubię';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Bardzo Ci się podobało? Super Lubię zwracać na siebie uwagę!';

  @override
  String get tutorialSkip => 'POMIŃ';

  @override
  String get tutorialContinueReadingTitle => 'Kontynuuj czytanie';

  @override
  String get tutorialContinueReadingDesc =>
      'Kontynuuj swoje historie od miejsca, w którym je przerwałeś.';

  @override
  String get tutorialStoryCardsTitle => 'Karty opowieści';

  @override
  String get tutorialStoryCardsDesc =>
      'Kliknij, aby rozpocząć czytanie lub zobaczyć szczegóły.';

  @override
  String get tutorialLibraryTitle => 'Twoja biblioteka';

  @override
  String get tutorialLibraryDesc =>
      'Tutaj możesz uzyskać dostęp do zapisanych historii, plików do pobrania i list lektur.';

  @override
  String get tutorialMenuSettingsTitle => 'Menu i ustawienia';

  @override
  String get tutorialMenuSettingsDesc =>
      'W tym menu znajdziesz ustawienia, opcje motywu, tabelę wyników i nie tylko.';

  @override
  String get tutorialWelcomeTitle => 'Witamy w Kodeksie!';

  @override
  String get tutorialWelcomeDesc =>
      'Przedstawiamy aplikację. Stuknij w dowolnym miejscu, aby kontynuować lub pominąć wycieczkę.';

  @override
  String get totalLabel => 'łącznie';

  @override
  String get reactionsLabel => 'Reakcje';

  @override
  String get voiceNotesLabel => 'Notatki głosowe';

  @override
  String get recordLabel => 'Nagraj';

  @override
  String get noVoiceNotes => 'Nie ma jeszcze żadnych notatek głosowych';

  @override
  String get firstVoiceNotePrompt => 'Zostaw pierwszą notatkę głosową!';

  @override
  String get microphonePermissionRequired =>
      'Wymagane pozwolenie na korzystanie z mikrofonu';

  @override
  String get saveVoiceNote => 'Zapisz notatkę głosową';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Nagranie głosu dla akapitu $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Maks. $time';
  }

  @override
  String get startRecordingPrompt =>
      'Naciśnij przycisk, aby rozpocząć nagrywanie';

  @override
  String get voiceNoteUploadError =>
      'Przesyłanie notatki głosowej nie powiodło się';

  @override
  String get report => 'Raport';

  @override
  String get podcastStudio => 'Studio podcastów';

  @override
  String get soundEffects => 'Efekty dźwiękowe';

  @override
  String get startNarrationPrompt =>
      'Naciśnij przycisk nagrywania, aby rozpocząć rozdział z narracją';

  @override
  String get narrationUploading => 'Przesyłanie narracji...';

  @override
  String get narrationUploadSuccess => 'Przesłano pomyślnie!';

  @override
  String get narrationUploadError => 'Przesyłanie nie powiodło się';

  @override
  String get selectNarration => 'Wybierz Narracja';

  @override
  String narratorLabel(String name) {
    return 'Narrator: $name';
  }

  @override
  String get noNarrations => 'Nie ma jeszcze narracji';

  @override
  String get firstNarrationPrompt => 'Nagraj pierwszego audiobooka!';

  @override
  String get pendingNarrationsEmpty => 'Brak oczekujących narracji';

  @override
  String get approve => 'Zatwierdź';

  @override
  String get nowPlaying => 'TERAZ GRA';

  @override
  String get sleepTimer => 'Zegar uśpienia';

  @override
  String minutesLabel(int minutes) {
    return '$minutes minut';
  }

  @override
  String get endOfChapter => 'Koniec rozdziału';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Zatrzymaj po $minutes minutach';
  }

  @override
  String get newAudioChapter => 'Nowy rozdział audio';

  @override
  String get editAudioChapter => 'Edytuj rozdział';

  @override
  String get recordingStatusLabel => 'Nagrywanie...';

  @override
  String get recordingCompleteLabel => 'Nagrywanie zakończone';

  @override
  String get rerecordLabel => 'Nagraj ponownie';

  @override
  String get readyToRecordLabel => 'Gotowy do nagrywania';

  @override
  String get startRecordingActionLabel =>
      'Naciśnij przycisk, aby rozpocząć nagrywanie';

  @override
  String get storyFormat => 'Format opowieści';

  @override
  String get writtenStory => 'Napisana historia';

  @override
  String get writeText => 'Napisz jako tekst';

  @override
  String get audioStory => 'Historia audio';

  @override
  String get recordAudio => 'Nagraj jako dźwięk';

  @override
  String get audioStoryInfo =>
      'Nagrasz swoją historię w formie audio. Każdy rozdział możesz przeczytać za pomocą mikrofonu.';

  @override
  String get effectRain => 'Deszcz';

  @override
  String get effectThunder => 'Grzmot';

  @override
  String get effectWind => 'Wiatr';

  @override
  String get effectFire => 'Ogień';

  @override
  String get effectOcean => 'Fale Oceanu';

  @override
  String get effectBirds => 'Ptaki';

  @override
  String get effectFootsteps => 'Kroki';

  @override
  String get effectDoor => 'Otwarcie drzwi';

  @override
  String get effectKnock => 'Pukanie do drzwi';

  @override
  String get effectGlass => 'Tłuczenie szkła';

  @override
  String get effectSuspense => 'napięcie';

  @override
  String get effectRomantic => 'Romantyczny';

  @override
  String get effectHappy => 'Szczęśliwy';

  @override
  String get effectSad => 'Smutny';

  @override
  String get effectHorror => 'Przerażenie';

  @override
  String get effectCrowd => 'Tłum';

  @override
  String get effectCity => 'Miasto';

  @override
  String get effectForest => 'Las';

  @override
  String get anonymousLabel => 'Anonimowy';

  @override
  String get categoryNature => 'Natura';

  @override
  String get categoryAction => 'Akcja';

  @override
  String get categoryMusic => 'Muzyka';

  @override
  String get categoryAmbience => 'Atmosfera';

  @override
  String get pleaseEnterChapterTitle => 'Proszę wpisać tytuł rozdziału';

  @override
  String get pleaseRecordAudio => 'Proszę nagrać dźwięk';

  @override
  String get paragraph => 'Akapit';

  @override
  String get noPendingNarrations => 'Brak oczekujących narracji';

  @override
  String effectsCount(int count) {
    return 'Efekty $count';
  }

  @override
  String get studioGain => 'Zysk';

  @override
  String get studioReverb => 'Pogłos';

  @override
  String get studioNoiseReduction => 'Redukcja hałasu';

  @override
  String get micSettings => 'Ustawienia mikrofonu';

  @override
  String get waveform => 'Przebieg';

  @override
  String get fromYourVoice => 'Z Twojego głosu';

  @override
  String get listenNow => 'Posłuchaj teraz';

  @override
  String get minutes => 'Minuty';

  @override
  String get effectPiano => 'Fortepian';

  @override
  String get speed => 'Prędkość';

  @override
  String get likeVerb => 'Jak';

  @override
  String get studioRecording => 'Nagrywanie';

  @override
  String get studioPaused => 'Wstrzymano';

  @override
  String get studioResume => 'Wznów';

  @override
  String get studioStop => 'Zatrzymaj się';

  @override
  String get studioTrimStart => 'Rozpoczęcie przycinania';

  @override
  String get studioTrimEnd => 'Przytnij koniec';

  @override
  String get studioDeleteSegment => 'Usuń segment';

  @override
  String get studioNoiseRemoval => 'Usuwanie hałasu';

  @override
  String get studioAudioCleaning => 'Czyszczenie dźwięku';

  @override
  String get studioEffectsLibrary => 'Biblioteka efektów';

  @override
  String get authorNote => 'Notatka autora';

  @override
  String get listenAuthorNote => 'Posłuchaj notatki autora';

  @override
  String get addToCollection => 'Dodaj do kolekcji';

  @override
  String get createCollection => 'Utwórz kolekcję';

  @override
  String get collectionName => 'Nazwa kolekcji';

  @override
  String get myCollections => 'Moje kolekcje';

  @override
  String get readyToRecord => 'Gotowy do nagrywania';

  @override
  String get script => 'Skrypt';

  @override
  String get autoScroll => 'Automatyczne przewijanie';

  @override
  String get discardRecordingTitle => 'Odrzuć nagranie';

  @override
  String get discardRecordingDesc => 'Odrzuć opis nagrania';

  @override
  String get uploadSuccess => 'Prześlij sukces';

  @override
  String uploadFailed(String error) {
    return 'Przesyłanie nie powiodło się';
  }

  @override
  String get narrationPublishedTitle => 'Opublikowano narrację';

  @override
  String get narrationPublishedDesc => 'Opublikowany opis narracji';

  @override
  String get micPermissionRequired =>
      'Wymagane pozwolenie na korzystanie z mikrofonu';

  @override
  String get giftLabel => 'Etykieta prezentowa';

  @override
  String get bookmark => 'Zakładka';

  @override
  String get bookmarkAdded => 'Zakładka dodana';

  @override
  String get bookmarkRemoved => 'Zakładka usunięta';

  @override
  String get selectGift => 'Wybierz Prezent';

  @override
  String giftSent(String name) {
    return 'Prezent wysłany do: $name';
  }

  @override
  String get premiumListening => 'Słuchanie premium';

  @override
  String get noCollectionsYet => 'Nie ma jeszcze żadnych kolekcji.';

  @override
  String get createFirstCollection => 'Stwórz swoją pierwszą kolekcję!';

  @override
  String storiesCount(int count) {
    return '$count historie';
  }

  @override
  String get addedToCollection => 'Dodano do kolekcji';

  @override
  String get removedFromCollection => 'Usunięto z kolekcji';

  @override
  String get reviewRecording => 'Przejrzyj nagranie';

  @override
  String get rerecord => 'Nagraj ponownie';

  @override
  String get exitRecordingTitle => 'Wyjdź z nagrywania';

  @override
  String get exitRecordingMessage => 'Wyjdź z nagrywania wiadomości';

  @override
  String get effectAdded => 'Dodano efekt';

  @override
  String get cutRegions => 'Wytnij regiony';

  @override
  String get recording => 'Nagrywanie';

  @override
  String get ready => 'Gotowy';

  @override
  String get voiceNote => 'Notatka głosowa';

  @override
  String get ecoCancellation => 'Eko anulowanie';

  @override
  String get audioCompression => 'Kompresja dźwięku';

  @override
  String get scriptReading => 'Czytanie';

  @override
  String get scriptWriting => 'Pisanie';

  @override
  String get scriptWritingHint => 'Wskazówka dotycząca pisania skryptu';

  @override
  String get enterScriptHint => 'Wprowadź wskazówkę dotyczącą skryptu';

  @override
  String get audioEditor => 'Edytor dźwięku';

  @override
  String get trimAudio => 'Przytnij dźwięk';

  @override
  String get audioEffects => 'Efekty dźwiękowe';

  @override
  String get fadeEffects => 'Efekty zanikania';

  @override
  String get backgroundMusic => 'Muzyka w tle';

  @override
  String get noiseReduction => 'Redukcja hałasu';

  @override
  String get bassBoost => 'Wzmocnienie basu';

  @override
  String get reverb => 'Pogłos';

  @override
  String get duration => 'Czas trwania';

  @override
  String get applyChanges => 'Zastosuj zmiany';

  @override
  String get bgMusicRain => 'Deszcz';

  @override
  String get bgMusicForest => 'Las';

  @override
  String get bgMusicPiano => 'fortepian';

  @override
  String get bgMusicLofi => 'Lofi';

  @override
  String get bgMusicOcean => 'Ocean';

  @override
  String get bgMusicCafe => 'Kawiarnia';

  @override
  String get equalizer => 'Korektor';

  @override
  String get bass => 'Bas';

  @override
  String get treble => 'Wysokie';

  @override
  String get reset => 'Zresetuj';

  @override
  String get addBookmark => 'Dodaj zakładkę';

  @override
  String get bookmarks => 'Zakładki';

  @override
  String get noBookmarks => 'Nie ma jeszcze żadnych zakładek.';

  @override
  String get downloadForOffline => 'Pobierz offline';

  @override
  String get downloading => 'Pobieram...';

  @override
  String get deleteDownload => 'Usuń pobieranie';

  @override
  String get deleteDownloadConfirm => 'Usuń Pobierz Potwierdź';

  @override
  String get shareAtTime => 'Udostępnij w odpowiednim czasie';

  @override
  String get searchWord => 'Wyszukaj słowo';

  @override
  String get chapterTitle => 'Tytuł rozdziału';

  @override
  String get apply => 'Zastosuj';

  @override
  String get maxDistance => 'Maksymalna odległość';

  @override
  String get defaultUserName => 'Użytkownik';

  @override
  String get insufficientCoinsForSuperLike =>
      'Za mało monet do wyboru redakcji!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'Nie znaleziono historii';

  @override
  String get continueListening => 'Kontynuuj słuchanie';

  @override
  String get continueReadingPrefix => 'Gdzie wyszedłeś:';

  @override
  String get startListening => 'ZACZNIJ SŁUCHAĆ';

  @override
  String get minutesAbbr => 'min';

  @override
  String get audioNote => 'Notatka dźwiękowa';

  @override
  String get commentAction => 'Komentarz';

  @override
  String get commentNotificationTitle =>
      'Nowy komentarz do Twojej historii! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username skomentował cytat: „$username”';
  }

  @override
  String get tokenError => 'Informacje o tokenie są niedostępne.';

  @override
  String get socialLikeNotifTitle => 'Nowe polubienie';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name polubił Twój post: „$name”';
  }

  @override
  String get socialCommentNotifTitle => 'Nowa odpowiedź';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name odpowiedział na Twój post: „$name”';
  }

  @override
  String get socialQuoteNotifTitle => 'Cytowane';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name zacytował Twój post: „$name”';
  }

  @override
  String get socialRepostNotifTitle => 'Opublikowano ponownie';

  @override
  String socialRepostNotifBody(String name) {
    return '$name ponownie opublikował Twój post.';
  }

  @override
  String get codexCoinRateTR => '1 moneta Kodeksu = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 moneta Kodeksu = 0,20';

  @override
  String codexCoinLabel(int amount) {
    return 'ilość CODEX MONETY';
  }

  @override
  String get adminPanelSubtitle => 'Zarządzanie i ustawienia';

  @override
  String get loginRequired => 'Proszę się zalogować';

  @override
  String get noDrafts => 'Nie znaleziono wersji roboczych.';

  @override
  String get defaultShareText => 'Cytat z opowiadań z Kodeksu...';

  @override
  String get requiredField => 'To pole jest wymagane';

  @override
  String get passwordMismatch => 'Hasła nie pasują';

  @override
  String get other => 'Inne';

  @override
  String get postUpdated => 'Wpis zaktualizowany!';

  @override
  String get commentDeleted => 'Komentarz usunięty!';

  @override
  String get editComment => 'Edytuj komentarz';

  @override
  String get commentUpdated => 'Komentarz zaktualizowany!';

  @override
  String get userBlockedYou => 'Ten użytkownik Cię zablokował';

  @override
  String get unblock => 'Odblokuj';

  @override
  String get premiumSubscription => 'Kodeks Premium';

  @override
  String get premiumActive => 'AKTYWNY';

  @override
  String get premiumFeatureNoAds => 'Doświadczenie bez reklam';

  @override
  String get premiumFeatureMonthlyCoins => '45 monet Kodeksu co miesiąc';

  @override
  String get premiumFeatureBadge => 'Ekskluzywna odznaka premium';

  @override
  String premiumExpiryDate(String date) {
    return 'Wygasa: $date';
  }

  @override
  String get purchaseButton => 'Zakup';

  @override
  String get restorePurchases => 'Przywróć zakupy';

  @override
  String get coinPackageSubtitle => 'Pakiet monet Kodeksu';

  @override
  String get premiumActivated => 'Aktywowano członkostwo premium! 🎉';

  @override
  String get giftReceivedTitle => 'Prezent otrzymany! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName wysłał Ci $senderName Monety za „$senderName”!';
  }

  @override
  String get giftSentTitle => 'Prezent wysłany ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Wysłałeś $amount monet do autora $amount.';
  }

  @override
  String get premiumActiveTitle => 'Premium Aktywny! 🌟';

  @override
  String get premiumActiveBody =>
      'Twoje członkostwo Codex Premium zostało pomyślnie aktywowane. Dzięki!';

  @override
  String get coinsLoadedTitle => 'Monety załadowane 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Monety dodane do Twojego konta. Miłej lektury!';
  }

  @override
  String get editorsChoiceDesc => 'Koniecznie przeczytaj, koniecznie sprawdź';

  @override
  String get channels => 'Kanały';

  @override
  String get createChannel => 'Utwórz kanał';

  @override
  String get channelDesc => 'Opis';

  @override
  String get channelNameHint => 'Przykład: Klub Książki';

  @override
  String get joinChannel => 'Dołącz do kanału';

  @override
  String get channelMembers => 'Członkowie';

  @override
  String get noChannels => 'Nie ma jeszcze kanałów. Stwórz taki!';

  @override
  String get createChannelTitle => 'Utwórz kanał';

  @override
  String get noPinnedMessages => 'Brak przypiętych wiadomości.';

  @override
  String pinnedBy(String senderName) {
    return 'Przesłane przez $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Aktywny tryb wolny. Proszę czekać ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Przesyłanie multimediów...';

  @override
  String get shareImage => 'Udostępnij obraz';

  @override
  String get shareVideo => 'Udostępnij wideo';

  @override
  String get camera => 'Kamera';

  @override
  String get moderationSettings => 'Ustawienia moderacji';

  @override
  String get slowMode => 'Tryb wolny';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s czas oczekiwania pomiędzy wiadomościami';
  }

  @override
  String get selectDuration => 'Wybierz czas trwania';

  @override
  String userMutedFor(String duration) {
    return 'Użytkownik wyciszony dla $duration';
  }

  @override
  String get myProfile => 'Mój profil';

  @override
  String get promoteToAdmin => 'Awansuj na administratora';

  @override
  String get demoteAdmin => 'Usuń administratora';

  @override
  String get muteUser => 'Wycisz';

  @override
  String get kick => 'Kopnij';

  @override
  String get ban => 'Zakaz';

  @override
  String get unpinMessage => 'Odepnij wiadomość';

  @override
  String get pinMessage => 'Przypnij wiadomość';

  @override
  String welcomeToRoom(String roomName) {
    return 'Witamy w pokoju # $roomName!';
  }

  @override
  String get startConversation => 'Rozpocznij rozmowę.';

  @override
  String get typeToSearch => 'Wpisz, aby wyszukać';

  @override
  String noResultsFor(String query) {
    return 'Brak wyników dla „$query”';
  }

  @override
  String get changePassword => 'Zmień hasło';

  @override
  String get oldPassword => 'Stare hasło';

  @override
  String get newPassword => 'Nowe hasło';

  @override
  String get passwordRequired => 'Wymagane hasło';

  @override
  String get incorrectPassword => 'Nieprawidłowe hasło';

  @override
  String get passwordUpdated => 'Hasło zostało pomyślnie zaktualizowane';

  @override
  String enterRoomPassword(String roomName) {
    return 'Wprowadź hasło dla #$roomName';
  }

  @override
  String get textChannels => 'KANAŁY TEKSTOWE';

  @override
  String get createTextChannel => 'Utwórz kanał tekstowy';

  @override
  String get textChannel => 'Kanał tekstowy';

  @override
  String get lockedChannel => 'Zablokowany kanał (szyfrowany)';

  @override
  String get editChannel => 'Edytuj kanał';

  @override
  String get channelDescription => 'Opis kanału';

  @override
  String get members => 'CZŁONKOWIE';

  @override
  String get online => 'ONLINE';

  @override
  String get offline => 'Nieaktywny';

  @override
  String get owner => 'Właściciel';

  @override
  String get admin => 'Administrator';

  @override
  String slowModeDesc(int seconds) {
    return 'Członkowie mogą wysyłać wiadomości co $seconds sekund.';
  }

  @override
  String get channelCreated => 'Kanał został utworzony pomyślnie';

  @override
  String get channelDeleted => 'Kanał usunięty';

  @override
  String get deleteChannelConfirm =>
      'Czy na pewno chcesz usunąć ten kanał? Nie można tego cofnąć.';

  @override
  String get leaveChannelConfirm => 'Czy na pewno chcesz opuścić ten kanał?';

  @override
  String get messagePinned => 'Wiadomość przypięta';

  @override
  String get messageUnpinned => 'Wiadomość odpięta';

  @override
  String get searchChannels => 'Wyszukaj kanały';

  @override
  String get searchMembers => 'Wyszukaj członków';

  @override
  String get noMembers => 'Nie znaleziono żadnych członków';

  @override
  String get gallery => 'Galeria';

  @override
  String get copyText => 'Skopiuj tekst';

  @override
  String get readingListCreated => 'Utworzono listę czytelniczą';

  @override
  String get readingListDeleted => 'Lista czytelnicza usunięta';

  @override
  String get addToReadingList => 'Dodaj do listy czytelniczej';

  @override
  String get createReadingList => 'Utwórz listę czytelniczą';

  @override
  String get publicList => 'Publiczne';

  @override
  String get privateList => 'Lista prywatna';

  @override
  String get emptyReadingList => 'Ta lista lektur jest pusta';

  @override
  String get join => 'Dołącz';

  @override
  String get required => 'Wymagane';

  @override
  String get closeSearch => 'Zamknij wyszukiwanie';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Sprawdź listę lektur „$listName”, którą stworzyłem na Codexie! Zawiera $listName świetne historie.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Moja lista lektur Kodeksu: $listName';
  }

  @override
  String get noReadingListsCreated => 'Nie utworzyłeś jeszcze żadnych list.';

  @override
  String get noPublicReadingLists =>
      'Brak list publicznych dla tego użytkownika.';

  @override
  String get untitledCollection => 'Kolekcja bez tytułu';

  @override
  String get shareList => 'Udostępnij listę';

  @override
  String get addMembers => 'Dodaj członków';

  @override
  String get broadcastChannel => 'Kanał nadawczy';

  @override
  String get broadcastRoom => 'Pokój nadawczy';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Tylko administratorzy mogą publikować w tym pokoju.';

  @override
  String get roomCapacity => 'Pojemność pokoju';

  @override
  String get unlimited => 'Nieograniczony';

  @override
  String usersCount(int count) {
    return '$count Użytkownicy';
  }

  @override
  String get roomFull => 'Pokój pełny';

  @override
  String get joinRoom => 'Dołącz do pokoju';

  @override
  String chapterAge(String age) {
    return 'Rozdział $age';
  }

  @override
  String get synopsis => 'Streszczenie';

  @override
  String get nextBook => 'Następna książka';

  @override
  String get currentlyReading => 'Aktualnie czytam';

  @override
  String get editorsChoiceAction => 'Wybór redaktora';

  @override
  String matchScore(int score) {
    return '%$score Dopasowanie';
  }

  @override
  String get nearby => 'W pobliżu';

  @override
  String get editMatchProfile => 'Edytuj profil meczu';

  @override
  String get photosMax5 => 'Zdjęcia (maks. 6)';

  @override
  String get booksReadCount => 'Książki przeczytane';

  @override
  String get favoriteBook => 'Ulubiona książka';

  @override
  String get top10Books => 'Ulubione książki';

  @override
  String get bookLabel => 'Książka';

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
  String get publishedANewStory => 'opublikował nową historię';

  @override
  String get publishedANewChapter => 'opublikował nowy rozdział';

  @override
  String get codexChatTitle => 'Porozmawiaj z Codexem';

  @override
  String get codexChatSubtitle => 'Czatuj z postaciami';

  @override
  String get codexChatBadge => 'sztuczna inteligencja';

  @override
  String get codexPreparing => 'Przygotowywanie Kodeksu...';

  @override
  String get codexActivate => 'Aktywuj Kodeks';

  @override
  String get codexLoadingInfo =>
      'Pobieranie silnika Codex (~2,5 GB). Jest to jednorazowy proces umożliwiający pełne korzystanie w trybie offline.';

  @override
  String get codexFirstTimeInfo =>
      'Aby porozmawiać z tą postacią, muszę pobrać silnik Codex na Twój telefon (~2,5 GB). Po pobraniu działa w 100% offline.';

  @override
  String get stopDownload => 'Zatrzymaj pobieranie';

  @override
  String get codexOfflineSupport => 'Po pobraniu nie jest wymagany internet';

  @override
  String get poweredByCodex => 'Obsługiwane przez Kodeks';

  @override
  String get aboutCodex => 'O Kodeksie';

  @override
  String get codexDescription =>
      'Codex to zastrzeżony silnik sztucznej inteligencji opracowany specjalnie dla Codex Story. Całe przetwarzanie odbywa się bezpośrednio na Twoim urządzeniu.';

  @override
  String get codexLabelEngine => '🚀 Silnik';

  @override
  String get codexLabelPrivacy => '🔒 Prywatność';

  @override
  String get codexLabelInternet => '🌐Internetu';

  @override
  String get codexLabelChat => '💬 Czat';

  @override
  String get codexStatusUnlimitedChat => 'Nielimitowane przesyłanie wiadomości';

  @override
  String get codexStatusPrivacyInfo => 'Dane nigdy nie opuszczają urządzenia';

  @override
  String get codexStatusNoInternet => 'Niewymagane (w pełni offline)';

  @override
  String get codexStatusCheckingDevice => 'Sprawdzam urządzenie...';

  @override
  String get codexStatusCheckingModel => 'Sprawdzam plik modelu...';

  @override
  String get codexStatusLoadingContext =>
      'Ładowanie rozdziałów i kontekstu postaci...';

  @override
  String get codexStatusStartingSession => 'Rozpoczynanie sesji postaci...';

  @override
  String get codexToChatWith => 'z którym możesz porozmawiać';

  @override
  String codexChatHint(String characterName) {
    return 'Porozmawiaj z $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'Nie znaleziono pliku modelu. Najpierw pobierz.';

  @override
  String get storyWorldTitle => 'Świat opowieści';

  @override
  String get charactersTab => 'Postacie';

  @override
  String get glossaryTab => 'Glosariusz';

  @override
  String get timelineTab => 'Oś czasu';

  @override
  String get factionsTab => 'Frakcje';

  @override
  String get worldMapTab => 'Mapa Świata';

  @override
  String get relationMapTab => 'Mapa relacji';

  @override
  String get factionName => 'Nazwa frakcji';

  @override
  String get factionMotto => 'Motto';

  @override
  String get factionMottoHint => 'Przykład: W jedności siła...';

  @override
  String get factionDescription => 'Opis';

  @override
  String get factionColor => 'Kolor';

  @override
  String get factionMembers => 'Członkowie';

  @override
  String get addFaction => 'Dodaj frakcję';

  @override
  String get editFaction => 'Edytuj frakcję';

  @override
  String get noFactionsYet => 'Nie dodano jeszcze żadnych frakcji.';

  @override
  String get selectMembers => 'Wybierz Członkowie';

  @override
  String memberCount(int count) {
    return '$count Członkowie';
  }

  @override
  String get addRelation => 'Dodaj relację';

  @override
  String get editRelation => 'Edytuj relację';

  @override
  String get relationType => 'Wpisz';

  @override
  String get relationRomantic => '❤️Romantyczny';

  @override
  String get relationEnemy => '⚔️ Wróg';

  @override
  String get relationFamily => '👨‍👩‍👧Rodzina';

  @override
  String get relationAlly => '🤝 Sojusznik';

  @override
  String get relationRival => '🔥 Rywal';

  @override
  String get relationMentor => '🎓 Mentorze';

  @override
  String get relationBetrayal => '💔 Zdrada';

  @override
  String get relationServant => '🛡️Sługa';

  @override
  String get relationPolitical => '🏛️Polityczne';

  @override
  String get relationMysterious => '❓ Tajemniczy';

  @override
  String get relationDescription => 'Opis';

  @override
  String get relationStrength => 'Siła relacji';

  @override
  String get relationDirection => 'Kierunek';

  @override
  String get oneWay => 'Jeden sposób';

  @override
  String get twoWay => 'Dwukierunkowe';

  @override
  String get showAll => 'Wszystko';

  @override
  String get connections => 'połączenia';

  @override
  String get noRelationsYet =>
      'Nie dodano jeszcze żadnych relacji pomiędzy postaciami.';

  @override
  String get selectCharacter => 'Wybierz Postać';

  @override
  String get fromCharacter => 'Od';

  @override
  String get toCharacter => 'Do';

  @override
  String get characterStatus => 'Stan';

  @override
  String get statusAlive => 'Żywy';

  @override
  String get statusDead => 'Martwy';

  @override
  String get statusMissing => 'Brak';

  @override
  String get statusUnknown => 'Nieznany';

  @override
  String get firstAppearance => 'Pierwsze pojawienie się';

  @override
  String get firstAppearanceHint => 'Przykład: rozdział 3';

  @override
  String get personalityTraits => 'Cechy osobowości';

  @override
  String get addTrait => 'Dodaj cechę';

  @override
  String get traitName => 'Nazwa cechy';

  @override
  String get traitNameHint => 'Przykład: Odwaga';

  @override
  String get traitValue => 'Wartość (1-10)';

  @override
  String get characterGallery => 'Galeria postaci';

  @override
  String get addImage => 'Dodaj obraz';

  @override
  String get characterProfile => 'Profil postaci';

  @override
  String get worldMap => 'Mapa Świata';

  @override
  String get uploadMap => 'Prześlij mapę';

  @override
  String get addPin => 'Dodaj Pin';

  @override
  String get editPin => 'Edytuj Pin';

  @override
  String get pinTitle => 'Nazwa lokalizacji';

  @override
  String get pinDescription => 'Opis lokalizacji';

  @override
  String get noPinsYet => 'Nie dodano jeszcze żadnych pinów.';

  @override
  String get noMapYet => 'Nie przesłano jeszcze żadnej mapy świata.';

  @override
  String get tapToAddPin => 'Kliknij mapę, aby dodać pinezkę';

  @override
  String get authorControls => 'Kontrola autorska';

  @override
  String get visibilitySettings => 'Ustawienia widoczności';

  @override
  String get hideItem => 'Ukryj';

  @override
  String get showItem => 'Pokaż';

  @override
  String get spoilerProtection => 'Ochrona spoilerów';

  @override
  String get visibleAfterChapter => 'Widoczne po rozdziale';

  @override
  String get worldStats => 'Statystyki światowe';

  @override
  String get hiddenItems => 'Ukryte przedmioty';

  @override
  String get visibleItems => 'Widoczne elementy';

  @override
  String get exploreWorld => 'Eksploruj świat';

  @override
  String get worldBuilding => 'Budynek świata';

  @override
  String get noContentYet => 'Nie dodano jeszcze żadnej treści.';

  @override
  String get writeToCreateStory => 'Napisz, aby stworzyć historię';

  @override
  String get recordToCreateStory => 'Nagraj, aby stworzyć historię';

  @override
  String get voiceNoteManagementDesc =>
      'Do Twojej historii dołączona jest notatka głosowa. Co chciałbyś zrobić?';

  @override
  String get draftAutoLoaded => 'Wersja robocza ładowana automatycznie';

  @override
  String get draftFound => 'Znaleziono wersję roboczą';

  @override
  String get draftRestoreQuestion =>
      'Masz niezapisaną wersję roboczą. Czy chcesz to załadować?';

  @override
  String get noDelete => 'Nie, usuń';

  @override
  String get yesLoad => 'Tak, ładuj';

  @override
  String get selectHint => 'Wybierz...';

  @override
  String get currentMembers => 'Obecni członkowie';

  @override
  String get charactersCount => 'policz znaki';

  @override
  String get wordCountLabel => 'liczyć słowa';

  @override
  String get overview => 'Przegląd';

  @override
  String get analytics => 'Analityka';

  @override
  String get quickLook => 'Szybkie spojrzenie';

  @override
  String get likesNoun => 'Lubi';

  @override
  String get commentsNoun => 'Komentarze';

  @override
  String get libraryNoun => 'Biblioteka';

  @override
  String get authorNoteTab => 'Notatka autora';

  @override
  String get storyTip => 'Wskazówka dotycząca historii';

  @override
  String get dashboardAuthorNoteDesc =>
      'Upewnij się, że zdjęcie na okładkę jest wysokiej jakości. Czytelnicy klikają w atrakcyjne okładki o 40% częściej.';

  @override
  String get formatInteractive => 'Interaktywna historia';

  @override
  String get formatStandard => 'Standardowe';

  @override
  String get interactiveStoryDesc =>
      'Stwórz interaktywną fikcję z rozgałęzionymi ścieżkami i różnymi zakończeniami w zależności od wyborów czytelnika.';

  @override
  String get standardStoryDesc =>
      'Tradycyjne, liniowe czytanie, pisane rozdział po rozdziale.';

  @override
  String get nodes => 'Węzły';

  @override
  String get roadmap => 'Plan działania';

  @override
  String get howToWriteInteractive => 'Jak napisać interaktywną historię?';

  @override
  String get howToWriteStep1Title => 'Utwórz węzeł początkowy';

  @override
  String get howToWriteStep1Desc =>
      'Pierwszy dodany węzeł stanie się punktem wejścia kondygnacji.';

  @override
  String get howToWriteStep2Title => 'Napisz tekst historii';

  @override
  String get howToWriteStep2Desc =>
      'Napisz akapity, które czytelnik zobaczy w węźle.';

  @override
  String get howToWriteStep3Title => 'Dodaj opcje decyzji';

  @override
  String get howToWriteStep3Desc =>
      'Dodaj przyciski takie jak „Idź w lewo”, „Idź w prawo” dla czytnika.';

  @override
  String get howToWriteStep4Title => 'Połącz węzły ze sobą';

  @override
  String get howToWriteStep4Desc =>
      'Wybierz węzeł, do którego prowadzi każda decyzja.';

  @override
  String get howToWriteStep5Title => 'Ustaw punkty końcowe';

  @override
  String get howToWriteStep5Desc =>
      'Oznacz węzły, w których kończy się historia, jako „Punkt końcowy”.';

  @override
  String get gotItClose => 'Rozumiem, zamykam';

  @override
  String get totalNodes => 'Całkowita liczba węzłów';

  @override
  String get endPoints => 'Punkty końcowe';

  @override
  String get noChoiceNodes => 'Żadnych wyborów';

  @override
  String get unlinkedOptions => 'Niepołączone';

  @override
  String get fullyLinked => 'W pełni połączone';

  @override
  String get missingLink => 'Brakujące łącze';

  @override
  String get noOptions => 'Brak opcji';

  @override
  String get endNode => 'Węzeł końcowy';

  @override
  String get unlinked => 'Niepołączone';

  @override
  String get notSet => 'Nieustawione';

  @override
  String nodeOptions(int count) {
    return 'Opcje: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Czy na pewno chcesz usunąć ten węzeł i powiązane z nim opcje?';

  @override
  String get treeStartNode => 'Uruchom węzeł';

  @override
  String get treeNormalNode => 'Zwykły węzeł';

  @override
  String get treeEndNode => 'Węzeł końcowy';

  @override
  String get treeWarning => 'Brak/błąd';

  @override
  String routeTo(String target) {
    return 'Cel: $target';
  }

  @override
  String get nodeEditor => 'Edytor węzłów';

  @override
  String get addNode => 'Dodaj nowy węzeł';

  @override
  String get editNode => 'Edytuj węzeł';

  @override
  String get nodeTitle => 'Tytuł węzła';

  @override
  String get nodeContent => 'Treść opowieści';

  @override
  String get nodeTitleHint => 'Np.: Ciemny Las';

  @override
  String get nodeContentHint =>
      'Co dzieje się w tej części historii? Opisz scenę...';

  @override
  String get nodeIsEnd => 'Czy to punkt KONIEC?';

  @override
  String get nodeIsEndDesc =>
      'Jeśli wybrano, nie są dostępne żadne opcje i historia kończy się w tym miejscu.';

  @override
  String get options => 'Opcje';

  @override
  String get addOption => 'Dodaj opcję';

  @override
  String get optionTextHint => 'Przykład: Idź głębiej do lasu';

  @override
  String get targetNodeNotSet => 'Węzeł docelowy nie został ustawiony';

  @override
  String targetNodeSet(String target) {
    return 'Cel: $target';
  }

  @override
  String get selectTargetNode => 'Wybierz węzeł docelowy';

  @override
  String get nodeStartStart => 'Zacznij od nowa';

  @override
  String nodeTransitions(int count) {
    return 'Krok $count';
  }

  @override
  String get decisionRequired => 'Wymagana decyzja:';

  @override
  String get noOptionForReader =>
      'Nie dodano tutaj żadnych opcji dla czytnika.';

  @override
  String get optionNotLinked =>
      'Ta opcja nie jest jeszcze połączona z żadnym węzłem!';

  @override
  String get storyEnd => 'KONIEC';

  @override
  String storyEndSteps(int count) {
    return 'Dotarłeś do tego zakończenia w $count krokach!';
  }

  @override
  String get storyEndChoices =>
      'Twoje wybory doprowadziły cię do tego zakończenia.';

  @override
  String get playAgainDiff => 'Zagraj ponownie, wybierając różne opcje';

  @override
  String get badgeInteractive => 'INTERAKTYWNE';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'KSIĄŻKA AUDIO';

  @override
  String get likeLoginRequired => 'Aby polubić, musisz się zalogować.';

  @override
  String get giftLoginRequired => 'Aby wysłać prezent, musisz się zalogować.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Monety wysłane do autora! Dziękuję 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Nie udało się wysłać prezentu: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Wystąpił błąd: $error';
  }

  @override
  String get targetNodeNotFound => 'Nie znaleziono węzła docelowego.';

  @override
  String get noDataFound => 'Nie znaleziono danych.';

  @override
  String get goBack => 'Wróć';

  @override
  String welcomeUser(String name) {
    return 'Witamy, $name';
  }

  @override
  String get writeJourneyReady =>
      'Co możesz dzisiaj zrobić w swojej podróży autorskiej?';

  @override
  String get coAuthors => 'Współautorzy';

  @override
  String get addCoAuthor => 'Dodaj';

  @override
  String get noCoAuthorsYet => 'Nie ma jeszcze współautorów.';

  @override
  String get searchUserHint => 'Szukaj według nazwy użytkownika...';

  @override
  String get coAuthorInviteTitle => 'Zaproszenie współautora';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName dodał Cię jako współautora historii „$senderName”!';
  }

  @override
  String get unnamedStory => 'Nienazwana historia';

  @override
  String get anonymousWriter => 'Pisarz';

  @override
  String currentlyEditing(String name) {
    return 'Aktualnie edytuję: $name';
  }

  @override
  String get unnamedCoAuthor => 'Współautor';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Zalecamy pozostawienie co najmniej 3 rozdziałów wolnych dla Codex Originals. Jeśli czytelnikom spodobają się pierwsze rozdziały, będą chcieli kupić resztę historii.';

  @override
  String get swipeUpForNextCody =>
      'Przesuń w górę, aby zobaczyć następnego Cody\'ego';

  @override
  String get featuresSection => 'CECHY';

  @override
  String get codexWrapped => 'Kodeks zapakowany';

  @override
  String get codexWrappedDesc => 'Twoje roczne podsumowanie lektur';

  @override
  String get readingChallenges => 'Wyzwania czytelnicze';

  @override
  String get readingChallengesDesc => 'Ustal swoje cele czytelnicze';

  @override
  String get writingStreak => 'Pasja pisania';

  @override
  String get writingStreakDesc => 'Śledź swój codzienny nawyk pisania';

  @override
  String get bookClubs => 'Kluby Książki';

  @override
  String get bookClubsDesc => 'Przeczytajcie i omówcie razem';

  @override
  String get writingMarathon => 'Maraton Pisania';

  @override
  String get writingMarathonDesc => 'Wydarzenia w stylu NaNoWriMo';

  @override
  String get wrappedLoading => 'Podsumowanie roku...';

  @override
  String get wrappedNoData => 'Jeszcze za mało danych';

  @override
  String get wrappedNoDataDesc => 'Czytaj i pisz, aby odblokować swój Kodeks!';

  @override
  String get wrappedSwipe => 'Przesuń';

  @override
  String wrappedYourYear(int year) {
    return '$year To był Twój rok!';
  }

  @override
  String get wrappedStoriesRead => 'przeczytane historie';

  @override
  String get wrappedTopGenre => 'Najwyższy gatunek';

  @override
  String get wrappedTopGenreDesc => 'Gatunek, który skradł Twoje serce';

  @override
  String get wrappedReadingTime => 'Całkowity czas czytania';

  @override
  String get wrappedReadingTimeDesc =>
      'godziny spędzone na zagłębianiu się w historie';

  @override
  String get wrappedWordsRead => 'Maraton słów';

  @override
  String get wrappedWordsReadDesc => 'przeczytane słowa';

  @override
  String get wrappedWriterSoul => 'Dusza pisarza';

  @override
  String get wrappedWriterSoulDesc => 'napisane słowa';

  @override
  String wrappedPercentile(int percentile) {
    return 'Jesteś w czołówce $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Wśród czytelników Kodeksu';

  @override
  String get wrappedLongestStreak => 'Najdłuższa passa';

  @override
  String get wrappedLongestStreakDesc => 'kolejne dni pisania — niesamowite!';

  @override
  String get quizTitle => 'Którą postacią jesteś?';

  @override
  String get quizDesc => 'Weź udział w quizie osobowości!';

  @override
  String get quizYouAre => 'jesteś...';

  @override
  String quizShareText(String name) {
    return 'Mam $name! Którą postacią jesteś? #Kodeks';
  }

  @override
  String get quizChatBtn => 'Czat';

  @override
  String get quoteStudioTitle => 'Karta cytatu';

  @override
  String get quoteStudioShareBtn => 'Udostępnij';

  @override
  String get quoteCardTitle => 'Karta cytatu';

  @override
  String get quoteShare => 'Udostępnij';

  @override
  String get challengesTitle => 'Wyzwania czytelnicze';

  @override
  String get challengesEmpty => 'Nie wyznaczono jeszcze żadnych celów';

  @override
  String get challengesEmptyDesc =>
      'Wyznaczaj cele czytelnicze, aby zwiększyć swoją motywację!';

  @override
  String get challengesAddGoal => 'Dodaj cel';

  @override
  String get challengesPickGoal => 'Wybierz cel';

  @override
  String get challengesSetTarget => 'Ustaw swój cel';

  @override
  String challengesGoalSet(int target) {
    return 'Wyznaczony cel: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Cel czytania';
  }

  @override
  String get challengeGenreExplorer => 'Eksplorator gatunków';

  @override
  String get challengeNewAuthors => 'Odkrycie nowego autora';

  @override
  String get challengeReadingMarathon => 'Maraton Czytelniczy';

  @override
  String get challengeChapterHunter => 'Łowca rozdziałów';

  @override
  String get streakTitle => 'Pasja pisania';

  @override
  String get streakDaysInRow => 'dni z rzędu';

  @override
  String streakLongest(int days) {
    return 'Najdłuższy: $days dni';
  }

  @override
  String get streakCalendar => 'Pisanie kalendarza';

  @override
  String get streakDailyGoal => 'Dzienny cel';

  @override
  String get streakRecordStreak => 'Rekordowa passa';

  @override
  String get streakFreezing => 'Seria mrozi!';

  @override
  String get streakFreezingDesc =>
      'Nie napisałeś dzisiaj. Uratuj swoją passę za 10 monet!';

  @override
  String get streakRescue => 'Ratunek';

  @override
  String get streakRescued => 'Pasmo uratowane! 🔥';

  @override
  String get streakNotEnoughCoins => 'Za mało monet';

  @override
  String get streakLessLabel => 'Mniej';

  @override
  String get streakMoreLabel => 'Więcej';

  @override
  String get streakWords => 'Słowa';

  @override
  String get bookClubTitle => 'Kluby Książki';

  @override
  String get bookClubDiscover => 'Odkryj';

  @override
  String get bookClubMine => 'Moje kluby';

  @override
  String get bookClubCreate => 'Utwórz klub';

  @override
  String get bookClubJoin => 'Dołącz';

  @override
  String get bookClubJoined => 'Dołączyła do klubu! 🎉';

  @override
  String get bookClubCreated => 'Klub stworzony! 🎉';

  @override
  String get bookClubNoClubs =>
      'Nie ma jeszcze żadnych klubów. Stwórz pierwszy!';

  @override
  String get bookClubNoJoined => 'Nie dołączyłeś jeszcze do żadnego klubu';

  @override
  String get bookClubName => 'Nazwa klubu';

  @override
  String get bookClubDescription => 'Opis';

  @override
  String get bookClubStoryId => 'Identyfikator historii (opcjonalnie)';

  @override
  String bookClubMembers(int count) {
    return 'Członkowie $count';
  }

  @override
  String get liveReadingTitle => 'Czytanie na żywo';

  @override
  String get liveLabel => 'NA ŻYWO';

  @override
  String get liveListeners => 'słuchacze';

  @override
  String get liveYouAreReading => 'czytasz';

  @override
  String get liveYouAreListening => 'Słuchanie';

  @override
  String get liveReading => 'czytasz';

  @override
  String get liveListening => 'Słuchanie';

  @override
  String get liveWriteMsg => 'Napisz wiadomość...';

  @override
  String get liveChatHint => 'Wpisz wiadomość...';

  @override
  String get liveSessionEnded => 'Sesja zakończona';

  @override
  String get betaReaderTitle => 'Wybierz Czytniki wersji beta';

  @override
  String get betaReaderInfo =>
      'Wybrani czytelnicy mogą przeczytać i skomentować rozdział przed jego publikacją. Możesz wybrać maksymalnie 5 osób.';

  @override
  String betaReaderSend(int count) {
    return 'Wyślij ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Wysłano do $count czytelników wersji beta! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Nie znaleziono obserwujących';

  @override
  String get betaInviteTitle => '📝 Zaproszenie do czytania wersji beta';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Zostałeś zaproszony do przeczytania „$storyTitle” — $storyTitle przed publikacją!';
  }

  @override
  String get marathonTitle => 'Maraton Pisania';

  @override
  String get marathonStyle => 'Styl NaNoWriMo';

  @override
  String get marathonActiveEvents => 'Aktywne wydarzenia';

  @override
  String get marathonLeaderboard => '🏆 Tablica liderów';

  @override
  String get marathonNoEvents => 'Brak aktywnych wydarzeń w tej chwili';

  @override
  String get marathonComingSoon => 'Wielki maraton rusza w listopadzie!';

  @override
  String get marathonJoin => 'Dołącz';

  @override
  String marathonTargetWords(int target) {
    return 'Cel: $target słów';
  }

  @override
  String get marathonJoined => 'Dołączyłeś do maratonu! ✍️';

  @override
  String get marathonWords => 'słowa';

  @override
  String marathonTarget(int count) {
    return 'Cel: $count słów';
  }

  @override
  String marathonWordCount(int count) {
    return '$count słowa';
  }

  @override
  String get giftChapterTitle => '🎁 Prezent odcinka!';

  @override
  String get giftChapterPrice => 'Za 5 monet';

  @override
  String get giftSearchUser => 'Wyszukaj użytkownika...';

  @override
  String get giftSendBtn => 'Wyślij 🎁';

  @override
  String get giftNotEnoughCoins => 'Za mało monet';

  @override
  String get giftAlreadyOwned =>
      'Ten użytkownik jest już właścicielem tego rozdziału';

  @override
  String get giftNotifTitle => '🎁 Prezent rozdziału!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender podarował Ci rozdział „$sender”!';
  }

  @override
  String get audioComments => 'Komentarze dźwiękowe';

  @override
  String get audioCommentsRecord => 'Nagraj';

  @override
  String get audioCommentsStop => 'Zatrzymaj się';

  @override
  String get audioCommentsEmpty =>
      'Nie ma jeszcze komentarzy audio. Bądź pierwszy! 🎙️';

  @override
  String get audioCommentAdded => 'Dodano komentarz audio!';

  @override
  String get spoilerLabel => '⚠️ Spoiler — dotknij, aby odsłonić';

  @override
  String purchaseBuyAll(int price) {
    return 'Kup wszystkie ($price monety)';
  }

  @override
  String get purchaseBuyAllDesc => 'Odblokuj wszystkie rozdziały na raz';

  @override
  String get purchaseBuyAllTitle => 'Kup wszystkie rozdziały';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Odblokować wszystkie rozdziały za $price monety? (20% zniżki!)';
  }

  @override
  String get purchaseBuyBtn => 'KUP';

  @override
  String get purchaseSuccess => 'Wszystkie rozdziały odblokowane! 🎉';

  @override
  String get pdfExportTitle => 'Pobierz jako plik PDF';

  @override
  String get pdfExportDesc => 'Przeczytaj historię offline';

  @override
  String get pdfGenerating => 'Generowanie pliku PDF...';

  @override
  String get pdfGenerateError => 'Nie można wygenerować pliku PDF';

  @override
  String get voiceMappingTitle => 'Mapowanie głosu';

  @override
  String get voiceMappingSave => 'Zapisz';

  @override
  String get voiceMappingInfo =>
      'Wybierz inny głos dla każdej postaci. Podczas czytania TTS dialogi będą czytane zmapowanym głosem.';

  @override
  String get voiceMappingSaved => 'Mapowania głosu zostały zapisane! 🎙️';

  @override
  String get voiceMappingNarrator => 'Narrator';

  @override
  String get fanficLabel => 'Fikcja fanów';

  @override
  String get fanficOriginalStory => 'Oryginalna historia';

  @override
  String get fanficBadge => 'FIKCJA FANÓW';

  @override
  String get fanficCreateLabel => 'Czy to fikcja fanów?';

  @override
  String get fanficSelectOriginal => 'Wybierz oryginalną historię';

  @override
  String get storyViews => 'Widoki';

  @override
  String get storyLikes => 'Lubi';

  @override
  String get storyStatus => 'Stan';

  @override
  String get storyCompleted => 'Ukończono';

  @override
  String get storyOngoing => 'Trwa';

  @override
  String get storyCopyright => 'Prawa autorskie';

  @override
  String get storyAllRightsReserved => 'Wszelkie prawa zastrzeżone';

  @override
  String get storyTargetAudience => 'Grupa docelowa';

  @override
  String get storyGeneral => 'Generał';

  @override
  String storyChapter(int num) {
    return 'Rozdział $num';
  }

  @override
  String get settingsLibrary => 'Biblioteka';

  @override
  String get editorPicksManagement => 'Zarządzanie wyborami redaktorów';

  @override
  String get editorPicksAddList => 'Dodaj listę';

  @override
  String get editorPicksCreateNew => 'Utwórz nowy';

  @override
  String get editorPicksShowOnHome => 'Pokaż na stronie głównej';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Gdy ta funkcja jest wyłączona, typy nie będą wyświetlane na stronie głównej.';

  @override
  String get editorPicksNoneYet => 'Nie ma jeszcze żadnych wyborów redaktora';

  @override
  String get editorPicksGetStarted =>
      'Zacznij od opcji „Dodaj listę” lub „Utwórz nową”';

  @override
  String get editorPicksUntitled => 'Bez tytułu';

  @override
  String get editorPicksUnknown => 'Nieznany';

  @override
  String editorPicksStoryCount(int count) {
    return '$count historie';
  }

  @override
  String get editorPicksDeactivate => 'Dezaktywuj';

  @override
  String get editorPicksActivate => 'Aktywuj';

  @override
  String get editorPicksChangePriority => 'Zmień priorytet';

  @override
  String get editorPicksEdit => 'Edytuj';

  @override
  String get editorPicksDeleteLabel => 'Usuń';

  @override
  String get editorPicksPriorityHint => 'Priorytet (wyższy = najwyższy)';

  @override
  String get editorPicksCancel => 'ANULUJ';

  @override
  String get editorPicksSave => 'ZAPISZ';

  @override
  String get editorPicksDeleteTitle => 'Usuń wybór';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '„$title” zostanie usunięte. Czy jesteś pewien?';
  }

  @override
  String get editorPicksDeleteButton => 'USUŃ';

  @override
  String get editorPicksImportPublicLists => 'Importuj listy publiczne';

  @override
  String get editorPicksNoPublicLists =>
      'Nie znaleziono publicznych list czytelniczych';

  @override
  String get editorPicksUnnamed => 'Bezimienny';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator historie';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '„$title” dodany do wybranych przez redaktorów!';
  }

  @override
  String get editorPicksDefaultCurator => 'Redaktorzy Kodeksu';

  @override
  String get editorPicksNewPickTitle => 'Nowy wybór redaktora';

  @override
  String get editorPicksTitleLabel => 'Tytuł';

  @override
  String get editorPicksTitleHint => 'Na deszczowe dni...';

  @override
  String get editorPicksCuratorLabel => 'Nazwa redaktora';

  @override
  String get editorPicksCoverUrlLabel => 'Tytułowy adres URL (opcjonalnie)';

  @override
  String get editorPicksTagsLabel => 'Tagi (oddzielone przecinkami)';

  @override
  String get editorPicksTagsHint => 'romantyczny, przygoda';

  @override
  String get editorPicksCreateButton => 'UTWÓRZ';

  @override
  String get editorPicksCreatedSuccess => 'Utworzono nowy wybór!';

  @override
  String get editorPicksEditTitle => 'Edytuj wybór';

  @override
  String get editorPicksCoverUrlShort => 'Adres URL okładki';

  @override
  String get editorPicksTagsShortLabel => 'Tagi (przecinek)';

  @override
  String get editorPicksUpdateButton => 'AKTUALIZACJA';

  @override
  String get editorPicksSectionTitle => 'Wybór redaktora';

  @override
  String get storyDnaTitle => 'DNA Twojej Historii';

  @override
  String get storyDnaSubtitle => 'Twoje nawyki czytelnicze';

  @override
  String get writerStories => 'Historie';

  @override
  String get writerReads => 'Czyta';

  @override
  String get writerFollowers => 'Obserwujący';

  @override
  String get searchInStories => 'Szukaj w historiach...';

  @override
  String get collaboratorsTab => 'Współpracownicy';

  @override
  String get quickActions => 'Szybkie działania';

  @override
  String get previewAction => 'Podgląd';

  @override
  String get finishAction => 'Zakończ';

  @override
  String get continueAction => 'Kontynuuj';

  @override
  String get mapTab => 'Mapa';

  @override
  String get relationsTab => 'Relacje';

  @override
  String get detailedAnalysis => 'Szczegółowa analiza';

  @override
  String get analyticsSubtitle =>
      'Odkryj wydajność swojej historii i odbiorców.';

  @override
  String get editMetadata => 'Edytuj metadane';

  @override
  String get markAsCompleted => 'Oznacz jako ukończone';

  @override
  String get markAsOngoing => 'Oznacz jako trwające';

  @override
  String get dangerZone => 'Strefa zagrożenia';

  @override
  String get deleteStoryPermanently => 'Usuń historię trwale';

  @override
  String get globalRanking => 'GLOBALNY RANKING';

  @override
  String get newAudioChapterTitle => 'Nowy rozdział audio';

  @override
  String get untitledStory => 'Bez tytułu';

  @override
  String get anAuthor => 'Autor';

  @override
  String get tapToContinue => 'Kliknij, aby kontynuować';

  @override
  String get deleteDraft => 'Usuń wersję roboczą';

  @override
  String get deleteDraftConfirm =>
      'Czy na pewno chcesz trwale usunąć tę wersję roboczą?';

  @override
  String get deleteAction => 'Usuń';

  @override
  String get analysisTab => 'Analiza';

  @override
  String get notEnoughChaptersForAnalysis => 'Za mało rozdziałów do analizy.';

  @override
  String get engagementScore => 'Wynik zaangażowania';

  @override
  String get readingConsistency => 'Spójność czytania';

  @override
  String get chapterTransitionRate => 'Stopień przejścia rozdziału (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Zarządzaj subskrypcją';

  @override
  String get mySubscribers => 'Moi subskrybenci';

  @override
  String get mySubscribersDesc => 'Zobacz swoich subskrybentów';

  @override
  String get appearance => 'Wygląd';

  @override
  String get mySubscriptionsTitle => 'Moje subskrypcje';

  @override
  String get webVersionBeta => 'WERSJA INTERNETOWA (BETA)';

  @override
  String get webServer => 'Serwer WWW';

  @override
  String webServerRunning(String url) {
    return 'Bieganie: $url';
  }

  @override
  String get webServerDesc =>
      'Napisz swoje historie w przeglądarce na komputerze';

  @override
  String get addressCopied => 'Adres skopiowany do schowka!';

  @override
  String get webVersionTitle => 'Wersja internetowa Kodeksu';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'Wersja internetowa Codexu jest obecnie w fazie beta i jest aktywnie rozwijana. Ta funkcja jest dostępna wyłącznie dla autorów korzystających z aplikacji.';

  @override
  String get whyWebVersion => 'Dlaczego wersja internetowa?';

  @override
  String get webFeature1 =>
      'Pisz wygodnie na dużym ekranie — korzystaj z szerokiego ekranu i pełnej klawiatury komputera, aby pisać swoje historie znacznie wydajniej.';

  @override
  String get webFeature2 =>
      'Natychmiastowa synchronizacja — wszystko, co napiszesz na telefonie lub w Internecie, natychmiast pojawi się na drugiej platformie.';

  @override
  String get webFeature3 =>
      'Profesjonalne doświadczenie w pisaniu — przenieś swoje doświadczenia autorskie na wyższy poziom dzięki szerszemu edytorowi, zaawansowanemu paskowi narzędzi i interfejsowi dostosowanemu do komputerów stacjonarnych.';

  @override
  String get connectionInfo => 'Informacje o połączeniu';

  @override
  String get connectionDesc =>
      'Otwórz powyższy adres w przeglądarce swojego komputera. Twój telefon i komputer muszą znajdować się w tej samej sieci Wi-Fi.';

  @override
  String get betaWarning =>
      'Niektóre funkcje mogą być ograniczone w wersji beta lub mogą wystąpić nieoczekiwane błędy. Obsługuje 13 różnych języków, ale może brakować tłumaczeń. Twoja opinia jest dla nas bardzo cenna.';

  @override
  String get okButton => 'OK';

  @override
  String get themeTitle => 'Motyw';

  @override
  String get themeLight => 'Światło';

  @override
  String get themeDark => 'Ciemny';

  @override
  String get themeSystem => 'Systemu';

  @override
  String get chooseTheme => 'Wybierz motyw';

  @override
  String get followDeviceSetting =>
      'Postępuj zgodnie z ustawieniami urządzenia';

  @override
  String get brightTheme => 'Jasny motyw';

  @override
  String get darkThemeDesc => 'Ciemny motyw';

  @override
  String get wrappedTotalReadTime => 'Całkowity czas czytania';

  @override
  String get wrappedReadHoursDesc => 'godziny poświęcone opowieściom';

  @override
  String get wrappedWordMarathon => 'Maraton słów';

  @override
  String get wrappedAuthorSoul => 'Autorska dusza';

  @override
  String get wrappedWordsWrittenDesc => 'napisane słowa';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Góra $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Wśród czytelników Kodeksu';

  @override
  String wrappedStreakDays(int days) {
    return '$days dni';
  }

  @override
  String get wrappedStreakDesc => 'napisano kolejno — niesamowite!';

  @override
  String get wrappedKeepExploring => 'Odkrywaj dalej!';

  @override
  String get challengeYearlyBooksDesc => 'Ile historii przeczytasz w tym roku?';

  @override
  String get challengeMonthlyGenres => 'Eksplorator gatunków';

  @override
  String get challengeMonthlyGenresDesc =>
      'W tym miesiącu przeczytaj historie z różnych gatunków';

  @override
  String get challengeNewAuthorsDesc => 'Odkryj w tym roku nowych autorów';

  @override
  String get challengeReadingHours => 'Maraton Czytelniczy';

  @override
  String get challengeReadingHoursDesc =>
      'Ile godzin będziesz czytać w tym roku?';

  @override
  String get challengeChaptersRead => 'Łowca rozdziałów';

  @override
  String get challengeChaptersReadDesc =>
      'Ile rozdziałów ukończysz w tym roku?';

  @override
  String get challengeTypeTitle1 => 'Roczny cel czytelniczy';

  @override
  String get challengeTypeTitle2 => 'Eksplorator gatunków';

  @override
  String get challengeTypeTitle3 => 'Odkrycie nowego autora';

  @override
  String get challengeTypeTitle4 => 'Maraton Czytelniczy';

  @override
  String get challengeTypeTitle5 => 'Łowca rozdziałów';

  @override
  String get challengeTypeDesc1 => 'czytać historie';

  @override
  String get challengeTypeDesc2 => 'odkryj różne gatunki';

  @override
  String get challengeTypeDesc3 => 'odkryć nowych autorów';

  @override
  String get challengeTypeDesc4 => 'czytaj godziny';

  @override
  String get challengeTypeDesc5 => 'dokończ rozdziały';

  @override
  String get bookClubNotStarted => 'Jeszcze nie rozpoczęte';

  @override
  String get bookClubDefaultName => 'Klub Książki';

  @override
  String get bookClubWeek1 => 'Tydzień 1';

  @override
  String get challengeDefault => 'wyzwanie';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Wpisywanie...';

  @override
  String get startChatConversation =>
      'Wyślij pierwszą wiadomość, aby rozpocząć rozmowę.';

  @override
  String get chatBubblePost => 'Opublikuj';

  @override
  String get chatBubblePostNotFound => 'Nie znaleziono wpisu';

  @override
  String get chatBubbleAnonymous => 'Anonimowy';

  @override
  String get chatBubbleStory => 'Historia';

  @override
  String get chatBubbleRead => 'Przeczytaj';

  @override
  String get errorLoadingContent => 'Błąd ładowania treści.';

  @override
  String get newLikeTitle => 'Nowy Lubię to!';

  @override
  String chapterWithNumber(int number) {
    return 'Rozdział $number';
  }

  @override
  String get nextChapter => 'NASTĘPNY ROZDZIAŁ';

  @override
  String get prevChapter => 'POPRZEDNI ROZDZIAŁ';

  @override
  String get shareSelectedText => 'Udostępnij zaznaczony tekst';

  @override
  String get selectTextFirst => 'Najpierw wybierz tekst';

  @override
  String get shareAsDiscussionDescription =>
      'Udostępnij jako post w dyskusjach';

  @override
  String get shareStoryToFriendDescription => 'Wyślij historię jako wiadomość';

  @override
  String get selectTextToShare => 'Wybierz tekst do udostępnienia';

  @override
  String get autoArrange => 'Automatyczne rozmieszczanie';

  @override
  String get factionPowerInfluence => 'Wartości władzy i wpływu';

  @override
  String get factionPower => 'Moc';

  @override
  String get factionInfluence => 'Wpływ';

  @override
  String get factionLeader => 'Lider frakcji';

  @override
  String get factionLeaderRole => 'Lider';

  @override
  String get factionNoLeaderSelected => 'Nie wybrano lidera';

  @override
  String get factionNoLeader => 'Żadnego lidera';

  @override
  String get factionNoMembers =>
      'W tej frakcji nie ma jeszcze żadnych członków.';

  @override
  String factionPowerPercent(String value) {
    return 'Siła Frakcji: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Wpływ: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Lider: $name';
  }

  @override
  String get factionPowerLabel => 'Moc';

  @override
  String get factionInfluenceLabel => 'Wpływ';

  @override
  String get timelineDateLabel => 'Data / godzina';

  @override
  String get mapLoadError => 'Nie można załadować mapy (CORS / sieć)';

  @override
  String get mapCartographyPanel => 'PANEL KARTOGRAFICZNY';

  @override
  String get mapAllLocations => 'Wszystkie lokalizacje';

  @override
  String get mapNoLocationsFound => 'Nie znaleziono lokalizacji.';

  @override
  String get mapPinLocationType => 'Typ lokalizacji';

  @override
  String get mapPinDefault => 'Punkt standardowy';

  @override
  String get mapPinCastle => 'Zamek/Twierdza';

  @override
  String get mapPinCity => 'Miasto / Osada';

  @override
  String get mapPinForest => 'Las / region';

  @override
  String get mapPinDungeon => 'Loch / Piwnica';

  @override
  String get mapPinTemple => 'Świątynia/obszar święty';

  @override
  String get relationTreeView => 'Drzewo genealogiczne';

  @override
  String get relationNetworkView => 'Sieć relacji';

  @override
  String generationLevel(int level) {
    return 'Generacja $level';
  }

  @override
  String get spouse => 'Małżonek';

  @override
  String get siblings => 'Rodzeństwo';

  @override
  String get descendants => 'Potomkowie';

  @override
  String get ancestors => 'Przodkowie';

  @override
  String get familyTreeTab => 'Drzewo genealogiczne';

  @override
  String get moreFamilyTrees => 'Więcej';

  @override
  String get createFamilyTree => 'Utwórz drzewo genealogiczne';

  @override
  String get familyTreeName => 'Imię rodzinne';

  @override
  String get familyTreeNameHint => 'np. Rodzina Crawleyów';

  @override
  String get addFamilyMember => 'Dodaj członka';

  @override
  String get editFamilyMember => 'Edytuj członka';

  @override
  String get memberName => 'Imię';

  @override
  String get memberNameHint => 'Wpisz imię i nazwisko osoby';

  @override
  String get relatedTo => 'Powiązane z';

  @override
  String get relationLabelTitle => 'Związek';

  @override
  String get relationLabelHint => 'np. Syn, córka, małżonek, wnuk...';

  @override
  String get familyFounder => 'Założyciel rodziny';

  @override
  String get noFamilyTreesYet =>
      'Nie utworzono jeszcze żadnych drzew genealogicznych.';

  @override
  String get noMembersYet =>
      'Nie ma jeszcze członków w tym drzewie.\nZacznij od dodania założyciela.';

  @override
  String get deleteFamilyTree => 'Usuń drzewo genealogiczne';

  @override
  String get deleteMember => 'Usuń członka';

  @override
  String get familyTreeDeleteConfirm =>
      'Czy na pewno chcesz usunąć to drzewo genealogiczne i wszystkich jego członków?';

  @override
  String get memberDeleteConfirm => 'Czy na pewno chcesz usunąć tego członka?';

  @override
  String get familyTreeCreated => 'Utworzono drzewo genealogiczne.';

  @override
  String get selectNone => 'Brak (przodek korzenia)';

  @override
  String get founderLabel => 'Założyciel';

  @override
  String get swipeUpDiscover => 'Przesuń w górę, aby odkryć';

  @override
  String get postSaved => 'Post został zapisany!';

  @override
  String get postUnsaved => 'Post został usunięty z zapisanych.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Codzienne przesunięcie w lewo: $count';
  }

  @override
  String get matchEveryone => 'Wszyscy';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Wspólny interes: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Wspólny smak fikcji ✍️';

  @override
  String get authorCompatibility => 'Zgodność autora ✨';

  @override
  String get itsAMatch => 'TO MECZ! 🎉';

  @override
  String get icebreakerPrompt =>
      'Lodołamacz: Zapytaj ich:\n„Co Cię najbardziej inspiruje podczas pisania?” ✍️';

  @override
  String get addBook => 'Dodaj książkę';

  @override
  String get matchProfilePreviewReason => 'Podgląd profilu ✨';

  @override
  String get profileDefaultName => 'Imię';

  @override
  String get genrePsychology => 'Psychologia';

  @override
  String get genrePersonalGrowth => 'Rozwój osobisty';

  @override
  String get focusModeTitle => 'Tryb ostrości (Pomodoro)';

  @override
  String get focusModeTooltip => 'Tryb ostrości (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Ustaw czas czytania i skup się. Gdy upłynie czas, zdobędziesz 25 PD!';

  @override
  String get focusModeComplete =>
      'Pomyślnie ukończyłeś tryb skupienia! Zdobyłeś 25 PD.';

  @override
  String get focusModeCongrats => 'Gratulacje!';

  @override
  String get focusModeClose => 'Zamknij';

  @override
  String get focusModePause => 'Pauza';

  @override
  String get focusModeResume => 'Wznów';

  @override
  String get focusModeStop => 'Zatrzymaj się';

  @override
  String get focusModeTestLabel => '10 sekund (tryb testowy)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Min';
  }

  @override
  String get messagesTab => 'Wiadomości';

  @override
  String get newDiscussion => 'NOWA DYSKUSJA';

  @override
  String get filters => 'FILTRY';

  @override
  String get allPosts => 'Wszystkie posty';

  @override
  String get popularTopics => 'Popularne tematy';

  @override
  String get myPosts => 'Moje posty';

  @override
  String get communityFeed => 'Kanał społeczności';

  @override
  String get searchDiscussionsHint => 'Przeszukaj dyskusje...';

  @override
  String get popupAnnouncements => 'Wyskakujące powiadomienia';

  @override
  String get popupAnnouncementsDesc =>
      'Zarządzaj niestandardowymi wyskakującymi komunikatami wyświetlanymi użytkownikom podczas uruchamiania aplikacji i Internetu.';

  @override
  String get newPopupAnnouncement => 'Nowe wyskakujące ogłoszenie';

  @override
  String get editPopupAnnouncement => 'Edytuj ogłoszenie';

  @override
  String get popupTitle => 'Tytuł ogłoszenia';

  @override
  String get popupMessage => 'Wiadomość ogłoszeniowa';

  @override
  String get popupImageUrl => 'Adres URL obrazu banera (opcjonalnie)';

  @override
  String get popupButtonText => 'Tekst przycisku';

  @override
  String get popupActionUrl => 'Link do akcji (URL – opcjonalny)';

  @override
  String get popupActiveDays => 'Czas wyświetlania';

  @override
  String get popupPlatform => 'Platforma docelowa';

  @override
  String get popupAllPlatforms => 'Wszystkie platformy';

  @override
  String get popupOnlyMobile => 'Tylko mobilne';

  @override
  String get popupOnlyWeb => 'Tylko sieć';

  @override
  String get popupPublishNow => 'Opublikuj teraz';

  @override
  String get popupAutoTranslateAll => 'Przetłumacz na wszystkie języki';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Pomyślnie przetłumaczono automatycznie na 13 języków! Sprawdź zakładki, które chcesz przejrzeć.';

  @override
  String get popupPreview => 'Podgląd';

  @override
  String get popupPreviewMode => 'Tryb podglądu (test administratora)';

  @override
  String get popupStatistics => 'Statystyki';

  @override
  String get popupViews => 'Widoki';

  @override
  String get popupClicks => 'Kliknięcia';

  @override
  String get popupCtr => 'Współczynnik klikalności (CTR)';

  @override
  String get popupRemainingDays => 'Pozostały czas trwania';

  @override
  String get popupUnlimited => 'Nieograniczony / Nieokreślony';

  @override
  String get popupResetStats => 'Zresetuj statystyki';

  @override
  String get popupDeleteConfirm => 'Czy na pewno chcesz usunąć to ogłoszenie?';

  @override
  String get popupResetStatsConfirm =>
      'Czy na pewno chcesz zresetować liczniki statystyczne?';

  @override
  String get popupNoAnnouncements =>
      'Nie dodano jeszcze żadnych wyskakujących ogłoszeń.';

  @override
  String get popupInspectNow => 'Sprawdź teraz';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Aby subskrybować autora i uzyskać dostęp do treści premium, skorzystaj z aplikacji mobilnej Codex.';

  @override
  String get subscriptionRequiredNotice =>
      'Wniosek o subskrypcję nie został zatwierdzony lub aktywny.';

  @override
  String get directMessages => 'Wiadomości bezpośrednie';

  @override
  String get selectChatToStart =>
      'Wybierz rozmowę z listy, aby rozpocząć rozmowę.';

  @override
  String get searchChats => 'Wyszukaj czaty lub użytkowników...';

  @override
  String get typeYourMessage => 'Wpisz wiadomość...';

  @override
  String get onlineNow => 'W Internecie';

  @override
  String get adminPortal => 'Portal administratora Kodeksu';

  @override
  String get adminPortalSubtitle =>
      'Kompletne centrum zarządzania systemem, treścią i użytkownikami';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Usuń historię';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Wysyła powiadomienia o kwiatach emoji zgodnie z językiem urządzenia użytkownika.';

  @override
  String get profilBasariylaTamamlandi => 'Profil został pomyślnie ukończony!';

  @override
  String get yetkisizErisim => '⛔ NIEUPOWAŻNIONY DOSTĘP';

  @override
  String get yeniHikayeBaslat => 'Rozpocznij nową historię';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Duży obraz, który pojawi się u góry Twojego profilu. Zalecane: 1500 x 500 pikseli';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Powiadomienie wysłane do użytkownika!';

  @override
  String get buHikayeYetiskinIcerik =>
      'Ta historia zawiera treści dla dorosłych.';

  @override
  String get gider => 'KOSZT';

  @override
  String get dugumKaydedildi => 'Węzeł został zapisany.';

  @override
  String get str1Bolum => '1 odcinek';

  @override
  String get yeniBolumYaz => 'Napisz nowy rozdział';

  @override
  String get hikayeYayinlansinMi => 'Opublikować historię?';

  @override
  String get kanalBulunamadi => 'Nie znaleziono kanału.';

  @override
  String get str7Gun1Hafta => '7 dni (1 tydzień)';

  @override
  String get hataNexterror => 'Błąd: następny.błąd';

  @override
  String get paraKazanmaSatinAlma => 'Zarabianie, zakupy i obowiązki';

  @override
  String get istatistiklerSifirlandi => 'Statystyki zostały zresetowane.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Nie ma jeszcze żadnych komentarzy.\\nBądź pierwszą osobą, która skomentuje!';

  @override
  String get ellerSerbestAkilliKaydirma =>
      'Inteligentne przewijanie bez użycia rąk';

  @override
  String get bolumBasligiYazin => 'Napisz tytuł sekcji...';

  @override
  String get hikayeyiSil1 => 'USUŃ HISTORIĘ';

  @override
  String get bosBolumEkle => 'Dodaj pustą sekcję';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Nie możesz wysyłać prezentów do swojej historii!';

  @override
  String get ortalamaOkumaSuresi => 'ŚREDNI CZAS CZYTANIA';

  @override
  String get kapakFotografiGuncellendi => 'Zdjęcie na okładce zaktualizowane!';

  @override
  String get buHikayeIcinHediye =>
      'Funkcja wysyłania prezentów nie jest aktywna w tej historii.';

  @override
  String get henuzTartismaBulunmuyor => 'Nie ma jeszcze żadnych dyskusji.';

  @override
  String get girisYapmalisiniz => 'Musisz się zalogować.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Czarodziej przygotował Twoją przygodę!';

  @override
  String get magazaUrunIdSku => 'Identyfikator produktu sklepu (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'WYŚLIJ POWIADOMIENIE DO WSZYSTKICH UŻYTKOWNIKÓW';

  @override
  String get bolumleriYonet => 'Zarządzaj sekcjami';

  @override
  String get girisYapmanizGerekiyor => 'Musisz się zalogować';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'W miarę dodawania węzłów mapa drogowa zostanie utworzona automatycznie.';

  @override
  String get islemYapiliyor => 'Transakcja w toku...';

  @override
  String get ulkeDagilimi => '🌍 DYSTRYBUCJA KRAJOWA';

  @override
  String get tarihformatdatedata => 'DATA: _formatDate(dane[';

  @override
  String get metinKopyalandi => 'Tekst skopiowany';

  @override
  String get secenekI1Orn => 'Opcja i + 1 (np.: Przesuń w lewo)';

  @override
  String get profilFotografi => 'Zdjęcie profilowe';

  @override
  String get sonGuncellenen => 'Ostatnia aktualizacja';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'Plik audio został pomyślnie przesłany.';

  @override
  String get buyut => 'powiększyć';

  @override
  String get hikayeBasariylaSilindi => 'Historia została pomyślnie usunięta.';

  @override
  String get henuzKullaniciDilVerisi =>
      'Nie ma jeszcze danych dotyczących języka użytkownika.';

  @override
  String get codexYoneticiKonsolu => 'Konsola administracyjna Kodeksu';

  @override
  String get str30Gun1Ay => '30 dni (1 miesiąc)';

  @override
  String get sesEsleme => 'Dopasowanie głosu';

  @override
  String get pleaseSelectAChannel => 'Wybierz obraz kanału';

  @override
  String get coinMiktari => 'ILOŚĆ MONET';

  @override
  String get siralamayiGuncelle => 'Aktualizuj ranking';

  @override
  String get str2026CodexTumHaklari =>
      '© 2026 Kodeks. Wszelkie prawa zastrzeżone.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Twój głos został pomyślnie zarejestrowany! Trwa ustalanie losów tej historii.';

  @override
  String get gelir => 'DOCHÓD';

  @override
  String get birMesajYazinGondermek =>
      'Wpisz wiadomość... (Enter, aby wysłać, Shift+Enter, aby utworzyć nową linię)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Zarządzaj bezpieczeństwem swojego konta i preferencjami użytkownika.';

  @override
  String get profilFotografiGuncellendi => 'Zdjęcie profilowe zaktualizowane!';

  @override
  String get profiliGor => 'Zobacz Profil';

  @override
  String get gelismisOzellikler => 'ZAAWANSOWANE FUNKCJE';

  @override
  String get sekmeBulunamadi => 'Nie znaleziono karty';

  @override
  String get appleGirisHatasiE => 'Błąd logowania Apple: np';

  @override
  String get profiliGoruntule => 'Zobacz profil';

  @override
  String get detayIcinTikla => 'Kliknij po szczegóły';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Włącz/wyłącz funkcje AI dla wszystkich użytkowników.';

  @override
  String get str1BuradanBasla => '1. ZACZNIJ TUTAJ';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Czy na pewno chcesz się wylogować ze swojego konta?';

  @override
  String get ornekAlintiEkle => '🎲 Dodaj przykładowy cytat';

  @override
  String get str3Gun => '3 dni';

  @override
  String get hikayeDallanmaHaritasi => 'Mapa rozgałęzień historii';

  @override
  String get enCokOkunan10 => '10 najczęściej czytanych historii';

  @override
  String get yazarVeyaKullaniciAra => 'Wyszukaj autora lub użytkownika...';

  @override
  String get buyuMaceraOkulVe =>
      'Magia, przygoda, szkoła i wciągające wszechświaty';

  @override
  String get ornCodex32Buyuk => 'Przykład: Główna aktualizacja Kodeksu 3.2!';

  @override
  String get yeniBolumOlusturVe => 'Utwórz i zamontuj nową partycję';

  @override
  String get otomatikTaslakOlusturur => 'Automatycznie tworzy wersje robocze';

  @override
  String get yorumunuzuYazin => 'Napisz swój komentarz...';

  @override
  String get lutfenBirHikayeSecin => 'Proszę wybrać historię.';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'Opublikuj jako płatną historię';

  @override
  String get degistir => 'Zmień';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Powiadomienie wysłane do zliczenia użytkowników w językach [wybrany język]!';

  @override
  String get oynatilacakDosyaBulunamadi =>
      'Nie znaleziono plików do odtworzenia';

  @override
  String get yoneticiPaneliniAc => 'Otwórz panel administracyjny';

  @override
  String get siralama => 'Układ';

  @override
  String get henuzMesajinizYok => 'Nie masz jeszcze żadnych wiadomości';

  @override
  String get str10801620Onerilir => 'Zalecana rozdzielczość 1080×1620';

  @override
  String get okumaHizi => 'Szybkość czytania';

  @override
  String get lutfenEnAzBir =>
      'Proszę wpisać tytuł i tekst ogłoszenia w co najmniej jednym języku.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Link polecający (adres URL – wspólny dla wszystkich języków)';

  @override
  String get str14Gun2Hafta => '14 dni (2 tygodnie)';

  @override
  String get str10Bolum => '10 odcinków';

  @override
  String get henuzCinsiyetVerisiBulunmuyor =>
      'Nie ma jeszcze danych dotyczących płci.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Regulamin platformy, warunki korzystania i polityka prywatności.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Okrągły awatar, który będzie pojawiał się w Twoich relacjach i komentarzach.';

  @override
  String get sehirDagilimi => '🏙️ DYSTRYBUCJA MIASTA';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Wysyła powiadomienie do wszystkich użytkowników.';

  @override
  String get tumHayaletVerileriSiler =>
      'Usuwa wszystkie dane widma i synchronizuje liczniki z danymi rzeczywistymi.';

  @override
  String get altin => 'Złoto';

  @override
  String get enCokBegenilen => 'Najbardziej lubiane';

  @override
  String get magazaUrunId => 'SKLEP ID PRODUKTU';

  @override
  String get enFazla2Secenek => 'Maksymalnie 2 opcje';

  @override
  String get kisaBirAltNot => 'Możesz dodać krótki przypis lub kontekst.';

  @override
  String get kapakResmiSec => 'Wybierz Obraz okładki';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Tekst ogłoszenia wyświetlany użytkownikom...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Czy na pewno chcesz usunąć tę sekcję? Tej akcji nie można cofnąć.';

  @override
  String get nasilYapilir => 'Jak?';

  @override
  String get dileOzelBildirim => 'INFORMACJA DOTYCZĄCA JĘZYKA';

  @override
  String get fotografYuklenemediE => 'Nie udało się załadować zdjęcia: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Utworzono i połączono nową sekcję: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Na kanał nie wysłano jeszcze żadnych wiadomości.';

  @override
  String get ozelBirArkaPlan =>
      'Prześlij niestandardowe zdjęcie tła lub dostosuj gradienty kolorów.';

  @override
  String get yeniDuyuru => 'NOWE OGŁOSZENIE';

  @override
  String get str90Gun3Ay => '90 dni (3 miesiące)';

  @override
  String get duyuruSilindi => 'Ogłoszenie zostało usunięte.';

  @override
  String get hataSnapshoterror => 'Błąd: snapshot.error';

  @override
  String get yorumGonderilemedi => 'Nie można wysłać komentarza.';

  @override
  String get duyuruyuSil => 'Usuń ogłoszenie';

  @override
  String get buHikayeyeIlkYorumu =>
      'Bądź pierwszą osobą, która skomentuje tę historię!';

  @override
  String get ilkBolumuYaz => 'Napisz pierwszy rozdział';

  @override
  String get gelismisDuzenleyici => 'Zaawansowany edytor';

  @override
  String get bildirimIcerigi => 'Treść powiadomienia';

  @override
  String get bolumBasligi => 'Tytuł sekcji...';

  @override
  String get buHikayeninTelifHaklari =>
      'Prawa autorskie do tej historii należą do mnie.';

  @override
  String get coinMiktari1 => 'Ilość monet';

  @override
  String get sesEslemeleriKaydedildi => 'Nagrano dopasowania głosowe!';

  @override
  String get str3YazarNotuAciklama => '3. Nota autorska/opis (opcjonalnie)';

  @override
  String get kirpBaslangic => 'Rozpoczęcie przycinania';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Zarabiaj na swoich pracach, zwiększaj swój status autora i uczestnicz w wydarzeniach.';

  @override
  String get enCokOkunan => 'Najczęściej czytane';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Wielojęzyczne ogłoszenie w wyskakującym okienku zostało pomyślnie opublikowane!';

  @override
  String get sesliOkumaTts => 'Czytaj na głos (TTS)';

  @override
  String get fiyatCurrencysym => 'CENA (walutaSym)';

  @override
  String get onizleTest => 'Podgląd (testowy)';

  @override
  String get ceviriHatasiE => 'Błąd w tłumaczeniu: e';

  @override
  String get hataE => 'Błąd: np';

  @override
  String get sesDosyasiSecilirkenHata =>
      'Błąd podczas wybierania pliku audio: np';

  @override
  String get konumAlinamadiE => 'Nie udało się uzyskać lokalizacji: e';

  @override
  String get kayitSirasiVerileriniOnarir => 'Naprawy zapisują dane sekwencji.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Pomyślnie dostarczone do wszystkich użytkowników.';

  @override
  String get anaSayfayaDon => 'Wróć do strony głównej';

  @override
  String get yeniSohbetBaslat => 'Rozpocznij nowy czat';

  @override
  String get satis => 'SPRZEDAŻ';

  @override
  String get vazgec => 'Anuluj';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Napisz mocne zdanie lub cytat, który przyciągnie uwagę czytelników.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Uaktualnij, aby cieszyć się grą bez reklam, ekskluzywnymi odcinkami i nie tylko.';

  @override
  String get koleksiyonAdi => 'Nazwa kolekcji...';

  @override
  String get yeniYorum => 'Nowy komentarz';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Twoja historia stanie się widoczna dla czytelników. Czy chcesz kontynuować?';

  @override
  String get kucult => 'zmniejszyć';

  @override
  String get sistemOnarildiResult => '✅ Naprawiony system: wynik [';

  @override
  String get topluSistemMesaji => 'Zbiorczy komunikat systemowy';

  @override
  String get str365Gun1Yil => '365 dni (1 rok)';

  @override
  String get burasiHenuzBaglanmadi => 'To miejsce nie jest jeszcze połączone!';

  @override
  String get dileOzelTopluBildirim =>
      'Powiadomienie zbiorcze dotyczące konkretnego języka';

  @override
  String get mesajIcerigi => 'Treść wiadomości';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Odcinki, których możesz słuchać od mistrzów głosowych';

  @override
  String get ayarlarYakindaEklenecek => 'Ustawienia zostaną dodane wkrótce';

  @override
  String get simdiYukselt => 'AKTUALIZUJ TERAZ';

  @override
  String get yorumBegenisi => 'Komentarze lubią';

  @override
  String get oynatmaHatasiE => 'Błąd odtwarzania: np';

  @override
  String get gorselAfisUrlIstege =>
      'Adres URL obrazu/banera (opcjonalnie – wspólny)';

  @override
  String get hemenBaslayalim => 'Zacznijmy teraz!';

  @override
  String get gecersizGorselUrl => '⚠️ Nieprawidłowy adres URL obrazu';

  @override
  String get ileri => 'Naprzód';

  @override
  String get gumus => 'Srebro';

  @override
  String get yazarlar => 'Autorzy';

  @override
  String get siteyeDon => 'Wróć do serwisu';

  @override
  String get destekYaniti => 'Odpowiedź wsparcia';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'Udostępniaj cytaty w kanale odkrywania';

  @override
  String get str1HikayeBaglantisiIstege => '1. Link do historii (opcjonalnie)';

  @override
  String get usernameStreakGunSeri =>
      '@nazwa użytkownika • 🔥 serial dnia passy • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Automatyczne odnawianie co miesiąc';

  @override
  String get ornIncele => 'Przykład: recenzja';

  @override
  String get yetiskinIcerik18 => 'Treści dla dorosłych (18+)';

  @override
  String get yorumunuzGonderildi => 'Twój komentarz został wysłany!';

  @override
  String get baskaBirHikayedenIlham => 'Zainspirowany inną historią';

  @override
  String get baslikVeIcerikBos => 'Tytuł i treść nie mogą być puste!';

  @override
  String get lutfenOnceBirDilde =>
      'Najpierw napisz tytuł i wiadomość w jednym języku, a następnie przetłumacz automatycznie.';

  @override
  String get herkeseGonder => 'WYŚLIJ DO WSZYSTKICH';

  @override
  String get kapakFotografi => 'Zdjęcie na okładce';

  @override
  String get cikar => 'ZAINTERESOWANIE';

  @override
  String get henuzYasVerisiBulunmuyor => 'Nie ma jeszcze danych o wieku.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Tytuł (kLanguageNames[selectedLangTab] ?? wybraneLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => 'Wprowadź cytat lub tekst zwiastuna.';

  @override
  String get mesajiniz => 'Twoja wiadomość...';

  @override
  String get hataOlustuE => 'Wystąpił błąd: np';

  @override
  String get bildirimlerGonderiliyor => '🚀 Trwa wysyłanie powiadomień...';

  @override
  String get yalnizcaCodex => 'Tylko Kodeks';

  @override
  String get toplulugunEnCokOkudugu =>
      'Historie, które społeczność czyta i o których najczęściej mówi';

  @override
  String get ortakliktanCikar => 'Wyjdź z partnerstwa';

  @override
  String get bolumKaydedildi => 'Odcinek nagrany';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Uzyskaj dostęp do narzędzi do administrowania systemem, moderacji, finansów i prezentacji.';

  @override
  String get alintilandi => 'Cytowane';

  @override
  String get dahaFazlaGor => 'Zobacz więcej';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'Zacznij od kreatora (wprowadzenie + 2 zakończenia)';

  @override
  String get str1Gun => '1 dzień';

  @override
  String get gorselGonder => 'Wyślij obraz';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'NIE MA ŻADNYCH OCZEKUJĄCYCH WNIOSKÓW O SUBSKRYPCJĘ.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Historie i narracje audio';

  @override
  String get bolumSilindi => 'Sekcja usunięta';

  @override
  String get ornHarikaHaber => 'Np.: Wspaniała wiadomość! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Opisz szczegółowo swoją historię i podziel się nią ze światem';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Odkrywaj, pisz i udostępniaj swoje historie.';

  @override
  String get hikayeyiGoruntule => 'Zobacz historię';

  @override
  String get bildirimBasligi => 'Tytuł powiadomienia';

  @override
  String get ornYeniBolumYayinlandi =>
      'Przykład: Nowy odcinek został wydany, przeczytaj go teraz! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Nowi wybitni pisarze społeczności';

  @override
  String get silinecek => 'Zostanie usunięty';

  @override
  String get buPaneleErismekIcin =>
      'Aby uzyskać dostęp do tego panelu musisz się zalogować.';

  @override
  String get str2AlintiTeaserMetni => '2. Tekst cytatu i zwiastuna';

  @override
  String get henuzAktifOkurVerisi =>
      'Nie ma jeszcze aktywnych danych czytnika.';

  @override
  String get tirnakIcineAl => '❝ Ujmij to w cudzysłów';

  @override
  String get ornBolum4 => 'Przykład: rozdział 4';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ Zaktualizowano wielojęzyczne ogłoszenie!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ liczba zaktualizowanych użytkowników, naprawiony brakujący profil!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Ukryte perły z wysokimi wynikami czekają na odkrycie';

  @override
  String get fiyat => 'CENA (\\)';

  @override
  String get kirpBitisSil => 'Przytnij koniec (usuń)';

  @override
  String get kapsamliSistemOnarimi => 'Kompleksowa naprawa systemu';

  @override
  String get romanVeyaOykuKurgusu => 'Stwórz powieść lub opowiadanie';

  @override
  String get str4GorselDegradeTasarimi => '4. Projekt wizualny i gradientowy';

  @override
  String get henuzBolumEklenmemis => 'Nie dodano jeszcze żadnych rozdziałów.';

  @override
  String get lutfenBirAlintiVeya1 => 'Proszę napisać cytat lub notkę.';

  @override
  String get teaserPaylas => 'Udostępnij zwiastun';

  @override
  String get monetizationAndResponsibilities =>
      'Zarabianie, zakupy i obowiązki';

  @override
  String get voiceMappingsSaved => 'Nagrano dopasowania głosowe!';

  @override
  String get storyLinkOptional => '1. Link do historii (opcjonalnie)';

  @override
  String get quoteTeaserTextTitle => '2. Tekst cytatu i zwiastuna';

  @override
  String get writeCatchySentenceOrQuote =>
      'Napisz mocne zdanie lub cytat, który przyciągnie uwagę czytelników.';

  @override
  String get authorNoteOptional => '3. Nota autorska/opis (opcjonalnie)';

  @override
  String get addShortNoteOrContext =>
      'Możesz dodać krótki przypis lub kontekst.';

  @override
  String get imageAndGradientDesign => '4. Projekt wizualny i gradientowy';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Prześlij niestandardowe zdjęcie tła lub dostosuj gradienty kolorów.';

  @override
  String get copyrightBelongsToMe =>
      'Prawa autorskie do tej historii należą do mnie.';

  @override
  String get matureContent18 => 'Treści dla dorosłych (18+)';

  @override
  String get storyContainsMatureContent =>
      'Ta historia zawiera treści dla dorosłych.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Ekskluzywna seria, którą można przeczytać wyłącznie w Kodeksie';

  @override
  String get mostReadAndDiscussedStories =>
      'Historie, które społeczność czyta i o których najczęściej mówi';

  @override
  String get top10ReadStories => '10 najczęściej czytanych historii';

  @override
  String get audioStoriesAndNarrations => '🎙️ Historie i narracje audio';

  @override
  String get episodesNarratedByMasters =>
      'Odcinki, których możesz słuchać od mistrzów głosowych';

  @override
  String get magicAdventureSchoolUniverses =>
      'Magia, przygoda, szkoła i wciągające wszechświaty';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Nowi wybitni pisarze społeczności';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Ukryte perły z wysokimi wynikami czekają na odkrycie';

  @override
  String get manageAccountSecurityPreferences =>
      'Zarządzaj bezpieczeństwem swojego konta i preferencjami użytkownika.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Zarabiaj na swoich pracach, zwiększaj swój status autora i uczestnicz w wydarzeniach.';

  @override
  String get platformRulesTermsPrivacy =>
      'Regulamin platformy, warunki korzystania i polityka prywatności.';

  @override
  String get accessAdminToolsAndFinance =>
      'Uzyskaj dostęp do narzędzi do administrowania systemem, moderacji, finansów i prezentacji.';

  @override
  String get startNewStory => 'Rozpocznij nową historię';

  @override
  String get createNovelOrStoryPlot => 'Stwórz powieść lub opowiadanie';

  @override
  String get shareQuoteInExploreFeed =>
      'Udostępniaj cytaty w kanale odkrywania';

  @override
  String get supportReply => 'Odpowiedź wsparcia';

  @override
  String get invalidImageUrlWarning => '⚠️ Nieprawidłowy adres URL obrazu';

  @override
  String get incomeHeader => 'DOCHÓD';

  @override
  String get expenseHeader => 'DZIAŁA';

  @override
  String get salesHeader => 'WYPRZEDAŻ';

  @override
  String get bulkSystemMessage => 'Zbiorczy komunikat systemowy';

  @override
  String get sendsNotificationToAllUsers =>
      'Wysyła powiadomienie do wszystkich użytkowników.';

  @override
  String get languageSpecificBulkNotification =>
      'Powiadomienie zbiorcze dotyczące konkretnego języka';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Wysyła powiadomienia o kwiatach emoji zgodnie z językiem urządzenia użytkownika.';

  @override
  String get updateRankings => 'Aktualizuj ranking';

  @override
  String get repairsRecordOrderData => 'Naprawy zapisują dane sekwencji.';

  @override
  String get comprehensiveSystemRepair => 'Kompleksowa naprawa systemu';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Usuwa wszystkie dane widma i synchronizuje liczniki z danymi rzeczywistymi.';

  @override
  String get coverPhotoLabel => 'Zdjęcie na okładce';

  @override
  String get coverPhotoDesc =>
      'Duży obraz, który pojawi się u góry Twojego profilu. Zalecane: 1500 x 500 pikseli';

  @override
  String get profilePhotoLabel => 'Zdjęcie profilowe';

  @override
  String get profilePhotoDesc =>
      'Okrągły awatar, który będzie pojawiał się w Twoich relacjach i komentarzach.';

  @override
  String get silverTier => 'srebrny';

  @override
  String get goldTier => 'złoto';

  @override
  String get payAction => 'ZAPŁAĆ';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Tej akcji nie można cofnąć. Twoja historia, jej rozdziały i postacie zostaną całkowicie usunięte.';

  @override
  String get sendAction => 'WYŚLIJ';

  @override
  String get quotedLabel => 'Cytowane';

  @override
  String get likesLabel => 'jak';

  @override
  String get commentLikesLabel => 'Komentarze lubią';

  @override
  String get newReplyLabel => 'Nowa odpowiedź';

  @override
  String get chaptersHeader => 'SEKCJE';

  @override
  String get appearanceHeader => 'WIDOK';

  @override
  String get libraryNav => 'biblioteka';

  @override
  String get evetOkumaEkraninda => 'Tak! Na ekranie odczytu';

  @override
  String get epikDunyalar => 'Epickie światy';

  @override
  String get kaldiginYerdenDevamEt => 'Kontynuuj tam, gdzie skończyłeś';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Czas był iluzją; Byliśmy dwiema duszami zagubionymi w tej iluzji.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Aby edytować ustawienia cen, musisz najpierw opublikować płatne dzieło oryginalne z portalu autorskiego.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Może być konieczne pobranie go z ekranu głównego lub po prostu z ekranu głównego';

  @override
  String get sifremiUnuttum => 'Zapomniałeś hasła?';

  @override
  String get kalbimeDanisirim => 'Konsultuję się z sercem';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Świat opowieści to specjalna sekcja, która pozwala szczegółowo opisać uniwersum opowieści. Zawiera trzy karty:\\n\\n • Postacie: profile, cechy i relacje między postaciami w historii.\\n • Świat i słownik: terminy, miejsca i koncepcje specyficzne dla historii.\\n • Oś czasu: chronologiczny porządek wydarzeń w historii.\\n\\nNa stronie szczegółów historii.';

  @override
  String get tartismaCodex => 'Dyskusja - Kodeks';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Rozdział';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Błąd plakietki autorstwa: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'METRYKI WYDAJNOŚCI';

  @override
  String get hikayeDiliniSecin => 'Wybierz język opowieści';

  @override
  String get maceraVeKesif => 'Przygoda i eksploracja';

  @override
  String get baglanmadi => 'Brak połączenia!';

  @override
  String get islemIptalEdildi => 'Transakcja została anulowana.';

  @override
  String get googlePlayStoreGuvenli =>
      'Bezpieczna płatność w sklepie Google Play';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Zarejestrowany użytkownik';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Czas końca musi nastąpić przed początkiem!';

  @override
  String get kuslar => 'ptaki';

  @override
  String get ispanya => 'Hiszpania';

  @override
  String get ctrOrani => 'Współczynnik CTR';

  @override
  String get premium => 'Premium\\';

  @override
  String get hizliGecildi => 'BYŁO SZYBKO';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Odblokuj za pomocą monet $coinCost';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Dodano: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Błąd obsługi komunikatów w tle: $e';
  }

  @override
  String get topluAlimIndirimiTum =>
      'Rabat przy zakupie zbiorczym (cała książka)';

  @override
  String get aytugCan => 'Aytug Can';

  @override
  String get empatiVeSefkat => 'Empatia i współczucie';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Niewystarczające środki lub wystąpił błąd.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Utwórz tę sekcję tylko dla swoich subskrybentów.';

  @override
  String get codexCoinPackage => 'Pakiet monet Kodeksu';

  @override
  String get muzikZatenCaliyor => 'Muzyka już gra.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 Debugowanie ProfileCheckWrapper: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Raporty sprzedaży';

  @override
  String get subscriptionpricecoins => 'subskrypcjaPriceCoins';

  @override
  String get goToProfileSettings =>
      'Przejdź do opcji Profil > Ustawienia > Język, aby przełączać się między tureckim, angielskim i innymi obsługiwanymi językami.';

  @override
  String get hakkimizda => 'O nas';

  @override
  String get kategori => 'Kategoria';

  @override
  String get guvendigimInsanlaraSorarim => 'Pytam ludzi, którym ufam';

  @override
  String get kalpCarpintisi => 'Kołatanie serca';

  @override
  String get sistemTemaAyarlari => 'Ustawienia systemu i motywu';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Prędkość';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Monety';
  }

  @override
  String get butonuylaErisebilirsiniz =>
      'Dostęp do niego uzyskasz za pomocą przycisku.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Jeśli nie widzisz wiadomości e-mail w swojej skrzynce odbiorczej, sprawdź folder **Spam**.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg temu';
  }

  @override
  String get savastaHangiSilahiSecersin => 'Którą broń wybrałbyś w bitwie?';

  @override
  String get insanSesiniOnPlana => 'Wysuwa ludzki głos na pierwszy plan';

  @override
  String get ilkHikayeniziOlusturmakIcin =>
      'Aby stworzyć swoją pierwszą historię';

  @override
  String get aylikAbonelik => 'abonament miesięczny';

  @override
  String get gonderiniYenidenPaylasti => '] udostępnił Twój post.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Popularny błąd transmisji: $e';
  }

  @override
  String get istatistiklerPerformans => 'Statystyki i wydajność';

  @override
  String get butonunuKullanin => 'Użyj przycisku.';

  @override
  String get morRuya => 'Fioletowy sen';

  @override
  String get ruyalarindaNeGorursun => 'Co widzisz w swoich snach?';

  @override
  String get liderBenYonetirim => 'Lider – prowadzę';

  @override
  String get studyoYankisi => 'Studio Echo';

  @override
  String get yazarinMelekYatirimcisiOl => 'Zostań Autorskim Aniołem Inwestorem';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex Coins dodawanych automatycznie do Twojego konta co miesiąc.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Dostęp do powiadomień możesz uzyskać, klikając ikonę dzwonka na górnym pasku. Będziesz otrzymywać powiadomienia o wydarzeniach, takich jak nowi obserwujący, polubienia odcinków, komentarze i dopasowania.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Zacznij pisać rozdziały, wybierając jeden z formatów. Możesz sformatować tekst za pomocą zaawansowanego edytora tekstu sformatowanego.';

  @override
  String get baskalariniKorumayaCalisirim => 'Próbuję chronić innych';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Nie napisałeś jeszcze tej części historii...';

  @override
  String get digerBelirtilmemis => 'Inne / Nieokreślone';

  @override
  String get hikayeTamamlandiMi => 'Czy historia jest kompletna?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Błąd podczas pobierania profilu: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Możesz trwale usunąć swoje konto, wybierając opcję Profil > Ustawienia > Zarządzanie kontem. Do usunięcia wymagana jest weryfikacja hasła. Ta czynność jest nieodwracalna, a wszystkie Twoje historie, komentarze i dane zostaną trwale usunięte.';

  @override
  String get abonelikBasarili => 'Subskrypcja powiodła się!';

  @override
  String get esi => 'żona';

  @override
  String get sirlar => 'tajemnice';

  @override
  String get enKaliteliGorunumIcin =>
      'Aby uzyskać najlepszą jakość widoku, zalecamy wybranie obrazu o proporcjach 1:1 (kwadrat) i rozmiarze co najmniej 1080x1080 pikseli.';

  @override
  String get rusca => '🇷🇺 rosyjski (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb =>
      'Krótki opis (streszczenie / notatka)';

  @override
  String get kalkisaSonOnSaniye =>
      'Dziesięć sekund do startu. Nie oglądałem się za siebie, dopóki świat nie stał się małą niebieską kropką poniżej. Byliśmy ostatnimi żyjącymi ludźmi.';

  @override
  String get ogle => 'południe';

  @override
  String get eserUcretlendirmesi => 'Ceny Pracy';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays dni';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'NIE JEST POŁĄCZONY Z GDZIEKOLWIEK (Dotknij, aby wybrać)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Aniołowie inwestorzy historii (Ściana Bossów)';

  @override
  String get yonetimPaneli => 'Panel administracyjny';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'E-mail weryfikacyjny został wysłany ponownie. Sprawdź swoją skrzynkę odbiorczą.';

  @override
  String get yeniProfilCercevenAktif =>
      'Twoja nowa ramka profilowa jest aktywna!';

  @override
  String get karanlikOrmanaDogruKossun =>
      'Niech pobiegnie w stronę ciemnego lasu';

  @override
  String get yasSiniri => 'Limit wieku';

  @override
  String get kategori1 => 'KATEGORIA *';

  @override
  String get seftali => '🍑Brzoskwinia';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'udany';

  @override
  String get ispanyolcaEs => 'hiszpański (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Wszystkie reklamy są usunięte, niezakłócone czytanie.';

  @override
  String get ortalamaOkunmaHikaye => 'ŚREDNIE CZYTANIE / HISTORIE';

  @override
  String get derinSulardaGecenBir => 'Walka o przetrwanie na głębokich wodach.';

  @override
  String get cevrimici => ') • W Internecie';

  @override
  String get gecmistenSil => 'Usuń z historii';

  @override
  String get sosyalMedyaBaglantilar => 'Media społecznościowe i linki';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle jest na żywo! Zacznij czytać już teraz.';
  }

  @override
  String get userProfileSynced => '👤 Profil użytkownika zsynchronizowany';

  @override
  String get kapakResmi => 'OBRAZEK NA OKŁADCE';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Profil - Kodeks';
  }

  @override
  String get yazili => 'napisane';

  @override
  String get tartismaKonusu => 'Temat dyskusji';

  @override
  String get googlePlayUzerinden => 'za pośrednictwem Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Słuchaj od $widget.storyTitle - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Rabat zbiorczy';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'akapity.$idx.totalZamieszkaj';
  }

  @override
  String get hikayeBasligi => 'Tytuł opowieści';

  @override
  String get hizSpeed => 'Prędkość';

  @override
  String get yeniMesajYaz => 'Napisz nową wiadomość';

  @override
  String get yildizTozuGunlukleri => 'Kroniki Gwiezdnego Pyłu';

  @override
  String get affederimHerkesHataYapar => 'Przykro mi, każdy popełnia błędy';

  @override
  String get topluBildirimGonder => 'WYŚLIJ POWIADOMIENIE MASOWE';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profil_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Tajemnicza wyspa: pierwszy krok';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Zezwolono na powiadomienie!';

  @override
  String get magarayaSaklan => 'ukryć się w jaskini';

  @override
  String get arabic1 => 'Arabski';

  @override
  String get kitapOkurArastirmaYaparim => 'Czytam książki i prowadzę badania.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Monety / rozdział';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(wyświetleń) Wyświetleń';
  }

  @override
  String get earnedcoins => 'zarobioneMonety';

  @override
  String get birHikayeninDetaySayfasinda => 'Na stronie szczegółów historii';

  @override
  String get arkadaslarimlaVakitGeciririm => 'Spędzam czas z przyjaciółmi';

  @override
  String get geriBildirimlerIletisim => 'Informacje zwrotne i kontakt';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Miesięczna opłata subskrypcyjna (moneta Codex):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Błąd podczas usuwania powiadomień zbiorczych (niektóre mogły zostać już usunięte): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Klikając przycisk, możesz utworzyć nową historię. Dodaj tytuł, zdjęcie na okładkę, kategorię, tagi i informacje o postaci do swojej historii. Potem';

  @override
  String get satinAlmalarGeriYukleniyor => 'Przywracam zakupy...';

  @override
  String get bolumlerHalinde => 'w sekcjach';

  @override
  String get okumaEkranininAltKismindaki =>
      'Możesz skomentować odcinek, klikając ikonę komentarza u dołu ekranu czytania. Możesz także wybrać akapit w tekście i zostawić komentarz bezpośrednio w tej sekcji.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Błąd synchronizacji profilu użytkownika: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Błąd statystyk cichej synchronizacji: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Tygodniowy ranking';

  @override
  String get toplamBegeni => 'Łączna liczba polubień';

  @override
  String get okuyucuSeviyeGruplariRpg => 'GRUPY POZIOMU CZYTELNIKA (RPG)';

  @override
  String get ingilizceEn => 'angielski (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'Z wynalazkiem, który zmienił świat';

  @override
  String get mutluDonus => 'Szczęśliwego powrotu';

  @override
  String get terkSayisi => 'Liczba rezygnacji';

  @override
  String get karanlikSular => 'Ciemne wody';

  @override
  String get studyoMikseri => 'Mikser studyjny';

  @override
  String get golgeSehir => 'Miasto Cieni';

  @override
  String get hikayeBasariylaYayinlandi => 'Historia opublikowana pomyślnie!';

  @override
  String get zirveOdakClimax => 'KONCENTRACJA NA SZCZYTU (KLIMAX)';

  @override
  String get okumayaHazirMisin => 'Czy jesteś gotowy do czytania?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Dodaj współautorów, z którymi możesz napisać lub edytować swoją historię.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Zmiana nazwy użytkownika jest ograniczona. Po $days możesz wybrać nową nazwę.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'Stałem się]! Którą postacią jesteś? #Kodeks';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Kiedy stanąłem na krańcu wszechświata, nie było już na co patrzeć wstecz.';

  @override
  String get kitaplar => 'KSIĄŻKI';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Profil użytkownika w pamięci podręcznej: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin to wirtualna waluta dostępna w aplikacji. Możesz zarabiać na następujące sposoby:\\n\\n • Codzienne logowanie\\n • Czytanie historii\\n • Komentowanie\\n • Zdobywanie odznak za osiągnięcia\\n • Wysokie miejsce w tabeli liderów\\n\\nRównież sklep z monetami\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Możesz wysłać napiwek do autora, klikając ikonę. To świetny sposób na wsparcie autora.';

  @override
  String get tumVerileriToplarim => 'Zbieram wszystkie dane';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Dopasuj to funkcja społecznościowa, która pozwala łączyć się z innymi czytelnikami o podobnych gustach czytelniczych. Możesz polubić lub pominąć innych użytkowników za pomocą interfejsu przesuwania podobnego do Tindera. Jeśli pojawi się wzajemne polubienie, zostaniesz dopasowany i możesz bezpośrednio rozpocząć czat. Za pomocą ustawień filtrów możesz określić preferowany gatunek i kryteria językowe.';

  @override
  String get populer => 'POPULARNE';

  @override
  String get dunya => 'świat';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Nie dodałeś jeszcze decyzji czytelnika.\\nMożesz dodać maksymalnie 2 różne sposoby.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Nie można utworzyć odtwarzacza audio: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Subskrypcją zarządza się poprzez Google Play. Zostanie automatycznie odnowiona, chyba że zostanie anulowana co najmniej 24 godziny przed datą wygaśnięcia.';

  @override
  String get buyu => 'magia';

  @override
  String get yuksekOnemliBildirimler => 'Wysokie ważne powiadomienia';

  @override
  String get isimsiz => 'Bez tytułu';

  @override
  String get belcika => 'Belgia';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Ceny zostały pomyślnie zaktualizowane! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink do wiadomości e-mail gesendet. Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) i kliknij Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Wybierz Kolor gradientu';

  @override
  String get yazardanOzel => '📖Specjalność od autora';

  @override
  String get ozelLinkUrlHttps => 'Niestandardowy adres URL linku (https://...)';

  @override
  String get etiketler => 'TAGI';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ System naprawiony: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Natychmiast podejmę działania';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Błąd wyszukiwania historii: $e';
  }

  @override
  String get bildirim => 'powiadomienie';

  @override
  String get hayattaEnOnemliDegerin =>
      'Jaka jest Twoja najważniejsza wartość w życiu?';

  @override
  String get buBolumSadeceYazarin =>
      'Ta sekcja jest przeznaczona wyłącznie dla subskrybentów autora. Aby przeczytać, musisz zapisać się do autora.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] odpowiedział na komentarz: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'ikonę na ekranie odczytu, aby wysłać autorowi napiwek monety. To\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'Adres e-mail nie został jeszcze zweryfikowany. Kliknij link w swojej skrzynce odbiorczej.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Wyświetl listę zablokowanych użytkowników i zarządzaj nimi.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Nie mogłam oderwać od niego wzroku. W deszczu byliśmy tylko we dwoje i wydawało się, że czas się zatrzymał.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio to profesjonalne narzędzie umożliwiające nagranie Twojej historii z dźwiękiem. Możesz nagrywać dźwięk, wstrzymywać go, dodawać znaczniki, dostosowywać prędkość i edytować nagranie. Nagrane dźwięki można dodać do części historii w formie narracji głosowej.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Nie udało się wysłać e-maila resetującego:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Błąd: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'Gotowe!';

  @override
  String get instagramKullaniciAdi => 'Nazwa użytkownika na Instagramie';

  @override
  String get reenviarEmailDeVerificaco =>
      'Wyślij e-mail również do weryfikacji';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Wiadomość odebrana w tle: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Błąd tworzenia czatu: nie znaleziono danych użytkownika';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- data urodzenia=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Nie znaleziono tylko wtyczki audio: $e';
  }

  @override
  String get profildekiKanalAdi => 'Nazwa kanału w profilu';

  @override
  String get yonet => 'Zarządzaj';

  @override
  String get yazarAdiVeyaKullanici =>
      'Wprowadź nazwisko autora lub nazwę użytkownika';

  @override
  String get hikayeAyarlariMetaVerileri => 'Ustawienia historii i metadane';

  @override
  String get toplulukGundemi => 'Agenda społeczna';

  @override
  String get userProfileSynced1 => '✅ Profil użytkownika zsynchronizowany';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Błąd wyszukiwania argumentów: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Jeśli Twoja historia jest już kompletna, włącz tę opcję.';

  @override
  String countKullanici(int count, String pct) {
    return '$count użytkowników (%$count)';
  }

  @override
  String get caylak => 'nowicjusz';

  @override
  String get baslangicSecildiIlerletip => 'Rozpocznij wybrany. z góry';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Po potwierdzeniu określona kwota zostanie pobrana z Twojego portfela. Twoje wsparcie dociera bezpośrednio do autora!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Usługa muzyczna niedostępna – pominięta.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Nie znaleziono pliku wejściowego: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Masz już kanał. Możesz utworzyć tylko jeden kanał.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ NAJBARDZIEJ AKTYWNI UŻYTKOWNICY I CZAS CZYTANIA';

  @override
  String get toplamBolum => 'CAŁKOWITA SEKCJA';

  @override
  String get emailAdresineBirDogrulama =>
      'Wysłaliśmy link weryfikacyjny na e-mail. Sprawdź swoją skrzynkę odbiorczą (i spam) i kliknij link.';

  @override
  String get isiHaritasi => 'Mapa cieplna';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'W opowieściach interaktywnych czytelnicy wyznaczają przebieg historii poprzez dokonywane wybory.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Autorzy mogą zamienić część dochodu z monet z zablokowanych sekcji na prawdziwe pieniądze. Na ekranie portfela możesz zobaczyć swoje zarobki brutto, ulgi podatkowe i zarobki netto. Możesz utworzyć żądanie wypłaty po osiągnięciu minimalnej kwoty.';

  @override
  String get favoriRepligimOldu => 'Stało się to moim ulubionym wierszem';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Tekst ogłoszenia ($kLanguageNames[selectedLangTab] ?selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Monety';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Przeczytaj tysiące oryginalnych historii, napisz swój własny świat i wchodź w interakcję z dużą społecznością czytelników.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinuty temu';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Błąd profilu użytkownika: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Jaka jest Twoja pierwsza reakcja, gdy napotkasz niebezpieczeństwo?';

  @override
  String get maincharacters => 'główne Postacie';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ DYSTRYBUCJA MIEJSKA I WIEJSKIEGO';

  @override
  String get deniseFrancais => 'Denise (Francja)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Uzyskaj dostęp do wszystkich narzędzi administracyjnych, w tym statystyk, sprzedaży, żądań wypłat, potwierdzeń autorów, witryny sklepowej i ustawień systemowych.';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'Słowa – dyplomacja jest najlepszą bronią';

  @override
  String get barisGetirenBirLider => 'Jako przywódca, który przynosi pokój';

  @override
  String get abonelikBasvurulari => 'Aplikacje subskrypcyjne';

  @override
  String get icerikBos => 'Treść jest pusta...';

  @override
  String get silver => 'SREBRO';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'profil_użytkownika_$userId';
  }

  @override
  String get finansalGelirPipeline => 'LINIA DOCHODÓW FINANSOWYCH';

  @override
  String get emojiEkleHizliDokun => 'Dodaj emoji (szybkie dotknięcie):';

  @override
  String get ortalamaBegeniHikaye => 'ŚREDNIE POLUBIENIA / HISTORIE';

  @override
  String get murdum => '🌙 Śliwka';

  @override
  String get epostamiDogruladim => 'Zweryfikowałem swój adres e-mail';

  @override
  String get buEserUcretsizdirGelir =>
      'Ta praca jest bezpłatna. Aby zobaczyć statystyki przychodów, musisz w panelu ustawień dokonać płatności premium/płatnej za produkt.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Odblokować wszystkie rozdziały za $price monety? (20% zniżki!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Nie udało się pobrać licznika użytkownika na ekranie CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'W PRZEGLĄDZIE';

  @override
  String get premiumUyeliginizAktif =>
      'Twoje członkostwo premium jest aktywne!';

  @override
  String get enPopuler => 'Najpopularniejsze';

  @override
  String get ispremium => 'jestPremium';

  @override
  String get bizeUlasin => 'Skontaktuj się z nami';

  @override
  String get sesiTakipEt => 'podążaj za głosem';

  @override
  String get startingCharacterSession => '🤖 Rozpoczęcie sesji postaci...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Błąd ładowania profilu: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Możesz rozmawiać jeden na jednego z innymi użytkownikami za pośrednictwem wiadomości w aplikacji. Możesz także uczestniczyć w czatach grupowych, dołączając do kanałów społecznościowych. Kanały są zorganizowane wokół określonych tematów.';

  @override
  String get yeniKesifler => '✨ Nowe odkrycia';

  @override
  String get okumaAlaniGenisligi => 'Szerokość obszaru odczytu';

  @override
  String kesfetHatasiE(Object e) {
    return 'Odkryj błąd: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Tablica liderów klasyfikuje autorów według różnych wskaźników:\\n\\n • Liczba słów\\n • Liczba prac\\n • Liczba odczytów\\n • Liczba rozdziałów\\n • Wynik recenzji\\n • Liczba komentarzy\\n • Liczba obserwujących\\n\\nMożesz filtrować, wybierając różne dane. Na podium specjalnie wyróżnieni zostali trzej najlepsi użytkownicy.';

  @override
  String get bolumBasinaUcret => 'Cena za odcinek';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays temu';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Zostań zwolennikiem dzięki Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Komentarze w stylu Kodeksu';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Ostrzeżenie: pisanie rozgałęzionych historii wymaga poważnego skupienia i planowania. To bardzo trudny gatunek. Polecane tylko doświadczonym pisarzom.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Tryb czytania na głos możesz włączyć, klikając ikonę głośnika na pasku narzędzi na ekranie czytania. Aplikacja odczyta Ci sekcję na głos. Możesz dostosować prędkość czytania i głośność. Twoje postępy są automatycznie zapisywane.';

  @override
  String get kategoriOlustur => 'Utwórz kategorię';

  @override
  String get premiumexpirydate => 'premiaExpiryDate';

  @override
  String get premiumSubscriptionProductNot =>
      'Nie znaleziono produktu objętego subskrypcją premium';

  @override
  String get buOzellikSuAn =>
      'Ta funkcja jest obecnie wyłączona przez administratora.';

  @override
  String get premiumBenefits => 'Korzyści premium';

  @override
  String get katiliSimdiAnladim => 'Teraz rozumiem zabójcę';

  @override
  String get gemiSeniFarkEtti =>
      'Statek cię zauważył! Bezpiecznie wróciłeś do rodziny i domu.';

  @override
  String get onceki => 'Poprzedni';

  @override
  String get satirAraligi => 'Odstępy między wierszami';

  @override
  String get str0Bolum => '] ?? 0 Sekcja';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Klikając przycisk, możesz zaktualizować swoją nazwę użytkownika, biografię, profil i zdjęcie na okładkę.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Błąd inicjalizacji: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Nie można przywrócić zakupów: $e';
  }

  @override
  String get guncellendi => 'Zaktualizowano';

  @override
  String get ozetBlurb => 'PODSUMOWANIE / NOTATKA';

  @override
  String get henuzAktifVeyaKayitli =>
      'Nie ma jeszcze żadnych aktywnych ani zarejestrowanych ogłoszeń';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI umożliwia prowadzenie rozmów z postaciami opartymi na sztucznej inteligencji. Model AI działa bezpośrednio na Twoim urządzeniu (Codex AI 2B), nie wymaga internetu, a Twoje dane nie opuszczają Twojego urządzenia. Dostęp do czatu postaci można uzyskać ze strony szczegółów historii.';

  @override
  String get gencKizEdebiyati => 'Literatura młodych dziewcząt';

  @override
  String get coinbalance => 'saldo monet';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Sekcja audio: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'Zobacz wszystko >';

  @override
  String get bilgiler => 'INFORMACJE';

  @override
  String get aksam => 'wieczór';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Wpisz swój adres e-mail, aby otrzymać link do resetowania hasła.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Rozdziały ($count.długość)';
  }

  @override
  String get bilinmiyor => 'NIEZNANY';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Sprawdź liczbę czytelników, interakcje i wykres wzrostu swojej historii.';

  @override
  String get kaydirarakHikayeKesfet => 'Odkrywaj historie, przesuwając';

  @override
  String get dil => 'JĘZYK *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Błąd konfiguracji dźwięku: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Estetyczne tematy czytelnicze';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] skomentował swój post: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun => 'Cyfrowy świat literatury i wyobraźni';

  @override
  String get vitrinIcerik => 'PREZENTACJA I TREŚĆ';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Odcinek audio: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'ZARZĄDZANIE';

  @override
  String get ozelKoleksiyonlar => 'Kolekcje specjalne';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Wpisz tag i Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Błąd resetowania plakietki: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Nowy rozdział!';
  }

  @override
  String get characterThoughts => 'MYŚLI CHARAKTEROWE';

  @override
  String get userprofilepic => 'zdjęcieprofilu użytkownika';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. ROZDZIAŁ';
  }

  @override
  String hataOlustu(String error) {
    return 'Wystąpił błąd: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Dyskusja - Kodeks';
  }

  @override
  String get fiyatUsd => 'Cena (\$ USD)';

  @override
  String get gunBatimi => 'zachód słońca';

  @override
  String get netKazanc => 'Zarobki netto';

  @override
  String get onceAnalizEderim => 'Najpierw analizuję';

  @override
  String get kapiCalma => 'Pukanie do drzwi';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Kiedy wszystkie drzwi zostały zamknięte, w oknach zaczęły świecić gwiazdy.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Wiek 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Śledź saldo i zarządzaj żądaniami płatności.';

  @override
  String get kapagiDegistir => 'Wymień pokrywę';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Błąd logowania Apple: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Błąd podczas zapisywania całego profilu: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTYKA] ProfileCheckWrapper -> Zwracany ekran uwierzytelniania';

  @override
  String get abonelereOzelAvantajlar => 'Specjalne korzyści dla abonentów:';

  @override
  String get cinsiyetDagilimi => 'ROZKŁAD PŁCI';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Specjalna odznaka szefa, która błyszczy w komentarzach i profilu';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Błąd usuwania gracza: $e';
  }

  @override
  String get youCanCreateReading =>
      'Listy czytelnicze możesz tworzyć w swoim profilu lub w sekcji Eksploruj. Twórz kolekcje tematyczne i udostępniaj je innym użytkownikom (np.';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Błąd ładowania edytora: $e';
  }

  @override
  String get yazarStudyosu => 'Pracownia pisarska';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Dowiedz się, jak przetwarzane są Twoje dane.';

  @override
  String get yoneticiPaneliCodex => 'Panel administracyjny - Kodeks';

  @override
  String get aliciBulunamadi => 'Nie znaleziono kupującego';

  @override
  String get buHikayeyiVeDiger =>
      'Aby przeczytać tę historię i inne rozdziały, zaloguj się na swoje konto Codexu.';

  @override
  String get hikayeSayfasindaki => '👑 Na stronie z historią';

  @override
  String get epostaniziDogrulayin => 'Zweryfikuj swój adres e-mail';

  @override
  String get yanitAlinamadi => 'Nie otrzymano odpowiedzi.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Błąd udostępniania: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Zarządzaj ustawieniami subskrypcji';

  @override
  String bolumI1(Object i) {
    return 'Sekcja $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Nie udało się uruchomić silnika czatu. Spróbuj ponownie, zamykając i otwierając aplikację.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 Debugowanie ProfileCheckWrapper: dostawcaData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium zapewnia następujące korzyści w ramach miesięcznej subskrypcji:\\n\\n • Brak reklam\\n • 45 monet Codex co miesiąc\\n• Specjalna plakietka premium na Twoim profilu i w komentarzach\\n\\nSubskrypcją zarządza się poprzez Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'Zweryfikuj ponownie adres e-mail. Sprawdź sua caixa de entrada.';

  @override
  String get francais => 'francuski';

  @override
  String get yetersizCodexCoinBakiyesi => 'Niewystarczające saldo monet Codex.';

  @override
  String get bolumdekiDigerOkurlar => 'Inni Czytelnicy w Sekcji';

  @override
  String get kategorisiz => 'Bez kategorii';

  @override
  String get yasGruplari => 'GRUPY WIEKOWE';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Miesięczna opłata subskrypcyjna (moneta Codex):';

  @override
  String get isaret => 'znak';

  @override
  String get parazitFiltresi => 'Filtr szumów';

  @override
  String paragrafIndex1(int index) {
    return 'Akapit #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 Zrównoważony przepływ';

  @override
  String get okumaEkranindaBirMetin =>
      'Następnie na ekranie czytania wybierz fragment tekstu, naciskając go długo';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Możesz zapisać historię na swoim urządzeniu, klikając przycisk pobierania na stronie szczegółów historii. Pobrane historie można czytać bez połączenia z Internetem. Dostęp do wszystkich pobranych historii znajdziesz na karcie Biblioteka > Pobrane.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Śledź błąd transmisji: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Analizuję sytuację i próbuję zrozumieć dlaczego';

  @override
  String get ilkYorumuSenYaz => 'Bądź pierwszą osobą, która skomentuje! ✨';

  @override
  String get erisimi => 'dostęp';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Błąd sprawdzania stanu uwierzytelnienia: $e';
  }

  @override
  String get eBasin => 'Naciśnij .';

  @override
  String get kaydetVeUygula => 'ZAPISZ I ZASTOSUJ';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Komentarz';
  }

  @override
  String get biyografiHakkimda => 'Biografia / O mnie';

  @override
  String get kararlilikVeGuc => 'Determinacja i siła';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Wesprzyj historię na wczesnym etapie i zdobądź specjalne przywileje!';

  @override
  String get characteranalysis => 'Analiza charakteru';

  @override
  String get edebiEstetikYaziTipleri => 'Czcionki literackie i estetyczne';

  @override
  String paragraphsidxviews(Object idx) {
    return 'akapity.$idx.wyświetleń';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) Minuty / Użytkownik';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 Hiszpański (Español)';

  @override
  String get pasif => 'PASYWNE';

  @override
  String get studyodanCik => 'Opuścić studio?';

  @override
  String get hedefKitleyiSecin => 'Wybierz grupę docelową';

  @override
  String get yuzlesirimDogrudanKonusurum =>
      'Konfrontuję się, mówię bezpośrednio';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory (wynik $selectedCategory.length)';
  }

  @override
  String get takipEdiliyor => 'BYĆ ŚLEDZONYM';

  @override
  String get premiumAvantajlari => 'Korzyści premium';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Możesz od razu zacząć pisać dotykając zaznaczonych przez nas miejsc!';

  @override
  String get isminiSuAnGeri => 'Możesz teraz odzyskać swoje imię i nazwisko.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(lubi) Lubi';
  }

  @override
  String get henuzYeniBirAktivite => 'Nie ma jeszcze żadnych nowych działań.';

  @override
  String get str3544Yas => '35 - 44 lata';

  @override
  String get francais1 => '🇫🇷Francja';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Regularne publikowanie rozdziałów i odpowiadanie na komentarze czytelników zwiększa współczynnik odkrywania historii o 60%.';

  @override
  String get gecersizDugum => 'Nieprawidłowy węzeł!';

  @override
  String get okuyucuSayfasi => 'Strona Czytelnika';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Błąd czyszczenia pamięci podręcznej: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Zmień nazwę kategorii';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'Wyślij ponownie e-mail weryfikacyjny';

  @override
  String get authorispremium => 'autorIsPremium';

  @override
  String get llBeDirectedTo => 'zostanie przekierowany do sklepu z monetami.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Panel administracyjny jest dostępny tylko dla administratorów systemu. Nie masz uprawnień dostępu do tej strony.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Błąd podczas pobierania postów użytkownika: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 lat temu';
  }

  @override
  String get paragraphindex => 'akapitIndeks';

  @override
  String get yeniPaketEkle => 'Dodaj nowy pakiet';

  @override
  String get coin => 'Moneta';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Oglądaj i słuchaj najbardziej uderzających cytatów i zwiastunów audio historii w formacie szpul.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName opublikował nową historię: $authorName';
  }

  @override
  String get buycoins => 'kup Monety';

  @override
  String get henriFrancais => 'Henri (Francja)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Stacja zarządzania i kontroli systemu';

  @override
  String get hikayeBulunamadi => 'Nie znaleziono historii.';

  @override
  String get italyancaIt => 'Włoski (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Wskazówka dotycząca przychodów: Twój współczynnik konwersji wynosi $conversionRate.toStringAsFixed(1)%! Rozważ zmianę cen rozdziałów z 5 do 8 monet, aby zwiększyć dochód netto o prawie 60%.';
  }

  @override
  String get karakterAdiYazipEnter => 'Wpisz nazwę postaci i Enter';

  @override
  String get arapca => '🇸🇦 arabski (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Czy chcesz odblokować wszystkie rozdziały za monety $price? (20% zniżki!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Pracownia Pisania - Kodeks';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Nie można utworzyć hasła: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Moneta / rozdział';
  }

  @override
  String get bildirimlerCodex => 'Powiadomienia - Kodeks';

  @override
  String get okumaModuTercihi => 'PREFERENCJA TRYBU CZYTANIA';

  @override
  String get ilkBolumeTiklaVe =>
      'Kliknij pierwszy rozdział i zacznij opowiadać swoją historię.';

  @override
  String get istatistik => 'STATYSTYKI';

  @override
  String get suresiDoldu => 'WYGAŚŁ';

  @override
  String get epostaGonder => 'Wyślij e-mail';

  @override
  String get newProfileFrameUnlocked => 'Nowa ramka profilowa odblokowana!';

  @override
  String get coinMagazasiCodex => 'Sklep z monetami - Kodeks';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.długość dodana do kolekcji';
  }

  @override
  String get sistemDuyurusu => 'Ogłoszenie systemu';

  @override
  String get hikayeOzeti => 'STRESZCZENIE HISTORII';

  @override
  String get spirituel => 'duchowy';

  @override
  String get herAyHesabinizaOtomatik =>
      'Co miesiąc do Twojego konta automatycznie dodawanych jest 45 monet Codex Coins.';

  @override
  String get henuzCody => 'Jeszcze Cody';

  @override
  String get sagUstMenudekiCekmece => 'Z menu szuflady w prawym górnym menu';

  @override
  String get oGeceSokakLambalari =>
      'Tej nocy latarnie uliczne ani razu nie zgasły. Ale ciemność była ostrzejsza niż kiedykolwiek. Nie wiedziałam, co mnie czeka…';

  @override
  String get ingilizceEnglish => '🇬🇧 Angielski';

  @override
  String get goToProfileSettings1 =>
      'Przejdź do Profil > Ustawienia > Zarządzanie kontem, aby trwale usunąć swoje konto. Wymagana jest weryfikacja hasła. Tej czynności nie można cofnąć. Spowoduje ona trwałe usunięcie wszystkich Twoich historii, komentarzy i danych.';

  @override
  String get birDildeYazinTek =>
      'Napisz w jednym języku, a zostanie on automatycznie przetłumaczony na wszystkie języki za pomocą jednego kliknięcia.';

  @override
  String get yourPremiumMembershipIs =>
      'Twoje członkostwo premium jest aktywne!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTYKA] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Błąd wyboru zdjęcia profilowego: $e';
  }

  @override
  String get editorunSeckileri => 'Wybór redaktora';

  @override
  String get begeniOrani => 'Podobnie jak stawka';

  @override
  String get someChaptersInOriginal =>
      'Niektóre rozdziały w opowiadaniach z serii Original mogą być zablokowane. Możesz je odblokować wydając monety. Po dotknięciu zablokowanego rozdziału zostanie wyświetlona wymagana ilość monet. Jeśli tego nie zrobisz';

  @override
  String get kaderiniSec => 'WYBIERZ SWOJE PRZEZNACZENIE';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Błąd zapisu powiadomienia: $e';
  }

  @override
  String get yazarBulunamadi => 'Nie znaleziono autora.';

  @override
  String get diplomatikBirSekildeCozum => 'Znajdę rozwiązanie dyplomatycznie';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Błąd synchronizacji profilu użytkownika: $e';
  }

  @override
  String get hizliEmojiEkle => 'Dodaj szybkie emoji:';

  @override
  String get latestversion => 'najnowsza wersja';

  @override
  String get buKanalUygulamaIci => 'Ten kanał służy do alertów w aplikacji.';

  @override
  String get kilicDogrudanVeGuclu => 'Miecz — bezpośredni i potężny';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Błąd ładowania profilu użytkownika: $e';
  }

  @override
  String get suresiz => 'Na czas nieokreślony';

  @override
  String get duyurular => 'OGŁOSZENIA';

  @override
  String get bilinmeyenYazar => 'Nieznany autor';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Listy czytelnicze możesz tworzyć na stronie profilu lub w sekcji Eksploruj. Możesz przygotowywać listy tematyczne i udostępniać je innym użytkownikom (np.';

  @override
  String get gizliSehir => 'Sekretne Miasto';

  @override
  String get toUpdateYourUsername =>
      'aby zaktualizować swoją nazwę użytkownika, biografię, zdjęcie profilowe i zdjęcie na okładkę.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Moneta';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Przerażają Cię dziwne dźwięki dochodzące z drzew. Co zrobisz?';

  @override
  String get kesfetCodex => 'Odkryj - Kodeks';

  @override
  String get cevriliyor => 'Tłumaczenie...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Monety';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Cena ($currencySym)';
  }

  @override
  String get grossCoins => 'monety brutto';

  @override
  String get linkDeRedefinicoEnviado =>
      'Link do ponownego zdefiniowania enviado para e-mail. Zweryfikuj spam.';

  @override
  String get sevdikleriyleHuzurluBirYasamla => 'Spokojne życie z bliskimi';

  @override
  String get immersifKaydirma => 'Wciągająca zmiana';

  @override
  String get platformPayi30 => 'Udział w platformie (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.pierwsze pojawienie się: $l10n';
  }

  @override
  String get issizSahil => 'Opuszczony brzeg';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profil_pic_$currentUserId';
  }

  @override
  String get kagit => '📄Papier';

  @override
  String get ozetHizliAksiyon => 'Podsumowanie i szybkie działanie';

  @override
  String get profilEkraninizda => 'Na ekranie Twojego profilu';

  @override
  String get enCokBegeniAlan => 'NAJBARDZIEJ LUBIONY AUTOR';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Wiadomość zbiorcza';

  @override
  String get ask => '#miłość';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Zarządzaj - Kodeks';
  }

  @override
  String get silindi => ']!) (Usunięte)';

  @override
  String get etkilesim => 'INTERAKCJA';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Odkryj - Kodeks';
  }

  @override
  String get matchprofile => 'meczProfil';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Nie masz opublikowanej historii. Cody również niezależnie';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Za pomocą przycisku możesz zaprosić dowolnego autora.';

  @override
  String get platformOzeti => 'PODSUMOWANIE PLATFORMY';

  @override
  String get sessizOkumaOdasiSilent => 'Cicha Czytelnia (Cichy Salon)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Witam, jestem $characterName. To jest mój głos.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Możesz zmienić język aplikacji pomiędzy tureckim, angielskim lub innym obsługiwanym językiem w sekcji Profil > Ustawienia > Język.';

  @override
  String get kesifAkisi => 'Strumień odkrycia';

  @override
  String get str14GunlukOkumaGrafigi => 'Wykres czytania na 14 dni';

  @override
  String get marsGunlukleri => 'Kroniki Marsa';

  @override
  String get ruscaRu => 'Rosyjski (RU)';

  @override
  String get str2534Yas => '25 - 34 lata';

  @override
  String get sikSorulanSorular => 'Często zadawane pytania';

  @override
  String get sicakKumlarVeUcsuz =>
      'Ciepłe piaski i bezkresne morze... Na horyzoncie widać sylwetkę.';

  @override
  String get toplamOkunma => 'Całkowita liczba odczytów';

  @override
  String genderprofiledata(Object profileData) {
    return '- płeć=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Aby subskrybować autora, należy dokonać subskrypcji za pośrednictwem aplikacji mobilnej Codex.';

  @override
  String get tiktokKullaniciAdi => 'Nazwa użytkownika TikToka';

  @override
  String get kapali => 'Zamknięte';

  @override
  String get kapakResmiIcin169 =>
      'W przypadku obrazu na okładkę zaleca się wybranie obrazu o wysokiej rozdzielczości i proporcjach 16:9 (panoramiczny) (np. 1920x1080px).';

  @override
  String get emelKadin => 'Emel (Kobieta)';

  @override
  String get esyazar => 'Współautor';

  @override
  String get profilepic => 'profilZdj';

  @override
  String failedToUpdateUser(Object e) {
    return 'Nie udało się zaktualizować licznika użytkowników na ekranie CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'Na ekranie profilu dotknij';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Zalecenie dotyczące przesyłania strumieniowego: %$completionRate czytelników przeczytało książkę do końca. W pierwszych rozdziałach możesz zwiększyć współczynnik Cliffhanger (element ciekawostki).';
  }

  @override
  String get yeniEklenenler => 'Nowo dodane';

  @override
  String get insiraSeuEmailPara =>
      'Insira seu e-mail para receber um link de redefinição.';

  @override
  String get authorsCanConvertA =>
      'Autorzy mogą zamienić część przychodów z monet z zablokowanych rozdziałów na prawdziwe pieniądze. Na ekranie Portfela możesz zobaczyć swoje zarobki brutto, odliczenia podatkowe i zarobki netto. Po osiągnięciu minimalnego progu możesz złożyć wniosek o wypłatę.';

  @override
  String get enCokYorumAlan => 'AUTORZY Z NAJWIĘCEJ KOMENTARZY';

  @override
  String get abonelik => 'SUBSKRYPCJA';

  @override
  String get tekrarGonderSecondss => 'Wyślij ponownie (sekundy)';

  @override
  String get appleAppStoreGuvenli =>
      'Bezpieczna płatność w sklepie Apple App Store (StoreKit)';

  @override
  String get cince => '🇨🇳 chiński (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Gratulacje! Zostałeś oficjalnym aniołem inwestora $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'Zaloguj się, aby przeczytać';

  @override
  String get yayindanAl => 'Odzyskaj';

  @override
  String get oglu => 'syn';

  @override
  String get stratejikOyunlarOynarim => 'Gram w gry strategiczne';

  @override
  String tokenHatasiE(Object e) {
    return 'Błąd tokena: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Wybierz inny głos dla każdej postaci. Podczas czytania TTS dialogi będą automatycznie odczytywane za pomocą sparowanego głosu.';

  @override
  String get kizi => 'córka';

  @override
  String get hazirDegradeTemalari => 'Gotowe motywy gradientowe';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.długość akapitu';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Błąd działania biblioteki: $e';
  }

  @override
  String get ayarlarCodex => 'Ustawienia - Kodeks';

  @override
  String get eYukselterekNetGelirinizi =>
      'Zwiększ swój dochód netto o 60% poprzez zwiększenie';

  @override
  String get telifSecin => 'Wybierz prawa autorskie';

  @override
  String get anaKategori => 'Kategoria główna';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Przykład: 1 tydzień wcześniejszego dostępu do nowych odcinków, prawo do nadania postaci nazwy...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Błąd wypłaty kursu wymiany: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Błąd platformy (muzyka): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: przekroczono limit czasu inicjalizacji po 15 sekundach';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Skorzystaj z opcji. Zablokowanymi użytkownikami można zarządzać w Ustawieniach > Zablokowani użytkownicy.';

  @override
  String get okunmaOrani => 'Przeczytaj stawkę';

  @override
  String get brutKazanc => 'Zarobki brutto';

  @override
  String get amerikaBirlesikDevletleri => 'Stany Zjednoczone';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Możesz zmieniać swoją nazwę użytkownika co 2 tygodnie. Możesz odzyskać swoje stare imię i nazwisko w ciągu 2 tygodni.';

  @override
  String get cormorantGaramond => 'Kormoran Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Błąd usługi powiadamiania: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'E-mail zweryfikowany pomyślnie!';

  @override
  String get kufur2 => 'przeklinanie2';

  @override
  String get telifHakki => 'PRAWA AUTORSKIE';

  @override
  String get konumSehir => 'Lokalizacja/miasto';

  @override
  String get gorselYuklenemedi => 'Nie udało się załadować obrazu';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Żadne odcinki nie zostały jeszcze wydane ani nagrane';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: sprawdzenie wymagań nie powiodło się lub upłynął limit czasu: $e';
  }

  @override
  String get tartismalarCodex => 'Dyskusje - Kodeks';

  @override
  String get yazarlikAraclari => 'NARZĘDZIA DO PISANIA';

  @override
  String get kapi => 'drzwi';

  @override
  String get birArkadasinSeniHayal =>
      'Przyjaciel cię rozczarował. Cokolwiek robisz?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Napisz 2 różne zakończenia w zależności od wyboru czytelnika.';

  @override
  String get coinSales => 'Monety i sprzedaż';

  @override
  String get ucretsizEser => 'Darmowa praca';

  @override
  String hataOlustuE1(Object e) {
    return 'Wystąpił błąd: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Do zobaczenia później! 👋';

  @override
  String get iletisim => 'Kontakt';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Błąd przesyłania zdjęć: $e';
  }

  @override
  String get telifHakkiLisansi => 'Licencja praw autorskich';

  @override
  String get muzikBittiVeDurdu => 'Muzyka się skończyła i ustała.';

  @override
  String get altMenudeki => 'W podmenu';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Link zum Zurücksetzen do wiadomości e-mail. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Nieznany użytkownik';

  @override
  String get seninleEtkilesimeGecti => 'wchodził z tobą w interakcję';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'DATA: $formatDate(dane[';
  }

  @override
  String get str1317Yas => '13 - 17 lat';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Możesz dodać historię do swojej biblioteki, klikając przycisk. Twoja biblioteka składa się z dwóch części: Listy czytelniczej (historie, które zapisałeś) i Pobrane (historie, które pobrałeś do czytania offline).';

  @override
  String get paraCekmeTalepleri => 'Żądania wypłaty';

  @override
  String get silver1 => 'Srebro';

  @override
  String get basliksiz => 'BEZ TYTUŁU';

  @override
  String get enCokBegenilenler => 'NAJBARDZIEJ LUBIONE';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Błąd sklepu: $response.error';
  }

  @override
  String get tanitimlar => '🎬 Promocje';

  @override
  String get ortakYazarAraEkle => 'Wyszukaj i dodaj współautorów';

  @override
  String get yazarlikStudyosu => 'Pracownia Pisania';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Spróbuję rozwiązać tę sytuację dyplomatycznie.';

  @override
  String get ozelLinkBasligi => 'Niestandardowy tytuł linku';

  @override
  String get okuyucuReaksiyonlariDuygu => 'REAKCJE CZYTELNIKA (EMOCJE)';

  @override
  String profileInitErrorE(Object e) {
    return 'Błąd inicjowania profilu: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Nie udało się zakończyć procesu sponsorowania. Może brakować środków.';

  @override
  String get hikayeyiYayinla => 'Opublikuj historię';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Błąd zatrzymania: $e';
  }

  @override
  String get yazarTavsiyesi => 'Rekomendacja autora';

  @override
  String get henuzBirOrtakYazar => 'Nie dodano jeszcze żadnych współautorów.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Subskrypcją zarządza się poprzez App Store. Zostanie automatycznie odnowiona, chyba że zostanie anulowana co najmniej 24 godziny przed datą wygaśnięcia.';

  @override
  String get maraton => 'maraton';

  @override
  String get characterdescription => 'charakterOpis';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Czy postać powinna wejść do starego zamku, czy uciec do lasu?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Rozpocznij rozmowę wysyłając pierwszą wiadomość!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Wciągające kryminały i thrillery przed snem';

  @override
  String get yayinlananHikayeler => 'Opublikowane historie';

  @override
  String get newprofileimage => 'nowyObrazProfilu';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Krok $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Skorzystaj z opcji. Twój cytat zostanie stworzony jako stylowa grafika z okładką artykułu i możesz udostępnić go w mediach społecznościowych.';

  @override
  String get cokDilliDuyuruSistemi => 'Wielojęzyczny system ogłoszeń';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Przenieś swoje wrażenia z czytania na wyższy poziom';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Historia • $stories(obserwujący) Obserwujący';
  }

  @override
  String get hizliAtlanan => '⚡ Szybkie pominięcie';

  @override
  String get profilCodex => 'Profil - Kodeks';

  @override
  String get estetikOkumaTemalariPastel =>
      'Estetyczne motywy do czytania i tryby pastelowe';

  @override
  String usernameprofiledata(Object profileData) {
    return '- nazwa użytkownika=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Ustawienia cen pracy';

  @override
  String get askinBinbirTonu => 'Tysiąc odcieni miłości';

  @override
  String get fransizcaFr => 'francuski (FR)';

  @override
  String get kaldir => 'Usuń';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Prezentacja: $lang / 5';
  }

  @override
  String get premiumprovider => 'dostawca premium';

  @override
  String get secenekA => 'Opcja A';

  @override
  String get incele => 'Recenzja';

  @override
  String get enviamosUmLinkDe =>
      'Wyślij link do weryfikacji na e-mail. Zweryfikuj sua caixa de entrada (e pasta de spam) i klikę bez linku.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Dyskusje to obszar forum, na którym członkowie społeczności mogą publikować posty na tematy lub tematy ogólne. Możesz tworzyć posty, komentować, lajkować i przyłączać się do postów innych osób.';

  @override
  String get haftaninEnIyileri => 'NAJLEPSZE TYGODNIA';

  @override
  String get acikTema => 'Otwórz motyw';

  @override
  String get turkiye => 'Turcja';

  @override
  String get sesli => 'GŁOŚNO';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Myślałeś, że jesteś w pułapce, ale znalazłeś się w zaawansowanym podziemnym mieście...';

  @override
  String get ispremiumonly => 'jestTylko Premium';

  @override
  String get enAktifAksam => 'Najbardziej aktywny: wieczór';

  @override
  String get gezinmekIcinYonTuslari =>
      'Klawisze strzałek / Spacja do nawigacji';

  @override
  String get narrationBasariylaYuklendi =>
      'Narracja została pomyślnie przesłana!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'profile_użytkownika/$currentUserId_$currentUserId_.now().milisekundySinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Błąd wyboru obrazu: $e';
  }

  @override
  String get topluSistemMesaji1 => 'ZBIORCZY WIADOMOŚĆ SYSTEMOWA';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'akapity.$lastActiveParagraph.odpady';
  }

  @override
  String get zamanyolculugu => 'Podróż w czasie';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Błąd słuchania konfiguracji: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Dodano znacznik: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTYKA] ProfileCheckWrapper -> Powrót rusztowania załadunkowego';

  @override
  String get kullaniciDilDagilimi => '🌐 DYSTRYBUCJA JĘZYKÓW UŻYTKOWNIKA';

  @override
  String get hikayeninBirSonrakiBolumunde => 'Co dzieje się dalej w historii?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Możesz dołączyć do autorskiego systemu subskrypcji i przesłać swoją aplikację, aby uzyskać wsparcie od swoich czytelników. Twoje zgłoszenie zostanie sprawdzone przez administratorów.';

  @override
  String get bagimsizCody => 'Niezależny Cody';

  @override
  String konumHatasiE(Object e) {
    return 'Błąd lokalizacji: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Nie ma jeszcze opublikowanej sekcji dotyczącej mapy cieplnej.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Link do resetowania hasła został wysłany na e-mail. Sprawdź swoją skrzynkę odbiorczą i folder spamu.';

  @override
  String get yazmayaDevamEtmekIcin => 'Kliknij, aby kontynuować pisanie';

  @override
  String get yorumunuBegendi => 'spodobał mi się twój komentarz.';

  @override
  String get studyoAraclari => 'Narzędzia studyjne';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Nadchodzi ciemność, musisz być przygotowany.';

  @override
  String get turkce => '🇹🇷 Turecki';

  @override
  String get yeniKoleksiyonOlustur => 'Utwórz nową kolekcję';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Gratulacje! Znalazłeś zagubiony skarb głęboko w lesie i zostałeś bogaty.';

  @override
  String get yazarAbonesi => 'AUTOR SUBSKRYBENT';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Przejdź do strony profilu użytkownika, którego chcesz zablokować, i z menu';

  @override
  String get ozelLinkUrl => 'Niestandardowy adres URL łącza';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Błąd sprawdzania biblioteki: $e';
  }

  @override
  String get str1Bolum1 => 'Część 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Nie udało się zainicjować Firebase — pomijanie uwierzytelniania';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] zacytował Twój post: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun =>
      'Pośredniku — niech wszyscy będą szczęśliwi';

  @override
  String get turkceAhmetemel => 'Turecki (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Warunki korzystania z Kodeksu i wytyczne dla społeczności.';

  @override
  String get coinGelir => 'Moneta i dochód';

  @override
  String get devamEtmekIcinRecord => 'Nagraj\\aby kontynuować.';

  @override
  String get hazirlaniyor => 'Przygotowanie...';

  @override
  String get moderasyonBasvuru => 'MODERACJA I ZASTOSOWANIE';

  @override
  String get codexAiLetsYou =>
      'Codex AI pozwala rozmawiać z postaciami z opowieści za pomocą sztucznej inteligencji. Model AI (Codex AI 2B) działa całkowicie na Twoim urządzeniu, nie wymaga internetu, a Twoje dane nigdy nie opuszczają telefonu. Uzyskaj dostęp do czatu postaci ze strony szczegółów historii.';

  @override
  String get iniKesfet => 'Odkryj';

  @override
  String get platformIstatistikleri => 'Statystyki platformy';

  @override
  String get charactername => 'Imię postaci';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Trwale usuń swoje konto. Tej akcji nie można cofnąć.';

  @override
  String get sadeceAbonelerIcin => 'Tylko dla subskrybentów';

  @override
  String get buyuBilgiGuctur => 'Magia — wiedza to potęga';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Niektóre rozdziały historii z serii Original mogą być zablokowane. Możesz otworzyć te sekcje, wydając monety. Po kliknięciu zablokowanej sekcji wyświetli się wymagana ilość monet. Jeśli nie masz wystarczających środków, odwiedź Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Zainteresowania i gatunki';

  @override
  String get ozelAbonelikSistemiIle =>
      'Zacznij zarabiać dzięki specjalnemu systemowi subskrypcji.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Utworzono za pomocą Codexu';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Łącznie $sortedEntries.length Inny język';
  }

  @override
  String get firstappearance => 'pierwszy wygląd';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Inspirowanie tłumów';

  @override
  String get toplamOkunma1 => 'CAŁKOWITA CZYTANIE';

  @override
  String get secenekEklenmemisYolKesik => 'Nie dodano opcji (ślepy zaułek)';

  @override
  String get oGeceSokakLambalari1 =>
      'Tej nocy latarnie uliczne ani razu nie zgasły. Ale ciemność była ostrzejsza niż kiedykolwiek.';

  @override
  String get ask1 => 'miłość';

  @override
  String get hikayenizeCarpiciBirIsim =>
      'Nadaj swojej historii efektowną nazwę';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'SPECJALNA WIADOMOŚĆ DLA $userName';
  }

  @override
  String get henuzBirBolumYok => 'Nie ma jeszcze rozdziałów';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabski';
  }

  @override
  String get mesajlarCodex => 'Wiadomości - Kodeks';

  @override
  String get kullaniciAdiHandle => 'Nazwa użytkownika (@uchwyt)';

  @override
  String get appStoreUzerinden => 'za pośrednictwem App Store';

  @override
  String get anaKarakterler => 'GŁÓWNE CHARAKTERY';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!. Moneta kosztowa';
  }

  @override
  String get baslik => 'TYTUŁ *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Autor napisze kolejny rozdział według opcji, która zdobędzie najwięcej głosów! ($poll.totalOddane głosy)';
  }

  @override
  String get efektlerUygulaniyor => 'Efekty są stosowane...';

  @override
  String get muzikManuelOlarakDurduruldu =>
      'Muzyka została zatrzymana ręcznie.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Napisz krótki opis, który przyciągnie czytelników. To jest tekst prezentujący Twoją historię...';

  @override
  String get hikayeTaslagaAlindi => 'Historia napisana';

  @override
  String hataEmessage(Object e) {
    return 'Błąd: $e.wiadomość';
  }

  @override
  String get motorBaslatilamadi => '(Nie udało się uruchomić silnika)';

  @override
  String get icgudumeGuvenirim => 'Ufam swojemu instynktowi';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Odblokuj za pomocą monety $coinCost';
  }

  @override
  String get kahramaninZihninden => 'Z UMYSŁU BOHATERA';

  @override
  String get enCokOkunanlar => 'NAJCZĘŚCIEJ CZYTANE';

  @override
  String get birKullanici => 'użytkownik';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Tak! Jako autor możesz dodawać notatki głosowe do swoich rozdziałów. Czytelnicy mogą odsłuchać notatkę głosową autora podczas czytania rozdziału. Ta cecha wzmacnia więź czytelnik-pisarz.';

  @override
  String get fransizcaFrancais => '🇫🇷 francuski (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Błąd ładowania konfiguracji: $e';
  }

  @override
  String get populerYazarlar => 'Popularni autorzy';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Pisz nowe opowiadania, twórz rozdziały i powiększaj grono czytelników.';

  @override
  String yorumHatasiE(Object e) {
    return 'Błąd komentarza: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Namiętne miłości, niezapomniane spotkania i intensywne emocje';

  @override
  String get premiumOnly => 'Tylko premium';

  @override
  String get seniEnIyiTanimlayan => 'Która cecha najlepiej Cię definiuje?';

  @override
  String get uyeliginizAktif => 'Twoje członkostwo jest aktywne';

  @override
  String get cografiKonum => 'POŁOŻENIE GEOGRAFICZNE';

  @override
  String get kararNoktasi => 'PUNKT DECYZJI';

  @override
  String get example1WeekEarly =>
      'Przykład: 1-tygodniowy wcześniejszy dostęp do rozdziałów, prawa do nadawania nazw postaciom...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Użyj lewego panelu, aby rozpocząć wysyłanie wiadomości lub otworzyć nową rozmowę.';

  @override
  String get editorunVitrini => 'PREZENTACJA REDAKCJI';

  @override
  String get paylastiginBirSeyiBegendi =>
      'spodobało Ci się coś, co udostępniłeś';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Nie możesz wchodzić w interakcję z tym użytkownikiem.';

  @override
  String get str0Coin => '] ?? 0 MONETY';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count użytkowników (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'wezwać pomoc';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Magiczne królestwa, smoki i legendarne podróże';

  @override
  String get bolumBitirmeOrani => 'Wskaźnik ukończenia wydziału';

  @override
  String get yetersiz => 'NIEWYSTARCZAJĄCE';

  @override
  String get alintiBegeni => 'Cytuj/polub';

  @override
  String get sonAktiviteler => 'NAJNOWSZE DZIAŁANIA';

  @override
  String get codexOrijinal => 'KODEKS ORYGINALNY';

  @override
  String get ingiltere => 'anglia';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Zwiększ swoją wiarygodność, zdobywając odznakę zweryfikowanego autora.';

  @override
  String get gunlukOkuma => 'Codzienne czytanie';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Wysyłaj angażujące powiadomienia za pomocą emotikonów, aby przyciągnąć użytkowników do aplikacji.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Dodaj ankietę na końcu sekcji, w której czytelnicy mogą głosować.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Błąd wyodrębniania tekstu: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Błąd wyjściowy: $e';
  }

  @override
  String get yasDagilimi => '🎂 ROZKŁAD WIEKU';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Wskazówka dotycząca dochodu: Twój współczynnik konwersji wynosi $conversionRate.toStringAsFixed(1)%! Koszt monety za odcinek: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Sprawdzenie statusu premium nie powiodło się: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 ROZKŁAD PŁCI';

  @override
  String get birKullanici1 => 'Użytkownik';

  @override
  String get henuzBirMesajlasmaGecmisi => 'Nie ma jeszcze historii wiadomości.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'Błąd odbiornika FCM: $e';
  }

  @override
  String get normalBolumUcreti => 'Normalna opłata za sekcję';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Opis historii nie został jeszcze dodany.';

  @override
  String get sesNetlestirme => 'Wyjaśnienie głosu';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Błąd wyboru obrazu na okładce: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.długość Dodaj do kolekcji';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.nazwa.prezentu Wysłano!';
  }

  @override
  String get seviyeAtladin => 'Awansowałeś! 🎉';

  @override
  String get birGruptaHangiRolu => 'Jaką rolę pełnisz w grupie?';

  @override
  String get finansMagaza => 'FINANSE I SKLEP';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Możesz przełączać się między trybem nocnym a trybem dziennym za pomocą przełącznika motywu z menu szuflady w prawym górnym rogu.';

  @override
  String get enCokTakipciliYazarlar => 'NAJCZĘŚCIEJ OBSERWOWANI AUTORZY';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(kontekst)!.akapit $AppLocalizations! + 1 - $AppLocalizations.of(kontekst)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Podarował swoją część!';

  @override
  String get firtinaHerSeyiYok =>
      'Burza zniszczyła wszystko. Jesteś teraz nowym władcą tej wyspy...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Przeczytaj tę wspaniałą interaktywną historię w aplikacji Codex: $storyTitle';
  }

  @override
  String get akisKayip => 'Przepływ i strata';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Błąd pobierania trendu: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'Nie dodano jeszcze żadnej biografii.';

  @override
  String get coinprice => 'cena monety';

  @override
  String get sonYildizGemisi => 'Ostatni statek kosmiczny';

  @override
  String get iyiBirBaslikVe =>
      'Dobry tytuł i streszczenie przyciągają czytelnika o 60% bardziej. Pisz krótko i angażująco.';

  @override
  String get profileimg => 'profilImg';

  @override
  String get ozgurluk => 'wolność';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Jeśli opuścisz rejestrację, Twoja rejestracja zostanie usunięta. Czy jesteś pewien?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Na Twoim profilu i w komentarzach pojawi się specjalna odznaka premium.';

  @override
  String get isvicre => 'Szwajcaria';

  @override
  String bolumDocid(Object doc) {
    return 'Sekcja $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'NAJBARDZIEJ KOMENTOWANE';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Pierwsze kroki życia na czerwonej planecie.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Błąd tworzenia czatu: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Nie ma jeszcze szczegółowej kroniki ani wyjaśnień na temat tego regionu.';

  @override
  String get yukle => 'Prześlij';

  @override
  String get efsaneOlarakHatirlananBir =>
      'Z bohaterem zapamiętanym jako legenda';

  @override
  String get hataOlustu1 => 'Wystąpił błąd:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Możesz zacząć od zera lub skonfigurować swoją historię w ciągu kilku sekund, korzystając z naszego gotowego szablonu.';

  @override
  String get girisYapKayitOl => 'Zaloguj się / Zarejestruj się';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Wiadomość odebrana na pierwszym planie: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Zmień nazwę pokoju';

  @override
  String get onemliBilgilendirme => '⚠️ WAŻNA INFORMACJA';

  @override
  String get isimsizDugum => 'Węzeł bez tytułu';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 miesięcy temu';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Zaktualizuj bezpiecznie hasło do swojego konta.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Nie masz jeszcze żadnej historii czytania.\\nZacznij czytać historię!';

  @override
  String bolumI11(Object i) {
    return 'Sekcja $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'RYZYKOWY PUNKT OPUSZCZENIA';

  @override
  String get gizliGucSessizceHallederim =>
      'Ukryta moc – radzę sobie z nią po cichu';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Kiedy otworzyłeś oczy, znalazłeś się na nieznanej wyspie. Przed Tobą dwie ścieżki...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Witamy, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Błąd logowania Google: $e';
  }

  @override
  String get cikVeSil => 'Zakończ i usuń';

  @override
  String get codexIkiAnaHikaye =>
      'Codex oferuje dwa główne formaty historii:\\n\\n • Normalna historia: pisanie rozdziałów w tradycyjnym stylu książkowym.\\n • Historia na czacie: opowiadanie historii w formacie wiadomości (dialog w stylu WhatsApp).\\n\\nMożesz dodawać, edytować i publikować rozdziały w obu formatach.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Miesięczna subskrypcja Codex Premium zapewnia:\\n\\n • Brak reklam\\n • 45 monet Codex co miesiąc\\n• Ekskluzywną plakietkę premium na Twoim profilu i w komentarzach\\n\\nSubskrypcją zarządza się przez Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Nazwa użytkownika Twittera/X';

  @override
  String get bolumSayisi => 'Liczba odcinków';

  @override
  String get kitaplikta => 'w bibliotece';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Wymień 2 różne decyzje, które czytelnik może podjąć.';

  @override
  String get yazarOnaylariMaviTik => 'Zatwierdzenie autora (niebieski haczyk)';

  @override
  String get yayinlananHikaye => 'OPUBLIKOWANA HISTORIA';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Kliknij powyżej, aby wyświetlić specjalne ogłoszenie użytkownikom otwierającym aplikację.';

  @override
  String get yayinlaniyor => 'Publikowanie...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price Moneta/miesiąc';
  }

  @override
  String get farkliHesaplaGirisYap =>
      'Zaloguj się/Wyloguj przy użyciu innego konta';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Ta wiadomość zostanie wysłana do wszystkich użytkowników platformy bez wyjątku. Proszę używać ostrożnie.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Czas ucieka. Czy znajdziemy prawdę?';

  @override
  String get yazarStudyosu1 => 'STUDIO PISARZA';

  @override
  String get secki => 'WYBÓR';

  @override
  String get danismanPlanYaparim => 'Konsultant — robię plany';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Kiedy stanąłem na krańcu wszechświata, nie było już na co patrzeć wstecz. Tylko szept i lśniące wspomnienie.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Błąd przesyłania notatki głosowej: $e';
  }

  @override
  String get herTurluSoruVe => 'W przypadku jakichkolwiek pytań i sugestii';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Lekki deszcz i rytm lofi zsynchronizowany z czytelnikami w cichym pokoju';

  @override
  String get profilCodex1 => '- Profil - Kodeks';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Błąd odtwarzania muzyki: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Kliknij ikonę komentarza u dołu ekranu czytania, aby napisać komentarz na temat rozdziału. Możesz także wybrać akapit, aby umieścić komentarz bezpośrednio w tej konkretnej sekcji.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Wczoraj $DateFormat.Hm().format(data)';
  }

  @override
  String get gozDinlendirmeMaviIsik =>
      '👁 Podpórka pod oczy (filtr światła niebieskiego)';

  @override
  String get podcastTarzi => 'styl podcastu';

  @override
  String get tumHikayeler => 'Wszystkie historie';

  @override
  String get baslangic => 'Zacznij';

  @override
  String get kararAnketiEkle => 'Dodaj ankietę decyzyjną';

  @override
  String get buttonInTheBottom =>
      'przycisk w dolnym menu, aby utworzyć nową historię. Dodaj tytuł, zdjęcie na okładkę, kategorię, tagi i informacje o postaci. Następnie wybierz pomiędzy';

  @override
  String get dileGoreBildirimGonder => 'WYŚLIJ POWIADOMIENIE WEDŁUG JĘZYKA';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Kliknij artykuł na stronie głównej lub w sekcji Eksploruj. Na stronie szczegółów historii';

  @override
  String get oGeceSokakLambalari2 =>
      'Tej nocy latarnie uliczne ani razu nie zgasły. Ale ciemność była ostrzejsza niż kiedykolwiek...';

  @override
  String get interaktif => 'interaktywne';

  @override
  String get codexYazari => 'Autor Kodeksu';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Błąd podczas odczytu przesunięć (sprawdź zasady): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Subskrybując tego autora, uzyskasz dostęp do ekskluzywnych odcinków, treści zza kulis i przywilejów społeczności autorów.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inGodziny temu';
  }

  @override
  String get comez => 'nowicjusz';

  @override
  String get introduceTuCorreoPara =>
      'Przedstaw tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'Powiadomienie według języka';

  @override
  String get topluAlimdaBolumUcreti => 'Opłata sekcji za zakup zbiorczy';

  @override
  String get fotograf => 'zdjęcie';

  @override
  String get donusumOrani => 'Współczynnik konwersji';

  @override
  String get kategoriSecin => 'Wybierz kategorię';

  @override
  String get netGelirYazaraKalan => 'Dochód netto (pozostała część dla autora)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'W rozdziałach z narracją dźwiękową otwiera się odtwarzacz audio premium. Oferuje funkcje takie jak śledzenie tekstu w stylu karaoke, korektor, tworzenie zakładek, kontrola prędkości, wyłącznik czasowy i pobieranie.';

  @override
  String get geceOkumalari => 'Nocne Czytania';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'Na Twoim profilu i w komentarzach pojawi się ekskluzywna odznaka.';

  @override
  String get profileimageurl => 'profilImageUrl';

  @override
  String get thisStoryIsFree =>
      'Ta historia jest bezpłatna. Zmień opcje cenowe w ustawieniach, aby zacząć zarabiać monety.';

  @override
  String get kullaniciDuzeltildi => '] poprawione przez użytkownika.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Wszystko tutaj jest zupełnie inne, niż się wydaje...';

  @override
  String get genelBakis => 'PRZEGLĄD';

  @override
  String countKisi(int count) {
    return '$count ludzie';
  }

  @override
  String hataE1(Object e) {
    return 'Błąd: $e';
  }

  @override
  String get secenekB => 'Opcja B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:powiedział|spytał|krzyknął|szepnął|powiedział)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] KODEKS MONETA';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins to wirtualna waluta w aplikacji. Możesz je zdobyć poprzez:\\n\\n • Codzienne logowanie\\n • Czytanie historii\\n • Opuszczenie gry\\n • Zdobywanie odznak za osiągnięcia\\n • Wysokie miejsce w tabeli liderów\\n\\nMożesz także kupować monety w sklepie z monetami za pośrednictwem Google Play.';

  @override
  String get yonetDuzenle => 'Zarządzaj i edytuj';

  @override
  String get sonSoruSeninHikyen =>
      'Ostatnie pytanie: Jak powinna zakończyć się Twoja historia?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Możesz rozpocząć czytanie naciskając przycisk. Na ekranie czytania możesz zmienić rozmiar tekstu, czcionkę, odstępy między wierszami i motyw czytania (jasny, ciemny, sepia, papier).';

  @override
  String get tamamlandi1 => 'ukończone';

  @override
  String get takipciler => 'zwolenników';

  @override
  String get dugum => 'Węzeł';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Dołącz do nas, aby napisać własną historię, porozmawiać ze społecznością i nie tylko.';

  @override
  String get premiumEserinizBulunmuyor => 'Nie masz pracy premium';

  @override
  String get huzun => '#smutek';

  @override
  String get buyukSavaslarVeZaferler => 'Wspaniałe bitwy i zwycięstwa';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTYKA] ProfileCheckWrapper -> Zwracanie CompleteProfileScreen';

  @override
  String get takipEt => 'ŚLEDŹ';

  @override
  String get noPremiumStoriesYet => 'Nie ma jeszcze żadnych historii premium';

  @override
  String get turkceTr => 'turecki (TR)';

  @override
  String get islemler => 'Transakcje';

  @override
  String get dengeliOkuma => 'ZRÓWNOWAŻONE CZYTANIE';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Cienie przeszłości podążają za nami...';

  @override
  String get ortKalmaSuresi => 'Śr. Długość pobytu';

  @override
  String get kufur1 => 'przeklinanie 1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Sekcja: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Pomóż temu autorowi tworzyć lepsze historie i tworzyć nowe światy, wspierając go! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Połącz swoją historię z opublikowaną historią.';

  @override
  String get aktifKullanicilarGorecek => 'Aktywny (użytkownicy zobaczą)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders czytamy w tej sekcji';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Odkryj - Kodeks';
  }

  @override
  String get butonunaTiklayin => 'Kliknij przycisk.';

  @override
  String get sanaAnlatmamGerekenBuyuk => 'Mam dla Was wielką tajemnicę... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount osób czyta obecnie razem z Tobą tę historię';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Dyskusje - Kodeks';
  }

  @override
  String get channelNameOnProfile => 'Nazwa kanału w profilu';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Początkowy błąd komunikatu: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'AKTYWNE GODZINY CZYTANIA W DNIU';

  @override
  String get profilimCodex => 'Mój profil — Kodeks';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Klikając , możesz zobaczyć wszystkie przeczytane historie, ostatni przerwany odcinek i czas czytania.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTYKA] ProfileCheckWrapper -> Powrót do ekranu głównego!';

  @override
  String get bunuOkuyanlarSunuDa => 'Osoby, które to czytają, czytają także to';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Zarządzaj ogłoszeniami wyświetlanymi, gdy użytkownicy otwierają aplikację lub witrynę internetową, ich czasem trwania oraz współczynnikiem wyświetleń/kliknięć.';

  @override
  String get banaGercektenGuveniyorMusun => 'Czy naprawdę mi ufasz?';

  @override
  String get yazaski => 'Letnia Miłość';

  @override
  String get kagit1 => 'papier';

  @override
  String get chaptersWithAudioNarration =>
      'Rozdziały z narracją dźwiękową otwierają wysokiej jakości odtwarzacz audio ze śledzeniem tekstu w stylu karaoke, korektorem, dodawaniem zakładek, kontrolą prędkości, wyłącznikiem czasowym i opcjami pobierania.';

  @override
  String get isimsizEser => 'Praca bez tytułu';

  @override
  String get henuzHikayeBulunamadi => 'Nie znaleziono jeszcze żadnych historii';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Eksploruj - Kodeks';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Dźwięk, który słyszysz, gdy zamykasz oczy, jest w rzeczywistości cichym krzykiem przeszłości.';

  @override
  String get kullaniciYok => 'Brak użytkowników!';

  @override
  String get str1824Yas => '18 - 24 lata';

  @override
  String get yorumOrani => 'Wskaźnik komentarzy';

  @override
  String get isimsizKitap => 'Książka bez tytułu';

  @override
  String get muzikJustaudioIleBaslatildi => 'Muzyka zaczęła się od just_audio.';

  @override
  String get terkNoktasi => '🔴Punkt porzucenia';

  @override
  String get italya => 'Włochy';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Monety';
  }

  @override
  String get sistemYapilandirma => 'SYSTEM I KONFIGURACJA';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinuty minut temu';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'Co robisz w wolnym czasie?';

  @override
  String get ara => 'Szukaj...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours temu';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Monety';
  }

  @override
  String get acilisPopupDuyurulari => 'Otwieranie wyskakujących ogłoszeń';

  @override
  String get zorBirKararVermek =>
      'Musisz podjąć trudną decyzję. Cokolwiek robisz?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] spodobało mi się coś, co udostępniłeś.';

  @override
  String get profilepicurl => 'profilPicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'Pozwól mu otworzyć sekretne drzwi w zamku';

  @override
  String get sistemMesaji => 'Komunikat systemowy';

  @override
  String get codex => 'Kodeks ✨';

  @override
  String get hedefDil => 'Język docelowy';

  @override
  String get ozet => 'PODSUMOWANIE';

  @override
  String get satislar => 'SPRZEDAŻ';

  @override
  String get odemeler => 'PŁATNOŚCI';

  @override
  String get magaza => 'SKLEP';

  @override
  String get belirtmekIstemiyorum => 'Wolę nie mówić';

  @override
  String get sohbetEt => 'Czat';

  @override
  String get begeni => 'Jak';

  @override
  String get yeniYanit => 'Nowa odpowiedź';

  @override
  String get konumIzniReddedildi => 'Odmowa pozwolenia na lokalizację';

  @override
  String get harikaBirHikayeYaz => 'Napisz świetną historię!';

  @override
  String get paylas => 'Udostępnij';

  @override
  String get yolunSonuBelirsiz => 'Koniec tej ścieżki jest niepewny...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Zarabianie, zakupy i obowiązki';

  @override
  String get codexWrapped1 => 'Kodeks zapakowany';

  @override
  String get memberAddedSuccessfully => 'Członek został dodany pomyślnie!';

  @override
  String get addMember => 'Dodaj członka';

  @override
  String get searchByUsername => 'Wyszukaj według nazwy użytkownika...';

  @override
  String get shareChannel => 'Udostępnij kanał';

  @override
  String get addMembers1 => 'Dodaj członków';

  @override
  String get editChannel1 => 'Edytuj kanał';

  @override
  String get deleteChannel => 'Usuń kanał';

  @override
  String get thisActionCannotBeUndone => 'Tej akcji nie można cofnąć';

  @override
  String get deleteChannel1 => 'Usunąć kanał?';

  @override
  String get leaveChannel => 'Opuść kanał';

  @override
  String get youWillNoLongerReceiveMessages =>
      'Nie będziesz już otrzymywać wiadomości';

  @override
  String get leaveChannel1 => 'Opuścić kanał?';

  @override
  String get inviteOthersToJoin => 'Zaproś innych do przyłączenia się';

  @override
  String get channelId => 'Identyfikator kanału';

  @override
  String get channelIdCopiedToClipboard =>
      'Identyfikator kanału skopiowany do schowka';

  @override
  String get channelOwner => 'WŁAŚCICIEL KANAŁU';

  @override
  String get roomManagement => 'ZARZĄDZANIE POKOJĄ';

  @override
  String get changePassword1 => 'Zmień hasło';

  @override
  String get detayPaneli => 'Panel szczegółów';

  @override
  String get dilLanguage => 'Język';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'System naprawczy';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Napisz uderzające zdanie lub cytat, aby przyciągnąć czytelników.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Możesz dodać krótki podtytuł lub kontekst.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Prześlij niestandardowe zdjęcie tła lub dostosuj gradienty kolorów.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'Nadaj swojej historii efektowną nazwę';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Posiadam prawa autorskie do tej historii.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Ta historia zawiera treści dla dorosłych.';

  @override
  String get codexOriginals1 => 'Oryginały Kodeksu';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Najczęściej czytane i omawiane historie przez społeczność';

  @override
  String get enCokOkunan10Hikaye => '10 najczęściej czytanych historii';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Magia, przygoda, szkoła i wciągające wszechświaty';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Wysoko oceniane, ukryte klejnoty czekające na odkrycie';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Zarządzaj bezpieczeństwem swojego konta i preferencjami użytkownika.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Zarabiaj na swoich pracach, podnieś swój status autora i dołącz do wydarzeń.';

  @override
  String get toplulukEtkinlikler => 'Społeczność i wydarzenia';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Regulamin platformy, warunki korzystania i polityka prywatności.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Uzyskaj dostęp do narzędzi do zarządzania systemem, moderacji, finansów i prezentacji.';

  @override
  String get kutuphane => 'Biblioteka';

  @override
  String get romanVeyaOykuKurgusuOlusturun =>
      'Stwórz powieść lub opowiadanie fabularne';

  @override
  String get bolumHediyesi => '🎁Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Ten kanał służy do alertów w aplikacji.';

  @override
  String get codexPremium1 => 'Kodeks Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Wysyła powiadomienia emoji na podstawie języka urządzenia.';

  @override
  String get addPeopleToRoom => 'Dodaj osoby do pokoju';

  @override
  String get searchMembers1 => 'Wyszukaj członków';

  @override
  String get noAccessibleMembersFound => 'Nie znaleziono dostępnych członków.';

  @override
  String get roomName => 'Nazwa pokoju';

  @override
  String get categoryName => 'Nazwa kategorii';

  @override
  String get voiceRoomFree => 'Pokój głosowy (bezpłatny)';

  @override
  String get imageUrlOptional => 'Adres URL obrazu (opcjonalnie)';

  @override
  String get perdePitch => 'Skok';

  @override
  String get syncStats => 'Synchronizuj statystyki';

  @override
  String get shareToChannel => 'Udostępnij na kanale';

  @override
  String commentCountYorum(int count) {
    return '$count Komentarze';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Historie • $stories Obserwujący';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Utworzono za pomocą Codexu';
  }

  @override
  String priceCoinAy(String price) {
    return '$price Monety/miesiąc';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '${minutes}min';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Słowa';
  }

  @override
  String durumStatus(String status) {
    return 'STATUS: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'ROZMIAR LOGO: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'DATA: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Wpisz tag i naciśnij Enter';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Wpisz nazwę postaci i naciśnij Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Ekskluzywna seria, którą możesz przeczytać tylko w Kodeksie';

  @override
  String codexWrappedYear(String year) {
    return 'Kodeks opakowany $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 Kodeks opakowany $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'Znacznik $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'Jestem $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ System naprawiony: $result';
  }

  @override
  String get varsayilan => 'DOMYŚLNY';

  @override
  String get ornBolum4tenDiyalog => 'Np. niezapomniany dialog z rozdziału 4...';

  @override
  String get profilFotografiSubtitle =>
      'Okrągły awatar, który będzie pojawiał się w Twoich relacjach i komentarzach.';

  @override
  String get kapakFotografiSubtitle =>
      'Szeroki obraz wyświetlany na górze Twojego profilu. Zalecane: 1500 x 500 pikseli';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName podarował Ci rozdział „$senderName”!';
  }

  @override
  String get birOkur => 'Czytelnik';

  @override
  String get codysStudyo => 'STUDIO CODY\'EGO';

  @override
  String get yeniCodysTeaserOlustur => 'Utwórz nowy zwiastun Cody\'ego';

  @override
  String get codysYayinla => 'Opublikuj Cody\'ego';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Opublikuj zwiastun Cody’ego w Explore';

  @override
  String get hikayeBaglantisiIstegeBagli =>
      '1. Połączenie z historią (opcjonalnie)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Połącz zwiastun Cody\'ego z jedną z opublikowanych historii.';

  @override
  String get alintiTeaserMetni => '2. Tekst cytatu i zwiastuna';

  @override
  String get yazarNotuAciklama => '3. Notatka/opis autora (opcjonalnie)';

  @override
  String get gorselDegradeTasarimi => '4. Projekt wizualny i gradientowy';

  @override
  String get bagimsizCodys => 'Niezależny Cody';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Nie masz żadnych opublikowanych artykułów. Możesz także publikować Cody\'ego niezależnie.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Musisz się zalogować, aby udostępnić Cody\'ego.';

  @override
  String get codysBasariylaYayinlandi =>
      'Cody\'s został opublikowany pomyślnie! 🎉';

  @override
  String get codysOlusturCodex => 'Stwórz Cody\'ego - Kodeks';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Czy na pewno chcesz usunąć węzeł „$title”?';
  }

  @override
  String dugumSilindi(String title) {
    return '„$title” usunięty.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Przeczytaj tę niesamowitą interaktywną historię w aplikacji Codex: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Napisz krótki opis, aby zachwycić czytelników. To jest tekst prezentujący Twoją historię...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Nie można utworzyć hasła: $error';
  }

  @override
  String get buradanBaslaUst => '1. ZACZNIJ TUTAJ';

  @override
  String get hikayeSonuUst => 'KONIEC HISTORII';

  @override
  String get kararNoktasiUst => 'PUNKT DECYZJI';

  @override
  String get son => 'Koniec';

  @override
  String get eksik => 'Brak';

  @override
  String get baslikZorunlu => 'TYTUŁ *';

  @override
  String get kategoriZorunlu => 'KATEGORIA *';

  @override
  String get dilZorunlu => 'JĘZYK *';

  @override
  String get hedefKitle => 'ODBIORCY DOCELOWE';

  @override
  String get kapakResmiUst => 'OBRAZEK NA OKŁADCE';

  @override
  String get orijinal => 'Oryginał';

  @override
  String get isimsizHikaye => 'Historia bez tytułu';

  @override
  String get azOnce => 'Właśnie teraz';

  @override
  String get begen => 'Jak';

  @override
  String get yorum => 'Komentarz';

  @override
  String get hediye => 'Prezent';

  @override
  String get geri => 'Powrót';

  @override
  String get yetiskin => 'Dojrzały';

  @override
  String get karakterler => 'Postacie';

  @override
  String get evet => 'Tak';

  @override
  String get hayir => 'Nie';

  @override
  String get genel => 'Generał';

  @override
  String get detaylar => 'Szczegóły';

  @override
  String get ayarlar => 'Ustawienia';

  @override
  String get yeniHikayeOlustur => 'Utwórz nową historię';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Określ podstawowe informacje o swojej historii';

  @override
  String get anonim => 'Anonimowy';

  @override
  String get bolumlerUpper => 'ROZDZIAŁY';

  @override
  String get yazarUpper => 'AUTOR';

  @override
  String get yorumlarUpper => 'KOMENTARZE';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'INTERAKTYWNE';

  @override
  String get goruntulenmeStat => 'Widoki';

  @override
  String get begeniStat => 'Lubi';

  @override
  String get yorumStat => 'Komentarze';

  @override
  String get kelimeStat => 'Słowa';

  @override
  String get okumaStat => 'Przeczytaj Czas';

  @override
  String get yayinTarihiLabel => 'Data publikacji';

  @override
  String get durumLabel => 'Stan';

  @override
  String get dilLabel => 'Język';

  @override
  String get telifLabel => 'Prawa autorskie';

  @override
  String get hedefKitleLabel => 'Grupa docelowa';

  @override
  String get kelimeSuffix => 'słowa';

  @override
  String get dakikaSuffix => 'min';

  @override
  String get saatSuffix => 'godz';

  @override
  String bolumParam(Object number) {
    return 'Rozdział $number';
  }

  @override
  String get badgeOriginal => 'ORYGINALNY';

  @override
  String get readsCountSuffix => 'Czyta';

  @override
  String get likesCountSuffix => 'Lubi';

  @override
  String get collectionNightReadsTitle => 'Nocne czytanie';

  @override
  String get collectionNightReadsSubtitle =>
      'Wciągające kryminały i thrillery przed snem';

  @override
  String get collectionEpicWorldsTitle => 'Epickie światy';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Magiczne królestwa, smoki i legendarne podróże';

  @override
  String get collectionHeartbeatTitle => 'Bicie serca';

  @override
  String get collectionHeartbeatSubtitle =>
      'Namiętne romanse, niezapomniane spotkania i intensywne emocje';

  @override
  String get tagTrailers => '🎬 Przyczepy';

  @override
  String get tagAudio => '🎙️ Dźwięk';

  @override
  String get tagNewDiscoveries => '✨ Nowe odkrycia';

  @override
  String get startCodysFeed => 'Uruchom kanał Cody\'ego';

  @override
  String get firstChapter => 'Rozdział 1';

  @override
  String get untitledBook => 'Książka bez tytułu';

  @override
  String get tagGlobal => 'Globalny';

  @override
  String get enYeni => 'Najnowszy';

  @override
  String get sonuc => 'Wyniki';

  @override
  String get aboutUs => 'O nas';

  @override
  String get rules => 'Zasady społeczności';

  @override
  String get contact => 'Kontakt i wsparcie';

  @override
  String get legalNotice => 'Nota prawna';

  @override
  String get aboutUsTitle => 'O Kodeksie';

  @override
  String get aboutUsContent =>
      'WITAJ W CODEX – PRZYSZŁOŚĆ CYFROWEGO opowiadania historii\n\n1. KIM JESTEŚMY\nCodex to interaktywna platforma nowej generacji do czytania i kreatywnego pisania historii, przeznaczona dla czytelników i autorów na całym świecie. Łączymy wciągający projekt wizualny, mechanikę wyboru narracji opartą na branżach, dyskusje społeczności i monetyzację twórców w płynne, wieloplatformowe doświadczenie dostępne w Internecie, iOS i Androidzie.\n\n2. INTERAKTYWNE CZYTANIE\n- Wybory czytelnika: Kształtuj fabułę w kluczowych punktach skrzyżowania i odkrywaj alternatywne zakończenia.\n- Krótkie cytaty Cody\'ego: odkryj wciągające momenty historii, cytaty i zwiastuny stworzone za pomocą niestandardowych kart gradientowych.\n- Dźwięk i narracja: słuchaj historii z bogatą narracją i wciągającym odtwarzaniem ścieżki dźwiękowej.\n- Dyskusje na żywo i komentarze w tekście: Nawiązuj kontakt z innymi czytelnikami bezpośrednio w akapitach rozdziałów.\n\n3. DLA PISARZY I TWÓRCÓW\n- Zarabianie przez twórców: Zarabiaj na swoich historiach dzięki blokadom rozdziałów premium, napiwkom czytelników i ekskluzywnym subskrypcjom autorów.\n- Studio twórców: twórz historie, zarządzaj kartami postaci, ustawiaj węzły gałęzi, śledź statystyki i dostosowuj ceny odblokowania rozdziałów.\n- Odznaki zweryfikowanego autora: buduj reputację, zdobywaj widoczność na popularnych billboardach i wypłacaj zarobki bezpośrednio na swoje konto bankowe.\n\n4. GLOBALNA DOSTĘPNOŚĆ\nKodeks jest zlokalizowany na 60 języków świata, z natychmiastowym tłumaczeniem i responsywnym projektowaniem stron internetowych, co daje siłę gawędziarzom i czytelnikom na każdym kontynencie.\n\nMisja: Umożliwić każdemu głosowi opowiedzenie swojej historii i zapewnić czytelnikom nieograniczone, wciągające światy.';

  @override
  String get communityRulesTitle =>
      'Wytyczne dla społeczności i zasady dotyczące treści';

  @override
  String get communityRulesContent =>
      'WYTYCZNE WSPÓLNOTY KODEKSÓW I POLITYKA TREŚCI\nOstatnia aktualizacja: 2026\n\n1. SZACUNEK I BEZPIECZEŃSTWO\nCodex to społeczność przyjazna twórczej ekspresji. Zachowujemy zerową tolerancję dla:\n- Nękanie, znęcanie się, groźby lub mowa nienawiści skierowana przeciwko rasie, pochodzeniu etnicznemu, religii, niepełnosprawności, płci lub orientacji seksualnej.\n- Doxxing, udostępnianie prywatnych danych osobowych lub podszywanie się pod inne osoby lub twórców.\n\n2. WŁASNOŚĆ INTELEKTUALNA I DZIEŁO ORYGINALNE\n- Zachowujesz 100% swoich praw własności intelektualnej do oryginalnych historii opublikowanych w Codex.\n- Plagiat, kopiowanie, tłumaczenie bez wyraźnej zgody lub przesyłanie dzieł chronionych prawem autorskim jest surowo zabronione.\n- Powtarzające się naruszenia praw autorskich skutkują trwałym zawieszeniem konta i usunięciem treści.\n\n3. TREŚCI DOJRZAŁE I WRAŻLIWE\n- Historie zawierające tematy dla dorosłych (przemoc, wyraźny romans, thrillery psychologiczne) muszą w momencie publikacji zostać odpowiednio oznaczone etykietą Dojrzałe 18+.\n- Nieoznaczone treści wulgarne lub treści krzywdzące nieletnich zostaną natychmiast trwale usunięte.\n\n4. UCZCIWE UŻYTKOWANIE I POSTĘPOWANIE SPOŁECZNOŚCIOWE\n- Nie spamuj sekcji komentarzy, forów dyskusyjnych ani list czytelniczych linkami promocyjnymi lub nieistotnymi treściami.\n- Manipulowanie wskaźnikami odczytu, sztuczne zwiększanie głosów lub botowanie kont jest surowo zabronione.';

  @override
  String get contactUsTitle => 'Centrum kontaktu i pomocy';

  @override
  String get contactUsContent =>
      'POTRZEBUJESZ POMOCY LUB MASZ PYTANIA? JESTEŚMY DLA CIEBIE\n\n1. OFICJALNY E-MAIL WSPARCIA\nAby uzyskać pomoc techniczną, zapytania dotyczące konta, pytania dotyczące płatności/portfela lub ogólne uwagi:\n- E-mail: hello@codexstories.com\n- Typowy czas reakcji: w ciągu 24-48 godzin roboczych.\n\n2. WSPARCIE AUTORSKIE I WERYFIKACYJNE\nJeśli jesteś pisarzem ubiegającym się o status zweryfikowanej odznaki, partnerstwo generujące przychody z subskrypcji lub zapytania o umowę:\n- Prefiks tematu: [Wsparcie autora] lub [Prośba o weryfikację]\n- Wyślij na adres: hello@codexstories.com\n\n3. POWIADOMIENIA O PRAWACH AUTORSKICH I USUNIĘCIU DMCA\nJeśli uważasz, że treść Kodeksu narusza Twoje prawa autorskie, podaj:\n- Identyfikacja dzieła chronionego prawem autorskim.\n- Adres URL/link do materiału naruszającego prawo.\n- Dowód własności i dane kontaktowe.\n- Wyślij na adres: hello@codexstories.com z tematem [Powiadomienie DMCA].\n\n4. SPOŁECZNOŚĆ I WSPÓLNOTA\nŚledź nasze oficjalne kanały, aby otrzymywać aktualizacje platformy, konkursy pisarskie i wyzwania czytelnicze.';

  @override
  String get legalDisclosureFullContent =>
      'INFORMACJE PRAWNE, POLITYKA ZARABIAJĄCA I WYŁĄCZENIE ODPOWIEDZIALNOŚCI\nOstatnia aktualizacja: 2026\n\n1. GOSPODARKA CYFROWYCH MONET\n- Monety zakupione w ramach Codexu to wirtualne towary w aplikacji używane wyłącznie do odblokowywania rozdziałów premium, udzielania wskazówek autorom i uzyskiwania dostępu do ekskluzywnych treści.\n- Wirtualne monety nie mają ekwiwalentu pieniężnego i nie można ich zwrócić ani przenieść poza platformę.\n\n2. ZAROBKI AUTORA I WYPŁATY\n- Zweryfikowani autorzy, którzy zarabiają monety dzięki zamkniętym rozdziałom, karnetom subskrybenta i napiwkom, mogą żądać wypłat fiducjarnych za pośrednictwem portfela pisarza.\n- Żądania wypłaty podlegają minimalnym progom wypłat, standardowej weryfikacji przetwarzania i regionalnym przepisom podatkowym.\n\n3. OPŁATA PLATFORMOWA I KOSZTY OPERACYJNE\n- Codex utrzymuje standardową opłatę za platformę na pokrycie infrastruktury serwerowej, przechowywania danych w chmurze, prowizji za przetwarzanie płatności i ciągłej konserwacji funkcji.\n\n4. WYŁĄCZENIE ODPOWIEDZIALNOŚCI\n- Wszystkie historie, komentarze i dyskusje tworzone przez użytkowników przedstawiają wyłącznie poglądy ich autorów.\n- Codex nie gwarantuje, że usługa będzie nieprzerwana i wolna od błędów, ale dąży do maksymalnej niezawodności i integralności danych.';

  @override
  String get webGuestBannerText =>
      'Zaloguj się, aby przeczytać historie i rozdziały na temat Kodeksu.';

  @override
  String get storyPricingSettings => 'Ustawienia cenowe historii';

  @override
  String get manageStory => 'Zarządzać';

  @override
  String get notificationsSeoDesc => 'Centrum powiadomień i opinii Kodeksu.';

  @override
  String get notificationsSubtitle =>
      'Aktywność w Twoich historiach, interakcje z czytaniem i ogłoszenia społeczności';

  @override
  String get markAllReadSuccess =>
      'Wszystkie powiadomienia oznaczone jako przeczytane.';

  @override
  String get supportAndFeedback => 'Wsparcie i opinie';

  @override
  String get noNotificationsYet => 'Nie ma jeszcze żadnych powiadomień.';

  @override
  String get contactCodexTeam => 'Skontaktuj się z zespołem Codexu';

  @override
  String get contactCodexTeamDesc =>
      'Podziel się z nami swoją opinią, pomysłami na funkcje lub problemami technicznymi.';

  @override
  String get feedbackSentSuccess =>
      'Twoja opinia została pomyślnie wysłana. Dziękuję!';

  @override
  String get loginToViewNotifications =>
      'Zaloguj się, aby zobaczyć swoje powiadomienia';

  @override
  String get leaderboardSeoDesc =>
      'Tablica liderów Kodeksu: najlepsi autorzy, popularne prace i najbardziej aktywni czytelnicy.';

  @override
  String get leaderboardSubtitle =>
      'Najlepsi pisarze, popularne prace i najaktywniejsi czytelnicy Kodeksu';

  @override
  String get metricReads => 'Czyta';

  @override
  String get liste => 'Lista';

  @override
  String get alinti => 'Cytat';

  @override
  String get kategorilerVeKanallar => 'Kategorie i kanały';

  @override
  String get tartismaBaslatAciklama =>
      'Podziel się swoimi przemyśleniami ze społecznością, zadawaj pytania lub omawiaj teorie.';

  @override
  String get reklamKoduHtmlScript =>
      'Kod reklamy (HTML / skrypt / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'szybko opublikować';

  @override
  String get gundemdekiKonular => 'Popularne tematy';

  @override
  String get ilkTartismayiSenBaslat =>
      'Nie otworzono tu jeszcze żadnego tematu. Bądź pierwszą osobą, która rozpocznie dyskusję!';

  @override
  String get etiketEkleHint => 'Dodaj tagi (np. #fantasy, #characters)...';

  @override
  String get tartismaIcerigi => 'Treść dyskusji';

  @override
  String get hikayeBagla => 'Dołącz historię';

  @override
  String get reklamKoduHint =>
      'Wklej tutaj swój kod <script>...</script> lub <ins class=\'adsbygoogle\'>...</ins>';

  @override
  String get inceleDetay => 'Eksploruj';

  @override
  String get sohbetlerdeAra => 'Szukaj na czatach...';

  @override
  String get bannerBaslik => 'Tytuł banera';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Umożliwia umieszczanie reklam natywnych i skryptowych w całej witrynie.';

  @override
  String get saatOnce => 'godziny temu';

  @override
  String get lutfenBirBaslikGirin => 'Proszę wpisać tytuł';

  @override
  String get sponsorlu => 'Sponsorowane';

  @override
  String get sponsorluIcerik => 'Treść sponsorowana';

  @override
  String get gorsel => 'Obraz';

  @override
  String get kanallardaAra => 'Szukaj w kanałach...';

  @override
  String get sen => 'Ty';

  @override
  String get tartismaBasariylaOlusturuldu =>
      'Dyskusja została opublikowana pomyślnie!';

  @override
  String get oku => 'Przeczytaj';

  @override
  String get tartismaIcerikHint =>
      'Jakie są Twoje przemyślenia? Napisz szczegóły tutaj...';

  @override
  String get hikayeSec => 'Wybierz historię';

  @override
  String get tartismaBasligiHint =>
      'Napisz przekonujący tytuł podsumowujący główny temat...';

  @override
  String get sponsorluIcerikAciklama =>
      'Wyselekcjonowane rekomendacje i ogłoszenia wydawców dla naszej społeczności.';

  @override
  String get baglantiPanoyaKopyalandi => 'Link skopiowany do schowka!';

  @override
  String get haftaninYazarlari => 'Pisarze tygodnia';

  @override
  String get egik => 'Kursywa';

  @override
  String get birHataOlustu => 'Wystąpił błąd';

  @override
  String get teoriVeInceleme => 'Teoria i przegląd';

  @override
  String get yenile => 'Odśwież';

  @override
  String get gorselEkle => 'Dodaj obraz';

  @override
  String get ayarlarBasariylaKaydedildi =>
      'Ustawienia zostały zapisane pomyślnie!';

  @override
  String get lutfenBirIcerikGirin => 'Wprowadź treść dyskusji';

  @override
  String get yazarlarYukleniyor => 'Ładowanie autorów...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Niestandardowe ustawienia sponsora/banera promocyjnego';

  @override
  String get sonucBulunamadi => 'Nie znaleziono żadnych wyników';

  @override
  String get ornekBannerAciklama =>
      'np.: Odkryj już teraz naszą nową serię fantasy!';

  @override
  String get yeniBirTartismaBaslat => 'Rozpocznij nową dyskusję';

  @override
  String get iptal => 'Anuluj';

  @override
  String get dakikaOnce => 'minut temu';

  @override
  String get mesajlar => 'Wiadomości';

  @override
  String get toplulukKurallariKisa =>
      'Używaj języka szacunku, ostrzegaj przed spoilerami i szanuj prawa autorskie.';

  @override
  String get ornekBannerBaslik => 'np.: Polecana Książka Tygodnia';

  @override
  String get birKanalSecin => 'Wybierz kanał';

  @override
  String get reklamAyarlariniKaydet => 'Zapisz ustawienia reklam';

  @override
  String get bannerHedefBaglanti => 'Link docelowy banera (URL)';

  @override
  String get kanallar => 'Kanały';

  @override
  String get reklamlariEtkinlestir => 'Włącz reklamy';

  @override
  String get tartismaBasligi => 'Tytuł dyskusji';

  @override
  String get kalin => 'Odważne';

  @override
  String get hikayeAraHint => 'Wyszukaj tytuł lub autora historii...';

  @override
  String get bagliHikaye => 'Załączona historia';

  @override
  String get yeniBirSohbetBaslatin =>
      'Wyszukaj lub użyj przycisku nowej wiadomości, aby rozpocząć rozmowę z czytelnikiem lub pisarzem.';

  @override
  String get tartismayiYayinla => 'Publikuj dyskusję';

  @override
  String get profil => 'Profil';

  @override
  String get yazarlikTavsiyesi => 'Pisanie porad';

  @override
  String get kod => 'Kod';

  @override
  String get reklamYonetimi => 'Zarządzanie reklamami';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Podziel się swoimi przemyśleniami, teoriami lub pytaniami ze społecznością...';

  @override
  String get reklamYonetimiAciklama =>
      'Skonfiguruj przestrzenie reklamowe i sponsorskie w całej witrynie.';

  @override
  String get toplulukKurallari => 'Wytyczne społeczności';

  @override
  String get hikayeHakkinda => 'O historii';

  @override
  String get bannerAciklama => 'Opis banera';

  @override
  String get bannerGorselUrl => 'Adres URL obrazu banera';

  @override
  String get direktMesajlar => 'Wiadomości bezpośrednie';

  @override
  String get kesfet => 'Eksploruj';

  @override
  String get birSohbetSecin => 'Wybierz czat';

  @override
  String get pulseSixtyLanguagesLiterature => 'Literatura w 60 językach';

  @override
  String get pulseAudioStoriesAndNarration => 'Opowiadania audio i narracja';

  @override
  String get pulseInteractiveAndCoAuthored => 'Interaktywne i wieloautorskie';

  @override
  String get pulseWriterAndReaderClubs => 'Kluby pisarzy i czytelników';

  @override
  String get appleSignInAdminTitle => 'Zaloguj się przez Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Pokaż lub ukryj opcję logowania przez Apple dla użytkowników sieci i urządzeń mobilnych.';

  @override
  String get secureAuthNote =>
      'Bezpieczne i szyfrowane logowanie • Twoja prywatność jest chroniona';

  @override
  String get kitapKulubu => 'Klub książki';

  @override
  String get yazarlikTavsiyeleri => 'Porady pisarskie';

  @override
  String get karakterAnalizi => 'Analiza postaci';

  @override
  String get evrenTasarimi => 'Tworzenie świata';

  @override
  String get sesliHikayeler => 'Opowiadania audio';

  @override
  String get codexUyesi => 'Członek Codex';

  @override
  String get tartisma => 'Dyskusja';

  @override
  String get tumAkis => 'Wszystkie kanały';

  @override
  String get populerVeTrend => 'Popularne i na czasie';

  @override
  String get benimBasliklarim => 'Moje tematy';

  @override
  String get okur => 'Czytelnik';

  @override
  String get anladim => 'ROZUMIEM';

  @override
  String get baglantiyiKopyala => 'Kopiuj link';

  @override
  String get tartisBaglantiKopyalandi =>
      'Link do dyskusji skopiowany do schowka!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Czy na pewno chcesz usunąć ten komentarz?';

  @override
  String get yorumuSil => 'Usuń komentarz';

  @override
  String get userProfileNotFoundDesc =>
      'Szukany profil użytkownika nie istnieje lub został usunięty.';

  @override
  String get accountDeleted => 'Konto usunięte';

  @override
  String get accountDeletedDesc =>
      'Ten użytkownik usunął swoje konto lub konto nie jest już aktywne.';

  @override
  String get yazaraAboneOl => 'Subskrybuj autora';

  @override
  String get jetonPaketleri => 'Pakiety monet';

  @override
  String get codyBaglantisiKopyalandi => 'Link Cody\'s skopiowany do schowka!';

  @override
  String get seckinIcerik => 'Treść premium';

  @override
  String get yazarProfilineGit => 'PRZEJDŹ DO PROFILU';

  @override
  String get kayitliKitaplar => 'Zapisane historie';

  @override
  String get kutuphanemdeAraHint => 'Szukaj w bibliotece (tytuł, autor)...';

  @override
  String get sonEklenenler => 'Ostatnio dodane';

  @override
  String get sonOkunanlar => 'Ostatnio czytane';

  @override
  String get dilVeBolge => 'Język i region';

  @override
  String get gorselIipucu => 'Wskazówka dotycząca obrazu';

  @override
  String get galeriyiAc => 'Otwórz galerię';

  @override
  String get versiyon => 'Wersja';

  @override
  String get bugunKatildin => 'Dołączono dzisiaj';

  @override
  String get bugunKatildi => 'Dołączył dzisiaj';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Nie subskrybujesz jeszcze żadnego autora.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Możesz subskrybować swoich ulubionych autorów, aby ich wspierać.';

  @override
  String get toplamAbonelik => 'Wszystkie subskrypcje';

  @override
  String get sizeOzelAvantajlar => 'Twoje wyjątkowe korzyści:';

  @override
  String get bolumOkundu => 'rozdz. przeczytane';

  @override
  String get kararSorusu => 'Pytanie decyzyjne';

  @override
  String get kararSorusuOrnek => 'np. Czy Sarah powinna otworzyć drzwi?';

  @override
  String get henuzAbonenizBulunmuyor => 'Nie masz jeszcze subskrybentów.';

  @override
  String get satinAlAction => 'KUP';

  @override
  String get tumunuSatinAl => 'Kup wszystkie rozdziały';

  @override
  String get tumBolumleriTekSeferdeAc => 'Odblokuj wszystkie rozdziały naraz';

  @override
  String get tumBolumlerAcildi => 'Wszystkie rozdziały odblokowane! 🎉';

  @override
  String get fiyatlandirmaGuncellendi =>
      'Ceny zostały pomyślnie zaktualizowane! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Ustaw ceny rozdziałów i odblokowywania zbiorczego';

  @override
  String get yetersizBakiyeHata => 'Niewystarczające saldo lub wystąpił błąd.';

  @override
  String get readAction => 'Czytaj';

  @override
  String get inceleAction => 'Zobacz';

  @override
  String get yeniListeOlustur => 'Utwórz nową listę';

  @override
  String get koleksiyonOlusturuldu => 'Kolekcja utworzona!';

  @override
  String get listeyiSil => 'Usuń listę';

  @override
  String get listeSilindi => 'Lista usunięta.';

  @override
  String get inLibrary => 'W bibliotece';

  @override
  String get addToLibrary => 'Dodaj do biblioteki';

  @override
  String get harikaExclamation => 'Wspaniale!';

  @override
  String get abonelereSunulanAvantajlar => 'Korzyści dla subskrybentów:';

  @override
  String get toplamAbone => 'Wszyscy subskrybenci';

  @override
  String get communityNewsHeadline => 'Puls społeczności';

  @override
  String get communityLiveBadge => 'NA ŻYWO';

  @override
  String communityUserJoined(String name) {
    return '$name dołączył(a) do Codex! Witamy! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name opublikował(a) swoją pierwszą książkę: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name udostępnił(a) nowe opowiadanie: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» zyskuje na popularności! 🔥';
  }

  @override
  String get communityJustNow => 'Przed chwilą';

  @override
  String get communityViewAction => 'Zobacz';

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
  String get exploreSubtitle => 'Odkryj historie, światy i autorów';

  @override
  String get popularGenres => 'Popularne gatunki';

  @override
  String get genresCountSuffix => 'Gatunki';

  @override
  String get curatedBadge => 'Wybrane';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'NA CZASIE';

  @override
  String get storyCountUnit => 'dzieł';

  @override
  String get codexOriginalBadge => 'CODEX ORYGINAŁ';

  @override
  String get newReleases => 'Nowości';

  @override
  String get popularAuthors => 'Popularni autorzy';

  @override
  String get anonymousUser => 'Anonim';

  @override
  String get newBadge => 'NOWE';

  @override
  String get chapterDecisionPoll => 'ANKIETA DECYZYJNA NA KOŃCU ROZDZIAŁU';

  @override
  String get pollClosed => 'Zakończona';

  @override
  String pollSubtitleDesc(int count) {
    return 'Autor może ukształtować kolejny rozdział na podstawie głosów • $count głosów';
  }

  @override
  String pollVoteCount(int count) {
    return '$count głosów';
  }

  @override
  String get endOfChapterPollTitle => 'Ankieta decyzyjna na końcu rozdziału';

  @override
  String get addEndOfChapterPoll => 'Dodaj ankietę na końcu rozdziału';

  @override
  String get endOfChapterPollDesc =>
      'Czytelnicy mogą głosować na wybory fabularne na końcu rozdziału.';

  @override
  String get updateChapterAndPollDesc =>
      'Zaktualizuj zmiany i ustawienia ankiety.';

  @override
  String get pollBadge => 'Ankieta';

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
