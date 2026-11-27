// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get appName => 'కోడెక్స్';

  @override
  String get codyTitle => 'కోడి యొక్క';

  @override
  String get codySubtitle => 'స్వైప్ చేయడం ద్వారా కొత్త కథనాలను కనుగొనండి';

  @override
  String get publish => 'ప్రచురించండి';

  @override
  String get selectStoryOptional => '1. కథనాన్ని ఎంచుకోండి (ఐచ్ఛికం)';

  @override
  String get noStoryNeeded =>
      'మీరు మీ పోస్ట్‌ను కథనానికి లింక్ చేయవలసిన అవసరం లేదు.';

  @override
  String get independentPost => 'స్వతంత్ర పోస్ట్';

  @override
  String get selectColor => 'రంగును ఎంచుకోండి';

  @override
  String get sendMessage => 'సందేశంగా పంపండి';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nనేను కోడెక్స్ యాప్‌లో ఈ గొప్ప కోడిని కనుగొన్నాను! ✨\nఇప్పుడే డౌన్‌లోడ్ చేసుకోండి: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'కోడిని సృష్టించండి';

  @override
  String get livePreview => 'ప్రత్యక్ష పరిదృశ్యం';

  @override
  String get quoteHint => 'ఇక్కడ అద్భుతమైన కోట్ రాయండి...';

  @override
  String get gradientPresets => 'గ్రేడియంట్ ప్రీసెట్లు';

  @override
  String get codySuccess => 'కోడి విజయవంతంగా జోడించబడింది! 🎉';

  @override
  String get codyEmpty => 'ఇంకా కోడిలు లేవు.';

  @override
  String get saved => 'సేవ్ చేయబడింది';

  @override
  String get savedTeasersSubtitle => 'మీరు సేవ్ చేసిన పోస్ట్‌లు';

  @override
  String get noSavedTeasers => 'మీరు ఇంకా ఏ పోస్ట్‌లను సేవ్ చేయలేదు.';

  @override
  String get readingList => 'పఠన జాబితా';

  @override
  String get premiumMembership => 'ప్రీమియం సభ్యత్వం';

  @override
  String get premiumBenefit => 'అపరిమిత పఠనం & రాయడం';

  @override
  String get readingHistory => 'చరిత్ర చదవడం';

  @override
  String get coinStore => 'నాణేల దుకాణం';

  @override
  String get dayMode => 'రోజు మోడ్';

  @override
  String get nightMode => 'రాత్రి మోడ్';

  @override
  String get helpSupport => 'సహాయం & మద్దతు';

  @override
  String get shareApp => 'యాప్‌ను భాగస్వామ్యం చేయండి';

  @override
  String get viewProfile => 'ప్రొఫైల్‌ని వీక్షించండి';

  @override
  String get shareAppText =>
      'కోడెక్స్ - స్టోరీ రీడింగ్ & రైటింగ్ ప్లాట్‌ఫారమ్\n\nవేలాది కథలను కనుగొనండి, మీ స్వంతంగా వ్రాయండి!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'కనుగొనండి';

  @override
  String get noDiscoverContent => 'ఇంకా కనుగొనడానికి కంటెంట్ లేదు.';

  @override
  String sharedTeaser(String title) {
    return 'కోడిని భాగస్వామ్యం చేసారు: $title';
  }

  @override
  String sentTo(String name) {
    return '$nameకి పంపబడింది';
  }

  @override
  String get sendToFriend => 'స్నేహితుడికి పంపండి';

  @override
  String get searchFriend => 'స్నేహితుల కోసం వెతకండి...';

  @override
  String get ok => 'సరే';

  @override
  String get cancel => 'రద్దు చేయి';

  @override
  String get delete => 'తొలగించు';

  @override
  String error(String errorMessage) {
    return 'లోపం: $errorMessage';
  }

  @override
  String get loading => 'లోడ్ అవుతోంది...';

  @override
  String get trendingStories => 'ట్రెండింగ్ కథనాలు 🔥';

  @override
  String get bestOfWeek => 'వారంలో ఉత్తమమైనది';

  @override
  String get bestOfWeekDesc => 'ఈ వారం చాలా మంది చదివారు';

  @override
  String get hiddenGems => 'దాచిన రత్నాలు';

  @override
  String get hiddenGemsDesc => 'కనుగొనడం కోసం వేచి ఉంది';

  @override
  String get shortAndSweet => 'షార్ట్ & స్వీట్';

  @override
  String get shortAndSweetDesc => 'మీరు ఒకే సిట్టింగ్‌లో పూర్తి చేయగల కథనాలు';

  @override
  String get featuredCollections => 'ఫీచర్ చేసిన సేకరణలు';

  @override
  String get freshAuthors => 'తాజా రచయితలు 🌟';

  @override
  String get waitingToBeDiscovered => 'కనుగొనబడటానికి వేచి ఉంది 💎';

  @override
  String get whatsYourMood => 'మీ మానసిక స్థితి ఏమిటి?';

  @override
  String get moodSad => 'విచారకరం';

  @override
  String get moodExciting => 'ఉత్తేజకరమైనది';

  @override
  String get moodRomantic => 'రొమాంటిక్';

  @override
  String get moodScary => 'భయానకంగా';

  @override
  String get moodRelaxing => 'రిలాక్సింగ్';

  @override
  String get moodMysterious => 'రహస్యమైన';

  @override
  String get moodFunny => 'తమాషా';

  @override
  String get processing => 'ప్రాసెస్ చేస్తోంది...';

  @override
  String get save => 'సేవ్ చేయండి';

  @override
  String get update => 'నవీకరించు';

  @override
  String get add => 'జోడించు';

  @override
  String get close => 'మూసివేయి';

  @override
  String get send => 'పంపండి';

  @override
  String get share => 'షేర్ చేయండి';

  @override
  String get message => 'సందేశం';

  @override
  String get linkCopied => 'లింక్ క్లిప్‌బోర్డ్‌కి కాపీ చేయబడింది';

  @override
  String get edit => 'సవరించు';

  @override
  String get remove => 'తొలగించు';

  @override
  String get unknown => 'తెలియదు';

  @override
  String get status => 'స్థితి';

  @override
  String get reject => 'తిరస్కరించు';

  @override
  String get pay => 'చెల్లించండి';

  @override
  String get price => 'ధర';

  @override
  String get yes => 'అవును';

  @override
  String get no => 'నం';

  @override
  String get all => 'అన్నీ';

  @override
  String loginFailed(String error) {
    return 'లాగిన్ విఫలమైంది: $error';
  }

  @override
  String generalError(String message) {
    return 'సాధారణ లోపం: $message';
  }

  @override
  String get googleUser => 'Google వినియోగదారు';

  @override
  String get defaultBioReader => 'హలో, నేను కొత్త రీడర్‌ని!';

  @override
  String get defaultBioWriter => 'హలో, నేను కొత్త రచయితని!';

  @override
  String get fillAllFields => 'దయచేసి అన్ని ఫీల్డ్‌లను పూరించండి.';

  @override
  String get ageRestrictionError =>
      'ఈ యాప్‌ని ఉపయోగించడానికి మీకు కనీసం 13 ఏళ్లు ఉండాలి.';

  @override
  String get unknownError => 'లోపం సంభవించింది, దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get login => 'లాగిన్ చేయండి';

  @override
  String get signup => 'సైన్ అప్ చేయండి';

  @override
  String get email => 'ఇమెయిల్';

  @override
  String get invalidEmail => 'మీరు చెల్లని ఇమెయిల్ చిరునామాను నమోదు చేసారు.';

  @override
  String get username => 'వినియోగదారు పేరు';

  @override
  String get usernameHint => 'ఉదా: పుస్తకాల పురుగు';

  @override
  String get usernameLengthError => 'కనీసం 4 అక్షరాలు.';

  @override
  String get usernameSpaceError => 'ఖాళీలను కలిగి ఉండకూడదు.';

  @override
  String get password => 'పాస్వర్డ్';

  @override
  String get passwordLengthError => 'కనీసం 6 అక్షరాలు.';

  @override
  String get gender => 'లింగం';

  @override
  String get female => 'స్త్రీ';

  @override
  String get male => 'పురుషుడు';

  @override
  String get preferNotToSay => 'చెప్పకూడదని ఇష్టపడతారు';

  @override
  String get birthDate => 'పుట్టిన తేదీ';

  @override
  String get select => 'ఎంచుకోండి';

  @override
  String get or => 'లేదా';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'ఖాతా లేదా? సైన్ అప్ చేయండి';

  @override
  String get haveAccountLogin => 'ఇప్పటికే ఖాతా ఉందా? లాగిన్ చేయండి';

  @override
  String get oneLastStep => 'ఒక చివరి అడుగు! 🎉';

  @override
  String get completeInfoToContinue =>
      'కొనసాగించడానికి మీ సమాచారాన్ని పూర్తి చేయండి.';

  @override
  String get chooseUsername => 'వినియోగదారు పేరును ఎంచుకోండి';

  @override
  String get completeRegistration => 'పూర్తి నమోదు';

  @override
  String get loginNeededTitle => 'లాగిన్ అవసరం';

  @override
  String get loginNeededSubtitle =>
      'ఈ చర్యను అమలు చేయడానికి మీరు లాగిన్ అవ్వాలి.';

  @override
  String get signInWithGoogle => 'Googleతో సైన్ ఇన్ చేయండి';

  @override
  String get signInWithApple => 'Appleతో సైన్ ఇన్ చేయండి';

  @override
  String get otherLoginOptions => 'ఇతర లాగిన్ ఎంపికలు';

  @override
  String get writerPortal => 'రైటర్ పోర్టల్';

  @override
  String get continuingStories => 'కొనసాగుతోంది';

  @override
  String get completedStories => 'పూర్తయింది';

  @override
  String get saving => 'సేవ్ చేస్తోంది...';

  @override
  String get storyPublished => 'కథ ప్రచురించబడింది!';

  @override
  String get draftCreated => 'డ్రాఫ్ట్ సృష్టించబడింది!';

  @override
  String get writeNewStory => 'కొత్త కథ రాయండి';

  @override
  String get noCompletedStories => 'మీ వద్ద ఇంకా పూర్తి చేసిన కథనాలు ఏవీ లేవు.';

  @override
  String get noStoriesYet => 'మీ వద్ద ఇంకా కథనాలు ఏవీ లేవు.';

  @override
  String get untitled => 'UNTITLED';

  @override
  String get draft => 'డ్రాఫ్ట్';

  @override
  String get createNewStory => 'కొత్త కథనాన్ని సృష్టించండి';

  @override
  String get create => 'సృష్టించు';

  @override
  String get selectCover => 'కవర్ ఎంచుకోండి';

  @override
  String get storyTitleLabel => 'కథ శీర్షిక';

  @override
  String get categoriesLabel => 'వర్గాలు (1ని మాత్రమే ఎంచుకోండి)';

  @override
  String get selectCategory => 'వర్గాన్ని ఎంచుకోండి';

  @override
  String get selectCategorySingle => 'కేటగిరీని ఎంచుకోండి (1 మాత్రమే)';

  @override
  String get heroes => 'హీరోలు';

  @override
  String get addCharacterName => 'అక్షరం పేరును జోడించండి';

  @override
  String get targetAudience => 'టార్గెట్ ఆడియన్స్';

  @override
  String get adultLabel => 'పెద్దలు (18+)';

  @override
  String get descriptionIntro => 'వివరణ / పరిచయం';

  @override
  String get writeIntroWithAI => 'AIతో పరిచయాన్ని వ్రాయండి';

  @override
  String get summaryHint =>
      'పాఠకులను కట్టిపడేసే ఉపోద్ఘాతం లేదా సారాంశాన్ని వ్రాయండి...';

  @override
  String get addTagHint => 'ట్యాగ్‌ని జోడించండి (Enter నొక్కండి)';

  @override
  String get copyrights => 'కాపీరైట్‌లు';

  @override
  String get copyrightType => 'కాపీరైట్ రకం';

  @override
  String get allRightsReserved => 'సర్వ హక్కులు ప్రత్యేకించబడినవి';

  @override
  String get allRightsReservedDesc =>
      'ఈ పనిపై రచయితకు అన్ని హక్కులు ఉన్నాయి. అనుమతి లేకుండా దానిలోని ఏ భాగాన్ని పునరుత్పత్తి చేయరాదు.';

  @override
  String get publicDomain => 'పబ్లిక్ డొమైన్';

  @override
  String get publicDomainDesc =>
      'ఈ పని కాపీరైట్ పరిమితులు లేనిది. దీన్ని ఎవరైనా ఉపయోగించవచ్చు, సవరించవచ్చు మరియు పంపిణీ చేయవచ్చు.';

  @override
  String get creativeCommonsAttribution => 'క్రియేటివ్ కామన్స్ (అట్రిబ్యూషన్)';

  @override
  String get creativeCommonsAttributionDesc =>
      'ఇతరులు రచయితకు తగిన క్రెడిట్ ఇచ్చినంత వరకు ఈ పనిని భాగస్వామ్యం చేయవచ్చు మరియు స్వీకరించవచ్చు.';

  @override
  String get creativeCommonsNonCommercial =>
      'క్రియేటివ్ కామన్స్ (నాన్-కమర్షియల్)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'ఇతరులు క్రెడిట్‌తో వాణిజ్యేతర ప్రయోజనాల కోసం మాత్రమే ఈ పనిని భాగస్వామ్యం చేయవచ్చు మరియు స్వీకరించగలరు.';

  @override
  String get copyrightAccept =>
      'నేను కాపీరైట్ నియమాలను చదివాను మరియు నా కథ అసలైనదని నేను అంగీకరిస్తున్నాను.';

  @override
  String get aiRequirementWarning =>
      'దయచేసి AI కోసం శీర్షిక, వర్గం మరియు కనీసం ఒక అక్షరాన్ని నమోదు చేయండి.';

  @override
  String get aiGenerating => 'AI కథ పరిచయాన్ని రాస్తోంది... 🤖';

  @override
  String get introCreated => 'పరిచయం సృష్టించబడింది! ✨';

  @override
  String get aiNoResponse => 'AI స్పందించలేకపోయింది.';

  @override
  String get draftManagement => 'డ్రాఫ్ట్ మేనేజ్‌మెంట్';

  @override
  String get published => 'ప్రచురించబడింది';

  @override
  String get completed => 'పూర్తయింది';

  @override
  String get storyCompletedMsg =>
      'కథ పూర్తయినట్లుగా గుర్తు పెట్టబడుతుంది.\nఇది కథ పూర్తయిందని మరియు కొత్త అధ్యాయాలు రావని చూపిస్తుంది.\n\nకథనం \'పూర్తయింది\' ట్యాబ్‌కు తరలించబడుతుంది.';

  @override
  String get storyContinuingMsg =>
      'కథనం కొనసాగుతున్నట్లు గుర్తు పెట్టబడుతుంది మరియు \'కొనసాగుతోంది\' ట్యాబ్‌కు తరలించబడుతుంది.';

  @override
  String get completeStoryQuestion => 'పూర్తి కథనా?';

  @override
  String get continueStoryQuestion => 'కథను కొనసాగించాలా?';

  @override
  String get storyCompletedSuccess => 'కథ పూర్తయింది! 🎉';

  @override
  String get storyReactivated => 'కథ మళ్లీ యాక్టివేట్ చేయబడింది.';

  @override
  String get editStoryDetails => 'కథన వివరాలను సవరించండి';

  @override
  String get isStoryPaidQuestion => 'ఈ కథ చెల్లించబడుతుందా?';

  @override
  String get publishing => 'ప్రచురిస్తోంది...';

  @override
  String get storyPublishedSuccess => 'కథ ప్రచురించబడింది!';

  @override
  String get chapterUpdated => 'అధ్యాయం నవీకరించబడింది!';

  @override
  String get chapterAdded => 'అధ్యాయం జోడించబడింది';

  @override
  String get wordCountBonus => '🌟 1000+ పదాలు! పాయింట్లు సాధించారు.';

  @override
  String get chapterDeleted => 'అధ్యాయం తొలగించబడింది.';

  @override
  String get deleteStoryQuestion => 'కథను తొలగించాలా?';

  @override
  String get deleteStoryWarning =>
      'ఈ చర్య రద్దు చేయబడదు.\n\n- కథనం డేటాబేస్ నుండి తొలగించబడుతుంది.\n- అన్ని అధ్యాయాలు తొలగించబడతాయి.\n- ఇది పాఠకుల లైబ్రరీల నుండి తీసివేయబడుతుంది.\n\nమీరు ఖచ్చితంగా ఉన్నారా?';

  @override
  String get yesDelete => 'అవును, తొలగించు';

  @override
  String get generalStats => 'సాధారణ గణాంకాలు';

  @override
  String get totalWords => 'మొత్తం పదాలు';

  @override
  String get totalComments => 'మొత్తం వ్యాఖ్యలు';

  @override
  String get totalLikes => 'మొత్తం ఇష్టాలు';

  @override
  String get readDuration => 'చదివే వ్యవధి';

  @override
  String get chapterInteractionAnalysis => 'చాప్టర్ ఇంటరాక్షన్ అనాలిసిస్';

  @override
  String get mostRatedChapter => 'అత్యంత రేట్ చేయబడిన అధ్యాయం';

  @override
  String get mostCommentedChapter => 'ఎక్కువగా వ్యాఖ్యానించబడిన అధ్యాయం';

  @override
  String get scopeAnalysis => 'స్కోప్ విశ్లేషణ';

  @override
  String get longestChapter => 'పొడవైన అధ్యాయం';

  @override
  String get shortestChapter => 'చిన్న అధ్యాయం';

  @override
  String get noData => 'డేటా లేదు';

  @override
  String get noChaptersAdded => 'ఇంకా అధ్యాయాలు ఏవీ జోడించబడలేదు.';

  @override
  String get scheduled => 'షెడ్యూల్ చేయబడింది';

  @override
  String get publishToAddChapters =>
      'అధ్యాయాలను జోడించడానికి మొదట కథనాన్ని ప్రచురించండి.';

  @override
  String get writeNewChapter => 'కొత్త అధ్యాయాన్ని వ్రాయండి';

  @override
  String get untitledChapter => 'శీర్షికలేని అధ్యాయం';

  @override
  String get editorLoadError => 'ఎడిటర్ లోడ్ లోపం';

  @override
  String get chapterUpper => 'అధ్యాయం';

  @override
  String get aiWriterAssistant => '✨ AI రైటర్ అసిస్టెంట్';

  @override
  String get continueStory => 'కథను కొనసాగించు';

  @override
  String get aiContinueDesc =>
      'మునుపటి అధ్యాయాలను విశ్లేషిస్తుంది మరియు కొనసాగుతుంది.';

  @override
  String get createDraftScene => 'డ్రాఫ్ట్ / దృశ్యాన్ని సృష్టించండి';

  @override
  String get aiDraftDesc =>
      'అంశం మరియు పాత్రలను ఇవ్వండి, సన్నివేశాన్ని రూపొందించండి.';

  @override
  String get fixGrammar => 'గ్రామర్ & ఫ్లోను పరిష్కరించండి';

  @override
  String get aiFixDesc => 'ప్రస్తుత వచనాన్ని సవరిస్తుంది.';

  @override
  String get sceneCreator => 'దృశ్య సృష్టికర్త';

  @override
  String get sceneTopic => 'దృశ్య అంశం / ఈవెంట్';

  @override
  String get sceneTopicHint => 'ఉదా: అహ్మద్ పాత ఛాతీని కనుగొన్నాడు...';

  @override
  String get sceneCharacters => 'సన్నివేశంలో పాత్రలు';

  @override
  String get sceneCharactersHint => 'ఉదా: అహ్మద్, ఐస్...';

  @override
  String get aiReadingHistory => 'గత అధ్యాయాలను చదవడం మరియు కొనసాగడం... 📖';

  @override
  String get storyContinued => 'కథ కొనసాగింది! ✨';

  @override
  String get turkish => 'టర్కిష్';

  @override
  String get english => 'ఇంగ్లీష్';

  @override
  String get russian => 'రష్యన్';

  @override
  String get german => 'జర్మన్';

  @override
  String get french => 'ఫ్రెంచ్';

  @override
  String get spanish => 'స్పానిష్';

  @override
  String get italian => 'ఇటాలియన్';

  @override
  String get aiThinking => 'AI ఆలోచిస్తోంది... 🤖';

  @override
  String get added => 'చేర్చబడింది';

  @override
  String get aiResults => 'AI ఫలితాలు';

  @override
  String get publishingOptions => 'ప్రచురణ ఎంపికలు';

  @override
  String get publishNow => 'ఇప్పుడే ప్రచురించండి';

  @override
  String get publishNowDesc => 'అధ్యాయం వెంటనే కనిపిస్తుంది.';

  @override
  String get schedulePublish => 'షెడ్యూల్‌ను ప్రచురించండి';

  @override
  String get schedulePublishDesc =>
      'తేదీ మరియు సమయాన్ని ఎంచుకోవడానికి స్క్రోల్ చేయండి.';

  @override
  String get selectDate => 'తేదీని ఎంచుకోండి';

  @override
  String get deleteChapter => 'అధ్యాయాన్ని తొలగించండి';

  @override
  String get deleteChapterConfirm =>
      'మీరు ఖచ్చితంగా ఈ అధ్యాయాన్ని తొలగించాలనుకుంటున్నారా?';

  @override
  String get draftSaved => 'డ్రాఫ్ట్ సేవ్ చేయబడింది.';

  @override
  String get editChapter => 'అధ్యాయాన్ని సవరించండి';

  @override
  String get newChapter => 'కొత్త అధ్యాయం';

  @override
  String get chapterTitleLabel => 'అధ్యాయం శీర్షిక';

  @override
  String wordCount(int count) {
    return '$count పదాలు';
  }

  @override
  String get attention => 'శ్రద్ధ!';

  @override
  String get seederWarning =>
      'ఇది డేటాబేస్‌కు 50 మంది వినియోగదారులను మరియు వందలాది కథనాలను జోడిస్తుంది. కొనసాగించాలా?';

  @override
  String get seederSuccess => 'పరీక్ష డేటా విజయవంతంగా సృష్టించబడింది!';

  @override
  String get fixingData => 'డేటాను పరిష్కరిస్తోంది... దయచేసి వేచి ఉండండి.';

  @override
  String get dataFixed =>
      'డేటా విజయవంతంగా పరిష్కరించబడింది! మీరు ఇప్పుడు శోధించవచ్చు.';

  @override
  String get logoUpdated => 'లోగో నవీకరించబడింది!';

  @override
  String get logoReset => 'డిఫాల్ట్ లోగోకి రీసెట్ చేయండి.';

  @override
  String get paymentSuccess => 'చెల్లింపు విజయవంతమైంది.';

  @override
  String get requestRejected => 'అభ్యర్థన తిరస్కరించబడింది';

  @override
  String get userVerified =>
      'వినియోగదారు ధృవీకరించబడ్డారు! బ్లూ టిక్ ఇవ్వబడింది.';

  @override
  String get featuredLimitError =>
      'మీరు షోకేస్‌కు 5 పుస్తకాలను మాత్రమే జోడించగలరు.';

  @override
  String get addedToFeatured => 'షోకేస్‌కి పుస్తకం జోడించబడింది!';

  @override
  String get removedFromFeatured => 'షోకేస్ నుండి పుస్తకం తీసివేయబడింది!';

  @override
  String get addNewPackage => 'కొత్త ప్యాకేజీని జోడించండి';

  @override
  String get editPackage => 'ప్యాకేజీని సవరించండి';

  @override
  String get coinAmountHint => 'కాయిన్ మొత్తం (ఉదా: 100)';

  @override
  String get priceHint => 'ధర (TL) (ఉదా: 39.99)';

  @override
  String get deleteConfirmation => 'నిర్ధారణను తొలగించండి';

  @override
  String get packageDeleteWarning => 'ఈ ప్యాకేజీ స్టోర్ నుండి తీసివేయబడుతుంది.';

  @override
  String get adminPanel => 'అడ్మిన్ ప్యానెల్';

  @override
  String get dashboard => 'డాష్‌బోర్డ్';

  @override
  String get sales => 'అమ్మకాలు';

  @override
  String get payments => 'చెల్లింపులు';

  @override
  String get approvals => 'ఆమోదాలు';

  @override
  String get store => 'స్టోర్';

  @override
  String get showcase => 'ప్రదర్శన';

  @override
  String get settings => 'సెట్టింగులు';

  @override
  String get generalStatus => 'సాధారణ స్థితి';

  @override
  String get totalRevenue => 'మొత్తం ఆదాయం';

  @override
  String get totalExpense => 'మొత్తం ఖర్చు';

  @override
  String get netProfit => 'నికర లాభం';

  @override
  String get totalSales => 'మొత్తం అమ్మకాలు';

  @override
  String get paidRequests => 'చెల్లింపు అభ్యర్థనలు';

  @override
  String get databaseTools => 'డేటాబేస్ సాధనాలు';

  @override
  String get createTestData =>
      'పరీక్ష డేటాను సృష్టించండి (50 మంది వినియోగదారులు)';

  @override
  String get fixData =>
      'ఇప్పటికే ఉన్న డేటాను పరిష్కరించండి (కీవర్డ్‌లను జోడించండి)';

  @override
  String get searchNameOrEmail => 'పేరు లేదా ఇమెయిల్‌ని శోధించండి';

  @override
  String get noRecordFound => 'ఏ రికార్డు కనుగొనబడలేదు.';

  @override
  String get noRequests => 'అప్పీల్‌లు లేవు.';

  @override
  String get noPendingRequests => 'పెండింగ్ అప్పీల్స్ లేవు.';

  @override
  String get noEmail => 'ఇమెయిల్ లేదు';

  @override
  String get noPackagesAdd => 'ప్యాకేజీలు లేవు. జోడించు (+)';

  @override
  String get codexCoin => 'కోడెక్స్ కాయిన్';

  @override
  String get searchBookTitle => 'శోధన పుస్తకం శీర్షిక...';

  @override
  String get bookNotFound => 'పుస్తకం దొరకలేదు.';

  @override
  String showcaseNumber(int number) {
    return 'షోకేస్ నంబర్: $number';
  }

  @override
  String get addToShowcase => 'షోకేస్‌కి జోడించు';

  @override
  String get full5of5 => 'పూర్తి (5/5)';

  @override
  String get appearanceLogo => 'స్వరూపం & లోగో';

  @override
  String get currentLogo => 'ప్రస్తుత లోగో';

  @override
  String get uploadLogo => 'లోగోను అప్‌లోడ్ చేయండి';

  @override
  String get resetToDefault => 'డిఫాల్ట్‌కి రీసెట్ చేయండి';

  @override
  String logoSize(int size) {
    return 'లోగో పరిమాణం: ${size}px';
  }

  @override
  String get themeColors => 'థీమ్ రంగులు';

  @override
  String get primaryColor => 'ప్రాథమిక రంగు';

  @override
  String get backgroundColor => 'నేపథ్య రంగు';

  @override
  String get pickColor => 'రంగును ఎంచుకోండి';

  @override
  String get editorsChoice => 'ఎడిటర్ ఎంపిక';

  @override
  String get readNow => 'ఇప్పుడు చదవండి';

  @override
  String get storiesOfTheDay => 'ఆనాటి కథలు 📅';

  @override
  String get completedStoriesSection => 'పూర్తి చేసిన కథలు ✅';

  @override
  String get codexPicks => 'కోడెక్స్ పిక్స్ ✨';

  @override
  String get immersiveStories => 'లీనమయ్యే కథలు 😲';

  @override
  String get codexOriginals => 'కోడెక్స్ ఒరిజినల్స్';

  @override
  String get popularTrend => 'జనాదరణ పొందిన & ట్రెండింగ్';

  @override
  String get browseCategories => 'వర్గాలను బ్రౌజ్ చేయండి';

  @override
  String get homeTab => 'హోమ్';

  @override
  String get exploreTab => 'అన్వేషించండి';

  @override
  String get writeTab => 'వ్రాయండి';

  @override
  String get libraryTab => 'లైబ్రరీ';

  @override
  String get profileTab => 'ప్రొఫైల్';

  @override
  String get codexAiEnabled => 'కోడెక్స్ AI ప్రారంభించబడింది';

  @override
  String get aiRequirementTitle => '💡 సిస్టమ్ అవసరాలు';

  @override
  String get aiRequirementBody =>
      'కోడెక్స్ AI అనేది కథా పాత్రలతో నిజ-సమయ పరస్పర చర్యను అనుమతించే అధిక-పనితీరు గల మేధస్సు. ఉత్తమ అనుభవం కోసం, మేము ఈ క్రింది స్పెసిఫికేషన్‌లను సిఫార్సు చేస్తున్నాము:';

  @override
  String get aiWarningRisk =>
      '⚠️ హెచ్చరిక: అవసరాల కంటే తక్కువ పరికరాలు ఆలస్యం లేదా ఊహించని క్రాష్‌లను ఎదుర్కొంటాయి.';

  @override
  String get aiMinRam => '• కనిష్ట 4GB RAM (6GB+ సిఫార్సు చేయబడింది)';

  @override
  String get aiGpuRequired => '• OpenCL మద్దతుతో GPU';

  @override
  String get startAiChat => 'AI చాట్‌ని ప్రారంభించండి';

  @override
  String get writersOfWeek => 'వారపు రచయితలు';

  @override
  String get mostActive => 'అత్యంత యాక్టివ్';

  @override
  String get continueReading => 'చదవడం కొనసాగించండి';

  @override
  String get whereYouLeftOff => 'మీరు ఎక్కడ వదిలేశారు';

  @override
  String get noStories => 'ఇంకా కథలు లేవు.';

  @override
  String get writersFlow => 'రచయితల ప్రవాహం';

  @override
  String get storyDownloading => 'కథ డౌన్‌లోడ్ అవుతోంది...';

  @override
  String get downloadComplete => 'డౌన్‌లోడ్ పూర్తయింది!';

  @override
  String get deleteConfirmationTitle => 'తొలగించాలా?';

  @override
  String get deleteConfirmationBody =>
      'ఈ కథనం మీ పరికరం నుండి తొలగించబడుతుంది.';

  @override
  String get downloadsDeleted => 'డౌన్‌లోడ్‌లు తొలగించబడ్డాయి.';

  @override
  String get addedToLibrary => 'లైబ్రరీకి జోడించబడింది!';

  @override
  String get removedFromLibrary => 'లైబ్రరీ నుండి తీసివేయబడింది.';

  @override
  String get offlineWarning =>
      'ఇంటర్నెట్ లేదు మరియు కథనాన్ని డౌన్‌లోడ్ చేయలేదు.';

  @override
  String get offlineSelectChapter =>
      'ఆఫ్‌లైన్ మోడ్: దయచేసి ఒక అధ్యాయాన్ని ఎంచుకోండి.';

  @override
  String get noChapters => 'ఇంకా అధ్యాయాలు లేవు.';

  @override
  String get chapter => 'అధ్యాయం';

  @override
  String get chapters => 'అధ్యాయాలు';

  @override
  String get chapterNotDownloaded => 'ఈ అధ్యాయం డౌన్‌లోడ్ చేయబడలేదు!';

  @override
  String get lockedChapter => 'లాక్ చేయబడిన అధ్యాయం';

  @override
  String get lockedContentWarning =>
      'ఇది కోడెక్స్ ఒరిజినల్ కంటెంట్. చదవడానికి మీరు తప్పక అన్‌లాక్ చేయాలి.';

  @override
  String get unlock => 'అన్‌లాక్ చేయండి';

  @override
  String get unlockCost => 'ధర: 5 నాణేలు';

  @override
  String get chapterUnlockedEnjoy => 'చాప్టర్ అన్‌లాక్ చేయబడింది! ఆనందించండి.';

  @override
  String get insufficientCoins => 'సరిపోని నాణేలు';

  @override
  String get insufficientCoinsBody =>
      'మీ వద్ద తగినంత బ్యాలెన్స్ లేదు. దుకాణానికి వెళ్లాలా?';

  @override
  String get goToStore => 'స్టోర్‌కి వెళ్లండి';

  @override
  String get tipSent => 'చిట్కా పంపబడింది!';

  @override
  String get supportAuthor => 'మద్దతు రచయిత';

  @override
  String get supportAuthorBody =>
      'మీరు ఈ కథనాన్ని ఇష్టపడితే, రచయితకు మద్దతు ఇవ్వడానికి మీరు నాణేలను పంపవచ్చు.';

  @override
  String get likes => 'ఇష్టపడ్డారు';

  @override
  String get comments => 'వ్యాఖ్యలు';

  @override
  String get views => 'వీక్షణలు';

  @override
  String get readingTime => 'నిమి చదవండి';

  @override
  String get offlineMode => 'ఆఫ్‌లైన్ మోడ్';

  @override
  String get storyDownloadedOfflineMsg =>
      'ఈ కథనం డౌన్‌లోడ్ చేయబడింది. మీరు చదవడం ప్రారంభించవచ్చు.';

  @override
  String get deleteOfflineData => 'కథనాన్ని తొలగించండి (ఆఫ్‌లైన్ డేటా)';

  @override
  String get noInternetOrStoryNotFound => 'ఇంటర్నెట్ లేదా కథనం కనుగొనబడలేదు.';

  @override
  String get author => 'రచయిత';

  @override
  String get noSummary => 'సారాంశం లేదు.';

  @override
  String get summary => 'సారాంశం';

  @override
  String get characters => 'హీరోలు';

  @override
  String get adultWarning => 'పెద్దలు (18+)';

  @override
  String get general => 'జనరల్';

  @override
  String get copyrightUnknown => 'కాపీరైట్ తెలియదు';

  @override
  String get startReading => 'చదవడం ప్రారంభించండి';

  @override
  String get youMayAlsoLike => 'మీరు కూడా ఇష్టపడవచ్చు';

  @override
  String get cost5Coins => 'ధర: 5 నాణేలు';

  @override
  String get chapterUnlockedMsg => 'చాప్టర్ అన్‌లాక్ చేయబడింది! ఆనందించండి.';

  @override
  String get tipSentMsg => 'చిట్కా పంపబడింది!';

  @override
  String get downloadCompleteMsg => 'డౌన్‌లోడ్ పూర్తయింది!';

  @override
  String get insufficientBalance => 'సరిపోని బ్యాలెన్స్';

  @override
  String get tipSentSuccess => 'చిట్కా పంపబడింది! 🎉';

  @override
  String get chapterLockedTitle => 'చాప్టర్ లాక్ చేయబడింది';

  @override
  String get chapterLockedDesc =>
      'చదవడానికి మీరు ఈ కోడెక్స్ ఒరిజినల్ అధ్యాయాన్ని తప్పనిసరిగా అన్‌లాక్ చేయాలి.';

  @override
  String get unlockWith5Coins => '5 నాణేలతో అన్‌లాక్ చేయండి';

  @override
  String get addInlineComment => 'ఇన్లైన్ వ్యాఖ్యను జోడించండి';

  @override
  String get commentedText => 'వ్యాఖ్యానించిన వచనం:';

  @override
  String get yourComment => 'మీ వ్యాఖ్య:';

  @override
  String get writeYourOpinion => 'మీ అభిప్రాయం రాయండి...';

  @override
  String get saveComment => 'వ్యాఖ్యను సేవ్ చేయండి';

  @override
  String get inlineCommentSaved => 'ఇన్‌లైన్ వ్యాఖ్య సేవ్ చేయబడింది!';

  @override
  String get chapterComments => 'అధ్యాయం వ్యాఖ్యలు';

  @override
  String get inlineComments => 'ఇన్లైన్ వ్యాఖ్యలు';

  @override
  String get beFirstToComment => 'వ్యాఖ్యానించే మొదటి వ్యక్తి అవ్వండి!';

  @override
  String get noInlineComments =>
      'ఇంకా ఇన్‌లైన్ వ్యాఖ్యలు లేవు. ఒకదాన్ని జోడించడానికి వచనాన్ని ఎంచుకోండి!';

  @override
  String get writeChapterComment => 'మీ వ్యాఖ్య వ్రాయండి...';

  @override
  String get commentSent => 'వ్యాఖ్య పంపబడింది!';

  @override
  String get appearanceSettings => 'ప్రదర్శన సెట్టింగ్‌లు';

  @override
  String get theme => 'థీమ్';

  @override
  String get dayTheme => 'రోజు';

  @override
  String get sepiaTheme => 'సెపియా';

  @override
  String get nightTheme => 'రాత్రి';

  @override
  String get fontSize => 'ఫాంట్ పరిమాణం';

  @override
  String get fontType => 'ఫాంట్ రకం';

  @override
  String get defaultFont => 'డిఫాల్ట్';

  @override
  String get serifFont => 'సెరిఫ్';

  @override
  String get monospaceFont => 'మోనోస్పేస్';

  @override
  String get supportWriterTitle => 'సపోర్ట్ రైటర్ 🎁';

  @override
  String get supportWriterDesc =>
      'రచయితకు ధన్యవాదాలు తెలిపేందుకు నాణేలను పంపండి.';

  @override
  String get editProfile => 'ప్రొఫైల్‌ని సవరించండి';

  @override
  String get setProfilePic => 'ప్రొఫైల్ చిత్రాన్ని సెట్ చేయండి';

  @override
  String get setCoverPic => 'కవర్ చిత్రాన్ని సెట్ చేయండి';

  @override
  String get usernameError =>
      'వినియోగదారు పేరు తప్పనిసరిగా కనీసం 4 అక్షరాలు మరియు ఖాళీలు లేకుండా ఉండాలి.';

  @override
  String get basicInfo => 'ప్రాథమిక సమాచారం';

  @override
  String get displayName => 'NAMEని ప్రదర్శించు';

  @override
  String get usernameLabel => 'USERNAME';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'వివరాలు';

  @override
  String get location => 'స్థానం';

  @override
  String get birthDateLabel => 'పుట్టిన తేదీ (DD-MM-YYYY)';

  @override
  String get writingStyle => 'రచనా శైలి';

  @override
  String get website => 'వెబ్‌సైట్';

  @override
  String get favGenre => 'ఇష్టమైన జానర్';

  @override
  String get updateFullStory => 'పూర్తి కథనాన్ని నవీకరించండి';

  @override
  String get updated => 'నవీకరించబడింది!';

  @override
  String get writerWallet => 'రైటర్ వాలెట్ 💰';

  @override
  String get pleaseLogin => 'దయచేసి లాగిన్ చేయండి.';

  @override
  String get walletNotFound => 'వాలెట్ డేటా కనుగొనబడలేదు.';

  @override
  String get activateWallet => 'Walletని సక్రియం చేయండి';

  @override
  String get totalEarnings => 'మొత్తం ఆదాయాలు';

  @override
  String get earned => 'సంపాదించారు';

  @override
  String get commission => 'కమిషన్';

  @override
  String get net => 'నికర';

  @override
  String get withdrawMoney => 'డబ్బు ఉపసంహరించుకోండి';

  @override
  String get lastTransactions => 'చివరి లావాదేవీలు';

  @override
  String get noTransactions => 'ఇంకా లావాదేవీలు లేవు.';

  @override
  String get boughtChapter => 'ఒక అధ్యాయం కొన్నాడు';

  @override
  String get withdrawalRequest => 'ఉపసంహరణ అభ్యర్థన';

  @override
  String withdrawableAmount(double amount) {
    return 'ఉపసంహరించుకోవచ్చు: $amount ₺';
  }

  @override
  String get fullName => 'పూర్తి పేరు';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'మొత్తం (TL)';

  @override
  String get submitRequest => 'అభ్యర్థనను సమర్పించండి';

  @override
  String get requestReceived => 'ఉపసంహరణ అభ్యర్థన స్వీకరించబడింది!';

  @override
  String get newFollower => 'కొత్త అనుచరుడు 🎉';

  @override
  String get startedFollowingYou => 'మిమ్మల్ని అనుసరించడం ప్రారంభించింది!';

  @override
  String get unfollow => 'అనుసరించవద్దు';

  @override
  String get follow => 'అనుసరించండి';

  @override
  String get weeklyRank => 'వీక్లీ ర్యాంక్';

  @override
  String youAreRanked(int rank) {
    return 'మీరు #$rank ర్యాంక్ పొందారు';
  }

  @override
  String get readingStats => 'గణాంకాలను చదవడం';

  @override
  String get words => 'పదాలు';

  @override
  String get books => 'పుస్తకాలు';

  @override
  String get points => 'పాయింట్లు';

  @override
  String get streak => 'స్ట్రీక్';

  @override
  String get badgeCollection => 'బ్యాడ్జ్ సేకరణ';

  @override
  String get favGenres => 'ఇష్టమైన జెనర్‌లు';

  @override
  String get viewTable => 'పట్టికను వీక్షించండి';

  @override
  String get stories => 'కథలు';

  @override
  String get boards => 'బోర్డులు';

  @override
  String get achievements => 'విజయాలు';

  @override
  String get about => 'గురించి';

  @override
  String get addNewPhoto => 'కొత్త ఫోటోను జోడించండి';

  @override
  String get uploading => 'అప్‌లోడ్ చేస్తోంది...';

  @override
  String get boardEmpty => 'బోర్డు ఖాళీ';

  @override
  String get sharePhoto => 'ఫోటోను భాగస్వామ్యం చేయండి';

  @override
  String get writeDescription => 'వివరణ రాయండి...';

  @override
  String get fastUploadStarted => 'వేగవంతమైన అప్‌లోడ్ ప్రారంభమైంది...';

  @override
  String get success => 'విజయం!';

  @override
  String get deletePhotoWarning =>
      'ఈ ఫోటో మీ బోర్డు నుండి శాశ్వతంగా తొలగించబడుతుంది.';

  @override
  String get photoDeleted => 'ఫోటో తొలగించబడింది.';

  @override
  String get wordHunter => 'వర్డ్ హంటర్';

  @override
  String get chapterBeast => 'చాప్టర్ బీస్ట్';

  @override
  String get masterWriter => 'మాస్టర్ రైటర్';

  @override
  String get wordWizard => 'పద విజార్డ్';

  @override
  String get commentator => 'వ్యాఖ్యాత';

  @override
  String get critic => 'విమర్శకుడు';

  @override
  String get phenomenon => 'దృగ్విషయం';

  @override
  String get explorer => 'అన్వేషకుడు';

  @override
  String get streakCatcher => 'స్ట్రీక్ క్యాచర్';

  @override
  String get librarian => 'లైబ్రేరియన్';

  @override
  String noStoriesInCat(String category) {
    return '\'$category\'లో కథనాలు లేవు.';
  }

  @override
  String get messages => 'సందేశాలు';

  @override
  String get noMessagesYet => 'ఇంకా సందేశాలు లేవు.';

  @override
  String get searchUser => 'వినియోగదారుని శోధించండి...';

  @override
  String get userNotFound => 'వినియోగదారు కనుగొనబడలేదు';

  @override
  String get noChatHistory => 'చరిత్ర లేదు. హలో చెప్పండి! 👋';

  @override
  String get photoMessage => '📷 ఫోటో';

  @override
  String get writeMessage => 'సందేశాన్ని వ్రాయండి...';

  @override
  String get rooms => 'గదులు';

  @override
  String get pinnedMessages => 'పిన్ చేసిన సందేశాలు';

  @override
  String slowModeHint(int count) {
    return 'స్లో మోడ్ యాక్టివ్ (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return '$roomNameలో సందేశం...';
  }

  @override
  String get searchMessagesHint => 'సందేశాలలో వెతకండి...';

  @override
  String get channelType => 'ఛానెల్ రకం';

  @override
  String get generalChannel => 'జనరల్ (అందరూ పోస్ట్ చేయవచ్చు)';

  @override
  String get announcementChannel => 'ప్రకటన ఛానెల్';

  @override
  String get onlyAdminsCanPost => 'నిర్వాహకులు మాత్రమే పోస్ట్ చేయగలరు.';

  @override
  String get channelName => 'ఛానెల్ పేరు';

  @override
  String get readingBuddy => 'రీడింగ్ బడ్డీ';

  @override
  String get matchModeClosed => 'మ్యాచ్ మోడ్ మూసివేయబడింది';

  @override
  String get matchModeDesc =>
      'మీలాగే పుస్తకాలు చదివే వ్యక్తులను కలవడానికి మ్యాచ్ సిస్టమ్‌ను ప్రారంభించండి.\n\nమీ ఫోటోలు మరియు ఆసక్తులు మీ కార్డ్‌గా పని చేస్తాయి.';

  @override
  String get startMatching => 'సరిపోలిక ప్రారంభించండి';

  @override
  String get whoAreYouLookingFor => 'మీరు ఎవరి కోసం చూస్తున్నారు?';

  @override
  String get everyone => 'అందరూ';

  @override
  String get matchFound => '🔥 మ్యాచ్ కనుగొనబడింది!';

  @override
  String matchedWith(String name) {
    return 'మీరు $nameతో సరిపోలారు!';
  }

  @override
  String get startChattingDesc =>
      'మీరు సందేశాల స్క్రీన్‌లో చాటింగ్ ప్రారంభించవచ్చు.';

  @override
  String get keepSwiping => 'స్వైప్ చేస్తూ ఉండండి';

  @override
  String get writeMessageBtn => 'సందేశాన్ని వ్రాయండి';

  @override
  String get noOneLeft => 'ప్రస్తుతానికి మ్యాచ్‌లు లేవు.';

  @override
  String noOneInCat(String category) {
    return '$categoryలో ఎవరూ కనుగొనబడలేదు.';
  }

  @override
  String get resetHistoryRetry =>
      'చరిత్రను రీసెట్ చేయండి & మళ్లీ ప్రయత్నించండి';

  @override
  String get sameBookReason => 'ఒకే పుస్తకాన్ని చదవడం 📖';

  @override
  String get commonInterestsReason => 'ఉమ్మడి ఆసక్తులు 🎭';

  @override
  String get discoverNewReason => 'కొత్త వారిని కనుగొనండి 👋';

  @override
  String get myLibrary => 'నా లైబ్రరీ';

  @override
  String get downloads => 'డౌన్‌లోడ్‌లు';

  @override
  String get libraryEmpty =>
      'లైబ్రరీ ఖాళీగా ఉంది.\nఅన్వేషణ నుండి కథనాలను జోడించండి!';

  @override
  String get downloadsEmpty =>
      'డౌన్‌లోడ్‌లు లేవు.\nమీరు కథ వివరాల నుండి డౌన్‌లోడ్ చేసుకోవచ్చు.';

  @override
  String get deletingAllNotifications =>
      'అన్ని నోటిఫికేషన్‌లను తొలగిస్తోంది...';

  @override
  String get noNotificationsToDelete => 'తొలగించడానికి నోటిఫికేషన్‌లు లేవు.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count నోటిఫికేషన్‌లు తొలగించబడ్డాయి.';
  }

  @override
  String deleteError(String error) {
    return 'తొలగించడంలో లోపం: $error';
  }

  @override
  String get notifications => 'నోటిఫికేషన్‌లు';

  @override
  String get deleteAllConfirm => 'అన్నింటినీ తొలగించండి';

  @override
  String get deleteAllWarning =>
      'అన్ని నోటిఫికేషన్‌లు తొలగించబడతాయి. మీరు ఖచ్చితంగా ఉన్నారా?';

  @override
  String get profileInfoMissing =>
      'ప్రొఫైల్ సమాచారం లేదు. నోటిఫికేషన్ నమోదు లోపం.';

  @override
  String get noNotifications => 'ఇంకా నోటిఫికేషన్‌లు లేవు.';

  @override
  String get newChapterPrefix => 'కొత్త అధ్యాయం:';

  @override
  String get newInlineCommentTitle => 'కొత్త ఇన్‌లైన్ వ్యాఖ్య 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name మీ ఎంపికపై వ్యాఖ్యానించారు.';
  }

  @override
  String get deleteAccountWarning =>
      'మీరు 30 రోజులలోపు లాగిన్ అయితే, మీరు మీ ఖాతాను పునరుద్ధరించవచ్చు.\n30 రోజుల తర్వాత, మొత్తం డేటా శాశ్వతంగా తొలగించబడుతుంది.';

  @override
  String get continueBtn => 'కొనసాగించు';

  @override
  String get securityCheck => 'భద్రతా తనిఖీ';

  @override
  String get enterPasswordConfirm =>
      'దయచేసి నిర్ధారించడానికి పాస్‌వర్డ్‌ని నమోదు చేయండి.';

  @override
  String get verificationRequest => 'వెరిఫికేషన్ అభ్యర్థన';

  @override
  String get verificationRequestDesc =>
      'మీరు మీ ఖాతా అసలైనదని మరియు గుర్తించదగినదని నిర్ధారిస్తున్నారా?\n\nఅడ్మిన్ ప్యానెల్‌లో అభ్యర్థన సృష్టించబడుతుంది.';

  @override
  String get submitApplication => 'దరఖాస్తును సమర్పించండి';

  @override
  String get applicationSent => 'అప్లికేషన్ విజయవంతంగా పంపబడింది!';

  @override
  String get verifiedAccount => 'ధృవీకరించబడిన ఖాతా';

  @override
  String get applicationUnderReview => 'అప్లికేషన్ సమీక్షలో ఉంది';

  @override
  String get requestVerification => 'వెరిఫికేషన్‌ను అభ్యర్థించండి';

  @override
  String get account => 'ఖాతా';

  @override
  String get logout => 'లాగ్ అవుట్';

  @override
  String get codexStore => 'కోడెక్స్ స్టోర్ 💎';

  @override
  String get webPaymentNotSupported => 'వెబ్ చెల్లింపుకు మద్దతు లేదు';

  @override
  String get useMobileForCoins =>
      'దయచేసి నాణేలను కొనుగోలు చేయడానికి లేదా ప్రకటనలను చూడటానికి మా మొబైల్ యాప్‌ని ఉపయోగించండి.';

  @override
  String get paymentFailed => 'చెల్లింపు విఫలమైంది.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'విజయం! $amount నాణేలు లోడ్ చేయబడ్డాయి.';
  }

  @override
  String get freeCoin => 'ఉచిత నాణెం';

  @override
  String get watchAdEarnCoin => 'ప్రకటన చూడండి, 1 కాయిన్ సంపాదించండి!';

  @override
  String get watch => 'చూడండి';

  @override
  String get googlePlayPackages => 'Google Play ప్యాకేజీలు';

  @override
  String get appStorePackages => 'యాప్ స్టోర్ ప్యాకేజీలు';

  @override
  String get productNotFound => 'ఉత్పత్తి కనుగొనబడలేదు.';

  @override
  String get storeConnectionFailed => 'స్టోర్ కనెక్షన్ విఫలమైంది.';

  @override
  String get leaderboard => 'లీడర్‌బోర్డ్ 🏆';

  @override
  String get metricWord => 'మాట';

  @override
  String get metricRating => 'రేటింగ్';

  @override
  String get metricFollower => 'అనుచరుడు';

  @override
  String shareImageText(String url) {
    return 'కోడెక్స్ యాప్‌లో దీన్ని తనిఖీ చేయండి: $url';
  }

  @override
  String get ended => 'ముగిసింది';

  @override
  String get continueReadingBtn => 'చదవడం కొనసాగించు';

  @override
  String get newMatchGreeting => 'ఇది ఒక మ్యాచ్! హలో చెప్పండి 👋';

  @override
  String get ongoing => 'కొనసాగుతున్నది';

  @override
  String get newStory => 'కొత్త కథ';

  @override
  String get categorySelectLabel => 'వర్గం ఎంపిక';

  @override
  String get youngAdult => 'యంగ్ అడల్ట్';

  @override
  String get newAdult => 'కొత్త పెద్దలు';

  @override
  String get adult => 'పెద్దలు';

  @override
  String get createStoryTitle => 'కథను సృష్టించండి';

  @override
  String get createButton => 'సృష్టించు';

  @override
  String get coverSelect => 'కవర్ ఎంచుకోండి';

  @override
  String get pickCategory => 'వర్గాన్ని ఎంచుకోండి';

  @override
  String get addCharacterLabel => 'అక్షరాన్ని జోడించండి';

  @override
  String get targetAudienceLabel => 'టార్గెట్ ఆడియన్స్';

  @override
  String get descriptionIntroLabel => 'పరిచయం / వివరణ';

  @override
  String get aiIntroButton => 'AIతో పరిచయాన్ని వ్రాయండి';

  @override
  String get introHint => 'మీ కథను క్లుప్తంగా పరిచయం చేయండి...';

  @override
  String get addTagLabel => 'ట్యాగ్ జోడించండి';

  @override
  String get copyrightsLabel => 'కాపీరైట్‌లు';

  @override
  String get copyrightTypeLabel => 'కాపీరైట్ రకం';

  @override
  String get copyrightAcceptLabel =>
      'నేను కాపీరైట్‌లు మరియు నియమాలను అంగీకరిస్తున్నాను.';

  @override
  String get searchHint => 'పుస్తకం, అంశం లేదా ట్యాగ్‌ని శోధించండి...';

  @override
  String categorySearchHint(String categoryName) {
    return '$categoryNameలో శోధించండి...';
  }

  @override
  String get works => 'పని చేస్తుంది';

  @override
  String get woman => 'స్త్రీ';

  @override
  String get man => 'మనిషి';

  @override
  String get startChatting => 'చాటింగ్ ప్రారంభించండి';

  @override
  String get matchScreenTitle => 'మ్యాచ్ స్క్రీన్';

  @override
  String get filter => 'ఫిల్టర్ చేయండి';

  @override
  String get noMatchesLeft => 'మ్యాచ్‌లు లేవు';

  @override
  String noMatchesFilter(String gender) {
    return '$genderలో సరిపోలికలు లేవు';
  }

  @override
  String get resetHistory => 'చరిత్రను రీసెట్ చేయండి';

  @override
  String get notSpecified => 'పేర్కొనబడలేదు';

  @override
  String get catAction => 'చర్య';

  @override
  String get catSciFi => 'సైన్స్ ఫిక్షన్';

  @override
  String get catDystopia => 'డిస్టోపియన్';

  @override
  String get catFantasy => 'ఫాంటసీ';

  @override
  String get catTeen => 'టీన్ ఫిక్షన్';

  @override
  String get catChickLit => 'చిక్‌లిట్';

  @override
  String get catThriller => 'థ్రిల్లర్';

  @override
  String get catMystery => 'మిస్టరీ';

  @override
  String get catHorror => 'భయానక';

  @override
  String get catWerewolf => 'తోడేలు';

  @override
  String get catNonFiction => 'నాన్-ఫిక్షన్';

  @override
  String get catHumor => 'హాస్యం';

  @override
  String get catParanormal => 'పారానార్మల్';

  @override
  String get catRomance => 'శృంగారం';

  @override
  String get catSpiritual => 'ఆధ్యాత్మికం';

  @override
  String get catPoetry => 'కవిత్వం';

  @override
  String get catHistorical => 'హిస్టారికల్ ఫిక్షన్';

  @override
  String get catVampire => 'వాంపైర్';

  @override
  String get catLiterary => 'సాహిత్య కల్పన';

  @override
  String get catFanfic => 'ఫ్యాన్ఫిక్';

  @override
  String get catDrama => 'నాటకం';

  @override
  String get catFuturistic => 'ఫ్యూచరిస్టిక్';

  @override
  String get catClassics => 'క్లాసిక్స్';

  @override
  String get catBiography => 'జీవిత చరిత్ర';

  @override
  String get catPhilosophy => 'తత్వశాస్త్రం';

  @override
  String get catNovella => 'నవల';

  @override
  String get cantStopReading => 'చదవడం ఆపలేరు';

  @override
  String get home => 'హోమ్';

  @override
  String get explore => 'అన్వేషించండి';

  @override
  String get write => 'వ్రాయండి';

  @override
  String get library => 'లైబ్రరీ';

  @override
  String get profile => 'ప్రొఫైల్';

  @override
  String get writersOfTheWeek => 'వారపు రచయితలు';

  @override
  String get downloaded => 'డౌన్‌లోడ్ చేయబడింది';

  @override
  String get emptyLibrary =>
      'లైబ్రరీ ఖాళీగా ఉంది. అన్వేషించండి నుండి కొత్త కథనాలను జోడించండి.';

  @override
  String get emptyDownloads => 'ఇంకా కథనాలు ఏవీ డౌన్‌లోడ్ చేయబడలేదు.';

  @override
  String get sendTip => 'చిట్కా పంపండి';

  @override
  String get profileTitle => 'ప్రొఫైల్';

  @override
  String get followers => 'అనుచరులు';

  @override
  String get following => 'అనుసరిస్తోంది';

  @override
  String get readingLists => 'సేకరణలు';

  @override
  String get aboutMe => 'నా గురించి';

  @override
  String get joined => 'చేరారు';

  @override
  String get logOut => 'లాగ్ అవుట్';

  @override
  String get deleteAccount => 'ఖాతాను తొలగించండి';

  @override
  String get noWorksYet => 'ఇంకా పనులు ఏవీ భాగస్వామ్యం చేయబడలేదు.';

  @override
  String get noReadingLists => 'ఇంకా పఠన జాబితాలు సృష్టించబడలేదు.';

  @override
  String get editProfileTitle => 'ప్రొఫైల్‌ని సవరించండి';

  @override
  String get changeProfilePhoto => 'ప్రొఫైల్ ఫోటోను మార్చండి';

  @override
  String get changeCoverPhoto => 'ముఖచిత్రాన్ని మార్చండి';

  @override
  String get enterUsername => 'వినియోగదారు పేరును నమోదు చేయండి';

  @override
  String get bioHint => 'మిమ్మల్ని మీరు క్లుప్తంగా వివరించండి...';

  @override
  String get websiteHint => 'వెబ్‌సైట్ లేదా సోషల్ మీడియా లింక్';

  @override
  String get locationHint => 'నగరం, దేశం';

  @override
  String get saveChanges => 'మార్పులను సేవ్ చేయండి';

  @override
  String get profileUpdated => 'ప్రొఫైల్ విజయవంతంగా నవీకరించబడింది!';

  @override
  String get uploadingImage => 'చిత్రాన్ని అప్‌లోడ్ చేస్తోంది...';

  @override
  String get imageUploadError => 'చిత్రాన్ని అప్‌లోడ్ చేయడంలో లోపం.';

  @override
  String get enterValidUrl => 'దయచేసి చెల్లుబాటు అయ్యే URLని నమోదు చేయండి.';

  @override
  String get createdBoards => 'బోర్డులను రూపొందించారు';

  @override
  String get earnedBadges => 'సంపాదించిన బ్యాడ్జీలు';

  @override
  String get totalPoints => 'మొత్తం పాయింట్లు';

  @override
  String get userBio => 'వినియోగదారు బయో';

  @override
  String get noBadgesYet => 'ఇంకా బ్యాడ్జ్‌లు ఏవీ సంపాదించలేదు.';

  @override
  String get supportButton => 'మద్దతు';

  @override
  String get sendGift => 'బహుమతి పంపండి';

  @override
  String get gift => 'బహుమతి';

  @override
  String get supportConfirmTitle => 'మద్దతు రచయిత';

  @override
  String get supportConfirmMsg =>
      'మీరు ఈ కథనానికి మద్దతు ఇవ్వడానికి నాణేలను పంపాలనుకుంటున్నారా?';

  @override
  String get giftSentThanks => 'మీ మద్దతుకు ధన్యవాదాలు! 🎁';

  @override
  String get onlineStatus => 'ఆన్‌లైన్';

  @override
  String get offlineStatus => 'ఆఫ్‌లైన్';

  @override
  String get typingStatus => 'టైప్ చేస్తోంది...';

  @override
  String lastSeen(String time) {
    return 'చివరిగా చూసినది: $time';
  }

  @override
  String get typeSomething => 'ఏదైనా టైప్ చేయండి...';

  @override
  String get deleteChatTitle => 'చాట్‌ని తొలగించండి';

  @override
  String get deleteChatConfirm =>
      'ఈ చాట్ శాశ్వతంగా తొలగించబడుతుంది. మీరు ఖచ్చితంగా ఉన్నారా?';

  @override
  String get blockUserTitle => 'వినియోగదారుని బ్లాక్ చేయండి';

  @override
  String get blockUserConfirm =>
      'మీరు ఖచ్చితంగా ఈ వినియోగదారుని బ్లాక్ చేయాలనుకుంటున్నారా?';

  @override
  String get muteNotifications => 'నోటిఫికేషన్‌లను మ్యూట్ చేయండి';

  @override
  String get unmuteNotifications => 'నోటిఫికేషన్‌లను అన్‌మ్యూట్ చేయండి';

  @override
  String get yesterday => 'నిన్న';

  @override
  String get audioMessage => 'ఆడియో సందేశం';

  @override
  String get videoMessage => 'వీడియో';

  @override
  String get fileMessage => 'ఫైల్';

  @override
  String get markAllRead => 'అన్నింటినీ చదివినట్లుగా గుర్తించండి';

  @override
  String get clearAll => 'అన్నీ క్లియర్ చేయండి';

  @override
  String get notificationSettings => 'నోటిఫికేషన్ సెట్టింగ్‌లు';

  @override
  String newFollowerNotif(String name) {
    return '$name మిమ్మల్ని అనుసరించడం ప్రారంభించారు.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name మీ కథనాన్ని ఇష్టపడ్డారు: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name మీ కథనంపై వ్యాఖ్యానించారు.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'కొత్త అధ్యాయం';
  }

  @override
  String get systemMessage => 'సిస్టమ్ సందేశం';

  @override
  String get earlier => 'అంతకుముందు';

  @override
  String get newNotif => 'కొత్తది';

  @override
  String get monthlyRank => 'నెలవారీ ర్యాంక్';

  @override
  String get allTimeRank => 'ఆల్ టైమ్';

  @override
  String get topWriters => 'అగ్ర రచయితలు';

  @override
  String get topReaders => 'అగ్ర పాఠకులు';

  @override
  String get rankColumn => 'ర్యాంక్';

  @override
  String get scoreColumn => 'స్కోర్';

  @override
  String get userColumn => 'వినియోగదారు';

  @override
  String get retention => 'ధారణ';

  @override
  String get audience => 'ప్రేక్షకులు';

  @override
  String get avgReadingTime => 'సగటు చదివే సమయం';

  @override
  String get readerRetention => 'రీడర్ నిలుపుదల';

  @override
  String get ageGroups => 'వయస్సు సమూహాలు';

  @override
  String get dailyReadsTitle => 'రోజువారీ పఠనాలు (గత 14 రోజులు)';

  @override
  String get noDailyData => 'ఇంకా రోజువారీ డేటా లేదు.';

  @override
  String get dailyDataDesc =>
      'చదవడం ప్రారంభించినప్పుడు మీరు ఇక్కడ తేదీ-ఆధారిత గ్రాఫ్‌ని చూస్తారు.';

  @override
  String get noReadingData => 'ఇంకా రీడింగ్ డేటా లేదు.';

  @override
  String get readingDataDesc =>
      'పాఠకులు అధ్యాయాలను చదివినప్పుడు గ్రాఫ్ కనిపిస్తుంది.';

  @override
  String get realReadingStats => 'అధ్యాయం వారీగా నిజమైన పఠన గణాంకాలు';

  @override
  String get noAudienceData => 'తగినంత ప్రేక్షకుల డేటా లేదు.';

  @override
  String get audienceDataDesc =>
      'ప్రేక్షకులు పెరుగుతున్న కొద్దీ డేటా కనిపిస్తుంది.';

  @override
  String get writerSubscription => 'రచయిత సభ్యత్వం';

  @override
  String get subscribe => 'SUBSCRIBE చేయండి';

  @override
  String get subscribed => 'సభ్యత్వం పొందారు';

  @override
  String subscriptionInfo(int amount) {
    return 'చందా: $amount నాణేలు / నెల';
  }

  @override
  String get subscribeConfirm => 'మీరు సభ్యత్వం పొందాలనుకుంటున్నారా?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'నెలవారీ సభ్యత్వాన్ని పొందడం ద్వారా రచయిత $nameకి మద్దతు ఇవ్వండి.\n\nధర: $name నాణేలు';
  }

  @override
  String get insufficientCoinsSub => 'సరిపోని బ్యాలెన్స్. దుకాణానికి వెళ్లాలా?';

  @override
  String get subscriptionSuccess => 'విజయవంతంగా సభ్యత్వం పొందారు!';

  @override
  String get subscriptionRevenue => 'ఆదాయ ప్రయోజనం నుండి ప్రయోజనం';

  @override
  String get shareQuote => 'షేర్ కోట్';

  @override
  String get shareAsImage => 'చిత్రంగా భాగస్వామ్యం చేయండి';

  @override
  String get shareOnInstagram => 'షేర్ చేయండి';

  @override
  String quoteFromStory(String storyTitle) {
    return '$storyTitle నుండి కోట్...';
  }

  @override
  String get codexOriginal => 'కోడెక్స్ ఒరిజినల్';

  @override
  String get subscriptionApply => 'చందాదారు రచయిత అప్లికేషన్';

  @override
  String get subscriptionActive => 'సబ్‌స్క్రిప్షన్ యాక్టివ్';

  @override
  String get subscriptionPending =>
      'సబ్‌స్క్రిప్షన్ అప్లికేషన్ పెండింగ్‌లో ఉంది';

  @override
  String get subscriptionDialogTitle => 'సబ్‌స్క్రిప్షన్ అప్లికేషన్';

  @override
  String get subscriptionRequirementMsg =>
      'ఆదాయాన్ని సంపాదించడానికి మరియు సభ్యత్వాలను తెరవడానికి, మీరు తప్పక కలుసుకోవాలి:';

  @override
  String get subscriptionRequirement1 => 'కనీసం 1 పుస్తకాన్ని ప్రచురించండి';

  @override
  String get subscriptionRequirement2 => 'మొత్తం 10,000 రీడ్‌లు';

  @override
  String get verificationRequirement3 => '1,000 మంది అనుచరులు';

  @override
  String get verificationRequirementMsg =>
      'ధృవీకరించబడిన బ్యాడ్జ్ (బ్లూ టిక్) కోసం, మీరు తప్పక కలుసుకోవాలి:';

  @override
  String get verificationApply => 'ఖాతా ధృవీకరణ అప్లికేషన్';

  @override
  String get verificationPending => 'ధృవీకరణ దరఖాస్తు పెండింగ్‌లో ఉంది';

  @override
  String get verificationActive => 'ధృవీకరించబడిన ఖాతా';

  @override
  String get sendApplication => 'దరఖాస్తును సమర్పించండి';

  @override
  String get cleanupFeatured => 'చెల్లని ఎంట్రీలను క్లీనప్ చేయండి';

  @override
  String cleanupFeaturedSuccess(int count) {
    return '$count చెల్లని ఎంట్రీలు శుభ్రం చేయబడ్డాయి.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return '$nameకి సభ్యత్వం పొందండి!';
  }

  @override
  String get subscribeBenefit =>
      'ప్రత్యేకమైన కంటెంట్‌ను యాక్సెస్ చేయండి మరియు మీ రచయితకు మద్దతు ఇవ్వండి.';

  @override
  String get startSubscription => 'సభ్యత్వాన్ని ప్రారంభించండి';

  @override
  String get searchPlaceholder => 'పుస్తకం లేదా రచయితను శోధించండి...';

  @override
  String get noResultsFound => 'ఫలితాలు ఏవీ కనుగొనబడలేదు';

  @override
  String get offlineSyncError => 'ఆఫ్‌లైన్ డేటా సమకాలీకరణ విఫలమైంది.';

  @override
  String get minWithdrawLimit => 'కనిష్ట ఉపసంహరణ పరిమితి';

  @override
  String get minWithdrawLimitShort => 'కనిష్ట ఉపసంహరించుకోండి';

  @override
  String get insufficientLimit => 'సరిపోని పరిమితి';

  @override
  String get giftAndSales => 'బహుమతులు & చాప్టర్ అమ్మకాలు';

  @override
  String get subscriptionEarnings => 'చందా ఆదాయాలు';

  @override
  String get grossEarnings => 'స్థూల ఆదాయాలు:';

  @override
  String get deductionRate => 'తగ్గింపు రేటు:';

  @override
  String get netEarnings => 'నికర ఆదాయాలు:';

  @override
  String get subscriptionIncome => 'చందా ఆదాయం';

  @override
  String get chapterSaleIncome => 'అధ్యాయం అమ్మకం ఆదాయం';

  @override
  String get unknownReader => 'తెలియని రీడర్';

  @override
  String get globalPaymentInfo => 'స్విఫ్ట్ / Payoneer / Wallet ID';

  @override
  String get sponsoredAd => 'ప్రాయోజిత ప్రకటన';

  @override
  String get adDescription => 'ప్రీమియం పొందడం ద్వారా ప్రకటనలను తీసివేయండి!';

  @override
  String get lookNow => 'ఇప్పుడు తనిఖీ చేయండి';

  @override
  String crossedPathMsg(String roadName) {
    return 'మీరు $roadName వద్ద మార్గాలు దాటారు';
  }

  @override
  String get reportUser => 'వినియోగదారుని నివేదించండి';

  @override
  String get reportReasonDesc => 'దయచేసి మీ కారణాన్ని తెలియజేయండి:';

  @override
  String get reason => 'కారణం...';

  @override
  String get userUnblocked => 'వినియోగదారు అన్‌బ్లాక్ చేయబడ్డారు.';

  @override
  String get youBlockedThisUser =>
      'మీరు ఈ వినియోగదారుని బ్లాక్ చేసారు. సందేశాన్ని పంపలేరు.';

  @override
  String get editMessage => 'సవరించు';

  @override
  String get deleteMessage => 'సందేశాన్ని తొలగించండి';

  @override
  String get replyMessage => 'ప్రత్యుత్తరం ఇవ్వండి';

  @override
  String get messageDeleted => 'ఈ సందేశం తొలగించబడింది';

  @override
  String get messageEdited => '(సవరించబడింది)';

  @override
  String get you => 'మీరు';

  @override
  String get privacyPolicyTitle => 'గోప్యతా విధానం';

  @override
  String get termsOfUseTitle => 'ఉపయోగ నిబంధనలు';

  @override
  String get privacyPolicyContent =>
      'గోప్యతా విధానం & డేటా రక్షణ\nచివరిగా నవీకరించబడింది: డిసెంబర్ 27, 2025\n\n1. పరిచయం\nకోడెక్స్ (\"అప్లికేషన్\", \"మేము\"), మా వినియోగదారుల (\"యూజర్\", \"మీరు\") గోప్యతను రక్షించడానికి కట్టుబడి ఉంది. మీరు మా మొబైల్ అప్లికేషన్‌ను ఉపయోగించినప్పుడు మీ వ్యక్తిగత డేటా ఎలా సేకరించబడుతుందో, ప్రాసెస్ చేయబడుతుందో, నిల్వ చేయబడుతుందో మరియు భాగస్వామ్యం చేయబడుతుందో ఈ గోప్యతా విధానం వివరంగా వివరిస్తుంది.\n\n2. డేటా సేకరించబడింది\nమా సేవలను అందించడానికి మరియు మెరుగుపరచడానికి, మేము ఈ క్రింది రకాల డేటాను సేకరిస్తాము:\n\nఎ. మీరు అందించే సమాచారం:\n• ఖాతా సమాచారం: ఇమెయిల్ చిరునామా, వినియోగదారు పేరు, పాస్‌వర్డ్ (ఎన్‌క్రిప్టెడ్) మరియు నమోదు సమయంలో అందించబడిన ప్రొఫైల్ ఫోటో.\n• వినియోగదారు కంటెంట్ (UGC): వ్రాసిన కథలు, పుస్తకాలు, అధ్యాయం కంటెంట్, వ్యాఖ్యలు, ఇన్‌లైన్ వ్యాఖ్యలు మరియు పఠన జాబితాలు సృష్టించబడ్డాయి.\n• కమ్యూనికేషన్: మా మద్దతు బృందంతో కరస్పాండెన్స్.\n\nబి. స్వయంచాలకంగా సేకరించిన సమాచారం:\n• పరికర సమాచారం: పరికర నమూనా, ఆపరేటింగ్ సిస్టమ్ వెర్షన్, ప్రత్యేక పరికర ఐడెంటిఫైయర్‌లు (డివైస్ ID), IP చిరునామా.\n• వినియోగ డేటా: పఠన వ్యవధి, వీక్షించిన పేజీలు, క్లిక్‌లు, పరస్పర చర్యలు మరియు యాప్‌లో నావిగేషన్ చరిత్ర.\n• స్థాన డేటా: సాధారణ స్థాన డేటా (దేశం/నగర స్థాయి) విశ్లేషణల కోసం ఉపయోగించవచ్చు (ఖచ్చితమైన GPS ట్రాకింగ్ లేదు).\n\n3. డేటా వినియోగం యొక్క ఉద్దేశ్యం\nమేము ఈ క్రింది ప్రయోజనాల కోసం సేకరించిన డేటాను ఉపయోగిస్తాము:\n• సర్వీస్ ప్రొవిజన్: ప్రధాన ఫీచర్లను అందించడానికి (కథలు చదవడం/రాయడం).\n• వ్యక్తిగతీకరణ: మీ ఆసక్తులకు సరిపోయే పుస్తకాలను సిఫార్సు చేయడానికి మరియు సంబంధిత ప్రకటనలను ప్రదర్శించడానికి.\n• భద్రత: మోసాన్ని నిరోధించడానికి, స్పామ్ కంటెంట్‌ను నిరోధించడానికి మరియు ఖాతా యాక్సెస్‌ను సురక్షితంగా ఉంచడానికి.\n• Analytics: అప్లికేషన్ పనితీరును కొలవడానికి మరియు బగ్‌లను పరిష్కరించడానికి.\n• చట్టపరమైన బాధ్యతలు: చట్టపరమైన అభ్యర్థనలకు ప్రతిస్పందించడానికి.\n\n4. థర్డ్-పార్టీ సర్వీసెస్ & షేరింగ్\nఅప్లికేషన్ ఆపరేషన్ కోసం మీ డేటా క్రింది విశ్వసనీయ థర్డ్-పార్టీ సర్వీస్ ప్రొవైడర్‌లతో షేర్ చేయబడవచ్చు:\n\n• Google Firebase:\n  - ప్రమాణీకరణ: సురక్షిత గుర్తింపు ప్రమాణీకరణ కోసం.\n  - ఫైర్‌స్టోర్ & స్టోరేజ్: క్లౌడ్‌లో మీ డేటా మరియు ఇమేజ్‌లను స్టోర్ చేయడానికి.\n  - విశ్లేషణలు: వినియోగ గణాంకాలను అనామకంగా విశ్లేషించడానికి.\n  - క్రాష్‌లైటిక్స్: అప్లికేషన్ క్రాష్ నివేదికలను పరిశీలించడానికి.\n\n• Google AdMob:\n  - యాప్‌లో వ్యక్తిగతీకరించిన ప్రకటనలను అందించడానికి పరికర ఐడెంటిఫైయర్‌లను (ప్రకటనల ID) ఉపయోగిస్తుంది.\n\n5. డేటా భద్రత\nమీ డేటా పరిశ్రమ-ప్రామాణిక భద్రతా ప్రోటోకాల్స్ (SSL/TLS ఎన్‌క్రిప్షన్) ద్వారా రక్షించబడింది మరియు సురక్షితమైన Firebase సర్వర్‌లలో నిల్వ చేయబడుతుంది. ఏదేమైనప్పటికీ, ఇంటర్నెట్ ద్వారా ప్రసారమయ్యే ఏదీ 100% సురక్షితమైనదని హామీ ఇవ్వబడదు.\n\n6. పిల్లల గోప్యత\nమా అప్లికేషన్ 13 ఏళ్లలోపు పిల్లల కోసం ఉద్దేశించబడలేదు. మేము 13 ఏళ్లలోపు పిల్లల నుండి వ్యక్తిగత డేటాను ఉద్దేశపూర్వకంగా సేకరించినట్లు గుర్తించినట్లయితే, మేము దానిని వెంటనే తొలగిస్తాము.\n\n7. డేటా తొలగింపు (ఖాతా తొలగింపు)\nసెట్టింగ్‌లలోని \"ఖాతాను తొలగించు\" ఎంపికను ఉపయోగించి వినియోగదారులు ఎప్పుడైనా వారి ఖాతాను మరియు మొత్తం వ్యక్తిగత డేటాను శాశ్వతంగా తొలగించవచ్చు. తొలగింపు ప్రక్రియ తిరిగి పొందలేనిది మరియు మొత్తం కంటెంట్ (కథనాలు, వ్యాఖ్యలు) డేటాబేస్ నుండి తీసివేయబడుతుంది లేదా అనామకీకరించబడింది.\n\n8. మమ్మల్ని సంప్రదించండి\nఈ విధానం గురించి మీకు ఏవైనా సందేహాలు ఉంటే, దయచేసి మమ్మల్ని సంప్రదించండి:\nఇమెయిల్: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'వినియోగ నిబంధనలు (EULA)\nచివరిగా నవీకరించబడింది: డిసెంబర్ 27, 2025\n\n1. పార్టీలు మరియు అంగీకారం\nఈ ఉపయోగ నిబంధనలు కోడెక్స్ అప్లికేషన్ (\"యూజర్\") మరియు కోడెక్స్ (\"కంపెనీ\")ని డౌన్‌లోడ్ చేసి, ఉపయోగించే ఎవరికైనా మధ్య కట్టుబడి ఉండే ఒప్పందం. అప్లికేషన్‌ని ఉపయోగించడం ద్వారా, మీరు ఈ నిబంధనలను అంగీకరిస్తున్నారు.\n\n2. ఖాతా భద్రత\n• వినియోగదారులు వారి ఖాతా భద్రతకు వ్యక్తిగతంగా బాధ్యత వహిస్తారు.\n• పాస్‌వర్డ్ షేరింగ్ ఖచ్చితంగా నిషేధించబడింది.\n• ఇతరుల తరపున ఖాతాలను సృష్టించడం లేదా ప్రతిరూపణ ఖాతాలు అనుమతించబడవు.\n\n3. కంటెంట్ విధానం & వినియోగదారు ప్రవర్తన (UGC)\nకోడెక్స్ కంటెంట్‌ని ఉత్పత్తి చేయడానికి వినియోగదారులను అనుమతిస్తుంది. కింది చర్యలు ఖచ్చితంగా నిషేధించబడ్డాయి మరియు శాశ్వత ఖాతా రద్దు (నిషేధం):\n\nఎ. నిషేధించబడిన కంటెంట్:\n• ద్వేషపూరిత ప్రసంగం: జాతి, మతం, లింగం, లైంగిక ధోరణి లేదా జాతి మూలం ఆధారంగా వివక్ష మరియు అవమానం.\n• హింస & బెదిరింపు: బెదిరింపులు, వేధింపులు, ఆత్మహత్య ప్రోత్సాహం లేదా తీవ్ర హింసను కలిగి ఉన్న టెక్స్ట్‌లు.\n• అశ్లీలత: అసభ్యకరమైన లైంగిక విషయాలు మరియు పిల్లల దుర్వినియోగానికి సంబంధించిన ఏదైనా కంటెంట్.\n• చట్టవిరుద్ధ కార్యకలాపాలు: మాదక ద్రవ్యాల రవాణా, ఆయుధాల విక్రయాలు లేదా నేరానికి ప్రేరేపించడం.\n\nబి. స్పామ్ & మానిప్యులేషన్:\n• పునరావృత వ్యాఖ్యలు, నకిలీ రీడ్ కౌంట్‌లు లేదా సిస్టమ్ మానిప్యులేషన్.\n\n4. మేధో సంపత్తి & కాపీరైట్\n• రచయిత హక్కులు: కోడెక్స్‌పై వ్రాసిన కథలు మరియు పుస్తకాల కాపీరైట్ 100% మీకు చెందుతుంది. కోడెక్స్ మీ పనిపై ఎలాంటి యాజమాన్యాన్ని క్లెయిమ్ చేయదు.\n• లైసెన్స్ మంజూరు: అనువర్తనానికి కంటెంట్‌ను అప్‌లోడ్ చేయడం ద్వారా, మీరు ఈ కంటెంట్‌ను యాప్‌లో ప్రదర్శించడానికి, ప్రచురించడానికి, ప్రచారం చేయడానికి మరియు నిల్వ చేయడానికి ప్రపంచవ్యాప్తంగా, రాయల్టీ-రహిత లైసెన్స్‌ను కోడెక్స్‌కు మంజూరు చేస్తారు.\n• కాపీరైట్ ఉల్లంఘన: అనుమతి లేకుండా మరొక వ్యక్తి యొక్క పనిని కాపీ చేయడం (ప్లాజియారిజం) నిషేధించబడింది. ఉల్లంఘించే కంటెంట్ తీసివేయబడుతుంది మరియు పునరావృతమయ్యే నేరస్థుల ఖాతాలు మూసివేయబడతాయి.\n\n5. సబ్‌స్క్రిప్షన్ & వర్చువల్ ఉత్పత్తులు (కాయిన్)\n• కాయిన్ సిస్టమ్: యాప్‌లో కొనుగోలు చేసిన \"నాణేలు\" వర్చువల్ ఉత్పత్తులు మరియు నిజమైన కరెన్సీ కాదు.\n• వాపసు విధానం: డిజిటల్ వస్తువుల స్వభావం కారణంగా, కాయిన్ కొనుగోళ్లు తిరిగి చెల్లించబడవు.\n• ఆదాయాల నమూనా: రచయితలు కోడెక్స్ సెట్ చేసిన నియమాలు మరియు థ్రెషోల్డ్‌లలో సబ్‌స్క్రిప్షన్ సిస్టమ్ ద్వారా సంపాదించిన చెల్లింపులను అభ్యర్థించవచ్చు.\n\n6. నిరాకరణ\nఅప్లికేషన్ \"అలాగే\" అందించబడింది. కోడెక్స్ అంతరాయం లేని లేదా లోపం లేని ఆపరేషన్ లేదా అన్ని నష్టాల నుండి డేటా రక్షణకు హామీ ఇవ్వదు. వినియోగదారు భాగస్వామ్యం చేసిన కంటెంట్‌కు కోడెక్స్ బాధ్యత వహించదు.\n\n7. మార్పులు\nకోడెక్స్ ఈ నిబంధనలను ఎప్పుడైనా నవీకరించే హక్కును కలిగి ఉంది. అప్లికేషన్‌లో పెద్ద మార్పులు తెలియజేయబడతాయి.';

  @override
  String get genreTraveler => 'జానర్ ట్రావెలర్';

  @override
  String get marathonRunner => 'మారథాన్ రన్నర్';

  @override
  String get speedReader => 'స్పీడ్ రీడర్';

  @override
  String get libraryWorm => 'లైబ్రరీ వార్మ్';

  @override
  String get loyalReader => 'లాయల్ రీడర్';

  @override
  String get consistencyKing => 'నిలకడ రాజు';

  @override
  String get bestSeller => 'బెస్ట్ సెల్లర్';

  @override
  String get lordOfWords => 'పదాల ప్రభువు';

  @override
  String get firstStep => 'మొదటి అడుగు';

  @override
  String get sharer => 'పంచుకునేవాడు';

  @override
  String get patron => 'పోషకుడు';

  @override
  String get founder => 'వ్యవస్థాపక సభ్యుడు';

  @override
  String get level => 'స్థాయి';

  @override
  String get locked => 'లాక్ చేయబడింది';

  @override
  String get writersOfTheDay => 'రోజు రచయితలు';

  @override
  String get noCommentsYet => 'ఇంకా వ్యాఖ్యలు లేవు.';

  @override
  String get storyWorld => 'కథా ప్రపంచం';

  @override
  String get exploreStoryWorld => 'కథా ప్రపంచాన్ని అన్వేషించండి';

  @override
  String get worldAndGlossary => 'ప్రపంచం & పదకోశం';

  @override
  String get timeline => 'కాలక్రమం';

  @override
  String get addCharacter => 'అక్షరాన్ని జోడించండి';

  @override
  String get editCharacter => 'అక్షరాన్ని సవరించండి';

  @override
  String get charNameLabel => 'పేరు';

  @override
  String get charRoleLabel => 'పాత్ర (ఉదా: కథానాయకుడు)';

  @override
  String get charDescLabel => 'లక్షణాలు/వ్యక్తిత్వం';

  @override
  String get noCharactersYet => 'ఇంకా అక్షరాలు ఏవీ జోడించబడలేదు.';

  @override
  String get unnamed => 'పేరులేనిది';

  @override
  String get newEntry => 'కొత్త ప్రవేశం';

  @override
  String get termNameLabel => 'పదం పేరు';

  @override
  String get descriptionLabel => 'వివరణ';

  @override
  String get typeLocation => 'స్థానం';

  @override
  String get typeTerm => 'పదం';

  @override
  String get typeLocationLabel => 'స్థానం';

  @override
  String get typeTermLabel => 'పదం';

  @override
  String get typeItem => 'అంశం';

  @override
  String get typeMagic => 'మేజిక్';

  @override
  String get noDescription => 'వివరణ లేదు.';

  @override
  String get addEvent => 'ఈవెంట్‌ని జోడించండి';

  @override
  String get eventHint => 'ఈవెంట్ సూచన';

  @override
  String get addToPlaylist => 'జాబితాకు జోడించండి';

  @override
  String get createPlaylist => 'కొత్త జాబితాను సృష్టించండి';

  @override
  String get playlistNameHint => 'జాబితా పేరు (ఉదా: ఉత్తమ భయానక కథనాలు)';

  @override
  String get noPlaylists => 'మీకు జాబితాలు లేవు.';

  @override
  String get noPublicPlaylists => 'ఈ వినియోగదారు కోసం పబ్లిక్ జాబితాలు లేవు.';

  @override
  String get addedToPlaylist => 'జాబితాకు జోడించబడింది';

  @override
  String get removedFromPlaylist => 'జాబితా నుండి తీసివేయబడింది';

  @override
  String get deletePlaylistQuestion =>
      'మీరు ఖచ్చితంగా ఈ జాబితాను తొలగించాలనుకుంటున్నారా?';

  @override
  String get discussionTitle => 'చర్చలు';

  @override
  String get discussionPlaceholder => 'మీ ఆలోచనలను పంచుకోండి...';

  @override
  String get globalFeed => 'గ్లోబల్';

  @override
  String get followingFeed => 'అనుసరిస్తోంది';

  @override
  String get repost => 'రీపోస్ట్ చేయండి';

  @override
  String get reply => 'ప్రత్యుత్తరం ఇవ్వండి';

  @override
  String get loadMore => 'మరింత లోడ్ చేయండి';

  @override
  String characterLimit(int count) {
    return 'మిగిలినవి: $count';
  }

  @override
  String get reposted => 'మళ్లీ పోస్ట్ చేయబడింది';

  @override
  String get discussionDetailTitle => 'చర్చ వివరాలు';

  @override
  String get discussionDeleted => 'ఈ చర్చ తొలగించబడింది.';

  @override
  String get commentsTitle => 'వ్యాఖ్యలు';

  @override
  String get noComments => 'ఇంకా వ్యాఖ్యలు లేవు.';

  @override
  String get writeComment => 'వ్యాఖ్య వ్రాయండి...';

  @override
  String replyingTo(String userName) {
    return '$userNameకి ప్రత్యుత్తరం ఇస్తున్నారు';
  }

  @override
  String get hintReply => 'సమాధానం రాయండి...';

  @override
  String get hintComment => 'వ్యాఖ్య వ్రాయండి...';

  @override
  String get selectStory => 'కథను ఎంచుకోండి';

  @override
  String get searchBook => 'శోధన పుస్తకం...';

  @override
  String get noResults => 'ఫలితాలు లేవు.';

  @override
  String get anonymous => 'అనామకుడు';

  @override
  String get emptyFollowing => 'కింది ఫీడ్ ఖాళీగా ఉంది.';

  @override
  String get quoteShared => 'కోట్ షేర్ చేయబడింది!';

  @override
  String get quote => 'కోట్';

  @override
  String get quoteSubtitle => 'వ్యాఖ్యతో భాగస్వామ్యం చేయండి';

  @override
  String get reportReason => 'కారణం నివేదించండి...';

  @override
  String get writeSomething => 'ఏదైనా రాయండి...';

  @override
  String get authorLabel => 'రచయిత';

  @override
  String get readButton => 'చదవండి';

  @override
  String shareText(String content) {
    return '$content \n\nకోడెక్స్ యాప్‌లో భాగస్వామ్యం చేయబడింది.';
  }

  @override
  String get timeJustNow => 'ఇప్పుడే';

  @override
  String timeMinutes(int count) {
    return '$count నిమిషాల క్రితం';
  }

  @override
  String timeHours(int count) {
    return '$count గంటల క్రితం';
  }

  @override
  String timeDays(int count) {
    return '$count రోజుల క్రితం';
  }

  @override
  String get popularSearches => 'జనాదరణ పొందిన శోధనలు';

  @override
  String get discussionsTab => 'చర్చలు';

  @override
  String get booksTab => 'పుస్తకాలు';

  @override
  String get noDiscussionFound => 'సరిపోలే చర్చ కనుగొనబడలేదు.';

  @override
  String get incomeSection => 'ఆదాయం';

  @override
  String get blockUser => 'బ్లాక్ చేయబడిన వినియోగదారులు';

  @override
  String get noBlockedUsers => 'బ్లాక్ చేయబడిన వినియోగదారులు లేరు.';

  @override
  String get unblockSuccess => 'వినియోగదారు అన్‌బ్లాక్ చేయబడ్డారు.';

  @override
  String get userBlocked => 'వినియోగదారు నిరోధించబడ్డారు';

  @override
  String get reportSent => 'నివేదిక పంపబడింది.';

  @override
  String get userBlockedDescription =>
      'మీరు ఈ వినియోగదారుని బ్లాక్ చేసినందున మీరు ఈ ప్రొఫైల్‌ను వీక్షించలేరు.';

  @override
  String get unblockUserCapital => 'అన్‌బ్లాక్ చేయండి';

  @override
  String get addToList => 'జాబితాకు జోడించండి';

  @override
  String get createNewList => 'కొత్త జాబితాను సృష్టించండి';

  @override
  String get listNameHint => 'జాబితా పేరు (ఉదా: విచారకరమైన కథలు)';

  @override
  String get noListsYet => 'మీకు ఇంకా జాబితాలు లేవు.';

  @override
  String get untitledList => 'పేరులేని జాబితా';

  @override
  String get seeAll => 'అన్నీ చూడండి';

  @override
  String get noTrendingTags => 'ఇంకా ట్రెండింగ్ ట్యాగ్‌లు లేవు';

  @override
  String get quickSearch => 'త్వరిత శోధన';

  @override
  String get trendingTitle => 'మీ కోసం ట్రెండింగ్';

  @override
  String get confirmPassword => 'కొత్త పాస్‌వర్డ్‌ని నిర్ధారించండి';

  @override
  String get passwordsDoNotMatch => 'పాస్‌వర్డ్‌లు సరిపోలడం లేదు.';

  @override
  String get usernameAlreadyExists =>
      'వినియోగదారు పేరు ఇప్పటికే తీసుకోబడింది, దయచేసి మరొకటి ప్రయత్నించండి.';

  @override
  String get googleAccountRestored => 'పాత ఖాతా విజయవంతంగా పునరుద్ధరించబడింది.';

  @override
  String get ageRequiredForGoogle =>
      'కొనసాగించడానికి దయచేసి పుట్టిన తేదీని ఎంచుకోండి.';

  @override
  String get emailAlreadyInUse => 'ఇమెయిల్ ఇప్పటికే వాడుకలో ఉంది.';

  @override
  String get weakPassword => 'పాస్‌వర్డ్ చాలా బలహీనంగా ఉంది.';

  @override
  String get passwordWrong => 'పాస్‌వర్డ్ తప్పు';

  @override
  String get logoutConfirmation =>
      'మీరు ఖచ్చితంగా లాగ్ అవుట్ చేయాలనుకుంటున్నారా?';

  @override
  String get pioneerBadge => 'మార్గదర్శకుడు';

  @override
  String get pioneerBadgeDesc => 'కోడెక్స్ యొక్క ప్రారంభ సభ్యుడు';

  @override
  String registrationRank(int rank) {
    return 'నమోదు ర్యాంక్: $rank';
  }

  @override
  String get verifiedBadge => 'ధృవీకరించబడింది';

  @override
  String get verifiedBadgeDesc => 'ధృవీకరించబడిన రచయిత';

  @override
  String get wordHunterDesc => '10,000 పదాలు దొరికాయి';

  @override
  String get chapterBeastDesc => '50 అధ్యాయాలు చదవండి';

  @override
  String get genreTravelerDesc => '5 విభిన్న శైలులలో చదవండి';

  @override
  String get marathonRunnerDesc => 'నాన్‌స్టాప్‌గా 3 గంటలు చదవండి';

  @override
  String get speedReaderDesc => 'ఒక్క రోజులో పుస్తకాన్ని పూర్తి చేసాడు';

  @override
  String get libraryWormDesc => 'లైబ్రరీకి 20 పుస్తకాలను చేర్చారు';

  @override
  String get loyalReaderDesc => 'వరుసగా 7 రోజులు లాగిన్ అయ్యారు';

  @override
  String get consistencyKingDesc => 'నెల రోజులుగా రోజూ రాసాను';

  @override
  String get bestSellerDesc => '1,000 మంది పాఠకులకు చేరువైంది';

  @override
  String get lordOfWordsDesc => '100,000 పదాలకు పైగా రాశారు';

  @override
  String get firstStepDesc => 'మొదటి కథ ప్రచురించబడింది';

  @override
  String get sharerDesc => 'స్నేహితులతో 10 కథనాలను పంచుకున్నారు';

  @override
  String get patronDesc => 'నాణేలతో రచయితకు మద్దతు ఇచ్చారు';

  @override
  String get founderDesc => 'మొదటి 100 మంది సభ్యులలో ఒకరు';

  @override
  String get like => 'ఇష్టం';

  @override
  String get nope => 'లేదు';

  @override
  String get superLike => 'సూపర్ లైక్';

  @override
  String get swipeLimitReached => 'రోజువారీ స్వైప్ పరిమితిని చేరుకున్నారు!';

  @override
  String get hour => 'గంట';

  @override
  String get minute => 'నిమి';

  @override
  String get second => 'సెక';

  @override
  String get charImageLabel => 'పాత్ర చిత్రం';

  @override
  String get editEntry => 'ఎంట్రీని సవరించండి';

  @override
  String get type => 'టైప్ చేయండి';

  @override
  String get noEntriesYet => 'ఇంకా ఎంట్రీలు లేవు.';

  @override
  String get editEvent => 'ఈవెంట్‌ని సవరించండి';

  @override
  String get noEventsYet => 'ఇంకా ఈవెంట్‌లు లేవు.';

  @override
  String get search => 'శోధించండి';

  @override
  String get matureContentInfo =>
      'ఈ కథనంలో పెద్దలకు సంబంధించిన కంటెంట్ (హింస, యాస లేదా లైంగికత) ఉందా?';

  @override
  String get freeChaptersCount => 'ఉచిత చాప్టర్ల కౌంట్';

  @override
  String get storyTitleHint => 'మీ కథకు టైటిల్ పెట్టండి...';

  @override
  String get freeChaptersCountLabel => 'ఉచిత చాప్టర్ల కౌంట్';

  @override
  String get storySummaryHint =>
      'పాఠకులను ఆకర్షించడానికి ఒక చిన్న సారాంశాన్ని వ్రాయండి.';

  @override
  String get trending => 'ట్రెండింగ్‌లో ఉంది';

  @override
  String get newLabel => 'కొత్త';

  @override
  String get mostPopularWork => 'అత్యంత ప్రజాదరణ పొందిన పని';

  @override
  String get joinedAt => 'వద్ద చేరారు';

  @override
  String get socialMedia => 'సోషల్ మీడియా';

  @override
  String get months => 'నెలలు';

  @override
  String get paymentMethodInfo => 'చెల్లింపు పద్ధతి సమాచారం';

  @override
  String get paymentMethodHint => 'చెల్లింపు పద్ధతిని ఎంచుకోండి లేదా జోడించండి';

  @override
  String get systemDeduction => 'సిస్టమ్ తగ్గింపు';

  @override
  String get popularFeed => 'జనాదరణ పొందిన ఫీడ్';

  @override
  String get discussionSearchHint =>
      'పుస్తకం, అంశం లేదా ట్యాగ్‌ని శోధించండి...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ప్రత్యుత్తరాలను చూడండి',
      one: '1 ప్రత్యుత్తరాన్ని చూడండి',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count కథలు',
      one: '1 కథ',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return '\'$name\' జాబితాను తనిఖీ చేయండి! $name కథనాలను కలిగి ఉంది.';
  }

  @override
  String get sharePost => 'షేర్ చేయండి';

  @override
  String get noDiscussions => 'ఇక్కడ నిశ్శబ్దం. నిశ్శబ్దాన్ని ఛేదించండి!';

  @override
  String get social => 'సామాజిక';

  @override
  String get system => 'వ్యవస్థ';

  @override
  String get notificationsTitle => 'నోటిఫికేషన్‌లు';

  @override
  String get unblockUser => 'అన్‌బ్లాక్ చేయండి';

  @override
  String get charactersLabel => 'పాత్రలు';

  @override
  String get today => 'ఈరోజు';

  @override
  String get startDiscussion => 'చర్చను ప్రారంభించండి';

  @override
  String get reportPost => 'నివేదించండి';

  @override
  String get legalSection => 'చట్టపరమైన';

  @override
  String get noTrending => 'ఇంకా ట్రెండింగ్ లేదు';

  @override
  String get amount => 'మొత్తం';

  @override
  String get invalidFeaturedCleared =>
      'చెల్లని ఫీచర్ చేసిన ఎంట్రీలు శుభ్రం చేయబడ్డాయి.';

  @override
  String get blockConfirmation =>
      'మీరు ఖచ్చితంగా ఈ వినియోగదారుని బ్లాక్ చేయాలనుకుంటున్నారా?';

  @override
  String get recommendationsForYou => 'మీ కోసం సిఫార్సులు';

  @override
  String get noRecommendations => 'ఇంకా సిఫార్సులు లేవు.';

  @override
  String get noStoriesFound => 'కథనాలు ఏవీ కనుగొనబడలేదు.';

  @override
  String get users => 'వినియోగదారులు';

  @override
  String get searchForUsers => 'వినియోగదారులను శోధించడానికి టైప్ చేయండి...';

  @override
  String get noUsersFound => 'వినియోగదారులు కనుగొనబడలేదు.';

  @override
  String get requests => 'అభ్యర్థనలు';

  @override
  String get matches => 'మ్యాచ్‌లు';

  @override
  String get noMatchesYet => 'ఇంకా మ్యాచ్‌లు లేవు.';

  @override
  String get selected => 'ఎంపిక చేయబడింది';

  @override
  String get mostLikedChapter => 'అత్యంత ఇష్టపడిన చాప్టర్';

  @override
  String get cantMessage => 'సందేశాన్ని పంపలేరు';

  @override
  String get copy => 'కాపీ చేయండి';

  @override
  String get addSection => 'విభాగాన్ని జోడించండి';

  @override
  String get popularTags => 'జనాదరణ పొందిన ట్యాగ్‌లు';

  @override
  String get writerStats => 'రచయిత గణాంకాలు';

  @override
  String get mustLogin => 'మీరు తప్పనిసరిగా లాగిన్ అవ్వాలి';

  @override
  String get readyToExploreWorld =>
      'కొత్త ప్రపంచాలను అన్వేషించడానికి సిద్ధంగా ఉన్నారా?';

  @override
  String get viewWorld => 'ప్రపంచాన్ని వీక్షించండి';

  @override
  String get resume => 'పునఃప్రారంభించండి';

  @override
  String get finish => 'ముగించు';

  @override
  String get tags => 'ట్యాగ్‌లు';

  @override
  String get adultContentWarning =>
      'పెద్దలకు సంబంధించిన కంటెంట్ హెచ్చరిక (18+)';

  @override
  String get freeChapters => 'ఉచిత అధ్యాయాలు';

  @override
  String get codexPremium => 'కోడెక్స్ ప్రీమియం';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'వినియోగదారు';

  @override
  String get photoSent => '📸 ఫోటో పంపబడింది';

  @override
  String get photoMessage2 => '📸 ఫోటో';

  @override
  String get contentLoadError => 'కంటెంట్ లోడ్ చేయడంలో లోపం.';

  @override
  String get paymentError => 'చెల్లింపు లోపం';

  @override
  String get errorGeneric => 'లోపం';

  @override
  String get storyLanguage => 'కథా భాష';

  @override
  String get contentLanguagePref => 'కంటెంట్ భాష ప్రాధాన్యత';

  @override
  String get contentLangDesc =>
      'అన్వేషణ పేజీలో మీరు ఏ భాషా కంటెంట్‌ని చూడాలనుకుంటున్నారు?';

  @override
  String get contentSection => 'కంటెంట్';

  @override
  String get chinese => 'చైనీస్';

  @override
  String get hindi => 'హిందీ';

  @override
  String get portuguese => 'పోర్చుగీస్';

  @override
  String get japanese => 'జపనీస్';

  @override
  String get arabic => 'అరబిక్';

  @override
  String get korean => 'కొరియన్';

  @override
  String get sendFeedback => 'అభిప్రాయాన్ని పంపండి';

  @override
  String get feedbackPlaceholder => 'లోపం, సూచన లేదా ఫిర్యాదును వ్రాయండి...';

  @override
  String get feedbackSent => 'సందేశం పంపబడింది!';

  @override
  String get noFeedback => 'ఇంకా సందేశాలు లేవు.';

  @override
  String get writeReply => 'మీ సమాధానం రాయండి...';

  @override
  String get replySent => 'ప్రత్యుత్తరం పంపబడింది!';

  @override
  String get systemAndFeedback => 'వ్యవస్థ';

  @override
  String get signature => 'సంతకం';

  @override
  String get codexTeam => 'కోడెక్స్ బృందం';

  @override
  String get feedbackTitle => 'అభిప్రాయం';

  @override
  String get feedbackSubtitle => 'మేము మీ నుండి వినాలనుకుంటున్నాము!';

  @override
  String get feedbackHint => 'మీ అభిప్రాయాన్ని ఇక్కడ వ్రాయండి...';

  @override
  String get feedbackError =>
      'అభిప్రాయాన్ని పంపడం సాధ్యపడలేదు. దయచేసి తర్వాత మళ్లీ ప్రయత్నించండి.';

  @override
  String get feedbackTypeLabel => 'అభిప్రాయం రకం';

  @override
  String get bugReport => 'బగ్ రిపోర్ట్';

  @override
  String get featureRequest => 'ఫీచర్ అభ్యర్థన';

  @override
  String get generalFeedback => 'సాధారణ అభిప్రాయం';

  @override
  String get selectFeedbackType => 'అభిప్రాయ రకాన్ని ఎంచుకోండి';

  @override
  String get feedbackTypeRequired => 'అభిప్రాయం రకం అవసరం.';

  @override
  String get yourMessage => 'మీ సందేశం';

  @override
  String get adminReply => 'అడ్మిన్ ప్రత్యుత్తరం';

  @override
  String get waitingForReply => 'ప్రత్యుత్తరం కోసం వేచి ఉంది...';

  @override
  String get updateAvailableTitle => 'కొత్త అప్‌డేట్ అందుబాటులో ఉంది!';

  @override
  String get updateAvailableDesc =>
      'మెరుగైన అనుభవం మరియు కొత్త ఫీచర్‌ల కోసం అప్‌డేట్‌ను డౌన్‌లోడ్ చేయండి.';

  @override
  String get updateRequiredDesc =>
      'యాప్‌ని ఉపయోగించడం కొనసాగించడానికి మీరు తప్పనిసరిగా ఈ అప్‌డేట్‌ను ఇన్‌స్టాల్ చేయాలి.';

  @override
  String get updateNowButton => 'ఇప్పుడే నవీకరించండి';

  @override
  String get updateLaterButton => 'తరువాత';

  @override
  String get updateRequiredWarning => 'ఈ నవీకరణ అవసరం';

  @override
  String get tutorialHomeWalletTitle => 'వాలెట్ & స్టోర్';

  @override
  String get tutorialHomeWalletDesc =>
      'మీ కోడెక్స్ కాయిన్ బ్యాలెన్స్ చూడండి మరియు స్టోర్ నుండి కొత్త నాణేలను కొనుగోలు చేయండి.';

  @override
  String get tutorialHomeNotificationsTitle => 'నోటిఫికేషన్‌లు';

  @override
  String get tutorialHomeNotificationsDesc =>
      'మీ కథనాలు మరియు కొత్త అనుచరుల గురించి తక్షణ నోటిఫికేషన్‌లను పొందండి.';

  @override
  String get tutorialHomeChatTitle => 'సందేశాలు';

  @override
  String get tutorialHomeChatDesc => 'ఇతర రచయితలు మరియు పాఠకులతో సందేశం.';

  @override
  String get tutorialHomeForumTitle => 'ఫోరమ్ & చర్చ';

  @override
  String get tutorialHomeForumDesc =>
      'కమ్యూనిటీతో ఇంటరాక్ట్ అవ్వడానికి మరియు విషయాలను చర్చించడానికి ఇక్కడ ఉపయోగించండి.';

  @override
  String get tutorialHomeWriteTitle => 'కథ రాయండి';

  @override
  String get tutorialHomeWriteDesc =>
      'మీ స్వంత కథనాన్ని సృష్టించి, దానిని ప్రపంచానికి తెలియజేయడానికి ఈ బటన్‌ను క్లిక్ చేయండి.';

  @override
  String get tutorialHomeProfileTitle => 'నా ప్రొఫైల్';

  @override
  String get tutorialHomeProfileDesc =>
      'మీ కథనాలు మరియు ప్రొఫైల్ సెట్టింగ్‌లను నిర్వహించడానికి ఇక్కడకు వెళ్లండి.';

  @override
  String get tutorialHomeMatchTitle => 'రైటర్ మ్యాచ్';

  @override
  String get tutorialHomeMatchDesc =>
      'కొత్త రచయితలను కనుగొని, వారితో సరిపోలడానికి ఈ బటన్‌ని ఉపయోగించండి! ప్రయత్నిద్దాం.';

  @override
  String get tutorialChatNewMsgTitle => 'కొత్త సందేశం';

  @override
  String get tutorialChatNewMsgDesc =>
      'ఇక్కడ నుండి కొత్త చాట్‌ని ప్రారంభించండి.';

  @override
  String get tutorialChatSearchTitle => 'శోధించండి';

  @override
  String get tutorialChatSearchDesc => 'మీ ప్రస్తుత చాట్‌లలో శోధించండి.';

  @override
  String get tutorialProfileEditTitle => 'ప్రొఫైల్‌ని సవరించండి';

  @override
  String get tutorialProfileEditDesc =>
      'మీ బయో, వినియోగదారు పేరు మరియు ప్రొఫైల్ ఫోటోలను ఇక్కడ అప్‌డేట్ చేయండి.';

  @override
  String get tutorialProfileSettingsTitle => 'సెట్టింగ్‌లు';

  @override
  String get tutorialProfileSettingsDesc =>
      'యాప్ ప్రాధాన్యతలు, గోప్యతా సెట్టింగ్‌లు మరియు థీమ్‌ను ఇక్కడ నిర్వహించండి.';

  @override
  String get tutorialSearchTitle => 'సమగ్ర శోధన';

  @override
  String get tutorialSearchDesc =>
      'కథ పేరు, రచయిత లేదా కీలక పదాల ద్వారా శోధించండి.';

  @override
  String get tutorialSearchCategoriesTitle => 'వర్గాలు';

  @override
  String get tutorialSearchCategoriesDesc =>
      'మీకు ఆసక్తి ఉన్న జానర్‌లను ఎంచుకోవడం ద్వారా కథనాలను ఫిల్టర్ చేయండి.';

  @override
  String get tutorialDiscussionTitle => 'చర్చా అంశాలు';

  @override
  String get tutorialDiscussionDesc =>
      'మీరు సంఘంతో పరస్పర చర్య చేయగల ప్రస్తుత చర్చలను చూడండి.';

  @override
  String get tutorialDiscussionAddTitle => 'కొత్త అంశాన్ని తెరవండి';

  @override
  String get tutorialDiscussionAddDesc =>
      'మీ స్వంత చర్చా అంశాన్ని ప్రారంభించడానికి ఈ బటన్‌ని ఉపయోగించండి.';

  @override
  String get tutorialCoinPackagesTitle => 'కోడెక్స్ కాయిన్ ప్యాకేజీలు';

  @override
  String get tutorialCoinPackagesDesc =>
      'అసలైన కథనాలను మరియు మద్దతు రచయితలను యాక్సెస్ చేయడానికి నాణేలను పొందండి.';

  @override
  String get tutorialCoinFreeTitle => 'ఉచిత నాణెం';

  @override
  String get tutorialCoinFreeDesc =>
      'ప్రకటనలు లేదా రోజువారీ బోనస్‌లను చూడటం ద్వారా ఉచిత నాణేలను సంపాదించండి.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'ర్యాంక్ ఫిల్టర్లు';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'వారంవారీ, నెలవారీ లేదా ఆల్ టైమ్ బెస్ట్‌లను వీక్షించండి.';

  @override
  String get tutorialLeaderboardListTitle => 'పోడియం';

  @override
  String get tutorialLeaderboardListDesc =>
      'యాప్ యొక్క అత్యంత ప్రసిద్ధ రచయితలు మరియు కథనాలను కనుగొనండి.';

  @override
  String get tutorialCreateStoryCoverTitle => 'స్టోరీ కవర్';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'పాఠకులను ఆకట్టుకోవడానికి అద్భుతమైన కవర్ ఫోటోను అప్‌లోడ్ చేయండి.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'కథ వివరాలు';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'శీర్షిక, సారాంశం మరియు కళా ప్రక్రియలను సెట్ చేయడం ద్వారా మీ కథనాన్ని నిర్వచించండి.';

  @override
  String get tutorialWriteStatsTitle => 'రచయిత గణాంకాలు';

  @override
  String get tutorialWriteStatsDesc =>
      'మీ కథల మొత్తం రీడ్‌లు, ఇష్టాలు మరియు అనుచరులను ఇక్కడ ట్రాక్ చేయండి.';

  @override
  String get tutorialWriteCreateTitle => 'కొత్త కథనాన్ని సృష్టించండి';

  @override
  String get tutorialWriteCreateDesc =>
      'మీ ఊహను విప్పండి! కొత్త కథనాన్ని రాయడం ప్రారంభించడానికి ఈ బటన్‌ని ఉపయోగించండి.';

  @override
  String get tutorialReadingSettingsTitle => 'ప్రదర్శన సెట్టింగ్‌లు';

  @override
  String get tutorialReadingSettingsDesc =>
      'మీకు నచ్చిన విధంగా ఫాంట్ పరిమాణం, రకం మరియు నేపథ్య రంగును సర్దుబాటు చేయండి.';

  @override
  String get tutorialReadingTtsTitle => 'వాయిస్ రీడింగ్';

  @override
  String get tutorialReadingTtsDesc =>
      'కథ వినాలనుకుంటున్నారా? ఈ బటన్‌తో వాయిస్ రీడింగ్ ప్రారంభించండి.';

  @override
  String get tutorialReadingLikeTitle => 'లైక్ చేయండి మరియు వ్యాఖ్యానించండి';

  @override
  String get tutorialReadingLikeDesc =>
      'రచయితకు మద్దతు ఇవ్వడానికి కథను ఇష్టపడండి మరియు వ్యాఖ్యలలో ఆలోచనలను పంచుకోండి.';

  @override
  String get tutorialMatchCardTitle => 'రైటర్ కార్డులు';

  @override
  String get tutorialMatchCardDesc =>
      'రచయిత ప్రొఫైల్‌లు మరియు ప్రసిద్ధ కథనాలను ఇక్కడ చూడండి.';

  @override
  String get tutorialMatchLikeTitle => 'ఇష్టం';

  @override
  String get tutorialMatchLikeDesc =>
      'రైటర్‌ను లైక్ చేయడానికి కుడివైపుకు స్వైప్ చేయండి లేదా ఈ బటన్‌ను నొక్కండి.';

  @override
  String get tutorialMatchDislikeTitle => 'పాస్';

  @override
  String get tutorialMatchDislikeDesc =>
      'ఆసక్తి లేకుంటే ఎడమవైపుకు స్వైప్ చేయండి లేదా ఈ బటన్‌ను నొక్కండి.';

  @override
  String get tutorialMatchSuperLikeTitle => 'సూపర్ లైక్';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'చాలా నచ్చిందా? దృష్టిని ఆకర్షించడానికి సూపర్ లైక్ చేయండి!';

  @override
  String get tutorialSkip => 'దాటవేయి';

  @override
  String get tutorialContinueReadingTitle => 'చదవడం కొనసాగించు';

  @override
  String get tutorialContinueReadingDesc =>
      'మీరు ఆపివేసిన చోటు నుండి మీ కథనాలను కొనసాగించండి.';

  @override
  String get tutorialStoryCardsTitle => 'స్టోరీ కార్డ్‌లు';

  @override
  String get tutorialStoryCardsDesc =>
      'చదవడం ప్రారంభించడానికి లేదా వివరాలను చూడటానికి నొక్కండి.';

  @override
  String get tutorialLibraryTitle => 'మీ లైబ్రరీ';

  @override
  String get tutorialLibraryDesc =>
      'మీ సేవ్ చేసిన కథనాలు, డౌన్‌లోడ్‌లు మరియు పఠన జాబితాలను ఇక్కడ యాక్సెస్ చేయండి.';

  @override
  String get tutorialMenuSettingsTitle => 'మెను మరియు సెట్టింగ్‌లు';

  @override
  String get tutorialMenuSettingsDesc =>
      'ఈ మెనులో సెట్టింగ్‌లు, థీమ్ ఎంపికలు, లీడర్‌బోర్డ్ మరియు మరిన్నింటిని కనుగొనండి.';

  @override
  String get tutorialWelcomeTitle => 'కోడెక్స్‌కి స్వాగతం!';

  @override
  String get tutorialWelcomeDesc =>
      'యాప్‌ని మీకు పరిచయం చేద్దాం. పర్యటనను కొనసాగించడానికి లేదా దాటవేయడానికి ఎక్కడైనా నొక్కండి.';

  @override
  String get totalLabel => 'మొత్తం';

  @override
  String get reactionsLabel => 'ప్రతిచర్యలు';

  @override
  String get voiceNotesLabel => 'వాయిస్ నోట్స్';

  @override
  String get recordLabel => 'రికార్డ్ చేయండి';

  @override
  String get noVoiceNotes => 'ఇంకా వాయిస్ నోట్స్ లేవు';

  @override
  String get firstVoiceNotePrompt => 'మొదటి వాయిస్ నోట్‌ని వదిలివేయండి!';

  @override
  String get microphonePermissionRequired => 'మైక్రోఫోన్ అనుమతి అవసరం';

  @override
  String get saveVoiceNote => 'వాయిస్ నోట్‌ని సేవ్ చేయండి';

  @override
  String paragraphRecordingLabel(int index) {
    return 'పేరా $index కోసం వాయిస్ రికార్డింగ్';
  }

  @override
  String maxRecordingTime(String time) {
    return 'గరిష్టం $time';
  }

  @override
  String get startRecordingPrompt =>
      'రికార్డింగ్ ప్రారంభించడానికి బటన్‌ను నొక్కండి';

  @override
  String get voiceNoteUploadError => 'వాయిస్ నోట్ అప్‌లోడ్ విఫలమైంది';

  @override
  String get report => 'నివేదించండి';

  @override
  String get podcastStudio => 'పోడ్‌కాస్ట్ స్టూడియో';

  @override
  String get soundEffects => 'సౌండ్ ఎఫెక్ట్స్';

  @override
  String get startNarrationPrompt =>
      'అధ్యాయాన్ని వివరించడం ప్రారంభించడానికి రికార్డ్ బటన్‌ను నొక్కండి';

  @override
  String get narrationUploading => 'కథనం అప్‌లోడ్ అవుతోంది...';

  @override
  String get narrationUploadSuccess => 'విజయవంతంగా అప్‌లోడ్ చేయబడింది!';

  @override
  String get narrationUploadError => 'అప్‌లోడ్ విఫలమైంది';

  @override
  String get selectNarration => 'నేరేషన్ ఎంచుకోండి';

  @override
  String narratorLabel(String name) {
    return 'వ్యాఖ్యాత: $name';
  }

  @override
  String get noNarrations => 'ఇంకా కథనాలు లేవు';

  @override
  String get firstNarrationPrompt => 'మొదటి ఆడియోబుక్‌ని రికార్డ్ చేయండి!';

  @override
  String get pendingNarrationsEmpty => 'పెండింగ్ కథనాలు లేవు';

  @override
  String get approve => 'ఆమోదించండి';

  @override
  String get nowPlaying => 'ఇప్పుడు ప్లే అవుతోంది';

  @override
  String get sleepTimer => 'స్లీప్ టైమర్';

  @override
  String minutesLabel(int minutes) {
    return '$minutes నిమిషాలు';
  }

  @override
  String get endOfChapter => 'అధ్యాయం ముగింపు';

  @override
  String stopAfterMinutes(int minutes) {
    return '$minutes నిమిషాల తర్వాత ఆపివేయండి';
  }

  @override
  String get newAudioChapter => 'కొత్త ఆడియో చాప్టర్';

  @override
  String get editAudioChapter => 'అధ్యాయాన్ని సవరించండి';

  @override
  String get recordingStatusLabel => 'రికార్డింగ్...';

  @override
  String get recordingCompleteLabel => 'రికార్డింగ్ పూర్తయింది';

  @override
  String get rerecordLabel => 'రీ-రికార్డ్';

  @override
  String get readyToRecordLabel => 'రికార్డ్ చేయడానికి సిద్ధంగా ఉంది';

  @override
  String get startRecordingActionLabel =>
      'రికార్డింగ్ ప్రారంభించడానికి బటన్‌ను నొక్కండి';

  @override
  String get storyFormat => 'కథ ఫార్మాట్';

  @override
  String get writtenStory => 'వ్రాసిన కథ';

  @override
  String get writeText => 'వచనంగా వ్రాయండి';

  @override
  String get audioStory => 'ఆడియో స్టోరీ';

  @override
  String get recordAudio => 'ఆడియోగా రికార్డ్ చేయండి';

  @override
  String get audioStoryInfo =>
      'మీరు మీ కథనాన్ని ఆడియోగా రికార్డ్ చేస్తారు. మీరు మైక్రోఫోన్‌తో ప్రతి అధ్యాయాన్ని చదవవచ్చు.';

  @override
  String get effectRain => 'వర్షం';

  @override
  String get effectThunder => 'ఉరుము';

  @override
  String get effectWind => 'గాలి';

  @override
  String get effectFire => 'అగ్ని';

  @override
  String get effectOcean => 'సముద్ర అలలు';

  @override
  String get effectBirds => 'పక్షులు';

  @override
  String get effectFootsteps => 'అడుగుజాడలు';

  @override
  String get effectDoor => 'తలుపు తెరవడం';

  @override
  String get effectKnock => 'డోర్ నాకింగ్';

  @override
  String get effectGlass => 'గ్లాస్ బ్రేకింగ్';

  @override
  String get effectSuspense => 'సస్పెన్స్';

  @override
  String get effectRomantic => 'రొమాంటిక్';

  @override
  String get effectHappy => 'సంతోషం';

  @override
  String get effectSad => 'విచారకరం';

  @override
  String get effectHorror => 'భయానక';

  @override
  String get effectCrowd => 'గుంపు';

  @override
  String get effectCity => 'నగరం';

  @override
  String get effectForest => 'అడవి';

  @override
  String get anonymousLabel => 'అనామకుడు';

  @override
  String get categoryNature => 'ప్రకృతి';

  @override
  String get categoryAction => 'చర్య';

  @override
  String get categoryMusic => 'సంగీతం';

  @override
  String get categoryAmbience => 'వాతావరణం';

  @override
  String get pleaseEnterChapterTitle => 'దయచేసి అధ్యాయం శీర్షికను నమోదు చేయండి';

  @override
  String get pleaseRecordAudio => 'దయచేసి ఆడియోను రికార్డ్ చేయండి';

  @override
  String get paragraph => 'పేరా';

  @override
  String get noPendingNarrations => 'పెండింగ్ కథనాలు లేవు';

  @override
  String effectsCount(int count) {
    return '$count ప్రభావాలు';
  }

  @override
  String get studioGain => 'లాభం';

  @override
  String get studioReverb => 'రెవెర్బ్';

  @override
  String get studioNoiseReduction => 'నాయిస్ తగ్గింపు';

  @override
  String get micSettings => 'మైక్ సెట్టింగ్‌లు';

  @override
  String get waveform => 'తరంగ రూపం';

  @override
  String get fromYourVoice => 'మీ వాయిస్ నుండి';

  @override
  String get listenNow => 'ఇప్పుడు వినండి';

  @override
  String get minutes => 'నిమిషాలు';

  @override
  String get effectPiano => 'పియానో';

  @override
  String get speed => 'వేగం';

  @override
  String get likeVerb => 'ఇష్టం';

  @override
  String get studioRecording => 'రికార్డింగ్';

  @override
  String get studioPaused => 'పాజ్ చేయబడింది';

  @override
  String get studioResume => 'పునఃప్రారంభించండి';

  @override
  String get studioStop => 'ఆపు';

  @override
  String get studioTrimStart => 'ట్రిమ్ ప్రారంభం';

  @override
  String get studioTrimEnd => 'ట్రిమ్ ఎండ్';

  @override
  String get studioDeleteSegment => 'విభాగాన్ని తొలగించండి';

  @override
  String get studioNoiseRemoval => 'నాయిస్ రిమూవల్';

  @override
  String get studioAudioCleaning => 'ఆడియో క్లీనింగ్';

  @override
  String get studioEffectsLibrary => 'ఎఫెక్ట్స్ లైబ్రరీ';

  @override
  String get authorNote => 'రచయిత యొక్క గమనిక';

  @override
  String get listenAuthorNote => 'రచయిత గమనికను వినండి';

  @override
  String get addToCollection => 'సేకరణకు జోడించండి';

  @override
  String get createCollection => 'సేకరణను సృష్టించండి';

  @override
  String get collectionName => 'సేకరణ పేరు';

  @override
  String get myCollections => 'నా సేకరణలు';

  @override
  String get readyToRecord => 'రికార్డ్ చేయడానికి సిద్ధంగా ఉంది';

  @override
  String get script => 'స్క్రిప్ట్';

  @override
  String get autoScroll => 'ఆటో స్క్రోల్';

  @override
  String get discardRecordingTitle => 'రికార్డింగ్‌ని విస్మరించండి';

  @override
  String get discardRecordingDesc => 'రికార్డింగ్ వివరణను విస్మరించండి';

  @override
  String get uploadSuccess => 'అప్‌లోడ్ విజయం';

  @override
  String uploadFailed(String error) {
    return 'అప్‌లోడ్ విఫలమైంది';
  }

  @override
  String get narrationPublishedTitle => 'కథనం ప్రచురించబడింది';

  @override
  String get narrationPublishedDesc => 'కథనం ప్రచురించబడిన వివరణ';

  @override
  String get micPermissionRequired => 'మైక్రోఫోన్ అనుమతి అవసరం';

  @override
  String get giftLabel => 'బహుమతి లేబుల్';

  @override
  String get bookmark => 'బుక్‌మార్క్';

  @override
  String get bookmarkAdded => 'బుక్‌మార్క్ జోడించబడింది';

  @override
  String get bookmarkRemoved => 'బుక్‌మార్క్ తీసివేయబడింది';

  @override
  String get selectGift => 'బహుమతిని ఎంచుకోండి';

  @override
  String giftSent(String name) {
    return 'దీనికి బహుమతి పంపబడింది: $name';
  }

  @override
  String get premiumListening => 'ప్రీమియం వినడం';

  @override
  String get noCollectionsYet => 'ఇంకా కలెక్షన్లు లేవు.';

  @override
  String get createFirstCollection => 'మీ మొదటి సేకరణను సృష్టించండి!';

  @override
  String storiesCount(int count) {
    return '$count కథలు';
  }

  @override
  String get addedToCollection => 'సేకరణకు జోడించబడింది';

  @override
  String get removedFromCollection => 'సేకరణ నుండి తీసివేయబడింది';

  @override
  String get reviewRecording => 'రివ్యూ రికార్డింగ్';

  @override
  String get rerecord => 'రీరికార్డ్';

  @override
  String get exitRecordingTitle => 'రికార్డింగ్ నుండి నిష్క్రమించండి';

  @override
  String get exitRecordingMessage => 'రికార్డింగ్ సందేశం నుండి నిష్క్రమించండి';

  @override
  String get effectAdded => 'ప్రభావం జోడించబడింది';

  @override
  String get cutRegions => 'ప్రాంతాలను కత్తిరించండి';

  @override
  String get recording => 'రికార్డింగ్';

  @override
  String get ready => 'సిద్ధంగా ఉంది';

  @override
  String get voiceNote => 'వాయిస్ నోట్';

  @override
  String get ecoCancellation => 'పర్యావరణ రద్దు';

  @override
  String get audioCompression => 'ఆడియో కంప్రెషన్';

  @override
  String get scriptReading => 'చదవడం';

  @override
  String get scriptWriting => 'రాయడం';

  @override
  String get scriptWritingHint => 'స్క్రిప్ట్ రైటింగ్ సూచన';

  @override
  String get enterScriptHint => 'స్క్రిప్ట్ సూచనను నమోదు చేయండి';

  @override
  String get audioEditor => 'ఆడియో ఎడిటర్';

  @override
  String get trimAudio => 'ఆడియోను కత్తిరించండి';

  @override
  String get audioEffects => 'ఆడియో ప్రభావాలు';

  @override
  String get fadeEffects => 'ఫేడ్ ఎఫెక్ట్స్';

  @override
  String get backgroundMusic => 'నేపథ్య సంగీతం';

  @override
  String get noiseReduction => 'నాయిస్ తగ్గింపు';

  @override
  String get bassBoost => 'బాస్ బూస్ట్';

  @override
  String get reverb => 'రెవెర్బ్';

  @override
  String get duration => 'వ్యవధి';

  @override
  String get applyChanges => 'మార్పులను వర్తింపజేయండి';

  @override
  String get bgMusicRain => 'వర్షం';

  @override
  String get bgMusicForest => 'అడవి';

  @override
  String get bgMusicPiano => 'పియానో';

  @override
  String get bgMusicLofi => 'లోఫీ';

  @override
  String get bgMusicOcean => 'మహాసముద్రం';

  @override
  String get bgMusicCafe => 'కేఫ్';

  @override
  String get equalizer => 'ఈక్వలైజర్';

  @override
  String get bass => 'బాస్';

  @override
  String get treble => 'ట్రిబుల్';

  @override
  String get reset => 'రీసెట్ చేయండి';

  @override
  String get addBookmark => 'బుక్‌మార్క్‌ని జోడించండి';

  @override
  String get bookmarks => 'బుక్‌మార్క్‌లు';

  @override
  String get noBookmarks => 'ఇంకా బుక్‌మార్క్‌లు లేవు.';

  @override
  String get downloadForOffline => 'ఆఫ్‌లైన్‌లో డౌన్‌లోడ్ చేయండి';

  @override
  String get downloading => 'డౌన్‌లోడ్ చేస్తోంది...';

  @override
  String get deleteDownload => 'డౌన్‌లోడ్‌ను తొలగించండి';

  @override
  String get deleteDownloadConfirm => 'డౌన్‌లోడ్‌ని తొలగించండి నిర్ధారించండి';

  @override
  String get shareAtTime => 'సమయానికి షేర్ చేయండి';

  @override
  String get searchWord => 'శోధన పదం';

  @override
  String get chapterTitle => 'అధ్యాయం శీర్షిక';

  @override
  String get apply => 'దరఖాస్తు చేసుకోండి';

  @override
  String get maxDistance => 'గరిష్ట దూరం';

  @override
  String get defaultUserName => 'వినియోగదారు';

  @override
  String get insufficientCoinsForSuperLike =>
      'ఎడిటర్ ఎంపిక కోసం తగినంత నాణేలు లేవు!';

  @override
  String get km => 'కి.మీ';

  @override
  String get storyNotFound => 'కథ దొరకలేదు';

  @override
  String get continueListening => 'వినడం కొనసాగించండి';

  @override
  String get continueReadingPrefix => 'మీరు ఎక్కడ వదిలారు:';

  @override
  String get startListening => 'వినడం ప్రారంభించండి';

  @override
  String get minutesAbbr => 'నిమి';

  @override
  String get audioNote => 'ఆడియో గమనిక';

  @override
  String get commentAction => 'వ్యాఖ్యానించండి';

  @override
  String get commentNotificationTitle => 'మీ కథనంపై కొత్త వ్యాఖ్య! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username ఒక కోట్‌పై వ్యాఖ్యానించారు: \"$username\"';
  }

  @override
  String get tokenError => 'టోకెన్ సమాచారం అందుబాటులో లేదు.';

  @override
  String get socialLikeNotifTitle => 'కొత్త ఇష్టం';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name మీ పోస్ట్‌ను ఇష్టపడ్డారు: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'కొత్త ప్రత్యుత్తరం';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name మీ పోస్ట్‌కి ప్రత్యుత్తరం ఇచ్చారు: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'కోట్ చేయబడింది';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name మీ పోస్ట్‌ని కోట్ చేసారు: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'మళ్లీ పోస్ట్ చేయబడింది';

  @override
  String socialRepostNotifBody(String name) {
    return '$name మీ పోస్ట్‌ని మళ్లీ పోస్ట్ చేసారు.';
  }

  @override
  String get codexCoinRateTR => '1 కోడెక్స్ కాయిన్ = 3.00 TL';

  @override
  String get codexCoinRateUSD => '1 కోడెక్స్ కాయిన్ = 0.20';

  @override
  String codexCoinLabel(int amount) {
    return 'మొత్తం కోడెక్స్ కాయిన్';
  }

  @override
  String get adminPanelSubtitle => 'నిర్వహణ మరియు సెట్టింగులు';

  @override
  String get loginRequired => 'దయచేసి లాగిన్ చేయండి';

  @override
  String get noDrafts => 'చిత్తుప్రతులు కనుగొనబడలేదు.';

  @override
  String get defaultShareText => 'కోడెక్స్ కథల నుండి కోట్...';

  @override
  String get requiredField => 'ఈ ఫీల్డ్ అవసరం';

  @override
  String get passwordMismatch => 'పాస్‌వర్డ్‌లు సరిపోలడం లేదు';

  @override
  String get other => 'ఇతర';

  @override
  String get postUpdated => 'పోస్ట్ నవీకరించబడింది!';

  @override
  String get commentDeleted => 'వ్యాఖ్య తొలగించబడింది!';

  @override
  String get editComment => 'వ్యాఖ్యను సవరించండి';

  @override
  String get commentUpdated => 'వ్యాఖ్య నవీకరించబడింది!';

  @override
  String get userBlockedYou => 'ఈ వినియోగదారు మిమ్మల్ని బ్లాక్ చేసారు';

  @override
  String get unblock => 'అన్‌బ్లాక్ చేయండి';

  @override
  String get premiumSubscription => 'కోడెక్స్ ప్రీమియం';

  @override
  String get premiumActive => 'యాక్టివ్';

  @override
  String get premiumFeatureNoAds => 'ప్రకటన రహిత అనుభవం';

  @override
  String get premiumFeatureMonthlyCoins => 'ప్రతి నెల 45 కోడెక్స్ నాణేలు';

  @override
  String get premiumFeatureBadge => 'ప్రత్యేకమైన ప్రీమియం బ్యాడ్జ్';

  @override
  String premiumExpiryDate(String date) {
    return 'గడువు ముగుస్తుంది: $date';
  }

  @override
  String get purchaseButton => 'కొనుగోలు';

  @override
  String get restorePurchases => 'కొనుగోళ్లను పునరుద్ధరించండి';

  @override
  String get coinPackageSubtitle => 'కోడెక్స్ కాయిన్ ప్యాకేజీ';

  @override
  String get premiumActivated => 'ప్రీమియం సభ్యత్వం సక్రియం చేయబడింది! 🎉';

  @override
  String get giftReceivedTitle => 'బహుమతి అందుకుంది! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName మీకు \'$senderName\' కోసం $senderName నాణేలను పంపారు!';
  }

  @override
  String get giftSentTitle => 'బహుమతి పంపబడింది ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'మీరు రచయిత $amountకి $amount నాణేలను పంపారు.';
  }

  @override
  String get premiumActiveTitle => 'ప్రీమియం యాక్టివ్! 🌟';

  @override
  String get premiumActiveBody =>
      'మీ కోడెక్స్ ప్రీమియం సభ్యత్వం విజయవంతంగా సక్రియం చేయబడింది. ధన్యవాదాలు!';

  @override
  String get coinsLoadedTitle => 'నాణేలు లోడ్ చేయబడ్డాయి 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount నాణేలు మీ ఖాతాకు జోడించబడ్డాయి. సంతోషంగా చదవండి!';
  }

  @override
  String get editorsChoiceDesc => 'తప్పక చదవండి, ఖచ్చితంగా తనిఖీ చేయండి';

  @override
  String get channels => 'ఛానెల్‌లు';

  @override
  String get createChannel => 'ఛానెల్‌ని సృష్టించండి';

  @override
  String get channelDesc => 'వివరణ';

  @override
  String get channelNameHint => 'ఉదా: బుక్ క్లబ్';

  @override
  String get joinChannel => 'ఛానెల్‌లో చేరండి';

  @override
  String get channelMembers => 'సభ్యులు';

  @override
  String get noChannels => 'ఇంకా ఛానెల్‌లు లేవు. ఒకదాన్ని సృష్టించండి!';

  @override
  String get createChannelTitle => 'ఛానెల్‌ని సృష్టించండి';

  @override
  String get noPinnedMessages => 'పిన్ చేసిన సందేశాలు లేవు.';

  @override
  String pinnedBy(String senderName) {
    return '$senderName ద్వారా పిన్ చేయబడింది';
  }

  @override
  String slowModeActive(int seconds) {
    return 'స్లో మోడ్ సక్రియంగా ఉంది. దయచేసి ${seconds}s వేచి ఉండండి.';
  }

  @override
  String get uploadingMedia => 'మీడియాను అప్‌లోడ్ చేస్తోంది...';

  @override
  String get shareImage => 'చిత్రాన్ని భాగస్వామ్యం చేయండి';

  @override
  String get shareVideo => 'వీడియోను భాగస్వామ్యం చేయండి';

  @override
  String get camera => 'కెమెరా';

  @override
  String get moderationSettings => 'మోడరేషన్ సెట్టింగ్‌లు';

  @override
  String get slowMode => 'స్లో మోడ్';

  @override
  String slowModeCooldownDesc(int seconds) {
    return 'సందేశాల మధ్య ${seconds}s నిరీక్షణ సమయం';
  }

  @override
  String get selectDuration => 'వ్యవధిని ఎంచుకోండి';

  @override
  String userMutedFor(String duration) {
    return 'వినియోగదారు $duration కోసం మ్యూట్ చేయబడ్డారు';
  }

  @override
  String get myProfile => 'నా ప్రొఫైల్';

  @override
  String get promoteToAdmin => 'అడ్మిన్‌గా ప్రమోట్ చేయండి';

  @override
  String get demoteAdmin => 'అడ్మిన్‌ని తీసివేయండి';

  @override
  String get muteUser => 'మ్యూట్ చేయండి';

  @override
  String get kick => 'తన్నండి';

  @override
  String get ban => 'నిషేధించండి';

  @override
  String get unpinMessage => 'సందేశాన్ని అన్‌పిన్ చేయండి';

  @override
  String get pinMessage => 'సందేశాన్ని పిన్ చేయండి';

  @override
  String welcomeToRoom(String roomName) {
    return '#$roomName గదికి స్వాగతం!';
  }

  @override
  String get startConversation => 'సంభాషణను ప్రారంభించండి.';

  @override
  String get typeToSearch => 'శోధించడానికి టైప్ చేయండి';

  @override
  String noResultsFor(String query) {
    return '\"$query\" కోసం ఫలితాలు లేవు';
  }

  @override
  String get changePassword => 'పాస్‌వర్డ్ మార్చండి';

  @override
  String get oldPassword => 'పాత పాస్‌వర్డ్';

  @override
  String get newPassword => 'కొత్త పాస్‌వర్డ్';

  @override
  String get passwordRequired => 'పాస్‌వర్డ్ అవసరం';

  @override
  String get incorrectPassword => 'పాస్‌వర్డ్ తప్పు';

  @override
  String get passwordUpdated => 'పాస్‌వర్డ్ విజయవంతంగా నవీకరించబడింది';

  @override
  String enterRoomPassword(String roomName) {
    return '#$roomName కోసం పాస్‌వర్డ్‌ని నమోదు చేయండి';
  }

  @override
  String get textChannels => 'టెక్స్ట్ ఛానెల్‌లు';

  @override
  String get createTextChannel => 'టెక్స్ట్ ఛానెల్‌ని సృష్టించండి';

  @override
  String get textChannel => 'టెక్స్ట్ ఛానెల్';

  @override
  String get lockedChannel => 'లాక్ చేయబడిన ఛానెల్ (ఎన్‌క్రిప్టెడ్)';

  @override
  String get editChannel => 'ఛానెల్‌ని సవరించండి';

  @override
  String get channelDescription => 'ఛానెల్ వివరణ';

  @override
  String get members => 'సభ్యులు';

  @override
  String get online => 'ఆన్‌లైన్‌లో';

  @override
  String get offline => 'ఆఫ్‌లైన్';

  @override
  String get owner => 'యజమాని';

  @override
  String get admin => 'అడ్మిన్';

  @override
  String slowModeDesc(int seconds) {
    return 'సభ్యులు ప్రతి $seconds సెకన్లకు సందేశం పంపగలరు.';
  }

  @override
  String get channelCreated => 'ఛానెల్ విజయవంతంగా సృష్టించబడింది';

  @override
  String get channelDeleted => 'ఛానెల్ తొలగించబడింది';

  @override
  String get deleteChannelConfirm =>
      'మీరు ఖచ్చితంగా ఈ ఛానెల్‌ని తొలగించాలనుకుంటున్నారా? రద్దు చేయడం సాధ్యం కాదు.';

  @override
  String get leaveChannelConfirm =>
      'మీరు ఖచ్చితంగా ఈ ఛానెల్ నుండి నిష్క్రమించాలనుకుంటున్నారా?';

  @override
  String get messagePinned => 'సందేశం పిన్ చేయబడింది';

  @override
  String get messageUnpinned => 'సందేశం అన్‌పిన్ చేయబడింది';

  @override
  String get searchChannels => 'ఛానెల్‌లను శోధించండి';

  @override
  String get searchMembers => 'సభ్యులను శోధించండి';

  @override
  String get noMembers => 'సభ్యులు కనుగొనబడలేదు';

  @override
  String get gallery => 'గ్యాలరీ';

  @override
  String get copyText => 'వచనాన్ని కాపీ చేయండి';

  @override
  String get readingListCreated => 'పఠన జాబితా సృష్టించబడింది';

  @override
  String get readingListDeleted => 'పఠన జాబితా తొలగించబడింది';

  @override
  String get addToReadingList => 'పఠన జాబితాకు జోడించండి';

  @override
  String get createReadingList => 'పఠన జాబితాను సృష్టించండి';

  @override
  String get publicList => 'పబ్లిక్';

  @override
  String get privateList => 'ప్రైవేట్ జాబితా';

  @override
  String get emptyReadingList => 'ఈ పఠన జాబితా ఖాళీగా ఉంది';

  @override
  String get join => 'చేరండి';

  @override
  String get required => 'అవసరం';

  @override
  String get closeSearch => 'శోధనను మూసివేయండి';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'నేను కోడెక్స్‌లో చేసిన రీడింగ్ లిస్ట్ \'$listName\'ని చూడండి! $listName గొప్ప కథనాలను కలిగి ఉంది.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'నా కోడెక్స్ పఠన జాబితా: $listName';
  }

  @override
  String get noReadingListsCreated => 'మీరు ఇంకా ఏ జాబితాలను సృష్టించలేదు.';

  @override
  String get noPublicReadingLists =>
      'ఈ వినియోగదారు కోసం పబ్లిక్ జాబితాలు లేవు.';

  @override
  String get untitledCollection => 'పేరులేని సేకరణ';

  @override
  String get shareList => 'భాగస్వామ్య జాబితా';

  @override
  String get addMembers => 'సభ్యులను జోడించండి';

  @override
  String get broadcastChannel => 'ప్రసార ఛానెల్';

  @override
  String get broadcastRoom => 'ప్రసార గది';

  @override
  String get onlyAdminsCanPostInRoom =>
      'నిర్వాహకులు మాత్రమే ఈ గదిలో పోస్ట్ చేయగలరు.';

  @override
  String get roomCapacity => 'గది సామర్థ్యం';

  @override
  String get unlimited => 'అపరిమిత';

  @override
  String usersCount(int count) {
    return '$count వినియోగదారులు';
  }

  @override
  String get roomFull => 'రూమ్ ఫుల్';

  @override
  String get joinRoom => 'గదిలో చేరండి';

  @override
  String chapterAge(String age) {
    return 'అధ్యాయం $age';
  }

  @override
  String get synopsis => 'సారాంశం';

  @override
  String get nextBook => 'తదుపరి పుస్తకం';

  @override
  String get currentlyReading => 'ప్రస్తుతం చదువుతోంది';

  @override
  String get editorsChoiceAction => 'ఎడిటర్ ఎంపిక';

  @override
  String matchScore(int score) {
    return '%$score మ్యాచ్';
  }

  @override
  String get nearby => 'సమీపంలో';

  @override
  String get editMatchProfile => 'మ్యాచ్ ప్రొఫైల్‌ను సవరించండి';

  @override
  String get photosMax5 => 'ఫోటోలు (గరిష్టంగా 6)';

  @override
  String get booksReadCount => 'పుస్తకాలు చదివారు';

  @override
  String get favoriteBook => 'ఇష్టమైన పుస్తకం';

  @override
  String get top10Books => 'ఇష్టమైన పుస్తకాలు';

  @override
  String get bookLabel => 'పుస్తకం';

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
  String get publishedANewStory => 'కొత్త కథనాన్ని ప్రచురించింది';

  @override
  String get publishedANewChapter => 'కొత్త అధ్యాయాన్ని ప్రచురించింది';

  @override
  String get codexChatTitle => 'కోడెక్స్‌తో చాట్ చేయండి';

  @override
  String get codexChatSubtitle => 'పాత్రలతో చాట్ చేయండి';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'కోడెక్స్‌ని సిద్ధం చేస్తోంది...';

  @override
  String get codexActivate => 'కోడెక్స్‌ని సక్రియం చేయండి';

  @override
  String get codexLoadingInfo =>
      'కోడెక్స్ ఇంజిన్‌ను డౌన్‌లోడ్ చేస్తోంది (~2.5 GB). ఇది పూర్తిగా ఆఫ్‌లైన్‌లో ఉపయోగించడానికి ఒక-పర్యాయ ప్రక్రియ.';

  @override
  String get codexFirstTimeInfo =>
      'ఈ అక్షరంతో చాట్ చేయడానికి, నేను కోడెక్స్ ఇంజిన్‌ని మీ ఫోన్‌కి డౌన్‌లోడ్ చేసుకోవాలి (~2.5 GB). డౌన్‌లోడ్ చేసిన తర్వాత, ఇది 100% ఆఫ్‌లైన్‌లో పని చేస్తుంది.';

  @override
  String get stopDownload => 'డౌన్‌లోడ్ ఆపండి';

  @override
  String get codexOfflineSupport =>
      'డౌన్‌లోడ్ చేసిన తర్వాత ఇంటర్నెట్ అవసరం లేదు';

  @override
  String get poweredByCodex => 'కోడెక్స్ ద్వారా ఆధారితం';

  @override
  String get aboutCodex => 'కోడెక్స్ గురించి';

  @override
  String get codexDescription =>
      'కోడెక్స్ అనేది కోడెక్స్ స్టోరీ కోసం ప్రత్యేకంగా అభివృద్ధి చేయబడిన యాజమాన్య AI ఇంజిన్. అన్ని ప్రాసెసింగ్ మీ పరికరంలో నేరుగా జరుగుతుంది.';

  @override
  String get codexLabelEngine => '🚀 ఇంజిన్';

  @override
  String get codexLabelPrivacy => '🔒 గోప్యత';

  @override
  String get codexLabelInternet => '🌐 ఇంటర్నెట్';

  @override
  String get codexLabelChat => '💬 చాట్';

  @override
  String get codexStatusUnlimitedChat => 'అపరిమిత సందేశం';

  @override
  String get codexStatusPrivacyInfo => 'డేటా ఎప్పటికీ పరికరాన్ని వదిలివేయదు';

  @override
  String get codexStatusNoInternet => 'అవసరం లేదు (పూర్తి ఆఫ్‌లైన్)';

  @override
  String get codexStatusCheckingDevice => 'పరికరాన్ని తనిఖీ చేస్తోంది...';

  @override
  String get codexStatusCheckingModel => 'మోడల్ ఫైల్‌ని తనిఖీ చేస్తోంది...';

  @override
  String get codexStatusLoadingContext =>
      'అధ్యాయాలు మరియు పాత్ర సందర్భం లోడ్ అవుతోంది...';

  @override
  String get codexStatusStartingSession =>
      'క్యారెక్టర్ సెషన్‌ను ప్రారంభిస్తోంది...';

  @override
  String get codexToChatWith => 'చాట్ చేయడానికి';

  @override
  String codexChatHint(String characterName) {
    return '$characterNameతో మాట్లాడండి...';
  }

  @override
  String get codexModelNotReady =>
      'మోడల్ ఫైల్ కనుగొనబడలేదు. దయచేసి ముందుగా డౌన్‌లోడ్ చేసుకోండి.';

  @override
  String get storyWorldTitle => 'కథా ప్రపంచం';

  @override
  String get charactersTab => 'పాత్రలు';

  @override
  String get glossaryTab => 'పదకోశం';

  @override
  String get timelineTab => 'కాలక్రమం';

  @override
  String get factionsTab => 'వర్గాలు';

  @override
  String get worldMapTab => 'ప్రపంచ పటం';

  @override
  String get relationMapTab => 'రిలేషన్ మ్యాప్';

  @override
  String get factionName => 'ఫ్యాక్షన్ పేరు';

  @override
  String get factionMotto => 'నినాదం';

  @override
  String get factionMottoHint => 'ఉదా: ఐక్యత బలం...';

  @override
  String get factionDescription => 'వివరణ';

  @override
  String get factionColor => 'రంగు';

  @override
  String get factionMembers => 'సభ్యులు';

  @override
  String get addFaction => 'ఫ్యాక్షన్ జోడించండి';

  @override
  String get editFaction => 'ఫ్యాక్షన్‌ని సవరించండి';

  @override
  String get noFactionsYet => 'ఇంకా వర్గాలు ఏవీ జోడించబడలేదు.';

  @override
  String get selectMembers => 'సభ్యులను ఎంచుకోండి';

  @override
  String memberCount(int count) {
    return '$count సభ్యులు';
  }

  @override
  String get addRelation => 'సంబంధాన్ని జోడించండి';

  @override
  String get editRelation => 'సంబంధాన్ని సవరించండి';

  @override
  String get relationType => 'టైప్ చేయండి';

  @override
  String get relationRomantic => '❤️ రొమాంటిక్';

  @override
  String get relationEnemy => '⚔️ శత్రువు';

  @override
  String get relationFamily => '👨‍👩‍👧 కుటుంబం';

  @override
  String get relationAlly => '🤝 మిత్రుడు';

  @override
  String get relationRival => '🔥 ప్రత్యర్థి';

  @override
  String get relationMentor => '🎓 గురువు';

  @override
  String get relationBetrayal => '💔 ద్రోహం';

  @override
  String get relationServant => '🛡️ సేవకుడు';

  @override
  String get relationPolitical => '🏛️ రాజకీయ';

  @override
  String get relationMysterious => '❓ మిస్టీరియస్';

  @override
  String get relationDescription => 'వివరణ';

  @override
  String get relationStrength => 'సంబంధం బలం';

  @override
  String get relationDirection => 'దిశ';

  @override
  String get oneWay => 'వన్ వే';

  @override
  String get twoWay => 'రెండు మార్గం';

  @override
  String get showAll => 'అన్నీ';

  @override
  String get connections => 'కనెక్షన్లు';

  @override
  String get noRelationsYet => 'ఇంకా పాత్ర సంబంధాలు ఏవీ జోడించబడలేదు.';

  @override
  String get selectCharacter => 'అక్షరాన్ని ఎంచుకోండి';

  @override
  String get fromCharacter => 'నుండి';

  @override
  String get toCharacter => 'కు';

  @override
  String get characterStatus => 'స్థితి';

  @override
  String get statusAlive => 'సజీవంగా';

  @override
  String get statusDead => 'చనిపోయింది';

  @override
  String get statusMissing => 'తప్పిపోయింది';

  @override
  String get statusUnknown => 'తెలియదు';

  @override
  String get firstAppearance => 'మొదటి ప్రదర్శన';

  @override
  String get firstAppearanceHint => 'ఉదా: అధ్యాయం 3';

  @override
  String get personalityTraits => 'వ్యక్తిత్వ లక్షణాలు';

  @override
  String get addTrait => 'లక్షణాన్ని జోడించండి';

  @override
  String get traitName => 'లక్షణం పేరు';

  @override
  String get traitNameHint => 'ఉదా: ధైర్యం';

  @override
  String get traitValue => 'విలువ (1-10)';

  @override
  String get characterGallery => 'క్యారెక్టర్ గ్యాలరీ';

  @override
  String get addImage => 'చిత్రాన్ని జోడించండి';

  @override
  String get characterProfile => 'పాత్ర ప్రొఫైల్';

  @override
  String get worldMap => 'ప్రపంచ పటం';

  @override
  String get uploadMap => 'మ్యాప్‌ని అప్‌లోడ్ చేయండి';

  @override
  String get addPin => 'పిన్ జోడించండి';

  @override
  String get editPin => 'పిన్‌ని సవరించండి';

  @override
  String get pinTitle => 'స్థానం పేరు';

  @override
  String get pinDescription => 'స్థాన వివరణ';

  @override
  String get noPinsYet => 'ఇంకా పిన్‌లు జోడించబడలేదు.';

  @override
  String get noMapYet => 'ప్రపంచ పటం ఇంకా అప్‌లోడ్ చేయబడలేదు.';

  @override
  String get tapToAddPin => 'పిన్‌ను జోడించడానికి మ్యాప్‌పై నొక్కండి';

  @override
  String get authorControls => 'రచయిత నియంత్రణలు';

  @override
  String get visibilitySettings => 'విజిబిలిటీ సెట్టింగ్‌లు';

  @override
  String get hideItem => 'దాచు';

  @override
  String get showItem => 'చూపించు';

  @override
  String get spoilerProtection => 'స్పాయిలర్ రక్షణ';

  @override
  String get visibleAfterChapter => 'అధ్యాయం తర్వాత కనిపిస్తుంది';

  @override
  String get worldStats => 'ప్రపంచ గణాంకాలు';

  @override
  String get hiddenItems => 'దాచిన అంశాలు';

  @override
  String get visibleItems => 'కనిపించే అంశాలు';

  @override
  String get exploreWorld => 'ప్రపంచాన్ని అన్వేషించండి';

  @override
  String get worldBuilding => 'ప్రపంచ భవనం';

  @override
  String get noContentYet => 'ఇంకా కంటెంట్ జోడించబడలేదు.';

  @override
  String get writeToCreateStory => 'కథను రూపొందించడానికి వ్రాయండి';

  @override
  String get recordToCreateStory => 'కథను రూపొందించడానికి రికార్డ్ చేయండి';

  @override
  String get voiceNoteManagementDesc =>
      'మీ కథనానికి వాయిస్ నోట్ జోడించబడింది. మీరు ఏమి చేయాలనుకుంటున్నారు?';

  @override
  String get draftAutoLoaded => 'చిత్తుప్రతి స్వయంచాలకంగా లోడ్ చేయబడింది';

  @override
  String get draftFound => 'డ్రాఫ్ట్ కనుగొనబడింది';

  @override
  String get draftRestoreQuestion =>
      'మీరు సేవ్ చేయని చిత్తుప్రతిని కలిగి ఉన్నారు. మీరు దీన్ని లోడ్ చేయాలనుకుంటున్నారా?';

  @override
  String get noDelete => 'లేదు, తొలగించు';

  @override
  String get yesLoad => 'అవును, లోడ్ చేయండి';

  @override
  String get selectHint => 'ఎంచుకోండి...';

  @override
  String get currentMembers => 'ప్రస్తుత సభ్యులు';

  @override
  String get charactersCount => 'అక్షరాలను లెక్కించండి';

  @override
  String get wordCountLabel => 'పదాలను లెక్కించండి';

  @override
  String get overview => 'అవలోకనం';

  @override
  String get analytics => 'విశ్లేషణలు';

  @override
  String get quickLook => 'త్వరిత లుక్';

  @override
  String get likesNoun => 'ఇష్టపడ్డారు';

  @override
  String get commentsNoun => 'వ్యాఖ్యలు';

  @override
  String get libraryNoun => 'లైబ్రరీ';

  @override
  String get authorNoteTab => 'రచయిత యొక్క గమనిక';

  @override
  String get storyTip => 'కథ చిట్కా';

  @override
  String get dashboardAuthorNoteDesc =>
      'మీ కవర్ చిత్రం అధిక నాణ్యతతో ఉందని నిర్ధారించుకోండి. పాఠకులు ఆకర్షణీయమైన కవర్‌లపై 40% ఎక్కువ క్లిక్ చేస్తారు.';

  @override
  String get formatInteractive => 'ఇంటరాక్టివ్ స్టోరీ';

  @override
  String get formatStandard => 'ప్రామాణికం';

  @override
  String get interactiveStoryDesc =>
      'రీడర్ ఎంపికల ఆధారంగా బ్రాంచ్ పాత్‌లు మరియు విభిన్న ముగింపులతో ఇంటరాక్టివ్ ఫిక్షన్‌ని సృష్టించండి.';

  @override
  String get standardStoryDesc =>
      'అధ్యాయాల వారీగా వ్రాసిన సాంప్రదాయ సరళ పఠన అనుభవం.';

  @override
  String get nodes => 'నోడ్స్';

  @override
  String get roadmap => 'రోడ్‌మ్యాప్';

  @override
  String get howToWriteInteractive => 'ఇంటరాక్టివ్ కథను ఎలా వ్రాయాలి?';

  @override
  String get howToWriteStep1Title => 'ప్రారంభ నోడ్‌ని సృష్టించండి';

  @override
  String get howToWriteStep1Desc =>
      'మీరు జోడించిన మొదటి నోడ్ కథ యొక్క ఎంట్రీ పాయింట్ అవుతుంది.';

  @override
  String get howToWriteStep2Title => 'స్టోరీ టెక్స్ట్ వ్రాయండి';

  @override
  String get howToWriteStep2Desc => 'నోడ్ లోపల రీడర్ చూసే పేరాలను వ్రాయండి.';

  @override
  String get howToWriteStep3Title => 'నిర్ణయ ఎంపికలను జోడించండి';

  @override
  String get howToWriteStep3Desc =>
      'రీడర్ కోసం \'ఎడమవైపు వెళ్లు\', \'కుడివైపు వెళ్లు\' వంటి బటన్లను జోడించండి.';

  @override
  String get howToWriteStep4Title => 'నోడ్‌లను ఒకదానితో ఒకటి లింక్ చేయండి';

  @override
  String get howToWriteStep4Desc =>
      'ప్రతి నిర్ణయం ఏ నోడ్‌కు దారితీస్తుందో ఎంచుకోండి.';

  @override
  String get howToWriteStep5Title => 'ముగింపు పాయింట్లను సెట్ చేయండి';

  @override
  String get howToWriteStep5Desc =>
      'కథ ముగిసే చోట నోడ్‌లను \'ఎండ్ పాయింట్\'గా గుర్తించండి.';

  @override
  String get gotItClose => 'అర్థమైంది, దగ్గరగా';

  @override
  String get totalNodes => 'మొత్తం నోడ్స్';

  @override
  String get endPoints => 'ముగింపు పాయింట్లు';

  @override
  String get noChoiceNodes => 'ఎంపికలు లేవు';

  @override
  String get unlinkedOptions => 'అన్‌లింక్ చేయబడింది';

  @override
  String get fullyLinked => 'పూర్తిగా లింక్ చేయబడింది';

  @override
  String get missingLink => 'లింక్ లేదు';

  @override
  String get noOptions => 'ఎంపికలు లేవు';

  @override
  String get endNode => 'ముగింపు నోడ్';

  @override
  String get unlinked => 'అన్‌లింక్ చేయబడింది';

  @override
  String get notSet => 'సెట్ చేయబడలేదు';

  @override
  String nodeOptions(int count) {
    return 'ఎంపికలు: $count';
  }

  @override
  String get deleteNodeWarning =>
      'మీరు ఖచ్చితంగా ఈ నోడ్‌ని మరియు దాని లింక్ చేసిన ఎంపికలను తొలగించాలనుకుంటున్నారా?';

  @override
  String get treeStartNode => 'నోడ్‌ని ప్రారంభించండి';

  @override
  String get treeNormalNode => 'రెగ్యులర్ నోడ్';

  @override
  String get treeEndNode => 'ముగింపు నోడ్';

  @override
  String get treeWarning => 'లేదు/లోపం';

  @override
  String routeTo(String target) {
    return 'లక్ష్యం: $target';
  }

  @override
  String get nodeEditor => 'నోడ్ ఎడిటర్';

  @override
  String get addNode => 'కొత్త నోడ్‌ని జోడించండి';

  @override
  String get editNode => 'నోడ్‌ని సవరించండి';

  @override
  String get nodeTitle => 'నోడ్ శీర్షిక';

  @override
  String get nodeContent => 'కథ కంటెంట్';

  @override
  String get nodeTitleHint => 'ఉదా: ది డార్క్ ఫారెస్ట్';

  @override
  String get nodeContentHint =>
      'కథ యొక్క ఈ భాగంలో ఏమి జరుగుతుంది? సన్నివేశాన్ని వివరించండి...';

  @override
  String get nodeIsEnd => 'ఇది END పాయింట్ కాదా?';

  @override
  String get nodeIsEndDesc =>
      'ఎంచుకున్నట్లయితే, ఎంపికలు ఇవ్వబడవు మరియు కథ ఇక్కడ ముగుస్తుంది.';

  @override
  String get options => 'ఎంపికలు';

  @override
  String get addOption => 'ఎంపికను జోడించండి';

  @override
  String get optionTextHint => 'ఉదా: అడవిలోకి లోతుగా వెళ్లండి';

  @override
  String get targetNodeNotSet => 'టార్గెట్ నోడ్ సెట్ చేయబడలేదు';

  @override
  String targetNodeSet(String target) {
    return 'లక్ష్యం: $target';
  }

  @override
  String get selectTargetNode => 'టార్గెట్ నోడ్‌ని ఎంచుకోండి';

  @override
  String get nodeStartStart => 'ప్రారంభించండి';

  @override
  String nodeTransitions(int count) {
    return 'దశ $count';
  }

  @override
  String get decisionRequired => 'నిర్ణయం అవసరం:';

  @override
  String get noOptionForReader => 'ఇక్కడ రీడర్ కోసం ఎంపికలు ఏవీ జోడించబడలేదు.';

  @override
  String get optionNotLinked => 'ఈ ఎంపిక ఇంకా ఏ నోడ్‌కి లింక్ చేయబడలేదు!';

  @override
  String get storyEnd => 'ముగింపు';

  @override
  String storyEndSteps(int count) {
    return 'మీరు ఈ ముగింపుని $count దశల్లో చేరుకున్నారు!';
  }

  @override
  String get storyEndChoices => 'మీ ఎంపికలు మిమ్మల్ని ఈ ముగింపుకు నడిపించాయి.';

  @override
  String get playAgainDiff => 'విభిన్న ఎంపికలతో మళ్లీ ఆడండి';

  @override
  String get badgeInteractive => 'ఇంటరాక్టివ్';

  @override
  String get badgeDuet => 'డ్యూయెట్';

  @override
  String get badgeAudioBook => 'ఆడియోబుక్';

  @override
  String get likeLoginRequired => 'మీరు లైక్ చేయడానికి లాగిన్ అవ్వాలి.';

  @override
  String get giftLoginRequired => 'బహుమతిని పంపడానికి మీరు లాగిన్ అవ్వాలి.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount నాణేలు రచయితకు పంపబడ్డాయి! ధన్యవాదాలు 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'బహుమతిని పంపడంలో విఫలమైంది: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'లోపం సంభవించింది: $error';
  }

  @override
  String get targetNodeNotFound => 'లక్ష్య నోడ్ కనుగొనబడలేదు.';

  @override
  String get noDataFound => 'డేటా ఏదీ కనుగొనబడలేదు.';

  @override
  String get goBack => 'వెనక్కి వెళ్ళు';

  @override
  String welcomeUser(String name) {
    return 'స్వాగతం, $name';
  }

  @override
  String get writeJourneyReady =>
      'మీ రచయితత్వ ప్రయాణంలో మీరు ఈరోజు ఏమి చేయగలరు?';

  @override
  String get coAuthors => 'సహ రచయితలు';

  @override
  String get addCoAuthor => 'జోడించు';

  @override
  String get noCoAuthorsYet => 'ఇంకా సహ రచయితలు లేరు.';

  @override
  String get searchUserHint => 'వినియోగదారు పేరుతో శోధించండి...';

  @override
  String get coAuthorInviteTitle => 'సహ రచయిత ఆహ్వానం';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName మిమ్మల్ని \'$senderName\' కథకు సహ రచయితగా జోడించారు!';
  }

  @override
  String get unnamedStory => 'పేరులేని కథ';

  @override
  String get anonymousWriter => 'ఒక రచయిత';

  @override
  String currentlyEditing(String name) {
    return 'ప్రస్తుతం సవరిస్తోంది: $name';
  }

  @override
  String get unnamedCoAuthor => 'సహ రచయిత';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'కోడెక్స్ ఒరిజినల్స్ కోసం కనీసం 3 అధ్యాయాలను ఉచితంగా వదిలివేయమని మేము సిఫార్సు చేస్తున్నాము. పాఠకులు మొదటి అధ్యాయాలను ఆస్వాదిస్తే, వారు మిగిలిన కథను కొనుగోలు చేయాలనుకుంటున్నారు.';

  @override
  String get swipeUpForNextCody => 'తదుపరి కోడీల కోసం పైకి స్వైప్ చేయండి';

  @override
  String get featuresSection => 'లక్షణాలు';

  @override
  String get codexWrapped => 'కోడెక్స్ చుట్టబడింది';

  @override
  String get codexWrappedDesc => 'మీ వార్షిక పఠన సారాంశం';

  @override
  String get readingChallenges => 'చదవడం సవాళ్లు';

  @override
  String get readingChallengesDesc => 'మీ పఠన లక్ష్యాలను సెట్ చేయండి';

  @override
  String get writingStreak => 'రైటింగ్ స్ట్రీక్';

  @override
  String get writingStreakDesc => 'మీ రోజువారీ రాసే అలవాటును ట్రాక్ చేయండి';

  @override
  String get bookClubs => 'బుక్ క్లబ్‌లు';

  @override
  String get bookClubsDesc => 'కలిసి చదవండి మరియు చర్చించండి';

  @override
  String get writingMarathon => 'మారథాన్ రాయడం';

  @override
  String get writingMarathonDesc => 'NaNoWriMo-శైలి ఈవెంట్‌లు';

  @override
  String get wrappedLoading => 'మీ సంవత్సరాన్ని సంగ్రహించడం...';

  @override
  String get wrappedNoData => 'ఇంకా తగినంత డేటా లేదు';

  @override
  String get wrappedNoDataDesc =>
      'చుట్టబడిన మీ కోడెక్స్‌ని అన్‌లాక్ చేయడానికి చదవడం మరియు వ్రాయడం కొనసాగించండి!';

  @override
  String get wrappedSwipe => 'స్వైప్ చేయండి';

  @override
  String wrappedYourYear(int year) {
    return '$year మీ సంవత్సరం!';
  }

  @override
  String get wrappedStoriesRead => 'కథలు చదివారు';

  @override
  String get wrappedTopGenre => 'టాప్ జానర్';

  @override
  String get wrappedTopGenreDesc => 'మీ హృదయాన్ని దోచుకున్న శైలి';

  @override
  String get wrappedReadingTime => 'మొత్తం పఠన సమయం';

  @override
  String get wrappedReadingTimeDesc => 'గంటల తరబడి కథల్లో మునిగిపోయింది';

  @override
  String get wrappedWordsRead => 'పద మారథాన్';

  @override
  String get wrappedWordsReadDesc => 'చదివిన పదాలు';

  @override
  String get wrappedWriterSoul => 'రచయిత యొక్క ఆత్మ';

  @override
  String get wrappedWriterSoulDesc => 'వ్రాసిన పదాలు';

  @override
  String wrappedPercentile(int percentile) {
    return 'మీరు టాప్ $percentile%లో ఉన్నారు!';
  }

  @override
  String get wrappedPercentileDesc => 'కోడెక్స్ రీడర్లలో';

  @override
  String get wrappedLongestStreak => 'పొడవైన స్ట్రీక్';

  @override
  String get wrappedLongestStreakDesc => 'వరుసగా వ్రాసే రోజులు — అద్భుతం!';

  @override
  String get quizTitle => 'మీరు ఏ పాత్ర?';

  @override
  String get quizDesc => 'వ్యక్తిత్వ క్విజ్ తీసుకోండి!';

  @override
  String get quizYouAre => 'మీరు...';

  @override
  String quizShareText(String name) {
    return 'నాకు $name వచ్చింది! మీరు ఏ పాత్ర? #కోడెక్స్';
  }

  @override
  String get quizChatBtn => 'చాట్ చేయండి';

  @override
  String get quoteStudioTitle => 'కోట్ కార్డ్';

  @override
  String get quoteStudioShareBtn => 'షేర్ చేయండి';

  @override
  String get quoteCardTitle => 'కోట్ కార్డ్';

  @override
  String get quoteShare => 'షేర్ చేయండి';

  @override
  String get challengesTitle => 'చదవడం సవాళ్లు';

  @override
  String get challengesEmpty => 'ఇంకా గోల్స్ సెట్ చేయలేదు';

  @override
  String get challengesEmptyDesc =>
      'మీ ప్రేరణను పెంచడానికి పఠన లక్ష్యాలను సెట్ చేసుకోండి!';

  @override
  String get challengesAddGoal => 'లక్ష్యాన్ని జోడించండి';

  @override
  String get challengesPickGoal => 'ఒక లక్ష్యాన్ని ఎంచుకోండి';

  @override
  String get challengesSetTarget => 'మీ లక్ష్యాన్ని సెట్ చేయండి';

  @override
  String challengesGoalSet(int target) {
    return 'లక్ష్యం సెట్: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year పఠన లక్ష్యం';
  }

  @override
  String get challengeGenreExplorer => 'జానర్ ఎక్స్‌ప్లోరర్';

  @override
  String get challengeNewAuthors => 'కొత్త రచయిత ఆవిష్కరణ';

  @override
  String get challengeReadingMarathon => 'మారథాన్ చదవడం';

  @override
  String get challengeChapterHunter => 'చాప్టర్ హంటర్';

  @override
  String get streakTitle => 'రైటింగ్ స్ట్రీక్';

  @override
  String get streakDaysInRow => 'వరుసగా రోజులు';

  @override
  String streakLongest(int days) {
    return 'పొడవైనది: $days రోజులు';
  }

  @override
  String get streakCalendar => 'క్యాలెండర్ రాయడం';

  @override
  String get streakDailyGoal => 'రోజువారీ లక్ష్యం';

  @override
  String get streakRecordStreak => 'రికార్డ్ స్ట్రీక్';

  @override
  String get streakFreezing => 'స్ట్రీక్ ఘనీభవిస్తోంది!';

  @override
  String get streakFreezingDesc =>
      'మీరు ఈరోజు వ్రాయలేదు. 10 నాణేల కోసం మీ పరంపరను రక్షించండి!';

  @override
  String get streakRescue => 'రక్షించు';

  @override
  String get streakRescued => 'స్ట్రీక్ రక్షించబడింది! 🔥';

  @override
  String get streakNotEnoughCoins => 'తగినంత నాణేలు లేవు';

  @override
  String get streakLessLabel => 'తక్కువ';

  @override
  String get streakMoreLabel => 'మరిన్ని';

  @override
  String get streakWords => 'పదాలు';

  @override
  String get bookClubTitle => 'బుక్ క్లబ్‌లు';

  @override
  String get bookClubDiscover => 'కనుగొనండి';

  @override
  String get bookClubMine => 'నా క్లబ్‌లు';

  @override
  String get bookClubCreate => 'క్లబ్‌ని సృష్టించండి';

  @override
  String get bookClubJoin => 'చేరండి';

  @override
  String get bookClubJoined => 'క్లబ్‌లో చేరారు! 🎉';

  @override
  String get bookClubCreated => 'క్లబ్ సృష్టించబడింది! 🎉';

  @override
  String get bookClubNoClubs => 'ఇంకా క్లబ్బులు లేవు. మొదటిదాన్ని సృష్టించండి!';

  @override
  String get bookClubNoJoined => 'మీరు ఇంకా ఏ క్లబ్‌లలో చేరలేదు';

  @override
  String get bookClubName => 'క్లబ్ పేరు';

  @override
  String get bookClubDescription => 'వివరణ';

  @override
  String get bookClubStoryId => 'కథనం ID (ఐచ్ఛికం)';

  @override
  String bookClubMembers(int count) {
    return '$count సభ్యులు';
  }

  @override
  String get liveReadingTitle => 'ప్రత్యక్ష పఠనం';

  @override
  String get liveLabel => 'ప్రత్యక్ష ప్రసారం';

  @override
  String get liveListeners => 'శ్రోతలు';

  @override
  String get liveYouAreReading => 'మీరు చదువుతున్నారు';

  @override
  String get liveYouAreListening => 'వింటున్నాను';

  @override
  String get liveReading => 'మీరు చదువుతున్నారు';

  @override
  String get liveListening => 'వింటున్నాను';

  @override
  String get liveWriteMsg => 'సందేశం రాయండి...';

  @override
  String get liveChatHint => 'సందేశాన్ని టైప్ చేయండి...';

  @override
  String get liveSessionEnded => 'సెషన్ ముగిసింది';

  @override
  String get betaReaderTitle => 'బీటా రీడర్‌లను ఎంచుకోండి';

  @override
  String get betaReaderInfo =>
      'ఎంపిక చేయబడిన పాఠకులు అధ్యాయాన్ని ప్రచురించే ముందు చదవగలరు మరియు వ్యాఖ్యానించగలరు. మీరు గరిష్టంగా 5 మంది వ్యక్తులను ఎంచుకోవచ్చు.';

  @override
  String betaReaderSend(int count) {
    return 'పంపు ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return '$count బీటా రీడర్‌లకు పంపబడింది! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'అనుచరులు కనుగొనబడలేదు';

  @override
  String get betaInviteTitle => '📝 బీటా రీడింగ్ ఆహ్వానం';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'మీరు \"$storyTitle\" చదవడానికి ఆహ్వానించబడ్డారు — $storyTitle ఇది ప్రచురించబడటానికి ముందు!';
  }

  @override
  String get marathonTitle => 'మారథాన్ రాయడం';

  @override
  String get marathonStyle => 'NaNoWriMo శైలి';

  @override
  String get marathonActiveEvents => 'క్రియాశీల ఈవెంట్‌లు';

  @override
  String get marathonLeaderboard => '🏆 లీడర్‌బోర్డ్';

  @override
  String get marathonNoEvents => 'ప్రస్తుతం సక్రియ ఈవెంట్‌లు లేవు';

  @override
  String get marathonComingSoon => 'నవంబర్‌లో బిగ్ మారథాన్ ప్రారంభమవుతుంది!';

  @override
  String get marathonJoin => 'చేరండి';

  @override
  String marathonTargetWords(int target) {
    return 'లక్ష్యం: $target పదాలు';
  }

  @override
  String get marathonJoined => 'మీరు మారథాన్‌లో చేరారు! ✍️';

  @override
  String get marathonWords => 'పదాలు';

  @override
  String marathonTarget(int count) {
    return 'లక్ష్యం: $count పదాలు';
  }

  @override
  String marathonWordCount(int count) {
    return '$count పదాలు';
  }

  @override
  String get giftChapterTitle => '🎁 ఎపిసోడ్ బహుమతి!';

  @override
  String get giftChapterPrice => '5 నాణేల కోసం';

  @override
  String get giftSearchUser => 'వినియోగదారుని శోధించండి...';

  @override
  String get giftSendBtn => '🎁 పంపండి';

  @override
  String get giftNotEnoughCoins => 'తగినంత నాణేలు లేవు';

  @override
  String get giftAlreadyOwned =>
      'ఈ వినియోగదారు ఇప్పటికే ఈ అధ్యాయాన్ని కలిగి ఉన్నారు';

  @override
  String get giftNotifTitle => '🎁 చాప్టర్ బహుమతి!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender మీకు \"$sender\" అధ్యాయాన్ని బహుమతిగా ఇచ్చారు!';
  }

  @override
  String get audioComments => 'ఆడియో వ్యాఖ్యలు';

  @override
  String get audioCommentsRecord => 'రికార్డ్ చేయండి';

  @override
  String get audioCommentsStop => 'ఆపు';

  @override
  String get audioCommentsEmpty =>
      'ఇంకా ఆడియో వ్యాఖ్యలు లేవు. మొదటి వ్యక్తి అవ్వండి! 🎙️';

  @override
  String get audioCommentAdded => 'ఆడియో వ్యాఖ్య జోడించబడింది!';

  @override
  String get spoilerLabel => '⚠️ స్పాయిలర్ — బహిర్గతం చేయడానికి నొక్కండి';

  @override
  String purchaseBuyAll(int price) {
    return 'అన్నీ కొనండి ($price నాణేలు)';
  }

  @override
  String get purchaseBuyAllDesc => 'అన్ని అధ్యాయాలను ఒకేసారి అన్‌లాక్ చేయండి';

  @override
  String get purchaseBuyAllTitle => 'అన్ని అధ్యాయాలను కొనుగోలు చేయండి';

  @override
  String purchaseBuyAllConfirm(int price) {
    return '$price నాణేల కోసం అన్ని అధ్యాయాలను అన్‌లాక్ చేయాలా? (20% తగ్గింపు!)';
  }

  @override
  String get purchaseBuyBtn => 'కొనండి';

  @override
  String get purchaseSuccess => 'అన్ని అధ్యాయాలు అన్‌లాక్ చేయబడ్డాయి! 🎉';

  @override
  String get pdfExportTitle => 'PDFగా డౌన్‌లోడ్ చేయండి';

  @override
  String get pdfExportDesc => 'కథను ఆఫ్‌లైన్‌లో చదవండి';

  @override
  String get pdfGenerating => 'PDFని రూపొందిస్తోంది...';

  @override
  String get pdfGenerateError => 'PDFని రూపొందించడం సాధ్యపడలేదు';

  @override
  String get voiceMappingTitle => 'వాయిస్ మ్యాపింగ్';

  @override
  String get voiceMappingSave => 'సేవ్ చేయండి';

  @override
  String get voiceMappingInfo =>
      'ప్రతి పాత్రకు వేరే వాయిస్‌ని ఎంచుకోండి. TTS పఠనం సమయంలో, మ్యాప్ చేయబడిన వాయిస్‌తో డైలాగ్‌లు చదవబడతాయి.';

  @override
  String get voiceMappingSaved => 'వాయిస్ మ్యాపింగ్‌లు సేవ్ చేయబడ్డాయి! 🎙️';

  @override
  String get voiceMappingNarrator => 'వ్యాఖ్యాత';

  @override
  String get fanficLabel => 'ఫ్యాన్ ఫిక్షన్';

  @override
  String get fanficOriginalStory => 'అసలు కథ';

  @override
  String get fanficBadge => 'ఫ్యాన్ ఫిక్షన్';

  @override
  String get fanficCreateLabel => 'ఇది అభిమానుల కల్పనా?';

  @override
  String get fanficSelectOriginal => 'అసలు కథను ఎంచుకోండి';

  @override
  String get storyViews => 'వీక్షణలు';

  @override
  String get storyLikes => 'ఇష్టపడ్డారు';

  @override
  String get storyStatus => 'స్థితి';

  @override
  String get storyCompleted => 'పూర్తయింది';

  @override
  String get storyOngoing => 'కొనసాగుతున్నది';

  @override
  String get storyCopyright => 'కాపీరైట్';

  @override
  String get storyAllRightsReserved => 'సర్వ హక్కులు ప్రత్యేకించబడినవి';

  @override
  String get storyTargetAudience => 'టార్గెట్ ఆడియన్స్';

  @override
  String get storyGeneral => 'జనరల్';

  @override
  String storyChapter(int num) {
    return 'అధ్యాయం $num';
  }

  @override
  String get settingsLibrary => 'లైబ్రరీ';

  @override
  String get editorPicksManagement => 'ఎడిటర్ ఎంపికల నిర్వహణ';

  @override
  String get editorPicksAddList => 'జాబితాను జోడించండి';

  @override
  String get editorPicksCreateNew => 'క్రొత్తదాన్ని సృష్టించండి';

  @override
  String get editorPicksShowOnHome => 'హోమ్‌లో చూపించు';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'ఈ ఫీచర్ ఆఫ్‌లో ఉన్నప్పుడు, హోమ్ పేజీలో పిక్స్ కనిపించవు.';

  @override
  String get editorPicksNoneYet => 'ఇంకా ఎడిటర్ ఎంపికలు లేవు';

  @override
  String get editorPicksGetStarted =>
      '\"జాబితాను జోడించు\" లేదా \"కొత్తది సృష్టించు\"తో ప్రారంభించండి';

  @override
  String get editorPicksUntitled => 'శీర్షిక లేని';

  @override
  String get editorPicksUnknown => 'తెలియదు';

  @override
  String editorPicksStoryCount(int count) {
    return '$count కథలు';
  }

  @override
  String get editorPicksDeactivate => 'డియాక్టివేట్ చేయండి';

  @override
  String get editorPicksActivate => 'యాక్టివేట్ చేయండి';

  @override
  String get editorPicksChangePriority => 'ప్రాధాన్యత మార్చండి';

  @override
  String get editorPicksEdit => 'సవరించు';

  @override
  String get editorPicksDeleteLabel => 'తొలగించు';

  @override
  String get editorPicksPriorityHint => 'ప్రాధాన్యత (ఎక్కువ = టాప్)';

  @override
  String get editorPicksCancel => 'రద్దు చేయి';

  @override
  String get editorPicksSave => 'సేవ్ చేయండి';

  @override
  String get editorPicksDeleteTitle => 'ఎంపికను తొలగించండి';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" తొలగించబడుతుంది. మీరు ఖచ్చితంగా ఉన్నారా?';
  }

  @override
  String get editorPicksDeleteButton => 'తొలగించు';

  @override
  String get editorPicksImportPublicLists => 'పబ్లిక్ జాబితాలను దిగుమతి చేయండి';

  @override
  String get editorPicksNoPublicLists =>
      'పబ్లిక్ రీడింగ్ లిస్ట్‌లు ఏవీ కనుగొనబడలేదు';

  @override
  String get editorPicksUnnamed => 'పేరులేనిది';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator కథనాలు';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return 'ఎడిటర్ ఎంపికలకు \"$title\" జోడించబడింది!';
  }

  @override
  String get editorPicksDefaultCurator => 'కోడెక్స్ సంపాదకులు';

  @override
  String get editorPicksNewPickTitle => 'కొత్త ఎడిటర్ ఎంపిక';

  @override
  String get editorPicksTitleLabel => 'శీర్షిక';

  @override
  String get editorPicksTitleHint => 'వర్షపు రోజుల కోసం...';

  @override
  String get editorPicksCuratorLabel => 'ఎడిటర్ పేరు';

  @override
  String get editorPicksCoverUrlLabel => 'కవర్ URL (ఐచ్ఛికం)';

  @override
  String get editorPicksTagsLabel => 'ట్యాగ్‌లు (కామాతో వేరు చేయబడింది)';

  @override
  String get editorPicksTagsHint => 'శృంగారం, సాహసం';

  @override
  String get editorPicksCreateButton => 'సృష్టించు';

  @override
  String get editorPicksCreatedSuccess => 'కొత్త ఎంపిక సృష్టించబడింది!';

  @override
  String get editorPicksEditTitle => 'ఎంపికను సవరించండి';

  @override
  String get editorPicksCoverUrlShort => 'కవర్ URL';

  @override
  String get editorPicksTagsShortLabel => 'ట్యాగ్‌లు (కామా)';

  @override
  String get editorPicksUpdateButton => 'నవీకరణ';

  @override
  String get editorPicksSectionTitle => 'ఎడిటర్ ఎంపికలు';

  @override
  String get storyDnaTitle => 'యువర్ స్టోరీ DNA';

  @override
  String get storyDnaSubtitle => 'మీ పఠన అలవాట్లు';

  @override
  String get writerStories => 'కథలు';

  @override
  String get writerReads => 'చదువుతాడు';

  @override
  String get writerFollowers => 'అనుచరులు';

  @override
  String get searchInStories => 'కథనాల్లో శోధించండి...';

  @override
  String get collaboratorsTab => 'సహకారులు';

  @override
  String get quickActions => 'త్వరిత చర్యలు';

  @override
  String get previewAction => 'ప్రివ్యూ';

  @override
  String get finishAction => 'ముగించు';

  @override
  String get continueAction => 'కొనసాగించు';

  @override
  String get mapTab => 'మ్యాప్';

  @override
  String get relationsTab => 'సంబంధాలు';

  @override
  String get detailedAnalysis => 'వివరణాత్మక విశ్లేషణ';

  @override
  String get analyticsSubtitle =>
      'మీ కథనం పనితీరు మరియు ప్రేక్షకులను కనుగొనండి.';

  @override
  String get editMetadata => 'మెటాడేటాను సవరించండి';

  @override
  String get markAsCompleted => 'పూర్తయినట్లు గుర్తు పెట్టండి';

  @override
  String get markAsOngoing => 'కొనసాగుతున్నట్లు గుర్తించండి';

  @override
  String get dangerZone => 'డేంజర్ జోన్';

  @override
  String get deleteStoryPermanently => 'కథనాన్ని శాశ్వతంగా తొలగించండి';

  @override
  String get globalRanking => 'గ్లోబల్ ర్యాంకింగ్';

  @override
  String get newAudioChapterTitle => 'కొత్త ఆడియో చాప్టర్';

  @override
  String get untitledStory => 'పేరులేని కథ';

  @override
  String get anAuthor => 'ఒక రచయిత';

  @override
  String get tapToContinue => 'కొనసాగించడానికి నొక్కండి';

  @override
  String get deleteDraft => 'చిత్తుప్రతిని తొలగించండి';

  @override
  String get deleteDraftConfirm =>
      'మీరు ఖచ్చితంగా ఈ చిత్తుప్రతిని శాశ్వతంగా తొలగించాలనుకుంటున్నారా?';

  @override
  String get deleteAction => 'తొలగించు';

  @override
  String get analysisTab => 'విశ్లేషణ';

  @override
  String get notEnoughChaptersForAnalysis =>
      'విశ్లేషణ కోసం తగినంత అధ్యాయాలు లేవు.';

  @override
  String get engagementScore => 'ఎంగేజ్‌మెంట్ స్కోర్';

  @override
  String get readingConsistency => 'పఠన స్థిరత్వం';

  @override
  String get chapterTransitionRate => 'చాప్టర్ ట్రాన్సిషన్ రేట్ (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'సభ్యత్వాన్ని నిర్వహించండి';

  @override
  String get mySubscribers => 'నా చందాదారులు';

  @override
  String get mySubscribersDesc => 'మీ చందాదారులను వీక్షించండి';

  @override
  String get appearance => 'స్వరూపం';

  @override
  String get mySubscriptionsTitle => 'నా సభ్యత్వాలు';

  @override
  String get webVersionBeta => 'వెబ్ వెర్షన్ (బీటా)';

  @override
  String get webServer => 'వెబ్ సర్వర్';

  @override
  String webServerRunning(String url) {
    return 'నడుస్తోంది: $url';
  }

  @override
  String get webServerDesc =>
      'మీ డెస్క్‌టాప్ బ్రౌజర్ నుండి మీ కథనాలను వ్రాయండి';

  @override
  String get addressCopied => 'చిరునామా క్లిప్‌బోర్డ్‌కి కాపీ చేయబడింది!';

  @override
  String get webVersionTitle => 'కోడెక్స్ వెబ్ వెర్షన్';

  @override
  String get betaLabel => 'బీటా';

  @override
  String get webVersionDesc =>
      'కోడెక్స్ వెబ్ వెర్షన్ ప్రస్తుతం బీటాలో ఉంది మరియు యాక్టివ్ డెవలప్‌మెంట్‌లో ఉంది. ఈ ఫీచర్ యాప్‌ని ఉపయోగించే రచయితలకు ప్రత్యేకంగా అందుబాటులో ఉంటుంది.';

  @override
  String get whyWebVersion => 'వెబ్ వెర్షన్ ఎందుకు?';

  @override
  String get webFeature1 =>
      'పెద్ద స్క్రీన్‌పై సౌకర్యవంతంగా వ్రాయండి — మీ కథనాలను మరింత సమర్థవంతంగా వ్రాయడానికి మీ డెస్క్‌టాప్ యొక్క వైడ్ స్క్రీన్ మరియు పూర్తి కీబోర్డ్‌ను ఉపయోగించండి.';

  @override
  String get webFeature2 =>
      'తక్షణ సమకాలీకరణ — మీరు మీ ఫోన్ లేదా వెబ్‌లో వ్రాసే ప్రతిదీ తక్షణమే ఇతర ప్లాట్‌ఫారమ్‌లో కనిపిస్తుంది.';

  @override
  String get webFeature3 =>
      'వృత్తిపరమైన రచనా అనుభవం — విస్తృత ఎడిటర్, అధునాతన టూల్‌బార్ మరియు డెస్క్‌టాప్-అనుకూల ఇంటర్‌ఫేస్‌తో మీ రచయిత అనుభవాన్ని తదుపరి స్థాయికి తీసుకెళ్లండి.';

  @override
  String get connectionInfo => 'కనెక్షన్ సమాచారం';

  @override
  String get connectionDesc =>
      'మీ కంప్యూటర్ బ్రౌజర్‌లో ఎగువ చిరునామాను తెరవండి. మీ ఫోన్ మరియు కంప్యూటర్ తప్పనిసరిగా ఒకే Wi-Fi నెట్‌వర్క్‌లో ఉండాలి.';

  @override
  String get betaWarning =>
      'బీటా సమయంలో కొన్ని లక్షణాలు పరిమితం కావచ్చు లేదా ఊహించని లోపాలు సంభవించవచ్చు. ఇది 13 విభిన్న భాషలకు మద్దతిస్తుంది కానీ అక్కడ తప్పిపోయిన అనువాదాలు ఉండవచ్చు. మీ అభిప్రాయం మాకు చాలా విలువైనది.';

  @override
  String get okButton => 'సరే';

  @override
  String get themeTitle => 'థీమ్';

  @override
  String get themeLight => 'కాంతి';

  @override
  String get themeDark => 'చీకటి';

  @override
  String get themeSystem => 'వ్యవస్థ';

  @override
  String get chooseTheme => 'థీమ్‌ని ఎంచుకోండి';

  @override
  String get followDeviceSetting => 'పరికర సెట్టింగ్‌ని అనుసరించండి';

  @override
  String get brightTheme => 'ప్రకాశవంతమైన థీమ్';

  @override
  String get darkThemeDesc => 'చీకటి థీమ్';

  @override
  String get wrappedTotalReadTime => 'మొత్తం పఠన సమయం';

  @override
  String get wrappedReadHoursDesc => 'గంటలకొద్దీ కథల్లోకి దిగారు';

  @override
  String get wrappedWordMarathon => 'పద మారథాన్';

  @override
  String get wrappedAuthorSoul => 'రచయిత సోల్';

  @override
  String get wrappedWordsWrittenDesc => 'వ్రాసిన పదాలు';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'టాప్ $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'కోడెక్స్ రీడర్లలో';

  @override
  String wrappedStreakDays(int days) {
    return '$days రోజులు';
  }

  @override
  String get wrappedStreakDesc => 'వరుసగా రాశారు — అద్భుతం!';

  @override
  String get wrappedKeepExploring => 'అన్వేషిస్తూ ఉండండి!';

  @override
  String get challengeYearlyBooksDesc =>
      'ఈ సంవత్సరం మీరు ఎన్ని కథలు చదువుతారు?';

  @override
  String get challengeMonthlyGenres => 'జానర్ ఎక్స్‌ప్లోరర్';

  @override
  String get challengeMonthlyGenresDesc => 'ఈ నెలలో వివిధ శైలుల కథలను చదవండి';

  @override
  String get challengeNewAuthorsDesc => 'ఈ సంవత్సరం కొత్త రచయితలను కనుగొనండి';

  @override
  String get challengeReadingHours => 'మారథాన్ చదవడం';

  @override
  String get challengeReadingHoursDesc =>
      'ఈ సంవత్సరం మీరు ఎన్ని గంటలు చదువుతారు?';

  @override
  String get challengeChaptersRead => 'చాప్టర్ హంటర్';

  @override
  String get challengeChaptersReadDesc =>
      'ఈ సంవత్సరం మీరు ఎన్ని అధ్యాయాలను పూర్తి చేస్తారు?';

  @override
  String get challengeTypeTitle1 => 'వార్షిక పఠన లక్ష్యం';

  @override
  String get challengeTypeTitle2 => 'జానర్ ఎక్స్‌ప్లోరర్';

  @override
  String get challengeTypeTitle3 => 'కొత్త రచయిత ఆవిష్కరణ';

  @override
  String get challengeTypeTitle4 => 'మారథాన్ చదవడం';

  @override
  String get challengeTypeTitle5 => 'చాప్టర్ హంటర్';

  @override
  String get challengeTypeDesc1 => 'కథలు చదివారు';

  @override
  String get challengeTypeDesc2 => 'విభిన్న శైలులను కనుగొనండి';

  @override
  String get challengeTypeDesc3 => 'కొత్త రచయితలను కనుగొనండి';

  @override
  String get challengeTypeDesc4 => 'చదివే గంటలు';

  @override
  String get challengeTypeDesc5 => 'అధ్యాయాలను ముగించండి';

  @override
  String get bookClubNotStarted => 'ఇంకా ప్రారంభించలేదు';

  @override
  String get bookClubDefaultName => 'బుక్ క్లబ్';

  @override
  String get bookClubWeek1 => 'వారం 1';

  @override
  String get challengeDefault => 'సవాలు';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'టైప్ చేస్తోంది...';

  @override
  String get startChatConversation =>
      'సంభాషణను ప్రారంభించడానికి మొదటి సందేశాన్ని పంపండి.';

  @override
  String get chatBubblePost => 'పోస్ట్ చేయండి';

  @override
  String get chatBubblePostNotFound => 'పోస్ట్ కనుగొనబడలేదు';

  @override
  String get chatBubbleAnonymous => 'అనామకుడు';

  @override
  String get chatBubbleStory => 'కథ';

  @override
  String get chatBubbleRead => 'చదవండి';

  @override
  String get errorLoadingContent => 'కంటెంట్ లోడ్ చేయడంలో లోపం.';

  @override
  String get newLikeTitle => 'కొత్త ఇష్టం!';

  @override
  String chapterWithNumber(int number) {
    return 'అధ్యాయం $number';
  }

  @override
  String get nextChapter => 'తదుపరి అధ్యాయం';

  @override
  String get prevChapter => 'మునుపటి అధ్యాయం';

  @override
  String get shareSelectedText => 'ఎంచుకున్న వచనాన్ని భాగస్వామ్యం చేయండి';

  @override
  String get selectTextFirst => 'ముందుగా వచనాన్ని ఎంచుకోండి';

  @override
  String get shareAsDiscussionDescription =>
      'చర్చలలో పోస్ట్‌గా భాగస్వామ్యం చేయండి';

  @override
  String get shareStoryToFriendDescription => 'కథను సందేశంగా పంపండి';

  @override
  String get selectTextToShare => 'భాగస్వామ్యం చేయడానికి వచనాన్ని ఎంచుకోండి';

  @override
  String get autoArrange => 'స్వయంచాలకంగా అమర్చు';

  @override
  String get factionPowerInfluence => 'శక్తి & ప్రభావ విలువలు';

  @override
  String get factionPower => 'శక్తి';

  @override
  String get factionInfluence => 'ప్రభావం';

  @override
  String get factionLeader => 'ఫ్యాక్షన్ లీడర్';

  @override
  String get factionLeaderRole => 'నాయకుడు';

  @override
  String get factionNoLeaderSelected => 'నాయకుడిని ఎన్నుకోలేదు';

  @override
  String get factionNoLeader => 'నాయకుడు లేడు';

  @override
  String get factionNoMembers => 'ఈ వర్గంలో ఇంకా సభ్యులు లేరు.';

  @override
  String factionPowerPercent(String value) {
    return 'ఫ్యాక్షన్ పవర్: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'ప్రభావం: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'నాయకుడు: $name';
  }

  @override
  String get factionPowerLabel => 'శక్తి';

  @override
  String get factionInfluenceLabel => 'ప్రభావం';

  @override
  String get timelineDateLabel => 'తేదీ / సమయం';

  @override
  String get mapLoadError => 'మ్యాప్ లోడ్ చేయబడలేదు (CORS / నెట్‌వర్క్)';

  @override
  String get mapCartographyPanel => 'కార్టోగ్రఫీ ప్యానెల్';

  @override
  String get mapAllLocations => 'అన్ని స్థానాలు';

  @override
  String get mapNoLocationsFound => 'స్థానాలు ఏవీ కనుగొనబడలేదు.';

  @override
  String get mapPinLocationType => 'స్థాన రకం';

  @override
  String get mapPinDefault => 'ప్రామాణిక పాయింట్';

  @override
  String get mapPinCastle => 'కోట / కోట';

  @override
  String get mapPinCity => 'నగరం / సెటిల్మెంట్';

  @override
  String get mapPinForest => 'అటవీ / ప్రాంతం';

  @override
  String get mapPinDungeon => 'చెరసాల / సెల్లార్';

  @override
  String get mapPinTemple => 'ఆలయం / పవిత్ర ప్రాంతం';

  @override
  String get relationTreeView => 'కుటుంబ వృక్షం';

  @override
  String get relationNetworkView => 'రిలేషన్ నెట్‌వర్క్';

  @override
  String generationLevel(int level) {
    return 'జనరేషన్ $level';
  }

  @override
  String get spouse => 'జీవిత భాగస్వామి';

  @override
  String get siblings => 'తోబుట్టువులు';

  @override
  String get descendants => 'వారసులు';

  @override
  String get ancestors => 'పూర్వీకులు';

  @override
  String get familyTreeTab => 'కుటుంబ వృక్షం';

  @override
  String get moreFamilyTrees => 'మరిన్ని';

  @override
  String get createFamilyTree => 'కుటుంబ వృక్షాన్ని సృష్టించండి';

  @override
  String get familyTreeName => 'ఇంటి పేరు';

  @override
  String get familyTreeNameHint => 'ఉదా క్రాలీ కుటుంబం';

  @override
  String get addFamilyMember => 'సభ్యుడిని జోడించండి';

  @override
  String get editFamilyMember => 'సభ్యుడిని సవరించండి';

  @override
  String get memberName => 'పేరు';

  @override
  String get memberNameHint => 'వ్యక్తి పేరును నమోదు చేయండి';

  @override
  String get relatedTo => 'సంబంధించినది';

  @override
  String get relationLabelTitle => 'సంబంధం';

  @override
  String get relationLabelHint =>
      'ఉదా కొడుకు, కూతురు, జీవిత భాగస్వామి, మనవడు...';

  @override
  String get familyFounder => 'కుటుంబ వ్యవస్థాపకుడు';

  @override
  String get noFamilyTreesYet => 'కుటుంబ వృక్షాలు ఇంకా సృష్టించబడలేదు.';

  @override
  String get noMembersYet =>
      'ఈ చెట్టులో ఇంకా సభ్యులు లేరు.\nవ్యవస్థాపకుడిని జోడించడం ద్వారా ప్రారంభించండి.';

  @override
  String get deleteFamilyTree => 'కుటుంబ వృక్షాన్ని తొలగించండి';

  @override
  String get deleteMember => 'సభ్యుడిని తొలగించండి';

  @override
  String get familyTreeDeleteConfirm =>
      'మీరు ఈ కుటుంబ వృక్షాన్ని మరియు దాని సభ్యులందరినీ ఖచ్చితంగా తొలగించాలనుకుంటున్నారా?';

  @override
  String get memberDeleteConfirm =>
      'మీరు ఖచ్చితంగా ఈ సభ్యుడిని తొలగించాలనుకుంటున్నారా?';

  @override
  String get familyTreeCreated => 'కుటుంబ వృక్షం సృష్టించబడింది.';

  @override
  String get selectNone => 'ఏదీ కాదు (మూల పూర్వీకుడు)';

  @override
  String get founderLabel => 'వ్యవస్థాపకుడు';

  @override
  String get swipeUpDiscover => 'కనుగొనడానికి పైకి స్వైప్ చేయండి';

  @override
  String get postSaved => 'పోస్ట్ సేవ్ చేయబడింది!';

  @override
  String get postUnsaved => 'సేవ్ చేసిన వాటి నుండి పోస్ట్ తీసివేయబడింది.';

  @override
  String dailySwipesRemaining(int count) {
    return 'ఎడమవైపు రోజువారీ స్వైప్‌లు: $count';
  }

  @override
  String get matchEveryone => 'అందరూ';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'భాగస్వామ్య ఆసక్తి: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'పంచుకున్న ఫిక్షన్ టేస్ట్ ✍️';

  @override
  String get authorCompatibility => 'రచయిత అనుకూలత ✨';

  @override
  String get itsAMatch => 'ఇది ఒక మ్యాచ్! 🎉';

  @override
  String get icebreakerPrompt =>
      'ఐస్ బ్రేకర్: వారిని అడగండి:\n\"వ్రాస్తున్నప్పుడు మిమ్మల్ని ఎక్కువగా ప్రేరేపించేది ఏమిటి?\" ✍️';

  @override
  String get addBook => 'పుస్తకాన్ని జోడించండి';

  @override
  String get matchProfilePreviewReason => 'ప్రొఫైల్ ప్రివ్యూ ✨';

  @override
  String get profileDefaultName => 'పేరు';

  @override
  String get genrePsychology => 'మనస్తత్వశాస్త్రం';

  @override
  String get genrePersonalGrowth => 'వ్యక్తిగత వృద్ధి';

  @override
  String get focusModeTitle => 'ఫోకస్ మోడ్ (పోమోడోరో)';

  @override
  String get focusModeTooltip => 'ఫోకస్ మోడ్ (పోమోడోరో)';

  @override
  String get focusModeDescription =>
      'మీ పఠన సమయాన్ని సెట్ చేయండి మరియు ఏకాగ్రతతో ఉండండి. సమయం ముగిసినప్పుడు మీరు 25 XP సంపాదిస్తారు!';

  @override
  String get focusModeComplete =>
      'మీరు ఫోకస్ మోడ్‌ని విజయవంతంగా పూర్తి చేసారు! మీరు 25 XP సంపాదించారు.';

  @override
  String get focusModeCongrats => 'అభినందనలు!';

  @override
  String get focusModeClose => 'మూసివేయి';

  @override
  String get focusModePause => 'పాజ్ చేయండి';

  @override
  String get focusModeResume => 'పునఃప్రారంభించండి';

  @override
  String get focusModeStop => 'ఆపు';

  @override
  String get focusModeTestLabel => '10 సెకన్లు (పరీక్ష మోడ్)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes నిమి';
  }

  @override
  String get messagesTab => 'సందేశాలు';

  @override
  String get newDiscussion => 'కొత్త చర్చ';

  @override
  String get filters => 'ఫిల్టర్లు';

  @override
  String get allPosts => 'అన్ని పోస్ట్‌లు';

  @override
  String get popularTopics => 'జనాదరణ పొందిన అంశాలు';

  @override
  String get myPosts => 'నా పోస్ట్‌లు';

  @override
  String get communityFeed => 'కమ్యూనిటీ ఫీడ్';

  @override
  String get searchDiscussionsHint => 'చర్చలను శోధించండి...';

  @override
  String get popupAnnouncements => 'పాప్అప్ ప్రకటనలు';

  @override
  String get popupAnnouncementsDesc =>
      'యాప్ మరియు వెబ్ లాంచ్‌లో వినియోగదారులకు ప్రదర్శించబడే అనుకూల ప్రకటన పాప్‌అప్‌లను నిర్వహించండి.';

  @override
  String get newPopupAnnouncement => 'కొత్త పాప్అప్ ప్రకటన';

  @override
  String get editPopupAnnouncement => 'ప్రకటనను సవరించండి';

  @override
  String get popupTitle => 'ప్రకటన శీర్షిక';

  @override
  String get popupMessage => 'ప్రకటన సందేశం';

  @override
  String get popupImageUrl => 'బ్యానర్ చిత్రం URL (ఐచ్ఛికం)';

  @override
  String get popupButtonText => 'బటన్ టెక్స్ట్';

  @override
  String get popupActionUrl => 'యాక్షన్ లింక్ (URL - ఐచ్ఛికం)';

  @override
  String get popupActiveDays => 'ప్రదర్శన వ్యవధి';

  @override
  String get popupPlatform => 'లక్ష్య వేదిక';

  @override
  String get popupAllPlatforms => 'అన్ని ప్లాట్‌ఫారమ్‌లు';

  @override
  String get popupOnlyMobile => 'మొబైల్ మాత్రమే';

  @override
  String get popupOnlyWeb => 'వెబ్ మాత్రమే';

  @override
  String get popupPublishNow => 'ఇప్పుడే ప్రచురించండి';

  @override
  String get popupAutoTranslateAll => 'అన్ని భాషలకు అనువదించండి';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ 13 భాషల్లోకి స్వయంచాలకంగా అనువదించబడింది! సమీక్షించడానికి ట్యాబ్‌లను తనిఖీ చేయండి.';

  @override
  String get popupPreview => 'ప్రివ్యూ';

  @override
  String get popupPreviewMode => 'ప్రివ్యూ మోడ్ (అడ్మిన్ టెస్ట్)';

  @override
  String get popupStatistics => 'గణాంకాలు';

  @override
  String get popupViews => 'వీక్షణలు';

  @override
  String get popupClicks => 'క్లిక్‌లు';

  @override
  String get popupCtr => 'క్లిక్-త్రూ రేట్ (CTR)';

  @override
  String get popupRemainingDays => 'మిగిలిన వ్యవధి';

  @override
  String get popupUnlimited => 'అపరిమిత / నిరవధిక';

  @override
  String get popupResetStats => 'గణాంకాలను రీసెట్ చేయండి';

  @override
  String get popupDeleteConfirm =>
      'మీరు ఖచ్చితంగా ఈ ప్రకటనను తొలగించాలనుకుంటున్నారా?';

  @override
  String get popupResetStatsConfirm =>
      'మీరు ఖచ్చితంగా గణాంక కౌంటర్లను రీసెట్ చేయాలనుకుంటున్నారా?';

  @override
  String get popupNoAnnouncements => 'ఇంకా పాప్అప్ ప్రకటనలు ఏవీ జోడించబడలేదు.';

  @override
  String get popupInspectNow => 'ఇప్పుడు తనిఖీ చేయండి';

  @override
  String get subscriptionMobileOnlyNotice =>
      'రచయితకు సభ్యత్వం పొందడానికి మరియు ప్రీమియం కంటెంట్‌ను యాక్సెస్ చేయడానికి, దయచేసి కోడెక్స్ మొబైల్ యాప్‌ని ఉపయోగించండి.';

  @override
  String get subscriptionRequiredNotice =>
      'సబ్‌స్క్రిప్షన్ అప్లికేషన్ ఆమోదించబడలేదు లేదా సక్రియంగా లేదు.';

  @override
  String get directMessages => 'ప్రత్యక్ష సందేశాలు';

  @override
  String get selectChatToStart =>
      'చాటింగ్ ప్రారంభించడానికి జాబితా నుండి సంభాషణను ఎంచుకోండి.';

  @override
  String get searchChats => 'చాట్‌లు లేదా వినియోగదారులను శోధించండి...';

  @override
  String get typeYourMessage => 'సందేశాన్ని టైప్ చేయండి...';

  @override
  String get onlineNow => 'ఆన్‌లైన్';

  @override
  String get adminPortal => 'కోడెక్స్ అడ్మిన్ పోర్టల్';

  @override
  String get adminPortalSubtitle =>
      'పూర్తి సిస్టమ్, కంటెంట్ మరియు వినియోగదారు నిర్వహణ కేంద్రం';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'కథనాన్ని తొలగించండి';

  @override
  String get kullanicilarinCihazDilineGore =>
      'ఇది వినియోగదారుల పరికర భాష ప్రకారం ఎమోజి ఫ్లవర్ నోటిఫికేషన్‌లను పంపుతుంది.';

  @override
  String get profilBasariylaTamamlandi => 'ప్రొఫైల్ విజయవంతంగా పూర్తయింది!';

  @override
  String get yetkisizErisim => '⛔ అనధికార యాక్సెస్';

  @override
  String get yeniHikayeBaslat => 'కొత్త కథను ప్రారంభించండి';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'మీ ప్రొఫైల్ ఎగువన కనిపించే పెద్ద చిత్రం. సిఫార్సు చేయబడింది: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ వినియోగదారుని లెక్కించడానికి నోటిఫికేషన్ పంపబడింది!';

  @override
  String get buHikayeYetiskinIcerik => 'ఈ కథనంలో అడల్ట్ కంటెంట్ ఉంది.';

  @override
  String get gider => 'ఖర్చు';

  @override
  String get dugumKaydedildi => 'నోడ్ సేవ్ చేయబడింది.';

  @override
  String get str1Bolum => '1 ఎపిసోడ్';

  @override
  String get yeniBolumYaz => 'కొత్త అధ్యాయం రాయండి';

  @override
  String get hikayeYayinlansinMi => 'కథను ప్రచురించాలా?';

  @override
  String get kanalBulunamadi => 'ఛానెల్ కనుగొనబడలేదు.';

  @override
  String get str7Gun1Hafta => '7 రోజులు (1 వారం)';

  @override
  String get hataNexterror => 'లోపం: next.error';

  @override
  String get paraKazanmaSatinAlma =>
      'డబ్బు సంపాదించడం, కొనుగోలు చేయడం మరియు బాధ్యతలు';

  @override
  String get istatistiklerSifirlandi => 'గణాంకాలు రీసెట్ చేయబడ్డాయి.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'ఇంకా వ్యాఖ్యలు లేవు.\\nవ్యాఖ్యానించే మొదటి వ్యక్తి అవ్వండి!';

  @override
  String get ellerSerbestAkilliKaydirma =>
      'హ్యాండ్స్-ఫ్రీ స్మార్ట్ స్క్రోలింగ్';

  @override
  String get bolumBasligiYazin => 'విభాగం శీర్షికను వ్రాయండి...';

  @override
  String get hikayeyiSil1 => 'కథను తొలగించు';

  @override
  String get bosBolumEkle => 'ఖాళీ విభాగాన్ని జోడించండి';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'మీరు మీ స్వంత కథకు బహుమతులు పంపలేరు!';

  @override
  String get ortalamaOkumaSuresi => 'సగటు పఠన సమయం';

  @override
  String get kapakFotografiGuncellendi => 'ముఖచిత్రం నవీకరించబడింది!';

  @override
  String get buHikayeIcinHediye =>
      'బహుమతి పంపే ఫీచర్ ఈ కథనానికి సక్రియంగా లేదు.';

  @override
  String get henuzTartismaBulunmuyor => 'ఇంకా చర్చలు లేవు.';

  @override
  String get girisYapmalisiniz => 'మీరు తప్పనిసరిగా లాగిన్ అవ్వాలి.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'విజర్డ్ మీ సాహసాన్ని సిద్ధం చేసింది!';

  @override
  String get magazaUrunIdSku => 'స్టోర్ ఉత్పత్తి ID (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'వినియోగదారులందరికీ నోటిఫికేషన్ పంపండి';

  @override
  String get bolumleriYonet => 'విభాగాలను నిర్వహించండి';

  @override
  String get girisYapmanizGerekiyor => 'మీరు లాగిన్ అవ్వాలి';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'మీరు నోడ్‌లను జోడించినప్పుడు, రోడ్ మ్యాప్ స్వయంచాలకంగా సృష్టించబడుతుంది.';

  @override
  String get islemYapiliyor => 'లావాదేవీ పురోగతిలో ఉంది...';

  @override
  String get ulkeDagilimi => '🌍 దేశ పంపిణీ';

  @override
  String get tarihformatdatedata => 'DATE: _formatDate(డేటా[';

  @override
  String get metinKopyalandi => 'వచనం కాపీ చేయబడింది';

  @override
  String get secenekI1Orn => 'ఎంపిక i + 1 (ఉదా: ఎడమకు తరలించు)';

  @override
  String get profilFotografi => 'ప్రొఫైల్ ఫోటో';

  @override
  String get sonGuncellenen => 'చివరిగా నవీకరించబడింది';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'ఆడియో ఫైల్ విజయవంతంగా అప్‌లోడ్ చేయబడింది.';

  @override
  String get buyut => 'పెద్దది';

  @override
  String get hikayeBasariylaSilindi => 'కథనం విజయవంతంగా తొలగించబడింది.';

  @override
  String get henuzKullaniciDilVerisi => 'ఇంకా వినియోగదారు భాష డేటా లేదు.';

  @override
  String get codexYoneticiKonsolu => 'కోడెక్స్ అడ్మిన్ కన్సోల్';

  @override
  String get str30Gun1Ay => '30 రోజులు (1 నెల)';

  @override
  String get sesEsleme => 'వాయిస్ మ్యాచింగ్';

  @override
  String get pleaseSelectAChannel => 'దయచేసి ఛానెల్ చిత్రాన్ని ఎంచుకోండి';

  @override
  String get coinMiktari => 'కాయిన్ మొత్తం';

  @override
  String get siralamayiGuncelle => 'ర్యాంకింగ్‌ని నవీకరించండి';

  @override
  String get str2026CodexTumHaklari =>
      '© 2026 కోడెక్స్. అన్ని హక్కులు ప్రత్యేకించబడ్డాయి.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'మీ ఓటు విజయవంతంగా నమోదు చేయబడింది! కథ యొక్క విధి నిర్ణయించబడుతుంది.';

  @override
  String get gelir => 'ఆదాయం';

  @override
  String get birMesajYazinGondermek =>
      'సందేశాన్ని టైప్ చేయండి... (పంపడానికి నమోదు చేయండి, కొత్త లైన్ కోసం Shift+Enter)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'మీ ఖాతా భద్రత మరియు వినియోగదారు ప్రాధాన్యతలను నిర్వహించండి.';

  @override
  String get profilFotografiGuncellendi => 'ప్రొఫైల్ ఫోటో నవీకరించబడింది!';

  @override
  String get profiliGor => 'ప్రొఫైల్ చూడండి';

  @override
  String get gelismisOzellikler => 'అధునాతన ఫీచర్లు';

  @override
  String get sekmeBulunamadi => 'ట్యాబ్ కనుగొనబడలేదు';

  @override
  String get appleGirisHatasiE => 'Apple లాగిన్ లోపం: ఇ';

  @override
  String get profiliGoruntule => 'ప్రొఫైల్‌ని వీక్షించండి';

  @override
  String get detayIcinTikla => 'వివరాల కోసం క్లిక్ చేయండి';

  @override
  String get yapayZekaOzellikleriniTum =>
      'వినియోగదారులందరికీ AI ఫీచర్లను ఆన్/ఆఫ్ చేయండి.';

  @override
  String get str1BuradanBasla => '1. ఇక్కడ ప్రారంభించండి';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'మీరు ఖచ్చితంగా మీ ఖాతా నుండి లాగ్ అవుట్ చేయాలనుకుంటున్నారా?';

  @override
  String get ornekAlintiEkle => '🎲 నమూనా కోట్‌ని జోడించండి';

  @override
  String get str3Gun => '3 రోజులు';

  @override
  String get hikayeDallanmaHaritasi => 'స్టోరీ బ్రాంచింగ్ మ్యాప్';

  @override
  String get enCokOkunan10 => 'అత్యధికంగా చదివిన టాప్ 10 కథనాలు';

  @override
  String get yazarVeyaKullaniciAra =>
      'రచయిత లేదా వినియోగదారు కోసం శోధించండి...';

  @override
  String get buyuMaceraOkulVe =>
      'మ్యాజిక్, అడ్వెంచర్, స్కూల్ మరియు లీనమయ్యే విశ్వాలు';

  @override
  String get ornCodex32Buyuk => 'ఉదా: కోడెక్స్ 3.2 మేజర్ అప్‌డేట్!';

  @override
  String get yeniBolumOlusturVe =>
      'కొత్త విభజనను సృష్టించండి మరియు మౌంట్ చేయండి';

  @override
  String get otomatikTaslakOlusturur =>
      'స్వయంచాలకంగా చిత్తుప్రతులను సృష్టిస్తుంది';

  @override
  String get yorumunuzuYazin => 'మీ వ్యాఖ్య వ్రాయండి...';

  @override
  String get lutfenBirHikayeSecin => 'దయచేసి ఒక కథనాన్ని ఎంచుకోండి.';

  @override
  String get ucretliHikayeOlarakYayinlayin => 'చెల్లింపు కథనంగా ప్రచురించండి';

  @override
  String get degistir => 'మార్చండి';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ భాషలలో[ఎంచుకున్న భాష] వినియోగదారుని లెక్కించడానికి నోటిఫికేషన్ పంపబడింది!';

  @override
  String get oynatilacakDosyaBulunamadi =>
      'ప్లే చేయడానికి ఫైల్‌లు ఏవీ కనుగొనబడలేదు';

  @override
  String get yoneticiPaneliniAc => 'అడ్మిన్ ప్యానెల్ తెరవండి';

  @override
  String get siralama => 'అమరిక';

  @override
  String get henuzMesajinizYok => 'మీకు ఇంకా సందేశాలు లేవు';

  @override
  String get str10801620Onerilir => '1080×1620 సిఫార్సు చేయబడింది';

  @override
  String get okumaHizi => 'పఠనం వేగం';

  @override
  String get lutfenEnAzBir =>
      'దయచేసి కనీసం ఒక భాషలో శీర్షిక మరియు ప్రకటన వచనాన్ని పూరించండి.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'రెఫరల్ లింక్ (URL - అన్ని భాషలకు సాధారణం)';

  @override
  String get str14Gun2Hafta => '14 రోజులు (2 వారాలు)';

  @override
  String get str10Bolum => '10 ఎపిసోడ్‌లు';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'ఇంకా లింగ డేటా లేదు.';

  @override
  String get platformKurallariKullanimKosullari =>
      'ప్లాట్‌ఫారమ్ నియమాలు, ఉపయోగ నిబంధనలు మరియు గోప్యతా విధానాలు.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'మీ కథనాలు మరియు వ్యాఖ్యలలో కనిపించే వృత్తాకార అవతార్.';

  @override
  String get sehirDagilimi => '🏙️ సిటీ డిస్ట్రిబ్యూషన్';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'వినియోగదారులందరికీ నోటిఫికేషన్ పంపుతుంది.';

  @override
  String get tumHayaletVerileriSiler =>
      'మొత్తం ఘోస్ట్ డేటాను తొలగిస్తుంది మరియు కౌంటర్‌లను నిజమైన డేటాకు సమకాలీకరిస్తుంది.';

  @override
  String get altin => 'బంగారం';

  @override
  String get enCokBegenilen => 'చాలా ఇష్టపడ్డారు';

  @override
  String get magazaUrunId => 'స్టోర్ ఉత్పత్తి ID';

  @override
  String get enFazla2Secenek => 'గరిష్టంగా 2 ఎంపికలు';

  @override
  String get kisaBirAltNot =>
      'మీరు సంక్షిప్త ఫుట్‌నోట్ లేదా సందర్భాన్ని జోడించవచ్చు.';

  @override
  String get kapakResmiSec => 'కవర్ చిత్రాన్ని ఎంచుకోండి';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'ప్రకటన వచనం వినియోగదారులకు చూపబడుతుంది...';

  @override
  String get buBolumuSilmekIstediginize =>
      'మీరు ఖచ్చితంగా ఈ విభాగాన్ని తొలగించాలనుకుంటున్నారా? ఈ చర్య రద్దు చేయబడదు.';

  @override
  String get nasilYapilir => 'ఎలా?';

  @override
  String get dileOzelBildirim => 'భాషా నిర్దిష్ట నోటీసు';

  @override
  String get fotografYuklenemediE => 'ఫోటోను లోడ్ చేయడంలో విఫలమైంది: ఇ';

  @override
  String get yeniBolumOlusturulduVe =>
      'కొత్త విభాగం సృష్టించబడింది మరియు లింక్ చేయబడింది: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'ఛానెల్‌కు ఇంకా సందేశాలు పంపబడలేదు.';

  @override
  String get ozelBirArkaPlan =>
      'అనుకూల నేపథ్య ఫోటోను అప్‌లోడ్ చేయండి లేదా రంగు ప్రవణతలను అనుకూలీకరించండి.';

  @override
  String get yeniDuyuru => 'కొత్త ప్రకటన';

  @override
  String get str90Gun3Ay => '90 రోజులు (3 నెలలు)';

  @override
  String get duyuruSilindi => 'ప్రకటన తొలగించబడింది.';

  @override
  String get hataSnapshoterror => 'లోపం: snapshot.error';

  @override
  String get yorumGonderilemedi => 'వ్యాఖ్య పంపబడలేదు.';

  @override
  String get duyuruyuSil => 'ప్రకటనను తొలగించండి';

  @override
  String get buHikayeyeIlkYorumu =>
      'ఈ కథనంపై వ్యాఖ్యానించిన మొదటి వ్యక్తి మీరే!';

  @override
  String get ilkBolumuYaz => 'మొదటి అధ్యాయాన్ని వ్రాయండి';

  @override
  String get gelismisDuzenleyici => 'అధునాతన ఎడిటర్';

  @override
  String get bildirimIcerigi => 'నోటిఫికేషన్ కంటెంట్';

  @override
  String get bolumBasligi => 'విభాగం శీర్షిక...';

  @override
  String get buHikayeninTelifHaklari => 'ఈ కథ కాపీహక్కులు నావే.';

  @override
  String get coinMiktari1 => 'నాణేల మొత్తం';

  @override
  String get sesEslemeleriKaydedildi => 'వాయిస్ మ్యాచ్‌లు రికార్డ్ చేయబడ్డాయి!';

  @override
  String get str3YazarNotuAciklama => '3. రచయిత యొక్క గమనిక / వివరణ (ఐచ్ఛికం)';

  @override
  String get kirpBaslangic => 'ట్రిమ్ ప్రారంభం';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'మీ రచనల నుండి డబ్బు సంపాదించండి, మీ రచయిత స్థితిని పెంచుకోండి మరియు ఈవెంట్‌లలో పాల్గొనండి.';

  @override
  String get enCokOkunan => 'ఎక్కువగా చదివింది';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ బహుభాషా పాప్-అప్ ప్రకటన విజయవంతంగా ప్రచురించబడింది!';

  @override
  String get sesliOkumaTts => 'బిగ్గరగా చదవండి (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (కరెన్సీసిమ్)';

  @override
  String get onizleTest => 'ప్రివ్యూ (పరీక్ష)';

  @override
  String get ceviriHatasiE => 'అనువాద లోపం: ఇ';

  @override
  String get hataE => 'లోపం: ఇ';

  @override
  String get sesDosyasiSecilirkenHata => 'ఆడియో ఫైల్‌ని ఎంచుకోవడంలో లోపం: ఇ';

  @override
  String get konumAlinamadiE => 'స్థానాన్ని పొందడంలో విఫలమైంది: ఉ';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'రిపేర్లు సీక్వెన్స్ డేటాను సేవ్ చేస్తాయి.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ వినియోగదారులందరికీ విజయవంతంగా పంపిణీ చేయబడింది.';

  @override
  String get anaSayfayaDon => 'హోమ్ పేజీకి తిరిగి వెళ్ళు';

  @override
  String get yeniSohbetBaslat => 'కొత్త చాట్‌ని ప్రారంభించండి';

  @override
  String get satis => 'అమ్మకాలు';

  @override
  String get vazgec => 'రద్దు చేయి';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'పాఠకుల దృష్టిని ఆకర్షించే ఒక పంచ్ వాక్యం లేదా కోట్ రాయండి.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'ప్రకటన రహిత అనుభవం, ప్రత్యేకమైన ఎపిసోడ్‌లు మరియు మరిన్నింటి కోసం అప్‌గ్రేడ్ చేయండి.';

  @override
  String get koleksiyonAdi => 'సేకరణ పేరు...';

  @override
  String get yeniYorum => 'కొత్త వ్యాఖ్య';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'మీ కథనం పాఠకులకు కనిపిస్తుంది. మీరు కొనసాగించాలనుకుంటున్నారా?';

  @override
  String get kucult => 'తగ్గించండి';

  @override
  String get sistemOnarildiResult => '✅ సిస్టమ్ రిపేర్ చేయబడింది: ఫలితం[';

  @override
  String get topluSistemMesaji => 'బల్క్ సిస్టమ్ సందేశం';

  @override
  String get str365Gun1Yil => '365 రోజులు (1 సంవత్సరం)';

  @override
  String get burasiHenuzBaglanmadi => 'ఈ స్థలం ఇంకా కనెక్ట్ కాలేదు!';

  @override
  String get dileOzelTopluBildirim => 'భాష-నిర్దిష్ట బల్క్ నోటిఫికేషన్';

  @override
  String get mesajIcerigi => 'సందేశ కంటెంట్';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'మీరు మాస్టర్ వాయిస్ యాక్టర్స్ నుండి వినగలిగే ఎపిసోడ్‌లు';

  @override
  String get ayarlarYakindaEklenecek => 'సెట్టింగ్‌లు త్వరలో జోడించబడతాయి';

  @override
  String get simdiYukselt => 'ఇప్పుడే అప్‌గ్రేడ్ చేయండి';

  @override
  String get yorumBegenisi => 'వ్యాఖ్య ఇష్టాలు';

  @override
  String get oynatmaHatasiE => 'ప్లేబ్యాక్ లోపం: ఇ';

  @override
  String get gorselAfisUrlIstege => 'చిత్రం / బ్యానర్ URL (ఐచ్ఛికం - సాధారణం)';

  @override
  String get hemenBaslayalim => 'ఇప్పుడు ప్రారంభించండి!';

  @override
  String get gecersizGorselUrl => '⚠️ చెల్లని చిత్ర URL';

  @override
  String get ileri => 'ముందుకు';

  @override
  String get gumus => 'వెండి';

  @override
  String get yazarlar => 'రచయితలు';

  @override
  String get siteyeDon => 'సైట్‌కి తిరిగి వెళ్ళు';

  @override
  String get destekYaniti => 'మద్దతు ప్రతిస్పందన';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'డిస్కవరీ ఫీడ్‌లో కోట్‌లను షేర్ చేయండి';

  @override
  String get str1HikayeBaglantisiIstege => '1. కథనం లింక్ (ఐచ్ఛికం)';

  @override
  String get usernameStreakGunSeri =>
      '@username • 🔥 స్ట్రీక్ డే సీరియల్ • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir =>
      'నెలవారీ స్వయంచాలకంగా పునరుద్ధరించబడుతుంది';

  @override
  String get ornIncele => 'ఉదా: సమీక్ష';

  @override
  String get yetiskinIcerik18 => 'పెద్దల కంటెంట్ (18+)';

  @override
  String get yorumunuzGonderildi => 'మీ వ్యాఖ్య పంపబడింది!';

  @override
  String get baskaBirHikayedenIlham => 'మరో కథ స్ఫూర్తితో';

  @override
  String get baslikVeIcerikBos => 'శీర్షిక మరియు కంటెంట్ ఖాళీగా ఉండకూడదు!';

  @override
  String get lutfenOnceBirDilde =>
      'దయచేసి ముందుగా ఒక భాషలో శీర్షిక మరియు సందేశాన్ని వ్రాసి, ఆపై స్వయంచాలకంగా అనువదించండి.';

  @override
  String get herkeseGonder => 'ప్రతి ఒక్కరికీ పంపండి';

  @override
  String get kapakFotografi => 'కవర్ ఫోటో';

  @override
  String get cikar => 'ఆసక్తి';

  @override
  String get henuzYasVerisiBulunmuyor => 'ఇంకా వయస్సు డేటా లేదు.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'శీర్షిక (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'దయచేసి కోట్ లేదా టీజర్ వచనాన్ని నమోదు చేయండి.';

  @override
  String get mesajiniz => 'మీ సందేశం...';

  @override
  String get hataOlustuE => 'లోపం సంభవించింది: ఇ';

  @override
  String get bildirimlerGonderiliyor => '🚀 నోటిఫికేషన్‌లు పంపబడుతున్నాయి...';

  @override
  String get yalnizcaCodex => 'కోడెక్స్ మాత్రమే';

  @override
  String get toplulugunEnCokOkudugu =>
      'సంఘం ఎక్కువగా చదివే మరియు మాట్లాడే కథలు';

  @override
  String get ortakliktanCikar => 'భాగస్వామ్యం నుండి నిష్క్రమించండి';

  @override
  String get bolumKaydedildi => 'ఎపిసోడ్ రికార్డ్ చేయబడింది';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'సిస్టమ్ అడ్మినిస్ట్రేషన్, మోడరేషన్, ఫైనాన్స్ మరియు షోకేస్ సాధనాలను యాక్సెస్ చేయండి.';

  @override
  String get alintilandi => 'కోట్ చేయబడింది';

  @override
  String get dahaFazlaGor => 'మరిన్ని చూడండి';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'విజార్డ్‌తో ప్రారంభించండి (పరిచయం + 2 ముగింపులు)';

  @override
  String get str1Gun => '1 రోజు';

  @override
  String get gorselGonder => 'చిత్రాన్ని పంపండి';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'పెండింగ్‌లో ఉన్న సబ్‌స్క్రిప్షన్ అప్లికేషన్‌లు ఏవీ లేవు.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ ఆడియో కథలు & కథనాలు';

  @override
  String get bolumSilindi => 'విభాగం తొలగించబడింది';

  @override
  String get ornHarikaHaber => 'ఉదా: గొప్ప వార్త! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'మీ కథనాన్ని వివరించండి మరియు దానిని ప్రపంచంతో పంచుకోండి';

  @override
  String get hikayeleriniKesfetYazVe =>
      'మీ కథనాలను కనుగొనండి, వ్రాయండి మరియు భాగస్వామ్యం చేయండి.';

  @override
  String get hikayeyiGoruntule => 'కథనాన్ని వీక్షించండి';

  @override
  String get bildirimBasligi => 'నోటిఫికేషన్ శీర్షిక';

  @override
  String get ornYeniBolumYayinlandi =>
      'ఉదా: కొత్త ఎపిసోడ్ విడుదలైంది, ఇప్పుడే చదవండి! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'సమాజంలో కొత్త వెలుగు వెలిగిన రచయితలు';

  @override
  String get silinecek => 'తొలగించబడుతుంది';

  @override
  String get buPaneleErismekIcin =>
      'ఈ ప్యానెల్‌ను యాక్సెస్ చేయడానికి మీరు తప్పనిసరిగా లాగిన్ అవ్వాలి.';

  @override
  String get str2AlintiTeaserMetni => '2. కోట్ & టీజర్ టెక్స్ట్';

  @override
  String get henuzAktifOkurVerisi => 'ఇంకా క్రియాశీల రీడర్ డేటా లేదు.';

  @override
  String get tirnakIcineAl => '❝ దానిని కోట్స్‌లో చేర్చండి';

  @override
  String get ornBolum4 => 'ఉదా: అధ్యాయం 4';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ బహుభాషా ప్రకటన నవీకరించబడింది!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ కౌంట్ యూజర్ అప్‌డేట్ చేయబడింది, రిపేర్ చేయబడిన ప్రొఫైల్ లేదు!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'అధిక స్కోర్‌లతో దాచబడిన ముత్యాలు కనుగొనబడటానికి వేచి ఉన్నాయి';

  @override
  String get fiyat => 'PRICE (\\)';

  @override
  String get kirpBitisSil => 'ట్రిమ్ ఎండ్ (తొలగించు)';

  @override
  String get kapsamliSistemOnarimi => 'సమగ్ర వ్యవస్థ మరమ్మత్తు';

  @override
  String get romanVeyaOykuKurgusu => 'నవల లేదా చిన్న కథను సృష్టించండి';

  @override
  String get str4GorselDegradeTasarimi => '4. విజువల్ & గ్రేడియంట్ డిజైన్';

  @override
  String get henuzBolumEklenmemis => 'ఇంకా అధ్యాయాలు ఏవీ జోడించబడలేదు.';

  @override
  String get lutfenBirAlintiVeya1 => 'దయచేసి కోట్ లేదా బ్లర్బ్ రాయండి.';

  @override
  String get teaserPaylas => 'టీజర్‌ని షేర్ చేయండి';

  @override
  String get monetizationAndResponsibilities =>
      'డబ్బు సంపాదించడం, కొనుగోలు చేయడం మరియు బాధ్యతలు';

  @override
  String get voiceMappingsSaved => 'వాయిస్ మ్యాచ్‌లు రికార్డ్ చేయబడ్డాయి!';

  @override
  String get storyLinkOptional => '1. కథనం లింక్ (ఐచ్ఛికం)';

  @override
  String get quoteTeaserTextTitle => '2. కోట్ & టీజర్ టెక్స్ట్';

  @override
  String get writeCatchySentenceOrQuote =>
      'పాఠకుల దృష్టిని ఆకర్షించే ఒక పంచ్ వాక్యం లేదా కోట్ రాయండి.';

  @override
  String get authorNoteOptional => '3. రచయిత యొక్క గమనిక / వివరణ (ఐచ్ఛికం)';

  @override
  String get addShortNoteOrContext =>
      'మీరు సంక్షిప్త ఫుట్‌నోట్ లేదా సందర్భాన్ని జోడించవచ్చు.';

  @override
  String get imageAndGradientDesign => '4. విజువల్ & గ్రేడియంట్ డిజైన్';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'అనుకూల నేపథ్య ఫోటోను అప్‌లోడ్ చేయండి లేదా రంగు ప్రవణతలను అనుకూలీకరించండి.';

  @override
  String get copyrightBelongsToMe => 'ఈ కథ కాపీహక్కులు నావే.';

  @override
  String get matureContent18 => 'పెద్దల కంటెంట్ (18+)';

  @override
  String get storyContainsMatureContent => 'ఈ కథనంలో అడల్ట్ కంటెంట్ ఉంది.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'మీరు కోడెక్స్‌లో మాత్రమే చదవగలిగే ప్రత్యేకమైన సిరీస్';

  @override
  String get mostReadAndDiscussedStories =>
      'సంఘం ఎక్కువగా చదివే మరియు మాట్లాడే కథలు';

  @override
  String get top10ReadStories => 'అత్యధికంగా చదివిన టాప్ 10 కథనాలు';

  @override
  String get audioStoriesAndNarrations => '🎙️ ఆడియో కథలు & కథనాలు';

  @override
  String get episodesNarratedByMasters =>
      'మీరు మాస్టర్ వాయిస్ యాక్టర్స్ నుండి వినగలిగే ఎపిసోడ్‌లు';

  @override
  String get magicAdventureSchoolUniverses =>
      'మ్యాజిక్, అడ్వెంచర్, స్కూల్ మరియు లీనమయ్యే విశ్వాలు';

  @override
  String get newShiningAuthorsOfCommunity =>
      'సమాజంలో కొత్త వెలుగు వెలిగిన రచయితలు';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'అధిక స్కోర్‌లతో దాచబడిన ముత్యాలు కనుగొనబడటానికి వేచి ఉన్నాయి';

  @override
  String get manageAccountSecurityPreferences =>
      'మీ ఖాతా భద్రత మరియు వినియోగదారు ప్రాధాన్యతలను నిర్వహించండి.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'మీ రచనల నుండి డబ్బు సంపాదించండి, మీ రచయిత స్థితిని పెంచుకోండి మరియు ఈవెంట్‌లలో పాల్గొనండి.';

  @override
  String get platformRulesTermsPrivacy =>
      'ప్లాట్‌ఫారమ్ నియమాలు, ఉపయోగ నిబంధనలు మరియు గోప్యతా విధానాలు.';

  @override
  String get accessAdminToolsAndFinance =>
      'సిస్టమ్ అడ్మినిస్ట్రేషన్, మోడరేషన్, ఫైనాన్స్ మరియు షోకేస్ సాధనాలను యాక్సెస్ చేయండి.';

  @override
  String get startNewStory => 'కొత్త కథను ప్రారంభించండి';

  @override
  String get createNovelOrStoryPlot => 'నవల లేదా చిన్న కథను సృష్టించండి';

  @override
  String get shareQuoteInExploreFeed => 'డిస్కవరీ ఫీడ్‌లో కోట్‌లను షేర్ చేయండి';

  @override
  String get supportReply => 'మద్దతు ప్రతిస్పందన';

  @override
  String get invalidImageUrlWarning => '⚠️ చెల్లని చిత్ర URL';

  @override
  String get incomeHeader => 'ఆదాయం';

  @override
  String get expenseHeader => 'వెళ్తుంది';

  @override
  String get salesHeader => 'అమ్మకం';

  @override
  String get bulkSystemMessage => 'బల్క్ సిస్టమ్ సందేశం';

  @override
  String get sendsNotificationToAllUsers =>
      'వినియోగదారులందరికీ నోటిఫికేషన్ పంపుతుంది.';

  @override
  String get languageSpecificBulkNotification =>
      'భాష-నిర్దిష్ట బల్క్ నోటిఫికేషన్';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'ఇది వినియోగదారుల పరికర భాష ప్రకారం ఎమోజి ఫ్లవర్ నోటిఫికేషన్‌లను పంపుతుంది.';

  @override
  String get updateRankings => 'ర్యాంకింగ్‌ని నవీకరించండి';

  @override
  String get repairsRecordOrderData =>
      'రిపేర్లు సీక్వెన్స్ డేటాను సేవ్ చేస్తాయి.';

  @override
  String get comprehensiveSystemRepair => 'సమగ్ర వ్యవస్థ మరమ్మత్తు';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'మొత్తం ఘోస్ట్ డేటాను తొలగిస్తుంది మరియు కౌంటర్‌లను నిజమైన డేటాకు సమకాలీకరిస్తుంది.';

  @override
  String get coverPhotoLabel => 'కవర్ ఫోటో';

  @override
  String get coverPhotoDesc =>
      'మీ ప్రొఫైల్ ఎగువన కనిపించే పెద్ద చిత్రం. సిఫార్సు చేయబడింది: 1500x500px';

  @override
  String get profilePhotoLabel => 'ప్రొఫైల్ ఫోటో';

  @override
  String get profilePhotoDesc =>
      'మీ కథనాలు మరియు వ్యాఖ్యలలో కనిపించే వృత్తాకార అవతార్.';

  @override
  String get silverTier => 'వెండి';

  @override
  String get goldTier => 'బంగారం';

  @override
  String get payAction => 'చెల్లించండి';

  @override
  String get deleteStoryPermanentlyDesc =>
      'ఈ చర్య రద్దు చేయబడదు. మీ కథనం, దాని అధ్యాయాలు మరియు అక్షరాలు పూర్తిగా తొలగించబడ్డాయి.';

  @override
  String get sendAction => 'పంపండి';

  @override
  String get quotedLabel => 'కోట్ చేయబడింది';

  @override
  String get likesLabel => 'ఇష్టం';

  @override
  String get commentLikesLabel => 'వ్యాఖ్య ఇష్టాలు';

  @override
  String get newReplyLabel => 'కొత్త ప్రత్యుత్తరం';

  @override
  String get chaptersHeader => 'విభాగాలు';

  @override
  String get appearanceHeader => 'వీక్షణ';

  @override
  String get libraryNav => 'లైబ్రరీ';

  @override
  String get evetOkumaEkraninda => 'అవును! రీడింగ్ స్క్రీన్‌పై';

  @override
  String get epikDunyalar => 'ఎపిక్ వరల్డ్స్';

  @override
  String get kaldiginYerdenDevamEt => 'మీరు ఎక్కడ వదిలేశారో అక్కడ కొనసాగించండి';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'సమయం ఒక భ్రమ; మేమిద్దరం ఆ భ్రమలో పోయిన రెండు ఆత్మలమే.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'ధర సెట్టింగ్‌లను సవరించడానికి, మీరు ముందుగా రచయిత పోర్టల్ నుండి చెల్లించిన అసలైన పనిని ప్రచురించాలి.';

  @override
  String get danAlmakGerekebilirVeya =>
      'మీరు దీన్ని మెయిన్‌స్క్రీన్ నుండి పొందవలసి రావచ్చు';

  @override
  String get sifremiUnuttum => 'నా పాస్‌వర్డ్ మర్చిపోయారా?';

  @override
  String get kalbimeDanisirim => 'నేను నా హృదయాన్ని సంప్రదిస్తాను';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'స్టోరీ వరల్డ్ అనేది కథ యొక్క విశ్వాన్ని వివరించడానికి మిమ్మల్ని అనుమతించే ఒక ప్రత్యేక విభాగం. దీనికి మూడు ట్యాబ్‌లు ఉన్నాయి:\\n\\n• పాత్రలు: కథనంలోని పాత్రల ప్రొఫైల్‌లు, లక్షణాలు మరియు సంబంధాలు.\\n• ప్రపంచం & నిఘంటువు: కథనానికి సంబంధించిన నిబంధనలు, స్థలాలు మరియు కాన్సెప్ట్‌లు నిర్దిష్టంగా ఉంటాయి.\\n• టైమ్‌లైన్: కథనంలోని ఈవెంట్‌ల కాలక్రమ క్రమం.\\n\\nకథన వివరాల పేజీలో.';

  @override
  String get tartismaCodex => 'చర్చ - కోడెక్స్';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount అధ్యాయం';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'రచయిత బ్యాడ్జ్ లోపం: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'పనితీరు మెట్రిక్స్';

  @override
  String get hikayeDiliniSecin => 'కథ భాషను ఎంచుకోండి';

  @override
  String get maceraVeKesif => 'సాహసం మరియు అన్వేషణ';

  @override
  String get baglanmadi => 'కనెక్ట్ కాలేదు!';

  @override
  String get islemIptalEdildi => 'లావాదేవీ రద్దు చేయబడింది.';

  @override
  String get googlePlayStoreGuvenli => 'Google Play Store సురక్షిత చెల్లింపు';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs నమోదిత వినియోగదారు';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'ముగింపు సమయం ప్రారంభం కంటే ముందుగానే ఉండాలి!';

  @override
  String get kuslar => 'పక్షులు';

  @override
  String get ispanya => 'స్పెయిన్';

  @override
  String get ctrOrani => 'CTR రేటు';

  @override
  String get premium => 'ప్రీమియం\\';

  @override
  String get hizliGecildi => 'ఇది వేగంగా ఉంది';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return '$coinCost నాణేలతో అన్‌లాక్ చేయండి';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'జోడించబడింది: $widget.కరెంట్ ఎఫెక్ట్స్!.పొడవు';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'బ్యాక్‌గ్రౌండ్ మెసేజ్ హ్యాండ్లర్ లోపం: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'బల్క్ కొనుగోలు తగ్గింపు (మొత్తం పుస్తకం)';

  @override
  String get aytugCan => 'Aytug కెన్';

  @override
  String get empatiVeSefkat => 'సానుభూతి మరియు కరుణ';

  @override
  String get yetersizBakiyeVeyaBir =>
      'తగినంత నిధులు లేవు లేదా లోపం సంభవించింది.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'ఈ విభాగాన్ని మీ చందాదారుల కోసం మాత్రమే చేయండి.';

  @override
  String get codexCoinPackage => 'కోడెక్స్ కాయిన్ ప్యాకేజీ';

  @override
  String get muzikZatenCaliyor => 'సంగీతం ఇప్పటికే ప్లే అవుతోంది.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper డీబగ్: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'విక్రయ నివేదికలు';

  @override
  String get subscriptionpricecoins => 'చందాPriceCoins';

  @override
  String get goToProfileSettings =>
      'టర్కిష్, ఇంగ్లీష్ మరియు ఇతర మద్దతు ఉన్న భాషల మధ్య మారడానికి ప్రొఫైల్ > సెట్టింగ్‌లు > భాషకి వెళ్లండి.';

  @override
  String get hakkimizda => 'మా గురించి';

  @override
  String get kategori => 'వర్గం';

  @override
  String get guvendigimInsanlaraSorarim => 'నేను విశ్వసించే వారిని అడుగుతాను';

  @override
  String get kalpCarpintisi => 'గుండె దడ';

  @override
  String get sistemTemaAyarlari => 'సిస్టమ్ & థీమ్ సెట్టింగ్‌లు';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x వేగం';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee నాణేలు';
  }

  @override
  String get butonuylaErisebilirsiniz =>
      'మీరు దీన్ని బటన్‌తో యాక్సెస్ చేయవచ్చు.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'మీ ఇన్‌బాక్స్‌లో మీకు ఇమెయిల్ కనిపించకుంటే, దయచేసి మీ **స్పామ్** ఫోల్డర్‌ని తనిఖీ చేయండి.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg క్రితం';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'యుద్ధంలో మీరు ఏ ఆయుధాన్ని ఎంచుకుంటారు?';

  @override
  String get insanSesiniOnPlana => 'మానవ స్వరాన్ని తెరపైకి తెస్తుంది';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'మీ మొదటి కథనాన్ని సృష్టించడానికి';

  @override
  String get aylikAbonelik => 'నెలవారీ చందా';

  @override
  String get gonderiniYenidenPaylasti =>
      '] మీ పోస్ట్‌ని మళ్లీ భాగస్వామ్యం చేసారు.';

  @override
  String get elaraYilmaz => 'ఎలారా యిల్మాజ్';

  @override
  String populerAkisHatasiE(Object e) {
    return 'జనాదరణ పొందిన స్ట్రీమ్ లోపం: $e';
  }

  @override
  String get istatistiklerPerformans => 'గణాంకాలు & పనితీరు';

  @override
  String get butonunuKullanin => 'బటన్ ఉపయోగించండి.';

  @override
  String get morRuya => 'పర్పుల్ కల';

  @override
  String get ruyalarindaNeGorursun => 'మీ కలలలో మీరు ఏమి చూస్తారు?';

  @override
  String get liderBenYonetirim => 'నాయకుడు - నేను నడిపిస్తున్నాను';

  @override
  String get studyoYankisi => 'స్టూడియో ఎకో';

  @override
  String get yazarinMelekYatirimcisiOl =>
      'రచయిత యొక్క ఏంజెల్ ఇన్వెస్టర్ అవ్వండి';

  @override
  String get str45CodexCoinsCredited =>
      '45 కోడెక్స్ నాణేలు ప్రతి నెల స్వయంచాలకంగా మీ ఖాతాకు జమ చేయబడతాయి.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'మీరు ఎగువ బార్‌లోని బెల్ చిహ్నం నుండి మీ నోటిఫికేషన్‌లను యాక్సెస్ చేయవచ్చు. మీరు కొత్త అనుచరులు, ఎపిసోడ్ ఇష్టాలు, వ్యాఖ్యలు మరియు సరిపోలికలు వంటి ఈవెంట్‌ల నోటిఫికేషన్‌లను స్వీకరిస్తారు.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'ఫార్మాట్‌లలో ఒకదాన్ని ఎంచుకోవడం ద్వారా మీ అధ్యాయాలను వ్రాయడం ప్రారంభించండి. మీరు అధునాతన రిచ్ టెక్స్ట్ ఎడిటర్‌తో మీ వచనాన్ని ఫార్మాట్ చేయవచ్చు.';

  @override
  String get baskalariniKorumayaCalisirim =>
      'నేను ఇతరులను రక్షించడానికి ప్రయత్నిస్తాను';

  @override
  String get hikayeninBuKisminiHenuz =>
      'మీరు కథలోని ఈ భాగాన్ని ఇంకా వ్రాయలేదు...';

  @override
  String get digerBelirtilmemis => 'ఇతర / పేర్కొనబడలేదు';

  @override
  String get hikayeTamamlandiMi => 'కథ పూర్తయిందా?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'ప్రొఫైల్ పొందడంలో లోపం: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'మీరు ప్రొఫైల్ > సెట్టింగ్‌లు > ఖాతా నిర్వహణ నుండి మీ ఖాతాను శాశ్వతంగా తొలగించవచ్చు. తొలగింపు కోసం పాస్‌వర్డ్ ధృవీకరణ అవసరం. ఈ చర్య తిరిగి పొందలేనిది మరియు మీ అన్ని కథనాలు, వ్యాఖ్యలు మరియు డేటా శాశ్వతంగా తొలగించబడతాయి.';

  @override
  String get abonelikBasarili => 'సభ్యత్వం విజయవంతమైంది!';

  @override
  String get esi => 'భార్య';

  @override
  String get sirlar => 'రహస్యాలు';

  @override
  String get enKaliteliGorunumIcin =>
      'ఉత్తమ నాణ్యత వీక్షణ కోసం, 1:1 నిష్పత్తి (స్క్వేర్) మరియు కనీసం 1080x1080px పరిమాణంతో చిత్రాన్ని ఎంచుకోవాలని మేము సిఫార్సు చేస్తున్నాము.';

  @override
  String get rusca => '🇷🇺 రష్యన్ (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'సంక్షిప్త వివరణ (సారాంశం / బ్లర్బ్)';

  @override
  String get kalkisaSonOnSaniye =>
      'టేకాఫ్ కావడానికి పది సెకన్లు. ప్రపంచం క్రింద కొద్దిగా నీలిరంగు బిందువుగా మారే వరకు నేను వెనక్కి తిరిగి చూడలేదు. మేము జీవించి ఉన్న చివరి వ్యక్తులు.';

  @override
  String get ogle => 'మధ్యాహ్నం';

  @override
  String get eserUcretlendirmesi => 'పని ధర';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.మిగిలిన రోజులు';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'ఎక్కడికీ కనెక్ట్ కాలేదు (ఎంచుకోవడానికి నొక్కండి)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'ఏంజెల్ ఇన్వెస్టర్స్ ఆఫ్ ది స్టోరీ (బాస్ వాల్)';

  @override
  String get yonetimPaneli => 'అడ్మినిస్ట్రేషన్ ప్యానెల్';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'ధృవీకరణ ఇమెయిల్ మళ్లీ పంపబడింది. దయచేసి మీ ఇన్‌బాక్స్‌ని తనిఖీ చేయండి.';

  @override
  String get yeniProfilCercevenAktif =>
      'మీ కొత్త ప్రొఫైల్ ఫ్రేమ్ సక్రియంగా ఉంది!';

  @override
  String get karanlikOrmanaDogruKossun =>
      'అతన్ని చీకటి అడవి వైపు పరుగెత్తనివ్వండి';

  @override
  String get yasSiniri => 'వయో పరిమితి';

  @override
  String get kategori1 => 'వర్గం *';

  @override
  String get seftali => '🍑 పీచు';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'విజయవంతమైంది';

  @override
  String get ispanyolcaEs => 'స్పానిష్ (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'అన్ని ప్రకటనలు తీసివేయబడ్డాయి, అంతరాయం లేని పఠన అనుభవం.';

  @override
  String get ortalamaOkunmaHikaye => 'సగటు చదువులు / కథలు';

  @override
  String get derinSulardaGecenBir => 'లోతైన నీటిలో మనుగడ కోసం పోరాటం.';

  @override
  String get cevrimici => ') • ఆన్‌లైన్';

  @override
  String get gecmistenSil => 'చరిత్ర నుండి తొలగించండి';

  @override
  String get sosyalMedyaBaglantilar => 'సోషల్ మీడియా & లింక్‌లు';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle ప్రత్యక్ష ప్రసారం చేస్తున్నారు! ఇప్పుడే చదవడం ప్రారంభించండి.';
  }

  @override
  String get userProfileSynced => '👤 వినియోగదారు ప్రొఫైల్ సమకాలీకరించబడింది';

  @override
  String get kapakResmi => 'ముఖచిత్రం';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - ప్రొఫైల్ - కోడెక్స్';
  }

  @override
  String get yazili => 'వ్రాయబడింది';

  @override
  String get tartismaKonusu => 'చర్చా అంశం';

  @override
  String get googlePlayUzerinden => 'Google Play ద్వారా';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return '$widget.స్టోరీటైటిల్ నుండి వినండి - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount బల్క్ డిస్కౌంట్';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'పేరాలు.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'కథ శీర్షిక';

  @override
  String get hizSpeed => 'వేగం';

  @override
  String get yeniMesajYaz => 'కొత్త సందేశాన్ని వ్రాయండి';

  @override
  String get yildizTozuGunlukleri => 'స్టార్‌డస్ట్ క్రానికల్స్';

  @override
  String get affederimHerkesHataYapar =>
      'నన్ను క్షమించండి, అందరూ తప్పులు చేస్తారు';

  @override
  String get topluBildirimGonder => 'మాస్ నోటిఫికేషన్ పంపండి';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'ప్రొఫైల్_పిక్_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'మిస్టీరియస్ ఐలాండ్: మొదటి అడుగు';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'మ్యాచ్_ప్రొఫైల్స్/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'నోటిఫికేషన్ అనుమతి మంజూరు!';

  @override
  String get magarayaSaklan => 'గుహలో దాక్కోండి';

  @override
  String get arabic1 => 'అరబిక్';

  @override
  String get kitapOkurArastirmaYaparim =>
      'పుస్తకాలు చదువుతాను, పరిశోధన చేస్తాను.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice నాణేలు / అధ్యాయం';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(వీక్షణలు) వీక్షణలు';
  }

  @override
  String get earnedcoins => 'సంపాదించిన నాణేలు';

  @override
  String get birHikayeninDetaySayfasinda => 'కథ వివరాల పేజీలో';

  @override
  String get arkadaslarimlaVakitGeciririm =>
      'నేను నా స్నేహితులతో సమయం గడుపుతాను';

  @override
  String get geriBildirimlerIletisim => 'అభిప్రాయం & సంప్రదించండి';

  @override
  String get aylikAbonelikUcretiCodex =>
      'నెలవారీ చందా రుసుము (కోడెక్స్ కాయిన్):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'బల్క్ నోటిఫికేషన్ తొలగింపు లోపం (కొన్ని ఇప్పటికే తొలగించబడి ఉండవచ్చు): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'బటన్‌ను క్లిక్ చేయడం ద్వారా మీరు కొత్త కథనాన్ని సృష్టించవచ్చు. మీ కథనానికి శీర్షిక, కవర్ చిత్రం, వర్గం, ట్యాగ్‌లు మరియు పాత్ర సమాచారాన్ని జోడించండి. అప్పుడు';

  @override
  String get satinAlmalarGeriYukleniyor => 'కొనుగోళ్లను పునరుద్ధరిస్తోంది...';

  @override
  String get bolumlerHalinde => 'విభాగాలలో';

  @override
  String get okumaEkranininAltKismindaki =>
      'రీడింగ్ స్క్రీన్ దిగువన ఉన్న వ్యాఖ్య చిహ్నంపై క్లిక్ చేయడం ద్వారా మీరు ఎపిసోడ్‌పై వ్యాఖ్యానించవచ్చు. మీరు టెక్స్ట్‌లో ఒక పేరాని కూడా ఎంచుకోవచ్చు మరియు ఆ విభాగానికి నేరుగా ఇన్‌లైన్ వ్యాఖ్యను వ్రాయవచ్చు.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ వినియోగదారు ప్రొఫైల్‌ను సమకాలీకరించడంలో లోపం: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'నిశ్శబ్ద సమకాలీకరణ గణాంకాల లోపం: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'వీక్లీ లీడర్‌బోర్డ్';

  @override
  String get toplamBegeni => 'మొత్తం ఇష్టాలు';

  @override
  String get okuyucuSeviyeGruplariRpg => 'రీడర్ స్థాయి సమూహాలు (RPG)';

  @override
  String get ingilizceEn => 'ఇంగ్లీష్ (EN)';

  @override
  String get dunyayiDegistirenBirBulusla => 'ప్రపంచాన్ని మార్చిన ఆవిష్కరణతో';

  @override
  String get mutluDonus => 'హ్యాపీ రిటర్న్';

  @override
  String get terkSayisi => 'డ్రాపౌట్‌ల సంఖ్య';

  @override
  String get karanlikSular => 'డార్క్ వాటర్స్';

  @override
  String get studyoMikseri => 'స్టూడియో మిక్సర్';

  @override
  String get golgeSehir => 'షాడో సిటీ';

  @override
  String get hikayeBasariylaYayinlandi => 'కథనం విజయవంతంగా ప్రచురించబడింది!';

  @override
  String get zirveOdakClimax => 'సమ్మిట్ ఫోకస్ (క్లైమాక్స్)';

  @override
  String get okumayaHazirMisin => 'మీరు చదవడానికి సిద్ధంగా ఉన్నారా?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'మీరు మీ కథనాన్ని వ్రాయగల లేదా సవరించగల సహ రచయితలను జోడించండి.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'వినియోగదారు పేరు మార్పులు పరిమితం చేయబడ్డాయి. $days తర్వాత మీరు కొత్త పేరును ఎంచుకోవచ్చు.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'నేను ] అయ్యాను! మీరు ఏ పాత్ర? #కోడెక్స్';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'నేను విశ్వం యొక్క చివరి అంచున నిలబడితే, వెనక్కి తిరిగి చూసేందుకు ఏమీ లేదు.';

  @override
  String get kitaplar => 'పుస్తకాలు';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 వినియోగదారు ప్రొఫైల్ కాష్ చేయబడింది: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'కోడెక్స్ కాయిన్ అనేది యాప్‌లో వర్చువల్ కరెన్సీ. మీరు ఈ క్రింది మార్గాల్లో సంపాదించవచ్చు:\\n\\n• రోజువారీ లాగిన్\\n• కథనాలను చదవడం\\n• వ్యాఖ్యానించడం\\n• సాధన బ్యాడ్జ్‌లను సంపాదించడం\\n• లీడర్‌బోర్డ్‌లో అధిక ర్యాంక్\\n\\nఅలాగే కాయిన్ స్టోర్\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'మీరు చిహ్నాన్ని క్లిక్ చేయడం ద్వారా రచయితకు కాయిన్ చిట్కాను పంపవచ్చు. రచయితకు మద్దతు ఇవ్వడానికి ఇది గొప్ప మార్గం.';

  @override
  String get tumVerileriToplarim => 'నేను మొత్తం డేటాను సేకరిస్తాను';

  @override
  String get matchBenzerOkumaZevklerine =>
      'సరిపోలిక అనేది సారూప్య పఠన అభిరుచులతో ఇతర పాఠకులతో సరిపోలడానికి మిమ్మల్ని అనుమతించే సామాజిక లక్షణం. మీరు టిండెర్ లాంటి స్వైప్ ఇంటర్‌ఫేస్‌తో ఇతర వినియోగదారులను ఇష్టపడవచ్చు లేదా పాస్ చేయవచ్చు. మ్యూచువల్ లైక్ ఉంటే, మీరు మ్యాచ్ అవుతారు మరియు మీరు నేరుగా చాట్‌ని ప్రారంభించవచ్చు. మీరు ఫిల్టర్ సెట్టింగ్‌లతో మీ ప్రాధాన్య శైలి మరియు భాషా ప్రమాణాలను పేర్కొనవచ్చు.';

  @override
  String get populer => 'జనాదరణ పొందినది';

  @override
  String get dunya => 'ప్రపంచం';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'మీరు ఇంకా రీడర్ నిర్ణయాన్ని జోడించలేదు.\\nమీరు గరిష్టంగా 2 విభిన్న మార్గాలను జోడించవచ్చు.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'ఆడియో ప్లేయర్‌ని సృష్టించడం సాధ్యపడలేదు: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'సభ్యత్వం Google Play ద్వారా నిర్వహించబడుతుంది. గడువు తేదీకి కనీసం 24 గంటల ముందు రద్దు చేయకపోతే ఇది స్వయంచాలకంగా పునరుద్ధరించబడుతుంది.';

  @override
  String get buyu => 'మంత్రము';

  @override
  String get yuksekOnemliBildirimler => 'అధిక ముఖ్యమైన నోటిఫికేషన్‌లు';

  @override
  String get isimsiz => 'శీర్షిక లేని';

  @override
  String get belcika => 'బెల్జియం';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'ధర విజయవంతంగా నవీకరించబడింది! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink ఒక ఇమెయిల్ పంపండి. Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) మరియు Sie auf den Linkని క్లిక్ చేయండి.';

  @override
  String get degradeRengiSecin => 'గ్రేడియంట్ కలర్ ఎంచుకోండి';

  @override
  String get yazardanOzel => '📖 రచయిత నుండి ప్రత్యేకం';

  @override
  String get ozelLinkUrlHttps => 'అనుకూల లింక్ URL (https://...)';

  @override
  String get etiketler => 'TAGS';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ సిస్టమ్ రిపేర్ చేయబడింది: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'వెంటనే చర్యలు తీసుకుంటాను';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'కథన శోధన లోపం: $e';
  }

  @override
  String get bildirim => 'నోటిఫికేషన్';

  @override
  String get hayattaEnOnemliDegerin =>
      'జీవితంలో మీ అత్యంత ముఖ్యమైన విలువ ఏమిటి?';

  @override
  String get buBolumSadeceYazarin =>
      'ఈ విభాగం రచయిత యొక్క చందాదారులకు మాత్రమే ప్రత్యేకం. దీన్ని చదవడానికి మీరు తప్పనిసరిగా రచయితకు సభ్యత్వాన్ని పొందాలి.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] వ్యాఖ్యకు ప్రత్యుత్తరం ఇచ్చారు: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'రచయితకు నాణెం చిట్కాను పంపడానికి రీడింగ్ స్క్రీన్‌లో చిహ్నం. ఇది\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'ఇమెయిల్ ఇంకా ధృవీకరించబడలేదు. దయచేసి మీ ఇన్‌బాక్స్‌లోని లింక్‌పై క్లిక్ చేయండి.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'మీరు బ్లాక్ చేసిన వినియోగదారులను జాబితా చేయండి మరియు నిర్వహించండి.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'నేను అతని నుండి కళ్ళు తీయలేకపోయాను. వర్షంలో ఇద్దరం మాత్రమే ఉన్నాం మరియు సమయం ఆగిపోయినట్లు ఉంది.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio అనేది మీ కథనాన్ని ఆడియోతో రికార్డ్ చేయడానికి మిమ్మల్ని అనుమతించే ఒక ప్రొఫెషనల్ సాధనం. మీరు ఆడియోను రికార్డ్ చేయవచ్చు, పాజ్ చేయవచ్చు, మార్కర్‌లను జోడించవచ్చు, వేగాన్ని సర్దుబాటు చేయవచ్చు మరియు మీ రికార్డింగ్‌ని సవరించవచ్చు. రికార్డ్ చేయబడిన శబ్దాలు మీ కథలోని భాగాలకు వాయిస్ నేరేషన్‌గా జోడించబడతాయి.';

  @override
  String get sifirlamaMailiGonderilemedi => 'రీసెట్ ఇమెయిల్ పంపడంలో విఫలమైంది:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'లోపం: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'పూర్తయింది!';

  @override
  String get instagramKullaniciAdi => 'Instagram వినియోగదారు పేరు';

  @override
  String get reenviarEmailDeVerificaco =>
      'Reenviar ఇ-మెయిల్ కూడా ధృవీకరించబడింది';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'నేపథ్యంలో స్వీకరించిన సందేశం: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'చాట్ సృష్టి లోపం: వినియోగదారు డేటా కనుగొనబడలేదు';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- పుట్టినతేదీ=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'కేవలం ఆడియో ప్లగిన్ కనుగొనబడలేదు: $e';
  }

  @override
  String get profildekiKanalAdi => 'ప్రొఫైల్‌లో ఛానెల్ పేరు';

  @override
  String get yonet => 'నిర్వహించండి';

  @override
  String get yazarAdiVeyaKullanici =>
      'రచయిత పేరు లేదా వినియోగదారు పేరును నమోదు చేయండి';

  @override
  String get hikayeAyarlariMetaVerileri => 'స్టోరీ సెట్టింగ్‌లు & మెటాడేటా';

  @override
  String get toplulukGundemi => 'కమ్యూనిటీ ఎజెండా';

  @override
  String get userProfileSynced1 => '✅ వినియోగదారు ప్రొఫైల్ సమకాలీకరించబడింది';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'వాదన శోధన లోపం: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'మీ కథనం పూర్తయితే, ఈ ఎంపికను ఆన్ చేయండి.';

  @override
  String countKullanici(int count, String pct) {
    return '$count వినియోగదారులు (%$count)';
  }

  @override
  String get caylak => 'రూకీ';

  @override
  String get baslangicSecildiIlerletip => 'ఎంచుకున్న ప్రారంభించండి. ముందుకు';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'మీరు నిర్ధారించిన తర్వాత, పేర్కొన్న మొత్తం మీ వాలెట్ నుండి తీసివేయబడుతుంది. మీ మద్దతు నేరుగా రచయితకు చేరుతుంది!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'సంగీత సేవ అందుబాటులో లేదు - దాటవేయబడింది.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'ఇన్‌పుట్ ఫైల్ కనుగొనబడలేదు: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'మీకు ఇప్పటికే ఛానెల్ ఉంది. మీరు ఒక ఛానెల్‌ని మాత్రమే సృష్టించగలరు.';

  @override
  String get enAktifKullanicilarOkuma => '⏱️ చాలా యాక్టివ్ యూజర్‌లు & పఠన సమయం';

  @override
  String get toplamBolum => 'మొత్తం విభాగం';

  @override
  String get emailAdresineBirDogrulama =>
      'మేము ఇమెయిల్‌కి ధృవీకరణ లింక్‌ని పంపాము. దయచేసి మీ ఇన్‌బాక్స్ (మరియు స్పామ్) తనిఖీ చేసి, లింక్‌పై క్లిక్ చేయండి.';

  @override
  String get isiHaritasi => 'హీట్‌మ్యాప్';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'ఇంటరాక్టివ్ కథలలో, పాఠకులు వారు చేసే ఎంపికలతో కథ యొక్క గమనాన్ని నిర్ణయిస్తారు.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'రచయితలు తమ లాక్ చేయబడిన విభాగాల నుండి కొంత నాణెం ఆదాయాన్ని నిజమైన డబ్బుగా మార్చగలరు. మీరు మీ వాలెట్ స్క్రీన్‌పై మీ స్థూల ఆదాయాలు, పన్ను మినహాయింపులు మరియు నికర ఆదాయాలను చూడవచ్చు. మీరు కనీస మొత్తాన్ని చేరుకున్నప్పుడు మీరు ఉపసంహరణ అభ్యర్థనను సృష్టించవచ్చు.';

  @override
  String get favoriRepligimOldu => 'అది నాకు ఇష్టమైన లైన్ అయింది';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'ప్రకటన వచనం ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice నాణేలు';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'వేలాది అసలైన కథనాలను చదవండి, మీ స్వంత ప్రపంచాన్ని వ్రాయండి మరియు పెద్ద పాఠకుల సంఘంతో పరస్పర చర్య చేయండి.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutesmin క్రితం';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'లోపం వినియోగదారు ప్రొఫైల్: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'మీకు ప్రమాదం ఎదురైనప్పుడు మీ మొదటి స్పందన ఏమిటి?';

  @override
  String get maincharacters => 'ప్రధాన పాత్రలు';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ నగరం మరియు దేశం పంపిణీ';

  @override
  String get deniseFrancais => 'డెనిస్ (ఫ్రాంకైస్)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'గణాంకాలు, విక్రయాలు, ఉపసంహరణ అభ్యర్థనలు, రచయిత నిర్ధారణలు, దుకాణం ముందరి మరియు సిస్టమ్ సెట్టింగ్‌లతో సహా అన్ని అడ్మినిస్ట్రేటివ్ సాధనాలను యాక్సెస్ చేయండి.';

  @override
  String get kelimelerDiplomasiEnIyi => 'పదాలు - దౌత్యం ఉత్తమ ఆయుధం';

  @override
  String get barisGetirenBirLider => 'శాంతిని కలిగించే నాయకుడిగా';

  @override
  String get abonelikBasvurulari => 'సబ్‌స్క్రిప్షన్ అప్లికేషన్‌లు';

  @override
  String get icerikBos => 'కంటెంట్ ఖాళీగా ఉంది...';

  @override
  String get silver => 'సిల్వర్';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'యూజర్_ప్రొఫైల్_$userId';
  }

  @override
  String get finansalGelirPipeline => 'ఫైనాన్షియల్ ఇన్కమ్ పైప్లైన్';

  @override
  String get emojiEkleHizliDokun => 'ఎమోజీని జోడించండి (త్వరిత నొక్కండి):';

  @override
  String get ortalamaBegeniHikaye => 'సగటు ఇష్టాలు / కథనాలు';

  @override
  String get murdum => '🌙 ప్లం';

  @override
  String get epostamiDogruladim => 'నేను నా ఇమెయిల్‌ని ధృవీకరించాను';

  @override
  String get buEserUcretsizdirGelir =>
      'ఈ పని ఉచితం. రాబడి గణాంకాలను చూడాలంటే, మీరు తప్పనిసరిగా ఉత్పత్తి ప్రీమియం / సెట్టింగ్‌ల ప్యానెల్ నుండి చెల్లించాలి.';

  @override
  String unlockAllChaptersFor(Object price) {
    return '$price నాణేల కోసం అన్ని అధ్యాయాలను అన్‌లాక్ చేయాలా? (20% తగ్గింపు!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'CompleteProfileScreenలో వినియోగదారు కౌంటర్‌ని పొందడంలో విఫలమైంది: $e';
  }

  @override
  String get inceleniyor => 'సమీక్షలో ఉంది';

  @override
  String get premiumUyeliginizAktif => 'మీ ప్రీమియం సభ్యత్వం సక్రియంగా ఉంది!';

  @override
  String get enPopuler => 'అత్యంత ప్రజాదరణ పొందినది';

  @override
  String get ispremium => 'ప్రీమియం';

  @override
  String get bizeUlasin => 'మమ్మల్ని సంప్రదించండి';

  @override
  String get sesiTakipEt => 'వాయిస్ అనుసరించండి';

  @override
  String get startingCharacterSession =>
      '🤖 క్యారెక్టర్ సెషన్‌ను ప్రారంభిస్తోంది...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'ప్రొఫైల్ లోడింగ్ లోపం: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'మీరు యాప్‌లో సందేశం ద్వారా ఇతర వినియోగదారులతో ఒకరితో ఒకరు చాట్ చేయవచ్చు. మీరు కమ్యూనిటీ ఛానెల్‌లలో చేరడం ద్వారా గ్రూప్ చాట్‌లలో కూడా పాల్గొనవచ్చు. ఛానెల్‌లు నిర్దిష్ట అంశాల చుట్టూ నిర్వహించబడతాయి.';

  @override
  String get yeniKesifler => '✨ కొత్త ఆవిష్కరణలు';

  @override
  String get okumaAlaniGenisligi => 'రీడింగ్ ఏరియా వెడల్పు';

  @override
  String kesfetHatasiE(Object e) {
    return 'కనుగొనడంలో లోపం: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'లీడర్‌బోర్డ్ వివిధ కొలమానాల ప్రకారం రచయితలను ర్యాంక్ చేస్తుంది:\\n\\n• పదాల గణన\\n• రచనల సంఖ్య\\n• రీడింగ్‌ల సంఖ్య\\n• అధ్యాయాల సంఖ్య\\n• రివ్యూ స్కోర్\\n• వ్యాఖ్యల సంఖ్య\\n• అనుచరుల సంఖ్య\\n\\nమీరు వేర్వేరు కొలమానాలను ఎంచుకోవడం ద్వారా ఫిల్టర్ చేయవచ్చు. టాప్ 3 వినియోగదారులు పోడియంపై ప్రత్యేకంగా ప్రదర్శించబడ్డారు.';

  @override
  String get bolumBasinaUcret => 'ఒక్కో ఎపిసోడ్ ధర';

  @override
  String diffindaysGunOnce(Object diff) {
    return 'రోజుల క్రితం $diff.inDays';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) కోడెక్స్ కాయిన్‌తో సపోర్టర్ అవ్వండి';
  }

  @override
  String get codexTarziYorumlar => 'కోడెక్స్ శైలి వ్యాఖ్యలు';

  @override
  String get uyariDallananHikayelerYazmak =>
      'హెచ్చరిక: శాఖాపరమైన కథలు రాయడం తీవ్రమైన దృష్టి మరియు ప్రణాళికను తీసుకుంటుంది. ఇది చాలా కష్టమైన జాతి. అనుభవజ్ఞులైన రచయితలకు మాత్రమే సిఫార్సు చేయబడింది.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'రీడింగ్ స్క్రీన్‌లోని టూల్‌బార్‌లోని స్పీకర్ చిహ్నాన్ని క్లిక్ చేయడం ద్వారా మీరు రీడింగ్ అలౌడ్ మోడ్‌ను ఆన్ చేయవచ్చు. యాప్ మీకు విభాగాన్ని బిగ్గరగా చదువుతుంది. మీరు పఠన వేగం మరియు వాల్యూమ్‌ను సర్దుబాటు చేయవచ్చు. మీ పురోగతి స్వయంచాలకంగా సేవ్ చేయబడుతుంది.';

  @override
  String get kategoriOlustur => 'వర్గాన్ని సృష్టించండి';

  @override
  String get premiumexpirydate => 'ప్రీమియం గడువు తేదీ';

  @override
  String get premiumSubscriptionProductNot =>
      'ప్రీమియం సబ్‌స్క్రిప్షన్ ఉత్పత్తి కనుగొనబడలేదు';

  @override
  String get buOzellikSuAn => 'ఈ ఫీచర్ ప్రస్తుతం నిర్వాహకులచే నిలిపివేయబడింది.';

  @override
  String get premiumBenefits => 'ప్రీమియం ప్రయోజనాలు';

  @override
  String get katiliSimdiAnladim => 'హంతకుడిని ఇప్పుడు అర్థం చేసుకున్నాను';

  @override
  String get gemiSeniFarkEtti =>
      'ఓడ మిమ్మల్ని గమనించింది! మీరు సురక్షితంగా మీ కుటుంబం మరియు ఇంటితో తిరిగి కలిశారు.';

  @override
  String get onceki => 'మునుపటి';

  @override
  String get satirAraligi => 'లైన్ అంతరం';

  @override
  String get str0Bolum => '] ?? 0 విభాగం';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'బటన్‌ను క్లిక్ చేయడం ద్వారా మీరు మీ వినియోగదారు పేరు, జీవిత చరిత్ర, ప్రొఫైల్ మరియు కవర్ ఫోటోను నవీకరించవచ్చు.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'ప్రారంభ లోపం: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'కొనుగోళ్లు పునరుద్ధరించబడలేదు: $e';
  }

  @override
  String get guncellendi => 'నవీకరించబడింది';

  @override
  String get ozetBlurb => 'సారాంశం / బ్లర్బ్';

  @override
  String get henuzAktifVeyaKayitli =>
      'ఇంకా యాక్టివ్ లేదా రిజిస్టర్డ్ ప్రకటనలు లేవు';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'కోడెక్స్ AI మిమ్మల్ని స్టోరీ క్యారెక్టర్‌లతో AI-శక్తితో చాట్ చేయడానికి అనుమతిస్తుంది. AI మోడల్ నేరుగా మీ పరికరంలో (Codex AI 2B) పని చేస్తుంది, ఇంటర్నెట్ అవసరం లేదు మరియు మీ డేటా మీ పరికరాన్ని వదిలివేయదు. మీరు కథ వివరాల పేజీ నుండి క్యారెక్టర్ చాట్‌ని యాక్సెస్ చేయవచ్చు.';

  @override
  String get gencKizEdebiyati => 'యంగ్ గర్ల్స్ లిటరేచర్';

  @override
  String get coinbalance => 'కాయిన్ బ్యాలెన్స్';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'ఆడియో విభాగం: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'అన్నీ చూడండి >';

  @override
  String get bilgiler => 'సమాచారం';

  @override
  String get aksam => 'సాయంత్రం';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'పాస్‌వర్డ్ రీసెట్ లింక్‌ను స్వీకరించడానికి మీ ఇమెయిల్ చిరునామాను నమోదు చేయండి.';

  @override
  String bolumlerChapterslength(int count) {
    return 'అధ్యాయాలు ($count.length)';
  }

  @override
  String get bilinmiyor => 'తెలియదు';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'మీ పాఠకుల సంఖ్య, పరస్పర చర్యలు మరియు మీ కథనం వృద్ధి చార్ట్‌ను పరిశీలించండి.';

  @override
  String get kaydirarakHikayeKesfet => 'స్వైప్ చేయడం ద్వారా కథనాలను కనుగొనండి';

  @override
  String get dil => 'భాష *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'ఆడియో సెటప్ లోపం: $e';
  }

  @override
  String get estetikOkumaTemalari => 'సౌందర్య రీడింగ్ థీమ్స్';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return ' అతని పోస్ట్‌పై ఇలా వ్యాఖ్యానించారు: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'ది డిజిటల్ వరల్డ్ ఆఫ్ లిటరేచర్ అండ్ ఇమాజినేషన్';

  @override
  String get vitrinIcerik => 'ప్రదర్శన & కంటెంట్';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'ఆడియో ఎపిసోడ్: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'నిర్వహణ మెను';

  @override
  String get ozelKoleksiyonlar => 'ప్రత్యేక సేకరణలు';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'ట్యాగ్‌ని టైప్ చేసి ఎంటర్ చేయండి';

  @override
  String badgeResetHatasiE(Object e) {
    return 'బ్యాడ్జ్ రీసెట్ లోపం: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - కొత్త అధ్యాయం!';
  }

  @override
  String get characterThoughts => 'క్యారెక్టర్ ఆలోచనలు';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. అధ్యాయం';
  }

  @override
  String hataOlustu(String error) {
    return 'లోపం సంభవించింది: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName చర్చ - కోడెక్స్';
  }

  @override
  String get fiyatUsd => 'ధర (\$ USD)';

  @override
  String get gunBatimi => 'సూర్యాస్తమయం';

  @override
  String get netKazanc => 'నికర ఆదాయాలు';

  @override
  String get onceAnalizEderim => 'నేను ముందుగా విశ్లేషిస్తాను';

  @override
  String get kapiCalma => 'డోర్ నాకింగ్';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'అన్ని తలుపులు మూసివేయబడినప్పుడు, కిటికీల నుండి నక్షత్రాలు ప్రకాశించడం ప్రారంభించాయి.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'వయస్సు 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'మీ బ్యాలెన్స్‌ని ట్రాక్ చేయండి మరియు మీ చెల్లింపు అభ్యర్థనలను నిర్వహించండి.';

  @override
  String get kapagiDegistir => 'కవర్ భర్తీ చేయండి';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Apple లాగిన్ లోపం: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'పూర్తి ప్రొఫైల్‌ను సేవ్ చేయడంలో లోపం: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [డయాగ్నోస్టిక్] ProfileCheckWrapper -> AuthScreen తిరిగి వస్తోంది';

  @override
  String get abonelereOzelAvantajlar => 'చందాదారుల కోసం ప్రత్యేక ప్రయోజనాలు:';

  @override
  String get cinsiyetDagilimi => 'లింగ పంపిణీ';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 వ్యాఖ్యలు మరియు ప్రొఫైల్‌లో మెరుస్తున్న ప్రత్యేక బాస్ బ్యాడ్జ్';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'ఆటగాడు పారవేసే లోపం: $e';
  }

  @override
  String get youCanCreateReading =>
      'మీరు మీ ప్రొఫైల్ లేదా అన్వేషణ విభాగం నుండి పఠన జాబితాలను సృష్టించవచ్చు. ఇతర వినియోగదారులతో భాగస్వామ్యం చేయడానికి నేపథ్య సేకరణలను రూపొందించండి (ఉదా.,';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'ఎడిటర్ లోడింగ్ లోపం: $e';
  }

  @override
  String get yazarStudyosu => 'రైటర్ స్టూడియో';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'మీ డేటా ఎలా ప్రాసెస్ చేయబడుతుందో తెలుసుకోండి.';

  @override
  String get yoneticiPaneliCodex => 'అడ్మిన్ ప్యానెల్ - కోడెక్స్';

  @override
  String get aliciBulunamadi => 'కొనుగోలుదారు దొరకలేదు';

  @override
  String get buHikayeyiVeDiger =>
      'ఈ కథనాన్ని మరియు ఇతర అధ్యాయాలను చదవడానికి, దయచేసి మీ కోడెక్స్ ఖాతాకు లాగిన్ చేయండి.';

  @override
  String get hikayeSayfasindaki => '👑 కథ పేజీలో';

  @override
  String get epostaniziDogrulayin => 'మీ ఇమెయిల్‌ని ధృవీకరించండి';

  @override
  String get yanitAlinamadi => 'స్పందన రాలేదు.';

  @override
  String paylasimHatasiE(Object e) {
    return 'భాగస్వామ్య లోపం: $e';
  }

  @override
  String get abonelikAyarlariniYonet =>
      'సబ్‌స్క్రిప్షన్ సెట్టింగ్‌లను నిర్వహించండి';

  @override
  String bolumI1(Object i) {
    return 'విభాగం $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'చాట్ ఇంజిన్ ప్రారంభించడంలో విఫలమైంది. దయచేసి అప్లికేషన్‌ను మూసివేయడం మరియు తెరవడం ద్వారా మళ్లీ ప్రయత్నించండి.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper డీబగ్: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'కోడెక్స్ ప్రీమియం నెలవారీ సభ్యత్వంతో కింది ప్రయోజనాలను అందిస్తుంది:\\n\\n• ప్రకటన-రహిత అనుభవం\\n• ప్రతి నెల 45 కోడెక్స్ నాణేలు\\n• మీ ప్రొఫైల్ మరియు వ్యాఖ్యలపై ప్రత్యేక ప్రీమియం బ్యాడ్జ్\\n\\nసబ్‌స్క్రిప్షన్ Google Play ద్వారా నిర్వహించబడుతుంది.';

  @override
  String get emailDeVerificacoReenviado =>
      'వెరిఫికాకో రీన్వియాడో ఇ-మెయిల్. వెరిఫిక్ సువా కైక్సా డి ఎంట్రాడ.';

  @override
  String get francais => 'ఫ్రెంచాయిస్';

  @override
  String get yetersizCodexCoinBakiyesi =>
      'తగినంత కోడెక్స్ కాయిన్ బ్యాలెన్స్ లేదు.';

  @override
  String get bolumdekiDigerOkurlar => 'విభాగంలో ఇతర పాఠకులు';

  @override
  String get kategorisiz => 'వర్గీకరించబడలేదు';

  @override
  String get yasGruplari => 'వయస్సు సమూహాలు';

  @override
  String get monthlySubscriptionFeeCodex =>
      'నెలవారీ చందా రుసుము (కోడెక్స్ కాయిన్):';

  @override
  String get isaret => 'సంకేతం';

  @override
  String get parazitFiltresi => 'నాయిస్ ఫిల్టర్';

  @override
  String paragrafIndex1(int index) {
    return 'పేరా #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 సమతుల్య ప్రవాహం';

  @override
  String get okumaEkranindaBirMetin =>
      'రీడింగ్ స్క్రీన్‌పై, టెక్స్ట్‌ని ఎక్కువసేపు నొక్కడం ద్వారా దాన్ని ఎంచుకోండి';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'మీరు కథన వివరాల పేజీలో డౌన్‌లోడ్ బటన్‌ను క్లిక్ చేయడం ద్వారా కథనాన్ని మీ పరికరంలో సేవ్ చేయవచ్చు. డౌన్‌లోడ్ చేసిన కథనాలను ఇంటర్నెట్ కనెక్షన్ లేకుండా చదవవచ్చు. మీరు లైబ్రరీ > డౌన్‌లోడ్‌లు ట్యాబ్ నుండి డౌన్‌లోడ్ చేసిన అన్ని కథనాలను యాక్సెస్ చేయవచ్చు.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'స్ట్రీమ్ ఎర్రర్‌ని అనుసరించండి: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'నేను పరిస్థితిని విశ్లేషించి ఎందుకు అర్థం చేసుకోవడానికి ప్రయత్నిస్తాను';

  @override
  String get ilkYorumuSenYaz => 'వ్యాఖ్యానించే మొదటి వ్యక్తి అవ్వండి! ✨';

  @override
  String get erisimi => 'యాక్సెస్';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'ప్రమాణీకరణ స్థితి తనిఖీ లోపం: $e';
  }

  @override
  String get eBasin => 'నొక్కండి.';

  @override
  String get kaydetVeUygula => 'సేవ్ చేసి దరఖాస్తు చేసుకోండి';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount వ్యాఖ్య';
  }

  @override
  String get biyografiHakkimda => 'జీవిత చరిత్ర / నా గురించి';

  @override
  String get kararlilikVeGuc => 'సంకల్పం మరియు బలం';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'ప్రారంభ దశలో కథకు మద్దతు ఇవ్వండి మరియు ప్రత్యేక అధికారాలను పొందండి!';

  @override
  String get characteranalysis => 'పాత్ర విశ్లేషణ';

  @override
  String get edebiEstetikYaziTipleri => 'సాహిత్య & సౌందర్య ఫాంట్‌లు';

  @override
  String paragraphsidxviews(Object idx) {
    return 'పేరాలు.$idx.వీక్షణలు';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) నిమిషాలు / వినియోగదారు';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 స్పానిష్ (ఎస్పానోల్)';

  @override
  String get pasif => 'నిష్క్రియాత్మక';

  @override
  String get studyodanCik => 'స్టూడియో నుండి నిష్క్రమించాలా?';

  @override
  String get hedefKitleyiSecin => 'లక్ష్య ప్రేక్షకులను ఎంచుకోండి';

  @override
  String get yuzlesirimDogrudanKonusurum =>
      'నేను ఎదుర్కొంటాను, నేను నేరుగా మాట్లాడతాను';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.పొడవు ఫలితం)';
  }

  @override
  String get takipEdiliyor => 'అనుసరించబడుతోంది';

  @override
  String get premiumAvantajlari => 'ప్రీమియం ప్రయోజనాలు';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'మేము గుర్తించిన స్థలాలను తాకడం ద్వారా మీరు వెంటనే రాయడం ప్రారంభించవచ్చు!';

  @override
  String get isminiSuAnGeri => 'మీరు ఇప్పుడే మీ పేరును తిరిగి పొందవచ్చు.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(ఇష్టాలు) ఇష్టాలు';
  }

  @override
  String get henuzYeniBirAktivite => 'ఇంకా కొత్త కార్యకలాపాలు లేవు.';

  @override
  String get str3544Yas => '35 - 44 సంవత్సరాలు';

  @override
  String get francais1 => '🇫🇷ఫ్రాంకాయిస్';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'మీ అధ్యాయాలను క్రమం తప్పకుండా ప్రచురించడం మరియు మీ పాఠకుల వ్యాఖ్యలకు ప్రతిస్పందించడం ద్వారా మీ కథనాన్ని కనుగొనే రేటు 60% పెరుగుతుంది.';

  @override
  String get gecersizDugum => 'చెల్లని నోడ్!';

  @override
  String get okuyucuSayfasi => 'రీడర్ పేజీ';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ కాష్ క్లియర్ అన్ని ఎర్రర్: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'వర్గం పేరు మార్చండి';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'ధృవీకరణ ఇమెయిల్‌ను మళ్లీ పంపండి';

  @override
  String get authorispremium => 'రచయితIsPremium';

  @override
  String get llBeDirectedTo => 'కాయిన్ స్టోర్‌కి మళ్లించబడుతుంది.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'అడ్మిన్ ప్యానెల్ సిస్టమ్ అడ్మినిస్ట్రేటర్‌లకు మాత్రమే అందుబాటులో ఉంటుంది. ఈ పేజీని యాక్సెస్ చేయడానికి మీకు అనుమతి లేదు.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'వినియోగదారు పోస్ట్‌లను పొందడంలో లోపం: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 సంవత్సరాల క్రితం';
  }

  @override
  String get paragraphindex => 'పేరా సూచిక';

  @override
  String get yeniPaketEkle => 'కొత్త ప్యాకేజీని జోడించండి';

  @override
  String get coin => 'నాణెం';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'కథల యొక్క అత్యంత అద్భుతమైన కోట్‌లు మరియు ఆడియో ట్రైలర్‌లను రీల్స్ ఫార్మాట్‌లో చూడండి & వినండి.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName కొత్త కథనాన్ని ప్రచురించింది: $authorName';
  }

  @override
  String get buycoins => 'కొనుగోలు నాణేలు';

  @override
  String get henriFrancais => 'హెన్రీ (ఫ్రాంకైస్)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'సిస్టమ్ మేనేజ్‌మెంట్ & కంట్రోల్ స్టేషన్';

  @override
  String get hikayeBulunamadi => 'కథనం కనుగొనబడలేదు.';

  @override
  String get italyancaIt => 'ఇటాలియన్ (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'రాబడి చిట్కా: మీ మార్పిడి రేటు $conversionRate.toStringAsFixed(1)%! నికర ఆదాయాన్ని దాదాపు 60% పెంచడానికి 5 నుండి 8 నాణేల వరకు అధ్యాయం ధరలను సర్దుబాటు చేయడాన్ని పరిగణించండి.';
  }

  @override
  String get karakterAdiYazipEnter => 'అక్షరం పేరు టైప్ చేసి ఎంటర్ చేయండి';

  @override
  String get arapca => '🇸🇦 అరబిక్ (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'మీరు $price నాణేలతో అన్ని అధ్యాయాలను అన్‌లాక్ చేయాలనుకుంటున్నారా? (20% తగ్గింపు!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'రైటింగ్ స్టూడియో - కోడెక్స్';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'పాస్‌వర్డ్‌ని సృష్టించడం సాధ్యపడలేదు: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice నాణెం / అధ్యాయం';
  }

  @override
  String get bildirimlerCodex => 'నోటిఫికేషన్‌లు - కోడెక్స్';

  @override
  String get okumaModuTercihi => 'రీడింగ్ మోడ్ ప్రాధాన్యత';

  @override
  String get ilkBolumeTiklaVe =>
      'మొదటి అధ్యాయంపై క్లిక్ చేసి, మీ కథను చెప్పడం ప్రారంభించండి.';

  @override
  String get istatistik => 'గణాంకాలు';

  @override
  String get suresiDoldu => 'గడువు ముగిసింది';

  @override
  String get epostaGonder => 'ఇమెయిల్ పంపండి';

  @override
  String get newProfileFrameUnlocked =>
      'కొత్త ప్రొఫైల్ ఫ్రేమ్ అన్‌లాక్ చేయబడింది!';

  @override
  String get coinMagazasiCodex => 'కాయిన్ స్టోర్ - కోడెక్స్';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return 'సేకరణకు $selectedCollections.పొడవు జోడించబడింది';
  }

  @override
  String get sistemDuyurusu => 'సిస్టమ్ ప్రకటన';

  @override
  String get hikayeOzeti => 'కథ సారాంశం';

  @override
  String get spirituel => 'ఆధ్యాత్మికం';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 కోడెక్స్ నాణేలు ప్రతి నెలా స్వయంచాలకంగా మీ ఖాతాకు జోడించబడతాయి.';

  @override
  String get henuzCody => 'ఇంకా కోడి';

  @override
  String get sagUstMenudekiCekmece => 'ఎగువ కుడి మెనులో డ్రాయర్ మెను నుండి';

  @override
  String get oGeceSokakLambalari =>
      'ఆ రాత్రి వీధి దీపాలు వెలగలేదు. కానీ చీకటి గతంలో కంటే పదునైనది. నా కోసం ఏమి వేచి ఉందో నాకు తెలియదు ...';

  @override
  String get ingilizceEnglish => '🇬🇧 ఇంగ్లీష్';

  @override
  String get goToProfileSettings1 =>
      'మీ ఖాతాను శాశ్వతంగా తొలగించడానికి ప్రొఫైల్ > సెట్టింగ్‌లు > ఖాతా నిర్వహణకు వెళ్లండి. పాస్‌వర్డ్ ధృవీకరణ అవసరం. ఈ చర్య రద్దు చేయబడదు మరియు మీ కథనాలు, వ్యాఖ్యలు మరియు డేటా మొత్తం శాశ్వతంగా తీసివేయబడుతుంది.';

  @override
  String get birDildeYazinTek =>
      'ఒక భాషలో వ్రాయండి మరియు అది ఒకే క్లిక్‌తో అన్ని భాషలలోకి స్వయంచాలకంగా అనువదించబడుతుంది.';

  @override
  String get yourPremiumMembershipIs => 'మీ ప్రీమియం సభ్యత్వం సక్రియంగా ఉంది!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [డయాగ్నోస్టిక్] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'ప్రొఫైల్ చిత్రం ఎంపిక లోపం: $e';
  }

  @override
  String get editorunSeckileri => 'ఎడిటర్ ఎంపికలు';

  @override
  String get begeniOrani => 'రేట్ ఇష్టం';

  @override
  String get someChaptersInOriginal =>
      'ఒరిజినల్ సిరీస్ కథనాలలో కొన్ని అధ్యాయాలు లాక్ చేయబడి ఉండవచ్చు. మీరు నాణేలను ఖర్చు చేయడం ద్వారా వాటిని అన్‌లాక్ చేయవచ్చు. మీరు లాక్ చేయబడిన అధ్యాయాన్ని నొక్కినప్పుడు, అవసరమైన నాణెం మొత్తం ప్రదర్శించబడుతుంది. మీరు చేయకపోతే';

  @override
  String get kaderiniSec => 'మీ విధిని ఎంచుకోండి';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'నోటిఫికేషన్ సేవ్ ఎర్రర్: $e';
  }

  @override
  String get yazarBulunamadi => 'రచయిత దొరకలేదు.';

  @override
  String get diplomatikBirSekildeCozum =>
      'నేను దౌత్యపరంగా పరిష్కారం కనుగొంటాను';

  @override
  String userProfileSyncError(Object e) {
    return '❌ వినియోగదారు ప్రొఫైల్ సమకాలీకరణ లోపం: $e';
  }

  @override
  String get hizliEmojiEkle => 'త్వరిత ఎమోజీని జోడించండి:';

  @override
  String get latestversion => 'తాజా వెర్షన్';

  @override
  String get buKanalUygulamaIci =>
      'ఈ ఛానెల్ యాప్‌లో హెచ్చరికల కోసం ఉద్దేశించబడింది.';

  @override
  String get kilicDogrudanVeGuclu => 'కత్తి - ప్రత్యక్ష మరియు శక్తివంతమైన';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ వినియోగదారు ప్రొఫైల్‌ను లోడ్ చేయడంలో లోపం: $e';
  }

  @override
  String get suresiz => 'నిరవధికంగా';

  @override
  String get duyurular => 'ప్రకటనలు';

  @override
  String get bilinmeyenYazar => 'తెలియని రచయిత';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'మీరు మీ ప్రొఫైల్ పేజీ లేదా అన్వేషణ విభాగం నుండి పఠన జాబితాలను సృష్టించవచ్చు. మీరు నేపథ్య జాబితాలను సిద్ధం చేయవచ్చు మరియు వాటిని ఇతర వినియోగదారులతో భాగస్వామ్యం చేయవచ్చు (ఉదా.';

  @override
  String get gizliSehir => 'రహస్య నగరం';

  @override
  String get toUpdateYourUsername =>
      'మీ వినియోగదారు పేరు, బయో, ప్రొఫైల్ ఫోటో మరియు కవర్ చిత్రాన్ని నవీకరించడానికి.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount నాణెం';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'చెట్ల నుండి వచ్చే వింత శబ్దాలు మిమ్మల్ని భయపెడుతున్నాయి. ఏం చేస్తావు?';

  @override
  String get kesfetCodex => 'కనుగొనండి - కోడెక్స్';

  @override
  String get cevriliyor => 'అనువదిస్తోంది...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned నాణేలు';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'ధర ($currencySym)';
  }

  @override
  String get grossCoins => 'స్థూల నాణేలు';

  @override
  String get linkDeRedefinicoEnviado =>
      'ఇమెయిల్ కోసం రీడెఫినియో ఎన్వియాడో లింక్. వెరిఫిక్ లేదా స్పామ్.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'ప్రియమైన వారితో ప్రశాంతమైన జీవితం';

  @override
  String get immersifKaydirma => 'లీనమయ్యే షిఫ్ట్';

  @override
  String get platformPayi30 => 'ప్లాట్‌ఫారమ్ షేర్ (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.మొదటి స్వరూపం: $l10n';
  }

  @override
  String get issizSahil => 'నిర్జన తీరం';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'ప్రొఫైల్_పిక్_$currentUserId';
  }

  @override
  String get kagit => '📄 పేపర్';

  @override
  String get ozetHizliAksiyon => 'సారాంశం & వేగవంతమైన చర్య';

  @override
  String get profilEkraninizda => 'మీ ప్రొఫైల్ స్క్రీన్‌పై';

  @override
  String get enCokBegeniAlan => 'చాలా ఇష్టపడే రచయితలు';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'బల్క్ మెసేజ్';

  @override
  String get ask => '#ప్రేమ';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - నిర్వహించండి - కోడెక్స్';
  }

  @override
  String get silindi => ']!) (తొలగించబడింది)';

  @override
  String get etkilesim => 'పరస్పర చర్య';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - డిస్కవర్ - కోడెక్స్';
  }

  @override
  String get matchprofile => 'మ్యాచ్ ప్రొఫైల్';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'మీ వద్ద ప్రచురించబడిన కథనం లేదు. కోడి స్వతంత్రంగా కూడా';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'మీరు బటన్‌ని ఉపయోగించడం ద్వారా మీకు కావలసిన రచయితను ఆహ్వానించవచ్చు.';

  @override
  String get platformOzeti => 'ప్లాట్‌ఫారమ్ సారాంశం';

  @override
  String get sessizOkumaOdasiSilent => 'సైలెంట్ రీడింగ్ రూమ్ (నిశ్శబ్ద లాంజ్)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'హలో, నేను $characterName. ఇది నా స్వరం.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'మీరు ప్రొఫైల్ > సెట్టింగ్‌లు > భాష విభాగంలో టర్కిష్, ఇంగ్లీష్ లేదా ఇతర మద్దతు ఉన్న భాషల మధ్య అప్లికేషన్ భాషను మార్చవచ్చు.';

  @override
  String get kesifAkisi => 'డిస్కవరీ స్ట్రీమ్';

  @override
  String get str14GunlukOkumaGrafigi => '14 రోజుల పఠన చార్ట్';

  @override
  String get marsGunlukleri => 'మార్స్ క్రానికల్స్';

  @override
  String get ruscaRu => 'రష్యన్ (RU)';

  @override
  String get str2534Yas => '25 - 34 సంవత్సరాలు';

  @override
  String get sikSorulanSorular => 'తరచుగా అడిగే ప్రశ్నలు';

  @override
  String get sicakKumlarVeUcsuz =>
      'వెచ్చని ఇసుక మరియు అంతులేని సముద్రం... హోరిజోన్‌లో సిల్హౌట్ ఉంది.';

  @override
  String get toplamOkunma => 'మొత్తం రీడ్‌లు';

  @override
  String genderprofiledata(Object profileData) {
    return '- లింగం=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'రచయితకు సభ్యత్వం పొందడానికి, దయచేసి కోడెక్స్ మొబైల్ అప్లికేషన్ ద్వారా సభ్యత్వాన్ని పొందండి.';

  @override
  String get tiktokKullaniciAdi => 'TikTok వినియోగదారు పేరు';

  @override
  String get kapali => 'మూసివేయబడింది';

  @override
  String get kapakResmiIcin169 =>
      'కవర్ చిత్రం కోసం, మీరు 16:9 నిష్పత్తి (వైడ్ స్క్రీన్) (ఉదా: 1920x1080px)తో అధిక రిజల్యూషన్ చిత్రాన్ని ఎంచుకోవాలని సిఫార్సు చేయబడింది.';

  @override
  String get emelKadin => 'ఎమెల్ (ఆడ)';

  @override
  String get esyazar => 'సహ రచయిత';

  @override
  String get profilepic => 'ప్రొఫైల్ పిక్';

  @override
  String failedToUpdateUser(Object e) {
    return 'CompleteProfileScreenలో వినియోగదారు కౌంటర్‌ని నవీకరించడంలో విఫలమైంది: $e';
  }

  @override
  String get onYourProfileScreen => 'మీ ప్రొఫైల్ స్క్రీన్‌పై, నొక్కండి';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'స్ట్రీమింగ్ సిఫార్సు: %$completionRate పాఠకులు పుస్తకాన్ని చివరి వరకు చదివారు. మీరు మొదటి అధ్యాయాలలో క్లిఫ్‌హ్యాంగర్ (క్యూరియాసిటీ ఎలిమెంట్) రేట్లను బలోపేతం చేయవచ్చు.';
  }

  @override
  String get yeniEklenenler => 'కొత్తగా చేర్చబడింది';

  @override
  String get insiraSeuEmailPara =>
      'ఇన్సిరా సేయు ఇ-మెయిల్ రీసెబర్ ఉమ్ లింక్ డి రీడెఫినికావో.';

  @override
  String get authorsCanConvertA =>
      'రచయితలు తమ లాక్ చేయబడిన అధ్యాయాల నుండి కాయిన్ రాబడిలో కొంత భాగాన్ని నిజమైన డబ్బుగా మార్చవచ్చు. మీ Wallet స్క్రీన్‌లో, మీరు మీ స్థూల ఆదాయాలు, పన్ను మినహాయింపులు మరియు నికర ఆదాయాలను చూడవచ్చు. మీరు కనీస థ్రెషోల్డ్‌ను చేరుకున్న తర్వాత, మీరు ఉపసంహరణ అభ్యర్థనను సమర్పించవచ్చు.';

  @override
  String get enCokYorumAlan => 'అత్యధిక వ్యాఖ్యలతో రచయితలు';

  @override
  String get abonelik => 'సబ్‌స్క్రిప్షన్';

  @override
  String get tekrarGonderSecondss => 'మళ్లీ పంపు (సెకండ్లు)';

  @override
  String get appleAppStoreGuvenli =>
      'Apple యాప్ స్టోర్ సురక్షిత చెల్లింపు (StoreKit)';

  @override
  String get cince => '🇨🇳 చైనీస్ (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'అభినందనలు! మీరు $widget.storyTitle యొక్క అధికారిక ఏంజెల్ ఇన్వెస్టర్ అయ్యారు!';
  }

  @override
  String get okumakIcinGirisYapin => 'చదవడానికి లాగిన్ చేయండి';

  @override
  String get yayindanAl => 'తిరిగి పొందండి';

  @override
  String get oglu => 'కొడుకు';

  @override
  String get stratejikOyunlarOynarim => 'నేను వ్యూహాత్మక ఆటలు ఆడతాను';

  @override
  String tokenHatasiE(Object e) {
    return 'టోకెన్ లోపం: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'ప్రతి పాత్రకు భిన్నమైన వాయిస్‌ని ఎంచుకోండి. TTS పఠనం సమయంలో, డైలాగ్‌లు జత చేయబడిన వాయిస్‌తో స్వయంచాలకంగా చదవబడతాయి.';

  @override
  String get kizi => 'కూతురు';

  @override
  String get hazirDegradeTemalari => 'సిద్ధంగా గ్రేడియంట్ థీమ్స్';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.పొడవు పేరా';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'లైబ్రరీ ఆపరేషన్ లోపం: $e';
  }

  @override
  String get ayarlarCodex => 'సెట్టింగులు - కోడెక్స్';

  @override
  String get eYukselterekNetGelirinizi =>
      'పెంచడం ద్వారా మీ నికర ఆదాయాన్ని 60% పెంచుకోండి';

  @override
  String get telifSecin => 'కాపీరైట్‌ని ఎంచుకోండి';

  @override
  String get anaKategori => 'ప్రధాన వర్గం';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'ఉదాహరణ: కొత్త ఎపిసోడ్‌లకు 1 వారం ముందస్తు యాక్సెస్, పాత్రకు పేరు పెట్టే హక్కు...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'మార్పిడి రేటు ఉపసంహరణ లోపం: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'ప్లాట్‌ఫారమ్ లోపం (సంగీతం): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: ప్రారంభ సమయం 15 సెకన్ల తర్వాత ముగిసింది';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'ఎంపికను ఉపయోగించండి. మీరు బ్లాక్ చేసిన యూజర్‌లను సెట్టింగ్‌లు > బ్లాక్ చేయబడిన యూజర్‌లలో మేనేజ్ చేయవచ్చు.';

  @override
  String get okunmaOrani => 'చదువు రేటు';

  @override
  String get brutKazanc => 'స్థూల ఆదాయాలు';

  @override
  String get amerikaBirlesikDevletleri => 'యునైటెడ్ స్టేట్స్';

  @override
  String get kullaniciAdinizi2Haftada =>
      'మీరు ప్రతి 2 వారాలకు మీ వినియోగదారు పేరును మార్చవచ్చు. మీరు మీ పాత పేరును 2 వారాలలోపు తిరిగి పొందవచ్చు.';

  @override
  String get cormorantGaramond => 'కార్మోరెంట్ గారమాండ్';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'నోటిఫికేషన్ సేవ లోపం: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'ఇమెయిల్ విజయవంతంగా ధృవీకరించబడింది!';

  @override
  String get kufur2 => 'ప్రమాణం 2';

  @override
  String get telifHakki => 'కాపీరైట్';

  @override
  String get konumSehir => 'స్థానం / నగరం';

  @override
  String get gorselYuklenemedi => 'చిత్రం లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'ఇంకా ఎపిసోడ్‌లు ఏవీ విడుదల చేయబడలేదు లేదా రికార్డ్ చేయబడలేదు';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: అవసరాలు విఫలమయ్యాయా లేదా గడువు ముగిసింది: $e';
  }

  @override
  String get tartismalarCodex => 'చర్చలు - కోడెక్స్';

  @override
  String get yazarlikAraclari => 'రైటింగ్ టూల్స్';

  @override
  String get kapi => 'తలుపు';

  @override
  String get birArkadasinSeniHayal =>
      'ఒక స్నేహితుడు మిమ్మల్ని నిరాశపరిచాడు. మీరు ఏమి చేసినా?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'పాఠకుల ఎంపికపై ఆధారపడి 2 వేర్వేరు ముగింపులను వ్రాయండి.';

  @override
  String get coinSales => 'నాణెం & అమ్మకాలు';

  @override
  String get ucretsizEser => 'ఉచిత పని';

  @override
  String hataOlustuE1(Object e) {
    return 'లోపం సంభవించింది: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'తర్వాత మళ్లీ కలుద్దాం! 👋';

  @override
  String get iletisim => 'సంప్రదించండి';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'ఫోటో అప్‌లోడ్ లోపం: $e';
  }

  @override
  String get telifHakkiLisansi => 'కాపీరైట్ లైసెన్స్';

  @override
  String get muzikBittiVeDurdu => 'సంగీతం ముగిసింది మరియు ఆగిపోయింది.';

  @override
  String get altMenudeki => 'ఉపమెనులో';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'హీరో_ప్రీమియం_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Zum Zurücksetzen ఒక ఇమెయిల్ ద్వారా లింక్ చేయండి. Bitte స్పామ్-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'తెలియని వినియోగదారు';

  @override
  String get seninleEtkilesimeGecti => 'మీతో సంభాషించారు';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'తేదీ: $formatDate(డేటా[';
  }

  @override
  String get str1317Yas => '13 - 17 సంవత్సరాలు';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'బటన్‌ను క్లిక్ చేయడం ద్వారా మీరు మీ లైబ్రరీకి కథనాన్ని జోడించవచ్చు. మీ లైబ్రరీ రెండు భాగాలను కలిగి ఉంటుంది: పఠన జాబితా (మీరు సేవ్ చేసిన కథనాలు) మరియు డౌన్‌లోడ్‌లు (ఆఫ్‌లైన్ పఠనం కోసం మీరు డౌన్‌లోడ్ చేసిన కథనాలు).';

  @override
  String get paraCekmeTalepleri => 'ఉపసంహరణ అభ్యర్థనలు';

  @override
  String get silver1 => 'వెండి';

  @override
  String get basliksiz => 'UNTITLED';

  @override
  String get enCokBegenilenler => 'చాలా ఇష్టం';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'స్టోర్ లోపం: $response.error';
  }

  @override
  String get tanitimlar => '🎬 ప్రమోషన్‌లు';

  @override
  String get ortakYazarAraEkle => 'సహ రచయితలను శోధించండి & జోడించండి';

  @override
  String get yazarlikStudyosu => 'రైటింగ్ స్టూడియో';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'నేను దౌత్యపరంగా పరిస్థితిని పరిష్కరించడానికి ప్రయత్నిస్తాను.';

  @override
  String get ozelLinkBasligi => 'అనుకూల లింక్ శీర్షిక';

  @override
  String get okuyucuReaksiyonlariDuygu => 'రీడర్ ప్రతిచర్యలు (ఎమోషన్)';

  @override
  String profileInitErrorE(Object e) {
    return 'ప్రొఫైల్ ప్రారంభ లోపం: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'స్పాన్సర్‌షిప్ ప్రక్రియ పూర్తి కాలేదు. తగినంత నిధులు ఉండకపోవచ్చు.';

  @override
  String get hikayeyiYayinla => 'కథను ప్రచురించండి';

  @override
  String durdurmaHatasiE(Object e) {
    return 'ఆపు లోపం: $e';
  }

  @override
  String get yazarTavsiyesi => 'రచయిత సిఫార్సు';

  @override
  String get henuzBirOrtakYazar => 'ఇంకా సహ రచయితలు ఎవరూ జోడించబడలేదు.';

  @override
  String get abonelikAppStoreUzerinden =>
      'సబ్‌స్క్రిప్షన్ యాప్ స్టోర్ ద్వారా నిర్వహించబడుతుంది. గడువు తేదీకి కనీసం 24 గంటల ముందు రద్దు చేయకపోతే ఇది స్వయంచాలకంగా పునరుద్ధరించబడుతుంది.';

  @override
  String get maraton => 'మారథాన్';

  @override
  String get characterdescription => 'పాత్ర వివరణ';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'పాత్ర పాత కోటలోకి ప్రవేశించాలా లేక అడవిలోకి పారిపోవాలా?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'మొదటి సందేశాన్ని పంపడం ద్వారా సంభాషణను ప్రారంభించండి!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'నిద్రకు ముందు లీనమయ్యే మిస్టరీ & థ్రిల్లర్ కథలు';

  @override
  String get yayinlananHikayeler => 'ప్రచురించిన కథనాలు';

  @override
  String get newprofileimage => 'కొత్త ప్రొఫైల్ ఇమేజ్';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'దశ $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'ఎంపికను ఉపయోగించండి. మీ కోట్ స్టోరీ కవర్‌తో స్టైలిష్ విజువల్‌గా క్రియేట్ చేయబడుతుంది మరియు మీరు దానిని సోషల్ మీడియాలో షేర్ చేయవచ్చు.';

  @override
  String get cokDilliDuyuruSistemi => 'బహుభాషా ప్రకటన వ్యవస్థ';

  @override
  String get okumaDeneyiminiziBirUst =>
      'మీ పఠన అనుభవాన్ని తదుపరి స్థాయికి తీసుకెళ్లండి';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories కథ • $stories(అనుచరులు) అనుచరులు';
  }

  @override
  String get hizliAtlanan => '⚡ త్వరిత దాటవేయి';

  @override
  String get profilCodex => 'ప్రొఫైల్ - కోడెక్స్';

  @override
  String get estetikOkumaTemalariPastel =>
      'సౌందర్య రీడింగ్ థీమ్‌లు & పాస్టెల్ మోడ్‌లు';

  @override
  String usernameprofiledata(Object profileData) {
    return '- వినియోగదారు పేరు=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'పని ధర సెట్టింగ్‌లు';

  @override
  String get askinBinbirTonu => 'వెయ్యి షేడ్స్ ఆఫ్ లవ్';

  @override
  String get fransizcaFr => 'ఫ్రెంచ్ (FR)';

  @override
  String get kaldir => 'తొలగించు';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] షోకేస్: $lang / 5';
  }

  @override
  String get premiumprovider => 'ప్రీమియం ప్రొవైడర్';

  @override
  String get secenekA => 'ఎంపిక A';

  @override
  String get incele => 'సమీక్షించండి';

  @override
  String get enviamosUmLinkDe =>
      'Enviamos మరియు ఇమెయిల్ కోసం తనిఖీని లింక్ చేయండి. వెరిఫిక్ సువా కైక్సా డి ఎంట్రాడా (ఇ పాస్తా డి స్పామ్) మరియు లింక్ ఏ లింక్ లేదు.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'చర్చలు అనేది కమ్యూనిటీ సభ్యులు కథనాలు లేదా సాధారణ అంశాల గురించి పోస్ట్ చేయగల ఫోరమ్ ప్రాంతం. మీరు పోస్ట్‌లను సృష్టించవచ్చు, వ్యాఖ్యానించవచ్చు, ఇష్టపడవచ్చు మరియు ఇతరుల పోస్ట్‌లలో చేరవచ్చు.';

  @override
  String get haftaninEnIyileri => 'వారంలో ఉత్తమమైనది';

  @override
  String get acikTema => 'థీమ్‌ని తెరవండి';

  @override
  String get turkiye => 'టర్కీ';

  @override
  String get sesli => 'బిగ్గరగా';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'మీరు చిక్కుకున్నారని మీరు అనుకున్నారు, కానీ మీరు అభివృద్ధి చెందిన భూగర్భ నగరంలో మిమ్మల్ని కనుగొన్నారు...';

  @override
  String get ispremiumonly => 'ప్రీమియం మాత్రమే';

  @override
  String get enAktifAksam => 'అత్యంత చురుకుగా: సాయంత్రం';

  @override
  String get gezinmekIcinYonTuslari =>
      'నావిగేట్ చేయడానికి బాణం కీలు / స్పేస్‌బార్';

  @override
  String get narrationBasariylaYuklendi =>
      'కథనం విజయవంతంగా అప్‌లోడ్ చేయబడింది!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'చిత్ర ఎంపిక లోపం: $e';
  }

  @override
  String get topluSistemMesaji1 => 'బల్క్ సిస్టమ్ సందేశం';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'పేరాలు.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'టైమ్‌ట్రావెల్';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'కాన్ఫిగర్ లిజనింగ్ ఎర్రర్: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'మార్కర్ జోడించబడింది: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [డయాగ్నోస్టిక్] ప్రొఫైల్‌చెక్‌వ్రాపర్ -> రిటర్నింగ్ లోడ్ స్కాఫోల్డ్';

  @override
  String get kullaniciDilDagilimi => '🌐 వాడుకరి భాషా పంపిణీ';

  @override
  String get hikayeninBirSonrakiBolumunde => 'కథలో తర్వాత ఏం జరుగుతుంది?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'మీరు రచయిత సబ్‌స్క్రిప్షన్ సిస్టమ్‌లో చేరవచ్చు మరియు మీ పాఠకుల నుండి మద్దతు పొందడానికి మీ దరఖాస్తును సమర్పించవచ్చు. మీ దరఖాస్తు నిర్వాహకులచే సమీక్షించబడుతుంది.';

  @override
  String get bagimsizCody => 'స్వతంత్ర కోడి';

  @override
  String konumHatasiE(Object e) {
    return 'స్థాన లోపం: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'హీట్ మ్యాప్ కోసం ఇంకా ఏ విభాగం ప్రచురించబడలేదు.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'పాస్‌వర్డ్ రీసెట్ లింక్ ఇమెయిల్‌కి పంపబడింది. మీ ఇన్‌బాక్స్ మరియు స్పామ్ ఫోల్డర్‌ను తనిఖీ చేయండి.';

  @override
  String get yazmayaDevamEtmekIcin => 'రాయడం కొనసాగించడానికి క్లిక్ చేయండి';

  @override
  String get yorumunuBegendi => 'మీ వ్యాఖ్య నచ్చింది.';

  @override
  String get studyoAraclari => 'స్టూడియో సాధనాలు';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'చీకటి వస్తోంది, మీరు సిద్ధంగా ఉండాలి.';

  @override
  String get turkce => '🇹🇷 టర్కిష్';

  @override
  String get yeniKoleksiyonOlustur => 'కొత్త సేకరణను సృష్టించండి';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'అభినందనలు! మీరు అడవిలో పోగొట్టుకున్న నిధిని కనుగొని ధనవంతులయ్యారు.';

  @override
  String get yazarAbonesi => 'రచయిత చందాదారు';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'మీరు బ్లాక్ చేయాలనుకుంటున్న వినియోగదారు ప్రొఫైల్ పేజీకి మరియు మెను నుండి వెళ్ళండి';

  @override
  String get ozelLinkUrl => 'అనుకూల లింక్ URL';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'లైబ్రరీ తనిఖీ లోపం: $e';
  }

  @override
  String get str1Bolum1 => 'పార్ట్ 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'ఫైర్‌బేస్ ప్రారంభించడంలో విఫలమైంది - ప్రమాణీకరణను దాటవేయడం';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] మీ పోస్ట్‌ని కోట్ చేసారు: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'మధ్యవర్తి - అందరూ సంతోషంగా ఉండండి';

  @override
  String get turkceAhmetemel => 'టర్కిష్ (అహ్మెట్/ఎమ్మెల్)';

  @override
  String get codexKullanimKosullariVe =>
      'కోడెక్స్ ఉపయోగ నిబంధనలు మరియు సంఘం మార్గదర్శకాలు.';

  @override
  String get coinGelir => 'నాణెం & ఆదాయం';

  @override
  String get devamEtmekIcinRecord => 'కొనసాగించడానికి\\ రికార్డ్ చేయండి.';

  @override
  String get hazirlaniyor => 'సిద్ధమౌతోంది...';

  @override
  String get moderasyonBasvuru => 'మోడరేషన్ & అప్లికేషన్';

  @override
  String get codexAiLetsYou =>
      'కోడెక్స్ AI కృత్రిమ మేధస్సును ఉపయోగించి కథా పాత్రలతో చాట్ చేయడానికి మిమ్మల్ని అనుమతిస్తుంది. AI మోడల్ (Codex AI 2B) పూర్తిగా మీ పరికరంలో నడుస్తుంది, ఇంటర్నెట్ అవసరం లేదు మరియు మీ డేటా మీ ఫోన్ నుండి ఎప్పటికీ వదలదు. కథ వివరాల పేజీ నుండి క్యారెక్టర్ చాట్‌ని యాక్సెస్ చేయండి.';

  @override
  String get iniKesfet => 'కనుగొనండి';

  @override
  String get platformIstatistikleri => 'ప్లాట్‌ఫారమ్ గణాంకాలు';

  @override
  String get charactername => 'పాత్ర పేరు';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'మీ ఖాతాను శాశ్వతంగా తొలగించండి. ఈ చర్య రద్దు చేయబడదు.';

  @override
  String get sadeceAbonelerIcin => 'చందాదారుల కోసం మాత్రమే';

  @override
  String get buyuBilgiGuctur => 'మంత్రం — జ్ఞానమే శక్తి';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'ఒరిజినల్ సిరీస్ కథనాలలో కొన్ని అధ్యాయాలు లాక్ చేయబడి ఉండవచ్చు. మీరు నాణేలను ఖర్చు చేయడం ద్వారా ఈ విభాగాలను తెరవవచ్చు. మీరు లాక్ చేయబడిన విభాగంపై క్లిక్ చేసినప్పుడు, అవసరమైన మొత్తం నాణేలు చూపబడతాయి. మీ వద్ద తగినంత నిధులు లేకుంటే, కాయిన్ స్టోర్‌ని సందర్శించండి\\';

  @override
  String get ilgiAlanlariTurler => 'ఆసక్తులు & శైలులు';

  @override
  String get ozelAbonelikSistemiIle =>
      'ప్రత్యేక సబ్‌స్క్రిప్షన్ సిస్టమ్‌తో ఆదాయాన్ని పొందడం ప్రారంభించండి.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — కోడెక్స్‌తో సృష్టించబడింది';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'మొత్తం $sortedEntries.పొడవు వివిధ భాష';
  }

  @override
  String get firstappearance => 'మొదటి ప్రదర్శన';

  @override
  String get kalabaliklaraIlhamVerdigini => 'జనాలకు స్ఫూర్తినిస్తోంది';

  @override
  String get toplamOkunma1 => 'మొత్తం చదివినవి';

  @override
  String get secenekEklenmemisYolKesik =>
      'ఎంపికలు ఏవీ జోడించబడలేదు (డెడ్ ఎండ్)';

  @override
  String get oGeceSokakLambalari1 =>
      'ఆ రాత్రి వీధి దీపాలు వెలగలేదు. కానీ చీకటి గతంలో కంటే పదునైనది.';

  @override
  String get ask1 => 'ప్రేమ';

  @override
  String get hikayenizeCarpiciBirIsim => 'మీ కథకు అద్భుతమైన పేరు పెట్టండి';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return '$userName కోసం ప్రత్యేక సందేశం';
  }

  @override
  String get henuzBirBolumYok => 'ఇంకా అధ్యాయాలు లేవు';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.అరబిక్';
  }

  @override
  String get mesajlarCodex => 'సందేశాలు - కోడెక్స్';

  @override
  String get kullaniciAdiHandle => 'వినియోగదారు పేరు (@హ్యాండిల్)';

  @override
  String get appStoreUzerinden => 'యాప్ స్టోర్ ద్వారా';

  @override
  String get anaKarakterler => 'ప్రధాన పాత్రలు';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.కాస్ట్ కాయిన్';
  }

  @override
  String get baslik => 'TITLE *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'ఎక్కువ ఓట్లు వచ్చిన ఆప్షన్ ప్రకారం రచయిత తదుపరి అధ్యాయాన్ని వ్రాస్తారు! ($poll.మొత్తం పోలైన ఓట్లు)';
  }

  @override
  String get efektlerUygulaniyor => 'ప్రభావాలు వర్తించబడతాయి...';

  @override
  String get muzikManuelOlarakDurduruldu =>
      'సంగీతం మాన్యువల్‌గా నిలిపివేయబడింది.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'పాఠకులను ఆకర్షించే చిన్న వివరణను వ్రాయండి. ఇది మీ కథకు సంబంధించిన ప్రదర్శన వచనం...';

  @override
  String get hikayeTaslagaAlindi => 'కథను రూపొందించారు';

  @override
  String hataEmessage(Object e) {
    return 'లోపం: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(ఇంజిన్ స్టార్ట్ చేయడంలో విఫలమైంది)';

  @override
  String get icgudumeGuvenirim => 'నేను నా ప్రవృత్తిని విశ్వసిస్తున్నాను';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return '$coinCost కాయిన్‌తో అన్‌లాక్ చేయండి';
  }

  @override
  String get kahramaninZihninden => 'హీరో యొక్క మనస్సు నుండి';

  @override
  String get enCokOkunanlar => 'ఎక్కువగా చదవబడినవి';

  @override
  String get birKullanici => 'ఒక వినియోగదారు';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'అవును! రచయితగా, మీరు మీ అధ్యాయాలకు వాయిస్ నోట్స్‌ని జోడించవచ్చు. అధ్యాయాన్ని చదివేటప్పుడు పాఠకులు రచయిత వాయిస్ నోట్‌ని వినవచ్చు. ఈ ఫీచర్ రీడర్-రైటర్ బంధాన్ని బలపరుస్తుంది.';

  @override
  String get fransizcaFrancais => '🇫🇷 ఫ్రెంచ్ (ఫ్రాన్‌కైస్)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'కాన్ఫిగర్ లోడ్ లోపం: $e';
  }

  @override
  String get populerYazarlar => 'ప్రముఖ రచయితలు';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'కొత్త కల్పన, ప్రత్యక్ష అధ్యాయాలు వ్రాయండి మరియు మీ పాఠకుల సంఖ్యను పెంచుకోండి.';

  @override
  String yorumHatasiE(Object e) {
    return 'వ్యాఖ్య లోపం: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'ఉద్వేగభరితమైన ప్రేమలు, మరపురాని కలయికలు మరియు తీవ్రమైన భావోద్వేగాలు';

  @override
  String get premiumOnly => 'ప్రీమియం మాత్రమే';

  @override
  String get seniEnIyiTanimlayan =>
      'ఏ ఫీచర్ మిమ్మల్ని ఉత్తమంగా నిర్వచిస్తుంది?';

  @override
  String get uyeliginizAktif => 'మీ సభ్యత్వం సక్రియంగా ఉంది';

  @override
  String get cografiKonum => 'భౌగోళిక స్థానం';

  @override
  String get kararNoktasi => 'డెసిషన్ పాయింట్';

  @override
  String get example1WeekEarly =>
      'ఉదాహరణ: అధ్యాయాలకు 1 వారం ముందస్తు యాక్సెస్, పాత్ర పేరు పెట్టే హక్కులు...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'సందేశాన్ని ప్రారంభించడానికి లేదా కొత్త సంభాషణను తెరవడానికి ఎడమ పానెల్‌ని ఉపయోగించండి.';

  @override
  String get editorunVitrini => 'ఎడిటర్స్ షోకేస్';

  @override
  String get paylastiginBirSeyiBegendi =>
      'మీరు భాగస్వామ్యం చేసిన దాన్ని ఇష్టపడ్డారు';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'మీరు ఈ వినియోగదారుతో పరస్పర చర్య చేయలేరు.';

  @override
  String get str0Coin => '] ?? 0 కాయిన్';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count వినియోగదారులు (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'సహాయం కోసం కాల్ చేయండి';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'మాయా రాజ్యాలు, డ్రాగన్‌లు మరియు పురాణ ప్రయాణాలు';

  @override
  String get bolumBitirmeOrani => 'విభాగం పూర్తి రేటు';

  @override
  String get yetersiz => 'సరిపోని';

  @override
  String get alintiBegeni => 'కోట్ / ఇష్టం';

  @override
  String get sonAktiviteler => 'తాజా కార్యకలాపాలు';

  @override
  String get codexOrijinal => 'కోడెక్స్ ఒరిజినల్';

  @override
  String get ingiltere => 'ఇంగ్లండ్';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'ధృవీకరించబడిన రచయిత బ్యాడ్జ్‌ని పొందడం ద్వారా మీ విశ్వసనీయతను పెంచుకోండి.';

  @override
  String get gunlukOkuma => 'రోజువారీ పఠనం';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'యాప్‌కి వినియోగదారులను ఆకర్షించడానికి ఎమోజీలతో ఆకర్షణీయమైన నోటిఫికేషన్‌లను పంపండి.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'పాఠకులు ఓటు వేయగల విభాగం చివరన పోల్‌ను జోడించండి.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'వచన సంగ్రహణ లోపం: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'అవుట్‌పుట్ లోపం: $e';
  }

  @override
  String get yasDagilimi => '🎂 వయస్సు పంపిణీ';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'ఆదాయ చిట్కా: మీ మార్పిడి రేటు $conversionRate.toStringAsFixed(1)%! ఒక్కో ఎపిసోడ్‌కు కాయిన్ ధర: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'ప్రీమియం స్థితి తనిఖీ విఫలమైంది: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 లింగ పంపిణీ';

  @override
  String get birKullanici1 => 'ఒక వినియోగదారు';

  @override
  String get henuzBirMesajlasmaGecmisi => 'ఇంకా సందేశ చరిత్ర లేదు.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM శ్రోత లోపం: $e';
  }

  @override
  String get normalBolumUcreti => 'సాధారణ విభాగం రుసుము';

  @override
  String get hikayeAciklamasiHenuzEklenmemis => 'కథ వివరణ ఇంకా జోడించబడలేదు.';

  @override
  String get sesNetlestirme => 'వాయిస్ క్లారిఫికేషన్';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'ముఖచిత్రం ఎంపిక లోపం: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length సేకరణకు జోడించండి';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.పేరు పంపబడింది!';
  }

  @override
  String get seviyeAtladin => 'మీరు స్థాయికి చేరుకున్నారు! 🎉';

  @override
  String get birGruptaHangiRolu => 'సమూహంలో మీరు ఏ పాత్ర పోషిస్తారు?';

  @override
  String get finansMagaza => 'ఫైనాన్స్ & స్టోర్';

  @override
  String get sagUstMenudekiCekmece1 =>
      'మీరు ఎగువ కుడివైపు మెనులోని డ్రాయర్ మెను నుండి థీమ్ టోగుల్ స్విచ్‌ని ఉపయోగించి నైట్ మోడ్ మరియు డే మోడ్ మధ్య మారవచ్చు.';

  @override
  String get enCokTakipciliYazarlar => 'చాలా మంది అనుసరించిన రచయితలు';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(సందర్భం)!.పేరా $AppLocalizations! + 1 - $AppLocalizations.of(సందర్భం)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'అతను తన భాగాన్ని బహుమతిగా ఇచ్చాడు!';

  @override
  String get firtinaHerSeyiYok =>
      'తుఫాను ప్రతిదీ నాశనం చేసింది. మీరు ఇప్పుడు ఈ ద్వీపానికి కొత్త పాలకులు...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'కోడెక్స్ యాప్‌లో ఈ గొప్ప ఇంటరాక్టివ్ కథనాన్ని చదవండి: $storyTitle';
  }

  @override
  String get akisKayip => 'ప్రవాహం & నష్టం';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'ట్రెండ్ పొందడంలో లోపం: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis => 'జీవిత చరిత్ర ఇంకా జోడించబడలేదు.';

  @override
  String get coinprice => 'నాణెం ధర';

  @override
  String get sonYildizGemisi => 'ది లాస్ట్ స్టార్‌షిప్';

  @override
  String get iyiBirBaslikVe =>
      'మంచి శీర్షిక మరియు సారాంశం మీ పాఠకులను 60% ఎక్కువగా ఆకర్షిస్తుంది. చిన్నగా మరియు ఆకర్షణీయంగా వ్రాయండి.';

  @override
  String get profileimg => 'ప్రొఫైల్Img';

  @override
  String get ozgurluk => 'స్వేచ్ఛ';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'మీరు నిష్క్రమిస్తే, మీ రిజిస్ట్రేషన్ తొలగించబడుతుంది. మీరు ఖచ్చితంగా ఉన్నారా?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'మీ ప్రొఫైల్ మరియు వ్యాఖ్యలపై ప్రత్యేక ప్రీమియం బ్యాడ్జ్ కనిపిస్తుంది.';

  @override
  String get isvicre => 'స్విట్జర్లాండ్';

  @override
  String bolumDocid(Object doc) {
    return 'విభాగం $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'ఎక్కువగా వ్యాఖ్యానించబడింది';

  @override
  String get kizilGezegendeYasaminIlk =>
      'ఎర్ర గ్రహంపై జీవితం యొక్క మొదటి దశలు.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'చాట్ సృష్టి లోపం: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'ఈ ప్రాంతం గురించి ఇంకా వివరణాత్మక చరిత్ర లేదా వివరణ లేదు.';

  @override
  String get yukle => 'అప్‌లోడ్ చేయండి';

  @override
  String get efsaneOlarakHatirlananBir => 'లెజెండ్‌గా గుర్తుండిపోయే హీరోతో';

  @override
  String get hataOlustu1 => 'లోపం సంభవించింది:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'మీరు మా రెడీమేడ్ టెంప్లేట్‌ని ఉపయోగించి మొదటి నుండి ప్రారంభించవచ్చు లేదా మీ కథనాన్ని సెకన్లలో సెటప్ చేయవచ్చు.';

  @override
  String get girisYapKayitOl => 'లాగిన్ / సైన్ అప్ చేయండి';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'ముందుభాగంలో సందేశం స్వీకరించబడింది: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'గది పేరు మార్చండి';

  @override
  String get onemliBilgilendirme => '⚠️ ముఖ్యమైన సమాచారం';

  @override
  String get isimsizDugum => 'శీర్షికలేని నోడ్';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 నెలల క్రితం';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'మీ ఖాతా పాస్‌వర్డ్‌ను సురక్షితంగా అప్‌డేట్ చేయండి.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'మీకు ఇంకా పఠన చరిత్ర లేదు.\\nకథను చదవడం ప్రారంభించండి!';

  @override
  String bolumI11(Object i) {
    return 'విభాగం $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'రిస్కీ అబాండన్‌మెంట్ పాయింట్';

  @override
  String get gizliGucSessizceHallederim =>
      'దాచిన శక్తి - నేను దానిని నిశ్శబ్దంగా నిర్వహిస్తాను';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'మీరు కళ్ళు తెరిచినప్పుడు, మీరు తెలియని ద్వీపంలో కనిపించారు. మీ ముందు రెండు దారులు ఉన్నాయి...';

  @override
  String hosGeldinUsername(String userName) {
    return 'స్వాగతం, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google లాగిన్ లోపం: $e';
  }

  @override
  String get cikVeSil => 'నిష్క్రమించండి మరియు తొలగించండి';

  @override
  String get codexIkiAnaHikaye =>
      'కోడెక్స్ రెండు ప్రధాన కథనాల ఫార్మాట్‌లను అందిస్తుంది:\\n\\n• సాధారణ కథనం: సాంప్రదాయ పుస్తక శైలిలో అధ్యాయాలు రాయడం.\\n• చాట్ స్టోరీ: మెసేజింగ్ ఫార్మాట్‌లో కథ చెప్పడం (WhatsApp-శైలి డైలాగ్).\\n\\nమీరు రెండు ఫార్మాట్‌లలో అధ్యాయాలను జోడించవచ్చు, సవరించవచ్చు మరియు ప్రచురించవచ్చు.';

  @override
  String get codexPremiumMonthlySubscription =>
      'కోడెక్స్ ప్రీమియం నెలవారీ సభ్యత్వం అందిస్తుంది:\\n\\n• ప్రకటన-రహిత అనుభవం\\n• ప్రతి నెల 45 కోడెక్స్ నాణేలు\\n• మీ ప్రొఫైల్ మరియు వ్యాఖ్యలపై ప్రత్యేకమైన ప్రీమియం బ్యాడ్జ్\\n\\nసబ్‌స్క్రిప్షన్ Google Play ద్వారా నిర్వహించబడుతుంది.';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X వినియోగదారు పేరు';

  @override
  String get bolumSayisi => 'ఎపిసోడ్‌ల సంఖ్య';

  @override
  String get kitaplikta => 'లైబ్రరీలో';

  @override
  String get okurunYapabilecegi2Farkli =>
      'రీడర్ తీసుకోగల 2 విభిన్న నిర్ణయాలను జాబితా చేయండి.';

  @override
  String get yazarOnaylariMaviTik => 'రచయిత ఆమోదం (బ్లూ టిక్)';

  @override
  String get yayinlananHikaye => 'ప్రచురించబడిన కథ';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'అప్లికేషన్‌ను తెరిచే వినియోగదారులకు ప్రత్యేక ప్రకటనను చూపడానికి పైన క్లిక్ చేయండి.';

  @override
  String get yayinlaniyor => 'ప్రచురిస్తోంది...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price నాణెం/నెల';
  }

  @override
  String get farkliHesaplaGirisYap =>
      'విభిన్న ఖాతాతో లాగిన్ / లాగ్ అవుట్ చేయండి';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'ఈ సందేశం మినహాయింపు లేకుండా ప్లాట్‌ఫారమ్‌లోని వినియోగదారులందరికీ పంపబడుతుంది. దయచేసి జాగ్రత్తగా ఉపయోగించండి.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'సమయం మించిపోతోంది. మనం సత్యాన్ని కనుగొంటామా?';

  @override
  String get yazarStudyosu1 => 'రైటర్ స్టూడియో';

  @override
  String get secki => 'ఎంపిక';

  @override
  String get danismanPlanYaparim => 'కన్సల్టెంట్ - నేను ప్రణాళికలు వేస్తాను';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'నేను విశ్వం యొక్క చివరి అంచున నిలబడితే, వెనక్కి తిరిగి చూసేందుకు ఏమీ లేదు. కేవలం ఒక గుసగుస మరియు మెరుస్తున్న జ్ఞాపకం.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'వాయిస్ మెమో అప్‌లోడ్ లోపం: $e';
  }

  @override
  String get herTurluSoruVe => 'ఏవైనా ప్రశ్నలు మరియు సూచనల కోసం';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'తేలికపాటి వర్షం & లోఫీ రిథమ్ నిశ్శబ్ద గదిలో పాఠకులతో సమకాలీకరించబడింది';

  @override
  String get profilCodex1 => '- ప్రొఫైల్ - కోడెక్స్';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'సంగీతం ప్లేబ్యాక్ లోపం: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'అధ్యాయం గురించి వ్యాఖ్యను వ్రాయడానికి రీడింగ్ స్క్రీన్ దిగువన ఉన్న వ్యాఖ్య చిహ్నాన్ని నొక్కండి. మీరు నిర్దిష్ట విభాగంలో నేరుగా ఇన్‌లైన్ వ్యాఖ్యను ఉంచడానికి ఒక పేరాను కూడా ఎంచుకోవచ్చు.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'నిన్న $DateFormat.Hm().format(తేదీ)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 కంటి విశ్రాంతి (బ్లూ లైట్ ఫిల్టర్)';

  @override
  String get podcastTarzi => 'పోడ్కాస్ట్ శైలి';

  @override
  String get tumHikayeler => 'అన్ని కథలు';

  @override
  String get baslangic => 'ప్రారంభించండి';

  @override
  String get kararAnketiEkle => 'నిర్ణయ సర్వేను జోడించండి';

  @override
  String get buttonInTheBottom =>
      'కొత్త కథనాన్ని సృష్టించడానికి దిగువ మెనులో బటన్. శీర్షిక, కవర్ చిత్రం, వర్గం, ట్యాగ్‌లు మరియు అక్షర సమాచారాన్ని జోడించండి. అప్పుడు మధ్య ఎంచుకోండి';

  @override
  String get dileGoreBildirimGonder => 'భాష ద్వారా నోటిఫికేషన్ పంపండి';

  @override
  String get anaSayfadaVeyaKesfet =>
      'హోమ్ పేజీలో లేదా అన్వేషణ విభాగంలో కథనాన్ని క్లిక్ చేయండి. కథ వివరాల పేజీలో';

  @override
  String get oGeceSokakLambalari2 =>
      'ఆ రాత్రి వీధి దీపాలు వెలగలేదు. కానీ చీకటి గతంలో కంటే పదునైనది ...';

  @override
  String get interaktif => 'ఇంటరాక్టివ్';

  @override
  String get codexYazari => 'కోడెక్స్ రచయిత';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'మ్యాచ్‌సర్వీస్: స్వైప్‌లను చదవడంలో లోపం (నియమాలను తనిఖీ చేయండి): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'ఈ రచయితకు సభ్యత్వం పొందడం ద్వారా, మీరు ప్రత్యేకమైన ఎపిసోడ్‌లు, తెరవెనుక కంటెంట్ మరియు రచయిత సంఘం అధికారాలకు ప్రాప్యత పొందుతారు.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inHourss క్రితం';
  }

  @override
  String get comez => 'అనుభవం లేని వ్యక్తి';

  @override
  String get introduceTuCorreoPara =>
      'tu correo పారా recibir అన్ enlace de restablecimiento పరిచయం.';

  @override
  String get dileGoreBildirim => 'భాష ద్వారా నోటిఫికేషన్';

  @override
  String get topluAlimdaBolumUcreti => 'బల్క్ కొనుగోలు కోసం విభాగం రుసుము';

  @override
  String get fotograf => 'ఫోటో';

  @override
  String get donusumOrani => 'మార్పిడి రేటు';

  @override
  String get kategoriSecin => 'వర్గాన్ని ఎంచుకోండి';

  @override
  String get netGelirYazaraKalan => 'నికర ఆదాయం (మిగిలినది రచయితకు)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'ఆడియో కథనం ఉన్న అధ్యాయాలలో, ప్రీమియం ఆడియో ప్లేయర్ తెరవబడుతుంది. ఇది కరోకే-శైలి టెక్స్ట్ ట్రాకింగ్, ఈక్వలైజర్, బుక్‌మార్కింగ్, స్పీడ్ కంట్రోల్, స్లీప్ టైమర్ మరియు డౌన్‌లోడ్‌ల వంటి ఫీచర్‌లను అందిస్తుంది.';

  @override
  String get geceOkumalari => 'రాత్రి పఠనాలు';

  @override
  String get ahmetYilmaz => 'అహ్మెట్ యిల్మాజ్';

  @override
  String get anExclusiveBadgeAppears =>
      'మీ ప్రొఫైల్ మరియు వ్యాఖ్యలపై ప్రత్యేకమైన బ్యాడ్జ్ కనిపిస్తుంది.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'ఈ కథనం ఉచితం. నాణేలను సంపాదించడం ప్రారంభించడానికి సెట్టింగ్‌లలో ధర ఎంపికలను మార్చండి.';

  @override
  String get kullaniciDuzeltildi => '] వినియోగదారు సరిచేశారు.';

  @override
  String get buradaHerSeyGorundugunden =>
      'ఇక్కడ ప్రతిదీ కనిపించే దానికంటే చాలా భిన్నంగా ఉంటుంది ...';

  @override
  String get genelBakis => 'అవలోకనం';

  @override
  String countKisi(int count) {
    return '$count వ్యక్తులు';
  }

  @override
  String hataE1(Object e) {
    return 'లోపం: $e';
  }

  @override
  String get secenekB => 'ఎంపిక B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:అన్నాడు|అడిగాడు|అరిచాడు|గుసగుసలాడే|అన్నాడు)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] కోడెక్స్ కాయిన్';

  @override
  String get codexCoinsAreThe =>
      'కోడెక్స్ నాణేలు యాప్‌లోని వర్చువల్ కరెన్సీ. మీరు వీటిని దీని ద్వారా సంపాదించవచ్చు:\\n\\n• రోజువారీ లాగిన్\\n• కథనాలను చదవడం\\n• వదిలివేయడం\\n• సాధన బ్యాడ్జ్‌లను సంపాదించడం\\n• లీడర్‌బోర్డ్‌లో అధిక ర్యాంక్\\n\\nమీరు కాయిన్ స్టోర్ నుండి Google Play ద్వారా నాణేలను కూడా కొనుగోలు చేయవచ్చు.';

  @override
  String get yonetDuzenle => 'నిర్వహించండి & సవరించండి';

  @override
  String get sonSoruSeninHikyen => 'చివరి ప్రశ్న: మీ కథ ఎలా ముగియాలి?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'మీరు బటన్‌ను నొక్కడం ద్వారా చదవడం ప్రారంభించవచ్చు. మీరు రీడింగ్ స్క్రీన్‌పై టెక్స్ట్ సైజ్, ఫాంట్, లైన్ స్పేసింగ్ మరియు రీడింగ్ థీమ్ (లైట్, డార్క్, సెపియా, పేపర్) మార్చవచ్చు.';

  @override
  String get tamamlandi1 => 'పూర్తయింది';

  @override
  String get takipciler => 'అనుచరులు';

  @override
  String get dugum => 'నోడ్';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'మీ స్వంత కథను వ్రాయడానికి, సంఘంతో చర్చించడానికి మరియు మరిన్ని చేయడానికి మాతో చేరండి.';

  @override
  String get premiumEserinizBulunmuyor => 'మీకు ప్రీమియం పని లేదు';

  @override
  String get huzun => '#దుఃఖము';

  @override
  String get buyukSavaslarVeZaferler => 'గొప్ప పోరాటాలు మరియు విజయాలు';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [డయాగ్నోస్టిక్] ప్రొఫైల్‌చెక్‌వ్రాపర్ -> కంప్లీట్‌ప్రొఫైల్ స్క్రీన్ తిరిగి వస్తోంది';

  @override
  String get takipEt => 'అనుసరించండి';

  @override
  String get noPremiumStoriesYet => 'ఇంకా ప్రీమియం కథనాలు లేవు';

  @override
  String get turkceTr => 'టర్కిష్ (TR)';

  @override
  String get islemler => 'లావాదేవీలు';

  @override
  String get dengeliOkuma => 'బ్యాలెన్స్‌డ్ రీడింగ్';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'గత కాలపు నీడలు మన వెంటే...';

  @override
  String get ortKalmaSuresi => 'సగటు బస యొక్క పొడవు';

  @override
  String get kufur1 => 'ప్రమాణం1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'విభాగం: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'ఈ రచయితకు మద్దతు ఇవ్వడం ద్వారా మెరుగైన కథలను రూపొందించడంలో మరియు కొత్త ప్రపంచాలను సృష్టించడంలో సహాయపడండి! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'మీది ప్రచురించబడిన కథనానికి లింక్ చేయండి.';

  @override
  String get aktifKullanicilarGorecek => 'యాక్టివ్ (వినియోగదారులు చూస్తారు)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return 'ఈ విభాగంలో $activeReaders చదువుతుంది';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - డిస్కవర్ - కోడెక్స్';
  }

  @override
  String get butonunaTiklayin => 'బటన్ క్లిక్ చేయండి.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'నేను నీకు ఒక పెద్ద రహస్యం చెప్పాలి... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount వ్యక్తులు ప్రస్తుతం మీతో ఈ కథనాన్ని చదువుతున్నారు';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - చర్చలు - కోడెక్స్';
  }

  @override
  String get channelNameOnProfile => 'ప్రొఫైల్‌లో ఛానెల్ పేరు';

  @override
  String initialMessageHatasiE(Object e) {
    return 'ప్రారంభ సందేశ లోపం: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'రోజులో చురుగ్గా చదివే గంటలు';

  @override
  String get profilimCodex => 'నా ప్రొఫైల్ - కోడెక్స్';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'క్లిక్ చేయడం ద్వారా, మీరు చదివిన అన్ని కథనాలను, మీరు వదిలిపెట్టిన చివరి ఎపిసోడ్ మరియు మీ పఠన సమయాన్ని చూడవచ్చు.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [డయాగ్నోస్టిక్] ప్రొఫైల్‌చెక్‌వ్రాపర్ -> మెయిన్‌స్క్రీన్ తిరిగి వస్తోంది!';

  @override
  String get bunuOkuyanlarSunuDa => 'దీన్ని చదివే వారు కూడా చదవండి';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'వినియోగదారులు అప్లికేషన్ లేదా వెబ్‌సైట్‌ను తెరిచినప్పుడు కనిపించే ప్రకటనలు, వారి వ్యవధి మరియు వీక్షణ/క్లిక్ రేట్‌లను ఇక్కడ నిర్వహించండి.';

  @override
  String get banaGercektenGuveniyorMusun => 'మీరు నన్ను నిజంగా నమ్ముతున్నారా?';

  @override
  String get yazaski => 'సమ్మర్ లవ్';

  @override
  String get kagit1 => 'కాగితం';

  @override
  String get chaptersWithAudioNarration =>
      'ఆడియో నేరేషన్‌తో కూడిన అధ్యాయాలు కరోకే-స్టైల్ టెక్స్ట్ ట్రాకింగ్, ఈక్వలైజర్, బుక్‌మార్కింగ్, స్పీడ్ కంట్రోల్, స్లీప్ టైమర్ మరియు డౌన్‌లోడ్ ఆప్షన్‌లతో కూడిన ప్రీమియం ఆడియో ప్లేయర్‌ను తెరుస్తాయి.';

  @override
  String get isimsizEser => 'పేరులేని పని';

  @override
  String get henuzHikayeBulunamadi => 'ఇంకా కథనాలు ఏవీ కనుగొనబడలేదు';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - అన్వేషించండి - కోడెక్స్';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'మీరు కళ్ళు మూసుకున్నప్పుడు మీకు వినిపించే శబ్దం వాస్తవానికి గతం యొక్క నిశ్శబ్ద అరుపు.';

  @override
  String get kullaniciYok => 'వినియోగదారులు లేరు!';

  @override
  String get str1824Yas => '18 - 24 సంవత్సరాలు';

  @override
  String get yorumOrani => 'వ్యాఖ్య రేటు';

  @override
  String get isimsizKitap => 'పేరులేని పుస్తకం';

  @override
  String get muzikJustaudioIleBaslatildi =>
      'సంగీతం కేవలం_ఆడియోతో ప్రారంభమైంది.';

  @override
  String get terkNoktasi => '🔴 అబాండన్‌మెంట్ పాయింట్';

  @override
  String get italya => 'ఇటలీ';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount నాణేలు';
  }

  @override
  String get sistemYapilandirma => 'సిస్టమ్ & కాన్ఫిగరేషన్';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inనిమిషాల క్రితం';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'మీరు మీ ఖాళీ సమయంలో ఏమి చేస్తారు?';

  @override
  String get ara => 'శోధన...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours గంటల క్రితం';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned నాణేలు';
  }

  @override
  String get acilisPopupDuyurulari => 'పాప్-అప్ ప్రకటనలను తెరవడం';

  @override
  String get zorBirKararVermek =>
      'మీరు కష్టమైన నిర్ణయం తీసుకోవాలి. మీరు ఏమి చేసినా?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] మీరు భాగస్వామ్యం చేసిన దాన్ని లైక్ చేసారు.';

  @override
  String get profilepicurl => 'ప్రొఫైల్PicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'అతను కోటలోని రహస్య తలుపును తెరవనివ్వండి';

  @override
  String get sistemMesaji => 'సిస్టమ్ సందేశం';

  @override
  String get codex => 'కోడెక్స్ ✨';

  @override
  String get hedefDil => 'లక్ష్య భాష';

  @override
  String get ozet => 'సారాంశం';

  @override
  String get satislar => 'అమ్మకాలు';

  @override
  String get odemeler => 'చెల్లింపులు';

  @override
  String get magaza => 'స్టోర్';

  @override
  String get belirtmekIstemiyorum => 'చెప్పకూడదని ఇష్టపడతారు';

  @override
  String get sohbetEt => 'చాట్ చేయండి';

  @override
  String get begeni => 'ఇష్టం';

  @override
  String get yeniYanit => 'కొత్త ప్రత్యుత్తరం';

  @override
  String get konumIzniReddedildi => 'స్థాన అనుమతి నిరాకరించబడింది';

  @override
  String get harikaBirHikayeYaz => 'గొప్ప కథ రాయండి!';

  @override
  String get paylas => 'షేర్ చేయండి';

  @override
  String get yolunSonuBelirsiz => 'మార్గం ముగింపు అనిశ్చితంగా ఉంది...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'సంపాదన, కొనుగోలు మరియు బాధ్యతలు';

  @override
  String get codexWrapped1 => 'కోడెక్స్ చుట్టబడింది';

  @override
  String get memberAddedSuccessfully => 'సభ్యుడు విజయవంతంగా జోడించబడ్డారు!';

  @override
  String get addMember => 'సభ్యుడిని జోడించండి';

  @override
  String get searchByUsername => 'వినియోగదారు పేరు ద్వారా శోధించండి...';

  @override
  String get shareChannel => 'ఛానెల్‌ని భాగస్వామ్యం చేయండి';

  @override
  String get addMembers1 => 'సభ్యులను జోడించండి';

  @override
  String get editChannel1 => 'ఛానెల్‌ని సవరించండి';

  @override
  String get deleteChannel => 'ఛానెల్‌ని తొలగించండి';

  @override
  String get thisActionCannotBeUndone => 'ఈ చర్య రద్దు చేయబడదు';

  @override
  String get deleteChannel1 => 'ఛానెల్‌ని తొలగించాలా?';

  @override
  String get leaveChannel => 'ఛానెల్‌ని వదిలివేయండి';

  @override
  String get youWillNoLongerReceiveMessages =>
      'మీరు ఇకపై సందేశాలను స్వీకరించరు';

  @override
  String get leaveChannel1 => 'ఛానెల్ నుండి నిష్క్రమించాలా?';

  @override
  String get inviteOthersToJoin => 'చేరడానికి ఇతరులను ఆహ్వానించండి';

  @override
  String get channelId => 'ఛానెల్ ID';

  @override
  String get channelIdCopiedToClipboard =>
      'ఛానెల్ ID క్లిప్‌బోర్డ్‌కి కాపీ చేయబడింది';

  @override
  String get channelOwner => 'ఛానెల్ యజమాని';

  @override
  String get roomManagement => 'గది నిర్వహణ';

  @override
  String get changePassword1 => 'పాస్‌వర్డ్ మార్చండి';

  @override
  String get detayPaneli => 'వివరాల ప్యానెల్';

  @override
  String get dilLanguage => 'భాష';

  @override
  String get hedefDil1 => 'హెడెఫ్ దిల్:';

  @override
  String get sistemiOnar => 'మరమ్మతు వ్యవస్థ';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'పాఠకులను ఆకర్షించడానికి అద్భుతమైన వాక్యం లేదా కోట్ రాయండి.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'మీరు చిన్న ఉపశీర్షిక లేదా సందర్భాన్ని జోడించవచ్చు.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'అనుకూల నేపథ్య ఫోటోను అప్‌లోడ్ చేయండి లేదా రంగు ప్రవణతలను అనుకూలీకరించండి.';

  @override
  String get hikayenizeCarpiciBirIsimVerin => 'మీ కథకు అద్భుతమైన పేరు పెట్టండి';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'ఈ కథ యొక్క కాపీరైట్ నా స్వంతం.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'ఈ కథనంలో అడల్ట్ కంటెంట్ ఉంది.';

  @override
  String get codexOriginals1 => 'కోడెక్స్ ఒరిజినల్స్';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'కమ్యూనిటీ ద్వారా ఎక్కువగా చదివిన మరియు చర్చించబడిన కథలు';

  @override
  String get enCokOkunan10Hikaye => 'అత్యధికంగా చదివిన టాప్ 10 కథనాలు';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'మ్యాజిక్, అడ్వెంచర్, స్కూల్ మరియు లీనమయ్యే విశ్వాలు';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'అధిక-రేటెడ్, దాచిన రత్నాలు కనుగొనబడటానికి వేచి ఉన్నాయి';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'మీ ఖాతా భద్రత మరియు వినియోగదారు ప్రాధాన్యతలను నిర్వహించండి.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'మీ రచనల నుండి సంపాదించండి, మీ రచయిత స్థితిని అప్‌గ్రేడ్ చేయండి మరియు ఈవెంట్‌లలో చేరండి.';

  @override
  String get toplulukEtkinlikler => 'సంఘం & ఈవెంట్‌లు';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'ప్లాట్‌ఫారమ్ నియమాలు, ఉపయోగ నిబంధనలు మరియు గోప్యతా విధానాలు.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'సిస్టమ్ మేనేజ్‌మెంట్, మోడరేషన్, ఫైనాన్స్ మరియు షోకేస్ సాధనాలను యాక్సెస్ చేయండి.';

  @override
  String get kutuphane => 'లైబ్రరీ';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'నవల లేదా కథ కల్పనను సృష్టించండి';

  @override
  String get bolumHediyesi => '🎁 బోలమ్ హెడియేసి!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'ఈ ఛానెల్ యాప్‌లో హెచ్చరికల కోసం ఉద్దేశించబడింది.';

  @override
  String get codexPremium1 => 'కోడెక్స్ ప్రీమియం';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'పరికర భాష ఆధారంగా ఎమోజి నోటిఫికేషన్‌లను పంపుతుంది.';

  @override
  String get addPeopleToRoom => 'గదికి వ్యక్తులను జోడించండి';

  @override
  String get searchMembers1 => 'శోధన సభ్యులు';

  @override
  String get noAccessibleMembersFound => 'యాక్సెస్ చేయగల సభ్యులు కనుగొనబడలేదు.';

  @override
  String get roomName => 'గది పేరు';

  @override
  String get categoryName => 'వర్గం పేరు';

  @override
  String get voiceRoomFree => 'వాయిస్ రూమ్ (ఉచితం)';

  @override
  String get imageUrlOptional => 'చిత్ర URL (ఐచ్ఛికం)';

  @override
  String get perdePitch => 'పిచ్';

  @override
  String get syncStats => 'గణాంకాలను సమకాలీకరించండి';

  @override
  String get shareToChannel => 'ఛానెల్‌కు భాగస్వామ్యం చేయండి';

  @override
  String commentCountYorum(int count) {
    return '$count వ్యాఖ్యలు';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories కథనాలు • $stories అనుచరులు';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — కోడెక్స్‌తో సృష్టించబడింది';
  }

  @override
  String priceCoinAy(String price) {
    return '$price నాణేలు/నెల';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes నిమి';
  }

  @override
  String wordCountKelime(int count) {
    return '$count పదాలు';
  }

  @override
  String durumStatus(String status) {
    return 'స్థితి: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'లోగో పరిమాణం: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'తేదీ: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'ట్యాగ్‌ని టైప్ చేసి ఎంటర్ నొక్కండి';

  @override
  String get karakterAdiYazipEnterBasin =>
      'అక్షరం పేరును టైప్ చేసి, ఎంటర్ నొక్కండి';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'మీరు కోడెక్స్‌లో మాత్రమే చదవగలిగే ప్రత్యేకమైన సిరీస్';

  @override
  String codexWrappedYear(String year) {
    return 'కోడెక్స్ చుట్టబడిన $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 కోడెక్స్ చుట్టబడిన $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'మార్కర్ $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'నేను $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ సిస్టమ్ మరమ్మతు చేయబడింది: $result';
  }

  @override
  String get varsayilan => 'డిఫాల్ట్';

  @override
  String get ornBolum4tenDiyalog => 'ఉదా., అధ్యాయం 4 నుండి మరపురాని డైలాగ్...';

  @override
  String get profilFotografiSubtitle =>
      'మీ కథనాలు మరియు వ్యాఖ్యలలో కనిపించే వృత్తాకార అవతార్.';

  @override
  String get kapakFotografiSubtitle =>
      'మీ ప్రొఫైల్ ఎగువన కనిపించేలా విశాల దృశ్యం. సిఫార్సు చేయబడింది: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName మీకు \"$senderName\" అధ్యాయాన్ని బహుమతిగా ఇచ్చారు!';
  }

  @override
  String get birOkur => 'ఒక రీడర్';

  @override
  String get codysStudyo => 'కోడీస్ స్టూడియో';

  @override
  String get yeniCodysTeaserOlustur => 'కొత్త కోడి టీజర్‌ని సృష్టించండి';

  @override
  String get codysYayinla => 'కోడిని ప్రచురించండి';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'అన్వేషణలో కోడి టీజర్‌ను ప్రచురించండి';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. కథ కనెక్షన్ (ఐచ్ఛికం)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'మీ కోడి టీజర్‌ను మీరు ప్రచురించిన కథనాలలో ఒకదానికి లింక్ చేయండి.';

  @override
  String get alintiTeaserMetni => '2. కోట్ & టీజర్ టెక్స్ట్';

  @override
  String get yazarNotuAciklama => '3. రచయిత గమనిక / వివరణ (ఐచ్ఛికం)';

  @override
  String get gorselDegradeTasarimi => '4. విజువల్ & గ్రేడియంట్ డిజైన్';

  @override
  String get bagimsizCodys => 'స్వతంత్ర కోడి యొక్క';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'మీరు ప్రచురించిన కథనాలు ఏవీ లేవు. మీరు కోడిని స్వతంత్రంగా కూడా ప్రచురించవచ్చు.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'కోడిని షేర్ చేయడానికి మీరు తప్పనిసరిగా లాగిన్ అవ్వాలి.';

  @override
  String get codysBasariylaYayinlandi => 'కోడి విజయవంతంగా ప్రచురించబడింది! 🎉';

  @override
  String get codysOlusturCodex => 'కోడి - కోడెక్స్ సృష్టించండి';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'మీరు \"$title\" నోడ్‌ని ఖచ్చితంగా తొలగించాలనుకుంటున్నారా?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" తొలగించబడింది.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'కోడెక్స్ యాప్‌లో ఈ అద్భుతమైన ఇంటరాక్టివ్ కథనాన్ని చదవండి: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'పాఠకులను ఆకర్షించడానికి చిన్న వివరణను వ్రాయండి. ఇది మీ కథకు సంబంధించిన ప్రదర్శన వచనం...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'పాస్‌వర్డ్ సృష్టించడం సాధ్యం కాలేదు: $error';
  }

  @override
  String get buradanBaslaUst => '1. ఇక్కడ ప్రారంభించండి';

  @override
  String get hikayeSonuUst => 'కథ ముగింపు';

  @override
  String get kararNoktasiUst => 'డెసిషన్ పాయింట్';

  @override
  String get son => 'ముగింపు';

  @override
  String get eksik => 'తప్పిపోయింది';

  @override
  String get baslikZorunlu => 'TITLE *';

  @override
  String get kategoriZorunlu => 'వర్గం *';

  @override
  String get dilZorunlu => 'భాష *';

  @override
  String get hedefKitle => 'టార్గెట్ ఆడియన్స్';

  @override
  String get kapakResmiUst => 'ముఖచిత్రం';

  @override
  String get orijinal => 'అసలైనది';

  @override
  String get isimsizHikaye => 'పేరులేని కథ';

  @override
  String get azOnce => 'ఇప్పుడే';

  @override
  String get begen => 'ఇష్టం';

  @override
  String get yorum => 'వ్యాఖ్యానించండి';

  @override
  String get hediye => 'బహుమతి';

  @override
  String get geri => 'వెనుకకు';

  @override
  String get yetiskin => 'పరిపక్వత';

  @override
  String get karakterler => 'పాత్రలు';

  @override
  String get evet => 'అవును';

  @override
  String get hayir => 'నం';

  @override
  String get genel => 'జనరల్';

  @override
  String get detaylar => 'వివరాలు';

  @override
  String get ayarlar => 'సెట్టింగ్‌లు';

  @override
  String get yeniHikayeOlustur => 'కొత్త కథనాన్ని సృష్టించండి';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'మీ కథనానికి సంబంధించిన ప్రాథమిక సమాచారాన్ని నిర్వచించండి';

  @override
  String get anonim => 'అనామకుడు';

  @override
  String get bolumlerUpper => 'అధ్యాయాలు';

  @override
  String get yazarUpper => 'రచయిత';

  @override
  String get yorumlarUpper => 'వ్యాఖ్యలు';

  @override
  String get duetBadge => 'డ్యూయెట్';

  @override
  String get interaktifUpper => 'ఇంటరాక్టివ్';

  @override
  String get goruntulenmeStat => 'వీక్షణలు';

  @override
  String get begeniStat => 'ఇష్టపడ్డారు';

  @override
  String get yorumStat => 'వ్యాఖ్యలు';

  @override
  String get kelimeStat => 'పదాలు';

  @override
  String get okumaStat => 'చదివే సమయం';

  @override
  String get yayinTarihiLabel => 'ప్రచురించబడిన తేదీ';

  @override
  String get durumLabel => 'స్థితి';

  @override
  String get dilLabel => 'భాష';

  @override
  String get telifLabel => 'కాపీరైట్';

  @override
  String get hedefKitleLabel => 'టార్గెట్ ఆడియన్స్';

  @override
  String get kelimeSuffix => 'పదాలు';

  @override
  String get dakikaSuffix => 'నిమి';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return 'అధ్యాయం $number';
  }

  @override
  String get badgeOriginal => 'అసలైనది';

  @override
  String get readsCountSuffix => 'చదువుతాడు';

  @override
  String get likesCountSuffix => 'ఇష్టపడ్డారు';

  @override
  String get collectionNightReadsTitle => 'రాత్రి చదువులు';

  @override
  String get collectionNightReadsSubtitle =>
      'నిద్రకు ముందు లీనమయ్యే మిస్టరీ & థ్రిల్లర్ కథలు';

  @override
  String get collectionEpicWorldsTitle => 'ఎపిక్ వరల్డ్స్';

  @override
  String get collectionEpicWorldsSubtitle =>
      'మాయా రాజ్యాలు, డ్రాగన్‌లు మరియు పురాణ ప్రయాణాలు';

  @override
  String get collectionHeartbeatTitle => 'గుండె చప్పుడు';

  @override
  String get collectionHeartbeatSubtitle =>
      'ఉద్వేగభరితమైన ప్రేమలు, మరపురాని కలయికలు మరియు తీవ్రమైన భావోద్వేగాలు';

  @override
  String get tagTrailers => '🎬 ట్రైలర్‌లు';

  @override
  String get tagAudio => '🎙️ ఆడియో';

  @override
  String get tagNewDiscoveries => '✨ కొత్త ఆవిష్కరణలు';

  @override
  String get startCodysFeed => 'కోడి ఫీడ్‌ని ప్రారంభించండి';

  @override
  String get firstChapter => 'అధ్యాయం 1';

  @override
  String get untitledBook => 'పేరులేని పుస్తకం';

  @override
  String get tagGlobal => 'గ్లోబల్';

  @override
  String get enYeni => 'సరికొత్త';

  @override
  String get sonuc => 'ఫలితాలు';

  @override
  String get aboutUs => 'మా గురించి';

  @override
  String get rules => 'సంఘం నియమాలు';

  @override
  String get contact => 'సంప్రదించండి & మద్దతు';

  @override
  String get legalNotice => 'లీగల్ నోటీసు';

  @override
  String get aboutUsTitle => 'కోడెక్స్ గురించి';

  @override
  String get aboutUsContent =>
      'కోడెక్స్‌కు స్వాగతం - డిజిటల్ స్టోరీ టెల్లింగ్ యొక్క భవిష్యత్తు\n\n1. మనం ఎవరు\nకోడెక్స్ అనేది ప్రపంచవ్యాప్తంగా ఉన్న పాఠకులు మరియు రచయితల కోసం రూపొందించబడిన తదుపరి తరం ఇంటరాక్టివ్ స్టోరీ రీడింగ్ మరియు క్రియేటివ్ రైటింగ్ ప్లాట్‌ఫారమ్. మేము ఇమ్మర్సివ్ విజువల్ డిజైన్, బ్రాంచ్-బేస్డ్ నేరేటివ్ చాయిస్ మెకానిక్స్, కమ్యూనిటీ డిస్కషన్‌లు మరియు క్రియేటర్ మానిటైజేషన్‌ని వెబ్, iOS మరియు ఆండ్రాయిడ్‌లో అతుకులు లేని క్రాస్-ప్లాట్‌ఫారమ్ అనుభవంగా మిళితం చేస్తాము.\n\n2. ఇంటరాక్టివ్ రీడింగ్ అనుభవం\n- రీడర్ ఎంపికలు: కీలకమైన జంక్షన్ పాయింట్‌ల వద్ద కథాంశాన్ని ఆకృతి చేయండి మరియు ప్రత్యామ్నాయ ముగింపులను అన్వేషించండి.\n- కోడి చిన్న కోట్‌లు: కస్టమ్ గ్రేడియంట్ కార్డ్‌లతో రూపొందించిన ఆకర్షణీయమైన స్టోరీ మూమెంట్‌లు, కోట్‌లు మరియు టీజర్‌లను కనుగొనండి.\n- ఆడియో & కథనం: రిచ్ నేరేషన్ ఆడియో మరియు లీనమయ్యే సౌండ్‌ట్రాక్ ప్లేబ్యాక్‌తో కథలను వినండి.\n- ప్రత్యక్ష చర్చలు & ఇన్-లైన్ వ్యాఖ్యలు: చాప్టర్ పేరాల్లోనే తోటి పాఠకులతో కనెక్ట్ అవ్వండి.\n\n3. రచయితలు & సృష్టికర్తల కోసం\n- సృష్టికర్త మానిటైజేషన్: ప్రీమియం చాప్టర్ లాక్‌లు, రీడర్ టిప్పింగ్ మరియు ప్రత్యేకమైన రచయిత సభ్యత్వాల ద్వారా మీ కథనాల నుండి ఆదాయాన్ని పొందండి.\n- క్రియేటర్ స్టూడియో: డ్రాఫ్ట్ కథలు, క్యారెక్టర్ షీట్‌లను నిర్వహించండి, బ్రాంచ్ నోడ్‌లను సెట్ చేయండి, విశ్లేషణలను ట్రాక్ చేయండి మరియు చాప్టర్ అన్‌లాక్ ధరలను అనుకూలీకరించండి.\n- ధృవీకరించబడిన రచయిత బ్యాడ్జ్‌లు: ఖ్యాతిని పెంపొందించుకోండి, ట్రెండింగ్ బిల్‌బోర్డ్‌లపై కనుగొనగలిగే సామర్థ్యాన్ని పొందండి మరియు ఆదాయాలను నేరుగా మీ బ్యాంక్ ఖాతాకు ఉపసంహరించుకోండి.\n\n4. గ్లోబల్ యాక్సెస్\nకోడెక్స్ తక్షణ అనువాదం మరియు ప్రతిస్పందించే వెబ్ డిజైన్‌తో 60 ప్రపంచ భాషల్లోకి స్థానీకరించబడింది, ప్రతి ఖండంలోని కథకులు మరియు పాఠకులకు సాధికారత కల్పిస్తుంది.\n\nలక్ష్యం: ప్రతి స్వరానికి వారి కథను చెప్పడానికి మరియు పాఠకులకు అనంతమైన లీనమయ్యే ప్రపంచాలను అందించడానికి శక్తివంతం చేయడం.';

  @override
  String get communityRulesTitle => 'సంఘం మార్గదర్శకాలు & కంటెంట్ నియమాలు';

  @override
  String get communityRulesContent =>
      'కోడెక్స్ కమ్యూనిటీ మార్గదర్శకాలు & కంటెంట్ విధానాలు\nచివరిగా నవీకరించబడింది: 2026\n\n1. గౌరవం మరియు భద్రత\nకోడెక్స్ అనేది సృజనాత్మక వ్యక్తీకరణకు స్వాగతించే సంఘం. మేము దీని కోసం జీరో టాలరెన్స్‌ని నిర్వహిస్తాము:\n- జాతి, జాతి, మతం, వైకల్యం, లింగం లేదా లైంగిక ధోరణిని లక్ష్యంగా చేసుకుని వేధింపులు, బెదిరింపులు, బెదిరింపులు లేదా ద్వేషపూరిత ప్రసంగం.\n- డాక్సింగ్, ప్రైవేట్ వ్యక్తిగత వివరాలను పంచుకోవడం లేదా ఇతర వ్యక్తులు లేదా సృష్టికర్తల వలె నటించడం.\n\n2. మేధో సంపత్తి & అసలు పని\n- కోడెక్స్‌లో ప్రచురించబడిన అసలైన కథనాల కోసం మీరు మీ మేధో సంపత్తి హక్కులలో 100% కలిగి ఉంటారు.\n- దోపిడీ చేయడం, కాపీ చేయడం, స్పష్టమైన అనుమతి లేకుండా అనువదించడం లేదా కాపీరైట్ ఉన్న రచనలను అప్‌లోడ్ చేయడం ఖచ్చితంగా నిషేధించబడింది.\n- పునరావృత కాపీరైట్ ఉల్లంఘన ఫలితంగా శాశ్వత ఖాతా సస్పెన్షన్ మరియు కంటెంట్ తీసివేయబడుతుంది.\n\n3. పరిపక్వ & సున్నితమైన కంటెంట్\n- మెచ్యూర్ థీమ్‌లను (హింస, స్పష్టమైన శృంగారం, సైకలాజికల్ థ్రిల్లర్‌లు) కలిగి ఉన్న కథలు తప్పనిసరిగా ప్రచురించబడిన తర్వాత 18+ మెచ్యూర్ లేబుల్‌తో సరిగ్గా ట్యాగ్ చేయబడాలి.\n- లేబుల్ చేయని స్పష్టమైన కంటెంట్ లేదా మైనర్‌లకు హాని కలిగించే కంటెంట్ వెంటనే శాశ్వతంగా తొలగించబడుతుంది.\n\n4. న్యాయమైన ఉపయోగం & సంఘం ప్రవర్తన\n- ప్రచార లింక్‌లు లేదా అసంబద్ధమైన కంటెంట్‌తో వ్యాఖ్య విభాగాలు, చర్చా బోర్డులు లేదా పఠన జాబితాలను స్పామ్ చేయవద్దు.\n- రీడింగ్ మెట్రిక్‌లను తారుమారు చేయడం, కృత్రిమ ఓటును పెంచడం లేదా ఖాతాలను బాటింగ్ చేయడం ఖచ్చితంగా నిషేధించబడింది.';

  @override
  String get contactUsTitle => 'సంప్రదించండి & సహాయ కేంద్రం';

  @override
  String get contactUsContent =>
      'సహాయం కావాలా లేదా ప్రశ్నలు ఉన్నాయా? మేము మీ కోసం ఇక్కడ ఉన్నాము\n\n1. అధికారిక మద్దతు ఇమెయిల్\nసాంకేతిక సహాయం, ఖాతా విచారణలు, చెల్లింపు/వాలెట్ ప్రశ్నలు లేదా సాధారణ అభిప్రాయం కోసం:\n- ఇమెయిల్: hello@codexstories.com\n- సాధారణ ప్రతిస్పందన సమయం: 24-48 పని గంటలలోపు.\n\n2. రచయిత & ధృవీకరణ మద్దతు\nమీరు ధృవీకరించబడిన బ్యాడ్జ్ స్థితి, సబ్‌స్క్రిప్షన్ రాబడి భాగస్వామ్యం లేదా ఒప్పంద విచారణల కోసం దరఖాస్తు చేసుకునే రచయిత అయితే:\n- సబ్జెక్ట్ లైన్ ప్రిఫిక్స్: [రచయిత మద్దతు] లేదా [ధృవీకరణ అభ్యర్థన]\n- దీనికి పంపండి: hello@codexstories.com\n\n3. కాపీరైట్ & DMCA టేక్‌డౌన్ నోటీసులు\nకోడెక్స్‌లోని కంటెంట్ మీ కాపీరైట్‌ను ఉల్లంఘిస్తుందని మీరు విశ్వసిస్తే, దయచేసి అందించండి:\n- కాపీరైట్ చేయబడిన పని యొక్క గుర్తింపు.\n- ఉల్లంఘించిన మెటీరియల్ యొక్క URL/లింక్.\n- యాజమాన్యం యొక్క రుజువు మరియు సంప్రదింపు సమాచారం.\n- దీనికి పంపండి: hello@codexstories.com సబ్జెక్ట్ [DMCA నోటీసు].\n\n4. సామాజిక & సంఘం\nప్లాట్‌ఫారమ్ అప్‌డేట్‌లు, వ్రాత పోటీలు మరియు పఠన సవాళ్ల కోసం మా అధికారిక ఛానెల్‌లను అనుసరించండి.';

  @override
  String get legalDisclosureFullContent =>
      'చట్టపరమైన సమాచారం, మానిటైజేషన్ పాలసీ & నిరాకరణ\nచివరిగా నవీకరించబడింది: 2026\n\n1. డిజిటల్ కాయిన్ ఎకానమీ\n- కోడెక్స్‌లో కొనుగోలు చేసిన నాణేలు ప్రీమియం చాప్టర్‌లు, చిట్కా రచయితలు మరియు ప్రత్యేక కంటెంట్‌ను యాక్సెస్ చేయడానికి ప్రత్యేకంగా ఉపయోగించే వర్చువల్ ఇన్-యాప్ వస్తువులు.\n- వర్చువల్ నాణేలు నగదుకు సమానమైన వాటిని కలిగి ఉండవు మరియు ప్లాట్‌ఫారమ్ వెలుపల వాపసు చేయడం లేదా బదిలీ చేయడం సాధ్యం కాదు.\n\n2. రచయిత సంపాదన & ఉపసంహరణలు\n- లాక్ చేయబడిన అధ్యాయాలు, సబ్‌స్క్రైబర్ పాస్‌లు మరియు చిట్కాల ద్వారా నాణేలను సంపాదించే ధృవీకరించబడిన రచయితలు రైటర్ వాలెట్ ద్వారా ఫియట్ చెల్లింపులను అభ్యర్థించవచ్చు.\n- చెల్లింపు అభ్యర్థనలు కనీస ఉపసంహరణ థ్రెషోల్డ్‌లు, ప్రామాణిక ప్రాసెసింగ్ ధృవీకరణ మరియు ప్రాంతీయ పన్ను నిబంధనలకు లోబడి ఉంటాయి.\n\n3. ప్లాట్‌ఫారమ్ ఫీజు & నిర్వహణ ఖర్చులు\n- సర్వర్ అవస్థాపన, క్లౌడ్ డేటా నిల్వ, చెల్లింపు ప్రాసెసర్ కమీషన్‌లు మరియు నిరంతర ఫీచర్ నిర్వహణను కవర్ చేయడానికి కోడెక్స్ ప్రామాణిక ప్లాట్‌ఫారమ్ రుసుమును కలిగి ఉంటుంది.\n\n4. బాధ్యత యొక్క నిరాకరణ\n- అన్ని వినియోగదారు రూపొందించిన కథనాలు, వ్యాఖ్యలు మరియు చర్చలు వారి సంబంధిత రచయితల అభిప్రాయాలను మాత్రమే సూచిస్తాయి.\n- కోడెక్స్ సేవ అంతరాయం లేకుండా లేదా లోపం లేకుండా ఉంటుందని హామీ ఇవ్వదు, కానీ గరిష్ట విశ్వసనీయత మరియు డేటా సమగ్రత కోసం ప్రయత్నిస్తుంది.';

  @override
  String get webGuestBannerText =>
      'దయచేసి కోడెక్స్‌లోని కథలు మరియు అధ్యాయాలను చదవడానికి లాగిన్ చేయండి.';

  @override
  String get storyPricingSettings => 'కథనం ధర సెట్టింగ్‌లు';

  @override
  String get manageStory => 'నిర్వహించండి';

  @override
  String get notificationsSeoDesc =>
      'కోడెక్స్ నోటిఫికేషన్‌లు మరియు ఫీడ్‌బ్యాక్ సెంటర్.';

  @override
  String get notificationsSubtitle =>
      'మీ కథనాలపై కార్యాచరణ, పరస్పర చర్యలను చదవడం మరియు సంఘం ప్రకటనలు';

  @override
  String get markAllReadSuccess =>
      'అన్ని నోటిఫికేషన్‌లు చదివినట్లు గుర్తు పెట్టబడ్డాయి.';

  @override
  String get supportAndFeedback => 'మద్దతు & అభిప్రాయం';

  @override
  String get noNotificationsYet => 'ఇంకా నోటిఫికేషన్‌లు లేవు.';

  @override
  String get contactCodexTeam => 'కోడెక్స్ బృందాన్ని సంప్రదించండి';

  @override
  String get contactCodexTeamDesc =>
      'మీ అభిప్రాయాన్ని, ఫీచర్ ఆలోచనలను లేదా సాంకేతిక సమస్యలను మాతో పంచుకోండి.';

  @override
  String get feedbackSentSuccess =>
      'మీ అభిప్రాయం విజయవంతంగా పంపబడింది. ధన్యవాదాలు!';

  @override
  String get loginToViewNotifications =>
      'మీ నోటిఫికేషన్‌లను వీక్షించడానికి లాగిన్ చేయండి';

  @override
  String get leaderboardSeoDesc =>
      'కోడెక్స్ లీడర్‌బోర్డ్: అగ్ర ర్యాంకింగ్ రచయితలు, ట్రెండింగ్ రచనలు మరియు అత్యంత చురుకైన పాఠకులు.';

  @override
  String get leaderboardSubtitle =>
      'కోడెక్స్‌లో అగ్రశ్రేణి రచయితలు, ట్రెండింగ్ రచనలు మరియు అత్యంత యాక్టివ్ రీడర్‌లు';

  @override
  String get metricReads => 'చదువుతాడు';

  @override
  String get liste => 'జాబితా';

  @override
  String get alinti => 'కోట్';

  @override
  String get kategorilerVeKanallar => 'వర్గాలు మరియు ఛానెల్‌లు';

  @override
  String get tartismaBaslatAciklama =>
      'మీ ఆలోచనలను సంఘంతో పంచుకోండి, ప్రశ్నలు అడగండి లేదా సిద్ధాంతాలను చర్చించండి.';

  @override
  String get reklamKoduHtmlScript =>
      'ప్రకటన కోడ్ (HTML / స్క్రిప్ట్ / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'త్వరగా ప్రచురించడానికి';

  @override
  String get gundemdekiKonular => 'ట్రెండింగ్ అంశాలు';

  @override
  String get ilkTartismayiSenBaslat =>
      'ఇక్కడ ఇంకా టాపిక్‌లు ఏవీ తెరవబడలేదు. చర్చను ప్రారంభించే మొదటి వ్యక్తి అవ్వండి!';

  @override
  String get etiketEkleHint =>
      'ట్యాగ్‌లను జోడించండి (ఉదా. #ఫాంటసీ, #పాత్రలు)...';

  @override
  String get tartismaIcerigi => 'చర్చా కంటెంట్';

  @override
  String get hikayeBagla => 'కథను అటాచ్ చేయండి';

  @override
  String get reklamKoduHint =>
      'మీ <script>...</script> లేదా <ins class=\'adsbygoogle\'>...</ins> కోడ్‌ని ఇక్కడ అతికించండి';

  @override
  String get inceleDetay => 'అన్వేషించండి';

  @override
  String get sohbetlerdeAra => 'చాట్‌లలో శోధించండి...';

  @override
  String get bannerBaslik => 'బ్యానర్ టైటిల్';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'వెబ్‌సైట్ అంతటా స్థానిక మరియు స్క్రిప్ట్ యాడ్ ప్లేస్‌మెంట్‌లను ప్రారంభిస్తుంది.';

  @override
  String get saatOnce => 'గంటల క్రితం';

  @override
  String get lutfenBirBaslikGirin => 'దయచేసి శీర్షికను నమోదు చేయండి';

  @override
  String get sponsorlu => 'స్పాన్సర్ చేయబడింది';

  @override
  String get sponsorluIcerik => 'ప్రాయోజిత కంటెంట్';

  @override
  String get gorsel => 'చిత్రం';

  @override
  String get kanallardaAra => 'ఛానెల్‌లలో శోధించండి...';

  @override
  String get sen => 'మీరు';

  @override
  String get tartismaBasariylaOlusturuldu => 'చర్చ విజయవంతంగా ప్రచురించబడింది!';

  @override
  String get oku => 'చదవండి';

  @override
  String get tartismaIcerikHint =>
      'మీ ఆలోచనలు ఏమిటి? వివరాలు ఇక్కడ వ్రాయండి...';

  @override
  String get hikayeSec => 'ఒక కథనాన్ని ఎంచుకోండి';

  @override
  String get tartismaBasligiHint =>
      'ప్రధాన అంశాన్ని క్లుప్తీకరించి ఆకట్టుకునే శీర్షికను వ్రాయండి...';

  @override
  String get sponsorluIcerikAciklama =>
      'మా సంఘం కోసం క్యూరేటెడ్ సిఫార్సులు మరియు ప్రచురణకర్త ప్రకటనలు.';

  @override
  String get baglantiPanoyaKopyalandi =>
      'లింక్ క్లిప్‌బోర్డ్‌కి కాపీ చేయబడింది!';

  @override
  String get haftaninYazarlari => 'వారపు రచయితలు';

  @override
  String get egik => 'ఇటాలిక్';

  @override
  String get birHataOlustu => 'ఒక లోపం సంభవించింది';

  @override
  String get teoriVeInceleme => 'థియరీ & రివ్యూ';

  @override
  String get yenile => 'రిఫ్రెష్ చేయండి';

  @override
  String get gorselEkle => 'చిత్రాన్ని జోడించండి';

  @override
  String get ayarlarBasariylaKaydedildi =>
      'సెట్టింగ్‌లు విజయవంతంగా సేవ్ చేయబడ్డాయి!';

  @override
  String get lutfenBirIcerikGirin => 'దయచేసి చర్చా కంటెంట్‌ని నమోదు చేయండి';

  @override
  String get yazarlarYukleniyor => 'రచయితలను లోడ్ చేస్తోంది...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'కస్టమ్ స్పాన్సర్ / ప్రమోషన్ బ్యానర్ సెట్టింగ్‌లు';

  @override
  String get sonucBulunamadi => 'ఫలితాలు ఏవీ కనుగొనబడలేదు';

  @override
  String get ornekBannerAciklama =>
      'ఉదా: మా కొత్త ఫాంటసీ సిరీస్‌ని ఇప్పుడే కనుగొనండి!';

  @override
  String get yeniBirTartismaBaslat => 'కొత్త చర్చను ప్రారంభించండి';

  @override
  String get iptal => 'రద్దు చేయి';

  @override
  String get dakikaOnce => 'నిమిషాల క్రితం';

  @override
  String get mesajlar => 'సందేశాలు';

  @override
  String get toplulukKurallariKisa =>
      'గౌరవప్రదమైన భాషను ఉపయోగించండి, స్పాయిలర్‌ల గురించి హెచ్చరించండి మరియు కాపీరైట్‌ను గౌరవించండి.';

  @override
  String get ornekBannerBaslik => 'ఉదా: ఫీచర్ చేసిన వారం పుస్తకం';

  @override
  String get birKanalSecin => 'ఛానెల్‌ని ఎంచుకోండి';

  @override
  String get reklamAyarlariniKaydet => 'ప్రకటన సెట్టింగ్‌లను సేవ్ చేయండి';

  @override
  String get bannerHedefBaglanti => 'బ్యానర్ టార్గెట్ లింక్ (URL)';

  @override
  String get kanallar => 'ఛానెల్‌లు';

  @override
  String get reklamlariEtkinlestir => 'ప్రకటనలను ప్రారంభించండి';

  @override
  String get tartismaBasligi => 'చర్చ శీర్షిక';

  @override
  String get kalin => 'బోల్డ్';

  @override
  String get hikayeAraHint => 'కథ శీర్షిక లేదా రచయితను వెతకండి...';

  @override
  String get bagliHikaye => 'జోడించిన కథ';

  @override
  String get yeniBirSohbetBaslatin =>
      'రీడర్ లేదా రైటర్‌తో చాట్ చేయడం ప్రారంభించడానికి కొత్త మెసేజ్ బటన్‌ను శోధించండి లేదా ఉపయోగించండి.';

  @override
  String get tartismayiYayinla => 'చర్చను ప్రచురించండి';

  @override
  String get profil => 'ప్రొఫైల్';

  @override
  String get yazarlikTavsiyesi => 'రాయడం సలహా';

  @override
  String get kod => 'కోడ్';

  @override
  String get reklamYonetimi => 'ప్రకటన నిర్వహణ';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'మీ ఆలోచనలు, సిద్ధాంతాలు లేదా ప్రశ్నలను సంఘంతో పంచుకోండి...';

  @override
  String get reklamYonetimiAciklama =>
      'వెబ్‌సైట్ అంతటా ప్రకటన మరియు స్పాన్సర్ ఖాళీలను కాన్ఫిగర్ చేయండి.';

  @override
  String get toplulukKurallari => 'సంఘం మార్గదర్శకాలు';

  @override
  String get hikayeHakkinda => 'కథ గురించి';

  @override
  String get bannerAciklama => 'బ్యానర్ వివరణ';

  @override
  String get bannerGorselUrl => 'బ్యానర్ చిత్రం URL';

  @override
  String get direktMesajlar => 'ప్రత్యక్ష సందేశాలు';

  @override
  String get kesfet => 'అన్వేషించండి';

  @override
  String get birSohbetSecin => 'చాట్‌ని ఎంచుకోండి';

  @override
  String get pulseSixtyLanguagesLiterature => 'Literature in 60 Languages';

  @override
  String get pulseAudioStoriesAndNarration => 'Audio Stories & Narration';

  @override
  String get pulseInteractiveAndCoAuthored => 'Interactive & Multi-Author';

  @override
  String get pulseWriterAndReaderClubs => 'Writer & Reader Clubs';

  @override
  String get appleSignInAdminTitle => 'Sign in with Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Show or hide the Sign in with Apple option for web and mobile users.';

  @override
  String get secureAuthNote =>
      'Secure & encrypted login • Your privacy is protected';

  @override
  String get kitapKulubu => 'Book Club';

  @override
  String get yazarlikTavsiyeleri => 'Writing Advice';

  @override
  String get karakterAnalizi => 'Character Analysis';

  @override
  String get evrenTasarimi => 'World Building';

  @override
  String get sesliHikayeler => 'Audio Stories';

  @override
  String get codexUyesi => 'Codex Member';

  @override
  String get tartisma => 'Discussion';

  @override
  String get tumAkis => 'All Feeds';

  @override
  String get populerVeTrend => 'Popular & Trending';

  @override
  String get benimBasliklarim => 'My Topics';

  @override
  String get okur => 'Reader';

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
  String get communityNewsHeadline => 'Community Pulse';

  @override
  String get communityLiveBadge => 'LIVE';

  @override
  String communityUserJoined(String name) {
    return '$name joined Codex! Welcome! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name published their first book: \"$title\" 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name shared a new story: \"$title\" ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '\"$title\" is trending now! 🔥';
  }

  @override
  String get communityJustNow => 'Just now';

  @override
  String get communityViewAction => 'View';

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
  String get exploreSubtitle => 'Discover stories, universes & authors';

  @override
  String get popularGenres => 'Popular Genres';

  @override
  String get genresCountSuffix => 'Genres';

  @override
  String get curatedBadge => 'Curated';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'TRENDING';

  @override
  String get storyCountUnit => 'works';

  @override
  String get codexOriginalBadge => 'CODEX ORIGINAL';

  @override
  String get newReleases => 'New Releases';

  @override
  String get popularAuthors => 'Popular Authors';

  @override
  String get anonymousUser => 'Anonymous';

  @override
  String get newBadge => 'NEW';

  @override
  String get chapterDecisionPoll => 'అధ్యాయం ముగింపు నిర్ణయ పోల్';

  @override
  String get pollClosed => 'ముగిసింది';

  @override
  String pollSubtitleDesc(int count) {
    return 'ఎక్కువ ఓట్ల ఆధారంగా రచయిత తదుపరి అధ్యాయాన్ని రూపొందించవచ్చు • $count ఓట్లు';
  }

  @override
  String pollVoteCount(int count) {
    return '$count ఓట్లు';
  }

  @override
  String get endOfChapterPollTitle => 'అధ్యాయం ముగింపు నిర్ణయం / అంచనా పోల్';

  @override
  String get addEndOfChapterPoll => 'అధ్యాయం ముగింపులో పోల్‌ను జోడించండి';

  @override
  String get endOfChapterPollDesc =>
      'పాఠకులు అధ్యాయం చివరలో కథ ఎంపికలపై ఓటు వేయవచ్చు.';

  @override
  String get updateChapterAndPollDesc =>
      'మార్పులు మరియు పోల్ సెట్టింగ్‌లను నవీకరించండి.';

  @override
  String get pollBadge => 'పోల్';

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
