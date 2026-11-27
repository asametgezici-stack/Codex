// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get appName => 'Codex';

  @override
  String get codyTitle => 'Cody\'s';

  @override
  String get codySubtitle => 'Löydä uusia tarinoita pyyhkäisemällä';

  @override
  String get publish => 'Julkaise';

  @override
  String get selectStoryOptional => '1. Valitse Tarina (valinnainen)';

  @override
  String get noStoryNeeded => 'Sinun ei tarvitse linkittää viestiäsi tarinaan.';

  @override
  String get independentPost => 'Itsenäinen viesti';

  @override
  String get selectColor => 'Valitse Väri';

  @override
  String get sendMessage => 'Lähetä viestinä';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nLöysin tämän upean Codyn Codex-sovelluksesta! ✨\nLataa nyt: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Luo Cody';

  @override
  String get livePreview => 'LIVE ESIKATSAUS';

  @override
  String get quoteHint => 'Kirjoita tähän osuva lainaus...';

  @override
  String get gradientPresets => 'Gradientin esiasetukset';

  @override
  String get codySuccess => 'Cody lisätty onnistuneesti! 🎉';

  @override
  String get codyEmpty => 'Ei vielä Codyja.';

  @override
  String get saved => 'Tallennettu';

  @override
  String get savedTeasersSubtitle => 'Tallennetut viestisi';

  @override
  String get noSavedTeasers => 'Et ole vielä tallentanut yhtään viestiä.';

  @override
  String get readingList => 'LUKULUETTELO';

  @override
  String get premiumMembership => 'Premium-jäsenyys';

  @override
  String get premiumBenefit => 'Rajoittamaton lukeminen ja kirjoittaminen';

  @override
  String get readingHistory => 'Historian lukeminen';

  @override
  String get coinStore => 'Kolikkokauppa';

  @override
  String get dayMode => 'Päivätila';

  @override
  String get nightMode => 'Yötila';

  @override
  String get helpSupport => 'Apua ja tuki';

  @override
  String get shareApp => 'Jaa sovellus';

  @override
  String get viewProfile => 'Näytä profiili';

  @override
  String get shareAppText =>
      'Codex - Tarinoiden luku- ja kirjoitusalusta\n\nLöydä tuhansia tarinoita, kirjoita omasi!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Tutustu';

  @override
  String get noDiscoverContent => 'Ei vielä löydettävää sisältöä.';

  @override
  String sharedTeaser(String title) {
    return 'Jakoi koodin: $title';
  }

  @override
  String sentTo(String name) {
    return 'Lähetetty $name';
  }

  @override
  String get sendToFriend => 'Lähetä ystävälle';

  @override
  String get searchFriend => 'Etsi ystäviä...';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Peruuta';

  @override
  String get delete => 'Poista';

  @override
  String error(String errorMessage) {
    return 'Virhe: $errorMessage';
  }

  @override
  String get loading => 'Ladataan...';

  @override
  String get trendingStories => 'Trendaavat tarinat 🔥';

  @override
  String get bestOfWeek => 'Viikon paras';

  @override
  String get bestOfWeekDesc => 'Tämän viikon luetuimmat';

  @override
  String get hiddenGems => 'Piilotettuja helmiä';

  @override
  String get hiddenGemsDesc => 'Odottaa löytymistä';

  @override
  String get shortAndSweet => 'Lyhyt & Makea';

  @override
  String get shortAndSweetDesc =>
      'Tarinoita, jotka voit lopettaa yhdellä istumalla';

  @override
  String get featuredCollections => 'Suositellut kokoelmat';

  @override
  String get freshAuthors => 'UUDET TEKIJÄT 🌟';

  @override
  String get waitingToBeDiscovered => 'ODOTAAN LÖYDYTTÄMISTÄ 💎';

  @override
  String get whatsYourMood => 'Mikä on fiiliksesi?';

  @override
  String get moodSad => 'Surullinen';

  @override
  String get moodExciting => 'Jännittävää';

  @override
  String get moodRomantic => 'Romanttinen';

  @override
  String get moodScary => 'Pelottavaa';

  @override
  String get moodRelaxing => 'Rentouttavaa';

  @override
  String get moodMysterious => 'Salaperäinen';

  @override
  String get moodFunny => 'Hassua';

  @override
  String get processing => 'Käsitellään...';

  @override
  String get save => 'Tallenna';

  @override
  String get update => 'Päivitä';

  @override
  String get add => 'Lisää';

  @override
  String get close => 'Sulje';

  @override
  String get send => 'Lähetä';

  @override
  String get share => 'Jaa';

  @override
  String get message => 'Viesti';

  @override
  String get linkCopied => 'Linkki kopioitu leikepöydälle';

  @override
  String get edit => 'Muokkaa';

  @override
  String get remove => 'Poista';

  @override
  String get unknown => 'Tuntematon';

  @override
  String get status => 'Tila';

  @override
  String get reject => 'Hylkää';

  @override
  String get pay => 'Maksa';

  @override
  String get price => 'Hinta';

  @override
  String get yes => 'Kyllä';

  @override
  String get no => 'Ei';

  @override
  String get all => 'Kaikki';

  @override
  String loginFailed(String error) {
    return 'Kirjautuminen epäonnistui: $error';
  }

  @override
  String generalError(String message) {
    return 'Yleinen virhe: $message';
  }

  @override
  String get googleUser => 'Googlen käyttäjä';

  @override
  String get defaultBioReader => 'Hei, olen uusi lukija!';

  @override
  String get defaultBioWriter => 'Hei, olen uusi kirjoittaja!';

  @override
  String get fillAllFields => 'Täytä kaikki kentät.';

  @override
  String get ageRestrictionError =>
      'Sinun on oltava vähintään 13-vuotias voidaksesi käyttää tätä sovellusta.';

  @override
  String get unknownError => 'Tapahtui virhe, yritä uudelleen.';

  @override
  String get login => 'Kirjaudu sisään';

  @override
  String get signup => 'Rekisteröidy';

  @override
  String get email => 'Sähköposti';

  @override
  String get invalidEmail => 'Annoit virheellisen sähköpostiosoitteen.';

  @override
  String get username => 'Käyttäjätunnus';

  @override
  String get usernameHint => 'Esim: kirjatoukka';

  @override
  String get usernameLengthError => 'Vähintään 4 merkkiä.';

  @override
  String get usernameSpaceError => 'Ei voi sisältää välilyöntejä.';

  @override
  String get password => 'Salasana';

  @override
  String get passwordLengthError => 'Vähintään 6 merkkiä.';

  @override
  String get gender => 'Sukupuoli';

  @override
  String get female => 'Nainen';

  @override
  String get male => 'Mies';

  @override
  String get preferNotToSay => 'Mieluummin olla sanomatta';

  @override
  String get birthDate => 'Syntymäpäivä';

  @override
  String get select => 'Valitse';

  @override
  String get or => 'tai';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Eikö sinulla ole tiliä? Rekisteröidy';

  @override
  String get haveAccountLogin => 'Onko sinulla jo tili? Kirjaudu sisään';

  @override
  String get oneLastStep => 'Viimeinen askel! 🎉';

  @override
  String get completeInfoToContinue => 'Täytä tietosi jatkaaksesi.';

  @override
  String get chooseUsername => 'Valitse Käyttäjätunnus';

  @override
  String get completeRegistration => 'Täydellinen rekisteröinti';

  @override
  String get loginNeededTitle => 'Kirjautuminen vaaditaan';

  @override
  String get loginNeededSubtitle =>
      'Sinun on kirjauduttava sisään suorittaaksesi tämän toiminnon.';

  @override
  String get signInWithGoogle => 'Kirjaudu sisään Googlella';

  @override
  String get signInWithApple => 'Kirjaudu sisään Applella';

  @override
  String get otherLoginOptions => 'Muut kirjautumisvaihtoehdot';

  @override
  String get writerPortal => 'KIRJOITTAJAN PORTAALI';

  @override
  String get continuingStories => 'KÄYNNISSÄ';

  @override
  String get completedStories => 'VALMIS';

  @override
  String get saving => 'TALLENNUS...';

  @override
  String get storyPublished => 'TARINA JULKAISTU!';

  @override
  String get draftCreated => 'LUONNOS LUONNOS!';

  @override
  String get writeNewStory => 'KIRJOITA UUSI TARINA';

  @override
  String get noCompletedStories => 'Sinulla ei ole vielä valmiita tarinoita.';

  @override
  String get noStoriesYet => 'Sinulla ei ole vielä tarinoita.';

  @override
  String get untitled => 'NIMEÄMÄTÖN';

  @override
  String get draft => 'LUONNOS';

  @override
  String get createNewStory => 'LUO UUSI TARINA';

  @override
  String get create => 'LUO';

  @override
  String get selectCover => 'VALITSE KANSI';

  @override
  String get storyTitleLabel => 'TARINA NIMI';

  @override
  String get categoriesLabel => 'KATEGORIAT (VALITSE VAIN 1)';

  @override
  String get selectCategory => 'VALITSE KATEGORIA';

  @override
  String get selectCategorySingle => 'VALITSE KATEGORIA (VAIN 1)';

  @override
  String get heroes => 'sankarit';

  @override
  String get addCharacterName => 'LISÄÄ HAHMEN NIMI';

  @override
  String get targetAudience => 'KOHDEYLEISÖ';

  @override
  String get adultLabel => 'AIKUINEN (18+)';

  @override
  String get descriptionIntro => 'KUVAUS / JOHDANTO';

  @override
  String get writeIntroWithAI => 'Kirjoita johdanto tekoälyllä';

  @override
  String get summaryHint =>
      'Kirjoita johdanto tai yhteenveto, joka koukuttaa lukijat...';

  @override
  String get addTagHint => 'Lisää tunniste (paina Enter)';

  @override
  String get copyrights => 'TEKIJÄNOIKEUDET';

  @override
  String get copyrightType => 'TEKIJÄNOIKEUDEN TYYPPI';

  @override
  String get allRightsReserved => 'Kaikki oikeudet pidätetään';

  @override
  String get allRightsReservedDesc =>
      'Tekijä omistaa kaikki oikeudet tähän teokseen. Mitään sen osaa ei saa kopioida ilman lupaa.';

  @override
  String get publicDomain => 'Julkinen verkkotunnus';

  @override
  String get publicDomainDesc =>
      'Tämä teos on vapaa tekijänoikeusrajoituksista. Kuka tahansa voi käyttää, muokata ja levittää sitä.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (Attribuutio)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Muut voivat jakaa ja muokata tätä teosta, kunhan he antavat asianmukaisen tunnustuksen tekijälle.';

  @override
  String get creativeCommonsNonCommercial =>
      'Creative Commons (ei-kaupallinen)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Muut voivat jakaa ja muokata tätä teosta vain ei-kaupallisiin tarkoituksiin luottokelpoisesti.';

  @override
  String get copyrightAccept =>
      'Olen lukenut tekijänoikeussäännöt ja hyväksyn, että tarinani on alkuperäinen.';

  @override
  String get aiRequirementWarning =>
      'Anna tekoälylle otsikko, luokka ja vähintään yksi merkki.';

  @override
  String get aiGenerating => 'Tekoäly kirjoittaa tarinan johdannon... 🤖';

  @override
  String get introCreated => 'Intro luotu! ✨';

  @override
  String get aiNoResponse => 'AI ei voinut vastata.';

  @override
  String get draftManagement => 'LUONNOS HALLINTA';

  @override
  String get published => 'JULKAISTU';

  @override
  String get completed => 'VALMIS';

  @override
  String get storyCompletedMsg =>
      'Tarina merkitään VALMIS.\nTämä osoittaa, että tarina on valmis, eikä uusia lukuja tule.\n\nTarina siirtyy Valmis-välilehdelle.';

  @override
  String get storyContinuingMsg =>
      'Tarina merkitään KÄYNNISSÄ ja siirretään Meneillään-välilehdelle.';

  @override
  String get completeStoryQuestion => 'Täydellinen tarina?';

  @override
  String get continueStoryQuestion => 'Jatketaanko tarinaa?';

  @override
  String get storyCompletedSuccess => 'Tarina valmis! 🎉';

  @override
  String get storyReactivated => 'Tarina aktivoitu uudelleen.';

  @override
  String get editStoryDetails => 'Muokkaa tarinan tietoja';

  @override
  String get isStoryPaidQuestion => 'Maksetaanko tämä tarina?';

  @override
  String get publishing => 'Julkaistaan...';

  @override
  String get storyPublishedSuccess => 'Juttu julkaistu!';

  @override
  String get chapterUpdated => 'Lukua päivitetty!';

  @override
  String get chapterAdded => 'Luku lisätty';

  @override
  String get wordCountBonus => '🌟 1000+ sanaa! Ansaitut pisteet.';

  @override
  String get chapterDeleted => 'Luku poistettu.';

  @override
  String get deleteStoryQuestion => 'POISTAA TARINA?';

  @override
  String get deleteStoryWarning =>
      'Tätä toimintoa ei voi kumota.\n\n- Tarina poistetaan tietokannasta.\n- Kaikki luvut poistetaan.\n- Se poistetaan lukijakirjastoista.\n\nOletko varma?';

  @override
  String get yesDelete => 'Kyllä, Poista';

  @override
  String get generalStats => 'YLEISET TILASTOT';

  @override
  String get totalWords => 'SANAJA YHTEENSÄ';

  @override
  String get totalComments => 'KOMMENTIT YHTEENSÄ';

  @override
  String get totalLikes => 'Tykkäämiset YHTEENSÄ';

  @override
  String get readDuration => 'LUKIEN KESTO';

  @override
  String get chapterInteractionAnalysis => 'LUKU VUOROVAIKUTUSANALYYSI';

  @override
  String get mostRatedChapter => 'ARVOITETUIN LUKU';

  @override
  String get mostCommentedChapter => 'KOMMENTOITUIN LUKU';

  @override
  String get scopeAnalysis => 'SOVELTAMISALAANALYYSI';

  @override
  String get longestChapter => 'PISIIN LUKU';

  @override
  String get shortestChapter => 'LYHYIN LUKU';

  @override
  String get noData => 'Ei dataa';

  @override
  String get noChaptersAdded => 'EI VIELÄ LISÄTTY LUKUJA.';

  @override
  String get scheduled => 'AIKATAULU';

  @override
  String get publishToAddChapters => 'JULKAISEE TARINA ENSIN LISÄÄKSI LUKUJA.';

  @override
  String get writeNewChapter => 'KIRJOITA UUSI LUKU';

  @override
  String get untitledChapter => 'Nimetön luku';

  @override
  String get editorLoadError => 'Editorin latausvirhe';

  @override
  String get chapterUpper => 'LUKU';

  @override
  String get aiWriterAssistant => '✨ AI Writer Assistant';

  @override
  String get continueStory => 'Jatka tarinaa';

  @override
  String get aiContinueDesc => 'Analysoi edelliset luvut ja jatkaa.';

  @override
  String get createDraftScene => 'Luo luonnos / kohtaus';

  @override
  String get aiDraftDesc => 'Anna aihe ja hahmot, luo kohtaus.';

  @override
  String get fixGrammar => 'Korjaa kielioppi ja virtaus';

  @override
  String get aiFixDesc => 'Muokkaa nykyistä tekstiä.';

  @override
  String get sceneCreator => 'Kohtauksen luoja';

  @override
  String get sceneTopic => 'Kohtauksen aihe / Tapahtuma';

  @override
  String get sceneTopicHint => 'Esimerkiksi: Ahmed löytää vanhan arkun...';

  @override
  String get sceneCharacters => 'Hahmot kohtauksessa';

  @override
  String get sceneCharactersHint => 'Esim: Ahmed, Ayse...';

  @override
  String get aiReadingHistory => 'Edelliset luvut luetaan ja jatketaan... 📖';

  @override
  String get storyContinued => 'Tarina jatkui! ✨';

  @override
  String get turkish => 'turkkilainen';

  @override
  String get english => 'englanti';

  @override
  String get russian => 'venäjäksi';

  @override
  String get german => 'saksaksi';

  @override
  String get french => 'ranskalainen';

  @override
  String get spanish => 'espanja';

  @override
  String get italian => 'italialainen';

  @override
  String get aiThinking => 'AI ajattelee... 🤖';

  @override
  String get added => 'Lisätty';

  @override
  String get aiResults => 'AI tulokset';

  @override
  String get publishingOptions => 'Julkaisuasetukset';

  @override
  String get publishNow => 'Julkaise nyt';

  @override
  String get publishNowDesc => 'Luku tulee näkyviin välittömästi.';

  @override
  String get schedulePublish => 'Aikatauluta julkaisu';

  @override
  String get schedulePublishDesc => 'Vieritä valitaksesi päivämäärä ja aika.';

  @override
  String get selectDate => 'Valitse Päivämäärä';

  @override
  String get deleteChapter => 'Poista luku';

  @override
  String get deleteChapterConfirm => 'Haluatko varmasti poistaa tämän luvun?';

  @override
  String get draftSaved => 'Luonnos tallennettu.';

  @override
  String get editChapter => 'Muokkaa lukua';

  @override
  String get newChapter => 'Uusi luku';

  @override
  String get chapterTitleLabel => 'Luku Otsikko';

  @override
  String wordCount(int count) {
    return '$count Sanat';
  }

  @override
  String get attention => 'HUOMIO!';

  @override
  String get seederWarning =>
      'Tämä lisää tietokantaan 50 käyttäjää ja satoja tarinoita. Jatkaa?';

  @override
  String get seederSuccess => 'Testitietojen luominen onnistui!';

  @override
  String get fixingData => 'Korjataan tietoja... Odota.';

  @override
  String get dataFixed => 'Tiedot korjattu onnistuneesti! Voit etsiä nyt.';

  @override
  String get logoUpdated => 'LOGO PÄIVITETTY!';

  @override
  String get logoReset => 'PALAUTTA OLETUSLOGOON.';

  @override
  String get paymentSuccess => 'MAKSU ONNISTUI.';

  @override
  String get requestRejected => 'PYYNTÖ hylätty';

  @override
  String get userVerified => 'KÄYTTÄJÄN VAHVISTAMA! SININEN RASTI ANNETTU.';

  @override
  String get featuredLimitError => 'VOI LISÄÄ VAIN 5 KIRJAA ESITTELYN.';

  @override
  String get addedToFeatured => 'KIRJA LISÄTTY ESITTELYN!';

  @override
  String get removedFromFeatured => 'KIRJA POISTETTU VIRTIKASISTA!';

  @override
  String get addNewPackage => 'LISÄÄ UUSI PAKETTI';

  @override
  String get editPackage => 'MUOKKAA PAKETTIA';

  @override
  String get coinAmountHint => 'KOLIKON MÄÄRÄ (ESIM. 100)';

  @override
  String get priceHint => 'HINTA (TL) (EX: 39,99)';

  @override
  String get deleteConfirmation => 'Poista vahvistus';

  @override
  String get packageDeleteWarning => 'TÄMÄ PAKETTI POISTETAAN KAUPALTA.';

  @override
  String get adminPanel => 'HALLINTOPANEELI';

  @override
  String get dashboard => 'Kojelauta';

  @override
  String get sales => 'MYYNTI';

  @override
  String get payments => 'MAKSUT';

  @override
  String get approvals => 'HYVÄKSYNNÄT';

  @override
  String get store => 'KAUPPA';

  @override
  String get showcase => 'ESITTELY';

  @override
  String get settings => 'ASETUKSET';

  @override
  String get generalStatus => 'YLEINEN TILA';

  @override
  String get totalRevenue => 'TULOT YHTEENSÄ';

  @override
  String get totalExpense => 'KULUT YHTEENSÄ';

  @override
  String get netProfit => 'NETTOVOITTO';

  @override
  String get totalSales => 'MYYNTI YHTEENSÄ';

  @override
  String get paidRequests => 'MAKSUT PYYNNÖT';

  @override
  String get databaseTools => 'TIETOKANTATYÖKALUT';

  @override
  String get createTestData => 'LUO TESTITIEDOT (50 KÄYTTÄJÄÄ)';

  @override
  String get fixData => 'KORJAA OLEMASSA OLEVAT TIEDOT (Lisää avainsanoja)';

  @override
  String get searchNameOrEmail => 'HAE NIMI TAI SÄHKÖPOSTI';

  @override
  String get noRecordFound => 'EI LÖYTYNYT.';

  @override
  String get noRequests => 'EI VALITUKSIA.';

  @override
  String get noPendingRequests => 'EI OLEVAT VALITUKSET.';

  @override
  String get noEmail => 'EI SÄHKÖPOSTIA';

  @override
  String get noPackagesAdd => 'EI PAKETIT. LISÄÄ (+)';

  @override
  String get codexCoin => 'KOODEKSI KOLIKKO';

  @override
  String get searchBookTitle => 'HAKU KIRJAN NIMI...';

  @override
  String get bookNotFound => 'KIRJAA EI LÖYTY.';

  @override
  String showcaseNumber(int number) {
    return 'Näyttelyn numero: $number';
  }

  @override
  String get addToShowcase => 'LISÄÄ ESITTELYN';

  @override
  String get full5of5 => 'TÄYNNÄ (5/5)';

  @override
  String get appearanceLogo => 'ULKOPUOLET JA LOGO';

  @override
  String get currentLogo => 'NYKYINEN LOGO';

  @override
  String get uploadLogo => 'LATAA LOGO';

  @override
  String get resetToDefault => 'PALAUTTA OLETUSASETUKSIIN';

  @override
  String logoSize(int size) {
    return 'LOGON KOKO: ${size}px';
  }

  @override
  String get themeColors => 'TEEMAN VÄRIT';

  @override
  String get primaryColor => 'Ensisijainen väri';

  @override
  String get backgroundColor => 'TAUSTAVÄRI';

  @override
  String get pickColor => 'Valitse Väri';

  @override
  String get editorsChoice => 'TOIMITTAJAN VALINTA';

  @override
  String get readNow => 'LUE NYT';

  @override
  String get storiesOfTheDay => 'PÄIVÄN TARINAT 📅';

  @override
  String get completedStoriesSection => 'VALMISTETUT TARINAT ✅';

  @override
  String get codexPicks => 'CODEX PICKS ✨';

  @override
  String get immersiveStories => 'MERKITTÄVÄT TARINAT 😲';

  @override
  String get codexOriginals => 'KOODEKSI ALKUPERÄISET';

  @override
  String get popularTrend => 'SUOSITTU JA TRENKAA';

  @override
  String get browseCategories => 'SELAA KATEGORIAT';

  @override
  String get homeTab => 'Kotiin';

  @override
  String get exploreTab => 'TUTUSTU';

  @override
  String get writeTab => 'Kirjoita';

  @override
  String get libraryTab => 'KIRJASTO';

  @override
  String get profileTab => 'PROFIILI';

  @override
  String get codexAiEnabled => 'CODEX AI KÄYTÖSSÄ';

  @override
  String get aiRequirementTitle => '💡 Järjestelmävaatimukset';

  @override
  String get aiRequirementBody =>
      'Codex AI on korkean suorituskyvyn älykkyys, joka mahdollistaa reaaliaikaisen vuorovaikutuksen tarinahahmojen kanssa. Parhaan kokemuksen saamiseksi suosittelemme seuraavia teknisiä tietoja:';

  @override
  String get aiWarningRisk =>
      '⚠️ Varoitus: Alla olevat vaatimukset voivat kokea viivettä tai odottamattomia kaatumisia.';

  @override
  String get aiMinRam => '• Vähintään 4 Gt RAM-muistia (6 Gt+ suositeltava)';

  @override
  String get aiGpuRequired => '• GPU OpenCL-tuella';

  @override
  String get startAiChat => 'Aloita AI Chat';

  @override
  String get writersOfWeek => 'VIIKON KIRJOITTAJAT';

  @override
  String get mostActive => 'AKTIIVIN';

  @override
  String get continueReading => 'JATKA LUKEMISTA';

  @override
  String get whereYouLeftOff => 'Mistä jäit';

  @override
  String get noStories => 'Ei tarinoita vielä.';

  @override
  String get writersFlow => 'Writers\' Flow';

  @override
  String get storyDownloading => 'Tarinaa ladataan...';

  @override
  String get downloadComplete => 'Lataus valmis!';

  @override
  String get deleteConfirmationTitle => 'Poistetaanko?';

  @override
  String get deleteConfirmationBody => 'Tämä tarina poistetaan laitteeltasi.';

  @override
  String get downloadsDeleted => 'Lataukset poistettu.';

  @override
  String get addedToLibrary => 'Lisätty kirjastoon!';

  @override
  String get removedFromLibrary => 'Poistettu kirjastosta.';

  @override
  String get offlineWarning => 'Ei Internetiä ja tarinaa ei ole ladattu.';

  @override
  String get offlineSelectChapter => 'Offline-tila: Valitse luku.';

  @override
  String get noChapters => 'Ei vielä lukuja.';

  @override
  String get chapter => 'Luku';

  @override
  String get chapters => 'Luvut';

  @override
  String get chapterNotDownloaded => 'Tätä lukua ei ole ladattu!';

  @override
  String get lockedChapter => 'Lukittu luku';

  @override
  String get lockedContentWarning =>
      'Tämä on Codex Original -sisältöä. Sinun on avattava lukitus lukeaksesi.';

  @override
  String get unlock => 'Avaa lukitus';

  @override
  String get unlockCost => 'Hinta: 5 kolikkoa';

  @override
  String get chapterUnlockedEnjoy => 'Luku avattu! Nauti.';

  @override
  String get insufficientCoins => 'Riittämättömät kolikot';

  @override
  String get insufficientCoinsBody =>
      'Sinulla ei ole tarpeeksi tasapainoa. Mene kauppaan?';

  @override
  String get goToStore => 'Siirry Storeen';

  @override
  String get tipSent => 'Vihje lähetetty!';

  @override
  String get supportAuthor => 'Tuki kirjoittaja';

  @override
  String get supportAuthorBody =>
      'Jos pidit tästä tarinasta, voit lähettää kolikoita tukemaan kirjoittajaa.';

  @override
  String get likes => 'Tykkää';

  @override
  String get comments => 'Kommentit';

  @override
  String get views => 'näkymät';

  @override
  String get readingTime => 'min lukea';

  @override
  String get offlineMode => 'Offline-tila';

  @override
  String get storyDownloadedOfflineMsg =>
      'Tämä tarina on ladattu. Voit aloittaa lukemisen.';

  @override
  String get deleteOfflineData => 'Poista tarina (offline-tiedot)';

  @override
  String get noInternetOrStoryNotFound => 'Nettiä tai tarinaa ei löydy.';

  @override
  String get author => 'Tekijä';

  @override
  String get noSummary => 'Ei yhteenvetoa.';

  @override
  String get summary => 'Yhteenveto';

  @override
  String get characters => 'Heroes';

  @override
  String get adultWarning => 'AIKUINEN (18+)';

  @override
  String get general => 'Kenraali';

  @override
  String get copyrightUnknown => 'Tekijänoikeus Tuntematon';

  @override
  String get startReading => 'Aloita lukeminen';

  @override
  String get youMayAlsoLike => 'Saatat myös pitää';

  @override
  String get cost5Coins => 'Hinta: 5 kolikkoa';

  @override
  String get chapterUnlockedMsg => 'Luku avattu! Nauti.';

  @override
  String get tipSentMsg => 'Vihje lähetetty!';

  @override
  String get downloadCompleteMsg => 'Lataus valmis!';

  @override
  String get insufficientBalance => 'RIITTÄMÄTTÖMINEN TASALDO';

  @override
  String get tipSentSuccess => 'VINKKI LÄHETETTY! 🎉';

  @override
  String get chapterLockedTitle => 'Luku lukittu';

  @override
  String get chapterLockedDesc =>
      'Sinun on avattava tämä Codex Original -luku lukeaksesi.';

  @override
  String get unlockWith5Coins => 'Avaa lukitus 5 kolikolla';

  @override
  String get addInlineComment => 'Lisää upotettu kommentti';

  @override
  String get commentedText => 'Kommentoitu teksti:';

  @override
  String get yourComment => 'Sinun kommenttisi:';

  @override
  String get writeYourOpinion => 'Kirjoita mielipiteesi...';

  @override
  String get saveComment => 'Tallenna kommentti';

  @override
  String get inlineCommentSaved => 'Inline-kommentti tallennettu!';

  @override
  String get chapterComments => 'Luku Kommentit';

  @override
  String get inlineComments => 'Sisäiset kommentit';

  @override
  String get beFirstToComment => 'Ole ensimmäinen kommentoija!';

  @override
  String get noInlineComments =>
      'Ei vielä sisäisiä kommentteja. Valitse teksti lisätäksesi sen!';

  @override
  String get writeChapterComment => 'Kirjoita kommenttisi...';

  @override
  String get commentSent => 'Kommentti lähetetty!';

  @override
  String get appearanceSettings => 'Ulkoasuasetukset';

  @override
  String get theme => 'Teema';

  @override
  String get dayTheme => 'päivä';

  @override
  String get sepiaTheme => 'Seepia';

  @override
  String get nightTheme => 'Yö';

  @override
  String get fontSize => 'Fontin koko';

  @override
  String get fontType => 'Fonttityyppi';

  @override
  String get defaultFont => 'Oletus';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Monospace';

  @override
  String get supportWriterTitle => 'TUKI KIRJOITTAJA 🎁';

  @override
  String get supportWriterDesc => 'Lähetä kolikoita kiittääksesi kirjoittajaa.';

  @override
  String get editProfile => 'MUOKKAA PROFIILIA';

  @override
  String get setProfilePic => 'Aseta profiilikuva';

  @override
  String get setCoverPic => 'Aseta kansikuva';

  @override
  String get usernameError =>
      'Käyttäjätunnuksessa on oltava vähintään 4 merkkiä eikä välilyöntejä.';

  @override
  String get basicInfo => 'PERUSTIEDOT';

  @override
  String get displayName => 'NÄYTTÖNIMI';

  @override
  String get usernameLabel => 'KÄYTTÄJÄNIMI';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'TIEDOT';

  @override
  String get location => 'SIJAINTI';

  @override
  String get birthDateLabel => 'SYNTYMÄPÄIVÄ (PP-KK-VVVV)';

  @override
  String get writingStyle => 'Kirjoitustyyli';

  @override
  String get website => 'VERKKOSIVUSTO';

  @override
  String get favGenre => 'Suosikki genre';

  @override
  String get updateFullStory => 'Päivitä koko tarina';

  @override
  String get updated => 'Päivitetty!';

  @override
  String get writerWallet => 'Kirjoittajan lompakko 💰';

  @override
  String get pleaseLogin => 'Kirjaudu sisään.';

  @override
  String get walletNotFound => 'Lompakon tietoja ei löydy.';

  @override
  String get activateWallet => 'Aktivoi Wallet';

  @override
  String get totalEarnings => 'Kokonaistulot';

  @override
  String get earned => 'Ansaittu';

  @override
  String get commission => 'komissio';

  @override
  String get net => 'net';

  @override
  String get withdrawMoney => 'Nosta rahaa';

  @override
  String get lastTransactions => 'Viimeiset tapahtumat';

  @override
  String get noTransactions => 'Ei vielä tapahtumia.';

  @override
  String get boughtChapter => 'osti luvun';

  @override
  String get withdrawalRequest => 'Nostopyyntö';

  @override
  String withdrawableAmount(double amount) {
    return 'Kotiutettava: $amount ₺';
  }

  @override
  String get fullName => 'Koko nimi';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Summa (TL)';

  @override
  String get submitRequest => 'Lähetä pyyntö';

  @override
  String get requestReceived => 'Kotiutuspyyntö vastaanotettu!';

  @override
  String get newFollower => 'Uusi seuraaja 🎉';

  @override
  String get startedFollowingYou => 'alkoi seurata sinua!';

  @override
  String get unfollow => 'SEURAA';

  @override
  String get follow => 'Seuraa';

  @override
  String get weeklyRank => 'VIIKOITTAINEN RANSKA';

  @override
  String youAreRanked(int rank) {
    return 'OLET SIVULLA #$rank';
  }

  @override
  String get readingStats => 'LUKEMINEN TILASTOJA';

  @override
  String get words => 'SANAT';

  @override
  String get books => 'KIRJAT';

  @override
  String get points => 'PISTEET';

  @override
  String get streak => 'RAITA';

  @override
  String get badgeCollection => 'TUNNUKKOKOELMA';

  @override
  String get favGenres => 'Lempilajit';

  @override
  String get viewTable => 'NÄYTÄ TAULUKKO';

  @override
  String get stories => 'Tarinoita';

  @override
  String get boards => 'LAUDOT';

  @override
  String get achievements => 'SAAVUTUKSET';

  @override
  String get about => 'TIETOJA';

  @override
  String get addNewPhoto => 'LISÄÄ UUSI KUVA';

  @override
  String get uploading => 'Ladataan...';

  @override
  String get boardEmpty => 'LAUTA TYHJÄ';

  @override
  String get sharePhoto => 'JAA KUVA';

  @override
  String get writeDescription => 'Kirjoita kuvaus...';

  @override
  String get fastUploadStarted => 'Nopea lataus alkoi...';

  @override
  String get success => 'MENESTYS!';

  @override
  String get deletePhotoWarning => 'Tämä kuva poistetaan pysyvästi taulultasi.';

  @override
  String get photoDeleted => 'Kuva poistettu.';

  @override
  String get wordHunter => 'WORD HUNTER';

  @override
  String get chapterBeast => 'LUKU PETTO';

  @override
  String get masterWriter => 'MESTARI KIRJOITTAJA';

  @override
  String get wordWizard => 'WORD WIZARD';

  @override
  String get commentator => 'KOMMENTOIJA';

  @override
  String get critic => 'KRIITTIKKO';

  @override
  String get phenomenon => 'ILMIÖ';

  @override
  String get explorer => 'TUTKIJA';

  @override
  String get streakCatcher => 'RAIDASAPPAJA';

  @override
  String get librarian => 'kirjastonhoitaja';

  @override
  String noStoriesInCat(String category) {
    return 'Ei tarinoita kohteessa $category.';
  }

  @override
  String get messages => 'Viestit';

  @override
  String get noMessagesYet => 'Ei viestejä vielä.';

  @override
  String get searchUser => 'Hae käyttäjää...';

  @override
  String get userNotFound => 'Käyttäjää ei löydy';

  @override
  String get noChatHistory => 'Ei historiaa. Sano hei! 👋';

  @override
  String get photoMessage => '📷 Kuva';

  @override
  String get writeMessage => 'Kirjoita viesti...';

  @override
  String get rooms => 'Huoneet';

  @override
  String get pinnedMessages => 'Kiinnitetyt viestit';

  @override
  String slowModeHint(int count) {
    return 'Hidas tila aktiivinen (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Viesti numerossa $roomName...';
  }

  @override
  String get searchMessagesHint => 'Hae viesteistä...';

  @override
  String get channelType => 'Kanavan tyyppi';

  @override
  String get generalChannel => 'Yleistä (kaikki voivat lähettää)';

  @override
  String get announcementChannel => 'Ilmoitus kanava';

  @override
  String get onlyAdminsCanPost => 'Vain ylläpitäjät voivat lähettää.';

  @override
  String get channelName => 'Kanavan nimi';

  @override
  String get readingBuddy => 'Lukekaveri';

  @override
  String get matchModeClosed => 'Match-tila suljettu';

  @override
  String get matchModeDesc =>
      'Ota ottelujärjestelmä käyttöön tavataksesi ihmisiä, jotka lukevat samoja kirjoja kuin sinä.\n\nKuvasi ja kiinnostuksen kohteesi toimivat korttisi.';

  @override
  String get startMatching => 'Aloita yhdistäminen';

  @override
  String get whoAreYouLookingFor => 'Ketä etsit?';

  @override
  String get everyone => 'Kaikki';

  @override
  String get matchFound => '🔥 OLU LÖYTYNYT!';

  @override
  String matchedWith(String name) {
    return 'Vastasit kohteeseen $name!';
  }

  @override
  String get startChattingDesc => 'Voit aloittaa keskustelun Viestit-näytössä.';

  @override
  String get keepSwiping => 'Jatka pyyhkäisemistä';

  @override
  String get writeMessageBtn => 'Kirjoita Viesti';

  @override
  String get noOneLeft => 'Ei otteluita jäljellä toistaiseksi.';

  @override
  String noOneInCat(String category) {
    return 'Ketään ei löytynyt kohteesta $category.';
  }

  @override
  String get resetHistoryRetry => 'Nollaa historia ja yritä uudelleen';

  @override
  String get sameBookReason => 'Saman kirjan lukeminen 📖';

  @override
  String get commonInterestsReason => 'Yhteiset kiinnostuksen kohteet 🎭';

  @override
  String get discoverNewReason => 'Löydä joku uusi 👋';

  @override
  String get myLibrary => 'OMA KIRJASTO';

  @override
  String get downloads => 'LATAUKSET';

  @override
  String get libraryEmpty => 'Kirjasto on tyhjä.\nLisää tarinoita Exploresta!';

  @override
  String get downloadsEmpty =>
      'Ei latauksia.\nVoit ladata tarinan yksityiskohdista.';

  @override
  String get deletingAllNotifications => 'Poistetaan kaikkia ilmoituksia...';

  @override
  String get noNotificationsToDelete => 'Ei poistettavia ilmoituksia.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count ilmoitukset poistettu.';
  }

  @override
  String deleteError(String error) {
    return 'Virhe poistettaessa: $error';
  }

  @override
  String get notifications => 'Ilmoitukset';

  @override
  String get deleteAllConfirm => 'Poista kaikki';

  @override
  String get deleteAllWarning => 'Kaikki ilmoitukset poistetaan. Oletko varma?';

  @override
  String get profileInfoMissing =>
      'Profiilitiedot puuttuvat. Ilmoituksen rekisteröintivirhe.';

  @override
  String get noNotifications => 'Ei vielä ilmoituksia.';

  @override
  String get newChapterPrefix => 'Uusi luku:';

  @override
  String get newInlineCommentTitle => 'Uusi sisäinen kommentti 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name kommentoi valintaasi.';
  }

  @override
  String get deleteAccountWarning =>
      'Jos kirjaudut sisään 30 päivän kuluessa, voit palauttaa tilisi.\n30 päivän kuluttua kaikki tiedot POISTETAAN PYSYVÄSTI.';

  @override
  String get continueBtn => 'JATKA';

  @override
  String get securityCheck => 'TURVALLISUUSTARKISTUS';

  @override
  String get enterPasswordConfirm => 'Anna salasana vahvistaaksesi.';

  @override
  String get verificationRequest => 'VAHVISTUSPYYNTÖ';

  @override
  String get verificationRequestDesc =>
      'Vahvistatko, että tilisi on alkuperäinen ja merkittävä?\n\nHallintapaneeliin luodaan pyyntö.';

  @override
  String get submitApplication => 'LÄHETÄ HAKEMUS';

  @override
  String get applicationSent => 'Hakemus lähetetty onnistuneesti!';

  @override
  String get verifiedAccount => 'VAHVISTETTU TILI';

  @override
  String get applicationUnderReview => 'HAKEMUS TARKASTUKSELLA';

  @override
  String get requestVerification => 'PYYDÄ VAHVISTUS';

  @override
  String get account => 'TILI';

  @override
  String get logout => 'KIRJAUDU OUT';

  @override
  String get codexStore => 'Codex Store 💎';

  @override
  String get webPaymentNotSupported => 'Verkkomaksua ei tueta';

  @override
  String get useMobileForCoins =>
      'Käytä mobiilisovellustamme kolikoiden ostamiseen tai mainosten katseluun.';

  @override
  String get paymentFailed => 'Maksu epäonnistui.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Menestystä! $amount Kolikot ladattu.';
  }

  @override
  String get freeCoin => 'Ilmainen kolikko';

  @override
  String get watchAdEarnCoin => 'Katso mainos, ansaitse 1 kolikko!';

  @override
  String get watch => 'KATSO';

  @override
  String get googlePlayPackages => 'Google Play -paketit';

  @override
  String get appStorePackages => 'App Store -paketit';

  @override
  String get productNotFound => 'Tuotetta ei löydy.';

  @override
  String get storeConnectionFailed => 'Kauppayhteys epäonnistui.';

  @override
  String get leaderboard => 'Tulostaulukko 🏆';

  @override
  String get metricWord => 'Sana';

  @override
  String get metricRating => 'Luokitus';

  @override
  String get metricFollower => 'Seuraaja';

  @override
  String shareImageText(String url) {
    return 'Tarkista tämä Codex-sovelluksesta: $url';
  }

  @override
  String get ended => 'PÄÄTTYNYT';

  @override
  String get continueReadingBtn => 'Jatka lukemista';

  @override
  String get newMatchGreeting => 'Se on ottelu! Sano hei 👋';

  @override
  String get ongoing => 'Meneillään';

  @override
  String get newStory => 'Uusi tarina';

  @override
  String get categorySelectLabel => 'Luokan valinta';

  @override
  String get youngAdult => 'Nuori Aikuinen';

  @override
  String get newAdult => 'Uusi Aikuinen';

  @override
  String get adult => 'Aikuinen';

  @override
  String get createStoryTitle => 'Luo tarina';

  @override
  String get createButton => 'Luo';

  @override
  String get coverSelect => 'Valitse Kansi';

  @override
  String get pickCategory => 'Valitse luokka';

  @override
  String get addCharacterLabel => 'Lisää hahmo';

  @override
  String get targetAudienceLabel => 'Kohdeyleisö';

  @override
  String get descriptionIntroLabel => 'Johdanto / Kuvaus';

  @override
  String get aiIntroButton => 'Kirjoita johdanto tekoälyllä';

  @override
  String get introHint => 'Esittele tarinasi lyhyesti...';

  @override
  String get addTagLabel => 'Lisää tunniste';

  @override
  String get copyrightsLabel => 'Tekijänoikeudet';

  @override
  String get copyrightTypeLabel => 'Tekijänoikeustyyppi';

  @override
  String get copyrightAcceptLabel => 'Hyväksyn tekijänoikeudet ja säännöt.';

  @override
  String get searchHint => 'Hae kirjaa, aihetta tai tunnistetta...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Hae $categoryName...';
  }

  @override
  String get works => 'Toimii';

  @override
  String get woman => 'nainen';

  @override
  String get man => 'Mies';

  @override
  String get startChatting => 'Aloita Chat';

  @override
  String get matchScreenTitle => 'Match Screen';

  @override
  String get filter => 'Suodata';

  @override
  String get noMatchesLeft => 'Ei otteluita jäljellä';

  @override
  String noMatchesFilter(String gender) {
    return 'Ei osumia kohteessa $gender';
  }

  @override
  String get resetHistory => 'Nollaa historia';

  @override
  String get notSpecified => 'Ei määritelty';

  @override
  String get catAction => 'Toiminta';

  @override
  String get catSciFi => 'Sci-Fi';

  @override
  String get catDystopia => 'Dystooppinen';

  @override
  String get catFantasy => 'Fantasia';

  @override
  String get catTeen => 'Teinin kaunokirjallisuus';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Trilleri';

  @override
  String get catMystery => 'Mysteeri';

  @override
  String get catHorror => 'kauhu';

  @override
  String get catWerewolf => 'Ihmissusi';

  @override
  String get catNonFiction => 'Tietokirjallisuus';

  @override
  String get catHumor => 'Huumori';

  @override
  String get catParanormal => 'paranormaalia';

  @override
  String get catRomance => 'Romantiikkaa';

  @override
  String get catSpiritual => 'Hengellinen';

  @override
  String get catPoetry => 'Runous';

  @override
  String get catHistorical => 'Historiallinen kaunokirjallisuus';

  @override
  String get catVampire => 'Vampyyri';

  @override
  String get catLiterary => 'Kirjallinen kaunokirjallisuus';

  @override
  String get catFanfic => 'Fanfic';

  @override
  String get catDrama => 'Draama';

  @override
  String get catFuturistic => 'Futuristinen';

  @override
  String get catClassics => 'Klassikoita';

  @override
  String get catBiography => 'Elämäkerta';

  @override
  String get catPhilosophy => 'Filosofia';

  @override
  String get catNovella => 'novelli';

  @override
  String get cantStopReading => 'Ei voi lopettaa lukemista';

  @override
  String get home => 'Kotiin';

  @override
  String get explore => 'Tutki';

  @override
  String get write => 'Kirjoita';

  @override
  String get library => 'Kirjasto';

  @override
  String get profile => 'Profiili';

  @override
  String get writersOfTheWeek => 'Viikon kirjoittajat';

  @override
  String get downloaded => 'Ladattu';

  @override
  String get emptyLibrary =>
      'Kirjasto tyhjä. Lisää uusia tarinoita Exploresta.';

  @override
  String get emptyDownloads => 'Tarinoita ei ole vielä ladattu.';

  @override
  String get sendTip => 'Lähetä vinkki';

  @override
  String get profileTitle => 'Profiili';

  @override
  String get followers => 'seuraajaa';

  @override
  String get following => 'Seurataan';

  @override
  String get readingLists => 'KOKOELMAT';

  @override
  String get aboutMe => 'Tietoja minusta';

  @override
  String get joined => 'Liittyi';

  @override
  String get logOut => 'KIRJAUDU OUT';

  @override
  String get deleteAccount => 'Poista tili';

  @override
  String get noWorksYet => 'Teoksia ei ole vielä jaettu.';

  @override
  String get noReadingLists => 'Lukulistoja ei ole vielä luotu.';

  @override
  String get editProfileTitle => 'Muokkaa profiilia';

  @override
  String get changeProfilePhoto => 'Vaihda profiilikuva';

  @override
  String get changeCoverPhoto => 'Vaihda kansikuva';

  @override
  String get enterUsername => 'Anna käyttäjänimi';

  @override
  String get bioHint => 'Kuvaile itseäsi lyhyesti...';

  @override
  String get websiteHint => 'Verkkosivusto tai sosiaalisen median linkki';

  @override
  String get locationHint => 'Kaupunki, Maa';

  @override
  String get saveChanges => 'Tallenna muutokset';

  @override
  String get profileUpdated => 'Profiili päivitetty onnistuneesti!';

  @override
  String get uploadingImage => 'Ladataan kuvaa...';

  @override
  String get imageUploadError => 'Virhe kuvan lataamisessa.';

  @override
  String get enterValidUrl => 'Anna kelvollinen URL-osoite.';

  @override
  String get createdBoards => 'Luodut taulut';

  @override
  String get earnedBadges => 'Ansaitut merkit';

  @override
  String get totalPoints => 'Pisteitä yhteensä';

  @override
  String get userBio => 'Käyttäjän bio';

  @override
  String get noBadgesYet => 'Tunnuksia ei ole vielä ansaittu.';

  @override
  String get supportButton => 'Tuki';

  @override
  String get sendGift => 'Lähetä lahja';

  @override
  String get gift => 'Lahja';

  @override
  String get supportConfirmTitle => 'Support Writer';

  @override
  String get supportConfirmMsg =>
      'Haluatko lähettää kolikoita tukemaan tätä tarinaa?';

  @override
  String get giftSentThanks => 'Kiitos tuestanne! 🎁';

  @override
  String get onlineStatus => 'verkossa';

  @override
  String get offlineStatus => 'Offline-tilassa';

  @override
  String get typingStatus => 'Kirjoitetaan...';

  @override
  String lastSeen(String time) {
    return 'Viimeksi nähty: $time';
  }

  @override
  String get typeSomething => 'Kirjoita jotain...';

  @override
  String get deleteChatTitle => 'Poista Chat';

  @override
  String get deleteChatConfirm =>
      'Tämä keskustelu poistetaan pysyvästi. Oletko varma?';

  @override
  String get blockUserTitle => 'Estä käyttäjä';

  @override
  String get blockUserConfirm => 'Haluatko varmasti estää tämän käyttäjän?';

  @override
  String get muteNotifications => 'Mykistä ilmoitukset';

  @override
  String get unmuteNotifications => 'Poista ilmoitusten mykistys';

  @override
  String get yesterday => 'eilen';

  @override
  String get audioMessage => 'Ääniviesti';

  @override
  String get videoMessage => 'video';

  @override
  String get fileMessage => 'Tiedosto';

  @override
  String get markAllRead => 'Merkitse kaikki luetuiksi';

  @override
  String get clearAll => 'Tyhjennä kaikki';

  @override
  String get notificationSettings => 'Ilmoitusasetukset';

  @override
  String newFollowerNotif(String name) {
    return '$name alkoi seurata sinua.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name piti tarinastasi: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name kommentoi tarinaasi.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Uusi luku';
  }

  @override
  String get systemMessage => 'Järjestelmäviesti';

  @override
  String get earlier => 'Aikaisemmin';

  @override
  String get newNotif => 'Uusi';

  @override
  String get monthlyRank => 'Kuukauden sijoitus';

  @override
  String get allTimeRank => 'Kaikki aika';

  @override
  String get topWriters => 'Parhaat kirjoittajat';

  @override
  String get topReaders => 'Huippulukijat';

  @override
  String get rankColumn => 'Sijoitus';

  @override
  String get scoreColumn => 'Pisteet';

  @override
  String get userColumn => 'Käyttäjä';

  @override
  String get retention => 'Säilytys';

  @override
  String get audience => 'Yleisö';

  @override
  String get avgReadingTime => 'Keskim. Lukuaika';

  @override
  String get readerRetention => 'Lukijan säilyttäminen';

  @override
  String get ageGroups => 'Ikäryhmät';

  @override
  String get dailyReadsTitle => 'Päivittäiset lukemat (viimeiset 14 päivää)';

  @override
  String get noDailyData => 'Ei vielä päivittäisiä tietoja.';

  @override
  String get dailyDataDesc =>
      'Näet tässä päivämääräpohjaisen kaavion lukujen alkaessa.';

  @override
  String get noReadingData => 'Ei vielä lukutietoja.';

  @override
  String get readingDataDesc =>
      'Kaavio tulee näkyviin, kun lukijat lukevat lukuja.';

  @override
  String get realReadingStats => 'Todelliset lukutilastot luvuittain';

  @override
  String get noAudienceData => 'Ei tarpeeksi yleisödataa.';

  @override
  String get audienceDataDesc => 'Tiedot näkyvät yleisön kasvaessa.';

  @override
  String get writerSubscription => 'Kirjailijan tilaus';

  @override
  String get subscribe => 'TILAA';

  @override
  String get subscribed => 'Tilattu';

  @override
  String subscriptionInfo(int amount) {
    return 'Tilaus: $amount kolikoita / kuukausi';
  }

  @override
  String get subscribeConfirm => 'Haluatko tilata?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Tue kirjoittajaa $name tilaamalla kuukausittain.\n\nHinta: $name kolikoita';
  }

  @override
  String get insufficientCoinsSub => 'Riittämätön saldo. Mene kauppaan?';

  @override
  String get subscriptionSuccess => 'Tilaus onnistui!';

  @override
  String get subscriptionRevenue => 'Hyödynnä tuloetuja';

  @override
  String get shareQuote => 'Jaa Lainaus';

  @override
  String get shareAsImage => 'Jaa kuvana';

  @override
  String get shareOnInstagram => 'Jaa';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Lainaus käyttäjältä $storyTitle...';
  }

  @override
  String get codexOriginal => 'KOODEKSI ALKUPERÄINEN';

  @override
  String get subscriptionApply => 'Tilaajan tekijäsovellus';

  @override
  String get subscriptionActive => 'Tilaus aktiivinen';

  @override
  String get subscriptionPending => 'Tilaushakemus vireillä';

  @override
  String get subscriptionDialogTitle => 'TILAUSHAKEMUS';

  @override
  String get subscriptionRequirementMsg =>
      'Jotta voit ansaita tuloja ja avata tilauksia, sinun on täytettävä:';

  @override
  String get subscriptionRequirement1 => 'Julkaise vähintään 1 kirja';

  @override
  String get subscriptionRequirement2 => '10 000 lukukertaa yhteensä';

  @override
  String get verificationRequirement3 => '1000 seuraajaa';

  @override
  String get verificationRequirementMsg =>
      'Vahvistettua merkkiä (sininen rasti) varten sinun on täytettävä:';

  @override
  String get verificationApply => 'Tilin vahvistussovellus';

  @override
  String get verificationPending => 'Vahvistushakemus vireillä';

  @override
  String get verificationActive => 'Vahvistettu tili';

  @override
  String get sendApplication => 'LÄHETÄ HAKEMUS';

  @override
  String get cleanupFeatured => 'PUHDISTUS VIRHEELLISET TIEDOT';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Puhdistettu $count virheellistä merkintää.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Tilaa $name!';
  }

  @override
  String get subscribeBenefit =>
      'Käytä eksklusiivista sisältöä ja tue kirjoittajaasi.';

  @override
  String get startSubscription => 'ALOITA TILAUS';

  @override
  String get searchPlaceholder => 'Hae kirjaa tai kirjailijaa...';

  @override
  String get noResultsFound => 'Tuloksia ei löytynyt';

  @override
  String get offlineSyncError => 'Offline-tietojen synkronointi epäonnistui.';

  @override
  String get minWithdrawLimit => 'Pienin kotiutusraja';

  @override
  String get minWithdrawLimitShort => 'Min. vetäytyä';

  @override
  String get insufficientLimit => 'Riittämätön raja';

  @override
  String get giftAndSales => 'Lahjat ja kappalemyynti';

  @override
  String get subscriptionEarnings => 'Tilaustulot';

  @override
  String get grossEarnings => 'Bruttotulot:';

  @override
  String get deductionRate => 'Vähennysprosentti:';

  @override
  String get netEarnings => 'Nettotulos:';

  @override
  String get subscriptionIncome => 'Tilaustulot';

  @override
  String get chapterSaleIncome => 'Luku Myyntitulot';

  @override
  String get unknownReader => 'Tuntematon lukija';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / Lompakon tunnus';

  @override
  String get sponsoredAd => 'Sponsoroitu mainos';

  @override
  String get adDescription => 'Poista mainokset hankkimalla Premium!';

  @override
  String get lookNow => 'Tarkista nyt';

  @override
  String crossedPathMsg(String roadName) {
    return 'Ylitit polut paikassa $roadName';
  }

  @override
  String get reportUser => 'Ilmoita käyttäjä';

  @override
  String get reportReasonDesc => 'Kerro syysi:';

  @override
  String get reason => 'Syy...';

  @override
  String get userUnblocked => 'Käyttäjän esto kumottu.';

  @override
  String get youBlockedThisUser =>
      'Olet estänyt tämän käyttäjän. Viestiä ei voi lähettää.';

  @override
  String get editMessage => 'Muokkaa';

  @override
  String get deleteMessage => 'Poista viesti';

  @override
  String get replyMessage => 'Vastaa';

  @override
  String get messageDeleted => 'Tämä viesti poistettiin';

  @override
  String get messageEdited => '(muokattu)';

  @override
  String get you => 'sinä';

  @override
  String get privacyPolicyTitle => 'Tietosuojakäytäntö';

  @override
  String get termsOfUseTitle => 'Käyttöehdot';

  @override
  String get privacyPolicyContent =>
      'TIETOSUOJAKÄYTTÖ JA TIETOSUOJA\nViimeksi päivitetty: 27. joulukuuta 2025\n\n1. JOHDANTO\nCodex (\"Sovellus\", \"Me\") on sitoutunut suojaamaan käyttäjiemme (\"Käyttäjä\", \"Sinä\") yksityisyyttä. Tämä tietosuojakäytäntö selittää yksityiskohtaisesti, kuinka henkilötietojasi kerätään, käsitellään, tallennetaan ja jaetaan, kun käytät mobiilisovellustamme.\n\n2. KERÄTYT TIEDOT\nPalvelujemme tarjoamiseksi ja parantamiseksi keräämme seuraavan tyyppisiä tietoja:\n\nA. Antamasi tiedot:\n• Tilitiedot: Rekisteröinnin yhteydessä annettu sähköpostiosoite, käyttäjätunnus, salasana (salattu) ja profiilikuva.\n• User Content (UGC): kirjoitetut tarinat, kirjat, lukujen sisältö, kommentit, tekstin sisäiset kommentit ja luodut lukulistat.\n• Viestintä: Kirjeenvaihto tukitiimimme kanssa.\n\nB. Automaattisesti kerätyt tiedot:\n• Laitetiedot: Laitteen malli, käyttöjärjestelmän versio, yksilölliset laitetunnisteet (Device ID), IP-osoite.\n• Käyttötiedot: Lukemisen kesto, katsotut sivut, napsautukset, vuorovaikutukset ja sovelluksen sisäinen navigointihistoria.\n• Sijaintitiedot: Yleisiä sijaintitietoja (maa/kaupunkitaso) voidaan käyttää analytiikkaan (ei tarkkaa GPS-seurantaa).\n\n3. TIETOJEN KÄYTÖN TARKOITUS\nKäytämme kerättyjä tietoja seuraaviin tarkoituksiin:\n• Palvelun tarjoaminen: Tarjoaa ydinominaisuuksia (tarinoiden lukeminen/kirjoittaminen).\n• Mukauttaminen: Voit suositella kiinnostuksen kohteidesi mukaisia ​​kirjoja ja näyttää osuvia mainoksia.\n• Suojaus: Voit estää petoksia estämällä roskapostisisällön ja turvaamalla tilin käytön.\n• Analytics: Sovelluksen suorituskyvyn mittaamiseen ja virheiden korjaamiseen.\n• Lailliset velvoitteet: Vastaa oikeudellisiin pyyntöihin.\n\n4. KOLMANNEN OSAPUOLEN PALVELUT JA JAKAMINEN\nTietosi voidaan jakaa seuraavien luotettavien kolmannen osapuolen palveluntarjoajien kanssa sovellusten käyttöä varten:\n\n• Google Firebase:\n  - Todennus: Turvalliseen henkilöllisyyden todentamiseen.\n  - Firestore & Storage: Tietojen ja kuvien tallentamiseen pilveen.\n  - Analyysi: Anonyymisti analysoidaksesi käyttötilastoja.\n  - Crashlytics: Tarkastella sovelluksen kaatumisraportteja.\n\n• Google AdMob:\n  - Käyttää laitetunnisteita (mainostunnusta) räätälöityjen mainosten näyttämiseen sovelluksessa.\n\n5. TIETOTURVA\nTietosi on suojattu alan standardien mukaisilla suojausprotokollalla (SSL/TLS-salaus) ja tallennettu suojatuille Firebase-palvelimille. Mitään Internetin kautta tapahtuvaa lähetystä ei kuitenkaan voida taata 100-prosenttisesti turvallisesti.\n\n6. LASTEN YKSITYISYYDEN SUOJA\nSovelluksemme ei ole tarkoitettu alle 13-vuotiaille lapsille. Jos huomaamme, että olemme tietoisesti keränneet henkilötietoja alle 13-vuotiaalta lapselta, poistamme ne välittömästi.\n\n7. TIETOJEN POISTAMINEN (TILIN POISTAMINEN)\nKäyttäjät voivat poistaa tilinsä ja kaikki henkilökohtaiset tietonsa pysyvästi milloin tahansa käyttämällä asetusten Poista tili -vaihtoehtoa. Poistoprosessi on peruuttamaton, ja kaikki sisältö (tarinat, kommentit) poistetaan tietokannasta tai anonymisoidaan.\n\n8. OTA YHTEYTTÄ\nJos sinulla on kysyttävää tästä käytännöstä, ota meihin yhteyttä:\nSähköposti: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'KÄYTTÖEHDOT (EULA)\nViimeksi päivitetty: 27. joulukuuta 2025\n\n1. PUOLET JA HYVÄKSYMINEN\nNämä käyttöehdot ovat sitova sopimus jokaisen Codex-sovelluksen (\"Käyttäjä\") ja Codexin (\"Yritys\") lataavan ja käyttävän välillä. Käyttämällä sovellusta hyväksyt nämä ehdot.\n\n2. TILIN TURVALLISUUS\n• Käyttäjät ovat henkilökohtaisesti vastuussa tilinsä turvallisuudesta.\n• Salasanan jakaminen on ehdottomasti kielletty.\n• Tilien luominen muiden puolesta tai toisena henkilönä esiintyvien tilien luominen ei ole sallittua.\n\n3. SISÄLTÖKÄYTTÖ JA KÄYTTÄJÄT (UGC)\nCodexin avulla käyttäjät voivat tuottaa sisältöä. Seuraavat toimet ovat ANTAVASTI KIELLETTY ja johtavat pysyvään tilin sulkemiseen (kieltoon):\n\nA. Kielletty sisältö:\n• Vihapuhe: Rotuun, uskontoon, sukupuoleen, seksuaaliseen suuntautumiseen tai etniseen alkuperään perustuva syrjintä ja loukkaus.\n• Väkivalta ja kiusaaminen: uhkaukset, häirintä, itsemurhakannustaminen tai äärimmäistä väkivaltaa sisältävät tekstit.\n• Pornografia: Selkeä seksuaalinen materiaali ja mikä tahansa sisältö, johon liittyy lasten hyväksikäyttöä.\n• Laiton toiminta: huumekauppa, aseiden myynti tai rikollisuuteen yllyttäminen.\n\nB. Roskaposti ja manipulointi:\n• Toistuvat kommentit, väärennetyt lukumäärät tai järjestelmän manipulointi.\n\n4. IMMATERIAALINEN OMAISUUS JA TEKIJÄNOIKEUDET\n• Tekijänoikeudet: Codexiin kirjoitettujen tarinoiden ja kirjojen tekijänoikeudet KULUVAT 100 % SINULLE. Codex ei vaadi omistusoikeutta työösi.\n• Lisenssi myönnetään: lataamalla sisältöä sovellukseen myönnät Codexille maailmanlaajuisen, rojaltivapaan lisenssin näyttää, julkaista, mainostaa ja tallentaa tätä sisältöä sovelluksessa.\n• Tekijänoikeusrikkomus: Toisen henkilön teoksen kopioiminen ilman lupaa (plagiointi) on kiellettyä. Tekijänoikeuksia loukkaava sisältö poistetaan ja toistuvien rikkojien tilit suljetaan.\n\n5. TILAUS JA VIRTUAALISET TUOTTEET (KOLIKKO)\n• Kolikkojärjestelmä: Sovelluksessa ostetut \"kolikot\" ovat virtuaalisia tuotteita eivätkä oikeaa valuuttaa.\n• Hyvityskäytäntö: Digitaalisten tuotteiden luonteen vuoksi kolikoiden ostoja ei palauteta.\n• Ansiomalli: Tekijät voivat pyytää tilausjärjestelmän kautta ansaittuja maksuja Codexin asettamien sääntöjen ja kynnysten puitteissa.\n\n6. VASTUUVAPAUSLAUSEKE\nSovellus toimitetaan \"SELLAISENAAN\". Codex ei takaa keskeytymätöntä tai virheetöntä toimintaa tai tietosuojaa kaikilta häviöiltä. Codex ei ole vastuussa käyttäjien jakamasta sisällöstä.\n\n7. MUUTOKSET\nCodex pidättää oikeuden päivittää näitä ehtoja milloin tahansa. Tärkeimmistä muutoksista ilmoitetaan hakemuksessa.';

  @override
  String get genreTraveler => 'Genre Traveler';

  @override
  String get marathonRunner => 'Maratonin juoksija';

  @override
  String get speedReader => 'Pikalukija';

  @override
  String get libraryWorm => 'Kirjastomato';

  @override
  String get loyalReader => 'Uskollinen lukija';

  @override
  String get consistencyKing => 'Johdonmukaisuuden kuningas';

  @override
  String get bestSeller => 'Paras myyjä';

  @override
  String get lordOfWords => 'Sanojen Herra';

  @override
  String get firstStep => 'Ensimmäinen askel';

  @override
  String get sharer => 'Jakaja';

  @override
  String get patron => 'Suojelija';

  @override
  String get founder => 'Perustajajäsen';

  @override
  String get level => 'Taso';

  @override
  String get locked => 'LUKITTU';

  @override
  String get writersOfTheDay => 'Päivän kirjoittajat';

  @override
  String get noCommentsYet => 'Ei vielä kommentteja.';

  @override
  String get storyWorld => 'Tarinoiden maailma';

  @override
  String get exploreStoryWorld => 'Tutustu tarinamaailmaan';

  @override
  String get worldAndGlossary => 'Maailma ja sanasto';

  @override
  String get timeline => 'Aikajana';

  @override
  String get addCharacter => 'Lisää hahmo';

  @override
  String get editCharacter => 'Muokkaa merkkiä';

  @override
  String get charNameLabel => 'Nimi';

  @override
  String get charRoleLabel => 'Rooli (esim. päähenkilö)';

  @override
  String get charDescLabel => 'Ominaisuudet/Persoonallisuus';

  @override
  String get noCharactersYet => 'Merkkejä ei ole vielä lisätty.';

  @override
  String get unnamed => 'Nimetön';

  @override
  String get newEntry => 'Uusi merkintä';

  @override
  String get termNameLabel => 'Termin nimi';

  @override
  String get descriptionLabel => 'Kuvaus';

  @override
  String get typeLocation => 'Sijainti';

  @override
  String get typeTerm => 'Termi';

  @override
  String get typeLocationLabel => 'Sijainti';

  @override
  String get typeTermLabel => 'Termi';

  @override
  String get typeItem => 'Tuote';

  @override
  String get typeMagic => 'Taikuutta';

  @override
  String get noDescription => 'Ei kuvausta.';

  @override
  String get addEvent => 'Lisää tapahtuma';

  @override
  String get eventHint => 'Tapahtumavinkki';

  @override
  String get addToPlaylist => 'Lisää listaan';

  @override
  String get createPlaylist => 'Luo uusi luettelo';

  @override
  String get playlistNameHint => 'Luettelon nimi (esim. parhaat kauhutarinat)';

  @override
  String get noPlaylists => 'Sinulla ei ole luetteloita.';

  @override
  String get noPublicPlaylists => 'Ei julkisia luetteloita tälle käyttäjälle.';

  @override
  String get addedToPlaylist => 'Lisätty luetteloon';

  @override
  String get removedFromPlaylist => 'Poistettu luettelosta';

  @override
  String get deletePlaylistQuestion =>
      'Haluatko varmasti poistaa tämän luettelon?';

  @override
  String get discussionTitle => 'Keskustelut';

  @override
  String get discussionPlaceholder => 'Jaa ajatuksesi...';

  @override
  String get globalFeed => 'Maailmanlaajuinen';

  @override
  String get followingFeed => 'Seurataan';

  @override
  String get repost => 'Lähetä uudelleen';

  @override
  String get reply => 'Vastaa';

  @override
  String get loadMore => 'Lataa lisää';

  @override
  String characterLimit(int count) {
    return 'Jäljellä: $count';
  }

  @override
  String get reposted => 'Lähetetty uudelleen';

  @override
  String get discussionDetailTitle => 'Keskustelun yksityiskohdat';

  @override
  String get discussionDeleted => 'Tämä keskustelu on poistettu.';

  @override
  String get commentsTitle => 'Kommentit';

  @override
  String get noComments => 'Ei vielä kommentteja.';

  @override
  String get writeComment => 'Kirjoita kommentti...';

  @override
  String replyingTo(String userName) {
    return 'Vastataan viestiin $userName';
  }

  @override
  String get hintReply => 'Kirjoita vastaus...';

  @override
  String get hintComment => 'Kirjoita kommentti...';

  @override
  String get selectStory => 'Valitse Tarina';

  @override
  String get searchBook => 'Hae kirjaa...';

  @override
  String get noResults => 'Ei tuloksia.';

  @override
  String get anonymous => 'Nimetön';

  @override
  String get emptyFollowing => 'Seuraava syöte on tyhjä.';

  @override
  String get quoteShared => 'Lainaus jaettu!';

  @override
  String get quote => 'Lainaus';

  @override
  String get quoteSubtitle => 'Jaa kommentilla';

  @override
  String get reportReason => 'Ilmoita syy...';

  @override
  String get writeSomething => 'Kirjoita jotain...';

  @override
  String get authorLabel => 'Tekijä';

  @override
  String get readButton => 'LUE';

  @override
  String shareText(String content) {
    return '$content \n\nJaettu Codex-sovelluksessa.';
  }

  @override
  String get timeJustNow => 'Juuri nyt';

  @override
  String timeMinutes(int count) {
    return '$count minuuttia sitten';
  }

  @override
  String timeHours(int count) {
    return '$count tuntia sitten';
  }

  @override
  String timeDays(int count) {
    return '$count päivää sitten';
  }

  @override
  String get popularSearches => 'Suositut haut';

  @override
  String get discussionsTab => 'Keskustelut';

  @override
  String get booksTab => 'Kirjat';

  @override
  String get noDiscussionFound => 'Vastaavaa keskustelua ei löytynyt.';

  @override
  String get incomeSection => 'Tulot';

  @override
  String get blockUser => 'Estetyt käyttäjät';

  @override
  String get noBlockedUsers => 'Ei estettyjä käyttäjiä.';

  @override
  String get unblockSuccess => 'Käyttäjän esto kumottu.';

  @override
  String get userBlocked => 'Käyttäjä estetty';

  @override
  String get reportSent => 'Raportti lähetetty.';

  @override
  String get userBlockedDescription =>
      'Et voi tarkastella tätä profiilia, koska olet estänyt tämän käyttäjän.';

  @override
  String get unblockUserCapital => 'AVAA ESTO';

  @override
  String get addToList => 'Lisää listaan';

  @override
  String get createNewList => 'Luo uusi luettelo';

  @override
  String get listNameHint => 'Luettelon nimi (esim. surulliset tarinat)';

  @override
  String get noListsYet => 'Sinulla ei ole vielä luetteloita.';

  @override
  String get untitledList => 'Nimetön lista';

  @override
  String get seeAll => 'Katso kaikki';

  @override
  String get noTrendingTags => 'Ei vielä trendikkäitä tunnisteita';

  @override
  String get quickSearch => 'Pikahaku';

  @override
  String get trendingTitle => 'Trendissä sinulle';

  @override
  String get confirmPassword => 'Vahvista uusi salasana';

  @override
  String get passwordsDoNotMatch => 'Salasanat eivät täsmää.';

  @override
  String get usernameAlreadyExists =>
      'Käyttäjätunnus on jo varattu, kokeile toista.';

  @override
  String get googleAccountRestored => 'Vanha tili palautettu onnistuneesti.';

  @override
  String get ageRequiredForGoogle => 'Valitse syntymäaika jatkaaksesi.';

  @override
  String get emailAlreadyInUse => 'Sähköposti on jo käytössä.';

  @override
  String get weakPassword => 'Salasana liian heikko.';

  @override
  String get passwordWrong => 'Väärä salasana';

  @override
  String get logoutConfirmation => 'Haluatko varmasti kirjautua ulos?';

  @override
  String get pioneerBadge => 'Pioneeri';

  @override
  String get pioneerBadgeDesc => 'Codexin varhainen jäsen';

  @override
  String registrationRank(int rank) {
    return 'Rekisteröinnin sijoitus: $rank';
  }

  @override
  String get verifiedBadge => 'Vahvistettu';

  @override
  String get verifiedBadgeDesc => 'Vahvistettu kirjoittaja';

  @override
  String get wordHunterDesc => 'Löytyi 10 000 sanaa';

  @override
  String get chapterBeastDesc => 'Lue 50 lukua';

  @override
  String get genreTravelerDesc => 'Lue viidessä eri genressä';

  @override
  String get marathonRunnerDesc => 'Lue 3 tuntia taukoamatta';

  @override
  String get speedReaderDesc => 'Kirja valmistui yhdessä päivässä';

  @override
  String get libraryWormDesc => '20 kirjaa lisätty kirjastoon';

  @override
  String get loyalReaderDesc => 'Kirjautunut sisään 7 päivää peräkkäin';

  @override
  String get consistencyKingDesc => 'Kirjoitin joka päivä kuukauden ajan';

  @override
  String get bestSellerDesc => 'Saavutti 1000 lukijaa';

  @override
  String get lordOfWordsDesc => 'Kirjoitti yli 100 000 sanaa';

  @override
  String get firstStepDesc => 'Julkaistu ensimmäinen tarina';

  @override
  String get sharerDesc => 'Jakoi 10 tarinaa ystävien kanssa';

  @override
  String get patronDesc => 'Tuki kirjailijaa kolikoilla';

  @override
  String get founderDesc => 'Yksi 100 ensimmäisestä jäsenestä';

  @override
  String get like => 'Kuten';

  @override
  String get nope => 'Ei';

  @override
  String get superLike => 'Super Tykkää';

  @override
  String get swipeLimitReached => 'Päivittäinen pyyhkäisyraja saavutettu!';

  @override
  String get hour => 'tunti';

  @override
  String get minute => 'min';

  @override
  String get second => 'sek';

  @override
  String get charImageLabel => 'Hahmon kuva';

  @override
  String get editEntry => 'Muokkaa merkintää';

  @override
  String get type => 'Kirjoita';

  @override
  String get noEntriesYet => 'Ei vielä merkintöjä.';

  @override
  String get editEvent => 'Muokkaa tapahtumaa';

  @override
  String get noEventsYet => 'Ei tapahtumia vielä.';

  @override
  String get search => 'Etsi';

  @override
  String get matureContentInfo =>
      'Sisältääkö tämä tarina aikuisille suunnattua sisältöä (väkivaltaa, slangia tai seksuaalisuutta)?';

  @override
  String get freeChaptersCount => 'Ilmaisten lukujen määrä';

  @override
  String get storyTitleHint => 'Anna tarinallesi otsikko...';

  @override
  String get freeChaptersCountLabel => 'Ilmaisten lukujen määrä';

  @override
  String get storySummaryHint => 'Kirjoita lyhyt yhteenveto lukijoille.';

  @override
  String get trending => 'Trendaavat';

  @override
  String get newLabel => 'UUTTA';

  @override
  String get mostPopularWork => 'Suosituin työ';

  @override
  String get joinedAt => 'Liittyi klo';

  @override
  String get socialMedia => 'Sosiaalinen media';

  @override
  String get months => 'kuukautta';

  @override
  String get paymentMethodInfo => 'Maksutavan tiedot';

  @override
  String get paymentMethodHint => 'Valitse tai lisää maksutapa';

  @override
  String get systemDeduction => 'Järjestelmän vähennys';

  @override
  String get popularFeed => 'Suosittu syöte';

  @override
  String get discussionSearchHint => 'Hae kirjaa, aihetta tai tunnistetta...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Katso $count vastausta',
      one: 'Katso 1 vastaus',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tarinaa',
      one: '1 Tarina',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Katso \'$name\' -luettelo! Sisältää $name tarinaa.';
  }

  @override
  String get sharePost => 'Jaa';

  @override
  String get noDiscussions => 'Hiljaista täällä. Riko hiljaisuus!';

  @override
  String get social => 'Sosiaalinen';

  @override
  String get system => 'Järjestelmä';

  @override
  String get notificationsTitle => 'Ilmoitukset';

  @override
  String get unblockUser => 'Kumoa esto';

  @override
  String get charactersLabel => 'Hahmot';

  @override
  String get today => 'Tänään';

  @override
  String get startDiscussion => 'Aloita keskustelu';

  @override
  String get reportPost => 'Raportoi';

  @override
  String get legalSection => 'Laillinen';

  @override
  String get noTrending => 'Ei trendejä vielä';

  @override
  String get amount => 'Summa';

  @override
  String get invalidFeaturedCleared =>
      'Virheelliset suositellut merkinnät puhdistettu.';

  @override
  String get blockConfirmation => 'Haluatko varmasti estää tämän käyttäjän?';

  @override
  String get recommendationsForYou => 'Suosituksia sinulle';

  @override
  String get noRecommendations => 'Ei vielä suosituksia.';

  @override
  String get noStoriesFound => 'Tarinoita ei löytynyt.';

  @override
  String get users => 'Käyttäjät';

  @override
  String get searchForUsers => 'Hae käyttäjiä kirjoittamalla...';

  @override
  String get noUsersFound => 'Käyttäjiä ei löytynyt.';

  @override
  String get requests => 'Pyynnöt';

  @override
  String get matches => 'Ottelut';

  @override
  String get noMatchesYet => 'Ei otteluita vielä.';

  @override
  String get selected => 'Valittu';

  @override
  String get mostLikedChapter => 'Suosituin luku';

  @override
  String get cantMessage => 'Viestiä ei voi lähettää';

  @override
  String get copy => 'Kopioi';

  @override
  String get addSection => 'Lisää osio';

  @override
  String get popularTags => 'Suositut tunnisteet';

  @override
  String get writerStats => 'Kirjoittajan tilastot';

  @override
  String get mustLogin => 'Sinun täytyy kirjautua sisään';

  @override
  String get readyToExploreWorld => 'Oletko valmis tutkimaan uusia maailmoja?';

  @override
  String get viewWorld => 'Näytä Maailma';

  @override
  String get resume => 'Jatka';

  @override
  String get finish => 'Valmis';

  @override
  String get tags => 'Tunnisteet';

  @override
  String get adultContentWarning =>
      'Varoitus aikuisille suunnatusta sisällöstä (18+)';

  @override
  String get freeChapters => 'Ilmaiset luvut';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Käyttäjä';

  @override
  String get photoSent => '📸 Kuva lähetetty';

  @override
  String get photoMessage2 => '📸 Kuva';

  @override
  String get contentLoadError => 'Virhe ladattaessa sisältöä.';

  @override
  String get paymentError => 'Maksuvirhe';

  @override
  String get errorGeneric => 'Virhe';

  @override
  String get storyLanguage => 'Tarinan kieli';

  @override
  String get contentLanguagePref => 'Sisällön kieliasetus';

  @override
  String get contentLangDesc =>
      'Minkä kielen sisältöä haluaisit nähdä Tutki-sivulla?';

  @override
  String get contentSection => 'SISÄLTÖ';

  @override
  String get chinese => 'kiinalainen';

  @override
  String get hindi => 'hindi';

  @override
  String get portuguese => 'portugali';

  @override
  String get japanese => 'japanilainen';

  @override
  String get arabic => 'arabia';

  @override
  String get korean => 'korealainen';

  @override
  String get sendFeedback => 'Lähetä palautetta';

  @override
  String get feedbackPlaceholder => 'Kirjoita virhe, ehdotus tai valitus...';

  @override
  String get feedbackSent => 'Viesti lähetetty!';

  @override
  String get noFeedback => 'Ei viestejä vielä.';

  @override
  String get writeReply => 'Kirjoita vastauksesi...';

  @override
  String get replySent => 'Vastaus lähetetty!';

  @override
  String get systemAndFeedback => 'Järjestelmä';

  @override
  String get signature => 'Allekirjoitus';

  @override
  String get codexTeam => 'CODEX-tiimi';

  @override
  String get feedbackTitle => 'Palaute';

  @override
  String get feedbackSubtitle => 'Haluaisimme kuulla sinusta!';

  @override
  String get feedbackHint => 'Kirjoita palautteesi tähän...';

  @override
  String get feedbackError =>
      'Palautetta ei voitu lähettää. Yritä myöhemmin uudelleen.';

  @override
  String get feedbackTypeLabel => 'Palautteen tyyppi';

  @override
  String get bugReport => 'Virheraportti';

  @override
  String get featureRequest => 'Ominaisuuspyyntö';

  @override
  String get generalFeedback => 'Yleinen palaute';

  @override
  String get selectFeedbackType => 'Valitse palautteen tyyppi';

  @override
  String get feedbackTypeRequired => 'Palautteen tyyppi vaaditaan.';

  @override
  String get yourMessage => 'Viestisi';

  @override
  String get adminReply => 'Admin vastaus';

  @override
  String get waitingForReply => 'Vastausta odotellessa...';

  @override
  String get updateAvailableTitle => 'Uusi päivitys saatavilla!';

  @override
  String get updateAvailableDesc =>
      'Lataa päivitys saadaksesi paremman kokemuksen ja uusia ominaisuuksia.';

  @override
  String get updateRequiredDesc =>
      'Sinun on asennettava tämä päivitys jatkaaksesi sovelluksen käyttöä.';

  @override
  String get updateNowButton => 'Päivitä nyt';

  @override
  String get updateLaterButton => 'Myöhemmin';

  @override
  String get updateRequiredWarning => 'Tämä päivitys vaaditaan';

  @override
  String get tutorialHomeWalletTitle => 'Lompakko ja kauppa';

  @override
  String get tutorialHomeWalletDesc =>
      'Katso Codex Coin saldosi ja osta uusia kolikoita kaupasta.';

  @override
  String get tutorialHomeNotificationsTitle => 'Ilmoitukset';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Saat välittömiä ilmoituksia tarinoistasi ja uusista seuraajistasi.';

  @override
  String get tutorialHomeChatTitle => 'Viestit';

  @override
  String get tutorialHomeChatDesc =>
      'Viesti muiden kirjoittajien ja lukijoiden kanssa.';

  @override
  String get tutorialHomeForumTitle => 'Foorumi ja keskustelu';

  @override
  String get tutorialHomeForumDesc =>
      'Käytä tätä vuorovaikutukseen yhteisön kanssa ja keskusteluun aiheista.';

  @override
  String get tutorialHomeWriteTitle => 'Kirjoita tarina';

  @override
  String get tutorialHomeWriteDesc =>
      'Napsauta tätä painiketta luodaksesi oman tarinasi ja kertoaksesi siitä maailmalle.';

  @override
  String get tutorialHomeProfileTitle => 'Oma profiili';

  @override
  String get tutorialHomeProfileDesc =>
      'Siirry tänne hallitaksesi tarinoitasi ja profiiliasetuksiasi.';

  @override
  String get tutorialHomeMatchTitle => 'Writer Match';

  @override
  String get tutorialHomeMatchDesc =>
      'Käytä tätä painiketta löytääksesi uusia kirjoittajia ja löytääksesi heidän kanssaan! Yritetään.';

  @override
  String get tutorialChatNewMsgTitle => 'Uusi viesti';

  @override
  String get tutorialChatNewMsgDesc => 'Aloita uusi chat tästä.';

  @override
  String get tutorialChatSearchTitle => 'Etsi';

  @override
  String get tutorialChatSearchDesc =>
      'Tee hakuja olemassa olevista keskusteluistasi.';

  @override
  String get tutorialProfileEditTitle => 'Muokkaa profiilia';

  @override
  String get tutorialProfileEditDesc =>
      'Päivitä bio, käyttäjätunnus ja profiilikuvasi täällä.';

  @override
  String get tutorialProfileSettingsTitle => 'Asetukset';

  @override
  String get tutorialProfileSettingsDesc =>
      'Hallitse sovellusasetuksia, tietosuoja-asetuksia ja teemaa täällä.';

  @override
  String get tutorialSearchTitle => 'Kattava haku';

  @override
  String get tutorialSearchDesc =>
      'Hae tarinan nimen, kirjoittajan tai avainsanojen perusteella.';

  @override
  String get tutorialSearchCategoriesTitle => 'Luokat';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Suodata tarinoita valitsemalla sinua kiinnostavia genrejä.';

  @override
  String get tutorialDiscussionTitle => 'Keskustelun aiheet';

  @override
  String get tutorialDiscussionDesc =>
      'Katso nykyiset keskustelut, joissa voit olla vuorovaikutuksessa yhteisön kanssa.';

  @override
  String get tutorialDiscussionAddTitle => 'Avaa Uusi aihe';

  @override
  String get tutorialDiscussionAddDesc =>
      'Käytä tätä painiketta aloittaaksesi oman keskustelun aiheesi.';

  @override
  String get tutorialCoinPackagesTitle => 'Codex-kolikkopaketit';

  @override
  String get tutorialCoinPackagesDesc =>
      'Hanki kolikoita päästäksesi käsiksi alkuperäisiin tarinoihin ja tukemaan kirjoittajia.';

  @override
  String get tutorialCoinFreeTitle => 'Ilmainen kolikko';

  @override
  String get tutorialCoinFreeDesc =>
      'Ansaitse ilmaisia kolikoita katsomalla mainoksia tai päivittäisiä bonuksia.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Sijoitussuodattimet';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Katso viikon, kuukauden tai kaikkien aikojen parhaat.';

  @override
  String get tutorialLeaderboardListTitle => 'Podium';

  @override
  String get tutorialLeaderboardListDesc =>
      'Tutustu sovelluksen suosituimpiin kirjailijoihin ja tarinoihin.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Tarinan kansi';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Lataa vaikuttava kansikuva tehdäksesi lukijoihin vaikutuksen.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Tarinan yksityiskohdat';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Määrittele tarinasi asettamalla otsikko, yhteenveto ja genret.';

  @override
  String get tutorialWriteStatsTitle => 'Kirjoittajan tilastot';

  @override
  String get tutorialWriteStatsDesc =>
      'Seuraa tarinojesi kokonaislukuja, tykkäyksiä ja seuraajia täällä.';

  @override
  String get tutorialWriteCreateTitle => 'Luo uusi tarina';

  @override
  String get tutorialWriteCreateDesc =>
      'Päästä mielikuvituksesi valloilleen! Käytä tätä painiketta aloittaaksesi uuden tarinan kirjoittamisen.';

  @override
  String get tutorialReadingSettingsTitle => 'Ulkoasuasetukset';

  @override
  String get tutorialReadingSettingsDesc =>
      'Säädä fontin kokoa, tyyppiä ja taustaväriä haluamallasi tavalla.';

  @override
  String get tutorialReadingTtsTitle => 'Äänen lukeminen';

  @override
  String get tutorialReadingTtsDesc =>
      'Haluatko kuunnella tarinaa? Aloita äänen lukeminen tällä painikkeella.';

  @override
  String get tutorialReadingLikeTitle => 'Tykkää ja Kommentoi';

  @override
  String get tutorialReadingLikeDesc =>
      'Tykkää tarinasta tukeaksesi kirjoittajaa ja jaa ajatuksia kommenteissa.';

  @override
  String get tutorialMatchCardTitle => 'Kirjoittajakortit';

  @override
  String get tutorialMatchCardDesc =>
      'Katso kirjailijaprofiilit ja suosittuja tarinoita täältä.';

  @override
  String get tutorialMatchLikeTitle => 'Kuten';

  @override
  String get tutorialMatchLikeDesc =>
      'Pyyhkäise oikealle tai paina tätä painiketta pitääksesi kirjoittajasta.';

  @override
  String get tutorialMatchDislikeTitle => 'Pass';

  @override
  String get tutorialMatchDislikeDesc =>
      'Pyyhkäise vasemmalle tai paina tätä painiketta, jos et ole kiinnostunut.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Super Tykkää';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'tykännyt paljon? Super Halu saada huomiota!';

  @override
  String get tutorialSkip => 'OHITA';

  @override
  String get tutorialContinueReadingTitle => 'Jatka lukemista';

  @override
  String get tutorialContinueReadingDesc =>
      'Jatka tarinoitasi siitä, mihin jäit.';

  @override
  String get tutorialStoryCardsTitle => 'Tarinakortit';

  @override
  String get tutorialStoryCardsDesc =>
      'Aloita lukeminen tai katso tiedot napauttamalla.';

  @override
  String get tutorialLibraryTitle => 'Kirjastosi';

  @override
  String get tutorialLibraryDesc =>
      'Käytä tallennettuja tarinoita, latauksia ja lukulistoja täällä.';

  @override
  String get tutorialMenuSettingsTitle => 'Valikko ja Asetukset';

  @override
  String get tutorialMenuSettingsDesc =>
      'Löydät asetukset, teemavaihtoehdot, tulostaulukot ja paljon muuta tästä valikosta.';

  @override
  String get tutorialWelcomeTitle => 'Tervetuloa Codexiin!';

  @override
  String get tutorialWelcomeDesc =>
      'Esittelemme sinulle sovelluksen. Napauta mitä tahansa jatkaaksesi tai ohittaaksesi kiertomatkan.';

  @override
  String get totalLabel => 'yhteensä';

  @override
  String get reactionsLabel => 'Reaktiot';

  @override
  String get voiceNotesLabel => 'Äänimuistiinpanot';

  @override
  String get recordLabel => 'Record';

  @override
  String get noVoiceNotes => 'Ei äänimuistiinpanoja vielä';

  @override
  String get firstVoiceNotePrompt => 'Jätä ensimmäinen äänimuistiinpano!';

  @override
  String get microphonePermissionRequired => 'Mikrofonilupa vaaditaan';

  @override
  String get saveVoiceNote => 'Tallenna äänimuistiinpano';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Äänitallenne kappaleelle $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Max $time';
  }

  @override
  String get startRecordingPrompt =>
      'Aloita tallennus napauttamalla painiketta';

  @override
  String get voiceNoteUploadError => 'Äänimuistiinpanon lataus epäonnistui';

  @override
  String get report => 'Raportoi';

  @override
  String get podcastStudio => 'Podcast-studio';

  @override
  String get soundEffects => 'Äänitehosteet';

  @override
  String get startNarrationPrompt =>
      'Aloita luvun selostaminen napauttamalla tallennuspainiketta';

  @override
  String get narrationUploading => 'Selostusta ladataan...';

  @override
  String get narrationUploadSuccess => 'Lähetys onnistui!';

  @override
  String get narrationUploadError => 'Lataus epäonnistui';

  @override
  String get selectNarration => 'Valitse Selostus';

  @override
  String narratorLabel(String name) {
    return 'Lukija: $name';
  }

  @override
  String get noNarrations => 'Ei vielä selostuksia';

  @override
  String get firstNarrationPrompt => 'Nauhoita ensimmäinen äänikirja!';

  @override
  String get pendingNarrationsEmpty => 'Ei odottavia kertomuksia';

  @override
  String get approve => 'Hyväksy';

  @override
  String get nowPlaying => 'NYT PELAAN';

  @override
  String get sleepTimer => 'Uniajastin';

  @override
  String minutesLabel(int minutes) {
    return '$minutes minuuttia';
  }

  @override
  String get endOfChapter => 'Luvun loppu';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Pysäytä $minutes minuutin kuluttua';
  }

  @override
  String get newAudioChapter => 'Uusi äänikappale';

  @override
  String get editAudioChapter => 'Muokkaa lukua';

  @override
  String get recordingStatusLabel => 'Tallennetaan...';

  @override
  String get recordingCompleteLabel => 'Tallennus valmis';

  @override
  String get rerecordLabel => 'Tallenna uudelleen';

  @override
  String get readyToRecordLabel => 'Valmis tallentamaan';

  @override
  String get startRecordingActionLabel =>
      'Aloita tallennus napauttamalla painiketta';

  @override
  String get storyFormat => 'Tarinan muoto';

  @override
  String get writtenStory => 'Kirjoitettu tarina';

  @override
  String get writeText => 'Kirjoita tekstinä';

  @override
  String get audioStory => 'Audio tarina';

  @override
  String get recordAudio => 'Tallenna äänenä';

  @override
  String get audioStoryInfo =>
      'Tallennat tarinasi äänenä. Voit lukea jokaisen luvun mikrofonilla.';

  @override
  String get effectRain => 'Sade';

  @override
  String get effectThunder => 'Ukkosta';

  @override
  String get effectWind => 'Tuuli';

  @override
  String get effectFire => 'Tuli';

  @override
  String get effectOcean => 'Valtameren aallot';

  @override
  String get effectBirds => 'Linnut';

  @override
  String get effectFootsteps => 'Askeleita';

  @override
  String get effectDoor => 'Oven Avaaminen';

  @override
  String get effectKnock => 'Oven Koputus';

  @override
  String get effectGlass => 'Lasin rikkoutuminen';

  @override
  String get effectSuspense => 'Jännitystä';

  @override
  String get effectRomantic => 'Romanttinen';

  @override
  String get effectHappy => 'onnellinen';

  @override
  String get effectSad => 'Surullinen';

  @override
  String get effectHorror => 'kauhu';

  @override
  String get effectCrowd => 'Väkijoukko';

  @override
  String get effectCity => 'Kaupunki';

  @override
  String get effectForest => 'Metsä';

  @override
  String get anonymousLabel => 'Nimetön';

  @override
  String get categoryNature => 'Luonto';

  @override
  String get categoryAction => 'Toiminta';

  @override
  String get categoryMusic => 'Musiikki';

  @override
  String get categoryAmbience => 'Tunnelma';

  @override
  String get pleaseEnterChapterTitle => 'Anna luvun otsikko';

  @override
  String get pleaseRecordAudio => 'Ole hyvä ja tallenna ääni';

  @override
  String get paragraph => 'kohta';

  @override
  String get noPendingNarrations => 'Ei odottavia kertomuksia';

  @override
  String effectsCount(int count) {
    return '$count tehosteita';
  }

  @override
  String get studioGain => 'Voitto';

  @override
  String get studioReverb => 'Kaiku';

  @override
  String get studioNoiseReduction => 'Melunvaimennus';

  @override
  String get micSettings => 'Mikrofonin asetukset';

  @override
  String get waveform => 'Aaltomuoto';

  @override
  String get fromYourVoice => 'Äänestäsi';

  @override
  String get listenNow => 'Kuuntele nyt';

  @override
  String get minutes => 'Minuutit';

  @override
  String get effectPiano => 'Piano';

  @override
  String get speed => 'Nopeus';

  @override
  String get likeVerb => 'Kuten';

  @override
  String get studioRecording => 'Tallennus';

  @override
  String get studioPaused => 'Keskeytetty';

  @override
  String get studioResume => 'Jatka';

  @override
  String get studioStop => 'Pysähdy';

  @override
  String get studioTrimStart => 'Trimmauksen aloitus';

  @override
  String get studioTrimEnd => 'Trim End';

  @override
  String get studioDeleteSegment => 'Poista segmentti';

  @override
  String get studioNoiseRemoval => 'Melunpoisto';

  @override
  String get studioAudioCleaning => 'Äänen puhdistus';

  @override
  String get studioEffectsLibrary => 'Tehostekirjasto';

  @override
  String get authorNote => 'Tekijän huomautus';

  @override
  String get listenAuthorNote => 'Kuuntele tekijän huomautus';

  @override
  String get addToCollection => 'Lisää kokoelmaan';

  @override
  String get createCollection => 'Luo kokoelma';

  @override
  String get collectionName => 'Kokoelman nimi';

  @override
  String get myCollections => 'Omat kokoelmat';

  @override
  String get readyToRecord => 'Valmis tallentamaan';

  @override
  String get script => 'Käsikirjoitus';

  @override
  String get autoScroll => 'Automaattinen vieritys';

  @override
  String get discardRecordingTitle => 'Hylkää tallennus';

  @override
  String get discardRecordingDesc => 'Hylkää tallennuksen kuvaus';

  @override
  String get uploadSuccess => 'Lähetys onnistui';

  @override
  String uploadFailed(String error) {
    return 'Lataus epäonnistui';
  }

  @override
  String get narrationPublishedTitle => 'Selostus Julkaistu';

  @override
  String get narrationPublishedDesc => 'Selostus Julkaistu Kuvaus';

  @override
  String get micPermissionRequired => 'Mikrofonilupa vaaditaan';

  @override
  String get giftLabel => 'Lahjatarra';

  @override
  String get bookmark => 'Kirjanmerkki';

  @override
  String get bookmarkAdded => 'Kirjanmerkki lisätty';

  @override
  String get bookmarkRemoved => 'Kirjanmerkki poistettu';

  @override
  String get selectGift => 'Valitse Lahja';

  @override
  String giftSent(String name) {
    return 'Lahja lähetetty: $name';
  }

  @override
  String get premiumListening => 'Ensiluokkaista kuuntelua';

  @override
  String get noCollectionsYet => 'Ei kokoelmia vielä.';

  @override
  String get createFirstCollection => 'Luo ensimmäinen kokoelmasi!';

  @override
  String storiesCount(int count) {
    return '$count tarinoita';
  }

  @override
  String get addedToCollection => 'Lisätty kokoelmaan';

  @override
  String get removedFromCollection => 'Poistettu kokoelmasta';

  @override
  String get reviewRecording => 'Tarkista tallennus';

  @override
  String get rerecord => 'Äänitä uudelleen';

  @override
  String get exitRecordingTitle => 'Lopeta tallennus';

  @override
  String get exitRecordingMessage => 'Poistu tallennusviestistä';

  @override
  String get effectAdded => 'Tehoste lisätty';

  @override
  String get cutRegions => 'Leikkaa alueet';

  @override
  String get recording => 'Tallennus';

  @override
  String get ready => 'Valmis';

  @override
  String get voiceNote => 'Äänimuistiinpano';

  @override
  String get ecoCancellation => 'Eco-peruutus';

  @override
  String get audioCompression => 'Äänen pakkaus';

  @override
  String get scriptReading => 'Lukeminen';

  @override
  String get scriptWriting => 'Kirjoittaminen';

  @override
  String get scriptWritingHint => 'Käsikirjoitusvinkki';

  @override
  String get enterScriptHint => 'Anna Script Hint';

  @override
  String get audioEditor => 'Äänieditori';

  @override
  String get trimAudio => 'Trim Audio';

  @override
  String get audioEffects => 'Äänitehosteet';

  @override
  String get fadeEffects => 'Häivytystehosteet';

  @override
  String get backgroundMusic => 'Taustamusiikki';

  @override
  String get noiseReduction => 'Melunvaimennus';

  @override
  String get bassBoost => 'Bass Boost';

  @override
  String get reverb => 'Kaiku';

  @override
  String get duration => 'Kesto';

  @override
  String get applyChanges => 'Ota muutokset käyttöön';

  @override
  String get bgMusicRain => 'Sade';

  @override
  String get bgMusicForest => 'Metsä';

  @override
  String get bgMusicPiano => 'piano';

  @override
  String get bgMusicLofi => 'Lofi';

  @override
  String get bgMusicOcean => 'Ocean';

  @override
  String get bgMusicCafe => 'Kahvila';

  @override
  String get equalizer => 'Taajuuskorjain';

  @override
  String get bass => 'Basso';

  @override
  String get treble => 'Diskantti';

  @override
  String get reset => 'Nollaa';

  @override
  String get addBookmark => 'Lisää kirjanmerkki';

  @override
  String get bookmarks => 'Kirjanmerkit';

  @override
  String get noBookmarks => 'Ei vielä kirjanmerkkejä.';

  @override
  String get downloadForOffline => 'Lataa offline-tilassa';

  @override
  String get downloading => 'Ladataan...';

  @override
  String get deleteDownload => 'Poista lataus';

  @override
  String get deleteDownloadConfirm => 'Poista lataus Vahvista';

  @override
  String get shareAtTime => 'Jaa ajoissa';

  @override
  String get searchWord => 'Hae sanaa';

  @override
  String get chapterTitle => 'Luku Otsikko';

  @override
  String get apply => 'Käytä';

  @override
  String get maxDistance => 'Max etäisyys';

  @override
  String get defaultUserName => 'Käyttäjä';

  @override
  String get insufficientCoinsForSuperLike =>
      'Ei tarpeeksi kolikoita Toimittajan valintaan!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'Tarinaa ei löydy';

  @override
  String get continueListening => 'Jatka kuuntelua';

  @override
  String get continueReadingPrefix => 'Minne jäit:';

  @override
  String get startListening => 'ALOITA KUUNTELU';

  @override
  String get minutesAbbr => 'min';

  @override
  String get audioNote => 'Äänihuomautus';

  @override
  String get commentAction => 'Kommentoi';

  @override
  String get commentNotificationTitle => 'Uusi kommentti tarinaasi! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username kommentoi lainausta: \"$username\"';
  }

  @override
  String get tokenError => 'Tunnustiedot eivät ole saatavilla.';

  @override
  String get socialLikeNotifTitle => 'Uusi Tykkää';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name piti viestistäsi: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'Uusi vastaus';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name vastasi viestiisi: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Lainattu';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name lainasi viestiäsi: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'Lähetetty uudelleen';

  @override
  String socialRepostNotifBody(String name) {
    return '$name julkaisi viestisi uudelleen.';
  }

  @override
  String get codexCoinRateTR => '1 Codex-kolikko = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 Codex-kolikko = 0,20';

  @override
  String codexCoinLabel(int amount) {
    return 'määrä CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Hallinta ja asetukset';

  @override
  String get loginRequired => 'Kirjaudu sisään';

  @override
  String get noDrafts => 'Luonnoksia ei löytynyt.';

  @override
  String get defaultShareText => 'Lainaus Codexin tarinoista...';

  @override
  String get requiredField => 'Tämä kenttä on pakollinen';

  @override
  String get passwordMismatch => 'Salasanat eivät täsmää';

  @override
  String get other => 'muu';

  @override
  String get postUpdated => 'Viesti päivitetty!';

  @override
  String get commentDeleted => 'Kommentti poistettu!';

  @override
  String get editComment => 'Muokkaa kommenttia';

  @override
  String get commentUpdated => 'Kommentti päivitetty!';

  @override
  String get userBlockedYou => 'Tämä käyttäjä esti sinut';

  @override
  String get unblock => 'Kumoa esto';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'AKTIIVINEN';

  @override
  String get premiumFeatureNoAds => 'Kokemus ilman mainoksia';

  @override
  String get premiumFeatureMonthlyCoins => '45 Codex-kolikkoa joka kuukausi';

  @override
  String get premiumFeatureBadge => 'Ainutlaatuinen premium-merkki';

  @override
  String premiumExpiryDate(String date) {
    return 'Vanhenee: $date';
  }

  @override
  String get purchaseButton => 'Osta';

  @override
  String get restorePurchases => 'Palauta ostokset';

  @override
  String get coinPackageSubtitle => 'Codex-kolikkopaketti';

  @override
  String get premiumActivated => 'Premium-jäsenyys aktivoitu! 🎉';

  @override
  String get giftReceivedTitle => 'Lahja saatu! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName lähetti sinulle $senderName kolikoita kohteelle \'$senderName\'!';
  }

  @override
  String get giftSentTitle => 'Lahja lähetetty ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Lähetit $amount kolikkoa tekijälle $amount.';
  }

  @override
  String get premiumActiveTitle => 'Premium aktiivinen! 🌟';

  @override
  String get premiumActiveBody =>
      'Codex Premium -jäsenyytesi on aktivoitu. Kiitos!';

  @override
  String get coinsLoadedTitle => 'Kolikot ladattu 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Kolikot lisätty tilillesi. Hyvää lukemista!';
  }

  @override
  String get editorsChoiceDesc => 'Pakollista luettavaa, tsekkaa ehdottomasti';

  @override
  String get channels => 'Kanavat';

  @override
  String get createChannel => 'Luo kanava';

  @override
  String get channelDesc => 'Kuvaus';

  @override
  String get channelNameHint => 'Esim: Kirjakerho';

  @override
  String get joinChannel => 'Liity kanavaan';

  @override
  String get channelMembers => 'jäsenet';

  @override
  String get noChannels => 'Ei vielä kanavia. Luo sellainen!';

  @override
  String get createChannelTitle => 'Luo kanava';

  @override
  String get noPinnedMessages => 'Ei kiinnitettyjä viestejä.';

  @override
  String pinnedBy(String senderName) {
    return 'Kiinnitti $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Hidas tila aktiivinen. Odota ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Ladataan mediaa...';

  @override
  String get shareImage => 'Jaa kuva';

  @override
  String get shareVideo => 'Jaa video';

  @override
  String get camera => 'Kamera';

  @override
  String get moderationSettings => 'Valvontaasetukset';

  @override
  String get slowMode => 'Hidas tila';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s odotusaika viestien välillä';
  }

  @override
  String get selectDuration => 'Valitse kesto';

  @override
  String userMutedFor(String duration) {
    return 'Käyttäjä mykistetty kohteelle $duration';
  }

  @override
  String get myProfile => 'Oma profiili';

  @override
  String get promoteToAdmin => 'Ylennä järjestelmänvalvojaksi';

  @override
  String get demoteAdmin => 'Poista Admin';

  @override
  String get muteUser => 'Mykistä';

  @override
  String get kick => 'Kick';

  @override
  String get ban => 'Kielto';

  @override
  String get unpinMessage => 'Irrota viesti';

  @override
  String get pinMessage => 'Kiinnitä viesti';

  @override
  String welcomeToRoom(String roomName) {
    return 'Tervetuloa # $roomName huoneeseen!';
  }

  @override
  String get startConversation => 'Aloita keskustelu.';

  @override
  String get typeToSearch => 'Hae kirjoittamalla';

  @override
  String noResultsFor(String query) {
    return 'Ei tuloksia haulle \"$query\"';
  }

  @override
  String get changePassword => 'Vaihda salasana';

  @override
  String get oldPassword => 'Vanha salasana';

  @override
  String get newPassword => 'Uusi salasana';

  @override
  String get passwordRequired => 'Salasana vaaditaan';

  @override
  String get incorrectPassword => 'Väärä salasana';

  @override
  String get passwordUpdated => 'Salasana päivitetty onnistuneesti';

  @override
  String enterRoomPassword(String roomName) {
    return 'Anna salasana numerolle #$roomName';
  }

  @override
  String get textChannels => 'TEKSTIKANAVAT';

  @override
  String get createTextChannel => 'Luo tekstikanava';

  @override
  String get textChannel => 'Tekstikanava';

  @override
  String get lockedChannel => 'Lukittu kanava (salattu)';

  @override
  String get editChannel => 'Muokkaa kanavaa';

  @override
  String get channelDescription => 'Kanavan kuvaus';

  @override
  String get members => 'JÄSENET';

  @override
  String get online => 'VERKOSSA';

  @override
  String get offline => 'Offline-tilassa';

  @override
  String get owner => 'Omistaja';

  @override
  String get admin => 'Admin';

  @override
  String slowModeDesc(int seconds) {
    return 'Jäsenet voivat lähettää viestin $seconds sekunnin välein.';
  }

  @override
  String get channelCreated => 'Kanavan luominen onnistui';

  @override
  String get channelDeleted => 'Kanava poistettu';

  @override
  String get deleteChannelConfirm =>
      'Haluatko varmasti poistaa tämän kanavan? Ei voi kumota.';

  @override
  String get leaveChannelConfirm =>
      'Haluatko varmasti poistua tältä kanavalta?';

  @override
  String get messagePinned => 'Viesti kiinnitetty';

  @override
  String get messageUnpinned => 'Viesti irrotettu';

  @override
  String get searchChannels => 'Hae kanavia';

  @override
  String get searchMembers => 'Hae jäseniä';

  @override
  String get noMembers => 'Jäseniä ei löytynyt';

  @override
  String get gallery => 'Galleria';

  @override
  String get copyText => 'Kopioi teksti';

  @override
  String get readingListCreated => 'Lukulista luotu';

  @override
  String get readingListDeleted => 'Lukulista poistettu';

  @override
  String get addToReadingList => 'Lisää lukulistalle';

  @override
  String get createReadingList => 'Luo lukulista';

  @override
  String get publicList => 'Julkinen';

  @override
  String get privateList => 'Yksityinen lista';

  @override
  String get emptyReadingList => 'Tämä lukulista on tyhjä';

  @override
  String get join => 'Liity';

  @override
  String get required => 'Pakollinen';

  @override
  String get closeSearch => 'Sulje haku';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Katso Codexissa tekemäni lukulista \'$listName\'! Sisältää $listName hienoja tarinoita.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Codex-lukuluetteloni: $listName';
  }

  @override
  String get noReadingListsCreated => 'Et ole vielä luonut yhtään luetteloa.';

  @override
  String get noPublicReadingLists =>
      'Ei julkisia luetteloita tälle käyttäjälle.';

  @override
  String get untitledCollection => 'Nimetön kokoelma';

  @override
  String get shareList => 'Jaa lista';

  @override
  String get addMembers => 'Lisää jäseniä';

  @override
  String get broadcastChannel => 'Lähetyskanava';

  @override
  String get broadcastRoom => 'Lähetyshuone';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Vain järjestelmänvalvojat voivat lähettää viestejä tähän huoneeseen.';

  @override
  String get roomCapacity => 'Huoneen kapasiteetti';

  @override
  String get unlimited => 'Rajoittamaton';

  @override
  String usersCount(int count) {
    return '$count Käyttäjät';
  }

  @override
  String get roomFull => 'Huone täynnä';

  @override
  String get joinRoom => 'Liity huoneeseen';

  @override
  String chapterAge(String age) {
    return 'Luku $age';
  }

  @override
  String get synopsis => 'Synopsis';

  @override
  String get nextBook => 'Seuraava kirja';

  @override
  String get currentlyReading => 'Tällä hetkellä lukemassa';

  @override
  String get editorsChoiceAction => 'Toimittajan valinta';

  @override
  String matchScore(int score) {
    return '%$score Ottelu';
  }

  @override
  String get nearby => 'Lähellä';

  @override
  String get editMatchProfile => 'Muokkaa otteluprofiilia';

  @override
  String get photosMax5 => 'Valokuvat (enintään 6)';

  @override
  String get booksReadCount => 'Luetut kirjat';

  @override
  String get favoriteBook => 'Suosikki kirja';

  @override
  String get top10Books => 'Suosikki kirjat';

  @override
  String get bookLabel => 'Kirja';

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
  String get publishedANewStory => 'julkaisi uuden tarinan';

  @override
  String get publishedANewChapter => 'julkaisi uuden luvun';

  @override
  String get codexChatTitle => 'Keskustele Codexin kanssa';

  @override
  String get codexChatSubtitle => 'Keskustele hahmojen kanssa';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Valmistellaan Codexia...';

  @override
  String get codexActivate => 'Aktivoi Codex';

  @override
  String get codexLoadingInfo =>
      'Ladataan Codex-moottori (~2,5 Gt). Tämä on kertaluonteinen prosessi täysin offline-käyttöön.';

  @override
  String get codexFirstTimeInfo =>
      'Jotta voin keskustella tämän hahmon kanssa, minun on ladattava Codex-moottori puhelimeesi (~2,5 Gt). Kun se on ladattu, se toimii 100 % offline-tilassa.';

  @override
  String get stopDownload => 'Lopeta lataus';

  @override
  String get codexOfflineSupport => 'Internetiä ei tarvita latauksen jälkeen';

  @override
  String get poweredByCodex => 'Powered by Codex';

  @override
  String get aboutCodex => 'Tietoja Codexista';

  @override
  String get codexDescription =>
      'Codex on patentoitu tekoälymoottori, joka on kehitetty erityisesti Codex Storylle. Kaikki käsittely tapahtuu suoraan laitteellasi.';

  @override
  String get codexLabelEngine => '🚀 Moottori';

  @override
  String get codexLabelPrivacy => '🔒 Yksityisyys';

  @override
  String get codexLabelInternet => '🌐 Internet';

  @override
  String get codexLabelChat => '💬 Chat';

  @override
  String get codexStatusUnlimitedChat => 'Rajoittamaton viestintä';

  @override
  String get codexStatusPrivacyInfo => 'Data ei koskaan poistu laitteesta';

  @override
  String get codexStatusNoInternet => 'Ei vaadita (täysin offline-tilassa)';

  @override
  String get codexStatusCheckingDevice => 'Tarkistetaan laitetta...';

  @override
  String get codexStatusCheckingModel => 'Tarkistetaan mallitiedostoa...';

  @override
  String get codexStatusLoadingContext =>
      'Ladataan lukuja ja hahmokontekstia...';

  @override
  String get codexStatusStartingSession => 'Aloitetaan hahmoistunto...';

  @override
  String get codexToChatWith => 'jutella kanssa';

  @override
  String codexChatHint(String characterName) {
    return 'Keskustele $characterName:n kanssa...';
  }

  @override
  String get codexModelNotReady => 'Mallitiedostoa ei löydy. Lataa ensin.';

  @override
  String get storyWorldTitle => 'Tarinoiden maailma';

  @override
  String get charactersTab => 'Hahmot';

  @override
  String get glossaryTab => 'Sanasto';

  @override
  String get timelineTab => 'Aikajana';

  @override
  String get factionsTab => 'Fraktiot';

  @override
  String get worldMapTab => 'Maailman kartta';

  @override
  String get relationMapTab => 'Suhdekartta';

  @override
  String get factionName => 'Ryhmän nimi';

  @override
  String get factionMotto => 'Motto';

  @override
  String get factionMottoHint => 'Esimerkiksi: Yhtenäisyys on voimaa...';

  @override
  String get factionDescription => 'Kuvaus';

  @override
  String get factionColor => 'Väri';

  @override
  String get factionMembers => 'jäsenet';

  @override
  String get addFaction => 'Lisää ryhmä';

  @override
  String get editFaction => 'Muokkaa ryhmää';

  @override
  String get noFactionsYet => 'Ryhmiä ei ole vielä lisätty.';

  @override
  String get selectMembers => 'Valitse Jäsenet';

  @override
  String memberCount(int count) {
    return '$count Jäsenet';
  }

  @override
  String get addRelation => 'Lisää suhde';

  @override
  String get editRelation => 'Muokkaa suhdetta';

  @override
  String get relationType => 'Kirjoita';

  @override
  String get relationRomantic => '❤️ Romanttista';

  @override
  String get relationEnemy => '⚔️ Vihollinen';

  @override
  String get relationFamily => '👨‍👩‍👧 Perhe';

  @override
  String get relationAlly => '🤝 Alli';

  @override
  String get relationRival => '🔥 Kilpailija';

  @override
  String get relationMentor => '🎓 Mentori';

  @override
  String get relationBetrayal => '💔 Pettäminen';

  @override
  String get relationServant => '🛡️ Palvelija';

  @override
  String get relationPolitical => '🏛️ Poliittinen';

  @override
  String get relationMysterious => '❓ Salaperäinen';

  @override
  String get relationDescription => 'Kuvaus';

  @override
  String get relationStrength => 'Suhteen vahvuus';

  @override
  String get relationDirection => 'Suunta';

  @override
  String get oneWay => 'Yksi tapa';

  @override
  String get twoWay => 'Kaksisuuntainen';

  @override
  String get showAll => 'Kaikki';

  @override
  String get connections => 'yhteyksiä';

  @override
  String get noRelationsYet => 'Ei ole vielä lisätty hahmosuhteita.';

  @override
  String get selectCharacter => 'Valitse Hahmo';

  @override
  String get fromCharacter => 'From';

  @override
  String get toCharacter => 'Vastaanottaja';

  @override
  String get characterStatus => 'Tila';

  @override
  String get statusAlive => 'Elossa';

  @override
  String get statusDead => 'Kuollut';

  @override
  String get statusMissing => 'Puuttuu';

  @override
  String get statusUnknown => 'Tuntematon';

  @override
  String get firstAppearance => 'Ensimmäinen esiintyminen';

  @override
  String get firstAppearanceHint => 'Esimerkki: Luku 3';

  @override
  String get personalityTraits => 'Persoonallisuuden piirteet';

  @override
  String get addTrait => 'Lisää ominaisuus';

  @override
  String get traitName => 'Piirteen nimi';

  @override
  String get traitNameHint => 'Esimerkiksi: Rohkeus';

  @override
  String get traitValue => 'Arvo (1-10)';

  @override
  String get characterGallery => 'Hahmogalleria';

  @override
  String get addImage => 'Lisää kuva';

  @override
  String get characterProfile => 'Hahmon profiili';

  @override
  String get worldMap => 'Maailman kartta';

  @override
  String get uploadMap => 'Lataa kartta';

  @override
  String get addPin => 'Lisää Pin';

  @override
  String get editPin => 'Muokkaa PIN-koodia';

  @override
  String get pinTitle => 'Sijainnin nimi';

  @override
  String get pinDescription => 'Sijainti Kuvaus';

  @override
  String get noPinsYet => 'Pinssejä ei ole vielä lisätty.';

  @override
  String get noMapYet => 'Maailman karttaa ei ole vielä ladattu.';

  @override
  String get tapToAddPin => 'Napauta karttaa lisätäksesi merkki';

  @override
  String get authorControls => 'Tekijän säädöt';

  @override
  String get visibilitySettings => 'Näkyvyysasetukset';

  @override
  String get hideItem => 'Piilota';

  @override
  String get showItem => 'Näytä';

  @override
  String get spoilerProtection => 'Spoilerin suojaus';

  @override
  String get visibleAfterChapter => 'Näkyy luvun jälkeen';

  @override
  String get worldStats => 'Maailman tilastot';

  @override
  String get hiddenItems => 'Piilotetut kohteet';

  @override
  String get visibleItems => 'Näkyvät kohteet';

  @override
  String get exploreWorld => 'Tutki maailmaa';

  @override
  String get worldBuilding => 'Maailman rakentaminen';

  @override
  String get noContentYet => 'Sisältöä ei ole vielä lisätty.';

  @override
  String get writeToCreateStory => 'Kirjoita tarina luodaksesi';

  @override
  String get recordToCreateStory => 'Tallenna tarinan luomiseksi';

  @override
  String get voiceNoteManagementDesc =>
      'Tarinasi on liitetty äänimuistiinpanoon. Mitä haluaisit tehdä?';

  @override
  String get draftAutoLoaded => 'Luonnos ladattu automaattisesti';

  @override
  String get draftFound => 'Luonnos löytyi';

  @override
  String get draftRestoreQuestion =>
      'Sinulla on tallentamaton luonnos. Haluatko ladata sen?';

  @override
  String get noDelete => 'Ei, Poista';

  @override
  String get yesLoad => 'Kyllä, lataa';

  @override
  String get selectHint => 'Valitse...';

  @override
  String get currentMembers => 'Nykyiset jäsenet';

  @override
  String get charactersCount => 'laskea merkkejä';

  @override
  String get wordCountLabel => 'laskea Sanat';

  @override
  String get overview => 'Yleiskatsaus';

  @override
  String get analytics => 'Analytics';

  @override
  String get quickLook => 'Pikakatselu';

  @override
  String get likesNoun => 'Tykkää';

  @override
  String get commentsNoun => 'Kommentit';

  @override
  String get libraryNoun => 'Kirjasto';

  @override
  String get authorNoteTab => 'Tekijän huomautus';

  @override
  String get storyTip => 'Tarinavinkki';

  @override
  String get dashboardAuthorNoteDesc =>
      'Varmista, että kansikuvasi on korkealaatuinen. Lukijat napsauttavat houkuttelevia kansia 40 % enemmän.';

  @override
  String get formatInteractive => 'Interaktiivinen tarina';

  @override
  String get formatStandard => 'Vakio';

  @override
  String get interactiveStoryDesc =>
      'Luo interaktiivinen fiktio, jossa on haarautuvia polkuja ja erilaisia loppuja lukijan valintojen perusteella.';

  @override
  String get standardStoryDesc =>
      'Perinteinen lineaarinen lukukokemus kirjoitettu luku kappaleelta.';

  @override
  String get nodes => 'Solmut';

  @override
  String get roadmap => 'Tiekartta';

  @override
  String get howToWriteInteractive =>
      'Kuinka kirjoittaa interaktiivinen tarina?';

  @override
  String get howToWriteStep1Title => 'Luo aloitussolmu';

  @override
  String get howToWriteStep1Desc =>
      'Ensimmäisestä lisäämästäsi solmusta tulee tarinan aloituskohta.';

  @override
  String get howToWriteStep2Title => 'Kirjoita tarinateksti';

  @override
  String get howToWriteStep2Desc =>
      'Kirjoita kappaleet, jotka lukija näkee solmun sisällä.';

  @override
  String get howToWriteStep3Title => 'Lisää päätösvaihtoehdot';

  @override
  String get howToWriteStep3Desc =>
      'Lisää lukijalle painikkeita, kuten \"Siirry vasemmalle\", \"Siirry oikealle\".';

  @override
  String get howToWriteStep4Title => 'Linkitä solmut yhteen';

  @override
  String get howToWriteStep4Desc =>
      'Valitse, mihin solmuun kukin päätös johtaa.';

  @override
  String get howToWriteStep5Title => 'Aseta päätepisteet';

  @override
  String get howToWriteStep5Desc =>
      'Merkitse solmut, joissa tarina päättyy \"Loppupisteeksi\".';

  @override
  String get gotItClose => 'Selvä, lähelle';

  @override
  String get totalNodes => 'Solmut yhteensä';

  @override
  String get endPoints => 'Päätepisteet';

  @override
  String get noChoiceNodes => 'Ei valintoja';

  @override
  String get unlinkedOptions => 'Linkitys poistettu';

  @override
  String get fullyLinked => 'Täysin linkitetty';

  @override
  String get missingLink => 'Puuttuva linkki';

  @override
  String get noOptions => 'Ei vaihtoehtoja';

  @override
  String get endNode => 'Päätesolmu';

  @override
  String get unlinked => 'Linkitys poistettu';

  @override
  String get notSet => 'Ei asetettu';

  @override
  String nodeOptions(int count) {
    return 'Vaihtoehdot: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Haluatko varmasti poistaa tämän solmun ja siihen linkitetyt vaihtoehdot?';

  @override
  String get treeStartNode => 'Käynnistä Node';

  @override
  String get treeNormalNode => 'Tavallinen solmu';

  @override
  String get treeEndNode => 'Päätesolmu';

  @override
  String get treeWarning => 'Puuttuu/virhe';

  @override
  String routeTo(String target) {
    return 'Kohde: $target';
  }

  @override
  String get nodeEditor => 'Solmueditori';

  @override
  String get addNode => 'Lisää uusi solmu';

  @override
  String get editNode => 'Muokkaa solmua';

  @override
  String get nodeTitle => 'Solmun otsikko';

  @override
  String get nodeContent => 'Tarinan sisältö';

  @override
  String get nodeTitleHint => 'Esimerkiksi: Pimeä metsä';

  @override
  String get nodeContentHint =>
      'Mitä tässä tarinan osassa tapahtuu? Kuvaile kohtausta...';

  @override
  String get nodeIsEnd => 'Onko tämä loppupiste?';

  @override
  String get nodeIsEndDesc =>
      'Jos valittu, vaihtoehtoja ei anneta ja tarina päättyy tähän.';

  @override
  String get options => 'Vaihtoehdot';

  @override
  String get addOption => 'Lisää vaihtoehto';

  @override
  String get optionTextHint => 'Esimerkki: Mene syvemmälle metsään';

  @override
  String get targetNodeNotSet => 'Kohdesolmua ei ole asetettu';

  @override
  String targetNodeSet(String target) {
    return 'Kohde: $target';
  }

  @override
  String get selectTargetNode => 'Valitse Kohdesolmu';

  @override
  String get nodeStartStart => 'Aloita alusta';

  @override
  String nodeTransitions(int count) {
    return 'Vaihe $count';
  }

  @override
  String get decisionRequired => 'Päätös vaaditaan:';

  @override
  String get noOptionForReader =>
      'Lukijalle ei ole lisätty vaihtoehtoja tähän.';

  @override
  String get optionNotLinked =>
      'Tätä vaihtoehtoa ei ole vielä linkitetty mihinkään solmuun!';

  @override
  String get storyEnd => 'LOPPU';

  @override
  String storyEndSteps(int count) {
    return 'Pääsit tähän loppuun $count askeleella!';
  }

  @override
  String get storyEndChoices => 'Valintasi johtivat sinut tähän loppuun.';

  @override
  String get playAgainDiff => 'Pelaa uudelleen eri vaihtoehdoilla';

  @override
  String get badgeInteractive => 'INTERAKTIIVINEN';

  @override
  String get badgeDuet => 'DUETTI';

  @override
  String get badgeAudioBook => 'ÄÄNIKIRJA';

  @override
  String get likeLoginRequired => 'Sinun täytyy kirjautua sisään pitääksesi.';

  @override
  String get giftLoginRequired =>
      'Sinun on kirjauduttava sisään lähettääksesi lahjan.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Kolikot lähetetty tekijälle! Kiitos 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Lahjan lähetys epäonnistui: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Tapahtui virhe: $error';
  }

  @override
  String get targetNodeNotFound => 'Kohdesolmua ei löydy.';

  @override
  String get noDataFound => 'Tietoja ei löytynyt.';

  @override
  String get goBack => 'Mene takaisin';

  @override
  String welcomeUser(String name) {
    return 'Tervetuloa, $name';
  }

  @override
  String get writeJourneyReady =>
      'Mitä voit tehdä tänään kirjoittajamatkallasi?';

  @override
  String get coAuthors => 'Yhteiskirjoittajat';

  @override
  String get addCoAuthor => 'Lisää';

  @override
  String get noCoAuthorsYet => 'Ei vielä kirjoittajia.';

  @override
  String get searchUserHint => 'Hae käyttäjätunnuksella...';

  @override
  String get coAuthorInviteTitle => 'Yhteistekijän kutsu';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName lisäsi sinut mukana kirjoittajaksi tarinaan \'$senderName\'!';
  }

  @override
  String get unnamedStory => 'Nimetön tarina';

  @override
  String get anonymousWriter => 'kirjailija';

  @override
  String currentlyEditing(String name) {
    return 'Muokataan tällä hetkellä: $name';
  }

  @override
  String get unnamedCoAuthor => 'Yhteiskirjoittaja';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Suosittelemme jättämään Codex Originalsille vähintään 3 lukua ilmaiseksi. Jos lukijat pitävät ensimmäisistä luvuista, he haluavat ostaa loput tarinasta.';

  @override
  String get swipeUpForNextCody =>
      'Pyyhkäise ylöspäin nähdäksesi seuraavat Codyt';

  @override
  String get featuresSection => 'OMINAISUUDET';

  @override
  String get codexWrapped => 'Codex Kääritty';

  @override
  String get codexWrappedDesc => 'Vuosittainen lukuyhteenveto';

  @override
  String get readingChallenges => 'Lukemisen haasteet';

  @override
  String get readingChallengesDesc => 'Aseta lukutavoitteesi';

  @override
  String get writingStreak => 'Kirjoitusputki';

  @override
  String get writingStreakDesc => 'Seuraa päivittäistä kirjoitustapaasi';

  @override
  String get bookClubs => 'Kirjaklubit';

  @override
  String get bookClubsDesc => 'Lue ja keskustele yhdessä';

  @override
  String get writingMarathon => 'Kirjoitusmaraton';

  @override
  String get writingMarathonDesc => 'NaNoWriMo-tyylisiä tapahtumia';

  @override
  String get wrappedLoading => 'Yhteenveto vuodestasi...';

  @override
  String get wrappedNoData => 'Ei vielä tarpeeksi dataa';

  @override
  String get wrappedNoDataDesc =>
      'Jatka lukemista ja kirjoittamista avataksesi Codex Wrappedin lukituksen!';

  @override
  String get wrappedSwipe => 'Pyyhkäise';

  @override
  String wrappedYourYear(int year) {
    return '$year oli sinun vuotesi!';
  }

  @override
  String get wrappedStoriesRead => 'luettuja tarinoita';

  @override
  String get wrappedTopGenre => 'Top Genre';

  @override
  String get wrappedTopGenreDesc => 'Genre, joka vei sydämesi';

  @override
  String get wrappedReadingTime => 'Kokonaislukuaika';

  @override
  String get wrappedReadingTimeDesc => 'tunteja sukeltaessa tarinoihin';

  @override
  String get wrappedWordsRead => 'Sanamaraton';

  @override
  String get wrappedWordsReadDesc => 'luettuja sanoja';

  @override
  String get wrappedWriterSoul => 'Kirjailijan sielu';

  @override
  String get wrappedWriterSoulDesc => 'kirjoitetut sanat';

  @override
  String wrappedPercentile(int percentile) {
    return 'Olet kärjessä $percentile%!';
  }

  @override
  String get wrappedPercentileDesc => 'Codexin lukijoiden joukossa';

  @override
  String get wrappedLongestStreak => 'Pisin putki';

  @override
  String get wrappedLongestStreakDesc =>
      'peräkkäiset kirjoituspäivät – mahtavaa!';

  @override
  String get quizTitle => 'Mikä hahmo olet?';

  @override
  String get quizDesc => 'Osallistu persoonallisuustestiin!';

  @override
  String get quizYouAre => 'olet...';

  @override
  String quizShareText(String name) {
    return 'Sain $name! Mikä hahmo sinä olet? #Koodi';
  }

  @override
  String get quizChatBtn => 'Chat';

  @override
  String get quoteStudioTitle => 'Lainauskortti';

  @override
  String get quoteStudioShareBtn => 'Jaa';

  @override
  String get quoteCardTitle => 'Lainauskortti';

  @override
  String get quoteShare => 'Jaa';

  @override
  String get challengesTitle => 'Lukemisen haasteet';

  @override
  String get challengesEmpty => 'Tavoitteita ei ole vielä asetettu';

  @override
  String get challengesEmptyDesc =>
      'Aseta lukutavoitteita lisätäksesi motivaatiotasi!';

  @override
  String get challengesAddGoal => 'Lisää tavoite';

  @override
  String get challengesPickGoal => 'Valitse tavoite';

  @override
  String get challengesSetTarget => 'Aseta tavoitteesi';

  @override
  String challengesGoalSet(int target) {
    return 'Asetettu tavoite: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Lukutavoite';
  }

  @override
  String get challengeGenreExplorer => 'Genre Explorer';

  @override
  String get challengeNewAuthors => 'Uusi kirjoittaja löytö';

  @override
  String get challengeReadingMarathon => 'Lukumaraton';

  @override
  String get challengeChapterHunter => 'Luku Hunter';

  @override
  String get streakTitle => 'Kirjoitusputki';

  @override
  String get streakDaysInRow => 'päivää peräkkäin';

  @override
  String streakLongest(int days) {
    return 'Pisin: $days päivää';
  }

  @override
  String get streakCalendar => 'Kalenterin kirjoittaminen';

  @override
  String get streakDailyGoal => 'Päivittäinen tavoite';

  @override
  String get streakRecordStreak => 'Ennätysputki';

  @override
  String get streakFreezing => 'Streak jäätyy!';

  @override
  String get streakFreezingDesc =>
      'Et ole kirjoittanut tänään. Pelasta sarjasi 10 kolikolla!';

  @override
  String get streakRescue => 'Pelastus';

  @override
  String get streakRescued => 'Viiva pelastettu! 🔥';

  @override
  String get streakNotEnoughCoins => 'Ei tarpeeksi kolikoita';

  @override
  String get streakLessLabel => 'Vähemmän';

  @override
  String get streakMoreLabel => 'Lisää';

  @override
  String get streakWords => 'Sanat';

  @override
  String get bookClubTitle => 'Kirjaklubit';

  @override
  String get bookClubDiscover => 'Tutustu';

  @override
  String get bookClubMine => 'Omat klubit';

  @override
  String get bookClubCreate => 'Luo klubi';

  @override
  String get bookClubJoin => 'Liity';

  @override
  String get bookClubJoined => 'Liity klubiin! 🎉';

  @override
  String get bookClubCreated => 'Klubi luotu! 🎉';

  @override
  String get bookClubNoClubs => 'Ei vielä klubeja. Luo ensimmäinen!';

  @override
  String get bookClubNoJoined => 'Et ole vielä liittynyt mihinkään klubiin';

  @override
  String get bookClubName => 'Klubin nimi';

  @override
  String get bookClubDescription => 'Kuvaus';

  @override
  String get bookClubStoryId => 'Tarinan tunnus (valinnainen)';

  @override
  String bookClubMembers(int count) {
    return '$count jäsentä';
  }

  @override
  String get liveReadingTitle => 'Suoraa lukemista';

  @override
  String get liveLabel => 'LIVE';

  @override
  String get liveListeners => 'kuulijoita';

  @override
  String get liveYouAreReading => 'sinä luet';

  @override
  String get liveYouAreListening => 'Kuunteleminen';

  @override
  String get liveReading => 'sinä luet';

  @override
  String get liveListening => 'Kuunteleminen';

  @override
  String get liveWriteMsg => 'Kirjoita viesti...';

  @override
  String get liveChatHint => 'Kirjoita viesti...';

  @override
  String get liveSessionEnded => 'Istunto päättyi';

  @override
  String get betaReaderTitle => 'Valitse Beta-lukijat';

  @override
  String get betaReaderInfo =>
      'Valitut lukijat voivat lukea ja kommentoida lukua ennen sen julkaisua. Voit valita enintään 5 henkilöä.';

  @override
  String betaReaderSend(int count) {
    return 'Lähetä ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Lähetetty $count beta-lukijalle! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Seuraajia ei löytynyt';

  @override
  String get betaInviteTitle => '📝 Beta-lukukutsu';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Sinut on kutsuttu lukemaan \"$storyTitle\" — $storyTitle ennen kuin se julkaistaan!';
  }

  @override
  String get marathonTitle => 'Kirjoitusmaraton';

  @override
  String get marathonStyle => 'NaNoWriMo -tyyli';

  @override
  String get marathonActiveEvents => 'Aktiiviset tapahtumat';

  @override
  String get marathonLeaderboard => '🏆 Tulostaulukko';

  @override
  String get marathonNoEvents => 'Ei aktiivisia tapahtumia juuri nyt';

  @override
  String get marathonComingSoon => 'Suuri maraton alkaa marraskuussa!';

  @override
  String get marathonJoin => 'Liity';

  @override
  String marathonTargetWords(int target) {
    return 'Kohde: $target sanaa';
  }

  @override
  String get marathonJoined => 'Liityit maratoniin! ✍️';

  @override
  String get marathonWords => 'sanoja';

  @override
  String marathonTarget(int count) {
    return 'Kohde: $count sanaa';
  }

  @override
  String marathonWordCount(int count) {
    return '$count sanaa';
  }

  @override
  String get giftChapterTitle => '🎁 Jakson lahja!';

  @override
  String get giftChapterPrice => '5 kolikolle';

  @override
  String get giftSearchUser => 'Hae käyttäjää...';

  @override
  String get giftSendBtn => 'Lähetä 🎁';

  @override
  String get giftNotEnoughCoins => 'Ei tarpeeksi kolikoita';

  @override
  String get giftAlreadyOwned => 'Tämä käyttäjä omistaa jo tämän luvun';

  @override
  String get giftNotifTitle => '🎁 Lukulahja!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender lahjoitti sinulle luvun \"$sender\"!';
  }

  @override
  String get audioComments => 'Äänikommentit';

  @override
  String get audioCommentsRecord => 'Record';

  @override
  String get audioCommentsStop => 'Pysähdy';

  @override
  String get audioCommentsEmpty =>
      'Ei äänikommentteja vielä. Ole ensimmäinen! 🎙️';

  @override
  String get audioCommentAdded => 'Äänikommentti lisätty!';

  @override
  String get spoilerLabel => '⚠️ Spoileri – Napauta paljastaaksesi';

  @override
  String purchaseBuyAll(int price) {
    return 'Osta kaikki ($price kolikkoa)';
  }

  @override
  String get purchaseBuyAllDesc => 'Avaa kaikki luvut kerralla';

  @override
  String get purchaseBuyAllTitle => 'Osta kaikki luvut';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Avaa kaikki luvut $price kolikoilla? (20% alennus!)';
  }

  @override
  String get purchaseBuyBtn => 'OSTA';

  @override
  String get purchaseSuccess => 'Kaikki luvut avattu! 🎉';

  @override
  String get pdfExportTitle => 'Lataa PDF-muodossa';

  @override
  String get pdfExportDesc => 'Lue tarina offline-tilassa';

  @override
  String get pdfGenerating => 'Luodaan PDF...';

  @override
  String get pdfGenerateError => 'PDF-tiedostoa ei voitu luoda';

  @override
  String get voiceMappingTitle => 'Äänikartoitus';

  @override
  String get voiceMappingSave => 'Tallenna';

  @override
  String get voiceMappingInfo =>
      'Valitse jokaiselle hahmolle eri ääni. TTS-lukemisen aikana dialogit luetaan kartoitetulla äänellä.';

  @override
  String get voiceMappingSaved => 'Äänikartoitukset tallennettu! 🎙️';

  @override
  String get voiceMappingNarrator => 'Kertoja';

  @override
  String get fanficLabel => 'Fanifiktiota';

  @override
  String get fanficOriginalStory => 'Alkuperäinen tarina';

  @override
  String get fanficBadge => 'FAN FIKTIO';

  @override
  String get fanficCreateLabel => 'Onko tämä fanifiktiota?';

  @override
  String get fanficSelectOriginal => 'Valitse alkuperäinen tarina';

  @override
  String get storyViews => 'Näkymät';

  @override
  String get storyLikes => 'Tykkää';

  @override
  String get storyStatus => 'Tila';

  @override
  String get storyCompleted => 'Valmis';

  @override
  String get storyOngoing => 'Meneillään';

  @override
  String get storyCopyright => 'Tekijänoikeus';

  @override
  String get storyAllRightsReserved => 'Kaikki oikeudet pidätetään';

  @override
  String get storyTargetAudience => 'Kohdeyleisö';

  @override
  String get storyGeneral => 'Kenraali';

  @override
  String storyChapter(int num) {
    return 'Luku $num';
  }

  @override
  String get settingsLibrary => 'Kirjasto';

  @override
  String get editorPicksManagement => 'Toimittajan valinnat -hallinta';

  @override
  String get editorPicksAddList => 'Lisää lista';

  @override
  String get editorPicksCreateNew => 'Luo uusi';

  @override
  String get editorPicksShowOnHome => 'Näytä etusivulla';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Kun tämä ominaisuus on pois päältä, valinnat eivät näy etusivulla.';

  @override
  String get editorPicksNoneYet => 'Ei vielä toimittajan valintoja';

  @override
  String get editorPicksGetStarted =>
      'Aloita \"Lisää luettelo\" tai \"Luo uusi\" -toiminnolla';

  @override
  String get editorPicksUntitled => 'Nimetön';

  @override
  String get editorPicksUnknown => 'Tuntematon';

  @override
  String editorPicksStoryCount(int count) {
    return '$count tarinoita';
  }

  @override
  String get editorPicksDeactivate => 'Poista käytöstä';

  @override
  String get editorPicksActivate => 'Aktivoi';

  @override
  String get editorPicksChangePriority => 'Muuta prioriteettia';

  @override
  String get editorPicksEdit => 'Muokkaa';

  @override
  String get editorPicksDeleteLabel => 'Poista';

  @override
  String get editorPicksPriorityHint => 'Prioriteetti (korkeampi = ylhäällä)';

  @override
  String get editorPicksCancel => 'PERUUTA';

  @override
  String get editorPicksSave => 'TALLENNA';

  @override
  String get editorPicksDeleteTitle => 'Poista valinta';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" poistetaan. Oletko varma?';
  }

  @override
  String get editorPicksDeleteButton => 'POISTA';

  @override
  String get editorPicksImportPublicLists => 'Tuo julkiset luettelot';

  @override
  String get editorPicksNoPublicLists => 'Julkisia lukulistoja ei löytynyt';

  @override
  String get editorPicksUnnamed => 'Nimetön';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator tarinoita';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" lisätty toimittajan valintoihin!';
  }

  @override
  String get editorPicksDefaultCurator => 'Codexin toimittajat';

  @override
  String get editorPicksNewPickTitle => 'Uusi toimittajan valinta';

  @override
  String get editorPicksTitleLabel => 'Otsikko';

  @override
  String get editorPicksTitleHint => 'Sadepäiviin...';

  @override
  String get editorPicksCuratorLabel => 'Toimittajan nimi';

  @override
  String get editorPicksCoverUrlLabel => 'Kannen URL-osoite (valinnainen)';

  @override
  String get editorPicksTagsLabel => 'Tunnisteet (pilkuilla erotettuna)';

  @override
  String get editorPicksTagsHint => 'romanttinen, seikkailu';

  @override
  String get editorPicksCreateButton => 'LUO';

  @override
  String get editorPicksCreatedSuccess => 'Uusi valinta luotu!';

  @override
  String get editorPicksEditTitle => 'Muokkaa valintaa';

  @override
  String get editorPicksCoverUrlShort => 'Kannen URL-osoite';

  @override
  String get editorPicksTagsShortLabel => 'Tunnisteet (pilkku)';

  @override
  String get editorPicksUpdateButton => 'PÄIVITYS';

  @override
  String get editorPicksSectionTitle => 'Toimittajan valinnat';

  @override
  String get storyDnaTitle => 'Sinun tarinasi DNA';

  @override
  String get storyDnaSubtitle => 'Luketottumuksesi';

  @override
  String get writerStories => 'Tarinoita';

  @override
  String get writerReads => 'Lukee';

  @override
  String get writerFollowers => 'Seuraajat';

  @override
  String get searchInStories => 'Etsi tarinoista...';

  @override
  String get collaboratorsTab => 'Yhteistyökumppanit';

  @override
  String get quickActions => 'Nopeat toiminnot';

  @override
  String get previewAction => 'Esikatselu';

  @override
  String get finishAction => 'Valmis';

  @override
  String get continueAction => 'Jatka';

  @override
  String get mapTab => 'Kartta';

  @override
  String get relationsTab => 'Suhteet';

  @override
  String get detailedAnalysis => 'Yksityiskohtainen analyysi';

  @override
  String get analyticsSubtitle =>
      'Tutustu tarinasi suorituskykyyn ja yleisöön.';

  @override
  String get editMetadata => 'Muokkaa metatietoja';

  @override
  String get markAsCompleted => 'Merkitse valmiiksi';

  @override
  String get markAsOngoing => 'Merkitse käynnissä olevaksi';

  @override
  String get dangerZone => 'Vaaravyöhyke';

  @override
  String get deleteStoryPermanently => 'Poista tarina pysyvästi';

  @override
  String get globalRanking => 'MAAILMANLAAJUINEN RANSKA';

  @override
  String get newAudioChapterTitle => 'Uusi äänikappale';

  @override
  String get untitledStory => 'Nimetön';

  @override
  String get anAuthor => 'Tekijä';

  @override
  String get tapToContinue => 'Jatka napauttamalla';

  @override
  String get deleteDraft => 'Poista luonnos';

  @override
  String get deleteDraftConfirm =>
      'Haluatko varmasti poistaa tämän luonnoksen pysyvästi?';

  @override
  String get deleteAction => 'Poista';

  @override
  String get analysisTab => 'Analyysi';

  @override
  String get notEnoughChaptersForAnalysis =>
      'Ei tarpeeksi lukuja analysoitavaksi.';

  @override
  String get engagementScore => 'Sitoutumispisteet';

  @override
  String get readingConsistency => 'Lukemisen johdonmukaisuus';

  @override
  String get chapterTransitionRate => 'luvun siirtymänopeus (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Hallinnoi tilausta';

  @override
  String get mySubscribers => 'Tilaajat';

  @override
  String get mySubscribersDesc => 'Tarkastele tilaajiasi';

  @override
  String get appearance => 'Ulkonäkö';

  @override
  String get mySubscriptionsTitle => 'Omat tilaukset';

  @override
  String get webVersionBeta => 'VERKKOVERSIO (BETA)';

  @override
  String get webServer => 'Web-palvelin';

  @override
  String webServerRunning(String url) {
    return 'Käynnissä: $url';
  }

  @override
  String get webServerDesc => 'Kirjoita tarinoitasi työpöytäselaimella';

  @override
  String get addressCopied => 'Osoite kopioitu leikepöydälle!';

  @override
  String get webVersionTitle => 'Codexin verkkoversio';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'Codex-verkkoversio on tällä hetkellä beta-vaiheessa ja aktiivisesti kehitteillä. Tämä ominaisuus on vain sovellusta käyttävien kirjoittajien käytettävissä.';

  @override
  String get whyWebVersion => 'Miksi Web-versio?';

  @override
  String get webFeature1 =>
      'Kirjoita mukavasti suurelle näytölle – käytä työpöytäsi laajakuvaruutua ja koko näppäimistöä kirjoittaaksesi tarinoitasi paljon tehokkaammin.';

  @override
  String get webFeature2 =>
      'Välitön synkronointi – kaikki puhelimeesi tai verkkoon kirjoittamasi näkyy välittömästi toisella alustalla.';

  @override
  String get webFeature3 =>
      'Ammattimainen kirjoituskokemus – vie kirjoittajakokemuksesi uudelle tasolle laajemman editorin, edistyneen työkalupalkin ja työpöydälle räätälöidyn käyttöliittymän avulla.';

  @override
  String get connectionInfo => 'Yhteystiedot';

  @override
  String get connectionDesc =>
      'Avaa yllä oleva osoite tietokoneesi selaimessa. Puhelimesi ja tietokoneesi on oltava samassa Wi-Fi-verkossa.';

  @override
  String get betaWarning =>
      'Jotkin ominaisuudet voivat olla rajoitettuja betavaiheen aikana tai odottamattomia virheitä saattaa ilmetä. Se tukee 13 eri kieltä, mutta käännöksiä saattaa puuttua. Palautteesi on meille erittäin arvokasta.';

  @override
  String get okButton => 'OK';

  @override
  String get themeTitle => 'Teema';

  @override
  String get themeLight => 'Kevyt';

  @override
  String get themeDark => 'Tumma';

  @override
  String get themeSystem => 'Järjestelmä';

  @override
  String get chooseTheme => 'Valitse teema';

  @override
  String get followDeviceSetting => 'Seuraa laitteen asetuksia';

  @override
  String get brightTheme => 'Kirkas teema';

  @override
  String get darkThemeDesc => 'Tumma teema';

  @override
  String get wrappedTotalReadTime => 'Kokonaislukuaika';

  @override
  String get wrappedReadHoursDesc => 'tuntia sukeltaa tarinoihin';

  @override
  String get wrappedWordMarathon => 'Sanamaraton';

  @override
  String get wrappedAuthorSoul => 'Kirjailija Soul';

  @override
  String get wrappedWordsWrittenDesc => 'kirjoitetut sanat';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Yläosa $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Codexin lukijoiden joukossa';

  @override
  String wrappedStreakDays(int days) {
    return '$days päivää';
  }

  @override
  String get wrappedStreakDesc => 'kirjoitti peräkkäin - mahtavaa!';

  @override
  String get wrappedKeepExploring => 'Jatka tutkimista!';

  @override
  String get challengeYearlyBooksDesc =>
      'Kuinka monta tarinaa aiot lukea tänä vuonna?';

  @override
  String get challengeMonthlyGenres => 'Genre Explorer';

  @override
  String get challengeMonthlyGenresDesc =>
      'Lue tarinoita eri genreissä tässä kuussa';

  @override
  String get challengeNewAuthorsDesc => 'Löydä uusia kirjailijoita tänä vuonna';

  @override
  String get challengeReadingHours => 'Lukumaraton';

  @override
  String get challengeReadingHoursDesc =>
      'Kuinka monta tuntia aiot lukea tänä vuonna?';

  @override
  String get challengeChaptersRead => 'Luku Hunter';

  @override
  String get challengeChaptersReadDesc =>
      'Kuinka monta lukua saat valmiiksi tänä vuonna?';

  @override
  String get challengeTypeTitle1 => 'Vuosittainen lukutavoite';

  @override
  String get challengeTypeTitle2 => 'Genre Explorer';

  @override
  String get challengeTypeTitle3 => 'Uusi kirjoittaja löytö';

  @override
  String get challengeTypeTitle4 => 'Lukumaraton';

  @override
  String get challengeTypeTitle5 => 'Luku Hunter';

  @override
  String get challengeTypeDesc1 => 'lukea tarinoita';

  @override
  String get challengeTypeDesc2 => 'löytää erilaisia genrejä';

  @override
  String get challengeTypeDesc3 => 'löytää uusia kirjoittajia';

  @override
  String get challengeTypeDesc4 => 'lue tunnit';

  @override
  String get challengeTypeDesc5 => 'lopeta luvut';

  @override
  String get bookClubNotStarted => 'Ei vielä alkanut';

  @override
  String get bookClubDefaultName => 'Kirjaklubi';

  @override
  String get bookClubWeek1 => 'Viikko 1';

  @override
  String get challengeDefault => 'haaste';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Kirjoitetaan...';

  @override
  String get startChatConversation =>
      'Aloita keskustelu lähettämällä ensimmäinen viesti.';

  @override
  String get chatBubblePost => 'Viesti';

  @override
  String get chatBubblePostNotFound => 'Viestiä ei löydy';

  @override
  String get chatBubbleAnonymous => 'Nimetön';

  @override
  String get chatBubbleStory => 'Tarina';

  @override
  String get chatBubbleRead => 'Lue';

  @override
  String get errorLoadingContent => 'Virhe ladattaessa sisältöä.';

  @override
  String get newLikeTitle => 'Uusi Tykkää!';

  @override
  String chapterWithNumber(int number) {
    return 'Luku $number';
  }

  @override
  String get nextChapter => 'SEURAAVA LUKU';

  @override
  String get prevChapter => 'EDELLINEN LUKU';

  @override
  String get shareSelectedText => 'Jaa valittu teksti';

  @override
  String get selectTextFirst => 'Valitse ensin teksti';

  @override
  String get shareAsDiscussionDescription => 'Jaa viestinä keskusteluissa';

  @override
  String get shareStoryToFriendDescription => 'Lähetä tarina viestinä';

  @override
  String get selectTextToShare => 'Valitse jaettava teksti';

  @override
  String get autoArrange => 'Automaattinen järjestely';

  @override
  String get factionPowerInfluence => 'Teho- ja vaikutusarvot';

  @override
  String get factionPower => 'Tehoa';

  @override
  String get factionInfluence => 'Vaikuttaa';

  @override
  String get factionLeader => 'Ryhmän johtaja';

  @override
  String get factionLeaderRole => 'Johtaja';

  @override
  String get factionNoLeaderSelected => 'Johtajaa ei ole valittu';

  @override
  String get factionNoLeader => 'Ei johtajaa';

  @override
  String get factionNoMembers => 'Tässä ryhmässä ei ole vielä jäseniä.';

  @override
  String factionPowerPercent(String value) {
    return 'Ryhmän teho: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Vaikutus: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Johtaja: $name';
  }

  @override
  String get factionPowerLabel => 'Tehoa';

  @override
  String get factionInfluenceLabel => 'Vaikuttaa';

  @override
  String get timelineDateLabel => 'Päivämäärä/aika';

  @override
  String get mapLoadError => 'Karttaa ei voitu ladata (CORS / verkko)';

  @override
  String get mapCartographyPanel => 'KARTOGRAFIA PANEELI';

  @override
  String get mapAllLocations => 'Kaikki paikat';

  @override
  String get mapNoLocationsFound => 'Paikkoja ei löytynyt.';

  @override
  String get mapPinLocationType => 'Sijaintityyppi';

  @override
  String get mapPinDefault => 'Vakiopiste';

  @override
  String get mapPinCastle => 'Linna / linnoitus';

  @override
  String get mapPinCity => 'Kaupunki/asutuspaikka';

  @override
  String get mapPinForest => 'Metsä / Alue';

  @override
  String get mapPinDungeon => 'Dungeon / Kellari';

  @override
  String get mapPinTemple => 'Temppeli / pyhä alue';

  @override
  String get relationTreeView => 'Sukupuu';

  @override
  String get relationNetworkView => 'Suhdeverkosto';

  @override
  String generationLevel(int level) {
    return 'Sukupolvi $level';
  }

  @override
  String get spouse => 'puoliso';

  @override
  String get siblings => 'Sisarukset';

  @override
  String get descendants => 'Jälkeläiset';

  @override
  String get ancestors => 'Esivanhemmat';

  @override
  String get familyTreeTab => 'Sukupuu';

  @override
  String get moreFamilyTrees => 'Lisää';

  @override
  String get createFamilyTree => 'Luo sukupuu';

  @override
  String get familyTreeName => 'Sukunimi';

  @override
  String get familyTreeNameHint => 'esim. Crawleyn perhe';

  @override
  String get addFamilyMember => 'Lisää jäsen';

  @override
  String get editFamilyMember => 'Muokkaa jäsentä';

  @override
  String get memberName => 'Nimi';

  @override
  String get memberNameHint => 'Syötä henkilön nimi';

  @override
  String get relatedTo => 'Liittyy';

  @override
  String get relationLabelTitle => 'Suhde';

  @override
  String get relationLabelHint => 'esim. Poika, tytär, puoliso, lapsenlapsi...';

  @override
  String get familyFounder => 'Perheen perustaja';

  @override
  String get noFamilyTreesYet => 'Sukupuita ei ole vielä luotu.';

  @override
  String get noMembersYet =>
      'Tässä puussa ei ole vielä jäseniä.\nAloita lisäämällä perustaja.';

  @override
  String get deleteFamilyTree => 'Poista sukupuu';

  @override
  String get deleteMember => 'Poista jäsen';

  @override
  String get familyTreeDeleteConfirm =>
      'Haluatko varmasti poistaa tämän sukupuun ja kaikki sen jäsenet?';

  @override
  String get memberDeleteConfirm => 'Haluatko varmasti poistaa tämän jäsenen?';

  @override
  String get familyTreeCreated => 'Sukupuu luotu.';

  @override
  String get selectNone => 'Ei mitään (Juuri esi-isä)';

  @override
  String get founderLabel => 'Perustaja';

  @override
  String get swipeUpDiscover => 'Pyyhkäise ylös löytääksesi';

  @override
  String get postSaved => 'Viesti tallennettu!';

  @override
  String get postUnsaved => 'Viesti poistettu tallennetuista.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Päivittäiset pyyhkäiset vasemmalle: $count';
  }

  @override
  String get matchEveryone => 'Kaikki';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Yhteiset kiinnostuksen kohteet: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Jaettu kaunokirjallisuuden maku ✍️';

  @override
  String get authorCompatibility => 'Kirjoittajien yhteensopivuus ✨';

  @override
  String get itsAMatch => 'SE ON OTTELU! 🎉';

  @override
  String get icebreakerPrompt =>
      'Jäänmurtaja: Kysy heiltä:\n\"Mikä inspiroi sinua eniten kirjoittaessasi?\" ✍️';

  @override
  String get addBook => 'Lisää kirja';

  @override
  String get matchProfilePreviewReason => 'Profiilin esikatselu ✨';

  @override
  String get profileDefaultName => 'Nimi';

  @override
  String get genrePsychology => 'Psykologia';

  @override
  String get genrePersonalGrowth => 'Henkilökohtainen kasvu';

  @override
  String get focusModeTitle => 'Tarkennustila (Pomodoro)';

  @override
  String get focusModeTooltip => 'Tarkennustila (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Aseta lukuaikasi ja pysy keskittyneenä. Ansaitset 25 XP:tä, kun aika loppuu!';

  @override
  String get focusModeComplete =>
      'Olet onnistuneesti suorittanut tarkennustilan! Ansaitsit 25 XP:tä.';

  @override
  String get focusModeCongrats => 'Onnittelut!';

  @override
  String get focusModeClose => 'Sulje';

  @override
  String get focusModePause => 'Tauko';

  @override
  String get focusModeResume => 'Jatka';

  @override
  String get focusModeStop => 'Pysähdy';

  @override
  String get focusModeTestLabel => '10 s (testitila)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Min';
  }

  @override
  String get messagesTab => 'Viestit';

  @override
  String get newDiscussion => 'UUSI KESKUSTELU';

  @override
  String get filters => 'SUODATTIMET';

  @override
  String get allPosts => 'Kaikki viestit';

  @override
  String get popularTopics => 'Suosittuja aiheita';

  @override
  String get myPosts => 'Omat viestit';

  @override
  String get communityFeed => 'Yhteisön syöte';

  @override
  String get searchDiscussionsHint => 'Hae keskusteluja...';

  @override
  String get popupAnnouncements => 'Popup-ilmoitukset';

  @override
  String get popupAnnouncementsDesc =>
      'Hallitse mukautettuja ilmoitusten ponnahdusikkunoita, jotka näytetään käyttäjille sovelluksen ja verkon käynnistämisen yhteydessä.';

  @override
  String get newPopupAnnouncement => 'Uusi popup-ilmoitus';

  @override
  String get editPopupAnnouncement => 'Muokkaa ilmoitusta';

  @override
  String get popupTitle => 'Ilmoituksen otsikko';

  @override
  String get popupMessage => 'Ilmoitusviesti';

  @override
  String get popupImageUrl => 'Bannerikuvan URL-osoite (valinnainen)';

  @override
  String get popupButtonText => 'Painikkeen teksti';

  @override
  String get popupActionUrl => 'Toimintalinkki (URL - valinnainen)';

  @override
  String get popupActiveDays => 'Näytön kesto';

  @override
  String get popupPlatform => 'Kohdealusta';

  @override
  String get popupAllPlatforms => 'Kaikki alustat';

  @override
  String get popupOnlyMobile => 'Vain mobiili';

  @override
  String get popupOnlyWeb => 'Vain Web';

  @override
  String get popupPublishNow => 'Julkaise nyt';

  @override
  String get popupAutoTranslateAll => 'Käännä kaikille kielille';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Onnistuneesti käännetty automaattisesti 13 kielelle! Tarkista tarkistettavat välilehdet.';

  @override
  String get popupPreview => 'Esikatselu';

  @override
  String get popupPreviewMode => 'Esikatselutila (järjestelmänvalvojan testi)';

  @override
  String get popupStatistics => 'Tilastot';

  @override
  String get popupViews => 'Näkymät';

  @override
  String get popupClicks => 'Napsautukset';

  @override
  String get popupCtr => 'Napsautussuhde (CTR)';

  @override
  String get popupRemainingDays => 'Jäljellä oleva kesto';

  @override
  String get popupUnlimited => 'Rajoittamaton / rajoittamaton';

  @override
  String get popupResetStats => 'Nollaa tilastot';

  @override
  String get popupDeleteConfirm =>
      'Haluatko varmasti poistaa tämän ilmoituksen?';

  @override
  String get popupResetStatsConfirm =>
      'Haluatko varmasti nollata tilastolliset laskurit?';

  @override
  String get popupNoAnnouncements => 'Ponnahdusikkunoita ei ole vielä lisätty.';

  @override
  String get popupInspectNow => 'Tarkista nyt';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Voit tilata kirjoittajan ja käyttää premium-sisältöä Codex-mobiilisovelluksella.';

  @override
  String get subscriptionRequiredNotice =>
      'Tilaushakemusta ei ole hyväksytty tai aktiivinen.';

  @override
  String get directMessages => 'Suorat viestit';

  @override
  String get selectChatToStart =>
      'Aloita chattailu valitsemalla keskustelu luettelosta.';

  @override
  String get searchChats => 'Hae chateista tai käyttäjistä...';

  @override
  String get typeYourMessage => 'Kirjoita viesti...';

  @override
  String get onlineNow => 'verkossa';

  @override
  String get adminPortal => 'Codexin hallintaportaali';

  @override
  String get adminPortalSubtitle =>
      'Täydellinen järjestelmä-, sisältö- ja käyttäjähallintakeskus';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Poista tarina';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Se lähettää emoji-kukka-ilmoituksia käyttäjien laitteen kielen mukaan.';

  @override
  String get profilBasariylaTamamlandi => 'Profiili suoritettu onnistuneesti!';

  @override
  String get yetkisizErisim => '⛔ LUVATON PÄÄSY';

  @override
  String get yeniHikayeBaslat => 'Aloita uusi tarina';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Suuri kuva, joka näkyy profiilisi yläosassa. Suositus: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Ilmoitus lähetetty count käyttäjälle!';

  @override
  String get buHikayeYetiskinIcerik =>
      'Tämä tarina sisältää vain aikuisille suunnattua sisältöä.';

  @override
  String get gider => 'KULUT';

  @override
  String get dugumKaydedildi => 'Solmu on tallennettu.';

  @override
  String get str1Bolum => '1 jakso';

  @override
  String get yeniBolumYaz => 'Kirjoita uusi luku';

  @override
  String get hikayeYayinlansinMi => 'Julkaistaanko tarina?';

  @override
  String get kanalBulunamadi => 'Kanavaa ei löydy.';

  @override
  String get str7Gun1Hafta => '7 päivää (1 viikko)';

  @override
  String get hataNexterror => 'Virhe: next.error';

  @override
  String get paraKazanmaSatinAlma => 'Rahan ansaitseminen, ostot ja vastuut';

  @override
  String get istatistiklerSifirlandi => 'Tilastot on nollattu.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Ei vielä kommentteja.\\nOle ensimmäinen kommentoija!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Hands-free älykäs vieritys';

  @override
  String get bolumBasligiYazin => 'Kirjoita osion otsikko...';

  @override
  String get hikayeyiSil1 => 'POISTA TARINA';

  @override
  String get bosBolumEkle => 'Lisää tyhjä osio';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Et voi lähettää lahjoja omaan tarinaasi!';

  @override
  String get ortalamaOkumaSuresi => 'KESKIMÄÄRÄINEN LUKEMIAIKA';

  @override
  String get kapakFotografiGuncellendi => 'Kansikuva päivitetty!';

  @override
  String get buHikayeIcinHediye =>
      'Lahjojen lähetysominaisuus ei ole aktiivinen tässä tarinassa.';

  @override
  String get henuzTartismaBulunmuyor => 'Ei vielä keskusteluja.';

  @override
  String get girisYapmalisiniz => 'Sinun täytyy kirjautua sisään.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Velho on valmistellut seikkailusi!';

  @override
  String get magazaUrunIdSku => 'Kaupan tuotetunnus (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'LÄHETÄ ILMOITUS KAIKILLE KÄYTTÄJILLE';

  @override
  String get bolumleriYonet => 'Hallitse osioita';

  @override
  String get girisYapmanizGerekiyor => 'Sinun täytyy kirjautua sisään';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Kun lisäät solmuja, tiekartta luodaan automaattisesti.';

  @override
  String get islemYapiliyor => 'Kauppa käynnissä...';

  @override
  String get ulkeDagilimi => '🌍 MAAJAKELU';

  @override
  String get tarihformatdatedata => 'PÄIVÄYS: _formatDate(data[';

  @override
  String get metinKopyalandi => 'Teksti kopioitu';

  @override
  String get secenekI1Orn => 'Vaihtoehto i + 1 (esim.: Siirrä vasemmalle)';

  @override
  String get profilFotografi => 'Profiilikuva';

  @override
  String get sonGuncellenen => 'Viimeksi päivitetty';

  @override
  String get sesDosyasiBasariylaYuklendi => 'Äänitiedoston lähetys onnistui.';

  @override
  String get buyut => 'suurentaa';

  @override
  String get hikayeBasariylaSilindi => 'Tarina on poistettu onnistuneesti.';

  @override
  String get henuzKullaniciDilVerisi => 'Käyttäjän kielitietoja ei vielä ole.';

  @override
  String get codexYoneticiKonsolu => 'Codex Admin Console';

  @override
  String get str30Gun1Ay => '30 päivää (1 kuukausi)';

  @override
  String get sesEsleme => 'Voice Matching';

  @override
  String get pleaseSelectAChannel => 'Valitse kanavan kuva';

  @override
  String get coinMiktari => 'KOLIKON MÄÄRÄ';

  @override
  String get siralamayiGuncelle => 'Päivitä Ranking';

  @override
  String get str2026CodexTumHaklari =>
      '© 2026 Codex. Kaikki oikeudet pidätetään.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Äänesi on rekisteröity onnistuneesti! Tarinan kohtalo selviää.';

  @override
  String get gelir => 'TULOT';

  @override
  String get birMesajYazinGondermek =>
      'Kirjoita viesti... (Enter lähettääksesi, Vaihto+Enter uudelle riville)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Hallinnoi tilisi suojausta ja käyttäjäasetuksia.';

  @override
  String get profilFotografiGuncellendi => 'Profiilikuva päivitetty!';

  @override
  String get profiliGor => 'Katso Profiili';

  @override
  String get gelismisOzellikler => 'LISÄOMINAISUUDET';

  @override
  String get sekmeBulunamadi => 'Välilehteä ei löydy';

  @override
  String get appleGirisHatasiE => 'Applen kirjautumisvirhe: e';

  @override
  String get profiliGoruntule => 'Näytä profiili';

  @override
  String get detayIcinTikla => 'Napsauta saadaksesi lisätietoja';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Ota AI-ominaisuudet käyttöön/pois päältä kaikille käyttäjille.';

  @override
  String get str1BuradanBasla => '1. ALOITA TÄSTÄ';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Haluatko varmasti kirjautua ulos tililtäsi?';

  @override
  String get ornekAlintiEkle => '🎲 Lisää esimerkkilainaus';

  @override
  String get str3Gun => '3 päivää';

  @override
  String get hikayeDallanmaHaritasi => 'Tarinan haarautumiskartta';

  @override
  String get enCokOkunan10 => '10 luetuinta tarinaa';

  @override
  String get yazarVeyaKullaniciAra => 'Hae tekijää tai käyttäjää...';

  @override
  String get buyuMaceraOkulVe =>
      'Taikuutta, seikkailua, koulua ja mukaansatempaavia maailmankaikkeuksia';

  @override
  String get ornCodex32Buyuk => 'Esim: Codex 3.2:n suuri päivitys!';

  @override
  String get yeniBolumOlusturVe => 'Luo ja liitä uusi osio';

  @override
  String get otomatikTaslakOlusturur => 'Luo luonnokset automaattisesti';

  @override
  String get yorumunuzuYazin => 'Kirjoita kommenttisi...';

  @override
  String get lutfenBirHikayeSecin => 'Valitse tarina.';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'Julkaise maksullisena tarinana';

  @override
  String get degistir => 'Muuta';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Ilmoitus lähetetty laskea käyttäjä kielillä [selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi =>
      'Toistettavia tiedostoja ei löytynyt';

  @override
  String get yoneticiPaneliniAc => 'Avaa hallintapaneeli';

  @override
  String get siralama => 'Järjestely';

  @override
  String get henuzMesajinizYok => 'Sinulla ei ole vielä viestejä';

  @override
  String get str10801620Onerilir => '1080×1620 suositus';

  @override
  String get okumaHizi => 'Lukunopeus';

  @override
  String get lutfenEnAzBir =>
      'Täytä otsikko ja ilmoituksen teksti vähintään yhdellä kielellä.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Viittauslinkki (URL - yhteinen kaikille kielille)';

  @override
  String get str14Gun2Hafta => '14 päivää (2 viikkoa)';

  @override
  String get str10Bolum => '10 jaksoa';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'Sukupuolitietoja ei vielä ole.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Alustan säännöt, käyttöehdot ja tietosuojakäytännöt.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Pyöreä avatar, joka näkyy tarinoissasi ja kommenteissasi.';

  @override
  String get sehirDagilimi => '🏙️ KAUPUNKIJAKELU';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Lähettää ilmoituksen kaikille käyttäjille.';

  @override
  String get tumHayaletVerileriSiler =>
      'Poistaa kaikki haamutiedot ja synkronoi laskurit todellisiin tietoihin.';

  @override
  String get altin => 'Kulta';

  @override
  String get enCokBegenilen => 'Eniten tykätty';

  @override
  String get magazaUrunId => 'KAUPPA TUOTETUNNUS';

  @override
  String get enFazla2Secenek => 'Enintään 2 vaihtoehtoa';

  @override
  String get kisaBirAltNot => 'Voit lisätä lyhyen alaviitteen tai kontekstin.';

  @override
  String get kapakResmiSec => 'Valitse Kansikuva';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Käyttäjille näytettävä ilmoitusteksti...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Haluatko varmasti poistaa tämän osion? Tätä toimintoa ei voi kumota.';

  @override
  String get nasilYapilir => 'Miten?';

  @override
  String get dileOzelBildirim => 'KIELI ERITYISET HUOMAUTUKSET';

  @override
  String get fotografYuklenemediE => 'Kuvan lataaminen epäonnistui: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Uusi osio luotu ja linkitetty: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Kanavalle ei ole vielä lähetetty viestejä.';

  @override
  String get ozelBirArkaPlan =>
      'Lataa mukautettu taustakuva tai muokkaa väriliukuvärejä.';

  @override
  String get yeniDuyuru => 'UUSI ILMOITUS';

  @override
  String get str90Gun3Ay => '90 päivää (3 kuukautta)';

  @override
  String get duyuruSilindi => 'Ilmoitus on poistettu.';

  @override
  String get hataSnapshoterror => 'Virhe: snapshot.error';

  @override
  String get yorumGonderilemedi => 'Kommenttia ei voitu lähettää.';

  @override
  String get duyuruyuSil => 'Poista ilmoitus';

  @override
  String get buHikayeyeIlkYorumu =>
      'Ole ensimmäinen, joka kommentoi tätä tarinaa!';

  @override
  String get ilkBolumuYaz => 'Kirjoita ensimmäinen luku';

  @override
  String get gelismisDuzenleyici => 'Edistynyt editori';

  @override
  String get bildirimIcerigi => 'Ilmoituksen sisältö';

  @override
  String get bolumBasligi => 'Osion otsikko...';

  @override
  String get buHikayeninTelifHaklari =>
      'Tämän tarinan tekijänoikeudet kuuluvat minulle.';

  @override
  String get coinMiktari1 => 'Kolikoiden määrä';

  @override
  String get sesEslemeleriKaydedildi => 'Ääniosuuksia tallennettu!';

  @override
  String get str3YazarNotuAciklama =>
      '3. Tekijän huomautus/kuvaus (valinnainen)';

  @override
  String get kirpBaslangic => 'Trimmauksen aloitus';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Ansaitse rahaa teoksistasi, korota tekijän asemaasi ja osallistu tapahtumiin.';

  @override
  String get enCokOkunan => 'Luetuin';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Monikielinen pop-up-ilmoitus julkaistu onnistuneesti!';

  @override
  String get sesliOkumaTts => 'Lue ääneen (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (currencySym)';

  @override
  String get onizleTest => 'Esikatselu (testi)';

  @override
  String get ceviriHatasiE => 'Käännösvirhe: e';

  @override
  String get hataE => 'Virhe: e';

  @override
  String get sesDosyasiSecilirkenHata => 'Virhe äänitiedoston valinnassa: e';

  @override
  String get konumAlinamadiE => 'Sijaintia ei saatu: e';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'Korjaukset tallentavat sekvenssitiedot.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Toimitettu onnistuneesti kaikille käyttäjille.';

  @override
  String get anaSayfayaDon => 'Palaa kotisivulle';

  @override
  String get yeniSohbetBaslat => 'Aloita uusi chat';

  @override
  String get satis => 'MYYNTI';

  @override
  String get vazgec => 'Peruuta';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Kirjoita lyövä lause tai lainaus, joka kiinnittää lukijoiden huomion.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Päivitä, niin saat ilman mainoksia, eksklusiivisia jaksoja ja paljon muuta.';

  @override
  String get koleksiyonAdi => 'Kokoelman nimi...';

  @override
  String get yeniYorum => 'Uusi kommentti';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Tarinasi näkyy lukijoille. Haluatko jatkaa?';

  @override
  String get kucult => 'vähentää';

  @override
  String get sistemOnarildiResult => '✅ Järjestelmä korjattu: tulos[';

  @override
  String get topluSistemMesaji => 'Joukkojärjestelmäviesti';

  @override
  String get str365Gun1Yil => '365 päivää (1 vuosi)';

  @override
  String get burasiHenuzBaglanmadi => 'Tämä paikka ei ole vielä yhteydessä!';

  @override
  String get dileOzelTopluBildirim => 'Kielikohtainen joukkoilmoitus';

  @override
  String get mesajIcerigi => 'Viestin sisältö';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Jaksot, joita voit kuunnella mestarinäyttelijöiltä';

  @override
  String get ayarlarYakindaEklenecek => 'Asetukset lisätään pian';

  @override
  String get simdiYukselt => 'PÄIVITYS NYT';

  @override
  String get yorumBegenisi => 'Kommentoi Tykkää';

  @override
  String get oynatmaHatasiE => 'Toistovirhe: e';

  @override
  String get gorselAfisUrlIstege =>
      'Kuvan/bannerin URL-osoite (valinnainen – yleinen)';

  @override
  String get hemenBaslayalim => 'Aloitetaan nyt!';

  @override
  String get gecersizGorselUrl => '⚠️ Virheellinen kuvan URL-osoite';

  @override
  String get ileri => 'Eteenpäin';

  @override
  String get gumus => 'Hopeaa';

  @override
  String get yazarlar => 'Tekijät';

  @override
  String get siteyeDon => 'Palaa sivustolle';

  @override
  String get destekYaniti => 'Tukivastaus';

  @override
  String get kesifAkisindaAlintiPaylasin => 'Jaa lainauksia löytösyötteessä';

  @override
  String get str1HikayeBaglantisiIstege => '1. Tarinalinkki (valinnainen)';

  @override
  String get usernameStreakGunSeri =>
      '@käyttäjänimi • 🔥 sarjapäivän sarja • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Uusitaan automaattisesti kuukausittain';

  @override
  String get ornIncele => 'Esim: Tarkista';

  @override
  String get yetiskinIcerik18 => 'Aikuissisältö (18+)';

  @override
  String get yorumunuzGonderildi => 'Kommenttisi on lähetetty!';

  @override
  String get baskaBirHikayedenIlham => 'Toisen tarinan innoittamana';

  @override
  String get baslikVeIcerikBos => 'Otsikko ja sisältö eivät voi olla tyhjiä!';

  @override
  String get lutfenOnceBirDilde =>
      'Kirjoita otsikko ja viesti ensin yhdellä kielellä ja käännä sitten automaattisesti.';

  @override
  String get herkeseGonder => 'LÄHETÄ KAIKILLE';

  @override
  String get kapakFotografi => 'Kansikuva';

  @override
  String get cikar => 'KINNOSTA';

  @override
  String get henuzYasVerisiBulunmuyor => 'Ikätietoja ei vielä ole.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Otsikko (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => 'Kirjoita lainaus tai tiiseriteksti.';

  @override
  String get mesajiniz => 'Viestisi...';

  @override
  String get hataOlustuE => 'Tapahtui virhe: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Ilmoituksia lähetetään...';

  @override
  String get yalnizcaCodex => 'Vain Codex';

  @override
  String get toplulugunEnCokOkudugu =>
      'Tarinat, joita yhteisö lukee ja joista puhuu eniten';

  @override
  String get ortakliktanCikar => 'Poistu kumppanuudesta';

  @override
  String get bolumKaydedildi => 'Jakso tallennettu';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Käytä järjestelmän hallinta-, valvonta-, rahoitus- ja esittelytyökaluja.';

  @override
  String get alintilandi => 'Lainattu';

  @override
  String get dahaFazlaGor => 'Katso lisää';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'Aloita ohjatulla toiminnolla (johdanto + 2 loppua)';

  @override
  String get str1Gun => '1 päivä';

  @override
  String get gorselGonder => 'Lähetä kuva';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'EI OLE ODOTTAVAA TILAUSHAKEMUKSIA.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Äänitarinoita ja kertomuksia';

  @override
  String get bolumSilindi => 'Osio poistettu';

  @override
  String get ornHarikaHaber => 'Esim: Hienoja uutisia! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Kerro tarinasi yksityiskohtaisesti ja jaa se maailman kanssa';

  @override
  String get hikayeleriniKesfetYazVe => 'Löydä, kirjoita ja jaa tarinoitasi.';

  @override
  String get hikayeyiGoruntule => 'Näytä tarina';

  @override
  String get bildirimBasligi => 'Ilmoituksen otsikko';

  @override
  String get ornYeniBolumYayinlandi =>
      'Esimerkki: Uusi jakso on julkaistu, lue se nyt! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Yhteisön uudet loistavat kirjoittajat';

  @override
  String get silinecek => 'Poistetaan';

  @override
  String get buPaneleErismekIcin =>
      'Sinun on kirjauduttava sisään päästäksesi tähän paneeliin.';

  @override
  String get str2AlintiTeaserMetni => '2. Lainaus ja kiusantekoteksti';

  @override
  String get henuzAktifOkurVerisi => 'Aktiivisia lukijatietoja ei vielä ole.';

  @override
  String get tirnakIcineAl => '❝ Laita se lainausmerkkeihin';

  @override
  String get ornBolum4 => 'Esimerkki: Luku 4';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ Monikielinen tiedote päivitetty!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ laske päivitetty, korjattu puuttuva profiili!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Piilotetut helmet huippupisteillä odottamassa löytämistään';

  @override
  String get fiyat => 'HINTA (\\)';

  @override
  String get kirpBitisSil => 'Leikkaa loppu (poista)';

  @override
  String get kapsamliSistemOnarimi => 'Kattava järjestelmäkorjaus';

  @override
  String get romanVeyaOykuKurgusu => 'Luo romaani tai novelli';

  @override
  String get str4GorselDegradeTasarimi =>
      '4. Visuaalinen ja gradienttisuunnittelu';

  @override
  String get henuzBolumEklenmemis => 'Jaksoja ei ole vielä lisätty.';

  @override
  String get lutfenBirAlintiVeya1 => 'Kirjoita lainaus tai tiivistelmä.';

  @override
  String get teaserPaylas => 'Jaa Teaser';

  @override
  String get monetizationAndResponsibilities =>
      'Rahan ansaitseminen, ostot ja vastuut';

  @override
  String get voiceMappingsSaved => 'Ääniosuuksia tallennettu!';

  @override
  String get storyLinkOptional => '1. Tarinalinkki (valinnainen)';

  @override
  String get quoteTeaserTextTitle => '2. Lainaus ja kiusantekoteksti';

  @override
  String get writeCatchySentenceOrQuote =>
      'Kirjoita lyövä lause tai lainaus, joka kiinnittää lukijoiden huomion.';

  @override
  String get authorNoteOptional => '3. Tekijän huomautus/kuvaus (valinnainen)';

  @override
  String get addShortNoteOrContext =>
      'Voit lisätä lyhyen alaviitteen tai kontekstin.';

  @override
  String get imageAndGradientDesign =>
      '4. Visuaalinen ja gradienttisuunnittelu';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Lataa mukautettu taustakuva tai muokkaa väriliukuvärejä.';

  @override
  String get copyrightBelongsToMe =>
      'Tämän tarinan tekijänoikeudet kuuluvat minulle.';

  @override
  String get matureContent18 => 'Aikuissisältö (18+)';

  @override
  String get storyContainsMatureContent =>
      'Tämä tarina sisältää vain aikuisille suunnattua sisältöä.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Ainutlaatuinen sarja, jonka voit lukea vain Codexista';

  @override
  String get mostReadAndDiscussedStories =>
      'Tarinat, joita yhteisö lukee ja joista puhuu eniten';

  @override
  String get top10ReadStories => '10 luetuinta tarinaa';

  @override
  String get audioStoriesAndNarrations => '🎙️ Äänitarinoita ja kertomuksia';

  @override
  String get episodesNarratedByMasters =>
      'Jaksot, joita voit kuunnella mestarinäyttelijöiltä';

  @override
  String get magicAdventureSchoolUniverses =>
      'Taikuutta, seikkailua, koulua ja mukaansatempaavia maailmankaikkeuksia';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Yhteisön uudet loistavat kirjoittajat';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Piilotetut helmet huippupisteillä odottamassa löytämistään';

  @override
  String get manageAccountSecurityPreferences =>
      'Hallinnoi tilisi suojausta ja käyttäjäasetuksia.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Ansaitse rahaa teoksistasi, korota tekijän asemaasi ja osallistu tapahtumiin.';

  @override
  String get platformRulesTermsPrivacy =>
      'Alustan säännöt, käyttöehdot ja tietosuojakäytännöt.';

  @override
  String get accessAdminToolsAndFinance =>
      'Käytä järjestelmän hallinta-, valvonta-, rahoitus- ja esittelytyökaluja.';

  @override
  String get startNewStory => 'Aloita uusi tarina';

  @override
  String get createNovelOrStoryPlot => 'Luo romaani tai novelli';

  @override
  String get shareQuoteInExploreFeed => 'Jaa lainauksia löytösyötteessä';

  @override
  String get supportReply => 'Tukivastaus';

  @override
  String get invalidImageUrlWarning => '⚠️ Virheellinen kuvan URL-osoite';

  @override
  String get incomeHeader => 'TULOT';

  @override
  String get expenseHeader => 'MENEE';

  @override
  String get salesHeader => 'MYYNTI';

  @override
  String get bulkSystemMessage => 'Joukkojärjestelmäviesti';

  @override
  String get sendsNotificationToAllUsers =>
      'Lähettää ilmoituksen kaikille käyttäjille.';

  @override
  String get languageSpecificBulkNotification =>
      'Kielikohtainen joukkoilmoitus';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Se lähettää emoji-kukka-ilmoituksia käyttäjien laitteen kielen mukaan.';

  @override
  String get updateRankings => 'Päivitä Ranking';

  @override
  String get repairsRecordOrderData =>
      'Korjaukset tallentavat sekvenssitiedot.';

  @override
  String get comprehensiveSystemRepair => 'Kattava järjestelmäkorjaus';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Poistaa kaikki haamutiedot ja synkronoi laskurit todellisiin tietoihin.';

  @override
  String get coverPhotoLabel => 'Kansikuva';

  @override
  String get coverPhotoDesc =>
      'Suuri kuva, joka näkyy profiilisi yläosassa. Suositus: 1500x500px';

  @override
  String get profilePhotoLabel => 'Profiilikuva';

  @override
  String get profilePhotoDesc =>
      'Pyöreä avatar, joka näkyy tarinoissasi ja kommenteissasi.';

  @override
  String get silverTier => 'hopeaa';

  @override
  String get goldTier => 'kultaa';

  @override
  String get payAction => 'MAKSAA';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Tätä toimintoa ei voi kumota. Tarinasi, sen luvut ja hahmot on poistettu kokonaan.';

  @override
  String get sendAction => 'LÄHETÄ';

  @override
  String get quotedLabel => 'Lainattu';

  @override
  String get likesLabel => 'kuten';

  @override
  String get commentLikesLabel => 'Kommentoi Tykkää';

  @override
  String get newReplyLabel => 'Uusi vastaus';

  @override
  String get chaptersHeader => 'OSIOT';

  @override
  String get appearanceHeader => 'NÄKYMÄ';

  @override
  String get libraryNav => 'kirjasto';

  @override
  String get evetOkumaEkraninda => 'Kyllä! Lukunäytöllä';

  @override
  String get epikDunyalar => 'Eeppiset maailmat';

  @override
  String get kaldiginYerdenDevamEt => 'Jatka siitä mihin jäit';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Aika oli illuusio; Olimme kaksi sielua, jotka olivat eksyksissä tuossa illuusiossa.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Hinnoitteluasetusten muokkaaminen edellyttää, että olet ensin julkaissut maksullisen alkuperäisteoksen tekijäportaalista.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Saatat joutua hankkimaan sen MainScreeniltä tai yksinkertaisesti';

  @override
  String get sifremiUnuttum => 'Unohditko salasanani?';

  @override
  String get kalbimeDanisirim => 'Konsultoin sydäntäni';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World on erityinen osio, jonka avulla voit kertoa tarinan universumista yksityiskohtaisesti. Siinä on kolme välilehteä:\\n\\n• Hahmot: Tarinan hahmojen profiilit, ominaisuudet ja suhteet.\\n• Maailma ja sanakirja: tarinaan liittyvät termit, paikat ja käsitteet.\\n• Aikajana: tarinan tapahtumien kronologinen järjestys.\\n\\nTarinan lisätietosivulla.';

  @override
  String get tartismaCodex => 'Keskustelu - Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Luku';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Tekijän merkkivirhe: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'SUORITUSKYKYMITTARIAT';

  @override
  String get hikayeDiliniSecin => 'Valitse tarinan kieli';

  @override
  String get maceraVeKesif => 'Seikkailu ja tutkimus';

  @override
  String get baglanmadi => 'Ei yhdistetty!';

  @override
  String get islemIptalEdildi => 'Kauppa on peruttu.';

  @override
  String get googlePlayStoreGuvenli => 'Google Play Kaupan suojattu maksu';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Rekisteröity käyttäjä';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Loppumisajan tulee olla alkua edellä!';

  @override
  String get kuslar => 'lintuja';

  @override
  String get ispanya => 'Espanja';

  @override
  String get ctrOrani => 'Napsautussuhde';

  @override
  String get premium => 'Premium\\';

  @override
  String get hizliGecildi => 'SE OLI NOPEA';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Avaa lukitus $coinCost kolikoilla';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Lisätty: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Taustaviestinkäsittelyvirhe: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'Joukkoostoalennus (koko kirja)';

  @override
  String get aytugCan => 'Aytug voi';

  @override
  String get empatiVeSefkat => 'Empatiaa ja myötätuntoa';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Rahat eivät riitä tai on tapahtunut virhe.';

  @override
  String get buBolumuSadeceAbonelerinize => 'Tee tämä osio vain tilaajillesi.';

  @override
  String get codexCoinPackage => 'Codex-kolikkopaketti';

  @override
  String get muzikZatenCaliyor => 'Musiikki soi jo.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapperin virheenkorjaus: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Myyntiraportit';

  @override
  String get subscriptionpricecoins => 'tilausPriceCoins';

  @override
  String get goToProfileSettings =>
      'Siirry kohtaan Profiili > Asetukset > Kieli vaihtaaksesi turkin, englannin ja muiden tuettujen kielten välillä.';

  @override
  String get hakkimizda => 'Tietoja meistä';

  @override
  String get kategori => 'Luokka';

  @override
  String get guvendigimInsanlaraSorarim => 'Kysyn ihmisiltä, joihin luotan';

  @override
  String get kalpCarpintisi => 'Sydämen sydämentykytys';

  @override
  String get sistemTemaAyarlari => 'Järjestelmä- ja teemaasetukset';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Speed';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Kolikot';
  }

  @override
  String get butonuylaErisebilirsiniz => 'Pääset siihen painikkeella.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Jos et näe sähköpostia postilaatikossasi, tarkista **Roskaposti**-kansio.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg sitten';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Minkä aseen valitsisit taistelussa?';

  @override
  String get insanSesiniOnPlana => 'Tuo ihmisäänen esiin';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'Luodaksesi ensimmäisen tarinasi';

  @override
  String get aylikAbonelik => 'kuukausittainen tilaus';

  @override
  String get gonderiniYenidenPaylasti => '] jakoi viestisi uudelleen.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Suositun streamin virhe: $e';
  }

  @override
  String get istatistiklerPerformans => 'Tilastot ja suorituskyky';

  @override
  String get butonunuKullanin => 'Käytä painiketta.';

  @override
  String get morRuya => 'Purppura unelma';

  @override
  String get ruyalarindaNeGorursun => 'Mitä näet unissasi?';

  @override
  String get liderBenYonetirim => 'Johtaja – minä johdan';

  @override
  String get studyoYankisi => 'Studio Echo';

  @override
  String get yazarinMelekYatirimcisiOl =>
      'Ryhdy kirjoittajan enkelisijoittajaksi';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex Coins -rahaa hyvitetään tilillesi automaattisesti joka kuukausi.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Voit käyttää ilmoituksia yläpalkin kellokuvakkeesta. Saat ilmoituksia tapahtumista, kuten uusista seuraajista, jaksojen tykkäyksistä, kommenteista ja otteluista.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Aloita lukujesi kirjoittaminen valitsemalla jokin muodoista. Voit muotoilla tekstiä edistyneellä Rich Text Editorilla.';

  @override
  String get baskalariniKorumayaCalisirim => 'Yritän suojella muita';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Et ole vielä kirjoittanut tätä osaa tarinasta...';

  @override
  String get digerBelirtilmemis => 'Muu / Määrittelemätön';

  @override
  String get hikayeTamamlandiMi => 'Onko tarina valmis?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Virhe noudettaessa profiilia: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Voit poistaa tilisi pysyvästi kohdasta Profiili > Asetukset > Tilinhallinta. Poistaminen edellyttää salasanan vahvistusta. Tämä toiminto on peruuttamaton, ja kaikki tarinasi, kommenttisi ja tietosi poistetaan pysyvästi.';

  @override
  String get abonelikBasarili => 'Tilaus onnistui!';

  @override
  String get esi => 'vaimo';

  @override
  String get sirlar => 'salaisuuksia';

  @override
  String get enKaliteliGorunumIcin =>
      'Parhaan kuvanlaadun saamiseksi suosittelemme valitsemaan kuvan, jonka kuvasuhde on 1:1 (neliö) ja jonka koko on vähintään 1080x1080px.';

  @override
  String get rusca => '🇷🇺 venäjä (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'Lyhyt kuvaus (Synopsis / Blurb)';

  @override
  String get kalkisaSonOnSaniye =>
      'Kymmenen sekuntia lentoonlähtöön. En katsonut taaksepäin, ennen kuin maailmasta tuli pieni sininen piste alla. Olimme viimeiset elossa olevat ihmiset.';

  @override
  String get ogle => 'keskipäivällä';

  @override
  String get eserUcretlendirmesi => 'Työn hinnoittelu';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays päivää';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'EI OLE YHTEYTTÄ MISSÄÄN (Valitse napauttamalla)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Angel Investors of the Story (Boss Wall)';

  @override
  String get yonetimPaneli => 'Hallintopaneeli';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'Vahvistusviesti on lähetetty uudelleen. Tarkista postilaatikkosi.';

  @override
  String get yeniProfilCercevenAktif => 'Uusi profiilikehyksesi on aktiivinen!';

  @override
  String get karanlikOrmanaDogruKossun =>
      'Anna hänen juosta kohti pimeää metsää';

  @override
  String get yasSiniri => 'Ikäraja';

  @override
  String get kategori1 => 'KATEGORIA *';

  @override
  String get seftali => '🍑 Persikka';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'onnistunut';

  @override
  String get ispanyolcaEs => 'espanja (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Kaikki mainokset poistetaan, keskeytymätön lukukokemus.';

  @override
  String get ortalamaOkunmaHikaye => 'KESKIMÄÄRÄISET LUKEMUKSET / TARINAT';

  @override
  String get derinSulardaGecenBir =>
      'Taistelu selviytymisestä syvissä vesissä.';

  @override
  String get cevrimici => ') • Online';

  @override
  String get gecmistenSil => 'Poista historiasta';

  @override
  String get sosyalMedyaBaglantilar => 'Sosiaalinen media ja linkit';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle on live-tilassa! Aloita lukeminen nyt.';
  }

  @override
  String get userProfileSynced => '👤 Käyttäjäprofiili synkronoitu';

  @override
  String get kapakResmi => 'KANSIKUVA';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Profiili - Codex';
  }

  @override
  String get yazili => 'kirjoitettu';

  @override
  String get tartismaKonusu => 'Keskustelun aihe';

  @override
  String get googlePlayUzerinden => 'Google Playn kautta';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Kuuntele kohdasta $widget.storyTitle - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Joukkoalennus';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'kappaleita.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Tarinan otsikko';

  @override
  String get hizSpeed => 'Nopeus';

  @override
  String get yeniMesajYaz => 'Kirjoita Uusi Viesti';

  @override
  String get yildizTozuGunlukleri => 'Stardust Chronicles';

  @override
  String get affederimHerkesHataYapar =>
      'Olen pahoillani, kaikki tekevät virheitä';

  @override
  String get topluBildirimGonder => 'LÄHETÄ MASSAILMOITUS';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Salaperäinen saari: Ensimmäinen askel';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Ilmoituslupa myönnetty!';

  @override
  String get magarayaSaklan => 'piiloutua luolaan';

  @override
  String get arabic1 => 'arabia';

  @override
  String get kitapOkurArastirmaYaparim => 'Luen kirjoja ja teen tutkimusta.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Kolikot / luku';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(katselukerrat) Katselukerrat';
  }

  @override
  String get earnedcoins => 'ansaitut kolikot';

  @override
  String get birHikayeninDetaySayfasinda => 'Tarinan tietosivulla';

  @override
  String get arkadaslarimlaVakitGeciririm => 'Vietän aikaa ystävieni kanssa';

  @override
  String get geriBildirimlerIletisim => 'Palaute & Yhteydenotto';

  @override
  String get aylikAbonelikUcretiCodex => 'Kuukausimaksu (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Joukkoilmoitusten poistovirhe (jotkut on ehkä jo poistettu): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Voit luoda uuden tarinan napsauttamalla painiketta. Lisää tarinaasi otsikko, kansikuva, luokka, tunnisteet ja hahmotiedot. Sitten';

  @override
  String get satinAlmalarGeriYukleniyor => 'Palautetaan ostoksia...';

  @override
  String get bolumlerHalinde => 'osissa';

  @override
  String get okumaEkranininAltKismindaki =>
      'Voit kommentoida jaksoa napsauttamalla kommenttikuvaketta lukuruudun alareunassa. Voit myös valita tekstistä kappaleen ja jättää upotetun kommentin suoraan kyseiseen osioon.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Virhe käyttäjäprofiilin synkronoinnissa: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Hiljaisen synkronoinnin tilastovirhe: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Viikoittainen tulostaulukko';

  @override
  String get toplamBegeni => 'Tykkäyksiä yhteensä';

  @override
  String get okuyucuSeviyeGruplariRpg => 'LUKIJATASORYHMÄT (RPG)';

  @override
  String get ingilizceEn => 'englanti (EN)';

  @override
  String get dunyayiDegistirenBirBulusla => 'Keksinnöllä, joka muutti maailman';

  @override
  String get mutluDonus => 'Hyvää paluuta';

  @override
  String get terkSayisi => 'Keskeyttäneiden määrä';

  @override
  String get karanlikSular => 'Tummat vedet';

  @override
  String get studyoMikseri => 'Studio mikseri';

  @override
  String get golgeSehir => 'Varjokaupunki';

  @override
  String get hikayeBasariylaYayinlandi => 'Tarina julkaistu onnistuneesti!';

  @override
  String get zirveOdakClimax => 'SUMMIT FOCUS (CLIMAX)';

  @override
  String get okumayaHazirMisin => 'Oletko valmis lukemaan?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Lisää kirjoittajia, joiden kanssa voit kirjoittaa tai muokata tarinaasi.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Käyttäjänimen vaihto on rajoitettu. $days jälkeen voit valita uuden nimen.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'Minusta tuli ]! Mikä hahmo sinä olet? #Koodi';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Kun seisoin universumin viimeisellä reunalla, ei ollut enää mitään, mitä katsoa taaksepäin.';

  @override
  String get kitaplar => 'KIRJAT';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Välimuistissa oleva käyttäjäprofiili: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin on sovelluksen sisäinen virtuaalinen valuutta. Voit ansaita seuraavilla tavoilla:\\n\\n• Päivittäinen kirjautuminen\\n• Tarinoiden lukeminen\\n• Kommentointi\\n• Saavutusmerkkien ansaitseminen\\n• Korkealle tulostaulukossa sijoittuminen\\n\\nMyös kolikkokauppa\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Voit lähettää kolikon kärjen kirjoittajalle klikkaamalla kuvaketta. Se on loistava tapa tukea kirjoittajaa.';

  @override
  String get tumVerileriToplarim => 'Kerään kaikki tiedot';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match on sosiaalinen ominaisuus, jonka avulla voit kohdata muita lukijoita, joilla on samanlainen lukumaku. Voit tykätä tai ohittaa muita käyttäjiä Tinderin kaltaisella pyyhkäisyliittymällä. Jos on molemminpuolinen tykkäys, sinut yhdistetään ja voit aloittaa chatin suoraan. Voit määrittää haluamasi tyylilajin ja kielen kriteerit suodatinasetuksissa.';

  @override
  String get populer => 'SUOSITTU';

  @override
  String get dunya => 'maailmassa';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Et ole vielä lisännyt lukijan päätöstä.\\nVoit lisätä enintään kahdella eri tavalla.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'AudioPlayeria ei voitu luoda: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Tilausta hallinnoidaan Google Playn kautta. Se uusitaan automaattisesti, ellei sitä peruuteta vähintään 24 tuntia ennen viimeistä voimassaolopäivää.';

  @override
  String get buyu => 'taikuutta';

  @override
  String get yuksekOnemliBildirimler => 'Korkeat tärkeät ilmoitukset';

  @override
  String get isimsiz => 'Nimetön';

  @override
  String get belcika => 'Belgia';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Hinnoittelu päivitetty onnistuneesti! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink an email gesendet. Bitte überprüfen Sie Ihren Posteingang (und Roskapostitilaus) ja klikkaa Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Valitse liukuväri';

  @override
  String get yazardanOzel => '📖 Tekijän erikoistarjous';

  @override
  String get ozelLinkUrlHttps => 'Muokatun linkin URL-osoite (https://...)';

  @override
  String get etiketler => 'TAGIT';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Järjestelmä korjattu: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Ryhdyn toimenpiteisiin välittömästi';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Tarinahaun virhe: $e';
  }

  @override
  String get bildirim => 'ilmoitus';

  @override
  String get hayattaEnOnemliDegerin => 'Mikä on tärkein arvosi elämässä?';

  @override
  String get buBolumSadeceYazarin =>
      'Tämä osio on vain kirjoittajan tilaajille. Sinun täytyy tilata kirjoittaja lukeaksesi sen.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] vastasi kommenttiin: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      '-kuvaketta lukunäytössä lähettääksesi kolikon kärjen kirjoittajalle. se\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'Sähköpostia ei ole vielä vahvistettu. Napsauta linkkiä postilaatikossasi.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Listaa ja hallitse käyttäjiä, jotka olet estänyt.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'En voinut irrottaa silmiäni hänestä. Olimme vain me kaksi sateessa ja aika oli kuin olisi pysähtynyt.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio on ammattimainen työkalu, jonka avulla voit tallentaa tarinasi äänen kanssa. Voit tallentaa ääntä, keskeyttää sen, lisätä merkkejä, säätää nopeutta ja muokata tallennusta. Tallennettuja ääniä voidaan lisätä tarinasi osiin äänikertomuksina.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Nollaussähköpostin lähettäminen epäonnistui:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Virhe: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'Valmis!';

  @override
  String get instagramKullaniciAdi => 'Instagram käyttäjätunnus';

  @override
  String get reenviarEmailDeVerificaco =>
      'Reenviar sähköposti myös verificação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Viesti vastaanotettu taustalla: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Keskustelun luontivirhe: Käyttäjätietoja ei löytynyt';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- syntymäpäivä=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Vain äänilaajennusta ei löydy: $e';
  }

  @override
  String get profildekiKanalAdi => 'Kanavan nimi profiilissa';

  @override
  String get yonet => 'Hallitse';

  @override
  String get yazarAdiVeyaKullanici =>
      'Kirjoita kirjoittajan nimi tai käyttäjätunnus';

  @override
  String get hikayeAyarlariMetaVerileri => 'Tarinaasetukset ja metatiedot';

  @override
  String get toplulukGundemi => 'Yhteisön asialista';

  @override
  String get userProfileSynced1 => '✅ Käyttäjäprofiili synkronoitu';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Argumenttihaun virhe: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Jos tarinasi on valmis, ota tämä vaihtoehto käyttöön.';

  @override
  String countKullanici(int count, String pct) {
    return '$count käyttäjää (%$count)';
  }

  @override
  String get caylak => 'tulokas';

  @override
  String get baslangicSecildiIlerletip => 'Aloita valittu. etukäteen';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Kun vahvistat, määritetty summa vähennetään lompakostasi. Tukesi tavoittaa suoraan kirjoittajan!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Musiikkipalvelu ei ole käytettävissä – ohitettu.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Syöttötiedostoa ei löydy: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Sinulla on jo kanava. Voit luoda vain yhden kanavan.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ AKTIIVISIMMAT KÄYTTÄJÄT JA LUKEMIAIKAT';

  @override
  String get toplamBolum => 'OSA YHTEENSÄ';

  @override
  String get emailAdresineBirDogrulama =>
      'Olemme lähettäneet vahvistuslinkin sähköpostiin. Tarkista postilaatikkosi (ja roskapostisi) ja napsauta linkkiä.';

  @override
  String get isiHaritasi => 'Lämpökartta';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'Interaktiivisissa tarinoissa lukijat määrittävät tarinan kulun omilla valinnoillaan.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Tekijät voivat muuntaa osan lukittujen osiensa kolikon tuloista oikeaksi rahaksi. Näet bruttotulosi, verovähennyksesi ja nettotulosi lompakkosi näytöllä. Voit luoda nostopyynnön, kun saavutat vähimmäissumman.';

  @override
  String get favoriRepligimOldu => 'Siitä tuli suosikkilinjani';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Ilmoitusteksti ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Kolikot';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Lue tuhansia alkuperäisiä tarinoita, kirjoita oma maailmasi ja ole vuorovaikutuksessa suuren lukijayhteisön kanssa.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutesmin sitten';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Virhekäyttäjäprofiili: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Mikä on ensimmäinen reaktiosi, kun kohtaat vaaran?';

  @override
  String get maincharacters => 'päähahmot';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ JAKELU KAUPUNKIIN JA MAAILLE';

  @override
  String get deniseFrancais => 'Denise (ranskalainen)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Käytä kaikkia hallintatyökaluja, mukaan lukien tilastot, myynti, nostopyynnöt, tekijän vahvistukset, julkisivu ja järjestelmäasetukset.';

  @override
  String get kelimelerDiplomasiEnIyi => 'Sanat – diplomatia on paras ase';

  @override
  String get barisGetirenBirLider => 'Rauhan tuovana johtajana';

  @override
  String get abonelikBasvurulari => 'Tilaussovellukset';

  @override
  String get icerikBos => 'Sisältö on tyhjä...';

  @override
  String get silver => 'HOPEAA';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'user_profile_$userId';
  }

  @override
  String get finansalGelirPipeline => 'RAHOITUSTUOTOPETKI';

  @override
  String get emojiEkleHizliDokun => 'Lisää emoji (pikanapautus):';

  @override
  String get ortalamaBegeniHikaye => 'KESKIMÄÄRÄISET TYKKÄYKSET / TARINAT';

  @override
  String get murdum => '🌙 Luumu';

  @override
  String get epostamiDogruladim => 'Vahvistin sähköpostini';

  @override
  String get buEserUcretsizdirGelir =>
      'Tämä työ on ilmainen. Nähdäksesi tulotilastot, sinun on asetettava tuote premium-/maksettu asetuspaneelista.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Avaa kaikki luvut $price kolikoilla? (20% alennus!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Käyttäjälaskurin nouto CompleteProfileScreenissa epäonnistui: $e';
  }

  @override
  String get inceleniyor => 'TARKASTELUN ALALLA';

  @override
  String get premiumUyeliginizAktif => 'Premium-jäsenyytesi on aktiivinen!';

  @override
  String get enPopuler => 'Suosituin';

  @override
  String get ispremium => 'on Premium';

  @override
  String get bizeUlasin => 'Ota yhteyttä';

  @override
  String get sesiTakipEt => 'seuraa ääntä';

  @override
  String get startingCharacterSession => '🤖 Hahmoistunto alkaa...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Profiilin latausvirhe: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Voit keskustella kahdenkeskisesti muiden käyttäjien kanssa sovelluksen sisäisten viestien kautta. Voit myös osallistua ryhmäkeskusteluihin liittymällä yhteisön kanaviin. Kanavat on järjestetty tiettyjen aiheiden ympärille.';

  @override
  String get yeniKesifler => '✨ Uusia löytöjä';

  @override
  String get okumaAlaniGenisligi => 'Lukualueen leveys';

  @override
  String kesfetHatasiE(Object e) {
    return 'Discover-virhe: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Tulostaulukko järjestää kirjoittajat eri mittareiden mukaan:\\n\\n• Sanamäärä\\n• Teosten määrä\\n• Lukemien määrä\\n• Lukujen määrä\\n• Arvostelupisteet\\n• Kommenttien määrä\\n• Seuraajien määrä\\n\\nVoit suodattaa valitsemalla eri mittareita. Kolme parasta käyttäjää ovat erityisesti esillä palkintokorokkeella.';

  @override
  String get bolumBasinaUcret => 'Hinta per jakso';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays päivää sitten';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Ryhdy tukijaksi Codex Coinilla';
  }

  @override
  String get codexTarziYorumlar => 'Codex Style kommentit';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Varoitus: Haaroittavien tarinoiden kirjoittaminen vaatii vakavaa keskittymistä ja suunnittelua. Se on erittäin vaikea laji. Suositellaan vain kokeneille kirjoittajille.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Voit ottaa Reading Aloud -tilan käyttöön napsauttamalla kaiutinkuvaketta lukunäytön työkalupalkissa. Sovellus lukee osion sinulle ääneen. Voit säätää lukunopeutta ja äänenvoimakkuutta. Edistymisesi tallennetaan automaattisesti.';

  @override
  String get kategoriOlustur => 'Luo luokka';

  @override
  String get premiumexpirydate => 'premium ExpiryDate';

  @override
  String get premiumSubscriptionProductNot => 'Premium-tilaustuotetta ei löydy';

  @override
  String get buOzellikSuAn =>
      'Järjestelmänvalvoja on tällä hetkellä poistanut tämän ominaisuuden käytöstä.';

  @override
  String get premiumBenefits => 'Premium-edut';

  @override
  String get katiliSimdiAnladim => 'Ymmärrän nyt murhaajan';

  @override
  String get gemiSeniFarkEtti =>
      'Laiva huomasi sinut! Tapasit perheesi ja kotisi kanssa turvallisesti.';

  @override
  String get onceki => 'Edellinen';

  @override
  String get satirAraligi => 'Rivivälit';

  @override
  String get str0Bolum => '] ?? 0 jakso';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Voit päivittää käyttäjätunnuksesi, elämäkertasi, profiilisi ja kansikuvasi napsauttamalla painiketta.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Alustusvirhe: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Ostoksia ei voitu palauttaa: $e';
  }

  @override
  String get guncellendi => 'Päivitetty';

  @override
  String get ozetBlurb => 'YHTEENVETO / BLURB';

  @override
  String get henuzAktifVeyaKayitli =>
      'Vielä ei ole aktiivisia tai rekisteröityjä ilmoituksia';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI mahdollistaa AI-pohjaisen keskustelun tarinahahmojen kanssa. Tekoälymalli toimii suoraan laitteellasi (Codex AI 2B), ei vaadi Internetiä ja tietosi eivät poistu laitteestasi. Pääset hahmokeskusteluun tarinan tietosivulta.';

  @override
  String get gencKizEdebiyati => 'Nuorten tyttöjen kirjallisuus';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Ääniosio: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'Katso kaikki >';

  @override
  String get bilgiler => 'TIEDOT';

  @override
  String get aksam => 'ilta';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Kirjoita sähköpostiosoitteesi saadaksesi salasanan palautuslinkin.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Luvut ($count.length)';
  }

  @override
  String get bilinmiyor => 'TUNTEMATON';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Tutki lukijakuntaasi, vuorovaikutustasi ja tarinasi kasvukaaviota.';

  @override
  String get kaydirarakHikayeKesfet => 'Löydä tarinoita pyyhkäisemällä';

  @override
  String get dil => 'KIELI *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Äänen asetusvirhe: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Esteettiset lukuteemat';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] kommentoi viestiään: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'Kirjallisuuden ja mielikuvituksen digitaalinen maailma';

  @override
  String get vitrinIcerik => 'ESITTELY JA SISÄLTÖ';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Äänijakso: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'HALLINTAVALIKKO';

  @override
  String get ozelKoleksiyonlar => 'Erikoiskokoelmat';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Kirjoita tunniste ja Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Merkin palautusvirhe: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Uusi luku!';
  }

  @override
  String get characterThoughts => 'LUONNE-AJAUKSIA';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. LUKU';
  }

  @override
  String hataOlustu(String error) {
    return 'Tapahtui virhe: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Keskustelu - Codex';
  }

  @override
  String get fiyatUsd => 'Hinta (\$ USD)';

  @override
  String get gunBatimi => 'auringonlasku';

  @override
  String get netKazanc => 'Nettotulos';

  @override
  String get onceAnalizEderim => 'Analysoin ensin';

  @override
  String get kapiCalma => 'Oven Koputus';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Kun kaikki ovet suljettiin, ikkunoista alkoi paistaa tähtiä.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Ikä 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Seuraa saldoasi ja hallinnoi maksupyyntöjäsi.';

  @override
  String get kapagiDegistir => 'Vaihda kansi';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Applen kirjautumisvirhe: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Virhe tallennettaessa koko profiilia: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> AuthScreenin palauttaminen';

  @override
  String get abonelereOzelAvantajlar => 'Erityisetuja tilaajille:';

  @override
  String get cinsiyetDagilimi => 'SUKUPUOLTEN JAKAUTUMINEN';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Erikoispomomerkki, joka loistaa kommenteissa ja profiilissa';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Soittimen hävitysvirhe: $e';
  }

  @override
  String get youCanCreateReading =>
      'Voit luoda lukulistoja profiilistasi tai Tutki-osiosta. Luo teemakokoelmia jaettavaksi muiden käyttäjien kanssa (esim.';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Editorin latausvirhe: $e';
  }

  @override
  String get yazarStudyosu => 'Kirjoittajastudio';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Opi kuinka tietojasi käsitellään.';

  @override
  String get yoneticiPaneliCodex => 'Hallintapaneeli - Codex';

  @override
  String get aliciBulunamadi => 'Ostajaa ei löydy';

  @override
  String get buHikayeyiVeDiger =>
      'Lue tämä tarina ja muut luvut kirjautumalla Codex-tilillesi.';

  @override
  String get hikayeSayfasindaki => '👑 Tarinasivulla';

  @override
  String get epostaniziDogrulayin => 'Vahvista sähköpostiosoitteesi';

  @override
  String get yanitAlinamadi => 'Vastausta ei saatu.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Jakamisvirhe: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Hallinnoi tilausasetuksia';

  @override
  String bolumI1(Object i) {
    return 'Osa $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Chat-moottori ei käynnistynyt. Yritä uudelleen sulkemalla ja avaamalla sovellus.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium tarjoaa seuraavat edut kuukausitilauksella:\\n\\n• Mainokseton kokemus\\n• 45 Codex Coins -kolikkoa kuukaudessa\\n• Erikoispalkkiomerkki profiilissasi ja kommenteissasi\\n\\nTilausta hallinnoidaan Google Playn kautta.';

  @override
  String get emailDeVerificacoReenviado =>
      'Vahvistettu uudelleen sähköpostilla. Verifique sua caixa de entrada.';

  @override
  String get francais => 'frençais';

  @override
  String get yetersizCodexCoinBakiyesi => 'Riittämätön Codex-kolikon saldo.';

  @override
  String get bolumdekiDigerOkurlar => 'Muut lukijat osiossa';

  @override
  String get kategorisiz => 'Luokittelematon';

  @override
  String get yasGruplari => 'IKÄRYHMÄT';

  @override
  String get monthlySubscriptionFeeCodex => 'Kuukausimaksu (Codex Coin):';

  @override
  String get isaret => 'merkki';

  @override
  String get parazitFiltresi => 'Melu suodatin';

  @override
  String paragrafIndex1(int index) {
    return 'Kappale #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 Tasapainoinen virtaus';

  @override
  String get okumaEkranindaBirMetin =>
      'Valitse lukunäytössä tekstinpätkä painamalla sitä pitkään ja sitten';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Voit tallentaa tarinan laitteellesi napsauttamalla latauspainiketta tarinan tietosivulla. Ladattuja tarinoita voi lukea ilman internetyhteyttä. Voit käyttää kaikkia lataamiasi tarinoita kohdasta Kirjasto > Lataukset-välilehti.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Seuraa suoratoistovirhe: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Analysoin tilannetta ja yritän ymmärtää miksi';

  @override
  String get ilkYorumuSenYaz => 'Ole ensimmäinen kommentoija! ✨';

  @override
  String get erisimi => 'pääsy';

  @override
  String get codexcoins => 'CodexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Todennustilan tarkistusvirhe: $e';
  }

  @override
  String get eBasin => 'Paina .';

  @override
  String get kaydetVeUygula => 'TALLENNA JA KÄYTÄ';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Kommentti';
  }

  @override
  String get biyografiHakkimda => 'Elämäkerta / Minusta';

  @override
  String get kararlilikVeGuc => 'Päättäväisyyttä ja voimaa';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Tue tarinaa varhaisessa vaiheessa ja hanki erityisetuja!';

  @override
  String get characteranalysis => 'luonneanalyysi';

  @override
  String get edebiEstetikYaziTipleri => 'Kirjalliset ja esteettiset fontit';

  @override
  String paragraphsidxviews(Object idx) {
    return 'kappaleet.$idx.näkymät';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) minuuttia / käyttäjä';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 espanja (español)';

  @override
  String get pasif => 'PASSIIVINEN';

  @override
  String get studyodanCik => 'Poistuako studiosta?';

  @override
  String get hedefKitleyiSecin => 'Valitse kohdeyleisö';

  @override
  String get yuzlesirimDogrudanKonusurum => 'Vastaan, puhun suoraan';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.pituustulos)';
  }

  @override
  String get takipEdiliyor => 'SEURAAVAT';

  @override
  String get premiumAvantajlari => 'Premium-edut';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Voit aloittaa kirjoittamisen heti koskettamalla merkitsemiämme paikkoja!';

  @override
  String get isminiSuAnGeri => 'Voit saada nimesi takaisin heti.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(tykkää) Tykkää';
  }

  @override
  String get henuzYeniBirAktivite => 'Uusia aktiviteetteja ei vielä ole.';

  @override
  String get str3544Yas => '35-44 vuotta';

  @override
  String get francais1 => '🇫🇷Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Jaksojesi säännöllinen julkaiseminen ja lukijoiden kommentteihin vastaaminen lisää tarinasi löytöastetta 60 %.';

  @override
  String get gecersizDugum => 'Virheellinen solmu!';

  @override
  String get okuyucuSayfasi => 'Lukijasivu';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Cache clearAll -virhe: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Nimeä luokka uudelleen';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'Lähetä vahvistussähköposti uudelleen';

  @override
  String get authorispremium => 'AuthorIsPremium';

  @override
  String get llBeDirectedTo => 'ohjataan Kolikkokauppaan.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Hallintapaneeli on vain järjestelmänvalvojien käytettävissä. Sinulla ei ole lupaa käyttää tätä sivua.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Virhe haettaessa käyttäjän viestejä: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 vuotta sitten';
  }

  @override
  String get paragraphindex => 'kohtaHakemisto';

  @override
  String get yeniPaketEkle => 'Lisää uusi paketti';

  @override
  String get coin => 'Kolikko';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Katso ja kuuntele tarinoiden silmiinpistävimpiä lainauksia ja äänitrailereita kelamuodossa.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName julkaisi uuden tarinan: $authorName';
  }

  @override
  String get buycoins => 'ostaa kolikoita';

  @override
  String get henriFrancais => 'Henri (ranskalainen)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Järjestelmänhallinta- ja ohjausasema';

  @override
  String get hikayeBulunamadi => 'Tarinaa ei löytynyt.';

  @override
  String get italyancaIt => 'italia (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Tulovinkki: Tulosprosenttisi on $conversionRate.toStringAsFixed(1)%! Harkitse lukujen hinnoittelun muuttamista 5 kolikosta 8 kolikkoon nettotulon kasvattamiseksi lähes 60 %.';
  }

  @override
  String get karakterAdiYazipEnter => 'Kirjoita merkin nimi ja Enter';

  @override
  String get arapca => '🇸🇦 arabia (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Haluatko avata kaikki luvut $price kolikoilla? (20% alennus!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Kirjoitusstudio - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Salasanaa ei voitu luoda: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Kolikko / luku';
  }

  @override
  String get bildirimlerCodex => 'Ilmoitukset - Codex';

  @override
  String get okumaModuTercihi => 'LUKUTILAN ASETUS';

  @override
  String get ilkBolumeTiklaVe =>
      'Napsauta ensimmäistä lukua ja aloita tarinasi kertominen.';

  @override
  String get istatistik => 'TILASTOT';

  @override
  String get suresiDoldu => 'PÄÄNTYNYT';

  @override
  String get epostaGonder => 'Lähetä Sähköposti';

  @override
  String get newProfileFrameUnlocked => 'Uusi profiilikehys avattu!';

  @override
  String get coinMagazasiCodex => 'Kolikkokauppa - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length lisätty kokoelmaan';
  }

  @override
  String get sistemDuyurusu => 'Järjestelmän ilmoitus';

  @override
  String get hikayeOzeti => 'TARINA YHTEENVETO';

  @override
  String get spirituel => 'henkistä';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Codex-kolikkoa lisätään automaattisesti tilillesi joka kuukausi.';

  @override
  String get henuzCody => 'Cody vielä';

  @override
  String get sagUstMenudekiCekmece => 'Oikean yläkulman laatikkovalikosta';

  @override
  String get oGeceSokakLambalari =>
      'Katuvalot eivät koskaan sammuneet sinä yönä. Mutta pimeys oli terävämpää kuin koskaan. En tiennyt mikä minua odotti...';

  @override
  String get ingilizceEnglish => '🇬🇧 Englanti';

  @override
  String get goToProfileSettings1 =>
      'Siirry kohtaan Profiili > Asetukset > Tilinhallinta poistaaksesi tilisi pysyvästi. Salasanan vahvistus vaaditaan. Tätä toimintoa ei voi kumota, ja se poistaa pysyvästi kaikki tarinasi, kommenttisi ja tietosi.';

  @override
  String get birDildeYazinTek =>
      'Kirjoita yhdellä kielellä ja se käännetään automaattisesti kaikille kielille yhdellä napsautuksella.';

  @override
  String get yourPremiumMembershipIs => 'Premium-jäsenyytesi on aktiivinen!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIC] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Profiilikuvan valintavirhe: $e';
  }

  @override
  String get editorunSeckileri => 'Toimittajan valinnat';

  @override
  String get begeniOrani => 'Kuten Rate';

  @override
  String get someChaptersInOriginal =>
      'Jotkut alkuperäissarjan tarinoiden luvut voivat olla lukittuja. Voit avata ne kuluttamalla kolikoita. Kun napautat lukittua lukua, vaadittu kolikon määrä tulee näkyviin. Jos et';

  @override
  String get kaderiniSec => 'VALITSE KOHTOSI';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Ilmoituksen tallennusvirhe: $e';
  }

  @override
  String get yazarBulunamadi => 'Tekijää ei löydy.';

  @override
  String get diplomatikBirSekildeCozum => 'Löydän ratkaisun diplomaattisesti';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Käyttäjäprofiilin synkronointivirhe: $e';
  }

  @override
  String get hizliEmojiEkle => 'Lisää Quick Emoji:';

  @override
  String get latestversion => 'uusin versio';

  @override
  String get buKanalUygulamaIci =>
      'Tämä kanava on tarkoitettu sovelluksen sisäisille hälytyksille.';

  @override
  String get kilicDogrudanVeGuclu => 'Miekka - suora ja voimakas';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Virhe ladattaessa käyttäjäprofiilia: $e';
  }

  @override
  String get suresiz => 'toistaiseksi';

  @override
  String get duyurular => 'ILMOITUKSET';

  @override
  String get bilinmeyenYazar => 'Tuntematon tekijä';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Voit luoda lukulistoja profiilisivultasi tai Tutki-osiosta. Voit valmistella temaattisia luetteloita ja jakaa ne muiden käyttäjien kanssa (esim.';

  @override
  String get gizliSehir => 'Salainen kaupunki';

  @override
  String get toUpdateYourUsername =>
      'päivittääksesi käyttäjätunnuksesi, kuvasi, profiilikuvasi ja kansikuvasi.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Kolikko';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Puista tulevat oudot äänet pelottavat sinua. Mitä aiot tehdä?';

  @override
  String get kesfetCodex => 'Tutustu - Codex';

  @override
  String get cevriliyor => 'Käännetään...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Kolikot';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Hinta ($currencySym)';
  }

  @override
  String get grossCoins => 'brutto kolikoita';

  @override
  String get linkDeRedefinicoEnviado =>
      'Link de redefinição enviado para email. Tarkista tai roskaposti.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'Rauhallista elämää rakkaiden kanssa';

  @override
  String get immersifKaydirma => 'Immersive Shift';

  @override
  String get platformPayi30 => 'Alustan osuus (30 %)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.ensimmäinen ulkoasu: $l10n';
  }

  @override
  String get issizSahil => 'Autio ranta';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Paperi';

  @override
  String get ozetHizliAksiyon => 'Yhteenveto ja nopea toiminta';

  @override
  String get profilEkraninizda => 'Profiilinäytölläsi';

  @override
  String get enCokBegeniAlan => 'TYYTYNEIMMÄT TEKIJÄT';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Joukkoviesti';

  @override
  String get ask => '#rakkaus';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Hallitse - Codex';
  }

  @override
  String get silindi => ']!) (Poistettu)';

  @override
  String get etkilesim => 'VUOROVAIKUTUS';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Discover - Codex';
  }

  @override
  String get matchprofile => 'matchProfiili';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Sinulla ei ole julkaistua tarinaa. Cody myös itsenäisesti';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Voit kutsua minkä tahansa kirjoittajan painikkeella.';

  @override
  String get platformOzeti => 'YHTEENVETO ALUSTA';

  @override
  String get sessizOkumaOdasiSilent => 'Hiljainen lukusali (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Hei, olen $characterName. Tämä on minun ääneni.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Voit vaihtaa sovelluksen kielen turkin, englannin tai muiden tuettujen kielten välillä Profiili > Asetukset > Kieli -osiossa.';

  @override
  String get kesifAkisi => 'Discovery Stream';

  @override
  String get str14GunlukOkumaGrafigi => '14 päivän lukukaavio';

  @override
  String get marsGunlukleri => 'Marsin kronikat';

  @override
  String get ruscaRu => 'venäjä (RU)';

  @override
  String get str2534Yas => '25-34 vuotta';

  @override
  String get sikSorulanSorular => 'Usein kysytyt kysymykset';

  @override
  String get sicakKumlarVeUcsuz =>
      'Lämmin hiekka ja loputon meri... Horisontissa on siluetti.';

  @override
  String get toplamOkunma => 'Lukemat yhteensä';

  @override
  String genderprofiledata(Object profileData) {
    return '- sukupuoli=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Tilaa kirjoittaja tilaamalla Codex-mobiilisovelluksen kautta.';

  @override
  String get tiktokKullaniciAdi => 'TikTok käyttäjätunnus';

  @override
  String get kapali => 'Suljettu';

  @override
  String get kapakResmiIcin169 =>
      'Kansikuvaksi on suositeltavaa valita korkearesoluutioinen kuva, jonka kuvasuhde on 16:9 (laajakuva) (esim. 1920x1080px).';

  @override
  String get emelKadin => 'Emel (nainen)';

  @override
  String get esyazar => 'Yhteiskirjoittaja';

  @override
  String get profilepic => 'profiilikuva';

  @override
  String failedToUpdateUser(Object e) {
    return 'Käyttäjälaskurin päivitys epäonnistui CompleteProfileScreenissa: $e';
  }

  @override
  String get onYourProfileScreen => 'Napauta profiilinäytössäsi';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Suoratoistosuositus: %$completionRate lukijoista lukee kirjan loppuun. Voit vahvistaa cliffhanger (uteliaisuuselementti) -arvoja ensimmäisissä luvuissa.';
  }

  @override
  String get yeniEklenenler => 'Uusi lisätty';

  @override
  String get insiraSeuEmailPara =>
      'Insira seu e-mail para receber um link de redefinição.';

  @override
  String get authorsCanConvertA =>
      'Tekijät voivat muuntaa osan lukittujen lukujensa kolikkotuloista oikeaksi rahaksi. Wallet-näytöllä näet bruttotulosi, verovähennyksesi ja nettotulosi. Kun saavutat vähimmäisrajan, voit lähettää nostopyynnön.';

  @override
  String get enCokYorumAlan => 'TEKIJÄT, JOILLA ON KOMMENTTEJA';

  @override
  String get abonelik => 'TILAUS';

  @override
  String get tekrarGonderSecondss => 'Lähetä uudelleen (sekuntia)';

  @override
  String get appleAppStoreGuvenli =>
      'Apple App Storen suojattu maksu (StoreKit)';

  @override
  String get cince => '🇨🇳 kiina (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Onnittelut! Sinusta on tullut $widget.storyTitlen virallinen enkelisijoittaja!';
  }

  @override
  String get okumakIcinGirisYapin => 'Kirjaudu lukeaksesi';

  @override
  String get yayindanAl => 'Hae';

  @override
  String get oglu => 'poika';

  @override
  String get stratejikOyunlarOynarim => 'Pelaan strategisia pelejä';

  @override
  String tokenHatasiE(Object e) {
    return 'Tunnusvirhe: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Valitse jokaiselle hahmolle eri ääni. TTS-lukemisen aikana dialogit luetaan automaattisesti ääniparin kanssa.';

  @override
  String get kizi => 'tytär';

  @override
  String get hazirDegradeTemalari => 'Valmiit gradienttiteemat';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.pituus kappale';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Kirjaston toimintavirhe: $e';
  }

  @override
  String get ayarlarCodex => 'Asetukset - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Kasvata nettotuloasi 60 % lisäämällä';

  @override
  String get telifSecin => 'Valitse tekijänoikeus';

  @override
  String get anaKategori => 'Pääluokka';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Esimerkki: 1 viikon etuoikeus uusiin jaksoihin, oikeus nimetä hahmo...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Valuuttakurssin nostovirhe: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Alustavirhe (musiikki): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: alustus aikakatkaistiin 15 sekunnin kuluttua';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Käytä vaihtoehtoa. Estettyjä käyttäjiä voi hallita kohdassa Asetukset > Estetyt käyttäjät.';

  @override
  String get okunmaOrani => 'Lue Hinta';

  @override
  String get brutKazanc => 'Bruttotulot';

  @override
  String get amerikaBirlesikDevletleri => 'Yhdysvallat';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Voit vaihtaa käyttäjätunnuksesi 2 viikon välein. Voit saada vanhan nimesi takaisin 2 viikon kuluessa.';

  @override
  String get cormorantGaramond => 'Merimetso Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Ilmoituspalvelun virhe: $e';
  }

  @override
  String get epostaBasariylaDogrulandi =>
      'Sähköposti vahvistettu onnistuneesti!';

  @override
  String get kufur2 => 'kiroilu 2';

  @override
  String get telifHakki => 'TEKIJÄNOIKEUDET';

  @override
  String get konumSehir => 'Sijainti / kaupunki';

  @override
  String get gorselYuklenemedi => 'Kuvan lataus epäonnistui';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Jaksoja ei ole vielä julkaistu tai tallennettu';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: tarkistusvaatimukset epäonnistuivat tai aikakatkaistiin: $e';
  }

  @override
  String get tartismalarCodex => 'Keskustelut - Codex';

  @override
  String get yazarlikAraclari => 'KIRJOITUSTYÖKALUT';

  @override
  String get kapi => 'ovi';

  @override
  String get birArkadasinSeniHayal => 'Ystävä petti sinua. Mitä ikinä teet?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Kirjoita 2 eri loppua lukijan valinnan mukaan.';

  @override
  String get coinSales => 'Kolikot ja myynti';

  @override
  String get ucretsizEser => 'Ilmaista työtä';

  @override
  String hataOlustuE1(Object e) {
    return 'Tapahtui virhe: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Nähdään taas myöhemmin! 👋';

  @override
  String get iletisim => 'Ota yhteyttä';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Valokuvan latausvirhe: $e';
  }

  @override
  String get telifHakkiLisansi => 'Tekijänoikeuslisenssi';

  @override
  String get muzikBittiVeDurdu => 'Musiikki loppui ja pysähtyi.';

  @override
  String get altMenudeki => 'Alivalikossa';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Linkki zum Zurücksetzen ja email gesendet. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Tuntematon käyttäjä';

  @override
  String get seninleEtkilesimeGecti => 'ollut vuorovaikutuksessa kanssasi';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'PÄIVÄYS: $formatDate(data[';
  }

  @override
  String get str1317Yas => '13-17 vuotta';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Voit lisätä tarinan kirjastoosi napsauttamalla -painiketta. Kirjastosi koostuu kahdesta osasta: lukulista (tallentamasi tarinat) ja lataukset (tarinat, jotka olet ladannut offline-lukemista varten).';

  @override
  String get paraCekmeTalepleri => 'Nostopyynnöt';

  @override
  String get silver1 => 'Hopeaa';

  @override
  String get basliksiz => 'NIMEÄMÄTÖN';

  @override
  String get enCokBegenilenler => 'TYYDYT';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Tallennusvirhe: $response.error';
  }

  @override
  String get tanitimlar => '🎬 Kampanjat';

  @override
  String get ortakYazarAraEkle => 'Etsi ja lisää kirjoittajia';

  @override
  String get yazarlikStudyosu => 'Kirjoitusstudio';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Yritän ratkaista tilanteen diplomaattisesti.';

  @override
  String get ozelLinkBasligi => 'Muokatun linkin otsikko';

  @override
  String get okuyucuReaksiyonlariDuygu => 'LUKIJAN REAKTIOT (TUNTEET)';

  @override
  String profileInitErrorE(Object e) {
    return 'Profiilin aloitusvirhe: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Sponsorointiprosessia ei voitu saattaa päätökseen. Rahat eivät ehkä riitä.';

  @override
  String get hikayeyiYayinla => 'Julkaise tarina';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Pysäytysvirhe: $e';
  }

  @override
  String get yazarTavsiyesi => 'Kirjoittajan suositus';

  @override
  String get henuzBirOrtakYazar => 'Yhteistekijöitä ei ole vielä lisätty.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Tilausta hallitaan App Storen kautta. Se uusitaan automaattisesti, ellei sitä peruuteta vähintään 24 tuntia ennen viimeistä voimassaolopäivää.';

  @override
  String get maraton => 'maratonin';

  @override
  String get characterdescription => 'characterDescription';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Pitäisikö hahmon mennä vanhaan linnaan vai paeta metsään?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Aloita keskustelu lähettämällä ensimmäinen viesti!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Mukaansatempaavia mysteeri- ja trilleritarinoita ennen nukkumaanmenoa';

  @override
  String get yayinlananHikayeler => 'Julkaistut tarinat';

  @override
  String get newprofileimage => 'uusiProfiilikuva';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Vaihe $currentStep + 1/3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Käytä vaihtoehtoa. Tarjouksesi luodaan tyylikkääksi visuaaliksi tarinan kannen mukana ja voit jakaa sen sosiaalisessa mediassa.';

  @override
  String get cokDilliDuyuruSistemi => 'Monikielinen ilmoitusjärjestelmä';

  @override
  String get okumaDeneyiminiziBirUst => 'Vie lukukokemuksesi uudelle tasolle';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Tarina • $stories(seuraajat) Seuraajat';
  }

  @override
  String get hizliAtlanan => '⚡ Nopea ohitus';

  @override
  String get profilCodex => 'Profiili - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Esteettiset lukuteemat ja pastellimuodot';

  @override
  String usernameprofiledata(Object profileData) {
    return '- käyttäjätunnus=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Työhinnoitteluasetukset';

  @override
  String get askinBinbirTonu => 'Rakkauden tuhat sävyä';

  @override
  String get fransizcaFr => 'ranska (FR)';

  @override
  String get kaldir => 'Poista';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Esittely: $lang / 5';
  }

  @override
  String get premiumprovider => 'premiumProvider';

  @override
  String get secenekA => 'Vaihtoehto A';

  @override
  String get incele => 'Tarkista';

  @override
  String get enviamosUmLinkDe =>
      'Enviamos um link de verificação para email. Verifique sua caixa de entrada (e pasta de roskaposti) ja klikkaa ei linkkiä.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Keskustelut ovat foorumialue, jossa yhteisön jäsenet voivat kirjoittaa tarinoista tai yleisistä aiheista. Voit luoda viestejä, kommentoida, tykätä ja liittyä muiden viesteihin.';

  @override
  String get haftaninEnIyileri => 'VIIKON PARAS';

  @override
  String get acikTema => 'Avaa teema';

  @override
  String get turkiye => 'Turkki';

  @override
  String get sesli => 'ÄÄNÄÄ';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Luulit olevasi loukussa, mutta löysit itsesi edistyneestä maanalaisesta kaupungista...';

  @override
  String get ispremiumonly => 'on PremiumOnly';

  @override
  String get enAktifAksam => 'Aktiivisin: Ilta';

  @override
  String get gezinmekIcinYonTuslari =>
      'Nuolinäppäimet / välilyönti navigointiin';

  @override
  String get narrationBasariylaYuklendi => 'Selostus lähetetty onnistuneesti!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Kuvan valintavirhe: $e';
  }

  @override
  String get topluSistemMesaji1 => 'JOUKKOJÄRJESTELMÄVIESTI';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'kappaleet.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'Aikamatka';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Määrityksen kuunteluvirhe: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Merkki lisätty: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTIIKKA] ProfileCheckWrapper -> Palautus lastaustelineet';

  @override
  String get kullaniciDilDagilimi => '🌐 KÄYTTÄJÄKIELIJAKELU';

  @override
  String get hikayeninBirSonrakiBolumunde =>
      'Mitä tarinassa tapahtuu seuraavaksi?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Voit liittyä kirjailijatilausjärjestelmään ja lähettää hakemuksesi saadaksesi tukea lukijoiltasi. Järjestelmänvalvojat tarkistavat hakemuksesi.';

  @override
  String get bagimsizCody => 'Itsenäinen Cody';

  @override
  String konumHatasiE(Object e) {
    return 'Sijaintivirhe: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Lämpökartalle ei ole vielä julkaistu osiota.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Salasanan palautuslinkki on lähetetty sähköpostiin. Tarkista postilaatikkosi ja roskapostikansiosi.';

  @override
  String get yazmayaDevamEtmekIcin => 'Napsauta jatkaaksesi kirjoittamista';

  @override
  String get yorumunuBegendi => 'tykkäsit kommentistasi.';

  @override
  String get studyoAraclari => 'Studio-työkalut';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Pimeys on tulossa, sinun on oltava valmis.';

  @override
  String get turkce => '🇹🇷 Turkki';

  @override
  String get yeniKoleksiyonOlustur => 'Luo uusi kokoelma';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Onnittelut! Löysit kadonneen aarteen syvältä metsästä ja rikastuit.';

  @override
  String get yazarAbonesi => 'TEKIJÄ TILAAJA';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Siirry sen käyttäjän profiilisivulle, jonka haluat estää, ja valikosta';

  @override
  String get ozelLinkUrl => 'Muokatun linkin URL-osoite';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Kirjaston tarkistusvirhe: $e';
  }

  @override
  String get str1Bolum1 => 'Osa 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Firebasen alustaminen epäonnistui – Todennus ohitetaan';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] lainasi viestiäsi: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun =>
      'Välittäjä - olkoot kaikki onnellisia';

  @override
  String get turkceAhmetemel => 'turkki (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Codexin käyttöehdot ja yhteisön ohjeet.';

  @override
  String get coinGelir => 'Kolikot ja tulot';

  @override
  String get devamEtmekIcinRecord => 'Tallenna\\ jatkaaksesi.';

  @override
  String get hazirlaniyor => 'Valmistautuminen...';

  @override
  String get moderasyonBasvuru => 'MODERATIO JA KÄYTTÖ';

  @override
  String get codexAiLetsYou =>
      'Codex AI:n avulla voit keskustella tarinan hahmojen kanssa tekoälyn avulla. Tekoälymalli (Codex AI 2B) toimii kokonaan laitteellasi, ei vaadi Internetiä, ja tietosi eivät koskaan poistu puhelimestasi. Pääset hahmokeskusteluun tarinan tietosivulta.';

  @override
  String get iniKesfet => 'Tutustu';

  @override
  String get platformIstatistikleri => 'Alustan tilastot';

  @override
  String get charactername => 'hahmon nimi';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Poista tilisi pysyvästi. Tätä toimintoa ei voi kumota.';

  @override
  String get sadeceAbonelerIcin => 'Vain tilaajille';

  @override
  String get buyuBilgiGuctur => 'Taikuutta – tieto on voimaa';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Jotkut alkuperäisen sarjan tarinoiden luvut voivat olla lukittuja. Voit avata nämä osiot kuluttamalla kolikoita. Kun napsautat lukittua osaa, näyttöön tulee tarvittava määrä kolikoita. Jos sinulla ei ole tarpeeksi varoja, käy Coin Storessa\\';

  @override
  String get ilgiAlanlariTurler => 'Kiinnostuksen kohteet ja lajityypit';

  @override
  String get ozelAbonelikSistemiIle =>
      'Aloita tulojen ansaitseminen erityisellä tilausjärjestelmällä.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle - Luotu Codexilla';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Yhteensä $sortedEntries.pituus eri kieli';
  }

  @override
  String get firstappearance => 'ensimmäinen ulkoasu';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Inspiroi väkijoukkoja';

  @override
  String get toplamOkunma1 => 'LUKEMINEN YHTEENSÄ';

  @override
  String get secenekEklenmemisYolKesik =>
      'Ei lisättyjä vaihtoehtoja (umpikuja)';

  @override
  String get oGeceSokakLambalari1 =>
      'Katuvalot eivät koskaan sammuneet sinä yönä. Mutta pimeys oli terävämpää kuin koskaan.';

  @override
  String get ask1 => 'rakkautta';

  @override
  String get hikayenizeCarpiciBirIsim => 'Anna tarinallesi silmiinpistävä nimi';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'ERITYISVIESTI $userName';
  }

  @override
  String get henuzBirBolumYok => 'Ei ole vielä lukuja';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabia';
  }

  @override
  String get mesajlarCodex => 'Viestit - Codex';

  @override
  String get kullaniciAdiHandle => 'Käyttäjätunnus (@kahva)';

  @override
  String get appStoreUzerinden => 'App Storen kautta';

  @override
  String get anaKarakterler => 'PÄÄHANHAAT';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost Coin';
  }

  @override
  String get baslik => 'OTSIKKO *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Kirjoittaja kirjoittaa seuraavan luvun eniten ääniä saaneen vaihtoehdon mukaan! ($poll.yhteensä annetut äänet)';
  }

  @override
  String get efektlerUygulaniyor => 'Tehosteita käytetään...';

  @override
  String get muzikManuelOlarakDurduruldu =>
      'Musiikki pysäytettiin manuaalisesti.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Kirjoita lyhyt kuvaus, joka houkuttelee lukijoita. Tämä on tarinasi esittelyteksti...';

  @override
  String get hikayeTaslagaAlindi => 'Tarina laadittu';

  @override
  String hataEmessage(Object e) {
    return 'Virhe: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(moottori ei käynnistynyt)';

  @override
  String get icgudumeGuvenirim => 'Luotan vaistooni';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Avaa lukitus $coinCost Coinilla';
  }

  @override
  String get kahramaninZihninden => 'SANKARIN MIELESTÄ';

  @override
  String get enCokOkunanlar => 'LUKETTUIN';

  @override
  String get birKullanici => 'käyttäjä';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Kyllä! Kirjoittajana voit lisätä äänimuistiinpanoja lukuihisi. Lukijat voivat kuunnella kirjailijan äänihuomautusta lukiessaan lukua. Tämä ominaisuus vahvistaa lukijan ja kirjoittajan välistä yhteyttä.';

  @override
  String get fransizcaFrancais => '🇫🇷 ranska (français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Määrityksen latausvirhe: $e';
  }

  @override
  String get populerYazarlar => 'Suosittuja kirjoittajia';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Kirjoita uutta fiktiota, ohjaa lukuja ja kasvata lukijakuntaasi.';

  @override
  String yorumHatasiE(Object e) {
    return 'Kommenttivirhe: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Intohimoisia rakkauksia, unohtumattomia kohtaamisia ja voimakkaita tunteita';

  @override
  String get premiumOnly => 'Vain Premium';

  @override
  String get seniEnIyiTanimlayan =>
      'Mikä ominaisuus määrittelee sinut parhaiten?';

  @override
  String get uyeliginizAktif => 'Jäsenyytesi on aktiivinen';

  @override
  String get cografiKonum => 'MAANTIETEELLINEN SIJAINTI';

  @override
  String get kararNoktasi => 'PÄÄTÖSKOHTA';

  @override
  String get example1WeekEarly =>
      'Esimerkki: 1 viikon etukäteispääsy lukuihin, hahmojen nimeämisoikeudet...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Aloita viestien lähettäminen tai avaa uusi keskustelu vasemmasta paneelista.';

  @override
  String get editorunVitrini => 'TOIMITTAJAN ESITTELY';

  @override
  String get paylastiginBirSeyiBegendi => 'piti jostain jakamaasi';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Et voi olla vuorovaikutuksessa tämän käyttäjän kanssa.';

  @override
  String get str0Coin => '] ?? 0 KOLIKKO';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count käyttäjää (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'kutsua apua';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Maagisia valtakuntia, lohikäärmeitä ja legendaarisia matkoja';

  @override
  String get bolumBitirmeOrani => 'Osaston valmistumisaste';

  @override
  String get yetersiz => 'RIITTÄMÄTTÖMÄN';

  @override
  String get alintiBegeni => 'Lainaus / Tykkää';

  @override
  String get sonAktiviteler => 'VIIMEISET AKTIVITEETIT';

  @override
  String get codexOrijinal => 'KOODEKSI ALKUPERÄINEN';

  @override
  String get ingiltere => 'Englanti';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Kasvata uskottavuuttasi hankkimalla vahvistetun tekijän merkki.';

  @override
  String get gunlukOkuma => 'Päivittäinen lukeminen';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Lähetä houkuttelevia ilmoituksia hymiöillä houkutellaksesi käyttäjiä sovellukseen.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Lisää osion loppuun kysely, jossa lukijat voivat äänestää.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Tekstin purkuvirhe: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Tulostusvirhe: $e';
  }

  @override
  String get yasDagilimi => '🎂 IKÄJAKELU';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Tulovinkki: Muuntoprosenttisi on $conversionRate.toStringAsFixed(1)%! Kolikon hinta per jakso: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Premium-tilan tarkistus epäonnistui: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 SUKUPUOLIJAKAUMA';

  @override
  String get birKullanici1 => 'Käyttäjä';

  @override
  String get henuzBirMesajlasmaGecmisi => 'Viestihistoriaa ei vielä ole.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM-kuuntelijavirhe: $e';
  }

  @override
  String get normalBolumUcreti => 'Normaali jaksomaksu';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Tarinan kuvausta ei ole vielä lisätty.';

  @override
  String get sesNetlestirme => 'Äänen selvennys';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Kansikuvan valintavirhe: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Lisää kokoelmaan';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.lahja.nimi lähetetty!';
  }

  @override
  String get seviyeAtladin => 'NOUSIT TASON! 🎉';

  @override
  String get birGruptaHangiRolu => 'Mikä rooli sinulla on ryhmässä?';

  @override
  String get finansMagaza => 'RAHOITUS & KAUPPA';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Voit vaihtaa yötilan ja päivätilan välillä käyttämällä teeman vaihtokytkintä laatikkovalikosta oikeassa yläkulmassa.';

  @override
  String get enCokTakipciliYazarlar => 'SEURATETUT TEKIJÄT';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(context)!.kohta $AppLocalizations! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Hän lahjoitti osansa!';

  @override
  String get firtinaHerSeyiYok =>
      'Myrsky tuhosi kaiken. Olet nyt tämän saaren uusi hallitsija...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Lue tämä upea interaktiivinen tarina Codex-sovelluksessa: $storyTitle';
  }

  @override
  String get akisKayip => 'Virtaus ja häviö';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Trendihakuvirhe: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis => 'Elämäkertaa ei ole vielä lisätty.';

  @override
  String get coinprice => 'kolikon hinta';

  @override
  String get sonYildizGemisi => 'Viimeinen tähtilaiva';

  @override
  String get iyiBirBaslikVe =>
      'Hyvä otsikko ja yhteenveto houkuttelevat lukijaasi 60 % enemmän. Kirjoita lyhyesti ja kiinnostavasti.';

  @override
  String get profileimg => 'profiilikuva';

  @override
  String get ozgurluk => 'vapautta';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Jos lähdet, rekisteröintisi poistetaan. Oletko varma?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Erikoispalkkiomerkki näkyy profiilissasi ja kommenteissasi.';

  @override
  String get isvicre => 'Sveitsi';

  @override
  String bolumDocid(Object doc) {
    return 'Osa $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'KOMMENTOITUIN';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Elämän ensimmäiset askeleet punaisella planeetalla.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Keskustelun luontivirhe: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Tästä alueesta ei ole vielä yksityiskohtaista kronikkaa tai selitystä.';

  @override
  String get yukle => 'Lataa';

  @override
  String get efsaneOlarakHatirlananBir => 'Legendana muistetun sankarin kanssa';

  @override
  String get hataOlustu1 => 'Tapahtui virhe:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Voit aloittaa alusta tai luoda tarinasi muutamassa sekunnissa valmiin mallimme avulla.';

  @override
  String get girisYapKayitOl => 'Kirjaudu / Rekisteröidy';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Viesti vastaanotettu etualalla: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Nimeä huone uudelleen';

  @override
  String get onemliBilgilendirme => '⚠️ TÄRKEÄÄ TIETOA';

  @override
  String get isimsizDugum => 'Nimetön Node';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 kuukautta sitten';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Päivitä tilisi salasana turvallisesti.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Sinulla ei ole vielä lukuhistoriaa.\\nAloita tarinan lukeminen!';

  @override
  String bolumI11(Object i) {
    return 'Osa $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'RISKILÄINEN POISTUMINEN';

  @override
  String get gizliGucSessizceHallederim =>
      'Piilotettu voima – käsittelen sitä hiljaa';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Kun avasit silmäsi, löysit itsesi tuntemattomalta saarelta. Edessäsi on kaksi tietä...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Tervetuloa, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Googlen kirjautumisvirhe: $e';
  }

  @override
  String get cikVeSil => 'Lopeta ja poista';

  @override
  String get codexIkiAnaHikaye =>
      'Codex tarjoaa kaksi pääasiallista tarinamuotoa:\\n\\n• Normaali tarina: lukujen kirjoittaminen perinteiseen kirjatyyliin.\\n• Chat Story: Tarinoiden kertominen viestimuodossa (WhatsApp-tyylinen dialogi).\\n\\nVoit lisätä, muokata ja julkaista lukuja molemmissa muodoissa.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Codex Premium -kuukausitilaus tarjoaa:\\n\\n• Mainokseton käyttökokemuksen\\n• 45 Codex Coins -kolikkoa joka kuukausi\\n• Ainutlaatuinen premium-merkki profiilissasi ja kommenteissasi\\n\\nTilausta hallinnoidaan Google Playn kautta.';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X-käyttäjänimi';

  @override
  String get bolumSayisi => 'Jaksojen määrä';

  @override
  String get kitaplikta => 'kirjastossa';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Listaa 2 erilaista päätöstä, joita lukija voi tehdä.';

  @override
  String get yazarOnaylariMaviTik => 'Tekijän hyväksyntä (sininen rasti)';

  @override
  String get yayinlananHikaye => 'JULKAISTU TARINA';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Napsauta yllä näyttääksesi erityisen ilmoituksen käyttäjille, jotka avaavat sovelluksen.';

  @override
  String get yayinlaniyor => 'Julkaistaan...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price Kolikko/kk';
  }

  @override
  String get farkliHesaplaGirisYap => 'Kirjaudu sisään/ulos eri tilillä';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Tämä viesti lähetetään poikkeuksetta kaikille alustan käyttäjille. Käytä huolellisesti.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Aika on loppumassa. Löydämmekö totuuden?';

  @override
  String get yazarStudyosu1 => 'KIRJOITTAJAN STUDIO';

  @override
  String get secki => 'VALINTA';

  @override
  String get danismanPlanYaparim => 'Konsultti – Teen suunnitelmia';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Kun seisoin universumin viimeisellä reunalla, ei ollut enää mitään, mitä katsoa taaksepäin. Vain kuiskaus ja loistava muisto.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Äänimuistion latausvirhe: $e';
  }

  @override
  String get herTurluSoruVe => 'Kaikkiin kysymyksiin ja ehdotuksiin';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Kevyt sade & lofi-rytmi synkronoituna lukijoiden kanssa hiljaisessa huoneessa';

  @override
  String get profilCodex1 => '- Profiili - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Musiikin toistovirhe: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Kirjoita kommentti luvusta napauttamalla kommenttikuvaketta lukunäytön alaosassa. Voit myös valita kappaleen jättääksesi upotetun kommentin suoraan kyseiseen osioon.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Eilen $DateFormat.Hm().format(date)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 Silmätuki (sinisen valon suodatin)';

  @override
  String get podcastTarzi => 'podcast-tyyli';

  @override
  String get tumHikayeler => 'Kaikki tarinat';

  @override
  String get baslangic => 'Aloita';

  @override
  String get kararAnketiEkle => 'Lisää päätöskysely';

  @override
  String get buttonInTheBottom =>
      '-painiketta alavalikossa luodaksesi uuden tarinan. Lisää otsikko, kansikuva, luokka, tunnisteet ja hahmotiedot. Valitse sitten väliltä';

  @override
  String get dileGoreBildirimGonder => 'LÄHETÄ ILMOITUS KIEDELTÄ';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Napsauta tarinaa etusivulla tai Tutki-osiossa. Tarinan tietosivulla';

  @override
  String get oGeceSokakLambalari2 =>
      'Katuvalot eivät koskaan sammuneet sinä yönä. Mutta pimeys oli terävämpää kuin koskaan...';

  @override
  String get interaktif => 'interaktiivinen';

  @override
  String get codexYazari => 'Codex Kirjoittaja';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Virhe pyyhkäisyä luettaessa (tarkista säännöt): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Tilaamalla tämän kirjailijan saat käyttöösi eksklusiivisia jaksoja, kulissien takana olevaa sisältöä ja kirjailijayhteisön oikeuksia.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inHourss sitten';
  }

  @override
  String get comez => 'noviisi';

  @override
  String get introduceTuCorreoPara =>
      'Introduce tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'Ilmoitus kielen mukaan';

  @override
  String get topluAlimdaBolumUcreti => 'Osamaksu joukkoostosta';

  @override
  String get fotograf => 'valokuva';

  @override
  String get donusumOrani => 'Muuntokurssi';

  @override
  String get kategoriSecin => 'Valitse kategoria';

  @override
  String get netGelirYazaraKalan => 'Nettotulo (jäännös tekijälle)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'Lukuissa, joissa on ääniselostus, avautuu ensiluokkainen äänisoitin. Se tarjoaa ominaisuuksia, kuten karaoketyylisen tekstin seurannan, taajuuskorjaimen, kirjanmerkin, nopeudensäädön, uniajastimen ja lataukset.';

  @override
  String get geceOkumalari => 'Yön lukemat';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'Ainutlaatuinen merkki näkyy profiilissasi ja kommenteissasi.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'Tämä tarina on ilmainen. Muuta hinnoitteluvaihtoehtoja asetuksissa, jotta voit ansaita kolikoita.';

  @override
  String get kullaniciDuzeltildi => '] käyttäjä korjattu.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Kaikki täällä on paljon erilaista kuin miltä näyttää...';

  @override
  String get genelBakis => 'YLEISKATSAUS';

  @override
  String countKisi(int count) {
    return '$count ihmistä';
  }

  @override
  String hataE1(Object e) {
    return 'Virhe: $e';
  }

  @override
  String get secenekB => 'Vaihtoehto B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:sanoi|hän kysyi|huusi|kuiskasi|sanoi)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODEX COIN';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins on sovelluksen sisäinen virtuaalinen valuutta. Voit ansaita ne seuraavilla tavoilla:\\n\\n• Päivittäinen kirjautuminen\\n• Tarinoiden lukeminen\\n• Poistuminen\\n• Saavutusmerkkien ansaitseminen\\n• Tulostaulukon korkealle sijoittuminen\\n\\nVoit myös ostaa kolikoita Coin Storesta Google Playn kautta.';

  @override
  String get yonetDuzenle => 'Hallitse ja muokkaa';

  @override
  String get sonSoruSeninHikyen =>
      'Viimeinen kysymys: Miten tarinasi pitäisi päättyä?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Voit aloittaa lukemisen painamalla painiketta. Voit muuttaa tekstin kokoa, fonttia, riviväliä ja lukuteemaa (vaalea, tumma, seepia, paperi) lukunäytössä.';

  @override
  String get tamamlandi1 => 'valmiiksi';

  @override
  String get takipciler => 'seuraajia';

  @override
  String get dugum => 'Solmu';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Liity mukaan kirjoittamaan oma tarinasi, keskustelemaan yhteisön kanssa ja paljon muuta.';

  @override
  String get premiumEserinizBulunmuyor => 'Sinulla ei ole Premium-työtä';

  @override
  String get huzun => '#surullisuus';

  @override
  String get buyukSavaslarVeZaferler => 'Hienoja taisteluita ja voittoja';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> CompleteProfileScreen -näytön palauttaminen';

  @override
  String get takipEt => 'SEURAA';

  @override
  String get noPremiumStoriesYet => 'Ei vielä premium-tarinoita';

  @override
  String get turkceTr => 'turkki (TR)';

  @override
  String get islemler => 'Tapahtumat';

  @override
  String get dengeliOkuma => 'TASAPAINOISTA LUKEMISTA';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Menneisyyden varjot seuraavat meitä...';

  @override
  String get ortKalmaSuresi => 'Keskim. Oleskelun pituus';

  @override
  String get kufur1 => 'kiroilu 1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Osa: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Auta tätä kirjailijaa tuottamaan parempia tarinoita ja luomaan uusia maailmoja tukemalla häntä! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Linkitä omasi julkaistuun tarinaasi.';

  @override
  String get aktifKullanicilarGorecek => 'Aktiivinen (käyttäjät näkevät)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders lukee tässä osiossa';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Discover - Codex';
  }

  @override
  String get butonunaTiklayin => 'Napsauta painiketta.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'Minulla on suuri salaisuus kerrottavana sinulle... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount ihmistä lukee parhaillaan tätä tarinaa kanssasi';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Keskustelut - Codex';
  }

  @override
  String get channelNameOnProfile => 'Kanavan nimi profiilissa';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Alkuviestin virhe: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'PÄIVÄN AKTIIVISET LUKUTUNIT';

  @override
  String get profilimCodex => 'Oma profiili - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Napsauttamalla näet kaikki lukemasi tarinat, viimeisen jakson, jonka jätit kesken, sekä lukuaikasi.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Palaa päänäytölle!';

  @override
  String get bunuOkuyanlarSunuDa =>
      'Ihmiset, jotka lukevat tämän, lukevat myös tämän';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Hallitse ilmoituksia, jotka tulevat näkyviin, kun käyttäjät avaavat sovelluksen tai verkkosivuston, niiden kestoa ja katselu-/napsautussuhteita täällä.';

  @override
  String get banaGercektenGuveniyorMusun => 'Luotatko todella minuun?';

  @override
  String get yazaski => 'KesäRakkaus';

  @override
  String get kagit1 => 'paperia';

  @override
  String get chaptersWithAudioNarration =>
      'Luvut, joissa on ääniselostus, avaavat premium-soittimen, jossa on karaoketyylinen tekstinseuranta, taajuuskorjain, kirjanmerkit, nopeudensäätö, uniajastin ja latausvaihtoehdot.';

  @override
  String get isimsizEser => 'Nimetön teos';

  @override
  String get henuzHikayeBulunamadi => 'Tarinoita ei vielä löytynyt';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Tutki - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Ääni, jonka kuulet, kun suljet silmäsi, on itse asiassa menneisyyden hiljaista huutoa.';

  @override
  String get kullaniciYok => 'Ei käyttäjiä!';

  @override
  String get str1824Yas => '18-24 vuotta';

  @override
  String get yorumOrani => 'Kommentti Rate';

  @override
  String get isimsizKitap => 'Nimetön kirja';

  @override
  String get muzikJustaudioIleBaslatildi => 'Musiikki alkoi vain_audiolla.';

  @override
  String get terkNoktasi => '🔴 Luopumispiste';

  @override
  String get italya => 'Italia';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Kolikot';
  }

  @override
  String get sistemYapilandirma => 'JÄRJESTELMÄ JA ASETUKSET';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinutes minuuttia sitten';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'Mitä teet vapaa-ajalla?';

  @override
  String get ara => 'Hae...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours tuntia sitten';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Kolikot';
  }

  @override
  String get acilisPopupDuyurulari => 'Ponnahdusikkunoiden avaaminen';

  @override
  String get zorBirKararVermek =>
      'Sinun on tehtävä vaikea päätös. Mitä ikinä teet?';

  @override
  String get paylastiginBirSeyiBegendi1 => '] piti jostain jakamaasi.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin => 'Anna hänen avata linnan salainen ovi';

  @override
  String get sistemMesaji => 'Järjestelmäviesti';

  @override
  String get codex => 'Codex ✨';

  @override
  String get hedefDil => 'Kohdekieli';

  @override
  String get ozet => 'YHTEENVETO';

  @override
  String get satislar => 'MYYNTI';

  @override
  String get odemeler => 'MAKSUT';

  @override
  String get magaza => 'KAUPPA';

  @override
  String get belirtmekIstemiyorum => 'Mieluummin Älä sano';

  @override
  String get sohbetEt => 'Chat';

  @override
  String get begeni => 'Kuten';

  @override
  String get yeniYanit => 'Uusi vastaus';

  @override
  String get konumIzniReddedildi => 'Sijaintilupa evätty';

  @override
  String get harikaBirHikayeYaz => 'Kirjoita hieno tarina!';

  @override
  String get paylas => 'Jaa';

  @override
  String get yolunSonuBelirsiz => 'Polun loppu on epävarma...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Ansaitseminen, ostaminen ja vastuut';

  @override
  String get codexWrapped1 => 'Codex Kääritty';

  @override
  String get memberAddedSuccessfully => 'Jäsen lisätty onnistuneesti!';

  @override
  String get addMember => 'Lisää jäsen';

  @override
  String get searchByUsername => 'Hae käyttäjänimellä...';

  @override
  String get shareChannel => 'Jaa kanava';

  @override
  String get addMembers1 => 'Lisää jäseniä';

  @override
  String get editChannel1 => 'Muokkaa kanavaa';

  @override
  String get deleteChannel => 'Poista kanava';

  @override
  String get thisActionCannotBeUndone => 'Tätä toimintoa ei voi kumota';

  @override
  String get deleteChannel1 => 'Poistetaanko kanava?';

  @override
  String get leaveChannel => 'Poistu kanavasta';

  @override
  String get youWillNoLongerReceiveMessages => 'Et saa enää viestejä';

  @override
  String get leaveChannel1 => 'Poistutaanko kanavasta?';

  @override
  String get inviteOthersToJoin => 'Kutsu muita liittymään';

  @override
  String get channelId => 'Kanavan tunnus';

  @override
  String get channelIdCopiedToClipboard =>
      'Kanavan tunnus kopioitu leikepöydälle';

  @override
  String get channelOwner => 'KANAVAN OMISTAJA';

  @override
  String get roomManagement => 'HUONEHALLINTA';

  @override
  String get changePassword1 => 'Vaihda salasana';

  @override
  String get detayPaneli => 'Yksityiskohtapaneeli';

  @override
  String get dilLanguage => 'Kieli';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Korjausjärjestelmä';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Kirjoita silmiinpistävä lause tai lainaus houkutellaksesi lukijoita.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Voit lisätä lyhyen tekstityksen tai kontekstin.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Lataa mukautettu taustakuva tai muokkaa väriliukuvärejä.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'Anna tarinallesi silmiinpistävä nimi';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Omistan tämän tarinan tekijänoikeudet.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Tämä tarina sisältää vain aikuisille suunnattua sisältöä.';

  @override
  String get codexOriginals1 => 'Codex Originals';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Yhteisön luetuimmat ja keskustellut tarinat';

  @override
  String get enCokOkunan10Hikaye => '10 luetuinta tarinaa';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Taikuutta, seikkailua, koulua ja mukaansatempaavia maailmankaikkeuksia';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Korkealuokkaiset, piilotetut jalokivet odottavat löytäjäänsä';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Hallinnoi tilisi suojausta ja käyttäjäasetuksia.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Ansaitse teoksistasi, päivitä tekijän asemaa ja liity tapahtumiin.';

  @override
  String get toplulukEtkinlikler => 'Yhteisö ja tapahtumat';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Alustan säännöt, käyttöehdot ja tietosuojakäytännöt.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Käytä järjestelmänhallinta-, valvonta-, rahoitus- ja esittelytyökaluja.';

  @override
  String get kutuphane => 'Kirjasto';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'Luo romaani tai tarinafiktio';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Tämä kanava on tarkoitettu sovelluksen sisäisille hälytyksille.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Lähettää emoji-ilmoituksia laitteen kielen perusteella.';

  @override
  String get addPeopleToRoom => 'Lisää ihmisiä huoneeseen';

  @override
  String get searchMembers1 => 'Hae jäseniä';

  @override
  String get noAccessibleMembersFound =>
      'Ei saatavilla olevia jäseniä löytynyt.';

  @override
  String get roomName => 'Huoneen nimi';

  @override
  String get categoryName => 'Luokan nimi';

  @override
  String get voiceRoomFree => 'Äänihuone (ilmainen)';

  @override
  String get imageUrlOptional => 'Kuvan URL-osoite (valinnainen)';

  @override
  String get perdePitch => 'Pitch';

  @override
  String get syncStats => 'Synkronointitilastot';

  @override
  String get shareToChannel => 'Jaa kanavalle';

  @override
  String commentCountYorum(int count) {
    return '$count Kommentit';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Tarinat • $stories Seuraajat';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle - Luotu Codexilla';
  }

  @override
  String priceCoinAy(String price) {
    return '$price Kolikkoa/kk';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes min';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Sanat';
  }

  @override
  String durumStatus(String status) {
    return 'TILA: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'LOGON KOKO: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'PÄIVÄMÄÄRÄ: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Kirjoita tunniste ja paina Enter';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Kirjoita merkin nimi ja paina Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Eksklusiiviset sarjat, joita voit lukea vain Codexista';

  @override
  String codexWrappedYear(String year) {
    return 'Codex Kääritty $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 Codex Kääritty $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'Merkki $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'Olen $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ Järjestelmä korjattu: $result';
  }

  @override
  String get varsayilan => 'OLETUS';

  @override
  String get ornBolum4tenDiyalog =>
      'Esimerkiksi unohtumaton dialogi luvusta 4...';

  @override
  String get profilFotografiSubtitle =>
      'Pyöreä avatar, joka näkyy tarinoissasi ja kommenteissasi.';

  @override
  String get kapakFotografiSubtitle =>
      'Leveä visuaalinen kuva profiilisi yläosassa. Suositus: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName lahjoitti sinulle luvun \"$senderName\"!';
  }

  @override
  String get birOkur => 'Lukija';

  @override
  String get codysStudyo => 'CODY\'S STUDIO';

  @override
  String get yeniCodysTeaserOlustur => 'Luo uusi Cody\'s Teaser';

  @override
  String get codysYayinla => 'Julkaise Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Julkaise Cody\'s Teaser Exploressa';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Tarinayhteys (valinnainen)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Linkitä Cody\'s-tiiserisi johonkin julkaistuun tarinaasi.';

  @override
  String get alintiTeaserMetni => '2. Lainaus ja kiusantekoteksti';

  @override
  String get yazarNotuAciklama => '3. Tekijän huomautus/kuvaus (valinnainen)';

  @override
  String get gorselDegradeTasarimi => '4. Visuaalinen ja gradienttisuunnittelu';

  @override
  String get bagimsizCodys => 'Itsenäinen Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Sinulla ei ole julkaistuja tarinoita. Voit myös julkaista Cody\'sin itsenäisesti.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Sinun on kirjauduttava sisään voidaksesi jakaa Cody\'sin.';

  @override
  String get codysBasariylaYayinlandi => 'Cody on julkaistu onnistuneesti! 🎉';

  @override
  String get codysOlusturCodex => 'Luo Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Haluatko varmasti poistaa solmun \"$title\"?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" poistettu.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Lue tämä hämmästyttävä interaktiivinen tarina Codex-sovelluksessa: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Kirjoita lyhyt kuvaus lumoaaksesi lukijat. Tämä on tarinasi esittelyteksti...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Salasanaa ei voitu luoda: $error';
  }

  @override
  String get buradanBaslaUst => '1. ALOITA TÄSTÄ';

  @override
  String get hikayeSonuUst => 'TARINA LOPPU';

  @override
  String get kararNoktasiUst => 'PÄÄTÖSKOHTA';

  @override
  String get son => 'Loppu';

  @override
  String get eksik => 'Puuttuu';

  @override
  String get baslikZorunlu => 'OTSIKKO *';

  @override
  String get kategoriZorunlu => 'KATEGORIA *';

  @override
  String get dilZorunlu => 'KIELI *';

  @override
  String get hedefKitle => 'KOHDEYLEISÖ';

  @override
  String get kapakResmiUst => 'KANSIKUVA';

  @override
  String get orijinal => 'Alkuperäinen';

  @override
  String get isimsizHikaye => 'Nimetön tarina';

  @override
  String get azOnce => 'Juuri nyt';

  @override
  String get begen => 'Kuten';

  @override
  String get yorum => 'Kommentoi';

  @override
  String get hediye => 'Lahja';

  @override
  String get geri => 'Takaisin';

  @override
  String get yetiskin => 'Aikuinen';

  @override
  String get karakterler => 'Hahmot';

  @override
  String get evet => 'Kyllä';

  @override
  String get hayir => 'Ei';

  @override
  String get genel => 'Kenraali';

  @override
  String get detaylar => 'Yksityiskohdat';

  @override
  String get ayarlar => 'Asetukset';

  @override
  String get yeniHikayeOlustur => 'Luo uusi tarina';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Määrittele tarinasi perustiedot';

  @override
  String get anonim => 'Nimetön';

  @override
  String get bolumlerUpper => 'LUKUJA';

  @override
  String get yazarUpper => 'TEKIJÄ';

  @override
  String get yorumlarUpper => 'KOMMENTIT';

  @override
  String get duetBadge => 'DUETTI';

  @override
  String get interaktifUpper => 'INTERAKTIIVINEN';

  @override
  String get goruntulenmeStat => 'Näkymät';

  @override
  String get begeniStat => 'Tykkää';

  @override
  String get yorumStat => 'Kommentit';

  @override
  String get kelimeStat => 'Sanat';

  @override
  String get okumaStat => 'Lue aika';

  @override
  String get yayinTarihiLabel => 'Julkaisupäivämäärä';

  @override
  String get durumLabel => 'Tila';

  @override
  String get dilLabel => 'Kieli';

  @override
  String get telifLabel => 'Tekijänoikeus';

  @override
  String get hedefKitleLabel => 'Kohdeyleisö';

  @override
  String get kelimeSuffix => 'sanoja';

  @override
  String get dakikaSuffix => 'min';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return 'Luku $number';
  }

  @override
  String get badgeOriginal => 'ALKUPERÄINEN';

  @override
  String get readsCountSuffix => 'Lukee';

  @override
  String get likesCountSuffix => 'Tykkää';

  @override
  String get collectionNightReadsTitle => 'Yölukemat';

  @override
  String get collectionNightReadsSubtitle =>
      'Mukaansatempaavia mysteeri- ja trilleritarinoita ennen nukkumaanmenoa';

  @override
  String get collectionEpicWorldsTitle => 'Eeppiset maailmat';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Maagisia valtakuntia, lohikäärmeitä ja legendaarisia matkoja';

  @override
  String get collectionHeartbeatTitle => 'Sydämen syke';

  @override
  String get collectionHeartbeatSubtitle =>
      'Intohimoisia romansseja, unohtumattomia kohtaamisia ja intensiivisiä tunteita';

  @override
  String get tagTrailers => '🎬 Trailerit';

  @override
  String get tagAudio => '🎙️ Ääni';

  @override
  String get tagNewDiscoveries => '✨ Uusia löytöjä';

  @override
  String get startCodysFeed => 'Käynnistä Cody\'s Feed';

  @override
  String get firstChapter => 'Luku 1';

  @override
  String get untitledBook => 'Nimetön kirja';

  @override
  String get tagGlobal => 'Maailmanlaajuinen';

  @override
  String get enYeni => 'Uusin';

  @override
  String get sonuc => 'Tulokset';

  @override
  String get aboutUs => 'Tietoja meistä';

  @override
  String get rules => 'Yhteisön säännöt';

  @override
  String get contact => 'Ota yhteyttä ja tuki';

  @override
  String get legalNotice => 'Oikeudellinen huomautus';

  @override
  String get aboutUsTitle => 'Tietoja Codexista';

  @override
  String get aboutUsContent =>
      'TERVETULOA CODEXiin – DIGITAALISEN KERROMISEN TULEVAISUUS\n\n1. KETÄ ME OLEMME\nCodex on seuraavan sukupolven interaktiivinen tarinoiden luku- ja luova kirjoitusalusta, joka on suunniteltu lukijoille ja tekijöille maailmanlaajuisesti. Yhdistelemme mukaansatempaavan visuaalisen suunnittelun, alakohtaisen kertomuksen valintamekaniikan, yhteisökeskustelut ja sisällöntuottajien kaupallistamisen saumattomaksi eri alustoiksi, joka on saatavilla verkossa, iOS:ssä ja Androidissa.\n\n2. INTERAKTIIVINEN LUKUKOKEMUS\n- Lukijan valinnat: Muokkaa tarinaa keskeisissä risteyspisteissä ja tutki vaihtoehtoisia loppuja.\n- Cody Short Quotes: Löydä kiehtovia tarinahetkiä, lainauksia ja teasereita mukautetuilla liukuvärikorteilla.\n- Ääni ja kerronta: Kuuntele tarinoita runsaalla selostusäänellä ja mukaansatempaavalla ääniraidan toistolla.\n- Live-keskustelut ja suorat kommentit: Ota yhteyttä muihin lukijoihin aivan lukukappaleiden sisällä.\n\n3. KIRJOITTAJILLE JA TEKIJÄLLE\n- Sisällöntuottajien kaupallistaminen: Ansaitse tuloja tarinoistasi premium-lukulukkojen, lukijavihjeiden ja eksklusiivisten kirjailijatilausten avulla.\n- Creator Studio: Luonnostele tarinoita, hallitse hahmosivuja, aseta haarasolmuja, seuraa analytiikkaa ja mukauta lukujen lukituksen avaushinnoittelua.\n- Vahvistetut tekijämerkit: Rakenna mainetta, hanki näkyvyys trendikkäillä mainostauluilla ja nosta tulot suoraan pankkitilillesi.\n\n4. MAAILMANLAAJUINEN SAATAVUUS\nCodex on lokalisoitu 60 maailmanlaajuiselle kielelle välittömällä käännöksellä ja responsiivisella web-suunnittelulla, mikä antaa tarinoiden kertojille ja lukijoille voimaa kaikilla mantereilla.\n\nMissio: Valtuuttaa jokainen ääni kertomaan tarinansa ja tarjota lukijoille rajattomasti mukaansatempaavia maailmoja.';

  @override
  String get communityRulesTitle => 'Yhteisön säännöt ja sisältösäännöt';

  @override
  String get communityRulesContent =>
      'CODEX-YHTEISÖN OHJEET JA SISÄLTÖKÄYTÄNNÖT\nViimeksi päivitetty: 2026\n\n1. KUNNIOITUS JA TURVALLISUUS\nCodex on kutsuva yhteisö luovaan ilmaisuun. Ylläpidämme nollatoleranssia:\n- Rotuun, etniseen alkuperään, uskontoon, vammaisuuteen, sukupuoleen tai seksuaaliseen suuntautumiseen kohdistettu häirintä, kiusaaminen, uhkaukset tai vihapuhe.\n- Doxxing, henkilökohtaisten henkilötietojen jakaminen tai esiintyminen muina henkilöinä tai tekijöinä.\n\n2. IMMATERIAALINEN OMAISUUS JA ALKUPERÄINEN TEOS\n- Säilytät 100 % immateriaalioikeuksistasi Codexissa julkaistuihin alkuperäisiin tarinoihin.\n- Plagiointi, kopioiminen, kääntäminen ilman nimenomaista lupaa tai tekijänoikeudella suojattujen teosten lataaminen on ehdottomasti kiellettyä.\n- Toistuva tekijänoikeusloukkaus johtaa pysyvään tilin jäädyttämiseen ja sisällön poistamiseen.\n\n3. KYSYMYS JA HERKKYINEN SISÄLTÖ\n- Tarinat, jotka sisältävät aikuisille tarkoitettuja teemoja (väkivalta, selkeä romanssi, psykologiset trillerit), on merkittävä julkaisun yhteydessä asianmukaisesti 18+ Mature -tunnisteella.\n- Merkitsemätön sisältö tai alaikäisiä vahingoittava sisältö poistetaan pysyvästi välittömästi.\n\n4. OIKEUTTAVA KÄYTTÖ JA YHTEISÖN KÄYTTÖ\n- Älä lähetä roskapostia kommenttiosioihin, keskustelupalstoihin tai lukulistoihin, joissa on mainoslinkkejä tai asiaankuulumatonta sisältöä.\n- Lukumittareiden manipulointi, keinotekoinen äänestystehostaminen tai tilien bottaus on ehdottomasti kielletty.';

  @override
  String get contactUsTitle => 'Yhteystiedot ja ohjekeskus';

  @override
  String get contactUsContent =>
      'TARVITSETKO APUA TAI ONKO KYSYMYKSIÄ? OLEMME SINUA VARTEN\n\n1. VIRALLINEN TUKISÄHKÖPOSTI\nTekninen tuki, tilikyselyt, maksu-/lompakkokysymykset tai yleinen palaute:\n- Sähköposti: hello@codexstories.com\n- Tyypillinen vastausaika: 24–48 työtunnin sisällä.\n\n2. TEKIJÄN JA VAHVISTAMISEN TUKI\nJos olet kirjoittaja ja haet vahvistettua tunnuksen tilaa, tilaustulokumppanuutta tai sopimuskyselyjä:\n- Aiherivin etuliite: [Tekijätuki] tai [Vahvistuspyyntö]\n- Lähetä osoitteeseen: hello@codexstories.com\n\n3. TEKIJÄNOIKEUDEN JA DMCA:n POISTAMISILMOITUKSET\nJos uskot, että Codexin sisältö loukkaa tekijänoikeuksiasi, toimita:\n- Tekijänoikeudella suojatun teoksen tunnistus.\n- Loukkaavan materiaalin URL-osoite/linkki.\n- Omistustodistus ja yhteystiedot.\n- Lähetä osoitteeseen: hello@codexstories.com otsikolla [DMCA-ilmoitus].\n\n4. SOSIAALINEN JA YHTEISÖ\nSeuraa virallisia kanaviamme saadaksesi alustapäivityksiä, kirjoituskilpailuja ja lukuhaasteita.';

  @override
  String get legalDisclosureFullContent =>
      'OIKEUDELLISET TIEDOT, KAUTTAMISKÄYTTÖ JA VASTUUVAPAUSLAUSEKE\nViimeksi päivitetty: 2026\n\n1. DIGITAALINEN KOLIKKOTALOUS\n- Codexista ostetut kolikot ovat virtuaalisia sovelluksen sisäisiä tuotteita, joita käytetään yksinomaan premium-lukujen avaamiseen, vihjeiden kirjoittajille ja eksklusiivisen sisällön käyttämiseen.\n- Virtuaalisissa kolikoissa ei ole käteisrahaa, eikä niitä voida palauttaa tai siirtää alustan ulkopuolelle.\n\n2. KIRJOITTAJIEN TUOTOT JA POISTUKSET\n- Vahvistetut kirjoittajat, jotka ansaitsevat kolikoita lukituista luvuista, tilaajakorteista ja vihjeistä, voivat pyytää fiat-maksuja Writer Walletin kautta.\n- Maksupyyntöihin sovelletaan vähimmäisnostorajaa, tavallista käsittelyn vahvistusta ja alueellisia verosäännöksiä.\n\n3. ALUSTAMAKSUT JA KÄYTTÖKUSTANNUKSET\n- Codex säilyttää vakioalustamaksun, joka kattaa palvelininfrastruktuurin, pilvitietojen tallennuksen, maksuprosessoripalkkiot ja jatkuvan ominaisuuksien ylläpidon.\n\n4. VASTUUVAPAUTUS\n- Kaikki käyttäjien luomat tarinat, kommentit ja keskustelut edustavat vain kirjoittajiensa näkemyksiä.\n- Codex ei takaa palvelun keskeytyksetöntä tai virheetöntä, vaan pyrkii maksimaaliseen luotettavuuteen ja tietojen eheyteen.';

  @override
  String get webGuestBannerText =>
      'Kirjaudu sisään lukeaksesi tarinoita ja lukuja Codexista.';

  @override
  String get storyPricingSettings => 'Tarinan hinnoitteluasetukset';

  @override
  String get manageStory => 'Hallitse';

  @override
  String get notificationsSeoDesc => 'Codexin ilmoitus- ja palautekeskus.';

  @override
  String get notificationsSubtitle =>
      'Toiminta tarinojesi, lukuvuorovaikutusten ja yhteisön ilmoitusten suhteen';

  @override
  String get markAllReadSuccess => 'Kaikki ilmoitukset on merkitty luetuiksi.';

  @override
  String get supportAndFeedback => 'Tuki ja palaute';

  @override
  String get noNotificationsYet => 'Ei vielä ilmoituksia.';

  @override
  String get contactCodexTeam => 'Ota yhteyttä Codex-tiimiin';

  @override
  String get contactCodexTeamDesc =>
      'Jaa meille palautettasi, ominaisuusideoitasi tai teknisiä ongelmiasi.';

  @override
  String get feedbackSentSuccess =>
      'Palautteesi on lähetetty onnistuneesti. Kiitos!';

  @override
  String get loginToViewNotifications =>
      'Kirjaudu sisään nähdäksesi ilmoituksesi';

  @override
  String get leaderboardSeoDesc =>
      'Codex Leaderboard: huippuluokan kirjoittajat, trendaavat teokset ja aktiivisimmat lukijat.';

  @override
  String get leaderboardSubtitle =>
      'Suosituimmat kirjoittajat, trendaavat teokset ja Codexin aktiivisimmat lukijat';

  @override
  String get metricReads => 'Lukee';

  @override
  String get liste => 'Luettelo';

  @override
  String get alinti => 'Lainaus';

  @override
  String get kategorilerVeKanallar => 'Luokat ja kanavat';

  @override
  String get tartismaBaslatAciklama =>
      'Jaa ajatuksesi yhteisön kanssa, kysy kysymyksiä tai keskustele teorioista.';

  @override
  String get reklamKoduHtmlScript =>
      'Mainoskoodi (HTML / Script / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'julkaista nopeasti';

  @override
  String get gundemdekiKonular => 'Trendaavat aiheet';

  @override
  String get ilkTartismayiSenBaslat =>
      'Täällä ei ole vielä avattu aiheita. Aloita keskustelu ensimmäisenä!';

  @override
  String get etiketEkleHint =>
      'Lisää tunnisteita (esim. #fantasia, #hahmot)...';

  @override
  String get tartismaIcerigi => 'Keskustelun sisältö';

  @override
  String get hikayeBagla => 'Liitä tarina';

  @override
  String get reklamKoduHint =>
      'Liitä <script>...</script> tai <ins class=\'adsbygoogle\'>...</ins>-koodi tähän';

  @override
  String get inceleDetay => 'Tutki';

  @override
  String get sohbetlerdeAra => 'Hae chateista...';

  @override
  String get bannerBaslik => 'Bannerin otsikko';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Ottaa käyttöön natiivimainosten ja skriptimainosten sijoittelut verkkosivustolla.';

  @override
  String get saatOnce => 'tuntia sitten';

  @override
  String get lutfenBirBaslikGirin => 'Anna otsikko';

  @override
  String get sponsorlu => 'Sponsoroitu';

  @override
  String get sponsorluIcerik => 'Sponsoroitu sisältö';

  @override
  String get gorsel => 'Kuva';

  @override
  String get kanallardaAra => 'Hae kanavista...';

  @override
  String get sen => 'sinä';

  @override
  String get tartismaBasariylaOlusturuldu =>
      'Keskustelu julkaistu onnistuneesti!';

  @override
  String get oku => 'Lue';

  @override
  String get tartismaIcerikHint =>
      'Mitä ajatuksia sinulla on? Kirjoita yksityiskohdat tähän...';

  @override
  String get hikayeSec => 'Valitse tarina';

  @override
  String get tartismaBasligiHint =>
      'Kirjoita houkutteleva otsikko, joka tiivistää pääaiheen...';

  @override
  String get sponsorluIcerikAciklama =>
      'Kuroituja suosituksia ja julkaisijoiden ilmoituksia yhteisöllemme.';

  @override
  String get baglantiPanoyaKopyalandi => 'Linkki kopioitu leikepöydälle!';

  @override
  String get haftaninYazarlari => 'Viikon kirjoittajat';

  @override
  String get egik => 'Kursiivi';

  @override
  String get birHataOlustu => 'Tapahtui virhe';

  @override
  String get teoriVeInceleme => 'Teoria & arvostelu';

  @override
  String get yenile => 'Päivitä';

  @override
  String get gorselEkle => 'Lisää kuva';

  @override
  String get ayarlarBasariylaKaydedildi =>
      'Asetukset tallennettu onnistuneesti!';

  @override
  String get lutfenBirIcerikGirin => 'Anna keskustelun sisältö';

  @override
  String get yazarlarYukleniyor => 'Ladataan kirjoittajia...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Mukautetut sponsori-/promootiobanneriasetukset';

  @override
  String get sonucBulunamadi => 'Tuloksia ei löytynyt';

  @override
  String get ornekBannerAciklama =>
      'esim.: Tutustu uuteen fantasiasarjaamme nyt!';

  @override
  String get yeniBirTartismaBaslat => 'Aloita uusi keskustelu';

  @override
  String get iptal => 'Peruuta';

  @override
  String get dakikaOnce => 'minuuttia sitten';

  @override
  String get mesajlar => 'Viestit';

  @override
  String get toplulukKurallariKisa =>
      'Käytä kunnioittavaa kieltä, varoita spoilereista ja kunnioita tekijänoikeuksia.';

  @override
  String get ornekBannerBaslik => 'esim.: Viikon suosituin kirja';

  @override
  String get birKanalSecin => 'Valitse kanava';

  @override
  String get reklamAyarlariniKaydet => 'Tallenna mainosasetukset';

  @override
  String get bannerHedefBaglanti => 'Bannerin kohdelinkki (URL)';

  @override
  String get kanallar => 'Kanavat';

  @override
  String get reklamlariEtkinlestir => 'Ota mainokset käyttöön';

  @override
  String get tartismaBasligi => 'Keskustelun otsikko';

  @override
  String get kalin => 'Lihavoitu';

  @override
  String get hikayeAraHint => 'Hae tarinan otsikkoa tai kirjoittajaa...';

  @override
  String get bagliHikaye => 'Liitteenä tarina';

  @override
  String get yeniBirSohbetBaslatin =>
      'Hae tai käytä uusi viesti -painiketta aloittaaksesi keskustelun lukijan tai kirjoittajan kanssa.';

  @override
  String get tartismayiYayinla => 'Julkaise keskustelu';

  @override
  String get profil => 'Profiili';

  @override
  String get yazarlikTavsiyesi => 'Kirjoitusneuvoja';

  @override
  String get kod => 'Koodi';

  @override
  String get reklamYonetimi => 'Mainosten hallinta';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Jaa ajatuksesi, teoriasi tai kysymyksesi yhteisön kanssa...';

  @override
  String get reklamYonetimiAciklama =>
      'Määritä mainos- ja sponsoritilat koko verkkosivustolle.';

  @override
  String get toplulukKurallari => 'yhteisön säännöt';

  @override
  String get hikayeHakkinda => 'Tietoja Storysta';

  @override
  String get bannerAciklama => 'Bannerin kuvaus';

  @override
  String get bannerGorselUrl => 'Bannerikuvan URL-osoite';

  @override
  String get direktMesajlar => 'Suorat viestit';

  @override
  String get kesfet => 'Tutki';

  @override
  String get birSohbetSecin => 'Valitse keskustelu';

  @override
  String get pulseSixtyLanguagesLiterature => 'Kirjallisuutta 60 kielellä';

  @override
  String get pulseAudioStoriesAndNarration => 'Äänitarinat ja kerronta';

  @override
  String get pulseInteractiveAndCoAuthored =>
      'Interaktiivinen ja useita kirjoittajia';

  @override
  String get pulseWriterAndReaderClubs => 'Kirjailija- ja lukijakerhot';

  @override
  String get appleSignInAdminTitle => 'Kirjaudu sisään Applella';

  @override
  String get appleSignInAdminSubtitle =>
      'Näytä tai piilota Kirjaudu sisään Applella -vaihtoehto verkko- ja mobiilikäyttäjille.';

  @override
  String get secureAuthNote =>
      'Turvallinen ja salattu kirjautuminen • Yksityisyytesi on suojattu';

  @override
  String get kitapKulubu => 'Kirjakerho';

  @override
  String get yazarlikTavsiyeleri => 'Kirjoitusneuvoja';

  @override
  String get karakterAnalizi => 'Hahmoanalyysi';

  @override
  String get evrenTasarimi => 'Maailmanrakennus';

  @override
  String get sesliHikayeler => 'Äänitarinat';

  @override
  String get codexUyesi => 'Codex-jäsen';

  @override
  String get tartisma => 'Keskustelu';

  @override
  String get tumAkis => 'Kaikki syötteet';

  @override
  String get populerVeTrend => 'Suositut & Trendit';

  @override
  String get benimBasliklarim => 'Omat aiheet';

  @override
  String get okur => 'Lukija';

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
  String get communityNewsHeadline => 'Yhteisön syke';

  @override
  String get communityLiveBadge => 'LIVE';

  @override
  String communityUserJoined(String name) {
    return '$name liittyi Codéxiin! Tervetuloa! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name julkaisi ensimmäisen kirjansa: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name jakoi uuden tarinan: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» on nyt trendeissä! 🔥';
  }

  @override
  String get communityJustNow => 'Juuri nyt';

  @override
  String get communityViewAction => 'Näytä';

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
  String get exploreSubtitle => 'Löydä tarinoita, universumeja ja kirjoittajia';

  @override
  String get popularGenres => 'Suositut genret';

  @override
  String get genresCountSuffix => 'Genret';

  @override
  String get curatedBadge => 'Kuratoitu';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'TRENDIT';

  @override
  String get storyCountUnit => 'teosta';

  @override
  String get codexOriginalBadge => 'CODEX ALKUPERÄINEN';

  @override
  String get newReleases => 'Uudet julkaisut';

  @override
  String get popularAuthors => 'Suositut kirjoittajat';

  @override
  String get anonymousUser => 'Nimetön';

  @override
  String get newBadge => 'UUSI';

  @override
  String get chapterDecisionPoll => 'LUVUN LOPUN PÄÄTÖSÄÄNESTYS';

  @override
  String get pollClosed => 'Päättynyt';

  @override
  String pollSubtitleDesc(int count) {
    return 'Kirjailija voi muokata seuraavaa lukua eniten ääniä saaneen vaihtoehdon mukaan • $count ääntä';
  }

  @override
  String pollVoteCount(int count) {
    return '$count ääntä';
  }

  @override
  String get endOfChapterPollTitle => 'Luvun lopun päätös- / ennusteäänestys';

  @override
  String get addEndOfChapterPoll => 'Lisää luvun lopun äänestys';

  @override
  String get endOfChapterPollDesc =>
      'Lukijat voivat äänestää tarinan valinnoista luvun lopussa.';

  @override
  String get updateChapterAndPollDesc =>
      'Päivitä muutokset ja äänestysasetukset.';

  @override
  String get pollBadge => 'Äänestys';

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
